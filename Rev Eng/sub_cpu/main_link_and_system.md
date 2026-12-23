# System control and Main CPU link (Sub CPU)

The Sub CPU is a small I/O and synthesizer slave of the Main CPU. It sleeps in software standby until the Main CPU wakes it, then runs a single cooperative main loop (there is no RTOS). The Main CPU sends it one 21-byte-maximum command frame that carries the complete RF state: frequency, mode, CW pitch, RTTY tones, RIT, two analogue levels and a flag byte. The Sub CPU turns that into LO settings (see `synthesizer_and_tx_control.md`) and answers with version, configuration-diode and input-pin reports. It can also relay bytes from an external 9600 baud serial input to the Main CPU, but this Main CPU firmware never turns that on.

Despite expectations for a "Sub CPU", there is **no** keyer, no S/SWR/ALC metering and no A/D conversion in this firmware: both A/D units stay clock-gated.

## How it works

### Start-up

`0x6324` clears RAM, loads the **standby** port pattern (`0x4310`) and enters `0x4272`. That function loops on: enable IRQ1, `sleep` (software standby), and on wake-up receive one frame. Only the frame `FB 01 FE` ends the loop. The CPU then loads the run port pattern (`0x171E`), starts the 0.5 ms timer, scans the configuration diodes, sets the "TX blocked until a frequency arrives" flag, enables both D/A outputs, sets up the 9600 baud input (its receiver stays off), and enters the main loop:

| Order | Function | Work |
|---|---|---|
| 1 | `0x4AF0` | receive a frame if IRQ1 fired |
| 2 | `0x48C0` | act on the flag byte |
| 3 | `0x4D80` | synthesizer init / retune |
| 4 | `0x5BE2` | TX line gating |
| 5 | `0x4A4C` | sample port 6 inputs |
| 6 | `0x56B6` | D/A outputs and PB0 |
| 7 | `0x5738` | send version/status report |
| 8 | `0x5B48` | relay external serial bytes |

### Physical link

SCI3_2 in **clocked synchronous mode, 8 bits, LSB first, external clock** (SMR `0x80`, SCR3 CKE=`10`). The Main CPU supplies the clock in both directions.

| Pin | Direction | Function |
|---|---|---|
| P11 / IRQ1 | in | request from Main CPU, active low; low for the whole frame |
| PB5 | out | ready to receive, active low |
| P25 / SCK3_2 | in | serial clock |
| P26 / RXD_2 | in | data from Main CPU; while the Sub CPU wants to send, low = "Main CPU ready" |
| P27 / TXD_2 | out | data to Main CPU; as port pin, low = "Sub CPU wants to send" |

Main to Sub: Main pulls P11 low (IRQ1 sets a flag), Sub arms the DTC and pulls PB5 low, Main clocks the frame, Main releases P11, Sub releases PB5 and checks the frame.

Sub to Main: Sub requires P26 high (idle), pulls P27 low, waits for P26 low, then switches P27 to TXD and the DTC feeds the frame while the Main CPU clocks. If P11 falls during the wait the send is abandoned and retried later, so Main-to-Sub traffic has priority.

Both directions use the Data Transfer Controller: descriptor `0xFFEF68` (RX: fixed RDR to buffer, 21 bytes) and `0xFFEF74` (TX: buffer to TDR).

### Frames from the Main CPU

A frame is accepted when it has at least 3 bytes, starts with `FB` or `FC`, ends with `FE` and had no overrun. There is no checksum.

| Frame | Meaning |
|---|---|
| `FB 01 FE` | leave standby, start running |
| `FB 02 FE` | enter firmware-update mode (boot ROM `0x1674`; does not return) |
| `FC off d0 d1 ... FE` | write parameters, starting at parameter `off` (0..15) and continuing upwards |

Parameters (each byte written raises the pending bit in the last column, in `0xFFE1D7`):

| off | RAM | Content | Pending |
|---|---|---|---|
| 0 | `E142` | frequency, 100 MHz digit (low nibble) | 7 |
| 1..4 | `E143..E146` | frequency in Hz, packed BCD, most significant byte first (10 MHz/1 MHz ... 10 Hz/1 Hz) | 7 |
| 5 | `E147` | mode, BCD CI-V code, translated by table `0x6254` (below); invalid codes ignored | 7 |
| 6 | `E148` | high nibble: RTTY mark (0=1275, 1=1615, 2=2125 Hz); low nibble: RTTY shift (0=170, 1=200, 2=425 Hz) | 7 |
| 7..8 | `E149..E14A` | CW pitch, BCD, 300..900 Hz; out of range gives 600 | 7 |
| 9 | `E14B` | low nibble bit 0: apply frequency offset; high nibble non-zero: offset negative | 7 |
| 10..11 | `E14C..E14D` | offset 0..9999 Hz, BCD (RIT) | 7 |
| 12 | `E14E` | bit 0: output PB0 | 5 |
| 13 | `E14F` | D/A output DA0 (PB6) | 5 |
| 14 | `E150` | D/A output DA1 (PB7) | 5 |
| 15 | `E151` | flags, below | 2 |

The Main CPU sends values `FB..FF` as `FF` followed by the low nibble, so that framing bytes cannot appear in the data. The Sub CPU undoes this for parameters 13 and 14 only; the others never reach `FB`.

| Mode code (CI-V) | 00 | 01 | 02 | 03 | 04 | 05 | 06 | 07 | 08 | 17 |
|---|---|---|---|---|---|---|---|---|---|---|
| Mode | LSB | USB | AM | CW | RTTY | FM | WFM | CW-R | RTTY-R | DV |
| Internal | 0 | 1 | 6 | 2 | 4 | 7 | 9 | 3 | 5 | 8 |

Flag byte (parameter 15):

| Bit | Meaning |
|---|---|
| 0 | transmit: use TX carrier table and allow the TX lines |
| 1 | XFC held: the Main CPU receives on the transmit frequency; suppresses the RIT offset like TX does |
| 2 | external serial receiver on/off; the Main CPU of this firmware always sends 0 |
| 4 | one-shot: report input pins |
| 5 | one-shot: report versions and configuration diodes |
| 6 | one-shot: (re)initialise the synthesizer chips |

### Frames to the Main CPU

| Frame | Length | Content |
|---|---|---|
| `FC 00 c0 c1 c2 c3 "341E00" "100E00" 00x16 [p6] FE` | 35, or 36 with `p6`, plus 1 per escaped diode byte | full report. `c0..c3` = configuration diodes (values >= `FB` sent as `FF`, low nibble); then the digits of `V3.41-E00` and `1.00-E00`; then 16 zero bytes. `p6` is appended if an input report is due too |
| `FC 20 p6 FE` | 4 | input report: `p6` = port 6 pins P60..P65 in bits 0..5 |
| `FD b0 b1 ... FE` | up to 122 | external serial bytes, values >= `FB` sent as `FF`, low nibble |

The input report is also sent unprompted when P60 or P61 changes. A report that cannot be sent (link busy) stays pending.

### External serial input

SCI3_3 on P36 (RXD) / P37 (TXD) at **9600 baud 8N1**, receive only. The ISR fills a 60-byte ring at `0xFFE196`; the main loop drains it into `FD` frames. The Main CPU treats the data as replies of a serial antenna tuner (`../main_cpu/M10_transmit_control_and_tuner.md`). It never sets flag bit 2, because the function that would do so (Main CPU 0xFFF3DD02) has no caller. The receiver therefore stays off and no `FD` frame is ever sent.

### Configuration diode matrix

At start-up eight drive lines (P50..P55, P20, P23) are raised one at a time and four sense lines (PA4..PA7) are read after a short settle, each result needing 10 identical samples. The 32 bits are stored inverted (1 = line read low): `E2B4` = PA7, `E2B5` = PA6, `E2B6` = PA5, `E2B7` = PA4; bit n = drive line n. The drive lines are the VCO-select outputs, which is why this happens before the synthesizer is started.

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| `FFE102..` | report transmit buffer | `0x5738` |
| `FFE13E/13F/140` | last values written to PB0 / DA0 / DA1 | `0x56B6` |
| `FFE141` | flags in effect; bits 4, 5 = reports requested | `0x48C0`, `0x5738` |
| `FFE142..E151` | 16 received parameter bytes | `0x4648` |
| `FFE152`, `FFE153` | report sub-code; copy of the diode bytes | `0x5738` |
| `FFE173`, `FFE195` | previous (report-source) / current port 6 inputs | `0x4A4C` |
| `FFE196` (60 B), `E1D2`, `E1D3` | serial ring, write index, read index | `0x5A46`, `0x5A8E` |
| `FFE1D5` | IRQ1 request seen | `0x42B6` |
| `FFE1D7` | pending work: 7 tuning, 6 synth init, 5 D/A, 4 report, 3 serial relay, 2 flag byte | all |
| `FFE1D8` | "force first update" flags: 7 tuning, 6 D/A, 5 inputs, 4 flag byte | `0x4272` sets `F0` |
| `FFE1DA` | bit 7: external serial enabled | `0x5972` |
| `FFE1DB` (122 B), `FFE255` | `FD` frame buffer and its length | `0x5A8E` |
| `FFE258..E269` | time-base counters: 0.5, 1, 2, 4, 10, 100 ms; no reader exists | `0x437E` |
| `FFE26A` (21 B), `E284`, `E285` | receive buffer, length, link state (0 idle, 1 receiving, 2 sending, 3 overrun) | `0x455C` |
| `FFE2B8` | RAM copy of the band-edge table | `0x5C52` |
| `0x61BC` | baud table {SMR, BRR, bit-time delay} x 6: 300, 1200, 4800, 9600, 19200, 38400 | `0x4418` |
| `0x61D4` | {SMR pointer, BRR pointer} per SCI channel | `0x4418` |
| `0x62F8` | TX band edges in Hz: 1.6-25.999999, 28-29.999999, 50-54, 144-146, 430-440 MHz | `0x5C52` |

## Interfaces

- Main CPU: the link above. Main CPU also drives P12 (TX keying, see the synthesizer document).
- Boot ROM: `0x4B04` jumps into update mode; vectors arrive through the trampolines.
- Drives PB0 (USB Serial Set start mode), DA0 (TX level of the band) and DA1 (cooling fan); the meanings come from the Main CPU, see `../main_cpu/M09_speech_and_sub_cpu_link.md`.

## Open questions

- What P63..P65 sense. The Main CPU uses only P60 (plug in the speaker/phones jack), P61 (remote microphone on the main unit) and P62 (external tuner, low = connected).
- The band-edge table is copied to RAM, but its only reader (`0x5C9C`) is never called.

## Functions

- **`0x000041D6`** `vec_default` (`App_Vec_Default`) — Empty handler (a single `rts`) installed for all application vectors that are not used. [high]
- **`0x00004272`** `app_main` (`sub_4272`) — Standby loop and main loop. Sleeps in software standby with IRQ1 enabled until a frame `FB 01 FE` arrives, then initialises ports, timer, TX-line cache, diode scan, band-edge copy, D/A and serial input, sets all "force update" flags plus the "no frequency yet" TX block, and runs the eight-step main loop forever. The C listing shows the loop tail at 0x4B0A as part of this function. [high]
- **`0x000042B6`** `isr_irq1_main_request` (`App_Vec_023`) — IRQ1 handler: sets `FFE1D5` = 1 and clears the interrupt flag. The transfer itself is done by the main loop. [high]
- **`0x00004310`** `port_init_standby` (`sub_4310`) — Loads data and direction registers for the low-power state: most synthesizer pins become inputs, only P13/P15-P17 (low), P27, P66, PB4 and PB5 (high) and the P30-P35 group stay driven. [high]
- **`0x0000434E`** `timebase_init` (`sub_434E`) — Clears the tick dividers, un-gates Timer RC, selects clock/4, sets compare A to now + 2457 counts (0.5 ms at the inferred 19.6608 MHz), starts it and enables the compare interrupt. [high]
- **`0x0000437E`** `isr_timebase_tick` (`App_Vec_071`) — Timer RC compare A: advances GRA (`0xFFFF82`) by 2457, clears IMFA (`0xFFFF8D` bit 0), and increments cascaded counters for 0.5, 1 (8- and 16-bit), 2, 4, 10 (mod-5 divider off 2 ms) and 100 ms (8- and 16-bit; master divider wraps at 200 ticks). Nothing in the firmware reads the counters. [high]
- **`0x00004418`** `sci_set_baud` (`sub_4418`) — Arguments: R0L = SCI channel index, R0H = rate index, R1L = 1 to wait one bit time. Writes SMR and BRR of that channel from the table at 0x61BC through the register pointers at 0x61D4. [high]
- **`0x000044AE`** `link_init` (`sub_44AE`) — Clears the 28-byte receive state block, keeps P25 as serial clock with P26/P27 as port pins, un-gates SCI3_2 and sets clocked synchronous mode with external clock. [high]
- **`0x000044EE`** `dtc_enable_clock` (`sub_44EE`) — Clears the DTC module-stop bit (MSTCR1 bit 2) so that link transfers can run without CPU help. [high]
- **`0x000044F4`** `link_get_state` (`sub_44F4`) — Returns the link state byte `FFE285`: 0 idle, 1 receiving, 2 sending, 3 receive overrun. [high]
- **`0x000044FA`** `isr_link_rx` (`App_Vec_041_042`) — SCI3_2 receive-full/error handler: clears RDRF and the receive interrupt enable; if an overrun occurred clears it and sets link state 3, else state 0. Runs only when the DTC count expires or on error. [high]
- **`0x00004522`** `isr_link_tx_empty` (`App_Vec_043`) — SCI3_2 transmit-empty handler, reached after the DTC loaded the last byte: disables that interrupt and enables transmit-end instead. [high]
- **`0x0000453A`** `isr_link_tx_end` (`App_Vec_044`) — SCI3_2 transmit-end handler: disables the transmitter, drives P27 high again, returns it to port function and marks the link idle. [high]
- **`0x0000455C`** `link_receive_frame` (`sub_455C`) — Waits for an idle link (`FFE285 == 0`), arms DTC descriptor `FFEF68` for up to 21 bytes into `FFE26A`, routes P26 to RXD_2, enables SCI3_2 RIE/RE, drives PB5 low and waits until P11 returns high or overrun (`FFE285 == 3`). Releases PB5, disables RE, returns P26 to port mode, disarms the DTC, stores `21 - remaining` in `FFE284`, checks length >= 3, first byte `FB`/`FC`, last byte `FE` and no overrun, dispatches via `0x4982`, and resets `FFE285` to 0. Returns 1 = invalid, 2 = wake-up command, 3 = update command, 4 = parameters stored. [high]
- **`0x00004648`** `link_store_parameters` (`sub_4648`) — Parses an `FC` frame: byte 1 is the first parameter number (0..15), the rest are stored by a fall-through switch into `FFE142..E151`, each setting its pending bit in `FFE1D7`. Masks parameters 0, 7 and 12 to a nibble, maps the mode code through table 0x6254 and un-escapes `FF n` for the two D/A values. [high]
- **`0x000048C0`** `apply_flag_byte` (`sub_48C0`) — Runs when parameter 15 was received (`FFE1D7` bit 2). Bit 6 copies to `FFE141` bit 6 and schedules synthesizer init plus retune; a change of bit 0 or 1 (or the first pass, `FFE1D8` bit 4) schedules a retune; a change of bit 2 (or the first pass) updates `FFE141` bit 2 and switches the external serial receiver via `0x5972`; bits 5 and 4 queue a version or input report. One-shot bits (4..6 in `FFE151`) and `FFE1D8` bit 4 are cleared afterwards. [high]
- **`0x00004982`** `link_dispatch_frame` (`sub_4982`) — Looks at the first two bytes of a received frame: `FB 01` returns 2, `FB 02` returns 3, `FC` stores the parameters and returns 4, everything else returns 1. [high]
- **`0x000049B6`** `link_send_frame` (`sub_49B6`) — Starts a DTC transmission (descriptor `FFEF74`) of `len` (R1L) bytes from `buf` (ER0). Requires no pending IRQ1 request (`FFE1D5 == 0`) and P26 high; arms DTC, pulls P27 low, waits for P26 low (or `FFE1D5 != 0`), then sets link state 2, routes P27 to TXD_2 and enables SCI3_2 TIE/TE. Returns 1 if started, 0 if refused or interrupted by an incoming request (P27 released high, DTC disarmed). [high]
- **`0x00004A4C`** `poll_port6_inputs` (`sub_4A4C`) — Copies pins P60..P65 into `FFE195`; on the first pass or when P60 or P61 changed it queues an input report. Always saves the sample to `FFE173`. [high]
- **`0x00004AF0`** `poll_main_request` (`sub_4AF0`) — If IRQ1 has flagged a request, receives and stores the frame; when it was `FB 02 FE`, calls the boot ROM's update mode and never comes back. [high]
- **`0x00005692`** `dac_init` (`sub_5692`) — Un-gates the D/A converter, zeroes both channels and enables outputs DA0 (PB6) and DA1 (PB7). [high]
- **`0x000056B6`** `update_dac_outputs` (`sub_56B6`) — Runs when parameters 12..14 arrived (`FFE1D7` bit 5). Writes PB0 from parameter 12 bit 0, DADR0 from 13, and DADR1 from 14 — all three unconditionally on the first run (`FFE1D8` bit 6, cleared afterwards), and only changed values compared to `FFE13E..40` thereafter. [high]
- **`0x00005738`** `send_status_report` (`sub_5738`) — If a report is pending and the link idle, builds the `FC` frame: sub-code 00 with diode bytes, version digits picked from `SX3393 SUB V3.41-E00` and `1.00-E00` and 16 zero bytes, or sub-code 20 with the port 6 byte, then sends it. On failure the pending bit is set again; on success the request bits are cleared. [high]
- **`0x00005972`** `ext_serial_enable` (`sub_5972`) — Argument non-zero: empties the ring, marks the relay active, clears SCI3_3 errors and enables its receiver and interrupt. Zero: disables both and marks the relay inactive. [high]
- **`0x000059CC`** `ext_serial_init` (`sub_59CC`) — Clears the relay buffers, un-gates SCI3_3, unlocks the pin mux and assigns P36/P37 to RXD_3/TXD_3, and sets 9600 baud, 8 data bits, no parity. Reception stays off until the Main CPU asks for it. [high]
- **`0x00005A46`** `isr_ext_serial_rx` (`App_Vec_045_046`) — SCI3_3 receive/error handler: reads the byte, clears the status, and unless overrun or framing error was set stores it in the 60-byte ring at `FFE196` and flags relay work. No overflow check: old data is overwritten. [high]
- **`0x00005A8E`** `ext_serial_relay` (`sub_5A8E`) — Atomically (interrupts masked via CCR) clears `FFE1D7` bit 3 and snapshots ring write/read indices (`FFE1D2`/`FFE1D3`), then copies all bytes up to the snapshot into an `FD ... FE` frame at `FFE1DB` (length in `FFE255`), escaping values >= `FB` as `FF` plus low nibble. Sends via `0x49B6` when length >= 3; advances `FFE1D3` only if accepted, otherwise re-sets `FFE1D7` bit 3. [high]
- **`0x00005B48`** `ext_serial_poll` (`sub_5B48`) — Main-loop step: calls the relay when bytes are waiting, the relay is enabled and the link to the Main CPU is idle. [high]
- **`0x00005C52`** `band_edges_load` (`sub_5C52`) — Fills a 33-entry table at `FFE2B8` with FFFFFFFF, then copies the TX band-edge list from 0x62F8 up to its FFFFFFFF terminator. [high]
- **`0x00005C9C`** `band_edge_vhf_uhf` (`sub_5C9C`) — Returns one edge of the 144 MHz pair (R0L = 0) or the 430 MHz pair (R0L non-zero); R0H = 0 for the lower, 1 for the upper edge. Reads ROM entries 6..9 at 0x62F8. Never called. [high]
- **`0x00005CC0`** `scan_config_diodes` (`sub_5CC0`) — Drives the eight matrix lines one at a time, reads PA4..PA7 with a 10-sample debounce, collects four bytes, stores them inverted at `FFE2B4..B7` and restores the port levels. [high]
- **`0x00006324`** `app_reset` (`App_Vec_000_Reset`) — Application entry called by the boot ROM: routes P11 to IRQ1, sets all nine interrupt priority registers to `0xFF`, clears pending IRQs, initialises the link and DTC, zeroes the working RAM, loads the standby port state and calls `app_main`. [high]
