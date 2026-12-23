# Low-level bus and peripheral drivers

This is the lowest software layer between the RX610 and the chips around it. Almost every inter-chip link of the Main CPU, including those to three of the other processors, is bit-banged on GPIO by the routines here. The layer above builds messages; these functions only move bits.

The same block holds the busy-wait delays, the UART baud-rate setter, the A/D converter start/stop code and a small mode variable.

## How it works

### Bit-banged buses

| Bus | Pins (RX610 port) | Format | Peer |
|---|---|---|---|
| IF DSP host link | P80 clock, P81 data out, P82 data in, P83 write-frame pulse, P84 read-frame pulse | 32-bit words, MSB first | TMS320C6745 McASP1 |
| DV DSP SPI | P70 clock, P71 data in, P72 data out, P73 chip select | 8 bits, MSB first, full duplex, clock idles high | TMS320VC5505 |
| Sub CPU link | PH0 clock, PH1 data in, PH2 data out | 8 bits, LSB first | H8S/20102 clocked serial |
| EEPROM I²C | PG7 SDA, PG6 SCL | MSB first, device `0xA0`/`0xA2`, 16-bit address, 256-byte pages | 128 KB serial EEPROM |
| Clock I²C | P64 SDA, P63 SCL | I²C signalling, **LSB first** | Real-time clock |
| Latch bus | PG0 clock, PG1 data, strobes PG2 (8 bit), PG3 (24 bit), PG4 (16 bit), PG5 (12 bit DAC) | MSB first; DAC channel nibble LSB first | Shift registers and D/A converter |

PH7 is the reset output of the Sub CPU (210 ms pulse, see `M01_civ_port_and_update_service.md`).

The IF DSP word is framed by the caller `FFF13837`: wait for IR 124, 3 idle clocks, raise P83 for one clock, 32 data bits, 1 idle clock. Reading (`FFF13887`) does the same with P84. The word formats are described in `Rev Eng/if_dsp/host_command_link.md`.

The DV DSP byte routine is called only from the timer interrupt `FFF45673` (vector 161), so one byte is moved per timer tick. Frames are `[length][command][payload]` followed by `0xFF`; the transmit buffer is at RAM `0xDC2D` and the receive buffer at `0x3778`. See `Rev Eng/dv_dsp/A_host_link.md`.

I²C lines are driven through the data-direction registers. "Write byte" returns true when the slave did **not** acknowledge.

### Real-time clock commands
The clock's bytes are sent LSB first, so the constants in the callers read naturally once reversed. They match a Seiko S-35390A type clock (device code `0110`); the part identity is an inference from these codes.

| Byte in code | On the wire | Meaning |
|---|---|---|
| `0x86` | `0x61` | Read status register 1 |
| `0x46` | `0x62` | Write status register 2 |
| `0xF6` | `0x6F` | Read free register |
| `0xA6` | `0x65` | Read 7 bytes of date and time (year, month, day, weekday, hour, minute, second in BCD) |

### A/D converter
Four A/D units are set up by `adc_init`: units 0 and 1 in 4-channel scan, unit 2 in single mode and unit 3 with trigger. TPU5 (PCLK/64, compare `0x99`, about 200 µs) is the start trigger. The audio interrupts `FFF4077E` and `FFF39871` stop the scan, use unit 2 for their own sample and restart it; `adc_scan_pause` presets the timer to `0x98` so the next scan starts at once.

### UART baud table (`FFF8826A`, 4 bytes per entry: SMR, BRR, 16-bit delay count, ABCS = 1, PCLK 49.152 MHz)

| Index | SMR | BRR | Baud |
|---|---|---|---|
| 0 | 03 | 9F | 300 |
| 1 | 02 | 9F | 1200 |
| 2 | 01 | 9F | 4800 |
| 3 | 01 | 4F | 9600 |
| 4 | 00 | 9F | 19200 |
| 5 | 00 | 4F | 38400 |

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| `0x8C007`, `0x8C027`, `0x8C047` | Port 7 DDR, DR, PORT | DV DSP SPI |
| `0x8C008`, `0x8C028`, `0x8C048` | Port 8 DDR, DR, PORT | IF DSP link |
| `0x8C010`, `0x8C030`, `0x8C050` | Port G DDR, DR, PORT | EEPROM and latch bus |
| `0x8C011`, `0x8C031`, `0x8C051` | Port H DDR, DR, PORT | Sub CPU link and reset |
| `0x8C006`, `0x8C046` | Port 6 DDR, PORT | Clock bus |
| `0x88040`, `0x88060`, `0x88080`, `0x880A0` | A/D units 0-3 | `adc_init` |
| `0x88100`, `0x88160` | TPU start register, TPU5 | Scan trigger |
| `FFF7D308` | Per SCI channel: pointers to SMR and BRR | `sci_set_baud` |
| `FFF8826A` | Baud table above | `sci_set_baud` |
| `0x88F0` | Owner of A/D unit 2: 0 free, 1 tone detector (CTCSS/DTCS), 2 RTTY decoder | `FFF03186`..`FFF031A2` |

A/D results used elsewhere: `0x88040` supply voltage, `0x88042` drain current, `0x88046` forward power, `0x88060` reflected power, `0x88062` ALC, `0x880A0` WFM signal level. The purposes come from the factory adjustment items that read them.

## Interfaces
- IF DSP: `FFF13837` (write word), `FFF13887` (read word).
- DV DSP: `FFF45673`. Sub CPU: `FFF3DC89`, `FFF3DD13`, `FFF3E084` (write), `FFF3DCB1`, `FFF3E140` (read).
- EEPROM: `FFF1753A` (bus reset), `FFF1754D` (write), `FFF175AE` (read), `FFF1760E`.
- Clock: `FFF39314`, `FFF39438`, `FFF39460`, `FFF3947F`, `FFF3949C`, `FFF3953F`.
- Latches: `FFF3651D` (8 bit), `FFF3653D` (24 bit), `FFF36573` (16 bit), `FFF365A3` (D/A channel and value).

## Open questions
- The MSB-first routines on port H have no caller. They may be left over from a different Sub CPU configuration.

## Functions

- **`0xFFF017D1`** `if_dsp_shift_out32` (`sub_FFF017D1`) — Shifts a 32-bit word to the IF DSP, MSB first, fully unrolled: puts each bit on P81 and pulses clock P80. Framing pulse P83 is done by the caller FFF13837. [high]
- **`0xFFF01BDD`** `if_dsp_shift_in32` (`sub_FFF01BDD`) — Reads a 32-bit reply from the IF DSP, MSB first, sampling P82 once per P80 clock (unrolled), and returns it in R1. Used by FFF13887 after the P84 read-frame pulse. [high]
- **`0xFFF01F6E`** `if_dsp_idle_clocks` (`sub_FFF01F6E`) — Produces `n` clock pulses on P80 with no data, the lead-in and lead-out clocks the DSP's McASP needs around a word. [high]
- **`0xFFF01F95`** `dv_dsp_spi_xfer8` (`sub_FFF01F95`) — Full-duplex SPI byte exchange with the DV DSP: sends the argument MSB first on P72, samples P71 and returns the received byte; clock is P70, idle high. Called once per tick by the vector-161 timer interrupt. [high]
- **`0xFFF020A0`** `eeprom_i2c_start` (`sub_FFF020A0`) — Generates an I²C start condition on the EEPROM bus: releases SDA (PG7) and SCL (PG6), then pulls SDA low before SCL, with timing delays. [high]
- **`0xFFF0213E`** `eeprom_i2c_stop` (`sub_FFF0213E`) — Generates the stop condition on the PG7/PG6 bus: SDA goes high while SCL is high, ending an EEPROM transfer. [high]
- **`0xFFF021B9`** `eeprom_i2c_send_ack` (`sub_FFF021B9`) — Drives SDA low for one SCL pulse to acknowledge a received EEPROM byte, telling it to continue the sequential read. [high]
- **`0xFFF0224B`** `eeprom_i2c_send_nack` (`sub_FFF0224B`) — Leaves SDA high during the ninth clock after the last byte of an EEPROM read. [high]
- **`0xFFF022D5`** `eeprom_i2c_write_byte` (`sub_FFF022D5`) — Sends one byte MSB first on the EEPROM bus, then releases SDA and samples the ninth clock; returns true if the device did not acknowledge. [high]
- **`0xFFF02407`** `eeprom_i2c_read_byte` (`sub_FFF02407`) — Clocks eight bits in from SDA (PG7), MSB first, and returns the byte. The caller sends ACK or NACK. [high]
- **`0xFFF024A2`** `delay_50us` (`sub_FFF024A2`) — Busy-waits about 50 µs times the 8-bit argument (R1 is zero-extended from a byte; 0 acts as 256, so at most 12.8 ms), using a calibrated inner loop for the 98.3 MHz core clock. Used around DSP and Sub CPU resets. [high]
- **`0xFFF024BF`** `delay_loop` (`sub_FFF024BF`) — Two-instruction countdown loop, the shortest delay primitive; used for one-bit settling after a baud change and after an IF DSP word. [high]
- **`0xFFF024D5`** `latch_bus_shift8` (`sub_FFF024D5`) — Sends 8 bits MSB first on the PG1 data / PG0 clock bus that feeds the band, filter and control latches. The caller pulses the strobe of the chip addressed. [high]
- **`0xFFF025EC`** `latch_bus_shift8_atomic` (`sub_FFF025EC`) — Slower version of the 8-bit latch-bus shift (27 instead of 17 nops per clock); like FFF024D5 it keeps interrupts off for the whole byte. Used for the value byte of the D/A converter (FFF365A3). [high]
- **`0xFFF02753`** `dac_shift_channel4` (`sub_FFF02753`) — Shifts the 4-bit D/A converter channel number LSB first on PG1/PG0, before the value byte and the PG5 load strobe. [high]
- **`0xFFF02812`** `subcpu_shift_out_lsb` (`sub_FFF02812`) — Sends one byte to the Sub CPU, least significant bit first, on PH2 with clock PH0 (unrolled). The basis of all Sub CPU commands. [high]
- **`0xFFF02929`** `subcpu_shift_in_lsb` (`sub_FFF02929`) — Receives one byte from the Sub CPU on PH1, LSB first, generating eight PH0 clocks. [high]
- **`0xFFF02A3F`** `porth_shift_out_msb` (`sub_FFF02A3F`) — The same port H byte output as FFF02812 but most significant bit first. No caller exists in the firmware. [high]
- **`0xFFF02B56`** `porth_shift_in_msb` (`sub_FFF02B56`) — MSB-first counterpart of the port H byte input; also never called. [high]
- **`0xFFF02C47`** `rtc_i2c_start` (`sub_FFF02C47`) — Start condition on the clock-chip bus (SDA P64, SCL P63) by switching port 6 direction bits. [high]
- **`0xFFF02CF0`** `rtc_i2c_stop` (`sub_FFF02CF0`) — Stop condition on the clock-chip bus: lets P64 rise while P63 is high. [high]
- **`0xFFF02D76`** `rtc_i2c_send_ack` (`sub_FFF02D76`) — Acknowledges a byte read from the clock chip; used between the seven date and time bytes in FFF3953F. [high]
- **`0xFFF02E13`** `rtc_i2c_send_nack` (`sub_FFF02E13`) — Ends a clock-chip read by leaving P64 released for the ninth clock. [high]
- **`0xFFF02EA8`** `rtc_i2c_write_byte_lsb` (`sub_FFF02EA8`) — Writes a byte to the clock chip least significant bit first, then samples the acknowledge bit; true means not acknowledged. The reversed order is why commands appear as 0x86 or 0xA6 instead of 0x61 or 0x65. [high]
- **`0xFFF02FF7`** `rtc_i2c_read_byte_lsb` (`sub_FFF02FF7`) — Reads one byte LSB first from the clock chip on P64, eight P63 clocks. [high]
- **`0xFFF030DD`** `adc_init` (`sub_FFF030DD`) — With interrupts disabled, programs the four A/D units (ADCSR 83/83/80/80, ADCR 23/23/00/20, sample time 0x19) and TPU5 as 200 µs conversion trigger (TCR 0x2B, TGRA 0x99), then starts the timer. [high]
- **`0xFFF0314C`** `adc_scan_start` (`sub_FFF0314C`) — Sets bit 5 of the TPU start register 0x88100, which starts TPU5 and with it the periodic A/D scan. [high]
- **`0xFFF03154`** `adc_scan_pause` (`sub_FFF03154`) — Stops TPU5 and, if a scan is running, clears the start bit of units 0, 1 and 3 and presets TPU5 to 0x98, one count before compare, so the aborted scan is repeated immediately after restart. [high]
- **`0xFFF03186`** `adc2_owner_init` (`sub_FFF03186`) — Marks A/D unit 2 as free (0x88F0 = 0) during power-up initialisation (caller FFF1B9B1). [high]
- **`0xFFF03190`** `adc2_owner_get` (`sub_FFF03190`) — Returns the owner of A/D unit 2 (0x88F0): 0 free, 1 tone detector, 2 RTTY decoder. [high]
- **`0xFFF03199`** `adc2_owner_set` (`sub_FFF03199`) — Stores the owner of A/D unit 2 in 0x88F0. `tone_sampling_start` (FFF4068F) sets 1, the RTTY decoder start sets 2. [high]
- **`0xFFF031A2`** `adc2_owner_release` (`sub_FFF031A2`) — Marks A/D unit 2 as free again (0x88F0 = 0); called when the RTTY decoder (FFF39841) or the tone sampling (FFF406EF) stops. [high]
- **`0xFFF05B8D`** `sci_set_baud` (`sub_FFF05B8D`) — Sets SMR and BRR of SCI channel `ch` from the pointer table FFF7D308 and 4-byte rate table FFF8826A (index 0-5 = 300 to 38400 baud), then optionally waits via `delay_loop` for the 16-bit count stored in bytes 2-3 of the entry. [high]
