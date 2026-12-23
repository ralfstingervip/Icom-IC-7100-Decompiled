# RX>CS: answering a received D-STAR station

After a D-STAR call the operator wants to answer without typing call signs. RX>CS takes the caller (or the called station) of a stored reception and sets the radio so that the next transmission goes back to that station through the right repeaters. This part has two layers:

1. **The selection list** (0xFFF5658D-0xFFF56FB6): the list of stations from the RX history that can be picked with the dial or touch. It is used by three screens: RX>CS (0x8D), RX HISTORY as TO destination in DR mode (0x9A) and RX HISTORY as UR call (0x89).
2. **The copy itself** (0xFFF5A5EE-0xFFF5A839): the rules that turn {caller, RXRPT1, RXRPT2, present R1/R2} into the new UR, R1 and R2, plus the "overlay" that is used in DR mode instead.

## How it works

### List items

The list works on a snapshot of the RX history caches, so new receptions cannot move the rows while the operator is choosing. For the two newest receptions the called station is offered as well as the caller:

| Item | Station |
|---|---|
| 0 | caller of the newest reception |
| 1 | station called in the newest reception |
| 2 | caller of the second newest |
| 3 | station called in the second newest |
| n >= 4 | caller of reception n - 2 (0 = newest) |

Items are hidden (`rx_select_item_hidden`) and skipped by the dial when

- the call sign is blank (exception: the newest caller in mode 0, shown as dashes), starts with `/` (a repeater route) or is `CQCQCQ`;
- the reception was a reply from a repeater (type 1 or 2) and the item is its caller;
- it is a called station that is the same as the caller of the reception before it, or equals the own call sign (0xEA22, first 7 characters);
- item 3 is offered only when both the caller and the called station of the newest reception are blank.

The visible window has four rows. Names appear later: the list asks the storage task to look up every call sign, shows 0xFF in the first name byte meanwhile, and `rx_select_names_service` fills in each name when its search result arrives.

### Outside DR mode: rewriting UR, R1, R2

`rx_to_cs_set_calls` reads the present calls of the active operating record, lets `rxcs_calls_decide` choose one of seven modes, and stores the result.

UR is always the chosen station. Below, "R1 fits" means that the present R1 is the repeater we heard (RXRPT2: first 7 characters equal and the same module; if RXRPT2 has module blank or `A`, an R1 with blank, `A` or `G` also fits, but not the other way round for `G`), and "no repeater" means duplex is off or R1 and R2 are both blank. When R1 is blank it is first replaced by R2 without its `G`.

| Mode | R1 | R2 |
|---|---|---|
| 0 | RXRPT2 | RXRPT1 |
| 1 | RXRPT1 | blank |
| 2 | unchanged | gateway of R1 |
| 3 | unchanged | unchanged |
| 4 | unchanged | blank |
| 5 | RXRPT1 | RXRPT2 |
| 6 | RXRPT2 | its gateway |

| Chosen item | Repeater set? | Reception | Mode |
|---|---|---|---|
| caller | no | heard on the uplink (flag b6) | 1 |
| caller | no | normal | 0 |
| caller | yes | uplink | 2, or 3 if R1 or R2 already ends in `G` |
| caller | yes | normal, R1 fits | 0 |
| caller | yes | normal, R1 does not fit | 2 or 3 |
| caller | yes | without repeater calls | 2 or 3 |
| called station | no | uplink | 5 |
| called station | no | RXRPT1 is a gateway, or no repeater calls, or R1 fits | 0 |
| called station | no | otherwise | 6 |
| called station | yes | R1 fits, repeater reply | 4 |
| called station | yes | everything else | 2 or 3 |

Mode 0, the normal answer to a caller, simply swaps the two repeater calls of the reception. The gateway of a repeater comes from the repeater list when the repeater is known there (`r2_from_r1`), otherwise it is R1 with `G` in position 8.

### In DR mode: the overlay

In DR mode R1 and R2 follow from FROM and TO. The received station is therefore not written into the DR record; it is kept as an overlay (0xFB98 b7 and the call at 0xFB99). While it is active `dr_build_call_signs` uses the overlay as UR. Cancelling the overlay gives back the old TO without anything having been saved. About 25 routines test the flag, for example to block FROM/TO changes and list pages.

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| 0x42C4 | list mode: 0 RX>CS (8D), 1 DR destination (9A), 2 UR call (89) | 0xFFF565B0, 0xFFF566CA |
| 0x42C5[4] | item number per visible row, 0xFF empty | 0xFFF56DD3 |
| 0x42C9[4] | name of the row still being searched | 0xFFF5683D |
| 0x42CD[4] | row kind, 1 = called station | 0xFFF5683D |
| 0x42D1, 0x4311 | 4 names x16, 4 calls x8 | 0xFFF5683D |
| 0x4331 / 0x4332 | cursor item / highest item number | 0xFFF565B0 |
| 0x4333 / 0x4334 | hidden items up to the cursor / hidden in total | 0xFFF56E5D |
| 0x4335 / 0x4336 | repeater search running / repeater list index of RXRPT2, 0xFFFF not found | 0xFFF56685 |
| 0xF2A1, 0xF3FF, 0xF40D, 0xF56B | snapshot: 50 callers, 2 called stations, 50 RXRPT1, 50 RXRPT2, 7 packed bytes each | 0xFFF56E9A |
| 0xF6C9 | snapshot of the rank table (slot -> age) | 0xFFF56ED0 |
| 0xF6FB / 0xF702 | snapshot bitmaps: repeater reply / heard on the uplink | 0xFFF56F61, 0xFFF56F83 |
| 0xFB98 b7, 0xFB99 | overlay active, overlay call (8) | 0xFFF5A5F7 |

## Interfaces

- In: the [CS] key code (0xFFF1F479, 0xFFF1F4C7, 0xFFF1F5EE), the dial (0xFFF10333), the page checks 0xFFF3C7D0/0xFFF3C8B7, quick menu 9 (row 0x51, "add to Your Call Sign") and the RX history detail screens, which call `rx_to_cs_set_calls` and `rx_to_cs_dr_overlay` directly.
- Out: name searches through the M12 search module (0xFFF4F71E, 0xFFF4F7D5, 0xFFF4F99F), operating record access (0xFFF4E033...), speech (`speech_rxcs_request`).
- No direct contact with another processor; the received header reached the RX history earlier, from the DV DSP link.

Missed entry points: 0xFFF56A6E (blank test shared by `rx_caller_blank` and `rx_called_blank`), 0xFFF56BFF (copy outside DR mode for an item number) and 0xFFF56C77 (copy in DR mode) lie inside other functions. Both copy routines return 1 when the item is blank and nothing was done.

## Open questions

- `rx_select_reopen_and_step` (0xFFF56755) has no caller. It may be left over from an older way of stepping through the list with the key.
- The meaning of "heard on the uplink" for history flag b6 is inferred from the way the repeater calls are used (R1 = RXRPT1 instead of RXRPT2).

## Functions

### Selection list

- **`0xFFF5658D`** `rx_select_init` (`sub_FFF5658D`) — Clears cursor, item count, name-pending flags and the running repeater search at power-on. [high]
- **`0xFFF565B0`** `rx_select_open` (`sub_FFF565B0`) — Opens the list for mode `r1`: takes the snapshot of the RX history, sets the highest item number (count of receptions + 1, but 1 when there is only one reception), puts the cursor on the first item that is not hidden, starts the search for the RXRPT2 of the reception whose called station is shown and the name searches for all entries, and builds the window. Returns 1 when there is nothing to show. [high]
- **`0xFFF5665B`** `rx_select_goto_row` (`sub_FFF5665B`) — Shows the window page that contains visible row number `r1`; the cursor item is not changed. Used for scrolling by touch. [high]
- **`0xFFF5666E`** `rx_select_close` (`sub_FFF5666E`) — Called when the list is left: stops the name searches (0xFFF4F801), clears the running repeater search and requests a redraw. [high]
- **`0xFFF56685`** `rx_select_gateway_service` (`sub_FFF56685`) — Main-loop step: when the repeater search has ended, stores the repeater list index in 0x4336, or 0xFFFF if RXRPT2 is not in the list. [high]
- **`0xFFF566B6`** `rx_select_menu_available` (`sub_FFF566B6`) — Returns quick menu number 9 if its row 0x51 is allowed in the current mode, otherwise 0. [high]
- **`0xFFF566CA`** `rx_select_menu_row_hidden` (`sub_FFF566CA`) — Row filter of quick menu 9: row 0x51 is shown only in modes 1 and 2, every other row is hidden. [high]
- **`0xFFF566E4`** `rx_select_mode` (`sub_FFF566E4`) — Returns the list mode 0x42C4. [high]
- **`0xFFF566ED`** `rx_select_visible_last` (`sub_FFF566ED`) — Returns highest item number minus hidden items: the number of the last visible row, for the scroll bar. [high]
- **`0xFFF566FB`** `rx_select_cursor` (`sub_FFF566FB`) — Returns the item number under the cursor (0x4331). [high]
- **`0xFFF56705`** `rx_select_row_call` (`sub_FFF56705`) — Copies the 8-character call of window row `r2` from the snapshot to `r1`. [high]
- **`0xFFF56713`** `rx_select_row_text` (`sub_FFF56713`) — Copies the call text of window row `r2` as displayed (with dashes for a blank call) from 0x4311. [high]
- **`0xFFF56724`** `rx_select_rows_to_page` (`sub_FFF56724`) — Copies the four calls, names and row kinds to the display page (0x944, 0x904, 0x964). [high]
- **`0xFFF56755`** `rx_select_reopen_and_step` (`sub_FFF56755`) — Opens the list again in the same mode and steps the cursor forward `r1` times. Unused: no caller and no table entry. [high]
- **`0xFFF5677A`** `rx_select_step` (`sub_FFF5677A`) — Moves the cursor one item up or down, skipping hidden items. It stops at the list ends (no wrap-around); if the item at an end is hidden, the search turns back to the nearest visible one, and it gives up after reaching an end twice. Counts the step in 0xD666 for the dial animation, updates the scroll bar numbers and loads another window if needed (returns 1 then). [high]
- **`0xFFF56828`** `rx_select_cursor_from_row` (`sub_FFF56828`) — Puts the cursor on window row `r1`. [high]
- **`0xFFF5683D`** `rx_select_window_build` (`sub_FFF5683D`) — Fills the four rows: fetches caller or called station, replaces a blank call by dashes, and shows the name when the search result is there; otherwise marks the name as pending with 0xFF in its first byte. Also writes item numbers and calls to the display page. [high]
- **`0xFFF56933`** `rx_select_names_service` (`sub_FFF56933`) — Main-loop step for screens 0x89, 0x9A and 0x8D: takes over names whose search has ended meanwhile and requests a redraw of the page. [high]
- **`0xFFF569AA`** `rx_select_name_pending` (`sub_FFF569AA`) — Returns 1 while the search result for the cursor item is not there yet. [high]
- **`0xFFF569C3`** `rx_select_add_to_your` (`sub_FFF569C3`) — Quick menu "add to Your Call Sign" for the cursor item. If the call is already stored it is refused with notice 2, if all 200 memories are used with notice 3; otherwise the call sign editor opens with the call filled in. With `r1` = 0 it only reports whether adding is possible (1) or not (2). [high]
- **`0xFFF56A9E`** `rx_caller_blank` (`sub_FFF56A9E`) — Returns 1 if the caller of reception `r1` in the snapshot is blank. [high]
- **`0xFFF56AA6`** `rx_called_blank` (`sub_FFF56AA6`) — Returns 1 if the called station of the newest (0) or second newest (1) reception is blank. [high]
- **`0xFFF56AAE`** `rx_select_item_hidden` (`sub_FFF56AAE`) — Decides whether item `r1` is left out of the list: blank calls, repeater replies, called stations equal to the previous caller or the own call, calls starting with `/`, and `CQCQCQ`. The complete rules are listed above. [high]
- **`0xFFF56BA0`** `rx_select_item_call` (`sub_FFF56BA0`) — Fetches the call of item `r2`. Returns 1 if the item is a called station, 0 if it is a caller. [high]
- **`0xFFF56DBE`** `rx_item_to_search_index` (`sub_FFF56DBE`) — Translates the first four item numbers to the order of the search results: 0,1,2,3 become 2,0,3,1; higher numbers are the same. [high]
- **`0xFFF56DD3`** `rx_select_window_fill` (`sub_FFF56DD3`) — Writes the item numbers of the page that contains item `r2` to four bytes at `r1`, leaving out hidden items; 0xFF after the last item. [high]
- **`0xFFF56E14`** `rx_item_to_row` (`sub_FFF56E14`) — Counts the visible items up to item `r1` and returns its row number. [high]
- **`0xFFF56E38`** `rx_row_to_item` (`sub_FFF56E38`) — Returns the item number of visible row `r1`. [high]
- **`0xFFF56E5D`** `rx_select_count_hidden` (`sub_FFF56E5D`) — Counts the hidden items: those up to the cursor in 0x4333, all of them in 0x4334. [high]
- **`0xFFF56E91`** `rx_item_search_result` (`sub_FFF56E91`) — Returns the name search result word of an item, using the reordered index and 0xFFF4F99F. [high]
- **`0xFFF56FA5`** `rx_select_close_8d` (`sub_FFF56FA5`) — Closes the page one level if the RX>CS screen 0x8D is open; otherwise does nothing. [high]
- **`0xFFF56FB6`** `rx_select_menu_load` (`sub_FFF56FB6`) — Before quick menu 9 opens on screens 0x89 or 0x9A: puts the cursor on the touched row (0x3420 & 3). [high]

### Snapshot of the RX history

- **`0xFFF56E9A`** `rx_history_snapshot` (`sub_FFF56E9A`) — Copies the RAM caches of the RX history (callers, called stations, both repeater calls, ranks, flags) to 0xF2A1-0xF708. [high]
- **`0xFFF56ED0`** `rx_snapshot_caller` (`sub_FFF56ED0`) — Unpacks the caller of reception `r2` (0 = newest): finds the slot in the rank table and unpacks 7 bytes at 0xF2A1. [high]
- **`0xFFF56EFB`** `rx_snapshot_called` (`sub_FFF56EFB`) — Unpacks the called station of the newest or second newest reception (0xF3FF). [high]
- **`0xFFF56F0B`** `rx_snapshot_rpt1` (`sub_FFF56F0B`) — Unpacks RXRPT1 of reception `r2` from the 50-entry copy at 0xF40D. [high]
- **`0xFFF56F36`** `rx_snapshot_rpt2` (`sub_FFF56F36`) — Unpacks RXRPT2, the repeater that was heard, of reception `r2` from the copy at 0xF56B. [high]
- **`0xFFF56F61`** `rx_snapshot_is_reply` (`sub_FFF56F61`) — Returns 1 if reception `r1` was a reply from a repeater (bitmap 0xF6FB). [high]
- **`0xFFF56F83`** `rx_snapshot_is_uplink` (`sub_FFF56F83`) — Returns flag b6 of reception `r1` (bitmap 0xF702), used as "heard on the uplink frequency". [high]

### Copy to UR, R1 and R2

- **`0xFFF56BCE`** `rx_to_cs_cursor` (`sub_FFF56BCE`) — Outside DR mode: copies the cursor item to UR, R1 and R2 (0xFFF56BFF). Returns 1 if the item is blank. [high]
- **`0xFFF56BD9`** `rx_to_cs_cursor_dr` (`sub_FFF56BD9`) — In DR mode: makes the cursor item the overlay destination (0xFFF56C77). [high]
- **`0xFFF56BE5`** `rx_to_cs_row` (`sub_FFF56BE5`) — The same as `rx_to_cs_cursor` for the item in touched window row `r1`. [high]
- **`0xFFF56BF2`** `rx_to_cs_row_dr` (`sub_FFF56BF2`) — The same as `rx_to_cs_cursor_dr` for window row `r1`. The IDA function also contains the two shared bodies: 0xFFF56BFF gets call, flags and repeater calls of the item and calls `rx_to_cs_set_calls`; 0xFFF56C77 calls `rx_to_cs_dr_overlay` with the speech announcement and restarts the blinking of the selection (`sub_FFF14568(0)`), or returns 1 when the call is blank. [high]
- **`0xFFF56CAC`** `rx_to_cs_dr_overlay` (`sub_FFF56CAC`) — DR mode: stores call `r1` as overlay, rebuilds the call signs, updates the display and, if `r2` is set, asks for the speech announcement. [high]
- **`0xFFF56CD2`** `rx_to_cs_dr_cancel` (`sub_FFF56CD2`) — Ends the overlay, reloads the call signs of the DR selection and redraws the current page. [high]
- **`0xFFF56CE8`** `rx_to_cs_set_calls` (`sub_FFF56CE8`) — Outside DR mode: collects the present UR, R1 and R2, the repeater list indices of R1 and R2 and the duplex state of the active record, lets `rxcs_calls_decide` work out the new calls, writes them to the operating record 0xD5C1 and saves it. Optional speech announcement. [high]
- **`0xFFF5A5EE`** `rxcs_overlay_init` (`sub_FFF5A5EE`) — Clears the overlay flag at power-on. [high]
- **`0xFFF5A5F7`** `rxcs_overlay_set` (`sub_FFF5A5F7`) — Sets the overlay flag and stores the 8-character call at 0xFB99. [high]
- **`0xFFF5A60F`** `r2_from_r1` (`sub_FFF5A60F`) — Finds the gateway call for R2. Repeater not in the list (index 0xFFFF): copy of R1 with `G` as 8th character. Otherwise the gateway call from the repeater list, or blank if the entry has none ending in `G`. [high]
- **`0xFFF5A646`** `rxcs_calls_assemble` (`sub_FFF5A646`) — Writes UR = chosen station and sets R1 and R2 according to mode 0-6 (first table above). [high]
- **`0xFFF5A6CE`** `rxcs_calls_decide` (`sub_FFF5A6CE`) — Chooses the mode from duplex state, blank R1/R2, kind of item, the uplink and reply flags, gateway letters, and whether the present R1 is the repeater that was heard (second table above). A blank R1 is replaced by R2 without `G` before the decision. Then calls `rxcs_calls_assemble`. [high]
- **`0xFFF5A820`** `rxcs_overlay_get` (`sub_FFF5A820`) — Copies the overlay call to `r1`. [high]
- **`0xFFF5A82B`** `rxcs_overlay_active` (`sub_FFF5A82B`) — Returns 1 while a received station replaces the TO destination in DR mode; tested by 25 routines. [high]
- **`0xFFF5A839`** `rxcs_overlay_flag_set` (`sub_FFF5A839`) — Sets or clears the overlay flag 0xFB98 b7. [high]
