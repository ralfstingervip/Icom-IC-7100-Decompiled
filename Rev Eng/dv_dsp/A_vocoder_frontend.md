# Vocoder front end (noise estimation, voice detection, tone detection)

These functions are the first part of the AMBE encoder library. They work on band energies and spectra calculated by the encoder: the noise analysis runs once per 10 ms half-frame, the comfort-noise and tone selection steps once per 20 ms frame. They decide whether the signal holds speech, track the noise floor in 16 frequency bands, and recognise dual-tone signals so that these are sent as tone frames instead of speech.

The tone codes 0x80-0x8F and 0x90-0x9F found here are the AMBE tone indexes for DTMF and Knox tones.

## How it works

**Noise and voice analysis.** `vad_noise_analysis` (`0x00020B31`) is called from the encoder front end `0x00023BA2`. It shifts the stored band history, calculates the frame level in a logarithmic scale (`0x00020000`), runs the 16-band loop `0x00020500`, updates the running speech level, and decides speech or noise with hysteresis based on recent decisions. The result shifts into a history word at state +0x22. The encoder (`0x000298B1`) uses that history to choose a normal, comfort-noise or silent frame.

**Band loop.** Band levels are log2 values of the energy of this and the previous call. While a band is less than a margin of 1 to 2 (3 to 6 dB) above its noise floor, the floor follows it (weights 0.9 old, 0.1 new). While it is louder, a second value tracks the minimum level, and after 300 calls (3 s) without a quiet one this minimum becomes the floor. The distance of each band from its floor is averaged with weights between 0 and 1 that grow with the band energy; this average is the signal-to-noise measure for the decision.

**Tone detection.** `0x0002181A` calls three detectors in turn. In this range, `tone_detect_dual` (`0x000210AF`) looks for one strong peak in a low group of spectral bins and one in a high group. It checks that each peak sits at the right frequency, that the two are balanced, and that together they hold most of the frame energy.

Numbers in this code are held as a 16-bit mantissa plus a 16-bit exponent. Helper functions outside this range add (`0x000241D2`), subtract (`0x00023F6F`), divide (`0x00024152`) and compare them, and take log2 (`0x000240D0`).

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| state +0x20 | Reference sum of the 16 noise-floor levels, 32-bit, reset to 0x7D000 | `0x00020D15`, `0x00020DE7` |
| state +0x22 | Speech-decision history, newest in bit 0 | `0x00020B31` |
| state +0x24 / +0x25 | Smoothed speech level / level of this frame (log scale) | `0x00020981` |
| state +0x28 | Smoothed noise level | `0x00020B31` |
| state +0x29 / +0x39 | Noise-floor mantissa / exponent for 16 bands | `0x00020D15` and encoder init |
| state +0x9C | Counter of 10 ms calls, stops at 8 | `0x00020B31` |
| encoder +0xA56 / +0xA5B | Forced tone / two slots of detected tones (0xFF = none) | `0x00020E07`, `0x000250C6` |

## Interfaces

- Called only from the encoder library: `0x00023BA2`, `0x000298B1` and `0x0002181A`.
- The remaining tone detectors, `0x000213DB` (single tone) and `0x00021602`, reuse `0x0002106A` and `0x0002134A`.

## Open questions

- The roles of the band-loop helpers are clear in outline, but the exact meaning of some smoothed quantities is inferred from the arithmetic.
- Tone groups are given as the first spectral bin of each window; their mapping to single DTMF or Knox digits follows the AMBE tone index and was not tested with audio.

## Functions

- **`0x00020000`** `frame_level_log` (`sub_20000`) — Sums 16 band energies (the first with half weight), divides by a scale factor and converts the result to a logarithmic level. Very small energies return a floor near 0xA600. [high]
- **`0x00020087`** `band_weight_compute` (`sub_20087`) — Works out a relative weight for each of 16 bands from the noise floors (log2, Q10): 10 + mean floor (at least −22.5) − band floor − 0.6 × band number. Weights are limited to 0x400..0x2800 (1 to 10) and then divided by their average, so that 0x400 is the mean. `0x0002036D` uses them to scale the constant added to the band energy; they are not gains applied to the signal. [high]
- **`0x00020144`** `noise_minimum_track` (`sub_20144`) — Runs while a band is louder than its noise floor plus the margin, and updates the tracked minimum (state +0x49/+0x59), not the floor itself. If the new log2 level is more than 2 units (6 dB) below the minimum it is taken over at once; below minimum plus margin it is blended 0.9/0.1; otherwise the minimum stays. Returns the band's hold counter minus one; when that has run out, the caller makes the minimum the new floor. [high]
- **`0x000201FE`** `noise_floor_update` (`sub_201FE`) — Updates the noise floor of one band whenever its level is below the floor plus the margin: normally 0.9 old plus 0.1 new, but an equal average if the level is below the floor and also below −28 (log2). Resets the minimum tracker to its maximum and returns 300, the new value of the hold counter (3 s of 10 ms calls). [high]
- **`0x000202B2`** `band_excess_accumulate` (`sub_202B2`) — Subtracts the noise floor from one band's log2 level and returns the signed difference. For bands 0 to 5 it also adds the absolute difference multiplied by the band energy to one running sum and the band energy to a second one; the caller stores their quotient at state +0x7A. [high]
- **`0x0002036D`** `band_snr_accumulate` (`sub_2036D`) — Adds one band to the weighted signal-to-noise average of the frame. The weight is P/(P + c), where P is the band energy and c a small constant from `0x00020087` that shrinks with the band number; it is limited to 0.5 in band 0 and 0.75 in band 1. The weight and the weight times the absolute distance between band level and noise floor go into two sums. A third sum of the same products over neighbouring bands is kept as well, and its maximum is stored. [high]
- **`0x00020500`** `band_noise_analysis` (`sub_20500`) — Calculates the band weights and then loops over the 16 bands. During the first eight calls the noise floor is a plain running average. After that, for each band it updates the noise floor or the tracked minimum, then the excess sums and the weighted signal-to-noise sums, with the helpers above. Returns the weighted average distance of the bands from their noise floors (log2, Q12) and writes 0.2 times the largest partial sum through a pointer. The "2.00-0000" string reference that IDA lists here is false: the operand is a stack slot. [high]
- **`0x00020981`** `speech_level_update` (`sub_20981`) — Smooths the running speech level with the frame level (dB, Q8). If the frame is louder: 0.9 old plus 0.1 new when the signal-to-noise measure T1 is above 4.0 (0x4000) and the frame is above −40 dB, else 0.99 old plus 0.01 new. If it is not louder: 0.99 old plus 0.01 new when T1 is above 2.0 (0x2000), else no change. [high]
- **`0x00020A10`** `vad_threshold_decision` (`sub_20A10`) — Decides speech or noise. A threshold is subtracted from the signal-to-noise measure (Q12) and a positive rest means speech. The threshold depends on how far the frame level is below the speech level, in five sections with limits at 20, 30, 40 and 50 dB: 1.0, rising to 1.5, to 1.75, and 1.75 beyond. Between 40 and 50 dB it rises further to 3.75 when the history word shows at least two speech decisions. It is only 0.6 when the frame is within about 20 dB of the speech level and either the last decision was speech or the speech level is less than 8 dB above the noise level. The first eight calls use 3.5, and frames louder than the limit at state +0x26 (−25 dB) use no threshold. Returns 1 for speech and writes the margin. [high]
- **`0x00020B31`** `vad_noise_analysis` (`sub_20B31`) — Runs the whole per-frame analysis: shifts the band history, measures the frame level, runs the band loop, updates the speech level, takes the decision, updates the noise level during noise frames and shifts the decision into the history word, which it returns. [high]
- **`0x00020D15`** `comfort_noise_update_check` (`sub_20D15`) — During noise, writes the 16 band noise floors as log2 levels (Q10, offset 30, lowered where they are small) to AR0 and compares their sum with the reference at state +0x20. Returns 2 and stores the sum as the new reference when it has fallen by more than 0xF00 (0x1E00 if the sum is 0x10000 or less), so that a new noise frame is sent; a rise alone returns 0. [high]
- **`0x00020DE7`** `vad_recent_speech` (`sub_20DE7`) — Tests history bits 2 and 3 at state +0x22. If either is set it resets the comfort-noise reference and returns 0x400 (voice active), otherwise 0. [high]
- **`0x00020E07`** `tone_select_detected` (`sub_20E07`) — Looks in two detection slots for a tone number other than 0xFF, writes the first one found with the average of its two amplitudes, and returns whether a tone was found. [high]
- **`0x00020E59`** `sum_energy_scaled` (`sub_20E59`) — Adds T0 consecutive 32-bit energies, scaling each to avoid overflow. [high]
- **`0x00020EA3`** `tone_pick_strongest` (`sub_20EA3`) — Sums the energy in a 7-bin window around each of four candidate tone bins and returns the index of the strongest candidate. [high]
- **`0x00020EEE`** `tone_pair_powers` (`sub_20EEE`) — Measures the power around the low-group and high-group bins and brings both to a common exponent so that they can be compared. [high]
- **`0x00020F5B`** `weighted_index_sum` (`sub_20F5B`) — Calculates the sum of k·x[k] over a short window, the numerator of a spectral centroid. [high]
- **`0x00020F74`** `tone_frequency_check` (`sub_20F74`) — Compares the spectral centroid around one tone peak with the expected position and rejects the peak if it is off frequency. [high]
- **`0x00020FDC`** `tone_pair_frequency_check` (`sub_20FDC`) — Normalises the bins around both peaks and applies the frequency check to the low and the high tone; both must pass. [high]
- **`0x0002106A`** `tone_amplitude_code` (`sub_2106A`) — Converts a tone power (mantissa and exponent) to a logarithmic amplitude code limited to 0..0x7800. [high]
- **`0x000210AF`** `tone_detect_dual` (`sub_210AF`) — Detects DTMF and Knox dual tones. DTMF uses 7-bin windows that start at low bins 19, 22, 24, 27 and high bins 36, 40, 44, 49 (the tone is 3 bins higher) and gives code 0x80 plus low index plus 4 × high index. Knox uses windows starting at 16, 18, 21, 23 and 31, 34, 38, 43 and gives 0x90 plus the same index. A pair is accepted only if level balance, share of total energy and frequency tests pass, but the frequency test is skipped when the same digit was found in the previous frame. Writes the code and both amplitudes. [high]
- **`0x0002134A`** `tone_spread_check` (`sub_2134A`) — Tests how narrow a spectral peak is: from a 5-bin window it calculates the variance of the energy around its own centroid and returns 1 when this is below 0.84 bin² (0x6B85), as for a single tone, else 0. It does not compare the peak with an expected bin. The single-tone detector `0x000213DB` needs the result 1; the call-progress detector `0x00021602` rejects closely spaced pairs when it is 1. [high]
