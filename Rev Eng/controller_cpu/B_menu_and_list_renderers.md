# Menu, set-mode and list renderers

All menus, set screens, memory lists, file lists and quick menus are drawn here. The texts are ROM tables in the controller in English and Japanese; the Main CPU sends only index numbers and current values. A page has a body type, a list body has four rows, and each row is drawn by one of 44 row classes.

## How it works

The list dispatcher 0x0803BD58 (A range) selects a body: 1 menu rows (0x0803C1F4), 2 option choice (0x0803C704), 4 keyer text (0x0803C850), 5 message (0x0803C9E0), 6 call record, 7 APRS symbol choice, 8 and 9 numbered names.

For body type 1 each row is a 25-byte record at 0x2000106B+25*row. Byte +9 is the table selector, +10/+11 a little-endian index and +12 the current value or up to 20 characters. Rows needing more data have a 78-byte extension at 0x20001156+78*row.

| Selector | ROM table | Stride | Entries | Layout |
|---|---|---|---|---|
| menu node | 0x0805B75C | 20 | 0xAD | class, 1, Latin-only flag, 0, EN title, EN caption, JP title, JP caption |
| set-mode item | 0x080559A4 | 32 | 0x104 | max choice, ..., editor kind +4, class +5, Latin flags +7/+8, EN long +12, EN caption +16, JP long +20, JP caption +24, options +28 |
| action row | 0x08065844 | 12 | 0x42 | class, 1, ..., EN +4, JP +8 |

The option array of a set item lists max+1 English labels followed by max+1 Japanese labels. An index out of range uses the empty entry 0x103 at 0x08057A04.

| Row class | Used for |
|---|---|
| 0, 1 | plain caption, icon and caption |
| 2, 20 | caption with option text (right-aligned, indented) |
| 3 | caption with 0-255 bar |
| 4, 22-24 | date, UTC offset, time |
| 5 | centred notice (`-- No File --`) |
| 6, 7, 8 | repeater groups, repeaters, near stations with bearing |
| 9-15, 17, 35 | call signs, TX messages, RX history |
| 16, 18, 19, 21, 25 | repeater and GPS memory editor fields |
| 26, 27, 34, 37, 38 | radio, keyer, RTTY, DTMF, voice TX memories |
| 28 | caption with prepared text (HPF/LPF, CI-V address, GPS message) |
| 29, 36 | APRS symbol |
| 30-32 | folders, setting files, voice files |
| 33 | user band edge |
| 39 | check box |
| 40, 41 | GPS memory and alarm group |
| 42, 43 | plain text without caption (no table entry uses them) |

Quick-menu popups use the table 0x08062CA4 (stride 16, 0x89 entries: max choice, row style, 1, 1, EN, JP, options). Row styles: 0 captions, 1 frequency pair, 2 DTMF memory, 3 options, 4 group select, 5 marked text.

Long captions scroll in slot `row`, long values in slot `4+row`. When the display language is Japanese and an entry is marked Latin-only, font 7 is replaced by font 6.

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| 0x2000106B + 25*r | row record (selector +9, index +10, value +12) | 0x08040F7C |
| 0x20001156 + 78*r | row extension | 0x08041338 and others |
| 0x20001072 | draw separators between rows | 0x0803C1F4 |
| 0x200010D8 / D9 | selected / pressed row, 1-based | 0x08043B1C, 0x08043F1C |
| 0x20001293, 0x20001296 | popup id, four 50-byte popup rows | 0x0803DAAE |
| 0x20001B6C | expanded keyer text with attribute bytes at +74 | 0x0803C850, 0x080432BE |
| 0x0804D758 + 8*(n-1) | menu icons | 0x080410E0 |
| 0x0804CD24, 0x0804C3E4 | SKIP badge, SELECT star | 0x08041890, 0x08043126 |

## Interfaces

- Called from the menu page renderer 0x08036142 and from the popups in B_popups_and_windows.md.
- Reads only the display record and ROM; writes the framebuffer and the global rectangle/text descriptors 0x20001F78 and 0x20001F04-0D.
- The Main CPU must use the same table numbering (menu node, set item 0-0x103, action row, popup id).

## Open questions

- Several set-item bytes (+1 to +3, +6) are not read by the renderers in this range.
- Many of these functions share epilogues by jumping into each other, so callers listed by IDA for 0x08041E90, 0x08043764 and 0x08044CA8 are tail jumps and not calls.

## Functions

- **`0x0803C1F4`** `draw_menu_list_rows` (`sub_803C1F4`) — Draws the 4-row menu/set-mode list body (body type 1 of `sub_803BD58`) for a rect at `a1`, language column `a2` and the received row block `a3`. Frames the area with `sub_803A48C`, draws separators at y=43/71/99 if 0x20001072 is set, then for rows y=15,43,71,99 (28 px pitch, 25-byte row records) reads the row type at +9 (1=menu node, 2=set item, 3=action/dynamic row) and the 16-bit little-endian index at +10. The drawing class is looked up in ROM (0x0805B75C stride 20 <0xAD entries, 0x080559A9 stride 32 <0x104, 0x08065844 stride 12 <0x42) and selects one of 44 cell renderers (0x08040F7C..0x08044D1A). [high]
- **`0x0803C704`** `draw_option_list_rows` (`sub_803C704`) — Body type 2: draws up to 4 choices of one set-mode item. The item number is a 16-bit value at row block +0; choice numbers are the bytes at +6..+9 (255 = empty row). The label comes from the pointer array at item+28; for Japanese the index is offset by (max choice + 1), because each array holds all English labels followed by all Japanese labels. Text is drawn at x+9, y+9 in a 150 px field through the scroller (`sub_803E4F4`). [high]
- **`0x0803C850`** `draw_message_with_substitution` (`sub_803C850`) — Body type 4: builds a 74-byte text at 0x20001B6C from the 70 characters at a3+4, replacing each `*` by the 3-4 characters stored at a3+74 (a leading blank is skipped) and marking the inserted characters in a parallel attribute array at +74. It is then wrapped at any character (not at words) to at most 6 lines of 154 px (13 px pitch) and drawn character by character, the substituted characters in inverse video. The `*` is the contest-number placeholder, so this is the KEYER MEMORY content view. [high]
- **`0x0803C9E0`** `draw_message_text` (`sub_803C9E0`) — Body type 5: draws the 70-character message at a3+5 wrapped to 6 lines of 154x12 px inside the framed rect; byte a3+4 selects font 3 (non-zero, ASCII) or font 7 (zero, Shift-JIS). [high]
- **`0x0803CECC`** `draw_symbol_choice_rows` (`sub_803CECC`) — Body type 7: 4 rows of GPS-A (APRS) symbol choices. Each row takes a 2-character symbol code (table + code, 0xFF 0xFF = empty) from a3+6+2*row, draws the 15 px icon with `sub_802F358` (inverted if the row number equals the byte at +14 or +15), the raw code between square brackets, and the symbol's name found by `sub_802FBA8` in the name table of the display language. [high]
- **`0x0803D0CC`** `draw_numbered_name_rows` (`sub_803D0CC`) — Body type 8: 4 rows of 19-byte records, each a 3-character tag at +6 (font 7, x+10, 18 px) followed by a 16-character name at +9 in a 132 px scrolling field at x+30. [high]
- **`0x0803D1DE`** `draw_grouped_name_rows` (`sub_803D1DE`) — Body type 9: like the type 8 list but each 19-byte record has a kind byte at +6: 0 = 16-character name alone in a 150 px field, 1 = 2-character tag at +7 plus the name at x+24 in a 138 px field, anything else = blank row. [high]
- **`0x0803DAAE`** `popup_rows_captions` (`sub_803DAAE`) — Quick-menu popup row style 0: for the four 50-byte rows at 0x20001296 draws a framed 146x29 cell and the caption whose popup table entry (0x08062CA4 stride 16, English pointer +4, Japanese +8) is given by the row's id byte; id 255 leaves the cell empty. Text scrolls in slots 12-15. [high]
- **`0x0803DB9E`** `popup_rows_options` (`sub_803DB9E`) — Popup row style 3: rows show the choices of the popup selected by 0x20001293 (e.g. Po/SWR/ALC/COMP/Multi-function Meter, Heading/North/South Up). The label pointer is fetched from the option array at popup entry+12, shifted by max+1 for Japanese; rows are drawn with the tab-shaped frame `sub_803E2BE`. [high]
- **`0x0803DCB4`** `popup_rows_freq_pair` (`sub_803DCB4`) — Popup row style 1 (popup 0x0F only, program scan start menu P1-P3, Main CPU `scan_menu_fill_rows` 0xFFF37B83 / `quick_menu_render` 0xFFF37575): each row prints a 3-character label (+25, e.g. `P1:`), a 10-character right-aligned lower edge frequency (+28), a 1-character separator (+38, `-`) and a second right-aligned 10-character upper edge frequency (+39) in font 2. [high]
- **`0x0803DDD0`** `popup_rows_group_select` (`sub_803DDD0`) — Popup row style 4 ("Group Select", 25 entries): prints the row id + 1 as a two-digit number followed by `:` (leading zero shown, zeros drawn as the undotted glyph 0x0F; no number for id 255) and the zero-terminated group name at row+1 in a 114 px scrolling field. [high]
- **`0x0803DEE4`** `popup_rows_marked_text` (`sub_803DEE4`) — Popup row style 5 (RX>CS, Add To RPT List, Add To Your Memory): prints the 24-character text at row+1, prefixed with `*` when the flag at row+49 is set, in a 132 px scrolling field. [high]
- **`0x0803DFB6`** `popup_rows_dtmf_memory` (`sub_803DFB6`) — Popup row style 2 (popup 0x0B): DTMF memory list. Ids 0-9, 10-13, 14, 15 give the tags `d0`-`d9`, `dA`-`dD`, `d*`, `d#` plus `:`, followed by up to 24 stored digits; id 16 is a caption that spans the row (Direct Input). [high]
- **`0x0803E2BE`** `draw_popup_tab_frame` (`sub_803E2BE`) — Draws one popup cell frame: every row gets full left and right edges; the top line is full width only on row 0 and the bottom line only on row 3, all other lines start 6 px further right. Ends in the shared bottom-line/right-edge code of `draw_rect_outline` at 0x0803A9C0. [high]
- **`0x08040120`** `draw_checkbox` (`sub_8040120`) — Draws a square of side a1[2] at (a1[0],a1[1]) from two vertical and two horizontal lines; a2=1 adds the tick bitmap 0x0804CF38 and a3=1 inverts the interior (cursor on the box). [high]
- **`0x080401B8`** `gl_label_misdecoded` (`sub_80401B8`) — Not code: the 4 bytes at 0x080401B8 are the ASCII string `GL:` used by the MY POSITION page as a label. IDA turned them into a stub that falls into the next function. [high]
- **`0x080401BC`** `draw_title_bar` (`sub_80401BC`) — Draws the screen title bar: left cap icon 0x0804C024 at x=0, inverted bar x=9 y=0 182x14, title text through `sub_803E360`, the page counter `cur/total` when a3=1 (or a3=2 and 0x2000106D is non-zero) and the right cap 0x0804C02C at x=191. [high]
- **`0x08040234`** `draw_menu_side_controls` (`sub_8040234`) — Draws the right-hand column of a full-screen list: 6x113 scroll bar at x=164 (a1 = total, a2 = position from 1), two 29x39 touch keys at x=171, y=15 and y=59 holding glyphs 0x1D and 0x1E (up/down), then joins the tail of `sub_80403BE` for the bottom 29x23 key with icon 0x0804BDCC. [high]
- **`0x080402C2`** `draw_page_counter` (`sub_80402C2`) — Formats two numbers as `a1/a2` into a 10-byte stack buffer, replaces `0` by the code 0x0F (Icom's undotted zero glyph) and draws it inverted, right-aligned in a 51 px field at x=138, y=4 in font 2. [high]
- **`0x08040352`** `append_decimal` (`sub_8040352`) — Appends the decimal digits of a value below 10000 to buffer a2 at index *a3 without leading zeros and advances *a3. The value 0 and values of 10000 or more append nothing. [high]
- **`0x080403BE`** `draw_popup_side_controls` (`sub_80403BE`) — Popup version of the side column: scroll bar at x=155, y=7 and two 29x39 up/down keys at x=162, y=7 and 51, plus a 29x23 key at y=97 carrying icon 0x0804BDCC (return). [high]
- **`0x08040476`** `draw_row_checkbox` (`sub_8040476`) — Selects how a row check mark looks: a2=1 draws the full check box (`sub_8040120`) with tick a3 and cursor a4; otherwise, if a3=1, only the tick bitmap 0x0804CF38 is drawn. [high]
- **`0x08040F7C`** `cell_caption` (`sub_8040F7C`) — Row class 0: one centred-height caption line. Takes the text pointer from the menu-node (+8/+16 by language), set-item (+16/+24) or action table (+4/+8) and draws it at x+5, y+9 in a 156 px scrolling field; when Japanese is active and the entry's Latin-only flag is set, font 6 is used instead of 7. [high]
- **`0x080410E0`** `cell_icon_caption` (`sub_80410E0`) — Row class 1: menu entries that start with an icon (CONNECTORS, DISPLAY, SD Card, DV Set...). The first byte of the caption is an icon number n; bitmap 0x0804D758+8*(n-1) is drawn at x+4, y+5, and the remaining characters are copied to 0x20001D10 and drawn at x+25 in a 132 px scrolling field. [high]
- **`0x08041338`** `cell_caption_level_bar` (`sub_8041338`) — Row class 3 (levels 0-255, bass/treble): caption on line 1 through the scroller, then a 62x7 bar at x+57, y+18 drawn by `sub_803A7F6` from byte 0x20001156+78*row and the 4-character value text (e.g. `100%`) that follows it, right-aligned at x+121. [high]
- **`0x08041510`** `cell_caption_date` (`sub_8041510`) — Row class 4 (item 0x7B-0x7D DATE): caption plus the 10-character date at row data +0 and the weekday name obtained by `sub_802E2C4` from byte +10, both right-aligned as one string by measuring the two widths first. [high]
- **`0x08041746`** `cell_centered_caption` (`sub_8041746`) — Row class 5: one caption centred in the 163 px row without scrolling; used for `-- No Folder --`, `-- No File --`, `No Repeater Found`, `-- Blank --`. [high]
- **`0x08041890`** `cell_repeater_group` (`sub_8041890`) — Row class 6 (RPT LIST GRP): 3-character group number at x+5, then the 16-character group name from +3 at x+25; if byte +19 is set the `SKIP` badge (bitmap 0x0804CD24) is drawn at x+140 and the name field shrinks from 132 to 108 px. [high]
- **`0x0804192E`** `cell_repeater_entry` (`sub_804192E`) — Row class 7 (repeater list lines): kind byte +0 selects what line 1 shows (1 = call sign +18, 2 = frequency text +34, other = 16-character name +2) and byte +1 whether line 2 adds the frequency or the call sign in small type; the 8 characters at +26 are printed at x+17 and byte +45 adds the `SKIP` badge. [high]
- **`0x08041A7A`** `cell_station_bearing` (`sub_8041A7A`) — Row class 8 (action row 0x2E, NEAR REPEATER style): 18-character name with 13-character call sign below (or call sign alone when byte +0 is 1); if byte +32 is set, a small direction arrow for heading +34 (16 directions, +33 = arrow kind) is drawn at x+113 by `sub_802E524` with a 5-character distance beside it. [high]
- **`0x08041B98`** `cell_name_callsign` (`sub_8041B98`) — Row class 9 (action rows 0x21 and 0x31, Your Call Sign lists): 16-character name (+1) with the 8-character call sign (+17) in font 1 at x+81 below it; byte +0 = 1 shows the call sign alone in the normal font. [high]
- **`0x08041C5C`** `cell_caption_callsign_value` (`sub_8041C5C`) — Row class 10 (MY Call Sign): caption on line 1 and, on line 2, the 13-character value at row+12 in font 3, right-aligned. [high]
- **`0x08041DFC`** `cell_history_entry` (`sub_8041DFC`) — Row class 11 (RX HISTORY entries): 2-character entry tag at x+7 and the 13-character `CALLSIGN/NOTE` string at x+21. [high]
- **`0x08041E90`** `cell_caption_text_value` (`sub_8041E90`) — Row class 12 (TX Message): caption on line 1 and up to 20 characters from row+12 on line 2, right-aligned, in the font of the system language, using scroll slot 4+row. Its tail (0x08042022/0x0804202A) is shared by classes 10, 16, 17 and 19, and its epilogue (0x08042054/0x08042058) by 17 other cell renderers. [high]
- **`0x0804205E`** `cell_tx_message_entry` (`sub_804205E`) — Row class 13 (TX message list): 2-character tag at x+5 and a 20-character message wrapped over two lines at x+19. [high]
- **`0x080420DE`** `cell_your_rpt_select` (`sub_80420DE`) — Row class 14 (YOUR SELECT, RPT2 SELECT): 3-character tag, 9-character call sign at +21 and 18-character name at +3 on the second line; the all-dash placeholder `-------- ` is detected with strncmp and drawn in font 7 instead of 3. [high]
- **`0x080421E0`** `cell_my_callsign_select` (`sub_80421E0`) — Row class 15 (MY CALL SIGN select): 3-character tag, 8-character call sign (+3) on line 1 and the 5-character `/NOTE` part (+11) on line 2. [high]
- **`0x0804229C`** `cell_caption_name_edit` (`sub_804229C`) — Row class 16 (NAME, SUB NAME): caption above a 16-character value indented by 17 px in the system-language font. [high]
- **`0x08042430`** `cell_caption_callsign_edit` (`sub_8042430`) — Row class 17 (CALL SIGN, GW CALL SIGN): caption above an 8-character value indented by 17 px in font 3. [high]
- **`0x080425C8`** `cell_caption_group` (`sub_80425C8`) — Row class 18 (GROUP): caption, then a 3-character group number at x+17 followed by the 16-character group name at x+35 in a scrolling field. [high]
- **`0x080427B6`** `cell_caption_frequency` (`sub_80427B6`) — Row class 19 (FREQUENCY, OFFSET FREQ): caption above a 12-character number right-aligned in an 88 px field at x+17. [high]
- **`0x08042950`** `cell_caption_latlon` (`sub_8042950`) — Row class 21 (LATITUDE, LONGITUDE): caption, then the 3 degree characters right-aligned at x+17 and the remaining 8 characters (minutes, seconds, hemisphere) left-aligned at x+41 so that the degree signs line up. [high]
- **`0x08042B58`** `cell_caption_utc_offset` (`sub_8042B58`) — Row class 22 (UTC OFFSET): caption, a single sign character at x+17 and a 5-character `hh:mm` value at x+23. [high]
- **`0x08042D42`** `cell_caption_date_edit` (`sub_8042D42`) — Row class 24 (DATE in edit forms): like class 4 but left-aligned at x+17, y+15 under the caption: 10-character date followed by the weekday name for code +10. [high]
- **`0x08042F78`** `cell_caption_time` (`sub_8042F78`) — Row class 23 (TIME): caption and the 8-character time at row+12, right-aligned in a 56 px field at x+17. [high]
- **`0x08043126`** `cell_memory_channel` (`sub_8043126`) — Row class 26 (MEMORY LIST lines): 2-character channel tag with a `144`/`430` label above it for call channels (byte +2 = 1 or 2) or a star below it if the channel is a SELECT memory (byte +3); then the 10-character frequency (+4), 6-character mode (+14) and 5-character field (+20) on line 1 and the 16-character name (+25) on line 2. [high]
- **`0x080432BE`** `cell_keyer_memory` (`sub_80432BE`) — Row class 27 (KEYER MEMORY): 3-character tag, a circled up-arrow when this memory is the contest-number count-up trigger (byte +3), and up to 70 characters wrapped on two 132 px lines; `*` is replaced by the current contest number (3 characters from +75 if +74 is a space, else 4 from +74) and shown in inverse video, like `sub_803C850` (firmware bug: the `*` test indexes the input by the expanded output index rather than the input pointer, so a second `*` would be tested at a shifted offset). [high]
- **`0x080434A4`** `cell_caption_long_value` (`sub_80434A4`) — Row class 28 (HPF/LPF, TBW, CI-V Address, UTC Offset, GPS sentence, comments): caption plus a preformatted value of up to 70 characters, right-aligned with scroll slot 4+row; byte +0 selects font 3, 6 or 7. [high]
- **`0x08043688`** `cell_folder` (`sub_8043688`) — Row class 30: folder icon 0x0804D758 at x+4 and a 20-character folder name (row+12) at x+25; finishes in the tail of `sub_8044CA8`. [high]
- **`0x08043710`** `cell_file_name` (`sub_8043710`) — Row class 31 (setting files on the SD card): 20-character file name from row+12 at x+5 in font 7, no icon. [high]
- **`0x08043764`** `cell_voice_file` (`sub_8043764`) — Row class 32 (VOICE PLAYER): line 1 is either date (+1, 10 characters) and time (+11, 8 characters) or, when byte +0 is non-zero, a 19-character free name; line 2 gives frequency (+20, 10), mode (+30, 6) and length (+36, 8) in font 2. [high]
- **`0x080438FA`** `cell_band_edge` (`sub_80438FA`) — Row class 33 (User Band Edge): 3-character number at x+3 and a 23-character `low - high` text at x+21. [high]
- **`0x0804397C`** `cell_rtty_memory` (`sub_804397C`) — Row class 34 (RTTY MEMORY): 4-character tag (`RTn:`) and the 70-character message wrapped over two lines of 132 px. [high]
- **`0x08043A00`** `cell_starred_name_callsign` (`sub_8043A00`) — Row class 35 (action rows 0x24 and 0x2C): same layout as class 9 (name +1, call sign +17 or call sign only) but puts `*` in front of the text when byte +25 is 1, using the scratch string at 0x20001EA0. [high]
- **`0x08043B1C`** `cell_gpsa_symbol_choice` (`sub_8043B1C`) — Row class 29 (GPS-A Symbol No.1-4): 2-character number, symbol name found from the 2-character APRS code (+2), the code in brackets, and the symbol graphic at x+139 which is inverted while the row is selected or pressed (0x200010D8/D9 = row+1). [high]
- **`0x08043CC4`** `cell_gpsa_symbol_value` (`sub_8043CC4`) — Row class 36 (GPS-A Symbol): caption, name of the currently selected APRS symbol on line 2 and its graphic at the right edge, inverted while touched. [high]
- **`0x08043F1C`** `cell_checkbox_caption` (`sub_8043F1C`) — Row class 39 (load options My Station, REF Adjust, Other Settings & Memory): caption at x+28 and a 19 px check box at x+5; row byte +12 enables the box, +13 is the tick. While the row is pressed the whole cell is inverted except for the box interior. [high]
- **`0x0804414C`** `cell_caption_option` (`sub_804414C`) — Row class 2, the standard set-mode line: item caption on line 1 and the text of the current choice, right-aligned at y+16, taken from the option array of the item (index = value at row+12, plus max+1 for Japanese; 255 = no value). Item numbers of 0x104 and above fall back to the empty entry 0x103. [high]
- **`0x08044354`** `cell_caption_option_indented` (`sub_8044354`) — Row class 20 (USE(FROM), DUP, POSITION in the repeater editor): same lookup as class 2, but draws the choice left-aligned at x+17, y+15 (144 px, scroll slot 4+row) using the caption font without checking the item's +8 option Latin-only flag. [high]
- **`0x08044514`** `cell_dtmf_memory` (`sub_8044514`) — Row class 37 (DTMF MEMORY): 3-character tag and up to 24 digits; if the digits fit in two 138 px lines they are wrapped with `sub_803A76A`, otherwise the digits are skipped and the function jumps to the shared epilogue of `sub_8044CA8` at 0x08044D14. [high]
- **`0x0804463C`** `cell_voice_tx_memory` (`sub_804463C`) — Row class 38 (VOICE TX RECORD): 3-character tag, 16-character memory name in a 102 px scrolling field and the 4-character length right-aligned at x+136. [high]
- **`0x08044718`** `cell_caption_altitude` (`sub_8044718`) — Row class 25 (ALTITUDE): caption and an 8-character value at x+39 in font 3. [high]
- **`0x080448D4`** `cell_caption_typed_value` (`sub_80448D4`) — Row class 40 (ALARM SELECT, GPS memory GROUP): caption plus a value whose layout is chosen by row byte +12: 0 = text (+13, 19 characters) in the caption font right-aligned, 5 = the same left-aligned, 1 = name (+13) in the data font right-aligned, 2 = 2-character group tag (+32) and name (+13) aligned right as a pair or, if wider than 144 px, tag at the left and name scrolled, 3 = text (+13) in font 7 right-aligned, 4 = tag and name left-aligned. [high]
- **`0x08044C6A`** `cell_plain_text_latin` (`sub_8044C6A`) — Row class 42: 20-character text from row+12 without caption, font 6 when the display language is Japanese; continues inside `sub_8044CA8`. No entry of the three ROM tables uses this class. [high]
- **`0x08044CA8`** `cell_plain_text` (`sub_8044CA8`) — Row class 43: 20-character text from row+12 at x+5, y+9 in the system-language font with scroll slot row; its tail also serves classes 30, 31 and 42, and its epilogue (0x08044D14) serves class 37. No table entry selects class 43 directly. [high]
- **`0x08044D1A`** `cell_gps_memory_entry` (`sub_8044D1A`) — Row class 41 (action rows 0x37/0x38, GPS memory list): byte +0 = 0 gives a 2-character tag (+20) plus the 19-character name, 1 the text alone in font 7, 2 the text alone in the system-language font. [high]
