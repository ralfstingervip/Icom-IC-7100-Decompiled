# GPS input parsing, clock correction, D-PRS frames and GPS output

This subsystem takes position data from two sources and turns it into numbers the rest of the radio can use. The first source is the GPS receiver on the serial input (NMEA sentences). The second is the slow-data channel of a received D-STAR call, which carries either plain NMEA (DV-G) or a D-PRS frame `$$CRC...` (DV-A). It also works the other way: it builds the D-PRS frame that the radio sends, it makes NMEA sentences from a manually entered position, and it passes the receiver's sentences on to the "GPS Out" port.

A side job is the clock. The UTC time in ZDA or RMC is corrected for the time the sentence needed on the wire, converted to local time and written to the real-time clock exactly on a second boundary.

The line collector and the first field helpers (0xFFF46DA1-0xFFF48EA2) are in the part before this one. The settings named below are described in `M06_menus_and_settings.md`.

## How it works

### NMEA input

`sub_FFF47001` collects one line `$...CR LF` in RAM 0xDD44 and `sub_FFF46DA1` dispatches it. The dispatcher's second half lies at 0xFFF490EB-0xFFF493D6, inside this address range, but it is a tail of that function and not a function of its own. It compares characters 3-6 with the seven names in ROM 0xFFF9CCD7:

| Sentence | Handler | Result |
|---|---|---|
| ZDA | `nmea_zda_store` 0xFFF49014 | date, time, clock request |
| GLL | 0xFFF47FE7, 0xFFF48EA2 | position |
| GSA | 0xFFF48E07 | fix type 0x0B13, satellites used 0xE20F |
| VTG | 0xFFF48E5B | course, speed |
| GGA | 0xFFF4801B, `nmea_gga_store` 0xFFF48EDC | position, altitude, time |
| RMC | 0xFFF4804F, `nmea_rmc_store` 0xFFF48F53 | position, course, speed, date, time |
| GSV | 0xFFF48D34 | satellites in view |

A valid position is copied to 0x0B34/0x0B3D and in D-PRS form to 0x0C08/0x0C10. It lives 120 s (timer 0xE9D2); `gps_data_timeout_service` drops it when nothing new arrives. Date/time and satellites have their own timers.

### Clock correction (`gps_clock_sync_service`)

1. ZDA or RMC leaves a time record at 0x39AE and sets "new time" in 0x39C0.
2. If GPS Time Correct (0xC337) is on and the position is valid, the service adds the transmission time of the sentence, `length * 10 bits / baud`, at 9600 or 4800 baud.
3. It adds the UTC offset, 0xC338 in steps of 5 minutes.
4. It reads the RTC plus its millisecond counter 0x36F4 and compares. How large the error must be depends on how good the clock was before:

| Clock state (`sub_FFF395B7`) | From ZDA | From RMC |
|---|---|---|
| 0 not usable | never set | never set |
| 1 no mark | always set | always set |
| 2 mark 0xCC, last set from RMC | always set | off by 2000 or 3000 ms, depending on direction |
| 3 mark 0xAA, last set from ZDA or by hand | off by 1500 ms | off by 2000 or 3000 ms, depending on direction |

5. If a correction is needed it counts down in 0x36F6 (1 ms) to the next full second and writes the RTC with `sub_FFF39626`. A ZDA arriving meanwhile cancels a write that came from RMC.

RMC is accepted as a time source only from the third RMC in a row without a ZDA (counter 0xE437).

### Received D-PRS frame (`dprs_frame_receive`)

```
$$CRChhhh,CALL-SSID>path:!DDMM.mmN/DDDMM.mmE>ccc/sss/A=nnnnnn comment CR
          |0xE2BF        | time stamp, latitude, table, longitude, symbol, course/speed
```

`hhhh` is CRC-16 (reflected CCITT, start 0xFFFF, inverted, ROM table 0xFFF8D142) over everything from the call sign to the CR. The time stamp field is `!` (none), `/ddhhmmz` or `/ddhhmm/` (day, hour, minute) or `/hhmmssh`. The altitude tag may be anywhere in the comment and is cut out of the text. A good frame is stored at 0x0B48, stays valid for 3600 s and goes into the RX history at most once in 30 s (0xE9D4).

### Transmitted D-PRS frame (`dprs_tx_frame_build`)

The frame is built at 0xE587 from MY call sign, SSID, the unproto path (0xC36F), the last own position, the selected symbol, and the optional parts Time Stamp (0xC3A8), Data Extension (0xC3A7) and Altitude (0xC3A9), followed by the comment (0xC3B4). It is copied to the send buffer 0xE43A only when no frame is being sent. Any change of a setting or of the position just sets the rebuild request 0xE439.7.

GPS Auto TX uses the one-second counter 0x3FD0, loaded with 5, 10, 30, 60, 180, 300, 600 or 1800 s.

### Manual position and GPS Out

With GPS Select = manual there is no receiver to copy from, so the four sentences chosen for DV-G are synthesised with time `000000.00`. Only GLL, GGA and RMC can be made; the others are left empty.

GPS Out copies received sentences into a ring of 0x2E2 bytes at 0x3FD8. When the receiver runs at 9600 baud and the output does not (0xC323 is not 1), the output would overflow. `gps_out_sentence_allowed` then lets only every second group of sentences through; a gap of 300 ms marks a new group.

### Position latches

Two small "first position heard" records are filled by the D-PRS receiver: one for the voice recorder file (0x0CA4) and one for the RX history log (0x0CB4). The user of a latch starts it, polls "ready" and reads the three values.

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| 0x0B14, 0x0B1A | GPS date `ddmmyy` and time `hhmmss`, text | 0xFFF49014 |
| 0x0B28 | own altitude, 0.1 ft, 0x7FFFFFFF = none | 0xFFF48EDC |
| 0x0B30, 0x0B32 | own course (degrees), speed (0.1 knot) | 0xFFF48F53 |
| 0x0B34, 0x0B3D | own latitude 9 and longitude 10 characters, `DDMM.mmmN` | 0xFFF490EB |
| 0x0B48 | last received station: call 9, latitude 9 (+9), longitude 10 (+0x12), SSID 2 (+0x1C), symbol 2 (+0x1E), course (+0x20), speed (+0x22), altitude (+0x24), comment 43 (+0x28), BCD day/h/m/s (+0x53) | 0xFFF499A6 |
| 0x0C08-0x0C24 | own position as D-PRS text, course, speed, altitude, fix flag | 0xFFF4A2C6 |
| 0x37FA | satellite table 36 x 6: PRN, state 0-3, SNR, +3 and +4 as delivered by GSV | 0xFFF498AF |
| 0x39AE, 0x39B8 | time records of GPS and RTC: yy, mm, dd, hh, mi, -, u16 seconds in ms | 0xFFF4957B |
| 0x39C0 | b7 source RMC, b6 position valid, b5 new time, b4-3 write pending | 0xFFF4957B |
| 0x3FD0-0x3FD4, 0xE9CE-0xE9D5 | one-second timers, counted down by `sub_FFF52675` | 0xFFF52675 |
| 0x3FD8, 0x42BA | GPS Out ring and write index | 0xFFF4B029 |
| 0xE1A5 | valid flags: b2 date/time, b3 received D-PRS, b5 own position, b7 satellites | 0xFFF497E4 |
| 0xE2B5, 0x39AC | received D-PRS frame and its length | 0xFFF499A6 |
| 0xE43A, 0xE587 | D-PRS frame being sent, frame being built | 0xFFF4A2C6 |
| 0xFFF83D9C | APRS symbols: 2 tables x 94 characters x 12 bytes {glyph, 3 zero bytes, 2 text pointers}; glyph `A` = no picture | 0xFFF4B1E9 |
| 0xFFF9CCD7 | sentence names `GLL,GGA,RMC,GSA,VTG,ZDA,GSV,` | dispatcher |

Compact position record, 66 bytes, used by the RX history and the logs (temporary copy at 0xEA6A): +0 latitude {degrees, u16 minutes x 1000, N/S}, +4 longitude, +8 altitude (0.1 ft), +0xC course, +0xE speed, +0x10 symbol 2, +0x12 SSID code, +0x13 day, hour, minute, second, +0x17 comment 43.

## Interfaces

- In: GPS serial line collector `sub_FFF47001`; slow data of the DV DSP stream (buffer 0xE2B5); settings 0xC322, 0xC323, 0xC337, 0xC338, 0xC348-0xC34B, 0xC3A7-0xC3B4.
- Out: RTC writer 0xFFF39626, near-repeater search 0xFFF5C64A, RX history 0xFFF58381, recorder and logs through the latches, GPS Out ring, DV slow-data transmit buffers.
- There is no direct access to another processor here. The D-PRS text travels inside the DV DSP data stream.

## Open questions

- Bytes +3 and +4 of a satellite entry are not used here apart from a non-zero test; they are probably elevation and azimuth.

## Functions

- **`0xFFF48EDC`** `nmea_gga_store` (`sub_FFF48EDC`) — Stores a checked GGA sentence: UTC time (field 1) for the D-PRS time stamp to 0x0BFC and 0x0C04, and altitude (field 9) converted from metres to 0.1 ft into 0x0B28. A 3D fix (0x0B13 = '3') restarts the 120 s altitude timer 0x3FD2. Returns non-zero for a bad time. [high]
- **`0xFFF48F53`** `nmea_rmc_store` (`sub_FFF48F53`) — Stores course, speed, time and date of a checked RMC sentence. From the third RMC in a row without a ZDA it also takes over date and time (0x0B14/0x0B1A) and offers them to the clock service, marked as RMC. Returns 0 on success. [high]
- **`0xFFF49014`** `nmea_zda_store` (`sub_FFF49014`) — Checks and stores day, month, year and UTC time of ZDA and offers them to the clock service as the preferred source. Clears the RMC counter 0xE437 and cancels a pending clock write that came from RMC. Returns 1 on error. [high]
- **`0xFFF490CD`** `text_blanks_to_zero` (`sub_FFF490CD`) — Replaces the leading spaces of an R2-character field by '0' and stops at the first other character. Used on received coordinates. [high]
- **`0xFFF493D6`** `time_record_ms_of_day` (`sub_FFF493D6`) — Converts a time record to milliseconds since midnight (hour, minute and the 16-bit "seconds in ms" at +6) and returns the value. [high]
- **`0xFFF493EC`** `time_record_day_number` (`sub_FFF493EC`) — Counts and returns the days since 2000-01-01 of a {yy, mm, dd} record, with that date being day 1. [high]
- **`0xFFF49426`** `time_record_from_day_number` (`sub_FFF49426`) — The reverse: writes year 0-99, month and day for the day number in R2. [high]
- **`0xFFF4947C`** `time_records_differ` (`sub_FFF4947C`) — Compares two time records. Returns 1 if they are more than one day apart, if the first is later by at least R3 ms, or if it is earlier by at least R4 ms. When the dates are one day apart, 24 h are added to the record with the earlier date instead of the later one (firmware error), so times just before and after midnight count as different. [high]
- **`0xFFF494F2`** `time_record_add_ms` (`sub_FFF494F2`) — Adds R2 milliseconds to a time record, with carries through minutes, hours and the date. [high]
- **`0xFFF4955A`** `time_add_sentence_delay` (`sub_FFF4955A`) — Adds the time the sentence needed on the serial line: length 0x39B6 x 10 bits at 9600 baud (R2 set) or 4800 baud. [high]
- **`0xFFF4957B`** `gps_clock_sync_service` (`sub_FFF4957B`) — Main-loop service that sets the real-time clock from GPS time, see the section "Clock correction". Works only with GPS Time Correct on and a valid position. [high]
- **`0xFFF497E4`** `gps_data_timeout_service` (`sub_FFF497E4`) — Drops the own position, the date/time and the satellite data when their one-second timers 0xE9D2, 0xE9D3 and 0xE9D5 have run out, and sets the "changed" flags for the display. [high]
- **`0xFFF498AF`** `satellite_table_update` (`sub_FFF498AF`) — After a complete GSV group (flag 0xE20E) copies the 36 raw entries to 0x37FA and gives each a state: 0 none, 1 in view, 2 used for the fix, 3 used and SNR above 37. [high]
- **`0xFFF49930`** `satellites_used_count` (`sub_FFF49930`) — Counts and returns the number of valid PRNs (1-99) in the 12-entry list 0xE20F for the GPS information screen. [high]
- **`0xFFF49950`** `gps_fix_valid` (`sub_FFF49950`) — Returns bit 6 of 0x39C0: the receiver currently reports a valid position. [high]
- **`0xFFF4995F`** `hex_text_to_bytes_strict` (`sub_FFF4995F`) — Converts 2 x R3 upper-case hex characters to R3 bytes; returns 1 at the first character that is not 0-9 or A-F. Used for the NMEA checksum. [high]
- **`0xFFF499A6`** `dprs_frame_receive` (`sub_FFF499A6`) — Checks the CRC of a received `$$CRC` frame, parses all fields into 0x0B48, starts the 3600 s validity, fills the two position latches and updates the RX history. With GPS TX mode DV-A the text is also handed on to `sub_FFF4F393`. [high]
- **`0xFFF49BDA`** `dprs_parse_call` (`sub_FFF49BDA`) — Reads the call sign up to '>' (at most 9 characters) and the SSID behind '-'. SSID '0' if there is none, 0xFF 0xFF if it is not 0-15, one digit or one letter. Returns the length used or 0xFF. [high]
- **`0xFFF49CAD`** `dprs_skip_path` (`sub_FFF49CAD`) — Finds the ':' that ends the path, within 57 characters, and returns the offset behind it (0xFF on CR or not found). [high]
- **`0xFFF49CD3`** `dprs_parse_timestamp` (`sub_FFF49CD3`) — Reads the time stamp into BCD day, hour, minute, second. Returns the field length: 1 for '!', 8 for anything that starts with '/' (type z or / gives day, hour, minute, type h gives hour, minute, second; with another type all four bytes stay 0xFF), 0 otherwise. [high]
- **`0xFFF49D8A`** `dprs_parse_latitude` (`sub_FFF49D8A`) — Checks `DDMM.mmN` (at most 90 degrees, minutes below 60) and writes the radio's 9-character form with a third decimal 0. Returns 8 or 0xFF. [high]
- **`0xFFF49E23`** `dprs_parse_longitude` (`sub_FFF49E23`) — Checks `DDDMM.mmE` (at most 180 degrees) and writes the 10-character form. Returns 9 or 0xFF. [high]
- **`0xFFF49ECD`** `dprs_store_symbol` (`sub_FFF49ECD`) — Stores the symbol table and code characters. A table other than '/', '\', 0-9, A-Z or a code outside 0x21-0x7E gives 0xFF 0xFF, but the frame is still accepted (always returns 0). [high]
- **`0xFFF49F0F`** `dprs_parse_course_speed` (`sub_FFF49F0F`) — Reads `ccc/sss/` into course (at most 360) and speed x 10. If the field starts with '/', both are 0xFFFF and nothing is consumed; other text returns 0xFF. [high]
- **`0xFFF49FA9`** `dprs_find_altitude` (`sub_FFF49FA9`) — Small state machine that looks for `/A=` and six digits (or '-' and five) in the first 45 characters of the comment; writes the altitude in 0.1 ft to `*r2` (0x7FFFFFFF if none) and returns the offset of the tag (-1/0xFF if none). [high]
- **`0xFFF4A051`** `dprs_comment_length` (`sub_FFF4A051`) — Counts and returns the comment characters up to CR, or 0xFF if there are more than 43. [high]
- **`0xFFF4A071`** `dprs_copy_comment` (`sub_FFF4A071`) — Copies the comment and leaves out the altitude tag, whose offset and length are given. [high]
- **`0xFFF4A09D`** `latitude_dot_remove` (`sub_FFF4A09D`) — Rewrites `DDMM.mmmN` without the dot and with a '0' as fourth decimal, the format of the text-to-binary converter. [high]
- **`0xFFF4A0BF`** `longitude_dot_remove` (`sub_FFF4A0BF`) — Same rewrite for `DDDMM.mmmE`, one degree digit longer. [high]
- **`0xFFF4A0E5`** `dprs_build_call_ssid` (`sub_FFF4A0E5`) — Writes MY call sign (0xDB72) with the SSID setting 0xC3B3. 0: the last run of blanks inside the call becomes one '-'; for the other settings the part after that run is dropped before the suffix is added. 1: no SSID; 2-10 '-1'..'-9'; 11-16 '-10'..'-15'; 17-42 '-A'..'-Z'. The suffix is left out if the call is too long. A blank call gives '-'. Returns the length. [high]
- **`0xFFF4A252`** `gps_auto_tx_timer_restart` (`sub_FFF4A252`) — Loads the one-second counter 0x3FD0 with the GPS Auto TX interval (0xC349: 5 s to 30 min), or 0 when off or blocked by 0xE9E1 bit 7 ("automatic TX not allowed", maintained by `dv_tx_edges` at 0xFFF4E93D in `M12_dstar_dv_state_and_calls.md`). [high]
- **`0xFFF4A2BD`** `dprs_tx_rebuild_request` (`sub_FFF4A2BD`) — Sets 0xE439 bit 7 so that the D-PRS transmit frame is built again. Called after setting changes and new positions. [high]
- **`0xFFF4A2C6`** `dprs_tx_frame_build` (`sub_FFF4A2C6`) — Builds the complete D-PRS transmit frame with CRC at 0xE587 (format above) and moves it to the send buffer 0xE43A. [high]
- **`0xFFF4A413`** `digit_value_or_zero` (`sub_FFF4A413`) — Returns the numeric value (0-9) of an ASCII digit, or 0 for any other character. [high]
- **`0xFFF4A428`** `latitude_text_to_bin` (`sub_FFF4A428`) — Converts 9 characters `DDMMmmmmN` to {degrees, u16 minutes x 1000, N/S}; a blank field gives four 0xFF bytes. The fourth decimal is ignored. [high]
- **`0xFFF4A49F`** `longitude_text_to_bin` (`sub_FFF4A49F`) — Same conversion for the 10 characters `DDDMMmmmmE`. [high]
- **`0xFFF4A521`** `ssid_text_to_code` (`sub_FFF4A521`) — Converts the two SSID characters and returns the code used by the SSID setting: 1 for '0', 2-16 for 1-15, 17-42 for A-Z, 0 for none. [high]
- **`0xFFF4A55E`** `recorder_position_latch_enable` (`sub_FFF4A55E`) — Switches the position latch of the voice recorder on or off (0x0CA4) and empties it when switched on. [high]
- **`0xFFF4A573`** `recorder_position_latch_ready` (`sub_FFF4A573`) — Returns 0x0CA5: a position has been caught since the last clear. [high]
- **`0xFFF4A57C`** `recorder_position_latch_clear` (`sub_FFF4A57C`) — Clears the ready flag 0x0CA5, so the next received position is caught again. [high]
- **`0xFFF4A586`** `recorder_position_latch_lat` (`sub_FFF4A586`) — Returns the pointer to the caught latitude, 0x0CA6. [high]
- **`0xFFF4A58D`** `recorder_position_latch_lon` (`sub_FFF4A58D`) — Returns the pointer to the caught longitude, 0x0CAA. [high]
- **`0xFFF4A594`** `recorder_position_latch_alt` (`sub_FFF4A594`) — Returns the caught altitude, 0x0CB0, in 0.1 ft. [high]
- **`0xFFF4A59D`** `recorder_position_latch_store` (`sub_FFF4A59D`) — Called by the D-PRS receiver: if the recorder latch is on, converts latitude, longitude and altitude of the new record into it and marks it ready. [high]
- **`0xFFF4A5D5`** `log_position_latch_reset` (`sub_FFF4A5D5`) — Empties the second latch: not ready, coordinates 0xFF, altitude "none". [high]
- **`0xFFF4A606`** `log_position_latch_start` (`sub_FFF4A606`) — Empties the RX log latch and lets it catch positions (0x0CB4 = 1). [high]
- **`0xFFF4A613`** `log_position_latch_stop` (`sub_FFF4A613`) — Stops the RX log latch; the caught values stay readable. [high]
- **`0xFFF4A61D`** `log_position_latch_ready` (`sub_FFF4A61D`) — Returns 0x0CB5, ready flag of the RX log latch. [high]
- **`0xFFF4A626`** `log_position_latch_lat` (`sub_FFF4A626`) — Pointer to the latitude of the RX log latch, 0x0CB6. [high]
- **`0xFFF4A62D`** `log_position_latch_lon` (`sub_FFF4A62D`) — Pointer to the longitude of the RX log latch, 0x0CBA. [high]
- **`0xFFF4A634`** `log_position_latch_alt` (`sub_FFF4A634`) — Returns the altitude of the RX log latch, 0x0CC0. [high]
- **`0xFFF4A63D`** `log_position_latch_store` (`sub_FFF4A63D`) — Fills the RX log latch from a new record, in the same way as the recorder latch but guarded by 0x0CB4. [high]
- **`0xFFF4A675`** `rx_position_history_record_build` (`sub_FFF4A675`) — Packs the received position record into the compact 66-byte form at 0xEA6A, which is what the RX history saves. [high]
- **`0xFFF4A6F7`** `nmea_parse_speed` (`sub_FFF4A6F7`) — Reads field R3 of a sentence as speed: at most three integer digits and one decimal, result in tenths. The old value stays if the field is empty or wrong. [high]
- **`0xFFF4A7D6`** `nmea_parse_course` (`sub_FFF4A7D6`) — Reads a course field as whole degrees 0-360; decimals are ignored. [high]
- **`0xFFF4A8A1`** `metres_to_feet` (`sub_FFF4A8A1`) — Multiplies by 3.2808399 with rounding, done in split integer steps to avoid overflow, and returns the result (0.1 unit kept). [high]
- **`0xFFF4A8FB`** `feet_to_metres` (`sub_FFF4A8FB`) — Multiplies by 0.3048 with rounding and returns the result (0.1 unit kept). [high]
- **`0xFFF4A921`** `metres_to_feet_signed` (`sub_FFF4A921`) — Runs the metres-to-feet conversion on the magnitude, puts the sign back and returns the signed result. [high]
- **`0xFFF4A938`** `nmea_parse_altitude` (`sub_FFF4A938`) — Reads a signed altitude field into tenths of a metre. 0x7FFFFFFF if empty or wrong; clipped to 100000000 or -10000000 on overflow. [high]
- **`0xFFF4AA7D`** `nmea_parse_time_bcd` (`sub_FFF4AA7D`) — Reads `hhmmss` of a field into three BCD bytes, 0xFF each if invalid. [high]
- **`0xFFF4AB39`** `nmea_parse_day_bcd` (`sub_FFF4AB39`) — Reads a `ddmmyy` field and writes only the day in BCD to `*r1` (0xFF if invalid); the month and year are only checked. [high]
- **`0xFFF4ABD3`** `day_time_difference` (`sub_FFF4ABD3`) — Seconds between two {day, hour, minute, second} records; 0x7FFFFFFF if a time is invalid. The day counts only if both are valid. Used by the position window to show the age of a position. [high]
- **`0xFFF4AC54`** `manual_sentences_request` (`sub_FFF4AC54`) — Sets 0xE1A3 bit 0, the request to make the manual-position sentences again. [high]
- **`0xFFF4AC5D`** `manual_sentences_service` (`sub_FFF4AC5D`) — On request makes the sentences for the four selected names (0x0C78-0x0C84) from the manual position, then lets `sub_FFF46C1A` start sending. [high]
- **`0xFFF4ACA0`** `manual_sentence_build` (`sub_FFF4ACA0`) — Makes one of the four transmit sentences (slot R2, name R1) if it is GLL, GGA or RMC, stores its length and marks the slot ready. The slot is marked ready even when the name cannot be made. [high]
- **`0xFFF4AD74`** `nmea_put_manual_latitude` (`sub_FFF4AD74`) — Writes the manual latitude 0xD17B as `DDMM.mmm,N,` and drops one leading zero. Returns the end pointer. [high]
- **`0xFFF4ADB8`** `nmea_put_manual_longitude` (`sub_FFF4ADB8`) — Writes the manual longitude 0xD17F in the same style, dropping up to two leading zeros, and returns the end pointer. [high]
- **`0xFFF4AE0A`** `nmea_put_manual_altitude` (`sub_FFF4AE0A`) — Writes the manual altitude 0xD183, converted to metres with one decimal, and a comma (an empty field if no altitude was entered), and returns the end pointer. [high]
- **`0xFFF4AE8A`** `manual_gll_build` (`sub_FFF4AE8A`) — Makes `$GPGLL,lat,lon,000000.00,A,A` with checksum and returns the length. [high]
- **`0xFFF4AEBE`** `manual_gga_build` (`sub_FFF4AEBE`) — Makes `$GPGGA,000000.00,lat,lon,1,3,0.0,alt,M,,M,,` with checksum (fix 1, 3 satellites, HDOP 0.0) and returns the length. [high]
- **`0xFFF4AF12`** `manual_rmc_build` (`sub_FFF4AF12`) — Makes `$GPRMC,000000.00,A,lat,lon,,,,,A` with checksum (no course, speed or date) and returns the length. [high]
- **`0xFFF4AF54`** `nmea_put_checksum` (`sub_FFF4AF54`) — Appends '*', the XOR of the characters after '$' as two hex digits, and CR LF, and returns the end pointer (`r1 + 5`). [high]
- **`0xFFF4AF8A`** `rx_position_history_flush` (`sub_FFF4AF8A`) — At the end of a reception saves a position that was still waiting (0xE6D4) to the RX history. [high]
- **`0xFFF4AFA7`** `rx_position_history_cancel` (`sub_FFF4AFA7`) — Drops the waiting position by clearing 0xE6D4. [high]
- **`0xFFF4AFB1`** `gps_out_init` (`sub_FFF4AFB1`) — Takes over the settings GPS Out (0xC322) and output baud rate (0xC323) into 0x42C2/0x42C1 and empties the ring. [high]
- **`0xFFF4AFE6`** `gps_out_setting_changed` (`sub_FFF4AFE6`) — Apply function of the GPS Out setting, reached through the thunk 0xFFF3CB6D: empties the ring when the output has just been switched on. [high]
- **`0xFFF4B000`** `gps_out_mode_setting_changed` (`sub_FFF4B000`) — Apply function of the "DV Data/GPS Out Baud" setting, reached through 0xFFF3CB71: sets 0xDD2B, which blocks the output until the next start, and empties the ring if the output is on. [high]
- **`0xFFF4B029`** `gps_out_put` (`sub_FFF4B029`) — Appends R2 bytes to the GPS Out ring if the output is active (`sub_FFF54F43`), wrapping at 0x2E2. [high]
- **`0xFFF4B068`** `gps_out_sentence_allowed` (`sub_FFF4B068`) — Returns 1 if a received sentence may be passed to GPS Out, else 0. If 9600 baud input must go out slower, passes every second group (toggle 0x42BE) and every second ZDA (0x42BF). A new group starts when a sentence type repeats or after a 300 ms gap. [high]
- **`0xFFF4B1E9`** `aprs_symbol_entry` (`sub_FFF4B1E9`) — Returns the entry of symbol table 0xFFF83D9C for a table character and code, 0 if the code is out of range. [high]
- **`0xFFF4B21E`** `aprs_symbol_glyph` (`sub_FFF4B21E`) — Returns the internal picture number of a symbol, or '@' if the table has none. [high]
- **`0xFFF4B230`** `aprs_symbol_from_glyph` (`sub_FFF4B230`) — The reverse search through both tables: writes '/' or '\' and the code for a picture number. [high]
- **`0xFFF4B276`** `dprs_put_symbol_table` (`sub_FFF4B276`) — Writes the table character of the selected GPS-A symbol (0xC3AB, one of four chosen by 0xC3AA) and returns 1. [high]
- **`0xFFF4B28F`** `dprs_put_symbol_code` (`sub_FFF4B28F`) — Writes the code character of the selected GPS-A symbol (0xC3AC, same index) and returns 1. [high]
- **`0xFFF4B2A8`** `dprs_put_altitude` (`sub_FFF4B2A8`) — Writes `A=` and six digits of the own altitude in feet, rounded and limited to -99999..999999, if the Altitude setting is on. Returns 8 or 0. [high]
