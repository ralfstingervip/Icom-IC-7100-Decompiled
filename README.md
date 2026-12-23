# IC-7100 Decompiled

Reverse-engineered documentation, decompiled C pseudocode, per-function disassembly, headers, callgraphs, reference guides, and analysis scripts covering all five processors and nine firmware/loader targets of the IC-7100 transceiver (updater release E5).

Original firmware binaries, updater executables, and IDA database (`.i64`) files are not included in this repository.

## Repository Layout

| Path | Contents |
|---|---|
| `ARCHITECTURE.md` | Hardware overview, memory maps, bus quirks, and tooling conventions |
| `HIDDEN_MODES.md` | Firmware-verified hidden screens, power-on key combos, factory tests, adjustment mode, CI-V `1A D0..E5`, bootloaders, and 37-input key matrix |
| `PROGRESS.md` | Phase 1–3 analysis metrics and verification log |
| `Rev Eng/` | Subsystem documentation, named C pseudocode, raw C pseudocode, C99 headers, named callgraphs, IF DSP loop fixes, and deep-dive guides |
| `decompiled/` | Per-target IDA/Hex-Rays metadata (`*.json`, `*.dot`, `functions.md`), per-function disassembly (`functions/*.asm`), and ARM Hex-Rays pseudocode (`controller_*/pseudocode/*.c`) |
| `scripts/` | 31 Python extraction, analysis, lifting, naming, header-generation, protocol-decoding, and verification scripts, plus patched Ghidra 12.2 modules and tests (`scripts/ghidra/`) |
| `extracted/manifest.json` | Section layout, load addresses, checksums, and SHA-256 verification metadata |

## Covered Targets (8,528 Functions)

| Target | Processor / ISA | Functions | Decompiled / Documented |
|---|---|---:|---|
| `main_cpu` | Renesas RX610 (Big-Endian / SW4 code bus) | 6,769 | Patched Ghidra C, named C, C99 header, per-function ASM, 77 subsystem docs |
| `main_loader` | Renesas RX610 RAM flash loader | 11 | Patched Ghidra C, named C, C99 header, per-function ASM, subsystem doc |
| `controller_cpu` | ST STM32F101VF (ARM Cortex-M3) | 578 | Hex-Rays C, named C, C99 header, per-function ASM, 15 subsystem docs |
| `controller_loader` | ST STM32F101VF RAM flash loader | 21 | Hex-Rays C, named C, C99 header, per-function ASM, subsystem doc |
| `sub_cpu` | Renesas H8S/20102 (Advanced Mode) | 210 | Patched Ghidra C, named C, C99 header, per-function ASM, 5 subsystem docs |
| `sub_loader` | Renesas H8S/20102 RAM flash loader | 15 | Patched Ghidra C, named C, C99 header, per-function ASM, subsystem doc |
| `dv_dsp` | TI TMS320C55x (D-STAR DSP application) | 591 | Lifted & structured C, C99 header, per-function ASM, 15 subsystem docs |
| `dv_dsp_boot` | TI TMS320C55x (Stage-1 boot) | 60 | Lifted & structured C, C99 header, per-function ASM, subsystem doc |
| `if_dsp` | TI TMS320C6745 (IF DSP) | 273 | Patched Ghidra C + 81 hand-verified loop fixes, named C, C99 header, per-function ASM, 9 subsystem docs |

## Included Contents

### Documentation & Guides (`Rev Eng/`)
- [`HIDDEN_MODES.md`](HIDDEN_MODES.md) — Comprehensive firmware-verified guide to all 30 IC-7100 hidden modes, power-on key combinations, Controller Factory Test (56 steps), Factory Adjustment diagnostic screens & overrides, undocumented CI-V `1A D0..E5` commands, bootloaders/bricking boundaries, and complete 37-input key matrix
- `Rev Eng/README.md` — System architecture overview, inter-processor links, and full index
- `Rev Eng/<target>/*.md` — 125 subsystem documents covering all 8,528 functions
- `Rev Eng/guides/` — Four deep-dive guides and extracted JSON tables:
  - `band_region_tx_limits.md` + `band_region_tables.json`
  - `civ_and_service_commands.md` + `civ_command_table.json`
  - `inter_cpu_protocols.md`
  - `firmware_packaging_and_verification.md`
- `Rev Eng/NOTES.md`, `Rev Eng/PROGRESS.md`, `Rev Eng/CHECKED_ONCE.md` — Verification notes and findings

### Decompiled Code, Headers & Callgraphs
- `Rev Eng/pseudocode_named/` — Named and annotated C pseudocode for all 8,528 functions across all 9 targets
- `Rev Eng/pseudocode/` — Raw Ghidra / Hex-Rays / lifted C pseudocode and indices
- `Rev Eng/pseudocode_fixes/if_dsp/` — 81 hand-verified C674x pipelined-loop C corrections
- `Rev Eng/headers/` — 9 per-target C99 `.h` headers and `symbols.json` (8,528 functions + 2,175 globals)
- `Rev Eng/callgraphs/` — 9 named JSON callgraphs (8,174 nodes, 16,334 edges)
- `decompiled/` — Per-target `summary.json`, `segments.json`, `functions.json`, `functions.md`, `names.json`, `strings.json`, `callgraph.json`, `callgraph.dot`, `xrefs_all.json`, `functions/*.asm` (8,174 files), and `controller_*/pseudocode/*.c` (572 files)

### Scripts & Ghidra Patches (`scripts/`)
- Extraction and verification: `extract_firmware.py`, `verify_firmware_roundtrip.py`, `audit_decompiled.py`, `measure_decompiled.py`
- IDA Pro disassembly and symbol export/import: `ida_disasm_*.py`, `ida_export_common.py`, `apply_names_to_ida.py`, `apply_globals_to_ida.py`
- Ghidra 12.2 patches, importer/decompiler, and emulator tests: `scripts/ghidra/` (`patch_rx.py`, `patch_rx_be.py`, `patch_h8s.py`, `patch_cspec.py`, `patch_c6000.sh`, `prep_ghidra.py`, `run_ghidra.sh`, `env.sh`, `IdaImport.java`, `DecompileAll.java`, `tests/`)
- Pseudocode, C55x lifting, headers, and tables: `build_pseudocode.py`, `lift_c55x.py`, `lift_c55x_structured.py`, `propagate_names_to_pseudocode.py`, `extract_globals_and_headers.py`, `dump_band_region_tables.py`, `dump_civ_tables.py`, `check_lost_results.py`, `find_pipelined.py`
- Protocol decoder: `decode_protocols.py` (standalone passive frame decoder with `--selftest`)
