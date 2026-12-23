# Bands and modes, RTTY modem and main dial

Three smaller subsystems share this address range. The first answers questions about frequencies and modes: which mode group a mode belongs to, whether a frequency lies in a receive or transmit band, and whether transmitting is allowed. The second is the built-in RTTY decoder and encoder: a 45.45 baud Baudot modem in software with its own text screen, eight message memories and output to SD log and USB. The third turns the movement of the main dial, which the display unit reports as a counter, into tuning steps, menu movements or level changes.

## How it works

### Modes and bands

| Mode | 0 LSB | 1 USB | 2 CW | 3 CW-R | 4 RTTY | 5 RTTY-R | 6 AM | 7 FM | 8 DV | 9 WFM |
|---|---|---|---|---|---|---|---|---|---|---|
| mode group | 0 | 0 | 1 | 1 | 2 | 2 | 3 | 4 | 5 | 6 |
| filter group | 0 (1 with data) | 0 (1 with data) | 2 | 2 | 3 | 3 | 4 | 5 | 6 | 7 |
| data mode | yes | yes | - | - | - | - | yes | yes | - | - |

Band tables are lists of lower/upper edge pairs (u32 Hz) ended by FF. The search returns the band index with bit 7 set when the frequency is outside. The receive table (066C, AF1E entries) is used to wrap the tuning at the end of a band, the transmit table (06F0) or the 30 user edges (C1C0) to permit transmission and for the band-edge beep. 4630 kHz may be used for transmitting although it is outside the bands when C0D0 b3 is set.

### RTTY

Two timer interrupts share the work. The tone detector runs in vector 128 (TPU4 compare B, 2007 counts at PCLK/4 = 12.288 MHz, 6122.6 Hz, see `M08_rtc_rtty_scan_scope.md`); it samples the audio and keeps the present mark/space level in D919. The character machine described here runs in vector 151 (TPU8, 0xC00 counts at PCLK/16 = 3.072 MHz, exactly 1000 Hz with PCLK = 49.152 MHz); it reads D919 once per tick, and 22 ticks make one bit (45.45 baud).

| | Receive | Transmit |
|---|---|---|
| callback | 0xFFF0F141 -> 0xFFF0F04D | 0xFFF0F15C -> 0xFFF0F0B0 |
| start | edge mark to space | code in 8D01, 8D02 = 0 |
| timing | first sample after 33 ticks, then every 22 | bits every 22 ticks, stop bit 33 ticks (1.5 bits) |
| data | 5 bits, least significant first | start 0, 5 bits, stop 1 |
| result | 8CFE, 8CFF b7 ready, b6 framing error | keying line AA3A b6 (set = space), sent to the IF DSP as status bit |

The level to decode is D919, read through 0xFFF39AF5. It is produced by the main CPU itself: `rtty_sample_isr` (0xFFF39871, vector 128, 6122.6 Hz) samples the receive audio with A/D unit 0x88080, runs two tone detectors (mark and space) and compares the averaged difference with plus/minus the threshold 369A, so D919 is a comparator with hysteresis. The threshold setting C10E (0-15) is translated by table 0xFFF8865C (0, 74, 101, 138 ... 5999, about a factor of 1.37 per step) and stored in 369A with 0xFFF39AFE. The code table 0xFFF983D6 holds two characters per code (letters, figures); 1F selects letters, 1B figures, and with USOS (C404) a space returns to letters. For sending, table 0xFFF982D6 gives the code and 0xFFF98356 the class (1 letters, 2 figures, 0 both).

Transmit sequence 8CE1: 0 idle, 1 transmitter keyed, wait 100 ticks plus the TX delay of the band, 2 text running, 4 tail of 100 ticks. Factory texts of the memories are at 0xFFF7DDF4 ff. (`DE ICOM ICOM K` and so on).

Screen buffer 8C29: 8 lines of 22 characters used as a ring. Each change between receiving and sending starts a new line with FF followed by `R` or `T`.

### Main dial

The display unit sends its input status block, stored at B5A8. The 16-bit dial counter is at B5BF, the speed class at B5C1. 0xFFF0F3EF computes the difference to the last block, 0xFFF0F487 decides who gets it. Each user has a divisor (counts per step) and 0xFFF10DEE returns the number of full steps.

Tuning uses the row of table 0xFFF9841C chosen by 0xFFF0FABC; each row has a divisor and the step index for slow turning and for the two Auto TS settings:

| Row | Divisor | Slow | Auto TS 1 | Auto TS 2 |
|---|---|---|---|---|
| 0 (1 Hz mode) | 1 | 1 Hz | 2 Hz | 5 Hz |
| 1 (10 Hz mode) | 1 | 10 Hz | 20 Hz | 50 Hz |
| 2 | 1 | 100 Hz | 200 Hz | 500 Hz |
| 3 | 1 | 1 kHz | 2 kHz | 5 kHz |
| 4 | 1 | 5 kHz | 10 kHz | 10 kHz |
| 5 | 1 | 6.25 kHz | 12.5 kHz | 12.5 kHz |
| 6 | 2 | 9 kHz | 18 kHz | 18 kHz |
| 7 | 2 | 10 kHz | 20 kHz | 20 kHz |
| 8 | 2 | 12.5 kHz | 25 kHz | 25 kHz |
| 9 | 3 | 20 kHz | 40 kHz | 40 kHz |
| 10 | 3 | 25 kHz | 50 kHz | 50 kHz |
| 11 | 6 | 50 kHz | 100 kHz | 100 kHz |
| 12 | 8 | 100 kHz | 200 kHz | 200 kHz |
| 13 (MHz mode) | 8 | 1 MHz | 2 MHz | 2 MHz |

Rows 2-12 are the eleven programmed steps of CI-V command 10 and of C177 (index 0-10). 1/4 tuning multiplies the divisor of rows 0 and 1 by 4. The step table 0xFFF7DE14 (25 entries) has a second value used for rounding, which is 1 kHz for 9 and 18 kHz and 20 kHz for 40 kHz.

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| 0xFFF98268 | mode attributes, 3 bytes per mode, byte 2 b6 = data mode possible | 0xFFF0E4BE |
| 0xFFF98286 | mode group, filter group, 2 bytes per mode | 0xFFF0E479, 0xFFF0E487 |
| 0xFFF98454, 0xFFF9845B | default steps per group, and per region for FM/DV | 0xFFF0FB06 |
| 066C / AF1E | receive band edges / count | 0xFFF0E540, 0xFFF0E55D |
| 06F0, C1C0 | transmit band edges, user band edges | 0xFFF0E548 |
| 084C | displayed frequency | 0xFFF0FB52 |
| 8CE0, 8CE1 | RTTY transmit request (b7), abort (b6); sequencer state | 0xFFF0EC95 |
| 8CE6 (16), 8CF6, 8CF7 | decoded text ring | 0xFFF0E75E |
| 8CF8, 8CF9 | decoder / encoder running | 0xFFF0EA34 |
| 8D07, 040C | timer direction (1 idle, 2 receive, 4 transmit), callback | 0xFFF0EF8E |
| 8D10, 8D56, 8D57 | transmit text, length, position | 0xFFF0EC0B |
| D18E | eight RTTY memories of 70 characters | 0xFFF0E6FF |
| C404, C405, C406, C430 | decode USOS, new line, TX USOS, decode output | set item table |
| 0x881A0 | TPU8 registers | 0xFFF0EF25 |
| B5BF, B5C1, B1E7 | dial counter, speed class, last counter | 0xFFF0F3EF |
| 8D59, 8D5A, 8D5B, 8D5D b7 | dial count, speed class, partial step, direction | 0xFFF0F3EF, 0xFFF0F3E5 |
| C0CF | b6 1/10 Hz display, b5 1/4 tuning, b4 dial lock, b3 panel lock | 0xFFF0FABC, 0xFFF0F85A, 0xFFF0FA48 |
| D407 b7-b6 | tuning step mode: 0 off, 1 programmed step, 2 MHz | 0xFFF20E56, 0xFFF0FABC |

## Interfaces

- The band functions are used by nearly every part (CI-V, scan, memories, DR mode, image check).
- 0xFFF0EB84 and 0xFFF0EC95 run in the main loop. The demodulated level input is 0xFFF39AF5, the RTTY log time stamp 0xFFF6CF6F and the RTTY log ring 0xFFF6CDD5; decoded text leaves by serial port through 0xFFF0E6DE.
- 0xFFF0F487 calls the other dial users in part M03 (`M03_dial_and_message_windows.md`): 0xFFF10061 to 0xFFF10487 and the adjustment mode handler 0xFFF104E2.

## Open questions

- Resolved: `0xC0D0 b3` is set by `emergency_mode_set` (`0xFFF1C530`), reached via the power-on combination `combo_emergency_mode` (`0xFFF1C550`, `M04_power_on_reset_and_shutdown.md`) or CI-V `1A D1 01` (`0xFFF09BC6`), both gated on destination-word flag `0xAF1C b4` (the region emergency-mode option for the 4630 kHz Alaska Emergency Frequency).

## Functions

- **`0xFFF0E479`** `mode_group` (`sub_FFF0E479`) — Returns the mode group of internal mode 0-9 from the pairs at 0xFFF98286: 0 SSB, 1 CW, 2 RTTY, 3 AM, 4 FM, 5 DV, 6 WFM. [high]
- **`0xFFF0E487`** `mode_filter_group` (`sub_FFF0E487`) — Returns the filter group from the second byte of the pairs at 0xFFF98286: 0 SSB, 1 SSB in data mode, 2 CW, 3 RTTY, 4 AM, 5 FM, 6 DV, 7 WFM. [high]
- **`0xFFF0E49F`** `cw_side_swap` (`sub_FFF0E49F`) — If set item C2D3 (CW Normal Side) is not 0 exchanges modes 2 and 3 (CW and CW-R), any other mode is returned unchanged. [high]
- **`0xFFF0E4BE`** `mode_allows_data` (`sub_FFF0E4BE`) — Tests bit 6 of the third byte of the mode attribute record (0xFFF98268 + mode*3); set for LSB, USB, AM and FM. [high]
- **`0xFFF0E4D1`** `add_signed` (`sub_FFF0E4D1`) — Adds the second argument to *p when the direction flag is set, subtracts it otherwise. [high]
- **`0xFFF0E4E0`** `add_rit_offset` (`sub_FFF0E4E0`) — Adds the RIT offset returned by 0xFFF10C0D to the frequency at *p. [high]
- **`0xFFF0E4F2`** `band_index_search` (`sub_FFF0E4F2`) — Walks a table of lower/upper pairs ended by FF and returns the index of the first band whose upper edge is not below the frequency; bit 7 is set when the frequency lies below that band's lower edge or above the last band. [high]
- **`0xFFF0E540`** `rx_band_of_freq` (`sub_FFF0E540`) — Calls 0xFFF0E4F2 with the receive band table at RAM 066C. [high]
- **`0xFFF0E548`** `tx_band_of_freq` (`sub_FFF0E548`) — Returns the transmit band index with b7 = outside, either from the built-in table at 06F0 or, when the second argument is set, from the 30 user band edges at C1C0 (search variant at 0xFFF0E516). [high]
- **`0xFFF0E55D`** `wrap_freq_at_band_edge` (`sub_FFF0E55D`) — If the frequency has left the receive bands, replaces it by the lower edge of the next band or the upper edge of the previous one, cyclically over AF1E bands, and returns 1. With differing direction arguments it falls back to the nearer edge instead of crossing the gap. [high]
- **`0xFFF0E5BE`** `not_emergency_channel` (`sub_FFF0E5BE`) — Returns 0 only for 4,630,000 Hz (0x46A5F0) when emergency mode (`0xC0D0 b3`, enabled by `0xFFF1C550` / CI-V `1A D1` on units with destination flag `0xAF1C b4`) is set, otherwise 1. [high]
- **`0xFFF0E5D5`** `tx_freq_forbidden` (`sub_FFF0E5D5`) — Returns 1 when the frequency is outside the transmit bands, using the user edges if set item Band Edge Beep (C2B8) is 3, and is not the exempt frequency of 0xFFF0E5BE. [high]
- **`0xFFF0E601`** `tone_index_max` (`sub_FFF0E601`) — Returns the last valid index for a tone type: 0x67 for DTCS, 0x32 for the CTCSS tones, or 0x31 when option AF1C b5 removes one tone. [high]
- **`0xFFF0E61E`** `tone_index_field` (`sub_FFF0E61E`) — Returns the address of the tone index inside an operating record: +7 repeater tone, +8 TSQL, +9 DTCS. [high]
- **`0xFFF0E62F`** `tx_not_possible` (`sub_FFF0E62F`) — Checks whether the current transmit side is unusable: 0xFFF3F694, D5AA b5, WFM, weather mode (BF34), D5AF set, a forbidden transmit frequency, or AM on the bands where 0xFFF3F4D5 returns 1 or 2 (144/430 MHz). [high]
- **`0xFFF0E697`** `tx_blocked` (`sub_FFF0E697`) — Adds the operating conditions to 0xFFF0E62F: PTT lock C2C0, weather mode (BF34), DA87 = 2 and E9E6 b7. Returns 1 when PTT must be refused. [high]
- **`0xFFF0E6D2`** `e9e1_bit7` (`sub_FFF0E6D2`) — Returns `0xE9E1 b7`, the DV automatic-TX lock flag maintained by `dv_tx_edges` (`0xFFF4E93D`, `M12_dstar_dv_state_and_calls.md`) and tested by auto-reply, serial data TX and GPS auto TX. [high]
- **`0xFFF0E6DE`** `rtty_port_out_char` (`sub_FFF0E6DE`) — Puts one decoded RTTY character in the block at 0EDC, clears its counters and calls `port_tx_control` 0xFFF52B27(2,1), which sends it out of every serial port set to RTTY text. [high]
- **`0xFFF0E6FF`** `rtty_memory_defaults` (`sub_FFF0E6FF`) — Sets the decode threshold C10E to 8 and the memory bank bits in C10F; with argument 0 it also fills the eight 70-byte RTTY memories at D18E with spaces and copies the factory texts from pointer list 0xFFF7DDF4 into them. [high]
- **`0xFFF0E754`** `rtty_rx_ring_flush` (`sub_FFF0E754`) — Makes the read index of the decoded-text ring equal to the write index (8CF7 = 8CF6). [high]
- **`0xFFF0E75E`** `rtty_rx_ring_service` (`sub_FFF0E75E`) — Takes the decoded characters from the 16-byte ring 8CE6, prints each on the text screen, sends it out of the serial ports set to RTTY text (0xFFF0E6DE) and, when C430 is set, puts it in the RTTY log ring (0xFFF6CDD5). [high]
- **`0xFFF0E7D4`** `rtty_screen_clear` (`sub_FFF0E7D4`) — Fills the text buffer 8C29 (8 lines x 22 columns, 0xB0 bytes) with blanks, resets the line and column and flushes the ring. [high]
- **`0xFFF0E82C`** `rtty_screen_putc` (`sub_FFF0E82C`) — Writes one character to the scrolling text buffer 8C29. Handles CR and LF according to the new-line setting C405 (8CDE remembers a CR), starts a new line after 22 columns, clears it, and counts lines in 8CDC modulo 8 (8CDD = buffer has wrapped). When 8D0E is set it starts a new line with the marker FF `R` (received) or FF `T` (transmitted) selected by the first argument. Redraws if the decode screen is open. [high]
- **`0xFFF0E98A`** `rtty_screen_top_line` (`sub_FFF0E98A`) — Returns the first line to show: the current line minus 7 on the full screen (C0DD b7) or minus 1 on the two-line window, never before the first text line. [high]
- **`0xFFF0E9BD`** `rtty_print_banner` (`sub_FFF0E9BD`) — Prints the 60-character start text `* RTTY Encode/Decode * / 45bps BAUDOT / Mark/Shift=2125/170` and sets 8D0E. [high]
- **`0xFFF0E9E5`** `rtty_init` (`sub_FFF0E9E5`) — Start-up of the RTTY part: programs the bit timer, clears the text screen, prints the banner, forces the threshold to be re-applied (8CE4 = 0x10) and clears the transmit request, sequencer, FIFO and text. [high]
- **`0xFFF0EA22`** `rtty_rx_active` (`sub_FFF0EA22`) — Returns 8CF8, nonzero while the decoder is running. [high]
- **`0xFFF0EA2B`** `rtty_tx_active` (`sub_FFF0EA2B`) — Returns 8CF9, nonzero while RTTY text is being transmitted. [high]
- **`0xFFF0EA34`** `rtty_modem_service` (`sub_FFF0EA34`) — Decides whether the decoder (8CF8) or the encoder (8CF9) should run from the active screen, transmit state and block flags DA85/DA7A, and starts or stops TPU8 accordingly with 0xFFF0EF8E(2, 0xFFF0F141) or (4, 0xFFF0F15C). While decoding, it prints the ring and translates each finished code with table 0xFFF983D6: 1F selects letters, 1B figures, a space returns to letters if USOS (C404) is on, and characters with a bad stop bit are dropped. [high]
- **`0xFFF0EB84`** `rtty_poll` (`sub_FFF0EB84`) — Main-loop step: passes a changed decode threshold C10E through table 0xFFF8865C to 0xFFF39AFE, requests new IF DSP words (D5AB b6) when the bit generator has changed the mark/space level (8CE5), runs 0xFFF0EA34 and hands the next Baudot code 8CD9 to the bit generator when 8D02 shows that the previous one is finished. [high]
- **`0xFFF0EBF4`** `rtty_stop` (`sub_FFF0EBF4`) — Stops the bit timer with 0xFFF0EFF6 and clears the decoder and encoder active flags 8CF8 and 8CF9. [high]
- **`0xFFF0EC01`** `rtty_tx_text_clear` (`sub_FFF0EC01`) — Clears the length and read position of the transmit text (8D56, 8D57). [high]
- **`0xFFF0EC0B`** `rtty_tx_text_load` (`sub_FFF0EC0B`) — Copies a text of the given length to the transmit buffer 8D10, sets the length 8D56 and rewinds 8D57. [high]
- **`0xFFF0EC2B`** `rtty_tx_text_next` (`sub_FFF0EC2B`) — Returns the next character of the transmit buffer and advances 8D57, or 0 at the end. [high]
- **`0xFFF0EC41`** `rtty_tx_request` (`sub_FFF0EC41`) — Requests transmission (8CE0 b7 set, abort b6 cleared) unless the sequencer is already in state 1 or 2. [high]
- **`0xFFF0EC55`** `baudot_fifo_put` (`sub_FFF0EC55`) — Appends one 5-bit code to the 4-byte FIFO 8D08 (write index 8D0C). [high]
- **`0xFFF0EC74`** `baudot_fifo_get` (`sub_FFF0EC74`) — Takes the next code from the FIFO 8D08 (read index 8D0D) and returns whether one was available. [high]
- **`0xFFF0EC95`** `rtty_tx_sequencer` (`sub_FFF0EC95`) — Transmit state machine 8CE1. State 0 waits for a request, then puts a TX time stamp in the RTTY log (0xFFF6CF6F(1)) and computes the lead time 2C32 = 100 ticks plus the TX delay of the band (C2BA through table 0xFFF98416). State 1 waits that time. State 2 converts the text with table 0xFFF982D6 (128 bytes, index = character), inserting 1F/1B shift codes by class (0xFFF98356) when the class changes and, when C406 is on, repeating the figures shift after a space; CR is sent as CR LF. Each character is also shown on the text screen (0xFFF0E82C) and, when C430 is set, put in the RTTY log ring (0xFFF6CDD5); nothing goes to the serial output. State 4 waits 100 ticks and releases the transmitter. An abort request, a mode change or a transmit block ends it at once. [high]
- **`0xFFF0EF02`** `rtty_screen_id` (`sub_FFF0EF02`) — Returns screen 0x12 when the RTTY decode screen is or was open (36A8 = 0x0D, C0DB = 0x12 or 0x14), otherwise the set screen 0xD1. [med]
- **`0xFFF0EF25`** `rtty_timer_init` (`sub_FFF0EF25`) — Resets the bit-machine variables 8CF8-8D07 and programs TPU8 (0x881A0: PCLK/16, compare A, TGRA 0xFF) with interrupt priority 3 but the interrupt still disabled, then starts the counter (TSTRB 0x88170 b2). [high]
- **`0xFFF0EF8E`** `rtty_timer_start` (`sub_FFF0EF8E`) — Starts the bit machine: stores the direction 8D07 (2 receive, 4 transmit) and callback 040C, takes the present line level from 0xFFF39AF5, sets the next compare 0xC00 counts ahead (1 kHz) and enables the vector 151 interrupt. [high]
- **`0xFFF0EFF6`** `rtty_timer_stop` (`sub_FFF0EFF6`) — Disables and clears the vector 151 interrupt and returns the bit machine to idle (8D07 = 1). [high]
- **`0xFFF0F02E`** `rtty_timer_isr` (`isr_vec_151`) — Vector 151, TPU8 compare A at 1 kHz: clears the request flag and calls the direction-specific callback in 040C unless the machine is idle. [high]
- **`0xFFF0F04D`** `rtty_rx_sample` (`sub_FFF0F04D`) — Bit receiver, called with the demodulated level: a 1-to-0 edge starts a character with a wait of 33 samples (1.5 bits), then one bit every 22 samples is shifted into 8CFD, least significant first; the sixth sample is the stop bit. Result to 8CFE, 8CFF b7 = ready, b6 = framing error. [high]
- **`0xFFF0F0B0`** `rtty_tx_bit` (`sub_FFF0F0B0`) — Bit generator at 1 kHz: sends start bit, five data bits and 1.5 stop bits of 22 ticks each (stop ends at tick 33). A zero bit sets AA3A b6, a one bit clears it, and the line stays at mark unless DA85 b1 is set. Loads the next code from 8D01. [high]
- **`0xFFF0F141`** `rtty_rx_tick` (`sub_FFF0F141`) — Receive callback of vector 151: advances TGRA by 0xC00, reads the demodulator level with 0xFFF39AF5 and passes it to 0xFFF0F04D. [high]
- **`0xFFF0F15C`** `rtty_tx_tick` (`sub_FFF0F15C`) — Transmit callback of vector 151: advances TGRA by 0xC00 and runs the bit generator 0xFFF0F0B0. [high]
- **`0xFFF0F173`** `rtty_clear_figures` (`sub_FFF0F173`) — Returns the decoder to letters shift (8D00 = 0). [high]
- **`0xFFF0F17D`** `rtty_modem_init` (`sub_FFF0F17D`) — Clears the ring write index 8CF6 and initialises the timer with 0xFFF0EF25. [high]
- **`0xFFF0F189`** `rtty_tx_permitted` (`sub_FFF0F189`) — Returns 1 when the sequencer is idle and neither PTT lock C2C0, weather mode (BF34) nor DA87 = 2 forbids transmitting. [high]
- **`0xFFF0F1BF`** `tx_mode_is_rtty` (`sub_FFF0F1BF`) — Returns 1 when the transmit record is not blank (D5F8 b7) and its mode D5F9 is RTTY or RTTY-R. [high]
- **`0xFFF0F1D8`** `rtty_memory_key_press` (`sub_FFF0F1D8`) — Key press on RTTY memory 1-8 (key AAFB plus 4 for the second bank, C10F b6): if the memory holds text and the transmit mode is RTTY, loads the text and arms 0xFFF0F26C for the key release; for an empty memory or a blocked transmitter arms the error beep instead. [high]
- **`0xFFF0F26C`** `rtty_memory_key_release` (`sub_FFF0F26C`) — Key-release action: starts the transmission if it is still permitted and redraws the screen. [high]
- **`0xFFF0F282`** `rtty_memory_key_refresh` (`sub_FFF0F282`) — Key-release action used when the mode is not RTTY: only refreshes the screen with 0xFFF3BF6F. [high]
- **`0xFFF0F289`** `rtty_memory_toggle` (`sub_FFF0F289`) — External-keypad style action for memory AAFB: starts sending the memory at once, or, if a transmission is running, requests its abort (8CE0 b6). [high]
- **`0xFFF0F300`** `rtty_tx_abort_key` (`sub_FFF0F300`) — Requests the abort of a running RTTY transmission and returns key result 4. [high]
- **`0xFFF0F30B`** `rtty_bank_key_press` (`sub_FFF0F30B`) — Arms 0xFFF0F31F as the key-release action for the memory bank key. [high]
- **`0xFFF0F31F`** `rtty_bank_toggle` (`sub_FFF0F31F`) — Toggles between memories 1-4 and 5-8 (C10F b6) and redraws the screen. [high]
- **`0xFFF0F33C`** `rtty_decode_screen_active` (`sub_FFF0F33C`) — Returns 1 when screen 0x12 is in use, the channel is not blank and the receive or transmit mode is RTTY or RTTY-R; the condition for running the modem. [high]
- **`0xFFF0F37D`** `dial_init` (`sub_FFF0F37D`) — Initialises the main-dial state: copies the present dial counter B5BF and the two encoder counters B5C2/B5C3 from the controller status block to their last-value copies B1E7, B1EA and B1EB, and clears the flags 8D58, the locked-movement sum 2C34 and 8D60; 8D5F is set to 0x14. [high]
- **`0xFFF0F3E5`** `dial_accum_clear` (`sub_FFF0F3E5`) — Clears the partial-step accumulator 8D5B, so that the next step needs a full detent count. [high]
- **`0xFFF0F3EF`** `dial_read_delta` (`sub_FFF0F3EF`) — Compares the 16-bit dial counter B5BF from the controller with the last value B1E7; stores the magnitude (maximum 255) in 8D59, the direction in 8D5D b7 and the speed class (0 or 1) from B5C1 in 8D5A. Returns 1 when the dial has moved. [high]
- **`0xFFF0F487`** `main_dial_dispatch` (`sub_FFF0F487`) — Routes a dial movement to whatever the screen uses it for: factory adjustment, quick-menu item, RTTY threshold, notch position, tone, digital code, tuning step, filter width, memory number, DR list, scan direction, menu cursor or value, playback position, and for the normal operating screens VFO tuning (0xFFF0F85A). Movement is discarded while a beep pattern 1-4 or 6 plays, a long key press is pending or the panel is touched (AAFC b7, b3), the 1750 Hz burst or a tuner cycle runs, an SWR measurement or duplicate call check is active, XFC lock (D5A8 b0) or the panel lock is on (the panel lock also shows notice 5), or an SD job blocks operation. With the panel lock off, movement that no user has taken (8D60 still 1) is added up in 2C34 while alarm beep pattern 7 or 8 plays, and 7 counts in one direction stop the alarm with 0xFFF05D70. [high]
- **`0xFFF0F7FF`** `dial_discard_step` (`sub_FFF0F7FF`) — Used for screens that ignore the dial: reads the movement with divisor 14 and clears the accumulator after each full step. [high]
- **`0xFFF0F811`** `dial_discard_xfc` (`sub_FFF0F811`) — Reads the movement with divisor 7 and ignores the result; used while D5A8 b0 (XFC request) is set. [high]
- **`0xFFF0F81C`** `tuning_step_hz` (`sub_FFF0F81C`) — Returns the step size in Hz of index 0-24 from table 0xFFF7DE14. [high]
- **`0xFFF0F82B`** `round_freq_to_step` (`sub_FFF0F82B`) — Rounds a frequency down to a multiple of the step's rounding value (second word of 0xFFF7DE14) and returns 1 if it changed. [high]
- **`0xFFF0F85A`** `dial_tune_vfo` (`sub_FFF0F85A`) — Default use of the dial: finds the row of 0xFFF9841C for the present step setting, multiplies the divisor by 4 when 1/4 tuning (C0CF b5) is on in SSB-data, CW or RTTY and the step is 1 or 10 Hz (rows 0 and 1), and tunes by the slow step or, for fast rotation, the step chosen by MAIN DIAL Auto TS (C2CE). During a scan the movement goes to 0xFFF39EE5. [high]
- **`0xFFF0F91E`** `mode_has_quarter_tuning` (`sub_FFF0F91E`) — Returns 1 for filter groups 1-3 (SSB data, CW, RTTY) of the given operating record. [high]
- **`0xFFF0F940`** `tune_step_and_store` (`sub_FFF0F940`) — Records the band-edge state, tunes with 0xFFF0F95F, stores the frequency with 0xFFF3EEC4 and, for steps below 1 MHz, sounds the band-edge beep if the state changed. [high]
- **`0xFFF0F95F`** `tune_by_step` (`sub_FFF0F95F`) — Changes the working frequency D5C1 by the accumulated number of steps: rounds to the step first, multiplies the step by the count and wraps at the receive band edges. For 1 and 2 MHz steps it keeps the kHz part and searches the next MHz that lies inside a band. [high]
- **`0xFFF0FA48`** `dial_locked` (`sub_FFF0FA48`) — Returns 1 when the dial lock (C0CF b4) or 0xFFF2103B blocks tuning. With SPLIT LOCK (C2C4) the lock is lifted while XFC is held and enforced during split transmission. [high]
- **`0xFFF0FA8C`** `tune_steps_and_store` (`sub_FFF0FA8C`) — Loads step count (8D59) and direction (8D5D b7) from its arguments as if the dial had moved and calls 0xFFF0F940, so the frequency is stored and the band-edge beep can sound. [high]
- **`0xFFF0FAA4`** `tune_steps_no_store` (`sub_FFF0FAA4`) — Loads step count and direction from its arguments and calls only 0xFFF0F95F: the working frequency D5C1 changes but the caller has to store it. Returns the result of 0xFFF0F95F: 1 if the frequency wrapped at a band edge (always 0 for the 1 and 2 MHz steps); the scan uses it for a longer settle time. [high]
- **`0xFFF0FABC`** `dial_table_row` (`sub_FFF0FABC`) — Returns the row of 0xFFF9841C: C177[mode group] + 2 when the programmed step is on, 13 for MHz tuning, otherwise 0 or 1 for 1 Hz or 10 Hz tuning according to C0CF b6. [high]
- **`0xFFF0FB06`** `default_tuning_step` (`sub_FFF0FB06`) — Returns the default step index of a mode group from 0xFFF98454; AM/FM-type groups 4 and 5 use the region table 0xFFF9845B. [high]
- **`0xFFF0FB37`** `default_tuning_steps_load` (`sub_FFF0FB37`) — Fills C177-C17D with the default step of each of the seven mode groups. [high]
- **`0xFFF0FB52`** `band_edge_beep` (`sub_FFF0FB52`) — With argument 0 remembers the transmit-band index of the displayed frequency in 8D5E; with 1 compares it and sounds beep 0x0F when a band was entered or changed and 0x10 when it was left. Off when C2B8 is 0; user edges are used for settings 2 and 3. [high]
- **`0xFFF0FBD1`** `dial_scan_direction` (`sub_FFF0FBD1`) — During a scan sets the scan direction C100 b4 from the dial direction and D5C0 = 1 (change requested). [high]
- **`0xFFF0FBFC`** `dial_tone_scan_direction` (`sub_FFF0FBFC`) — During a tone scan sets its direction bit C100 b3 from the dial, unless XFC is held or a pop-up takes the movement (0xFFF11D35). [high]
- **`0xFFF0FC3C`** `dial_quick_item` (`sub_FFF0FC3C`) — Changes the quick-menu item D928 with its own divisor and limits from table 0xFFF87280 (8- or 16-bit) and commits it with 0xFFF3D0BA. [high]
- **`0xFFF0FCB8`** `dial_menu_cursor` (`sub_FFF0FCB8`) — Dial use for menu types 1-4: type 1 moves the menu page (0xFFF2C025), 2 and 3 move the cursor (0xFFF2BEFF) with divisor 14, type 4 changes the item value through 0xFFF0FD07. [high]
- **`0xFFF0FD07`** `dial_set_item_value` (`sub_FFF0FD07`) — Changes the open set-mode item 341E (or its second field 3420) with the divisor from table 0xFFF81D1C, using 0xFFF2C2D2. [high]
- **`0xFFF0FD73`** `dial_popup_choice` (`sub_FFF0FD73`) — Moves the selection of the option pop-up number 07AC with 0xFFF36FF1, divisor 14. [med]
- **`0xFFF0FDA2`** `dial_list_af7a` (`sub_FFF0FDA2`) — Moves the list index AF7A (0 to AF7B) with 0xFFF2428F, divisor 14, and redraws. [high]
- **`0xFFF0FDCF`** `dial_character_select` (`sub_FFF0FDCF`) — On the text-edit screen (05E8 = 2-4) moves through the character table with 0xFFF1612A, divisor 14. [med]
- **`0xFFF0FDFC`** `dial_playback_seek` (`sub_FFF0FDFC`) — During voice playback moves the play position by 1/320 of the file per step with 0xFFF6BDA3, divisor 7. [med]
- **`0xFFF0FE1D`** `dial_list_d61a` (`sub_FFF0FE1D`) — For menu type 6 moves cursor D61A (0xFFF4B361), for type 7 cursor D61C (0xFFF4B3A5), divisor 14; clears the accumulator at the end of the list. [high]
- **`0xFFF0FE5C`** `dial_index_c0fd` (`sub_FFF0FE5C`) — Moves the index C0FD through 0-3 with 0xFFF2CE24, divisor 14. [high]
- **`0xFFF0FE8B`** `clamp_add_u8` (`sub_FFF0FE8B`) — Adds or subtracts a count to an 8-bit variable, limits it to minimum/maximum without wrap-around and returns 1 when it changed. [high]
- **`0xFFF0FED0`** `clamp_add_u16` (`sub_FFF0FED0`) — Same operation for a 16-bit variable with 16-bit limits. [high]
- **`0xFFF0FF15`** `dial_rtty_threshold` (`sub_FFF0FF15`) — On screen 0x13 changes the RTTY decode threshold C10E between 0 and 15, divisor 14. [high]
- **`0xFFF0FF68`** `dial_adjust_level` (`sub_FFF0FF68`) — Common 8-bit level change with divisor 1: applies the dial count to *p within the given limits and requests a redraw (D5AB bits 6 and 4). [high]
- **`0xFFF0FFB8`** `dial_level_c111` (`sub_FFF0FFB8`) — Applies 0xFFF0FF68 to C111, 0-255; used for menu type 0xB while AF88 is set. [high]
- **`0xFFF0FFC5`** `dial_level_c110` (`sub_FFF0FFC5`) — Applies 0xFFF0FF68 to C110, 0-255, on screen 0x0F unless a pop-up is open. [high]
- **`0xFFF0FFDE`** `dial_notch_position` (`sub_FFF0FFDE`) — On screen 0x1F moves the manual notch position C19E (1-255) if the channel is not blank and the mode has a notch; continues in 0xFFF10000 with divisor 1. [high]
- **`0xFFF10000`** `dial_notch_position_div` (`sub_FFF10000`) — Body of the notch adjustment with a caller-supplied divisor: starts from the effective position 0xFFF214F3(1) and adds the dial count with 0xFFF0FE8B. [high]
