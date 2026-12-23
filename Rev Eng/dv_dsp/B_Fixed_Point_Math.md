# DV DSP vocoder: fixed-point math, vector and bitstream library

This is the bottom layer of the vocoder library: scalar block-floating-point arithmetic, log2/pow2/sqrt/cos approximations, 16- and 32-bit vector kernels, and bit packing. Nothing here touches hardware or global RAM. Everything works on pointers and registers supplied by the caller.

Two scalar conventions are used throughout. A "float" is a Q15 mantissa in one register plus a separate exponent, value = mant x 2^exp. A "block" is a vector of Q15 mantissas sharing one exponent word.

## How it works

- Exponents are explicit. Functions named `f...` take mantissa/exponent pairs (`AR0`,`T0`) and (`AR1`,`T1`), return the mantissa in `T0` and store the new exponent through a pointer.
- `log2_l` returns Q16. The exponent from the `MANT/NEXP` instruction is the integer part and a fourth-order polynomial (table `0x18C84`) gives the fraction. `log2_q` rounds this to 16 bits with a caller-selected binary point. The vocoder calls it with `AR0` = 5 on harmonic energies, so 1024 is one doubling of the energy and 2048 one doubling of the amplitude (log2 amplitude in Q11).
- `pow2_l` is the inverse, using polynomial `0x18C90`. Its linear coefficient 22713/32768 is ln 2.
- `fsqrt` halves the exponent and evaluates a quadratic (table `0x18C9C`: -0.1995, 0.8851, 0.3144). For odd exponents it multiplies by 0.7071 (fourth entry).
- `cos` always comes from the 512-entry table at `0x18CB4`. This was checked numerically against `32767*cos(2*pi*k/512)`: the largest error is 1.5 LSB. The FFT, the DCTs and the pitch-cycle builder share this table.
- `prng_next` is the 16-bit LCG `x = 173x + 13849`. The noise synthesiser and the FEC whitening sequence both use it.

### Reading the lifted C

The first generation of the C55x pseudocode had a few systematic artefacts that matter for this whole range. The generated files are being corrected, so some of these may no longer appear. All `B_` documents were written from the assembly with the right-hand meaning applied:

| Lifted text | Real meaning |
|---|---|
| `IER0`, `IFR0`, `ST0_55`, `ST1`, `AC0L`, `dword_A0`, `g_dv_dsp_ver_1` as plain operands | Stack slots `sp[n]` (direct addressing), not registers. The version-string xrefs in `sub_223F0` and `sub_2839E` are therefore spurious |
| `*(ARn+T1)`, `-T1`, `(T1)`, `+ARn`, `-ARn`, `+T0B`, `-T0B` | Short offsets [1], [2], [3], [4], [5], [6], [7] (ARMS=1) |
| `if (cond) /* next instruction */` from `xccpart` or a paired xcc (opcodes 9E/9F, 309 cases in this range) | Predicates the instruction just before it. Only an unpaired `xcc` (opcode 96, 7 cases) predicates the next one |
| `MANT(...)` | Also writes the exponent into a T register, which the lifter drops |
| `parity(...)` | Population count in T0, with parity only in TC1 |

## Key data

| Address (byte) | Meaning | Evidence |
|---|---|---|
| `0x18C84` | log2 polynomial | used by `log2_l` |
| `0x18C90` | 2^x polynomial | used by `pow2_l`; contains ln 2 |
| `0x18C9C` | sqrt quadratic plus 0.7071 | `fsqrt`, `band_noise_gain`, `magnitudes_from_power` |
| `0x18CB4` | 512-point cosine, Q15, one full cycle | compared with the formula |
| `0x196E6` | 12 parity rows of the (24,12) code | `gf2_matmul` caller |

## Interfaces

Called from every other vocoder subsystem (`B_Encoder_Analysis.md`, `B_Quantiser_And_Params.md`, `B_Decoder_Synthesis.md`, `B_FEC.md`, `B_Tone_Frames.md`) and from the lower half of the library (range below `0x213DB`). The bitstream object is a single 32-bit pointer that `bits_pack`/`bits_unpack` advance. Bits are stored one per 16-bit word at this level, so no bit position is needed.

## Open questions

- Several helpers have no callers (`fmul`, `fix_trunc`, `fsqrt_q`, `lfrac`, `atan2_q`, `cos_q`, `vec_shr`, `words_to_bits`, `bits_to_words`, `bits_pack_l`). They look like unused library members that were linked in as part of a larger object file.

## Functions

- **`0x00023F6F`** `fsub` (`sub_23F6F`) — Subtracts two mantissa/exponent numbers, computing AR0·2^AR1 − T0·2^T1. It aligns the smaller operand, renormalises the difference and stores the new exponent at `*AR2`. [high]
- **`0x00023FE0`** `fmul` (`sub_23FE0`) — Multiplies two mantissa/exponent numbers with FRCT set, renormalises the product and stores the summed exponent through the pointer. No static caller exists. [high]
- **`0x0002400E`** `ldiv_trunc` (`sub_2400E`) — Divides the 32-bit value in AC0 by the 16-bit T0 with the SUBC step loop and truncates towards zero. The period-to-frequency conversion in the pitch dequantiser uses it. [high]
- **`0x00024034`** `fix_trunc` (`sub_24034`) — Converts a mantissa/exponent pair to an integer, leaving the integer part in the high word and truncating towards zero for negative values. No static caller. [high]
- **`0x00024059`** `fsqrt` (`sub_24059`) — Block-floating square root of AC0 with the exponent held at `*AR0`. It normalises, evaluates the quadratic at `0x18C9C`, multiplies by 0.7071 when the exponent is odd and writes back half the exponent. [high]
- **`0x0002408C`** `fsqrt_q` (`sub_2408C`) — Wrapper that calls `fsqrt` with a local exponent T0, shifts the result by `new_exp - T1`, and rounds to a 16-bit Q-format value in T0. No static caller. [high]
- **`0x000240A9`** `prng_next` (`sub_240A9`) — Advances the 16-bit generator x = 173·x + 13849 stored at `*AR0` and returns the new value in T0. The decoder initialiser uses it to fill the 84-sample noise history. [high]
- **`0x000240B8`** `lfrac` (`sub_240B8`) — Returns the fractional part of 32-bit AC0 with T0 integer bits by truncating the integer part toward zero (shift `T0 - 15`, adding 1 if negative), subtracting it back and shifting left by T0. No static caller. [high]
- **`0x000240D0`** `log2_l` (`sub_240D0`) — Base-2 logarithm of a mantissa/exponent number, Q15 mantissa in T0 and exponent in T1. The normalisation count supplies the integer part and the polynomial at `0x18C84` the fraction. The result is Q16. [high]
- **`0x0002410F`** `log2_q` (`sub_2410F`) — Calls `log2_l` and rounds the Q16 result to a 16-bit value with AR0 integer bits, so AR0 = 5 gives Q10. Applied to an energy, this is the vocoder's log-amplitude format (log2 amplitude in Q11). [high]
- **`0x00024126`** `floor_q` (`sub_24126`) — Rounds a Q-format value down to an integer by an arithmetic shift right of the fraction bits. [high]
- **`0x00024134`** `ceil_q` (`sub_24134`) — Rounds a Q-format value up to an integer. It adds the all-ones fraction before shifting so any non-zero fraction carries. [high]
- **`0x00024152`** `fdiv` (`sub_24152`) — Mantissa/exponent division (AC0·2^T0)/(T1·2^AR0). It pre-shifts the numerator so the 16 SUBC steps cannot overflow, restores the sign, normalises the quotient, returns it in T0 and stores the exponent at `*AR1` (0 when the quotient is 0). This is the most widely called arithmetic helper in the vocoder. [high]
- **`0x000241A1`** `fcmp_gt` (`sub_241A1`) — Returns 1 when T0·2^T1 is greater than AR0·2^AR1, comparing signs and exponents first and mantissas only when the exponents match. [high]
- **`0x000241D2`** `fadd` (`sub_241D2`) — Adds two mantissa/exponent numbers, aligning to the larger exponent, then normalises the sum and writes the exponent to `*AR2`. [high]
- **`0x00024241`** `atan_q` (`sub_24241`) — Arctangent of a mantissa/exponent argument. It reduces the range at tan 22.5° (`0x6A0A * 2^-1`) and tan 67.5° (`0x4D41 * 2^2`) with `fdiv`, evaluates an odd polynomial, adds back multiples of 0x6488 (π/4 in Q15) and restores the sign. [high]
- **`0x000243B8`** `atan2_q` (`sub_243B8`) — Four-quadrant arctangent. Handles zero axes directly (`0`, `±π/2`, `+π`), otherwise divides with `fdiv`, calls `atan_q` and corrects by ±π from the quadrant signs. No static caller. [high]
- **`0x00024488`** `pow2_l` (`sub_24488`) — Computes 2^x for a Q16 argument in AC0. The fraction goes through the polynomial at `0x18C90`, the 32-bit mantissa (0.5..1) is returned in AC0 and the integer part + 1 (the exponent) is stored at `*AR0`. [high]
- **`0x000244D7`** `pow2_q` (`sub_244D7`) — 16-bit front end to `pow2_l`. T1 gives the number of integer bits of the argument and AR0 the wanted output exponent, and the result is rounded into T0. [high]
- **`0x000244FA`** `ldiv_sat` (`sub_244FA`) — Signed 32/16 division that returns 0 when the magnitude of the numerator is below the divisor and ±0x7FFF when the quotient would not fit in 16 bits. [high]
- **`0x00024538`** `ldiv16` (`sub_24538`) — Signed AC0/T0 division leaving a 16-bit quotient in the low half of AC0. It is used for means and for index ratios such as bin/(harmonic+½) in the tone code. [high]
- **`0x0002455E`** `cos_q` (`sub_2455E`) — Cosine of an angle given in Q15 cycles. It takes the absolute value, indexes the 512-entry table and interpolates linearly between neighbours. No static caller. [high]
- **`0x00024585`** `fcmp_lt` (`sub_24585`) — Returns 1 when the first mantissa/exponent number is below the second, the mirror image of `fcmp_gt`. [high]
- **`0x00024618`** `vec_scale_l` (`sub_24618`) — Multiplies a vector of 32-bit values by a 16-bit Q15 factor using a split high/low product, writing 32-bit results. [high]
- **`0x00024641`** `vec_add_bfp_l` (`sub_24641`) — Adds two 32-bit vectors that carry different block exponents, shifting each to the common exponent before the sum. [high]
- **`0x00025629`** `one_minus_ratio` (`sub_25629`) — Computes 1 − num/den as Q15 from two mantissa/exponent numbers with `fdiv`. It clamps the result at zero when the numerator exceeds the denominator. [high]
- **`0x00025A08`** `fft_bit_reverse` (`sub_25A08`) — Performs the in-place bit-reversal permutation of a complex buffer from precomputed swap lists: `0x1938A` for the 32-point and `0x193BC` for the 128-point transform. [high]
- **`0x00025A46`** `fft_first_stage_scaled` (`sub_25A46`) — First radix-2 butterfly stage with trivial twiddles, scaling the outputs by 2^T1 to leave headroom (the caller passes −1 or −2, so they are halved or quartered). [high]
- **`0x00025A88`** `fft_first_stage` (`sub_25A88`) — Unscaled version of the first radix-2 stage, chosen when the block already has a spare guard bit. [high]
- **`0x00025AB1`** `rfft_apply_split_twiddles` (`sub_25AB1`) — Multiplies the odd part of the real-FFT split by the table cosine/sine twiddles, stepping through `0x18CB4` with a stride set by the transform length. It then adds the product to the even part and subtracts it, and writes the finished bins k (upwards from AR0) and N−k (downwards from AR1), shifted by AR2 (the only caller passes −1, so they are halved). Contains two hidden parallel double instructions (`0x00025AD6` and `0x00025AFF`). [high]
- **`0x00025B0D`** `rfft_split_forward` (`sub_25B0D`) — Even/odd separation of bins k and N−k for the forward direction (halved by `T1 = -1`). `rfft_split` selects it when its direction argument is 0, which is what `rfft` passes. [high]
- **`0x00025B52`** `rfft_split_inverse` (`sub_25B52`) — Even/odd combination of bins k and N−k for the inverse direction (direction argument 1, passed by `irfft`), the same butterfly as the previous routine with the opposite sign pattern. [high]
- **`0x00025B96`** `cfft_bfp` (`sub_25B96`) — Complex block-floating-point radix-2 FFT of 2^T points. It runs bit reversal and the first stage, then twiddle stages that test the block peak and shift only when a guard bit is needed. It returns the accumulated exponent. [high]
- **`0x00025D22`** `irfft` (`sub_25D22`) — Inverse real FFT: spectral recombination followed by the complex FFT of half length, returning the updated block exponent in T0. The noise synthesiser and the pitch-cycle builder both use it. [high]
- **`0x00025D49`** `rfft` (`sub_25D49`) — Forward real FFT: a half-length complex FFT followed by the real/complex split, returning the block exponent in T0. [high]
- **`0x00025D72`** `rfft_split` (`sub_25D72`) — Shared pre/post stage of the real transforms. It handles bin 0/Nyquist, picks the forward or inverse split kernel, applies the twiddles and rescales. [high]
- **`0x0002816E`** `vec_norm_l` (`sub_2816E`) — Finds the common headroom (redundant sign bits) of a 32-bit vector by taking the largest absolute value and counting its redundant sign bits. It returns 0 for an all-zero block. [high]
- **`0x0002818E`** `vec_sqr_l` (`sub_2818E`) — Squares a complex 16-bit vector into 32-bit power values (re² + im² per element). It is used for spectra after each FFT. [high]
- **`0x000281B1`** `vec_shr` (`sub_281B1`) — Copies a 16-bit vector while shifting each element right by T1. No static caller. [high]
- **`0x000281D3`** `vec_norm` (`sub_281D3`) — Returns the common headroom of a 16-bit vector, i.e. how far the whole block can be shifted left without overflow. [high]
- **`0x000281F5`** `vec_shl` (`sub_281F5`) — Copies a 16-bit vector shifted left by T1. The inverse DCT uses it to double all but the first coefficient. [high]
- **`0x0002821D`** `vec_normalize` (`sub_2821D`) — Block-normalises a 16-bit vector: finds the headroom, shifts the vector and subtracts the shift from the exponent at `*AR2`. [high]
- **`0x0002824A`** `vec_argmax` (`sub_2824A`) — Scans a 16-bit vector and returns the index of the maximum in T0 with the maximum itself in AR1. [high]
- **`0x00028272`** `vec_max` (`sub_28272`) — Returns only the largest element of a 16-bit vector. [high]
- **`0x0002828E`** `vec_round_l2s` (`sub_2828E`) — Converts a 32-bit vector to 16 bits with rounding and saturation after a fixed shift. The decoder's last step uses it to write PCM. [high]
- **`0x000282AA`** `vec_normalize_l2s` (`sub_282AA`) — Normalises a 32-bit block to full scale, rounds it to 16-bit mantissas and updates the shared exponent. [high]
- **`0x000282CB`** `vec_argmax_l` (`sub_282CB`) — Index and value of the largest element of a 32-bit vector. [high]
- **`0x000282FB`** `vec_rescale_sat` (`sub_282FB`) — Moves a 16-bit block from exponent T1 to exponent AR2 with saturation on left shifts. [high]
- **`0x00028311`** `vec_rescale` (`sub_28311`) — Same exponent change as the preceding routine without saturation: each element is shifted by T1 − AR2. [high]
- **`0x00028327`** `vec_sum` (`sub_28327`) — Sums a 16-bit vector into a 32-bit accumulator. [high]
- **`0x00028338`** `vec_scale` (`sub_28338`) — Multiplies a 16-bit vector by a Q15 factor and stores the high halves. [high]
- **`0x0002835D`** `vec_scale_exp` (`sub_2835D`) — Multiplies a 16-bit vector by T1 and moves it from exponent AR2 to AR3 (`T2 = AR2 - AR3`) in a single-repeat loop using the hidden parallel store at `0x00028377`. The noise synthesiser uses it to impose the band gain. [high]
- **`0x00028383`** `vec_mean` (`sub_28383`) — Arithmetic mean of a 16-bit vector: a repeat-loop sum followed by `ldiv_trunc` by the length. [high]
- **`0x00029D3B`** `vec_sum_satnorm_l` (`sub_29D3B`) — Sums a 32-bit vector in two passes. The first pass adds elements shifted right by 7 and compares with `(0x7FFFFFFF - 0x7F * n) >> 7` to see whether a full-precision sum fits in 32 bits. If it does, the vector is summed again unshifted. The result is normalised and the exponent at `*AR1` corrected. [high]
- **`0x0002A629`** `vec_sum_norm_l` (`sub_2A629`) — Sums a 32-bit vector after shifting every element right by ceil(log2 n), chosen from a compare ladder on the length up to 256. It then normalises the sum and updates the block exponent at `*AR1`. [high]
- **`0x0002A6B1`** `vec_dot_norm` (`sub_2A6B1`) — Dot product of two 16-bit vectors, with each product pre-shifted by ceil(log2 n) − 1 so the sum cannot overflow. It returns a normalised mantissa and writes the exponent to `*AR0`. With both pointers equal it is an energy measurement. [high]
- **`0x0002A734`** `bits_unpack` (`sub_2A734`) — Expands the low T1 bits of a 16-bit word into one bit per output word, MSB first, and advances the pointer. [high]
- **`0x0002A751`** `words_to_bits` (`sub_2A751`) — Applies `bits_unpack` to consecutive packed 16-bit words until the requested bit count is produced. No static caller. [high]
- **`0x0002A796`** `bits_unpack_l` (`sub_2A796`) — Expands up to 32 bits of AC0 into one bit per word, MSB first. The FEC encoder uses it for each 24-bit codeword. [high]
- **`0x0002A7B2`** `bits_pack` (`sub_2A7B2`) — Collects T0 one-bit words, MSB first, into a 16-bit integer. [high]
- **`0x0002A7C7`** `bits_to_words` (`sub_2A7C7`) — Packs a long bit-per-word array back into 16-bit words, the inverse of `words_to_bits`. No static caller. [high]
- **`0x0002A823`** `bits_pack_l` (`sub_2A823`) — 32-bit version of `bits_pack`. It shifts bits into AC0 MSB first. No static caller. [high]
- **`0x0002B49E`** `udiv_n` (`sub_2B49E`) — Unsigned division producing exactly T1 quotient bits with SUBC. The bit allocator and the scalar quantiser use it. [high]
- **`0x0002B538`** `gf2_matmul` (`sub_2B538`) — Multiplies a 12-bit information word by a binary matrix: for each row it ANDs, counts ones and shifts the parity bit into `AC0`, then shifts the original information word left by the row count and ORs it into `AC0` on return via the parallel partner at `0x0002B564`. With the rows at `0x196E6` it produces the full 24-bit (24,12) codeword. [high]
- **`0x0002B564`** `gf2_matmul_ret_or_info` (`sub_2B564`) — Two-byte `|| or AC1, AC0` parallel partner of the `ret` at `0x0002B562` ending `gf2_matmul` (`0x0002B538`), combining the shifted information bits (`AC1 << AR2`) with the computed check bits (`AC0`) into the returned codeword; IDA ended `sub_2B538` at `ret` and split this tail off. [high]
- **`0x0002B5C0`** `vec_fill` (`sub_2B5C0`) — Stores T0 into T1 consecutive words from AR0, doing nothing for a non-positive count. [high]
- **`0x0002B5D4`** `vec_copy` (`sub_2B5D4`) — Copies T0 words from AR1 to AR0 with a single-repeat loop. [high]
- **`0x0002B5E8`** `bitstream_get` (`sub_2B5E8`) — Reads the next T0 bits from a bit-per-word stream object, MSB first, advances the stored pointer and returns the value in T0. [high]
- **`0x0002B60B`** `bitstream_put` (`sub_2B60B`) — Appends the low T0 bits of T1 to the stream object, MSB first, one bit per word. [high]
- **`0x0002B624`** `popcount_n` (`sub_2B624`) — Counts the ones in the low T0 bits of AC0. The parity (used for the code's overall check bit) is bit 0 of the result and is also left in TC1. IDA/lifter names of the form "parity" understate it, because error counting and voiced-band counting use the full count. [high]
- **`0x0002B62F`** `bitstream_init` (`sub_2B62F`) — Stores the buffer pointer XAR1 into the stream object at AR0. That pointer is the whole object. [high]
