# Voice recorder, player, voice TX memories and auto reply

This is the logic between the sound of the IF DSP and the WAV files. The recorder fills a queue with 10 ms blocks and writes them to the card; the player reads files into a second queue and sends the blocks to the DSP, either to the loudspeaker or into the transmitter. Two users are built on the player: the voice transmit memories T1-T4 with repeat, and the DV auto reply.

Everything runs in the main loop pass (`sd_modules_poll`). Only the block transfer (I2C with DMA, 0xFFF13AB3 and 0xFFF13CC3) runs in interrupts, and only the file work runs in the two tasks of `M15_voice_wav_files_and_jobs.md`.

## How it works

### Sound path

| Queue | Address | Size | Block |
|---|---|---|---|
| record | 0x701EBBA, read 0x703EE26, write 0x703EE28 | 803 blocks (8 s) | 0xA4 bytes: flags (b1 = file end), file id, sequence (2), 160 data |
| playback | 0x700ECDC, read 0x701CBB6, write 0x701CBB8 | 350 blocks (3.5 s) | 0xA3 bytes: file id, sequence (2), 160 data |

A block has 80 samples of 16 bits at 8 kHz = 10 ms. Data goes to the card in pieces of 4096 bytes (first one 0xFD4) and comes from the card in pieces of 8192 bytes, so accesses stay on sector boundaries. When a recording and playback run together, 0xFFF6760A gives the card to the queue that needs it most.

### Recorder

- QSO recording starts with the setting 0xC3E3, or with the PTT if "PTT Auto REC" is on. Settings: REC Mode 0xC3DF (0 TX and RX, 1 RX only), RX REC Condition 0xC3E0 (0 always, 1 squelch), File Split 0xC3E1, PTT Auto REC 0xC3E2.
- Each file has an id (0x11AD1). A new file raises the id; sound blocks carry it, so a new recording can begin while the old one is still being written.
- Up to 10 recordings wait in the queue at 0x1E98 (0x3C bytes each: id, kind, commit flag, date and time, QSO record). An entry that is not committed when it ends is dropped.
- Audio state (0x11AF1): 0 off, 1 receive audio, 2 transmit audio, 3 hold.
- Errors (0x11C1E): 1 card full, 2 too many folders, 3 too many files, 4 card error, 5 card locked.

### Player

0x1AB9 is the request (0 stop, 1 play, 2 pause, 3 seek, 4 other file), 0x1AB8 tells that sound is running. 0x1AD0 bits: 7 error, 6 folder mode (go on with the next file), 5 stop at end, 4 into the transmitter, 3 was playing, 2 direction next, 1 and 0 information request.

Load state 0x11BE1: 0 idle, 1 search, 2 wait for search, 3 open, 4 wait for open, 5 stream, 6 close at end, 7 search in a given direction.

### Voice TX memory (0x11C48)

| State | Meaning |
|---|---|
| 0 | idle |
| 1 | check that the memory has a usable file |
| 2 | wait for the player and start the file |
| 3 | wait until the file is loaded, then request transmission |
| 4 | wait until the transmitter is on |
| 5 | playing |
| 6 | repeat: wait until the transmitter is off |
| 7 | repeat allowed (less than 10 min)? start interval timer |
| 8 | interval 0xC3F6 + 1 seconds; a received signal adds 2 s |

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| 0x11AD4, 0x11AD5 | QSO recording on; started by PTT (1), waiting (2) | 0xFFF6637D |
| 0x11AD6 | single recording requested | 0xFFF65F8D |
| 0x11AD0, 0x11AD7 | file open, recorder busy | 0xFFF66F6B, 0xFFF66E20 |
| 0x11AD1, 0x11AD2, 0x11AD3 | id of the present recording, id for audio, id being written | 0xFFF66AF0, 0xFFF65F59, 0xFFF66F6B |
| 0x11AF1, 0x11AF2, 0x11AF3 | record on, playback block released, block being sent | 0xFFF13CC3, 0xFFF13AB3 |
| 0x20F0 | order list of the 10 queue places, 0xFF = empty | 0xFFF667A8 |
| 0x1E84, 0x1E88 | blocks recorded, blocks written (single recording) | 0xFFF66E20, 0xFFF670A6 |
| 0x11C38 | REC icon: 0 off, 1 recording, 2 waiting | 0xFFF68590 |
| 0x11C39 | clock copy, 7 BCD bytes | 0xFFF665E6 |
| 0x1BA8, 0x1B08 | play position in 10 ms blocks, data bytes | 0xFFF67817 |
| 0x1BAC + n*0xC0 | three file information records | 0xFFF67B96 |
| 0x11C46, 0x11C47, 0x11C49 | selected memory, repeat, transmit request | 0xFFF68862, 0xFFF68976 |
| 0x11C4A | usability of the 4 memories (0 ok, 1 no file, 2 bad, 3 unknown) | 0xFFF68BD7 |
| 0x11C44 | auto-reply playback (0, 1 playing, 2 starting) | 0xFFF6872F |
| 0xDA77, 0x370E, 0x3712 | 10 s and 10 min timers (100 ms steps) | 0xFFF6637D, 0xFFF68976 |

## Interfaces

- IF DSP: 0xFFF1391E (AF open), 0x8D90 (id for recorded blocks), 0x8D92 (storing on or off), 0xFFF13EC8 (sequence number).
- Transmit control: 0xFFF41339 asks 0xFFF68827 and sets the request bit "voice memory"; 0xFFF44643 and 0xFFF44688 run the auto reply.
- Screens: 0xFFF33A74 (player), 0xFFF33C9F (recorder), 0xFFF26F4D (voice TX panel), 0xFFF25A4F (REC icon).
- No function of this range is reached through a data table.
- Merged routines that IDA did not make functions: 0xFFF66D89 (start of a single recording), 0xFFF682F2 (reads information of a file on request, follows the sequence number of the played blocks and updates position and file shown), 0xFFF6864E (name of the station in the file), 0xFFF68875 (voice TX with repeat). In the DSP code: 0xFFF13E9E, 0xFFF13ED1, 0xFFF13EFC.

## Open questions

- 0xFFF66AC4 can never do anything (its two limits exclude each other); probably one comparison was meant the other way round.

*(Resolved: `0x11AF0` is never written with a non-zero value anywhere in the entire 6,769-function Main CPU firmware — only cleared in `0xFFF659E9` and `0xFFF65FB6` and read in `0xFFF65FC9`, `0xFFF665E6`, `0xFFF670A6` — confirming it is a dead/unused second single-recording request flag.)*

## Functions

- **`0xFFF659E9`** `recorder_player_init` (`sub_FFF659E9`) — Clears all variables of recorder and player (0x1AB8-0x1BA8, 0x1E80-0x2107, 0x11AD0-0x11C43), empties the record queue and switches the DSP audio transfer flags 0x11AF1-0x11AF3 off. Called when the SD card part starts. [high]
- **`0xFFF65B4A`** `voice_append_file_name` (`sub_FFF65B4A`) — Appends day folder, file name and ".wav" to a path, for example `\20260131\20260131_142530.wav`. [high]
- **`0xFFF65B7E`** `rec_get_call_signs` (`sub_FFF65B7E`) — Finds the two call signs for a recording, only in DV mode. While transmitting they come from 0x1168C (called station), 0x11694 and 0x1169C (repeaters; "DIRECT" and blank become spaces, the roles are inferred). While receiving they come from the received header at 0xE9F4 (caller) and 0xEA00 or 0xEA08 (repeater, chosen by 0xE9E4 b6). Without a header the selected repeater in DR mode is used, otherwise spaces. [high]
- **`0xFFF65D26`** `rec_fill_record` (`sub_FFF65D26`) — Fills the 48-byte QSO record of a new recording: RX or TX, mode, DATA flag, frequency (0 on a blank memory channel), transmit power, own position and altitude (0xFF if unknown), call signs. The position of the other station is set to "none" first and arrives later. [high]
- **`0xFFF65DE6`** `rec_build_file_struct` (`sub_FFF65DE6`) — Builds the file description (path, information text, state) for the write task. The kind of the queue entry selects the path: a new name in `C:\IC-7100\Voice`, `C:\IC-7100\Reply\reply.wav` or `voicetx1.wav` to `voicetx4.wav`. [high]
- **`0xFFF65E6F`** `rec_update_file_text` (`sub_FFF65E6F`) — Before the file is closed, writes calls, level, received position and altitude into the information text again, because these values are collected during the recording. [high]
- **`0xFFF65E99`** `rec_day_folder_ptr` (`sub_FFF65E99`) — Returns pointer and length (8, or 9 with a letter) of the day folder name inside the path of a QSO file; for the other kinds the length is 0. [high]
- **`0xFFF65EB8`** `rec_refresh_call_signs` (`sub_FFF65EB8`) — During a DV reception reads the call signs again into the record, because the header can arrive after the start of the file. [high]
- **`0xFFF65EFC`** `rec_refresh_level` (`sub_FFF65EFC`) — During reception stores the highest level so far (`rec_level_get`) in the record. [high]
- **`0xFFF65F18`** `rec_refresh_position` (`sub_FFF65F18`) — During a DV reception takes a position that arrived in the slow data (latch 0x0CA4) into the record and empties the latch. [high]
- **`0xFFF65F59`** `rec_set_audio_id` (`sub_FFF65F59`) — Passes the current record id 0x11AD1 to the audio code (0xFFF13E9E, 0x8D90), so each 10 ms block carries the id of its file. When nothing is recorded the last id is kept. [high]
- **`0xFFF65F7B`** `rec_is_recording` (`sub_FFF65F7B`) — Returns 0x11AF1. The end interrupt of the record transfer (`isr_vec_200`) stores a block in the queue only if this is not 0. [high]
- **`0xFFF65F84`** `rec_is_busy` (`sub_FFF65F84`) — Returns 0x11AD7: a recording runs or its data is still being written to the card. [high]
- **`0xFFF65F8D`** `rec_single_start` (`sub_FFF65F8D`) — Requests a single recording (REC key on the voice TX or auto-reply screen): sets 0x11AD6, resets the level meter and the elapsed counter. [high]
- **`0xFFF65FB6`** `rec_single_stop` (`sub_FFF65FB6`) — Ends a single recording by clearing 0x11AD6 and 0x11AF0. The queued audio is still written. [high]
- **`0xFFF65FC9`** `rec_single_active` (`sub_FFF65FC9`) — Returns 1 while a single recording is requested or running; the recorder page uses it to show the state. [high]
- **`0xFFF65FE5`** `rec_progress_get` (`sub_FFF65FE5`) — Returns the numbers for the progress bar in bytes: maximum length (milliseconds * 16) and recorded length (0x1E84 blocks * 160). [high]
- **`0xFFF65FF8`** `play_start` (`sub_FFF65FF8`) — Starts the player with path, file index, folder mode, "stop at end", "play into transmitter" and maximum length in milliseconds. It refuses (returns 1) without a ready card or if the player is active. On success it stops the speech output and the DV reception, clears the file information, sets the request 0x1AB9 = 1 (play; the running flag 0x1AB8 stays 0 until `play_do_start`) and returns 0. [high]
- **`0xFFF660C9`** `play_request_pause` (`sub_FFF660C9`) — Sets the player request 0x1AB9 to 2 (pause) and asks for a display update. [high]
- **`0xFFF660DD`** `play_request_play` (`sub_FFF660DD`) — Sets the player request 0x1AB9 to 1 (play) if it is not already 1. [high]
- **`0xFFF660F7`** `play_request_file` (`sub_FFF660F7`) — Requests the previous or next file (0x1AB9 = 4, direction in 0x1AD0 b2). The start position is given in milliseconds; negative values count from the end. Ignored while a file is being loaded. [high]
- **`0xFFF66158`** `play_request_seek` (`sub_FFF66158`) — Requests a jump by a number of milliseconds (0x1AB9 = 3), rounded away from 0 to 10 ms blocks and at least one block. The values +-0x7FFFFFFF mean end and start. [high]
- **`0xFFF661B5`** `play_request_stop` (`sub_FFF661B5`) — Sets the player request 0x1AB9 to 0 (stop); the file is closed by the next player poll. [high]
- **`0xFFF661CF`** `recorder_player_idle` (`sub_FFF661CF`) — Returns 1 when nothing is left to do: no file open, no write or read job, recorder and player idle. The shutdown functions and the clone code wait for it. [high]
- **`0xFFF6621A`** `player_idle` (`sub_FFF6621A`) — The same test for the player only. It has no caller. [high]
- **`0xFFF66250`** `qso_rec_flags_clear` (`sub_FFF66250`) — Ends a QSO recording: clears 0x11AD4 and the PTT auto flag 0x11AD5 and redraws the REC icon. [high]
- **`0xFFF6626B`** `ptt_auto_rec_cancel` (`sub_FFF6626B`) — Ends a recording that was started by the PTT, but not during transmission. Called by 18 functions that change band, memory, mode or VFO. [high]
- **`0xFFF66283`** `rec_cancel` (`sub_FFF66283`) — Stops every recording. Argument 1 also clears the setting "QSO recording on" (0xC3E3), argument 2 discards the queued audio at once (0x1E80). [high]
- **`0xFFF662B7`** `play_request_file_info` (`sub_FFF662B7`) — Requests the information text of one file for the player screen; path to 0x11BE2, target block to 0x1E7C. The read job is started by the merged routine `0xFFF682F2`. [high]
- **`0xFFF662DF`** `qso_rec_activate` (`sub_FFF662DF`) — Switches QSO recording on (0x11AD4 = 1) and forgets the old TX and squelch states so that the first pass starts a new file. [high]
- **`0xFFF6631E`** `tx_source_records` (`sub_FFF6631E`) — Returns 1 if the transmission comes from an operator: CI-V, VOX, CW break-in, DATA jack, SEND, second PTT, microphone PTT, voice, DTMF or RTTY memory. Tuner carrier, automatic DV data and the SWR measurement do not count. [high]
- **`0xFFF6635F`** `qso_rec_requested` (`sub_FFF6635F`) — Returns 1 if QSO recording was switched on by the user (0xC3E3) or is active (0x11AD4). [high]
- **`0xFFF6637D`** `ptt_auto_rec_poll` (`sub_FFF6637D`) — Setting "PTT Auto REC" (0xC3E2): starts QSO recording with the first transmission if the card is usable, no error notice waits and no setting file screen is open. It ends the recording after 10 s without signal, when the frequency moves by 5000 Hz or more, when the mode changes (CW and CW-R count as one mode), or after 10 min of signal without a new transmission or XFC in mode groups 0-3 (SSB, CW, RTTY, AM). While the priority watch is on the watched channel, frequency and mode are not compared. Each transmission and each open squelch starts the 10 s again. [high]
- **`0xFFF665AA`** `rec_get_datetime` (`sub_FFF665AA`) — Copies the recorder's own clock copy 0x11C39-0x11C3F (7 BCD bytes). The file code uses this copy, so name and content of a file get the same time. [high]
- **`0xFFF665E6`** `rec_clock_and_folder_poll` (`sub_FFF665E6`) — Reads the clock and compares date and folder letter with the current folder. A new day requests a folder scan of mode 1, a changed letter mode 2. The scan (job 6) is given to the write task only when no file is open and none of the player screens 34-36 is shown. While recordings are waiting, the date of the oldest one is used. [high]
- **`0xFFF667A8`** `rec_queue_clear` (`sub_FFF667A8`) — Empties the order list of the record queue (10 bytes at 0x20F0 = 0xFF). [high]
- **`0xFFF667B6`** `rec_queue_add` (`sub_FFF667B6`) — Adds a new recording to the queue: takes a free one of 10 places at 0x1E98, stores id, kind and time and fills the QSO record. Because the file name has only seconds, a time equal to the previous file is raised by 1 s, with carry up to the date. [high]
- **`0xFFF6690C`** `rec_queue_remove` (`sub_FFF6690C`) — Removes the recording with id `r1` from the order list and moves the following entries up. [high]
- **`0xFFF66955`** `rec_queue_drop_before` (`sub_FFF66955`) — Removes all recordings that are older than id `r1`; they had no audio left. [high]
- **`0xFFF669B8`** `rec_queue_contains` (`sub_FFF669B8`) — Returns 1 if a recording with id `r1` is in the queue. [high]
- **`0xFFF669EB`** `rec_queue_find` (`sub_FFF669EB`) — Returns the address of the 0x3C-byte queue entry with id `r1`, or 0. [high]
- **`0xFFF66A1D`** `rec_queue_first` (`sub_FFF66A1D`) — Returns the address of the oldest waiting recording, or 0 when the queue is empty. [high]
- **`0xFFF66A3C`** `rec_queue_has_entries` (`sub_FFF66A3C`) — Goes backwards through the order list and returns the number (1-10) of the last used place, or 0 if the queue is empty. Both callers use the result only as "is a recording waiting?". [high]
- **`0xFFF66A54`** `rec_audio_skip_id` (`sub_FFF66A54`) — Throws away the queued audio blocks with id `r1` by moving the read index forward. [high]
- **`0xFFF66A94`** `rec_audio_flow_control` (`sub_FFF66A94`) — Protects the record queue of 803 blocks: below 768 waiting blocks it allows the interrupt to store new ones, from 797 on it stops it (0x8D92 through 0xFFF13EFC). [high]
- **`0xFFF66AC4`** `rec_audio_resume_dead` (`sub_FFF66AC4`) — Would allow storing again, but its condition (fewer than 0x1A and more than 0x2FF blocks) can never be true; confirmed in the assembly. The function has no effect. [high]
- **`0xFFF66AF0`** `rec_split_logic` (`sub_FFF66AF0`) — Decides when a new file begins. With File Split on, every change between RX and TX and, if RX REC Condition is "squelch" (0xC3E0 = 1), every closing of the squelch raises the record id 0x11AD1. A split request (0x11C1D, maximum file size) raises it in any case while a recording runs. An open squelch is held for 2 s (0x36F8), and signals that end before the 230 ms timer 0xDA13 has run out do not get a file of their own. It also returns the states TX, transmitting now, squelch open and "record RX". [high]
- **`0xFFF66C85`** `rec_state_decide` (`sub_FFF66C85`) — Turns these four flags and the setting REC Mode into the audio state: 0 nothing, 1 record RX, 2 record TX, 3 keep the file but without new sound. [high]
- **`0xFFF66CAF`** `rec_qso_poll` (`sub_FFF66CAF`) — One pass of the QSO recorder: runs the split logic, adds a new queue entry when a file begins, and otherwise refreshes calls, level and position of the current one. [high]
- **`0xFFF66E0D`** `rec_single_poll` (`sub_FFF66E0D`) — One pass of a single recording; screen 3C gives kind 1 (auto reply), otherwise kind 2 (voice TX). The body at `0xFFF66D89` adds one queue entry at the start and always returns state 2 (record the transmit audio). [high]
- **`0xFFF66E20`** `rec_state_poll` (`sub_FFF66E20`) — Selects QSO or single recording, or only the level display on the recorder screens, and passes the result to the audio code (0x11AF1). It counts the recorded blocks and stops a single recording after 1000 blocks (10 s) for the auto reply or 9000 blocks (90 s) for a voice TX memory. Uncommitted entries that have ended are removed. [high]
- **`0xFFF66F6B`** `rec_file_open_step` (`sub_FFF66F6B`) — Takes the id of the next audio block, finds its queue entry and gives job 1 (start file) to the write task. Entries that are not committed yet make it wait; blocks without entry are thrown away. For a QSO file the list screens are told the new name. [high]
- **`0xFFF670A6`** `rec_file_write_step` (`sub_FFF670A6`) — Collects 160-byte blocks of the open file into the write buffer 0x703EE2B until 4096 bytes are ready, or fewer at the end of the file, and gives them to job 4. The first block has only 0xFD4 bytes so that with the 44-byte header all later writes begin on a sector boundary. Returns 1 when the file must be closed; at the maximum file size it asks for a split. [high]
- **`0xFFF67337`** `rec_file_close_step` (`sub_FFF67337`) — Updates the information text and gives job 2 (finish file) to the write task as soon as the previous job is done; then removes the queue entry. [high]
- **`0xFFF67380`** `rec_writer_poll` (`sub_FFF67380`) — Drives open, write and close from the state of the audio queue. When no audio is left it closes the file: at once if no recording waits in the queue or at switch-off, after 100 ms with File Split on, and after about 12 ms with File Split off once recording has stopped (never while it is still on). A cancel (0x1E80) throws away the waiting audio at once; the order list is emptied at once only when no file is open, otherwise after the file has been closed. [high]
- **`0xFFF67535`** `rec_error_check` (`sub_FFF67535`) — Turns job errors into the recorder error 0x11C1E: 1 card full, 2 too many folders, 3 too many files, 4 card error or removed, 5 card locked. Every error stops the recording and switches the setting off. [high]
- **`0xFFF6760A`** `recorder_poll` (`sub_FFF6760A`) — One pass of the recorder, called from `0xFFF64DFE`. It shares the card between playing and recording by comparing the fill levels of both queues (0x11C41-0x11C43), reports errors as notice or message with a beep, updates level meter and icon, and calls the clock, rename, error, state and writer functions. [high]
- **`0xFFF67752`** `ring_index_next` (`sub_FFF67752`) — Raises a ring index by 1 and returns to 0 at the given size. [high]
- **`0xFFF67763`** `ring_free_count` (`sub_FFF67763`) — Returns the number of free places in a ring buffer from write index, read index and size (one place always stays empty). [high]
- **`0xFFF67782`** `play_queue_fill_level` (`sub_FFF67782`) — Turns the number of waiting playback blocks into a level 0-6 with the thresholds 50, 100, 150, 200, 250 and 300 at `0xFFF8D3AA`. [high]
- **`0xFFF677BA`** `rec_queue_fill_level` (`sub_FFF677BA`) — Same for the record queue: level 0-7 with thresholds from 300 to 600 blocks at `0xFFF8D3B8`. [high]
- **`0xFFF677F8`** `play_is_streaming` (`sub_FFF677F8`) — Returns 1 when the player is active and the file is loaded or already read to the end. The auto reply uses it to know that playing has begun. [high]
- **`0xFFF67817`** `play_get_length_position` (`sub_FFF67817`) — Returns the data length of the file and the play position in bytes (0x1BA8 * 160) for the progress display. [high]
- **`0xFFF6782F`** `play_do_seek` (`sub_FFF6782F`) — Carries out a jump: empties the playback queue, computes the new position in 10 ms blocks and requests closing the file. A jump beyond the end while playing becomes "next file". When the read task is idle the request returns to play or pause. [high]
- **`0xFFF67918`** `play_do_change_file` (`sub_FFF67918`) — Carries out "previous/next file": stops the present file, waits until the queue and the read task are empty, then changes the file number by one and starts a search in this direction. At the last file it goes to pause. [high]
- **`0xFFF67A06`** `play_do_start` (`sub_FFF67A06`) — Starts or continues playing: resets queue and block counters, sets "buffering" and lets the load state machine begin with the file search (folder mode) or the opening of the file. [high]
- **`0xFFF67A8A`** `play_do_pause` (`sub_FFF67A8A`) — Stops the sound output, remembers the position and requests closing the file; playing continues later from the same place. [high]
- **`0xFFF67ADB`** `play_do_stop` (`sub_FFF67ADB`) — Clears the active flag 0x1AB8 and asks for a display update. [high]
- **`0xFFF67AF3`** `play_request_poll` (`sub_FFF67AF3`) — Distributes the request 0x1AB9: 3 seek, 4 other file, 0 stop, 2 pause (without a loaded file it runs the start step instead, so that the file is loaded), 1 start. [high]
- **`0xFFF67B96`** `play_file_state_machine` (`sub_FFF67B96`) — Load state machine 0x11BE1: 1/2 find the next playable file, 3/4 open it and take over its information, 5 read blocks of up to 8192 bytes and cut them into 160-byte blocks for the playback queue, 6 close at the end of the file and go on with the next one, 7 search in the requested direction. The first read is shortened so that later ones begin on an 8192-byte boundary. A file that cannot be used sets the error bit 0x1AD0 b7. [high]
- **`0xFFF680B6`** `play_poll` (`sub_FFF680B6`) — Runs the load state machine when the read task is idle and handles closing. When all sound has been played it stops (0x1AD0 b5) or goes to pause at the start of the file. Without a card the player ends at once. [high]
- **`0xFFF6822C`** `play_buffer_control` (`sub_FFF6822C`) — Releases the sound output block by block (0x11AF2). After a start or an empty queue it first waits for more than 30 blocks (0.3 s), or 150 blocks when playing into the transmitter, which also has to be on the air. [high]
- **`0xFFF68448`** `player_poll` (`sub_FFF68448`) — One pass of the player: requests, file state machine, buffer control and the merged routines `0xFFF682F2` (file information, time display) and `0xFFF6864E` (name of the call sign in the header). [high]
- **`0xFFF6846E`** `rec_restart_check` (`sub_FFF6846E`) — Restarts QSO recording when the setting 0xC3E3 is still on, for example after power-on or a card change; without a usable card it reports error 4 or 5 and clears the setting. It also stops the player on shutdown or if the card is gone. [high]
- **`0xFFF68513`** `rec_rx_audio_open` (`sub_FFF68513`) — Tells whether receive audio is worth recording: AF open in the IF DSP, but not on the priority watch channel as long as no signal is found there, nor in the 20 ms after leaving the watched channel or after the end of a weather channel sample (0xDA14). [high]
- **`0xFFF68587`** `rec_icon_state` (`sub_FFF68587`) — Returns 0x11C38 for the icon on the main screen: 0 off, 1 recording, 2 waiting for a signal. [high]
- **`0xFFF68590`** `rec_icon_update` (`sub_FFF68590`) — Computes the REC icon state from request, card state and current queue entry and asks for a redraw when it changed. [high]
- **`0xFFF685EB`** `play_show_file_info` (`sub_FFF685EB`) — Makes a file's information block the shown one (0x11AD8 area, 0xBC bytes). If the call sign differs it starts a search for the name of this station and restarts the scrolling text of the player screen. [high]
- **`0xFFF686A4`** `voice_tx_name_change` (`sub_FFF686A4`) — Changes the name of a voice TX memory: at once in the table 0x17A8 and later on the card by job 7. Only for a memory with a valid file and if no other change is waiting. [high]
- **`0xFFF686F4`** `reply_play_init` (`sub_FFF686F4`) — Clears the state of the auto-reply playback (0x11C44). [high]
- **`0xFFF686FE`** `reply_play_request` (`sub_FFF686FE`) — Requests playing of the auto-reply file; returns 1 if no card is ready. [high]
- **`0xFFF6871C`** `reply_play_cancel` (`sub_FFF6871C`) — Stops the auto-reply playback if it is active. [high]
- **`0xFFF6872F`** `reply_play_state` (`sub_FFF6872F`) — Returns 0x11C44: 0 idle, 1 playing, 2 starting. The IF DSP command builder and the modulation source selection use it to route the file sound to the transmitter. [high]
- **`0xFFF68738`** `reply_play_start` (`sub_FFF68738`) — Starts `C:\IC-7100\Reply\reply.wav` as transmit audio, at most 10 s, stop at the end. [high]
- **`0xFFF68757`** `reply_play_poll` (`sub_FFF68757`) — Follows the auto-reply playback: starts the file when the read task is free, state 1 when it is running, and 0 at the end, on a file error or without a card. [high]
- **`0xFFF687D8`** `voice_tx_init` (`sub_FFF687D8`) — Start values of the voice memory transmission: idle, memory 1, no repeat, all four memories "not checked". [high]
- **`0xFFF6881E`** `voice_tx_is_repeat` (`sub_FFF6881E`) — Returns 0x11C47: the memory is sent again and again. [high]
- **`0xFFF68827`** `voice_tx_on_air` (`sub_FFF68827`) — Returns 0x11C49. `tx_request_collect` turns it into the transmit request bit "voice memory". [high]
- **`0xFFF68830`** `voice_tx_active` (`sub_FFF68830`) — Returns 1 in every state except idle, also during the pause between repeats. [high]
- **`0xFFF6883E`** `voice_tx_waiting` (`sub_FFF6883E`) — Returns 1 in the states 6-8 (between two repeats) from the table at `0xFFF9CFAF`. The C text wrongly shows it as part of a mode name string. [high]
- **`0xFFF68850`** `voice_tx_display_state` (`sub_FFF68850`) — Returns 0 off, 1 sending or 2 waiting for the display, from the table at `0xFFF9CFB8`. [high]
- **`0xFFF68862`** `voice_tx_send` (`sub_FFF68862`) — Starts sending memory `r1` once. Refused (returns 2) with PTT lock 0xC2C0, on weather channels, if 0xDA87 = 2 or 0xE9E6 b7 is set, or if the memory has no usable file. The second entry `0xFFF68875` does the same with repeat on. [high]
- **`0xFFF688F6`** `voice_tx_stop` (`sub_FFF688F6`) — Stops the voice memory transmission and its playback. 25 functions call it, mostly those that change frequency, mode or screen. [high]
- **`0xFFF6891B`** `voice_tx_quick_menu_stop` (`sub_FFF6891B`) — When the quick menu opens: ends a repeat sequence during its pause; if the memory is on the air only the repeat is switched off and the message is finished. [high]
- **`0xFFF68949`** `voice_tx_play_start` (`sub_FFF68949`) — Starts the WAV file of the selected memory as transmit audio with a limit of 90,000 (0x15F90) milliseconds. [high]
- **`0xFFF68976`** `voice_tx_poll` (`sub_FFF68976`) — State machine 0x11C48 of the voice memory transmission: check the memory, load the file, wait for the transmitter, play, wait for its end and, with repeat, pause for the set time (0xC3F6 + 1 seconds). A received signal in the pause delays the next transmission until 2 s after it, and repeating ends after 10 min. Mode or DATA changes, blocked transmission, or a modulation source without microphone stop it at once. [high]
- **`0xFFF68B7F`** `voice_tx_cancel_by_ptt` (`sub_FFF68B7F`) — Stops the repeat sequence when any other transmit request (0xDA7A & 0xFD33) appears during the pause. [high]
- **`0xFFF68BB4`** `voice_tx_status_reset` (`sub_FFF68BB4`) — Sets all four memory states 0x11C4A to 3 (not checked) and requests a new check. [high]
- **`0xFFF68BD5`** `voice_tx_status_refresh` (`sub_FFF68BD5`) — Jump to `0xFFF68BB4`, called after a scan, a recording or a change of a voice TX file. [high]
- **`0xFFF68BD7`** `voice_tx_status_poll` (`sub_FFF68BD7`) — Copies the results of the memory scan to 0x11C4A as soon as card and scan are ready: 0 usable, 1 no file, 2 wrong format. Without a card the states go back to "not checked". [high]
- **`0xFFF68C74`** `voice_tx_memory_unusable` (`sub_FFF68C74`) — Returns 1 if the state of memory `r1` is not 0. The T1-T4 keys and the state machine test it before sending. [high]
