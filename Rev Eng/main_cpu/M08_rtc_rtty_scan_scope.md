# Clock, FSK decoder, scan and spectrum scope

Four independent functions of the RX610 firmware that follow each other in the ROM:

- the **real-time clock**: an I2C clock chip whose 1 Hz output triggers the reading of date and time;
- the **FSK (RTTY) decoder**, which runs completely in the interrupt of TPU4 at about 6.1 kHz and works on the receiver audio from A/D unit 2;
- the **scan engine** for VFO, memory, DR and weather channels;
- the **spectrum scope** (SCOPE page), which sweeps the receiver over 61 points and draws the S-meter values.

## How it works

### Real-time clock

The chip is driven by the bit-banged I2C routines at `FFF02C47`-`FFF02FF7`. All bytes go least significant bit first. The command bytes fit a Seiko S-35390A type: device code 0110, a 3-bit register number and the R/W bit. This part name is an inference, not a text in the firmware.

| Command (write/read) | Register | Use |
|---|---|---|
| `06` / `86` | status 1 | 2 = 24 h mode, 3 = reset with 24 h mode; read bit 7 power-on, bit 6 battery low |
| `46` | status 2 | `10` = frequency output on INT2; 0 at power-off |
| `56` | INT register 2 | 1 = 1 Hz |
| `26` / `A6` | date and time, 7 BCD bytes | year, month, day, weekday, hour, minute, second |
| `76` / `F6` | free register | origin of the time: `AA` set by hand, `CC` set by GPS, 0 after a reset |

Initialisation waits 500 ms after power-up. If the chip reports power loss or the values are impossible, it is reset. After that the 1 Hz signal at IRQ15 is polled (no interrupt), and each second the time is read into `0xD907`-`0xD90D`.

### FSK decoder

`rtty_sample_isr` runs on TPU4 compare match B (vector 128, 2007 counts of 12.288 MHz = 6122.6 Hz; the phase steps are calculated for 6120 Hz). It only delivers the mark/space level; the characters are assembled by the 1 kHz interrupt of TPU8 (vector 151, 22 ticks per bit, see `M02_bands_rtty_and_main_dial.md`):

1. Two conversions of A/D unit 2 are added. The value also goes to the spectrum of the RTTY decode screen.
2. Up to three delay filters (list at `0x880`, chosen for the mark and shift frequency) form the band filter.
3. The level is normalised to +-100 by the largest of the last eight samples.
4. Two square-wave I/Q correlators (one for mark, one for space) sum over 72 samples (11.8 ms).
5. Mark minus space passes a moving average of eight and a comparator with hysteresis +-`0x369A`. The result is the data bit `0xD919`.

Every 91 steps (about 60 ms) the peak outputs of both correlators are kept for the tuning indicator.

### Scan

`0xC101` b7 = scanning, b6-3 = type. The low two bits of the type are the group, bit 2 a variant.

| Type | Scan | Type | Scan |
|---|---|---|---|
| 0 | delta-F | 4 | fine delta-F |
| 1 | program scan | 5 | fine program |
| 2 | memory | 6 | select memory |
| 3 | DR (repeater list) | 7 | weather channels |
| 10 | memory, same mode only | | |

`scan_service` runs in the main loop. After each step it waits a settle time and a dwell time, then looks for an open squelch:

| Row (`0xFFF9CA31`) | Mute | Settle | Dwell SLOW | Dwell FAST | Used for |
|---|---|---|---|---|---|
| 0 | no, 10 ms and 50 ms settle after a jump | 20 ms | 40 ms | 20 ms | small steps |
| 1 | yes, longer after a jump | 50 ms | 100 ms | 50 ms | big steps |
| 2 | no, 10 ms and 50 ms settle after a jump | 10 ms | 80 ms | 40 ms | fine scan |
| 3 | yes | 50 ms | 100 ms | 50 ms | memory, DR, weather |

When a signal is found, voice squelch, tone squelch and DV signal are checked first. With "resume" off the scan ends there. Otherwise it pauses, and continues after the Pause Timer or the Resume Timer. A fine scan never stops; while the squelch is open it only slows down.

### Spectrum scope

The scope is a sweep of the normal receiver. `0x8F9` = 1 means that the scope has taken over the receiver frequency; `freq_record_update` (FFF35D9B) then uses the point frequency from `scope_point_frequency`. For each of 61 points the code waits 7 ms (steps below 5 kHz), 15 ms, or 50 ms for the first point, and stores a bar height of 0-15. A short press of the scope key makes one sweep and holding it for 0.8 s sweeps continuously.

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| `0xD907`-`0xD90D` | BCD date and time | `rtc_read_all` |
| `0xD90E`, `0xD910`, `0xD911` | chip present, init done, origin mark | `rtc_init_task` |
| `0x369C`, `0x369E` | mark and space level | `rtty_sample_isr` |
| `0xC100` | b7-5 delta-F span, b4 direction up, b2-1 range P1-P3 | `scan_load_program_edges`, `scan_df_span_get` |
| `0xC104`, `0xC105`, `0xC106`, `0xC107` | last memory scan type, mode for mode-select scan, DR direction, delta-F centre | `scan_start` |
| `0x888`, `0x88C` | lower and upper scan edge | `scan_load_df_edges` |
| `0xD91D`, `0xD91E`, `0xD5C0` | paused, checking a signal, step now | `scan_service` |
| `0xC3F2`, `0xC3F3`, `0xC3F4`, `0xC3F5` | scan speed, resume on/off, Pause Timer, Resume Timer | `scan_service` |
| `0xFFF85EB4` | delta-F spans 5, 10, 20, 50, 100, 500 kHz, 1 MHz | `scan_df_span_get` |
| `0x8AC`-`0x8FA` | scope running, continuous, first, position, wait, centre, 61 points at `0x8BC` | `scope_task` |
| `0xC0FF`, `0xFFF8CCC6` | scope step index; 0.5, 1, 2, 5, 10, 20, 25 kHz | `scope_span_key` |

## Interfaces

- Keys (action numbers in table `0xFFF7F208`): 66 PROG, 67 MEMO, 68 delta-F, 69 FINE, 6A SELECT, 6B SPAN, 6C DR scan, F8 stop scan, 63 scope start, 64 scope recall, 65 scope step.
- CI-V: 0E (scan start, stop, span) calls `scan_start` and `scan_stop`; scan results are announced through `FFF06EED`, `FFF06F1B`, `FFF06EFF`.
- Edges of the program scan come from memory channels 100-105.
- The clock is set by the menu editor and by the GPS code `FFF4957B`.

## Open questions

- Resolved: `0xC100` bit 3 is the **tone-scan direction** (`dial_tone_scan_direction` `0xFFF0FBFC` and `tone_scan_next` `0xFFF42500`, `M10_tone_scan_weather_knobs_tasks.md`); bit 0 is confirmed unused anywhere in the Main CPU firmware.
- Answered: types 1 and 2 of `FFF407CE` are CTCSS and DTCS of the tone decoder (`M09_timers_tone_decoder_tx_request.md`); the voice squelch test is `FFF18C80`/`FFF18C84`.

## Functions

- **`0xFFF39293`** `rtc_buffer_default` (`sub_FFF39293`) — Sets the date and time buffer to 00-01-01 00:00:00 with weekday 0, used before the chip has been read. [high]
- **`0xFFF392A5`** `rtc_hw_init` (`sub_FFF392A5`) — Power-up part of the clock: default time, IRQ15 (pin P65) as a polled falling-edge input with its interrupt disabled, and a start delay of 500 ms. [high]
- **`0xFFF39314`** `rtc_init_task` (`sub_FFF39314`) — Runs once after the delay. It clears the I2C bus with 7 bytes FF and tries status register 1 up to ten times. It then selects 24 h mode, reads the origin mark and the time, resets the chip if power was lost or a field is out of range, and finally switches on the 1 Hz output. [high]
- **`0xFFF3942F`** `rtc_is_ready` (`sub_FFF3942F`) — Returns 0xD910, set when the initialisation has run; the clock display and the file code test it. [high]
- **`0xFFF39438`** `rtc_standby` (`sub_FFF39438`) — Before power-off: switches the 1 Hz output off (status 2 = 0) and disables the IRQ15 input. [high]
- **`0xFFF39460`** `rtc_reset` (`sub_FFF39460`) — Writes 3 to status register 1: reset with 24 h mode. [high]
- **`0xFFF3947F`** `rtc_set_24h` (`sub_FFF3947F`) — Writes 2 to status register 1, which selects 24 h mode without a reset. [high]
- **`0xFFF3949C`** `rtc_read_mark` (`sub_FFF3949C`) — Reads and returns the free register F6 byte that tells how the clock was set last. [high]
- **`0xFFF394BC`** `rtc_write_mark` (`sub_FFF394BC`) — Writes the origin mark to the free register and to its copy 0xD911. [high]
- **`0xFFF394DF`** `rtc_enable_int2` (`sub_FFF394DF`) — Writes 0x10 to status register 2 so that INT2 gives the selected frequency. [high]
- **`0xFFF39501`** `rtc_select_1hz` (`sub_FFF39501`) — Writes 1 to INT register 2: the output pulses once per second. [high]
- **`0xFFF39516`** `rtc_poll_second` (`sub_FFF39516`) — Main-loop poll: when the IRQ15 request flag 0x8704F is set, clears it, reads the time again and restarts the sub-second counter 0x36F4. [high]
- **`0xFFF3953F`** `rtc_read_all` (`sub_FFF3953F`) — Reads the seven time bytes with command A6 (ACK after each, NACK at the end) into 0xD907 and requests a redraw. [high]
- **`0xFFF395B7`** `rtc_time_source` (`sub_FFF395B7`) — Returns the quality of the time: 0 not ready, 1 running but never set, 2 set from a GPS RMC sentence (mark CC), 3 set from ZDA or by hand (mark AA). The GPS code uses it to decide on automatic correction. [high]
- **`0xFFF395DA`** `rtc_get_time` (`sub_FFF395DA`) — Copies the time without the flag bits of the chip (for example only 6 bits of the hour). Used by the clock display, the clock editor, CI-V and the file dates. [high]
- **`0xFFF39626`** `rtc_set_time` (`sub_FFF39626`) — Writes seven BCD bytes to the chip and stores the origin mark: CC if the second argument is not 0 (GPS RMC sentence), AA otherwise (ZDA sentence or set by hand). [high]
- **`0xFFF396A3`** `rtc_colon_flag` (`sub_FFF396A3`) — Returns `0xD90F` (set to 1 in `rtc_hw_init` `0xFFF392A5` and never cleared anywhere in the firmware); the clock display tests it to show the colon. [high]
- **`0xFFF396AC`** `rtty_decoder_init` (`sub_FFF396AC`) — Start-up values of the FSK decoder: stopped, threshold 25, A/D rest value 0x200. The start routine that programs filter and tones follows at FFF396C9. [high]
- **`0xFFF39841`** `rtty_decoder_stop` (`sub_FFF39841`) — Marks the decoder as stopped. If A/D unit 2 was in its RTTY mode, it also disables the TPU4 interrupt, returns the converter to normal use and stops the RTTY spectrum. [high]
- **`0xFFF39871`** `rtty_sample_isr` (`isr_vec_128`) — Interrupt of TPU4 compare match B, about 6120 times per second. It reads the audio sample, feeds the RTTY spectrum, runs the delay filters and both correlators, decides the data bit and collects the level peaks as described above. The register is advanced by 2007 counts each time; the normal A/D scan is paused during the interrupt. [high]
- **`0xFFF39A0F`** `rtty_tone_to_phase` (`sub_FFF39A0F`) — Converts a tone in Hz and returns the 16-bit phase step of the correlator: f x 65536 / 6120. [high]
- **`0xFFF39A1B`** `rtty_normalize` (`sub_FFF39A1B`) — Automatic gain: divides the filtered sample by the largest absolute value of the last eight and returns the result scaled to +-100. [high]
- **`0xFFF39A5F`** `rtty_correlate` (`sub_FFF39A5F`) — One tone detector. A phase counter gives two square waves 90 degrees apart, the signed samples are added in groups of four, and an 18-group window is kept as a running sum. The magnitude is estimated as the sum plus half the difference of both parts. [high]
- **`0xFFF39AF5`** `rtty_data_level` (`sub_FFF39AF5`) — Returns the present data bit 0xD919 (1 = mark) for the character receiver FFF0F141. [high]
- **`0xFFF39AFE`** `rtty_set_threshold` (`sub_FFF39AFE`) — Sets the hysteresis of the comparator (0x369A), taken from the RTTY decode threshold setting. [high]
- **`0xFFF39B07`** `rtty_mark_level` (`sub_FFF39B07`) — Returns the mark level 0-255 for the tuning indicator; 7000 is full scale. The ROM shares one body for both levels. [high]
- **`0xFFF39B0A`** `rtty_space_level` (`sub_FFF39B0A`) — Returns the space level 0-255 from 0x369E, scaled in the same way. [high]
- **`0xFFF39BC9`** `scan_prog_short` (`sub_FFF39BC9`) — Short press of the touch key PROG: leaves the scope page if it is open, starts or stops the program scan via `scan_toggle`, and returns the beep code with 1 mapped to 0 (no beep). The key handler body at FFF39B2E arms it with a hold time of 0.8 s. [high]
- **`0xFFF39BE4`** `scan_prog_short_mic` (`sub_FFF39BE4`) — Identical 0-argument callback for the other entry into that handler (parent argument 0, hold time 0.5 s), returning the beep code with 1 mapped to 0. [high]
- **`0xFFF39BFF`** `scan_prog_hold` (`sub_FFF39BFF`) — Holding PROG opens the range menu 0F (P1-P3); error beep if it has no entries. [high]
- **`0xFFF39CB3`** `scan_memo_short` (`sub_FFF39CB3`) — Short press of the touch key MEMO: starts the memory scan type used last (0xC104) via `scan_toggle` and returns the beep code with 1 mapped to 0. Armed by the handler body at FFF39C18. [high]
- **`0xFFF39CD5`** `scan_memo_short_mic` (`sub_FFF39CD5`) — Copy of the 0-argument MEMO callback for the parent's argument-0 path with the 0.5 s hold time, returning the beep code with 1 mapped to 0. [high]
- **`0xFFF39CF7`** `scan_memo_hold` (`sub_FFF39CF7`) — Holding MEMO opens menu 10 with MEMO, SEL-MEMO and MODE-SEL; returns beep code 4, or 2 if opening the menu fails. [high]
- **`0xFFF39D11`** `key_scan_df` (`sub_FFF39D11`) — Action 68, delta-F scan key "F". It arms `scan_df_short`, or stops a running scan; error beep while transmitting, tuning or plotting SWR, or if another scan type was running. [high]
- **`0xFFF39D8D`** `scan_df_short` (`sub_FFF39D8D`) — Short press of the F key: toggles scan type 0 via `scan_toggle` and returns the beep code with 1 mapped to 0. [high]
- **`0xFFF39D98`** `key_scan_dr` (`sub_FFF39D98`) — Action 6C: toggles the DR scan (type 3) via `scan_toggle` and returns its beep code. [high]
- **`0xFFF39D9B`** `scan_wx_toggle` (`sub_FFF39D9B`) — Entry of `scan_toggle` with type 7, the weather channel scan; returns its beep code. [high]
- **`0xFFF39D9D`** `scan_toggle` (`sub_FFF39D9D`) — Starts the given scan type if nothing runs, stops the scan if it is of the same group, and stops with an error beep if it is another one; returns the resulting beep code (1 or 2). For DR it first makes the FROM field active. The recorder and log code are told about a start. [high]
- **`0xFFF39DF8`** `key_scan_fine` (`sub_FFF39DF8`) — Action 69: switches a running delta-F or program scan between normal and fine; error beep without a scan. [high]
- **`0xFFF39E20`** `key_scan_select_refused` (`sub_FFF39E20`) — Action 6A on the VFO scan page: only an error beep. [high]
- **`0xFFF39E33`** `scan_toggle_variant` (`sub_FFF39E33`) — Restarts the running scan with variant bit 2 inverted and returns the beep code. [high]
- **`0xFFF39E46`** `scan_start_with_beep` (`sub_FFF39E46`) — Starts a scan and returns 1 if it is running afterwards, otherwise 2. [high]
- **`0xFFF39E5C`** `key_scan_span` (`sub_FFF39E5C`) — Action 6B: next delta-F span (seven values); error beep during a scan of another kind. [high]
- **`0xFFF39EB9`** `scan_span_changed` (`sub_FFF39EB9`) — Redraws and, if a delta-F scan is running, calculates its edges again around the old centre. [high]
- **`0xFFF39EDF`** `scan_stop_ok` (`sub_FFF39EDF`) — Stops the scan and returns beep code 1. [high]
- **`0xFFF39EE5`** `key_scan_stop` (`sub_FFF39EE5`) — Action F8 and the common reaction of many keys and dials during a scan: ends priority watch on the watched channel, stops the scan, swallows the rest of the key press and returns error beep code 2. [high]
- **`0xFFF39F0D`** `scan_defaults` (`sub_FFF39F0D`) — Factory reset: span 10 kHz, range P1, direction up, memory scan type 2, DR direction 1. [high]
- **`0xFFF39F4C`** `scan_init` (`sub_FFF39F4C`) — Start-up: clears the working state and, if a scan was running at power-off, requests its first step and loads its edges again. [high]
- **`0xFFF39FB2`** `scan_start` (`sub_FFF39FB2`) — Starts scan type n. It refuses program scan in memory mode, delta-F on a blank channel, memory scan outside memory mode, and any scan during TX, tuning, SWR plot or call channel. It loads the edges, lets FFF3C45E show the SCAN page 9 if the second argument is set, and makes the first step. [high]
- **`0xFFF3A0B5`** `scan_read_prog_edges` (`sub_FFF3A0B5`) — Reads both edges of the selected range from memory channels 100+2n and 101+2n and orders them. [high]
- **`0xFFF3A10F`** `scan_load_program_edges` (`sub_FFF3A10F`) — Loads those edges into 0x888/0x88C and renews their texts. [high]
- **`0xFFF3A11E`** `scan_load_df_edges` (`sub_FFF3A11E`) — Edges centre +- span for the delta-F scan, each corrected at the band limits. Argument 0 takes the present frequency as the new centre 0xC107. [high]
- **`0xFFF3A174`** `scan_df_span_get` (`sub_FFF3A174`) — Returns the delta-F span in Hz from table 0xFFF85EB4. [high]
- **`0xFFF3A18B`** `scan_stop` (`sub_FFF3A18B`) — Stops any scan: clears 0xC101.7, announces frequency and mode, recalls the tuner state and refreshes the hardware. Returns true if a scan was running; almost every operating function calls it. [high]
- **`0xFFF3A1B3`** `scan_announce` (`sub_FFF3A1B3`) — Reports the new state on CI-V: frequency, for memory scans also the mode, and the TX frequency for memory scans or while 0xD3BE.6 is clear, but never for weather channels. [high]
- **`0xFFF3A1F7`** `scan_dial_allowed` (`sub_FFF3A1F7`) — Returns 0 only when XFC monitoring is active on a split state (0xD3BE.6) outside a memory scan; the dial code then leaves the scan alone. [med]
- **`0xFFF3A224`** `scan_dr_step_allowed` (`sub_FFF3A224`) — Returns 0 while a DR scan has to wait because FFF57C7C(3) reports the repeater list as busy. [high]
- **`0xFFF3A24B`** `scan_service` (`sub_FFF3A24B`) — Main-loop state machine of the scan. It does nothing while a key hold, a question, a scan-blocking screen or menu, or priority watch is active. It handles the paused state (pause and resume timer), the check of a found signal (tone squelch: CTCSS 8 decision counts or DTCS 0.34 s; voice squelch and DV 1 s) and the timing of the next step. [high]
- **`0xFFF3A52A`** `scan_next_step` (`sub_FFF3A52A`) — Makes one step with the function for the group: memory, DR, weather or VFO. If the step function reports that nothing is left to scan, the scan is stopped with an error beep. [high]
- **`0xFFF3A59C`** `scan_step_vfo` (`sub_FFF3A59C`) — Step of program and delta-F scan. The step size follows the tuning step (table 0xFFF9CA23); a fine scan uses 50 Hz steps, and 10 Hz while the squelch is open. At an edge it continues at the other one, with a longer settle time. Returns 1 if the frequency cannot move (then `sub_FFF3A52A` stops the scan), else 0. [high]
- **`0xFFF3A690`** `scan_step_memory` (`sub_FFF3A690`) — Searches the next memory that is not blank, below channel 100, selected if type 6, and with the reference mode if type 10. Returns 1 if there is no other channel. [high]
- **`0xFFF3A786`** `scan_step_dr` (`sub_FFF3A786`) — Next repeater of the DR scan through FFF4CB7D; returns 1 to stop the scan when the list of repeaters to scan is empty (FFF4CB7D returned 0), else 0 (setting 0xC101 b7 and dwell row 3 when 0x896 is 0). [high]
- **`0xFFF3A7DD`** `scan_step_wx` (`sub_FFF3A7DD`) — Next weather channel in the scan direction (FFF436F6); always returns 0. [high]
- **`0xFFF3A7FA`** `scan_set_dwell` (`sub_FFF3A7FA`) — Loads settle and dwell time from the table row and mutes the audio for 10 ms if the row asks for it; after a jump over an edge the settle time becomes 50 ms. [high]
- **`0xFFF3A888`** `scan_squelch_opened` (`sub_FFF3A888`) — Returns 1 once when the squelch opens during a scan (last state in 0x890). [high]
- **`0xFFF3A8D3`** `scan_is_stepping` (`sub_FFF3A8D3`) — Returns 1 while a scan is running and neither paused nor locked by 0x897; priority watch then waits. [high]
- **`0xFFF3A8FA`** `scan_tx_freq_report_needed` (`sub_FFF3A8FA`) — Returns 1 for memory scans or when the argument is 0; CI-V output uses it to decide whether the TX frequency is also sent. [med]
- **`0xFFF3A919`** `scan_edge_texts_update` (`sub_FFF3A919`) — Formats both edges of the selected range as text at 0x898 and 0x8A2. Called after a memory write too, since channels 100-105 hold the edges. [high]
- **`0xFFF3A94D`** `scan_edge_text_copy` (`sub_FFF3A94D`) — Copies edge text 0 or 1 to the panel buffer and replaces the dots by the panel's narrow dot code 9. [high]
- **`0xFFF3A970`** `scan_menu_current_item` (`sub_FFF3A970`) — Returns the scan menu item that corresponds to the present range (83-85), or in memory mode to the last memory scan type (86-88). [high]
- **`0xFFF3A9FB`** `scan_start_range` (`sub_FFF3A9FB`) — Selects range P1-P3 from the menu row, loads its edges, toggles the program scan and returns the resulting beep code. The row filter of the scan menus is the body before it, FFF3A9BD. [high]
- **`0xFFF3AA45`** `scan_start_memory_type` (`sub_FFF3AA45`) — Translates the menu row to scan type 2, 6 or 10, toggles that scan and returns the resulting beep code. [high]
- **`0xFFF3AA82`** `scan_pause_elapsed` (`sub_FFF3AA82`) — True if the scan has stayed on a signal longer than the Pause Timer (0xDA70 against table 0xFFF8CCA2). [high]
- **`0xFFF3AAAF`** `scan_resume_elapsed` (`sub_FFF3AAAF`) — True if the signal has been gone longer than the Resume Timer (0xDA6F against table 0xFFF8CCB8). [high]
- **`0xFFF3AADC`** `key_scope_start` (`sub_FFF3AADC`) — Action 63: stops a running sweep (returning beep code 4); otherwise arms a single sweep for a short press and a continuous one for 0.8 s hold, returning beep code 1 (or 2 if blocked). [high]
- **`0xFFF3AB3E`** `scope_single_sweep` (`sub_FFF3AB3E`) — Short press callback: one sweep. The hold callback FFF3AB43 (continuous sweep, beep code 4) is merged into this function. [high]
- **`0xFFF3AB5C`** `key_scope_span` (`sub_FFF3AB5C`) — Action 65: next step width and restart of the sweep in the same way, returning beep code 1 (or 2 if refused during transmission). [high]
- **`0xFFF3ABC5`** `key_scope_recall` (`sub_FFF3ABC5`) — Action 64: arms `scope_recall_center` for a hold of 0.8 s when a sweep has been made and none is running, returning beep code 1 (or 2 if refused). [high]
- **`0xFFF3AC07`** `scope_recall_center` (`sub_FFF3AC07`) — Tunes the receiver back to the centre frequency of the last sweep and returns beep code 3. [high]
- **`0xFFF3AC26`** `scope_defaults` (`sub_FFF3AC26`) — Factory reset: scope step index 0 (0.5 kHz). [high]
- **`0xFFF3AC31`** `scope_clear_points` (`sub_FFF3AC31`) — Clears the 61 points and marks both centre frequencies as unknown. [high]
- **`0xFFF3AC4C`** `scope_init` (`sub_FFF3AC4C`) — Start-up reset: not running, receiver not taken over, no restart request, points empty. [high]
- **`0xFFF3AC5E`** `scope_start` (`sub_FFF3AC5E`) — Starts a sweep, single or continuous, unless the radio transmits, tunes or plots SWR. With the second argument it only tests if that is possible. A running scan is stopped. Returns 1 if possible or started, 0 if blocked. [high]
- **`0xFFF3ACD7`** `scope_stop` (`sub_FFF3ACD7`) — Ends the sweep, returns the receiver to the operating frequency and refreshes everything. [high]
- **`0xFFF3AD03`** `scope_take_receiver` (`sub_FFF3AD03`) — Takes over or releases the receiver (0x8F9) and recalculates the passband, which is different during a sweep. [high]
- **`0xFFF3AD28`** `scope_restart_if_open` (`sub_FFF3AD28`) — Restarts the sweep in the same mode if the scope page is open, for example after a frequency change by another function; if it cannot run, it clears the picture. [high]
- **`0xFFF3AD60`** `scope_task` (`sub_FFF3AD60`) — Main-loop part of the scope. After the waiting time it stores the level of the present point and goes to the next one; after 61 points it stops or begins again. Priority watch and weather mode suspend the sweep. [high]
- **`0xFFF3ADF7`** `scope_begin_sweep` (`sub_FFF3ADF7`) — Starts at point 0 with the present centre frequencies, one with RIT for the marker and one without. [high]
- **`0xFFF3AE1C`** `scope_set_point` (`sub_FFF3AE1C`) — Tunes to the next point: mutes the audio, chooses the waiting time and requests a front-end update. [high]
- **`0xFFF3AE65`** `scope_center_with_rit` (`sub_FFF3AE65`) — Returns the receive frequency including RIT, without RIT during TX or XFC, and -1 on a blank channel. [high]
- **`0xFFF3AEAF`** `scope_center` (`sub_FFF3AEAF`) — Returns the receive frequency without RIT, or -1 on a blank channel. [high]
- **`0xFFF3AEC4`** `scope_marker_position` (`sub_FFF3AEC4`) — Returns position 0-62 of the marker for the present frequency in the picture (0 and 62 = outside at the left or right), or 0xFF if there is no picture. [high]
- **`0xFFF3AF15`** `scope_point_frequency` (`sub_FFF3AF15`) — Frequency of the present point: centre + (n - 30) x step. Returns 1 and uses 10 kHz if it would lie below 10 kHz; `freq_record_update` then inhibits the receiver. [high]
- **`0xFFF3AF6F`** `scope_snap_to_center` (`sub_FFF3AF6F`) — For steps below 5 kHz: returns the centre of the sweep when the input frequency lies within the swept range (so small dial movements do not shift the picture), otherwise returns the input frequency unchanged. [high]
