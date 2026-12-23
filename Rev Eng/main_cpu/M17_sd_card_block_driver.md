# SD card block driver

This part turns the SD card into a simple disk: "read n sectors", "write n sectors", "what card is it, how large, is it protected". The card holds the voice recordings, the D-STAR and QSO logs, the settings files, the repeater list CSV files and the RTTY decode logs, so everything the operator does in the SD Card menu ends here.

The card runs in SPI mode on serial channel SCI0 of the RX610. The lowest functions (pins, one command, dummy clocks) are in the part before (`M16_sd_spi_driver.md`); this file covers 0xFFF7057E to 0xFFF71A8D: byte and block transfer, CRC, card recognition and start-up, and the read and write loops. The file system above it is in `M17_gr_file_core.md`.

## How it works

### Start-up of a card (`sd_card_start`)

1. SCI0 on, bit-rate register 0x0F (slow), 16 idle bytes with the card not selected, then P23 low (card selected).
2. `sd_init`: CMD0, CMD8 (0x1AA), CMD58, then CMD55 + ACMD41 up to 512 times. If CMD8 was answered, ACMD41 is sent with 0x40000000 (host accepts SDHC). CMD58 again, then CID and CSD are read. The capacity bit (CCS) of the OCR decides between SDHC and standard SD.
3. If this fails, `mmc_init`: CMD0, CMD1 up to 256 times, CID, CSD.
4. CMD13 checks the status and CMD59 with argument 1 turns on CRC checking in the card.

After recognition the bit-rate register is set to 0 (fastest). With the 49.152 MHz peripheral clock given in `M01_lowlevel_drivers.md` this calculates to 768 kHz at start and about 12.3 MHz in use.

### Transfer

- SPI bytes go most significant bit first, but the serial unit sends the least significant bit first. Each byte is therefore turned round with a 256-byte table.
- Everything is polled. The interrupt flags of SCI0 are read directly, there is no interrupt function and no DMA.
- Each 512-byte block carries a CRC16 that is worked out by the CRC unit of the RX610 (CCITT polynomial). Commands carry a CRC7 from a table.
- Reading uses CMD18 (many blocks) and falls back to CMD17 per sector when the card calls CMD18 illegal (-5). Writing does the same with CMD25 and CMD24.
- Sectors are always 512 bytes. The sector number is multiplied by 0x88EA before it is sent: 512 for old cards (byte address), 1 for SDHC.

### Return codes

| Code | Meaning |
|---|---|
| 0 | good |
| -1 | wrong drive, range or argument |
| -2 | time-out or write error answer |
| -3 | CRC error |
| -4 | card is write protected |
| -5 | many-block command not accepted |
| -6, -7 | command or start-up failed |

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| 0x88240-0x88247 | SCI0: SMR = 0x80 (clock synchronous), BRR, SCR (0xA0 send, 0xF0 send + receive), TDR, SSR, RDR, SCMR = 0x72 | 0xFFF70EF6, 0xFFF7057E |
| 0x870D7, 0x870D8 | SCI0 interrupt flags: 0x870D8 (TXI0) is polled for transmit empty; 0x870D7 (RXI0) is only cleared at the end of `sd_receive_block` (receive polls SSR bit 6) | 0xFFF7057E, 0xFFF70822 |
| 0x88280-0x88282 | CRC unit: control 0x87, data in, 16-bit result | 0xFFF706E6, 0xFFF70822 |
| 0x8C022 bit 3 | P23, card select, low = selected | 0xFFF70EF6 |
| 0x8C045 bit 5, bit 6 | P55 card inserted (low), P56 write-protect switch | 0xFFF71A5E, 0xFFF70D83 |
| 0xFFF9D18E | CRC7 table, 256 bytes, values shifted left by one | 0xFFF70909 |
| 0xFFF9D28E | bit reversal table, 256 bytes | 0xFFF7057E |
| 0x12BA4-0x12BAA | command frame: command, argument (big-endian), CRC7, 0xFF | 0xFFF703EC |
| 0x12BAB, 0x12BAC | first answer byte (R1), further answer bytes | 0xFFF71111 |
| 0x12BB0 | transfer running | 0xFFF7057E |
| 0x12BB1 | card type: 0 none, 1 MMC, 2 SD, 3 SDHC | 0xFFF70B3A, 0xFFF70974 |
| 0x12BB2 | write protect: bit 0 switch, bit 1 protection bits in the CSD; 2 when no card is known | 0xFFF70CA4, 0xFFF70E8D |
| 0x12BB3, 0x12BC3, 0x12BD3 | copies of CSD (16), CID (16), OCR (4) | 0xFFF70FBB, 0xFFF71066, 0xFFF71111 |
| 0x2BC0 | card record, 0x14 bytes: +0 TAAC, +2 NSAC x 100, +4 read time-out, +8 capacity in bytes (0xFFFFFFFF for SDHC), +0xC last sector, +0x10 CSD protection bits | 0xFFF70CA4, 0xFFF70DE3 |
| 0x88EA | multiplier sector to card address, 0x200 or 1 | 0xFFF70CA4, 0xFFF70DE3 |

Commands used: CMD0, 1, 8, 9, 10, 12, 13, 17, 18, 24, 25, 55, 58, 59 and ACMD41. Block tokens: 0xFE start, 0xFC start in a many-block write, 0xFD end of a many-block write.

## Interfaces

- **Called by:** `session_init` (0xFFF1B9B1) starts the driver with `sd_driver_init`. The "sd" block device (table 0xFFF87F44, functions 0xFFF79CFD to 0xFFF79DEA in the next part) uses open, close, read, write and info for the file system. The card-insert check 0xFFF79C3D uses `sd_card_present`.
- **Calls:** 0xFFF703EC (command), 0xFFF704D3 (idle clocks), 0xFFF703B7 and 0xFFF703CC (card select pin), 0xFFF70372 (delay). 0xFFF70245 is an error-trace call that does nothing in this firmware.

## Open questions

- Neither `sd_spi_receive` nor `sd_receive_block` has a time-out in its receive loop. A stopped serial unit would hang the file task; no evidence was found that this can happen.
- Two CRC helpers and one byte-order macro have no callers; they look like leftovers of the general driver.

## Functions

- **`0xFFF7057E`** `sd_spi_send` (`sub_FFF7057E`) — Sends R1 (16-bit) bytes from the buffer R2 to the card on SCI0. Each byte is bit-reversed with the table 0xFFF9D28E, the transmit-empty flag 0x870D8 is polled with a shared 50,000-step time limit, and at the end it waits for TEND. Returns 0, or -2 on time-out. [high]
- **`0xFFF70636`** `sd_spi_receive` (`sub_FFF70636`) — Clocks out 0xFF R1 times and stores the bytes that come back, bit-reversed, at R2. Has no time limit and always returns 0. [high]
- **`0xFFF706AD`** `sd_wait_token` (`sub_FFF706AD`) — Reads up to R1 bytes until one equals the wanted token R2. Returns 0 when found, -7 when not. [high]
- **`0xFFF706E6`** `sd_send_block` (`sub_FFF706E6`) — Enables the hardware CRC unit, sends one 512-byte sector bit-reversed while feeding each byte to CRCDIR, then sends the CRC16 high byte first and waits for TEND. Returns 0, or -2 on time-out. [high]
- **`0xFFF70822`** `sd_receive_block` (`sub_FFF70822`) — Enables the hardware CRC unit, receives R1 data bytes (polling SSR bit 6 with no time-out) and feeds them to CRCDIR, then reads the card's two CRC16 bytes and compares them. Returns 0, or -3 on CRC mismatch. [high]
- **`0xFFF708E5`** `crc16_buffer` (`sub_FFF708E5`) — Works out the CRC16 (CCITT) of a buffer with the CRC unit. No caller; the block functions do this while they transfer. [high]
- **`0xFFF70909`** `sd_command_crc7` (`sub_FFF70909`) — Returns the last byte of a command frame: CRC7 of the five command bytes from the table 0xFFF9D18E, with the stop bit set. [high]
- **`0xFFF70939`** `crc7_buffer` (`sub_FFF70939`) — Same CRC7 as `sd_command_crc7` but for any number of bytes. It is not used by this firmware. [high]
- **`0xFFF7095B`** `crc16_result_swapped` (`sub_FFF7095B`) — Reads the result register of the CRC unit and gives it back with the low byte stored first. [high]
- **`0xFFF70970`** `u16_order_hook` (`sub_FFF70970`) — Returns the low 16 bits of its argument unchanged; a byte-order hook that is empty on this processor and has no caller. [high]
- **`0xFFF70973`** `u32_order_hook` (`sub_FFF70973`) — A single return, so the 32-bit argument comes back unchanged. It is the byte-order step for command arguments, which need no change on a big-endian processor. [high]
- **`0xFFF70974`** `mmc_init` (`sub_FFF70974`) — Starts an MMC card: CMD0, then CMD1 up to 256 times with CMD58 to see when the card is ready, then full bit rate, CID and CSD. Sets card type 1. Used when `sd_init` fails. [high]
- **`0xFFF70A69`** `mmc_decode_csd` (`sub_FFF70A69`) — Reads block length, size and size multiplier out of an MMC CSD and stores capacity, last sector, access times, time-out and protection bits in the card record 0x2BC0; sets address multiplier 0x88EA to 512 and 0x12BB2 to 2 if CSD protection bits are set (no switch check). Refuses block lengths outside 512 to 2048 or zero capacity with -7. [high]
- **`0xFFF70B3A`** `sd_init` (`sub_FFF70B3A`) — Starts an SD card: CMD0, CMD8, CMD58, then CMD55 with ACMD41 up to 512 times. Reads OCR, CID and CSD, and decides from the capacity bit of the OCR between type 3 (SDHC) and type 2 (standard SD), with the matching CSD decoder. [high]
- **`0xFFF70CA4`** `sd_decode_csd_v1` (`sub_FFF70CA4`) — CSD decoder for standard SD cards; structure field must be 0 and block length 512 to 2048 (else -7). Fills card record 0x2BC0 with capacity, last sector, access times, time-out and protection bits, sets address multiplier 0x88EA to 512 and combines CSD protection bits with the write-protect switch in 0x12BB2. [high]
- **`0xFFF70D83`** `sd_write_protect_switch` (`sub_FFF70D83`) — Reads P56 (PORT5 bit 6) three times and returns the majority as the state of the write-protect switch. [high]
- **`0xFFF70DB3`** `sd_probe_version2` (`sub_FFF70DB3`) — Sends CMD8 with 0x1AA and returns 1 if the card echoes 0xAA, which shows an SD card of version 2 or later. [high]
- **`0xFFF70DDD`** `ocr_is_high_capacity` (`sub_FFF70DDD`) — Tests bit 6 (CCS) of the first OCR byte; set means SDHC. [high]
- **`0xFFF70DE3`** `sd_decode_csd_v2` (`sub_FFF70DE3`) — CSD decoder for SDHC cards; structure field must be 1 and C_SIZE non-zero (else -7). Sets capacity to 0xFFFFFFFF, last sector to C_SIZE x 1024 + 1023, fills timing and protection fields in 0x2BC0, combines CSD protection with the write-protect switch in 0x12BB2 and sets address multiplier 0x88EA to 1. [high]
- **`0xFFF70E79`** `sd_spi_stop` (`sub_FFF70E79`) — Waits until no transfer is running, then turns transmitter and receiver of SCI0 off and leaves the mode register at 0x80. [high]
- **`0xFFF70E8D`** `sd_state_clear` (`sub_FFF70E8D`) — Forgets the card of the given drive: type 0, protection 2, and zeros in the card record and in the CSD, CID and OCR copies. [high]
- **`0xFFF70EF6`** `sd_card_start` (`sub_FFF70EF6`) — Complete start of an inserted card: SCI0 on at the slow rate, 16 idle bytes, card selected, then `sd_init` and, if that fails, `mmc_init`. Ends with a status check (CMD13) and turns CRC checking on (CMD59). [high]
- **`0xFFF70FAF`** `sd_get_write_protect` (`sub_FFF70FAF`) — Returns the stored protection flags 0x12BB2 of the drive. [high]
- **`0xFFF70FBB`** `sd_read_csd` (`sub_FFF70FBB`) — Reads the 16-byte CSD register with CMD9 (start token, data, two CRC bytes that are thrown away). Clears the buffer if receiving the data fails; a refused command or a missing start token (-2) leaves it unchanged. [high]
- **`0xFFF71066`** `sd_read_cid` (`sub_FFF71066`) — Reads the 16-byte card identification with CMD10 in the same way as the CSD, with the same handling of errors. [high]
- **`0xFFF71111`** `sd_read_ocr` (`sub_FFF71111`) — Reads the operating conditions register with CMD58 and copies its four bytes. Returns 0 only if the card is out of idle state and reports that its power-up is finished. [high]
- **`0xFFF71164`** `sd_check_status` (`sub_FFF71164`) — Sends CMD13 up to 128 times until the card reports no controller error. Called after most transfers. [high]
- **`0xFFF711A1`** `sd_read_multi_start` (`sub_FFF711A1`) — Selects the card and starts a many-block read with CMD18 at sector x multiplier. Returns -5 if the card calls the command illegal, so the caller can read sector by sector. [high]
- **`0xFFF71245`** `sd_read_data_block` (`sub_FFF71245`) — Sends one idle byte, waits for start token 0xFE using the card record's read time-out for up to 0x50 rounds (-2 on time-out), then receives one 512-byte sector with CRC check (-3 on CRC error). [high]
- **`0xFFF712B7`** `sd_read_multi_stop` (`sub_FFF712B7`) — Ends a many-block read: CMD12, status check, wait until the card is no longer busy, tried up to 128 times. [high]
- **`0xFFF71302`** `sd_read_single_start` (`sub_FFF71302`) — Starts reading one sector with CMD17. [high]
- **`0xFFF71349`** `sd_read_single_end` (`sub_FFF71349`) — Checks the card status after a one-sector read and waits until the card is free. [high]
- **`0xFFF71378`** `sd_write_multi_start` (`sub_FFF71378`) — Starts a many-block write with CMD25. On a second try it sends the end token 0xFD first to close a write that is still open; -5 means the card does not accept the command. [high]
- **`0xFFF71441`** `sd_write_multi_block` (`sub_FFF71441`) — Sends one sector of a many-block write (0xFF, token 0xFC, data, CRC) and checks the answer of the card. [high]
- **`0xFFF71491`** `sd_write_multi_stop` (`sub_FFF71491`) — Sends one idle byte, then sends end token 0xFD with 0xFF, waits until the card is not busy and checks status (CMD13), retrying up to 128 times (-2 on failure); turns SCI0 off on success. [high]
- **`0xFFF714F7`** `sd_write_single_start` (`sub_FFF714F7`) — Starts writing one sector with CMD24. [high]
- **`0xFFF71556`** `sd_write_single_block` (`sub_FFF71556`) — Sends the sector of a one-block write with start token 0xFE and checks the data answer. [high]
- **`0xFFF715A6`** `sd_write_single_end` (`sub_FFF715A6`) — Waits until the card has finished writing one sector, then reads the status, up to 128 tries. [high]
- **`0xFFF715D5`** `sd_wait_not_busy` (`sub_FFF715D5`) — Polls the card up to 50,000 times until it sends 0xFF, which means it is not busy. Returns -2 if it stays busy. [high]
- **`0xFFF71609`** `sd_data_response` (`sub_FFF71609`) — Reads the data-response byte after a written block, up to 10 tries (masking low 5 bits). 0x05 (accepted) waits for busy to end, 0x0B (CRC error) returns -3, and 0x0D (write error) or 10 bad reads returns -2. [high]
- **`0xFFF7167D`** `sd_driver_init` (`sub_FFF7167D`) — Puts the driver in its start state at the beginning of a session: no transfer, SCI0 stopped, pins set up, card data of drive 0 cleared. [high]
- **`0xFFF716AC`** `sd_open` (`sub_FFF716AC`) — Opens drive 0 (no other drive exists): clears the old data and runs `sd_card_start`. After an error it stops SCI0, releases the pin and clears the data again. [high]
- **`0xFFF7170F`** `sd_close` (`sub_FFF7170F`) — Closes the drive: SCI0 off, card select pin back to input, card data cleared. This also happens when the card is taken out. [high]
- **`0xFFF71742`** `sd_read_sectors` (`sub_FFF71742`) — Reads n (16-bit) sectors from a start sector into a buffer. Checks drive (< 1), mode 0, non-null buffer and range (-1) and card type (-7), then streams with CMD18 (always finishing with CMD12), or falls back to CMD17 per sector on -5; stops SCI0 and deselects the card on exit. [high]
- **`0xFFF718BC`** `sd_write_sectors` (`sub_FFF718BC`) — Writes n sectors from a buffer with CMD25, or one by one with CMD24. Refuses with -4 if the card is write protected; mode 2 skips that test. [high]
- **`0xFFF71A5E`** `sd_card_present` (`sub_FFF71A5E`) — Writes 1 or 0 to the result pointer for "card inserted", from the detect switch on P55. [high]
- **`0xFFF71A8D`** `sd_get_info` (`sub_FFF71A8D`) — Fills a record with card type, write protection, capacity (+4) and last sector number (+8); the file system uses it to learn the device size. [high]
