# Voice WAV files and the two file tasks

The IC-7100 records and plays WAV files on the SD card: QSO recordings (`C:\IC-7100\Voice\20YYMMDD\20YYMMDD_hhmmss.wav`), the DV auto-reply text (`C:\IC-7100\Reply\reply.wav`) and four voice transmit memories (`C:\IC-7100\VoiceTx\voicetx1.wav` to `voicetx4.wav`). This part of the code builds and reads these files. The main loop never waits for the card. It hands numbered jobs to two tasks: task 8 writes, task 9 reads.

The recorder and player logic that uses the jobs is in `M15_voice_recorder_and_player.md`; the SD card state and the folder deletion are in `M15_sd_card_state_and_file_menu.md`. The file system calls below (requests 6-0x1A) belong to the GR-FILE style library described in `M14_file_request_service.md`.

## How it works

### File format

All sound is PCM, 1 channel, 16 bit, 8000 samples/s, 16000 bytes/s. The player accepts nothing else.

| Offset | Bytes | Content |
|---|---|---|
| 0 | 12 | "RIFF", size (corrected at the end), "WAVE" |
| 12 | 24 | "fmt ", 16 bytes format |
| 36 | 8 | "data", size at offset 0x28 (corrected at the end) |
| 44 | n | samples, at most 0x7FFFFF10 bytes |
| 44+n | up to 0xEE | LIST/INFO: ICRD, INAM, ICMT, ISFT |

The LIST chunk of a QSO recording carries the radio data in INAM and ICMT as text with fixed columns; the voice TX file carries the memory name in INAM; the auto-reply file has only date and version. If the card becomes full, the last 0xEE bytes of sound are given up so that the LIST chunk still fits and the file stays valid.

### Information block (0x87 bytes of text)

| Offset | Content | Offset | Content |
|---|---|---|---|
| +00 | frequency (10) | +42 | own altitude (9) |
| +0B | mode (6) | +4C | repeater call (8) |
| +12 | RX or TX | +55 | other station's call (8) |
| +15 | date (10) | +5E | level (5) "S9+10" or "50% " |
| +20 | time (8) | +64 | received position (24) |
| +29 | own position (24) | +7D | received altitude (9) |

### QSO record (48 bytes, binary)

+0 TX flag, +1 level (S index or power 0-255), +2 mode, +3 DATA flag, +4 frequency, +8 own latitude, +C own longitude, +10 own altitude (0x7FFFFFFF = none), +14 repeater call, +1C other call, +24/+28/+2C received latitude, longitude, altitude.

### Write jobs (0x116A9, semaphore 8, task 8)

| Job | Meaning | Handler |
|---|---|---|
| 1 | start file: folders, free space, create, 44-byte header | 0xFFF63E27 |
| 2 | finish file: LIST chunk, sizes, close | 0xFFF63FA0 |
| 3 | finish and start next (never requested) | 0xFFF64029 |
| 4 | write audio block | 0xFFF6408C |
| 5 | free space (never requested) | 0xFFF63CF6 |
| 6 | read folder lists again, mode in 0x11888 | 0xFFF6386A |
| 7 | rename a voice TX memory | 0xFFF641EA |

0x116A9 is the job number while running, 0 when done, or a negative error.

Rescan modes: 1 new day, 2 other folder letter, 3 everything, 4 nothing, 7 RxLog, 8 QsoLog, 9 Decode\Rtty.

### Read jobs (0x116AA, semaphore 12, task 9)

| Job | Meaning | Handler |
|---|---|---|
| 1 | open file, find audio data, go to start position | 0xFFF647EA |
| 4 | close file | 0xFFF64871 |
| 5 | seek (never requested) | 0xFFF648A2 |
| 6 | read block | 0xFFF648E4 |
| 7 | read information of one file | 0xFFF64968 |
| 8 | search next or previous playable file | 0xFFF64771 |
| 9 | close search directory | 0xFFF64753 |

### Error codes

`0xFFF5CE63` maps library errors to: -1 card error, -2 bad file, -4 failed, -5 not found, -6 exists, -7 card full, -8 write-protected, -11 too many files, -12 too many folders, -15 other, -19 other or short read, -20 folder not empty, -21 no more entries.

### Folder and file lists

The folder list (0x7000000, at most 500) and the file list of the day (0x7000FA0, at most 1200) have 8 bytes per entry: place on the card and a date or time key. They are kept sorted, so the present day and an existing file are found by binary search. When a day folder is full a letter A-Z is added to its name.

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| 0x116A9 / 0x116AA | write / read job code and result | 0xFFF63129, 0xFFF645EF |
| 0x116A8 | abort flag for a folder scan | 0xFFF63132, 0xFFF63319 |
| 0x116AB | description of the file being written (0xBB bytes: path, +0x32 text, +0xB9 state, +0xBA finished) | 0xFFF62FAB |
| 0x11A0D | file kind: 0 QSO, 1 auto reply, 2 voice TX | 0xFFF62FAB |
| 0x11888, 0x192C | rescan mode, forced date key | 0xFFF630CD |
| 0x118BE | read state: 0 ready, 1 loading, 2 end | 0xFFF645F8 |
| 0x181C | information block of the found or opened file (0xBC bytes) | 0xFFF628B7, 0xFFF63BCD |
| 0x1934, 0x184C, 0x193C | start, length and present position of the audio data | 0xFFF63BCD, 0xFFF6457D |
| 0x1808, 0x180C, 0x1810 | number of folders, number of files, current folder key (YYMMDD, letter) | table 0xFFF87820 |
| 0x116A7 | folder letter, 0 none, 1-26 = A-Z | 0xFFF633C6 |
| 0x17A8 + n*0x18 | voice TX memory n: state, name (16), seconds (+0x12), position of the directory entry (+0x14) | 0xFFF636E1 |
| 0x1930 | free sectors | 0xFFF63CF6 |
| 0x1191D | shared header buffer, semaphore 10 | 0xFFF6462B |
| 0x11A0B, 0x11A0C | card activity for the busy icon | 0xFFF62817 |
| 0xFFF87820 | table of the addresses above (0x44 bytes per record, only record 0 used) | 0xFFF631D0 |
| 0xFFF878A4 | 16 pointers "S0" to "S9+60" | 0xFFF621BF |

## Interfaces

- Requests come from the recorder and player code (0xFFF66F6B, 0xFFF670A6, 0xFFF67337, 0xFFF67B96, 0xFFF665E6, 0xFFF6760A).
- Task bodies: 0xFFF43090 calls `voice_write_task`, 0xFFF43096 calls `voice_read_task`.
- The log modules at 0xFFF6D88B, 0xFFF6EBFA and 0xFFF6FE16 supply the list buffers for `log_folder_rescan`.
- Merged routines that IDA did not make functions: 0xFFF6224F (altitude text, "------.-m" if unknown) and 0xFFF62270 (loads the received altitude of a record and continues with 0xFFF6224F).

## Open questions

- 0xFFF6276A finds chunks only in the order fmt, data, LIST. A WAV file written by a computer with LIST before data plays, but its name is not shown as a memory name.

*(Resolved: `0x1950` (files) and `0x1954` (folders), counted up to 1,000,000, are written to `0x19D4` = offset `+0x04` of the `0x38`-byte GR-FILE directory hint block (`M17_fat_filesystem.md`), supplying the numeric short-name tail `~N` directly to `fat_make_short_name` so GR-FILE avoids scanning existing entries for 8.3 collisions.)*

## Functions

- **`0xFFF6215A`** `wavinfo_format_calls` (`sub_FFF6215A`) — Converts two 8-character call signs of a QSO record (`r1`) into text of the information block. A call that is all spaces (`0xFFF57A78`) becomes "--------". [high]
- **`0xFFF621A7`** `wavinfo_format_date_only` (`sub_FFF621A7`) — Writes only the date into the information block at +0x15. Used for the auto-reply and voice TX files, which carry no radio data; the other fields stay empty. [high]
- **`0xFFF621B1`** `wavinfo_update_calls` (`sub_FFF621B1`) — Rewrites the repeater call (+0x4C) and the other station's call (+0x55) of the block from record +0x14 and +0x1C, because the received calls are often known only after the recording has started. [high]
- **`0xFFF621BF`** `wavinfo_format_level` (`sub_FFF621BF`) — Makes the 5-character level text. For a transmission the power byte is shown as percent (n*100/255, "nn% "), for a reception the S index 0-15 selects "S0" to "S9+60" from the pointer table at `0xFFF878A4`. [high]
- **`0xFFF6220F`** `wavinfo_update_level` (`sub_FFF6220F`) — Rewrites the level text at block +0x5E from byte +1 of the record; called when the file is finished, so the stored value is the peak of the recording. [high]
- **`0xFFF62218`** `wavinfo_format_position` (`sub_FFF62218`) — Writes a position (latitude and longitude, 24 characters) as text through `0xFFF6200A`. A record without position (0xFF) gives the pattern "--.--.---'- ---.--.---'-". [high]
- **`0xFFF62244`** `wavinfo_update_position` (`sub_FFF62244`) — Rewrites the received position at block +0x64 from record +0x24/+0x28. The code behind it at `0xFFF62270` (merged by IDA) continues with the altitude at +0x7D. [high]
- **`0xFFF62277`** `wavinfo_format_all` (`sub_FFF62277`) — Builds the whole 0x87-byte information text from the 48-byte QSO record and the start time: frequency, mode, RX or TX, date, time, own position and altitude, repeater and station call, level, received position and altitude. Every part has a fixed offset (see "Information block"). [high]
- **`0xFFF622F0`** `wav_build_list_qso` (`sub_FFF622F0`) — Builds the RIFF LIST/INFO chunk of a finished file in the caller's buffer and returns its length. ICRD (date) and ISFT ("IC-7100 Ver1.11") are always written; INAM (70 bytes: "IC-7100 Voice Recorder Data", frequency, mode, RX/TX, date, time) and ICMT (94 bytes: positions, altitudes, calls, level) only when the frequency text is not empty, so not in the auto-reply file. [high]
- **`0xFFF62578`** `wav_build_list_voice_tx` (`sub_FFF62578`) — Builds the LIST/INFO chunk of a voice TX memory file and returns its length (0x68 = 104 bytes). The date comes from the date text at 0x116F2, INAM is "IC-7100 Voice TX Data " plus the 16-character memory name, and ISFT is "IC-7100 Ver1.11". [high]
- **`0xFFF62664`** `le16_read` (`sub_FFF62664`) — Reads and returns a 16-bit little-endian number from any byte address. WAV files are little-endian while the RX610 runs big-endian. [high]
- **`0xFFF6266F`** `le32_read` (`sub_FFF6266F`) — Reads and returns a 32-bit little-endian number from any byte address; used for the RIFF, fmt and data sizes. [high]
- **`0xFFF62688`** `wav_check_format` (`sub_FFF62688`) — Checks the 16 bytes of a "fmt " chunk: PCM, 1 channel, 8000 samples/s, 16000 bytes/s, block size 2, 16 bits. Returns 1 only when all six fields fit, so files from other programs play only in this one format. [high]
- **`0xFFF626F8`** `wav_find_chunk` (`sub_FFF626F8`) — Walks through the RIFF chunks of an open file from `*offset`, reading each 8-byte chunk header from the card (`0xFFF643E3`), comparing the 4-character identifier and jumping by the chunk size, until the limit is reached (`*offset` becomes 0). On success it writes the position of the size field (chunk start + 4, so the data begin 4 bytes later) and chunk size to its output pointer and returns the chunk size, else 0. [high]
- **`0xFFF6276A`** `wav_locate_chunk` (`sub_FFF6276A`) — Finds one chunk of an open file, reading the chunk headers from the card, and returns true if found (false otherwise). Without a limit from the caller (argument 4 = 0) the limit is the RIFF size plus 8; the search always looks for "fmt " first (kind 0), then "data" (kind 1), then "LIST" (kind 2), so chunks in another order are not found. [high]
- **`0xFFF62817`** `voice_fs_wait` (`sub_FFF62817`) — Waits until a file system request of the two voice tasks is finished (polls `0xFFF5FAC8`). It counts itself in 0x11A0B and sets 0x11A0C for the SD busy icon. The error goes through `fs_error_map` (`0xFFF5CE63`); the letter 'F' or 'D' chooses between "too many files" (-11) and "too many folders" (-12). [high]
- **`0xFFF62870`** `voice_file_close` (`sub_FFF62870`) — Closes a file handle (GR-FILE request 0x10) and waits for the result. [high]
- **`0xFFF62879`** `voice_dir_open` (`sub_FFF62879`) — Opens a directory (request 6), waits and returns 0 on success or a negative mapped error code. The stored position of the folder's entry in its parent directory is passed as a hint in the block at 0x1A08 (+0xC), so the search for the name starts there. [high]
- **`0xFFF628A3`** `voice_dir_close` (`sub_FFF628A3`) — Closes a directory handle (request 7) and waits for the result. [high]
- **`0xFFF628AD`** `voice_dir_read_entry` (`sub_FFF628AD`) — Reads the next directory entry (request 9) into the caller's buffer and waits for the result. [high]
- **`0xFFF628B7`** `voice_store_found_file` (`sub_FFF628B7`) — Fills the file information block 0x181C for a found file: size at +0x18, two 8-byte time stamps at +0x1C and +0x24, and copies the name to 0x118A9 and 0x11822. [high]
- **`0xFFF628F9`** `voice_search_previous` (`sub_FFF628F9`) — Looks for the next playable file at a smaller list index. For each index it reads the directory entry at the stored position; an entry of type 3 (long name) needs a second read at 0x191C to get the normal entry. A file counts only if the name is shorter than 20 characters and `0xFFF6462B` accepts its format; its index is then written to the caller. If no file is found down to index 0, or on an error, the start index is restored and nothing is written; if the start index is already 0 nothing is searched and 0 is written. The return value is always 1. [high]
- **`0xFFF62B00`** `voice_search_next` (`sub_FFF62B00`) — Same search as `0xFFF628F9` with rising index. It can also search for one given name, starting at the index returned by `0xFFF6B630`; the result tells if a playable file was found. [high]
- **`0xFFF62D95`** `voice_fs_busy` (`sub_FFF62D95`) — Returns nonzero while a file request of the two voice tasks is running (0x11A0B) or if one has run since the last clear (0x11A0C). The SD state machine uses it for the busy display. [high]
- **`0xFFF62DA8`** `voice_fs_busy_clear` (`sub_FFF62DA8`) — Clears both card activity flags 0x11A0B and 0x11A0C after they have been seen. [high]
- **`0xFFF62DB2`** `voice_file_create` (`sub_FFF62DB2`) — Creates or opens the file for a recording, returning 0 on success or a negative mapped error code. The auto-reply and voice TX files have fixed names: an existing one is made writable and truncated. A new QSO file is refused with -11 at 1200 files (or if counter 0x1950 is outside 0..999999), gets a free directory place (`0xFFF651DE`), is created, inserted into the sorted file list (key = time from the name), and counted. If a file of this time already exists, it is made writable and overwritten. [high]
- **`0xFFF62F32`** `voice_file_write` (`sub_FFF62F32`) — Writes a block to a file (request 0x12), waits and returns 0 on success or a negative mapped error code; the length is given by value. [high]
- **`0xFFF62F42`** `voice_file_write_count` (`sub_FFF62F42`) — Same as `0xFFF62F32` (returning 0 or a negative mapped error code), but the length is given by address and receives the number of bytes really written, which reveals a full card. [high]
- **`0xFFF62F5B`** `voice_file_write_at` (`sub_FFF62F5B`) — Moves to an absolute position, writes there, and returns 0 on success or a negative mapped error code. Used at the end of a recording to correct the RIFF and data sizes in the header. [high]
- **`0xFFF62F91`** `wav_put_riff` (`sub_FFF62F91`) — Copies the constant first 12 bytes "RIFF" + size + "WAVE" into the header buffer. [high]
- **`0xFFF62F9E`** `wav_put_data_header` (`sub_FFF62F9E`) — Copies the constant 8 bytes "data" + size into the header buffer. [high]
- **`0xFFF62FAB`** `voice_job_start_file` (`sub_FFF62FAB`) — Hands job 1 (start file) to the voice write task: copies the 0xBB-byte file description to 0x116AB together with the folder names and the file kind (0 QSO, 1 reply, 2 voice TX), sets 0x116A9 = 1 and signals semaphore 8. [high]
- **`0xFFF63047`** `voice_job_finish` (`sub_FFF63047`) — Hands job 2 (finish file) to the write task after copying the updated information text, so that the final calls, level and position get into the LIST chunk. [high]
- **`0xFFF6306C`** `voice_job_write` (`sub_FFF6306C`) — Hands job 4 (write audio) to the write task; buffer address and length go to 0x1924 and 0x1928. [high]
- **`0xFFF6308B`** `voice_job_next_file` (`sub_FFF6308B`) — Hands job 3 (finish this file and start the next) to the write task. It has no caller; the recorder uses two separate jobs instead. [high]
- **`0xFFF630B5`** `voice_job_free_space` (`sub_FFF630B5`) — Hands job 5 (measure free space) to the write task. It has no caller in this firmware. [high]
- **`0xFFF630C4`** `voice_free_sectors_get` (`sub_FFF630C4`) — Returns the number of free sectors 0x1930 that job 5 or a file start measured. It has no caller. [high]
- **`0xFFF630CD`** `voice_job_rescan` (`sub_FFF630CD`) — Hands job 6 (read the folder lists again) to the write task with the mode in 0x11888 and, if not 0, a forced folder date key in 0x192C. [high]
- **`0xFFF630F5`** `voice_job_rename_tx_memory` (`sub_FFF630F5`) — Hands job 7 to the write task: memory number to 0x11A0E and the new 16-character name to 0x11A0F. [high]
- **`0xFFF63129`** `voice_job_status` (`sub_FFF63129`) — Returns 0x116A9 as a signed number: positive while a job is running, 0 when finished, negative error code after a failure. This is the usual "may I give the next job" test and is called from most parts of the recorder. [high]
- **`0xFFF63132`** `voice_rescan_abort` (`sub_FFF63132`) — Sets the abort flag 0x116A8 if job 6 is running, so a long folder scan stops early. It has no caller in this firmware. [high]
- **`0xFFF63147`** `file_list_insert_sorted` (`sub_FFF63147`) — Inserts an 8-byte entry {place, date key} into a sorted list: binary search by key, moves the following entries up one place and returns the index. When the list is at its maximum size (argument 5, 16 bits on the stack) the last entry falls out. [high]
- **`0xFFF631D0`** `voice_find_today_folder` (`sub_FFF631D0`) — Finds today's folder in the folder list. The date comes from the clock or from the forced key 0x192C; the binary search ignores the letter, then the last letter used that day is chosen. Gives back through its pointers whether a folder exists (also 1 when the list has not been counted yet), the date key and the folder name. [high]
- **`0xFFF632BA`** `voice_open_root` (`sub_FFF632BA`) — Opens the directory `C:\IC-7100\Voice` for reading. If it does not exist, folder and file count become 0 and the current folder key becomes 0xFFFFFFFF; any other error sets the file error flag 0x11A27. [high]
- **`0xFFF63319`** `voice_read_folder_list` (`sub_FFF63319`) — Reads all subfolders of Voice with one bulk request (8) into the list at 0x7000000 (at most 500), closes the directory, sorts the list and stores the totals (0x14BC, 0x14C0) and the folder count (0x1428). The result is dropped when the abort flag 0x116A8 is set, and an error sets 0x11A27. [high]
- **`0xFFF633C6`** `voice_build_day_folder_path` (`sub_FFF633C6`) — Adds the folder letter to the date key, builds the full path of the day folder, for example `C:\IC-7100\Voice\20260131B`, and makes this key the current folder (0x1810). [high]
- **`0xFFF63429`** `voice_open_day_folder` (`sub_FFF63429`) — Opens the day folder. If it exists the position of its entry in the Voice directory goes to 0x143C and the flag 0x116A4 is set; if not, file count, letter, number counter and name are reset; other errors set 0x11A27. [high]
- **`0xFFF634B1`** `voice_read_file_list` (`sub_FFF634B1`) — Reads all file entries of the day folder with one bulk request into the list at 0x7000FA0 (at most 1200), closes the directory, sorts by time, stores the folder name at 0x11609 and returns 0 on success or a negative mapped error code. [high]
- **`0xFFF63559`** `voice_reset_day_folder` (`sub_FFF63559`) — Marks the day folder as not existing yet: file count 0, exists flag 0, letter none, file number counter 1 and empty name. The folder is then created with the first recording. [high]
- **`0xFFF6357E`** `log_folder_rescan` (`sub_FFF6357E`) — Reads one log folder again: 0 = RxLog, 1 = QsoLog, 2 = Decode\Rtty. First resets the list of the log module, then opens the folder, lists the files with request 8 (Rtty with two passes for two file types), closes it and lets the module sort. An error other than "not found" sets 0x11A27. [high]
- **`0xFFF636E1`** `voice_tx_memories_scan` (`sub_FFF636E1`) — Opens `voicetx1.wav` to `voicetx4.wav` and fills the four 0x18-byte entries at 0x17A8: state (0 no file, 1 with name, 2 valid but without our INAM text, 3 wrong format), the name behind "IC-7100 Voice TX Data", the length in seconds (at most 90) and the position of the directory entry. [high]
- **`0xFFF6386A`** `voice_rescan_job` (`sub_FFF6386A`) — Body of job 6. Mode 1 is a new day, 2 a changed folder letter, 3 a complete scan after inserting a card (voice folders, three log folders, voice TX memories), 7, 8 and 9 one log folder each. Clears the "scan needed" flag 0x11A26 at the end. [high]
- **`0xFFF639A5`** `voice_file_begin` (`sub_FFF639A5`) — Prepares the file for a new recording and returns 0 on success or a negative mapped error code. For a QSO file it searches the file list for the same time to decide between a new file and overwriting; then it creates the file and writes the 44-byte WAV header (RIFF, fmt, data). For a voice TX memory the state in the table becomes 1. [high]
- **`0xFFF63AAA`** `voice_file_end` (`sub_FFF63AAA`) — Completes a WAV file: appends the LIST chunk (after a short write it goes back and overwrites the last audio with it, state 2 = card full), writes the correct sizes at offsets 4 and 0x28 and closes the file. A QSO file is added to the folder's byte count, a voice TX memory gets its new length in seconds. [high]
- **`0xFFF63BCD`** `voice_open_for_play` (`sub_FFF63BCD`) — Opens a file for playing by list index, or by a fixed path (voice TX, auto reply), checks the format and finds the audio data. The start goes to 0x1934 and the length, limited to the requested maximum, to 0x184C. For list files the information text is read too; otherwise the text is filled with spaces. The 0xBC-byte block is copied to the caller. [high]
- **`0xFFF63CF6`** `card_free_space_check` (`sub_FFF63CF6`) — Asks the file system for the volume information, checks that the volume is "sd0a" and stores the free sectors in 0x1930. Returns 0 on success, -4 if the request fails, -5 if the volume name is not "sd0a", or a negative mapped error code from `voice_fs_wait`; callers treat fewer than 2 sectors as a full card. [high]
- **`0xFFF63D4F`** `voice_write_task` (`sub_FFF63D4F`) — Endless body of task 8. Waits for semaphore 8, runs the job number in 0x116A9 (1-7) and stores the result there. All writing of voice files happens here, so the main loop never waits for the card. [high]
- **`0xFFF63E27`** `job_start_file` (`sub_FFF63E27`) — Job 1. For a QSO recording it refuses with -12 when no further folder can be made, lets `voice_folder_prepare` (`0xFFF5E4A0`) create the folders, and corrects the path when that changed the folder letter. It then checks the free space (-7 below 2 sectors) and creates the file with `0xFFF639A5`. [high]
- **`0xFFF63FA0`** `job_finish_file` (`sub_FFF63FA0`) — Job 2. Completes the current file with `0xFFF63AAA`, closes the two running searches for free directory places and sets the finished flag (+0xBA) in the requester's file structure. [high]
- **`0xFFF64029`** `job_finish_and_next` (`sub_FFF64029`) — Job 3. Completes the current file and starts the next from the second description (0x1818/0x11766). Unused, because job 3 is never requested. [high]
- **`0xFFF6408C`** `job_write_data` (`sub_FFF6408C`) — Job 4. Writes one audio block and counts the bytes. At 0x7FFFFF10 bytes the file state becomes 1 (maximum size); a short write means a full card: the position goes back 0xEE bytes to leave room for the LIST chunk and the state becomes 2. After each block it also runs one step of the search for free directory places (`0xFFF652BD`). [high]
- **`0xFFF64167`** `job_end` (`sub_FFF64167`) — Common end of the write jobs. After an error it closes the file and the directory searches and sets the finished flag; in all cases it publishes 0 or the error code in 0x116A9. [high]
- **`0xFFF641EA`** `job_rename_voice_tx` (`sub_FFF641EA`) — Job 7. Opens the voice TX file for reading and writing (after removing a read-only mark if needed), cuts off the old LIST chunk, appends a new one with the changed name and the present date, corrects the RIFF size and updates the memory table. [high]
- **`0xFFF6438C`** `voice_file_open_at` (`sub_FFF6438C`) — Opens a file for reading, with the position of its directory entry as a hint (+0xC of the block at 0x1A08) so the search for the name starts there, and waits for the result. [high]
- **`0xFFF643B8`** `voice_file_read_count` (`sub_FFF643B8`) — Reads up to `*length` bytes (request 0x11) and returns the number really read in the same variable. [high]
- **`0xFFF643D1`** `voice_file_seek` (`sub_FFF643D1`) — Moves the file to an absolute position (request 0x13, origin fixed to 0 = start) and waits for the result. [high]
- **`0xFFF643E3`** `voice_file_read_at` (`sub_FFF643E3`) — Moves to a position and reads a fixed number of bytes; fewer bytes than wanted are reported as error -19. [high]
- **`0xFFF64428`** `voice_read_close_search` (`sub_FFF64428`) — Hands job 9 to the voice read task, which closes the directory left open by a file search. [high]
- **`0xFFF64437`** `voice_read_search` (`sub_FFF64437`) — Hands job 8 (search a playable file) to the read task. The arguments are the path, the folder list index (0x887E), the address of the start and result index and the direction (0x11887, 1 = upward); the start is moved back by one so that the given file itself is tested first. [high]
- **`0xFFF64495`** `voice_read_open` (`sub_FFF64495`) — Hands job 1 (open file) to the read task with the path, the file index (0xFFFF = use the path as it is), start position, maximum length and the address of the 0xBC-byte information block to fill. Sets the read state 0x118BE to 1 (loading). [high]
- **`0xFFF64542`** `voice_read_close` (`sub_FFF64542`) — Hands job 4 (close the playing file) to the read task by setting 0x116AA = 4 and signalling semaphore 12. [high]
- **`0xFFF64551`** `voice_read_block` (`sub_FFF64551`) — Hands job 6 (read audio) to the read task, only while the file is open and ready (0x118BE = 0). The length variable holds the wanted length and is replaced by the length really read. [high]
- **`0xFFF6457D`** `voice_clamp_position` (`sub_FFF6457D`) — Limits a relative distance from the present play position to the range of the audio data and returns it as a file offset. Without audio data the result is the start of the data. [high]
- **`0xFFF645B6`** `voice_read_seek_rel` (`sub_FFF645B6`) — Hands job 5 (move by a relative distance) to the read task. It has no caller; the player closes and opens the file again instead. [high]
- **`0xFFF645D0`** `voice_read_rewind` (`sub_FFF645D0`) — Hands job 5 with the start of the audio data as target. It also has no caller in this firmware. [high]
- **`0xFFF645EF`** `voice_read_job_status` (`sub_FFF645EF`) — Returns 0x116AA as a signed number: positive while a read job runs, 0 when finished, negative after an error. [high]
- **`0xFFF645F8`** `voice_read_state` (`sub_FFF645F8`) — Returns 0x118BE: 0 file ready, 1 loading, 2 end of the audio data or closed. [high]
- **`0xFFF64601`** `voice_read_file_info` (`sub_FFF64601`) — Hands job 7 to the read task: read only the information text of the file with the given path into the given block. Used by the player page for a file that is not being played. [high]
- **`0xFFF6462B`** `wav_has_valid_format` (`sub_FFF6462B`) — Finds the "fmt " chunk of an open file, reads at most 0xEE bytes of it into the shared buffer 0x1191D (protected by semaphore 10) and tests the format with `0xFFF62688`. Returns 1 if valid, 0 if missing or invalid (or the low byte of a non-zero read error). Used for every file before it is played or listed. [high]
- **`0xFFF64684`** `wav_find_data` (`sub_FFF64684`) — Finds the "data" chunk of an open file by calling `0xFFF6276A` with kind 1; returns true if found, false otherwise. [high]
- **`0xFFF64697`** `voice_get_data_start` (`sub_FFF64697`) — Stores the file offset of the audio data (0x1934) in the caller's variable and returns the present play position. The player uses both to make the first read end on an 8192-byte boundary. [high]
- **`0xFFF646A8`** `voice_read_task` (`sub_FFF646A8`) — Endless body of task 9. Waits for semaphore 12 and runs the read job in 0x116AA (1 open, 4 close, 5 seek, 6 read, 7 information, 8 search, 9 close directory). [high]
- **`0xFFF64753`** `rjob_close_search` (`sub_FFF64753`) — Read job 9: closes the search directory if 0x11886 says that one is open. [high]
- **`0xFFF64771`** `rjob_search` (`sub_FFF64771`) — Read job 8: opens the wanted folder if no search directory is open, runs the search upward (0x11887 = 1, `0xFFF62B00`) or downward (`0xFFF628F9`), and passes the found index or 0xFFFF to the requester. [high]
- **`0xFFF647EA`** `rjob_open` (`sub_FFF647EA`) — Read job 1: opens the file with `0xFFF63BCD`, turns a negative start position into a distance from the end, moves to the start and sets the state to ready. [high]
- **`0xFFF64871`** `rjob_close` (`sub_FFF64871`) — Read job 4: closes the playing file and sets the read state to 2 (closed). [high]
- **`0xFFF648A2`** `rjob_seek` (`sub_FFF648A2`) — Read job 5: moves the file to the target position prepared by the requester and sets the state to ready. [high]
- **`0xFFF648E4`** `rjob_read` (`sub_FFF648E4`) — Read job 6: reads the next block and limits it to the end of the audio data, so that the LIST chunk is never played. At the end of the data or after a short read the state becomes 2. [high]
- **`0xFFF64968`** `rjob_file_info` (`sub_FFF64968`) — Read job 7: opens the file, reads its information text with `0xFFF61CBE` into the caller's block and closes it. If the file cannot be opened the block is marked as finished without data. [high]
- **`0xFFF649B2`** `rjob_end` (`sub_FFF649B2`) — Common end of the read jobs. After an error it closes the file and the search directory and sets the state to 2; in all cases it publishes 0 or the error in 0x116AA. [high]
