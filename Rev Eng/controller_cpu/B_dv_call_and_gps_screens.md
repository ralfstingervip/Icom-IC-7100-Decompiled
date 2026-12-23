# D-STAR call and GPS screens

Renderers for the DR screen boxes (TO and FROM), the received-call record, the RX history detail pages and the GPS POSITION pages. All data arrives formatted as text from the Main CPU; the controller adds labels, badges, compass roses and APRS symbols.

## How it works

- **DR screen.** 0x0803BDA6 selects the compact (0x0803D34C) or expanded (0x0803D6B8) form by bit 7 of 0x2000107A. Bits 5-6 of the same byte say whether the pictogram or the whole box is inverted. TO display kinds 1-4 (from Main CPU `render_dr_body` 0xFFF261D8 / `dr_to_display_kind` 0xFFF4D6DB) have their own pictograms: 1 = CQ, repeater or `/` gateway-repeater call, 2 = single station (Your Call Sign), 3 and 4 = blinking RX>CS overlay (alternating on slow blink 0xAEF9 bit 7); FROM shows a name, call sign or frequency and the `SKIP` badge if 0x200010B9 is set.
- **RX history detail.** 0x0803F40C selects page 1-5: caller/called, RXRPT1/RXRPT2 or frequency, message and time, position, GPS message.
- **GPS POSITION.** 0x080400F0 selects own position (0), received station (1) or memory/alarm point (2). The compass rose 0x0802E7BC gets course and reference as 16-step nibbles.

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| 0x2000107A | bit 7 expanded layout, bits 5-6 selection | 0x0803D34C |
| 0x2000107B, 7C, 7D, 8D | TO display kind (1 CQ/repeater, 2 station, 3/4 blinking RX>CS), call-sign-only flag, name (16), call sign (8) | 0x0803D34C, Main `0xFFF4D6DB` |
| 0x20001096, 97, A7, AF, B9 | FROM kind, name, call sign, frequency, SKIP flag | 0x0803D34C, 0x0803D6B8 |
| 0x20001074-0x200010F8 | received call record (badges, caller, called, repeater, message, time) | 0x0803CA42 |
| 0x0804CB38, 0x0804CB5C | `TO` and `FROM` label bitmaps | 0x0803D34C |
| 0x0804CC44-5C | four TO-type pictograms | 0x0803D34C |
| 0x0804CD7C, 0x0804CD84 | `GW` and `GPS` badges | 0x0803CA42 |
| 0x0803EE38 | weekday names, English and Japanese | 0x0803EC18 |

## Interfaces

- Called from page renderers 0x08034050 (DR) and 0x08036142 (list pages) in the A range.
- Touch areas of the DR boxes are in `hit_dr_areas` 0x08060786.
- Short received-call notices use the ticker 0x08066D40 and window 0x0805FAA0 in B_popups_and_windows.md.

## Open questions

- None. The four TO display kinds (1-4) are confirmed by the Main CPU (`dr_to_display_kind` 0xFFF4D6DB and `render_dr_body` 0xFFF261D8).

## Functions

- **`0x0803CA42`** `draw_call_record_summary` (`sub_803CA42`) — Body type 6: one received D-STAR call on one page, taken from the frame at 0x20001074. Draws the 5-character record number (0x20001075), the `GW` and `GPS` badges for flag bits 7 and 6, `(UP)` for bit 5, the caller (13-character call sign 0x2000108D, or name 0x2000107B plus the `/xxxx` suffix), an arrow and the called station (0x200010AD or name 0x2000109B). Below follow the 20-character message (0x200010E4, 2 lines, from y=63), a line at y=94 chosen by flag bits 4-3 (1 = `RPT:` with the repeater call sign/name, 2 = `FRQ:` with the 10-character frequency at 0x200010DA, else empty) and the 18-character time stamp (0x200010F8, y=113). [high]
- **`0x0803D34C`** `draw_dr_to_from_compact` (`sub_803D34C`) — DR-mode TO/FROM boxes, layout used while 0x2000107A bit 7 is clear. Upper box: TO icon by type 0x2000107B (1-4), then name (0x2000107D, 16 characters) over call sign (0x2000108D), or call sign alone if 0x2000107C is 1. Lower box: FROM by mode 0x20001096: name, call sign (0x200010A7) or frequency (0x200010AF). Uses the large font 4/8 if 0x2000104D bit 5 is set and inverts the icon only (28 px) or the whole box (198 px) according to 0x2000107A bits 5-6. [high]
- **`0x0803D6B8`** `draw_dr_to_from_expanded` (`sub_803D6B8`) — Same TO/FROM data for the layout with 0x2000107A bit 7 set: TO is a single line starting at y=20 and the FROM box at y=41 is expanded. By FROM mode 0x20001096 it shows: 0 = name, frequency (font 2, right-aligned) and call sign (font 1) together, 1 = call sign and frequency, 2 = frequency alone (font 3/4, left-aligned). Selection inversion works as in the compact version but on the lower box. [high]
- **`0x0803E6F2`** `draw_history_page_callers` (`sub_803E6F2`) — RX/TX history detail page 1: `CALLER` and `CALLED` headings, each with a 13-character call sign (record +28, +60) and an 18-character name (+10, +42) in scrolling fields 0 and 1. [high]
- **`0x0803E930`** `draw_history_page_repeaters` (`sub_803E930`) — RX history detail page 2: `RXRPT1`/`RXRPT2` call signs (+29, +61) and names (+11, +43) with the 10-character frequency (+74) at the right of the `RXRPT2` heading (y=69); if bit 7 of record byte +9 is set (no repeater, simplex) only `FREQUENCY:` and the frequency are shown. [high]
- **`0x0803EC18`** `draw_history_page_message` (`sub_803EC18`) — Detail page 3: `RX MESSAGE:` with the 20-character DV message (+9, two lines) and `RX TIME:` with date (+29, 10 characters), weekday looked up from byte +39 (1-7) in the English/Japanese table at 0x0803EE38, and time (+40, 8 characters). [high]
- **`0x0803EEA4`** `draw_history_page_position` (`sub_803EEA4`) — Detail page 4: received position. Prints latitude (+13), longitude (+23), grid locator (+34), altitude (+61), distance (+40), SSID (+47), course (+49), speed (+53) and time (+69), the compass from bytes +9/+10 (+9 bit 7 = draw it, bit 6 = with N/E/S/W letters, else the bare rose; if bit 6 is set, bits 5-4 choose 0 = no arrow, 1 = 16-point arrow, 2 = centre dot; +10 high nibble = arrow, low nibble = heading) and the APRS symbol at +11. [high]
- **`0x0803F338`** `draw_history_page_gps_message` (`sub_803F338`) — Detail page 5: `GPS MESSAGE:` heading and the 43-character GPS message/comment at +9 wrapped over up to 4 lines. [high]
- **`0x0803F40C`** `draw_history_detail_page` (`sub_803F40C`) — Dispatches a history detail page by number: 1 callers, 2 repeaters/frequency, 3 message and time, 4 position, 5 GPS message; 0 and values above 5 draw nothing. [high]
- **`0x0803F45C`** `draw_position_page_memory` (`sub_803F45C`) — GPS POSITION page 2 (GPS memory/alarm target): latitude, longitude, grid locator, distance and compass, plus a bottom line whose content depends on record byte +45: 0/1 = 19-character name, 2 = name plus a 9-character field at x=95, 3 = 2-character tag plus 16-character name; the line shifts right by 34 px when the 3-character field at +33 is present. [high]
- **`0x0803F890`** `draw_position_page_received` (`sub_803F890`) — GPS POSITION page 1 (last received station): latitude, longitude, `GL:`, `ALT:`, `DST:`, `SSID:`, `COURSE:`, `SPEED:`, local time `(hh:mm:ss)` (+69) and the 9-character call sign of the station (+79), optional 3-character field (+33, `RX` here), compass from +4/+5 and APRS symbol (+67) at 142,92. [high]
- **`0x0803FD7C`** `draw_position_page_own` (`sub_803FD7C`) — GPS POSITION page 0 (own position): latitude, longitude, `GL:`, `ALT:`, `SPEED:`, `TIME:` and the course value (+46, 4 characters) centred at y=81 just below the compass rose, which is drawn at 10,18. [high]
- **`0x080400F0`** `draw_position_page` (`sub_80400F0`) — Dispatches the GPS POSITION screen: 0 own position, 1 received station, 2 memory/alarm position. [high]
