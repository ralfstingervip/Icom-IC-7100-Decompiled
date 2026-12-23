# File system: volume services, SD card mounting and system layer

This is the last part of the bought-in file system (GR-FILE from Grape Systems, see `M17_gr_file_core.md`), 0xFFF79322 to 0xFFF7A897. It holds four groups:

- the remaining calls for the firmware: read a folder entry, list volumes, check a volume;
- the **SD card watch**: Icom's code that notices a card, mounts it as drive `C:` and removes it again;
- the **block driver** between the file system and the SD card functions, and the code that reads and writes the partition table;
- the **system layer**, where the file system calls the operating system (semaphores, clock, task number, memory).

A set of functions with Unix names and behaviour (opendir, readdir, stat, chmod, getcwd) is linked in, but nothing calls it. `opendir` cannot even work, because the memory allocator of this build is an empty function.

## How it works

### Finding and mounting the card

`session_init` calls `sd_watch_init` once. After that task 5 (0xFFF4306A) calls `sd_watch_poll` (which hardcodes the device `sd0`) again and again.

```mermaid
stateDiagram-v2
  [*] --> Empty
  Empty --> Waiting: card contact closed
  Waiting --> Mounting: seen on 4 polls
  Mounting --> Mounted: 0x17A4 = 1
  Mounting --> Failed: 0x17A4 = -1
  Mounting --> Empty: input/output error, tried again
  Mounted --> Empty: card removed, no delay
  Failed --> Empty: card removed
  Failed --> Waiting: new check requested
```

Mounting (`sd_volume_mount_control`, operation 0):

1. If the volume is still mounted, force it off. If that fails, state = -1.
2. Start the card and read its data; a second try is made if the first fails.
3. Mount `C:` as type `fat` with flags `0x24` (`0x20` sync-on-close | `0x04` no-atime), or `0x25` (adding `0x01` read-only) if the card's lock switch is set.
4. If the answer is B9FB (volume was not closed cleanly), mount again with flag 2 added, which accepts it.
5. On success set `0x11A25 = 3` (full voice-folder rescan mode, polled by `rec_clock_and_folder_poll` `0xFFF665E6`) and `0x11608 = 1` (folder-list cache stale flag for `sd_list_cache_use` `0xFFF5EB51`), create the Icom folder tree (`sd_folder_tree_create`) and set state 1.

Removal closes the card driver, unmounts (by force if the normal way is refused), clears the card data at 0x2BF4 and sets state 0. Data not written yet is lost in that case; there is no other choice once the card is out.

The 4 polls need not follow each other: the counter 0x88EC is set back only when a card was accepted or removed, not when the contact opens again while waiting. The time slice is locked only while the request flag 0x1327B is handled.

### Where the volume starts on the card

`sd_blk_open` returns the first sector and the size:

| Case | Start | Size |
|---|---|---|
| whole card requested (`sd0*`) | 0 | all sectors |
| sector 0 is itself a FAT boot sector | 0 | all sectors |
| sector 0 is a partition table | start of the **first** entry | size of the first entry |

Only the first of the four partition entries is ever looked at. Its type must be 01, 04, 06, 0B, 0C, 0E, 1B, 1C or 1E, i.e. any FAT type. A card whose FAT partition is in another entry, or an exFAT card (type 07), is refused with B9FD.

A FAT boot sector is recognised by a jump byte EB or E9 and a non-zero FAT size (16 bits at 0x16, or 32 bits at 0x24).

### Writing a partition table

Formatting calls `partition_table_write` for `sd0*`. When a new table is made it has one entry:

- geometry 128 heads x 32 sectors if the card gives none, so the volume starts at sector 32;
- type 01 for FAT12, 04 or 06 for FAT16 (under or over 32 MB), 0C for FAT32;
- the cylinder/head/sector values stop at 1023/255/63.

`mbr_build` refuses a table with more than one active entry or with an end before the start. The volume must not be mounted (B9F5).

### Device names and numbers

`sd0a` = class `sd`, unit 0, partition a. The number is `class << 8 | partition << 4 | unit`; partition `*` (the whole card) is 0xF. The default mount table also has `uda0` and `fd0` (USB disk and floppy, by their names), but this build has a driver only for `sd`.

### System layer

| File system needs | Here |
|---|---|
| semaphores | names `FS_TK` 0 and 1 become semaphores 1 and 2, `FS_CTL` becomes 3; `wai_sem` and `sig_sem` |
| own task number | search of the task table 0x135B1 for the running task |
| time | clock copy of the radio at 0x11C39, converted to seconds since 1970 in UTC, with a fixed +9 hours zone |
| copy from/to user memory | plain copies, no protection |
| memory allocation | none, always returns 0 |
| text | Shift-JIS functions of `M17_gr_file_core.md` |

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| 0x2BEC | pointer to the file system control block 0x7003E58 | all functions here |
| 0x2BF4 | card data, 12 bytes: +0 card type or ready byte, +1 write-protected, +8 number of sectors | 0xFFF79AF7, 0xFFF79CFD, 0xFFF79E25 |
| 0x17A4 | card state: 0 no card, 1 mounted, -1 failed | 0xFFF79B1D |
| 0x88EC | polls left until a new card is accepted, starts at 4 | 0xFFF79C3D |
| 0x88EE | card presence known so far | 0xFFF79C3D |
| 0x1327B | request to check the card again | 0xFFF79CE3 |
| 0x1327C | buffer for sector 0, 512 bytes | 0xFFF7A265, 0xFFF7A315 |
| 0x11A25, 0x11608 | pending voice-folder rescan mode (`3` = full mount rescan, `M15_voice_recorder_and_player.md`) and folder-list cache stale flag (`1`, `M14_sd_card_jobs.md`) | 0xFFF79B1D |
| 0xFFF87F20 | device classes: {"sd", 0xFFF87F44} | 0xFFF79E2E |
| 0xFFF87F44 | block driver: open 0xFFF79CFD, close 0xFFF79DAC, read 0xFFF79DAF, write 0xFFF79DEA, control 0 | raw data |
| 0xFFF87F58 | default mounts {device, path, flags}: uda0 `/` 0x20; fd0 `/` 0; sd0, sd0a, sd0* `C:` 0x24 | 0xFFF7A5CD |

**Volume record** (0x80 bytes, made by `volume_info_fill`): +0 device, +4 parent, +8 flags (1 read-only, 4 check needed), +0xC device name, +0x1C path, +0x2C file system name, +0x3C FAT bits, +0x3E label length, +0x40 label, +0x50 serial, +0x54 to +0x70 cluster counts and block sizes, +0x74 and +0x78 start of the FAT and data area, +0x7C size.

**Attribute and folder entry record** (0x34 bytes): +0 device, +4 file number, +8 pointer to the name, +0xC name length, +0xE type (1 file, 2 folder, 3 long name), +0x10 mode, +0x14 size, +0x18 created, +0x1C changed, +0x20 accessed, +0x2C position, +0x30 next position.

**Partition record** (0x14 bytes, 4 of them): +0 active mark, +1 type, +2 start head, +3 start sector, +4 start cylinder, +6 end head, +7 end sector, +8 end cylinder, +0xC first sector, +0x10 number of sectors.

Error codes are listed in `M17_gr_file_core.md`.

## Interfaces

- **From the radio:** task 5 (0xFFF4306A), session start (0xFFF1B9B1), card state (0xFFF64B25), card lock test (0xFFF659E5), file request handlers for format, volume info, FAT types and folders (0xFFF60E76, 0xFFF6109D, 0xFFF610AE, 0xFFF5FC53, 0xFFF5FD3D, 0xFFF60775, 0xFFF60D43).
- **To the card driver** (`M17_sd_card_block_driver.md`): open 0xFFF716AC, close 0xFFF7170F, read 0xFFF71742, write 0xFFF718BC, presence 0xFFF71A5E, card data 0xFFF71A8D.
- **To the operating system:** `wai_sem` 0xFFF0068C, `sig_sem` 0xFFF00650, time slice lock 0xFFF35CF7 and unlock 0xFFF35D14.

## Open questions

- No caller was found for `fs_sync`, `volume_check_media`, `fs_get_failed_buffers` and the Unix-like functions. They have no pointer in the image either, so they look unused.

*(Resolved: mount flag `0x04` is `NOATIME` — tested in `fat_file_writeback` (`0xFFF746A5`, `M17_fat_filesystem.md`) to skip directory writeback when only the access-date flag bit `0x02` changed; mount flag `0x20` is `SYNC_ON_CLOSE` — tested in `file_release_flags` (`0xFFF774B3`, `M17_gr_file_core.md`) to flush all dirty FAT and data buffers of the volume whenever a file's last user closes it. Thus `0x24 = 0x20 | 0x04` flushes on close while avoiding unnecessary access-date writes. `0x11A25 = 3` triggers a full mount-time voice-folder rescan (`voice_job_rescan` job 6 via `0xFFF665E6`), and `0x11608 = 1` invalidates the cached voice folder list (`0xFFF5EB51`).)*

## Functions

### Folder, volume and buffer calls

- **`0xFFF79322`** `fs_read_dir_entry` (`sub_FFF79322`) — Reads the next entry of an open folder into the caller's 0x34-byte record. R1 is the handle, or -1 for the current folder. It takes the file system semaphore, insists on a folder (else B9ED), calls table entry +0x34 with a local name buffer of 0x37 bytes and cuts the name to the caller's length. Returns the number of bytes the position moved, 0 at the end of the folder, or an error. [high]
- **`0xFFF7945D`** `fs_get_root_attributes` (`sub_FFF7945D`) — Gets the root folder of a mount through table entry +0 and its attributes through entry +0x28, then releases both. Used by the FAT folder reader 0xFFF7572D; returns B9FD if there is no mount. [high]
- **`0xFFF7949F`** `fs_sync` (`sub_FFF7949F`) — Writes everything out: changed file records first, then the FAT buffers, then the data buffers. Bit 0 of R1 also retries buffers that failed before. Returns the first error; no caller found. [high]
- **`0xFFF794EF`** `volume_info_fill` (`sub_FFF794EF`) — Builds the 0x80-byte volume record from a mount record (names, flags — mapping mount flag 0x400 to bit 2 alongside bits 0, 1, 4–6 — label, serial, sizes) and copies it to the caller; returns 0 or B9EA on copy failure. The device name is put together from class name, unit digit and partition letter, with `*` for the whole card. [high]
- **`0xFFF79609`** `volume_info_list_tree` (`sub_FFF79609`) — Walks the tree of mounts recursively, children before the next sibling, and writes one volume record each until the caller's limit is reached; returns the count. [high]
- **`0xFFF79655`** `fs_list_volumes` (`sub_FFF79655`) — Takes the semaphore and lists all mounted volumes with `volume_info_list_tree`. This is what the volume info job 0xFFF6109D calls. [high]
- **`0xFFF79684`** `volume_info_by_device` (`sub_FFF79684`) — Volume record of one device given by number; B9FA if it is not mounted. The mount control uses it as an "is it mounted" test. [high]
- **`0xFFF796BD`** `volume_info_by_name` (`sub_FFF796BD`) — Same as the function by number, but translates a device name such as `sd0a` first. Called only by the format job. [high]
- **`0xFFF796FC`** `volume_mark_check_needed` (`sub_FFF796FC`) — Sets flag 0x400 in the mount record of a named device, which marks the volume as "the medium must be checked before use". [high]
- **`0xFFF7973E`** `volume_identity_copy_out` (`sub_FFF7973E`) — Copies label, label length and serial number to optional caller addresses (skipped if 0); negative R2 is returned unchanged. The label is not truncated: if the caller's buffer size (read from `*R5`) is smaller than the label length (`R2`), it fails with B9EA; if `R2 < 16` and `R2 < *R5` it copies `R2 + 1` bytes (including the trailing zero), else `R2` bytes. Returns `R2`, or B9EA if a copy fails. [high]
- **`0xFFF797BA`** `volume_check_media` (`sub_FFF797BA`) — Tests whether the same card is still inserted: reads label and serial from the card again and compares them with the values in the mount record. If equal it clears flag 0x400 and writes the buffers out, if not it sets the flag and returns B9FB. No caller found. [high]
- **`0xFFF79885`** `volume_probe_identity` (`sub_FFF79885`) — Reads label and serial of a device that need not be mounted, using the file system type named by the caller; returns 0 on success or a negative error. It compares nothing. No caller found. [high]
- **`0xFFF798F3`** `buffers_export_failed` (`sub_FFF798F3`) — Walks one buffer list and hands idle buffers whose write failed (flag 0x800; also merely changed ones if option bit 2 is set), optionally filtered by device (`R3 >= 0`) and block (`R4 != -1`), to the caller, each with a 20-byte header of device, block, kind, shift, base and size. Option bit 0 adds the contents, bit 1 drops the buffer afterwards. The last argument collects the space needed; returns the bytes actually written. [high]
- **`0xFFF799CF`** `fs_get_failed_buffers` (`sub_FFF799CF`) — Locked front end of the export: option 0x10 selects the FAT buffers, 0x20 the data buffers (neither gives B9EA), and bit 1 (drop) automatically forces bit 0 (include contents). Returns the bytes written or B9EA; meant for saving data after a card error; no caller found. [high]
- **`0xFFF79A57`** `fs_unsupported_call` (`sub_FFF79A57`) — Returns only B9E7, "not supported". Which call it stands for cannot be seen, because nothing refers to it. [high]

### Unix-like file calls, first part

- **`0xFFF79A5C`** `file_chmod` (`sub_FFF79A5C`) — Reads the attributes of a path, replaces the mode word and writes them back. Unused. [high]
- **`0xFFF79A7C`** `file_utimes` (`sub_FFF79A7C`) — Sets access and write time of a path from two {seconds, microseconds} pairs; the microseconds are ignored. Unused. [high]
- **`0xFFF79AA1`** `file_stat` (`sub_FFF79AA1`) — Converts the attribute record to the layout of a Unix `struct stat`: file, folder and link bits 0x8000, 0x4000 and 0xA000 in the mode, link count 1, owner and group 0. Unused. [high]

### SD card watch

- **`0xFFF79AF7`** `sd_card_init_and_info` (`sub_FFF79AF7`) — Starts the card in slot 0 and fetches its data to 0x2BF4. Returns 0, or -1 if either step fails. [high]
- **`0xFFF79B1D`** `sd_volume_mount_control` (`sub_FFF79B1D`) — Mounts (R2 = 0) or unmounts (R2 = 1) the card as `C:` (any other R2 just returns the `volume_info_by_device` result). Mounting starts the card with one repeat, selects read-only for a locked card, accepts a volume that was not closed cleanly on a second try and creates the Icom folders. Unmounting is forced if refused and clears the card data. The result is kept in 0x17A4. [high]
- **`0xFFF79C21`** `sd_watch_init` (`sub_FFF79C21`) — Start values of the card watch: no card known, 4 polls until accepted, no check requested. [high]
- **`0xFFF79C3D`** `sd_watch_poll` (`sub_FFF79C3D`) — One poll of the card contact, takes no arguments (hardcodes `sd0`), called by task 5. A new card must be seen on 4 polls before it is mounted; on an input/output error (B9FF) it resets 0x88EE to 0, closes the driver and unmounts so the card is tried again. A removed card is closed and unmounted at once. A check request makes it forget a card that is present but not mounted. [high]
- **`0xFFF79CE3`** `sd_watch_request_recheck` (`sub_FFF79CE3`) — Sets the flag 0x1327B, which the next poll of the watch reads. Called by the card state code 0xFFF64B25. [high]
- **`0xFFF79CED`** `sd_card_is_inserted` (`sub_FFF79CED`) — Asks the driver for the card contact of slot 0 and returns it as a byte. [high]

### Block driver and dispatch

- **`0xFFF79CFD`** `sd_blk_open` (`sub_FFF79CFD`) — Open function of the driver table. Starts the card, accepts only unit 0, reads sector 0 into a stack buffer and returns first sector, size and the sector shift 9 of the volume, as listed above. Errors: B9FD if the card does not start, unit is not 0 or there is no usable first partition; B9FF if reading sector 0 fails. [high]
- **`0xFFF79DAC`** `sd_blk_close` (`sub_FFF79DAC`) — Close function of the driver table; there is nothing to do, it returns 0. [high]
- **`0xFFF79DAF`** `sd_blk_read` (`sub_FFF79DAF`) — Read function of the driver table: tests that the card is present, calls `sd_read_sectors` and returns the number of sectors, or B9FF. [high]
- **`0xFFF79DEA`** `sd_blk_write` (`sub_FFF79DEA`) — Write function of the driver table; same frame as the read function around `sd_write_sectors`. [high]
- **`0xFFF79E25`** `sd_is_write_protected` (`sub_FFF79E25`) — Returns the write-protect byte 0x2BF5 from the card data. [high]
- **`0xFFF79E2E`** `blkdev_driver_for` (`sub_FFF79E2E`) — Finds the driver table for a device number. Only class 0 (`sd`) exists, everything else gives 0. [high]
- **`0xFFF79E51`** `blkdev_open` (`sub_FFF79E51`) — Opens a device through its driver and copies four words to the caller: handle, first sector, size, sector shift. Used by the format code 0xFFF76841. [high]
- **`0xFFF79EA8`** `blkdev_close` (`sub_FFF79EA8`) — Closes a device through its driver table, B9FA for an unknown class and B9E7 if the driver has no close function. [high]
- **`0xFFF79ECF`** `blkdev_read` (`sub_FFF79ECF`) — Passes a sector read to the driver of the device. No caller found: the file system core reads through the driver table itself. [high]
- **`0xFFF79F05`** `blkdev_write` (`sub_FFF79F05`) — Counterpart of `blkdev_read` for writing sectors, equally without a caller. [high]
- **`0xFFF79F3B`** `blkdev_ioctl` (`sub_FFF79F3B`) — Sends a control request to a driver (B9FA for an unknown class, B9EA on copy failure). The code holds the data size in the low 16 bits and copy-in and copy-out marks in bits 30 and 31. More than 0x80 bytes would need allocated memory (B9FC here), and the SD driver has no control function anyway (B9E7). No caller found. [high]
- **`0xFFF79FC9`** `fs_getcwd` (`sub_FFF79FC9`) — Builds the path of the current folder. Climbs with `..`, `../..` and so on, at most 3 levels (a deeper folder gives B9F3), finds the name of each folder by searching its parent for the same file number (long name preferred) and writes the path from the end backwards, with the mount path in front. B9F4 if the buffer is too small. Unused. [high]

### Partition table

- **`0xFFF7A1A1`** `mbr_chs_unpack` (`sub_FFF7A1A1`) — Splits the three packed bytes of a partition entry into head, 6-bit sector and 10-bit cylinder. [high]
- **`0xFFF7A1B8`** `mbr_parse` (`sub_FFF7A1B8`) — Examines sector 0. Returns -1 without the mark 55 AA, 1 if the sector is a FAT boot sector (no partition table), or 0 after decoding the four entries at 0x1BE into partition records. [high]
- **`0xFFF7A265`** `partition_table_read` (`sub_FFF7A265`) — Opens a whole device by name (B9FA if not a `*` whole-card device), reads sector 0 into 0x1327C (B9FF on read error) and returns the four partition records. B9FD if the card has no table, B9F3 if the sector has no valid mark. [high]
- **`0xFFF7A315`** `partition_table_write` (`sub_FFF7A315`) — Writes sector 0 of an unmounted card. With R2 = 0 the caller's four records are used, with 1 it creates one FAT partition over the whole card and selects the type byte from the FAT kind that 0xFFF7644F calculates for the size. B9F5 if the device is mounted. [high]
- **`0xFFF7A7AD`** `mbr_chs_pack` (`sub_FFF7A7AD`) — Packs head, sector and cylinder into the three bytes of a partition entry; reverse of `mbr_chs_unpack`. [high]
- **`0xFFF7A7C5`** `mbr_build` (`sub_FFF7A7C5`) — Checks four partition records (one active entry at most; for non-zero type entries, sector up to 63, cylinder up to 1023, start not after end) and writes them little-endian to 0x1BE of the sector buffer, followed by 55 AA. Returns B9EA without writing if a check fails. [high]

### System layer

- **`0xFFF7A512`** `fs_semaphore_id_for` (`sub_FFF7A512`) — Called by `fs_init` to "create" a semaphore. The operating system has fixed ones, so the name decides: `FS_TK` gives index + 1 (task semaphores), any other name gives 3 (the global one). [high]
- **`0xFFF7A535`** `fs_sem_wait` (`sub_FFF7A535`) — Waits for a file system semaphore with `wai_sem` and changes any error to B9E8. Called at the start of almost every file system function (31 callers). [high]
- **`0xFFF7A54B`** `fs_sem_signal` (`sub_FFF7A54B`) — Gives a file system semaphore back with `sig_sem`; the counterpart in 32 callers. [high]
- **`0xFFF7A551`** `fs_current_task` (`sub_FFF7A551`) — Finds the task that is running by looking for state 0 in the task state table 0x135B1. Returns its number 1 to 15, or 0. [high]
- **`0xFFF7A572`** `copy_from_user` (`sub_FFF7A572`) — Copies R3 bytes into the file system and returns the count. A plain byte copy, since this chip has no separate user memory. [high]
- **`0xFFF7A57D`** `copy_to_user` (`sub_FFF7A57D`) — The outgoing direction: copies result data to the caller's memory and returns the count, with the same instructions. [high]
- **`0xFFF7A588`** `str_copy_bounded` (`sub_FFF7A588`) — Copies a text with a length limit, fills the rest with zeros and always ends it. B9EA if a pointer is 0. [high]
- **`0xFFF7A5B1`** `fs_get_time` (`sub_FFF7A5B1`) — Gets the time stamp for files from `time_from_clock`; returns 0, or -1 if the clock could not be converted. [high]
- **`0xFFF7A5BE`** `fs_char_length` (`sub_FFF7A5BE`) — Jump to `sjis_char_length` (0xFFF71B6A): how many bytes the next character has. [high]
- **`0xFFF7A5C2`** `fs_char_to_unicode` (`sub_FFF7A5C2`) — Jump to `sjis_to_unicode` (0xFFF71B73), used when a long file name is written. [high]
- **`0xFFF7A5C6`** `fs_char_from_unicode` (`sub_FFF7A5C6`) — Jump to `unicode_to_sjis` (0xFFF71CE0), used when a long file name is read. [high]
- **`0xFFF7A5CA`** `fs_hook_none` (`sub_FFF7A5CA`) — Empty hook that returns 0. Ten places in the FAT code call it; what a full system would do there is not visible. [med]
- **`0xFFF7A894`** `fs_malloc_none` (`sub_FFF7A894`) — Memory allocation, not provided in this build: always returns 0. Therefore `dir_open` never succeeds, and blocks over 512 bytes cannot be probed. [high]
- **`0xFFF7A897`** `fs_free_none` (`sub_FFF7A897`) — Counterpart that would free memory: a single return instruction, called from nine places. [high]

### Mounting by default table

- **`0xFFF7A5CD`** `default_mount_find` (`sub_FFF7A5CD`) — Looks up a device name in the default mount table 0xFFF87F58 and returns the entry or 0. [high]
- **`0xFFF7A5F4`** `mount_pre_hook` (`sub_FFF7A5F4`) — Called before a default mount, which goes on only if it returns 0; it always does. [med]
- **`0xFFF7A5F7`** `mount_by_default_table` (`sub_FFF7A5F7`) — Mounts a named device as `fat` with path and flags from the default table. If the volume was not closed cleanly (B9FB) it tries again with flag 2. B9FA for a name that is not in the table. [high]
- **`0xFFF7A63D`** `volume_remount` (`sub_FFF7A63D`) — Forces the volume off whose name is in a volume record (+0xC) and mounts it again by the default table. [high]
- **`0xFFF7A655`** `volume_remount_wrapper` (`sub_FFF7A655`) — Only calls `volume_remount`; it reserves stack that is not used. [high]
- **`0xFFF7A65F`** `volume_request_check` (`sub_FFF7A65F`) — Marks the volume named in a volume record as "check needed" and returns 0 whatever the result. [high]
- **`0xFFF7A668`** `volume_unmount_or_force` (`sub_FFF7A668`) — Unmounts a named device and, if that is refused because it is in use, repeats it with force. [high]
- **`0xFFF7A680`** `volume_control` (`sub_FFF7A680`) — Used by the format job. R2 = 0: mount, or mount again if mounted; 1: mark for a check unless the volume record already shows "check needed"; 2: unmount; other values B9EA. [high]

### Unix-like file calls, folders

- **`0xFFF7A6E3`** `dir_open` (`sub_FFF7A6E3`) — `opendir`: checks that the path is a folder, opens it and asks for 0x84 bytes of memory. The allocator returns 0, so it always closes the handle again and returns 0. Unused. [high]
- **`0xFFF7A73C`** `dir_close` (`sub_FFF7A73C`) — `closedir`: closes the handle in the folder object and frees the object. Unused. [high]
- **`0xFFF7A755`** `dir_read` (`sub_FFF7A755`) — `readdir`: reads one entry with `fs_read_dir_entry` and returns a pointer to {device, type, file number, size, name length, name} inside the folder object, or 0 at the end. Unused. [high]
