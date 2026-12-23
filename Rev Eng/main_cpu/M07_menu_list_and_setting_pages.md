# Menu lists and setting pages: filling the display map

The Main CPU does not draw anything. It writes a 952-byte **display map** at RAM 0xB1F0, and the link code copies the map to the controller, which paints it. This file covers the functions that fill the page body (from 0xB217) for the menu lists, the setting editors and the text and version pages. The renderer that decides which page function runs is described in `M06_display_map_renderer.md`; the menu tables in `M06_menus_and_settings.md`.

There are two big shapes. A **list page** shows four rows, each with a short value and a long text; one function, 0xFFF2E6C3, builds it for every menu in the radio. A **setting page** (screen 0x26) shows one editor chosen by the setting table: option list, one number, two numbers, date/time, bar, check boxes or symbol.

Most other functions here are either small wrappers that load a workspace for one screen and then call the list renderer, or formatters that turn one setting value into text.

## How it works

```mermaid
flowchart LR
  D[render dispatcher 0xFFF288CC] --> W[screen wrapper] --> L[menu_list_page_render 0xFFF2E6C3]
  D --> S[setting_page_render 0xFFF2F4CF]
  L --> F[setting_row_value_format 0xFFF2F3DC]
  S --> P[value / two-field / three-field / bar pages]
  F --> T[formatters]
  P --> T
  T --> M[(display map 0xB1F0)] --> C[controller, map address + 0x1FFF5E54]
```

### List page (controller page 5, or 6 for view-only)

The first visible row comes from 0x3422, reduced modulo the row count 0x3426. Four rows follow.

| Map address | Content |
|---|---|
| 0xB217 (u16le) | title number = screen number - 0x25 |
| 0xB219 | 1 |
| 0xB21A, 0xB21C (u16le) | page number, page count |
| 0xB21E | 1 = draw the side keys |
| 0xB21F | 1 only on MEMORY LIST (screen 0x29): separator lines |
| 0xB220 + 0x19 n | row n: type (1/2/3), number u16le, then a 22-byte short value |
| 0xB302 + 0x4E n | long text of row n |
| 0xB284 | cursor row 1-4, 0 while a row is touched |
| 0xB285 | touched key |

The **row class** tells both CPUs how a row is laid out. It is the second byte of a screen-table record (0xFFF817B4 +5), byte +8 of an action record (0xFFF7FAEC), or byte +0x1B of a setting record (0xFFF81D1C). Row data comes from a workspace at 0x8FC-0x9E2 that the wrapper filled first.

| Class | Row shows | Class | Row shows |
|---|---|---|---|
| 02, 14 | option value | 15 | latitude/longitude, 11 characters |
| 03 | percent and bar | 16 | UTC offset |
| 04 | date | 19 | altitude, 8 characters |
| 05 | centred notice | 1A | memory channel |
| 06 | repeater group `nn:` + name, SKIP flag | 1B | keyer memory M1-M4 |
| 07 | repeater: name, call, sub-name, frequency | 1C | long value text |
| 08 | near repeater: name, call, direction, distance | 1D, 24 | GPS-A symbol |
| 09 | name + call | 1E, 1F, 20 | SD folder, setting file, voice file |
| 0A, 0B | MY call | 21 | band edge |
| 0C, 0D | TX message, TX message list | 22, 25, 26 | RTTY, DTMF, voice TX memory |
| 0E | `UR:` `R1:` `R2:` | 23 | name + call with `*` (RX history) |
| 0F | `MY:` call / suffix | 27 | load option check boxes |
| 10, 11, 12, 13 | name, call, group, frequency | 28, 29 | typed value; GPS memory or group row |

### Setting editors

Setting record byte **+0x1A is the controller page number** and **+0x1C the formatter number**.

| Page | Editor | Formatters used |
|---|---|---|
| 07 | option list | - |
| 08, 09 | repeater group list, GPS memory group list | - |
| 0A | one value with - / + | 5 contest number, 6 seconds, 7 dash ratio, 8 UTC offset, 9 CI-V address |
| 0B | two fields | A alarm area, B HPF/LPF, C TBW, D time |
| 0C | three fields | E time with seconds, F date |
| 0D | bar | 3 percent, 4 tone |
| 0E, 0F | mode check boxes, GPS sentence check boxes | 10, 11 |
| 10, 11 | symbol list, symbol edit | - |

Formatter 12 prints nothing (settings A8-AB). Two-field body, offsets from 0xB217: +2 SET key, +3 and +7 values (4 characters), +0xB and +0xD units (2), +0xF selected field, +0x10 touched key. Three-field body: +2 date flag, +3 SET key, +4 year/hour (4), +8 month/minute (2), +0xA day/second (2), +0xC and +0xE separators, +0x10 weekday, +0x11 selected field, +0x12 touched key.

### Special character codes

The text uses font codes below 0x20: 0x0F zero without a slash, 0x14 short minus or dash, 0x13 degree sign, 0x04 blank as wide as a digit, 0x09 narrow point, 0x12 "±" (inferred from its use for offset zero), 0x15 length-limit mark in the comment field.

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| 0xC0D9 | current screen number | every wrapper |
| 0xB1FA, 0xB1FB | controller page id, 20-character title suffix | 0xFFF2E6C3, 0xFFF32966 |
| 0x3422, 0x3426 | first visible row, row count | 0xFFF2E6C3 |
| 0x8FC-0x9E2 | row workspace (name 0x904, call 0x944, frequency 0x964 and so on) | all list wrappers |
| 0x9DF, 0x9E0, 0x9E2 | typed value: kind, group letter tag, text | 0xFFF316AD, 0xFFF2F397 |
| 0xAEF9 b7 | blink phase used for the word DESTINATION | 0xFFF3185E |
| 0xC34D | position format: 0 `dd mm.mm'`, 1 `dd mm'ss"` | 0xFFF32128 |
| 0xC2DA-0xC2E0 | mode select flags, 7 modes | 0xFFF327DB |
| 0xC355-0xC35A | GPS sentence flags | 0xFFF328B1 |
| 0xFFF9C8AB | HPF/LPF texts, 5 bytes each | 0xFFF32222 |
| 0xFFF9C92D, 0xFFF9C941 | TBW low ` 100` ` 200` ` 300` ` 500`; high `2500` `2700` `2800` `2900` | 0xFFF322FB |
| 0xFFF9ED11 | DESTINATION text per language | 0xFFF31A43 |
| 0xD94B-0xD94D, 0xB1D2-0xB1D4, 0x0470 | versions reported by Sub CPU, controller and IF DSP | 0xFFF32C92 |

## Interfaces

- **Controller CPU:** only through the display map (map address + 0x1FFF5E54 = controller SRAM). The painters are in `controller_cpu/B_menu_and_list_renderers.md`.
- **Callers:** render dispatcher 0xFFF288CC through the screen table 0xFFF817B4.
- **Data sources:** repeater list and groups (0xFFF50xxx-0xFFF52xxx), call sign list (0xFFF53xxx), GPS memory (0xFFF55xxx), D-STAR history (0xFFF56xxx), SD functions (0xFFF6xxxx).

## Open questions

- Resolved: `0xFFF4C749` is `near_list_waiting` (`M11_dr_from_to_selection.md`), which returns the near-repeater search waiting flag `0x3B28`.
- 0xFFF318CD is a second copy of the call at 0xFFF318CA. No table points to it.

## Functions

### List pages

- **`0xFFF2E6C3`** `menu_list_page_render` (`sub_FFF2E6C3`) — Builds the generic four-row menu page (controller page 5 or 6) in the display map. Writes title number, page number and count, cursor and touched key, then for each visible row looks up the entry (submenu, action or setting), stores its type and number and fills the short and long value fields according to the row class. On QSO RECORDER (screen 0x33) action row 10 is replaced by 11 or 12 depending on whether a recording runs (0x11AD4 or 0xC3E3 = 1). [high]
- **`0xFFF2F397`** `typed_value_copy` (`sub_FFF2F397`) — Fills a class 0x28 row from the typed value at 0x9DF: kinds 0, 1, 3 and 5 copy 19 characters from 0x9E2; kinds 2 and 4 also put the 2-character group letter tag 0x9E0 at +0x14. [high]
- **`0xFFF2F3DC`** `setting_row_value_format` (`sub_FFF2F3DC`) — Switches on the formatter number (3 to 0x11) of a setting and writes its present value as list-row text, either in the long field 0xB302 or the short field 0xB223. Text kinds also set the flag byte that selects the Latin font. [high]
- **`0xFFF2F770`** `rpt2_select_render` (`sub_FFF2F770`) — RPT2 selection list (screen 85): loads the visible repeater rows with 0xFFF4BF3A from the work area at 0x3A06, then draws the list. [high]
- **`0xFFF306CB`** `repeater_edit_list_render` (`sub_FFF306CB`) — Repeater list entry editor (screen A9): 0xFFF52032 formats the edit record at 0xD70 into the row workspace, then the list renderer runs. [high]
- **`0xFFF306D2`** `repeater_detail_list_render` (`sub_FFF306D2`) — View-only form of the repeater entry (screen 95): same rows, but page id 6, and side keys (0xB21E) and cursor (0xB284) are cleared. [high]
- **`0xFFF317C2`** `your_call_detail_render` (`sub_FFF317C2`) — View-only page of one "your call sign" entry (screen 96): rows from 0xFFF540CC (name 0xF1CE, call 0xF1C6), with no cursor and no side keys. [high]
- **`0xFFF317D7`** `your_call_edit_render` (`sub_FFF317D7`) — Editor for one "your call sign" entry (screen A8): the rows of 0xFFF540CC on a normal list page with cursor. [high]
- **`0xFFF317DE`** `rx_history_select_render` (`sub_FFF317DE`) — List of received stations offered as a call sign source (screens 89, 9A, 8D); rows are prepared by 0xFFF56724 from the call tables at 0x42D1 and 0x4311. [high]
- **`0xFFF317E5`** `near_repeater_render` (`sub_FFF317E5`) — Near repeater list (screen 9E). While 0xFFF4C749 returns non-zero only the title is written; otherwise 0xFFF4C857 loads the rows and the list is drawn. [high]
- **`0xFFF31812`** `tx_history_render` (`sub_FFF31812`) — List of call signs used in transmission (screens 8A, 9B, 9F), loaded by 0xFFF531B9 from the TX history at 0xEB67. [high]
- **`0xFFF31819`** `your_call_list_render` (`sub_FFF31819`) — "Your call sign" memory list (screens 88, 99, A7); 0xFFF53DF6 copies the visible names (0xF180) and calls (0xEBED). [high]
- **`0xFFF31820`** `repeater_list_render` (`sub_FFF31820`) — Repeaters of one group (screen 8E). Puts the group number + 1 (from 0xFFF5146C) as two digits into the title suffix before drawing. [high]
- **`0xFFF3185E`** `your_call_move_render` (`sub_FFF3185E`) — Move mode of the "your call sign" list (screen A3): draws the list and blinks `DESTINATION` (Japanese: 移動先) in the title with 0xAEF9 b7. [high]
- **`0xFFF31894`** `repeater_move_render` (`sub_FFF31894`) — Move mode of the repeater list (screen A4): list page plus the blinking DESTINATION title; takes the language string directly instead of from a table. [high]
- **`0xFFF318CA`** `gps_memory_group_list_render` (`sub_FFF318CA`) — GPS memory group and position menus (screens 7A, 7F-82); only calls the list renderer because these rows need no preloading. [high]
- **`0xFFF318CD`** `menu_list_render_unused` (`sub_FFF318CD`) — Unused 3-byte tail-branch (`bra.w sub_FFF2E6C3`) to `menu_list_page_render`, placed immediately after `gps_memory_group_list_render` (`0xFFF318CA`); no code call or ROM table pointer refers to it (left over from a removed menu screen). [med]
- **`0xFFF318D0`** `gps_memory_list_render` (`sub_FFF318D0`) — GPS memories of one group (screen 7B). Title suffix is MEMORY for all, `(No Group)`, or `GROUP x` with the letter, chosen by 0xFFF55953 and 0xFFF5595C. [high]
- **`0xFFF31967`** `gps_memory_view_render` (`sub_FFF31967`) — View-only page of one GPS memory (screen 7C): prepares the rows and uses page id 6 without a cursor. [high]
- **`0xFFF3197B`** `gps_memory_edit_render` (`sub_FFF3197B`) — Editor page of one GPS memory (screen 7D): prepares the rows, then draws the normal list. [high]
- **`0xFFF31981`** `gps_memory_rows_prepare` (`sub_FFF31981`) — Converts the GPS memory edit record to row texts: name 0xF1F9, latitude 0xF1EB, longitude 0xF1EF and group 0xF209 (0 gives `(No Group)` as kind 5, otherwise letter plus group name as kind 4). [high]
- **`0xFFF31A43`** `gps_memory_move_render` (`sub_FFF31A43`) — Move mode of the GPS memory list (screen 7E): the blinking title word comes from the pointer/length table 0xFFF9ED11, indexed by language. [high]
- **`0xFFF31A76`** `alarm_select_render` (`sub_FFF31A76`) — GPS alarm source menu (screen 5B): a plain branch to the list renderer. [high]
- **`0xFFF31A79`** `manual_position_rows_prepare` (`sub_FFF31A79`) — Formats latitude, longitude and altitude of the manually entered own position. On screen AA it reads the stored setting at 0xD17B, otherwise the edit copy at 0xAF7C. [high]
- **`0xFFF31B04`** `manual_position_view_render` (`sub_FFF31B04`) — Manual position page, view only (screen AA): prepared rows on a page without cursor. [high]
- **`0xFFF31B15`** `manual_position_edit_render` (`sub_FFF31B15`) — Manual position editor (screen AB): prepared rows on a normal list page. [high]
- **`0xFFF34119`** `load_option_render` (`sub_FFF34119`) — Page with the check boxes that choose what a setting file may overwrite (screen 75); the list cursor is hidden. [high]
- **`0xFFF32E08`** `play_folder_list_render` (`sub_FFF32E08`) — PLAY FILES folder list (screen 34); hides the cursor unless 0xFFF6B59B says the folder list is usable. [high]
- **`0xFFF32E1E`** `play_file_list_render` (`sub_FFF32E1E`) — Voice files of one folder (screen 35). Title suffix is code 0x16 plus the 19-character folder name from 0xFFF6B4A0; the cursor is hidden when 0xFFF6B7AA reports no usable file. [high]

### Special menus

- **`0xFFF2F639`** `call_sign_menu_render` (`sub_FFF2F639`) — CALL SIGN menu (screen 83): prepares the `UR:`, `R1:` and `R2:` rows from the packed call signs 0xD5D0, 0xD5D7 and 0xD5DE plus the matching names. Without DUP the repeater rows show dashes; a blank RPT2 shows `NOT USED*`. [high]
- **`0xFFF316AD`** `alarm_select_summary` (`sub_FFF316AD`) — Builds the text for the present GPS alarm source at 0x9DF/0x9E0/0x9E2: OFF, RX, all memories, no group, group letter and name, memory name, or date and time when the memory has no name. English and Japanese versions; also called when the alarm menus open. [high]

### Setting page and editor bodies

- **`0xFFF2F4CF`** `setting_page_render` (`sub_FFF2F4CF`) — Setting editor page (screen 26). Sets the controller page to the editor type of the setting and fills option lists itself (values at 0xB21D, page numbers 0xB219/0xB21B, cursor 0xB221, touched 0xB222), including the symbol list of up to 0x41 entries whose chosen "other" entry shows its own code from 0xB154. All other editor types go to the functions below. [high]
- **`0xFFF31B1B`** `value_page_render` (`sub_FFF31B1B`) — Body of the single-value page 0A: runs formatter 5 to 9 into the 7 characters at 0xB219 and stores the touched key at 0xB220. [high]
- **`0xFFF31B98`** `two_field_page_render` (`sub_FFF31B98`) — Body of the two-field page 0B with formatters A to D. Copies the SET-key flag from 0xFFF2C42E, the selected field to 0xB226 (hidden while keys 5 or 6 are touched) and the touched key to 0xB227. [high]
- **`0xFFF31C17`** `three_field_page_render` (`sub_FFF31C17`) — Body of the date/time page 0C with formatters E and F; selection at 0xB228 is hidden while keys 7 to 9 are touched, touched key at 0xB229. [high]
- **`0xFFF31C77`** `bar_page_render` (`sub_FFF31C77`) — Body of the bar page 0D: percent level for formatter 3, tone level for formatter 4, touched key at 0xB21E. [high]
- **`0xFFF31CBC`** `gps_group_option_page` (`sub_FFF31CBC`) — GPS memory group chooser, page 09: four 0x13-byte rows from 0xB21D holding kind, letter, colon and group name, where option 0 is `(No Group)`. Cursor at 0xB269, touched key at 0xB26A. [high]
- **`0xFFF31D7E`** `repeater_group_option_page` (`sub_FFF31D7E`) — Repeater group chooser, page 08: rows `nn:` plus the 16-character group name read with 0xFFF50945 from storage address 0x18637 + 16 n. [high]

### Value formatters

- **`0xFFF31E34`** `format_contest_no` (`sub_FFF31E34`) — Prints the keyer contest number (setting CB) as four digits, using the undotted zero. [high]
- **`0xFFF31E7F`** `format_seconds` (`sub_FFF31E7F`) — Prints the keyer repeat time (setting CE) as two digits and `sec`. [high]
- **`0xFFF31EE6`** `format_dash_ratio` (`sub_FFF31EE6`) — Prints the keyer dot/dash ratio (setting CF) as `1:1:n.n` from a value in tenths. [high]
- **`0xFFF31F25`** `format_utc_offset` (`sub_FFF31F25`) — Prints a UTC offset stored in 5-minute steps as sign, hours and minutes; 0x7FFF gives ` --:--` and an offset of zero uses glyph 0x12 as its sign. [high]
- **`0xFFF31FD3`** `format_civ_address` (`sub_FFF31FD3`) — Prints the CI-V address (setting 61) as two hex digits and `h`. [high]
- **`0xFFF31FF9`** `format_level_percent` (`sub_FFF31FF9`) — Turns a 0-255 level into percent text (0xFFF26BD2) and a bar length (0xFFF26BB9) scaled to the number of pixels given by the caller. [high]
- **`0xFFF32043`** `level_row_value` (`sub_FFF32043`) — List-row version of the percent level: 60-pixel bar, written to the row field. [high]
- **`0xFFF3205F`** `level_page_value` (`sub_FFF3205F`) — Editor-page version of the percent level: 100-pixel bar at the start of the page body. [high]
- **`0xFFF3207C`** `format_tone_level` (`sub_FFF3207C`) — Prints a bass or treble value 0-10 as -5 to +5 with sign and calculates its bar, 60 or 100 pixels long depending on the first argument. [high]
- **`0xFFF32107`** `tone_row_value` (`sub_FFF32107`) — Calls the tone formatter with the short-bar option for a menu row. [high]
- **`0xFFF32117`** `tone_page_value` (`sub_FFF32117`) — Calls the tone formatter with the long-bar option for the editor page. [high]
- **`0xFFF32128`** `format_alarm_area` (`sub_FFF32128`) — Prints the GPS alarm area (setting 99) as minutes `mm.mm'` or as `mm'ss"`, following the position format 0xC34D; conversion by 0xFFF56332 and 0xFFF56322. [high]
- **`0xFFF321D3`** `alarm_area_page_fields` (`sub_FFF321D3`) — Splits the alarm-area text into the two value and two unit fields of page 0B. [high]
- **`0xFFF32222`** `format_hpf_lpf` (`sub_FFF32222`) — Prints an RX audio filter setting (2F-43) as `low-high` from the text table 0xFFF9C8AB; both ends at "through" give dashes only. [high]
- **`0xFFF322B1`** `hpf_lpf_page_fields` (`sub_FFF322B1`) — Copies the high-pass and low-pass texts into the value fields of page 0B with `Hz` units. [high]
- **`0xFFF322FB`** `format_tbw` (`sub_FFF322FB`) — Prints an SSB transmit bandwidth setting (4D, 4F, 51) such as `100-2900`; low and high edge indexes are the one-byte values of this setting and the next one (4E, 50, 52), looked up at 0xFFF9C92D and 0xFFF9C941. [high]
- **`0xFFF32378`** `tbw_page_fields` (`sub_FFF32378`) — Puts the low and high transmit-bandwidth edge into the two fields of page 0B. [high]

### Date and time values

- **`0xFFF323C2`** `clock_record_from_date_time` (`sub_FFF323C2`) — Reorders day, month, year into year, month, day, adds the weekday from 0xFFF1B4E3 and appends hour, minute, second. [high]
- **`0xFFF32403`** `format_time` (`sub_FFF32403`) — Prints BCD time as `hh:mm` or, on request, `hh:mm:ss`; 0x99 is shown as dashes. [high]
- **`0xFFF32491`** `time_row_value` (`sub_FFF32491`) — Time shown in a menu row: the radio clock (0xFFF395DA) for setting 7E, otherwise the time stored in the GPS memory being edited (0xF1F3/0xF1F6). [high]
- **`0xFFF324C6`** `time_page_fields` (`sub_FFF324C6`) — Fills page 0B for the clock setting 7E from the edit copy at 0xB152, converted to BCD; for any other setting it writes dashes (time 0x99). [high]
- **`0xFFF32554`** `gps_time_page_fields` (`sub_FFF32554`) — Fills the three-field page with hour, minute and second of a GPS memory (setting FC), with colons as separators. [high]
- **`0xFFF325E7`** `format_date` (`sub_FFF325E7`) — Prints a BCD date as `20yy/mm/dd` and stores the weekday number after it; an unset date (0x99) gives dashes and weekday 0. [high]
- **`0xFFF3269A`** `date_row_value` (`sub_FFF3269A`) — Date shown in a menu row: the clock for setting 7B, the GPS memory date for F9. [high]
- **`0xFFF326D1`** `date_page_fields` (`sub_FFF326D1`) — Fills the three-field page with year, month, day and weekday, from the edit copy for setting 7B or from the GPS memory. [high]

### Check boxes and symbols

- **`0xFFF3278B`** `join_enabled_names` (`sub_FFF3278B`) — Goes through a table of {flag index, string pointer} and joins the names whose flag byte is set, with commas between them. [high]
- **`0xFFF327DB`** `mode_select_row_text` (`sub_FFF327DB`) — Row text of the MODE SELECT setting: `Not Selected`, `All Mode` when all seven flags 0xC2DA-0xC2E0 are set (both with a Japanese form), else the joined names from 0xFFF85AE0. [high]
- **`0xFFF3285B`** `mode_checkbox_page` (`sub_FFF3285B`) — Page 0E: packs the mode flags into 0xB219, bits 7 to 1 for SSB, CW, RTTY, AM, FM, WFM and DV. [high]
- **`0xFFF328B1`** `gps_sentence_row_text` (`sub_FFF328B1`) — Row text of the GPS sentence setting: joins the enabled NMEA sentence names from table 0xFFF85B18 and flags at 0xC355. [high]
- **`0xFFF328D1`** `gps_sentence_checkbox_page` (`sub_FFF328D1`) — Page 0F: packs the sentence flags into 0xB219, bits 7 to 2 for RMC, GGA, GLL, VTG, GSA and GSV. [high]
- **`0xFFF32920`** `symbol_edit_page` (`sub_FFF32920`) — Page 11, free entry of a GPS-A symbol: the two code characters 0xB156/0xB157, the selected one at 0xB21B and the touched key at 0xB21C. [high]

### Text and version pages

- **`0xFFF32966`** `keyer_memory_view_page` (`sub_FFF32966`) — Shows one CW keyer memory (page 15): title `(Mn)` from 0xC10B, the 70 characters at 0xBE1B and the contest number at 0xB261. [high]
- **`0xFFF329EA`** `text_item_format` (`sub_FFF329EA`) — Prepares the text of an editable item by screen: GPS message (screen 6E), Unproto address (6F), GPS-A comment (70), RTTY memory (2F) with title `(RTn)`, and the duplex (C5) or split (C6) offset through its tail at 0xFFF32C12. A GPS-A comment longer than the usable length returned by 0xFFF14ACF gets mark 0x15 inserted at that place. A branch for DTMF memories exists, but no screen number selects it. [high]
- **`0xFFF32B4F`** `format_split_offset` (`sub_FFF32B4F`) — Prints a signed split offset in kHz as `±n.nnn MHz`. [high]
- **`0xFFF32B9E`** `format_dup_offset` (`sub_FFF32B9E`) — Prints the duplex offset as `n.nnnn MHz`, or `-.---- MHz` on a blank channel or when 0xFFF435AA is set. [high]
- **`0xFFF32C52`** `text_view_page` (`sub_FFF32C52`) — Page 16, a text item with an edit key, used by screens 2F, 6E, 6F and 70; the content comes from 0xFFF329EA. [high]
- **`0xFFF32C92`** `version_page` (`sub_FFF32C92`) — Version screen 64 (page 20): Main CPU is the literal `1.11`; Sub CPU, controller and IF DSP show the versions they reported over their links (0xD94B, 0xB1D2, 0x0470), and the DV DSP version comes from 0xFFF45411. [high]
