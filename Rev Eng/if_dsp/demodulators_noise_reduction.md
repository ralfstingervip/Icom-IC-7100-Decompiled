# Demodulators, noise reduction and signal detectors

This subsystem turns the levelled 12 kHz IF into audio. There is one demodulator for SSB, CW and RTTY, one for AM, and one for all FM types and DV. Behind them come the adaptive noise reduction and automatic notch, the RTTY twin-peak filter, the detector for voice squelch, and the measurement of the CW tuning error.

A mode change does not switch demodulators directly. Command 0x22 installs the new function pointer behind a 5 ms mute, so there is no click.

## How it works

### Selection

| Mode code | Demodulator | Detector hook |
|---|---|---|
| 0, 1 (SSB), 2, 3 (CW) | `product_detector` | `detector_passthrough` |
| 4, 5 (RTTY) | `product_detector` | `rtty_twin_peak_filter` |
| 0x0A (AM) | `am_demod` | `detector_passthrough` |
| 0x0B, 0x0C, 0x0D (FM), 0x10 (DV) | `fm_demod` | `detector_passthrough` |
| 0x0F | `null_demod`, audio bypass | `detector_passthrough` |

Pointers: 0x1182D784 = function called now, 0x1182D6B4 = function after the mute, 0x1182D5A8 = hook.

### Product detector

Four 48 kHz samples are multiplied with the `1, 0, −1, 0` oscillator, low-pass filtered (−6 dB at 7.9 kHz) and reduced to one 12 kHz sample. The hook runs next, then a high-pass of 76 Hz. The channel filter in front has already selected the sideband.

### AM

I and Q mixers, a 9.6 kHz low-pass in each, magnitude `sqrt(I² + Q²)`, a 5.1 kHz low-pass and a 160 Hz high-pass that removes the carrier.

### FM and DV

1. A 15-tap Hilbert FIR makes the quadrature signal (the in-phase signal is its centre tap); `atan2` gives the phase; a second-order phase tracker follows it. The frequency is the phase difference of successive samples. All this runs at 48 kHz.
2. The raw discriminator signal goes to the DV DSP (frame +0x1A0, 24 bits, only a 12 Hz high-pass). The DV DSP needs it to decode GMSK.
3. Voice audio passes a de-emphasis filter with band limits 0.2 to 3 kHz and then a 300 Hz high-pass. When tone or DTCS reception is on (flags 17/18 of command 0x00), a softer high-pass is used.
4. A sub-audible copy passes one of 7 low-pass filters and leaves the DSP on the tone output (+0x160) for the Main CPU's tone decoder (RX610 A/D unit 2, `sub_FFF40970`).
5. In DV mode (0x10) the audio does not come from the discriminator but from the DV DSP (+0x40).
6. Noise squelch: a band-pass of 4 to 8.6 kHz isolates the noise above the voice band. The number of samples above 0.35 in 96 samples (2 ms), times 2.2, is reported as noise level. A smoothed value also limits the audio gain in the modes 0x0B (narrow FM, filter 2 or 3) and 0x0C (normal FM, filter 1; confirmed by Main CPU `dsp_mode_code` 0xFFF127C3).

Mode 0x0D is a separate path: I/Q low-pass filters of 10 kHz, conjugate-product discriminator with a cubic arctangent approximation, a 16-tap correction FIR, and output at 96 kHz without voice filters; Main CPU `dsp_mode_code` (0xFFF127C3) selects it for 9600 bps FM data.

Sub-audible filters (at 48 kHz, −6 dB):

| Filter | CTCSS index | Cut-off |
|---|---|---|
| 0 | 0-12 (67.0-100 Hz) | 132 Hz |
| 1 | 13-21 (103.5-136.5 Hz) | 180 Hz |
| 2 | 22-34 (141.3-179.9 Hz) | 240 Hz |
| 3 | 35-44 (183.5-218.1 Hz) | 288 Hz |
| 4 | 45-50 (225.7-254.1 Hz) | 336 Hz |
| 5 | DTCS (flag 17) | 12-360 Hz |
| 6 | 51-52 (1750 Hz) | 4.75 kHz |

### Noise reduction and automatic notch

Both use the same leaky LMS adaptive predictor at 12 kHz, with a fixed step (no normalisation to the signal power) and weights limited to ± the leakage factor. A single filter has 32 taps, the two filters in series have 23 taps each. It predicts the signal from its own past. Voice and tones are predictable, noise is not:

* **Noise reduction** outputs the prediction. Delay 8 samples (32 in CW), leakage 0.99995, step 0.16.
* **Auto notch** outputs the prediction error, so steady tones disappear. Delay 32, leakage 0.999995, step 0.05.
* **Both**: two filters in series.

| NR level | Share of the unprocessed signal | Step |
|---|---|---|
| 0-8 | 1, 0.75, 0.625, 0.5, 0.375, 0.25, 0.1875, 0.125, 0.0625 | 0.16 |
| 9-11 | 0 | 0.16 |
| 12-13 | 0 | 0.25 |
| 14-15 | 0 | 0.35 |

### CW tuning error

The I/Q discriminator gives the frequency offset in Hz (factor 7663 ≈ 48000/2π). The pitch of command 0x4E (300 + 5·n Hz) is subtracted. The result (±511 Hz) and a "signal present" bit go to the Main CPU in status word 0x70 for CW auto-tune (`../main_cpu/M03_if_dsp_link.md`).

### Voice squelch

The detector measures the zero-crossing rate of the audio, passes it through a 0.6-4.2 Hz band-pass (−6 dB, peak near 1.9 Hz; the syllable rate of speech) and compares its magnitude with a threshold with hysteresis (0.27 / 0.05). A slow exponential integrator (towards 1 with coefficient 0.0006, towards 0 with 0.00015 per tick) sets status bit 5 from 0.5 up. Noise has a constant rate and does not trigger it.

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| 0x1182D784, 0x1182D6B4, 0x1182D5A8 | demodulator, next demodulator, hook pointers | command 0x22 |
| 0x1182D78C | mute countdown, 60 ticks | `demod_mute_countdown` |
| 0x11818A08 / 0x11818A30 | product detector low-pass / high-pass | descriptors decoded |
| 0x118184D8, 0x11818500, 0x11818528, 0x11818550 | AM filters | descriptors decoded |
| 0x11818810..0x118189C8 | FM filters | descriptors decoded |
| 0x11818578 / 0x118185A0 | squelch noise band-pass, voice / wide-band | 4.0-8.6 / 4.7-9.1 kHz |
| 0x118224A8 | 15-tap Hilbert FIR (plus one unused 0) | decoded |
| 0x11821158, 0x11822CC0, 0x11822568 | sub-audible filter coefficients, gains, selection table | decoded |
| 0x11818040, 0x118180C0, 0x11818140 | LMS weights, history, delay line of the single filter | `nr_reset_single` |
| 0x118181C0..0x11818360 | double filter: weights NR 0x118181C0, notch 0x11818220; history NR 0x11818280, notch 0x118182E0; delay line NR 0x11818340 (8), notch 0x11818360 (32) | `nr_reset_dual` |
| 0x1182D74A / 0x1182D74C | NR mode (0 off, 1 single, 2 both) / output select (0xFF = NR) | `nr_anf_select` |
| 0x1182D764, 0x1182D768, 0x1182D770, 0x1182D774 | mix, step, leakage, delay | `nr_anf_select` |
| 0x1182DA28 | voice squelch integrator | `voice_squelch_detector` |

## Interfaces

* Called from `rx_chain` ([rx_if_agc_filters.md](rx_if_agc_filters.md)).
* To the DV DSP: discriminator signal. From the DV DSP: decoded voice.
* To the Main CPU: noise level (0x10 word), CW error (0x70), voice detect (0x00).

## Open questions

* None. Main CPU (`M03_if_dsp_link.md`, `M09_timers_tone_decoder_tx_request.md`) confirms that the RX610 decodes CTCSS/DTCS (and RTTY) from the tone output via A/D unit 2 (`sub_FFF40970`), and that mode `0x0C` is normal FM (filter 1) while `0x0B` is narrow FM (filter 2 or 3).

## Functions

- **`0x118094B4`** `product_detector` (`sub_118094B4`) — Demodulates SSB, CW and RTTY: scales by 0.7, clips at ±0.9 while the AGC is on, mixes four IF samples to audio with the fs/4 oscillator, low-pass, detector hook, high-pass; returns one 12 kHz sample. [high]
- **`0x118094A4`** `detector_passthrough` (`sub_118094A4`) — Default detector hook: returns the sample multiplied by 0.25. [high]
- **`0x118023CC`** `rtty_twin_peak_filter` (`sub_118023CC`) — RTTY detector hook: normalises the level over 8 samples and adds two narrow band-pass filters at 2125 and 2295 Hz (mark and space, about 156 Hz wide each); with bit 7 of command 0x41 clear it only scales by 0.275. [high]
- **`0x11802590`** `am_demod` (`sub_11802590`) — AM envelope detector: I and Q mixing, 9.6 kHz low-pass filters, magnitude × 0.9, 5.1 kHz low-pass, clamp to 0.2 while the AGC loop runs, DC removal at 160 Hz, output gain 1.634. [high]
- **`0x11802890`** `null_demod` (`sub_11802890`) — Demodulator for mode 0x0F: returns 0 because the audio arrives already demodulated. [high]
- **`0x11802B88`** `fm_demod` (`sub_11802B88`) — FM and DV demodulator: quadrature FIR with atan2 and phase tracking for narrow modes, or a conjugate-product discriminator at 96 kHz output for mode 0x0D; delivers voice audio with de-emphasis, the raw discriminator signal for the DV DSP, the sub-audible signal and the squelch noise level; in DV mode takes audio from the DV DSP. [high]
- **`0x118029EC`** `subaudible_filter` (`sub_118029EC`) — Filters the discriminator signal for the tone decoder: selects one of 7 filters by the CTCSS index of command 0x61 (filter 5 for DTCS), 3 biquads, output gain 6. [high]
- **`0x11804F70`** `demod_none` (`sub_11804F70`) — Start value of the demodulator pointer before the first mode command; returns silence. [high]
- **`0x11804FA4`** `demod_mute_countdown` (`sub_11804FA4`) — Temporary demodulator after a mode change: returns 0 for 60 ticks (5 ms) and then replaces the active pointer with the new demodulator. [high]
- **`0x11806DB0`** `demod_mute_start` (`sub_11806DB0`) — Installs `demod_mute_countdown` as active demodulator and loads its counter with 60; stand-alone copy of code in the mode command. [high]
- **`0x118068CC`** `nr_anf_select` (`sub_118068CC`) — Configures the adaptive filter from two flags (bit 0 noise reduction, bit 1 auto notch): clears histories and weights, sets step, leakage and delay for off, NR, notch or both, and applies the NR level. [high]
- **`0x118059F4`** `nr_level_apply` (`sub_118059F4`) — Translates the 4-bit NR level (0x11816044) to the share of unprocessed signal (1 down to 0) and to the LMS step size (base step from 0x1182D76C, raised to 0.25 for levels 12-13 and 0.35 for 14-15); out-of-line copy of code inlined in `nr_anf_select` and `cmd_4C_nr_level`. [high]
- **`0x11806790`** `nr_reset_single` (`sub_11806790`) — Clears history, weights and delay line of the single LMS filter and sets mode 1 with the NR leakage. [high]
- **`0x11806810`** `nr_reset_dual` (`sub_11806810`) — Clears all buffers of the two-stage LMS filter (notch followed by noise reduction) and sets mode 2. [high]
- **`0x1180D1D0`** `nr_anf_process` (`sub_1180D1D0`) — One step of the leaky LMS predictor: delays the input, computes prediction and error, updates the weights with leakage, and returns prediction (NR), error (notch) or the result of both stages; out-of-line copy of code in `rx_chain`. [high]
- **`0x1180CAB4`** `cw_tuning_error` (`sub_1180CAB4`) — Only in CW: I/Q discriminator at 48 kHz, low-pass, conversion to Hz, subtraction of the pitch, and update of status word 0x70 with the error and a level-dependent valid bit. [high]
- **`0x1180CF38`** `voice_squelch_detector` (`sub_1180CF38`) — Voice squelch (VSC) detector (enabled by cmd 0x01 bit 2, reported in status word 0x00 byte 1 bit 5, `M03_if_dsp_link.md`): measures the zero-crossing rate of the audio above a small threshold, band-pass filters it at the syllable rate, and sets or clears the voice-detected status bit with a slow integrator. [high]
