# RTTY decode log

When "Decode Log" is on, the text of the RTTY decoder and of RTTY transmissions is written to a file on the SD card, as plain text or as an HTML page with colours. This part covers 0xFFF6C98C to 0xFFF6D10C and 0xFFF6F51B to 0xFFF70244.

It has the same structure as the two CSV logs in `M16_history_logs.md` and uses their shared helpers, but it handles a stream of characters instead of records: the main loop puts characters in a small ring of lines, and the writer in task 11 (0xFFF430BC) empties the ring through a 1 KB buffer.

## How it works

```mermaid
flowchart LR
 D[RTTY receive and send code FFF0E75E, FFF0EC95] --> R[ring of 10 lines x 48, text and colour]
 S[time stamp line] --> R
 R -->|request 1| W[writer: text or HTML chunk]
 W --> B[1 KB buffer 0x1279B]
 B -->|full, or file closed| F["file in Decode/Rtty, .txt or .htm"]
```

- **Time stamp.** Before the first character of a reception or transmission the line `<RX 14.074.000  20YYMMDD hh:mm:ss UTC>` is put in the ring. Frequency and UTC are optional settings.
- **Line ends.** With "New Line" 0xC405 = 0 each of CR, LF and CR LF starts a new line; with 1 only the pair CR LF does.
- **HTML.** The page has a black background. Every change of colour closes and opens a `font` element; `&`, `<` and `>` are written as entities. When the file is closed, a trailer with the closing tags is added.
- **Buffer.** The file is written only in blocks of 1024 bytes. The rest is written when the log is closed, that is when the setting is switched off, the card is removed, an error occurs or the radio is switched off.
- **Errors** become message bits 0xD (error), 0xE (card full) and 0xF (locked).

The listing shows a function at 0xFFF6FFF6. It is not one: see its entry below.

## Key data

| Address | Meaning |
|---|---|
| 0x11CF0, 0x11ED0 | ring: 10 lines of 48 characters, and the colour of each character (0 sent text, red; 1 received text, green; 2 time stamp, blue) |
| 0x120B0, 0x120B1 / 0x120B2, 0x120B3 | write line and column / read line and column |
| 0x11CEF | colour written last to the HTML file |
| 0x12796, 0x12797, 0x12798 | request (1 write, 2 close, 0xFF failed), error class, stage |
| 0x2A68, 0x2A69, 0x2A98, 0x2A9C | flags (b7 open, b6 header, b5 rewind), path, handle, size |
| 0x1279B, 0x88E8 | 1 KB buffer and its fill count |
| 0x12B9D to 0x12BA3 | discard text, stamp done, log started, card-full state, last setting, last card state, close wanted |
| 0xFFF87D90 | two entries of 28 bytes (0 text, 1 HTML): date tables, rescan flag, scan handle, limit time, scan function, sequence number |
| 0xC430, 0xC40A, 0xC407, 0xC408, 0xC409 | Decode Log, File Type (0 text, 1 HTML), Time Stamp, its time (UTC) and frequency |
| 0x07003DC8, 0x07003E10 | file dates of HTML and text logs in external RAM |

## Interfaces

- **From the RTTY part:** `rtty_rx_ring_service` (0xFFF0E75E) and `rtty_tx_sequencer` (0xFFF0EC95) call `rtty_ring_put`, `rtty_first_char_stamp` and `rtty_stamp_put`.
- **Main loop:** `rttylog_service` from 0xFFF64DFE. **Task 11:** `rttylog_task`.
- **Below:** the shared log helpers `log_append`, `file_open`, `file_create`, `log_dir_scan_rtty_text`, `log_dir_scan_rtty_html`, `log_tracker_step_rtty`.
- **Power down:** 0xFFF1CC36 and 0xFFF29139 call `rttylog_stop_request`.

## Open questions

*(None remaining: the apparent `0xC2B3` argument to the space check `0xFFF6DDEA` was a Ghidra decompiler artifact. Direct RX610 assembly of `0xFFF6DDEA` and `0xFFF6F81B` shows `0xFFF6DDEA` takes only one argument in `r1` (`&local_30`, free-sectors output pointer), while `r4 = 0xC2B3` is merely the settings-block base pointer used to index `0xC40A = 0xC2B3 + 0x157`.)*

## Functions

### Text and HTML

- **`0xFFF6C98C`** `log_date_overlay` (`sub_FFF6C98C`) — Writes the BCD date as digits over the `YY/MM/DD` places of a header text. [high]
- **`0xFFF6C9D8`** `rtty_last_colour_init` (`sub_FFF6C9D8`) — Sets the last HTML colour 0x11CEF to 1 at start-up. [high]
- **`0xFFF6C9E2`** `rtty_html_header` (`sub_FFF6C9E2`) — Builds the HTML header (0xCA bytes): title with date, black background, heading and a line of dashes; sets the last colour to 0xFF so that the first character opens a `font` element. [high]
- **`0xFFF6CA56`** `rtty_text_header` (`sub_FFF6CA56`) — Builds the header of a text log (0x40 bytes): `IC-7100 RTTY Decode 20YY/MM/DD` and a line of dashes. [high]
- **`0xFFF6CA9C`** `rtty_text_chunk` (`sub_FFF6CA9C`) — Takes characters from the ring for a text file until 249 bytes are reached (250 when the last one is a line end), writes CR as CR LF and moves the read position; returns the length. [high]
- **`0xFFF6CB3E`** `rtty_html_chunk` (`sub_FFF6CB3E`) — Takes characters from the ring for an HTML file until 210 bytes are reached: inserts `font` elements when the colour changes, `<br>` for a line end and entities for `&`, `<` and `>`. [high]
- **`0xFFF6CC88`** `rtty_html_trailer` (`sub_FFF6CC88`) — Copies the closing tags of the HTML page (0x1B bytes) to a buffer. [high]
- **`0xFFF6CC97`** `rtty_ring_clear` (`sub_FFF6CC97`) — Sets all four ring positions to 0, which discards the text. [high]
- **`0xFFF6CCA1`** `rtty_ring_drop_unread` (`sub_FFF6CCA1`) — Sets the read position to the write position, so that text not yet written is skipped. [high]
- **`0xFFF6CCAF`** `rtty_at_line_start` (`sub_FFF6CCAF`) — Returns 1 when the write position is at the start of a line and the line before was not filled completely, i.e. a stamp needs no extra line end. [high]
- **`0xFFF6CCDE`** `rtty_stamp_time` (`sub_FFF6CCDE`) — Writes `20YYMMDD hh:mm:ss`, in UTC with ` UTC` added when 0xC408 is set; returns the end of the text. [high]
- **`0xFFF6CDD5`** `rtty_ring_put` (`sub_FFF6CDD5`) — Puts text with a colour number into the ring, line by line; applies the New Line setting 0xC405 and remembers a CR in 0x8CDF. [high]
- **`0xFFF6CF6F`** `rtty_stamp_put` (`sub_FFF6CF6F`) — Builds the time stamp line `<RX/TX frequency date time>` and puts it in the ring with colour 2, when log and time stamp are on. The argument selects TX. [high]

### Writer (task 11)

- **`0xFFF6F51B`** `rttylog_init` (`sub_FFF6F51B`) — Clears request, stage, rescan flags and buffer count of the RTTY log at start-up. [high]
- **`0xFFF6F593`** `rttylog_task` (`sub_FFF6F593`) — One pass of the RTTY log writer in task 11: scan step, request 1 (prepare, write) or 2 (close with flush), result, card removal and final stop. [high]
- **`0xFFF6F638`** `rttylog_date_watch` (`sub_FFF6F638`) — Checks for one file type (0 text, 1 HTML) whether the clock was set back or the eight future dates are nearly used up (first passed, eighth less than an hour ahead or passed), and then sets its rescan flag. If the clock is below the limit time during a rescan, it clears the dates found so far through the scan function in table 0xFFF87D90. [high]
- **`0xFFF6F6F8`** `rttylog_scan_step` (`sub_FFF6F6F8`) — Reads the clock copy (`0xFFF665AA`), converts it to epoch seconds (`0xFFF7AA96`), runs `rttylog_date_watch` for both file types (0 text, 1 HTML), and when stage `0x12798` is 2 and 1 ms timer `0xDA10 > 10` (11 ms), resets `0xDA10` and either steps the HTML or text directory scan (clearing its rescan flag and calling `rttylog_dates_take` when the handle reaches `-1`) or steps the tracker when `0x2B5C` is not 2 or 3. [high]
- **`0xFFF6F7EF`** `rttylog_card_or_scan_check` (`sub_FFF6F7EF`) — While the file is open, closes it: with a flush when the card has gone, else with the present stage; an error is reported as class 1. [high]
- **`0xFFF6F81B`** `rttylog_file_prepare` (`sub_FFF6F81B`) — Prepares the file `Decode\Rtty\<date>_<time>.txt` or `.htm`: makes sure the folder `Decode\Rtty` exists (FFF5E522 with folder mask 8), checks the card, creates or takes the file and marks the header for writing. [high]
- **`0xFFF6F9FF`** `rttylog_write` (`sub_FFF6F9FF`) — Takes one chunk from the ring (after the header, if due) into the 1 KB buffer; only a full buffer is written to the card. At the size limit it closes the file and asks for a new one. [high]
- **`0xFFF6FB92`** `rttylog_html_trailer_write` (`sub_FFF6FB92`) — Appends the HTML closing tags; when the card is full it cuts text from the end of the file until the trailer fits. [high]
- **`0xFFF6FC00`** `rttylog_close` (`sub_FFF6FC00`) — Closes the RTTY log: ends scan and tracker, opens the file if text is still waiting, writes the rest of the buffer and the HTML trailer. A non-zero argument closes without writing. Returns 1 if closing succeeded, 0 if no file was open. [high]
- **`0xFFF6FD12`** `rttylog_error_class` (`sub_FFF6FD12`) — Error classes of the RTTY log: 4 for a locked card, 2 for a full card, 1 for the rest. [high]
- **`0xFFF6FD3E`** `rttylog_finish` (`sub_FFF6FD3E`) — Stores the result of an RTTY log request in 0x12796 and 0x12797, after closing the file in case of an error. [high]
- **`0xFFF6FD88`** `rttylog_result_take` (`sub_FFF6FD88`) — Returns the request byte and error class of the RTTY log to the main loop and frees the request. [high]
- **`0xFFF6FDBC`** `rttylog_write_request` (`sub_FFF6FDBC`) — Sets request 1 (write from the ring) when the RTTY writer is free; returns 0 when accepted. [high]
- **`0xFFF6FDDD`** `rttylog_close_request` (`sub_FFF6FDDD`) — Sets request 2 (flush and close) when the RTTY writer is free. [high]
- **`0xFFF6FDFE`** `rttylog_is_open` (`sub_FFF6FDFE`) — Returns 1 while the RTTY log file is open (0x2A68 b7). [high]
- **`0xFFF6FE0C`** `rttylog_stop_request` (`sub_FFF6FE0C`) — Sets 0x12799: the writer flushes, closes and stops for power down. [high]
- **`0xFFF6FE16`** `rttylog_sequence_restart` (`sub_FFF6FE16`) — Sets both sequence numbers (text and HTML) to 1 and resets the tracker, for a new folder. [high]
- **`0xFFF6FE2A`** `rttylog_html_sequence_ptr` (`sub_FFF6FE2A`) — Returns the address of the sequence number of HTML logs, 0x2B6C. [high]
- **`0xFFF6FE31`** `rttylog_text_sequence_ptr` (`sub_FFF6FE31`) — Returns the address of the sequence number of text logs, 0x2B70. [high]
- **`0xFFF6FE38`** `rttylog_tracker_ptr` (`sub_FFF6FE38`) — Returns the address of the RTTY log directory tracker, 0x2B30. [high]
- **`0xFFF6FE3F`** `rttylog_tracker_reset` (`sub_FFF6FE3F`) — Resets tracker, sequence numbers, rescan flags, scan handles and the date tables of both file types. [high]
- **`0xFFF6FECE`** `rttylog_dates_take` (`sub_FFF6FECE`) — Copies the file dates of HTML logs (0x07003DC8) and text logs (0x07003E10) from external RAM. [high]

### Main loop

- **`0xFFF6FF11`** `rttylog_state_init` (`sub_FFF6FF11`) — Clears the seven main loop flags of the RTTY log, 0x12B9D to 0x12BA3. [high]
- **`0xFFF6FF4C`** `rtty_first_char_stamp` (`sub_FFF6FF4C`) — Called when a character is decoded or sent: for the first one after a pause skips old text and puts the time stamp line in the ring, TX or RX according to 0x8CE1. [high]
- **`0xFFF6FF7F`** `rttylog_enable_watch` (`sub_FFF6FF7F`) — Follows Decode Log setting `0xC430`: when on (`1`), first time clears the ring (`0xFFF6CC97`), sets started flag `0x12B9F = 1` and clears stamp flag `0x12B9E = 0`, and thereafter clears `0x12B9E` whenever RTTY decoding is inactive (`0xFFF0F33C == 0`) or the card is not ready (`0x11A24` neither 3 nor 4); when off, clears started flag `0x12B9F` and (at tail `0xFFF6FFF5`) discard flag `0x12B9D`. [high]
- **`0xFFF6FFF6`** `not_a_function_6FFF6` (`sub_FFF6FFF6`) — Not a function: it is the inside of an instruction at the end of `rttylog_enable_watch`. The real code is `mov.l #0x12B9D, r4` at 0xFFF6FFF5, `mov.b r5,[r4]`, `rtsd`, which clears the discard flag. The entry exists only because 16-bit numbers in a data table (0xFFF8CD18) look like the address 0xFFF6FFF6. [high]
- **`0xFFF70000`** `rttylog_service` (`sub_FFF70000`) — Main loop service of the RTTY log: takes results and sets error bits 0xD, 0xE or 0xF, reacts to setting and card changes, requests writing while the ring holds text, and closing only when a close is wanted (0x12BA3: log switched off, card gone, an error other than card full, or an order from another module) and the ring is empty. [high]
- **`0xFFF701FA`** `rttylog_busy` (`sub_FFF701FA`) — Returns 1 while the ring holds text or the RTTY log file is open; asked by 0xFFF0C94B before cloning. [high]
- **`0xFFF7023B`** `rttylog_close_wanted_set` (`sub_FFF7023B`) — Sets 0x12BA3 so that the RTTY log file is closed, called before a setting file is saved (0xFFF0D83B). [high]
