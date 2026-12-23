# SD card state, folder deletion, notices and setting file menu

This part watches the SD card, collects error notices, deletes folders step by step and runs the first jobs of the SD card menu (list of setting files, checks before saving, card information). `sd_modules_poll` (0xFFF64DFE) is the central pass: the main loop calls it once per turn and it calls all users of the card in a fixed order.

It also contains the functions that make file names from the clock and a small cache that finds free places in directories, so that creating a file does not need a search through a long folder.

## How it works

### Card state

| 0x11A24 | Meaning |
|---|---|
| 0 | no card (or 0xDAE7 forces "no card") |
| 1 | card found, mounting (0x17A4 = 0) |
| 2 | mounted with error: not formatted (0x17A4 < 0) |
| 3 | ready, access running |
| 4 | ready |

0x11A20 is the shown state; it keeps "busy" for 300 ms after the last access. 0x11A23 holds the icon: bits 7-6 icon phase (0 none, 1 on, 2 off phase), bit 5 blinking, bit 4 busy hold, bit 3 unmounted by the user.

### Folder deletion (0xFFF65462, state 0x11A29)

IDA did not make a function at 0xFFF65462; the parts at 0xFFF65480 and 0xFFF654BE are pieces of it. The jump table is at 0xFFF9FC10.

| State | Address | Action |
|---|---|---|
| 0 | FFF6577D | idle |
| 1 | FFF65480 | post "delete folder"; go to 3 if only the subfolders shall go |
| 2 | FFF654BE | wait: done -> 0, or after a subfolder back to the top folder -> 1; "not empty" -> 3; other error -> 9 |
| 3 | FFF65523 | open the directory |
| 4 | FFF6554A | wait for it, prepare the entry buffer |
| 5 | FFF6556B | read one entry |
| 6 | FFF6558C | file -> 7; subfolder: add its name to the path -> 9; long-name entry: remember its place and read on; no more entries -> 9 |
| 7 | FFF65698 | delete the file |
| 8 | FFF656D4 | wait, then next entry -> 5 |
| 9 | FFF65727 | close the directory |
| 10 | FFF65741 | wait: finished or error -> 0, else -> 1 |

After each step the job lock is released, so other jobs can run between two files. Switching the radio off pauses the machine (0x11ABC) and then ends it (0x11ABD).

### Notices (table 0xFFF878E4: flag address, message id)

| No. | Message | No. | Message |
|---|---|---|---|
| 0 | 32 SD Card was removed | 8 | 3A RX history log full |
| 1 | 33 SD error, recording stopped (34 auto reply, 35 voice TX) | 9 | 3F recorder off, card locked |
| 2 | 36 (no text known) | 10 | 40 (no text known) |
| 3 | 37 QSO log error | 11 | 41 QSO log, card locked |
| 4 | 39 RX history log error | 12 | 42 RX history log, card locked |
| 5 | 30 recorder off, card full | 13 | 43 RTTY log error |
| 6 | 31 (no text known) | 14 | 44 RTTY log full |
| 7 | 38 QSO log full | 15 | 45 RTTY log, card locked |

One notice is shown at a time, never during transmission or over another window. When it is closed the next one follows.

### Free directory places (0x3C bytes, 0x1958 day folder, 0x1994 Voice folder)

+0 four gaps {position, length}, +20 write index, +21 read index, +24 append position, +28 scan position, +2C state (0 open, 1 scan, 2 close, 3 idle), +30 directory handle, +34 position of the folder's own entry in its parent directory (search hint), +38/+39 bytes needed without/with folder letter. Positions are bytes in the directory; one entry has 32 bytes and a long name needs more than one.

### Setting file jobs (job code 0x11C58)

List: 2E -> 01 (folders) -> 27 -> 02 (count) -> 28 -> 03 (names of one page) -> 0. Save: 0A -> 0B (free space, at least 0x23A sectors) -> 26 -> 0C (file exists?) -> question 1F, 21 or 22 -> 25 (save). The table 0xFFF9CFC1 gives two bits per job code: bit 7 "job active", bit 6 "must not be interrupted".

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| 0x11A24, 0x11A20, 0x11A23 | card state, shown state, icon bits | 0xFFF64B25 |
| 0x17A4 | mount result (0 pending, >0 good, <0 wrong format) | 0xFFF64B25 |
| 0x11A26 | full scan needed after a card change | 0xFFF64B25, 0xFFF6386A |
| 0x11ABE-0x11ACD | 16 notice flags | table 0xFFF878E4 |
| 0x11ACF, 0x36F0 | transmitting or CW break-in pause, its timer (1 ms) | 0xFFF6515E |
| 0x11A2C, 0x11A68 | top path and present path of a deletion | 0xFFF65780 |
| 0x11AB8, 0x11AB9 | only subfolders, only files | 0xFFF65780 |
| 0x11A2A, 0x11A2B | inside a subfolder, error | 0xFFF654BE |
| 0x11C58 | job code of the SD card menu | 0xFFF69080, 0xFFF691DF |
| 0x11C59 | typed or selected file name | 0xFFF69080 |
| 0x1360 + n*0x30 | four visible file rows | 0xFFF691DF |
| 0x1420, 0x1424 | free sectors, total sectors | 0xFFF68E05 |
| 0xDAE6 | radio is switching off (set by both shutdown functions) | 0xFFF1CC36, 0xFFF29139 |

## Interfaces

- `sd_modules_poll` is called by the normal main loop, the clone main loop, `storage_shutdown` and `power_down_and_reset`.
- File system jobs are posted through the client functions of `M14_sd_card_jobs.md`: lock 0xFFF5CFC9, unlock 0xFFF5CFDB, poll 0xFFF5E27D.
- Callbacks: 0xFFF6587F is given to `msg_notice` in 0xFFF65898; 0xFFF68F3A, 0xFFF68F71, 0xFFF68F7F and 0xFFF68FB6 to `msg_ask` in 0xFFF69080; 0xFFF69000, 0xFFF69067 and again 0xFFF68F71 to `msg_ask` in 0xFFF6AE00. No data table points to any function of this range.
- Merged routines: 0xFFF6599C (clears all notice flags, called by `request_restart`), 0xFFF68FED (sets 0x11C57 = 1 and job 6: enter a new file name), 0xFFF69019 (0x11C57 = 0, copies the selected name, job 0A).

## Open questions

*(Resolved: Port 5 bit 5 (`0x8C045` b5) is the active-low SD card-detect switch (`0xFFF703DB`, `M17_sd_card_block_driver.md`; write-protect is P56, b6). Notices 2, 6 and 10 (`0x36`, `0x31`, `0x40` in ROM table `0xFFF7DEDC`) are all class-1 CLOSE entries with message byte `0xFF` = intentionally blank / no text in the Controller.)*

## Functions

- **`0xFFF64A05`** `voice_files_init` (`sub_FFF64A05`) — Start-up of the voice file code, called by `session_init`: clears both job codes, the audio queues, the file and folder counters (0xFFFFFFFF = not read yet), the current folder key and the four voice TX memory states. [high]
- **`0xFFF64AAD`** `day_folder_slots_init` (`sub_FFF64AAD`) — Resets the search for free directory places of the day folder (0x1958): next append position 0x40 (behind "." and ".."), state idle, 0x60 bytes per file name. Also sets the file number counter 0x1950 to 1. [high]
- **`0xFFF64ADB`** `voice_folder_slots_init` (`sub_FFF64ADB`) — Same reset for the Voice folder (0x1994), with 0x20 bytes for a name without letter and 0x40 with letter. Also sets the folder number counter 0x1954 to 1. [high]
- **`0xFFF64B09`** `day_folder_slots_ptr` (`sub_FFF64B09`) — Returns 0x1958, the free-place structure of the day folder, to the file system jobs. [high]
- **`0xFFF64B10`** `voice_folder_slots_ptr` (`sub_FFF64B10`) — Returns 0x1994, the free-place structure of the folder `C:\IC-7100\Voice`. [high]
- **`0xFFF64B17`** `file_number_counter_ptr` (`sub_FFF64B17`) — Returns 0x1950, the number that the next created recording gets in the file argument block (limit 1,000,000). [high]
- **`0xFFF64B1E`** `folder_number_counter_ptr` (`sub_FFF64B1E`) — Returns 0x1954, the same kind of number for the next created day folder. [high]
- **`0xFFF64B25`** `sd_card_state_update` (`sub_FFF64B25`) — State machine of the SD card, first step of every pass. It combines card detection (`0xFFF79CED`), the mount result 0x17A4 and three "file system was used" flags into the state 0x11A24 (0 none, 1 mounting, 2 not formatted, 3 busy, 4 ready). The shown state 0x11A20 stays on busy for 300 ms after the last access. The same function blinks the SD icon (bits 7-6 of 0x11A23; the phase changes about every 330 ms, or 750 ms for a card that is not formatted, so a full blink takes twice as long) and, when the card goes away, stops playback and requests a new folder scan. [high]
- **`0xFFF64D38`** `sd_modules_init` (`sub_FFF64D38`) — Start of the SD card part: card state none, all notices deleted (some only with argument 0), then the init functions of recorder, player, auto reply and the log modules, and a request for a full folder scan (0x11A26 = 1). [high]
- **`0xFFF64DFE`** `sd_modules_poll` (`sub_FFF64DFE`) — One pass of everything that uses the SD card, called from the normal and the clone main loop. Order: card state, notices, voice TX, auto reply, CW break-in hold, PTT auto recording, recorder, player, restart of a requested recording, GPS log, history logs, RTTY log, folder deletion. The two shutdown functions call it in a loop until all files are closed. [high]
- **`0xFFF64E34`** `make_name_datetime12` (`sub_FFF64E34`) — Writes "\YYMMDDhhmmss" from the recorder clock copy. It has no caller, so this name form is not used. [high]
- **`0xFFF64E63`** `make_day_folder_name` (`sub_FFF64E63`) — Writes "\20YYMMDD" from a BCD date and adds the letter A-Z if the folder number is not 0. [high]
- **`0xFFF64E96`** `make_name_datetime` (`sub_FFF64E96`) — Writes "\20YYMMDD_hhmmss" from the clock copy; no caller, the logs use the next function instead. [high]
- **`0xFFF64ED7`** `make_log_name_and_time` (`sub_FFF64ED7`) — Writes "\20YYMMDD_hhmmss" and also the same time in binary form (second, minute, hour, day, month, year). Used by the RX history, QSO and RTTY logs (not the GPS log) for the file name and the time stamp. [high]
- **`0xFFF64F4E`** `make_voice_path_tail` (`sub_FFF64F4E`) — Builds "\20YYMMDD[letter]\20YYMMDD_hhmmss" from a binary date: day folder plus file name of a recording. ".wav" is added by the caller. [high]
- **`0xFFF6502F`** `is_datetime_name` (`sub_FFF6502F`) — Tests if a name has the form of 8 digits, "_" and 6 digits. It has no caller in this firmware. [high]
- **`0xFFF6505E`** `check_setting_file_name` (`sub_FFF6505E`) — Checks a typed name for a setting file, at most 15 characters, with Shift-JIS double-byte characters allowed. Returns 0 if it contains one of `\ / : ; * ? " < > |` or only spaces, otherwise 1. [high]
- **`0xFFF650D7`** `is_current_day_folder` (`sub_FFF650D7`) — Compares a path with the folder that is used for recordings now. The delete function and the lists use it to know when the recorder's own lists must be read again. [high]
- **`0xFFF65155`** `tx_or_tail_active` (`sub_FFF65155`) — Returns 0x11ACF: the radio is transmitting, or a CW break-in pause is still bridged. [high]
- **`0xFFF6515E`** `tx_tail_update` (`sub_FFF6515E`) — Sets 0x11ACF while the radio transmits (0xDA85 b4). During CW break-in (`0xDA7E` b5) it also loads 1 ms timer 0x36F0 with `max(0, 280 - 0x2CCC)` ms (BK-IN, `0xC0D5 == 1`) or `max(280, 0x2CCC)` ms (F-BKIN, `0xC0D5 == 2`), holding 0x11ACF true across inter-element pauses so they do not look like reception to the recorder or QSO log. [high]
- **`0xFFF651DE`** `dir_slot_find` (`sub_FFF651DE`) — Returns the byte position in a directory where a new entry fits: the first gap in the 4-entry ring that is large enough, otherwise the end of the directory. Argument 2 selects the size for a name with or without folder letter. [high]
- **`0xFFF6522B`** `dir_slot_take` (`sub_FFF6522B`) — Marks the place found by `0xFFF651DE` as used: shortens the gap or moves the append position, and skips gaps that have become too small. [high]
- **`0xFFF652BD`** `dir_slot_scan_step` (`sub_FFF652BD`) — One step of a slow background search for gaps (deleted entries) in a directory. State 0 opens the folder, 1 reads one entry and stores the distance to the previous one if a new name would fit, 2 closes. Folder kinds: 0 Voice, 1 day folder, 2 Gps, 5 QsoLog, 6 RxLog, 7 Decode\Rtty. Recording jobs call it once per written block. [high]
- **`0xFFF65480`** `folder_delete_start_step` (`sub_FFF65480`) — State 1 of the folder deletion, not a function of its own but part of `0xFFF65462`. If only subfolders shall be deleted it goes to the directory listing, otherwise it takes the job lock and posts the job "delete folder" for the path 0x11A68. [high]
- **`0xFFF654BE`** `folder_delete_wait_steps` (`sub_FFF654BE`) — States 2 to 10 of the deletion in `0xFFF65462`: a folder that is not empty (error -20) is opened and read entry by entry, files are deleted, subfolders are entered, and after closing the folder is tried again. Only state 2 is visible in the C text; the state table is given above. [high]
- **`0xFFF65780`** `folder_delete_begin` (`sub_FFF65780`) — Starts a deletion for a path and the position of its entry in the parent directory (0 = unknown). Flags: "only the subfolders" (0x11AB8) and "only the files" (0x11AB9); the menu jobs use 0/0 for one folder, 1/0 for all folders and 1/1 for all files. [high]
- **`0xFFF6581B`** `folder_delete_status` (`sub_FFF6581B`) — Returns 1 while the deletion runs, 0 when done and -1 when it ended with an error. [high]
- **`0xFFF6583C`** `folder_delete_pause` (`sub_FFF6583C`) — Sets the pause request 0x11ABC when a deletion is running. Used by `power_down_and_reset` so that no new step begins. [high]
- **`0xFFF65851`** `folder_delete_resume` (`sub_FFF65851`) — Clears the pause and the cancel flag. There is no caller; after a pause the radio always switches off. [high]
- **`0xFFF6586A`** `folder_delete_cancel` (`sub_FFF6586A`) — If the deletion is paused, sets 0x11ABD so that the state machine closes its directory and stops. Called by both shutdown functions. [high]
- **`0xFFF6587F`** `sd_notice_closed` (`sub_FFF6587F`) — Callback of the notice window (given to `msg_notice` in `0xFFF65898`): clears the notice that was shown and, if others wait, requests a new check through event 0x10. [high]
- **`0xFFF65898`** `sd_notice_show` (`sub_FFF65898`) — Shows the first waiting notice from the 16-entry table `0xFFF878E4` with a warning beep. It waits while a menu or message is open or the radio transmits. Message 33 (error while recording) is changed to 34 on the auto-reply screen and to 35 on the voice TX record screen. [high]
- **`0xFFF65922`** `sd_notice_poll` (`sub_FFF65922`) — Calls `0xFFF65898` except during a clone transfer over the cable; when a setting file is loaded or saved the notices still appear. [high]
- **`0xFFF6593C`** `sd_notice_set` (`sub_FFF6593C`) — Sets waiting flag `r1` (0-15) through the address in the table at `0xFFF878E4`. The recorder, voice TX, clone and log modules report their errors this way. [high]
- **`0xFFF65953`** `sd_notice_clear` (`sub_FFF65953`) — Clears waiting flag `r1` (0-15) without showing it. [high]
- **`0xFFF6596A`** `sd_notice_clear_by_message` (`sub_FFF6596A`) — Finds the notice that belongs to a message id and clears it; the variants 34 and 35 count as 33. [high]
- **`0xFFF659B1`** `sd_notice_is_set` (`sub_FFF659B1`) — Returns waiting flag `r1`. The PTT auto recording does not start while the notices 1, 5 or 9 are waiting. [high]
- **`0xFFF659C9`** `sd_notice_any` (`sub_FFF659C9`) — Returns 1 if any of the 16 notice flags is set. The routine behind it at `0xFFF6599C` clears all of them and is reached only by `request_restart`. [high]
- **`0xFFF659E5`** `sd_card_is_locked` (`sub_FFF659E5`) — Returns the write-protect state of the card (`0xFFF79E25`, variable 0x2BF5). [high]
- **`0xFFF68C85`** `sd_menu_init` (`sub_FFF68C85`) — Start values of the SD card menu code: job code 0x11C58 = 0 and the "list valid" bits cleared. [high]
- **`0xFFF68CB4`** `sd_job_active` (`sub_FFF68CB4`) — Returns bit 7 of the table `0xFFF9CFC1` for the present job code: a job that blocks other operation, for example loading or saving settings. [high]
- **`0xFFF68CCA`** `sd_job_critical` (`sub_FFF68CCA`) — Returns bit 6 of the same table: a job that must not be interrupted. The CI-V code refuses certain commands during it. [high]
- **`0xFFF68CE0`** `sd_background_file_info` (`sub_FFF68CE0`) — Runs when no menu job is active. It closes the kept directory of a list that was left (job code 3B). On the file list screen 35 it reads the WAV information of the four visible rows one after the other (job code 17, buffers 0x2300 + n*0x94), in the scrolling direction, so the list can show details. [high]
- **`0xFFF68E05`** `sd_info_job` (`sub_FFF68E05`) — Job code 1D for the SD CARD INFO screen 76: copies the free and total size asked for when the screen opens to 0x2550 and 0x2554 for the display. It checks every 5 s and asks again only if a recording file was open or the card was not ready in the meantime (0x2558 b7). Without a card both become 0. [high]
- **`0xFFF68F3A`** `setting_overwrite_yes` (`sub_FFF68F3A`) — YES callback of "Overwrite?" (message 21): closes the name editor, starts job 0x25 (save settings) and shows message 58 "SAVING". [high]
- **`0xFFF68F71`** `setting_save_no` (`sub_FFF68F71`) — NO callback of all questions about saving settings: clears 0x8AC6 and closes the window. Also used for the question about the old format in `0xFFF6AE00`. [high]
- **`0xFFF68F7F`** `setting_save_yes` (`sub_FFF68F7F`) — YES callback of "Save file?" (message 1F), used when no file of that name exists; same action as `0xFFF68F3A`. [high]
- **`0xFFF68FB6`** `setting_overwrite_readonly_yes` (`sub_FFF68FB6`) — YES callback of the question for a read-only file (message 22); same action, the save job itself removes the read-only mark. [high]
- **`0xFFF69000`** `save_old_format_new_file_yes` (`sub_FFF69000`) — YES callback of "Save in old format?" (message 20) for a new file: after the window has closed the merged routine `0xFFF68FED` continues with job code 6. [high]
- **`0xFFF69067`** `save_old_format_overwrite_yes` (`sub_FFF69067`) — YES callback of the same question for an existing file: the routine `0xFFF69019` copies the name of the selected row to 0x11C59 and continues with job code 0x0A. [high]
- **`0xFFF69080`** `setting_save_check_job` (`sub_FFF69080`) — Checks before saving the settings. Job code 0A asks for the free space; below 0x23A sectors it shows message 29 "SD Card is full". Code 26 tests if the file already exists and code 0C asks the matching question: "Save file?" (not found), "Overwrite?" or the read-only question. [high]
- **`0xFFF691DF`** `setting_list_job` (`sub_FFF691DF`) — Builds the file list of the screens SAVE SETTING (72) and LOAD SETTING (73). Codes 2E and 01 make sure the folders exist, 27 and 02 count the files in `C:\IC-7100\Setting`, 28 and 03 read one page of names. On the save screen the first row is the entry for a new file, so one is added to the count and the rows move down. [high]
