# Full-screen pages (screen ids 1-32) and their widgets

The Main CPU selects a page by writing its id to display map byte 0x00A (0x2000104E) and the page contents from byte 0x027 (0x2000106B) on. `render_frame` (0x0804054E, `B_` files) looks the id
up in the table at 0x08040738 and calls one of the painters below. Painters hold no state: they convert map bytes to pixels. The lower panel of pages 1 and 2, popups and windows are documented in the `B_` files.

## How it works

**Common pattern.** Read language flags, draw the title bar from a string table, draw the body, then invert the item given by the "touched" byte (finger down now) or the "selected" byte. Touched keys also get a rounded frame.
Titles are indexed by the 16-bit number at 0x2000106B/6C (little-endian): 0x0805B75C holds 173 menu titles (20-byte records), 0x080559A4 holds 260 set-mode items (32-byte records). A number out of range uses a fixed fallback record.

**Hidden painters.** IDA merged 19 further painters into three oversized functions (0x0803520E, 0x08035E50, 0x08036142). The project pseudocode shows only the first painter of each. The table lists the real entries; they were separated and decompiled in a scratch copy of the IDA database to write this page.

| Id | Entry | Page | Main body fields (address, meaning) |
|---:|---|---|---|
| 1 | 08033990 | Main VFO / memory / call screen, one large frequency | see next table |
| 2 | 08034050 | DR screen (D-STAR TO/FROM boxes) | mode 0x20001073, highlight 0x20001074, meter 0x2000106F |
| 3 | 080343B4 | Direct frequency entry keypad | text 0x2000106C, key 0x20001076 |
| 4 | 080348F4 | Band select keypad (1.8-430 MHz, GENE) | frequency 0x2000106D, key highlight |
| 5, 6 | 08034ED4 | Menu list, 4 rows | cursor 0x200010D8, touched 0x200010D9 |
| 7 | 08035074 | Set-mode option list, 4 rows | cursor 0x20001075, touched 0x20001076 |
| 8 | 08035E50 | List of numbered names (tag + 16 characters) | rows from 0x20001071, 0x200010BD/BE |
| 9 | 08035F98 | List of grouped names, 4 rows | rows from 0x20001071, 0x200010BD/BE |
| 10 | 0803520E | Value setting: 7-character value with - and + keys | value 0x2000106D |
| 11 | 08035368 | Two-field setting with + and - keys and SET (4-character value + 2-character unit each; Main CPU uses it for Alarm Area, RX HPF/LPF, SSB TBW and Clock Time) | 0x2000106E, 0x20001072; keys 0x2000107A/7B |
| 12 | 080356D8 | Date setting: year, month, day with weekday | 0x2000106F, 73, 75; weekday 0x2000107B; keys 0x2000107C/7D |
| 13 | 08035CA8 | Value setting with bar graph: 102 px bar and 4-character value between - and + keys | bar 0x2000106D, value 0x2000106E, touched 0x20001072 |
| 14 | 08039A28 | Operating-mode check boxes: SSB, CW, RTTY, AM, FM, WFM, DV | bits of 0x2000106D, touched 0x2000106E |
| 15 | 08036142 | NMEA sentence check boxes: RMC, GGA, GLL, VTG, GSA, GSV | bits of 0x2000106D, touched 0x2000106E |
| 16 | 080363B0 | GPS symbol choice, 4 rows | rows from 0x20001071, 0x20001079/7A |
| 17 | 0803654C | GPS symbol edit: two characters with up/down keys, live icon and name | 0x2000106D, 6E; keys 0x2000106F/70 |
| 18 | 080369CC | Text entry with telephone style keypad (or 1-9 * 0 # keypad with TX), 70 characters | text 0x20001072, length 0x200010B8, cursor 0x2000106F, key captions 0x200010B9, pressed key 0x20001129 |
| 19 | 080379DC | DV received call history list with clock | 0xA0 bytes from 0x2000106B |
| 20 | 08037B4E | DV received call history detail, 5 pages | page 0x20001072, touched 0x200010BF |
| 21 | 080377B0 | Message page (text with `*` substitution) | 0x2000106B-B9 |
| 22 | 080378C0 | Message page (plain 70 characters) | 0x2000106B-B6 |
| 23 | 08037CB8 | Radio-to-radio / PC cloning | see below |
| 24 | 0803801C | SD card information: free space, recording time left, capacity | 0x2000106F, 70, 7A, 84 |
| 25 | 08038958 | Voice recording playback: file times, progress bar, transport keys | progress 0x20001099, state 0x20001097/98 |
| 26 | 080390E0 | Voice recorder / TX voice recording with REC level meter and MIC gain | state 0x20001080, progress 81, level 8D/8E |
| 27 | 08038814 | GPS position: own, received station, memory/alarm | page 0x20001090 |
| 28 | 08038380 | Received GPS details: name, type, position, altitude, distance (DST), TIME, compass | 0x2000106D-B0 |
| 29 | 08039842 | Opening screen: maker logo, `IC-7100`, one or two 33-character lines (call sign, firmware) | 0x2000106B-6F |
| 30 | 08039CD4 | Large notice: RIT, RF Power, or Auto Power OFF with minutes | type 0x2000106B, value 0x2000106C |
| 31 | 08039EB0 | GPS status: position text and satellite sky view | 0x20001156.. |
| 32 | 0803A12C | Text page, 7 lines of 26 characters | 0x2000115B |

**Main screen fields (id 1)**

| Address | Bits | Shows |
|---|---|---|
| 0x2000106B | 7 / 6-4 / 3 / 2-1 | TUNE / TX box, dashed TX, LMT, HOT / DV packet-loss `L` icon / SD card icon |
| 0x2000106C | 7-6 / 5 / 4-0 | GPS state / alarm / M1-M4, T1-T4 voice memories |
| 0x2000106D | 7 / 6-5 / 4-3 / 2-0 | AUTO TUNE / tuning step / VOX, BKIN, F-BKIN / P.AMP, P.AMP1, P.AMP2, ATT |
| 0x2000106E | 7-5 / 4 / 3 / 2-1 / 0 | AGC S, M, F, OFF / WX / PRIO / VSC, BK, EMR / RIT |
| 0x2000106F-74 | | RIT offset text |
| 0x20001075 | 7 / 6 / 5 / 4-3 / 2-0 | COMP / NB / NR / AN, MN / meter type 1 Po, 2 SWR, 3 ALC, 4 COMP |
| 0x20001076-78 | | meter bar length and two peak marks |
| 0x20001079-7D | | clock digits and colon |
| 0x2000107E | 7-5 / 2-1 / 0 | TONE, TSQL, DTCS, DSQL, CSQL / select star, BLANK / name shown |
| 0x2000107F | 7-5 / 4-3 / 2-1 | VFOA, VFOB, MEMO, call / DUP-, DUP+ / 144, 430 |
| 0x20001085-94 | | memory name |
| 0x20001095-97 | 7 / 6-4 / 3 / 0 | filter shown / FIL1-3 / passband graphic with two shifts / SPLIT |
| 0x20001098-99 | | mode, data mode, per-group digit style |
| 0x2000109B-A3 | | nine frequency characters (3 MHz, 3 kHz, 3 Hz digits; the last is drawn small) |
| 0x200010AB | | touched field: 1 mode, 2 filter, 3-5 MHz, kHz, Hz digits |

**Cloning page (id 23).** 0x2000106D selects the picture: radio to radio as Master (0, 3) or as Sub (1, 4), radio and PC (2), "Push PWR" to finish (5), or a crossed-out radio with an ERROR label (6). 0x2000106F fills 0-3 arrows, 0x2000106E is the progress in percent. In state 0 a touch key `OUT` starts the transfer.

**Meters.** A bar is made of 32 (S, Po) segments whose icon and x offset come from the table at 0x0803B9D0; segments get thicker above S9. The multi-function meter has seven kinds, each with its own scale and a 60-entry segment table at 0x0803BA10 + 120 x kind: S/Po, SWR, ALC, COMP, ID, VD, TEMP.

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| 0x08040738 | page table, {id, handler} | `render_frame` |
| 0x0805B75C / 0x080559A4 | menu titles / set-mode items with English and Japanese pointers | title code of every page |
| 0x0803B9D0, 0x0803BA10 | meter segment tables | meter functions |
| 0x0804B570, 0x0804B5C8 | passband pictures (two filter shapes), one byte per column | `draw_passband_icon` |
| 0x0804BF34 | filter edge pictures (sharp 0-5, soft 6-11) | `draw_filter_graph` |

## Interfaces
- In: active display map 0x20001044, written by the Main CPU through `A_main_cpu_link.md`.
- Out: frame buffer only. Touch areas are matched separately by `sub_805FE70` and reported in status bytes 14-16.
- Row painters `sub_803C1F4`..`sub_803D1DE`, title bar and side controls are in `B_menu_and_list_renderers.md`.

## Open questions
- None. The `L` icon in 0x2000106B bit 3 is confirmed by the Main CPU (`is_dv_packet_loss` 0xFFF45434, `M10_dv_dsp_link.md`) as DV packet loss, and page 11's four settings are listed in `M07_menu_list_and_setting_pages.md`.

## Functions
- **`0x08033990`** `screen_main_vfo` (`sub_8033990`) — Page 1, the normal operating screen. Draws status icons from the bit fields listed above, mode, filter and passband, RIT, clock, memory number and name, the S/TX meter (left out while the multi-function meter, panel 0x0A, is open), and the large nine-digit frequency (or, if 0x200010A4 is set, the alternate text at 0x200010A5). The rows from y=48 down are drawn only if 0x200010E1 is 0 or panel 0x0A is open. Finally inverts the touched field. [high]
- **`0x08034050`** `screen_dr` (`sub_8034050`) — Page 2, the D-STAR DR screen. Shows mode, filter, status icons and clock in the top 20 rows, the TO/FROM boxes (y=20-66) through `draw_dr_to_from_area`, and below them the S/TX meter at y=69 (left out while panel 0x0A is open) with the VOX, P.AMP/ATT, NR, PRIO and WX icons. [high]
- **`0x080343B4`** `screen_direct_frequency_entry` (`sub_80343B4`) — Page 3: numeric keypad with 1-9, 0, `.`, CE, SPLIT, MEMO, ENT and return. Shows the digits typed so far from 0x2000106C and highlights key 1-16 named by 0x20001076. [high]
- **`0x080348F4`** `screen_band_select` (`sub_80348F4`) — Page 4: 15 keys for the bands 1.8, 3.5, 7, 10, 14, 18, 21, 24, 28, 50, 144, 430 MHz, GENE, F-INP and return, plus current mode and frequency. [high]
- **`0x08034ED4`** `screen_menu_list` (`sub_8034ED4`) — Pages 5 and 6: menu list with title, page counter, four 27 px rows (row type 1), scroll bar and up, down and return keys. Inverts the cursor row and the touched key. [high]
- **`0x08035074`** `screen_option_list` (`sub_8035074`) — Page 7: choices of one set-mode item. The title comes from the item table and the rows from row type 2; layout and highlighting as in the menu list. [high]
- **`0x0803520E`** `screen_value_adjust` (`sub_803520E`) — Page 10: one 7-character value between - and + keys, with return. The record also contains page 11 (0x08035368, two values with units, a + key above and a - key below each, and SET), page 12 (0x080356D8, year/month/day with weekday) and page 13 (0x08035CA8, the same - and + layout with a bar graph and a 4-character value). On pages 11 and 12 the SET key appears only when a map flag is on. [high]
- **`0x08035E50`** `screen_numbered_name_list` (`sub_8035E50`) — Page 8: copies 0x54 bytes of rows from the map and draws list type 8 (3-character tag and name) with side keys and highlights. The record also contains page 9 at 0x08035F98, identical except for list type 9; both have four selectable rows. [high]
- **`0x08036142`** `screen_checkbox_gps_sentence` (`sub_8036142`) — Page 15: check boxes choosing which NMEA sentences are sent (RMC, GGA, GLL, VTG, GSA, GSV). The 15 KB record also holds pages 14 and 16-29 as separate painters (entries in the page table above): symbol list and edit, text entry, history, messages, cloning, SD card, voice player and recorder, GPS pages and opening screen, plus two logo helpers at 0x080397F8 and 0x08039818. [high]
- **`0x08039CD4`** `screen_big_notice` (`sub_8039CD4`) — Page 30: bold centred notice. Type 1 shows `RIT` and a 7-character offset, type 2 `RF Power` and a 4-character value, any other `Auto Power OFF` with the time 1-4 (30, 60, 90 or 120 min), in Japanese or English. [high]
- **`0x08039EAC`** `str_rit` (`sub_8039EAC`) — Not code: the 4-byte string `RIT` stored in the literal pool of the notice page and misread as an instruction by IDA. [high]
- **`0x08039EB0`** `screen_gps_status` (`sub_8039EB0`) — Page 31: GPS information. Draws the satellite sky view at (7, 19), and altitude, latitude, longitude and satellite count texts from map 0x2000120C-2A, with the return key. [high]
- **`0x0803A128`** `str_min` (`sub_803A128`) — Not code: the string `min` used as the unit after the automatic power-off time. [high]
- **`0x0803A12C`** `screen_text_page` (`sub_803A12C`) — Page 32: framed page of 7 lines of up to 26 characters from 0x2000115B, cut at the frame width, with scroll bar, up, down and return keys. [high]
- **`0x0803AC68`** `draw_passband_icon` (`sub_803AC68`) — Builds the small IF passband picture of the main screen: limits the two shift values to +-14, takes the left and right filter slopes from a sharp or soft pattern, joins them into one bitmap and adds a dot mark when the passband is modified. [high]
- **`0x0803ADA8`** `draw_filter_graph` (`sub_803ADA8`) — Draws the large filter diagram: base line, passband as sharp or soft trapezoid at shift a2[4], optionally the unshifted outline at a2[3] or an inverted solid version, a centre tick, and a dot when changed. Width a2[2] and shifts are in pixels. [high]
- **`0x0803AF92`** `draw_large_frequency` (`sub_803AF92`) — Draws the nine frequency characters as MHz, kHz and Hz groups in one of three digit sizes, with decimal points and optional tuning-step markers above the digits selected by the flags. The last digit of the largest layout uses a smaller font. [high]
- **`0x0803B1EC`** `draw_frequency_dotted` (`sub_803B1EC`) — Draws an 8-character frequency in 9x16 digits as `MHz.kHz.Hz`, inserting the two dots and narrowing the spacing after them. [high]
- **`0x0803B280`** `draw_clock` (`sub_803B280`) — Draws `hh:mm` in the small font from four digit characters, with a blinking colon controlled by a3 and zeros in the alternative glyph. [high]
- **`0x0803B380`** `draw_s_and_tx_meter` (`sub_803B380`) — Draws the main screen meter: S scale on top, one of the scales Po, SWR, ALC or COMP below (a3 = 1-4), the bar of a2[0] segments and up to two peak-hold marks. [high]
- **`0x0803B494`** `draw_multi_function_meter` (`sub_803B494`) — Draws one meter of the multi-function panel by type: 0 S/Po, 1 SWR, 2 ALC, 3 COMP, 4 ID, 5 VD, 6 TEMP. The first five have a scale bitmap, a segment bar and peak mark; VD and TEMP are framed gauges without a peak mark. [high]
- **`0x0803BD58`** `draw_list_body` (`sub_803BD58`) — Dispatcher for list bodies by type: 1 menu, 2 options, 4 message with substitution, 5 message, 6 call history, 7 GPS symbols, 8 numbered names, 9 grouped names. Type 3 is unused. [high]
- **`0x0803BDA6`** `draw_dr_to_from_area` (`sub_803BDA6`) — TO/FROM area of the DR screen (page 2): frame, divider at x=29 for the label column, TO box always above the FROM box. 0x2000107A bit 7 chooses boxes of similar height (0, `sub_803D34C`, divider y=46) or a larger FROM box (1, `sub_803D6B8`, divider y=40). Bits 4-3 put a small box over the smaller part (FROM if bit 7 is 0, TO if it is 1): 1 = two 3-character values separated by `/`, 2 = one 8-character text. [high]
- **`0x0803C038`** `draw_popup_rows` (`sub_803C038`) — Chooses the row painter of the quick-menu popup: looks up the style (0-5) of popup number 0x20001293 (limited to 0x88) in the table at 0x08062CA5 and calls the matching routine in `B_menu_and_list_renderers.md`. [high]
