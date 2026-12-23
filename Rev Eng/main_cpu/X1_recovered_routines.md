# Recovered routines, part 1 (0xFFF0059E-0xFFF1A5D0)

IDA attached 109 routines of this range to neighbouring functions, so they were missing from the function list. There are three kinds:

- **table entry points**: CI-V handlers that load one or two constants and then join the code of a neighbour. They are reached only through the descriptor table at 0xFFF7D4E0, so they show no callers;
- **shared tails**: common endings that several functions jump to, for example the register-save sequence of the kernel stubs;
- **split-off bodies**: large blocks that a small function jumps to, for example the calculation of all IF DSP command words.

This file only adds the missing entries. Protocols, tables and state machines are explained in the subsystem documents named in each group.

Conventions: CI-V set handlers get the number of data bytes in R1, read them from 0x89C5 onward and return 0 (OK), 1 (NG, but something was stopped) or 2 (NG). CI-V read builders get the write pointer of the reply in R1 and return the advanced pointer.

## Functions

### RTOS kernel (see M01_rtos_kernel_and_startup.md)

- **`0xFFF0059E`** `svc_save_context` (`sub_FFF0059E`) — Register-save sequence shared by all kernel service stubs. It pushes PSW, R14, R15, FPSW, ACC and R1-R13, raises the interrupt level, stores SP in 0x1347C for the current task, switches to the kernel stack and jumps to the service body whose address the stub put in R14; the body finds the caller's arguments in the saved frame. [high]
- **`0xFFF005DC`** `slp_tsk_entry` (`sub_FFF005DC`) — Real entry of the sleep stub `slp_tsk` (0xFFF005DB is only an alignment nop): loads body 0xFFF008A2 and enters the save sequence. Used by `os_sleep` and the worker tasks. [high]
- **`0xFFF00632`** `rsm_tsk_entry` (`sub_FFF00632`) — Real entry of the resume-task stub `rsm_tsk`, one byte after its alignment nop; selects body 0xFFF00EF7. Called from `power_on_supervisor` and `os_resume_task`. [high]
- **`0xFFF0066E`** `sus_tsk_entry` (`sub_FFF0066E`) — Real entry of the suspend-task stub `sus_tsk`, selecting body 0xFFF01050. Its only caller is the adapter `os_suspend_task`. [high]
- **`0xFFF00774`** `dtq_define` (`sub_FFF00774`) — Defines data queue R1 (1-based): stores attribute R2 at 0x13604, capacity R3 at 0x13605 and the ring address R4 in 0x134C0, zeroes the two ring counters 0x13607 and 0x13608 and clears every 32-bit slot of the ring. `kernel_create_objects` jumps here for the 50-entry queue. [high]
- **`0xFFF009CB`** `dispatch` (`sub_FFF009CB`) — Common end of the kernel services that may switch tasks. Resets SP to the kernel stack (0x13738, from 0xFFF7CC3C), sets the current task 0x135B0 to 0, lowers the interrupt level for a moment so that waiting interrupts are served, raises it again and goes on to the task selection at 0xFFF00A13. [high]
- **`0xFFF009EA`** `dispatch_idle` (`sub_FFF009EA`) — Reached when no task is ready: resets SP to the kernel stack, marks "no current task" (0x135B0 = 0), enables all interrupts with 0xFFF005F5 and jumps to the endless loop at 0xFFF004E4. The next interrupt that readies a task leads back into the dispatcher. [high]
- **`0xFFF00A13`** `dispatch_select` (`sub_FFF00A13`) — Chooses and starts the next task. It would first search the priority bitmap 0x135BC, but the group count at 0xFFF0176C is 0, so only the round-robin queue 0x134A8 is used. For a task other than the last one (0x13616) it stops TPU7, clears the counter, loads that task's slice length from the table at 0xFFF01746 + 2 * id and restarts the timer; then it sets the task state to running and restores its context with 0xFFF00602. An empty queue leads to `dispatch_idle`. [high]
- **`0xFFF00C43`** `kernel_start` (`sub_FFF00C43`) — Second half of the application reset. Clears the hook pointers 0x1359C-0x135AC, creates the kernel objects, initialises the ready queue with 11 links, then for each of the 11 tasks copies the initial state from 0xFFF0175E, takes the stack top from 0xFFF016E8 minus 0x50, builds the start context and queues the task if its state is 1. Ends in the dispatcher and never returns. [high]

### Factory adjustment (see M01_factory_adjustment.md)

- **`0xFFF0364A`** `adj_step_and_status` (`sub_FFF0364A`) — Common tail of `adj_item_next` and `adj_item_prev`: calls the item stepper 0xFFF039A5 with R1 (1 forward, 0 back) and returns 1 while an adjustment page is open (0x2C10 not 0), otherwise 0x12. [high]
- **`0xFFF036AE`** `adj_start_selected` (`sub_FFF036AE`) — Body of the start key. Takes the routine type from the record of the selected item (0xFFF7CC41 + 8 * 0x2C14); type 0 does nothing. Modifier 0x88F1 changes type 0x15 to 0x16, 5 to 6, 7 to 8, 0x18 to 0x19, 0x1A to 0x1B and 0x1C to 0x1D; modifier 0x88F2 does this only for 0x15 and 0x18. Then it starts the routine, runs its first step and plays beep 0x0F if the status 0x2C1D is still 0. Always returns 0. [high]
- **`0xFFF03979`** `adj_finish_ok` (`sub_FFF03979`) — Success branch of `adj_finish`: recalculates the SWR factors (0xFFF356FF), writes the changed calibration bytes to EEPROM, moves to the next item and plays beep 0x11. [high]
- **`0xFFF0398E`** `adj_finish_ng` (`sub_FFF0398E`) — Failure branch of `adj_finish`: reloads the item, which discards the unsaved calibration values, and plays beep 0x10. [high]

### AGC selection and beeps (see M01_operating_helpers.md, M01_lowlevel_drivers.md)

- **`0xFFF04BC4`** `agc_load_selection` (`sub_FFF04BC4`) — Loads the AGC number in use (0xD5FF) from the selection stored for the group of the present mode: 0xC193 + `mode_group`(low nibble of 0xD5F2). [high]
- **`0xFFF04BE4`** `agc_store_for_group` (`sub_FFF04BE4`) — Tail of `agc_store_selection`: writes the AGC number in use 0xD5FF to 0xC193 + R1 (mode group) unless R2 is not 0, which stands for a blank channel. [high]
- **`0xFFF05C1A`** `beep_service` (`sub_FFF05C1A`) — Main-loop entry of the beep sequencer. Does nothing unless a pattern is playing (0x89C2 b7) and the 2 ms timer 0xDA16 has reached the length of the present step (0x2A0); then it loads the next step at 0xFFF05C3A. [high]
- **`0xFFF05C3A`** `beep_next_step` (`sub_FFF05C3A`) — Restarts timer 0xDA16 and reads the next 16-bit step through pointer 0x29C; 0 ends the pattern. The low byte divided by 4 is the length in 2 ms ticks. If sound is enabled (0x2A2), bit 15 set means a tone whose pitch comes from bits 14-13 (500, 1000, 1760 or 2093 Hz, stored as Hz/10 in 0x89BF) and bit 15 clear means a pause. Requests a DSP update (0xD5AB b6). The code also has 2500 and 1900 Hz for selector values 4 and 5, which a two-bit field cannot reach. [high]
- **`0xFFF05CE1`** `beep_tone_off` (`sub_FFF05CE1`) — Switches the beep tone off: clears 0x89C2 b5 and the "tone on" flag 0x2A1 and requests a DSP update with 0xD5AB b6. Used for pauses and at the end of a pattern. [high]

### CI-V commands 05, 06, 07, 25, 26: frequency, mode, VFO (see M02_civ_command_table_and_set_handlers.md)

- **`0xFFF0784F`** `civ_05_set_frequency` (`sub_FFF0784F`) — CI-V `05`, set operating frequency. Same work as `civ_set_frequency_common`, called with the kind value 1; frequency bytes that were not sent are taken from the present frequency, or are 0 on a blank memory channel (0xD3BE b7). [high]
- **`0xFFF0785E`** `civ_set_frequency_common` (`sub_FFF0785E`) — Frequency writer for commands `00`, `05` and `25`. R1 is the number of BCD bytes, R2 not 0 fills missing high bytes with 0 instead of the present frequency, R3 is the kind (0, 1 or 2 for the three commands). Reverses the byte order, checks the range, removes the duplex offset if XFC is held, refuses in DR mode (0xBF33) and weather mode, cancels CW auto tune, stores 0xD5C1 and commits it. A running scan is stopped, for command `25` only if the change affects the scanned record; a tone scan is always stopped. Returns 0 or 2. [high]
- **`0xFFF07941`** `civ_06_set_mode` (`sub_FFF07941`) — CI-V `06`, set operating mode and filter. Joins `civ_set_mode_common` with data mode off and kind 1, so a missing filter byte selects the factory filter of that mode and a filter outside 1-3 is refused. [high]
- **`0xFFF07949`** `civ_set_mode_common` (`sub_FFF07949`) — Mode writer for commands `01`, `06` and `26`. R1 = number of bytes (2 = filter present), R2 not 0 = lenient filter handling of command `01` (values above 3 become 3, 0 or none becomes 1), R3 = data mode 0/1, R4 = kind. Translates the BCD code with 0xFFF98151, allows only filter 1 for WFM, checks data mode with `mode_allows_data`, and refuses in weather mode, in DR mode (except DV) and when leaving DV during transmission. The old form `05 00` means SSB: LSB below 10 MHz, USB from there up (not for command `26`). On a blank channel it first loads the default record. Writes 0xD5C5 and 0xD5C6 b7 and commits. [high]
- **`0xFFF07B61`** `civ_07_00_select_vfo_a` (`sub_FFF07B61`) — CI-V `07 00`: leaves weather or DR mode (and with it call-channel mode), cancels CW auto tune, scan and priority watch, and selects VFO mode with VFO A (0xFFF2AC55 with 0, 0). During a DV transmission it is refused unless VFO A is already in use, and any transmission in DR mode also gives NG. [high]
- **`0xFFF07B64`** `civ_07_01_select_vfo_b` (`sub_FFF07B64`) — CI-V `07 01`: the VFO B version of the entry before it (constant 1). During a DV transmission it is accepted only if VFO B (0xD408 b5) is already selected in VFO mode. [high]

### CI-V command 0E: scan

All scan entries return 2 in DR mode or weather mode. If CW auto tune was running they only cancel it and return 1. Otherwise they call `scan_start` (0xFFF39FB2) with the type number; the result is 0 if a scan runs afterwards, 1 if a scan was ended by the call and 2 if none started.

- **`0xFFF080E7`** `civ_0E_02_programmed_scan` (`sub_FFF080E7`) — CI-V `0E 02`: starts or toggles the programmed scan between the scan edges, `scan_start` type 1. [high]
- **`0xFFF080EB`** `civ_0E_03_df_scan` (`sub_FFF080EB`) — CI-V `0E 03`: starts the ΔF scan around the present frequency, which is type 0 of `scan_start`. [high]
- **`0xFFF080EF`** `civ_0E_12_fine_programmed_scan` (`sub_FFF080EF`) — CI-V `0E 12`: fine programmed scan; passes type 5 to the scan starter. [high]
- **`0xFFF080F3`** `civ_0E_13_fine_df_scan` (`sub_FFF080F3`) — CI-V `0E 13`: fine ΔF scan, requested with scan type 4. [high]
- **`0xFFF080F6`** `civ_0E_22_memory_scan` (`sub_FFF080F6`) — CI-V `0E 22`: scans the memory channels (type 2); `scan_start` itself refuses this outside memory mode. [high]
- **`0xFFF080F9`** `civ_0E_23_select_memory_scan` (`sub_FFF080F9`) — CI-V `0E 23`: scans only the memory channels that carry a select mark, using type 6. [high]
- **`0xFFF080FC`** `civ_0E_24_mode_select_scan` (`sub_FFF080FC`) — CI-V `0E 24`: mode select scan, i.e. memory channels with the same mode; hands type 10 to the scan starter. [high]
- **`0xFFF08191`** `civ_0E_B1_set_select_mark` (`sub_FFF08191`) — CI-V `0E B1`: sets the select-scan mark of the current memory channel with 0xFFF2AAC9(page allows memory functions, 1, 0). If a scan was running it is only stopped and 1 is returned; DR mode, weather mode and a refusal by the memory code give 2. [high]
- **`0xFFF081D3`** `civ_0E_D3_scan_resume_on` (`sub_FFF081D3`) — CI-V `0E D3`: writes 1 to the set-mode item SCAN Resume (0xC3F3), runs its apply function (item 0xC4) and returns OK. [high]

### CI-V command 0F: duplex

- **`0xFFF08247`** `civ_0F_11_dup_minus` (`sub_FFF08247`) — CI-V `0F 11`: switches split off and writes duplex code 1 (DUP-) to bits 2-1 of 0xD5C6. Refused on a blank channel, while the other VFO record is active (0xD5AD), in DR and weather mode, and during a DV transmission unless DUP- is already set. If the direction changed, the transmit-frequency message for an antenna controller is queued. [high]
- **`0xFFF0824A`** `civ_0F_12_dup_plus` (`sub_FFF0824A`) — CI-V `0F 12`: same steps and refusals for duplex code 2 (DUP+), so the transmit frequency becomes receive frequency plus offset. [high]

### CI-V command 14: setting levels

The first five entries parse the level 0000-0255, return 2 for bad BCD or a value that is too large, call the setter of the front-panel knob and request a redraw (0xD5AB b4). The next seven scale the level with 0xFFF072F3 to the item's own range, store it and run the item's apply function.

- **`0xFFF084E9`** `civ_14_09_set_cw_pitch` (`sub_FFF084E9`) — CI-V `14 09`: passes the level to `cw_pitch_set` (0xFFF43507), which turns 0-255 into 300-900 Hz in steps of 5 Hz. [high]
- **`0xFFF084F3`** `civ_14_0A_set_rf_power` (`sub_FFF084F3`) — CI-V `14 0A`: sets the RF power through `rf_power_set` (0xFFF434CD). The only one of these entries that is refused on a blank memory channel (0xD3BE b7). [high]
- **`0xFFF0850C`** `civ_14_0B_set_mic_gain` (`sub_FFF0850C`) — CI-V `14 0B`: gives the parsed level to `mic_gain_set` (0xFFF434B6), which stores 0xC0D1 and recalculates the gain curve. [high]
- **`0xFFF08516`** `civ_14_0C_set_key_speed` (`sub_FFF08516`) — CI-V `14 0C`: sets the electronic keyer speed with `key_speed_set` (0xFFF43542), which also recalculates the dot, dash and break-in times. [high]
- **`0xFFF0851F`** `civ_14_0D_set_notch_position` (`sub_FFF0851F`) — CI-V `14 0D`: stores the manual notch position in 0xC19E through 0xFFF434A4; 128 is the centre position. [high]
- **`0xFFF08567`** `civ_14_0F_set_bkin_delay` (`sub_FFF08567`) — CI-V `14 0F`: break-in delay. Scales to the item range 20-130, writes 0xC41C and applies quick item 9. [high]
- **`0xFFF0856F`** `civ_14_12_set_nb_level` (`sub_FFF0856F`) — CI-V `14 12`: noise blanker level 0-255 to 0xC414, applied as quick item 1. [high]
- **`0xFFF08577`** `civ_14_15_set_monitor_level` (`sub_FFF08577`) — CI-V `14 15`: transmit monitor level to 0xC2B4, applied as set-mode item 1. [high]
- **`0xFFF0857F`** `civ_14_16_set_vox_gain` (`sub_FFF0857F`) — CI-V `14 16`: writes the VOX gain 0xC419 and runs the callback of quick item 6. [high]
- **`0xFFF08587`** `civ_14_17_set_anti_vox` (`sub_FFF08587`) — CI-V `14 17`: writes the anti-VOX level 0xC41A; quick item 7 passes it on. [high]
- **`0xFFF0858F`** `civ_14_18_set_lcd_contrast` (`sub_FFF0858F`) — CI-V `14 18`: LCD contrast of the controller, stored in 0xC326 and applied as set-mode item 0x6A. [high]
- **`0xFFF08597`** `civ_14_19_set_lcd_backlight` (`sub_FFF08597`) — CI-V `14 19`: LCD backlight brightness, stored in 0xC327; set-mode item 0x6B sends it to the controller. [high]
- **`0xFFF08612`** `civ_14_08_set_pbt_outside` (`sub_FFF08612`) — CI-V `14 08`: sets the outer twin PBT (value number 1). Allowed only if the channel is not blank, no receive-time XFC is active, the mode has a twin PBT (0x3462 = 1) and 0xD5A9 b6 is clear. The shift is level * (2 * range + 1) / 256 - range - offset, with range 0x3467 and offset 0x3468; it is stored with `pbt_set`, then the passband, DSP and display are updated. [high]

### CI-V command 16: switching functions

- **`0xFFF08723`** `civ_16_40_set_nr` (`sub_FFF08723`) — CI-V `16 40`: noise reduction off or on (data 0 or 1, everything else is NG) through `nr_set`, which keeps a separate state for DR mode. [high]
- **`0xFFF0872C`** `civ_16_44_set_comp` (`sub_FFF0872C`) — CI-V `16 44`: speech compressor off or on with `comp_set` (0xFFF1F1E2). [high]
- **`0xFFF08734`** `civ_16_write_item` (`sub_FFF08734`) — Helper for on/off settings that are plain table items. Accepts data 0 or 1 and writes it to the address in the item table: R1 = 0 uses the quick items (0xFFF87280, applied with 0xFFF3D0C2), otherwise the set-mode items (0xFFF81D1C, applied with 0xFFF2BE08); R2 is the item number. Returns 0, or 2 for other data. [high]
- **`0xFFF08778`** `civ_16_45_set_monitor` (`sub_FFF08778`) — CI-V `16 45`: transmit monitor on or off, written as set-mode item 0 by the helper at 0xFFF08734. [high]
- **`0xFFF0877E`** `civ_16_46_set_vox` (`sub_FFF0877E`) — CI-V `16 46`: accepts 0 or 1 and switches VOX with `vox_set` (0xC0D0 b7). [high]
- **`0xFFF08786`** `civ_16_4C_set_vsc` (`sub_FFF08786`) — CI-V `16 4C`: accepts 0 or 1 and switches voice squelch control with `vsc_set` (0xC0D0 b4). [high]
- **`0xFFF0878E`** `civ_16_4F_set_twin_peak` (`sub_FFF0878E`) — CI-V `16 4F`: RTTY twin peak filter on or off, set-mode item 0xDC (0xC40B) through the table helper. [high]
- **`0xFFF08795`** `civ_16_50_set_lock` (`sub_FFF08795`) — CI-V `16 50`: lock on or off. The setting Lock Function (0xC2CC) decides whether the dial lock (0xFFF20F77) or the panel lock (0xFFF20F9F) is switched. [high]
- **`0xFFF087C6`** `civ_16_48_set_manual_notch` (`sub_FFF087C6`) — CI-V `16 48`: data 1 selects notch mode 2 (manual). Data 0 switches the notch off only if it is in manual mode now; an active auto notch (0xC0D8 = 1) stays on. [high]
- **`0xFFF087FA`** `civ_16_43_set_tsql` (`sub_FFF087FA`) — CI-V `16 43`: tone squelch. Data 1 writes tone type 2 to bits 6-5 of 0xD5C6; data 0 clears the field only if it is 2. NG on a blank channel and in DR or weather mode. [high]
- **`0xFFF087FD`** `civ_16_4B_set_dtcs` (`sub_FFF087FD`) — CI-V `16 4B`: DTCS. Works like `16 43` with tone type 3, so switching DTCS off does not disturb a repeater tone or TSQL that is set instead. [high]
- **`0xFFF09D14`** `civ_1B_01_set_tsql_tone` (`sub_FFF09D14`) — CI-V `1B 01`: looks the BCD frequency (0.1 Hz units, up to 3 bytes) up in the CTCSS table and stores the index in 0xD5C9 of the working record. Stops a tone scan if TSQL is the type being scanned (low bits of 0xC101 = 1). NG for an unknown tone, on a blank channel and in DR or weather mode. [high]

### CI-V replies and checks (see M02_civ_dispatch_and_replies.md)

- **`0xFFF0A737`** `civ_check_pbt_outside` (`sub_FFF0A737`) — Read pre-check of `14 08`. Returns 0 (allowed) if the channel is not blank, no receive-time XFC is active, 0x3462 is 1 (twin PBT exists in this mode) and 0xD5A9 b6 is clear; otherwise 1. [high]
- **`0xFFF0AB14`** `civ_put_signed_offset` (`sub_FFF0AB14`) — Writes a signed 16-bit offset as three reply bytes: the absolute value as four BCD digits, low pair first, then a sign byte (1 = negative). Returns the pointer after them; used for the RIT frequency `21 00`. [high]
- **`0xFFF0ABC9`** `civ_put_end` (`sub_FFF0ABC9`) — Shared tail of the builders of unsolicited frames: stores the end mark `FD` at the write pointer. [high]
- **`0xFFF0AE59`** `civ_read_15_05` (`sub_FFF0AE59`) — Reply to `15 05`: one byte with 0xD5B1, the final "audio open" state after squelch, tone squelch and mutes, or 0 while a weather channel sample and its mute time (0xFFF4382A with 1) are running. [high]
- **`0xFFF0AE78`** `civ_read_15_11_power` (`sub_FFF0AE78`) — Reply to `15 11`: transmit power meter, `meter_civ_value`(1) as 0000-0255 BCD. [high]
- **`0xFFF0AE7C`** `civ_read_15_12_swr` (`sub_FFF0AE7C`) — Reply to `15 12`: SWR meter, selector 2 of `meter_civ_value`. [high]
- **`0xFFF0AE80`** `civ_read_15_13_alc` (`sub_FFF0AE80`) — Reply to `15 13`: ALC meter reading, taken with selector 3. [high]
- **`0xFFF0AE83`** `civ_read_15_14_comp` (`sub_FFF0AE83`) — Reply to `15 14`: speech compression meter; the meter function is called with 4. [high]
- **`0xFFF0AE86`** `civ_read_15_15_vd` (`sub_FFF0AE86`) — Reply to `15 15`: drain voltage Vd of the power amplifier (meter selector 5). [high]
- **`0xFFF0AE89`** `civ_read_15_16_id` (`sub_FFF0AE89`) — Reply to `15 16`: drain current Id of the power amplifier, the last meter selector (6). [high]
- **`0xFFF0AF5D`** `civ_read_14_0F_bkin_delay` (`sub_FFF0AF5D`) — Reply to `14 0F`: break-in delay 0xC41C, scaled from its range 20-130 to 0-255. [high]
- **`0xFFF0AF63`** `civ_read_14_12_nb_level` (`sub_FFF0AF63`) — Reply to `14 12`: sends the noise blanker level 0xC414 as two BCD bytes. [high]
- **`0xFFF0AF69`** `civ_read_14_15_monitor_level` (`sub_FFF0AF69`) — Reply to `14 15`: transmit monitor level from 0xC2B4 in the usual 0000-0255 form. [high]
- **`0xFFF0AF6F`** `civ_read_14_16_vox_gain` (`sub_FFF0AF6F`) — Reply to `14 16`: returns the VOX gain stored in 0xC419. [high]
- **`0xFFF0AF75`** `civ_read_14_17_anti_vox` (`sub_FFF0AF75`) — Reply to `14 17`: returns the anti-VOX level kept in 0xC41A. [high]
- **`0xFFF0AF7B`** `civ_read_14_18_lcd_contrast` (`sub_FFF0AF7B`) — Reply to `14 18`: LCD contrast setting 0xC326 converted by `civ_scale_to_255`. [high]
- **`0xFFF0AF81`** `civ_read_14_19_lcd_backlight` (`sub_FFF0AF81`) — Reply to `14 19`: LCD backlight setting 0xC327 converted to a BCD level. [high]
- **`0xFFF0AFC5`** `civ_read_14_08_pbt_outside` (`sub_FFF0AFC5`) — Reply to `14 08`: takes the outer PBT shift of the present mode and filter (`pbt_ptr`(1)), adds range 0x3467 and offset 0x3468 and converts it to a level: (shift * 256 + 128) / (2 * range + 1), so that 128 is the centre. [high]

### Cloning and ICF files (see M02_clone_and_icf_files.md)

- **`0xFFF0C2B3`** `clone_rx_reset` (`sub_FFF0C2B3`) — Empties the clone receiver: write index 0x2AC and read index 0x3F4 of the byte ring, frame length 0x3F8, record length 0x3FC and the first byte of the frame buffer 0x8ACC all become 0. [high]
- **`0xFFF0C933`** `clone_serial_service` (`sub_FFF0C933`) — The serial half of `clone_poll`: processes received bytes (0xFFF0C95B), handles errors, starts the next frame, finishes a sent dump and runs the delayed start of a radio-to-radio transfer, in that order. Returns the result of the first step. [high]
- **`0xFFF0CE5A`** `clone_send_first_record` (`sub_FFF0CE5A`) — Dump state E3: selects the address range with `clone_range_init`, builds the first E4 frame in 0x8B1D and starts sending it. The start disables the SCI2 receiver and its interrupts, clears the error flags, enables the transmit interrupts and writes the first byte to TDR (0x88253); the interrupt continues from pointer 0x2A4 and count 0x2A8. [high]
- **`0xFFF0CF1E`** `clone_send_next_record` (`sub_FFF0CF1E`) — Dump state E4: advances to the next record with `clone_range_next`, which turns the command into E5 after the last range, builds that frame and starts SCI2 with the same register sequence as the first record. [high]
- **`0xFFF0CFAD`** `clone_stream_finish` (`sub_FFF0CFAD`) — Dump finished: clears the "stream running" flag 0x387 b6 and the address 0x37C and sets 0x385 b4, which makes `clone_after_send` close the transfer. [high]
- **`0xFFF0D71F`** `clone_rx_byte` (`sub_FFF0D71F`) — Receive interrupt part of the clone receiver. R1 = byte, R2 = SCI2 status. If overrun, framing or parity error is flagged (mask 0x38) it sets the error bit 0x385 b6 and discards the unfinished frame; otherwise it stores the byte in the 193-byte ring at 0x2B0 and wraps the write index 0x2AC. [high]
- **`0xFFF0DB2F`** `icf_file_task` (`sub_FFF0DB2F`) — State machine (0x8B70) that loads or saves an ICF file, one step per call; the states are listed in M02_clone_and_icf_files.md. Loading (0x8B6F = 1) reads lines of up to 0x51 characters, checks `33930001`, `#MapRev=`, `#EtcData=` and `#CD=` and calculates the MD5 digest in a first pass, then rewinds and stores the records in a second pass; at the end it validates the image, restores EEPROM byte 0x1CD33 and plays beep 0x11 (good) or 0x14 (bad). Saving looks for the folder, checks for an existing file, writes the header, the data lines and the `#CD=` line. A card-full or write error deletes the file and opens notice 0x2A or 0x28. If 0xDAE6 is set, the unfinished file is closed and deleted at once. [high]
- **`0xFFF0E516`** `user_tx_band_search` (`sub_FFF0E516`) — Searches the 30 user transmit band edges. R1 = frequency, R2 = table of lower/upper edge pairs (u32 Hz). Returns the index of the first used pair whose upper edge is not below the frequency, with bit 7 set if the frequency is below its lower edge or no pair was found (then the index is 30). [high]

### Message windows and D-STAR ticker (see M03_dial_and_message_windows.md, M03_dstar_ticker_and_position_window.md)

- **`0xFFF111EE`** `msg_window_render` (`sub_FFF111EE`) — Fills the window area of the display map for the open message (id 0x410). Derives the window type 1-7 from the message number and class in table 0xFFF7DEDC and writes it to 0xB50C, the message number to 0xB50D and the touched button to 0xB50E, then calls the window's own draw function (record +8) if there is one. For the position window (number 0x55) it finally calls `scroll_position`. [high]
- **`0xFFF118FE`** `position_window_task` (`sub_FFF118FE`) — Periodic work of the received-position window. Takes over the sender's name when the background search has finished, runs the blink phases of the time (counter and phase in 0x8D73, 640 ms on and 360 ms off) and steps the text phases: call sign and name, then the message, then stop. A blank call sign or a blank message is skipped. [high]
- **`0xFFF11E36`** `ticker_render` (`sub_FFF11E36`) — Draws the D-STAR ticker line into the display map: visible flag 0xB573 = 1, label code from table 0xFFF985EB by text type 0x2C39 in 0xB578 b7-5, and b4 when the held call is shown (level 0x2C38 = 1). Copies call sign (0xB58E) and name or message (0xB579) with their lengths from the buffers of the received call, message, repeater or transmit call, and the scroll position to 0xB59C. [high]

### IF DSP link and voice audio (see M03_if_dsp_link.md)

- **`0xFFF128B2`** `dsp_build_all_words` (`sub_FFF128B2`) — Main body of `dsp_build_commands`. Calculates the 22 command words at 0x474-0x4C8 from settings and operating state: transmit and receive mode with bandwidth (22), flags (00) filtered by the capability table 0xFFF985F9, auxiliary flags (01), passband (20 or 21), RF gain and AGC (23), noise blanker (24), manual notch (25), gains (27), tone controls (40), CW pitch and RTTY (41), volumes (42), beep (43), speech (48), VOX (49), audio levels (4A), recorder (4B), noise reduction (4C), monitor (4D), CW tuning (4E), RX HPF/LPF (4F), CTCSS/DTCS (61) and DTMF (62). Ends in `dsp_send_changed`, which transmits only the words that differ. [high]
- **`0xFFF138C8`** `dsp_send_rx_blanking` (`sub_FFF138C8`) — Sends command word 01 at once when the receive blanking flag 0xD5A9 b7 has changed: takes the last sent word 0x4D4, puts the flag into bit 0 and, if the word differs, stores and sends it. This gives bit 0 of word 01 its meaning. [high]
- **`0xFFF138F1`** `dsp_send_speech_stop` (`sub_FFF138F1`) — Stops the speech synthesiser in the DSP: takes the last sent word 48 (0x500) with the phrase number (bits 15-8) and bits 21-16 cleared, sets the request flag 0x36E8 so that the word is sent even if unchanged, starts the busy wait (0x36DE = 1, timer 0xDA38 = 0) and goes to `dsp_send_changed`. [high]
- **`0xFFF13E9E`** `audio_set_record_id` (`sub_FFF13E9E`) — Sets the id that is written into recorded audio blocks. If R1 differs from 0x8D90 it stores the new id and restarts the sequence number 0x2CC4 at 0, with interrupts disabled because the block interrupt uses both. [high]
- **`0xFFF13ED1`** `audio_play_queue_reset` (`sub_FFF13ED1`) — With R1 = 0 empties the playback queue in external RAM (read and write index 0x0701CBB6/0x0701CBB8 = 0) and withdraws the playback release 0x11AF2, with interrupts disabled. Any other argument does nothing. [high]
- **`0xFFF13EFC`** `audio_record_enable` (`sub_FFF13EFC`) — Stores R1 in 0x8D92, which allows (1) or stops (0) the interrupt that puts recorded blocks into the queue. Used by the recorder's flow control. [high]

### DTMF and number editor (see M03_dtmf_nvram_cw_keying.md, M03_text_entry.md)

- **`0xFFF1425C`** `dtmf_menu_item_hidden` (`sub_FFF1425C`) — Tells the quick menu whether a row of the DTMF list must be hidden. Item codes 0x56-0x65 are the 16 memories (24 bytes each from 0xBF37) and give 1 if the memory is blank, else 0; 0x66 (Direct Input) always gives 0 and any other code 1. The sixteen small blocks at 0xFFF14278 are the cases of its jump table. [high]
- **`0xFFF16CF0`** `numeric_clear` (`sub_FFF16CF0`) — Clears both fields of the open number editor (0x60C and 0x62A, length 0x64C), for formats 0-5 only. R1 = 0 fills them with zeros and blanks the leading zeros for display, other values fill them with spaces. Marks the entry as changed (0x64E) and puts the cursor on the first digit. [high]

### Keyer and hardware refresh (see M03_dtmf_nvram_cw_keying.md, M04_keyer_levels_and_audio_control.md)

- **`0xFFF17A96`** `keyer_civ_ring_init` (`sub_FFF17A96`) — Session start: empties the ring for CW text received over CI-V. Read index 0xA8A0 and write index 0xA8A1 become 0, the free count 0xA8A2 becomes 64 and all flags in 0xA8A3 are cleared. [high]
- **`0xFFF17ABA`** `keyer_locate_counter` (`sub_FFF17ABA`) — Searches the keyer memories 1-4 for the `*` that marks the contest number. Stores the memory number in 0xA859 (0 = none) and the zero-based position of the character in 0xA85A (0xFF = none). [high]
- **`0xFFF17F4A`** `keyer_civ_ring_step` (`sub_FFF17F4A`) — Plays the CW text ring. While a gap is running it waits, while a character is being sent it requests the next dot or dash; otherwise it takes the next byte from 0xA85F: `^` suppresses the gap before the next character, a space (or an empty ring) gives a gap of 7 dots, or 6 after a character, and other characters are looked up in the Morse table and sent, with a 2-dot gap first if another character came directly before. When the ring is empty it is also reset. [high]
- **`0xFFF188D4`** `ref_dac_step` (`sub_FFF188D4`) — Moves the reference oscillator D/A (0x880C0, copy 0x345C) toward REF Adjust x 4 by at most 127 counts per call and clears the request 0xD5AB b2 when the target is reached. In adjustment mode the target comes from calibration byte 0xD507 instead of 0xC2E6. [high]
- **`0xFFF18FC0`** `tx_keying_flags_update` (`sub_FFF18FC0`) — Updates the three keying flags for the DSP in 0xAA3A while the transmit sequencer allows keying (0xDA85 b1): b7 CW key (modes CW and CW-R with key 0xD5A9 b5), b6 RTTY mark/space from input P2.4 with polarity setting 0xC40E (not during an SWR measurement), b5 the 1750 Hz burst in FM (0xD5A8 b3). While RTTY text is sent by the radio itself, or 0xDA7B b0 is set, b6 is left alone and the other two are cleared. Every change requests a DSP update. [high]
- **`0xFFF1967D`** `temporary_mute_pulse_done` (`sub_FFF1967D`) — Clears 0xD5B6, the one-time request for the IF blanking bit of command word 00, after `dsp_send_flags` has sent it. [high]
- **`0xFFF1979A`** `mod_level_curve_acc` (`sub_FFF1979A`) — Converts modulation level R1 (0-255) with the curve {0, 128, 255} to {50, 100, 200} (tables 0xFFF88B58 and 0xFFF88B5E) and returns the scaled byte. Shared by the ACC and DATA level functions. [high]
- **`0xFFF197C7`** `mod_level_curve_usb` (`sub_FFF197C7`) — Converts USB modulation level R1 (0-255) with its own curve, {0, 128, 255} to {0, 100, 150} (tables 0xFFF88B64 and 0xFFF88B6A), returning the scaled byte so USB can be turned down to zero. [high]
- **`0xFFF19A8E`** `remote_mic_merge_keys` (`sub_FFF19A8E`) — Merges the key codes of the two remote microphone inputs into the button matrix. Each code has two bytes: bit 7 of the first is PTT, the second holds the key as column (bits 6-4) and four row bits (low nibble). Clears 0xAA3F-0xAA42 and sets the row bits at the place given by the column, for the Main Unit code 0xAA47/0xAA48 and, if 0xB5B9 b3 is set, for the controller code 0xB5C6/0xB5C7. The two PTT bits go to 0xAA43 b7 and 0xAA44 b7, but not with PTT Lock on (0xC2C0) or in weather mode. A change of 0xB5B9 b3 requests a hardware refresh. [high]

### RTTY spectrum and filter centre (see M04_filter_fft_and_utility_library.md)

- **`0xFFF1A272`** `rtty_spectrum_history_add` (`sub_FFF1A272`) — Takes a new 53-point spectrum (R1) for display. With the RTTY decode screen (0x12) open it replaces the oldest row of a history at 0x2D6E and corrects the 53 running sums at 0x2DA4; it always copies the new values unchanged to 0xAA4F and requests a redraw if that screen is open. The history has only one row and nothing reads the sums, so no averaging takes place here. [high]
- **`0xFFF1A406`** `rtty_spectrum_take_new` (`sub_FFF1A406`) — Passes the published spectrum 0xAAB9 to the display copy when data are valid (0xAAF0) and the counter 0xAAEE differs from the last one taken, 0xAAF1. [high]
- **`0xFFF1A5D0`** `filter_centre_calc` (`sub_FFF1A5D0`) — Calculates the audio centre of the passband in Hz from filter group R1 and bandwidth R2: CW gives the CW pitch 0xC0D3, RTTY the mark frequency plus half the shift from table 0xFFF8AF76 (1360 to 2340 Hz), AM 0, all others 1500. For CW and RTTY with a bandwidth above 500 Hz the result is rounded to a multiple of 25 Hz. [high]
