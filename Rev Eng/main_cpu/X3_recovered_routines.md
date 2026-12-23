# Recovered routines 0xFFF4B341 to 0xFFFFE2EF

IDA attached these 101 routines of the Main CPU to other functions, so they do not appear in its function list. Most are reached by a jump at the end of a very small function: the small function loads an argument (a list number, a port descriptor, a field) and jumps to the shared body. IDA then counted the body as a part of the small function. The rest are helpers that lie between two functions and are called only from their neighbours.

The routines are grouped by subsystem. The text of each entry names the documented function that leads to it. Background is in the files M11 to M17 of the same address range; the original assembly is in the `.asm` file of the function named under "reached from".

## How it works

### Row filters of the quick menus

Eight routines decide which rows a quick menu shows. They all work in the same way: the item number is the argument, a mask from ROM is chosen by screen or field, and the result is 1 to hide the row and 0 to show it. After the mask test some items have a condition of their own. An item number that the filter does not know is hidden, except in menu 3.

| Menu | Routine | Masks | Mask index |
|---|---|---|---|
| 3 near repeater | 0xFFF4C693 | none | - |
| 4 call sign screen | 0xFFF4C016 | 0xFFF8D34E | edited field 0x3A91 |
| 5 RX history | 0xFFF4B5C0 | 0xFFF8D342 | 0 = list, 1-5 = detail page |
| 6 GPS memory | 0xFFF5575D | 0xFFF8D390 | list kind 0-12 |
| 7 Your Call Sign | 0xFFF53ACE | 0xFFF8D382 | page class |
| 8 repeater list | 0xFFF50F74 | 0xFFF8D35A | page class |
| 0A TX history | 0xFFF5309A | none | - |
| 0D voice player | 0xFFF6BDEE | none | - |

### Starters of the name search

`name_search_scheduler` (0xFFF4FE07) jumps to one starter for each kind of request. Each starter sets one running bit in 0x3E34-0x3E36, collects the call sign and queues a job for the storage task. The search kind is 0 (both lists), 1 (repeater list), 2 (Your Call Sign memory, exact) or 3 (call starts with `/`, so a repeater is meant).

### Flash routines of the boot loader

The code 0xFFFFE0D4-0xFFFFE353 cannot run from the flash memory that it erases. `sub_FFFFC3CB` therefore copies it (0x280 bytes) to RAM address 0 and the table of 20 erase blocks (0xFFFFC044, 240 bytes) to RAM 0x780. A routine at address A runs at RAM address A - 0xFFFFE0D4, for example 0xFFFFE2EF at 0x21B.

Each table entry has 12 bytes: start address, end address, area number (u16) and 2 unused bytes. Blocks 0-17 (0x00F00000-0x00FFBFFF, the application) have area 0, blocks 18 and 19 (0x00FFC000-0x00FFFFFF, the boot loader) have area 1. The update erases area 0 only.

| Result | Meaning |
|---|---|
| 0 | done |
| 1 | the flash unit reported an error, or the block number was not valid; the caller may try again |
| 2 | the flash unit did not answer in time or had an internal error, and was reset |

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| 0x39C8-0x39F8 | snapshot of the history entry for RX>CS: flags, caller +1, RXRPT1 +0xD, RXRPT2 +0x15, called +0x1D, repeater index +0x30 | 0xFFF4B825 |
| 0x3E30-0x3E32 / 0x3E34-0x3E36 | name search: requests / running | 0xFFF4FB6E-0xFFF4FDF2 |
| 0xE92C | DV Data taken away from the other port: b7 from USB2, b6 from DATA1 | 0xFFF4FEE1 |
| 0x0D70, 0x0D78, 0x0D79, 0x0DAA, 0x0DAC | repeater edit record: start, DUP (b7-6) and position kind (b3-2), USE(FROM), UTC offset in minutes, group | 0xFFF50A48, 0xFFF517F9-0xFFF51845 |
| 0x0FC0 | pointer to the DR record: +4 FROM type, +0x11 FROM name, +0x29 FROM call | 0xFFF571DE, 0xFFF5722F, 0xFFF57245 |
| 0x127C | write index of the job queue, 0-5 | 0xFFF57CB4 |
| 0x11A29 | state of the folder deletion, jump table 0xFFF9FC10 | 0xFFF65462 |
| 0x1DEC, 0x1E7C | buffer for the information of one file (0x90 bytes), pointer to the place that wants it | 0xFFF682F2 |
| 0x07003D38 + 0x48 x kind | external RAM, log file dates: newest past file (position, time), then eight future files in ascending order | 0xFFF6DE7B |
| 0xFFF9D174 | file name extensions of the four logs: CSV, CSV, HTM, TXT | raw data, 0xFFF6DE7B |
| 0x2BEC | pointer to the control block of the file system, whose first word is its semaphore | 0xFFF78CF9 |
| 0x2C0C | error number of the C library | 0xFFF7C62E |
| 0x007FFFB0-0x007FFFB6, 0x007FC410, 0x0008C289 | flash control registers FSTATR0, FSTATR1, FENTRYR, FPROTR, FRESETR, FASTAT, FWEPROR | 0xFFFFE0E7-0xFFFFE291 |

## Interfaces

- The quick menu code (0xFFF37AC0 to 0xFFF37C81), the screen manager (0xFFF3B1A8, 0xFFF3B62C, 0xFFF3B9AE) and the settings callbacks (0xFFF3CB61, 0xFFF3CD62 to 0xFFF3CD92) call into the D-STAR parts through these routines.
- 0xFFF52E7D and 0xFFF52EFF run inside the SCI5 and SCI6 receive interrupts.
- 0xFFF57CB4 and the slot fillers are the entry of the job queue between the main loop and the storage task.
- 0xFFF78CF9, 0xFFF78F1A and 0xFFF7928F run in the task that serves file requests and are protected by the file system semaphore.
- 0xFFFFC5D3 answers the PC on SCI2 while only the boot loader runs.

## Open questions

*(None remaining: both cross-document discrepancies have been resolved — `M11_dr_from_to_selection.md` (`0xFFF4D1DB`) now documents returning the repeater count rather than `0xFFFF` when a slot is absent, and `M17_gr_file_core.md` now documents `B9EB` for `fs_rename` across different volumes.)*

## Functions

### RX history and call sign screens

- **`0xFFF4B341`** `rx_history_open` (`sub_FFF4B341`) — Opens the RX HISTORY list: selects entry 0 and normal display (0xD61A and 0xD61B = 0), loads the entry with `rx_history_load` (0xFFF4B46E) and restarts the scrolling texts of the page. Reached from `screen_enter_rx_history`. [high]
- **`0xFFF4B5C0`** `rx_history_menu_row_hidden` (`sub_FFF4B5C0`) — Row filter of quick menu 5; returns 1 to hide item `r1`. The mask 0xFFF8D342 is chosen by list or detail page. RX>CS (0x1A) is also hidden on weather channels, on a blank memory channel (0xD3BE b7) and when neither caller nor called station can be used. Name Display (0x30) and Call Sign Display (0x31) depend on the present display 0xD61B. Add To RPT List (0x1B) needs one of four usable calls, Add To Your Memory (0x1C) one of two. [high]
- **`0xFFF4B825`** `rx_history_rx_to_cs` (`sub_FFF4B825`) — Carries out RX>CS for the caller (0x39C9) or, with `r1` = 1, the called station (0x39E5) of the snapshot. Stops the scan and leaves the watched channel. In DR mode it moves the focus to TO, unless XFC monitoring is active, and overlays the call (0xFFF56CAC); otherwise it sets UR, R1 and R2 through 0xFFF56CE8 with the repeater calls, the repeater index and the reply and uplink flags. Then closes the quick menu and all pages and returns beep code 3. [high]
- **`0xFFF4BF8A`** `my_call_list_fill_rows` (`sub_FFF4BF8A`) — Fills the four visible rows of the MY call sign list starting at memory `r1`: number to 0x8FC, 12-byte call to 0x904 (`my_call_slot_read`). Rows after memory 5 get the number 0xFFFF. Shared body of `my_call_list_load_selected` and `my_call_list_load_page`. [high]
- **`0xFFF4C016`** `call_sign_menu_row_hidden` (`sub_FFF4C016`) — Row filter of quick menu 4 on the CALL SIGN screen for the field 0x3A91, masks at 0xFFF8D34E. Edit (0x2C) and Clear (0x2D) are hidden in DR mode except for MY. Add To RPT List (0x2E) and Add To Your Memory (0x2F) ask `call_sign_add_row_hidden`. All rows of R1 and R2 are hidden with split on or in simplex, because no repeater is used then. [high]
- **`0xFFF4C693`** `near_list_menu_row_hidden` (`sub_FFF4C693`) — Row filter of quick menu 3: for item 0x2B (Detail) it returns 1 while the near repeater search runs or has found nothing, and 0 for every other item. [high]

### Selection of FROM and TO in DR mode

- **`0xFFF4DB42`** `group_from_row_hidden` (`sub_FFF4DB42`) — Row filter for the FROM group menu: returns 1 if group `r1` has no repeater that can be used as access repeater (`repeater_group_first_usable` gives 0xFFFF). The present FROM group is always shown. [high]
- **`0xFFF4DB64`** `group_to_row_hidden` (`sub_FFF4DB64`) — Row filter for the TO group menu: returns 1 if `gateway_group_first` finds no repeater with a gateway call in group `r1`. [high]
- **`0xFFF571DE`** `dr_from_type_set` (`sub_FFF571DE`) — Stores the FROM type `r1` at +4 of the DR record; the body of `from_set_type` (0xFFF4D0D7). [high]
- **`0xFFF5722F`** `dr_from_call_copy` (`sub_FFF5722F`) — Copies the call sign of the FROM repeater (DR record +0x29) to `r1`, at most `r2` and never more than 8 characters. Reached from `dr_from_call`. [high]
- **`0xFFF57245`** `dr_from_name_copy` (`sub_FFF57245`) — Copies the name of the FROM repeater (DR record +0x11) to `r1`, at most `r2` and never more than 16 characters. Reached from `dr_from_name`. [high]
- **`0xFFF57772`** `dr_to_after_your_move` (`sub_FFF57772`) — Corrects the Your Call Sign index of TO after an entry went from place `r1` to place `r2`. If the selected entry itself moved, the index follows it to the nearest entry that can be chosen; when there is none and the TO type is 2, TO falls back to type 0 (CQCQCQ), and the TO text is built again. If the move passed the selected entry, its index goes up or down by one. [high]
- **`0xFFF57845`** `dr_revalidate_from_to` (`sub_FFF57845`) — With `r1` not 0 it first repairs FROM (`dr_from_revalidate`) and returns 1 at once when no usable repeater is left. Otherwise it repairs TO (`dr_to_revalidate`) and returns 0. With `r1` = 0, as used by `dr_focus_toggle`, only TO is checked. [high]

### D-STAR call signs and data

- **`0xFFF4DFF7`** `tx_message_fill_rows` (`sub_FFF4DFF7`) — Fills the four rows of the TX MESSAGE page starting at message `r1`: number to 0x8FC, 20 characters from EEPROM to 0x904. Row 0 (OFF) gets a number but no text, rows after message 5 get 0xFFFF. Body of `tx_message_list_rows`. [high]
- **`0xFFF4E266`** `dig_repeater_set` (`sub_FFF4E266`) — Automatic correction of the repeater calls after a repeater answered that it could not relay the call (0xE9E4 b2-0 = 1). Runs only outside DR mode, with setting 0xC33F (Digital Repeater Set) on, and not on screens 0xBC, 0xBD and 0x85. If RPT2 of the received header (0xEA08) differs from R1, it is stored as R1, and also as R2 when both were equal before; module `A` and blank count as equal. A received RPT1 (0xEA00) that ends in `G` becomes R2. After a change the record is saved, the "SET:" ticker (type 4) starts and beep 3 sounds. [high]
- **`0xFFF4EB62`** `dv_shadow_values_reset` (`sub_FFF4EB62`) — Presets the values last sent to the DV DSP at power-on, so that every setting is sent once: sets request byte 0xE6E5 and the 24 bytes from 0xE6E7 to 0xFF, clears 0xE6FF-0xE702 and 0xE704-0xE706, and clears bits 7 and 4 of 0xE9E0 (reception wanted, test mode). Tail of `dstar_session_init`. [high]
- **`0xFFF4F369`** `ring768_put` (`sub_FFF4F369`) — Appends `r3` bytes from `r2` to the ring buffer `r1` of 768 bytes, whose 16-bit write index is at +0x300. There is no test for a full buffer. Used by `dv_rx_data_put`. [high]
- **`0xFFF4F43F`** `ring_u8_put` (`sub_FFF4F43F`) — Appends `r3` bytes from `r2` to the ring buffer `r1` with 8-bit write index at +200 and size `r4`, also without a test for a full buffer. Used by `gps_rx_ring_put`. [high]

### Name search

- **`0xFFF4F99F`** `result_rx_history_name` (`sub_FFF4F99F`) — Returns the 32-bit search result of RX history item `r1` from the array at 0x3E54 (0 while the search has not finished). Reached only from `rx_item_search_result`. [high]
- **`0xFFF4FB6E`** `search_start_your_dup` (`sub_FFF4FB6E`) — Starts the duplicate check for the Your Call Sign memory: running bit 0x3E34 b6, search kind 2 (this memory only), call at 0xE8A5. [high]
- **`0xFFF4FB82`** `search_start_ticker_tx` (`sub_FFF4FB82`) — Starts the search for the called station shown in the transmit ticker: running bit 0x3E36 b7, call from `ticker_tx_ptr` (0x2C9C), kind 3 if it starts with `/`, else 0. [high]
- **`0xFFF4FBA4`** `search_start_single_call` (`sub_FFF4FBA4`) — Starts the search for the single call at 0xE8AD with running bit 0x3E34 b5; kind 3 for a call with `/` in front, else kind 0. [high]
- **`0xFFF4FBC0`** `search_start_file_info` (`sub_FFF4FBC0`) — Starts one of the two searches for the voice file information (running bit 0x3E34 b4). The first pass takes the caller from the file and searches the repeater list (kind 1), the second takes the called station with kind 0 or 3 and removes the request. Item numbers are kept in 0xE8F1 (running) and 0xE8F2 (next). [high]
- **`0xFFF4FC0A`** `search_start_file_header_call` (`sub_FFF4FC0A`) — Starts the search for the call sign 0x1B58 of the file that is being played, in the repeater list only (kind 1), with running bit 0x3E34 b3. [high]
- **`0xFFF4FC1E`** `search_start_rx_history_item` (`sub_FFF4FC1E`) — Starts the next search for the RX history list (running bit 0x3E34 b2, next item 0xE8F4). Items 0 and 1 are the called stations of the two newest receptions and are passed over when they start with `/`; from item 2 on it is the caller of reception item - 2, with kind 3 for a `/` call. Item 1 is left out if only one reception is stored. After the last item the request bit is removed. [high]
- **`0xFFF4FCBF`** `search_start_ticker_caller` (`sub_FFF4FCBF`) — Starts the search for the station in the received-call ticker (running bit 0x3E36 b6). `ticker_call_ptr` gives the call and the kind of answer: a repeater answer is searched in the repeater list only, a normal caller in both lists. [high]
- **`0xFFF4FCE3`** `search_start_rx_record` (`sub_FFF4FCE3`) — Starts the search for all four calls of the RX history entry on the screen: sets running bit 0x3E34 b1 and queues job 12 (`queue_search_rx_entry`). [high]
- **`0xFFF4FCFB`** `search_start_set_calls` (`sub_FFF4FCFB`) — Starts one search for the set calls UR, R1 and R2 together: running bit 0x3E36 b5, reads the three calls of the active record into a 24-byte block and queues job 10. [high]
- **`0xFFF4FD22`** `search_start_ticker_repeater` (`sub_FFF4FD22`) — Starts the search for the repeater of the "SET:" ticker (call from `ticker_repeater_ptr`, 0x2C63) in the repeater list; its running bit is 0x3E36 b4. [high]
- **`0xFFF4FD3C`** `search_start_tx_from_item` (`sub_FFF4FD3C`) — Starts the search for the next access repeater of the TX history (up to 10, next item 0xE8F6) in the repeater list, running bit 0x3E34 b0. Removes request 0x3E30 b0 after the last item or when the list is empty. [high]
- **`0xFFF4FD91`** `search_start_tx_to_item` (`sub_FFF4FD91`) — Starts the search for the next called station of the TX history (up to 20, next item 0xE8F8) with kind 0, or 3 for a `/` call; running bit 0x3E35 b7. Removes request 0x3E31 b7 after the last item. [high]
- **`0xFFF4FDF2`** `search_start_position_sender` (`sub_FFF4FDF2`) — Starts the search for the station that sent the position on the screen: call at 0xE8B5, both lists, running bit 0x3E35 b6. [high]

### USB2 and DATA1 ports

- **`0xFFF4FEE1`** `port_function_changed` (`sub_FFF4FEE1`) — Keeps DV Data on one port only when a port function changes (`r1` = 1 USB2 at 0xC320, 2 DATA1 at 0xC321). If the changed port now has DV Data (2) and the other one has it too, the other one is switched off and marked in 0xE92C (b6 = DATA1, b7 = USB2). If the changed port gives DV Data up again while the mark is set, the other port gets it back. [high]
- **`0xFFF503E4`** `dv_data_flow_control` (`sub_FFF503E4`) — Flow control for the port with DV Data, only when no transmission to the host is waiting (0xDB8 = 0). Sends XOFF when 133 or fewer bytes of the DV transmit ring are free and XOFF was not sent yet, and XON when 150 or more are free after an XOFF. Tail of `data_ports_service`. [high]
- **`0xFFF52E56`** `sci_tx_busy` (`sub_FFF52E56`) — Returns 1 if the port descriptor `r1` has a transmit type (+0x19) and the transmit index it points to (+0x14) is not 0. Shared by the SCI5 and SCI6 tests. [high]
- **`0xFFF52E7D`** `sci_rx_errors_clear` (`sub_FFF52E7D`) — Clears the receive error flags ORER, FER and PER in the status register of SCI5 (0x8826C) or, for any other argument, SCI6 (0x88274), and waits until they read 0. Used by both receive error interrupts. [high]
- **`0xFFF52EFF`** `sci_rx_store_byte` (`sub_FFF52EFF`) — Stores the received byte of channel `r1` (data register at +5) in buffer `r2` at the index `*r3` and advances the index, back to 0 at size `r4`. Used by both receive interrupts. [high]

### Repeater list

- **`0xFFF50A48`** `rpt_record_is_simplex` (`sub_FFF50A48`) — Returns 1 if the repeater record `r1` is a simplex entry: call sign at +0x22 blank, DUP bits (+8, b7-6) 0 and a frequency at +0 that is not 0. Body of `rpt_edit_is_simplex`, which passes the edit record 0xD70. [high]
- **`0xFFF50F74`** `rpt_menu_row_hidden` (`sub_FFF50F74`) — Row filter of quick menu 8 with masks at 0xFFF8D35A by page class. Besides the mask, SKIP, Detail, Edit, Move and Delete need an entry in the group; SKIP and the two SKIP All items are for list purposes 0 and 1 (0xDB0), Detail for 1 and 2, Move for 0 only. Overwrite (0x4F) is hidden for a new entry (0xCCC). The SKIP All items also need repeaters in the selected group on page classes 1 and 2. [high]
- **`0xFFF51310`** `rpt_detail_open` (`sub_FFF51310`) — Opens the repeater detail page for purpose `r1` (4 and 5 = DR FROM and TO, 6 = near repeater, others from a list): stores it in 0xDB0, loads the record with `rpt_detail_load` and restarts the scrolling texts. Five screen entry functions share it. [high]
- **`0xFFF517F9`** `rpt_edit_utc_offset_set` (`sub_FFF517F9`) — Stores the UTC offset in the edit record at 0xDAA: the setting counts steps of 5 minutes and is multiplied by 5, while 0x7FFF ("none") is kept as it is. [high]
- **`0xFFF5181B`** `rpt_edit_group_set` (`sub_FFF5181B`) — Stores the group `r1` of the edited repeater in 0xDAC when setting GROUP changes (`apply_rpt_group`). [high]
- **`0xFFF51825`** `rpt_edit_use_from_set` (`sub_FFF51825`) — Stores the USE(FROM) switch `r1` of the edited repeater in 0xD79 (`apply_rpt_use_from`). [high]
- **`0xFFF5182F`** `rpt_edit_dup_set` (`sub_FFF5182F`) — Stores the duplex direction `r1` in bits 7-6 of 0xD78 of the repeater edit record and keeps the other bits (`apply_rpt_dup`). [high]
- **`0xFFF51845`** `rpt_edit_position_kind_set` (`sub_FFF51845`) — Stores the kind of position `r1` (none, approximate, exact) in bits 3-2 of 0xD78 of the repeater edit record (`apply_rpt_position`). [high]
- **`0xFFF58E5C`** `repeater_name_read_slot` (`sub_FFF58E5C`) — Reads the 16-character name of the repeater in storage slot `r2` to `r1`. It calls `rpt_record_access` for a direct EEPROM read of field 1 and returns its result. [high]
- **`0xFFF58ECF`** `repeater_call_text_slot` (`sub_FFF58ECF`) — Unpacks the call sign of the repeater in slot `r2` from the cache 0x4A76 (7 bytes per slot) to 8 characters at `r1`. A cache entry that starts with `*` has no call, and the result is 8 spaces. [high]
- **`0xFFF58F06`** `repeater_position_kind_slot` (`sub_FFF58F06`) — Reads field 7 of the repeater in slot `r1` and returns its bits 3-2, the accuracy of the stored position. The near repeater list shows it. [high]
- **`0xFFF58F27`** `repeater_slot_to_list_index` (`sub_FFF58F27`) — Searches the order table 0xC799 for slot number `r1` and returns the list position. If the slot is not found the result is the number of repeaters (0x436C); the code for 0xFFFF after the loop can never be reached. [high]
- **`0xFFF597FB`** `repeater_store_queue_job` (`sub_FFF597FB`) — Passes record `r1`, position `r2` and insert flag `r3` unchanged to `queue_repeater_fill`; used by `repeater_store_request`. [high]
- **`0xFFF59865`** `repeater_groups_count` (`sub_FFF59865`) — Counts and returns the number of groups (of 25) that hold at least one suitable repeater. `r1` selects the test: 0 any entry, 1 usable as access repeater, 2 access repeater with USE(FROM) on, other values a gateway call. [high]
- **`0xFFF598E7`** `repeater_group_find_first` (`sub_FFF598E7`) — Returns the list position of the first repeater in group `r1` that passes the test `r2` (the same four tests as in `repeater_groups_count`), or 0xFFFF if there is none. [high]

### TX history and Your Call Sign memory

- **`0xFFF5309A`** `txhist_menu_row_hidden` (`sub_FFF5309A`) — Row filter of quick menu 0A; returns 1 to hide item `r1`, 0 to show. Detail (0x2B) is shown only for access repeaters. Add To Your Memory (0x52) is shown for called stations without `/` in front and Add To RPT List (0x53) for those with `/`. Delete and Delete All are always shown, unknown items never. [high]
- **`0xFFF53ACE`** `your_menu_row_hidden` (`sub_FFF53ACE`) — Row filter of quick menu 7 with the masks at 0xFFF8D382; returns 1 to hide item `r1`, 0 to show. Edit, Move and Delete also need at least one stored call sign (0xEBEC), Move needs list purpose 0 (0xF1E0), and Overwrite is hidden while a new entry is edited (0xF1DF b7). [high]
- **`0xFFF5AA88`** `tx_history_delete_row` (`sub_FFF5AA88`) — Deletes row `r1` of a TX history list: `r2` = 0 access repeaters (10 places, order table 0xD03E), else called stations (20 places, 0xD048). Marks the slot as free in the bit array, closes the gap in the order table, writes 0xFF in the last place and lowers the count. A row past the end is ignored. [high]

### Job queue of the storage task

- **`0xFFF57CB4`** `queue_commit` (`sub_FFF57CB4`) — Advances the write index 0x127C of the job queue, so that the slot filled before becomes visible to the storage task. All slot fillers end with it. [high]
- **`0xFFF582A9`** `queue_rx_header_fill` (`sub_FFF582A9`) — Fills a slot for a received header: job type `r1`, a byte at +4 from `r2`, the reception flags `r3` at +5 and the 46-byte record `r4` at +6, then commits it. Used by `queue_rx_header` with type 1. [high]
- **`0xFFF58301`** `queue_rx_message_fill` (`sub_FFF58301`) — Fills a slot for a received message: job type `r1`, the 46-byte record of the header `r2` at +4 and the 20 characters of the message `r3` at +0x32, then commits it. Used by `queue_rx_message` with type 2. [high]
- **`0xFFF5835A`** `queue_rx_position_fill` (`sub_FFF5835A`) — Fills a slot for a received position: job type `r1`, the 46-byte header record `r2` at +4 and 66 bytes of position data `r3` at +0x32, then commits it. Used by `queue_rx_position` with type 3. [high]
- **`0xFFF584BE`** `queue_repeater_fill` (`sub_FFF584BE`) — Fills a slot with job 5 (add or overwrite a repeater): list position `r2` at +4, the 63-byte record `r1` at +6 and the insert flag `r3` at +0x45, then commits it. [high]

### GPS memory and position texts

- **`0xFFF5575D`** `gps_menu_row_hidden` (`sub_FFF5575D`) — Row filter of quick menu 6 for items 0x35-0x3E, with a jump table at 0xFFF9FB9C and masks at 0xFFF8D390 by list kind. While an alarm source is chosen (purpose 0xF21A = 1 or 2) only Default (0x3E) can appear, otherwise it is hidden. Detail needs purpose 4 and a group that is not empty; Edit, Move and Delete need an entry; Edit Name needs group A-Z; Delete All a real group; Add Write a new record and Overwrite an existing one (0xF280 b7). [high]
- **`0xFFF55FD4`** `latitude_text_dms` (`sub_FFF55FD4`) — Writes a latitude (8 digits `ddmmffff` plus N/S at `r2`) as 10 characters `dd°mm'ss"N`, where 0xE0, 0xE1 and 0xE2 are the signs of the display font. The minute fraction is rounded to seconds with carry into minutes and degrees, and the result is limited to 90°00'00". A leading 0 becomes a space; `r3` not 0 writes dashes. [high]
- **`0xFFF560A5`** `latitude_text_dmm` (`sub_FFF560A5`) — Writes a latitude as 10 characters `dd°mm.mm'N` with signs 0xE0 and 0xE1. Only the first two digits of the minute fraction are used, without rounding. A leading 0 becomes a space; dashes when `r3` is not 0. [high]
- **`0xFFF5610E`** `longitude_text_dms` (`sub_FFF5610E`) — Writes a longitude (9 digits `dddmmffff` plus E/W) as 11 characters `ddd°mm'ss"E`, rounded to seconds with carry and limited to 180°00'00". Up to two leading zeros become spaces; dashes when `r3` is not 0. [high]
- **`0xFFF5621D`** `longitude_text_dmm` (`sub_FFF5621D`) — Writes a longitude as 11 characters `ddd°mm.mm'E`, with the fraction cut after two digits and up to two leading zeros as spaces. A set `r3` gives the same layout made of dashes. [high]
- **`0xFFF5C092`** `gps_group_name_read_raw` (`sub_FFF5C092`) — Reads the 16-character name with index `r2` of a GPS memory group into buffer `r1` through `gps_mem_storage_access` (kind 3). `r3` chooses the mailbox of the main loop instead of direct EEPROM access. Returns the result of the access. [high]
- **`0xFFF5C0AC`** `gps_group_name_write_raw` (`sub_FFF5C0AC`) — Writes the 16-character name with index `r2` of a GPS memory group from buffer `r1` (`r3` = mailbox vs direct EEPROM); the same parameter block as for reading, with the write flag set. Returns the access result. Reached from `gps_group_name_write`. [high]

### RX>CS list

- **`0xFFF56A6E`** `rx_item_call_blank` (`sub_FFF56A6E`) — Returns 1 if the call of reception `r2` is 8 spaces; `r1` = 0 tests the caller, any other value the called station. Shared by `rx_caller_blank` and `rx_called_blank`. [high]
- **`0xFFF56BFF`** `rx_to_cs_item` (`sub_FFF56BFF`) — Outside DR mode: sets UR, R1 and R2 from item `r1` of the RX>CS list. Gets the call, finds the reception it belongs to, reads its reply and uplink flags, RXRPT1 and RXRPT2 and calls `rx_to_cs_set_calls` with the repeater index 0x4336. Returns 1 without any change if the call is blank, else 0. [high]
- **`0xFFF56C77`** `rx_to_cs_item_dr` (`sub_FFF56C77`) — In DR mode: takes the call of item `r1` as overlay destination (`rx_to_cs_dr_overlay` with the speech announcement) and restarts the blinking of the selection. Returns 1 if the call is blank and nothing was done, else 0. [high]

### Recorder and voice player

- **`0xFFF6224F`** `wavinfo_altitude_text` (`sub_FFF6224F`) — Writes the altitude `r2` as 9 characters to `r1`: first the blank form `------.-m`, then the value through `altitude_to_file_text` unless it is 0x7FFFFFFF (unknown). [high]
- **`0xFFF62270`** `wavinfo_update_altitude` (`sub_FFF62270`) — Rewrites the received altitude in the information block of a voice file: value at +0x2C of record `r2`, text at +0x7D of block `r1`. Called by `rec_update_file_text`; continues into 0xFFF6224F. [high]
- **`0xFFF66D89`** `rec_single_run` (`sub_FFF66D89`) — One pass of a single recording of kind `r1` (1 auto reply, 2 voice TX). The first pass clears the block counters 0x1E84 and 0x1E88 and the audio sequence number and raises the recording id 0x11AD1. A new queue entry is made (`rec_queue_add`) at the start and when 0x11C1D asks for a new file, which also raises the id. Always returns 2 (record the transmit audio). [high]
- **`0xFFF682F2`** `player_info_and_time_poll` (`sub_FFF682F2`) — Two jobs of the voice player. First it serves requests for the information text of one file (0x1AD0 b1 wanted, b0 running): starts the read job for path 0x11BE2 and copies the 0x90 bytes from 0x1DEC to the target 0x1E7C; with `r1` not 0 the target is only marked as empty. Second, while a file plays, it follows the id and sequence number of the sound blocks: a new id makes the next of three file records the shown one, and the difference of sequence numbers is added to the play position 0x1BA8. Ends with 0xFFF6864E. [high]
- **`0xFFF6864E`** `player_station_name_poll` (`sub_FFF6864E`) — Fetches the name of the station in the played file while 0x11AD9 is still 0xFF. When the name search has found a repeater, its 16-character name goes to 0x11AD9 and, on screen 0x36, the scrolling text restarts and the display is redrawn. Any other finished result gives 16 spaces. [high]
- **`0xFFF68875`** `voice_tx_send_repeat_start` (`sub_FFF68875`) — Starts sending voice memory `r1` again and again (repeat flag 0x11C47 = 1). Returns 2 without starting when the PTT lock (0xC2C0) is on, on a weather channel, after a transmit time-out (0xDA87 = 2), when 0xE9E6 b7 is set or when 0x11C4A shows that the memory has no usable file. Otherwise it clears the timer 0x3712, sets the start flags, saves the 7-byte transmit operating-state extract (0xD5F8) into 0x11C4F and returns 1. [high]
- **`0xFFF6BB56`** `player_open_selected` (`sub_FFF6BB56`) — Opens the voice player for the file selected in the list. Copies its name from the visible row to 0x22B6, marks it as last played, copies base path, folder, file name and file count to the player variables 0x8880-0x88BE, builds the folder path in 0x11C83 and loads the file (`player_load_file`). Keeps the file index in 0x1AEE. [high]
- **`0xFFF6BDEE`** `voice_player_menu_row_hidden` (`sub_FFF6BDEE`) — Row filter of quick menu 0D in the voice player: returns 0 for item `r1` = File Information (0x78) or Delete (0x79), and 1 for everything else. [high]

### SD card pages and files

- **`0xFFF65462`** `folder_delete_poll` (`sub_FFF65462`) — State machine that deletes a folder with its content (state 0x11A29, 0 to 10, jump table 0xFFF9FC10). It first tries to delete the folder; if the card answers "not empty" (-20) it opens the folder, reads entry by entry, deletes files and goes into subfolders by adding the name to path 0x11A68, then closes the folder and tries again. Entries `.` and `..` are left alone. The job lock is released between steps. Flags 0x11AB8 and 0x11AB9 limit the work to subfolders or files; 0x11ABC pauses it and 0x11ABD ends it. An error is noted in 0x11A2B. [high]
- **`0xFFF6599C`** `sd_notice_clear_all` (`sub_FFF6599C`) — Clears the 16 notice flags of the SD card (addresses from the table 0xFFF878E4, 0x11ABE to 0x11ACD), so that no old message appears after a restart. Called by `request_restart`. [high]
- **`0xFFF68FED`** `save_new_file_begin` (`sub_FFF68FED`) — Continues Save Setting with a new file: sets 0x11C57 = 1 (new file) and job code 6 in 0x11C58, which opens the entry of a file name. [high]
- **`0xFFF69019`** `save_overwrite_begin` (`sub_FFF69019`) — Continues Save Setting with an existing file: 0x11C57 = 0, copies the name of the selected row (0x3420, list 0x1360) to 0x11C59 with a zero at the end, sets job code 0x0A in 0x11C58 and clears 0x2C30. [high]
- **`0xFFF6BB32`** `card_info_page_enter` (`sub_FFF6BB32`) — Opens the SD CARD INFO page: clears the two size values 0x2550 and 0x2554 and the busy mark 0x2558 b6, then continues into `card_info_request`, which asks for the sizes. [high]

### History and QSO logs

- **`0xFFF6DE7B`** `log_dir_scan` (`sub_FFF6DE7B`) — Common body of the four log folder scanners. `r1` points to the folder handle, `r2` is the operation (0 close, 1 open or read one entry, 2 forget all results), `r3` the log (0 RX log, 1 QSO log, 2 and 3 HTML and text logs in the RTTY folder). An entry counts only if its long name has 19 characters, the extension fits the table 0xFFF9D174 and `YYYYMMDD` and `hhmmss` are digits. A file older than the start of the scan (0x2668) replaces the newest past file if it is later than that; a file from the future is sorted into the list of the eight nearest ones. The results are in external RAM at 0x07003D38 + 0x48 x log. At the end of the folder the handle is closed and set to -1. Returns 0 on success, -1 for an unknown operation, or a mapped error code from 0xFFF6E406. [high]
- **`0xFFF6F3AD`** `qso_fill_tx_calls` (`sub_FFF6F3AD`) — In DV mode only, fills the call signs of a QSO log record for a transmission: the repeater from 0x11694 to 0x27BC unless it is `DIRECT`, and the called station from 0x1168C to 0x27C4. Tail of `qso_fill_tx`. [high]
- **`0xFFF6F3EA`** `qso_fill_rx_calls` (`sub_FFF6F3EA`) — In DV mode only, fills the call signs of a QSO log record for a reception: the repeater to 0x27BC from 0xEA08 (RPT2), or from 0xEA00 (RPT1) if 0xE9E4 b6 marks a signal heard on the uplink, and the caller from 0xE9F4 to 0x27CC. Tail of `qso_fill_rx`. [high]

### File system

- **`0xFFF78CF9`** `fs_change_folder` (`sub_FFF78CF9`) — Sets the current folder of the running task (`r1` = path, `r2` = lookup buffer passed to 0xFFF78326; Ghidra's `param_3` is unused). With a null path it only releases the present folder. Otherwise it copies the path (at most 0x37 characters), looks it up and checks that the result is a folder (else B9ED) with search permission, mode bit 0x40 (else B9F9). It then updates the access time, releases the old folder and enters the new one in the task record at +0x10. Works under the file system semaphore and returns 0 on success or a GR-FILE error code. [high]
- **`0xFFF78F1A`** `fs_rename` (`sub_FFF78F1A`) — Renames or moves a file or folder from path `r1` to path `r2`. Looks up the parent folder of each path, returns B9EB if they are on different volumes and otherwise calls the rename function of the file system (table entry +0x24). In the end it releases both parents, both volumes and the task record. The same code serves requests 04 (folder) and 0D (file). [high]
- **`0xFFF7928F`** `fs_set_length_handle` (`sub_FFF7928F`) — Sets the length of the open file with handle `r1` to `r2` bytes (Ghidra's `param_3` is unused). The handle must be open for writing. The length is split into whole clusters and a rest (shift at +0x46 of the mount record) and given to the set length function of the file system (table entry +0x30) while the file is locked; returns 0 on success or a GR-FILE error code. [high]

### C library

- **`0xFFF7BCD4`** `double_to_int32` (`sub_FFF7BCD4`) — Converts a double (`r2` high word, `r1` low word) to a signed 32-bit integer and cuts the fraction off. Values below 1 give 0; values that are too large give 0x7FFFFFFF or 0x80000000. The sine and cosine code uses it to find the quadrant. [high]
- **`0xFFF7C62E`** `strtol_core` (`sub_FFF7C62E`) — Converts text `r1` to a signed 32-bit number in base `r3` (2 to 36, or 0 to detect `0x` and `0`) and stores the end of the number at `*r2` if `r2` is not 0. Skips spaces, accepts a sign and the suffixes u, l, ul and lu. An overflow gives 0x7FFFFFFF or 0x80000000 with error 0x22 in 0x2C0C, a bad base error 0x4B0. If the scan goes on past 512 characters, the result is 0 with error 0x450. `atoi` (0xFFF7B5F3) calls it with base 10. [high]
- **`0xFFF7CAF8`** `uint64_to_double` (`sub_FFF7CAF8`) — Converts an unsigned 64-bit integer (`r2` high, `r1` low) to a double in the same registers, with rounding to the nearest even value. It is the second entry of the signed conversion 0xFFF7CAE4 with the sign set to 0, and is used by `sub_FFF7C236` for numbers that are too small for the normal format. [high]

### Boot loader

- **`0xFFFFC5D3`** `boot_send_versions` (`sub_FFFFC5D3`) — Answers command 05 of the updater while only the boot loader runs. Sends 36 bytes on SCI2: `X.XX-EXX` once, `X.XX-XXX` twice and 12 spaces, so the PC sees that no version is known. [high]
- **`0xFFFFE0E7`** `fcu_reset` (`sub_FFFFE0E7`) — Resets the flash control unit: writes 0xCC01 to FRESETR, waits 646 loop passes and writes 0xCC00. [high]
- **`0xFFFFE107`** `fcu_wait_ready` (`sub_FFFFE107`) — Waits at most `r1` loop passes for the ready bit FRDY (FSTATR0 b7) and checks for errors; with `r1` = 0 it only checks. An illegal command, erase or program error clears the command lock in FASTAT, sends the status clear command 0x50 and returns 1. A time-out or an internal error (FSTATR1 b7) resets the unit and returns 2. Returns 0 if all is well. [high]
- **`0xFFFFE180`** `fcu_leave_pe_mode` (`sub_FFFFE180`) — Ends the erase and program mode: waits until the flash unit is ready, writes 0xAA00 to FENTRYR, waits until it reads 0 and locks the flash with FWEPROR = 2. Returns the result of the wait. [high]
- **`0xFFFFE1A5`** `fcu_enter_pe_mode` (`sub_FFFFE1A5`) — Starts the erase and program mode: writes 0xAA00 and then 0xAA01 to FENTRYR, permits changes with FWEPROR = 1 and returns the error check of `fcu_wait_ready`. [high]
- **`0xFFFFE291`** `flash_erase_block` (`sub_FFFFE291`) — Erases flash block `r1` (0 to 19): enters the program mode, switches the lock bits off (FPROTR = 0x5501), takes the block address from the table at RAM 0x780, sends the commands 0x20 and 0xD0 and waits for the end. After success it leaves the program mode. Returns 0, 1 or 2 as described above; a number over 19 gives 1. [high]
- **`0xFFFFE2EF`** `flash_erase_area` (`sub_FFFFE2EF`) — Erases all flash blocks whose area number in the block table equals `r1`, from block 19 down to 0; area 0 is the application, area 1 the boot loader. Each block gets up to 100 tries (0xFFFFE32D). Returns 0 when all are erased and 1 after the first block that failed. The updater calls it with 0; `sub_FFFFE0D4` would call it with 1, but no caller of that was found. [high]
- **`0xFFFFE0D9`** `boot_ram_copy_bytes` (`sub_FFFFE0D9`) — Copies r3 bytes from r2 to r1. It belongs to the block that the boot loader copies to RAM and runs there at address 0x5. [high]
- **`0xFFFFE1C4`** `boot_ram_fcu_prepare` (`sub_FFFFE1C4`) — Prepares the flash control unit: disables its interrupts, leaves erase/program mode if active, enables FCU RAM (0xC401), copies the 8 KB FCU firmware from 0xFEFFE000 to 0x007F8000, then enters P/E mode, sets PCKAR = 0x31 (0x007FFFE8), issues the peripheral-clock notification command (`0xE9`, `0x03`, three `0x0F0F` words, `0xD0`), waits via `fcu_wait_ready(0x326)` and leaves P/E mode. Runs from RAM at 0xF0 and returns 0, 1 or 2. [high]
