# ICOM IC-7100 Firmware Packaging, Memory Maps & Verification Guide

This guide documents the complete binary packaging of the official Icom IC-7100 Windows Firmware Update Utility Release E5 (`Firm/7100_fu_release_e5.exe`), the container and bus-encoding formats of all five processors, the bootloader preservation and bricking boundaries of every target, and the exact read-only binary anatomy of six confirmed firmware bugs.

Everything in this document is verified by the standalone read-only script [`scripts/verify_firmware_roundtrip.py`](../../scripts/verify_firmware_roundtrip.py), which re-encodes and re-packs every layer in memory (zero writes to `Firm/` or disk) and verifies 100% byte-for-byte SHA-256 identity.

> **Scope note:** This is strictly descriptive reverse-engineering documentation. It contains no regulatory modifications or out-of-band transmit unlock patches.

---

## 1. Updater PE Layout (`7100_fu_release_e5.exe`)

- **File:** `Firm/7100_fu_release_e5.exe` — 3,205,120 bytes (Borland C++ Builder 2005 PE32, `ImageBase = 0x00400000`)
- **SHA-256:** `afd492855d6909f1186803b5bdbb742408ade6308223ec60e6a4bd2f6ee924d1`
- **Section layout:** All 8 encrypted firmware/loader blobs and the 27-byte cipher key reside contiguously inside `.data` (`VA 0x004A1000`, `RawOff 0x0009FC00`, `RawSize 0x0022BC00`). There is no compression, PE resource archive, or overlay.
- **Address translation inside `.data`:** `FileOff = VA - 0x00401400`.

### 1.1 Container Format & 27-Byte XOR Stream Cipher

Each embedded blob is stored as a header followed immediately by its encrypted payload:

```text
Offset  Size  Field
0x00    4     uint32_le start_addr   (inclusive target address)
0x04    4     uint32_le end_addr     (inclusive target address; payload_len = end_addr - start_addr + 1)
0x08    N     uint8[N]  encrypted    (XOR stream ciphertext)
```

The decryption routine (`sub_405908` in `7100_fu_release_e5.exe`) resets a single-byte running accumulator `acc = 0` at the start of each blob and XORs every payload byte with `acc` after adding the next byte of the 27-byte ASCII key stored immediately after the last blob at `VA 0x006C2140` (`FileOff 0x2C0D40`):

```python
KEY = b"printf.sprintf.fopen.fclose"  # 27 bytes @ VA 0x006C2140

acc = 0
for i in range(len(buf)):
    acc = (acc + KEY[i % 27]) & 0xFF
    out[i] = buf[i] ^ acc
```

Because XOR is self-inverse, applying the exact same loop to any extracted binary re-creates the exact ciphertext stored inside `7100_fu_release_e5.exe`.

### 1.2 All 8 Embedded Blobs in `.data`

Two 2-byte zero alignment gaps (`00 00`) appear at `VA 0x004A43BE..0x004A43C0` and `VA 0x006A222E..0x006A2230` to keep the subsequent container headers 4-byte aligned. Including those 4 alignment bytes and the trailing 27-byte key, the entire 2,222,603-byte slice `VA 0x004A3750..0x006C215B` (`FileOff 0x0A2350..0x2C0D5B`) round-trips byte-for-byte against `7100_fu_release_e5.exe`.

| # | Extracted File | Target ID | PE Header VA | PE FileOff | Container Header Range | Size (B) | Checksum Mode & Range | Csum16 |
|---|---|---|---|---|---|---:|---|---|
| 1 | `01_main_loader.bin` | `ICOM3393M` | `0x004A3750` | `0x0A2350` | `0x0000027C..0x000005EB` | 880 | `raw` (full blob) | `0x4DA3` |
| 2 | `02_controller_loader.bin` | `ICOM3393F` | `0x004A3AC8` | `0x0A26C8` | `0x20000008..0x2000043F` | 1,080 | `raw` (full blob) | `0xBFF6` |
| 3 | `03_sub_loader.bin` | `ICOM3393S` | `0x004A3F08` | `0x0A2B08` | `0x00FFE0FC..0x00FFE5A9` | 1,198 | `raw` (full blob) | `0xA5BB` |
| 4 | `04_main_fw.bin` | `ICOM3393M` | `0x004A43C0` | `0x0A2FC0` | `0x00F00000..0x00FFFFFF` | 1,048,576 | `raw` (full 1 MB) | `0x7615` |
| 5 | `05_controller_fw.bin` | `ICOM3393F` | `0x005A43C8` | `0x1A2FC8` | `0x08000000..0x080BF81F` | 784,416 | `range_ff` `0x000000..0x0BF7FF` | `0xE927` |
| 6 | `06_sub_fw.bin` | `ICOM3393S` | `0x00663BF0` | `0x2627F0` | `0x00000000..0x00017FFF` | 98,304 | `raw` (full 96 KB) | `0x4ED3` |
| 7 | `07_dv_dsp_fw.bin` | `ICOM3393D` | `0x0067BBF8` | `0x27A7F8` | `0x00000000..0x0002662D` | 157,230 | `range_ff` `0x010000..0x03FFFF` | `0x79B2` |
| 8 | `08_if_dsp_fw.bin` | `ICOM3393I` | `0x006A2230` | `0x2A0E30` | `0x00000000..0x0001FF07` | 130,824 | `range_ff` `0x000000..0x01FFFF` | `0xBB74` |

### 1.3 Flash Checksum Semantics (`sub_4093A0`)

Every target checksum is an unsigned 16-bit sum of bytes modulo `0x10000`:

- **`raw` mode:** `sum(blob) & 0xFFFF`. Note that `04_main_fw.bin`'s container header stores the FCU program/erase window (`0x00F00000..0x00FFFFFF`), while the CPU reads the same 1 MB flash at `0xFFF00000..0xFFFFFFFF`.
- **`range_ff` mode:** Sums bytes over the inclusive offset range `[csum_start .. csum_end]`, padding any unwritten flash bytes beyond `len(blob)` with `0xFF`:
  - **Controller (`05_controller_fw.bin`):** sums `0x000000..0x0BF7FF` (784,384 bytes), deliberately excluding the 32-byte metadata tail `0x0BF800..0x0BF81F` (and the unshipped remainder of the last 2 KB page `0x080BF800..0x080BFFFF`).
  - **DV DSP (`07_dv_dsp_fw.bin`):** sums only the application region `0x010000..0x03FFFF` (196,608 bytes = 91,694 shipped app bytes + 104,914 `0xFF` bytes), excluding the preserved 64 KB stage-1 boot sector `0x000000..0x00FFFF`. (During a real flash update, the Main CPU patches `ICOM` into the final 4 bytes `0x03FFFC..0x03FFFF` right before writing the final page.)
  - **IF DSP (`08_if_dsp_fw.bin`):** sums `0x000000..0x01FFFF` (131,072 bytes = 130,824 shipped bytes + 248 `0xFF` bytes).

---

## 2. Processor Container & Bus-Encoding Formats

### 2.1 Renesas RX610 Big-Endian SW4 Rule (`04_main_fw.bin`, `01_main_loader.bin`)

The Main CPU (`R5F56106WNBG`) runs in RX600 Big-Endian mode (`MDE = 0`). On RX600 silicon in Big-Endian mode, the instruction-fetch unit always reads 32-bit bus words in Little-Endian byte order, whereas data reads remain Big-Endian. Consequently, the linker stores every 32-bit aligned word inside code sections byte-reversed (**SW4**: `[b0, b1, b2, b3] <-> [b3, b2, b1, b0]`), while vectors, strings, and constant tables remain raw Big-Endian:

| Segment | Virtual Address | File Offset | Size (B) | Byte Order | Contents |
|---|---|---|---:|---|---|
| `APP_RVECT` | `0xFFF00000..0xFFF00400` | `0x000000..0x000400` | 1,024 | Raw BE | 256 application relocatable vectors |
| `APP_FVECT` | `0xFFF00400..0xFFF00480` | `0x000400..0x000480` | 128 | Raw BE | 32 proxy fixed vectors (`+0x7C` = `0xFFF030C5`) |
| `APP_HDR` | `0xFFF00480..0xFFF004E4` | `0x000480..0x0004E4` | 100 | Raw ASCII | `1.11-E00`, `0.00-000`, `Smalight OS for RX600(BIG) Ver3.10` |
| `APP_CODE` | `0xFFF004E4..0xFFF7CC24` | `0x0004E4..0x07CC24` | 509,760 | **SW4** | Application RXv1 machine code |
| `APP_DATA` | `0xFFF7CC24..0xFFFA0000` | `0x07CC24..0x0A0000` | 144,348 | Raw BE | `_DTBL`/`_BTBL`, dispatch tables, constants, strings |
| `FLASH_EMPTY` | `0xFFFA0000..0xFFFFBFE8` | `0x0A0000..0x0FBFE8` | 376,808 | `0xFF` | Unused erased flash |
| `BOOT_HDR` | `0xFFFFBFE8..0xFFFFC000` | `0x0FBFE8..0x0FC000` | 24 | Raw BE | `0xFFF00400`, `0xFFF00000`, `"Icom Inc\0"` @ `0xFFFFBFF0` |
| `BOOT_DATA` | `0xFFFFC000..0xFFFFC134` | `0x0FC000..0x0FC134` | 308 | Raw BE | Bootloader strings (`CTCSS AGC`, `ICOM3393M`) & block table |
| `BOOT_CODE` | `0xFFFFC134..0xFFFFE354` | `0x0FC134..0x0FE354` | 8,736 | **SW4** | Bootloader + `ram_erase_kit` RXv1 machine code |
| `BOOT_EMPTY` | `0xFFFFE354..0xFFFFFB80` | `0x0FE354..0x0FFB80` | 6,188 | `0xFF` | Unused erased boot flash |
| `BOOT_RVECT` | `0xFFFFFB80..0xFFFFFF80` | `0x0FFB80..0x0FFF80` | 1,024 | Raw BE | 256 bootloader vectors (`INTB = 0xFFFFFB80`); vec 145 -> `0xFFF01790` |
| `OPT_MEM` | `0xFFFFFF80..0xFFFFFFD0` | `0x0FFF80..0x0FFFD0` | 80 | Raw BE | RX610 option-setting memory (`MDE`, `OFS`, ID) |
| `FIXED_VECT` | `0xFFFFFFD0..0xFFFFFFFF` | `0x0FFFD0..0x100000` | 48 | Raw BE | 12 RX610 fixed vectors (Reset `0xFFFFFFFC` = `0xFFFFC586`) |

The entire 880-byte `01_main_loader.bin` (`0x0000027C..0x000005EC`) is likewise SW4-encoded code (loaded into RAM at `0x00000280` by the bootloader).

> **Decompiler pitfall:** Any constant pool or literal data embedded inside `APP_CODE` or `BOOT_CODE` is read by the CPU as raw Big-Endian data (NOT SW4), so raw flash offset `addr - 0xFFF00000` must be read directly instead of `(addr - 0xFFF00000) ^ 3`.

### 2.2 TI TMS320C55x Boot-Table Format (`07_dv_dsp_fw.bin`)

`07_dv_dsp_fw.bin` (157,230 bytes) contains two independent TI `hex55 -boot -v5505` Big-Endian SPI boot tables separated by 60,200 bytes of `0xFF` (`0x0014D8..0x010000`):

```text
Header:
  uint16_be  magic           = 0x09AA
  uint32_be  entry_byte_addr (C55x unified byte address!)
  uint16_be  reg_count
  reg_count * { uint16_be io_reg_addr, uint16_be io_reg_val }

Repeated sections until word_count == 0x0000:
  uint16_be  word_count      (number of 16-bit words; byte_len = word_count * 2)
  uint32_be  dest_word_addr  (C55x 16-bit WORD address! byte_addr = dest_word_addr * 2)
  uint8[]    payload         (byte_len bytes)
  uint8[]    pad             (0x20 NOP bytes: pad = (8 - ((4 + byte_len) % 8)) % 8)

Terminator:
  uint16_be  0x0000
```

- **Stage-1 boot (`dv_dsp_boot`, `0x000000..0x0014D8`, 5,336 B):** Entry `0x00F2AA`, 9 PLL/EBSR I/O register writes (`0x1C00=0x173F`, `0x1C1F=0x0000`, `0x1C22=0x4000`, `0x1C20=0x2300`, `0x1C21=0x0001`, `0x1C23=0x0000`, `0x1C22=0x0000`, `0xFFFF=0xC000`, `0x1C1F=0x0001`), and 5 RAM sections (`0x007000`, `0x0078EA`, `0x007986`, `0x0079AC`, `0x007F80` word addresses -> `0x00E000..0x00FFFE` byte space).
- **Application (`dv_dsp`, `0x010000..0x02662E`, 91,694 B):** Entry `0x019A1C`, 0 register writes (stage-1 loader ignores `reg_count` and jumps through byte address `0x100`), and 10 RAM sections (`0x000060` through `0x010000` word addresses).

### 2.3 TI TMS320C6745 AIS Boot Format (`08_if_dsp_fw.bin`)

`08_if_dsp_fw.bin` (130,824 bytes) is a Little-Endian TI Application Image Script (AIS) loaded by the C6745 on-chip ROM bootloader into 256 KB internal L2 RAM (`0x11800000..0x1183FFFF`), followed by 4,664 bytes of `0xFF` (`0x01ECC8..0x01FF00`) and an 8-byte ASCII version trailer `"30601030"` (`0x01FF00..0x01FF08`):

| Offset | AIS Opcode | Command | Parameters / L2 RAM Target |
|---|---|---|---|
| `0x000000` | `0x41504954` | Magic | `"APIT"` |
| `0x000004` | `0x58535963` | `SEQ_READ_ENABLE` | Enable sequential SPI flash reads |
| `0x000008` | `0x5853590D` | `FUNCTION_EXECUTE` | `func_idx = 5`, 3 args: `0x1D000204`, `0x01060192`, `0x00000005` (PLL/clock init) |
| `0x00001C` | `0x58535901` | `SECTION_LOAD` #0 | `0x11800000..0x11816000` (90,112 B, `.text`) |
| `0x016028` | `0x58535901` | `SECTION_LOAD` #1 | `0x1181CCB0..0x11822F50` (25,248 B, `.const` floats) |
| `0x01C2D4` | `0x58535901` | `SECTION_LOAD` #2 | `0x1182AF50..0x1182D504` (9,652 B, 431 `.cinit` records) |
| `0x01E894` | `0x58535901` | `SECTION_LOAD` #3 | `0x1182DAC0..0x1182DB58` (152 B, `.const_dbl`) |
| `0x01E938` | `0x58535901` | `SECTION_LOAD` #4 | `0x1182DB58..0x1182DB80` (40 B, 9 `.pinit` constructors) |
| `0x01E96C` | `0x58535901` | `SECTION_LOAD` #5 | `0x1182DC00..0x1182DDA0` (416 B, `.vecs` / `ISTP`) |
| `0x01EB18` | `0x58535901` | `SECTION_LOAD` #6 | `0x1182DDA0..0x1182DF3C` (412 B, 11 `.switch` tables) |
| `0x01ECC0` | `0x58535906` | `JUMP_AND_CLOSE` | Entry `_c_int00 = 0x11815D00` |
| `0x01ECC8` | — | `0xFF` padding | 4,664 bytes (`0x01ECC8..0x01FF00`) |
| `0x01FF00` | — | Version trailer | `"30601030"` (8 ASCII bytes) |

### 2.4 Controller CPU (`05_controller_fw.bin`) & Sub CPU (`06_sub_fw.bin`)

- **Controller CPU (`STM32F101VF`, Little-Endian Thumb-2, 784,416 B @ `0x08000000..0x080BF81F`):**
  - `0x08000000..0x08000FFF`: Boot vector table (`SP = 0x20014000`, `Reset = 0x08001001`) + unused padding.
  - `0x08001000..0x08003FFF`: Bootloader + shared ST peripheral library (called in place by the application).
  - `0x08004000..0x080671B0`: Application (`VTOR = 0x08004000`, trailer entry `0x08066C4E`, LCD/kanji fonts `0x08005668..0x0802E240`, Shift-JIS pools `0x08045400..0x08057900`).
  - `0x080BF7F4..0x080BF7FF`: Application trailer pointers (minimum-version string, second trailer string, entry pointer `0x08066C4E`).
- **Sub CPU (`H8S/20102`, Big-Endian Advanced Mode, 98,304 B @ `0x000000..0x017FFF`):**
  - `0x000000..0x003FFF` (Block 0, 16 KB): Bootloader, 113-entry hardware vector table + 26-byte trampolines, erase table.
  - `0x004000..0x017FFF` (Blocks 1–3, 80 KB): Application (vector table at `0x004000`, entry `0x006324`, validity signature `"Icom Inc"` at `0x017FF0`, app-VT pointer `0x00004000` at `0x017FFC`).

---

## 3. Safe Recovery vs. Bricking Boundaries

All five processors separate their boot recovery path from the application image, but three of the five RAM flash loaders **can** erase and reprogram their own bootloaders if the updater issues compare command `08` and detects a difference.

| Processor | Bootloader Region | Validity Sentinel | Normal App Update | Bootloader Reprogramming & Bricking Risk |
|---|---|---|---|---|
| **Main CPU** (RX610) | `0xFFFFC000..0xFFFFFFFF` (Blocks 18–19, 16 KB) | `"Icom Inc\0"` @ `0xFFFFBFF0` (erased **first** top-down, written near last) | Bootloader erases Blocks 0–17 only; interrupted app update safely enters recovery mode on SCI2. | **High-risk window if boot differs:** `main_loader` cmd `08` (`verify_flash_page` @ `0x0000040C`) compares boot pages and calls RAM `0x00000000` (`ram_erase_kit`) to erase Blocks 18–19 on mismatch. Because of a compare bug (`0x00FFFF00` instead of `0xFFFFFF00`), it triggers on the **first** differing page (and every subsequent `08` page). Power loss between boot erase and programming `0xFFFFFFFC` bricks the radio without an external RX610 programmer. Also note vector 145 points directly to `0xFFF01790`. |
| **Controller CPU** (STM32F101VF) | `0x08000000..0x08003FFF` (16 KB) | Word @ `0x080BF7FC != 0xFFFFFFFF` (written near end) | Bootloader erases `0x08004000..0x080BF7FF` top-down; interrupted app update stays in bootloader (`FE 00 03 FD`). | **Low/Medium risk:** Pages `< 0x08001000` (hardware vector table!) are **hard-skipped** by `controller_loader` (`flash_program_page` returns OK without writing). Pages `0x08001000..0x08003FFF` are erased via cmd `08` only if a mismatch occurred and `addr >= 0x08002780`. Power loss while `0x08001000..0x08003FFF` is erased bricks the head (requires SWD/JTAG/USART1 system-ROM recovery). Also note the app calls the bootloader's peripheral library in place. |
| **Sub CPU** (H8S/20102) | `0x000000..0x003FFF` (Block 0, 16 KB) | `"Icom Inc"` @ `0x017FF0` (Block 3, erased first, written last) | Bootloader erases Blocks 3, 2, 1 (`0x004000..0x017FFF`); interrupted app update safely enters update mode. | **High-risk window if boot differs:** `sub_loader` cmd `08` (`compare_boot_page` @ `0x00FFE388`) erases Block 0 via RAM `0xFFDF80` at page `0x003F00` if any boot page differed. Between Block 0 erase and reprogramming `0x000000`, there is no reset vector (requires H8S boot-mode recovery). |
| **DV DSP** (TMS320C5517-class) | External SPI flash `0x000000..0x00FFFF` (Sector 0, 64 KB) | `"ICOM"` @ `0x03FFFC..0x03FFFF` (erased first, patched by Main CPU on last page) | Stage-1 boot erases Sectors 3, 2, 1 (`0x010000..0x03FFFF`) only. | **Unbrickable over normal updater:** `dv_dsp_boot` **never** erases Sector 0 (`0x000000..0x00FFFF`). Any interrupted or corrupt app flash leaves stage-1 boot intact and waiting for `04 C1 33 93 FF`. |
| **IF DSP** (TMS320C6745) | On-chip TI ROM bootloader (mask ROM) | None (SPI flash AIS image) | Main CPU directly commands/rewrites the external SPI flash (`E1000000`, `A000`/`A800` page words). | **Unbrickable over normal updater:** The C6745 mask-ROM AIS loader cannot be overwritten, and the Main CPU drives SPI flash programming directly. |

---

## 4. Binary Anatomy of Confirmed Firmware Bugs (Read-Only Analysis)

All six bugs below were verified directly against `extracted/04_main_fw.bin`, `extracted/05_controller_fw.bin`, and `extracted/07_dv_dsp_fw.bin` (see `Rev Eng/NOTES.md` for the full list of suspected firmware issues).

### 4.1 Main CPU — `localtime` (`0xFFF7AB17`, `M18_time_and_c_runtime.md`)

- **Bug:** Truncates `days + 6` to an unsigned 8-bit byte before taking modulo 7, causing the computed weekday (`tm_wday` at `5[r9]`) to wrap discontinuously every 256 days.
- **Exact location:** `VA 0xFFF7AB77..0xFFF7AB85` (`04_main_fw.bin` word-aligned raw slice `0x07AB74..0x07AB88`):
  - **SW4 decoded (15 B):** `71 75 06 | 5B 54 | EF 45 | FD 74 85 07 | 63 75 | 43 54`
  - **Raw flash (20 B, `0x07AB74..0x07AB88`):** `71 00 C9 38  54 5B 06 75  74 FD 45 EF  75 63 07 85  76 EF 54 43`
- **Disassembly:**
  ```asm
  FFF7AB77  71 75 06        add     #6, r7, r5      ; r5 = days + 6 (32-bit)
  FFF7AB7A  5B 54           movu.b  r5, r4          ; BUG: truncates r5 to (days + 6) & 0xFF!
  FFF7AB7C  EF 45           mov.l   r4, r5
  FFF7AB7E  FD 74 85 07     div     #7, r5          ; r5 = r4 / 7
  FFF7AB82  63 75           mul     #7, r5
  FFF7AB84  43 54           sub     r5, r4          ; r4 = ((days + 6) & 0xFF) % 7
  FFF7AB88  C7 94 05        mov.b   r4, 5[r9]
  ```
- **Root cause:** A narrow `(unsigned char)(days + 6) % 7` cast (or `uint8_t` temporary) in the C source emitted `movu.b r5, r4` (`5B 54`) instead of a 32-bit `mov.l r5, r4` (`EF 54`). Because `256 % 7 = 4`, the weekday shifts by 3 days on every 256-day boundary.

### 4.2 Main CPU — FAT 10 ms Creation Time (`0xFFF71FD9` `unix_to_fat_time` & `0xFFF762B6` `format_root_dir`)

- **Bug:** Both FAT timestamp encoders compute the 10 ms creation-time byte (`crt_time_tenth`, which should be `(seconds & 1) * 100`) by masking bit 0 of the **already-halved** packed FAT time word (`((seconds >> 1) & 1) * 100`).
- **Exact locations:**
  1. `unix_to_fat_time` @ `VA 0xFFF7205A..0xFFF72062` (`04_main_fw.bin` word-aligned `0x072058..0x072064`):
     - **SW4 decoded (9 B):** `64 13 | EF 35 | 75 15 64 | C3 85`
     - **Raw flash (12 B):** `13 64 12 08  15 75 35 EF  3F 85 C3 64`
  2. `format_root_dir` @ `VA 0xFFF7635F..0xFFF7636B` (`04_main_fw.bin` word-aligned `0x07635C..0x07636C`):
     - **SW4 decoded (13 B):** `64 13 | C5 66 17 0F | EF 35 | 75 15 64 | 83 6D`
     - **Raw flash (16 B):** `64 0E 16 66  17 66 C5 13  75 35 EF 0F  6D 83 64 15`
- **Disassembly (`0xFFF71FD9`):**
  ```asm
  FFF72047  58 05           movu.b  [sp], r5        ; r5 = tm.sec (0..59)
  FFF72049  6A 15           shar    #1, r5          ; r5 = sec >> 1
  FFF7204B  75 25 1F        and     #1Fh, r5
  FFF7204E  57 53           or      r5, r3          ; r3 = packed FAT time (bits 4..0 = sec >> 1)
  ...
  FFF7205A  64 13           and     #1, r3          ; BUG: tests bit 0 of (sec >> 1), i.e. bit 1 of sec!
  FFF7205C  EF 35           mov.l   r3, r5
  FFF7205E  75 15 64        mul     #64h, r5        ; * 100
  FFF72061  C3 85           mov.b   r5, [r8]        ; writes 100 iff (sec % 4) >= 2
  ```
- **Root cause:** Copy-pasted macro/code tested `fat_time & 1` instead of `tm.sec & 1`. Files created on seconds `2, 3, 6, 7, ...` get `+1.0 s` (`100`) instead of odd seconds `1, 3, 5, 7, ...`.

### 4.3 Main CPU — GR-FILE `buffer_release` (`0xFFF772ED`, `M17_gr_file_core.md`)

`buffer_release` contains **two** distinct bugs in the same 126-byte function:

- **Bug 1 (dead `0x420` write-through branch) @ `VA 0xFFF772FB..0xFFF77309`** (`04_main_fw.bin` word-aligned `0x0772F8..0x07730C`):
  - **SW4 decoded (15 B):** `76 25 10 0C | 76 05 10 04 | 17 | 76 05 20 04 | 21 1A`
  - **Raw flash (20 B):** `76 45 EF 64  76 0C 10 25  17 04 10 05  04 20 05 76  6D A8 1A 21`
  ```asm
  FFF772FB  76 25 10 0C     and     #0C10h, r5      ; BUG: clears bit 5 (0x0020)!
  FFF772FF  76 05 10 04     cmp     #410h, r5
  FFF77303  17              beq.s   loc_FFF7730A
  FFF77304  76 05 20 04     cmp     #420h, r5       ; UNREACHABLE: (x & 0xC10) can never equal 0x420
  FFF77308  21 1A           bne.b   loc_FFF77322
  ```
  The intended mask was `0x0C30` (preserving both `0x0010` and `0x0020`).
- **Bug 2 (NULL dereference on modify-lock release) @ `VA 0xFFF77322..0xFFF77327` & `0xFFF77354..0xFFF7735F`** (`04_main_fw.bin` word-aligned `0x077320..0x077328` and `0x077354..0x077360`):
  - **SW4 decoded (`0xFFF77322`, 6 B):** `F8 76 00 | 3E 72 00` — **Raw flash (8 B):** `76 F8 64 91  00 72 3E 00`
  - **SW4 decoded (`0xFFF77354`, 12 B):** `B9 65 | 7C 95 | 10 | 66 02 | EF 71 | 39 43 00` — **Raw flash (12 B):** `95 7C 65 B9  EF 02 66 10  00 43 39 71`
  ```asm
  FFF77322  F8 76 00        mov.l   #0, [r7]        ; zeroes handle->buf (*param_1 = NULL)
  FFF77325  3E 72 00        mov.l   #0, 8[r7]
  ...
  FFF77354  B9 65           movu.w  8[r6], r5       ; read saved buffer flags
  FFF77356  7C 95           btst    #9, r5          ; bit 9 (0x200) = modify lock active?
  FFF77358  10              beq.s   loc_FFF77360
  FFF77359  66 02           mov.l   #0, r2
  FFF7735B  EF 71           mov.l   r7, r1          ; BUG: *r7 was already zeroed at 0xFFF77322!
  FFF7735D  39 43 00        bsr.w   buffer_modify_end ; reads [(*r1) + 8] -> NULL + 8!
  ```
  Because `*param_1` is cleared before testing bit 9, releasing a modify-locked buffer passes a zeroed handle to `buffer_modify_end` (`0xFFF773A0`), which dereferences `NULL + 8` (`0x00000008`).

### 4.4 Main CPU — `dv_link_send_task` Quick-Pending Check (`0xFFF458BE`, `M10_dv_dsp_link.md`)

- **Bug:** The fast-path "anything pending to send to DV DSP?" check inspects only flag bytes `0x0000DC61` and `0x0000DC62`, omitting `0x0000DC63`.
- **Exact location:** `VA 0xFFF458F8..0xFFF45909` (`04_main_fw.bin` word-aligned `0x0458F8..0x04590C`):
  - **SW4 decoded (18 B):** `FB 42 61 DC 00 00 | 58 45 | 61 05 | 18 | B0 4D | 61 05 | 3A 8C 00`
  - **Raw flash (20 B):** `DC 61 42 FB  45 58 00 00  B0 18 05 61  3A 05 61 4D  32 FB 00 8C`
- **Disassembly:**
  ```asm
  FFF458F8  FB 42 61 DC 00 00  mov.l  #0DC61h, r4
  FFF458FE  58 45              movu.b [r4], r5        ; test 0xDC61
  FFF45900  61 05              cmp    #0, r5
  FFF45902  18                 bne.s  loc_FFF4590A
  FFF45903  B0 4D              movu.b 1[r4], r5       ; test 0xDC62
  FFF45905  61 05              cmp    #0, r5
  FFF45907  3A 8C 00           beq.w  loc_FFF45993    ; BUG: returns early without testing 2[r4] (0xDC63)!
  ```
- **Root cause:** A third pending-request bitmask byte (`0xDC63`, holding DV commands `04 40` test modes and `03 50`) was added to the dispatch table below `0xFFF4590A` without extending the early-out guard above it. Requests queued solely in `0xDC63` stay stalled until a bit in `0xDC61` or `0xDC62` is also raised.

### 4.5 Controller CPU — `draw_text_double_size` (`0x08004D84`, `A_lcd_and_text_engine.md`)

- **Bug:** Sets glyph draw scale `R5 = 2` for plain fonts (`font_id` not in `{6, 7, 8, 9}`) but branches over the `var_2C = 2` x-advance multiplier assignment, leaving `var_2C = 1`.
- **Exact location:** `VA 0x08004DCA..0x08004DD1` (`05_controller_fw.bin` offset `0x004DCA`) and skipped block `VA 0x08004DE4..0x08004DE9` (`0x004DE4`):
  - **Raw Thumb-2 (`0x004DCA`, 8 B):** `09 2C | 18 BF | 02 25 | 0E D1`
  - **Raw Thumb-2 (`0x004DE4`, 6 B):** `02 20 | 07 90 | 02 E0`
- **Disassembly:**
  ```asm
  08004D9C  01 20           MOVS    R0, #1
  08004D9E  07 90           STR     R0, [SP, #0x1C]     ; var_2C = 1 (x-advance multiplier)
  ...
  08004DCA  09 2C           CMP     R4, #9              ; font_id != 6,7,8,9 (plain fonts)
  08004DCC  18 BF           IT      NE
  08004DCE  02 25           MOVNE   R5, #2              ; glyph blitter scale = 2x
  08004DD0  0E D1           BNE     loc_8004DF0         ; BUG: skips var_2C = 2 at 0x08004DE4!
  ...
  08004DE4  02 20           MOVS    R0, #2              ; reached ONLY by font_id 8 and 9
  08004DE6  07 90           STR     R0, [SP, #0x1C]     ; var_2C = 2
  ...
  08004E8C  07 9A           LDR     R2, [SP, #0x1C]     ; R2 = var_2C (1 for plain fonts!)
  08004E8E  02 FB 01 00     MLA.W   R0, R2, R1, R0      ; x += var_2C * (glyph_w + spacing)
  ```
- **Root cause:** Plain double-size glyphs are rendered at 2x width by `draw_glyph` (`0x080045D4`) using `R5 = 2`, while the cursor advances by only `1 * (w + spacing)`, causing adjacent characters in multi-character plain 2x strings to overlap by half a glyph width.

### 4.6 DV DSP — `host_tx_scheduler` AMBE & DD Ring-Buffer Bugs (`0x00012EBC`, `A_host_link.md`)

Traced directly in raw TI C55x assembly (confirming no hidden parallel instructions exist at either site), `host_tx_scheduler` has two unfinished ring-buffer senders sharing the base struct `0x7E04` (word address `0x3F02`, inside `app_sec05` at `07_dv_dsp_fw.bin` payload offset `0x0114C8` = byte address `0x010000`):

1. **DD data sender (`0E 23`, bit 8 of `0x8AE0`) @ byte VA `0x012F57..0x012F7F`** (`07_dv_dsp_fw.bin` file `0x01441F..0x014447`):
   - **Raw C55x bytes (`0x01441F`, 6 B):** `14 40 84 | 14 4C A4`
   - **Raw C55x bytes (`0x01443F`, 9 B):** `B4 6F 01 07 | 4C 0B | 80 65 14`
   ```asm
   00012F57  14 40 84        aadd    #40h, AR0           ; AR0 = base + 0x40 (passed to host_send_item)
   00012F5A  14 4C A4        aadd    #4Ch, AR2           ; AR2 = base + 0x4C (copy destination!)
   ...
   00012F77  B4 6F 01 07     amar    *+AR3(#107h)        ; source = DD ring slot at base + 0x107 + idx*12
   00012F7B  4C 0B           rpt     #0Bh                ; repeat 12 times
   00012F7D  80 65 14        mov     *AR3+, *AR2+        ; copies 12 words into base + 0x4C
   ...
   00012F91  22 64           mov     T2, T0
   00012F93  08 FF 03        call    host_send_item      ; BUG: transmits from AR0 (base + 0x40), not +0x4C!
   ```
2. **AMBE frame sender (`08 13`, bit 7 of `0x8AE0`) @ byte VA `0x012FBF..0x012FC6`** (`07_dv_dsp_fw.bin` file `0x014487..0x01448E`):
   - **Raw C55x bytes (`0x014487`, 8 B):** `14 46 84 | 23 64 | 08 FE D2`
   ```asm
   00012FBF  14 46 84        aadd    #46h, AR0           ; BUG: points at always-zero base + 0x46,
   00012FC2  23 64           || mov  T2, T0              ;      never reading the +0x637 AMBE ring (+0x668 unused)
   00012FC4  08 FE D2        call    host_send_item      ; sends 6 zero words for frame 08 13
   ```
- **Impact:** Neither `0E 23` (DD) nor `08 13` (recorded AMBE) transmits the buffered ring payload. Both are benign on a stock IC-7100 because the Main CPU ignores those two reply types.

---

## 5. Running the Round-Trip Verifier

```powershell
py -3.14 scripts/verify_firmware_roundtrip.py
```

The script exits with code `0` only if:
1. `Firm/7100_fu_release_e5.exe` matches its exact size (`3,205,120` B) and SHA-256 (`afd49285...`).
2. All 8 re-encoded containers + 4 alignment zero bytes + 27-byte key match `Firm/7100_fu_release_e5.exe` (`VA 0x004A3750..0x006C215B`, 2,222,603 bytes) with 100% SHA-256 and byte-for-byte identity.
3. All 8 16-bit flash checksums match `extracted/manifest.json`.
4. The re-packed TI C55x `boot0` (5 sections) + `0xFF` gap + `app` (10 sections) matches `extracted/07_dv_dsp_fw.bin` (157,230 B) byte-for-byte.
5. The re-packed TI C6745 AIS stream (7 sections) + `0xFF` gap + `"30601030"` matches `extracted/08_if_dsp_fw.bin` (130,824 B) byte-for-byte.
6. The RX610 SW4 decode/re-encode round-trip on `04_main_fw.bin` and `01_main_loader.bin` matches byte-for-byte with all raw BE and SW4-decoded instruction landmarks intact.
