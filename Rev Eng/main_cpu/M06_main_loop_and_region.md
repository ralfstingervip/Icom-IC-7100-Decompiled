# Main loop, region band plan and MD5

Three things live between the display renderer and the memory code: the **normal super-loop** of the application (one long list of service calls that polls every subsystem once per pass), the **destination word** that
tells the firmware for which country the radio was built and from which all receive, transmit and repeater limits are derived, and a standard **MD5** implementation used for the `#CD` line of ICF files.

## How it works

### Super-loop

`sub_FFF1C0A5` first starts the operating screen, then calls one of three loop bodies, and repeats until 0xD5B9 is set:

| Condition | Body | What runs |
|---|---|---|
| 0xD5B7 = 1 (service/adjustment mode) | FFF28ED0 | reduced list: link, keys, Sub CPU, DSP and D-STAR service, adjustment steps, display |
| clone state (`sub_FFF0C17D`) 0 | FFF28C7C | the full list: keys and dials, controller link, CI-V, GPS, D-STAR, scan, voice, keyer, RTTY, SD card, display |
| clone state 1, 2 or 3 | FFF28FBC | clone screen loop |

There is no per-feature task: the RTOS tasks only move bytes, and the application is cooperative. The normal and clone loops poll port pin P34 (0x8C043 bit 4). When it goes low (probably the supply-fail signal) the loop jumps to `power_down_and_reset`, which closes files on the SD card, stops flash writes and lets the watchdog reset the chip.

### Destination word 0xAF1A-0xAF1D

A 32-bit word in EEPROM at 0x1FBE1 (default 0x42E3A23F). It is shown in hex on the service page.

| Bits | Meaning |
|---|---|
| AF1A b7 | the 50 MHz segment (30-74.8 MHz) is allowed |
| AF1A b6 | select the upper half of the region-code table; if clear, the TX option is forced to 3 |
| AF1A b5-2 | region code, translated by table 0xFFF9C0C8 to region index 0-10 |
| AF1A b1 | 1 = receive only inside the region table; 0 = receive widened to 0.03-30, 30-74.8 and 74.8-200 MHz (400-470 MHz depends on AF1B b5) |
| AF1B b7-6 | TX range option: 0 = 0.1-30, 30-74.8, 74.8-200, 400-470; 1 = 1.6-30, 30-54, 68-74.8, 118-174, 400-470; 2 = 1.6-26, 28-30, 50-54, 144-146, 430-440; 3 = region table only |
| AF1B b5 | if clear, receive 400-470 MHz is added |
| AF1B b1 | 1 = remove 5.255-5.405 MHz (60 m) |
| AF1B b0 with AF1C b7 | both set: do not widen 40 m to 7.2 MHz |
| AF1C b0, AF1D b7 | which of the two Auto Repeater menu items exists (0x11 or 0x12) |

### Region index 0-10

| Index | Transmit bands that identify it | Default call channels (VHF / UHF) | Default offsets HF / VHF / UHF | Likely market |
|---|---|---|---|---|
| 0 | 1.8-2.0, 3.5-4.0, 50-54, 144-146, 430-440 | 145.000 / 433.000 | 0.1 / 0 / 5 MHz | Japan (used by the `region = 0` tests, Japanese texts) |
| 1 | 144-148, 430-450 | 146.520 / 446.000 | 0.5 / 0.6 / 5 MHz | USA |
| 2 | 1.81-2.0, 3.5-3.8, 50-52, 70-70.5, 144-146, 430-440 | 145.000 / 435.000 | 0.5 / 0.6 / 7.6 MHz | Europe |
| 3 | as 2 but 68-74.8 | 145.000 / 435.000 | 0.5 / 0.6 / 1.6 MHz | UK (inferred) |
| 4 | 1.83-1.85, 50-51, 430-434, 435-438 | 145.000 / 435.000 | 0.5 / 0.6 / 7.6 MHz | Italy (inferred) |
| 5 | 1.83-1.85, 70.15-70.2 | 145.500 / 433.500 | 0.5 / 0.6 / 7.6 MHz | Spain (inferred) |
| 6 | 1.8-1.9, 3.5-3.5125, 50-50.0125, 430-432 | 145.000 / 430.000 | 0 / 0 / 0 | Taiwan (inferred) |
| 7 | 1.8-1.825, 3.5-3.55, 3.79-3.8 | 145.000 / 433.000 | 0.5 / 0.6 / 5 MHz | Korea (inferred) |
| 8 | 3.5-3.9, 144-148, 430-440 | 145.000 / 433.000 | 0.5 / 0.6 / 5 MHz | not determined |
| 9 | 1.81-1.85, 50.2-51.2 | 145.000 / 435.000 | 0.5 / 0.6 / 1.6 MHz | France (inferred) |
| 10 | same tables as 1 | same as 1 | same as 1 | not determined |

`band_plan_build` expands the tables to two lists of 8-byte `{low, high}` pairs: receive at 0x66C and transmit at 0x6F0, both ended by 0xFFFFFFFF. The transmit list is clipped to the receive list. On first start, or when the region changed, or an old segment no longer fits, the list is copied to the **user band edges** 0xC1C0 (30 pairs, menu "User Band Edge").

### MD5

Context layout: bit count (8 bytes), state A-D at +0x08, 64-byte buffer at +0x18, digest at +0x58. The four functions are the RFC 1321 reference code (`MD5Init/Update/Final/Transform`). The only user is the ICF file task `icf_file_task` (0xFFF0DB2F), which protects the file with it; what is hashed is described in `M02_clone_and_icf_files.md`.

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| 0xAF1A | destination word (4 bytes) | read from EEPROM 0x1FBE1, displayed by FFF284F7 |
| 0xAF78 | region index | written by FFF29371 |
| 0x66C, 0xAF1E | receive segments and their count | FFF29644 |
| 0x6F0 | transmit segments | FFF2975F |
| 0xC1C0-0xC2AF | user band edges, 30 x {low, high} Hz, 0 = empty | FFF29536 |
| 0xFFF850E4, 0xFFF85110 | receive / transmit table pointer per region | FFF29371 |
| 0xFFF851D4 | default scan edges and call channels per region: 10 x {frequency, filter and mode} | FFF299ED, FFF29A8D |
| 0xFFF85544, 0xFFF855C8 | default duplex offsets per region (HF, VHF, UHF) and the fourth type | FFF29C03, FFF29C1E |
| 0xFFF9C108, 0xFFF9C161, 0xFFF9C1BA | 89-byte (0x59) channel templates: normal, scan edge, call (` CALL Ch `) | copied by the three default builders |
| 0xD5B8, 0xD5B9 | leave the loop / leave the application | FFF1C0A5 |

## Interfaces
- Called from `sub_FFF1C0A5` (part M04 range). Uses the EEPROM routines `sub_FFF175AE` (read) and `sub_FFF1754D` (write).
- The Sub CPU can supply the destination word: bytes 0xD941-0xD944 come from the Sub CPU link (`sub_FFF3DD13`).
- `sub_FFF0E548` (band look-up) and `sub_FFF3E8BD` use the tables built here.
- Region questions (`region_is_usa`, `region_is_japan`, ...) are asked by the settings, clone and D-STAR code.

## Open questions
- Market names for regions 3-9 are deduced from band limits only.

## Functions
- **`0xFFF28C7C`** `main_loop_normal` (`sub_FFF28C7C`) — Body of the normal super-loop. Until 0xD5B8 is set it calls about 105 service routines per pass: controller link and keys, dials, transmit control, CI-V, GPS, D-STAR, scan, voice and SD functions, settings storage and display refresh. It also plays the start beep, stops voice transmission when the mode changes, leaves for the clone states 1-3, handles the power key, automatic power-off and the power-off request flag 0x8A3A, and calls the emergency shutdown when P34 is low. [high]
- **`0xFFF28ED0`** `main_loop_service` (`sub_FFF28ED0`) — Loop body for service mode (0xD5B7 = 1). Runs a shorter list than the normal loop: link, dials and keys, Sub CPU, DSP and D-STAR service, the adjustment routines `sub_FFF034B5` and `sub_FFF04789` and the display. Unlike the other two loops it does not serve the clone link and does not check P34. [high]
- **`0xFFF28FBC`** `main_loop_clone` (`sub_FFF28FBC`) — Loop body while cloning (states 1-3). First stops the band scope, tuner, keyer, voice and DTMF transmission and clears pending transmit requests, then runs a shorter list than the normal loop: knobs and key input, the clone engine `sub_FFF0C94B`, the transmit sequencer, beep and speech, the DSP links with DV and position data, front-end outputs, USB port, SD card and display, until 0xD906 bit 7 (serial clone transfer ended) or bit 6 (ICF file job ended) or 0xD5B9 is set. Polls P34 for the emergency shutdown. [high]
- **`0xFFF29139`** `power_down_and_reset` (`sub_FFF29139`) — Emergency shutdown when P34 goes low. Drives port pin PH7 low (data register 0x8C031, direction 0x8C011) and clears outputs P62 and P60; if an SD card is mounted it stops recording and playback, waits for the file task, closes files and unmounts. Then it sets the flash write-protect register 0x8C289 to 2, starts the watchdog with 0xA5FF/0x5AFE, enables its reset with 0x5A5F and loops until the reset comes. [high]
- **`0xFFF2927C`** `region_config_check` (`sub_FFF2927C`) — Run once at start-up. Reads the stored destination word, stores the new one if it differs, rebuilds the band plan, updates the user band edges and the Auto Repeater setting. Returns 1 when the region code changed or an old receive segment is no longer covered, which makes the caller reset region-dependent data. [high]
- **`0xFFF292D1`** `region_word_from_sub_cpu` (`sub_FFF292D1`) — Calls `sub_FFF3DD13` and then assembles the destination word 0xAF1A from the Sub CPU bytes 0xD941-0xD944 (0xD944 is the most significant byte). [high]
- **`0xFFF292F5`** `region_word_read` (`sub_FFF292F5`) — Reads the 4-byte destination word from EEPROM 0x1FBE1 into the caller's buffer. [high]
- **`0xFFF29306`** `region_word_store` (`sub_FFF29306`) — Compares 0xAF1A with the EEPROM copy at 0x1FBE1 and writes it only when it differs. [high]
- **`0xFFF29342`** `region_word_default` (`sub_FFF29342`) — If `sub_FFF3DC6A` returns 0 loads the built-in destination word 0x42E3A23F into 0xAF1A and stores it in the EEPROM. [high]
- **`0xFFF2935B`** `region_allow_40m_extension` (`sub_FFF2935B`) — Returns 0 when both 0xAF1B bit 0 and 0xAF1C bit 7 are set, otherwise 1; decides if the 40 m limits are widened to 7.0-7.2 MHz. [high]
- **`0xFFF29371`** `band_plan_build` (`sub_FFF29371`) — Sets the region index 0xAF78, expands the receive segments to 0x66C and the transmit segments to 0x6F0 with the options of the destination word, clips transmit to receive and stores the receive segment count in 0xAF1E. [high]
- **`0xFFF29417`** `rx_band_plan_shrunk` (`sub_FFF29417`) — Expands the receive plan of the old destination word (argument) on the stack and checks that each of its segments still lies inside one segment of the present plan. Returns true if one does not. [high]
- **`0xFFF29487`** `tx_band_plan_update` (`sub_FFF29487`) — Expands and clips the transmit plan of the old destination word (argument) and looks up both ends of each segment in the present plan. If one no longer fits, the 30 user band edges are reloaded. [high]
- **`0xFFF29517`** `auto_repeater_limit_us` (`sub_FFF29517`) — If 0xAF1C bit 0 and 0xAF1D bit 7 are set (three-choice Auto Repeater item) changes setting 0xC2C6 from 1 to 2. [med]
- **`0xFFF29536`** `user_band_edges_init` (`sub_FFF29536`) — With argument 0 copies the transmit segments from 0x6F0 to the user band edge table 0xC1C0 and fills the rest of the 60 words with 0; any other argument does nothing. [high]
- **`0xFFF29570`** `user_band_edges_validate` (`sub_FFF29570`) — Checks the 30 user band edge pairs: limits must rise from pair to pair, both ends must lie in the same transmit segment, and an empty pair must be empty in both halves. Returns 0 when all are good, otherwise the number of pairs left from the first bad one. [high]
- **`0xFFF295C1`** `user_band_edges_repair` (`sub_FFF295C1`) — Runs the validation and reloads the default edges when it fails. [high]
- **`0xFFF295CD`** `user_band_edge_neighbours` (`sub_FFF295CD`) — For slot n returns the upper limit of the nearest used slot before it and the lower limit of the nearest used slot after it (0 if none); used to keep the list sorted while editing. [high]
- **`0xFFF29624`** `region_index_from_word` (`sub_FFF29624`) — Translates 0xAF1A bits 5-2, plus 16 when bit 6 is set, through the byte table 0xFFF9C0C8 to the region index. [high]
- **`0xFFF29644`** `rx_band_plan_expand` (`sub_FFF29644`) — Writes the receive segment list for the region: table entries, 40 m and 60 m variants, and the wide segments when 0xAF1A bit 1 or 0xAF1B bit 5 is clear. Returns the number of segments. [high]
- **`0xFFF2975F`** `tx_band_plan_expand` (`sub_FFF2975F`) — Writes the transmit segment list according to TX option 0-3 (see table), leaves out 30-74.8 MHz segments when the 50 MHz bit is clear, removes the 60 m segment when 0xAF1B bit 1 is set, and drops a table segment that starts at 68 MHz unless the option is 1. [high]
- **`0xFFF29901`** `tx_band_plan_clip_to_rx` (`sub_FFF29901`) — Cuts every transmit segment to the part that can also be received and drops segments that disappear. [high]
- **`0xFFF2997A`** `duplex_offsets_load_default` (`sub_FFF2997A`) — Copies the three default duplex offsets of the region (12 bytes from 0xFFF85544) to the working offsets. [high]
- **`0xFFF29996`** `find_rx_segment` (`sub_FFF29996`) — Walks the region's receive table and returns in R1 a pointer to the segment that holds a frequency, or the next higher one, or the end mark. [high]
- **`0xFFF299C5`** `channel_template_default` (`sub_FFF299C5`) — Copies the empty-channel template 0xFFF9C108 (89 bytes) and, if its frequency is below the receive segment found for it, raises both frequency fields to the lower limit of that segment. [high]
- **`0xFFF299ED`** `scan_edge_channel_default` (`sub_FFF299ED`) — Builds the default record for scan edge n (0-5 = 1A-3B): template 0xFFF9C161 plus frequency, filter and mode from the region table 0xFFF851D4 and the band's default duplex offset. `sub_FFF0E55D` first moves the edge into a valid band, upwards for A and downwards for B edges. [high]
- **`0xFFF29A8D`** `call_channel_default` (`sub_FFF29A8D`) — Builds a default call channel n (0-3 = 144-C1/C2, 430-C1/C2) from the template at 0xFFF9C1BA with frequency, filter and mode from entries 6-9 of the region table and the default duplex offset. [high]
- **`0xFFF29B19`** `region_ctcss_50_only` (`sub_FFF29B19`) — Returns bit 5 of destination byte 0xAF1C; called by `tone_index_max` (`0xFFF0E601`) to cap CTCSS tones at index 0x31 (50 standard tones, 67.0–254.1 Hz) instead of 0x32 (51 tones including 150.0 Hz at entry 50 of `0xFFF885F6`). [high]
- **`0xFFF29B28`** `region_forbid_general_band` (`sub_FFF29B28`) — Returns byte 0 of the region's 7-byte record at `0xFFF9C213` (1 for regions 6 and 7, 0 for all others), forced to 0 unless `0xAF1B` bit 5 and `0xAF1A` bit 1 are both set (receive restricted). Used by `band_not_available` (`0xFFF06B8E`) to hide band 12 (GENE), and by clone identity (`0xFFF0D035`) and ICF `#EtcData` (`0xFFF0D8E7`). [high]
- **`0xFFF29B50`** `region_band_stack_variant` (`sub_FFF29B50`) — Returns byte `n` (0–5) of the region's 7-byte record at `0xFFF9C214` (stride 7), selecting the regional band-stack default variant (0 = base table `0xFFF976D0`, 1–3 = override index in `0xFFF7D378` for bands 0, 1, 3, 9, 11, 12). Used by `band_stack_write_defaults` (`0xFFF0698B`) and `band_stack_default_ptr` (`0xFFF06A43`). [high]
- **`0xFFF29B69`** `region_index_get` (`sub_FFF29B69`) — Returns the region index of the present destination word (calls the translator with 0xAF1A). [high]
- **`0xFFF29B8A`** `region_is_usa` (`sub_FFF29B8A`) — True when the region index is 1. [high]
- **`0xFFF29B93`** `region_is_japan` (`sub_FFF29B93`) — True when the region index is 0; also selects the Japanese reset messages. [high]
- **`0xFFF29B9C`** `region_tx_option` (`sub_FFF29B9C`) — Returns the TX range option, 0xAF1B bits 7-6, or 3 when 0xAF1A bit 6 is clear. [high]
- **`0xFFF29BAE`** `region_has_70mhz` (`sub_FFF29BAE`) — True when 70 MHz transmission is possible: 50 MHz bit set and region 2, 4 or 5, or TX option 0 or 1; false for regions 6 and 7 with restricted receive. The menu uses it to show "TX Delay (70M)". [med]
- **`0xFFF29BF3`** `region_default_step_profile` (`sub_FFF29BF3`) — Returns the region's default tuning-step profile index (0–3) from 11-byte table `0xFFF9C260` (`[3,1,2,2,2,2,0,0,0,2,1]`); used by `default_tuning_step` (`0xFFF0FB06`) to index `0xFFF9845B` for AM/FM mode groups 4 and 5 (with profile 3 on group 5 selecting step 5). [high]
- **`0xFFF29C00`** `region_default_ctcss_index` (`sub_FFF29C00`) — Returns the constant `8` (CTCSS tone table index 8 = 88.5 Hz in `0xFFF885F6`) as the default repeater/TSQL tone index for `tone_default` (`0xFFF23720`). [high]
- **`0xFFF29C03`** `region_default_offset` (`sub_FFF29C03`) — Returns the default duplex offset in Hz for band type 0-2 (HF, VHF, UHF) of the region from 0xFFF85544. [high]
- **`0xFFF29C1E`** `region_offset_by_type` (`sub_FFF29C1E`) — Like the default offset look-up, but accepts type 3 (table 0xFFF855C8) and returns 0 for type 5. [high]
- **`0xFFF29C5B`** `region_offset_exists` (`sub_FFF29C5B`) — True when the offset for a type is not 0; type 5 is always false. Used by the repeater list editor. [high]
- **`0xFFF29C6C`** `region_index_valid` (`sub_FFF29C6C`) — True for a number below 11, the count of regions; used when clone data is checked. [med]
- **`0xFFF29C74`** `is_zero_region` (`sub_FFF29C74`) — True when the argument is 0 (the index of Japan); used by `sub_FFF05600`. [med]
- **`0xFFF29C7C`** `md5_init` (`sub_FFF29C7C`) — Loads the four MD5 start constants 0x67452301, 0xEFCDAB89, 0x98BADCFE and 0x10325476 and clears the bit count. [high]
- **`0xFFF29C9F`** `md5_update` (`sub_FFF29C9F`) — Adds a block of data: updates the bit count, fills the 64-byte buffer and transforms every full block. [high]
- **`0xFFF29D18`** `md5_final` (`sub_FFF29D18`) — Pads the message with 0x80 and zeros, appends the length and stores the 16-byte digest at context +0x58. [high]
- **`0xFFF29D98`** `md5_transform` (`sub_FFF29D98`) — The 64 MD5 steps on one 16-word block, with all standard sine constants and shifts unrolled. [high]
