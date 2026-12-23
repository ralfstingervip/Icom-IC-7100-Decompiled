# Screen manager

The screen manager keeps track of the page that is shown on the display (`0xC0D9`), the way back, and everything that has to be stopped or prepared when the page changes. All pages, from the base screens to the last set-mode editor, are described by two ROM tables. Most functions in this file are the small "enter" callbacks of these tables.

## How it works

### Definition tables

Table `0xFFF85ED0` describes screens 00-24 (hex), table `0xFFF86248` screens 25-D1. Each entry has 24 bytes:

| Offset | Meaning |
|---|---|
| +00 | group (`0x36A8`); the quick menu and the renderer use it |
| +02 | parent screen; FFFF = return to `0xC0DB` (screens 25-D1: whether the page is kept on the way back) |
| +04 | value for `0xC0DB`, the last function panel; FFFF = no change |
| +06 | key set (screens 00-24, `0x36AC`) or menu number (screens 25-D1, `0x36AD`) |
| +08 | enter callback |
| +0C | "may this row be opened?" callback (screens 25-D1) |
| +10 | flags, see below |

| Bits of +10 | Action when the screen opens |
|---|---|
| 31-30 | stop keyer memory: 1 = only from panel 11, 2 = always |
| 29-28 | stop voice transmission: 1 = from panel 0E, 2 = when coming from a base screen, 3 = always |
| 27-26 | stop DTMF: 1 = from panel 19, 2 = always |
| 25-24 | stop RTTY memory: 1 = from panel 12, 2 = always |
| 23 / 22 | stop the scope / leave the bandwidth adjustment |
| 21 / 20 | stop a VFO or program scan / a memory or DR scan |
| 19 / 18 | stop the tone scan / switch the SWR graph off |
| 12-11, 10-9 | D-STAR text ticker allowed; kind of list |
| 7-4, 3 | dial behaviour; page is a text or number editor |

### Opening and closing

`screen_open(n)` stores the present screen on the stack `0xC0E0` (depth `0xC0F4`) if the new one is a menu page. It then carries out the flags, copies the attributes to `0x36A8`-`0x36AD` and calls the enter callback. The base screens 00-24 do not use the stack; they have a fixed parent.

`screen_close` goes one level back and calls the same code with "returning" set. Every callback can test this in `0xD922` (0 = opened, not 0 = returned), so that a list keeps its cursor when the user comes back from an editor. `screen_close_all` repeats this until the stack is empty.

### List pages

A page with a variable list sets `0x3428` (first visible row or pointer) and `0x342A` (number of the last row), and calls `menu_list_build` (FFF2B8AD) with 1. Fixed set-mode pages use `screen_enter_menu`, which calls the same function with 0 so that it takes the item table of the menu number.

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| `0xC0D9` | present screen | `screen_open` |
| `0xC0DB`, `0xC0DE` | last function panel, parent for the restart | `screen_open`, `screen_restore_at_start` |
| `0xC0E0`, `0xC0F4` | stack of screens, depth | `screen_close` |
| `0xC0F5`-`0xC0FB` | saved screens of the normal and DR side during priority watch | `screen_close` |
| `0x36A8`-`0x36AE` | attributes of the present screen; previous screen | `screen_open` |
| `0x3420`, `0x3428`, `0x342A` | cursor row, first row, last row of the list | list callbacks |
| `0x341E` | setting that the value editor (screen 26) shows | `screen_dial_type` |
| `0xD922` | 0 = page opened, 1 = returned to | all callbacks |
| `0xD921` | set while the SCOPE key opens the scope page | `screen_enter_scope` |

## Interfaces

- In: nearly every key handler, CI-V (setting commands close or refresh pages), clone mode, the SD card code.
- Out: list modules for DV call signs, repeaters, history and GPS memories (`FFF4Bxxx`-`FFF56xxx`), the file task (`FFF6Bxxx`), the text editor (`FFF2D05F(record, index)`), the display renderer (`0xD5AB` b4).

## Open questions

- `FFF3C2E8`, directly after `screen_close_all`, was not listed by IDA. It closes the page if one of the popups 03, 05, 06 or 07 is shown.
- Resolved: `0xC0F5`/`0xC0F7` hold the saved pre-DR screen and base panel (`screen_enter_dr` `0xFFF3C37C`, `screen_leave_dr` `0xFFF3C392`, `screen_swap_dr_priority` `0xFFF3C3AD`), while `0xC0F9`/`0xC0FB` hold the parked DR screen and base panel during VFO/DR priority watch (`screen_swap_dr_priority` `0xFFF3C3AD`, `M09_screens_and_setting_callbacks.md`).

## Functions

- **`0xFFF3AFB0`** `screen_enter_none` (`sub_FFF3AFB0`) — Enter callback of the 22 simple base pages (M-1 to M-3, MODE, FILTER, meter, SCAN and others): there is nothing to prepare. [high]
- **`0xFFF3AFB1`** `ts_row_is_upper_page` (`sub_FFF3AFB1`) — Returns 1 for tuning step rows above 8; tells which half of the TS popup is shown. [high]
- **`0xFFF3AFB9`** `screen_enter_ts` (`sub_FFF3AFB9`) — Screen 05, tuning step popup: selects the page (0xD920) that contains the present step of this mode group (0xC177). [high]
- **`0xFFF3AFD2`** `screen_enter_band_finp` (`sub_FFF3AFD2`) — Screens 06 (band), 07 (direct frequency entry) and 0C (DSQL): leaves the watched channel of the priority watch first. [high]
- **`0xFFF3AFD6`** `screen_enter_scope` (`sub_FFF3AFD6`) — Screen 17, SCOPE: stops a scan if the page was opened with the key and starts a single sweep. If a scan runs and the page was not opened with the key it only clears the picture, and on the watched channel the sweep is postponed (0x8FA). [high]
- **`0xFFF3B01E`** `screen_enter_rtty_decode` (`sub_FFF3B01E`) — Screens 12 and 13, RTTY decode: when coming from panel 01 (M-2), switches the Twin Peak Filter on. [high]
- **`0xFFF3B030`** `screen_enter_rtty_memory_panel` (`sub_FFF3B030`) — Screen 14, RTTY memory panel: an empty function of its own. [high]
- **`0xFFF3B031`** `screen_enter_memo_panel` (`sub_FFF3B031`) — Screen 16, MEMO panel: restarts the scrolling memory name. [high]
- **`0xFFF3B037`** `screen_enter_level_popup` (`sub_FFF3B037`) — Screens 15 COMP, 1A VOX, 1B BK-IN, 1C NB, 1D and 1E NR: loads the values of the level popup (FFF3CF18, FFF3CF8C) and clears old dial counts. [high]
- **`0xFFF3B047`** `screen_enter_agc` (`sub_FFF3B047`) — Screen 0A, AGC popup: only throws away dial counts. [high]
- **`0xFFF3B04B`** `screen_enter_tone` (`sub_FFF3B04B`) — Screen 0B, TONE: leaves the watched channel and chooses the tone type 0xD60F, from the running tone scan or from the tone mode of the active state (none counts as repeater tone). [high]
- **`0xFFF3B08F`** `screen_enter_swr` (`sub_FFF3B08F`) — Screen 18, SWR: switches the SWR graph function on with FFF3E411(1). [high]
- **`0xFFF3B095`** `screen_enter_d1` (`sub_FFF3B095`) — Screen 22, DR panel D-1: restarts the blinking of the selected field. [high]
- **`0xFFF3B09B`** `screen_enter_d2` (`sub_FFF3B09B`) — Screen 23, DR panel D-2: does the same as D-1. [high]
- **`0xFFF3B0A1`** `screen_enter_dr_memory_write` (`sub_FFF3B0A1`) — Screen 24, memory write in DR mode: proposes the stored bank and channel (word at 0xBBB5), loads its preview if it is not blank and restarts the blinking. [high]
- **`0xFFF3B0D7`** `screen_enter_menu` (`sub_FFF3B0D7`) — Standard enter callback of 56 fixed set-mode pages: builds the item list for the menu number and clears dial counts. Other callbacks end in it. [high]
- **`0xFFF3B0E1`** `screen_enter_keyer_memory` (`sub_FFF3B0E1`) — Screen 2B KEYER MEMORY (display of one memory): notes the memory number, row + 1, in 0xC10B. [high]
- **`0xFFF3B101`** `screen_enter_rtty_memory` (`sub_FFF3B101`) — Screen 2F RTTY MEMORY: stores the memory number in bits 5-2 of 0xC10F. [high]
- **`0xFFF3B12E`** `screen_enter_play_folders` (`sub_FFF3B12E`) — Screen 34 PLAY FILES: orders the file task to read the folder list and sets the list limits from its counters. The file code FFF697B6 calls it again. [high]
- **`0xFFF3B164`** `screen_enter_play_files` (`sub_FFF3B164`) — Screen 35, files of one folder: like the folder list, but with the file counters; it stops if another page is shown in the meantime. [high]
- **`0xFFF3B1A8`** `screen_enter_voice_player` (`sub_FFF3B1A8`) — Screen 36 VOICE PLAYER: leaves the watched channel and calls the player start routine FFF6BB56, only when the page is opened. [high]
- **`0xFFF3B1BC`** `screen_enter_voice_record` (`sub_FFF3B1BC`) — Screens 38 VOICE TX RECORD and 3C DV Auto Reply: prepares the recorder display; screen 3C calls FFF6BE3A(1) first. Also requests an update of the IF DSP parameters. [high]
- **`0xFFF3B1F6`** `screen_enter_split_dup` (`sub_FFF3B1F6`) — Screen 43 SPLIT/DUP: leaves the watched channel, then a normal menu page. [high]
- **`0xFFF3B1FD`** `screen_enter_setting_files` (`sub_FFF3B1FD`) — Screens 72 SAVE SETTING and 73 LOAD SETTING: starts reading the list of setting files on the SD card; on return it rebuilds the list and gives the file task command 0x28 if its state is 3 or 4. The part from FFF3B225 is a shared inner entry. [high]
- **`0xFFF3B24C`** `screen_enter_load_file` (`sub_FFF3B24C`) — Screen 74 LOAD FILE: resets the load state through FFF6B22F and shows the fixed list. [high]
- **`0xFFF3B265`** `screen_enter_load_option` (`sub_FFF3B265`) — Screen 75 LOAD OPTION: the same code in a separate copy; FFF6B22F clears other flags for this screen. [high]
- **`0xFFF3B27E`** `screen_enter_gps_groups` (`sub_FFF3B27E`) — Screen 7A GPS MEMORY, list of groups: resets the list module for normal use, then sets the length (one row more in use 1, the alarm group). The part from FFF3B28F is shared with screens 7F to 82. [high]
- **`0xFFF3B2CC`** `screen_enter_gps_memories` (`sub_FFF3B2CC`) — Screen 7B, memories of one GPS group: sets the length, with one extra row in Move mode and one in alarm group mode; an empty group still has one row. [high]
- **`0xFFF3B325`** `screen_enter_gps_mem_menu` (`sub_FFF3B325`) — Screen 7C GPS MEMORY, one memory: cursor to the top and loads the memory data. [high]
- **`0xFFF3B345`** `screen_enter_gps_mem_edit` (`sub_FFF3B345`) — Screen 7D GPS MEMORY EDIT: the cursor starts on row 3 when the list module is in use 5. On return it passes the group 0xF209 to FFF5BBBF if one is set. [high]
- **`0xFFF3B383`** `screen_enter_gps_mem_move` (`sub_FFF3B383`) — Screen 7E, moving a GPS memory: remembers the source entry, then uses the memory list code from FFF3B2DB. [high]
- **`0xFFF3B395`** `screen_enter_alarm_group` (`sub_FFF3B395`) — Screen 7F GROUP, alarm on all memories of a group: list module in use 1. [high]
- **`0xFFF3B3A9`** `screen_enter_alarm_memory` (`sub_FFF3B3A9`) — Screen 80 MEMORY, alarm on a single memory: list module in use 2. [high]
- **`0xFFF3B3BD`** `screen_enter_gps_mem_compare` (`sub_FFF3B3BD`) — Screen 81, choosing a memory from the position display: use 3. [high]
- **`0xFFF3B3D1`** `screen_enter_gps_mem_select` (`sub_FFF3B3D1`) — Screen 82, choosing the GPS memory (use 4); on return the list data is loaded again. [high]
- **`0xFFF3B3EA`** `screen_enter_call_sign` (`sub_FFF3B3EA`) — Screen 83 CALL SIGN: leaves the watched channel, puts the cursor at the top and calls FFF4BC42 of the call sign module. [high]
- **`0xFFF3B40E`** `screen_enter_your_select` (`sub_FFF3B40E`) — Screen 84 YOUR SELECT: puts the cursor on the source of the present destination: 0 for CQCQCQ or unknown, 1 or 2 for a repeater or Your memory, depending on whether a repeater is in use. [high]
- **`0xFFF3B4A0`** `screen_enter_rpt2_select` (`sub_FFF3B4A0`) — Screen 85 RPT2 SELECT: builds the list of possible repeaters from RPT1 and RPT2 of the present state. [high]
- **`0xFFF3B4ED`** `screen_enter_my_call_sign` (`sub_FFF3B4ED`) — Screens 86 and A1 MY CALL SIGN: six rows, the cursor on the active own call sign (0xC798). [high]
- **`0xFFF3B52D`** `screen_enter_rpt_group_cs` (`sub_FFF3B52D`) — Screen 87 REPEATER GROUP as called from the call sign screen (list use 3). [high]
- **`0xFFF3B566`** `screen_enter_yourmem_cs` (`sub_FFF3B566`) — Screen 88 YOUR CALL SIGN as a selection for the call sign screen: the cursor goes to the entry in use, and in split or without a repeater setting unusable entries are skipped. [high]
- **`0xFFF3B5DE`** `screen_enter_rx_history_list` (`sub_FFF3B5DE`) — Screens 89 and 9A, RX history as a selection list; first row and length come from the history module (FFF566FB, FFF566ED). [high]
- **`0xFFF3B604`** `screen_enter_tx_history_list` (`sub_FFF3B604`) — Screens 8A, 9B and 9F TX HISTORY; FFF53238 of the history module also calls it to rebuild the list. [high]
- **`0xFFF3B62C`** `screen_enter_rx_history` (`sub_FFF3B62C`) — Screen 8B RX HISTORY: opens the list with FFF4B341; on return it only refreshes it. [high]
- **`0xFFF3B63F`** `screen_enter_rx_history_detail` (`sub_FFF3B63F`) — Screen 8C, details of a received call: if the entry has a valid position, it is given to the GPS code (FFF548F6), otherwise the position display is cleared. [high]
- **`0xFFF3B68B`** `screen_enter_rx_cs` (`sub_FFF3B68B`) — Screen 8D RX>CS: list from its first row. Unlike the other lists it keeps the dial counts. [high]
- **`0xFFF3B6A6`** `screen_enter_rpt_list` (`sub_FFF3B6A6`) — Screen 8E RPT LIST: loads the repeaters of the group chosen in the previous list; the skip and delete functions FFF50D34 and FFF50E1C call it again. [high]
- **`0xFFF3B6FA`** `screen_enter_to_select` (`sub_FFF3B6FA`) — Screen 97 TO SELECT of the DR mode: cursor on the present kind of destination, clears the text buffer of the last selection (FFF4C953). [high]
- **`0xFFF3B71C`** `screen_enter_rpt_group_to` (`sub_FFF3B71C`) — Screen 98 REPEATER GROUP for the TO field (list use 2), rebuilt on return. [high]
- **`0xFFF3B75A`** `screen_enter_yourmem_to` (`sub_FFF3B75A`) — Screen 99 YOUR CALL SIGN for the TO field: cursor on the entry stored for DR. [high]
- **`0xFFF3B7AF`** `screen_enter_from_select` (`sub_FFF3B7AF`) — Screen 9C FROM SELECT: like TO SELECT, but the cursor comes from the FROM source (FFF4D0D3). [high]
- **`0xFFF3B7D1`** `screen_enter_rpt_group_from` (`sub_FFF3B7D1`) — Screen 9D REPEATER GROUP for the FROM field (list use 1). [high]
- **`0xFFF3B80F`** `screen_enter_near_repeater` (`sub_FFF3B80F`) — Screen 9E NEAR REPEATER: shows the notice "GPS is invalid" if no position is known and starts the search with FFF4D153. An empty list keeps one row. [high]
- **`0xFFF3B86F`** `screen_enter_yourmem_move` (`sub_FFF3B86F`) — Screen A3, moving a Your call sign: remembers the source and adds one row to the list as the last destination. [high]
- **`0xFFF3B899`** `screen_enter_rpt_move` (`sub_FFF3B899`) — Screen A4, moving a repeater: the counterpart in the repeater list. [high]
- **`0xFFF3B8C3`** `screen_enter_rpt_group_edit` (`sub_FFF3B8C3`) — Screen A6 REPEATER GROUP in the DV MEMORY menu, used for editing (list use 0). [high]
- **`0xFFF3B8FC`** `screen_enter_yourmem_edit_list` (`sub_FFF3B8FC`) — Screen A7 YOUR CALL SIGN in the DV MEMORY menu; also called after deletion, so it accepts an empty list. [high]
- **`0xFFF3B93D`** `screen_enter_yourmem_edit` (`sub_FFF3B93D`) — Screen A8 YOUR CALL SIGN EDIT: the cursor starts on row 1 for the edit reasons 3 to 6 of FFF53E99, else on row 0. [high]
- **`0xFFF3B965`** `screen_enter_yourmem_detail` (`sub_FFF3B965`) — Screen 96 YOUR CALL SIGN, one entry: loads it with FFF53C7A, then a normal menu page. [high]
- **`0xFFF3B96C`** `screen_enter_rpt_edit` (`sub_FFF3B96C`) — Screen A9 REPEATER LIST EDIT: copies offset and flags of the entry to the edit cells; the cursor starts on row 2 for the edit reasons 7 to 9 of FFF51462. [high]
- **`0xFFF3B995`** `screen_enter_rpt_entry` (`sub_FFF3B995`) — Screen 95 REPEATER LIST, one entry: loads the repeater record and shows it from the top. [high]
- **`0xFFF3B9AE`** `screen_enter_rpt_detail_from` (`sub_FFF3B9AE`) — Screen 8F REPEATER DETAIL for the FROM repeater: detail source 5. [high]
- **`0xFFF3B9B4`** `screen_enter_rpt_detail_to` (`sub_FFF3B9B4`) — Screen 90 REPEATER DETAIL for the TO field: detail source 4. [high]
- **`0xFFF3B9BA`** `screen_enter_rpt_detail_near` (`sub_FFF3B9BA`) — Screen 91 REPEATER DETAIL opened from the near repeater list: detail source 6. [high]
- **`0xFFF3B9C0`** `screen_enter_rpt_detail_list_from` (`sub_FFF3B9C0`) — Screen 92 REPEATER DETAIL opened from the list while the FROM field is chosen: detail source 2. [high]
- **`0xFFF3B9C6`** `screen_enter_rpt_detail_list_to` (`sub_FFF3B9C6`) — Screen 93, the same for the TO field: detail source 1. [high]
- **`0xFFF3B9CC`** `screen_enter_rpt_detail_txhist` (`sub_FFF3B9CC`) — Screen 94 REPEATER DETAIL opened from the TX history: detail source 10. [high]
- **`0xFFF3B9D2`** `screen_enter_edit_your_name` (`sub_FFF3B9D2`) — Screen AC, text editor for the name of a Your call sign (FFF53EE0). [high]
- **`0xFFF3B9D6`** `screen_enter_edit_your_call` (`sub_FFF3B9D6`) — Screen AD, editor for the Your call sign itself (FFF53F00). [high]
- **`0xFFF3B9DA`** `screen_enter_edit_rpt_name` (`sub_FFF3B9DA`) — Screen AE, editor for the repeater name (FFF514D1). [high]
- **`0xFFF3B9DE`** `screen_enter_edit_rpt_subname` (`sub_FFF3B9DE`) — Screen AF, editor for the repeater SUB NAME (FFF514F1). [high]
- **`0xFFF3B9E2`** `screen_enter_edit_rpt_call` (`sub_FFF3B9E2`) — Screen B0, editor for the repeater call sign (FFF51510). [high]
- **`0xFFF3B9E6`** `screen_enter_edit_rpt_gw` (`sub_FFF3B9E6`) — Screen B1, editor for the gateway call sign (FFF5152F). [high]
- **`0xFFF3B9EA`** `screen_enter_edit_rpt_freq` (`sub_FFF3B9EA`) — Screen B2, number editor for the repeater frequency (FFF51614). [high]
- **`0xFFF3B9EE`** `screen_enter_edit_rpt_offset` (`sub_FFF3B9EE`) — Screen B3, number editor for the offset frequency (FFF516D3). [high]
- **`0xFFF3B9F2`** `screen_enter_edit_rpt_lat` (`sub_FFF3B9F2`) — Screen B4, editor for the latitude of a repeater (FFF5173F). [high]
- **`0xFFF3B9F6`** `screen_enter_edit_rpt_lon` (`sub_FFF3B9F6`) — Screen B5, editor for the longitude of a repeater (FFF517B1). [high]
- **`0xFFF3B9FA`** `screen_enter_gps_position` (`sub_FFF3B9FA`) — Screen 77 GPS POSITION: prepares the texts of the page (FFF30DE9). [high]
- **`0xFFF3B9FE`** `screen_enter_gps_mem_detail` (`sub_FFF3B9FE`) — Screen 78 GPS MEMORY DETAIL: loads the texts of the shown memory (FFF30F0D). [high]
- **`0xFFF3BA02`** `screen_enter_gps_info` (`sub_FFF3BA02`) — Screen 79 GPS INFORMATION: empty, there is nothing to prepare. [high]
- **`0xFFF3BA03`** `screen_enter_edit_gps_group` (`sub_FFF3BA03`) — Screen B6, editor for the name of a GPS memory group (FFF5537F). [high]
- **`0xFFF3BA07`** `screen_enter_edit_gps_name` (`sub_FFF3BA07`) — Screen B7, editor for the name of a GPS memory (FFF553C0). [high]
- **`0xFFF3BA0B`** `screen_enter_edit_gps_lat` (`sub_FFF3BA0B`) — Screen B8, editor for the latitude of a GPS memory (FFF5540B). [high]
- **`0xFFF3BA0F`** `screen_enter_edit_gps_lon` (`sub_FFF3BA0F`) — Screen B9, editor for the longitude of a GPS memory (FFF5547E). [high]
- **`0xFFF3BA13`** `screen_enter_tx_message` (`sub_FFF3BA13`) — Screen A2 TX MESSAGE: six rows with the cursor on the active message (0xC797). [high]
- **`0xFFF3BA4F`** `screen_enter_edit_callsigns` (`sub_FFF3BA4F`) — Screens BA-BD, editors for MY, YOUR, RPT1 and RPT2; all four use FFF4C198. [high]
- **`0xFFF3BA53`** `screen_enter_edit_rpt_group` (`sub_FFF3BA53`) — Screen BE, editor for a repeater group name (FFF51119). [high]
- **`0xFFF3BA57`** `screen_enter_direct_ur` (`sub_FFF3BA57`) — Screen BF DIRECT INPUT(UR) of the DR mode (FFF4C817). [high]
- **`0xFFF3BA5B`** `screen_enter_direct_rpt` (`sub_FFF3BA5B`) — Screen C0 DIRECT INPUT(RPT) (FFF4C837). [high]
- **`0xFFF3BA5F`** `screen_enter_edit_tx_message` (`sub_FFF3BA5F`) — Screen C1, editor for a DV TX message (FFF4DF5F). [high]
- **`0xFFF3BA63`** `screen_enter_gps_alarm` (`sub_FFF3BA63`) — Screen 5A GPS ALARM: formats the name of the present alarm target (FFF316AD), then a menu page. [high]
- **`0xFFF3BA6A`** `screen_enter_alarm_select` (`sub_FFF3BA6A`) — Screen 5B ALARM SELECT: cursor on the present alarm kind (0xD189). [high]
- **`0xFFF3BA87`** `screen_refresh_alarm_select` (`sub_FFF3BA87`) — Shows the ALARM SELECT page again after "Default" was used; sets the cursor without the test for return. [high]
- **`0xFFF3BA98`** `screen_enter_gps_tx_set` (`sub_FFF3BA98`) — Screens 5D (DV-G) and 5E (DV-A): sets item 0x91, GPS TX Mode, as the present setting before the page is built. [high]
- **`0xFFF3BAA5`** `screen_symbol_list_build` (`sub_FFF3BAA5`) — Builds the four-row list of D-PRS symbols. The CI-V setting command FFF0911D also calls it. [high]
- **`0xFFF3BAC5`** `screen_enter_symbol_list` (`sub_FFF3BAC5`) — Screen 6D GPS-A Symbol: cursor on the symbol in use (0xC3AA), then `screen_symbol_list_build`. [high]
- **`0xFFF3BAE0`** `screen_enter_band_edges` (`sub_FFF3BAE0`) — Screen 6C User Band Edge: resets the list rows and shows up to 30 rows. [high]
- **`0xFFF3BB16`** `screen_enter_edit_band_edge` (`sub_FFF3BB16`) — Screen C7: number editor record 1, band edge of the selected row. The ROM code of this function is a tail shared by the following callbacks. [high]
- **`0xFFF3BB26`** `screen_enter_edit_man_lat` (`sub_FFF3BB26`) — Screen C8 LATITUDE of the manual position: editor record 0B. [high]
- **`0xFFF3BB2E`** `screen_enter_edit_man_lon` (`sub_FFF3BB2E`) — Screen C9 LONGITUDE of the manual position: editor record 0C. [high]
- **`0xFFF3BB36`** `screen_enter_edit_man_alt` (`sub_FFF3BB36`) — Screen CA ALTITUDE of the manual position: editor record 0D. [high]
- **`0xFFF3BB3E`** `screen_enter_edit_keyer` (`sub_FFF3BB3E`) — Screen CC: text editor record 5 with the keyer memory number from 0xC10B. [high]
- **`0xFFF3BB4D`** `screen_enter_edit_rtty` (`sub_FFF3BB4D`) — Screen CD: text editor record 6 with the RTTY memory number from 0xC10F. [high]
- **`0xFFF3BB62`** `screen_enter_edit_dtmf` (`sub_FFF3BB62`) — Screen CE: editor record 8, DTMF memory of the selected row; the number is also stored in 0xC10D. [high]
- **`0xFFF3BB8C`** `screen_enter_dtmf_direct` (`sub_FFF3BB8C`) — Screen CF DTMF DIRECT INPUT: editor record 9. [high]
- **`0xFFF3BB94`** `screen_enter_edit_file_name` (`sub_FFF3BB94`) — Screen D0 FILE NAME for saving the settings: editor record 0A. [high]
- **`0xFFF3BB9C`** `screen_enter_edit_memory_name` (`sub_FFF3BB9C`) — Screen CB MEMORY NAME: editor record 4 for channel row + 1. [high]
- **`0xFFF3BBAE`** `screen_enter_edit_voice_name` (`sub_FFF3BBAE`) — Screen 39: editor record 7, name of the voice TX memory in the selected row. [high]
- **`0xFFF3BBBE`** `screen_enter_value_editor` (`sub_FFF3BBBE`) — Screen 26, the common value editor of all settings: for the items 79 and 7A (language) it first calls `language_edit_begin`, then `setting_editor_prepare` loads the value. [high]
- **`0xFFF3BBE4`** `screen_enter_memory_list` (`sub_FFF3BBE4`) — Screen 29 MEMORY LIST: 109 rows with the cursor on the present channel. [high]
- **`0xFFF3BC1F`** `screen_enter_dtmf_memory` (`sub_FFF3BC1F`) — Screen 67 DTMF MEMORY: 16 rows, cursor on the memory used last (0xC10D). [high]
- **`0xFFF3BC5C`** `screen_enter_edit_gps_message` (`sub_FFF3BC5C`) — Screen C2 GPS Message: text editor record 0E. [high]
- **`0xFFF3BC64`** `screen_enter_edit_unproto` (`sub_FFF3BC64`) — Screen C3 Unproto Address: text editor record 0F. [high]
- **`0xFFF3BC6C`** `screen_enter_edit_comment` (`sub_FFF3BC6C`) — Screen C4 Comment of the D-PRS data: text editor record 10. [high]
- **`0xFFF3BC75`** `screen_enter_edit_dup_offset` (`sub_FFF3BC75`) — Screen C5 DUP Offset: number editor record 2 with the index from 0xD5AE. [high]
- **`0xFFF3BC83`** `screen_enter_edit_split_offset` (`sub_FFF3BC83`) — Screen C6 SPLIT Offset: number editor record 3. [high]
- **`0xFFF3BC8B`** `screen_enter_manual_position` (`sub_FFF3BC8B`) — Screen AA MANUAL POSITION: menu 5A, with the row count from the menu table and the cursor at the top. [high]
- **`0xFFF3BCC8`** `screen_enter_manual_position_edit` (`sub_FFF3BCC8`) — Screen AB MANUAL POSITION EDIT: copies the 12 bytes of the stored position (0xD17B) into the edit buffer 0xAF7C, then shows menu 5B. [high]
- **`0xFFF3BD16`** `screen_enter_swr_set` (`sub_FFF3BD16`) — Screen 69 SWR GRAPH SET: calls `swr_plot_write_jump` (`0xFFF3E8B1`, `M09_operating_state_dr_and_swr.md`) to save the SWR plot to EEPROM and shows the menu page. [high]
- **`0xFFF3BD1D`** `screen_definition` (`sub_FFF3BD1D`) — Returns the address of the 24-byte definition of a screen from one of the two tables. [high]
- **`0xFFF3BD44`** `screen_is_dial_level_page` (`sub_FFF3BD44`) — Returns 1 for screens 20 (MIC gain/RF power) and 21 (key speed/pitch), where the knobs set levels. Leaving them requests a hardware refresh. [high]
- **`0xFFF3BD55`** `screen_uses_knob` (`sub_FFF3BD55`) — Returns 1 if the memory knob belongs to the page: the popups 03, 05, 06 and 07 and all menu pages except the memory list 29. [high]
- **`0xFFF3BD76`** `screen_stops_voice_tx` (`sub_FFF3BD76`) — True if the flags of a screen demand that voice transmission always stops (value 3); the voice TX memory key tests it. [high]
- **`0xFFF3BD89`** `screen_dial_type` (`sub_FFF3BD89`) — Returns how the main dial works on a page: 0 on base screens, otherwise the upper half of flag byte +13. For the value editor (screen 26) it depends on the type of the setting. [high]
- **`0xFFF3BDDB`** `screen_is_symbol_editor` (`sub_FFF3BDDB`) — Returns 1 while the value editor shows one of the four D-PRS symbols (settings AC-AF). [high]
- **`0xFFF3BE02`** `screen_is_text_editor` (`sub_FFF3BE02`) — True for pages with a text or number editor (flag byte +13, bit 3). [high]
- **`0xFFF3BE10`** `screen_is_rx_history_select` (`sub_FFF3BE10`) — Returns 1 for the pages 89, 8D and 9A that show the received call signs for selection. [high]
- **`0xFFF3BE25`** `screen_list_kind` (`sub_FFF3BE25`) — Returns bits 2-1 of flag byte +12: the kind of list, for instance fixed menu or dynamic rows. [high]
- **`0xFFF3BE33`** `screen_not_tx_tone_page` (`sub_FFF3BE33`) — Returns 0 on the TX tone control pages 4F-53 and for the settings 45-52 in the value editor, otherwise 1. The XFC toggle and FFF4184B test it. [med]
- **`0xFFF3BE6C`** `screen_is_dup_offset_with_split` (`sub_FFF3BE6C`) — Returns 1 on the DUP Offset editor while 0xD3BE.6 is set (split or duplex active). [med]
- **`0xFFF3BE81`** `screen_xfc_case` (`sub_FFF3BE81`) — Returns the XFC case for a given screen while 0xD3BE.6 is set: 1 for RX>CS (8D) or DUP Offset (C5), 2 if the CALL SIGN page (83) is in the stack, else 0. [med]
- **`0xFFF3BEB5`** `screen_blocks_scan` (`sub_FFF3BEB5`) — Returns 1 while a repeater detail (8F, 90), SWR GRAPH SET, CALL SIGN or SPLIT/DUP page is open or, for the last three, in the stack; scan and priority watch then wait. [high]
- **`0xFFF3BEEE`** `screen_allows_ticker` (`sub_FFF3BEEE`) — Returns 1 if the D-STAR ticker may use the display now (else 0): a base screen with the right flag bit (`param_1` = 0 tests bit 12 of +0x10, non-zero tests bit 11), no quick menu, and no message except one that disappears by itself. [high]
- **`0xFFF3BF39`** `screen_quick_item_list` (`sub_FFF3BF39`) — Returns the address of field +14 of a menu page, which the row filter of quick menu 0C uses to tell the items that fit the page. Pages 6C, AA and CA use the fixed string 0xFFF9CA4D in one state of the row, page CE in the other. [high]
- **`0xFFF3BF6F`** `screen_close` (`sub_FFF3BF6F`) — Goes one level back. The target is the parent of a base screen or the top of the stack. It ends the module of the page that is left (direct frequency entry, Your memory, repeater list, history, GPS position, near list, USB function setting) and opens the target as "returning". During priority watch it returns to the panel that was saved for that side. [high]
- **`0xFFF3C09E`** `screen_restore_at_start` (`sub_FFF3C09E`) — Start-up: with argument 0 a menu page is replaced by its base screen and the stack is emptied; otherwise the page is kept. [high]
- **`0xFFF3C0CE`** `screen_row_blocked_query` (`sub_FFF3C0CE`) — Calls the +0C callback of a menu page with the beep-code pointer and returns its result; without a callback writes beep code 1 through the pointer and returns 0 (not blocked). [high]
- **`0xFFF3C0ED`** `screen_open` (`sub_FFF3C0ED`) — Opens a screen: manages the stack, stops the functions named in the flags, loads the attributes and calls the enter callback. Unknown numbers above D1 become screen 0. The inner entry FFF3C13B(screen, returning) is used by `screen_close`. [high]
- **`0xFFF3C2D6`** `screen_close_all` (`sub_FFF3C2D6`) — Closes menu pages one by one until the stack is empty. [high]
