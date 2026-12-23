# DV DSP vocoder: parameter quantisation and bitstream

This subsystem maps the MBE model parameters (pitch, 8-band voicing, gain, and up to 56 harmonic log amplitudes) to 48 bits per 20 ms and back. Encoder and decoder share the prediction, transform and codebook routines, so both sides keep the same predictor state.

The structure is the AMBE spectral-amplitude scheme: the residual against an interpolated previous frame is split into four DCT blocks. A PRBA vector (prediction residual block average) is formed from the first two coefficients of each block and vector-quantised, and the higher-order coefficients are quantised block by block. Each of these steps can be seen in the code, and the ROM layout matches the codebook sizes exactly.

## How it works

**Frame layout (48 bits, parameter order).**

| Field | Bits | Content | Codebook |
|---|---|---|---|
| b0 | 7 | Pitch, or a special code | formula below |
| b1 | 4 | Voicing pattern | `0x181F4` (16 entries) |
| b2 | 6 | Gain: 5-bit codebook plus 1 refinement bit | `0x187C4` (32×1) |
| b3 | 9 | PRBA elements 2-4 | `0x16FF4` (512×3) |
| b4 | 7 | PRBA elements 5-8 | `0x17BF4` (128×4) |
| b5-b8 | 4,4,4,3 | Higher coefficients of blocks 1-4 | `0x17FF4` (4 books of 16×4) |

The codebooks lie back to back: 0x16FF4 + 512·3·2 = 0x17BF4, + 128·4·2 = 0x17FF4, + 4·16·4·2 = 0x181F4. b8 has only 3 bits, so the search doubles the stride and uses every second entry of the 16-entry book.

**Pitch.** f0(b0) = 8000 · 2^(−4.248 − 0.021766·(b0+½)) Hz. b0 = 0 gives 417.9 Hz and b0 = 119 gives 69.4 Hz. The number of harmonics is L = 0.9254 · 4000/f0 (constant 0x7674), limited to 9..56.

**Voicing.** One of three states per 500 Hz band is stored as a 2-bit field: 0 unvoiced, 1 voiced, 2 pulsed. Band 0 is in bits 15-14 and the last band in bits 1-0.
- Patterns with b1 = 1..15 come from the 16-entry table and contain only voiced/unvoiced bands, switched in pairs of 500 Hz bands (0x0005, 0x0050, ... 0x5555). They apply to the current half-frame. The middle half-frame is derived from the previous and current pattern, so a pair of bands that changes is half voiced there.
- When b1 = 0 the frame has no voiced band, so no pitch is needed and b0 is reused. The value 34 (`word_184D6`) means all bands unvoiced. Values 0x40..0x77 select one of 56 pairs (previous half, current half) at `0x184E4`. All 56 pairs were checked and contain only states 0 and 2.
- The search minimises the energy-weighted squared error between measured voiced/pulsed strengths (Q15) and the three ideal states.

**Special b0 values in the decoder.** Below 0x7C is a normal frame, 0x7C silence and 0x7E a tone frame; 0x7D and 0x7F are invalid (type 0).

**Amplitudes (log2 of the harmonic energy in Q10, which is log2 of the amplitude in Q11: 2048 = one amplitude doubling).** Prediction p(l) = 0.8 × (previous frame interpolated to the new L, mean removed). The residual is split into four blocks whose sizes come from a nibble table by L (word address 0xB707+L). Each block is DCT'd. The first two coefficients a, b become a + √2·b and a − √2·b, and the 8 resulting values are DCT'd again. The first PRBA element is dropped because the mean goes into the gain. The gain is itself coded against half the previous gain in voiced and silence frames.

```mermaid
flowchart LR
  A[56 log amps] --> S[minus prediction]
  S --> D[4 block DCTs]
  D --> P[8-pt DCT of block averages] --> V1[b3 / b4 VQ]
  D --> H[higher coeffs] --> V2[b5..b8 VQ]
  A --> G[mean + 0.5 log2 L] --> V3[b2]
```

## Key data

MBE parameter set (0x44 words):

| Offset | Meaning |
|---|---|
| 0 | Type: 1 voice, 2 silence, 3 tone |
| 1 | Tone index or 0xFF |
| 2 | L, number of harmonics |
| 4-5 | Voicing, 2 bits per band |
| 6 | f0, Q15 with 1.0 = 500 Hz |
| 7 | Pulse position in the half-frame, Q8 samples |
| 8-0x3F | 56 amplitudes, log2 Q11, later linear mantissas |
| 0x40-0x41 | Pointer to per-harmonic state flags (synthesis only) |
| 0x42 | Block exponent of the linear amplitudes |

Predictor state (encoder +0x45A, decoder +0x2C0): [0] previous type, [1] previous L, [2] previous log pitch, [6-7] previous voicing, [8] previous f0, [9] previous gain, [0xA..0x41] previous log amplitudes, [0x42] smoothed f0, 0.9 old + 0.1 new (encoder only), [0x43] previous pulse position, [0x44] validity counter ±5, [0x46] frames since last good update.

Other tables: `0x16FA0` scalar-quantiser step scales by bit count, `0x16FB0`/`0x16FC0` standard deviations per PRBA/HOC element, `0x19540` 1/N for the DCTs, `0x1973E` field widths.

## Interfaces

- Called by `encode_frame_20ms` and `decode_frame`. The 48 bits are then reordered and protected by `B_FEC.md`.
- `estimate_amplitudes` can call a post-processor through a function pointer (context +0x18). The encoder installs `noise_suppress_amplitudes` there.

## Open questions

- With the variant constant 0x7674, which is the only one used, `encode_pitch_index` returns 0x78 for a silence frame and not 0x7C. The local decoder would treat 0x78 as an all-unvoiced voice frame with a different L, so silence frames appear to rely on that fallback.
- `sub_278FD` and `sub_29519` have no callers and look like alternatives for other bit rates.

## Functions

- **`0x00022943`** `predictor_init` (`sub_22943`) — Sets the quantiser state shared by encoder and decoder: type 1, L = 14, log pitch 0x6014, f0 0x4000 (250 Hz), zero voicing, gain and amplitudes, smoothed pitch 0x3333, and cleared counters. [high]
- **`0x00022A1D`** `quantise_gain_and_amps` (`sub_22A1D`) — Quantises the amplitude part of a frame. In normal use it codes the gain with `quantise_frame_gain`, then the spectral shape with `quantise_amplitudes`, and stores the reconstructed values in the predictor. In tone-emulation mode (T0 = 1) the gain step is skipped and two reference harmonics are passed on. [high]
- **`0x00022BEB`** `decode_voice_frame` (`sub_22BEB`) — Decodes the 48-bit parameter stream into two half-frame parameter sets. It reads b0 and b1, resolves the special b0/b1 combinations, and keeps a ±5 validity counter so that inconsistent codes are forced to all-unvoiced. It then dequantises pitch, voicing, gain and amplitudes. The middle half-frame gets the average log pitch, the derived voicing pattern and averaged amplitudes. Transitions from or to silence use copies with adjusted levels, and tone frames go to `decode_tone_frame`. It returns 0, or 1 for an invalid frame. [high]
- **`0x00022EE6`** `extract_half_frame_params` (`sub_22EE6`) — Gathers one half-frame's parameters for quantisation: voiced strengths and mask from `voiced_strengths`, pulsed strengths from `pulsed_strengths`, and pitch from `select_smoothed_pitch`. The results go into the parameter set and three 8-element weight arrays. [high]
- **`0x00022F67`** `estimate_amplitudes` (`sub_22F67`) — Fills the log amplitudes of a parameter set, but only when T0 = 0 (current half-frame). Then for voice frames it measures them from the power spectrum with `measure_amplitudes`, and for silence frames it copies stored noise levels. With T0 = 1 (middle half-frame) it leaves the amplitudes alone. If the context has an enabled callback it then calls that function pointer, which is the noise suppressor. [high]
- **`0x00022FE6`** `encode_voice_frame` (`sub_22FE6`) — Encodes a voice or silence frame. For a voice frame it extracts parameters for both half-frames, quantises pitch, and searches the voicing codebook jointly; a silence frame skips the extraction and the search and gets the fixed pitch code with zero voicing. If the winner is one of the 56 pulsed/unvoiced pairs, the pitch field is replaced by 0x40+index, or by 34 for fully unvoiced, and b1 is 0. It writes the 7+4 bits, estimates the amplitudes with the final pitch and quantises gain and spectrum. [high]
- **`0x00026A31`** `amps_to_prba_dct` (`sub_26A31`) — Forward transform of the amplitude residual. It subtracts the prediction with saturation and takes a DCT of each of the four blocks, keeping up to 6 coefficients. From the first two coefficients a, b of every block it forms the pair a + 1.414·b and a − 1.414·b, and applies an 8-point DCT to those eight values. [high]
- **`0x00026B22`** `quantise_hoc` (`sub_26B22`) — Quantises the higher-order coefficients of the four blocks with the 16×4 codebooks at `0x17FF4` and widths from `0x19744`. A block with no higher coefficients still writes its bits as zeros so the frame length stays constant. [high]
- **`0x00026BD1`** `quantise_spectrum` (`sub_26BD1`) — Quantises the spectral shape. It builds the prediction, runs `amps_to_prba_dct`, codes PRBA elements 2-4 and 5-8 with their codebooks, codes the higher-order coefficients, and reconstructs the result with `prba_dct_to_amps` for the predictor. With T3 set it also returns the average error at two specified harmonics. [high]
- **`0x00026CEB`** `quantise_amplitudes` (`sub_26CEB`) — Wrapper around `quantise_spectrum`. In tone mode it reserves the gain bits, codes the shape first, then codes a gain that compensates the error at the two tone harmonics. In both modes it adds the prediction to the reconstructed residual with `add_clamp_extend`. [high]
- **`0x000270E2`** `clip_voicing_error_peaks` (`sub_270E2`) — Removes isolated peaks from the 8 band voicing errors of a half-frame: each result is min(current, max(newer, older)), so an error is lowered only when it is above both neighbouring half-frames. This is not a full median, because low outliers stay. A neighbour whose presence bit is not set in the flag word is replaced by the current half-frame. [high]
- **`0x00027148`** `reduce_error_after_voiced` (`sub_27148`) — Used instead of `clip_voicing_error_peaks` for the newest half-frame (index 0), or when the newer neighbour's presence bit is not set. When the bits of the current and the older half-frame are both set, each band's voicing error is multiplied by a factor that rises from 0.67 to 1 as the older half-frame's error in that band goes from 0x1127 to 0x199A, so a voiced band tends to stay voiced. Otherwise the error is copied. [high]
- **`0x000271C8`** `voicing_error_to_strength` (`sub_271C8`) — Turns 8 voicing errors into 0..0x7FFF voiced strengths. It shifts each error left by the band's shift count (0 or 1, from `voiced_strengths`) and computes −½·log2(error) − 0.661 (0xA934 in Q16), limited to 0..1: an error of 0.4 gives 0 and 0.1 gives full strength. A zero error gives 0x7FFF and a band without energy gives 0. The band energies are also copied out as weights. [high]
- **`0x00027260`** `voiced_strengths` (`sub_27260`) — Computes voiced strengths for the 8 bands of one half-frame. It takes the first two DCT terms of the band energies; if the second is below −½ of the first, the energy is concentrated in the high bands and the errors of bands 4-7 are doubled. It smooths the voicing errors with `clip_voicing_error_peaks` or `reduce_error_after_voiced` and converts them with `voicing_error_to_strength`. If the half-frame's presence bit is not set and noise-estimator word +0x24 exceeds word +0x9D by more than 0x1600, all strengths are 0. It returns a 16-bit pattern with state 1 for every band whose strength is above ½. [high]
- **`0x0002739A`** `pulsed_strengths` (`sub_2739A`) — Converts the 8 onset contrast measures of a half-frame into pulsed strengths, ½·(−log2(x) − 2.32) limited to 0..1 (offset 0x4A3 in Q9), so x = 0.2 gives 0 and 0.05 gives full strength. If its mode argument is non-zero, the strength of bands 4-7 is lowered by a further 0.5 (0x200 in Q9); the only caller passes 0. A zero contrast value gives the maximum strength. [high]
- **`0x000276E2`** `scale_remove_mean` (`sub_276E2`) — Multiplies a vector by the prediction factor and subtracts the scaled mean, so the predictor carries only spectral shape. [high]
- **`0x0002772B`** `interp_amps_to_L` (`sub_2772B`) — Resamples a log-amplitude vector from one harmonic count to another by linear interpolation at positions l·L_old/L_new. The index is clamped to 55. It returns the sum of the interpolated values. [high]
- **`0x000277B7`** `predictor_age_inc` (`sub_277B7`) — Increments word 0x46 of the predictor state, the number of frames since the last successful parameter update. `decode_voice_frame` reads it when silence arrives. [high]
- **`0x000277BF`** `block_lengths_from_L` (`sub_277BF`) — Looks up the sizes of the four DCT blocks for a given L. Each table word holds four nibbles, and 2 is added to each. For L = 9 this gives 2,2,2,3. [high]
- **`0x000277D8`** `predict_amps` (`sub_277D8`) — Forms the amplitude prediction: interpolation of the previous spectrum to the new L, followed by `scale_remove_mean` with the factor 0x6666 (0.8). [high]
- **`0x000277FA`** `add_clamp_extend` (`sub_277FA`) — Adds a vector to the amplitudes with limits −0x7800..+0x77FF and repeats the last value up to index 55. Later interpolation therefore never reads undefined harmonics. [high]
- **`0x00027841`** `prba_dct_to_amps` (`sub_27841`) — Inverse transform. An 8-point inverse DCT gives the four block pairs, which are recombined by sum and 0.7071 difference into the first two coefficients of each block. Four inverse DCTs of variable length follow, and the mean is removed so that the gain term alone sets the level. It returns the removed offset. [high]
- **`0x000278FD`** `amps_to_prba_dct_sat` (`sub_278FD`) — Same transform as `amps_to_prba_dct` with explicit min/max limiting in place of the accumulator tests. No static caller exists. [high]
- **`0x00027F12`** `average_spectra` (`sub_27F12`) — Combines two neighbouring power spectra with fixed weights: 0.75 for the first (the half-frame's own spectrum) and 0.25 for the second (the next older one). The exponents only decide which of the two is shifted, so the result lies on the larger exponent. [high]
- **`0x00027F89`** `harmonic_log_amps` (`sub_27F89`) — Measures each harmonic amplitude. It integrates the 129-bin power spectrum over the interval between (l−½)f0 and (l+½)f0 with fractional edges in 40-bit precision, then takes the log2 of the energy. Empty intervals get −0x7800. [high]
- **`0x000280CB`** `lift_low_harmonics` (`sub_280CB`) — For frames with band 0 voiced and f0 up to 200 Hz (`0x3333`), raises the lowest harmonics (1 above 100 Hz `0x199A`, 2 above 66.7 Hz `0x1111`, otherwise 3) to at least the next higher harmonic minus a slope proportional to f0 (`-0x1E00 * f0`). This compensates for loss from the input high-pass filter. It also updates a smoothed f0 value (0.9 old + 0.1 new). [high]
- **`0x0002814E`** `add_amp_offset` (`sub_2814E`) — Adds a constant 0xAA (0.166 in log2 of the energy, i.e. 0.5 dB) to all log amplitudes with an upper limit of 0x77FF. [high]
- **`0x0002839E`** `search_voicing_codebook` (`sub_2839E`) — Joint search for the best voicing code. It computes per band and half-frame the energy-weighted cost of the states voiced, pulsed and unvoiced from the measured strengths. It then evaluates the 56 pair patterns and the 16 (or 32/64/256, by bit count) regular patterns with the derived middle half-frame. It returns the winning index; 56 and above are regular patterns. Two apparent version-string references are stack slots. [high]
- **`0x00028560`** `quantise_voicing` (`sub_28560`) — Voicing quantiser front end. For voice frames it searches the codebook and then reconstructs both half-frame patterns with `dequantise_voicing`. For other types it returns all-zero patterns and a fixed index. [high]
- **`0x000285CD`** `scalar_refine_encode` (`sub_285CD`) — Encodes a vector residual with uniform scalar quantisers. For each element, the step is the table standard deviation times a scale and the index is clamped to the range. Up to 12 bits are written per element, with any surplus bits written as zeros, and the reconstructed value is added to the codebook output. [high]
- **`0x00028689`** `scalar_refine_alloc_encode` (`sub_28689`) — Splits surplus bits evenly over the elements of a vector (the first few get one extra) and calls the scalar encoder for each group. Elements without bits are copied unchanged from the codebook entry. [high]
- **`0x00028756`** `quantise_vector` (`sub_28756`) — General vector quantiser of the encoder. It searches a codebook of 2^n entries, writes the index and, if more bits are available, refines the result with scalar quantisers. If fewer bits are available than the book provides, the search stride is increased so only every 2^k-th entry is used. [high]
- **`0x000291D3`** `scalar_refine_decode` (`sub_291D3`) — Decoder counterpart of the scalar refinement: reads each element's index, skips surplus bits, dequantises uniformly and adds the codebook value. [high]
- **`0x00029252`** `scalar_refine_alloc_decode` (`sub_29252`) — Repeats the encoder's bit split between elements and calls `scalar_refine_decode` for the two groups. [high]
- **`0x0002931F`** `dequantise_vector` (`sub_2931F`) — Reads a codebook index from the bitstream, copies the entry, and adds scalar refinement if the field is wider than the book. Reduced-width fields use the same enlarged stride as the encoder. [high]
- **`0x000293A1`** `harmonics_from_f0` (`sub_293A1`) — Computes L from f0 and the bandwidth constant for the unused pitch decoder, with a correction pass when (L+½)·f0 reaches 4000 Hz or more (0x400): then L = 4000/f0 − ½. The result is limited to 9..56. [high]
- **`0x00029413`** `period_log_to_f0_L` (`sub_29413`) — Converts a log2 period (Q11) to f0 and L. A fifth-order polynomial evaluates the power of two, f0 is its reciprocal clamped to 0x109A..0x6BCA (65-421 Hz), and L = constant × period limited to 9..56. [high]
- **`0x000294C5`** `mid_frame_pitch` (`sub_294C5`) — Pitch of the middle half-frame: the average of the previous and current log period if both half-frames have non-zero voicing, otherwise whichever one is valid. It then converts this to f0 and L. [high]
- **`0x000294E6`** `dequantise_pitch` (`sub_294E6`) — Maps the pitch index to log period 0x59FC + step × (2b+1) and calls `period_log_to_f0_L`. It returns the log period so it can be averaged in the next frame. [high]
- **`0x00029519`** `decode_pitch_pow2` (`sub_29519`) — Alternative pitch decoder that takes a log2 frequency, applies `pow2_q(T0, 3, -4)`, clamps f0 to 0x1079..0x6BCA and derives L via `0x000293A1`. No static caller. [high]
- **`0x00029BCB`** `dequantise_spectrum` (`sub_29BCB`) — Decoder side of the spectral shape. It builds the prediction from the previous frame, reads b3 and b4 into the PRBA vector and b5-b8 into the block coefficients, and runs the inverse transform with the decoded gain. [high]
- **`0x00029D0C`** `decode_amplitudes` (`sub_29D0C`) — Calls `dequantise_spectrum` to get the prediction and residual for the current L and adds them with limiting to produce the final log amplitudes. [high]
- **`0x0002A837`** `select_smoothed_pitch` (`sub_2A837`) — Picks the f0 to transmit for a half-frame from the five-entry history. It corrects a halved pitch when the neighbour is much more reliable and close to twice the value. It uses the measured pitch if its error is below 0.4, then the other half-frame's pitch or else the entry with the smallest error under the same limit, and otherwise the entry nearest to the smoothed f0. The result is limited to 64-421 Hz. [high]
- **`0x0002AA2C`** `dct_forward` (`sub_2AA2C`) — Forward DCT-II of any length up to 56, computed directly from the 512-entry cosine table with step 1/N and scaled by 1/N. It returns only the first T1 coefficients. [high]
- **`0x0002AB1D`** `pitch_to_index` (`sub_2AB1D`) — Encodes f0 as (−4.248 − log2(f0/8000)) × 45.94, truncated. The input is first raised to at least 0x109A (65 Hz). [high]
- **`0x0002AB5B`** `encode_pitch_index` (`sub_2AB5B`) — Produces the 7-bit b0 value for a frame type. Voice frames are quantised and immediately dequantised, so the encoder continues with the decoder's f0 and L. Silence and other types return a fixed code, 0x3C with the constant 0x7674 or else 0x3E, shifted for the field width. Default f0 (0x4000) and L (15 or 14) are set only for silence; for other types only the log pitch is cleared. [high]
- **`0x0002ABFB`** `predictor_update` (`sub_2ABFB`) — Stores the decoded frame as the new reference: type, voicing, pulse position, L, f0 and the amplitudes, padded with the last harmonic up to 56 entries. For non-voice frames the spectral part is only stored on request. It also clears the age counter. [high]
- **`0x0002AC80`** `average_amps` (`sub_2AC80`) — Amplitudes for the middle half-frame: interpolates the previous and current log spectra to the middle L and takes the mean of both. [high]
- **`0x0002AE60`** `quantise_gain` (`sub_2AE60`) — Quantises the gain. It adds ½·log2(L) to the mean log amplitude, runs the 32-entry scalar codebook plus refinement bits, and subtracts the same term from the reconstructed value. [high]
- **`0x0002AEBF`** `quantise_frame_gain` (`sub_2AEBF`) — Computes the mean of the log amplitudes and quantises it with `quantise_gain`. It returns 1 when a high level (above 0x3E66) was quantised more than 0x200 too low, which signals an overload. [high]
- **`0x0002AF19`** `measure_amplitudes` (`sub_2AF19`) — Amplitude measurement for a half-frame. It uses either one spectrum or, if its last argument is non-zero, the weighted average of two neighbours (the only caller passes 0, so always one spectrum). It calls `harmonic_log_amps`, adds the 0.5 dB offset and, when band 0 is voiced, applies `lift_low_harmonics`. [high]
- **`0x0002AFD2`** `dequantise_voicing` (`sub_2AFD2`) — Expands a voicing index into the patterns for both half-frames. Indices below 56 read both patterns from the pair table. Others read the current pattern from the regular table and derive the middle one from it and the previous pattern as (c AND p) OR ((x<<2) AND x) with x = c XOR p. Bands where both agree are kept. Where two adjacent bands both changed, only the lower-frequency one stays active, so a changing pair of bands is half voiced in the middle half-frame. [high]
- **`0x0002B276`** `dct_inverse` (`sub_2B276`) — Inverse DCT for up to 56 points using the shared cosine table. All coefficients except the first are doubled beforehand. Missing coefficients beyond T1 are treated as zero. [high]
- **`0x0002B303`** `decode_pitch_field` (`sub_2B303`) — Classifies b0. Below 0x7C it is a voice frame with dequantised pitch, 0x7C means silence with default pitch 250 Hz and L = 14, 0x7E means tone, and anything else is reported as type 0 (invalid). [high]
- **`0x0002B371`** `dequantise_gain` (`sub_2B371`) — Reads the gain field through `dequantise_vector`, subtracts ½·log2(L) and limits the result to −0x7800..+0x77FF. [high]
- **`0x0002B3CB`** `vq_search` (`sub_2B3CB`) — Exhaustive codebook search. For T1 entries of T0 elements with a given stride, it accumulates squared differences with the SQDST instruction and returns the index of the smallest. [high]
- **`0x0002B463`** `next_pulse_position` (`sub_2B463`) — Position of the excitation pulse for a half-frame, needed when any band is pulsed. If the previous half-frame was pulsed and its pulse position is still positive, the same pulse is carried over by subtracting one half-frame length. Otherwise a new pulse is placed at half the length (Q8 samples). Without pulsed bands it is 0. [high]
- **`0x0002B4B1`** `uniform_dequant` (`sub_2B4B1`) — Midpoint reconstruction of a uniform quantiser: (2i − N + 1)·step / N for index i of N levels. [high]
- **`0x0002B593`** `mbe_params_copy` (`sub_2B593`) — Copies a parameter set (type, tone index, L, voicing, f0, pulse position and 56 amplitudes) but leaves the flag pointer and block exponent of the destination untouched. [high]
