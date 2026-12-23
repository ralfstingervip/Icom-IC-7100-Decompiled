# Front-panel hardware: touch, keys, dials, microphone, LEDs and LCD interface

These functions connect the STM32 to the physical front panel. Inputs are sampled by the main loop, by timer interrupts and by the touch task, filtered, and written into the 32-byte
status block that `A_main_cpu_link.md` sends to the Main CPU. Outputs (LEDs, backlight, contrast, port lines) follow the display map received from the Main CPU. The controller does not interpret keys: it reports them.

## How it works

| Input | Hardware | Period | Filtering |
|---|---|---|---|
| Touch panel | external 12-bit ADC, bit-banged on port C; pen signal PC10 low = touched | 20 ms | one conversion per axis; two samples must agree within 33 counts, then 9-count hysteresis |
| 16 panel keys | 4 resistor ladders on ADC channels 0-3 | 24 ms | two equal readings |
| 3 direct keys | PB5-PB7 | 48 ms | 5 equal reads in a row |
| 2 potentiometers | ADC channels 8 (AF), 9 (RF/SQL) | 4 ms | change of 2 or more counts |
| Microphone UP/DOWN and external keypad | ADC channel 7, map-defined voltage windows | 24 ms | two equal readings |
| Main dial | quadrature on PD0/PD1; click-mode switch on PD2 | interrupt, or 5 kHz polling in click mode | detent state machine in click mode |
| 2 encoders | PB12/13 (M-CH) and PB14/15 (BANK) | 5 kHz (TIM6) | count on the first phase edge |
| Remote-control microphone | pulse-width data on TIM3 capture | interrupt | sync + every word received twice |

**Key ladder.** One 8-bit ladder voltage encodes four keys: >= 0xE6 none, B9-CC first, 74-8D second, 35-48 third, 00-19 fourth. Anything between is ignored.

**Remote-control microphone line code** (TIM3 at 1.63 us per count):

| Period (counts) | Meaning |
|---|---|
| 184-308 (0.30-0.50 ms) | bit 0 |
| 307-431 (0.50-0.70 ms) | bit 1 |
| 553-677 (0.90-1.10 ms) | sync, accepted only after 3-7 zero bits |

The pulse width must be 61-185 counts (0.10-0.30 ms). A message is four 10-bit words = two bytes, sent twice. In each word bits 0 and 5 must be 0, bits 1-4 are the low nibble and bits 6-9 the high nibble. Both copies must match before the key code is stored in status bytes 1E/1F. If nothing arrives for 100 ms the key is treated as released (only bit 7 of the code is kept).

**Dial speed.** Every 10 ms the count change feeds a first-order filter (gain 750/65536 in click mode or 188/65536 in normal mode, decay 600/65536 per step). The result is compared with the two thresholds the Main CPU
put in map bytes 3B6/3B7 and gives class 0, 1 or 2, which the Main CPU uses for tuning acceleration.

**LCD.** 8-bit parallel bus on port D (PD8-15 data, PD3 chip select, PD4 command/data, PD5 reset, PD6 write, PD7 read). A frame is 16 pages of 200 bytes, sent as `B0+page`, `10`, `00`, then data.
Initialisation sends EB, 25, 81 4A, 2F, 40, A4, A6, 89, C8 and AF: bias, temperature, contrast, power, start line, normal display, address mode, mapping, display on. The command set matches the UltraChip UC16xx family.

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| 0x080BF800, 0x080BF810 | touch calibration (8 half-words) and its signature `SX3393 V0.50-000` | `touch_calibration_load`, `touch_calibrate` |
| 0x080310CC | default calibration 3690, 3182, 466, 3236, 3678, 480, 437, 536; used in the shipped image because the page has no signature | dump |
| 0x080310DC / E0 | target positions x = 11, 188 and y = 11, 116 | `touch_scan_step` |
| 0x20001F98-FA6 | active calibration readings (four corners, x and y) | `touch_scan_step` |
| 0x20001FBB / FBC, 0x20001F94 b0 | touch x, y in pixels; touched flag | `touch_scan_step` |
| 0x08031AD0 | ladder table: status byte pointer, keep mask and the codes of four keys | `key_ladder_scan` |
| 0x08031574 / 0x0803157C | contrast curve 0, 128, 255 -> 26, 64, 109 | `lcd_set_contrast` |
| 0x08031ED0 | factory test: 12 bytes per step {name, function, action}: 17 switches, 11 dial steps, 4 LED checks, LCD patterns, contrast, backlight, speaker, phones, CW key, mic | dump |
| 0x20001E14 | DMA buffer, 7 ADC samples (channels 0, 1, 2, 3, 7, 8, 9) | `adc_init` |

## Interfaces
- Writes status block 0x20001E24 (0E-1F). Reads display map bytes 001-007 and 3AE-3B7.
- `touch_result` (which button is under the finger) is computed from 0x20001FBB/FBC by `sub_805FE70` in the `B_` files.
- Wakes the display task through `iwup_tsk`.

## Open questions
- None. All digital inputs (status byte 11), potentiometers (1C/1D), encoders (1A/1B) and port E outputs (map byte 2) are confirmed by the Main CPU firmware.

## Functions
- **`0x080307C8`** `touch_adc_read` (`sub_80307C8`) — Bit-bangs the external touch ADC on port C (clock PC11, data out PC13, data in PC12, chip select PC8, busy PC9) for the X (a1 = 0) or Y axis: clocks out the axis select, waits for the busy line to rise and fall, then shifts in one 12-bit result, MSB first. No averaging and no timeout. [high]
- **`0x08030ABA`** `touch_scan_step` (`sub_8030ABA`) — Touch task body, every 20 ms. Pen down starts a sample; the next sample is accepted if both axes moved less than 33 counts. Raw values are converted to 0-199 / 0-127 by interpolating between the four calibration corners, which also corrects skew. While held, only moves of 9 or more counts update the position. Pen up clears it. Sets 0x20001FB6 to report a change. [high]
- **`0x08030E08`** `touch_calibration_load` (`sub_8030E08`) — Copies the eight calibration half-words from flash 0x080BF800 to RAM if the 16-byte signature `SX3393 V0.50-000` is present, otherwise loads the ROM defaults. [high]
- **`0x08030E6A`** `touch_calibrate` (`sub_8030E6A`) — Interactive calibration. Runs with status byte 0 = 4 (already set by the caller; cleared at the end), shows four 3x3-pixel targets in turn (corner order: top left, top right, bottom left, bottom right), accepts a press only inside a plausible raw window, then erases flash page 0x080BF800 and writes the eight readings and the signature. When started by the Main CPU (a1 = 1) it keeps the inputs and link running and aborts if map byte 0 is cleared. [high]
- **`0x08031148`** `pwm_cache_reset` (`sub_8031148`) — Invalidates the cached backlight and LED brightness values so the next update writes the timers. [high]
- **`0x08031154`** `backlight_set_cached` (`sub_8031154`) — Sets the LCD backlight PWM (TIM4 CH3) only when the level differs from the last one written. [high]
- **`0x0803116A`** `led_brightness_set_cached` (`sub_803116A`) — Sets the key/LED brightness PWM (TIM4 CH4, twice the level) only when it changed. [high]
- **`0x08031182`** `brightness_update_from_map` (`sub_8031182`) — Main loop step that applies display map byte 5 (backlight) and byte 4 (LED brightness). [high]
- **`0x080311C4`** `lcd_init` (`sub_80311C4`) — Clears the frame buffer, resets the LCD controller, polls its busy bit on PD15 for at most 250 ticks, sends the initialisation commands, flushes an empty frame and turns the display on. Default contrast is 0x38. [high]
- **`0x080313FC`** `lcd_flush` (`sub_80313FC`) — Writes the 3200-byte frame buffer at 0x20000008 to the panel: for each of 16 pages, commands B0+page, 10, 00 and 200 data bytes by toggling PD6. [high]
- **`0x080314EE`** `lcd_set_contrast` (`sub_80314EE`) — Maps contrast 0-255 through a three-point curve, adds 0x12 when the result is 0x2F or more, and sends command 0x81 plus the value if it changed. [high]
- **`0x080315E4`** `inputs_poll` (`sub_80315E4`) — Main loop input scheduler: digital lines every pass, potentiometers every 4 ms, key ladders and microphone keys every 24 ms, port B keys every 48 ms. [high]
- **`0x08031622`** `keys_portb_poll` (`sub_8031622`) — Reads PB5-PB7 five times; if all reads agree, stores them inverted in status byte 0E. [high]
- **`0x08031650`** `digital_inputs_poll` (`sub_8031650`) — Updates status byte 11 when five reads in a row differ from the stored state: PA8 (b0, speaker/phones jack plug detect), PD2 (b2, main-dial click/smooth mode switch), and PA4/PA5 inverted (b4/b5, CW paddle DASH/DOT contacts). Bits 1, 3 and 7 belong to the PA12 PTT and remote microphone routines. [high]
- **`0x080316FC`** `pots_filter` (`sub_80316FC`) — Updates status bytes 1C (AF) and 1D (RF/SQL) from ADC channels 8 and 9 with a 2-count hysteresis, so a resting knob does not generate traffic. [high]
- **`0x08031730`** `key_ladder_cache_clear` (`sub_8031730`) — Zeroes the previous-reading array of the four key ladders. [high]
- **`0x08031738`** `key_ladder_scan_all` (`sub_8031738`) — Loads the range 0 to 3 and falls into `key_ladder_scan`, i.e. scans every ladder. [high]
- **`0x0803173C`** `key_ladder_scan` (`sub_803173C`) — For each ladder from a1 to a2 converts the 8-bit voltage to a key number (0-4), and when two scans agree writes the key's bit into its nibble of status byte 0F or 10. [high]
- **`0x080317C0`** `mic_key_cache_clear` (`sub_80317C0`) — Clears the two previous-reading bytes at 0x20001E0C for the microphone key decoder. [high]
- **`0x080317C8`** `mic_line_keys_decode` (`sub_80317C8`) — Decodes ADC channel 7: below 0x1F gives bit 7, 0x27-0x4D bit 6 (microphone UP/DOWN), and levels in the four windows of display map 3AE-3B5 give external keypad keys (bits 5-2). Needs two equal readings, and also reports the raw level in status byte 13. [high]
- **`0x08031886`** `adc_init` (`sub_8031886`) — Sets up ADC1 with DMA1 channel 1 for seven channels, calibrates it, enables its interrupt and starts TIM5 as the roughly 4 kHz scan trigger. [high]
- **`0x08031A44`** `adc1_isr` (`App_ADC1_IRQHandler`) — End of an ADC scan: reduces the seven 12-bit DMA samples to 8 bits in 0x20001E04-0A and re-arms the interrupt. [high]
- **`0x08031A76`** `tim5_isr` (`App_TIM5_IRQHandler`) — Clears the TIM5 update flag and starts the next ADC scan by software trigger. [high]
- **`0x08031B00`** `outputs_update_from_map` (`sub_8031B00`) — Applies display map bytes 1-3 and 3B6/3B7: four status LEDs, seven port E output lines, dial speed thresholds (clamped to 3..0xFC) and the dial click mode. [high]
- **`0x0803217C`** `dial_init` (`sub_803217C`) — Configures EXTI lines 0 and 1 on port D for both edges (IRQ 6 and 7) and TIM6 at 5 kHz (IRQ 54) for polling. Clears the dial speed state (previous count, filter, 10 ms timer); the counter in status 17/18 is not touched. [high]
- **`0x08032278`** `dial_mode_select` (`sub_8032278`) — Chooses the main dial decoder from map byte 3 bit 7: set = click mode (EXTI1 disabled, TIM6 polling), clear = every edge counts (EXTI1 enabled). [high]
- **`0x080322A0`** `dial_poll_click_mode` (`sub_80322A0`) — Click-mode decoder run at 5 kHz: when the dial returns to the rest state (both high) it remembers from which side (last value of PD1:PD0, 1 or 2). It counts one step on the next departure from rest, only if that starts on the other side (from 1 then 2 = +1, from 2 then 1 = -1), so a movement back and forth over the same edge gives no count. [high]
- **`0x08032316`** `dial_exti_isrs` (`App_EXTI0_IRQHandler`) — Two handlers in one record: EXTI0 at 0x08032316 and EXTI1 at 0x08032358. Each acknowledges its line, compares PD0 with PD1 and increments or decrements the 16-bit big-endian dial counter at status 17/18, giving four counts per quadrature cycle. [high]
- **`0x080323AC`** `dial_speed_estimate` (`sub_80323AC`) — Every 10 ms filters the dial count change and classifies the speed 0, 1 or 2 against the two thresholds into status byte 19. [high]
- **`0x08032440`** `encoders_init` (`sub_8032440`) — Stores the current state of PB8-PB15 as the reference for both small encoders so that no step is counted at power-up. [high]
- **`0x08032456`** `encoders_poll` (`sub_8032456`) — On each edge of PB12 or PB14 compares it with PB13 or PB15 and steps the 8-bit counters in status bytes 1A (M-CH / inner PBT) and 1B (BANK / outer PBT) up or down. [high]
- **`0x080324BE`** `tim6_isr` (`App_TIM6_IRQHandler`) — 5 kHz interrupt: polls the two small encoders, and the main dial as well when click mode is active. [high]
- **`0x08032514`** `pa12_gate_reset` (`sub_8032514`) — Clears the "PA12 valid" flag (0x20001F90 bit 2) with interrupts masked, so the 4 ms settle delay for the controller microphone PTT input restarts after PE10 changes. [high]
- **`0x08032526`** `pa12_input_poll` (`sub_8032526`) — Reports PA12 (controller microphone PTT, Main CPU `0xB5B9` bit 1) in status 11 bit 1, but only while output PE10 (controller PTT/mic enable, Main CPU `0xB1F2` bit 2) is on and 4 ms after it was switched on; otherwise reports 0. [high]
- **`0x080325A0`** `remote_mic_capture_init` (`sub_80325A0`) — Sets TIM3 to PWM-input mode (prescaler 32, channel 1 = period, channel 2 = pulse width, counter reset by the input edge) and enables IRQ 29. [high]
- **`0x0803264A`** `remote_mic_poll` (`sub_803264A`) — Copies PA11, inverted, to status 11 bit 3 (controller remote-control microphone present, Main CPU `0xB5B9` bit 3) and, when it changes, starts the pulse receiver (PA11 low) or stops it (PA11 high). Then always runs the message decoder. [high]
- **`0x08032692`** `remote_mic_rx_start` (`sub_8032692`) — Resets the receive state and enables the TIM3 capture interrupt. [high]
- **`0x080326C6`** `remote_mic_rx_stop` (`sub_80326C6`) — Disables the TIM3 capture interrupt and clears the "data active" flag, leaving the timer running. [high]
- **`0x080326E8`** `remote_mic_decode` (`sub_80326E8`) — When a message is complete, converts four 10-bit words to bytes, rejects it if a marker bit (0 or 5) is set or if bytes 0-1 differ from bytes 2-3, and stores the key code in status bytes 1E/1F (0 if invalid). Sets status 11 bit 7 while messages keep coming, and clears it and the key after 100 ms. [high]
- **`0x080327AC`** `tim3_isr` (`App_TIM3_IRQHandler`) — Capture interrupt of the microphone data line. Classifies each pulse as 0, 1 or sync from its period, checks its width, shifts bits into the current 10-bit word and, at the ninth bit of the fourth word (the last bit is filled in as 0), sets the message-complete flag 0x20001F90 bit 1. The decoder itself runs later from `remote_mic_poll`. [high]
- **`0x08031BA6`** `display_render_frame` (`sub_8031BA6`) — Builds and shows one frame: clears the buffer, then draws the calibration targets ("Touch Screen Calibration"), a factory test page, the opening logos with two 33-character message lines (map mode 2) or the normal screen through `render_frame` (map mode 1), and calls `lcd_flush`. Contrast is applied by the callers, not here. [high]
- **`0x08031CEE`** `factory_test_draw_step` (`sub_8031CEE`) — Draws test page a1: step 33 vertical lines, 34 horizontal lines, 35 all black, 36-41 (contrast, backlight and LED low/high) a full-screen test bitmap with a cleared box for the caption; all other steps, including 32 (`LCD CHECK`), text only. Then prints the step's three captions from the table at 0x08031ED0. [high]
- **`0x08031DD8`** `display_buffer_commit` (`sub_8031DD8`) — Publishes a new screen: when change counter 3AD differs, copies the receive map to the staged map with interrupts off, then, when the display task sleeps, to the active map, sets the redraw flag 0x20001FB4 and wakes task 10. If the contrast (map byte 6) differs, that pass only takes over the contrast byte and sets the contrast flag 0x20001FB7. Without a new screen it still requests a redraw when a scroll offset has advanced (0x20001FB3). [high]
