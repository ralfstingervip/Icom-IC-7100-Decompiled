# Information in voice recorder files (main CPU)

A recording on the SD card is a normal WAV file (PCM, mono, 8000 Hz, 16 bit). The radio adds a `LIST`/`INFO` chunk with text: frequency, mode, RX or TX, date and time, own position, call signs, S-meter level and the position of the other station. The voice player shows these fields.

This part reads and checks the fields (0xFFF61746-0xFFF61DD3) and makes the texts when a recording is written (0xFFF61E07-0xFFF620A7). The writer that puts them together is 0xFFF62277, just behind this range.

## How it works

### Reading

`voice_info_read` checks `RIFF`/`WAVE`, reads the `fmt ` data (0xFFF6462B) and the length of the `data` chunk (0xFFF64684); the time in seconds is bytes / 16000. Then it searches the `LIST` chunk, reads at most 238 bytes into 0x1191D and splits them:

| Tag | Smallest length | Content |
|---|---|---|
| `INAM` | 0x46 | must begin with `IC-7100 Voice Recorder Data`; fields from +0x1D |
| `ICMT` | 0x5E | own position, altitude, call signs, level, position of the other station |

Files from another source simply have no such fields. Digits, letters and ranges of the positions and altitudes are checked; if something is wrong, dashes are shown.

### Result structure (0x90 bytes)

| Offset | Length | Field |
|---|---|---|
| +00, +01 | 1, 1 | valid, format good |
| +02 | 10 | frequency `nnn.nnn.nn` |
| +0D | 6 | mode, e.g. `USB-D ` |
| +14 | 2 | `RX` or `TX` |
| +17 | 10 | date `20YY-MM-DD` |
| +22 | 8 | time `HH:MM:SS` |
| +2B | 24 | own position `DD.MM.mmm'N DDD.MM.mmm'E` |
| +44 | 9 | own altitude |
| +4E, +57 | 8, 8 | two call signs |
| +60 | 5 | level text: TX RF power `"NNN% "` (`val*100/255`), RX S-meter from ROM table `0xFFF878A4[val]` (`"S0   "`..`"S9+60"`, index 255 = `"GPS-A"`) |
| +66, +7F | 24, 9 | position and altitude of the other station |
| +89 | | data from the `fmt ` chunk |
| +8C | u32 | length in seconds |

The text functions below count from the text block, which starts at +02.

### Writing

- Header: `fmt ` with 24 bytes in total: PCM, 1 channel, 8000 Hz, 16000 bytes/s, 2 bytes per sample, 16 bit.
- Unknown values: frequency `---.---.--`, mode `------`, position `--.--.---'- ---.--.---'-`, altitude `------.-m`; an altitude that does not fit is `******.*m`.
- The altitude is held in feet and converted to metres (0xFFF4A8FB).

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| 0x1191D | buffer for the LIST chunk, up to 238 bytes, protected by semaphore 10 | 0xFFF61C24 |
| 0x2300 | rows of the structure above, 0x94 bytes each, for the player | 0xFFF3360D |
| 0x1168C, 0x11694, 0x1169C | three call signs of 8 characters for the recorder | 0xFFF62132 |
| 0x17A8 | the TX voice memories (4 x 24 bytes) | `M14_sd_card_jobs.md` |

## Interfaces

- Reading: job 22 (0xFFF5E7DB) and the player 0xFFF6498D. Showing: `voice_file_info_layout` 0xFFF3360D, `voice_player_page` 0xFFF33A74.
- Writing: 0xFFF62277, 0xFFF621A7, 0xFFF62218, 0xFFF639A5.
- Conversion of positions: 0xFFF5B952 and 0xFFF5B8E1.
- No link to the other processors in this range.

## Open questions

*(None remaining: the 5-byte level text at `+60` (`+0x5E` in `ICMT`), formatted by `0xFFF621BF` via `0xFFF62277`, is `"NNN% "` (`(val * 100) / 255`) for TX recordings (`param_2 != 0`) and copied from ROM string pointer table `0xFFF878A4[val]` (`"S0   "`, `"S1   "`, ..., index 255 = `"GPS-A"`) for RX recordings (`param_2 == 0`).)*

## Functions

- **`0xFFF61746`** `position_text_check` (`sub_FFF61746`) — Checks the 24 characters of a position from a file: digits (leading spaces allowed in the degrees), N/S and E/W, minutes below 60 and degrees up to 90 and 180; the points and the quote sign are not tested. Copies it when good, with the leading spaces of the degrees changed to zeros, otherwise writes `--.--.---'- ---.--.---'-`. [high]
- **`0xFFF618E4`** `altitude_text_check` (`sub_FFF618E4`) — Checks a 9-character altitude `nnnnnn.nm` with optional sign and spaces; also accepts `******.*m`. Writes dashes when it is not valid. [high]
- **`0xFFF619E4`** `voice_info_parse_inam` (`sub_FFF619E4`) — Copies frequency, mode, RX/TX, date and time from their fixed places (+1D, +28, +2F, +32, +3D) in the `INAM` text to the text block. [high]
- **`0xFFF61A7F`** `voice_info_parse_icmt` (`sub_FFF61A7F`) — Takes own position and altitude, two call signs, the level and the position and altitude of the other station out of the `ICMT` text, with the two check functions. [high]
- **`0xFFF61B27`** `voice_info_parse_list` (`sub_FFF61B27`) — Goes through the sub-chunks of an `INFO` list with their little-endian lengths and hands `INAM` and `ICMT` to the parsers; returns 1 only when an `INAM` text starts with `IC-7100 Voice Recorder Data` and has at least 0x46 bytes. [high]
- **`0xFFF61C24`** `voice_info_read_list` (`sub_FFF61C24`) — Finds the `LIST` chunk of the file, reads up to 238 bytes into the shared buffer 0x1191D under semaphore 10 and parses it. [high]
- **`0xFFF61C7D`** `wav_header_check` (`sub_FFF61C7D`) — Reads the first 12 bytes and tests for `RIFF` and `WAVE`. [high]
- **`0xFFF61CBE`** `voice_info_read` (`sub_FFF61CBE`) — Fills the whole information structure from an open WAV file: header, format, length in seconds, text fields; blanks the texts when there is no usable `LIST` chunk. [high]
- **`0xFFF61D24`** `voice_info_has_name` (`sub_FFF61D24`) — True when at least one of frequency, mode, RX/TX, date and time is not blank; the player page then shows these fields, otherwise the file name. [high]
- **`0xFFF61D8C`** `voice_call_present` (`sub_FFF61D8C`) — True when an 8-character call sign is not `--------`. [high]
- **`0xFFF61DA0`** `voice_info_has_calls` (`sub_FFF61DA0`) — True when one of the two call signs in the text block (+4C, +55) is present; decides whether the player has a page for them. [high]
- **`0xFFF61DD3`** `voice_info_has_position` (`sub_FFF61DD3`) — True when position or altitude of the other station (+64, +7D) is not all dashes. [high]
- **`0xFFF61E07`** `put_le32` (`sub_FFF61E07`) — Stores a 32-bit number with the low byte first, as RIFF needs it, on this big-endian processor. [high]
- **`0xFFF61E2D`** `wav_fmt_chunk_build` (`sub_FFF61E2D`) — Builds the 24-byte `fmt ` chunk: PCM, mono, 8000 Hz, 16 bit. [high]
- **`0xFFF61E86`** `voice_date_text` (`sub_FFF61E86`) — Makes `20YY-MM-DD` from BCD bytes; with a second pointer also the short form `MMDD` for file names. [high]
- **`0xFFF61EDB`** `voice_time_text` (`sub_FFF61EDB`) — Makes `HH:MM:SS` from three BCD bytes. [high]
- **`0xFFF61F0F`** `voice_frequency_text` (`sub_FFF61F0F`) — Makes the 10-character frequency `nnn.nnn.nn` with leading spaces, or `---.---.--` when it is not known. [high]
- **`0xFFF61F85`** `voice_mode_text` (`sub_FFF61F85`) — Copies the 6-character mode name from ROM (LSB, USB, CW, CW-R, RTTY, RTTY-R, AM, FM, DV, WFM) and adds `-D` in data mode; `------` for unknown. [high]
- **`0xFFF61FCA`** `voice_rx_tx_text` (`sub_FFF61FCA`) — Writes the two characters `RX` or `TX` for the direction of the recording. [high]
- **`0xFFF61FDE`** `voice_position_text` (`sub_FFF61FDE`) — Writes a position as text, or the dashes when the binary latitude is 0xFF. [high]
- **`0xFFF6200A`** `position_to_file_text` (`sub_FFF6200A`) — Formats binary latitude and longitude as `DD.MM.mmm'N DDD.MM.mmm'E`, leading zeros of the degrees as spaces. [high]
- **`0xFFF62086`** `voice_altitude_text` (`sub_FFF62086`) — Writes the altitude, or `------.-m` for the value 0x7FFFFFFF (unknown). [high]
- **`0xFFF620A7`** `altitude_to_file_text` (`sub_FFF620A7`) — Converts feet to metres and formats sign, up to six digits and one decimal, right-aligned with `m`; `******.*m` when it does not fit. [high]
- **`0xFFF62132`** `voice_calls_blank` (`sub_FFF62132`) — Fills the three recorder call signs 0x1168C, 0x11694 and 0x1169C with spaces. No caller found. [high]
