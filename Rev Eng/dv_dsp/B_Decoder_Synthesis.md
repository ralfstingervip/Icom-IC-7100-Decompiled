# DV DSP vocoder: decoder control and speech synthesis

This subsystem turns decoded MBE parameters into 8 kHz PCM. It decides per frame whether to use, repeat or mute the received parameters. It then enhances the spectral amplitudes and synthesises two components for each half-frame of about 80 samples: a noise component for unvoiced bands and a pulse-train component for voiced and pulsed bands. The sum goes through a high-pass filter and is rounded to 16 bits.

Bad-frame handling, amplitude enhancement, adaptive smoothing, FFT-based unvoiced synthesis and regenerated phases are all standard MBE-family techniques. The voiced synthesiser is unusual: it does not use a bank of oscillators. It builds one pitch cycle with an inverse FFT and overlap-adds resampled copies at the pitch instants.

## How it works

```mermaid
flowchart TD
  B[48 bits + FEC status] --> D[decode_frame sub_29EAB]
  D -->|ok| P[params mid, params end]
  D -->|erased or bad| R[repeat previous params]
  D -->|3 bad in a row or status bit 1| M[silence / comfort-noise params]
  P --> S[synthesise_half_frame sub_253D6]
  R --> S
  M --> S
  S --> PH[phase regeneration sub_2A4E5]
  S --> E[log to linear, enhancement, smoothing]
  E --> U[unvoiced: noise FFT, band scaling, IFFT, OLA]
  E --> V[voiced: pitch cycle IFFT, pulse placement]
  U --> SUM[sum] --> HP[high-pass sub_2A2B8] --> PCM
  V --> SUM
```

**Frame control.** The first half-frame call (index 0) runs `decode_frame`, which produces both half-frame parameter sets. Index 1 only synthesises the second set. Flag bit 2 or FEC status bit 0 (bad frame) selects repetition of the last set (+0x238). Flag bit 3, FEC status bit 1 (error rate too high), or three earlier bad frames in a row (history word masked with 0x0E) select the stored silence set (+0x27C). Flag bit 14 replaces everything by a host tone.

**Phase regeneration.** Phases are not transmitted. For each voiced frame the phases of the harmonics are computed by filtering the log-amplitude envelope with an antisymmetric 10-tap kernel over odd distances. The coefficients at `0x1975A` are 18411/(1, 3, 5, ... 19), which matches to rounding. That is the discrete Hilbert-transform kernel, so the result approximates the minimum-phase response of the spectral envelope.

**Spectral amplitude enhancement.** With RM0 = ΣM², RM1 = ΣM²cos(ω₀l) and a smoothed energy, each harmonic above L/8 is multiplied by a fourth-root weight limited to 0.5..1.2. The spectrum is then renormalised to its original energy. The formula and limits match the IMBE enhancement step. Harmonics up to L/8 are left alone.

**Unvoiced synthesis.** The noise is white and comes from the LCG. It is weighted with a square-root (power-complementary) window that adapts to the half-frame length, transformed with a 256-point FFT, scaled band by band and overlap-added after the inverse FFT.

**Voiced synthesis.** `build_pitch_cycle` puts amplitude × (cos, sin) for each harmonic of the requested state into a 256-point spectrum and inverse-transforms it to a one-cycle waveform. The phase track assumes a linear change of f0 across the half-frame, and pulse instants are found by solving the quadratic phase equation. At each instant the waveform is resampled and added with 16-sample ramps. Old and new waveforms cross-fade over the half-frame. Pulsed bands (state 2) get a single pulse at the position in parameter word 7.

## Key data

Decoder state, word offsets:

| Offset | Meaning | Evidence |
|---|---|---|
| +0x000 | Output high-pass filter memory | `decoder_init`, `synthesise_half_frame` |
| +0x00C | Voiced synthesiser: 168-word overlap buffer; +0xA8 phase; +0xAA/+0xAB last pulse position; +0xAC nominal length 80; +0xAD 56 harmonic phases; +0xE5 exponent; +0xE6 257-word pitch cycle | `voiced_synthesis` |
| +0x238 | Last synthesised parameter set | `decode_frame` |
| +0x27C | Stored silence parameter set | same |
| +0x2C0 | Quantiser predictor state | `B_Quantiser_And_Params.md` |
| +0x308 | Copy of the FEC statistics structure (+0x310 = status) | `decoder_set_fec_status` |
| +0x312 | Noise synthesiser: PRNG word, 84 noise samples, overlap, exponent | `unvoiced_synthesis` |
| +0x3BC, +0x3BD | Forced tone index and level | `B_Tone_Frames.md` |
| +0x3BE | Shift register of bad-frame flags | `decode_frame` |
| +0x3C0 | Smoothed low-frequency cut-off, start value 0x1C94 (about 112 Hz) | `track_low_cutoff` |
| +0x3C1, +0x3C2 | Smoothed frame energy (mantissa, exponent) | `smooth_frame_energy` |

ROM: `0x1949E` 81-entry √(i/80) window (matches the formula within 0.5 LSB), `0x1975A` phase kernel, `0x18CB4` cosine.

## Interfaces

- API thunks: `0x16D0D` → `decoder_init`, `0x16CD0` → `decode_half_frame`, `0x16CF5` → `decoder_set_fec_status`.
- `decode_half_frame` takes PCM pointer, sample count (limited to 76..84), 48-bit buffer, half index, flags and state. The host can therefore stretch or shrink output slightly to follow the codec clock.
- `decode_frame` returns 2 for voice, 0 for silence, 0x8002 for a tone frame and 0x20 for a repeated or muted frame.

## Open questions

- The reason for limiting one waveform copy to 166 samples follows from the 168-word buffer. How audible the truncation is at very low pitch cannot be judged from the code.

## Functions

- **`0x00023159`** `add_windowed_cycle` (`sub_23159`) — Adds a run of samples read from the pitch-cycle table by a phase accumulator to the 32-bit output buffer. Each sample is multiplied by a raised-cosine weight whose argument advances linearly, which provides the ramps at the ends of a pulse. [high]
- **`0x000231C1`** `add_pitch_pulse` (`sub_231C1`) — Places one resampled pitch cycle at a fractional position. It computes the start index and phase offset, then adds a 16-sample fade-in, a flat part up to one pitch period after the start position and a 16-sample fade-out after that (period + 16 samples in all, so neighbouring pulses cross-fade), cut off at sample 166 of the buffer. The table step is derived from f0. [high]
- **`0x000233A0`** `pitch_track_setup` (`sub_233A0`) — Prepares the pitch track between two half-frames. If the new f0 is about double the old one (old/new 0.4-0.6, old below 250 Hz) or about half (new/old 0.417-0.625, new below 250 Hz), it flags the jump and halves or doubles the target so the track stays continuous. It stores the difference between the end points through AR1 and returns the end phase: the start phase in AC0 plus average f0 × half-frame length (0 if neither side is voiced). If only one side is voiced, its f0 is used unchanged. [high]
- **`0x00023474`** `phase_halve` (`sub_23474`) — After a downward octave jump, halves the stored phase, the target phase and both pitch values so the phase track matches the new, lower f0. [high]
- **`0x000234A7`** `phase_double` (`sub_234A7`) — Counterpart for an upward octave jump. It doubles phases and pitch values and recomputes the last pulse position when the doubled phase passes a full cycle. [high]
- **`0x00023560`** `voiced_synthesis` (`sub_23560`) — Synthesises the voiced and pulsed component of a half-frame. It continues the previous pitch cycle through the half-frame and fades it out, builds a pulse for state-2 bands and a new pitch cycle for state-1 bands, and adds the pulse train on the new pitch track. Everything is faded in into the output, and the 168-word overlap, phase and pulse position are saved. [high]
- **`0x00025148`** `init_silence_params` (`sub_25148`) — Creates a silence parameter set: type 2, no tone, L = 14, f0 = 0x4000, no voicing, amplitudes 0x6666 with exponent −18. [high]
- **`0x00025180`** `params_copy_synth` (`sub_25180`) — Copies a complete parameter set including the block exponent and clears the pointer to the per-harmonic flags in the destination, since that array lives on the caller's stack. [high]
- **`0x000251BC`** `set_harmonic_states` (`sub_251BC`) — Fills the 56-entry harmonic state array for a parameter set. Voice frames expand the band pattern with `expand_band_states`, silence frames get all zeros, and tone frames mark only the one or two tone harmonics as voiced. [high]
- **`0x0002525B`** `attenuate_below_cutoff` (`sub_2525B`) — Multiplies every harmonic below the cut-off frequency (at most 200 Hz) by (f/cut-off)², removing low-frequency rumble that the speech spectrum should not contain. [high]
- **`0x000252F0`** `boost_high_harmonics` (`sub_252F0`) — Raises harmonics above 2400 Hz by a gain that grows linearly from 1.0 at 2.4 kHz to 1.67 at 4 kHz. It then renormalises the amplitude block to a common exponent. [high]
- **`0x000253D6`** `synthesise_half_frame` (`sub_253D6`) — Complete synthesis of one half-frame. For fresh parameters (bad-frame bit clear) it converts amplitudes to linear and saves silence sets for later use; only for voice frames it also regenerates phases and enhances and smooths the amplitudes. It expands the harmonic states of the current and previous sets, applies the low cut and high boost except to tone frames, adds the unvoiced and voiced components in a 32-bit buffer, and filters and rounds to PCM. The current set is stored as the previous one. [high]
- **`0x00025E54`** `spectral_moments` (`sub_25E54`) — Computes the enhancement statistics RM0 = ΣM² and RM1 = ΣM²·cos(ω₀l) over all harmonics, with separate exponents, and stores the cosine values for reuse. [high]
- **`0x00025F30`** `smooth_frame_energy` (`sub_25F30`) — First-order smoothing of the frame energy, 0.95·old + 0.05·new, in mantissa/exponent form with a floor at exponent −17. The adaptive smoothing step uses it as its reference. [high]
- **`0x00025F78`** `enhancement_constants` (`sub_25F78`) — Precomputes the two terms of the enhancement weight, 0.95π·(RM0² + RM1²)/(ω₀·RM0·(RM0²−RM1²)) for the constant and 0.95π·2·RM0·RM1/(ω₀·RM0·(RM0²−RM1²)) for the factor of the cosine, as mantissas and exponents. If RM0² equals RM1² it returns neutral values (constant 1, cosine factor 0). [high]
- **`0x00026048`** `enhance_amplitudes` (`sub_26048`) — Applies the enhancement weight to harmonics above L/8. The weight is √(M·√D), where D is the constant-minus-cosine term, so D enters as a fourth root. It is limited to 0.5..1.2 (0x2000..0x4CCD). [high]
- **`0x0002613C`** `restore_energy` (`sub_2613C`) — Rescales the enhanced amplitudes so their total energy equals RM0 again, using √(RM0/ΣM²), and keeps the block exponent at or below zero. [high]
- **`0x000261C8`** `spectral_enhancement` (`sub_261C8`) — Runs the enhancement sequence for one parameter set: moments, energy smoothing, constants, weighting and energy restoration. Everything after the smoothing is skipped if the frame has no energy. [high]
- **`0x0002625C`** `max_amp_with_state` (`sub_2625C`) — Finds the largest amplitude among harmonics whose state equals a given value and returns its headroom, so the pitch-cycle spectrum can be normalised. [high]
- **`0x00026282`** `build_pitch_cycle` (`sub_26282`) — Builds one pitch period. For each harmonic with the requested state (1 voiced, 2 pulsed) it adds the regenerated phase to l × phase offset, looks up cosine and sine and writes the complex value to a 256-point spectrum. The inverse FFT gives the waveform, with its first sample repeated at index 256 for interpolation. It returns the number of harmonics used, and an exponent of −32 when there are none. [high]
- **`0x000263DC`** `solve_pulse_positions` (`sub_263DC`) — Computes the time and local f0 of every pitch pulse in the half-frame. Since f0 changes linearly, the phase is quadratic in time. For each integer cycle it solves the quadratic equation with a floating-point square root. [high]
- **`0x0002650F`** `mix_fade_in` (`sub_2650F`) — Adds a 32-bit buffer to the output with a gain rising linearly from 0 by 1/n per sample. [high]
- **`0x00026543`** `mix_fade_out` (`sub_26543`) — Adds a 32-bit buffer to the output with a gain falling linearly to 0 over n samples. Together with the preceding routine it cross-fades old and new pitch cycles. [high]
- **`0x00026577`** `wavetable_step` (`sub_26577`) — Reads the 256-sample pitch cycle at the current phase with linear interpolation and advances the phase by the step in T0. Its parallel `ret || bclr FRCT` partner at `0x000265AA` was split off by IDA. [high]
- **`0x000265AA`** `wavetable_step_ret_bclr_frct` (`sub_265AA`) — Two-byte `|| bclr FRCT` parallel partner of the `ret` at `0x000265A8` ending `wavetable_step` (`0x00026577`), clearing the FRCT bit set for its MAC; IDA ended `sub_26577` at `ret` and split this tail into a separate function. [high]
- **`0x000265AC`** `raised_cosine_weight` (`sub_265AC`) — Multiplies the 32-bit sample in AC0 by (1 − cos θ)/2-type weighting. The cosine is read from the 512-entry table with linear interpolation, and θ comes from the 32-bit ramp argument in AC1. [high]
- **`0x000265EF`** `add_pulse_train` (`sub_265EF`) — Gets the list of pulse positions and pitches from `solve_pulse_positions`, adds a pitch cycle at each with `add_pitch_pulse` and returns the last position for the next half-frame. [high]
- **`0x00026DB0`** `max_unvoiced_amp` (`sub_26DB0`) — Largest amplitude among the unvoiced harmonics (state 0), returned with its headroom. The noise synthesiser uses it to pick a safe scale. [high]
- **`0x00026DCF`** `resample_window` (`sub_26DCF`) — Stretches the 81-point square-root window at `0x1949E` to the actual half-frame length by linear interpolation, copying first and last points exactly. [high]
- **`0x00026E50`** `band_noise_gain` (`sub_26E50`) — Measures the energy of the noise spectrum in one harmonic interval and returns √(n/energy). This makes the noise in that interval unit RMS before the decoded amplitude is applied. The square-root polynomial is inlined. [high]
- **`0x00026EF4`** `make_windowed_noise` (`sub_26EF4`) — Prepares the noise block for the FFT. The first n values are the start of the 84-sample noise history multiplied by the rising window. The history is then shifted by n and refilled at its end with n new LCG samples; its new first n samples, multiplied by the falling window, form the second part, and the rest is zero-padded. [high]
- **`0x00026F69`** `noise_overlap_add` (`sub_26F69`) — Overlap-adds the inverse-transformed noise into the 32-bit output. The new block is weighted with the rising window and the saved tail with the falling one, each corrected for its own exponent. The new tail is saved, padded to 84 samples. [high]
- **`0x00026FE2`** `unvoiced_synthesis` (`sub_26FE2`) — Noise component of a half-frame. It picks the FFT size from the length, resamples the window, generates windowed noise, shapes its spectrum with `shape_noise_spectrum`, inverse-transforms it and overlap-adds. For tone frames the noise is replaced by zeros so old noise still fades out cleanly. [high]
- **`0x00028C0C`** `decode_half_frame` (`sub_28C0C`) — Decoder API entry. It limits the requested sample count to 76..84. On half index 0 it decodes the frame and synthesises the first parameter set; on the second call it synthesises the set held at +0x1F4. It returns the status from `decode_frame`. [high]
- **`0x00028CBA`** `decoder_set_fec_status` (`sub_28CBA`) — Copies the nine-word FEC statistics structure into the decoder state at +0x308, so the next frame can be judged by it. Reached through thunk `0x16CF5`. [high]
- **`0x00028CF4`** `decoder_init` (`sub_28CF4`) — Initialises the decoder. It sets flags, energy and cut-off defaults, creates two silence parameter sets, fills the noise history with 84 LCG samples, and clears overlap buffers, phases and filter memory. It then initialises the predictor and resets the forced tone. [high]
- **`0x00028FF2`** `shape_noise_spectrum` (`sub_28FF2`) — Imposes the decoded spectrum on the noise FFT. For each harmonic interval it either zeroes the bins (voiced or pulsed) or scales them to the decoded amplitude after normalising their energy. For silence frames the normalisation is skipped and a fixed gain is used. Bins below the first interval and above the last harmonic (at the latest from bin 121 of 128, about 3.8 kHz) are cleared, as are those under the low cut-off. [high]
- **`0x00029717`** `adaptive_smoothing` (`sub_29717`) — Reduces artefacts after bit errors. From the error rate and error counts it derives a threshold from the smoothed energy, raised to a power through log2/pow2, and forces the band of a harmonic with a larger amplitude to voiced, but only if the same band field was voiced in the previous parameter set (+0x238). Independently of errors, it scales the frame down if the sum of amplitudes exceeds a fixed limit (0x140 at the internal scale). [high]
- **`0x00029EAB`** `decode_frame` (`sub_29EAB`) — Frame-level decoder control. It shifts the bad-frame history, undoes the priority bit order, calls `decode_voice_frame` and combines its result with the FEC status. It then selects received, repeated, silence or forced-tone parameters, copies them to both half-frames, and increments the predictor age counter. Return values are 2 voice, 0 silence, 0x8002 tone, 0x20 concealed. [high]
- **`0x0002A01B`** `expand_band_states` (`sub_2A01B`) — Converts the 8 two-bit band states to one state per harmonic. Each harmonic interval is mapped onto 500 Hz bands. If it overlaps two bands their states are OR-ed, and the conflict value 3 becomes 1 (voiced). Entries beyond L are cleared. [high]
- **`0x0002A0A7`** `track_low_cutoff` (`sub_2A0A7`) — Updates the adaptive low cut-off. When all 8 bands are voiced it moves the value 5% towards the current f0; otherwise it stays unchanged. [high]
- **`0x0002A0EB`** `log_amps_to_linear` (`sub_2A0EB`) — Converts the log2 amplitudes (Q11, 2048 = one amplitude doubling) to linear mantissas with one common exponent chosen from the largest value, after limiting the inputs, and zeroes the entries beyond L. [high]
- **`0x0002A3E6`** `extend_log_envelope` (`sub_2A3E6`) — Prepares the phase filter input. It copies the log amplitudes, extends them above L with a constant downward slope of 0x5C5 per harmonic, and mirrors the sequence around index 0 and at the top end so the kernel can run at both edges. [high]
- **`0x0002A476`** `hilbert_phase_filter` (`sub_2A476`) — Applies the 10-coefficient antisymmetric kernel Σ c_k·(A[l+k] − A[l−k]), k odd, to the extended log envelope and wraps each result to one phase cycle. Unused harmonics are set to 0. [high]
- **`0x0002A4E5`** `regenerate_phases` (`sub_2A4E5`) — Computes synthetic harmonic phases for a voiced frame from its log amplitudes by running the extension and the filter in sequence. It is needed because phases are not transmitted. [high]
