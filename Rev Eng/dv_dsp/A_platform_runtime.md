# Platform and runtime (boot, main loop, power, clocks, interrupts, library code)

This is the base layer of the DV DSP application: C start-up, the main loop, the TX/RX changeover machine, clock and pin set-up, sleep handling, the audio interrupts, and small compiler and DSPLIB support routines.

The program has no operating system. `main` (`0x0001638A`) loops for ever: change over TX and RX if asked, run the audio pumps, serve the host link, sleep if the main CPU asks, and update timers. All real-time work is buffered by two I2S0 interrupts and one SPI interrupt.

## How it works

**Start-up.** `_c_int00` (`0x00019A1C`) sets the stacks (0xC600 and 0xE000), runs the `.cinit` copy table and enters `main`. `main` checks whether the interrupt vector registers still hold their reset value 0xFF to tell a cold start from a warm restart. It reads four board-strap voltages with the SAR ADC, programs the PLL (all strap choices give 0x2300, 110.592 MHz from 12.288 MHz), sets the pins and loads defaults.

After a cold start the DSP waits in state 0 until the host sends its version request. After a warm restart it goes straight into DV mode with the link enabled.

**State words.** `0x9460` is the system state (0 cold, 1 running, 2 warm restart, 3 waking). `0x9462` is the changeover state (0 receive, 1 transmit, 2 waiting for TX to drain).

**Sleep.** GP16 high from the main CPU means "hold": the link stops sending, and once both SPI rings are empty the DSP stops its clocks, bypasses the PLL and idles with only INT0 enabled. INT0 wakes it. Clocks, pins, SPI and application are then initialised again.

**Interrupts.** Vector table at 0x100: INT0 wake, PROG0 = I2S0 transmit, PROG1 = I2S0 receive, vectors 9 and 11 = McSPI. All others go to an endless loop.

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| `0x9460` | System state | `0x0001618D`, `0x0001638A` |
| `0x9462` / `0x9464` | TX/RX changeover state / DV flag when TX began | `0x0001623F` |
| `0x9458` / `0x945A` | TX active / TX requested by the host | `0x0001623F`, `0x000133B3` |
| `0x9466` / `0x946E` | Four ADC readings / resulting strap flags (reading above 0x13A) | `0x00016A5A` |
| `0x947C` / `0x9478` | PLL multiplier word / clock frequency in Hz | `0x00016B6E` |
| `0xA64A` | Clock table indexed by strap; all entries 0x2300 | dumped |
| `0x9490` / `0x9492` | Sleep allowed / woken by INT0 | `0x0001695C`, `0x00016DCB` |
| `0x3238` / `0x3236` | Next modulation sample / next speaker sample | `0x00015D28` |
| `0x323C` / `0x323E` | 48 kHz tick counters | `0x00015FAD` |
| `0xA4CC` / `0xA5B2` | Bit-mask tables for packed arrays / 2-bit fields | dumped |

## Interfaces

- I2S0 at I/O 0x2800: TX left = modulation to the radio, TX right = speaker; RX left = detected signal, RX right = microphone.
- GP12, GP15, GP17 outputs and the GP16 input to the main CPU; GP13 and GP14 are debug outputs.
- `0x0001619A` starts the audio, DV controller and host link.
- The McSPI registers used by this firmware exist on the TMS320C5517. TI's data sheet SPRS727C lists them at the same addresses, and I/O 0x1C15 and 0x1C3D as McSPI interrupt flag and mask. The C5505 and C5515 have no McSPI, so IC5502 is probably a C5517-class part.

## Open questions

- The meaning of the four board straps is not visible here; they are only reported to the host.

## Functions

- **`0x0000A654`** `dsplib_fir2` (`sub_A654`) — Block FIR filter using the dual multiply unit to compute two outputs at once. Arguments: input, coefficients, output, circular delay buffer, sample count T0 and tap count T1; returns the overflow flag. Matches the TI DSPLIB `fir2` calling convention. [high]
- **`0x0000A6DF`** `dsplib_fir` (`sub_A6DF`) — Block FIR filter with one multiply per tap and the same arguments as `dsplib_fir2`; used where the tap count or single-sample use does not suit the dual version. [high]
- **`0x00015D28`** `isr_i2s0_tx` (`isr_PROG0_I2S0_TX`) — I2S0 transmit interrupt. It writes the modulation sample `0x3238` and speaker sample `0x3236` to the output registers and, on every second interrupt, fetches the next pair from the rings. While transmitting it detects drained or stopped data and returns the modulation output to the DC offset. If the speaker ring runs empty it stops playback and sets the underrun flag `0x3226`. [high]
- **`0x00015FAD`** `isr_i2s0_rx` (`isr_PROG1_I2S0_RX`) — I2S0 receive interrupt. It stores the left sample, with its low six bits cleared, in the receive ring when that path is on, and the right sample in the microphone ring. It also increments the 48 kHz tick counters and runs the debug replay when enabled. [high]
- **`0x00016171`** `irq_disable_and_clear` (`sub_16171`) — Clears all pending interrupt flags in IFR0/IFR1 and disables every source in IER0/IER1. [high]
- **`0x0001618D`** `set_system_state` (`sub_1618D`) — Stores T0 as the system state `0x9460` and returns the changeover machine to receive. [high]
- **`0x0001619A`** `application_start` (`sub_1619A`) — Starts or restarts the application: resets filters, rings, DV controller, debug buffer and host messages, configures I2S0, opens the receive path in DV or analog form and sets the state to running. [high]
- **`0x000161FC`** `check_cold_boot` (`sub_161FC`) — Masks and clears interrupts, then returns 1 if IVPD and IVPH both still read 0xFF (cold boot). It sets both to 1, which places the vector table at byte address 0x100. [high]
- **`0x0001623F`** `tx_rx_changeover` (`sub_1623F`) — Moves between receive and transmit according to host request `0x945A`. Going to TX it closes reception, sets up the rings and, in DV mode, starts the framer. Going back it requests a clean stop, waits for the queued signal to drain, then restores reception. A mode change during TX ends transmission at once. Each change is reported to the host. [high]
- **`0x00016355`** `audio_task` (`sub_16355`) — One pass of all stream processing: microphone, AMBE playback, then the analog or DV transmit pump or the receive pump, and finally the speaker pump. [high]
- **`0x0001638A`** `main` (`sub_1638A`) — Initialises straps, clock, pins, modem, framer, gains, filters, vocoder and host link, then runs the endless main loop. A warm restart selects DV mode and starts immediately. [high]
- **`0x0001655A`** `packed2_write` (`sub_1655A`) — Writes a 2-bit value at index T0 of a packed array, using the masks at `0xA5B2`; no caller. [high]
- **`0x00016594`** `packed2_read` (`sub_16594`) — Reads the 2-bit value at an index of a packed array, using the same mask table; no caller. [high]
- **`0x000165CE`** `bitarray8_write` (`sub_165CE`) — Sets or clears one bit in an array holding 8 bits per word, most significant bit first. [high]
- **`0x000165FE`** `bitarray16_write` (`sub_165FE`) — Sets or clears one bit in an array holding 16 bits per word, most significant bit first. [high]
- **`0x0001662E`** `bitarray8_test` (`sub_1662E`) — Returns one bit from an array packed 8 bits per word; not referenced in this build. [high]
- **`0x0001665C`** `bitarray16_test` (`sub_1665C`) — Returns one bit from an array packed 16 bits per word; used for AMBE frames and the 0101 test pattern. [high]
- **`0x000168AC`** `sleep_prepare` (`sub_168AC`) — Requests peripheral clock stop (`0x1C3A` = 0x50, `0x1C3B` = 9) and waits for the acknowledgements, bypasses the PLL, clears/masks all interrupts except INT0, enables interrupts, and if GP16 is still high gates all clocks (`PCGCR1` = 0xFFFF, `PCGCR2` = 0xFF) followed by a 7-cycle NOP delay before re-masking interrupts. [high]
- **`0x00016912`** `apply_clock_gating_idle` (`sub_16912`) — Writes the running clock-gate settings to PCGCR1/PCGCR2, releases the clock-stop requests, loads the idle control register with 0x0E and executes IDLE so that it takes effect. [high]
- **`0x00016932`** `wake_reinitialise` (`sub_16932`) — Restores clocks and PLL after sleep, clears interrupts, sets state 3, then sets up the pins, the SPI link and the application again. [high]
- **`0x0001695C`** `sleep_if_requested` (`sub_1695C`) — Enters sleep when GP16 is high, sleep is allowed and both SPI rings are empty; returns after the wake-up sequence is complete. [high]
- **`0x00016995`** `power_init` (`sub_16995`) — Applies the clock gating once at power-on and sets the sleep-allowed and awake flags. [high]
- **`0x000169AA`** `adc_read_channel` (`sub_169AA`) — Selects SAR ADC channel T0, starts a conversion, waits for busy to assert and clear, reads the 10-bit result (retrying if the channel readback differs), and parks channel select at 6. [high]
- **`0x00016A20`** `adc_init` (`sub_16A20`) — Configures the SAR ADC clock, reference and pin control registers at I/O 0x7012-0x701A. [high]
- **`0x00016A52`** `get_strap_flags` (`sub_16A52`) — Returns the address of the four board-strap flags at `0x946E`. [high]
- **`0x00016A5A`** `read_board_straps` (`sub_16A5A`) — Reads ADC channels 2 to 5, stores the raw values and sets each strap flag when its reading is above 0x13A. [high]
- **`0x00016B1D`** `i2s0_init` (`sub_16B1D`) — Configures I2S0 (control 0x60, sample rate 0x1C), enables its receive and transmit interrupts and turns the port on. [high]
- **`0x00016B47`** `empty_after_i2s0_init` (`nullsub_3`) — Two-byte function that only returns, located next to the I2S0 set-up; probably an unused hook. [high]
- **`0x00016B49`** `mcbsp_shutdown_unused` (`sub_16B49`) — Uncalled McBSP teardown placed next to `i2s0_init`: clears IER0 bit 7 (PROG1), clears bit 0 (`XRST`) of McBSP `SPCRU` (I/O `0x4009`) and bit 0 (`RRST`) of `SPCRL` (I/O `0x4008`), and writes `0x0405` to `PCRL` (I/O `0x4024`), matching the TMS320C5517 McBSP register map. [high]
- **`0x00016B6E`** `pll_program` (`sub_16B6E`) — Switches to the bypass clock, loads the PLL with multiplier word `0x947C`, waits for lock, selects the PLL and stores the resulting frequency, (high byte + 1)/4 × 12.288 MHz, in `0x9478`. [high]
- **`0x00016BD0`** `pll_set_multiplier` (`sub_16BD0`) — Stores a new PLL multiplier word from T0 and reprograms the PLL. [high]
- **`0x00016BDE`** `pll_get_multiplier` (`sub_16BDE`) — Returns the current PLL multiplier word `0x947C` for the reply to the host. [high]
- **`0x00016BE5`** `pll_bypass` (`sub_16BE5`) — Selects the bypass clock and powers the PLL down before sleep. [high]
- **`0x00016BF5`** `clock_init_from_strap` (`sub_16BF5`) — Clears the clock record and picks the PLL word from table `0xA64A` using the strap value, then programs it. [high]
- **`0x00016C16`** `get_cpu_clock_hz` (`sub_16C16`) — Returns the 32-bit CPU frequency stored at `0x9478`; unused. [high]
- **`0x00016C1E`** `board_init_clock` (`sub_16C1E`) — Initialises the ADC, reads the straps, combines strap flags 1 and 2 into a 2-bit index and sets the clock from it. [high]
- **`0x00016C3E`** `pin_init` (`sub_16C3E`) — Sets pin multiplexing (EBSR 0x153F), GPIO directions and low levels for GP12-GP15 and GP17, pull resistors and the RTC/LDO power controls. [high]
- **`0x00016DCB`** `isr_int0_wake` (`isr_INT0`) — INT0 handler that ends sleep: sets `0x9492` to 1 and restores the saved context. [high]
- **`0x00016E1C`** `isr_unhandled` (`isr_unhandled`) — Default handler for unused vectors; branches to itself, so an unexpected interrupt stops the DSP. [high]
- **`0x00019770`** `rts_udiv32` (`sub_19770`) — Compiler support routine for unsigned 32-bit division using EXP-normalised restoring shift-and-subtract; returns 0 when the dividend is zero or below the divisor, and `0xFFFFFFFF` on division by zero. [high]
- **`0x00019811`** `rts_umod32` (`sub_19811`) — Compiler support routine returning the remainder of an unsigned 32-bit division with the same EXP-normalised shift-and-subtract loop; returns the dividend unchanged when below the divisor and 0 on a zero dividend or divisor. [high]
- **`0x00019883`** `_auto_init` (`_auto_init`) — Walks the `.cinit` records and copies each initialiser block to RAM, then calls the constructor list, which is empty here. [high]
- **`0x000198D0`** `rts_args_main` (`sub_198D0`) — Prepares argc and argv (zero when no argument block is linked) and calls `main`. [high]
- **`0x0001991B`** `rts_sdiv32` (`sub_1991B`) — Signed 32-bit division built on the unsigned routine; dividing by zero returns the largest value with the sign of the dividend. [high]
- **`0x00019963`** `rts_memcpy` (`sub_19963`) — Copies T0 words, using 32-bit moves when both addresses are even and the block has at least 0x18 words. [high]
- **`0x000199A2`** `rts_exit` (`sub_199A2`) — Runs registered exit handlers between the lock and unlock hooks and then enters the exit loop; reached only if `main` returned. [high]
- **`0x000199E0`** `rts_sdiv16` (`sub_199E0`) — Signed 16-bit division of T0 by T1 using the conditional-subtract instruction. [high]
- **`0x000199FF`** `rts_smod16` (`sub_199FF`) — Signed 16-bit remainder of T0 by T1; part of the runtime library and not referenced. [high]
- **`0x00019A1C`** `_c_int00` (`_c_int00`) — Reset entry point: sets both stack pointers and the status-register modes for C code, runs the initialisation copy, then calls the main wrapper and exit. [high]
- **`0x00019A50`** `rts_mul32` (`sub_19A50`) — Multiplies two 32-bit values and returns the low 32 bits of the product. [high]
- **`0x00019A63`** `rts_register_unlock` (`sub_19A63`) — Stores the runtime library's unlock-function pointer in `0x9484`. [high]
- **`0x00019A6B`** `rts_register_lock` (`sub_19A6B`) — Stores the runtime library's lock-function pointer in `0x9480`. [high]
- **`0x00019A73`** `rts_default_lock_stub` (`__TI_stub_ret`) — Default lock and unlock hook set by `.cinit`; does nothing because there is no operating system. [high]
- **`0x00019A7A`** `rts_exit_loop` (`C$$EXIT_loop`) — Endless loop at the end of the runtime exit path; the standard halt point for a debugger. [high]
