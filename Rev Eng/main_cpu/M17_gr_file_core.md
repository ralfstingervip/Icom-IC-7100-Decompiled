# GR-FILE file system: common part

The radio reads and writes PC-compatible cards with a bought-in file system, **GR-FILE** from Grape Systems. The name is in the firmware: messages start with `GRP_FS:` and formatted cards get the OEM name `GR-FILE `. This file covers the part that does not depend on FAT: path names, file handles, open files, the buffer cache, mounting, locking between tasks, and the functions that the rest of the firmware calls (open, read, write, delete and so on). The FAT code is in `M17_fat_filesystem.md`, formatting in `M17_fat_format.md`.

The design follows a small Unix kernel: a mount table, one record per open file with a lock and a reference count, a buffer cache with a hash table and a least-recently-used list, and sleep/wakeup on addresses. It could serve several devices and file system types; this firmware has one device (`sd`), one type (`fat`) and room for one mounted volume.

The file also holds the text conversion between Shift-JIS and Unicode, because long file names are stored in Unicode on the card while the radio uses Shift-JIS.

## How it works

### Layers

```mermaid
flowchart TD
  A["file request task (M14)"] --> B["fs_open, fs_read, fs_write ..."]
  B --> C["path lookup and mount table"]
  B --> D["file records and handles"]
  C --> E["FAT functions, table 0xFFF87DD0"]
  D --> E
  E --> F["buffer cache: 2 FAT + 10 data buffers"]
  F --> G["device table 0xFFF87F44"]
  G --> H["SD block driver"]
```

### Locking

One global semaphore (at +0 of the control block) guards all tables; every entry function takes it and gives it back. If a function must wait for a buffer, a file or a mount to become free, `fs_sleep` writes the address it waits for into the task record, gives the global semaphore back, waits on the private semaphore of the task and takes the global one again. `fs_wakeup` wakes all tasks that wait for that address. Only two tasks can use the file system at the same time (two task records).

### Buffer cache

There are 2 buffers of 512 bytes for the FAT and 10 buffers of 4096 bytes for data and directories. `buffer_get` looks in the hash table first; if the block is not there and the caller set flag 4, it takes the longest unused buffer of the pool and writes its old contents first if they were changed. Large reads and writes go directly between the card and the caller's memory (`block_io_direct`).

### Opening a file

`path_start` picks the start folder (root or current folder), `path_lookup` calls the lookup function of the mounted file system, which goes through the path one name at a time (`dir_walk`). The result is a locked file record. `fs_open` checks the access rights and returns a handle number from 0 to 15.

### Shift-JIS and Unicode

ASCII and half-width katakana are calculated. Shift-JIS 0x8240-0x847F (full-width digits and Latin, hiragana, katakana, Greek and Cyrillic) uses a range table; symbols (0x81xx), line characters (0x849F+) and kanji use packed tables with gap lists for undefined codes. User-defined codes 0xF040-0xF9FC map to the Unicode private area 0xE000-0xE757 (188 per lead byte). The way back uses a page index on the high byte of the Unicode value.

## Key data

### Tables in flash

| Address | Meaning | Evidence |
|---|---|---|
| 0xFFF87F34 | file system types: {"fat", 0xFFF87DD0} | 0xFFF77EA6 |
| 0xFFF87DD0 | functions of the FAT file system, see below | 0xFFF78395 and all callers through mount +0x10 |
| 0xFFF87F20 | devices: {"sd", 0xFFF87F44} | 0xFFF77E01 |
| 0xFFF87F44 | device functions: open 0xFFF79CFD, close 0xFFF79DAC, read 0xFFF79DAF, write 0xFFF79DEA, no control function | raw data |
| 0xFFF87EF8 | configuration: 1 mount, 2 tasks, FAT block shift 9, data block shift 12, 2 and 10 buffers, 64 buckets, 16 files, 16 handles, 16 buckets, 0x200 and 0x1000 bytes | 0xFFF76A90, raw data |
| 0xFFF8D3C8, 0xFFF9D38F | Shift-JIS 0x8240-0x847F: ranges and start values | 0xFFF71B73 |
| 0xFFF8D41A, 0xFFF8E008, 0xFFF8F87A, 0xFFF8FDF0 | kanji tables for lead bytes 81-9F and E0-EA; their gap lists are at 0xFFF8D408, 0xFFF8DFEA, 0xFFF8F874, 0xFFF8FDE4 | 0xFFF71B73 |
| 0xFFF9D3D9, 0xFFF96E16, 0xFFF9D4D9, 0xFFF9D39F, 0xFFF907FE, 0xFFF908E6 | Unicode to Shift-JIS: page index, start and count per page (1-based from 0xFFF9D4D8), range run lengths, ranges, single pairs | 0xFFF71CE0 |

Function table 0xFFF87DD0:

| Offset | Function | Offset | Function |
|---|---|---|---|
| +00 | root 0xFFF74196 | +20 | delete 0xFFF7537F |
| +04 | mount 0xFFF730B0 | +24 | rename 0xFFF754AE |
| +08 | unmount 0xFFF73486 | +28 | get attributes 0xFFF755A8 |
| +0C | path lookup 0xFFF78801 | +2C | set attributes 0xFFF755FA |
| +10 | write back 0xFFF746A5 | +30 | set length 0xFFF7563D |
| +14 | read 0xFFF737F4 | +34 | read folder 0xFFF7572D |
| +18 | write 0xFFF738C0 | +38 | find name in folder 0xFFF7420A |
| +1C | create 0xFFF751DB | +3C | volume data 0xFFF758B6 |

### Tables in external RAM

| Address | Entries x size | Contents |
|---|---|---|
| 0x7003E58 (pointer at 0x2BEC) | 1 | control block: +0 global semaphore, +4 flags, +8 free mounts, +0xC mount tree, +0x10 root mount, +0x14/+0x18 list of file records, +0x1C/+0x20 data buffers, +0x24/+0x28 FAT buffers, +0x2C/+0x30 task records in use and free, +0x34/+0x38 handles, +0x3C buffer hash, +0x40 file hash, +0x48 buffer memory |
| 0x7003EA4 | 1 x 0x80 | mount record: +0 device, +4 flags (1 read-only), +8 users, +0xC open files, +0x10 functions, +0x24 path, +0x38 device handle, +0x3C device size, +0x40 first sector, +0x44 to +0x47 shifts, +0x48/+0x4C start of FAT and data area, +0x50 free clusters, +0x58 all clusters, +0x60 serial, +0x64 label, +0x76 FAT bits, +0x78 FAT data, +0x7C locked file number |
| 0x7003F24 | 2 x 0x1C | task record: +0 task, +4 semaphore, +8 address it waits for, +0xC open handles, +0x10 current folder (-1 = lost) |
| 0x7003F5C | 12 x 0x30 | buffer record: +0 device (-1 free), +4 users, +8 flags (0x400 changed, 0x800 write error), +0xC mount, +0x10 block, +0x14 size, +0x18 data |
| 0x700419C | 16 x 0x10 | handle: +0 number, +2 mode (2 write, 4 read, 8 append, 0x2000 direct), +4 file, +8 position, +0xC task |
| 0x700429C | 16 x 0x50 | file record: +0 type (1 file, 2 folder), +2 flags (1 locked), +4 mode, +8 users, +0x10 file number, +0x14 size, +0x18/+0x1C/+0x20 created, changed, accessed, +0x24 attribute, +0x34 mount, +0x38 FAT node |
| 0x700479C, 0x700489C | 64 and 16 buckets | hash tables for buffers and files |
| 0x70048DC | | buffer memory, 2 x 512 + 10 x 4096 bytes, ends at 0x700ECDC |

The **file number** is the first cluster. An empty file has no cluster; it gets 0x80000000 + index of its FAT node.

### Error codes

All are 0xFFFFB9xx: FF input/output, FE bad handle, FD bad or damaged volume, FC no memory, FB volume was not closed cleanly, FA no such device, F9 not allowed or read-only, F8 unknown file system, F7 table full, F6 exists already, F5 in use or folder not empty, F4 name too long, F3 not found, F2 bad open mode, F1 handle without file, F0 beyond the end, EF card full, EE bad name, ED not a folder, EC bad file type, EA bad argument, E9 block size, E8 semaphore, E7 not supported.

## Interfaces

- **Callers:** the file request handlers of task 6 (0xFFF5FC38 to 0xFFF61296, `M14_file_request_service.md`) and the mount code of the next part (0xFFF79B1D).
- **Operating system layer** (next part): semaphore create, take and give 0xFFF7A512, 0xFFF7A535, 0xFFF7A54B; task number 0xFFF7A551; time 0xFFF7A5B1; path copy with length limit 0xFFF7A588 (0x37 characters).
- **Entry points inside other functions.** Three functions of this group are listed under their callers because the disassembler joined them after a jump: change folder 0xFFF78CF9 (under 0xFFF60D5A), rename 0xFFF78F1A (under 0xFFF5FEE6), set length by handle 0xFFF7928F (under 0xFFF61296). Rename takes both parent folders, refuses different volumes with B9EB and calls table entry +0x24. Set length calls entry +0x30 with block number and rest.

## Open questions

- The callback pointer 0x2BF0 (called on device errors) is 0 and no code that sets it was found in this range.
- Several functions for ending a task are not called in this firmware.
- Two bugs in `buffer_release` (`0xFFF772ED`): it masks buffer flags with `0xC10` before testing for `0x420` (so the `0x420` write-through branch can never run), and when the last user releases a buffer that still holds modify-lock `0x200`, it zeroes `*param_1` before passing `param_1` to `buffer_modify_end` (which dereferences `*param_1`).

## Functions

### Text conversion

- **`0xFFF71ADE`** `code_range_search` (`sub_FFF71ADE`) — Binary search in a list of {from, to} code pairs, optionally with a list of run lengths. Returns the converted code, or 0 if the code is not in the list. [high]
- **`0xFFF71B2E`** `sjis_kanji_lookup` (`sub_FFF71B2E`) — Looks a kanji up in a packed table. A gap list {start, count, correction} skips the undefined codes. Returns 2 (bytes used) or -1 for an undefined code. [high]
- **`0xFFF71B6A`** `sjis_char_length` (`sub_FFF71B6A`) — Returns the length of the next Shift-JIS character: 0 at the end, 1, 2, or -1 if it is not valid. Calls `sjis_to_unicode` and throws the result away. [high]
- **`0xFFF71B73`** `sjis_to_unicode` (`sub_FFF71B73`) — Converts one Shift-JIS character to Unicode and returns bytes consumed (0 at NUL, 1, 2, or -1 if invalid). Covers ASCII, half-width katakana, 0x8240-0x847F by range table, remaining 0x81-0x9F and 0xE0-0xEA by packed tables with gap lists, and user codes 0xF040-0xF9FC as Unicode private codes 0xE000-0xE757. Also used to check typed file names. [high]
- **`0xFFF71CE0`** `unicode_to_sjis` (`sub_FFF71CE0`) — Converts one Unicode character to one or two Shift-JIS bytes: ASCII directly, 0xE000-0xE757 to 0xF040-0xF9FC, and all others through the page index, range table (with run lengths at 0xFFF9D39F) and pair table. Returns 1, 2, 0 for NUL (without writing output), or -1 if unmapped. [high]

### Start and task records

- **`0xFFF76A6C`** `unmount_tree` (`sub_FFF76A6C`) — Goes through a mount and its child mounts and unmounts those with flag 0x8000 through the file system table. It is called only by itself, so it is unused here. [high]
- **`0xFFF76A90`** `fs_init` (`sub_FFF76A90`) — Sets the file system up at the start of a session: clears the control block and tables, links the lists of mounts, tasks, handles, files and buffers, gives each buffer its memory and creates the semaphores "FS_TK" (two) and "FS_CTL". Returns B9FC on failure. [high]
- **`0xFFF76D24`** `task_record_find` (`sub_FFF76D24`) — Searches the task records in use for a task number and returns the record or 0. [high]
- **`0xFFF76D3E`** `task_record_current` (`sub_FFF76D3E`) — Same search for the running task, whose number comes from 0xFFF7A551. [high]
- **`0xFFF76D44`** `current_folders_drop_device` (`sub_FFF76D44`) — Marks the current folder of every task as lost (-1) if it is on the given device; needed for a forced unmount. [high]
- **`0xFFF76D76`** `task_record_get` (`sub_FFF76D76`) — Finds the record of the running task or takes a free one, and moves it to the front of the list. Returns B9F7 when both records are in use by others. [high]
- **`0xFFF76DE7`** `task_record_release` (`sub_FFF76DE7`) — Closes the current folder and all open handles of a task and gives its record back. Returns B9F5 if one of them is locked. [high]
- **`0xFFF76E97`** `task_record_release_if_idle` (`sub_FFF76E97`) — Gives a task record back if the task has no open handle and no current folder; called at the end of most entry functions. [high]
- **`0xFFF76EA5`** `fs_sleep` (`sub_FFF76EA5`) — Makes the running task wait for an address: notes the address in the task record, gives the global semaphore back, waits on the task's own semaphore and takes the global one again. [high]
- **`0xFFF76F15`** `fs_wakeup` (`sub_FFF76F15`) — Wakes every task whose record shows that it waits for the given address. [high]
- **`0xFFF76F3C`** `task_exit_current` (`sub_FFF76F3C`) — Entry function that frees everything the running task holds in the file system. It has no caller. [high]
- **`0xFFF76F5E`** `task_exit_by_number` (`sub_FFF76F5E`) — Frees everything that the task with the given number holds, B9F3 if it is unknown. Also without a caller. [high]
- **`0xFFF76F8C`** `task_exit_all` (`sub_FFF76F8C`) — Releases the records of all tasks one after the other; unused in this firmware. [high]

### Buffer cache

- **`0xFFF76FC0`** `buffer_wakeup` (`sub_FFF76FC0`) — Wakes the tasks that wait for this buffer, and those that wait for any free buffer of its pool. [high]
- **`0xFFF7700C`** `buffer_flush` (`sub_FFF7700C`) — Writes one changed buffer to the card and wakes its waiters. [high]
- **`0xFFF7704D`** `buffer_get` (`sub_FFF7704D`) — Gets the buffer for a block from the FAT or data pool. A hit in the hash table returns 0. A miss returns B9F3: without flag 4 in `r3` that is all and no buffer is given; with flag 4 the longest unused buffer is emptied (written first if changed) and given to the block, still without data. Sleeps if all buffers are in use. [high]
- **`0xFFF7724A`** `buffer_invalidate` (`sub_FFF7724A`) — Wakes waiters on a buffer, marks its device -1, clears all flags except pool bits 0-1, unlinks it from the hash table and moves it to the eviction end of its pool's LRU list so it is reused next. [high]
- **`0xFFF772ED`** `buffer_release` (`sub_FFF772ED`) — Ends use of a buffer handle: if dirty and write-through with one user it calls `block_write` (bug: masks flags with 0xC10 before testing 0x420, so the 0x420 check is dead), clears the caller's handle, decrements the user count and wakes waiters when it reaches 0 (invalidating if device < 0; bug: if modify-lock 0x200 is still set it calls `buffer_modify_end` after already zeroing `*param_1`). [high]
- **`0xFFF7736E`** `buffer_mark_filled` (`sub_FFF7736E`) — Removes the "no data yet" flag after a read; if the read failed the buffer is marked as belonging to no device. [high]
- **`0xFFF77385`** `buffer_modify_begin` (`sub_FFF77385`) — Reserves a buffer for changes with flag 0x200 and waits while another task has it. [high]
- **`0xFFF773A0`** `buffer_modify_end` (`sub_FFF773A0`) — Ends a change: sets "changed" (0x400), or "write at once" if asked, and clears the reservation. [high]

### Locks and file records

- **`0xFFF773BB`** `fat_alloc_lock` (`sub_FFF773BB`) — Locks the free-cluster search of a volume (mount flag 0x100), waiting if another task has it. [high]
- **`0xFFF773D6`** `fat_alloc_unlock` (`sub_FFF773D6`) — Clears the lock of the free-cluster search and wakes a waiting task. [high]
- **`0xFFF773E7`** `file_lock` (`sub_FFF773E7`) — Locks a file record. Waits while it is locked by another task or while its file number is reserved on the volume. [high]
- **`0xFFF7741B`** `file_unlock` (`sub_FFF7741B`) — Removes the lock of a file record and wakes the waiting tasks. [high]
- **`0xFFF7742C`** `file_number_reserve` (`sub_FFF7742C`) — Reserves a file number on a volume while an empty file gets its first cluster. If an open file has that number already, it returns that file. [high]
- **`0xFFF77464`** `file_number_unreserve` (`sub_FFF77464`) — Ends the reservation made by `file_number_reserve` and wakes the tasks that waited for it. [high]
- **`0xFFF77479`** `file_write_lock` (`sub_FFF77479`) — Takes the second lock (flag 0x200) that lets only one task change a file or folder; gives up the normal lock while it waits. [high]
- **`0xFFF774A0`** `file_write_unlock` (`sub_FFF774A0`) — Clears the change lock and wakes tasks marked by flag 0x4000. [high]
- **`0xFFF774B3`** `file_release_flags` (`sub_FFF774B3`) — Ends the use of a file record. When the last user is gone, calls the file system write-back (+0x10) to save size and times; the record normally stays cached, while flag 1 discards it and unlinks it from the hash table, and flag 2 says it is already locked. Decrements the mount's open-file count and flushes buffers according to mount flags 0x20 (every close) and 0x40 (last open file). [high]
- **`0xFFF77628`** `file_release` (`sub_FFF77628`) — Common form of `file_release_flags` with the third argument 0; used in almost every function of the file system. [high]
- **`0xFFF7762D`** `file_release_ex` (`sub_FFF7762D`) — Jump to `file_release_flags` that keeps the third argument of the caller. [high]
- **`0xFFF77630`** `files_sync_all` (`sub_FFF77630`) — Writes size and times of all changed open files back to the card. [high]
- **`0xFFF77686`** `files_flush_device` (`sub_FFF77686`) — Writes back and forgets all file records of a device before an unmount. Stops with B9F5 at the first file that is still in use. [high]
- **`0xFFF77733`** `file_get` (`sub_FFF77733`) — Finds the file record for volume and file number in the hash table (sleeping if locked or if its number is reserved on the mount), locks it and returns 0. On a miss, if creation is requested, evicts/reuses a free or least-recently-used unlocked record (writing back its old owner) and returns -1 for the caller to fill; returns -1 with null output if not creating or all 16 records are busy. [high]
- **`0xFFF7788A`** `file_renumber` (`sub_FFF7788A`) — Changes the file number of a record and moves it to the new hash bucket. [high]

### Device access

- **`0xFFF778DB`** `device_check` (`sub_FFF778DB`) — Checks a volume before a transfer. If it has an error mark, or after a failed transfer, it asks the callback at 0x2BF0 whether to try again; the pointer is 0 here, so the answer is always B9FF. [high]
- **`0xFFF77924`** `block_read` (`sub_FFF77924`) — Returns a buffer with the wanted block; on a cache miss it releases the global semaphore and reads from the card through the device table. Returns the number of valid bytes (0 past device end), B9FA for an unknown driver, or B9FF on I/O error. [high]
- **`0xFFF77A28`** `block_write` (`sub_FFF77A28`) — Writes one changed buffer to the card through the device table, holding the buffer modify lock and giving back the global semaphore during the transfer. Clears flags 0xC20 and returns the byte count on success; after an error (or past device end) sets error flag 0x800 and returns B9FF (or B9FA for an unknown driver). [high]
- **`0xFFF77B49`** `block_io_direct` (`sub_FFF77B49`) — Reads or writes sectors straight between the card and the caller's memory without the cache, giving back the global semaphore during the transfer. The area argument (1 = FAT, else data) selects block shift and base offset; returns sectors transferred, B9FA or B9FF. [high]
- **`0xFFF77C4C`** `buffers_purge` (`sub_FFF77C4C`) — Goes through one buffer pool, waits for buffers of the device that are in use and writes the changed ones. Flag 1 also empties the buffers, flag 2 empties them even if writing fails. [high]
- **`0xFFF77CAA`** `buffers_flush` (`sub_FFF77CAA`) — Writes the changed buffers of one device or of all; a flag also tries those again that failed before. [high]
- **`0xFFF77CE9`** `buffers_purge_device` (`sub_FFF77CE9`) — Runs `buffers_purge` for the FAT pool and then for the data pool. [high]

### Handles, devices, paths and mounts

- **`0xFFF77D12`** `handle_free` (`sub_FFF77D12`) — Gives a file handle back, releases its file and lowers the open count of the task. [high]
- **`0xFFF77D5A`** `handles_drop_device` (`sub_FFF77D5A`) — Cuts all handles off from their files if they are on the given device. Later use of such a handle gives B9F1; needed when the card is pulled out. [high]
- **`0xFFF77D9A`** `handle_check` (`sub_FFF77D9A`) — Checks a handle number (0 to 15, in use, opened by the running task, opened for the wanted mode mask), writes the handle pointer to `*param_3` and returns 0, or B9FE, B9F9 or B9F1 (a detached handle with no file is allowed when the mode mask is 0). [high]
- **`0xFFF77E01`** `device_name_parse` (`sub_FFF77E01`) — Turns a name like `sd0` with optional partition letter (`a` to `o` for 0-14, `*` for 15; omitted defaults to 0) into the packed device number `(driver << 8) | (partition << 4) | unit`. Returns B9FA for unknown names (or copy error from 0xFFF7A588). [high]
- **`0xFFF77EA6`** `fs_type_find` (`sub_FFF77EA6`) — Looks up a file system by name in the table 0xFFF87F34; only "fat" exists, others give B9F8. [high]
- **`0xFFF77EE7`** `file_touch_access` (`sub_FFF77EE7`) — Sets the access time of a file to now. It is marked for writing only when the day has changed if mount flag 2 is set, and `fat_mount` always sets that flag because FAT stores only a date. [high]
- **`0xFFF77F19`** `path_next_name` (`sub_FFF77F19`) — Cuts the next name out of a path; both `/` and `\` separate. Returns 0 none, 1 last name, 2 more follow, or B9F4 and B9EE for bad names. [high]
- **`0xFFF77FA9`** `mount_find_by_device` (`sub_FFF77FA9`) — Searches the mount tree for a device number. [high]
- **`0xFFF77FD0`** `mount_match_path` (`sub_FFF77FD0`) — Walks the length-sorted mount list to find the mount whose path prefixes the given path, advances the path pointer past it and any following `/` or `\` separators, optionally writes the previous list entry to `*param_3` and returns the mount or 0. [high]
- **`0xFFF7804D`** `mount_enter` (`sub_FFF7804D`) — Returns the child mount that covers a folder and counts one more user of it, so a path can go on into another volume. [high]
- **`0xFFF78068`** `mount_operation_begin` (`sub_FFF78068`) — Waits until no mount or unmount is running; with argument 1 it also marks one as running. [high]
- **`0xFFF78099`** `mount_operation_end` (`sub_FFF78099`) — Clears the "mount running" mark and wakes the tasks waiting for it. [high]
- **`0xFFF780B2`** `device_in_mount_tree` (`sub_FFF780B2`) — Recursive test whether a device is mounted; partition number 15 stands for all partitions of the unit. [high]
- **`0xFFF78105`** `device_is_mounted` (`sub_FFF78105`) — Entry function around `device_in_mount_tree` that takes the global semaphore; formatting uses it to refuse a mounted card. [high]

### Functions for the rest of the firmware

- **`0xFFF78142`** `fs_read` (`sub_FFF78142`) — Reads n bytes at the position of a handle (passing direct flag 0x2000 to FS op +0x14) and advances the position. Returns bytes read (0 at end of file) or an error code. [high]
- **`0xFFF781EA`** `fs_write` (`sub_FFF781EA`) — Writes n bytes at the position of a handle (or snaps to file size first in append mode) via FS op +0x18 and advances the position. Returns bytes written (partial count if the card fills mid-write), B9EF if full before writing any byte, or B9FF/other error. [high]
- **`0xFFF782BC`** `fs_seek` (`sub_FFF782BC`) — Moves the position of a handle from the start (0), current place (1, snapping to file size first in append mode) or end (2) and returns the new position. Negative results clamp to 0; any other origin gives B9EA. [high]
- **`0xFFF78326`** `path_lookup` (`sub_FFF78326`) — Runs the lookup function of the file system and repeats it with the next mount as long as it answers 2 (path goes into another volume). [high]
- **`0xFFF78395`** `fs_mount` (`sub_FFF78395`) — Mounts a device. The mount path has at most 3 characters and must be a single slash or end with a colon, for example `C:`. Takes a mount record, opens the device and calls the mount function of the file system; the first mount becomes the root. After an error everything is undone. [high]
- **`0xFFF78653`** `fs_unmount` (`sub_FFF78653`) — Unmounts a volume: drops current folders and handles if forced, writes files and buffers, calls the unmount function, closes the device and frees the record. Without force an open file gives B9F5; a volume with a file operation in progress gives B9F5 even with force. [high]
- **`0xFFF78782`** `path_start` (`sub_FFF78782`) — Chooses volume and start folder for a path: the matching mount for an absolute path, else the task's current folder (or root mount if none). Acquires the task record if needed; returns B9EA on null path, B9F3 without a volume or with a lost folder (-1), and B9F9 for write access on a read-only volume. [high]
- **`0xFFF78801`** `dir_walk` (`sub_FFF78801`) — Lookup function of the FAT table (+0x0C). Goes through a path name by name with the "find name" function, skips `.`, follows `..` and mounts, and checks read, write and search rights. Flag 0x1000 asks for the parent folder and the last name, for create, delete and rename. [high]
- **`0xFFF789CE`** `fs_create_node` (`sub_FFF789CE`) — Creates a file (1) or folder (2) in a parent folder through the create function of the file system. [high]
- **`0xFFF78A9E`** `fs_open` (`sub_FFF78A9E`) — Opens a file or folder. Mode bits: 0 read, 1 write, 2 both, 8 append, 0x200 create, 0x400 empty it, 0x800 must be new, 0x8000 direct transfer. Checks the rights, creates or empties the file as asked and returns a handle number or an error. [high]
- **`0xFFF78C7E`** `fs_create` (`sub_FFF78C7E`) — Creates a file or folder from path, type (1 to 4; 0 or above 4 gives B9EC) and 9-bit access mode via `fs_create_node` and closes it again; "make folder" uses it with type 2. [high]
- **`0xFFF78E48`** `fs_delete` (`sub_FFF78E48`) — Deletes the file or empty folder of a path. The folder positions given by the caller go along to speed up the search. [high]
- **`0xFFF790A0`** `fs_get_attributes` (`sub_FFF790A0`) — Looks up a path and fills a 0x34-byte record via FS op +0x28 with type, size, times, access mode and attribute. Returns 0, or an error such as B9F3 or B9EA if copying fails. [high]
- **`0xFFF79182`** `fs_set_attributes` (`sub_FFF79182`) — Copies a 0x34-byte attribute record (masking access mode to 9 bits) and applies it to a path via FS op +0x2C. Gives B9EA on copy failure, B9FF on device error, and B9F9 on a read-only volume or for an entry whose folder may not be changed (flag 0x40). [high]
- **`0xFFF792EB`** `fs_close` (`sub_FFF792EB`) — Closes a handle; the last close writes size and times to the card. [high]
