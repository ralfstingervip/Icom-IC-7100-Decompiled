# Main screen display helpers, blinking and overlays

This group supplies the pieces from which the main screen is painted. The Main CPU does not draw; it writes text and flag bits into the display map at RAM 0xB1F0 (map offset = address - 0xB1F0), which the serial link sends to the Controller. `sub_FFF2652E` (base screen, `M06_display_map_renderer.md`) calls one painter per item: frequency, mode, filter graphic, S/RF options, status icons. Many painters take a flag argument that selects between the normal VFO/memory page and the DR page, which has different positions for the same information.

The first functions of the range are timers and small state machines: blink phases, the value overlays that pop up over the screen (BW/SFT, RIT, lock notices, ...) and the function that decides when to rebuild the map.

## How it works

### Refresh

Anything that changes visible state sets 0xD5AB bit 4. `display_refresh` (0xFFF24FE3) runs each main-loop pass. If the bit is set and the previous map has been handed over (bit 0 clear) it calls `sub_FFF288CC` to build a new map, sets bit 0 ("ready") and restarts the group walk of the sender.

### Blinking (`blink_timers`, 0xFFF24B9F)

| State | Phase times | Used by |
|---|---|---|
| 0xAEF9 b7, slow | on 660 ms, off 340 ms | VFO/scan digits, out-of-band mark, PRIO, BK/EMR/VSC, L icon, WX/ALT |
| 0xA81B b7, fast | 500 ms each (first phase 850 ms after an edit, b6) | AUTO TUNE, bandwidth adjust, memory write page |
| 0x8AC7, 0-3 | 500 ms steps | clone page animation |
| 0xAF01, 0-3 | restarted by timer 0xDA42 = 0xAF ticks of 4 ms (700 ms) | GPS icon while searching |

A phase change only requests a redraw if something that blinks is showing (`blink_needed`).

### Overlays

0xAEFA is the overlay on screen, 0xAF00 its life in 10 ms units (0 = until removed).

| Id | Content | Life |
|---|---|---|
| 1 | BW / SFT (filter width and shift) | 1 s |
| 2 | RIT offset | 0.7 s |
| 3 | TBW | 0.7 s or 1 s |
| 4 | 1750 Hz TONE | while sent |
| 5 | text notice, number in 0xAEFC: 0 AUTO POWER OFF, 1/2 PANEL LOCK ON/OFF, 3 panel locked, 4/5 DIAL LOCK ON/OFF, 6/7 MIC LOCK ON/OFF, 8 mic locked, 0x0B POWER OFF, 0x0C GPS alarm, 0x0D-0x16 time-out-timer countdown; 9 and 0x0A also occur and were not identified | 1 s or until removed |

`overlay_show` replaces the present overlay when the new one has the same or a higher priority. The priority table 0xFFF9B692 gives 2 to all five and 0xFF to "none", so in practice the newest wins.

### Frequency text

`freq_text` turns Hz into BCD digits (`sub_FFF1AA0A`) and prints `MMM.kkk.hh`; leading zeros in the MHz part are suppressed. The third argument adds the 1 Hz digit, the fourth removes the second point, the last selects zero suppression style and the digit alphabet. There are three copies which differ only in the number of MHz digits: 3 (below 1 GHz), 4 (from 1 GHz) and 2 (offsets). On the main screen 9 characters go to 0xB247 with the points drawn by the Controller.

### Map fields written here

| Address (map offset) | Bits | Meaning | Painter |
|---|---|---|---|
| B217 (027) | 7 | TUNE | `paint_tune_icon` |
| | 6-4 | TX, dashed TX, LMT, HOT | `paint_tx_state` |
| | 3 | L icon | `paint_l_icon` |
| | 2-1 | SD card state | `paint_sd_icon` |
| B219 (029), VFO page | 7 | AUTO TUNE | `paint_autotune_icon` |
| | 4-3 | VOX, BK-IN, F-BKIN | `paint_vox_bkin` |
| | 2-0 | P.AMP / ATT | `paint_preamp_att` |
| B219 (029), DR page | 7-6 / 3-2 / 1 | EMR or BK / REC / Auto Reply | `paint_vsc_bk_emr`, `paint_rec_icon`, `paint_auto_reply_icon` |
| B21A (02A), VFO page | 7-5 / 3 / 2-1 / 0 | AGC / PRIO / VSC, BK, EMR / RIT | several |
| B21A (02A), DR page | 6 / 5-3 / 2 / 1 | VOX / P.AMP, ATT / NR / PRIO | several |
| B21B (02B) | 4 chars | RIT offset | `paint_rit` |
| B21F (02F), DR page | 7, 6-5, 4, 3, 2-0 | mode shown, DV reception state, GPS TX mode DV-G (b4) / DV-A (b3), filter number | `paint_mode`, `paint_filter_number` |
| B221 (031) | 7 / 6 / 5 / 4-3 | COMP / NB / NR / notch AN, MN | several |
| B22A (03A) | 2-1 | SELECT star / BLANK | `paint_channel_number` |
| B22B (03B) | 7-5, 2-1 | VFOA, VFOB, MEMO, call; 144 / 430 | same |
| B22C (03C) | 5 chars | bank and channel number | same |
| B241 (051) | 7, 6-4, 3, 2, 1 | filter shown, FIL1-3, passband shown, PBT dot, passband scale | `paint_filter_number`, `paint_passband` |
| B242, B243 (052) | s8 | passband edges | `passband_edges_*` |
| B244 (054) | 7, 6-2, 1-0 | mode shown, mode code, GPS TX mode DV-G (b1) / DV-A (b0) | `paint_mode` |
| B245 (055) | 7, 6-3 | DATA; digit styles | `paint_mode`, `paint_digit_styles` |
| B246 (056) | 7-6, 5 | REC icon, Auto Reply mark | `paint_rec_icon`, `paint_auto_reply_icon` |
| B247 (057) | 9 chars | frequency | `paint_frequency_or_wx` |
| B250, B251 (060) | flag, text | `WX-nn` or `ALT-nn` | same |

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| 0x84C | frequency to display, Hz | `paint_frequency_or_wx` |
| 0xD3C3, 0xD3C4 + 0x24*n | mode/filter and DATA/tone bytes of VFO record n | `paint_mode` |
| 0xD5EB, 0xD5F2, 0xD5F3, 0xD5F9 | mode shown, receive filter/mode, receive DATA flag, transmit mode | several |
| 0x3462, 0x346C, 0x346D, 0x3467, 0x3468, 0x346E | filter display class, PBT1, PBT2, scale, half width, narrow flag | `passband_edges_pbt` |
| 0xE9E2, 0xE9E3 | D-STAR receive flags: E9E2 b5, b4 break-in / emergency; E9E3 b2, b1 other mode received | blinking painters |
| 0xDA94 b7, 0xDA85 b4, 0xD5AA b7, b5 | tuner in use, transmitting, TX limited, over-temperature | `paint_tune_icon`, `paint_tx_state` |
| 0xAF03, 0xAF04 | L icon: condition true, first 500 ms after it became true | `blink_timers` |
| 0xAF02 | GPS alarm notice wanted (overlay 5, text 0x0C) | set by `gps_alarm_service` 0xFFF549D4 |
| 0xAEFF | number of the start-up message, read by `render_opening_screen` 0xFFF28586 | 0xFFF24ECC, 0xFFF2873B |
| 0xC33C, 0xC348 | settings Auto Reply (0 off, 1 on, 2 voice) and GPS TX Mode (0 off, 1 DV-G, 2 DV-A) | `M06_menus_and_settings.md`, items 85 and 91 |
| 0xFFF9B6C5-0xFFF9B6F1 | small translation tables: mode code, passband width, icons | painters |

## Interfaces

- In: `sub_FFF2652E` (all `paint_` functions), `sub_FFF288CC` (`paint_notice_page`), menu renderers for the text helpers, main loop for `blink_timers`, `overlay_timeout`, `display_refresh`.
- Out: map RAM only, plus number helpers 0xFFF1A9C9-0xFFF1B276 and state readers of other parts.

## Open questions

- Resolved: the **L icon** (`0xDBE0 b1 && b5` in DV mode) is the **DV Packet Loss** indicator — `is_dv_packet_loss` (`0xFFF45434`, `M10_dv_dsp_link.md`) tests the exact same condition (`0xDBE0 b1` = DV RX signal active, `b5` = packet loss from DV DSP status word).
- The naming of VSC, BK and EMR follows the Controller's bitmaps.

## Functions

- **`0xFFF24B9F`** `blink_timers` (`sub_FFF24B9F`) — Advances all blink and animation phases (table above) and requests a redraw when a visible item depends on them. Also runs the L-icon state machine for DV (condition `sub_FFF45434`, first phase 500 ms), the periodic redraw of the hidden DV voice error counter (`sub_FFF2616C`), and takes over names whose look-up has finished meanwhile on the RX HISTORY pages (screens 0x8B/0x8C, `sub_FFF28A97`) and the RX>CS lists (`sub_FFF56933`). [high]
- **`0xFFF24D3D`** `l_icon_active` (`sub_FFF24D3D`) — Returns 1 while 0xAF03 or 0xAF04 is set, i.e. the L icon is on or in its first phase; used by the D-STAR message code. [high]
- **`0xFFF24D59`** `blink_needed` (`sub_FFF24D59`) — Returns 1 if something on screen uses the slow blink: scan, tone scan, priority watch, transmitting or XFC on record 1, scope or SWR page not running, repeat sending of keyer or voice memory, RTTY memory sending, over-temperature, D-STAR status flags, L icon, RX>CS overlay, WX alert, text editor pages and screens 0xA3, 0xA4, 0x7E. [high]
- **`0xFFF24E4C`** `is_memory_write_screen` (`sub_FFF24E4C`) — Returns whether the present screen is 0x24, the memory write page. [high]
- **`0xFFF24E5B`** `gps_alarm_notice_get` (`sub_FFF24E5B`) — Returns 0xAF02, 1 while the GPS alarm notice is wanted. `gps_alarm_service` (0xFFF549D4) shows overlay 5 with text 0x0C while it is set and removes it when it is clear. [high]
- **`0xFFF24E64`** `gps_alarm_notice_set` (`sub_FFF24E64`) — Writes its argument to the GPS alarm notice flag 0xAF02: 1 from `gps_alarm_service` together with the alarm beep, 0 at start-up and from 0xFFF24E94. [high]
- **`0xFFF24E6D`** `gps_pages_refresh` (`sub_FFF24E6D`) — On GPS POSITION (screen 0x77) or GPS INFORMATION (0x79) takes the matching "new data" flag (0xB11 or 0xB12, cleared by reading) and requests a redraw. [high]
- **`0xFFF24E94`** `gps_alarm_notice_dismiss` (`sub_FFF24E94`) — If the GPS alarm notice flag 0xAF02 is set, clears it and requests a redraw. Called when the alarm ends and on user action or transmit start (0xFFF05D70). [high]
- **`0xFFF24EA9`** `status_icons_init` (`sub_FFF24EA9`) — Clears the start-up message number 0xAEFF, the GPS animation step 0xAF01 and the L-icon state 0xAF03/0xAF04 at start-up. [high]
- **`0xFFF24ECC`** `opening_message_select` (`sub_FFF24ECC`) — Stores the number of the start-up message in 0xAEFF, for example 3 ALL RESET or 4 PARTIAL RESET; `render_opening_screen` (0xFFF28586) chooses the text by it. Called by the cold start code 0xFFF1B9B1 and by `show_opening_message` (0xFFF1C175). [high]
- **`0xFFF24ED5`** `overlay_init` (`sub_FFF24ED5`) — Sets the overlay id 0xAEFA to 0 at start-up without a redraw. [high]
- **`0xFFF24EDF`** `overlay_show` (`sub_FFF24EDF`) — Shows overlay `id` for `time` * 10 ms (0 = until removed) if its priority value is not larger than that of the present one. Any id except 5 first closes the multi-function popup. [high]
- **`0xFFF24F2D`** `overlay_hide` (`sub_FFF24F2D`) — Removes the overlay, if any, and redraws. [high]
- **`0xFFF24F45`** `overlay_hide_tot_notice` (`sub_FFF24F45`) — Removes the overlay only if it is a notice numbered 0x0D-0x16 (time-out-timer countdown). [high]
- **`0xFFF24F65`** `overlay_timeout` (`sub_FFF24F65`) — Main-loop check: removes the overlay when its time 0xAF00 has passed, then runs the time-outs of the multi-function popup (`sub_FFF11D3E`) and the DR message (`sub_FFF4D63D`). [high]
- **`0xFFF24F9B`** `overlay_show_filter` (`sub_FFF24F9B`) — Shows the BW/SFT overlay for 1 s. Reason 0 always, reason 1 (PBT) only if setting 0xC32A is on or it is already showing, reason 2 (filter key) only if 0xC32B is on. Never on the filter page. [high]
- **`0xFFF24FE3`** `display_refresh` (`sub_FFF24FE3`) — Rebuilds the display map when a redraw is requested and the last map was taken by the sender; passes the clone state (0 while 0x8AC6 = 1) to `sub_FFF288CC` and marks the new map ready. [high]
- **`0xFFF2501F`** `touched_item_in_layer` (`sub_FFF2501F`) — Writes to `*out` the touched item number if the current touch (0xAB0B record) belongs to display layer `n` (0 page, 1 lower panel, 2 popup, 3 window, ...), else 0. Used by all renderers to highlight the pressed key. [high]
- **`0xFFF25044`** `bcd_text_with_point` (`sub_FFF25044`) — Prints `n` BCD digits (start nibble selectable) and, if a second count is given, a point and that many more digits; wrapper around `sub_FFF1B276` with the format word on the stack. [high]
- **`0xFFF2507E`** `bcd_text` (`sub_FFF2507E`) — Prints `n` BCD digits with selectable start nibble, zero suppression and digit alphabet; no point. [high]
- **`0xFFF2509E`** `freq_text` (`sub_FFF2509E`) — Frequency text with 3 MHz digits, for values below 1 GHz: `MMM.kkk.hh`, optional 1 Hz digit and optional second point. [high]
- **`0xFFF2513C`** `freq_text_ghz` (`sub_FFF2513C`) — The same text with 4 MHz digits, for repeater-list frequencies of 1 GHz and more. [high]
- **`0xFFF251DA`** `freq_text_auto` (`sub_FFF251DA`) — Calls `freq_text` below 1 000 000 000 Hz and `freq_text_ghz` from there on, with the same arguments. [high]
- **`0xFFF251F8`** `offset_freq_text` (`sub_FFF251F8`) — Offset frequency text with 2 MHz digits (`MM.kkk.hh`); used by the memory and repeater pages through `sub_FFF52032`. [high]
- **`0xFFF25296`** `paint_frequency_or_wx` (`sub_FFF25296`) — Normal: 9 frequency digits from 0x84C at 0xB247, blank for an empty channel. Weather mode (argument set): `WX-01`..`WX-10` at 0xB251, alternating with `ALT-nn` while a weather alert is active. [high]
- **`0xFFF25349`** `signed_khz_text` (`sub_FFF25349`) — Prints a signed 16-bit Hz value as sign, one kHz digit, point and 2 or 3 decimals, optionally followed by `k`; the sign is a blank for 0. [high]
- **`0xFFF253A1`** `paint_rit` (`sub_FFF253A1`) — If RIT is on sets 0xB21A b0 and prints the offset at 0xB21B, with 1 Hz resolution when 0xC0CF b6 is set; otherwise blanks the field. [high]
- **`0xFFF253DE`** `paint_channel_number` (`sub_FFF253DE`) — Paints VFOA / VFOB / MEMO / call, the BLANK or SELECT mark and the channel text: bank letter plus two digits, scan edges 1A-3B, call channels C1/C2 with the 144 or 430 label, or CALL1/CALL2 in call mode. [high]
- **`0xFFF25502`** `digit_style_bits` (`sub_FFF25502`) — Computes four style bits for the frequency digits and returns the 1-byte bitfield via `*R15` (RX struct-return ABI): b0-1 set when digits are steady or in the visible blink phase (blink while scanning), b2 MHz step active, b3 kHz step active; step marks are off in DR mode and on blank channels. [high]
- **`0xFFF25585`** `paint_digit_styles` (`sub_FFF25585`) — Copies the four bits of `digit_style_bits` to 0xB245 b3-b6. [high]
- **`0xFFF255AC`** `paint_mode` (`sub_FFF255AC`) — Paints the mode of the active record through table 0xFFF9B6C5 (0xB244) and the DATA mark. In DV the name blinks to blank or to code 8 depending on 0xE9E3 b2/b1 (a different kind of signal received). Two more bits show GPS TX Mode 0xC348, 1 (DV-G) or 2 (DV-A). DR page: a 2-bit DV state in 0xB21F instead. [med]
- **`0xFFF256AA`** `paint_filter_number` (`sub_FFF256AA`) — Paints FIL1-FIL3 of the active record: 0xB241 b6-4 on the VFO page (value 4 for WFM with filter 0), 0xB21F b1-0 on the DR page. [high]
- **`0xFFF2571E`** `paint_notice_page` (`sub_FFF2571E`) — Full-page start-up reminder, page 0x1E: 0xD602 = 2 RF power in percent (0xD5BC * 100 / 255), 3 the APO setting, 4 the RIT offset in kHz. [high]
- **`0xFFF257C0`** `passband_is_narrow` (`sub_FFF257C0`) — Returns 1 when the filter display class is 1 and 0x346E is set; selects the smaller passband scale. [med]
- **`0xFFF257D5`** `passband_scale` (`sub_FFF257D5`) — Rounded scaling of a signed shift: `((x + w) * k + w/2) / w - k`, 0 when w = 0; result in -k..+k pixels. [high]
- **`0xFFF257F9`** `passband_edges_pbt` (`sub_FFF257F9`) — Computes the passband edges 0xB242/0xB243 from both PBT shifts (taken as 0 when no filter is available or during XFC) with scale 6 or 4, and sets the scale bit 0xB241 b1. [high]
- **`0xFFF25884`** `passband_edges_fixed` (`sub_FFF25884`) — Symmetric passband for modes without PBT: half width from 0xFFF9B6CF by filter number, 10 for WFM. [high]
- **`0xFFF258BD`** `paint_passband` (`sub_FFF258BD`) — Switches the passband graphic on, computes the edges with one of the two functions above and sets the dot 0xB241 b2 when a PBT shift is active. [high]
- **`0xFFF25903`** `paint_vox_bkin` (`sub_FFF25903`) — VFO page: in CW the break-in state 0xC0D5 (off, BK-IN, F-BKIN), otherwise VOX (0xC0D0 b7), in 0xB219 b4-3. DR page: VOX in 0xB21A b6. Nothing in weather mode. [high]
- **`0xFFF2596A`** `paint_comp` (`sub_FFF2596A`) — In SSB without DATA shows COMP (0xB221 b7) from 0xC0D0 b6. [high]
- **`0xFFF25996`** `paint_autotune_icon` (`sub_FFF25996`) — Blinks AUTO TUNE (0xB219 b7) in the fast phase while auto tuning runs (0x284 not 0). [high]
- **`0xFFF259BC`** `paint_tune_icon` (`sub_FFF259BC`) — Shows TUNE (0xB217 b7) from 0xDA94 b7 unless `is_tuner_unusable` (`sub_FFF425CF`, `M10_transmit_control_and_tuner.md`) suppresses it. [high]
- **`0xFFF259EA`** `paint_sd_icon` (`sub_FFF259EA`) — Copies the two card-state bits 0x11A23 b7-6 (none, present, accessing) to 0xB217 b2-1. [high]
- **`0xFFF25A11`** `paint_auto_reply_icon` (`sub_FFF25A11`) — Shows the Auto Reply mark when the setting 0xC33C is not 0 and both receive and transmit mode are DV: 0xB246 b5, or 0xB219 b1 on the DR page. [high]
- **`0xFFF25A4F`** `paint_rec_icon` (`sub_FFF25A4F`) — Reads voice-recorder REC icon state `0x11C38` via `rec_icon_state` (`0xFFF68587`: 0 off, 1 recording, 2 waiting for signal; values > 2 clamped to 0) and translates it through `0xFFF9B6D5` / `0xFFF9B6D8` into a 2-bit icon in `0xB246` b7-6 (VFO page) or `0xB219` b3-2 (DR page). [high]
- **`0xFFF25AA8`** `paint_tx_state` (`sub_FFF25AA8`) — Chooses the transmit icon in 0xB217 b6-4: HOT blinking when 0xD5AA b5 is set, LMT when transmitting with 0xD5AA b7, the dashed TX mark when the transmit frequency is outside the band edges (setting 0xC2B8), else normal; separate code tables for the two pages. [high]
- **`0xFFF25B4E`** `paint_preamp_att` (`sub_FFF25B4E`) — Shows preamplifier 1/2, preamplifier ON or ATT for the present band and setting (`sub_FFF36708`), in 0xB219 b2-0 or on the DR page 0xB21A b5-3. [high]
- **`0xFFF25BA3`** `paint_agc` (`sub_FFF25BA3`) — Shows AGC-F, -M or -S from index 0xD5FF, or "AGC off" when the time constant of that index is 0, in 0xB21A b7-5. [high]
- **`0xFFF25BF3`** `paint_notch` (`sub_FFF25BF3`) — Shows AN or MN from `notch_mode_effective` in 0xB221 b4-3. [high]
- **`0xFFF25C17`** `paint_vsc_bk_emr` (`sub_FFF25C17`) — Shows VSC (voice squelch, 0xC0D0 b4, where the mode allows it) or, in DV, BK (0xC344) or EMR (0xC345); received BK/EMR calls (0xE9E2 b4, b5) blink. VFO page 0xB21A b2-1, DR page 0xB219 b7-6. [med]
- **`0xFFF25D0C`** `paint_nr` (`sub_FFF25D0C`) — Shows NR from `sub_FFF1ED5E`: 0xB221 b5, DR page 0xB21A b2. [high]
- **`0xFFF25D2F`** `paint_nb` (`sub_FFF25D2F`) — Shows NB (0xB221 b6) from 0xC0CF b1 in SSB, CW, RTTY and AM; never in DR mode. [high]
- **`0xFFF25D6C`** `paint_prio` (`sub_FFF25D6C`) — Shows PRIO while priority watch is set, blinking when it is paused on the watched channel; 0xB21A b3, DR page b1. [high]
- **`0xFFF25DAE`** `paint_l_icon` (`sub_FFF25DAE`) — Shows the L icon (0xB217 b3): steady during its first phase (0xAF04), then in the slow blink phase while the condition holds (0xAF03). [high]
