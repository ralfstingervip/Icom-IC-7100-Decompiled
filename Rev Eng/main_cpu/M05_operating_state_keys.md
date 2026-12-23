# Key handlers: mode, filter, tuning step, tone, locks, PBT, notch, RIT

This file covers the action handlers and small get/set helpers that change *how* the radio receives and transmits on the current frequency: operating mode and DATA mode, IF filter FIL1-FIL3, tuning step and MHz step, repeater tone type and the 1750 Hz burst, DIAL/PANEL/MIC lock, SPEECH, twin-PBT and RIT knob assignment, auto/manual notch, RIT. The DR key is here too because it switches the operating mode between VFO/memory and DR.

The handlers are reached through the action table described in `M05_voice_history_dr_keys.md` (key code -> action number -> handler, short and long press callbacks, beep codes). Several helpers are also used by CI-V commands (0xFFF07xxx-0xFFF0Axxx), so a CI-V command and a key change the same variables.

## How it works

### Changing the VFO record

Frequency, mode, filter, tone and duplex live in a 36-byte VFO record. Two records exist (0xD3BF, 0xD3E3); 0xD5AD selects the active one. Every handler follows the same pattern:

1. `sub_FFF3E934` - take the active record as the one to edit (0xD5AE = 0xD5AD).
2. `sub_FFF3EA12` - copy it to the work area at 0xD5C1.
3. change fields in the work area;
4. write back with the store routine that fits the change: `sub_FFF3EED3` (mode/filter/data), `sub_FFF3EEF8` (tone/duplex flags), `sub_FFF3EEC4` (frequency), `sub_FFF3EEE5` (frequency and mode).

Work area fields used here:

| Address | Field |
|---|---|
| 0xD5C1 u32 | frequency, Hz |
| 0xD5C5 b7-4 / b3-0 | filter 0-2 (FIL1-3) / mode code |
| 0xD5C6 b7 | DATA mode |
| 0xD5C6 b6-5 | tone: 0 off, 1 TONE, 2 TSQL, 3 DTCS |
| 0xD5C6 b2-1 | duplex: 0 simplex, 1 DUP-, 2 DUP+ |
| 0xD5C6 b0, 0xD5C7 b7 | DTCS polarity bits |

Mode codes and groups (table 0xFFF98286, two bytes per mode: group, filter set):

| Code | Mode | Group | Filter set (+1 for SSB when DATA is on) |
|---|---|---|---|
| 0, 1 | LSB, USB | 0 SSB | 0 (1 = SSB-D) |
| 2, 3 | CW, CW-R | 1 CW | 2 |
| 4, 5 | RTTY, RTTY-R | 2 RTTY | 3 |
| 6 | AM | 3 AM | 4 |
| 7 | FM | 4 FM | 5 |
| 8 | DV | 5 DV | 6 |
| 9 | WFM | 6 WFM | 7 |

### Selecting a mode (`mode_select`, 0xFFF2076D)

- The radio remembers per band (table 0xFFF873D4, 16 bytes per band edge) the filter for every filter set (0xC115), whether CW and RTTY were on the reverse side (0xC12D) and whether DATA was on (0xC136). `mode_store_band_memory` saves this before and after each change. Factory filters: FIL2 everywhere, FIL1 for FM, FIL3 for DV (0xFFF9B564).
- Choosing another group restores those remembered values. SSB always starts with LSB below 10 MHz (`freq <= 9999999`) and USB from there up.
- Choosing the same group again toggles LSB/USB, CW/CW-R, RTTY/RTTY-R.
- The key-driven callers pass `skip = 1`: modes disabled in the MODE select setting (0xC2DA[group] = 0) are skipped, up to 7 tries, unless the current memory channel itself uses that mode.

### Tuning step state (0xD407)

Bits 7-6: 0 normal (10 Hz or 1 Hz), 1 = kHz step "TS", 2 = MHz step. A second copy is kept in bits 4-3 or 2-1 depending on bit 5, so that two contexts keep their own value. The kHz step size is stored per mode group in 0xC177[group]. 0xC0CF b6 = 1 Hz tuning.

### Locks and SPEECH

One physical key is SPEECH/LOCK. Setting 0xC2CB decides which function is the short press; the other one is the 0.5 s hold. Setting 0xC2CC decides whether LOCK means the dial (0xC0CF b4) or the panel (0xC0CF b3); the two are exclusive. The HM-151 microphone has its own lock bit (0xC0CF b2). A change shows a 1 s notice (overlay 5, notice number in 0xAEFC: 1/2 PANEL LOCK ON/OFF, 3 panel locked reminder, 4/5 DIAL LOCK, 6/7 MIC LOCK, 8 mic locked reminder).

### Knob assignment

The inner BANK/M-CH knobs can act as memory selector, twin PBT or RIT. The assignment is 0xC2B1 (0 memory, 1 PBT, 2 RIT) or 0xC2B2 in DR mode. Switching RIT on borrows the knob: the old value is kept in 0xAB0A and comes back when RIT is switched off.

### Notch

0xC0D8: 0 off, 1 auto, 2 manual. Table 0xFFF9B5BE holds the modes allowed per group as a bit mask (b0 auto, b1 manual): SSB 3, CW 2, RTTY 2, AM 3, FM 1, DV and WFM 0. For SSB and AM the settings 0xC2D0 / 0xC2D1 further restrict what the key cycles through (table 0xFFF9B604: auto only, manual only, auto and manual).

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| 0xC115[45] | remembered filters per band (8 per band), sideband and DATA flags follow at 0xC12D / 0xC136 | `mode_store_band_memory` |
| 0xFFF9B564 | factory content of that block | `mode_memory_load_defaults` |
| 0xD5E5, 0xD5E6, 0xD5E7 | band index of the first, second and current frequency | `band_index_get` |
| 0xFFF9B591 / 0xFFF9B598 | mode-grid button -> group and back (WFM and DV are swapped) | `mode_grid_button` |
| 0xFFF9B59F | next group / "has a reverse side" per group | `mode_next_group`, `mode_toggle_reverse` |
| 0xFFF9B5AD | base mode code per group 0,2,4,6,7,8,9 | `mode_select` |
| 0xC2DA[7] | mode enabled in the MODE select setting | `mode_select_allowed` |
| 0xC177[7] | kHz tuning step index per mode group | `step_select_button` |
| 0xD5A8 | b7 transmitting, b6 XFC monitor, b5 up/down held, b3 1750 Hz burst, b0 locked PTT | all guards |
| 0xC0CF | b0 NR, b1 NB, b2 mic lock, b3 panel lock, b4 dial lock, b6 1 Hz step | lock functions |
| 0xC2B1 / 0xC2B2 / 0xAB0A | knob assignment VFO / DR / saved | `knob_assign_*` |
| 0xC112 / 0xD0F8 | RIT on, normal / DR; offset 0xC113 / 0xD0F9 (s16) | `rit_*` |
| 0xC159 | twin-PBT shifts, 2 bytes per filter, 3 filters per filter set | `pbt_clear_current` |
| 0xC19A[4], 0xC19E | manual-notch width per group (SSB, CW, RTTY, AM); manual-notch position 0-255, 128 = centre | `notch_width_*`, 0xFFF214F3 |
| 0xD3BE b7 / b6 | blank memory channel shown / split on | guards |

## Interfaces

- In: action table 0xFFF7F208; CI-V handlers (mode 0xFFF07938, 0xFFF099E7, step 0xFFF0832A, notch 0xFFF087C3 and 0xFFF09B14, RIT 0xFFF0A5A9, speech 0xFFF08385 and 0xFFF083D1); popup dial code 0xFFF100DD-0xFFF10C32.
- Out: VFO store routines 0xFFF3EEC4-0xFFF3EEF8, DR mode switch `sub_FFF3EFFB`, scan stop `sub_FFF3A18B`, priority watch stop `sub_FFF368A8`, speech generator 0xFFF3D0F0-0xFFF3DAA5, overlays `overlay_show` (0xFFF24EDF, `M05_main_screen_display.md`).
- 0xD5AB bits: 0x10 redraw, 0x20 hardware refresh (0xFFF1832D, includes the LEDs), 0x40 update the IF DSP commands (0xFFF1268F), 0x80 recalculate the RF front end (0xFFF35D6D).

## Open questions

- Resolved: `0xE9DF` is set to 1 by `dv_unit_set_present` (`sub_FFF4DC97`, `M12_dstar_dv_state_and_calls.md`) when the DV unit is detected.
- Resolved: `0xAF1C b2` is the 1750 Hz tone-burst option bit in the per-unit 32-bit destination word (`0xAF1A..0xAF1D`, EEPROM `0x1FBE1` / Sub CPU `0xD941-0xD944`, `M06_main_loop_and_region.md`).

## Functions

- **`0xFFF204C8`** `mode_memory_load_defaults` (`sub_FFF204C8`) — Copies the 45-byte factory table 0xFFF9B564 (filter, reverse and DATA memories per band) to 0xC115; used by the settings reset. [high]
- **`0xFFF204DA`** `band_index_get` (`sub_FFF204DA`) — Returns the band-table index 0xD5E5 for argument 1, 0xD5E6 for 2, else the current one 0xD5E7. [high]
- **`0xFFF20503`** `filter_factory_default` (`sub_FFF20503`) — Returns the factory filter 0-2 for a mode code and DATA flag on the band chosen by the third argument (`band_index_get`), read from 0xFFF9B564[band group * 8 + filter set]. Used by the CI-V mode command. [high]
- **`0xFFF20532`** `filter_remembered_get` (`sub_FFF20532`) — Returns the remembered filter for mode and DATA flag on the current band from 0xC115, limited to 2. [high]
- **`0xFFF20567`** `data_mode_remembered_get` (`sub_FFF20567`) — Returns the remembered DATA on/off flag for a mode on the current band from 0xC136; 0 for modes without DATA (0xFF in the map 0xFFF9B5B4: only LSB, USB, AM and FM have a slot). [high]
- **`0xFFF2059A`** `mode_grid_open_key` (`sub_FFF2059A`) — Action 4C, touch on the mode field of the main screen: arms `mode_grid_open`. [high]
- **`0xFFF205AD`** `mode_grid_open` (`sub_FFF205AD`) — Opens screen 3, the mode selection grid. [high]
- **`0xFFF205B6`** `mode_store_band_memory_current` (`sub_FFF205B6`) — Two-byte entry that sets the argument to 0 (current band) and falls into 0xFFF205B8: remember filter, reverse side and DATA flag of the work record. [high]
- **`0xFFF205B8`** `mode_store_band_memory` (`sub_FFF205B8`) — For a non-blank channel stores, for the band chosen by the argument, the filter in 0xC115, "is reverse" for CW/RTTY in 0xC12C + band*2 + group, and the DATA flag in 0xC136. In DR mode the filter is also copied to 0xD0FB. [high]
- **`0xFFF2066D`** `mode_grid_button` (`sub_FFF2066D`) — Action 4D, a button of the mode grid: maps item 0xAAFB through 0xFFF9B591 to a mode number in key order (5 WFM, 6 DV) and calls `mode_select(number, 0)`, then closes the grid on release. Refused on a blank channel, in DR mode, while transmitting in DV, and for DV when 0xE9DF is 0 (no DV unit). [high]
- **`0xFFF206F8`** `mode_grid_close` (`sub_FFF206F8`) — Release callback after a mode button: closes screen 3 if it is still showing. [high]
- **`0xFFF2070A`** `mode_select_allowed` (`sub_FFF2070A`) — Returns 1 if the mode group is enabled in 0xC2DA; a disabled group is still allowed when the current memory or call channel (loaded with `sub_FFF2B0F0` into 0xD54E) or its split half uses that mode. [high]
- **`0xFFF2076D`** `mode_select` (`sub_FFF2076D`) — Core mode change: argument 1 = mode number in key order (0-4 as the mode group, 5 WFM, 6 DV; map 0xFFF9B598), argument 2 = skip disabled modes. Same group toggles the reverse/sideband variant; another group restores the band's remembered reverse side, DATA flag and filter (SSB: LSB up to 9999999 Hz, USB above). Stores the band memory, writes the record back with `sub_FFF3EED3` and speaks the mode when MODE SPEECH (0xC3E8) is on or speech is running. [high]
- **`0xFFF208AD`** `mic_mode_key` (`sub_FFF208AD`) — Action 3A, MODE key of the HM-151 microphone: short = next mode, 0.5 s hold = reverse/sideband. Same refusals as the grid button. [high]
- **`0xFFF208FF`** `mode_next_group` (`sub_FFF208FF`) — Steps from the current mode group to the next one in key order (table 0xFFF9B59F, wrapping at 6 = DV, or at 5 = WFM when there is no DV unit) and selects it, skipping disabled modes. [high]
- **`0xFFF20941`** `mode_toggle_reverse` (`sub_FFF20941`) — Hold function of the mic MODE key: re-selects the current group, which swaps LSB/USB, CW/CW-R or RTTY/RTTY-R (returns beep 4); error beep (2) for groups without a second side. [high]
- **`0xFFF20979`** `data_mode_key` (`sub_FFF20979`) — Action 4E, DATA button of the mode grid: on a non-blank channel toggles bit 7 of 0xD5C6 for modes that support DATA (`sub_FFF0E4BE`), remembers it, stores the record and closes the grid on release (returns 1, else 2); still speaks the mode when MODE SPEECH (0xC3E8) is on or speech is running. Swallows touch with error beep 2 on a blank channel. [high]
- **`0xFFF209F8`** `data_mode_close_grid` (`sub_FFF209F8`) — Release callback of the DATA button: closes screen 3 if showing. [high]
- **`0xFFF20A0A`** `dr_key` (`sub_FFF20A0A`) — Action AF, DR key. Ends any priority-watch pause; while a scan or priority watch runs it only stops them (error-tone return 2). Otherwise turns DR mode on (`sub_FFF3EFFB(1)`, after the check `sub_FFF3EF52`) or off (beep 4); with the RX>CS overlay shown it removes that first. Refused during TX or when 0xE9DF is 0. [high]
- **`0xFFF20A88`** `mhz_digits_touch` (`sub_FFF20A88`) — Action 49, touch on the MHz digits: short opens the band keypad, 0.8 s hold toggles the MHz step. In call-channel mode (0xD408 b7) the short touch does nothing; on a blank channel only the keypad is possible. [high]
- **`0xFFF20AC2`** `band_keypad_open` (`sub_FFF20AC2`) — Opens screen 6, the band selection keypad. [high]
- **`0xFFF20ACB`** `mhz_step_toggle` (`sub_FFF20ACB`) — Switches the tuning step mode between MHz (2) and normal (0) through `step_mode_set`; returns beep 4. [high]
- **`0xFFF20AE5`** `ts_key` (`sub_FFF20AE5`) — Action 48, tuning-step function on a key: short toggles kHz stepping, 0.5 s hold opens the step list; refused on a blank channel. [high]
- **`0xFFF20B0F`** `khz_digits_touch` (`sub_FFF20B0F`) — Action 4A, touch on the kHz digits: the same two functions as `ts_key` with the 0.8 s touch hold, and the touch is swallowed when refused. [high]
- **`0xFFF20B49`** `khz_step_toggle` (`sub_FFF20B49`) — Sets step mode 1 (kHz "TS") or back to 0. [high]
- **`0xFFF20B63`** `step_list_open` (`sub_FFF20B63`) — Turns kHz stepping on and opens screen 5, the tuning-step list; returns beep 4. [high]
- **`0xFFF20B71`** `hz_digits_touch` (`sub_FFF20B71`) — Action 4B, touch on the Hz digits: short = normal step, 0.8 s hold = 1 Hz step toggle; refused on a blank channel. [high]
- **`0xFFF20BAB`** `step_normal_set` (`sub_FFF20BAB`) — Sets step mode 0 and closes the step list (screen 5) if open. [high]
- **`0xFFF20BC2`** `hz_step_toggle` (`sub_FFF20BC2`) — If 1 Hz mode is off and a kHz/MHz step is active first returns to normal stepping; then toggles 0xC0CF b6 (1 Hz display and tuning), redraws and returns beep 4. [high]
- **`0xFFF20C04`** `filter_key` (`sub_FFF20C04`) — Action 2C, filter field or key: short = next filter, hold = filter page; hold time 0.8 s for touch, 0.5 s for a key. [high]
- **`0xFFF20C2A`** `filter_next` (`sub_FFF20C2A`) — Steps FIL1 -> FIL2 -> FIL3 -> FIL1 in 0xD5C5 b7-4 (not in WFM), remembers and stores it, shows the BW/SFT overlay if enabled, and closes a multi-function popup when the filter page is open. [high]
- **`0xFFF20C84`** `filter_page_toggle` (`sub_FFF20C84`) — Opens the filter page (screen 4) or closes it when it is showing; returns beep 4. [high]
- **`0xFFF20C9D`** `tone_burst_set` (`sub_FFF20C9D`) — Sets or clears the 1750 Hz tone-burst flag 0xD5A8 b3; on start shows overlay 4 (1750 Hz TONE), on stop hides it. Only acts on a change. [high]
- **`0xFFF20CDB`** `tone_burst_poll` (`sub_FFF20CDB`) — Main-loop check while the burst is on: keeps it as long as the TONE touch key (panel set 6) or an HM-151 F key programmed as TONE (function 0x0F in 0xC2D8/0xC2D9) is held, the mode is FM, and the radio is transmitting without the blocking flags 0xDA7E b1, 0xDA92 b7, 0x8912 b7. Otherwise clears it; also restores the overlay if something removed it. [high]
- **`0xFFF20DEC`** `tone_key` (`sub_FFF20DEC`) — Action 5B, TONE key (tail-jumps to the body at 0xFFF20D6A with 1 for touch, 0 for a mic key, returning its beep code). In FM: short = next tone type, hold (0.8 s / 0.5 s) = TONE page (returns 1); while transmitting with option bit 0xAF1C b2 set (and 0xDA7E b1 clear) it starts the 1750 Hz burst instead (returns 0, swallowing touch). Error return 2 in other modes (swallowing touch in WFM). [high]
- **`0xFFF20DFF`** `tone_type_next` (`sub_FFF20DFF`) — Cycles the tone type OFF, TONE, TSQL, DTCS in 0xD5C6 b6-5 and stores the record. [high]
- **`0xFFF20E3D`** `tone_page_toggle` (`sub_FFF20E3D`) — Opens screen 0xB (TONE) or closes it when showing; returns beep 4. [high]
- **`0xFFF20E56`** `step_mode_set` (`sub_FFF20E56`) — Writes step mode 0-2 to 0xD407 b7-6 and to the backup pair b4-3 (when b5 = 0) or b2-1 (when b5 = 1). [high]
- **`0xFFF20E9A`** `step_select_button` (`sub_FFF20E9A`) — Action 51, a value of the tuning-step list: stores item 0xAAFB in 0xC177[mode group] and closes the list on release. [high]
- **`0xFFF20EC8`** `step_list_close` (`sub_FFF20EC8`) — Release callback: closes screen 5 if showing. [high]
- **`0xFFF20EDA`** `step_list_page1_key` (`sub_FFF20EDA`) — Action 52: shows the first page of the tuning-step list (0xD920 = 0); error beep if already there. [high]
- **`0xFFF20F0B`** `step_list_page2_key` (`sub_FFF20F0B`) — Action 53: shows the second page of the tuning-step list (0xD920 = 1); error beep if already there. [high]
- **`0xFFF20F3B`** `lock_notice_show` (`sub_FFF20F3B`) — Shows for 1 s the notice that matches the lock type and state: 4/5 DIAL LOCK ON/OFF or 1/2 PANEL LOCK ON/OFF. [high]
- **`0xFFF20F77`** `dial_lock_set` (`sub_FFF20F77`) — Sets 0xC0CF b4 from the argument; switching on also makes "dial" the lock type (0xC2CC = 0) and clears the panel lock bit. [high]
- **`0xFFF20F9F`** `panel_lock_set` (`sub_FFF20F9F`) — Sets 0xC0CF b3 from the argument; switching on also makes "panel" the lock type (0xC2CC = 1) and clears the dial lock bit. [high]
- **`0xFFF20FC7`** `lock_toggle_short` (`sub_FFF20FC7`) — Toggles the lock selected by 0xC2CC and shows the notice; returns 0 because the short press already beeped. [high]
- **`0xFFF21001`** `lock_toggle_hold` (`sub_FFF21001`) — Same as `lock_toggle_short` but for the hold case: returns beep 4. [high]
- **`0xFFF2103B`** `panel_lock_active` (`sub_FFF2103B`) — Returns whether the panel lock must block keys: 0xC0CF b3 set, screen below 0x25, no quick menu and no message window open. [high]
- **`0xFFF21066`** `speech_lock_key` (`sub_FFF21066`) — Action F, SPEECH/LOCK panel key: arms speech as short and lock as hold function, or the other way round when 0xC2CB is set; hold time 0.5 s. [high]
- **`0xFFF21097`** `speech_start_stop_short` (`sub_FFF21097`) — If speech is running stops it (`sub_FFF3D9C6`); otherwise, after releasing a priority-watch pause if needed, announces with `speech_announce(1,1)`. [high]
- **`0xFFF210C1`** `speech_start_stop_hold` (`sub_FFF210C1`) — Hold version of `speech_start_stop_short`; returns 2 (error beep) when nothing started to speak. [high]
- **`0xFFF210FB`** `speech_announce` (`sub_FFF210FB`) — Starts the voice announcement: in DR mode, if argument 2 is not 0 (SPEECH keys), the selected call sign (`sub_FFF3DAA5`); otherwise with argument 1 = 0 (CI-V `13`) the frequency part only (`sub_FFF3D1FB`), else frequency and mode (`sub_FFF3D39D`). Does nothing while scanning (unless paused on a signal), while the tuner runs, or in weather-channel mode. [high]
- **`0xFFF21170`** `mic_lock_key` (`sub_FFF21170`) — Action 11, LOCK key of the HM-151 microphone: speech and mic lock on short/hold in the order given by 0xC2CB. [high]
- **`0xFFF211A1`** `mic_lock_toggle_short` (`sub_FFF211A1`) — Toggles 0xC0CF b2 (mic keys locked) and shows notice 6 or 7 (MIC LOCK ON/OFF) for 1 s; no beep. [high]
- **`0xFFF211C6`** `mic_lock_toggle_hold` (`sub_FFF211C6`) — Same toggle for the hold case, returns beep 4. [high]
- **`0xFFF211EB`** `mic_locked_notice` (`sub_FFF211EB`) — Action 18, any mic key while the mic is locked: notice 8 for 1 s and error beep. [high]
- **`0xFFF21200`** `panel_locked_notice` (`sub_FFF21200`) — Action 10, any key or touch while the panel is locked: notice 3 for 1 s, error beep, touch swallowed. [high]
- **`0xFFF21231`** `speech_key_no_lock` (`sub_FFF21231`) — Action 2B, the SPEECH/LOCK key where locking is not possible (menus, message windows, mode/band/step grids): only the speech half works; the lock half is replaced by `sub_FFF1ED0E` (error beep 2) when lock is the hold function (0xC2CB = 0), or `sub_FFF1ED0B` (no-op returning 0) when lock is the short press. [high]
- **`0xFFF21262`** `pbt_clear_current` (`sub_FFF21262`) — Zeroes both twin-PBT shifts of the current filter (0xC159 + set*6 + filter*2) and recalculates the DSP filter values with `sub_FFF1A79B`. [high]
- **`0xFFF212A4`** `knob_assign_get` (`sub_FFF212A4`) — Returns the knob assignment: 0 on the memory list (screen 0x29) and in weather mode, else 0xC2B1, or 0xC2B2 in DR mode. [high]
- **`0xFFF212DC`** `knob_assign_set` (`sub_FFF212DC`) — Stores the knob assignment in 0xC2B1 or, in DR mode, 0xC2B2. [high]
- **`0xFFF212F5`** `knob_assign_leave_rit` (`sub_FFF212F5`) — If the knob is assigned to RIT restores the assignment saved in 0xAB0A (0 if none; always 0 in DR mode) and flags the knob update. [high]
- **`0xFFF21333`** `pbt_clr_key` (`sub_FFF21333`) — Action D, the CLEAR key (PBT-CLR): short = change knob assignment, 0.5 s hold = clear. In DR mode available only when RIT is on. [high]
- **`0xFFF21368`** `knob_assign_next` (`sub_FFF21368`) — Cycles the knob memory -> PBT -> RIT (RIT only when it is on; in DR mode memory <-> RIT) and shows the BW/SFT overlay for PBT, the RIT overlay for 0.7 s for RIT, or hides either overlay. [high]
- **`0xFFF213F4`** `pbt_or_rit_clear` (`sub_FFF213F4`) — Hold function of the CLEAR key: clears the twin-PBT shifts when the knob controls PBT and a shift is set, or the RIT offset when it controls RIT, and shows the matching overlay; error beep otherwise. [high]
- **`0xFFF21456`** `notch_mode_effective` (`sub_FFF21456`) — Returns 0xC0D8 (0 off, 1 auto, 2 manual) masked with the modes allowed for the current receive mode; 0 when no filter is available (0xD5F1 b7). [high]
- **`0xFFF2148C`** `notch_mode_set` (`sub_FFF2148C`) — Writes 0xC0D8 and flags redraw and IF DSP update. [high]
- **`0xFFF2149F`** `notch_width_supported` (`sub_FFF2149F`) — Returns whether a mode group has a manual-notch width (map 0xFFF9B5C5: SSB, CW, RTTY, AM). [high]
- **`0xFFF214B1`** `notch_width_get` (`sub_FFF214B1`) — Returns the manual-notch width 0-2 of a mode group from 0xC19A, 0 for groups without one. [high]
- **`0xFFF214CF`** `notch_width_set` (`sub_FFF214CF`) — Stores the manual-notch width (`param_1`) of a mode group (`param_2`, if supported in 0xFFF9B5C5) in 0xC19A and flags redraw and IF DSP update. [high]
- **`0xFFF214F3`** `notch_position_get` (`sub_FFF214F3`) — Returns the manual notch position 0xC19E, but 1 instead of 0 when the argument is non-zero. Used by the dial (0xFFF10000), the notch panel and the CI-V reply `14 0D`. [high]
- **`0xFFF21507`** `notch_key` (`sub_FFF21507`) — Action 8, NOTCH key: short = next notch mode, 0.5 s hold = NOTCH page; error beep in DV and WFM. [high]
- **`0xFFF21546`** `notch_mode_next` (`sub_FFF21546`) — Advances the notch mode to the next value permitted by the mode mask 0xFFF9B5BE and, in SSB and AM, by the settings 0xC2D0 / 0xC2D1 (table 0xFFF9B604). [high]
- **`0xFFF215BA`** `notch_page_open` (`sub_FFF215BA`) — Opens screen 0x1F (NOTCH) if the mode supports the manual notch (returns beep 4), else error beep (2). [high]
- **`0xFFF215E0`** `notch_width_key` (`sub_FFF215E0`) — Action 9E, WIDTH key of the NOTCH page: cycles the manual-notch width of the current mode through its 3 values. [high]
- **`0xFFF21631`** `rit_on_set` (`sub_FFF21631`) — Writes the RIT on/off flag 0xC112 (0xD0F8 in DR mode) and flags redraw and a radio parameter update. [high]
- **`0xFFF2165E`** `rit_is_on` (`sub_FFF2165E`) — Returns the RIT flag for the current context; always 0 in weather-channel mode. [high]
- **`0xFFF2168C`** `rit_key` (`sub_FFF2168C`) — Action E, RIT key. With RIT on in VFO/memory mode: short = off, 0.5 s hold = add the offset to the frequency (returns 1). Otherwise toggles RIT immediately and returns 4 if `rit_toggle` closed a blocking page, else 1. [high]
- **`0xFFF216C7`** `rit_toggle` (`sub_FFF216C7`) — Switches RIT. On: closes a page that blocks the knob (screens 0x20 and 0x21, `sub_FFF3BD44`, returning 4 if closed else 0), shows the RIT overlay 0.7 s, saves the knob assignment in 0xAB0A and assigns the knob to RIT. Off: hides the overlay, restores the assignment and returns 0. [high]
- **`0xFFF21736`** `rit_add_to_frequency_key` (`sub_FFF21736`) — Hold function of the RIT key: adds the offset to record 0, shows the RIT overlay 0.7 s and clears the offset (returns beep 3). Refused (beep 2) while priority watch is active; for a blank channel, or with split on and RIT off, only shows the overlay and clears the offset. [high]
- **`0xFFF21764`** `rit_apply_to_record` (`sub_FFF21764`) — Loads VFO record `n` to the work area, adds the RIT offset (`sub_FFF0E4E0`), limits it to the tunable range in the direction of the offset and stores the frequency. [high]
- **`0xFFF21795`** `rit_clear` (`sub_FFF21795`) — Sets the RIT offset to 0 with `sub_FFF10BE0(0)`; returns beep 3. [high]
