# ICOM IC-7100 — Complete Disassembled Firmware Index (Phase 1)

All **8 embedded firmware & RAM flash-loader blobs** (9 IDA Professional 9.1 databases total, splitting DV DSP Stage-1 Bootloader and Application) extracted from `Firm\7100_fu_release_e5.exe` have been completely disassembled, cross-referenced, and exported.

## Master Summary Table

| Target Directory | Component & Version | MCU / DSP | IDA Proc | Functions | Instructions | Code Bytes | Total Xrefs | Call Edges | Strings | Hex-Rays C | Orphans |
|---|---|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| [`main_cpu/`](main_cpu/) | Main Unit Firmware (`1.11-E00`) | Renesas RX610 (`R5F56106WNBG`) | `rx` | 6,446 | 190,633 | 518,306 | 65,301 | 13,387 | 1,479 | — | 0 |
| [`main_loader/`](main_loader/) | Main Unit RAM Flash Loader | Renesas RX610 (`R5F56106WNBG`) | `rx` | 11 | 323 | 880 | 98 | 12 | 0 | — | 0 |
| [`controller_cpu/`](controller_cpu/) | Front Controller Firmware (`1.10-000`) | ST STM32F101VF (Cortex-M3) | `ARM` | 549 | 47,186 | 123,352 | 14,111 | 1,617 | 2,846 | 549 / 549 | 0 |
| [`controller_loader/`](controller_loader/) | Front Controller RAM Flash Loader | ST STM32F101VF (Cortex-M3) | `ARM` | 21 | 421 | 1,012 | 184 | 23 | 0 | 21 / 21 | 0 |
| [`sub_cpu/`](sub_cpu/) | Sub CPU Firmware (`1.00-E00`) | Renesas H8S/20102 (`R4F20102NFA`) | `h8s300a` | 209 | 4,202 | 13,364 | 1,875 | 95 | 11 | — | 0 |
| [`sub_loader/`](sub_loader/) | Sub CPU RAM Flash Loader | Renesas H8S/20102 (`R4F20102NFA`) | `h8s300a` | 15 | 430 | 1,198 | 135 | 14 | 0 | — | 0 |
| [`dv_dsp/`](dv_dsp/) | DV DSP Application (`1.00-0000`) | TI TMS320VC5505 / C5515 | `TMS32055` | 591 | 26,811 | 75,826 | 7,784 | 841 | 2 | — | 0 |
| [`dv_dsp_boot/`](dv_dsp_boot/) | DV DSP Stage-1 Bootloader | TI TMS320VC5505 / C5515 | `TMS32055` | 60 | 1,505 | 4,865 | 467 | 61 | 0 | — | 0 |
| [`if_dsp/`](if_dsp/) | IF DSP Firmware (`1030`) | TI TMS320C6745 | `TMS320C6` | 272 | 25,868 | 90,528 | 5,517 | 284 | 19 | — | 0 |
| **TOTAL (9 targets)** | **IC-7100 Release E5** | **5 Processors** | **5 ISA Modules** | **8,174** | **297,379** | **829,331** | **95,472** | **16,334** | **4,357** | **570 / 570** | **0** |

- **Total Code Xrefs:** `56,371`
- **Total Data Xrefs:** `39,101`

---

## Uniform Per-Target Directory Layout

Every `<target>/` folder inside `decompiled\` follows the exact same structure:

| File / Folder | Description |
|---|---|
| `<target>.i64` | Complete IDA Professional 9.1 database (excluded from repository; regenerate locally with `scripts/ida_disasm_*.py`) |
| `<target>.asm` | Full flat IDA disassembly listing (excluded from repository; regenerate locally with `scripts/ida_disasm_*.py`) |
| `summary.json` | Machine-readable metrics (segments, functions, instructions, xrefs, coverage, strings) |
| `segments.json` | All memory segments with address ranges, sizes, permissions, and code/data breakdown |
| `functions.json` | Complete function metadata including callers, callees, data xrefs, and referenced strings |
| `functions.md` | Human-readable Markdown table of every function sorted by address |
| `functions/<addr>_<name>.asm` | Individual per-function assembly listing with full incoming/outgoing xref annotations |
| `xrefs_all.json` | Exhaustive database-wide code & data cross-reference table (`from`, `to`, `type`, `from_func`, `to_func`) |
| `callgraph.json` | Function-level caller/callee adjacency list |
| `callgraph.dot` | Graphviz DOT directed call graph |
| `strings.json` | All discovered ASCII/UTF-16 strings with cross-references to referencing functions |
| `names.json` | All named symbols, vector entries, MMIO registers, and labels |
| `pseudocode/` | *(ARM Cortex-M3 targets only)* Per-function `.c` files and combined `<target>_all.c` from Hex-Rays ARM |

---

## Key Entry Points & Architecture Quick Reference

- **`main_cpu` (RX610, Big-Endian MDE=0, SW4 code bus):**
  - Bootloader Reset: `0xFFFFC586` (via `FIXED_VECT` @ `0xFFFFFFFC`)
  - Application Reset: `0xFFF030C5` (via `APP_FVECT` @ `0xFFF0047C`)
  - OS: `Smalight OS for RX600(BIG) Ver3.10` (`0xFFF00492`), Version `1.11-E00` (`0xFFF00480`)
- **`main_loader` (RX610 RAM Loader):** Entry `0x0000027C` (`loader_main`, SCI2 + RX610 FCU flash programmer)
- **`controller_cpu` (STM32F101VF Cortex-M3 Thumb-2):**
  - Bootloader Reset: `0x08001000` (VT @ `0x08000000`, `SP=0x20014000`)
  - Application Entry: `0x08066C4E` (via trailer @ `0x080BF7FC`, sets `VTOR=0x08004000`), Version `1.10-000` (`0x08067170`)
- **`controller_loader` (STM32F101VF RAM Loader):** Entry `0x2000023A` (via ptr @ `0x20000008`, USART3 + XL-density dual-bank Flash programmer)
- **`sub_cpu` (H8S/20102 Advanced Mode):**
  - Bootloader Reset: `0x000010D2` (VT @ `0x000000`)
  - Application Reset: `0x00006324` (VT @ `0x004000`), Version `1.00-E00` (`0x0041C4`, `"SX3393 SUB V3.41-E00"`)
- **`sub_loader` (H8S/20102 RAM Loader):** Entry `0x00FFE0FC` (`SubLoader_Entry`)
- **`dv_dsp` (TI TMS320VC5505/C5515 Application):**
  - Entry `_c_int00`: `0x019A1C` (byte addr = word `0x00CD0E`), IVPD Vector Table @ `0x000100`, Version `1.00-0000` / `2.00-0000` @ `0x0000C0`
- **`dv_dsp_boot` (TI TMS320VC5505/C5515 Stage-1 Boot):**
  - Entry `_c_int00`: `0x00F2AA` (byte addr = word `0x007955`), Vector Table @ `0x00FF00`
- **`if_dsp` (TI TMS320C6745 AIS -> L2 RAM):**
  - Entry `_c_int00`: `0x11815D00`, `main`: `0x118145E0`, ISTP @ `0x1182DC00` (`INT7` -> `isr_INT7` @ `0x11810D58`), `.cinit` @ `0x1182AF50` (431 records), `DP (B14)` = `0x1182D508`, Version `"30601030"` (`1030`)
