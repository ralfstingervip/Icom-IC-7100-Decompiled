# GMSK modem

This subsystem converts between D-STAR bits and the baseband signal exchanged with the radio over I2S0. It runs at 48 kHz with 10 samples per bit, which gives 4800 bit/s.

The modulator is a Gaussian pulse-shaping filter that outputs a frequency-modulation waveform. The demodulator works on the already FM-detected signal: it filters, finds sync words by template matching, tracks bit timing and centre level, and gives a hard bit plus a 4-bit soft value for each symbol.

Bit-error test generators and a capture/replay buffer for bench debugging live here as well.

## How it works

**Modulator.** Each bit becomes one impulse of ± the deviation value `0x92E4`, followed by nine zeros. The 32-tap Gaussian filter at `0xA408` shapes it. Any symbol other than 0 or 1 produces no impulse, which is how the framer's idle symbols ramp the signal down.

**Demodulator.** `gmsk_demodulate_sample` (`0x00015091`) processes one sample per call. The sample is inverted when `0x92F0` is 0 (the default), is filtered by the 43-tap low-pass at `0xA2D2`, and goes into a 190-sample ring. Two correlators sum absolute differences between the ring (one sample per bit, 19 bits) and templates for the header sync and data sync. A local minimum below the threshold (default 0x50) is a sync hit and also fixes the bit phase.

After sync, a phase counter modulo 10 picks the decision sample. Timing is nudged in steps of 2, 3 or 4 from the transition position. The centre level is tracked to remove a frequency offset, and decisions are shifted by a fixed ±1500 towards the direction of the slope from the previous bit.

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| `0x92E4`..`0x92F2` | Eight host-set parameters: deviation (0x6000), DC offset (0), baseband amplitude span `0x92E8` (11000), timing-error threshold `0x92EA` (10), two sync thresholds (0x50), RX polarity `0x92F0` (0 = inverted), TX polarity `0x92F2` (1) | defaults in `0x00014EE6`; command `12 30` |
| `0xA408` | 32-tap symmetric Gaussian TX pulse | dumped; used by `0x00014E87` |
| `0xA2D2` | 43-tap RX low-pass, about −3 dB at 2.4 kHz | response computed from table |
| `0xA4A6` | 19-symbol template: `1010` + `111011001010000` (header sync) | sign pattern checked |
| `0xA480` | 19-symbol template: last 19 bits of the 24-bit data sync | sign pattern checked |
| `0x8FCC` | Tracked centre level | `0x00015006` |
| `0x8FC8` | Bit phase, 0-9 | `0x00015091` |
| `0x8FDA` | Packed symbol result: hard bit, sync flags, soft value | `0x00014F21`, `0x00015A70` |
| `0x323A` | PN9 state, start value 0xFFFF | `.cinit`, `0x0001480D` |
| `0x2B638` / `0x2CE38` | 3 × 1024-word debug capture and its index | `0x000167A6` |

## Interfaces

- RX samples come from `0x00014B17`; each decided symbol goes to `0x00015A70`.
- TX bits come from `0x000157E1` through the pump `0x0001486F`; samples go to the I2S0 transmit ring.
- Host command `12 30` sets the parameters; `04 40` selects test patterns and the debug replay.

## Open questions

- Parameters `0x92E8` (11000) and `0x92EA` (10) are resolved from `0x00015091`: `0x92E8` is the expected peak-to-peak baseband amplitude span (`±span/2` sets the 0-15 soft-decision saturation limits with step `span/15`, and `span/2` gates the 6-sample transition-amplitude check); `0x92EA` is the signed timing-error accumulator (`0x8FD0`) threshold that triggers a ±1-sample clock-phase nudge (`0x8FCE` = 2 or 4, resetting `0x8FD0`). None remaining.

## Functions

- **`0x0001480D`** `pn9_next_bit` (`sub_1480D`) — Advances the PN9 generator x⁹+x⁵+1 held in `0x323A` and returns its output bit; used for the transmit bit-error test mode. [high]
- **`0x0001483C`** `alternating_test_bit` (`sub_1483C`) — Returns successive bits of a 0x5555 test word, giving a 0101 pattern for deviation checks. [high]
- **`0x00014E7A`** `gmsk_tx_clear_filter` (`sub_14E7A`) — Zeroes the delay line of the transmit pulse filter before a new transmission. [high]
- **`0x00014E87`** `gmsk_modulate_symbol` (`sub_14E87`) — Turns one symbol in T0 (0, 1, or anything else for no impulse) into 10 baseband samples: scales the impulse by deviation `0x92E4`, applies polarity `0x92F2` and runs the 32-tap Gaussian filter. [high]
- **`0x00014EE6`** `gmsk_load_defaults` (`sub_14EE6`) — Writes the eight power-on modem parameters `0x92E4`-`0x92F2`. [high]
- **`0x00014F1A`** `gmsk_get_dc_offset` (`sub_14F1A`) — Returns the modulation DC offset `0x92E6`, which the audio layer adds to the I2S modulation output. [high]
- **`0x00014F21`** `gmsk_get_symbol` (`sub_14F21`) — Returns the packed symbol word `0x8FDA` produced by the last demodulator decision. [high]
- **`0x00014F28`** `gmsk_demod_reset` (`sub_14F28`) — Clears the demodulator's filter, sample ring, timing and level-tracking state, and stores the caller's T0 in `0x92E2`. [high]
- **`0x00014F5A`** `gmsk_sync_correlate` (`sub_14F5A`) — Compares 19 ring samples taken one bit apart with the header-sync and data-sync templates and returns the two sums of absolute differences. Each comparison is made relative to the first symbol, so a constant frequency offset has no effect. The data-sync search is skipped if its threshold `0x92EE` is 9999 or more. [high]
- **`0x00015006`** `gmsk_track_center_level` (`sub_15006`) — Moves the centre-level estimate `0x8FCC` toward the measured midpoint: by ±3 during the fast period counted in `0x8FD2`, by ±1 afterwards, or in proportion to the error. [high]
- **`0x00015091`** `gmsk_demodulate_sample` (`sub_15091`) — Processes one 48 kHz sample: polarity, 43-tap filter, ring storage and sync correlation. A correlation minimum under the threshold sets flag 0x20 or 0x80; the data-sync search also needs `0x9454` to be set. It then runs timing recovery and, at the decision phase, makes a slope-corrected hard decision and a 0-15 soft value. Returns 1 when a new symbol is ready. [high]
- **`0x000156AE`** `gmsk_set_params` (`sub_156AE`) — Loads the eight 16-bit modem parameters from the host command buffer into `0x92E4`-`0x92F2`. [high]
- **`0x000167A6`** `debug_capture_store` (`sub_167A6`) — Stores three values for the current demodulator step in the three 1024-word debug arrays at `0x2B638` and advances index `0x2CE38`. [high]
- **`0x00016807`** `debug_capture_replay` (`sub_16807`) — When debug mode `0x945E` is on, waits until capture index `0x2CE38` exceeds 256 and then replays the third 1024-word capture array at `0x2C638` from the I2S receive interrupt: drives GP14 high when the captured bit phase `0x8FC8` (high byte) exceeds 5 (a 4800 Hz bit clock) and outputs the captured hard bit `0x8FDA` b0 on GP13. [high]
- **`0x0001689E`** `debug_capture_clear` (`sub_1689E`) — Resets the debug capture indexes when the application starts. [high]
