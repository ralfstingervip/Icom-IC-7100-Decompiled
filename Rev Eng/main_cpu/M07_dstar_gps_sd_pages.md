# D-STAR history, GPS position and SD card pages

These functions fill the display map (page body from RAM 0xB217) for the information pages of the radio: received D-STAR calls, repeater details, own and received GPS position, satellites, the voice player and recorder, SD card data and file information. They also hold the formatters for positions, distance, course, speed, altitude, dates and file sizes, which the received-position window uses too.

All values are kept in fixed internal units (0.1 m, 0.1 ft, 0.1 knot, BCD date and time in UTC) and converted to the unit chosen by the user only when the text is made.

## How it works

```mermaid
flowchart LR
  R[RX history record 0x34A2] --> H[history pages 13, 14]
  G[GPS data and memories] --> P[GPS position page, 4 sub-pages]
  W[WAV file info 0x21A8] --> V[file info popup 5]
  F[formatters] --> H & P & V
  H & P & V --> M[(display map 0xB1F0)]
```

### RX history record (0x34A2)

The record selected by 0xD61A is unpacked here. There are 50 entries; 0xFFF59FB1 returns how many are valid.

| Offset | Content | Offset | Content |
|---|---|---|---|
| +0x00 | header flags, b6 = uplink | +0x32 | message, 20 characters |
| +0x04 | caller call 8 + suffix 4 | +0x46, +0x4A | latitude, longitude |
| +0x10, +0x18 | RXRPT1, RXRPT2 | +0x4E | altitude, 0x7FFFFFFF = none |
| +0x20 | called station | +0x52, +0x54 | course, speed |
| +0x28 | frequency | +0x56, +0x58 | symbol, SSID |
| +0x2C | BCD day, month, year, hour, minute, second; 0x99 = none | +0x59, +0x5D | position time, GPS message (43) |

Names found for the four call signs are cached as 18-character texts at 0xD61D (caller), 0xD62F (called), 0xD641 (RPT1) and 0xD653 (RPT2). Bits 7 to 4 of 0xD665 mean the look-up of that name is still pending; `resolve_pending_call_names` (0xFFF28A97) fills them in later.

### Compass bytes

Two bytes describe an arrow (0xB21B/0xB21C or 0xB220/0xB221). Bits 7-6 are 10 for "no direction" and 11 for "valid"; bits 5-4 are 01 for a bearing and 10 for distance zero. Directions are in 16 steps of 22.5 degrees:

`step = round(degrees * 4 / 45 / 2)`, and 16 becomes 0.

0xC412 sets the rose: 0 Heading Up (low nibble 16 - own course), 1 North Up (high nibble = bearing), 2 South Up (bearing + 8, rose turned by 8).

### Voice file information

A recorded WAV file carries an information block, copied to 0x21A8. `voice_file_info_layout` picks one of seven page sets:

| Layout | File | Pages |
|---|---|---|
| 0 / 1 | not DV, transmitted / received | 3 / 3 |
| 2 | DV, transmitted | 4 |
| 3 | DV received, call signs and position | 5 |
| 4 | DV received, call signs only | 4 |
| 5 | DV received, position only | 4 |
| 6 | DV received, neither | 3 |

The controller's popup 5 has five body kinds: 0 recording data, 1 position, 2 call signs, 3 file, 4 folder.

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| 0xD61A, 0xD61C | selected history entry, detail page 0-4 | 0xFFF30325 |
| 0xC0FD | GPS position sub-page: 0 MY, 1 RX, 2 MEM, 3 ALM | 0xFFF308DF |
| 0xC34A | GPS source, 2 = Manual | 0xFFF30996 |
| 0xD187, 0xD188 | GPS memory group and index shown on the MEM page | 0xFFF30DE9 |
| 0xD189-0xD18B | alarm source: 0 OFF, 1 RX, 2 group, 3 one memory; group; index | 0xFFF312EB |
| 0xB167, 0xB177, 0xB17A | cached memory name (16), date (3), time (3) | 0xFFF30DE9 |
| 0xBA1, 0xBAA, 0xBB3, 0xBBD-0xBC8 | received station: call, latitude, longitude, SSID, symbol, course, speed, altitude | 0xFFF30BDD |
| 0xF88, 0xF8C | distance and bearing to it | 0xFFF30BDD |
| 0x37FA | 36 satellite records of 6 bytes | 0xFFF315A4 |
| 0xC338 | UTC offset in 5-minute steps | 0xFFF2FFAD |
| 0xC34D | position format | 0xFFF2F9C5 |
| 0x21A8, 0x2230-0x225A | WAV information block; file name, size, date | 0xFFF33682 |
| 0x2550, 0x2554 | free and total SD sectors | 0xFFF34034 |
| 0xFFF9C96E, 0xFFF9C972, 0xFFF9C976 | layout tables {3,2,1,0}, {6,5,4,3}, page counts {3,3,4,5,4,4,3} | 0xFFF3360D, 0xFFF33682 |

## Interfaces

- **Controller CPU:** pages 13, 14, 18, 19, 1C, 1F and popup type 5, through the display map only.
- **Callers:** render dispatcher 0xFFF288CC; `popup_5` fillers from 0xFFF268D9 (0xAF79 = 1 folder, 2 voice file). `file_info_names_resolve` runs in the main loop 0xFFF28C7C. 0xFFF11420 uses the altitude and distance formatters for the received-position window.
- **SD card:** the voice file rate used here is 16000 bytes per second; the recording time left is `free sectors * 32 / 1000` seconds, which is the same rate.

## Open questions

- Resolved: `0xFFF51E7A` (`M12_repeater_and_call_sign_lists.md`, called by `repeater_detail_page` `0xFFF306E7`) computes `0x0938` (displayed at `0xB257`) by taking the RTC (`0xFFF395DA`), subtracting the radio's own UTC offset (`0xC338 * -5` min via `0xFFF5CBFC`), and adding the repeater's UTC offset (`0x0DAA`, `0x7FFF` -> `0x9999` dashes) — proving `0xB257` is the local time at the repeater.
- Resolved: in `gps_information_page` (`0xFFF315A4`), each 6-byte satellite record at `0x37FA` (same layout as `0x38D4` in `M10_slow_data_and_gps.md`: `{PRN, class, SNR, elevation, azimuth_u16}`) is packed into a 5-byte Controller display record at `0xB304` (dropping SNR): `+0` PRN number, `+1` status class (0 none, 1 in view, 2 used, 3 used with SNR > 37), `+2` elevation (degrees), `+3..+4` azimuth (little-endian u16 degrees via `0xFFF2E6B7`).

## Functions

### History field helpers

- **`0xFFF2F777`** `history_caller_field` (`sub_FFF2F777`) — Writes the caller of the selected history entry: 18-character name, 8-character call, slash and 4-character suffix. Flag byte +0 is 1 (show only the call) when the name is blank or the low byte of 0xD61A asks for it. [high]
- **`0xFFF2F813`** `history_called_field` (`sub_FFF2F813`) — Writes the called station (0x34C2) with its cached name 0xD62F, and the same "call only" flag. [high]
- **`0xFFF2F87B`** `history_rpt_fields` (`sub_FFF2F87B`) — Writes RXRPT1 (0x34B2, name 0xD641) and RXRPT2 (0x34BA, name 0xD653) as two name-and-call fields. [high]
- **`0xFFF2F945`** `history_date_text` (`sub_FFF2F945`) — Prints the reception date from 0x34CE as `20yy/mm/dd`, or dashes when it is 0x99. [high]
- **`0xFFF2F981`** `history_time_text` (`sub_FFF2F981`) — Prints the reception time from 0x34D1; the caller chooses whether seconds are added. [high]

### Position and motion formatters

- **`0xFFF2F9C5`** `format_latitude` (`sub_FFF2F9C5`) — Prints a latitude in 10 characters with N or S, as degrees and decimal minutes or degrees, minutes and seconds, following 0xC34D. [high]
- **`0xFFF2FA3C`** `format_longitude` (`sub_FFF2FA3C`) — Prints a longitude in 11 characters (three degree digits, E or W) in the same two formats. [high]
- **`0xFFF2FAB3`** `format_grid_locator` (`sub_FFF2FAB3`) — Prints the six-character Maidenhead locator calculated by 0xFFF5BE97; if latitude or longitude is 0xFFFFFFFF (compared with 0xFFF9C897) it writes six characters 0x14 (dashes). [high]
- **`0xFFF2FB0D`** `format_distance` (`sub_FFF2FB0D`) — Prints a distance given in 0.1 m and returns the text length. Metres or feet are used for short distances when allowed (below 1 km or about 0.1 mile), otherwise km or miles, with one decimal below 99.9 or 9.9 depending on the mode argument. Invalid gives five dashes, overflow gives `*****`. [high]
- **`0xFFF2FCD7`** `format_course` (`sub_FFF2FCD7`) — Prints a course in degrees with the degree glyph (0xFFFF gives dashes) and returns the text length. [high]
- **`0xFFF2FD51`** `format_speed` (`sub_FFF2FD51`) — Converts a speed in 0.1 knot to km/h, mph or knots, prints it with one decimal below 100, and returns the text length (digits plus 4). [high]
- **`0xFFF2FE66`** `format_altitude` (`sub_FFF2FE66`) — Converts an altitude in 0.1 ft to metres or feet, prints it with its unit (0x7FFFFFFF gives dashes, fourth argument removes leading blanks), and returns the text length. [high]
- **`0xFFF2FF4D`** `format_ssid` (`sub_FFF2FF4D`) — Prints a GPS-A SSID code (0 or 0xFF as `--`, 1-16 as 0-15, higher codes as letters A to Z) and returns the text length (1 or 2). [high]
- **`0xFFF2FFAD`** `format_gps_time_local` (`sub_FFF2FFAD`) — Prints a UTC position time as local `(hh:mm:ss)` after adding 0xC338 times 5 minutes, or `(--:--)` when there is none. [high]
- **`0xFFF3096C`** `course_to_16_steps` (`sub_FFF3096C`) — Converts degrees to one of 16 compass directions with rounding and stores the result through its pointer argument; values of 16 and above wrap to 0 and 0xFFFF stores 0xFF. [high]

### D-STAR pages

- **`0xFFF3006C`** `rx_history_page` (`sub_FFF3006C`) — RX HISTORY page (screen 8B, page 13): one entry per page with `RXnn:`, caller (0xB226), called station (0xB246), repeater (0xB266) or frequency (0xB286), message (0xB290) and date and time (0xB2A4). Flag byte 0xB220 marks gateway reception, presence of GPS data and uplink. [high]
- **`0xFFF30325`** `rx_history_detail_page` (`sub_FFF30325`) — Detail of one history entry (screen 8C, page 14), sub-page 0xD61C: 0 caller and called, 1 RXRPT1/RXRPT2 or frequency, 2 message, date, weekday and time, 3 position with compass, symbol, grid, distance, course, speed and altitude, 4 the 43-character GPS message. The entry number goes into the title. [high]
- **`0xFFF306E7`** `repeater_detail_page` (`sub_FFF306E7`) — Repeater information page (screens 8F-94, page 1C): name or `-- No Name --`, sub-name, call sign, group number, frequency, duplex offset, direction and distance, and a clock text at 0xB257 that is dashed when 0x9999. [high]

### GPS position pages

- **`0xFFF308DF`** `gps_position_page` (`sub_FFF308DF`) — GPS POSITION screen 77: stores the sub-page number 0xC0FD and calls the MY, RX, MEM or ALM filler. [high]
- **`0xFFF30939`** `gps_memory_detail_page` (`sub_FFF30939`) — Screen 78, details of one GPS memory: reuses the MEM filler with its "detail" argument set. [high]
- **`0xFFF30996`** `gps_page_my` (`sub_FFF30996`) — MY sub-page: own latitude, longitude, grid locator, altitude, speed, course and time with the compass rose; uses the manual position when 0xC34A = 2. [high]
- **`0xFFF30BDD`** `gps_page_rx` (`sub_FFF30BDD`) — RX sub-page: position data of the last received station from 0xBA1-0xBC8 with SSID and symbol, plus distance 0xF88 and bearing 0xF8C from the own position. Without a received position every field is dashed. [high]
- **`0xFFF30DE9`** `gps_position_page_enter` (`sub_FFF30DE9`) — Run when the GPS position screen opens or changes sub-page: clears the text cache at 0xB167 and refills it. For MEM it checks that memory 0xD187/0xD188 still exists (falling back to an existing one), loads name, date and time and starts the distance calculation 0xFFF548F6; for ALM it loads the group name or memory name of the alarm source. [high]
- **`0xFFF30F0D`** `gps_memory_detail_enter` (`sub_FFF30F0D`) — Same cache loading for the detail screen 78, using the memory chosen in the list. [high]
- **`0xFFF30F6A`** `gps_cached_name_get` (`sub_FFF30F6A`) — Copies the 16-character name out of the cache at 0xB167. [high]
- **`0xFFF30F76`** `gps_cached_date_get` (`sub_FFF30F76`) — Copies the three date bytes of the cached memory from 0xB177. [high]
- **`0xFFF30F81`** `gps_cached_time_get` (`sub_FFF30F81`) — Copies the three time bytes of the cached memory from 0xB17A. [high]
- **`0xFFF30F8C`** `bcd_date_to_text` (`sub_FFF30F8C`) — Prints BCD day, month, year as `20yy/mm/dd`. [high]
- **`0xFFF30FF1`** `bcd_time_to_text` (`sub_FFF30FF1`) — Prints BCD hour, minute and optionally second; one argument replaces a leading zero of the hour by a blank. [high]
- **`0xFFF3104F`** `date_time_to_texts` (`sub_FFF3104F`) — Produces the date text and the time text together, with dashes in both when the date or the time equals the "none" pattern 0x999999 at 0xFFF9C894. [high]
- **`0xFFF310B5`** `utc_date_time_to_local_text` (`sub_FFF310B5`) — Adds the UTC offset to a date and time and prints both in one 19-character text. [high]
- **`0xFFF31101`** `gps_page_mem` (`sub_FFF31101`) — MEM sub-page and memory detail page: name (or date and time if the name is blank), position, grid locator, distance and direction of a GPS memory. Argument 1 selects the detail layout. [high]
- **`0xFFF312EB`** `gps_page_alarm` (`sub_FFF312EB`) — ALM sub-page: names the alarm source (fixed texts from 0xFFF9ECF1, group letter and name, memory name or its date and time, or the received call). Position, distance and direction are shown only for the sources RX and single memory; a group or OFF gives dashes. [high]
- **`0xFFF315A4`** `gps_information_page` (`sub_FFF315A4`) — GPS INFORMATION screen 79 (page 1F): turns 36 satellite records at 0x37FA into 5-byte records from 0xB304 and adds satellites in use, latitude, longitude, and altitude only with a 3D fix. [high]

### File, number and time text helpers

- **`0xFFF32E6D`** `format_duration` (`sub_FFF32E6D`) — Prints a number of seconds as `h:mm:ss` in 8 characters; with a field width (third argument) below 8 it writes only 4 characters `m:ss`, with the units digit of the minutes. [high]
- **`0xFFF32F4A`** `parse_record_file_name` (`sub_FFF32F4A`) — Reads date and time out of a voice file name of the form `yyyymmdd_hhmmss.wav`, returning 1 on a valid name and 0 for any other name. [high]
- **`0xFFF330C1`** `format_uint_4digits` (`sub_FFF330C1`) — Prints a number up to 9999 without leading zeros and returns its length. [high]
- **`0xFFF3314A`** `format_uint_fixed` (`sub_FFF3314A`) — Prints a number with a fixed count of digits, using the undotted zero glyph. [high]
- **`0xFFF33178`** `copy_undotted_zero` (`sub_FFF33178`) — Copies text and replaces every `0` by glyph 0x0F on the way. [high]
- **`0xFFF33195`** `undot_zeros_entry` (`sub_FFF33195`) — Entry that sets up the pointer and jumps into the loop test of 0xFFF331A4, so a length of zero is safe. [high]
- **`0xFFF331A4`** `undot_zeros` (`sub_FFF331A4`) — Replaces `0` by glyph 0x0F in place for R2 characters. [high]
- **`0xFFF331AB`** `format_file_size` (`sub_FFF331AB`) — Prints an already scaled size with the unit given by index 0-2 (KB, MB, GB from table 0xFFF85DCC), with one decimal if the fourth argument is 1 and undotted zeros when the fifth argument's low byte is 0, returning the text length; the caller `sub_FFF3324E` does the scaling and asks for no decimal. [high]
- **`0xFFF33EE9`** `format_megabytes` (`sub_FFF33EE9`) — Prints a size as `nn,nnn.nMB` with a thousands comma. [high]
- **`0xFFF33F63`** `format_hours_minutes` (`sub_FFF33F63`) — Prints a duration as `nnnhnnm`, or with 時間 and 分 in Japanese, and returns the length. [high]

### SD card and voice pages

- **`0xFFF3324E`** `folder_info_popup` (`sub_FFF3324E`) — Popup 5 for a voice folder (0xAF79 = 1, body kind 4): folder name from 0x11C59, number of files 0x2110 followed by their total size 0x2114 in brackets (blank while the count is 0xFFFF), date and time from the folder page record at 0x11550 + 30 x (index 0x2284 mod 4). [high]
- **`0xFFF33411`** `file_position_format` (`sub_FFF33411`) — Converts the position text stored in a WAV file (`dd.mm.mmm'N`, altitude as text) back to numbers and prints it as latitude, longitude, grid locator and altitude in the user's units; a dash as first character means no position. [high]
- **`0xFFF3360D`** `voice_file_info_layout` (`sub_FFF3360D`) — Returns the page layout 0-6 for a voice file: first by mode `DV` and direction `RX` (table 0xFFF9C96E), then for received DV files by whether call signs and position are present (table 0xFFF9C972). [high]
- **`0xFFF33682`** `voice_file_info_popup` (`sub_FFF33682`) — Popup 5 for a voice file, one body per page: recording data (frequency, mode, RX/TX, power or S-meter text 0x2206, start time), own position, call signs with resolved names, received position, and file name, size and date. The page count comes from 0xFFF9C976. [high]
- **`0xFFF33A74`** `voice_player_page` (`sub_FFF33A74`) — Voice player screen 36 (page 19): file number and count, start date and time, frequency, mode, direction, repeater line, player state (0xB243), progress percent (0xB245), elapsed (0xB246) and total time (0xB24E) at 16000 bytes per second. [high]
- **`0xFFF33C9F`** `voice_recorder_page` (`sub_FFF33C9F`) — Recorder page for VOICE TX RECORD (screen 38, up to 90 s, title `(Tn)`) and DV Auto Reply (screen 3C, up to 10 s): state 0xB22C (0 stopped, 1 playing, 3 recording), progress, times, level meters 0xB190/0xB191 and the MIC gain box while 0xAF88 is set. [high]
- **`0xFFF33E95`** `file_info_names_resolve` (`sub_FFF33E95`) — Main-loop task that fills the two 16-character names 0x2260/0x2270 of the file popup once the call sign look-up has an answer, clears their pending flags 0x2280 and requests a redraw. [high]
- **`0xFFF34034`** `sd_card_info_page` (`sub_FFF34034`) — SD CARD INFO screen 76 (page 18): free and total size (sectors / 2048 as MB), the free part in percent, and the recording time left, free sectors x 32 / 1000 seconds. Without a card the fields stay blank and 0xB23B is 0. [high]
