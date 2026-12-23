# RX HISTORY pages and CALL SIGN screen

Two D-STAR screens live here. The RX HISTORY screens (0x8B list, 0x8C detail) show the last received calls with their repeaters, message and position, and let the user turn an entry into something usable: the call signs for an answer (RX>CS), a repeater list entry, a Your Call Sign memory or a GPS memory. The CALL SIGN screen (0x83) edits the four call signs used for transmission when the radio is not in DR mode: UR, R1, R2 and MY.

Both sit on top of storage modules that are not in this part: the history store (0xFFF57xxx-0xFFF59xxx), the repeater list (0xFFF58xxx) and the Your Call Sign memories (0xFFF5Axxx). This code holds the screen state, starts name searches and decides which quick-menu rows are offered.

## How it works

### Loading a history entry

`rx_history_load` reads entry 0xD61A into the record 0x34A2, converts its UTC date and time to local time (UTC Offset 0xC338 x 5 minutes) and starts four background searches that look up a name for caller, called station, RXRPT1 and RXRPT2. Until a search ends, its bit in 0xD665 stays set and the screen shows the call sign only. The search results are `{type, -, u16 index}`: type 0 still running, 1 Your Call Sign memory, 2 repeater list, 3 not found.

The detail screen has three pages, or five if the entry contains any position data (`rx_record_has_position`).

### Quick menu of the history

`rx_history_quick_menu_type` first copies the entry to a snapshot at 0x39C8, because a new call can shift the list while the menu is open. Reception of a new call clears the "snapshot valid" flag 0xE6D5 and closes an open "Delete?" window (`rx_history_menu_invalidate`), so the wrong entry cannot be deleted.

The row test is a tail of `sub_FFF37ADE` at 0xFFF4B5C0-0xFFF4B6C2. A mask per page (ROM 0xFFF8D342, 2 bytes each, a set bit hides the row) decides what is possible at all:

| Page | Mask | Rows offered |
|---|---|---|
| list | 3C | RX>CS, Name or Call Sign Display, Delete, Delete All |
| detail 1 | 71 | RX>CS, Add To RPT List, Add To Your Memory, Delete |
| detail 2 | F5 | Add To RPT List (RXRPT1/2), Delete |
| detail 3, 5 | FD | Delete |
| detail 4 | CD | Compass Direction, Add To GPS Memory, Delete |

Then each row is tested against the data. A call sign is not offered if it is blank, `CQCQCQ`, starts with '/', or, for the caller, if the entry is a repeater reply (type 1 or 2). RX>CS for the called station is also refused when that is the own call.

RX>CS itself is a tail of `sub_FFF380FB` at 0xFFF4B825-0xFFF4B8C0. In DR mode it switches the focus to TO and overlays the call (`sub_FFF56CAC`); outside DR mode it sets UR, R1 and R2 from the snapshot (`sub_FFF56CE8`).

### CALL SIGN screen

UR, R1 and R2 are part of the operating state, packed into 7 bytes each (8 characters x 7 bits). There are six MY memories of 12 characters (call 8 + note 4), of which 0xC798 is in use.

`r2_list_open` prepares the RPT2 SELECT list (screen 0x85). R2 can only be a repeater that shares the gateway of R1, so the list is:

| Item | Meaning |
|---|---|
| 0 | blank, R2 not used |
| 1 | the gateway call of the group (`...G`) |
| 2 and up | repeaters with the same gateway, repeater list index + 2; shown only if there are at least two; entries whose call starts with `*` are left out |

Typing a new call opens one of the editor screens 0xBA (MY), 0xBB (UR), 0xBC (R1) or 0xBD (R2) and starts the text editor with ids 0x0F, 0x10, 0x11 and 0x12. On OK the editor calls `call_sign_editor_commit`.

The quick-menu test for this screen is a tail of `sub_FFF37ACF` at 0xFFF4C016-0xFFF4C0BF with masks at 0xFFF8D34E. In DR mode only MY can be edited or cleared. Outside DR mode the rows of R1 and R2 are offered only with duplex on and split off (0xD5C6 b2-1, 0xD3BE b6), because the radio uses repeater calls only then.

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| 0xD61A, 0xD61B, 0xD61C | selected history entry, name/call display, detail page | 0xFFF4B361, 0xFFF4B3A5, row test |
| 0x34A2 | history record on display: flags (b0-2 type, b6 via direction), +4 caller, +0x10 RXRPT1, +0x18 RXRPT2, +0x20 called, +0x28 repeater link, +0x2C date, +0x2F time, +0x32 message 20, +0x46 position record 66 bytes | 0xFFF4B46E |
| 0x39C8 | snapshot: flags, caller +1, RXRPT1 +0xD, RXRPT2 +0x15, called +0x1D, repeater index +0x30 | 0xFFF4B548, 0xFFF4B825 |
| 0x3F24, 0x3F28, 0x3F2C, 0x3F30 | search results of caller, called, RXRPT1, RXRPT2 | 0xFFF4B46E |
| 0x3F3C, 0x3F40, 0x3F44 | search results of UR, R1, R2 | 0xFFF4C401 |
| 0xD665 | b7-4 name searches still running | 0xFFF4BC1B |
| 0xD5D0, 0xD5D7, 0xD5DE | UR, R1, R2 in the operating state, packed 7 bytes | 0xFFF4C198 |
| 0xC798 | selected MY memory 0-5 | 0xFFF4BD49 |
| 0x3A91 | edited field: 0 UR, 1 R1, 2 R2, 4 none, 5 MY | 0xFFF4BFBF |
| 0x3A92, 0x3A9A, 0x3AA2, 0x3AAB | edit buffers UR, R1, R2, MY | 0xFFF4C198 |
| 0x39FE, 0x3A06, 0x3A46, 0x3A66 | visible R2 rows: 4 item numbers, names 16, calls 8, sub names 8 | 0xFFF4BE64 |
| 0x3A88, 0x3A8A, 0x3A8E, 0x3A90 | R2 list: selected item, count, gateway group, flags (b4 R1 not in list, b5 two or more repeaters, b6 gateway exists) | 0xFFF4BC48 |
| 0xFFF8D342, 0xFFF8D34E | quick-menu masks of RX HISTORY and CALL SIGN | row tests |

## Interfaces

- Opened by the touch actions in `M05_voice_history_dr_keys.md`; drawn by the panel fillers of the renderer.
- Quick-menu callbacks come through thunks at 0xFFF37xxx-0xFFF38xxx (quick-menu table 0xFFF7FE00). No table points directly into this range.
- `call_sign_editor_commit` is the only callback given out by address: it is passed to `sub_FFF15617` (text editor, see `M03_text_entry.md`).
- Notices: 2 "Duplicate Call Sign.", 3 "MEMORY FULL!".
- New entries open the editor screens 0xA8 (Your Call Sign) or 0xA9 (repeater list) with prepared data; nothing is stored before the user confirms.

## Open questions

- Types 1 and 2 in the record flags are treated as "not a station". That they are replies from a repeater is inferred from this and from the '/' handling.

## Functions

- **`0xFFF4B324`** `rx_history_busy` (`sub_FFF4B324`) — Returns 1 while history job 0 or 1 of the counter table 0xF71C is pending in the storage task; keys and deletes are then refused. [high]
- **`0xFFF4B353`** `rx_detail_open` (`sub_FFF4B353`) — Entry of the detail screen 0x8C (called by 0xFFF3B63F): goes to the first page and restarts text scrolling. [high]
- **`0xFFF4B361`** `rx_history_step` (`sub_FFF4B361`) — Moves the selected entry one step, limited to the number of entries, and loads it. Returns 1 if it moved. Used by the dial and the up/down keys. [high]
- **`0xFFF4B3A5`** `rx_detail_page_step` (`sub_FFF4B3A5`) — Moves the detail page 0xD61C one step within 3 or 5 pages and restarts scrolling; returns 1 if it moved. [high]
- **`0xFFF4B3E8`** `bytes4_not_blank` (`sub_FFF4B3E8`) — Returns 1 if any of four bytes is not 0xFF; tells whether a stored coordinate exists. [high]
- **`0xFFF4B3FE`** `rx_record_has_position` (`sub_FFF4B3FE`) — Returns 1 if a record holds at least one of latitude, longitude, altitude, course, speed, symbol or comment. [high]
- **`0xFFF4B45C`** `rx_detail_page_count` (`sub_FFF4B45C`) — Five detail pages for an entry with position data, otherwise three. [high]
- **`0xFFF4B46E`** `rx_history_load` (`sub_FFF4B46E`) — Limits the selection 0xD61A to the last entry; only while the list screen 0x8B is open it also loads the selected entry into 0x34A2, converts date and time to local time, starts the four name searches and discards the names shown so far. [high]
- **`0xFFF4B522`** `rx_history_reload_position` (`sub_FFF4B522`) — Reads only the 66-byte position record of the entry again. Called after the storage task saved a position while the list screen is open. [high]
- **`0xFFF4B548`** `rx_history_quick_menu_type` (`sub_FFF4B548`) — Called when QUICK is pressed: takes the snapshot 0x39C8 and returns menu type 5, 0 if the history is empty, or 0xFF while names are still being searched. [high]
- **`0xFFF4B5A4`** `rx_history_menu_context` (`sub_FFF4B5A4`) — Returns the row of the menu mask table: 0 on the list screen, page + 1 on the detail screen. [high]
- **`0xFFF4B6C2`** `rx_history_menu_invalidate` (`sub_FFF4B6C2`) — Clears the snapshot flag 0xE6D5 and closes the "Delete?" window (message 4) if it is open. Called when a new reception or position changes the history. [high]
- **`0xFFF4B6D7`** `rx_history_delete_current` (`sub_FFF4B6D7`) — Deletes the selected entry (`sub_FFF59A76`), returns from the detail screen to the list and loads the entry now at this position. [high]
- **`0xFFF4B6F6`** `rx_history_delete_all` (`sub_FFF4B6F6`) — Deletes the whole history (`sub_FFF59A9E`), sets the selection to entry 0 and reloads, which leaves an empty page. [high]
- **`0xFFF4B706`** `rx_position_to_gps_memory` (`sub_FFF4B706`) — Quick menu "Add To GPS Memory": with R1 = 0 only checks, else opens a new GPS memory with the caller as name and the position, date and time of the entry. Returns non-zero if there is no position or no free memory. [high]
- **`0xFFF4B780`** `rx_snapshot_caller_ptr` (`sub_FFF4B780`) — Returns 0x39C9, the caller in the snapshot. [high]
- **`0xFFF4B787`** `rx_capture_row_hidden` (`sub_FFF4B787`) — Row test of the RX>CS popup (returns 1 to hide, 0 to show): 0 = caller, 1 = called station. Hides CQCQCQ, blank and '/' calls, a caller that is a repeater reply, and the called station if it is the own call (0xEA22). [high]
- **`0xFFF4B8C0`** `rx_register_row_hidden` (`sub_FFF4B8C0`) — Common test for both "Add To" rows (returns 1 to hide, 0 to show). R1 selects repeater list or Your Memory, R2 the field: caller, called, RXRPT1, RXRPT2. Station calls go only to Your Memory; repeaters, a caller that is a repeater reply and a called '/' call only to the repeater list. Refused for both: blank, CQCQCQ, a caller that starts with '/', and a 'G' in the 8th place of caller, RXRPT1 or RXRPT2. RXRPT1 equal to RXRPT2 is offered once. [high]
- **`0xFFF4B9CE`** `rx_add_repeater_row_hidden` (`sub_FFF4B9CE`) — Row test for "Add To RPT List" (returns 1 to hide, 0 to show): on the first detail page only caller and called station can appear, on the others only the two repeaters. [high]
- **`0xFFF4B9F6`** `rx_add_call_row_hidden` (`sub_FFF4B9F6`) — Row test for "Add To Your Memory" (returns 1 to hide, 0 to show); calls the common test with R1 = 1. [high]
- **`0xFFF4B9FF`** `rx_add_to_repeater_list` (`sub_FFF4B9FF`) — Adds the chosen repeater call: checks for a full list (notice 3) and an existing entry (notice 2), builds access and gateway call and opens the editor screen 0xA9 with them. R2 = 0 only tests; returns 1 if allowed/opened, 2 if refused. [high]
- **`0xFFF4BB9C`** `rx_add_to_your_calls` (`sub_FFF4BB9C`) — Same for a station call and the Your Call Sign memories: full, already present, otherwise opens the editor screen 0xA8 with the call filled in. R2 = 0 only tests; returns 1 if allowed/opened, 2 if refused. [high]
- **`0xFFF4BC1B`** `rx_name_search_pending` (`sub_FFF4BC1B`) — Returns 1 while any of the four name searches of the entry is running (0xD665 bits 7-4). [high]
- **`0xFFF4BC2D`** `rx_history_screen_open` (`sub_FFF4BC2D`) — Returns 1 if screen 0x8B or 0x8C is shown. [high]
- **`0xFFF4BC42`** `call_sign_screen_check_dr` (`sub_FFF4BC42`) — Called when the CALL SIGN screen opens: checks the DR selection again without touching FROM (`dr_validate_if_active(0)`). [high]
- **`0xFFF4BC48`** `r2_list_open` (`sub_FFF4BC48`) — Sets up the RPT2 SELECT list from the search results of R1 and R2: finds the gateway group of R1, counts its repeaters, finds the item that matches the present R2 and loads that page. If R1 is not in the repeater list only the blank item and R1 with suffix 'G' are offered. [high]
- **`0xFFF4BD36`** `r2_list_load_page` (`sub_FFF4BD36`) — Loads the page of the R2 list that contains the row in R1: item numbers, then texts. [high]
- **`0xFFF4BD49`** `my_call_list_load_selected` (`sub_FFF4BD49`) — Loads the page of the MY call sign list that contains the memory in use, 0xC798. [high]
- **`0xFFF4BD5A`** `my_call_list_load_page` (`sub_FFF4BD5A`) — Loads the MY list page starting at the item in R1; rows past the sixth memory get number 0xFFFF. [high]
- **`0xFFF4BD5F`** `r2_item_unusable` (`sub_FFF4BD5F`) — Returns 0 if an item number of the R2 list exists: 0 always, 1 if there is a gateway call, 2 and up if that repeater belongs to the gateway group of R1 and its call does not start with '*'. [high]
- **`0xFFF4BD9F`** `r2_same_gateway_count` (`sub_FFF4BD9F`) — Counts and returns the number of repeaters that belong to the gateway group of R1, leaving out calls that start with '*'. [high]
- **`0xFFF4BDD6`** `r2_list_fill_numbers` (`sub_FFF4BDD6`) — Fills the four visible item numbers 0x39FE for the page that contains a given row. [high]
- **`0xFFF4BE1B`** `r2_item_to_row` (`sub_FFF4BE1B`) — Converts an item number to and returns its row in the list by counting the usable items before it. [high]
- **`0xFFF4BE3F`** `r2_row_to_item` (`sub_FFF4BE3F`) — The reverse: finds and returns the item number shown in a given row. [high]
- **`0xFFF4BE64`** `r2_list_fill_texts` (`sub_FFF4BE64`) — Fetches name, call and sub name of the four visible items; item 0 is blank, item 1 is "GW" with the gateway call. [high]
- **`0xFFF4BF3A`** `r2_list_copy_to_display` (`sub_FFF4BF3A`) — Copies numbers, names, calls, sub names and highlight styles of the visible rows to the renderer buffers from 0x8FC. [high]
- **`0xFFF4BFBF`** `call_sign_field_select` (`sub_FFF4BFBF`) — Sets the edited field 0x3A91 from the screen: cursor row 0-3 on screen 0x83, MY (5) on 0x86 and 0xA1, otherwise none (4). [high]
- **`0xFFF4BFFE`** `call_sign_quick_menu_type` (`sub_FFF4BFFE`) — Returns the quick-menu type for the call sign screens: 4 (Edit, Clear, Add To RPT List, Add To Your Memory), 0 on the selection lists 0x84 and 0x85. [high]
- **`0xFFF4C0BF`** `call_sign_field_clear` (`sub_FFF4C0BF`) — Quick menu "Clear": blanks UR, R1 or R2 in the operating state, or the MY memory under the cursor. A cleared MY memory that was in use is selected again so that the blank takes effect. [high]
- **`0xFFF4C15B`** `call_sign_edit_screen_open` (`sub_FFF4C15B`) — Quick menu "Edit": opens screen 0xBB, 0xBC, 0xBD or 0xBA for the field UR, R1, R2 or MY and remembers the MY memory number in 0x3AAA. [high]
- **`0xFFF4C198`** `call_sign_editor_start` (`sub_FFF4C198`) — Copies the present value into the edit buffer of the field and starts the text editor for 8 characters (12 for MY), with `call_sign_editor_commit` as OK function. [high]
- **`0xFFF4C291`** `call_sign_editor_commit` (`sub_FFF4C291`) — OK callback of the text editor: stores the entered text in the operating state or MY memory, corrects a gateway suffix in R1, writes beep 4 to `*r2` and returns 1. [high]
- **`0xFFF4C334`** `r1_gateway_suffix_fix` (`sub_FFF4C334`) — If R1 ends in 'G' while R2 is not blank, replaces the 'G' by a space; the gateway call is only meant for R2. [high]
- **`0xFFF4C36D`** `call_sign_add_row_hidden` (`sub_FFF4C36D`) — Row test for "Add To RPT List" and "Add To Your Memory" on this screen (returns 1 to hide, 0 to show): UR goes to Your Memory unless it is blank, CQCQCQ or a '/' call, which goes to the repeater list instead; R1 and R2 go to the repeater list unless blank or a gateway call. [high]
- **`0xFFF4C401`** `call_sign_names_pending` (`sub_FFF4C401`) — Returns 1 while a name search for UR, R1 or R2 is running; the "Add To" rows need the results. [high]
- **`0xFFF4C433`** `call_sign_add_to_repeater_list` (`sub_FFF4C433`) — Adds the chosen field to the repeater list: test for free space, build access and gateway call, open the editor screen 0xA9 (source 8). R1 = 0 only tests; returns 1 if allowed/opened, 2 if refused. [high]
- **`0xFFF4C53A`** `call_sign_add_to_your_calls` (`sub_FFF4C53A`) — Adds the UR call to the Your Call Sign memories through the editor screen 0xA8 (source 4), after the checks for a free memory (notice 3) and a duplicate (notice 2). R1 = 0 only tests; returns 1 if allowed/opened, 2 if refused. [high]
- **`0xFFF4C5BE`** `r2_list_selected_item` (`sub_FFF4C5BE`) — Returns the item of the R2 list that is in use, 0x3A88. [high]
- **`0xFFF4C5C8`** `r2_list_count` (`sub_FFF4C5C8`) — Returns the number of rows in the R2 list, 0x3A8A. [high]
- **`0xFFF4C5D2`** `r2_gateway_available` (`sub_FFF4C5D2`) — Returns 0x3A90 bit 6: the group of R1 has a gateway. [high]
- **`0xFFF4C5E1`** `r2_list_row_call` (`sub_FFF4C5E1`) — Copies the 8-character call of visible row R2 to the caller's buffer. [high]
- **`0xFFF4C5F2`** `call_sign_screen_names_refresh` (`sub_FFF4C5F2`) — Restarts text scrolling on screen 0x83 after a name changed or a search ended. [high]
- **`0xFFF4C605`** `call_sign_quick_menu_prepare` (`sub_FFF4C605`) — On screen 0x83 copies the item number of the cursor row from 0x39FE to 0x3A91 before the menu type is asked. `call_sign_field_select` overwrites the value directly afterwards, so it has no visible effect. [high]
