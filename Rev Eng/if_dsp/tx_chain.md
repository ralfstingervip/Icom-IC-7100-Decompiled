# Transmit chain, modulators and tone encoders

This subsystem builds the complete transmit signal. It takes audio from the microphone or the ACC/USB input, handles VOX, tone control, level control and speech compression, adds signalling tones (CTCSS, DTCS, DTMF, 1750 Hz), and modulates a 12 kHz carrier for SSB, CW, RTTY, AM, FM or DV. The result is interpolated so that the transmit IF leaves the DSP at 36 kHz on a 96 kHz stream.

The RF envelope is also shaped here. Attack and decay ramps for each mode prevent key clicks, and the CW rise time setting of the radio is applied in the CW modulator.

## How it works

```mermaid
flowchart LR
  M[mic / ACC 96 kHz] --> D[3.1 kHz low-pass, to 12 kHz] --> V[VOX detect] --> DL[VOX delay 0-200 ms] --> G[mic gain, mute]
  G --> T[bass/treble] --> HP[75 Hz high-pass] --> ALC --> L[limiter / pre-emphasis] --> E[+ CTCSS / DTCS]
  E --> U[12 to 48 kHz] --> MOD[modulator via 0x1182D6B0] --> I[48 to 96 kHz, 28.9 kHz high-pass] --> ENV[RF envelope] --> OUT[TX IF]
```

1. **Input**: both sources are filtered at 96 kHz (−6 dB at 3.1 kHz) and reduced to 12 kHz. The mic comes from frame +0x20 and ACC/USB from +0x00; both are added after their gains. Flag 1 mutes ACC/USB, flag 2 mutes the mic.
2. **VOX**: the peak of 96 ticks (8 ms) is smoothed (0.05/0.95) and compared with the VOX threshold. The speaker signal × 0.3 gives the anti-VOX decision. Both results are only reported to the Main CPU (status bits 5 and 4), which starts the transmission. A delay line of 2400 samples (200 ms) keeps the first syllable.
3. **Tones in place of voice**: 1750 Hz burst (flag 3) or DTMF (command 0x62).
4. **Fade-in**: the audio rises linearly over 60 ticks (5 ms) after transmit starts.
5. **ALC**: envelope with fast attack (0.2) and slow release (0.0003 per tick, 0.28 s); the gain moves between 0.034 and 1 (29 dB range).
6. **FM limiter**: 128-sample peak and RMS measurement limits the deviation. FM voice gets a pre-emphasis filter that rises to 3.2 kHz.
7. **Encoders**: CTCSS is a sine from a phase step table. DTCS sends the 23-bit Golay word, 89 ticks per bit (134.8 bit/s) with slew limiting. Flag 0 sends 134.4 Hz, the DTCS turn-off code.
8. **Modulator** at 48 kHz with a carrier `1, 0, −1, 0` (12 kHz).
9. **Interpolation**: zero stuffing to 96 kHz and a high-pass at 28.9 kHz keep the image at 36 kHz.

### Modulators

| TX mode | Function | Method |
|---|---|---|
| 0, 1 and default | `ssb_modulator` | mix to 12 kHz, compressor, sideband filter |
| 2, 3 | `cw_modulator` | keyed envelope × carrier |
| 4, 5 | `rtty_modulator` | two-tone FSK oscillator |
| 0x0A | `am_modulator` | (0.5 + audio) × carrier, band-pass 8.9-15.1 kHz |
| 0x0B, 0x0C, 0x0D, 0x10 | `fm_dv_modulator` | phase accumulator, sine |

For DV the microphone audio goes to the DV DSP (frame +0x1C0), and the DV DSP returns the finished GMSK modulation signal (+0x60), which drives the frequency modulator.

### Settings decoded from tables

SSB transmit filter (command 0x22 bits 0-3). The values are the −6 dB points relative to the carrier; the names are those in the radio menu:

| | high 2500 (2556 Hz) | 2700 (2760 Hz) | 2800 (2856 Hz) | 2900 (2952 Hz) |
|---|---|---|---|---|
| low 100 (60 Hz) | 0 | 1 | 2 | 3 |
| low 200 (156 Hz) | 4 | 5 | 6 | 7 |
| low 300 (252 Hz) | 8 | 9 | 10 | 11 |
| low 500 (456 Hz) | 12 | 13 | 14 | 15 |

| Setting | Values |
|---|---|
| CW rise time (0x22 b4-5) | 2, 4, 6, 8 ms. Key up: steps 1/96, 1/192, 1/288, 1/384 per 48 kHz sample, full range in exactly these times. Key down: smaller steps 0.00182, 0.00091, 0.00061, 0.00046, full range in 11.4, 22.9, 34.3, 45.7 ms |
| RTTY mark (0x41 b2-3) | 1275, 1615, 2125, 1700 Hz |
| RTTY shift (0x41 b0-1) | 170, 200, 425, 850 Hz |
| DTMF | 697, 770, 852, 941 / 1209, 1336, 1477, 1633 Hz |
| CTCSS (0x61 byte2) | 0 = 67.0 Hz ... 12 = 100.0 ... 24 = 150.0 ... 50 = 254.1, 51 = 1750 Hz |
| VOX delay | 0, 50, 100, 200 ms |

The full CTCSS list is 67.0, 69.3, 71.9, 74.4, 77.0, 79.7, 82.5, 85.4, 88.5, 91.5, 94.8, 97.4, 100.0, 103.5, 107.2, 110.9, 114.8, 118.8, 123.0, 127.3, 131.8, 136.5, 141.3, 146.2, 150.0, 151.4, 156.7, 159.8, 162.2, 165.5, 167.9, 171.3, 173.8, 177.3, 179.9, 183.5, 186.2, 189.9, 192.8, 196.6, 199.5, 203.5, 206.5, 210.7, 218.1, 225.7, 229.1, 233.6, 241.8, 250.3, 254.1 Hz.

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| 0x1182D6B0 | pointer to the active modulator | command 0x22 |
| 0x1182D8AC | drive level 1.5·(n/256)² | `tx_chain` |
| 0x1182D8F8 | RF envelope value | `tx_chain` |
| 0x1182D8D8 / 0x1182D8DC | ALC gain / envelope | `tx_alc` |
| 0x1182D8D4 / 0x1182D8B4 | CTCSS phase step / DTCS code word | command 0x61 |
| 0x1182D984 | CW envelope (−1..0) | `cw_modulator` |
| 0x1182D9E4..0x1182D9F1 | VOX thresholds and override flags | command 0x49 |
| 0x11819F38 | VOX delay line, 2400 floats; indices 0x1182D9FC, 0x1182DA00 | `vox_delay_line` |
| 0x11819550..0x118196B0 | TX input and interpolation filters | descriptors decoded |
| 0x11819D08 | SSB sideband filter object; 0x11819D30 carrier phases | `ssb_tx_filter_select` |
| 0x1181CCB0, 0x11822368 | 16 SSB filters of 8 biquads, and gains | decoded |
| 0x11822E88 / 0x11822E98 | CW envelope steps for key up / key down | decoded |
| 0x11822CE0 / 0x11822ED8 | RTTY mark / shift in Hz | decoded |
| 0x11821488 | CTCSS phase steps, f = value × 6000 | decoded |
| 0x11822AE0 / 0x11822AF0 | DTMF rows / columns, f = value × 6000 | decoded |
| 0x11822848 | compressor floor for level 0..10 | decoded |

## Interfaces

* `tx_chain` is called once per frame by `audio_frame_process`; output at frame +0x160.
* DV DSP: microphone audio out, modulation signal in (McASP0).
* VOX, anti-VOX, compression meter and envelope status go to the Main CPU ([host_command_link.md](host_command_link.md)).

## Open questions

* The limiter constants for FM deviation are relative; the deviation in kHz depends on the later analog and PLL stages.
* Mode 0x0D (9600 bps data) has its own input level detector whose result is reported in status bit 3. The Main CPU treats it as overload and takes the transmitter off while it is set (0xFFF41DD8, 0xFFF4184B); the limit in volts at the jack is not known here.

## Functions

- **`0x11809720`** `tx_chain` (`sub_11809720`) — Whole transmit path of one frame: source selection and decimation, VOX, delay, mic gain, tone burst or DTMF, tone control, ALC, FM limiting with pre-emphasis, CTCSS/DTCS encoding, interpolation to 48 kHz, call of the selected modulator, conversion to 96 kHz, and the RF on/off envelope with its status bit. [high]
- **`0x118000C4`** `vox_detect_update` (`sub_118000C4`) — VOX decision: holds peaks of |mic| and |0.3·speaker| until a 96-tick countdown reaches 0 (97 ticks per window), smooths the mic peak (0.05/0.95), updates status bit 5 (VOX) with on/off hysteresis and bit 4 (anti-VOX) against their thresholds, honouring the 0xFF override flags (0x1182D9F0 forces VOX off; 0x1182D9F1 clears VOX when anti-VOX triggers); out-of-line copy of code in `tx_chain`. [high]
- **`0x1180020C`** `vox_delay_line` (`sub_1180020C`) — Writes one sample into the 2400-entry ring at 0x11819F38 and returns the sample at the read index, both advancing modulo 2400. [high]
- **`0x11805CC8`** `vox_params_apply` (`sub_11805CC8`) — Converts the stored VOX word (0x11816038): piecewise-linear VOX gain to on/off hysteresis thresholds (off = 0.9·on) and anti-VOX level to threshold, both with 0xFF override flags (0x1182D9F0/0x1182D9F1), and delay code 0..3 to a read index in the 2400-sample delay line; out-of-line copy of `cmd_49_vox` with no direct callers. [high]
- **`0x11800AEC`** `tone_eq_design_12k` (`sub_11800AEC`) — Loads the 12 kHz tone control (transmit chain, and receive audio through `sub_1180D994`): one of 11 bass and one of 11 treble biquads calculated for 12 kHz, index above 10 treated as flat (5). [high]
- **`0x11800C0C`** `tx_tone_eq` (`sub_11800C0C`) — Applies transmit bass/treble to one sample; reloads the filter when the TX nibbles of command 0x40 change and clears the state of the second biquad if its older stored value (offset 8) is above +100. [high]
- **`0x11800CB8`** `tx_alc` (`sub_11800CB8`) — Level control for speech: peak envelope with attack 0.2 and release 0.0003, gain regulated towards 0.034 within 0.034..1, output gain 2.487; stand-alone copy. [high]
- **`0x11801DC4`** `compressor_floor_lookup` (`sub_11801DC4`) — Returns the peak floor for the speech compressor from byte2 of command 0x40, limited to level 10. [high]
- **`0x11801DEC`** `speech_compressor` (`sub_11801DEC`) — RF-type speech compressor on the 12 kHz SSB signal: finds the positive peak of the last 64 samples for every sample, limits it from below by the level setting, scales to constant peak, and writes 200·log10(gain) to the TX meter word. [high]
- **`0x11802094`** `ssb_modulator` (`sub_11802094`) — SSB modulator for 4 samples at 48 kHz: mixes the audio with the carrier vector, one filter per phase, suppresses the 12 kHz carrier with a narrow notch, compresses, and selects the sideband with the 8-biquad transmit filter. [high]
- **`0x11801B14`** `ssb_tx_filter_select` (`sub_11801B14`) — Loads one of 16 transmit bandwidth filters and sets the carrier phases for USB or LSB; for the other sideband the signs of the odd coefficients are inverted. [high]
- **`0x11800964`** `ssb_tx_filter_clear` (`sub_11800964`) — Zeroes the state of the SSB sideband filter at 0x11819D08. [high]
- **`0x11800DC8`** `cw_modulator` (`sub_11800DC8`) — CW modulator: moves the envelope linearly towards −1 (key flag set) or 0 (cleared), with a separate step table for each direction, multiplies with the 12 kHz carrier and the drive level, and reports a non-zero envelope in status byte1 bit 7. [high]
- **`0x11800EEE`** `cw_modulator_key_down_part` (`sub_11800EEE`) — Not a separate function: the loop of `cw_modulator` for the pressed key (envelope towards −1 = full level) and the common end. [high]
- **`0x118011E4`** `rtty_modulator` (`sub_118011E4`) — RTTY modulator: oscillator near 12 kHz switched between mark and space frequency by flag 15, output with drive level; also produces the monitor tone and the recorder signal. [high]
- **`0x11801494`** `am_modulator` (`sub_11801494`) — AM modulator: high-pass and 5.2 kHz low-pass of the audio, (0.5 + 2.908·x) × carrier × drive, and a 12-biquad band-pass from 8.9 to 15.1 kHz. [high]
- **`0x118009A0`** `am_modulator_clear` (`sub_118009A0`) — Zeroes the states of the four AM modulator filters at 0x11819768, 0x11819790, 0x118197B8 and 0x118197E0. [high]
- **`0x118016EC`** `fm_dv_modulator` (`sub_118016EC`) — Frequency modulator for FM, wide data and DV: limits voice by its 64-sample peak and low-pass filters it, or takes the modulation signal from the DV DSP, then integrates to phase and outputs the sine; for DV it also sends the filtered mic audio to the DV DSP. [high]
- **`0x11804FCC`** `modulator_none` (`sub_11804FCC`) — Empty initial modulator, active until the first mode command. [high]
- **`0x11805808`** `ctcss_set_step` (`sub_11805808`) — Reads the phase step for the CTCSS index (0..51) of command 0x61 into 0x1182D8D4; stand-alone copy. [high]
- **`0x11805840`** `dtcs_encode` (`sub_11805840`) — Forms the 23-bit DTCS word: 9-bit code with the fixed marker 0x800, 11 parity bits of the Golay code with polynomial 0xC75, and optional inversion of all bits. [high]
- **`0x118055A8`** `dtmf_set_tones` (`sub_118055A8`) — Selects the two DTMF phase steps for the digit in the stored word 0x62 (0x11816058); the enable bit b4 is not tested and nothing is zeroed here; duplicate of the code in the command handler. [high]
