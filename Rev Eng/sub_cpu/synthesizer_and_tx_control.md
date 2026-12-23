# Synthesizer and transmit gating (Sub CPU)

This subsystem converts the operating frequency and mode received from the Main CPU into the radio's first and third local oscillators, chooses the VCO and dividers, and controls the four transmit-enable lines. It is the heart of the Sub CPU firmware.

Two DDS chips hang on a shared bit-banged SPI bus. They are identified from their register maps and bit order, not from markings: an Analog Devices **AD995x** family DDS (AD9951 type: registers 0..5 of 4, 3, 2, 1, 4, 2 bytes) and an **AD9833** type waveform generator (16-bit words with `4000`/`8000` frequency and `C000`/`E000` phase prefixes). The clock frequencies below follow exactly from the constants in the code.

## How it works

### Frequency plan

| Quantity | Value |
|---|---|
| 1st IF | 124.487 MHz (LSB, USB, CW, RTTY, AM, FM, DV); 134.732 MHz (WFM) |
| 1st LO | f + 1st IF (above the signal) |
| 2nd LO | 124.032 MHz, not controlled here; derived: 124.487 - 0.455 = 134.732 - 10.7 = 124.032, and exactly one third of the DDS clock |
| 2nd IF | 455 kHz (10.7 MHz in WFM) |
| 3rd LO | 419 kHz, giving a 36 kHz IF for the IF DSP (off in WFM) |
| DDS clock | 372.096 MHz (AD995x); 10.336 MHz (AD9833), = 372.096 / 36 |

### First LO (`0x4DC4` / `0x4E36`)

```
LO1 = f + IF1 + modeOffset[mode] + RIT - shift
  modeOffset (0x62A0): LSB -1500, USB +1500, others 0
  RIT                : only if enabled and neither TX nor flag bit 1 is active
  shift              : 170 / 200 / 425 Hz, only for RTTY and RTTY-R
```

The DDS tuning word, 32 bits, is computed in 48-bit integer arithmetic:

| Band (f, or f + 10.245 MHz in WFM) | Code | Meaning |
|---|---|---|
| < 30 MHz | `FTW = 4*LO1 + (LO1*296*4349 + 363375) / 38250 / 19` | DDS output = LO1 / 2 |
| 30 .. 400 MHz | `FTW = 2*LO1 + (LO1*148*4349 + 363375) / 38250 / 19` | DDS output = LO1 / 4 |
| >= 400 MHz | `FTW = LO1 + (LO1*74*4349 + 363375) / 38250 / 19` | DDS output = LO1 / 8 |

Each line equals `round(LO1/N * 2^32 / 372,096,000)` **exactly** (checked with rational arithmetic, remainder 0), with N = 2, 4, 8. The constant 363375 is half of 38250*19 = 726750, i.e. rounding. Over the tuning range the DDS output lies between about 38.6 MHz (just above 30 MHz) and 131 MHz (just below 400 MHz). It presumably is the reference of a PLL whose VCO runs at 2, 4 or 8 times that.

Example: 14.100000 MHz USB gives LO1 = 138,588,500 Hz and a DDS output of 69,294,250 Hz.

DDS amplitude (ASF register): `2900` below 13.9 MHz, `3C00` from 13.9 to 15 MHz, `1600` from 15 to 30 MHz, `3C00` from 30 MHz up (tests at `0x5136`..`0x5150` and `0x5026`). The reason for the steps is not visible in the code.

### Third LO (`0x4E06` / `0x526C`)

```
LO3 = 419000 + modeOffset2[mode] +/- pitch +/- mark - shift
FTW28 = (LO3 * 2^21 + 40375) / 250 / 323     = round(LO3 * 2^28 / 10,336,000)
```

`modeOffset2` (`0x62B4`) is again -1500 / +1500 for LSB / USB. The other terms are chosen by a control byte from `0x62C8`, 10 entries for RX and 10 for TX:

| Bit | Meaning |
|---|---|
| 7, 6 | use CW pitch; 6 = 1 subtract, 0 add |
| 5, 4 | use RTTY mark; 4 = 1 subtract, 0 add |
| 3 | subtract RTTY shift |

| | CW | CW-R | RTTY | RTTY-R | others |
|---|---|---|---|---|---|
| RX | `C0`: - pitch | `80`: + pitch | `38`: - mark - shift | `20`: + mark | 0 |
| TX | 0 | 0 | `38`: - mark - shift | `38`: - mark - shift | 0 |

The new 28-bit word goes to the AD9833 frequency register that is **not** in use, then the select bit (control word bit 11) is toggled, so the change is phase-continuous. In WFM the output is put to sleep (bit 6).

### VCO and divider selection (table `0x61EC`)

| Range (MHz) | P5x VCO line | P20 | P23 | P24 | P67 | TX line |
|---|---|---|---|---|---|---|
| 0.03 - 15 | P50 | 0 | 1 | 1 | 0 | P15 |
| 15 - 30 | P51 | 0 | 1 | 1 | 0 | P15 |
| 30 - 60 | P51 | 1 | 0 | 1 | 1 | P15 |
| 60 - 74.8 | P52 | 1 | 0 | 1 | 1 | P15 |
| 74.8 - 108 | P52 | 1 | 0 | 1 | 1 | P16 |
| 108 - 115.513 | P52 | 0 | 1 | 1 | 1 | P16 |
| 115.513 - 148.000001 | P53 | 0 | 1 | 1 | 1 | P16 |
| 148.000001 - 400 | P54 | 0 | 1 | 1 | 1 | P16 |
| >= 400 | P55 | 0 | 1 | 0 | 1 | P17 |

(P67, P24) = 01, 11, 10 match the divide-by-2, 4 and 8 ranges one to one, so these two pins very likely set the loop divider. For WFM the VCO row is chosen by f + 10.245 MHz, since the LO is that much higher.

### Transmit gating

P12 is the hardware TX request from the Main CPU. The TX lines (P13 = TX on, plus one of P15 / P16 / P17 for HF+50 / VHF / UHF) are raised only if all of these hold: P12 high, flag bit 0 (TX) received, a frequency has been received since start-up, mode is not WFM, and the synthesizer has been initialised.

If new tuning data arrives while the lines are active and it would make TX illegal (TX flag gone, no frequency, or WFM), the tuner refuses to retune, first drops the TX lines, and retunes on the next loop pass. LO switching is thus never done with an illegal TX state still keyed.

### SPI details

| Pin | Function |
|---|---|
| P30 | clock, shared |
| P31 | data, shared, MSB first |
| P32 | AD995x chip select, active low |
| P33 | AD995x I/O update (low while loading, rising edge applies) |
| P35 | AD9833 FSYNC, active low |
| P66 | AD995x reset (high = reset) |

The AD995x latches on the rising clock edge (`0x5FA8`), the AD9833 on the falling edge (`0x6020`). Interrupts are blocked for each byte.

AD995x start-up registers (`0x6276`): CFR1 = `02000202` (manual amplitude control, 3-wire input), CFR2 = `000000` (clock multiplier off), ASF = `2900`, ARR = `00`, FTW0 = 0, POW0 = 0. AD9833 start-up words (`0x6266`): `2140 4000 4000 8000 8000 C000 E000 2040`.

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| `FFE0FE` (u32), `FFE134` | mode in effect (internal numbering 0..9) | `0x54BE` |
| `FFE12A` bit 7 | TX lines active | `0x5BE2` |
| `FFE12C`, `FFE130` | frequency in Hz | `0x54BE` |
| `FFE135`, `FFE136` | RTTY mark index, shift index | `0x54BE` |
| `FFE138` / `FFE13A` / `FFE13C` | CW pitch / RIT on / RIT offset (signed) | `0x54BE` |
| `FFE1D6` | 7 TX, 6 flag bit 1, 5 drop TX before retune, 4 no frequency received yet | `0x54BE`, `0x5BE2` |
| `FFE1D9` | band index 0..8 | `0x4462` |
| `FFE286`, `FFE2A0` | new / loaded AD995x tuning word | `0x4E36` |
| `FFE28A`, `FFE28C` | new / loaded amplitude | `0x4E36` |
| `FFE2A4`, `FFE2A8` | loaded AD9833 word / control word | `0x526C` |
| `FFE2AA` | synthesizer initialised | `0x4D80` |
| `FFE2AB..AD`, `FFE2AE..B0` | wanted / written VCO and divider pins | `0x4E36` |
| `FFE2B2` | TX lines as last written | `0x5B6C` |
| `0x6294`, `0x629A` | RTTY mark {1275, 1615, 2125}, shift {170, 200, 425} | tables |

## Interfaces

- Input: parameters 0..11 and 15 from `link_store_parameters`, plus pin P12.
- Output: two DDS chips, VCO/divider pins, TX lines.
- IDA's function boundaries are misleading: `sub_4DC4` is only a stub that snapshots inputs and jumps to the first-LO code at `0x4E36`, and `sub_4E06` is a stub that jumps to the third-LO code at `0x526C`. Both bodies are stored under `sub_4E06`.

## Open questions

- P20 / P23 (complementary; P20 set only for 30-108 MHz): purpose unknown.
- The chip identities and the statement "DDS drives a PLL as reference" are inferred; a service manual would settle them.

## Functions

- **`0x00004462`** `freq_to_band_index` (`sub_4462`) — Returns the row 0..8 of the VCO table for a frequency in Hz, using the limits 15, 30, 60, 74.8, 108, 115.513, 148.000001 and 400 MHz; starts from the middle entry to save compares. [high]
- **`0x00004B2A`** `dds1_write_register` (`sub_4B2A`) — Writes one AD995x register: R0L = register address, R0H = data length 1..4, ER1 = data bytes. Frames the transfer with P32 low and sends the address first. [high]
- **`0x00004B84`** `dds1_write_ftw` (`sub_4B84`) — Writes the four-byte tuning word at ER0 to AD995x register 4 (FTW0), chip select on P32. [high]
- **`0x00004BB4`** `dds1_write_amplitude` (`sub_4BB4`) — Writes a two-byte amplitude scale factor at ER0 to AD995x register 2 (ASF). [high]
- **`0x00004BDC`** `dds2_write_word` (`sub_4BDC`) — Sends one 16-bit word to the AD9833 type generator, high byte first, with FSYNC (P35) low; leaves the clock high. [high]
- **`0x00004BFC`** `select_vco_pins` (`sub_4BFC`) — Looks up the VCO, divider and P67 settings for the current band (in WFM for f + 10.245 MHz) and stores them in `FFE2AB..AD` for the pin writer. [high]
- **`0x00004C4C`** `synth_init` (`sub_4C4C`) — Releases the AD995x from reset (P66), loads its six registers from 0x6276, applies them, turns all VCO/divider pins off, sends the eight AD9833 start-up words from 0x6266, and marks both cached tuning words invalid so that the next tune rewrites them. [high]
- **`0x00004D80`** `synth_task` (`sub_4D80`) — Main-loop step. If initialisation was requested, drops the TX lines and runs `synth_init`. Then, if tuning data is pending and the synthesizer is up, applies the parameters and programs the first and third LO unless the parameter step defers the change. [high]
- **`0x00004DC4`** `lo1_program_entry` (`sub_4DC4`) — Takes a snapshot of frequency, mode, RIT enable (forced off while TX or flag bit 1 is set), RIT offset and RTTY shift index into `FFE28E..E29E`, then jumps to the first-LO calculation at 0x4E36. [high]
- **`0x00004E06`** `lo1_lo3_program` (`sub_4E06`) — Contains three parts. 0x4E06: snapshot for the third LO and jump to 0x526C. 0x4E36: first LO, computes FTW = round(LO1/N * 2^32 / 372.096 MHz) with N = 2, 4 or 8, picks the amplitude, writes only changed registers to the AD995x and only changed VCO/divider pins. 0x526C: third LO, computes round(LO3 * 2^28 / 10.336 MHz) around 419 kHz with CW pitch and RTTY terms, writes it to the idle AD9833 frequency register and toggles the select bit, or sets sleep in WFM. Returns without writing when nothing changed. [high]
- **`0x000054BE`** `apply_tuning_parameters` (`sub_54BE`) — Converts the received BCD parameters to binary working values with range checks (mode <= 10, tone indices < 3, pitch 300..900 else 600), updates the band index and the TX and mode state. Returns 1 to proceed with programming, or 0 after requesting that the TX lines be dropped first, when they are active but TX is no longer allowed. [high]
- **`0x00005B6C`** `tx_lines_update` (`sub_5B6C`) — Computes the wanted TX outputs: none, or P13 plus P15, P16 or P17 according to the band's TX class (HF/50, VHF, UHF), provided the synthesizer is initialised and TX is active; writes port 1 only on change. [high]
- **`0x00005BD6`** `tx_lines_init` (`sub_5BD6`) — Clears the TX-active flag and sets the TX output cache `FFE2B2` to FF, so that the first `tx_lines_update` really writes the pins low. [high]
- **`0x00005BE2`** `tx_gate_task` (`sub_5BE2`) — Main-loop step. Compares pin P12 with the TX-active flag; goes active only if P12 is high, the TX flag is set, a frequency was received and the mode is not WFM. If the tuner asked for it, drops TX and requests a retune. Finally updates the TX lines. [high]
- **`0x00005E8C`** `mark_frequency_received` (`sub_5E8C`) — Clears bit 4 of `FFE1D6`, which has blocked transmission since start-up; called when the first new frequency is applied. [high]
- **`0x00005FA8`** `spi_send_byte_rising` (`sub_5FA8`) — Shifts out R0L, MSB first, on P31 with clock P30 low-then-high per bit (receiver latches on the rising edge); used for the AD995x. Interrupts disabled during the byte. [high]
- **`0x00006020`** `spi_send_byte_falling` (`sub_6020`) — Same bus with opposite clock polarity: shifts out R0L, MSB first, setting data on P31 while P30 is high and latching on the falling edge (leaving P30 low); used for the AD9833 type chip. Interrupts disabled during the byte. [high]
