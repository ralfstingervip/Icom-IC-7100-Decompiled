# Second-pass verification of larger functions

All **1,552 / 1,552** larger functions across all 9 targets have now completed a second-pass comparison against their C pseudocode (and assembly / raw Big-Endian ROM where relevant). **0 entries remain unchecked.**

The initial pass had verified 1,180 of the 1,552 larger functions; the final 372 entries were verified and corrected in the closing verification pass:

| Target | Newly verified (second pass) | Remaining |
|---|---:|---:|
| `controller_cpu` | 108 | 0 |
| `controller_loader` | 3 | 0 |
| `dv_dsp` | 45 | 0 |
| `dv_dsp_boot` | 15 | 0 |
| `if_dsp` | 62 | 0 |
| `main_cpu` | 116 | 0 |
| `main_loader` | 3 | 0 |
| `sub_cpu` | 15 | 0 |
| `sub_loader` | 5 | 0 |
| **TOTAL** | **372** | **0** |

Small functions were sampled during the first pass (240 random ones, 6 with a wrong detail); all 40 pre-C Main CPU subsystem files plus the 13 highest-signal post-C files were also audited against current Ghidra C signatures and return values (see [NOTES.md](NOTES.md)).
