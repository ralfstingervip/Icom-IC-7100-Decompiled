# System tick, short time-outs, sub-audible tone decoder, transmit request

Four services that run close to the hardware. The **system tick** is a 0.5 ms timer interrupt that counts about 150 RAM timers; nearly all other code measures time by reading or clearing these counters. **TPU3** gives polled time-outs in the microsecond range for the serial links and the SEND lines.

The **tone decoder** detects CTCSS tones, DTCS codes and the 1050 Hz weather alert in software from samples of an A/D converter, independent of the IF DSP. Last, the **transmit request collector** gathers all reasons to transmit into one 16-bit word for the transmit sequencer in `M10_transmit_control_and_tuner.md`.

## How it works

### System tick (TPU1, vector 111)

TPU1 runs from PCLK/16 = 3.072 MHz with a period of 0x600 counts = 0.5 ms, priority 3. The interrupt divides its rate for slower groups. "Up" counters run freely and wrap at 256 (or 65536); the users set them to 0 and compare later. "Saturating" counters stop at their maximum. "Down" counters stop at 0.

| Group | Up | Saturating | Down |
|---|---|---|---|
| 0.5 ms | D9FC-DA00 | | |
| 1 ms | DA02-DA10; words 36EA, 36EC, 36EE, 36F4 | | DA12-DA15; words 36F0, 36F6 |
| 2 ms | DA16-DA22 | DA24-DA26 | DA28, DA2A |
| 4 ms | DA2B-DA40, 11A21, 11A22; words 36FE, 3700, 3702 | | DA41, DA42; words 36F8, 36FA, 36FC |
| 10 ms | DA43-DA5C, AFE; words 3704, 3706 | DA5D-DA5F | |
| 100 ms | DA61-DA6D; words 3708-3712 | DA6F-DA74 | DA75-DA77 |

Every second tick it also calls `audio_pace_poll` (0xFFF13E1D, recorder audio blocks) and once per ms the D-STAR timers 0xFFF52675. The decompiler shows two neighbouring byte counters as one 16-bit variable (`DAT_0000da43._0_1_` is the byte 0xDA43).

### Polled time-outs (TPU3)

TPU3 runs freely at 3.072 MHz (0.326 µs per count) without interrupts. A time-out is started by writing "now + n" to a compare register and clearing its interrupt request flag; the flag appears when the time is over. The longest time is 21 ms.

| Channel | Start | Flag | Used for |
|---|---|---|---|
| A | 0xFFF40486 | IR 122 (0x8707A) b0 | Sub CPU link |
| B | 0xFFF404AD | IR 123 (0x8707B) b0 | relay switching in the transmit sequencer |
| C | 0xFFF404D4 (code belongs to 0xFFF13837) | IR 124 (0x8707C) b0 | IF DSP link, 20 µs |
| D | 0xFFF4050A | IR 125 (0x8707D) b0 | three software timers, below |

The software timers 0-2 at 0x3714 have 6 bytes each: expired flag, start count, end count. Channel D is set 0x7FFF counts (10.7 ms) after the last start; when it fires all three are marked as expired, so a wrapped counter can never make an old timer look active again. Timer 0 blocks reading of the band SEND inputs after the radio released them, timer 1 does the same for the P37 line, and timer 2 limits a wait loop.

### Tone decoder

`tone_decoder_update` (0xFFF1876A) starts the decoder in FM receive, during a tone scan and in weather mode. TPU4 (12.288 MHz) sets the sampling rate; vector 127 reads 8 bits from A/D unit 2 (result register 0x88080).

| Mode 0xA89 | Detects | Sampling rate | Method |
|---|---|---|---|
| 0 | off | | |
| 1 | CTCSS | 1111.1 Hz | two narrow resonators, magnitude, peak against threshold |
| 2 | DTCS | 2150.4 Hz = 16 x 134.4 bit/s | bit slicer, bit clock, code comparison |
| 3 | 1050 Hz weather alert | 4200 Hz = 4 x 1050 Hz | correlation with sine and cosine |
| 4, 7, 8 | variants of 3, 1, 2 | | present in the tests, but no code selects them; 7 and 8 give the inverted result ("reverse" squelch) |

The result "open" is 0xAFC, read through `tone_open`. Scan code also asks `tone_decode_progress`, to know how long it must wait before a missing tone is certain.

**CTCSS.** Interrupt: DC block and a resonator tuned to the tone; result into a ring of 25 samples. Main loop: second, narrower resonator, scaled by a factor for tones below 100, 100-200 and above 200 Hz. A value above 0x24 (closed) or 0x1A (open) opens the squelch and holds it for 80 ms.

**DTCS.** The code number is expanded to the 23-bit Golay word and all 23 rotations of its low 12 bits are stored at 0xABE, because the transmission repeats without a start mark. The received signal is low-pass filtered, compared with a threshold that follows its mean amplitude, and sampled at 16 samples per bit; edges re-synchronise the clock to 24 samples after the edge. 12 matches one after another (0xAF3 = 11), each at the next rotation, open the squelch. It closes on the 134.4 Hz turn-off tone when no match came for 60 ms, or after 750 ms without a match.

**1050 Hz.** Only the signs of the samples are used. Four signs (one period) form an index into a small sine/cosine table with the values +2, 0 and −2; 10 periods make one window. The magnitude is the estimate 1.5 x max + 0.5 x min; the thresholds are 14 for both directions.

```mermaid
flowchart LR
 A["A/D 88080"] --> I["isr_vec_127"] --> D{"mode A89"}
 D -->|1| C["resonator 1, ring"] --> T["main loop: resonator 2, peak"] --> O["AFC open"]
 D -->|2| L["low-pass, slicer, bits"] --> G["main loop: 23 rotations"] --> O
 L --> X["134.4 Hz turn-off"] --> O
 D -->|3| W["correlator 1050 Hz"] --> O
```

### Transmit request

`tx_request_collect` runs once per main loop pass and writes 0xDA7A. The bit list is in `M10_transmit_control_and_tuner.md`; the conditions are:

| Bit | Reason | Condition |
|---|---|---|
| 8000 | CI-V `1C 00 01` | 0xD5A8 b5 |
| 4000 | VOX | SSB, AM (only below 74.8 MHz), FM, DV without data mode, microphone among the modulation sources, VOX switch 0xC0D0 b7 on, no voice recorder page, no priority watch on the watched channel; stays for the VOX delay (0.1 s steps + 20 ms) |
| 2000 | CW | break-in on (0xC0D5: 1 semi, 2 full) and key down (0xD5A8 b4, 0xD5A9 b5 or 0xD5AA b2); semi: stays for 0x2CCC ms after the last element |
| 1000 | DATA jack PTT | data mode in SSB, AM or FM and A/D input 0x88066 below 0x137 |
| 0800 | SEND input of the TX band | only if nothing else asks for transmission |
| 0400 | PTT line P37 | only if nothing else asks for transmission |
| 0200 | DTCS turn-off tail | FM with DTCS after the end, 180 ms |
| 0040 | DV end of transmission | the DV DSP is still transmitting (`dsp_tx_running`, 0xFFF505AE) |
| 0020 | DV automatic data | message, position, user data or auto reply waiting (`dv_auto_tx_pending`, 0xFFF4DD34) and no transmission by the operator |
| 0010 | microphone PTT | 0xB5B9 b1, unless blocked by the timer 0xDA15 |
| 0008 | DV transmitter not finished | 0xFFF4DD34 after another request ended |
| 0004 | voice memory TX | recorder transmits, SSB, AM, FM, DV |
| 0002 | DTMF memory | 0x8D98 b6, FM or DV |
| 0001 | RTTY memory | 0x8CE1 not 0 |

PTT Lock (0xC2C0) and weather mode block the operator inputs, but not CI-V and voice memory. While a tuner works, the collector does not touch the word, because the tuner code writes 0100 itself. When a request appears after receive state, the collector offers the tuner a "PTT start" (`0xFFF429AC`) first.

**Reading the SEND lines.** The same wire is input and output. If the radio itself pulls the line, the code releases it for a moment (P37 for up to 130 µs, the band SEND lines for up to 100 µs), reads the level and so finds out whether someone outside holds it too. This is only needed to detect the release during a transmission.

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| 0x3714 (3 x 6) | software timers | 0xFFF4050A |
| 0x3726, 0x3728 | sampling period in counts, last sample | 0xFFF4077E |
| 0x3751 (25), 0x374E-0x3750 | CTCSS sample ring and its indexes | 0xFFF40B62, 0xFFF40D67 |
| 0xA36 / 0xAF4 | tone in 0.1 Hz / DTCS code in use | 0xFFF408B3, 0xFFF4092C |
| 0xA82 | high byte: open threshold, low byte: close threshold | 0xFFF40E3B |
| 0xA8B (8), 0xA93, 0xA94 | DTCS bit ring, write and read index | 0xFFF40B48 |
| 0xABE (23 words) | rotations of the DTCS code | 0xFFF40970 |
| 0xAEC, 0xAFB | shift register, last matching rotation | 0xFFF40A98 |
| 0xAFC / 0xAFE | open / 10 ms counter since the last hit | 0xFFF40D67 |
| 0xFFF8CD24, 0xFFF875A0 | quarter wave table, resonator coefficients | 0xFFF410A8, 0xFFF41173 |
| 0xFFF8CD04, 0xFFF9CC20 | 8-phase table for 134.4 Hz, sine/cosine signs for 1050 Hz | dumped |
| 0xDA7A, 0xDA7C | request, request after the time-out filter | 0xFFF41339, 0xFFF416F9 |
| 0xDA90 | 0 = an input was not readable in this pass | 0xFFF411F8 |

## Interfaces

- Tone decoder results: squelch control 0xFFF18D60, priority watch 0xFFF3698E, scan 0xFFF3A24B, tone scan 0xFFF423C3, weather alert 0xFFF4394F.
- Transmit request: main loop `sub_FFF28C7C` calls 0xFFF41339 and 0xFFF416F9 before `tx_sequencer` (0xFFF4184B).
- Sub CPU link and SEND lines use TPU3.

## Open questions

- Modes 4, 7 and 8 of the decoder are never selected in this firmware. "Reverse squelch" is concluded from the inverted result.
- Resolved: `0xAA3A b4` is the **9600 bps DATA mode active** flag, set and cleared by `external_modulation_routing_update` (`0xFFF18649`, `M04_keyer_levels_and_audio_control.md`) and also read by `dsp_mode_code` (`0xFFF127C3`, selecting IF DSP mode `0x0D`) and `is_data_9600_overload` (`0xFFF41DD8`).

## Functions

### Timers

- **`0xFFF3FDAC`** `systick_init` (`sub_FFF3FDAC`) — Sets TPU1 to 3.072 MHz with a period of 0x600 counts (0.5 ms), enables vector 111 with priority 3 and starts it. [high]
- **`0xFFF3FE06`** `isr_vec_111` (`isr_vec_111`) — System tick, every 0.5 ms. Increments or decrements all timer variables of the table above, in groups of 0.5, 1, 2, 4, 10 and 100 ms. Also calls the audio pacing every ms, the D-STAR timers, and the 10 ms counter of the tone decoder. [high]
- **`0xFFF40421`** `tpu3_init` (`sub_FFF40421`) — Marks the software timers as expired and starts TPU3 as a free-running 3.072 MHz counter with four compare channels, interrupts disabled. [high]
- **`0xFFF40486`** `timeout_a_start` (`sub_FFF40486`) — Starts time-out A: `R1` counts of 0.326 µs. Used by all waits of the Sub CPU link (0x7800 = 10 ms). [high]
- **`0xFFF404AD`** `timeout_b_start` (`sub_FFF404AD`) — Starts time-out B; used by the transmit sequencer around the switching of the band relays. [high]
- **`0xFFF404FB`** `soft_timers_expire_all` (`sub_FFF404FB`) — Sets the expired flag of the three software timers. [high]
- **`0xFFF4050A`** `soft_timer_start` (`sub_FFF4050A`) — Starts software timer `R1` with `R2` counts (up to about 10 ms) and moves the common guard time on channel D. [high]
- **`0xFFF40572`** `soft_timer_expired` (`sub_FFF40572`) — Updates one software timer and returns its expired flag. [high]
- **`0xFFF40592`** `soft_timer_check` (`sub_FFF40592`) — Compares counter `R2` with start and end of timer `R1`, correct also when the 16-bit counter wraps; sets the flag when it is over. [high]
- **`0xFFF405E0`** `soft_timers_check_all` (`sub_FFF405E0`) — The same comparison against counter `R1` for all three timers, done before a new one is started. [high]

### Tone decoder: control

- **`0xFFF40639`** `tone_adc_init` (`sub_FFF40639`) — Decoder off; TPU4 at 12.288 MHz free-running, vector 127 with priority 3, interrupt still disabled. [high]
- **`0xFFF4068F`** `tone_sampling_start` (`sub_FFF4068F`) — Starts sampling. `R1` = rate in 0.1 Hz; the period is 122,880,000 / rate counts, rounded. Sets the first compare time, enables the interrupt and prepares the A/D converter. [high]
- **`0xFFF406EF`** `tone_sampling_stop` (`sub_FFF406EF`) — Disables the sampling interrupt and stops the A/D unit. [high]
- **`0xFFF4070B`** `tone_start_ctcss` (`sub_FFF4070B`) — Starts CTCSS detection for a tone in 0.1 Hz; if the same tone is already running nothing happens, unless `R2` forces a restart. [high]
- **`0xFFF4072C`** `tone_start_dtcs` (`sub_FFF4072C`) — Starts DTCS detection for a code number, polarity and force-restart flag (`R3`), with the same "already running" test (fixed 23-bit word length). [high]
- **`0xFFF4075B`** `tone_stop` (`sub_FFF4075B`) — Switches the decoder and the sampling off if a mode was active. [high]
- **`0xFFF40769`** `tone_start_1050` (`sub_FFF40769`) — Starts the detector for the 1050 Hz weather alert tone unless already running (or `R1` forces a restart). [high]
- **`0xFFF4077E`** `isr_vec_127` (`isr_vec_127`) — Sampling interrupt (TPU4 compare A): sets the next compare time, starts the conversion, processes the sample of the previous interrupt meanwhile, then waits for the converter and stores the new 8-bit value. [high]
- **`0xFFF407CA`** `tone_task` (`sub_FFF407CA`) — Main loop entry of the decoder; continues in 0xFFF40A98. [high]
- **`0xFFF407CE`** `tone_mode` (`sub_FFF407CE`) — Public read of the decoder mode 0xA89 (0 = no tone squelch in use). [high]
- **`0xFFF407D2`** `tone_open` (`sub_FFF407D2`) — Public read of "tone or code detected". [high]
- **`0xFFF407D6`** `tone_decode_progress` (`sub_FFF407D6`) — Public read of the decision counter: 9 for CTCSS when 200 ms of samples (223) have been processed, for the other modes the number of evaluated windows. Scan code waits with it. [med]
- **`0xFFF407DA`** `tone_progress_reset` (`sub_FFF407DA`) — Public reset of the decision counter, used when a scan moves to the next channel or tone. [high]
- **`0xFFF407DE`** `tone_tick_10ms` (`sub_FFF407DE`) — Called by the system tick: counts 0xAFE. [high]
- **`0xFFF407ED`** `tone_mode_clear` (`sub_FFF407ED`) — Sets mode 0 at initialisation. [high]
- **`0xFFF407F8`** `tone_filters_clear` (`sub_FFF407F8`) — Called before DTCS or 1050 Hz detection starts. Always clears the open flag 0xAFC, 0xA85, 0xA86 and the turn-off tone correlator. For DTCS it also clears all filter memories, the stored amplitudes, the shift register and the bit ring indexes, and sets 0xAF9 = 23, the number of bits to receive before the squelch can open; for 1050 Hz only the last sample of the difference filter (0x3736). [high]
- **`0xFFF40898`** `tone_correlator_clear` (`sub_FFF40898`) — Clears the turn-off tone correlator; done after every matching DTCS code, so that only a real turn-off tone can fill it. [high]
- **`0xFFF408B3`** `tone_ctcss_changed` (`sub_FFF408B3`) — 1 if CTCSS must be (re)started: forced, other mode, or other tone. [high]
- **`0xFFF408D6`** `tone_ctcss_setup` (`sub_FFF408D6`) — Prepares CTCSS for tone `R1` and mode `R2`: thresholds 0x24 and 0x1A, scaling range, cleared filters, resonator coefficients. Returns the sampling rate 11111 (1111.1 Hz). [high]
- **`0xFFF4092C`** `tone_dtcs_changed` (`sub_FFF4092C`) — Returns 1 if DTCS must be (re)started: forced (`R4`), other mode, code (`R1`), polarity (`R2`) or match count (`R3` − 12), else 0. [high]
- **`0xFFF40970`** `tone_dtcs_setup` (`sub_FFF40970`) — Prepares DTCS for `(code, polarity, word_len, mode)`: calculates the 23-bit code word (0xFFF13F05) and stores the 23 rotations; needed matches = word length − 12. Returns the rate 21504 (2150.4 Hz). [high]
- **`0xFFF409C6`** `tone_const_one` (`sub_FFF409C6`) — Returns 1; no reference found. [high]
- **`0xFFF409C9`** `tone_1050_changed` (`sub_FFF409C9`) — 1 if the 1050 Hz detector is not running yet or a restart is forced. [high]
- **`0xFFF409E2`** `tone_1050_setup` (`sub_FFF409E2`) — Prepares mode 3 with both thresholds at 14; returns the rate 42000 (4200 Hz). [high]
- **`0xFFF409FE`** `tone_mode_off` (`sub_FFF409FE`) — Sets mode 0 when the decoder is stopped. [high]
- **`0xFFF40A09`** `tone_mode_read` (`sub_FFF40A09`) — Returns 0xA89 (body of `tone_mode`). [high]
- **`0xFFF40A13`** `tone_open_read` (`sub_FFF40A13`) — Returns 0xAFC; the unused modes 7 and 8 return the inverted state once enough signal has been seen. [med]
- **`0xFFF40A40`** `tone_progress_read` (`sub_FFF40A40`) — Body of `tone_decode_progress`: 0 or 9 for CTCSS, 0xA84 for the others. [med]
- **`0xFFF40A5E`** `tone_progress_clear` (`sub_FFF40A5E`) — Sets 0xA84 = 0 (body of `tone_progress_reset`). [high]

### Tone decoder: signal processing

- **`0xFFF40A69`** `dtcs_match_rotation` (`sub_FFF40A69`) — Compares 12 received bits with the 23 rotations, beginning after the last match; 1 when found, and the position is kept. [high]
- **`0xFFF40A98`** `tone_evaluate` (`sub_FFF40A98`) — Main loop part. Evaluates finished correlator windows, and in DTCS mode shifts the new bits in and counts successive matches: opens after 12 matches; closes on turn-off tone or after 750 ms. [high]
- **`0xFFF40B48`** `dtcs_bit_put` (`sub_FFF40B48`) — Puts one sliced bit into the 8-entry ring 0xA8B. [high]
- **`0xFFF40B62`** `tone_sample` (`sub_FFF40B62`) — Called by the interrupt for each sample; sends it to the filter chain of the active mode. In DTCS mode every second sample also goes to the turn-off detector while the squelch is open. [high]
- **`0xFFF40C00`** `dtcs_slicer` (`sub_FFF40C00`) — Converts the filtered signal to bits: threshold from the sum of 16 stored amplitudes / 12, smoothed by 1/16 per step, hysteresis between plus and minus threshold, optional inversion, and a bit clock of 16 samples that is synchronised by edges. [high]
- **`0xFFF40D28`** `tone_1050_correlate` (`sub_FFF40D28`) — Feeds a sample to the correlator for 1050 Hz (code at 0xFFF40CBF), which collects the signs of 4 samples, adds the table values for this pattern and closes a window after 10 periods. [high]
- **`0xFFF40D3B`** `ctcss_threshold` (`sub_FFF40D3B`) — Keeps the peak value and restarts the 80 ms hold time when the level is above the open or the hold threshold. [high]
- **`0xFFF40D67`** `ctcss_evaluate` (`sub_FFF40D67`) — Takes all samples from the ring through the second resonator, then opens or closes the squelch by the 80 ms hold time. [high]
- **`0xFFF40DBD`** `dtcs_turnoff_correlate` (`sub_FFF40DBD`) — Correlates with a 134.4 Hz tone (8 phases, table 0xFFF8CD04) and stores the partial sums of 8 samples in a ring of 17 windows. [high]
- **`0xFFF40E3B`** `tone_hysteresis` (`sub_FFF40E3B`) — Sets the "present" flag above the high byte of 0xA82 and clears it below the low byte. [high]
- **`0xFFF40E55`** `tone_window_evaluate` (`sub_FFF40E55`) — When a window is complete: adds the partial sums, takes the magnitude of sine and cosine part, scales it and applies the hysteresis. In mode 3 the result is directly the open flag; in CTCSS mode it continues in 0xFFF40D67. [high]
- **`0xFFF40F3A`** `magnitude_estimate` (`sub_FFF40F3A`) — Returns an approximate vector length (low byte): 1.5 x larger + 0.5 x smaller component. [high]
- **`0xFFF40F54`** `filter_difference` (`sub_FFF40F54`) — Returns the first-order difference (previous sample minus the new one, halved), which removes DC before the 1050 Hz correlator. [high]
- **`0xFFF40F69`** `filter_difference_2` (`sub_FFF40F69`) — Turn-off tone path: returns the difference of two successive results after taking the difference to the sample two steps back. [high]
- **`0xFFF40F96`** `filter_dtcs_lowpass` (`sub_FFF40F96`) — Low-pass for the DTCS bit signal made of comb stages: subtracts the sample 12 steps back (removes DC), adds values 7, 4, 4 and 2 steps back, and returns the 16-bit result. [high]
- **`0xFFF41013`** `ctcss_resonator_1` (`sub_FFF41013`) — Interrupt part of the CTCSS filter: DC block and second-order resonator with the coefficients for the wanted tone, returning the output clamped to ±60. [high]
- **`0xFFF4106F`** `ctcss_resonator_2` (`sub_FFF4106F`) — Main loop part: narrower second-order resonator, divided by 6F, 5C or 4A (0xFFF9CC40) for the three tone ranges, returning the absolute value (low byte). [high]
- **`0xFFF410A8`** `sin_cos_table` (`sub_FFF410A8`) — Writes sine and cosine of angle `R3` to two `short *` output pointers (`R1`, `R2`) from the quarter wave table 0xFFF8CD24 with quadrant mirroring and linear interpolation; returns 1. [high]
- **`0xFFF41173`** `ctcss_coefficients` (`sub_FFF41173`) — Calculates the resonator coefficients for a tone: angle = tone / 1111.1 Hz, sine (input gain) and cosine (feedback) from the table times a pole radius constant. The first resonator uses the fixed constants 0xE4A0 and 0xCC2D, the second one the pair of the tone range (0x374C) from 0xFFF875A0. [high]

### Transmit request

- **`0xFFF411F8`** `send_lines_read` (`sub_FFF411F8`) — Reads the band SEND input (P35/P36) and the P37 line. If the radio drives a line itself, releases it for 100 or 130 µs and reads again. Returns b0 = band SEND, b1 = P37; a line released a short time ago is not read (software timers 0 and 1). `R1` = 1 skips the test of the band line during tails. [high]
- **`0xFFF41339`** `tx_request_collect` (`sub_FFF41339`) — Builds the request word 0xDA7A from all sources with the conditions of the table. Handles break-in and VOX hold times and the DTCS and DV tails. On a new request it gives the tuner the chance to start a tuning cycle. [high]
- **`0xFFF416F9`** `tx_request_filter` (`sub_FFF416F9`) — Passes the request through `tx_timeout_control` to 0xDA7C and adds the DTCS tail and the DV end bits also when the time-out timer, not the operator, ended the transmission. [high]
- **`0xFFF417CD`** `tx_request_init` (`sub_FFF417CD`) — Session start: clears all request words, sets the sequencer to state 0 (receive, output 0x40), and resets relay cache, time-out timer and SEND output state. [high]
