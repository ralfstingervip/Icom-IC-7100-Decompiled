# Touch hit testing

Converts a calibrated touch position into a key code. The controller does not act on the key; it places {layer, key, extra} into bytes 0x14-0x16 of its report and the Main CPU decides what happens, then sends a new display record with the pressed key highlighted.

## How it works

1. The touch task samples the panel and writes x, y to 0x20001FBB/BC and the pressed flag to 0x20001F94 bit 0.
2. The UI task calls `touch_point_to_key` (0x0805FE70) whenever the touch or the frame changes.
3. The top layer is chosen: window (0x20001360), popup (0x2000128E), otherwise page and lower panel as last drawn (0x20001F74/75).
4. The handler searches one or more rectangle tables with `hit_rect_table`. Entries are 5 bytes {x, y, w, h, code}; a zero size ends the table. The first match wins.
5. The result (00 00 00 without a touch, key FF when nothing is hit) is copied to 0x20001E38-3A.

| Code range | Meaning |
|---|---|
| 1-23 | areas of a page; on list pages 1-4 are the rows, 5 up, 6 down, 7 return |
| 51-55 | function keys F-1 to F-5 (ASCII `3`-`7`) |
| 56 | body or status line of the lower panel |
| 51-64 | cells of the tuning-step and mode panels |
| 101-123 | popup cells and side keys |
| 151-153 | window buttons |
| 255 | nothing hit |

Common side keys: up 171,15 29x39; down 171,59 29x39; return 171,105 29x23. Function keys: y=113, height 15, x=0, 41, 81, 121, 161.

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| 0x20001E38-3A | touch report {layer, key, extra} | 0x08066B96 |
| 0x20001F74 / 75 / 76 | page, panel and full-view flag of the drawn frame | 0x08040724 |
| 0x20001FBB / BC | touch x (0-199), y (0-127) | 0x08066B96 |
| 0x080667D8-0x08066A6F | page tables 3-7, 10-18, 21, 22 | calls to 0x08060D34 |
| 0x08060D94-0x08060FC7 | tables of pages 1, 2, 8, 9, 19-32 | same |
| 0x08060FC8-0x08061103 | lower-panel tables | same |
| 0x08061104-0x080612BF | popup and window tables | same |
| 0x20001C01 | widths and offsets of the characters in the edit line | 0x080603D8 |

## Interfaces

- Caller: UI task 0x08066B96 only.
- Output goes to the Main CPU in the 32-byte report (B_startup_and_service_mode.md).
- Region geometry corresponds one to one to the renderers in the other B_ files and the page renderers of the A range.

## Open questions

- Pages 29 and 30 exist in the renderer list but have no touch handler here, so they are display-only.
- IDA lists many callers for 0x08060D34 and tail jumps to 0x080609EA; the eleven status-line panels are separate copies of the same code.

## Functions

- **`0x0805FE70`** `touch_point_to_key` (`sub_805FE70`) — Turns a touch position into the 3-byte report {layer, key, extra}. Without a touch (a1 = 0) it is 00 00 00; with a touch that hits nothing the layer stays and key is 0xFF, and extra is 0 except on page 18 (character position in the edit line, or 0xFF). The topmost layer wins: an open window (0x20001360), else a popup (0x2000128E), else the current page from `sub_8040724`; window types 1, 5 and 6 and pages 29, 30 and above 32 accept no touch (layer and key 0xFF). The layer byte is the window, popup, page or panel number. [high]
- **`0x0806011C`** `hit_page_1_vfo` (`sub_806011C`) — Page 1 (VFO/memory screen). Works out the y limit between the page and the lower panel from the page flag and panel id 0x200010DC (48, 68, 88, 90 or 98; for flag 1 with panel 10 the limit is 68 except inside the VFO/MEMO box x=153..199, y=57..81 where it is 88) and calls `sub_8060710` above it; below it the shared exit at 0x080601D0 runs `sub_8060814`. [high]
- **`0x08060180`** `hit_page_2_dr` (`sub_8060180`) — Page 2 (DR screen): same y split as page 1 without the VFO/MEMO overlap exception for panel 10, then `sub_8060786` for the page or `sub_8060814` for the panel. [high]
- **`0x080601D4`** `hit_page_3_keypad` (`sub_80601D4`) — Page 3 with table 0x080667D8: twelve keypad cells of 46x23 (codes 1-12) and four keys in the right column (13-16). [high]
- **`0x080601EE`** `hit_page_4_band_keys` (`sub_80601EE`) — Page 4 with table 0x08066830: twelve cells in rows of three (1-12), then three right-hand keys 13-15 (F-INP is 14, return 15). [high]
- **`0x08060208`** `hit_page_5_6_menu` (`sub_8060208`) — Pages 5 and 6 (menu and set lists). The row table depends on 0x20001072/73: four rows plus four 26 px side icons (codes 1-4, 9-12), four rows only, or a single body key 8; afterwards the common up/down/return column (5, 6, 7) is tried. [high]
- **`0x0806025C`** `hit_page_7_list` (`sub_806025C`) — Page 7 with table 0x08060E7C: four 161 px rows (1-4) and up/down/return (5-7). [high]
- **`0x08060276`** `hit_page_10_value_edit` (`sub_8060276`) — Page 10, single-value editor, table 0x080668EC: minus key 2 at the left, value field 3, plus key 1 at the right, return 4. [high]
- **`0x08060290`** `hit_page_11_two_spinners` (`sub_8060290`) — Page 11, table 0x08066908: two columns (x=38 and 90) each with up (5, 6), field (1, 2) and down (3, 4), plus the keys 7 and 8 at the right. [high]
- **`0x080602AA`** `hit_page_12_three_spinners` (`sub_80602AA`) — Page 12, table 0x08066938: three columns at x=12, 64 and 116 (fields 1-3, down 4-6, up 7-9) and the keys 10 and 11. [high]
- **`0x080602C4`** `hit_page_13_symbol_edit` (`sub_80602C4`) — Page 13, table 0x08066974: like page 10 but with a wide 103x35 centre field (3) between minus (2) and plus (1). [high]
- **`0x080602DE`** `hit_page_15_two_columns` (`sub_80602DE`) — Page 15, table 0x08066990: four half-width keys at the left (1-4), two at the right (5, 6) and return (7). [high]
- **`0x080602F8`** `hit_page_16_list` (`sub_80602F8`) — Page 16: same geometry as page 7 but read from its own copy of the table at 0x08060314, placed directly behind the function. [high]
- **`0x0806033C`** `hit_page_17_two_spinners` (`sub_806033C`) — Page 17, table 0x080669B8: two spinner columns at x=62 and 114 (fields 1, 2; up 5, 6; down 3, 4) and keys 7 and 8; the page-11 scheme shifted to the right. [high]
- **`0x08060356`** `hit_page_9_list` (`sub_8060356`) — Page 9: reports layer 9 using the page-7 row table 0x08060E7C. [high]
- **`0x08060370`** `hit_page_8_list` (`sub_8060370`) — Page 8: reports layer 8, sharing the four-row table 0x08060E7C with pages 7 and 9. [high]
- **`0x0806038A`** `hit_page_14_seven_keys` (`sub_806038A`) — Page 14, table 0x080669E8: 2-column menu with keys 1-4 at the left, 5-7 at the right and return as 8. [high]
- **`0x080603A4`** `hit_page_21_text_view` (`sub_80603A4`) — Page 21, table 0x08066A18: the whole body is key 1; up, down and return are 2, 3 and 4. [high]
- **`0x080603BE`** `hit_page_22_text_view` (`sub_80603BE`) — Page 22: identical regions to page 21, but from the separate table 0x08066A34 and with layer byte 22. [high]
- **`0x080603D8`** `hit_page_18_text_edit` (`sub_80603D8`) — Page 18, the text entry keyboard. First the edit line and corner keys (table 0x08066A50: codes 17, 18, 19, 22, 23); a touch in the edit line (17) also returns the character index under the finger in the third byte, found by walking the character widths at 0x20001C01 from x=34, with bit 7 set if the text is blank. Then the key grid is tested: 16 cells of 34 px when 0x2000106D is 2, else 12 cells of 46 px, and keys 20 and 21, whose size depends on bits 5 and 4 of 0x20001119. [high]
- **`0x080605D8`** `hit_page_19_body` (`sub_80605D8`) — Page 19, table 0x08060EA4: body key 1 and the up/down/return column as 2, 3, 4. [high]
- **`0x080605F2`** `hit_page_20_body` (`sub_80605F2`) — Page 20, table 0x08060EC0, with the same four regions as page 19 but its own table and layer code 20. [high]
- **`0x0806060C`** `hit_page_23_single_button` (`sub_806060C`) — Page 23: one 58x24 button at 71,93 (code 1), accepted only while 0x2000106D is 0. [high]
- **`0x08060630`** `hit_page_24_body` (`sub_8060630`) — Page 24, table 0x08060EE8: full-height body key 1 plus up 2, down 3 and return 4. [high]
- **`0x0806064A`** `hit_page_28_graphic` (`sub_806064A`) — Page 28, table 0x08060F04: the drawing area and the strip right of it both give 1, return gives 2. [high]
- **`0x08060664`** `hit_page_27_body` (`sub_8060664`) — Page 27, table 0x08060F18; body, up, down and return give 1 to 4. [high]
- **`0x0806067E`** `hit_page_25_player_keys` (`sub_806067E`) — Page 25, table 0x08060F34: upper area 1, a row of five transport keys at y=76 (2-6, the middle one wider) and return 7. [high]
- **`0x08060698`** `hit_page_26` (`sub_8060698`) — Page 26: upper area gives 1; the lower part uses table 0x08060F8C (keys 6-10) when 0x2000108F is set and otherwise 0x08060F6C (three 38 px keys 2-4, keys 5 and 6). [high]
- **`0x080606DC`** `hit_page_31_graphic` (`sub_80606DC`) — Page 31: reuses the page-28 table 0x08060F04 with layer code 31. [high]
- **`0x080606F6`** `hit_page_32_body` (`sub_80606F6`) — Page 32, table 0x08060FAC: body 1, then the side column 2-4. [high]
- **`0x08060710`** `hit_vfo_areas` (`sub_8060710`) — Active areas of page 1 (confirmed by Main CPU touch table `0xFFF8C28E`, `M04_key_and_touch_dispatch.md`): mode (1 -> action 0x4C), filter (2 -> 0x2C), REC icon (7 -> 0x54 `record_stop_ask`) and VFO/MEMO box (8 -> 0x55 `vm_key_immediate`) from table 0x08060D94; the three frequency digit groups 3, 4, 5 (MHz/kHz/Hz -> 0x49/0x4A/0x4B) in the position for normal digits or for the narrower layout (0x2000107E bit 0 or 0x200010E1 = 2), skipped if 0x200010A4 is set; and the meter area 6 (-> 0x06), whose height depends on the panel. [high]
- **`0x08060786`** `hit_dr_areas` (`sub_8060786`) — Active areas of page 2: status bar keys 1, 2, 8; TO and FROM boxes 4 and 5 with their pictograms 6 and 7, from table 0x08060E40 in the expanded layout (0x2000107A bit 7) or 0x08060E0C in the compact one; meter area 3. [high]
- **`0x08060814`** `hit_lower_panel` (`sub_8060814`) — Dispatches a touch in the lower part of pages 1 and 2 by the panel type (0-0x13) from the page descriptor and writes the panel number as layer. Panels 6 and 12 are handled inline: panel 6 has the single region 56, panel 12 (SWR graph) region 56 and the keys 51 and 55. [high]
- **`0x080608E0`** `hit_function_keys` (`sub_80608E0`) — The five function keys at y=113 (codes 51-55 = characters `3` to `7`); when a status line is present (0x200010F6 for panel 0, 0x20001100 for panel 3) the line above, y=92-108, returns 56. [high]
- **`0x08060932`** `hit_panel_04` (`sub_8060932`) — Panel 4: status-line region 56 first, otherwise continues at 0x080609EA, the function-key test. [high]
- **`0x08060956`** `hit_panel_01_tuning_step` (`sub_8060956`) — Panel 1: up, down and return (62-64), then nine step cells 51-59 on page 0 or the two cells 60 and 61 when 0x200010F6 is set. [high]
- **`0x08060992`** `hit_panel_02_mode` (`sub_8060992`) — Panel 2: seven mode cells 51-57 and return 59; the DATA cell 58 is live only while 0x200010F6 is set. [high]
- **`0x080609C6`** `hit_panel_07_filter` (`sub_80609C6`) — Panel 7: region 56 (y=92-108), then the function keys through `sub_80608E0`. Its tail at 0x080609EA is shared by the other status-line panels. [high]
- **`0x080609F6`** `hit_panel_05` (`sub_80609F6`) — Panel 5 (AGC select): region 56, else jumps into the tail of `sub_80609C6`. [high]
- **`0x08060A1A`** `hit_panel_08_setting_bar` (`sub_8060A1A`) — Panel 8 (one setting as a level bar, see `panel_08_setting_bar`): region 56 for the bar line, else the function keys. [high]
- **`0x08060A3E`** `hit_panel_0d` (`sub_8060A3E`) — Panel 13 (scan panel, `panel_0d_scan` at 0x08058CAC): line touch gives 56, keys 51-55 below. [high]
- **`0x08060A62`** `hit_panel_0b_notch` (`sub_8060A62`) — Panel 11 (manual notch): notch scale line gives 56, then the five keys. [high]
- **`0x08060A86`** `hit_panel_0f_keyer` (`sub_8060A86`) — Panel 15 (keyer send): the text line returns 56, the keys T1 and up return 51-55. [high]
- **`0x08060AAA`** `hit_panel_0a_multi_meter` (`sub_8060AAA`) — Panel 10 (multi-function meter): the whole meter area, assembled from a 137 px region whose top is y=68 or 69 (DR page with compact boxes) and a 61 px region at the right from y=86, returns 56. No function keys. [high]
- **`0x08060AF2`** `hit_panel_10_memory` (`sub_8060AF2`) — Panel 16 (memory channel): channel line is 56, otherwise the function keys. [high]
- **`0x08060B16`** `hit_panel_0e_scope` (`sub_8060B16`) — Panel 14 (band scope): only the lower 17 px of the scope act as key 56 because it reuses table 0x08060FF4; keys below. [high]
- **`0x08060B3A`** `hit_panel_09_rtty` (`sub_8060B3A`) — Panel 9 (RTTY decode): function keys first, then region 56, which covers y=52-108 in the full view (0x200010E1 set) or the normal status line. [high]
- **`0x08060B74`** `hit_panel_11_messages` (`sub_8060B74`) — Panel 17 (message list): function keys first, then the list body as 56, starting at y=60 if 0x200010E1 is 1, else at y=52. [high]
- **`0x08060C04`** `hit_panel_12_dtmf` (`sub_8060C04`) — Panel 18 (24-digit line): region 56 or a function key. [high]
- **`0x08060C28`** `hit_panel_13_voice_tx` (`sub_8060C28`) — Panel 19 (voice TX): memory-name line 56, else keys 51-55. [high]
- **`0x08060C4C`** `hit_popup_1_quick_menu` (`sub_8060C4C`) — Popup 1, table 0x08061104: rows 101-104, up 105, down 106, return 107. [high]
- **`0x08060C62`** `hit_popup_3_character_mode` (`sub_8060C62`) — Popup 3 (character-mode choice of the text editor), table 0x0806112C: fourteen cells 101-114 and return 115. [high]
- **`0x08060C78`** `hit_popup_2_choice_grid` (`sub_8060C78`) — Popup 2, table 0x0806117C: twenty 26x25 cells 101-120, page keys 121 and 122, return 123. [high]
- **`0x08060C8E`** `hit_popup_4_kuten` (`sub_8060C8E`) — Popup 4, table 0x080611F4: digits 101-110, digit display 111, arrows 112/113, CLR 114, ENT 115, return 116. For 111 the third report byte gives the touched digit position 0-3 from table 0x0806124C. [high]
- **`0x08060CC0`** `hit_popup_5_information` (`sub_8060CC0`) — Popup 5, table 0x08061268: text area 101, up 102, down 103, return 104. [high]
- **`0x08060CD6`** `hit_window_2_3_buttons` (`sub_8060CD6`) — Windows 2 and 3: right button gives 152; the left button (151) is tested only for window 3. [high]
- **`0x08060D08`** `hit_window_4_buttons` (`sub_8060D08`) — Window 4, table 0x0806129C: the three buttons 151, 152, 153. [high]
- **`0x08060D1E`** `hit_window_7_dismiss` (`sub_8060D1E`) — Window 7 (received position): touching anywhere in the 183x110 box returns 152, which closes it. [high]
- **`0x08060D34`** `hit_rect_table` (`sub_8060D34`) — Core search: walks up to a4 entries of 5 bytes {x, y, width, height, code} and returns the code of the first rectangle that contains the point (a1, a2). Returns 255 if none matches or at an entry with zero width and height. [high]
