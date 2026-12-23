# Popups, message windows, overlays and ticker

Everything that is drawn on top of a page: the QUICK menu and choice popups, the Japanese character entry pad, information pages, warning and confirmation boxes, small value overlays and the scrolling D-STAR line. The Main CPU opens and closes them by writing an id into the display record; the texts are in the controller ROM in English and Japanese.

## How it works

Four independent layers exist, each with its own id byte and handler list: popup (0x2000128E, ids 1-5), window (0x20001360, ids 1-7), overlay (0x200013B8, ids 1-5) and ticker (0x200013C7, id 1). All are drawn in a box by `sub_803AC5C`. Only popups and windows 2, 3, 4 and 7 react to touch. Pressed keys are shown by a code that the Main CPU sends back, 101 and up for popups, 151-153 for windows.

Window message record at 0x0805E5E0 + 56*n: 4 line pointers, 3 button pointers (English), then the same 7 in Japanese. Button codes from left to right are 151, 152, 153.

| Message | Text (English) | Buttons |
|---|---|---|
| 0x00 | Duplicate Call Sign. | - |
| 0x01 | MEMORY FULL! | - |
| 0x02 | Please set Call Sign. | - |
| 0x03 | No repeater is found. | - |
| 0x04 | Memory is used in DR mode. | - |
| 0x05 | GPS is invalid. Search by last valid position. | - |
| 0x06 | No SD Card is found. | - |
| 0x07 | Mounting SD Card. Please wait... | - |
| 0x08 | The SD Card is not formatted in FAT/FAT32. | - |
| 0x09 | Unmount is completed. | - |
| 0x0A | Recording started. | - |
| 0x0B | Recording stopped. | - |
| 0x0C | Illegal file name. | - |
| 0x0D | Cannot turn OFF all sentences. | - |
| 0x0E | Only four sentences can be set. | - |
| 0x0F | SD Card error. | - |
| 0x10 | SD Card is full. | - |
| 0x11 | SD Card is locked. | - |
| 0x12 | COMPLETED! Reboot the IC-7100. | - |
| 0x13 | COMPLETED! Reboot the IC-7100. (Some memory are cleared.) | - |
| 0x14 | Data error. Reboot the IC-7100. (All data is deleted.) | - |
| 0x15 | Data error. Reboot the IC-7100. | - |
| 0x16 | Cannot open the folder. | - |
| 0x17 | Cannot playback this file. | - |
| 0x18 | Cannot delete during playback. | - |
| 0x19 | Now recording QSO. | - |
| 0x1A | RTTY Decode Log is active. | - |
| 0x1B | Cannot capture because of no data or invalid data. | - |
| 0x1C | Only lat/lon was captured because of invalid altitude. | - |
| 0x1D | Too many files exist in this folder. | - |
| 0x1E | Too many folders in the voice folder. Recorder function was turned OFF. | CLOSE |
| 0x1F | Too many files exist in this folder. Recorder function was turned OFF. | CLOSE |
| 0x20 | Clear? | YES/NO |
| 0x21 | SELECT All Clear? | YES/NO |
| 0x22 | Cancel edit? | YES/NO |
| 0x23 | Delete? | YES/NO |
| 0x24 | Delete all in group? | YES/NO |
| 0x25 | Delete all? | YES/NO |
| 0x26 | Overwrite? | YES/NO |
| 0x27 | Add write? | YES/NO |
| 0x28 | Write? | YES/NO |
| 0x29 | Stop recording? | YES/NO |
| 0x2A | SD Card is full. Recorder function was turned OFF. | CLOSE |
| 0x2B | SD Card was removed. | CLOSE |
| 0x2C | SD Card error. QSO recording has stopped. | CLOSE |
| 0x2D | SD Card error. Auto Reply Voice recording has stopped. | CLOSE |
| 0x2E | SD Card error. Voice TX recording has stopped. | CLOSE |
| 0x2F | SD Card error. QSO logging has failed. | CLOSE |
| 0x30 | SD Card is full. QSO Log has paused. | CLOSE |
| 0x31 | SD Card error. RX History logging has failed. | CLOSE |
| 0x32 | SD Card is full. RX History Log has paused. | CLOSE |
| 0x33 | SD Card is locked. Recorder function was turned OFF. | CLOSE |
| 0x34 | SD Card is locked. QSO Log has paused. | CLOSE |
| 0x35 | SD Card is locked. RX History Log has paused. | CLOSE |
| 0x36 | SD Card error. RTTY Decode logging has failed. | CLOSE |
| 0x37 | SD Card is full. RTTY Decode Log has paused. | CLOSE |
| 0x38 | SD Card is locked. RTTY Decode Log has paused. | CLOSE |
| 0x39 | SD Card error. | CLOSE |
| 0x3A | SD Card is full. | CLOSE |
| 0x3B | Delete file? | YES/NO |
| 0x3C | Delete all files? | YES/NO |
| 0x3D | Delete folder? | YES/NO |
| 0x3E | Delete all folders? | YES/NO |
| 0x3F | Keep 'SKIP' settings in the Repeater List? | YES/NO/CANCEL |
| 0x40 | Load file? | YES/NO |
| 0x41 | Load file? The new "REF Adjust" setting will be saved. | YES/NO |
| 0x42 | Save file? | YES/NO |
| 0x43 | Settings will be saved in old format (1.00 - 1.04). Some settings are not saved. Are you sure? | YES/NO |
| 0x44 | Overwrite? | YES/NO |
| 0x45 | Overwrite read-only file? | YES/NO |
| 0x46 | Format OK? | YES/NO |
| 0x47 | Unmount OK? | YES/NO |
| 0x48 | Set OK? | YES/NO |
| 0x49 | Initialize Edges? | YES/NO |
| 0x4A | All Reset? Carefully read the next caution. | CANCEL/NEXT |
| 0x4B | Clears all settings and memories. Disables the DR mode. Are you sure? | YES/NO |
| 0x4C | Partial Reset? | YES/NO |
| 0x4D | Go to the Clone Mode? | YES/NO |
| 0x4E | Go to the Clone Master Mode? | YES/NO |
| 0x4F | Set CQ OK? | YES/NO |
| 0x50 | FORMATTING Please wait... | - |
| 0x51 | LOADING Please wait... | - |
| 0x52 | SAVING Please wait... | - |
| 0x53 | CHECKING FILE Please wait... | - |

Messages 0x54 and 0x55 are empty. The byte 0x0F in the strings is the undotted zero of the LCD font.

Short notices (overlay 5, table 0x08066044, stride 8 EN/JP): 0x00 AUTO POWER OFF; 0x01 PANEL LOCK ON; 0x02 PANEL LOCK OFF; 0x03 PANEL LOCK ON; 0x04 DIAL LOCK ON; 0x05 DIAL LOCK OFF; 0x06 MIC LOCK ON; 0x07 MIC LOCK OFF; 0x08 MIC LOCK ON; 0x09 Now Searching...; 0x0A Now Deleting...; 0x0B POWER OFF...; 0x0C GPS ALARM; 0x0D TOT 1sec; 0x0E TOT 2sec; 0x0F TOT 3sec; 0x10 TOT 4sec; 0x11 TOT 5sec; 0x12 TOT 6sec; 0x13 TOT 7sec; 0x14 TOT 8sec; 0x15 TOT 9sec; 0x16 TOT 10sec.

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| 0x2000128E | popup type | 0x0804054E |
| 0x20001293-96 | popup id, position, page or current cell, by type | popup handlers |
| 0x2000135E / 5F | selected row / pressed key of the quick menu | 0x0805C4E0 |
| 0x200012E9, 0x200012BF, 0x2000129D, 0x200012D7 | pressed key of popups 3, 2, 4, 5 | handlers |
| 0x20001360-63 | window type, message number, pressed button, progress or flags | 0x0805E284 on |
| 0x20001365-0x20001389 | received position strings (latitude, longitude, altitude, distance, received date/time at 0x20001389) | 0x0805FAA0, Main `M03_dstar_ticker_and_position_window.md` |
| 0x20001393-0x200013B7 | received-position ticker data | 0x0805FAA0 |
| 0x200013B8 / B9 | overlay type / data | 0x08065B5C on |
| 0x200013C7-F0 | ticker type, label, texts, lengths, offset | 0x08066D40 |

## Interfaces

- Called only through the ROM lists 0x080408F0, 0x08040928, 0x08040968 and 0x08040998 from `render_frame`.
- Touch regions are defined in B_touch_hit_testing.md (popup, window tables from 0x08061104).
- Popup texts come from table 0x08062CA4, see B_menu_and_list_renderers.md.

## Open questions

- None. Popup 2 is confirmed as the text editor's kanji/symbol candidate popup (`M03_text_entry.md` `draw_candidate_popup` 0xFFF14968) and 0x20001389 as the received-position date and time (`M03_dstar_ticker_and_position_window.md`).

## Functions

- **`0x0805C4E0`** `popup_1_quick_menu` (`sub_805C4E0`) — Popup type 1, the QUICK menu list: frame 190x122 at 6,3, four rows drawn by `popup row dispatcher` 0x0803C038 for the entry in 0x20001293, page scroll bar from 0x20001294/95. The row selected (0x2000135E, 1-4) or pressed (0x2000135F, 101-104) is inverted; 105/106/107 highlight the up, down and return keys. Row width depends on the row style stored in table 0x08062CA4. [high]
- **`0x0805C622`** `popup_3_character_mode_select` (`sub_805C622`) — Popup type 3, character-mode choice of the text editor (Main CPU `sub_FFF145D5`): grid of 14 keys (4+4+3+3) with 6-character captions sent by the Main CPU from 0x20001295, plus a return key. 0x20001293 is the current cell (0-13), 0x200012E9 the pressed key 101-115, bit 7 of 0x20001294 selects font 3 instead of 7. [high]
- **`0x0805CB88`** `popup_3_column_x_data` (`sub_805CB88`) — Not code: 4 bytes 08 36 64 92 (x = 8, 54, 100, 146) with the column positions of the 14-key popup. [high]
- **`0x0805CB8C`** `popup_3_row_y_data` (`sub_805CB8C`) — Not code: 4 bytes 0D 2B 49 66 (y = 13, 43, 73, 102), the text rows of the same popup. [high]
- **`0x0805CB90`** `popup_3_cell_width_data` (`sub_805CB90`) — Not code: 4 bytes 2D 2D 2D 31, the text widths 45, 45, 45, 49 of its four columns. [high]
- **`0x0805CB94`** `popup_2_short_choice_grid` (`sub_805CB94`) — Popup type 2, kanji/symbol candidate popup of the text editor (Main CPU `draw_candidate_popup` 0xFFF14968): 5x4 grid of 30x29 px cells holding twenty 2-character captions from 0x20001297. 0x20001295 is the current cell (0-19), 0x200012BF the pressed key: 101-120 for cells, 121/122/123 for page up, page down and return. Bit 7 of 0x20001296 selects font 3. [high]
- **`0x0805CF54`** `popup_4_kuten_code_entry` (`sub_805CF54`) — Popup type 4, entry of a Japanese character by its JIS row/cell number, titled with the caption for `Kuten code`. Draws left and right arrow keys, digits 1-9 and 0, CLR, ENT and return, four digit positions (0x20001294..97) with cursor 0x20001293 and, once 0x20001298 is 1, the resulting character at 0x20001299. Pressed key code 101-116 is in 0x2000129D. [high]
- **`0x0805D6B8`** `popup_5_information` (`sub_805D6B8`) — Popup type 5, read-only information page chosen by 0x20001295: 0 = recording (FREQ, MODE, POWER or S-MET by 0x20001296, START date and time), 1 = RX or MY POSITION (LAT, LON, GL, ALT), 2 = D-STAR call (CALLER/TO, call sign and name, RXRPT/FROM), 3 = file (NAME, SIZE, DATE), other = folder (NAME, FILE count, DATE). Labels exist in English and Japanese; long names use scroll slots 12 and 13. Keys 102-104 in 0x200012D7 are up, down and return. [high]
- **`0x0805E284`** `window_1_message` (`sub_805E284`) — Message box: 190x91 frame at 6,19 and four text lines (y=25, 14 px pitch) of message number 0x20001361, limited to 0x55, from the bilingual ROM table 0x0805E5E0 (56 bytes per message: 4 English lines, 3 button texts, then the same in Japanese). Also the first step of window types 2 to 5. [high]
- **`0x0805E33A`** `window_2_one_button` (`sub_805E33A`) — Message box plus one button at 123,82 with the second button text (`CLOSE`, `NO`), shown pressed when 0x20001362 is 152. The following routine at 0x0805E3B8, not split off by IDA, is window type 3 of table 0x08040928: two buttons at x=53 and x=123 (`YES`/`NO`, codes 151/152). [high]
- **`0x0805E4BA`** `window_4_three_buttons` (`sub_805E4BA`) — Message box plus three buttons at x=10, 66 and 123 (codes 151, 152, 153); only message 0x3F `Keep 'SKIP' settings in the Repeater List?` with YES/NO/CANCEL has three texts. [high]
- **`0x0805F8B0`** `window_5_progress` (`sub_805F8B0`) — Message box with a 152x7 progress bar at 24,94 showing byte 0x20001363 (0-255); used for LOADING, SAVING, CHECKING FILE and FORMATTING. [high]
- **`0x0805F8E2`** `window_6_active_functions` (`sub_805F8E2`) — Lists the background functions that are running, headed `Function is active.`; bits 7 to 2 of 0x20001363 stand for QSO Recorder, GPS Logger, QSO Log, RX History Log, Voice TX and RTTY Decode Log. The frame is 14 px taller if all six are listed. [high]
- **`0x0805FAA0`** `window_7_received_position` (`sub_805FAA0`) — Pop-up for a position received by D-PRS: latitude (0x20001365), longitude (0x2000136F), altitude (0x2000137A), distance (0x20001382), received position date/time (0x20001389, 10 characters, Main CPU `0xB535`) and a compass rose whose course and own heading are the nibbles of 0x20001364 with validity and mode bits in 0x20001363. The bottom line scrolls `RX :` with call sign and name or `MSG:` with a message, by 0x20001393 bits 5-7, at offset 0x200013B7. [high]
- **`0x08065B5C`** `overlay_1_filter_bw_shift` (`sub_8065B5C`) — Overlay type 1 (0x200013B8=1): 145x29 frame at 28,81 with the BW badge and width (3 characters plus a unit character, e.g. `2.4k` or `500 `), the SFT badge and shift (sign plus the same format), and the passband drawing from `sub_803ADA8` at 123,104. The Main CPU (`sub_FFF24F9B`) shows it for 1 s after a twin PBT or filter change. [high]
- **`0x08065D9C`** `overlay_3_ssb_tbw` (`sub_8065D9C`) — Overlay type 3: `SSB TBW` followed by WIDE, MID or NAR for 0x200013B9 = 0, 1, 2 (transmit bandwidth). [high]
- **`0x08065E5C`** `overlay_2_rit` (`sub_8065E5C`) — Overlay type 2: `RIT` and the 7-character offset at 0x200013B9 in a 72x16 frame. The routine at 0x08065EEC, included here by IDA, is overlay type 4: a 77 px frame with the fixed text `1750Hz TONE`. [high]
- **`0x08065F4E`** `overlay_5_short_notice` (`sub_8065F4E`) — Overlay type 5: centred one-line notice number 0x200013B9 (0-0x16) from the bilingual table 0x08066044, e.g. AUTO POWER OFF, PANEL/DIAL/MIC LOCK ON/OFF, Now Searching..., GPS ALARM, TOT 1-10sec. The frame width follows the text width. [high]
- **`0x08066D40`** `dv_ticker_line` (`sub_8066D40`) — D-STAR ticker in a 197x20 frame at 2,91 (0x200013C7=1). The top 3 bits of 0x200013CC choose the label UR:, MY:, RX:, MSG:, UR?:, RPT?: or SET; for MSG: (3) only the message at 0x200013CD (length 0x200013E1) is scrolled in font 4, while the other labels scroll the call sign (0x200013E2, length 0x200013EF) and name (0x200013CD, length 0x200013E1) at offset 0x200013F0 through `sub_803A6F0` (bit 4 of 0x200013CC clears the scroll flag). [high]
- **`0x08066EC6`** `dv_ticker_name_font` (`sub_8066EC6`) — Returns the font for names in the ticker: 7 if the system language is Japanese (0x2000104D bit 7), otherwise 4; bit 6 is tested but does not change the result. [high]
