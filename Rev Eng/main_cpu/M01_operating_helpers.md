# Operating helpers: AGC, tuner, auto repeater, CW auto tune, beeps, band stacking

Six small features of the radio that sit together after the adjustment code:

- **AGC selection** remembers one of three time constants per mode class.
- **Antenna tuner control** talks to an external tuner on the TUNER connector and shows its state.
- **Auto repeater** sets duplex direction and tone when the frequency enters a repeater segment.
- **CW auto tune** steps the VFO or RIT until a received carrier has the right pitch.
- **Beeper** plays short tone patterns.
- **Band stacking** keeps three operating states for each of 13 bands.

## How it works

### AGC
`0xC17E` holds a 7 x 3 table (mode class x slow/mid/fast), `0xC193` the selected value per class and `0xD5FF` the value in use. Defaults: `3,8,13`, `1,4,6`, `1,4,6`, `8,10,12`, then all 1 for the FM-type classes. The value is an index into a table at `FFF97441` (14 entries per row), whose output is sent to the IF DSP.

### External antenna tuner
The bytes are sent on port 5 bit 4 by a DMA-driven software UART (`FFF42BFE`: start bit, 8 data bits LSB first, one stop bit). Received bytes are collected by `FFF42CCD` into `0x8927`. Two frames are sent, and only when the contents change:

| Frame | Bytes |
|---|---|
| State (5) | `B0 \| flags`, `F0` or `F8`, frequency/10 kHz as 2 BCD bytes (last digit cleared), `AB` |
| Command (6) | `C0`, `F0 \| n`, `F0 \| m` or state bytes, ..., `AB` |

State flags: bit 0 = mode class is not SSB-like, bit 1 = tuner on, bit 2 = tuning requested, bit 3 = option `0xC2C7` on and frequency below 33 MHz.

A reply starts with a byte whose high nibble is `B`. Its low two bits are the tuner state (1 or 2). In the second byte bit 0 triggers `FFF19693(15)` and bit 1 acknowledges the last command. When `0x8912` bit 1 is clear the state comes from input P53 instead. In this firmware that is always the case: bit 1 is cleared at power-up (`FFF1B771`) and no code sets it, and the Sub CPU's 9600 baud receiver, which would deliver the replies, is never switched on (see `M09_speech_and_sub_cpu_link.md`). So the reply parser is unused, the command frame is never sent, and only the state frame goes out.

`0x893C` is the resulting state: 0 = idle, 1 = busy, 2 = matched. A supervision timer in `at_check_timeout` limits how long a state may last (3, 10, 100 or 200 ticks); on expiry the tuner is switched on or the attempt is cancelled.

Between 33 and 45 MHz the state is forced, because no tuning is done there.

### Auto repeater segments
The table at `0x8952` has 4 frequency groups x 3 entries x 9 bytes: duplex direction (1 minus, 2 plus, 3 = other split), u32 low limit, u32 high limit in Hz. It is stored at EEPROM `0xB65F`.

| Default table | Segments (MHz) |
|---|---|
| `FFF974A3` | 51.620-51.980, 145.200-145.495, 146.610-146.995, 147.000-147.390, 440-444.9999, 447-449.9999 |
| `FFF9750F` | 439-440 (used when `0xAF1D` bit 7 is set) |

Setting `0xC2C6` selects off, duplex only (1) or duplex and tone (2). It only acts in FM and DV on the main band.

### CW auto tune
The IF DSP measures the pitch error and reports it in word `0x70`, mirrored at RAM `0x44A` (bit 15 = valid, bits 9-0 = signed error). `cw_autotune_task` waits 100 ticks, then on each valid reading:

- `|error| <= step/2`: finished, beep 3.
- otherwise move the VFO (or RIT) by one step toward zero, wait 20 ticks and try again. The step is coarse above a limit and fine below it.
- 40 invalid readings since the last step, or no match by the 50th valid reading (49 steps): restore the start frequency, beep 2.

Two parameter rows at `FFF8825E` (6 bytes: error multiplier, limit, fine step, coarse step) exist for CW (`1`, 250, steps 3 and 4) and a second mode class (`10`, 2500, steps 6 and 7). Only CW passes the start check.

### Beep patterns
Table `FFF7D33C` points to lists of 2-byte steps ended by `00 00`: first byte bit 7 = tone on, bits 6-5 = pitch (0 = 500, 1 = 1000, 2 = 1760, 3 = 2093 Hz); second byte / 4 = duration in ticks of `0xDA16`. Pattern numbers from 15 up mean "pattern n-14, even if beeps are switched off".

| Pattern | Sound | Use |
|---|---|---|
| 1 | 1000 Hz, 18 ticks | Key accepted |
| 2 | 500 Hz, 50 ticks | Error |
| 3 | Two 1000 Hz beeps | Done |
| 4 | 1000 Hz, 50 ticks | Long key |

### Band stacking
39 records of 36 bytes at EEPROM `0x20` (band x 3 + register). `0xBC07[band]` is the current register. Pressing the key of the band already in use steps the register, another band's key recalls that band's last register, and the state being left is always saved first.

| Band | Defaults (MHz) | Band | Defaults (MHz) |
|---|---|---|---|
| 0 | 1.900, 1.910, 1.915 | 7 | 24.95, 24.98, 24.90 |
| 1 | 3.550, 3.560, 3.580 | 8 | 28.5, 29.5, 28.1 |
| 2 | 7.050, 7.060, 7.020 | 9 | 50.1, 50.2, 51.0 |
| 3 | 10.12, 10.13, 10.14 | 10 | 145.0, 145.1, 145.2 |
| 4 | 14.1, 14.2, 14.05 | 11 | 433.0, 433.1, 433.2 |
| 5 | 18.10, 18.13, 18.15 | 12 (general) | 15.0, 15.1, 15.2 |
| 6 | 21.2, 21.3, 21.05 | | |

Six regional replacement sets at `FFF7D378` change bands 0, 1, 3, 9, 11 and 12 (for example 1.81 MHz, or 70.1 MHz in the general band).

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| `C17E`, `C193`, `D5FF` | AGC table, selection per class, value in use | `FFF04B4A`, `FFF04C1A` |
| `C1B2` / `C1BF` | Tuner on/off per band / one common setting; `C2CA` = 1 selects per band | `FFF04CD1` |
| `8911`-`8914` | Tuner display state, flags, on/off, available | `FFF053E5` |
| `8912` | Bits: 7 link in use, 6 tuning, 5 resend with dummy frequency, 4 request pending, 3 last P53, 2 frame received, 1 tuner with replies present (never set), 0 just switched on | Tuner functions |
| `893D`, `8942` / `894A` | State frame new, last sent / command frame | `FFF05171` |
| `8947`, `8950` | Bytes left to send of each frame | `FFF05171` |
| `8952` | Auto repeater table (108 bytes) | `FFF0546D` |
| `C2C6`, `89BE` | Auto repeater setting, "previous group had segments" | `FFF056C2` |
| `0284`-`0298` | CW auto tune: active, abort, uses RIT, start frequency, start RIT, row, sideband, counters, wait time, expected values | `FFF05814` |
| `029C`, `02A0`-`02A3` | Beep: step pointer, duration, tone on, enabled, pattern | `FFF05BD0` |
| `89BF`, `89C2` | Beep frequency / 10; flags: 7 playing, 6 CW pitch tone (inferred), 5 tone on | `FFF05C0F` |
| `FFF97584` | Beep attributes per pattern | `FFF05D26` |
| `D5C1` | 36-byte state of the working VFO (frequency, mode/filter at +4, tone and duplex at +5) | Everywhere |

## Interfaces
- Main loop `FFF28ED0` calls the tuner service (through `FFF42681`) and the beep timer (`FFF05C1A`, a second entry inside `beep_stop`).
- IF DSP: AGC index (`FFF1268F`), CW pitch word `0x70`.
- EEPROM: `FFF175AE` / `FFF1754D`. CI-V: band-stack commands `FFF08AAF`, `FFF0B1DC`; tuner command `FFF09ECD`.

## Open questions
- Which tuner models use which frame. The behaviour fits an AH-4 (P53 key line) and a serial tuner of the AT-180 type, but no model name is in the code.
- The use of the pattern attribute bits 5-7 is only known from the tests here.

## Functions

- **`0xFFF04B4A`** `agc_load_defaults` (`sub_FFF04B4A`) — Copies the default AGC values (7 mode classes × 3 speeds) from FFF97425 to 0xC17E and the default selection per class from FFF9743A to 0xC193. [high]
- **`0xFFF04B7D`** `agc_reset_fm_rows` (`sub_FFF04B7D`) — At power-up rewrites the three FM-type rows of the AGC table (0xC18A, 0xC18D, 0xC190) from ROM and sets their selections 0xC197-0xC199 to 0, because these modes have a fixed AGC. [high]
- **`0xFFF04BFE`** `agc_store_selection` (`sub_FFF04BFE`) — Saves the AGC value in use (0xD5FF) as selection for the class of the current mode (0xD5F2), unless bit 7 of 0xD5F1 is set. [high]
- **`0xFFF04C1A`** `agc_recall_selection` (`sub_FFF04C1A`) — After a mode change loads 0xD5FF from the stored selection of the new mode class and flags the DSP parameters for update; skipped while bit 7 of 0xD5F1 is set. [high]
- **`0xFFF04C49`** `agc_value_lookup` (`sub_FFF04C49`) — Returns the byte at FFF97441[row*14 + column], translating mode class and AGC number into the value for the IF DSP and the menu. [high]
- **`0xFFF04C5B`** `tuner_clear_band_states` (`sub_FFF04C5B`) — Zeroes the 14 stored tuner on/off bytes at 0xC1B2 when the memory is initialised. [high]
- **`0xFFF04C68`** `band_to_setting_slot` (`sub_FFF04C68`) — Returns byte 0 of the 16-byte band descriptor at FFF873DC, the slot number used for per-band settings (tuner, preamp and others). [high]
- **`0xFFF04C76`** `tuner_band_state_ptr` (`sub_FFF04C76`) — Returns the address of the stored tuner byte of a band, 0xC1B2 plus its slot. [high]
- **`0xFFF04C88`** `tuner_load_common_state` (`sub_FFF04C88`) — At power-up sets 0xD601 to the common tuner state 0xC1BF, or to 0 when settings are kept per band (0xC2CA = 1). [high]
- **`0xFFF04CA6`** `tuner_mode_setting_changed` (`sub_FFF04CA6`) — Called when the per-band/common option changes: stores 0xD601 as common state if needed and recalls the state for the present band. [high]
- **`0xFFF04CD1`** `tuner_store_state` (`sub_FFF04CD1`) — Stores tuner on/off (0x8913 bit 0) in 0xD601 and in the per-band or common byte; bit 7 for the normal tuner type, bit 6 for the second type. Skipped when the tuner is unusable (FFF425CF), while scanning (0xC101 bit 7), on the priority-watch channel (FFF36DD6) and in emergency mode (0xC0D0 bit 3). [high]
- **`0xFFF04D5B`** `tuner_recall_state` (`sub_FFF04D5B`) — After a band or VFO change recalls the stored tuner state and sets 0x8913 (on) and 0x8914 (available); both become 0 above HF/50 MHz, on a blank channel, when no tuner or the two-wire type (0xDA93 bit 7) is connected, while scanning, on the priority-watch channel and in emergency mode. [high]
- **`0xFFF04E30`** `tuner_type_stub` (`sub_FFF04E30`) — Always returns 0, meaning "normal tuner type"; the code for a second type (bit 6) is therefore never used. [high]
- **`0xFFF04E33`** `tuner_link_init` (`sub_FFF04E33`) — Resets the tuner link: empty state frame with terminator 0xAB, command frame with header 0xC0, all counters, reply buffer and timers cleared. [high]
- **`0xFFF04EE7`** `tuner_service` (`sub_FFF04EE7`) — Runs the six tuner steps in order from the main loop: receive bytes, parse reply, check timeouts, end tuning, transmit, update display state. [high]
- **`0xFFF04EFA`** `tuner_parse_reply` (`sub_FFF04EFA`) — Decodes a received frame with header 0xB_ (state in the low two bits, event bits in byte 2), handles the command acknowledge timeouts (6, 38 or 150 ticks) and derives the tuner state 0x893C from the reply, from pin P53, or from the on/off flag between 33 and 45 MHz. [med]
- **`0xFFF05085`** `tuner_set_on` (`sub_FFF05085`) — Switches the tuner on or off: stores the flag at 0x8913, saves it for the band, starts the "just switched on" indication and requests a redraw. [high]
- **`0xFFF050B5`** `tuner_check_timeout` (`sub_FFF050B5`) — Packs state, on/off, transmit and tuning flags and the Auto Start option 0xC2C7 into one byte and measures how long it stays the same. After 3 ticks of transmitting with state "matched" and the tuner off it is switched on, but only with Auto Start on. With the tuner on it is switched off and tuning cancelled after 10 ticks idle in receive, 100 ticks idle in transmit, or 200 ticks of tuning in transmit without a match (not when 0xD5B7 = 2). [high]
- **`0xFFF05171`** `tuner_transmit` (`sub_FFF05171`) — Builds the 5-byte state frame (flags, BCD frequency, 0xAB) and, on request, the 6-byte command frame, and sends one byte per call with FFF42BFE when the software UART is free. The state frame is only sent when it differs from the last one. [high]
- **`0xFFF05360`** `tuner_check_tune_end` (`sub_FFF05360`) — While tuning is requested, drops the start flag after 150 ticks and ends tuning when transmission stops or the tuner is no longer busy. [high]
- **`0xFFF0539C`** `tuner_end_tuning` (`sub_FFF0539C`) — Clears the tuning flag. If the tuner did not report a match (state 2) it is switched off and a command frame is requested. [high]
- **`0xFFF053C3`** `tuner_abort` (`sub_FFF053C3`) — Aborts a running tuning cycle on user action: tuning flag and on/off cleared, state stored, redraw. [high]
- **`0xFFF053E5`** `tuner_update_display_state` (`sub_FFF053E5`) — Computes display code 0x8911: 0 off, 1 just switched on, 2 matched, 3 on, 4 busy, 5 tuning. [high]
- **`0xFFF0546D`** `auto_rpt_load` (`sub_FFF0546D`) — Reads the 108-byte auto repeater table from EEPROM 0xB65F into 0x8952 and returns the EEPROM error flag (false on success). [high]
- **`0xFFF05483`** `auto_rpt_save` (`sub_FFF05483`) — Writes the auto repeater table from RAM 0x8952 back to EEPROM 0xB65F and returns the EEPROM error flag (false on success). [high]
- **`0xFFF05499`** `auto_rpt_set_defaults` (`sub_FFF05499`) — Fills the table from ROM: FFF974A3 (US-type segments) or FFF9750F (439-440 MHz only) depending on bit 7 of 0xAF1D. [high]
- **`0xFFF054C2`** `auto_rpt_freq_group` (`sub_FFF054C2`) — Returns group 0-3 for a frequency through its band number (below 0x12, 0x17, 0x1C, rest). [high]
- **`0xFFF054E1`** `auto_rpt_check_range` (`sub_FFF054E1`) — Checks one segment: both limits must be tunable, belong to the given group and be in rising order. Returns 0 when valid. [high]
- **`0xFFF0551D`** `auto_rpt_entry_from_memory` (`sub_FFF0551D`) — Builds segment `n` of a group from two consecutive ordinary memory channels of bank 0: group × 10 + n × 2 + 1 and the next one (1-6, 11-16, 21-26, 31-36). Their frequencies are the limits, the duplex bits of the first give the direction. Blank or invalid pairs, and pairs without duplex, are skipped. [high]
- **`0xFFF055B9`** `auto_rpt_rebuild` (`sub_FFF055B9`) — Clears all 12 segments with the empty record FFF9757B and rebuilds them from ordinary memory channels of bank 0 with FFF0551D. Started by FFF1C305 when two keys (0xB5B6 bit 5 and 0xB5B7 bit 0) are held at power-on. [high]
- **`0xFFF05600`** `auto_rpt_validate` (`sub_FFF05600`) — Takes an incoming status byte and the loaded image's region code. Loads the table and erases segments that fail FFF054E1, saving and returning 1 if something changed (otherwise returns the first argument unchanged). Restores the defaults instead (and returns the first argument) when the auto repeater option (0xAF1C bit 0) is absent, or when the region code is not -1, does not match this radio's region (FFF29C74 false) and this radio is a Japanese one (FFF29B93 true). [high]
- **`0xFFF05691`** `auto_rpt_group_used` (`sub_FFF05691`) — Returns 1 if any of the three segments of a group has a non-zero direction. [high]
- **`0xFFF056B3`** `auto_rpt_note_old_freq` (`sub_FFF056B3`) — Before a frequency change stores in 0x89BE whether the old frequency's group has segments, so that leaving it can reset duplex. [high]
- **`0xFFF056C2`** `auto_rpt_apply` (`sub_FFF056C2`) — Applies the auto repeater to the new frequency in FM or DV: finds the containing segment and writes its duplex direction into 0xD5C6 and sets the tone type to repeater tone (or to off if 0xC2C6 is 1 and 0xAF1D bit 7 is clear). Outside all segments it clears the duplex, but the tone type only if it was repeater tone and 0xC2C6 is 2 or 0xAF1D bit 7 is set. Does nothing if neither the new nor the old frequency group has segments. [high]
- **`0xFFF057C0`** `cw_autotune_init` (`sub_FFF057C0`) — Clears the CW auto tune active flag 0x284 at power-up. [high]
- **`0xFFF057CA`** `cw_autotune_check_allowed` (`sub_FFF057CA`) — Returns 0 when auto tune may start: not already running, not transmitting (0xD5A8 bits 7 and 6 clear), tuner link idle, not on a blank memory channel (0xD3BE bit 7), and mode class 1 (CW). [high]
- **`0xFFF05814`** `cw_autotune_start` (`sub_FFF05814`) — Records mode, sideband, start frequency and RIT, chooses VFO or RIT as the thing to move (FFF2165E), clears the counters and sets a first wait of 100 ticks. [high]
- **`0xFFF05884`** `cw_autotune_cancel` (`sub_FFF05884`) — If auto tune is running, stops it silently and restores the start frequency; returns whether it was running. Called by CI-V and dial code before they change the frequency. [high]
- **`0xFFF0589B`** `cw_autotune_cancel_thunk` (`sub_FFF0589B`) — Two-byte tail-branch (`bra.b`) to `cw_autotune_cancel` (`0xFFF05884`), returning its boolean result (used by CI-V handlers `0xFFF07C12`, `0xFFF07C70` and others). [high]
- **`0xFFF0589D`** `cw_autotune_finish` (`sub_FFF0589D`) — Successful end: clears the active flag, queues the CI-V frequency broadcast if the VFO was moved, and redraws. [high]
- **`0xFFF058BA`** `cw_autotune_stop` (`sub_FFF058BA`) — Ends auto tune; first argument non-zero restores the saved VFO frequency or RIT offset, second non-zero plays error beep 2. [high]
- **`0xFFF05910`** `cw_autotune_task` (`sub_FFF05910`) — Periodic control loop described above. Aborts if the user changes frequency, mode or RIT or transmits; otherwise reads the pitch error from the IF DSP word at 0x44A and moves the VFO (or RIT, limited to ±9999 Hz) by a fine or coarse step until the error is at most half a step. [high]
- **`0xFFF05B26`** `cw_autotune_task_thunk` (`sub_FFF05B26`) — Branch to the control loop for the main loop FFF28C7C. [high]
- **`0xFFF05B29`** `cw_autotune_active` (`sub_FFF05B29`) — Returns the active flag; 13 callers use it to block dial steps, CI-V broadcasts and key functions. [high]
- **`0xFFF05B32`** `cw_autotune_moving_vfo` (`sub_FFF05B32`) — Returns 1 only when auto tune is running and moves the VFO rather than RIT. [high]
- **`0xFFF05B47`** `key_cw_autotune` (`sub_FFF05B47`) — AUTO TUNE key: starts the function (returns 1 if it did) or stops it when running; with bit 7 of 0xC101 set the key goes to FFF39EE5 instead. [high]
- **`0xFFF05B87`** `key_cancel_autotune` (`sub_FFF05B87`) — Key handler that only cancels auto tune and returns 2 (key not accepted). [high]
- **`0xFFF05BBC`** `beep_init` (`sub_FFF05BBC`) — Clears the playing and tone-on flags and the output flag 0x2A1 at start-up. [high]
- **`0xFFF05BD0`** `beep_play` (`sub_FFF05BD0`) — Starts beep pattern `n`: 0 does nothing, 1-14 obey the beep setting 0xC2B7, 15 and above play pattern n-14 always. Stores the step pointer from FFF7D33C and plays the first step. 51 callers. [high]
- **`0xFFF05C0F`** `beep_stop_and_sequencer` (`sub_FFF05C0F`) — Clears the playing flag and turns the tone off. Also contains the sequencer (entry FFF05C1A from the main loop): when the step time is over it fetches the next 2-byte step, sets the pitch (500, 1000, 1760 or 2093 Hz, stored as Hz/10 at 0x89BF) or a pause, and ends at a zero step. [high]
- **`0xFFF05CFB`** `beep_clear_sidetone_flag` (`sub_FFF05CFB`) — Clears bit 6 of 0x89C2 without updating the audio path; start-up only. [high]
- **`0xFFF05D04`** `beep_set_sidetone_flag` (`sub_FFF05D04`) — Sets bit 6 of 0x89C2 and requests an audio path update (0xD5AB bit 6). `dsp_build_all_words` (`0xFFF128B2`) maps `0x89C2 b6` directly to IF DSP command `0x00` bit 21 (`CW sidetone key`, `if_dsp/host_command_link.md`); `0xFFF43507` calls it again when the CW pitch changes while active. [high]
- **`0xFFF05D15`** `beep_release_sidetone_flag` (`sub_FFF05D15`) — Opposite of `0xFFF05D04`: clears bit 6 of 0x89C2 (IF DSP command `0x00` bit 21, CW sidetone key) and requests an audio path update. [high]
- **`0xFFF05D26`** `beep_is_attr7` (`sub_FFF05D26`) — Returns true while a pattern with attribute bit 7 (patterns 1-4 and 6) is playing. [high]
- **`0xFFF05D4B`** `beep_is_attr6` (`sub_FFF05D4B`) — Returns true while a pattern with attribute bit 6 (patterns 7 and 8) is playing. [high]
- **`0xFFF05D70`** `beep_stop_alarm` (`sub_FFF05D70`) — On user action stops a playing pattern that has attribute bit 6 or 5 (alarm-type patterns 7, 8 and 13), then calls FFF24E94. [high]
- **`0xFFF0698B`** `band_stack_write_defaults` (`sub_FFF0698B`) — Memory reset: writes all 39 default band-stack records to EEPROM 0x20, replaces those of bands with a regional variant and clears the 13 register numbers at 0xBC07. The duplex offset of each record is filled in by FFF29C03. [high]
- **`0xFFF06A43`** `band_stack_default_ptr` (`sub_FFF06A43`) — Returns the ROM address of the default record for band and register, using the regional set from FFF7D378 when FFF29B50 selects one. [high]
- **`0xFFF06A88`** `band_stack_copy_default` (`sub_FFF06A88`) — Copies one default record (36 bytes) to a buffer and inserts the regional duplex offset at +10; used to repair invalid records. [high]
- **`0xFFF06AB2`** `band_stack_change_band` (`sub_FFF06AB2`) — Band key action: keeps a copy of the working VFO state, steps the register if the same band is chosen again, loads the new record from EEPROM into 0xD5C1 and then saves the copy in the old band's record, returning the EEPROM error flag of the last transfer (false on success). The old state is not saved when it is a blank memory channel (0xD3BE bit 7). [high]
- **`0xFFF06B44`** `freq_to_stack_band` (`sub_FFF06B44`) — Returns band number 0-11 for a frequency using the limits at FFF85080, or 12 (general coverage) when it is in no band. [high]
- **`0xFFF06B54`** `band_stack_current_register` (`sub_FFF06B54`) — Returns the current register 0-2 of a band from 0xBC07, or from the EEPROM copy at 0x1C625 while FFF0C17D reports a special state; larger values become 2. [high]
- **`0xFFF06B8E`** `band_not_available` (`sub_FFF06B8E`) — Returns 1 when a band is not offered in this version: band 9 (50 MHz) if 0xAF1A bit 7 is set, band 12 (general) if FFF29B28 returns a regional code; all other bands are always available. [high]
- **`0xFFF06BB6`** `band_stack_eeprom_addr` (`sub_FFF06BB6`) — Returns the EEPROM address 0x20 + band×108 + register×36, with the register counted from the current one and wrapped at 3. [high]
