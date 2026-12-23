# RX history log and QSO log on the SD card

The radio can write two CSV logs to the SD card: the RX history log (one line for each received D-STAR call) and the QSO log (one line for each transmission and each reception, in any mode). This part collects the data for both, turns the records into CSV text and writes the files. It covers 0xFFF6BF81 to 0xFFF6C983 and 0xFFF6D10D to 0xFFF6F51A.

The work is split in two. In the main loop, small state machines fill a record, put it in a queue of ten and hand one record at a time to the writer. In `task11_history_logs` (0xFFF430BC) the writer opens, creates, extends and closes the files, because the file library waits for the card. The two sides meet in one request byte per log.

The RX log, the QSO log and the RTTY log (see `M16_rtty_decode_log.md`) use three copies of the same writer code with different variables. The shared helpers, for example `log_append` and the directory scanner, are described here.

## How it works

### Writing one line

```mermaid
sequenceDiagram
 participant M as main loop service
 participant W as writer in task 11
 participant F as file library
 M->>M: record finished, put in the queue
 M->>W: request 1 (record address, UTC offset, separator, date format)
 W->>W: first line: free space, file name, known name?
 W->>F: create, or open and check the header
 W->>F: append the line, short write is cut back
 W->>M: request 0 (done) or 0xFF and an error class
 M->>M: next record, or error bit and message
 M->>W: request 2 when the file must be closed
```

- Files are `C:\IC-7100\RxLog\YYYYMMDD_hhmmss.csv` and `C:\IC-7100\QsoLog\YYYYMMDD_hhmmss.csv`. A new file gets a header line. A file is closed and a new one started before it reaches 0x80000000 bytes.
- Error classes: 1 error, 2 card full, 3 more than 999,999 files in the sequence, 4 card locked. The services turn them into the message bits of `FFF6593C`: 4, 8, 0xC for the RX log and 3, 7, 0xB for the QSO log. With a full card the service waits until the free space changes (0x1161E, 0x1161F) and then tries again.
- The RX log closes its file after 30 s without a D-STAR frame (counter 0x36FE, 4 ms). The QSO log closes it at the end of a contact.

### File names already in use

To avoid opening an existing name, the writer knows the date of the newest file in the past and the eight nearest files with a date in the future. `log_dir_scan_*` reads the directory one entry at a time for that; the lists also exist in external RAM. When the clock is set back, or all eight future dates are known, the first has passed and the eighth is less than an hour ahead or passed too, `rxlog_date_watch` and its copy start a new scan.

### Contact detection for the QSO log

State 0x12784, run by `qso_contact_state_machine`:

```mermaid
stateDiagram-v2
 [*] --> Idle
 Idle --> TX : transmitting
 TX --> Wait : transmission ended, TX record is already queued
 Wait --> Signal : signal received
 Wait --> Idle : 10 s without answer
 Signal --> Contact : signal for more than 0.23 s
 Signal --> Wait : signal gone
 Contact --> Lost : signal gone
 Lost --> Contact : signal back within 2.1 s
 Lost --> Wait : 2.1 s passed, RX record queued
 Contact --> Idle : 10 minutes in SSB, CW, RTTY or AM
```

A reception without an own transmission before it is not logged. A contact also ends when the frequency moves by 5 kHz or more, when the mode changes, or when another part orders it. In DV a new header ends the present record and starts the next.

## Key data

RX history record, 0x85 bytes (work copy 0x120BE, queue 0x1214A, blank form 0xFFF9D0EF):

| Offset | Content |
|---|---|
| +00 | flags: b7 DD, b6 RPT UP, b5 BK, b3 EMR, b2-0 status |
| +01, +0D, +15, +1D | caller (8 + 4), RX RPT1, RX RPT2, called station |
| +25, +29, +2C, +2F | frequency, date (BCD day, month, year), time, message (20) |
| +43, +47, +4B | latitude, longitude, altitude (0x7FFFFFFF none) |
| +4F, +51, +53, +55 | course, speed (0.1 knot), symbol (2), SSID |
| +56, +5A | GPS time (valid, h, m, s), GPS message (43) |

QSO record, 0x40 bytes (work copy 0x27A0, queue 0x27E8, blank form 0xFFF87D50):

| Offset | Content |
|---|---|
| +00, +01, +04 | 1 = TX, date, time |
| +07, +08 | mode (b7 data mode), frequency |
| +0C, +0D | RF power in %, S-meter step |
| +0E, +12, +18 | own latitude, longitude, altitude |
| +1C, +24, +2C | RPT, TX and RX call sign |
| +34, +38, +3C | received latitude, longitude, altitude |

| Address | Meaning |
|---|---|
| 0x120B4, 0x120B5, 0x120B6 / 0x1277A, 0x1277B, 0x1277C | RX log / QSO log: request (1 write, 2 close, 0xFF failed), error class, stage (0 none, 1 card checked, 2 file known) |
| 0x2568, 0x2569, 0x2590, 0x2594 / 0x26A0, 0x26A1, 0x26C8, 0x26CC | flags (b7 open, b6 write header, b5 rewind), path, handle, size |
| 0x2598, 0x25A0 / 0x26D0, 0x26D8 | newest past file, eight future files (directory position, time) |
| 0x25E0, 0x261C / 0x2718, 0x2754 | tracker of the free directory place, sequence number |
| 0x07003D38, 0x07003D80 | the same date tables in external RAM |
| 0x1267C, 0x1267D / 0x12793, 0x12794 | queue write and read index |
| 0x12784, 0x27E0, 0x27E4, 0x27E5 | QSO state, reference frequency, mode, end wanted |
| 0xDA6C, 0x3710, 0xDA3D | timers of the state machine: 100 ms, 100 ms, 4 ms |
| 0xC3ED, 0xC3EE, 0xC3EF, 0xC3F0, 0xC338 | QSO Log, RX History Log, Separator/Decimal, Date, UTC Offset (5 min steps) |
| 0xFFF87978, 0xFFF879F0, 0xFFF87AC8, 0xFFF87AA8 | text tables: modes, S0 to S9+60, SSID, status |
| 0xFFF87C20, 0xFFF87CD0 | header texts: 21 RX log columns, 15 QSO log columns |
| 0xFFF9F527, 0xFFF9F52D | separator pairs `,.` `;.` `;,`, and character positions of the three date orders |
| 0xFFF83DA0 | names of the APRS symbols |

## Interfaces

- **RX record filled by** the D-STAR receive code: `FFF44368` (header, frequency, date, time), message and position functions; finished by `FFF43DFA`.
- **QSO state reads** TX state (`FFF65155`, `FFF6631E`), signal present 0xD5B1, mode, frequency, S-meter (`FFF3511B`), own position (`FFF54DC9`..) and received position (`FFF4A61D`..).
- **Services called from** 0xFFF64DFE in the main loop; **writers called from** task 11 (0xFFF430BC).
- **Below:** file library `FFF614C6` create, `FFF61566` open, `FFF6158E` close, `FFF615DE` write, `FFF6171E` truncate, `FFF616A6` file system status; wait function `FFF5FAC8`.
- **Hidden entry points:** 0xFFF6DE7B is the common body (1292 bytes) of the four directory scanners, 0xFFF6F3AD and 0xFFF6F3EA fill the call signs of the TX and RX record. IDA merged them into neighbours.

## Open questions

- The tracker behind `log_tracker_step_*` (0xFFF652BD) belongs to the file library part (`M15_sd_card_state_and_file_menu.md`); only its use is described here.
- **Mount-time date-table swap (`M14_file_request_service.md`):** `fop_scan_folder` (`0xFFF60775`) writes RX log dates (type 6) to QSO table `0x07003D80` and QSO log dates (type 5) to RX table `0x07003D38`, while `rxlog_dates_take` (`0xFFF6D8F9`) copies `0x07003D38` into `0x2598` and `qsolog_dates_take` (`0xFFF6EC68`) copies `0x07003D80` into `0x26D0`. As a result, mount-time scans (`0xFFF6357E`) leave the writers' startup caches empty on fresh boot (and on remount without power-off, stale QSO dates left beyond the 4 bytes cleared by `scan_prepare` `0xFFF5FFF0` can bleed into `0x2598`), until `log_dir_scan` (`0xFFF6DE7B`, which uses the right tables and clears all 0x40 bytes) runs.

*(Resolved: `0x11ACF` (read via `tx_or_tail_active` `0xFFF65155`) is maintained by `tx_tail_update` (`0xFFF6515E`, `M15_sd_card_state_and_file_menu.md`): set while transmitting (`0xDA85` b4) and held across CW break-in inter-element pauses by 1 ms timer `0x36F0`.)*

## Functions

### CSV text

- **`0xFFF6BF81`** `csv_format_set` (`sub_FFF6BF81`) — Fills a three-byte format block from the settings: separator and decimal character (table 0xFFF9F527) and date order. Values above 2 are limited to 2. [high]
- **`0xFFF6BFB8`** `text_table_append` (`sub_FFF6BFB8`) — Looks up a code in a table of {text, length, code}, copies the text to the buffer and returns its length; unknown codes give 0. End code is 0xFF. [high]
- **`0xFFF6BFEE`** `csv_number_6dec` (`sub_FFF6BFEE`) — Writes a number in millionths as `n.nnnnnn` with the chosen decimal character and without leading spaces (zero gives an empty field unless the last argument is 1); returns the written length. [high]
- **`0xFFF6C040`** `csv_latitude` (`sub_FFF6C040`) — Converts a packed latitude (degrees, minutes) into decimal degrees with six places (`-` for south, empty when the position is not valid) and returns the written length. [high]
- **`0xFFF6C08A`** `csv_longitude` (`sub_FFF6C08A`) — Same conversion for the longitude, with `-` for west; returns the written length. [high]
- **`0xFFF6C0D4`** `csv_altitude` (`sub_FFF6C0D4`) — Writes the altitude converted by `FFF4A8FB` with one decimal place and sign (0x7FFFFFFF gives an empty field) and returns the written length. [high]
- **`0xFFF6C14A`** `csv_mode` (`sub_FFF6C14A`) — Writes the mode name from table 0xFFF87978 (`LSB`, `FM`, `LSB-D` and so on) and returns the written length. [high]
- **`0xFFF6C155`** `csv_percent` (`sub_FFF6C155`) — Writes 0 to 100 followed by `%` for the RF power (larger values give an empty field) and returns the written length. [high]
- **`0xFFF6C1AA`** `csv_s_meter` (`sub_FFF6C1AA`) — Writes the S-meter text (`S0` to `S9+60`) from table 0xFFF879F0 and returns the written length. [high]
- **`0xFFF6C1B5`** `csv_dv_dd` (`sub_FFF6C1B5`) — Writes `DV` or `DD` from table 0xFFF87A78 as the mode of an RX history line and returns the written length. [high]
- **`0xFFF6C1C0`** `csv_text` (`sub_FFF6C1C0`) — Copies a text field without trailing spaces, commas and semicolons, replaces commas and semicolons inside it by spaces so the CSV columns stay intact, and returns the written length. [high]
- **`0xFFF6C205`** `csv_mask_nonprintable` (`sub_FFF6C205`) — Copies text and replaces every byte that is not ASCII 0x20-0x7E or half-width katakana 0xA1-0xDF by `_`. [high]
- **`0xFFF6C232`** `csv_message` (`sub_FFF6C232`) — Writes a message field: first `csv_text`, then `csv_mask_nonprintable` in place; returns the written length. [high]
- **`0xFFF6C24B`** `csv_date` (`sub_FFF6C24B`) — Writes a BCD date as `yyyy/mm/dd`, `mm/dd/yyyy` or `dd/mm/yyyy` with the position table 0xFFF9F52D; returns 10, or 0 for an invalid date. [high]
- **`0xFFF6C2C9`** `csv_time` (`sub_FFF6C2C9`) — Writes BCD hours, minutes and seconds as `hh:mm:ss` (a byte 0x99 means no time); returns 8, or 0 if invalid. [high]
- **`0xFFF6C319`** `csv_date_time` (`sub_FFF6C319`) — Adds the UTC offset to date and time (`FFF5CBFC`) and writes both with a space between (leaving out an invalid date, or writing nothing if the time is invalid); returns the written length. [high]
- **`0xFFF6C3CA`** `csv_gps_time` (`sub_FFF6C3CA`) — Writes the time of a received GPS sentence with the UTC offset added (a wrong seconds value counts as 0) and returns the written length. [high]
- **`0xFFF6C42E`** `csv_tx_rx` (`sub_FFF6C42E`) — Writes `TX` or `RX` as the first column of a QSO line (table 0xFFF87A90) and returns the written length. [high]
- **`0xFFF6C43E`** `csv_status` (`sub_FFF6C43E`) — Writes the status column of the RX history into `R1` from the flags byte passed on the stack (`sp+4`): `RPT UP` when flag b6 is set, else `RPT?` or `UR?` for status 1 and 2; returns the written length. [high]
- **`0xFFF6C45F`** `csv_bk` (`sub_FFF6C45F`) — Writes `*` in the BK column when the call was a break-in call (`R2 == 1`); returns 1 if written, 0 otherwise. [high]
- **`0xFFF6C46E`** `csv_emr` (`sub_FFF6C46E`) — Writes `*` in the EMR column for an emergency call (`R2 == 1`); returns 1 if written, 0 otherwise. [high]
- **`0xFFF6C47D`** `csv_course` (`sub_FFF6C47D`) — Writes the course in degrees without leading zeros (360 and more gives an empty field) and returns the written length. [high]
- **`0xFFF6C4CA`** `csv_speed` (`sub_FFF6C4CA`) — Converts the speed with `FFF1B592` (knots to km/h) and writes it with one decimal place (10000 and more gives an empty field); returns the written length. [high]
- **`0xFFF6C533`** `gps_symbol_name` (`sub_FFF6C533`) — Returns the name of an APRS symbol from table 0xFFF83DA0 (codes 0x21 to 0x7E, with a second half for the alternate table), or 0 if out of range. [high]
- **`0xFFF6C561`** `csv_gps_symbol` (`sub_FFF6C561`) — Writes the symbol name, or its two characters when the name is empty (adding an overlay character as ` (x)`), and returns the written length. [high]
- **`0xFFF6C5CE`** `csv_ssid` (`sub_FFF6C5CE`) — Writes the SSID text `(-0)`, `-1` to `-15` or `-A` to `-Z` from table 0xFFF87AC8 and returns the written length. [high]
- **`0xFFF6C5D9`** `rxlog_header_line` (`sub_FFF6C5D9`) — Builds the header line of the RX history log: 21 column names with separators and CR LF; returns the length. [high]
- **`0xFFF6C61F`** `qsolog_header_line` (`sub_FFF6C61F`) — Builds the header line of the QSO log with 15 column names, separators and CR LF; returns the length. [high]
- **`0xFFF6C663`** `rxlog_line` (`sub_FFF6C663`) — Builds one line of the RX history log from a 0x85-byte record (frequency, mode, call signs, message, status, date, position, symbol, course, speed, GPS time and GPS message) and returns the length. [high]
- **`0xFFF6C83B`** `qsolog_line` (`sub_FFF6C83B`) — Builds one line of the QSO log from a 0x40-byte record (direction, date, frequency, mode, own position, power, S-meter, call signs and received position) and returns the length. [high]

### RX history log writer (task 11)

- **`0xFFF6D10D`** `rxlog_init` (`sub_FFF6D10D`) — Clears request, error, stage and rescan flags of the RX log, sets the default CSV format and marks the directory handle as closed. [high]
- **`0xFFF6D174`** `rxlog_task` (`sub_FFF6D174`) — One pass of the RX log writer in task 11. Runs the date watch, carries out request 1 (prepare if needed, write; repeat when the file was full) or 2 (close), reports the result, and handles card removal and the final stop. Returns 1 once stopped. [high]
- **`0xFFF6D22D`** `rxlog_date_watch` (`sub_FFF6D22D`) — Compares the clock with the known file dates. When the clock is earlier than the newest past file, or all eight future dates are known, the first has passed and the eighth is less than an hour ahead or passed, it scans the directory again, one entry every 11 ms at most (0xDA0E); otherwise steps the directory tracker. [high]
- **`0xFFF6D38E`** `rxlog_card_removed_close` (`sub_FFF6D38E`) — If the file is open but the card is no longer usable, closes the file and reports error class 1. [high]
- **`0xFFF6D3AB`** `rxlog_file_prepare` (`sub_FFF6D3AB`) — Gets the file ready for a line: makes sure the folder `RxLog` exists (FFF5E522 with folder mask 0x80), checks that a sector is free, builds the path `RxLog\<date>_<time>.csv`, creates the file or takes the existing one, stores the sequence number, and marks the header for writing when the file is shorter than a header. Returns 0 on success or an error class (1, 2, 3 if sequence >= 1,000,000, or 4). [high]
- **`0xFFF6D59D`** `rxlog_write` (`sub_FFF6D59D`) — Writes the record 0x2664: opens the file when necessary, cuts and writes the header if marked, then appends the line. If the file would reach 0x80000000 bytes it closes it and sets `*R1 = 1` to ask for another pass with a new file. Returns 0 on success or an error class (1, 2, 4). [high]
- **`0xFFF6D6CF`** `rxlog_close` (`sub_FFF6D6CF`) — Stops a running directory scan and the tracker, closes the file and sets the stage 0x120B6 to the argument; returns an error class. [high]
- **`0xFFF6D753`** `rxlog_error_class` (`sub_FFF6D753`) — Turns a file error into a class: -8 gives 4 (locked), -7 or no free sectors gives 2 (full), everything else 1. [high]
- **`0xFFF6D77F`** `rxlog_finish` (`sub_FFF6D77F`) — Reports the end of a request: 0x120B4 = 0 for success, else closes the file and sets 0xFF with the class in 0x120B5. [high]
- **`0xFFF6D7C9`** `rxlog_result_take` (`sub_FFF6D7C9`) — Main loop side: returns the request byte and, after a failure, the error class; then frees the request byte. [high]
- **`0xFFF6D7FD`** `rxlog_write_request` (`sub_FFF6D7FD`) — Main loop side: if the writer is free, stores record address, UTC offset, separator and date format and sets request 1. Returns 0 when accepted. [high]
- **`0xFFF6D847`** `rxlog_close_request` (`sub_FFF6D847`) — Main loop side: if the writer is free, sets request 2; argument 1 means a final close that forgets the file name. Returns 0 when accepted, 1 when busy. [high]
- **`0xFFF6D873`** `rxlog_is_open` (`sub_FFF6D873`) — Returns 1 while the RX log file is open (0x2568 b7). [high]
- **`0xFFF6D881`** `rxlog_stop_request` (`sub_FFF6D881`) — Sets 0x120B7; the writer closes its file and reports stopped, for power down. [high]
- **`0xFFF6D88B`** `rxlog_sequence_restart` (`sub_FFF6D88B`) — Sets the sequence number to 1 and resets the tracker, used when the log folder is new (from 0xFFF6357E). [high]
- **`0xFFF6D896`** `rxlog_sequence_ptr` (`sub_FFF6D896`) — Returns the address of the RX log sequence number, 0x261C. [high]
- **`0xFFF6D89D`** `rxlog_tracker_ptr` (`sub_FFF6D89D`) — Returns the address of the RX log directory tracker, 0x25E0. [high]
- **`0xFFF6D8A4`** `rxlog_tracker_reset` (`sub_FFF6D8A4`) — Resets sequence number, tracker, rescan flag and scan handle and fills the past and future date entries with 0xFF. [high]
- **`0xFFF6D8F9`** `rxlog_dates_take` (`sub_FFF6D8F9`) — Copies the newest past and the eight future file dates of the RX log from external RAM 0x07003D38. [high]

### RX history record (main loop)

- **`0xFFF6D91D`** `rxrec_init` (`sub_FFF6D91D`) — Clears queue, flags and work record of the RX history log at start-up. [high]
- **`0xFFF6D976`** `rxrec_start` (`sub_FFF6D976`) — Starts a new record: loads the blank form and marks it as open (0x12143 = 0). Called when a valid D-STAR header arrives. [high]
- **`0xFFF6D983`** `rxrec_finish` (`sub_FFF6D983`) — Ends the open record at the end of a reception; it is put in the queue only when the log is on and the card is ready. While reception is suspended (`FFF4498E`) nothing happens. [high]
- **`0xFFF6D9C0`** `rxlog_close_file` (`sub_FFF6D9C0`) — Orders closing the RX log file: 1 = final (log off, card gone, clone), 0 = normal; a final order is not weakened by a later normal one. [high]
- **`0xFFF6D9D8`** `rxlog_busy` (`sub_FFF6D9D8`) — Returns 1 while records wait in the queue or the file is open. [high]
- **`0xFFF6D9FB`** `rxlog_shutdown_request` (`sub_FFF6D9FB`) — Asks the RX log to write the remaining records and stop; used at power down (0xFFF1CC36, 0xFFF29139). [high]
- **`0xFFF6DA05`** `rxrec_blank` (`sub_FFF6DA05`) — Copies the blank record 0xFFF9D0EF (0x85 bytes) to the work record. [high]
- **`0xFFF6DA17`** `rxrec_set_flags` (`sub_FFF6DA17`) — Stores the header flags in the record (+00). [high]
- **`0xFFF6DA20`** `rxrec_set_caller` (`sub_FFF6DA20`) — Stores the caller call sign with its suffix, 12 characters (+01). [high]
- **`0xFFF6DA2D`** `rxrec_set_rpt1` (`sub_FFF6DA2D`) — Stores the received RPT1 call sign, 8 characters (+0D). [high]
- **`0xFFF6DA3A`** `rxrec_set_rpt2` (`sub_FFF6DA3A`) — Stores the received RPT2 call sign, 8 characters (+15). [high]
- **`0xFFF6DA47`** `rxrec_set_called` (`sub_FFF6DA47`) — Stores the called station, 8 characters (+1D). [high]
- **`0xFFF6DA54`** `rxrec_set_frequency` (`sub_FFF6DA54`) — Stores the receive frequency in Hz (+25). [high]
- **`0xFFF6DA5D`** `rxrec_set_date` (`sub_FFF6DA5D`) — Stores the date of reception, three BCD bytes (+29). [high]
- **`0xFFF6DA6A`** `rxrec_set_time` (`sub_FFF6DA6A`) — Stores the time of reception, three BCD bytes (+2C). [high]
- **`0xFFF6DA77`** `rxrec_set_message` (`sub_FFF6DA77`) — Stores the 20-character message when slow data has delivered it (+2F). [high]
- **`0xFFF6DA85`** `rxrec_set_position` (`sub_FFF6DA85`) — Stores the block of 0x42 bytes with position, course, symbol, time and GPS message (+43), built by `FFF4A675`. [high]
- **`0xFFF6DA93`** `rxlog_service` (`sub_FFF6DA93`) — Main loop service of the RX log: takes results and sets error bits 4, 8 or 0xC, reacts to setting and card changes, hands queued records to the writer, closes the file after 30 s without D-STAR frames and passes on the stop order. [high]
- **`0xFFF6DCEC`** `rxrec_queue_put` (`sub_FFF6DCEC`) — Copies the work record into the queue of ten; when the queue is full the oldest record is lost. [high]

### Shared by the three logs

- **`0xFFF6DD47`** `log_name_known` (`sub_FFF6DD47`) — Looks for a file time in the known dates: 1 = a file with this time exists (index returned), 0 = surely free, 2 = outside the known range, so creating must show it. [high]
- **`0xFFF6DD9D`** `log_line_buffer` (`sub_FFF6DD9D`) — Returns the address of the common line buffer 0x12680 in RAM. [high]
- **`0xFFF6DDA4`** `log_append` (`sub_FFF6DDA4`) — Appends bytes to an open file and adds them to the size; after a short write it cuts the file back to the old size and returns -7 (card full). [high]
- **`0xFFF6DDD7`** `card_usable` (`sub_FFF6DDD7`) — Returns 1 when the card state 0x11A24 is 3 or 4. [high]
- **`0xFFF6DDEA`** `card_free_sectors` (`sub_FFF6DDEA`) — Reads the file system status of drive `sd0a`, stores the free space in sectors at `*R1` (0 on error), and returns 0 on success, -5 when another volume answers, -4 if the request failed to post, or the mapped error. [high]
- **`0xFFF6DE3F`** `file_create` (`sub_FFF6DE3F`) — Creates a file through the library (`FFF614C6`), waits, and returns the mapped error. [high]
- **`0xFFF6DE4D`** `file_open` (`sub_FFF6DE4D`) — Opens a file with the given access mode (`FFF61566`), waits, and returns the mapped error. [high]
- **`0xFFF6DE57`** `file_close` (`sub_FFF6DE57`) — Closes file handle `R1` (`FFF6158E` with flag 0), waits, and returns the mapped error. [high]
- **`0xFFF6DE63`** `file_size_get` (`sub_FFF6DE63`) — Jump to `FFF5F54E`, which stores the size of file `R1` at `*R2` and returns the low byte of the raw status (0 on success). [high]
- **`0xFFF6DE67`** `file_write` (`sub_FFF6DE67`) — Writes bytes to an open file (`FFF615DE`), waits, and returns the mapped error; only `log_append` uses it. [high]
- **`0xFFF6DE71`** `file_truncate` (`sub_FFF6DE71`) — Cuts an open file to a given size (`FFF6171E`), waits, and returns the mapped error. [high]
- **`0xFFF6E387`** `log_dir_scan_rx` (`sub_FFF6E387`) — Directory scanner for the RX log folder (kind 0): operation 0 closes, 1 reads one entry, 2 clears the results. Only names of the form date_time with the right extension count. Continues in 0xFFF6DE7B. [high]
- **`0xFFF6E38E`** `log_dir_scan_qso` (`sub_FFF6E38E`) — The same scanner with kind 1, for folder `QsoLog` and its date table in external RAM. [high]
- **`0xFFF6E395`** `log_dir_scan_rtty_html` (`sub_FFF6E395`) — Scanner with kind 2, for the HTML files in `Decode\Rtty`; the listing attaches the common body to this entry. [high]
- **`0xFFF6E39C`** `log_dir_scan_rtty_text` (`sub_FFF6E39C`) — Scanner with kind 3, for the `.txt` files in `Decode\Rtty`. [high]
- **`0xFFF6E3A3`** `log_tracker_step_rx` (`sub_FFF6E3A3`) — Steps the search for a free directory place for the RX log (`FFF652BD` with kind 6); always returns 0. [high]
- **`0xFFF6E3AE`** `log_tracker_step_qso` (`sub_FFF6E3AE`) — Steps the same search for the QSO log folder, kind 5; always returns 0. [high]
- **`0xFFF6E3B9`** `log_tracker_step_rtty` (`sub_FFF6E3B9`) — Steps the search for the RTTY log folder, kind 7; always returns 0. [high]
- **`0xFFF6E3C4`** `log_io_wait` (`sub_FFF6E3C4`) — Waits for a library request and returns the raw result; counts the waiting calls in 0x1267E and marks use in 0x1267F. [high]
- **`0xFFF6E406`** `log_io_wait_result` (`sub_FFF6E406`) — Waits for a library request like the function before it, then translates the result with `FFF5CE63` for a file (`F`) or directory or drive (`D`). [high]
- **`0xFFF6E44C`** `log_io_flags_clear` (`sub_FFF6E44C`) — Clears the wait counter and the use flag at start-up. [high]
- **`0xFFF6E45F`** `log_io_busy` (`sub_FFF6E45F`) — Returns non-zero when a log request is waiting or the logs used the card since the last clear; the card supervision 0xFFF64B25 asks for it. [high]
- **`0xFFF6E472`** `log_io_used_clear` (`sub_FFF6E472`) — Clears only the use flag 0x1267F after the supervision has seen it. [high]

### QSO log writer (task 11)

- **`0xFFF6E47C`** `qsolog_init` (`sub_FFF6E47C`) — Clears the control bytes of the QSO log writer (0x1277A..) and sets the default CSV format. [high]
- **`0xFFF6E4E3`** `qsolog_task` (`sub_FFF6E4E3`) — One pass of the QSO log writer, the copy of `rxlog_task` for block 0x26A0; called next to it from task 11. Returns 1 once stopped, 0 otherwise. [high]
- **`0xFFF6E59C`** `qsolog_date_watch` (`sub_FFF6E59C`) — Date watch of the QSO log with its own dates 0x26D0 and scan timer; starts a new scan of `QsoLog` when the clock was set back or the eight future dates are nearly used up (same test as `rxlog_date_watch`). [high]
- **`0xFFF6E6FD`** `qsolog_card_removed_close` (`sub_FFF6E6FD`) — Closes the QSO log file and reports an error when the card disappears while the file is open. [high]
- **`0xFFF6E71A`** `qsolog_file_prepare` (`sub_FFF6E71A`) — Prepares the QSO log file: makes sure the folder `QsoLog` exists (FFF5E522 with folder mask 0x40), builds the path `QsoLog\<date>_<time>.csv`, creates or takes the file and checks its header. Returns 0 on success or an error class (1, 2, 3 if sequence >= 1,000,000, or 4). [high]
- **`0xFFF6E90C`** `qsolog_write` (`sub_FFF6E90C`) — Appends one QSO record (address 0x279C) as a CSV line, with header if needed; at the 0x80000000-byte limit closes the file and sets `*R1 = 1` for a new file. Returns 0 on success or an error class (1, 2, 4). [high]
- **`0xFFF6EA3E`** `qsolog_close` (`sub_FFF6EA3E`) — Ends scan and tracker of the QSO log, closes the file and sets the stage 0x1277C to `R1`; returns an error class (0 on success). [high]
- **`0xFFF6EAC2`** `qsolog_error_class` (`sub_FFF6EAC2`) — Returns the error class for the QSO log, a copy of the RX log version (1 error, 2 full, 4 locked). [high]
- **`0xFFF6EAEE`** `qsolog_finish` (`sub_FFF6EAEE`) — Stores the result of a QSO log request in 0x1277A and 0x1277B; closes the file after an error. [high]
- **`0xFFF6EB38`** `qsolog_result_take` (`sub_FFF6EB38`) — Reads and frees the result of the QSO log writer for the main loop: returns the signed request byte (0, 1, 2, or -1 on failure) and writes the error class to `*R1`. [high]
- **`0xFFF6EB6C`** `qsolog_write_request` (`sub_FFF6EB6C`) — Hands a queued QSO record with the CSV settings to the writer; returns 0 when accepted. [high]
- **`0xFFF6EBB6`** `qsolog_close_request` (`sub_FFF6EBB6`) — Orders the QSO log writer to close its file, normal or final, if it is free; returns 0 when accepted, 1 when busy. [high]
- **`0xFFF6EBE2`** `qsolog_is_open` (`sub_FFF6EBE2`) — Returns 1 while the QSO log file is open (0x26A0 b7). [high]
- **`0xFFF6EBF0`** `qsolog_stop_request` (`sub_FFF6EBF0`) — Sets 0x1277D so that the QSO log writer stops for power down. [high]
- **`0xFFF6EBFA`** `qsolog_sequence_restart` (`sub_FFF6EBFA`) — Restarts the QSO log sequence number at 1 and resets its tracker. [high]
- **`0xFFF6EC05`** `qsolog_sequence_ptr` (`sub_FFF6EC05`) — Returns the address of the QSO log sequence number, 0x2754. [high]
- **`0xFFF6EC0C`** `qsolog_tracker_ptr` (`sub_FFF6EC0C`) — Returns the address of the QSO log directory tracker, 0x2718. [high]
- **`0xFFF6EC13`** `qsolog_tracker_reset` (`sub_FFF6EC13`) — Resets tracker, scan handle and date entries of the QSO log. [high]
- **`0xFFF6EC68`** `qsolog_dates_take` (`sub_FFF6EC68`) — Copies the past and future dates of the QSO log from external RAM 0x07003D80. [high]

### QSO record (main loop)

- **`0xFFF6EC8C`** `qso_init` (`sub_FFF6EC8C`) — Clears state, reference values, queue and flags of the QSO log at start-up. [high]
- **`0xFFF6ED05`** `qso_contact_state_machine` (`sub_FFF6ED05`) — Follows transmissions and answers (state diagram above). The TX record is queued as soon as transmission starts; an RX record is queued when the signal has been gone for 2.1 s or the contact ends. Does nothing while the QSO Log setting 0xC3ED is off. [high]
- **`0xFFF6EF1D`** `qsolog_service` (`sub_FFF6EF1D`) — Main loop service of the QSO log: runs the state machine, takes results and sets error bits 3, 7 or 0xB, hands queued records to the writer, and closes the file once the contact is over and the queue is empty. [high]
- **`0xFFF6F152`** `qso_record_blank` (`sub_FFF6F152`) — Copies the blank QSO record 0xFFF87D50 (0x40 bytes) to the work record. [high]
- **`0xFFF6F164`** `qso_end` (`sub_FFF6F164`) — Orders a normal close of the QSO log file and sets the contact state to idle. [high]
- **`0xFFF6F173`** `qso_finish_and_end` (`sub_FFF6F173`) — Ends a contact at once: queues an open RX record (state 4 or 5) and closes. Called from 18 places that change channel, band or operating mode. [high]
- **`0xFFF6F186`** `qso_signal_received` (`sub_FFF6F186`) — Returns 1 when a signal is present (0xD5B1) and it does not come from the weather channel sampling or a watched channel. [high]
- **`0xFFF6F1A8`** `qso_reference_set` (`sub_FFF6F1A8`) — Stores frequency and mode at the start of a transmission as reference for the contact and clears the end order. [high]
- **`0xFFF6F1C6`** `qso_channel_changed` (`sub_FFF6F1C6`) — Returns 1 when the present frequency is 5000 Hz or more from the reference, the mode differs (a change within mode group 1 is allowed), or the end was ordered (0x27E5). During priority watch it uses the data of the main channel. [high]
- **`0xFFF6F249`** `qso_end_request` (`sub_FFF6F249`) — Sets 0x27E5; the state machine ends the contact at its next pass. [high]
- **`0xFFF6F253`** `qsolog_close_file` (`sub_FFF6F253`) — Orders closing the QSO log file, 1 = final, 0 = normal (0x12791). [high]
- **`0xFFF6F26B`** `qsolog_busy` (`sub_FFF6F26B`) — Returns 1 while QSO records wait or the QSO log file is open. [high]
- **`0xFFF6F28E`** `qsolog_shutdown_request` (`sub_FFF6F28E`) — Asks the QSO log to finish and stop at power down. [high]
- **`0xFFF6F298`** `qso_reply_timeout` (`sub_FFF6F298`) — Returns 1 when 10 s have passed since the last activity (0xDA6C above 99). [high]
- **`0xFFF6F2A7`** `qso_start_time_latch` (`sub_FFF6F2A7`) — Stores the present date and time in 0x12787 as start of the record. [high]
- **`0xFFF6F2B1`** `qso_fill_tx` (`sub_FFF6F2B1`) — Fills a TX record: direction 1, date, time, mode, frequency, power, own position and call signs (0xFFF6F3AD). [high]
- **`0xFFF6F2CF`** `qso_fill_rx` (`sub_FFF6F2CF`) — Fills an RX record at the start of an answer: direction 0, date, time, mode, frequency, own position and call signs (0xFFF6F3EA); marks it as open. [high]
- **`0xFFF6F2F3`** `qso_fill_date` (`sub_FFF6F2F3`) — Copies the latched date as day, month, year to the record. [high]
- **`0xFFF6F30A`** `qso_fill_time` (`sub_FFF6F30A`) — Copies the latched hours, minutes and seconds to the record. [high]
- **`0xFFF6F322`** `qso_fill_mode` (`sub_FFF6F322`) — Stores the mode 0xD5C5 with b7 for data mode. [high]
- **`0xFFF6F33D`** `qso_fill_frequency` (`sub_FFF6F33D`) — Stores the operating frequency 0xD5C1 in the record. [high]
- **`0xFFF6F34E`** `qso_fill_power` (`sub_FFF6F34E`) — Stores the RF power setting 0xD5BC as 0 to 100 %. [high]
- **`0xFFF6F367`** `qso_fill_s_meter` (`sub_FFF6F367`) — Stores the S-meter step from `FFF3511B`, taken when the record is finished. [high]
- **`0xFFF6F374`** `qso_fill_own_position` (`sub_FFF6F374`) — Stores own latitude, longitude and altitude when a position is available. [high]
- **`0xFFF6F42F`** `qso_fill_received_position` (`sub_FFF6F42F`) — In DV mode stores the position sent by the other station, if one was received. [high]
- **`0xFFF6F46E`** `qso_tx_record_queue` (`sub_FFF6F46E`) — Jump to `qso_queue_put` for the TX record; it needs no completion. [high]
- **`0xFFF6F470`** `qso_rx_record_complete` (`sub_FFF6F470`) — Completes an RX record with S-meter and received position, queues it and marks it as closed. [high]
- **`0xFFF6F48C`** `qso_dv_new_header` (`sub_FFF6F48C`) — Called for each new DV header (0xFFF44187, 0xFFF44226): when a contact already has a header (0x12795), its record is finished and the state returns to 2, so that each DV call gets its own line. [high]
- **`0xFFF6F4C3`** `qso_queue_put` (`sub_FFF6F4C3`) — Copies the work record into the queue of ten QSO records; a full queue loses its oldest record. [high]
