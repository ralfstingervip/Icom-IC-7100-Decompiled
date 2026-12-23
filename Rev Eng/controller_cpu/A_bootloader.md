# Controller bootloader and firmware-update entry (0x08001000-0x08002518)

This is the first 16 KB of the STM32F101VF flash. It runs at every power-up, sets the pins and the clock, and starts the application if one is present. If no application is
present, or if the application jumps here on request, it listens on USART3 (38400 8N1, the same link that normally talks to the Main CPU), identifies the updater, downloads a
RAM flash loader, erases the application area and runs the loader. It is how the Windows updater reaches the controller, tunnelled through the main unit.

## How it works

```mermaid
flowchart TD
 R[Boot_Reset_Handler 0x08001000: GPIO+AFIO+FSMC clocks] --> S[boot_c_startup 0x080024CC]
 S --> M[boot_main 0x080015B8: NVIC clear, clock 19.66 MHz, clear RAM]
 M -->|entry pointer at 0x080BF7FC != 0xFFFFFFFF| A[application 0x08066C4E]
 M -->|erased| D[boot_update_session 0x0800151A]
 A -.main unit sets display byte 0 = 1.-> D
 D --> H[boot_rx_byte: wait for ICOM3393F] --> L[boot_receive_loader] --> E[erase 0x08004000-0x080BF7FF] --> J[run loader at 0x20000008]
```

**Clock.** HSE (9.8304 MHz, constant used in `rcc_get_clocks`) x2 through the PLL = 19.6608 MHz for the core, AHB, APB1 and APB2. Flash has prefetch on and 2 wait states.

**Normal frames accepted while waiting** (`FE <payload> FD`, bytes 0xFD-0xFF sent as `FF` + low nibble):

| Received payload | Action |
|---|---|
| `F0` | Replies `FE F1 FD` then `FE 00 03 FD`: status byte 0 = 3 means "controller is in its bootloader" |
| `00 01 xx` | Same as a display-map write to offset 1: sets the four LEDs from bits 7-4 of xx, and returns 0 instead of 1 (still staying in the wait loop) |
| `00 04 yy xx` | Display-map write to offset 4: byte at offset 5 (xx) is the LCD backlight PWM level |

**Download handshake.** Outside a frame the bytes are shifted through a 9-byte window. When it equals `ICOM3393F` the bootloader sends `U` (0x55) and `boot_receive_loader` runs this state machine:

| State | Host sends | Controller answers | Meaning |
|---:|---|---|---|
| 0 | `00` | `00` | sync |
| 1 | r | `~r` | random byte, kept as the start of the key |
| 2 | c | `AA` or `FF ERROR` | c is the access code (checked as described below); the cipher key starts as r XOR c |
| 3 | 8 version characters | `AA` or `FF ERROR` | must be >= the string pointed to by 0x080BF7F4 (`0.00-000`), unless the pointer is 0xFFFFFFFF (erased) or the code is 99 |
| 4, 5 | length high, low | echoes both | loader length |
| 6 | length bytes, encrypted | nothing until the end, then `AA` or `FF ERROR` | plain = (key + counter) XOR byte; key becomes that plain byte; counter starts at 0x5D and increments |

The access code is checked against three compile-time identification strings: code 20 needs `TSQL DTCS`, code 30 needs `CTCSS AGC`, code 99 always passes (or passes any code if the image
itself is `P-SCAN ON`). The image string at 0x08001894 is `CTCSS AGC`, so this unit accepts 30 and 99. Every other code becomes 10 and is refused. A silence of about 200000 polls aborts.

After the last byte the bootloader copies its own flash routines (464 bytes from 0x080016C4) to 0x20000808 and calls the pointer stored in its second word (0x200009A1, which is the
hidden stub at 0x0800185C: erase 0x08004000-0x080BF7FF). The first word (0x200009A7) would erase the bootloader pages 0x08001000-0x08003FFF instead. Then it calls the address in the first word of the loader.

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| 0x08000000 | Boot vector table: SP 0x20014000, reset 0x08001001, everything else `Default_Handler` | image |
| 0x080BF7F4 / F7F8 / F7FC | Pointers to minimum-version string, second trailer string, application entry | `boot_main`, `boot_receive_loader` |
| 0x20000000 | Pointer to download buffer (0x20000008) | `boot_update_session` |
| 0x20000008 + 0xC00 / 0xC01 / 0xC02 | access code, running key, counter | `boot_receive_loader` |
| 0x08001694, 0x080016A0, 0x080016AC, 0x080016B8, 0x08001894 | `ICOM3393F` and the identification strings | `boot_rx_byte`, `boot_check_access_code` |

## Interfaces
- In: reset vector; the application calls `boot_update_session` from `sub_80647CE` when the Main CPU writes 1 to display-map byte 0.
- Out: the application entry `FwTrailer_Entry` (0x08066C4E), or the downloaded RAM loader (documented under `controller_loader`).
- Uses the shared peripheral library in `A_stm32_peripheral_library.md`. The application calls that library in place, inside the boot sector, so an application image depends on this exact bootloader.

## Open questions
- What codes 20, 30 and 99 represent (probably product variants / factory key) is inferred only from the comparison logic.

## Functions
- **`0x08001000`** `Boot_Reset_Handler` (`Boot_Reset_Handler`) — Reset entry. Turns on AFIO and GPIOA-E clocks, writes initial output levels and CRL/CRH modes for every port (USART3 on port B, LCD bus on port D, LEDs on port E, PWM on port B), enables the FSMC clock bit in RCC_AHBENR, then branches through 0x0800250C to the C startup. [high]
- **`0x080010E0`** `Default_Handler` (`Default_Handler`) — Endless loop used for every unused vector in both the boot and the application vector tables. [high]
- **`0x08001100`** `boot_spin` (`sub_8001100`) — Decrements its argument to zero: the short software delay between USART polls of the download state machine. [high]
- **`0x08001118`** `boot_memcmp_ne` (`sub_8001118`) — Compares a3 bytes of two buffers and returns 0 when they are equal, 1 at the first difference. [high]
- **`0x08001136`** `boot_uart_putc` (`sub_8001136`) — Writes one byte to USART3 and blocks until the TC flag (SR bit 6) is set, so nothing is buffered. [high]
- **`0x08001152`** `boot_send_error_and_halt` (`sub_8001152`) — Sends the five characters `ERROR` on USART3 and hangs until power is removed; every failed handshake ends here. [high]
- **`0x08001174`** `boot_rx_byte` (`sub_8001174`) — Waits for one USART3 byte and runs the receive parser: 0xFE opens a frame, 0xFD closes it, 0xFF escapes the next byte. A closed frame answers F0 polls, sets LEDs (offset 1) or backlight (offset 4/5). Outside frames it slides a 9-byte window and, on `ICOM3393F`, sends `U` and returns 2. Otherwise it returns 1, or 0 after an LED write. [high]
- **`0x080012A6`** `boot_check_access_code` (`sub_80012A6`) — Normalises the access code in place: 99 is always accepted (or any code becomes 99 if the image string is `P-SCAN ON`), 20 only if the image string is `TSQL DTCS`, 30 only if it is `CTCSS AGC` (true here), everything else is changed to 10. Returns 1 (refuse) when the result is 10. [high]
- **`0x0800131C`** `boot_parse_version` (`sub_800131C`) — Packs a version string such as `1.10-000` into hex nibbles, counting `.` and `-` as zero nibbles, so two versions compare as integers. Returns 0 on any other character. [high]
- **`0x08001348`** `boot_receive_loader` (`sub_8001348`) — Seven-state download handshake: sync, random byte, access code, 8-character version check (skipped if 0x080BF7F4 is 0xFFFFFFFF or code is 99), 16-bit length, then the rolling-XOR encrypted loader stored at 0x20000008. When complete it copies 464 bytes of flash routines to 0x20000808, erases the application area through them, answers 0xAA and returns 0. Timeouts return 1; refusals or an erase failure send 0xFF and halt. [high]
- **`0x0800151A`** `boot_update_session` (`sub_800151A`) — Disables interrupts, points VTOR to the boot table, clears key state, loops on `boot_rx_byte` until the `ICOM3393F` identifier arrives, switches the LEDs off, receives the loader and calls its first word as entry point. Never returns. [high]
- **`0x0800157C`** `boot_clock_init` (`sub_800157C`) — Starts HSE, selects it as PLL source with multiplier x2, waits for PLL lock, writes FLASH_ACR = 0x12 (prefetch, 2 wait states) and switches SYSCLK to the PLL (19.6608 MHz). [high]
- **`0x080015B8`** `boot_main` (`sub_80015B8`) — Clears NVIC enables and pending bits, sets all NVIC priorities to 0xFF (lowest), sets priority grouping 3, VTOR to the boot table, system handler priorities (SHPR1-3) to 0 and STKALIGN, starts the clock and zeroes RAM 0x20000000-0x200137FF. If the word at 0x080BF7FC is not 0xFFFFFFFF it calls it (the application), else it initialises pull-ups, PWM and USART3 and enters the update session. [high]
- **`0x080016C4`** `boot_flash_unlock` (`sub_80016C4`) — Real code starts at 0x080016CC and writes the unlock keys 0x45670123 / 0xCDEF89AB to FLASH_KEYR and FLASH_KEYR2. The first 8 bytes are two RAM entry pointers (0x200009A7, 0x200009A1) that head the block copied to RAM; IDA disassembled them as code. [high]
- **`0x080016DC`** `boot_flash_lock` (`sub_80016DC`) — Sets the LOCK bit (0x80) in FLASH_CR and FLASH_CR2, closing both flash banks after the erase. [high]
- **`0x080016F0`** `boot_flash_erase_page` (`sub_80016F0`) — Erases one 2 KB page. Addresses from 0x0807FFFF up use the bank 2 registers, lower ones bank 1. Waits, sets PER, writes the page address, sets STRT, waits again, clears PER. Returns 4 on success. [high]
- **`0x0800175E`** `boot_flash_clear_flags` (`sub_800175E`) — Writes its argument to FLASH_SR2 when bit 31 is set, otherwise to FLASH_SR, clearing the error and end-of-operation bits (called with 0x34). [high]
- **`0x0800176C`** `boot_flash_status_bank1` (`sub_800176C`) — Reads FLASH_SR and returns 1 busy, 2 programming error, 3 write-protect error, 4 complete. [high]
- **`0x0800178E`** `boot_flash_status_bank2` (`sub_800178E`) — Second-bank twin of the status decoder: tests FLASH_SR2 bits 0, 2 and 4 and gives the same 1-4 codes. [high]
- **`0x080017CC`** `boot_flash_wait_bank1` (`sub_80017CC`) — Polls the bank 1 status up to a1 times while busy; returns the final status or 5 on timeout (0xB0000 polls for a page erase). [high]
- **`0x080017EC`** `boot_flash_wait_bank2` (`sub_80017EC`) — Bank 2 polling loop for page erases above 0x0807FFFF, with the same timeout code 5. [high]
- **`0x0800180C`** `boot_flash_erase_range` (`sub_800180C`) — Unlocks flash and walks 2 KB pages downward from end address a2 to start a1. Each page is first read, and erased only if some word is not 0xFFFFFFFF. Locks flash and returns 0, or 1 if a page failed. Runs from RAM at 0x20000808+0x148. [high]
- **`0x08001868`** `boot_flash_erase_all` (`sub_8001868`) — Erases bootloader pages 0x08001000-0x08003FFF and then the application 0x08004000-0x080BF7FF. No caller was found; the download path enters through the neighbouring stubs at 0x0800185C (application only) and 0x08001862 (bootloader only). [high]
- **`0x080024CC`** `boot_c_startup` (`sub_80024CC`) — IAR-style `__cmain`: calls the low-level init hook, `boot_main`, then the exit path. [high]
- **`0x080024E2`** `boot_low_level_init` (`sub_80024E2`) — Default low-level init hook; only returns 1, and its result is ignored because no data initialisation follows. [high]
- **`0x080024E6`** `boot_exit` (`sub_80024E6`) — C library `exit`: passes the return value of main on to the semihosting terminator. [high]
- **`0x080024F8`** `boot_semihost_exit` (`sub_80024F8`) — Repeats semihosting call 0x18 (report exception, reason 0x20026 = application exit) with BKPT 0xAB forever; debugger stub left in the product. [high]
