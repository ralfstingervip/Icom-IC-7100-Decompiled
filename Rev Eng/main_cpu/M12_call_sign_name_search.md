# Call sign name search

Wherever the radio shows a call sign it also tries to show a name. The names are in the call sign memory (200 entries) and the repeater list (900 entries), which would take too long to search in the main loop. So a search is a job for the worker task. This part collects the wishes of all screens, starts one search at a time in a fixed order, and keeps a result word for each wish.

The same mechanism is used as duplicate check before a repeater or a call sign is stored.

## How it works

1. A screen calls one of the `search_request_...` functions. It sets a bit in the request mask 0x3E30-0x3E32 and in the restart mask 0x3E38-0x3E3A, and sets the result to 0 (pending).
2. `name_search_scheduler` runs in the main loop. If nothing is running it clears the restart mask, picks the highest request, sets the running bit in 0x3E34-0x3E36 and posts a job to the worker (0xFFF58559, 0xFFF58574 or 0xFFF5852C).
3. When the worker is done, 0xFFF57EA9 copies the results. If the same request came in again during the run (restart bit set), the running bit is dropped first and the old result is thrown away.
4. Screens poll the `result_...` functions until the first byte is not 0.

Result word (4 bytes, big-endian): byte 0 = 0 pending, 1 found in the call sign memory, 2 found in the repeater list, 3 not found. Byte 1 = gateway mark for repeaters. Low 16 bits = list index.

Order of service (the first line has the highest priority):

| Request bit | For | Call from | Search kind | Result |
|---|---|---|---|---|
| 0x3E30 b7 | duplicate check, repeater list | 0xE89D | 1 | 0x3E3C |
| 0x3E30 b6 | duplicate check, call sign memory | 0xE8A5 | 2 | 0x3E40 |
| 0x3E32 b2 | `SET:` ticker repeater | 0x2C63 | 1 | 0x3F48 |
| 0x3E32 b7 | transmit ticker | 0x2C9C | 0 or 3 | 0x3F34 |
| 0x3E30 b5 | single call | 0xE8AD | 0 or 3 | 0x3E44 |
| 0x3E30 b4 | voice file information, 2 items | 0x21F4, 0x21FD | 1, then 0 or 3 | 0x3E48 |
| 0x3E30 b3 | voice file header call | 0x1B58 | 1 | 0x3E50 |
| 0x3E30 b2 | RX history list, up to 52 items | 0xFFF56EFB, 0xFFF56ED0 | 0 or 3 | 0x3E54 |
| 0x3E32 b6 | received-call ticker | 0x2C3F | 0, or 1 for a repeater answer | 0x3F38 |
| 0x3E31 b6 | sender of a position | 0xE8B5 | 0 | 0x3FC4 |
| 0x3E30 b1 | RX history record on display, 4 calls | 0x34A6, 0x34C2, 0x34B2, 0x34BA | job 0x0C | 0x3F24-0x3F30 |
| 0x3E32 b5, b4, b3 | set UR, R1, R2 together | active record | job 0x0A | 0x3F3C, 0x3F40, 0x3F44 |
| 0x3E30 b0 | TX history, 10 access repeaters | 0xFFF5A96E | 1 | 0x3F4C |
| 0x3E31 b7 | TX history, 20 called stations | 0xFFF5A997 | 0 or 3 | 0x3F74 |

Search kinds of job 0x0B: 0 = both lists, 1 = repeater list only, 2 = call sign memory only, 3 = gateway notation: the call starts with `/`, so the repeater list is meant.

For UR, R1 and R2 the names are read at once and kept in RAM, because the DR screen draws them often.

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| 0x3E30-0x3E32 | request bits | 0xFFF4F71E ff. |
| 0x3E34-0x3E36 | running bits, at most one | 0xFFF4FE07 |
| 0x3E38-0x3E3A | requested again since the start | 0xFFF57EA9 |
| 0x3E3C-0x3FC7 | result words | 0xFFF4F96C ff. |
| 0xE8F1/0xE8F2, 0xE8F3/0xE8F4, 0xE8F5/0xE8F6, 0xE8F7/0xE8F8 | running item / next item of the four lists | 0xFFF4FE07 |
| 0xE8BD (16), 0xE8CD (18), 0xE8DF (18) | names of UR, R1, R2 | 0xFFF4F9E4 |
| 0xE8F9, 0xE900, 0xE907 | packed UR, R1, R2 for which the search was made | 0xFFF4FAE6 |

## Interfaces

- In: DR screen, history pages, ticker (`M03_dstar_ticker_and_position_window.md`), position window, voice file information, list editors.
- Out: worker job queue 0xFFF57C99 / 0xFFF57CB4, name readers 0xFFF5AE5E (call sign memory) and 0xFFF58E4E (repeater list).
- Changes of either list restart the searches: `rpt_name_searches_restart` and `your_name_searches_restart` in `M12_repeater_and_call_sign_lists.md`.

## Open questions

- The starters at 0xFFF4FB6E-0xFFF4FE06 are part of `sub_FFF4FE07` in IDA, although each is a function of its own (tail calls).

*(Resolved: items 0 and 1 of the 52-entry RX history search array, read via `0xFFF56EFB` from `0xF3FF` (copied from `0xF899`/`0xF8A0` by `0xFFF59C5E`), are the packed UR / called-station call signs (field 4, `+0x1C`) of the two newest RX history records (ranks 0 and 1), populated in `0xFFF59AB8` and `0xFFF59B9F`; items 2–51 are the 50 caller call signs.)*

## Functions

- **`0xFFF4F617`** `name_search_init` (`sub_FFF4F617`) — Clears all request, running and restart masks (0x3E30-0x3E3A), all result words (0x3E3C-0x3FC0) and blanks the call sign copies 0xE8F9, then requests the searches that are always needed: UR, R1, R2 and both transmit history lists. [high]
- **`0xFFF4F71E`** `search_request_repeater_dup` (`sub_FFF4F71E`) — Requests search 0x80 (duplicate check for the repeater list) for the 8-character call `r1`, copied to 0xE89D; clears result 0x3E3C. [high]
- **`0xFFF4F744`** `search_request_your_dup` (`sub_FFF4F744`) — Requests search 0x40 (duplicate check for the call sign memory); call to 0xE8A5, result 0x3E40. [high]
- **`0xFFF4F76A`** `search_request_single_call` (`sub_FFF4F76A`) — Requests search 0x20 for one call sign handed over through 0xFFF4D5B8 by the call sign entry code 0xFFF4CD86/0xFFF4CE38; copies 8 bytes to 0xE8AD and clears result 0x3E44. [high]
- **`0xFFF4F790`** `search_request_file_info` (`sub_FFF4F790`) — Requests search 0x10 for the two call signs of the voice file information popup (0x21F4 and 0x21FD, fetched by 0xFFF6B92F / 0xFFF6B93A); restarts at item 0 (0xE8F2) and clears results 0x3E48 and 0x3E4C. [high]
- **`0xFFF4F7BB`** `search_request_file_header_call` (`sub_FFF4F7BB`) — Requests search 0x08 for the call sign kept at 0x1B58 in the voice file header copy when that call changed (caller 0xFFF685EB); clears result 0x3E50. [high]
- **`0xFFF4F7D5`** `search_request_rx_history_all` (`sub_FFF4F7D5`) — Requests search 0x04 for all received calls: restarts at item 0 (0xE8F4) and clears the 52 result words from 0x3E54. [high]
- **`0xFFF4F801`** `search_cancel_rx_history_all` (`sub_FFF4F801`) — Withdraws search 0x04 and clears its 52 results. [high]
- **`0xFFF4F81C`** `search_request_ticker_caller` (`sub_FFF4F81C`) — Requests the name of the received caller for the D-STAR ticker (0x3E32 b6, call from `ticker_call_ptr` 0xFFF12145); result 0x3F38. [high]
- **`0xFFF4F836`** `search_request_history_record` (`sub_FFF4F836`) — Requests search 0x02 for the four calls of the RX history record on display (0x34A2 buffer) and clears results 0x3F24-0x3F30. [high]
- **`0xFFF4F869`** `search_request_ur` (`sub_FFF4F869`) — Requests the name of the set UR call (0x3E32 b5); result 0x3F3C. [high]
- **`0xFFF4F883`** `search_request_r1` (`sub_FFF4F883`) — Requests the name of the set R1 call (0x3E32 b4); result 0x3F40. The restart mask is shared with UR (0x3E3A b5), because one job resolves all three. [high]
- **`0xFFF4F89D`** `search_request_r2` (`sub_FFF4F89D`) — Requests the name of the set R2 call (0x3E32 b3); result 0x3F44; restart bit shared with UR. [high]
- **`0xFFF4F8B7`** `search_request_ticker_repeater` (`sub_FFF4F8B7`) — Requests the name of the repeater for the `SET:` ticker (0x3E32 b2, call from `ticker_repeater_ptr` 0xFFF1228B). Running and restart bit is b4 of 0x3E36/0x3E3A; result 0x3F48. [high]
- **`0xFFF4F8D1`** `search_request_ticker_tx` (`sub_FFF4F8D1`) — Requests the name of the called station for the transmit ticker (0x3E32 b7, call from `ticker_tx_ptr` 0xFFF12284); result 0x3F34. [high]
- **`0xFFF4F8EB`** `search_request_access_history` (`sub_FFF4F8EB`) — Requests search 0x01 for the ten access repeaters of the TX history: restarts at item 0 (0xE8F6) and clears results 0x3F4C-0x3F70. [high]
- **`0xFFF4F916`** `search_request_called_history` (`sub_FFF4F916`) — Requests search 0x3E31 b7 for the twenty called stations of the TX history: item counter 0xE8F8 = 0, results 0x3F74-0x3FC0 cleared. [high]
- **`0xFFF4F944`** `search_request_position_sender` (`sub_FFF4F944`) — Requests the name of the station whose position is shown in the "received position" window (0x3E31 b6); call `r1` to 0xE8B5, result 0x3FC4. [high]
- **`0xFFF4F96C`** `result_repeater_dup` (`sub_FFF4F96C`) — Returns result word 0x3E3C of the duplicate check for the repeater list. [high]
- **`0xFFF4F975`** `result_your_dup` (`sub_FFF4F975`) — Returns result word 0x3E40 of the duplicate check for the call sign memory. [high]
- **`0xFFF4F97E`** `result_single_call` (`sub_FFF4F97E`) — Returns 0x3E44, the result for the single call given with request 0x20. [high]
- **`0xFFF4F987`** `result_file_info` (`sub_FFF4F987`) — Returns result `r1` (0 or 1) of the voice file information calls, 0x3E48 + 4*n. [high]
- **`0xFFF4F996`** `result_file_header_call` (`sub_FFF4F996`) — Returns 0x3E50, the result for the voice file header call. The getter for the RX history array 0x3E54 follows at 0xFFF4F99F and is reached only by the jump at 0xFFF56E91. [high]
- **`0xFFF4F9AE`** `result_ticker_caller` (`sub_FFF4F9AE`) — Returns 0x3F38, the ticker caller result. [high]
- **`0xFFF4F9B7`** `result_history_caller` (`sub_FFF4F9B7`) — Returns 0x3F24, the result for the caller (0x34A6) of the displayed RX history record. [high]
- **`0xFFF4F9C0`** `result_history_called` (`sub_FFF4F9C0`) — Returns 0x3F28, the result for the called station (0x34C2) of that record. [high]
- **`0xFFF4F9C9`** `result_history_rpt_a` (`sub_FFF4F9C9`) — Returns 0x3F2C, the result for the repeater call at 0x34B2 (record offset 0x0C). [high]
- **`0xFFF4F9D2`** `result_history_rpt_b` (`sub_FFF4F9D2`) — Returns 0x3F30, the result for the repeater call at 0x34BA (record offset 0x14). [high]
- **`0xFFF4F9DB`** `result_ur` (`sub_FFF4F9DB`) — Returns 0x3F3C, where the present UR call was found. [high]
- **`0xFFF4F9E4`** `ur_name_get` (`sub_FFF4F9E4`) — Copies the 16-character name of the UR call from 0xE8BD to `r1`; spaces while the search is pending or without a match. [high]
- **`0xFFF4FA11`** `result_r1` (`sub_FFF4FA11`) — Returns 0x3F40, where the R1 call was found. [high]
- **`0xFFF4FA1A`** `r1_name_get` (`sub_FFF4FA1A`) — Copies the 18-character name of R1 (16 plus " G" for a gateway) from 0xE8CD, or spaces. [high]
- **`0xFFF4FA47`** `result_r2` (`sub_FFF4FA47`) — Returns 0x3F44, where the R2 call was found. [high]
- **`0xFFF4FA50`** `r2_name_get` (`sub_FFF4FA50`) — Copies the 18-character name of R2 from 0xE8DF, or spaces. [high]
- **`0xFFF4FA7D`** `result_ticker_repeater` (`sub_FFF4FA7D`) — Returns 0x3F48, the result for the `SET:` ticker repeater. [high]
- **`0xFFF4FA86`** `result_ticker_tx` (`sub_FFF4FA86`) — Returns 0x3F34, the result for the transmit ticker. [high]
- **`0xFFF4FA8F`** `result_access_history` (`sub_FFF4FA8F`) — Returns the result of TX history access repeater `r1` (0-9) from 0x3F4C. [high]
- **`0xFFF4FA9E`** `result_called_history` (`sub_FFF4FA9E`) — Returns the result of TX history called station `r1` (0-19) from 0x3F74. [high]
- **`0xFFF4FAAD`** `result_position_sender` (`sub_FFF4FAAD`) — Returns 0x3FC4, polled by the position window. [high]
- **`0xFFF4FAB6`** `result_name_text` (`sub_FFF4FAB6`) — Turns a result word `r2` (shown as `in_R2` by Ghidra) into 16 characters at `r1`: kind 1 reads the call sign memory name (`sub_FFF5AE5E`, index in the low byte), kind 2 the repeater name (`sub_FFF58E4E`, index in the low half), kind 3 gives spaces, kind 0 leaves the text alone. [high]
- **`0xFFF4FAE6`** `set_calls_change_detect` (`sub_FFF4FAE6`) — Compares the packed UR, R1 and R2 of the active record with copies 0xE8F9, 0xE900 and 0xE907; each changed call is copied and its name search requested. [high]
- **`0xFFF4FB5A`** `search_start_repeater_dup` (`sub_FFF4FB5A`) — Marks search 0x80 as running (0x3E34 b7) and posts job 0x0B type 1 (repeater list only) with the call at 0xE89D. [high]
- **`0xFFF4FE07`** `name_search_scheduler` (`sub_FFF4FE07`) — Main-loop scheduler of all name searches. Checks the set calls for changes, then, only if no search is running (0x3E34-0x3E36 all 0), clears the restart masks and starts the pending request with the highest priority through one of fourteen small starters at 0xFFF4FB5A-0xFFF4FE06. Lists (RX history, TX histories, file calls) are done one item per pass and stay pending until their last item. Order and sources are in the table above. [high]
