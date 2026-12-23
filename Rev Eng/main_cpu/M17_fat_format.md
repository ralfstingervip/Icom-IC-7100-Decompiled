# Formatting an SD card

These functions create an empty FAT file system. They run when the operator chooses Format in the SD Card menu; the file request handler 0xFFF60E76 calls them from task 6 while the menu shows a progress bar.

Small cards (fewer than 4,194,304 sectors, that is under 2 GiB) are laid out by the size tables of the SD standard, with a new partition table. For larger cards the handler prepares the partition itself and calls `fs_format` directly.

## How it works

1. **Layout.** `format_compute` finds the FAT type and cluster size. If no cluster size is given it tries sizes from one sector up to 32 KiB and takes the one that fits the size table. The type follows from the number of clusters: FAT12 up to 0xFE5, FAT16 from 0x1005 to 0xFFE5, FAT32 from 0x10005 (each plus the two reserved numbers). Sizes between the limits are rounded down to the smaller type.
2. **Alignment.** `format_align_data` adds reserved sectors (or reports the shift at +0x30 so the caller can move the partition start when flag bit 1 is set) so that the data area starts on a boundary of the flash blocks.
3. **Two passes.** `fs_format` runs the whole job twice. With the flag 0x2BE0 set, the first pass only counts sectors into 0x2BE4. The second pass writes and updates the progress value 0x2BDC (0 to 255) after each block.
4. **Order of writing.** Boot sector, FSInfo sector (1) and backup boot sector (6) for FAT32, both FATs, root folder with the label entry.

`sd_format_small` uses the partition start and cluster size from the tables, sets partition type 1 (FAT12), 4 (FAT16 below 65,536 sectors) or 6 (FAT16), fills the start and end address in cylinder/head/sector form, writes the partition table with 0xFFF7A315 and then formats the first partition.

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| 0xFFF87E48 | number of sectors from which the next larger cluster size is used, 32 bits per row, 0 = end: 8400 (1 KiB), 32768 (2 KiB), 262144 (4 KiB), 524288 (8 KiB); first row = shift 9 | 0xFFF759B2 |
| 0xFFF87E60 | normal area of an SD card: up to 0x4000 sectors 16 per cluster, boundary 16; 0x20000: 32/32; 0x80000: 32/64; 0x200000: 32/128; above: 64/128 | 0xFFF76841 |
| 0xFFF87E88 | same for the protected area of a card: 0x200: 1/1; 0x800: 2/2; 0x2000: 8/8; 0x200000: 32/32; above: 64/64 | 0xFFF76841 |
| 0xFFF87EB0 | disk geometry by size: 0x1000 sectors 2 heads/16 sectors, 0x8000 2/32, 0x10000 4/32, 0x40000 8/32, 0x80000 16/32, 0xFC000 16/63, 0x1F8000 32/63, 0x3F0000 64/63, above 128/63 | 0xFFF767FF |
| 0x1307B | 512-byte work buffer | 0xFFF75DEC |
| 0x2BDC | progress 0 to 255, read by 0xFFF5FAB7 for the progress bar | 0xFFF75E4E |
| 0x2BE0, 0x2BE4, 0x2BE8 | "count only" flag, sectors to write, sectors written | 0xFFF75E4E, 0xFFF76584 |

Parameter block (0x34 bytes): +0 FAT type (0 = automatic, 1/2/3 = FAT12/16/32), +1 label (11 characters), +0xC sectors per cluster, +0x10 root entries, +0x14 reserved sectors, +0x18 boundary, +0x1C flags (1 no extra times, 2 boundary counts from the start of the card), +0x20 number of clusters + 2, +0x24 sectors per FAT, +0x28 serial number, +0x2C unused sectors, +0x30 shift needed for the boundary.

Geometry block (0x14 bytes): +0 first sector, +4 sectors, +8 sectors per track, +0xA heads, +0xC sector size as shift, +0x10 media byte (0xF8).

## Interfaces

- **Called by:** 0xFFF60E76 (format job), 0xFFF610AE (tests which FAT types are possible) and 0xFFF7A315 (partition table).
- **Calls:** device open and close 0xFFF79E51 and 0xFFF79EA8, the device write function through the handle, `device_is_mounted` to refuse a mounted card.

## Open questions

- The protected-area branch of `sd_format_small` needs a unit number with bit 3 set. The radio uses unit 0, so this branch is probably never taken.
- `format_root_dir` (0xFFF762B6) writes the volume-label creation-time 10 ms byte from bit 0 of the already-halved FAT time word (`(seconds >> 1) & 1`) times 100 instead of `seconds & 1`, repeating the same bug as `unix_to_fat_time`.

## Functions

- **`0xFFF759B2`** `format_default_cluster_shift` (`sub_FFF759B2`) — Returns the shift of the normal cluster size for a number of sectors by the table 0xFFF87E48. It starts at the sector shift `r2` and goes up one step for each row that is not larger than the number of sectors; the loop would allow 15, but the table ends after four rows, so with 512-byte sectors the result is 9 to 13 (8 KiB). [high]
- **`0xFFF759EE`** `format_layout` (`sub_FFF759EE`) — Works out FAT type, sectors per FAT and number of clusters for a given cluster size. Uses 256 root entries for FAT12, 512 for FAT16 and 32 reserved sectors for FAT32 unless the caller gives other values. Returns the type 1 to 3, or 0 if nothing fits. [high]
- **`0xFFF75D3E`** `format_align_data` (`sub_FFF75D3E`) — Moves the start of the data area to a boundary by adding reserved sectors, or only records the needed shift at +0x30 when flag bit 1 is set so the caller can move the partition start, taking away clusters if there is no room. Returns B9EA if not enough clusters remain. [high]
- **`0xFFF75DEC`** `format_io_open` (`sub_FFF75DEC`) — Sets up the record for writing during a format: device functions, device handle, geometry and the cleared work buffer. The buffer size must be a power of two and at least one sector. [high]
- **`0xFFF75E4E`** `format_seek_sector` (`sub_FFF75E4E`) — Returns the place of a sector in the work buffer. If another sector is there it is written first, and the sectors between are written with zeros if asked (B9FF on write error). In the count pass only the counter goes up; in the write pass the progress value is updated. [high]
- **`0xFFF75F63`** `format_flush` (`sub_FFF75F63`) — Writes the last contents of the work buffer (clamping to the partition end, B9FF on write error) and updates the progress, or only counts sectors in the first pass. [high]
- **`0xFFF75FF7`** `format_boot_sector` (`sub_FFF75FF7`) — Fills the boot sector: jump code, OEM name "GR-FILE ", volume data, serial number, label, the text for the FAT type and the end mark 55 AA. [high]
- **`0xFFF76129`** `format_root_clusters` (`sub_FFF76129`) — Returns how many clusters the root folder of a FAT32 volume needs for the wanted number of entries. [high]
- **`0xFFF7614D`** `format_fsinfo` (`sub_FFF7614D`) — Fills the FSInfo sector of FAT32 with its signatures, the free-cluster count and the next free cluster. [high]
- **`0xFFF761A6`** `format_first_fat_sector` (`sub_FFF761A6`) — Writes the first entries of one FAT: media byte, end marks, and for FAT32 the chain of the root folder. [high]
- **`0xFFF762B6`** `format_root_dir` (`sub_FFF762B6`) — Writes an empty root folder and flushes it. If the label is not "NO NAME" its first entry is a volume label with the present date (omitting creation and access times when flag bit 0 at +0x1C is set, and writing the 10 ms byte with the same `(seconds >> 1) & 1` bug as `unix_to_fat_time`). [high]
- **`0xFFF763C8`** `format_write_all` (`sub_FFF763C8`) — One pass over the whole volume in the order boot sector, FSInfo, backup boot sector, two FATs, root folder. Runs once for counting and once for writing. [high]
- **`0xFFF7644F`** `format_compute` (`sub_FFF7644F`) — Completes a parameter block for a volume size. Checks a given cluster size (power of two, at most 32 KiB) or looks for a good one, and calls layout and alignment. Returns B9EA if the wanted FAT type does not fit; also used only to test that. [high]
- **`0xFFF7652E`** `format_check_label` (`sub_FFF7652E`) — Changes small letters in the 11 characters of the volume label to capitals. It is also meant to refuse forbidden characters with B9EA, but the test at 0xFFF76573 checks the list pointer instead of the character found, so nothing is ever refused. [high]
- **`0xFFF76584`** `fs_format` (`sub_FFF76584`) — Formats a partition: gives B9F5 for a mounted device, opens it, computes the layout, takes the clock as serial number and "NO NAME" as label if none is given, then counts and writes in two passes. Returns the FAT type (1 to 3) or an error. [high]
- **`0xFFF767ED`** `sd_cluster_table_find` (`sub_FFF767ED`) — Finds the row of a size table (0xFFF87E60 or 0xFFF87E88) for a number of sectors. [high]
- **`0xFFF767FF`** `sd_geometry_table_find` (`sub_FFF767FF`) — Returns the row of the geometry table 0xFFF87EB0 for the size of the card: the first row whose size is not smaller, or the end row. [high]
- **`0xFFF76815`** `sector_to_chs` (`sub_FFF76815`) — Converts a sector number to the three cylinder/head/sector bytes of a partition table entry with the geometry found before. [high]
- **`0xFFF76841`** `sd_format_small` (`sub_FFF76841`) — Formats a card with fewer than 4,194,304 sectors by the SD size tables: new partition table with one partition, then `fs_format` on it. Returns B9FA for other sector sizes or larger cards, and B9EA for a bad size. [high]
