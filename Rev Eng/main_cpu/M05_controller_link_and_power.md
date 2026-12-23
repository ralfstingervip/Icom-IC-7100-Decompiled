# Controller serial link, power key and auto power off (Main CPU side)

The Main CPU and the front-panel Controller (STM32) are joined by one serial line. The Main CPU sends the 952-byte **display map** that tells the Controller what to draw; the Controller sends a 32-byte **status block** with keys, touch, dials and pots. This file documents the Main CPU end of that link: SCI1 set-up, the start-up handshake, the transmit scheduler, the two interrupt handlers and the loss-of-link detection. The other end is described in `../controller_cpu/A_main_cpu_link.md`; the two descriptions were compared and agree.

The same address range holds the housekeeping around being switched on: the power key, auto power off (APO), and the check that keeps the XFC state in step with the XFC key.

## How it works

### Physical layer

| Item | Value | Evidence |
|---|---|---|
| Peripheral | SCI1 (0x88248-0x8824F) | register addresses, RX610 memory map |
| Format | asynchronous, 38400 baud, 8N1 | baud table row 5 at 0xFFF8826A: SMR 0x00, BRR 0x4F with SEMR 0x10 (ABCS = 1), PCLK 49.152 MHz |
| Interrupts | 218 receive error and 219 receive -> 0xFFF24A32, 220 transmit empty -> 0xFFF249CA; priority 3 | vectors 0xFFF00368-0xFFF00370, IPR 0x87381 |
| Hardware flow control | none | |

### Framing (both directions)

`FE <payload> FD`. No length, no checksum. A payload byte of 0xFD or more is sent as `FF` followed by `byte & 0x0F` (FD -> FF 0D, FE -> FF 0E, FF -> FF 0F). The receiver accepts only 0D, 0E and 0F after FF and subtracts 0x10. `FE` always restarts reception. A bad escape or more than 0x21 payload bytes drops the frame; after a receive error (SSR & 0x38: overrun, framing, parity) the flags are cleared, and the byte is discarded.

### Main -> Controller payloads

| Payload | Sent when | Function |
|---|---|---|
| `F0` | hello / resync, every 10 ms while flag 0x80 is set | `link_send_f0` |
| `F1` | answer to a received `F0` | `link_send_f1` |
| `00 00 <952 bytes>` | complete display map, after start and after every received `F0` | `link_send_full_map` |
| `<offset hi> <offset lo> <data>` | changed part of the display map | `link_send_changed_groups` |
| `03 B8 "ICOM INC. (C)2013" 0D 0A` | every 500 ms while the copyright screen is on (0xD5B7 = 4) | `link_send_copyright_string` |

The last frame uses offset 0x3B8, one past the end of the display map, so the Controller drops it. It only makes the copyright text visible to someone who monitors the line. The text is stored XOR 0x55 at 0xFFF9B467.

### Controller -> Main payloads

| Payload | Reaction |
|---|---|
| `F0` | clears "waiting for F1", queues `F1` and a full map, and resets the status block parts that must not act twice (`sub_FFF1CBC5`: touch bytes, microphone key code, publish counter = 1) |
| `F1` | clears "waiting for F1" |
| `<offset> <data>` | offset 00-1F, copied to 0xB5A8 + offset if the block stays inside 32 bytes |
| anything else (for example the Controller's `50 "ICOM..."`) | ignored |

Every accepted frame sets 0xAEF8 = "link alive".

### Transmit scheduler (`link_service`, 0xFFF246FB)

Called from the main loop and from every waiting loop. When the transmitter is idle it sends one thing, in this order: `F1`; `F0`; full map; changed map group; copyright string.

`link_send_changed_groups` walks through six groups. For a group it compares the new map with the shadow of what was sent (0xB5C8) and trims the block to the span from the first to the last changed byte.

| Group | Map offset | Length | Content |
|---|---|---|---|
| 0 | 000 | 9 | command, LEDs, output lines, brightness, contrast, display mode |
| 1 | 009 | 0x109 | screen id, status line, screen body |
| 2 | 112 | 0x138 | list rows, lower panel |
| 3 | 24A | 0x12A | popup and message window |
| 4 | 374 | 0x39 | setting windows, value overlays |
| 5 | 3AD | 0x0B | publish counter, external keypad windows, main dial speed limits |

Sending any of groups 1-4 increments the publish counter at map offset 0x3AD (RAM 0xB59D). Group 5 goes last and therefore delivers the new counter after all other data; the Controller then switches to the new picture in one step. At most three groups without changes are skipped per call. 0xD5AB bit 0 ("map ready") is cleared at the end of the round. Until then `display_refresh` does not build a new map.

```mermaid
sequenceDiagram
 participant M as Main CPU
 participant C as Controller
 M->>C: FE F0 FD (each 10 ms, up to 300 ms)
 C->>M: FE F1 FD
 C->>M: FE F0 FD
 M->>C: FE F1 FD
 M->>C: FE 00 00 [952 map bytes] FD
 C->>M: FE 00 [32 status bytes] FD
 loop running
  M->>C: FE 01 12 [changed bytes] FD
  M->>C: FE 03 AD [counter] FD
  C->>M: FE 14 [touch page, item] FD
  C->>M: FE 00 [mode] FD keep-alive, 100 ms
 end
```

### Link loss

If nothing valid arrives for more than 0x36 timer units of 4 ms (about 220 ms) 0xAB19 is set, unless supervision is off (0xC431 = 0) or the Controller reports mode 3 (bootloader). `power_key_poll` then switches the radio off as soon as no SD card access is running. During start-up the caller `sub_FFF1CB43` instead sets the port and watchdog so that the CPU resets.

### Power key and APO

- **Power key:** port bit 0x8C041 b0, low = pressed. It must first be seen released for 30 ms. Then a press of 500 ms calls `sub_FFF1CF3E(1)`, the power-off sequence. It is delayed while the SD card is busy (`sub_FFF68CCA`). A shorter press counts as user activity only.
- **APO:** setting 0xC33B = 0-4 selects 0, 30, 60, 90 or 120 minutes (table 0xFFF8C9D0, seconds). 0x3416 counts seconds without activity. In the last 10 s the notice "AUTO POWER OFF" (overlay 5, number 0) and a warning beep are repeated each second; then `sub_FFF1CF3E(0)`. `user_activity` or transmitting resets the counter.

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| 0xB1F0-0xB5A7 | display map being built (offset = address - 0xB1F0) | `link_send_full_map` |
| 0xB5C8-0xB97F | shadow of the map as sent | same |
| 0xB5A8-0xB5C7 | received status block | `sci1_rx_isr` |
| 0xB980 | link flags: 01 escape pending, 02 TX busy, 04 status received, 08 send copyright string, 10 restart the group walk, 20 send full map, 40 send F1, 80 send F0 / waiting for F1 | all functions |
| 0xAB1A, 0xAB1B.. | receive buffer: offset byte, data; 0xAEF5 = count + 1 | `sci1_rx_isr` |
| 0xAB3B, 0xAB3C, 0xAB3D.. | transmit buffer: offset high, low, data; 0x341A length, 0x341C index, 0xAEF6 last byte sent | `link_start_frame`, `sci1_tx_isr` |
| 0xAEF7 | current group 0-5 | `link_send_changed_groups` |
| 0xAEF8, 0xAB19, 0xDA3F | alive flag, link-lost flag, 4 ms silence timer | `link_service` |
| 0xAB18 | 1 = handshake answered, 0 = timed out | `link_handshake` |
| 0xAB17 | power key: b7 released seen, b6 pressed | `power_key_poll` |
| 0xAB02 b7, 0xAB01, 0x3416 | activity flag, APO expired, idle seconds | `apo_poll` |

## Interfaces

- In: start-up `sub_FFF1CB43` (init, handshake), main loop `sub_FFF28C7C` (service, power key, APO, XFC), waiting loops of the clone, update and opening screens.
- Out: `sub_FFF1CF3E` power-off sequence, `xfc_monitor_toggle` (0xFFF21A70), overlay functions in `M05_main_screen_display.md`, beep `sub_FFF05BD0`.
- In update mode (`M01_civ_port_and_update_service.md`) SCI1 is polled by other code with the frame `FE 00 <cmd> <data> FD`.

## Open questions

- Resolved: `0xC431` is menu setting `0x2D` ("P-OFF (With No Controller)", default 1, menu `41 FUNCTION` in `M06_menus_and_settings.md`), modified through the generic settings editor (`0xFFF81D1C`) and CI-V `1A 05`; `link_handshake` clears it only when link supervision is not active.
- `sub_FFF24542`, `sub_FFF24564` and `sub_FFF24565` are empty in this build. They sit where hooks for "power key pressed", "short press" and "key function refused" would be.

## Functions

- **`0xFFF2433E`** `xfc_sync` (`sub_FFF2433E`) — Main-loop check: the wanted XFC state is "panel XFC key held (status 0x0E b6) or PTT latch 0xD5A8 b0", the key being ignored under panel lock. If it differs from 0xD5A8 b6 calls `xfc_monitor_toggle`. Skipped while the mic XFC key is held (0xAA3F b5) and the mic is not locked. [high]
- **`0xFFF24386`** `user_activity` (`sub_FFF24386`) — Marks user activity (0xAB02 b7) so that APO restarts, and removes the full-page start-up reminder (0xD602 other than 0 or 1) with a redraw. Called for keys, dials, CI-V and the short power key press. [high]
- **`0xFFF243AA`** `apo_poll` (`sub_FFF243AA`) — Auto power off. On activity or while transmitting clears the counters and the notice; otherwise counts seconds in 0x3416 against the limit from 0xFFF8C9D0, warns with overlay and beep 0x13 during the last 10 s and then runs the power-off sequence once the SD card is idle. [high]
- **`0xFFF24496`** `power_key_reset` (`sub_FFF24496`) — Clears the power key flags 0xAB17 b7-6 and its 10 ms timer, so the key must be released again before it counts. [high]
- **`0xFFF244AA`** `power_key_poll` (`sub_FFF244AA`) — Debounces the power key (30 ms) and dispatches: while held clears CI-V remote PTT (`0xD5A8` b5), 500 ms hold = power off (`power_key_hold_check`), short press = calls `power_key_short_hook` if argument `param_1 != 0` then `user_activity`. Also starts the power-off sequence (`sub_FFF1CF3E(0)`) once the SD card is idle (`sub_FFF68CCA() == 0`) when the controller link is lost (`0xAB19`). [high]
- **`0xFFF24542`** `power_key_press_hook` (`sub_FFF24542`) — Empty hook called when the power key goes down; returns 0 = continue. [high]
- **`0xFFF24545`** `power_key_hold_check` (`sub_FFF24545`) — After 50 ticks of 10 ms with the key down calls `sub_FFF1CF3E(1)` (power off by key) unless the SD card is being accessed; returns 1 to restart the key state machine. [high]
- **`0xFFF24564`** `power_key_short_hook` (`sub_FFF24564`) — Empty function (single RTS) called for a short press when the argument of `power_key_poll` is non-zero; no caller in this build passes that. [high]
- **`0xFFF24565`** `key_function_blocked_hook` (`sub_FFF24565`) — Always returns 0. Called at the start of the NB, NR and similar key handlers of the previous part, which would give an error beep on a non-zero result. [high]
- **`0xFFF24568`** `key_is_touch_press` (`sub_FFF24568`) — Returns whether the key code being handled (0xAB08) is 0x30, a touch press. [high]
- **`0xFFF24577`** `link_init` (`sub_FFF24577`) — Clears the link state, sets SCI1 to 38400 8N1 (baud table row 5), SCMR 0xF2, SEMR 0x10, port bit 0x8C062 b5, TX/RX enable, interrupt priority 3, clears pending errors and enables the receive and error interrupts. [high]
- **`0xFFF2467D`** `link_handshake` (`sub_FFF2467D`) — Start-up handshake: requests `F0` + full map, turns link supervision off and runs `link_service` until `F1` arrives or 300 ms have passed (0xAB18 = 0 on timeout), then waits up to 48 ms until the full map has gone out and a status block has come in. [high]
- **`0xFFF246FB`** `link_service` (`sub_FFF246FB`) — Transmit scheduler and link watchdog: sends the next pending item by priority (F1, F0, full map, changed groups, copyright string) when the line is free, and sets 0xAB19 after about 220 ms without a valid frame. [high]
- **`0xFFF247A4`** `link_send_f1` (`sub_FFF247A4`) — Clears flag 0x40 and starts the one-byte frame `FE F1 FD` through the shared tail at 0xFFF24955. [high]
- **`0xFFF247B2`** `link_send_f0` (`sub_FFF247B2`) — If the 2 ms timer 0xDA17 has reached 5, restarts it and starts the frame `FE F0 FD`. [high]
- **`0xFFF247C8`** `link_send_full_map` (`sub_FFF247C8`) — Clears the full-map, restart and map-ready flags, copies all 0x3B8 bytes from 0xB1F0 to the shadow 0xB5C8 and sends them as one frame with offset 0. [high]
- **`0xFFF24804`** `link_send_changed_groups` (`sub_FFF24804`) — Takes the next of the six map groups, finds the changed span with `sub_FFF1AC14`, updates the shadow and sends that span with its map offset. Increments the publish counter 0xB59D when a group 1-4 was sent. After group 5 clears "map ready". When no map is ready, a restart request (0xB980 b4) checks group 0 only (LEDs, brightness), once. [high]
- **`0xFFF24930`** `link_send_copyright_string` (`sub_FFF24930`) — Decodes the 17-character text at 0xFFF9B467 (`sub_FFF1CC1A`, XOR 0x55), appends CR LF and sends the 19 bytes with offset 0x3B8. [high]
- **`0xFFF24968`** `link_start_frame` (`sub_FFF24968`) — Fills the transmit buffer with the 16-bit offset and n data bytes, sets length and busy flag, enables the transmit interrupt and writes 0xFE to TDR. The second entry 0xFFF24955 builds a one-byte frame, 0xFFF2498D only starts the transmission. [high]
- **`0xFFF249CA`** `sci1_tx_isr` (`isr_vec_220`) — Transmit-empty interrupt (vector 220). Sends the next buffer byte with FF escaping, then 0xFD; after that byte it clears the busy flag and disables the interrupt. [high]
- **`0xFFF24A32`** `sci1_rx_isr` (`isr_vec_218`) — Receive and receive-error interrupt (vectors 218 and 219). Clears line errors, handles FE, FD and the FF escape, collects up to 0x21 bytes and on FD executes the frame: F0, F1 or a write into the status block 0xB5A8. [high]
