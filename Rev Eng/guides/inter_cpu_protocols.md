# IC-7100 Inter-CPU & Host Wire Protocol Specification

Authoritative cross-processor wire protocol reference synthesized from both endpoints of every link in the Icom IC-7100 firmware (`Main CPU` RX610, `Controller CPU` STM32F103, `Sub CPU` H8S/20102, `IF DSP` TMS320C6745, `DV DSP` TMS320C5517-class, and PC host updater/cloning).

## System Interconnect Overview

```mermaid
flowchart LR
    PC["PC Host (USB / CI-V)"] <-->|"SCI2: 9600/38400 8N1 (CI-V, Clone, Updater)"| MAIN["Main CPU (RX610)"]
    MAIN <-->|"SCI1: 38400 8N1 (FE..FD + FF esc)"| CTRL["Controller CPU (STM32)"]
    MAIN <-->|"Bit-bang <-> SCI3_2: Sync LSB-first (FB/FC/FD..FE)"| SUB["Sub CPU (H8S/20102)"]
    MAIN <-->|"Bit-bang <-> McASP1: 32-bit MSB-first + I2C 0x55"| IFDSP["IF DSP (C6745)"]
    MAIN <-->|"Bit-bang <-> McSPI Mode 3: len/cmd/payload/FF"| DVDSP["DV DSP (C55x)"]
```

| Link | Physical Layer | Framing & Escaping | Checksum | Primary Sources (Both Ends) |
|---|---|---|---|---|
| **1. Main ↔ Controller** | Async UART 38400 8N1, no HW flow control (RX610 SCI1 ↔ STM32 USART3) | `FE <payload> FD`; `>= 0xFD` escaped as `FF (b & 0x0F)` | None | `main_cpu/M05_controller_link_and_power.md`, `main_cpu/M06_display_map_renderer.md`, `controller_cpu/A_main_cpu_link.md`, `controller_cpu/A_screens.md`, `controller_cpu/A_bootloader.md` |
| **2. Main ↔ Sub CPU** | Clocked sync serial, 8-bit **LSB-first**, Main is clock master (PH0..PH7 ↔ SCI3_2 + IRQ1/PB5) | `FB`/`FC`/`FD` ... `FE`; `>= 0xFB` escaped as `FF (b & 0x0F)` | None | `main_cpu/M09_speech_and_sub_cpu_link.md`, `sub_cpu/main_link_and_system.md`, `sub_cpu/boot_and_flash_update.md` |
| **3. Main ↔ IF DSP** | Control: bit-bang sync 32-bit **MSB-first** (P8 ↔ McASP1). Recorder audio: I2C slave `0x55` (160 B / 10 ms) | Fixed 32-bit big-endian command/status words (no escaping) | None | `main_cpu/M03_if_dsp_link.md`, `if_dsp/host_command_link.md`, `if_dsp/audio_frame_and_outputs.md`, `if_dsp/peripherals.md` |
| **4. Main ↔ DV DSP** | SPI Mode 3 (CPOL=1, CPHA=1), 8-bit **MSB-first**, idle `0xFF`, Main master + GP12/15/16/17 | `[len][cmd][payload: len-2][0xFF]` | None | `main_cpu/M10_dv_dsp_link.md`, `dv_dsp/A_host_link.md`, `dv_dsp_boot/dv_dsp_boot.md` |
| **5. PC ↔ Main Updater & Clone** | Async UART on SCI2: Updater 38400 8N1 polled; Clone 9600/38400 8N1 | Updater: cleartext handshake → rolling-XOR encrypted `FE..FD` + `FF` esc. Clone: `FE FE <to> <from> <cmd> <data> FD` | Updater: 16-bit byte sum (`01`). Clone `E4`: 8-bit 2's comp. ICF: MD5 + `#EtcData` popcount | `main_cpu/M01_civ_port_and_update_service.md`, `main_cpu/M02_clone_and_icf_files.md`, `main_cpu/M18_bootloader.md`, `main_loader/main_loader.md`, `controller_loader/controller_loader.md`, `sub_loader/sub_loader.md` |

A standalone passive Python dissector and self-test suite for all five protocols is provided in `scripts/decode_protocols.py`.

---

## 1. Main CPU ↔ Controller CPU (Front Panel Link)

The Controller holds no radio logic; it renders a **952-byte display map** written by the Main CPU and sends back a **32-byte status block** (keys, touch, dials, potentiometers, microphone).

### 1.1 Physical Layer & Timing

- **UART:** 38400 baud, 8N1, no hardware flow control.
  - Main CPU: RX610 SCI1 (`0x88248..0x8824F`, BRR `0x4F`, SEMR `0x10` ABCS=1 at PCLK 49.152 MHz; IRQ 218 RX err, 219 RX, 220 TX empty, prio 3).
  - Controller: STM32F103 USART3 (PB10 TX, PB11 RX, IRQ 39 RXNE/TC).
- **Startup handshake:** Both ends send `FE F0 FD` every 10 ms (up to 300 ms timeout) until `FE F1 FD` arrives. Receiving `F0` replies with `F1` followed by a full dump (952-byte map from Main; 32-byte status from Controller).
- **Keep-alive:** Controller sends `FE 00 <status0> FD` after 100 ms without TX traffic.
- **Link-loss watchdog (Main):** If no valid frame arrives for more than `0x36` ticks of 4 ms (~220 ms), Main sets `0xAB19` (unless supervision `0xC431 == 0` or Controller reports mode `3` = bootloader). During normal operation `power_key_poll` triggers power-off once SD access is idle; during startup `sub_FFF1CB43` forces a WDT reset.

```mermaid
sequenceDiagram
    participant M as Main CPU (SCI1)
    participant C as Controller (USART3)
    M->>C: FE F0 FD (every 10 ms, up to 300 ms)
    C->>M: FE F1 FD
    C->>M: FE 00 [32 status bytes] FD
    C->>M: FE F0 FD
    M->>C: FE F1 FD
    M->>C: FE 00 00 [952 display-map bytes] FD
    loop Normal operation
        M->>C: FE [off_hi] [off_lo] [changed group bytes] FD
        M->>C: FE 03 AD [publish_counter] FD
        C->>M: FE [off] [changed status group] FD
        C->>M: FE 00 [mode] FD (100 ms keep-alive)
    end
```

### 1.2 Framing & Byte Escaping

- **Frame:** `0xFE <escaped_payload> 0xFD`. No length byte, no checksum.
- **Escaping (payload bytes `>= 0xFD`):**
  - `0xFD` → `0xFF 0x0D`
  - `0xFE` → `0xFF 0x0E`
  - `0xFF` → `0xFF 0x0F`
- **Receiver validation:**
  - `0xFE` unconditionally restarts frame reception.
  - After `0xFF`, ONLY `0x0D`, `0x0E`, `0x0F` are valid (decoded as `next | 0xF0`, equivalently `(next - 0x10) & 0xFF`). Any other byte drops the frame.
  - Max unescaped payload length: **Controller RX `0x3BA` (954 bytes)** = 2-byte offset + 952 map bytes; **Main RX `0x21` (33 bytes)** = 1-byte offset + 32 status bytes. Exceeding max length or UART RX error drops the frame.

### 1.3 Main → Controller Payloads

| First Byte | Format | Meaning & Controller Behavior |
|---|---|---|
| `0xF0` | `F0` | Hello / resync request. Controller replies `F1` + full 32-byte status (`00 <32B>`). |
| `0xF1` | `F1` | Reply to Controller's `F0`. Clears Controller's waiting-for-`F1` flag (`0x40`). |
| `0xF2` | `F2` | NOP (accepted and ignored by Controller). |
| `0xF8` | `F8` | Unknown command; sets bit 7 of Controller RAM `0x20001F8C`. |
| `0x00..0x03` | `<off_hi> <off_lo> <data...>` | Display-map write. `offset = (off_hi << 8) | off_lo`. Accepted iff `offset < 0x3B8` and `offset + len <= 0x3B8`. Copies into RX map `0x200017B4 + offset`. If map byte `0x007 == 2` after write, forces immediate full refresh (`0x20001FB0/FB1 = 1`). |
| `0x03 B8` | `03 B8 "ICOM INC. (C)2013\r\n"` | Copyright banner sent every 500 ms on copyright screen (`0xD5B7 = 4`; stored XOR `0x55` at `0xFFF9B467`). Dropped by Controller because `0x3B8 >= 0x3B8`. |

**Main TX 6-Group Scheduler & Controller Triple Buffering:**
Main compares working map `0xB1F0..0xB5A7` against shadow `0xB5C8..0xB97F` across 6 groups, trimming each group to the minimal `[first_changed .. last_changed]` span:

| Group | Map Offset | Length | Content |
|---:|---|---|---|
| 0 | `0x000` | `0x009` (9) | Command, LEDs, Port E outputs, dial click, brightness/backlight/contrast, display mode |
| 1 | `0x009` | `0x109` (265) | Language/scroll flags, screen ID, status line, screen body |
| 2 | `0x112` | `0x138` (312) | List rows, lower panel data |
| 3 | `0x24A` | `0x12A` (298) | Popup and message window |
| 4 | `0x374` | `0x039` (57) | Setting windows, value overlays, entry window |
| 5 | `0x3AD` | `0x00B` (11) | Publish counter (`0x3AD`), external keypad ADC windows (`0x3AE..0x3B5`), main dial speed thresholds (`0x3B6..0x3B7`) |

Sending any of Groups 1–4 increments the publish counter at `0x3AD`. Group 5 is always sent last; when the Controller sees `0x3AD` change in its RX map (`0x200017B4`), `display_buffer_commit` atomically copies RX → staged (`0x200013FC`) → active (`0x20001044`) once the painter task is idle.

**Update-Mode / Bootloader Subset (Polled SCI1):**
- `FE 00 00 01 FD`: Command Controller to jump into bootloader/update mode.
- `FE 00 01 80 FD` / `FE 00 01 00 FD`: Blink RX LED during update.
- `FE 00 04 80 80 80 FD`: Set mid LED brightness / backlight / contrast.
- `FE 00 07 02 FD` + `FE 00 09 <66 chars> FD`: Switch to two-line text display (33 chars at `0x009`, 33 chars at `0x02A`).
- Controller bootloader answers `FE F0 FD` with `FE F1 FD` + `FE 00 03 FD` (mode `3` = bootloader).

### 1.4 952-Byte Display Map Layout (`0x000..0x3B7`)

Address rule: `Main RAM = 0xB1F0 + offset`, `Controller Active RAM = 0x20001044 + offset` (`Controller = Main + 0x1FFF5E54`).

| Offset | Main RAM | Ctrl RAM | Field / Bitfields |
|---|---|---|---|
| `0x000` | `0xB1F0` | `0x20001044` | **Command:** `0`=none, `1`=enter firmware update/bootloader, `2`=touch calibration |
| `0x001` | `0xB1F1` | `0x20001045` | **LEDs:** `b7`=RX, `b6`=TX, `b5`=PBT, `b4`=RIT |
| `0x002` | `0xB1F2` | `0x20001046` | **Port E outputs:** `b7..b1` = PE0, PE1, PE7, PE8, PE9, PE10, PE15 |
| `0x003` | `0xB1F3` | `0x20001047` | **Dial config:** `b7`=dial click mode |
| `0x004` | `0xB1F4` | `0x20001048` | **LED brightness** (`0..255`) |
| `0x005` | `0xB1F5` | `0x20001049` | **LCD backlight** (`0..255`) |
| `0x006` | `0xB1F6` | `0x2000104A` | **LCD contrast** (`0..255`) |
| `0x007` | `0xB1F7` | `0x2000104B` | **Display mode:** `1`=normal screens, `2`=two-line text message (line 1 at `0x009`, line 2 at `0x02A`) |
| `0x008` | `0xB1F8` | `0x2000104C` | Reserved / padding |
| `0x009` | `0xB1F9` | `0x2000104D` | **Font/scroll flags** (mode 1): `b7`=Japanese font, `b6`=Japanese texts, `b5`=bold, `b4`=scroll speed (or line 1 text in mode 2) |
| `0x00A` | `0xB1FA` | `0x2000104E` | **Controller Screen / Page ID (`1..32`):** see Screen ID table below |
| `0x027` | `0xB217` | `0x2000106B` | **Screen body start.** On full menu pages: 16-bit LE title index (`0x027..0x028`). On Page 1 (Main VFO): `b7`=TUNE, `b6..4`=TX/dashed-TX/LMT/HOT, `b3`=`L` icon, `b2..1`=SD card icon |
| `0x028` | `0xB218` | `0x2000106C` | **Page 1 & 2:** `b7..6`=GPS icon state (0 off, 3 valid, 1/2 blink), `b5`=GPS alarm bell, `b4..0`=keyer/voice mem (Page 1: 1–4 M1–M4, 5–8 T1–T4; Page 2: 1–4 voice) |
| `0x029` | `0xB219` | `0x2000106D` | **Page 1:** `b7`=AUTO TUNE, `b6..5`=tuning step mark, `b4..3`=VOX/BKIN/F-BKIN, `b2..0`=P.AMP/P.AMP1/P.AMP2/ATT. **Page 2 (DR):** `b5..4`=DSQL/CSQL |
| `0x02A` | `0xB21A` | `0x2000106E` | **Page 1:** `b7..5`=AGC (S/M/F/OFF), `b4`=WX alert, `b3`=PRIO, `b2..1`=VSC/BK/EMR, `b0`=RIT. **Page 2 (DR):** `b7`=tuning step, `b0`=WX alert (also mode-2 line 2 text) |
| `0x02B..0x030` | `0xB21B..B220` | `0x2000106F..74` | **Page 1:** RIT offset text (6 chars). **Page 2 (DR):** `0x02B` (`b7..5`=meter kind), `0x02C..0x02E` (meter bar + 2 peaks), `0x030` (touched field) |
| `0x031..0x034` | `0xB221..B224` | `0x20001075..78` | **Page 1:** `0x031` (`b7`=COMP, `b6`=NB, `b5`=NR, `b4..3`=AN/MN, `b2..0`=meter kind 1 Po/2 SWR/3 ALC/4 COMP); `0x032..0x034` = meter bar + 2 peaks. **Page 2 (DR):** `0x031..0x035` = clock `hhmm`+colon |
| `0x035..0x039` | `0xB225..B229` | `0x20001079..7D` | **Page 1:** Clock `hhmm` + colon state. **Page 2 (DR):** `0x036` (`0xB226`) DR flags (`b7`=line order, `b6..5`=highlight, `b4..3`=small box type), `0x037`=TO type, `0x038`=TO empty, `0x039..0x048`=TO name (16B) |
| `0x03A` | `0xB22A` | `0x2000107E` | **Page 1:** `b7..5`=Tone mode (1 TONE, 2 TSQL, 3 DTCS, 4 DSQL, 5 CSQL), `b2..1`=select star/BLANK, `b0`=memory name valid |
| `0x03B` | `0xB22B` | `0x2000107F` | **Page 1:** `b7..5`=VFOA/VFOB/MEMO/CALL, `b4..3`=DUP-/DUP+, `b2..1`=144/430 |
| `0x041..0x050` | `0xB231..B240` | `0x20001085..94` | **Page 1:** Memory name (16 chars). **Page 2 (DR):** `0x049..0x050`=TO callsign (8B) |
| `0x051..0x053` | `0xB241..B243` | `0x20001095..97` | **Page 1:** `b7`=filter shown, `b6..4`=FIL1–3, `b3`=passband graphic w/ shifts, `b0`=SPLIT. **Page 2 (DR):** `0x052`=FROM valid (0 name, 1 call, 2 freq), `0x053..0x062`=FROM name (16B) |
| `0x054..0x055` | `0xB244..B245` | `0x20001098..99` | **Page 1:** Mode, data flag, per-group digit style |
| `0x057..0x05F` | `0xB247..B24F` | `0x2000109B..A3` | **Page 1:** 9 frequency characters (3 MHz, 3 kHz, 3 Hz) |
| `0x060..0x061` | `0xB250..B251` | `0x200010A4..A5` | **Page 1:** Alternate text flag (`0x060`) & alternate text (`0x061+`, e.g. WX/ALT) |
| `0x067` | `0xB257` | `0x200010AB` | **Page 1:** Touched field (`1`=mode, `2`=filter, `3..5`=MHz/kHz/Hz). **Page 2 (DR):** `0x063..0x06A`=FROM callsign (8B), `0x06B..0x074`=repeater freq (10B), `0x075`=SKIP, `0x076+`=small box |
| `0x07E..0x096` | `0xB26E..B286` | `0x200010C2..DA` | **Function key captions:** 5 × 5-character F-key labels |
| `0x098` | `0xB288` | `0x200010DC` | **Lower panel ID (`0x00..0x13`):** see Lower Panel table below |
| `0x09D` | `0xB28D` | `0x200010E1` | **Panel height variant** (from Screen Table 1 flags `b5..4`) |
| `0x09E..0x0B1` | `0xB28E..B2A1` | `0x200010E2..F5` | **Panel status/title line** (20 characters) |
| `0x0B2..0x111` | `0xB2A2..B301` | `0x200010F6..1155` | **Lower panel body:** setting bar (`0x0C6` enable, `0x0C7` bar 0–60, `0x0C8` value text), multi-meter (13 bytes at `0x0B2`), RTTY FFT/threshold, filter record, voice/keyer/DTMF panel fields |
| `0x112..0x249` | `0xB302..B439` | `0x20001156..128D` | **Group 2:** List rows (e.g. 78B memory rows, RTTY 8×22 text lines), GPS status (`0x112+`), text page (`0x117+`) |
| `0x24A..0x31B` | `0xB43A..B50B` | `0x2000128E..135F` | **Group 3 — Popup:** `0x24A` = Popup ID (`0`=none, `1`=quick menu [number at `0x24F`/`0x20001293`], `2`=candidate list, `3`=char-mode, `4`=kuten, `5`=RX info) |
| `0x31C..0x373` | `0xB50C..B563` | `0x20001360..13B7` | **Group 3 — Message window:** `0x31C` = Message window ID + body |
| `0x374..0x382` | `0xB564..B572` | `0x200013B8..13C6` | **Group 4 — Setting / Value Overlay:** `0x374` = Overlay ID (`1`=BW/shift 13B, `2`=RIT, `3`=SSB TBW, `4`=tone, `5`=short notice [`0x375`=notice ID, e.g. `0x00`=AUTO POWER OFF, `0x0B`=POWER OFF]); payload at `0x375+` |
| `0x383..0x3AC` | `0xB573..B59C` | `0x200013C7..13F0` | **Group 4 — Entry window & ticker:** `0x383` = Entry window ID; D-STAR received-call ticker |
| `0x3AD` | `0xB59D` | `0x200013F1` | **Group 5 — Publish / change counter** (triggers Controller triple-buffer commit) |
| `0x3AE..0x3B5` | `0xB59E..B5A5` | `0x200013F2..13F9` | **External keypad ADC windows:** 4 × `(lo, hi)` thresholds |
| `0x3B6..0x3B7` | `0xB5A6..B5A7` | `0x200013FA..13FB` | **Main dial speed thresholds** (2 bytes) |

**Controller Screen / Page IDs (`0x00A`, values `1..32`):**

| ID | Page | ID | Page | ID | Page | ID | Page |
|---:|---|---:|---|---:|---|---:|---|
| `0x01` | Main VFO / Memory / Call | `0x09` | Grouped name list (4 rows) | `0x11` | GPS symbol editor | `0x19` | Voice player |
| `0x02` | D-STAR DR screen | `0x0A` | Value adjust (`-`/`+`, 7 chars) | `0x12` | Text entry keypad (70 chars) | `0x1A` | Voice recorder |
| `0x03` | Direct frequency entry | `0x0B` | Two-field value adjust + SET | `0x13` | DV RX call history list | `0x1B` | GPS position |
| `0x04` | Band select keypad | `0x0C` | Date setting (Y/M/D/weekday) | `0x14` | DV RX call history detail | `0x1C` | Received GPS / msg detail |
| `0x05` | Menu list (4 rows) | `0x0D` | Value adjust with 102 px bar | `0x15` | Message page (`*` subst.) | `0x1D` | Opening / splash screen |
| `0x06` | Menu item detail (4 rows) | `0x0E` | Operating-mode checkboxes | `0x16` | Message page (plain 70 chars) | `0x1E` | Large startup notice (RIT/RF/APO) |
| `0x07` | Set-mode option list | `0x0F` | NMEA sentence checkboxes | `0x17` | Cloning screen | `0x1F` | GPS status & sky view |
| `0x08` | Numbered name list (4 rows) | `0x10` | GPS symbol choice (4 rows) | `0x18` | SD card information | `0x20` | Text page (7×26 chars) |

**Lower Panel IDs (`0x098`, values `0x00..0x13`, drawn on Pages 1 & 2):**
`0x00` M-1/2/3 & D-1/2 · `0x01` Tuning Step (TS) · `0x02` MODE · `0x03` Split/Duplex TX freq/offset · `0x04` Service Mode · `0x05` AGC · `0x06` MIC/RF or KEY/PITCH · `0x07` Digital Filter (FIL) · `0x08` Setting-with-bar (COMP/NB/NR/VOX/BK-IN/TONE/DSQL) · `0x09` RTTY Decode · `0x0A` Multi-Function Meter · `0x0B` Manual Notch · `0x0C` SWR Graph · `0x0D` SCAN · `0x0E` Band Scope · `0x0F` KEYER SEND · `0x10` MEMO/MW · `0x11` RTTY Memory · `0x12` DTMF · `0x13` VOICE TX.

### 1.5 Controller → Main Payloads & 32-Byte Status Block

| Payload | Meaning / When Sent |
|---|---|
| `F0` | Startup hello (every 10 ms up to 300 ms). Main replies `F1` + full 952-byte map and resets transient status fields. |
| `F1` | Reply to Main's `F0`. |
| `<off> <data...>` | Status-block write (`off` in `0x00..0x1F`, `off + len <= 0x20`). Copied to Main `0xB5A8 + off`. Grouped via tables `0x08032D88/DA8` so multi-byte fields (`14..16`, `17..18`, `1E..1F`) travel atomically. |
| `00 <status0>` | 100 ms keep-alive (also sent as `00 03` by bootloader after `F1`). |
| `50 "ICOM INC. (C)2013"` | Sent every 500 ms while `status[0] == 1` (update mode; stored XOR `0x55` at `0x08032D74`). Ignored by Main (`0x50 >= 0x20`). |

**32-Byte Status Block (`Main 0xB5A8..0xB5C7` / `Controller 0x20001E24..0x20001E43`):**

| Offset | Size | Content |
|---|---:|---|
| `0x00` | 1 | Controller mode: `0`=normal, `1`=firmware update, `3`=bootloader, `4`=touch calibration, `5..8`=factory test entries |
| `0x01..0x0D` | 13 | Reserved / internal status bytes |
| `0x0E` | 1 | Direct GPIO keys on PB5–PB7 (`b5..b7`, `1`=pressed; `b6`=XFC key) |
| `0x0F..0x10` | 2 | 16 panel keys decoded from 4 ADC resistor ladders |
| `0x11` | 1 | Digital inputs: `b0`=PA8, `b1`=PA12, `b2`=PD2, `b3`=mic present (PA11), `b4`=PA4, `b5`=PA5, `b7`=mic data active |
| `0x12` | 1 | Mic UP (`b7`), Mic DOWN (`b6`), external keypad keys (`b5..b2`) |
| `0x13` | 1 | Raw 8-bit ADC level of mic/external keypad ladder |
| `0x14..0x16` | 3 | Touch result: `0x14`=window code, `0x15`=page, `0x16`=item under finger |
| `0x17..0x18` | 2 | Main dial counter: 16-bit **big-endian**, free-running |
| `0x19` | 1 | Main dial speed class (`0..2`) |
| `0x1A..0x1B` | 2 | Two 8-bit free-running rotary encoder counters |
| `0x1C..0x1D` | 2 | Two 8-bit potentiometer readings |
| `0x1E..0x1F` | 2 | Remote-control microphone key code |

---

## 2. Main CPU ↔ Sub CPU (Synthesizer / Analog Control Link)

The Sub CPU (Renesas H8S/20102) controls the DDS/VCO synthesizers, band TX-level DAC (`DA0`), cooling fan DAC (`DA1`), and rear-panel sense lines (`Port 6`).

### 2.1 Physical Layer, Handshake & Timing

- **Signaling:** Clocked synchronous serial, 8-bit, **LSB first**. Main CPU is always clock master (bit-banged `subcpu_shift_out_lsb` / `subcpu_shift_in_lsb`); Sub CPU uses hardware `SCI3_2` + DTC.
- **Pinout:**

| Main CPU Pin | Direction | Sub CPU Pin | Role |
|---|:---:|---|---|
| `PH0` | → | `P25 / SCK3_2` | Serial clock (Main master) |
| `PH1` | ← | `P27 / TXD_2` | Sub → Main data; idle low = Sub requests to transmit |
| `PH2` | → | `P26 / RXD_2` | Main → Sub data; pulled low = Main ready to receive |
| `PH5` | → | `P11 / IRQ1` | Main transmit request (active low for entire frame) |
| `PH6` | ← | `PB5` | Sub ready / acknowledge (active low) |
| `PH7` | → | `RES` | Sub CPU hardware reset (210 ms pulse) |

- **Timing (TPU3 counts at 3.072 MHz):**
  - Normal handshake timeout: `0x7800` (~10 ms); wake frame (`FB 01 FE`) timeout: `0xC000` (~16 ms).
  - Pre-RX settle delay: `0x99` (~50 µs); inter-byte RX pacing: `3` counts (~1 µs).

### 2.2 Framing & Byte Escaping

- **Frame:** `<start> <escaped_payload> 0xFE`, where `<start>` is `0xFB`, `0xFC`, or `0xFD`. No checksum.
- **Escaping (payload bytes `>= 0xFB`):**
  - `0xFB` → `0xFF 0x0B`, `0xFC` → `0xFF 0x0C`, `0xFD` → `0xFF 0x0D`, `0xFE` → `0xFF 0x0E`, `0xFF` → `0xFF 0x0F`.
  - Receiver decodes `0xFF <lo>` (`0x0B..0x0F`) as `lo | 0xF0` (`(lo + 0xF0) & 0xFF`).
  - **Asymmetry:** Sub CPU only un-escapes parameters `13` (`DA0`) and `14` (`DA1`); Main CPU un-escapes all payload bytes in `FC`/`FD` frames.
- **Buffer limits:** Sub RX DTC buffer = 21 raw wire bytes; Main RX buffer = 122 raw wire bytes (max 61 decoded bytes).

### 2.3 Main → Sub CPU Frames & Parameter Map (`0..15`)

| Frame | Meaning |
|---|---|
| `FB 01 FE` | Wake Sub CPU from software standby and start normal operation. |
| `FB 02 FE` | Enter Sub CPU firmware update mode (jumps to boot ROM `0x1674`; does not return). |
| `FC <off> <d0..dn> FE` | Write contiguous slice of the 16-byte parameter block starting at `off` (`0..15`). Main sends only the changed span. |

**16-Byte Parameter Block (`FC <off> ... FE`):**

| Offset | Size | Encoding / Bitfields |
|---|---:|---|
| `0..4` | 5 | **Frequency in Hz**, 10 packed BCD digits MSB-first (`off 0` low nibble = 100 MHz digit; `off 1..4` = 10M/1M, 100k/10k, 1k/100, 10/1 Hz) |
| `5` | 1 | **Operating mode (CI-V BCD):** `0x00`=LSB, `0x01`=USB, `0x02`=AM, `0x03`=CW, `0x04`=RTTY, `0x05`=FM, `0x06`=WFM, `0x07`=CW-R, `0x08`=RTTY-R, `0x17`=DV |
| `6` | 1 | **RTTY tones:** high nibble = mark (`0`=1275, `1`=1615, `2`=2125 Hz); low nibble = shift (`0`=170, `1`=200, `2`=425 Hz) |
| `7..8` | 2 | **CW pitch in Hz**, packed BCD MSB-first (valid `300..900` Hz; out-of-range defaults to 600 Hz on Sub) |
| `9` | 1 | **RIT flags:** high nibble `1` = negative RIT offset; low nibble `b0` = RIT enabled |
| `10..11` | 2 | **RIT offset in Hz**, packed BCD MSB-first (`0000..9999` Hz) |
| `12` | 1 | `b0` = `PB0` output pin (USB Serial Set start mode) |
| `13` | 1 | **`DA0` (PB6):** TX level / band drive DAC (`0..255`, escaped on wire if `>= 0xFB`) |
| `14` | 1 | **`DA1` (PB7):** Cooling fan drive DAC (`0..255`, escaped on wire if `>= 0xFB`) |
| `15` | 1 | **Control & one-shot flags:** `b0`=TX active, `b1`=XFC held (suppress RIT), `b2`=external 9600-baud serial RX enable (**always 0 in stock firmware** — `subcpu_external_serial_enable` at `0xFFF3DD02` has no callers), `b4`=one-shot report Port 6 inputs, `b5`=one-shot report versions + config diodes, `b6`=one-shot initialize synthesizer |

### 2.4 Sub CPU → Main Frames & Input-Report Map

| Frame | Decoded Layout & Meaning |
|---|---|
| `FC 00 <32..33 bytes> FE` | **Full identification & diode report** (stored at Main `0xD941 + off`): `0..3` = 32-bit inverted configuration diode matrix (region/destination word); `4..9` = Sub main firmware version ASCII (6 bytes, e.g. `"341E00"` → `V3.41-E00`); `10..15` = Sub updater/boot version ASCII (6 bytes, e.g. `"100E00"` → `1.00-E00`); `16..31` = 16 zero bytes; optional byte `32` = `Port 6` inputs. |
| `FC 20 <p6> FE` | **Port 6 input report** (sent on `P60`/`P61` edge or on `flag b4` request; stored at Main `0xD961`): `b0`=speaker/headphones plug, `b1`=remote mic plugged (active low), `b2`=external antenna tuner connected (active low), `b3..b5`=unknown sense bits. |
| `FD <data...> FE` | **External 9600-baud serial relay** (up to 60 decoded bytes / 122 raw wire bytes). Never emitted in stock firmware because parameter 15 `b2` stays 0. Main's ring buffer (`0xDA98`) has no overflow guard. |

---

## 3. Main CPU ↔ IF DSP (TMS320C6745 McASP1 + I2C Recorder Bus)

### 3.1 Control Link Physical Layer (McASP1)

- **Bus:** Bit-banged synchronous 32-bit words, **MSB first**, external clock and frame sync (Main CPU is master). No checksum, no escaping.
  - `P8.0` → CLK, `P8.1` → McASP1 `RBUF2` (Main → DSP), `P8.2` ← McASP1 `XBUF1` via EDMA ch 3 (DSP → Main), `P8.3` → TX frame sync, `P8.4` → RX frame sync.
  - `P8.6` ← DSP `GP7[6]`: toggles every 10 ms audio block (paces recorder I2C transfers and signals busy/ready).
  - `P9.7` → DSP `GP7[8]`: firmware-update hardware enable gate (must be high for command `0xE1` to erase flash).
- **Pacing:** Main enforces a minimum gap of `0x3D` TPU3 counts (~20 µs) between words to avoid overflowing the DSP's 256-word software RX FIFO (`isr_INT7` has no overflow check).

### 3.2 Main → IF DSP 32-Bit Command Words

Wire format: `byte3 = cmd` (`bits 31..24`), `bytes 2..0 = 24-bit payload` (`bits 23..0`).

| Cmd | Name | Payload Bitfields (`bits 23..0`) & Notes |
|---|---|---|
| `0x00` | Main flags | `b23`=TX active, `b22`=RX active, `b21`=CW sidetone key, `b20`=CTCSS TX encode, `b19`=DTCS TX encode, `b18`=CTCSS RX decode, `b17`=DTCS RX decode, `b16`=CW key, `b15`=RTTY mark/space, `b14`=NB, `b13`=NR, `b12`=ANF, `b11`=tone-out carries demod audio (RTTY), `b10`=AF unmute / squelch open, `b9`=4 ms (48-tick) IF blanking pulse (self-clearing; skipped if `b5=1`), `b8`=AGC on, `b7`=fast AGC, `b6`=manual notch, `b5`=level-meas / band-scope sweep without audio, `b4`=TX RF envelope on, `b3`=1750 Hz tone burst, `b2`=mic mute, `b1`=ACC/USB mod mute, `b0`=134.4 Hz DTCS turn-off tone |
| `0x01` | Aux flags (`flags2`) | `b4`=ACC/USB 12 kHz IF output, `b3`=use RX HPF/LPF (`0x4F`) instead of `0x40` tone EQ, `b2`=voice squelch (VSC) detector, `b1`=CW auto-tune measurement, `b0`=RX blanking hold (IF/AGC reset) |
| `0x20` | Twin-PBT filter | `b23`=shape (`0` sharp, `1` soft/rounder), `b22`=sideband mirror, `b17..9`=edge2 (9-bit, 25 Hz/step), `b8..0`=edge1 (9-bit, 25 Hz/step). Invalidates `0x21`. |
| `0x21` | Fixed filter | `b23..11`=13-bit signed shift (5 Hz/step), `b10`=shape, `b9`=sideband, `b5..0`=BW index (`1..10` = 50–500 Hz, `11..23` = FM 7 kHz, `24..29` = FM 10 kHz, `30+` = FM 15 kHz). Invalidates `0x20`. |
| `0x22` | Mode & CW/SSB TX | `b23..16`=TX mode, `b15..8`=RX mode, `b5..4`=CW rise time (`0`=2, `1`=4, `2`=6, `3`=8 ms), `b3..0`=SSB TX BW (`0..15`). **Mode codes:** `0x00`=USB, `0x01`=LSB, `0x02`=CW, `0x03`=CW-R, `0x04`=RTTY, `0x05`=RTTY-R, `0x0A`=AM, `0x0B`=FM narrow (FIL2/3), `0x0C`=FM normal (FIL1), `0x0D`=9600 bps FM data, `0x0F`=WFM bypass, `0x10`=DV. |
| `0x23` | RF gain & AGC | `b15..8`=RF gain (`0..255`), `b3..0`=AGC time constant index (`0..15`) |
| `0x24` | Noise blanker | `b19..16`=NB depth (`0..9`), `b15..8`=NB width/avg (`0..255`), `b7..0`=NB level (`0..255`) |
| `0x25` | Manual notch | `b23`=sign (`1`=negative), `b17..16`=width (`0..2`), `b9..0`=offset (`0..1020`, ×5 Hz) |
| `0x27` | IF gain | `b15..8`=IF gain (`0..255`), `b7..0`=band cal (stored on Main, unread by IF DSP) |
| `0x40` | Tone EQ & COMP | `b23..16`=speech comp level (`0..10`), `b15..12`=TX bass, `b11..8`=TX treble, `b7..4`=RX bass, `b3..0`=RX treble (`5` = flat) |
| `0x41` | CW pitch & RTTY | `b14..8`=CW pitch `(Hz - 300) / 5`, `b7`=RTTY twin-peak filter (TPF), `b3..2`=RTTY mark, `b1..0`=RTTY shift |
| `0x42` | Audio volumes | `b23..16`=beep volume, `b15..8`=CW sidetone volume, `b7..0`=AF volume |
| `0x43` | Beep generator | **Handled immediately inside `isr_INT7`.** `b23..16`=frequency in 10 Hz steps (`0`=stop), `b15..8`=duration (`0`=continuous) |
| `0x48` | Voice synthesizer | Sets abort flag immediately in `isr_INT7`. `b23..22`=language (`2` remapped to `3`), `b21..8`=phrase ID (`0..189`, `0`=stop), `b7..0`=level |
| `0x49` | VOX | `b23..16`=VOX gain (`0xFF`=off), `b15..8`=anti-VOX (`0xFF`=override), `b1..0`=delay (`0`=0, `1`=50, `2`=100, `3`=200 ms; Main always sends `0`) |
| `0x4A` | Mod & AF levels | `b23..16`=ACC/USB mod level, `b15..8`=ACC/USB AF out level, `b7..0`=mic gain |
| `0x4B` | Voice recorder | `b23`=play to TX, `b22`=record TX, `b21`=record RX, `b15..8`=playback level |
| `0x4C` | Noise reduction | `b3..0`=NR level (`0..15`) |
| `0x4D` | TX monitor | `b7..0`=TX monitor level (`0..255`) |
| `0x4E` | CW auto-tune target | `b6..0`=target pitch `(Hz - 300) / 5` |
| `0x4F` | RX HPF / LPF | `b9..5`=HPF (`0..24` × 100 Hz; `0` or `>24`=through), `b4..0`=LPF (`0..24` × 100 Hz; `0` or `>24`=through). Active only when `0x01 b3 = 1`. |
| `0x61` | CTCSS / DTCS | `b23..16`=CTCSS index (`0..51`; `52`/`0x34`=WX alert RX only), `b9`=DTCS polarity, `b8..0`=DTCS code |
| `0x62` | DTMF tone | `b4`=tone on, `b3..0`=DTMF digit (`0..15`) |
| `0x6B` | SINAD / sens. test | `b7..2`=target SINAD `n * 0.5 + 17.3` dB, `b1`=start/abort |
| `0x80`, `0x81` | Unused / reserved | Stored by DSP dispatcher only; never read by DSP and never sent by Main |
| `0xA0..0xAF` | Flash update byte | `b27`=last-page commit flag, `b26..16`=page number (`0..2047`), `b15..8`=byte offset (`0..255`), `b7..0`=data byte |
| `0xE0` | Version query | `b0=0` → app version (`"3060"`), `b0=1` → boot/loader version (`"1030"`) |
| `0xE1` | Begin flash update | Requires `GP7[8]` (`P9.7`) high: stops audio, erases flash `0x20000..0x3FFFF`, prepares for `0xA0..0xAF` |

### 3.3 IF DSP → Main 32-Bit Status Words

The top nibble (`bits 31..28`) identifies the message class and indexes Main's reply table at `0x42C + 4 * nibble`. DSP TX scheduler priority order: `0x00`, `0x70`, `0xF0`, `0x80`, then fallback `0x20` (TX) or `0x10` (RX).

| Top Nibble | Tag | Payload Bitfields |
|---|---|---|
| `0x0` | `0x00` Status flags | `b25` (`byte3 b1`)=CW sidetone active; `b15` (`byte1 b7`)=RF envelope non-zero, `b13` (`byte1 b5`)=voice squelch detected, `b8` (`byte1 b0`)=voice phrase playing; `b6`=beep sounding, `b5`=VOX triggered, `b4`=anti-VOX active, `b3`=9600 bps TX overload |
| `0x1` | `0x10` RX meters | `b25..16`=S-meter (`0..1023`), `b15..8`=audio block counter, `b7..0`=FM noise level |
| `0x2` | `0x20` TX meter | `b23..16`=speech compression level |
| `0x7` | `0x70` CW tuning | `b15`=measurement valid, `b9..0`=10-bit signed frequency error (`-512..+511` Hz) |
| `0x8` | `0x80` SINAD test | `b25..16`=S-meter, `b9` (`byte1 b1`)=failed, `b8` (`byte1 b0`)=busy, `b7..0`=result IF gain |
| `0xF` | `0xF0` Version reply | `b27..24`=4th version character as hex nibble (`0..F`), `b23..0`=first 3 ASCII characters (e.g. `"3060"` → `0xF0333036`, `"1030"` → `0xF0313033`) |

### 3.4 Voice Recorder Audio I2C Bus

- **Slave address:** `0x55` (7-bit):
  - **Playback (Main → IF DSP):** Write `0xAA` on Main `RIIC1` → IF DSP `I2C0`.
  - **Record (IF DSP → Main):** Read `0xAB` on Main `RIIC0` ← IF DSP `I2C1`.
- **Transfer format:** **160 bytes = 80 × 16-bit signed PCM samples @ 8 kHz** every **10 ms**, paced by toggle edges on `GP7[6]` (`P8.6`).

---

## 4. Main CPU ↔ DV DSP (D-STAR AMBE / GMSK Processor)

The DV DSP (TI TMS320C5517-class) handles D-STAR GMSK modulation/demodulation, AMBE+2 vocoding, header/slow-data framing, and BER calculation.

### 4.1 Physical Layer & Sideband Control Pins

- **Bus:** SPI Mode 3 (`CPOL=1`, `CPHA=1`), 8-bit **MSB first**, idle fill byte `0xFF`. Main CPU is master (bit-banged, paced by TPU10 at 1 byte per 45 µs; 50 µs for first byte); DV DSP is McSPI slave.
- **Signals:**

| Main CPU Pin | Direction | DV DSP Pin | Function |
|---|:---:|---|---|
| `P70` / `P71` / `P72` / `P73` | Master | McSPI CLK/MISO/MOSI/CS | Mode 3 SPI bus (`CS` active low) |
| `P74` | → | `GP16` | Sleep / wake request (7 ms wake hold) |
| `P75` | ← | `GP17` | Slow-data wanted by DSP |
| `P76 / IRQ14` | ← | `GP15` | Message available from DSP (deasserts after 4 bytes read) |
| *(audio/unused)* | ← | `GP12` | Playback buffer wanted |

### 4.2 Framing & Resync

- **Frame (both directions):** `[len] [cmd] [payload: len - 2 bytes] [0xFF]`
  - `len` includes itself and `cmd` (`len >= 2`), and **excludes** the trailing `0xFF`. Total wire length = `len + 1`.
  - No checksum.
  - **Length limits:** Main RX accepts `len` `1..0x30` (specifically 13 fixed `(len, cmd)` pairs plus `(len, 0x51)` with `len` `3..10`). DV DSP RX accepts `len` `3..0xA5` (165 bytes).
  - **Resync:** Invalid length or missing trailing `0xFF` discards bytes until `0xFF`.

### 4.3 Main → DV DSP Commands

| Len | Cmd | Payload | Status | Description |
|---:|---|---|---|---|
| `0x03` | `0x00` | `1B` (arg) | Active | Link start & version request. Gates all other commands on Main until `0E 00` arrives. |
| `0x04` | `0x01` | `m1 m2` | Active | Mode flags. **`m1`:** `b0`=TX, `b1`=end slow data (1-shot), `b2`=reset RX (1-shot), `b3`=RX on, `b4`=mic mute, `b5`=rec mute, `b7..6`=path. **`m2`:** `b0`=DV mode, `b1`=rec source TX, `b2`=record, `b3`=playback, `b4`=PCM vs AMBE, `b5`=stored only, `b6`=AMBE→speaker, `b7`=enable BER reports. |
| `0x29` | `0x03` | `39B` | Active | D-STAR TX header: `flags[3]`, `RPT2[8]`, `RPT1[8]`, `UR[8]`, `MY[12]` (8+4). |
| `0x03` | `0x05` | `1B` | Active | Digital squelch code (`0xFF` = none / off). |
| `0x08` | `0x07` | `6B` | Active | TX slow-data packet: `type[1]` + `data[5]`. |
| `0x12` | `0x30` | `16B` | Active | 8 big-endian `u16` modem parameters (defaults: `6000 0000 2AF8 000A 0050 0050 0001 0001`). |
| `0x0C` | `0x31` | `10B` | Active | 5 big-endian `u16` sync parameters (defaults: `0278 0001 0003 0005 0002`). |
| `0x04` | `0x40` | `t1 t2` | Active (bugged) | Test modes: `t1` (`0`=off, `1`=0101, `2`=PN9, `3`=normal), `t2` (`0`=off, `2`=debug replay). Blocked by Main `0xDC63` bug (see §4.5). |
| `0x04` | `0xC1` | `33 93` | Active (update) | Enter stage-1 flash loader (key `0x33 0x93`); expects `02 C1` within 10 s. |
| `0x0A` | `0xCF` | `8B` | Active (update) | Flash loader data chunk (32 frames = 256-byte page); expects `02 CE` within 30 ms. |
| `0x04` | `0x0A` | `2B` | **Unused / DSP bug** | Clock multiplier; DSP accepts but Main never sends. DSP passes key `0x040A` instead of payload and echoes `04 0B 04 0A`. |
| `0xA2` | `0x10` | `160B` | **Unused** | PCM playback audio block (DSP accepts; Main never sends). |
| `0x08` | `0x12` | `6B` | **Unused** | AMBE playback frame (Main has setter only, no sender; DSP accepts). |
| `0x04` | `0x14` | `2B` | **Unused** | Record/playback gain (DSP accepts; Main never sends). |
| `0x04` | `0x15` | `2B` | **Unused** | Speaker/mic gain (DSP accepts; Main never sends). |
| `0x04` | `0x16` | `2B` | **Unused** | Tone filters (DSP accepts; Main never sends). |
| `0x0E` | `0x22` | `12B` | **Unused** | DD (Digital Data) block TX (DSP accepts; Main never sends). |
| `0x04` | `0x20` | `2B` | **Unused (Main only)** | Main has sender; ignored by DV DSP. |
| `0x07` | `0x21` | `5B` | **Unused (Main only)** | Main has sender; ignored by DV DSP. |
| `0x03` | `0x50` | `1B` | **Unused (Main only)** | Main has sender (also blocked by `0xDC63` bug); ignored by DV DSP. |

### 4.4 DV DSP → Main Messages

| Len | Cmd | Payload | Status | Description |
|---:|---|---|---|---|
| `0x0E` | `0x00` | `12B` | Active | Version digits (`1.00`, `2.00`) + board-strap flags (`00 01 00*10` in stage-1 bootloader). |
| `0x04` | `0x02` | `s1 s2` | Active | Status. **`s1`:** `b0`=TX, `b1`=DV signal detected, `b2`=RX end, `b5`=packet loss, `b6`=playback busy. **`s2`:** RX end reason. |
| `0x2C` | `0x04` | `42B` | Active | D-STAR RX header: `flags[3]`, `RPT2[8]`, `RPT1[8]`, `UR[8]`, `MY[12]`, `CRC[2]`, `result[1]` (`b2..0`=status copy, `b3`=invalid, `b4`=rebuilt from slow data). |
| `0x03` | `0x06` | `1B` | Active | Received digital squelch code. |
| `0x08` | `0x08` | `6B` | Active | Received slow-data packet (`type[1]` + `data[5]`). |
| `0x04` | `0x09` | `2B` | Active | Bit error rate (BER) report. |
| `0x04` | `0x0B` | `2B` | Unused | Clock multiplier reply (never sent in practice; `04 0A` echoes `04 0A`). |
| `0x02` | `0xC1` | `0B` | Active (update) | Flash loader entered ACK (reply to `04 C1 33 93`). |
| `0x02` | `0xCE` | `0B` | Active (update) | Flash loader 8-byte chunk ACK (reply to `0A CF`). |
| `0x03` | `0xC0` | `1B` | Unused (Main accepts) | Accepted by Main RX whitelist; never emitted by DV DSP. |
| `0x07` | `0xCC` | `5B` | Unused (Main accepts) | Accepted by Main RX whitelist; never emitted by DV DSP. |
| `0xA3` | `0x11` | `161B` | **Unused / rejected** | PCM record block; rejected by Main RX (`len 0xA3 > 0x30`). |
| `0x08` | `0x13` | `6B` | **Broken on DSP** | AMBE record frame (see bug #3 below; not in Main RX whitelist). |
| `0x0E` | `0x23` | `12B` | **Broken on DSP** | DD block RX (see bug #3 below; not in Main RX whitelist). |
| `0x10` | `0x51` | `14B` | **Rejected by Main** | Debug report; Main RX only accepts `0x51` with `len` `3..10`. |

### 4.5 Confirmed Firmware Bugs on the DV DSP Link

1. **Main `dv_link_send_task` (`0xFFF458BE`):** Fast-path pending check tests only `0xDC61` and `0xDC62`, omitting `0xDC63`, so `04 40` (test modes) and `03 50` never transmit while `0xDC61 == 0 && 0xDC62 == 0`.
2. **Main `dv_loader_write_page` (`0xFFF45F85`):** Only detects a missing `02 CE` reply on frame 0 of each 32-frame page; reply status is not reset to `1` before frames 1..31, so subsequent timeouts are silently ignored.
3. **DV DSP `host_tx_scheduler` (`0x00012EBC`, confirmed in raw C55x asm) — Broken AMBE (`08 13`) and DD (`0E 23`) senders:** `host_queue_ambe_frame` writes 6 words into ring `+0x637`, but `host_tx_scheduler` transmits from zeroed buffer `+0x46`. Likewise, the DD sender pops 12 words into `+0x4C` but transmits from `+0x40`. Harmless in stock firmware because Main never accepts `08 13` or `0E 23`.
4. **DV DSP `04 0A` clock multiplier bug:** Handler passes command key `0x040A` instead of the 2-byte payload and replies `04 0B 04 0A`.
5. **DV DSP `A3 11` and `10 51` length mismatches:** Both exceed Main's RX length limits (`0xA3 > 0x30`, `0x10 > 10`).
6. **DV DSP stage-1 boot blank-check bug (`0x0000E406`):** Counter initializes to `100` and decrements without clamping at `0`, so the blank check fails only if *exactly* 100 bytes are non-`0xFF`.

---

## 5. PC ↔ Main CPU Firmware Updater & Cloning (`SCI2`)

Both firmware updating and cloning share `SCI2` (USB virtual COM / CI-V serial port).

### 5.1 Firmware Update Service (`38400` 8N1, Polled Half-Duplex)

#### Service Selector & Transparent Bridges

| Selector Byte | Radio Reply | Action |
|---|---|---|
| `0x00` | `0xAA` | Enter Main CPU firmware update (bootloader `M18`) |
| `0x01` | `0xAA` | Transparent bridge to Sub CPU (wakes/enters Sub update `FB 02 FE`) |
| `0x02` | `0xAA` | Transparent bridge to Controller CPU (sends `FE 00 00 01 FD` first) |
| `0x03` | `0xAA` | DSP update mode (exits service after IF DSP restart) |
| `0x04` | `0xAA` | DSP update mode (stays in service) |
| `0x05` | 36 ASCII chars | Read all firmware versions: Main (8B, e.g. `1.11-E00`), Sub (8B), Controller (8B), IF DSP (4B), DV DSP (8 hex digits) |
| `0x06` | `0xAA` | Wait 2 s, then trigger WDT reset |

**5-Byte Bridge Termination Strings:** `RESET` (2 s wait + WDT reset), `EXIT ` (leave bridge; pulses Sub `PH7` reset 210 ms), `ERROR` (abort).

#### Target Identification & Rolling-XOR Challenge-Response

Every one of the 5 programmable targets uses a 9-byte sliding-window target ID followed by the identical challenge-response handshake and rolling-XOR stream cipher:

| Target ID (9B) | Processor | Accepted Raw `c1` Codes | Flash Page Size | Checksum Flash Range |
|---|---|---|---:|---|
| `ICOM3393M` | Main CPU (RX610) | `0x1E` (CTCSS AGC), `0x28` (MSK TRAIN), `0x63` (universal) | 256 B | `0xFFF00000..0xFFFFFFFF` |
| `ICOM3393F` | Controller (STM32) | `20` (`0x14`, TSQL DTCS), `30` (`0x1E`, CTCSS AGC), `99` (`0x63`, universal) | 128 B | `0x08000000..0x080BF7FF` |
| `ICOM3393S` | Sub CPU (H8S) | `0x1E`, `0x28`, `0x63` | 256 B | `0x00000..0x17FFF` |
| `ICOM3393D` | DV DSP (C55x) | Any (unchecked) | 256 B | Total sum sent via `01` before final page |
| `ICOM3393I` | IF DSP (C6745) | Any (unchecked) | 256 B | Total sum sent via `01` before final page |

```mermaid
sequenceDiagram
    participant PC as PC Updater
    participant T as Target (M/F/S/D/I)
    PC->>T: "ICOM3393{M|F|S|D|I}" (9 bytes)
    T->>PC: 0x55
    PC->>T: 0x00
    T->>PC: 0x00
    PC->>T: c0 (random seed byte)
    T->>PC: (~c0) & 0xFF
    PC->>T: c1 (raw access code, checked before XOR)
    T->>PC: 0xAA (or 0xFF / "FF ERROR")
    Note over PC,T: Cipher init: key = c0 ^ c1, counter = 0x5D
    PC->>T: 8-byte version (MCUs reject "0.00-000"; DSPs ignore)
    T->>PC: 0xAA
    alt MCU target (M / F / S)
        PC->>T: 2-byte BE RAM loader length
        T->>PC: Echo 2-byte length
        PC->>T: Encrypted RAM loader bytes
        Note over T: Erase application flash, jump to RAM loader keeping (key, counter)
        T->>PC: 0xAA (or 0xFF)
    else DSP target (D / I)
        Note over T: Erase DSP flash (DV: 04 C1 33 93, IF: E1000000)
        T->>PC: 0xAA (or 0xFF)
    end
    loop Encrypted PC->Target packets (cleartext replies)
        PC->>T: Enc(FE <cmd> <payload> FD)
        T->>PC: 0xFB (OK) / 0xFA (error)
    end
```

**Rolling-XOR Cipher (PC → Target stream only; Target → PC replies are cleartext):**
```text
Initial state after c0/c1:  key = c0 ^ c1,  counter = 0x5D
For each received cipher byte c:
    plain   = c ^ ((key + counter) & 0xFF)
    key     = plain
    counter = (counter + 1) & 0xFF
```

#### Decrypted Update Packet Format

After rolling-XOR decryption, the stream carries framed packets `0xFE <payload> 0xFD` using the same `0xFF` escape rule as the Controller link (`0xFF 0x0D/0x0E/0x0F` → `0xFD/0xFE/0xFF`).

| Cmd | Payload | Reply | Meaning & Target Quirks |
|---|---|---|---|
| `0x00` | `a2 a1 a0 <data>` | `0xFB` OK / `0xFA` err | **Program flash page** (`256B` on M/S/D/I; `128B` on F). Controller silently skips `< 0x08001000` with `0xFB`. Main uses 24-bit FCU address (`read = addr - 0x01000000`). DV puts `"ICOM"` in last 4 bytes of final page. On error, F/S also send `ERROR` and halt. |
| `0x01` | `sum_hi sum_lo` | `0xFB` OK / `0xFA` err | **16-bit big-endian byte checksum** verification over target flash range (MCUs) or running total before final page (DSPs). |
| `0x08` | `a2 a1 a0 <data>` | `0xFB` match / `0xFA` mismatch | **Boot-page compare (MCUs only).** Triggers RAM boot-erase hook on threshold (`M`: `0x00000000` — **bug:** compares `>= 0x00FFFF00` instead of `0xFFFFFF00`; `F`: `0x20000808` at `>= 0x08002780`; `S`: `0xFFDF80` at `>= 0x3F00`). |
| `0x0F` | `mode` | `0xFB` / bridge string | **End session:** `0x00`=`RESET`, `0x01`=`EXIT `/restart (on IF DSP, non-zero restarts IF DSP only). |

---

### 5.2 Serial Cloning Protocol (`SCI2`, `9600` / `38400` 8N1)

- **Framing:** `FE FE <to> <from> <cmd> <data...> FD`. Radio address is `0xEE`; model bytes are `33 93 00 01` (either 2-byte half may be `00 00`).
- **Length limits** (counted with one `FE`, table `0xFFF9824B`): `E0`/`E2`=9, `E3`=9..10, `E4`=17..81, `E5`=16, `E8`=10..28. (`E1`, `E6`, `E7` are not accepted as incoming commands.)

| Cmd | Direction | Payload | Action |
|---|---|---|---|
| `0xE0` | → Radio | `model[4]` | Request identity; radio answers `E1`. |
| `0xE1` | Radio → | `model[4]` + `26 02` + `comment[16]` + `AF1A..AF1D` (8 nibbles) + options + `"4.12-E00"` (8B) | Identity reply (42 payload bytes). |
| `0xE2` | → Radio | `model[4]` | Request full NV image; radio streams `E3`, all `E4` records, then `E5`. |
| `0xE3` | Both | `model[4]` [+ optional `opt`] | Start of image transfer. Serial load blanks valid marks at `1FBF0`/`1E390` unless `opt == 1`. |
| `0xE4` | Both | ASCII hex: `addr[8]` + `len[2]` (`<= 0x20`) + `data[2*len]` + `csum[2]` | One data record (up to 32 bytes). Checksum: `(-sum(binary_addr_len_data)) & 0xFF`. |
| `0xE5` | Both | `"Icom Inc."` (9B) + `count_hex[2]` | End of image; `count_hex` = `record_count & 0xFF` in uppercase hex. |
| `0xE6` | Receiver → | `0x00` (OK) / `0x01` (failed) | Transfer validation result. |
| `0xE8` | Both | `model[4]` + `00 00 02 <n>` (`0`=9600, `1`=38400) or `model[4]` + `03` (stop) | Baud rate / link control. |

**NV Address Translation (`0x00000..0x1DF3F`):**
`00000..1DE7F` direct · `1DE80..1DF1F` active rotating slot (`+ A8FF * 0xA0`) · `1DF20..1DF2F → 1E380` · `1DF30..1DF3F → 1E390` (`"IcomCloneFormat3"`).

### 5.3 SD-Card `.icf` File Format & Integrity Checks

Plain ASCII with `CR LF` line endings:
```text
33930001
#Comment=<text>
#MapRev=<1 or 2>
#EtcData=<8 uppercase hex digits>
<addr8><len2><data_hex>
...
#CD=<32 hex digits MD5>
```

- **`#EtcData` 32-bit word (`0xFFF0D8E7` / `0xFFF0DA02`):**
  - Bits `22..18`: 5-bit hardware region code (validated against `0xFFF29C6C`).
  - Bits `29, 27, 26..24, 17..16, 14..13, 11..7`: hardware option bits (`AF1A..AF1D`).
  - Bits `6, 3, 0`: 3-bit population-count checksum over bits `1..30` excluding `{0, 3, 6}` (note: bit `31` is not counted in `sub_FFF0DA02`):
    ```text
    ((val >> 6) & 1) * 4 + ((val >> 3) & 1) * 2 + (val & 1) == popcount(bits 1..30 \ {3, 6}) & 7
    ```
- **`#CD` MD5 digest:** Standard MD5 over the 6-byte prefix `33 33 99 33 33 93` (`0xFFF9823C`) concatenated with the raw binary bytes (`addr[4] + len[1] + data[len]`) of every data line in file order. Header lines, `#` lines, and line endings are excluded.
