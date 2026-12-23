# CI-V port driver, CI-V data parsers and firmware-update service

Serial channel SCI2 is the radio's connection to a PC, through the CI-V jack or the USB port. This file covers three layers that use it:

1. **Update service** (`FFF05D96`..`FFF067C5`): when the radio starts in update mode, SCI2 speaks the updater program's protocol at 38400 baud. The Main CPU relays data to the Controller and the Sub CPU, and programs the two DSP flash chips itself.
2. **CI-V port** (`FFF06BE1`..`FFF070F8`): baud rate, automatic baud detection, bus arbitration on the one-wire bus, and the queue of unsolicited messages.
3. **CI-V parsers** (`FFF072F3`..`FFF07938`): functions that turn BCD data of a command into internal values. The command table and handlers are in `M02_civ_command_table_and_set_handlers.md`.

## How it works

### Update service

`update_service_loop` owns the processor: normal tasks do not run. It sets SCI2 to 38400 8N1 without interrupts and waits for one command byte. Every accepted command is answered with `AA` first (except `05`).

| Byte from PC | Action |
|---|---|
| `00` | Update the Main CPU: `FFFFC7EC` receives the RAM loader and jumps to `0x00000280` |
| `01` | Transparent bridge PC ↔ Sub CPU |
| `02` | Send `FE 00 00 01 FD` to the Controller (enter update mode), then bridge PC ↔ Controller |
| `03` | DSP update; leave the service after an IF DSP session that ended with an IF DSP restart (`0F` with a non-zero byte) |
| `04` | DSP update; stay in the service, but take no further command |
| `05` | Return versions, 4 x 8 + 4 characters, see below |
| `06` | Wait 2 s and reset by watchdog |

**Bridges.** Bytes are copied both ways. The last five bytes from the target are compared with three strings: `RESET` (2 s wait, watchdog reset of the radio), `EXIT ` (leave; for the Sub CPU also pulse its reset line PH7 for 210 ms and start its link again) and `ERROR` (leave with an error). In the Controller bridge, power switch input P34 low also resets the radio.

**DSP update session:**

```
PC  -> "ICOM3393D" or "ICOM3393I"      radio -> 55
PC  -> 00                              radio -> 00
PC  -> c0                              radio -> ~c0
PC  -> c1                              radio -> AA     key = c0 ^ c1, counter = 5D
PC  -> 8 bytes                         radio -> AA
                                       radio -> AA (target flash ready) or FF (failed)
PC  -> encrypted packets               radio -> FB (ok) or FA (error)
```

Each received byte is decoded with `out = in ^ (key + counter); key = out; counter++` (`FFFFC3B9`). The decoded stream is framed: `FE` start, `FD` end, `FF x` stands for `F0 | x`.

| Packet (between `FE` and `FD`) | Meaning |
|---|---|
| `00 a2 a1 a0 d[256]` | Program one 256-byte page. Data bytes are added to a 16-bit sum |
| `01 hi lo` | Expected total sum. The **next** page is the last one and is only written if the sum matches |
| `0F x` | Finished. DV DSP: 2 s wait, watchdog reset. IF DSP: the same for `x` = 0; any other `x` restarts only the IF DSP and ends the session |

The last page for the DV DSP gets the bytes `ICOM` put in its last 4 positions before it is written. This is the signature that the stage-1 DV DSP bootloader looks for, so an interrupted or bad update leaves the DSP without a valid application.

How a page reaches each DSP:

| DSP | Start / erase | Write |
|---|---|---|
| DV DSP (SPI frames, see `Rev Eng/dv_dsp_boot/dv_dsp_boot.md`) | `04 C1 33 93 FF`, reply must begin `C1` | 32 frames `0A CF d0..d7 FF`, reply `CE`; other replies tolerated only after one good reply |
| IF DSP (32-bit words, see `Rev Eng/if_dsp/host_command_link.md`) | P97 high, word `E1000000`, wait for P86 high | 256 words `(A000 \| page) << 16 \| index << 8 \| byte`, prefix `A800` for the last page; then wait for P86, timeout 10 ticks (200 for the last page) |

**Version reply (command 05):** Main CPU `1.11-E00`; Sub CPU and Controller as `x.xx-xxx` (the text `X.XX-XXX` if unknown); IF DSP 4 characters from word `0x470`; DV DSP 8 hex digits.

**Messages to the Controller** in this mode use the frame `FE 00 <cmd> <data> FD` on SCI1:

| Bytes | Purpose |
|---|---|
| `FE 00 00 01 FD` | Enter Controller update mode |
| `FE 00 01 xx FD` | Update indicator on (`80`) or off (`00`), sent by `FFFFC83B` |
| `FE 00 04 80 80 80 FD` | Display brightness and contrast to middle values |
| `FE 00 07 02 FD` | Select the display page for the version screen |
| `FE 00 09` + 66 characters + `FD` | Two lines of 33 characters: `CPU M 1.11 C x.xx DSP I x.xx` and `S x.xx D x.x` |

### CI-V port

**Baud rate.** EEPROM `0x1CD69`: 0-4 = 300, 1200, 4800, 9600, 19200; 5 = automatic; 6 = 38400. In automatic mode the pin interrupt on the receive line (vector 66, `FFF0C03A`) starts timer TPU2. The timer interrupt (vector 117, `FFF0C0E9`) counts 368-count periods while the line is low and derives the bit rate from the count: 0 = 19200, 1 = 9600, 2-4 = 4800, 5-16 = 1200, 17 or more = 300. Unsolicited messages in automatic mode always go out at 9600.

**Receive.** Vector 222 passes every byte to `FFF0BE18`. It accepts frames for the radio's own address, or for address `00` when transceive is on, and sets bit 6 of `0x8A3B` when `FD` arrives.

**Transmit arbitration.** All stations share one wire, so the radio reads back every byte it sends:

```mermaid
stateDiagram-v2
  Idle --> Waiting: message queued
  Waiting --> Waiting: line activity (IRQ2 flag) restarts the wait
  Waiting --> Sending: line quiet for 8A41 ticks
  Sending --> Idle: FD read back
  Sending --> Jam: wrong byte read back, up to 5 times
  Jam --> Waiting: five FC sent, message kept for retry
```

The quiet time is 9-20 ticks (36-47 at 300 baud), with a random part from free-running timer TPU2. High-priority messages and retries use a fixed 5 ticks (20 at 300 baud).

**Unsolicited messages.** Setters only mark a message as pending; `civ_send_next` builds the frame when the bus is free, so several changes merge into one message with the latest value.

| Flag | Frame after `FE FE` | Content | Condition |
|---|---|---|---|
| `8A3E` b7 | `<requester> <own> 20 00 01 ...` | Received D-STAR call signs | `8A3C` b7 (set by CI-V `20 00 00`) |
| `8A3E` b6 | `<requester> <own> 20 01 01 ...` | Received D-STAR message | `8A3C` b6 |
| `8A3E` b5 | `<requester> <own> 20 02 01 ...` | D-STAR receive status | `8A3C` b5 |
| `8A3D` b5 | `01 <own> 1C 00 <0/1>` | Transmit state, for an antenna controller | `0xC432` |
| `8A3D` b7 | `00 <own> 01 <mode> <filter>` | Mode changed | Transceive `0xC31E` |
| `8A3D` b4 | `01 <own> 1C 03 <5 BCD>` | Transmit frequency | `0xC432` |
| `8A3D` b6 | `00 <own> 00 <5 BCD>` | Frequency changed | Transceive |

They are sent in the order of this table. Nothing is sent for mode and frequency while scanning, on a blank memory channel or during CW auto tune.

### CI-V data formats decoded here

| Data | Format |
|---|---|
| Frequency | 5 BCD bytes, lowest digits first; at most 4 294 967 295 and tunable |
| Mode | BCD: 00 LSB, 01 USB, 02 AM, 03 CW, 04 RTTY, 05 FM, 06 WFM, 07 CW-R, 08 RTTY-R, 17 DV (table `FFF98151` gives the internal numbers 0,1,6,2,4,7,9,3,5,8) |
| Filter | 1-3 (WFM only 1) |
| Tone | 3 BCD bytes, tenths of Hz, looked up in `FFF885F6` |
| DTCS | Polarity byte (high nibble TX, low nibble RX), then code as 3 octal digits, looked up in `FFF8867C` |
| Duplex offset | 3 BCD bytes, lowest first, in 100 Hz |
| Call sign | 8 characters, stored as 7 bytes (7 bits per character) |

**Memory contents (47 bytes, commands `1A 00` and `1A 01`)** and the 36-byte record they become:

| CI-V offset | Field | Record offset |
|---|---|---|
| 0-4 | Frequency | +0 (u32 Hz) |
| 5-6 | Mode, filter | +4 (low nibble mode, high nibble filter-1) |
| 7 | Data mode 0/1 | +5 bit 7 |
| 8 | High nibble duplex 0-2, low nibble tone type 0-3 | +5 bits 2-1 and 6-5 |
| 9 | High nibble digital squelch 0-2 | +5 bits 4-3 |
| 10-12 | Repeater tone | +7 |
| 13-15 | Tone squelch | +8 |
| 16-18 | DTCS polarity and code | +5 bit 0 and +6 bit 7, +9 |
| 19 | Digital code 0-99 | +14 |
| 20-22 | Duplex offset | +10 (u32) |
| 23-30, 31-38, 39-46 | UR, R1, R2 call signs | +15, +22, +29 |

If R1 ends in `G` (gateway), R2 must be blank.

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| `8A38` | Baud index in use | `FFF06C47` |
| `8A3B` | Port state: 7 fixed baud, 6 frame received, 5 transmitting, 4 jam to send, 3 retry, 2 short wait, 1 waiting for quiet, 0 bus free | `FFF06F87`, `FFF0BE18` |
| `8A3C` | 7/6/5 enable D-STAR outputs, 4 last message was unsolicited, 3 last was the transmit frequency | `FFF070F8` |
| `8A3D`, `8A3E` | Pending message flags (table above) | `FFF06EED`.. |
| `8A3F`, `8A40`, `8A41` | Byte position, retry count, wait time | |
| `8A43` | Requester address of the D-STAR output commands | `FFF0AC5C` |
| `8A44`.. / `89C1`.. | Transmit frame / receive frame (`89C3` sender, `89C4` command, `89C5` data) | |
| `8ABF` bit 7 | Suppress unsolicited messages | `FFF06EBE` |
| `C31C`-`C31F`, `C432` | Baud setting, own address (default `88`), transceive, short frequency format, antenna output; EEPROM `0x1CD69`.., `0x1CE7F` | `FFF06E59` |
| `D6C0` | Update packet buffer | `FFF063A0` |
| `FFF9DC69` | `RESET`, `EXIT `, `ERROR` | Bridges |
| `88250`-`88257` | SCI2 registers; `88248`-`8824F` SCI1 | |

## Interfaces
- Start-up `FFF1B9B1` calls the version screen and the update service. Boot helpers: `FFFFC226` read PC byte, `FFFFC280` write PC byte, `FFFFC1AF` read with timeout, `FFFFC82E` write Controller byte.
- `FFF45F56`/`FFF45F85` DV DSP flash, `FFF126F2`/`FFF1272E` IF DSP flash, `FFF3DC89`/`FFF3DCB1` Sub CPU bytes.
- Frame builders for unsolicited messages: `FFF0ABEF`, `FFF0AC11`, `FFF0AC37`, `FFF0AC49`, `FFF0AC5C`, `FFF0AC7A`, `FFF0AC98`.

## Open questions
- The 8 bytes received after the key exchange are read but not checked by the Main CPU.
- Resolved: packet `0F` with a non-zero second byte makes the DV DSP path clear `0x8C289` (FWEPROR) to 0 before the watchdog reset so that on restart `cold_start` (`0xFFF1B612`) forces power-on without clearing `0x8C289`, and `controller_recovery_check` (`0xFFF1C589`) sees `WDT_RSTCSR b7 && 0x8C289 == 0`, sets `0xAAF7 = 1` (re-entering firmware update/recovery mode) and restores `0x8C289 = 2`.
- The `1C` messages go to the fixed address `01`. The menu item is called "CI-V Output (for ANT)", so an antenna controller is meant; no model is named.

## Functions

- **`0xFFF05D96`** `ctrl_set_default_brightness` (`sub_FFF05D96`) — Sends `FE 00 04 80 80 80 FD` to the Controller: three level bytes (LED, backlight, contrast) at middle value when the update service starts. [high]
- **`0xFFF05DDC`** `ctrl_show_versions` (`sub_FFF05DDC`) — Start-up version screen. Builds two 33-character lines with the Main, Controller, IF DSP, Sub and DV DSP versions, replaces every `0` by the undotted-zero glyph 0x0F with FFF28053 and sends them with display commands 07 02 and 09. [high]
- **`0xFFF05F31`** `ctrl_uart_poll` (`sub_FFF05F31`) — Polls SCI1 for a byte from the Controller. Stores it and returns false if one arrived; returns true when there is none or an error, and clears the error flags. [high]
- **`0xFFF05F65`** `update_bridge_sub_cpu` (`sub_FFF05F65`) — Service command 01: copies bytes between SCI2 and the Sub CPU link and watches for RESET, EXIT and ERROR in the Sub CPU's output. EXIT pulses the Sub CPU reset (PH7, 210 ms) and re-initialises its link. Returns 0 after EXIT, 1 after ERROR. [high]
- **`0xFFF06025`** `watchdog_reset` (`sub_FFF06025`) — Forces a reset by starting the watchdog with its counter at 0xFF and waiting in an endless loop. [high]
- **`0xFFF06096`** `update_bridge_controller` (`sub_FFF06096`) — Service command 02: sends the Controller into update mode with `FE 00 00 01 FD`, then copies bytes between SCI2 and SCI1 until RESET, EXIT or ERROR is seen. Resets the radio if the power switch P34 goes low. Returns 0 after EXIT, 1 after ERROR. [high]
- **`0xFFF061EB`** `update_match_dsp_id` (`sub_FFF061EB`) — Shifts each received byte into a 9-character window; returns 1 for "ICOM3393D" or 2 for "ICOM3393I" after replying 0x55, otherwise 0. [high]
- **`0xFFF06241`** `update_key_exchange` (`sub_FFF06241`) — Runs the challenge exchange (00, c0→~c0, c1→AA, 8 bytes→AA), giving key c0^c1 and counter 0x5D for the packet decoder. Returns 0 when complete, 1 on timeout. [high]
- **`0xFFF062B6`** `update_dv_dsp_packet` (`sub_FFF062B6`) — Handles one decoded DV DSP packet: 00 page write with running sum, 01 expected sum, 0F finish and reset. On the last page it checks the sum, writes the signature "ICOM" over the last 4 bytes and answers FB or FA. Returns true on error. [high]
- **`0xFFF063A0`** `update_dv_dsp` (`sub_FFF063A0`) — DV DSP session: starts the flash programmer with FFF45F56 (replying AA, or FF and return), then receives, decodes and unescapes FE..FD packets into 0xD6C0 and hands them to FFF062B6 until an error. [high]
- **`0xFFF0644B`** `update_if_dsp_packet` (`sub_FFF0644B`) — IF DSP version of the packet handler, writing pages with FFF1272E; no signature is added. Packet `0F 00` waits 2 s and resets the radio by watchdog. `0F` with any other byte restarts only the IF DSP: after 100 ms it holds P9.2 (its reset line, inferred) low for 260 ms, waits for the ready input P8.6, sends all command words again and reads both version strings. Returns 0 to continue, 1 after such a restart, 2 for a write failure and 3 for a wrong sum. [high]
- **`0xFFF06567`** `update_if_dsp` (`sub_FFF06567`) — IF DSP session: erases the DSP flash (FFF126F2), then runs the same FE..FD receive loop and passes packets to FFF0644B. Returns the error code. [high]
- **`0xFFF0661A`** `update_dsp_session` (`sub_FFF0661A`) — Service commands 03 and 04: waits for a DSP identification string, does the key exchange, runs the DV DSP or IF DSP session and finally sets P97 low after an IF DSP session. Returns the session result, or 2 if the key exchange failed. [high]
- **`0xFFF0667A`** `update_send_versions` (`sub_FFF0667A`) — Service command 05: sends the version strings of the Main CPU, Sub CPU, Controller, IF DSP and DV DSP to the PC, with X.XX-XXX for a Sub CPU or Controller that does not answer; the IF DSP always gives 4 characters and the DV DSP 8 hex digits. [high]
- **`0xFFF067C5`** `update_service_loop` (`sub_FFF067C5`) — Main loop of the update mode: sets up SCI2 for 38400 polling, dispatches the command bytes 00-06, polls the Controller and blinks the update indicator every 0x2904 passes. Returns 2 when 0xD5B9 (power off) is set, or 1 when a bridge (01, 02) ended with EXIT or a 03 session ended with an IF DSP restart. After any other end of 00-04 it reads no more commands and only waits for 0xD5B9. Byte 06 never returns (watchdog reset). [high]
- **`0xFFF06BE1`** `civ_port_restart` (`sub_FFF06BE1`) — Applies a new baud setting while running: FFF06C47, then enables the SCI2 receive interrupts and prepares IRQ2 on P1.2 (low-level sense, input buffer) for automatic baud detection. [high]
- **`0xFFF06C47`** `civ_set_baud` (`sub_FFF06C47`) — Clears all pending messages and the receive state and selects the baud index; setting 5 means automatic (start at 9600, bit 7 of 0x8A3B clear), 6 means 38400. [high]
- **`0xFFF06CA3`** `civ_port_init` (`sub_FFF06CA3`) — Power-up setup of the CI-V port: state variables, interrupt priorities, SCI2 at the stored baud rate, TPU2 as free-running time base and the pin settings of the receive line. [high]
- **`0xFFF06DD6`** `civ_apply_baud` (`sub_FFF06DD6`) — Writes the current baud index to SCI2 through sci_set_baud, clears error flags and re-enables receive interrupts. Also called by the automatic baud interrupt. [high]
- **`0xFFF06E2F`** `civ_port_shutdown` (`sub_FFF06E2F`) — Turns SCI2 off and disables its interrupts, the pin interrupt and the baud timer interrupt at power-down. [high]
- **`0xFFF06E59`** `civ_load_settings` (`sub_FFF06E59`) — Reads baud rate, address, transceive flag and antenna-output flag from EEPROM 0x1CD69-0x1CD6B and 0x1CE7F. This happens before the other settings are loaded. [high]
- **`0xFFF06EBE`** `civ_suppress_broadcast` (`sub_FFF06EBE`) — Sets or clears bit 7 of 0x8ABF; FFF36C36 and FFF36D10 set it around an internal frequency change so that no broadcast goes out. [high]
- **`0xFFF06ECA`** `civ_queue_freq_change` (`sub_FFF06ECA`) — After a frequency change queues the frequency broadcast if the main record was changed, and the transmit-frequency message if the changed record is the transmit one (split flag). [high]
- **`0xFFF06EED`** `civ_queue_freq` (`sub_FFF06EED`) — Marks the transceive message 00 (frequency) as pending, bit 6 of 0x8A3D, unless broadcasts are suppressed. [high]
- **`0xFFF06EFF`** `civ_queue_tx_freq` (`sub_FFF06EFF`) — Marks message 1C 03 (transmit frequency for address 01) as pending, bit 4 of 0x8A3D, unless broadcasts are suppressed (0x8ABF bit 7). [high]
- **`0xFFF06F11`** `civ_queue_mode_if_main` (`sub_FFF06F11`) — Queues the mode broadcast only when the record being edited is the displayed one (FFF3E945). [high]
- **`0xFFF06F1B`** `civ_queue_mode` (`sub_FFF06F1B`) — Marks transceive message 01 (mode and filter) as pending, bit 7 of 0x8A3D, unless broadcasts are suppressed (0x8ABF bit 7). [high]
- **`0xFFF06F2D`** `civ_queue_tx_state` (`sub_FFF06F2D`) — Marks message 1C 00 (transmit on/off) as pending when antenna output 0xC432 is enabled; called by the transmit state machine FFF4184B. [high]
- **`0xFFF06F43`** `civ_queue_dstar_callsigns` (`sub_FFF06F43`) — Marks message 20 00 01 pending after new D-STAR call signs were received, if that output is enabled (0x8A3C bit 7). [high]
- **`0xFFF06F55`** `civ_queue_dstar_message` (`sub_FFF06F55`) — Marks message 20 01 01 pending when a complete 20-character D-STAR message has arrived (caller FFF4655C) and 0x8A3C bit 6 is set. [high]
- **`0xFFF06F67`** `civ_queue_dstar_status` (`sub_FFF06F67`) — Compares the D-STAR receive status FFF4E3C5 with the last reported value 0xD617 and marks message 20 02 01 pending when it changed and 0x8A3C bit 5 is set. [high]
- **`0xFFF06F87`** `civ_port_task` (`sub_FFF06F87`) — Main-loop task with the SCI2 interrupts masked. Executes a received frame through FFF0BA9F; otherwise drops stale partial frames after 50 ticks, measures the quiet time and calls civ_send_next when the bus is free. [high]
- **`0xFFF07097`** `civ_restart_quiet_wait` (`sub_FFF07097`) — Restarts the quiet-time measurement after line activity and picks a new wait time: random 9-20 ticks (36-47 at 300 baud), or 5 (20) in short-wait mode. [high]
- **`0xFFF070F8`** `civ_send_next` (`sub_FFF070F8`) — Chooses what to send: an FC jam, a retry, or the pending message with the highest priority, checking all conditions (transceive, scan, blank channel, auto tune). Builds the frame, switches to 9600 in automatic mode and writes the first byte to SCI2; the receive interrupt sends the rest as echoes come back. [high]
- **`0xFFF072F3`** `civ_scale_from_255` (`sub_FFF072F3`) — Scales a CI-V level 0-255 to an item's range and returns lo + (v×(hi-lo+1) + half)/256. [high]
- **`0xFFF0730B`** `civ_scale_to_255` (`sub_FFF0730B`) — Inverse conversion for replies: returns ((v-lo)×256 + 128)/(hi-lo+1) in 0-255. [high]
- **`0xFFF07324`** `civ_parse_freq` (`sub_FFF07324`) — Converts 5 BCD bytes (highest first) to Hz. Returns 0 for non-BCD digits, values above 4294967295 or frequencies outside the tuning ranges (FFF0E540). [high]
- **`0xFFF0735C`** `civ_extend_to_2_bytes` (`sub_FFF0735C`) — Copies two data bytes; if only one was sent it is moved to the low place and the high byte is set to 0. [high]
- **`0xFFF0736E`** `civ_extend_to_3_bytes` (`sub_FFF0736E`) — Same right-alignment for commands with up to three data bytes, padding the missing high bytes with 0. [high]
- **`0xFFF0738E`** `civ_parse_channel` (`sub_FFF0738E`) — Parses a 2-byte BCD memory channel number; returns 1-109, or 0 when invalid. [high]
- **`0xFFF073B4`** `civ_parse_bank_bcd` (`sub_FFF073B4`) — Parses a 2-byte BCD memory bank number and returns 1-5 (banks A-E), 0 when out of range. [high]
- **`0xFFF073D9`** `civ_parse_bank_byte` (`sub_FFF073D9`) — Accepts a single byte 1-5 as bank number, anything else gives 0. [high]
- **`0xFFF073EA`** `civ_parse_level` (`sub_FFF073EA`) — Parses a 2-byte BCD level 0000-0255; the result structure holds an error flag (1 = bad) and the byte value. [high]
- **`0xFFF07414`** `civ_parse_u16` (`sub_FFF07414`) — Parses three BCD bytes to a 16-bit number up to 65535 with an error flag in the top byte; used by the adjustment command FFF09CC7. [high]
- **`0xFFF0744C`** `civ_parse_tone` (`sub_FFF0744C`) — Parses a 3-byte BCD tone in 0.1 Hz (first byte must be 0) and finds its index in the CTCSS table FFF885F6 up to the count from FFF0E601(0); returns the error flag (1 = bad) and index in the `*R15` result structure. [high]
- **`0xFFF0749A`** `civ_parse_dtcs` (`sub_FFF0749A`) — Splits the polarity byte in transmit and receive polarity (0/1 each) and looks up the three octal code digits in table FFF8867C. Returns error flag, index and both polarities packed in one word. [high]
- **`0xFFF07504`** `civ_parse_digital_code` (`sub_FFF07504`) — Parses the one-byte BCD digital code squelch value 00-99 with an error flag. [high]
- **`0xFFF0752D`** `civ_parse_offset` (`sub_FFF0752D`) — Converts a 3-byte duplex offset (units of 100 Hz) to Hz and checks it against the maximum from FFF3F409. The value is returned in the second register. [high]
- **`0xFFF07582`** `civ_parse_callsign` (`sub_FFF07582`) — Checks the first 7 characters of a call sign with FFF1AAED (the 8th is not checked) and packs all 8 to 7 bytes (FFF57B0A); the first result byte is 1 on error. [high]
- **`0xFFF075B0`** `civ_parse_band_stack` (`sub_FFF075B0`) — Parses band number (BCD 1-13) and register (1-3) of the band-stack command into zero-based values; bands not available in this version are refused. Returns error flag (1 = bad), band and register in the `*R15` result structure. [high]
- **`0xFFF075FF`** `civ_parse_mode_filter` (`sub_FFF075FF`) — Converts CI-V mode and filter to the record byte `filter-1 << 4 | mode` with table FFF98151. DV is refused without the D-STAR function (0xE9DF = 0), WFM accepts only filter 1. Returns error flag (1 = bad) and mode byte in the `*R15` result structure. [high]
- **`0xFFF07671`** `civ_parse_channel_flags` (`sub_FFF07671`) — Checks and splits three memory bytes: data mode (0/1), duplex (0-2), tone type (0-3) and digital squelch (0-2). Returns error flag (1 = bad) and the four fields in the `*R15` result structure. [high]
- **`0xFFF076AF`** `civ_parse_two_flags` (`sub_FFF076AF`) — Splits a byte into two nibbles that must each be 0 or 1, used for the split and select-scan marks of a memory write (FFF0894A). Returns error flag (1 = bad) and both flags in the `*R15` result structure. [high]
- **`0xFFF076D6`** `civ_parse_channel_record` (`sub_FFF076D6`) — Converts the 47-byte memory contents to a 36-byte channel record, field by field as in the table above. Returns 0 if every field is valid, otherwise 1. [high]
- **`0xFFF07836`** `civ_check_1_to_4` (`sub_FFF07836`) — Returns 0 for values 1-4 and 1 otherwise, the range check for the call channel (or register) selector of FFF08AFC. [high]
- **`0xFFF07847`** `civ_00_set_frequency` (`sub_FFF07847`) — CI-V command 00 (and, by entries FFF0784F and FFF0785E, 05 and 25). Missing high bytes are filled from the present frequency, or with 0 for command 00 and on a blank channel. After the range check it cancels CW auto tune, stores the frequency in the working record 0xD5C1 and starts the update; refused while 0xBF33 or FFF435AA is active. Returns 0 (OK) or 2 (NG). [high]
- **`0xFFF07938`** `civ_01_set_mode` (`sub_FFF07938`) — CI-V command 01 (and, by entries FFF07941 and FFF07949, 06 and 26). Converts mode and optional filter (when missing: filter 1 for 01, the default from FFF20503 for 06 and 26; 01 also limits a bad filter number to 1-3 instead of refusing it), checks DV and data-mode restrictions, and writes the mode byte at 0xD5C5 and data-mode bit at 0xD5C6. On a blank memory channel it first creates a default record. The old form `05 00` at 10 MHz and above is read as USB, below as LSB. Returns 0 or 2. [med]
