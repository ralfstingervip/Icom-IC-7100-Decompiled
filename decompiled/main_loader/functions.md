# main_loader — Function Directory (11 functions)

| Address | End | Size | Insns | Callers | Callees | Name | File |
|---|---|---:|---:|---:|---:|---|---|
| `0x0000027C` | `0x00000320` | 164 | 57 | 0 | 1 | `loader_main` | `functions/0000027C_loader_main.asm` |
| `0x00000320` | `0x00000341` | 33 | 12 | 2 | 0 | `sci_send_byte` | `functions/00000320_sci_send_byte.asm` |
| `0x00000341` | `0x00000359` | 24 | 11 | 1 | 0 | `delay_ms` | `functions/00000341_delay_ms.asm` |
| `0x00000359` | `0x0000040C` | 179 | 69 | 1 | 4 | `cmd_dispatch` | `functions/00000359_cmd_dispatch.asm` |
| `0x0000040C` | `0x00000460` | 84 | 34 | 1 | 0 | `verify_flash_page` | `functions/0000040C_verify_flash_page.asm` |
| `0x00000460` | `0x00000480` | 32 | 9 | 2 | 0 | `fcu_reset` | `functions/00000460_fcu_reset.asm` |
| `0x00000480` | `0x000004F9` | 121 | 42 | 3 | 1 | `fcu_wait_ready` | `functions/00000480_fcu_wait_ready.asm` |
| `0x000004F9` | `0x0000051E` | 37 | 11 | 1 | 1 | `fcu_enter_read_mode` | `functions/000004F9_fcu_enter_read_mode.asm` |
| `0x0000051E` | `0x0000053D` | 31 | 9 | 1 | 1 | `fcu_enter_pe_mode` | `functions/0000051E_fcu_enter_pe_mode.asm` |
| `0x0000053D` | `0x00000597` | 90 | 33 | 1 | 3 | `fcu_program_256b` | `functions/0000053D_fcu_program_256b.asm` |
| `0x00000597` | `0x000005EC` | 85 | 36 | 1 | 1 | `flash_program_and_verify` | `functions/00000597_flash_program_and_verify.asm` |
