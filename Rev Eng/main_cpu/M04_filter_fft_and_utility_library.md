# RTTY tuning spectrum, IF filter/PBT data and the utility library

This part (0xFFF19FF7-0xFFF1B592) has three unrelated blocks that happen to be linked together:

1. the **RTTY tuning display**, a 512-point FFT that the Main CPU runs on receive audio sampled with its own A/D converter;
2. the **IF filter model**: bandwidth per mode and filter, filter shape, twin PBT and the pass-band geometry used both by the DSP parameter sender and by the filter graphic;
3. the **utility library**: BCD, hex and digit conversion, bit and nibble arrays, string length, checksums, interpolation, value stepping, day of week, distance and bearing. These helpers are called from every other part of the firmware; their argument order is given exactly below.

## How it works

### RTTY tuning spectrum

```mermaid
stateDiagram-v2
 s1: 1 collecting
 s2: 2 buffer full
 s3: 3 task running
 s4: 4 result ready
 [*] --> s1
 s1 --> s2 : 512 samples (isr_vec_128)
 s2 --> s3 : signal task 10
 s3 --> s4 : FFT done
 s4 --> s1 : fewer than 2 spectra averaged
 s4 --> s1 : published to AAB9 (state 0)
```

The timer interrupt `isr_vec_128` (TPU4 compare match B, every 2007 counts of 12.288 MHz = 6122.6 Hz, see `M08_rtc_rtty_scan_scope.md`) samples the audio with A/D unit 2 and gives one signed 8-bit sample at a time to `sub_FFF1A4F6`, only while the state is 1. When 512 samples are in 0x2E11 the main loop marks the buffer as running and releases task 10, whose body `sub_FFF4309C` calls the FFT. The transform multiplies by a half-window table at 0xFFF9AEB7, stores Q15 results at 0x3016, and uses twiddle tables 0xFFF88B70 and 0xFFF89D70 (Q14). One bin is 11.96 Hz wide. Only 53 bins are used, 158-210, which are 1889-2511 Hz with the centre at 2200 Hz, the middle between mark 2125 Hz and a space 170 Hz away; their energy is converted to 0-255 logarithmically (`sub_FFF19D6B`) into 0xAA84 and averaged with the previous pass. After at least two passes, and not more often than every 224 ms (timer 0xDA21, 2 ms), the result is copied to 0xAAB9 and the counter 0xAAEE tells the display that new data exist. The display side (0xFFF1A406, only on popup 0x12 = RTTY decode screen) copies it unchanged to 0xAA4F. `rtty_spectrum_history_add` (0xFFF1A272) also keeps a history at 0x2D6E and running sums at 0x2DA4, but the history is one row deep and nothing reads the sums, so the only averaging is the one over two passes.

### IF filter model

A mode/data combination is first reduced to a **filter group** by `sub_FFF0E487`: 0 SSB, 1 SSB-D, 2 CW, 3 RTTY, 4 AM, 5 FM, 6 DV, 7 WFM. Groups 0-4 have an adjustable bandwidth, 5-7 a fixed one.

| Array | Index | Content | Factory values |
|---|---|---|---|
| 0xC142 | group x 3 + FIL (0-2) | bandwidth code | SSB 3.0k/2.4k/1.8k, SSB-D 1.2k/500/250, CW 1.2k/500/250, RTTY 2.4k/500/250, AM 9k/6k/3k |
| 0xC151 | (V/UHF ? 4 : 0) + shape slot | filter shape 0 sharp, 1 soft | all sharp, except SSB on V/UHF = soft |
| 0xC159 | group x 6 + FIL x 2 + (0/1) | PBT1, PBT2 (signed steps) | 0 |

Bandwidth from the code *n*: AM = (n+1) x 200 Hz; others = (n+1) x 50 Hz below 10, else (n-4) x 100 Hz. Highest codes: 40 for SSB, SSB-D, CW (3600 Hz), 31 for RTTY (2700 Hz), 49 for AM (10 kHz). Fixed widths for FM/DV/WFM: FIL1 15 kHz, FIL2 10 kHz, FIL3 7 kHz.

Shape slots: SSB >= 600 Hz, SSB-D >= 600 Hz, CW < 600 Hz, CW >= 600 Hz; other combinations have no shape choice.

`sub_FFF1A6AC` puts the current values in 0x3462-0x3468 and `sub_FFF1A79B` builds two 16-byte pass-band records:

| Offset | 0x346E (active state) / 0x347E (state sent to the DSP; differs only while the band scope sweeps, flag 0x08F9) |
|---|---|
| +0 | 1 = narrow filter (<= 500 Hz in groups 0-3) |
| +2, +4 | PBT1 and PBT2 shift, Hz |
| +6, +8 | lower and upper edge of the overlap, Hz |
| +0xA | resulting width |
| +0xC | resulting centre |
| +0xE | mean shift |

The nominal centre is the CW pitch for CW, mark + shift/2 for RTTY, 0 for AM and 1500 Hz for SSB.

### Utility library quick reference

| Task | Function | Call |
|---|---|---|
| BCD byte to binary | `sub_FFF1A958` | R1 = BCD, returns 0-99 |
| BCD field to binary, big-endian | `sub_FFF1A96B`, `sub_FFF1A995`, `sub_FFF1A9AD` | R1 = pointer to 2, 4 or 5 bytes |
| binary 0-99 to BCD byte | `sub_FFF1A9C9` | R1 = value |
| binary to BCD field | `sub_FFF1A9E2`, `sub_FFF1AA0A` | R1 = destination, R2 = value, (R3 = bytes 3, 4, 5) |
| test / write a bit in an array | `sub_FFF1AA89`, `sub_FFF1AAA0` | R1 = array, R2 = bit number (LSB first), (R3 = value) |
| table interpolation | `sub_FFF1AB9A` | R1 = x, R2 = x table, R3 = y table, R4 = entries |
| step a value, wrap around | `sub_FFF1AC5E` (u8), `sub_FFF1ADA0` (u16) | R1 = value, R2 = min, R3 = max, R4 = 0 down / 1 up |
| step a value, stop at the end | `sub_FFF1AD69` (u8), `sub_FFF1B444` (u16) | same arguments |
| binary to hex text and back | `sub_FFF1ACD2`, `sub_FFF1AEBA` | R1 = destination, R2 = source, R3 = source bytes / characters |
| length without trailing spaces | `sub_FFF1B36A`, `sub_FFF1B387` | R1 = text, R2 = field length, (R3 = 1: also full-width space) |

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| 0x2E10 | spectrum state 1-4 | `sub_FFF1A4C1` |
| 0x2E11 (512), 0x3012 | sample buffer and fill index | `sub_FFF1A4F6` |
| 0x3014 | number of averaged spectra | `sub_FFF1A1FC` |
| 0x3016 (512 words) | FFT work array | `sub_FFF19FF7` |
| 0xAA84, 0xAAB9, 0xAA4F (53 each) | raw, published and displayed spectrum | `sub_FFF1A328` |
| 0xAAEF, 0xAAF0 | RTTY decoder running, RTTY popup open | `sub_FFF1A450` |
| 0xC40C, 0xC40D | RTTY mark and shift items | `sub_FFF1A89B` |
| 0xC0D0.5 | Twin Peak Filter active; forces mark 2125 Hz and shift 170 Hz | `sub_FFF1A89B` |
| 0xFFF9B00C | bit masks 01 02 04 .. 80 | `sub_FFF1AA89` |
| 0xFFF9B014 | digit sets for `sub_FFF1B276`, 17 characters each | `sub_FFF1B276` |
| 0xFFF9E2FB | days per month, 12 x u32 | `sub_FFF1B4E3` |

## Interfaces

- The spectrum starts when the DSP decoder type is 2 (RTTY), see `rtty_decoder_update` in `M04_keyer_levels_and_audio_control.md`.
- The double-precision runtime (add 0xFFF7B83B, subtract 0xFFF7B834, multiply 0xFFF7BD59, divide 0xFFF7B729, compare 0xFFF7BBF0, sin 0xFFF7B4D3, cos 0xFFF7B389, acos 0xFFF7ADB7, atan 0xFFF7AFB4) is used by the distance function.

## Open questions

- Resolved: `sub_FFF1AF5E` has no caller because the GPS subsystem has its own fixed copy, `great_circle_distance` (`0xFFF54111`, `M12_usb2_data1_ports_and_gps_position.md`), which corrects the 22.5°/67.5° latitude radius selection and adds full quadrant correction to the bearing. (`sub_FFF1AF5E` is left-over uncalled code whose radius check compares raw arc-minutes against 1350000 and 4050000, so it always picks the equatorial radius.)

## Functions

- **`0xFFF19FF7`** `rtty_fft_512` (`sub_FFF19FF7`) — Real-input 512-point FFT. R1 = signed 8-bit samples; applies the window, bit-reversal and nine butterfly stages (half-complex real FFT, 16-bit arithmetic) at 0x3016, then writes the log energy of bins 158-210 to 0xAA84. With R2 non-zero each bin is averaged with its previous value. [high]
- **`0xFFF1A1FC`** `rtty_spectrum_run` (`sub_FFF1A1FC`) — Body of the FFT task: transforms the sample buffer (averaging from the second pass on), sets state 4 and counts the pass in 0x3014. [high]
- **`0xFFF1A238`** `rtty_spectrum_clear` (`sub_FFF1A238`) — Zeroes the 53-point display history buffers at 0x2D6E, 0x2DA4 and 0xAA4F with their index bytes. [high]
- **`0xFFF1A328`** `rtty_spectrum_publish` (`sub_FFF1A328`) — Copies a finished spectrum (state 4, at least 2 passes) from 0xAA84 to 0xAAB9 and restarts collection; writes zeros when the decoder is off and the set is receiving. Returns 0 if new data were published, 1 if not ready. [high]
- **`0xFFF1A3B6`** `rtty_spectrum_schedule` (`sub_FFF1A3B6`) — Starts another averaging pass while fewer than two exist and calls the publisher every 224 ms. [high]
- **`0xFFF1A42C`** `rtty_spectrum_init` (`sub_FFF1A42C`) — Session start: clears the display buffers and flags, state = 1, fill index = 0. [high]
- **`0xFFF1A450`** `rtty_spectrum_service` (`sub_FFF1A450`) — Main-loop step. Tracks whether the RTTY decoder runs and whether popup 0x12 is open, hands a full sample buffer to task 10, schedules publishing, and lets 0xFFF1A406 copy a newly published spectrum to the display buffer 0xAA4F (no smoothing). [high]
- **`0xFFF1A4C1`** `rtty_spectrum_set_state` (`sub_FFF1A4C1`) — Sets the state 0x2E10. Value 0 clears the pass counter and restarts collecting, value 1 restarts collecting for another averaged pass, other values are stored as they are. [high]
- **`0xFFF1A4ED`** `rtty_spectrum_get_state` (`sub_FFF1A4ED`) — Returns the spectrum state 0x2E10. [high]
- **`0xFFF1A4F6`** `rtty_spectrum_add_sample` (`sub_FFF1A4F6`) — Called from `isr_vec_128` with one 8-bit sample; stores it while state is 1 and sets state 2 after 512 samples. [high]
- **`0xFFF1A530`** `filter_bw_shape_defaults` (`sub_FFF1A530`) — Loads the factory bandwidth codes (15 bytes to 0xC142) and filter shapes (8 bytes to 0xC151). [high]
- **`0xFFF1A551`** `pbt_defaults` (`sub_FFF1A551`) — Clears the 30 twin-PBT bytes at 0xC159 from a ROM block of zeros. [high]
- **`0xFFF1A563`** `filter_bw_max_code` (`sub_FFF1A563`) — Returns the highest bandwidth code of filter group R1 (40, 40, 40, 31, 49). [high]
- **`0xFFF1A56F`** `filter_bw_default_code` (`sub_FFF1A56F`) — Returns the factory bandwidth code of group R1 and filter R2; used by the DEF key on the filter screen. [high]
- **`0xFFF1A581`** `filter_has_variable_bw` (`sub_FFF1A581`) — Returns 1 for filter groups 0-4 (adjustable width) and 0 for FM, DV and WFM. [high]
- **`0xFFF1A58D`** `filter_bw_hz` (`sub_FFF1A58D`) — Returns the present bandwidth in Hz of group R1, filter R2, by decoding the stored code with the rules above. [high]
- **`0xFFF1A5C4`** `filter_fixed_bw_hz` (`sub_FFF1A5C4`) — Returns the fixed bandwidth 15000, 10000 or 7000 Hz for FIL1-FIL3. [high]
- **`0xFFF1A62E`** `filter_centre_hz` (`sub_FFF1A62E`) — Returns the audio centre frequency of the filter: 0 if R1 (variable width) is not 1, else CW pitch, RTTY mark + shift/2, 0 for AM, or 1500 Hz. For widths above 500 Hz the value is rounded to 25 Hz steps. Body in chunk 0xFFF1A5D0. [high]
- **`0xFFF1A63C`** `pbt_ptr` (`sub_FFF1A63C`) — Returns the address of PBT value R1 (0 = PBT1, 1 = PBT2) for the current receive mode, data mode and filter. [high]
- **`0xFFF1A678`** `pbt_set` (`sub_FFF1A678`) — Stores R1 as PBT value number R2 for the current mode and filter and requests a redraw. [high]
- **`0xFFF1A68E`** `pbt_reset` (`sub_FFF1A68E`) — Clears both PBT values of group R1, filter R2 and requests a redraw. [high]
- **`0xFFF1A6AC`** `filter_state_recompute` (`sub_FFF1A6AC`) — Recomputes for the current receive state: variable-width flag 0x3462, width 0x3464, PBT step 0x3466 (50 Hz, or 200 Hz in AM), PBT range in steps 0x3467 and the CW offset 0x3468, then rebuilds the pass-band records. [high]
- **`0xFFF1A734`** `passband_record_build` (`sub_FFF1A734`) — Fills a pass-band record at R1 from width R2, centre R3 and the two PBT step counts (R4 and stack): individual shifts, overlap edges, resulting width and centre, mean shift. [high]
- **`0xFFF1A79B`** `passband_update` (`sub_FFF1A79B`) — Loads the PBT values of the current mode and builds record 0x346E, with PBT forced to 0 on a blank channel or while XFC monitoring in receive (0xD5A8.6), and record 0x347E, which has no PBT and at least 500 Hz width while the band scope sweeps (flag 0x08F9). [med]
- **`0xFFF1A89B`** `twin_peak_filter_set` (`sub_FFF1A89B`) — Applies the Twin Peak Filter item (0xC40B) by setting or clearing flag 0xC0D0.5. Switching it on also forces RTTY mark = index 2 and shift = index 0 (2125/170 Hz), then the filter data are recomputed and DSP, display and TX flags are set. [high]
- **`0xFFF1A8D3`** `filter_shape_ptr` (`sub_FFF1A8D3`) — R1 = band segment, R2 = filter group, R3 = filter. Returns the address of the shape setting (separate for HF/50 MHz up to segment 0x11 and above) or 0 if the present width has no shape choice. [high]
- **`0xFFF1A920`** `filter_shape_get` (`sub_FFF1A920`) — Returns the shape (0 sharp, 1 soft), or 0xFF if not selectable. Same arguments as `sub_FFF1A8D3`. [high]
- **`0xFFF1A938`** `filter_shape_set` (`sub_FFF1A938`) — Stores R4 as filter shape for band R1, group R2, filter R3 if a shape is selectable, and requests DSP and display updates. [high]
- **`0xFFF1A958`** `bcd_to_bin` (`sub_FFF1A958`) — Converts one packed BCD byte in R1 and returns binary 0-99. No check of the nibbles. [high]
- **`0xFFF1A96B`** `bcd2_to_bin` (`sub_FFF1A96B`) — Reads 2 BCD bytes at R1, most significant first, and returns 0-9999. [high]
- **`0xFFF1A995`** `bcd4_to_bin` (`sub_FFF1A995`) — Reads 4 BCD bytes at R1, most significant first, and returns 0-99999999. [high]
- **`0xFFF1A9AD`** `bcd5_to_bin` (`sub_FFF1A9AD`) — Reads 5 BCD bytes at R1, most significant first (the CI-V frequency field after byte reversal), and returns the value in Hz as 32 bits. [high]
- **`0xFFF1A9C9`** `bin_to_bcd` (`sub_FFF1A9C9`) — Converts R1 (0-99) and returns one packed BCD byte. [high]
- **`0xFFF1A9E2`** `bin_to_bcd2` (`sub_FFF1A9E2`) — Writes the 16-bit value R2 (0-9999) as 2 BCD bytes at R1, most significant first. [high]
- **`0xFFF1AA0A`** `bin_to_bcd_n` (`sub_FFF1AA0A`) — Writes the 32-bit value R2 as R3 BCD bytes (3, 4 or 5) at R1, most significant first. Five bytes hold 10 digits. [high]
- **`0xFFF1AA5B`** `pack_digits` (`sub_FFF1AA5B`) — Packs 2 x R3 single digits at R2 into R3 bytes at R1, first digit in the high nibble. [high]
- **`0xFFF1AA71`** `unpack_digits` (`sub_FFF1AA71`) — Splits R3 bytes at R2 into 2 x R3 bytes of one nibble each at R1, high nibble first. [high]
- **`0xFFF1AA89`** `bit_array_test` (`sub_FFF1AA89`) — Returns 1 if bit number R2 of the byte array at R1 is set (bit 0 = LSB of byte 0). [high]
- **`0xFFF1AAA0`** `bit_array_write` (`sub_FFF1AAA0`) — Sets (R3 non-zero) or clears (R3 = 0) bit number R2 of the array at R1. [high]
- **`0xFFF1AABF`** `is_bcd_byte` (`sub_FFF1AABF`) — Returns 1 if both nibbles of R1 are 0-9. [high]
- **`0xFFF1AAD3`** `is_bcd_field` (`sub_FFF1AAD3`) — Returns 1 if all R2 bytes at R1 are valid BCD, 0 at the first bad byte. [high]
- **`0xFFF1AAE9`** `is_char_in_set` (`sub_FFF1AAE9`) — Tests character R2 (8 bits) in the 256-bit character set at R1; wrapper of the bit test. [high]
- **`0xFFF1AAED`** `is_text_in_set` (`sub_FFF1AAED`) — Returns 1 if all R3 characters of the text at R2 belong to the character set bitmap at R1, else 0. Used to validate call signs, names and messages. [high]
- **`0xFFF1AB07`** `copy_text_no_terminator` (`sub_FFF1AB07`) — Copies a zero-terminated string from R2 to R1 without writing the zero, so it can be laid over a space-filled field. Returns the destination pointer advanced past the last copied byte. [high]
- **`0xFFF1AB13`** `interpolate_ext` (`sub_FFF1AB13`) — Piecewise-linear table lookup with free ends: R1 = x, R2 = x table, R3 = y table (u16), R4 = entries; two stack arguments choose clamping (1) or extrapolation (0) below and above the table. Result limited to 0-65535. [high]
- **`0xFFF1AB9A`** `interpolate` (`sub_FFF1AB9A`) — Piecewise-linear lookup clamped at both ends: R1 = x, R2 = ascending x table, R3 = y table (u16), R4 = number of points. Used for all volume, gain and meter curves. The y values must rise or fall consistently with unsigned arithmetic. [high]
- **`0xFFF1ABDB`** `mem_swap` (`sub_FFF1ABDB`) — Exchanges R3 bytes between R1 and R2. [high]
- **`0xFFF1ABEE`** `mem_copy_reversed` (`sub_FFF1ABEE`) — Copies R3 bytes from R2 upward to R1 downward; R1 must point to the last destination byte. Converts between CI-V low-byte-first and internal high-byte-first fields. [high]
- **`0xFFF1ABFD`** `mem_insert_byte` (`sub_FFF1ABFD`) — Inserts byte R2 at the end of the R3-byte array R1 by shifting the array one place toward its start, and returns the byte that fell out of the front. [high]
- **`0xFFF1AC14`** `trim_equal_ends` (`sub_FFF1AC14`) — R1 and R2 are pointers to two pointers, R3 a length. Advances both pointers past equal leading bytes, ignores equal trailing bytes and returns the length of the part that differs (0 = equal). Used to shorten EEPROM writes. [high]
- **`0xFFF1AC5E`** `step_u8_wrap` (`sub_FFF1AC5E`) — Returns R1 stepped by one within [R2, R3], up if R4 is non-zero and down if zero, wrapping to the opposite end. [high]
- **`0xFFF1AC8D`** `flat_index_from_group` (`sub_FFF1AC8D`) — Returns group R1 and item R2 as one flat index by adding the sizes (stored as last-item numbers) of all earlier groups from the byte table R3. [high]
- **`0xFFF1ACA2`** `group_from_flat_index` (`sub_FFF1ACA2`) — Inverse of the previous function: splits flat index R1 with size table R2 (R3 = last group) into group *R4 and item (stack pointer); returns 1 if out of range. No caller. [high]
- **`0xFFF1ACD2`** `bytes_to_hex_text` (`sub_FFF1ACD2`) — Writes R3 bytes from R2 as 2 x R3 upper-case hex characters at R1. For BCD data this gives decimal text. No terminator. [high]
- **`0xFFF1AD00`** `bytes_to_2digit_text` (`sub_FFF1AD00`) — Writes R3 binary bytes (each 0-99) from R2 as two decimal digits each at R1. Returns 1 and stops at a byte above 99, else 0. [high]
- **`0xFFF1AD3A`** `step_u8_wrap_dup` (`sub_FFF1AD3A`) — Second copy of `sub_FFF1AC5E` with identical arguments, wrapping behaviour and return value. [high]
- **`0xFFF1AD69`** `step_u8_clamp` (`sub_FFF1AD69`) — Returns R1 stepped by one within [R2, R3] in direction R4, stopping at the ends and protected against 8-bit overflow. [high]
- **`0xFFF1ADA0`** `step_u16_wrap` (`sub_FFF1ADA0`) — 16-bit version of the wrapping step: value R1, minimum R2, maximum R3, direction R4. [high]
- **`0xFFF1ADCF`** `add_u8_clamp` (`sub_FFF1ADCF`) — Adds or subtracts R4 (direction in a stack argument) to the 8-bit value R1 and limits the result to [R2, R3]. No caller. [high]
- **`0xFFF1AE0B`** `add_u16_wrap` (`sub_FFF1AE0B`) — Adds or subtracts R4 to the 16-bit value R1, wrapping around inside [R2, R3]. [high]
- **`0xFFF1AE3C`** `add_u16_clamp` (`sub_FFF1AE3C`) — Adds or subtracts R4 to the 16-bit value R1, limited to [R2, R3]. [high]
- **`0xFFF1AE70`** `is_digit_text` (`sub_FFF1AE70`) — Returns 1 if all R2 characters at R1 are `0`-`9`; a length of 0 gives 1. [high]
- **`0xFFF1AE8B`** `checksum_sum8` (`sub_FFF1AE8B`) — Returns the 8-bit sum of R2 bytes at R1. [high]
- **`0xFFF1AE9E`** `checksum_neg_sum8` (`sub_FFF1AE9E`) — Returns the two's complement of the 8-bit sum, the check byte of the cloning records. [high]
- **`0xFFF1AEA6`** `checksum_xor8` (`sub_FFF1AEA6`) — Returns the XOR of R2 bytes at R1; used by the GPS/NMEA code. [high]
- **`0xFFF1AEBA`** `hex_text_to_bytes` (`sub_FFF1AEBA`) — Converts R3 hex characters at R2 (either case) to bytes at R1, high nibble first. Returns 0, or -1 at an invalid character. [high]
- **`0xFFF1AF11`** `digit_pairs_to_bytes` (`sub_FFF1AF11`) — Converts R3 decimal characters at R2 in pairs to binary bytes 0-99 at R1. Returns 0, or -1 at a non-digit. [high]
- **`0xFFF1AF4C`** `to_upper` (`sub_FFF1AF4C`) — Converts a-z in R1 to A-Z; other characters are returned unchanged. [high]
- **`0xFFF1AF5E`** `distance_and_bearing` (`sub_FFF1AF5E`) — Great-circle calculation in double precision. R1 = result {distance, bearing in degrees}, R2 and R3 = the two positions {latitude, longitude} in arc-minutes (10800 = 180 degrees), R4 = unit: 0 km, 1 nautical miles, 2 miles. Distance = radius x acos(sin sin + cos cos cos dLon). The bearing is the one-argument arctangent of a quotient plus 360 when negative, without quadrant correction, so only 0-90 or 270-360 can result. No direct caller was found. [high]
- **`0xFFF1B259`** `find_byte_1based` (`sub_FFF1B259`) — Searches byte R3 in the first R2 bytes at R1; returns its position counted from 1, or 0 if absent. [high]
- **`0xFFF1B276`** `bcd_to_text_blanked` (`sub_FFF1B276`) — Writes R2 digits as text from the conversion state at R1: {+0 BCD source pointer, +4 text pointer, +8 high/low nibble flag, +9 "non-zero seen", +10 digit style}. Leading zeros become blanks except for the last digit; styles 1 and 3 print the letter O shape for zero. The state is updated, so a number can be written in several pieces (MHz, kHz, Hz). [high]
- **`0xFFF1B2D1`** `store_be16` (`sub_FFF1B2D1`) — Stores the low 16 bits of R2 at R1, high byte first, at any alignment. [high]
- **`0xFFF1B2D9`** `load_be16` (`sub_FFF1B2D9`) — Returns the 16-bit big-endian value at R1. [high]
- **`0xFFF1B2FB`** `nibble_array_write` (`sub_FFF1B2FB`) — Writes the 4-bit value R3 as element R2 of the nibble array at R1; even elements are the high nibble. [high]
- **`0xFFF1B31B`** `bit2_array_read` (`sub_FFF1B31B`) — Returns 2-bit element R2 of the array at R1, element 0 in bits 1-0. [high]
- **`0xFFF1B32C`** `bit2_array_write` (`sub_FFF1B32C`) — Writes the 2-bit value R3 as element R2 of the array at R1, using the clear masks at 0xFFF9B08B. [high]
- **`0xFFF1B34F`** `strnlen_safe` (`sub_FFF1B34F`) — Returns the string length at R1 limited to R2, and 0 for a null pointer. No caller. [high]
- **`0xFFF1B36A`** `text_len_no_trailing_spaces` (`sub_FFF1B36A`) — Returns the length of the R2-byte field at R1 without trailing 0x20 bytes. [high]
- **`0xFFF1B387`** `sjis_text_len_no_trailing_spaces` (`sub_FFF1B387`) — Returns the length without trailing spaces for text that may contain Shift-JIS double-byte characters, so a trailing byte is never mistaken for a space. R3 = 1 also ignores trailing full-width spaces. [high]
- **`0xFFF1B3E2`** `is_sjis_lead_byte` (`sub_FFF1B3E2`) — Returns 1 if the byte at R1 starts a double-byte character (0x81-0x9F, 0xE0-0xEF). [high]
- **`0xFFF1B3FF`** `group_from_flat_index_u16` (`sub_FFF1B3FF`) — 16-bit version of the group/item split; used by the adjustment-mode item list. Returns 1 when out of range. [high]
- **`0xFFF1B42F`** `flat_index_from_group_u16` (`sub_FFF1B42F`) — 16-bit version of the group/item join, returning the flat index; used by adjustment mode. [high]
- **`0xFFF1B444`** `step_u16_clamp` (`sub_FFF1B444`) — Returns the 16-bit value R1 stepped by one within [R2, R3] in direction R4 without wrapping. [high]
- **`0xFFF1B47B`** `step_u8_in_place` (`sub_FFF1B47B`) — Steps the byte at R1 within [R2, R3] in direction R4. At an end it either wraps (stack flag set) or stays; without the flag it returns the opposite direction, which gives a back-and-forth sweep. [high]
- **`0xFFF1B4B4`** `u32_to_10_digits` (`sub_FFF1B4B4`) — Writes R2 as 10 decimal characters at R1 and blanks up to three leading zeros. [high]
- **`0xFFF1B4E3`** `day_of_week` (`sub_FFF1B4E3`) — Zeller calculation: R1 = year (above 1900), R2 = month, R3 = day. Returns 1 (Sunday) to 7 (Saturday), or 0 for an invalid date including leap-year checks; also used as a date validity test. [high]
- **`0xFFF1B592`** `speed_unit_convert` (`sub_FFF1B592`) — Converts R1 from unit R3 to unit R4 (0 km/h, 1 knots, 2 mph; factors 1000, 1852, 1609) and returns the converted speed. R2 is the "no data" value and is passed through (or returned on an invalid target unit). [high]
