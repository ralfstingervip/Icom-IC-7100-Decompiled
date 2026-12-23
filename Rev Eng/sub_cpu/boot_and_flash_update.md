# Bootloader, interrupt trampolines and flash update (Sub CPU)

The first 16 KB of the H8S/20102 flash (`0x000000..0x003FFF`, erase block 0) is a bootloader that the application never modifies. It has three jobs:

1. Bring up the clock, switch the watchdog off, and decide whether a valid application is present.
2. Own the hardware vector table. Every interrupt vector 1..112 points to a 26-byte trampoline that re-dispatches through the application's own vector table, so the application block can be erased and replaced without touching vectors.
3. Run the first half of the firmware update: recognise the ID string `ICOM3393S`, do a small challenge/response, receive the encrypted RAM loader (documented in `../sub_loader/sub_loader.md`), erase the application blocks and jump to the loader.

Register names come from the Renesas H8S/20103 Group hardware manual (Japanese edition RJJ09B0491-0300 Rev.3.00). The names of unused interrupt sources come from its vector table; three rows of that table were not readable in the extracted text and are marked below.

## How it works

### Reset decision

```mermaid
flowchart TD
  R[Reset 0x10D2] --> W[stop WDT, start crystal, select clocks]
  W --> S{"0x17FF0 == 'Icom Inc' ?"}
  S -- yes --> A["jump **(0x17FFC) -> 0x4000 -> 0x6324"]
  S -- no --> P[run port setup 0x171E] --> U[update mode 0x1674]
  M["Main CPU sends FB 02 FE while the app runs"] --> U
```

The word at `0x17FFC` holds `0x00004000`, the address of the application vector table. The signature is the last thing programmed in the image (block 3), so an interrupted update leaves the CPU in update mode.

### Clock

`OSCCSR=0x0F`, `PMRJ=3` (OSC1/OSC2 crystal pins), `SYSCCR` PHIHSEL=1 (crystal), `LPCR1` = SSBY+STBYRS+PHIBSEL, `LPCR2`/`LPCR3` prescalers 0. SSBY=1 means a `sleep` instruction enters software standby. The crystal is 19.6608 MHz: this value is inferred, because it makes all six entries of the baud table at `0x61BC` exact (300, 1200, 4800, 9600, 19200, 38400) and the timer tick 0.5 ms.

### Handshake with the Main CPU (after the PC selected the Sub CPU)

Bytes travel over the clocked serial link described in `main_link_and_system.md` (SCI3_2, Main CPU is clock master). "S" = value kept as cipher state.

| Step | Main CPU sends | Sub CPU answers | Action |
|---|---|---|---|
| ID | `ICOM3393S` (any preceding bytes ignored, 9-byte sliding window) | `55` | |
| 0 | `00` | `00` | other values are ignored |
| 1 | `A` (seed) | `~A` | S = A |
| 2 | `B` (model/mode code) | `AA`, or `FF` then `ERROR` | S = A ^ B; counter C = `5D`; B checked by `0x1346` |
| 3 | 8 ASCII bytes, new version, e.g. `1.00-E00` | `AA`, or `FF` then `ERROR` | rejected if older than the minimum version `0.00-000` at `0x41CD`, unless B was accepted as `0x63` |
| 4 | loader length, high byte | none | |
| 5 | loader length, low byte | echoes high byte, low byte | end address = `0xFFE0FC + len - 1` |
| 6 | `len` encrypted loader bytes | none | see cipher; stored from RAM `0xFFE0FC` |
| 7 | | `AA`, or `FF` then `ERROR` | flash routines copied to RAM, application blocks 3, 2, 1 erased |
| run | | | `jsr 0xFFE0FC` with R0L = S, R0H = C |

A 400,000-poll timeout applies to every byte. All failures end in the text `ERROR` followed by an endless loop, so only a hardware reset recovers.

**Cipher** (`0x142E`): `plain = cipher ^ (S + C); S = plain; C = C + 1` (8-bit). It continues without a break into the RAM loader's command stream.

**Consequence:** the application is erased in step 7, before one byte of new firmware has arrived.

### Flash erase

The routines `0x1760..0x18DB` are position independent and are copied (0x17C bytes) to RAM `0xFFDF80`; the erase-block table `0x54A` (0x28 bytes) is copied to `0xFFE5FC`. ROM address X therefore runs at `X - 0x1760 + 0xFFDF80`.

| Block | Range | Class word |
|---|---|---|
| 0 | `0x00000..0x03FFF` | 1 (boot) |
| 1 | `0x04000..0x0BFFF` | 0 (application) |
| 2 | `0x0C000..0x13FFF` | 0 |
| 3 | `0x14000..0x17FFF` | 0 |

Per block: FLMCR1 FMCMDEN and FMLBD are cleared then set (command mode on, lock bits ignored), `0x2020` then `0xD0D0` is written to the block, FLMSTR.FMRDY (bit 0) is polled, then the error bits are decoded: FMEBSF (bit 5) and FMPRSF (bit 3) both set = 1, FMEBSF only = 2, FMPRSF only = 3. On error the status is cleared with `0x5050`. The block eraser reports every error simply as 1, and the caller then tries again, up to three times per block.

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| `0x000000..0x0001C3` | hardware vector table, 113 entries | image |
| `0x000454`, `0x000456` | DTC vectors for SCI3_2 RXI / TXI: `EF68`, `EF74` (descriptors in RAM) | manual DTC table, image |
| `0x000500` | `CTCSS AGC`: tag of this unit, compared by `0x1346` | xrefs |
| `0x000518/522/52C` | candidate tags `P-SCAN ON`, `CTCSS AGC`, `MSK TRAIN` | `0x1346` |
| `0x000536` | `ICOM3393S` target ID | `0x12E4` |
| `0x00054A` | erase-block table, 4 x {u32 start, u32 end, u16 class} | `0x17EC`, `0x179E` |
| `0x0041CD` | minimum version string `0.00-000` | `0x140A` |
| `0x017FF0` / `0x017FFC` | `Icom Inc` validity mark / pointer to application vector table | `0x1176`, trampolines |
| `0xFF0660` FLMCR1 | bit 0 FMCMDEN, 1 FMEWMOD (EW0/EW1), 2 FMWUS (16-bit writes), 3 FMLBD | manual |
| `0xFF0663` FLMSTR | bit 0 FMRDY, 3 FMPRSF, 5 FMEBSF | manual |
| `0xFF0558..5D` | SCI3_2 SMR/BRR/SCR3/TDR/SSR/RDR | manual |

## Interfaces

- Called from: hardware reset, every interrupt, and the application at `0x4B04` (`FB 02 FE` command).
- Calls: application reset through `0x17FFC`; RAM loader at `0xFFE0FC`.
- Boot-entry handlers use the same pins as the application link: P11 request in, PB5 ready out, P26/P27 data.

## Open questions

- What the three tag strings and the mode codes `0x63`, `0x1E`, `0x28` stand for commercially. The strings are deliberately misleading. This image accepts `0x63` and `0x1E`.
- The values `000E 001E 0052 0092 0098 00C8` at `0x50C` (after the tag) have no code reference in this image.

## Functions
- **`0x00000572`** `vec_001_unused` (`Boot_Vec_001`) — Interrupt trampoline (save ER0/ER1, call application vector 1 via `0x17FFC`, RTE) for the first of the four reserved slots that follow reset; the application points it at its empty default handler. [high]
- **`0x0000058C`** `vec_002_unused` (`Boot_Vec_002`) — Interrupt trampoline (save ER0/ER1, call application vector 2 via `0x17FFC`, RTE) for the second of the four reserved slots that follow reset; the application points it at its empty default handler. [high]
- **`0x000005A6`** `vec_003_unused` (`Boot_Vec_003`) — Interrupt trampoline (save ER0/ER1, call application vector 3 via `0x17FFC`, RTE) for the third of the four reserved slots that follow reset; the application points it at its empty default handler. [high]
- **`0x000005C0`** `vec_004_unused` (`Boot_Vec_004`) — Interrupt trampoline (save ER0/ER1, call application vector 4 via `0x17FFC`, RTE) for the fourth of the four reserved slots that follow reset; the application points it at its empty default handler. [high]
- **`0x000005DA`** `vec_005_unused` (`Boot_Vec_005`) — Interrupt trampoline (save ER0/ER1, call application vector 5 via `0x17FFC`, RTE) for a CPU system vector (exact source not readable in the manual text); the application points it at its empty default handler. [med]
- **`0x000005F4`** `vec_006_unused` (`Boot_Vec_006`) — Interrupt trampoline (save ER0/ER1, call application vector 6 via `0x17FFC`, RTE) for the CPU system vector directly before NMI (exact source not readable in the manual text); the application points it at its empty default handler. [med]
- **`0x0000060E`** `vec_007_unused` (`Boot_Vec_007`) — Interrupt trampoline (save ER0/ER1, call application vector 7 via `0x17FFC`, RTE) for the NMI pin; the application points it at its empty default handler. [high]
- **`0x00000628`** `vec_008_unused` (`Boot_Vec_008`) — Interrupt trampoline (save ER0/ER1, call application vector 8 via `0x17FFC`, RTE) for the software trap instruction TRAPA, first of its four vectors; the application points it at its empty default handler. [high]
- **`0x00000642`** `vec_009_unused` (`Boot_Vec_009`) — Interrupt trampoline (save ER0/ER1, call application vector 9 via `0x17FFC`, RTE) for the software trap instruction TRAPA, second of its four vectors; the application points it at its empty default handler. [high]
- **`0x0000065C`** `vec_010_unused` (`Boot_Vec_010`) — Interrupt trampoline (save ER0/ER1, call application vector 10 via `0x17FFC`, RTE) for the software trap instruction TRAPA, third of its four vectors; the application points it at its empty default handler. [high]
- **`0x00000676`** `vec_011_unused` (`Boot_Vec_011`) — Interrupt trampoline (save ER0/ER1, call application vector 11 via `0x17FFC`, RTE) for the software trap instruction TRAPA, fourth of its four vectors; the application points it at its empty default handler. [high]
- **`0x00000690`** `vec_012_unused` (`Boot_Vec_012`) — Interrupt trampoline (save ER0/ER1, call application vector 12 via `0x17FFC`, RTE) for the first reserved slot between the TRAPA and flash vectors; the application points it at its empty default handler. [high]
- **`0x000006AA`** `vec_013_unused` (`Boot_Vec_013`) — Interrupt trampoline (save ER0/ER1, call application vector 13 via `0x17FFC`, RTE) for the second reserved slot between the TRAPA and flash vectors; the application points it at its empty default handler. [high]
- **`0x000006C4`** `vec_014_unused` (`Boot_Vec_014`) — Interrupt trampoline (save ER0/ER1, call application vector 14 via `0x17FFC`, RTE) for the third reserved slot between the TRAPA and flash vectors; the application points it at its empty default handler. [high]
- **`0x000006DE`** `vec_015_unused` (`Boot_Vec_015`) — Interrupt trampoline (save ER0/ER1, call application vector 15 via `0x17FFC`, RTE) for the fourth reserved slot between the TRAPA and flash vectors; the application points it at its empty default handler. [high]
- **`0x000006F8`** `vec_016_unused` (`Boot_Vec_016`) — Interrupt trampoline (save ER0/ER1, call application vector 16 via `0x17FFC`, RTE) for the flash controller's busy-access interrupt (IFMBSYA); the application points it at its empty default handler. [high]
- **`0x00000712`** `vec_017_unused` (`Boot_Vec_017`) — Interrupt trampoline (save ER0/ER1, call application vector 17 via `0x17FFC`, RTE) for the flash controller's ready interrupt (IFLRDY); the application points it at its empty default handler. [high]
- **`0x0000072C`** `vec_018_unused` (`Boot_Vec_018`) — Interrupt trampoline (save ER0/ER1, call application vector 18 via `0x17FFC`, RTE) for the watchdog's interval interrupt (IWDT); the application points it at its empty default handler. [high]
- **`0x00000746`** `vec_019_unused` (`Boot_Vec_019`) — Interrupt trampoline (save ER0/ER1, call application vector 19 via `0x17FFC`, RTE) for low-voltage detector stage one (ILVINT1); the application points it at its empty default handler. [high]
- **`0x00000760`** `vec_020_unused` (`Boot_Vec_020`) — Interrupt trampoline (save ER0/ER1, call application vector 20 via `0x17FFC`, RTE) for low-voltage detector stage two (ILVINT2); the application points it at its empty default handler. [high]
- **`0x0000077A`** `vec_021_unused` (`Boot_Vec_021`) — Interrupt trampoline (save ER0/ER1, call application vector 21 via `0x17FFC`, RTE) for the clock generator's automatic clock switch (ICKSW); the application points it at its empty default handler. [high]
- **`0x00000794`** `vec_022_unused` (`Boot_Vec_022`) — Interrupt trampoline (save ER0/ER1, call application vector 22 via `0x17FFC`, RTE) for external interrupt pin zero; the application points it at its empty default handler. [high]
- **`0x000007AE`** `vec_irq1_main_request` (`Boot_Vec_023`) — Interrupt trampoline: saves ER0/ER1, fetches entry 23 of the application vector table via `0x17FFC`, calls it, then RTE. Routes external interrupt pin one (P11, the Main CPU's request line) to the live handler `0x42B6`, which only sets a flag; the SPI frame itself is read later in the main loop. [high]
- **`0x000007C8`** `vec_024_unused` (`Boot_Vec_024`) — Interrupt trampoline (save ER0/ER1, call application vector 24 via `0x17FFC`, RTE) for external interrupt pin two; the application points it at its empty default handler. [high]
- **`0x000007E2`** `vec_025_unused` (`Boot_Vec_025`) — Interrupt trampoline (save ER0/ER1, call application vector 25 via `0x17FFC`, RTE) for external interrupt pin three; the application points it at its empty default handler. [high]
- **`0x000007FC`** `vec_026_unused` (`Boot_Vec_026`) — Interrupt trampoline (save ER0/ER1, call application vector 26 via `0x17FFC`, RTE) for external interrupt pin four; the application points it at its empty default handler. [high]
- **`0x00000816`** `vec_027_unused` (`Boot_Vec_027`) — Interrupt trampoline (save ER0/ER1, call application vector 27 via `0x17FFC`, RTE) for external interrupt pin five; the application points it at its empty default handler. [high]
- **`0x00000830`** `vec_028_unused` (`Boot_Vec_028`) — Interrupt trampoline (save ER0/ER1, call application vector 28 via `0x17FFC`, RTE) for external interrupt pin six; the application points it at its empty default handler. [high]
- **`0x0000084A`** `vec_029_unused` (`Boot_Vec_029`) — Interrupt trampoline (save ER0/ER1, call application vector 29 via `0x17FFC`, RTE) for external interrupt pin seven; the application points it at its empty default handler. [high]
- **`0x00000864`** `vec_030_unused` (`Boot_Vec_030`) — Interrupt trampoline (save ER0/ER1, call application vector 30 via `0x17FFC`, RTE) for A/D unit one, conversion end; the application points it at its empty default handler. [high]
- **`0x0000087E`** `vec_031_unused` (`Boot_Vec_031`) — Interrupt trampoline (save ER0/ER1, call application vector 31 via `0x17FFC`, RTE) for A/D unit one, compare condition; the application points it at its empty default handler. [high]
- **`0x00000898`** `vec_032_unused` (`Boot_Vec_032`) — Interrupt trampoline (save ER0/ER1, call application vector 32 via `0x17FFC`, RTE) for A/D unit two (absent on this part); the application points it at its empty default handler. [high]
- **`0x000008B2`** `vec_033_unused` (`Boot_Vec_033`) — Interrupt trampoline (save ER0/ER1, call application vector 33 via `0x17FFC`, RTE) for the DTC software-activated transfer end; the application points it at its empty default handler. [high]
- **`0x000008CC`** `vec_034_unused` (`Boot_Vec_034`) — Interrupt trampoline (save ER0/ER1, call application vector 34 via `0x17FFC`, RTE) for the reserved slot between the DTC and event-link vectors; the application points it at its empty default handler. [high]
- **`0x000008E6`** `vec_035_unused` (`Boot_Vec_035`) — Interrupt trampoline (save ER0/ER1, call application vector 35 via `0x17FFC`, RTE) for event link controller, event one; the application points it at its empty default handler. [high]
- **`0x00000900`** `vec_036_unused` (`Boot_Vec_036`) — Interrupt trampoline (save ER0/ER1, call application vector 36 via `0x17FFC`, RTE) for event link controller, event two; the application points it at its empty default handler. [high]
- **`0x0000091A`** `vec_037_unused` (`Boot_Vec_037`) — Interrupt trampoline (save ER0/ER1, call application vector 37 via `0x17FFC`, RTE) for serial channel SCI3_1, receive error; the application points it at its empty default handler. [high]
- **`0x00000934`** `vec_038_unused` (`Boot_Vec_038`) — Interrupt trampoline (save ER0/ER1, call application vector 38 via `0x17FFC`, RTE) for serial channel SCI3_1, receive full; the application points it at its empty default handler. [high]
- **`0x0000094E`** `vec_039_unused` (`Boot_Vec_039`) — Interrupt trampoline (save ER0/ER1, call application vector 39 via `0x17FFC`, RTE) for serial channel SCI3_1, transmit empty; the application points it at its empty default handler. [high]
- **`0x00000968`** `vec_040_unused` (`Boot_Vec_040`) — Interrupt trampoline (save ER0/ER1, call application vector 40 via `0x17FFC`, RTE) for serial channel SCI3_1, transmit end; the application points it at its empty default handler. [high]
- **`0x00000982`** `vec_sci3_2_rx_error` (`Boot_Vec_041`) — Interrupt trampoline: saves ER0/ER1, fetches entry 41 of the application vector table via `0x17FFC`, calls it, then RTE. Routes serial channel SCI3_2 receive error (Main CPU link) to `0x44FA`, which records an overrun. [high]
- **`0x0000099C`** `vec_sci3_2_rx_full` (`Boot_Vec_042`) — Interrupt trampoline: saves ER0/ER1, fetches entry 42 of the application vector table via `0x17FFC`, calls it, then RTE. Routes serial channel SCI3_2 receive full to `0x44FA`; because the DTC serves each byte, this only fires when the 21-byte DTC count is exhausted. [high]
- **`0x000009B6`** `vec_sci3_2_tx_empty` (`Boot_Vec_043`) — Interrupt trampoline: saves ER0/ER1, fetches entry 43 of the application vector table via `0x17FFC`, calls it, then RTE. Routes serial channel SCI3_2 transmit empty to `0x4522`, reached once the DTC has loaded the last byte of a reply. [high]
- **`0x000009D0`** `vec_sci3_2_tx_end` (`Boot_Vec_044`) — Interrupt trampoline: saves ER0/ER1, fetches entry 44 of the application vector table via `0x17FFC`, calls it, then RTE. Routes serial channel SCI3_2 transmit end to `0x453A`, which releases the link after a reply. [high]
- **`0x000009EA`** `vec_sci3_3_rx_error` (`Boot_Vec_045`) — Interrupt trampoline: saves ER0/ER1, fetches entry 45 of the application vector table via `0x17FFC`, calls it, then RTE. Routes serial channel SCI3_3 receive error (external 9600 baud input) to `0x5A46`, where the bad byte is dropped. [high]
- **`0x00000A04`** `vec_sci3_3_rx_full` (`Boot_Vec_046`) — Interrupt trampoline: saves ER0/ER1, fetches entry 46 of the application vector table via `0x17FFC`, calls it, then RTE. Routes serial channel SCI3_3 receive full to `0x5A46`, which stores the byte in the 60-byte ring. [high]
- **`0x00000A1E`** `vec_047_unused` (`Boot_Vec_047`) — Interrupt trampoline (save ER0/ER1, call application vector 47 via `0x17FFC`, RTE) for serial channel SCI3_3, transmit empty (this channel only receives); the application points it at its empty default handler. [high]
- **`0x00000A38`** `vec_048_unused` (`Boot_Vec_048`) — Interrupt trampoline (save ER0/ER1, call application vector 48 via `0x17FFC`, RTE) for serial channel SCI3_3, transmit end; the application points it at its empty default handler. [high]
- **`0x00000A52`** `vec_049_unused` (`Boot_Vec_049`) — Interrupt trampoline (save ER0/ER1, call application vector 49 via `0x17FFC`, RTE) for the first of ten reserved slots between the serial and IIC2/SSU vectors; the application points it at its empty default handler. [high]
- **`0x00000A6C`** `vec_050_unused` (`Boot_Vec_050`) — Interrupt trampoline (save ER0/ER1, call application vector 50 via `0x17FFC`, RTE) for the second of ten reserved slots between the serial and IIC2/SSU vectors; the application points it at its empty default handler. [high]
- **`0x00000A86`** `vec_051_unused` (`Boot_Vec_051`) — Interrupt trampoline (save ER0/ER1, call application vector 51 via `0x17FFC`, RTE) for the third of ten reserved slots between the serial and IIC2/SSU vectors; the application points it at its empty default handler. [high]
- **`0x00000AA0`** `vec_052_unused` (`Boot_Vec_052`) — Interrupt trampoline (save ER0/ER1, call application vector 52 via `0x17FFC`, RTE) for the fourth of ten reserved slots between the serial and IIC2/SSU vectors; the application points it at its empty default handler. [high]
- **`0x00000ABA`** `vec_053_unused` (`Boot_Vec_053`) — Interrupt trampoline (save ER0/ER1, call application vector 53 via `0x17FFC`, RTE) for the fifth of ten reserved slots between the serial and IIC2/SSU vectors; the application points it at its empty default handler. [high]
- **`0x00000AD4`** `vec_054_unused` (`Boot_Vec_054`) — Interrupt trampoline (save ER0/ER1, call application vector 54 via `0x17FFC`, RTE) for the sixth of ten reserved slots between the serial and IIC2/SSU vectors; the application points it at its empty default handler. [high]
- **`0x00000AEE`** `vec_055_unused` (`Boot_Vec_055`) — Interrupt trampoline (save ER0/ER1, call application vector 55 via `0x17FFC`, RTE) for the seventh of ten reserved slots between the serial and IIC2/SSU vectors; the application points it at its empty default handler. [high]
- **`0x00000B08`** `vec_056_unused` (`Boot_Vec_056`) — Interrupt trampoline (save ER0/ER1, call application vector 56 via `0x17FFC`, RTE) for the eighth of ten reserved slots between the serial and IIC2/SSU vectors; the application points it at its empty default handler. [high]
- **`0x00000B22`** `vec_057_unused` (`Boot_Vec_057`) — Interrupt trampoline (save ER0/ER1, call application vector 57 via `0x17FFC`, RTE) for the ninth of ten reserved slots between the serial and IIC2/SSU vectors; the application points it at its empty default handler. [high]
- **`0x00000B3C`** `vec_058_unused` (`Boot_Vec_058`) — Interrupt trampoline (save ER0/ER1, call application vector 58 via `0x17FFC`, RTE) for the tenth of ten reserved slots between the serial and IIC2/SSU vectors; the application points it at its empty default handler. [high]
- **`0x00000B56`** `vec_059_unused` (`Boot_Vec_059`) — Interrupt trampoline (save ER0/ER1, call application vector 59 via `0x17FFC`, RTE) for the IIC2/SSU block, error and stop conditions; the application points it at its empty default handler. [high]
- **`0x00000B70`** `vec_060_unused` (`Boot_Vec_060`) — Interrupt trampoline (save ER0/ER1, call application vector 60 via `0x17FFC`, RTE) for the IIC2/SSU block, receive full; the application points it at its empty default handler. [high]
- **`0x00000B8A`** `vec_061_unused` (`Boot_Vec_061`) — Interrupt trampoline (save ER0/ER1, call application vector 61 via `0x17FFC`, RTE) for the IIC2/SSU block, transmit empty; the application points it at its empty default handler. [high]
- **`0x00000BA4`** `vec_062_unused` (`Boot_Vec_062`) — Interrupt trampoline (save ER0/ER1, call application vector 62 via `0x17FFC`, RTE) for the IIC2/SSU block, transmit end; the application points it at its empty default handler. [high]
- **`0x00000BBE`** `vec_063_unused` (`Boot_Vec_063`) — Interrupt trampoline (save ER0/ER1, call application vector 63 via `0x17FFC`, RTE) for the first of six reserved slots between the IIC2/SSU and timer vectors; the application points it at its empty default handler. [high]
- **`0x00000BD8`** `vec_064_unused` (`Boot_Vec_064`) — Interrupt trampoline (save ER0/ER1, call application vector 64 via `0x17FFC`, RTE) for the second of six reserved slots between the IIC2/SSU and timer vectors; the application points it at its empty default handler. [high]
- **`0x00000BF2`** `vec_065_unused` (`Boot_Vec_065`) — Interrupt trampoline (save ER0/ER1, call application vector 65 via `0x17FFC`, RTE) for the third of six reserved slots between the IIC2/SSU and timer vectors; the application points it at its empty default handler. [high]
- **`0x00000C0C`** `vec_066_unused` (`Boot_Vec_066`) — Interrupt trampoline (save ER0/ER1, call application vector 66 via `0x17FFC`, RTE) for the fourth of six reserved slots between the IIC2/SSU and timer vectors; the application points it at its empty default handler. [high]
- **`0x00000C26`** `vec_067_unused` (`Boot_Vec_067`) — Interrupt trampoline (save ER0/ER1, call application vector 67 via `0x17FFC`, RTE) for the fifth of six reserved slots between the IIC2/SSU and timer vectors; the application points it at its empty default handler. [high]
- **`0x00000C40`** `vec_068_unused` (`Boot_Vec_068`) — Interrupt trampoline (save ER0/ER1, call application vector 68 via `0x17FFC`, RTE) for the sixth of six reserved slots between the IIC2/SSU and timer vectors; the application points it at its empty default handler. [high]
- **`0x00000C5A`** `vec_069_unused` (`Boot_Vec_069`) — Interrupt trampoline (save ER0/ER1, call application vector 69 via `0x17FFC`, RTE) for Timer RA and the hardware LIN unit; the application points it at its empty default handler. [high]
- **`0x00000C74`** `vec_070_unused` (`Boot_Vec_070`) — Interrupt trampoline (save ER0/ER1, call application vector 70 via `0x17FFC`, RTE) for Timer RB underflow; the application points it at its empty default handler. [high]
- **`0x00000C8E`** `vec_timer_rc_tick` (`Boot_Vec_071`) — Interrupt trampoline: saves ER0/ER1, fetches entry 71 of the application vector table via `0x17FFC`, calls it, then RTE. Routes Timer RC compare match A to `0x437E`, the 0.5 ms software time base. [high]
- **`0x00000CA8`** `vec_072_unused` (`Boot_Vec_072`) — Interrupt trampoline (save ER0/ER1, call application vector 72 via `0x17FFC`, RTE) for Timer RC compare match B; the application points it at its empty default handler. [high]
- **`0x00000CC2`** `vec_073_unused` (`Boot_Vec_073`) — Interrupt trampoline (save ER0/ER1, call application vector 73 via `0x17FFC`, RTE) for Timer RC compare match C; the application points it at its empty default handler. [high]
- **`0x00000CDC`** `vec_074_unused` (`Boot_Vec_074`) — Interrupt trampoline (save ER0/ER1, call application vector 74 via `0x17FFC`, RTE) for Timer RC compare match D; the application points it at its empty default handler. [high]
- **`0x00000CF6`** `vec_075_unused` (`Boot_Vec_075`) — Interrupt trampoline (save ER0/ER1, call application vector 75 via `0x17FFC`, RTE) for Timer RC overflow; the application points it at its empty default handler. [high]
- **`0x00000D10`** `vec_076_unused` (`Boot_Vec_076`) — Interrupt trampoline (save ER0/ER1, call application vector 76 via `0x17FFC`, RTE) for Timer RD unit zero, channel zero, compare match A; the application points it at its empty default handler. [high]
- **`0x00000D2A`** `vec_077_unused` (`Boot_Vec_077`) — Interrupt trampoline (save ER0/ER1, call application vector 77 via `0x17FFC`, RTE) for Timer RD unit zero, channel zero, compare match B; the application points it at its empty default handler. [high]
- **`0x00000D44`** `vec_078_unused` (`Boot_Vec_078`) — Interrupt trampoline (save ER0/ER1, call application vector 78 via `0x17FFC`, RTE) for Timer RD unit zero, channel zero, compare match C; the application points it at its empty default handler. [high]
- **`0x00000D5E`** `vec_079_unused` (`Boot_Vec_079`) — Interrupt trampoline (save ER0/ER1, call application vector 79 via `0x17FFC`, RTE) for Timer RD unit zero, channel zero, compare match D; the application points it at its empty default handler. [high]
- **`0x00000D78`** `vec_080_unused` (`Boot_Vec_080`) — Interrupt trampoline (save ER0/ER1, call application vector 80 via `0x17FFC`, RTE) for Timer RD unit zero, channel zero, overflow; the application points it at its empty default handler. [high]
- **`0x00000D92`** `vec_081_unused` (`Boot_Vec_081`) — Interrupt trampoline (save ER0/ER1, call application vector 81 via `0x17FFC`, RTE) for Timer RD unit zero, channel zero, underflow; the application points it at its empty default handler. [high]
- **`0x00000DAC`** `vec_082_unused` (`Boot_Vec_082`) — Interrupt trampoline (save ER0/ER1, call application vector 82 via `0x17FFC`, RTE) for Timer RD unit zero, channel one, compare match A; the application points it at its empty default handler. [high]
- **`0x00000DC6`** `vec_083_unused` (`Boot_Vec_083`) — Interrupt trampoline (save ER0/ER1, call application vector 83 via `0x17FFC`, RTE) for Timer RD unit zero, channel one, compare match B; the application points it at its empty default handler. [high]
- **`0x00000DE0`** `vec_084_unused` (`Boot_Vec_084`) — Interrupt trampoline (save ER0/ER1, call application vector 84 via `0x17FFC`, RTE) for Timer RD unit zero, channel one, compare match C; the application points it at its empty default handler. [high]
- **`0x00000DFA`** `vec_085_unused` (`Boot_Vec_085`) — Interrupt trampoline (save ER0/ER1, call application vector 85 via `0x17FFC`, RTE) for Timer RD unit zero, channel one, compare match D; the application points it at its empty default handler. [high]
- **`0x00000E14`** `vec_086_unused` (`Boot_Vec_086`) — Interrupt trampoline (save ER0/ER1, call application vector 86 via `0x17FFC`, RTE) for Timer RD unit zero, channel one, overflow; the application points it at its empty default handler. [high]
- **`0x00000E2E`** `vec_087_unused` (`Boot_Vec_087`) — Interrupt trampoline (save ER0/ER1, call application vector 87 via `0x17FFC`, RTE) for Timer RD unit one, channel two, compare match A; the application points it at its empty default handler. [high]
- **`0x00000E48`** `vec_088_unused` (`Boot_Vec_088`) — Interrupt trampoline (save ER0/ER1, call application vector 88 via `0x17FFC`, RTE) for Timer RD unit one, channel two, compare match B; the application points it at its empty default handler. [high]
- **`0x00000E62`** `vec_089_unused` (`Boot_Vec_089`) — Interrupt trampoline (save ER0/ER1, call application vector 89 via `0x17FFC`, RTE) for Timer RD unit one, channel two, compare match C; the application points it at its empty default handler. [high]
- **`0x00000E7C`** `vec_090_unused` (`Boot_Vec_090`) — Interrupt trampoline (save ER0/ER1, call application vector 90 via `0x17FFC`, RTE) for Timer RD unit one, channel two, compare match D; the application points it at its empty default handler. [high]
- **`0x00000E96`** `vec_091_unused` (`Boot_Vec_091`) — Interrupt trampoline (save ER0/ER1, call application vector 91 via `0x17FFC`, RTE) for Timer RD unit one, channel two, overflow; the application points it at its empty default handler. [high]
- **`0x00000EB0`** `vec_092_unused` (`Boot_Vec_092`) — Interrupt trampoline (save ER0/ER1, call application vector 92 via `0x17FFC`, RTE) for Timer RD unit one, channel two, underflow; the application points it at its empty default handler. [high]
- **`0x00000ECA`** `vec_093_unused` (`Boot_Vec_093`) — Interrupt trampoline (save ER0/ER1, call application vector 93 via `0x17FFC`, RTE) for Timer RD unit one, channel three, compare match A; the application points it at its empty default handler. [high]
- **`0x00000EE4`** `vec_094_unused` (`Boot_Vec_094`) — Interrupt trampoline (save ER0/ER1, call application vector 94 via `0x17FFC`, RTE) for Timer RD unit one, channel three, compare match B; the application points it at its empty default handler. [high]
- **`0x00000EFE`** `vec_095_unused` (`Boot_Vec_095`) — Interrupt trampoline (save ER0/ER1, call application vector 95 via `0x17FFC`, RTE) for Timer RD unit one, channel three, compare match C; the application points it at its empty default handler. [high]
- **`0x00000F18`** `vec_096_unused` (`Boot_Vec_096`) — Interrupt trampoline (save ER0/ER1, call application vector 96 via `0x17FFC`, RTE) for Timer RD unit one, channel three, compare match D; the application points it at its empty default handler. [high]
- **`0x00000F32`** `vec_097_unused` (`Boot_Vec_097`) — Interrupt trampoline (save ER0/ER1, call application vector 97 via `0x17FFC`, RTE) for Timer RD unit one, channel three, overflow; the application points it at its empty default handler. [high]
- **`0x00000F4C`** `vec_098_unused` (`Boot_Vec_098`) — Interrupt trampoline (save ER0/ER1, call application vector 98 via `0x17FFC`, RTE) for the first reserved slot after the Timer RD vectors; the application points it at its empty default handler. [high]
- **`0x00000F66`** `vec_099_unused` (`Boot_Vec_099`) — Interrupt trampoline (save ER0/ER1, call application vector 99 via `0x17FFC`, RTE) for the second reserved slot after the Timer RD vectors; the application points it at its empty default handler. [high]
- **`0x00000F80`** `vec_100_unused` (`Boot_Vec_100`) — Interrupt trampoline (save ER0/ER1, call application vector 100 via `0x17FFC`, RTE) for Timer RE (clock), seconds; the application points it at its empty default handler. [high]
- **`0x00000F9A`** `vec_101_unused` (`Boot_Vec_101`) — Interrupt trampoline (save ER0/ER1, call application vector 101 via `0x17FFC`, RTE) for Timer RE (clock), minutes; the application points it at its empty default handler. [high]
- **`0x00000FB4`** `vec_102_unused` (`Boot_Vec_102`) — Interrupt trampoline (save ER0/ER1, call application vector 102 via `0x17FFC`, RTE) for Timer RE (clock), hours; the application points it at its empty default handler. [high]
- **`0x00000FCE`** `vec_103_unused` (`Boot_Vec_103`) — Interrupt trampoline (save ER0/ER1, call application vector 103 via `0x17FFC`, RTE) for Timer RE (clock), day change; the application points it at its empty default handler. [high]
- **`0x00000FE8`** `vec_104_unused` (`Boot_Vec_104`) — Interrupt trampoline (save ER0/ER1, call application vector 104 via `0x17FFC`, RTE) for Timer RE (clock), week change; the application points it at its empty default handler. [high]
- **`0x00001002`** `vec_105_unused` (`Boot_Vec_105`) — Interrupt trampoline (save ER0/ER1, call application vector 105 via `0x17FFC`, RTE) for the slot after the Timer RE week vector (source not identified in the manual text); the application points it at its empty default handler. [med]
- **`0x0000101C`** `vec_106_unused` (`Boot_Vec_106`) — Interrupt trampoline (save ER0/ER1, call application vector 106 via `0x17FFC`, RTE) for the first of three reserved slots before Timer RG; the application points it at its empty default handler. [high]
- **`0x00001036`** `vec_107_unused` (`Boot_Vec_107`) — Interrupt trampoline (save ER0/ER1, call application vector 107 via `0x17FFC`, RTE) for the second of three reserved slots before Timer RG; the application points it at its empty default handler. [high]
- **`0x00001050`** `vec_108_unused` (`Boot_Vec_108`) — Interrupt trampoline (save ER0/ER1, call application vector 108 via `0x17FFC`, RTE) for the third of three reserved slots before Timer RG; the application points it at its empty default handler. [high]
- **`0x0000106A`** `vec_109_unused` (`Boot_Vec_109`) — Interrupt trampoline (save ER0/ER1, call application vector 109 via `0x17FFC`, RTE) for Timer RG compare match A; the application points it at its empty default handler. [high]
- **`0x00001084`** `vec_110_unused` (`Boot_Vec_110`) — Interrupt trampoline (save ER0/ER1, call application vector 110 via `0x17FFC`, RTE) for Timer RG compare match B; the application points it at its empty default handler. [high]
- **`0x0000109E`** `vec_111_unused` (`Boot_Vec_111`) — Interrupt trampoline (save ER0/ER1, call application vector 111 via `0x17FFC`, RTE) for Timer RG overflow; the application points it at its empty default handler. [high]
- **`0x000010B8`** `vec_112_unused` (`Boot_Vec_112`) — Interrupt trampoline (save ER0/ER1, call application vector 112 via `0x17FFC`, RTE) for Timer RG underflow, the last vector; the application points it at its empty default handler. [high]
- **`0x000010D2`** `boot_reset` (`Boot_Vec_000_Reset`) — Reset entry: SP = 0xFFFF80, un-gates the watchdog module, rewrites its control registers (TCSRWD `97 A3 87`, TMWD `F7 F8`) and gates it again, starts the crystal and selects it as system clock, then checks the application signature. Valid: jumps through `0x17FFC` to the application reset. Invalid: port setup and endless update mode. [high]
- **`0x00001176`** `boot_app_signature_differs` (`sub_1176`) — Compares 9 bytes at `0x17FF0` with the boot ROM's own `Icom Inc` string at `0x540`; returns 0 when the application image is complete, 1 otherwise. [high]
- **`0x00001196`** `boot_link_poll_rx_byte` (`sub_1196`) — Polled receive of one byte from the Main CPU into `*buf` (ER0). If P11 (request, active low) is high it returns 1 at once. Otherwise it routes P26 to RXD_2, enables SCI3_2 receive, drives PB5 low (ready), and waits for P11 to go high. If RDRF or OER is set it stores RDR in `*buf` and sets the result to 0 (else 1), clearing OER/FER/PER (`SSR &= 0xC7`) whenever any of RDRF/OER/FER/PER was set; finally it releases PB5 high, disables receive, returns P26 to port mode and returns the result in R0L. [high]
- **`0x00001200`** `boot_link_send_byte` (`sub_1200`) — Polled transmit of one byte (R0L) to the Main CPU. Gives up silently if P11 is low; waits for P26 high, pulls P27 low as send request, and waits for the Main CPU to pull P26 low (if P11 falls meanwhile, releases P27, receives and discards one incoming byte via `0x1196`, and retries). Then switches P27 to TXD_2, enables SCI3_2 transmit, waits for TDRE, writes TDR and clears TDRE, waits for TEND, disables transmit, drives P27 high and returns P27 to port mode. [high]
- **`0x00001272`** `boot_send_error_and_hang` (`sub_1272`) — Sends the five characters `ERROR` and loops forever; the only way out is a hardware reset by the Main CPU. [high]
- **`0x00001292`** `boot_short_delay` (`sub_1292`) — Busy-wait of `n` outer loops, each running a two-count loop on a stack variable; used as poll spacing in the receive timeout. [high]
- **`0x000012AC`** `boot_link_rx_byte_timeout` (`sub_12AC`) — Polls `0x1196` up to 400,000 times with a short delay between attempts; stores the byte and returns 0, or returns 1 on timeout. [high]
- **`0x000012E4`** `boot_match_target_id` (`sub_12E4`) — Takes one received byte, shifts it into a 9-byte window and compares the window with `ICOM3393S`. On a match it answers `0x55` and returns 0; otherwise returns 1. [high]
- **`0x00001346`** `boot_check_mode_code` (`sub_1346`) — Validates handshake byte B (pointer in ER0) against the unit's 10-byte NUL-terminated tag string at `0x500`. Accepts `0x63` always (and normalises any value to `0x63` if the tag were `P-SCAN ON`), `0x1E` with tag `CTCSS AGC` (this image), `0x28` with tag `MSK TRAIN`; anything else becomes `0x0A`, the reject code. Writes the result back through the pointer and returns it in R0L. [high]
- **`0x000013BA`** `boot_version_to_number` (`sub_13BA`) — Packs an ASCII version string of `len` characters into a 32-bit number, 4 bits per character: digits keep their value, `-`, `.`, `A`, `J` and `E` count as 0, any other character makes the result 0. [high]
- **`0x0000140A`** `boot_version_is_older` (`sub_140A`) — Returns 1 if the 8-character version offered by the updater is numerically below the minimum version stored at `0x41CD` (`0.00-000`, so nothing is ever refused with this image). [high]
- **`0x0000142E`** `boot_cipher_decrypt_byte` (`sub_142E`) — Rolling cipher: returns `c ^ (state + counter)`, stores the plain byte as the new state and increments the counter. [high]
- **`0x00001452`** `boot_receive_ram_loader` (`sub_1452`) — Seven-step state machine for the handshake in the table above: echo, seed, mode code, version check, length, then decrypting the RAM loader into `0xFFE0FC`. When complete it copies the flash routines to `0xFFDF80` and the block table to `0xFFE5FC`, erases all application blocks and answers `0xAA`. Returns 0 on success and 1 on timeout; a rejected mode code or version and an erase failure do not return, they send `0xFF` and hang in `0x1272` (`ERROR`). [high]
- **`0x00001638`** `boot_link_init` (`sub_1638`) — Prepares the Main CPU link for polled use: stops SCI3_3 and gates its clock, clears the IRQ1 pin function, keeps P25 as SCK3_2, leaves P26/P27 as port pins, and sets SCI3_2 to clocked synchronous mode with external clock (SMR `0x80`, SCR3 `0x02`). [high]
- **`0x00001674`** `boot_update_mode` (`sub_1674`) — Update mode, never returns. Disables interrupts, sets up the link, waits for the target ID, receives the RAM loader, then calls it at `0xFFE0FC` with the current cipher state in R0L and counter in R0H. Any failure sends `ERROR`. Also entered from the running application by the `FB 02 FE` command. [high]
- **`0x000016CC`** `boot_memcmp` (`sub_16CC`) — Compares two byte strings over a 16-bit length passed on the stack; returns 0 if equal, 1 at the first difference. [high]
- **`0x000016FA`** `boot_memcpy` (`sub_16FA`) — Copies a 32-bit byte count (passed on the stack) from ER1 to ER0, one byte at a time. [high]
- **`0x0000171E`** `port_init_run` (`sub_171E`) — Sets data and direction registers of all ports for normal operation: P1 dir `E8`, P2 `84`/`9D` (P27 and P22 high), P3 `80`/`BF`, P5 `00`/`3F`, P6 `40`/`C0` (P66 high = DDS held in reset), PB `30`/`F1`, the rest inputs. Used by boot update mode and again by the application after wake-up. [high]
- **`0x00001760`** `flash_erase_boot_block` (`sub_1760`) — Runs from RAM at `0xFFDF80`. Calls the class eraser with class 1, i.e. erases the 16 KB boot block. The RAM loader calls it when it finds that the boot area must change. [high]
- **`0x00001768`** `flash_select_ew1` (`sub_1768`) — Runs from RAM at `0xFFDF88`. Selects erase/write mode EW1 with 16-bit writes via `0x1882` and returns 0. First step of the application erase. [high]
- **`0x00001770`** `flash_get_error` (`sub_1770`) — Decodes FLMSTR after an operation: 1 if FMEBSF and FMPRSF are both set (command sequence error), 2 for FMEBSF alone (erase error), 3 for FMPRSF alone (program error), 0 if clean. [high]
- **`0x0000179E`** `flash_erase_block` (`sub_179E`) — Erases block 0..3: enables flash commands, writes the block-erase command to the start address taken from the table copy at `0xFFE5FC`, waits for FMRDY and returns 0, or clears the status and returns 1 on error or if the index is above 3. [high]
- **`0x000017EC`** `flash_erase_class` (`sub_17EC`) — Walks blocks 3 down to 0 and erases each whose class word equals the argument (0 = application, 1 = boot), allowing three attempts per block. Returns 1 if a block fails, 0 when done. [high]
- **`0x0000183E`** `flash_erase_with_retry` (`sub_183E`) — Takes {block, tries}; repeats the block erase while it returns 1, decrementing `tries`. A non-zero `tries` on return means success. [high]
- **`0x00001870`** `flash_mode_ew0` (`sub_1870`) — FLMCR1: clears FMEWMOD (EW0 mode, CPU keeps running from RAM) and sets FMWUS (word writes). Not called in this image. [high]
- **`0x00001882`** `flash_mode_ew1` (`sub_1882`) — FLMCR1: sets both FMEWMOD (EW1 mode) and FMWUS; reached through `0x1768`. [high]
- **`0x00001894`** `flash_cmd_block_erase` (`sub_1894`) — Issues the two-word block-erase command `0x2020`, `0xD0D0` at the flash address in ER0. [high]
- **`0x000018A2`** `flash_cmd_program_4` (`sub_18A2`) — Issues the program command `0x4141` followed by the two data words of ER1 at the flash address in ER0 (4 bytes per command). Copied to RAM but unused, since the RAM loader has its own copy. [high]
- **`0x000018B2`** `flash_cmd_clear_status` (`sub_18B2`) — Writes the clear-status command `0x5050` to the flash address in ER0 after a failed operation. [high]
- **`0x000018BA`** `flash_cmd_enable` (`sub_18BA`) — Writes FLMCR1 twice, first with FMCMDEN and FMLBD cleared, then with both set, which is the required unlock sequence for flash commands with lock bits disabled. [high]
