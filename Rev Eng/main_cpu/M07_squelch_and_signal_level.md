# Squelch and signal-level peak

The squelch mutes the receiver when there is no signal. In the IC-7100 the decision is made in software by the Main CPU, from two measured values: the **noise** in the FM detector output (much noise means no signal) and the **S-meter value**. The IF DSP delivers both. The result is one byte, 0xD5B0 (1 = open), which the audio gate, the RX LED, CI-V and the recorder use.

At the end of the range sit two small **peak trackers**. They remember the strongest S-meter level during the first moments of a recording, so it can be written into the recording's information block.

## How it works

```mermaid
flowchart LR
  DSP[IF DSP noise sample] --> R[ring 0x343E] --> F[low-pass filter 0x344A] --> N[noise squelch]
  SM[S-meter value] --> S[S-meter squelch]
  K[SQL knob 0xB1EC] --> L[level 0xD5BE] --> N
  L --> T[threshold 0x3438] --> S
  N --> O[0xD5B0 open flag]
  S --> O
```

### From knob to level

The knob has one range for RF gain and one for squelch. Above position 0x65 the squelch level is

`level = (knob - 0x66) * 255 / 0x98`, 0-255.

This applies if item 0xC2B9 is not 0, or in AM, FM, WFM and DV. Otherwise the level is 0.

| Level | Behaviour |
|---|---|
| 0-41 | always open (in DV the level is raised to 42) |
| 42-84 | noise squelch, FM and DV only; other modes stay open |
| 85-255 | S-meter squelch with threshold `(level - 85) * 0x3FF / 0xAA`; in FM and DV the noise squelch must be open too |

Hysteresis: to open, the S value must exceed the threshold + 0x16; to stay open, the threshold is enough. S values are limited to 0x437.

### Noise squelch

Each noise sample is limited to 64 and filtered twice as two halves:

`filter = (filter * 0xFAC0 + min(x, 64) * 21 * 0x7FFF) >> 16`

That is a low-pass with a factor of about 0.98 per step. A constant input settles near x * 512. Bits above bit 6 are compared with a limit from the table below, interpolated between level 42 and level 85.

**Table 0xFFF8CBCE**, 10 bytes per entry (five u16):

| Entry | Used for | Limit at 42 | Limit at 85 | Hysteresis | Preset offset at 42 | at 85 |
|---|---|---|---|---|---|---|
| 0, 1, 2 | FM filter 1, 2, 3 | 212, 192, 122 | 12, 10, 10 | 32 | 28, 28, 24 | 4 |
| 3 | 9600 bps data | 184 | 10 | 65 | 49 | 8 |
| 4, 5, 6 | DV filter 1, 2, 3 | same as 0-2 | | | | |

When the scan steps to a new channel, the filter is set just above the limit. The channel therefore starts closed and opens within a few samples if a carrier is there.

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| 0xD5B0 | squelch open | 0xFFF34DB4 |
| 0xD5B2 | DV: S value high enough to try decoding (on above 0x2C, off at 0x16) | 0xFFF34D73 |
| 0xD5B3 | DV: noise squelch open at minimum level 42 | tail of 0xFFF34ECA at 0xFFF34D4C |
| 0xD5BE | squelch level 0-255, also set by CI-V `14 03` | 0xFFF34ED3 |
| 0xD5AB b5 | request for a hardware refresh, set when the squelch changes | 0xFFF34DB4 |
| 0x3436, 0x3438 | S value in use, S-meter threshold | 0xFFF34DB4, 0xFFF34F20 |
| 0xB193 | threshold in S-meter segments 0-32, shown on the display | 0xFFF34F20 |
| 0x343C, 0x343E-0x3447 | noise input enabled, 10-byte ring | 0xFFF34B9F |
| 0x3448, 0x3449, 0x344A | write index, read index, filter value | 0xFFF34BE3 |
| 0x344C, 0x344E | saved filter value and open flag | 0xFFF34B6D |
| 0xB1C0-0xB1C3 | peak tracker 1: active, phase, peak, timer | 0xFFF35000 |
| 0xB1C4-0xB1C7 | peak tracker 2: active, peak, phase, timer | 0xFFF35094 |
| 0xFFF8CAC4, 0xFFF8CAE4, 0xFFF8CB04 | curves: S value to segments, segments to level 0-15 | 0xFFF34F20, 0xFFF35000 |

## Interfaces

- **IF DSP:** 0xFFF1366C pushes the noise byte of each DSP reply into the ring. The S value comes from 0xFFF35534 and the scaled noise value from 0xFFF356CA.
- **Main loops:** 0xFFF28C7C (normal) and 0xFFF28ED0 (service) call `squelch_service` once per pass.
- **Readers of 0xD5B0:** audio gate 0xFFF18D60, LEDs 0xFFF18B18, CI-V `15 01`, scan.
- **Recorder:** 0xFFF66CAF starts and stops peak tracker 1; 0xFFF65EFC stores its result. The log module 0xFFF6EC8C owns tracker 2.

## Open questions

- Resolved: `0xFFF43730` is `weather_sample_start` (`M10_tone_scan_weather_knobs_tasks.md`), which starts a periodic weather-alert sample (`0xDB6D`/`0xDB70`), saving D-STAR receive state and holding the previous squelch state during the sample.
- Resolved: `0x08F9` is set by `scope_take_receiver` (`0xFFF3AD03`, `M08_rtc_rtty_scan_scope.md`) while the band scope sweeps the receiver, driving IF DSP command `0x00 b5` ("level measurement without audio", `if_dsp/host_command_link.md`).

## Functions

### Noise input and filter

- **`0xFFF34B41`** `squelch_noise_disable` (`sub_FFF34B41`) — Clears 0x343C so that no more noise samples are taken; called at shutdown. [high]
- **`0xFFF34B4B`** `squelch_noise_init` (`sub_FFF34B4B`) — Start-up: filter and saved filter to 0x7FFF (full noise, squelch closed), ring indexes to 0, input enabled. [high]
- **`0xFFF34B6D`** `squelch_state_save` (`sub_FFF34B6D`) — Copies the filter value to 0x344C and the open flag to 0x344E before 0xFFF43730 moves the receiver away for a short check. [high]
- **`0xFFF34B8E`** `squelch_noise_restore` (`sub_FFF34B8E`) — Puts the saved value 0x344C back into the noise filter. [high]
- **`0xFFF34B9F`** `squelch_noise_push` (`sub_FFF34B9F`) — Stores one noise byte from the DSP in the 10-byte ring and advances the write index, if the input is enabled. [high]
- **`0xFFF34BC4`** `noise_filter_step` (`sub_FFF34BC4`) — One step of the low-pass filter: old value x 0xFAC0 plus the input (limited to 64) x 21 x 0x7FFF, divided by 65536. [high]
- **`0xFFF34BE3`** `squelch_noise_update` (`sub_FFF34BE3`) — Empties the ring through the filter, splitting each sample into two halves for two steps. While the squelch is held (0xDB70) it restores the saved value; when 0xFFF12643 says the noise signal is not usable it sets 0x428F; when 0xD5B5 and 0xD5B4 share a set bit it drops the samples. [high]

### Decision

- **`0xFFF34C79`** `squelch_curve_ptr` (`sub_FFF34C79`) — Returns the table entry for the present receiver: filter number for FM, filter number + 4 for DV, entry 3 for 9600 bps data. [high]
- **`0xFFF34CA3`** `squelch_noise_preset` (`sub_FFF34CA3`) — In FM and DV sets the filter to the interpolated limit plus preset offset (x 64), so that a newly tuned channel starts just closed. Called by the scan steps and the short channel check. [high]
- **`0xFFF34CF1`** `mode_is_fm_or_dv` (`sub_FFF34CF1`) — Returns 1 for mode codes 7 (FM) and 8 (DV). [high]
- **`0xFFF34D00`** `noise_squelch_open` (`sub_FFF34D00`) — Compares the filtered noise with the limit for the given level, plus hysteresis if the squelch is already open; returns 1 for open. Modes other than FM and DV always return 1. [high]
- **`0xFFF34D73`** `dv_signal_present_update` (`sub_FFF34D73`) — In DV mode sets 0xD5B2 when the S value rises above 0x2C and clears it when it falls to 0x16 or less; 0 in all other modes. [high]
- **`0xFFF34DAA`** `squelch_level_clear` (`sub_FFF34DAA`) — Start-up: sets the S value 0x3436 to 0. [high]
- **`0xFFF34DB4`** `squelch_update` (`sub_FFF34DB4`) — The main decision. Closed when the receiver is off (0xDA85 b6 clear) or the frequency record is inhibited (0xB1C9: blank memory, sweep point out of range, transmission not allowed here), and during antenna tuning (0xDA92 b7, 0x8912 b7) or while 0x08F9 is set; frozen at the saved state while held. Otherwise it applies the level ranges described above and, on a change, toggles 0xD5B0 and sets 0xD5AB b5. [high]
- **`0xFFF34ECA`** `squelch_service` (`sub_FFF34ECA`) — Main-loop entry: runs the squelch decision and the DV signal check, then (tail at 0xFFF34D4C) stores in 0xD5B3 whether the noise squelch would be open at the lowest level in DV. [high]

### Level and threshold

- **`0xFFF34ED3`** `squelch_knob_convert` (`sub_FFF34ED3`) — Converts the RF/SQL knob position 0xB1EC to the squelch level 0xD5BE with the formula above, or 0 when the knob works as RF gain only. [high]
- **`0xFFF34F20`** `s_squelch_threshold` (`sub_FFF34F20`) — Calculates the S-meter threshold 0x3438 from the level and its position on the 32-segment meter, 0xB193. [high]
- **`0xFFF34F69`** `squelch_open_by_signal` (`sub_FFF34F69`) — Tells the voice transmit code (0xFFF68976) whether a station is really being received: in DV when 0x3FCC is not 0, otherwise the open flag, but only if the level is high enough to close the squelch at all (42 in FM, 85 in other modes). [high]

### Peak level for recordings

- **`0xFFF34FB0`** `rec_level_init` (`sub_FFF34FB0`) — Start-up values of peak tracker 1: inactive, phase 2 (finished), peak and timer 0. [high]
- **`0xFFF34FD5`** `rec_level_start` (`sub_FFF34FD5`) — Starts tracker 1 for a new recording if the argument is not 0: active, phase 0, waiting 6 ticks for the meter to settle. [high]
- **`0xFFF35000`** `rec_level_tick` (`sub_FFF35000`) — Timer step of tracker 1: after the wait it keeps, for 200 ticks, the highest S-meter reading (0xB194 converted to 0-15), then goes to phase 2. [high]
- **`0xFFF35081`** `rec_level_get` (`sub_FFF35081`) — Returns the peak 0xB1C2 for the information block of the WAV file. [high]
- **`0xFFF3508A`** `rec_level_stop` (`sub_FFF3508A`) — Sets tracker 1 inactive when the recording ends. [high]
- **`0xFFF35094`** `log_level_init` (`sub_FFF35094`) — Start-up values of peak tracker 2 for the log module: one 32-bit write of 0x00000200 sets inactive, peak 0, phase 2, timer 0. [high]
