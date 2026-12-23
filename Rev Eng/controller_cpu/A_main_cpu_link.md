# Controller <-> Main CPU serial link

The controller has almost no radio logic of its own. The Main CPU (RX610) owns all state and writes it, as raw bytes, into a 952-byte **display map** inside the controller over a
serial line; the controller renders whatever is in that map. In the other direction the controller keeps a 32-byte **status block** (keys, touch, dials, pots, microphone) and
sends the parts that changed. This page documents that link: it is the interface that joins the front panel to the rest of the radio.

## How it works

**Physical layer.** USART3, TX = PB10, RX = PB11, 38400 baud, 8N1. Transmission is interrupt driven (TC), reception by the RXNE interrupt (IRQ 39).

**Framing.** `FE <payload> FD`. There is no checksum and no length byte.
- A payload byte >= 0xFD is sent as two bytes: `FF`, then `byte & 0x0F` (so FD -> FF 0D, FE -> FF 0E, FF -> FF 0F). The receiver accepts only 0D, 0E and 0F after FF and adds 0xF0.
- `FE` always restarts reception. A bad escape or more than 0x3BA bytes drops the frame. A receive error (SR & 0x0E: overrun, noise, framing) resets the count, so the rest of that frame is ignored.
- A lost frame is not re-requested. Recovery is by the `F0` resync.

**Main -> Controller payloads**

| First byte | Meaning | Reaction |
|---|---|---|
| `F0` | hello / resync request | sends `F1`, then the complete 32-byte status block; also ends "waiting for F1" |
| `F1` | answer to our `F0` | clears flag 0x40 |
| `F2` | no operation | ignored |
| `F8` | unknown command | sets bit 7 of 0x20001F8C |
| 00..03 | high byte of a 16-bit display-map offset; low byte and data follow | if offset and offset+n-1 are both < 0x3B8, the data is copied to 0x200017B4 + offset. If map byte 7 is then 2, a full refresh is forced (0x20001FB0/FB1 = 1) |

**Controller -> Main payloads**

| Payload | When |
|---|---|
| `F0` | at start-up, every 10 ms until `F1` arrives (gives up after 300 ms) |
| `F1` | answer to a received `F0` |
| `<offset> <data...>` | offset 00-1F into the status block. All 32 bytes after a sync, then only groups that differ from the shadow copy 0x20001E44 |
| `00 <status0>` | keep-alive after 100 ms without transmission |
| `50 "ICOM INC. (C)2013"` | every 500 ms while status byte 0 is 1 (firmware-update mode). The text is stored XOR 0x55 at 0x08032D74 |

The bootloader speaks a subset of the same protocol (see `A_bootloader.md`): it answers `F0` with `F1` and `00 03`.

Typical start (constructed from the code, not from a capture):

```mermaid
sequenceDiagram
 participant C as Controller (STM32)
 participant M as Main CPU (RX610)
 C->>M: FE F0 FD (every 10 ms)
 M->>C: FE F1 FD
 M->>C: FE F0 FD
 C->>M: FE F1 FD, then FE 00 [32 status bytes] FD
 M->>C: FE 03 AD [change counter] FD, FE 00 0A [screen id] FD ...
 C->>M: FE 17 [dial hi] [dial lo] [speed] FD (dial turned)
 C->>M: FE 00 [mode] FD (100 ms keep-alive)
```

**Triple buffer.** Received bytes land in the RX map (0x200017B4). When the change counter at offset 0x3AD differs from the last one seen, `display_buffer_commit` copies the RX map to the staged map (0x200013FC), and to the active map (0x20001044) once the display task is idle, then wakes that task. So the Main CPU can write a screen in several frames and publish it by bumping byte 0x3AD.

**Status block sent to the Main CPU (0x20001E24)**

| Offset | Content |
|---|---|
| 00 | Controller mode: 1 firmware update, 3 bootloader, 4 touch calibration, 5-8 factory test entries |
| 0E | Keys on PB5-PB7 (bits 5-7, 1 = pressed) |
| 0F, 10 | 16 keys decoded from four ADC resistor ladders |
| 11 | digital lines (Main CPU `0xB5B9`): b0 jack plug detect (PA8), b1 mic PTT (PA12, gated by PE10), b2 main-dial click switch (PD2), b3 remote mic present (PA11), b4-b5 CW paddle DASH/DOT (PA4, PA5), b7 remote mic data active |
| 12, 13 | microphone UP/DOWN (b7, b6), external keypad keys (b5-b2); raw 8-bit level of that input |
| 14-16 | touch result: window code, page and item under the finger |
| 17, 18 | main dial counter, 16-bit big-endian, free running |
| 19 | dial speed class 0-2 |
| 1A, 1B | M-CH (PB12/13) and BANK (PB14/15) rotary encoder counters (8-bit, free running) |
| 1C, 1D | AF (ADC ch 8) and RF/SQL (ADC ch 9) potentiometers, 8 bits |
| 1E, 1F | remote-control microphone key code |

**Display map, control area** (screen bodies are in `A_screens.md`)

| Offset | Content |
|---|---|
| 000 | command: 1 = go to firmware update, 2 = touch calibration |
| 001 | LEDs: b7 RX, b6 TX, b5 PBT, b4 RIT |
| 002 | seven output lines on port E (Main CPU `0xB1F2`): b7/b6 PE0/PE1 speaker/phones output select, b5 PE7 audio gate/AF mute, b4/b3 PE8/PE9 mic-connector AF output lines, b2 PE10 PTT/mic enable (also gates PA12), b1 PE15 TX monitor audible |
| 003 | b7 dial click mode |
| 004, 005, 006 | LED brightness, LCD backlight, LCD contrast |
| 007 | display mode: 1 normal screens, 2 two-line message (texts at 009 and 02A) |
| 009 | b7 Japanese font, b6 Japanese texts, b5 bold, b4 scroll speed |
| 00A | screen id 1-32 |
| 027.. | body of the screen |
| 098, 24A, 31C, 374, 383 | lower panel, popup, message window, setting window, entry window ids |
| 3AD | change counter = "publish" |
| 3AE-3B5 | four low/high ADC windows for the external keypad |
| 3B6, 3B7 | main dial speed thresholds |

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| 0x20001F84 | link flags: 01 escape pending, 02 TX busy, 10 send full status, 20 send F1, 40 send F0 / waiting for F1 | all functions below |
| 0x20000C88, 0x20001F2A | receive buffer and count | `link_rx_byte` |
| 0x20001C8C, 0x20001F27-29 | transmit buffer; length, index, last byte | `link_tx_service` |
| 0x20001E44 | shadow of the last status sent | `link_send_status_changes` |
| 0x08032D88 / 0x08032DA8 | first offset / length of the change group each status byte belongs to (e.g. bytes 17-18, 1E-1F and touch 14-16 always travel together) | table dump |
| 0x20001F89 / F11 / F8B / F88 | software timers (4, 2, 4, 4 ms units): F1 timeout, F0 repeat, keep-alive, ID string | `link_sync_with_main`, `link_tx_service` |

## Interfaces
- Main CPU: display map in, status block out. Any Main CPU routine that builds `FE hi lo ...` frames with offsets < 0x3B8 is drawing on this controller.
- `A_front_panel_inputs.md` fills the status block; `A_screens.md` and the `B_` files read the active map.
- `sub_80647CE` (range B) reacts to map byte 0 = 1 by jumping to the bootloader.

## Open questions
- Purpose of command `F8`: it sets bit 7 of 0x20001F8C, which has no reader in this controller image, and the Main CPU firmware never sends `F8` (`sub_FFF24955` only sends `F0` and `F1`). It appears to be an unused or factory-jig hook.

## Functions
- **`0x080328C4`** `link_init` (`sub_80328C4`) — Sets up USART3 through the shared 38400 baud routine, enables IRQ 39 in the NVIC, clears the receive count and link flags and enables the RXNE interrupt. [high]
- **`0x08032918`** `link_sync_with_main` (`sub_8032918`) — Start-up handshake: sends `F0` every 10 ms (flag 0x40) while running the transmitter, until the Main CPU's `F1` clears the flag or 300 ms have passed. It then lets the normal cyclic status traffic take over. [high]
- **`0x08032960`** `link_tx_service` (`sub_8032960`) — Transmit scheduler, called every main loop pass. If the transmitter is free it sends, in priority order: `F1` acknowledge, `F0` hello (every 10 ms; nothing else goes out while it is pending), the full 32-byte status, the `ICOM INC. (C)2013` string every 500 ms in update mode, a `00 <status0>` keep-alive after 100 ms of silence, else changed status groups. [high]
- **`0x08032A52`** `link_build_id_string` (`sub_8032A52`) — Writes a plain `I` and then 16 bytes from 0x08032D75 decoded with XOR 0x55, giving `ICOM INC. (C)2013`; the copyright text is therefore not readable in the image. [high]
- **`0x08032A94`** `link_send_status_changes` (`sub_8032A94`) — Finds the next status byte that differs from the shadow copy, searching from the position after the last group sent (0x20001F26) and wrapping round, looks up its group start and length, updates the shadow and sends that group. Only one group goes out per call; if nothing changed it does nothing. No meaningful return value. [high]
- **`0x08032B38`** `link_send_block` (`sub_8032B38`) — Builds a frame in 0x20001C8C: `FE`, offset, a3 data bytes with FD/FE/FF escaped as `FF 0x`, `FD`. Then sets the busy flag, writes the first byte to USART3 and enables the TC interrupt. [high]
- **`0x08032B8C`** `link_rx_byte` (`sub_8032B8C`) — Receive state machine for one byte: frame start, escape handling, buffering, and at `FD` the command dispatch (F0, F1, F2, F8 or display-map write with bounds check). [high]
- **`0x08032C9E`** `usart3_isr` (`App_USART3_IRQHandler`) — USART3 interrupt. RXNE passes the byte to `link_rx_byte`, or on a line error discards it and resets the count. TC sends the next byte of the frame and, after the last one, disables the TC interrupt and clears the busy flag. [high]
