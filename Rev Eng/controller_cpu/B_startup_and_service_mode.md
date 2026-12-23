# Start-up, power-on key modes and factory test

Runs at the beginning of the main task. It initialises the hardware, reads the keys held at power-on and selects one of the start modes: normal operation, touch calibration, an identification beacon or a built-in factory test of keys, knobs, LEDs, LCD, speakers and microphone socket.

## How it works

Start mode (0x20001E24, also byte 0 of the report to the Main CPU):

| Mode | Keys held at power-on | Action |
|---|---|---|
| 0 | none of the combinations | normal operation |
| 1 | MPAD + XFC + DR + QUICK, AF knob 0x20-0x40, RF/SQL knob 0xC0-0xE0 | sends `ICOM INC. (C)2013` (record 0x50) every 0.5 s, nothing else |
| 4 | MIC/RF PWR + QUICK, or command byte 2 | touch-screen calibration, four corner points, stored in flash at 0x080BF800 |
| 5 | CLEAR + NOTCH | factory test from step 0 (keys) |
| 6 | CLEAR + NOTCH + NB | from step 17 (knobs) |
| 7 | CLEAR + NOTCH + P.AMP/ATT | from step 32 (LCD) |
| 8 | CLEAR + NOTCH + MENU | from step 42 (speakers and microphone) |

Factory test steps (0x20001FBA), captions from the table at 0x08031ED0 (12 bytes per step): 0-16 keys, 17 dial click, 18/19 main dial, 20/21 RF/SQL knob, 22/23 AF knob, 24/25 BANK, 26/27 M-CH, 28-31 LEDs TX, RX, PBT, RIT, 32-41 LCD patterns, contrast, backlight and LED brightness, 42-44 internal speaker, external speaker, headphones, 45-54 paddle, microphone keys, AF and SQL outputs, HM-151, F-INP key, PTT, microphone signal, 55 `PUSH MPAD KEY TO TW CAL MODE`. MPAD goes forward, XFC back.

The key test also gives the front-panel key matrix. Test table 0x08065420 holds one byte per step, low nibble = byte offset from 0x20001E32, high nibble = bit:

| Step | Key | Report bit |
|---|---|---|
| 0 | CLEAR | 0x20001E33 bit 7 |
| 1 | RIT | 0x20001E33 bit 6 |
| 2 | MENU | 0x20001E33 bit 3 |
| 3 | NB | 0x20001E33 bit 2 |
| 4 | NR | 0x20001E34 bit 7 |
| 5 | NOTCH | 0x20001E34 bit 6 |
| 6 | SET | 0x20001E34 bit 3 |
| 7 | AUTOTUNE/RX>CS | 0x20001E34 bit 1 |
| 8 | SPEECH/LOCK | 0x20001E32 bit 5 |
| 9 | TUNER/CALL | 0x20001E33 bit 5 |
| 10 | MIC/RF PWR | 0x20001E33 bit 4 |
| 11 | SPEED/PITCH | 0x20001E33 bit 1 |
| 12 | P.AMP/ATT | 0x20001E33 bit 0 |
| 13 | DR | 0x20001E34 bit 5 |
| 14 | QUICK | 0x20001E34 bit 2 |
| 15 | XFC | 0x20001E32 bit 6 |
| 16 | MPAD | 0x20001E32 bit 7 |

Other input bits seen in the tests: 0x20001E35 bit 5 DOT, bit 4 DASH, bit 3 HM-151 present, bit 2 dial-click switch, bit 1 PTT, bit 0 jack detect (PA8); 0x20001E36 bit 7 MIC UP, bit 6 MIC DOWN.

### Serial link to the Main CPU

USART3, 38400 baud 8N1. Frame: `FE <offset> <data...> FD`; in data, bytes FD-FF are sent as `FF` followed by the byte minus 0xF0 (0D-0F).

- Main CPU to controller: two-byte big-endian offset and data, written into the 952-byte record image at 0x200017B4. Special first bytes: F0 = send the full report, F1 = acknowledge, F2 = no action, F8 = sets 0x20001F8C bit 7.
- Controller to Main CPU: one-byte offset and the changed part of the 32-byte report at 0x20001E24; F1 answers F0, F0 is repeated every 10 ms at start-up until F1 arrives, for at most 0.3 s; 0x50 carries the mode-1 identification. An unchanged report byte 0 is repeated every 0.1 s as a sign of life.

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| 0x20001E24 | report byte 0, start mode | 0x080643B8 |
| 0x20001E32-36 | key and input bits | 0x0806442C, 0x08064DA4 |
| 0x20001E38-3A | touch key | 0x08066B96 |
| 0x20001E3B/3C, 3D | main-dial count (big-endian), dial speed class 0-2 | 0x08065290, 0x080323AC |
| 0x20001E3E / 3F | M-CH and BANK counters | table 0x08065434 |
| 0x20001E40 / 41 | AF and RF/SQL knob positions | table 0x0806543C |
| 0x20001E43 | microphone keypad code | 0x08064F6A |
| 0x200017B4 | record byte 0: 1 = firmware update, 2 = calibrate | 0x080647CE, 0x080647F6 |
| 0x200017B5-BB | LEDs, port E outputs, dial sensitivity, two brightness values, contrast, record type | 0x08031B00, 0x08031182, 0x08031DD8 |
| 0x20001FBA | factory test step | 0x08064C28 |
| 0x20001F5C / F64 | previous and newly pressed key bits | 0x080652EE |

## Interfaces

- Entered from the main task 0x08066AB6; mode 4 and the normal loop are described in B_rtos_tasks_and_drivers.md.
- Update command: `check_enter_update_command` jumps to the bootloader session at 0x0800151A (A_bootloader.md).
- Uses the input drivers and serial routines at 0x080315E4-0x08032DC8 (A range).

## Open questions

- What a PC or jig does with the mode-1 identification is unknown; the combination with exact knob positions is meant to be hard to hit by accident.

## Functions

- **`0x08064390`** `app_hardware_init` (`sub_8064390`) — First step of the main task: PC pull-ups, `sub_8031148`, the TIM4 PWM, then `sub_80643B8` and the host link in `sub_8064C00`. If the power-on key check chose mode 1 it never returns and only services the serial transmitter, which then repeats the `ICOM INC. (C)2013` identification every 0.5 s. [high]
- **`0x080643B8`** `app_state_init` (`sub_80643B8`) — Loads the default display record, copies the 32-byte report image 0x08064828 to 0x20001E24, initialises display, inputs, dial, scroll engine and touch, samples the inputs for 50 ticks of 0x20001F10 (0.1 s) and stores the start mode found by `sub_806442C` in 0x20001E24. [high]
- **`0x0806442C`** `detect_power_on_key_combo` (`sub_806442C`) — Compares the debounced key bytes 0x20001E32-34 with fixed combinations, requiring all other keys released: CLEAR+NOTCH returns 5, with NB 6, with P.AMP/ATT 7, with MENU 8 (factory test, different entry points); MIC/RF PWR+QUICK returns 4 (touch calibration); MPAD+XFC+DR+QUICK with the AF knob at 0x20-0x40 and the RF/SQL knob at 0xC0-0xE0 returns 1 (identification beacon). Anything else returns 0, normal operation. [high]
- **`0x08064790`** `display_record_defaults` (`sub_8064790`) — Clears the 952-byte receive image 0x200017B4, fills it from the ROM default 0x08064848 and copies it to the shadow 0x200013FC and the drawing copy 0x20001044. [high]
- **`0x080647CE`** `check_enter_update_command` (`sub_80647CE`) — If the Main CPU has written 1 to record byte 0 (0x200017B4), waits until task 10 is neither running nor ready (state 2 keeps it waiting) and then calls `boot_update_session` 0x0800151A in the boot sector; the loop never exits otherwise. [high]
- **`0x080647F6`** `check_calibrate_command` (`sub_80647F6`) — If record byte 0 is 2, sets mode 4 and runs the touch-screen calibration `sub_8030E6A(1)`; this is how the menu item Touch Screen Calibration reaches the panel. [high]
- **`0x08064824`** `usart1_irq_stub` (`nullsub_1`) — Stubbed USART1 interrupt handler (`App_USART1_IRQHandler`, vector table slot 53 / IRQ 37 at 0x080040D4): single `BX LR` return. [high]
- **`0x08064C00`** `host_link_init` (`sub_8064C00`) — Initialises USART3 at 38400 baud and its buffers, the encoder interrupt and TIM6, clears the three key bytes 0x20001E32-34 and sends the first request to the Main CPU through `sub_8032918`. [high]
- **`0x08064C28`** `factory_test_main` (`sub_8064C28`) — Factory test sequencer, entered instead of the normal loop in modes 5-8. The step number is 0x20001FBA and starts at 0, 17, 32 or 42. Runs the key and knob steps in `sub_8064DA4`, then lets MPAD step forward and XFC back through the LED (28-31) and LCD (32-41) checks, then speakers (`sub_8064E9C`) and microphone (`sub_8064F6A`). Step 56 ends in mode 4, touch calibration. [high]
- **`0x08064DA4`** `factory_test_keys_and_knobs` (`sub_8064DA4`) — Steps 0-27. For 0-16 exactly the key bit given by table 0x08065420 must be held for two timer counts; 17 waits for the dial-click switch; 18/19 count the main dial; 20-23 need the RF/SQL and AF knobs at 0xFD or more and below 3; 24-27 turn the BANK and M-CH knobs by 5 clicks. Each success advances the step and redraws. [high]
- **`0x08064E9C`** `factory_test_speakers` (`sub_8064E9C`) — Steps 42-44 (INT SP, EXT SP, HEAD PHONE): sets the audio switch outputs PE0/PE1 and lets the operator go on with MPAD only if the jack-detect input PA8 has the right level (low for the internal speaker, high for the other two); XFC goes back. [high]
- **`0x08064F6A`** `factory_test_microphone` (`sub_8064F6A`) — Steps 45-54: paddle DOT and DASH, MIC UP and DOWN, AF OUT and SQL OUT (input PA11, with PE7 raised for the squelch step), HM-151 detection, F-INP/ENT key code 65 in 0x20001E43, PTT and MIC signal. Sets the microphone port outputs PE7-PE10 for every step; MPAD skips forward (in the PA11 steps 49, 50 and 54 only while PA11 is high, which is the only way on), XFC steps back. [high]
- **`0x08065252`** `test_wait_knob_clicks` (`sub_8065252`) — Waits until the BANK (0x20001E3F) or M-CH (0x20001E3E) counter has moved 5 counts from its starting value, up for steps 24 and 26, down for 25 and 27. [high]
- **`0x08065290`** `test_wait_main_dial` (`sub_8065290`) — Waits until the 16-bit main-dial count 0x20001E3B/3C has changed by 36, upward in step 18 and downward in step 19. [high]
- **`0x080652EE`** `test_detect_new_keys` (`sub_80652EE`) — For the five key bytes 0x20001E32-36 stores the newly pressed bits (changed and now set) in 0x20001F64 and remembers the current state in 0x20001F5C. [high]
- **`0x08065312`** `test_poll_inputs` (`sub_8065312`) — One input scan for the test mode: ADC and resistor-ladder keys, direct keys on ports A, B and D, squelch and microphone inputs, then clears bits 0-1 of 0x20001E36. [high]
- **`0x0806533C`** `test_show_step` (`sub_806533C`) — Requests a redraw of the current test step and sets LEDs, contrast and backlight for it: steps 28-31 light TX, RX, PBT or RIT alone at brightness 255; steps 36-41 drive contrast 0/255, backlight 0/255 and all four LEDs (0xF0) at brightness 0/255; all other steps use contrast 128, backlight 128 and LEDs off. [high]
