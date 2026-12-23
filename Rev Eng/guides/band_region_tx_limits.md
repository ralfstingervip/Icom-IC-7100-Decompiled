# IC-7100 Band Plan, Region Profiles & TX Limit Reference

This guide documents the complete frequency band plan, all 11 regional configuration profiles, default band-stack / tuning-step / duplex-offset / CTCSS / weather-channel tables, the Main CPU band-segment table, the Sub CPU synthesizer frequency plan and VCO/divider boundaries, and the end-to-end transmit-inhibit logic across both processors.

> [!NOTE]
> This is strictly descriptive reverse-engineering documentation of the stock firmware (`v1.11-E00` Main CPU, `v1.00-E00` Sub CPU). Every numeric table here is extracted directly from the raw Big-Endian firmware images by `scripts/dump_band_region_tables.py` into `Rev Eng/guides/band_region_tables.json`.

## Reproducibility & Source Binaries

Run `py -3.14 scripts/dump_band_region_tables.py --check` to verify that `Rev Eng/guides/band_region_tables.json` matches a fresh extraction from the binaries byte-for-byte.

| Binary | Processor | Load base | Size | SHA-256 |
|---|---|---|---|---|
| `extracted/04_main_fw.bin` | Renesas RX610 (Main CPU, BE data) | `0xFFF00000` | 1,048,576 B | `8cabb382fab9006bbeec00c7c8e2f385829e09ec3bad486f9776ae366f302b02` |
| `extracted/06_sub_fw.bin` | Renesas H8S/20102 (Sub CPU, BE) | `0x00000000` | 98,304 B | `78e611494fbd9a27336c31de7a2ed75b30a802732b9ea783b1a4db4f3a2b4cd9` |

---

## Destination Word (`0xAF1A–0xAF1D`) & Region Code Map

The radio's country/market identity and capability flags are encoded in a 32-bit Big-Endian **destination word** stored in RAM at `0x0000AF1A..0x0000AF1D` (`0xAF1A` = bits 31..24, `0xAF1D` = bits 7..0), mirrored in EEPROM at `0x1FBE1` (`region_word_read` `0xFFF292F5` / `region_word_store` `0xFFF29306`), and normally supplied by the Sub CPU at power-up via `0xD944..0xD941` (`region_word_from_sub_cpu` `0xFFF292D1`). If the Sub CPU has not reported (`subcpu_report_received` `0xFFF3DC6A == 0`), `region_word_default` (`0xFFF29342`) falls back to `0x42E3A23F` (Region 0 Japan, 50 MHz off, RX/TX restricted to region table, 60 m stripped, 50 CTCSS tones, Auto Repeater off).

### Bitfield Map of `0xAF1A–0xAF1D`

| Byte | Bits | 32-bit Mask | Verified Meaning | Primary Readers |
|---|---|---|---|---|
| `0xAF1A` | `b7` | `0x80000000` | 50 MHz band segment (`30.0–74.799999 MHz`) enabled; hides band key 9 (50 MHz) and menu `0x08` (`TX Delay 50M`) when clear | `0xFFF29371`, `0xFFF06B8E`, `0xFFF29BAE`, `0xFFF2B47F` |
| `0xAF1A` | `b6` | `0x40000000` | Selects upper half (indices `16..31`) of `0xFFF9C0C8`; when `0`, region index resolves to `9` and `region_tx_option()` is forced to `3` | `0xFFF29624`, `0xFFF29B9C`, `0xFFF29371` |
| `0xAF1A` | `b5–b2` | `0x3C000000` | 4-bit region selector (`0..15`), combined with `b6` to index `0xFFF9C0C8` -> region index `0..10` (`0xAF78`) | `0xFFF29624`, `0xFFF2927C` |
| `0xAF1A` | `b1` | `0x02000000` | `1` = RX restricted to region table; `0` = widen RX over `0.03–30`, `30–74.8`, `74.8–200 MHz` (`0xFFF8513C`) | `0xFFF29371`, `0xFFF29644`, `0xFFF29B28`, `0xFFF29BAE` |
| `0xAF1B` | `b7–b6` | `0x00C00000` | TX range option `0..3` (active only when `AF1A b6 == 1`; otherwise forced to `3` = region table only) | `0xFFF29B9C`, `0xFFF29371`, `0xFFF2975F` |
| `0xAF1B` | `b5` | `0x00200000` | `0` = widen UHF RX to `400–470 MHz`; `1` = keep UHF RX restricted (together with `AF1A b1 == 1` also hides GENE band for regions 6 & 7) | `0xFFF29371`, `0xFFF29644`, `0xFFF29B28` |
| `0xAF1B` | `b1` | `0x00020000` | `1` = remove 60 m segment (`low_hz == 5,255,000`, i.e. `5.255–5.405 MHz`) from both RX and TX plans | `0xFFF29371`, `0xFFF29644`, `0xFFF2975F` |
| `0xAF1B` | `b0` | `0x00010000` | Paired with `AF1C b7`: when **both** are `1`, `region_allow_40m_extension()` returns `0` (disables widening 40 m to `7.0–7.2 MHz`) | `0xFFF2935B` |
| `0xAF1C` | `b7` | `0x00008000` | Paired with `AF1B b0` in `region_allow_40m_extension()` | `0xFFF2935B` |
| `0xAF1C` | `b5` | `0x00002000` | `region_ctcss_50_only()`: `1` = 50 CTCSS tones (`0..49`, max `0x31`); `0` = 51 tones (`0..50`, adds `150.0 Hz`) | `0xFFF29B19`, `0xFFF0E601` |
| `0xAF1C` | `b4` | `0x00001000` | Enables power-on emergency-channel (`4,630.0 kHz CW`) key combo (toggles `0xC0D0 b3`) | `0xFFF1C550` |
| `0xAF1C` | `b2` | `0x00000400` | Enables 1750 Hz tone burst on TONE key during TX | `0xFFF20D6A` |
| `0xAF1C` | `b1` | `0x00000200` | Destination flag exported into ICF `#EtcData` bit 13 | `0xFFF0D8E7` |
| `0xAF1C` | `b0` | `0x00000100` | Enables Auto Repeater feature (`0xC2C6` forced to `0` when clear) | `0xFFF056C2`, `0xFFF1C305`, `0xFFF2B47F`, `0xFFF3D0DB` |
| `0xAF1D` | `b7` | `0x00000080` | Auto Repeater variant: `0` = 3-choice menu `0x11` (OFF/DUP/DUP+TONE) + USA table `0xFFF974A3`; `1` = 2-choice menu `0x12` (OFF/DUP+TONE) + Japan 439–440 MHz table `0xFFF9750F` | `0xFFF05499`, `0xFFF056C2`, `0xFFF29517`, `0xFFF2B47F`, `0xFFF2BC7E` |
| `0xAF1D` | `b5–b4` | `0x00000030` | Selects 10-byte calibration threshold variant at `0xFFF9AE87` (`b5 == 1 -> 1`, else `b4 == 1 -> 2`, else `0`) | `0xFFF1922B` |

### 32-Byte Region Code Translation Table (`0xFFF9C0C8`)

`region_index_from_word` (`0xFFF29624`) computes `idx = ((AF1A & 0x40) ? 16 : 0) + ((AF1A >> 2) & 0x0F)` and reads `0xFFF9C0C8[idx]`:

| `AF1A b6` | Selector `0..15` (`(AF1A >> 2) & 0xF`) -> Region Index (`0xAF78`) |
|---|---|
| `0` (`0..15`) | `[9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9]` (all map to Region 9; TX option forced to 3) |
| `1` (`16..31`) | `[0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 0, 0, 0, 0, 0]` (`0..10` -> Regions `0..10`; `11..15` -> Region `0`) |

---

## Band Plan Expansion & Clipping Pipeline (`band_plan_build`)

At power-on, `region_config_check` (`0xFFF2927C`) calls `band_plan_build` (`0xFFF29371`), which constructs two `0xFFFFFFFF`-terminated arrays of `{low_hz, high_hz}` pairs in RAM:
- **Receive band plan** at `0x0000066C` (segment count in `0x0000AF1E`)
- **Transmit band plan** at `0x000006F0` (clipped to the receive plan)

```mermaid
flowchart LR
  W["Destination word 0xAF1A-0xAF1D"] --> IDX["region_index_from_word (0xFFF9C0C8) -> 0xAF78"]
  IDX --> RXRAW["Raw RX table 0xFFF850E4[r]"]
  IDX --> TXRAW["Raw TX table 0xFFF85110[r]"]
  W --> RXEXP["rx_band_plan_expand (0xFFF29644)"]
  RXRAW --> RXEXP
  RXEXP --> RXRAM["RAM 0x066C (+ count 0xAF1E)"]
  W --> TXEXP["tx_band_plan_expand (0xFFF2975F)"]
  TXRAW --> TXEXP
  TXEXP --> CLIP["tx_band_plan_clip_to_rx (0xFFF29901)"]
  RXRAM --> CLIP
  CLIP --> TXRAM["RAM 0x06F0"]
  TXRAM --> USER["User Band Edges 0xC1C0 (30 pairs)"]
```

### Expansion Rules

1. **Segment filtering (before widening):**
   - **50 MHz gate (`AF1A b7`):** Any entry with `30,000,000 <= low_hz <= 74,799,999` (`0x01C9C380..0x04755B7F`) is dropped when `AF1A b7 == 0`.
   - **60 m gate (`AF1B b1`):** Any entry with `low_hz == 5,255,000` (`0x00502F58`) is dropped when `AF1B b1 == 1`.
   - **68 MHz (`0x040D9900`) entry:**
     - Always dropped in `rx_band_plan_expand` (`0xFFF29644`). (Wide RX regions already cover `30–74.799999 MHz` via another row; restricted RX regions 6 & 7 exclude 68–74.8 MHz.)
     - Dropped in `tx_band_plan_expand` (`0xFFF2975F`) **unless `tx_opt == 1`**. This is why raw TX tables for regions 0, 1, 3, 6, 7, 8, 9, 10 include `(68.0, 74.799999)` yet never transmit on 4 m under `tx_opt == 3`, whereas Regions 2 (`70.0–70.5`), 4 (`70.0–70.5`), and 5 (`70.15–70.20`) start at 70 MHz and survive under `tx_opt == 3`.
2. **Widening windows (strict interior check `w_lo < edge < w_hi`):**

| Table / Condition | ROM Address | Widening Windows (MHz) |
|---|---|---|
| RX wide (`AF1A b1 == 0`) | `0xFFF8513C` | `0.030000–29.999999`, `30.000000–74.799999`, `74.800000–199.999999` |
| RX UHF wide (`AF1B b5 == 0`) | immediate in `0xFFF29644` | `400.000000–470.000000` |
| 40 m extension (`region_allow_40m_extension() == 1`) | `0xFFF8515C` | `7.000000–7.200000` (entry 0; entry 1 is `7.000000–7.300000`, reachable only if arg were `2`) |
| TX option `0` (`AF1A b6 == 1, AF1B b7-6 == 0`) | `0xFFF8516C` + `0xFFF851AC[0]` + `0xFFF851C4[0]` | `0.100000–29.999999`, `30.000000–74.799999`, `74.800000–199.999999`, `400.000000–470.000000` |
| TX option `1` (`AF1A b6 == 1, AF1B b7-6 == 1`) | `0xFFF8517C` + `0xFFF851AC[1]` + `0xFFF851C4[0]` | `1.600000–29.999999`, `30.000000–54.000000`, `68.000000–74.799999`, `118.000000–174.000000`, `400.000000–470.000000` |
| TX option `2` (`AF1A b6 == 1, AF1B b7-6 == 2`) | `0xFFF85194` + `0xFFF851AC[2]` + `0xFFF851C4[1]` | `1.600000–25.999999`, `28.000000–29.999999`, `50.000000–54.000000`, `144.000000–146.000000`, `430.000000–440.000000` |
| TX option `3` (default region-only) | — | No TX widening (only optional 40 m extension `7.0–7.2 MHz` if enabled) |

3. **Merging & clipping:** Contiguous (`prev_hi + 1 == lo`) or overlapping segments are merged (for example, `0.03–29.999999`, `30.0–74.799999`, and `74.8–199.999999` merge into a single `0.030000–199.999999 MHz` RX segment). Finally, `tx_band_plan_clip_to_rx` (`0xFFF29901`) intersects every TX segment against the RX list at `0x066C`.
4. **User Band Edges (`0xC1C0–0xC2AF`):** Holds 30 `{low_hz, high_hz}` pairs initialized from `0x06F0` (`user_band_edges_init` `0xFFF29536`). Validated by `user_band_edges_validate` (`0xFFF29570`: strictly ascending, each pair within a single TX segment of `0x06F0`) and used for TX permission when Band Edge Beep (`0xC2B8`) is set to `3` (`ON (User) & TX Limit`).

---

## Complete RX & TX Frequency Tables for All 11 Regions (`0..10`)

### Raw ROM Table Pointers & Market Summary

| Region | Market (evidence / inference) | RX Table ROM | TX Table ROM | Effective RX (50 MHz on, RX table only) |
|---:|---|---|---|---|
| **0** | Japan (confirmed) | `0xFFF84B1C` (4 rows) | `0xFFF84B64` (14 rows) | `0.030000–146.000000`, `430.000000–440.000000` MHz |
| **1** | USA (confirmed) | `0xFFF84B40` (4 rows) | `0xFFF84BD8` (14 rows) | `0.030000–199.999999`, `400.000000–470.000000` MHz |
| **2** | Europe (EU general) | `0xFFF84B40` (4 rows) | `0xFFF84C4C` (14 rows) | `0.030000–199.999999`, `400.000000–470.000000` MHz |
| **3** | UK (inferred) | `0xFFF84B40` (4 rows) | `0xFFF84CC0` (14 rows) | `0.030000–199.999999`, `400.000000–470.000000` MHz |
| **4** | Italy (inferred) | `0xFFF84B40` (4 rows) | `0xFFF84D34` (15 rows) | `0.030000–199.999999`, `400.000000–470.000000` MHz |
| **5** | Spain (inferred) | `0xFFF84B40` (4 rows) | `0xFFF84DB0` (14 rows) | `0.030000–199.999999`, `400.000000–470.000000` MHz |
| **6** | Taiwan (inferred) | `0xFFF84E24` (16 rows) | `0xFFF84E24` (16 rows) | Amateur bands only (identical to TX table, 14 segs w/o 60 m & 68 MHz) |
| **7** | Korea (inferred) | `0xFFF84EA8` (15 rows) | `0xFFF84EA8` (15 rows) | Amateur bands only (identical to TX table, 13 segs w/o 60 m & 68 MHz) |
| **8** | Australia / Region-8 (inferred) | `0xFFF84B40` (4 rows) | `0xFFF84F24` (14 rows) | `0.030000–199.999999`, `400.000000–470.000000` MHz |
| **9** | France (inferred) | `0xFFF84B40` (4 rows) | `0xFFF84F98` (14 rows) | `0.030000–199.999999`, `400.000000–470.000000` MHz |
| **10** | Export / USA-variant | `0xFFF84B40` (4 rows) | `0xFFF8500C` (14 rows) | `0.030000–199.999999`, `400.000000–470.000000` MHz |

*(Note: When `AF1A b7 == 0`, the `30.000000–74.799999 MHz` raw RX row is omitted, splitting general-coverage RX into `0.030–29.999999`, `74.800–146.000` (Region 0) or `74.800–199.999999` (others), and UHF.)*

### Exact Per-Region Raw TX Band Edges (MHz)

All 11 raw TX tables share the following common HF segments (and all include `(5.255000, 5.405000)` controlled by `AF1B b1`):
- **20 m:** `14.000000–14.350000`
- **17 m:** `18.068000–18.168000`
- **15 m:** `21.000000–21.450000`
- **12 m:** `24.890000–24.990000`
- **10 m:** `28.000000–29.700000`

The region-differentiating bands (exact MHz from `0xFFF85110[r]`, before filtering `5.255–5.405` and `68.0–74.799999`) are:

| Region | 160 m | 80 m | 40 m (raw -> +ext) | 30 m | 6 m | 4 m (raw; active if `tx_opt==3`?) | 2 m | 70 cm |
|---:|---|---|---|---|---|---|---|---|
| **0** (JP) | `1.800–1.999999` | `3.500–3.999999` | `7.000–7.300` | `10.100–10.150` | `50.000–54.000` | `68.0–74.799999` (no) | `144.000–146.000` | `430.000–440.000` |
| **1** (US) | `1.800–1.999999` | `3.500–3.999999` | `7.000–7.300` | `10.100–10.150` | `50.000–54.000` | `68.0–74.799999` (no) | `144.000–148.000` | `430.000–450.000` |
| **2** (EU) | `1.810–1.999999` | `3.500–3.800` | `7.000–7.100` (-> `7.200`) | `10.100–10.150` | `50.000–52.000` | `70.000–70.500` (**yes**) | `144.000–146.000` | `430.000–440.000` |
| **3** (UK) | `1.810–1.999999` | `3.500–3.800` | `7.000–7.200` | `10.100–10.150` | `50.000–52.000` | `68.0–74.799999` (no) | `144.000–146.000` | `430.000–440.000` |
| **4** (IT) | `1.830–1.850` | `3.500–3.800` | `7.000–7.200` | `10.100–10.150` | `50.000–51.000` | `70.000–70.500` (**yes**) | `144.000–146.000` | `430.0–434.0`, `435.0–438.0` |
| **5** (ES) | `1.830–1.850` | `3.500–3.800` | `7.000–7.200` | `10.100–10.150` | `50.000–52.000` | `70.150–70.200` (**yes**) | `144.000–146.000` | `430.000–440.000` |
| **6** (TW) | `1.800–1.900` | `3.500–3.5125`, `3.550–3.5625` | `7.000–7.100` (-> `7.200`) | `10.130–10.150` | `50.000–50.0125`, `50.110–50.1225` | `68.0–74.799999` (no) | `144.000–146.000` | `430.000–432.000` |
| **7** (KR) | `1.800–1.825` | `3.500–3.550`, `3.790–3.800` | `7.000–7.200` | `10.100–10.150` | `50.000–54.000` | `68.0–74.799999` (no) | `144.000–146.000` | `430.000–440.000` |
| **8** (AU) | `1.800–1.999999` | `3.500–3.900` | `7.000–7.100` (-> `7.200`) | `10.100–10.150` | `50.000–54.000` | `68.0–74.799999` (no) | `144.000–148.000` | `430.000–440.000` |
| **9** (FR) | `1.810–1.850` | `3.500–3.800` | `7.000–7.200` | `10.100–10.150` | `50.200–51.200` | `68.0–74.799999` (no) | `144.000–146.000` | `430.000–440.000` |
| **10** (EXP) | `1.800–1.999999` | `3.500–3.999999` | `7.000–7.300` | `10.100–10.150` | `50.000–54.000` | `68.0–74.799999` (no) | `144.000–148.000` | `430.000–450.000` |

**70 MHz Capability Rule (`region_has_70mhz` `0xFFF29BAE`):**
Returns `1` when `AF1A b7 == 1` **and** either (`region in {2, 4, 5}`) or (`region_tx_option() < 2`), **except** forced back to `0` if `region in {6, 7}` and `AF1A b1 == 1` (restricted RX). Gates menu item `0x09` (`TX Delay 70M`), power/TX-delay band group 2 (`0xFFF3F726`/`0xFFF3F752`), and SWR band slot 12 (`0xFFF3E8BD`).

---

## Regional Configuration Tables & Feature Gates

### Per-Region Profile Matrix

| Region | Hide GENE (`0xFFF9C213`)* | Band-Stack Variants (`0xFFF9C214`) | Step Profile (`0xFFF9C260`) | FM / DV Step | Offsets HF / VHF / UHF / 1.2G (MHz) | Call Ch (144 / 430 MHz) | CSV Sep / Date (`0xFFF9C955`) | Special Region Gates |
|---:|:---:|---|:---:|---|---|---|---|---|
| **0** | 0 | `[0,0,0,0,0,0]` | `3` | 20 / 10 kHz | `0.1 / 0 / 5.0 / 20.0` | `145.000 / 433.000` | `, .` / `YYYY/MM/DD` | `region_is_japan()`: JP UI, UTC+9 (`0xC338=108`), defaults `0x79/7A/96/BA=1` |
| **1** | 0 | `[0,0,0,0,0,0]` | `1` | 25 / 25 kHz | `0.5 / 0.6 / 5.0 / 12.0` | `146.520 / 446.000` | `, .` / `MM/DD/YYYY` | `region_is_usa()`: Weather band + WX Alert (`0x100`), imperial units (`0xC34E/F=1`) |
| **2** | 0 | `[0,0,0,0,0,1]` | `2` | 25 / 25 kHz | `0.5 / 0.6 / 7.6 / 28.0` | `145.000 / 435.000` | `; ,` / `DD/MM/YYYY` | 70 MHz enabled (`70.0–70.5`), GENE slot 1 = `70.100 FM` |
| **3** | 0 | `[0,0,0,0,0,0]` | `2` | 25 / 25 kHz | `0.5 / 0.6 / 1.6 / 28.0` | `145.000 / 435.000` | `; ,` / `DD/MM/YYYY` | UHF 1.6 MHz shift |
| **4** | 0 | `[2,0,0,2,0,1]` | `2` | 25 / 25 kHz | `0.5 / 0.6 / 7.6 / 28.0` | `145.000 / 435.000` | `; ,` / `DD/MM/YYYY` | 70 MHz enabled (`70.0–70.5`), 160 m/6 m/GENE overrides |
| **5** | 0 | `[2,0,0,0,0,1]` | `2` | 25 / 25 kHz | `0.5 / 0.6 / 7.6 / 28.0` | `145.500 / 433.500` | `; ,` / `DD/MM/YYYY` | 70 MHz enabled (`70.15–70.20`), 160 m/GENE overrides |
| **6** | **1** | `[1,2,1,3,1,0]` | `0` | 20 / 20 kHz | `0 / 0 / 0 / 0` | `145.000 / 430.000` | `, .` / `YYYY/MM/DD` | GENE hidden when RX restricted; 5 band-stack overrides |
| **7** | **1** | `[1,1,0,1,0,0]` | `0` | 20 / 20 kHz | `0.5 / 0.6 / 5.0 / 20.0` | `145.000 / 433.000` | `, .` / `YYYY/MM/DD` | GENE hidden when RX restricted; 3 band-stack overrides |
| **8** | 0 | `[0,0,0,0,0,0]` | `0` | 20 / 20 kHz | `0.5 / 0.6 / 5.0 / 20.0` | `145.000 / 433.000` | `, .` / `YYYY/MM/DD` | — |
| **9** | 0 | `[1,0,0,1,0,0]` | `2` | 25 / 25 kHz | `0.5 / 0.6 / 1.6 / 28.0` | `145.000 / 435.000` | `; ,` / `DD/MM/YYYY` | UHF 1.6 MHz shift; 160 m/6 m overrides |
| **10** | 0 | `[0,0,0,0,0,0]` | `1` | 25 / 25 kHz | `0.5 / 0.6 / 5.0 / 12.0` | `146.520 / 446.000` | `, .` / `MM/DD/YYYY` | Identical tables to Region 1, but `region_is_usa()` is **false** (no WX band / metric defaults) |

*\*`region_forbid_general_band` (`0xFFF29B28`) returns `0xFFF9C213[r*7]` only when **both** `AF1A b1 == 1` and `AF1B b5 == 1` (RX restricted); otherwise it returns `0` and band 12 (`GENE`) stays visible.*

### Band-Stack Base (`0xFFF976D0`) & Regional Overrides (`0xFFF7D378`)

Base table `0xFFF976D0` holds 13 bands x 3 slots x 36 bytes (`offset_type` from `0xFFF98084` = `[0,0,0,0,0,0,0,0,0,0,1,2,0]`):

| Band | Name | Base Slot 1 | Base Slot 2 | Base Slot 3 | Override Table (`0xFFF7D378`) |
|---:|---|---|---|---|---|
| 0 | `1.9M` | 1.900 CW | 1.910 CW | 1.915 CW | `0xFFF97C4C`: v1 = `1.810/1.815/1.820 CW`; v2 = `1.835/1.840/1.845 CW` |
| 1 | `3.5M` | 3.550 LSB | 3.560 LSB | 3.580 LSB | `0xFFF97D24`: v1 = `3.510/3.520/3.530 LSB`; v2 = `3.510/3.550/3.560 LSB` |
| 2 | `7M` | 7.050 LSB | 7.060 LSB | 7.020 CW | — |
| 3 | `10M` | 10.120 CW | 10.130 CW | 10.140 CW | `0xFFF97DFC`: v1 = `10.130/10.140/10.150 CW` |
| 4 | `14M` | 14.100 USB | 14.200 USB | 14.050 CW | — |
| 5 | `18M` | 18.100 USB | 18.130 USB | 18.150 USB | — |
| 6 | `21M` | 21.200 USB | 21.300 USB | 21.050 CW | — |
| 7 | `24M` | 24.950 USB | 24.980 USB | 24.900 CW | — |
| 8 | `28M` | 28.500 USB | 29.500 USB | 28.100 CW | — |
| 9 | `50M` | 50.100 USB | 50.200 USB | 51.000 FM | `0xFFF97E68`: v1 = `50.30/50.40 USB, 51.00 FM`; v2 = `50.10/50.12/50.14 USB`; v3 = `50.11/50.12 USB, 50.01 CW` |
| 10 | `144M` | 145.000 FM | 145.100 FM | 145.200 FM | — |
| 11 | `430M` | 433.000 FM | 433.100 FM | 433.200 FM | `0xFFF97FAC`: v1 = `430.100/430.200/430.300 FM` |
| 12 | `GENE` | 15.000 USB | 15.100 USB | 15.200 USB | `0xFFF98018`: v1 = `70.100 FM, 15.000 USB, 15.100 USB` |

### Default Tuning Steps (`0xFFF98454`, `0xFFF9845B`, `0xFFF9C260`)

`default_tuning_step` (`0xFFF0FB06`) returns a programmed-step index (`0..10`, selecting row `index + 2` of `0xFFF9841C` into `0xFFF7DE14`):
- **SSB (`0`), CW (`1`), RTTY (`2`), AM (`3`):** `0xFFF98454[0..3] = 1` -> **1 kHz**
- **WFM (`6`):** `0xFFF98454[6] = 8` -> **25 kHz**
- **FM (`4`) and DV (`5`):** Uses `prof = 0xFFF9C260[region]` (`[3,1,2,2,2,2,0,0,0,2,1]`) into `0xFFF9845B = [7, 8, 8, 7]`:
  - `prof 0` (Regions 6, 7, 8): FM = `7` (**20 kHz**), DV = `7` (**20 kHz**)
  - `prof 1, 2` (Regions 1, 2, 3, 4, 5, 9, 10): FM = `8` (**25 kHz**), DV = `8` (**25 kHz**)
  - `prof 3` (Region 0 Japan): FM = `7` (**20 kHz**), DV = hardcoded `5` (**10 kHz**)

### CTCSS 50 vs 51 Tones (`0xFFF885F6`) & Weather Band (`0xFFF87614`)

- **CTCSS (`tone_index_max` `0xFFF0E601`):** Table `0xFFF885F6` holds 51 tones (in 0.1 Hz): indices `0..49` are the 50 standard EIA tones (`67.0` through `254.1 Hz`, default index `8 = 88.5 Hz` via `0xFFF29C00`), and index `50` (`0x32`) is **`150.0 Hz`**. When `AF1C b5 == 1` (`region_ctcss_50_only`), max index is capped at `0x31` (50 tones); when `AF1C b5 == 0`, all 51 tones (`0..50`) are available (DTCS max is always `0x67` = 104 codes).
- **Weather Band (`region_is_usa()` = Region 1 only):** 10 NOAA WX channels at `0xFFF87614` (`WX-01..WX-10`): `162.550`, `162.400`, `162.475`, `162.425`, `162.450`, `162.500`, `162.525`, `161.650`, `161.775`, `163.275 MHz`. Gated by `region_is_usa()` (`0xFFF29B8A`) in CI-V (`0xFFF08C88`, `0xFFF0911D`), quick menus (`0xFFF3799D`), clone validation (`0xFFF0D598`), and set item `0x100` (`0xBF36` WX Alert).
- **Auto Repeater Sub-Bands (`0xFFF05499`):** Active when `AF1C b0 == 1`.
  - `AF1D b7 == 0` (`0xFFF974A3`, USA 3-choice): 6 m `51.62–51.999999`, `52.50–52.999999`, `53.50–53.999999` (all `DUP-`); 2 m `145.20–145.499999` (`DUP-`), `146.61–146.999999` (`DUP-`), `147.00–147.399999` (`DUP+`); 70 cm `442.00–444.999999` (`DUP+`), `447.00–449.999999` (`DUP-`).
  - `AF1D b7 == 1` (`0xFFF9750F`, Japan 2-choice): 70 cm `439.000–440.000 MHz` (`DUP-`) only.

---

## End-to-End TX-Inhibit Decision Logic (Main CPU & Sub CPU)

Transmit eligibility is enforced across **two independent processors** (Main CPU software + port gating, and Sub CPU hardware TX-line gating).

```mermaid
flowchart TD
  REQ["TX Request Collector (0xFFF41339 -> 0xDA7A)"] --> BLK["tx_blocked (0xFFF0E697)"]
  BLK -->|"PTT lock 0xC2C0, WX mode 0xBF34, TOT 0xDA87==2, DV 10-min 0xE9E6 b7"| DENY1["Refuse PTT"]
  BLK --> NP["tx_not_possible (0xFFF0E62F)"]
  NP -->|"Blank ch, 0xD5AA b5, WFM (mode 9), WX mode, bad duplex 0xD5AF, AM on >=74.8 MHz"| DENY1
  NP --> TF["tx_freq_forbidden (0xFFF0E5D5)"]
  TF -->|"Outside 0x06F0 (or 0xC1C0 if 0xC2B8==3) AND not 4630 kHz (0xC0D0 b3)"| DENY1
  TF -->|"Allowed"| SEQ["tx_sequencer (0xFFF4184B) -> 0xDA85"]
  SEQ -->|"Masks b4/b2/b1 if 0xB1C9, 0.8s startup 0xB1CB b7, or 9600bps DATA overload"| HW["Main CPU PH3 (TX on) + Sub CPU TX flag bit 0"]
  HW --> SUB["Sub CPU tx_gate_task (0x5BE2) & tx_lines_update (0x5B6C)"]
  SUB -->|"Requires P12 high + TX flag + freq received + mode != WFM + synth init"| PINS["Raise P13 (TX on) + P15/P16/P17 (band TX)"]
```

### Main CPU Gates

1. **Frequency & User-Edge Check (`tx_freq_forbidden` `0xFFF0E5D5`):**
   - Calls `tx_band_of_freq(tx_freq, 0xC2B8 == 3)` (`0xFFF0E548`), checking built-in clipped TX table `0x06F0` (or user edges `0xC1C0` when Band Edge Beep = `3`).
   - If bit 7 is set (outside band), checks `not_emergency_channel(tx_freq)` (`0xFFF0E5BE`): permits **`4,630,000 Hz`** (`0x0046A5F0`) only when `0xC0D0 b3` is set (toggled via TUNER at power-on when `AF1C b4 == 1`).
2. **Transmit Side Validity (`tx_not_possible` `0xFFF0E62F`):** Refuses TX if any of the following hold:
   - Blank channel (`is_blank_channel_tx` `0xFFF3F694`, `0xD3BE b7`)
   - `0xD5AA b5` set
   - Transmit mode is **WFM** (`(0xD5F9 & 0x0F) == 9`)
   - Weather channel mode active (`0xFFF435AA`, `0xBF34`)
   - Duplex TX frequency out of receive range (`0xD5AF != 0`)
   - `tx_freq_forbidden(tx_freq) != 0`
   - Transmit mode is **AM** (`6`) on VHF or UHF (`freq_to_offset_type(tx_freq)` in `{1, 2}`, i.e. `>= 74.8 MHz`)
3. **Operating-Condition Block (`tx_blocked` `0xFFF0E697`):** Adds PTT Lock (`0xC2C0 != 0`), Time-Out Timer expired (`0xDA87 == 2`), and DV 10-minute repeater timeout (`0xE9E6 b7`).
4. **Hardware Inhibit & Sequencer Masking (`0xFFF35D9B`, `tx_sequencer` `0xFFF4184B`, `band_relay_update` `0xFFF41ED8`):**
   - `0xFFF35D9B` sets `0xB1C9 = 1` (inhibit) when blank, scope-sweep out-of-range, or transmitting (outside service mode `0xD5B7 == 0`) while `tx_not_possible() != 0`.
   - `tx_sequencer` strips hardware output bits `b4` (TX hardware), `b2` (DSP envelope), and `b1` from `0xDA85` whenever `0xB1C9 != 0`, during the first 800 ms power-up (`0xB1CB b7` in LSB/USB/AM), or during 9600 bps DATA overload (`0xFFF41DD8`).
   - `band_relay_update` drives Main CPU `PH3` high only when `0xDA85 b4 == 1` and `b6 == 0`, and switches RX path relays `PC2` + `PC3`/`PC4`/`PC5` (from `0xFFF873D0` byte `+4`) only in state 0 (`b6 == 1`).

### Sub CPU Hardware TX-Line Gating (`0x54BE`, `0x5B6C`, `0x5BE2`)

Even after the Main CPU asserts `P12` (hardware TX request input on the Sub CPU) and sets TX flag bit 0 in the clocked-serial parameter frame (`0xFFE1D6 b7`), the Sub CPU independently enforces:
- `tx_gate_task` (`0x5BE2`) sets `0xFFE12A b7` (TX active) **only** if all 4 hold: `P12` high (`0xFFFFE0 b2`), TX flag set (`0xFFE1D6 b7`), at least one frequency received since boot (`0xFFE1D6 b4 == 0`), and mode `!= 9` (not WFM).
- `tx_lines_update` (`0x5B6C`) drives Port 1 outputs **only** when `0xFFE2AA != 0` (synthesizer initialized) and `0xFFE12A b7 == 1`: raises `P13` (TX on, bit 3) plus exactly one band TX line from `0x61EC` byte `+7`:
  - Class `0` (`< 74.8 MHz`, HF / 50 / 70 MHz): **`P15`** (`0x28`)
  - Class `1` (`74.8 – < 400 MHz`, VHF): **`P16`** (`0x48`)
  - Class `2` (`>= 400 MHz`, UHF): **`P17`** (`0x88`)
- **Safe retune interlock (`apply_tuning_parameters` `0x54BE`):** If tuning data arrives while `0xFFE12A b7` is active and would make TX illegal (TX flag gone, no frequency, or WFM), the Sub CPU refuses to retune the DDS/VCO until `0xFFE1D6 b5` drops the TX lines first on the next loop pass.

---

## Main CPU Band Segments (`0xFFF873D0`) & Sub CPU Synthesizer Plan (`0x61EC`)

### Main CPU 29-Row Band Segment Table (`0xFFF873D0`, 16 bytes/row)

`freq_to_segment` (`0xFFF3F4A2`) maps any frequency in Hz to segment `0..28`. Power/TX-delay groups (`0xFFF3F726` / `0xFFF3F752`): `0` = HF (`0..17`), `1` = 50 MHz (`18..21`, plus `22` if no 70 MHz), `2` = 70 MHz (`22` when `region_has_70mhz()`), `3` = 144 MHz (`23..27`), `4` = 430 MHz (`28`).

| Seg | Lower Edge (Hz) | Lower Edge (MHz) | RX Path Pin (`+4`) | SWR Slot (`+12`) | Offset Type | Power/Delay Group (no 70M / w/ 70M) |
|---:|---:|---:|---|---:|:---:|:---:|
| 0 | 30,000 | 0.030000 | PC3 (HF/50/70) | 0 | 0 (HF) | 0 / 0 |
| 1 | 1,600,000 | 1.600000 | PC3 | 1 | 0 | 0 / 0 |
| 2 | 2,000,000 | 2.000000 | PC3 | 2 | 0 | 0 / 0 |
| 3 | 3,400,000 | 3.400000 | PC3 | 2 | 0 | 0 / 0 |
| 4 | 4,000,000 | 4.000000 | PC3 | 2 | 0 | 0 / 0 |
| 5 | 6,000,000 | 6.000000 | PC3 | 3 | 0 | 0 / 0 |
| 6 | 6,900,000 | 6.900000 | PC3 | 3 | 0 | 0 / 0 |
| 7 | 7,300,001 | 7.300001 | PC3 | 3 | 0 | 0 / 0 |
| 8 | 8,000,000 | 8.000000 | PC3 | 4 | 0 | 0 / 0 |
| 9 | 11,000,000 | 11.000000 | PC3 | 5 | 0 | 0 / 0 |
| 10 | 13,900,000 | 13.900000 | PC3 | 5 | 0 | 0 / 0 |
| 11 | 14,350,001 | 14.350001 | PC3 | 5 | 0 | 0 / 0 |
| 12 | 15,000,000 | 15.000000 | PC3 | 6 | 0 | 0 / 0 |
| 13 | 20,000,000 | 20.000000 | PC3 | 7 | 0 | 0 / 0 |
| 14 | 20,900,000 | 20.900000 | PC3 | 7 | 0 | 0 / 0 |
| 15 | 21,450,001 | 21.450001 | PC3 | 7 | 0 | 0 / 0 |
| 16 | 22,000,000 | 22.000000 | PC3 | 8 | 0 | 0 / 0 |
| 17 | 26,000,000 | 26.000000 | PC3 | 9 | 0 | 0 / 0 |
| 18 | 30,000,000 | 30.000000 | PC3 | 10 | 0 | 1 / 1 |
| 19 | 33,000,000 | 33.000000 | PC3 | 10 | 0 | 1 / 1 |
| 20 | 40,000,000 | 40.000000 | PC3 | 10 | 0 | 1 / 1 |
| 21 | 45,000,000 | 45.000000 | PC3 | 11 | 0 | 1 / 1 |
| 22 | 60,000,000 | 60.000000 | PC3 | 12 | 0 | 1 / **2** |
| 23 | 74,800,000 | 74.800000 | PC4 (VHF) | 13 | 1 (VHF) | 3 / 3 |
| 24 | 108,000,000 | 108.000000 | PC4 | 13 | 1 | 3 / 3 |
| 25 | 129,000,000 | 129.000000 | PC4 | 14 | 1 | 3 / 3 |
| 26 | 144,000,000 | 144.000000 | PC4 | 15 | 1 | 3 / 3 |
| 27 | 148,000,001 | 148.000001 | PC4 | 16 | 1 | 3 / 3 |
| 28 | 400,000,000 | 400.000000 | PC5 (UHF) | 17 | 2 (UHF) | 4 / 4 |

### Sub CPU 1st/2nd/3rd LO Frequency Plan & VCO/Divider Table (`0x000061EC`)

| Stage | Normal Modes (LSB/USB/CW/RTTY/AM/FM/DV) | WFM (Mode 9) | Notes |
|---|---|---|---|
| **1st IF** | `124.487 MHz` | `134.732 MHz` | High-side injection: `LO1 = f + IF1 + modeOffset + RIT - shift` |
| **1st LO DDS** | AD995x (`f_clk = 372.096 MHz`), `FTW = round((LO1 / N) * 2^32 / 372,096,000)` | Same (band chosen at `f + 10.245 MHz`) | `N = 2` (`< 30 MHz`), `N = 4` (`30..400 MHz`), `N = 8` (`>= 400 MHz`); ASF `0x2900` (`<13.9`), `0x3C00` (`13.9–15`), `0x1600` (`15–30`), `0x3C00` (`>=30 MHz`) |
| **2nd LO** | `124.032 MHz` (= `372.096 / 3`, fixed) | `124.032 MHz` | `124.487 - 0.455 = 134.732 - 10.7 = 124.032 MHz` |
| **2nd IF** | `455 kHz` | `10.7 MHz` | WFM demodulated at 10.7 MHz |
| **3rd LO DDS** | AD9833 (`f_clk = 10.336 MHz = 372.096 / 36`), nominal `419 kHz` | Asleep (control bit 6) | `FTW28 = round(LO3 * 2^28 / 10,336,000)`, phase-continuous register toggle |
| **3rd IF (IF DSP)** | `36 kHz` (`455 - 419 kHz`) | — | Sampled by IF DSP |

**Sub CPU VCO, Divider & TX-Band Table (`0x000061EC`, 9 rows x 8 bytes, `freq_to_band_index` `0x4462`):**

| Row | Lower Edge (Hz) | Range (MHz) | VCO Pin (`P5x`) | `P20` | `P23` | `P24` | `P67` | LO1 Divider `N` | TX Class (`+7`) | Sub CPU TX Pin |
|---:|---:|---|:---:|:---:|:---:|:---:|:---:|:---:|:---:|---|
| 0 | 30,000 | `0.030 – < 15.000` | `P50` (`0x01`) | 0 | 1 | 1 | 0 | 2 | 0 | `P15` (HF/50/70) |
| 1 | 15,000,000 | `15.000 – < 30.000` | `P51` (`0x02`) | 0 | 1 | 1 | 0 | 2 | 0 | `P15` |
| 2 | 30,000,000 | `30.000 – < 60.000` | `P51` (`0x02`) | 1 | 0 | 1 | 1 | 4 | 0 | `P15` |
| 3 | 60,000,000 | `60.000 – < 74.800` | `P52` (`0x04`) | 1 | 0 | 1 | 1 | 4 | 0 | `P15` |
| 4 | 74,800,000 | `74.800 – < 108.000` | `P52` (`0x04`) | 1 | 0 | 1 | 1 | 4 | 1 | `P16` (VHF) |
| 5 | 108,000,000 | `108.000 – < 115.513` | `P52` (`0x04`) | 0 | 1 | 1 | 1 | 4 | 1 | `P16` |
| 6 | 115,513,000 | `115.513 – < 148.000001` | `P53` (`0x08`) | 0 | 1 | 1 | 1 | 4 | 1 | `P16` |
| 7 | 148,000,001 | `148.000001 – < 400.000` | `P54` (`0x10`) | 0 | 1 | 1 | 1 | 4 | 1 | `P16` |
| 8 | 400,000,000 | `>= 400.000` | `P55` (`0x20`) | 0 | 1 | 0 | 1 | 8 | 2 | `P17` (UHF) |
