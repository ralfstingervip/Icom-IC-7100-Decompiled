# Main CPU RAM flash loader

An 880-byte RX610 program that the updater sends to the Main CPU's bootloader. Its updater header lists `0x0000027C` (used for the addresses below), while the bootloader loads the position-independent image at `0x00000280`; it receives encrypted frames on SCI2 and programs the 1 MB code flash in 256-byte pages through the flash control unit (FCU). It does not erase the application itself; that must be done before it starts.

## How it works

`loader_main` receives the cipher state in R1 and the counter in R2 and never returns.

**Transport.** SCI2, polled. The receiver is switched off while a reply is sent (half duplex). Polling waits for `(SCI2_SSR & 0x78) != 0`; if RDRF or ORER (`0x60`) is set it reads RDR, and if only framing or parity error (`0x18`) is set it clears the status register by writing `C4` and the byte is lost. The loader does not set the baud rate.

**Abort input.** On every poll the loader reads PORT3 bit 4. If it is low, the watchdog is programmed to reset the CPU at once.

**Cipher.** `plain = cipher ^ (state + counter); state = plain; counter += 1`, received bytes only.

**Framing.** `FE` start, `FD` end, `FF` escape (next byte ORed with `F0`), at most 260 data bytes.

| Frame content | Action | Reply |
|---|---|---|
| `00 a2 a1 a0` + 256 data | program and verify one page, up to 999 attempts | `FB` or `FA` |
| `01 s1 s0` | 16-bit byte sum of `0xFFF00000..0xFFFFFFFF` | `FB` or `FA` |
| `08 a2 a1 a0` + 256 data | compare a page, see below | `FB` or `FA` |
| `0F xx` | wait 2 s, then watchdog reset; `xx` other than 0 first writes 0 to FWEPROR | none |

Unlike the Controller and Sub CPU loaders, this one sends no `ERROR`, `EXIT` or `RESET` text and does not stop after an `FA`, so the updater may retry.

**Addresses.** The frame carries 24 bits, for example `F004E4`. Programming uses that value directly (`0x00F00000..0x00FFFFFF` is the FCU's program/erase window). Reading back uses the value minus `0x01000000`, i.e. `0xFFF00000..0xFFFFFFFF`.

**Compare command and hook.** A mismatch sets a flag that is never cleared. The code then tests `read address >= 0x00FFFF00` and, if the flag is set, calls RAM address `0x00000000` and answers `FA`; it hangs if that routine returns non-zero. The compare instruction at `0x43E` is `74 02 00 FF FF 00`, a true 32-bit `0x00FFFF00`, so the test holds for **every** flash address. The hook therefore runs at the first differing page and again for each page checked after it. The two sister loaders do this only at the last boot page, so `0xFFFFFF00` may have been intended.

**FCU sequence.**

1. Program/erase mode: FENTRYR = `AA00`, then `AA01`; FWEPROR = 1; check for old errors.
2. FPROTR = `5501` (ignore lock bits).
3. Write `E8`, `80` to the command address, 128 data words to the page, then `D0`.
4. Poll FSTATR0 bit 7 (ready), at most 0x1599A times.
5. Errors (bit 6 illegal command, 5 erase, 4 program): clear FASTAT, issue status clear `50`. Timeout or FSTATR1 bit 7: reset the FCU through FRESETR.
6. Read mode: FENTRYR = `AA00`, wait until it reads 0; FWEPROR = 2.

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| `0x0008C289` | **FWEPROR**, flash write/erase protection. The listing calls it `FLASH_FASTAT`, which is wrong | values 1 and 2 written around programming |
| `0x007FC410` | FASTAT (listing: `FCU_FSTATR_BASE`) | `0x480` |
| `0x007FFFB0`, `B1`, `B2`, `B4`, `B6` | FSTATR0, FSTATR1, FENTRYR, FPROTR, FRESETR | `0x460`..`0x53D` |
| `0x00088250..0x00088255` | SCI2 registers (SSR at `+4`, RDR at `+5`) | `0x27C`, `0x320` |
| `0x00000000` | `ram_erase_kit` copied from `0xFFFFE0D4` by the bootloader; erases boot blocks 18–19 (`0xFFFFC000..0xFFFFFFFF`, see `M18_bootloader.md`) | `0x40C`, `M18_bootloader.md` |

## Interfaces

- SCI2 to the updater side; PORT3 bit 4 as abort input.
- Expects from the bootloader: SCI2 configured, cipher state in R1/R2, a routine at RAM address 0 and the FCU ready for commands.

## Open questions

- `cmd_dispatch` keeps a counter that wraps at 20 commands and has no effect.

## Functions

- **`0x0000027C`** `loader_main` (`loader_main`) — Endless receive loop on SCI2: checks the abort input, clears framing/parity errors, decrypts each byte, handles `FE`, `FD` and `FF`, stores up to 260 bytes on the stack (resetting the buffer on overflow and ignoring empty frames) and calls the dispatcher when a frame ends. [high]
- **`0x00000320`** `sci_send_byte` (`sci_send_byte`) — Sends one byte on SCI2 with the receiver disabled, waits for transmit end, reads RDR once to discard anything pending and enables the receiver again. [high]
- **`0x00000341`** `delay_ms` (`delay_ms`) — Busy-wait of R1 outer passes with 0x125C inner passes each. The unit of about one millisecond is inferred from the loop length, not measured. [med]
- **`0x00000359`** `cmd_dispatch` (`cmd_dispatch`) — Executes one frame: `00` program and verify (260 bytes), `01` big-endian 16-bit byte sum over the 1 MB flash (3 bytes, resets the 20-command counter), `08` compare (260 bytes), `0F` delayed watchdog reset (2 bytes). Frames of the wrong length perform no flash action and send no reply (for `00`/`08`, the unused 20-command counter still increments). [high]
- **`0x0000040C`** `verify_flash_page` (`verify_flash_page`) — Compares 256 frame bytes with flash, sets the session flag on a difference and then, because its address test is always true, calls the routine at RAM address 0 and returns the flag. Hangs if that routine reports a failure. [high]
- **`0x00000460`** `fcu_reset` (`fcu_reset`) — Resets the flash control unit: FRESETR = `CC01`, a delay of 0x286 loops, FRESETR = `CC00`. [high]
- **`0x00000480`** `fcu_wait_ready` (`fcu_wait_ready`) — Waits for FSTATR0 ready with a poll limit (limit 0 = check errors only). Returns 0 if clean, 1 after clearing an illegal, erase or program error, 2 after a timeout or FCU error, for which it resets the FCU. [high]
- **`0x000004F9`** `fcu_enter_read_mode` (`fcu_enter_read_mode`) — Waits for the FCU, leaves program/erase mode through FENTRYR, waits until the register reads 0 and re-enables write protection (FWEPROR = 2). [high]
- **`0x0000051E`** `fcu_enter_pe_mode` (`fcu_enter_pe_mode`) — Enters program/erase mode (FENTRYR `AA00`, `AA01`), permits writing (FWEPROR = 1) and returns the result of an error check. [high]
- **`0x0000053D`** `fcu_program_256b` (`fcu_program_256b`) — Programs one 256-byte page with the command sequence `E8`, `80`, 128 words, `D0` and waits for completion. Returns the wait result, and goes back to read mode only on success. [high]
- **`0x00000597`** `flash_program_and_verify` (`flash_program_and_verify`) — Programs the page addressed by frame bytes 1..3 and reads it back; repeats up to 999 times on a mismatch or program error, but gives up at once after an FCU timeout. Returns 0 on success, 1 on failure. [high]
