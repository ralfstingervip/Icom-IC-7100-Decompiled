# Quick menu

The QUICK key opens a popup list whose content depends on the current screen: normal settings on the base screens, and actions such as Edit, Delete, Move or Add on list screens. The same engine also shows the second-level option lists (for example OFF / VSC ON), the DTMF memory list and the scan start menus. This file covers the engine, the row filters and all item callbacks.

## How it works

All menus and all items are rows of **one table at `0xFFF7FE00`** with 0x30 bytes per entry and 0x89 entries. Entries 01-10 (hex) are the lists that belong to screens. Entries 11-88 are the items. An item can itself be a popup list; then bit 7 of its byte +20 is set and it opens when it is selected.

| Offset | Meaning |
|---|---|
| +04, +05 | first and last row |
| +08 | function that returns the row the cursor starts on |
| +0C | select function of the item; writes a beep code (1 ok, 2 error, 3 double, 4 other) through its argument and returns 1 when handled (0 to let ENTER open its option list) |
| +10 | ENTER function of the list |
| +14 | refresh: fills the four visible rows |
| +18 | "is row n hidden?" |
| +1C | close function |
| +20 | bit 7: opens its own option list |
| +24, +28 | pointer to the cursor, pointer to the saved cursor |
| +2C, +2D | row style, touch layout |
| +2E | which events (XFC, TX) close the menu |
| +30 | list of item numbers |

Sequence for one selection:

1. The key code calls `quick_menu_select_row(n)`. This sets the cursor and calls the ENTER function, normally `quick_menu_enter`.
2. ENTER looks up the item number and calls its select function (+0C).
3. The select function only decides the beep and stores the real action with `quick_menu_defer(fn)`. If the item has an option list, `quick_menu_open_sub` is stored instead.
4. After the key has been handled, `quick_menu_run_deferred` runs the stored action. That action normally does the work and calls `quick_menu_close`.

That is why almost every item below exists as a pair: *item* (select function in the table) and *do* (deferred action). Destructive items first ask a question with `FFF10F6D(message, yes, no)`; the YES callback is the third function of such a group.

### Which menu opens where

`quick_menu_for_screen` returns menu 1 (or 2 in DR mode) for screens below 0x25. For the others the screen group `0x36A8` decides.

| Menu | Screen group | Items (hex) |
|---|---|---|
| 1 | base screens | 11 VSC, 12 Meter Type, 1D Multi-func. Meter OFF, 20 PRIO Watch, 23 Weather CH, 13 Weather Alert, 14/15 Name Display, 1E GPS Information, 1F GPS Position, 26 REC Start |
| 2 | base screens in DR mode | 16/17 Group Select, 29 Repeater Detail, 12, 1D, 20, 23, 13, 18 Display Type, 2A SKIP, 1E, 1F, 26 |
| 3 | near repeater list (screen 9E) | 2B Detail |
| 4 | call sign screen | 2C Edit, 2D Clear, 2E Add To RPT List, 2F Add To Your Memory |
| 5 | RX history | 1A RX>CS, 30 Name Display, 31 Call Sign Display, 19 Compass Direction, 32 Add To GPS Memory, 1B Add To RPT List, 1C Add To Your Memory, 33 Delete, 34 Delete All |
| 6 | GPS memory | 35 Detail, 36 Add, 37 Edit, 38 Edit Name, 39 Move, 3A Delete, 3B Delete All In Group, 3C Add Write, 3D Overwrite, 3E Default |
| 7 | Your call sign memory | 3F Add, 40 Edit, 41 Move, 42 Delete, 44 Add Write, 43 Overwrite |
| 8 | repeater list | 45 Edit Name, 46 SKIP, 2B Detail, 47 Add, 48 Edit, 49/4A SKIP All ON/OFF, 4B Move, 4C Delete, 4D Frequency Clear, 50 Add Write, 4F Overwrite |
| 9 | RX>CS list | 51 Add To Your Memory |
| 0A | TX history | 2B Detail, 52 Add To Your Memory, 53 Add To RPT List, 54 Delete, 55 Delete All |
| 0B | DTMF memory | 66 Direct Input, 56-65 memories |
| 0C | set mode and other lists | 67-70, 4E, 71-7F, 80, 81, 19 depending on the page |
| 0D | voice player | 78 File Information, 79 Delete |
| 0E | voice TX recording | 82 Clear |
| 0F, 10 | scan start menus | 83-85 program scan P1-P3; 86 MEMO, 87 SEL-MEMO, 88 MODE-SEL |

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| `0x7AC` | open menu number, 0 = none | `quick_menu_get` |
| `0x7AE` | first row of the visible page (4 rows) | `quick_menu_page` |
| `0x7AF` | cursor of an option list | item callbacks |
| `0x7B0`, `0x7B4` | item numbers and 24-character texts of the four rows | `quick_menu_fill_rows` |
| `0x814` | six edge frequencies P1-P3 for the program scan menu | `scan_menu_fill_rows` |
| `0x834`, `0x838` | per-row marks; b7 = name display variant | `quick_menu_render` |
| `0x839`, `0x83A` | saved cursors of menus 1 and 2 | `quick_menu_init` |
| `0x83C` | deferred action | `quick_menu_defer` |
| `0x840`, `0x842`, `0x844` | menu to open next, list position to restore, closing conditions | `quick_menu_open` |
| `0xAF79`-`0xAF7B` | folder (1) or file (2) information popup | `qm_file_info_do` |
| `0xB43F`-`0xB50B` | image sent to the panel: menu, page x/y, 4 x 50 bytes, selected row | `quick_menu_render` |

## Interfaces

- Keys: `quick_key` (FFF239AC), row and arrow keys `FFF239E6`-`FFF23A85`, dial `FFF0FD73`.
- List functions behind the items: DV call sign and repeater memory code `FFF4Bxxx`-`FFF57xxx`, GPS memory `FFF55xxx`, SD card files `FFF6Bxxx`.
- Questions and notices: `FFF10F6D` (question with callbacks) and `FFF10FAE` (notice). Notice 3E is "SD Card is locked"; `FFF659E5` returns the write-protect state.
- The panel text of an item comes from the Controller firmware, which gets only the item number.

## Open questions

- Resolved: decoded from `0xFFF7D33C` (`0xFFF05C3A`, 2 ms tick `0xDA16`), beep code 4 (`a0 c8 00 00`) is a single 1000 Hz tone of 100 ms (long confirm beep, matching error beep 2's 100 ms duration at normal pitch), whereas beep code 1 (`a0 48 00 00`) is a short 1000 Hz tone of 36 ms.
- Items 28 and the numbers 21, 22, 24, 25, 27 only exist as display numbers (ON/OFF, Start/Stop variants).

## Functions

- **`0xFFF36E9C`** `quick_menu_init` (`sub_FFF36E9C`) — Start-up reset: no menu open, cursors 0, no deferred action, no saved list position and no file information popup. [high]
- **`0xFFF36ECD`** `quick_menu_get` (`sub_FFF36ECD`) — Returns the number of the open menu (0x7AC); many key and dial functions test it first. [high]
- **`0xFFF36ED6`** `quick_menu_or_message_open` (`sub_FFF36ED6`) — Returns 1 while a quick menu or a message window covers the screen; the voice recorder code uses it to stop its own refresh. [high]
- **`0xFFF36EEE`** `quick_menu_forget_position` (`sub_FFF36EEE`) — Sets the list position to restore (0x842) to "none". [high]
- **`0xFFF36EFA`** `quick_menu_visible_index` (`sub_FFF36EFA`) — Converts a row number to its index among the visible rows by asking the "hidden" function for every row before it and returns that index. [high]
- **`0xFFF36F2F`** `quick_menu_page_start` (`sub_FFF36F2F`) — Finds and returns the first row on the page of four that contains the given row. [high]
- **`0xFFF36F7A`** `quick_menu_nth_visible` (`sub_FFF36F7A`) — Starting at a row, returns the n-th visible row after it, or FF when the list ends. [high]
- **`0xFFF36FBC`** `quick_menu_find_item` (`sub_FFF36FBC`) — Searches the item list of a menu for an item number and returns its row, or 0 if it is not there. [high]
- **`0xFFF36FF1`** `quick_menu_dial` (`sub_FFF36FF1`) — Moves the cursor with the dial, skips hidden rows, saves the cursor and changes the page if needed. If the cursor is outside the shown page (after paging with the arrows), it first jumps to the shown page. Returns 1 if the cursor moved. [high]
- **`0xFFF370FC`** `quick_menu_row_exists` (`sub_FFF370FC`) — True if touch row n of the page contains an item. [high]
- **`0xFFF3711F`** `quick_menu_page` (`sub_FFF3711F`) — Up/down arrows: goes to the previous or next page without moving the cursor; returns 0 if there is only one page in that direction. [high]
- **`0xFFF37194`** `quick_menu_for_screen` (`sub_FFF37194`) — Chooses and returns the menu number for the present screen (table above, 0 if none). For DV lists it first lets the list module load its current entry and then asks it which menu fits; FF means that the module will open it later. [high]
- **`0xFFF37248`** `quick_menu_count_rows` (`sub_FFF37248`) — Counts and returns the number of rows of a menu that are not hidden. [high]
- **`0xFFF37277`** `quick_menu_available` (`sub_FFF37277`) — Returns 1 if the QUICK key has something to show here; used for drawing the QUICK symbol. [high]
- **`0xFFF37293`** `quick_menu_close_if_empty` (`sub_FFF37293`) — Closes the open menu when a change of state has hidden all its rows. [high]
- **`0xFFF372A8`** `quick_menu_open` (`sub_FFF372A8`) — Opens a menu: closes messages, takes the saved cursor or the one from the init function, moves it off a hidden row, fills the page and loads the closing conditions. Returns 1 without opening when all rows are hidden. The second argument is a list position restored at closing. [high]
- **`0xFFF37373`** `quick_menu_run_item` (`sub_FFF37373`) — Calls the select function of an item directly and returns its beep code (2 if it sets none). [high]
- **`0xFFF3739C`** `quick_menu_open_sub` (`sub_FFF3739C`) — Deferred action that opens the option list whose number was stored in 0x840. [high]
- **`0xFFF373A9`** `quick_menu_request_sub` (`sub_FFF373A9`) — Prepares an option list: runs the close function of the present menu, defers `quick_menu_open_sub` and returns beep code 1. [high]
- **`0xFFF373DE`** `quick_menu_close` (`sub_FFF373DE`) — Closes the menu, saves the cursor, calls the menu's close function, restores the list position and requests a redraw. Returns beep code 4 (or the close function's return value) if a menu was open, else 0. It is called by keys, CI-V commands and most deferred actions. [high]
- **`0xFFF3743A`** `quick_menu_close_do` (`sub_FFF3743A`) — The plain "just close" action that option lists and simple items defer; tail-calls `quick_menu_close`. [high]
- **`0xFFF3743C`** `quick_menu_close_on_event` (`sub_FFF3743C`) — Closes the menu at XFC (argument 0) or at transmission (1) if the closing conditions in 0x844 say so; condition 2 applies only when split is active (0xD3BE b6). [high]
- **`0xFFF3747D`** `quick_menu_row_is_list` (`sub_FFF3747D`) — True if the touched row leads to an option list (bit 7 of +20); the touch code then uses another key behaviour. [high]
- **`0xFFF374C2`** `quick_menu_select_row` (`sub_FFF374C2`) — Selects touch row n: sets the cursor, clears old deferred actions, calls the ENTER function and returns its beep code (or 2 if the row is absent or has no ENTER). The old cursor is restored if ENTER reports a failure in 0x841. [high]
- **`0xFFF37518`** `quick_menu_row_layout` (`sub_FFF37518`) — Returns the touch layout byte (+2D) of the item in row n, or that of the menu itself if it is an option list. [high]
- **`0xFFF3755C`** `quick_menu_defer` (`sub_FFF3755C`) — Stores the function that will run after the key has been handled. [high]
- **`0xFFF37566`** `quick_menu_run_deferred` (`sub_FFF37566`) — Runs the stored function, if there is one. [high]
- **`0xFFF37575`** `quick_menu_render` (`sub_FFF37575`) — Builds the panel image of the menu: page numbers, cursor row, four item numbers and texts. For the program scan menu it writes the edges as "P1:  x - y". Items with two states are replaced by the display numbers 21/22 (PRIO Watch), 24/25 (Weather CH) and 27/28 (REC). [high]
- **`0xFFF37774`** `quick_menu_refresh` (`sub_FFF37774`) — Calls the refresh function of the open menu. IDA merged a second routine into it: FFF3778B returns 1 if the open menu is one that holds a scan while it is open (`scan_service` then makes no step; the scan is not ended). [high]
- **`0xFFF377D9`** `quick_menu_blocks_prio` (`sub_FFF377D9`) — Returns 1 while a menu of the base screens, an option list 11-18, the DTMF list or a scan menu is open; priority watch then waits. [high]
- **`0xFFF37820`** `qm_item_no_init` (`sub_FFF37820`) — Default for the init entry (+08) of 100 plain items; always returns row 0. [high]
- **`0xFFF37823`** `qm_item_no_refresh` (`sub_FFF37823`) — Default for the refresh entry (+14) of plain items; does nothing. [high]
- **`0xFFF37824`** `qm_item_never_hidden` (`sub_FFF37824`) — Default for the "hidden" entry (+18): returns 0, the item is always visible. [high]
- **`0xFFF37827`** `qm_main_init` (`sub_FFF37827`) — Start row of menus 1 and 2. If the saved item is replaced by its partner in the present state, it finds the partner: 14/15 by system language, 16/17 by the TO/FROM field, 12/1D by the multi-function meter screen. [high]
- **`0xFFF378AF`** `quick_menu_enter` (`sub_FFF378AF`) — Standard ENTER function: refuses items 16, 17, 1A, 23 and 2C-2F during transmission or XFC, calls the select function, opens the option list if the item returned 0 and has one, and returns the resulting beep code (2 on refusal). [high]
- **`0xFFF37937`** `quick_menu_fill_rows` (`sub_FFF37937`) — Standard refresh: collects four visible item numbers for the page that contains the top row; empty rows get FF. [high]
- **`0xFFF3799A`** `qm_main_enter` (`sub_FFF3799A`) — ENTER of menus 1 and 2; only passes on to the standard function. [high]
- **`0xFFF3799D`** `qm_common_row_hidden` (`sub_FFF3799D`) — Visibility rules shared by menus 1 and 2 (returns 1 if hidden, 0 if visible): Meter Type only outside screen 8, Multi-func. Meter OFF only on it, PRIO Watch not on blank memories or weather channels and on call channels only while the watch is already on, and Weather CH and Weather Alert only in the USA version. [high]
- **`0xFFF37A08`** `qm_menu1_row_hidden` (`sub_FFF37A08`) — Row filter of menu 1: VSC only in modes that support it, and Name Display (14 or 15 by system language) only in memory or call mode. The rest follows the common rules. [high]
- **`0xFFF37A7E`** `qm_menu2_row_hidden` (`sub_FFF37A7E`) — Row filter of the DR menu: Group Select and Repeater Detail depend on the active field and its source, SKIP exists only for the FROM field, Display Type always. [high]
- **`0xFFF37AC0`** `qm_menu3_row_hidden` (`sub_FFF37AC0`) — Row filter of menu 3 (near repeater); FFF4C693 decides about its single item. [high]
- **`0xFFF37ACF`** `qm_menu4_row_hidden` (`sub_FFF37ACF`) — Row filter of menu 4 (call sign screen), passes the item number to FFF4C016. [high]
- **`0xFFF37ADE`** `qm_menu5_row_hidden` (`sub_FFF37ADE`) — Row filter of menu 5 (RX history); the rules are in FFF4B5C0. [high]
- **`0xFFF37AED`** `qm_menu0C_row_hidden` (`sub_FFF37AED`) — Row filter of the large menu 0C for set-mode and list pages; FFF2DF83 decides per item and screen. [high]
- **`0xFFF37AFC`** `qm_your_call_not_in_use` (`sub_FFF37AFC`) — Returns 0 if the selected Your call sign is the one used by the present DR setting while memory operations are blocked. Edit and Delete then show "Memory is used in DR mode". [high]
- **`0xFFF37B27`** `qm_menu7_row_hidden` (`sub_FFF37B27`) — Row filter of menu 7 (Your call sign memory) through FFF53ACE. [high]
- **`0xFFF37B36`** `qm_menu8_row_hidden` (`sub_FFF37B36`) — Row filter of menu 8 (repeater list) through FFF50F74. [high]
- **`0xFFF37B45`** `qm_menu9_row_hidden` (`sub_FFF37B45`) — Row filter of menu 9 (RX>CS list) through FFF566CA. [high]
- **`0xFFF37B54`** `qm_menu0A_row_hidden` (`sub_FFF37B54`) — Row filter of menu 0A (TX history) through FFF5309A. [high]
- **`0xFFF37B63`** `qm_menu6_row_hidden` (`sub_FFF37B63`) — Row filter of menu 6 (GPS memory) through FFF5575D; the GPS code FFF557AE also asks it directly. [high]
- **`0xFFF37B72`** `scan_menu_init` (`sub_FFF37B72`) — Start row of the scan menus 0F and 10: the scan type or range used last. [high]
- **`0xFFF37B83`** `scan_menu_fill_rows` (`sub_FFF37B83`) — Refresh of the scan menus: the standard row collection, and for menu 0F also the frequencies of memory channels 100-105 (P1A-P3B), sorted so that the lower edge comes first. [high]
- **`0xFFF37C53`** `scan_menu_row_hidden` (`sub_FFF37C53`) — Row filter of the scan menus; body at FFF3A9BD. [high]
- **`0xFFF37C62`** `qm_rec_start_stop_do` (`sub_FFF37C62`) — Closes the menu and starts or stops the voice recording (FFF6AFB8). [high]
- **`0xFFF37C69`** `qm_rec_start_stop` (`sub_FFF37C69`) — Item 26 "<<REC Start>>" / "<<REC Stop>>": FFF6AB71 supplies the beep for the present recorder state, then the action is deferred. [high]
- **`0xFFF37C81`** `qm_menu0D_row_hidden` (`sub_FFF37C81`) — Row filter of the voice player menu 0D through FFF6BDEE. [high]
- **`0xFFF37C90`** `qm_dtmf_init` (`sub_FFF37C90`) — Start row of the DTMF list 0B: the memory transmitted last, or Direct Input. [high]
- **`0xFFF37CA1`** `qm_dtmf_fill_rows` (`sub_FFF37CA1`) — Refresh of the DTMF list: row 0 is "Direct Input" (or its Japanese text), the others show the 24-digit memories from 0xBF37. [high]
- **`0xFFF37D61`** `qm_dtmf_row_hidden` (`sub_FFF37D61`) — Row filter of the DTMF list; FFF1425C hides empty memories. [high]
- **`0xFFF37D70`** `qm_option_fill_rows` (`sub_FFF37D70`) — Refresh for simple option lists (VSC, Meter Type, Weather Alert, Name Display, Display Type, Compass): the row numbers are used as option numbers. [high]
- **`0xFFF37DCC`** `qm_vsc_set` (`sub_FFF37DCC`) — ENTER of option list 11 "VSC": sets the voice squelch to the selected OFF/ON. [high]
- **`0xFFF37DE4`** `qm_vsc_row_hidden` (`sub_FFF37DE4`) — Row filter of the VSC options: none is hidden. [high]
- **`0xFFF37DE7`** `qm_vsc_init` (`sub_FFF37DE7`) — Start row of the VSC options: the present state from FFF1F38B. [high]
- **`0xFFF37DEB`** `qm_meter_type_set` (`sub_FFF37DEB`) — ENTER of option list 12 "Meter Type": Po, SWR, ALC and COMP set 0xC2B0; the fifth row (Multi) opens the multi-function meter screen 8. [high]
- **`0xFFF37E14`** `qm_meter_type_row_hidden` (`sub_FFF37E14`) — Row filter of the Meter Type options; always visible. [high]
- **`0xFFF37E17`** `qm_meter_type_init` (`sub_FFF37E17`) — Start row of Meter Type: the present type 0xC2B0. [high]
- **`0xFFF37E22`** `qm_wx_alert_set` (`sub_FFF37E22`) — ENTER of option list 13 "Weather Alert": stores 0xBF36 and applies it with FFF437C5. [high]
- **`0xFFF37E44`** `qm_wx_alert_row_hidden` (`sub_FFF37E44`) — Row filter of the Weather Alert options: nothing to hide. [high]
- **`0xFFF37E47`** `qm_wx_alert_init` (`sub_FFF37E47`) — Start row of Weather Alert: the setting 0xBF36. [high]
- **`0xFFF37E52`** `qm_name_display_row_hidden` (`sub_FFF37E52`) — Row filter of Name Display list 14: hides the fourth row. [high]
- **`0xFFF37E5A`** `qm_name_display2_row_hidden` (`sub_FFF37E5A`) — Row filter of Name Display list 15: always shows OFF, and of the two ON rows only the one that matches the variant flag 0x838.7. [high]
- **`0xFFF37E87`** `qm_name_display_do` (`sub_FFF37E87`) — Deferred close of the two Name Display lists. [high]
- **`0xFFF37E8A`** `qm_name_display_set` (`sub_FFF37E8A`) — ENTER of the option lists 14 and 15 "Name Display": stores the row in 0xC410. [high]
- **`0xFFF37EA8`** `qm_name_display_init` (`sub_FFF37EA8`) — Start row of list 14: setting 0xC410 without change. [high]
- **`0xFFF37EB3`** `qm_name_display2_init` (`sub_FFF37EB3`) — Start row of list 15; it also notes in 0x838.7 whether the setting is variant 2, so that this choice is kept. [high]
- **`0xFFF37ED7`** `qm_group_fill_rows` (`sub_FFF37ED7`) — Refresh of Group Select: collects the visible groups (up to 25) and writes the repeater group names into the row texts. [high]
- **`0xFFF37F68`** `qm_group_from_set` (`sub_FFF37F68`) — ENTER of list 16 "Group Select" for the FROM field: FFF4DB72 selects the first repeater of the group; error beep if there is none. [high]
- **`0xFFF37F9A`** `qm_group_to_set` (`sub_FFF37F9A`) — ENTER of list 17 "Group Select" for the TO field, through FFF4DBB2. [high]
- **`0xFFF37FCC`** `qm_group_from_row_hidden` (`sub_FFF37FCC`) — Hides groups that offer no repeater for the FROM field (FFF4DB42). [high]
- **`0xFFF37FD2`** `qm_group_from_init` (`sub_FFF37FD2`) — Start row of list 16: the present FROM group (FFF4D0DD). [high]
- **`0xFFF37FD6`** `qm_group_to_row_hidden` (`sub_FFF37FD6`) — Hides groups that offer no repeater for the TO field (FFF4DB64). [high]
- **`0xFFF37FDC`** `qm_group_to_init` (`sub_FFF37FDC`) — Start row of list 17: asks FFF4D1EF for the group of the TO repeater. [high]
- **`0xFFF37FE2`** `qm_display_type_row_hidden` (`sub_FFF37FE2`) — Row filter of Display Type: the third row is hidden, two remain. [high]
- **`0xFFF37FEA`** `qm_display_type_do` (`sub_FFF37FEA`) — Deferred part of Display Type: restarts the scrolling texts of the DR screen and closes the menu. [high]
- **`0xFFF37FF9`** `qm_display_type_set` (`sub_FFF37FF9`) — ENTER of option list 18 "Display Type": stores 0xC411. [high]
- **`0xFFF38017`** `qm_display_type_init` (`sub_FFF38017`) — Start row of Display Type: 0xC411. [high]
- **`0xFFF38022`** `qm_compass_set` (`sub_FFF38022`) — ENTER of option list 19 "Compass Direction" (Heading-Up, North-Up, South-Up): stores 0xC412. [high]
- **`0xFFF38040`** `qm_compass_init` (`sub_FFF38040`) — Start row of Compass Direction: 0xC412. [high]
- **`0xFFF3804B`** `qm_rx_cs_fill_rows` (`sub_FFF3804B`) — Refresh of list 1A "RX>CS": writes the calling station (row 0) and the called station (row 1, marked with flag 1) of the selected history entry. [high]
- **`0xFFF380F5`** `qm_rx_cs_row_hidden` (`sub_FFF380F5`) — Returns 1 to hide a station that cannot be used as a destination; FFF4B787 rejects CQCQCQ, blanks, addresses starting with "/" and the own call sign. [high]
- **`0xFFF380FB`** `qm_rx_cs_do` (`sub_FFF380FB`) — Deferred action of RX>CS: FFF4B825 sets the selected station as destination. [high]
- **`0xFFF38107`** `qm_rx_cs_set` (`sub_FFF38107`) — ENTER of list 1A, with a double beep. [high]
- **`0xFFF38113`** `qm_rx_cs_init` (`sub_FFF38113`) — Start row of RX>CS: row 1 if the calling station is hidden. [high]
- **`0xFFF3811E`** `qm_add_rpt_fill_rows` (`sub_FFF3811E`) — Refresh of list 1B "Add To RPT List": caller, called station, RPT1 and RPT2 of the history entry (0x34A6, 0x34C2, 0x34B2, 0x34BA). [high]
- **`0xFFF381E3`** `qm_add_rpt_row_hidden` (`sub_FFF381E3`) — Row filter of that list (returns 1 if hidden); FFF4B9CE allows caller and called station on detail page 0 (0xD61C = 0) and the two repeaters on the other pages. [high]
- **`0xFFF381E9`** `qm_add_rpt_do` (`sub_FFF381E9`) — Adds the selected call sign to the repeater list, or shows why that is impossible (list full or already there). [high]
- **`0xFFF381F7`** `qm_add_rpt_set` (`sub_FFF381F7`) — ENTER of list 1B: a dry run of FFF4B9FF gives the beep; nothing happens while FFF4BC1B reports a pending change. [high]
- **`0xFFF38221`** `qm_add_rpt_init` (`sub_FFF38221`) — Start row of "Add To RPT List": 1 if row 0 is hidden. [high]
- **`0xFFF3822C`** `qm_add_your_fill_rows` (`sub_FFF3822C`) — Refresh of list 1C "Add To Your Memory": caller and called station of the history entry. [high]
- **`0xFFF382CC`** `qm_add_your_row_hidden` (`sub_FFF382CC`) — Row filter of list 1C through FFF4B9F6 (returns 1 if hidden). [high]
- **`0xFFF382D2`** `qm_add_your_do` (`sub_FFF382D2`) — Adds the selected station to the Your call sign memory with FFF4BB9C. [high]
- **`0xFFF382E0`** `qm_add_your_set` (`sub_FFF382E0`) — ENTER of list 1C: a dry run of FFF4BB9C selects the beep. [high]
- **`0xFFF3830A`** `qm_add_your_init` (`sub_FFF3830A`) — Start row of "Add To Your Memory": the called station if the caller is hidden. [high]
- **`0xFFF38315`** `qm_multimeter_off_do` (`sub_FFF38315`) — Leaves the multi-function meter screen 8 and closes the menu. [high]
- **`0xFFF38327`** `qm_multimeter_off` (`sub_FFF38327`) — Item 1D "Multi-func. Meter OFF". [high]
- **`0xFFF3833C`** `qm_gps_position_do` (`sub_FFF3833C`) — Opens screen 77 with the position display. [high]
- **`0xFFF38346`** `qm_gps_position` (`sub_FFF38346`) — Item 1F "GPS Position" of the base screens; its deferred action opens screen 77. [high]
- **`0xFFF3835B`** `qm_gps_information_do` (`sub_FFF3835B`) — Opens screen 79 with the satellite display. [high]
- **`0xFFF38365`** `qm_gps_information` (`sub_FFF38365`) — Item 1E "GPS Information". [high]
- **`0xFFF3837A`** `qm_prio_watch_do` (`sub_FFF3837A`) — Starts or stops priority watch. If a memory scan is running, it only stops the scan. [high]
- **`0xFFF383A8`** `qm_prio_watch` (`sub_FFF383A8`) — Item 20 "PRIO Watch ON/OFF"; error beep during a memory scan. [high]
- **`0xFFF383DE`** `qm_weather_ch_do` (`sub_FFF383DE`) — Enters or leaves the weather channels (FFF4361A / FFF435B5). After entering, the saved cursor of menu 1 is placed on this item. [high]
- **`0xFFF3840A`** `qm_weather_ch` (`sub_FFF3840A`) — Item 23 "Weather CH" / "Weather CH OFF". [high]
- **`0xFFF3841F`** `qm_repeater_detail_do` (`sub_FFF3841F`) — Opens the detail screen of the repeater in the active DR field: 90 for TO, 8F for FROM. [high]
- **`0xFFF38434`** `qm_repeater_detail` (`sub_FFF38434`) — Item 29 "Repeater Detail". [high]
- **`0xFFF38449`** `qm_dr_skip_do` (`sub_FFF38449`) — Toggles the DR scan skip mark of the selected repeater with FFF4CC5A. [high]
- **`0xFFF38450`** `qm_dr_skip` (`sub_FFF38450`) — Item 2A "SKIP"; during a scan it only closes the menu with an error beep. [high]
- **`0xFFF3847E`** `qm_detail_do` (`sub_FFF3847E`) — Opens the detail screen for the menu it was called from: 91 near repeater, 92 or 93 repeater list, 94 TX history. [high]
- **`0xFFF384B3`** `qm_detail` (`sub_FFF384B3`) — Item 2B "Detail", shared by the menus 3, 8 and 0A. [high]
- **`0xFFF384C8`** `qm_callsign_edit_do` (`sub_FFF384C8`) — Starts the editor for the selected call sign field (FFF4C15B). [high]
- **`0xFFF384CF`** `qm_callsign_edit` (`sub_FFF384CF`) — Item 2C "Edit" of the call sign screen. [high]
- **`0xFFF384E4`** `qm_callsign_clear_yes` (`sub_FFF384E4`) — YES callback: clears the call sign field with FFF4C0BF. [high]
- **`0xFFF384F4`** `qm_callsign_clear_ask` (`sub_FFF384F4`) — Closes the menu and asks "Clear?" for the call sign field. [high]
- **`0xFFF38507`** `qm_callsign_clear` (`sub_FFF38507`) — Item 2D "Clear" of the call sign screen. [high]
- **`0xFFF3851C`** `qm_callsign_add_rpt_do` (`sub_FFF3851C`) — Adds the call sign from the call sign screen to the repeater list (FFF4C433 with argument 1). [high]
- **`0xFFF38522`** `qm_callsign_add_rpt` (`sub_FFF38522`) — Item 2E "Add To RPT List"; silent while FFF4C401 is true, otherwise the dry run chooses the beep. [high]
- **`0xFFF38548`** `qm_callsign_add_your_do` (`sub_FFF38548`) — Adds the call sign to the Your memory (FFF4C53A with argument 1). [high]
- **`0xFFF3854E`** `qm_callsign_add_your` (`sub_FFF3854E`) — Item 2F "Add To Your Memory" of the call sign screen. [high]
- **`0xFFF38574`** `qm_history_name_display` (`sub_FFF38574`) — Item 30 "Name Display" of the RX history: shows names instead of call signs (0xD61B = 1). [high]
- **`0xFFF3859C`** `qm_history_call_display` (`sub_FFF3859C`) — Item 31 "Call Sign Display": the reverse setting, 0xD61B = 0. [high]
- **`0xFFF385C4`** `qm_history_add_gps_do` (`sub_FFF385C4`) — Writes the position of the received station to a GPS memory with FFF4B706. [high]
- **`0xFFF385CD`** `qm_history_add_gps` (`sub_FFF385CD`) — Item 32 "Add To GPS Memory"; error beep if the dry run fails. [high]
- **`0xFFF385EF`** `qm_history_delete_yes` (`sub_FFF385EF`) — YES callback: deletes one RX history entry (FFF4B6D7), unless FFF4B324 reports the list as busy. [high]
- **`0xFFF3860D`** `qm_history_delete_ask` (`sub_FFF3860D`) — Question 4 "Delete?" for the RX history entry. [high]
- **`0xFFF38620`** `qm_history_delete` (`sub_FFF38620`) — Item 33 "Delete"; error beep if the entry flag 0xE6D5 is 0. [high]
- **`0xFFF3864E`** `qm_history_delete_all_yes` (`sub_FFF3864E`) — YES callback: empties the RX history (FFF4B6F6) when it is not busy. [high]
- **`0xFFF3866C`** `qm_history_delete_all_ask` (`sub_FFF3866C`) — Question 7 "Delete all?" for the RX history. [high]
- **`0xFFF3867F`** `qm_history_delete_all` (`sub_FFF3867F`) — Item 34 "Delete All" of the RX history. [high]
- **`0xFFF38694`** `qm_gpsmem_detail_do` (`sub_FFF38694`) — Opens the GPS memory detail screen 78. [high]
- **`0xFFF3869E`** `qm_gpsmem_detail` (`sub_FFF3869E`) — Item 35 "Detail" of the GPS memory list. [high]
- **`0xFFF386B3`** `qm_gpsmem_add_do` (`sub_FFF386B3`) — Prepares an empty GPS memory with FFF550BC and opens its edit screen 7D. [high]
- **`0xFFF386C8`** `qm_gpsmem_add` (`sub_FFF386C8`) — Item 36 "Add"; error beep if the memory is full. [high]
- **`0xFFF386EA`** `qm_gpsmem_edit_do` (`sub_FFF386EA`) — Loads the selected GPS memory into the edit screen (FFF5521C). [high]
- **`0xFFF386F1`** `qm_gpsmem_edit` (`sub_FFF386F1`) — Item 37 "Edit" of the GPS memory. [high]
- **`0xFFF38706`** `qm_gpsgroup_name_do` (`sub_FFF38706`) — Opens screen B6, the name editor of a GPS memory group. [high]
- **`0xFFF38710`** `qm_gpsgroup_name` (`sub_FFF38710`) — Item 38 "Edit Name" in the group list. [high]
- **`0xFFF38725`** `qm_gpsmem_move_do` (`sub_FFF38725`) — Opens the Move screen 7E; if the detail screen 7C is open it is left first. [high]
- **`0xFFF3873F`** `qm_gpsmem_move` (`sub_FFF3873F`) — Item 39 "Move" of the GPS memory. [high]
- **`0xFFF38754`** `qm_gpsmem_delete_yes` (`sub_FFF38754`) — YES callback: deletes the GPS memory (FFF5566A). [high]
- **`0xFFF38764`** `qm_gpsmem_delete_ask` (`sub_FFF38764`) — Question 6 "Delete?" for a GPS memory. [high]
- **`0xFFF38777`** `qm_gpsmem_delete` (`sub_FFF38777`) — Item 3A "Delete" of the GPS memory. [high]
- **`0xFFF3878C`** `qm_gpsgroup_delete_all_yes` (`sub_FFF3878C`) — YES callback: deletes all memories of the group (FFF556B8). [high]
- **`0xFFF3879C`** `qm_gpsgroup_delete_all_ask` (`sub_FFF3879C`) — Question 8 "Delete all in group?". [high]
- **`0xFFF387AF`** `qm_gpsgroup_delete_all` (`sub_FFF387AF`) — Item 3B "Delete All In Group". [high]
- **`0xFFF387C4`** `qm_gpsmem_add_write_ask` (`sub_FFF387C4`) — Question 9 "Add write?"; YES runs FFF3461A. [high]
- **`0xFFF387D7`** `qm_gpsmem_add_write` (`sub_FFF387D7`) — Item 3C "<<Add Write>>" of the GPS memory edit screen. [high]
- **`0xFFF387EC`** `qm_gpsmem_overwrite_ask` (`sub_FFF387EC`) — Question 0A "Overwrite?"; YES runs FFF34640. [high]
- **`0xFFF387FF`** `qm_gpsmem_overwrite` (`sub_FFF387FF`) — Item 3D "<<Overwrite>>" of the GPS memory edit screen. [high]
- **`0xFFF38814`** `qm_gps_alarm_default_do` (`sub_FFF38814`) — Resets the alarm selection (FFF55CF4) and returns to the Alarm Select page 5B. [high]
- **`0xFFF38826`** `qm_gps_alarm_default` (`sub_FFF38826`) — Item 3E "Default" on the GPS alarm memory selection. [high]
- **`0xFFF3883B`** `qm_yourcall_add_do` (`sub_FFF3883B`) — Prepares a new Your call sign entry (FFF53B7C) and opens the edit screen A8. [high]
- **`0xFFF38850`** `qm_yourcall_add` (`sub_FFF38850`) — Item 3F "Add" of the Your call sign memory; error beep if it is full. [high]
- **`0xFFF3886E`** `qm_yourcall_edit_do` (`sub_FFF3886E`) — Loads the selected entry (FFF53C1C) into edit screen A8. [high]
- **`0xFFF3887C`** `qm_yourcall_edit_refused` (`sub_FFF3887C`) — Shows the notice "Memory is used in DR mode" instead of the Your call sign editor. [high]
- **`0xFFF38880`** `qm_yourcall_edit` (`sub_FFF38880`) — Item 40 "Edit" of the Your call sign memory; refused while the entry is in use. [high]
- **`0xFFF388AA`** `qm_yourcall_move_do` (`sub_FFF388AA`) — Opens the Your call sign Move screen A3. [high]
- **`0xFFF388B4`** `qm_yourcall_move` (`sub_FFF388B4`) — Item 41 "Move" of the Your call sign memory. [high]
- **`0xFFF388C9`** `qm_yourcall_delete_yes` (`sub_FFF388C9`) — YES callback: deletes the Your call sign (FFF53958). [high]
- **`0xFFF388D9`** `qm_yourcall_delete_ask` (`sub_FFF388D9`) — Question 6 "Delete?" for a Your call sign; the menu stays open under it. [high]
- **`0xFFF388E9`** `qm_yourcall_delete_refused` (`sub_FFF388E9`) — Same notice as for Edit, for an entry that is in use and may not be deleted. [high]
- **`0xFFF388ED`** `qm_yourcall_delete` (`sub_FFF388ED`) — Item 42 "Delete" of the Your call sign memory. [high]
- **`0xFFF38917`** `qm_yourcall_add_write_do` (`sub_FFF38917`) — Asks for "Add write?" of the edited Your call sign through FFF3453E. [high]
- **`0xFFF3891B`** `qm_yourcall_add_write` (`sub_FFF3891B`) — Item 44 "<<Add Write>>"; FFF53762 tells whether the entry can be added. [high]
- **`0xFFF3893B`** `qm_yourcall_overwrite_do` (`sub_FFF3893B`) — Asks for "Overwrite?" of the edited Your call sign through FFF3457D. [high]
- **`0xFFF3893F`** `qm_yourcall_overwrite` (`sub_FFF3893F`) — Item 43 "<<Overwrite>>"; error beep if FFF53676 finds a conflict. [high]
- **`0xFFF3895F`** `qm_rptgroup_name_do` (`sub_FFF3895F`) — Opens screen BE, the name editor of a repeater group. [high]
- **`0xFFF38969`** `qm_rptgroup_name` (`sub_FFF38969`) — Item 45 "Edit Name" of the repeater group list. [high]
- **`0xFFF3897E`** `qm_rpt_skip` (`sub_FFF3897E`) — Item 46 "SKIP" of the repeater list: FFF50F09 toggles the mark at once and returns the beep code. [high]
- **`0xFFF38996`** `qm_rpt_add_do` (`sub_FFF38996`) — Opens the editor with an empty repeater entry (FFF511AB with argument 1); the menu stays open on failure. [high]
- **`0xFFF389A3`** `qm_rpt_add` (`sub_FFF389A3`) — Item 47 "Add" of the repeater list. [high]
- **`0xFFF389C1`** `qm_rpt_edit_do` (`sub_FFF389C1`) — Loads the selected repeater into the editor (FFF512AF). [high]
- **`0xFFF389C8`** `qm_rpt_edit_refused` (`sub_FFF389C8`) — Notice that the repeater to be edited is used in DR mode (FFF51372). [high]
- **`0xFFF389CC`** `qm_rpt_edit` (`sub_FFF389CC`) — Item 48 "Edit" of the repeater list; FFF522DE checks whether it is in use. [high]
- **`0xFFF389F3`** `qm_rpt_skip_all_on` (`sub_FFF389F3`) — Item 49 "SKIP All ON": sets the mark for the whole group through FFF50F43(0). [high]
- **`0xFFF38A0E`** `qm_rpt_skip_all_off` (`sub_FFF38A0E`) — Item 4A "SKIP All OFF": clears the marks with FFF50F43(1), double beep if it succeeded. [high]
- **`0xFFF38A2C`** `qm_rpt_move_do` (`sub_FFF38A2C`) — Opens the repeater Move screen A4. [high]
- **`0xFFF38A36`** `qm_rpt_move` (`sub_FFF38A36`) — Item 4B "Move" of the repeater list. [high]
- **`0xFFF38A4B`** `qm_rpt_delete_yes` (`sub_FFF38A4B`) — YES callback: deletes the repeater (FFF50E1C). [high]
- **`0xFFF38A5B`** `qm_rpt_delete_ask` (`sub_FFF38A5B`) — Question 6 "Delete?" for a repeater. [high]
- **`0xFFF38A6B`** `qm_rpt_delete_refused` (`sub_FFF38A6B`) — Notice that a repeater used in DR mode cannot be deleted. [high]
- **`0xFFF38A6F`** `qm_rpt_delete` (`sub_FFF38A6F`) — Item 4C "Delete" of the repeater list. [high]
- **`0xFFF38A96`** `qm_rpt_freq_clear` (`sub_FFF38A96`) — Item 4D "Frequency Clear" in the repeater editor: FFF5133B at once. [high]
- **`0xFFF38AAF`** `qm_rpt_field_clear` (`sub_FFF38AAF`) — Item 4E "Clear" in the repeater editor: clears the field under the cursor with FFF51355. [high]
- **`0xFFF38AC8`** `qm_rpt_add_write_do` (`sub_FFF38AC8`) — Asks for "Add write?" of the edited repeater through FFF345BC. [high]
- **`0xFFF38ACC`** `qm_rpt_add_write` (`sub_FFF38ACC`) — Item 50 "<<Add Write>>" of the repeater editor; FFF50BFB checks the entry and sets the beep. [high]
- **`0xFFF38ADC`** `qm_rpt_overwrite_do` (`sub_FFF38ADC`) — Asks for "Overwrite?" of the edited repeater through FFF345EB. [high]
- **`0xFFF38AE0`** `qm_rpt_overwrite` (`sub_FFF38AE0`) — Item 4F "<<Overwrite>>" of the repeater editor; FFF50ACC checks the entry. [high]
- **`0xFFF38AF0`** `qm_rxcs_add_your_do` (`sub_FFF38AF0`) — Adds the station shown in the RX>CS list to the Your memory (FFF569C3). [high]
- **`0xFFF38AF6`** `qm_rxcs_add_your` (`sub_FFF38AF6`) — Item 51 "Add To Your Memory" of menu 9. [high]
- **`0xFFF38B1C`** `qm_txhist_add_your_do` (`sub_FFF38B1C`) — Adds the call sign of the TX history to the Your memory (FFF532AD). [high]
- **`0xFFF38B22`** `qm_txhist_add_your` (`sub_FFF38B22`) — Item 52 "Add To Your Memory" of the TX history. [high]
- **`0xFFF38B48`** `qm_txhist_add_rpt_do` (`sub_FFF38B48`) — Adds the repeater of the TX history to the repeater list (FFF53336). [high]
- **`0xFFF38B4E`** `qm_txhist_add_rpt` (`sub_FFF38B4E`) — Item 53 "Add To RPT List" of the TX history. [high]
- **`0xFFF38B74`** `qm_txhist_delete_yes` (`sub_FFF38B74`) — YES callback of question 5: deletes the selected TX history entry (FFF5310F) unless the list is busy. It always returns 1, so the window stays open until `txhist_busy_service` (0xFFF53238) closes it. [high]
- **`0xFFF38B8F`** `qm_txhist_delete_no` (`sub_FFF38B8F`) — NO callback of the same question; only checks if the history is busy (FFF5322B). [high]
- **`0xFFF38BA6`** `qm_txhist_delete_all_yes` (`sub_FFF38BA6`) — YES callback: empties the TX history (FFF53180). [high]
- **`0xFFF38BB6`** `qm_txhist_delete_ask` (`sub_FFF38BB6`) — Common deferred action of Delete and Delete All in the TX history. It reads the item number under the cursor before closing the menu and asks question 5 or 7. [high]
- **`0xFFF38BFF`** `qm_txhist_delete` (`sub_FFF38BFF`) — Items 54 "Delete" and 55 "Delete All" of the TX history. [high]
- **`0xFFF38C14`** `qm_list_edit_do` (`sub_FFF38C14`) — Opens the editor of the selected list row (`menu_row_edit`). [high]
- **`0xFFF38C1B`** `qm_list_edit` (`sub_FFF38C1B`) — Items 67 "Edit" and 68 "Edit Name" of menu 0C. [high]
- **`0xFFF38C30`** `qm_memlist_select_do` (`sub_FFF38C30`) — Changes the SELECT mark of the memory channel in the selected row. [high]
- **`0xFFF38C41`** `qm_memlist_select` (`sub_FFF38C41`) — Item 69 "SELECT" of the memory list. [high]
- **`0xFFF38C56`** `qm_memlist_select_clear_ask` (`sub_FFF38C56`) — Question 4B "SELECT All Clear?" with `FFF2B05E` as YES callback. [high]
- **`0xFFF38C6A`** `qm_memlist_select_clear` (`sub_FFF38C6A`) — Item 6A "SELECT All Clear". [high]
- **`0xFFF38C7F`** `qm_memlist_clear_yes` (`sub_FFF38C7F`) — YES callback: clears memory channel row + 1 and reloads the operating state if necessary. [high]
- **`0xFFF38C9B`** `qm_memlist_clear_ask` (`sub_FFF38C9B`) — Question 1 "Clear?" for a memory channel. [high]
- **`0xFFF38CAE`** `qm_memlist_clear` (`sub_FFF38CAE`) — Item 6B "Memory Clear"; refused while transmitting DV on a memory channel and for the channel that priority watch uses. [high]
- **`0xFFF38D0B`** `qm_aprs_symbol_choice_do` (`sub_FFF38D0B`) — Opens the symbol table for the selected D-PRS symbol row. [high]
- **`0xFFF38D1C`** `qm_aprs_symbol_choice` (`sub_FFF38D1C`) — Item 6C "Edit Symbol" of the D-PRS symbol list; leads to the symbol table. [high]
- **`0xFFF38D31`** `qm_aprs_symbol_direct_do` (`sub_FFF38D31`) — Opens the two-character symbol editor and drops the saved list position, because the page changes. [high]
- **`0xFFF38D45`** `qm_aprs_symbol_direct` (`sub_FFF38D45`) — Item 6D "Direct Input" of the D-PRS symbol list. [high]
- **`0xFFF38D5A`** `qm_list_clear_yes` (`sub_FFF38D5A`) — YES callback: clears the selected list row with `menu_row_clear`. [high]
- **`0xFFF38D6A`** `qm_list_clear_ask` (`sub_FFF38D6A`) — Question 1 "Clear?" for a row of menu 0C. [high]
- **`0xFFF38D7D`** `qm_list_clear` (`sub_FFF38D7D`) — Item 6E "Clear" for set-mode lists. [high]
- **`0xFFF38D92`** `qm_altitude_clear` (`sub_FFF38D92`) — Item 6F "Clear" of the altitude editor (screen CA): sets "no altitude" at once. [high]
- **`0xFFF38DB3`** `qm_list_default_do` (`sub_FFF38DB3`) — Restores the default of the current item through FFF2E4FA. [high]
- **`0xFFF38DBA`** `qm_list_default` (`sub_FFF38DBA`) — Item 70 "Default" of set-mode items. [high]
- **`0xFFF38DCF`** `qm_capture_gps_do` (`sub_FFF38DCF`) — Copies the present GPS position into the edited position. [high]
- **`0xFFF38DD8`** `qm_capture_gps` (`sub_FFF38DD8`) — Item 71 "Capture From GPS"; the dry run gives an error beep if there is no valid position. [high]
- **`0xFFF38DF2`** `qm_position_default_do` (`sub_FFF38DF2`) — Closes the menu and calls FFF5450E, which writes the default manual position (N/E, no altitude 0x7FFFFFFF). [high]
- **`0xFFF38DF9`** `qm_position_default` (`sub_FFF38DF9`) — Item 72 "Default" of the manual position page. [high]
- **`0xFFF38E0E`** `qm_position_write_ask` (`sub_FFF38E0E`) — Question 0C "Write?" for the manual position; YES runs `position_save_confirmed`. [high]
- **`0xFFF38E21`** `qm_position_write` (`sub_FFF38E21`) — Item 73 "<<Write>>" of the manual position editor. [high]
- **`0xFFF38E36`** `qm_band_edge_insert_do` (`sub_FFF38E36`) — Inserts a user band edge and opens its editor. [high]
- **`0xFFF38E3D`** `qm_band_edge_insert` (`sub_FFF38E3D`) — Item 74 "Insert" of the band edge list; error beep if the list is full. [high]
- **`0xFFF38E64`** `qm_band_edge_delete_do` (`sub_FFF38E64`) — Deletes the selected user band edge. [high]
- **`0xFFF38E6B`** `qm_band_edge_delete` (`sub_FFF38E6B`) — Item 75 "Delete" of the band edge list, without a question but with a double beep. [high]
- **`0xFFF38E7A`** `qm_band_edge_default_do` (`sub_FFF38E7A`) — Lets `band_edges_reset_ask` show its own question before the band edges are reset. [high]
- **`0xFFF38E81`** `qm_band_edge_default` (`sub_FFF38E81`) — Item 76 "Default" of the band edge list. [high]
- **`0xFFF38E96`** `qm_folder_info_do` (`sub_FFF38E96`) — Opens the folder information popup (0xAF79 = 1) and orders the file task to read the folder data. [high]
- **`0xFFF38EBE`** `qm_folder_info` (`sub_FFF38EBE`) — Item 77 "Folder Information" of the voice file list. [high]
- **`0xFFF38ED3`** `qm_file_info_do` (`sub_FFF38ED3`) — Reads the header of the selected voice file and opens the file information popup (0xAF79 = 2). [high]
- **`0xFFF38EF3`** `qm_file_info` (`sub_FFF38EF3`) — Item 78 "File Information"; on the player screen 36 it does nothing until a file has been loaded. [high]
- **`0xFFF38F27`** `qm_delete_all_folders_yes` (`sub_FFF38F27`) — YES callback: gives the file task the command to delete all recording folders (0x38). [high]
- **`0xFFF38F37`** `qm_delete_folder_yes` (`sub_FFF38F37`) — YES callback for one folder (file task command 0x37). [high]
- **`0xFFF38F47`** `qm_delete_all_files_yes` (`sub_FFF38F47`) — YES callback for all files of the folder (file task command 0x36). [high]
- **`0xFFF38F57`** `qm_delete_file_yes` (`sub_FFF38F57`) — YES callback for one file: from the player it uses FFF69C7D (command 0x3A), from the list it selects the file and sends command 0x35. [high]
- **`0xFFF38F8E`** `qm_file_delete_ask` (`sub_FFF38F8E`) — Deferred Delete: shows "SD Card is locked" or "Cannot delete during playback" if that applies, otherwise question 18 for a folder (screen 34) or 16 for a file. [high]
- **`0xFFF38FFA`** `qm_file_delete` (`sub_FFF38FFA`) — Item 79 "Delete" of the voice folder, file and player screens; error beep for a locked card or during playback. [high]
- **`0xFFF39032`** `qm_delete_all_folders_ask` (`sub_FFF39032`) — Question 19 "Delete all folders?" or the card-locked notice. [high]
- **`0xFFF39056`** `qm_delete_all_folders` (`sub_FFF39056`) — Item 7A "Delete All Folders". [high]
- **`0xFFF39076`** `qm_delete_all_files_ask` (`sub_FFF39076`) — Question 17 "Delete all files?" or the card-locked notice. [high]
- **`0xFFF3909A`** `qm_delete_all_files` (`sub_FFF3909A`) — Item 7B "Delete All" of the file list. [high]
- **`0xFFF390BA`** `qm_gpsmem_select_do` (`sub_FFF390BA`) — Opens the GPS memory selection for the alarm, screen 82. [high]
- **`0xFFF390C4`** `qm_gpsmem_select` (`sub_FFF390C4`) — Item 7E "GPS Memory Select". [high]
- **`0xFFF390D9`** `qm_alarm_select_do` (`sub_FFF390D9`) — Opens the Alarm Select page 5B. [high]
- **`0xFFF390E3`** `qm_alarm_select` (`sub_FFF390E3`) — Item 7F "Alarm Select" of the GPS screens. [high]
- **`0xFFF390F8`** `qm_position_add_gpsmem_do` (`sub_FFF390F8`) — Stores the shown position in a GPS memory. [high]
- **`0xFFF39101`** `qm_position_add_gpsmem` (`sub_FFF39101`) — Item 80 "Add To GPS Memory" of the GPS position screen; error beep without a valid position. [high]
- **`0xFFF39123`** `qm_position_gpsmem_do` (`sub_FFF39123`) — Opens screen 81 to choose a GPS memory as the comparison position. [high]
- **`0xFFF3912D`** `qm_position_gpsmem` (`sub_FFF3912D`) — Item 81 "GPS Memory" of the position display. [high]
- **`0xFFF39142`** `qm_voice_tx_name_do` (`sub_FFF39142`) — Opens the name editor for a voice TX memory (screen 39) unless the card is locked. [high]
- **`0xFFF39160`** `qm_voice_tx_name` (`sub_FFF39160`) — Item 7C "Edit Name" of the voice TX memory. [high]
- **`0xFFF39180`** `qm_voice_tx_clear_yes` (`sub_FFF39180`) — YES callback: deletes the recorded voice memory with FFF6BE69; if that returns 0 the message window stays. [high]
- **`0xFFF3919A`** `qm_voice_tx_clear_ask` (`sub_FFF3919A`) — Question 1 "Clear?" for a voice memory, or the card-locked notice. [high]
- **`0xFFF391C0`** `qm_voice_tx_clear` (`sub_FFF391C0`) — Items 7D and 82 "Clear" of the voice TX and auto-reply recording screens. [high]
- **`0xFFF391E0`** `scan_menu_start_prog` (`sub_FFF391E0`) — Items 83-85: starts a program scan in range P1, P2 or P3 (row number) with FFF3A9FB, stores its beep code through `param_1`, defers `quick_menu_close_do` and returns 1. The SCAN mic key calls it too. [high]
- **`0xFFF3920F`** `scan_menu_start_memo` (`sub_FFF3920F`) — Items 86-88: starts memory, select-memory or mode-select scan with FFF3AA45, stores its beep code through `param_1`, defers `quick_menu_close_do` and returns 1. [high]
- **`0xFFF3923E`** `qm_dtmf_direct_do` (`sub_FFF3923E`) — Opens the DTMF Direct Input editor, screen CF. [high]
- **`0xFFF39248`** `qm_dtmf_direct` (`sub_FFF39248`) — Item 66 "Direct Input" of the DTMF list. [high]
- **`0xFFF3925D`** `qm_dtmf_send_do` (`sub_FFF3925D`) — Sends the selected DTMF memory (`dtmf_menu_send`) and closes the list. [high]
- **`0xFFF39264`** `qm_dtmf_memory` (`sub_FFF39264`) — Items 56-65 "DTMF Memory 1-16", one common select function: `dtmf_menu_select` checks the row and returns the beep code. [high]
