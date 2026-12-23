# Storage task, call sign search, RX/TX history and Your Call Sign memory

EEPROM writes take milliseconds, and searching 900 repeaters for a call sign takes long too. The main loop must not wait for either. This part is the radio's answer: a small job queue that the main loop fills and task 4 (0xFFF4303D) works through. The jobs store D-STAR receptions and transmissions, save repeater and GPS memory edits, and find the name that belongs to a call sign.

The rest of the part is what these jobs work on: the RX history (last 50 receptions with message and position), the two TX history lists (10 access repeaters, 20 called stations) and the Your Call Sign memory (200 entries with names).

## How it works

### Job queue

```mermaid
flowchart LR
 M["main loop: received header, message, position, end of transmission, edits, name wanted"] -->|"fill slot, advance write index"| Q["6 slots x 116 B at 0x0FC4"]
 Q --> T["task 4: storage_queue_execute"]
 T -->|"done flag 0xF714-0xF719"| D["main loop: storage_done_service"]
 T --> E["EEPROM via the main-loop mailbox"]
```

Both indices are advanced before use (write 0x127C, read 0x127D, range 0-5), so the queue is empty when they are equal. There is no "full" test; the producers limit themselves with counters instead (at most three RX history jobs, one TX history job; edits are blocked while one is pending).

| Type | Job | Slot contents |
|---|---|---|
| 1 | store received header | +5 flags, +6 46-byte history record |
| 2 | store received message | +4 record, +0x32 20 characters |
| 3 | store received position | +4 record, +0x32 66 bytes |
| 4 | store transmission | +4 UR, R1, R2 (8 each), +0x1C store R1 too, +0x1D row to replace |
| 5 | add / overwrite repeater | +4 u16 position, +6 63-byte record, +0x45 insert |
| 6 | add / overwrite GPS memory | +4 group, +5 index, +6 31-byte record, +0x25 insert |
| 10 | find names of UR, R1, R2 | +4, +0xC, +0x14 |
| 11 | find one name | +4 kind (0 Your, 1 repeater, 2 Your exact, 3 `/` route), +5 call |
| 12 | find the four names of a history entry | +4 flags, +5 caller, +0xD called, +0x15 RXRPT1, +0x1D RXRPT2 |

Pending counters at 0xF71C are raised when a job is queued and lowered when the main loop has dealt with the result: 0 header/message, 1 position, 2 TX history, 3 repeater, 4 GPS memory. Many screens refuse a key while the counter for their data is not zero. RX history jobs wait in the task until the main loop has taken over the previous result (`rx_history_result_unread`), so that the screen never reads a half-updated history. At power-off 0xF711 asks the task to finish the queue and stop. All RX and TX history jobs are blocked while 0xD5B7 is 1.

### Name search

A result is one 32-bit word: `{type, gateway flag, u16 index}`; type 1 = Your Call Sign memory, 2 = repeater list, 3 = not found, 0 = no result yet.

- A call starting with `/` is turned back into a repeater call and searched in the repeater list.
- A call ending in `G` is looked up as gateway: first the repeater entry whose own station equals the gateway call; if that is not module A, an entry with the same gateway and module A or blank is preferred.
- Any other repeater call must match in all 8 characters; module blank and `A` are equal.
- In the Your Call Sign memory an exact match wins. Without one, an entry with the same first 7 characters and a blank 8th is accepted (except for kind 2).
- For a history entry that was a repeater reply the caller is searched in the repeater list instead of the Your Call Sign memory.

The comparisons are done on packed call signs, so all 900 entries need no EEPROM access; only the names are read from there later.

### RX history

50 records in EEPROM, never moved. Their order is a table of ranks: `rank[slot]` = 0 for the newest, 0xFF for a free slot. A new reception takes a free slot or the oldest one (rank 49).

`rx_history_store_header` works like this:

1. If a record with exactly the same four calls exists, it becomes the newest, and its date, time, frequency and flags are updated. It is not stored twice.
2. Otherwise a new record is made.
3. If the previously newest record is all blank, or is a repeater reply while the setting RX Record (RPT) is "Latest Only" (0xFB63 = 1), its slot is given free first. So replies from repeaters do not push real calls out of the history.

In all cases message and position of the record are cleared, because they arrive later as jobs 2 and 3. Those go to the newest record if its calls match, otherwise to any older record with the same calls, otherwise to a new record with blank calls.

| Offset | RX history record (46 B) |
|---|---|
| +0 | caller 8 + 4 (note after the `/`) |
| +0xC / +0x14 | RXRPT1 / RXRPT2 |
| +0x1C | called station |
| +0x24 | frequency u32 |
| +0x28 / +0x2B | date d, m, y / time h, m, s (BCD) |

Flag byte of a record: bits 2-0 = 1 or 2 mark a reply from a repeater, b6 marks a header heard on the uplink (inferred).

### TX history

After a transmission `queue_tx_history` stores UR as called station (not `CQCQCQ`, not blank) and, in DR mode only, R1 as access repeater, also for a CQ call. Both lists are "most recent first" without duplicates. When the list of access repeaters is full the oldest entry goes, but entries that are no longer in the repeater list, and after them entries that can no longer be used as access repeater, are thrown out first.

### Your Call Sign memory

200 slots with call and name in EEPROM, packed calls in RAM and an order table (0xCF44) in backed-up RAM. At power-on the order table is repaired: gaps are closed, double and invalid slot numbers removed. Calls starting with `/` can be hidden for functions where only stations make sense.

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| 0x0FC4 | queue, 6 x 116 B | 0xFFF57C99 |
| 0x127C / 0x127D / 0x127E | write index / read index / discard flag | 0xFFF57D52 |
| 0xF711 | stop request for the task | 0xFFF58296 |
| 0xF712 / 0xF713 | RX history jobs under way (max 3) / TX history job under way | 0xFFF582CB, 0xFFF5842A |
| 0xF714-0xF719 | done flags: repeater, history, position, TX history, GPS memory, search | 0xFFF57D52 |
| 0xF71B | the order of the RX history was changed | 0xFFF5A21E |
| 0xF71C[5] | pending counters | 0xFFF57C19 |
| 0x3E34-0x3E36, 0x3E38-0x3E3A | search running flags, "requested again since the start" flags | 0xFFF57EA9 |
| 0x3E3C-0x3FC4 | search results used by the screens | 0xFFF57EA9 |
| 0x434A, 0x434E, 0x4352 / 0x4356 / 0x435A-0x4366 | raw results: UR, R1, R2 / single / caller, called, RXRPT1, RXRPT2 | 0xFFF58960, 0xFFF589CC, 0xFFF58A22 |
| 0x1280 / 0x1284 | pointers to the packed repeater calls and gateway indices | 0xFFF585DE |
| 0xD00C[50] | RX history: rank per slot | 0xFFF59DC8 |
| 0xF73B, 0xF8A7, 0xFA05 | packed callers, RXRPT1, RXRPT2 per slot | 0xFFF59B9F |
| 0xF899 / 0xF8A0 | called station of the newest / second newest | 0xFFF59B9F |
| 0xF72D / 0xF734 | bitmaps: repeater reply / flag b6 | 0xFFF59D52 |
| 0xFB63 | copy of setting RX Record (RPT) 0xC343 | 0xFFF59CC2 |
| 0xFB64, 0x68CC, 0x6930, 0xFB96, 0xFB97 | age counters of the RX history, never switched on | 0xFFF5A1A2 |
| 0xD03E, 0xFBA4, 0xFBF4, 0xFBA3 | TX access repeaters (10): order, calls, free slots, count | 0xFFF5A8AD |
| 0xD048, 0xFBF7, 0xFC97, 0xFBF6 | TX called stations (20): same | 0xFFF5A8AD |
| 0xCF44, 0xEBED, 0xEBEC, 0xF165 | Your Call Sign: order, packed calls, count, free slots | 0xFFF5ACEE |
| 0xF1E1 / 0xF1E2 / 0xF1C5 | hide `/` calls / there is at least one station call / number shown | 0xFFF5AF1B, 0xFFF5AF5B |
| EEPROM 0x19B01, 0x19ACE + n | RX history records, flags | 0xFFF4EEE5 |
| EEPROM 0x1B4C9, 0x1B519 | TX history: access repeaters, called stations | 0xFFF4F197 |
| EEPROM 0x1880F, 0x18E4F | Your Call Sign: 200 calls x8, 200 names x16 | 0xFFF5ACEE, 0xFFF5AE5E |

## Interfaces

- Producers: received header (0xFFF44368), message (0xFFF4655C), position (0xFFF47B13, 0xFFF499A6, 0xFFF4AF8A), end of transmission (0xFFF53559), repeater and GPS memory editors, the search module (0xFFF4FE07, 0xFFF4FB5A).
- Consumers: `storage_done_service` in the main loop refreshes the history screens (0xFFF4B46E), DR record, repeater list and GPS memory pages and hands results to the search module.
- Inside the task EEPROM is reached through the main-loop mailbox (`eeprom_queued_read/write`); direct calls from the main loop use 0 as access selector, the jobs 7 or 8. Only "zero or not" matters.
- There is no direct contact with another processor here. The received headers, messages and positions originate in the DV DSP and pass the DV link code first.

Missed entry points: 0xFFF57CB4 (advance the write index), 0xFFF582A9, 0xFFF58301, 0xFFF5835A and 0xFFF584BE (slot fillers for types 1, 2, 3 and 5) and 0xFFF5AA88 (delete an entry of a TX history list: `r1` row, `r2` list; frees the slot, closes the gap, count - 1).

## Open questions

- 0x127E makes the task throw all jobs away and stops the main loop from using results. Apart from the reset code no instruction that writes it was found.
- The age counters of the RX history (0xFFF59CCB, 0xFFF5A199, 0xFFF5A1D4) are complete but nothing calls them: one step every 30 calls, an entry would be "too old" after 0xE0FF steps. Probably a planned feature.
- Bit 6 of the reception flags: the name "uplink" is inferred from the use of the repeater calls in RX>CS.

## Functions

### Job queue

- **`0xFFF57C19`** `job_pending_inc` (`sub_FFF57C19`) — Increments pending counter `r1` (0-4) at 0xF71C when a job is queued. [high]
- **`0xFFF57C2E`** `job_pending_try_claim` (`sub_FFF57C2E`) — With task switching locked: if pending counter `r1` is 0 sets it to 1 and returns 1, otherwise returns 0. Unused: no caller found. [high]
- **`0xFFF57C58`** `job_pending_dec` (`sub_FFF57C58`) — Decrements pending counter `r1` under lock, not below 0. Called by the main loop when a result has been taken over. [high]
- **`0xFFF57C7C`** `job_pending_get` (`sub_FFF57C7C`) — Returns pending counter `r1`; ten routines use it to refuse actions while data is being stored. [high]
- **`0xFFF57C8E`** `queue_next_index` (`sub_FFF57C8E`) — Returns the next queue index, 5 is followed by 0. [high]
- **`0xFFF57C99`** `queue_write_slot` (`sub_FFF57C99`) — Returns the address of the slot after the current write index, which the caller may fill. The routine that makes it valid is at 0xFFF57CB4. [high]
- **`0xFFF57CC8`** `storage_queue_init` (`sub_FFF57CC8`) — Power-on: empties the six slots, both indices, all done flags and the pending counters. [high]
- **`0xFFF57D52`** `storage_queue_execute` (`sub_FFF57D52`) — Task side: takes the next slot and runs the routine for its type (table above), then clears the slot, sets the done flag of that job group and advances the read index under lock. If the discard flag 0x127E is set it skips everything that is queued. [high]
- **`0xFFF57E9A`** `storage_queue_not_empty` (`sub_FFF57E9A`) — Returns 1 while read and write index differ; used to empty the queue before power-off. [high]
- **`0xFFF57EA9`** `storage_done_service` (`sub_FFF57EA9`) — Main-loop side: looks at the six done flags. History: reloads the entry or only the position on the open screen. TX history: restarts its name searches. Repeater: corrects the DR record and finishes the list action. GPS memory: finishes the add or overwrite. Search: drops results whose search was requested again meanwhile (0x3E38-0x3E3A; not tested for the position sender, 0x3E35 b6) and copies the others to the result words at 0x3E3C-0x3FC4 according to the running flag in 0x3E34-0x3E36. [high]
- **`0xFFF58296`** `storage_task_stop_request` (`sub_FFF58296`) — Sets 0xF711 at power-off, so that the task ends after its last job. [high]
- **`0xFFF582A0`** `storage_task_stop_requested` (`sub_FFF582A0`) — Returns the stop request to the task loop. [high]
- **`0xFFF582CB`** `queue_rx_header` (`sub_FFF582CB`) — Queues a received header (flags 0xE9E4, record 0xE9F4) as job 1. Ignored when 0xD5B7 is 1 or three history jobs are already under way. The slot filler 0xFFF582A9 belongs to the same IDA function. [high]
- **`0xFFF58328`** `queue_rx_message` (`sub_FFF58328`) — Queues the received 20-character message (0xEA56) together with the record of its header as job 2, under the same limits. [high]
- **`0xFFF58381`** `queue_rx_position` (`sub_FFF58381`) — Queues the received position (66 bytes at 0xEA6A) together with the record of its header as job 3; pending counter 1. [high]
- **`0xFFF583B3`** `tx_from_history_victim` (`sub_FFF583B3`) — Chooses which access repeater the TX history should lose. Only for a full list: the oldest entry that the name search did not find; else the oldest one that is in the repeater list but not usable as access repeater; else 0xFF (normal order). [high]
- **`0xFFF58405`** `queue_tx_history_fill` (`sub_FFF58405`) — Fills a slot for the TX history job: type, 24 bytes of call signs, "store R1" flag and row to replace. [high]
- **`0xFFF5842A`** `queue_tx_history` (`sub_FFF5842A`) — At the end of a transmission: takes the calls of the automatic reply if the transmission was one (0xDB7F b5), otherwise those of the operating record, and queues job 4 unless one is under way. R1 is stored only in DR mode, and after an automatic reply only if its R1 is the R1 of the record. [high]
- **`0xFFF584E1`** `queue_gps_memory_fill` (`sub_FFF584E1`) — Fills a slot for the GPS memory job: group, index, 31-byte record and insert flag. The IDA function also contains the common commit 0xFFF57CB4 and the filler for repeater jobs 0xFFF584BE. [high]
- **`0xFFF5850B`** `queue_gps_memory` (`sub_FFF5850B`) — Raises pending counter 4 and queues job 6 for `gps_mem_store_request`. [high]
- **`0xFFF5852C`** `queue_search_ur_r1_r2` (`sub_FFF5852C`) — Queues job 10 with the 24 bytes UR, R1, R2 at `r1`. [high]
- **`0xFFF58559`** `queue_search_single` (`sub_FFF58559`) — Queues job 11: search kind `r1` and one call sign. [high]
- **`0xFFF58574`** `queue_search_rx_entry` (`sub_FFF58574`) — Queues job 12 with the flags and the four calls of the history entry on the screen (0x34A6, 0x34C2, 0x34B2, 0x34BA). [high]
- **`0xFFF585BA`** `queue_unused_storage_job` (`sub_FFF585BA`) — Allocates a storage queue slot via `queue_write_slot` (`0xFFF57C99`), writes job type `r1` at `+0`, copies 8 bytes from `r2` to `+4`..`+0xB`, stores 32-bit `r3` at `+0xC` and byte `r4` at `+0x10`, and commits via tail-branch to `0xFFF57CB4`. Unused: no caller, no ROM pointer, and no dispatcher case in `storage_queue_execute` (`0xFFF57D52`) consumes this layout. [med]

### Name search

- **`0xFFF585DE`** `search_init` (`sub_FFF585DE`) — Stores the addresses of the packed repeater calls and the gateway index table in 0x1280 and 0x1284 and clears the busy flags. [high]
- **`0xFFF58610`** `your_call_search_flagged` (`sub_FFF58610`) — Runs `search_your_call` with busy flag 0xF728 set meanwhile. [high]
- **`0xFFF58628`** `your_call_search_busy` (`sub_FFF58628`) — Returns busy flag 0xF728. Unused: no caller found. [high]
- **`0xFFF58636`** `slash_search_flagged` (`sub_FFF58636`) — Runs `search_slash_call` with busy flag 0xF729 set meanwhile. [high]
- **`0xFFF5864C`** `slash_search_busy` (`sub_FFF5864C`) — Returns busy flag 0xF729. Not called from anywhere. [high]
- **`0xFFF5865A`** `repeater_search_flagged` (`sub_FFF5865A`) — Searches a repeater call with busy flag 0xF72A set: a call ending in `G` with `search_gateway_call` (result flag 1), any other with `search_repeater_call` (result flag 0). [high]
- **`0xFFF58686`** `repeater_search_busy` (`sub_FFF58686`) — Returns busy flag 0xF72A; there is no reference to it. [high]
- **`0xFFF58694`** `search_slash_call` (`sub_FFF58694`) — Searches the repeater that a `/` route points to: the 6 characters after the `/` as call, module from the 8th character, blank and `A` equal. Returns the list position or 0xFFFF. [high]
- **`0xFFF5872F`** `search_gateway_call` (`sub_FFF5872F`) — Finds the repeater entry for a gateway call: the first entry whose station equals the gateway. If its module is not A or blank, looks further for an entry with the same gateway index and module A or blank and prefers that. Returns the position or 0xFFFF. [high]
- **`0xFFF587F0`** `search_repeater_call` (`sub_FFF587F0`) — Finds a repeater by its packed call sign. Module A or blank matches either; all other modules must match exactly. Returns the position or 0xFFFF. [high]
- **`0xFFF58894`** `search_your_call` (`sub_FFF58894`) — Finds a call in the Your Call Sign memory. An exact match is best; if `r2` is 0 an entry with a blank 8th character is the second choice. Returns the index or 0xFF. [high]
- **`0xFFF58904`** `result_slash` (`sub_FFF58904`) — Runs the `/` route search and writes {2, 0, position} to the result word if something was found. [high]
- **`0xFFF58922`** `result_repeater` (`sub_FFF58922`) — Runs the repeater search and writes {2, gateway flag, position} if something was found. [high]
- **`0xFFF58946`** `result_your` (`sub_FFF58946`) — Runs the Your Call Sign search and writes {1, 0, index} if something was found. [high]
- **`0xFFF58960`** `search_ur_r1_r2_execute` (`sub_FFF58960`) — Work of job 10: finds UR (memory or `/` route), R1 and R2 (repeater list) and stores the results at 0x434A, 0x434E, 0x4352; type 3 for calls that were not found. [high]
- **`0xFFF589CC`** `search_single_execute` (`sub_FFF589CC`) — Work of job 11: one search of the kind asked for, result at 0x4356, type 3 if not found. [high]
- **`0xFFF58A22`** `search_rx_entry_execute` (`sub_FFF58A22`) — Work of job 12: finds caller, called station, RXRPT1 and RXRPT2 of a reception and stores the results at 0x435A-0x4366. The caller of a repeater reply (flags 1 or 2) is searched as a repeater. [high]
- **`0xFFF58ABA`** `search_result_ur_ptr` (`sub_FFF58ABA`) — Returns the address of the UR result (0x434A). [high]
- **`0xFFF58AC1`** `search_result_r1_ptr` (`sub_FFF58AC1`) — Returns the address of the R1 result (0x434E). [high]
- **`0xFFF58AC8`** `search_result_r2_ptr` (`sub_FFF58AC8`) — Returns the address of the R2 result (0x4352). [high]
- **`0xFFF58ACF`** `search_result_single_ptr` (`sub_FFF58ACF`) — Returns the address of the result of a single search (0x4356); it serves the duplicate checks and the list name searches. [high]
- **`0xFFF58AD6`** `search_result_caller_ptr` (`sub_FFF58AD6`) — Returns 0x435A, the result for the caller of a history entry. [high]
- **`0xFFF58ADD`** `search_result_called_ptr` (`sub_FFF58ADD`) — Returns 0x435E, the result for the called station. [high]
- **`0xFFF58AE4`** `search_result_rxrpt1_ptr` (`sub_FFF58AE4`) — Returns 0x4362, the result for RXRPT1. [high]
- **`0xFFF58AEB`** `search_result_rxrpt2_ptr` (`sub_FFF58AEB`) — Returns 0x4366, the result for RXRPT2. [high]

### RX history: list management

- **`0xFFF59A76`** `rx_history_delete` (`sub_FFF59A76`) — Deletes reception `r1` (0 = newest) by giving its slot free and lowering the higher ranks. Reloads the called-station cache if one of the two newest was deleted. The rank table lies in the settings RAM and is saved later with the settings. [high]
- **`0xFFF59A9E`** `rx_history_delete_all` (`sub_FFF59A9E`) — Sets all 50 ranks to 0xFF (saved later with the settings); the records themselves stay in EEPROM. [high]
- **`0xFFF59AB8`** `rx_history_init` (`sub_FFF59AB8`) — Power-on: asks for the rank table (no effect, see `rx_rank_table_read`; the copy at 0xD00C is already restored with the settings) and, for every used slot, reads flags, caller and both repeater calls (and the called station of the two newest) into the RAM caches. [high]
- **`0xFFF59B9F`** `rx_history_cache_update` (`sub_FFF59B9F`) — Updates the caches for slot `r1` after a new header `r2`: caller, RXRPT1, RXRPT2, called station of the newest, and that of the second newest read from EEPROM. [high]
- **`0xFFF59C15`** `rx_history_called_cache_reload` (`sub_FFF59C15`) — Reads the called stations of the two newest receptions again, blank if there are fewer. [high]
- **`0xFFF59C5E`** `rx_history_cache_export` (`sub_FFF59C5E`) — Copies the RX history caches (callers, called stations, RXRPT1, RXRPT2, ranks and both flag bitmaps) to seven addresses given by the caller; used for the RX>CS snapshot. [high]
- **`0xFFF59CC2`** `rx_history_option_set` (`sub_FFF59CC2`) — Stores setting RX Record (RPT) in 0xFB63: 1 = keep only the latest repeater reply. [high]
- **`0xFFF59CCB`** `rx_history_age_tick` (`sub_FFF59CCB`) — Meant to be called regularly: every 30th call advances the clock 0x6930 and marks entries older than 0xE0FF steps with state 2. Unused: no caller found. [high]
- **`0xFFF59D35`** `find_rank_1based` (`sub_FFF59D35`) — Searches value `r3` in a table of `r2` bytes and returns its position counted from 1, or 0. [high]
- **`0xFFF59D52`** `rx_history_flag_bitmaps` (`sub_FFF59D52`) — Updates the two bitmaps of a record from its flag byte: 0xF72D for types 1 and 2 (repeater reply), 0xF734 for b6. [high]
- **`0xFFF59D8B`** `rx_slot_of_rank` (`sub_FFF59D8B`) — Returns the slot that holds reception `r1` (0 = newest), 0xFF if there is none. [high]
- **`0xFFF59DA0`** `rx_oldest_slot` (`sub_FFF59DA0`) — Returns the slot with rank 49, the one to overwrite when all are used. [high]
- **`0xFFF59DB4`** `rx_free_slot` (`sub_FFF59DB4`) — Returns the first slot with rank 0xFF, or 0xFF when the history is full. [high]
- **`0xFFF59DC8`** `rx_rank_make_newest` (`sub_FFF59DC8`) — Raises all used ranks by one and gives slot `r1` rank 0. [high]
- **`0xFFF59DEB`** `rx_rank_remove` (`sub_FFF59DEB`) — Takes slot `r1` out of the order: higher ranks go down by one, its own becomes 0xFF. [high]
- **`0xFFF59E12`** `rx_entry_is_reply` (`sub_FFF59E12`) — Returns 1 if reception `r1` was a repeater reply (bitmap 0xF72D). [high]
- **`0xFFF59E33`** `rx_entry_is_uplink` (`sub_FFF59E33`) — Returns bitmap 0xF734 (flag b6) for reception `r1`. Unused: no caller found. [high]
- **`0xFFF59E54`** `rx_calls_all_blank` (`sub_FFF59E54`) — Returns 1 if all four calls of a history record are blank. [high]
- **`0xFFF59E9F`** `rx_calls_equal` (`sub_FFF59E9F`) — Compares a history record with four separate calls: caller 12 characters, RXRPT1, RXRPT2 and called station 8 each. [high]
- **`0xFFF59EE6`** `rx_records_equal` (`sub_FFF59EE6`) — Compares the four calls of two history records with `rx_calls_equal`. [high]
- **`0xFFF59EF6`** `rx_history_new_entry` (`sub_FFF59EF6`) — Stores a new record: free or oldest slot, rank 0, caches, record and flags to EEPROM. Returns the slot number counted from 1. [high]
- **`0xFFF59F3F`** `rx_entry_blank` (`sub_FFF59F3F`) — Fills the caller's buffers with an empty reception: blank calls, date and time 0x99, frequency 0, blank message, empty position. [high]
- **`0xFFF59FB1`** `rx_history_count` (`sub_FFF59FB1`) — Returns the number of stored receptions. [high]
- **`0xFFF59FCD`** `rx_history_read` (`sub_FFF59FCD`) — Reads one reception (last stack argument, 0 = newest) into the buffers given: record and flags, message, position, age. A NULL pointer skips that part. Beyond the last entry an empty reception is delivered. [high]
- **`0xFFF5A058`** `rx_history_age_init` (`sub_FFF5A058`) — Clears the age counters, their state bytes and the enable flag 0xFB96. [high]

### RX history: EEPROM fields

- **`0xFFF5A085`** `rx_rank_table_read` (`sub_FFF5A085`) — Asks `rx_history_eeprom_access` to read field 8 (rank table). That routine has no case for field 8, so nothing is read; the table 0xD00C is part of the settings RAM, which is saved and restored as a block. [high]
- **`0xFFF5A09C`** `rx_rank_table_write` (`sub_FFF5A09C`) — Asks `rx_history_eeprom_access` to write field 8 (rank table). That routine has no case for field 8, so nothing is written here; the table 0xD00C is saved with the settings (`nv_save_step`). [high]
- **`0xFFF5A0B5`** `rx_flags_read` (`sub_FFF5A0B5`) — Reads and returns the flag byte (field 9) of record `r1`. [high]
- **`0xFFF5A0CF`** `rx_flags_write` (`sub_FFF5A0CF`) — Writes the flag byte (field 9); the access routine also updates the two bitmaps. [high]
- **`0xFFF5A0ED`** `rx_message_read` (`sub_FFF5A0ED`) — Reads the 20-character message (field 0x0A) of a record. [high]
- **`0xFFF5A103`** `rx_message_write` (`sub_FFF5A103`) — Writes the 20-character message (field 0x0A) of a record. [high]
- **`0xFFF5A11B`** `rx_position_read` (`sub_FFF5A11B`) — Reads the 66-byte position data (field 0x0B) of a record. [high]
- **`0xFFF5A131`** `rx_position_write` (`sub_FFF5A131`) — Writes the 66-byte position data (field 0x0B) of a record. [high]
- **`0xFFF5A149`** `rx_field_read` (`sub_FFF5A149`) — Reads field `r3` of a record: one of the calls, date, frequency, time, or 0xFF for all 46 bytes. [high]
- **`0xFFF5A161`** `rx_field_write` (`sub_FFF5A161`) — Writes field `r3` of a record, the counterpart of `rx_field_read`. [high]
- **`0xFFF5A179`** `rx_record_and_flags_read` (`sub_FFF5A179`) — Reads the flag byte and the complete record in two accesses. [high]
- **`0xFFF5A199`** `rx_history_age_enable` (`sub_FFF5A199`) — Sets the enable flag 0xFB96 of the age counters. Never called, so ages are always "unknown". [high]
- **`0xFFF5A1A2`** `rx_history_age_stamp` (`sub_FFF5A1A2`) — When ages are enabled notes the present clock for a record and state 1, otherwise state 0. [high]
- **`0xFFF5A1D4`** `rx_history_age_of_rank` (`sub_FFF5A1D4`) — Returns the age of reception `r2` through `r1`. Not referenced anywhere. [high]
- **`0xFFF5A1F0`** `rx_history_age_of_slot` (`sub_FFF5A1F0`) — Returns clock minus time stamp of a slot, or 0xFFFF when no valid stamp exists. [high]

### RX history: jobs

- **`0xFFF5A21E`** `rx_history_store_header` (`sub_FFF5A21E`) — Work of job 1. Waits until the previous result was read, then stores the header: an entry with the same four calls is moved to the top and gets the new date, time, frequency and flags; without one a new entry is made. A newest entry that is blank, or with 0xFB63 = 1 is a repeater reply, is dropped in both cases. Clears message and position of the entry. [high]
- **`0xFFF5A396`** `rx_history_store_message` (`sub_FFF5A396`) — Work of job 2: writes the message to the newest entry if its calls match, else to an older entry with the same calls. If there is none it uses a newest entry with blank calls or makes one. [high]
- **`0xFFF5A4AD`** `rx_history_store_position` (`sub_FFF5A4AD`) — Work of job 3: the same search as for the message, but writes the 66-byte position data. [high]
- **`0xFFF5A5C4`** `rx_history_result_unread` (`sub_FFF5A5C4`) — Returns 1 while a history or position done flag has not been handled by the main loop; the task waits for it before changing the history again. [high]

### TX history

- **`0xFFF5A847`** `tx_from_history_delete` (`sub_FFF5A847`) — Deletes row `r1` of the access repeater list; loads list number 0 and jumps to the common routine 0xFFF5AA88. [high]
- **`0xFFF5A84E`** `tx_from_history_clear` (`sub_FFF5A84E`) — Empties the access repeater list: order 0xFF, all 10 slots free, count 0. [high]
- **`0xFFF5A877`** `tx_to_history_delete` (`sub_FFF5A877`) — Deletes row `r1` of the called station list through 0xFFF5AA88 with list number 1. [high]
- **`0xFFF5A87E`** `tx_to_history_clear` (`sub_FFF5A87E`) — Empties the called station list: order 0xFF, all 20 slots free, count 0. [high]
- **`0xFFF5A8A8`** `tx_history_clear_all` (`sub_FFF5A8A8`) — Empties both TX history lists. [high]
- **`0xFFF5A8AD`** `tx_history_init` (`sub_FFF5A8AD`) — Power-on: reads the calls of both lists from EEPROM following the order tables, and sets up counts and free-slot bitmaps. [high]
- **`0xFFF5A95C`** `tx_from_history_count` (`sub_FFF5A95C`) — Returns the number of stored access repeaters. [high]
- **`0xFFF5A965`** `tx_to_history_count` (`sub_FFF5A965`) — Returns the number of stored called stations. [high]
- **`0xFFF5A96E`** `tx_from_history_call` (`sub_FFF5A96E`) — Copies access repeater `r2` (0 = most recent) to `r1`. [high]
- **`0xFFF5A997`** `tx_to_history_call` (`sub_FFF5A997`) — Copies called station `r2` (0 = most recent) to `r1`. [high]
- **`0xFFF5A9C0`** `tx_history_move_to_front` (`sub_FFF5A9C0`) — Puts slot `r1` at the front of a list: from row `r2`, or as a new entry (0xFF), in which case the count grows up to the list size. [high]
- **`0xFFF5AA23`** `tx_history_slot_store` (`sub_FFF5AA23`) — Stores a call in a slot, in RAM and in EEPROM. Skipped when the slot is used and already holds this call, which saves write cycles. [high]
- **`0xFFF5AAFB`** `tx_history_free_slot` (`sub_FFF5AAFB`) — Returns the first free slot of a list, 0xFF if there is none. [high]
- **`0xFFF5AB36`** `tx_history_find` (`sub_FFF5AB36`) — Returns the row of a call in a list, 0xFF if it is not there. [high]
- **`0xFFF5AB8E`** `tx_history_read` (`sub_FFF5AB8E`) — Reads one call of a TX history list from EEPROM. [high]
- **`0xFFF5ABAC`** `tx_history_write` (`sub_FFF5ABAC`) — Writes one call of a TX history list to EEPROM. [high]
- **`0xFFF5ABCC`** `tx_history_add` (`sub_FFF5ABCC`) — Adds a call to a list. A known call only moves to the front; otherwise it takes a free slot, or in a full list the suggested row (access repeaters only) or the oldest one. [high]
- **`0xFFF5AC50`** `tx_history_changed_service` (`sub_FFF5AC50`) — Main loop, after a TX history job: restarts the name search for the called stations and, if changed, for the access repeaters. [high]
- **`0xFFF5AC75`** `tx_history_store_execute` (`sub_FFF5AC75`) — Work of job 4: adds UR to the called stations unless it is `CQCQCQ` or blank. Independently of that, if the flag is set, adds R1 to the access repeaters unless blank. Notes which list changed in 0xFBA1/0xFBA2. [high]

### Your Call Sign memory

- **`0xFFF5ACDF`** `your_call_order_erase` (`sub_FFF5ACDF`) — Reset: sets the 200-byte order table to 0xFF. [high]
- **`0xFFF5ACEE`** `your_call_init` (`sub_FFF5ACEE`) — Power-on: repairs the order table (closes gaps, removes invalid and double slot numbers), reads all calls from EEPROM and keeps them packed in RAM, then counts. [high]
- **`0xFFF5AE35`** `your_call_read` (`sub_FFF5AE35`) — Unpacks call sign `r2` of the list; returns 1 if the index is beyond the end. [high]
- **`0xFFF5AE5E`** `your_name_read` (`sub_FFF5AE5E`) — Reads the 16-character name of entry `r2` directly from EEPROM; returns 1 if the index is beyond the end. [high]
- **`0xFFF5AE91`** `your_call_count` (`sub_FFF5AE91`) — Returns the number of entries. With `r1` not 0 it returns 0 if the memory holds only `/` calls. [high]
- **`0xFFF5AEB1`** `your_call_selectable` (`sub_FFF5AEB1`) — Returns 1 if the call in slot `r1` is shown: 0 only for `/` calls while they are hidden (0xF1E1). [high]
- **`0xFFF5AEE3`** `your_call_is_repeater` (`sub_FFF5AEE3`) — Returns 1 if entry `r1` starts with `/`. [high]
- **`0xFFF5AF1B`** `your_call_count_update` (`sub_FFF5AF1B`) — Counts all entries (0xEBEC) and those shown with the present filter (0xF1C5). [high]
- **`0xFFF5AF5B`** `your_call_any_station_update` (`sub_FFF5AF5B`) — Sets 0xF1E2 if at least one entry does not start with `/`. [high]
- **`0xFFF5AF9E`** `your_call_free_bitmap_byte` (`sub_FFF5AF9E`) — Returns byte `r1` (0-24) of the free-slot bitmap 0xF165, 0xFF beyond the end. Unused: no caller found. [high]
