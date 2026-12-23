# GPS memories, grid locator, near-repeater search and calendar (main CPU)

This part keeps the 100 GPS memories (27 groups, A-Z plus one group without a letter), converts positions between the binary, text, degrees-minutes-seconds and Maidenhead forms, and copies the position of the memory that is chosen for the GPS alarm. It also holds the search for the 20 nearest D-STAR/FM repeaters ("NEAR REPEATER") and the calendar arithmetic that converts UTC to local time.

It covers 0xFFF5B952-0xFFF5CD8B. The insert, remove and move routines of the memory list are just below this range (0xFFF5B49D-0xFFF5B74F, part M13).

## How it works

### Position formats

| Form | Layout | Example |
|---|---|---|
| Binary, 4 bytes | degrees u8, minutes x 1000 u16 (0-59999), hemisphere letter | 34, 37385, 'N' |
| Text latitude, 9 characters | `DDMMmmmmH` (minutes with 4 decimals, the last is always 0) | `343738500N` cut to `34373850N` |
| Text longitude, 10 characters | `DDDMMmmmmH` | `135342400E` |
| Packed pair, 6 bytes | latitude 3 bytes, longitude 3 bytes; the hemispheres are in a separate 2-bit array | 0xFC9A |
| Hemisphere code, 2 bits | 0 = N E, 1 = N W, 2 = S E, 3 = S W (letters in ROM 0xFFF9CDFF `NENWSESW`) | 0xFEF2 |
| Signed integer | sign x (degrees x 60000 + minutes x 1000), used for the group alarm area | 0xFFF5C0D7 |
| Double | sign x minutes of arc (degrees x 60 + minutes) | 0x1330 |

### GPS memory list

A memory lives in the EEPROM as a 30-byte record; RAM only holds what is needed to list and to compare.

- `order[100]` at 0xD0FC holds record numbers, sorted by group. 0xFF = unused place.
- `group_start[27]` at 0xD160 holds the place in `order` where each group begins, 0xFF for an empty group. The number of memories of a group is the start of the next non-empty group (or the total) minus its own start.
- The bitmap 0xFF1E (13 bytes, 1 = free) finds a free record; the total is at 0xFF2B.

So `(group, index)` -> `order[group_start[group] + index]` -> record number -> EEPROM address `0x1B61D + 30 x n`. Group names (16 bytes) are at `0x1C1D5 + 16 x (group - 1)`.

Record layout: bytes 0-3 latitude, 4-7 longitude (binary form), the rest is altitude, date, time and name, handled by the pages; in RAM byte 30 holds the group.

**Power-on** (`gps_memory_index_rebuild`): walks through `order`, throws out invalid and double record numbers, closes the gaps, corrects the group starts, marks used records, reads each record from the EEPROM and copies its position to 0xFC9A. Finally it checks the group starts and loads the alarm target.

**Store** (`gps_memory_store`): an existing memory is overwritten in place; if its group byte changed it is removed from the old group and appended to the new one. A new memory takes the first free record. After each change four things are kept in step: the alarm selection (0xD189-0xD18B), the memory shown on the MEM page (0xD187/0xD188), the mark "position changed" (0xFFF54D1B) and the group alarm (0xFFF54D2B).

### Alarm target

`gps_alarm_select` stores kind, group and index. For kind 3 (one memory) the position is written as text to 0xFF0B (latitude) and 0xFF14 (longitude), from where task 2 (0xFFF54755) calculates distance and direction.

### Near-repeater search

Repeater positions are kept in packed form in RAM for all 900 repeater memories: latitudes at 0xFF2C, longitudes at 0x109B8 (3 bytes each, 0xFF = no position) and hemispheres at 0x11444. The repeater list writes them (0xFFF5934D).

```mermaid
flowchart LR
  S[near_search_request] -->|0x11525 = 1, busy 0x132C = 1| W[near_search_wake, main loop]
  W -->|wake task 3| T[near_repeater_search]
  T -->|per repeater| D[distance 0xFFF54111, km and degrees]
  D --> L[20 nearest up to 160 km]
  L -->|busy = 0| P[screen 9E]
```

The own position is the manual one (0xC34A = 2) or the last GPS position at 0x11527/0x11530. For each repeater with a position the great-circle distance and bearing are computed in double precision. Results of more than 160 km are ignored; the others are inserted in a list sorted by distance, stored as distance x 100. The bearing is rounded to 16 points: `n = degrees x 4 / 45`, halved with rounding, 16 -> 0 (22.5 degrees per point). If a repeater changes while the search runs (0x11526) the search is cancelled and requested again.

### Maidenhead locator

`grid_locator`: longitude + 180 and latitude + 90 in whole degrees and thousandths of a minute.

| Character | Formula |
|---|---|
| 1, 2 | `A + lon / 20`, `A + lat / 10` |
| 3, 4 | `0 + (lon % 20) / 2`, `0 + lat % 10` |
| 5 | `A + minutes(lon) / 5`, plus 12 when the degree is odd |
| 6 | `A + minutes(lat) / 2.5` |

90 degrees N is replaced by 89 59.9999 and 180 degrees E by 179 59.9999 so that no letter runs over.

### UTC to local time

`minutes = offset + minute + 1440`, `hour = hour + minutes / 60`; the sum of hours then says whether the date is the day before (< 24), the same (< 48) or the day after. The date goes through the day of the year in both directions; years are two digits and wrap 99 <-> 0.

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| 0xD0FC | order of the memories: 100 record numbers | 0xFFF5BCDC |
| 0xD160 | first place of each of the 27 groups, 0xFF empty | 0xFFF5BB70 |
| 0xD187, 0xD188 | group and index shown on the MEM page | 0xFFF5C212 |
| 0xD189-0xD18B | alarm kind (3 = one memory), group, index | 0xFFF5BFA4 |
| 0xFC9A | 100 packed positions of 6 bytes | 0xFFF5C13E |
| 0xFEF2 | 100 hemisphere codes of 2 bits | 0xFFF5C13E |
| 0xFF0B, 0xFF14 | alarm target, text latitude (9) and longitude (10) | 0xFFF5C3BF |
| 0xFF1E | free-record bitmap (13 bytes, 1 = free) | 0xFFF5C47A |
| 0xFF2B | number of memories | 0xFFF5BBC8 |
| 0xFF2C, 0x109B8, 0x11444 | repeater latitudes, longitudes (900 x 3), hemispheres (225 bytes) | 0xFFF5C6E0 |
| 0x11525, 0x11526 | search requested; positions changed, start again | 0xFFF5C7B3, 0xFFF5C70C |
| 0x11527, 0x11530 | GPS position for the search, text 9 + 10, 0xFF = none | 0xFFF5C64A |
| 0x12A0, 0x12C8, 0x1318 | result: u16 repeater number [20], u32 distance x 100 [20], direction 0-15 [20] | 0xFFF5C7D2 |
| 0x132C | search busy | 0xFFF5C79E |
| 0x1330, 0x1340, 0x1350 | doubles: repeater lat/lon, own lat/lon, distance and bearing | 0xFFF5C7D2 |
| EEPROM 0x1B61D, 0x1C1D5 | records 100 x 30 bytes, group names 26 x 16 bytes | 0xFFF5649F |
| ROM 0xFFF9EF68, 0xFFF9EF74 | days per month, two copies | 0xFFF5CD2A |

## Interfaces

- Called by the GPS pages (0xFFF30DE9, 0xFFF31101, 0xFFF312EB), the memory editor (0xFFF57D52, 0xFFF5566A, 0xFFF55E6A), the group alarm (0xFFF5B00E), `session_init` 0xFFF1B9B1, task 3 (0xFFF4301D) and the near-repeater screen (0xFFF4D153).
- EEPROM access goes through `sub_FFF5649F`: flag 0 = direct (0xFFF175AE read, 0xFFF1754D write, only at start), other value = queued to the main task (0xFFF4E5B0, 0xFFF4E5D2). Item kind 2 (order list) does nothing there: the list itself is not saved by these calls.
- Great-circle calculation: 0xFFF54111 with the double-precision library 0xFFF7Bxxx.
- **Missed entry points:** 0xFFF5C092 (read group name) and 0xFFF5C0AC (write group name) are shared tails that IDA attached to 0xFFF5BBBF and 0xFFF5B49D.

## Open questions

- `lat_text_to_seconds`, `lon_text_to_seconds` and `gps_memory_group_of_place` have no caller and no table entry; they are probably unused.

*(Resolved: `0xD0FC` (100-byte order list) and `0xD160` (27-byte group-start table) survive power-off because they lie inside entry 4 of the settings EEPROM table `0xFFF7E4BC` — RAM `0xC797..0xD18D` (length `0x09F7`), mirror `0x9BF4`, EEPROM `0x1D240` (specifically `0x1DBA5..0x1DC23`), persisted automatically by the background dirty-byte diff. That is why `sub_FFF5649F` intentionally ignores kind 2.)*

## Functions

- **`0xFFF5B952`** `lat_binary_to_text` (`sub_FFF5B952`) — Converts a 4-byte binary latitude (degrees u8, minutes x 1000 u16, hemisphere) to the 9 characters `DDMMmmm0H`. The code is the same as `0xFFF5C2E7`; this copy serves the display (latitude format, grid locator) and the WAV comment. [high]
- **`0xFFF5B9B9`** `lon_text_to_seconds` (`sub_FFF5B9B9`) — Converts the text longitude `DDDMMmmmmH` to `DDDMMSSH`: the minute fraction becomes rounded seconds, with carry into minutes and degrees and a limit at 180 00 00; up to two leading zeros become spaces. No caller found. [high]
- **`0xFFF5BA86`** `lat_text_to_seconds` (`sub_FFF5BA86`) — Latitude counterpart, `DDMMmmmmH` to `DDMMSSH`: rounds the fraction to seconds with carry, limits at 90 degrees and blanks one leading zero. No caller found. [high]
- **`0xFFF5BB17`** `gps_memory_group_of_place` (`sub_FFF5BB17`) — Finds the group that contains place `r1` of the order list by searching the group starts (`0xD160..0xD17A`) from the last group down; returns 27 (`0x1B`) if the place is at or beyond the last memory (`param_1 >= 0xFF2B`) and 0 if nothing matches. No caller found. [high]
- **`0xFFF5BB46`** `gps_memory_first_group` (`sub_FFF5BB46`) — Returns the first group (0-26) that contains a memory, 0xFF if there are no memories at all. [high]
- **`0xFFF5BB70`** `gps_memory_group_count` (`sub_FFF5BB70`) — Returns the number of memories in group `r1`: start of the next non-empty group minus its own start, or total minus start for the last one; 0 for an empty or invalid group. [high]
- **`0xFFF5BBBF`** `gps_group_name_read` (`sub_FFF5BBBF`) — Reads the 16-character name of group `r2` (1-26, EEPROM 0x1C1D5 + 16 x (group - 1)) into the buffer `r1` with a direct EEPROM read; the body is the shared tail at 0xFFF5C092. [high]
- **`0xFFF5BBC8`** `gps_memory_total` (`sub_FFF5BBC8`) — Returns the number of GPS memories in use (0xFF2B). [high]
- **`0xFFF5BBD1`** `gps_memory_load` (`sub_FFF5BBD1`) — Loads memory `r3` of group `r2` into the 31-byte buffer `r1`: reads the 30-byte EEPROM record and writes the group number to byte 30. Does nothing when the group is empty or invalid. [high]
- **`0xFFF5BC09`** `gps_memory_position_signed` (`sub_FFF5BC09`) — Returns the position of memory (`r3`, `r4`) as two signed integers in thousandths of a minute, for the group alarm; the result is false when the place is not below 100. [high]
- **`0xFFF5BC41`** `gps_memory_position_binary` (`sub_FFF5BC41`) — Writes latitude and longitude of memory (`r3`, `r4`) in the 4-byte binary form, with the hemisphere letters taken from the 2-bit array; used by the MEM page. [high]
- **`0xFFF5BCB1`** `gps_alarm_target_text` (`sub_FFF5BCB1`) — Copies the text position of the alarm target (9 characters at 0xFF0B, 10 at 0xFF14) to two buffers, for the ALM page and the distance task. [high]
- **`0xFFF5BCDC`** `gps_memory_index_rebuild` (`sub_FFF5BCDC`) — Power-on check of the memory list: removes invalid and double entries from the order list 0xD0FC, moves the rest together, corrects the group starts 0xD160, rebuilds the free bitmap and the total, and loads every used position from the EEPROM into 0xFC9A. If an entry was removed while one memory was the alarm source, the alarm is switched off. Group starts that point beyond the total or do not increase are set to 0xFF, and the alarm target is refreshed at the end. [high]
- **`0xFFF5BE97`** `grid_locator` (`sub_FFF5BE97`) — Calculates the six-character Maidenhead locator from a text latitude and longitude with integer arithmetic; replaces 90 N and 180 E by the largest value below. [high]
- **`0xFFF5BFA4`** `gps_alarm_select` (`sub_FFF5BFA4`) — Stores the alarm kind, group and index (0xD189-0xD18B, through 0xFFF56558) and, for kind 3, loads the position of that memory as the alarm target. [high]
- **`0xFFF5BFC3`** `minute_fraction_to_seconds` (`sub_FFF5BFC3`) — Converts four fraction digits (1/10000 minute) to two rounded second digits (`x x 60 / 5000`, halved with rounding); returns 1 and writes `00` when the result is 60, so the caller must carry. [high]
- **`0xFFF5C02F`** `gps_record_read` (`sub_FFF5C02F`) — Reads the 30-byte EEPROM record number `r2` into buffer `r1`; `r3` = 0 selects direct access, other values the queued one. [high]
- **`0xFFF5C048`** `gps_record_write` (`sub_FFF5C048`) — Writes the 30-byte record `r2` from buffer `r1` to the EEPROM, direct or queued as in `gps_record_read`. [high]
- **`0xFFF5C062`** `gps_order_read_stub` (`sub_FFF5C062`) — Same request builder for "read the order list" (kind 2). The access function 0xFFF5649F has no code for kind 2, so nothing is read. [high]
- **`0xFFF5C07A`** `gps_order_write_stub` (`sub_FFF5C07A`) — Request "write the order list" (kind 2, write flag 1), called after every insert and remove; has no effect for the same reason. [high]
- **`0xFFF5C0C6`** `bits2_get` (`sub_FFF5C0C6`) — Returns entry `r2` of an array of 2-bit values (four per byte, lowest first); here for the hemisphere codes. [high]
- **`0xFFF5C0D7`** `gps_memory_lat_signed` (`sub_FFF5C0D7`) — Latitude of record `r1` as signed thousandths of a minute: `(degrees x 60000 + minutes) x sign`. [high]
- **`0xFFF5C10A`** `gps_memory_lon_signed` (`sub_FFF5C10A`) — Longitude of record `r1` as signed thousandths of a minute, west negative. [high]
- **`0xFFF5C13E`** `gps_position_cache_set` (`sub_FFF5C13E`) — Copies latitude and longitude of a record (passed by value on the stack) to the packed table 0xFC9A entry `r1` and its hemisphere code to 0xFEF2, with task switching locked. [high]
- **`0xFFF5C180`** `gps_alarm_after_delete` (`sub_FFF5C180`) — Adjusts a one-memory alarm after memory (`r1`, `r2`) was deleted: switches the alarm off and stops it (0xFFF54D93, 0xFFF54D69) if it was the target, otherwise lowers the index when the deleted one was before it. [high]
- **`0xFFF5C1D3`** `gps_alarm_after_group_delete` (`sub_FFF5C1D3`) — Switches a one-memory alarm off and stops it when its whole group `r1` was deleted. [high]
- **`0xFFF5C212`** `gps_shown_after_delete` (`sub_FFF5C212`) — Adjusts the memory of the MEM page (0xD187/0xD188) after a deletion: 0xFF/0xFF if it was the deleted one, index minus one if it stood behind it. [high]
- **`0xFFF5C24B`** `gps_shown_after_group_delete` (`sub_FFF5C24B`) — Sets the MEM page selection to "none" (0xFF/0xFF) when it belongs to the deleted group. [high]
- **`0xFFF5C271`** `gps_ref_after_store` (`sub_FFF5C271`) — Corrects a stored (group, index) pair after a store. Stack bytes: index and "new" flag. For a memory moved to another group the pair follows it to the end of the new group, or the index drops by one if it stood behind; for a newly inserted memory the index goes up if it stands at or after the place. [high]
- **`0xFFF5C2BF`** `gps_ref_after_move` (`sub_FFF5C2BF`) — Corrects a stored (group, index) pair after a memory was moved inside its group from index `r4` to the index on the stack: follows the moved one, shifts those between by one place. [high]
- **`0xFFF5C2E7`** `position_lat_text` (`sub_FFF5C2E7`) — Second copy of the binary-to-text conversion for a latitude, used for the alarm target, the manual position (0xD17B) and 0xFFF5484A. [high]
- **`0xFFF5C34E`** `position_lon_text` (`sub_FFF5C34E`) — Converts a 4-byte binary longitude to the ten characters `DDDMMmmm0H`. [high]
- **`0xFFF5C3BF`** `gps_alarm_target_load` (`sub_FFF5C3BF`) — Builds the text position of memory (`r1` group, `r2` index) from the packed table and the hemisphere letters in ROM and copies it to 0xFF0B/0xFF14, only when it differs, with task switching locked. [high]
- **`0xFFF5C47A`** `gps_record_find_free` (`sub_FFF5C47A`) — Searches the 13-byte free bitmap for the first set bit and returns the record number, 0xFF when all 100 are used (only 4 bits of the last byte count). [high]
- **`0xFFF5C4C1`** `gps_memory_store` (`sub_FFF5C4C1`) — Stores the 31-byte record `r1`. With index `r3` below 100 and `r4` = 0 it overwrites memory (`r2`, `r3`), and moves it to the end of another group if byte 30 of the record differs from `r2`. Otherwise it takes a free record and inserts the memory into the group in byte 30. Updates the EEPROM (queued), the position table, the alarm source, the MEM page selection and requests a new alarm check. [high]
- **`0xFFF5C62F`** `near_position_clear` (`sub_FFF5C62F`) — Fills the search position 0x11527 (9) and 0x11530 (10) with 0xFF = no GPS position; called by factory reset and at the start of task 1. [high]
- **`0xFFF5C64A`** `near_position_set` (`sub_FFF5C64A`) — Stores a received GPS position (text latitude and longitude) for the near-repeater search, with task switching locked; called by the GPS sentence parser. [high]
- **`0xFFF5C672`** `near_position_get` (`sub_FFF5C672`) — Copies the stored search position to two buffers. [high]
- **`0xFFF5C68F`** `near_position_valid` (`sub_FFF5C68F`) — Returns true when a GPS position has been stored for the search (0x11527 is not 0xFF). [high]
- **`0xFFF5C69E`** `near_results_clear` (`sub_FFF5C69E`) — Fills the three result arrays (0x12A0 numbers, 0x12C8 distances, 0x1318 directions, 20 entries) with 0xFF. [high]
- **`0xFFF5C6CB`** `near_search_init` (`sub_FFF5C6CB`) — Start-up: marks the search as busy (0x132C = 1), clears the request and restart flags and the results. [high]
- **`0xFFF5C6E0`** `repeater_positions_clear` (`sub_FFF5C6E0`) — Fills the packed latitudes and longitudes of all 900 repeater memories with 0xFF and clears the 225 bytes of hemisphere codes. [high]
- **`0xFFF5C70C`** `repeater_position_erase` (`sub_FFF5C70C`) — Marks repeater `r1` as having no position (6 bytes 0xFF) and sets the restart flag 0x11526. [high]
- **`0xFFF5C73E`** `repeater_position_set` (`sub_FFF5C73E`) — Takes the position from a repeater record (latitude at +0x32, longitude at +0x36) into the packed tables, or erases it when `r3` is 0 or the position type in bits 3-2 of record byte 8 is "none"; sets the restart flag 0x11526. [high]
- **`0xFFF5C79E`** `near_search_request` (`sub_FFF5C79E`) — Sets busy (0x132C) and both flags at 0x11525/0x11526, so the next main-loop pass starts a search and a running one is cancelled. [high]
- **`0xFFF5C7B3`** `near_search_wake` (`sub_FFF5C7B3`) — Main-loop step: when a search is requested and task 3 is waiting, clears the request and wakes task 3. [high]
- **`0xFFF5C7D2`** `near_repeater_search` (`sub_FFF5C7D2`) — Body of task 3: finds the 20 nearest repeaters. Takes the manual or GPS position, converts it to minutes of arc in double precision, normalises the longitude, then for each of the 900 repeaters with a position calls the great-circle routine 0xFFF54111 and inserts results up to and including 160 km in order of distance (distance x 100 and direction in 16 points, 0xFF for a negative bearing). Clears the busy flag, or requests a new run if a repeater position changed meanwhile. [high]
- **`0xFFF5CB18`** `date_time_add_minutes` (`sub_FFF5CB18`) — Adds a signed offset in minutes (stack) to a binary date {day, month, year} and time {hour, minute, second}, with correct change of day, month and year; copies the input unchanged when the offset is 0 or the day or the hour is 0xFF (unknown); other fields are not tested. [high]
- **`0xFFF5CBFC`** `date_time_add_minutes_bcd` (`sub_FFF5CBFC`) — The same for BCD fields (0x99 in day or hour = unknown). Used by 14 functions, for the clock, GPS time, logs and call records, to convert UTC to local time and, with a negative offset, local time to UTC (received header 0xFFF44327, GPS memory store 0xFFF55DAF, 0xFFF6CCDE). [high]
- **`0xFFF5CD2A`** `day_of_year` (`sub_FFF5CD2A`) — Returns the day number in the year for a two-digit year, month and day, with the Gregorian leap-year rule. [high]
- **`0xFFF5CD8B`** `day_of_year_to_date` (`sub_FFF5CD8B`) — Converts a day number and year back to `month x 100 + day`. [high]
