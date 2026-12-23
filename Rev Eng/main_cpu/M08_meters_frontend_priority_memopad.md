# Meters, memo pad, front-end control words and priority watch

This part of the RX610 firmware sits between the measured values and the display on one side, and between the operating state and the RF hardware on the other. It contains:

- the **meter code**: S, Po, SWR, ALC, COMP, Vd, ID and TEMP, with calibration, bar ballistics and peak hold, plus the level meter of the voice recorder and the RTTY tuning indicator;
- the **memo pad** (5 or 10 quick frequency memories);
- small **OS wrappers** and the time-slice timer code;
- the **front-end update**: it converts the operating frequency, mode and band into three shift-register words, D/A values and the frequency record used by the PLL/DDS code (`FFF3DEA8`);
- the **preamplifier/attenuator** state per band;
- **priority watch**, which checks the memory channel (or the DR repeater) every 5 seconds.

## How it works

### Meters

`meter_task` runs from the main loop and does its work every 10 ms (timer `0xDA1D`, five ticks of 2 ms). Each meter has a 4-byte state {value, bar, peak, hold}. The bar rises at once, stays 8 ticks and then falls by 1 (2 for ID) per tick. The peak marker stays for 50 ticks of 10 ms.

| Meter | Source | Calibration | State |
|---|---|---|---|
| S | `0x3436` (0-1079, computed in M07) | `0xD521` (3 points, 3 band groups), WFM `0xD533` | `0xB194` |
| Po | A/D `0x88046` (forward) | `0xD47F` + 8 x band power group | `0xB198` |
| ALC | A/D `0x88062` | `0xD4B9` + 4 x ALC group | `0xB19C` |
| SWR | A/D `0x88046` and `0x88060` (reflected) | `0xD4DF` + 8 x power group, slope `0x342C` | `0xB1A0` |
| COMP | byte `0x435` from the IF DSP | none | `0xB1A4` |
| ID | A/D `0x88042` | none | `0xB1A8` |
| Vd | A/D `0x88040` | none | `0xB1AC` |
| TEMP | A/D `0x88044` | none | `0xB1AD` |

All TX values use the common scale 0-1079 (`0x437`), so 1079 is full scale. The table at `0xFFF85DD8` (5 x 24 bytes) gives, per TX meter, the destination, the conversion tables for the single bar and for the multi-meter screen (screen 8), and both limits. CI-V command 15 uses the same values scaled to 0-255.

### Front-end update

Bit 7 of `0xD5AB` requests an update. `frontend_update` then recomputes everything in this order: antenna relay protection, LO range, frequency record, mode record, and the fields of the 24-bit word `0x788`. `frontend_output_service`, called from the main loop, compares the wanted words with the last ones sent and shifts out only the changed ones.

| Wanted | Last sent | Strobe (port G `0x8C030`) | Content |
|---|---|---|---|
| `0x784` / `0xB1CC` (8 bit) | `0x794` | bit 2 | band relays; changed only without RF |
| `0x788` (24 bit) | `0x798` | bit 3 | RX band-pass (b8-0), TX/RX band bits (b19-9), mode bits (b23-20), preamp/ATT (b18-16, b10-8 replaced) |
| `0x78C` (16 bit) | `0x79C` | bit 4 | other control lines, written by other parts |
| `0x790` | `0x7A0` | none here | LO range word |

If a relay change is requested while there is TX drive, `relay_change_gate` first waits until the RF has been off for 15 ms, then switches and marks a 20 ms settling time.

### Priority watch

`0xC103` b7-6 selects the kind: 1 = VFO with a memory channel, 2 = normal operation with DR (or the other way round). Every 5 s the radio goes to the watched channel for at least 50 ms. If the squelch opens, it checks voice squelch, tone squelch or DV signal, and only then stays. The setting **Pause Timer** limits the time on the channel, and the **Resume Timer** starts when the signal ends. While the radio is on the watched channel without a signal, CI-V output of the frequency is suppressed.

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| `0xB17D`-`0xB18B` | 15 meter bytes for the display, copy at `0xB1AF` | `meter_update` |
| `0xB18C`-`0xB18E` | RTTY indicator active, mark bar, space bar | `rtty_indicator_task` |
| `0xB18F`-`0xB192`, `0x343A` | recorder level bar state, peak sample | `recorder_level_task` |
| `0xB1C4` | S-meter peak capture {state, max, ., countdown} | FFF350B1 |
| `0xC2B0`, `0xC329` | meter type 0-4; Meter Peak Hold | `meter_type_set`, menu item |
| `0xBC17` | memo pad, 11 x 36 bytes, entry 0 = working copy | `memo_pad_store` |
| `0xBC14`-`0xBC16`, `0xB1C8` | last / current entry, "at slot 0" flag, count 5 or 10 | `memo_pad_step` |
| `0x774`, `0x778`, `0x77A` | RX frequency (Hz), mode, RIT for the PLL code | `freq_record_update` |
| `0x782` | b7 transmitting, b6 RIT on, b5 receiver/transmitter inhibited (copy `0xB1C9`) | `freq_record_update` |
| `0x3450` | copy of the 12 D/A channels | `dac_write` |
| `0xD600`, `0xC1A0` | preamp (b7-6) and ATT (b5); 18 stored slots per band | `preamp_att_load` |
| `0xFFF873D0` | band table, 16 bytes per band: frequency, filter bits (+6), relays (+8), D/A 7 (+9), TX bits (+A), RX bits (+B), power group (+E), ALC group (+F) | several |
| `0xFFF85E68`, `0xFFF85E8C` | LO range limits 13.9/15/30/60/74.8/108/115.513/148/400 MHz and range words | `lo_range_index` |
| `0xFFF9C9AF` | 8 preamp/ATT relay words | `preamp_att_relays` |
| `0xC103`, `0xB1CF` | priority watch kind; b7 on watched channel, b6 signal found, b5 checking | `prio_watch_service` |
| `0xFFF8CC72`, `0xFFF8CC88` | Pause Timer (2-20 s, hold) and Resume Timer (0-5 s, hold) limits | `prio_pause_elapsed` |

## Interfaces

- In: main loops `FFF28C7C`, `FFF28ED0`, `FFF28FBC`; CI-V commands 11, 15, 16 02; adjustment mode `FFF03xxx`-`FFF04xxx`; keys through the action table.
- IF DSP values arrive in `0x430`-`0x435` (see `M03_if_dsp_link.md`). The output of the transmit sequencer is in `0xDA85` (b6 receiving, b5/b4 transmitter on, b2 TX envelope).
- Out: shift registers and D/A through `FFF024D5`, `FFF02753`, `FFF025EC`; the PLL/DDS code `FFF3DEA8` reads `0x774`-`0x782`.

## Open questions

- The meaning of the single bits in words `0x788` and `0x78C` cannot be read from the firmware alone; it needs the schematic.
- `FFF35CB1` and `FFF35CBB` are empty stubs without callers. They look like unused members of the same OS adapter.

## Functions

- **`0xFFF3509F`** `smeter_peak_capture_start` (`sub_FFF3509F`) — Starts recording the highest S-meter bar when no capture is active: writes state 1 and a countdown of 6 to 0xB1C4. Called while a contact is being logged (FFF6ED05). [high]
- **`0xFFF3511B`** `smeter_peak_capture_take` (`sub_FFF3511B`) — Returns the highest S value captured in 0xB1C5 (0-15) and stops the capture; the log writer stores it at 0x27AD. [high]
- **`0xFFF35127`** `meter_task` (`sub_FFF35127`) — Main-loop entry of the meters. Every 10 ms it updates the bars, runs the S-meter helper `FFF35000` and falls into the peak capture at FFF350B1, which, while active, takes the maximum over 200 updates (2 s). [high]
- **`0xFFF35140`** `meter_clear_bars` (`sub_FFF35140`) — Zeroes bars, peak markers and display bytes of all TX meters and fills the comparison copy 0xB1AF with FF so that the next update redraws. The S peak is also cleared if a TX meter other than Po is selected while not receiving. [high]
- **`0xFFF351B0`** `meter_init` (`sub_FFF351B0`) — Start-up reset: clears all bars, the Vd and TEMP values, the S/selected bar with its peak, and the remembered TX state 0xB1AE.7. [high]
- **`0xFFF351D8`** `meter_update` (`sub_FFF351D8`) — Computes all meter bars. In receive it converts the S value with a 16-point curve (0-32); in transmit it walks through the 5-entry table 0xFFF85DD8 for the selected meter, or for all of them on the multi-meter screen 8, which also gets Vd and TEMP. It clears the peaks at each RX/TX change, applies the ballistics, copies the result to 0xB17D and asks for a redraw only if one of the 15 bytes changed. [high]
- **`0xFFF354EB`** `meter_ballistics` (`sub_FFF354EB`) — Bar behaviour for one 4-byte state: rises at once, holds 8 calls, then falls by the given step. The peak follows a new maximum and is replaced by the present value after 50 timer ticks. [high]
- **`0xFFF35534`** `smeter_scale_raw` (`sub_FFF35534`) — Returns the raw signal level scaled to 0/511/1023 with three calibration points: the DSP level and the points of the band group, or in WFM the A/D 0x880A0 with the points at 0xD533. [high]
- **`0xFFF3557A`** `meter_value_po` (`sub_FFF3557A`) — Power meter: returns forward voltage converted with the four calibration points of the band to 0/210/608/903. The last calibration point is lowered to 95 % so that full power is reached safely. Entry 0 of the pointer table 0xFFF85E50. [high]
- **`0xFFF355BD`** `meter_value_swr` (`sub_FFF355BD`) — SWR meter: takes forward and reflected voltage, computes the reflection ratio and returns it converted with a 10-point curve. Entry 1 of table 0xFFF85E50. [high]
- **`0xFFF3560A`** `meter_value_alc` (`sub_FFF3560A`) — ALC meter: returns A/D 0x88062 scaled 0-511 with the two points of the band's ALC group. Entry 2 of table 0xFFF85E50. [high]
- **`0xFFF3563C`** `meter_value_comp` (`sub_FFF3563C`) — Compression meter: returns the DSP compression byte mapped through a 6-point curve. Entry 3 of table 0xFFF85E50. [high]
- **`0xFFF35651`** `meter_value_vd` (`sub_FFF35651`) — Supply voltage meter: returns A/D 0x88040 mapped through a 4-point curve (0/543/869/869 counts give 0/56/1023/1079). [high]
- **`0xFFF35666`** `meter_value_id` (`sub_FFF35666`) — Drain current meter: returns A/D 0x88042 mapped through a 7-point curve. Entry 4 of table 0xFFF85E50. [high]
- **`0xFFF3567B`** `meter_value_tx` (`sub_FFF3567B`) — Returns the value of TX meter 0-4 (Po, SWR, ALC, COMP, ID) for the bar display; the compiler placed copies of the five single functions inside this one. Unknown kinds give 0. [high]
- **`0xFFF35692`** `smeter_raw_dsp` (`sub_FFF35692`) — Returns the raw received level from the IF DSP, lower 10 bits of word 0x430. Also used by the S-meter and filter adjustments. [high]
- **`0xFFF3569F`** `smeter_raw_wfm` (`sub_FFF3569F`) — Returns the raw level of the WFM receiver, read directly from A/D register 0x880A0. [high]
- **`0xFFF356A7`** `adc_alc` (`sub_FFF356A7`) — Reads and returns the ALC voltage, A/D register 0x88062. [high]
- **`0xFFF356AF`** `adc_forward_power` (`sub_FFF356AF`) — Reads and returns the forward power detector, A/D register 0x88046. [high]
- **`0xFFF356B7`** `adc_reflected_power` (`sub_FFF356B7`) — Reads the reflected power detector 0x88060, but gives 0 while the internal tuner is at work (0xDA92.7). [high]
- **`0xFFF356CA`** `squelch_level_get` (`sub_FFF356CA`) — Returns the upper 10 bits of the word at 0x344A; the squelch code FFF34D00 compares the signal with it. [med]
- **`0xFFF356D7`** `comp_level_get` (`sub_FFF356D7`) — Returns the compression byte 0x435 while SSB with the speech compressor is on the air, otherwise 0. [high]
- **`0xFFF356EF`** `adc_supply_voltage` (`sub_FFF356EF`) — Reads and returns the Vd input, A/D register 0x88040. [high]
- **`0xFFF356F7`** `adc_drain_current` (`sub_FFF356F7`) — Reads and returns the ID input, A/D register 0x88042. [high]
- **`0xFFF356FF`** `swr_slopes_init` (`sub_FFF356FF`) — Computes the reflected-power factor for the five power groups from the calibration data 0xD4DF and stores them in 0x342C-0x3434. Runs at start-up and when the adjustment mode ends. [high]
- **`0xFFF35737`** `swr_slope_calc` (`sub_FFF35737`) — Returns one 16-bit factor from a calibration entry pointer: 85 x forward / (reflected at mismatch - reflected offset scaled to the same forward power), protected against division by zero. [high]
- **`0xFFF35752`** `swr_ratio_calc` (`sub_FFF35752`) — Returns the reflection ratio 0-1023. It needs a forward reading above 62, subtracts the expected leakage of the detector, multiplies by the slope and divides by the forward voltage; overflow gives 1023. [high]
- **`0xFFF3579A`** `smeter_to_s_units` (`sub_FFF3579A`) — Returns how many of 15 thresholds (45 to 1023) the S value has passed. The speech code FFF3D233 uses the step number to choose the spoken S report. [high]
- **`0xFFF357BA`** `smeter_to_scope_level` (`sub_FFF357BA`) — Returns the S value 0-767 converted to a bar height 0-15 for one point of the spectrum scope. [high]
- **`0xFFF357DF`** `meter_civ_value` (`sub_FFF357DF`) — Returns the meter reading for CI-V command 15: 0 S, 1 Po, 2 SWR, 3 ALC, 4 COMP, 5 Vd, 6 ID, limited to 1079 and scaled to 0-255. The TX meters read 0 unless the transmitter is on. [high]
- **`0xFFF35855`** `swr_graph_level` (`sub_FFF35855`) — Returns SWR as a bar of 0-28 for one frequency of the SWR graph, or 0 if the transmitter is off. [high]
- **`0xFFF3587F`** `recorder_level_reset` (`sub_FFF3587F`) — Clears the recorder level bar, its peak and the 8000-byte sample ring at 0x693E before a recording starts. [high]
- **`0xFFF358AA`** `recorder_level_scan` (`sub_FFF358AA`) — Takes the next unread block of 80 samples from the 50-block ring at 0x693E, finds the largest absolute value and keeps the maximum in 0x343A. [high]
- **`0xFFF35924`** `recorder_level_task` (`sub_FFF35924`) — Every 10 ms on the voice recorder screens 38 and 3C: converts the collected peak to a bar of 0-56 (1250, 5000 and 30000 are the corner points), applies the ballistics with fall step 2 and redraws on change. [high]
- **`0xFFF359A8`** `meter_type_set` (`sub_FFF359A8`) — Selects the TX meter 0xC2B0 (Po, SWR, ALC, COMP or multi), clears the peak while not receiving and requests a redraw. [high]
- **`0xFFF359D1`** `rtty_indicator_init` (`sub_FFF359D1`) — Switches the RTTY tuning indicator off at start-up (0xB18C = 0). [high]
- **`0xFFF359DB`** `rtty_indicator_task` (`sub_FFF359DB`) — RTTY tuning indicator. It works only in RTTY with mark 2125 Hz and shift 170 Hz, reads the mark and space peaks of the FSK decoder every 60 ms and updates two bars of 0-4; it redraws only if the RTTY decode screen 12 is shown. [high]
- **`0xFFF35AB1`** `rtty_level_to_bar` (`sub_FFF35AB1`) — Returns a mark or space level converted to 0-4 with the limits 55, 120, 180 and 230. [high]
- **`0xFFF35ACD`** `vfo_record_default` (`sub_FFF35ACD`) — Fills a 36-byte operating record with the ROM default (14.100 MHz USB, 0xFFF9C981) and adds the regional duplex offset for that frequency. [high]
- **`0xFFF35AED`** `memo_pad_reset` (`sub_FFF35AED`) — Factory reset: writes the default record to all 11 memo pad entries and sets the positions to the last entry. [high]
- **`0xFFF35B28`** `memo_pad_limit_update` (`sub_FFF35B28`) — Takes the number of entries (5 or 10) from setting 0xC2CD and limits both positions to it. [high]
- **`0xFFF35B54`** `memo_pad_store` (`sub_FFF35B54`) — MPAD write: saves the current operating record as entry 1. It looks for an entry with the same content among the first nine and shifts only the entries before it, so that no duplicates are kept. [high]
- **`0xFFF35BB5`** `memo_pad_step` (`sub_FFF35BB5`) — MPAD read, next or previous entry by direction. When leaving the normal state it saves the present record in entry 0 and returns to it after one full round; entries equal to one already seen are skipped. A changed setting between two reads is taken as a new starting point. [high]
- **`0xFFF35C5F`** `memo_pad_differs` (`sub_FFF35C5F`) — Compares memo entry n with the operating record 0xD5C1; true if they differ. [high]
- **`0xFFF35C7F`** `memo_pad_load` (`sub_FFF35C7F`) — Copies memo entry n into the operating record. [high]
- **`0xFFF35C98`** `memo_pad_save` (`sub_FFF35C98`) — Copies the operating record into memo entry n. [high]
- **`0xFFF35CB1`** `os_stub_ok_1` (`sub_FFF35CB1`) — Returns 0 and is not called anywhere; an empty member of the OS adapter in front of `os_sleep`. [med]
- **`0xFFF35CB4`** `os_sleep` (`sub_FFF35CB4`) — Adapter for the `slp_tsk` service (stub at FFF005DC); returns its result as a signed 16-bit value. [high]
- **`0xFFF35CBB`** `os_stub_ok_2` (`sub_FFF35CBB`) — Second unused function that only returns 0, placed between the sleep and the state query adapters. [med]
- **`0xFFF35CBE`** `os_task_is_waiting` (`sub_FFF35CBE`) — True if the state byte of task id in 0x135B0 is 2. The shutdown code uses it to see that the file task (0x0B) is asleep. [high]
- **`0xFFF35CCF`** `os_wake_task` (`sub_FFF35CCF`) — Adapter for `wup_tsk` with an 8-bit task id; always returns 0. [high]
- **`0xFFF35CD8`** `os_resume_task` (`sub_FFF35CD8`) — Adapter for `rsm_tsk` (stub FFF00632) with an 8-bit task id; always returns 0, no callers found. [high]
- **`0xFFF35CE1`** `os_suspend_task` (`sub_FFF35CE1`) — Adapter for `sus_tsk` (stub FFF0066E) with an 8-bit task id; always returns 0, no callers found. [high]
- **`0xFFF35CEA`** `os_wake_task_from_isr` (`sub_FFF35CEA`) — Adapter for `iwup_tsk`, the wake-up for interrupt handlers; always returns 0. [high]
- **`0xFFF35CF3`** `os_yield` (`sub_FFF35CF3`) — Calls `rot_rdq`, so that the other ready tasks of the same priority run. [high]
- **`0xFFF35CF7`** `time_slice_lock` (`sub_FFF35CF7`) — Switches the time-slice interrupt (vector 145, IER 0x87212 bit 1) off, waits until the register shows it, and returns 0. Used before data shared between tasks is changed, for example the GPS position. [high]
- **`0xFFF35D14`** `time_slice_unlock` (`sub_FFF35D14`) — Switches the time-slice interrupt on again, sets the timer's own enable bit in 0x88194, and returns 0. [high]
- **`0xFFF35D33`** `time_slice_restart` (`sub_FFF35D33`) — Stops TPU7, clears its counter 0x88196 and the pending request 145, starts it again so that a newly dispatched task gets a full slice, and returns 0. [high]
- **`0xFFF35D55`** `time_slice_isr_tail` (`sub_FFF35D55`) — End of the TPU7 interrupt: clears the request, moves the running task behind the other ready tasks (`irot_rdq`) and leaves through the kernel's dispatcher. [high]
- **`0xFFF35D6D`** `frontend_update` (`sub_FFF35D6D`) — Recalculates all frequency-dependent hardware when 0xD5AB.7 is set. It calls the ten steps described above and ends in the TX tracking code at FFF36159, which interpolates D/A channels 4 and 5 from calibration 0xD50E over the frequency. [high]
- **`0xFFF35D9B`** `freq_record_update` (`sub_FFF35D9B`) — Builds the frequency record 0x774 for the PLL code: frequency (weather channel table 0xFFF87614 in weather mode), sideband-corrected mode and RIT. During a scope sweep it uses the point frequency. It sets the inhibit bit when transmission is not allowed here or the memory is blank, and restarts DV reception if the frequency moved by 5 kHz or more in DV. [high]
- **`0xFFF35F20`** `mode_record_update` (`sub_FFF35F20`) — Second half of that record: TX mode, RTTY mark and shift, CW pitch and the transmit flag 0x782.7. [high]
- **`0xFFF35F54`** `lo_range_index` (`sub_FFF35F54`) — Returns the LO range 0-9 of a frequency by comparing it with the limits at 0xFFF85E68, or from 60 MHz with those at 0xFFF85E78; 400 MHz and above is range 9. [high]
- **`0xFFF35F84`** `lo_range_update` (`sub_FFF35F84`) — Selects the LO range word for the receive frequency (WFM adds the 10.245 MHz first IF offset). If the range changes, the receiver is blanked for 5 ms and a transfer to the Sub CPU is requested (0xD5AB b1). [high]
- **`0xFFF35FF2`** `frontend_record_init` (`sub_FFF35FF2`) — Power-up defaults of the frequency record: 14.1 MHz, USB, no RIT, RTTY mark index 2, CW pitch 600 Hz, inhibited; then calls the PLL initialisation FFF3DCF4. [high]
- **`0xFFF36059`** `rx_filter_bits_update` (`sub_FFF36059`) — Writes the nine band-pass filter bits of the current band (table offset +6) into bits 8-0 of word 0x788. [high]
- **`0xFFF36083`** `band_relay_byte_update` (`sub_FFF36083`) — Sets the relay byte 0x784 from the band table, offset +8. [high]
- **`0xFFF3609B`** `band_dac7_update` (`sub_FFF3609B`) — Writes D/A channel 7 with the value of the band (offset +9) if it differs from the last value sent. [high]
- **`0xFFF360BE`** `band_tx_bits_update` (`sub_FFF360BE`) — Sets bit 9 upwards of word 0x788 from offset +0xA of the band table; in the service mode (0xD5B7 = 1) the byte 0x88F6 is used instead. [med]
- **`0xFFF36100`** `band_rx_bits_update` (`sub_FFF36100`) — Clears bit 19 of word 0x788 and adds the receive-only bits of offset +0xB while the radio is not transmitting. [med]
- **`0xFFF36134`** `tx_tracking_init` (`sub_FFF36134`) — Resets the values remembered by the TX tracking code (0x345E = FFFF, 0x3460, 0x88F5, 0xB1CD) so that its first run writes the D/A channels. [med]
- **`0xFFF36295`** `mode_bits_update` (`sub_FFF36295`) — Sets bits 23-20 of word 0x788 from the mode table 0xFFF9C9A5 (AM, FM, DV and WFM paths differ). Bit 21 is always on in service mode and during the first 800 ms after power-up. [high]
- **`0xFFF362DD`** `frontend_startup_end` (`sub_FFF362DD`) — Ends the start-up condition 0xB1CB.7 after 800 ms and requests a new front-end update. [high]
- **`0xFFF362FF`** `frontend_words_init` (`sub_FFF362FF`) — Power-up: loads safe values into all four words (0x788 = 0x230200, 0x78C = 0x721) and sends them to the hardware at once. [high]
- **`0xFFF36356`** `dac_init_all` (`sub_FFF36356`) — Sets all twelve D/A channels to 0, except channel 8 which starts at full scale. [high]
- **`0xFFF36371`** `frontend_blank_if_needed` (`sub_FFF36371`) — Blanks the receiver for 5 ms if the coming change touches the relay byte or any bit of the filter word in mask 0x8FFBFF; the remaining bits can change silently. [high]
- **`0xFFF363A5`** `frontend_output_service` (`sub_FFF363A5`) — Sends the relay byte, the 24-bit filter word and the 16-bit control word if they differ from the last values sent. The relay byte first passes `relay_change_gate`; argument 1 skips the waiting (used at shutdown). [high]
- **`0xFFF36404`** `relay_byte_wanted` (`sub_FFF36404`) — Returns the relay byte of the band, or 0 (all relays open) while the receiver overload flag 0xD5A9.1 is set. [high]
- **`0xFFF3641A`** `relay_gate_reset` (`sub_FFF3641A`) — Sets the gate state to "no RF, nothing waiting" (0xB1CA.7). [high]
- **`0xFFF3642E`** `relay_change_gate` (`sub_FFF3642E`) — Decides whether the relay byte may change now. RF counts as gone 15 ms after the last TX envelope with drive on; until then the change waits with the old byte kept. After switching, bit 5 stays set for 20 ms as settling time. [high]
- **`0xFFF364CE`** `relay_change_prepare` (`sub_FFF364CE`) — If the band relays would change while the transmitter has drive, marks the change as waiting and lets `dac9_level_update` take the drive away first. [high]
- **`0xFFF36512`** `lo_range_record` (`sub_FFF36512`) — Only remembers the LO range value as sent (0x7A0); no hardware access. [high]
- **`0xFFF3651D`** `relay_byte_send` (`sub_FFF3651D`) — Shifts the 8-bit relay byte out and pulses strobe bit 2 of port 0x8C030. [high]
- **`0xFFF3653D`** `filter_word_send` (`sub_FFF3653D`) — Shifts out the 24-bit filter word, high byte first, and pulses strobe bit 3. [high]
- **`0xFFF36573`** `control_word_send` (`sub_FFF36573`) — Shifts out the 16-bit control word 0x78C and pulses strobe bit 4; also used directly at power-off. [high]
- **`0xFFF365A3`** `dac_write` (`sub_FFF365A3`) — Writes one D/A channel: channel number + 1, then the value, then strobe bit 5. The value is remembered in 0x3450. [high]
- **`0xFFF365D4`** `dv_frequency_remember` (`sub_FFF365D4`) — Stores the receive frequency including RIT in 0x86C when a DV call arrives (called by FFF43FC3), so that `freq_record_update` can see that the user has moved away. [high]
- **`0xFFF3661F`** `preamp_att_defaults` (`sub_FFF3661F`) — Factory reset of the 18 per-band slots 0xC1A0: preamp off on the low bands, 1 or 2 on the others. [high]
- **`0xFFF36631`** `preamp_att_load` (`sub_FFF36631`) — Loads preamp and attenuator of the current band into 0xD600 without conditions (band change). [high]
- **`0xFFF36673`** `preamp_att_store` (`sub_FFF36673`) — Stores 0xD600 for the current band. The store routine at FFF36652 is told by `FFF3F6A2` whether the state belongs to a memory, in which case nothing is saved. [high]
- **`0xFFF36683`** `preamp_att_reload` (`sub_FFF36683`) — Like the load function, but does nothing while the state belongs to a memory; it also requests a display and hardware refresh. [high]
- **`0xFFF366B6`** `preamp_set` (`sub_FFF366B6`) — Sets preamp 0-2. Switching it on turns the attenuator off. Used by the P.AMP key, CI-V 16 02 and the adjustment mode. [high]
- **`0xFFF366E3`** `attenuator_set` (`sub_FFF366E3`) — Sets or clears the attenuator bit 0xD600.5 and stores the band slot; the preamp value itself stays. [high]
- **`0xFFF366FC`** `preamp_max_level` (`sub_FFF366FC`) — Returns the number of preamp steps for a band index: 2 below 0x17 (HF and 50 MHz), 1 above it. [high]
- **`0xFFF36708`** `preamp_att_combination` (`sub_FFF36708`) — Returns an index combining band index and preamp/ATT byte: 0-2 HF off/1/2, 3 HF ATT, 4 VHF/UHF off, 5 VHF preamp (0x17-0x1B), 6 UHF preamp (0x1C+), 7 VHF/UHF ATT. [high]
- **`0xFFF36740`** `preamp_att_relays` (`sub_FFF36740`) — Puts the relay bits of that combination into word 0x788. When the receiver is off it uses the fixed pattern 0x6003 (band index below 0x17: HF and 50 MHz) or 7 (higher bands), so the receiver input stays protected in transmit. [high]
- **`0xFFF367D2`** `prio_watch_factory_off` (`sub_FFF367D2`) — Factory reset: clears the priority watch kind in 0xC103. [high]
- **`0xFFF367E2`** `prio_watch_clear` (`sub_FFF367E2`) — Clears the kind and the "on watched channel" and "found" bits without going back to the old channel. Used when FFF3EF7E replaces the operating state anyway. [high]
- **`0xFFF367FC`** `prio_watch_restore` (`sub_FFF367FC`) — After power-on: if the radio was switched off while on the watched channel, it returns to the VFO (kind 1) or to DR (kind 2). The watch itself stays active. [high]
- **`0xFFF36857`** `prio_watch_start` (`sub_FFF36857`) — Starts priority watch from the quick menu item PRIO Watch ON: leaves memory mode if necessary, chooses kind 1, or 2 in DR mode, and restarts the 5 s timer. [high]
- **`0xFFF368A8`** `prio_watch_stop` (`sub_FFF368A8`) — Ends the watch: returns from the watched channel and clears the kind. Returns true if it was active; CI-V commands that change the channel call it first. [high]
- **`0xFFF368D7`** `prio_announce_found` (`sub_FFF368D7`) — Sends mode and frequency of the watched channel on CI-V when a signal was found. [high]
- **`0xFFF368DF`** `prio_watch_blocked` (`sub_FFF368DF`) — Returns 1 when no switching may happen now: XFC monitor; certain screens (band select 06, frequency entry 07, TONE 0B, DSQL 0C, DR memory write 24, MEMORY LIST 29, voice player and recorder 36/38/3C, RX>CS 8D, TO/FROM SELECT 97/9C, DTMF direct input CF, and those of `screen_blocks_scan`); quick menus of the base screens (`quick_menu_blocks_prio`); filter width editing (0xD5A9 b6); a running SWR measurement; a keyer memory (0xA85E b7), CW text from CI-V (0xA8A3 b7) or voice memory being sent. [high]
- **`0xFFF3698E`** `prio_watch_service` (`sub_FFF3698E`) — The watch state machine, called from the main loop. It waits 5 s, goes to the watched channel, looks for a squelch opening for at least 50 ms and then checks the signal: tone squelch (CTCSS after at least 8 decision counts, DTCS after 0.34 s), voice squelch and DV (after 1 s each). A valid signal sets the found state; it ends by the pause timer, or by the resume timer after the signal is gone. TX, blocking screens and a running scan postpone everything. [high]
- **`0xFFF36BFD`** `prio_switch_channel` (`sub_FFF36BFD`) — Moves between the two channels. If the target memory is blank, it ends the watch with an error beep. [high]
- **`0xFFF36C36`** `prio_switch_core` (`sub_FFF36C36`) — Goes to the watched channel with CI-V output suppressed and the audio muted, or returns from it. Returns 1 if the target is blank. [high]
- **`0xFFF36C71`** `prio_mute_after_switch` (`sub_FFF36C71`) — Mutes 10 ms after a change, closes the squelch flag 0xD5B0 and forgets the last squelch state. [high]
- **`0xFFF36CB5`** `prio_squelch_opened` (`sub_FFF36CB5`) — Edge detector: returns 1 once when 0xD5B0 changes from closed to open (last state in 0x7A4). [high]
- **`0xFFF36CD9`** `prio_target_valid` (`sub_FFF36CD9`) — Returns 0 if the memory channel to be watched is blank; in DR mode it tests bit 7 of 0xBB6C instead. [high]
- **`0xFFF36D10`** `prio_return_to_vfo` (`sub_FFF36D10`) — Goes back from the watched channel. After a found signal the frequency is announced on CI-V first; it also removes the mute flag 0xD91F.7. Many keys and CI-V commands call it before they change anything. [high]
- **`0xFFF36D5D`** `prio_leave_watched` (`sub_FFF36D5D`) — Restores the normal state: VFO mode for kind 1, `FFF3F0DB(0,0)` for DR, and the tuner setting. [high]
- **`0xFFF36D8F`** `prio_enter_watched` (`sub_FFF36D8F`) — Counterpart: saves the TX frequency in 0x7A8 and selects the memory channel for kind 1, or leaves DR mode to the parked VFO/memory state (`FFF3F0DB(0,1)`) for kind 2. [high]
- **`0xFFF36DC8`** `prio_watch_kind` (`sub_FFF36DC8`) — Returns 0xC103 bits 7-6: 0 off, 1 VFO/memory, 2 DR. [high]
- **`0xFFF36DD6`** `prio_on_watched_channel` (`sub_FFF36DD6`) — Returns 1 while the radio is on the watched channel, with or without a signal. The tuner uses it to avoid storing settings. [high]
- **`0xFFF36DF5`** `prio_is_checking` (`sub_FFF36DF5`) — Returns 1 on the watched channel as long as no signal is found; CI-V output and the speech keys use it. [high]
- **`0xFFF36E17`** `prio_is_paused` (`sub_FFF36E17`) — Returns 1 while the watch stays on the watched channel because of a signal; the PRIO sign then blinks. [high]
- **`0xFFF36E39`** `prio_saved_tx_freq` (`sub_FFF36E39`) — Returns the TX frequency saved at 0x7A8 for CI-V 1C 03. [high]
- **`0xFFF36E42`** `prio_pause_elapsed` (`sub_FFF36E42`) — Returns 1 if the time since the signal was found (0xDA73, 100 ms) has reached the Pause Timer setting 0xC3F4, else 0; "hold" (FFFF) never ends. [high]
- **`0xFFF36E6F`** `prio_resume_elapsed` (`sub_FFF36E6F`) — Returns 1 if the time since the signal ended (0xDA72) has reached the Resume Timer setting 0xC3F5, else 0; FFFF means wait forever. [high]
