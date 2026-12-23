# Power-on, factory reset, shutdown and special start-up modes

This part (0xFFF1B5F8-0xFFF1D6D6) is the supervisor of the Main CPU. The RTOS task `sub_FFF42FC7` enters it once at `cold_start` (0xFFF1B612). It decides whether the radio switches on or stays in standby, initialises every subsystem, checks the EEPROM signatures, performs all/partial/VFO resets, recognises the power-on key combinations, shows the opening message, starts the worker tasks and runs one of three main loops. When the user switches off, it stops everything in order, saves the state and puts the processor into software standby.

## How it works

### Life cycle

```mermaid
flowchart TD
 A["cold_start FFF1B612: clocks, ports, bus, EEPROM"] --> B{"why did we start?"}
 B -->|"was on (D610.7) or fatal reset"| C["power_on_supervisor FFF1C0A5"]
 B -->|"was off, or supply missing"| S["standby loop (chunk FFF1CF43)"]
 C --> D["power_up_init FFF1B771: drivers, signatures, resets, key combinations"]
 D --> E["session_init FFF1B9B1: settings to subsystems, opening message"]
 E --> F["start tasks 4,7,5,6,8,9,0xB"]
 F --> G{"mode"}
 G -->|normal| H["main loop FFF28C7C"]
 G -->|adjustment| I["FFF28ED0"]
 G -->|cloning| J["FFF28FBC"]
 H --> K["shutdown_sequence FFF1CD23"]
 I --> K
 J --> K
 K -->|"restart request D5B8 (reset from the menu, clone end, ..)"| E
 K -->|"power off"| S
 S -->|"power key IRQ0, CI-V power-on, IRQ1"| A
```

A **session** is one pass from `session_init` to `shutdown_sequence`. Software functions that need a restart (reset from the Set menu, entering cloning, emergency mode) do not reset the chip: they call `request_restart` (0xFFF1CF2E) with a reason in 0xD5B8.

| 0xD5B8 | Reason |
|---|---|
| 1 | adjustment mode |
| 2 | reload adjustment data, settings and VFO state from EEPROM |
| 3 | all reset (from the menu) |
| 4 / 5 | emergency mode on / off |
| 6 | controller in boot/recovery state, link restarted with 0xAAF7 = 1 |
| 7 | controller recovered |
| 8 | partial reset (from the menu) |

### Start decision

`cold_start` reads the power byte (EEPROM 0x1FBC0) into 0xD610; bit 7 = "was switched on". It then combines three facts: the signatures in EEPROM, the watchdog reset flag, and the value of register 0x8C289 (flash write-protect register), which the firmware reuses as a note across resets: 3 = intentional reset because the controller did not answer, 2 = normal. If the supply-present input PORT3.4 is low the set always goes to standby with 0xD612 = 1. With an invalid EEPROM the CI-V settings are forced to baud item 5 (Auto), address 0x88 and transceive on before the serial port is opened.

### EEPROM signatures and reset types

| EEPROM | Content | Meaning |
|---|---|---|
| 0x1FBC0 | 1 byte | power flag, bit 7 = on |
| 0x1FBF0 | `SX3393 V4.01-E00` (16) | user memory valid. First 7 bytes replaced by `Partial` = partial reset pending, by `VFO Rst` = VFO reset pending, all 0xFF = all reset pending |
| 0x1FFE0 | `SX3393 V0.70-000` (16) | adjustment data valid |
| 0x1E390 | `IcomCloneFormat3` (16) | clone data layout valid |
| 0x1C385 | 1 or 2 | sub-format of the memory area |
| 0x1FBE0, 0x1DE80 | index and 8 records | VFO state journal, see `M04_keyer_levels_and_audio_control.md` |

Each reset writes its marker first and the good signature last. If power fails in between, the next start sees the marker and does the reset again.

| Reset | Trigger | What is cleared |
|---|---|---|
| All | key combination, bad signature, bad clone format, changed region code (0xFFF2927C), menu | everything incl. memory channels, call signs, repeater list, keyer memories, DTMF, and all set-mode items |
| Partial | `Partial` marker, menu | operating settings, VFO state, scan and set-mode items; memory channels, call signs and lists are kept |
| VFO | `VFO Rst` marker (left by a data conversion) | only VFO contents and scan state |

### Power-on key combinations

All need a start out of standby (0xD613 = 1); they are ignored on the first start after the supply was connected or after a chip reset. The key names follow from the action table in `M04_key_and_touch_dispatch.md`. Bits are in the controller status block 0xB5B6-0xB5B8. Bit 0xB5B6.6 has no normal action and is most likely the power key itself.

| Combination | Bits | Function | Message shown (0xFFF24ECC number) |
|---|---|---|---|
| SPEECH/LOCK + MPAD + SET | B6.5, B6.7, B8.3 | All reset | 3 ALL RESET |
| SPEECH/LOCK + P.AMP/ATT, while locked, region flag 0xAF1C.0 | B6.5, B7.0 | Auto repeater set (region-dependent) | 7 Auto Repeater Set |
| TUNER, region flag 0xAF1C.4 | B7.5 | toggle Emergency mode | 6 Emergency (4.630 MHz) |
| SPEED/PITCH + MIC/RF PWR, with service input PORT1.2 low | B7.1, B7.4 | adjustment mode | 1 ADJUST |
| MIC/RF PWR + DR, PORT1.2 low | B7.4, B8.5 | DV check mode | 13 (0xD) DV Check |
| NOTCH + MPAD + PWR | B8.6, B6.7, B6.6 | repeater control for this session | 10 (0xA) Repeater Control |
| SPEECH/LOCK + MIC/RF PWR + PWR | B6.5, B7.4, B6.6 | toggle DV voice-error display (kept in 0xC0D0.0) | 11 (0xB) Voice Error Display |
| SET + DR | B8.3, B8.5 | toggle digital carrier sense | 12 (0xC) |
| DR + QUICK | B8.5, B8.2 | temporary USB serial setting | 9 USB Serial Set |
| MPAD + MIC/RF PWR + P.AMP/ATT + QUICK exactly, and first MY call sign = `THGIRYPOC` (COPYRIGHT backwards) | B6.7, B7.4, B7.0, B8.2 | hidden copyright screen `ICOM INC. (C)2013` | full screen |
| AUTOTUNE/RX>CS + DR + PWR | B8.1, B8.5, B6.6 | controller recovery (0xAAF7) | - |

Message 2 is the normal opening message (Opening Message item 0xC333), 4 is PARTIAL RESET. A message is on screen for about 2.4 s: it is drawn, then replaced after 0.8 s by its second form and removed after another 1.5 s.

### Shutdown and standby

`shutdown_sequence` releases the transmitter, stops the band scope, voice transmission and decoding, keeps calling the hardware services until the transmitter is idle and CI-V output is finished, at least 0, 60, 380 or 1500 ms (timer 0xDA54) depending on the serial tuner job 0x893A, and waits for running speech at most 3 s, closes the SD card and the recorder, and flushes the VFO state. The standby chunk then clears the power flag, stops SCI, I2C and timers, waits 100 ms (10 x `delay_50us(200)`), sets all ports to their off state and executes software standby (SBYCR = 0xCF00). It wakes on IRQ0 (power key, PORT1.0), IRQ1 (PORT1.1) or IRQ2 (CI-V line activity). After CI-V activity it listens 200 ms for a power-on command (`sub_FFF0C01C`, flag 0x8A39) and goes back to sleep if none arrives.

If the supply voltage disappears while running, IRQ4 (PORT3.4) forces an immediate watchdog reset, and the next start stays in standby.

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| 0xAAF2, 0xAAF3 | all reset / partial reset done, for the message | `sub_FFF1B771` |
| 0xAAF4, 0xAAF5, 0xAAF6 | auto repeater, DV check, USB serial start modes | combo functions |
| 0xAAF7 | controller recovery start | `sub_FFF1C589` |
| 0xAAF8 | 0 cold, 1 running, 2 standby, 3 CI-V listening in standby | `sub_FFF1CF3E` |
| 0xAAF9 | initialisation running (shutdown must skip the orderly part) | `sub_FFF1CD23` |
| 0xAAFA | wake-up confirmed | `isr_vec_064` |
| 0xD5B7 | 0 normal, 1 adjustment, 3 waiting for controller, 4 copyright screen | `sub_FFF1C24C`, `sub_FFF1C3DE` |
| 0xD5B9 | power off requested | main loops |
| 0xD610 / 0xD611 | power byte and its saved copy | `sub_FFF1D47D` |
| 0xD612 | supply-present input is low | `sub_FFF1B612` |
| 0xD613 | 0 = first start after a chip reset, 1 = woken from standby | `sub_FFF42FC7` |
| 0xE9E0 | b1 carrier sense toggled, b2 voice error, b3 repeater control | combo functions |

### Set-mode items (ROM table 0xFFF81D1C, 260 records of 32 bytes)

Record: +0 RAM address, +4 size, +8 default, +0x10 maximum, +0x14 apply function. The names come from the matching name table in the controller firmware (0x080559A4). Values are item indexes; levels are 0-255. This is the list written by a reset.

| RAM | Item | Default | Max | RAM | Item | Default | Max |
|---|---|---|---|---|---|---|---|
| 0xC2B3 | Monitor | 0 | 1 | 0xC331 | VOICE TX Name Display | 1 | 1 |
| 0xC2B4 | Monitor Level | 128 | 255 | 0xC332 | KEYER Memory Display | 1 | 1 |
| 0xC2B5 | Beep Level | 128 | 255 | 0xC333 | Opening Message | 1 | 1 |
| 0xC2B6 | Beep Level Limit | 1 | 1 | 0xC334 | Power ON Check | 1 | 1 |
| 0xC2B7 | Beep (Confirmation) | 1 | 1 | 0xC335 | Display Language | 0 | 1 |
| 0xC2B8 | Band Edge Beep | 1 | 3 | 0xC336 | System Language | 0 | 1 |
| 0xC2B9 | RF/SQL Control | 2 | 2 | 0xC337 | GPS Time Correct | 1 | 1 |
| 0xC2BA | TX Delay (HF) | 0 | 5 | 0xC338 | UTC Offset | 0 | 168 |
| 0xC2BB | TX Delay (5M) | 0 | 5 | 0xC33A | Clock Display | 0 | 1 |
| 0xC2BC | TX Delay (7M) | 0 | 5 | 0xC33B | Auto Power OFF | 0 | 4 |
| 0xC2BD | TX Delay (144M) | 0 | 5 | 0xC433 | Save Form | 0 | 1 |
| 0xC2BE | TX Delay (43M) | 0 | 5 | 0xC33C | Auto Reply | 0 | 2 |
| 0xC2BF | Time-Out Timer | 0 | 5 | 0xC33D | DV Data TX | 1 | 1 |
| 0xC2C0 | PTT Lock | 0 | 1 | 0xC33E | Digital Monitor | 0 | 2 |
| 0xC2C1 | Quick SPLIT | 1 | 1 | 0xC33F | Digital Repeater Set | 1 | 1 |
| 0xC2C4 | SPLIT LOCK | 0 | 1 | 0xC340 | RX Call Sign Write | 0 | 1 |
| 0xC2C5 | One Touch Repeater | 0 | 1 | 0xC341 | RX Repeater Write | 0 | 1 |
| 0xC2C6 | Auto Repeater | 1 | 2 | 0xC342 | DV Auto Detect | 0 | 1 |
| 0xC2C7 | Tuner (Auto Start) | 0 | 1 | 0xC343 | RX Record (RPT) | 0 | 1 |
| 0xC2C8 | Tuner (PTT Start) | 0 | 1 | 0xC344 | BK | 0 | 1 |
| 0xC2C9 | Tuner Preset Memory Clear | 0 | 2 | 0xC345 | EMR | 0 | 1 |
| 0xC2CA | [TUNER] Switch | 1 | 1 | 0xC346 | EMR AF Level | 128 | 255 |
| 0xC2CB | [SPEECH/LOCK] Switch | 0 | 1 | 0xC347 | Standby Beep | 1 | 2 |
| 0xC2CC | Lock Function | 0 | 1 | 0xC348 | GPS TX Mode | 0 | 2 |
| 0xC2CD | Memopad Numbers | 0 | 1 | 0xC349 | GPS Auto TX | 0 | 8 |
| 0xC2CE | MAIN DIAL Auto TS | 2 | 2 | 0xC34A | GPS Select | 1 | 2 |
| 0xC2CF | MIC Up/Down Speed | 1 | 1 | 0xC34B | GPS Receiver Baud Rate | 0 | 1 |
| 0xC2D0 | [NOTCH] Switch (SSB) | 2 | 2 | 0xC34C | GPS Indicator | 1 | 1 |
| 0xC2D1 | [NOTCH] Switch (AM) | 2 | 2 | 0xC34D | Position Format | 0 | 1 |
| 0xC2D2 | SSB/CW Sync Tuning | 0 | 1 | 0xC34E | Altitude/Distance Units | 0 | 1 |
| 0xC2D3 | CW Normal Side | 0 | 1 | 0xC34F | Speed Units | 0 | 2 |
| 0xC2D4 | VOICE 1st Menu | 1 | 1 | 0xC350 | Alarm Area (Group) | 250 | 59990 |
| 0xC2D5 | KEYER 1st Menu | 1 | 1 | 0xC352 | Alarm Area (RX/Memory) | 2 | 2 |
| 0xC2D6 | Speaker Out | 1 | 1 | 0xC353 | GPS Logger | 0 | 1 |
| 0xC2D7 | MIC AF Out | 0 | 1 | 0xC354 | Record Interval | 0 | 4 |
| 0xC2D8 | RC MIC [F-1] | 12 | 22 | 0xC355 | GPS Sentence | 0 | 1 |
| 0xC2D9 | RC MIC [F-2] | 13 | 22 | 0xC356 | GPS Sentence | 1 | 1 |
| 0xC2DA | Mode Select | 1 | 1 | 0xC357 | GPS Sentence | 0 | 1 |
| 0xC2DB | Mode Select | 1 | 1 | 0xC358 | GPS Sentence | 0 | 1 |
| 0xC2DC | Mode Select | 1 | 1 | 0xC359 | GPS Sentence | 0 | 1 |
| 0xC2DD | Mode Select | 1 | 1 | 0xC35A | GPS Sentence | 0 | 1 |
| 0xC2DE | Mode Select | 1 | 1 | 0xC3A7 | Data Extension | 0 | 1 |
| 0xC2DF | Mode Select | 1 | 1 | 0xC3A8 | Time Stamp | 0 | 2 |
| 0xC2E0 | Mode Select | 1 | 1 | 0xC3A9 | Altitude | 0 | 1 |
| 0xC431 | P-OFF (With No Controller) | 1 | 1 | 0xC3AA | GPS-A Symbol | 0 | 3 |
| 0xC2E6 | REF Adjust | 128 | 255 | 0xC3AB | GPS-A Symbol No.1 | 768 | 16384 |
| 0xC2E7 | SSB RX HPF/LPF | 0 | 20 | 0xC3AD | GPS-A Symbol No.2 | 2560 | 16384 |
| 0xC2EE | SSB RX HPF/LPF | 25 | 25 | 0xC3AF | GPS-A Symbol No.3 | 10240 | 16384 |
| 0xC2F5 | SSB RX Bass | 5 | 10 | 0xC3B1 | GPS-A Symbol No.4 | 8960 | 16384 |
| 0xC2FA | SSB RX Treble | 5 | 10 | 0xC3B3 | SSID | 0 | 42 |
| 0xC2E8 | AM RX HPF/LPF | 0 | 20 | 0xC3DF | REC Mode | 0 | 1 |
| 0xC2EF | AM RX HPF/LPF | 25 | 25 | 0xC3E0 | RX REC Condition | 1 | 1 |
| 0xC2F6 | AM RX Bass | 5 | 10 | 0xC3E1 | File Split | 1 | 1 |
| 0xC2FB | AM RX Treble | 5 | 10 | 0xC3E2 | PTT Auto REC | 0 | 1 |
| 0xC2E9 | FM RX HPF/LPF | 0 | 20 | 0xC3E4 | Skip Time | 2 | 3 |
| 0xC2F0 | FM RX HPF/LPF | 25 | 25 | 0xC3E5 | RX Call Sign SPEECH | 1 | 2 |
| 0xC2F7 | FM RX Bass | 5 | 10 | 0xC3E6 | RX>CS SPEECH | 1 | 1 |
| 0xC2FC | FM RX Treble | 5 | 10 | 0xC3E7 | S-Level SPEECH | 1 | 1 |
| 0xC2EB | DV RX HPF/LPF | 0 | 20 | 0xC3E8 | MODE SPEECH | 0 | 1 |
| 0xC2F2 | DV RX HPF/LPF | 25 | 25 | 0xC3E9 | SPEECH Language | 0 | 1 |
| 0xC2F9 | DV RX Bass | 5 | 10 | 0xC3EA | Alphabet | 0 | 1 |
| 0xC2FE | DV RX Treble | 5 | 10 | 0xC3EB | SPEECH Speed | 1 | 1 |
| 0xC2F8 | WFM RX Bass | 5 | 10 | 0xC3EC | SPEECH Level | 128 | 255 |
| 0xC2FD | WFM RX Treble | 5 | 10 | 0xC3ED | QSO Log | 0 | 1 |
| 0xC2EC | CW RX HPF/LPF | 0 | 20 | 0xC3EE | RX History Log | 0 | 1 |
| 0xC2F3 | CW RX HPF/LPF | 25 | 25 | 0xC3EF | Separator/Decimal | 0 | 2 |
| 0xC2ED | RTTY RX HPF/LPF | 0 | 20 | 0xC3F0 | Date | 0 | 2 |
| 0xC2F4 | RTTY RX HPF/LPF | 25 | 25 | 0xC3F1 | MAIN DIAL (SCAN) | 1 | 1 |
| 0xC2FF | SSB TX Bass | 5 | 10 | 0xC3F2 | SCAN Speed | 1 | 1 |
| 0xC304 | SSB TX Treble | 5 | 10 | 0xC3F3 | SCAN Resume | 1 | 1 |
| 0xC300 | AM TX Bass | 5 | 10 | 0xC3F4 | Pause Timer | 4 | 10 |
| 0xC305 | AM TX Treble | 5 | 10 | 0xC3F5 | Resume Timer | 2 | 6 |
| 0xC301 | FM TX Bass | 5 | 10 | 0xC3F6 | Repeat Time | 4 | 14 |
| 0xC306 | FM TX Treble | 5 | 10 | 0xC3F7 | Auto Monitor | 1 | 1 |
| 0xC303 | DV TX Bass | 5 | 10 | 0xC3F8 | Number Style | 0 | 4 |
| 0xC308 | DV TX Treble | 5 | 10 | 0xC3F9 | Count Up Trigger | 2 | 4 |
| 0xC309 | SSB TBW (WIDE) | 0 | 3 | 0xC3FA | Present Number | 1 | 9999 |
| 0xC30A | SSB TBW (WIDE) | 3 | 3 | 0xC3FC | Side Tone Level | 128 | 255 |
| 0xC30B | SSB TBW (MID) | 2 | 3 | 0xC3FD | Side Tone Level Limit | 1 | 1 |
| 0xC30C | SSB TBW (MID) | 1 | 3 | 0xC3FE | Keyer Repeat Time | 2 | 60 |
| 0xC30D | SSB TBW (NAR) | 3 | 3 | 0xC3FF | Dot/Dash Ratio | 30 | 45 |
| 0xC30E | SSB TBW (NAR) | 0 | 3 | 0xC400 | Rise Time | 1 | 3 |
| 0xC30F | VSEND Select | 2 | 2 | 0xC401 | Paddle Polarity | 0 | 1 |
| 0xC310 | External Keypad (VOICE) | 0 | 1 | 0xC402 | Keyer Type | 2 | 2 |
| 0xC311 | External Keypad (KEYER) | 0 | 1 | 0xC403 | MIC Up/Down Keyer | 0 | 1 |
| 0xC312 | External Keypad (RTTY) | 0 | 1 | 0xC404 | RTTY Decode USOS | 1 | 1 |
| 0xC313 | USB Audio SQL | 0 | 1 | 0xC405 | RTTY Decode New Line | 0 | 1 |
| 0xC314 | ACC/USB Output Select | 0 | 1 | 0xC406 | RTTY TX USOS | 1 | 1 |
| 0xC315 | ACC/USB AF Level | 128 | 255 | 0xC407 | Time Stamp | 1 | 1 |
| 0xC316 | ACC/USB IF Level | 128 | 255 | 0xC408 | Time Stamp (Time) | 0 | 1 |
| 0xC317 | ACC MOD Level | 128 | 255 | 0xC409 | Time Stamp (Frequency) | 1 | 1 |
| 0xC318 | DATA MOD Level | 128 | 255 | 0xC430 | Decode Log | 0 | 1 |
| 0xC319 | USB MOD Level | 128 | 255 | 0xC40A | File Type | 0 | 1 |
| 0xC31A | DATA OFF MOD | 2 | 3 | 0xC40B | Twin Peak Filter | 0 | 1 |
| 0xC31B | DATA MOD | 1 | 3 | 0xC40C | RTTY Mark Frequency | 2 | 2 |
| 0xC31C | CI-V Baud Rate | 5 | 5 | 0xC40D | RTTY Shift Width | 0 | 2 |
| 0xC31D | CI-V Address | 136 | 223 | 0xC40E | RTTY Keying Polarity | 0 | 1 |
| 0xC31E | CI-V Transceive | 1 | 1 | 0xD9C5 | Number of Graph Bar | 1 | 5 |
| 0xC432 | CI-V Output (for ANT) | 0 | 1 | 0xD9C4 | Measuring Step (one word per band segment, 0xD9C4-0xD9E6) | 0 | 3 |
| 0xC320 | USB2 Function | 0 | 2 | 0xC40F | DTMF Speed | 0 | 3 |
| 0xC321 | DATA1 Function | 3 | 3 | 0x36B0 | UTC OFFSET | 0 | 168 |
| 0xC322 | GPS Out | 0 | 1 | 0xD92B | GROUP | 0 | 24 |
| 0xC323 | DV Data/GPS Out Baud | 0 | 1 | 0xD92C | USE(FROM) | 0 | 1 |
| 0xC324 | RTTY Decode Baud | 3 | 4 | 0xD92D | DUP | 0 | 2 |
| 0xC325 | 96bps Mode | 0 | 1 | 0xD92E | POSITION | 0 | 2 |
| 0xC326 | LCD Contrast | 128 | 255 | 0xF1F3 | DATE | 0 | 0 |
| 0xC327 | LCD Backlight | 128 | 255 | 0xF1F4 | DATE | 0 | 0 |
| 0xC328 | Key Backlight | 128 | 255 | 0xF1F5 | DATE | 0 | 0 |
| 0xC329 | Meter Peak Hold | 1 | 1 | 0xF1F6 | TIME | 0 | 0 |
| 0xC32A | BW Popup (PBT) | 1 | 1 | 0xF1F7 | TIME | 0 | 0 |
| 0xC32B | BW Popup (FIL) | 1 | 1 | 0xF1F8 | TIME | 0 | 0 |
| 0xC32C | RX Call Sign Display | 1 | 2 | 0xF209 | GROUP | 0 | 26 |
| 0xC32D | RX Message Display | 1 | 1 | 0xBF36 | (unnamed) | 0 | 1 |
| 0xC32E | Reply Position Display | 1 | 1 | 0xC410 | (unnamed) | 1 | 2 |
| 0xC32F | TX Call Sign Display | 1 | 2 | 0xC411 | (unnamed) | 0 | 1 |
| 0xC330 | Scroll Speed | 1 | 1 | 0xC412 | (unnamed) | 1 | 2 |

Other values written by every reset: Mic Gain 0xC0D1 = 0x80, key speed 0xC0D2 = 0x55, CW pitch 0xC0D3 = 600 Hz, RF power 0xC2E1-0xC2E5 = 0xFF, voice recorder gains 0xC110/0xC111 = 0x80, NR levels 0xC417/0xC418 = 4, screen 0xC0D9 = 0.

## Interfaces

- `sub_FFF246FB` pumps the controller link; every "wait until shown" loop tests 0xB980.4 and 0xD5AB.0.
- Task numbers released at session start: 4, 7, 5, 6, 8, 9, 0xB (`sub_FFF005CF`).
- `sub_FFF28C7C`, `sub_FFF28ED0`, `sub_FFF28FBC` are the main loops; they return when 0xD5B8 or 0xD5B9 is set.
- The version pointers are used by the service screen and by the clone/CI-V identification.

## Open questions

- Resolved: `sub_FFF2927C` (`region_config_check`, `M06_main_loop_and_region.md`) returns 1 when the region code in `0xAF1A` changed or an old receive segment is no longer covered; `sub_FFF0D6E7` (`map_rev_differs`, `M02_clone_and_icf_files.md`) returns 1 when EEPROM map revision byte `0x1C385 != 2`.
- `sub_FFF1C302` always returns 0: the partial-reset key combination exists only as an empty function in this version.
- Resolved: `0xAF1A..0xAF1D` is the per-unit 32-bit destination word stored in EEPROM `0x1FBE1` (or supplied by the Sub CPU at `0xD941-0xD944`, `M06_main_loop_and_region.md`) rather than a ROM lookup from the region index. Its option bits are: `0xAF1C b0` Auto Repeater enabled (with `0xAF1D b7` selecting 2-choice vs 3-choice US menu), `b2` 1750 Hz tone burst, `b4` 4630 kHz Emergency Mode enabled (`combo_emergency_mode` / CI-V `1A D1`), `b5` 50-tone CTCSS only, `b7` (with `0xAF1B b0`) inhibit 40 m extension.

## Functions

- **`0xFFF1B5F8`** `wait_port8_6_ready` (`sub_FFF1B5F8`) — Waits until input PORT8.6 (IF DSP ready line, also polled after erase/write/reset in `M01_civ_port_and_update_service.md`) goes high, at most 2.2 s (22 ticks of the 100 ms timer 0x370A). [high]
- **`0xFFF1B612`** `cold_start` (`sub_FFF1B612`) — Entry of the supervisor. Sets up module clocks, ports and external bus, reads the power byte, checks the EEPROM signatures and the reset cause, prepares CI-V, and then either starts the radio (`sub_FFF1C0A5`) or enters standby. When it restarts the radio after a watchdog reset it first waits 50 ms (4 x `delay_50us(250)`). [high]
- **`0xFFF1B771`** `power_up_init` (`sub_FFF1B771`) — One-time initialisation after power-on. Arms the power-fail interrupt, records "power on" in EEPROM, initialises timers, D/A, serial links, the DSPs and the Sub CPU, rebuilds the adjustment data if their signature is bad, starts the controller link, loads all settings, and performs the pending or requested reset: all reset if the region code from the Sub CPU has changed, the keys are held, or the main signature, map revision or clone format is bad; partial or VFO reset if the signature carries that marker. Waits at most 1 s for the DV DSP version. Last it evaluates the power-on key combinations, unless power-off has been requested (0xD5B9). [high]
- **`0xFFF1B9B1`** `session_init` (`sub_FFF1B9B1`) — Prepares one operating session. Acts on the restart reason 0xD5B8 (table above), sends the display brightness, initialises about 90 subsystem modules, brings hardware and DSP to the stored state, chooses and shows the opening message, and opens the first screen. In adjustment mode it loads temporary defaults instead of the user settings. [high]
- **`0xFFF1C0A5`** `power_on_supervisor` (`sub_FFF1C0A5`) — Outer loop of the radio: power-up init once, then repeat session init, task start, main loop (normal, adjustment or cloning) and orderly shutdown until power-off 0xD5B9 is requested. [high]
- **`0xFFF1C175`** `show_opening_message` (`sub_FFF1C175`) — Displays start message number R1 on an otherwise empty map, with display language bits, and blocks for about 2.4 s while the 10 ms timer 0xDA51 runs through 50 ms, 0.8 s, 1.5 s and 50 ms. [high]
- **`0xFFF1C24C`** `wait_controller_ready` (`sub_FFF1C24C`) — While the controller status byte 0xB5A8 is neither 0 (ready) nor 3 (boot state), keeps polling the link with 0xD5B7 = 3; leaves early on a power-off request. [med]
- **`0xFFF1C280`** `copyright_screen_loop` (`sub_FFF1C280`) — If 0xD5B7 = 4, shows the hidden copyright screen and stays there, requesting the controller status every 0.5 s, until power-off. [high]
- **`0xFFF1C2DF`** `combo_all_reset` (`sub_FFF1C2DF`) — Returns 1 if the all-reset keys (SPEECH/LOCK + MPAD + SET) were held at power-on. [high]
- **`0xFFF1C302`** `combo_partial_reset_none` (`sub_FFF1C302`) — Always returns 0; the partial-reset combination is not available in this firmware. [high]
- **`0xFFF1C305`** `combo_auto_repeater_set` (`sub_FFF1C305`) — On units with destination-word Auto Repeater bit `0xAF1C.0`, if SPEECH/LOCK + P.AMP/ATT are held and a lock is active, restores the auto-repeater range tables (`sub_FFF055B9`, `sub_FFF05483`) and returns 1. [high]
- **`0xFFF1C350`** `combo_adjustment_mode` (`sub_FFF1C350`) — Sets 0xD5B7 = 1 when SPEED/PITCH + MIC/RF PWR are held and service input PORT1.2 is grounded. [high]
- **`0xFFF1C383`** `combo_dv_check` (`sub_FFF1C383`) — Sets 0xAAF5 (DV check mode) when MIC/RF PWR + DR are held with PORT1.2 grounded and the DV unit is present (0xE9DF). [high]
- **`0xFFF1C3DE`** `combo_copyright_screen` (`sub_FFF1C3DE`) — Selects the copyright screen (0xD5B7 = 4) if the first MY call sign field equals 3 spaces + `THGIRYPOC` and exactly the four keys listed above are down. [high]
- **`0xFFF1C4F3`** `combo_usb_serial_set` (`sub_FFF1C4F3`) — Sets 0xAAF6 when DR + QUICK are held at power-on; gives opening message 9, USB Serial Set. [high]
- **`0xFFF1C530`** `emergency_mode_set` (`sub_FFF1C530`) — R1 = 1 sets the persistent emergency flag 0xC0D0.3 and calls `sub_FFF3F787(1)`; R1 = 0 clears the flag. [high]
- **`0xFFF1C550`** `combo_emergency_mode` (`sub_FFF1C550`) — On versions with region flag 0xAF1C.4, toggles emergency mode when TUNER is held at power-on; other versions always clear it. [high]
- **`0xFFF1C589`** `controller_recovery_check` (`sub_FFF1C589`) — Sets `0xAAF7 = 1` (enter firmware update/recovery mode) when the recovery keys are held, when a watchdog reset occurred with `0x8C289 == 0` (set by `update_dv_dsp_packet` `0xFFF062B6` on packet `0F <nonzero>`), or when the controller reports state 3 (boot loader), and resets `0x8C289 = 2` and clears the WDT flag. [high]
- **`0xFFF1C5D5`** `combo_repeater_control` (`sub_FFF1C5D5`) — Sets 0xE9E0.3 for this session when NOTCH + MPAD + 0xB5B6.6 are held and the DV unit is present. [high]
- **`0xFFF1C626`** `combo_voice_error_display` (`sub_FFF1C626`) — Toggles the stored option 0xC0D0.0 (show DV voice error rate) with SPEECH/LOCK + MIC/RF PWR + 0xB5B6.6, sets the message flag when switched on, and passes the option to the DV code. Without DV unit the option is cleared. [high]
- **`0xFFF1C6B9`** `combo_digital_carrier_sense` (`sub_FFF1C6B9`) — Toggles the stored digital carrier sense option (`sub_FFF4499C`/`sub_FFF449B5`) when SET + DR are held, and applies it with `sub_FFF449D0`. [high]
- **`0xFFF1C721`** `do_all_reset` (`sub_FFF1C721`) — All reset: invalidates the main signature, loads all defaults including memory channels, writes settings and VFO state, then writes the clone-format and main signatures (returns the EEPROM write error flag of the final signature write). [high]
- **`0xFFF1C739`** `do_partial_reset` (`sub_FFF1C739`) — Partial reset: writes the `Partial` marker, loads the defaults without touching memories, saves, and restores the full signature (returns its EEPROM write error flag). [high]
- **`0xFFF1C74E`** `do_vfo_reset` (`sub_FFF1C74E`) — VFO reset: rebuilds the VFO state, saves settings and state, and restores the signature (returns its EEPROM write error flag). [high]
- **`0xFFF1C75C`** `civ_baud_apply` (`sub_FFF1C75C`) — Sets the CI-V baud rate from item 0xC31C, or index 3 while cloning. [high]
- **`0xFFF1C774`** `load_factory_defaults` (`sub_FFF1C774`) — Loads defaults into RAM; called with (1,0) for all reset, (1,1) for partial reset and (0,0) for adjustment mode. R1 = 1 also resets data stored in EEPROM: band stacks, SWR plots, D-STAR RX/TX history and, only with R2 = 0, memory channels, auto repeater table, repeater and call sign lists. R2 = 1 (partial) also keeps the user band edges, call signs, GPS memories and the keyer, DTMF and RTTY memories. Always resets set-mode items, filters, PBT, scan, tuner, VOX, NR/NB, RF power (all 0xFF) and the screen state. [high]
- **`0xFFF1C924`** `vfo_state_defaults` (`sub_FFF1C924`) — Body of the VFO reset: stops scan and priority watch, leaves the weather-channel mode, and reloads the VFO, band and mode memories. [med]
- **`0xFFF1C947`** `module_clocks_init` (`sub_FFF1C947`) — Writes the module-stop registers MSTPCRA/B/C (0x6F07CFFF, 0x19CFFFFF, 0xFFFF0000) to enable only the used peripherals. [high]
- **`0xFFF1C961`** `ports_init_off_state` (`sub_FFF1C961`) — Sets data, direction and open-drain registers of all ports to the power-off state. With R1 = 0 and PORT1.1 high it keeps PORT6.2 high; R1 = 1 (no supply) drives it low. [high]
- **`0xFFF1C9EF`** `external_bus_init` (`sub_FFF1C9EF`) — Configures the external bus and chip select 1 (16-bit area, wait states, address outputs) used for the parallel devices, and enables the bus in SYSCR0. [high]
- **`0xFFF1CB1B`** `controller_link_busy` (`sub_FFF1CB1B`) — Returns 1 while link flags 0xB980.1, .4 or .5 show pending data for the controller. [high]
- **`0xFFF1CB2F`** `controller_link_full_refresh_wait` (`sub_FFF1CB2F`) — Requests a full display transfer (0xB980.5) and pumps the link until idle. No caller. [high]
- **`0xFFF1CB43`** `controller_link_start` (`sub_FFF1CB43`) — Loads the default status block and display map, starts the serial link and exchanges the first frame. If the link reports a fatal error (0xAB19) it notes 3 in 0x8C289 and resets the chip through the watchdog. Otherwise it keeps the controller version strings at 0xB1D1. [high]
- **`0xFFF1CBB3`** `controller_status_defaults` (`sub_FFF1CBB3`) — Copies the 32-byte idle status block from 0xFFF9B08F to 0xB5A8, so no key appears pressed before the first frame. [high]
- **`0xFFF1CBC5`** `controller_link_error_resync` (`sub_FFF1CBC5`) — Called from the serial error interrupt `isr_vec_218`: clears dial and encoder counts and requests a complete resend by restarting the publish counter 0xB59D. [med]
- **`0xFFF1CBF9`** `display_map_defaults` (`sub_FFF1CBF9`) — Clears the 0x3B8-byte display map at 0xB1F0 and loads the start image from 0xFFF9B0AF. [high]
- **`0xFFF1CC1A`** `copyright_text_decode` (`sub_FFF1CC1A`) — Writes 17 characters to R1 by XOR-ing the hidden table 0xFFF9B467 with 0x55; the text is `ICOM INC. (C)2013`. [high]
- **`0xFFF1CC36`** `storage_shutdown` (`sub_FFF1CC36`) — Stops recorder, playback, a paused folder deletion and the QSO, RX and RTTY logs, keeps running `file_page_task` (`0xFFF6A2BA`) and `icf_file_task` (`0xFFF0C94B`) until all files are closed, unmounts the SD card and waits for the storage task to confirm. [high]
- **`0xFFF1CD23`** `shutdown_sequence` (`sub_FFF1CD23`) — Orderly end of a session. R1 = 1 (power off) shows the overlay "power off" (type 0xB) for at least 0.7 s, R1 = 0 is a restart. Stops keying, DTMF, voice transmission, band scope, remote mic and decoders, runs the hardware services until the transmit sequencer is idle, the wait time for the tuner job (0-1.5 s) is over, CI-V has sent its reply and speech has ended (at most 3 s), closes storage and flushes the VFO state to EEPROM. [high]
- **`0xFFF1CF2E`** `request_restart` (`sub_FFF1CF2E`) — Stores restart reason R1 in 0xD5B8 and stops the voice memory and file services so that the main loop ends the session. [high]
- **`0xFFF1CF3E`** `power_off_and_standby` (`sub_FFF1CF3E`) — Runs `shutdown_sequence(R1)` (R1 = 1 shows the power-off overlay, 0 skips it), saves the power flag, disables serial ports, I2C, timers and A/D, sets the ports off, and sleeps in software standby until a valid wake-up. Its second half (0xFFF1CF43) is also entered directly by `cold_start`. On a wake-up it requests a fresh start by leaving with 0xD5B9 = 1; on return of the supply after a power failure it resets the chip. [high]
- **`0xFFF1D34C`** `isr_power_key_wake` (`isr_vec_064`) — IRQ0 (power key) in standby. Masks itself and, if the supply is present, accepts the key only when PORT1.0 reaches the active level within the time-out loop; the result goes to 0xAAFA. [med]
- **`0xFFF1D385`** `power_fail_irq_arm` (`sub_FFF1D385`) — Enables IRQ4 on PORT3.4 (low level/falling, priority 3) after clearing its request. [high]
- **`0xFFF1D3C9`** `power_fail_irq_disable` (`sub_FFF1D3C9`) — Disables IRQ4 in the interrupt controller; called when a main loop ends. [high]
- **`0xFFF1D3D3`** `isr_power_fail` (`isr_vec_068`) — IRQ4: the supply input went low. Drops the output bit 7 of port register 0x8C031 (power hold), notes 2 in 0x8C289 and resets the chip through the watchdog at once. [med]
- **`0xFFF1D403`** `isr_port1_1_change` (`isr_vec_065`) — IRQ1: makes output PORT6.2 follow input PORT1.1, or forces it low if the supply is missing. PORT6.2 is also the line that the audio gate tests as "USB/ACC powered". [med]
- **`0xFFF1D432`** `deferred_power_off` (`sub_FFF1D432`) — If a power-off by CI-V command is pending (0x8A3A) and the CI-V transmitter is idle, clears the flag and switches off, so that the reply is sent completely first. [high]
- **`0xFFF1D455`** `power_flag_read` (`sub_FFF1D455`) — Reads the power byte from EEPROM 0x1FBC0 into 0xD610 and its copy 0xD611; returns the EEPROM read error flag (non-zero on missing ACK). [high]
- **`0xFFF1D47D`** `power_flag_write` (`sub_FFF1D47D`) — Writes 0xD610 to EEPROM 0x1FBC0 if it differs from the saved copy (tail-calls `eeprom_write`; Ghidra's `param_1` is a phantom pass-through on the unchanged branch). [high]
- **`0xFFF1D4A7`** `signature_adjust_write` (`sub_FFF1D4A7`) — Writes `SX3393 V0.70-000` to EEPROM 0x1FFE0, marking the adjustment data as valid; returns the EEPROM write error flag. [high]
- **`0xFFF1D4BD`** `signature_main_write` (`sub_FFF1D4BD`) — Writes `SX3393 V4.01-E00` to EEPROM 0x1FBF0; last step of each reset and of cloning; returns the EEPROM write error flag. [high]
- **`0xFFF1D4D3`** `signature_clone_write` (`sub_FFF1D4D3`) — Writes `IcomCloneFormat3` to EEPROM 0x1E390; returns the EEPROM write error flag. [high]
- **`0xFFF1D4EB`** `signature_main_erase` (`sub_FFF1D4EB`) — Overwrites the main signature with sixteen 0xFF bytes; an interrupted reset or clone-in then leads to an all reset; returns the EEPROM write error flag. [high]
- **`0xFFF1D501`** `signature_mark_partial` (`sub_FFF1D501`) — Replaces the first 7 bytes of the main signature by `Partial`; returns the EEPROM write error flag. [high]
- **`0xFFF1D516`** `signature_mark_vfo_reset` (`sub_FFF1D516`) — Replaces the first 7 bytes of the main signature by `VFO Rst`, so the next start rebuilds the VFO state; returns the EEPROM write error flag. [high]
- **`0xFFF1D52B`** `signature_clone_erase` (`sub_FFF1D52B`) — Overwrites the clone-format signature with 0xFF at the start of a clone-in; returns the EEPROM write error flag. [high]
- **`0xFFF1D541`** `signature_adjust_check` (`sub_FFF1D541`) — Compares EEPROM 0x1FFE0 with the adjustment signature; returns 0 if equal, else 1 or -1. [high]
- **`0xFFF1D575`** `signature_main_check` (`sub_FFF1D575`) — Returns 0 if the main signature is intact or carries one of the two pending markers with a correct remainder; otherwise non-zero, which causes an all reset. [high]
- **`0xFFF1D5ED`** `signature_is_partial` (`sub_FFF1D5ED`) — Returns 0 if the signature starts with `Partial`. [high]
- **`0xFFF1D620`** `signature_is_vfo_reset` (`sub_FFF1D620`) — Returns 0 if the signature starts with `VFO Rst`. [high]
- **`0xFFF1D658`** `signature_clone_check` (`sub_FFF1D658`) — Returns 0 if `IcomCloneFormat3` is present and the format byte at 0x1C385 is acceptable: 1 or 2 when R1 = 0, only 2 otherwise. Returns 1 on any error. [high]
- **`0xFFF1D6C8`** `version_adjust_text` (`sub_FFF1D6C8`) — Returns a pointer to the version part of the adjustment signature (`0xFFF9B490`) formatted as `ADJ  AREA:` on the service screen (`0xFFF282F3`). [high]
- **`0xFFF1D6CF`** `version_eeprom_text` (`sub_FFF1D6CF`) — Returns a pointer to the version part of the main EEPROM signature (`0xFFF9B4A0`) formatted as `USER AREA:` on the service screen (`0xFFF282D5`). [high]
- **`0xFFF1D6D6`** `version_firmware_text` (`sub_FFF1D6D6`) — Returns a pointer to the version part (0xFFF9B480) of the internal firmware name `SX3393 V4.12-E00`; shown in service mode and sent in the clone header. [high]
