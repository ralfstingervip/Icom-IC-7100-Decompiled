# Closing notes

State on 23 December 2026. All 8,528 functions have C, a description and a meaningful name (100.0% Clean C, 100.0% Documented, 100.0% Named, 8,145 high / 383 med / 0 low, 0 documentation problems). This page lists what has been closed, what remains open, what looks wrong in Icom's firmware, and what to know before you continue.

- Overview of the radio and links to every subsystem: [README.md](README.md)
- Measured figures: [PROGRESS.md](PROGRESS.md)
- Second-pass verification log: [CHECKED_ONCE.md](CHECKED_ONCE.md) (1,552 / 1,552 larger functions verified, 0 remaining)

## Still open (and closed items)

1. **Second check of larger functions — closed.** All 1,552 / 1,552 larger functions (including the final 372 across all 9 targets) have now been verified twice against their C pseudocode and assembly; see [CHECKED_ONCE.md](CHECKED_ONCE.md).
2. **Small functions were only sampled.** Of 240 random ones checked in the first pass, 6 had a wrong detail.
3. **Main CPU descriptions after `patch_cspec.py` — closed.** All 40 pre-C Main CPU files (including `X1_`–`X3_`) plus the 13 highest-signal post-C files were reconciled against current Ghidra C signatures, arguments, and return values.
4. **Nothing was tried on a radio.** Names of chips, jacks and signals outside the processors are mostly inferred.
5. **IDA database naming, C headers & named C — closed.** All 9 IDA Pro 9.1 `.i64` databases in `decompiled/` now carry all 8,528 verified function names and repeatable descriptions (`scripts/apply_names_to_ida.py`) plus 2,146/2,159 in-segment global/MMIO/ROM names (`scripts/apply_globals_to_ida.py`). Complete C99 headers & `symbols.json` live in [headers/](headers/) (8,528 functions + 2,175 globals), full named pseudocode in [pseudocode_named/](pseudocode_named/) (all 8,528 functions), named callgraphs in [callgraphs/](callgraphs/README.md), and 4 deep-dive reference guides in [guides/](guides/).
6. **Statically solvable open questions — closed.** All ~100+ statically solvable open questions across all 5 CPUs have been resolved from firmware binaries, C, and assembly (raising confidence to **8,145 high / 383 med / 0 low** — zero `[low]` entries remain project-wide). Only genuinely hardware-, schematic-, or physical-radio-only unknowns, unused library stubs/trampolines, and random-sampled small functions remain open in individual subsystem docs.
7. **AMBE recording in the DV DSP — closed.** Traced in raw C55x assembly (`0x00012EBC`): both the AMBE sender (`+0x637` ring vs `+0x46` read) and the sibling DD sender (`+0x4C` copy vs `+0x40` transmit) are definitively unfinished ring-buffer firmware bugs with no hidden parallel instructions; see the table below and [host link](dv_dsp/A_host_link.md).

## What looks wrong in Icom's firmware

Found by reading only. Check on a radio before you rely on any of it.

| Where | What | Effect |
|---|---|---|
| Main CPU `0xFFF4947C` | when two dates are one day apart, 24 hours are added to the wrong record | times just before and after midnight count as different |
| Main CPU `0xFFF45F85` | after the first good block, missing replies are ignored | a failed DV DSP update can go unnoticed at this point |
| Main CPU `0xFFF458BE` | quick pending check tests only `0xDC61` and `0xDC62` and omits `0xDC63` | `04 40` (test modes) and `03 50` are not sent while `0xDC61` and `0xDC62` are both 0 |
| Main CPU `0xFFF7652E` | the test looks at the list pointer instead of the character | forbidden characters in the card label are never refused |
| Main CPU `0xFFF7413D` | divides by 200 instead of 100 | the odd second of a file's creation time is lost |
| Main CPU `0xFFF71FD9`, `0xFFF762B6` | creation-time 10 ms byte tests bit 0 of the already-halved FAT time word `((seconds >> 1) & 1) * 100` instead of `(seconds & 1) * 100` | writes 100 for `seconds % 4 >= 2` instead of odd seconds |
| Main CPU `0xFFF723E2` | unmount path selects `0` vs error bit (`0x4000`/`0x04000000`) then ORs with `0xFFFF`/`0x0FFFFFFF` | volume error bit is never cleared on unmount |
| Main CPU `0xFFF772ED` | (1) masks buffer flags with `0xC10` before testing `== 0x420` (clearing bit 5); (2) zeroes `*param_1` before calling `buffer_modify_end(param_1, 0)` on modify-lock bit `0x200` | `0x420` write-through branch is dead code; modify-lock release dereferences NULL (`0x00000008`) |
| Main CPU `0xFFF7AB17` | truncates `days + 6` to an unsigned byte (`movu.b`) before dividing by 7 (`((days + 6) & 0xFF) % 7`) | weekday is wrong for most dates and jumps discontinuously every 256 days |
| Main CPU `0xFFF16C84` | when stepping from "none" altitude, clears text buffer `0x554` instead of numeric buffer `0x60C` | numeric buffer is not cleared on that branch |
| Main CPU `0xFFF60775`, `0xFFF5FFF0` | confirmed live firmware bugs: `fop_scan_folder` (`0xFFF60775`) swaps `RxLog` (`0x07003D80`) and `QsoLog` (`0x07003D38`) during SD mount scan; `scan_prepare` (`0xFFF5FFF0`) clears only 4 of `0x40` bytes with `0xFF` (`sstr.b` count 4) | RX and QSO date tables are populated into each other's slots on mount scan, and only the first 4 bytes of each 64-byte slot are reset to `0xFF` |
| Main CPU `0xFFF5F01A` | passes the address of a pointer instead of the pointer | one file count is not updated if today's voice folder exists |
| Main CPU `0xFFF3CECF` | compares a byte with itself | an open bar panel is not reloaded |
| Main CPU `0xFFF66AC4` | needs a value below 0x1A and above 0x2FF | this resume step of the recorder never runs |
| Main CPU `0xFFF54111` | the test for 359.95 degrees is in the wrong branch | never takes effect |
| Main CPU `0xFFF42CEB` | the read index of the tuner ring never wraps | none, the serial tuner input is switched off |
| Main CPU `0xFFF43156` | unused interrupts end with `RTE`, but are called like a subroutine | an unexpected interrupt would crash the radio |
| Main CPU `0xFFF5A085`, `0xFFF5A09C` | ask for a field the storage routine does not know | none, the table is saved with the settings |
| Controller `0x08004D84` | forgets to set x-advance multiplier `var_2C = 2` for plain fonts in double-size text | multi-character 2x strings advance by 1x width and overlap |
| Controller `0x08001AF4` | leaves `TIM_OCInitTypeDef.OCPolarity` uninitialised on the stack before calling `tim_oc3_init`/`tim_oc4_init` | works only because stack RAM happens to be zero |
| Controller `0x080043F2` | missing `< 16` page check when copying bitmap columns into its 16-byte stack buffer | would overflow the stack if `start_page + height_pages > 16` |
| Controller `0x080432BE` | tests `input[out_idx] == '*'` using the expanded output index instead of the input pointer | wrong `*` check when earlier characters expanded |
| IF DSP `0x11801DEC` | the peak search skips the first of 64 samples | very small |
| DV DSP `0x00012EBC` | AMBE sender reads `+0x46` (always zero) instead of the `+0x637` ring (`+0x668` read index unused); DD sender copies `+0x107` ring into `+0x4C` but transmits from `+0x40` | neither recorded AMBE (`08 13`) nor DD (`0E 23`) sends ring data; harmless on IC-7100 because Main CPU ignores both |
| DV DSP `0x00014201` | dead silence-mode branch (`0x5A00`) unpacks 72 bits from `0xA63A` into a 48-word slot | overflows by 24 words and still runs `fec_encode_frame` |
| DV DSP `0x0002AD9C` | the hold counter for tones is never set | the hold appears to be inactive |

## Corrections for `ARCHITECTURE.md`

All of the following corrections have now been applied to `ARCHITECTURE.md`:

- Function counts: Main CPU 6,769 (not 6,446), Controller 578 (549), Sub CPU 210 (209), IF DSP 273 (272). The extra functions were hidden inside others; they are in `extra_functions.json`.
- The Main CPU also uses external RAM from `0x07000000`; it is missing in the memory map.
- Interrupts of the Main CPU go through the boot block, except vector 145, the task time slice (`boot_isr_tramp_145`).
- `0x0008C289` (`FLASH_FASTAT` in the scripts) is FWEPROR.
- The Sub CPU link is clocked serial, not 38400 8N1. The Controller link is 38400 8N1.
- The DV DSP uses a McSPI, which the C5505 and C5515 do not have. It is probably a C5517-class part.
- DV DSP interrupts: INT0 wakes the DSP, PROG0 and PROG1 are I2S0 transmit and receive, vectors 9 and 11 are the McSPI, not I2S1.
- IF DSP: `isr_INT7` is the command link to the Main CPU. The version strings are `3060` and `1030`. The flash chip must be larger than 256 KB, not 128 KB.
- Controller kanji font: `0x08005668` to `0x0802E240`.

## Before you make the C again

- The steps are in the [README](README.md#how-reliable-is-this). Use the patched Ghidra below; an unpatched one gives C with known errors.
- Configure your patched Ghidra 12.2 and Java 25 paths in `scripts/ghidra/env.sh` (or export `GHIDRA` and `JAVA_HOME`); `run_ghidra.sh` loads `env.sh` automatically.
- Start one Ghidra run at a time, or check the logs: parallel runs share a script cache.
- The modules were `rx-proc-ghidra` (James Chambers), `H8S2000` (Thomas Herpoel) and `C6000` (ghidra-c6000), all third-party. The patch scripts stop with an error if a module has a different text.
- `decompiled/` still lacks the second half of 101 double instructions of the DV DSP. The C has them.
