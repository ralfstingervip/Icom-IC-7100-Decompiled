# FAT file system (GR-FILE)

This is the part of the GR-FILE package that knows how a FAT volume is laid out on the SD card. It mounts FAT12, FAT16 and FAT32 volumes, follows and changes cluster chains, reads and writes folder entries with long names, and creates, deletes and renames files. The rest of the file system calls it only through the function table 0xFFF87DD0 (see `M17_gr_file_core.md`).

Icom added one thing to the bought-in code: the folder search accepts hints. The jobs that work on the card remember at which position in the parent folder `IC-7100`, `Voice`, `Gps`, `RxLog`, `QsoLog`, `Decode`, `Rtty` and the folder of the day were found, and the search starts there. On a card with thousands of recordings this saves reading the folder from the start for every access.

## How it works

### Mounting (`fat_mount`)

1. Reads the boot sector and unpacks it with field lists into the private block 0x12F93 (big-endian values in RAM, little-endian on the card).
2. Checks sector size, cluster size and the number of FATs, and works out FAT type, first data block and cluster limit.
3. On FAT32 it reads the FSInfo sector and takes the free-cluster count and the hint from it if they are valid.
4. Writes the sector it has just read back to the card. If that fails, the volume becomes read-only.
5. On FAT16 and FAT32 it tests the "closed cleanly" and error bits in FAT entry 1 and clears the first one on the card. A volume that was not closed cleanly gives B9FB; the caller mounts it again with flag 2, which skips the test and counts the free clusters afresh.
6. Counts the free clusters if the count is not known. This reads the whole FAT and stops if the radio is being switched off (0xDAE6).

`fat_unmount` writes the count and hint back and sets the clean bit again.

### Files and clusters

- The file number is the first cluster. An empty file has none, so it uses the index of its **FAT node** (a small record with the position of the folder entry) with bit 31 set. When the first cluster is added, `fat_file_set_first_cluster` changes the number.
- Each open file caches four clusters of its chain, so reading in order does not read the FAT for every block.
- Free clusters come from a ring of up to 16 numbers, which `fat_find_free` fills. New chains are taken as runs of neighbouring clusters if possible.
- Whole blocks go straight between card and caller; only the partial blocks at the ends use the buffer cache.

### Names

- Long names are read and written in the usual way: 13 Unicode characters per entry, last part first, with the checksum of the short name. In RAM they are Shift-JIS.
- A name that does not fit 8.3 gets a short name with a numeric tail (`~1`, `~2`, ...), tried until it is free in the folder.
- Trailing dots and spaces are cut off. The longest name is 128 bytes.

### Search hints (`fat_dir_lookup`)

The hint block (0x38 bytes) comes from the caller, filled by 0xFFF5CDFA:

| Offset | Meaning |
|---|---|
| +0x00 | not 0: skip the folder scan and report not found (B9F3) immediately |
| +0x04 | number for the numeric tail |
| +0x08 | folder position to use for a new entry |
| +0x0C | start position for all other names |
| +0x10 | result: position where the name was found |
| +0x14 / +0x18 / +0x1C | position of `IC-7100` / `Gps` / `Voice` |
| +0x20 / +0x24 | position of the dated folder / its date as BCD year, month, day and letter |
| +0x28 / +0x2C / +0x30 / +0x34 | position of `RxLog` / `QsoLog` / `Decode` / `Rtty` |

Dated folder names are `20yymmdd` or `20yymmdd` plus a letter A to Z.

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| 0x12F93 (0xE8 bytes) | private data of the one FAT volume: +0xB number of FATs, +0xF sectors per cluster, +0x10 bytes per sector, +0x12 reserved sectors, +0x14 root entries, +0x18 heads, +0x1C FSInfo sector, +0x20 FAT sectors, +0x24 all sectors, +0x2C root cluster, +0x32 serial, +0x36 label | 0xFFF730B0, field lists |
| same, continued | +0x4C flags (1 read-only, 8 free count valid), +0x50 cluster limit, +0x54 hint, +0x58 end mark, +0x5C lowest end value, +0x60 bad mark, +0x70 type 1/2/3 = FAT12/16/32, +0x74 to +0x80 shifts, +0x84 cluster bytes, +0x94 start of the FAT in bytes, +0x9C count, +0xA0/+0xA4 read and write index, +0xA8 ring of 16 free clusters | 0xFFF730B0, 0xFFF72823 |
| 0x12C57, 0x12C63 (pointer 0x2BD8) | pool of 17 FAT nodes of 0x30 bytes: +0 device, +4 number, +8 parent folder, +0xC block, +0x10 start and +0x14 end position of the entry, +0x18 cluster cache, +0x28/+0x2C list | 0xFFF71E16, 0xFFF724C0 |
| 0x12BD7, 0x2BD4 | character table for names (bit 0 allowed in 8.3, bit 1 allowed in long names) and its "ready" flag | 0xFFF71DA8 |
| 0xFFF9F638, 0xFFF9F64B | extra characters for 8.3 names, and `+,;=[]` for long names | 0xFFF71DA8 |
| 0xFFF96ED0, 0xFFF96F30, 0xFFF96F5A, 0xFFF96F60, 0xFFF96FAE | field lists: boot sector, FAT12/16 part, FAT32 size, FAT32 part, FSInfo sector. 6 bytes per field: position, length, type, offset in RAM | 0xFFF71E82 |
| 0xDAE6, 0xDAE7 | switch-off request, "count was stopped" | 0xFFF72823 |

## Interfaces

- **Called through** the table 0xFFF87DD0 by the common part. Its rows are listed in `M17_gr_file_core.md`.
- **Uses** the buffer cache and `block_io_direct`, the conversions `sjis_to_unicode` and `unicode_to_sjis` through 0xFFF7A5C2 and 0xFFF7A5C6, and the calendar functions 0xFFF7A9FF and 0xFFF7AB17 (local time, offset 32400 s = Japan time at 0x2C08).
- **Icom helpers** used by the date test: 0xFFF1AF4C, 0xFFF1AE70 and 0xFFF1AEBA.

## Open questions

- `fat_next_dir_entry` divides the 10 ms field of the creation time (0 to 199) by 200 (`div #0C8h` at 0xFFF7413D). The result is always 0, so the odd second of a creation time is lost when an entry is read. 100 would be right; this looks like an error in the library, not in the decompilation.
- `unix_to_fat_time` (0xFFF71FD9) has the matching write-side bug: it computes the 10 ms field from bit 0 of the already-halved FAT time word (`(seconds >> 1) & 1`) times 100 instead of `seconds & 1`, writing 100 for seconds 2, 3, 6, 7, ... rather than odd seconds (`format_root_dir` at 0xFFF762B6 repeats the same bug).
- On unmount, `fat_clean_flag` (0xFFF723E2) checks volume error flag bit 2 at `0x12F93 + 0x4C` to choose between 0 and the no-error bit (`0x4000` / `0x04000000`), then ORs with `0xFFFF` / `0x0FFFFFFF` (which already has that bit set), so the error bit in FAT entry 1 is never cleared.
- Every access uses the one private block 0x12F93, so two FAT volumes at once would not work. The mount table also has only one entry.

## Functions

### Tables, fields and time

- **`0xFFF71DA8`** `fat_name_table_init` (`sub_FFF71DA8`) — Builds the character table 0x12BD7 that tells which characters are allowed in short and long names, and sets the ready flag 0x2BD4. Runs once, on the first mount or name check. [high]
- **`0xFFF71E16`** `fat_node_pool_init` (`sub_FFF71E16`) — Links the 17 FAT nodes into the free list and stores the pool address at 0x2BD8. [high]
- **`0xFFF71E5A`** `fat_module_init` (`sub_FFF71E5A`) — Would run both start functions above, but nobody calls it; mounting does the same when it is needed. [high]
- **`0xFFF71E82`** `disk_field_unpack` (`sub_FFF71E82`) — Copies one field from a disk sector to a RAM record by its description: bytes, 16-bit or 32-bit little-endian. [high]
- **`0xFFF71EE5`** `disk_fields_unpack` (`sub_FFF71EE5`) — Unpacks a whole field list, for example a boot sector, by calling `disk_field_unpack` for each row. [high]
- **`0xFFF71F09`** `disk_fields_pack` (`sub_FFF71F09`) — The reverse way: writes the fields of a RAM record into a disk sector in little-endian order. [high]
- **`0xFFF71F55`** `log2_exact` (`sub_FFF71F55`) — Returns the exponent of a power of two, or -1 if the number is not a power of two. [high]
- **`0xFFF71F74`** `fat_time_to_unix` (`sub_FFF71F74`) — Converts FAT date and optional time words plus extra seconds to seconds since 1970 (00:00:00 if no time pointer is given). An impossible date gives 0. [high]
- **`0xFFF71FD9`** `unix_to_fat_time` (`sub_FFF71FD9`) — Converts seconds since 1970 to FAT date, optional time and 10 ms field; writes zeros if a mount with flag 0x1000 (no extra times) is given. Due to a bug it tests `(seconds >> 1) & 1` instead of `seconds & 1` for the 10 ms field. [high]

### FAT access

- **`0xFFF72066`** `fat_buffer_put` (`sub_FFF72066`) — Gives a buffer back and writes it at once in the write-through modes. If that fails it logs "write failed on block" and returns B9FF. [high]
- **`0xFFF720B5`** `fat_block_get` (`sub_FFF720B5`) — Gets the buffer for a FAT or data block (clamping FAT reads to the end of the FAT area, B9FD on a short read). If the caller holds the same block already it is used again, else the old one is given back first. [high]
- **`0xFFF72119`** `fat_entry_get` (`sub_FFF72119`) — Reads the FAT entry of a cluster for 12, 16 or 32 bits (including 12-bit entries across two blocks; FAT32 entries are read as full 32-bit values without masking the top 4 bits). Returns an error (B9FD if out of range) and writes 0x7FFFFFFF to the output on failure. [high]
- **`0xFFF7220D`** `fat_entry_set_one` (`sub_FFF7220D`) — Writes the entry of a cluster in one copy of the FAT and returns the old value through the caller's pointer (B9FD if out of range). Preserves the neighbouring 4 bits on FAT12 and uses write-through for entry 1, but overwrites all 32 bits on FAT32 without keeping the top 4 bits. [high]
- **`0xFFF72370`** `fat_entry_set` (`sub_FFF72370`) — Writes an entry in all copies of the FAT, or only in the active copy if a FAT32 volume has mirroring switched off. [high]
- **`0xFFF723E2`** `fat_clean_flag` (`sub_FFF723E2`) — Handles the "closed cleanly" bit in FAT entry 1. At mount it checks the fixed low bits (B9FD if bad) and the clean and error bits (B9FB if bad) and marks the volume as in use; at unmount it always writes 0xFFFF or 0x0FFFFFFF (the error-flag check has no effect because of the OR mask). [high]
- **`0xFFF7248E`** `fat_node_alloc` (`sub_FFF7248E`) — Takes a FAT node from the free list, gives it its number (bit 31 + index) and returns 0 if none is left. [high]
- **`0xFFF724AE`** `fat_node_free` (`sub_FFF724AE`) — Puts a FAT node back into the free list. [high]
- **`0xFFF724C0`** `fat_empty_file_number` (`sub_FFF724C0`) — Returns the file number of an empty file: searches the nodes for the same device, folder and entry position, or takes a new node when an output pointer is given. 0x7FFFFFFF means not found or no node is free. [high]
- **`0xFFF72526`** `fat_node_unlink` (`sub_FFF72526`) — Takes a node out of the list of used nodes, without freeing it. [high]

### Cluster chains

- **`0xFFF7254A`** `fat_file_set_first_cluster` (`sub_FFF7254A`) — An empty file gets its first cluster: changes the file number, frees the node number and writes the cluster to the folder entry. [high]
- **`0xFFF725A8`** `fat_file_set_empty` (`sub_FFF725A8`) — The opposite step when a file is cut to length 0: goes back to a node number and writes cluster 0 to the folder entry. [high]
- **`0xFFF72615`** `fat_chain_cache_fill` (`sub_FFF72615`) — Loads the four-cluster cache of a file so that it contains a wanted cluster position, continuing from the end of the cache when advancing or from cluster 0 otherwise. Returns B9FD on a corrupt link or B9FF on a bad-cluster mark. [high]
- **`0xFFF7271A`** `fat_file_cluster` (`sub_FFF7271A`) — Returns the n-th cluster of a file through the cache; 0x7FFFFFFF if the chain is shorter. [high]
- **`0xFFF72771`** `fat_file_block` (`sub_FFF72771`) — Translates a block number inside a file to the block number on the volume, or -1 behind the end. The fixed root folder of FAT12/16 is handled separately. [high]
- **`0xFFF727D7`** `fat_dir_size` (`sub_FFF727D7`) — Works out the size of a folder by following its chain, because folder entries carry no size. [high]
- **`0xFFF72823`** `fat_find_free` (`sub_FFF72823`) — Searches the FAT for free clusters from the hint on and puts up to 16 of them in the ring. At mount it goes through the whole FAT and counts all free clusters; this long pass stops with B9FF and sets 0xDAE7 if the radio is being switched off (0xDAE6). [high]
- **`0xFFF72BE0`** `fat_link_cluster` (`sub_FFF72BE0`) — Appends a new cluster to a chain in one copy of the FAT. Checks that the new cluster was free and the old one held the exact end mark; if not, it puts the old values back across the FAT, logs the problem and returns B9FD. [high]
- **`0xFFF72CBC`** `fat_alloc_clusters` (`sub_FFF72CBC`) — Allocates up to n neighbouring clusters from the ring and links them to a file. Returns how many it got, or B9EF when the card is full. [high]
- **`0xFFF72E49`** `fat_cluster_discard_buffers` (`sub_FFF72E49`) — Throws away the cached blocks of a cluster that is about to be freed, so old data is not written later. [high]
- **`0xFFF72E94`** `fat_free_cluster` (`sub_FFF72E94`) — Frees one cluster and adds it to the ring if there is room; raises the free count. [high]
- **`0xFFF72F1A`** `fat_free_chain_one` (`sub_FFF72F1A`) — Frees a chain from a given cluster on in one copy of the FAT (marking the predecessor as end if given) and stops with a log line at impossible links; on the final FAT copy it also adds freed clusters to the ring, raises the free count and discards their cached buffers. [high]
- **`0xFFF7302B`** `fat_free_chain` (`sub_FFF7302B`) — Frees a chain in all copies of the FAT (or only the active copy if FAT32 mirroring is off) and marks the cluster before it as the new end. Used for delete and shorten. [high]

### Mount, read and write

- **`0xFFF730B0`** `fat_mount` (`sub_FFF730B0`) — Mounts a FAT volume as described above: boot sector, checks, FAT type, FSInfo, write test, clean flag, free clusters. Fills the shifts, block numbers, serial number and label in the mount record. Errors are B9FD for a volume it cannot use and B9FB for one that was not closed cleanly. [high]
- **`0xFFF73486`** `fat_unmount` (`sub_FFF73486`) — Unmount function (table +0x08): on writable mounts without flag 0x8000, writes free count and hint to the FSInfo sector (FAT32), marks the volume as cleanly closed (FAT16/32 without mount flag 8) and clears the private pointer. Errors do not stop a forced unmount (flag 1). [high]
- **`0xFFF7355F`** `fat_direct_run` (`sub_FFF7355F`) — Finds how many blocks of a file follow each other on the card, so they can be moved in one transfer; blocks that are in the cache end the run or are thrown away before a write. [high]
- **`0xFFF73641`** `fat_direct_extend` (`sub_FFF73641`) — Allocates clusters for a direct write behind the end of the file and returns the run of new blocks. [high]
- **`0xFFF736DD`** `fat_direct_io` (`sub_FFF736DD`) — Moves one contiguous run of whole blocks between card and caller without the cache, for read or write. On write it updates size and times and frees any unused newly allocated clusters if the transfer stops short. [high]
- **`0xFFF737F4`** `fat_read` (`sub_FFF737F4`) — Read function of the table (+0x14). One call copies at most one block from the cache, or moves whole blocks with `fat_direct_io` if direct transfer is on; the caller repeats it. Stops at the file size. [high]
- **`0xFFF738C0`** `fat_write` (`sub_FFF738C0`) — Write function (+0x18). One call writes at most one block through the cache, or whole blocks directly. Allocates a cluster when the file grows, sets size and change time, and frees the new cluster again if the write fails. [high]

### Names and folder entries

- **`0xFFF73AF6`** `fat_short_char` (`sub_FFF73AF6`) — Converts one character for a short name: capital letter, or `_` for a character that is not allowed. Reports if it saw a small letter (1) or replaced something (2). [high]
- **`0xFFF73B60`** `fat_name_to_83` (`sub_FFF73B60`) — Writes a name in the 11-character form and tells if this lost nothing (0), only the case (1), or if the name needs a long entry (2). [high]
- **`0xFFF73C46`** `fat_make_short_name` (`sub_FFF73C46`) — Makes the short name for a long one: skips dots and spaces, cuts to 8 + 3 characters. The caller adds the numeric tail. [high]
- **`0xFFF73D10`** `fat_check_long_name` (`sub_FFF73D10`) — Checks each character of a long name, cuts trailing dots and spaces and returns the length, or B9EE for a bad name. [high]
- **`0xFFF73D6D`** `fat_copy_name_field` (`sub_FFF73D6D`) — Copies the base name or extension of a folder entry without the filling spaces and returns the number of characters. [high]
- **`0xFFF73DAD`** `fat_lfn_text` (`sub_FFF73DAD`) — Takes the 13 Unicode characters from one long-name entry, converts them to Shift-JIS and puts them in front of the text collected so far. [high]
- **`0xFFF73E6E`** `fat_short_checksum` (`sub_FFF73E6E`) — Standard checksum over the 11 characters of the short name (rotate right and add), which ties long entries to their short entry. [high]
- **`0xFFF73E8F`** `fat_dir_block_at` (`sub_FFF73E8F`) — Gets the buffer that holds a byte position of a folder and returns how many bytes are valid from there. [high]
- **`0xFFF73EED`** `fat_read_long_name` (`sub_FFF73EED`) — Reads a sequence of long-name entries and joins the text. Checks the order numbers and the attribute of each entry (B9FD if one is wrong) and returns a type 3 record with the name and the checksum stored in the entries. [high]
- **`0xFFF73FA3`** `fat_next_dir_entry` (`sub_FFF73FA3`) — Reads the next entry of a folder into a 0x34-byte record: name, type, first cluster, size, three times, attribute, checksum and position. Skips deleted entries, returns 0 at the end; files ending in EXE, COM, DLL or BAT also get the "execute" right. [high]
- **`0xFFF74196`** `fat_root` (`sub_FFF74196`) — Returns the file record of the root folder (table +0x00) and creates it if it is not in memory. Returns B9F7 if no file record or FAT node is free. [high]
- **`0xFFF7420A`** `fat_dir_lookup` (`sub_FFF7420A`) — Finds a name in a folder (table +0x38). Starts at the hinted position for the Icom folders and the folder of the day, compares long and short names, and returns the locked file record. The position found goes back in the hint block. For create it also reports the first gap that is large enough for the new entries. [high]
- **`0xFFF745AD`** `fat_entry_write_back` (`sub_FFF745AD`) — Writes attribute, times, first cluster and size of an open file to its folder entry. [high]
- **`0xFFF746A5`** `fat_file_sync` (`sub_FFF746A5`) — Table entry +0x10: writes the folder entry if size or times changed; for the root folder it only keeps the times in RAM. When the record is given up it also frees the FAT node. [high]

### Creating, deleting and renaming

- **`0xFFF74720`** `fat_numeric_tail` (`sub_FFF74720`) — Writes `~` and a decimal number as text and returns its length. [high]
- **`0xFFF7476F`** `fat_apply_tail` (`sub_FFF7476F`) — Puts the numeric tail into a short name, shortening the base name without cutting a double-byte character. [high]
- **`0xFFF747FB`** `fat_zero_dir_cluster` (`sub_FFF747FB`) — Fills a new folder cluster with zeros, block by block in reverse order, leaving its first block locked in the caller's buffer and returning the block size. [high]
- **`0xFFF74874`** `fat_dir_extend` (`sub_FFF74874`) — Adds one zeroed cluster to a folder that is full. The fixed root folder of FAT12/16 cannot grow and gives B9EF. [high]
- **`0xFFF748B9`** `fat_dir_modify` (`sub_FFF748B9`) — Changes a range of folder entries that may lie in several blocks: gets each block and calls a given function for the part in it. [high]
- **`0xFFF749E0`** `dir_copy_callback` (`sub_FFF749E0`) — Helper for `fat_dir_modify` that copies prepared entries into the folder block. [high]
- **`0xFFF749EB`** `fat_build_entry` (`sub_FFF749EB`) — Fills one 32-byte short entry with name, attribute, times, first cluster and size. [high]
- **`0xFFF74A9C`** `fat_init_dir` (`sub_FFF74A9C`) — Prepares the first cluster of a new folder with the entries `.` and `..`. [high]
- **`0xFFF74B29`** `fat_set_parent` (`sub_FFF74B29`) — Writes a new parent cluster into the `..` entry of a folder; `fat_write_entries` calls it when a folder is moved. B9FD if the second entry is not `..`. [high]
- **`0xFFF74BA4`** `fat_write_entries` (`sub_FFF74BA4`) — Builds the long-name entries (13 characters each, with order numbers and checksum) and the short entry of a file or folder, and writes them to the folder. For a new folder it first writes the folder's own first cluster, for a rename it takes times and size from the old file. [high]
- **`0xFFF74EB4`** `fat_add_entry` (`sub_FFF74EB4`) — Adds a name to a folder: checks the name, makes a short name with a free numeric tail, looks for a gap, allocates the first cluster for a new folder or a node for an empty file, and writes the entries. Returns B9F6 if the name exists and undoes the allocation after an error. [high]
- **`0xFFF751DB`** `fat_create` (`sub_FFF751DB`) — Create function (table +0x1C) for type 1 file and 2 folder; other types give B9EC. Walks to the parent folder and calls `fat_add_entry`. [high]
- **`0xFFF752B1`** `fat_dir_is_empty` (`sub_FFF752B1`) — Checks that a folder holds only `.` and `..`; anything else gives B9F5. [high]
- **`0xFFF7531A`** `dir_delete_callback` (`sub_FFF7531A`) — Helper for `fat_dir_modify` that marks each 32-byte entry in the range as deleted (0xE5). [high]
- **`0xFFF75337`** `fat_delete_entries` (`sub_FFF75337`) — Marks the short entry of a file and all its long-name entries as deleted. [high]
- **`0xFFF7537F`** `fat_delete` (`sub_FFF7537F`) — Delete function (table +0x20). Refuses `.` and `..`, a folder that is not empty and anything that is still open (B9F5). Then it marks the entries as deleted, frees the cluster chain and throws the file record away. [high]
- **`0xFFF754AE`** `fat_rename` (`sub_FFF754AE`) — Rename and move (table +0x24). Refuses `.`, `..`, the folder itself and open files with B9F5. Adds the new entries with the data of the old file through `fat_add_entry`, then marks the old entries as deleted. [high]
- **`0xFFF755A8`** `fat_get_attributes` (`sub_FFF755A8`) — Copies type, access mode, size, times and attribute from the open file record to the caller's record (table +0x28). [high]
- **`0xFFF755FA`** `fat_set_attributes` (`sub_FFF755FA`) — Takes new access mode, times and attribute into the open file record (table +0x2C) and marks it as changed; the folder entry is written later by `fat_file_sync`. [high]
- **`0xFFF7563D`** `fat_set_length` (`sub_FFF7563D`) — Table entry +0x30: shortens a file to a block number and rest. Refuses folders and read-only volumes with B9F9; a length beyond the present end gives B9F0. Frees the clusters behind the new end; with length 0 the file becomes an empty file again. [high]
- **`0xFFF7572D`** `fat_read_dir` (`sub_FFF7572D`) — Table entry +0x34 for listing a folder: returns the next record and moves the position on (B9ED for a non-folder, B9EA for an unaligned position). A long name comes as its own record (type 3) before the entry it belongs to. For files that are open it uses size and times from memory, for folders it works out the size. [high]
- **`0xFFF758B6`** `fat_volume_info` (`sub_FFF758B6`) — Reads volume label and serial number from the boot sector, at offset 0x2B/0x27 for FAT12/16 or 0x47/0x43 for FAT32 (table +0x3C). Opens and closes the SD driver directly if unmounted, refuses non-SD devices with B9FA and returns 11 on success. [high]
