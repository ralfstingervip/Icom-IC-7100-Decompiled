# Controller CPU RAM flash loader

A 1 KB Thumb program that the updater places in the SRAM of the STM32F101VF in the control head. It receives encrypted frames on USART3 and programs the 768 KB flash in 128-byte pages. The bootloader in flash (see `../controller_cpu/A_bootloader.md`) stores it from `0x20000008` and erases the flash beforehand; the loader itself contains no erase code.

## How it works

The first word, at `0x20000008`, is the entry pointer (`0x2000023B`). The cipher state and counter are not passed in registers: they are read from RAM at `0x20000C09` and `0x20000C0A`, left there by the bootloader.

**Transport.** USART3, polled, one byte at a time. The receiver is switched off (CR1 bit 2, RE) while the loader transmits, so it does not hear its own replies: the line is used half duplex. The loader does not set the baud rate; it keeps the bootloader's setting.

**Cipher.** `plain = cipher ^ (state + counter); state = plain; counter += 1`, received bytes only.

**Framing.** `FE` start, `FD` end, `FF` escape (next byte ORed with `F0`), at most 132 data bytes.

| Frame content | Action | Reply |
|---|---|---|
| `00 a2 a1 a0` + 128 data | program 64 halfwords at `0x08000000 + address` | `FB`, or `FA` then `ERROR` and hang |
| `01 s1 s0` | 16-bit byte sum of `0x08000000..0x080BF7FF` | `FB`, or `FA` then `ERROR` and hang |
| `08 a2 a1 a0` + 128 data | compare a boot-area page, see below | `FB` or `FA` |
| `0F 01` | end of session | `EXIT ` (trailing space), then system reset through AIRCR (`05FA0004`) |
| `0F 00` | end of session | `RESET`, no reset is performed |

Two details matter for anyone writing an updater:

- Pages below `0x08001000` are **skipped but reported as OK** (`FB`). The first 4 KB can never be written by this loader.
- Programming is not read back page by page. Errors show up only through the flash status flags and the final checksum, which excludes the last 2 KB (`0x080BF800..0x080BFFFF`).

**Boot area.** Command `08` compares and sets a session flag on any difference. For addresses from `0x08002780` up, if the flag is set, the loader calls the function pointer stored at `0x20000808` and then answers `FA`. The bootloader puts `0x200009A7` there, its RAM routine that erases the bootloader pages `0x08001000..0x08003FFF` (see `../controller_cpu/A_bootloader.md`), so the updater must then send those pages again with command `00`. The return value of that routine is not checked.

**Flash sequence.** The part has two flash banks with separate control registers. Unlock both (KEYR and KEYR2 with `45670123`, `CDEF89AB`), clear the flags, then per halfword: wait not busy, set PG, write, wait, clear PG. Finally set LOCK in both banks. Each wait is limited to 0x2000 polls.

| Status code | Meaning |
|---|---|
| 1 | busy |
| 2 | PGERR (target not erased) |
| 3 | WRPRTERR (write protected) |
| 4 | complete |
| 5 | timeout |

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| `0x20000008` | entry pointer | image header |
| `0x20000808` | pointer to the bootloader's RAM routine that erases the boot pages (`0x20000008 + 0x800`) | `0x200000C8`, bootloader `0x08001348` |
| `0x20000C09`, `0x20000C0A` | cipher state, cipher counter | `0x2000023A` |
| `0x40004800`, `0x4000480C` | USART3 SR/DR, CR1 | literal pool |
| `0x40022010` / `0x40022050` | FLASH_CR / FLASH_CR2 | literal pool |
| `0x4002200C` / `0x4002204C` | FLASH_SR / FLASH_SR2 | literal pool |

## Interfaces

- USART3 to the updater side; polled, no interrupts.
- Expects three things from the bootloader: USART3 configured, cipher state in RAM, function pointer at `0x20000808`.

## Open questions

- `0x20000374` is called only with `0x34`, which clears the bank 1 flags. Bank 2 flags are never cleared, so an old error there would make every bank 2 write fail.
- The bank test compares with `0x0807FFFF` instead of `0x08080000`. This is harmless because all writes are halfword aligned.

## Functions

- **`0x2000000C`** `usart_send_wait` (`sub_2000000C`) — Writes one byte to USART3 and waits until the transmission-complete flag (SR bit 6) is set. [high]
- **`0x20000026`** `usart_send_half_duplex` (`sub_20000026`) — Disables the USART3 receiver, sends one byte and enables the receiver again. Used for every reply. [high]
- **`0x20000042`** `send_error_and_hang` (`sub_20000042`) — Sends the text `ERROR` and stops in an endless loop. [high]
- **`0x20000064`** `usart_receive` (`sub_20000064`) — Waits without timeout for RXNE (SR bit 5) and returns the received byte. [high]
- **`0x2000007E`** `flash_program_page` (`sub_2000007E`) — Programs 64 halfwords from the frame at the 24-bit offset in frame bytes 1..3. Returns 4 (complete) immediately for offsets below `0x1000`; otherwise unlocks, writes until the first status other than 4, locks and returns that status. [high]
- **`0x200000C8`** `compare_boot_page` (`sub_200000C8`) — Compares 128 frame bytes with flash (loop unrolled by eight) and sets the session flag on a difference. From `0x08002780` up it calls the bootloader's boot-page eraser if the flag is set and returns the flag; for lower addresses it returns 0. [high]
- **`0x20000168`** `command_dispatch` (`sub_20000168`) — Executes one frame: program (`00`), checksum (`01`), boot compare (`08`), end of session (`0F`, with a system reset for argument 1). Frames of the wrong length get no reply. [high]
- **`0x2000023A`** `loader_main` (`Loader_Main`) — Endless loop: receives and decrypts bytes, handles start, end and escape bytes, collects the frame on the stack and calls the dispatcher with the byte count plus one. [high]
- **`0x200002AE`** `loader_entry` (`sub_200002AE`) — Entry thunk placed after the main function; only calls `Loader_Main`. [high]
- **`0x200002D4`** `usart_write_data` (`sub_200002D4`) — Writes the low 9 bits of the argument to the USART data register at offset 4. [high]
- **`0x200002DC`** `usart_read_data` (`sub_200002DC`) — Reads the USART data register and returns its low 9 bits. [high]
- **`0x200002E4`** `usart_flag_is_set` (`sub_200002E4`) — Returns 1 if any bit of the given mask is set in the USART status register. [high]
- **`0x200002F4`** `flash_unlock_both_banks` (`sub_200002F4`) — Writes the two unlock keys to FLASH_KEYR and then to FLASH_KEYR2 (64 bytes higher). [high]
- **`0x20000304`** `flash_lock_both_banks` (`sub_20000304`) — Sets the LOCK bit (0x80) in FLASH_CR and FLASH_CR2. [high]
- **`0x20000318`** `flash_program_halfword` (`sub_20000318`) — Programs one halfword: waits for bank 1, chooses CR or CR2 by address, sets PG, writes, waits for that bank and clears PG. Returns the status code. The first wait looks at bank 1 even for bank 2 addresses. [high]
- **`0x20000374`** `flash_clear_flags` (`sub_20000374`) — Writes a flag mask to FLASH_SR, or to FLASH_SR2 if bit 31 of the mask is set, the convention of ST's peripheral library. [high]
- **`0x20000382`** `flash_status_bank1` (`sub_20000382`) — Reads FLASH_SR and returns 1 for BSY, 2 for PGERR, 3 for WRPRTERR, otherwise 4. [high]
- **`0x200003A4`** `flash_status_bank2` (`sub_200003A4`) — The same decoding for the second bank's register FLASH_SR2. [high]
- **`0x200003E4`** `flash_wait_ready` (`sub_200003E4`) — Polls the bank 1 status while it is busy, up to the given count; returns the final status or 5 on timeout. Used before a write. [high]
- **`0x20000400`** `flash_wait_bank1` (`sub_20000400`) — Second copy of the bank 1 wait, used after a write to the lower 512 KB. [high]
- **`0x20000420`** `flash_wait_bank2` (`sub_20000420`) — Wait after a write to the upper bank, polling the FLASH_SR2 decoder; 5 means timeout. [high]
