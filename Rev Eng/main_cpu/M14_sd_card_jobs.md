# SD card jobs (main CPU)

The menus, the cloning code and the log and voice functions never wait for the SD card. They leave a **job** (a code at 0x11621 and its arguments) and wake task 7, which does the work: create a folder, list a page of files, delete, format, open, read, write. The main loop then polls the result. Task 7 itself does not touch the file system either; it sends file requests to task 6 (see `M14_file_request_service.md`) and waits for each answer.

The code also keeps sorted lists of folders and files in external RAM at 0x07000000, so that paging through a list needs no new directory scan, and it holds the rules for the folder tree `C:\IC-7100\...`.

This file covers 0xFFF5CDFA-0xFFF5F78C.

## How it works

### Job protocol

```mermaid
sequenceDiagram
  participant M as main loop (menu, clone)
  participant J as task 7 (jobs)
  participant F as task 6 (files)
  M->>J: arguments, 0x11621 = code, semaphore 6
  J->>F: file request(s), wait for the tag
  F-->>J: result
  J-->>M: 0x11621 = 0 (good) or FF, error in 0x11622
  M->>M: sd_job_poll
```

- One job at a time. Users that need several jobs in a row take the client lock 0x1168B first.
- `sd_job_poll` returns 0 when done, the job code while running, -1 with the error code when failed (and then clears the state).
- Worker results 0 and 1 count as success.

### Job codes

| Code | Posted by | Worker | Action |
|---|---|---|---|
| 01 | 0xFFF5DC0C | 0xFFF5E91A | create the folder set number n |
| 02 | 0xFFF5DC2F | 0xFFF5E8ED | read a page of 4 folders |
| 03 | 0xFFF5DC62 | 0xFFF5E93F | make one folder |
| 04 | 0xFFF5DC84 | 0xFFF5E95A | delete a folder |
| 06 | 0xFFF5DE6D, 0xFFF5DEEE | 0xFFF5E825 | read a page of 4 files |
| 07 | 0xFFF5E117 | 0xFFF5F562 | create a file |
| 0F | 0xFFF5DF48 | 0xFFF5EED2 | delete a file |
| 11 | 0xFFF5E064 | 0xFFF5F2D9 | format the card |
| 12 | 0xFFF5E085 | 0xFFF5E772 | free and total space |
| 16 | 0xFFF5E079 | 0xFFF5F3B9 | unmount |
| 1B | 0xFFF5DD10 | 0xFFF5EE5C | scan a folder: count and list |
| 1C | 0xFFF5DF3C | 0xFFF5D5D6 | close the kept-open directory |
| 1D | 0xFFF5E091 | 0xFFF5F3E3 | propose the next setting file name |
| 1E | 0xFFF5E0A5 | 0xFFF5D118 | test: can the file be opened with mode 1 |
| 1F | 0xFFF5E0D7 | 0xFFF5F525 | clear the read-only attribute |
| 22 | 0xFFF5DEBD | 0xFFF5E7DB | read the information of a WAV file |
| 23-28 | 0xFFF5E13A, E175, E1A1, E1CD, E1E1, E20D | 0xFFF5F58E, F5C8, F5F1, F61A, F62D, F656 | open, write, read, close, read line, seek |
| 29 | 0xFFF5E231 | 0xFFF5D840 | step of the free-place search (Gps) |
| 2A | 0xFFF5E245 | 0xFFF5D853 | step of the Gps log scan |
| 2B, 2C, 2D | 0xFFF5DF79, DFEC, E021 | 0xFFF5DFAA, E008, E035 | open a directory, read an entry, close |
| 2E | 0xFFF5E261 | 0xFFF5DB4D | set the length of an open file |
| 2F | 0xFFF5E0F0 | 0xFFF5F54E | get the size of a file |
| 30 | 0xFFF5E0BE | 0xFFF5D14A | test: can the file be opened for reading |

Jobs 03, 25, 29, 2A, 2E, 2F and 30 have a poster without any caller; they are not used in this firmware.

### Folder tree

`sd_folder_tree_create` takes a bit mask. The set number of job 01 selects the mask in ROM 0xFFF9CE07: `00 FF 01 02 04 08 10 20 40 80`.

| Bit | Folder | Location kept at |
|---|---|---|
| (always) | `C:\IC-7100` | 0x1430 |
| 01 | `Setting` | - (0x1434 is read by `dir_attr_init` but never filled) |
| 02 | `Voice` | 0x1438 |
| 04 | `Reply` | - |
| 08 | `Decode` and `Decode\Rtty` | 0x1448, 0x144C |
| 10 | `VoiceTx` | - |
| 40 | `QsoLog` | 0x1444 |
| 80 | `RxLog` | 0x1440 |

Bit 20 creates nothing. A folder is made only when opening it fails.

**Voice folders:** `C:\IC-7100\Voice\YYYYMMDD`. When the folder of today holds 1200 files a letter is added: `YYYYMMDDA` to `...Z`. After Z the result is -11; with 500 folders it is -12.

### List cache in external RAM

| Address | Content | Limit |
|---|---|---|
| 0x07000000 | folders: {directory position u32, date key u32 `YYMMDD` + letter number} | 500 |
| 0x07000FA0 | WAV files of one folder: {position, time key `00HHMMSS`} | 1200 |
| 0x07003520 | ICF files: {position, name 16} | 100 |

The folder list stays valid until 0x11608 is set, the file list while the same folder is asked for (0x11609 = 0x11672), the ICF list until 0x11689 is set. `sd_list_cache_use` answers from the cache; otherwise the folder is scanned, sorted and stored. A page of the menu then only seeks to the four stored positions and reads those entries.

### Error codes

`fs_error_map` translates the 16-bit codes of the file system:

| File system | Job result | Situation |
|---|---|---|
| 0 | 0 | good |
| B9F3 | -5 mounted, -1 not mounted, -2 after a card error | no access |
| B9F6 | -6 | |
| B9EF | -7 | |
| B9F9 | -8 | |
| B9F7 | -11 file, -12 directory | no room |
| B9E9 | -15 | |
| B9F5, 1, 2 | -4 | not found |
| B9FD | -2 | |
| B9FA | -1 | no card |
| B97D | -20 | folder is not empty |
| B97E | -21 | end of directory |
| other | -19 | |

-18 is made by the format job itself. In the C text `vec_...` symbols in these functions are just these small negative numbers.

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| 0x11621, 0x11622 | job code (0 idle, FF failed), error | 0xFFF5E27D |
| 0x11623 | folder set of job 01 | 0xFFF5DC0C |
| 0x11624, 0x1450 | low tag byte of the running format request (0 none), last progress 0-255 | 0xFFF5D613 |
| 0x11625 | file type: 1 WAV, 2 ICF, 3 LOG, 4 folder, 5 QSO CSV, 6 RX CSV, 7 RTTY TXT, 8 RTTY HTM | 0xFFF5DD10, 0xFFF5EC97 |
| 0x11626 | scan mode: 0 count, 1 folders, 2 files | 0xFFF5EB51 |
| 0x11627, 0x1498 | name to find during a scan, pointer to its cursor | 0xFFF5DCAB |
| 0x1163B | path of the job | posters |
| 0x11606, 0x11607 | requests under way, activity mark for the SD icon | 0xFFF5E2A1 |
| 0x11608, 0x11689 | folder list stale, ICF list stale | 0xFFF5EB51 |
| 0x1161D-0x11620 | "card contents changed" for Voice (inferred), QsoLog, RxLog, Rtty | 0xFFF5E95A |
| 0x1168B | client lock | 0xFFF5CFC9 |
| 0x116A4, 0x116A7, 0x143C | today's voice folder exists, its letter (1 = A), its location | 0xFFF5E2CC |
| 0x1420, 0x1424 | free and total 512-byte sectors | 0xFFF5E772 |
| 0x1360, 0x1153A | 4 file rows of 48 bytes, 4 folder rows of 30 bytes | 0xFFF5D22B, 0xFFF5D47F |
| 0x1808, 0x180C | number of voice folders, files in today's folder | ROM 0xFFF8771C |
| 0x693A, 0x693C | cursor in the folder list, in the file list | 0xFFF5EB40 |
| 0x14A0 | handle of the directory kept open between pages, -1 = none | 0xFFF5D5D6 |
| 0x14A4-0x14B8 | job arguments | posters |
| ROM 0xFFF8771C | pointers and limits of the voice store (72 bytes, second copy at 0xFFF87764) | 0xFFF5E2CC |

## Interfaces

- Callers: `clone_poll` 0xFFF0C94B (settings save and load), the SD menus 0xFFF68CE0-0xFFF6BC85, the voice recorder 0xFFF62DB2-0xFFF64A05, `storage_shutdown` 0xFFF1CC36, `power_down_and_reset` 0xFFF29139.
- Semaphores: 6 wakes task 7, 7 protects the folder-set job, 11 protects the creation of the folder tree.
- Below: request functions 0xFFF61315-0xFFF6171E and `file_request_wait` 0xFFF5FAC8.
- This code has no link to the other processors.

## Open questions

- Folder-set bit 20 and the Gps jobs 29 and 2A have no user. They look like remains of a GPS logger that the IC-7100 does not have.
- The file-system error codes are only named from the way they are used here.

## Functions

- **`0xFFF5CDFA`** `dir_attr_init` (`sub_FFF5CDFA`) — Clears a 56-byte directory argument block and fills in the nine known folder locations (0x1430-0x144C, 0x1810) so the file system can start its path search there. [high]
- **`0xFFF5CE59`** `icf_list_mark_stale` (`sub_FFF5CE59`) — Sets 0x11689, so the next listing of setting files scans the card again. [high]
- **`0xFFF5CE63`** `fs_error_map` (`sub_FFF5CE63`) — Translates a file-system error code and returns the small negative job error (0 on success; table above); "no access" depends on the card state 0x17A4, "no room" on the kind of operation (`F` file, `D` directory). [high]
- **`0xFFF5CF0D`** `file_result_raw` (`sub_FFF5CF0D`) — Waits for the answer to request tag `r1` and returns it without translation; used by loops that need to see "end of directory" themselves. [high]
- **`0xFFF5CF5E`** `file_result_mapped` (`sub_FFF5CF5E`) — Waits for the answer to a request, translates it with `fs_error_map` and returns the job error (0 on success); positive results count as 0 during a format job. Used by nearly every worker. [high]
- **`0xFFF5CFC9`** `sd_client_try_lock` (`sub_FFF5CFC9`) — Takes the client lock 0x1168B with an atomic exchange; returns whether it was free. [high]
- **`0xFFF5CFDB`** `sd_client_unlock` (`sub_FFF5CFDB`) — Releases the client lock 0x1168B. [high]
- **`0xFFF5CFE5`** `sd_client_locked` (`sub_FFF5CFE5`) — Returns the state of the client lock. [high]
- **`0xFFF5CFEE`** `folder_row_from_entry` (`sub_FFF5CFEE`) — Fills a 30-byte folder row (name, length, attributes, date) from a directory entry. [high]
- **`0xFFF5D03E`** `file_row_from_entry` (`sub_FFF5D03E`) — Fills a 48-byte file row from a directory entry: name, length, attributes, size and both time stamps split into fields. [high]
- **`0xFFF5D0D0`** `file_row_set_long_name` (`sub_FFF5D0D0`) — Replaces the short name and length in a file row by the long name. [high]
- **`0xFFF5D0E4`** `folder_row_set_long_name` (`sub_FFF5D0E4`) — The same for a folder row, where the length byte lies at the same place but the row is smaller. [high]
- **`0xFFF5D0F8`** `folder_exists` (`sub_FFF5D0F8`) — Tests folder `r1` (with directory argument block `r2`) by opening and closing it; returns 0 if it exists, otherwise the mapped error. [high]
- **`0xFFF5D118`** `job_test_open_mode1` (`sub_FFF5D118`) — Job 1E: opens the file at `r1` (0x1163B) with mode 1 and closes it at once, returning the mapped error (0 on success), to learn whether it can be opened that way before a load. [high]
- **`0xFFF5D14A`** `job_test_open_read` (`sub_FFF5D14A`) — Job 30: the same test on `r1` with mode 0, returning the mapped error. Its poster has no caller. [high]
- **`0xFFF5D17C`** `name_extension_pos` (`sub_FFF5D17C`) — Returns the position of the dot when a name longer than 4 characters ends in the given three-letter extension (compared in capitals), otherwise 0. [high]
- **`0xFFF5D1D9`** `name_has_extension` (`sub_FFF5D1D9`) — Yes/no form of `name_extension_pos` (same 3 arguments: name, extension, length); returns 1 if matched, else 0. [high]
- **`0xFFF5D1E4`** `short_name_next_number` (`sub_FFF5D1E4`) — For a DOS short name such as `VOICE~12` returns the number after `~` plus one, or 1 without a number, but never less than the value in `r3`. The scans use it to know the next free short-name number. [high]
- **`0xFFF5D22B`** `file_page_read` (`sub_FFF5D22B`) — Reads up to `r2` file entries of a page for folder path `r1` from the positions in the cached list and returns the mapped error (0 on success). Opens the folder on the first call and keeps the handle in 0x14A0, joins each long name with its short entry, checks the extension for the wanted type and fills the rows at 0x1360. [high]
- **`0xFFF5D47F`** `folder_page_read` (`sub_FFF5D47F`) — The same for up to four folders under path `r1` into the rows at 0x1153A; skips `.` and `..` and returns the mapped error (0 on success). [high]
- **`0xFFF5D5D6`** `kept_dir_close` (`sub_FFF5D5D6`) — Job 1C: closes the directory that was kept open for paging (0x14A0), makes `C:\IC-7100` the current directory again, and returns the mapped error (0 on success). [high]
- **`0xFFF5D613`** `format_progress_get` (`sub_FFF5D613`) — Returns the progress of a format, 0-255, for the progress bar: while the format request runs (0x11624 holds the low byte of its tag, 0x14) the live value of the file system, otherwise the last value at 0x1450. [high]
- **`0xFFF5D62F`** `format_progress_clear` (`sub_FFF5D62F`) — Resets the format-running mark and the progress value. [high]
- **`0xFFF5D642`** `file_entry_find` (`sub_FFF5D642`) — Splits path `r1` into folder and name, reads through the folder, copies the 52-byte directory entry of the matching file (capitals matter) to `r2`, and returns the raw file-system status (0 on success). [high]
- **`0xFFF5D742`** `folder_entry_find` (`sub_FFF5D742`) — The same search for a sub-folder (`r1` path, `r2` entry buffer), returning the mapped error (0 on success); used to get the attributes of a folder before it is deleted. [high]
- **`0xFFF5D840`** `job_gps_slot_step` (`sub_FFF5D840`) — Job 29: runs one step of the search for free directory places (0xFFF652BD) for the Gps folder and always returns 0. Its poster has no caller. [high]
- **`0xFFF5D853`** `job_gps_log_scan` (`sub_FFF5D853`) — Job 2A: step-by-step scan of `C:\IC-7100\Gps` for files `YYYYMMDD_HHMMSS.LOG`, returning 0 on success or mapped error (-1 on unknown sub-mode). Sub-mode 0 (0x1168A) closes, 1 opens or reads one more entry, 2 starts again. Finds the newest file older than the clock (0x07003CF0: position, time) and the eight earliest files with the same or a later time, sorted (0x07003CF8). Its poster has no caller, so the function is unused. [high]
- **`0xFFF5DB4D`** `job_file_set_length` (`sub_FFF5DB4D`) — Job 2E: sets the length of an open file (request 1A) and returns the mapped error. Its poster has no caller. [high]
- **`0xFFF5DB66`** `clusters_to_sectors` (`sub_FFF5DB66`) — Returns cluster count `r1` multiplied by cluster size `r2` in 512-byte sectors (`r1 * (r2 >> 9)`). [high]
- **`0xFFF5DB6B`** `sd_job_signal` (`sub_FFF5DB6B`) — Releases semaphore 6 to wake task 7; the last step of every poster. [high]
- **`0xFFF5DB71`** `folder_set_lock` (`sub_FFF5DB71`) — Waits for semaphore 7 before the folder set is created. [high]
- **`0xFFF5DB77`** `folder_set_unlock` (`sub_FFF5DB77`) — Releases semaphore 7 after the folder set was created. [high]
- **`0xFFF5DB7D`** `name_trim_spaces` (`sub_FFF5DB7D`) — Cuts the spaces at the end of a name by writing zeros over them. [high]
- **`0xFFF5DB98`** `clock_to_file_time` (`sub_FFF5DB98`) — Reads the clock (BCD, 0xFFF665AA) and writes the 8-byte binary time stamp for new files: second, minute, hour, weekday, day, month, year, century 20. [high]
- **`0xFFF5DBF3`** `progress_scaled` (`sub_FFF5DBF3`) — Returns 0x6934 x 255 / 0x6936, a progress value scaled to 0-255. No caller found. [high]
- **`0xFFF5DC0C`** `sd_job_make_folder_set` (`sub_FFF5DC0C`) — Posts job 01 with the folder-set number (0 none, 1 all, 2 Setting, 3 Voice, 6 VoiceTx ...) and the present time. [high]
- **`0xFFF5DC2F`** `sd_job_folder_page` (`sub_FFF5DC2F`) — Posts job 02: page `r2` of the folder list of path `r1`, with location hint `r3` (stored at 0x1510). Used by the voice folder menu. [high]
- **`0xFFF5DC62`** `sd_job_make_folder` (`sub_FFF5DC62`) — Posts job 03 for one path with a fresh time stamp. No caller found. [high]
- **`0xFFF5DC84`** `sd_job_delete_folder` (`sub_FFF5DC84`) — Posts job 04 for a path, with the location of its parent as a hint (0x1510). [high]
- **`0xFFF5DCAB`** `scan_track_file` (`sub_FFF5DCAB`) — Stores a name to look for during the next scan and lets its place go to the file cursor 0x693C; a null pointer means no search. [high]
- **`0xFFF5DCD5`** `scan_track_folder` (`sub_FFF5DCD5`) — As `scan_track_file`, but the place goes to the folder cursor 0x693A. [high]
- **`0xFFF5DCFF`** `voice_totals_set` (`sub_FFF5DCFF`) — Stores total bytes (0x14BC) and number of files (0x14C0) of the cached voice folder. [high]
- **`0xFFF5DD10`** `sd_job_scan_folder` (`sub_FFF5DD10`) — Posts job 1B: count or list a folder. Takes the path, three pointers for folder count, file count and bytes, the packed file type and mode, an optional track-name pointer (0x11627), cursor pointer (0x1498), and location hint (0x1510). For a path below `C:\IC-7100\Voice` it also stores the folder name (0x11672). Independent of the path, for file type 1 or 4 and a last folder name `20YYMMDD` with or without a letter A-Z it builds the date key 0x150C (YYMMDD + letter number); in all other cases the key is -1. [high]
- **`0xFFF5DE6D`** `sd_job_file_page` (`sub_FFF5DE6D`) — Posts job 06 with explicit path, file type, first-page count, page number and location hint; used by the setting-file lists. [high]
- **`0xFFF5DEBD`** `sd_job_voice_info` (`sub_FFF5DEBD`) — Posts job 22: read the header and comment fields of WAV file `r1` into the structure `r2`, with location hint `r3` (0x1510). [high]
- **`0xFFF5DEEE`** `sd_job_voice_file_page` (`sub_FFF5DEEE`) — Posts job 06 for a voice folder: type is fixed to WAV, and the caller gives only path, page number and location hint. [high]
- **`0xFFF5DF3C`** `sd_job_close_kept_dir` (`sub_FFF5DF3C`) — Posts job 1C when a file list is left. [high]
- **`0xFFF5DF48`** `sd_job_delete_file` (`sub_FFF5DF48`) — Posts job 0F for path `r1` with a location hint and the kind `r3` (0 = TX voice memory, 1 = voice file, 2 = setting file), which selects the clean-up afterwards. [high]
- **`0xFFF5DF79`** `sd_job_dir_open` (`sub_FFF5DF79`) — Posts job 2B, open a directory for reading entry by entry. Only 0xFFF654BE uses 2B-2D, to delete the content of a folder. [high]
- **`0xFFF5DFAA`** `job_dir_open` (`sub_FFF5DFAA`) — Worker of job 2B: opens the directory at 0x1163B, makes it the current one, and returns the mapped error. [high]
- **`0xFFF5DFEC`** `sd_job_dir_read` (`sub_FFF5DFEC`) — Posts job 2C with a directory handle and the buffer for the entry. [high]
- **`0xFFF5E008`** `job_dir_read` (`sub_FFF5E008`) — Worker of job 2C: reads the next directory entry and returns the mapped error (-21 at the end). [high]
- **`0xFFF5E021`** `sd_job_dir_close` (`sub_FFF5E021`) — Posts job 2D with the directory handle. [high]
- **`0xFFF5E035`** `job_dir_close` (`sub_FFF5E035`) — Worker of job 2D: closes the handle, returns to `C:\IC-7100` as current directory, and returns the mapped error. [high]
- **`0xFFF5E064`** `sd_job_format` (`sub_FFF5E064`) — Posts job 11; also writes the present time to 0x1478, which nothing reads. Only the Format menu 0xFFF6A2BA calls it. [high]
- **`0xFFF5E079`** `sd_job_unmount` (`sub_FFF5E079`) — Posts job 16; used by the Unmount menu and when the radio is switched off. [high]
- **`0xFFF5E085`** `sd_job_free_space` (`sub_FFF5E085`) — Posts job 12, which refreshes 0x1420 and 0x1424. [high]
- **`0xFFF5E091`** `sd_job_propose_name` (`sub_FFF5E091`) — Posts job 1D with the 15-byte buffer for the proposed setting-file name. [high]
- **`0xFFF5E0A5`** `sd_job_test_open_mode1` (`sub_FFF5E0A5`) — Posts job 1E for path `r1`; called by the SD menu 0xFFF69080. [high]
- **`0xFFF5E0BE`** `sd_job_test_open_read` (`sub_FFF5E0BE`) — Posts job 30 for path `r1`. No caller found. [high]
- **`0xFFF5E0D7`** `sd_job_clear_read_only` (`sub_FFF5E0D7`) — Posts job 1F; `clone_poll` does this before it overwrites a setting file. [high]
- **`0xFFF5E0F0`** `sd_job_file_size` (`sub_FFF5E0F0`) — Posts job 2F with path and result pointer. No caller found. [high]
- **`0xFFF5E117`** `sd_job_create_file` (`sub_FFF5E117`) — Posts job 07: create the file `r1`; `r2` is the directory argument block (kept at 0x1554; 0 = the worker makes its own). No handle is returned. [high]
- **`0xFFF5E13A`** `sd_job_open` (`sub_FFF5E13A`) — Posts job 23 with path, open mode, handle pointer and location hint. [high]
- **`0xFFF5E175`** `sd_job_write` (`sub_FFF5E175`) — Posts job 24 with handle, buffer, length and the pointer for the number of bytes written. [high]
- **`0xFFF5E1A1`** `sd_job_read` (`sub_FFF5E1A1`) — Posts job 25, block read with the same four arguments. No caller found: settings are read line by line instead. [high]
- **`0xFFF5E1CD`** `sd_job_close` (`sub_FFF5E1CD`) — Posts job 26 for a file handle. [high]
- **`0xFFF5E1E1`** `sd_job_read_line` (`sub_FFF5E1E1`) — Posts job 27: read up to the next line feed. The load of setting files uses it. [high]
- **`0xFFF5E20D`** `sd_job_seek` (`sub_FFF5E20D`) — Posts job 28 with handle, offset from the start and result pointer. [high]
- **`0xFFF5E231`** `sd_job_gps_slot_step` (`sub_FFF5E231`) — Posts job 29 with tracker pointer `r1` (0x1558). No caller found. [high]
- **`0xFFF5E245`** `sd_job_gps_log_scan` (`sub_FFF5E245`) — Posts job 2A with handle pointer `r1` (0x14CC) and sub-mode `r2` (0x1168A). No caller found. [high]
- **`0xFFF5E261`** `sd_job_set_length` (`sub_FFF5E261`) — Posts job 2E with handle and new length. No caller found. [high]
- **`0xFFF5E27D`** `sd_job_poll` (`sub_FFF5E27D`) — Returns the job state: 0 done or idle, the job code while it runs, -1 when failed. After a failure the error goes to `*r1` and the state back to idle. [high]
- **`0xFFF5E2A1`** `sd_active` (`sub_FFF5E2A1`) — Returns non-zero while file requests are under way or were made since the last look (0x11606 | 0x11607); drives the blinking SD icon. [high]
- **`0xFFF5E2B2`** `sd_activity_clear` (`sub_FFF5E2B2`) — Clears the activity mark 0x11607. [high]
- **`0xFFF5E2BC`** `make_folder_wait` (`sub_FFF5E2BC`) — Requests a new folder (`r1` path, `r2` directory argument block), waits, and returns the mapped error. [high]
- **`0xFFF5E2C9`** `clear_read_only_thunk` (`sub_FFF5E2C9`) — Jump to `clear_read_only(r1)`, returning its mapped error, for the voice recorder. [high]
- **`0xFFF5E2CC`** `voice_folder_create` (`sub_FFF5E2CC`) — Creates today's recording folder `C:\IC-7100\Voice\YYYYMMDD`. If today's folder is full (1200 files) it goes to the next letter, -11 after Z; with 500 folders it returns -12. After success it resets the file counter, notes the location, uses up a directory place, inserts the folder into the sorted list and moves the cursor. [high]
- **`0xFFF5E429`** `voice_folder_find_date` (`sub_FFF5E429`) — Finds today's folder in the sorted folder list by binary search for its date key and sets the cursor 0x693A on it. [high]
- **`0xFFF5E4A0`** `voice_folder_prepare` (`sub_FFF5E4A0`) — Called before a recording: makes sure the folder set `r3` exists, then creates today's folder if there is none or if it is full, selects it, and returns 0 on success or the mapped error. [high]
- **`0xFFF5E522`** `sd_folder_tree_create` (`sub_FFF5E522`) — Creates the missing folders of the tree `C:\IC-7100\...` for the bits in the mask `r2` and keeps the locations of all but Setting, Reply and VoiceTx, returning 0 on success or the first mapped error. With `r3` = 1 (after a format and when the card is mounted) it first clears the four "card contents changed" flags 0x1161D-0x11620, marks the ICF list as stale (0x11689 = 1) and forgets the folder letter. Protected by semaphore 11. `*r1` tells whether the root folder itself had to be made. [high]
- **`0xFFF5E772`** `sd_free_space_read` (`sub_FFF5E772`) — Job 12: asks for the file-system information, checks that the device is `sd0a`, stores free and total sectors, and returns 0 on success or the mapped error (setting 0 free and 1 total on error). [high]
- **`0xFFF5E7DB`** `job_voice_info` (`sub_FFF5E7DB`) — Job 22: opens the WAV file, lets 0xFFF61CBE fill the information structure, closes it, and returns the low byte of the raw file-system status (0 on success). [high]
- **`0xFFF5E825`** `job_file_page` (`sub_FFF5E825`) — Job 06: reads a file page, copies the four names (without trailing spaces) to 0x115B2 for the display with task switching locked, and returns the mapped error (0 on success). [high]
- **`0xFFF5E8B9`** `file_rows_clear` (`sub_FFF5E8B9`) — Clears the four file rows 0x1360 and the display names. [high]
- **`0xFFF5E8DA`** `folder_rows_clear` (`sub_FFF5E8DA`) — Clears the four folder rows 0x1153A. [high]
- **`0xFFF5E8ED`** `job_folder_page` (`sub_FFF5E8ED`) — Job 02: reads a folder page, cuts the spaces from its names, and returns the mapped error (0 on success). [high]
- **`0xFFF5E91A`** `job_folder_set` (`sub_FFF5E91A`) — Job 01: creates the folder set `r1` (passed from 0x11623) under semaphore 7 and returns the mapped error. [high]
- **`0xFFF5E93F`** `job_make_folder` (`sub_FFF5E93F`) — Job 03: makes the folder at 0x1163B; if that succeeds it measures the free space (`sd_free_space_read`) and returns that result. The time stamp stored by the poster (0x1478) is not used. [high]
- **`0xFFF5E95A`** `job_delete_folder` (`sub_FFF5E95A`) — Job 04: clears a read-only attribute, removes the folder, forgets today's folder if it was that one, marks the lists as changed, measures the free space again, and returns the mapped error. [high]
- **`0xFFF5E9FB`** `list_sort_by_key` (`sub_FFF5E9FB`) — Sorts a list of {position, key} pairs upwards by simple exchange and lets the tracked cursor follow its entry. [high]
- **`0xFFF5EA8C`** `icf_list_sort` (`sub_FFF5EA8C`) — Sorts the 20-byte entries of the setting-file list by the first 15 characters of the name. [high]
- **`0xFFF5EAF7`** `folder_list_set` (`sub_FFF5EAF7`) — Stores the number of folders and the cursor after an insertion and marks the folder list as valid. [high]
- **`0xFFF5EB11`** `folder_count_set` (`sub_FFF5EB11`) — Stores the number of folders in the list (0x1428). [high]
- **`0xFFF5EB1A`** `voice_bytes_add` (`sub_FFF5EB1A`) — Adds the size of a new recording to the bytes of the cached folder (0x14BC). [high]
- **`0xFFF5EB27`** `file_list_set` (`sub_FFF5EB27`) — Stores cursor and number of files after a recording was added to the list. [high]
- **`0xFFF5EB40`** `list_cursors_set` (`sub_FFF5EB40`) — Sets the folder cursor 0x693A and the file cursor 0x693C. [high]
- **`0xFFF5EB51`** `sd_list_cache_use` (`sub_FFF5EB51`) — Tries to answer a scan job from the cache: folder list if not stale, voice files if the same folder is asked for, setting files if not stale. Copies counts, bytes and cursor to the pointers of the caller and returns 0; returns 1 when the card must be scanned. [high]
- **`0xFFF5EC97`** `folder_scan_request` (`sub_FFF5EC97`) — Sends the scan request for opened folder handle `r1`, with the free-place table and short-name counter that belong to the file type (voice, RX log, QSO log, RTTY), closes the folder, and returns the close mapped error. [high]
- **`0xFFF5ED70`** `scan_result_cache` (`sub_FFF5ED70`) — Sorts the scanned list and stores counts, bytes, cursor and the folder name as valid cache. [high]
- **`0xFFF5EE5C`** `job_scan_folder` (`sub_FFF5EE5C`) — Job 1B: answers from the cache if possible, otherwise opens the folder, scans it and stores the result; returns 0 on success or cancel (0x116A8), else the mapped error. A scan that was cancelled is not stored. [high]
- **`0xFFF5EED2`** `job_delete_file` (`sub_FFF5EED2`) — Job 0F: deletes the file and cleans up by kind: 1 forgets the cached voice folder, 2 marks the setting list stale, otherwise clears the matching one of the four TX voice memories (0x17A8, 24 bytes each). Then measures the free space, sets the "changed" marks, and returns the mapped error. [high]
- **`0xFFF5EF90`** `card_format` (`sub_FFF5EF90`) — Formats `sd0`: with a mounted card first asks which FAT types fit (`0xFFF616CE`) and returns -18 (`-0x12`) if FAT32 (type 3) is unsupported, then sends the format request (`0xFFF6162E`) with an empty volume label, builds the complete folder tree (`0xFFF5E522`), and returns 0 on success or the mapped error. [high]
- **`0xFFF5F01A`** `voice_rescan` (`sub_FFF5F01A`) — After a format, scans the Voice folder and today's folder again, so that lists, letter, counters and free directory places match the card; returns the mapped error (0 on success). A missing folder (-5) sets its counts to 0. If today's folder exists, its file count 0x180C is not updated: the scan gets the address of the ROM pointer (0xFFF8772C) instead of the pointer itself; on a freshly formatted card this case does not occur. [high]
- **`0xFFF5F1C9`** `log_folder_rescan` (`sub_FFF5F1C9`) — Scans a log folder again after a format (0 = RxLog CSV, 1 = QsoLog CSV, 2 = Decode\Rtty TXT then HTM) and returns the mapped error (0 on success). [high]
- **`0xFFF5F2D9`** `job_format` (`sub_FFF5F2D9`) — Job 11: formats with `card_format`, measures the free space, sets the four "changed" marks, clears the four TX voice memories and scans the voice and three log folders again. Returns 0 on success, or -18 on a failure of the format or of the last scan (Decode\Rtty) except -5; errors of the other scans are ignored. [high]
- **`0xFFF5F3B9`** `job_unmount` (`sub_FFF5F3B9`) — Job 16: unmounts `sd0` (retrying once with the force flag on failure) and returns the mapped error. [high]
- **`0xFFF5F3E3`** `job_propose_set_name` (`sub_FFF5F3E3`) — Job 1D: proposes `SetYYYYMMDD_NN` for a new setting file, returning 0 on success or -19 on error. Reads the kept-open Setting folder, looks for ICF files with today's date and takes the highest number plus one, at most 99. [high]
- **`0xFFF5F525`** `clear_read_only` (`sub_FFF5F525`) — Job 1F: clears the attributes of the file at `r1` and returns the mapped error (-5 is changed to -8). [high]
- **`0xFFF5F54E`** `job_file_size` (`sub_FFF5F54E`) — Job 2F: finds the directory entry of file `r1`, stores its size at `*r2`, and returns the low byte of `file_entry_find`'s raw status (0 on success). Also called directly via `file_size_get` (0xFFF6DE63). [high]
- **`0xFFF5F562`** `job_create_file` (`sub_FFF5F562`) — Job 07: creates the file at 0x1163B with attributes 0, using the argument block at 0x1554 or a fresh one, and returns the mapped error. The file is closed again and no handle is stored; job 23 opens it. [high]
- **`0xFFF5F58E`** `job_open_file` (`sub_FFF5F58E`) — Job 23: opens the file with the given mode (0x14A4), stores the handle through 0x14A8, and returns the mapped error. The location hints come from the argument block whose address is in 0x1554, or from a fresh block with the known folder locations if that is 0; 0x1510 is not used. [high]
- **`0xFFF5F5C8`** `job_write` (`sub_FFF5F5C8`) — Job 24: passes handle, buffer, length and bytes-written pointer from 0x14AC-0x14B8 to the write request, waits, and returns the mapped error. [high]
- **`0xFFF5F5F1`** `job_read` (`sub_FFF5F5F1`) — Job 25: block read through the read request, returning the mapped error; never posted in this firmware. [high]
- **`0xFFF5F61A`** `job_close_file` (`sub_FFF5F61A`) — Job 26: closes the file handle (0x14AC) with flag 0, waits, and returns the mapped error. [high]
- **`0xFFF5F62D`** `job_read_line` (`sub_FFF5F62D`) — Job 27: reads one line through request 19 and returns the mapped error. [high]
- **`0xFFF5F656`** `job_seek` (`sub_FFF5F656`) — Job 28: moves the file pointer to an offset from the start of the file and returns the mapped error. [high]
- **`0xFFF5F679`** `sd_job_run` (`sub_FFF5F679`) — Body of task 7: reads the job code 0x11621, branches through the jump table 0xFFF9FBB0 (codes 1-0x30) and stores 0 for the results 0 and 1, otherwise the error and FF (job 0x12 ignores its worker result and always clears 0x11621 to 0). [high]
- **`0xFFF5F6C0`** `sd_job_run_cases` (`sub_FFF5F6C0`) — Not a separate function: the case labels of `sd_job_run`, one worker call per job code, split off by the disassembler at the label for code 2F. [high]
- **`0xFFF5F78C`** `sd_job_init` (`sub_FFF5F78C`) — Power-on state of all variables in this file: no job, client lock free, list cursors FFFF, setting list stale, no kept directory (-1), folder locations 0 and the five "newest log file" tables at 0x07003CF0 empty. [high]
