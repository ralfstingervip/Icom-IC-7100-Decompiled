# SD card pages, voice file lists and the voice player keys

This part drives everything the user can do with files on the SD card: save and load of setting files (`.icf`), the folder and file lists of recorded QSO audio, the voice player, the voice memories for TX and DV auto reply, format, unmount and card information. It covers 0xFFF69424 to 0xFFF6BF7A.

The code runs in the main loop. It never touches the card itself: it puts one request at a time into the interface of the file task (`FFF5Dxxx`/`FFF5Exxx`) and polls the result in later passes. One byte in RAM, 0x11C58, holds the present step. The actions behind the menu rows of screens 0x32 to 0x38 and 0x71 to 0x75 are also here; they are reached only through the menu action table at 0xFFF7FAEC, which is why most of them have no caller in the listing.

The recorder and the player themselves (tasks behind `FFF65FF8`, `FFF662DF`, `FFF661B5`) belong to the part before this one. Here are only the thin commands the screens use.

## How it works

### The file page state 0x11C58

`file_page_task` (0xFFF6A2BA) is called from both main loops (0xFFF28C7C, 0xFFF28FBC) and from the two shutdown routines (0xFFF1CC36, 0xFFF29139). Commands from the user interface have printable values (0x21 to 0x3C), the steps that follow have small values. 0 is idle.

| Command | Steps | Work |
|---|---|---|
| 0x2E `.` | 01, 0x27, 02, 0x28, 03 | list of setting files, count, read one page |
| 0x0A | 0B, 0x26, 0C | save setting: 0x23A free sectors needed, name check, questions |
| 06 | 07, 08, 09 | new setting file: free space, automatic name, screen 0xD0 FILE NAME |
| 0x25 `%` | 0D | write the setting file (`FFF0D83B`) |
| 0x32 `2` | 0E | load the setting file (`FFF0D799`) |
| 0x2B `+` | 0x10, 0x2C, 0x11, 0x2D, 0x12 | folder list of `C:\IC-7100\Voice` |
| 0x2F `/` | 0x14, 0x29, 0x15, 0x2A, 0x16 | file list of one folder |
| (0x22FC b7, 0x228C b7) | 04, 0x13, 0x17 | page reads while scrolling, information of one file |
| 0x30 `0` | 0x18, 0x2D or 0 | leave the file list |
| 0x31 `1` | 05 | leave the setting file list |
| 0x33, 0x34 | 0x1B, 0x1C | format, unmount |
| 0x35 to 0x39 | 0x1E, 0x1F, 0x20, 0x19 | delete file, all files, folder, all folders; recount a folder |
| 0x3A `:` | 0x35 | delete the file that is being played, after the player has stopped |
| 0x21, 0x23 | 0x22, 0x24 | prepare a voice memory folder, delete a voice memory |
| 0x3B `;` | 0x3C, 0x3D | after the list is closed: count the files in the recording folder of today, if another folder was counted last |
| 0x1D | 0 | free and total size for screen 0x76 |

```mermaid
flowchart LR
 UI[screen or menu row] -->|command in 0x11C58| T[file_page_task]
 T -->|lock 0x1168B, request 0x11621| F[file task FFF5Dxxx]
 F -->|0 done, -1 failed, else busy| T
 T -->|count, page of 4 names| S[screen redraw 0xD5AB b4]
 T -->|error bit| E[SD error messages FFF6593C]
```

Lists are read four names at a time. Directory positions already seen are kept in external RAM at 0x07000000, so scrolling back does not start at the beginning of the directory. The file list reads the information of the four files of the page ahead into four slots at 0x2300.

If the card disappears, `card_lost_leave_pages` (0xFFF6A105) closes the page and goes back to screen 0x71, 0x0D, 0x32 or 0x33, and sets error bit 0.

### Menu rows

Each action has a check function and a run function. The check returns 0 when the key is to be handled and writes a beep code (0 none, 1 normal, 2 error, 3 recording starts, 4 recording stops); an error beep alone does not stop the run function, which tests again and shows the reason. Decoded from 0xFFF7FAEC (12 bytes per action: run, check, layout):

| Action | Run / check | Row |
|---|---|---|
| 03, 04 | 6ACDE/6AA19, 6AD1F/6AA4A | Format, Unmount (screen 0x71) |
| 05, 06 | 6AD60/6AA7B, 6ADB0/6AABE | Save Setting, Load Setting |
| 07, 08 | 6AE00/6AB01 | setting file rows, `<<New File>>` (screen 0x72) |
| 09 | 6AE82/6AB41 | file rows (screen 0x73) |
| 0A, 0B | 6AEFD, 6AF24 / 6AB65 | load ALL, load repeater list only (screen 0x74) |
| 0C, 0D, 0E, 0F | 6AF4C, 6AF62, 6AF78, 6AF79 | My Station, REF Adjust, fixed row, `<<Load>>` (screen 0x75) |
| 10 | 6AFB8/6AB71 | `<<REC Start>>` / `<<REC Stop>>` (screen 0x33) |
| 13 | 6B01A/6ABA6 | PLAY FILES |
| 14, 15 | 6B062/6ABEB, 6B0A5/6AC12 | folder rows, file rows (screens 0x34, 0x35) |
| 16, 17 | 6B12D, 6B167 / 6AC8C | T1 to T4, DV Auto Reply record page |

### Entry chunks that the listing hides

IDA merged these real entry points into other functions:

- 0xFFF6BB32: entry of screen 0x76 SD CARD INFO (clears 0x2550/0x2554, then continues into `card_info_request`); called from `file_page_enter`.
- 0xFFF6BB56: start of the voice player from `screen_enter_voice_player` (0xFFF3B1A8): copies the selected file name to 0x22B6, marks it as last played and continues into `player_start_file`.
- 0xFFF6BDEE: row filter of quick menu 0x0D, reached from 0xFFF37C81: returns 0 (show) for items 0x78 and 0x79, else 1.
- 0xFFF6BE66: a branch to `player_recorder_stop`, used by `file_page_leave`.

## Key data

| Address | Meaning |
|---|---|
| 0x11C58 | file page state (table above) |
| 0x11C59, 0x11C83, 0x11CB8 | edited file name, full path, path of the folder whose files were counted last |
| 0x11C46, 0x11C57 | voice memory number, 1 = new file name |
| 0x210C, 0x2110 | number of folders, number of files (-1 unknown) |
| 0x2284, 0x2286 / 0x2288, 0x228A | selected folder and its page / selected file and its page |
| 0x228D, 0x22A1, 0x22B6 | base path, folder name (21), file name (21) |
| 0x22CC, 0x22E1, 0x22F6 | folder and file played last, its index (0xFFFF not found) |
| 0x22CB | b7 directory list open, b6 close it |
| 0x1360, 0x1153A | page of four file entries (0x30 each) and four folder entries (0x1E each) |
| 0x2300 | four file information slots of 0x94 bytes |
| 0x2118, 0x21A4, 0x21A8, 0x2230 | voice memory header (0x90), its length in seconds, copies for the information window |
| 0x1AB9 | player state: 0 stop, 1 play, 2 pause, 3 seek, 4 change file |
| 0x8880, 0x8894, 0x88A9, 0x88BE | path, folder and file being played, file count |
| 0x11A24, 0x11A23 b3 | card state (0 none, 1 mounting, 2 wrong format, 3 busy, 4 ready), unmounted by the user |
| 0x8AC0 to 0x8AC6 | load options: 0 all, 1 selection, 2 repeater list; My Station; REF adjust; question state; keep SKIP; progress window |
| 0xC42E, 0xC42F | check boxes My Station and REF Adjust |
| 0xC3E3, 0x11AD4 | QSO recorder switched on, recorder active |
| 0x07000000, 0x07003520 | external RAM: directory positions, setting files (0x14 bytes each, at most 100) |

## Interfaces

- **Up:** screen enter and leave functions (0xFFF3Bxxx), menu and quick menu actions, question windows (`yes`/`no` functions named by the question table), and the input handler 0xFFF1E125, which waits while `list_pages_idle` returns 0.
- **Down:** request functions of the file task (`FFF5DC0C` make list, `FFF5DEEE` file page, `FFF5DD10` count, `FFF5DF48` delete, `FFF5E064` format, `FFF5E079` unmount, `FFF5E085` free space), result poll `FFF5E27D`, lock `FFF5CFC9`/`FFF5CFDB`.
- **Side:** setting file code `FFF0D799`/`FFF0D83B`, player and recorder commands, error bits `FFF6593C(n)`/`FFF65953(n)`, call sign name search `FFF4F790`.
- Files used: `C:\IC-7100\Setting\*.icf`, `C:\IC-7100\Voice\<folder>\*.wav`, `C:\IC-7100\VoiceTx\voicetxN.wav`, `C:\IC-7100\Reply\reply.wav`.

## Open questions

- 0xFFF6B7D2 and 0xFFF6B7D3 are single return instructions without a user; probably empty bodies of functions left out of this model.

*(Resolved: `0xFFF68C85` (`sd_menu_init`) is not a reader of `0x11CB7` — it only clears `0x11CB7 = 0`. Across the entire firmware, `0x11CB7` is set in `recording_prepare` (`0xFFF6BF5C`), cleared in `0xFFF68C85` and unused `0xFFF6BF49`, and never read anywhere; `0xFFF6BF53` is an unused getter.)*

## Functions

- **`0xFFF69424`** `voice_file_list_steps` (`sub_FFF69424`) — Takes the current state, handles states 2F, 14, 29, 15, 2A and 16 of the file list, and returns the updated state 0x11C58. Closes the old directory list, counts the files of folder 0x11C83 while looking for the file played last, reads a page of four names into 0x1360 and sets the current name 0x22B6. If counting the folder or reading the page of names fails it shows notice 0x2D with an error beep and closes the page; on player screen 0x36 it starts the next file, paused, or leaves the screen when the folder is empty. [high]
- **`0xFFF697B6`** `voice_folder_list_steps` (`sub_FFF697B6`) — Takes the current state, handles states 2B, 10, 2C, 11, 2D, 12 and 13, and returns the updated state 0x11C58: builds the folder list of `C:\IC-7100\Voice`, puts the count in 0x210C, moves the cursor to the folder played last and reads the page of four folder names into 0x1153A. [high]
- **`0xFFF699BB`** `voice_file_delete_steps` (`sub_FFF699BB`) — Takes the current state, carries out deleting in the lists, and returns the updated state 0x11C58. State 35/1E deletes the file 0x11C83 (voice or setting file, with the known directory position) and forgets the last-played mark if it was that file; state 36/1F deletes all files of a folder (`FFF65780`). Afterwards the list is counted again. [high]
- **`0xFFF69C7D`** `player_delete_file_request` (`sub_FFF69C7D`) — Quick menu "delete" on the player screen: when no other file work runs, stops the player, clears the file-loaded bit 0x11AD8 b7 and sets state 0x3A. Returns 0 when accepted, 1 when busy. [high]
- **`0xFFF69CA2`** `player_delete_when_stopped` (`sub_FFF69CA2`) — State 0x3A: waits until the player is idle (`FFF661CF`), copies path, folder and file name of the played file (0x8880, 0x8894, 0x1AD8) to the list variables, takes its index, lowers the file count 0x88BE and starts the normal delete. [high]
- **`0xFFF69D19`** `list_page_and_info_steps` (`sub_FFF69D19`) — Takes the current state and returns the updated state 0x11C58. Finishes states 17 (information of one file read into slot 0x22FD; a failed read marks the file as not playable) and 04 (page read by scrolling; on page 0 of screen 0x72 the names move down one row for `<<New File>>`). When idle it starts the next wanted read from 0x22FC b7 or 0x228C b7. [high]
- **`0xFFF69EFF`** `new_setting_file_steps` (`sub_FFF69EFF`) — Takes the current state, handles states 06 to 09, and returns the updated state 0x11C58: checks that more than 0x239 sectors are free (else notice 0x29), lets the file task make a file name in 0x11C59 and opens the name edit screen 0xD0. If no name can be made, notice 0x27. [high]
- **`0xFFF69FD6`** `list_close_wait_step` (`sub_FFF69FD6`) — Takes the current state and returns the updated state 0x11C58. State 0x3B: waits for the end of the closing request, then goes to 0x3C (count the files in the folder of today) when the folder counted last (0x11CB8) is not that of today, else to idle. [high]
- **`0xFFF6A016`** `voice_memory_file_steps` (`sub_FFF6A016`) — Takes the current state, handles states 21 to 24 of the voice memory pages, and returns the updated state 0x11C58. 21/22 prepare the folder `VoiceTx` (screen 0x38) or `Reply` (screen 0x3C) and read the header of the file; 23/24 delete `voicetxN.wav` (number from 0x11C46 on screen 0x38, from the cursor on 0x37) or `reply.wav` and read the header again. [high]
- **`0xFFF6A105`** `card_lost_leave_pages` (`sub_FFF6A105`) — When file work is idle and `card_status` is 0, leaves all pages that need the card: setting file pages (0x72 to 0x76, 0xD0) go back to screen 0x71 unless a setting file is being loaded, 0x71 is reopened only when message 0x2B, 0x2C or 0x56 is open, screens 0x0E, 0x0F, 0x37 to 0x39 to 0x0D, 0x34 to 0x36 to 0x33 and 0x3C to 0x32. Error bit 0 is set so that the message appears. [high]
- **`0xFFF6A226`** `icf_progress_window` (`sub_FFF6A226`) — Shows the windows of a setting transfer by its state `FFF0C17D`: 2 loading (0x59, or 0x57 after the question state 0x8AC3 fell to 0), 3 saving (0x58), 5 ended (0x24 or 0x25), 4 ended (0x1E or 0x1D), the choice depending on clone flags. [high]
- **`0xFFF6A2BA`** `file_page_task` (`sub_FFF6A2BA`) — Main dispatcher of state 0x11C58, run in every main loop pass and during shutdown. Calls all step functions and handles leaving lists, folder delete, recount, format, unmount, setting save and load itself; also polls the end of a voice memory recording (0x11CB6). [high]
- **`0xFFF6A929`** `format_yes` (`sub_FFF6A929`) — YES of question 0x2B: sets state 0x33, calls `FFF5D62F` and opens window 0x56 on top. Returns 4 (keep the window). [high]
- **`0xFFF6A94B`** `unmount_yes` (`sub_FFF6A94B`) — YES of question 0x2C: sets state 0x34 so that the card is unmounted. Returns 2 (close). [high]
- **`0xFFF6A95A`** `stop_recording_yes` (`sub_FFF6A95A`) — YES of question 0x23 (recording is active): stops the recorder, clears 0xC3E3 and opens screen 0x73 or 0x72 according to the cursor row 0x3420. Returns 2 (close). [high]
- **`0xFFF6A985`** `load_file_yes` (`sub_FFF6A985`) — Last YES before loading a setting file: state 0x32, progress flag 0x8AC6 = 1, writes beep code 1 via its pointer argument and opens window 0x59 on the screen. Returns 4 (keep the window). [high]
- **`0xFFF6A9A6`** `load_question_prepare` (`sub_FFF6A9A6`) — Clears the window counter 0x2C30, sets 0x8AC3 and 0x8AC5 to 1, opens the final load question with `load_file_yes` (0x1C when the reference adjustment is loaded too (0x8AC2), else 0x1B) and returns 1 (normal beep code). [high]
- **`0xFFF6A9DF`** `keep_skip_yes` (`sub_FFF6A9DF`) — YES of the question "keep SKIP settings": sets 0x8AC4 = 1, goes on with the load question, writes beep code 1 via its pointer argument and returns 4 (keep the window). [high]
- **`0xFFF6A9F6`** `keep_skip_no` (`sub_FFF6A9F6`) — NO of the same question: clears 0x8AC4, goes on with the load question and returns 4, unless the window was dismissed without an answer (`FFF10F1C`); then loading is cancelled and it returns 2 (close). [high]
- **`0xFFF6AA19`** `format_check` (`sub_FFF6AA19`) — Beep for row Format: error beep when the card state forbids it (mask 0x0D), while recorder or a log is switched on, or while a DV auto reply or voice transmission runs; else normal beep. The run function refuses with the reason. [high]
- **`0xFFF6AA4A`** `unmount_check` (`sub_FFF6AA4A`) — Beep for row Unmount: the same activity test as for Format, but a wrongly formatted or write-protected card may be unmounted (mask 0x0C). [high]
- **`0xFFF6AA7B`** `save_setting_check` (`sub_FFF6AA7B`) — Beep for row Save Setting: error beep while recording, during a DV auto reply or voice transmission and when the card cannot be written (mask 0x0E). The run function still offers question 0x23 while recording. [high]
- **`0xFFF6AABE`** `load_setting_check` (`sub_FFF6AABE`) — Beep for row Load Setting; a copy of the Save Setting check that asks for the card mask of action 6, which has the same value. [high]
- **`0xFFF6AB01`** `save_row_check` (`sub_FFF6AB01`) — Beep for the rows on screen 0x72: none while the list is busy, error for a write-protected card or when `<<New File>>` is chosen with more than 100 files, else normal. [high]
- **`0xFFF6AB41`** `load_row_check` (`sub_FFF6AB41`) — Beep for the file rows on screen 0x73: error when there is no file, none while the list is busy, else normal. [high]
- **`0xFFF6AB65`** `allow_normal_beep` (`sub_FFF6AB65`) — Check function that always allows the action with a normal beep; used by all rows of screens 0x74 and 0x75 except the fixed one. [high]
- **`0xFFF6AB6B`** `allow_error_beep` (`sub_FFF6AB6B`) — Check function of the fixed row on screen 0x75: lets the empty action run but with an error beep, so the box cannot be changed. [high]
- **`0xFFF6AB71`** `rec_start_stop_check` (`sub_FFF6AB71`) — Beep for the REC row and the quick menu: 3 when recording will start, 4 when it will stop, 2 (error) when no usable card is present. [high]
- **`0xFFF6ABA6`** `play_files_check` (`sub_FFF6ABA6`) — Beep for row PLAY FILES: error while recording or without a usable card, none while other file work runs, else normal. [high]
- **`0xFFF6ABEB`** `folder_row_check` (`sub_FFF6ABEB`) — Beep for a folder row on screen 0x34: normal when at least one folder exists, else error. [high]
- **`0xFFF6AC12`** `file_row_check` (`sub_FFF6AC12`) — Check of a file row on screen 0x35. Returns 1 (ignore the key) while transmitting; error beep for a file that cannot be played or an empty list, no beep while its information is not loaded yet. [high]
- **`0xFFF6AC8C`** `voice_record_page_check` (`sub_FFF6AC8C`) — Check of the rows T1 to T4 and DV Auto Reply: returns 1 while transmitting, while file work runs, or without a usable card (the reason is shown); error beep while the QSO recorder runs. Also called by `page_check_dv_auto_reply` (0xFFF3C5CB). [high]
- **`0xFFF6ACDE`** `format_run` (`sub_FFF6ACDE`) — Row Format: shows the reason when the card state forbids it, window 0x5A when recorder or logs are still switched on, else asks question 0x2B with `format_yes`. [high]
- **`0xFFF6AD1F`** `unmount_run` (`sub_FFF6AD1F`) — Row Unmount: works like the Format row but asks question 0x2C with `unmount_yes`. [high]
- **`0xFFF6AD60`** `save_setting_open` (`sub_FFF6AD60`) — Row Save Setting: opens the file list screen 0x72, or question 0x23 first when the recorder runs. [high]
- **`0xFFF6ADB0`** `load_setting_open` (`sub_FFF6ADB0`) — Row Load Setting: opens the file list screen 0x73, or question 0x23 first when the recorder runs. [high]
- **`0xFFF6AE00`** `save_file_row_run` (`sub_FFF6AE00`) — Row action on screen 0x72. Notices 0x3E (locked card) or 0x3B (more than 100 files); with Save Form 0 goes to state 06 for a new file or 0A to overwrite; with an older form asks question 0x20 first. [high]
- **`0xFFF6AE82`** `load_file_row_run` (`sub_FFF6AE82`) — Row action on screen 0x73: copies the chosen name, builds `C:\IC-7100\Setting\<name>` in 0x11C83, leaves the list (state 0x31) and opens screen 0x74. [high]
- **`0xFFF6AEFD`** `load_all_run` (`sub_FFF6AEFD`) — Row ALL on screen 0x74: load option 0x8AC0 = 0 with REF adjust (0x8AC2 = 1), then question 0x1A about the SKIP settings. [high]
- **`0xFFF6AF24`** `load_repeater_list_run` (`sub_FFF6AF24`) — Row "Repeater List only" on screen 0x74: load option 0x8AC0 = 2 without REF adjust, then question 0x1A about the SKIP settings. [high]
- **`0xFFF6AF4C`** `my_station_box_toggle` (`sub_FFF6AF4C`) — Toggles the check box My Station (0xC42E) on screen 0x75. [high]
- **`0xFFF6AF62`** `ref_adjust_box_toggle` (`sub_FFF6AF62`) — Toggles the check box REF Adjust (0xC42F) on screen 0x75. [high]
- **`0xFFF6AF78`** `fixed_row_noop` (`sub_FFF6AF78`) — Empty action of the fixed row on screen 0x75 (that part is always loaded). [high]
- **`0xFFF6AF79`** `load_selected_run` (`sub_FFF6AF79`) — Row `<<Load>>` on screen 0x75: copies both check boxes to 0x8AC1/0x8AC2, sets 0x8AC0 to 1 (all except My Station) when the My Station box is off, else 0, and asks question 0x1A. [high]
- **`0xFFF6AFB8`** `rec_start_stop` (`sub_FFF6AFB8`) — Starts or stops the QSO recorder. Start: card test, `FFF662DF`, error bits 1, 5 and 9 cleared, 0xC3E3 = 1, notice 0x14. Stop: `FFF66250`, 0xC3E3 = 0, notice 0x15. Also used by the quick menu (0xFFF37C62). [high]
- **`0xFFF6B01A`** `play_files_open` (`sub_FFF6B01A`) — Row PLAY FILES: opens the folder list screen 0x34; during recording only notice 0x47 is shown. [high]
- **`0xFFF6B062`** `folder_row_run` (`sub_FFF6B062`) — Folder row on screen 0x34: stores the selected folder and its page (0x2284, 0x2286) and opens the file list screen 0x35. [high]
- **`0xFFF6B0A5`** `file_row_run` (`sub_FFF6B0A5`) — File row on screen 0x35: when the information of the file is loaded, stores the selection and opens player screen 0x36; a file that is not playable gives notice 0x2E. [high]
- **`0xFFF6B12D`** `voice_memory_row_run` (`sub_FFF6B12D`) — Rows T1 to T4 on screen 0x37: stores the row as voice memory number 0x11C46 and opens screen 0x38; notice 0x47 while the QSO recorder runs. [high]
- **`0xFFF6B167`** `auto_reply_page_open` (`sub_FFF6B167`) — Row DV Auto Reply: opens screen 0x3C, or shows notice 0x47 while the QSO recorder runs. [high]
- **`0xFFF6B192`** `list_pages_idle` (`sub_FFF6B192`) — Returns 0 while one of the list screens 0x72, 0x73, 0x34 or 0x35 is still loading, else 1; the input handler 0xFFF1E125 holds keys back until then. [high]
- **`0xFFF6B1BC`** `file_page_leave` (`sub_FFF6B1BC`) — Called when a screen closes. Orders state 31 for the setting file lists, 2F for the folder list and 30 for the file list, but only when file work is idle; on player screen 0x36 stops the player and takes over its file index; on 0x38 and 0x3C stops playing or recording. [high]
- **`0xFFF6B22F`** `file_page_enter` (`sub_FFF6B22F`) — Called by the enter functions of the SD screens (0xFFF3B12E, B164, B1FD, B24C, B265). Clears cursor and counts and orders the list (state 2E for settings, 2B for folders, 2F for files), sets the load options to 0 on 0x74 and 0x75, and starts the size request on 0x76. [high]
- **`0xFFF6B32D`** `list_close_request` (`sub_FFF6B32D`) — Sets 0x22CB b6: the open directory list must be closed at the next opportunity. [high]
- **`0xFFF6B337`** `any_card_function_active` (`sub_FFF6B337`) — Returns 1 when recording runs (0x11AD4) or QSO recorder, QSO log, RX history log or RTTY decode log is switched on. [high]
- **`0xFFF6B365`** `action_card_mask` (`sub_FFF6B365`) — Gives the forbidden card states for a menu action: 0x0D for Format, 0x0C for Unmount, 0x0E for Save, Load and Play, else 0. [high]
- **`0xFFF6B387`** `card_status` (`sub_FFF6B387`) — Returns the card state for the user interface: 0 none or unmounted, 1 mounting, 2 usable, 3 wrong format, 4 write protected. [high]
- **`0xFFF6B3C0`** `card_status_blocks` (`sub_FFF6B3C0`) — Tests `card_status` against a mask (b3 none, b2 mounting, b1 wrong format, b0 protected); returns 1 when the present state is forbidden. [high]
- **`0xFFF6B3F3`** `show_card_reason` (`sub_FFF6B3F3`) — Shows the notice that explains a refused action: 0x10, 0x11, 0x12 or 0x3E according to `card_status`. [high]
- **`0xFFF6B42E`** `folder_list_reset` (`sub_FFF6B42E`) — Sets the folder count to unknown (-1) and the selection to 0; when a path is given, also clears 0x228C and copies the path to 0x228D. [high]
- **`0xFFF6B465`** `file_list_start` (`sub_FFF6B465`) — Orders a new file list (state 0x2F). [high]
- **`0xFFF6B46F`** `folder_count_get` (`sub_FFF6B46F`) — Returns the number of folders 0x210C, limited to 0..0xFFFF. [high]
- **`0xFFF6B488`** `folder_index_get` (`sub_FFF6B488`) — Returns the selected folder index 0x2284. [high]
- **`0xFFF6B491`** `folder_select` (`sub_FFF6B491`) — Stores the folder index and its page (index / 4). [high]
- **`0xFFF6B4A0`** `folder_name_copy` (`sub_FFF6B4A0`) — Copies the name of the open folder (0x22A1), at most n characters, to a buffer and fills the rest with zeros. [high]
- **`0xFFF6B4D7`** `folder_page_request` (`sub_FFF6B4D7`) — Stores a new folder selection and page and sets 0x228C b7 so that the page is read; ignored for an empty list and while the folders are being counted. [high]
- **`0xFFF6B502`** `delete_folder_request` (`sub_FFF6B502`) — Quick menu: copies the folder name and orders state 0x37 (delete the folder with all files); the cursor index is kept. [high]
- **`0xFFF6B52F`** `delete_all_folders_request` (`sub_FFF6B52F`) — Quick menu: orders state 0x38, delete all folders of recorded voice. [high]
- **`0xFFF6B543`** `folder_info_request` (`sub_FFF6B543`) — Folder information (from 0xFFF38E96): copies the folder name to 0x11C59, sets the file count to unknown and orders state 0x39, which counts files and size. [high]
- **`0xFFF6B59B`** `folder_list_usable` (`sub_FFF6B59B`) — Returns 1 when the file state is 0, 0x39 or 0x19, i.e. the folder names are valid. [high]
- **`0xFFF6B5B4`** `file_list_reset` (`sub_FFF6B5B4`) — Prepares a file list: stores the new folder name if one is given, builds the folder path in 0x11C83, clears the voice file header, sets the file count to unknown and the selection to 0. [high]
- **`0xFFF6B617`** `file_count_get` (`sub_FFF6B617`) — Returns the number of files 0x2110 as an unsigned word; unknown counts as 0. [high]
- **`0xFFF6B630`** `file_index_get` (`sub_FFF6B630`) — Returns the selected file index 0x2288. [high]
- **`0xFFF6B639`** `file_select` (`sub_FFF6B639`) — Stores the file index and page, copies its name to 0x22B6, marks it as last played and gives folder and file index to `FFF5EB40`. [high]
- **`0xFFF6B68D`** `file_page_request_and_invalidate` (`sub_FFF6B68D`) — Stores a new file selection and page, sets the read request 0x22FC b7 and marks all four information slots as not loaded; ignored while the files are being counted. [high]
- **`0xFFF6B6E0`** `file_page_request` (`sub_FFF6B6E0`) — The simpler request for the setting file lists: selection, page and 0x22FC b7 without touching the information slots; ignored while they are being counted. [high]
- **`0xFFF6B70A`** `delete_file_request` (`sub_FFF6B70A`) — When idle orders state 0x35 (delete the selected file) and resets the list, but keeps the cursor position. [high]
- **`0xFFF6B739`** `delete_all_files_request` (`sub_FFF6B739`) — When idle orders state 0x36, delete all files of the open folder, and resets the file list. [high]
- **`0xFFF6B750`** `file_info_slot_get` (`sub_FFF6B750`) — Gives the address of information slot n (0x2300 + 0x94 * n) and returns whether it is loaded. [high]
- **`0xFFF6B778`** `file_info_loaded_count` (`sub_FFF6B778`) — Counts and returns how many of the four information slots are loaded (+0x90 b7). [high]
- **`0xFFF6B793`** `file_info_set_loaded` (`sub_FFF6B793`) — Sets or clears the loaded bit of all four information slots. [high]
- **`0xFFF6B7AA`** `file_list_usable` (`sub_FFF6B7AA`) — Returns 1 when the names of the file list are valid: no count, page read or delete is running. [high]
- **`0xFFF6B7CF`** `always_1` (`sub_FFF6B7CF`) — Returns 1; the drawing function 0xFFF2E6C3 uses it as a feature test. [high]
- **`0xFFF6B7D2`** `sd_page_nop_1` (`sub_FFF6B7D2`) — Empty 1-byte stub (`rts`) placed between `always_1` (`0xFFF6B7CF`) and `file_info_popup_prepare` (`0xFFF6B7D4`); no caller or ROM table pointer refers to it. [med]
- **`0xFFF6B7D3`** `sd_page_nop_2` (`sub_FFF6B7D3`) — Second empty 1-byte stub (`rts`) immediately following `sd_page_nop_1`; no caller or ROM table pointer refers to it. [med]
- **`0xFFF6B7D4`** `file_info_popup_prepare` (`sub_FFF6B7D4`) — Prepares the file information window (from 0xFFF38ED3): for the playing file or the selected file with valid information copies it and sets 0xAF7B to 4; otherwise only the directory entry is copied and 0xAF7B is 0. [high]
- **`0xFFF6B843`** `file_info_copy` (`sub_FFF6B843`) — Copies 0x87 bytes of file information (0x1B0C for the playing file, else the slot) to 0x21A8, marks the two names at 0x2260 and 0x2270 as unknown and starts the call sign name search `FFF4F790`. [high]
- **`0xFFF6B8AC`** `file_entry_copy` (`sub_FFF6B8AC`) — Copies the directory entry (0x30 bytes: name, size, date) of the selected or playing file to 0x2230 for the window. [high]
- **`0xFFF6B92F`** `info_caller_copy` (`sub_FFF6B92F`) — Copies the 8 characters of the caller call sign in the file information (0x21F4) for the name search. [high]
- **`0xFFF6B93A`** `info_called_copy` (`sub_FFF6B93A`) — Copies the 8 characters of the called station in the file information (0x21FD) for the name search. [high]
- **`0xFFF6B945`** `path_join` (`sub_FFF6B945`) — Joins path, folder and file name with backslashes into a buffer cleared over the given size (the length is not checked while joining). A null pointer for the folder ends after the path, so the file name is dropped too; a null pointer for the file leaves only the file out. [high]
- **`0xFFF6B9AB`** `played_mark_clear` (`sub_FFF6B9AB`) — Forgets the last-played mark: argument 1 clears only the file, 0 folder and file. [high]
- **`0xFFF6B9D2`** `played_mark_set` (`sub_FFF6B9D2`) — Remembers folder and file as last played (0x22CC, 0x22E1), the file name without `.WAV`. [high]
- **`0xFFF6BA60`** `name_equal_nocase` (`sub_FFF6BA60`) — Compares two names of up to 20 characters without case; 1 when equal. [high]
- **`0xFFF6BA98`** `folder_is_marked` (`sub_FFF6BA98`) — Returns 1 if a folder name is that of the file played last, else 0. [high]
- **`0xFFF6BAA2`** `file_is_marked` (`sub_FFF6BAA2`) — Returns 1 if a file name, without extension, is the file played last in the marked folder, else 0. [high]
- **`0xFFF6BAF9`** `card_info_request` (`sub_FFF6BAF9`) — When file work is idle, requests free and total size (state 0x1D) for the SD CARD INFO screen, restarts timer 0xDA6B and marks the page as busy (0x2558 b6). [high]
- **`0xFFF6BB4A`** `card_info_get` (`sub_FFF6BB4A`) — Returns free and total sector count (0x2550, 0x2554) through two pointers. [high]
- **`0xFFF6BB9D`** `player_start_file` (`sub_FFF6BB9D`) — Copies path, folder and file name to 0x8880, 0x8894 and 0x88A9, stores the file count 0x88BE, rebuilds the folder path in 0x11C83, loads the file and stores its index 0x1AEE. [high]
- **`0xFFF6BC1D`** `player_page_close` (`sub_FFF6BC1D`) — When player screen 0x36 is shown, closes it and stops the player. [high]
- **`0xFFF6BC31`** `playing_name_copy` (`sub_FFF6BC31`) — Copies the name of the playing file without `.WAV` for display. [high]
- **`0xFFF6BC85`** `player_load_file` (`sub_FFF6BC85`) — Marks the file as last played and gives folder path and file index to the player (`FFF65FF8`). [high]
- **`0xFFF6BCC2`** `player_stop` (`sub_FFF6BCC2`) — Jump to the player command "stop" (`FFF661B5`). [high]
- **`0xFFF6BCC6`** `player_play` (`sub_FFF6BCC6`) — Jump to the player command "play" (`FFF660DD`). [high]
- **`0xFFF6BCCA`** `player_pause` (`sub_FFF6BCCA`) — Jump to the player command "pause" (`FFF660C9`). [high]
- **`0xFFF6BCCE`** `skip_time_ms` (`sub_FFF6BCCE`) — Returns the Skip Time setting 0xC3E4 in milliseconds (table 0xFFF87968: 3, 5, 10, 30 s). [high]
- **`0xFFF6BCEC`** `player_skip_back` (`sub_FFF6BCEC`) — Jumps back by the skip time; when playing within the first second of a file that is not the first, changes to the previous file at the skip time before its end. [high]
- **`0xFFF6BD3E`** `player_skip_forward` (`sub_FFF6BD3E`) — Jumps forward by the skip time when a file is loaded. [high]
- **`0xFFF6BD4F`** `player_to_start` (`sub_FFF6BD4F`) — Seeks to position 0 of the present file. [high]
- **`0xFFF6BD59`** `player_next_file` (`sub_FFF6BD59`) — Orders the player to change to the next file of the folder, when a file is loaded and no change is running. [high]
- **`0xFFF6BD78`** `player_to_start_or_previous` (`sub_FFF6BD78`) — For the first file of the folder seeks to the start, otherwise changes to the previous file. [high]
- **`0xFFF6BDA3`** `player_seek_by_dial` (`sub_FFF6BDA3`) — Seeks with the dial: each step is 1/320 of the length of the file, at least one unit, in the direction of the argument. [high]
- **`0xFFF6BDFF`** `player_file_count` (`sub_FFF6BDFF`) — Returns the file count of the playing folder, 0x88BE. [high]
- **`0xFFF6BE08`** `voice_memory_header_read` (`sub_FFF6BE08`) — Reads the header of the voice memory file of this screen (`voicetxN.wav` or `reply.wav`) into 0x2118 (`FFF662B7`). [high]
- **`0xFFF6BE3A`** `voice_memory_page_prepare` (`sub_FFF6BE3A`) — Orders state 0x21, clears the header 0x2118 and the recording flag 0x11CB6; argument 2 also opens screen 0x38. [high]
- **`0xFFF6BE69`** `voice_memory_delete_request` (`sub_FFF6BE69`) — When idle orders state 0x23 (delete the voice memory file), clears the header and returns 1; returns 0 when busy. [high]
- **`0xFFF6BE93`** `voice_memory_status` (`sub_FFF6BE93`) — Returns the state of the voice memory from the first two header bytes: 0 no file (0x2118 = 0), 1 valid, 2 file present but not usable (0x2119 = 0). [high]
- **`0xFFF6BEAA`** `voice_memory_is_playing` (`sub_FFF6BEAA`) — Returns 1 when the player plays while screen 0x38 or 0x3C is shown. [high]
- **`0xFFF6BECB`** `voice_memory_is_recording` (`sub_FFF6BECB`) — Returns 1 when screen 0x38 or 0x3C is shown and a voice memory recording runs (0x11CB6). [high]
- **`0xFFF6BEEC`** `player_recorder_stop` (`sub_FFF6BEEC`) — Ends audio work of the present screen: pauses the player on screen 0x36, stops playing or recording on the voice memory screens. Also called at the start of transmission (0xFFF4184B). [high]
- **`0xFFF6BF11`** `voice_memory_elapsed_bytes` (`sub_FFF6BF11`) — For the bar on the voice memory screens: turns elapsed milliseconds into bytes (16000 per second), limited to the length 0x21A4 in seconds; the second result is 0. [high]
- **`0xFFF6BF31`** `scale_min_one_second` (`sub_FFF6BF31`) — Prepares a progress bar: a length below 16000 bytes (one second) becomes 16000 and the position is scaled in the same ratio. [high]
- **`0xFFF6BF49`** `voice_flag_11CB7_clear` (`sub_FFF6BF49`) — Clears byte 0x11CB7, which `recording_prepare` sets; nobody calls this function. [med]
- **`0xFFF6BF53`** `voice_flag_11CB7_get` (`sub_FFF6BF53`) — Returns byte 0x11CB7; without callers, the counterpart of the clear function before it. [med]
- **`0xFFF6BF5C`** `recording_prepare` (`sub_FFF6BF5C`) — Before a voice memory is recorded: stops the player and sets 0x11CB6 (recording runs) and 0x11CB7. [high]
- **`0xFFF6BF73`** `played_folder_ptr` (`sub_FFF6BF73`) — Returns the address of the folder name played last (0x22CC). [high]
- **`0xFFF6BF7A`** `played_file_ptr` (`sub_FFF6BF7A`) — Returns the address of the file name played last (0x22E1). [high]
