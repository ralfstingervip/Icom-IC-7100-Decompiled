# DTMF sender, settings EEPROM mirror and CW keying

Three small services of the Main CPU that work in the background of the main loop:

- **DTMF**: 16 memories and one direct entry of up to 24 digits, sent as tones by the IF DSP during FM or DV transmission.
- **Settings EEPROM**: all settings live in RAM. A slow background task compares them with a shadow copy and writes only changed bytes, so no other code has to think about saving.
- **CW keying**: paddle, straight key and microphone keys, the electronic keyer, the delay between transmitter start and the first element, and the 4-channel memory keyer with contest numbers.

## How it works

### Time base

The timer interrupt (vector 111) runs every 0.5 ms and derives all counters used here:

| Period | Counters | Used for |
|---|---|---|
| 0.5 ms | 0xD9FE | CW delay line, audio pacing |
| 1 ms | 0x36EC | CW element length |
| 2 ms | 0xDA18, 0xDA28 (counts down) | EEPROM interval, EEPROM write wait |
| 4 ms | 0xDA3D | DTMF |
| 10 ms | 0x3704, 0x3706, 0xDA43-0xDA5B | message windows, tickers, cursor |
| 100 ms | 0x3708, 0x370A | keyer repeat, DSP update time-out |

The ratios come from the interrupt code (0xFFF3FFxx, counter 0xDA78 up to 200). The absolute value is inferred, and three settings agree with it: DTMF speed table 25/50/75/125 ticks = 100/200/300/500 ms, keyer repeat time × 10 ticks = seconds, and 10 ms audio blocks.

### DTMF

17 records of 24 bytes at 0xBF37; unused positions hold 0xFF. Record 1-16 are the memories d0-d9, dA-dD, d*, d#; record 17 is direct input. 0xC10C holds the selected one.

```mermaid
stateDiagram-v2
 Idle --> Wait: dtmf_send_start (TX mode FM or DV, TX allowed)
 Wait --> Tone: 400 ms + TX delay of the band
 Tone --> Pause: speed time
 Pause --> Tone: speed time, next digit
 Pause --> Idle: last digit sent
 Tone --> Idle: mode changed or TX not allowed
```

0x8D98 bit 7 = active, bit 6 = running (keeps the radio in transmission), bit 5 = tone on. Command word 62 to the IF DSP is rebuilt at every change. Tone and pause have the same length (0xC40F: 100, 200, 300 or 500 ms). If the transmit mode or its data flag differs from the copy taken at the start (0x8DB1), sending stops.

### Settings EEPROM

| RAM block | Shadow | EEPROM address | Length |
|---|---|---|---|
| 0xB982 | 0x8DBB | 0x1C3A0 | 0x74D |
| 0xC0CF | 0x9508 | 0x1CB00 | 0x1E4 |
| 0xC2B3 | 0x96EC | 0x1CD00 | 0x4E4 |
| 0xD9C4 | 0x9BD0 | 0x1D200 | 0x24 |
| 0xC797 | 0x9BF4 | 0x1D240 | 0x9F7 |
| 0xD18E (RTTY memories) | 0xA5EB | 0x1DC40 | 0x230 |

(ROM table 0xFFF7E4BC, records `{RAM, shadow, EEPROM, length}`.)

`nv_save_step` handles one 32-byte block per call: it finds the first and last different byte, copies the range to the shadow and writes it. The interval is 650 / (number of blocks) counts of 2 ms; with 215 blocks it is 3 counts, so all settings are checked about every 1.3 s. If the EEPROM is still busy (0xDA28) the step is skipped. At power-off `save_all_now` forces a complete round.

The EEPROM is a 128 KB serial I2C type on port G, driven by software: bit 6 of 0x8C030 is SCL, bit 7 SDA. Control byte 0xA0 (0xA2 for addresses from 0x10000), 16-bit address, 256-byte pages; writing polls for the acknowledge of the previous page. The same functions store memory channels, call sign lists and repeater data for many other parts.

### CW keying

```mermaid
flowchart LR
 P["paddle (Controller status 0xB5B9), MIC keys, straight key P2.7"] --> R[cw_read_inputs A8B4]
 R --> L["cw_keyer_logic: reverse, keyer type"] --> E["cw_element_timing: dot, dash, space"]
 M["memory keyer FFF17D8D / CI-V text"] --> E
 E --> K["raw key D5A8 b4"] --> D["delay line, 0-12 slots"] --> O["delayed key D5AA b3 to IF DSP and Sub CPU"]
 K --> T["transmit request D5AA b1/b2"]
```

- 0xC402 keyer type: 0 straight key, 1 bug (automatic dots, manual dashes), 2 electronic keyer. In type 2 a dot or dash touched during the opposite element is remembered (iambic with memory).
- 0xC401 swaps dot and dash. 0xC403 lets the microphone UP/DOWN keys work as a paddle.
- Element times are 0x2CD0 (dot, also the space) and 0x2CD2 (dash) in ms, calculated from key speed and weight by other code.
- The transmitter needs time to switch. The raw key therefore goes through a ring of up to 12 slots of 2 ms at 0xA8A4. The length comes from the TX delay setting of the band (0xC2BA) through table 0xFFF9AE7C: 0, 2, 4, 7, 9, 12 slots. The transmit request is given at once, the delayed key 0 to 24 ms later. 0xA8B0 counts the pressed slots inside the ring, so the transmitter stays on until the last element has left it.

### Memory keyer

Four messages of 70 characters at 0xBE1B. Factory texts: `CQ TEST CQ TEST DE ICOM ICOM TEST`, `UR 5NN* BK`, `CFM TU`, `QRZ?`.

- `*` stands for the contest number (0xC3FA, 1-9999). Only one channel may contain it (0xA859). It is replaced when the send buffer 0xA8B6 is built: 3 digits, or 4 from 1000 on.
- Number style 0xC3F8 selects a digit table at 0xFFF9AD4A: `0123456789`, `OA2345678N` (190 becomes ANO), `TA2345678N` (ANT), `O12345678N` (90 becomes NO), `T12345678N` (90 becomes NT).
- When sending of the channel chosen in 0xC3F9 starts (the buffer is already built), the number counts up by one.
- A message repeats every 0xC3FE seconds (1-60) if repeat was selected.
- Any paddle contact cancels the message.

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| 0xBF37 | DTMF records, 17 × 24 | 0xFFF13F29 |
| 0xC10C, 0xC40F | selected DTMF record, speed 0-3 | 0xFFF14307, 0xFFF140C9 |
| 0x8D95-0x8D99 | position, length, current digit, flags, send buffer | 0xFFF13F93 |
| 0x2CC8, 0x52C | current wait time (4 ms), read pointer | 0xFFF140C9 |
| 0x530-0x53F | copy of the active mirror record | 0xFFF1435A |
| 0x8DB8, 0x8DB9 b7, 0x8DBA, 0x2CCA | region, "write now" flag, interval, offset | 0xFFF14477 |
| 0xA8B4 | key inputs: b7 dot, b6 dash, b5 straight key | 0xFFF17882 |
| 0xA8B5 | keyer: b7/b6 dot/dash requested, b5/b4 running, b3 space, b2 key down by keyer, b1 key down by hand | 0xFFF179CE |
| 0xA8A4-0xA8B3 | delay ring, count, output, index, length | 0xFFF1769D |
| 0xD5A8 b4, 0xD5AA b3 / b2 / b1 | raw key, delayed key / key still in ring / key start | 0xFFF1769D |
| 0xBE1B | keyer messages, 4 × 70 | 0xFFF17B85 |
| 0xA859, 0xA85A | channel with `*`, position of it | 0xFFF17AE8 |
| 0xA85B, 0xA85C, 0xA85D, 0xA85E | channel being sent, characters sent, length, flags (b7 active, b6 sending) | 0xFFF17B95 |
| 0xC3FA, 0x2CCE, 0x2CD6 | contest number, displayed number, number at start of the message | 0xFFF17B50 |
| 0xA85F, 0xA8A0-0xA8A3 | 65-byte ring for text from CI-V, write/read index, free space, flags | 0xFFF0887C, 0xFFF17A96 |

## Interfaces

- DTMF is started from the quick menu (`sub_FFF39264`, `sub_FFF3925D`) and from the DTMF screen (`sub_FFF2D46A`); stopped by PTT, power and screen code.
- `eeprom_write` / `eeprom_read` have 39 and 48 callers in all parts; writes by address below 0x1C3A0 are memory channels and lists.
- The memory keyer state machine itself (`sub_FFF17D8D`, `sub_FFF17E1C`, Morse table at 0xFFF9AD7C) is in the next part.
- The delayed key reaches the IF DSP in word 00 bit 16 and the sidetone in bit 21.

## Open questions

- Resolved: `0xC10B` is the selected CW keyer memory number (1-8), used by `keyer_memory_view_page` (`0xFFF32966`), `screen_enter_keyer_memory` (`0xFFF3B0E1`), `screen_enter_edit_keyer` (`0xFFF3BB3E`), `keyer_memory_clear` (`0xFFF2D26F`) and CI-V `1A 02` (`0xFFF08AFC`).
- Resolved: `0xC10D` is the selected DTMF memory index (0-15), used by `text_item_format` (`0xFFF329EA`), `screen_enter_edit_dtmf` (`0xFFF3BB62`), `screen_enter_dtmf_memory` (`0xFFF3BC1F`), `dtmf_memory_clear` (`0xFFF2D4DC`) and `menu_row_edit`/`menu_row_clear`.

## Functions

- **`0xFFF13F29`** `dtmf_memories_clear` (`sub_FFF13F29`) — Factory reset: fills the 17 DTMF records at 0xBF37 with 0xFF. [high]
- **`0xFFF13F48`** `dtmf_selection_reset` (`sub_FFF13F48`) — Clears 0xC10D, and with argument 0 also the selected DTMF memory 0xC10C. [high]
- **`0xFFF13F60`** `dtmf_tx_init` (`sub_FFF13F60`) — Power-on: sender idle, current digit "0", copies the 7-byte transmit state for later comparison. [high]
- **`0xFFF13F83`** `dtmf_memory_ptr` (`sub_FFF13F83`) — Returns the address of the 24-byte record with number n (1-based) at 0xBF37. [high]
- **`0xFFF13F93`** `dtmf_send_start` (`sub_FFF13F93`) — Checks that the transmit mode is FM or DV, that transmission is allowed on this frequency (`sub_FFF0E697`) and that the memory is not empty. With argument 0 it then starts sending: first wait 400 ms plus the TX delay of the band. With argument 1 it is only a test. Returns true if sending is allowed/started, false otherwise. [high]
- **`0xFFF14059`** `dtmf_load` (`sub_FFF14059`) — Finds the length of the selected memory without trailing 0xFF; unless called as a test, copies it to the send buffer 0x8D99. Returns false if empty. [high]
- **`0xFFF140A9`** `dtmf_stop` (`sub_FFF140A9`) — Ends an active DTMF transmission and refreshes DSP and display. [high]
- **`0xFFF140C9`** `dtmf_tx_task` (`sub_FFF140C9`) — Main loop task that switches between tone and pause, fetches the next digit and stops at the end, when transmission is no longer allowed, or when the transmit mode changed. [high]
- **`0xFFF14194`** `dtmf_code_to_ascii` (`sub_FFF14194`) — Converts a stored digit (0-9, A-D, star, hash, 0xFF) to the display character. [high]
- **`0xFFF141CC`** `ascii_to_dtmf_code` (`sub_FFF141CC`) — Reverse conversion from ASCII to the stored digit code; no caller. [high]
- **`0xFFF14213`** `dtmf_memory_is_blank` (`sub_FFF14213`) — True if all 24 bytes of the record are 0xFF. [high]
- **`0xFFF14226`** `dtmf_menu_current_item` (`sub_FFF14226`) — Returns the quick-menu item code of the selected memory (0x55 + n), or 0x66 if it is blank or none is selected. [high]
- **`0xFFF14278`** `dtmf_menu_item_checks` (`sub_FFF14278`) — Sixteen small entry points in one block, one for each memory d0 to d#: each returns whether that memory is blank, so that the quick menu can hide it. Referenced from the menu table. [high]
- **`0xFFF14302`** `dtmf_menu_send` (`sub_FFF14302`) — Quick-menu action: returns `dtmf_send_start(0)`. [high]
- **`0xFFF14307`** `dtmf_menu_select` (`sub_FFF14307`) — Converts the touched menu line into a memory number and stores it in 0xC10C. Returns 4 if a voice transmission had to be stopped first, 1 if DTMF can be sent, 2 if not. [high]
- **`0xFFF1435A`** `nv_load_region_record` (`sub_FFF1435A`) — Copies the 16-byte mirror record of region 0x8DB8 from ROM to 0x530. [high]
- **`0xFFF14378`** `nv_calc_interval` (`sub_FFF14378`) — Counts the 32-byte blocks of all six regions and sets the interval 0x8DBA = 650 / blocks, so that a full round takes about 1.3 s whatever the size. [high]
- **`0xFFF143A6`** `nv_load_all` (`sub_FFF143A6`) — Power-on: reads all six regions from the EEPROM into RAM in 32-byte pieces and copies them to the shadow. [high]
- **`0xFFF1443A`** `nv_flush_all` (`sub_FFF1443A`) — Sets the "write now" flag and repeats `nv_save_step` until one complete round is done. Used at power-off and after resets. [high]
- **`0xFFF14477`** `nv_save_step` (`sub_FFF14477`) — Compares the next 32 bytes of RAM and shadow (`sub_FFF1AC14` returns the changed range), writes the difference to the EEPROM and advances to the next block or region. [high]
- **`0xFFF1453E`** `nv_sync_shadow` (`sub_FFF1453E`) — Copies all six RAM regions to the shadow without writing, so the present differences are not saved. [high]
- **`0xFFF1753A`** `eeprom_bus_reset` (`sub_FFF1753A`) — Frees the I2C bus after a reset in the middle of a transfer: start, a 0xFF byte, start, stop. [high]
- **`0xFFF1754D`** `eeprom_write` (`sub_FFF1754D`) — Writes n bytes from RAM to an EEPROM address: addresses the chip (repeating until it acknowledges, i.e. the previous write is finished), sends data and starts a new page write at every 256-byte boundary. Sets the write wait 0xDA28 to 10 ms and returns true (non-zero) on a missing acknowledge. [high]
- **`0xFFF175AE`** `eeprom_read` (`sub_FFF175AE`) — Reads n bytes from an EEPROM address to RAM in one sequential read: writes the address with 0xA0/0xA2 (repeated until the chip answers), restarts with 0xA1/0xA3 and acknowledges all bytes except the last. Returns not 0 on a missing acknowledge. [high]
- **`0xFFF1760E`** `eeprom_send_address` (`sub_FFF1760E`) — Sends the high and low byte of the 16-bit address after the control byte; returns true on a missing acknowledge. [high]
- **`0xFFF17626`** `save_all_now` (`sub_FFF17626`) — Power-off: saves call sign data (`sub_FFF4E661`), all mirror regions and the data of `sub_FFF182B7`. [high]
- **`0xFFF17632`** `nv_forget_changes` (`sub_FFF17632`) — Copies RAM to the shadows of both mirror systems (`sub_FFF182DB` and `nv_sync_shadow`) so that nothing is written. Used by `sub_FFF28FBC` instead of `save_all_now` when `sub_FFF0C17D` returns 2. [high]
- **`0xFFF1763A`** `cw_key_state_set` (`sub_FFF1763A`) — Forces raw key, delayed key and "key in ring" to on or off and empties the delay ring. Used at start, power-off and by CI-V transmit control. [high]
- **`0xFFF1769D`** `cw_key_task` (`sub_FFF1769D`) — Main CW task: reads inputs, runs keyer, memory keyer and element timing, then passes the raw key through the delay ring for the TX delay of the band. Produces the delayed key, the start-of-key pulse for the transmit control and the transmit request bits 0xD5A9 b5/b4. The key is ignored while 0xDA92 or 0x8912 bit 7 is set. [high]
- **`0xFFF17878`** `cw_inputs_clear` (`sub_FFF17878`) — Clears the key input byte 0xA8B4 at power-on. [high]
- **`0xFFF17882`** `cw_read_inputs` (`sub_FFF17882`) — Combines paddle contacts from the Controller (0xB5B9 b5/b4), microphone keys (0xB5BA, remote microphone 0xAB04, only if 0xC403 allows them) and the straight key input P2.7 into 0xA8B4. Any contact stops the memory keyer, a CI-V text and an alarm-type beep pattern, releases a remote XFC request and restarts the auto power-off count. [high]
- **`0xFFF17935`** `cw_keyer_clear` (`sub_FFF17935`) — Clears the keyer state 0xA8B5 at power-on. [high]
- **`0xFFF1793F`** `cw_keyer_logic` (`sub_FFF1793F`) — Applies paddle reverse and the keyer type: straight key passes through, bug makes automatic dots with manual dashes, electronic keyer sets dot and dash requests with one-element memory. [high]
- **`0xFFF179CE`** `cw_element_timing` (`sub_FFF179CE`) — State machine for one element: starts a requested dot or dash, keeps the key down for its length, then keeps it up for one dot length. [high]
- **`0xFFF17A50`** `keyer_messages_default` (`sub_FFF17A50`) — Factory reset: fills the four keyer messages with spaces and copies the default texts from the pointer table 0xFFF7F1F4. [high]
- **`0xFFF17A7D`** `keyer_c10b_default` (`sub_FFF17A7D`) — Factory reset: sets 0xC10B to 1. [high]
- **`0xFFF17A88`** `keyer_init` (`sub_FFF17A88`) — Power-on: clears the keyer flags, updates the displayed number and searches channels 1-4 for the `*` character. The block also contains a separate entry at 0xFFF17A96 that empties the CI-V text ring (64 bytes free). [high]
- **`0xFFF17AE8`** `keyer_star_update` (`sub_FFF17AE8`) — After editing a message, notes whether this channel now contains `*` and where; ignored if another channel already owns the contest number. [high]
- **`0xFFF17B1A`** `keyer_find_star` (`sub_FFF17B1A`) — Returns the 1-based position of `*` in the message of a channel, 0 if missing. [high]
- **`0xFFF17B29`** `contest_number_up` (`sub_FFF17B29`) — Adds 1 to the contest number, at most 9999. [high]
- **`0xFFF17B3D`** `contest_number_down` (`sub_FFF17B3D`) — Subtracts 1 from the contest number, at least 1; the "-1" key of the keyer screen. [high]
- **`0xFFF17B50`** `contest_number_for_display` (`sub_FFF17B50`) — Shows the number that is being sent during a contest message, otherwise the next number. [high]
- **`0xFFF17B85`** `keyer_message_ptr` (`sub_FFF17B85`) — Returns the address of keyer message ch (1-based, 70 bytes each) at 0xBE1B. [high]
- **`0xFFF17B95`** `keyer_send_start` (`sub_FFF17B95`) — Builds the send buffer of the selected channel and starts it (flags 0xC0 in 0xA85E); counts the contest number up for the trigger channel. With argument 1 it only reports whether the message is not empty. Refused on screen 0xCC. [high]
- **`0xFFF17C27`** `civ_text_send_start` (`sub_FFF17C27`) — Stops the memory keyer and starts sending the text that the CI-V handler `sub_FFF0887C` has put into the ring 0xA85F. [high]
- **`0xFFF17C50`** `keyer_build_buffer` (`sub_FFF17C50`) — Trims trailing spaces of the selected channel; with argument 0 copies the message to 0xA8B6 replacing `*` by the contest number and stores the length in 0xA85D (non-zero is a test only). Returns true if non-empty. [high]
- **`0xFFF17CE4`** `contest_number_to_text` (`sub_FFF17CE4`) — Writes the contest number as 3 digits (4 from 1000 on) with the digit table of the chosen number style; returns the end address. [high]
