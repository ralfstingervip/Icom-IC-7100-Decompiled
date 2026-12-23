# Receive IF: noise blanker, channel filter, notch and AGC

This subsystem takes the digitised receive IF and prepares it for the demodulators. It blanks impulse noise, reduces the sample rate, removes a carrier with the manual notch, cuts the wanted channel with a steep filter, and holds the level constant with two AGC loops. It also produces the S-meter value and the equalised audio after the demodulator.

For the user it implements the noise blanker, twin PBT and filter widths, manual notch, AGC time constant, RF gain and the receive tone controls. The final function, `rx_chain`, calls all stages in order and is the receive half of each audio frame.

## How it works

```mermaid
flowchart LR
  IN[IF 96 kHz, 8 samples] --> SC[scale + fade-in]
  SC --> AAGC[analog AGC control] --> DAC[DAC output]
  SC --> NB[noise blanker] --> DEC[decimate to 48 kHz]
  DEC --> N[manual notch] --> CH[channel filter] --> AGC[digital AGC]
  AGC --> D[demodulator] --> NR[noise reduction / auto notch] --> EQ[tone control] --> OUT[audio 12 kHz to 96 kHz]
  AGC --> SM[S-meter]
```

### Frequencies

The input is sampled at 96 kHz. The decimation filter is a high-pass that passes above 26 kHz (-6 dB at 25.8 kHz, -60 dB at 22 kHz). Taking every second sample then folds 36 kHz to 12 kHz. This fits the known 36 kHz third IF of the IC-7100, and it means that the whole IF processing runs at 48 kHz with the channel centred on 12 kHz. Multiplying by `1, 0, -1, 0` and `0, 1, 0, -1` moves the signal to zero frequency without a real multiplier.

### Channel filters

The coefficients are not stored for each width. They are polynomials in the shift or edge position, so the DSP can move filters in small steps. Evaluating the tables gives these results at −6 dB:

| Command | Table index | Shape | Width |
|---|---|---|---|
| 0x21 | 1 to 10 | 12 biquads (8 for 1 and 2 with b10 = 0) | index × 50 Hz (57 to 534 Hz measured), shift ≈ 5 Hz per step |
| 0x21 | 11 to 23 | 5 biquads fixed | 8.0 kHz (FM 7k) |
| 0x21 | 24 to 29 | 5 biquads fixed | 11.0 kHz (FM 10k) |
| 0x21 | 30 and up | 5 biquads fixed | 17.3 kHz (FM 15k) |
| 0x20, b23 = 0 | two edges, upper − lower step ≤ 4 | 7 + 7 biquads | up to about 3.75 kHz, each edge moves 25 Hz per step |
| 0x20, b23 = 0 | two edges, upper − lower step > 4 | 4 + 4 biquads | wider than that, same step |
| 0x20, b23 = 1 | two edges | 6 + 6 biquads and 2 centre biquads | same edges, but rounder: the centre band-pass limits the −6 dB width to about 2.4 kHz |

For command 0x20 the lower edge is `8412 Hz + 25 Hz × (field − 180)` and the upper edge `12066 Hz + 25 Hz × field` on the 48 kHz scale (carrier at 12000 Hz). Because both edges move independently, this one filter gives passband shift and variable bandwidth. These −6 dB values are for b23 = 0 (SHARP). With b23 = 1 (SOFT) a second set of polynomials is used and two band-pass sections follow the centre of the pass band; the Main CPU (`filter_shape_key` 0xFFF2381A, CI-V `16 56`) confirms `0 = SHARP` and `1 = SOFT` for both command 0x20 bit 23 and command 0x21 bit 10. If the two edges cross, the gain is set to 0. Bit 22 (or bit 9 of command 0x21) inverts the sign of the odd coefficients, which mirrors the filter to the other side of the carrier for the opposite sideband; the 4 + 4 form ignores bit 22.

The parentheses "FM 7k, 10k, 15k" are the user names of the filters in the radio, matched by width.

### Manual notch

Three biquads; the coefficients are polynomials in `f = 1020 ± offset` (offset 0..1020, about 5 Hz per step, computed from the coefficient table). Three width tables exist; the gains are 0.941, 0.908 and 0.871, so width 2 is the broadest.

### Noise blanker

It compares each 96 kHz sample with a running average of the magnitude. If the sample exceeds `average × threshold` it is multiplied by the depth factor. Threshold = 2 + (255 − level)·4/255. The averaging constant is 10^(−1 − n·0.0117), a time of 0.1 ms to 100 ms. The depth table runs from 0.56 (−5 dB) in steps of 6 dB to 0.002 (−54 dB), and the last entry is 0.

### AGC

Two loops work together:

1. **Analog AGC** measures the wideband power before the channel filter and sends a control voltage to the analog IF amplifier through a DAC (`0.32 − 1.94·x`, x limited to 0.63). It protects the A/D converter. The RF gain knob adds a minimum value to x. A 13-point table converts the DAC value back to dB, 30 samples delayed, so that the digital side can compensate the gain change.
2. **Digital AGC** measures the power after the channel filter and sets the gain to `(10^(−30·x))² · c`, where c compensates the analog stage. It is a feedback loop: it measures the signal after the gain. Attack is limited in slope. After a hang time of 480 ticks (40 ms; none in CW) the gain recovers with the selected time constant. The signal is delayed by 24 samples (0.5 ms), so the gain is already reduced when a strong signal arrives.

Release constants from the table at 0x11821E20 (per 12 kHz tick; exponential part, then linear part):

| Index | exp. | time constant | linear | Index | exp. | time constant | linear |
|---|---|---|---|---|---|---|---|
| 0 | 4.1e-4 | 0.20 s | 1.5e-5 | 8 | 1.6e-5 | 5.2 s | 5.8e-7 |
| 1 | 2.0e-4 | 0.42 s | 7.3e-6 | 9 | 1.4e-5 | 6.0 s | 4.9e-7 |
| 2 | 1.4e-4 | 0.60 s | 4.9e-6 | 10 | 1.0e-5 | 8.3 s | 3.6e-7 |
| 3 | 8.1e-5 | 1.0 s | 2.9e-6 | 11 | 8.1e-6 | 10 s | 2.9e-7 |
| 4 | 5.1e-5 | 1.6 s | 1.8e-6 | 12 | 6.8e-6 | 12 s | 2.4e-7 |
| 5 | 3.4e-5 | 2.5 s | 1.2e-6 | 13 | 5.8e-6 | 14 s | 2.1e-7 |
| 6 | 2.5e-5 | 3.3 s | 9.1e-7 | 14 | 5.1e-6 | 16 s | 1.8e-7 |
| 7 | 2.0e-5 | 4.2 s | 7.3e-7 | 15 | 4.1e-6 | 20 s | 1.5e-7 |

The S-meter is the AGC control value averaged over 9 ticks and scaled to 0..1023. 

When flag 8 of command 0x00 is clear, both control values are held at 0: this is AGC off, with only RF gain active. Flag 5 is a separate measurement mode used during band-scope sweeps (`../main_cpu/M03_if_dsp_link.md`, `0x8F9`): the analog gain is fixed (x = 0.2), the audio is silent, and the S-meter value is computed from the logarithm of the signal level.

### Tone control

`rx_audio_eq` runs once per 12 kHz tick with two biquads (bass and treble shelf). Eleven settings per band are precomputed; index 5 is flat. If flag 3 of command 0x01 is set, the two biquads of command 0x4F are used instead: a high-pass (table 0x11820CD0) and a low-pass (table 0x11820E60). Both are second-order Butterworth filters with 24 cut-offs in 100 Hz steps, 100-2400 Hz; index 0 is through. They are the settings "RX HPF/LPF", which the Main CPU uses in SSB, AM, FM, DV, CW and RTTY as long as bass and treble are flat.

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| 0x11816F10 | channel filter object; descriptor at 0x11817018 (coefficients), 0x1181701C (gain), 0x11817020 (sections) | filter designers |
| 0x11817AE0 | manual notch filter object; descriptor at 0x11817C0C | `manual_notch_design` |
| 0x11817B08 / 0x11817B30 | IIR and FIR decimation filter objects | `if_decimate` |
| 0x11817C38 | noise blanker averaging pair (1−a, a) | `nb_params_apply` |
| 0x11817C40 | noise blanker averaging table, 256 floats, built at start-up | `nb_average_table_init` |
| 0x118229C8 | noise blanker depth, 10 floats | decoded |
| 0x1181D4B0..0x1181F9D0 | polynomial tables of the fixed filters | `if_filter_design_fixed` |
| 0x118212A8, 0x11822F08 | three FM filters and gains (0.150, 0.0176, 0.0039) | decoded |
| 0x11821B88, 0x11821C30, 0x11821CD8 (b23 = 1); 0x11821990, 0x11821A38, 0x11821AE0 and 0x11822228, 0x11822268, 0x118222A8 (b23 = 0) | polynomial tables of the two-edge filter | decoded |
| 0x11821E20 | AGC release constants, 16 pairs | decoded |
| 0x118225A0 | analog gain curve, 13 points | decoded |
| 0x11816EA0 | AGC look-ahead delay, 24 samples | `agc_apply` |
| 0x1182D50A | blanking counter in ticks (48 = 4 ms) | command 0x00 b9 |
| 0x1182D50C / 0x1182D51C | hang counter / hang limit | `digital_agc_loop` |
| 0x1182D520, 0x1182D524 | RF gain floor for analog and digital loop | `rf_gain_agc_params` |
| 0x1182D560 / 0x1182D580 | control values of the analog / digital loop | AGC functions |
| 0x1182D6F8 | discriminator gain: 2 for the narrow FM filters, 1 for 15k | `if_filter_design_fixed` |

## Interfaces

* `rx_chain` is called by `audio_frame_process`; it calls the active demodulator through 0x1182D784 ([demodulators_noise_reduction.md](demodulators_noise_reduction.md)).
* Parameters come from commands 0x00, 0x01, 0x20-0x27, 0x40 and 0x4F ([host_command_link.md](host_command_link.md)).
* Output to the analog board: AGC DAC through frame offset +0x140.
* S-meter to the Main CPU in status words 0x10 and 0x80.

## Open questions

* The analog gain element behind the DAC and the unit of the 13-point curve (taken as log10 of the gain) are inferred.
* Index 0 of the fixed filter table has zero coefficients in both edge tables and seems unused.

## Functions

- **`0x1180DAC0`** `rx_chain` (`sub_1180DAC0`) — Complete receive processing of one frame: scales 8 input samples, fades in after switching, updates the AGC DAC, then noise blanker, decimation, notch, channel filter, AGC, CW tuning, demodulator, voice squelch, NR or auto notch and tone control; mode 0x0F bypasses all IF stages. [high]
- **`0x1180B804`** `analog_agc_control` (`sub_1180B804`) — Computes the control voltage for the analog IF amplifier: wideband power detector with separate attack and release, integrator with threshold 0.008, RF gain floor, fixed value 0.2 in measurement mode (flag 5), and output 0.32 − 1.94·x smoothed into 8 DAC samples. [high]
- **`0x1180B718`** `analog_agc_gain_compensation` (`sub_1180B718`) — Delays the DAC value by 30 ticks, looks up the matching analog gain in the 13-point table with interpolation, and stores 10^value in 0x1182D514 for the digital AGC. [high]
- **`0x1180C230`** `digital_agc_loop` (`sub_1180C230`) — Digital AGC: power detector over 4 samples, limited attack, hang counter, release with the selected constants (fast mode uses fixed 0.003/0.03), RF gain floor, S-meter update every 9 ticks; returns the new gain including the analog compensation. [high]
- **`0x1180C6D8`** `agc_apply` (`sub_1180C6D8`) — Multiplies 4 IF samples, delayed by 24 samples, with the AGC gain (interpolated over the block) times the IF gain of command 0x27 (output also × 0.945), while the undelayed product feeds the level detector; in measurement mode (flag 5) it outputs silence and drives the S-meter from a logarithmic detector. The Ghidra C mis-orders the pipelined loads and shows a squared gain; the corrected C is in `pseudocode_fixes/if_dsp/1180C6D8.c`. [high]
- **`0x1180C1B4`** `set_smeter` (`sub_1180C1B4`) — Limits a value to 0..1023 and writes it to the S-meter field (bits 16-25) of the 0x10 and 0x80 status words; stand-alone copy. [high]
- **`0x1180C208`** `agc_gain_from_control` (`sub_1180C208`) — Returns 10^(−30·x), the law that turns the digital AGC control value into a gain factor (used twice in the loop); stand-alone copy. [high]
- **`0x11811604`** `agc_init` (`sub_11811604`) — Sets start values of the AGC: release constants of index 2, hang counter 100, 0x1182D510 = 200, digital floor 0 and analog floor 0.84 (lowest RF gain) until the first command arrives. [high]
- **`0x11806628`** `rf_gain_agc_params` (`sub_11806628`) — Converts command 0x23: RF gain byte to the floors of both loops (x = (255−n)/256, digital 0.1x, analog 0.65(x − 0.21) clamped at 0), a scale 3200·10^((n−170)/170) with its reciprocal, and the release pair from the time constant table. [high]
- **`0x1180BBB0`** `noise_blanker` (`sub_1180BBB0`) — Blanks impulses in 8 samples: running average of the magnitude, comparison with average × threshold, and attenuation by the depth factor; passes the block through when flag 14 is off. Stand-alone copy of code inlined in `rx_chain`. [high]
- **`0x1180BE56`** `noise_blanker_bypass_part` (`sub_1180BE56`) — Not a separate function: the copy loop of `noise_blanker` for the switched-off case. [high]
- **`0x118064A0`** `nb_params_apply` (`sub_118064A0`) — Recomputes threshold, averaging constant and 4-bit depth of the noise blanker from the stored command word 0x24, each only if its field changed; out-of-line copy of code in `cmd_24_noise_blanker`. [high]
- **`0x11811BA8`** `nb_average_table_init` (`sub_11811BA8`) — Fills the 256-entry averaging table with 10^(−1 − n·0.01171875) at start-up. [high]
- **`0x1180BE6C`** `if_decimate` (`sub_1180BE6C`) — Filters 8 samples at 96 kHz with a 26 kHz high-pass and keeps every second one, which places the 36 kHz IF at 12 kHz; uses a 4-biquad IIR, or a 27-tap linear-phase FIR in the wide-band FM mode 0x0D. [high]
- **`0x1180C040`** `manual_notch_filter` (`sub_1180C040`) — Runs 4 samples through the notch filter when the manual notch is on and the automatic notch is off, otherwise copies them. [high]
- **`0x11803F30`** `manual_notch_design` (`sub_11803F30`) — Calculates the three notch biquads for command 0x25: evaluates cubic polynomials in the notch position from one of three width tables, sets the gain and loads the filter. [high]
- **`0x1180C0F8`** `if_channel_filter` (`sub_1180C0F8`) — Runs 4 samples through the main channel filter, with input scaled by 0.1 and output by 10 to keep head room in the cascade. [high]
- **`0x1180B474`** `if_channel_filter_clear` (`sub_1180B474`) — Zeroes the state memory of the channel filter object at 0x11816F10. [high]
- **`0x11807338`** `if_filter_design_fixed` (`sub_11807338`) — Designs the channel filter for command 0x21: for index 1-10 interpolates 50 to 500 Hz filters at the requested shift, from linear tables for shifts up to 350 and partly quadratic tables above; for index 11 and up loads one of three FM filters and sets the discriminator gain. [high]
- **`0x11807F8C`** `if_filter_design_twin_pbt` (`sub_11807F8C`) — Designs the channel filter for command 0x20 from two independent edges: evaluates polynomials for a lower and an upper edge cascade (b23 = 1: 6 + 6 quadratic biquads and 2 cubic centre biquads; b23 = 0: 7 + 7 quadratic, or 4 + 4 cubic for wide filters), computes the gain polynomial, mirrors the filter for the other sideband (not in the 4 + 4 form), mutes it when the edges cross, and loads it with cleared state. [high]
- **`0x1180D994`** `rx_audio_eq` (`sub_1180D994`) — Applies receive bass and treble to one 12 kHz audio sample; redesigns the two biquads when the RX nibbles of command 0x40 change (clearing the second biquad state if its +8 word exceeds +100), or uses a separate filter object (+0x28) loaded with the high-pass and low-pass of command 0x4F when selected by flag 3 of command 0x01. [high]
- **`0x1180D86C`** `rx_hpf_lpf_design` (`sub_1180D86C`) — Loads the RX HPF/LPF: one high-pass biquad (0x11820CD0, gains 0x11821F18, double zero at 0 Hz) and one low-pass biquad (0x11820E60, gains 0x11821F80, double zero at 6 kHz) from tables of 25 steps of 100 Hz; index 0 or above 24 is through. [high]
- **`0x1180B534`** `tone_eq_design_96k` (`sub_1180B534`) — Loads the receive tone control: picks one of 11 bass and one of 11 treble biquads calculated for 96 kHz; an index above 10 is treated as 5 (flat). [high]
- **`0x1180B664`** `rx_tone_eq_external_audio` (`sub_1180B664`) — Tone control for the bypass mode 0x0F: reloads the 96 kHz bass and treble biquads when the RX nibbles of command 0x40 change, clears the second biquad state if its +8 word exceeds +100, and filters one input sample; `rx_chain` calls it for each of the 8 samples. [high]
