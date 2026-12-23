# Sub CPU RAM flash loader

A 1.2 KB program that the PC updater sends (through the Main CPU) to the Sub CPU's bootloader. It runs from RAM at `0xFFE0FC` and does the second half of the firmware update: it receives encrypted frames, programs 256-byte pages into the H8S/20102 flash, compares the boot area and checks the final checksum. The first half (target ID, handshake, erase of the application blocks) is done by the boot ROM, see `../sub_cpu/boot_and_flash_update.md`.

## How it works

The boot ROM calls the entry with R0L = cipher state and R0H = counter, both continuing from the loader download. The loader then never returns.

**Transport.** One byte at a time over the clocked serial link SCI3_2, polled. The handshake is the one used by the boot ROM: P11 low = Main CPU sends, PB5 low = ready, P27/P26 = request and grant in the other direction.

**Cipher.** Received bytes only: `plain = cipher ^ (state + counter); state = plain; counter += 1` (8-bit). Replies are sent in clear.

**Framing (after decryption).**

| Byte | Meaning |
|---|---|
| `FE` | start of frame, empties the buffer |
| `FD` | end of frame, execute |
| `FF` | escape: the next byte is ORed with `F0` |
| other | data, at most 260 bytes; one more restarts the buffer |

**Commands.** A command with the wrong length is ignored without a reply.

| Frame content | Action | Reply |
|---|---|---|
| `00 a2 a1 a0` + 256 data | program and verify one page at the 24-bit address (most significant byte first) | `FB`, or `FA` then `ERROR` and hang |
| `01 s1 s0` | compare the 16-bit byte sum of `0x00000..0x17FFF` with `s1 s0` | `FB`, or `FA` then `ERROR` and hang |
| `08 a2 a1 a0` + 256 data | compare a boot-area page, see below | `FB` or `FA` |
| `0F 01` | end of session | text `EXIT ` (with a trailing space) |
| `0F 00` | end of session | text `RESET` |

Command `0F` only sends the text. The loader does not reset the CPU itself, so the reset has to come from outside.

**Boot area.** Command `08` never writes. A mismatch sets a flag that stays set for the session. For pages below `0x3F00` the reply is always `FB`. At the last boot page (`0x3F00`) or above, if the flag is set, the loader calls `0xFFDF80`, the boot ROM's own "erase boot block" routine that was copied to RAM, and answers `FA`. The updater must then send the boot pages again with command `00`. A failed boot erase hangs the CPU. Between this erase and the last boot page the unit has no valid reset vector.

**Flash sequence** (EW0 mode, 16-bit writes): FLMCR1 FMCMDEN and FMLBD are cleared and set again, then `4141`, data high word, data low word go to the target address; FLMSTR bit 0 is polled; errors are decoded from bits 5 and 3 and cleared with `5050`. 64 such 4-byte steps make a page.

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| `0xFFE0FC` | load and entry address | boot ROM `0x1674` |
| `0xFFDF80` | erase-boot-block routine, copy of ROM `0x1760` | `0xFFE388`, `0x1452` |
| `0xFF0660`, `0xFF0663` | FLMCR1, FLMSTR | hardware manual |
| `0xFF0558..0xFF055D` | SCI3_2 registers | hardware manual |

## Interfaces

- Main CPU link: byte-oriented, polled, clocked by the Main CPU.
- Uses one routine left in RAM by the boot ROM (`0xFFDF80`).

## Open questions

- None. (The `sub.w r3, r3` / `inc.w #1, r3` / `beq` back-edge in `0xFFE4AA`, together with the unused `r0l == 2` early-abort branch, is the H8S compiler lowering an unsigned 16-bit `++retry < 1` loop from a shared flash-loader template compiled with `RETRY_MAX = 1`; on failure `r3` becomes 1 and the loop exits immediately after a single attempt.)

## Functions

- **`0x00FFE0FC`** `loader_main` (`SubLoader_Entry`) — Entry (R0L = cipher state, R0H = counter) and endless frame loop. Selects EW0 flash mode (`0xFFE53E`), initialises the session "boot differs" flag on the stack, then receives and decrypts bytes, handles `FE` (reset buffer), `FD` (dispatch non-empty frame to `0xFFE2A8` with `length + 1`) and `FF` (OR next byte with `0xF0`), collecting up to 260 bytes (overflow restarts the buffer). [high]
- **`0x00FFE1AC`** `link_poll_rx_byte` (`sub_FFE1AC`) — Same code as the boot ROM's `0x1196`: if P11 is low, routes P26 to RXD_2, enables SCI3_2 reception, signals ready on PB5, waits for P11 to rise, stores RDR into `*buf` (ER0) if RDRF or OER is set, clears OER/FER/PER, releases PB5, disables receive and returns P26 to port mode. Returns 0 if a byte was stored, 1 otherwise. [high]
- **`0x00FFE216`** `link_send_byte` (`sub_FFE216`) — Same code as the boot ROM's `0x1200`: gives up silently if P11 is low, waits for P26 high, requests the link with P27, waits for the grant on P26, sends one byte (R0L) and waits for transmit end. Releases P27 and discards an incoming byte via `0xFFE1AC` if P11 falls during the wait (then retries), which would break the cipher sequence. [high]
- **`0x00FFE288`** `send_error_and_hang` (`sub_FFE288`) — Sends `ERROR` character by character and stops in an endless loop. [high]
- **`0x00FFE2A8`** `command_dispatch` (`sub_FFE2A8`) — Executes one frame: `00` program page, `01` checksum over the 96 KB flash, `08` boot-area compare, `0F` session end text. Sends the `FB`/`FA` reply and enters the error loop after a failed program or checksum. [high]
- **`0x00FFE388`** `compare_boot_page` (`sub_FFE388`) — Takes frame pointer (ER0) and session "boot differs" flag pointer (ER1), builds the 24-bit address from frame bytes 1..3, compares 256 frame bytes (offset 4) against flash, and sets the flag at the first difference. Below `0x3F00` it returns 0; at `0x3F00` or above, if the flag is set it calls `0xFFDF80` to erase the boot block (hanging forever on non-zero error) and returns the flag. [high]
- **`0x00FFE42A`** `flash_get_error` (`sub_FFE42A`) — Turns FLMSTR into a code: 1 command sequence error (bits 5 and 3), 2 erase error (bit 5), 3 program error (bit 3), 0 none. [high]
- **`0x00FFE458`** `flash_program_page` (`sub_FFE458`) — Programs 256 bytes in 64 steps of 4 bytes, waiting for ready and checking the status after each. Stops at the first error, clears the status and returns 1. [high]
- **`0x00FFE4AA`** `flash_program_and_verify` (`sub_FFE4AA`) — Builds the 24-bit address from frame bytes 1..3 (ER0), programs the 256 bytes from offset 4 via `0xFFE458` and verifies them byte by byte against flash. Single attempt (the `inc.w #1, r3` / `beq` back-edge and `r0l == 2` check are a 1-iteration retry-loop template). Returns 0 if identical, otherwise 1. [high]
- **`0x00FFE53E`** `flash_mode_ew0` (`sub_FFE53E`) — Clears FMEWMOD and sets FMWUS in FLMCR1: EW0 mode with word writes, for code running from RAM. [high]
- **`0x00FFE550`** `flash_mode_ew1` (`sub_FFE550`) — Sets FMEWMOD and FMWUS in FLMCR1 (EW1 mode). Not called by the loader. [high]
- **`0x00FFE562`** `flash_cmd_block_erase` (`sub_FFE562`) — Writes the block-erase command `2020`, `D0D0` to the address in ER0. Not called; all erasing uses the copy made by the boot ROM. [high]
- **`0x00FFE570`** `flash_cmd_program_4` (`sub_FFE570`) — Writes the program command `4141` and the two data words of ER1 (high word first) to the address in ER0. [high]
- **`0x00FFE580`** `flash_cmd_clear_status` (`sub_FFE580`) — Writes `5050` to the flash address in ER0, clearing the error flags after a failed step. [high]
- **`0x00FFE588`** `flash_cmd_enable` (`sub_FFE588`) — Clears and then sets FMCMDEN and FMLBD in FLMCR1, which enables flash commands and ignores the lock bits. [high]
