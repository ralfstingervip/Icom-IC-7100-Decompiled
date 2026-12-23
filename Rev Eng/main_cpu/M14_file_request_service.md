# File request service (main CPU)

Only one task touches the FAT file system of the SD card: task 6, `file_service_task`. All other code asks it. There is one small request function per operation (create a folder, open, read, write, scan ...). It packs the arguments in a 48-byte block, puts the block in a queue and returns a **tag**. The caller later waits for the answer with this tag.

This file covers 0xFFF5F8AB-0xFFF6171E: the request queue, the result table, the 26 handlers, the folder scan with its name rules, formatting, and the request functions. The FAT driver itself starts at about 0xFFF6F9FF.

## How it works

### Way of a request

```mermaid
flowchart LR
  A[file_req_xxx] --> B[file_request_post: tag = counter OR code]
  B -->|48 bytes| C[ring 0x1568, semaphore 4]
  B -->|code| D[data queue 1]
  D --> E[file_service_task]
  C --> E
  E -->|table 0xFFF876B0| H[handler]
  H --> R[result table 0x174C, semaphore 5]
  R -->|event flag 1 bit 0| W[file_request_wait]
```

1. The tag is the counter 0x17A0 (steps of 0x100) with the operation code in the low byte. Block: +0 code, +4 tag, +8 arguments.
2. Task 6 waits for a code in data queue 1, then takes blocks from the ring until one has this code, and calls the handler. The 48-byte block lies on the stack, so inside the handlers (above the 4-byte return address) the block's arguments (+8 and up) lie at `sp+0x0C` and up.
3. The pair {tag, result} goes to a table of 10 entries. If the table is full the task tries again until a caller has taken one.
4. Setting bit 0 of event flag 1 wakes the waiting tasks; each looks for its own tag.

The ring holds 480 bytes = 10 requests. If it is full the request function returns 2 instead of a tag.

### Operations

| Code | Request | Handler | Action | File system |
|---|---|---|---|---|
| 00 | - | 0xFFF5FC35 | nothing | |
| 01 | 0xFFF61315 | 0xFFF5FC38 | make folder | |
| 02 | 0xFFF6133D | 0xFFF5FC53 | remove empty folder | 0xFFF78E48 |
| 03 | 0xFFF61365 | 0xFFF5FD0A | remove folder with content | |
| 04 | 0xFFF6138D | 0xFFF5FEE6 | rename folder | 0xFFF78F1A |
| 05 | 0xFFF613B5 | 0xFFF5FEEE | set folder attributes | |
| 06 | 0xFFF613DD | 0xFFF5FF2E | open folder | 0xFFF78A9E |
| 07 | 0xFFF61405 | 0xFFF5FF45 | close folder | 0xFFF792EB |
| 08 | 0xFFF6142D | 0xFFF60775 | scan folder | 0xFFF79322 |
| 09 | 0xFFF61476 | 0xFFF60D43 | next entry | 0xFFF79322 |
| 0A | 0xFFF6149E | 0xFFF60D5A | change current folder | 0xFFF78CF9 |
| 0B | 0xFFF614C6 | 0xFFF60D62 | create file | |
| 0C | 0xFFF614EE | 0xFFF60D7D | delete file | 0xFFF78E48 |
| 0D | 0xFFF61516 | 0xFFF60D85 | rename file | 0xFFF78F1A |
| 0E | 0xFFF6153E | 0xFFF60D8D | set file attributes | |
| 0F | 0xFFF61566 | 0xFFF60DCD | open file | |
| 10 | 0xFFF6158E | 0xFFF60DE4 | close file | |
| 11 | 0xFFF615B6 | 0xFFF60DEC | read | 0xFFF78142 |
| 12 | 0xFFF615DE | 0xFFF60E50 | write | 0xFFF781EA |
| 13 | 0xFFF61606 | 0xFFF60E63 | seek | 0xFFF782BC |
| 14 | 0xFFF6162E | 0xFFF60E76 | format | 0xFFF76841, 0xFFF76584 |
| 15 | 0xFFF61656 | 0xFFF6104A | mount | 0xFFF78395 |
| 16 | 0xFFF6167E | 0xFFF61071 | unmount | 0xFFF78653 |
| 17 | 0xFFF616A6 | 0xFFF6109D | file-system information | 0xFFF79655 |
| 18 | 0xFFF616CE | 0xFFF610AE | which FAT types fit | 0xFFF7644F |
| 19 | 0xFFF616F6 | 0xFFF60DFF | read a line | 0xFFF78142 |
| 1A | 0xFFF6171E | 0xFFF61296 | set file length | 0xFFF7928F |

Codes 03, 04, 0D and 15 have a request function that nobody calls.

### Folder scan

`folder_scan` reads every entry of an opened folder and does three things at once:

1. **Counts and lists.** By file type it adds number and bytes and fills the list in external RAM (addresses in `M14_sd_card_jobs.md`). An entry with a long name comes as a record of kind 3 followed by the record with the short name; the long name is then used. When the name at 0x11627 is met, its place goes to the cursor.
2. **Looks for free directory places.** A jump between the end of one entry and the start of the next means deleted entries. Up to three such gaps {start, length} are put in the ring of the folder, so a new file can be written there without a new search.
3. **Finds the next short-name number** `~N`.

The scan ends when 0x116A8 is set (cancel) or 0xDAE6 (switch-off).

| Type | Extension | Sort key |
|---|---|---|
| 1, folders | `20YYMMDD` or `20YYMMDDx` | `0xYYMMDDLL`, LL = letter number; other names FFFFFFFF |
| 1, files | WAV | `0x00HHMMSS` from `YYYYMMDD_HHMMSS`, only if the date is the date of the folder |
| 2 | ICF | name, made comparable by `name_normalize` |
| 3, 5, 6, 7, 8 | LOG, CSV, CSV, TXT, HTM | time from `YYYYMMDD_HHMMSS`; the table keeps the newest file older than the clock and the 8 earliest files with the same or a later time |

### Format

1. If the card has a valid file system it is unmounted by force. If there is none, the partition table is read. When any of its four entries has a type other than 01, 04, 06, 0B, 0C, 0E, 1B, 1C, 1E (an empty entry, type 00, counts as other), a new table is written (0xFFF7A315).
2. Partition below 0x400000 sectors (2 GB): FAT16. Otherwise FAT32 with sizes from two ROM tables:

| Up to sectors (`0xFFF877AC`) | Sectors per cluster (`+0x0C`) | Alignment / SD Boundary Unit in sectors (`+0x18`, `format_align` `0xFFF75D3E`) |
|---|---|---|
| 0x4000 (8 MB) | 0x10 (16) | 0x10 (16) |
| 0x20000 (64 MB) | 0x20 (32) | 0x20 (32) |
| 0x80000 (256 MB) | 0x20 (32) | 0x40 (64) |
| 0x200000 (1 GB) | 0x20 (32) | 0x80 (128) |
| larger | 0x40 (64) | 0x80 (128) |

The small-card table at `0xFFF877D4` has the same format (thresholds `0x1000`, `0x8000`, `0x10000`, `0x40000` sectors; cluster sizes `2, 2, 4, 8`; boundary units `16, 32, 32, 32` sectors). `format_align` (`0xFFF75D3E` in `M17_fat_format.md`) pads `reserved_sectors` (`param+0x14`) so the start of cluster 2 lands on a multiple of the boundary unit.

3. After the format the volume is tested; the card state 0x17A4 becomes 1, or 0 / -1 on failure.

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| 0x155C, 0x1560, 0x1564, 0x1568 | request ring: fill, read place, write place, 480 bytes | 0xFFF5F8CD |
| 0x1748, 0x174C | number of results, 10 pairs {tag, result} | 0xFFF5F974 |
| 0x179C | mode when the result table is full: 0x20001 refuse, 0x20002 drop the oldest | 0xFFF5F974 |
| 0x17A0 | tag counter | 0xFFF6129E |
| 0x17A4 | card state: 0 not mounted, 1 mounted, -1 error | 0xFFF6104A, 0xFFF60E76 |
| 0x2BDC | format progress from the file system | 0xFFF5FAB7 |
| 0x116A8, 0xDAE6 | cancel the scan, switch-off in progress | 0xFFF60775 |
| 0x116A7 | letter of today's last voice folder | 0xFFF60729 |
| 0x07003CF0, 3D38, 3D80, 3DC8, 3E10 | newest and later log files for LOG, RX CSV, QSO CSV, HTM, TXT (72 bytes each) | 0xFFF604CE |
| ROM 0xFFF876B0 | 27 handler pointers | 0xFFF5FBF2 |
| ROM 0xFFF877AC, 0xFFF877D4 | FAT32 cluster and alignment tables | 0xFFF60E76 |

Free-place ring of a folder (0x3C bytes): 4 x {start, length} at +0, write index +20, read index +21, next place +24, end +28, state +2C, handle +30, folder location +34, smallest gap +38.

Directory entry (0x34 bytes): name pointer +8, name length +C, kind +E (1 file, 2 folder, 3 long name), size +14, times +18 and +1C, attributes +24 (bit 0 read-only), position +2C, next position +30.

## Interfaces

- Callers: the job workers in `M14_sd_card_jobs.md`, the voice recorder 0xFFF62DB2-0xFFF64A05 and the log writers 0xFFF6DDEA-0xFFF6E406.
- Init: `file_service_init` from `session_init` 0xFFF1B9B1. Task: `task6_file_service` 0xFFF43084.
- Operating system: semaphores 4 (ring) and 5 (results), event flag 1, data queue 1.
- **Missed entry points:** 0xFFF78F1A (rename), 0xFFF78CF9 (change folder) and 0xFFF7928F (set length) are real functions that the disassembler attached to the small handlers.
- No link to the other processors in this range.

## Open questions

- The FAT type test (0xFFF610AE) copies the name `usb0*` and then replaces it by the device name; the text is probably left over from another product.
- **Confirmed firmware bug in `fop_scan_folder` (`0xFFF60775`) and `scan_prepare` (`0xFFF5FFF0`):** Direct RX610 assembly verification (`0xFFF60ABC..0xFFF60BE6`) proves the RX and QSO CSV date-table pointers are genuinely swapped in `fop_scan_folder`. `scan_prepare` (`0xFFF5FFF0`, called at `0xFFF60871`) correctly clears `0x07003D80`/`0x07003D88` for type 5 (QSO) and `0x07003D38`/`0x07003D40` for type 6 (RX) — though with a second bug: it only fills 4 bytes of the 0x40-byte future-date table (`0x07003D40`/`0x07003D88`) with `0xFF` instead of all 0x40 bytes — whereas the scan loop passes `var_1C`/`var_20` (`0x07003D40`/`0x07003D38`, RX table) to `scan_log_long` for type 5 (QSO) at `0xFFF60BA2`/`0xFFF60BAE`, and passes `var_14`/`var_18` (`0x07003D88`/`0x07003D80`, QSO table) for type 6 (RX) at `0xFFF60BDA`/`0xFFF60BE6`. **Runtime impact:** at SD mount (`0xFFF6357E`), `RxLog` (type 6) is scanned first so its dates are written to the QSO table `0x07003D80`, then `rxlog_dates_take` (`0xFFF6D8F9`) copies the untouched/cleared RX table `0x07003D38` into the RX writer cache `0x2598`; next `QsoLog` (type 5) is scanned so `scan_prepare` overwrites `0x07003D80`, QSO dates are written to `0x07003D38` (never copied on first mount), and `qsolog_dates_take` (`0xFFF6EC68`) copies the empty QSO table `0x07003D80` into the QSO writer cache `0x26D0`. Thus mount-time CSV log date scans are discarded on fresh boot (the writers see `0xFFFFFFFF` and rely on `log_dir_scan` `0xFFF6DE7B`, which uses the right tables and clears all 0x40 bytes, once triggered); on a subsequent remount without power-off, stale QSO dates left in `0x07003D38` (beyond the 4 bytes cleared by `scan_prepare`) can even bleed into the RX log cache `0x2598`.

*(Resolved: the second column of the format tables `0xFFF877AC` and `0xFFF877D4` is the SD-card data-area alignment / Boundary Unit in sectors, stored at `param+0x18` and consumed by `format_align` `0xFFF75D3E`.)*

## Functions

- **`0xFFF5F8AB`** `request_ring_init` (`sub_FFF5F8AB`) — Empties the request ring: fill, read and write place 0 and 480 bytes cleared. [high]
- **`0xFFF5F8CD`** `request_ring_put` (`sub_FFF5F8CD`) — Puts one byte in the request ring; returns 0 when it is full. [high]
- **`0xFFF5F90E`** `request_ring_get` (`sub_FFF5F90E`) — Takes one byte from the request ring; returns 0 when it is empty. [high]
- **`0xFFF5F951`** `result_table_init` (`sub_FFF5F951`) — Clears the number of results and the ten {tag, result} pairs. [high]
- **`0xFFF5F974`** `result_table_add` (`sub_FFF5F974`) — Adds {tag, result}. With ten entries it returns 0, or drops the oldest one in mode 0x20002. [high]
- **`0xFFF5F9E5`** `result_table_take` (`sub_FFF5F9E5`) — Searches the result of a tag, copies it, removes the pair and closes the gap; returns 1 if found. [high]
- **`0xFFF5FA59`** `file_service_init` (`sub_FFF5FA59`) — Power-on: empties ring and result table, initializes tag counter 0x17A0 to 0x100, sets the full-table mode to "refuse" and the card state to "not mounted"; returns 0. [high]
- **`0xFFF5FA80`** `result_table_mode` (`sub_FFF5FA80`) — Sets or reads the full-table mode (`r1` must be 0x20000; `r2` = 0x20001 or 0x20002 writes 0x179C and returns 0, `r2` = 0x20000 returns 0x179C, any other values return -1). No caller found. [high]
- **`0xFFF5FAB7`** `file_op_progress` (`sub_FFF5FAB7`) — Returns the progress 0x2BDC when the given code is 0x14 (format), otherwise 0. [high]
- **`0xFFF5FAC8`** `file_request_wait` (`sub_FFF5FAC8`) — Waits until the result of tag `r1` is in the table and returns it (`r2` non-zero sleeps on event flag 1 between lookups until found; `r2` = 0 returns 1 after a failed semaphore try if still absent). After a format (code 0x14) it also resets the progress 0x2BDC. [high]
- **`0xFFF5FB2F`** `file_service_task` (`sub_FFF5FB2F`) — Endless loop of task 6: receives an operation code from data queue 1, takes the 48-byte block with this code from the ring, calls the handler from the table at 0xFFF876B0, stores {tag, result} and sets event flag 1. Codes outside 1-0x1A are ignored. [high]
- **`0xFFF5FC35`** `fop_none` (`sub_FFF5FC35`) — Handler table entry 0: returns 0. The task never accepts code 0, so it is only a filler. [high]
- **`0xFFF5FC38`** `fop_make_folder` (`sub_FFF5FC38`) — Handler 01: makes a folder with path, attributes and directory argument block from the request; access mode 0x100 for a read-only folder, else 0x180. [high]
- **`0xFFF5FC53`** `fop_remove_folder` (`sub_FFF5FC53`) — Handler 02: refuses `.` and `..` (B97C) and removes the folder. If the file system says B9F5 it opens the folder and changes the code to B97D "not empty" when a real entry is inside. [high]
- **`0xFFF5FD0A`** `fop_remove_tree` (`sub_FFF5FD0A`) — Handler 03: refuses `.` and `..` (returns B97C), otherwise deletes a folder with everything inside through 0xFFF5FD3D and returns its status. Its request function has no caller. [high]
- **`0xFFF5FD3D`** `remove_tree_body` (`sub_FFF5FD3D`) — Recursive delete of path `r1` (with directory argument block `r2`): walks through the folder, deletes files, calls itself for sub-folders and removes the folder at the end, returning 0 on success or the file-system error code. A read-only entry gets its attribute cleared and is tried again; if that fails too, the attribute is put back. [high]
- **`0xFFF5FEE6`** `fop_rename_folder` (`sub_FFF5FEE6`) — Handler 04: loads two arguments and jumps to the rename function 0xFFF78F1A. The listed size includes that function, which the disassembler attached here. [high]
- **`0xFFF5FEEE`** `fop_set_folder_attr` (`sub_FFF5FEEE`) — Handler 05: sets the attributes of a folder; time stamps that are not given are first read from the present entry so that they stay unchanged. The access mode becomes 0x100 with the read-only bit, 0x180 without. [high]
- **`0xFFF5FF2E`** `fop_open_folder` (`sub_FFF5FF2E`) — Handler 06: opens a folder and stores the handle; returns the error if the handle is negative. [high]
- **`0xFFF5FF45`** `fop_close_folder` (`sub_FFF5FF45`) — Handler 07: closes a folder handle (0xFFF792EB). [high]
- **`0xFFF5FF4D`** `name_normalize` (`sub_FFF5FF4D`) — Makes a Shift-JIS name comparable: ASCII letters to capitals, full-width digits and letters (lead byte 0x82) to ASCII capitals, other two-byte characters unchanged. Needed to sort setting files. [high]
- **`0xFFF5FFF0`** `scan_prepare` (`sub_FFF5FFF0`) — Prepares a scan: for log files the present time as a number and an empty table, for voice folders today's date as BCD key `0x20YYMMDD`. [high]
- **`0xFFF600ED`** `scan_wav_short` (`sub_FFF600ED`) — Scan step for a WAV file without long name: adds count and bytes, stores its position with an unknown time key, checks it against the wanted name and follows the short-name number. [high]
- **`0xFFF601AA`** `scan_icf_short` (`sub_FFF601AA`) — Scan step for a setting file with a short name: position and name (without `.ICF`) into the list of at most 100 entries, count and bytes. [high]
- **`0xFFF60206`** `scan_log_short` (`sub_FFF60206`) — Scan step for a LOG, CSV, HTM or TXT file with a short name: only counts it (at most 1200), adds the bytes and follows the short-name number, as a short name carries no time. [high]
- **`0xFFF60259`** `scan_folder_short` (`sub_FFF60259`) — Scan step for a sub-folder with a short name: skips `.` and `..`, stores the position, builds the date key from eight digits `20YYMMDD` and tests for the wanted name. [high]
- **`0xFFF6032E`** `scan_wav_long` (`sub_FFF6032E`) — Scan step for a recording with a long name `YYYYMMDD_HHMMSS.WAV`: takes the time key from the name if its date is the date of the folder that is scanned, otherwise FFFFFFFF; sets the cursor when it is the wanted file. [high]
- **`0xFFF60456`** `scan_icf_long` (`sub_FFF60456`) — Scan step for a setting file with a long name: stores position and the first 15 characters after `name_normalize`. [high]
- **`0xFFF604CE`** `scan_log_long` (`sub_FFF604CE`) — Scan step for a log file `YYYYMMDD_HHMMSS`: converts the name to a time. Files older than the clock compete for the "newest" entry, those with the same or a later time are inserted in a sorted list of 8. The log writers use this to find the file to continue. [high]
- **`0xFFF60606`** `scan_folder_long` (`sub_FFF60606`) — Scan step for a voice folder with a letter (`20YYMMDDA`): builds the date key with the letter number, sets the cursor and remembers the highest letter of today. [high]
- **`0xFFF60729`** `scan_finish` (`sub_FFF60729`) — Ends a scan: closes the ring of free places (next place at least 0x40, so that `.` and `..` are never overwritten) and stores today's folder letter at 0x116A7. [high]
- **`0xFFF60775`** `fop_scan_folder` (`sub_FFF60775`) — Handler 08, the folder scan described above. Loops over all entries, joins long and short names, calls the scan step for the file type and records gaps in the directory. Stops early on cancel or switch-off. Returns 0 at the end of the folder and after such a stop, otherwise the file-system error. [high]
- **`0xFFF60D43`** `fop_read_folder` (`sub_FFF60D43`) — Handler 09: reads the next directory entry; returns 0 for success and B97E at the end. [high]
- **`0xFFF60D5A`** `fop_change_folder` (`sub_FFF60D5A`) — Handler 0A: jumps to the "change current folder" function 0xFFF78CF9, which the disassembler counts as part of this handler. [high]
- **`0xFFF60D62`** `fop_create_file` (`sub_FFF60D62`) — Handler 0B: creates a file with the given attributes through `fs_create` (0xFFF78C7E), which closes it again; no handle is stored. [high]
- **`0xFFF60D7D`** `fop_delete_file` (`sub_FFF60D7D`) — Handler 0C: jumps to the delete function 0xFFF78E48. [high]
- **`0xFFF60D85`** `fop_rename_file` (`sub_FFF60D85`) — Handler 0D: same jump to 0xFFF78F1A as for folders. Its request function has no caller, so the radio never renames files. [high]
- **`0xFFF60D8D`** `fop_set_file_attr` (`sub_FFF60D8D`) — Handler 0E: sets the attributes of a file and keeps time stamps that are not given, by the same method as the folder handler 05. [high]
- **`0xFFF60DCD`** `fop_open_file` (`sub_FFF60DCD`) — Handler 0F: opens a file with the wanted mode and stores the handle; a negative handle is returned as error. [high]
- **`0xFFF60DE4`** `fop_close_file` (`sub_FFF60DE4`) — Handler 10: closes a file handle, with a flag from the caller. [high]
- **`0xFFF60DEC`** `fop_read` (`sub_FFF60DEC`) — Handler 11: reads a block; positive results go to the byte counter and 0 is returned. [high]
- **`0xFFF60DFF`** `fop_read_line` (`sub_FFF60DFF`) — Handler 19: reads a block, ends the text at the first line feed with a zero, and moves the file pointer back to the character after it. An empty text means end of file. [high]
- **`0xFFF60E50`** `fop_write` (`sub_FFF60E50`) — Handler 12: writes a block, stores the written byte count through a pointer, and returns 0 on non-negative result or the negative error code. [high]
- **`0xFFF60E63`** `fop_seek` (`sub_FFF60E63`) — Handler 13: moves the file pointer (offset, origin), stores the new position through a pointer, and returns 0 on non-negative result or the negative error code. [high]
- **`0xFFF60E76`** `fop_format` (`sub_FFF60E76`) — Handler 14: formats the card as described above. Unmounts a valid volume first, repairs an unusable partition table, chooses FAT16 or FAT32 by size, writes the 11-character volume label, tests the result and sets the card state. [high]
- **`0xFFF6104A`** `fop_mount` (`sub_FFF6104A`) — Handler 15: mounts the device as `fat` with flags OR 0x24 and sets the card state to 1. The request is never sent; the card is mounted elsewhere. [high]
- **`0xFFF61071`** `fop_unmount` (`sub_FFF61071`) — Handler 16: unmounts a mounted card and sets the state to 0; does nothing if there is no card, and only clears the state after a card error. [high]
- **`0xFFF6109D`** `fop_volume_info` (`sub_FFF6109D`) — Handler 17: reads file-system information (device name, cluster size, total and free clusters) for up to `arg1` mounted volumes into buffer `arg2`, stores the returned count/status at `*arg3`, and returns 0 on non-negative result or the negative error code. [high]
- **`0xFFF610AE`** `fop_fat_types` (`sub_FFF610AE`) — Handler 18: reads the partition data and tests for the FAT types 1 (FAT12), 2 (FAT16) and 3 (FAT32) whether they are possible with this partition and sector size via `format_calc_geometry` (`0xFFF7644F`); writes three results of 1 or 0 (-1 if not tested). [high]
- **`0xFFF61296`** `fop_set_length` (`sub_FFF61296`) — Handler 1A: jumps to the function at 0xFFF7928F that sets the length of an open file. [high]
- **`0xFFF6129E`** `file_request_post` (`sub_FFF6129E`) — Common end of all request functions: makes the tag, puts the 48 bytes in the ring under semaphore 4 and sends the operation code to data queue 1. Returns the tag, or 2 if the ring is full. [high]
- **`0xFFF61315`** `file_req_make_folder` (`sub_FFF61315`) — Request 01 with path, attributes and directory argument block (location hints); returns the request tag (or 2 if full). Used by 0xFFF5E2BC only. [high]
- **`0xFFF6133D`** `file_req_remove_folder` (`sub_FFF6133D`) — Request 02 with path and directory argument block, remove an empty folder; returns the request tag (or 2 if full). Sent by the job "delete folder". [high]
- **`0xFFF61365`** `file_req_remove_tree` (`sub_FFF61365`) — Request 03 with path and directory argument block, remove a folder with content; returns the request tag via `file_request_post` (Ghidra marks `void` due to 0 callers). Nobody calls it: the menu deletes the files one after the other. [high]
- **`0xFFF6138D`** `file_req_rename_folder` (`sub_FFF6138D`) — Request 04 with old and new path of a folder; returns the request tag via `file_request_post` (Ghidra marks `void` due to 0 callers); unused. [high]
- **`0xFFF613B5`** `file_req_set_folder_attr` (`sub_FFF613B5`) — Request 05 with path and attribute block; returns the request tag (or 2 if full). Used to clear the read-only attribute of a folder before it is deleted. [high]
- **`0xFFF613DD`** `file_req_open_folder` (`sub_FFF613DD`) — Request 06 with path, handle pointer and location hints; returns the request tag (or 2 if full). The most used one, 16 callers. [high]
- **`0xFFF61405`** `file_req_close_folder` (`sub_FFF61405`) — Request 07 for a folder handle; returns the request tag (or 2 if full). [high]
- **`0xFFF6142D`** `file_req_scan_folder` (`sub_FFF6142D`) — Request 08; returns the request tag (or 2 if full). The largest block: folder handle, pointers for folder count, file count and bytes, type and mode, short-name counter, free-place ring, date key and the base of the external RAM lists. [high]
- **`0xFFF61476`** `file_req_read_folder` (`sub_FFF61476`) — Request 09: next entry of an open folder into a 52-byte structure; returns the request tag (or 2 if full). [high]
- **`0xFFF6149E`** `file_req_change_folder` (`sub_FFF6149E`) — Request 0A with path and directory argument block, set the current folder; returns the request tag (or 2 if full). Paging uses it, and `C:\IC-7100` is set again afterwards. [high]
- **`0xFFF614C6`** `file_req_create_file` (`sub_FFF614C6`) — Request 0B with path, attributes and directory argument block (location hints); returns the request tag (or 2 if full). Gives no handle, the file is opened afterwards with request 0F. For settings, recordings and logs. [high]
- **`0xFFF614EE`** `file_req_delete_file` (`sub_FFF614EE`) — Request 0C with path and directory argument block; returns the request tag (or 2 if full). Sent by the delete job only. [high]
- **`0xFFF61516`** `file_req_rename_file` (`sub_FFF61516`) — Request 0D with old and new file name; returns the request tag via `file_request_post` (Ghidra marks `void` due to 0 callers); without caller. [high]
- **`0xFFF6153E`** `file_req_set_file_attr` (`sub_FFF6153E`) — Request 0E with path and attribute block; returns the request tag (or 2 if full). `clear_read_only` is the only user. [high]
- **`0xFFF61566`** `file_req_open_file` (`sub_FFF61566`) — Request 0F with path, mode, handle pointer and location hints; returns the request tag (or 2 if full). [high]
- **`0xFFF6158E`** `file_req_close_file` (`sub_FFF6158E`) — Request 10 for a file handle and a flag; returns the request tag (or 2 if full). [high]
- **`0xFFF615B6`** `file_req_read` (`sub_FFF615B6`) — Request 11 for a block read (handle, buffer, length, bytes-read pointer); returns the request tag (or 2 if full). In practice for playing and checking WAV files. [high]
- **`0xFFF615DE`** `file_req_write` (`sub_FFF615DE`) — Request 12 for a block write (handle, buffer, length, bytes-written pointer); returns the request tag (or 2 if full): setting lines, audio data and log lines. [high]
- **`0xFFF61606`** `file_req_seek` (`sub_FFF61606`) — Request 13 with handle, offset, origin and position pointer; returns the request tag (or 2 if full). The recorder uses it to go back and complete the WAV header. [high]
- **`0xFFF6162E`** `file_req_format` (`sub_FFF6162E`) — Request 14 with device name `sd0`, the value 3 and the volume label; returns the request tag (or 2 if full). [high]
- **`0xFFF61656`** `file_req_mount` (`sub_FFF61656`) — Request 15 with device, mount point and flags; returns the request tag via `file_request_post` (Ghidra marks `void` due to 0 callers); no caller and no pointer to it. [high]
- **`0xFFF6167E`** `file_req_unmount` (`sub_FFF6167E`) — Request 16 with device name and force flag, from the unmount job; returns the request tag (or 2 if full). [high]
- **`0xFFF616A6`** `file_req_volume_info` (`sub_FFF616A6`) — Request 17 with max-volume count, info buffer and returned-count pointer; returns the request tag (or 2 if full): free-space figures for the SD menu, the recorder and the log writer. [high]
- **`0xFFF616CE`** `file_req_fat_types` (`sub_FFF616CE`) — Request 18 with device name and three result pointers, sent before a format; returns the request tag (or 2 if full). [high]
- **`0xFFF616F6`** `file_req_read_line` (`sub_FFF616F6`) — Request 19 (handle, buffer, length, bytes-read pointer), read one text line of a setting file; returns the request tag (or 2 if full). [high]
- **`0xFFF6171E`** `file_req_set_length` (`sub_FFF6171E`) — Request 1A (handle, new length), set the length of an open file; returns the request tag (or 2 if full). Used by the recorder and the log writer when a file is finished. [high]
