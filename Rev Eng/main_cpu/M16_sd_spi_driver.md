# SD card driver: SPI command layer and small library

This is the lowest layer of the SD card driver, 0xFFF70245 to 0xFFF704D3. The card is used in SPI mode on serial channel SCI0. This part holds the port set-up, the function that sends one SD command and reads the answer, the clock generator for idle bytes, and a private set of memory and string functions.

The rest of the driver (block transfer, card start-up, card data) follows in the next address range, 0xFFF7057E to about 0xFFF71A8C.

## How it works

Pins of the RX610 as set by `sd_ports_init`:

| Pin | Use |
|---|---|
| P20 | data to the card (TxD0) |
| P21 | data from the card (RxD0) |
| P22 | clock (SCK0) |
| P23 | card select, low active |
| P55 | active-low card detect switch (input, tested by `sd_p55_low`) |

One command, `sd_command(cmd, argument, answer length, retries)`:

```mermaid
flowchart TD
 A[build 7 bytes: command, argument high byte first, CRC7, 0xFF] --> B[send one idle byte, then the 7 bytes]
 B --> C{answer with b7 = 0 within 8 bytes?}
 C -->|no| E[one idle byte, return -7]
 C -->|yes| D[read the rest of the answer]
 D --> F{error bits clear?}
 F -->|yes| G[return 0]
 F -->|no| H{retries left?}
 H -->|yes| B
 H -->|no| I[return -6 when idle bit is set, else -7]
```

For command 0x4C (CMD12, stop transmission) bits 0 and 6 of the answer are ignored. For all others only bit 0 (idle) is ignored as an error. The caller includes the 0x40 bit in the command byte.

All waiting is done by counting loops, not by interrupts. SCI0 runs with the transmitter only for sending and with both directions for reading; data bytes pass through a 256-byte table at 0xFFF9D28E because the card sends the high bit first.

## Key data

| Address | Meaning |
|---|---|
| 0x12BA4 | command frame, 7 bytes (command, argument, CRC7, 0xFF) |
| 0x12BAB, 0x12BAC | first answer byte (R1), further answer bytes |
| 0x12BB0 | 1 while a transfer runs |
| 0x88240 to 0x88245 | SCI0 registers; 0x88242 SCR (0xA0 send, 0xF0 send and receive), 0x88243 TDR, 0x88244 SSR, 0x88245 RDR |
| 0x870D8 | interrupt request flag of the SCI0 transmit buffer, polled |
| 0x8C002, 0x8C022, 0x8C062 | port 2 direction, data, input buffer |
| 0x8C005, 0x8C045, 0x8C065 | port 5 direction, input, input buffer |
| 0xFFF9D18E, 0xFFF9D28E | CRC7 table, bit reversal table |

## Interfaces

- **Above:** card start-up 0xFFF70EF6 and the block functions 0xFFF711A1 to 0xFFF715A6 use `sd_command`; the drive functions 0xFFF71742 (read) and 0xFFF718BC (write) use `sd_deselect`.
- **Below:** only registers. Sending and receiving of byte blocks is done by 0xFFF7057E and 0xFFF70636 in the next part.
- Return codes: 0 good, -2 time-out of SCI0, -6 card still idle, -7 no or bad answer.

## Open questions

- Before every error return the driver calls `sd_error_trace` (`R_mtl_Log` from Renesas's `r_mtl_com.c` common library) with a code such as 0xC0619E00 in `r1`. Both `sd_error_trace` and its companion `sd_error_trace_stub` are compiled out to empty stubs in this firmware; the code probably told the file and line in a test version.
- Many of the library functions have no caller; the driver was linked as a whole.

*(Resolved: P55 (`0x8C045` b5) is confirmed across `M15_sd_card_state_and_file_menu.md`, `M17_sd_card_block_driver.md` (`0xFFF71A5E`) and `M18_filesystem_api_and_sd_mount.md` (`0xFFF79C3D`) as the active-low SD card-detect switch; write-protect is P56, b6.)*

## Functions

- **`0xFFF70245`** `sd_error_trace` (`sub_FFF70245`) — Returns 0 and does nothing else. It is called from 35 driver functions on their error paths with a location code in `r1`, so it is the empty remains of an error report. [med]
- **`0xFFF70248`** `sd_error_trace_stub` (`sub_FFF70248`) — Empty `void` stub (a single `rts`) with no callers, placed immediately after `sd_error_trace` (`0xFFF70245`) and before the endianness helpers (`0xFFF70249`). Together with `sd_error_trace`, it is the compiled-out logging helper pair (e.g. log init/clear) from the Renesas MMC/SD SPI common library (`r_mtl_com.c`). [med]
- **`0xFFF70249`** `le16_get` (`sub_FFF70249`) — Reads a 16-bit little-endian value from a byte pointer. No caller in this firmware. [high]
- **`0xFFF70254`** `le32_get` (`sub_FFF70254`) — Reads a 32-bit little-endian value from four bytes. It has no caller either. [high]
- **`0xFFF70267`** `le16_put` (`sub_FFF70267`) — Stores a 16-bit value as two bytes, low byte first; used by 0xFFF7095B. [high]
- **`0xFFF70273`** `le32_put` (`sub_FFF70273`) — Stores a 32-bit value as four bytes, low byte first; not used. [high]
- **`0xFFF70297`** `drv_memcmp_entry` (`sub_FFF70297`) — Branch to `drv_memcmp`, probably the public name of the function; not used. [high]
- **`0xFFF702A7`** `drv_memcmp` (`sub_FFF702A7`) — Compares n bytes and returns the difference of the first unequal pair, or 0. [high]
- **`0xFFF702B4`** `drv_memmove` (`sub_FFF702B4`) — Copies n bytes and chooses the direction so that overlapping areas are safe; not used. [high]
- **`0xFFF702E6`** `drv_memcpy` (`sub_FFF702E6`) — Copies n bytes upwards; used when the driver reads the card register in 0xFFF71111. [high]
- **`0xFFF702F8`** `drv_copy_words` (`sub_FFF702F8`) — Copies n 16-bit words upwards; without a caller here. [high]
- **`0xFFF7030A`** `drv_memset` (`sub_FFF7030A`) — Fills n bytes with a value; clears card data blocks of the driver. [high]
- **`0xFFF70319`** `drv_strcat` (`sub_FFF70319`) — Appends a string to another one and returns the start of the result; not used. [high]
- **`0xFFF70336`** `drv_strcmp_entry` (`sub_FFF70336`) — Branch to `drv_strcmp`, nobody calls it. [high]
- **`0xFFF7033F`** `drv_strcmp` (`sub_FFF7033F`) — Compares two strings and returns the difference of the first unequal characters, or 0. [high]
- **`0xFFF7034E`** `drv_strcpy` (`sub_FFF7034E`) — Copies a string with its end byte and returns the destination; not used. [high]
- **`0xFFF70362`** `drv_strlen` (`sub_FFF70362`) — Returns the length of a string as a 16-bit number; not used. [high]
- **`0xFFF70372`** `delay_loop` (`sub_FFF70372`) — Waits by counting its argument down to zero; the driver uses it with 3 between polls and with 3124 between start-up tries. [high]
- **`0xFFF70377`** `sd_transfer_flag_clear` (`sub_FFF70377`) — Clears the transfer flag 0x12BB0 when the driver starts. [high]
- **`0xFFF70381`** `sd_transfer_flag_get` (`sub_FFF70381`) — Returns the transfer flag 0x12BB0, 1 while bytes are being moved. [high]
- **`0xFFF7038A`** `sd_ports_init` (`sub_FFF7038A`) — Sets up the card pins: P23 high as output (card not selected), P21 as input with buffer on, P20 and P22 high as outputs, P55 as input. [high]
- **`0xFFF703B7`** `sd_deselect` (`sub_FFF703B7`) — Drives P23 high as an output and keeps P55 as input; used before start-up and before and after block transfers. [high]
- **`0xFFF703CC`** `sd_select_pin_release` (`sub_FFF703CC`) — Makes P23 an input again (direction bit 3 of `0x8C002` cleared) and keeps P55 as input (`0x8C005` b5 cleared). Used at driver start and when the drive is closed (0xFFF7170F), so the driver no longer drives the select line while the card is not in use. [high]
- **`0xFFF703DB`** `sd_p55_low` (`sub_FFF703DB`) — Returns 1 when P55 (`0x8C045` b5, active-low SD card-detect switch) is low; polled by `sd_card_detect` (`0xFFF71A5E`) and `sd_watch_poll` (`0xFFF79C3D`). [high]
- **`0xFFF703EC`** `sd_command` (`sub_FFF703EC`) — Sends one SD command with argument and CRC7, waits up to 8 bytes for the answer, reads further answer bytes and repeats the command when the answer has error bits. Returns 0, -6 (card idle) or -7. [high]
- **`0xFFF704D3`** `sd_send_idle_clocks` (`sub_FFF704D3`) — Sends n (16-bit) bytes 0xFF so that the card gets clock pulses: sets transfer flag 0x12BB0, enables SCI0 TX (SCR = 0xA0), clears SSR error flags, polls 0x870D8 and then TEND under a shared 50,000-step time-out, and turns SCI0 off. Returns 0, or -2 on time-out. [high]
