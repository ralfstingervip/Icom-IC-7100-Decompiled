# D-STAR slow data, messages, GPS receiver input and position reports

D-STAR sends about 1200 bit/s of user data beside the voice. This part packs three kinds of data into it and unpacks them again: the 20-character message, user data from the serial port ("DV Data TX"), and position reports, either as NMEA sentences ("GPS TX Mode" NMEA, the DV-G format) or as one `$$CRC` line (D-PRS, the DV-A format). It also reads the NMEA sentences of the connected GPS receiver, checks them and keeps position, time, satellites and altitude of the own station.

## How it works

### Slow data packets

One packet has a type byte and 5 bytes; it is sent to the DV DSP with command `08 07` and received with `08 08`.

| Type | Content | Handling on reception (0xFFF464CF) |
|---|---|---|
| `2n` | n = 1-5 bytes repeater control data | only with the hidden repeater control option (0xE9E0 b3): to the serial output |
| `3n` | n = 1-5 bytes user data | to the position parser ring 0xE1A7; also to the serial output unless GPS TX Mode is D-PRS (then only checked text is passed on, by 0xFFF499A6) |
| `40`-`43` | 5 characters of the message, part 1-4 | message assembler |

Unused data bytes are filled with 0x66. When several blocks wait, message and data packets alternate (0xDCBB). `slow_data_send_task` hands a packet over when the DSP raises P75 (GP17) and at least 2 ms passed since the last one; if the line stays low for 2 s it sends anyway.

### Position transmission

The source of the data depends on GPS TX Mode 0xC348:

- **0, off:** bytes from the serial port ring 0xE708. With DV Data TX (0xC33D) on, waiting bytes start a transmission by themselves when the channel was free for 500 ms.
- **1, NMEA:** up to four sentence types chosen in the menu (mask 0xDD00: b4 RMC, b3 GGA, b2 GLL, b1 GSA, b0 VTG, b5 GSV with up to 3 sentences), then the line `CALLSIGN,20 characters message<CR><LF>`. The order is GLL, GGA, RMC, GSA, VTG, GSV. State machine 0xDD2E: 1-3 first three sentences, 4-6 the fourth sentence or the three GSV sentences, 7 the call sign line.
- **2, D-PRS:** the finished text at 0xE43A (`$$CRCxxxx,CALL>API...:...<CR>`, built at 0xFFF4A2C6).

A new set is prepared every 2 s during transmission. After the last packet of a line the sender waits 40 ms. Stored sentences are dropped when they are older than 120 s.

**GPS Auto TX** (0xC349: 5, 10, 30, 60, 180, 300, 600, 1800 s) starts a transmission by itself if GPS TX is on, the position is not the manual one, the own call sign is set, the channel is free and data are ready.

### Position reception

Received user data are collected as lines in 0xE24E:

- Lines that begin with `$` are parsed as NMEA (GLL, GGA, RMC, VTG; GSA and GSV are only noted).
- A line `CALLSIGN,message` of 31 bytes after valid sentences completes a DV-G report.
- In parallel the text is compared with `$$CRC`; a line up to CR goes to the D-PRS decoder 0xFFF499A6.

A complete report is stored in the block at 0xB48, copied to the display block at 0xBA1 and logged at most every 30 s. It expires after 3600 s. If the report belongs to an auto reply for the own call, it is also stored as "reply position" (0xC28) and opens window 0x5D.

### GPS receiver

`gps_rx_task` takes bytes from the ring 0xE7D2, collects a sentence of at most 86 bytes from `$` to LF, and passes it to the transmit store and to the own-position parser (0xFFF490EB, next part). That parser accepts ZDA, GLL, GSA, VTG, GGA, RMC and GSV. If no sentence arrives for 3 s, the GPS counts as disconnected. Position, time and satellite data have their own 120 s time-outs.

All sentence checks share the same small tools: checksum, n-th field, digits only, range of time and date.

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| 0xDCB8 | b7 data packet waiting, b6 message being sent | FFF463A8 |
| 0xDCB9 | b7 data want to transmit, b6 message wants to transmit | FFF464A7 |
| 0xDCBA | b7 message requested, b6 message reception running | FFF4655C |
| 0xDCBC (20), 0xDCD0 (20), 0xDCE4 | message being sent, message requested, part number 0-3 | FFF46298 |
| 0xDCE5, 0xDCE6 (20) | next expected part, message being received | FFF4655C |
| 0xDCFA (6) | next data packet | FFF461A7 |
| 0xE708 (200), 0xE7D0, 0xE7D1 | serial data to send, write and read index | FFF46310 |
| 0xE7D2 (200), 0xE89A, 0xE89B | GPS receiver bytes, write and read index | FFF47001 |
| 0xE1A7 (100), 0xE435, 0xE436 | received user data | FFF47A2A |
| 0xE24E, 0xE24D | received line and length | FFF47B13 |
| 0xE2B5 (333), 0x39AC | D-PRS line and length | FFF47A83 |
| 0xE43A (333), 0x39C2, 0x39C4 | D-PRS text to send, length, position | 0xFFF47967 |
| 0xDD44, 0xDD2D | sentence from the GPS receiver, length | FFF47001 |
| 0xDD9A, 0xDE46, 0xDEF2, 0xDF9E, 0xE04A, 0xE0F6 | new sentences 1-4, GSV 2, GSV 3 (86 bytes each) | FFF46DA1 |
| 0xDDF0, 0xDE9C, 0xDF48, 0xDFF4, 0xE0A0, 0xE14C | the same being sent | FFF46C1A |
| 0xE1A3, 0xE1A2 | new sentences waiting; sentences with a running 120 s limit | FFF46C1A |
| 0x38D2, 0x38D3 | sentences in transfer; sentences still to send in this set | 0xFFF47478 |
| 0xE21B (31) | call sign and message line | FFF46BE0 |
| 0xE1A5 | b7 satellites valid, b5 own position valid, b4 valid sentence before the call line, b3 received position valid, b2 time valid, b1 `$$CRC` found | several |
| 0xB48 | received report: call (9), latitude (9), longitude (10), symbol (2), then course, speed, altitude (+0x24), comment 43 characters (+0x28), day and time (+0x53) | FFF47C26 |
| 0xBA1 | the same data for the display | FFF46A7B |
| 0xC28-0xC77 | reply position: latitude, longitude, time, altitude, caller, message | FFF46A7B |
| 0xB13 | fix type `1` none, `2` 2D, `3` 3D | FFF48E07 |
| 0xB14 (6), 0xB1A (6) | UTC date DDMMYY and time HHMMSS | FFF48938 |
| 0xB20, 0xB24, 0xB28 | altitude: valid now, last 3D value, newest | FFF486BB |
| 0x38D4 (36 x 6) | satellites in view: number, class (0 none, 1 in view, 2 used, 3 used with signal above 37), signal, elevation, azimuth (2 bytes); the class is set later by 0xFFF498AF | FFF48C65 |
| 0xE20F (12) | satellites used | FFF48E07 |
| 0xFFF9CCD7 | `GLL,GGA,RMC,GSA,VTG,ZDA,GSV,` | dumped |

"No value" is 0xFF or 0xFFFF for small numbers and 0x7FFFFFFF for altitudes. Latitude text is `DDMM.mmmN`, longitude `DDDMM.mmmE`, leading zeros as spaces.

## Interfaces

- Message slot: 0xC797 selects the TX message; `tx_message_request` is called through 0xFFF505CB when the DSP reports transmission.
- The transmit request collector reads `sub_FFF4DD34`, which returns 1 for a waiting message, waiting data or an active auto reply.
- Received message: received-call log `sub_FFF58328`, ticker text type 3, CI-V `20 01 01` (0xFFF06F55), recorder data.
- Screens: GPS pages read the getters at the end of this file.
- Clock: valid GPS time goes to 0x39AE; `sub_FFF4957B` corrects the clock from it.

## Open questions

- Resolved: `0xDD2F` is driven by `dv_tx_edges` (`0xFFF4E93D`, `M12_dstar_dv_state_and_calls.md`), the sole caller of `position_tx_running_set` (`0xFFF4714D`), alongside `0xFFF44E47` (DV DSP slow-data enable): it is set to 1 only during normal DV voice transmission (`0xFFF4DCB9 && 0xFFF4DD55 && 0xDA85 b2`) after the 10-tick startup hold (`0xDA12 == 0`), allowing GPS/D-PRS slow data to flow during voice TX.

## Functions

- **`0xFFF460BA`** `slow_data_init` (`sub_FFF460BA`) — Session start: clears all transmit and receive flags and blanks the message buffers and the data packet. [high]
- **`0xFFF46128`** `position_tx_init` (`sub_FFF46128`) — Session start: discards serial data and resets the position transmission. [high]
- **`0xFFF4612F`** `message_tx_cancel` (`sub_FFF4612F`) — Clears "message being sent", "message wants to transmit" and "message requested". [high]
- **`0xFFF46148`** `data_tx_cancel` (`sub_FFF46148`) — Drops a waiting data packet and the data transmit request. [high]
- **`0xFFF46159`** `slow_data_task` (`sub_FFF46159`) — Main loop service for data and position. Runs in this order: GPS receiver, altitude, transmit source by GPS TX Mode, clock correction, time-outs, satellite list, message request, packet sender. The code at 0xFFF464CF then distributes a received packet by its type. [high]
- **`0xFFF461A7`** `data_packet_from_ring` (`sub_FFF461A7`) — If no packet is waiting, takes up to 5 bytes from buffer R1 (write index R2, read index R3, wraps at 200) and builds a packet of type 0x30 + n, or 0x20 + n for repeater control. Also used for the sentences, which are shorter than 200. [high]
- **`0xFFF46211`** `data_packet_from_ring_16` (`sub_FFF46211`) — Same as the previous function with 16-bit indexes and a buffer of 333 bytes, for the D-PRS text. [high]
- **`0xFFF4627D`** `tx_message_request` (`sub_FFF4627D`) — Loads the message of slot 0xC797 into the request buffer and requests its transmission. [high]
- **`0xFFF46298`** `tx_message_task` (`sub_FFF46298`) — Starts a requested message when none is being sent, and keeps the transmit request bit 0xDCB9 b6 set as long as message parts remain. [high]
- **`0xFFF462EB`** `tx_message_load` (`sub_FFF462EB`) — Copies the requested message to the send buffer and starts with part 0. [high]
- **`0xFFF46306`** `serial_tx_data_discard` (`sub_FFF46306`) — Sets the read index of the serial data ring to the write index. [high]
- **`0xFFF46310`** `serial_data_tx_task` (`sub_FFF46310`) — GPS TX off: makes packets from the serial data ring while transmitting in DV, starts a transmission by itself if DV Data TX is on and the channel is free, and releases the request when all is sent. Data are discarded outside the DV mode. [high]
- **`0xFFF46395`** `slow_data_tx_begin` (`sub_FFF46395`) — At the start of a DV transmission resets the 2 s supervision of the DSP's request line. [high]
- **`0xFFF463A8`** `slow_data_send_task` (`sub_FFF463A8`) — While the DSP transmits and asks for data, sends the next message part (type 0x40-0x43) or data packet, alternating when both wait and at least 2 ms apart. [high]
- **`0xFFF46499`** `is_data_packet_waiting` (`sub_FFF46499`) — Returns 0xDCB8 b7, a data packet not yet taken by the sender. [high]
- **`0xFFF464A7`** `is_message_tx_requested` (`sub_FFF464A7`) — Returns 0xDCB9 b6: a message still has to be transmitted. [high]
- **`0xFFF464B5`** `is_data_tx_requested` (`sub_FFF464B5`) — Returns 0xDCB9 b7: user data or a position want to transmit. [high]
- **`0xFFF464C3`** `data_tx_request_set` (`sub_FFF464C3`) — Sets or clears the data transmit request 0xDCB9 b7 from bit 0 of R1. [high]
- **`0xFFF4655C`** `rx_message_part` (`sub_FFF4655C`) — Assembles a received message from the parts `@`, `A`, `B`, `C` in strict order. When complete it replaces invalid characters, stores the text at 0xEA56 with the caller, writes the log, starts the ticker and queues the CI-V message. [high]
- **`0xFFF46635`** `rx_message_store_part` (`sub_FFF46635`) — Copies the 5 characters of one part to its place in the receive buffer; returns 1 for an unknown type. [high]
- **`0xFFF46690`** `text_replace_high_codes` (`sub_FFF46690`) — Replaces every byte above 0xEF by `_` in R2 characters at R1. [high]
- **`0xFFF466A9`** `position_tx_reset` (`sub_FFF466A9`) — Clears all stored sentences and flags of the position transmission and builds the list of the four chosen sentence names at 0xC78 from mask 0xDD00; GSV gets its own flag 0xE20B. Restarts the Auto TX interval. [high]
- **`0xFFF468B8`** `rx_position_clear` (`sub_FFF468B8`) — Clears the received position block 0xB48 (blanks and "no value" codes) for each new call. [high]
- **`0xFFF4694A`** `rx_position_display_clear` (`sub_FFF4694A`) — Clears the display copy 0xBA1 at session start and after 3600 s. [high]
- **`0xFFF469CF`** `rx_position_record_clear` (`sub_FFF469CF`) — Sets the binary position record 0xCA5 (latitude, longitude, altitude) to "no value"; it is kept for the QSO recorder. [med]
- **`0xFFF46A00`** `reply_position_clear` (`sub_FFF46A00`) — Clears the reply position 0xC28 with time, altitude, caller and both messages. [high]
- **`0xFFF46A5E`** `reply_message_store` (`sub_FFF46A5E`) — Copies a received 20-character message to 0xC64, so that a reply position can show it. [high]
- **`0xFFF46A6C`** `reply_message_clear` (`sub_FFF46A6C`) — Blanks the message 0xC64 when a new call begins. [high]
- **`0xFFF46A7B`** `rx_position_publish` (`sub_FFF46A7B`) — Copies a complete report to the display block. If it answers a call to the own station, also stores it as reply position and opens or updates window 0x5D (setting Reply Position Display 0xC32E). Passes the position to the recorder records. [high]
- **`0xFFF46BE0`** `call_message_line_build` (`sub_FFF46BE0`) — Builds the 31-byte line of own call sign (8), comma, GPS message 0xC35B (20), CR, LF at R1. [high]
- **`0xFFF46C1A`** `tx_sentences_take_over` (`sub_FFF46C1A`) — Moves new sentences to the send buffers as soon as the old ones are not being sent, and starts their 120 s limit. The fourth place takes up to three GSV sentences together. [high]
- **`0xFFF46DA1`** `gps_sentence_dispatch` (`sub_FFF46DA1`) — Stores a sentence from the GPS receiver for transmission if its name was chosen (GSV sets are collected by number and total), requests a new D-PRS text and continues in the own-position parser at 0xFFF490EB. With a manual position nothing is stored. [high]
- **`0xFFF47001`** `gps_rx_task` (`sub_FFF47001`) — Takes bytes from the GPS ring and collects sentences from `$` to CR LF, at most 86 bytes; copies complete ones to GPS Out (0xFFF4B029) if the filter 0xFFF4B068 allows it and 0xDD2B is 0, and passes every one to the dispatcher. [high]
- **`0xFFF470A6`** `count_bits_7` (`sub_FFF470A6`) — Returns the count (0–7) of ones in the lower 7 bits of R1, the number of chosen sentence types. [high]
- **`0xFFF470BC`** `position_tx_step` (`sub_FFF470BC`) — Sends the next piece of a position. D-PRS: code at 0xFFF47967. NMEA: one of seven state functions between 0xFFF47478 and 0xFFF47935 by state 0xDD2E. Each cuts its text into packets, waits 40 ms at the end and chooses the next state. [high]
- **`0xFFF47120`** `position_tx_task` (`sub_FFF47120`) — Main service while GPS TX is on: renews the call sign line after a change, builds the D-PRS text, sends and prepares the next set. [high]
- **`0xFFF4714D`** `position_tx_running_set` (`sub_FFF4714D`) — Stores R1 in `0xDD2F` (called by `dv_tx_edges` `0xFFF4E93D` during normal DV voice transmission after the 10-tick startup hold), letting GPS/D-PRS position slow data flow alongside voice. [high]
- **`0xFFF47156`** `call_message_line_request` (`sub_FFF47156`) — Requests a rebuild of the call sign line after the own call or the GPS message changed. [high]
- **`0xFFF4715F`** `gps_sentence_mask_set` (`sub_FFF4715F`) — Stores the mask of chosen sentences in 0xDD00. [high]
- **`0xFFF47168`** `position_tx_prepare` (`sub_FFF47168`) — Every 2 s, when nothing is being sent, marks all stored sentences (or the D-PRS text) for the next set; drops sentences older than 120 s. [high]
- **`0xFFF473DE`** `is_gps_auto_tx_allowed` (`sub_FFF473DE`) — Returns 1 if Auto TX and GPS TX are on, the position is not manual, 0xE9E1 b7 is clear and the own call sign is not blank. [high]
- **`0xFFF47422`** `gps_auto_tx_nmea` (`sub_FFF47422`) — Starts an automatic NMEA transmission when a set is ready, the interval 0x3FD0 is over and the channel was free for 500 ms; restarts the interval. [high]
- **`0xFFF47935`** `gps_auto_tx_dprs` (`sub_FFF47935`) — Same for D-PRS, with "text ready" (0xE438 b6) as condition. [high]
- **`0xFFF479F2`** `rx_user_data_reset` (`sub_FFF479F2`) — Resets the ring, line and `$$CRC` collectors of received user data and the first-error flags in 0xE1A6. [high]
- **`0xFFF47A2A`** `rx_user_data_push` (`sub_FFF47A2A`) — Appends R2 bytes to the 100-byte ring of received user data. [high]
- **`0xFFF47A83`** `rx_dprs_collect` (`sub_FFF47A83`) — Watches the byte stream for `$$CRC`, then collects up to CR and calls the D-PRS decoder 0xFFF499A6; restarts at a wrong character or after 334 bytes. [high]
- **`0xFFF47B13`** `rx_user_data_task` (`sub_FFF47B13`) — Main loop: takes received bytes from the ring, builds lines, sends `$` lines to the NMEA parser, completes a report with a valid call sign line, feeds the D-PRS collector and clears a report after 3600 s. [high]
- **`0xFFF47C26`** `rx_nmea_parse` (`sub_FFF47C26`) — Parses a received sentence into block 0xB48: position and time from GLL, GGA, RMC; altitude from GGA; speed and course from RMC or VTG; day from RMC. GSA and GSV only set the "valid sentence" bit. [high]
- **`0xFFF47E18`** `nmea_rmc_position` (`sub_FFF47E18`) — Checks an RMC sentence (checksum, status field 2, latitude field 3, longitude field 5) and updates the 19-character position at R3 if it changed. Writes 1 for "no fix" or 2 for a valid fix to R4 if given; returns 0 if usable. [high]
- **`0xFFF47EA3`** `nmea_gga_position` (`sub_FFF47EA3`) — Same as `nmea_rmc_position` for GGA (sentence R1, length R2, out R3, optional status R4): quality field 6 must not be `0` or `6`, latitude field 2, longitude field 4; returns 0 if usable, 1 on error. [high]
- **`0xFFF47F2A`** `nmea_gll_position` (`sub_FFF47F2A`) — Same for GLL (R1..R4): latitude field 1, longitude field 3, status field 6 (`V` = no fix; when R4 is given, requires `A` and writes 2); returns 0 if usable, 1 on error. [high]
- **`0xFFF47FB5`** `nmea_vtg_check` (`sub_FFF47FB5`) — Checks a VTG sentence: checksum correct and mode field 9 not empty, `N` or `E`; returns 1 on an error. [high]
- **`0xFFF47FE7`** `own_gll_parse` (`sub_FFF47FE7`) — Own GPS: position and time of a GLL sentence. The first "no fix" result after a reset is not reported (0xE1A6 b5). Returns 1 if usable. [high]
- **`0xFFF4801B`** `own_gga_parse` (`sub_FFF4801B`) — Own GPS: position from GGA, further data through 0xFFF48EDC; first "no fix" ignored with 0xE1A6 b6. Returns 1 if usable, 0 otherwise. [high]
- **`0xFFF4804F`** `own_rmc_parse` (`sub_FFF4804F`) — Own GPS: position from RMC, then date, time, speed and course through 0xFFF48F53; first "no fix" ignored with 0xE1A6 b7. Returns 1 if usable, 0 otherwise. [high]
- **`0xFFF48087`** `rx_call_line_check` (`sub_FFF48087`) — Checks a received call sign line: valid characters, comma at place 9, CR or LF at the end; cleans the message text. Returns 0 if correct. [high]
- **`0xFFF480C4`** `nmea_checksum_bad` (`sub_FFF480C4`) — Calculates the XOR over the sentence and compares it with the two hex digits after `*`. Returns 0 if they agree or if the sentence has no `*`. [high]
- **`0xFFF48109`** `nmea_field_empty_or_equal` (`sub_FFF48109`) — Returns 1 if field R2 is missing, empty or begins with character R3. [high]
- **`0xFFF48131`** `nmea_latitude_parse` (`sub_FFF48131`) — Converts the latitude in field R2 to `DDMM.mmmN` at 0xE2A2, with range check up to 90 degrees and minutes below 60; returns 1 on an error. [high]
- **`0xFFF48264`** `nmea_longitude_parse` (`sub_FFF48264`) — Converts the longitude in field R2 of sentence R1 to `DDDMM.mmmE` at 0xE2AB, with the limit of 180 degrees and E or W; returns 0 if valid, 1 on error. [high]
- **`0xFFF483D9`** `is_not_number_text` (`sub_FFF483D9`) — Returns 1 if one of R2 characters is not a digit. R3 = 1 also allows `.`, R3 = 2 also `-`. [high]
- **`0xFFF4840B`** `is_time_text_bad` (`sub_FFF4840B`) — Checks six digits HHMMSS against 23, 59, 59; returns 0 if correct. [high]
- **`0xFFF4846B`** `nmea_time_parse` (`sub_FFF4846B`) — Reads time field R2 of sentence R1 (up to 6 integer digits plus optional fractional digits) into nine digits HHMMSSmmm at R3 and checks it; returns 0 if valid, 1 on error. [high]
- **`0xFFF484EA`** `is_date_text_bad` (`sub_FFF484EA`) — Checks DDMMYY with the month table 0xFFF9EE86; 29 February is always accepted because the year is not looked at. Returns 0 if valid, 1 on error. [high]
- **`0xFFF48551`** `is_full_date_bad` (`sub_FFF48551`) — Checks a four-digit year (R1), month (R2) and day (R3) with leap year rule (table 0xFFF9EE92), for ZDA; returns 0 if valid, 1 on error. [high]
- **`0xFFF48627`** `nmea_field_pos` (`sub_FFF48627`) — Returns the position of the R2-th comma or `*` in the sentence, 0xFF if the line ends before. [high]
- **`0xFFF4864B`** `find_either_char` (`sub_FFF4864B`) — Returns the distance to the first character equal to R2 or R3, 0xFF after a CR. [high]
- **`0xFFF4866B`** `find_one_of_three` (`sub_FFF4866B`) — Returns the distance to the first of three characters, 0xFF at a line end that is not one of them. [high]
- **`0xFFF486B0`** `gps_time_get` (`sub_FFF486B0`) — Copies the UTC time text HHMMSS from 0xB1A to R1. [high]
- **`0xFFF486BB`** `gps_altitude_update` (`sub_FFF486BB`) — Takes a new altitude over only with a 3D fix, sets it to "no value" without a position or after time-out 0x3FD2, and marks changed displays and a new D-PRS text. [high]
- **`0xFFF48752`** `gps_altitude_now` (`sub_FFF48752`) — Returns the altitude 0xB20, "no value" as soon as the fix is not 3D. [high]
- **`0xFFF4875B`** `gps_altitude_last` (`sub_FFF4875B`) — Returns the altitude 0xB24 of the last 3D fix. [high]
- **`0xFFF48764`** `gps_connection_reset` (`sub_FFF48764`) — Clears "GPS data arriving", "position valid" and their last displayed states. [high]
- **`0xFFF4877B`** `gps_icon_changes` (`sub_FFF4877B`) — Requests a redraw when one of these states changed and restarts the blink of the GPS icon. [high]
- **`0xFFF487BF`** `gps_sentence_seen` (`sub_FFF487BF`) — Called for a valid sentence: GPS connected, position valid if R1 = 2, restarts the 3 s supervision; at the first one the 2 s send cycle is restarted. [high]
- **`0xFFF487F3`** `gps_connection_timeout` (`sub_FFF487F3`) — Sets "no GPS" when no sentence arrived for 3 s (15 x 200 ms). [high]
- **`0xFFF4881A`** `gps_data_reset` (`sub_FFF4881A`) — Clears all own GPS data: position, date, time, altitude, satellites, fix type `1` and clock correction flags. [high]
- **`0xFFF488FE`** `gps_fix_type` (`sub_FFF488FE`) — Returns the fix type 1, 2 or 3 as a number. [high]
- **`0xFFF48918`** `is_gps_position_valid` (`sub_FFF48918`) — Returns 0xE1A5 b5, own GPS position not older than its time-out. [high]
- **`0xFFF48926`** `gps_time_valid_restart` (`sub_FFF48926`) — Marks GPS date and time as valid for 120 s. [high]
- **`0xFFF48938`** `gps_clock_input` (`sub_FFF48938`) — Converts date R1 and time R2 to binary at 0x39AE for the clock correction; R4 tells whether they come from RMC (1) or ZDA (0), R3 is the sentence length, probably to allow for the transfer time. [med]
- **`0xFFF489B9`** `gps_position_changed_take` (`sub_FFF489B9`) — Returns and clears flag 0xB10 with the task switch locked: own position changed. [high]
- **`0xFFF489D3`** `gps_page_changed_take` (`sub_FFF489D3`) — Returns and clears flag 0xB11, set when values of the GPS position page changed. [high]
- **`0xFFF489DF`** `gps_info_changed_take` (`sub_FFF489DF`) — Returns and clears flag 0xB12 for the satellite page (satellites, fix type, altitude). [high]
- **`0xFFF489EB`** `rx_position_get_lat` (`sub_FFF489EB`) — Copies the 9-character latitude of the received report (0xBAA) to R1. [high]
- **`0xFFF489F6`** `rx_position_get_lon` (`sub_FFF489F6`) — Copies the 10-character longitude of the received report (0xBB3) to R1. [high]
- **`0xFFF48A01`** `is_rx_report_present` (`sub_FFF48A01`) — Returns 0xE1A5 b3, a received report not older than 3600 s. [high]
- **`0xFFF48A0F`** `is_rx_position_present` (`sub_FFF48A0F`) — Returns 1 if there is a received report and its latitude and longitude are not blank. [high]
- **`0xFFF48A35`** `rx_position_update_flag` (`sub_FFF48A35`) — Returns 0xBA0, set whenever the received report was replaced or cleared. [high]
- **`0xFFF48A3E`** `nmea_digit_field` (`sub_FFF48A3E`) — Reads one-digit field R3 of sentence R2 into `*R1` and checks it against minimum R4 and maximum (5th argument on stack); returns 0 if valid, 1 on error. Used for the numbers of a GSV sentence. [high]
- **`0xFFF48A73`** `nmea_small_number` (`sub_FFF48A73`) — Reads a number of 0 to 3 digits at R2 into `*R1` with maximum R3 (empty field yields 0); returns the characters used with the separator, or 0xFFFF. [high]
- **`0xFFF48AE3`** `nmea_field_copy` (`sub_FFF48AE3`) — Copies at most R4 characters of field R3 of sentence R2 to R1; returns the length, 0xFF if empty or missing. [high]
- **`0xFFF48B30`** `nmea_coordinate_copy` (`sub_FFF48B30`) — Converts coordinate field R4 of sentence R3 into R1 as R2 whole digits, 4 decimals and the hemisphere letter from the next field, without the point. [high]
- **`0xFFF48BC9`** `nmea_padded_copy` (`sub_FFF48BC9`) — Copies field R4 of sentence R3 up to the separator (5th argument on stack) into R1, right-aligned in R2 places with leading zeros. [high]
- **`0xFFF48C22`** `gsa_satellites_parse` (`sub_FFF48C22`) — Reads up to 12 satellite numbers of GSA sentence R2 from field R3 on into R1, skipping empty fields. [high]
- **`0xFFF48C65`** `gsv_satellites_parse` (`sub_FFF48C65`) — Reads up to four satellites of GSV sentence R2 into 6-byte records at R1 with limits 99, 90, 360 (normalised to 0) and 99 for number, elevation, azimuth and signal; empty signal stores 0, while missing number, elevation or azimuth skips the satellite. [high]
- **`0xFFF48D34`** `own_gsv_parse` (`sub_FFF48D34`) — Checks a GSV sentence and stores its four satellites at the place given by the sentence number; the first sentence clears the list, the last one releases it for the display with a 120 s limit. Returns 0 if valid, 1 on error. [high]
- **`0xFFF48E07`** `own_gsa_parse` (`sub_FFF48E07`) — Stores fix type (1-3) and the satellites used from a GSA sentence; returns 0 if valid, 1 on error. [high]
- **`0xFFF48E5B`** `own_vtg_parse` (`sub_FFF48E5B`) — Takes course (0xB30) and speed (0xB32) from a VTG sentence; returns 1 if both are in range. [high]
- **`0xFFF48EA2`** `own_gll_time` (`sub_FFF48EA2`) — Checks the time in field 5 of a GLL sentence and stores it at 0xBFC and 0xC04 for the position report; returns 0 if correct. [high]
