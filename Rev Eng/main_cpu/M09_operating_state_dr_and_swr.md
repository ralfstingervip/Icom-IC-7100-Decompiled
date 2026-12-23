# Operating state (VFO A/B, split, duplex, DR) and the SWR graph

This part owns the "what are we tuned to" data of the radio: two 36-byte operating records, the flags for split and blank channel, and the copies that are parked while memory, DR or weather mode is active. Every frequency, mode, tone or duplex change made by the dial, the keys, CI-V or a memory recall ends in one of the commit functions here. They store the record, work out the resulting receive and transmit frequency and band, and tell the display, CI-V, speech and hardware what changed.

The first section is the SWR graph (screen 18, "SWR"). It measures SWR at 3 to 13 frequencies around the transmit frequency, one point per press of PTT, and keeps one plot per band in EEPROM.

## How it works

### Operating state, 73 + 4 bytes

| Address | Content |
|---|---|
| 0xD3BE | flags: b7 blank memory channel, b6 split |
| 0xD3BF (36 bytes) | record 0: main (receive) side |
| 0xD3E3 (36 bytes) | record 1: other VFO, or transmit side with split |
| 0xD407 | tuning step selection |
| 0xD408 | b7 call channel mode, b6 memory mode, b5 VFO B is the main side |
| 0xD409, 0xD40A | memory channel, bank |

Record (36 bytes): +0 frequency in Hz (32 bit), +4 filter (high nibble) and mode (low nibble), +5 b7 data mode, b6-5 tone type, b2-1 duplex (0 off, 1 DUP−, 2 DUP+), +6 to +9 further tone and digital squelch settings, +0x0A duplex offset in Hz (32 bit), then tone details and, from +0x16, packed D-STAR call signs. Default (0xFFF9CB09): 14.100 MHz USB in both records.

Mode codes: 0 LSB, 1 USB, 2 CW, 3 CW-R, 4 RTTY, 5 RTTY-R, 6 AM, 7 FM, 8 DV, 9 WFM.

Changes are not made in the records directly. The rule is: choose the record to edit (0xD5AE), copy it to the work copy 0xD5C1 (`state_edit_load`), change the copy, then call a commit function.

| Commit function | Used after | CI-V broadcast | Speech stopped |
|---|---|---|---|
| 0xFFF3EEC4 | frequency | frequency | yes |
| 0xFFF3EED3 | mode, filter, data mode | mode (also frequency with SSB/CW sync tuning) | only with sync tuning |
| 0xFFF3EEE5 | frequency and mode | both | yes |
| 0xFFF3EEF8 | tone, duplex, offset | none | no |
| 0xFFF3EEFF | call signs | none, nothing recalculated | no |
| 0xFFF3EF15 | memory recall, VFO/DR change | frequency, mode, TX frequency | yes |

### Copies of the state

| Copy | Address | Written |
|---|---|---|
| saved VFO state | 0xD40B (73 bytes), offsets 0xBDBB | at every change in VFO mode |
| state before DR mode | 0xBB6C (73), 0xBBB5 (4), offsets 0xBDEB | when DR mode starts or a DR priority watch leaves the VFO |
| state before weather mode | 0xBC02 and others | by `weather_mode_enter` |

DR mode has no saved copy of its own: the repeater list and the selected call signs are the source, and the record is built from them each time.

The duplex offset is remembered separately for each record and each of three band types (below 74.8 MHz, below 400 MHz, UHF) at 0xBDA3 + record * 12 + type * 4. When the frequency moves to another band type, the offset last used there comes back.

### Frequency resolution

`state_recalc` (0xFFF3F28A) derives the following values after every change:

| Result | Rule |
|---|---|
| 0x848 | simplex record with duplex: main frequency ± offset |
| 0xD5AF | 1 = that duplex frequency lies outside the receive range; duplex is then ignored for transmitting |
| transmit frequency | split: record 1; duplex: 0x848; else record 0 |
| operating frequency 0x84C | receiving: record 0; transmitting or XFC: the transmit frequency; during an SWR measurement: the measured point |
| 0xD5E5-0xD5E9 | band segment of record 0, record 1, operating, transmit and receive frequency |

The segment is an index 0-28 into the band table at 0xFFF873D0 (16 bytes per row; first word = lower limit).

| Segments | Lower limits in MHz | SWR/band slot |
|---|---|---|
| 0, 1 | 0.03, 1.6 | 0, 1 |
| 2-4 | 2, 3.4, 4 | 2 |
| 5-7 | 6, 6.9, 7.3 | 3 |
| 8 | 8 | 4 |
| 9-11 | 11, 13.9, 14.35 | 5 |
| 12 | 15 | 6 |
| 13-15 | 20, 20.9, 21.45 | 7 |
| 16, 17 | 22, 26 | 8, 9 |
| 18-20 | 30, 33, 40 | 10 |
| 21, 22 | 45, 60 | 11, 12 |
| 23, 24 | 74.8, 108 | 13 |
| 25, 26 | 129, 144 | 14, 15 |
| 27, 28 | 148, 400 | 16, 17 |

(The limits are 1 Hz off in some rows, for example 7,300,001 Hz.)

### Which record is used for what

Three 7-byte extracts (flags, mode, tone bytes +5 to +9) are made for operating (0xD5EA), receive (0xD5F1) and transmit (0xD5F8). Table 0xFFF9CBC1 says which record they come from:

| State | operating | receive | transmit |
|---|---|---|---|
| no split, any state | 0 | 0 | 0 |
| split, receiving | 0 | 0 | 1 |
| split, XFC held | 1 | 1 | 1 |
| split, transmitting | 1 | 0 | 1 |

While an antenna tuner works, the transmit and operating extracts are forced to CW to get a clean carrier. During an SWR measurement the transmit mode is RTTY.

### SWR graph

```mermaid
stateDiagram-v2
 Idle --> Point: PLOT key, clear 13 bars
 Point --> Measure: PTT, 60 ms of carrier
 Measure --> Point: PTT released, next frequency
 Measure --> Store: last point done
 Store --> Idle: write 17 bytes to EEPROM
 Point --> Idle: PLOT key again
```

The centre is the transmit frequency at the start. The step of the band is 10, 50, 100 or 500 kHz (0xFFF873C0) and the number of points 3, 5, 7, 9, 11 or 13 (0xFFF9CADE). Points outside the transmit range or in another band are skipped. The SWR is stored as a bar length 0-28; the value is updated as long as the transmitter is on. After each release the radio is tuned to the next point by itself, so the operator only presses PTT again.

A stored plot has 17 bytes: centre frequency (32 bit) and 13 bars. Fewer bars are stored centred. The EEPROM address is 0xB52D + slot * 17. Changing the step of a band erases its plot.

### Emergency channel

`emergency_state_load` (0xFFF3F790) tunes both records to **4,630.0 kHz CW** (0x46A5F0, template 0xFFF9CBD3). This is the Japanese amateur emergency frequency. It is loaded once after the emergency mode was switched on (TUNER held at power-on, only in versions with option 0xAF1C b4), after leaving weather mode, DR mode, scan and priority watch. RIT (offset cleared) and PTT Lock are switched off, and the knob assignment 0xC2B1 is set to 0 (memory).

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| 0xD5AD / 0xD5AE | record in use / record being edited | 0xFFF3E8D8, 0xFFF3E934 |
| 0xD5C1 (36) | work copy | 0xFFF3EA12 |
| 0xD9FA | load the emergency channel at the next session start | 0xFFF3F787 |
| 0xD9FB | 1 = tuning step does not follow the mode (priority watch, CI-V) | 0xFFF3ED2C |
| 0xD407 | b7-6 step mode in use, b5 = saved for the AM/FM/DV/WFM group, b4-3 saved for SSB/CW/RTTY, b2-1 saved for the other group | 0xFFF3ED2C |
| 0xBF33 | DR mode on | 0xFFF3EFFB |
| 0xD9C4 (36) | per band slot: +0 step index; 0xD9C5 = number of points for all bands | 0xFFF3E37B |
| 0x9F8 / 0x9FC / 0xA00 / 0xA04 | points, step in Hz, lower and upper edge of the graph | 0xFFF3E37B |
| 0xA0C-0xA0F | slot shown, marker bar, "frequency below / above the graph" | 0xFFF3E6A9 |
| 0xA10 | b7 shows the plot being measured, b6 refresh, b5 graph on screen | 0xFFF3E411 |
| 0xA1C (18) | measurement: centre, 13 bars, 0xA2D point, 0xA2E b7 active, b5 point done, b4 something measured | 0xFFF3E55A |
| 0xD9E8 (17), 0xD9F9 | cached plot and its slot | 0xFFF3E851 |

## Interfaces

- Callers: main dial (`M02_bands_rtty_and_main_dial.md`), keys (`M05_operating_state_keys.md`, `M05_vfo_memory_direct_entry.md`), CI-V set commands (`M02_civ_command_table_and_set_handlers.md`), memory channels (`M06_memory_channels.md`), DR lists (0xFFF4C9E2 and following).
- Out: CI-V queue functions 0xFFF06ECA-0xFFF06F1B; speech stop; 0xD5AB bits 4-7 for display, hardware, DSP and front end; `preamp_att_reload`, `tuner_recall_state`, `send_line_band_change`, `rf_power_set` for the new band.
- The transmit sequencer (0xFFF4184B) calls 0xFFF3E8D8 and 0xFFF3F28A when transmission starts or ends.

## Open questions

- Resolved: `0xBB23` is the parked 73-byte VFO/memory state saved underneath Call Channel mode by `call_mode_set` (`0xFFF2AB96`, `M06_memory_channels.md`); `dr_parked_state_after_write` (`0xFFF3F175`) updates it as well when a call channel was parked over a memory channel behind DR mode.

## Functions

### SWR graph

- **`0xFFF3E2CF`** `swr_factory_defaults` (`sub_FFF3E2CF`) — Factory reset of the SWR graph: clears steps and bar count (36 bytes), writes 18 blank plots to EEPROM and falls into the RAM initialisation. The code has two more entries that IDA did not list: **0xFFF3E307** (ends a measurement without retuning, called at session start from 0xFFF1BB6A) and **0xFFF3E31A** (RAM initialisation, called from 0xFFF1BD6B). [high]
- **`0xFFF3E37B`** `swr_load_band` (`sub_FFF3E37B`) — Selects the graph of band slot `R1`: takes the measurement buffer or the plot stored in EEPROM, and computes step, number of points and both edges of the graph. [high]
- **`0xFFF3E411`** `swr_graph_show` (`sub_FFF3E411`) — Switches the graph function on or off when the SWR screen opens or closes. Any running measurement is ended. [high]
- **`0xFFF3E443`** `swr_request_refresh` (`sub_FFF3E443`) — Sets 0xA10 b6, so the next service pass calculates the graph again. [high]
- **`0xFFF3E44D`** `swr_bar_of_freq` (`sub_FFF3E44D`) — Takes a frequency and two output flag pointers (`below`, `above`); returns the bar index (centre bar `points >> 1` if the plot is empty), or returns 0 and sets the corresponding arrow flag if outside the graph. [high]
- **`0xFFF3E4A3`** `swr_freq_of_bar` (`sub_FFF3E4A3`) — Returns the frequency of bar n: centre + step * (n − points / 2); 0 when the plot is empty. [high]
- **`0xFFF3E4C5`** `swr_is_measuring` (`sub_FFF3E4C5`) — 1 while a measurement is active (0xA2E b7). Tested in 22 places that must not disturb it. [high]
- **`0xFFF3E4D4`** `swr_point_freq` (`sub_FFF3E4D4`) — Returns 0xA30, the frequency of the point to be measured; used as transmit and operating frequency. [high]
- **`0xFFF3E4DD`** `swr_measure_start` (`sub_FFF3E4DD`) — Starts a measurement around the present transmit frequency. Returns 1 (refused) if one is running, on a blank channel, or with an invalid duplex frequency. [high]
- **`0xFFF3E53F`** `swr_measure_stop` (`sub_FFF3E53F`) — Ends the measurement and tunes back to the normal frequency. [high]
- **`0xFFF3E55A`** `swr_measure_step` (`sub_FFF3E55A`) — Core of the measurement. While transmitting for more than 60 ms it reads the SWR bar length (0xFFF35855) into the buffer; after the release it goes to the next point, skipping points that are not allowed. After the last point it stores the plot if at least one value was measured. Non-zero `R1` forces a retune and refresh. [high]
- **`0xFFF3E674`** `swr_retune` (`sub_FFF3E674`) — Applies the new point frequency (or the normal one at the end): new active record, tuning step, CI-V messages, recalculation and full refresh. [high]
- **`0xFFF3E6A9`** `swr_graph_update` (`sub_FFF3E6A9`) — Follows frequency and band: loads another plot when the band slot changes, moves the marker, and asks for a redraw if something changed. Without a stable carrier it restarts the 60 ms timer 0xDA53. [high]
- **`0xFFF3E76F`** `swr_task` (`sub_FFF3E76F`) — Main loop service, active only while the SWR screen is shown. [high]
- **`0xFFF3E851`** `swr_plot_read` (`sub_FFF3E851`) — Reads the 17-byte plot of a slot from EEPROM into the cache 0xD9E8 unless it is already there. [high]
- **`0xFFF3E87B`** `swr_plot_write` (`sub_FFF3E87B`) — Writes a 17-byte plot to EEPROM address 0xB52D + slot * 17 (and to the cache if this slot is cached), returning the EEPROM write result. [high]
- **`0xFFF3E8B1`** `swr_plot_write_jump` (`sub_FFF3E8B1`) — Branch entry for `swr_plot_write`. [high]
- **`0xFFF3E8B4`** `swr_slot_get` (`sub_FFF3E8B4`) — Returns the band slot 0xA0C of the graph; used by the settings page and by the CI-V read command. [high]
- **`0xFFF3E8BD`** `segment_to_band_slot` (`sub_FFF3E8BD`) — Returns the band slot of a segment (`band_to_setting_slot`). In radios without 70 MHz, segment 0x16 (60-74.8 MHz) counts as 0x15. [high]

### Records and copies

- **`0xFFF3E8D8`** `state_select_active` (`sub_FFF3E8D8`) — Chooses the record in use, 0xD5AD: record 1 if split is on and the radio transmits, holds XFC or measures SWR, else record 0. On a change it closes pages that edit the old record, stops speech and queues CI-V frequency and mode. [high]
- **`0xFFF3E934`** `state_edit_active` (`sub_FFF3E934`) — Sets the record to edit to the record in use (0xD5AE = 0xD5AD). [high]
- **`0xFFF3E945`** `state_edit_is_active` (`sub_FFF3E945`) — 1 when the edited record is also the record in use. [high]
- **`0xFFF3E959`** `state_set_defaults` (`sub_FFF3E959`) — Loads the default state (both VFOs 14.100 MHz USB, VFO mode), gives both records the regional duplex offset, resets the offset memory and leaves DR mode. [high]
- **`0xFFF3E9C7`** `state_set_vfo_copy_defaults` (`sub_FFF3E9C7`) — The same defaults for the saved VFO state 0xD40B and its offset memory 0xBDBB. [high]
- **`0xFFF3EA12`** `state_edit_load` (`sub_FFF3EA12`) — Copies the record to edit into the work copy 0xD5C1. [high]
- **`0xFFF3EA31`** `state_edit_store` (`sub_FFF3EA31`) — Copies the work copy back into the record. Before that it saves the old offset for its band type, or loads the regional default if none was saved. In DR mode the change goes to the DR data; in VFO mode the saved VFO state is updated too. [high]
- **`0xFFF3EAB4`** `state_vfo_restore` (`sub_FFF3EAB4`) — Return to VFO mode: loads the saved VFO state and offsets and clears the blank flag. [high]
- **`0xFFF3EADF`** `state_vfo_save` (`sub_FFF3EADF`) — Saves the state as VFO state; `R1` = 1 also saves the offsets. [high]
- **`0xFFF3EB0E`** `state_exchange_records` (`sub_FFF3EB0E`) — Exchanges record 0 and 1 with their offsets; in VFO mode also toggles "VFO B is main" and saves the state. [high]
- **`0xFFF3EB45`** `state_copy_to_edited` (`sub_FFF3EB45`) — Copies the other record over the record being edited (A=B) and saves the VFO state in VFO mode. [high]
- **`0xFFF3EB83`** `vfo_ab_refused` (`sub_FFF3EB83`) — 1 when A/B functions are impossible: blank channel, or memory/call mode without split. [high]
- **`0xFFF3EB9D`** `vfo_ab_refused_jump` (`sub_FFF3EB9D`) — Branch entry returning the same test result, used by the A=B function. [high]
- **`0xFFF3EB9F`** `vfo_exchange` (`sub_FFF3EB9F`) — Complete A/B exchange: exchanges the records, updates radio, CI-V and tuning step, ends keyer, recorder and voice transmission, and closes call sign and offset pages. Returns 1 if refused. [high]
- **`0xFFF3EBF0`** `vfo_equalize` (`sub_FFF3EBF0`) — Complete A=B: copies the record, queues CI-V messages if the displayed record changed, and recalculates. Returns 1 if refused. [high]
- **`0xFFF3EC1D`** `split_refused` (`sub_FFF3EC1D`) — Returns 1 in memory mode on a blank channel or on a scan edge channel, which has no transmit part, else 0. [high]
- **`0xFFF3EC46`** `split_set` (`sub_FFF3EC46`) — Switches split on or off: toggles 0xD3BE b6, saves the VFO state, selects the active record and queues the CI-V transmit frequency. [high]
- **`0xFFF3EC8D`** `sync_tuning_shift` (`sub_FFF3EC8D`) — SSB/CW Sync Tuning (setting 0xC2D2): when the mode changes between SSB and CW, moves the frequency by the CW pitch so that the received tone stays the same. Table 0xFFF9CB56 gives the direction: LSB to CW −, USB to CW +, CW to LSB +, CW to USB −. Returns 1 if the frequency was changed. [high]
- **`0xFFF3ED23`** `step_follow_mode_disable` (`sub_FFF3ED23`) — Writes `R1` (0 or 1) to 0xD9FB, freezing or unfreezing the tuning step selection during internal mode changes. [high]
- **`0xFFF3ED2C`** `step_follow_mode` (`sub_FFF3ED2C`) — The tuning step selection (off, programmed step, MHz) is kept separately for LSB-RTTY and for AM, FM, DV, WFM. When the mode changes to the other group its last selection is loaded; in the second group "off" is not allowed and becomes "programmed step". [high]

### Commit functions

- **`0xFFF3EDC7`** `state_store_mode` (`sub_FFF3EDC7`) — Stores a changed mode. On a blank channel it first clears the blank flag and fills the other record as well. [high]
- **`0xFFF3EDF6`** `state_store_frequency` (`sub_FFF3EDF6`) — Stores a changed frequency. A blank channel becomes valid with FM on VHF/UHF (from 74.8 MHz) and AM otherwise (mode codes 7 and 6). Runs the auto repeater functions with the old and the new frequency, and recalls the duplex offset if the band type changed. [high]
- **`0xFFF3EEC4`** `commit_frequency` (`sub_FFF3EEC4`) — Frequency change: store, stop speech, queue CI-V message, recalculate everything. [high]
- **`0xFFF3EED3`** `commit_mode` (`sub_FFF3EED3`) — Mode, filter or data mode change: applies sync tuning; without a shift it queues only the mode message, else continues in 0xFFF3EEE5. [high]
- **`0xFFF3EEE5`** `commit_frequency_mode` (`sub_FFF3EEE5`) — Change of both frequency and mode with both CI-V messages. [high]
- **`0xFFF3EEF8`** `commit_tone_duplex` (`sub_FFF3EEF8`) — Change of tone, duplex or offset: store and recalculate, no CI-V broadcast. [high]
- **`0xFFF3EEFF`** `commit_store_only` (`sub_FFF3EEFF`) — Stores the work copy without any recalculation; enough for call signs. [high]
- **`0xFFF3EF09`** `commit_weather_change` (`sub_FFF3EF09`) — Weather channel mode was entered, left or changed channel: queues CI-V frequency and mode and recalculates. [high]
- **`0xFFF3EF15`** `commit_state_loaded` (`sub_FFF3EF15`) — A complete state was loaded (memory, VFO, DR): selects the record, step and pages again, queues all three CI-V messages and recalculates. [high]
- **`0xFFF3EF3B`** `commit_refresh` (`sub_FFF3EF3B`) — Common end: `state_recalc(R1)`, `state_apply`, and 0xD5AB bits 4-7. [high]

### DR mode

- **`0xFFF3EF52`** `dr_enter_refused` (`sub_FFF3EF52`) — 1 while transmitting or holding XFC, or when no usable access repeater is selected (`dr_validate_from`); in the last case notice 0x46 is shown. [high]
- **`0xFFF3EF7E`** `dr_check_at_start` (`sub_FFF3EF7E`) — Session start: if DR mode or a DR priority watch was active but the stored FROM repeater no longer fits the list, stops the watch, returns to the VFO and clears the DR selection. [med]
- **`0xFFF3EFC1`** `dr_load_state` (`sub_FFF3EFC1`) — Builds the operating record from the selected DR repeater and call signs (`dr_from_to_operating_state`, 0xFFF4C9E8), clears split, blank, memory and call flags, and refreshes everything. [high]
- **`0xFFF3EFEA`** `dr_reload_calls` (`sub_FFF3EFEA`) — Only the destination changed: takes over the new call signs (`dr_call_signs_to_operating_state`, 0xFFF4CA6D) and stores the record without retuning. [high]
- **`0xFFF3EFF7`** `dr_store_record` (`sub_FFF3EFF7`) — Writes frequency, filter, duplex, offset and step back to the DR data (`dr_from_operating_state_back`, 0xFFF4CAAB); called from `state_edit_store`. [high]
- **`0xFFF3EFFB`** `dr_mode_set` (`sub_FFF3EFFB`) — Switches DR mode on or off. Stops scan, priority watch, keyer, recorder and voice transmission. On: parks the state, opens the DR screen, loads the DR record, shows the RIT overlay for 700 ms when RIT is on. Off: restores the parked state and screens. [high]
- **`0xFFF3F0DB`** `dr_state_swap_priority` (`sub_FFF3F0DB`) — Fast version for priority watch: exchanges VFO state and DR record without stopping anything and lets 0xFFF3C3AD handle the screens. `R2` = 1 returns to the VFO. [high]
- **`0xFFF3F175`** `dr_parked_state_after_write` (`sub_FFF3F175`) — After a memory write in DR mode: if the parked state (behind DR) is in memory mode, its copy 0xBB6C is always replaced by the new contents, whichever channel was written; if it is in call channel mode, only when its call channel (0x6A-0x6D) is the one written. If a call channel was parked over memory mode, the copy at 0xBB23 is replaced too. Bank and channel are updated in every case. [med]

### Bands, frequencies and extracts

- **`0xFFF3F228`** `state_clear_results` (`sub_FFF3F228`) — Clears band segments and calculated frequencies at session start. [high]
- **`0xFFF3F253`** `state_segments_14mhz` (`sub_FFF3F253`) — Sets all segments to the band of 14.1 MHz and loads its preamp and attenuator; used by the start that skips the normal state. [high]
- **`0xFFF3F28A`** `state_recalc` (`sub_FFF3F28A`) — Derives segments, duplex and operating frequency as described above. A changed operating frequency stops speech and queues a CI-V message. Then recalls preamp and attenuator, tuner state, SEND line and RF power of the band. `R1` = 0 skips the segments of the two records. [high]
- **`0xFFF3F3F3`** `duplex_offset_get` (`sub_FFF3F3F3`) — Returns the duplex offset of the record in use. [high]
- **`0xFFF3F409`** `duplex_offset_max` (`sub_FFF3F409`) — Returns the largest offset that can be typed: 9,999,900 Hz for kind 0, 99,999,900 Hz otherwise. [high]
- **`0xFFF3F41C`** `duplex_tx_freq` (`sub_FFF3F41C`) — Returns main frequency minus (DUP−) or plus (DUP+) the offset. [high]
- **`0xFFF3F446`** `duplex_tx_to_rx_freq` (`sub_FFF3F446`) — For a frequency entered while XFC is held in duplex: the number means the transmit frequency, so the offset is taken off again. Returns 0 if the result is outside the receive range. [high]
- **`0xFFF3F4A2`** `freq_to_segment` (`sub_FFF3F4A2`) — Searches the band table and returns the segment 0-28 of a frequency. [high]
- **`0xFFF3F4D5`** `freq_to_offset_type` (`sub_FFF3F4D5`) — Returns the band type for duplex offsets: 0 below 74.8 MHz, 1 below 400 MHz, 2 above. [high]
- **`0xFFF3F4EB`** `state_extracts_init` (`sub_FFF3F4EB`) — Fills the three 7-byte extracts with the default at 0xFFF9CBBA and initialises the AGC selection behind them. [high]
- **`0xFFF3F511`** `state_apply` (`sub_FFF3F511`) — Applies the new state: extracts, filter and passband, AGC, DV reset and RF/SQL knob. It ends in 0xFFF3CECF, which should reload the bar-setting panel when the panel group 0x36AC changes, but that code compares 0x36AC with itself, so the reload never runs in this firmware. [high]
- **`0xFFF3F546`** `state_build_extracts` (`sub_FFF3F546`) — Fills the operating, receive and transmit extracts from the records according to the table above, with the special modes for tuner and SWR measurement. Empties the CI-V CW text buffer when the transmit mode is no longer CW. [high]
- **`0xFFF3F656`** `state_record_of_side` (`sub_FFF3F656`) — Returns which record (0 or 1) belongs to operating, receive or transmit side at the moment; used by the display. [high]
- **`0xFFF3F686`** `is_blank_channel_a` (`sub_FFF3F686`) — Returns 0xD3BE b7. No caller was found for this copy. [high]
- **`0xFFF3F694`** `is_blank_channel_tx` (`sub_FFF3F694`) — Second copy returning 0xD3BE b7, used on the transmit side. [high]
- **`0xFFF3F6A2`** `is_blank_channel_rx` (`sub_FFF3F6A2`) — Third copy returning 0xD3BE b7, used by CI-V checks, keys and the preamp code. [high]
- **`0xFFF3F6B0`** `tx_freq_get` (`sub_FFF3F6B0`) — Returns the transmit frequency, including split, duplex and SWR measurement. [high]
- **`0xFFF3F6F6`** `operating_freq_calc` (`sub_FFF3F6F6`) — Calculates and returns the frequency that applies now: main record while receiving, `tx_freq_get` otherwise (or `swr_point_freq` while measuring SWR). [high]
- **`0xFFF3F726`** `power_group_of_segment` (`sub_FFF3F726`) — Returns the group for RF power: 0 HF, 1 50 MHz, 2 70 MHz (only radios with 70 MHz), 3 144 MHz, 4 430 MHz. [high]
- **`0xFFF3F752`** `tx_delay_group_of_segment` (`sub_FFF3F752`) — Identical code as a second function returning the band group for the TX Delay setting and similar times. [high]
- **`0xFFF3F77E`** `operating_freq_get` (`sub_FFF3F77E`) — Returns the stored operating frequency 0x84C. [high]
- **`0xFFF3F787`** `emergency_load_request` (`sub_FFF3F787`) — Writes `R1` (0 or 1) to 0xD9FA; when set, the emergency channel is loaded at the next session start. [high]
- **`0xFFF3F790`** `emergency_state_load` (`sub_FFF3F790`) — If requested, leaves all special modes and loads 4.630 MHz CW into both records and the saved VFO state, see above. [high]

### Checks of a clone image

- **`0xFFF3F8B9`** `image_state_check` (`sub_FFF3F8B9`) — Tests both frequencies of an operating state (`param_1`) in a newly received clone image; sets the caller's error flag (`*param_3 = 1`) if either is outside the receive range, and returns `param_2` unchanged. [high]
- **`0xFFF3F9EA`** `image_memory_check` (`sub_FFF3F9EA`) — Tests one memory channel (`bank`, `ch`, `default_ret`, `strict`, `changed_out`; 89 bytes from EEPROM). Both frequencies must be in the receive range; those of call channels 0x6A/0x6B must be in segments 23-27 (74.8 to 400 MHz), of 0x6C/0x6D in segment 28 (from 400 MHz). With `strict` (`R4`) set, an invalid channel returns 0. Otherwise it becomes blank, or gets the default for scan edges and call channels, the bitmaps for blank, select and mode are corrected, `*changed_out` is set to 1 and 1 is returned (valid channels return `default_ret`). [high]
- **`0xFFF3FBCE`** `image_aux_record_check` (`sub_FFF3FBCE`) — Tests one of eleven single records (memo pads, `param_1`); an invalid one is replaced by `vfo_record_default` and marked as changed (`*param_3 = 1`); returns `param_2` unchanged. [med]
- **`0xFFF3FD54`** `offset_remember` (`sub_FFF3FD54`) — Saves the offset of record n for the band type of its present frequency (0xBDA3). [high]
- **`0xFFF3FD80`** `offset_remember_vfo_copy` (`sub_FFF3FD80`) — The same for the saved VFO state (0xBDBB); used by M>VFO in memory mode. [high]
