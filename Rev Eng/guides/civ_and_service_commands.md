# ICOM IC-7100 Complete CI-V, Factory Adjustment & Service Mode Reference

Comprehensive binary-verified reference for the ICOM IC-7100 (internal model **SX-3393**, Main CPU firmware **`1.11-E00`** / Release E5, clone tag **`4.12-E00`** at `0xFFF9B480`) covering:
1. CI-V Serial Bus, Auto-Baud, Collision Arbitration & Unsolicited Transceive Queues
2. Complete CI-V Command & Subcommand Matrix (`0x00`–`0x28`, all 136 active descriptors)
3. Complete `1A 05` Set-Mode Item Table (`0001`–`0221`, all 221 items)
4. Undocumented Service CI-V Commands (`1A D0`–`D3`, `1A E0`–`E5`), Serial Cloning (`E0`–`E8` / `.icf`), and Firmware Update Service (`00`–`06`)
5. Main CPU Factory Adjustment & Calibration System (all 109 items, 32 routines, 22 test frequencies, 147 setup rows, 248-byte calibration block)
6. Main CPU & Controller Front-Panel Service / Factory Test Modes (all power-on key combos, all 56 test steps, key matrix, LED/PWM/audio/mic checks, touch calibration, and USART3 link)

> **Reproducible machine-readable data:** All tables in this guide are extracted directly from `extracted/04_main_fw.bin` (RX610 Big-Endian, base `0xFFF00000`, SHA-256 `8cabb382fab9006b...`) and `extracted/05_controller_fw.bin` (STM32F101VF Little-Endian, base `0x08000000`, SHA-256 `d0db495ca92e8452...`) by `scripts/dump_civ_tables.py` into `Rev Eng/guides/civ_command_table.json`. Every handler address is cross-linked to verified function names in `Rev Eng/main_cpu/*.md` and `Rev Eng/controller_cpu/*.md` (0 unresolved links).

## Table of Contents
- [1. CI-V Bus, Physical Layer & Dispatch](#1-ci-v-bus-physical-layer--dispatch)
- [2. Complete CI-V Command & Subcommand Matrix (0x00–0x28)](#2-complete-ci-v-command--subcommand-matrix-0x000x28)
- [3. Complete 1A 05 Set-Mode Item Table (0001–0221)](#3-complete-1a-05-set-mode-item-table-00010221)
- [4. Undocumented CI-V Commands, Cloning (E0–E8) & Update Service (00–06)](#4-undocumented-ci-v-commands-cloning-e0e8--update-service-0006)
- [5. Main CPU Factory Adjustment & Calibration Reference](#5-main-cpu-factory-adjustment--calibration-reference)
- [6. Main CPU & Controller Front-Panel Service / Factory Test Modes](#6-main-cpu--controller-front-panel-service--factory-test-modes)

## 1. CI-V Bus, Physical Layer & Dispatch

### 1.1 Physical Port, Framing & Baud Table (`0xFFF8826A`)

- **Peripheral:** Main CPU RX610 **SCI2** (`0x88250`–`0x88257`), shared between the rear 3.5 mm CI-V REMOTE jack and USB1 virtual COM port. Frame format: `FE FE <to> <from> <cmd> [<subcmd>] [<data...>] FD`.
- **Default transceiver address:** `0x88` (RAM `0xC31D` / EEPROM `0x1CD6A`, configurable `0x01`–`0xDF`). Broadcast/transceive destination: `0x00`. Reply OK: `FE FE <from> <own> FB FD`; reply NG: `FE FE <from> <own> FA FD`.
- **Auto-baud (`C31C = 5`):** Starts at 9600 bps with `0x8A3B` bit 7 clear; IRQ2 on `PORT1.2` measures start-bit pulse width against TPU2 using the timing thresholds in `0xFFF8826A` and applies the matching `SMR.CKS` / `BRR` via `civ_apply_baud` (`0xFFF06DD6`).
- **Echo & Collision Arbitration (`0x8A3B`, `civ_port_task` `0xFFF06F87`):** Half-duplex wired-OR bus. Every transmitted byte is echoed back to the SCI2 RX ISR, which clocks out the next byte. A byte mismatch triggers a `0xFC` collision jam (state `4`), followed by a random quiet-wait backoff (`civ_restart_quiet_wait` `0xFFF07097`: 9–20 ticks normally, 36–47 ticks at 300 baud, or 5/20 ticks in short-wait mode) and retry.

| Index | Baud (bps) | `SMR.CKS` | `BRR` | Auto-Baud Threshold (`u16` ticks) |
|---:|---:|---:|---:|---:|
| 0 | 300 | 3 | `0x9F` (159) | 40961 |
| 1 | 1200 | 2 | `0x9F` (159) | 10241 |
| 2 | 4800 | 1 | `0x9F` (159) | 2561 |
| 3 | 9600 | 1 | `0x4F` (79) | 1281 |
| 4 | 19200 | 0 | `0x9F` (159) | 641 |
| 5 | 38400 | 0 | `0x4F` (79) | 321 |

### 1.2 Unsolicited Broadcast & Output Queues (`0x8A3C`, `0x8A3D`, `0x8A3E`)

When the bus is idle (`0x8A3B == 0`) and broadcasts are not suppressed (`0x8ABF` bit 7 clear via `civ_suppress_broadcast` `0xFFF06EBE`), `civ_send_next` (`0xFFF070F8`) drains pending unsolicited messages in priority order:
- **Transceive broadcasts (`0xC31E = 1`, destination `0x00`):** `0x00` operating frequency (`0x8A3D` b6, `civ_queue_freq` `0xFFF06EED`) and `0x01` operating mode/filter (`0x8A3D` b7, `civ_queue_mode` `0xFFF06F1B`).
- **CI-V Output for ANT (`0xC432 = 1`, fixed destination `0x01`):** `1C 00` TX/RX state (`civ_queue_tx_state` `0xFFF06F2D`) and `1C 03` transmit frequency (`0x8A3D` b4, `civ_queue_tx_freq` `0xFFF06EFF`).
- **D-STAR Auto-Output (`20 00`/`01`/`02`, sent to last requester `0x8A43`):** enabled by `0x8A3C` b7 (RX call signs `20 00 01`), b6 (RX 20-char message `20 01 01`), b5 (RX status change `20 02 01`).

### 1.3 Descriptor Table Architecture (`0xFFF7D3A8` & `0xFFF7D4E0`)

Incoming frames (`0x89C1`..: `0x89C3` sender, `0x89C4` command, `0x89C5` subcommand/data) are dispatched by `0xFFF0BA9F`:
1. Command byte `0x00`–`0x26` indexes the 39-entry command map at `0xFFF7D3A8` (`{u8 first_desc_idx, u8 pad[3], u32 subcmd_list_ptr}`). Commands above `0x26` (such as `0x27`–`0x28` on newer Icom models) or slots with `first_desc_idx == 0` (`0x12`, `0x1D`, `0x22`, `0x23`, `0x24`) immediately return NG (`FA`).
2. If `subcmd_list_ptr != 0`, the byte list (terminated by `0xFD`) is scanned; a leading `0xFE` entry matches a bare command with no subcommand (e.g. `07`, `08`, `0E`, `0F`, `17`). The matched offset is added to `first_desc_idx` to index the 137-entry descriptor table at `0xFFF7D4E0` (`16 bytes/entry`: `{u32 flags, u32 set_handler, u32 read_builder, u32 read_precheck}`).
3. **Read vs. Write selection:** If `data_len == read_data_len` and `read_builder != 0`, the dispatcher runs `read_precheck` (if present) and then `read_builder`. Otherwise, if `set_handler != 0` and `min_write_len <= data_len <= max_write_len`, it runs `set_handler` and replies `FB` (return 0) or `FA` (return 2; transceive commands `00`/`01` suppress reply).

**Descriptor Flag Bitfields (`flags`, `u32`):**

| Bit(s) | Code | Meaning |
|---|---|---|
| b31 | `N` | Allowed in normal operating mode (`0xD5B7 == 0`) |
| b30 | `A` | Allowed in factory adjustment mode (`0xD5B7 == 1`) |
| b29 | `T` | Allowed while antenna tuner is actively tuning |
| b28 | `S` | Allowed in standby CI-V listening state (`0xAAF8 == 3`) |
| b27 | `D` | Refused in DR mode while SD card is busy |
| b26 | `B` | Refused while SD card is busy (`0xFFF68CB4`) |
| b25 | `C` | Refused in blocking SD states (`0xFFF68CCA`); closes open popups/windows after OK |
| b24–23 | `r` | Expected data length for a **read** request (`0`–`3` bytes) |
| b22–18 | `w_min` | Minimum data length for a **write** request (`0`–`31` bytes) |
| b17–11 | `w_max` | Maximum data length for a **write** request (`0`–`127` bytes) |

### 1.4 Common Payload Encodings

- **Frequency (5 BCD bytes, LSB-first):** e.g. `14.100000 MHz` -> `00 00 10 14 00`. Parsed by `civ_parse_freq` (`0xFFF07324`). Missing high bytes on `05`/`25` are filled from the current frequency (or `0` on `00` / blank channel).
- **Mode Codes (`0xFFF98187` forward, `0xFFF98151` reverse):**

| Internal Index | Mode Name | CI-V Byte |
|---:|---|---:|
| 0 | LSB | `0x00` |
| 1 | USB | `0x01` |
| 2 | CW | `0x03` |
| 3 | CW-R | `0x07` |
| 4 | RTTY | `0x04` |
| 5 | RTTY-R | `0x08` |
| 6 | AM | `0x02` |
| 7 | FM | `0x05` |
| 8 | DV | `0x17` |
| 9 | WFM | `0x06` |

- **Levels & Meters (`14 xx`, `15 xx`):** 2 big-endian BCD bytes `00 00`–`02 55` (0–255). Scaled via `civ_scale_from_255` (`0xFFF072F3`) / `civ_scale_to_255` (`0xFFF0730B`).
- **CTCSS Tones (`1B 00`/`01`, table `0xFFF885F6`, 50 tones):** 3 BCD bytes `00 XX YY` in 0.1 Hz units (`67.0` Hz = `00 06 70` through `254.1` Hz = `00 25 41`).
- **DTCS Codes (`1B 02`, table `0xFFF8867C`, 104 codes):** 1 polarity byte (high nibble TX 0=N/1=R, low nibble RX 0=N/1=R) + 2 BCD bytes encoding the 3-digit octal code (`023`–`754`).
- **Duplex Offset (`0C`/`0D`, `1A 00`/`01`):** 3 BCD bytes LSB-first in 100 Hz units.
- **47-Byte Operating Record (`1A 00` offsets 4..50 & 51..97; `1A 01` after band+reg):** `[0..4]` freq, `[5..6]` mode+filter(1–3), `[7]` data mode 0/1, `[8]` hi=duplex(0–2) lo=tone(0–3), `[9]` hi=DSQL(0–2), `[10..12]` repeater tone, `[13..15]` TSQL tone, `[16..18]` DTCS pol+code, `[19]` CSQL 0–99, `[20..22]` duplex offset, `[23..30]` UR, `[31..38]` R1, `[39..46]` R2 (if R1 ends in `G`, R2 must be blank). `1A 00` full write is 114 bytes: `bank(1) + ch(2 BCD 0001-0109) + split/sel(1; 0xFF erases ch 1-99) + RX_rec(47) + TX_rec(47) + name(16)`.

## 2. Complete CI-V Command & Subcommand Matrix (0x00–0x28)

Unimplemented command slots returning immediate NG (`FA`): **`0x12`**, **`0x1D`**, **`0x22`**, **`0x23`**, **`0x24`** (mapped to sentinel descriptor 0), plus **`0x27`** and **`0x28`** (above command map upper bound `0x26`).

| # | Cmd | Sub | Flags | R len | W len | Set Handler | Read Builder | Read Precheck | Description |
|---:|---|---|---|---|---|---|---|---|---|
| 1 | `0x00` | - | `N` | - | 1–5 | `civ_00_set_frequency` (`0xFFF07847`) | - | - | Send frequency (transceive, 5 BCD bytes, no reply) |
| 2 | `0x01` | - | `N` | - | 1–2 | `civ_01_set_mode` (`0xFFF07938`) | - | - | Send mode and optional filter (transceive, 1-2 bytes, no reply) |
| 3 | `0x02` | - | `N` | 0 | - | - | `civ_read_02_band_edges` (`0xFFF0ACC8`) | `civ_check_ok` (`0xFFF0A6E2`) | Read band edge frequencies (lower 5B BCD + 0x2D + upper 5B BCD) |
| 4 | `0x03` | - | `N` | 0 | - | - | `civ_read_03_frequency` (`0xFFF0AD23`) | `civ_check_ok` (`0xFFF0A6E2`) | Read operating frequency (5 BCD bytes) |
| 5 | `0x04` | - | `N` | 0 | - | - | `civ_read_04_mode` (`0xFFF0AD41`) | `civ_check_ok` (`0xFFF0A6E2`) | Read operating mode and filter (2 bytes) |
| 6 | `0x05` | - | `N` | - | 1–5 | `civ_05_set_frequency` (`0xFFF0784F`) | - | - | Set operating frequency (5 BCD bytes) |
| 7 | `0x06` | - | `N` | - | 1–2 | `civ_06_set_mode` (`0xFFF07941`) | - | - | Set operating mode and optional filter (1-2 bytes) |
| 8 | `0x07` | `-` (`0xFE`) | `ND` | - | 0 | `civ_07_select_vfo` (`0xFFF07B3A`) | - | - | Select VFO mode (no subcommand) |
| 9 | `0x07` | `0x00` | `ND` | - | 0 | `civ_07_00_select_vfo_a` (`0xFFF07B61`) | - | - | Select VFO A |
| 10 | `0x07` | `0x01` | `ND` | - | 0 | `civ_07_01_select_vfo_b` (`0xFFF07B64`) | - | - | Select VFO B |
| 11 | `0x07` | `0xA0` | `N` | - | 0 | `civ_07_A0_equalize_vfo` (`0xFFF07C12`) | - | - | Equalise VFO A and B (A=B) |
| 12 | `0x07` | `0xB0` | `N` | - | 0 | `civ_07_B0_exchange_vfo` (`0xFFF07C70`) | - | - | Exchange VFO A and B (A/B) |
| 13 | `0x08` | `-` (`0xFE`) | `ND` | - | 0–2 | `civ_08_select_memory` (`0xFFF07CB4`) | - | - | Select Memory mode (optional 2B BCD channel 0001-0109) |
| 14 | `0x08` | `0xA0` | `ND` | - | 1–2 | `civ_08_A0_select_bank` (`0xFFF07E0E`) | - | - | Select Memory Bank (1B BCD 01-05) |
| 15 | `0x09` | - | `N` | - | 0 | `civ_09_memory_write` (`0xFFF07EF7`) | - | - | Write current VFO to selected memory channel |
| 16 | `0x0A` | - | `N` | - | 0 | `civ_0A_memory_to_vfo` (`0xFFF07F4C`) | - | - | Transfer memory channel to VFO |
| 17 | `0x0B` | - | `N` | - | 0 | `civ_0B_memory_clear` (`0xFFF07FAC`) | - | - | Clear selected memory channel (channels 1-99 only) |
| 18 | `0x0C` | - | `N` | 0 | - | - | `civ_read_0C_offset` (`0xFFF0AD6C`) | `civ_check_not_weather_offset` (`0xFFF0A6E5`) | Read current band's duplex offset frequency (3 BCD bytes, 100 Hz steps) |
| 19 | `0x0D` | - | `N` | - | 1–3 | `civ_0D_set_offset` (`0xFFF08046`) | - | - | Write current band's duplex offset frequency (3 BCD bytes, 100 Hz steps) |
| 20 | `0x0E` | `-` (`0xFE`) | `N` | - | 1 | `civ_0E_Ax_set_df_span` (`0xFFF08159`) | - | - | Set delta-F scan span (no subcommand, 1 byte: A1=+-5k .. A7=+-1M) |
| 21 | `0x0E` | `0x00` | `N` | - | 0 | `civ_0E_00_stop_scan` (`0xFFF080CC`) | - | - | Cancel scan |
| 22 | `0x0E` | `0x01` | `NB` | - | 0 | `civ_0E_start_scan` (`0xFFF080D7`) | - | - | Start programmed/memory scan |
| 23 | `0x0E` | `0x02` | `NB` | - | 0 | `civ_0E_02_programmed_scan` (`0xFFF080E7`) | - | - | Start programmed scan |
| 24 | `0x0E` | `0x03` | `NB` | - | 0 | `civ_0E_03_df_scan` (`0xFFF080EB`) | - | - | Start delta-F scan |
| 25 | `0x0E` | `0x12` | `NB` | - | 0 | `civ_0E_12_fine_programmed_scan` (`0xFFF080EF`) | - | - | Start fine programmed scan |
| 26 | `0x0E` | `0x13` | `NB` | - | 0 | `civ_0E_13_fine_df_scan` (`0xFFF080F3`) | - | - | Start fine delta-F scan |
| 27 | `0x0E` | `0x22` | `NB` | - | 0 | `civ_0E_22_memory_scan` (`0xFFF080F6`) | - | - | Start memory scan |
| 28 | `0x0E` | `0x23` | `NB` | - | 0 | `civ_0E_23_select_memory_scan` (`0xFFF080F9`) | - | - | Start select memory scan |
| 29 | `0x0E` | `0x24` | `NB` | - | 0 | `civ_0E_24_mode_select_scan` (`0xFFF080FC`) | - | - | Start mode select memory scan |
| 30 | `0x0E` | `0xB0` | `N` | - | 0 | `civ_0E_Bx_select_mark` (`0xFFF0818E`) | - | - | Clear select channel flag on current memory |
| 31 | `0x0E` | `0xB1` | `N` | - | 0 | `civ_0E_B1_set_select_mark` (`0xFFF08191`) | - | - | Set select channel flag on current memory |
| 32 | `0x0E` | `0xD0` | `N` | - | 0 | `civ_0E_Dx_scan_resume` (`0xFFF081D0`) | - | - | Set scan resume OFF |
| 33 | `0x0E` | `0xD3` | `N` | - | 0 | `civ_0E_D3_scan_resume_on` (`0xFFF081D3`) | - | - | Set scan resume ON |
| 34 | `0x0F` | `-` (`0xFE`) | `N` | 0 | - | - | `civ_read_0F_split_duplex` (`0xFFF0AD93`) | `civ_check_not_blank` (`0xFFF0A708`) | Read split/duplex status (no subcommand: 00 off, 01 split, 11 DUP-, 12 DUP+) |
| 35 | `0x0F` | `0x00` | `N` | - | 0 | `civ_0F_split` (`0xFFF081E9`) | - | - | Split OFF |
| 36 | `0x0F` | `0x01` | `N` | - | 0 | `civ_0F_split` (`0xFFF081E9`) | - | - | Split ON |
| 37 | `0x0F` | `0x10` | `N` | - | 0 | `civ_0F_duplex` (`0xFFF08244`) | - | - | Simplex (DUP OFF) |
| 38 | `0x0F` | `0x11` | `N` | - | 0 | `civ_0F_11_dup_minus` (`0xFFF08247`) | - | - | DUP- (minus duplex) |
| 39 | `0x0F` | `0x12` | `N` | - | 0 | `civ_0F_12_dup_plus` (`0xFFF0824A`) | - | - | DUP+ (plus duplex) |
| 40 | `0x10` | - | `N` | 0 | 1 | `civ_10_set_tuning_step` (`0xFFF0832A`) | `civ_read_10_step` (`0xFFF0ADF0`) | `civ_check_step_available` (`0xFFF0A6E9`) | Read/set tuning step (00..13) |
| 41 | `0x11` | - | `N` | 0 | 1 | `civ_11_set_attenuator` (`0xFFF08408`) | `civ_read_11_attenuator` (`0xFFF0AEAB`) | `civ_check_rf_frontend` (`0xFFF0A730`) | Read/set attenuator (00 off, 12 on) |
| 0 | `0x12` | - | - | - | - | - | - | - | *Unimplemented (sentinel descriptor 0 -> NG `FA`)* |
| 42 | `0x13` | `0x00` | `N` | - | 0 | `civ_13_speak` (`0xFFF08385`) | - | - | Voice synthesizer: announce all (freq + mode + S-meter) |
| 43 | `0x13` | `0x01` | `N` | - | 0 | `civ_13_speak` (`0xFFF08385`) | - | - | Voice synthesizer: announce frequency and S-meter |
| 44 | `0x13` | `0x02` | `N` | - | 0 | `civ_13_02_speak_mode` (`0xFFF083D1`) | - | - | Voice synthesizer: announce operating mode |
| 45 | `0x14` | `0x01` | `N` | 0 | 1–2 | `civ_14_01_set_af` (`0xFFF08471`) | `civ_read_14_01_af` (`0xFFF0AEC3`) | `civ_check_ok` (`0xFFF0A6E2`) | Read/set AF gain level (0000-0255) |
| 46 | `0x14` | `0x02` | `N` | 0 | 1–2 | `civ_14_02_set_rf` (`0xFFF08488`) | `civ_read_14_02_rf` (`0xFFF0AECE`) | `civ_check_ok` (`0xFFF0A6E2`) | Read/set RF gain level (0000-0255) |
| 47 | `0x14` | `0x03` | `N` | 0 | 1–2 | `civ_14_03_set_sql` (`0xFFF08491`) | `civ_read_14_03_sql` (`0xFFF0AED9`) | `civ_check_ok` (`0xFFF0A6E2`) | Read/set squelch level (0000-0255) |
| 48 | `0x14` | `0x06` | `N` | 0 | 1–2 | `civ_14_set_level_callback` (`0xFFF084DF`) | `civ_read_14_06_nr` (`0xFFF0AEE4`) | `civ_check_ok` (`0xFFF0A6E2`) | Read/set NR level (0000-0255) |
| 49 | `0x14` | `0x07` | `N` | 0 | 1–2 | `civ_14_set_pbt` (`0xFFF0860D`) | `civ_read_14_pbt` (`0xFFF0AFC2`) | `civ_check_pbt` (`0xFFF0A734`) | Read/set Inner PBT position (0000-0255, 128 center) |
| 50 | `0x14` | `0x08` | `N` | 0 | 1–2 | `civ_14_08_set_pbt_outside` (`0xFFF08612`) | `civ_read_14_08_pbt_outside` (`0xFFF0AFC5`) | `civ_check_pbt_outside` (`0xFFF0A737`) | Read/set Outer PBT position (0000-0255, 128 center) |
| 51 | `0x14` | `0x09` | `N` | 0 | 1–2 | `civ_14_09_set_cw_pitch` (`0xFFF084E9`) | `civ_read_14_09_pitch` (`0xFFF0AEFC`) | `civ_check_ok` (`0xFFF0A6E2`) | Read/set CW pitch (0000-0255 -> 300-900 Hz) |
| 52 | `0x14` | `0x0A` | `N` | 0 | 1–2 | `civ_14_0A_set_rf_power` (`0xFFF084F3`) | `civ_read_14_0A_power` (`0xFFF0AF23`) | `civ_check_not_blank` (`0xFFF0A708`) | Read/set RF power (0000-0255) |
| 53 | `0x14` | `0x0B` | `N` | 0 | 1–2 | `civ_14_0B_set_mic_gain` (`0xFFF0850C`) | `civ_read_14_0B_mic` (`0xFFF0AF2E`) | `civ_check_ok` (`0xFFF0A6E2`) | Read/set Mic gain (0000-0255) |
| 54 | `0x14` | `0x0C` | `N` | 0 | 1–2 | `civ_14_0C_set_key_speed` (`0xFFF08516`) | `civ_read_14_0C_key_speed` (`0xFFF0AF39`) | `civ_check_ok` (`0xFFF0A6E2`) | Read/set Key speed (0000-0255 -> 6-48 WPM) |
| 55 | `0x14` | `0x0D` | `N` | 0 | 1–2 | `civ_14_0D_set_notch_position` (`0xFFF0851F`) | `civ_read_14_0D_notch` (`0xFFF0AF44`) | `civ_check_ok` (`0xFFF0A6E2`) | Read/set Manual notch filter position (0000-0255) |
| 56 | `0x14` | `0x0E` | `N` | 0 | 1–2 | `civ_14_set_scaled_item` (`0xFFF0855F`) | `civ_read_14_scaled_item` (`0xFFF0AF57`) | `civ_check_ok` (`0xFFF0A6E2`) | Read/set Speech compressor level (0000-0255) |
| 57 | `0x14` | `0x0F` | `N` | 0 | 1–2 | `civ_14_0F_set_bkin_delay` (`0xFFF08567`) | `civ_read_14_0F_bkin_delay` (`0xFFF0AF5D`) | `civ_check_ok` (`0xFFF0A6E2`) | Read/set Break-in delay (0000-0255) |
| 58 | `0x14` | `0x12` | `N` | 0 | 1–2 | `civ_14_12_set_nb_level` (`0xFFF0856F`) | `civ_read_14_12_nb_level` (`0xFFF0AF63`) | `civ_check_ok` (`0xFFF0A6E2`) | Read/set NB level (0000-0255) |
| 59 | `0x14` | `0x15` | `N` | 0 | 1–2 | `civ_14_15_set_monitor_level` (`0xFFF08577`) | `civ_read_14_15_monitor_level` (`0xFFF0AF69`) | `civ_check_ok` (`0xFFF0A6E2`) | Read/set Monitor gain (0000-0255) |
| 60 | `0x14` | `0x16` | `N` | 0 | 1–2 | `civ_14_16_set_vox_gain` (`0xFFF0857F`) | `civ_read_14_16_vox_gain` (`0xFFF0AF6F`) | `civ_check_ok` (`0xFFF0A6E2`) | Read/set VOX gain (0000-0255) |
| 61 | `0x14` | `0x17` | `N` | 0 | 1–2 | `civ_14_17_set_anti_vox` (`0xFFF08587`) | `civ_read_14_17_anti_vox` (`0xFFF0AF75`) | `civ_check_ok` (`0xFFF0A6E2`) | Read/set Anti-VOX gain (0000-0255) |
| 62 | `0x14` | `0x18` | `N` | 0 | 1–2 | `civ_14_18_set_lcd_contrast` (`0xFFF0858F`) | `civ_read_14_18_lcd_contrast` (`0xFFF0AF7B`) | `civ_check_ok` (`0xFFF0A6E2`) | Read/set Contrast (0000-0255) |
| 63 | `0x14` | `0x19` | `N` | 0 | 1–2 | `civ_14_19_set_lcd_backlight` (`0xFFF08597`) | `civ_read_14_19_lcd_backlight` (`0xFFF0AF81`) | `civ_check_ok` (`0xFFF0A6E2`) | Read/set LCD backlight brightness (0000-0255) |
| 64 | `0x15` | `0x01` | `N` | 0 | - | - | `civ_read_15_01_squelch` (`0xFFF0AE2F`) | `civ_check_ok` (`0xFFF0A6E2`) | Read squelch status (00 closed, 01 open) |
| 65 | `0x15` | `0x02` | `N` | 0 | - | - | `civ_read_15_meter` (`0xFFF0AE55`) | `civ_check_ok` (`0xFFF0A6E2`) | Read S-meter level (0000-0255) |
| 66 | `0x15` | `0x05` | `N` | 0 | - | - | `civ_read_15_05` (`0xFFF0AE59`) | `civ_check_ok` (`0xFFF0A6E2`) | Read un-muted audio-gate open state (0xD5B1, 00 closed / 01 open) |
| 67 | `0x15` | `0x11` | `N` | 0 | - | - | `civ_read_15_11_power` (`0xFFF0AE78`) | `civ_check_ok` (`0xFFF0A6E2`) | Read RF power meter (0000-0255) |
| 68 | `0x15` | `0x12` | `N` | 0 | - | - | `civ_read_15_12_swr` (`0xFFF0AE7C`) | `civ_check_ok` (`0xFFF0A6E2`) | Read SWR meter (0000-0255) |
| 69 | `0x15` | `0x13` | `N` | 0 | - | - | `civ_read_15_13_alc` (`0xFFF0AE80`) | `civ_check_ok` (`0xFFF0A6E2`) | Read ALC meter (0000-0255) |
| 70 | `0x15` | `0x14` | `N` | 0 | - | - | `civ_read_15_14_comp` (`0xFFF0AE83`) | `civ_check_ok` (`0xFFF0A6E2`) | Read COMP meter (0000-0255) |
| 71 | `0x15` | `0x15` | `N` | 0 | - | - | `civ_read_15_15_vd` (`0xFFF0AE86`) | `civ_check_ok` (`0xFFF0A6E2`) | Read VD supply voltage meter (0000-0255) |
| 72 | `0x15` | `0x16` | `N` | 0 | - | - | `civ_read_15_16_id` (`0xFFF0AE89`) | `civ_check_ok` (`0xFFF0A6E2`) | Read ID drain current meter (0000-0255) |
| 73 | `0x16` | `0x02` | `N` | 0 | 1 | `civ_16_02_set_preamp` (`0xFFF086A4`) | `civ_read_16_02_preamp` (`0xFFF0AFFB`) | `civ_check_rf_frontend` (`0xFFF0A730`) | Read/set Preamp (00 off, 01 P.AMP1, 02 P.AMP2) |
| 74 | `0x16` | `0x12` | `N` | 0 | 1 | `civ_16_12_set_agc` (`0xFFF086D5`) | `civ_read_16_12_agc` (`0xFFF0B028`) | `civ_check_agc` (`0xFFF0A775`) | Read/set AGC mode (01 fast, 02 mid, 03 slow) |
| 75 | `0x16` | `0x22` | `N` | 0 | 1 | `civ_16_set_switch` (`0xFFF0871A`) | `civ_read_16_22_nb` (`0xFFF0B036`) | `civ_check_ok` (`0xFFF0A6E2`) | Read/set Noise Blanker (00 off, 01 on) |
| 76 | `0x16` | `0x40` | `N` | 0 | 1 | `civ_16_40_set_nr` (`0xFFF08723`) | `civ_read_16_40_nr` (`0xFFF0B045`) | `civ_check_ok` (`0xFFF0A6E2`) | Read/set Noise Reduction (00 off, 01 on) |
| 77 | `0x16` | `0x41` | `N` | 0 | 1 | `civ_16_set_notch_mode` (`0xFFF087C3`) | `civ_read_16_41_auto_notch` (`0xFFF0B055`) | `civ_check_ok_auto_notch` (`0xFFF0A784`) | Read/set Auto Notch (00 off, 01 on) |
| 78 | `0x16` | `0x42` | `N` | 0 | 1 | `civ_16_set_tone_type` (`0xFFF087F7`) | `civ_read_16_42_tone` (`0xFFF0B065`) | `civ_check_not_blank` (`0xFFF0A708`) | Read/set Repeater tone (00 off, 01 on) |
| 79 | `0x16` | `0x43` | `N` | 0 | 1 | `civ_16_43_set_tsql` (`0xFFF087FA`) | `civ_read_16_43_tsql` (`0xFFF0B07B`) | `civ_check_not_blank` (`0xFFF0A708`) | Read/set Tone squelch TSQL (00 off, 01 on) |
| 80 | `0x16` | `0x44` | `N` | 0 | 1 | `civ_16_44_set_comp` (`0xFFF0872C`) | `civ_read_16_44_comp` (`0xFFF0B091`) | `civ_check_ok` (`0xFFF0A6E2`) | Read/set Speech compressor (00 off, 01 on) |
| 81 | `0x16` | `0x45` | `N` | 0 | 1 | `civ_16_45_set_monitor` (`0xFFF08778`) | `civ_read_16_45_monitor` (`0xFFF0B0A1`) | `civ_check_ok` (`0xFFF0A6E2`) | Read/set Monitor (00 off, 01 on) |
| 82 | `0x16` | `0x46` | `N` | 0 | 1 | `civ_16_46_set_vox` (`0xFFF0877E`) | `civ_read_16_46_vox` (`0xFFF0B0AD`) | `civ_check_ok` (`0xFFF0A6E2`) | Read/set VOX (00 off, 01 on) |
| 83 | `0x16` | `0x47` | `N` | 0 | 1 | `civ_16_47_set_bkin` (`0xFFF08865`) | `civ_read_16_47_bkin` (`0xFFF0B0BD`) | `civ_check_ok` (`0xFFF0A6E2`) | Read/set Break-in (00 off, 01 semi, 02 full) |
| 84 | `0x16` | `0x48` | `N` | 0 | 1 | `civ_16_48_set_manual_notch` (`0xFFF087C6`) | `civ_read_16_48_manual_notch` (`0xFFF0B0C9`) | `civ_check_ok_manual_notch` (`0xFFF0A787`) | Read/set Manual notch (00 off, 01 on) |
| 85 | `0x16` | `0x4B` | `N` | 0 | 1 | `civ_16_4B_set_dtcs` (`0xFFF087FD`) | `civ_read_16_4B_dtcs` (`0xFFF0B0D9`) | `civ_check_not_blank` (`0xFFF0A708`) | Read/set DTCS (00 off, 01 on) |
| 86 | `0x16` | `0x4C` | `N` | 0 | 1 | `civ_16_4C_set_vsc` (`0xFFF08786`) | `civ_read_16_4C_vsc` (`0xFFF0B0EF`) | `civ_check_ok_vsc` (`0xFFF0A78A`) | Read/set VSC (00 off, 01 on) |
| 87 | `0x16` | `0x4F` | `N` | 0 | 1 | `civ_16_4F_set_twin_peak` (`0xFFF0878E`) | `civ_read_16_4F_twin_peak` (`0xFFF0B0FF`) | `civ_check_ok` (`0xFFF0A6E2`) | Read/set RTTY twin peak filter (00 off, 01 on) |
| 88 | `0x16` | `0x50` | `N` | 0 | 1 | `civ_16_50_set_lock` (`0xFFF08795`) | `civ_read_16_50_lock` (`0xFFF0B10D`) | `civ_check_ok` (`0xFFF0A6E2`) | Read/set Dial/Panel lock (00 off, 01 on) |
| 89 | `0x16` | `0x56` | `N` | 0 | 1 | `civ_16_56_set_filter_shape` (`0xFFF09AB3`) | `civ_read_16_56_filter_shape` (`0xFFF0B5FB`) | `civ_check_filter_shape` (`0xFFF0A89F`) | Read/set DSP filter shape (00 sharp, 01 soft) |
| 90 | `0x16` | `0x57` | `N` | 0 | 1 | `civ_16_57_set_notch_width` (`0xFFF09B14`) | `civ_read_16_57_notch_width` (`0xFFF0B635`) | `civ_check_notch_width` (`0xFFF0A900`) | Read/set Manual notch width (00 wide, 01 mid, 02 narrow) |
| 91 | `0x16` | `0x58` | `N` | 0 | 1 | `civ_16_58_set_ssb_tx_bw` (`0xFFF09A9C`) | `civ_read_16_58_tx_bw` (`0xFFF0B5E2`) | `civ_check_ok` (`0xFFF0A6E2`) | Read/set SSB TX bandwidth (00 wide, 01 mid, 02 narrow) |
| 92 | `0x16` | `0x5B` | `N` | 0 | 1 | `civ_16_5B_set_digital_squelch` (`0xFFF09B4C`) | `civ_read_16_5B_dsql` (`0xFFF0B136`) | `civ_check_dsql` (`0xFFF0A716`) | Read/set Digital squelch (00 off, 01 DSQL, 02 CSQL) |
| 93 | `0x17` | `-` (`0xFE`) | `N` | - | 1–30 | `civ_17_send_cw_text` (`0xFFF0887C`) | - | - | Send CW message (up to 30 ASCII chars, or single 0xFF to abort) |
| 94 | `0x18` | `0x00` | `NSC` | - | 0 | `civ_18_00_power_off` (`0xFFF0891C`) | - | - | Power OFF (when running, AAF8=1) |
| 95 | `0x18` | `0x01` | `NS` | - | 0 | `civ_18_01_power_on` (`0xFFF08933`) | - | - | Power ON (when in standby, AAF8=3) |
| 96 | `0x19` | `0x00` | `N` | 0 | - | - | `civ_read_19_id` (`0xFFF0AE9E`) | `civ_check_ok` (`0xFFF0A6E2`) | Read transceiver ID (returns configured CI-V address, default 0x88) |
| 97 | `0x1A` | `0x00` | `N` | 3 | 4–114 | `civ_1A_00_write_memory` (`0xFFF0894A`) | `civ_read_1A_00_memory` (`0xFFF0B146`) | `civ_check_memory_number` (`0xFFF0A78D`) | Read/write memory channel record (bank 1-5, ch 1-109; 114B write or 4B ending 0xFF to erase) |
| 98 | `0x1A` | `0x01` | `N` | 2 | 17–49 | `civ_1A_01_write_band_stack` (`0xFFF08AAF`) | `civ_read_1A_01_band_stack` (`0xFFF0B1DC`) | `civ_check_band_stack_number` (`0xFFF0A7B1`) | Read/write band stacking register (band 1-13, reg 1-3, 47B record) |
| 99 | `0x1A` | `0x02` | `N` | 1 | 2–71 | `civ_1A_02_write_keyer_memory` (`0xFFF08AFC`) | `civ_read_1A_02_keyer` (`0xFFF0B216`) | `civ_check_keyer_number` (`0xFFF0A7C2`) | Read/write CW keyer memory (mem 1-4, up to 70 chars) |
| 100 | `0x1A` | `0x03` | `N` | 0 | 1 | `civ_1A_03_set_filter_width` (`0xFFF08BBB`) | `civ_read_1A_03_filter_width` (`0xFFF0B238`) | `civ_check_filter_width` (`0xFFF0A7CD`) | Read/set IF filter width index |
| 101 | `0x1A` | `0x04` | `N` | 0 | 1 | `civ_1A_04_set_agc_time` (`0xFFF08C33`) | `civ_read_1A_04_agc_time` (`0xFFF0B270`) | `civ_check_agc_time` (`0xFFF0A7DB`) | Read/set AGC time constant (00-13; not FM/DV/WFM) |
| 102 | `0x1A` | `0x05` | `N` | 2 | 3–58 | `civ_1A_05_write` (`0xFFF09993`) | `civ_read_1A_05` (`0xFFF0B55D`) | `civ_check_set_item` (`0xFFF0A7F9`) | Read/write Set-mode item (2-byte BCD item 0001-0221 + value) |
| 103 | `0x1A` | `0x06` | `N` | 0 | 1–2 | `civ_1A_06_set_data_mode` (`0xFFF099E7`) | `civ_read_1A_06_data_mode` (`0xFFF0B5AD`) | `civ_check_data_mode` (`0xFFF0A830`) | Read/set DATA mode (00 off, 01 on) and filter (01-03) |
| 104 | `0x1A` | `0xD0` | `NC` | - | 0 | `civ_1A_D0_request_mode3` (`0xFFF09BBD`) | - | - | UNDOCUMENTED: Request Main CPU restart reason 3 (All Reset via 0xFFF1CF2E) |
| 105 | `0x1A` | `0xD1` | `NC` | - | 1 | `civ_1A_D1_request_mode45` (`0xFFF09BC6`) | - | - | UNDOCUMENTED: Request Emergency mode off (00 -> mode 5) / on (01 -> mode 4), gated on 0xAF1C b4 |
| 106 | `0x1A` | `0xD2` | `N` | - | 16 | `civ_1A_D2_enter_dv_check` (`0xFFF09BED`) | - | - | UNDOCUMENTED: Enter DV Check mode (16-byte password 'SX-3393 DV Check', requires DV unit) |
| 107 | `0x1A` | `0xD3` | `N` | - | 0 | `civ_1A_D3_tuner_cmd` (`0xFFF09C29`) | - | - | UNDOCUMENTED: Serial tuner test command (queues 6B frame C0 F2 F0 00 00 AB if 0x8912 b1 set; always NG in IC-7100) |
| 108 | `0x1A` | `0xE0` | `NC` | - | 14 | `civ_1A_E0_enter_adjust` (`0xFFF09C4D`) | - | - | UNDOCUMENTED: Enter Factory Adjustment mode (14-byte password 'SX-3393 Adjust' -> restart mode 1) |
| 109 | `0x1A` | `0xE1` | `AC` | - | 0 | `civ_1A_E1_leave_adjust` (`0xFFF09C73`) | - | - | UNDOCUMENTED: Leave Factory Adjustment mode (restart mode 2 when idle, adjust mode only) |
| 110 | `0x1A` | `0xE2` | `A` | - | 1–2 | `civ_1A_E2_select_adjust_item` (`0xFFF09C87`) | - | - | UNDOCUMENTED: Select Factory Adjustment item (1-2 BCD bytes -> item 0..108, adjust mode only) |
| 111 | `0x1A` | `0xE3` | `A` | - | 0 | `civ_1A_E3_adjust_execute` (`0xFFF09CB5`) | - | - | UNDOCUMENTED: Execute automatic Factory Adjustment step (adjust mode only) |
| 112 | `0x1A` | `0xE4` | `A` | 0 | - | - | `civ_read_1A_E4_adjust_status` (`0xFFF0B653`) | `civ_check_ok_adjust_status` (`0xFFF0A8FD`) | UNDOCUMENTED: Read Factory Adjustment status byte 0x2C1D (adjust mode only) |
| 113 | `0x1A` | `0xE5` | `A` | - | 2–4 | `civ_1A_E5_write_adjust_value` (`0xFFF09CC7`) | - | - | UNDOCUMENTED: Write Factory Adjustment value (1B BCD index + 1-3B BCD value 0..65535, adjust mode only) |
| 114 | `0x1B` | `0x00` | `N` | 0 | 2–3 | `civ_1B_set_tone` (`0xFFF09D0F`) | `civ_read_1B_00_tone` (`0xFFF0B65F`) | `civ_check_tone` (`0xFFF0A8D4`) | Read/set repeater tone frequency (3 bytes BCD, 0.1 Hz units, 50 CTCSS tones) |
| 115 | `0x1B` | `0x01` | `N` | 0 | 2–3 | `civ_1B_01_set_tsql_tone` (`0xFFF09D14`) | `civ_read_1B_01_tsql` (`0xFFF0B66A`) | `civ_check_tone` (`0xFFF0A8D4`) | Read/set TSQL tone frequency (3 bytes BCD, 0.1 Hz units, 50 CTCSS tones) |
| 116 | `0x1B` | `0x02` | `N` | 0 | 2–3 | `civ_1B_02_set_dtcs` (`0xFFF09D8E`) | `civ_read_1B_02_dtcs` (`0xFFF0B675`) | `civ_check_tone` (`0xFFF0A8D4`) | Read/set DTCS code and polarity (1B TX/RX polarity + 2B BCD octal code, 104 codes) |
| 117 | `0x1B` | `0x07` | `N` | 0 | 1 | `civ_1B_07_set_csql` (`0xFFF09E05`) | `civ_read_1B_07_csql` (`0xFFF0B68C`) | `civ_check_dv_record` (`0xFFF0A84B`) | Read/set DV digital code squelch CSQL code (00-99) |
| 118 | `0x1C` | `0x00` | `N` | 0 | 1 | `civ_1C_00_set_ptt` (`0xFFF09E69`) | `civ_read_1C_00_tx` (`0xFFF0B6A4`) | `civ_check_ok` (`0xFFF0A6E2`) | Read/set Transceive PTT (00 RX, 01 TX) |
| 119 | `0x1C` | `0x01` | `NT` | 0 | 1 | `civ_1C_01_set_tuner` (`0xFFF0A010`) | `civ_read_1C_01_tuner` (`0xFFF0B6B3`) | `civ_check_tuner` (`0xFFF0A918`) | Read/set Antenna tuner (00 off, 01 on, 02 start tune) |
| 120 | `0x1C` | `0x02` | `N` | 0 | 1 | `civ_1C_02_set_xfc` (`0xFFF0A07C`) | `civ_read_1C_02_xfc` (`0xFFF0B6C2`) | `civ_check_ok` (`0xFFF0A6E2`) | Read/set Transmit frequency monitor XFC (00 off, 01 on) |
| 121 | `0x1C` | `0x03` | `N` | 0 | - | - | `civ_read_1C_03_tx_freq` (`0xFFF0B6D1`) | `civ_check_tx_freq` (`0xFFF0A91C`) | Read transmit frequency (5 BCD bytes; also sent unsolicited when CI-V Output for ANT enabled) |
| 122 | `0x1C` | `0x04` | `N` | 0 | 1 | `civ_1C_04_set_ant_output` (`0xFFF0A0CE`) | `civ_read_1C_04_ant_output` (`0xFFF0B706`) | `civ_check_ok` (`0xFFF0A6E2`) | Read/set CI-V Output (for ANT) setting (00 off, 01 on; RAM 0xC432) |
| 0 | `0x1D` | - | - | - | - | - | - | - | *Unimplemented (sentinel descriptor 0 -> NG `FA`)* |
| 123 | `0x1E` | `0x00` | `N` | 0 | - | - | `civ_read_1E_00_band_count` (`0xFFF0B714`) | `civ_check_ok_band_count` (`0xFFF0A937`) | Read number of available TX frequency bands (1B BCD) |
| 124 | `0x1E` | `0x01` | `N` | 1 | - | - | `civ_read_1E_01_band_edges` (`0xFFF0B727`) | `civ_check_tx_band_number` (`0xFFF0A93A`) | Read factory TX band edge (1B BCD index -> lower, 0x2D, upper) |
| 125 | `0x1E` | `0x02` | `N` | 0 | - | - | `civ_read_1E_02_user_band_count` (`0xFFF0B75E`) | `civ_check_ok_user_band_count` (`0xFFF0A95B`) | Read number of programmed user TX band edges (1B BCD, 00-30) |
| 126 | `0x1E` | `0x03` | `N` | 1 | 2–12 | `civ_1E_03_set_user_band_edge` (`0xFFF0A0F0`) | `civ_read_1E_03_user_band_edges` (`0xFFF0B771`) | `civ_check_user_band_number` (`0xFFF0A95E`) | Read/write/delete user TX band edge (1B BCD 01-30 + lower, 0x2D, upper, or 0xFF to delete) |
| 127 | `0x1F` | `0x00` | `N` | 0 | 12 | `civ_1F_00_set_my_call` (`0xFFF0A1FA`) | `civ_read_1F_00_my_call` (`0xFFF0B7BF`) | `civ_check_dv_unit` (`0xFFF0A872`) | Read/set DV MY call sign and 4-char note (12 ASCII chars) |
| 128 | `0x1F` | `0x01` | `N` | 0 | 24 | `civ_1F_01_set_ur_r1_r2` (`0xFFF0A281`) | `civ_read_1F_01_ur_r1_r2` (`0xFFF0B7D5`) | `civ_check_dv_record` (`0xFFF0A84B`) | Read/set DV UR, R1, R2 call signs (24 ASCII chars) |
| 129 | `0x1F` | `0x02` | `N` | 0 | 1–20 | `civ_1F_02_set_tx_message` (`0xFFF0A3BA`) | `civ_read_1F_02_tx_message` (`0xFFF0B80F`) | `civ_check_dv_unit` (`0xFFF0A872`) | Read/set DV TX message (up to 20 chars, or 0xFF to select OFF) |
| 130 | `0x20` | `0x00` | `N` | 1 | 2 | `civ_20_00_set_auto_output` (`0xFFF0A45D`) | `civ_read_20_00` (`0xFFF0B8A1`) | `civ_check_dv_output` (`0xFFF0A880`) | Read last RX DV call signs (00) or enable/disable auto-output (00 00/01) |
| 131 | `0x20` | `0x01` | `N` | 1 | 2 | `civ_20_01_set_auto_output` (`0xFFF0A496`) | `civ_read_20_01` (`0xFFF0B911`) | `civ_check_dv_output` (`0xFFF0A880`) | Read last RX DV message (00) or enable/disable auto-output (00 00/01) |
| 132 | `0x20` | `0x02` | `N` | 1 | 2 | `civ_20_02_set_auto_output` (`0xFFF0A4CF`) | `civ_read_20_02` (`0xFFF0B961`) | `civ_check_dv_output` (`0xFFF0A880`) | Read DV RX status (00) or enable/disable auto-output (00 00/01) |
| 133 | `0x21` | `0x00` | `N` | 0 | 1–3 | `civ_21_00_set_rit` (`0xFFF0A529`) | `civ_read_21_00_rit` (`0xFFF0B991`) | `civ_check_rit` (`0xFFF0A97C`) | Read/set RIT frequency offset (2B BCD little-endian + sign 00/01, +-9999 Hz) |
| 134 | `0x21` | `0x01` | `N` | 0 | 1 | `civ_21_01_set_rit_on` (`0xFFF0A5A9`) | `civ_read_21_01_rit_on` (`0xFFF0B9A2`) | `civ_check_rit_switch` (`0xFFF0A980`) | Read/set RIT switch (00 off, 01 on) |
| 0 | `0x22` | - | - | - | - | - | - | - | *Unimplemented (sentinel descriptor 0 -> NG `FA`)* |
| 0 | `0x23` | - | - | - | - | - | - | - | *Unimplemented (sentinel descriptor 0 -> NG `FA`)* |
| 0 | `0x24` | - | - | - | - | - | - | - | *Unimplemented (sentinel descriptor 0 -> NG `FA`)* |
| 135 | `0x25` | - | `N` | 1 | 2–6 | `civ_25_set_freq_sel_unsel` (`0xFFF0A61C`) | `civ_read_25_freq` (`0xFFF0B9B2`) | `civ_check_sel_unsel` (`0xFFF0A984`) | Read/set Selected (00) or Unselected (01) VFO frequency (1B sel + 5B BCD) |
| 136 | `0x26` | - | `N` | 1 | 2–4 | `civ_26_set_mode_sel_unsel` (`0xFFF0A686`) | `civ_read_26_mode` (`0xFFF0BA0F`) | `civ_check_sel_unsel` (`0xFFF0A984`) | Read/set Selected (00) or Unselected (01) VFO mode, data mode, and filter |
| - | `0x27`–`0x28` | - | - | - | - | - | - | - | *Above table bound (`> 0x26`) -> NG `FA` (no spectrum scope / voice TX CI-V in IC-7100)* |

## 3. Complete `1A 05` Set-Mode Item Table (`0001`–`0221`)

Command `1A 05 <hi_bcd> <lo_bcd> [<value...>]` looks up the 4-digit BCD item (`0001`–`0221`) via `civ_1A_05_lookup` (`0xFFF08C88`) in the 221-entry table at `0xFFF88282` (`{u8 encoding_type, u8 group, u16 group_index}`). Items hidden for the radio's region or requiring an absent DV unit (`0xE9DF == 0`) return NG (`FA`).
- **Group 0 (`0xFFF87280`, 32 B/entry):** 10 quick-menu level items (`civ_1A_05_write_group0` `0xFFF08D70`).
- **Group 1 (`0xFFF81D1C`, 32 B/entry):** 205 standard set-mode items (`civ_1A_05_write_group1` `0xFFF0911D`); menu captions come from controller flash `0x080559A4` (stride 32 B; narrow-zero glyph `0x0F` normalized to `0`). Items `0217`–`0220` have empty set-menu captions in flash because they belong to quick-menu / display options (`Weather Alert`, `Memory Name Display`, `Display Type`, `Compass Direction`).
- **Group 2 (`0xFFF85B58`, 36 B/entry):** 6 composite offset/text/position items (`civ_1A_05_write_group2` `0xFFF08DD6`).

### 3.1 `1A 05` Encoding Types (`0`–`14`)

| Type | Encoding & Wire Format |
|---:|---|
| 0 | BCD1 (1 byte, 00-99; raw hex 01-DF for CI-V Address) |
| 1 | LEVEL (2 bytes BCD, 0000-0255) |
| 2 | NUM4 (2 bytes BCD, 0000-9999) |
| 3 | UTC (3 bytes: HH MM sign 00/01; signed i16 in 5-min steps, -168..+168) |
| 4 | OFFSET (3 bytes BCD LSB-first, duplex offset in 100 Hz units) |
| 5 | SPLIT (4 bytes: 3 bytes BCD kHz + sign 00/01, +-9999 kHz) |
| 6 | BW (1 byte: two nibbles for SSB TX lower/upper cut indices) |
| 7 | TEXT (variable ASCII up to 56 chars, space-padded, bitmap 0xFFF980D1) |
| 8 | HPF/LPF (2 bytes: high-pass index + low-pass index; HPF < LPF) |
| 9 | AREA (3 bytes / 6 BCD digits in 0.1 m; stored u16 metres 80..59990) |
| 10 | REMAP (1 byte: Auto Repeater 0-2, order depends on region 0xAF1C b0 / 0xAF1D b7) |
| 11 | DATE (4 bytes BCD: YYYY MM DD, 2000-2099) |
| 12 | TIME (2 bytes BCD: HH MM, 00:00-23:59) |
| 13 | POS (15 bytes: lat 4B + N/S + lon 5B + E/W + alt 3B + sign) |
| 14 | SYM (2 ASCII chars of GPS-A symbol No.1-4, stored at 0xC3AB + 2n) |

### 3.2 All 221 `1A 05` Items

| Item | Grp | Type | RAM | Min..Max | Default | Apply Callback | Menu Name / Description |
|---|---:|---:|---|---|---:|---|---|
| `0001` | 1 | `0` (BCD1) | `0xC2B3` | 0..1 | 0 | `apply_dsp_update` (`0xFFF3CB75`) | Monitor |
| `0002` | 1 | `1` (LEVEL) | `0xC2B4` | 0..255 | 128 | `apply_dsp_update` (`0xFFF3CB75`) | Monitor Level |
| `0003` | 1 | `1` (LEVEL) | `0xC2B5` | 0..255 | 128 | `apply_beep_level` (`0xFFF3CA6F`) | Beep Level |
| `0004` | 1 | `0` (BCD1) | `0xC2B6` | 0..1 | 1 | `apply_beep_level` (`0xFFF3CA6F`) | Beep Level Limit |
| `0005` | 1 | `0` (BCD1) | `0xC2B7` | 0..1 | 1 | `setting_apply_none` (`0xFFF3CA6A`) | Beep (Confirmation) |
| `0006` | 1 | `0` (BCD1) | `0xC2B8` | 0..3 | 1 | `apply_band_edge_beep` (`0xFFF3CA99`) | Band Edge Beep |
| `0007` | 1 | `0` (BCD1) | `0xC2B9` | 0..2 | 2 | `apply_rf_sql_control` (`0xFFF3CAA2`) | RF/SQL Control |
| `0008` | 1 | `0` (BCD1) | `0xC2BA` | 0..5 | 0 | `setting_apply_none` (`0xFFF3CA6A`) | TX Delay (HF) |
| `0009` | 1 | `0` (BCD1) | `0xC2BB` | 0..5 | 0 | `setting_apply_none` (`0xFFF3CA6A`) | TX Delay (50M) |
| `0010` | 1 | `0` (BCD1) | `0xC2BC` | 0..5 | 0 | `setting_apply_none` (`0xFFF3CA6A`) | TX Delay (70M) |
| `0011` | 1 | `0` (BCD1) | `0xC2BD` | 0..5 | 0 | `setting_apply_none` (`0xFFF3CA6A`) | TX Delay (144M) |
| `0012` | 1 | `0` (BCD1) | `0xC2BE` | 0..5 | 0 | `setting_apply_none` (`0xFFF3CA6A`) | TX Delay (430M) |
| `0013` | 1 | `0` (BCD1) | `0xC2BF` | 0..5 | 0 | `apply_time_out_timer` (`0xFFF3CCF7`) | Time-Out Timer |
| `0014` | 1 | `0` (BCD1) | `0xC2C0` | 0..1 | 0 | `apply_ptt_lock` (`0xFFF3CCEE`) | PTT Lock |
| `0015` | 1 | `0` (BCD1) | `0xC2C1` | 0..1 | 1 | `setting_apply_none` (`0xFFF3CA6A`) | Quick SPLIT |
| `0016` | 2 | `5` (SPLIT) | `0xC2C2` | - | - | `setting_apply_none` (`0xFFF3CA6A`) | SPLIT Offset *(Signed kHz, +-9999)* |
| `0017` | 1 | `0` (BCD1) | `0xC2C4` | 0..1 | 0 | `setting_apply_none` (`0xFFF3CA6A`) | SPLIT LOCK |
| `0018` | 2 | `4` (OFFSET) | - | - | - | `apply_dup_offset` (`0xFFF3CABA`) | DUP Offset *(Per-band duplex offset)* |
| `0019` | 1 | `0` (BCD1) | `0xC2C5` | 0..1 | 0 | `setting_apply_none` (`0xFFF3CA6A`) | One Touch Repeater |
| `0020` | 1 | `10` (REMAP) | `0xC2C6` | 0..2 | 1 | `setting_apply_none` (`0xFFF3CA6A`) | Auto Repeater |
| `0021` | 1 | `0` (BCD1) | `0xC2C7` | 0..1 | 0 | `setting_apply_none` (`0xFFF3CA6A`) | Tuner (Auto Start) |
| `0022` | 1 | `0` (BCD1) | `0xC2C8` | 0..1 | 0 | `setting_apply_none` (`0xFFF3CA6A`) | Tuner (PTT Start) |
| `0023` | 1 | `0` (BCD1) | `0xC2CA` | 0..1 | 1 | `apply_tuner_switch` (`0xFFF3CB15`) | [TUNER] Switch |
| `0024` | 1 | `0` (BCD1) | `0xC2CB` | 0..1 | 0 | `setting_apply_none` (`0xFFF3CA6A`) | [SPEECH/LOCK] Switch |
| `0025` | 1 | `0` (BCD1) | `0xC2CC` | 0..1 | 0 | `apply_lock_function` (`0xFFF3CB19`) | Lock Function |
| `0026` | 1 | `0` (BCD1) | `0xC2CD` | 0..1 | 0 | `apply_memopad_count` (`0xFFF3CB41`) | Memopad Numbers |
| `0027` | 1 | `0` (BCD1) | `0xC2CE` | 0..2 | 2 | `setting_apply_none` (`0xFFF3CA6A`) | MAIN DIAL Auto TS |
| `0028` | 1 | `0` (BCD1) | `0xC2CF` | 0..1 | 1 | `setting_apply_none` (`0xFFF3CA6A`) | MIC Up/Down Speed |
| `0029` | 1 | `0` (BCD1) | `0xC2D0` | 0..2 | 2 | `setting_apply_none` (`0xFFF3CA6A`) | [NOTCH] Switch (SSB) |
| `0030` | 1 | `0` (BCD1) | `0xC2D1` | 0..2 | 2 | `setting_apply_none` (`0xFFF3CA6A`) | [NOTCH] Switch (AM) |
| `0031` | 1 | `0` (BCD1) | `0xC2D2` | 0..1 | 0 | `setting_apply_none` (`0xFFF3CA6A`) | SSB/CW Sync Tuning |
| `0032` | 1 | `0` (BCD1) | `0xC2D3` | 0..1 | 0 | `apply_cw_normal_side` (`0xFFF3CB45`) | CW Normal Side |
| `0033` | 1 | `0` (BCD1) | `0xC2D4` | 0..1 | 1 | `setting_apply_none` (`0xFFF3CA6A`) | VOICE 1st Menu |
| `0034` | 1 | `0` (BCD1) | `0xC2D5` | 0..1 | 1 | `setting_apply_none` (`0xFFF3CA6A`) | KEYER 1st Menu |
| `0035` | 1 | `0` (BCD1) | `0xC2D6` | 0..1 | 1 | `apply_speaker_out` (`0xFFF3CB7E`) | Speaker Out |
| `0036` | 1 | `0` (BCD1) | `0xC2D7` | 0..1 | 0 | `apply_mic_af_out` (`0xFFF3CB87`) | MIC AF Out |
| `0037` | 1 | `0` (BCD1) | `0xC2D8` | 0..22 | 12 | `setting_apply_none` (`0xFFF3CA6A`) | RC MIC [F-1] |
| `0038` | 1 | `0` (BCD1) | `0xC2D9` | 0..22 | 13 | `setting_apply_none` (`0xFFF3CA6A`) | RC MIC [F-2] |
| `0039` | 1 | `0` (BCD1) | `0xC2DA` | 0..1 | 1 | `setting_apply_none` (`0xFFF3CA6A`) | Mode Select (1/7) |
| `0040` | 1 | `0` (BCD1) | `0xC2DB` | 0..1 | 1 | `setting_apply_none` (`0xFFF3CA6A`) | Mode Select (2/7) |
| `0041` | 1 | `0` (BCD1) | `0xC2DC` | 0..1 | 1 | `setting_apply_none` (`0xFFF3CA6A`) | Mode Select (3/7) |
| `0042` | 1 | `0` (BCD1) | `0xC2DD` | 0..1 | 1 | `setting_apply_none` (`0xFFF3CA6A`) | Mode Select (4/7) |
| `0043` | 1 | `0` (BCD1) | `0xC2DE` | 0..1 | 1 | `setting_apply_none` (`0xFFF3CA6A`) | Mode Select (5/7) |
| `0044` | 1 | `0` (BCD1) | `0xC2DF` | 0..1 | 1 | `setting_apply_none` (`0xFFF3CA6A`) | Mode Select (6/7) |
| `0045` | 1 | `0` (BCD1) | `0xC2E0` | 0..1 | 1 | `setting_apply_none` (`0xFFF3CA6A`) | Mode Select (7/7) |
| `0046` | 1 | `0` (BCD1) | `0xC431` | 0..1 | 1 | `setting_apply_none` (`0xFFF3CA6A`) | P-OFF (With No Controller) |
| `0047` | 1 | `1` (LEVEL) | `0xC2E6` | 0..255 | 128 | `apply_ref_adjust` (`0xFFF3CA85`) | REF Adjust |
| `0048` | 1 | `0` (BCD1) | `0xC3E5` | 0..2 | 1 | `setting_apply_none` (`0xFFF3CA6A`) | RX Call Sign SPEECH |
| `0049` | 1 | `0` (BCD1) | `0xC3E6` | 0..1 | 1 | `setting_apply_none` (`0xFFF3CA6A`) | RX>CS SPEECH |
| `0050` | 1 | `0` (BCD1) | `0xC3E7` | 0..1 | 1 | `setting_apply_none` (`0xFFF3CA6A`) | S-Level SPEECH |
| `0051` | 1 | `0` (BCD1) | `0xC3E8` | 0..1 | 0 | `setting_apply_none` (`0xFFF3CA6A`) | MODE SPEECH |
| `0052` | 1 | `0` (BCD1) | `0xC3E9` | 0..1 | 0 | `apply_dsp_update` (`0xFFF3CB75`) | SPEECH Language |
| `0053` | 1 | `0` (BCD1) | `0xC3EA` | 0..1 | 0 | `setting_apply_none` (`0xFFF3CA6A`) | Alphabet |
| `0054` | 1 | `0` (BCD1) | `0xC3EB` | 0..1 | 1 | `apply_dsp_update` (`0xFFF3CB75`) | SPEECH Speed |
| `0055` | 1 | `1` (LEVEL) | `0xC3EC` | 0..255 | 128 | `apply_dsp_update` (`0xFFF3CB75`) | SPEECH Level |
| `0056` | 1 | `8` (HPF/LPF) | `0xC2E7` | 0..20 | 0 | `apply_ssb_rx_hpf_lpf` (`0xFFF3CC6D`) | SSB RX HPF/LPF |
| `0057` | 1 | `0` (BCD1) | `0xC2F5` | 0..10 | 5 | `apply_ssb_rx_tone` (`0xFFF3CC12`) | SSB RX Bass |
| `0058` | 1 | `0` (BCD1) | `0xC2FA` | 0..10 | 5 | `apply_ssb_rx_tone` (`0xFFF3CC12`) | SSB RX Treble |
| `0059` | 1 | `8` (HPF/LPF) | `0xC2E8` | 0..20 | 0 | `apply_am_rx_hpf_lpf` (`0xFFF3CC71`) | AM RX HPF/LPF |
| `0060` | 1 | `0` (BCD1) | `0xC2F6` | 0..10 | 5 | `apply_am_rx_tone` (`0xFFF3CC16`) | AM RX Bass |
| `0061` | 1 | `0` (BCD1) | `0xC2FB` | 0..10 | 5 | `apply_am_rx_tone` (`0xFFF3CC16`) | AM RX Treble |
| `0062` | 1 | `8` (HPF/LPF) | `0xC2E9` | 0..20 | 0 | `apply_fm_rx_hpf_lpf` (`0xFFF3CC75`) | FM RX HPF/LPF |
| `0063` | 1 | `0` (BCD1) | `0xC2F7` | 0..10 | 5 | `apply_fm_rx_tone` (`0xFFF3CC1A`) | FM RX Bass |
| `0064` | 1 | `0` (BCD1) | `0xC2FC` | 0..10 | 5 | `apply_fm_rx_tone` (`0xFFF3CC1A`) | FM RX Treble |
| `0065` | 1 | `8` (HPF/LPF) | `0xC2EB` | 0..20 | 0 | `apply_dv_rx_hpf_lpf` (`0xFFF3CC79`) | DV RX HPF/LPF |
| `0066` | 1 | `0` (BCD1) | `0xC2F9` | 0..10 | 5 | `apply_dv_rx_tone` (`0xFFF3CC1E`) | DV RX Bass |
| `0067` | 1 | `0` (BCD1) | `0xC2FE` | 0..10 | 5 | `apply_dv_rx_tone` (`0xFFF3CC1E`) | DV RX Treble |
| `0068` | 1 | `0` (BCD1) | `0xC2F8` | 0..10 | 5 | `apply_wfm_rx_tone` (`0xFFF3CC22`) | WFM RX Bass |
| `0069` | 1 | `0` (BCD1) | `0xC2FD` | 0..10 | 5 | `apply_wfm_rx_tone` (`0xFFF3CC22`) | WFM RX Treble |
| `0070` | 1 | `8` (HPF/LPF) | `0xC2EC` | 0..20 | 0 | `apply_cw_rx_hpf_lpf` (`0xFFF3CC7D`) | CW RX HPF/LPF |
| `0071` | 1 | `8` (HPF/LPF) | `0xC2ED` | 0..20 | 0 | `apply_rtty_rx_hpf_lpf` (`0xFFF3CC81`) | RTTY RX HPF/LPF |
| `0072` | 1 | `0` (BCD1) | `0xC2FF` | 0..10 | 5 | `apply_dsp_update` (`0xFFF3CB75`) | SSB TX Bass |
| `0073` | 1 | `0` (BCD1) | `0xC304` | 0..10 | 5 | `apply_dsp_update` (`0xFFF3CB75`) | SSB TX Treble |
| `0074` | 1 | `6` (BW) | `0xC309` | 0..3 | 0 | `apply_dsp_update` (`0xFFF3CB75`) | SSB TBW (WIDE) |
| `0075` | 1 | `6` (BW) | `0xC30B` | 0..3 | 2 | `apply_dsp_update` (`0xFFF3CB75`) | SSB TBW (MID) |
| `0076` | 1 | `6` (BW) | `0xC30D` | 0..3 | 3 | `apply_dsp_update` (`0xFFF3CB75`) | SSB TBW (NAR) |
| `0077` | 1 | `0` (BCD1) | `0xC300` | 0..10 | 5 | `apply_dsp_update` (`0xFFF3CB75`) | AM TX Bass |
| `0078` | 1 | `0` (BCD1) | `0xC305` | 0..10 | 5 | `apply_dsp_update` (`0xFFF3CB75`) | AM TX Treble |
| `0079` | 1 | `0` (BCD1) | `0xC301` | 0..10 | 5 | `apply_dsp_update` (`0xFFF3CB75`) | FM TX Bass |
| `0080` | 1 | `0` (BCD1) | `0xC306` | 0..10 | 5 | `apply_dsp_update` (`0xFFF3CB75`) | FM TX Treble |
| `0081` | 1 | `0` (BCD1) | `0xC303` | 0..10 | 5 | `apply_dsp_update` (`0xFFF3CB75`) | DV TX Bass |
| `0082` | 1 | `0` (BCD1) | `0xC308` | 0..10 | 5 | `apply_dsp_update` (`0xFFF3CB75`) | DV TX Treble |
| `0083` | 1 | `0` (BCD1) | `0xC313` | 0..1 | 0 | `setting_apply_none` (`0xFFF3CA6A`) | USB Audio SQL |
| `0084` | 1 | `0` (BCD1) | `0xC314` | 0..1 | 0 | `apply_dsp_update` (`0xFFF3CB75`) | ACC/USB Output Select |
| `0085` | 1 | `1` (LEVEL) | `0xC315` | 0..255 | 128 | `apply_dsp_update` (`0xFFF3CB75`) | ACC/USB AF Level |
| `0086` | 1 | `1` (LEVEL) | `0xC316` | 0..255 | 128 | `apply_dsp_update` (`0xFFF3CB75`) | ACC/USB IF Level |
| `0087` | 1 | `1` (LEVEL) | `0xC317` | 0..255 | 128 | `apply_connector_setting` (`0xFFF3CA8E`) | ACC MOD Level |
| `0088` | 1 | `1` (LEVEL) | `0xC318` | 0..255 | 128 | `apply_connector_setting` (`0xFFF3CA8E`) | DATA MOD Level |
| `0089` | 1 | `1` (LEVEL) | `0xC319` | 0..255 | 128 | `apply_connector_setting` (`0xFFF3CA8E`) | USB MOD Level |
| `0090` | 1 | `0` (BCD1) | `0xC31A` | 0..3 | 2 | `apply_connector_setting` (`0xFFF3CA8E`) | DATA OFF MOD |
| `0091` | 1 | `0` (BCD1) | `0xC31B` | 0..3 | 1 | `apply_connector_setting` (`0xFFF3CA8E`) | DATA MOD |
| `0092` | 1 | `0` (BCD1) | `0xC310` | 0..1 | 0 | `setting_apply_none` (`0xFFF3CA6A`) | External Keypad (VOICE) |
| `0093` | 1 | `0` (BCD1) | `0xC311` | 0..1 | 0 | `setting_apply_none` (`0xFFF3CA6A`) | External Keypad (KEYER) |
| `0094` | 1 | `0` (BCD1) | `0xC312` | 0..1 | 0 | `setting_apply_none` (`0xFFF3CA6A`) | External Keypad (RTTY) |
| `0095` | 1 | `0` (BCD1) | `0xC31E` | 0..1 | 1 | `setting_apply_none` (`0xFFF3CA6A`) | CI-V Transceive |
| `0096` | 1 | `0` (BCD1) | `0xC320` | 0..2 | 0 | `apply_usb2_function` (`0xFFF3CB61`) | USB2 Function |
| `0097` | 1 | `0` (BCD1) | `0xC321` | 0..3 | 3 | `apply_data1_function` (`0xFFF3CB67`) | DATA1 Function |
| `0098` | 1 | `0` (BCD1) | `0xC322` | 0..1 | 0 | `apply_gps_out` (`0xFFF3CB6D`) | GPS Out |
| `0099` | 1 | `0` (BCD1) | `0xC323` | 0..1 | 0 | `apply_dv_data_baud` (`0xFFF3CB71`) | DV Data/GPS Out Baud |
| `0100` | 1 | `0` (BCD1) | `0xC324` | 0..4 | 3 | `setting_apply_none` (`0xFFF3CA6A`) | RTTY Decode Baud |
| `0101` | 1 | `0` (BCD1) | `0xC30F` | 0..2 | 2 | `apply_connector_setting` (`0xFFF3CA8E`) | VSEND Select |
| `0102` | 1 | `0` (BCD1) | `0xC325` | 0..1 | 0 | `apply_9600_mode` (`0xFFF3CB0A`) | 9600bps Mode |
| `0103` | 1 | `1` (LEVEL) | `0xC326` | 0..255 | 128 | `apply_lcd_brightness` (`0xFFF3CA6B`) | LCD Contrast |
| `0104` | 1 | `1` (LEVEL) | `0xC327` | 0..255 | 128 | `apply_lcd_brightness` (`0xFFF3CA6B`) | LCD Backlight |
| `0105` | 1 | `1` (LEVEL) | `0xC328` | 0..255 | 128 | `apply_lcd_brightness` (`0xFFF3CA6B`) | Key Backlight |
| `0106` | 1 | `0` (BCD1) | `0xC329` | 0..1 | 1 | `setting_apply_none` (`0xFFF3CA6A`) | Meter Peak Hold |
| `0107` | 1 | `0` (BCD1) | `0xC32A` | 0..1 | 1 | `setting_apply_none` (`0xFFF3CA6A`) | BW Popup (PBT) |
| `0108` | 1 | `0` (BCD1) | `0xC32B` | 0..1 | 1 | `setting_apply_none` (`0xFFF3CA6A`) | BW Popup (FIL) |
| `0109` | 1 | `0` (BCD1) | `0xC32C` | 0..2 | 1 | `setting_apply_none` (`0xFFF3CA6A`) | RX Call Sign Display |
| `0110` | 1 | `0` (BCD1) | `0xC32D` | 0..1 | 1 | `setting_apply_none` (`0xFFF3CA6A`) | RX Message Display |
| `0111` | 1 | `0` (BCD1) | `0xC32E` | 0..1 | 1 | `setting_apply_none` (`0xFFF3CA6A`) | Reply Position Display |
| `0112` | 1 | `0` (BCD1) | `0xC32F` | 0..2 | 1 | `setting_apply_none` (`0xFFF3CA6A`) | TX Call Sign Display |
| `0113` | 1 | `0` (BCD1) | `0xC330` | 0..1 | 1 | `setting_apply_none` (`0xFFF3CA6A`) | Scroll Speed |
| `0114` | 1 | `0` (BCD1) | `0xC331` | 0..1 | 1 | `setting_apply_none` (`0xFFF3CA6A`) | VOICE TX Name Display |
| `0115` | 1 | `0` (BCD1) | `0xC332` | 0..1 | 1 | `apply_keyer_memory_display` (`0xFFF3CC96`) | KEYER Memory Display |
| `0116` | 1 | `0` (BCD1) | `0xC333` | 0..1 | 1 | `setting_apply_none` (`0xFFF3CA6A`) | Opening Message |
| `0117` | 1 | `0` (BCD1) | `0xC334` | 0..1 | 1 | `setting_apply_none` (`0xFFF3CA6A`) | Power ON Check |
| `0118` | 1 | `0` (BCD1) | `0xC335` | 0..1 | 0 | `setting_apply_none` (`0xFFF3CA6A`) | Display Language |
| `0119` | 1 | `0` (BCD1) | `0xC336` | 0..1 | 0 | `setting_apply_none` (`0xFFF3CA6A`) | System Language |
| `0120` | 1 | `11` (DATE) | - | - | - | `setting_apply_none` (`0xFFF3CA6A`) | DATE |
| `0121` | 1 | `12` (TIME) | - | - | - | `setting_apply_none` (`0xFFF3CA6A`) | TIME |
| `0122` | 1 | `0` (BCD1) | `0xC337` | 0..1 | 1 | `setting_apply_none` (`0xFFF3CA6A`) | GPS Time Correct |
| `0123` | 1 | `3` (UTC) | `0xC338` | -168..168 | 0 | `setting_apply_none` (`0xFFF3CA6A`) | UTC Offset |
| `0124` | 1 | `0` (BCD1) | `0xC33A` | 0..1 | 0 | `setting_apply_none` (`0xFFF3CA6A`) | Clock Display |
| `0125` | 1 | `0` (BCD1) | `0xC33B` | 0..4 | 0 | `apply_auto_power_off` (`0xFFF3CD0D`) | Auto Power OFF |
| `0126` | 0 | `0` (BCD1) | `0xC413` | 0..10 | 5 | `apply_dsp_update` (`0xFFF3CB75`) | COMP Level |
| `0127` | 1 | `0` (BCD1) | `0xC3F6` | 0..14 | 4 | `setting_apply_none` (`0xFFF3CA6A`) | Repeat Time |
| `0128` | 1 | `0` (BCD1) | `0xC3F7` | 0..1 | 1 | `setting_apply_none` (`0xFFF3CA6A`) | Auto Monitor |
| `0129` | 1 | `0` (BCD1) | `0xC3F8` | 0..4 | 0 | `setting_apply_none` (`0xFFF3CA6A`) | Number Style |
| `0130` | 1 | `0` (BCD1) | `0xC3F9` | 1..4 | 2 | `setting_apply_none` (`0xFFF3CA6A`) | Count Up Trigger |
| `0131` | 1 | `2` (NUM4) | `0xC3FA` | 1..9999 | 1 | `apply_contest_number` (`0xFFF3CC85`) | Present Number |
| `0132` | 1 | `1` (LEVEL) | `0xC3FC` | 0..255 | 128 | `apply_side_tone_level` (`0xFFF3CC89`) | Side Tone Level |
| `0133` | 1 | `0` (BCD1) | `0xC3FD` | 0..1 | 1 | `apply_side_tone_level` (`0xFFF3CC89`) | Side Tone Level Limit |
| `0134` | 1 | `0` (BCD1) | `0xC3FE` | 1..60 | 2 | `setting_apply_none` (`0xFFF3CA6A`) | Keyer Repeat Time |
| `0135` | 1 | `0` (BCD1) | `0xC3FF` | 28..45 | 30 | `apply_dot_dash_ratio` (`0xFFF3CC9F`) | Dot/Dash Ratio |
| `0136` | 1 | `0` (BCD1) | `0xC400` | 0..3 | 1 | `apply_dsp_update` (`0xFFF3CB75`) | Rise Time |
| `0137` | 1 | `0` (BCD1) | `0xC401` | 0..1 | 0 | `setting_apply_none` (`0xFFF3CA6A`) | Paddle Polarity |
| `0138` | 1 | `0` (BCD1) | `0xC402` | 0..2 | 2 | `setting_apply_none` (`0xFFF3CA6A`) | Keyer Type |
| `0139` | 1 | `0` (BCD1) | `0xC403` | 0..1 | 0 | `setting_apply_none` (`0xFFF3CA6A`) | MIC Up/Down Keyer |
| `0140` | 1 | `0` (BCD1) | `0xC40B` | 0..1 | 0 | `apply_twin_peak_filter` (`0xFFF3CCA3`) | Twin Peak Filter |
| `0141` | 1 | `0` (BCD1) | `0xC40C` | 0..2 | 2 | `apply_rtty_mark_shift` (`0xFFF3CCBF`) | RTTY Mark Frequency |
| `0142` | 1 | `0` (BCD1) | `0xC40D` | 0..2 | 0 | `apply_rtty_mark_shift` (`0xFFF3CCBF`) | RTTY Shift Width |
| `0143` | 1 | `0` (BCD1) | `0xC40E` | 0..1 | 0 | `setting_apply_none` (`0xFFF3CA6A`) | RTTY Keying Polarity |
| `0144` | 1 | `0` (BCD1) | `0xC404` | 0..1 | 1 | `setting_apply_none` (`0xFFF3CA6A`) | RTTY Decode USOS |
| `0145` | 1 | `0` (BCD1) | `0xC405` | 0..1 | 0 | `setting_apply_none` (`0xFFF3CA6A`) | RTTY Decode New Line |
| `0146` | 1 | `0` (BCD1) | `0xC406` | 0..1 | 1 | `setting_apply_none` (`0xFFF3CA6A`) | RTTY TX USOS |
| `0147` | 1 | `0` (BCD1) | `0xC430` | 0..1 | 0 | `setting_apply_none` (`0xFFF3CA6A`) | Decode Log |
| `0148` | 1 | `0` (BCD1) | `0xC40A` | 0..1 | 0 | `setting_apply_none` (`0xFFF3CA6A`) | File Type |
| `0149` | 1 | `0` (BCD1) | `0xC407` | 0..1 | 1 | `setting_apply_none` (`0xFFF3CA6A`) | Time Stamp |
| `0150` | 1 | `0` (BCD1) | `0xC408` | 0..1 | 0 | `setting_apply_none` (`0xFFF3CA6A`) | Time Stamp (Time) |
| `0151` | 1 | `0` (BCD1) | `0xC409` | 0..1 | 1 | `setting_apply_none` (`0xFFF3CA6A`) | Time Stamp (Frequency) |
| `0152` | 1 | `0` (BCD1) | `0xC40F` | 0..3 | 0 | `setting_apply_none` (`0xFFF3CA6A`) | DTMF Speed |
| `0153` | 1 | `0` (BCD1) | `0xC3F2` | 0..1 | 1 | `setting_apply_none` (`0xFFF3CA6A`) | SCAN Speed |
| `0154` | 1 | `0` (BCD1) | `0xC3F3` | 0..1 | 1 | `setting_apply_none` (`0xFFF3CA6A`) | SCAN Resume |
| `0155` | 1 | `0` (BCD1) | `0xC3F4` | 0..10 | 4 | `setting_apply_none` (`0xFFF3CA6A`) | Pause Timer |
| `0156` | 1 | `0` (BCD1) | `0xC3F5` | 0..6 | 2 | `setting_apply_none` (`0xFFF3CA6A`) | Resume Timer |
| `0157` | 1 | `0` (BCD1) | `0xC3F1` | 0..1 | 1 | `setting_apply_none` (`0xFFF3CA6A`) | MAIN DIAL (SCAN) |
| `0158` | 0 | `1` (LEVEL) | `0xC414` | 0..255 | 128 | `apply_dsp_update` (`0xFFF3CB75`) | 1: NB Level |
| `0159` | 0 | `0` (BCD1) | `0xC415` | 0..9 | 7 | `apply_dsp_update` (`0xFFF3CB75`) | 2: NB Depth |
| `0160` | 0 | `1` (LEVEL) | `0xC416` | 0..255 | 128 | `apply_dsp_update` (`0xFFF3CB75`) | 3: NB Width |
| `0161` | 0 | `0` (BCD1) | `0xC417` | 0..15 | 4 | `apply_dsp_update` (`0xFFF3CB75`) | NR Level (SSB/CW/RTTY/AM) |
| `0162` | 0 | `0` (BCD1) | `0xC418` | 0..15 | 4 | `apply_dsp_update` (`0xFFF3CB75`) | NR Level (FM/WFM) |
| `0163` | 0 | `1` (LEVEL) | `0xC419` | 0..255 | 128 | `apply_vox_levels` (`0xFFF3CCE6`) | 1: VOX Gain |
| `0164` | 0 | `1` (LEVEL) | `0xC41A` | 0..255 | 128 | `apply_vox_levels` (`0xFFF3CCE6`) | 2: Anti-VOX |
| `0165` | 0 | `0` (BCD1) | `0xC41B` | 0..20 | 2 | `setting_apply_none` (`0xFFF3CA6A`) | 3: VOX Delay |
| `0166` | 0 | `1` (LEVEL) | `0xC41C` | 20..130 | 75 | `apply_bkin_delay` (`0xFFF3CCEA`) | Break-IN Delay |
| `0167` | 1 | `0` (BCD1) | `0xC3DF` | 0..1 | 0 | `setting_apply_none` (`0xFFF3CA6A`) | REC Mode |
| `0168` | 1 | `0` (BCD1) | `0xC3E0` | 0..1 | 1 | `setting_apply_none` (`0xFFF3CA6A`) | RX REC Condition |
| `0169` | 1 | `0` (BCD1) | `0xC3E1` | 0..1 | 1 | `setting_apply_none` (`0xFFF3CA6A`) | File Split |
| `0170` | 1 | `0` (BCD1) | `0xC3E2` | 0..1 | 0 | `setting_apply_none` (`0xFFF3CA6A`) | PTT Auto REC |
| `0171` | 1 | `0` (BCD1) | `0xC3E4` | 0..3 | 2 | `setting_apply_none` (`0xFFF3CA6A`) | Skip Time |
| `0172` | 1 | `0` (BCD1) | `0xC347` | 0..2 | 1 | `setting_apply_none` (`0xFFF3CA6A`) | Standby Beep |
| `0173` | 1 | `0` (BCD1) | `0xC33C` | 0..2 | 0 | `apply_auto_reply` (`0xFFF3CD11`) | Auto Reply |
| `0174` | 1 | `0` (BCD1) | `0xC33D` | 0..1 | 1 | `setting_apply_none` (`0xFFF3CA6A`) | DV Data TX |
| `0175` | 1 | `0` (BCD1) | `0xC33E` | 0..2 | 0 | `setting_apply_none` (`0xFFF3CA6A`) | Digital Monitor |
| `0176` | 1 | `0` (BCD1) | `0xC33F` | 0..1 | 1 | `setting_apply_none` (`0xFFF3CA6A`) | Digital Repeater Set |
| `0177` | 1 | `0` (BCD1) | `0xC340` | 0..1 | 0 | `setting_apply_none` (`0xFFF3CA6A`) | RX Call Sign Write |
| `0178` | 1 | `0` (BCD1) | `0xC341` | 0..1 | 0 | `setting_apply_none` (`0xFFF3CA6A`) | RX Repeater Write |
| `0179` | 1 | `0` (BCD1) | `0xC342` | 0..1 | 0 | `setting_apply_none` (`0xFFF3CA6A`) | DV Auto Detect |
| `0180` | 1 | `0` (BCD1) | `0xC343` | 0..1 | 0 | `apply_rx_record_rpt` (`0xFFF3CD15`) | RX Record (RPT) |
| `0181` | 1 | `0` (BCD1) | `0xC344` | 0..1 | 0 | `setting_apply_none` (`0xFFF3CA6A`) | BK |
| `0182` | 1 | `0` (BCD1) | `0xC345` | 0..1 | 0 | `setting_apply_none` (`0xFFF3CA6A`) | EMR |
| `0183` | 1 | `1` (LEVEL) | `0xC346` | 0..255 | 128 | `setting_apply_none` (`0xFFF3CA6A`) | EMR AF Level |
| `0184` | 1 | `0` (BCD1) | `0xC34A` | 0..2 | 1 | `apply_gps_select` (`0xFFF3CD48`) | GPS Select |
| `0185` | 1 | `0` (BCD1) | `0xC34B` | 0..1 | 0 | `setting_apply_none` (`0xFFF3CA6A`) | GPS Receiver Baud Rate |
| `0186` | 2 | `13` (POS) | `0xAF7C` | - | - | - | Manual Position (Lat/Lon/Alt) *(Own GPS position (15 bytes))* |
| `0187` | 1 | `0` (BCD1) | `0xC34C` | 0..1 | 1 | `setting_apply_none` (`0xFFF3CA6A`) | GPS Indicator |
| `0188` | 1 | `0` (BCD1) | `0xC34D` | 0..1 | 0 | `setting_apply_none` (`0xFFF3CA6A`) | Position Format |
| `0189` | 1 | `0` (BCD1) | `0xC34E` | 0..1 | 0 | `setting_apply_none` (`0xFFF3CA6A`) | Altitude/Distance Units |
| `0190` | 1 | `0` (BCD1) | `0xC34F` | 0..2 | 0 | `setting_apply_none` (`0xFFF3CA6A`) | Speed Units |
| `0191` | 1 | `9` (AREA) | `0xC350` | 80..59990 | 250 | `apply_gps_alarm_group_area` (`0xFFF3CD22`) | Alarm Area (Group) |
| `0192` | 1 | `0` (BCD1) | `0xC352` | 0..2 | 2 | `apply_gps_alarm_rx_area` (`0xFFF3CD32`) | Alarm Area (RX/Memory) |
| `0193` | 1 | `0` (BCD1) | `0xC348` | 0..2 | 0 | `apply_gps_tx_mode` (`0xFFF3CD3A`) | GPS TX Mode |
| `0194` | 1 | `0` (BCD1) | `0xC355` | 0..1 | 0 | `apply_gps_sentences` (`0xFFF3CD4C`) | GPS Sentence (1/6) |
| `0195` | 1 | `0` (BCD1) | `0xC356` | 0..1 | 1 | `apply_gps_sentences` (`0xFFF3CD4C`) | GPS Sentence (2/6) |
| `0196` | 1 | `0` (BCD1) | `0xC357` | 0..1 | 0 | `apply_gps_sentences` (`0xFFF3CD4C`) | GPS Sentence (3/6) |
| `0197` | 1 | `0` (BCD1) | `0xC358` | 0..1 | 0 | `apply_gps_sentences` (`0xFFF3CD4C`) | GPS Sentence (4/6) |
| `0198` | 1 | `0` (BCD1) | `0xC359` | 0..1 | 0 | `apply_gps_sentences` (`0xFFF3CD4C`) | GPS Sentence (5/6) |
| `0199` | 1 | `0` (BCD1) | `0xC35A` | 0..1 | 0 | `apply_gps_sentences` (`0xFFF3CD4C`) | GPS Sentence (6/6) |
| `0200` | 2 | `7` (TEXT) | `0xC35B` | - | - | `apply_gps_message` (`0xFFF3CD5A`) | GPS Message *(20 characters)* |
| `0201` | 2 | `7` (TEXT) | `0xC36F` | - | - | `apply_gps_a_setting` (`0xFFF3CD5E`) | GPS-A Unproto Address *(56 characters, default API710,DSTAR*)* |
| `0202` | 1 | `0` (BCD1) | `0xC3A7` | 0..1 | 0 | `apply_gps_a_setting` (`0xFFF3CD5E`) | Data Extension |
| `0203` | 1 | `0` (BCD1) | `0xC3A8` | 0..2 | 0 | `apply_gps_a_setting` (`0xFFF3CD5E`) | Time Stamp |
| `0204` | 1 | `0` (BCD1) | `0xC3A9` | 0..1 | 0 | `apply_gps_a_setting` (`0xFFF3CD5E`) | Altitude |
| `0205` | 1 | `0` (BCD1) | `0xC3AA` | 0..3 | 0 | `apply_gps_a_setting` (`0xFFF3CD5E`) | GPS-A Symbol |
| `0206` | 1 | `14` (SYM) | - | - | - | `apply_gps_a_setting` (`0xFFF3CD5E`) | GPS-A Symbol No.1 |
| `0207` | 1 | `14` (SYM) | - | - | - | `apply_gps_a_setting` (`0xFFF3CD5E`) | GPS-A Symbol No.2 |
| `0208` | 1 | `14` (SYM) | - | - | - | `apply_gps_a_setting` (`0xFFF3CD5E`) | GPS-A Symbol No.3 |
| `0209` | 1 | `14` (SYM) | - | - | - | `apply_gps_a_setting` (`0xFFF3CD5E`) | GPS-A Symbol No.4 |
| `0210` | 1 | `0` (BCD1) | `0xC3B3` | 0..42 | 0 | `apply_gps_a_setting` (`0xFFF3CD5E`) | SSID |
| `0211` | 2 | `7` (TEXT) | `0xC3B4` | - | - | `apply_gps_a_setting` (`0xFFF3CD5E`) | GPS-A Comment *(43 characters)* |
| `0212` | 1 | `0` (BCD1) | `0xC349` | 0..8 | 0 | `apply_gps_auto_tx` (`0xFFF3CD36`) | GPS Auto TX |
| `0213` | 1 | `0` (BCD1) | `0xC3ED` | 0..1 | 0 | `setting_apply_none` (`0xFFF3CA6A`) | QSO Log |
| `0214` | 1 | `0` (BCD1) | `0xC3EE` | 0..1 | 0 | `setting_apply_none` (`0xFFF3CA6A`) | RX History Log |
| `0215` | 1 | `0` (BCD1) | `0xC3EF` | 0..2 | 0 | `setting_apply_none` (`0xFFF3CA6A`) | Separator/Decimal |
| `0216` | 1 | `0` (BCD1) | `0xC3F0` | 0..2 | 0 | `setting_apply_none` (`0xFFF3CA6A`) | Date |
| `0217` | 1 | `0` (BCD1) | `0xBF36` | 0..1 | 0 | `weather_alert_setting_apply` (`0xFFF437C5`) | Weather Alert *(Quick menu option list 13 (no set-menu caption))* |
| `0218` | 1 | `0` (BCD1) | `0xC410` | 0..2 | 1 | `setting_apply_none` (`0xFFF3CA6A`) | Memory Name Display *(0=Off, 1/2=Display modes (no set-menu caption))* |
| `0219` | 1 | `0` (BCD1) | `0xC411` | 0..1 | 0 | `apply_display_type` (`0xFFF3CD9E`) | Display Type *(Quick menu option list 18 (no set-menu caption))* |
| `0220` | 1 | `0` (BCD1) | `0xC412` | 0..2 | 1 | `setting_apply_none` (`0xFFF3CA6A`) | Compass Direction *(0=Heading Up, 1=North Up, 2=South Up (no set-menu caption))* |
| `0221` | 1 | `0` (BCD1) | `0xC432` | 0..1 | 0 | `setting_apply_none` (`0xFFF3CA6A`) | CI-V Output (for ANT) |

## 4. Undocumented CI-V Commands, Cloning (`E0`–`E8`) & Update Service (`00`–`06`)

### 4.1 Undocumented & Factory Service CI-V Commands (`1A D0`–`D3`, `1A E0`–`E5`)

| Command | Flags | Payload | Handler | Behavior & Constraints |
|---|---|---|---|---|
| `1A D0` | `NC` | 0 bytes | `civ_1A_D0_request_mode3` (`0xFFF09BBD`) | Calls `request_restart(3)` (`0xFFF1CF2E`), triggering a full **All Reset** (`0xD5B8 = 3`). |
| `1A D1` | `NC` | 1 byte (`00`/`01`) | `civ_1A_D1_request_mode45` (`0xFFF09BC6`) | Gated on region bit `0xAF1C` b4: `00` requests restart mode `5` (Emergency OFF); `01` requests mode `4` (Emergency ON). |
| `1A D2` | `N` | 16 bytes ASCII | `civ_1A_D2_enter_dv_check` (`0xFFF09BED`) | Compares payload with `SX-3393 DV Check` (`0xFFF98169`); if DV unit present (`0xE9DF`), sets `0xAAF5 = 1` (DV Check mode). |
| `1A D3` | `N` | 0 bytes | `civ_1A_D3_tuner_cmd` (`0xFFF09C29`) | Always returns NG (`2`) in IC-7100 because `0x8912` b1 is cleared in `power_up_init` and never set; if set & `0x893A == 0`, queues 6-byte serial-tuner frame `C0 F2 F0 00 00 AB`. |
| `1A E0` | `NC` | 14 bytes ASCII | `civ_1A_E0_enter_adjust` (`0xFFF09C4D`) | Compares payload with `SX-3393 Adjust` (`0xFFF98179`); on match calls `request_restart(1)` to enter **Factory Adjustment mode** (`0xD5B7 = 1`). |
| `1A E1` | `AC` | 0 bytes | `civ_1A_E1_leave_adjust` (`0xFFF09C73`) | Adjust mode only. When no step is running (`0x2C16 == 0`), calls `request_restart(2)` to reload EEPROM and return to normal mode. |
| `1A E2` | `A` | 1–2 BCD bytes | `civ_1A_E2_select_adjust_item` (`0xFFF09C87`) | Adjust mode only. Selects adjustment item `0`–`108` via `0xFFF03751`. |
| `1A E3` | `A` | 0 bytes | `civ_1A_E3_adjust_execute` (`0xFFF09CB5`) | Adjust mode only. Starts the automatic alignment routine for the selected item via `0xFFF03794`. |
| `1A E4` | `A` | 0 bytes (read) | `civ_read_1A_E4_adjust_status` (`0xFFF0B653`) | Adjust mode only. Returns current adjustment status/result byte `0x2C1D`. |
| `1A E5` | `A` | 2–4 BCD bytes | `civ_1A_E5_write_adjust_value` (`0xFFF09CC7`) | Adjust mode only. 1B BCD index + 1–3B BCD value (`0`–`65535`) written via `0xFFF037BC(index, value)`. |

### 4.2 Serial Cloning Protocol (`E0`–`E8`) & `.icf` SD Files

- **Transport:** SCI2 at 9600 or 38400 bps (`E8 00 00 02 01` switches to 38400 bps). Frame format: `FE FE EE <from> <cmd> <data...> FD`.
- **Identification & Integrity:** Model bytes `33 93 00 01`, clone format signature `IcomCloneFormat3` (EEPROM `0x1E390`), firmware tag `4.12-E00` (`0xFFF9B480`), MD5 prefix `33 33 99 33 33 93` (`0xFFF9823C`), copyright marker `Icom Inc.` (`0xFFF98242`).
- **Core Engine:** Validator `clone_validate_command` (`0xFFF0C852`), executor `clone_execute_command` (`0xFFF0C816`), frame builder `clone_build_frame` (`0xFFF0CFC1`). Lengths at `0xFFF9824B`, condition bitmasks at `0xFFF9825D`.

| Cmd | Min Len | Max Len | Cond Mask | RX Handler | TX Builder | Function |
|---|---:|---:|---|---|---|---|
| `0xE0` | 9 | 9 | `0x50` | `clone_execute_command` (`0xFFF0C816`) | - | Model / ID query (schedules E1 reply) |
| `0xE1` | 0 | 0 | `0xC6` | - | `clone_put_E1_identity` (`0xFFF0D035`) | Model / ID reply (transceiver -> PC: model, comment, options, FW tag) |
| `0xE2` | 9 | 9 | `0x56` | `clone_begin_send` (`0xFFF0C2E8`) | - | Start clone-out (read transceiver NV -> PC) |
| `0xE3` | 9 | 10 | `0x5A` | `clone_begin_receive` (`0xFFF0C3B9`) | `clone_put_E3_header` (`0xFFF0D0C4`) | Start clone-in (write PC -> transceiver NV) |
| `0xE4` | 17 | 81 | `0xAE` | `clone_execute_command` (`0xFFF0C816`) | `clone_put_E4_record` (`0xFFF0D0C7`) | Data block (ASCII hex addr/len/data + two's-complement checksum) |
| `0xE5` | 16 | 16 | `0xAE` | `clone_finish_receive` (`0xFFF0C33E`) | `clone_put_E5_end` (`0xFFF0D2C4`) | End of data ('Icom Inc.' + record count low byte hex) |
| `0xE6` | 0 | 0 | `0xC6` | - | `clone_put_E6_result` (`0xFFF0D2E8`) | Clone result (00 OK / 01 error) |
| `0xE7` | 0 | 0 | `0xC6` | - | - | Clone acknowledge / reserved (no payload) |
| `0xE8` | 10 | 28 | `0x52` | `clone_execute_command` (`0xFFF0C816`) | `clone_put_E8_control` (`0xFFF0D2FD`) | Control: baud select (00 00 02 00=9600 / 01=38400) or stop (03) |

**Non-Volatile Address Ranges & SD `.icf` Load Filters:**

| Table | ROM Address | Included NV Ranges (inclusive) |
|---|---|---|
| Clone All (PC / normal) | `0xFFF7DD70` | `0x00000`–`0x1DF3F` |
| Clone Alt (radio-to-radio master, skips `0x1CD33`) | `0xFFF7DD80` | `0x00000`–`0x1CD32`, `0x1CD34`–`0x1DF3F` |
| SD Filter 0: All | `0xFFF7DD98` | `0x00000`–`0x1DF3F` |
| SD Filter 1: All except CI-V & local settings | `0xFFF7DDA8` | `0x00000`–`0x187C6`, `0x1880F`–`0x1B5B8`, `0x1B61D`–`0x1D23F`, `0x1D242`–`0x1DF3F` |
| SD Filter 2: Memories & repeater lists | `0xFFF7DDD0` | `0x0B6CB`–`0x187C6`, `0x1D242`–`0x1D9EC` |

- **`.icf` Header (`icf_build_header` `0xFFF0DA4A`):** `33930001`, `#Comment=<16 chars>`, `#MapRev=1|2` (`2 - C433`), `#EtcData=<8 hex>` (packs region/options `AF1A`–`AF1D` with popcount mod 8 check in bits 6, 3, 0 via `icf_etcdata_build` `0xFFF0D8E7`), followed by 32-byte-aligned ASCII-hex lines and trailing `#CD=<MD5>` digest.

### 4.3 Firmware Update Service (`00`–`06`)

- **Port & Dispatcher:** SCI2 (CI-V / USB1), 38400 baud 8N1; main loop `update_service_loop` (`0xFFF067C5`).
- **DSP Update Handshake (`update_match_dsp_id` (`0xFFF061EB`), `update_key_exchange` (`0xFFF06241`)):** Radio watches for 9-byte ASCII signature `ICOM3393D` (DV DSP) or `ICOM3393I` (IF DSP) and replies `0x55`. Then: Host sends 0x00, c0 -> radio replies ~c0; host sends c1 -> radio replies 0xAA; 8 bytes -> 0xAA; key = c0 ^ c1; counter starts at 0x5D. Encoded `FE..FD` packets are buffered at `0xD6C0`: packet `00` = page write, `01` = expected checksum, `0F` = finish & reset (`0F <nonzero>` on DV DSP clears `0x8C289` FWEPROR to 0 before watchdog reset so `cold_start` re-enters update/recovery mode `0xAAF7 = 1`; on IF DSP it pulses `P9.2` low 260 ms to restart only the IF DSP).
- **Controller Bridge Trigger:** `FE 00 00 01 FD (record byte 0 = 1 -> boot_update_session 0x0800151A)`.

| Cmd | Target | Handler | Description |
|---|---|---|---|
| `0x00` | Main CPU | `update_service_loop` (`0xFFF067C5`) | Main CPU firmware update (hands off to RAM loader) |
| `0x01` | Sub CPU | `update_bridge_sub_cpu` (`0xFFF05F65`) | Bridge SCI2 to Sub CPU link; watches for RESET/EXIT/ERROR (EXIT pulses PH7 210 ms) |
| `0x02` | Controller CPU | `update_bridge_controller` (`0xFFF06096`) | Send FE 00 00 01 FD to controller and bridge SCI2 to SCI1 until RESET/EXIT/ERROR |
| `0x03` | DV DSP | `update_dv_dsp` (`0xFFF063A0`) | Update DV DSP (signature ICOM3393D) over framed/encoded FE..FD link |
| `0x04` | IF DSP | `update_if_dsp` (`0xFFF06567`) | Update IF DSP (signature ICOM3393I) over framed/encoded FE..FD link |
| `0x05` | Version query | `update_send_versions` (`0xFFF0667A`) | Return Main, Sub, Controller, IF DSP, and DV DSP version strings |
| `0x06` | Reboot | `watchdog_reset` (`0xFFF06025`) | Wait 2 seconds and force watchdog reset (never returns) |

## 5. Main CPU Factory Adjustment & Calibration Reference

### 5.1 Entry, Remote Test-Rig Protocol & State Machine

- **Front-panel entry:** Hold **`SPEED/PITCH + MIC/RF PWR with service input PORT1.2 grounded`** on wake from standby (`combo_adjustment_mode` `0xFFF1C350`, sets `0xD5B7 = 1`).
- **CI-V test-rig entry:** Send `FE FE 88 E0 1A E0 <'SX-3393 Adjust' (14 ASCII bytes)> FD` -> radio restarts into adjustment mode (`0xD5B8 = 1`) and loads temporary operating defaults without touching user memories.
- **Remote workflow:** `1A E2 <item_bcd>` selects item `0`–`108` -> `1A E3` triggers the automatic routine (or `1A E5 <idx> <val>` writes a manual trim) -> poll `1A E4` for status byte `0x2C1D` (`1` = OK, saved to EEPROM `0x1FC00`, auto-advances with beep `0x11`; `2` = NG, reloads EEPROM, beep `0x10`) -> `1A E1` exits adjustment mode (`0xD5B8 = 2`).
- **State machine (`0x2C10` struct, `adj_run_step` `0xFFF04789`):** `Idle` -> `Settle` (1 ms TPU1 up-counter `0x36EE` waits for `0x2C1A` ms from table `0xFFF8824C`: `5 ms, 100 ms, 200 ms, 300 ms, 500 ms, 2000 ms, 2500 ms`) -> `Step` (calls `0xFFF7CFA8[routine_type - 1](step)`), which advances `setup_row + 1`, repeats the step, or finishes with `1` (OK) / `2` (NG).
- **Page bounds (`0xFFF88234`, 11 pages):** `15, 36, 9, 9, 1, 2, 5, 4, 9, 5, 2`.

### 5.2 Calibration Block Layout (RAM `0xD455`, EEPROM `0x1FC00`, 248 Bytes)

Defaults live in ROM at `0xFFF96FF6` (248 bytes); validity signature `SX3393 V0.70-000` is stored at EEPROM `0x1FFE0`.

| RAM Address | EEPROM Offset | Size | Calibration Parameter | Items |
|---|---|---:|---|---|
| `0xD455`–`0xD456` | `0x1FC00` | 2 | 13.8 V supply ADC reference reading | 1 |
| `0xD457`–`0xD458` | `0x1FC02` | 2 | Idle drain current baseline reading | 1 |
| `0xD459`–`0xD45B` | `0x1FC04` | 3 | Target drain currents: HF (`D459`), V/UHF (`D45A`), Driver (`D45B`) | 2–4 |
| `0xD45C`–`0xD45F` | `0x1FC07` | 4 | PA/Driver bias DACs: HFID1V (`D45C`), VUID1V (`D45D`), HFID2V (`D45E`), DIDV (`D45F`) | 6, 7, 9, 11 |
| `0xD461`–`0xD467` | `0x1FC0C` | 7 | TX Total Gain: HF1 (`D461`), HF2 (`D462`), HF3 (`D463`), 50M (`D464`), 70M (`D465`), VHF (`D466`), UHF (`D467`) | 18–22, 55, 65 |
| `0xD46B`–`0xD46F` | `0x1FC16` | 5 | TX Power Min drive: HF, 50M, 70M, VHF, UHF | 24, 32, 40, 57, 67 |
| `0xD470`–`0xD474` | `0x1FC1B` | 5 | TX Power 10% drive: HF, 50M, 70M, VHF, UHF | 25, 33, 41, 58, 68 |
| `0xD475`–`0xD479` | `0x1FC20` | 5 | TX Power 50% drive: HF, 50M, 70M, VHF, UHF | 27, 35, 43, 59, 69 |
| `0xD47A`–`0xD47E` | `0x1FC25` | 5 | TX Power 100% drive: HF, 50M, 70M, VHF, UHF | 28, 36, 44, 60, 70 |
| `0xD47F`–`0xD4A6` | `0x1FC2A` | 40 | 20 x `u16` forward-power meter references (Min/10%/50%/100% x 5 bands, table `0xFFF7D248`) | 24–28, 32–36, 40–44, 57–60, 67–70 |
| `0xD4A7`–`0xD4A9` | `0x1FC52` | 3 | TX Power Tuner drive: HF, 50M, 70M | 26, 34, 42 |
| `0xD4AA`–`0xD4AE` | `0x1FC55` | 5 | POWER Down % limits: HF, 50M, 70M, VHF, UHF | 80–84 |
| `0xD4AF`–`0xD4B1` | `0x1FC5A` | 3 | AM Carrier Ratio: HF, 50M, 70M | 30, 38, 46 |
| `0xD4B4`–`0xD4B7` | `0x1FC5F` | 4 | ID-APC current limit points: HF, 70M, VHF, UHF | 13–16 |
| `0xD4B9`–`0xD4D0` | `0x1FC64` | 24 | ALC meter points (`D4B9`..) and DRIVE ALC thresholds (`D4C9`..) per band group | 48, 49, 61, 71 |
| `0xD4D1`–`0xD4DC` | `0x1FC7C` | 12 | DRIVE 4 x 3 table (scripts `0xFFF970EE`/`7100`/`7112`/`7124`) | 50, 51, 62, 72 |
| `0xD4DF`–`0xD506` | `0x1FC8A` | 40 | SWR calibration records (4 x `u16`: fwd/ref matched & fwd/ref mismatched per band) | 52, 53, 63, 73 |
| `0xD507` | `0x1FCB2` | 1 | REF OSC master oscillator trim | 75 |
| `0xD508`–`0xD509` | `0x1FCB3` | 2 | VD-APC START (`D508`) and 75% (`D509`) voltage foldback thresholds | 77, 78 |
| `0xD50A`–`0xD50D` | `0x1FCB5` | 4 | RX Total Gain: HF POFF, HF PON, VHF, UHF (IF DSP command `0x6B`) | 86, 87, 97, 103 |
| `0xD50E`–`0xD51F` | `0x1FCB9` | 18 | Tuned BPF varactor DAC pairs (9 points: VHF1 L/M/H, VHF2 L/M/H, UHF L/M/H) | 90–95, 100–102 |
| `0xD520` | `0x1FCCB` | 1 | RX IF Trap VHF null DAC | 96 |
| `0xD523`–`0xD53E` | `0x1FCCE` | 28 | S-meter calibration points: HF (`D523`..), VHF (`D529`..), UHF (`D52F`..), WFM (`D533`..) | 88–89, 98–99, 104–108 |
| `0xD53F`–`0xD540` | `0x1FCEA` | 2 | RX IFT peak DAC pair | 85 |

### 5.3 Test Frequencies (`0xFFF7D028`, 22 Entries)

| Idx | Frequency (Hz) | MHz | Idx | Frequency (Hz) | MHz |
|---:|---:|---:|---:|---:|---:|
| 0 | 1,910,000 | 1.91 | 11 | 129,200,000 | 129.20 |
| 1 | 7,100,000 | 7.10 | 12 | 144,200,000 | 144.20 |
| 2 | 14,100,000 | 14.10 | 13 | 146,000,000 | 146.00 |
| 3 | 14,150,000 | 14.15 | 14 | 146,020,000 | 146.02 |
| 4 | 28,500,000 | 28.50 | 15 | 146,200,000 | 146.20 |
| 5 | 50,100,000 | 50.10 | 16 | 170,200,000 | 170.20 |
| 6 | 51,000,000 | 51.00 | 17 | 400,200,000 | 400.20 |
| 7 | 70,100,000 | 70.10 | 18 | 435,000,000 | 435.00 |
| 8 | 75,200,000 | 75.20 | 19 | 435,020,000 | 435.02 |
| 9 | 90,200,000 | 90.20 | 20 | 440,000,000 | 440.00 |
| 10 | 128,800,000 | 128.80 | 21 | 469,800,000 | 469.80 |

### 5.4 Setup Row Bitfields (`0xFFF97140`, 147 Rows x 5 Bytes)

- **Byte 0 b7–2:** Test frequency index (`0`–`21` into `0xFFF7D028`).
- **Byte 1 b7–4:** Internal operating mode (`1`=USB, `4`=RTTY, `6`=AM, `9`=WFM); **b3–2:** argument to `preamp_set` (`0xFFF366B6`).
- **Byte 2 b7–6:** index into `0xFFF97136` (`00, 0D, 4C, 80`) for `0xFFF18603`; **b5–3:** TX drive select (1=0, 2=Min, 3=50%, 4=100%, 5=`0x67`, 6=`0xFF`); **b2–0:** `0x88FA` preset index `1`–`6` into `0xFFF97139` (`00, 33, 99, 5B, 7F, C1`; `0`=unchanged).
- **Byte 3 b7–6:** `0x88F4` Sub CPU parameter-frame mode (`0xFFF3DEA8`: 0=keep, 1=0, 2=`0xFF`, 3=`0x66`); **b5:** `0x88F5` (TX tracking override `0xFFF36159`); **b4:** force driver bias `0x88FB = 0`; **b3:** `0x88F6` (`0x788` b9 override `0xFFF360BE`); **b2:** `0xDA7B` b7.
- **Byte 4 b7–4:** settling time index (`0`–`6` into `0xFFF8824C`, 5–2500 ms); **b3–2:** argument to `0xFFF359A8`.

### 5.5 Adjustment Routine Types (`0xFFF7CFA8`, Types `1`–`32`)

| Type | Hex | Handler | Used By Items |
|---:|---|---|---|
| 1 | `0x01` | `adj_step_heading` (`0xFFF03CDF`) | 5, 8, 10, 12, 17, 23, 29, 31, 37, 39, 45, 54, 56, 64, 66, 74, 76, 79 |
| 2 | `0x02` | `adj_step_supply` (`0xFFF03CF4`) | 1 |
| 3 | `0x03` | `adj_step_heading` (`0xFFF03CDF`) | 2, 3 |
| 4 | `0x04` | `adj_step_heading` (`0xFFF03CDF`) | 4 |
| 5 | `0x05` | `adj_step_bias` (`0xFFF03D18`) | 6, 7, 9, 11 |
| 6 | `0x06` | `adj_step_heading` (`0xFFF03CDF`) | *(manual / alternate / unused)* |
| 7 | `0x07` | `adj_step_rx_gain` (`0xFFF03E32`) | 86, 87, 97, 103 |
| 8 | `0x08` | `adj_step_heading` (`0xFFF03CDF`) | *(manual / alternate / unused)* |
| 9 | `0x09` | `adj_step_power_min` (`0xFFF03EDD`) | 24, 32, 40, 57, 67 |
| 10 | `0x0A` | `adj_step_power_tuner` (`0xFFF03F0E`) | 26, 34, 42 |
| 11 | `0x0B` | `adj_step_power_point` (`0xFFF03F52`) | 25, 27, 28, 33, 35, 36, 41, 43, 44, 58, 59, 60, 68, 69, 70 |
| 12 | `0x0C` | `adj_step_am_ratio` (`0xFFF03E2D`) | 30, 38, 46 |
| 13 | `0x0D` | `adj_step_power_down` (`0xFFF03FFD`) | 80, 81, 82, 83, 84 |
| 14 | `0x0E` | `adj_step_txgain_ref` (`0xFFF03E0F`) | 18, 21, 22, 55, 65 |
| 15 | `0x0F` | `adj_step_alc` (`0xFFF04002`) | 48, 49, 61, 71 |
| 16 | `0x10` | `adj_step_drive` (`0xFFF04093`) | 50, 51, 62, 72 |
| 17 | `0x11` | `adj_step_swr` (`0xFFF041D6`) | 53, 63, 73 |
| 18 | `0x12` | `adj_step_heading` (`0xFFF03CDF`) | 75 |
| 19 | `0x13` | `adj_step_reserved13` (`0xFFF042AF`) | *(manual / alternate / unused)* |
| 20 | `0x14` | `adj_step_smeter` (`0xFFF042B4`) | 88, 89, 98, 99, 104, 105, 106, 107, 108 |
| 21 | `0x15` | `adj_step_bpf_peak` (`0xFFF0439E`) | 90, 91, 92, 93, 94, 95, 100, 101, 102 |
| 22 | `0x16` | `adj_step_bpf_manual` (`0xFFF044FE`) | *(manual / alternate / unused)* |
| 23 | `0x17` | `adj_step_id_apc` (`0xFFF03DED`) | 13, 14, 15, 16 |
| 24 | `0x18` | `adj_step_ift_peak` (`0xFFF04503`) | 85 |
| 25 | `0x19` | `adj_step_heading` (`0xFFF03CDF`) | *(manual / alternate / unused)* |
| 26 | `0x1A` | `adj_step_trap_null` (`0xFFF046B2`) | 96 |
| 27 | `0x1B` | `adj_step_heading` (`0xFFF03CDF`) | *(manual / alternate / unused)* |
| 28 | `0x1C` | `adj_step_txgain_match` (`0xFFF04637`) | 19, 20 |
| 29 | `0x1D` | `adj_step_heading` (`0xFFF03CDF`) | *(manual / alternate / unused)* |
| 30 | `0x1E` | `adj_step_id_apc_check` (`0xFFF0474E`) | 47 |
| 31 | `0x1F` | `adj_step_heading` (`0xFFF03CDF`) | 77, 78 |
| 32 | `0x20` | `adj_step_swr_hf50` (`0xFFF0423A`) | 52 |

### 5.6 All 109 Factory Adjustment Items (`0xFFF7CC40`, Items `0`–`108`)

*(Note: Adjustment caption strings in ROM intentionally use letter `O` instead of digit `0`, e.g. `POWER HF 1OO%`.)*

| Item | ROM Caption | Setup Row | Freq (MHz) | Mode | Routine Type & Handler | Edit Kind | Cal RAM (`0xFFF7D080`) | Pwr Ref (`0xFFF7D248`) |
|---:|---|---:|---:|---|---|---:|---|---|
| 0 | `*(item 0 sentinel)*` | 0 | 14.10 | USB | `0x00` - | 0 | - | - |
| 1 | `13.8 SET` | 1 | 14.10 | USB | `0x02` `adj_step_supply` (`0xFFF03CF4`) | 0 | - | - |
| 2 | `ID HF+X.XA` | 3 | 14.10 | USB | `0x03` `adj_step_heading` (`0xFFF03CDF`) | 1 | `0xD459` | - |
| 3 | `ID V/UHF+X.XA` | 3 | 14.10 | USB | `0x03` `adj_step_heading` (`0xFFF03CDF`) | 1 | `0xD45A` | - |
| 4 | `DID +X.XA` | 3 | 14.10 | USB | `0x04` `adj_step_heading` (`0xFFF03CDF`) | 2 | `0xD45B` | - |
| 5 | `ID SET          HF` | 4 | 14.10 | USB | `0x01` `adj_step_heading` (`0xFFF03CDF`) | 0 | - | - |
| 6 | `HFID1V` | 5 | 14.10 | USB | `0x05` `adj_step_bias` (`0xFFF03D18`) | 3 | `0xD45C` | - |
| 7 | `HFID2V` | 5 | 14.10 | USB | `0x05` `adj_step_bias` (`0xFFF03D18`) | 3 | `0xD45E` | - |
| 8 | `DID SET` | 4 | 14.10 | USB | `0x01` `adj_step_heading` (`0xFFF03CDF`) | 0 | - | - |
| 9 | `DIDV` | 7 | 14.10 | USB | `0x05` `adj_step_bias` (`0xFFF03D18`) | 3 | `0xD45F` | - |
| 10 | `ID SET       V/UHF` | 9 | 146.00 | USB | `0x01` `adj_step_heading` (`0xFFF03CDF`) | 0 | - | - |
| 11 | `VUID1V` | 10 | 146.00 | USB | `0x05` `adj_step_bias` (`0xFFF03D18`) | 3 | `0xD45D` | - |
| 12 | `ID-APC` | 12 | 14.10 | USB | `0x01` `adj_step_heading` (`0xFFF03CDF`) | 0 | - | - |
| 13 | `ID-APC HF      A` | 12 | 14.10 | USB | `0x17` `adj_step_id_apc` (`0xFFF03DED`) | 11 | `0xD4B4` | - |
| 14 | `ID-APC 70M     A` | 13 | 70.10 | USB | `0x17` `adj_step_id_apc` (`0xFFF03DED`) | 11 | `0xD4B5` | - |
| 15 | `ID-APC VHF     A` | 14 | 146.00 | USB | `0x17` `adj_step_id_apc` (`0xFFF03DED`) | 11 | `0xD4B6` | - |
| 16 | `ID-APC UHF     A` | 15 | 435.00 | USB | `0x17` `adj_step_id_apc` (`0xFFF03DED`) | 11 | `0xD4B7` | - |
| 17 | `Total Gain HF` | 16 | 14.10 | USB | `0x01` `adj_step_heading` (`0xFFF03CDF`) | 0 | - | - |
| 18 | `Total Gain HF2` | 17 | 14.10 | USB | `0x0E` `adj_step_txgain_ref` (`0xFFF03E0F`) | 8 | `0xD462` | - |
| 19 | `Total Gain HF1` | 18 | 1.91 | USB | `0x1C` `adj_step_txgain_match` (`0xFFF04637`) | 14 | `0xD461` | - |
| 20 | `Total Gain HF3` | 20 | 28.50 | USB | `0x1C` `adj_step_txgain_match` (`0xFFF04637`) | 14 | `0xD463` | - |
| 21 | `Total Gain 5OM` | 22 | 51.00 | USB | `0x0E` `adj_step_txgain_ref` (`0xFFF03E0F`) | 8 | `0xD464` | - |
| 22 | `Total Gain 7OM` | 23 | 70.10 | USB | `0x0E` `adj_step_txgain_ref` (`0xFFF03E0F`) | 8 | `0xD465` | - |
| 23 | `POWER HF` | 24 | 14.10 | RTTY | `0x01` `adj_step_heading` (`0xFFF03CDF`) | 0 | - | - |
| 24 | `POWER HF Min` | 25 | 14.10 | RTTY | `0x09` `adj_step_power_min` (`0xFFF03EDD`) | 6 | `0xD46B` | `0xD47F` |
| 25 | `POWER HF 1O%` | 25 | 14.10 | RTTY | `0x0B` `adj_step_power_point` (`0xFFF03F52`) | 6 | `0xD470` | `0xD481` |
| 26 | `POWER HF Tuner` | 25 | 14.10 | RTTY | `0x0A` `adj_step_power_tuner` (`0xFFF03F0E`) | 6 | `0xD4A7` | - |
| 27 | `POWER HF 5O%` | 25 | 14.10 | RTTY | `0x0B` `adj_step_power_point` (`0xFFF03F52`) | 6 | `0xD475` | `0xD483` |
| 28 | `POWER HF 1OO%` | 25 | 14.10 | RTTY | `0x0B` `adj_step_power_point` (`0xFFF03F52`) | 6 | `0xD47A` | `0xD485` |
| 29 | `POWER AM Ratio HF` | 30 | 14.10 | AM | `0x01` `adj_step_heading` (`0xFFF03CDF`) | 0 | - | - |
| 30 | `POWER AM Ratio HF` | 31 | 14.10 | AM | `0x0C` `adj_step_am_ratio` (`0xFFF03E2D`) | 9 | `0xD4AF` | - |
| 31 | `POWER 5OM` | 26 | 51.00 | RTTY | `0x01` `adj_step_heading` (`0xFFF03CDF`) | 0 | - | - |
| 32 | `POWER 5OM Min` | 27 | 51.00 | RTTY | `0x09` `adj_step_power_min` (`0xFFF03EDD`) | 6 | `0xD46C` | `0xD487` |
| 33 | `POWER 5OM 1O%` | 27 | 51.00 | RTTY | `0x0B` `adj_step_power_point` (`0xFFF03F52`) | 6 | `0xD471` | `0xD489` |
| 34 | `POWER 5OM Tuner` | 27 | 51.00 | RTTY | `0x0A` `adj_step_power_tuner` (`0xFFF03F0E`) | 6 | `0xD4A8` | - |
| 35 | `POWER 5OM 5O%` | 27 | 51.00 | RTTY | `0x0B` `adj_step_power_point` (`0xFFF03F52`) | 6 | `0xD476` | `0xD48B` |
| 36 | `POWER 5OM 1OO%` | 27 | 51.00 | RTTY | `0x0B` `adj_step_power_point` (`0xFFF03F52`) | 6 | `0xD47B` | `0xD48D` |
| 37 | `POWER AM Ratio 50M` | 32 | 51.00 | AM | `0x01` `adj_step_heading` (`0xFFF03CDF`) | 0 | - | - |
| 38 | `POWER AM Ratio 50M` | 33 | 51.00 | AM | `0x0C` `adj_step_am_ratio` (`0xFFF03E2D`) | 9 | `0xD4B0` | - |
| 39 | `POWER 7OM` | 28 | 70.10 | RTTY | `0x01` `adj_step_heading` (`0xFFF03CDF`) | 0 | - | - |
| 40 | `POWER 7OM Min` | 29 | 70.10 | RTTY | `0x09` `adj_step_power_min` (`0xFFF03EDD`) | 6 | `0xD46D` | `0xD48F` |
| 41 | `POWER 7OM 1O%` | 29 | 70.10 | RTTY | `0x0B` `adj_step_power_point` (`0xFFF03F52`) | 6 | `0xD472` | `0xD491` |
| 42 | `POWER 7OM Tuner` | 29 | 70.10 | RTTY | `0x0A` `adj_step_power_tuner` (`0xFFF03F0E`) | 6 | `0xD4A9` | - |
| 43 | `POWER 7OM 5O%` | 29 | 70.10 | RTTY | `0x0B` `adj_step_power_point` (`0xFFF03F52`) | 6 | `0xD477` | `0xD493` |
| 44 | `POWER 7OM 1OO%` | 29 | 70.10 | RTTY | `0x0B` `adj_step_power_point` (`0xFFF03F52`) | 6 | `0xD47C` | `0xD495` |
| 45 | `POWER AM Ratio 70M` | 34 | 70.10 | AM | `0x01` `adj_step_heading` (`0xFFF03CDF`) | 0 | - | - |
| 46 | `POWER AM Ratio 70M` | 35 | 70.10 | AM | `0x0C` `adj_step_am_ratio` (`0xFFF03E2D`) | 9 | `0xD4B1` | - |
| 47 | `ID-APC CHECK` | 142 | 14.10 | RTTY | `0x1E` `adj_step_id_apc_check` (`0xFFF0474E`) | 0 | - | - |
| 48 | `ALC HF` | 36 | 14.10 | USB | `0x0F` `adj_step_alc` (`0xFFF04002`) | 0 | - | - |
| 49 | `ALC 7OM` | 41 | 70.10 | USB | `0x0F` `adj_step_alc` (`0xFFF04002`) | 0 | - | - |
| 50 | `DRIVE HF/50M` | 46 | 14.10 | USB | `0x10` `adj_step_drive` (`0xFFF04093`) | 17 | - | - |
| 51 | `DRIVE 70M` | 52 | 70.10 | USB | `0x10` `adj_step_drive` (`0xFFF04093`) | 17 | - | - |
| 52 | `SWR HF/50M` | 58 | 14.10 | RTTY | `0x20` `adj_step_swr_hf50` (`0xFFF0423A`) | 0 | - | - |
| 53 | `SWR 7OM` | 62 | 70.10 | RTTY | `0x11` `adj_step_swr` (`0xFFF041D6`) | 0 | - | - |
| 54 | `Total Gain VHF` | 65 | 146.00 | USB | `0x01` `adj_step_heading` (`0xFFF03CDF`) | 0 | - | - |
| 55 | `Total Gain VHF` | 66 | 146.00 | USB | `0x0E` `adj_step_txgain_ref` (`0xFFF03E0F`) | 8 | `0xD466` | - |
| 56 | `POWER VHF` | 67 | 146.00 | RTTY | `0x01` `adj_step_heading` (`0xFFF03CDF`) | 0 | - | - |
| 57 | `POWER VHF Min` | 68 | 146.00 | RTTY | `0x09` `adj_step_power_min` (`0xFFF03EDD`) | 6 | `0xD46E` | `0xD497` |
| 58 | `POWER VHF 1O%` | 68 | 146.00 | RTTY | `0x0B` `adj_step_power_point` (`0xFFF03F52`) | 6 | `0xD473` | `0xD499` |
| 59 | `POWER VHF 5O%` | 68 | 146.00 | RTTY | `0x0B` `adj_step_power_point` (`0xFFF03F52`) | 6 | `0xD478` | `0xD49B` |
| 60 | `POWER VHF 1OO%` | 68 | 146.00 | RTTY | `0x0B` `adj_step_power_point` (`0xFFF03F52`) | 6 | `0xD47D` | `0xD49D` |
| 61 | `ALC VHF` | 69 | 146.00 | USB | `0x0F` `adj_step_alc` (`0xFFF04002`) | 0 | - | - |
| 62 | `DRIVE VHF` | 74 | 146.00 | USB | `0x10` `adj_step_drive` (`0xFFF04093`) | 17 | - | - |
| 63 | `SWR VHF` | 80 | 146.00 | RTTY | `0x11` `adj_step_swr` (`0xFFF041D6`) | 0 | - | - |
| 64 | `Total Gain UHF` | 83 | 435.00 | USB | `0x01` `adj_step_heading` (`0xFFF03CDF`) | 0 | - | - |
| 65 | `Total Gain UHF` | 84 | 435.00 | USB | `0x0E` `adj_step_txgain_ref` (`0xFFF03E0F`) | 8 | `0xD467` | - |
| 66 | `POWER UHF` | 85 | 435.00 | RTTY | `0x01` `adj_step_heading` (`0xFFF03CDF`) | 0 | - | - |
| 67 | `POWER UHF Min` | 86 | 435.00 | RTTY | `0x09` `adj_step_power_min` (`0xFFF03EDD`) | 6 | `0xD46F` | `0xD49F` |
| 68 | `POWER UHF 1O%` | 86 | 435.00 | RTTY | `0x0B` `adj_step_power_point` (`0xFFF03F52`) | 6 | `0xD474` | `0xD4A1` |
| 69 | `POWER UHF 5O%` | 86 | 435.00 | RTTY | `0x0B` `adj_step_power_point` (`0xFFF03F52`) | 6 | `0xD479` | `0xD4A3` |
| 70 | `POWER UHF 1OO%` | 86 | 435.00 | RTTY | `0x0B` `adj_step_power_point` (`0xFFF03F52`) | 6 | `0xD47E` | `0xD4A5` |
| 71 | `ALC UHF` | 87 | 435.00 | USB | `0x0F` `adj_step_alc` (`0xFFF04002`) | 0 | - | - |
| 72 | `DRIVE UHF` | 92 | 435.00 | USB | `0x10` `adj_step_drive` (`0xFFF04093`) | 17 | - | - |
| 73 | `SWR UHF` | 98 | 435.00 | RTTY | `0x11` `adj_step_swr` (`0xFFF041D6`) | 0 | - | - |
| 74 | `REF OSC` | 101 | 440.00 | RTTY | `0x01` `adj_step_heading` (`0xFFF03CDF`) | 0 | - | - |
| 75 | `REF OSC` | 102 | 440.00 | RTTY | `0x12` `adj_step_heading` (`0xFFF03CDF`) | 7 | - | - |
| 76 | `VD-APC` | 145 | 14.10 | RTTY | `0x01` `adj_step_heading` (`0xFFF03CDF`) | 0 | - | - |
| 77 | `VD-APC START    . V` | 145 | 14.10 | RTTY | `0x1F` `adj_step_heading` (`0xFFF03CDF`) | 16 | `0xD508` | - |
| 78 | `VD-APC 75%      . V` | 145 | 14.10 | RTTY | `0x1F` `adj_step_heading` (`0xFFF03CDF`) | 16 | `0xD509` | - |
| 79 | `POWER Down` | 146 | 14.10 | RTTY | `0x01` `adj_step_heading` (`0xFFF03CDF`) | 0 | - | - |
| 80 | `POWER Down HF  xxx%` | 146 | 14.10 | RTTY | `0x0D` `adj_step_power_down` (`0xFFF03FFD`) | 15 | `0xD4AA` | - |
| 81 | `POWER Down 50M xxx%` | 146 | 14.10 | RTTY | `0x0D` `adj_step_power_down` (`0xFFF03FFD`) | 15 | `0xD4AB` | - |
| 82 | `POWER Down 70M xxx%` | 146 | 14.10 | RTTY | `0x0D` `adj_step_power_down` (`0xFFF03FFD`) | 15 | `0xD4AC` | - |
| 83 | `POWER Down VHF xxx%` | 146 | 14.10 | RTTY | `0x0D` `adj_step_power_down` (`0xFFF03FFD`) | 15 | `0xD4AD` | - |
| 84 | `POWER Down UHF xxx%` | 146 | 14.10 | RTTY | `0x0D` `adj_step_power_down` (`0xFFF03FFD`) | 15 | `0xD4AE` | - |
| 85 | `RX IFT` | 103 | 14.15 | USB | `0x18` `adj_step_ift_peak` (`0xFFF04503`) | 12 | - | - |
| 86 | `Total Gain HF POFF` | 104 | 14.15 | USB | `0x07` `adj_step_rx_gain` (`0xFFF03E32`) | 5 | `0xD50A` | - |
| 87 | `Total Gain HF PON` | 107 | 14.15 | USB | `0x07` `adj_step_rx_gain` (`0xFFF03E32`) | 5 | `0xD50B` | - |
| 88 | `S9 Level HF` | 110 | 14.15 | USB | `0x14` `adj_step_smeter` (`0xFFF042B4`) | 0 | - | - |
| 89 | `S9+6O Level HF` | 112 | 14.15 | USB | `0x14` `adj_step_smeter` (`0xFFF042B4`) | 0 | - | - |
| 90 | `Tuned BPF VHF1-L` | 114 | 75.20 | USB | `0x15` `adj_step_bpf_peak` (`0xFFF0439E`) | 10 | - | - |
| 91 | `Tuned BPF VHF1-M` | 115 | 90.20 | USB | `0x15` `adj_step_bpf_peak` (`0xFFF0439E`) | 10 | - | - |
| 92 | `Tuned BPF VHF1-H` | 116 | 128.80 | USB | `0x15` `adj_step_bpf_peak` (`0xFFF0439E`) | 10 | - | - |
| 93 | `Tuned BPF VHF2-L` | 117 | 129.20 | USB | `0x15` `adj_step_bpf_peak` (`0xFFF0439E`) | 10 | - | - |
| 94 | `Tuned BPF VHF2-M` | 118 | 146.02 | USB | `0x15` `adj_step_bpf_peak` (`0xFFF0439E`) | 10 | - | - |
| 95 | `Tuned BPF VHF2-H` | 119 | 170.20 | USB | `0x15` `adj_step_bpf_peak` (`0xFFF0439E`) | 10 | - | - |
| 96 | `RX IF Trap VHF` | 120 | 144.20 | USB | `0x1A` `adj_step_trap_null` (`0xFFF046B2`) | 13 | `0xD520` | - |
| 97 | `Total Gain     VHF` | 121 | 146.02 | USB | `0x07` `adj_step_rx_gain` (`0xFFF03E32`) | 5 | `0xD50C` | - |
| 98 | `S9 Level VHF` | 124 | 146.02 | USB | `0x14` `adj_step_smeter` (`0xFFF042B4`) | 0 | - | - |
| 99 | `S9+6O Level VHF` | 126 | 146.02 | USB | `0x14` `adj_step_smeter` (`0xFFF042B4`) | 0 | - | - |
| 100 | `Tuned BPF UHF-L` | 128 | 400.20 | USB | `0x15` `adj_step_bpf_peak` (`0xFFF0439E`) | 10 | - | - |
| 101 | `Tuned BPF UHF-M` | 129 | 435.02 | USB | `0x15` `adj_step_bpf_peak` (`0xFFF0439E`) | 10 | - | - |
| 102 | `Tuned BPF UHF-H` | 130 | 469.80 | USB | `0x15` `adj_step_bpf_peak` (`0xFFF0439E`) | 10 | - | - |
| 103 | `Total Gain     UHF` | 131 | 435.02 | USB | `0x07` `adj_step_rx_gain` (`0xFFF03E32`) | 5 | `0xD50D` | - |
| 104 | `S9 Level UHF` | 134 | 435.02 | USB | `0x14` `adj_step_smeter` (`0xFFF042B4`) | 0 | - | - |
| 105 | `S9+6O Level UHF` | 136 | 435.02 | USB | `0x14` `adj_step_smeter` (`0xFFF042B4`) | 0 | - | - |
| 106 | `SO Level WFM` | 138 | 90.20 | WFM | `0x14` `adj_step_smeter` (`0xFFF042B4`) | 0 | - | - |
| 107 | `S9 Level WFM` | 138 | 90.20 | WFM | `0x14` `adj_step_smeter` (`0xFFF042B4`) | 0 | - | - |
| 108 | `S9+6O Level WFM` | 140 | 90.20 | WFM | `0x14` `adj_step_smeter` (`0xFFF042B4`) | 0 | - | - |

## 6. Main CPU & Controller Front-Panel Service / Factory Test Modes

### 6.1 Main CPU Power-On Key Combinations & Restart Codes (`0xD5B8`)

Evaluated in `power_up_init` (`0xFFF1B771`) on wake from standby (`0xD613 = 1`) using controller status bytes `0xB5B6`–`0xB5B8` (bit `0xB5B6.6` is the power key):

| Keys Held at Power-On | Status Bits | Condition | Action | Handler |
|---|---|---|---|---|
| **SPEECH/LOCK + MPAD + SET** | `0xB5B6.5, 0xB5B6.7, 0xB5B8.3` | Wake from standby (0xD613=1) | All reset | `combo_all_reset` (`0xFFF1C2DF`) |
| **SPEECH/LOCK + P.AMP/ATT** | `0xB5B6.5, 0xB5B7.0` | While locked & region flag 0xAF1C.0 | Restore auto-repeater tables | `combo_auto_repeater_set` (`0xFFF1C305`) |
| **TUNER** | `0xB5B7.5` | Region flag 0xAF1C.4 | Toggle Emergency mode (4.630 MHz) | `combo_emergency_mode` (`0xFFF1C550`) |
| **SPEED/PITCH + MIC/RF PWR** | `0xB5B7.1, 0xB5B7.4` | Service input PORT1.2 grounded | Factory adjustment mode (0xD5B7=1) | `combo_adjustment_mode` (`0xFFF1C350`) |
| **MIC/RF PWR + DR** | `0xB5B7.4, 0xB5B8.5` | Service input PORT1.2 grounded & DV unit present | DV check mode (0xAAF5=1) | `combo_dv_check` (`0xFFF1C383`) |
| **NOTCH + MPAD + PWR** | `0xB5B8.6, 0xB5B6.7, 0xB5B6.6` | DV unit present | Repeater control for this session (0xE9E0.3) | `combo_repeater_control` (`0xFFF1C5D5`) |
| **SPEECH/LOCK + MIC/RF PWR + PWR** | `0xB5B6.5, 0xB5B7.4, 0xB5B6.6` | DV unit present | Toggle DV voice-error display (0xC0D0.0) | `combo_voice_error_display` (`0xFFF1C626`) |
| **SET + DR** | `0xB5B8.3, 0xB5B8.5` | Wake from standby | Toggle digital carrier sense | `combo_digital_carrier_sense` (`0xFFF1C6B9`) |
| **DR + QUICK** | `0xB5B8.5, 0xB5B8.2` | Wake from standby | Temporary USB serial set (0xAAF6=1) | `combo_usb_serial_set` (`0xFFF1C4F3`) |
| **MPAD + MIC/RF PWR + P.AMP/ATT + QUICK** | `0xB5B6.7, 0xB5B7.4, 0xB5B7.0, 0xB5B8.2` | Exact 4 keys & MY1 = '   THGIRYPOC' | Hidden copyright screen 'ICOM INC. (C)2013' (0xD5B7=4) | `combo_copyright_screen` (`0xFFF1C3DE`) |
| **AUTOTUNE/RX>CS + DR + PWR** | `0xB5B8.1, 0xB5B8.5, 0xB5B6.6` | Wake from standby | Controller recovery start (0xAAF7=1) | `controller_recovery_check` (`0xFFF1C589`) |

**Software Session Restart Reasons (`request_restart` `0xFFF1CF2E`, RAM `0xD5B8`):**

| `0xD5B8` | Meaning |
|---:|---|
| 1 | Enter factory adjustment mode (1A E0 or keys) |
| 2 | Reload adjustment data, settings, and VFO state from EEPROM (1A E1 leave adjust) |
| 3 | All reset (Set menu or CI-V 1A D0) |
| 4 | Emergency mode ON (region 0xAF1C b4, TUNER key or CI-V 1A D1 01) |
| 5 | Emergency mode OFF (region 0xAF1C b4, TUNER key or CI-V 1A D1 00) |
| 6 | Controller in boot/recovery state, link restarted (0xAAF7 = 1) |
| 7 | Controller recovered |
| 8 | Partial reset (Set menu) |

### 6.2 Controller Front-Panel Power-On Key Modes (`0x20001E24`)

Evaluated at controller startup by `detect_power_on_key_combo` (`0x0806442C`) after 0.1 s (50 ticks of `0x20001F10`) of input sampling; all unlisted keys must be released:

| Mode (`0x20001E24`) | Keys / Conditions Held at Power-On | Action |
|---:|---|---|
| **0** | None of the special combinations | Normal operation |
| **1** | MPAD + XFC + DR + QUICK, AF knob 0x20-0x40, RF/SQL knob 0xC0-0xE0 | Identification beacon: sends 'ICOM INC. (C)2013' (record 0x50) every 0.5 s |
| **4** | MIC/RF PWR + QUICK (or Main CPU record byte 0 = 2, or test step 56) | Touch-screen 4-corner calibration, saved to flash 0x080BF800 |
| **5** | CLEAR + NOTCH | Factory test starting at step 0 (keys) |
| **6** | CLEAR + NOTCH + NB | Factory test starting at step 17 (knobs & dial) |
| **7** | CLEAR + NOTCH + P.AMP/ATT | Factory test starting at step 32 (LCD & PWM) |
| **8** | CLEAR + NOTCH + MENU | Factory test starting at step 42 (speakers & microphone) |

### 6.3 USART3 Serial Link Protocol (Main CPU SCI1 <-> Controller USART3)

- **Parameters:** 38400 baud, 8N1. Frame: `FE <offset> <data...> FD`.
- **Byte escaping:** Data bytes 0xFD..0xFF escaped as FF followed by (byte - 0xF0), i.e. 0D..0F.
- **Main -> Controller:** 2-byte big-endian offset + data into 952-byte display record at 0x200017B4; first byte F0=full report request, F1=ACK, F2=NOP, F8=set 0x20001F8C b7. Record byte 0 (`0x200017B4`): `1` triggers `check_enter_update_command` (`0x080647CE`) -> `boot_update_session` (`0x0800151A`); `2` triggers `check_calibrate_command` (`0x080647F6`) -> touch calibration (mode 4, saved to flash `0x080BF800`).
- **Controller -> Main:** 1-byte offset + changed slice of 32-byte report at 0x20001E24; F1=ACK F0; 0x50=mode-1 beacon; report byte 0 repeated every 0.1 s.

### 6.4 Front-Panel Key Matrix (`0x08065420`) & Input Map

Each byte in `0x08065420` encodes `{high nibble = bit, low nibble = offset from 0x20001E32}`:

| Test Step | Key Name | Raw Byte | Report Address | Bit |
|---:|---|---|---|---:|
| 0 | `CLEAR` | `0x71` | `0x20001E33` | 7 |
| 1 | `RIT` | `0x61` | `0x20001E33` | 6 |
| 2 | `MENU` | `0x31` | `0x20001E33` | 3 |
| 3 | `NB` | `0x21` | `0x20001E33` | 2 |
| 4 | `NR` | `0x72` | `0x20001E34` | 7 |
| 5 | `NOTCH` | `0x62` | `0x20001E34` | 6 |
| 6 | `SET` | `0x32` | `0x20001E34` | 3 |
| 7 | `AUTOTUNE/RX>CS` | `0x12` | `0x20001E34` | 1 |
| 8 | `SPEECH/LOCK` | `0x50` | `0x20001E32` | 5 |
| 9 | `TUNER/CALL` | `0x51` | `0x20001E33` | 5 |
| 10 | `MIC/RF PWR` | `0x41` | `0x20001E33` | 4 |
| 11 | `SPEED/PITCH` | `0x11` | `0x20001E33` | 1 |
| 12 | `P.AMP/ATT` | `0x01` | `0x20001E33` | 0 |
| 13 | `DR` | `0x52` | `0x20001E34` | 5 |
| 14 | `QUICK` | `0x22` | `0x20001E34` | 2 |
| 15 | `XFC` | `0x60` | `0x20001E32` | 6 |
| 16 | `MPAD` | `0x70` | `0x20001E32` | 7 |

- **Additional input bits:** `0x20001E35` b5=CW DOT, b4=CW DASH, b3=HM-151 detect, b2=dial-click switch, b1=PTT, b0=jack detect (`PA8`); `0x20001E36` b7=MIC UP, b6=MIC DOWN; `0x20001E43` = microphone keypad code (F-INP/ENT = `65`).
- **Encoders & Pots:** Main dial 16-bit counter `0x20001E3B`/`3C` (speed class `0x20001E3D`); encoder table `0x08065434` -> BANK `0x20001E3F`, M-CH `0x20001E3E`; potentiometer table `0x0806543C` -> RF/SQL `0x20001E41`, AF `0x20001E40`.

### 6.5 Complete Controller Factory Test Sequence (Steps `0`–`55` + Step `56` Touch Calibration)

Run by `factory_test_main` (`0x08064C28`) in modes `5` (step 0), `6` (step 17), `7` (step 32), and `8` (step 42). Step captions are extracted from ROM `0x08031ED0` (3 pointers x 56 steps); LED, contrast, and backlight PWM settings are driven by `test_show_step` (`0x0806533C`). **MPAD** advances (where allowed), **XFC** steps backward. Step `56` transitions directly to mode `4` (4-corner touch-screen calibration, stored at flash `0x080BF800`).

| Step | Category | Line 0 | Line 1 | Line 2 | Contrast | Backlight | LED Mask / PWM | Pass / Advance Condition |
|---:|---|---|---|---|---:|---:|---|---|
| 0 | key_matrix | `SW 1` | `PUSH` | `CLEAR` | 128 | 128 | `0x00` / 0 | Hold CLEAR (0x20001E33 b7) alone for 2 timer counts |
| 1 | key_matrix | `SW 2` | `PUSH` | `RIT` | 128 | 128 | `0x00` / 0 | Hold RIT (0x20001E33 b6) alone for 2 timer counts |
| 2 | key_matrix | `SW 3` | `PUSH` | `MENU` | 128 | 128 | `0x00` / 0 | Hold MENU (0x20001E33 b3) alone for 2 timer counts |
| 3 | key_matrix | `SW 4` | `PUSH` | `NB` | 128 | 128 | `0x00` / 0 | Hold NB (0x20001E33 b2) alone for 2 timer counts |
| 4 | key_matrix | `SW 5` | `PUSH` | `NR` | 128 | 128 | `0x00` / 0 | Hold NR (0x20001E34 b7) alone for 2 timer counts |
| 5 | key_matrix | `SW 6` | `PUSH` | `NOTCH` | 128 | 128 | `0x00` / 0 | Hold NOTCH (0x20001E34 b6) alone for 2 timer counts |
| 6 | key_matrix | `SW 7` | `PUSH` | `SET` | 128 | 128 | `0x00` / 0 | Hold SET (0x20001E34 b3) alone for 2 timer counts |
| 7 | key_matrix | `SW 8` | `PUSH` | `AUTOTUNE/RX>CS` | 128 | 128 | `0x00` / 0 | Hold AUTOTUNE/RX>CS (0x20001E34 b1) alone for 2 timer counts |
| 8 | key_matrix | `SW 9` | `PUSH` | `SPEECH/LOCK` | 128 | 128 | `0x00` / 0 | Hold SPEECH/LOCK (0x20001E32 b5) alone for 2 timer counts |
| 9 | key_matrix | `SW 10` | `PUSH` | `TUNER/CALL` | 128 | 128 | `0x00` / 0 | Hold TUNER/CALL (0x20001E33 b5) alone for 2 timer counts |
| 10 | key_matrix | `SW 11` | `PUSH` | `MIC/RF PWR` | 128 | 128 | `0x00` / 0 | Hold MIC/RF PWR (0x20001E33 b4) alone for 2 timer counts |
| 11 | key_matrix | `SW 12` | `PUSH` | `SPEED/PITCH` | 128 | 128 | `0x00` / 0 | Hold SPEED/PITCH (0x20001E33 b1) alone for 2 timer counts |
| 12 | key_matrix | `SW 13` | `PUSH` | `P.AMP/ATT` | 128 | 128 | `0x00` / 0 | Hold P.AMP/ATT (0x20001E33 b0) alone for 2 timer counts |
| 13 | key_matrix | `SW 14` | `PUSH` | `DR` | 128 | 128 | `0x00` / 0 | Hold DR (0x20001E34 b5) alone for 2 timer counts |
| 14 | key_matrix | `SW 15` | `PUSH` | `QUICK` | 128 | 128 | `0x00` / 0 | Hold QUICK (0x20001E34 b2) alone for 2 timer counts |
| 15 | key_matrix | `SW 16` | `PUSH` | `XFC` | 128 | 128 | `0x00` / 0 | Hold XFC (0x20001E32 b6) alone for 2 timer counts |
| 16 | key_matrix | `SW 17` | `PUSH` | `MPAD` | 128 | 128 | `0x00` / 0 | Hold MPAD (0x20001E32 b7) alone for 2 timer counts |
| 17 | dial_click | `KNOB 18` | `ROTATE    CCW` | `DIAL CLICK` | 128 | 128 | `0x00` / 0 | Press/engage dial-click switch (0x20001E35 b2) |
| 18 | main_dial | `DIAL 19` | `ROTATE    CW` | `MAIN DIAL UP` | 128 | 128 | `0x00` / 0 | Rotate main dial CW (+36) counts on 0x20001E3B/3C |
| 19 | main_dial | `DIAL 20` | `ROTATE    CCW` | `MAIN DIAL DWN` | 128 | 128 | `0x00` / 0 | Rotate main dial CCW (-36) counts on 0x20001E3B/3C |
| 20 | rf_sql_pot | `KNOB 21` | `ROTATE    CW` | `RF/SQL MAX` | 128 | 128 | `0x00` / 0 | Turn RF/SQL knob (0x20001E41) to >= 0xFD (MAX) |
| 21 | rf_sql_pot | `KNOB 22` | `ROTATE    CCW` | `RF/SQL MIN` | 128 | 128 | `0x00` / 0 | Turn RF/SQL knob (0x20001E41) to < 3 (MIN) |
| 22 | af_pot | `KNOB 23` | `ROTATE    CW` | `AF MAX` | 128 | 128 | `0x00` / 0 | Turn AF knob (0x20001E40) to >= 0xFD (MAX) |
| 23 | af_pot | `KNOB 24` | `ROTATE    CCW` | `AF MIN` | 128 | 128 | `0x00` / 0 | Turn AF knob (0x20001E40) to < 3 (MIN) |
| 24 | bank_encoder | `KNOB 25` | `ROTATE    CW` | `BANK UP` | 128 | 128 | `0x00` / 0 | Turn BANK encoder (0x20001E3F) +5 clicks CW |
| 25 | bank_encoder | `KNOB 26` | `ROTATE    CCW` | `BANK DOWN` | 128 | 128 | `0x00` / 0 | Turn BANK encoder (0x20001E3F) -5 clicks CCW |
| 26 | mch_encoder | `KNOB 27` | `ROTATE    CW` | `M-CH UP` | 128 | 128 | `0x00` / 0 | Turn M-CH encoder (0x20001E3E) +5 clicks CW |
| 27 | mch_encoder | `KNOB 28` | `ROTATE    CCW` | `M-CH DWN` | 128 | 128 | `0x00` / 0 | Turn M-CH encoder (0x20001E3E) -5 clicks CCW |
| 28 | led_check | `1 TX` | `LED CHECK` | - | 128 | 128 | `0x40` / 255 | Visual check; MPAD next, XFC previous |
| 29 | led_check | `2 RX` | `LED CHECK` | - | 128 | 128 | `0x80` / 255 | Visual check; MPAD next, XFC previous |
| 30 | led_check | `3 PBT` | `LED CHECK` | - | 128 | 128 | `0x20` / 255 | Visual check; MPAD next, XFC previous |
| 31 | led_check | `4 RIT` | `LED CHECK` | - | 128 | 128 | `0x10` / 255 | Visual check; MPAD next, XFC previous |
| 32 | lcd_and_pwm | - | `LCD CHECK` | `PUSH MPAD KEY !` | 128 | 128 | `0x00` / 0 | Visual LCD pattern / contrast / backlight / LED PWM check; MPAD next, XFC previous |
| 33 | lcd_and_pwm | - | - | - | 128 | 128 | `0x00` / 0 | Visual LCD pattern / contrast / backlight / LED PWM check; MPAD next, XFC previous |
| 34 | lcd_and_pwm | - | - | - | 128 | 128 | `0x00` / 0 | Visual LCD pattern / contrast / backlight / LED PWM check; MPAD next, XFC previous |
| 35 | lcd_and_pwm | - | - | - | 128 | 128 | `0x00` / 0 | Visual LCD pattern / contrast / backlight / LED PWM check; MPAD next, XFC previous |
| 36 | lcd_and_pwm | - | - | `CONTRAST LOW` | 0 | 128 | `0x00` / 0 | Visual LCD pattern / contrast / backlight / LED PWM check; MPAD next, XFC previous |
| 37 | lcd_and_pwm | - | - | `CONTRAST HIGH` | 255 | 128 | `0x00` / 0 | Visual LCD pattern / contrast / backlight / LED PWM check; MPAD next, XFC previous |
| 38 | lcd_and_pwm | - | - | `BACK LIGHT LOW` | 128 | 0 | `0x00` / 0 | Visual LCD pattern / contrast / backlight / LED PWM check; MPAD next, XFC previous |
| 39 | lcd_and_pwm | - | - | `BACK LIGHT HIGH` | 128 | 255 | `0x00` / 0 | Visual LCD pattern / contrast / backlight / LED PWM check; MPAD next, XFC previous |
| 40 | lcd_and_pwm | - | - | `LED LOW` | 128 | 128 | `0xF0` / 0 | Visual LCD pattern / contrast / backlight / LED PWM check; MPAD next, XFC previous |
| 41 | lcd_and_pwm | - | - | `LED HIGH` | 128 | 128 | `0xF0` / 255 | Visual LCD pattern / contrast / backlight / LED PWM check; MPAD next, XFC previous |
| 42 | speaker_and_jack | `1 INT SP` | `INT SP CHECK` | - | 128 | 128 | `0x00` / 0 | Audio switch PE0/PE1 -> INT SP; MPAD advances only if PA8 jack detect LOW |
| 43 | speaker_and_jack | `2 EXT SP` | `EXT SP CHECK` | - | 128 | 128 | `0x00` / 0 | Audio switch PE0/PE1 -> EXT SP / PHONES; MPAD advances only if PA8 jack detect HIGH |
| 44 | speaker_and_jack | `3 HEAD PHONE` | `HEAD PHONE CHECK` | - | 128 | 128 | `0x00` / 0 | Audio switch PE0/PE1 -> EXT SP / PHONES; MPAD advances only if PA8 jack detect HIGH |
| 45 | mic_and_paddle | `1 CW DOT` | `DOT KEY` | `ON` | 128 | 128 | `0x00` / 0 | Key DOT (0x20001E35 b5) or MPAD skip |
| 46 | mic_and_paddle | `2 CW DASH` | `DASH KEY` | `ON` | 128 | 128 | `0x00` / 0 | Key DASH (0x20001E35 b4) or MPAD skip |
| 47 | mic_and_paddle | `3 MIC UP` | `MIC UP KEY` | `PUSH` | 128 | 128 | `0x00` / 0 | Press MIC UP (0x20001E36 b7) or MPAD skip |
| 48 | mic_and_paddle | `4 MIC DOWN` | `MIC DN KEY` | `PUSH` | 128 | 128 | `0x00` / 0 | Press MIC DOWN (0x20001E36 b6) or MPAD skip |
| 49 | mic_and_paddle | `5 MIC AF OUT` | `AF OUT CHECK` | `PUSH` | 128 | 128 | `0x00` / 0 | Verify AF OUT signal (PA11 HIGH required for MPAD advance) |
| 50 | mic_and_paddle | `6 MIC SQL OUT` | `SQL OUT CHECK` | `PUSH` | 128 | 128 | `0x00` / 0 | Verify SQL OUT signal (PE7 HIGH; PA11 HIGH required for MPAD advance) |
| 51 | mic_and_paddle | `7 MIC CHECK` | `HM-151` | - | 128 | 128 | `0x00` / 0 | Detect HM-151 microphone (0x20001E35 b3) or MPAD skip |
| 52 | mic_and_paddle | `8 MIC DATA` | `MIC F-INP/ENT KEY` | `PUSH` | 128 | 128 | `0x00` / 0 | Press HM-151 F-INP/ENT key (code 65 in 0x20001E43) or MPAD skip |
| 53 | mic_and_paddle | `9 MIC PTT` | `MIC PTT` | `PUSH` | 128 | 128 | `0x00` / 0 | Press MIC PTT (0x20001E35 b1) or MPAD skip |
| 54 | mic_and_paddle | `10 MIC SIG` | `MIC SIGNAL CHECK` | `PUSH` | 128 | 128 | `0x00` / 0 | Verify MIC signal (PA11 HIGH required for MPAD advance) |
| 55 | touch_cal_handoff | - | `PUSH MPAD KEY` | `TO TW CAL MODE` | 128 | 128 | `0x00` / 0 | Press MPAD -> step 56 enters mode 4 (touch-screen calibration) |

