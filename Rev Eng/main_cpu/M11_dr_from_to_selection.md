# DR mode: FROM and TO selection

In DR mode the user does not enter call signs. They choose an access repeater (FROM) and a destination (TO), and the radio derives the frequency, duplex, UR, R1 and R2 from the two. This code is the interface layer around that selection. It steps FROM and TO with the dial, sets them from the lists (repeater list, near repeaters, Your Call Sign memories, RX and TX history, direct input), and delivers names, calls and "item n of m" texts to the display. It also contains the state of the NEAR REPEATER list (screen 0x9E).

The selection itself is one record at RAM 0xD05C. The functions that read and rebuild it (0xFFF56FD5-0xFFF57A00) and the repeater list (0xFFF58xxx) are in later parts. Many functions here are one-line wrappers around them: they are the public names that the screens and quick menus use.

## How it works

### From selection to call signs

```mermaid
flowchart LR
 A[dial, lists, history, direct input] --> B[DR record 0xD05C]
 B -->|to_apply| T[TO text and call]
 B -->|dr_from_to_operating_state| O[operating state 0xD5C1]
 T -->|dr_call_signs_to_operating_state| O
 O --> R[receiver, transmitter, D-STAR header]
```

After every change of TO the code calls `to_apply` (rebuild the TO text, stop a running voice announcement) and then `sub_FFF3EFEA`, which puts UR/R1/R2 into the operating state. A change of FROM reloads frequency, duplex and offset too (`sub_FFF3EFC1`) and splits a running recording and log entry, because it is a new channel.

### TO types

| Type | Meaning | Data used |
|---|---|---|
| 0 | CQCQCQ, local call | - |
| 1 | gateway CQ to a repeater | u16 repeater index, group |
| 2 | Your Call Sign memory | index 0-199 |
| 3 | call taken from the RX history | text in 0xF709 |
| 4 | call taken from the TX history | text in 0xF709 |
| 5 | direct input, station call | text in the DR record +0x4B |
| 6 | direct input, repeater call | text in the DR record +0x53 |

FROM types: 0 repeater list, 1 near repeater, 2 TX history.

If a history call is also in one of the lists, the list type is used instead (1 or 2), so that a name can be shown. The reverse also exists: when the user stores a call that is at present the TO of type 3-6, `to_relink_new_entry` turns the selection into the list type.

A TO that goes through the gateway needs a FROM repeater with a gateway call. Repeater destinations are therefore refused or hidden when `from_has_gateway` returns 0.

### Dial steps

`dr_step` moves FROM or TO, depending on the focus. FROM walks through all usable repeaters of the list. TO walks inside its own list for types 1 and 2. For types 3-6 the first step goes to the nearest valid entry of the matching list, that is Your Call Sign memories for station calls and the repeater list for '/' calls. CQCQCQ does not step. Lists wrap at both ends. After a step the message line shows "position / count" for 1 s (250 ticks of 4 ms).

When the RX>CS overlay is on (0xFB98 bit 7), TO shows the captured station and does not step at all.

### Direct input

The two editors call `to_direct_ur_commit` or `to_direct_rpt_commit` on OK. The text is not used at once: a background search first looks for it in the Your Call Sign memories and the repeater list. 0xE6D8 bit 7 marks the wait and `to_direct_search_service` finishes the job, with the beep that tells the result. A repeater call is brought to gateway form by putting '/' in front (`JP3YHH A` becomes `/JP3YHHA`). A blank entry gives notice 0x0D "Please set Call Sign.".

### Near repeater list

`near_search_start` sets the busy flag 0x132C; the search itself runs in the storage and calculation task (`sub_FFF5C7D2`). While it runs, screen 0x9E shows a wait overlay. When it is done, `near_list_service` takes over up to 20 repeaters with distance and direction and draws the first page.

## Key data

DR record (0xD05C, pointer in 0x0FC0):

| Offset | Meaning |
|---|---|
| +0, +1, +2 | IF filter (to 0xD5C5 b7-4), digital squelch (to 0xD5C6 b4-3), tuning step (to 0xD5CF) |
| +3 | focus: 0 FROM, 1 TO |
| +4 | FROM type |
| +5 | u16 FROM index in the repeater list, 0xFFFF none |
| +7 | 63-byte copy of the FROM repeater: frequency, offset (+4), duplex (+8 b7-6), position accuracy (+8 b3-2), skip flag (+9), name 16 (+0xA), sub name 8 (+0x1A), call 8 (+0x22), gateway call 8 (+0x2A), latitude (+0x32), longitude (+0x36), group (+0x3C) |
| +0x43 | FROM group |
| +0x46 | TO type |
| +0x48 | index of the Your Call Sign memory |
| +0x49 | u16 repeater index of TO |
| +0x4B, +0x53 | direct input texts, station and repeater |
| +0x5B | 63-byte record of TO: name at +0x65, call at +0x7D |
| +0x97 | TO group |

| Address | Meaning | Evidence |
|---|---|---|
| 0xBF33 | DR mode on | 0xFFF4C9CA |
| 0xFB98 b7 | RX>CS overlay active | `sub_FFF5A82B` |
| 0xF709 | history call used as TO | 0xFFF4D377 |
| 0xE6D6, 0xE6D7, 0xE9D9 | message line: active, kind (0 none, 1 position, 2 group), 4 ms counter | 0xFFF4DAC9, 0xFFF52675 |
| 0xE6D8, 0xE6D9 | direct input: b7 search running, b6 repeater form; 8 characters | 0xFFF4CEA3 |
| 0xE6E1 b7 | redraw when the UR name has been found | 0xFFF4C985 |
| 0x3AB9, 0x3ABD, 0x3AFD, 0x3B1D | near list page: row numbers, names 16 x 4, calls 8 x 4, position accuracy 4 | 0xFFF4C771 |
| 0x3B24, 0x3B26, 0x3B28 | near list: cursor, count, waiting | 0xFFF4C6B3 |
| 0x12A0, 0x12C8, 0x1318, 0x132C | search result: u16 storage number [20], u32 distance x 100 [20], direction [20] (0xFF none), busy flag | 0xFFF4D16E-0xFFF4D1B1 |
| 0x436C, 0xC799 | number of repeaters (max 900), order table (list index to storage number) | 0xFFF4D1DB |
| 0x6383, 0x63F4 | bitmaps: usable as access repeater, has a gateway | 0xFFF4D11F, 0xFFF4D283 |
| 0x3F4C, 0x3F74 | name search results of the TX history, FROM [10] and TO [20] | 0xFFF4D381, 0xFFF4D474 |
| 0x3E44 | search result of the direct input | 0xFFF4D5BC |

## Interfaces

- Screens and keys: `M05_voice_history_dr_keys.md` (focus, group and list keys), main dial, scan engine 0xFFF3A786 (steps FROM and skips marked repeaters).
- Quick menu 2 (rows 0x16, 0x17 Group Select, 0x29 Repeater Detail, 0x2A SKIP): the row test 0xFFF37A7E calls `dr_focus_not_from`, `dr_to_group_row_hidden` and `dr_focus_to_not_repeater`.
- Quick menu 3 (row 0x2B Detail) belongs to the near list; its row test 0xFFF37AC0 has its body at 0xFFF4C693.
- Text editor 0xFFF15617: ids 0x13 and 0x14 with the two commit callbacks.
- Near-repeater calculation 0xFFF5C7D2, storage task for the searches 0xFFF4Fxxx.
- No other processor is addressed directly. The result reaches the DV DSP through the operating state.

## Open questions

- 0x3AB8 is only ever cleared, so its purpose is unknown.
- Several wrappers have no caller at all: 0xFFF4C645, 0xFFF4D105, 0xFFF4D234, 0xFFF4D367, 0xFFF4D37B, 0xFFF4D3DF, 0xFFF4D80A, 0xFFF4D831. They look like unused parts of a common interface.

## Functions

- **`0xFFF4C62F`** `near_list_init` (`sub_FFF4C62F`) — Clears cursor, count and waiting flag of the near repeater list at start-up. [high]
- **`0xFFF4C645`** `near_list_flag_3ab8_get` (`sub_FFF4C645`) — Returns byte `0x3AB8` (the first byte cleared by `near_list_init` at `0xFFF4C62F`, right before the near-list display cache at `0x3AB9`). Never set and no caller or ROM pointer refers to this getter. [med]
- **`0xFFF4C64E`** `near_list_wait_start` (`sub_FFF4C64E`) — Sets the waiting flag 0x3B28 and moves the cursor to the first row; called when a search is started. [high]
- **`0xFFF4C65B`** `near_list_load_page_at` (`sub_FFF4C65B`) — Loads the page that holds the row given as 16-bit number; jumps into `near_list_load_page`. [high]
- **`0xFFF4C660`** `near_list_wait_cancel_key` (`sub_FFF4C660`) — Key version of the cancel: stops waiting, requests a redraw and returns 4, the normal key beep. [high]
- **`0xFFF4C675`** `near_list_wait_cancel` (`sub_FFF4C675`) — Stops waiting for the search result without a redraw, used when the screen is left. [high]
- **`0xFFF4C680`** `near_list_unavailable` (`sub_FFF4C680`) — Two-byte branch to `near_list_empty_or_busy`, returning 0 when ready with entries or 1 otherwise; the name used by the key handlers. [high]
- **`0xFFF4C682`** `near_list_quick_menu_type` (`sub_FFF4C682`) — Returns the quick-menu type of screen 0x9E: 3 (Detail) if the list has entries, 0 for no menu. [high]
- **`0xFFF4C69E`** `near_list_empty_or_busy` (`sub_FFF4C69E`) — Returns 0 when the search is finished and at least one repeater was found, otherwise 1. [high]
- **`0xFFF4C6B3`** `near_list_service` (`sub_FFF4C6B3`) — Main-loop service: shows the wait overlay on screen 0x9E while the search runs, takes over count and first page when it is done and removes the overlay. [high]
- **`0xFFF4C749`** `near_list_waiting` (`sub_FFF4C749`) — Returns the waiting flag 0x3B28. [high]
- **`0xFFF4C753`** `near_list_set_cursor` (`sub_FFF4C753`) — Writes the selected row of the near list to 0x3B24. [high]
- **`0xFFF4C75D`** `near_list_get_cursor` (`sub_FFF4C75D`) — Returns the selected row of the near list from 0x3B24. [high]
- **`0xFFF4C767`** `near_list_count` (`sub_FFF4C767`) — Returns the number of repeaters found (0x3B26), 0-20. [high]
- **`0xFFF4C771`** `near_list_load_page` (`sub_FFF4C771`) — Loads the four rows of the page that contains R1: number, name, call and accuracy of the stored position. Rows past the end are blanked. [high]
- **`0xFFF4C817`** `to_direct_ur_editor_start` (`sub_FFF4C817`) — Starts the text editor (id 0x13, 8 characters) for a station call as TO, working in the DR record at +0x4B, with `to_direct_ur_commit` as OK function. [high]
- **`0xFFF4C837`** `to_direct_rpt_editor_start` (`sub_FFF4C837`) — Starts the text editor (id 0x14, 8 characters) for a repeater call as TO (+0x53), with `to_direct_rpt_commit` as OK function. [high]
- **`0xFFF4C857`** `near_list_copy_to_display` (`sub_FFF4C857`) — Copies the visible page to the renderer and adds distance (unit from 0xC34E) and direction. The distance gets the "not exact" style if it is 0 or if a repeater with approximate position is nearer than 5 km. [high]
- **`0xFFF4C909`** `near_list_selected_record` (`sub_FFF4C909`) — Copies the 63-byte repeater record under the cursor to the caller for the detail page; converts the storage number of the result to a list index first. [high]
- **`0xFFF4C92A`** `near_list_selected_distance` (`sub_FFF4C92A`) — Writes distance (in 0.1 m) to `*R1` and direction code to `*R2` for the repeater under the cursor on the detail page (`void`). [high]
- **`0xFFF4C953`** `to_entry_clear` (`sub_FFF4C953`) — Forgets a direct input that is still being searched: clears the flags in 0xE6D8, its 8 characters and the pending redraw flag. [high]
- **`0xFFF4C976`** `to_entry_search_running` (`sub_FFF4C976`) — Returns 0xE6D8 bit 7: a direct input is waiting for its search result. [high]
- **`0xFFF4C985`** `dr_call_name_service` (`sub_FFF4C985`) — Main-loop service: finishes direct inputs and restarts the scrolling DR lines when the name of the UR call has been found. [high]
- **`0xFFF4C9B8`** `dr_call_name_refresh_request` (`sub_FFF4C9B8`) — Sets 0xE6E1 bit 7, so that the DR lines are redrawn after the name search. [high]
- **`0xFFF4C9C2`** `dr_mode_bytes_default` (`sub_FFF4C9C2`) — Writes 02 00 00 to the 3-byte mode block at `*R1` (the first three bytes of the DR record) when defaults are loaded. [med]
- **`0xFFF4C9CA`** `dr_validate_if_active` (`sub_FFF4C9CA`) — In DR mode checks that FROM and TO still point to existing entries and corrects them (`R1 = 0` checks TO only); returns 0 outside DR mode, otherwise non-zero if there is no usable access repeater. [high]
- **`0xFFF4C9E2`** `dr_validate_from` (`sub_FFF4C9E2`) — Checks FROM (and TO) in any case; returns non-zero if there is no usable access repeater. [high]
- **`0xFFF4C9E8`** `dr_from_to_operating_state` (`sub_FFF4C9E8`) — Loads the FROM repeater into the operating state 0xD5C1: frequency, duplex, offset, step, mode DV, and the call signs. [high]
- **`0xFFF4CA6D`** `dr_call_signs_to_operating_state` (`sub_FFF4CA6D`) — Derives UR, R1 and R2 from FROM and TO (`sub_FFF5785E`) and stores only these three in the operating state. [high]
- **`0xFFF4CAAB`** `dr_from_operating_state_back` (`sub_FFF4CAAB`) — Copies frequency, IF filter, duplex, offset and step from the operating state back to the DR record, so changes made in DR mode are kept. [high]
- **`0xFFF4CAF6`** `dr_validate_and_load` (`sub_FFF4CAF6`) — Checks the selection and, if there is a usable FROM in DR mode, loads it into the operating state; returns non-zero if there is no usable FROM. [high]
- **`0xFFF4CB17`** `dr_from_changed` (`sub_FFF4CB17`) — Returns 1 if the FROM index no longer belongs to the stored repeater call, for example after the list was edited. [high]
- **`0xFFF4CB1B`** `dr_mode_reset` (`sub_FFF4CB1B`) — Loads the default selection (CQCQCQ, no FROM) without erasing the direct input texts and leaves DR mode. Used by VFO reset. [high]
- **`0xFFF4CB27`** `dr_get_focus` (`sub_FFF4CB27`) — Returns the selected field: 0 FROM, 1 TO. [high]
- **`0xFFF4CB2B`** `dr_set_focus` (`sub_FFF4CB2B`) — Selects FROM or TO; a real change also stops a voice announcement. Empties the message line and redraws in every case. [high]
- **`0xFFF4CB5E`** `dr_dial_step` (`sub_FFF4CB5E`) — Entry for the main dial: one step in direction R1, ignored if the repeater list is empty or the RX>CS overlay is on. [high]
- **`0xFFF4CB7D`** `dr_step` (`sub_FFF4CB7D`) — Steps FROM or TO depending on the focus by `R3` entries in direction `R2`, loads the result into the operating state, shows position and count, and returns 1 if the selection changed (0 otherwise). `R1 = 1` is used by scan, which omits the message line and ends scan if nothing could be stepped. [high]
- **`0xFFF4CBF0`** `dr_group_step` (`sub_FFF4CBF0`) — Moves the selected field to the first usable repeater of the next group (0-24) in the direction given and shows the group in the message line. [high]
- **`0xFFF4CC5A`** `dr_from_skip_toggle` (`sub_FFF4CC5A`) — Quick menu "SKIP": inverts the scan skip mark of the FROM repeater in the list and in the DR record. [high]
- **`0xFFF4CC77`** `to_set_cqcqcq` (`sub_FFF4CC77`) — Sets TO to type 0, CQCQCQ, and applies it. [high]
- **`0xFFF4CC86`** `to_set_gateway_cq` (`sub_FFF4CC86`) — Sets TO to type 1 with repeater index R2 in group R1. [high]
- **`0xFFF4CCA9`** `to_set_your_call` (`sub_FFF4CCA9`) — Sets TO to type 2 with Your Call Sign memory R1. [high]
- **`0xFFF4CCC5`** `to_set_direct_ur` (`sub_FFF4CCC5`) — Finishes the direct input of a station call: saves the text and uses type 2 if the search found a memory with the same suffix, otherwise type 5. [high]
- **`0xFFF4CD00`** `to_set_direct_rpt` (`sub_FFF4CD00`) — Finishes the direct input of a repeater call that is not in the list: saves the text and uses type 6. [high]
- **`0xFFF4CD1B`** `to_direct_ur_commit` (`sub_FFF4CD1B`) — OK callback of the UR editor (`R1` text pointer, `R2` beep-byte output pointer). A blank text gives notice 0x0D, sets `*R2 = 2` and returns 0 to keep the editor open; otherwise applies the text, sets `*R2` to 0 (search running), 4 (immediate `CQCQCQ`) or 2 (refused), and returns 2 to close the editor. [high]
- **`0xFFF4CD86`** `to_direct_ur_apply` (`sub_FFF4CD86`) — Evaluates a typed station call (`R1`): `CQCQCQ` sets type 0 at once, everything else starts the name search. Refuses a `'/'` call and returns 1 if FROM has no gateway; otherwise returns 0. [high]
- **`0xFFF4CDCD`** `to_direct_rpt_commit` (`sub_FFF4CDCD`) — OK callback of the RPT editor (`R1` text pointer, `R2` beep-byte output pointer); same beep/return flow (0 keep open, 2 close) as `to_direct_ur_commit` using `to_direct_rpt_apply`. [high]
- **`0xFFF4CE38`** `to_direct_rpt_apply` (`sub_FFF4CE38`) — Evaluates a typed repeater call (`R1`): `CQCQCQ` sets type 0; otherwise needs a FROM with gateway (returns 1 if none), shifts characters 0-5 right to put `'/'` in front, starts the search and returns 0. [high]
- **`0xFFF4CEA3`** `to_direct_search_service` (`sub_FFF4CEA3`) — When the search for a direct input ends, sets TO to the repeater, the memory or the plain text that was typed and gives the beep (error beep if the repeater cannot be used). [high]
- **`0xFFF4CF29`** `to_set_from_tx_history` (`sub_FFF4CF29`) — Takes entry R1 of the TO history: type 1 or 2 if it is still in a list, else type 4 with the call itself. Returns 1 and changes nothing if a gateway would be needed but FROM has none, or if the listed repeater has no gateway itself. R2 not 0 only tests. [high]
- **`0xFFF4CFF7`** `to_set_from_rx_history` (`sub_FFF4CFF7`) — Takes a call (`R1`) from the RX history with search result type `R2` and Your Call Sign index `R3` (shown as `in_R3` by Ghidra): sets type 2 if `R2 == 1` and the memory at `R3` has the same suffix, else type 3 with the call text (does nothing if `R2` is neither 1 nor 3). [high]
- **`0xFFF4D040`** `from_set_repeater` (`sub_FFF4D040`) — Sets FROM from the repeater list: type 0, group and index. Loads the record into the operating state and starts a new recording file and log entry. [high]
- **`0xFFF4D069`** `from_set_from_tx_history` (`sub_FFF4D069`) — Sets FROM to the repeater of a TX history entry (type 2) and loads its record. [high]
- **`0xFFF4D0A0`** `from_set_near_repeater` (`sub_FFF4D0A0`) — Sets FROM to an entry of the near repeater list (type 1), after converting its storage number to a list index, and loads it like a list entry. [high]
- **`0xFFF4D0D3`** `from_get_type` (`sub_FFF4D0D3`) — Returns the FROM type: 0 list, 1 near repeater, 2 TX history. [high]
- **`0xFFF4D0D7`** `from_set_type` (`sub_FFF4D0D7`) — Writes the FROM type at +4 of the DR record. [high]
- **`0xFFF4D0DD`** `from_get_group` (`sub_FFF4D0DD`) — Returns the repeater group of FROM, +0x43. [high]
- **`0xFFF4D0E1`** `from_set_group` (`sub_FFF4D0E1`) — Writes the repeater group of FROM. [high]
- **`0xFFF4D0E7`** `repeater_groups_usable_count` (`sub_FFF4D0E7`) — Returns the count of groups that contain at least one access repeater. `R1` not 0 leaves out repeaters marked SKIP. [high]
- **`0xFFF4D0F5`** `repeater_group_first_usable` (`sub_FFF4D0F5`) — Returns the first list index in group `R1` that can be used as FROM (`R2` not 0 leaves out repeaters marked SKIP), 0xFFFF if none. [high]
- **`0xFFF4D105`** `repeater_group_last_usable` (`sub_FFF4D105`) — Returns the last list index in group `R1` that can be used as FROM (`R2` not 0 leaves out repeaters marked SKIP), 0xFFFF if none (tail-branches to `0xFFF59960`; Ghidra marks `void` due to 0 callers). No caller. [high]
- **`0xFFF4D115`** `from_get_index` (`sub_FFF4D115`) — Returns the list index of FROM, 0xFFFF if none. [high]
- **`0xFFF4D119`** `from_set_index` (`sub_FFF4D119`) — Writes the list index of FROM at +5 of the DR record. [high]
- **`0xFFF4D11F`** `repeater_usable_as_from` (`sub_FFF4D11F`) — Tests list index `R1` against bitmap 0x6383 (usable as access repeater) and returns 1 if usable, else 0. With `R2` not 0 the repeater must also not be marked SKIP. [high]
- **`0xFFF4D14F`** `from_has_gateway` (`sub_FFF4D14F`) — Returns non-zero if the FROM repeater has a gateway call; needed for every call through the gateway. [high]
- **`0xFFF4D153`** `near_search_start` (`sub_FFF4D153`) — Starts the near-repeater search (`sub_FFF5C79E`) with the task switch locked. [high]
- **`0xFFF4D15F`** `near_search_done` (`sub_FFF4D15F`) — Returns 1 when the busy flag 0x132C is clear. [high]
- **`0xFFF4D16E`** `near_result_count` (`sub_FFF4D16E`) — Returns the number of valid entries of the result table, 0-20; 0 while the search is still running (0x132C). [high]
- **`0xFFF4D196`** `near_result_index` (`sub_FFF4D196`) — Returns the storage number of the repeater in result R1; `repeater_storage_to_list_index` converts it. [high]
- **`0xFFF4D1A2`** `near_result_distance` (`sub_FFF4D1A2`) — Returns the distance of result R1 in 0.1 m, the input unit of `format_distance` (the table 0x12C8 holds km x 100). [high]
- **`0xFFF4D1B1`** `near_result_direction` (`sub_FFF4D1B1`) — Returns the direction code of result R1, 0xFF if it cannot be given. [high]
- **`0xFFF4D1BD`** `distance_below_500_units` (`sub_FFF4D1BD`) — Returns 1 if distance / 100 is below 500, that is below 5 km; such values are not shown as exact when the repeater position is approximate. [high]
- **`0xFFF4D1C9`** `repeater_name_raw` (`sub_FFF4D1C9`) — Reads a repeater name by storage number instead of list index. [high]
- **`0xFFF4D1CF`** `repeater_call_raw` (`sub_FFF4D1CF`) — Reads a repeater call by storage number. [high]
- **`0xFFF4D1D5`** `repeater_position_accuracy` (`sub_FFF4D1D5`) — Returns the 2-bit accuracy of the stored position by storage number: 1 means approximate. [high]
- **`0xFFF4D1DB`** `repeater_storage_to_list_index` (`sub_FFF4D1DB`) — Searches the order table 0xC799 for a storage number and returns its list position; if the entry is gone while the list is non-empty it returns the number of repeaters (0xFFFF only when empty, due to `ble` instead of `blt` in `loc_FFF58F27`), which its two callers do not test. [high]
- **`0xFFF4D1E1`** `from_load_record` (`sub_FFF4D1E1`) — Copies the repeater at the FROM index into the DR record. [high]
- **`0xFFF4D1E5`** `to_get_type` (`sub_FFF4D1E5`) — Returns the TO type 0-6 from +0x46 of the DR record (wrapper of `sub_FFF57405`). [high]
- **`0xFFF4D1E9`** `to_set_type` (`sub_FFF4D1E9`) — Writes the TO type at +0x46 of the DR record. [high]
- **`0xFFF4D1EF`** `to_get_group` (`sub_FFF4D1EF`) — Returns the TO group. With R1 not 0 moves on to the next group that contains a repeater with gateway if the present one has none. [high]
- **`0xFFF4D220`** `to_set_group` (`sub_FFF4D220`) — Writes the TO group, +0x97. [high]
- **`0xFFF4D226`** `gateway_groups_count` (`sub_FFF4D226`) — Returns the count of groups that contain a repeater with gateway. [high]
- **`0xFFF4D22C`** `gateway_group_first` (`sub_FFF4D22C`) — Returns the first repeater list index with gateway in group `R1`, 0xFFFF if none, for the TO lists. [high]
- **`0xFFF4D234`** `gateway_group_last` (`sub_FFF4D234`) — Returns the last repeater list index with gateway in group `R1`, 0xFFFF if none (tail-branches to `0xFFF59960`; Ghidra marks `void` due to 0 callers). No caller. [high]
- **`0xFFF4D23C`** `to_get_index` (`sub_FFF4D23C`) — Returns the TO index, R1 = 1 for the repeater, 2 for the Your Call Sign memory. Out-of-range values become 0. [high]
- **`0xFFF4D26C`** `to_set_index` (`sub_FFF4D26C`) — Writes the TO index into the field that belongs to type R2 (1 repeater, 2 Your Call Sign). [high]
- **`0xFFF4D283`** `repeater_has_gateway` (`sub_FFF4D283`) — Tests bitmap 0x63F4 for list index `R1` and returns non-zero if the repeater has a gateway and can be a TO. [high]
- **`0xFFF4D28F`** `to_apply` (`sub_FFF4D28F`) — Makes a new TO effective: ends the RX>CS overlay, rebuilds the TO name and call in the DR record and stops a voice announcement in progress. [high]
- **`0xFFF4D29D`** `to_direct_ur_ptr` (`sub_FFF4D29D`) — Returns a pointer to the direct input text for a station call. [high]
- **`0xFFF4D2A1`** `to_direct_rpt_ptr` (`sub_FFF4D2A1`) — Returns a pointer to the direct input text for a repeater call. [high]
- **`0xFFF4D2A5`** `to_your_call_deleted` (`sub_FFF4D2A5`) — Tells the DR selection that Your Call Sign memory R1 was deleted: an index behind it moves down by one, and TO becomes CQCQCQ if it was the deleted memory. [high]
- **`0xFFF4D2AB`** `to_your_call_moved` (`sub_FFF4D2AB`) — Tells the DR selection that a Your Call Sign memory moved from R1 to R2. [high]
- **`0xFFF4D2B3`** `to_relink_new_entry` (`sub_FFF4D2B3`) — After a new repeater or Your Call Sign entry was stored: if it equals the present TO of type 3-6, TO becomes the list type R3 with index R2. The RX>CS overlay stays as it was. [high]
- **`0xFFF4D361`** `repeater_name` (`sub_FFF4D361`) — Copies the 16-character name of a repeater by list index. [high]
- **`0xFFF4D367`** `repeater_sub_name` (`sub_FFF4D367`) — Copies the 8-character sub name of a repeater by list index. No caller. [high]
- **`0xFFF4D36D`** `repeater_call` (`sub_FFF4D36D`) — Copies the 8-character call of a repeater by list index. [high]
- **`0xFFF4D373`** `rx_history_count` (`sub_FFF4D373`) — Returns the number of entries in the RX history. [high]
- **`0xFFF4D377`** `to_set_history_call` (`sub_FFF4D377`) — Stores the 8-character call that TO types 3 and 4 use, at 0xF709. [high]
- **`0xFFF4D37B`** `rx_history_entry_flag` (`sub_FFF4D37B`) — Returns the bit of RX history entry `R1` in bitmap 0xF72D. No caller. [high]
- **`0xFFF4D381`** `tx_from_history_search_pending` (`sub_FFF4D381`) — Returns 1 while the repeater search for the FROM history (ten calls) is running. [high]
- **`0xFFF4D399`** `tx_from_history_usable` (`sub_FFF4D399`) — Returns 1 if FROM history entry R1 was found in the repeater list and can be used as access repeater. [high]
- **`0xFFF4D3BE`** `tx_from_history_count` (`sub_FFF4D3BE`) — Returns the number of entries in the FROM history (up to 10). [high]
- **`0xFFF4D3C2`** `tx_from_history_index` (`sub_FFF4D3C2`) — Returns the repeater list index of FROM history entry `R1` from its search result, 0xFFFF if not found. [high]
- **`0xFFF4D3DF`** `tx_from_history_call` (`sub_FFF4D3DF`) — Copies the stored call of a FROM history entry. No caller. [high]
- **`0xFFF4D3E5`** `tx_from_history_name` (`sub_FFF4D3E5`) — Name (16) of a FROM history entry, blank if it is no longer in the list. [high]
- **`0xFFF4D411`** `tx_from_history_sub_name` (`sub_FFF4D411`) — Sub name (8) of a FROM history entry, blank if it was not found. [high]
- **`0xFFF4D43C`** `tx_from_history_rpt_call` (`sub_FFF4D43C`) — Repeater call (8) of a FROM history entry taken from the repeater list. [high]
- **`0xFFF4D466`** `tx_from_history_delete` (`sub_FFF4D466`) — Deletes one FROM history entry and starts the searches again, because the numbers have moved. [high]
- **`0xFFF4D470`** `tx_from_history_delete_all` (`sub_FFF4D470`) — Deletes the whole FROM history. [high]
- **`0xFFF4D474`** `tx_to_history_search_pending` (`sub_FFF4D474`) — Returns 1 while the name search for the TO history (20 calls) is running. [high]
- **`0xFFF4D48E`** `tx_to_history_resolved` (`sub_FFF4D48E`) — Returns 1 once the name search of TO history entry R1 has finished, whatever its result. [high]
- **`0xFFF4D4AC`** `tx_to_history_count` (`sub_FFF4D4AC`) — Returns the number of entries in the TO history (up to 20). [high]
- **`0xFFF4D4B0`** `tx_to_history_repeater_index` (`sub_FFF4D4B0`) — Returns the repeater list index of TO history entry `R1`, 0xFFFF if it is not a repeater. [high]
- **`0xFFF4D4CD`** `tx_to_history_your_call_index` (`sub_FFF4D4CD`) — Returns the Your Call Sign memory index of TO history entry `R1`, 0xFF if it is none. [high]
- **`0xFFF4D4E8`** `tx_to_history_kind` (`sub_FFF4D4E8`) — Returns the kind of TO history entry `R1` in TO type numbers: 1 repeater, 2 Your Call Sign, 0xFF in no list. [high]
- **`0xFFF4D508`** `tx_to_history_call` (`sub_FFF4D508`) — Copies the call of a TO history entry as it was sent, including a leading '/'. [high]
- **`0xFFF4D50E`** `tx_to_history_name` (`sub_FFF4D50E`) — Name of a TO history entry from the repeater list or the Your Call Sign memory, blank if unknown. [high]
- **`0xFFF4D54B`** `tx_to_history_sub_name` (`sub_FFF4D54B`) — Sub name of a TO history entry; only repeaters have one, others give blanks. [high]
- **`0xFFF4D576`** `tx_to_history_call_when_resolved` (`sub_FFF4D576`) — Copies the call of a TO history entry only if its search is finished, else blanks, so the list does not flicker. [high]
- **`0xFFF4D5AA`** `tx_to_history_delete` (`sub_FFF4D5AA`) — Deletes one TO history entry and restarts its name searches. [high]
- **`0xFFF4D5B4`** `tx_to_history_delete_all` (`sub_FFF4D5B4`) — Deletes the whole TO history. [high]
- **`0xFFF4D5B8`** `to_search_start` (`sub_FFF4D5B8`) — Starts the background search for a typed TO call. [high]
- **`0xFFF4D5BC`** `to_search_pending` (`sub_FFF4D5BC`) — Returns 1 while the result 0x3E44 of the typed call is still "running". [high]
- **`0xFFF4D5CD`** `to_search_is_repeater` (`sub_FFF4D5CD`) — Returns 1 if the typed call was found in the repeater list (result type 2). [high]
- **`0xFFF4D5DE`** `to_search_is_your_call` (`sub_FFF4D5DE`) — Returns 1 if the typed call was found in the Your Call Sign memories (result type 1). [high]
- **`0xFFF4D5EF`** `to_search_repeater_usable` (`sub_FFF4D5EF`) — Returns 1 if the found repeater has a gateway and can therefore be a TO. [high]
- **`0xFFF4D617`** `to_search_index` (`sub_FFF4D617`) — Returns the index that belongs to the search result, 0xFF if nothing was found. [high]
- **`0xFFF4D633`** `dr_message_clear` (`sub_FFF4D633`) — Switches the DR message line off. [high]
- **`0xFFF4D63D`** `dr_message_timeout` (`sub_FFF4D63D`) — Ends the message line after 1 s (counter 0xE9D9 above 250 at 4 ms) or when a menu screen is open. [high]
- **`0xFFF4D683`** `dr_focus_is_from` (`sub_FFF4D683`) — Returns 1 if FROM is selected; used for the highlight. [high]
- **`0xFFF4D68D`** `dr_message_style` (`sub_FFF4D68D`) — Returns the text style for the message line: 2 while a message is active, otherwise 1. [high]
- **`0xFFF4D69D`** `dr_message_kind` (`sub_FFF4D69D`) — Returns what the message line has to show: 0 nothing, 1 position and count, or 2 group. [high]
- **`0xFFF4D6DB`** `dr_to_display_kind` (`sub_FFF4D6DB`) — Returns how the TO line is drawn: 3 for the RX>CS overlay, 2 for a single station (types 2-5), 1 for CQ, repeaters and `'/'` calls. [high]
- **`0xFFF4D72C`** `dr_to_call` (`sub_FFF4D72C`) — Call to show in the TO line: the captured station while the overlay is on, otherwise the call of the DR record, or CQCQCQ if the TO entry cannot be used with the present FROM. [high]
- **`0xFFF4D765`** `dr_to_name` (`sub_FFF4D765`) — Name to show in the TO line: from the DR record for list entries, from the UR name search for history calls, direct input and the overlay, blank if the TO entry cannot be used. [high]
- **`0xFFF4D7AF`** `dr_to_group` (`sub_FFF4D7AF`) — Returns the group number of TO for the display. [high]
- **`0xFFF4D7B3`** `dr_to_record` (`sub_FFF4D7B3`) — Copies the 63-byte TO repeater record (0xD0B7) for the detail page. [high]
- **`0xFFF4D7BF`** `dr_to_position` (`sub_FFF4D7BF`) — Returns the position of TO in its list (0 for types 3-6), for "position / count". [high]
- **`0xFFF4D7DF`** `dr_to_total` (`sub_FFF4D7DF`) — Returns the number of entries in the list TO belongs to (0 for types 0 and 3-6). [high]
- **`0xFFF4D7FE`** `dr_from_call` (`sub_FFF4D7FE`) — Call of the FROM repeater for the display. [high]
- **`0xFFF4D804`** `dr_from_name` (`sub_FFF4D804`) — Name of the FROM repeater for the display. [high]
- **`0xFFF4D80A`** `dr_from_frequency` (`sub_FFF4D80A`) — Returns the frequency of the FROM repeater. No caller; the display takes it from the operating state. [high]
- **`0xFFF4D80E`** `dr_from_skip_flag` (`sub_FFF4D80E`) — Returns the SKIP mark of the FROM repeater, for the icon and the quick-menu row. [high]
- **`0xFFF4D812`** `dr_from_group_display` (`sub_FFF4D812`) — Returns the group number of FROM for the display. [high]
- **`0xFFF4D816`** `dr_from_record` (`sub_FFF4D816`) — Copies the 63-byte FROM repeater record (0xD063) for the detail page. [high]
- **`0xFFF4D822`** `dr_from_position` (`sub_FFF4D822`) — Returns the list index of FROM. [high]
- **`0xFFF4D826`** `dr_from_total` (`sub_FFF4D826`) — Returns the total number of repeaters in the list (`0x436C`). [high]
- **`0xFFF4D82A`** `dr_message_show_plain` (`sub_FFF4D82A`) — Activates the message line without position or group (kind 0) after a selection from a list. [high]
- **`0xFFF4D831`** `dr_message_show_position` (`sub_FFF4D831`) — Activates the message line with position and count. No caller; `dr_step` does it directly. [high]
- **`0xFFF4D838`** `dr_from_step` (`sub_FFF4D838`) — Steps FROM by a number of repeaters in one direction, passes over unusable or skipped ones and wraps at the ends. With no FROM set starts at index 0. Returns 1 if FROM changed. [high]
- **`0xFFF4D8B5`** `your_call_nearest_usable` (`sub_FFF4D8B5`) — Returns the nearest usable Your Call Sign memory from the last used index upwards (the start point when TO leaves a history or direct call), or 0xFF if there is none. [high]
- **`0xFFF4D8DB`** `gateway_repeater_nearest` (`sub_FFF4D8DB`) — Returns the nearest repeater with gateway at the last used TO index, or 0xFFFF if there is none. [high]
- **`0xFFF4D907`** `dr_to_step` (`sub_FFF4D907`) — Steps TO according to its type, see "Dial steps". Returns 0 for CQCQCQ, with the overlay on, or if the matching list has no (other) usable entry. [high]
- **`0xFFF4D9CC`** `to_your_call_step` (`sub_FFF4D9CC`) — Steps through the Your Call Sign memories (type 2), wrapping at the ends; if FROM has no gateway, memories that need one are passed over. Returns 1 if TO changed, 0 otherwise. [high]
- **`0xFFF4DA2B`** `to_gateway_step` (`sub_FFF4DA2B`) — Steps through the repeaters with gateway (type 1), wrapping at the ends, and applies the new one. Returns 1 if TO changed. [high]
- **`0xFFF4DA8B`** `dr_group_step_blocked` (`sub_FFF4DA8B`) — Returns 1 if a group step makes no sense: the RX>CS overlay is on, or TO is selected and is not a repeater (types 1 and 6, or a history call with a leading '/'). [high]
- **`0xFFF4DAC9`** `dr_message_set` (`sub_FFF4DAC9`) — Writes active flag and kind of the message line and restarts its 4 ms counter. [high]
- **`0xFFF4DADD`** `dr_focus_not_from` (`sub_FFF4DADD`) — Row test for quick-menu row 0x16 (Group Select of FROM): returns 1 (hidden) if TO is selected, 0 (shown) if FROM is selected. [high]
- **`0xFFF4DAE7`** `dr_to_group_row_hidden` (`sub_FFF4DAE7`) — Row test for quick-menu row 0x17 (Group Select of TO): returns 0 (shown) only if TO is selected with type 0 or 1, FROM has a gateway and the overlay is off; returns 1 (hidden) otherwise. [high]
- **`0xFFF4DB15`** `dr_focus_to_not_repeater` (`sub_FFF4DB15`) — Row test for quick-menu row 0x29 (Repeater Detail): returns 1 (hidden) if TO is selected and either is not a repeater (type != 1) or the RX>CS overlay is on; returns 0 (shown) otherwise. [high]
