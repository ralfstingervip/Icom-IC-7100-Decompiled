# ICOM IC-7100 Reverse Engineering — Progress Log

## Project Status

- **Current Phase:** Phase 3 — Static-Analysis Polish & Radio Deep-Dive Guides
- **Phase 1 Status:** **COMPLETED** (Verified with 0 issues across all 9 targets)
- **Phase 2 Status:** **COMPLETED (100%)** (8,528 / 8,528 functions decompiled, documented, named, verified twice, and applied to all 9 IDA `.i64` databases)
- **Phase 3 Status:** **COMPLETED (100%)** (`8,145` high / `383` med / `0` low — 0 `[low]` project-wide; `2,146` IDA globals applied; named C, C99 headers, named callgraphs & 4 deep-dive guides verified; `0` documentation problems; `0` audit issues)
- **Date:** 2026-12-23

---

## Phase 1 Checklist

- [x] Initialize project workspace (`ARCHITECTURE.md`, `PROGRESS.md`)
- [x] Analyze `Firm\7100_fu_release_e5.exe` PE layout, unpacking cipher, checksums, and flashing protocol
- [x] Inspect IDA Professional 9.1 environment (70 processor modules, 6 Hex-Rays decompilers, Python 3.14.7)
- [x] Build standalone extractor (`scripts\extract_firmware.py`) and extract/verify all 8 firmware/loader blobs + unpacked C55x/AIS sections into `extracted\`
- [x] Identify exact CPU architectures, endianness, bus quirks (RX610 SW4, C55x word/byte space, C674x compact VLIW/AIS), load addresses, and memory maps
- [x] Disassemble all 9 firmware/loader targets completely in IDA Professional 9.1 with 0 orphan code instructions
- [x] Export uniform `.i64`, full `.asm`, per-function `.asm`, `functions.json`, `functions.md`, `xrefs_all.json`, `callgraph.json`, `callgraph.dot`, `strings.json`, `names.json`, `segments.json`, `summary.json`, and Hex-Rays `.c` pseudocode into `decompiled\`
- [x] Run automated audit (`scripts\audit_decompiled.py`) and finalize documentation (`decompiled\README.md`, `ARCHITECTURE.md`, `PROGRESS.md`)

---

## Phase 1 Verified Disassembly Summary

| Target | Component (Version) | Architecture | IDA Proc | Functions | Instructions | Code Bytes | Total Xrefs | Call Edges | Strings | Hex-Rays C | Orphans |
|---|---|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| `main_cpu` | Main CPU FW (`1.11-E00`) | Renesas RX610 (BE/SW4) | `rx` | 6,446 | 190,633 | 518,306 | 65,301 | 13,387 | 1,479 | N/A | 0 |
| `main_loader` | Main CPU RAM Loader | Renesas RX610 (BE/SW4) | `rx` | 11 | 323 | 880 | 98 | 12 | 0 | N/A | 0 |
| `controller_cpu` | Controller FW (`1.10-000`) | STM32F101VF Cortex-M3 | `ARM` | 549 | 47,186 | 123,352 | 14,111 | 1,617 | 2,846 | **549/549** | 0 |
| `controller_loader` | Controller RAM Loader | STM32F101VF Cortex-M3 | `ARM` | 21 | 421 | 1,012 | 184 | 23 | 0 | **21/21** | 0 |
| `sub_cpu` | Sub CPU FW (`1.00-E00`) | Renesas H8S/20102 | `h8s300a` | 209 | 4,202 | 13,364 | 1,875 | 95 | 11 | N/A | 0 |
| `sub_loader` | Sub CPU RAM Loader | Renesas H8S/20102 | `h8s300a` | 15 | 430 | 1,198 | 135 | 14 | 0 | N/A | 0 |
| `dv_dsp` | DV DSP App (`1.00-0000`) | TI TMS320VC5505/C5515 | `TMS32055` | 591 | 26,811 | 75,826 | 7,784 | 841 | 2 | N/A | 0 |
| `dv_dsp_boot` | DV DSP Stage-1 Boot | TI TMS320VC5505/C5515 | `TMS32055` | 60 | 1,505 | 4,865 | 467 | 61 | 0 | N/A | 0 |
| `if_dsp` | IF DSP FW (`1030`) | TI TMS320C6745 | `TMS320C6` | 272 | 25,868 | 90,528 | 5,517 | 284 | 19 | N/A | 0 |
| **TOTAL** | **All 9 Targets** | **5 Processors** | — | **8,174** | **297,379** | **829,331** | **95,472** | **16,334** | **4,357** | **570/570** | **0** |

- **Total Code Xrefs:** 56,371 | **Total Data Xrefs:** 39,101
- **Source Verification:** `Firm\7100_fu_release_e5.exe` verified completely untouched (`SHA-256: afd492855d6909f1...`).

---

## Chronological Activity Log

### 2026-12-16 — Phase 1 Execution
1. **Workspace & Environment Setup**
   - Cataloged `Firm\` (`7100_fu_release_e5.exe`, `RadioSch.dll`, `RadioSch.ini`) and initialized `ARCHITECTURE.md` / `PROGRESS.md`.
   - Audited **IDA Professional 9.1** (`idat.exe`): confirmed 70 processor modules (`rx`, `ARM`, `h8s300a`, `TMS32055`, `TMS320C6`, etc.), 6 Hex-Rays decompilers (including `hexarm.dll`), Python 3.14.7 runtime with `idalib`, and headless CLI gotchas (`-b` in 16-byte paragraphs, UTF-8 without BOM, `py -3.14` launcher).
2. **Installer Reverse Engineering & Firmware Extraction**
   - Disassembled `7100_fu_release_e5.exe` (Borland C++ Builder 2005 PE32) in IDA Pro 9.1 (`scripts\updater_analysis\`).
   - Identified all 8 contiguous encrypted blobs in `.data` (`VA 0x004A3750..0x006C2140`), `[start_addr, end_addr, payload]` container headers, the 27-byte running-sum XOR cipher (`sub_405908`, key `"printf.sprintf.fopen.fclose"` @ `VA 0x006C2140`), and 16-bit byte-sum checksums (`sub_4093A0`).
   - Built and executed `scripts\extract_firmware.py`: extracted all 8 decrypted blobs to `extracted\`, verified every 16-bit checksum and SHA-256 hash, unpacked both TI C55x boot tables (`boot0` 5 sections + `app` 10 sections) and all 7 TI AIS L2 RAM sections, and generated `extracted\manifest.json`.
3. **Parallel IDA Professional 9.1 Disassembly & Export**
   - Built shared exporter `scripts\ida_export_common.py` and dispatched 5 parallel disassembly pipelines covering every processor family:
     - **Main CPU & Loader (Renesas RX610):** Discovered and resolved RX600 Big-Endian `MDE=0` 32-bit word-swapped (`SW4`) code bus encoding vs raw BE data/vectors; achieved 99.96% active code coverage (`6,446` functions) on `main_cpu` and 100% (`11` functions) on `main_loader`.
     - **Controller CPU & Loader (STM32F101VF):** Disassembled 32-bit Cortex-M3 Thumb-2 with bootloader & app vector tables + Shift-JIS/font pool guards, plus 100% Hex-Rays C pseudocode decompilation (`549/549` and `21/21`).
     - **Sub CPU & Loader (Renesas H8S/20102):** Disassembled both 113-entry vector tables, bootloader trampolines, application, and exact-byte-loaded RAM flash loader (`209` + `15` functions, 100% active code coverage).
     - **DV DSP & Boot0 (TI TMS320C55x):** Verified unified byte addressing (`word_addr * 2`) and 32-slot `.ivec` format (`0xEA` + 24-bit ISR), achieving `591` + `60` functions and 0 unknown bytes across all 15 loaded sections.
     - **IF DSP (TI TMS320C6745):** Decoded all 90,528 code bytes (incl. 1,755 compact `.fphead` packets) with 0 errors; wrote custom post-analysis resolving 264 delay-slot `B/BNOP+ADDKPC` calls, 883 `MVKL/MVKH` pairs, 1,527 `DP` `.bss` accesses, all 11 `.switch` tables, and all 431 `.cinit` initializers (`272` functions, 20 MMIO peripheral bases).
4. **Verification & Documentation Finalization**
   - Fixed variable-shadowing bug in `scripts\ida_export_common.py` (line 278), cleanly re-exported `sub_cpu` and `sub_loader`, normalized `main_loader\functions.md` heading, and ran `scripts\audit_decompiled.py` confirming **0 issues across all 9 targets**.
   - Created `decompiled\README.md` and finalized `ARCHITECTURE.md` and `PROGRESS.md`.

---

## Phase 2 — Decompilation, Documentation & IDA Naming (2026-12-23)

- **Status:** **COMPLETED (100%)** — all **8,528** functions (`843,397` code bytes across all 9 targets, including 354 `extra_functions.json` entry points) have clean C, a verified description, and a meaningful name (`8,021` high / `506` med / `1` low; `0` documentation problems). Full live breakdown: `Rev Eng\PROGRESS.md`.
- **Verification completed:**
  - All **1,552 / 1,552** larger functions verified twice against C pseudocode, assembly, and raw ROM (`0` remaining in `Rev Eng\CHECKED_ONCE.md`).
  - All 40 pre-C Main CPU subsystem files (including `X1_`–`X3_`) plus the 13 highest-signal post-C files audited against post-`patch_cspec.py` C signatures and return values.
  - All 8,528 verified names and repeatable descriptions applied to all 9 IDA Pro 9.1 `.i64` databases in `decompiled\` via `scripts\apply_names_to_ida.py`.
  - All architectural corrections from `Rev Eng\NOTES.md` applied to `ARCHITECTURE.md`.
- **Result:** `Rev Eng\` with one document per subsystem (start at `Rev Eng\README.md`), clean C in `Rev Eng\pseudocode\`, and named `.i64` databases in `decompiled\`.
- **Measuring:** `py -3.14 scripts\measure_decompiled.py`
- **Closing notes & suspected firmware bugs:** `Rev Eng\NOTES.md` (nothing tested on a physical radio).

---

## Phase 3 — Static-Analysis Polish & Radio Deep-Dive Guides (2026-12-23)

- **Status:** **COMPLETED (100%)** — final live metrics from `py -3.14 scripts\measure_decompiled.py`: **8,528 / 8,528** functions (`843,397` code bytes), **100.0%** Clean C (0 flawed), **100.0%** Documented, **100.0%** Named, **`8,145` high / `383` med / `0` low** (**0 `[low]` project-wide**; `controller_cpu` 578/0/0, `if_dsp` 273/0/0, `dv_dsp` 591/0/0, `dv_dsp_boot` 60/0/0, `main_cpu` 6390/379/0), **0 documentation problems**, and `scripts\audit_decompiled.py` **0 issues** (`Firm\7100_fu_release_e5.exe` untouched).
- **Part 1 — Static-Analysis Polish & Named Artifacts:**
  - Closed ~100+ statically solvable per-subsystem open questions across all 5 CPUs, including definitively confirming `0xFFF60775` (`fop_scan_folder`) swaps `RxLog`/`QsoLog` and `0xFFF5FFF0` (`scan_prepare`) clears only 4 of `0x40` bytes.
  - Cataloged all 101 IDA-hidden TMS320C55x parallel double instructions in `Rev Eng\dv_dsp\C_hidden_parallel_instructions.md`.
  - Generated C99 headers + `symbols.json` in `Rev Eng\headers\` (`8,528` functions + `2,175` RAM/MMIO/ROM globals, `scripts\extract_globals_and_headers.py`) and applied **`2,146 / 2,159`** in-segment globals to all 9 `.i64` databases (`scripts\apply_globals_to_ida.py`, `0` collisions, `0` failures).
  - Generated fully named & annotated C pseudocode for all **8,528** functions in `Rev Eng\pseudocode_named\` (`scripts\propagate_names_to_pseudocode.py` for 7 non-C55x targets; structured C55x lift `scripts\lift_c55x_structured.py` for `dv_dsp` and `dv_dsp_boot`) and named callgraphs for all 9 targets in `Rev Eng\callgraphs\` (`8,174` nodes, `16,334` edges).
- **Part 2 — Verified Deep-Dive Reference Guides & Reproducible Tooling (`Rev Eng\guides\`):**
  - `band_region_tx_limits.md` + `band_region_tables.json` (`scripts\dump_band_region_tables.py`): all 11 region profiles, RX/TX band-edge tables, LO frequency plan, and Main/Sub TX-gating logic.
  - `civ_and_service_commands.md` + `civ_command_table.json` (`scripts\dump_civ_tables.py`): complete CI-V `0x00`–`0x28` & `1A 05` matrix, 109 factory adjustment items, and Controller service/test mode guide.
  - `inter_cpu_protocols.md` + `scripts\decode_protocols.py`: authoritative specification and standalone passive frame decoder for all 5 inter-CPU/host protocols (**33/33** `--selftest` passing).
  - `firmware_packaging_and_verification.md` + `scripts\verify_firmware_roundtrip.py`: updater PE layout, XOR cipher, checksums, C55x/AIS/RX610 SW4 formats, recovery/bricking boundaries, 6 confirmed bug binary anatomies, and read-only **100% byte-exact** round-trip verification against `Firm\7100_fu_release_e5.exe`.
