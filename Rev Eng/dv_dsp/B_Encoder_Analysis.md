# DV DSP vocoder: encoder speech analysis

This subsystem turns 8 kHz PCM into the model parameters of a multi-band-excitation (MBE) speech coder. For every 10 ms half-frame (nominally 80 samples) it computes a filterbank, a short-window FFT spectrum, onset ("pulse") position, noise level and optional tone detection. Every second half-frame it also computes the modulation spectra, the 255-point-window spectrum, the pitch track and the per-band voicing measures (values for the half-frame between are interpolated), and calls the parameter quantiser to emit one 20 ms frame.

The model is three-state per band: unvoiced, voiced, or pulsed. The pulsed state comes from the onset detector here. The per-band pitch, voicing and amplitude structure is the MBE model used by AMBE vocoders, which agrees with the 2400/3600 bit/s D-STAR frame described in `B_FEC.md`.

## How it works

```mermaid
flowchart TD
  PCM[PCM 76-84 samples] --> HP[3rd-order high-pass sub_2A36F]
  HP --> H[383-sample history]
  H --> FB[16-channel filterbank sub_27D85]
  FB --> ON[onset locator sub_223F0]
  FB --> MOD[modulation spectrum sub_24804]
  H --> F1[255-pt window, 256 FFT]
  H --> F2[145-pt window, 256 FFT]
  F1 --> P[pitch tracker sub_21FE4]
  MOD --> P
  P --> V[band voicing 8 bands]
  F1 --> V
  MOD --> V
  F2 --> T[tone detector]
  F2 --> A[amplitude estimate at quantiser]
  V --> Q[encode_frame_20ms sub_298B1]
  ON --> Q
  P --> Q
```

1. **Input filter**: a cascade with H(z) = (1−z⁻¹)³ / ((1−0.9427z⁻¹)(1−1.9394z⁻¹+0.9428z⁻²)). This is a third-order high-pass with a corner at roughly 75 Hz.
2. **Filterbank**: 32-sample windows every 4 samples, a 32-point real DFT giving 16 channels, then channel magnitudes. A 7-tap decimating FIR (`0x195D2`) reduces them to a 1 kHz envelope rate. Each channel keeps 49 history values.
3. **Modulation spectrum**: each channel envelope is windowed over 58 values and transformed with a 64-point FFT. A voiced channel shows a line at f0, so the pitch can be measured from the envelopes. 32 bins cover 500 Hz.
4. **Pitch**: `estimate_f0_from_peaks` fits f0 to the modulation-spectrum peaks by weighted least squares (Σw·h·pos / Σw·h²). `resolve_pitch_octave` then tests f0 against f0/2 using harmonic energy and past pitches. The search range is 50-484 Hz (0x0CCD..0x7C00, where Q15 1.0 = 500 Hz).
5. **Voicing**: for 8 bands the energy near the harmonics is compared with the total band energy, both in the modulation spectra and, when f0 > 125 Hz (0x2000), in the 256-point spectrum. The error is 1 − harmonic/total, so 0 means fully voiced.
6. **Onset**: a peak follower with decay 0.885 per slot produces a half-wave-rectified rise signal per channel. The strongest short window of rises across channels gives the onset centroid, stored relative to the half-frame centre in Q10 slots of 0.5 ms.
7. **Noise suppression** (`noise_suppress_amplitudes`, encoder flag bit 6): this routine has no static caller. `encode_frame_20ms` loads its address as the constant 0x00027573 into the encoder context, and `estimate_amplitudes` calls it through that pointer.

Encoder flag word bits seen here:

| Bit | Effect |
|---|---|
| 6 | Enable the noise-suppression callback |
| 11 | Allow silence frames (type 2) when only noise is present |
| 12 | Enable tone detection |
| 14 | Send the forced tone from the API |

## Key data

Encoder state, word offsets (0xBE2 words in all, initialised by `encoder_init`):

| Offset | Meaning | Evidence |
|---|---|---|
| +0x00C | Three 129-bin 32-bit power spectra, newest first; exponents at +0x312 | `short_window_spectrum` |
| +0x316 | Pitch tracker state, 7 words (thresholds 0x555E, 0x28F6) | `update_pitch_tracker` |
| +0x31D, +0x322 | Five-entry f0 history and five pitch errors, two half-frames apart | `track_pitch` |
| +0x327, +0x34F | Voicing errors 5×8 and band energies 5×8 | `encode_frame_20ms`, `pitch_and_voicing` |
| +0x37C | Onset state: position, contrast, and per-band rise (5 half-frames) | `locate_onset` |
| +0x3BC | Noise/level estimator; +0x24 speech level, +0x28 noise level, +0x29.. 16 channel noise levels | `noise_gate_decision`, lower range |
| +0x45A | Quantiser predictor state | `predictor_init` |
| +0x4A2 | Filterbank history, 16×49, plus input tail | `filterbank_analyse` |
| +0x991 | 32-band smoothed noise spectra for the suppressor | `noise_suppress_amplitudes` |
| +0xA56 | Tone state | `B_Tone_Frames.md` |
| +0xA63 | 383-sample filtered PCM history | `analyse_half_frame` |

ROM tables: `0x190B4` 255-point window, `0x191B4` 145-point window, `0x195E0` 58-point window, `0x195B2` 32-point filterbank window (half stored), `0x196FE` 32-entry cosine (max error 1.2 LSB against cos(2πk/32)), `0x1961A` 32 suppression gains, `0x1965A` 3×3 smoothing weights.

## Interfaces

- API thunks: `0x16D03` → `encoder_init`, `0x16CBF` → `encode_half_frame`. The caller passes the bit buffer, PCM pointer, sample count, half index (0/1), flags and state pointer.
- The sample count may be 76 to 84, which lets the caller absorb clock drift between the audio codec and the 20 ms D-STAR frame.
- The noise/level estimator (`0x20B31`, `0x20D15`, `0x20DE7`) and the DTMF search lie in the lower half of the range.

## Open questions

- The exact roles of the individual pitch-tracker words (+0x316..+0x31C) are not fully resolved.
- The bias rules in `sub_24A3C`/`sub_24AA4` depend on channel-level thresholds. The arithmetic is clear and always makes the band less voiced, but the acoustic reason for the constants is not.

## Functions

- **`0x000218BF`** `parabolic_peak_interp` (`sub_218BF`) — Fits a parabola through a spectrum bin and its two neighbours and returns the refined peak position in Q16. The index is first clamped away from the array ends. [high]
- **`0x00021918`** `harmonic_search_window` (`sub_21918`) — For harmonic h of an estimated spacing, computes two windows and stores their first and last bins: (h−½..h+½)·spacing at AR0[0..1] and the central half (h−¼..h+¼)·spacing at AR0[2..3]. It returns 1 when the wide window runs past the end of the spectrum or the central one is empty, else 0. [high]
- **`0x00021995`** `peak_weight` (`sub_21995`) — Weight of a harmonic for the pitch fit: centre/(total − centre) by `fdiv`, where AC0 is the energy in the central half of the harmonic interval and AC1 that of the whole interval. The result is limited to 100 (0x6400·2⁷), which is also used when no energy lies outside the centre, and is zero if the centre energy is negative. [high]
- **`0x000219F2`** `lsq_f0_accumulate` (`sub_219F2`) — Adds one harmonic to the running least-squares pitch fit, numerator += w·h·position and denominator += w·h², and returns the updated estimate numerator/denominator. [high]
- **`0x00021A7C`** `estimate_f0_from_peaks` (`sub_21A7C`) — Estimates f0 from the 32-bin modulation spectrum. From a starting peak it walks up to 15 harmonics; for each one it finds the peak in the window, interpolates it, weights it and refines the fit. The result is Q15 with 1.0 = 500 Hz. [high]
- **`0x00021B63`** `harmonic_error` (`sub_21B63`) — Pitch error for a candidate f0: 1 − (energy at harmonics / total energy above about f0/2) in the modulation spectrum; 0x7FFF if that total is zero. [high]
- **`0x00021BC1`** `check_f0_in_spectrum` (`sub_21BC1`) — Verifies a high-pitch candidate directly in the 256-point power spectrum. From about 2 kHz upwards the harmonic comb of f0 must hold more than 0.91 of all energy, and this upper part must hold more than 0.1 of the energy above f0/2; otherwise it returns −1 (inconclusive). If both hold it returns the error 1 − (comb energy from the first harmonic / energy above f0/2). [high]
- **`0x00021CA8`** `resolve_pitch_octave` (`sub_21CA8`) — Chooses between a candidate f0 and half of it. Candidates of 200 Hz or more (0x3333) first go through `check_f0_in_spectrum` and are kept if it gives an error value. Candidates up to 100 Hz (0x199A) are never halved. Otherwise the harmonic energies of both options are compared, with bias towards continuity with the previous pitches when their errors were small. It stores the winning error and returns the winning f0. [high]
- **`0x00021EC4`** `update_pitch_tracker` (`sub_21EC4`) — Maintains the 7-word pitch-continuity state from the new f0 and its error. When the error is below 0.1 it smooths f0 (0.7 old + 0.3 new, word 2). It counts consecutive calls in which f0 stays within 15% of the previous f0 (word 6, else reset to 0). If that holds and the new and previous errors are both below 0.2, it stores the f0 step as a trend (words 0/1, mantissa/exponent), updates a slow f0 average (0.98/0.02, word 3) and sets word 5 to 0x7FFF; otherwise the trend decays by 0.8 and word 5 by 0.9. The predicted f0 (word 4) is 0.9·(f0 + trend) + 0.1·average, with the old prediction in place of f0 in the decay case, clamped to 50-484 Hz. [high]
- **`0x00021FE4`** `track_pitch` (`sub_21FE4`) — Pitch analysis of one half-frame. It shifts the five-entry f0/error histories by two, picks the initial search start (bin 4, 5 or 6) from the tracked pitch, runs `estimate_f0_from_peaks` and `resolve_pitch_octave`, clamps to 50-484 Hz and fills the intermediate history entry. [high]
- **`0x0002211F`** `merge_onset_blocks` (`sub_2211F`) — For 15 channels (rows 1-15), copies the last 4 of the 24 old columns in front of the AR2 new columns that already stand from column 4 on in the 26-column array, and brings both parts to a common exponent (returned), shifting whichever part has the smaller one. [high]
- **`0x000222F2`** `onset_rise_detect` (`sub_222F2`) — Per channel, runs a peak follower that jumps to a larger input and otherwise decays by 0.885 per slot. It then outputs max(0, follower − follower value 4 slots earlier) for each slot. The result is a half-wave-rectified attack signal. [high]
- **`0x0002236C`** `onset_centroid` (`sub_2236C`) — Centroid Σk·x/Σx over an 8-slot window of the attack signal, giving a sub-slot onset position; returns 0x400 (window centre) if the window is empty. [high]
- **`0x000223F0`** `locate_onset` (`sub_223F0`) — Finds the strongest attack in 35 time slots over 15 channels (rows 1-15). It sums the rise signals, slides an 8-slot window, adds the centroid and stores the position relative to slot 17 in Q10 (0x400 = one slot, 0x5000 = the 20 slots of a half-frame). It also stores a contrast measure for each of 8 bands. The histories of five half-frames are shifted, and an event lying across the border is reassigned to the neighbour by ±0x5000. The version-string xref in this function is a lifter artefact. [high]
- **`0x000238E0`** `combine_voicing_measures` (`sub_238E0`) — Combines two sets of band voicing errors. Bands 0-2 take the smaller of the two errors. Bands 3-7 take the energy-weighted average, dividing Σ(error × energy) by Σ energy with exponents aligned; a band without energy gets the maximum error. It also writes scaled band energies, forced to 1 if all of them are zero, as weights for the voicing quantiser. [high]
- **`0x00023A2B`** `short_window_spectrum` (`sub_23A2B`) — Computes the 129-bin power spectrum for the half-frame with the 145-point window and a 256-point FFT, pushes it into the three-deep history and derives 32 band magnitudes. On the second half-frame it also interpolates the middle pitch, checks spectral stationarity with `spectrum_energy_ratio` and combines the voicing measures. [high]
- **`0x00023BA2`** `filterbank_and_onset` (`sub_23BA2`) — Runs the 16-channel filterbank, the onset locator, the noise estimator (`0x20B31`) and, only when its T0 argument (half index) is above 0, the modulation spectrum, then shifts the 49-value history of each channel by the number of new values. [high]
- **`0x00023CEF`** `pitch_and_voicing` (`sub_23CEF`) — Computes the 255-point-window spectrum, tracks pitch, and produces the 8-band voicing errors and a voicing mask. The error comes from the modulation spectra; when f0 exceeds 125 Hz, `spectral_voicing` replaces it in every band where its own error is smaller. The masks of the last three calls (20 ms apart) are kept, and the population counts of the newest and the oldest steer a final correction of the low bands. [high]
- **`0x00023EEB`** `analyse_filterbank_pitch` (`sub_23EEB`) — Sequences the two previous analysis steps: filterbank and onset first, then pitch and voicing with the resulting modulation spectra. The second step runs only when the half index in T0 is above 0, i.e. once per 20 ms; otherwise it returns 0. [high]
- **`0x000245B8`** `band32_magnitudes` (`sub_245B8`) — Reduces a 256-value FFT output to 32 band magnitudes by summing |x| over groups of 8, with a common normalised exponent. The noise suppressor uses these. [high]
- **`0x00024674`** `channel_modulation_fft` (`sub_24674`) — Assembles 58 envelope values of one channel from history and new data on a common exponent, applies the 58-point window at `0x195E0` and runs the 64-point real FFT. [high]
- **`0x00024734`** `noise_gate_decision` (`sub_24734`) — Returns 0 only when the background is quiet (level word +0x28 at or below −0x1E00), the channel-0 level test passes and the speech level (+0x24) is at least 0xF00 above the noise level. Every other combination returns 1. The modulation-spectrum code uses the answer as a "noisy conditions" switch. [high]
- **`0x00024778`** `low_band_gain` (`sub_24778`) — Computes a gain from a smoothed signal-to-noise value. For T0 = 0 (channel 0) this is the mean of the estimator words +0x9A/+0x9B. For T0 above 0 (channel 1) it is 2·(w[0x89] + w[0x91]) minus that mean, i.e. channel 1 recovered from the band-0 values. At or above 0x1200 the gain is 1. Below that it falls exponentially through `pow2_l` and is floored at 0x51EB·2⁻⁶ (about 0.01). It returns mantissa and exponent. [high]
- **`0x00024804`** `modulation_spectrum` (`sub_24804`) — Converts the 16 channel envelopes to power spectra with `channel_modulation_fft`, adds them in pairs to give 8 bands × 32 bins, and forms the all-band total used for pitch. When `noise_gate_decision` returns 1, channels 0 and 1 are first attenuated by `low_band_gain`. Block exponents are aligned on every addition. [high]
- **`0x000249EC`** `spectrum_energy_ratio` (`sub_249EC`) — Ratio of the 128-bin energies of two power spectra summed in the 40-bit accumulator and divided with `fdiv`. If the reference spectrum is empty, a fixed small value (0x68DB·2⁻¹³, about 10⁻⁴) replaces the denominator. [high]
- **`0x00024A3C`** `bias_low_band_voicing` (`sub_24A3C`) — Raises one low-band voicing error, making the band less likely to be called voiced, when the channel noise floor (T1·2^AR1) is above the limit in AR3 and the smoothed signal-to-noise value of the band (T0) is too low. The shortfall is d = AR2 − T0 − stack argument and must be positive. The factor is 2^(slope·min(d, 0x200)/128) with the slope AR4 in Q15, and the result saturates. [high]
- **`0x00024AA4`** `bias_voicing_for_noise` (`sub_24AA4`) — Applies `bias_low_band_voicing` to bands 0, 1 and 2 with descending slopes 0x42B8, 0x32B8, 0x22B8, signal-to-noise thresholds 0x480, 0x400, 0x380 (each lowered by 0x100 per voiced band counted in T0), and noise-floor limits −0x4800, −0x5000 and −0x5400 tested on channels 0, 2 and 4. [high]
- **`0x00024B1C`** `interpolate_mid_pitch` (`sub_24B1C`) — Fills the middle entry of the pitch history from its two neighbours. If one neighbour is much less reliable (error at least 0.4 against below 0.4, or at least 0.2 and more than twice the other), the f0 and error of the other one are copied. Otherwise both are averaged; if the newest error is below 0.1 and the two f0 differ by about an octave, the older f0 is first halved or doubled to match the newest. [high]
- **`0x00024BF4`** `analyse_half_frame` (`sub_24BF4`) — Processes one block of new samples: shifts the 383-sample history, appends the high-pass-filtered input, then runs the filterbank/pitch analysis, the short-window spectrum and the tone detector. On half index 1 the 255-point spectrum from the pitch analysis finally replaces the newest stored spectrum. [high]
- **`0x00024CE8`** `encode_half_frame` (`sub_24CE8`) — Encoder API entry. It limits the sample count to 76..84, runs `analyse_half_frame` and, when the half index is odd, calls `encode_frame_20ms` to write the 48 information bits. The flags returned by the frame encoder are passed back to the caller. [high]
- **`0x00024D78`** `encoder_init` (`sub_24D78`) — Clears the 0xBE2-word encoder state and loads the non-zero defaults: pitch history 0x2000 with maximum error, voicing errors 0x7FFF, exponents −15, −30 and, for the band energies (which are 0 then), +30, the noise-level staircase from −0x5BFF, no detected tone. It ends with a forced-tone reset to index 0x20 at −10 dB, the quantiser predictor defaults and word +0x3E2 = −25. [high]
- **`0x000255A7`** `align_block_exponents` (`sub_255A7`) — Brings a 16-bit vector whose elements have individual exponents to the largest of them, returning the common exponent. [high]
- **`0x000255EB`** `align_block_exponents_l` (`sub_255EB`) — 32-bit version of the preceding alignment, used on per-harmonic energies before they are accumulated. [high]
- **`0x00025662`** `band_noise_ratios` (`sub_25662`) — Computes 1 − harmonic/total for 8 bands. The upper band edges are multiples of 500 Hz converted to harmonic numbers by dividing by f0. Each band after the first starts 250 Hz below the previous upper edge, so neighbouring bands overlap. The per-harmonic energies inside each band are summed on a common exponent. Each result replaces the stored error only when it is smaller, so this measure can only make a band more voiced. [high]
- **`0x0002577F`** `spectral_voicing` (`sub_2577F`) — Voicing measure from the 256-point spectrum. It gets the full energy of each harmonic interval and the energy of its central half, aligns the exponents and feeds both to `band_noise_ratios`. [high]
- **`0x00025824`** `band_harmonic_ratio` (`sub_25824`) — Total and harmonic energy of one band of the modulation spectrum. It evaluates `harmonic_sum` at f0 and takes as total the energy from about f0/2 (the bin given in T1) up to 500 Hz. For f0 above 100 Hz it also evaluates f0/2, with the total starting at about f0/4 (the bin in AR4), and keeps whichever ratio is better, by cross-multiplying mantissas instead of dividing. [high]
- **`0x000258FD`** `band_voicing_from_modulation` (`sub_258FD`) — Computes the voicing error for each of 8 bands with `band_harmonic_ratio` and `one_minus_ratio`, and sets a mask bit for every band whose error is below 0.2 (0x199A). It returns the mask. [high]
- **`0x00027400`** `noise_spectrum_update` (`sub_27400`) — Updates the 32-band smoothed noise spectrum. In noise-only frames (AR2 = 1) every band becomes ¾ old + ¼ new. With AR2 = 0 nothing changes if AR3 = 0; if AR3 = 1, a band whose new value is below 3 times the old one becomes 0.9 old + 0.1 new and the others are kept. After an update it renormalises the block exponent (0 if all bands are 0). [high]
- **`0x00027573`** `noise_suppress_amplitudes` (`sub_27573`) — Noise-suppression stage applied to the log amplitudes of a parameter set. It decides from the voicing flags and band levels whether the frame is noise, updates the noise spectrum, computes 32 suppression gains, smooths them in time and frequency, adapts the overall strength between 0x1000 and 0x2000 and finally applies them. It has no static caller: `encode_frame_20ms` stores its address and `estimate_amplitudes` calls it indirectly. [high]
- **`0x000279B2`** `spectral_subtraction_gains` (`sub_279B2`) — Computes a subtraction gain for 32 bands as 1.35 × (1 − noise/signal) in Q14. The gain is 0 where the signal is not above the noise. In bands whose voicing bit is not set, the signal is first multiplied by 0.5 + w/32768 with w from the table at `0x1961A` (0.625 to 1.0), which lowers the gain; voiced bands skip this weight. [high]
- **`0x00027A8E`** `smooth_gains_3x3` (`sub_27A8E`) — Smooths the 32 band gains over three neighbouring bands and three successive frames with the nine weights at `0x1965A`, and ages the two stored gain frames. [high]
- **`0x00027AF4`** `limit_suppression_gains` (`sub_27AF4`) — Post-processes the 32 gains. Each gain is limited from below by a floor and capped at 0x4000 (1.0 in Q14). The floor is the strength value in T0, multiplied by the table `0x1961A` (Q14) if the band's voicing bit is not set. The result is then blended with the floor, gain·(1 − t) + floor·t, where t = T1/0x4000 grows as the frame level falls. [high]
- **`0x00027B5D`** `apply_gains_to_harmonics` (`sub_27B5D`) — For each harmonic, interpolates the 32-band gain curve at the harmonic frequency, converts it with `log2_q` and adds it to the log amplitude. For harmonics in bands with the relevant voicing bit the correction is halved below 400 Hz and multiplied by f/800 Hz from there up to 800 Hz, above which it applies in full. Results are floored at −0x7800. [high]
- **`0x00027C6E`** `filterbank_16ch` (`sub_27C6E`) — Filterbank kernel. For every 8-sample output step it windows two 32-sample segments 4 samples apart, transforms them with `dft32_to_16ch`, adds the powers to per-channel energy sums, writes 16 magnitudes to the onset array and then decimates by two with a 7-tap FIR into the envelope array. [high]
- **`0x00027D85`** `filterbank_analyse` (`sub_27D85`) — Prepares filterbank input. It handles the leftover samples modulo 8, copies the block from the PCM history, normalises it against the exponent of the carried filter memory and rescales that memory if required. It then runs `filterbank_16ch` and saves the memory for the next call. [high]
- **`0x0002955C`** `harmonic_center_energies` (`sub_2955C`) — For each harmonic, integrates the power spectrum over the central half of its interval (h ± ¼ spacing). The two edge bins are weighted fractionally, and a mantissa and exponent are stored for each harmonic. [high]
- **`0x0002961C`** `harmonic_interval_energies` (`sub_2961C`) — Integrates the power spectrum over full harmonic intervals (h ± ½ spacing) with fractional edge bins, up to bin 128, and returns the number of harmonics processed. [high]
- **`0x000296D7`** `harmonic_sum` (`sub_296D7`) — Sums the modulation-spectrum bins that lie in the middle half of every harmonic interval, starting at 0.75 of the spacing. The octave decision and the band voicing both use it. [high]
- **`0x000298B1`** `encode_frame_20ms` (`sub_298B1`) — Collects pointers to all analysis results in a stack context, including the address of the noise suppressor. It asks the noise estimator whether the frame is background, and chooses the frame type. A forced or detected tone goes to `encode_tone_frame`; otherwise a voice frame (type 1) or, with flag bit 11 set and only noise present, a silence frame (type 2) goes to `encode_voice_frame`. It then reorders the 48 bits by FEC priority and returns status flags (0x8002 for tone, bit 1 for voice). [high]
- **`0x00029D9B`** `harmonic_comb_energy` (`sub_29D9B`) — Sums the power spectrum over the central half of every harmonic interval of a candidate f0, starting from the first harmonic above a given frequency and finishing with the bins up to 127. It returns a normalised energy and exponent, and the start position through `*AR2`. [high]
- **`0x0002A187`** `window_symmetric` (`sub_2A187`) — Multiplies a segment by a symmetric window of which only half is stored. It starts at the centre and does one sample to the right and one to the left per step, with an extra centre sample for odd lengths. The centre is placed at output index T1, with the left half below it and zeros after the right half up to the FFT length T0. With T1 = 0 the left half goes to the end of the buffer instead and the zeros lie in the middle. [high]
- **`0x0002A1F8`** `windowed_power_spectrum` (`sub_2A1F8`) — Applies `window_symmetric`, runs a real FFT of 2^n points and optionally converts the result to a power spectrum. The returned exponent is doubled in that case. [high]
- **`0x0002A24D`** `pcm_to_spectrum` (`sub_2A24D`) — Copies PCM into a stack buffer, normalises it and calls `windowed_power_spectrum`, passing the normalisation shift into the resulting exponent. [high]
- **`0x0002A2B8`** `highpass3_filter` (`sub_2A2B8`) — Third-order recursive high-pass on 32-bit samples: a first-order section with pole 0.9427 followed by a second-order section with coefficients 2×0.9697 and 0.9428. Six 32-bit delay values are held in the first 12 words of the encoder or decoder state, and each section output saturates. The encoder input path and the decoder output path both use it. [high]
- **`0x0002A36F`** `encoder_input_filter` (`sub_2A36F`) — Expands 16-bit PCM to 32 bits with 2 guard bits, runs `highpass3_filter`, multiplies by 0.9427 and writes rounded 16-bit output with saturation. [high]
- **`0x0002ACCC`** `dft32_to_16ch` (`sub_2ACCC`) — Direct 32-point real DFT using the 32-entry cosine table with circular addressing. The input is folded into even and odd halves first. It outputs DC and 15 complex bins, which form the 16 channels. [high]
- **`0x0002B1DC`** `magnitudes_from_power` (`sub_2B1DC`) — Takes the square root of 15 channel powers in one loop with the polynomial from `fsqrt` inlined, corrects odd exponents by 0.7071 and moves all results to one common exponent. [high]
- **`0x0002B229`** `envelope_decimate_fir` (`sub_2B229`) — Applies the symmetric 7-tap filter {−4456, 3034, 19608, 29164, 19608, 3034, −4456} across time for each of the 16 channels, producing one output per channel and call. This is the decimate-by-two stage of the envelopes. [high]
