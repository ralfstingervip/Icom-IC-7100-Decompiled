# Tone scan, weather channels, front knobs, RTOS task bodies and serial interrupts

Several small subsystems that sit between the transmit sequencer and the D-STAR code:

- **Tone scan:** finds the CTCSS tone or DTCS code of a received signal (T-SCAN key).
- **Weather channels (US version):** a separate receive mode with ten fixed FM channels and an alert monitor that samples the channel every 5 s for the 1050 Hz alert tone.
- **Front knobs:** the AF volume and RF/SQL positions reported by the controller, with take-over protection after a remote change.
- **RTOS tasks:** the entry functions of tasks 1-11 and the lock and yield functions of the time slice.
- **Interrupts:** the CI-V / PC serial port (SCI2), and the enable logic of the USB-side serial port (SCI6).

## How it works

### Tone scan

State: 0xC101 b2 running, b1-0 tone type (0 repeater tone, 1 TSQL, 2 DTCS), 0xC100 b3 direction, 0xC102 tone index. It works only in FM. `tone_scan_task` runs in every main loop pass:

1. No signal for 20 ms: step to the next index (wrap at 49/50 or 103) and program the detector.
2. Signal: start the detector. CTCSS: wait until it has made 8 evaluations; DTCS: wait 340 ms.
3. Match: write the index to the operating record, beep pattern 3. With SCAN Resume off the scan ends; otherwise it pauses and continues with the same resume timers as the frequency scan.
4. No match: next index.

### Weather channels

0xBF34 = 1 is the weather mode. Entering it saves the whole operating state (0x49 bytes of 0xD3BE, 0xD407 and the D-STAR call signs), loads a default FM record with the channel frequency from 0xFFF87614, and leaving restores everything including DR mode.

| Channel | MHz | Channel | MHz |
|---|---|---|---|
| 1 | 162.550 | 6 | 162.500 |
| 2 | 162.400 | 7 | 162.525 |
| 3 | 162.475 | 8 | 161.650 |
| 4 | 162.425 | 9 | 161.775 |
| 5 | 162.450 | 10 | 163.275 |

With WX Alert on (0xBF36), the monitor (`weather_monitor_task`) interrupts normal reception for a short sample:

| 0xDB6F | Meaning | Next |
|---|---|---|
| (0xDB6D = 0) | normal reception, wait 5.2 s | sample starts: band 0x1B, FM, filter 1 are forced through the "effective" getters |
| 0 | receiver settles | 1 after 48 ms |
| 1 | look at the squelch | closed: end of sample; open: 2 |
| 2 | wait for the alert tone | end after 248 ms |
| 3 | tone present for more than 50 ms | end after 500 ms |

A tone that lasts more than 504 ms raises the alert: scans and windows stop, the radio switches to weather mode, 0xDB6C shows the WX icon and beep pattern 0x1B sounds. After a sample the audio stays muted for 50 ms (0xDB70). While sampling, the running D-STAR reception is saved and restored by the functions at 0xFFF44799-0xFFF4490E (see `M10_dv_callsigns_and_reception.md`).

### Knobs

The controller reports knob positions 0-255 in 0xB5C4 (AF) and 0xB5C5 (RF/SQL). `knob_poll` compares them every 4 ms with 0xB1EC / 0xB1ED. If the value was last set remotely (CI-V, or EMR reception), 0xD616 b7 / b6 are set and the knob is ignored until it moves by 10 steps or more. The same rule holds for both knobs while XFC is held, because XFC opens the squelch; a movement then ends the XFC state of the knobs.

### Task lock

`task_lock` disables the TPU7 slice interrupt and waits until the enable bit reads 0, so the running task cannot be switched. `task_unlock` enables it again. `task_yield` sets the timer count to one below the compare value, so the slice ends at once. Every worker task has a busy bit (0xDAE4, 0xDAE5) that the shutdown code waits for.

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| 0xC100 b3, 0xC101, 0xC102 | tone scan direction, state and type, index | FFF42300 |
| 0xD91D, 0xD91E | scan paused, detector running | FFF423C3 |
| 0xDA25, 0xDA5D | "no signal" 2 ms timer, DTCS 10 ms timer | FFF423C3 |
| 0xBF34, 0xBF35, 0xBF36 | weather mode, channel 0-9, alert on | FFF4361A |
| 0xBBB9, 0xBC02, 0xBC06, 0xBE03 | operating state, flags, DR flag and call signs saved during weather mode | FFF4361A |
| 0xDB6B-0xDB70 | tone timing active, alert raised, sampling, monitor armed, sample phase, mute after sample | FFF43863, FFF4394F |
| 0x3700, 0x3702 | sample timer, tone timer (4 ms) | FFF43863 |
| 0xB1EC, 0xB1ED | accepted AF and RF/SQL knob positions | FFF43283 |
| 0xD616 | b7 AF, b6 RF/SQL set remotely | FFF43325 |
| 0xD5BB, 0xD5BC, 0xD5BD, 0xD5BE | volume, RF power, RF gain, squelch in use | setters |
| 0xC0D1, 0xC0D2, 0xC0D3 | mic gain, key speed, CW pitch in Hz | setters |
| 0xDAE0 | USB port usable | FFF42E2D |
| 0xDAE4, 0xDAE5 | task busy bits: task 3 b0, task 4 b1, task 10 b6 / task 2 b7 | task bodies |
| 0xDAE8 | tells task 5 to go to sleep (shutdown) | FFF4306A, FFF1CC36 |

## Interfaces

- Keys: action 0x87 (T-SCAN) starts, actions 0xF9, 0xFA and 0xFB (rows 0xFFF7F91C, 0xFFF7F924, 0xFFF7F92C of table 0xFFF7F208) stop the tone scan.
- `is_weather_mode` has 70 callers; most functions refuse to work in weather mode.
- The SCI2 interrupts give every byte to the CI-V receiver (0xFFF0BE18) and to the clone receiver (0xFFF0D71F).

## Open questions

- Resolved: all task bodies called from here are documented in later parts: task 2 (`0xFFF545C5`, `distance_calc_task` in `M12_usb2_data1_ports_and_gps_position.md`), task 3 (`0xFFF5C7D2`, `near_repeater_search` in `M14_gps_memory_and_near_repeater.md`), task 4 (`0xFFF57D52`, `storage_queue_execute` in `M13_storage_task_and_histories.md`), tasks 8 & 9 (`0xFFF63D4F` `voice_write_task` / `0xFFF646A8` `voice_read_task` in `M15_voice_wav_files_and_jobs.md`), and task 11 (`0xFFF6D174` `rxlog_task`, `0xFFF6E4E3` `qsolog_task` in `M16_history_logs.md`, `0xFFF6F593` `rttylog_task` in `M16_rtty_decode_log.md`).

## Functions

- **`0xFFF4224B`** `tone_scan_key` (`sub_FFF4224B`) — Action 0x87, T-SCAN key: stops a frequency scan if one runs, otherwise starts the tone scan for the type shown on the TONE screen (0xD60F). Returns beep 1 if it runs, 2 if refused, and swallows the rest of the key press. [high]
- **`0xFFF4228C`** `tone_scan_stop_key` (`sub_FFF4228C`) — Action 0xF9: stops the tone scan, ignores the hold function of the key and returns the key beep 1. [high]
- **`0xFFF422A2`** `tone_scan_stop_touch` (`sub_FFF422A2`) — Action 0xFA: stops the tone scan with return code 4 (long beep); the rest of the press is swallowed only for touch events. [high]
- **`0xFFF422C0`** `tone_scan_stop_error` (`sub_FFF422C0`) — Action 0xFB, also used by the dial in the TONE screen: stops the tone scan, cancels a pending key hold if active, plays the error beep 2 itself and returns 0. [high]
- **`0xFFF422E4`** `tone_scan_defaults` (`sub_FFF422E4`) — Factory defaults: index 0, not running, type 0, direction up. [high]
- **`0xFFF422FF`** `tone_scan_init_stub` (`sub_FFF422FF`) — Empty initialisation function in the session start list. [high]
- **`0xFFF42300`** `tone_scan_start` (`sub_FFF42300`) — Starts a scan of tone type R1 unless the same type is already running: stops a running tone scan of another type, sets direction up, and starts only in FM on a used channel while not transmitting, tuning, measuring SWR or in XFC. Takes the tone index of the operating record and steps once (`tone_scan_next`), so the index after it is tested first. [high]
- **`0xFFF423A3`** `tone_scan_stop` (`sub_FFF423A3`) — Stops a running tone scan and requests redraw and refresh; returns whether one was running. [high]
- **`0xFFF423C3`** `tone_scan_task` (`sub_FFF423C3`) — Main loop service of the tone scan, steps described above. Does nothing while a long-press decision is pending, a question window is open, priority watch is on the watched channel (0xFFF36DD6), or weather sampling is active. [high]
- **`0xFFF42500`** `tone_scan_next` (`sub_FFF42500`) — Steps the tone index in the scan direction with wrap at the maximum of the type, clears the pause and detector flags, marks the scan running, reprograms the receiver and returns the new tone index (0xC102). [high]
- **`0xFFF42566`** `tone_scan_store_result` (`sub_FFF42566`) — Writes the found tone index into the working operating record (+7, +8 or +9 by type) and activates it. [high]
- **`0xFFF42D66`** `isr_sci2_rx` (`isr_vec_222`) — Receive and receive-error interrupt of the CI-V / PC port (vectors 222 and 223): reads data and status, clears error flags, then calls the CI-V receiver and the clone receiver. [high]
- **`0xFFF42DBA`** `isr_sci2_tx_empty` (`isr_vec_224`) — Transmit interrupt: writes the next byte of the buffer at pointer 0x2A4, position 0x2A8. After `FD` was sent it disables itself and the frame is finished. [high]
- **`0xFFF42DFF`** `isr_sci2_tx_end` (`isr_vec_225`) — Transmission complete: switches the port back to receiving with receive interrupts on and disables itself. [high]
- **`0xFFF42E2D`** `usb_port_enable` (`sub_FFF42E2D`) — Follows the USB-present state R1: on a change to 1 sets P62, clears SCI6 errors and enables its receive interrupts, and 50 ms later sets 0xDAE0 (USB usable for audio and data); on 0 switches all off. [high]
- **`0xFFF42F41`** `usb_port_state_reset` (`sub_FFF42F41`) — Clears the four state bytes 0xDAE0-0xDAE3, so that the next poll evaluates the input again. [high]
- **`0xFFF42F64`** `usb_port_poll` (`sub_FFF42F64`) — Reads input P11 (USB bus present, inferred) and passes it to `usb_port_enable`. [med]
- **`0xFFF42F72`** `usb_port_settling` (`sub_FFF42F72`) — Returns 0xDAE3, which is 1 during the 50 ms settling time; no caller found. [high]
- **`0xFFF42F7B`** `usb_port_force_off` (`sub_FFF42F7B`) — Calls `usb_port_enable` with 0; no caller found. [high]
- **`0xFFF42F80`** `task_slice_timer_init` (`sub_FFF42F80`) — Sets up TPU7 as RTOS slice timer: PCLK/4, compare 0xBFF (250 us), interrupt 145 enabled with level 1, started. [high]
- **`0xFFF42FC7`** `task1_main_radio` (`sub_FFF42FC7`) — Body of RTOS task 1. Clears busy bits and calls `cold_start` (0xFFF1B612) in an endless loop; 0xD613 tells it whether this is the first pass after reset (0) or a restart (1). [high]
- **`0xFFF42FFB`** `task2_list_search` (`sub_FFF42FFB`) — Body of task 2: sets busy bit 0xDAE5 b7, runs `distance_calc_task` (`sub_FFF545C5`, `M12_usb2_data1_ports_and_gps_position.md`: GPS/D-PRS distance and alarm calculations requested by bits in 0xF7C), clears the bit and sleeps until the next wake-up. [high]
- **`0xFFF4301D`** `task3_position_math` (`sub_FFF4301D`) — Body of task 3: runs `near_repeater_search` (`sub_FFF5C7D2`, `M14_gps_memory_and_near_repeater.md`: finds the 20 nearest repeaters within 160 km using `great_circle_distance`) under busy bit 0xDAE4 b0, then sleeps. [high]
- **`0xFFF4303D`** `task4_log_writer` (`sub_FFF4303D`) — Body of task 4: calls `storage_queue_execute` (`sub_FFF57D52`, `M13_storage_task_and_histories.md`), which works through the queue of 116-byte EEPROM/storage jobs at 0xFC4 until `sub_FFF582A0` reports nothing left, yielding between jobs; busy bit 0xDAE4 b1. [high]
- **`0xFFF4306A`** `task5_sd_card_watch` (`sub_FFF4306A`) — Body of task 5: polls the SD card state with `sub_FFF79C3D` and yields each time; sleeps when 0xDAE8 is set during shutdown. [high]
- **`0xFFF43084`** `task6_file_service` (`sub_FFF43084`) — Body of task 6: endless calls of the file service `sub_FFF5FB2F`, which waits for messages of the data queue. [high]
- **`0xFFF4308A`** `task7_file_jobs` (`sub_FFF4308A`) — Body of task 7: endless calls of `sub_FFF5F679`, a job dispatcher that waits on semaphore 6. [high]
- **`0xFFF43090`** `task8_audio_file_jobs` (`sub_FFF43090`) — Body of task 8: calls `voice_write_task` (`sub_FFF63D4F`, `M15_voice_wav_files_and_jobs.md`), which waits on semaphore 8 and runs the WAV write jobs in 0x116A9. [high]
- **`0xFFF43096`** `task9_audio_file_jobs` (`sub_FFF43096`) — Body of task 9: calls `voice_read_task` (`sub_FFF646A8`, `M15_voice_wav_files_and_jobs.md`), which waits on semaphore 12 and runs the WAV read jobs in 0x116AA. [high]
- **`0xFFF4309C`** `task10_rtty_fft` (`sub_FFF4309C`) — Body of task 10: runs the RTTY tuning-indicator FFT `rtty_spectrum_run` under busy bit 0xDAE4 b6, then sleeps. [high]
- **`0xFFF430BC`** `task11_history_logs` (`sub_FFF430BC`) — Body of task 11: runs the three SD history log writers (`rxlog_task` `0xFFF6D174`, `qsolog_task` `0xFFF6E4E3` in `M16_history_logs.md`, `rttylog_task` `0xFFF6F593` in `M16_rtty_decode_log.md`); sleeps when all three return non-zero (stopped/idle), otherwise yields and repeats. [high]
- **`0xFFF430E1`** `slice_timer_rotate` (`sub_FFF430E1`) — Clears interrupt request 145, rotates the ready queue and leaves the interrupt through the dispatcher (`0xFFF00BFB`) passing R1. Its work is done by the copy at 0xFFF35D55; no caller of this one was found. [med]
- **`0xFFF430F9`** `task_yield` (`sub_FFF430F9`) — Ends the time slice early: stops TPU7, sets its counter to compare value - 1 and starts it. [high]
- **`0xFFF4311E`** `task_lock` (`sub_FFF4311E`) — Disables the slice interrupt (interrupt enable 145) and waits until the bit reads 0. [high]
- **`0xFFF43139`** `task_unlock` (`sub_FFF43139`) — Enables the slice interrupt and the compare interrupt of TPU7 again. [high]
- **`0xFFF43156`** `isr_default_rte` (`isr_default_rte`) — Plain return from interrupt; fills every unused vector of both application vector tables. [high]
- **`0xFFF4326B`** `knob_init` (`sub_FFF4326B`) — Start values: AF position 1, RF/SQL position 0x80, and a flag that suppresses the volume overlay on the first reading. [high]
- **`0xFFF43283`** `knob_poll` (`sub_FFF43283`) — Every 4 ms compares both knob positions from the controller with the accepted ones and applies a change if `knob_accept` allows it; RF/SQL is ignored outside normal operation. [high]
- **`0xFFF43325`** `knob_accept` (`sub_FFF43325`) — Decides whether a movement of knob R1 (0 AF, 1 RF/SQL) from R3 to R2 is used at once (returns 1). While XFC is on or the value was set remotely, a movement of at least 10 steps is needed; then it ends that state, takes over the position itself and returns 0. [high]
- **`0xFFF4341F`** `knob_restore_after_xfc` (`sub_FFF4341F`) — When XFC is released, applies the present positions of the knobs that are not under remote control. [high]
- **`0xFFF43463`** `rf_sql_knob_apply` (`sub_FFF43463`) — Recalculates RF gain, requests the DSP update and sets squelch level and squelch D/A from the RF/SQL position; only the D/A part in service mode. [high]
- **`0xFFF43483`** `nr_level_set_scaled` (`sub_FFF43483`) — Sets the noise reduction level to R1 / 16 if it differs; no caller found. [high]
- **`0xFFF434A4`** `notch_position_set` (`sub_FFF434A4`) — Stores the manual notch position R1 (0-255) in 0xC19E and requests a DSP update. Called by the CI-V handler for `14 0D` (0xFFF0851F). [high]
- **`0xFFF434B6`** `mic_gain_set` (`sub_FFF434B6`) — Stores the mic gain 0xC0D1 from the knob, updates its curve and the DSP. [high]
- **`0xFFF434CD`** `rf_power_set` (`sub_FFF434CD`) — Stores the RF power 0xD5BC with redraw on a change, and keeps it as the value of the present band group in 0xC2E1. [high]
- **`0xFFF43507`** `cw_pitch_set` (`sub_FFF43507`) — Converts knob value 0-255 to the CW pitch 300-900 Hz in steps of 5 Hz (0xC0D3), recalculates the passband and updates a running sidetone. [high]
- **`0xFFF43542`** `key_speed_set` (`sub_FFF43542`) — Stores the key speed 0xC0D2 and recalculates dot, dash and break-in times. [high]
- **`0xFFF4356F`** `af_volume_set` (`sub_FFF4356F`) — Stores the volume 0xD5BB and updates beep and sidetone levels, which can be limited by the volume, and the DSP. [high]
- **`0xFFF43573`** `weather_defaults` (`sub_FFF43573`) — Factory defaults: weather mode off, channel 1, alert off. [high]
- **`0xFFF43580`** `weather_init` (`sub_FFF43580`) — Session start: arms the alert monitor if weather mode is active and clears sampling state and timers. [high]
- **`0xFFF435AA`** `is_weather_mode` (`sub_FFF435AA`) — Returns 0xBF34, 1 while a weather channel is received. [high]
- **`0xFFF435B5`** `weather_mode_leave` (`sub_FFF435B5`) — Ends weather mode: stops scan and sampling, restores the saved operating state and call signs, activates it, and returns to DR mode if it was on before and `dr_validate_from` still finds a usable access repeater. [high]
- **`0xFFF4361A`** `weather_mode_enter` (`sub_FFF4361A`) — Enters weather mode: stops scan, priority watch, keyer memory, bandwidth adjustment, RX>CS, CW auto tune, a PTT recording, the open QSO log record, voice transmission and speech, leaves DR mode, saves the operating state and call signs, loads the FM default record at 0xFFF9CC5D with the frequency of the selected channel and opens screen 0. [high]
- **`0xFFF436EB`** `weather_channel_get` (`sub_FFF436EB`) — Returns the weather channel 0-9 for the main screen. [high]
- **`0xFFF436F6`** `weather_channel_step` (`sub_FFF436F6`) — Steps the weather channel up (R1 = 1) or down with wrap, loads its frequency into both records and activates it. [high]
- **`0xFFF43730`** `weather_sample_start` (`sub_FFF43730`) — Begins an alert sample: saves the D-STAR receive state, sets 0xDB6D and 0xDB6E, blanks the receiver for 10 ms and refreshes RF, tone detector and DSP. [high]
- **`0xFFF43768`** `weather_sample_end` (`sub_FFF43768`) — Ends an alert sample: back to normal reception with restored D-STAR state, squelch marked closed and a 50 ms mute. [high]
- **`0xFFF437C5`** `weather_alert_setting_apply` (`sub_FFF437C5`) — Apply function of the WX Alert item (setting 0x100): restarts the sample timer and arms or disarms the monitor when weather mode is on. [high]
- **`0xFFF437EF`** `is_weather_alert` (`sub_FFF437EF`) — Returns 0xDB6C, the raised alert that makes the WX icon blink. [high]
- **`0xFFF437F8`** `is_weather_monitor_armed` (`sub_FFF437F8`) — Returns 0xDB6E; no caller found. [high]
- **`0xFFF43801`** `weather_mute_timeout` (`sub_FFF43801`) — Ends the 50 ms mute after a sample and refreshes audio and display. [high]
- **`0xFFF4382A`** `is_weather_sampling` (`sub_FFF4382A`) — Returns 0xDB6D; with R1 = 1 the mute time after the sample (0xDB70) counts too. [high]
- **`0xFFF43846`** `is_weather_mute` (`sub_FFF43846`) — Returns 0xDB70, the short mute after a sample. [high]
- **`0xFFF4384F`** `weather_monitor_arm` (`sub_FFF4384F`) — Arms or disarms the monitor with R1 and clears a raised alert. [high]
- **`0xFFF43863`** `weather_monitor_task` (`sub_FFF43863`) — Main loop service that starts a sample every 5.2 s in receive and runs its phases (table above). A sample is ended when WX Alert is off, during a critical SD card job (0xFFF68CCA) and on the voice recording screens. Nothing runs while the priority watch checks its channel (no signal) or CW auto tune is active; transmitting or listening on the transmit frequency (0xD5A8 b7, b6) restarts the 5.2 s. [high]
- **`0xFFF4394F`** `weather_alert_tone_task` (`sub_FFF4394F`) — Times the alert tone with 0x3702 while the squelch is open; at 52 ms extends the sample, at more than 504 ms raises the alert, switches to weather mode if necessary and plays beep 0x1B. [high]
- **`0xFFF43A28`** `effective_rx_band` (`sub_FFF43A28`) — Returns the receive band index 0xD5E9, or 0x1B (weather band) during a sample. [high]
- **`0xFFF43A3F`** `effective_display_band` (`sub_FFF43A3F`) — Returns band index 0xD5E7, or 0x1B during a sample; used by the RF D/A calculations. [med]
- **`0xFFF43A56`** `effective_mode` (`sub_FFF43A56`) — Returns the mode code from 0xD5F2, or 7 (FM) during a sample. [high]
- **`0xFFF43A6F`** `effective_mode_second_record` (`sub_FFF43A6F`) — Returns the mode code from 0xD5EB, or 7 (FM) during a sample; read by the PLL and power code at 0xFFF35D9B ff. [med]
- **`0xFFF43A88`** `effective_filter` (`sub_FFF43A88`) — Returns the filter number from 0xD5F2, or 0 (FIL1) during a sample. [high]
