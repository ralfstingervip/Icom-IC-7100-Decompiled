# Repeater list, call sign memory and TX history pages

Three list managers of the D-STAR menus with the same construction: the repeater list (900 entries in 25 groups), the "Your call sign" memory (200 entries) and the transmit history (10 access repeaters, 20 called stations). They hold the cursor, load the four visible rows, run the edit pages with their duplicate check, and store, move and delete entries.

Each list can be opened for browsing or to choose something (a FROM repeater, a destination, a UR call). The purpose decides which entries are shown and where the user returns to.

## How it works

### Rows, index and purpose

A page shows four rows. A manager keeps the real index of each row, because entries that do not fit the purpose are skipped. Conversion functions count usable entries in both directions (`..._index_to_row`, `..._row_to_index`). The rows are copied to the common row workspace: 0x8FC numbers, 0x904 names, 0x944 calls, 0x964 frequencies or marks, 0x974 marks, 0x978 sub names.

| Repeater list purpose 0xDB0 | Shown entries |
|---|---|
| 0 | all |
| 1 | FROM: `sub_FFF4D11F` (USE on, usable) |
| 2, 3 | TO gateway / UR via repeater: entries with a gateway call (`sub_FFF4D283`) |
| 4, 5, 6, 0x0A | detail page only: DR FROM, DR TO, near repeater, TX history |
| 7, 8, 9 | editor opened with a received call (history, call display) or from the TX history |

| Call sign purpose 0xF1E0 | Meaning |
|---|---|
| 0, 1, 2 | browse, DR destination, UR |
| 3, 4, 5, 6 | editor opened from the RX history, the received-call display, the RX>CS list, the TX history |

### Adding and overwriting

```mermaid
stateDiagram-v2
 [*] --> Check: key Add Write or Overwrite
 Check --> Notice: list full (3) or call blank (0x0D)
 Check --> Ask: simplex entry, no call needed
 Check --> Search: duplicate search 0x3E30 b7 or b6
 Search --> Notice: call exists elsewhere (2)
 Search --> Ask: not found, or same entry
 Ask --> Store: YES (window 9 or 0x0A)
 Store --> [*]: beep 3, editor closed
 Notice --> [*]
```

The key can come from the list row or the quick menu. The two sides meet in 0x8D61: 0 = search still running, 0x5E = the key action has run, so the result handler must open the window itself, else the number of the window to open. Both YES callbacks are reached only through pointers given to `msg_ask`.

For the repeater list the worker task does the insertion (`sub_FFF5901C`); `rpt_store_done_service` then moves the cursor. The call sign memory is changed directly: only the order table is shifted, the entry itself stays in its slot.

### Preset values in the repeater editor

- A new call fills the gateway call with the first seven characters and `G` until the user types a gateway call.
- A frequency in another band sets offset and duplex direction to the regional default of that band.
- The local time on the detail page uses the UTC offset of the entry, or 1 hour per 15 degrees of longitude.

### Keeping SKIP settings at an import

`rpt_import_save_use` saves the USE bit map before a list is loaded from SD card. `rpt_import_validate` then checks every entry and, if the user wanted it, finds the old entry with the same call (or, without a call, the same frequency) and takes over its USE bit. Entries that make no sense are removed.

## Key data

Repeater edit record at 0xD70 (63 bytes, copy for "changed?" at 0xEAAD) and EEPROM record (52 bytes, 0xB6CB + n*0x34):

| Field | RAM offset | EEPROM offset |
|---|---|---|
| receive frequency, u32 Hz | 0x00 | 0x00 |
| offset, u32 | 0x04 | 0x04 |
| flags: b7-6 DUP (0 off, 1 or 2 direction), b3-2 position kind | 0x08 | 0x0A |
| USE(FROM) | 0x09 | bit n at RAM 0xCED3, EEPROM 0x1D97C |
| name, 16 | 0x0A | 0x12 |
| sub name, 8 | 0x1A | 0x22 |
| call sign | 0x22 (8) | 0x0B (7, packed) |
| gateway call | 0x2A (8) | EEPROM 0x16D9B + n*7, packed |
| latitude, longitude, 4 each | 0x32, 0x36 | 0x2A, 0x2E |
| UTC offset, minutes, 0x7FFF none | 0x3A | 0x32 |
| group | 0x3C | from the group table |
| u16 gateway index (`0xFFFF` = none; see `M13_dr_record_and_repeater_list.md`) | 0x3D | 0x08 |

| Address | Meaning | Evidence |
|---|---|---|
| 0xCC4, 0xCC6, 0xCC8, 0xCCA | current group, index in group, group start, group size | 0xFFF51CB3 |
| 0xCCC, 0xCCE, 0xCD0, 0xCD2 | new entry, move source, groups shown, entries shown | 0xFFF511AB, 0xFFF512F7 |
| 0xD68 (4 x u16) | group or repeater number of the four rows | 0xFFF51BA8 |
| 0xDB1 | b7 add, b6 overwrite waiting for the worker | 0xFFF50D15 |
| 0xEAEC | duplicate check: 1 for add, 2 for overwrite | 0xFFF5137C |
| EEPROM 0x18637 + g*16 | group names | 0xFFF50945 |
| 0xC799 (900 x u16) | repeater order | 0xFFF52319 |
| 0xEBEC, 0xCF44 (200), 0xF165 (25) | call sign count, order table, free-slot bit map | 0xFFF537EE |
| 0xEBED + n*7 | packed call signs in RAM | 0xFFF53F5F |
| EEPROM 0x1880F + n*8, 0x18E4F + n*16 | call signs and their names | 0xFFF53F5F |
| 0xF17F, 0xF1C0, 0xF1C6, 0xF1CE, 0xF1DF b7, 0xF1E5 | cursor, rows, edited call, edited name, new entry, duplicate check | 0xFFF535CF ff. |
| 0xEB62, 0xEB63, 0xEBE7, 0xEBE8, 0xEBE9, 0xEBEA b7 | TX history: kind, rows, cursor, count, hidden, busy | 0xFFF53046 |

Quick-menu masks: table 0xFFF8D35A (u16 per page class) for menu 8, table 0xFFF8D382 (high byte) for menu 7. A set bit hides the item.

| Menu 8 bit | Item | Menu 8 bit | Item | Menu 7 bit | Item |
|---|---|---|---|---|---|
| 15 | 45 Edit Name | 8 | 4B Move | 7 | 3F Add |
| 14 | 46 SKIP | 7 | 4C Delete | 6 | 40 Edit |
| 13 | 47 Add | 6 | 4D Frequency Clear | 5 | 41 Move |
| 12 | 2B Detail | 5 | 4E Clear | 4 | 42 Delete |
| 11 | 48 Edit | 4 | 4F Overwrite | 3 | 43 Overwrite |
| 10 | 49 SKIP All ON | 3 | 50 Add Write | 2 | 44 Add Write |
| 9 | 4A SKIP All OFF | | | | |

Further conditions in menu 8 (0xFFF50F74): SKIP, Detail, Edit, Move and Delete need at least one entry in the group. SKIP and SKIP All are offered only for purposes 0 and 1, Detail only for 1 and 2, Move only for 0. Overwrite is hidden for a new entry. In menu 7 (0xFFF53ACE) Edit, Move and Delete need at least one call sign, Move also needs purpose 0, and Overwrite is hidden for a new entry.

## Interfaces

- Row filters called from the quick menu by jumps into the middle of functions: 0xFFF50F74 (menu 8), 0xFFF53ACE (menu 7), 0xFFF5309A (menu 0A).
- `sub_FFF3B9AE` and its neighbours open the detail page through the chunk 0xFFF51310 (purpose in R1, then `rpt_detail_load`).
- The settings engine calls the chunks 0xFFF517F9 (UTC OFFSET), 0xFFF5181B (GROUP), 0xFFF51825 (USE(FROM)), 0xFFF5182F (DUP) and 0xFFF51845 (POSITION) when setting items F4-F8 of the edit page change.
- Repeater storage 0xFFF58C34-0xFFF59A6F, call sign storage 0xFFF5ACDF-0xFFF5AF5B, distance calculation in `M12_usb2_data1_ports_and_gps_position.md`, name search in `M12_call_sign_name_search.md`.
- Window numbers refer to `M03_dial_and_message_windows.md`.

## Open questions

- Screens 0xAE-0xB5 (classes 7-0x12) and 0xAC, 0xAD are the field editors of the two edit pages; the match of number and field was not checked, except 0xB2 and 0xB3 (number editors with "Frequency Clear").

*(Resolved: the u16 at RAM offset `0x3D` / EEPROM offset `0x08` is the repeater's gateway index, `0xFFFF` = none, documented in `M13_dr_record_and_repeater_list.md`.)*

## Functions

- **`0xFFF506A8`** `rpt_list_load_defaults` (`sub_FFF506A8`) — Reset step: writes the factory repeater list (`sub_FFF5910A`) and blanks the 25 group names in EEPROM. [high]
- **`0xFFF506C5`** `rpt_list_session_init` (`sub_FFF506C5`) — Start-up: builds the repeater order and counts (`sub_FFF58C34`) and clears the list work flags. [high]
- **`0xFFF506CC`** `rpt_ram_to_eeprom_record` (`sub_FFF506CC`) — Converts the 63-byte edit record `r2` to the 52-byte EEPROM record `r1`: packs the call sign, clears flag b4 and drops the gateway call and group, which are kept elsewhere. [high]
- **`0xFFF5071A`** `rpt_eeprom_to_ram_record` (`sub_FFF5071A`) — The reverse conversion, unpacking the call sign to 8 characters. [high]
- **`0xFFF50768`** `rpt_record_access` (`sub_FFF50768`) — Reads or writes one field of repeater `index` (0-899). Parameter block: +0 queued, +1 return value, +2 write, +4 field, +8 index (u16), +0xC buffer. Fields: 0 whole record at 0xB6CB + n*52 together with its USE(FROM) bit in the bit map 0xCED3, 1 name (16), 3 gateway call (7 packed at 0x16D9B + n*7), 6 sub name (8), and read only 7 flag byte, 8 frequency. [high]
- **`0xFFF50928`** `rpt_freq_unusable` (`sub_FFF50928`) — Returns 1 if frequency `r1` cannot be received here (range attribute b7 from 0xFFF0E540) or is no valid repeater frequency (`repeater_frequency_valid` `0xFFF591FD`). [high]
- **`0xFFF50945`** `rpt_group_name_read` (`sub_FFF50945`) — Reads the 16-character name of repeater group `r2` (0-24) from EEPROM 0x18637 + n*16; returns the I2C EEPROM error flag (0 on success). [high]
- **`0xFFF50960`** `rpt_group_name_write` (`sub_FFF50960`) — Writes the 16-character name of repeater group `r2` to EEPROM; returns the I2C EEPROM error flag (0 on success). [high]
- **`0xFFF5097B`** `rpt_list_flags_clear` (`sub_FFF5097B`) — Clears the "stored, waiting for the worker" flags 0xDB1 b7-b6 and the duplicate check state 0xEAEC. [high]
- **`0xFFF50991`** `rpt_group_list_open` (`sub_FFF50991`) — Opens the group list for purpose `r1` (0xDB0: 0 browse, 1 choose FROM, 2 gateway CQ for TO, 3 UR via repeater): selects the initial group (`sub_FFF518BD`), resets the repeater cursor and counts the groups to show. [high]
- **`0xFFF509AB`** `rpt_group_page_load` (`sub_FFF509AB`) — Loads the group page that starts at list row `r1`: row to group, four row numbers at 0xD68, then the page texts. [high]
- **`0xFFF509BE`** `rpt_list_open_group` (`sub_FFF509BE`) — Makes `r1` the current group (0xCC4) and opens its repeater list. [high]
- **`0xFFF509CB`** `rpt_list_page_load` (`sub_FFF509CB`) — Loads the repeater page that starts at list row `r1`. [high]
- **`0xFFF509DE`** `rpt_edit_open_load` (`sub_FFF509DE`) — Loads the selected repeater into the edit record 0xD70 and falls through to `rpt_edit_shadows`. [high]
- **`0xFFF509E1`** `rpt_edit_shadows` (`sub_FFF509E1`) — Copies fields of the edit record to the variables that the settings engine edits: UTC offset in 5-minute steps 0x36B0 (0x7FFF = none), group 0xD92B, USE(FROM) 0xD92C, DUP 0xD92D, position kind 0xD92E. [high]
- **`0xFFF50A3E`** `rpt_dup_check_cancel` (`sub_FFF50A3E`) — Clears 0xEAEC, so an outstanding duplicate search is ignored. [high]
- **`0xFFF50A76`** `rpt_edit_is_simplex` (`sub_FFF50A76`) — Returns 1 if the edit record is a simplex entry: blank call sign, DUP off and a frequency set. Such entries need no call sign and no duplicate check. Test code at 0xFFF50A48. [high]
- **`0xFFF50A7E`** `rpt_add_yes` (`sub_FFF50A7E`) — YES callback of window 9 "Add write?": refuses with beep 2 if the call sign is blank and the entry is not simplex; else adds the entry, beep 3, and leaves the editor. [high]
- **`0xFFF50AA5`** `rpt_overwrite_yes` (`sub_FFF50AA5`) — YES callback of window 0x0A "Overwrite?": the same test, then overwrites the current entry. [high]
- **`0xFFF50ACC`** `rpt_overwrite_check` (`sub_FFF50ACC`) — First step of Overwrite. Simplex entry: window 0x0A at once. Blank call: window 0x0D "Please set Call Sign." and return 1. Otherwise starts the duplicate search, 0xEAEC = 2. The window number goes to 0x8D61, the beep to *`r1`. [high]
- **`0xFFF50B24`** `rpt_overwrite_dup_result` (`sub_FFF50B24`) — Handles the search result for Overwrite: no match, or a match with this same entry, leads to question 0x0A; any other match gives notice 2 "Duplicate Call Sign.". If the key was already evaluated (0x8D61 = 0x5E) the window is opened here, else only its number is left in 0x8D61. [high]
- **`0xFFF50B97`** `rpt_name_searches_restart` (`sub_FFF50B97`) — After any change of the repeater list restarts the name searches of UR, R1, R2 and both transmit histories. [high]
- **`0xFFF50BAB`** `rpt_overwrite_store` (`sub_FFF50BAB`) — Hands the edit record to the worker (`sub_FFF5901C`, insert = 0) for the current list position, sets 0xDB1 b6 and restarts the name searches. [high]
- **`0xFFF50BD4`** `rpt_overwrite_done` (`sub_FFF50BD4`) — After the worker finished an overwrite: if the entry went to another group, the cursor goes to the last entry there; then refreshes the page behind. [high]
- **`0xFFF50BFB`** `rpt_add_check` (`sub_FFF50BFB`) — First step of Add Write: list full (900) → window 3, simplex → window 9, blank call → window 0x0D, else duplicate search with 0xEAEC = 1. Window number to 0x8D61, beep to *`r1`. Returns 1 (beep 2) for a full list or a blank call, else 0. [high]
- **`0xFFF50C65`** `rpt_add_dup_result` (`sub_FFF50C65`) — Handles the search result for Add Write: only "not found" leads to question 9, any match gives notice 2. [high]
- **`0xFFF50CA6`** `rpt_add_store` (`sub_FFF50CA6`) — Inserts the edit record behind the current position (`sub_FFF5901C`, insert = 1), sets 0xDB1 b7 and restarts the name searches. [high]
- **`0xFFF50CD1`** `rpt_add_done` (`sub_FFF50CD1`) — After the worker finished an insertion: moves group and cursor to the new entry, limited to the last entry of the group, and refreshes. [high]
- **`0xFFF50D15`** `rpt_store_done_service` (`sub_FFF50D15`) — Called when a list job of the worker task has ended; runs the "add done" or "overwrite done" step for the flags in 0xDB1. [high]
- **`0xFFF50D34`** `rpt_edit_return` (`sub_FFF50D34`) — Refresh after an entry was stored, depending on where the editor was opened: list page 0x8E is rebuilt; for purposes 1 and 2 the page is left if the new entry cannot be used there; from the RX history (7) the four call names are searched again; from the TX history (9) its list is marked busy. Finally tells the DR code about the entry (`sub_FFF4D2B3`). [high]
- **`0xFFF50E1C`** `rpt_delete_current` (`sub_FFF50E1C`) — Deletes the current repeater (`sub_FFF59035`), closes the detail page if open, moves the cursor back when it was the last one and, for purposes 1 and 2, further back to an entry that is allowed; when no entry is left to show, it goes back to the group list, but stays in the empty list when browsing (purpose 0). [high]
- **`0xFFF50ED5`** `rpt_move_finish` (`sub_FFF50ED5`) — Ends a move: limits the target to the group end, moves entry 0xCCE to position 0xCC6 with `sub_FFF59139` and reloads the list. [high]
- **`0xFFF50F09`** `rpt_use_toggle` (`sub_FFF50F09`) — Quick-menu item SKIP: inverts USE(FROM) of the current entry if it may be used at all (`sub_FFF58D4D`); returns beep 1, else 2. [high]
- **`0xFFF50F43`** `rpt_use_set_group` (`sub_FFF50F43`) — SKIP All ON (0) / OFF (1): writes USE(FROM) of the whole current group and redraws the page. Returns 0 for "ON", otherwise the result of `sub_FFF58CD1`. [high]
- **`0xFFF510EB`** `rpt_quick_menu_mask` (`sub_FFF510EB`) — Returns the 13-bit "item hidden" mask of quick menu 8 for page class `r1` from table 0xFFF8D35A, with the three unused low bits set. [high]
- **`0xFFF510FC`** `rpt_quick_menu_id` (`sub_FFF510FC`) — Returns 8 (repeater list quick menu) if the page has at least one item and the list was not opened for purpose 3, else 0. The filter for single rows is the tail chunk 0xFFF50F74. [high]
- **`0xFFF51119`** `rpt_group_name_edit` (`sub_FFF51119`) — Opens the text editor (field 0x0C, 16 characters) on the name of the current group, taken from the page copy at 0xCD4. [high]
- **`0xFFF51161`** `rpt_group_name_ok` (`sub_FFF51161`) — OK callback: stores the group name in the page copy and in EEPROM, beep 4. [high]
- **`0xFFF511AB`** `rpt_new_entry` (`sub_FFF511AB`) — Item Add: with argument 0 only tests for free space; with 1 clears the edit record, presets the current group, keeps a copy at 0xEAAD, marks it new (0xCCC) and opens REPEATER LIST EDIT (screen 0xA9). A full list shows window 3 and returns 1. [high]
- **`0xFFF51217`** `rpt_new_entry_preset` (`sub_FFF51217`) — Opens the same editor with a call sign, gateway call and frequency already filled in; offset and duplex direction are the regional defaults of the band. `r4` is the purpose (7 or 8 from the RX history or call display, 9 from the TX history). The list position is set to 900, the end. [high]
- **`0xFFF512AF`** `rpt_edit_entry` (`sub_FFF512AF`) — Item Edit: loads the current entry, keeps the comparison copy and opens screen 0xA9 as "not new". [high]
- **`0xFFF512D3`** `rpt_edit_call_blank` (`sub_FFF512D3`) — Returns 1 if the call sign (`r1` = 0, 0xD92) or the gateway call (1, 0xD9A) of the edit record is blank. [high]
- **`0xFFF512F7`** `rpt_move_start` (`sub_FFF512F7`) — Starts a move: remembers the current position 0xCC6 in 0xCCE, redraws (`sub_FFF51D49`), presets the dial for row selection (`sub_FFF14587(1)`) and returns the result of `dr_validate_if_active(0)` (`0xFFF4C9CA`). [high]
- **`0xFFF51322`** `rpt_edit_changed` (`sub_FFF51322`) — Returns 1 if the 63-byte edit record differs from the copy made at opening; decides if "Cancel edit?" is asked. [high]
- **`0xFFF5133B`** `rpt_freq_edit_clear` (`sub_FFF5133B`) — Takes no arguments; calls 0xFFF16CF0(1) on screen 0xB2 or 0xFFF16CF0(0) on screen 0xB3 to clear the digits of the open number editor, doing nothing elsewhere. Quick-menu item "Frequency Clear". [high]
- **`0xFFF51355`** `rpt_utc_offset_clear` (`sub_FFF51355`) — Quick-menu item Clear: sets the UTC offset to "none" (0x7FFF) in the setting copy 0x36B0 and, through 0xFFF517F9, in the edit record. [high]
- **`0xFFF51364`** `rpt_dup_check_active` (`sub_FFF51364`) — Returns 1 while 0xEAEC is not 0. [high]
- **`0xFFF51372`** `rpt_in_use_notice` (`sub_FFF51372`) — Shows window 0x0E "Memory is used in DR mode." when the entry must not be edited or deleted. [high]
- **`0xFFF5137C`** `rpt_dup_check_poll` (`sub_FFF5137C`) — Main-loop poll: on screen 0xA9 with a check outstanding, waits for search result 0x3E3C and passes it to the Add or Overwrite handler. [high]
- **`0xFFF513B9`** `rpt_page_class` (`sub_FFF513B9`) — Returns the class of the present screen (0xC0D9) for the repeater quick menu; same table as `rpt_page_class_of`. [high]
- **`0xFFF513C1`** `rpt_page_class_of` (`sub_FFF513C1`) — Maps and returns the class of a screen number: 87/98/9D/A6 group lists = 1, 8E list = 2, A4 move = 3, 91-94 detail pages = 4, 95 detail = 5, A9 edit = 6, AE, AF, B0, B1 = 7-0x0A, B2 = 0x0D, B3 = 0x0F, B4 = 0x11, B5 = 0x12, others 0. [high]
- **`0xFFF51462`** `rpt_list_purpose` (`sub_FFF51462`) — Returns 0xDB0, the purpose for which the list or detail page was opened. [high]
- **`0xFFF5146C`** `rpt_cur_group` (`sub_FFF5146C`) — Returns 0xCC4, the current group 0-24. [high]
- **`0xFFF51475`** `rpt_visible_group_count` (`sub_FFF51475`) — Returns 0xCD0, the number of groups that the list shows. [high]
- **`0xFFF5147E`** `rpt_cur_index_in_group` (`sub_FFF5147E`) — Returns 0xCC6, the cursor position inside the group. [high]
- **`0xFFF51487`** `rpt_select_row` (`sub_FFF51487`) — Makes the entry in visible row `r1` the current one: row value at 0xD68 minus the group start 0xCC8. [high]
- **`0xFFF5149F`** `rpt_visible_count` (`sub_FFF5149F`) — Returns 0xCD2, the number of rows in the repeater list. [high]
- **`0xFFF514A8`** `rpt_call_read` (`sub_FFF514A8`) — Forward to `sub_FFF58EA6`: call sign of repeater `r2` to `r1`. [high]
- **`0xFFF514AE`** `rpt_edit_is_new` (`sub_FFF514AE`) — Returns 0xCCC, 1 when the editor holds a new entry (no Overwrite row). [high]
- **`0xFFF514B7`** `rpt_edit_use_from` (`sub_FFF514B7`) — Returns the USE(FROM) flag of the edit record, 0xD79. [high]
- **`0xFFF514C1`** `rpt_edit_position_kind` (`sub_FFF514C1`) — Returns bits 3-2 of 0xD78 (`(0xD78 & 0x0F) >> 2`), the position kind (0 none, 1 approximate, 2 exact). [high]
- **`0xFFF514D1`** `rpt_name_edit` (`sub_FFF514D1`) — Opens the text editor (field 4, 16 characters) on the repeater name 0xD7A. [high]
- **`0xFFF514F1`** `rpt_sub_name_edit` (`sub_FFF514F1`) — Opens the text editor (field 5, 8 characters) on the sub name 0xD8A. [high]
- **`0xFFF51510`** `rpt_call_edit` (`sub_FFF51510`) — Opens the call sign editor (field 6, 8 characters, character class 3) on 0xD92. [high]
- **`0xFFF5152F`** `rpt_gateway_edit` (`sub_FFF5152F`) — Opens the call sign editor (field 7) on the gateway call 0xD9A. [high]
- **`0xFFF5154E`** `rpt_freq_edit_check` (`sub_FFF5154E`) — Check callback of the frequency editor: returns 1 (beep 2) if the first digit is above 1, the text cannot be converted or `sub_FFF591FD` refuses the frequency; zero is allowed. [high]
- **`0xFFF51590`** `rpt_freq_edit_ok` (`sub_FFF51590`) — OK callback: stores the frequency. If the band differs from the old one (`sub_FFF591D5`), offset and duplex direction are set to the regional defaults of the new band; an empty frequency clears both. [high]
- **`0xFFF51614`** `rpt_freq_edit` (`sub_FFF51614`) — Opens the number editor (field 8, 10 digits) with the frequency 0xD70, leading zeros shown as spaces. [high]
- **`0xFFF51680`** `rpt_offset_edit_check` (`sub_FFF51680`) — Check callback of the offset editor: refuses offsets above the limit from `sub_FFF3F409`, which depends on the band (band number above 2 or not). [high]
- **`0xFFF516BA`** `rpt_offset_edit_ok` (`sub_FFF516BA`) — OK callback: stores the converted offset in 0xD74. [high]
- **`0xFFF516D3`** `rpt_offset_edit` (`sub_FFF516D3`) — Opens the number editor (field 9, 6 digits) with the duplex offset 0xD74. [high]
- **`0xFFF51715`** `rpt_latitude_ok` (`sub_FFF51715`) — OK callback: converts the typed latitude and N/S letter with 0xFFF2DAAE and stores it in 0xDA2. [high]
- **`0xFFF5173F`** `rpt_latitude_edit` (`sub_FFF5173F`) — Opens the coordinate editor (field 0x0A, format from setting 0xC34D) with latitude 0xDA2. [high]
- **`0xFFF51787`** `rpt_longitude_ok` (`sub_FFF51787`) — OK callback: converts the typed longitude with E/W and stores it in 0xDA6. [high]
- **`0xFFF517B1`** `rpt_longitude_edit` (`sub_FFF517B1`) — Opens the coordinate editor (field 0x0B) with longitude 0xDA6. [high]
- **`0xFFF5185C`** `rpt_group_page_names` (`sub_FFF5185C`) — For the four visible groups (0xD68) reads the names to 0xCD4 and sets the byte at 0xD44: 1 if the group is empty or has at least one repeater with USE(FROM) on, 0 if all are skipped. [high]
- **`0xFFF518BD`** `rpt_initial_group` (`sub_FFF518BD`) — Group to show first: purpose 1 = group of the FROM repeater, 2 = group of the TO gateway, 3 = group of the repeater found for the UR call, or else the first group with a gateway; otherwise group 0. [high]
- **`0xFFF5192B`** `rpt_group_rows_fill` (`sub_FFF5192B`) — Fills the four row values at `r1` with the page that contains group `r2`, skipping groups that do not fit the purpose; rows past group 24 get 0xFF. [high]
- **`0xFFF51988`** `rpt_group_to_row` (`sub_FFF51988`) — Converts a group number to and returns its row in the filtered group list by counting usable groups below it. [high]
- **`0xFFF519D5`** `rpt_row_to_group` (`sub_FFF519D5`) — Converts a list row back to and returns the group number. [high]
- **`0xFFF51A23`** `rpt_group_page_build` (`sub_FFF51A23`) — Counts the groups shown for the purpose (0xCD0; 25 when browsing), fills the page around the current group and copies it to the row workspace: numbers 0x8FC, names 0x904, "all skipped" marks 0x964. [high]
- **`0xFFF51A56`** `rpt_group_page_refresh` (`sub_FFF51A56`) — Re-reads names and marks for the rows already chosen and copies them to the workspace (second half of the function above). [high]
- **`0xFFF51ABD`** `rpt_rows_read` (`sub_FFF51ABD`) — Reads the four visible repeaters: name to 0xCD4, call sign to 0xD14, sub name to 0xD48, frequency to 0xD34 (only for entries without a call sign, else 0), USE(FROM) to 0xD44. [high]
- **`0xFFF51B28`** `rpt_initial_index` (`sub_FFF51B28`) — Cursor position when a group is opened: the FROM repeater, the TO gateway or the repeater found for UR if it lies in this group, else the first usable one; result relative to group start `r1`. [high]
- **`0xFFF51BA8`** `rpt_rows_fill` (`sub_FFF51BA8`) — Fills the four row values at `r1` with the page that contains index `r2`, taking only entries allowed for the purpose; 0xFFFF past the group end. [high]
- **`0xFFF51C15`** `rpt_index_to_row` (`sub_FFF51C15`) — Converts an index inside the group to and returns the row of the filtered list. [high]
- **`0xFFF51C67`** `rpt_row_to_index` (`sub_FFF51C67`) — Converts a filtered list row to and returns the index inside the group. [high]
- **`0xFFF51CB3`** `rpt_list_load_group` (`sub_FFF51CB3`) — Loads the list of the current group: start 0xCC8, size 0xCCA, visible count 0xCD2; with `r1` not 0 also the start cursor. Then reads the page and copies it to the workspace (0x8FC numbers, 0x904 names, 0x944 calls, 0x964 frequencies, 0x978 sub names, 0x974 "USE on"). [high]
- **`0xFFF51D49`** `rpt_page_redraw` (`sub_FFF51D49`) — Re-reads the four visible repeaters and copies them to the row workspace, without changing cursor or count. [high]
- **`0xFFF51DE2`** `rpt_detail_load` (`sub_FFF51DE2`) — Loads the record of the detail page by purpose 0xDB0: 4 and 5 = DR FROM/TO (`sub_FFF4D816`, `sub_FFF4D7B3`), 6 = near repeater (`sub_FFF4C909`), 0x0A = TX history entry, else the current list entry. Then starts the distance calculation to its position, or cancels it when there is no position or the call sign is blank; near repeaters bring their own distance. [high]
- **`0xFFF51E7A`** `rpt_detail_fields` (`sub_FFF51E7A`) — Prepares the detail page: name, sub name, call, group, frequency, duplex, distance and direction, and local time at the repeater. Kind byte 0x931: 2 = "near" (distance 0, or below 5 km for a position marked approximate), 1 = exact value, 0 = unknown. Local time = clock - own UTC offset + repeater UTC offset; without an entered offset it is estimated from the longitude; 0x9999 = no time. [high]
- **`0xFFF51FE4`** `utc_offset_from_longitude` (`sub_FFF51FE4`) — Estimates and returns a UTC offset in minutes from the longitude: steps of 60 minutes per 15 degrees with borders at 7.5 degrees, up to 12 h, negative for 'W'. [high]
- **`0xFFF52032`** `rpt_edit_fields` (`sub_FFF52032`) — Prepares REPEATER LIST EDIT: name, sub name, call, gateway call, group with name, frequency, offset, latitude and longitude in the set format, and UTC offset as `+hh:mm` or `--:--`. If USE(FROM) is on, latitude and longitude take other rows of the workspace. [high]
- **`0xFFF521EF`** `rpt_current_load` (`sub_FFF521EF`) — Reads the current entry into the edit record 0xD70 and its group name to 0xD04; 0xDAF = 1 if it already has a gateway call. [high]
- **`0xFFF52222`** `rpt_name_ok` (`sub_FFF52222`) — OK callback of the name editor: 16 characters to 0xD7A. [high]
- **`0xFFF5223B`** `rpt_sub_name_ok` (`sub_FFF5223B`) — OK callback of the sub name editor: 8 characters to 0xD8A. [high]
- **`0xFFF52253`** `rpt_call_ok` (`sub_FFF52253`) — OK callback of the call editor: stores the call and, as long as the user did not enter a gateway call, fills it with the first seven characters plus 'G'. [high]
- **`0xFFF5229A`** `rpt_gateway_ok` (`sub_FFF5229A`) — OK callback of the gateway editor: stores the call and, if it is not blank, stops the automatic filling (0xDAF = 1). [high]
- **`0xFFF522D2`** `rpt_list_has_space` (`sub_FFF522D2`) — Returns 1 while fewer than 900 repeaters are stored. [high]
- **`0xFFF522DE`** `rpt_current_in_use` (`sub_FFF522DE`) — Returns 1 if DR mode is active (`sub_FFF2B2D0`) and the current entry is its FROM repeater or its TO gateway repeater; such entries cannot be edited or deleted. [high]
- **`0xFFF52319`** `rpt_import_save_use` (`sub_FFF52319`) — Before a repeater list import: saves the USE(FROM) bit map (113 bytes to 0xEAED) and the order table 0xC799 (900 words) so that skip settings can be kept. [high]
- **`0xFFF52343`** `rpt_import_restore_use_by_freq` (`sub_FFF52343`) — For an imported entry without call sign: finds the old entry with the same frequency and copies its USE(FROM) bit to index `r2`. [high]
- **`0xFFF523B2`** `rpt_import_restore_use_by_call` (`sub_FFF523B2`) — The same by packed call sign, comparing 4 + 3 bytes. [high]
- **`0xFFF52433`** `rpt_import_validate` (`sub_FFF52433`) — Checks all imported entries (count from `sub_FFF58C5C`): a frequency outside the repeater bands is set to 0 if the entry has a call sign; an entry without call is removed if its frequency is outside the bands (0 is accepted) or a duplex direction is set. With `r1` set also restores the skip settings and writes the bit map to EEPROM 0x1D97C. Returns 1 if anything had to be changed. [high]
- **`0xFFF52546`** `rpt_cursor_apply` (`sub_FFF52546`) — Before a quick menu opens: takes group (screens 87, 98, 9D, A6) or entry (8E) under the touched row 0x3420 as current. [high]
- **`0xFFF53033`** `txhist_init` (`sub_FFF53033`) — Start-up: clears the current index, count and busy flag of the TX history page. [high]
- **`0xFFF53046`** `txhist_page_open` (`sub_FFF53046`) — Opens the TX history page with cursor `r1`, count `r2` and kind `r3` (0xEB62: 0 access repeaters, 1 or 2 called stations), counts hidden entries and loads the first rows. [high]
- **`0xFFF53078`** `txhist_page_load` (`sub_FFF53078`) — Loads the four rows starting at list row `r1`. [high]
- **`0xFFF5308B`** `txhist_quick_menu_id` (`sub_FFF5308B`) — Returns quick menu 0x0A, or 0 while the page is busy. The row filter for that menu is the tail chunk 0xFFF5309A. [high]
- **`0xFFF53106`** `txhist_shows_called` (`sub_FFF53106`) — Returns 1 if the page shows called stations (kind not 0). [high]
- **`0xFFF5310F`** `txhist_delete_current` (`sub_FFF5310F`) — Deletes the current entry from the matching list (`sub_FFF4D466` or `sub_FFF4D5AA`), moves the cursor to its neighbour or leaves the page when it was the last one, and sets the busy flag until the names are resolved again. [high]
- **`0xFFF53180`** `txhist_delete_all` (`sub_FFF53180`) — Empties the shown list (`sub_FFF4D470` or `sub_FFF4D5B4`) and leaves the page. [high]
- **`0xFFF53198`** `txhist_kind` (`sub_FFF53198`) — Returns the list kind 0xEB62 of the TX history page: 0 access repeaters, 1 called stations for TO, 2 called stations for UR. [high]
- **`0xFFF531A1`** `txhist_visible_count` (`sub_FFF531A1`) — Returns the number of entries minus the hidden ones. [high]
- **`0xFFF531AF`** `txhist_cur_index` (`sub_FFF531AF`) — Returns 0xEBE7, the index of the current TX history entry. [high]
- **`0xFFF531B9`** `txhist_rows_to_display` (`sub_FFF531B9`) — Copies names, calls and sub names of the four rows to the row workspace and marks all rows as usable. [high]
- **`0xFFF53209`** `txhist_repeater_load` (`sub_FFF53209`) — For the detail page: loads the repeater list entry that belongs to the current history entry (`sub_FFF4D3C2`), if there is one, into record `r1`. [high]
- **`0xFFF5322B`** `txhist_busy` (`sub_FFF5322B`) — Returns 1 while the page waits for name searches (0xEBEA b7). [high]
- **`0xFFF53238`** `txhist_busy_service` (`sub_FFF53238`) — Main-loop service: when all names are resolved clears the busy flag, closes a still open "Delete?" window (id 5), reloads the rows and redraws. [high]
- **`0xFFF5329A`** `txhist_name_missing` (`sub_FFF5329A`) — Returns 1 while the search for the current called station has not ended (`sub_FFF4D48E` = 0). [high]
- **`0xFFF532AD`** `txhist_add_to_your` (`sub_FFF532AD`) — Quick-menu item "add to Your call sign memory": with `r1` = 0 only tests, with 1 opens the call sign editor preset with the call; returns 1 if possible/opened, 2 if refused (window 3 when full, window 2 when already stored). [high]
- **`0xFFF53336`** `txhist_add_to_repeater` (`sub_FFF53336`) — Quick-menu item "add to repeater list": the same test and action (returns 1 if possible/opened, 2 if refused); opens the repeater editor with the call without its area prefix and a gateway call ending in 'G' (purpose 9). [high]
- **`0xFFF533B5`** `txhist_set_busy` (`sub_FFF533B5`) — Sets the busy flag 0xEBEA b7 after a list change. [high]
- **`0xFFF533BF`** `txhist_rows_read` (`sub_FFF533BF`) — Reads name, call and sub name of the four rows (0xEB63) from the access repeater functions (0xFFF4D3E5, 0xFFF4D411, 0xFFF4D43C) or the called station functions (0xFFF4D50E, 0xFFF4D54B, 0xFFF4D576). [high]
- **`0xFFF53466`** `txhist_names_pending` (`sub_FFF53466`) — Returns whether name searches of list kind `r1` are still open (`sub_FFF4D381` or `sub_FFF4D474`). [high]
- **`0xFFF53473`** `txhist_rows_fill` (`sub_FFF53473`) — Fills the four row values with the page containing index `r2`, skipping hidden entries; 0xFF past the end. [high]
- **`0xFFF534B4`** `txhist_index_to_row` (`sub_FFF534B4`) — Converts an entry index to and returns the row of the shown list. [high]
- **`0xFFF534D8`** `txhist_row_to_index` (`sub_FFF534D8`) — Converts a list row to and returns the entry index. [high]
- **`0xFFF53500`** `txhist_count_hidden` (`sub_FFF53500`) — Counts entries that are not shown and stores the number in 0xEBE9. [high]
- **`0xFFF53526`** `txhist_entry_shown` (`sub_FFF53526`) — Returns 1 if entry `r1` is shown: for access repeaters (`0xEB62 == 0`) when `tx_from_history_usable` (`0xFFF4D399`) accepts it, and for called stations when `(r1 & 0xFF) < 0xEBE7` (within the list count). [high]
- **`0xFFF5358B`** `txhist_cursor_apply` (`sub_FFF5358B`) — Before a quick menu opens on screens 0x8A, 0x9B or 0x9F: takes the entry in the touched row as current. [high]
- **`0xFFF535BD`** `your_list_load_defaults` (`sub_FFF535BD`) — Reset step for the call sign memory, forward to `sub_FFF5ACDF`. [high]
- **`0xFFF535C1`** `your_list_session_init` (`sub_FFF535C1`) — Start-up: loads the call sign memory into RAM (`sub_FFF5ACEE`) and clears the duplicate check state 0xF1E5. [high]
- **`0xFFF535CF`** `your_list_open` (`sub_FFF535CF`) — Opens the call sign list with cursor `r1`, filter `r2` (0xF1E1; skips entries refused by `sub_FFF5AEE3`) and purpose `r3` (0xF1E0), counts the visible entries and loads the first rows. [high]
- **`0xFFF5361D`** `your_list_page_load` (`sub_FFF5361D`) — Loads the four rows starting at list row `r1`. [high]
- **`0xFFF53630`** `your_dup_check_cancel` (`sub_FFF53630`) — Clears 0xF1E5, dropping an outstanding duplicate search. [high]
- **`0xFFF5363A`** `your_add_yes` (`sub_FFF5363A`) — YES callback of window 9 for the call sign memory: beep 2 if the call is blank, else inserts the entry, beep 3, and leaves the editor. [high]
- **`0xFFF53658`** `your_overwrite_yes` (`sub_FFF53658`) — YES callback of window 0x0A: overwrites the current call sign entry in the same manner. [high]
- **`0xFFF53676`** `your_overwrite_check` (`sub_FFF53676`) — First step of Overwrite: a blank call gives window 0x0D and returns 1, otherwise the duplicate search for 0xF1C6 starts with 0xF1E5 = 2. [high]
- **`0xFFF536AF`** `your_overwrite_dup_result` (`sub_FFF536AF`) — Search result for Overwrite: "not found" or the same entry gives question 0x0A, any other match notice 2. [high]
- **`0xFFF53710`** `your_overwrite_store` (`sub_FFF53710`) — Stores the edited entry at the current position, reloads count and rows, tells the DR code (`sub_FFF4D2AB`, `sub_FFF4D2B3` type 2) and leaves the list if the entry is no longer visible under the filter. [high]
- **`0xFFF53762`** `your_add_check` (`sub_FFF53762`) — First step of Add Write: full memory (200) → window 3, blank call → window 0x0D, else duplicate search with 0xF1E5 = 1. Returns 1 for a full memory or blank call, else 0. [high]
- **`0xFFF537AD`** `your_add_dup_result` (`sub_FFF537AD`) — Search result for Add Write: "not found" gives question 9, a match notice 2. [high]
- **`0xFFF537EE`** `your_add_store` (`sub_FFF537EE`) — Inserts an entry behind the cursor: shifts the order table 0xCF44, takes the first free slot from the bit map 0xF165, stores call and name and marks the slot used. Then refreshes what is behind the editor by purpose 0xF1E0: 3 = RX history call names, 5 = RX>CS list, 6 = TX history. [high]
- **`0xFFF5394C`** `your_name_searches_restart` (`sub_FFF5394C`) — After a change of the call sign memory restarts the searches of both TX histories and the set UR call. [high]
- **`0xFFF53958`** `your_delete_current` (`sub_FFF53958`) — Deletes the current entry: frees its slot, closes the gap in the order table (0xFF at the end), corrects the cursor, closes the detail page 0x96 and informs the DR code (`sub_FFF4D2A5`). [high]
- **`0xFFF53A1D`** `your_order_move` (`sub_FFF53A1D`) — Moves the order table entry `r1` before position `r2` (limited to the count) and returns the new position; restarts the name searches and tells the DR code the old and new index. [high]
- **`0xFFF53AA8`** `your_move_finish` (`sub_FFF53AA8`) — Ends a move from 0xF1C4 to the cursor position and reloads the rows. [high]
- **`0xFFF53B57`** `your_quick_menu_mask` (`sub_FFF53B57`) — Returns the "item hidden" mask of quick menu 7 for page class `r1` from the high bytes at 0xFFF8D382, unused low bits set. [high]
- **`0xFFF53B67`** `your_quick_menu_id` (`sub_FFF53B67`) — Returns 7 (call sign memory quick menu) if at least one item is allowed on the present page, else 0. Row filter: tail chunk 0xFFF53ACE. [high]
- **`0xFFF53B7C`** `your_new_entry` (`sub_FFF53B7C`) — Item Add: tests for space (`r1` = 0) or prepares a blank new entry (call 0xF1C6, name 0xF1CE, new flag 0xF1DF b7); a full memory gives window 3 and returns 1. [high]
- **`0xFFF53BCF`** `your_new_entry_preset` (`sub_FFF53BCF`) — Opens the call sign editor (screen 0xA8) with call `r1` filled in; `r2` is the return-screen purpose (3 or 4 received call, 5 RX>CS, 6 TX history). New entries go to the end. [high]
- **`0xFFF53C1C`** `your_edit_entry` (`sub_FFF53C1C`) — Item Edit: loads call and name of the current entry and marks it as not new. [high]
- **`0xFFF53C7A`** `your_detail_load` (`sub_FFF53C7A`) — Loads call and name of the current entry for the detail page 0x96, without touching the edit flags. [high]
- **`0xFFF53CC9`** `your_edit_call_blank` (`sub_FFF53CC9`) — Returns 1 if the edited call 0xF1C6 is blank. [high]
- **`0xFFF53CE1`** `your_move_start` (`sub_FFF53CE1`) — Starts a move: remembers the current position 0xF17F in 0xF1C4, reloads the rows (`sub_FFF53FC6`), presets the dial for row selection (`sub_FFF14587(1)`) and returns the result of `dr_validate_if_active(0)` (`0xFFF4C9CA`). [high]
- **`0xFFF53CF9`** `your_edit_changed` (`sub_FFF53CF9`) — Returns 1 if call or name differ from the stored entry, or for a new entry from blank; decides if "Cancel edit?" is asked. [high]
- **`0xFFF53DA1`** `your_dup_check_active` (`sub_FFF53DA1`) — Returns 1 while 0xF1E5 is not 0. [high]
- **`0xFFF53DAF`** `your_in_use_notice` (`sub_FFF53DAF`) — Shows window 0x0E when the call sign entry is used in DR mode. [high]
- **`0xFFF53DB9`** `your_dup_check_poll` (`sub_FFF53DB9`) — Main-loop poll on screen 0xA8: passes search result 0x3E40 to the Add or Overwrite handler. [high]
- **`0xFFF53DF6`** `your_rows_to_display` (`sub_FFF53DF6`) — Copies the four names to workspace 0x904 and unpacks the four calls to 0x944, spaces for empty rows. [high]
- **`0xFFF53E4D`** `your_page_class` (`sub_FFF53E4D`) — Returns the class of the present screen for the call sign quick menu; same table as the next function. [high]
- **`0xFFF53E55`** `your_page_class_of` (`sub_FFF53E55`) — Maps and returns the class of a screen number: 88, 99, A7 lists = 1, A3 move = 2, 96 detail = 3, A8 edit = 4, AC = 5, AD = 6, others 0. [high]
- **`0xFFF53E99`** `your_list_purpose` (`sub_FFF53E99`) — Returns 0xF1E0 (0 browse, 1 DR destination, 2 UR, others see `your_new_entry_preset`). [high]
- **`0xFFF53EA4`** `your_cur_index` (`sub_FFF53EA4`) — Returns 0xF17F, the current position in the call sign list. [high]
- **`0xFFF53EAF`** `your_select_row` (`sub_FFF53EAF`) — Makes the entry in visible row `r1` (0xF1C0) the current one. [high]
- **`0xFFF53EC5`** `your_visible_count` (`sub_FFF53EC5`) — Returns 0xF1C5, the number of rows in the call sign list. [high]
- **`0xFFF53ED0`** `your_edit_is_new` (`sub_FFF53ED0`) — Returns 1 when the call sign editor holds a new entry (0xF1DF b7). [high]
- **`0xFFF53EE0`** `your_name_edit` (`sub_FFF53EE0`) — Opens the text editor (field 0x0D, 16 characters) on the name 0xF1CE. [high]
- **`0xFFF53F00`** `your_call_edit` (`sub_FFF53F00`) — Opens the call sign editor (field 0x0E, class 3) on 0xF1C6. [high]
- **`0xFFF53F1F`** `your_name_ok` (`sub_FFF53F1F`) — OK callback: copies the 16 typed characters to 0xF1CE, beep 4. [high]
- **`0xFFF53F38`** `your_call_ok` (`sub_FFF53F38`) — OK callback: copies the 8 typed characters to 0xF1C6, beep 4. [high]
- **`0xFFF53F50`** `your_list_has_space` (`sub_FFF53F50`) — Returns 1 while fewer than 200 call signs are stored. [high]
- **`0xFFF53F5F`** `your_entry_store` (`sub_FFF53F5F`) — Writes the edited entry to the slot of the current position: packed call in RAM 0xEBED + n*7, call in EEPROM 0x1880F + n*8, name in EEPROM 0x18E4F + n*16; then restarts the name searches. [high]
- **`0xFFF53FC6`** `your_rows_read` (`sub_FFF53FC6`) — Reads the names of the four visible rows from EEPROM to 0xF180 and their numbers to 0x8FC. [high]
- **`0xFFF54024`** `your_rows_fill` (`sub_FFF54024`) — Fills the four row values with the page containing index `r2`, skipping entries hidden by the filter (`sub_FFF5AEB1`). [high]
- **`0xFFF5406F`** `your_index_to_row` (`sub_FFF5406F`) — Converts a list index to and returns the row of the filtered list. [high]
- **`0xFFF5409D`** `your_row_to_index` (`sub_FFF5409D`) — Converts a row of the filtered list to and returns the list index. [high]
- **`0xFFF540CC`** `your_edit_fields` (`sub_FFF540CC`) — Copies name and call of the edit record to the row workspace (0x904, 0x94C) for the detail and edit pages. [high]
- **`0xFFF540EE`** `your_cursor_apply` (`sub_FFF540EE`) — Before a quick menu opens on screens 0x88, 0x99 or 0xA7: takes the touched row as current entry. [high]
