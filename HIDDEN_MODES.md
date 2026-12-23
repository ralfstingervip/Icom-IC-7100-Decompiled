# ICOM IC-7100 Hidden Screens, Modes, Service Tests & Key Combinations

> **Authoritative Firmware-Verified Reference**  
> **Verified Against Disassembled Firmware Images:**  
> - **Main CPU (`RX610`, Big-Endian):** `04_main_fw.bin` (`v1.11-E00`, internal tag `SX3393 V4.12-E00`) & `01_main_loader.bin` (`ICOM3393M`)  
> - **Controller CPU (`STM32F101VF`, Thumb-2):** `05_controller_fw.bin` (`v1.10-000`, internal tag `3.31-000`, 578 functions) & `02_controller_loader.bin` (`ICOM3393F`)  
> - **Sub CPU (`H8S/20102`):** `06_sub_fw.bin` (`v1.00-E00`, internal tag `3.41-E00`) & `03_sub_loader.bin` (`ICOM3393S`)  
> - **IF DSP (`TMS320C6745`):** `08_if_dsp_fw.bin` (`v3.06-0`)  
> - **DV DSP (`TMS320C5517`-class):** `07_dv_dsp_fw.bin` (`v1.00-000`)  
> - **Controller–Main Interconnect:** `38,400 bps (8N1)` framed serial (`FE <off> <data> FD`; Main `SCI1` `link_init` `0xFFF24577` <-> Controller `USART3` `usart3_init_38400` `0x08001BDC`)

---

## 1. Quick-Reference Cheat Sheet

> **Power-State Rule (`0xD613`):** Almost all Main CPU power-on combos require **waking from standby** (`0xD613 == 1` — DC power already connected, radio turned OFF via `[POWER]`, then turned ON via `[POWER]`). Only **Firmware Update / Version Display** (`AUTOTUNE/RX>CS + DR + XFC + POWER`) and Controller local combos work on both cold DC power-up and standby wake.  
> **Controller Factory Test Rule:** Modes 5–8 on the Controller stop sending serial keep-alives. On an assembled radio, set **`[SET] -> Function -> P-OFF (With No Controller) = OFF`** (`0xC431 = 0`) beforehand or the Main CPU will cut power after ~220 ms.

| # | Mode / Feature | CPU | Physical Button Combo / Trigger | Extra Prerequisite | Safety | Status |
|---:|---|---|---|---|---|---|
| 1 | **Controller Factory Test (Full, Steps 0–55)** | Controller | `CLEAR` + `NOTCH` + `POWER` *(exact keys only)* | `P-OFF (With No Controller) = OFF` (or standalone 8V bench power) | **Caution** | Undocumented |
| 2 | **Controller Factory Test: Knobs & Dial (Step 17)** | Controller | `CLEAR` + `NOTCH` + `NB` + `POWER` *(exact)* | `P-OFF (With No Controller) = OFF` (or standalone) | **Caution** | Undocumented |
| 3 | **Controller Factory Test: LCD & PWM (Step 32)** | Controller | `CLEAR` + `NOTCH` + `P.AMP/ATT` + `POWER` *(exact)* | `P-OFF (With No Controller) = OFF` (or standalone) | **Caution** | Undocumented |
| 4 | **Controller Factory Test: Audio & Mic (Step 42)** | Controller | `CLEAR` + `NOTCH` + `MENU` + `POWER` *(exact)* | `P-OFF (With No Controller) = OFF` (or standalone) | **Caution** | Undocumented |
| 5 | **Standalone Power-On Touch Calibration** | Controller | `MIC/RF PWR` + `QUICK` + `POWER` *(exact)* | Knobs NOT simultaneously in Mode-1 window (`AF 0x20..0x40` & `RF/SQL 0xC0..0xE0`) | **Caution** | Service Manual |
| 6 | **Runtime Touch Calibration (Cancellable)** | Ctrl + Main | `[SET]` -> `Display` -> `Touch Screen Calibration` | Any front-panel button cancels cleanly (`0xFFF8C27A`) | **Caution** | User Manual |
| 7 | **Controller Copyright Serial Beacon** | Controller | `MPAD` + `XFC` + `DR` + `QUICK` + `POWER` *(exact)* | `AF` knob `0x20..0x40` (~12–25% CW) **AND** `RF/SQL` knob `0xC0..0xE0` (~75–88% CW) | **Safe** | Undocumented |
| 8 | **Controller STM32 Bootloader & RAM Loader** | Controller | `AUTOTUNE/RX>CS` + `DR` + `XFC` + `POWER` (Main bridge), Main `map[0]=1`, or blank flash | PC updater on `SCI2` (`38,400 8N1`) or erased `0x080BF7FC` | **Destructive** | Service Manual |
| 9 | **Controller Service/Update Display Backends** | Controller | Main CPU serial commands (`map[7]=2`, Panel `0x04`, Page `0x1D`) | Driven by Main CPU over USART3 | **Safe** | Undocumented |
| 10 | **Dormant Controller Command `0xF8`** | Controller | `FE F8 FD` on USART3 RX (`PB11`, `38,400 8N1`) | Sets unread flag `0x20001F8C b7` (no-op in v1.10-000) | **Safe** | Undocumented |
| 11 | **All Reset (Full Factory EEPROM Reset)** | Main | `SPEECH/LOCK` + `MPAD` + `SET` + `POWER` *(or CI-V `1A D0`)* | Standby wake (`0xD613 == 1`) | **Destructive** | User Manual |
| 12 | **Auto Repeater Set (Rebuild from Bank 0)** | Main | `SPEECH/LOCK` + `P.AMP/ATT` + `POWER` | Standby wake + Region `0xAF1C b0 == 1` + **Dial Lock or Panel Lock ON** | **Caution** | User Manual (Obscure) |
| 13 | **Emergency Mode (4.630 MHz CW)** | Main | `TUNER/CALL` + `POWER` *(or CI-V `1A D1 00/01`)* | Standby wake + Region diode `0xAF1C b4 == 1` (JP/AK) | **Caution** | User Manual (Obscure) |
| 14 | **Factory Adjustment / Alignment Mode** | Main + DSP | `SPEED/PITCH` + `MIC/RF PWR` + `POWER` *(or CI-V `1A E0 "SX-3393 Adjust"`)* | Standby wake + **CI-V REMOTE jack shorted to GND** (`PORT1.2` LOW); no jig needed via CI-V | **Destructive** | Service Manual |
| 15 | **Adjustment Hidden Diagnostic Screens** | Main | In Adjust top menu: hold `AUTOTUNE/RX>CS` / `SPEECH/LOCK` / `XFC` / `MPAD` | Active in Factory Adjustment top menu (`0x2C10 == 0`) | **Safe** | Undocumented |
| 16 | **Adjustment Manual Trim / Save Modifiers** | Main | In Adjust sub-page: hold `NOTCH` or `NR` + Dial / `SET` | Active in Factory Adjustment sub-page (`0x2C10 != 0`) | **Destructive** | Undocumented |
| 17 | **DV Check Mode (PN9 Test Pattern)** | Main + DV | `MIC/RF PWR` + `DR` + `POWER` *(or CI-V `1A D2 "SX-3393 DV Check"`)* | Standby wake + **CI-V REMOTE GND** (`PORT1.2` LOW) + DV unit present (`0xE9DF`) | **Caution** | Service Manual |
| 18 | **D-STAR Repeater Control Mode** | Main + DV | `NOTCH` + `MPAD` + `XFC` + `POWER` | Standby wake + DV unit present (`0xE9DF`) | **Caution** | Undocumented |
| 19 | **DV Voice Error Display (Live BER)** | Main + DV | `SPEECH/LOCK` + `MIC/RF PWR` + `XFC` + `POWER` | Standby wake + DV unit present (`0xE9DF`) | **Safe** | Undocumented |
| 20 | **Digital Carrier Sense Toggle** | Main + DV | `SET` + `DR` + `POWER` | Standby wake + DV unit present (`0xE9DF`) | **Caution** | Undocumented |
| 21 | **USB Serial Set (Temporary CP2102 Strap)** | Main + Sub | `DR` + `QUICK` + `POWER` | Standby wake (`0xD613 == 1`) | **Caution** | Undocumented |
| 22 | **Main Copyright Easter Egg (`ICOM INC. (C)2013`)** | Main | `MPAD` + `MIC/RF PWR` + `P.AMP/ATT` + `QUICK` + `POWER` *(exact)* | Standby wake + **MY1 Call Sign (`0x187C7`) == `"   THGIRYPOC"`** | **Safe** | Undocumented |
| 23 | **Firmware Update / 5-CPU Version Screen** | Main + All | `AUTOTUNE/RX>CS` + `DR` + `XFC` + `POWER` | Works on **cold boot OR standby wake** (or auto on Ctrl bootloader / WDT) | **Destructive** *(read-only safe without PC updater)* | Undocumented / Service |
| 24 | **Main & Sub Boot ROM Emergency Recovery** | Main + Sub | Automatic on missing `"Icom Inc"` signature (or Sub cmd `FB 02 FE`) | Corrupted app flash; listens on Main `SCI2` (`38,400 8N1`) | **Destructive** | Undocumented |
| 25 | **Serial Clone & Clone Master Mode** | Main | CI-V Clone frame (`E2..E6`) -> Touch `[SEND]` (`0x0123`) | CI-V / USB cable connected | **Caution** | User Manual (Obscure) |
| 26 | **Unreachable Dead ROM Features (`0x5C`, `0x015`, `1A D3`)** | Main | Unreachable in stock `v1.11-E00` | Leftover ROM code (`GPS LOGGER`, `Tuner Preset Clear`, `1A D3`) | **Safe** | Undocumented |
| 27 | **Touch Calibration Abort Escape Hatch** | Main + Ctrl | **Any front-panel button** during runtime Touch Calibration | Runtime Touch Cal active (`0xB1F0 == 2`) | **Safe** | User Manual (Obscure) |
| 28 | **Runtime Long-Press & Touch-Digit Shortcuts** | Main | Hold `RIT`, `CLEAR`, `MPAD`, `METER`, `SPLIT`, `DUP`, `FREQ DIGITS`, `DEFAULT`, etc. | `0.5 s` physical key / `0.8 s` touch during normal operation | **Caution** | User Manual (Obscure) |
| 29 | **HM-151, External 4-Key Keypad & Mic Paddle** | Main + Ctrl | HM-151 `MODE` hold / `F-1`/`F-2`, Ext Keypad `1..4`, Mic `UP`/`DN` | Works even under Panel Lock (`0xFFF8BFDA`); Mic paddle needs `0xC403 != 0` | **Caution** | User Manual (Obscure) |
| 30 | **Sub CPU Hardware Configuration Diode Matrix** | Sub + Main | Main Unit PCB SMD diode matrix (8×4 scanned at boot) | Inspected read-only on Factory Adjust top menu (`0xAF1A..0xAF1D`) | **Destructive** | Undocumented |

---

## 2. Critical Hardware & Firmware Discoveries

1. **`0xB5B6 b6` Is `XFC` — NOT `POWER`:** Earlier reverse-engineering notes misidentified Controller `status[0x0E] b6` (`Ctrl 0x20001E32 b6` / `Main 0xB5B6 b6`) as the `POWER` button. Direct cross-CPU verification against Controller STM32 `PB6` (`keys_portb_poll` `0x08031622`), Factory Test Step 15 (`0x08065420[15] = 0x60` -> `SW 16 PUSH XFC` at `0x08066204`), and Main CPU `xfc_sync` (`0xFFF2433E`) proves **`0xB5B6 b6` is `XFC`**. Physical **`POWER`** is wired straight to Main CPU **`PORT1.0` (`0x0008C041 b0`, IRQ0)** (`power_key_poll` `0xFFF244AA`) and is never seen by the Controller STM32.
2. **Hardware Service Jig Pin Confirmed (`PORT1.2` = CI-V REMOTE Jack):** Main CPU `0x0008C041 b2` (`PORT1.2`) is the **3.5 mm CI-V REMOTE jack RX line** (`civ_baud_measure_isr` `0xFFF0C0E9`). Inserting a 3.5 mm shorting plug pulls `PORT1.2` LOW (`(DAT_0008c041 & 4) == 0`), unlocking front-panel entry to **Factory Adjustment Mode** and **DV Check Mode**. Both modes can also be entered *without any hardware jig* via undocumented CI-V password commands `1A E0 "SX-3393 Adjust"` and `1A D2 "SX-3393 DV Check"`.
3. **Assembled-Radio `P-OFF` Gotcha for Controller Factory Tests (Modes 5–8):** `factory_test_main` (`0x08064C28`) never calls `link_tx_service()`. With the factory-default setting `P-OFF (With No Controller) = ON` (`0xC431 == 1`), Main CPU `link_service` (`0xFFF246FB`) cuts radio power after **~220 ms** (`> 0x36 × 4 ms`) of serial silence. Always set **`[SET] -> Function -> P-OFF (With No Controller) = OFF`** before testing Controller Factory Test modes on an assembled IC-7100.
4. **Controller–Main Link Is `38,400 bps (8N1)`:** Both Main `link_init` (`0xFFF24577`, `sci_set_baud(1, 5, 1)`) and Controller `usart3_init_38400` (`0x08001BDC`) configure `38,400 bps, 8N1` framed serial.
5. **`0xB5B9 b2` (`PD2`) Is the Main Dial Click/Smooth-Detent Switch:** Confirmed via Controller `digital_inputs_poll` (`0x08031650`), Factory Test Step 17 (`KNOB 18 / DIAL CLICK`), and Main `main_dial_dispatch` (`0xFFF0F487` -> `0x8D58 b7` -> `0xB1F3 b7` = Controller `dial_mode_select` `0x08032278`). It is NOT an M-CH push-confirm switch.
6. **Adjustment Screen Shows `C:3.31-000` (Internal Protocol Version):** Holding `SPEECH/LOCK` on the Factory Adjustment top menu calls `format_controller_version` (`0xFFF2824C`) on `0xB1D8..0xB1DD` (Controller `status[0x08..0x0D]` = `03 03 01 00 00 00`), displaying internal protocol/area version **`C:3.31-000`**, whereas the Firmware Update screen (`ctrl_show_versions` `0xFFF05DDC`) reads `0xB1D2..0xB1D7` (application version `1.10-000`).
7. **No Front-Panel Power-On Partial Reset Combo:** `combo_partial_reset_none` (`0xFFF1C302`) unconditionally returns `0`. Partial Reset is available exclusively through `[SET] -> Others -> Reset -> Partial Reset`.
8. **DV Check Mode Firmware Bug (`0xDC63`):** In `dv_link_send_task` (`0xFFF458BE`), the fast-path early-out checks only `0xDC61` and `0xDC62` while omitting `0xDC63` (where DV DSP test command `04 40` is queued), so `04 40` only sends over SPI when piggybacked with a `0xDC61`/`0xDC62` command.
9. **Sub CPU Hardware Configuration Diode Gating:** Sub CPU `scan_config_diodes` (`0x00005CC0`) scans an 8×4 SMD diode matrix on the Main Unit PCB at every boot, gating all 11 regional profiles, wideband RX/TX expansion, 60 m / 4 m / 50 MHz bands, 51st CTCSS tone, Auto Repeater, 1750 Hz burst, and 4.630 MHz Emergency Mode.

---

## 3. Complete Physical Front-Panel Key & Input Reference (37 Inputs)

The Controller STM32 mirrors its 32-byte status block (`0x20001E24..0x20001E43` -> Main `0xB5A8..0xB5C7`) over USART3/SCI1 (`38,400 8N1`).

### 3.1 Status Header Bytes (`status[0x00..0x0D]`)

| Offset | Ctrl RAM | Main RAM | Value / Meaning |
|---:|---|---|---|
| `0x00` | `0x20001E24` | `0xB5A8` | Controller mode: `0`=normal, `1`=copyright beacon, `3`=bootloader (`FE 00 03 FD`), `4`=touch cal, `5..8`=factory test |
| `0x01` | `0x20001E25` | `0xB5A9` | App tag `0x02` (stays `0x00` in bootloader; Main forces update mode if `!= 2`) |
| `0x02..0x07` | `0x20001E26..2B` | `0xB5AA..AF` | `01 01 00 00 00 00` — App version `1.10-000` (copied to `0xB1D2..0xB1D7`) |
| `0x08..0x0D` | `0x20001E2C..31` | `0xB5B0..B5` | `03 03 01 00 00 00` — Internal area/protocol version `3.31-000` (copied to `0xB1D8..0xB1DD`) |

### 3.2 Front-Panel Buttons, Direct Pins, Encoders, Pots, Touch & Mic (All 37 Entries)

| # | Physical Input | Status / Pin | Ctrl RAM | Main RAM | Main Event / Action | Hardware Matrix / Source | Factory Test / Handler Evidence |
|---:|---|---|---|---|---|---|---|
| 1 | **SPEECH/LOCK** | `status[0x0E] b5` (`0x20`) | `0x20001E32` | `0xB5B6 b5` | `0x05` / `0x000F` | Direct `PB5` (5× 48 ms debounce) | Step 8 (`SW 9`), `speech_lock_key` (`0xFFF21066`) |
| 2 | **XFC** *(not POWER!)* | `status[0x0E] b6` (`0x40`) | `0x20001E32` | `0xB5B6 b6` | `0x04` / `0x0000` | Direct `PB6` (5× 48 ms debounce) | Step 15 (`SW 16`), `xfc_sync` (`0xFFF2433E`) |
| 3 | **MPAD** | `status[0x0E] b7` (`0x80`) | `0x20001E32` | `0xB5B6 b7` | `0x03` / `0x0043` | Direct `PB7` (5× 48 ms debounce) | Step 16 (`SW 17`), `memo_pad_key` (`0xFFF2234B`) |
| 4 | **P.AMP/ATT** | `status[0x0F] b0` (`0x01`) | `0x20001E33` | `0xB5B7 b0` | `0x0D` / `0x0009` | `ADC1 ch1` (`0xB9..0xCC`, 2× 24 ms) | Step 12 (`SW 13`), `preamp_att_key` (`0xFFF1EFDD`) |
| 5 | **SPEED/PITCH** | `status[0x0F] b1` (`0x02`) | `0x20001E33` | `0xB5B7 b1` | `0x0C` / `0x0033` | `ADC1 ch1` (`0x74..0x8D`, 2× 24 ms) | Step 11 (`SW 12`), `key_speed_pitch_key` |
| 6 | **NB** | `status[0x0F] b2` (`0x04`) | `0x20001E33` | `0xB5B7 b2` | `0x0B` / `0x000A` | `ADC1 ch1` (`0x35..0x48`, 2× 24 ms) | Step 3 (`SW 4`), `nb_key` (`0xFFF1EDFE`) |
| 7 | **MENU** | `status[0x0F] b3` (`0x08`) | `0x20001E33` | `0xB5B7 b3` | `0x0A` / `0x0044` | `ADC1 ch1` (`0x00..0x19`, 2× 24 ms) | Step 2 (`SW 3`), `menu_key` |
| 8 | **MIC/RF PWR** | `status[0x0F] b4` (`0x10`) | `0x20001E33` | `0xB5B7 b4` | `0x09` / `0x0032` | `ADC1 ch0` (`0xB9..0xCC`, 2× 24 ms) | Step 10 (`SW 11`), `mic_gain_rf_power_key` |
| 9 | **TUNER/CALL** | `status[0x0F] b5` (`0x20`) | `0x20001E33` | `0xB5B7 b5` | `0x08` / `0x0005` | `ADC1 ch0` (`0x74..0x8D`, 2× 24 ms) | Step 9 (`SW 10`), `tuner_key` / `call_channel_key` |
| 10 | **RIT** | `status[0x0F] b6` (`0x40`) | `0x20001E33` | `0xB5B7 b6` | `0x07` / `0x000E` | `ADC1 ch0` (`0x35..0x48`, 2× 24 ms) | Step 1 (`SW 2`), `rit_key` (`0xFFF2168C`) |
| 11 | **CLEAR (PBT CLEAR)** | `status[0x0F] b7` (`0x80`) | `0x20001E33` | `0xB5B7 b7` | `0x06` / `0x000D` | `ADC1 ch0` (`0x00..0x19`, 2× 24 ms) | Step 0 (`SW 1`), `pbt_clr_key` (`0xFFF21333`) |
| 12 | *UNUSED (ladder slot)* | `status[0x10] b0` (`0x01`) | `0x20001E34` | `0xB5B8 b0` | — | `ADC1 ch3` (`0xB9..0xCC`) | Unpopulated; omitted from test & Main tables |
| 13 | **AUTOTUNE/RX>CS** | `status[0x10] b1` (`0x02`) | `0x20001E34` | `0xB5B8 b1` | `0x13` / `0x00A5` | `ADC1 ch3` (`0x74..0x8D`, 2× 24 ms) | Step 7 (`SW 8`), `key_cw_autotune` (`0xFFF05B47`) |
| 14 | **QUICK** | `status[0x10] b2` (`0x04`) | `0x20001E34` | `0xB5B8 b2` | `0x12` / `0x0118` | `ADC1 ch3` (`0x35..0x48`, 2× 24 ms) | Step 14 (`SW 15`), `quick_key` |
| 15 | **SET** | `status[0x10] b3` (`0x08`) | `0x20001E34` | `0xB5B8 b3` | `0x11` / `0x00B7` | `ADC1 ch3` (`0x00..0x19`, 2× 24 ms) | Step 6 (`SW 7`), `set_key` |
| 16 | *UNUSED (ladder slot)* | `status[0x10] b4` (`0x10`) | `0x20001E34` | `0xB5B8 b4` | — | `ADC1 ch2` (`0xB9..0xCC`) | Unpopulated; omitted from test & Main tables |
| 17 | **DR** | `status[0x10] b5` (`0x20`) | `0x20001E34` | `0xB5B8 b5` | `0x10` / `0x00AF` | `ADC1 ch2` (`0x74..0x8D`, 2× 24 ms) | Step 13 (`SW 14`), `dr_key` |
| 18 | **NOTCH** | `status[0x10] b6` (`0x40`) | `0x20001E34` | `0xB5B8 b6` | `0x0F` / `0x0008` | `ADC1 ch2` (`0x35..0x48`, 2× 24 ms) | Step 5 (`SW 6`), `notch_key` (`0xFFF21507`) |
| 19 | **NR** | `status[0x10] b7` (`0x80`) | `0x20001E34` | `0xB5B8 b7` | `0x0E` / `0x0007` | `ADC1 ch2` (`0x00..0x19`, 2× 24 ms) | Step 4 (`SW 5`), `nr_key` (`0xFFF1ED86`) |
| 20 | **SP/PHONES JACK DETECT** | `status[0x11] b0` | `0x20001E35` | `0xB5B9 b0` | — | Direct `PA8` (0=INT SP, 1=plug) | Steps 42–44 (`factory_test_speakers` `0x08064E9C`) |
| 21 | **CONTROLLER MIC PTT** | `status[0x11] b1` | `0x20001E35` | `0xB5B9 b1` | — | Direct `PA12` (gated by `PE10`+4 ms) | Step 53 (`pa12_input_poll` `0x08032526`) |
| 22 | **MAIN DIAL CLICK/DETENT SWITCH** | `status[0x11] b2` | `0x20001E35` | `0xB5B9 b2` | — | Direct `PD2` (5× debounce) | Step 17 (`DIAL CLICK`); `main_dial_dispatch` (`0xFFF0F487`) -> `dial_mode_select` (`0x08032278`) |
| 23 | **HM-151 REMOTE MIC DETECT** | `status[0x11] b3` | `0x20001E35` | `0xB5B9 b3` | — | Direct `!PA11` (`remote_mic_poll` `0x0803264A`) | Step 51 (`7 MIC CHECK` / `HM-151`) |
| 24 | **CW PADDLE DASH** | `status[0x11] b4` | `0x20001E35` | `0xB5B9 b4` | — | Direct `!PA4` (5× debounce) | Step 46 (`2 CW DASH`) |
| 25 | **CW PADDLE DOT** | `status[0x11] b5` | `0x20001E35` | `0xB5B9 b5` | — | Direct `!PA5` (5× debounce) | Step 45 (`1 CW DOT`) |
| 26 | **HM-151 DATA ACTIVE** | `status[0x11] b7` | `0x20001E35` | `0xB5B9 b7` | — | `TIM3` PWM capture (100 ms timeout) | `tim3_isr` (`0x080327AC`) + `remote_mic_decode` (`0x080326E8`) |
| 27 | **MIC UP** | `status[0x12] b7` | `0x20001E36` | `0xB5BA b7` | `0x01` *(Main `0xAB04 b7`: `0x36`)* | `ADC1 ch7 < 0x1F` (2× 24 ms) | Step 47 (`3 MIC UP`); masked when `0xC403 != 0` |
| 28 | **MIC DOWN** | `status[0x12] b6` | `0x20001E36` | `0xB5BA b6` | `0x02` *(Main `0xAB04 b6`: `0x37`)* | `ADC1 ch7` (`0x27..0x4D`, 2× 24 ms) | Step 48 (`4 MIC DOWN`); masked when `0xC403 != 0` |
| 29 | **EXTERNAL KEYPAD 1..4** | `status[0x12] b5..b2` | `0x20001E36` | `0xB5BA b5..b2` | `0x32..0x35` *(Main `0xAB04`: `0x38..0x3B`)* | `ADC1 ch7` (4 windows `67-80`, `90-A7`, `AF-C3`, `CA-DC`) | `mic_line_keys_decode` (`0x080317C8`); raw ADC in `status[0x13]` |
| 30 | **TOUCH SCREEN `{layer, key, extra}`** | `status[0x14..0x16]` | `0x20001E38..3A` | `0xB5BC..BE` | Layer/key | External 12-bit SPI ADC (`PC8..PC13`) | `touch_scan_step` (`0x08030ABA`) -> `touch_point_to_key` (`0x0805FE70`) |
| 31 | **MAIN DIAL (16-bit BE + speed)** | `status[0x17..0x19]` | `0x20001E3B..3D` | `0xB5BF..C1` | Dial delta | Quadrature `PD0/PD1` (`EXTI0/1` or `TIM6`) | Steps 18–19 (`DIAL 19/20`, ±36 counts) |
| 32 | **M-CH / INNER PBT ENCODER** | `status[0x1A]` | `0x20001E3E` | `0xB5C2` | Encoder | Quadrature `PB12/PB13` (5 kHz `TIM6`) | Steps 26–27 (`KNOB 27/28`, ±5 clicks) |
| 33 | **BANK / OUTER PBT ENCODER** | `status[0x1B]` | `0x20001E3F` | `0xB5C3` | Encoder | Quadrature `PB14/PB15` (5 kHz `TIM6`) | Steps 24–25 (`KNOB 25/26`, ±5 clicks) |
| 34 | **AF POTENTIOMETER** | `status[0x1C]` | `0x20001E40` | `0xB5C4` | Pot 0..255 | `ADC1 ch8` (4 ms, 2-count hysteresis) | Steps 22–23 (`AF MAX/MIN`); Mode-1 beacon (`0x20..0x40`) |
| 35 | **RF/SQL POTENTIOMETER** | `status[0x1D]` | `0x20001E41` | `0xB5C5` | Pot 0..255 | `ADC1 ch9` (4 ms, 2-count hysteresis) | Steps 20–21 (`RF/SQL MAX/MIN`); Mode-1 beacon (`0xC0..0xE0`) |
| 36 | **HM-151 REMOTE MIC KEY CODE** | `status[0x1E..0x1F]` | `0x20001E42..43` | `0xB5C6..C7` (`0xAA3F..42`) | 28 keys | `TIM3` 4×10-bit doubled frame (`1.63 µs/tick`) | Step 52 (`0x41` = `F-INP/ENT`); F-1/F-2 table `0xFFF9B5ED` |
| 37 | **POWER** *(Main CPU direct)* | Main `PORT1.0` (`IRQ0`) | *(none)* | `0x0008C041 b0` | Wake / Power | Direct wire from Control Head to Main RX610 | `power_key_poll` (`0xFFF244AA`), `isr_power_key_wake` (`0xFFF1D34C`) |

*Additional Main CPU Service Pin:* **`PORT1.2` (`0x0008C041 b2`)** = **CI-V REMOTE 3.5 mm jack RX line** (`civ_baud_measure_isr` `0xFFF0C0E9`). Grounding this jack pulls `PORT1.2` LOW to hardware-unlock Factory Adjustment and DV Check modes.

---

## 4. Controller CPU (`STM32F101VF`) Modes — All 10 Verified Modes

At startup, `app_state_init` (`0x080643B8`) polls all inputs for **50 ticks × 2 ms = 100 ms** (`word_20001F10 < 0x32`), then evaluates `detect_power_on_key_combo` (`0x0806442C`). **Every Controller power-on combo requires all unlisted front-panel buttons to be released.** Exhaustive audit of all 578 Controller functions confirms **zero secret runtime button chords or hidden touch gestures** exist locally on the Controller CPU.

### 4.1 Controller Factory Hardware Self-Test — Full Sequence (`ctrl-factory-test-full`, Mode 5)
- **Entry:** Hold ONLY **`[CLEAR] + [NOTCH]`** + **`[POWER]`** for ≥ 100 ms.
- **Prerequisite:** On an assembled radio, set **`[SET] -> Function -> P-OFF (With No Controller) = OFF`** (`0xC431 = 0`) beforehand (otherwise Main CPU shuts down after ~220 ms due to missing serial keep-alives). Not needed on a standalone 8V bench supply.
- **Safety:** **Caution** — Steps 0–55 do not touch flash/EEPROM (steps 42–54 toggle audio/mic pins `PE0`, `PE1`, `PE7..PE10`). Advancing past step 55 enters Touch Screen Calibration (`touch_calibrate(0)`), which erases/writes STM32 flash `0x080BF800` if all 4 corners are completed.
- **Documented Status:** Undocumented / Hidden.
- **Exit:** Power OFF at any step 0–55 to exit without altering flash; or finish step 55 -> 4-corner calibration to resume normal mode (`status[0] = 0`).
- **Complete 56-Step Sequence (`factory_test_main` `0x08064C28`, captions `0x08031ED0`, PWM `test_show_step` `0x0806533C`):**
  - **Steps 0–16 (`factory_test_keys_and_knobs` `0x08064DA4`, table `0x08065420`):** Prompts all 17 front-panel switches (`SW 1`..`SW 17`: `CLEAR`, `RIT`, `MENU`, `NB`, `NR`, `NOTCH`, `SET`, `AUTOTUNE/RX>CS`, `SPEECH/LOCK`, `TUNER/CALL`, `MIC/RF PWR`, `SPEED/PITCH`, `P.AMP/ATT`, `DR`, `QUICK`, `XFC`, `MPAD`). Hold ONLY the prompted button ≥ 4 ms; auto-advances (no skip/back).
  - **Step 17:** `KNOB 18 / ROTATE CCW / DIAL CLICK` — engages Main Dial mechanical click switch (`PD2`, `status[0x11] b2`) ≥ 4 ms.
  - **Steps 18–19 (`test_wait_main_dial` `0x08065290`):** `DIAL 19` (`MAIN DIAL UP`, +36 counts CW) and `DIAL 20` (`MAIN DIAL DWN`, −36 counts CCW).
  - **Steps 20–23 (`0x0806543C`):** `KNOB 21..24`: `RF/SQL MAX` (≥ `0xFD`), `RF/SQL MIN` (< `3`), `AF MAX` (≥ `0xFD`), `AF MIN` (< `3`).
  - **Steps 24–27 (`test_wait_knob_clicks` `0x08065252`, `0x08065434`):** `KNOB 25..28`: `BANK UP` (+5), `BANK DOWN` (−5), `M-CH UP` (+5), `M-CH DWN` (−5).
  - **Steps 28–31:** `1 TX`, `2 RX`, `3 PBT`, `4 RIT` / `LED CHECK` (lights each LED alone at PWM 255). `[MPAD]` next, `[XFC]` back (blocked at 28).
  - **Steps 32–41 (`factory_test_draw_step` `0x08031CEE`):**
    - `32`: `LCD CHECK / PUSH MPAD KEY !`
    - `33`: 1 px alternating vertical stripes (`x = 0, 2, ..., 198`)
    - `34`: 1 px alternating horizontal stripes (`y = 0, 2, ..., 126`)
    - `35`: Solid black `200×128` fill
    - `36–41`: Full-screen dummy VFO bitmap `0x08051E34 -> 0x080511B4` (tuned to `24.953.67`) overlaid with `CONTRAST LOW` (0), `CONTRAST HIGH` (255), `BACK LIGHT LOW` (0), `BACK LIGHT HIGH` (255), `LED LOW` (all 4 LEDs PWM 0), `LED HIGH` (all 4 LEDs PWM 255). `[MPAD]` next, `[XFC]` back (can step back to step 28).
  - **Steps 42–44 (`factory_test_speakers` `0x08064E9C`):** `1 INT SP` (`PE0=0, PE1=1`; `[MPAD]` requires `PA8 == 0` unplugged; `[XFC]` blocked), `2 EXT SP` & `3 HEAD PHONE` (`PE0=1, PE1=0`; `[MPAD]` requires `PA8 == 1` plug inserted; `[XFC]` back).
  - **Steps 45–54 (`factory_test_microphone` `0x08064F6A`):** `1 CW DOT` (`PA5`), `2 CW DASH` (`PA4`), `3 MIC UP` (`ADC7`), `4 MIC DOWN` (`ADC7`), `5 MIC AF OUT` (`PA11==1`), `6 MIC SQL OUT` (`PE7=1, PA11==1`), `7 MIC CHECK / HM-151` (`PE9=0, !PA11`), `8 MIC DATA / MIC F-INP/ENT KEY` (`PE8=0, PE9=0, 0x20001E43==0x41`), `9 MIC PTT` (`PA12`), `10 MIC SIG` (`PA11==1`). `[MPAD]` skips forward (gated by `PA11==1` on steps 49, 50, 54); `[XFC]` steps back (blocked at 45).
  - **Step 55 -> 56:** `PUSH MPAD KEY / TO TW CAL MODE` — pressing `[MPAD]` sets `status[0] = 4` and enters `touch_calibrate(0)`.
- **Firmware Evidence:** `detect_power_on_key_combo` (`0x0806442C`), `main_task` (`0x08066AB6`), `factory_test_main` (`0x08064C28`), `factory_test_keys_and_knobs` (`0x08064DA4`), `factory_test_draw_step` (`0x08031CEE`), `test_show_step` (`0x0806533C`).

### 4.2 Factory Test Shortcut: Knobs & Main Dial (`ctrl-factory-test-knobs`, Mode 6)
- **Entry:** Hold ONLY **`[CLEAR] + [NOTCH] + [NB]`** + **`[POWER]`** for ≥ 100 ms (with `P-OFF = OFF` on assembled radio).
- **Behavior:** Jumps directly to **Step 17** (`KNOB 18 / ROTATE CCW / DIAL CLICK`), skipping steps 0–16, then continues through Step 55 -> Touch Cal.
- **Safety:** **Caution** | **Status:** Undocumented / Hidden | **Exit:** Power OFF anytime.
- **Firmware Evidence:** `detect_power_on_key_combo` (`0x0806442C`, returns 6 on `CLEAR + NOTCH + NB`), `factory_test_main` (`0x08064C28`, sets `g_factory_test_step 0x20001FBA = 17`).

### 4.3 Factory Test Shortcut: LCD, Contrast, Backlight & LED PWM (`ctrl-factory-test-lcd`, Mode 7)
- **Entry:** Hold ONLY **`[CLEAR] + [NOTCH] + [P.AMP/ATT]`** + **`[POWER]`** for ≥ 100 ms (with `P-OFF = OFF` on assembled radio).
- **Behavior:** Jumps directly to **Step 32** (`LCD CHECK / PUSH MPAD KEY !`), testing pixel patterns (33–35) and contrast/backlight/LED PWM extremes on the `24.953.67` VFO mockup (36–41). Note: pressing `[XFC]` at Step 32 steps backward into the individual LED checks (steps 31 down to 28).
- **Safety:** **Caution** (steps 32–41 safe visual checks) | **Status:** Undocumented / Hidden | **Exit:** Power OFF anytime.
- **Firmware Evidence:** `detect_power_on_key_combo` (`0x0806442C`, returns 7), `factory_test_main` (`0x08064C28`, sets `0x20001FBA = 32`), `factory_test_draw_step` (`0x08031CEE`).

### 4.4 Factory Test Shortcut: Speakers, CW Paddle & Microphone (`ctrl-factory-test-audio-mic`, Mode 8)
- **Entry:** Hold ONLY **`[CLEAR] + [NOTCH] + [MENU]`** + **`[POWER]`** for ≥ 100 ms (with `P-OFF = OFF` on assembled radio).
- **Behavior:** Jumps directly to **Step 42** (`1 INT SP / INT SP CHECK`), running speaker/headphone jack-detect routing (42–44), CW paddle (45–46), and microphone/HM-151 tests (47–54), ending at Step 55 -> Touch Cal.
- **Safety:** **Caution** | **Status:** Undocumented / Hidden | **Exit:** Power OFF anytime.
- **Firmware Evidence:** `detect_power_on_key_combo` (`0x0806442C`, returns 8), `factory_test_speakers` (`0x08064E9C`), `factory_test_microphone` (`0x08064F6A`).

### 4.5 Standalone Power-On Touch Screen Calibration (`ctrl-touch-cal-poweron`, Mode 4)
- **Entry:** Hold ONLY **`[MIC/RF PWR] + [QUICK]`** + **`[POWER]`** for ≥ 100 ms.
- **Prerequisites & Quirk:** Works even with `P-OFF = ON` (pumps `link_tx_service()`). **Firmware quirk (`0x0806442C`):** Mode 4 is tested outside the Mode-1 knob window — if `AF` is simultaneously in `0x20..0x40` AND `RF/SQL` is in `0xC0..0xE0`, this combo is skipped!
- **Screen Contents:** Centered `"Touch Screen Calibration"` (`0x08031EB4`, font 3 at `x=25, y=60`) with **four sequential 3×3-pixel solid black corner squares**:
  1. Top-Left `(10, 10)` — requires raw 12-bit `X ∈ [0x0B00..0x0FFF]`, `Y ∈ [0x0B00..0x0FFF]`
  2. Top-Right `(187, 10)` — requires raw `X ∈ [0x0000..0x04FF]`, `Y ∈ [0x0B00..0x0FFF]`
  3. Bottom-Left `(10, 115)` — requires raw `X ∈ [0x0B00..0x0FFF]`, `Y ∈ [0x0000..0x04FF]`
  4. Bottom-Right `(187, 115)` — requires raw `X ∈ [0x0000..0x04FF]`, `Y ∈ [0x0000..0x04FF]`
- **Navigation & Exit:** Forces contrast `128` and backlight `128`. No cancel button in standalone mode (`a1 = 0`). Completing all 4 corners erases STM32 Bank-2 flash page `0x080BF800..0x080BFFFF`, writes 8 `uint16_t` corner values + 16-byte signature `"SX3393 V0.50-000"` (`0x080BF810`), clears `status[0] = 0`, and enters normal operation. Power OFF before the 4th tap to abort without touching flash. Fallback ROM defaults at `0x080310CC`: `(3690, 3182, 466, 3236, 3678, 480, 437, 536)`.
- **Safety:** **Caution** (do not cut power during 4th-tap flash write; recalibratable anytime via this power-on combo) | **Status:** Service Manual.
- **Firmware Evidence:** `detect_power_on_key_combo` (`0x0806442C`), `touch_calibrate` (`0x08030E6A`), `touch_calibration_load` (`0x08030E08`), `display_render_frame` (`0x08031BA6`, `aTouchScreenCal` `0x08031EB4`).

### 4.6 Runtime Touch Screen Calibration (`ctrl-touch-cal-runtime`)
- **Entry:** `[SET] -> Display -> Touch Screen Calibration` (Main CPU action ID `0x3F` `touch_calibration_start` `0xFFF34A4E`; Controller 12-byte table entry `0x08065B38` -> EN `"Touch Screen Calibration"` `0x080657D0` / JP `"タッチスクリーン補正"` `0x080657EC`). Main writes `display_map[0] = 2` -> Controller `check_calibrate_command` (`0x080647F6`) calls `touch_calibrate(1)`.
- **Screen Contents:** Identical 4-corner (4-point) 3×3-pixel black square calibration screen (`"Touch Screen Calibration"` at `0x08031EB4`), keeping current contrast/backlight settings.
- **Navigation & Exit:** Tap all 4 corners to save to flash `0x080BF800`, OR press **ANY front-panel button** to cancel cleanly without erasing flash via Main remap table `0xFFF8C27A` (`0xFFFE -> 0x0124` `touch_calibration_cancel` `0xFFF24337`; only remote-mic XFC `0x003B` and locked notice `0x0018` pass through).
- **Safety:** **Caution** | **Status:** User Manual (Obscure).
- **Firmware Evidence:** `check_calibrate_command` (`0x080647F6`), `touch_calibrate` (`0x08030E6A`), Main `touch_calibration_start` (`0xFFF34A4E`), Main `touch_calibration_cancel` (`0xFFF24337`, remap `0xFFF8C27A`).

### 4.7 Hidden Controller Copyright / Identification Serial Beacon (`ctrl-copyright-id-beacon`, Mode 1)
- **Entry:**
  1. Set **AF knob** to `0x20..0x40` (~9–10 o'clock, ~12.5%–25% CW).
  2. Set **RF/SQL knob** to `0xC0..0xE0` (~3–4 o'clock, ~75%–88% CW).
  3. Hold ONLY **`[MPAD] + [XFC] + [DR] + [QUICK]`** (all other 13 buttons released) + **`[POWER]`** for ≥ 100 ms.
- **Screen & Serial Output:** LCD stays completely blank/dark (`app_hardware_init` `0x08064390` loops forever in `while (1) link_tx_service();`). Every **500 ms**, `link_tx_service` (`0x08032960`) calls `link_build_id_string` (`0x08032A52`) to XOR-decode `0x08032D75` with `0x55` (`'I'` + 16 bytes -> **`"ICOM INC. (C)2013"`**) and transmits `FE 50 "ICOM INC. (C)2013" FD` on USART3 TX (`PB10`, `38,400 8N1`), plus `FE 00 01 FD` keep-alives every 100 ms.
- **Exit:** Power OFF. | **Safety:** **Safe** (completely read-only) | **Status:** Undocumented / Hidden.
- **Firmware Evidence:** `detect_power_on_key_combo` (`0x0806442C`), `app_hardware_init` (`0x08064390`), `link_tx_service` (`0x08032960`), `link_build_id_string` (`0x08032A52`).

### 4.8 Controller STM32 Bootloader & RAM Flash Loader (`ctrl-bootloader-update`, `ICOM3393F`)
- **Entry:** No local STM32 power-on GPIO keys exist (`boot_main` `0x080015B8` checks only `*(uint32_t *)0x080BF7FC != 0xFFFFFFFF`). Entered via:
  1. Main CPU sends `display_map[0] = 1` (`FE 00 00 01 FD`) during normal firmware update (`check_enter_update_command` `0x080647CE`).
  2. Main CPU recovery combo **`[AUTOTUNE/RX>CS] + [DR] + [XFC] + [POWER]`** (`controller_recovery_check` `0xFFF1C589`).
  3. Automatic blank-flash fallback when `0x080BF7FC == 0xFFFFFFFF` (reports `status[0] = 3` on `FE F0 FD`).
- **Protocol & Controls:** USART3 (`38,400 8N1`). Pre-handshake frames: `FE F0 FD` -> `FE F1 FD` + `FE 00 03 FD`; LED (`FE 00 01 <leds> FD`) & backlight (`FE 00 04 <yy> <bl> FD`). Sliding 9-byte match `"ICOM3393F"` (`0x08001694`) -> `0x55`, 7-state rolling-XOR handshake (`counter = 0x5D`, access code `30` for `"CTCSS AGC"` `0x08001894` or `99` universal, min version `>= "0.00-000"` `0x0806717C`), downloads `controller_loader` to `0x20000008`, erases `0x08004000..0x080BF7FF`, and runs `command_dispatch` (`0x20000168`): `0x00` (program 128 B, skips `< 0x08001000`), `0x01` (16-bit checksum `0x08000000..0x080BF7FF`, preserving touch cal `0x080BF800..0x080BFFFF`), `0x08` (boot-area compare; mismatch at `>= 0x08002780` erases bootloader `0x08001000..0x08003FFF`!), `0x0F 01` (`"EXIT "` + `AIRCR` reset `0x05FA0004`), `0x0F 00` (`"RESET"`).
- **Safety:** **Destructive** (immediate app erase on loader download; cmd `0x08` can erase resident bootloader -> brick on power loss requiring SWD/JTAG) | **Status:** Service Manual.
- **Firmware Evidence:** `boot_main` (`0x080015B8`), `boot_rx_byte` (`0x08001174`), `boot_check_access_code` (`0x080012A6`), `boot_receive_loader` (`0x08001348`), `controller_loader` `command_dispatch` (`0x20000168`).

### 4.9 Controller Dedicated Service / Update Display Renderers (`ctrl-display-mode2-and-service-panel`)
- **Entry:** Driven exclusively by Main CPU serial writes over USART3:
  1. **Display Mode 2 (`display_map[7] = 2`):** Logos (`0x08050A74`, `0x08050B18`) + two 33-char Shift-JIS/ASCII lines (`0x2000104D`, `0x2000106E`), display-only, immediate refresh (used for Firmware Update / Version screens).
  2. **Lower Panel `0x04` (`display_map[0x098] = 4`):** `panel_04_three_line_text` (`0x08058314`) — 20-char inverted header + two 33-char readout lines + 5 touch softkeys `F-1..F-5` (used in Factory Adjustment Mode).
  3. **Page `0x1D` (`display_map[0x00A] = 0x1D`):** `screen_opening` (`0x08039842`) — display-only startup/reset/copyright banner renderer.
- **Safety:** **Safe** | **Status:** Undocumented / Hidden.
- **Firmware Evidence:** `display_render_frame` (`0x08031BA6`), `panel_04_three_line_text` (`0x08058314`), `screen_opening` (`0x08039842`).

### 4.10 Dormant USART3 Command `0xF8` (`ctrl-undocumented-f8-hook`)
- **Entry:** Send `FE F8 FD` to Controller USART3 RX (`PB11`, `38,400 8N1`).
- **Behavior:** `link_rx_byte` (`0x08032B8C`) sets bit 7 of RAM `0x20001F8C`, which has **zero readers** in firmware `1.10-000` and is never emitted by Main CPU — a dormant factory-jig hook.
- **Safety:** **Safe** (no-op) | **Status:** Undocumented / Hidden.

---

## 5. Main CPU (`RX610`), Sub CPU (`H8S/20102`) & DSP Modes — All 20 Verified Modes

Evaluated in `power_on_supervisor` (`0xFFF1C0A5`) -> `session_init` (`0xFFF1B9B1`) after `wait_controller_ready` (`0xFFF1C24C`).

### 5.1 All Reset — Full Factory EEPROM Reset (`main-all-reset`)
- **Entry:** Standby wake (`0xD613 == 1`) + **`[SPEECH/LOCK] + [MPAD] + [SET] + [POWER]`**, OR remote CI-V **`1A D0`** (`civ_1A_D0_request_mode3` `0xFFF09BBD`).
- **Screen Contents:** Opening page `0x1D` displaying `"ALL RESET"` (`0xFFF9BDAA`; Japan region: Shift-JIS `"オールリセット"` `0xFFF9BDEC`).
- **Behavior:** `combo_all_reset` (`0xFFF1C2DF`) checks only `0xD613 == 1`, `0xB5B6 b5`, `0xB5B6 b7`, and `0xB5B8 b3`, returning `1` so `power_up_init` calls `do_all_reset()` (`0xFFF1C721`). Wipes all user memories, call signs, repeater lists, and settings to regional defaults while preserving factory RF calibration EEPROM `0x1FC00`. No confirmation prompt. *(Partial Reset has no power-on combo — `combo_partial_reset_none` `0xFFF1C302` returns `0`.)*
- **Exit:** Automatically finishes and boots to default VFO.
- **Safety:** **Destructive** (back up to SD/ICF first) | **Status:** User Manual (Obscure).
- **Firmware Evidence:** `combo_all_reset` (`0xFFF1C2DF`), `do_all_reset` (`0xFFF1C721`), `combo_partial_reset_none` (`0xFFF1C302`), `civ_1A_D0_request_mode3` (`0xFFF09BBD`).

### 5.2 Auto Repeater Set (`main-auto-repeater-set`)
- **Entry:** Turn Dial Lock (`0xC0CF b4`) or Panel Lock ON, power OFF to standby, then hold **`[SPEECH/LOCK] + [P.AMP/ATT]`** + **`[POWER]`**.
- **Prerequisite:** Standby wake (`0xD613 == 1`), region diode bit `0xAF1C b0 == 1`, AND Dial Lock or Panel Lock active.
- **Screen Contents:** Opening page `0x1D` displaying `"Auto Repeater Set"` (`0xFFF9BEF4`).
- **Behavior:** Calls `auto_rpt_rebuild` (`0xFFF055B9`) + `auto_rpt_save`, rebuilding the 12 custom auto-repeater duplex shift segments from memory Bank 0.
- **Exit:** Automatic boot to normal mode. | **Safety:** **Caution** | **Status:** User Manual (Obscure).
- **Firmware Evidence:** `combo_auto_repeater_set` (`0xFFF1C305`), `auto_rpt_rebuild` (`0xFFF055B9`).

### 5.3 Emergency Mode — 4.630 MHz CW (`main-emergency-mode-4630`)
- **Entry:** Standby wake (`0xD613 == 1`) + **`[TUNER/CALL] + [POWER]`**, OR remote CI-V **`1A D1 01`** (ON) / **`1A D1 00`** (OFF) (`civ_1A_D1_request_mode45` `0xFFF09BC6`).
- **Prerequisite:** Destination diode bit **`0xAF1C b4 == 1`** (Alaska/Japan emergency variant; forced clear if `0`).
- **Screen Contents:** Opening page `0x1D` displaying `"EMERGENCY MODE(4.630MHz)"` (`0xFFF9BEB2` with `0x0F` slashed-zero).
- **Behavior:** Toggles persistent flag `0xC0D0 b3` (`emergency_mode_set` `0xFFF1C530`). Tunes to `4,630,000 Hz` (`0x0046A5F0`) CW (`emergency_state_load` `0xFFF3F790`), bypasses out-of-band TX inhibit at `4.630 MHz` (`not_emergency_channel` `0xFFF0E5BE`), and disables type-B tuner memory.
- **Exit:** Repeat `[TUNER/CALL] + [POWER]` from standby (or CI-V `1A D1 00`). | **Safety:** **Caution** (out-of-band emergency TX) | **Status:** User Manual (Obscure).
- **Firmware Evidence:** `combo_emergency_mode` (`0xFFF1C550`), `emergency_state_load` (`0xFFF3F790`), `not_emergency_channel` (`0xFFF0E5BE`), `civ_1A_D1_request_mode45` (`0xFFF09BC6`).

### 5.4 Factory Adjustment / Alignment Mode (`main-factory-adjustment-mode`)
- **Entry:**
  - **Method A (Front Panel + Jig):** Ground rear 3.5 mm **CI-V REMOTE** jack (`PORT1.2` / `0x0008C041 b2` LOW). From standby (`0xD613 == 1`), hold **`[SPEED/PITCH] + [MIC/RF PWR]`** + **`[POWER]`**.
  - **Method B (CI-V Without Jig):** Send **`1A E0`** + 14-byte ASCII **`"SX-3393 Adjust"`** (`civ_1A_E0_enter_adjust` `0xFFF09C4D`).
- **Screen Contents:** Opening banner `"- ADJUST -"` (`0xFFF9BD68`); top menu shows 8-hex-digit Destination Word (`0xAF1A..0xAF1D`) + softkeys `ID / TX / REF / RX`; sub-pages show item `1..108`, live DAC/calibration value, and status (`OK/NG/busy`).
- **Navigation & Controls:**
  - Top menu (`0x2C10 == 0`): Touch softkeys OR physical keys `[MENU]` (slot 0), `[NB]` (slot 1), `[NR]` (slot 2), `[NOTCH]` (slot 3).
  - Sub-page (`0x2C10 != 0`): **M-CH** knob steps through 108 alignment items (`0xFFF7CC40`, `0x012A`/`0x012B`); **Main Dial** adjusts value (`dial_service_adjust` `0xFFF104E2`); **`[SET]`** (`0x012D`) executes auto-alignment (incl. IF DSP `0x6B` SINAD engine `sinad_state_machine` `0x11804824` on RX gain) or writes EEPROM `0x1FC00`; **`[MIC/RF PWR]`** (`0x012C`) returns to top menu. Items `1..11` force cooling fan DAC (`Sub CPU DA1`) to `0x9E` (`0x88F9 = 1`).
  - Remote CI-V: `1A E2` (`0xFFF09C87` select), `1A E3` (`0xFFF09CB5` execute), `1A E4` (`0xFFF0B653` status), `1A E5` (`0xFFF09CC7` write).
- **Exit:** Press **`[QUICK]`** (`0x012E` `adj_key_restart_radio` -> `request_restart(2)`), send CI-V **`1A E1`** (`0xFFF09C73`), or power OFF and remove jig.
- **Safety:** **Destructive** (pressing `[SET]` or CI-V `1A E3/E5` overwrites factory RF calibration `0x1FC00`; mis-adjusting PA bias items 1–11 can overheat finals; reading top menu without pressing `[SET]` is safe) | **Status:** Service Manual.
- **Firmware Evidence:** `combo_adjustment_mode` (`0xFFF1C350`), `civ_1A_E0_enter_adjust` (`0xFFF09C4D`), `main_loop_service` (`0xFFF28ED0`), `input_event_handler` (`0xFFF1E125`, remaps `0xFFF8B49A`/`0xFFF8B4AE`), `adj_poll_keys` (`0xFFF034B5`), IF DSP `sinad_state_machine` (`0x11804824`).

### 5.5 Hidden Adjustment Diagnostic Screens (`main-adj-hidden-info-screens`)
- **Entry:** While on the **Factory Adjustment top menu** (`0x2C10 == 0`), hold raw front-panel buttons (`adj_poll_keys` `0xFFF034B5` -> `0x88F3` -> `render_service_page` `0xFFF284F7`):

| Held Button | Bit | `0x88F3` | Displayed Readout & Verified ROM Evidence |
|---|---:|---:|---|
| *(Release)* or **`MPAD`** | Release / `0xB5B6 b7` | `0` / `4` | **Destination / Region Diode Word** — 8 hex digits (`0xAF1A..0xAF1D`, e.g., `42E3A23F`). Both `0` and `4` render Destination Word. |
| Hold **`AUTOTUNE/RX>CS`** | `0xB5B8 b1` | `1` | **EEPROM Area Versions:** `ADJ  AREA:0.70-000` (label `0xFFF9E93F`, `"SX3393 V0.70-000"` `0xFFF9B488` / `"0.70-000"` `0xFFF9B490`) and `USER AREA:4.01-E00` (`"SX3393 V4.01-E00"` `0xFFF9B498` / `"4.01-E00"` `0xFFF9B4A0`). |
| Hold **`SPEECH/LOCK`** | `0xB5B6 b5` | `2` | **MCU Versions:** `M:4.12-E00  S:3.41-E00` (`"SX3393 V4.12-E00"` `0xFFF9B478` / `"4.12-E00"` `0xFFF9B480`) and **`C:3.31-000`** (`format_controller_version` `0xFFF2824C` reading `0xB1D8..0xB1DD` = Controller `status[0x08..0x0D]`). |
| Hold **`XFC`** | `0xB5B6 b6` | `3` | **DSP Versions:** `IF DSP:3.06-0` and `DV DSP:1.00-000`. |

- **Exit:** Release key; press `[QUICK]` or power OFF to leave Adjustment Mode. | **Safety:** **Safe** (read-only on top menu) | **Status:** Undocumented / Hidden.
- **Firmware Evidence:** `adj_poll_keys` (`0xFFF034B5`), `render_service_page` (`0xFFF284F7`), `format_controller_version` (`0xFFF2824C`).

### 5.6 Factory Adjustment Manual-Trim & Manual-Save Modifiers (`main-adj-manual-override-modifiers`)
- **Entry:** Inside any Factory Adjustment sub-page (`0x2C10 != 0`), hold **`[NOTCH]`** (`0x88F1`) or **`[NR]`** (`0x88F2`) while turning **Main Dial** or pressing **`[SET]`**.
- **Controls:**
  - `NOTCH + Main Dial`: unlocks manual dial trim on Bias (kind `3`), RX Gain (`5`), TX Gain HF1/HF3 (`14`), IF Trap (`13`), and selects **DAC #2** on Tuned BPF (`uVar4=1`) / RX IFT (`0xD540`).
  - `NR + Main Dial`: selects **DAC #1** on Tuned BPF (`uVar4=0`) / RX IFT (`0xD53F`).
  - `NOTCH + SET`: forces manual-save routine (`0x15->0x16`, `0x05->0x06`, `0x07->0x08`, `0x18->0x19`, `0x1A->0x1B`, `0x1C->0x1D`) bypassing auto-sweep.
  - `NR + SET`: forces manual-save on Tuned BPF (`0x15->0x16`) and RX IFT (`0x18->0x19`).
- **Safety:** **Destructive** (immediately commits manual DAC values to `0x1FC00`) | **Status:** Undocumented / Hidden.
- **Firmware Evidence:** `adj_poll_keys` (`0xFFF034B5`), `dial_service_adjust` (`0xFFF104E2`), `adj_start_selected` (`0xFFF036AE`).

### 5.7 DV Check Mode (`main-dv-check-mode`)
- **Entry:**
  - **Method A (Front Panel + Jig):** Ground CI-V REMOTE jack (`PORT1.2` LOW) + DV unit present (`0xE9DF != 0`) + standby wake + **`[MIC/RF PWR] + [DR] + [POWER]`**.
  - **Method B (CI-V Without Jig):** Send **`1A D2`** + 16-byte ASCII **`"SX-3393 DV Check"`** (`civ_1A_D2_enter_dv_check` `0xFFF09BED`).
- **Screen Contents:** Opening banner `"DV Check Mode"` (`0xFFF9C080`), then normal UI.
- **Behavior:** Sets session flag `0xAAF5 = 1`, driving DV DSP SPI command `04 40` (PN9 test pattern = `2` via `0xE9E0 b4` in `dsp_test_flag_push` `0xFFF4ED9B`; debug replay = `2` via `dv_test_mode_follow` `0xFFF4E683`). **Confirmed Bug:** `dv_link_send_task` (`0xFFF458BE`) early-out omits `0xDC63`, so `04 40` only sends when a `0xDC61`/`0xDC62` command is also queued.
- **Exit:** Power OFF and remove jig. | **Safety:** **Caution** (transmits PN9 test pattern; use dummy load) | **Status:** Service Manual.
- **Firmware Evidence:** `combo_dv_check` (`0xFFF1C383`), `civ_1A_D2_enter_dv_check` (`0xFFF09BED`), `dv_link_send_task` (`0xFFF458BE`), DV DSP `host_command_dispatch` (`0x000133B3`).

### 5.8 D-STAR Repeater Control Mode (`main-repeater-control-mode`)
- **Entry:** Standby wake (`0xD613 == 1`) + DV unit present (`0xE9DF != 0`) + **`[NOTCH] + [MPAD] + [XFC] + [POWER]`**.
- **Screen Contents:** Opening banner `"Repeater Control"` (`0xFFF9BF78`), then normal UI.
- **Behavior:** Sets session-only flag `0xE9E0 b3`: forces D-STAR TX header Flag 1 to `0x57` (`tx_header_flags` `0xFFF43BC7`), sends outgoing slow-data packets as `0x20+n` instead of `0x30+n` (`data_packet_from_ring` `0xFFF461A7`), and routes received `0x2n` slow-data packets to serial data out (`rx_slow_data_dispatch` `0xFFF464CF`).
- **Exit:** Power OFF. | **Safety:** **Caution** (session-only; alters D-STAR header/slow-data) | **Status:** Undocumented / Hidden.
- **Firmware Evidence:** `combo_repeater_control` (`0xFFF1C5D5`), `tx_header_flags` (`0xFFF43BC7`), `data_packet_from_ring` (`0xFFF461A7`), `rx_slow_data_dispatch` (`0xFFF464CF`).

### 5.9 DV Voice Error Display — Live BER Meter (`main-voice-error-display`)
- **Entry:** Standby wake (`0xD613 == 1`) + DV unit present (`0xE9DF != 0`) + **`[SPEECH/LOCK] + [MIC/RF PWR] + [XFC] + [POWER]`**.
- **Screen Contents:** Opening banner `"Voice Error Display"` (`0xFFF9BFBA`) on enable; during DV reception (after 10 ticks), replaces memory/FROM name line with **`V Err nnn`** (3-digit BER from `0x37DA`).
- **Behavior:** Toggles persistent flags `0xC0D0 b0..b1`; enables DV DSP BER telemetry (`dv_mode_send_bit_errors(1)` -> `04 01` byte 2 bit 7 -> `04 09` reports).
- **Exit:** Repeat combo from standby to toggle OFF. | **Safety:** **Safe** | **Status:** Undocumented / Hidden.
- **Firmware Evidence:** `combo_voice_error_display` (`0xFFF1C626`), `voice_error_display_active` (`0xFFF2616C`), `format_voice_error_text` (`0xFFF26196`).

### 5.10 Digital Carrier Sense Toggle (`main-digital-carrier-sense`)
- **Entry:** Standby wake (`0xD613 == 1`) + DV unit present (`0xE9DF != 0`) + **`[SET] + [DR] + [POWER]`**.
- **Screen Contents:** `"Digital Carrier sense ON"` (`0xFFF9BFFC`) or `"Digital Carrier sense OFF"` (`0xFFF9C03E`).
- **Behavior:** Toggles persistent EEPROM byte `0x1FBC1` (`0xDB7E b2`). When ON, `dv_channel_busy_hold` (`0xFFF44563`) holds the 500 ms busy timer (`0x3FCC`) on **any** signal opening DSP squelch (`0xDB84 b7`), not just valid DV frames (`0xE9E2 b6`).
- **Exit:** Repeat combo from standby to toggle back. | **Safety:** **Caution** (persistent EEPROM `0x1FBC1`) | **Status:** Undocumented / Hidden.
- **Firmware Evidence:** `combo_digital_carrier_sense` (`0xFFF1C6B9`), `carrier_sense_option_read/write/apply` (`0xFFF4499C/B5/D0`), `dv_channel_busy_hold` (`0xFFF44563`).

### 5.11 USB Serial Set — Temporary CP2102 Strap (`main-usb-serial-set`)
- **Entry:** Standby wake (`0xD613 == 1`) + **`[DR] + [QUICK] + [POWER]`**.
- **Screen Contents:** Opening banner `"USB Serial Set(Temporary)"` (`0xFFF9BF36`), then normal UI.
- **Behavior:** Sets session flag `0xAAF6 = 1` -> `subcpu_build_parameters` (`0xFFF3DEA8`) sets param 12 bit 0 -> Sub CPU `update_dac_outputs` (`0x000056B6`) drives **Sub CPU pin `PB0` HIGH** (CP2102 USB bridge strap).
- **Exit:** Power OFF (session-only). | **Safety:** **Caution** | **Status:** Undocumented / Hidden.
- **Firmware Evidence:** `combo_usb_serial_set` (`0xFFF1C4F3`), `subcpu_build_parameters` (`0xFFF3DEA8`), Sub `update_dac_outputs` (`0x000056B6`).

### 5.12 Main CPU Hidden Copyright Easter Egg (`main-copyright-easter-egg`)
- **Entry:**
  1. Set **`SET -> My Station -> My Call Sign -> MY1`** so the 12-byte EEPROM field `0x187C7` equals **`"   THGIRYPOC"`** (`"COPYRIGHT   "` reversed: 8-char callsign = `"   THGIR"` [3 leading spaces + `THGIR`], 4-char note = `"YPOC"`).
  2. Power OFF to standby (`0xD613 == 1`).
  3. Hold **EXACTLY** **`[MPAD] + [MIC/RF PWR] + [P.AMP/ATT] + [QUICK]`** (zero other panel keys pressed: `(0xB5B6&0xE0)==0x80`, `0xB5B7==0x11`, `(0xB5B8&0xEE)==0x04`) + **`[POWER]`**.
- **Screen & Serial Output:** Sets `0xD5B7 = 4` -> `copyright_screen_loop` (`0xFFF1C280`), XOR-`0x55` decodes ROM `0xFFF9B467` -> **`"ICOM INC. (C)2013"`** on opening page `0x1D`, and transmits `FE 03 B8 "ICOM INC. (C)2013\r\n" FD` on SCI1 every 500 ms.
- **Exit:** Power OFF (remember to restore MY1 call sign afterward). | **Safety:** **Safe** | **Status:** Undocumented / Hidden.
- **Firmware Evidence:** `combo_copyright_screen` (`0xFFF1C3DE`), `copyright_screen_loop` (`0xFFF1C280`).

### 5.13 Firmware Update Service & 5-CPU Version Display Mode (`main-firmware-update-version-screen`)
- **Entry:** Hold **`[AUTOTUNE/RX>CS] + [DR] + [XFC]`** + **`[POWER]`** — works on **BOTH cold DC boot AND standby wake** (no `0xD613` gate). Also auto-entered if Controller reports bootloader (`0xB5A8 == 3` or `0xB5A9 != 2`) or WDT reset with `FWEPROR == 0`.
- **Screen Contents:** Dedicated 2-line display via `ctrl_show_versions` (`0xFFF05DDC`):
  - Line 1: `CPU M 1.11 C x.xx DSP I x.xx`
  - Line 2: `S x.xx D x.x`
- **Behavior:** Sets `0xAAF7 = 1`, displays all 5 processor versions, blinks RX LED, and runs `update_service_loop` (`0xFFF067C5`) polling `SCI2` (`38,400 8N1`) for updater commands `00..06` (ID + Main/Controller/Sub/IF-DSP/DV-DSP flash).
- **Exit:** Power OFF. | **Safety:** **Destructive** if PC updater sends flash commands (**safe read-only version viewer** with no PC updater attached) | **Status:** Undocumented / Service.
- **Firmware Evidence:** `controller_recovery_check` (`0xFFF1C589`), `ctrl_show_versions` (`0xFFF05DDC`), `update_service_loop` (`0xFFF067C5`), `main_loader` `verify_flash_page` (`0x0000040C`).

### 5.14 Main CPU & Sub CPU Boot ROM Emergency Recovery (`main-boot-rom-recovery`)
- **Entry:** Automatic on reset if `"Icom Inc\0"` at `0xFFFFBFF0` (Main `boot_reset` `0xFFFFC586`) or `"Icom Inc"` at `0x017FF0` (Sub `boot_reset` `0x000010D2`) is missing/erased, OR when Main sends `FB 02 FE` to Sub CPU.
- **Behavior:** Main `recovery_mode_loop` (`0xFFFFC651`) blinks RX LED (LCD blank) and listens on `SCI2` (`38,400 8N1`) for `ICOM3393M` (`00`/`05` -> `01_main_loader.bin` at `0x00000280`; `PORT3.4` LOW triggers watchdog abort). Sub `boot_update_mode` (`0x00001674`) listens on clocked serial `SCI3_2` for `ICOM3393S` (`03_sub_loader.bin` at `0xFFE0FC`). DV DSP uses SPI `04 C1 33 93 FF` (stage-1 boot protected); IF DSP uses `GP7[8]` HIGH + McASP1 `0xE1` (mask-ROM protected).
- **Safety:** **Destructive** (see Section 8 bricking boundaries) | **Status:** Undocumented / Hidden.
- **Firmware Evidence:** Main `boot_reset` (`0xFFFFC586`), `recovery_mode_loop` (`0xFFFFC651`), Sub `boot_reset` (`0x000010D2`), `boot_update_mode` (`0x00001674`).

### 5.15 Serial Clone Mode & Radio-to-Radio Clone Master (`main-clone-master-mode`)
- **Entry:** Receiving CI-V clone frames (`E2..E6`) enters Clone Mode (`clone_state != 0`, page `0x17` / sentinel `0xD1` `CLONE IN / CLONE OUT`). Press touchscreen **`[SEND]`** (action `0x0123`) to initiate radio-to-radio **Clone Master** transmit (`clone_out_start` `0xFFF0D675`).
- **Navigation & Exit:** Remap table `0xFFF8B4DA` blocks every front-panel key (`0xFFFE -> 0`) except `0x0123`. Wait for completion or cycle power.
- **Safety:** **Caution** (overwrites user memories/settings on receiving radio; preserves factory calibration `0x1FC00`) | **Status:** User Manual (Obscure).
- **Firmware Evidence:** `clone_key_handler` (`0xFFF0D661`), `clone_out_start` (`0xFFF0D675`), `input_event_handler` (`0xFFF1E125`, remap `0xFFF8B4DA`).

### 5.16 Unreachable Dead ROM Features (`main-dead-gps-logger-screen`)
- **Entry:** Unreachable in stock `v1.11-E00` firmware.
- **Details:** See Section 7 below (`0x5C GPS LOGGER`, setting `0x015 Tuner Preset Memory Clear`, CI-V `1A D3`, IF DSP `0x80`/`0x81`).
- **Safety:** **Safe** (informational) | **Status:** Undocumented / Hidden.

### 5.17 Touch Screen Calibration Abort (`main-touch-calibration-cancel`)
- **Entry:** Press **ANY front-panel button** while runtime Touch Screen Calibration is active (`0xB1F0 == 2`).
- **Behavior:** Remap table `0xFFF8C27A` passes only remote-mic XFC (`0x003B`) and locked notice (`0x0018`); all other keys map via `0xFFFE -> 0x0124` (`touch_calibration_cancel` `0xFFF24337`), aborting the Controller's **4-corner (4-point) 3×3-pixel black square** calibration screen without modifying flash, sounding cancel beep (4), and returning to the SET menu.
- **Safety:** **Safe** | **Status:** User Manual (Obscure).
- **Firmware Evidence:** `touch_calibration_cancel` (`0xFFF24337`), remap `0xFFF8C27A`.

### 5.18 Runtime Long-Press, Touch-Digit & Multi-Function Shortcuts (`main-runtime-long-press-combos`)
Verified via `key_defer_short_long` (`0xFFF1EC50`: `0x7D` ticks ≈ `0.5 s` physical key; `200` ticks ≈ `0.8 s` touch):

| Shortcut | Control | Handler & Address | Behavior | Safety |
|---|---|---|---|---|
| **Multi-Function Meter** | Hold **Meter bar** (`0.8 s`) / HM-151 **Meter** (`0.5 s`) | `meter_key` (`0xFFF1EE74`) | Shows Po, SWR, ALC, COMP, VD, ID simultaneously | **Safe** |
| **RIT Add-to-Frequency** | Hold **`RIT`** (`0.5 s`) | `rit_key` (`0xFFF2168C`) | Adds RIT offset directly into VFO frequency and zeroes RIT | **Caution** |
| **PBT/RIT Clear & Swap** | Short / Hold **`CLEAR`** (`0.5 s`) | `pbt_clr_key` (`0xFFF21333`) | Short swaps knob assign; hold zeroes Twin-PBT (or RIT in DR) | **Safe** |
| **SPEECH / LOCK Swap** | Short / Hold **`SPEECH/LOCK`** (`0.5 s`) | `speech_lock_key` (`0xFFF21066`) | Short=speech, Hold=lock (inverted if `0xC2CB` ON) | **Safe** |
| **Memo Pad Write/Recall** | Short / Hold **`MPAD`** (`0.5 s`) | `memo_pad_key` (`0xFFF2234B`) | Short recalls next slot (5 or 10); hold stores current VFO | **Caution** |
| **Quick Split** | Hold **`SPLIT`** (`0.8 s` touch / `0.5 s` mic) | `split_key` (`0xFFF21865`) | Equalizes VFO A->B and shifts TX by Quick Split offset (`0xC2C1`) | **Caution** |
| **One-Touch Repeater** | Hold **`DUP`** in FM (`0.8 s` / `0.5 s`) | `duplex_key` (`0xFFF21955`) | Searches for active repeater offset automatically | **Caution** |
| **1750 Hz Tone Burst** | Press/Hold **`TONE`** while **TX in FM** | `tone_key_body` (`0xFFF20D6A`) | Region-gated (`0xAF1C b2 == 1`): sends 1750 Hz repeater burst | **Safe** |
| **Frequency Digit Holds** | Hold **MHz / kHz / 1 Hz** digits (`0.8 s` touch) | `0xFFF20A88`, `0xFFF20B0F`, `0xFFF20B71` | MHz=1 MHz quick-step; kHz=Tuning Step list; 1 Hz=1 Hz fine toggle | **Safe** |
| **Band Stacking Register** | Hold **Band Button** (`0.8 s` touch) | `band_button` (`0xFFF2223F`) | Short cycles 3 slots/band; hold opens/stores register | **Caution** |
| **Continuous Band Scope** | Hold Scope **`START`** / **`RECALL`** (`0.8 s`) | `0xFFF3AADC`, `0xFFF3ABC5` | `START` hold=continuous sweep; `RECALL` hold=restore center freq | **Safe** |
| **Sub-Page Default Reset** | Hold **`DEFAULT`** (`0.8 s`) on AGC/TONE/BW/CSQL/RTTY/Voice/Sliders | `bar_key_default` (`0xFFF3CDD6`), etc. | Resets only that active parameter to factory default | **Caution** |
| **Memory Select-All Clear** | Hold **`SELECT`** (`0.8 s`) on Memory List | `memory_select_mark_key` (`0xFFF23411`) | Prompts to clear all select-scan marks | **Caution** |
| **CW Repeat Transmit** | Hold CW **`M1..M4`** (`0.8 s`) | `keyer_send_memory_key` (`0xFFF23499`) | Transmits CW memory continuously on repeat timer | **Caution** |

### 5.19 HM-151 Remote Mic, External 4-Button Keypad & Mic UP/DN Keyer (`main-mic-hm151-ext-keypad`)
- **HM-151 (`0xAA3F..0xAA42`):** Hold **`MODE`** (`0.5 s`, `mic_mode_key` `0xFFF208AD`) toggles normal/reverse mode (`USB<->LSB`, `CW<->CW-R`, `RTTY<->RTTY-R`). **`F-1` / `F-2`** (`0xAA40 b6/b7` -> `0xC2D8`/`0xC2D9`) map to 23 actions in `0xFFF9B5ED` (None, P.AMP/ATT, AGC, NB, NR, NOTCH, RIT, AUTOTUNE, TS, MPAD, M-CLR, BANK, SPLIT, VFO A/B, DUP, TONE, COMP, TBW, METER, DR, DR TO/FROM, SCAN, VOICE T1).
- **External 4-Button Keypad:** Supported on BOTH Controller mic jack (`0xB5BA b5..b2`) and Main Unit mic jack (`0xAB04 b5..b2`). Fires Voice TX `T1–T4` (`0x92`), CW Keyer `M1–M4` (`0x73`), or RTTY `M1–M4` (`0x83`, on screens `0x12..0x14`) — **remains active even under Panel Lock** (`0xFFF8BFDA`)!
- **Mic UP/DN Paddle:** Enabling `0xC403 != 0` masks Mic `UP/DN` out of frequency stepping and routes them to the internal CW keyer paddles.
- **Safety:** **Caution** (keypad 1–4 and Voice T1 immediately key TX, even while Panel Locked) | **Status:** User Manual (Obscure).
- **Firmware Evidence:** `key_matrix_scan` (`0xFFF1DFA9`), `input_event_handler` (`0xFFF1E125`), `mic_mode_key` (`0xFFF208AD`).

### 5.20 Sub CPU Hardware Configuration Diode Matrix (`main-subcpu-diode-matrix-gating`)
Sub CPU `scan_config_diodes` (`0x00005CC0`) scans an 8×4 SMD diode matrix (`P50..P55, P20, P23` × `PA4..PA7`) at boot and sends the inverted 32-bit Destination Word in `FC 00` (`0xAF1A..0xAF1D`, fallback `0x42E3A23F`; visible read-only on the Factory Adjustment top menu):

| Destination Word Bit | Feature Gated in Main CPU (`band_plan_build` `0xFFF29371`) |
|---|---|
| `0xAF1A b7` | Enables 50 MHz band (`30.0–74.799999 MHz`) and `TX Delay 50M` menu |
| `0xAF1A b6` + `b5..b2` | Region Profile `0..10` (`0`=JP, `1`=USA+NOAA WX, `2`=EU+4m, `3`=UK, `4`=IT+4m, `5`=ES+4m, `6`=TW, `7`=KR, `8`=AU, `9`=FR, `10`=Export) |
| `0xAF1A b1` / `0xAF1B b5` | `0` = Wideband RX (`0.03–200 MHz` / `400–470 MHz`); `1` = Region-restricted RX |
| `0xAF1B b7..b6` | TX Expansion `0..3` (when `AF1A b6==1`): `0`=Full `0.1–200 / 400–470 MHz`, `1`=MARS/CAP, `2`=Extended HF/VHF/UHF, `3`=Standard amateur |
| `0xAF1B b1` | `0` = Enables **60 m band** (`5.255–5.405 MHz` RX/TX); `1` = Strips 60 m |
| `0xAF1B b0` + `0xAF1C b7` | Unless both `1`, enables **40 m extension** (`7.0–7.2 MHz`) |
| `0xAF1C b5` | `0` = Unlocks 51st CTCSS tone (`150.0 Hz`, index `0x32`); `1` = Caps at 50 tones |
| `0xAF1C b4` | Hardware-gates **Emergency Mode (4.630 MHz)** (`TUNER/CALL + POWER` & CI-V `1A D1`) |
| `0xAF1C b2` | Hardware-gates **1750 Hz Tone Burst** on `TONE` key while TX in FM |
| `0xAF1C b0` / `0xAF1D b7` | Hardware-gates **Auto Repeater** combo (`SPEECH/LOCK + P.AMP/ATT + POWER`); `b7`: `0`=USA 3-choice, `1`=JP 2-choice |

- **Safety:** **Destructive** (SMD hardware mod risks PCB damage and may violate radio regulations) | **Status:** Undocumented / Hidden.

---

## 6. Undocumented CI-V Service Commands (`1A D0..D3` & `1A E0..E5`)

Verified in `04_main_fw.bin` dispatch table `0xFFF7DB64..0xFFF7DBF4`:

| CI-V Command | Exact Function Name | Address | Payload / Requirement | Behavior | Safety |
|---|---|---|---|---|---|
| `1A D0` | `civ_1A_D0_request_mode3` | `0xFFF09BBD` | None | Executes **All Reset** (`do_all_reset` `0xFFF1C721`) remotely over CI-V / USB | **Destructive** |
| `1A D1 00/01` | `civ_1A_D1_request_mode45` | `0xFFF09BC6` | `00`=OFF, `01`=ON; needs `0xAF1C b4==1` | Remotely toggles **Emergency Mode (4.630 MHz)** (`0xC0D0 b3`); returns `FA` if unsupported | **Caution** |
| `1A D2` + ASCII | `civ_1A_D2_enter_dv_check` | `0xFFF09BED` | 16-byte `"SX-3393 DV Check"` + DV present | Enters **DV Check Mode** (`0xAAF5=1`) **without CI-V REMOTE shorting jig** | **Caution** |
| `1A D3` | `civ_1A_D3_tuner_cmd` | `0xFFF09C29` | Checks `0x8912 b1` (never set) | **Dead stub:** Serial antenna tuner test; always returns NG (`FA`) | **Safe** (dead) |
| `1A E0` + ASCII | `civ_1A_E0_enter_adjust` | `0xFFF09C4D` | 14-byte `"SX-3393 Adjust"` | Enters **Factory Adjustment Mode** (`0xD5B7=1`) **without CI-V REMOTE shorting jig** | **Destructive** |
| `1A E1` | `civ_1A_E1_leave_adjust` | `0xFFF09C73` | Active in Adjustment Mode | Exits Factory Adjustment Mode and restarts radio (`request_restart(2)`) | **Safe** |
| `1A E2 <idx>` | `civ_1A_E2_select_adjust_item` | `0xFFF09C87` | 1-byte item index (`0..107`) | Selects Factory Adjustment item remotely | **Caution** |
| `1A E3 ...` | `civ_1A_E3_adjust_execute` | `0xFFF09CB5` | Item index / execute | Starts/executes selected Factory Adjustment item remotely | **Destructive** |
| `1A E4` | `civ_read_1A_E4_adjust_status` | `0xFFF0B653` | None | Reads Factory Adjustment execution status (`busy / ok / ng`) | **Safe** |
| `1A E5 <val>` | `civ_1A_E5_write_adjust_value` | `0xFFF09CC7` | Calibration bytes | Writes raw calibration value directly into active adjustment item / EEPROM `0x1FC00` | **Destructive** |

---

## 7. Unreachable / Dead ROM Features & Easter Eggs

1. **Unreachable Screen `0x5C` — `GPS LOGGER` (`0xFFF86248` entry `0x5C`, menu `0x2D`):** Full screen descriptor, static menu (`0xFFF855F4`), settings `0x9C` (`GPS Logger`, `0xC353`) & `0x9D` (`Record Interval`, `0xC354`), and Controller LCD strings exist in ROM (leftover from sibling ID-5100 codebase), with **zero** callers or menu links in `main_cpu`.
2. **Unreachable Setting `0x015` — `Tuner Preset Memory Clear` (`0xC2C9`):** Has handler `apply_tuner_preset_clear` (`0xFFF3CAEC`) in `0xFFF81D1C` but is omitted from menu `0x15` (`TUNER`).
3. **Dead CI-V `1A D3` (`civ_1A_D3_tuner_cmd` `0xFFF09C29`):** Gated by `0x8912 b1`, which is never set anywhere in firmware.
4. **Dormant Controller USART3 Command `0xF8` (`link_rx_byte` `0x08032B8C`):** Sets `0x20001F8C b7`, which has zero readers in Controller `v1.10-000`.
5. **Dead IF DSP Commands `0x80` & `0x81` (`0x118053E8` / `0x118053C0`):** Store to `0x11816060`/`0x11816064` with zero readers; never sent by Main CPU.
6. **Sub CPU `FD` 9600-bps Serial Relay:** Transparent external tuner/accessory serial forwarding on Sub CPU alongside `FB 02 FE` bootloader entry.
7. **Dual `"ICOM INC. (C)2013"` Copyright Easter Eggs:** Both Main CPU (`combo_copyright_screen` `0xFFF1C3DE`, requiring MY1 = `"   THGIRYPOC"` + exact 4-key chord) and Controller CPU (Mode 1 `0x0806442C`, requiring `AF 0x20..0x40` + `RF/SQL 0xC0..0xE0` + exact 4-key chord) independently hide XOR-`0x55` encoded `"ICOM INC. (C)2013"` banners/beacons!

---

## 8. Safety & Bricking Boundaries Summary

| Subsystem | Non-Volatile Target | Recoverability & Bricking Hazard |
|---|---|---|
| **Factory Adjustment Mode** | Main EEPROM `0x1FC00` (248 B RF calibration) | **High Risk:** Pressing `[SET]` or CI-V `1A E3/E5` permanently overwrites factory calibration (not reset by All Reset and not backed up by user clone files). Bias items `1..11` can overheat PA finals if mis-set. Viewing top-menu info screens without pressing `[SET]` is completely safe. |
| **All Reset / CI-V `1A D0`** | Main User EEPROM (memories, call signs, settings) | **User Data Loss:** Wipes all user config without confirmation; preserves `0x1FC00` RF calibration. Back up to SD card first. |
| **Touch Screen Calibration** | Controller STM32 Bank-2 Flash `0x080BF800..0x080BFFFF` | **Moderate:** Excluded from firmware checksum (`0x08000000..0x080BF7FF`). Misaligned taps can always be fixed via power-on `[MIC/RF PWR + QUICK + POWER]`. Do not cut power during the 4th-tap flash erase/write. |
| **Main CPU Bootloader (`RX610`)** | App blocks `0..17` (`0xFFF00000..0xFFFFBFFF`); Boot blocks `18..19` (`0xFFFFC000..0xFFFFFFFF`) | **BRICKING BOUNDARY:** App flash updates are recoverable via `boot_reset` (`0xFFFFC586`). However, `01_main_loader.bin` cmd `08` (`verify_flash_page` `0x0000040C`) has a confirmed 32-bit compare bug (`0x00FFFF00` vs `0xFFFFFF00`) that erases boot blocks `18..19` on the first differing page — power loss before re-flashing `0xFFFFFFFC` bricks the Main CPU (requires external RX610 programmer). |
| **Controller Bootloader (`STM32`)** | App `0x08004000..0x080BF7FF`; Boot `0x08001000..0x08003FFF` | **BRICKING BOUNDARY:** App erase is recoverable via `boot_main` (`0x080015B8`) + Main recovery combo. Loader cmd `0x08` erases bootloader `0x08001000..0x08003FFF` on mismatch at `>= 0x08002780` — power loss bricks the Control Head (requires STM32 SWD/JTAG). |
| **Sub CPU Bootloader (`H8S/20102`)** | App flash; Boot Block 0 (`0x000000..0x003FFF`) | **BRICKING BOUNDARY:** App erase is recoverable via `boot_reset` (`0x000010D2`). `03_sub_loader.bin` cmd `08` (`compare_boot_page` `0x00FFE388`) erases Block 0 at `0x003F00` on mismatch — power loss bricks Sub CPU. |
| **DV DSP (`C5517`) & IF DSP (`C6745`)** | External SPI flash / AIS boot | **Unbrickable via normal updater:** DV DSP stage-1 boot (`0x000000..0x00FFFF`) is never erased; IF DSP uses mask-ROM AIS loader. |
