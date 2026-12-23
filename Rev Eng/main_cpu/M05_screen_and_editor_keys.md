# Key handlers: function-key pages, scan, keyer, RTTY, menus, windows and the text editor

These handlers sit behind the five function keys at the bottom of the touch screen, the QUICK menu, the message windows and the on-screen keyboard. Most of them open or close a page; the others start or stop something on the page that is showing (scan, voice TX, DTMF, keyer memory, RTTY decode, SWR plot) or restore a default after a long press.

The last third is the front end of the **text and number editor** used for names, call signs, messages, file names, positions and frequencies in the menus. The editing itself is done in 0xFFF14587-0xFFF17286; the handlers here only translate touches into calls.

The key -> action -> handler mechanism, the press/hold helper `sub_FFF1EC50` and the beep codes are described in `M05_voice_history_dr_keys.md`.

## How it works

### Two-part pattern

A page-opening function key consists of a pair: `..._key` arms `..._open` with a 0.15 s highlight, and `..._open` calls the screen manager `sub_FFF3C0ED(screen)`. The current screen number is 0xC0D9.

| Panel (screen) | F-key captions -> action |
|---|---|
| M-1 (0) | SCAN 5D, SPLIT 2E, A/B 2D, V/M 2F, MW 40 |
| M-2 (1) | DUP 5A, AGC 56, then by mode: VOICE 8D, COMP 57, TBW 58 (SSB); 1/4 59 (CW, RTTY); KEYER 60 (CW); DEC 75, RTTY 76; TONE 5B (FM); DSQL A7, CS A8, CD A9 (DV) |
| M-3 (2) | MEMO 5E, SCOPE 5C, SWR 62, DTMF 96, VOX B or BK-IN C |
| D-1, D-2 (22, 23) | SCAN 5D, SKIP AD, VOICE 8D, CS A8, CD A9 / MW 40, DSQL A7, DTMF 96, VOX B |
| Filter (4) | BW 88, DEF A4, SHARP/SOFT 8A |
| SCAN (9) | PROG 66 or MEMO 67, F 68, FINE 69 / SEL 6A, SPAN 6B, SET 6D |
| AGC (A) | FAST, MID, SLOW 9F, DEF A0 |
| TONE (B) | TONE A1, SCAN 87, DEF A2, POL A3 |
| VOICE (D) | SEND 8E, REC 8F, SET 90 |
| VOICE TX (E, F) | T1-T4 91, LEVEL 93 / DEF 94 |
| KEYER (10) | SEND 6E, EDIT 6F, 001 70, SET 71 |
| KEYER SEND (11) | M1-M4 72, -1 74 |
| RTTY DECODE (12) | page 1: <1> 7B, HOLD 78, CLR 79, RTM 7D, WIDE 7C; page 2: <2> 7B, EDIT 7E, LOG 7F, ADJ 7A, SET 77 |
| RTTY threshold (13) | DEF 80 |
| MEMO (16) | LIST 5F, SEL 86, MW 40, M-CL 41, V/M 2F |
| SCOPE (17), SWR (18) | SCOPE keys belong to another part; SWR start 8B, SET 8C |
| DTMF (19) | SEND 97, EDIT 98, SET 99 |

While a voice, keyer or DTMF memory is being sent, override lists replace the send keys and the return key by the stop handlers (actions 95, F6, 9A), so the same key starts and stops.

### Scan

Scan state is 0xC101 (b7 running, b4-3 type). `sub_FFF39D9D(type)` starts a scan if none runs, stops it if the same type runs, and otherwise stops with an error beep. In normal mode the M-1 key SCAN opens the SCAN page and the PROG/MEMO keys start a program or memory scan (short) or open the list of scan types (hold). In DR mode it starts the DR scan directly; in weather-channel mode it starts the WX scan (short) or opens SCAN SET (hold).

### Text and number editor

State block at 0x540-0x652:

| Address | Meaning |
|---|---|
| 0x540 | field type: 7 = RPT call sign with separate 8th character, 0x0F = YOUR call sign with CQ key, 0x12 = MY call sign split 8 + 4 (types inferred from the handling) |
| 0x542 | 0 text, 1 number |
| 0x544 / 0x54C | callback that checks and stores the text / the number |
| 0x554, 0x59A | text being edited (70 bytes), original copy used to detect changes |
| 0x5E0, 0x5E4, 0x5E5 | field pointer, length, cursor |
| 0x5E6, 0x5F3, 0x5F6 | last key and multi-tap / kana composition state |
| 0x5E7 | keyboard variant 0-6 (which character sets are offered) |
| 0x5E8 | sub-window: 0 none, 2 kana conversion list, 3, 4 JIS row-cell code entry, 5 another candidate list |
| 0x5EC | candidate page and number of pages |
| 0x5F1, 0x5F7, 0x5F8 | character set in use, touched, previous |
| 0x5F9 | character-set list: 0 closed, 1 open, 2 item touched |
| 0x5FA-0x5FD, 0x5FE, 0x5FF | four row-cell digits, digit cursor, error flag |
| 0x60C, 0x62A, 0x648-0x651 | number editor: two number fields, pointer to the active one, cursor 0x64D, "changed" 0x64E, field index 0x650, number format 0x651 (0 none, 1 two-part frequency range, 4 when 0x540 = 0x22 and 8 signed, 6 N/S, 7 E/W) |

```mermaid
flowchart TD
 K["keys 100"] -->|text| C["sub_FFF158E9: multi-tap / insert"]
 K -->|number| N["sub_FFF16B2A digit, FFF16F90, FFF17286 clear"]
 M["mode key 105"] -->|"ordinary page"| L["character-set list, 5F9 = 1"] --> T["item 10C"]
 M -->|"kana being composed"| J["conversion list, 5E8 = 2, item 108"]
 M -->|"variant 4 or 5"| R["row-cell code entry, 5E8 = 4, digits 10E, ENT 113"]
 E["ENT 106"] --> S["callback 0x544 / FFF16962"] --> X["close page"]
 Q["return 107, FF"] -->|changed| A["Cancel edit?"] --> X
 Q -->|unchanged| X
```

The Japanese parts (kana, conversion list, 4-digit row-cell code) are only reachable when the keyboard variant offers them.

### Quick menu and message windows

The quick menu is a table-driven list (0xFFF7FE00, 0x30 bytes per menu); 0x7AC is the open menu, 0x7AE the top row. A message window has up to three buttons; the body at 0xFFF23AB4 asks `sub_FFF1111F(button)` what the button does and arms `sub_FFF1117C` (close), `sub_FFF1118A` (close and show the follow-up message 0x420) or `sub_FFF111CA` (close and run callback 0x428).

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| 0xC2D4 / 0xC2D5 | setting: VOICE / KEYER key opens the send page directly (1) or the menu page first (0) | `voice_page_key`, `keyer_page_open` |
| 0x11C46-0x11C49 | voice TX memory, repeat flag, active flag | `sub_FFF68862`, `sub_FFF688F6` |
| 0xC110 | voice TX level, default 0x80 | `voice_tx_level_default` |
| 0x8D98 b7 | DTMF memory being sent | `sub_FFF140A9` |
| 0xA85B, 0xA85E, 0xA859, 0xC3FA | keyer memory 1-4, state flags (b7 active, b5 repeat), memory that holds the counter, contest number | `keyer_send_*` |
| 0xC0FE b7, 0xC0DD b7, 0xC10F b6 | RTTY panel key page, WIDE display, RTTY memory page | toggles below |
| 0x8CE1, 0x8CE0 b6, 0x8CDA b6 | RTTY memory being sent, abort request, decode display held | `rtty_*` |
| 0xC10E | RTTY decode threshold, default 8 | `rtty_threshold_default` |
| 0xD5FF, 0xC17E[group*3], 0xFFF97425 | AGC index, AGC time constants, defaults (SSB 3 8 13; CW, RTTY 1 4 6; AM 8 10 12) | `agc_*` |
| 0xD60F | tone being edited: 0 repeater tone, 1 TSQL, 2 DTCS | `tone_*` |
| 0xD5A9 b6, b3 | BW / twin-PBT adjust mode, end requested | `bw_adjust_*` |
| 0xC142[set*3+filter], 0xFFF9AFB7 | filter bandwidth index, defaults | `bw_default` |
| 0xAF79, 0xAF7A, 0xAF7B | multi-page detail view open, page, last page | `detail_view_*` |

## Interfaces

- In: action table 0xFFF7F208, the main loop (`bw_adjust_auto_exit`), dial and knob code (`detail_view_page_step` from 0xFFF0FDA2).
- Out: screen manager 0xFFF3BF6F, 0xFFF3C0ED; scan engine 0xFFF39B07-0xFFF39EE5; voice TX 0xFFF68862; RTTY 0xFFF0E7D4; keyer 0xFFF17B3D-0xFFF17D3C (`M04_keyer_levels_and_audio_control.md`); SWR plot 0xFFF3E4DD; quick menu 0xFFF36F2F-0xFFF37566; message windows 0xFFF11039-0xFFF111E5 (`M03_dial_and_message_windows.md`); editor engine 0xFFF14587-0xFFF17286.

## Open questions

- Resolved: in `M03_text_entry.md`, editor state `0x5E8 = 3` is the **full symbol list** (41 half-width + 378 full-width symbols) and `0x5E8 = 5` is **JIS row-cell (kuten) 4-digit code entry**.
- Resolved (corrected): in `M16_sd_card_pages.md`, `card_status` (`0xFFF6B387`) returns 0 none/unmounted, 1 mounting, 2 usable, 3 wrong format, 4 write-protected; `card_status_blocks` (`0xFFF6B3C0(0x0E)`) checks bits 3/2/1/0 and `show_card_reason` (`0xFFF6B3F3`) displays notices `0x10` (no/unmounted card), `0x11` (mounting), `0x12` (wrong format), or `0x3E` (write-protected) — not busy/full.
- Action 89 (`bw_adjust_refuse_key`) has no direct key; it was only seen as a replacement code while bandwidth adjust is active.

## Functions

- **`0xFFF22BDD`** `scope_page_key` (`sub_FFF22BDD`) — Action 5C, SCOPE key on M-3: arms `scope_page_open`. [high]
- **`0xFFF22BF0`** `scope_page_open` (`sub_FFF22BF0`) — Opens screen 0x17 (SCOPE) with 0xD921 set to 1 during the call, which tells the page-open code that the scope is entered from the key. [med]
- **`0xFFF22C0B`** `keyer_page_key` (`sub_FFF22C0B`) — Action 60, KEYER key on M-2 in CW: arms `keyer_page_open`. [high]
- **`0xFFF22C1E`** `keyer_page_open` (`sub_FFF22C1E`) — Opens the KEYER menu page 0x10, or directly KEYER SEND 0x11 when setting 0xC2D5 is non-zero. [high]
- **`0xFFF22C37`** `keyer_send_page_key` (`sub_FFF22C37`) — Action 6E, SEND on the KEYER page: arms the opener of screen 0x11. [high]
- **`0xFFF22C4A`** `keyer_send_page_open` (`sub_FFF22C4A`) — Opens screen 0x11, KEYER SEND. [high]
- **`0xFFF22C54`** `keyer_edit_page_key` (`sub_FFF22C54`) — Action 6F, EDIT on the KEYER page: arms the opener of the keyer memory list. [high]
- **`0xFFF22C67`** `keyer_edit_page_open` (`sub_FFF22C67`) — Opens screen 0x2A, KEYER MEMORY list. [high]
- **`0xFFF22C71`** `keyer_001_page_key` (`sub_FFF22C71`) — Action 70, "001" on the KEYER page: arms the opener of the contest number settings. [high]
- **`0xFFF22C84`** `keyer_001_page_open` (`sub_FFF22C84`) — Opens screen 0x2C, KEYER 001 (contest number style, trigger memory, present number). [high]
- **`0xFFF22C8E`** `keyer_set_page_key` (`sub_FFF22C8E`) — Action 71, SET on the KEYER page: arms the opener of KEYER SET. [high]
- **`0xFFF22CA1`** `keyer_set_page_open` (`sub_FFF22CA1`) — Opens screen 0x2D, KEYER SET. [high]
- **`0xFFF22CAB`** `voice_page_key` (`sub_FFF22CAB`) — Action 8D, VOICE key: opens the VOICE menu page, or with setting 0xC2D4 = 1 the VOICE TX page, or, if the voice function is blocked (`sub_FFF6B3C0(0x0E)`), the reason notice with an error beep. [high]
- **`0xFFF22CEA`** `voice_tx_page_open_direct` (`sub_FFF22CEA`) — Opens screen 0xE (VOICE TX) straight from the VOICE key. [high]
- **`0xFFF22CF3`** `voice_menu_page_open` (`sub_FFF22CF3`) — Opens screen 0xD, the VOICE menu page (SEND, REC, SET). [high]
- **`0xFFF22CFC`** `voice_page_show_block_reason` (`sub_FFF22CFC`) — Calls `sub_FFF6B3F3` to show why voice TX is unavailable (from the VOICE key). [high]
- **`0xFFF22D03`** `voice_send_page_key` (`sub_FFF22D03`) — Action 8E, SEND on the VOICE page: opens VOICE TX or shows the block reason. [high]
- **`0xFFF22D2E`** `voice_send_page_open` (`sub_FFF22D2E`) — Opens screen 0xE from the SEND key. [high]
- **`0xFFF22D37`** `voice_send_show_block_reason` (`sub_FFF22D37`) — Shows the block reason notice for the SEND key (`sub_FFF6B3F3`). [high]
- **`0xFFF22D3E`** `voice_rec_page_key` (`sub_FFF22D3E`) — Action 8F, REC on the VOICE page: opens the voice-TX recording list or shows the block reason. [high]
- **`0xFFF22D69`** `voice_rec_page_open` (`sub_FFF22D69`) — Opens screen 0x37, VOICE TX RECORD (list of T1-T4). [high]
- **`0xFFF22D73`** `voice_rec_show_block_reason` (`sub_FFF22D73`) — Shows the block reason notice for the REC key (`sub_FFF6B3F3`). [high]
- **`0xFFF22D7A`** `voice_set_page_key` (`sub_FFF22D7A`) — Action 90, SET on the VOICE page: arms the opener of VOICE TX SET. [high]
- **`0xFFF22D8D`** `voice_set_page_open` (`sub_FFF22D8D`) — Opens screen 0x28, VOICE TX SET. [high]
- **`0xFFF22E6C`** `voice_tx_memory_key` (`sub_FFF22E6C`) — Action 91, keys T1-T4 (touch: hold time 0.8 s; other source: 0.5 s); enters the body at 0xFFF22D97. The body refuses in CW, RTTY and WFM, in DATA mode, when the microphone is not a modulation source (`sub_FFF1860C`), on menu screens, when the memory is empty (`sub_FFF68C74`), when transmit is not possible on the frequency, or when voice TX is blocked (then it also shows the reason); otherwise short = send once, hold = repeat. [high]
- **`0xFFF22E7F`** `voice_tx_t1_mic_key` (`sub_FFF22E7F`) — Action 17, VOICE TX function of an HM-151 F key: same body, always memory T1, hold time 0.5 s. [high]
- **`0xFFF22E84`** `voice_tx_send_once` (`sub_FFF22E84`) — Starts memory number 0xAAFB with `sub_FFF68862` (single transmission). [high]
- **`0xFFF22E93`** `voice_tx_send_t1_once` (`sub_FFF22E93`) — Starts memory T1 once: `sub_FFF68862(0)`. [high]
- **`0xFFF22E9C`** `voice_tx_send_repeat` (`sub_FFF22E9C`) — Starts memory 0xAAFB in repeat mode through the entry 0xFFF68875; converts the "accepted" result to beep 4. [high]
- **`0xFFF22EAE`** `voice_tx_send_t1_repeat` (`sub_FFF22EAE`) — Starts memory T1 in repeat mode (0xFFF68875 with 0); beep 4 when accepted. [high]
- **`0xFFF22EBA`** `voice_tx_level_page_key` (`sub_FFF22EBA`) — Action 93, LEVEL on the VOICE TX page: arms the opener of screen 0xF. [high]
- **`0xFFF22ECD`** `voice_tx_level_page_open` (`sub_FFF22ECD`) — Opens screen 0xF, VOICE TX with the TX LEVEL box. [high]
- **`0xFFF22ED6`** `voice_tx_level_default_key` (`sub_FFF22ED6`) — Action 94, DEF on the TX LEVEL page: 0.8 s hold restores the default. [high]
- **`0xFFF22EED`** `voice_tx_level_default` (`sub_FFF22EED`) — Sets the voice TX level 0xC110 to 0x80 (50 %), saves and redraws; beep 3. [high]
- **`0xFFF22F08`** `voice_tx_stop_key` (`sub_FFF22F08`) — Action 95: stops voice TX (`sub_FFF688F6`) and returns beep 4; replaces T1-T4, the mic F key, DTMF SEND and the return key while a voice memory is being sent. [high]
- **`0xFFF22F2B`** `dtmf_page_key` (`sub_FFF22F2B`) — Action 96, DTMF key: arms the opener of screen 0x19. [high]
- **`0xFFF22F3E`** `dtmf_page_open` (`sub_FFF22F3E`) — Opens screen 0x19, the DTMF page with SEND, EDIT and SET. [high]
- **`0xFFF22F48`** `dtmf_send_key` (`sub_FFF22F48`) — Action 97, SEND on the DTMF page: arms the code at 0xFFF22F5B, which opens popup menu 0x0B (`sub_FFF372A8(0x0B, 0xFFFF)`), taken to be the DTMF memory selection. [med]
- **`0xFFF22F69`** `dtmf_edit_page_key` (`sub_FFF22F69`) — Action 98, EDIT on the DTMF page: arms the opener of the DTMF memory list. [high]
- **`0xFFF22F7C`** `dtmf_edit_page_open` (`sub_FFF22F7C`) — Opens screen 0x67, DTMF MEMORY. [high]
- **`0xFFF22F86`** `dtmf_set_page_key` (`sub_FFF22F86`) — Action 99, SET on the DTMF page: arms the opener of DTMF SET. [high]
- **`0xFFF22F99`** `dtmf_set_page_open` (`sub_FFF22F99`) — Opens screen 0x68, DTMF SET (speed). [high]
- **`0xFFF22FA3`** `dtmf_stop_key` (`sub_FFF22FA3`) — Action 9A: stops a running DTMF memory (`sub_FFF140A9`) and returns beep 4; replaces the DTMF, voice and return keys while DTMF is being sent. [high]
- **`0xFFF22FC6`** `rtty_decode_page_key` (`sub_FFF22FC6`) — Action 75, DEC key on M-2 in RTTY: arms `rtty_decode_page_open`. [high]
- **`0xFFF22FD9`** `rtty_decode_page_open` (`sub_FFF22FD9`) — Selects key page 1 (clears 0xC0FE b7) and opens screen 0x12, RTTY DECODE. [high]
- **`0xFFF22FEC`** `rtty_threshold_page_key` (`sub_FFF22FEC`) — Action 7A, ADJ on the RTTY decode page: arms the opener of screen 0x13. [high]
- **`0xFFF22FFF`** `rtty_threshold_page_open` (`sub_FFF22FFF`) — Opens screen 0x13, decode page with threshold adjustment. [high]
- **`0xFFF23009`** `rtty_set_page_key` (`sub_FFF23009`) — Action 76, RTTY key on M-2: arms the opener of RTTY SET. [high]
- **`0xFFF2301C`** `rtty_set_page_open` (`sub_FFF2301C`) — Opens screen 0x30, RTTY SET. [high]
- **`0xFFF23026`** `rtty_decode_set_page_key` (`sub_FFF23026`) — Action 77, SET on the RTTY decode page: arms the opener of RTTY DECODE SET; refused while an RTTY memory is being sent (0x8CE1). [high]
- **`0xFFF2305E`** `rtty_decode_set_page_open` (`sub_FFF2305E`) — Opens screen 0x31, RTTY DECODE SET. [high]
- **`0xFFF23068`** `rtty_key_page_key` (`sub_FFF23068`) — Action 7B, "<1>" / "<2>" on the RTTY decode page: arms the page toggle. [high]
- **`0xFFF2307B`** `rtty_key_page_toggle` (`sub_FFF2307B`) — Toggles 0xC0FE b7, the function-key page of the RTTY decode screen, and redraws. [high]
- **`0xFFF23090`** `rtty_memory_page_key` (`sub_FFF23090`) — Action 7D, RTM on the RTTY decode page: opens the RTTY memory page, or, while a memory is being sent, requests an abort (0x8CE0 b6) with an error-type beep. [high]
- **`0xFFF230D0`** `rtty_memory_page_open` (`sub_FFF230D0`) — Selects memories RT1-RT4 (clears 0xC10F b6) and opens screen 0x14, RTTY MEMORY. [high]
- **`0xFFF230E3`** `rtty_wide_key` (`sub_FFF230E3`) — Action 7C, WIDE on the RTTY decode page: toggles 0xC0DD b7 (larger text area) and redraws. [high]
- **`0xFFF23107`** `rtty_edit_page_key` (`sub_FFF23107`) — Action 7E, EDIT on the RTTY decode page: arms the opener of the RTTY memory list; refused while sending. [high]
- **`0xFFF2313F`** `rtty_edit_page_open` (`sub_FFF2313F`) — Opens screen 0x2E, RTTY MEMORY edit list. [high]
- **`0xFFF23149`** `rtty_log_page_open` (`sub_FFF23149`) — Opens screen 0x6A, RTTY DECODE LOG. [high]
- **`0xFFF23153`** `rtty_log_page_key` (`sub_FFF23153`) — Action 7F, LOG on the RTTY decode page: arms `rtty_log_page_open`, or swallows the touch with an error beep while sending. [high]
- **`0xFFF23188`** `rtty_hold_key` (`sub_FFF23188`) — Action 78, HOLD: toggles 0x8CDA b6 (decoded text frozen) and resets the scroll-back position 0x8CDE; refused while sending. [high]
- **`0xFFF231CF`** `rtty_clear_key` (`sub_FFF231CF`) — Action 79, CLR: 0.8 s hold clears the decoded text; refused while sending. [high]
- **`0xFFF23204`** `rtty_clear_text` (`sub_FFF23204`) — Fills the decode text buffer with spaces and resets its state (`sub_FFF0E7D4`), redraws; beep 3. [high]
- **`0xFFF23213`** `memo_page_key` (`sub_FFF23213`) — Action 5E, MEMO key on M-3: arms the opener of the MEMO panel. [high]
- **`0xFFF23226`** `memo_page_open` (`sub_FFF23226`) — Opens screen 0x16, the memory channel panel. [high]
- **`0xFFF23230`** `memory_list_key` (`sub_FFF23230`) — Action 5F, LIST on the MEMO panel: arms the opener of MEMORY LIST; refused in call-channel mode. [high]
- **`0xFFF23260`** `memory_list_open` (`sub_FFF23260`) — Opens screen 0x29, MEMORY LIST, and requests a hardware refresh, which includes the LEDs (0xD5AB b5). [high]
- **`0xFFF23272`** `scan_page_key` (`sub_FFF23272`) — Action 5D, SCAN key: opens the SCAN page; in DR mode short = start/stop the DR scan (no-op while transmitting or when 0xDA92 b7 or 0x8912 b7 is set), in weather mode short = WX scan; in both a 0.8 s hold = SCAN SET. [high]
- **`0xFFF232E0`** `scan_page_open` (`sub_FFF232E0`) — Opens screen 9, the SCAN page with PROG or MEMO, F and SET keys. [high]
- **`0xFFF232E9`** `dr_scan_toggle` (`sub_FFF232E9`) — Starts or stops the DR scan through `sub_FFF39D98` (`sub_FFF39D9D` with type 3) and converts return 1 to 0 because the key already beeped (same pattern as `wx_scan_toggle`). [high]
- **`0xFFF232F3`** `wx_scan_set_open` (`sub_FFF232F3`) — Hold function of the SCAN key in weather and DR mode: opens screen 0x27 (SCAN SET), beep 4. [high]
- **`0xFFF232FD`** `wx_scan_toggle` (`sub_FFF232FD`) — Starts or stops the weather-channel scan through 0xFFF39D9B (type 7); returns 0 when it started because the key already beeped. [high]
- **`0xFFF23307`** `program_scan_key` (`sub_FFF23307`) — Action 66, PROG: body at 0xFFF39B2E. Short starts the program scan (0xFFF39BC9 touch / 0xFFF39BE4 key), hold opens the list of program scan ranges (0xFFF39BFF); refused while transmitting or during the SWR plot; if a scan runs it is stopped. [high]
- **`0xFFF2331B`** `memory_scan_key` (`sub_FFF2331B`) — Action 67, MEMO on the SCAN page: body at 0xFFF39C18, the memory-scan counterpart of `program_scan_key` (0xFFF39CB3, 0xFFF39CD5, hold 0xFFF39CF7). [high]
- **`0xFFF2332F`** `mic_scan_key` (`sub_FFF2332F`) — Action 15, SCAN function of an HM-151 F key: weather scan, DR scan (refused with 2 while transmitting or when 0xDA92 b7 or 0x8912 b7 is set), memory scan in non-call memory mode, or program scan in VFO/call mode. [high]
- **`0xFFF2338B`** `scan_menu_mic_select` (`sub_FFF2338B`) — Action 16, the SCAN mic key while a scan-type menu is open: starts the highlighted program scan (`sub_FFF391E0`, when 0xD408 b6 = 0) or memory scan (`sub_FFF3920F`), closes the menu (`sub_FFF373DE`) and returns their beep code. [high]
- **`0xFFF233AA`** `scan_set_key` (`sub_FFF233AA`) — Action 6D, SET on the SCAN page: arms the opener of SCAN SET. [high]
- **`0xFFF233BD`** `scan_set_open` (`sub_FFF233BD`) — Opens screen 0x27, SCAN SET, from the SCAN page. [high]
- **`0xFFF233C7`** `swr_page_key` (`sub_FFF233C7`) — Action 62, SWR key on M-3: arms the opener of the SWR plot page. [high]
- **`0xFFF233DA`** `swr_page_open` (`sub_FFF233DA`) — Opens screen 0x18, the SWR plot page with start and SET keys. [high]
- **`0xFFF233E4`** `return_or_close_popup_key` (`sub_FFF233E4`) — Action EC, return key: closes the multi-function popup (state 0x2C38, `sub_FFF11A3B`) if one is open, otherwise the page; returns beep 4. Also substituted for most keys while the mode, band or step grid or the DSQL page is open. [high]
- **`0xFFF233F7`** `return_touch_key` (`sub_FFF233F7`) — Action ED, on-screen return arrow: arms the page close, beep 4. [high]
- **`0xFFF2340A`** `return_touch_do` (`sub_FFF2340A`) — Closes the current page with `sub_FFF3BF6F`. [high]
- **`0xFFF23411`** `memory_select_mark_key` (`sub_FFF23411`) — Action 86, SEL on the MEMO panel: short toggles the SELECT mark of the channel, 0.8 s hold offers to clear all marks; error for blank channels, 100 and up, or call mode. [high]
- **`0xFFF23449`** `memory_select_mark_toggle` (`sub_FFF23449`) — Toggles the SELECT mark of the current memory with `sub_FFF2AAC9(context, 2, 0)`. [high]
- **`0xFFF23457`** `memory_select_clear_ask` (`sub_FFF23457`) — Stops a running select-type scan (type 2) and, on screens 0x16 and 9, shows message 0x4B "SELECT All Clear?" with YES callback `sub_FFF2B05E` (returns beep 4, else 0). [high]
- **`0xFFF23499`** `keyer_send_memory_key` (`sub_FFF23499`) — Action 72, M1-M4 on KEYER SEND: sets 0xA85B = item + 1, tests with `sub_FFF17B95(1)`, then short = send once, hold (0.8 s / 0.5 s) = repeat (entry 0xFFF234FA). [high]
- **`0xFFF234F5`** `keyer_send_memory_once` (`sub_FFF234F5`) — Clears the repeat flag 0xA85E b5 and starts the keyer memory with `sub_FFF17B95(0)`. The second entry at 0xFFF234FA sets the flag instead and returns beep 4: repeat sending. [high]
- **`0xFFF2351D`** `keyer_count_down_key` (`sub_FFF2351D`) — Action 74, "-1" on KEYER SEND: decrements the contest number 0xC3FA (not below 1) and refreshes the number text; error beep if no memory uses the counter (0xA859 = 0). [high]
- **`0xFFF23553`** `keyer_stop_key` (`sub_FFF23553`) — Action F6: stops the keyer memory (`sub_FFF17D3C`) and returns beep 4; replaces M1-M4, -1 and return while a memory is being sent. [high]
- **`0xFFF23576`** `rtty_threshold_default_key` (`sub_FFF23576`) — Action 80, DEF on the RTTY threshold page: 0.8 s hold restores the default. [high]
- **`0xFFF2358D`** `rtty_threshold_default` (`sub_FFF2358D`) — Sets the RTTY decode threshold 0xC10E to 8 and restarts the level popup timer; beep 3. [high]
- **`0xFFF235A6`** `agc_select_key` (`sub_FFF235A6`) — Action 9F, FAST / MID / SLOW on the AGC page: item - 1 becomes the AGC index through `sub_FFF1F0E6`; error in FM, DV and WFM. The already selected value changes nothing but still gives the normal beep. [high]
- **`0xFFF235F7`** `agc_default_key` (`sub_FFF235F7`) — Action A0, DEF on the AGC page: 0.8 s hold restores the time constant; refused in FM, DV and WFM. [high]
- **`0xFFF23636`** `agc_time_default` (`sub_FFF23636`) — Copies the factory time constant of the current mode group and AGC index from 0xFFF97425 to 0xC17E; beep 3. [high]
- **`0xFFF23673`** `tone_edit_type_key` (`sub_FFF23673`) — Action A1, TONE on the TONE page: arms the switch of the edited value. [high]
- **`0xFFF23686`** `tone_edit_type_next` (`sub_FFF23686`) — Cycles 0xD60F: repeater tone, TSQL tone, DTCS code. [high]
- **`0xFFF236AF`** `dtcs_polarity_key` (`sub_FFF236AF`) — Action A3, POL on the TONE page: steps the 2-bit DTCS polarity through 0-3 (high bit 0xD5C7 b7, low bit 0xD5C6 b0) and stores the record. [high]
- **`0xFFF23709`** `tone_default_key` (`sub_FFF23709`) — Action A2, DEF on the TONE page: 0.8 s hold restores the edited tone. [high]
- **`0xFFF23720`** `tone_default` (`sub_FFF23720`) — Sets the edited value to its default in the work record: tone index 8 (88.5 Hz, from `sub_FFF29C00`), or DTCS code index 0 with normal polarity; stores, beep 3. [high]
- **`0xFFF23764`** `tone_field_ptr` (`sub_FFF23764`) — Returns the address of the edited tone byte in a VFO record: base + 7 (repeater tone), + 8 (TSQL) or + 9 (DTCS) according to 0xD60F. [high]
- **`0xFFF23770`** `bw_adjust_key` (`sub_FFF23770`) — Action 88, BW on the filter page: enters bandwidth adjust, or, if active, requests its end on release (0xD5A9 b3). [high]
- **`0xFFF23791`** `bw_default_key` (`sub_FFF23791`) — Action A4, DEF on the filter page: 0.8 s hold restores the bandwidth; only for modes with adjustable width (0x3462 = 1). [high]
- **`0xFFF237C0`** `bw_default` (`sub_FFF237C0`) — Writes the factory width of the current filter (0xFFF9AFB7) to 0xC142, zeroes its PBT shifts and recalculates the DSP filter; beep 3. [high]
- **`0xFFF2381A`** `filter_shape_key` (`sub_FFF2381A`) — Action 8A, SHARP/SOFT on the filter page: toggles the shape byte for band type (HF/50 or V/U), filter set and filter. Returns 0 without beep when the mode has no shape setting. [high]
- **`0xFFF23881`** `bw_adjust_refuse_key` (`sub_FFF23881`) — Action 89: leaves bandwidth adjust and gives the error beep. [high]
- **`0xFFF238A3`** `bw_adjust_auto_exit` (`sub_FFF238A3`) — Main-loop check: ends bandwidth adjust when the filter page is gone, the mode has no adjustable width, or the end was requested and the touch is released. [high]
- **`0xFFF238D4`** `bw_adjust_enter` (`sub_FFF238D4`) — Sets 0xD5A9 b6, starts the blink timer, clears the PBT shifts of the filter and redraws. [high]
- **`0xFFF238F8`** `bw_adjust_leave` (`sub_FFF238F8`) — Clears the adjust and end-request bits (0xD5A9 b6, b3) and redraws. [high]
- **`0xFFF23913`** `swr_plot_key` (`sub_FFF23913`) — Action 8B on the SWR page: stops a running SWR measurement (`sub_FFF3E53F`, beep 4) or starts one around the transmit frequency (`sub_FFF3E4DD`, beep 1). Refused (beep 2) in WFM, in AM on 144/430 MHz and during DV transmit. [high]
- **`0xFFF2398F`** `swr_set_key` (`sub_FFF2398F`) — Action 8C, SET on the SWR page: arms the opener of the settings page. [high]
- **`0xFFF239A2`** `swr_set_open` (`sub_FFF239A2`) — Opens screen 0x69, SWR GRAPH SET (step, number of points). [high]
- **`0xFFF239AC`** `quick_key` (`sub_FFF239AC`) — Action 118, QUICK key: on the repeater detail pages 0x91-0x94 returns to the previous page; otherwise ends a priority-watch pause on the main screens and opens the quick menu for the page (jump to 0xFFF1F84C with 1,0). The hold functions of the menu rows enter the same chunk 0xFFF1F84C directly, not this function. [high]
- **`0xFFF239E6`** `quick_menu_up_key` (`sub_FFF239E6`) — Action 119: previous page of the quick menu (`sub_FFF3711F(0)`), error beep at the top. [high]
- **`0xFFF23A0C`** `quick_menu_down_key` (`sub_FFF23A0C`) — Action 11A: next page of the quick menu (`sub_FFF3711F(1)`), error beep at the bottom. [high]
- **`0xFFF23A32`** `quick_menu_row_key` (`sub_FFF23A32`) — Action 11B, touch on a quick-menu row. Executes the row's select function (`sub_FFF374C2`), whose result is the beep, and arms the deferred part after 0.15 s, or only on release if the row leads to another menu. Touches below the last row are ignored. [high]
- **`0xFFF23A85`** `quick_menu_row_do` (`sub_FFF23A85`) — Runs the deferred action stored at 0x83C by the row's select function (`sub_FFF37566`). [high]
- **`0xFFF23A8C`** `quick_menu_close_key` (`sub_FFF23A8C`) — Action 11C, any panel key while the quick menu is open: closes it at once, beep 4. [high]
- **`0xFFF23A93`** `quick_menu_close_touch` (`sub_FFF23A93`) — Action 11D, return arrow of the quick menu: arms the close with highlight, beep 4. [high]
- **`0xFFF23AA6`** `quick_menu_close_do` (`sub_FFF23AA6`) — Closes the quick menu with `sub_FFF373DE`, returns 0. [high]
- **`0xFFF23AAD`** `window_close_key` (`sub_FFF23AAD`) — Action 11E, MENU, QUICK or SET while a message window is open: answers it as NO (`sub_FFF111E5`), beep 4. [high]
- **`0xFFF23B01`** `window_button1_key` (`sub_FFF23B01`) — Action 11F, first button of a message window: calls body 0xFFF23AB4 with 0 and returns its beep code. The body asks `sub_FFF1111F(button, &action)` for the beep and action code, then arms the matching close function (2 close, 4 close and show next message, 5 close and run callback, 3 nothing, other = swallow). [high]
- **`0xFFF23B05`** `window_button2_key` (`sub_FFF23B05`) — Action 120, second button of a message window: calls body 0xFFF23AB4 with 1 and returns its beep code. [high]
- **`0xFFF23B09`** `window_button3_key` (`sub_FFF23B09`) — Action 121, third button of a message window: calls body 0xFFF23AB4 with 2 (where `sub_FFF1111F` also marks the window as closing via 0x415 b7) and returns its beep code. [high]
- **`0xFFF23B0D`** `window_return_key` (`sub_FFF23B0D`) — Action 122: calls `window_close_key` and returns beep 4. [high]
- **`0xFFF23B13`** `wx_channel_knob_up` (`sub_FFF23B13`) — Actions FC and FD, memory knob in weather mode (FD enters at 0xFFF23B16 with direction 0): next/previous weather channel (`sub_FFF436F6`); during a scan stops it (0xC3F1 = 0) or sets its direction in 0xC100 b4. [high]
- **`0xFFF23B50`** `wx_dr_key` (`sub_FFF23B50`) — Action FE, DR key in weather mode: leaves weather mode and, if DR mode is not on, turns it on; refused while transmitting or XFC. [high]
- **`0xFFF23B7A`** `edit_leave` (`sub_FFF23B7A`) — Leaves the editor: at once when the text is unchanged (`sub_FFF158B3`) or the field is a number, otherwise asks "Cancel edit?" (message 0x0B, YES callback `sub_FFF146A7`). [high]
- **`0xFFF23BB1`** `edit_return_key` (`sub_FFF23BB1`) — Action FF, panel return key (CLEAR/SET) in the editor: closes the innermost thing first: the character-set list, then a conversion or code sub-window (0x5E8 = 2-5), then the page through `edit_leave`. [high]
- **`0xFFF23C03`** `edit_char_key` (`sub_FFF23C03`) — Action 100, one of the 16 keys of the on-screen keyboard. Text: gives the key to the character input routine (`sub_FFF158E9`, or the variants for MY and RPT call signs) and restarts the cursor blink. Number: item 9 = `sub_FFF16F90` (point or unit step), 11 = `sub_FFF17286` (CE, restores the original), others = digit through `sub_FFF16B2A`. Returns 2 if refused, 0 (cancelling highlight via `sub_FFF1D881`) on code 4, else 1. [high]
- **`0xFFF23CAC`** `edit_text_area_key` (`sub_FFF23CAC`) — Action 101, touch in the text line: places the cursor and arms the quick menu for a hold. [high]
- **`0xFFF23CCC`** `edit_cursor_place` (`sub_FFF23CCC`) — Moves the cursor to the touched character (text: `sub_FFF15E38`, number: `sub_FFF16D86`). In a two-part number field a touch on the other half first checks the current half with `sub_FFF16B6C`; error beep if it is invalid. [high]
- **`0xFFF23D43`** `edit_text_open_quick_menu` (`sub_FFF23D43`) — Hold callback of the text line (action 101); stub into the shared opener 0xFFF1F84C(0,0). [high]
- **`0xFFF23D4A`** `edit_cursor_left_key` (`sub_FFF23D4A`) — Action 102: cursor left through 0xFFF23D59; beeps only on the first step of a hold. [high]
- **`0xFFF23D59`** `edit_cursor_left` (`sub_FFF23D59`) — Moves the cursor one character left: `sub_FFF15DD7` for text (skips over two-byte characters), `sub_FFF16F66` for numbers. [high]
- **`0xFFF23D77`** `edit_cursor_right_key` (`sub_FFF23D77`) — Action 103: cursor right through 0xFFF23D86, first step beeps. [high]
- **`0xFFF23D86`** `edit_cursor_right` (`sub_FFF23D86`) — Moves the cursor one character right: `sub_FFF15D58(1)` for text, `sub_FFF16EA9(0)` for numbers. [high]
- **`0xFFF23DA8`** `edit_delete_or_sign_key` (`sub_FFF23DA8`) — Action 104. Text: deletes a character. Number: in two-part format (0x651 = 1) accepts the first half and goes to the second (`sub_FFF16B6C`), in signed or N/S/E/W formats (0x651 >= 6 or field 0x540 = 0x22) toggles sign/hemisphere (`sub_FFF16AB2`), otherwise ignores the touch (0). Silent (0) on repeats. [high]
- **`0xFFF23E4F`** `edit_mode_key` (`sub_FFF23E4F`) — Action 105, the special key of the keyboard; its function depends on the field. YOUR call sign (0x0F): asks message 0x53 "Set CQ OK?" (YES `sub_FFF1469E`). RPT call sign (7): toggles the 8th character between blank and "G". Ordinary text (variants 0-2): opens the character-set list, or, while kana are being composed, starts conversion (`sub_FFF1632A`, error beep 2 if `sub_FFF15BB9` fails). Variants 4 and 5: opens row-cell code entry (`sub_FFF1653F`, error beep 2 if `sub_FFF164FB(0x10)` refuses). Returns 0 for number fields and other variants. [med]
- **`0xFFF23F4F`** `edit_store` (`sub_FFF23F4F`) — Calls and returns the beep code from `sub_FFF156B8`: runs the field's store callback (0x544) and closes one or more pages according to its result. [high]
- **`0xFFF23F53`** `edit_store_after_commit` (`sub_FFF23F53`) — Commits the character still being composed (`sub_FFF15D58(1)`), stores the text via `edit_store` and returns its beep code. [high]
- **`0xFFF23F5B`** `edit_enter_key` (`sub_FFF23F5B`) — Action 106, ENT/SET key: arms `sub_FFF16962` for numbers, `edit_store_after_commit` when a character is being composed, or `edit_store`, and returns 0 (deferred beep). [high]
- **`0xFFF23F96`** `edit_return_touch` (`sub_FFF23F96`) — Action 107, on-screen return arrow of the editor: arms `edit_leave`; beep 4 if nothing was changed, 1 if the question will appear. [high]
- **`0xFFF23FCF`** `edit_delete_char` (`sub_FFF23FCF`) — Deletes at the cursor: `sub_FFF15FF2` for ordinary text, `sub_FFF1578B` for the 8 + 4 character MY call sign, `sub_FFF15713` for RPT call signs (the 8th character is protected). [high]
- **`0xFFF23FFD`** `edit_candidate_apply` (`sub_FFF23FFD`) — Inserts the touched candidate character(s) with `sub_FFF15BE8` and redraws. [high]
- **`0xFFF24012`** `edit_candidate_key` (`sub_FFF24012`) — Action 108, a cell of the conversion/symbol list: ignores empty cells (count byte 0xA81F + item*3 = 0), otherwise arms `edit_candidate_apply` for the release. [high]
- **`0xFFF24031`** `edit_candidate_page_up_key` (`sub_FFF24031`) — Action 109: previous page of the candidate list with `sub_FFF161C6(0, repeat)`; wraps only on a fresh press. [high]
- **`0xFFF2405D`** `edit_candidate_page_down_key` (`sub_FFF2405D`) — Action 10A: next page of the candidate list with `sub_FFF161C6(1, repeat)`. [high]
- **`0xFFF24089`** `edit_candidate_close` (`sub_FFF24089`) — Closes the candidate sub-window (0x5E8 = 0) and shows the cursor again. [high]
- **`0xFFF2409F`** `edit_candidate_close_key` (`sub_FFF2409F`) — Action 10B, return arrow of the candidate list: arms `edit_candidate_close`. [high]
- **`0xFFF240B2`** `edit_charset_reopen` (`sub_FFF240B2`) — Release callback after a refused character set: puts the list back to its normal state (0x5F9 = 1). [high]
- **`0xFFF240BF`** `edit_charset_apply` (`sub_FFF240BF`) — Looks the touched set up in 0xFFF9ACE9[variant*14 + item], stores it in 0x5F7 and activates it with `sub_FFF16573`, which also handles the two special items 0x10 and 0x11 (insert a one- or two-byte space). [med]
- **`0xFFF24104`** `edit_charset_key` (`sub_FFF24104`) — Action 10C, an item of the character-set list: ignores unused cells (0xFF), refuses items that `sub_FFF164FB` rejects (no room for the space), otherwise arms `edit_charset_apply`. [high]
- **`0xFFF2416A`** `edit_charset_close` (`sub_FFF2416A`) — Closes the character-set list (`sub_FFF16628` clears 0x5F9 and the candidate page) and redraws. [high]
- **`0xFFF2417B`** `edit_charset_close_key` (`sub_FFF2417B`) — Action 10D, return arrow of the character-set list: arms `edit_charset_close`. [high]
- **`0xFFF2418E`** `edit_rowcell_digit_key` (`sub_FFF2418E`) — Action 10E, digit key of the 4-digit code window: stores the digit with `sub_FFF16738` and advances. [high]
- **`0xFFF241B6`** `edit_rowcell_cursor_place` (`sub_FFF241B6`) — Action 10F, touch on one of the four code digits: moves the digit cursor 0x5FE there (or back to the last filled one) via `sub_FFF167A1` and returns 1, or error beep 2 if item >= 4. [high]
- **`0xFFF241DB`** `edit_rowcell_left_key` (`sub_FFF241DB`) — Action 110: digit cursor left (`sub_FFF167FC`), repeats while held. [high]
- **`0xFFF241F5`** `edit_rowcell_right_key` (`sub_FFF241F5`) — Action 111: digit cursor right (`sub_FFF167D7`), stops at an empty digit. [high]
- **`0xFFF2420F`** `edit_rowcell_delete_key` (`sub_FFF2420F`) — Action 112: deletes a code digit and clears the error flag (`sub_FFF16847`); repeats while held (returns 0 on repeats). [high]
- **`0xFFF24229`** `edit_rowcell_apply` (`sub_FFF24229`) — Converts the four digits to a two-byte character and inserts it with `sub_FFF166C2`; sets the error flag 0x5FF if the code does not exist. [high]
- **`0xFFF2423E`** `edit_rowcell_enter_key` (`sub_FFF2423E`) — Action 113, ENT of the code window: arms `edit_rowcell_apply` when four digits are present (`sub_FFF1681D` = 0), else error beep. [high]
- **`0xFFF2426B`** `edit_rowcell_close` (`sub_FFF2426B`) — Closes the code window (0x5E8 = 0 through `sub_FFF16812`) and redraws. [high]
- **`0xFFF2427C`** `edit_rowcell_close_key` (`sub_FFF2427C`) — Action 114, return arrow of the code window: arms `edit_rowcell_close`. [high]
- **`0xFFF2428F`** `detail_view_page_step` (`sub_FFF2428F`) — Steps page 0xAF7A between 0 and 0xAF7B in the given direction without wrapping, restarts text scrolling and redraws; returns 1 if the page changed. Also driven by the dial (`sub_FFF0FDA2`). [high]
- **`0xFFF242D0`** `detail_view_prev_key` (`sub_FFF242D0`) — Action 115: previous page of the detail view, error beep on the first page. [high]
- **`0xFFF242F0`** `detail_view_next_key` (`sub_FFF242F0`) — Action 116: next page of the detail view, error beep on the last page. [high]
- **`0xFFF24310`** `detail_view_close` (`sub_FFF24310`) — Clears 0xAF79 (detail view open) and redraws. [high]
- **`0xFFF24324`** `detail_view_close_key` (`sub_FFF24324`) — Action 117, return key of the detail view (also CLEAR, SET and QUICK while it is open): arms `detail_view_close`, beep 4. [high]
- **`0xFFF24337`** `touch_calibration_cancel` (`sub_FFF24337`) — Action 124: ends the touch-screen calibration by clearing display map byte 0 (0xB1F0, value 2 = calibration command to the controller) and restarting the map transfer (`sub_FFF34AA5`); beep 4. [high]
