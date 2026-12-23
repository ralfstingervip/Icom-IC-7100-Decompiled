# CI-V reception, dispatch and replies

This part takes the bytes that arrive on the CI-V line, recognises complete frames, finds the matching table entry and produces the answer. It also contains all functions that build reply data (one small function per readable command), the checks that decide whether a value may be read, the automatic detection of the baud rate and the unsolicited messages the radio sends by itself (transceive data, transmit status for antenna controllers, received D-STAR data).

The complete list of commands with their handlers is in `M02_civ_command_table_and_set_handlers.md`. The main-loop side (frame timeout, transmit scheduler, unsolicited message queue) is in part M01 at 0xFFF06F87 and 0xFFF070F8.

## How it works

### Frame format

| Direction | Bytes |
|---|---|
| request | `FE FE <radio C31D, default 88, or 00> <controller> <cmd> [<sub>] [data] FD` |
| data reply | `FE FE <controller> <radio> <cmd> [<sub>] [data] FD` |
| OK | `FE FE <controller> <radio> FB FD` |
| NG | `FE FE <controller> <radio> FA FD` |
| transceive | `FE FE 00 <radio> 00 <frequency> FD` and `FE FE 00 <radio> 01 <mode> <filter> FD` |
| antenna output (C432 = 1) | `FE FE 01 <radio> 1C 00 <tx> FD` and `FE FE 01 <radio> 1C 03 <freq> FD` |
| D-STAR auto output | `FE FE <8A43> <radio> 20 00/01/02 01 <data> FD` |

Address 00 is accepted only when transceive (C31E) is on. Commands `00` and `01` are executed but never answered. A frame may hold at most 0x77 bytes (one `FE` counted, `FD` not).

### Receive state machine (0xFFF0BE18)

8A3F counts the bytes of the frame: 0 waits for `FE`, 1 after the first `FE`, 2 after a matching address, then the bytes are stored in 89C0 + count until `FD`, which sets 8A3B b6 (frame ready). `FC` (jam) and framing errors discard the frame. The bus is one wire, so the radio hears its own transmission: every sent byte is kept in 8ABD and compared with the echo. If they differ, another station was sending; the radio sends five `FC` bytes and tries the frame again, up to five times (8A40).

### Automatic baud rate

With set item CI-V Baud Rate on Auto (C31C = 5) and nothing received yet, the falling edge of the receive line (IRQ2, vector 66) starts TPU2. Vector 117 then fires every 0x170 counts and checks the line. The first byte `FE` holds the line low for the start bit and one data bit, two bit times:

| Ticks while low | Selected rate | Code 8A38 |
|---|---|---|
| 0 | 19200 | 4 |
| 1 | 9600 | 3 |
| 2-4 | 4800 | 2 |
| 5-16 | 1200 | 1 |
| 17 and more | 300 | 0 |
| above 64 | no decision | - |

One tick is about 0.12 ms if TPU2 runs at PCLK/16 with PCLK = 49.152 MHz (inferred from the baud table at 0xFFF8826A).

### Dispatch (0xFFF0BA9F)

```mermaid
flowchart TD
 A[frame ready] --> B{command < 27 and in map 0xFFF7D3A8?}
 B -- no --> NG[FA]
 B -- yes --> C[search sub-command list, FE = no sub-command]
 C --> D{flags allow this state?}
 D -- no --> NG
 D -- yes --> E{data length}
 E -- "= read length and read builder exists" --> F[pre-check] --> G[build data reply]
 E -- "min..max write length" --> H[SD busy check, set handler]
 E -- other --> NG
 H -- 0 --> OK[FB]
 H -- "1 or 2" --> NG
```

Descriptor flags (first word of each 16-byte entry at 0xFFF7D4E0):

| Bits | Meaning |
|---|---|
| 31 | allowed in normal operation |
| 30 | allowed in adjustment mode (D5B7 = 1) |
| 29 | allowed while the tuner is tuning (DA92 b7 or 8912 b7) |
| 28 | allowed in standby (AAF8 = 3) |
| 27 | refused in DR mode while the SD card is busy |
| 26 | refused while the SD card is busy (0xFFF68CB4) |
| 25 | refused in the SD states of 0xFFF68CCA; after success open windows are closed (0xFFF1104E) |
| 24-23 | number of data bytes in a read request |
| 22-18 | smallest number of data bytes of a write |
| 17-11 | largest number of data bytes of a write |

### D-STAR data, command 20

| Sub | Data of `02` (read) and `01` (automatic output) | Length |
|---|---|---|
| `20 00` | two header flag groups from E9E4 (bits 7-3 and 2-0), caller call sign 8 + note 4, called station 8, RPT1 8, RPT2 8 | 38, or `FF` |
| `20 01` | message 20, caller call sign 8 + note 4 | 32, or `FF` |
| `20 02` | receive status byte from 0xFFF4E3C5 | 1 |

`20 0n 00 01` switches the automatic output on for the station that sent the command, `20 0n 00 00` switches it off.

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| 89C0-8A37 | receive buffer: 89C3 sender, 89C4 command, 89C5 sub-command / data | 0xFFF0BE18 |
| 8A38 | baud code 0-4 = 300, 1200, 4800, 9600, 19200 (5 = 38400, used for cloning) | 0xFFF0C0E9, table 0xFFF8826A |
| 8A39, 8A3A | power-on and power-off request | 0xFFF08933, 0xFFF0891C |
| 8A3B | b7 frame seen since baud detection, b6 frame ready, b5 sending, b4 repeat after collision, b3 reply pending, b2 reply armed | 0xFFF0BE18, 0xFFF0BE0D, 0xFFF0C168 |
| 8A3C | b7-b5 automatic output 20 00/01/02 enabled, b4 unsolicited frame in progress | 0xFFF0A45D ff. |
| 8A3D | b7 mode transceive due, b6 frequency transceive due, b5 `1C 00` due, b4 `1C 03` due | 0xFFF06EFF, 0xFFF0BDC3 |
| 8A3E | b7-b5 `20 00/01/02` output due | 0xFFF0B833 ff. |
| 8A3F | receive byte count | 0xFFF0BE18 |
| 8A40 | collision retry count | 0xFFF0BE18 |
| 8A43 | address that receives the `20` output | 0xFFF0A45D |
| 8A44- | transmit buffer | 0xFFF0AB97 |
| 8ABD | last byte sent, for the echo check | 0xFFF0BE18 |
| E9DF | DV unit fitted | many checks |
| E9E4-EA69 | received D-STAR header, caller and message | 0xFFF0B833, 0xFFF0B8D1 |
| 0x88250-0x88255 | SCI2 registers | 0xFFF0CAC9, 0xFFF06DD6 |
| 0x88130 | TPU2, baud measurement | 0xFFF0C0E9 |
| 0x8C041 b2 | receive pin level | 0xFFF0C0E9 |

## Interfaces

- Receive: the SCI2 interrupt calls 0xFFF0BE18 with data and status; vectors 66 and 117 measure the baud rate.
- Main loop: 0xFFF06F87 (M01) calls the dispatcher 0xFFF0BA9F and later transmits what 0xFFF0BE0D has armed.
- Meter values come from 0xFFF357DF, received D-STAR data from the E9xx block that the DV DSP part fills.
- When cloning is active (0374 not 0) the same SCI2 port belongs to the clone protocol, see `M02_clone_and_icf_files.md`.

## Open questions

- Resolved: `0xD5B1` (`15 05`) is written by `audio_gate_update` (`0xFFF18D60`, `M04_keyer_levels_and_audio_control.md`) as the un-muted audio-gate decision (`1` when noise + tone/voice/DV squelch are all open, also read by `qso_signal_received`, `0xFFF6F186`).
- Resolved: in `0xFFF0B833`, when `0xE9E7 b7` is clear, the two leading bytes of `20 00` split received D-STAR header flag byte 1 (`0xE9E4`, `M10_dv_callsigns_and_reception.md`): byte 0 = `0xE9E4 >> 3` (upper 5 header flags: data/voice, repeater, interrupt/BK, control, urgent/EMR) and byte 1 = `0xE9E4 & 7` (low 3-bit response/relay code 0-7); when `0xE9E7 b7` is set (no data), a single byte `0xFF` is sent.

## Functions

- **`0xFFF0A6E2`** `civ_check_ok` (`sub_FFF0A6E2`) — Default read pre-check of the command table: returns 0, reading always allowed. [high]
- **`0xFFF0A6E5`** `civ_check_not_weather_offset` (`sub_FFF0A6E5`) — Pre-check of `0C`: returns the weather mode flag BF34 (0xFFF435AA), so the duplex offset cannot be read while a weather channel is received. [high]
- **`0xFFF0A6E9`** `civ_check_step_available` (`sub_FFF0A6E9`) — Pre-check of `10`: refuses in DR mode (BF33) and in weather mode (BF34), where no tuning step exists. [high]
- **`0xFFF0A708`** `civ_check_not_blank` (`sub_FFF0A708`) — Pre-check of `0F`, `14 0A`, `16 42/43/4B`: returns D3BE b7, set on a blank memory channel. [high]
- **`0xFFF0A716`** `civ_check_dsql` (`sub_FFF0A716`) — Pre-check of `16 5B`: refuses on a blank channel and in a radio without DV unit (E9DF = 0). [high]
- **`0xFFF0A730`** `civ_check_rf_frontend` (`sub_FFF0A730`) — Pre-check of `11` and `16 02`: jumps to 0xFFF3F6A2, nonzero when attenuator and preamp do not apply. [high]
- **`0xFFF0A734`** `civ_check_pbt` (`sub_FFF0A734`) — Pre-check of `14 07` and `14 08` (entry 0xA737): applies the same test as the setter 0xFFF0860D, i.e. digital twin PBT must exist in the present mode (3462 = 1). [high]
- **`0xFFF0A775`** `civ_check_agc` (`sub_FFF0A775`) — Pre-check of `16 12`: returns D5F1 b7 of the active-receiver copy, the blank flag. [high]
- **`0xFFF0A784`** `civ_check_ok_auto_notch` (`sub_FFF0A784`) — Pre-check of `16 41`: always returns 0, auto notch state can be read in every mode. [high]
- **`0xFFF0A787`** `civ_check_ok_manual_notch` (`sub_FFF0A787`) — Always returns 0 for `16 48`; the manual notch state is readable even in modes without a notch. [high]
- **`0xFFF0A78A`** `civ_check_ok_vsc` (`sub_FFF0A78A`) — Returns 0 without testing anything, so the VSC switch (`16 4C`) is always readable. [high]
- **`0xFFF0A78D`** `civ_check_memory_number` (`sub_FFF0A78D`) — Pre-check of `1A 00`: parses bank 1-5 (0xFFF073D9) and channel 1-109 (0xFFF0738E) of the read request. [high]
- **`0xFFF0A7B1`** `civ_check_band_stack_number` (`sub_FFF0A7B1`) — Pre-check of `1A 01`: validates band 1-13 and register 1-3 with 0xFFF075B0. [high]
- **`0xFFF0A7C2`** `civ_check_keyer_number` (`sub_FFF0A7C2`) — Pre-check of `1A 02`: keyer memory number must parse as 1-4 (0xFFF07836). [high]
- **`0xFFF0A7CD`** `civ_check_filter_width` (`sub_FFF0A7CD`) — Pre-check of `1A 03`: refuses when 3462 is not 1, i.e. when the mode has fixed filters. [high]
- **`0xFFF0A7DB`** `civ_check_agc_time` (`sub_FFF0A7DB`) — Pre-check of `1A 04`: refuses for mode groups 4, 5 and 6 (FM, DV, WFM). [high]
- **`0xFFF0A7F9`** `civ_check_set_item` (`sub_FFF0A7F9`) — Pre-check of `1A 05`: the item number must exist (0xFFF08C88), and the duplex-offset item is refused in weather mode (BF34). [high]
- **`0xFFF0A830`** `civ_check_data_mode` (`sub_FFF0A830`) — Pre-check of `1A 06`: refuses on a blank channel and in weather mode (BF34). [high]
- **`0xFFF0A84B`** `civ_check_dv_record` (`sub_FFF0A84B`) — Pre-check of `1B 07` and `1F 01`: refuses on a blank channel, without DV unit and in weather mode (BF34). [high]
- **`0xFFF0A872`** `civ_check_dv_unit` (`sub_FFF0A872`) — Pre-check of `1F 00` and `1F 02`: returns 1 when E9DF says that no DV unit is fitted. [high]
- **`0xFFF0A880`** `civ_check_dv_output` (`sub_FFF0A880`) — Pre-check of `20 00/01/02`: the sub byte must be 00 (output setting) or 02 (data) and the DV unit must be present. [high]
- **`0xFFF0A89F`** `civ_check_filter_shape` (`sub_FFF0A89F`) — Pre-check of `16 56`: refuses when 0xFFF1A920 returns 0xFF for the current mode and filter. [high]
- **`0xFFF0A8D4`** `civ_check_tone` (`sub_FFF0A8D4`) — Pre-check of `1B 00/01/02`: refuses on a blank channel, in DR mode and in weather mode (BF34). [high]
- **`0xFFF0A8FD`** `civ_check_ok_adjust_status` (`sub_FFF0A8FD`) — Returns 0; the restriction of `1A E4` to adjustment mode comes from its descriptor flag, not from this check. [high]
- **`0xFFF0A900`** `civ_check_notch_width` (`sub_FFF0A900`) — Pre-check of `16 57`: refuses when 0xFFF2149F finds no notch width slot for the current mode group. [high]
- **`0xFFF0A918`** `civ_check_tuner` (`sub_FFF0A918`) — Pre-check of `1C 01`: jumps to 0xFFF425CF, nonzero when no tuner is usable. [high]
- **`0xFFF0A91C`** `civ_check_tx_freq` (`sub_FFF0A91C`) — Pre-check of `1C 03`: returns the weather mode flag BF34 from 0xFFF435AA. [high]
- **`0xFFF0A920`** `count_tx_bands` (`sub_FFF0A920`) — Counts the 8-byte lower/upper pairs of the transmit band table at 06F0 until a first byte of 0xFF; used by `1E 00` and `1E 01`. [high]
- **`0xFFF0A937`** `civ_check_ok_band_count` (`sub_FFF0A937`) — Returns 0 because the transmit band count (`1E 00`) exists in every operating state. [high]
- **`0xFFF0A93A`** `civ_check_tx_band_number` (`sub_FFF0A93A`) — Pre-check of `1E 01`: BCD number must lie between 1 and the count from 0xFFF0A920. [high]
- **`0xFFF0A95B`** `civ_check_ok_user_band_count` (`sub_FFF0A95B`) — Returns 0; `1E 02` only reports the fixed number of user band edges. [high]
- **`0xFFF0A95E`** `civ_check_user_band_number` (`sub_FFF0A95E`) — Pre-check of `1E 03`: BCD number must be 1-30. [high]
- **`0xFFF0A97C`** `civ_check_rit` (`sub_FFF0A97C`) — Pre-check of `21 00`: jumps to 0xFFF435AA, no RIT readout in weather mode (BF34). [high]
- **`0xFFF0A980`** `civ_check_rit_switch` (`sub_FFF0A980`) — Pre-check of `21 01`: jumps to 0xFFF435AA, like the RIT frequency check but a separate stub. [high]
- **`0xFFF0A984`** `civ_check_sel_unsel` (`sub_FFF0A984`) — Pre-check of `25` and `26`: selector byte must be 0 or 1; only selector 1 (unselected VFO) is also refused when 0xFFF0A5E1 blocks it. [high]
- **`0xFFF0A9AF`** `civ_put_freq_bcd` (`sub_FFF0A9AF`) — Writes a frequency as 5 BCD bytes, least significant pair first, or 4 bytes when the `731` compatibility length is chosen and the 100 MHz byte is zero. Returns the advanced write pointer. [high]
- **`0xFFF0A9E5`** `civ_put_mode_filter` (`sub_FFF0A9E5`) — Writes the CI-V mode code (table 0xFFF98187) and, when the second argument is nonzero, filter number 1-3; a DV record is reported as FM when no DV unit is fitted. Returns the advanced write pointer. [high]
- **`0xFFF0AA18`** `civ_put_mode_data_filter` (`sub_FFF0AA18`) — Writes mode code, data-mode flag and filter number, the three-byte form of command 26 and of the memory record, and returns the next pointer. [high]
- **`0xFFF0AA3B`** `civ_put_dup_tone_dsql` (`sub_FFF0AA3B`) — Writes three bytes of a channel record: data mode, duplex in the high nibble with tone type in the low nibble, and digital squelch in the high nibble; returns the next pointer. [high]
- **`0xFFF0AA62`** `civ_put_tone_freq` (`sub_FFF0AA62`) — Writes `00` and the tone frequency in 0.1 Hz as two BCD bytes, from tone table 0xFFF885F6, and returns the next pointer. [high]
- **`0xFFF0AA8C`** `civ_put_dtcs` (`sub_FFF0AA8C`) — Writes the polarity byte (TX high nibble, RX low nibble) and the three octal digits of the DTCS code from table 0xFFF8867C, and returns the next pointer. [high]
- **`0xFFF0AAB4`** `civ_put_csql` (`sub_FFF0AAB4`) — Writes the digital code squelch value D5CF style byte of the record as one BCD byte and returns the next pointer. [high]
- **`0xFFF0AAC6`** `civ_put_offset` (`sub_FFF0AAC6`) — Converts the duplex offset (in Hz) to 5 BCD bytes and writes the three 100 Hz-to-10 MHz bytes, least significant pair first (dropping the 1 Hz and 100 MHz pairs); returns the next pointer. [high]
- **`0xFFF0AAE7`** `civ_put_callsign8` (`sub_FFF0AAE7`) — Expands a packed 7-byte call sign to 8 characters with 0xFFF57B6D and returns the pointer advanced by 8. [high]
- **`0xFFF0AAF5`** `civ_put_signed_khz` (`sub_FFF0AAF5`) — Multiplies a signed kHz value's magnitude by 1000, writes three BCD bytes via 0xFFF0AAC6 followed by a sign byte (0 plus, 1 minus), and returns the next pointer; used for the split offset item. [high]
- **`0xFFF0AB3C`** `civ_put_channel_record` (`sub_FFF0AB3C`) — Builds the 47-byte CI-V form of a 36-byte operating record by calling the field writers for frequency, mode, duplex/tone, tones, DTCS, CSQL, offset and three call signs. [high]
- **`0xFFF0AB97`** `civ_begin_frame` (`sub_FFF0AB97`) — Starts a frame in the transmit buffer 8A44: `FE FE`, destination (the given address, or the requester 89C3 for -1), own address C31D and the command byte. Returns the pointer for the data. [high]
- **`0xFFF0ABCD`** `civ_put_bcd_byte` (`sub_FFF0ABCD`) — Writes a value 0-99 as one BCD byte and returns the next position. [high]
- **`0xFFF0ABDF`** `civ_put_bcd_0_255` (`sub_FFF0ABDF`) — Writes a level 0-255 as two BCD bytes `0x xx` and returns the next position. [high]
- **`0xFFF0ABEF`** `civ_send_transceive_freq` (`sub_FFF0ABEF`) — Builds the unsolicited `00` frame with the displayed frequency 084C (4 bytes when C31F is set and it fits) for address 00 (transceive); the shared tail at 0xFFF0ABC9 appends `FD`. [high]
- **`0xFFF0AC11`** `civ_send_transceive_mode` (`sub_FFF0AC11`) — Builds the unsolicited `01` frame with mode and filter for address 00. [high]
- **`0xFFF0AC37`** `civ_send_tx_status` (`sub_FFF0AC37`) — Builds an unsolicited `1C 00` frame for address 01 with the transmit state, used by the antenna-controller output. [high]
- **`0xFFF0AC49`** `civ_send_tx_freq` (`sub_FFF0AC49`) — Builds an unsolicited `1C 03` frame for address 01 with the transmit frequency. [high]
- **`0xFFF0AC5C`** `civ_send_rx_calls` (`sub_FFF0AC5C`) — Builds the automatic `20 00 01` frame with the received D-STAR call signs for the address kept in 8A43. [high]
- **`0xFFF0AC7A`** `civ_send_rx_message` (`sub_FFF0AC7A`) — Builds the automatic `20 01 01` frame with the received DV message. [high]
- **`0xFFF0AC98`** `civ_send_rx_status` (`sub_FFF0AC98`) — Builds the automatic `20 02 01` frame with the DV receive status byte. [high]
- **`0xFFF0ACB6`** `civ_build_ok` (`sub_FFF0ACB6`) — Builds the reply frame with `FB` in place of the command. [high]
- **`0xFFF0ACBA`** `civ_build_ng` (`sub_FFF0ACBA`) — Builds the reply frame with `FA`; also the common tail of 0xFFF0ACB6. [high]
- **`0xFFF0ACC8`** `civ_read_02_band_edges` (`sub_FFF0ACC8`) — Reply to `02`: lower and upper edge of the receive band that holds the displayed frequency (pairs at 066C), separated by `2D`. For a blank channel the default frequency from AF20 is used. [high]
- **`0xFFF0AD23`** `civ_read_03_frequency` (`sub_FFF0AD23`) — Reply to `03`: frequency of the active record, or a single `FF` on a blank channel. [high]
- **`0xFFF0AD41`** `civ_read_04_mode` (`sub_FFF0AD41`) — Reply to `04`: mode and filter, or `FF` on a blank channel. [high]
- **`0xFFF0AD6C`** `civ_read_0C_offset` (`sub_FFF0AD6C`) — Reply to `0C`: duplex offset of the active record in 100 Hz units, or `FF` on a blank channel. [high]
- **`0xFFF0AD93`** `civ_read_0F_split_duplex` (`sub_FFF0AD93`) — Reply to `0F`: `01` when split is on, otherwise `00`, `11` or `12` for simplex, DUP- or DUP+. [high]
- **`0xFFF0ADF0`** `civ_read_10_step` (`sub_FFF0ADF0`) — Reply to `10`: 0 when the programmed step is off, step index + 1 from C177, or 12 for MHz tuning. [high]
- **`0xFFF0AE2F`** `civ_read_15_01_squelch` (`sub_FFF0AE2F`) — Reply to `15 01`: 1 when the squelch is open according to 0xFFF18BBE or D5B0. [high]
- **`0xFFF0AE55`** `civ_read_15_meter` (`sub_FFF0AE55`) — Entries for the meters, all through 0xFFF357DF(selector) as 0-255: 0xAE55 `15 02` S meter (selector 0), 0xAE78 `11` power, 0xAE7C `12` SWR, 0xAE80 `13` ALC, 0xAE83 `14` COMP, 0xAE86 `15` Vd, 0xAE89 `16` Id. Entry 0xAE59 `15 05` returns the second squelch state, based on D5B1. [high]
- **`0xFFF0AE9E`** `civ_read_19_id` (`sub_FFF0AE9E`) — Reply to `19 00`: the fixed address byte 0x88 of the IC-7100, independent of the address set in C31D. [high]
- **`0xFFF0AEAB`** `civ_read_11_attenuator` (`sub_FFF0AEAB`) — Reply to `11`: `12` when D600 b5 is set, else `00`. [high]
- **`0xFFF0AEC3`** `civ_read_14_01_af` (`sub_FFF0AEC3`) — Reply to `14 01`: AF volume D5BB. [high]
- **`0xFFF0AECE`** `civ_read_14_02_rf` (`sub_FFF0AECE`) — Reply to `14 02`: RF gain D5BD. [high]
- **`0xFFF0AED9`** `civ_read_14_03_sql` (`sub_FFF0AED9`) — Reply to `14 03`: squelch level D5BE. [high]
- **`0xFFF0AEE4`** `civ_read_14_06_nr` (`sub_FFF0AEE4`) — Reply to `14 06`: NR level 0-15 (0xFFF10D4C) scaled back to 0-255. [high]
- **`0xFFF0AEFC`** `civ_read_14_09_pitch` (`sub_FFF0AEFC`) — Reply to `14 09`: (C0D3 - 300) / 5 gives 0-120, scaled to 0-255. [high]
- **`0xFFF0AF23`** `civ_read_14_0A_power` (`sub_FFF0AF23`) — Reply to `14 0A`: RF power setting D5BC. [high]
- **`0xFFF0AF2E`** `civ_read_14_0B_mic` (`sub_FFF0AF2E`) — Reply to `14 0B`: microphone gain C0D1. [high]
- **`0xFFF0AF39`** `civ_read_14_0C_key_speed` (`sub_FFF0AF39`) — Reply to `14 0C`: keyer speed C0D2. [high]
- **`0xFFF0AF44`** `civ_read_14_0D_notch` (`sub_FFF0AF44`) — Reply to `14 0D`: manual notch position from 0xFFF214F3(0). [high]
- **`0xFFF0AF57`** `civ_read_14_scaled_item` (`sub_FFF0AF57`) — Eight entries (0xAF57 to 0xAF81, 6 bytes apart) for `14 0E, 0F, 12, 15, 16, 17, 18, 19`: loads the item's table row and scales its value from minimum-maximum to 0-255 with 0xFFF0730B. [high]
- **`0xFFF0AFC2`** `civ_read_14_pbt` (`sub_FFF0AFC2`) — Reply to `14 07` and `14 08` (entry 0xAFC5): converts the stored signed inner or outer PBT shift back to 0-255 with 128 as centre. [high]
- **`0xFFF0AFFB`** `civ_read_16_02_preamp` (`sub_FFF0AFFB`) — Reply to `16 02`: maps the front-end state of 0xFFF36708 (0-7, band dependent) through 0xFFF98191 to 0 off, 1 P.AMP1/on or 2 P.AMP2. [high]
- **`0xFFF0B028`** `civ_read_16_12_agc` (`sub_FFF0B028`) — Reply to `16 12`: AGC selection D5FF + 1. [high]
- **`0xFFF0B036`** `civ_read_16_22_nb` (`sub_FFF0B036`) — Reply to `16 22`: noise blanker switch C0CF b1. [high]
- **`0xFFF0B045`** `civ_read_16_40_nr` (`sub_FFF0B045`) — Reply to `16 40`: noise reduction switch from 0xFFF1ED5E (separate flag D0F6 in DR mode). [high]
- **`0xFFF0B055`** `civ_read_16_41_auto_notch` (`sub_FFF0B055`) — Reply to `16 41`: 1 when the notch type C0D8 is 1. [high]
- **`0xFFF0B065`** `civ_read_16_42_tone` (`sub_FFF0B065`) — Reply to `16 42`: 1 when the tone type of the active record is 1, repeater tone. [high]
- **`0xFFF0B07B`** `civ_read_16_43_tsql` (`sub_FFF0B07B`) — Reply to `16 43`: 1 when the tone type is 2, TSQL. [high]
- **`0xFFF0B091`** `civ_read_16_44_comp` (`sub_FFF0B091`) — Reply to `16 44`: speech compressor switch C0D0 b6. [high]
- **`0xFFF0B0A1`** `civ_read_16_45_monitor` (`sub_FFF0B0A1`) — Reply to `16 45`: monitor switch C2B3. [high]
- **`0xFFF0B0AD`** `civ_read_16_46_vox` (`sub_FFF0B0AD`) — Reply to `16 46`: VOX switch C0D0 b7. [high]
- **`0xFFF0B0BD`** `civ_read_16_47_bkin` (`sub_FFF0B0BD`) — Reply to `16 47`: break-in selection C0D5 (0-2). [high]
- **`0xFFF0B0C9`** `civ_read_16_48_manual_notch` (`sub_FFF0B0C9`) — Reply to `16 48`: 1 when the notch type C0D8 is 2. [high]
- **`0xFFF0B0D9`** `civ_read_16_4B_dtcs` (`sub_FFF0B0D9`) — Reply to `16 4B`: 1 when the tone type is 3, DTCS. [high]
- **`0xFFF0B0EF`** `civ_read_16_4C_vsc` (`sub_FFF0B0EF`) — Reply to `16 4C`: voice squelch control switch C0D0 b4. [high]
- **`0xFFF0B0FF`** `civ_read_16_4F_twin_peak` (`sub_FFF0B0FF`) — Reply to `16 4F`: twin peak filter item C40B. [high]
- **`0xFFF0B10D`** `civ_read_16_50_lock` (`sub_FFF0B10D`) — Reply to `16 50`: lock state from C0CF b4 or b3, whichever C2CC (dial lock / panel lock) selects. [high]
- **`0xFFF0B136`** `civ_read_16_5B_dsql` (`sub_FFF0B136`) — Reply to `16 5B`: digital squelch type from bits 4-3 of the active record (0 off, 1 DSQL, 2 CSQL). [high]
- **`0xFFF0B146`** `civ_read_1A_00_memory` (`sub_FFF0B146`) — Reply to `1A 00`: bank, channel and then `FF` for an empty channel, or split/select byte, two 47-byte records and the 16-character name in which 0xFC is replaced by 0xFF. [high]
- **`0xFFF0B1DC`** `civ_read_1A_01_band_stack` (`sub_FFF0B1DC`) — Reply to `1A 01`: reads the 0x24-byte band stacking register from non-volatile memory (address from 0xFFF06BB6) and sends it as an operating record. [high]
- **`0xFFF0B216`** `civ_read_1A_02_keyer` (`sub_FFF0B216`) — Reply to `1A 02`: the 70 characters of the keyer memory. [high]
- **`0xFFF0B238`** `civ_read_1A_03_filter_width` (`sub_FFF0B238`) — Reply to `1A 03`: width index from C142[group*3 + filter] as BCD. [high]
- **`0xFFF0B270`** `civ_read_1A_04_agc_time` (`sub_FFF0B270`) — Reply to `1A 04`: AGC time constant from C17E[group*3 + speed] as BCD. [high]
- **`0xFFF0B29E`** `civ_read_1A_05_group0` (`sub_FFF0B29E`) — Reads a quick-menu item of table 0xFFF87280, writes it as one or two BCD bytes according to its type and returns the next pointer. [high]
- **`0xFFF0B2CD`** `civ_read_1A_05_group2` (`sub_FFF0B2CD`) — Reads the text and multi-byte items: duplex offset, signed split offset, text strings and the 15-byte own position (unknown altitude is sent as FF bytes). [high]
- **`0xFFF0B3EB`** `civ_read_1A_05_group1` (`sub_FFF0B3EB`) — Reads a set-mode item of table 0xFFF81D1C and encodes it by type: BCD byte, 0-255 pair, 4-digit number, UTC offset, packed bandwidth pair, HPF/LPF pair, alarm area, date, time or GPS-A symbol. [high]
- **`0xFFF0B55D`** `civ_read_1A_05` (`sub_FFF0B55D`) — Reply to `1A 05`: copies the 4-digit item number to the reply, looks it up with 0xFFF08C88 and continues in the reader for its group. [high]
- **`0xFFF0B5AD`** `civ_read_1A_06_data_mode` (`sub_FFF0B5AD`) — Reply to `1A 06`: data-mode flag and filter number, with filter 0 when data mode is off. [high]
- **`0xFFF0B5E2`** `civ_read_16_58_tx_bw` (`sub_FFF0B5E2`) — Reply to `16 58`: SSB transmit bandwidth from C0D6, second byte when the compressor is on. [high]
- **`0xFFF0B5FB`** `civ_read_16_56_filter_shape` (`sub_FFF0B5FB`) — Reply to `16 56`: shape byte of the current mode and filter from 0xFFF1A920. [high]
- **`0xFFF0B635`** `civ_read_16_57_notch_width` (`sub_FFF0B635`) — Reply to `16 57`: manual notch width from 0xFFF214B1. [high]
- **`0xFFF0B653`** `civ_read_1A_E4_adjust_status` (`sub_FFF0B653`) — Reply to `1A E4`: status byte 2C1D of the adjustment sequencer. [high]
- **`0xFFF0B65F`** `civ_read_1B_00_tone` (`sub_FFF0B65F`) — Reply to `1B 00`: repeater tone frequency of index D5C8 in the active record. [high]
- **`0xFFF0B66A`** `civ_read_1B_01_tsql` (`sub_FFF0B66A`) — Reply to `1B 01`: TSQL tone frequency of the record's second tone index. [high]
- **`0xFFF0B675`** `civ_read_1B_02_dtcs` (`sub_FFF0B675`) — Reply to `1B 02`: DTCS polarity and code of the active record. [high]
- **`0xFFF0B68C`** `civ_read_1B_07_csql` (`sub_FFF0B68C`) — Reply to `1B 07`: digital code squelch code of the active record. [high]
- **`0xFFF0B6A4`** `civ_read_1C_00_tx` (`sub_FFF0B6A4`) — Reply to `1C 00`: transmit state D5A8 b7. [high]
- **`0xFFF0B6B3`** `civ_read_1C_01_tuner` (`sub_FFF0B6B3`) — Reply to `1C 01`: result of 0xFFF09FD2 (0 off, 1 on, 2 tuning). [high]
- **`0xFFF0B6C2`** `civ_read_1C_02_xfc` (`sub_FFF0B6C2`) — Reply to `1C 02`: transmit frequency monitor state D5A8 b6. [high]
- **`0xFFF0B6D1`** `civ_read_1C_03_tx_freq` (`sub_FFF0B6D1`) — Reply to `1C 03`: transmit frequency including split/duplex from 0xFFF3F6B0, or from 0xFFF36E39 while 0xFFF36E17 reports a special state; `FF` on a blank channel. Always 5 bytes. [high]
- **`0xFFF0B706`** `civ_read_1C_04_ant_output` (`sub_FFF0B706`) — Reply to `1C 04`: setting C432. [high]
- **`0xFFF0B714`** `civ_read_1E_00_band_count` (`sub_FFF0B714`) — Reply to `1E 00`: number of transmit bands from 0xFFF0A920 as BCD. [high]
- **`0xFFF0B727`** `civ_read_1E_01_band_edges` (`sub_FFF0B727`) — Reply to `1E 01 nn`: lower edge, `2D`, upper edge of transmit band nn from table 06F0. [high]
- **`0xFFF0B75E`** `civ_read_1E_02_user_band_count` (`sub_FFF0B75E`) — Reply to `1E 02`: the constant 30, the number of user band-edge entries. [high]
- **`0xFFF0B771`** `civ_read_1E_03_user_band_edges` (`sub_FFF0B771`) — Reply to `1E 03 nn`: user band edges nn from C1C0, or `FF` when unused. [high]
- **`0xFFF0B7BF`** `civ_read_1F_00_my_call` (`sub_FFF0B7BF`) — Reply to `1F 00`: 12 characters MY call and note. [high]
- **`0xFFF0B7D5`** `civ_read_1F_01_ur_r1_r2` (`sub_FFF0B7D5`) — Reply to `1F 01`: 24 characters UR, R1 and R2 unpacked from the active record. [high]
- **`0xFFF0B80F`** `civ_read_1F_02_tx_message` (`sub_FFF0B80F`) — Reply to `1F 02`: 20-character transmit message of the selected slot, or `FF` when none is selected. [high]
- **`0xFFF0B833`** `civ_put_rx_calls` (`sub_FFF0B833`) — Writes the body of `20 00 01`/`20 00 02`: two header flag bytes from E9E4, caller call and note (12, E9F4), called station (8, EA10), RPT1 (8, EA00) and RPT2 (8, EA08), or `FF` when nothing was received (E9E7 b7). Clears the pending flag 8A3E b7. [high]
- **`0xFFF0B8A1`** `civ_read_20_00` (`sub_FFF0B8A1`) — Reply to `20 00`: sub byte 00 returns the auto-output setting 8A3C b7, 02 returns the call signs with 0xFFF0B833. [high]
- **`0xFFF0B8D1`** `civ_put_rx_message` (`sub_FFF0B8D1`) — Writes the received DV message (20 characters at EA56) and the caller (12 characters at E9E8), or `FF` if E9E7 b6 says none; clears 8A3E b6 and returns the next pointer. [high]
- **`0xFFF0B911`** `civ_read_20_01` (`sub_FFF0B911`) — Reply to `20 01`: sub byte 00 returns the setting 8A3C b6, 02 the message data from 0xFFF0B8D1. [high]
- **`0xFFF0B941`** `civ_put_rx_status` (`sub_FFF0B941`) — Samples the DV receive status with 0xFFF4E3C5, stores it in D617 and writes it as the one-byte body of `20 02`. [high]
- **`0xFFF0B961`** `civ_read_20_02` (`sub_FFF0B961`) — Reply to `20 02`: sub byte 00 returns the setting 8A3C b5, 02 the status from 0xFFF0B941. [high]
- **`0xFFF0B991`** `civ_read_21_00_rit` (`sub_FFF0B991`) — Reply to `21 00`: RIT offset as two BCD bytes, least significant first, and a sign byte (tail at 0xFFF0AB14). [high]
- **`0xFFF0B9A2`** `civ_read_21_01_rit_on` (`sub_FFF0B9A2`) — Reply to `21 01`: RIT switch from 0xFFF2165E. [high]
- **`0xFFF0B9B2`** `civ_read_25_freq` (`sub_FFF0B9B2`) — Reply to `25 nn`: selector and frequency of the selected (0) or unselected (1) VFO record, or `FF` on a blank channel. [high]
- **`0xFFF0BA0F`** `civ_read_26_mode` (`sub_FFF0BA0F`) — Reply to `26 nn`: selector, mode, data mode and filter of the selected or unselected VFO, or `FF` on a blank channel. [high]
- **`0xFFF0BA65`** `civ_send_read_reply` (`sub_FFF0BA65`) — Starts a frame for the requester, echoes command and sub-command bytes, calls the read builder of the descriptor, appends `FD` and arms the reply. [high]
- **`0xFFF0BA9F`** `civ_dispatch_command` (`sub_FFF0BA9F`) — Command dispatcher: takes command 89C4, finds the row in map 0xFFF7D3A8, searches the sub-command list (terminated by `FD`, `FE` = none), checks the normal operation / adjustment mode / standby flags (b31, b30, b28) of the descriptor in 0xFFF7D4E0, compares the number of data bytes with the read, minimum and maximum write lengths and runs 0xFFF0BD6A or 0xFFF0BBF7. Unknown commands get NG; commands above 0xEF are ignored. [high]
- **`0xFFF0BB8D`** `civ_flag_blocks_when_busy` (`sub_FFF0BB8D`) — Tests descriptor flag bits b27 (only with BF33 set) and b26 and returns 1 when the command must be refused during SD-card activity. [med]
- **`0xFFF0BBB4`** `civ_refused_by_sd` (`sub_FFF0BBB4`) — Returns 1 when an SD-card job blocks the command: 0xFFF68CB4 busy with load/save state 11C58 = 0xD or 0xE, or 0xFFF68CCA together with descriptor flag b25. [med]
- **`0xFFF0BBF7`** `civ_execute_set` (`sub_FFF0BBF7`) — Runs a set command: evaluates busy guards (tuner, SD card, SWR measurement; none in standby), cancels a pending key press (0xFFF1EC80), returns from a priority-watch channel, calls the set handler and answers by its result (0 OK, 1 or 2 NG). Closes or redraws open screens that the command invalidates. Commands `00` and `01` are never answered. [high]
- **`0xFFF0BD6A`** `civ_execute_read` (`sub_FFF0BD6A`) — Runs a read command: exits priority watch if active (0xFFF36DF5 -> 0xFFF36D10), calls the descriptor's pre-check and sends either the data reply (0xFFF0BA65, arming it and calling 0xFFF24386) or NG. [high]
- **`0xFFF0BDAD`** `civ_refresh_after_change` (`sub_FFF0BDAD`) — Calls the five refresh routines 0xFFF238F8, 0xFFF22661, 0xFFF226EA, 0xFFF373DE and 0xFFF11097 so that screens and pop-ups show the state changed over CI-V. [med]
- **`0xFFF0BDC3`** `civ_reply_ok` (`sub_FFF0BDC3`) — Finishes a successful set command: refreshes the display unless the radio is in standby (AAF8 = 3), clears the pending transceive flags 8A3D b7-b6, sends `FB` unless the command was the transceive `00`/`01`, and calls 0xFFF24386 (sets AB02 b7, inferred: user-activity flag). [med]
- **`0xFFF0BDF1`** `civ_reply_ng_clear_transceive` (`sub_FFF0BDF1`) — Clears the pending transceive flags 8A3D b7-b6 and continues in 0xFFF0BDFB (skipping `FA` for commands `00`/`01`); used when a handler returned 1. [high]
- **`0xFFF0BDFB`** `civ_reply_ng` (`sub_FFF0BDFB`) — Builds the `FA` frame and arms it, unless the command was `00` or `01`. [high]
- **`0xFFF0BE0D`** `civ_arm_reply` (`sub_FFF0BE0D`) — Sets bits 3 and 2 of 8A3B: a reply is waiting for the transmit scheduler at 0xFFF070F8. [high]
- **`0xFFF0BE18`** `civ_rx_isr_byte` (`sub_FFF0BE18`) — Receive state machine, called by the SCI2 receive interrupt with data and status. Collects `FE FE to from cmd ... FD` in 89C0.. with count 8A3F, accepts own address C31D or 00 when transceive is on, drops frames with framing errors. Of a frame longer than 0x77 bytes the rest is not stored and the count stays at 0x78, which the length check of 0xFFF0BA9F refuses. While the radio transmits it compares each echoed byte with 8ABD and on a mismatch sends five jam bytes `FC` and schedules a retry (at most 5). [high]
- **`0xFFF0C01C`** `civ_link_busy` (`sub_FFF0C01C`) — Returns 1 while a reply is pending (8A3B b3), a frame is being sent (b5) or bytes of a frame have been collected (8A3F not 0). [high]
- **`0xFFF0C03A`** `civ_start_edge_isr` (`isr_vec_066`) — Vector 66, IRQ2 on the falling edge of the CI-V receive line: arms the TPU2 compare (0xFFF0C0E9) to measure the low time of the start pattern and masks further edges. In standby (AAF8 = 3, input P34 high) it measures only if no frame has been seen yet (8A3B b7 = 0) and switches the SCI2 receiver on; in state AAF8 = 2 it measures nothing and only goes to state 3 when P34 is high. [high]
- **`0xFFF0C0E9`** `civ_baud_measure_isr` (`isr_vec_117`) — Vector 117, TPU2 compare every 0x170 counts: counts ticks while the receive pin (port 0x8C041 b2) stays low and, at the rising edge, selects 19200, 9600, 4800, 1200 or 300 baud for 0, 1, 2-4, 5-16 or 17 and more ticks; gives up after 0x40. [high]
- **`0xFFF0C168`** `civ_tx_active` (`sub_FFF0C168`) — Returns 1 when 8A3B b5 (sending) or b3 (reply pending) is set. [high]
