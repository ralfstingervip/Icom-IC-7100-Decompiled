# D-STAR call sign ticker and received-position window

In D-STAR operation the radio shows a scrolling line at the bottom of the screen: who is calling (`RX:`), a text message (`MSG:`), an error report from the network (`UR?:`, `RPT?:`), the repeater set by the automatic reply function (`SET:`), or during transmission the own or called call sign (`UR:`, `MY:`). If a station sends its GPS position, a larger window with coordinates, distance, bearing compass and the same scrolling texts opens.

This subsystem decides which of these texts is shown and for how long, looks up the station name in the memory lists, and scrolls the text. The D-STAR header decoder and the GPS code (other parts) only post requests.

## How it works

### Ticker

A request is made with `dstar_ticker_request(type, flags)`:

| Type | Caller | Condition | Data copied |
|---|---|---|---|
| 2 transmit call sign | `sub_FFF4E93D`, at the start of a DV transmission | 0xC32F ("TX call sign display") not 0 | 1 = called station (UR), 2 = own call sign (MY) |
| 3 message | `sub_FFF4655C`, slow data block type `@` complete | 0xC32D ("RX message display") on and text not blank | 20 characters from 0xEA56 |
| 4 repeater set | code after `sub_FFF4E38A`, a call to the own call sign arrived | delayed 1 s after the request | repeater call sign from 0xEA08 |
| 5 received call | `sub_FFF444B6`, header complete | 0xC32C ("RX call sign display") not 0 | caller and suffix from 0xE9F4, error flags from the header |

Requests are only bits in 0x2C36, so several can wait. `dstar_ticker_next` takes the most important one:

```mermaid
flowchart TD
 A[dstar_ticker_task, main loop] -->|"screen does not allow it, menu or window open"| X[cancel all]
 A --> B{"current text finished or new request?"}
 B --> C["1. transmit call b6"] --> D["2. received call b4"] --> E["3. repeater set b7"] --> F["4. message b5"] --> G["5. hold the last call b3"] --> H[nothing: ticker off]
```

- Display: the first characters stand still for 0x2C3A ticks (200 = 2 s, 100 = 1 s for error reports and for a message that follows a call; both double at slow scroll speed), then the text moves one character every 1 s (slow) or 0.5 s (fast, 0xC330) until it is gone.
- "Hold" setting (0xC32C = 2): after everything else has been shown, the call sign comes back without scrolling and stays until the reception ends.
- A text of higher level is not interrupted by a lower one: a request restarts the ticker only if its type number is at least the level shown (0x2C38).
- Opening a timed message window and showing the ticker exclude each other.

Label shown, by type byte 0x2C39 and table 0xFFF985EB (value sent to the Controller in bits 7-5 of map byte 0x388):

| 0x2C39 | Table | Label | Set by |
|---|---|---|---|
| 0 | 2 | `RX:` | normal received call |
| 1 | 4 | `UR?:` | header flag bits = 2 (no reply from the called station) |
| 2 | 5 | `RPT?:` | header flag bits = 1 (repeater could not relay) |
| 3 | 3 | `MSG:` | message |
| 4 | 0 | `UR:` | transmit, called station |
| 5 | 1 | `MY:` | transmit, own call |
| 6 | 6 | `SET:` | repeater set automatically |

Names: the ticker only has the call sign at first. It starts a background search (`sub_FFF4FE07`, one slot per text) through the call sign memory and the repeater list. When the result word arrives (byte 0: 1 = call sign memory, 2 = repeater list; low 16 bits = index), the name is added in brackets, `(name)`, and the scrolling restarts.

### Received-position window

`sub_FFF46A7B` stores a received position record at 0xC28 and opens window 0x5D if 0xC32E ("RX position display") is on; if the window is already open and the same station sends again, only the numbers are refreshed.

Fields written to the display map (window area 0xB50C):

| Map address | Length | Content |
|---|---|---|
| 0xB50F | 1 | b7-4 compass mode and validity (set only with a valid own position) |
| 0xB510 | 1 | high nibble course arrow, low nibble north mark, 16 directions |
| 0xB511 / 0xB51B | 10 / 11 | latitude / longitude in the format set by 0xC34D |
| 0xB526 | 8 | altitude |
| 0xB52E | 7 | distance |
| 0xB535 | 10 | date and time of the position (from 0xC3B, `sub_FFF2FFAD`); blinks for an old or future time |
| 0xB53F b7-5 | - | label: 2 `RX:`, 3 `MSG:` |
| 0xB540 (length 0xB554) | 20 | station name or message |
| 0xB555 (length 0xB562) | 13 | call sign |
| 0xB563 | 1 | scroll position |

The compass has three modes (0xC412): 0 = own heading up, 1 = north up, 2 = south up. Distance and direction are calculated by `sub_FFF548F6`/`sub_FFF54932` from the own GPS or manual position (0xC34A).

When the window opens, the time in the position record is compared with the clock (corrected by the UTC offset 0xC338, unit 5 minutes). If they differ by more than 120 s the time is shown blinking: 0x8D73 gets 0x58, a counter of five blinks with bit 3 as the phase (640 ms on, 360 ms off), and in the off phase digits are replaced by code 0x04 (blank).

The scrolling line of the window runs through phases (0x8D73 bits 0-2): 0 start, 1 call sign and name, 2 check for a message, 3 message, 4 finished.

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| 0x2C36 | request bits: b7 repeater set, b6 transmit call, b5 message, b4 received call, b3 hold | 0xFFF11F21 |
| 0x2C38 / 0x2C39 | level shown (0 off, 1 held call, 2 transmit, 3 message, 4 repeater, 5 call) / label type 0-6 | 0xFFF11FC6..0xFFF12066 |
| 0x2C3A | standing time, compared with timer 0x3706 (10 ms); 0 = scrolling | 0xFFF11D3E |
| 0x2C3C b7 | choose the next text now | 0xFFF11D3E |
| 0x2C3E | delayed "repeater set" request | 0xFFF11A7B |
| 0x2C3F (13), 0x2C4C | received call and suffix `CALL/SUFX`, length | 0xFFF11B43 |
| 0x2C4D (20), 0x2C61 | its name in brackets, length | 0xFFF1208F |
| 0x2C62 | b7-6 error kind, b5 the call was for this radio, b4 name search running | 0xFFF11B43 |
| 0x2C63, 0x2C71 / 0x2C86 b7 | repeater call, name / search running | 0xFFF11BCD |
| 0x2C87 (20), 0x2C9B | message, length | 0xFFF11C20 |
| 0x2C9C, 0x2CAA / 0x2CBF | transmit call, name / b7 own call, b6 search running | 0xFFF11C5D |
| 0x2CC0 | a DV signal was seen, used to end "hold" | 0xFFF11D3E |
| 0x8D62 (16), 0x8D72 | name of the position sender, search running | 0xFFF1178D |
| 0x8D73 | b7-4 blink counter, b3 blink phase, b2-0 scroll phase | 0xFFF118FE |
| 0x8D74 | scroll flags: b7 restart, b6 finished | 0xFFF122E3 |
| 0x8D75, 0x8D76, 0x8D77 | scroll position, text length, ticks per character (100 or 50) | 0xFFF122E3 |
| 0xE9E4 b0-2 | D-STAR control flag: 1 relay not possible, 2 no reply | 0xFFF444B6 with the labels above |
| 0xE9F4 (12) / 0xEA00, 0xEA08 / 0xEA10 | received header: caller + suffix / two repeater call signs / called station | 0xFFF4E101, 0xFFF444B6 |
| 0xEA22 (8) | own call sign | equals 0xEA10 when the call is for this radio |
| 0xEA56 (20) | received message | 0xFFF4655C |
| 0xC28, 0xC31, 0xC3B, 0xC44, 0xC50 | position record: latitude, longitude, day/time, call sign, message | 0xFFF46A7B |

## Interfaces

- In: `dstar_ticker_request` (D-STAR and GPS parts), `dstar_ticker_cancel` (25 callers: any dial, key or menu action removes the ticker).
- Out: search service `sub_FFF4FE07` reads the strings through `ticker_call_ptr`, `ticker_tx_ptr` and `ticker_repeater_ptr`. Names come from `sub_FFF5AE5E` (call sign memory, EEPROM) and `sub_FFF4D361` (repeater list).
- Drawing: the render code of M06 (`sub_FFF26811`) jumps to 0xFFF11E36, which copies the strings to 0xB573..0xB59C of the display map. The Controller draws them with `dv_ticker_line` and `window_7_received_position`.

## Open questions

- `ticker_scroll_save`, `ticker_scroll_restore` and `ticker_scroll_drop_saved` have no callers.
- The numbers in seconds assume the 0.5 ms base tick explained in M03_dtmf_nvram_cw_keying.md.

## Functions

- **`0xFFF113BD`** `blank_time_digits` (`sub_FFF113BD`) — Copies n characters but replaces digits, 0x0F, `-` and `:` with code 0x04 (blank glyph). Produces the off phase of the blinking time in the position window. [high]
- **`0xFFF113ED`** `position_scroll_length` (`sub_FFF113ED`) — Returns the length to scroll in the position window: in phase 1 call plus name (at most 33) plus 1, in phase 3 message length plus 1, else 0. [high]
- **`0xFFF11420`** `position_window_draw` (`sub_FFF11420`) — Refresh hook of window 0x5D: clears the fields, then writes latitude, longitude, altitude, distance, time, compass byte, call sign with name or message and the scroll position into 0xB50F-0xB563. The compass is rotated according to 0xC412 (heading, north or south up); without a valid own position (or with an unknown direction) the compass is switched off (0xB50F = 0x80 in b7-4) and without one the distance is shown as dashes, all other fields are still filled. [high]
- **`0xFFF1178D`** `position_window_start` (`sub_FFF1178D`) — Makes the received coordinates the target of the distance calculation and turns that calculation on (0xF1EA). With argument 1 it also resets the old result, starts the name search for the sender 0xC44, compares the time of the record with the clock and starts the blink animation if the record is more than 120 s old, if its time is invalid, or, for a record without a valid day, if it lies 120 s or more ahead of the clock, and starts the scrolling. [high]
- **`0xFFF118E4`** `position_window_open` (`sub_FFF118E4`) — Open hook of window 0x5D: `position_window_start(1)`. [high]
- **`0xFFF118E9`** `position_window_update` (`sub_FFF118E9`) — Called when the same station sends a new position while the window is open: updates the target without restarting the texts, requests a redraw. [high]
- **`0xFFF118F2`** `position_window_closed` (`sub_FFF118F2`) — Close callback: writes key action 4 to `*param_1`, turns the distance calculation off (0xF1EA = 0) and returns 2 ("close"). [high]
- **`0xFFF11A2B`** `dstar_ticker_init` (`sub_FFF11A2B`) — Power-on: clears the 140-byte ticker block at 0x2C36 and the scroll variables. [high]
- **`0xFFF11A3B`** `dstar_ticker_cancel` (`sub_FFF11A3B`) — Drops all requests and the visible ticker and forgets running name searches; redraws if something was visible. [high]
- **`0xFFF11A6A`** `dstar_ticker_end_hold` (`sub_FFF11A6A`) — Clears the hold request; if the held call is on screen, triggers the choice of the next text. [high]
- **`0xFFF11A7B`** `dstar_ticker_request` (`sub_FFF11A7B`) — Posts a text of type 2 to 5 if the matching display setting is on, copies its data and restarts the ticker if the type is not less important than the visible one. A new call or transmission cancels a waiting "repeater set". [high]
- **`0xFFF11B43`** `ticker_load_call` (`sub_FFF11B43`) — Copies caller and suffix from 0xE9F4 as `CALL/SUFX`, stores the error kind from the flag byte in 0x2C62 and starts the name search. A blank call sign withdraws the request. [high]
- **`0xFFF11BCD`** `ticker_load_repeater` (`sub_FFF11BCD`) — Copies the repeater call sign 0xEA08 for the `SET:` text and starts its name search. [high]
- **`0xFFF11C20`** `ticker_load_message` (`sub_FFF11C20`) — Copies the 20-character message 0xEA56, replaces characters that the font does not have with `_` (`sub_FFF28862`) and stores the trimmed length. [high]
- **`0xFFF11C5D`** `ticker_load_tx_call` (`sub_FFF11C5D`) — Prepares the text shown during transmission: own call sign with suffix if 0xC32F is not 1, otherwise the called station (from the call record, or 0xDB9E during automatic reply). For the called station it uses the name already known to the DR screen or starts a search. [high]
- **`0xFFF11D35`** `dstar_ticker_level` (`sub_FFF11D35`) — Returns the visible level 0x2C38; dial and key code test it to use the first action for removing the ticker. [high]
- **`0xFFF11D3E`** `dstar_ticker_task` (`sub_FFF11D3E`) — Main loop task: cancels the ticker on screens that do not allow it (`sub_FFF3BEEE`), releases the delayed "repeater set" after 1 s, ends "hold" after the reception, runs standing time and scrolling, chooses the next text when the current one is finished, and polls the three name searches. [high]
- **`0xFFF11F21`** `dstar_ticker_next` (`sub_FFF11F21`) — Takes the most important waiting request (transmit, call, repeater, message, held call), calls its show function, closes a timed message window and starts or stops the scrolling. Doubles the standing time at slow scroll speed. [high]
- **`0xFFF11FC6`** `ticker_show_tx_call` (`sub_FFF11FC6`) — Level 2, label `UR:` or `MY:` depending on 0x2CBF bit 7, standing time 2 s. [high]
- **`0xFFF11FE7`** `ticker_show_call` (`sub_FFF11FE7`) — Level 5 (or 1 for the held call): label `RX:` for 2 s, or `UR?:`/`RPT?:` for 1 s when the call was for this radio and carried an error flag. With setting "hold" it re-arms the hold request. [high]
- **`0xFFF1204E`** `ticker_show_repeater` (`sub_FFF1204E`) — Level 4, label `SET:`, standing time 2 s. [high]
- **`0xFFF12066`** `ticker_show_message` (`sub_FFF12066`) — Level 3, label `MSG:`; stands 1 s if it follows a call or another message, otherwise 2 s. [high]
- **`0xFFF1208F`** `ticker_poll_call_name` (`sub_FFF1208F`) — When the search for the received call has a result, reads the name from the call sign memory or the repeater list, stores it in brackets at 0x2C4D and restarts the scrolling if the call is on screen. [high]
- **`0xFFF12145`** `ticker_call_ptr` (`sub_FFF12145`) — Writes the address of the received call sign (0x2C3F) to `*param_1` and the error kind (`0x2C62 >> 6`) to `*param_2` for the search task. [high]
- **`0xFFF12159`** `ticker_poll_repeater_name` (`sub_FFF12159`) — Same for the `SET:` text at 0x2C71; accepts only results from the repeater list. [high]
- **`0xFFF121E0`** `ticker_poll_tx_name` (`sub_FFF121E0`) — Same for the transmit call sign: name to 0x2CAA, restart of the scrolling at level 2. [high]
- **`0xFFF12284`** `ticker_tx_ptr` (`sub_FFF12284`) — Writes the address of the transmit call sign (0x2C9C) to `*param_1` for the search task. [high]
- **`0xFFF1228B`** `ticker_repeater_ptr` (`sub_FFF1228B`) — Writes the address of the repeater call sign (0x2C63) to `*param_1` for the search task. [high]
- **`0xFFF12292`** `ticker_text_length` (`sub_FFF12292`) — Returns the total length of the visible text (call plus name, or message) plus one, selected by the label type. [high]
- **`0xFFF122CA`** `scroll_init` (`sub_FFF122CA`) — Resets the scroll variables 0x8D74-0x8D7C at power-on. [high]
- **`0xFFF122E3`** `scroll_start` (`sub_FFF122E3`) — Starts scrolling from position 0: gets the length for ticker or position window and the speed from 0xC330 (100 or 50 ticks per character). [high]
- **`0xFFF12323`** `scroll_request_restart` (`sub_FFF12323`) — Sets 0x8D74 bit 7; the next read of the position restarts with the new text length. Used when a name arrives late. [high]
- **`0xFFF1232C`** `scroll_step` (`sub_FFF1232C`) — Advances the position by one when the timer 0xDA55 has passed the character time, and sets "finished" one period after the last character. [high]
- **`0xFFF1236F`** `scroll_finished` (`sub_FFF1236F`) — Returns the "finished" bit of 0x8D74. [high]
- **`0xFFF1237D`** `scroll_hold_at_start` (`sub_FFF1237D`) — Keeps position 0 and a fresh timer during the standing time. [high]
- **`0xFFF123A0`** `scroll_stop` (`sub_FFF123A0`) — Marks the scrolling as finished and parks the position at 0xFF; `scroll_position` then returns 0 for a held call. [high]
- **`0xFFF123AC`** `scroll_stop_thunk` (`sub_FFF123AC`) — Branch to `scroll_stop`; the entry used by the ticker and the position window. [high]
- **`0xFFF123AE`** `scroll_position` (`sub_FFF123AE`) — Returns the position to draw. Executes a waiting restart first, and returns 0 for a finished text that must stay visible (held call or position window). [high]
- **`0xFFF12401`** `ticker_scroll_save` (`sub_FFF12401`) — Saves the four scroll bytes to 0x8D79 and marks them valid. No caller. [high]
- **`0xFFF12419`** `ticker_scroll_restore` (`sub_FFF12419`) — Restores the saved scroll state, or stops scrolling if nothing was saved. No caller. [high]
- **`0xFFF12443`** `ticker_scroll_drop_saved` (`sub_FFF12443`) — Marks the saved scroll state as invalid. No caller. [high]
