# Main dial, twin knobs and message windows

This subsystem turns rotation of the main dial and of the two small knobs into changes of settings, and it owns the message windows ("Clear?", "MEMORY FULL!", "LOADING Please wait...") that cover the screen.

The Controller only counts encoder steps and sends the counters. All decisions are made here in the Main CPU: which value a rotation changes depends on the screen that is open, on service mode, on DR mode and on whether a scan is running. The frequency part of dial tuning itself is in the previous part (`sub_FFF0F487`, `sub_FFF0F95F`); the handlers below serve everything else, and the shared divider/rounding helpers at the end serve both.

Message windows are described by one 94-entry ROM table. Code that needs a question answered opens a window with two callbacks and returns; the main loop later calls the right callback when the user touches YES/NO/CLOSE, when the time runs out or when the dial is turned.

## How it works

### Main dial

```mermaid
flowchart LR
 C["Controller status bytes: encoder counters"] --> D["sub_FFF0F487: delta 8D59, direction 8D5D b7"]
 D -->|service mode| S[dial_service_adjust]
 D -->|DR mode| R[dial_dr_mode]
 D -->|"screen number C0D9"| H["one handler per screen"]
 D -->|otherwise| F["frequency tuning FFF0F95F"]
 H --> Q["dial_set_divisor + dial_divide"] --> V["setting changed, flags in D5AB"]
```

Every handler follows the same three steps:

1. `dial_set_divisor(n)`: n encoder counts are needed for one step (14 for lists, 7 for direction, 1 in service mode). In fine mode (0x8D58 bit 7) the divisor is always 1. When the divisor changes, the remainder is preset to half so that the first step comes after half a turn unit in either direction.
2. `dial_divide()`: divides the new counts by the divisor and keeps the remainder in 0x8D5C.
3. If a D-STAR reception ticker is on screen, the first step only removes it (`dstar_popup_cancel`); otherwise the value changes and flags are set.

| Screen (0xC0D9) | Dial changes | Handler |
|---|---|---|
| 0x04 filter | bandwidth index of the active filter | 0xFFF10269 |
| 0x05 tuning step | tuning step index 0-10 of the mode | 0xFFF101CE |
| 0x06 band select | leaves the screen | 0xFFF1078A |
| 0x0A AGC | AGC time constant 0-13 | 0xFFF10061 |
| 0x0B TONE | repeater tone, TSQL tone or DTCS code index | 0xFFF100DD |
| 0x0C DSQL | digital code 00-99 | 0xFFF1017A |
| 0x24 memory write | target channel 1-109 | 0xFFF10309 |
| menu lists | list cursor, 4 lines a page | 0xFFF10333 |
| kanji/symbol lists of the text editor | candidate (`sub_FFF1612A`, see M03_text_entry.md) | - |

Flags set in 0xD5AB tell the main loop what must be refreshed: 0x10 display, 0x40 IF DSP commands, 0x80 RF front end, 0x20 hardware refresh, 0x04 reference D/A, 0x02 Sub CPU outputs.

### Twin knobs

`knob_process(0/1)` compares the counters 0xB5C2/0xB5C3 with the previous copies 0xB1EA/0xB1EB. It estimates the speed from the time since the last step, and uses the first rule that fits:

1. service mode: change the adjustment item;
2. an open message window that accepts the dial is closed;
3. screen 0x20: microphone gain (0xC0D1) and RF power (0xD5BC); screen 0x21: key speed (0xC0D2) and CW pitch (0xC0D3);
4. twin PBT inner/outer if that function is assigned, or RIT offset;
5. otherwise clicks are added to 0xAAFD/0xAAFF, where the memory/volume code picks them up.

RIT moves in table steps of 10 Hz (index 3 of 0xFFF7DE14) or 1 Hz when 1 Hz tuning is on (0xC0CF bit 6), and is limited to ±9.99 kHz / ±9.999 kHz. DR mode keeps its own RIT and noise reduction level.

### Tuning step table 0xFFF7DE14

25 pairs of `{step, rounding unit}` in Hz:

`1, 2, 5, 10, 20, 50, 100, 200, 500, 1000, 2000, 5000, 6250, 9000 (unit 1000), 10000, 12500, 18000 (unit 1000), 20000, 25000, 40000 (unit 20000), 50000, 100000, 200000, 1000000, 2000000`

Rounding is always down to the unit. When turning down from an unrounded value, the rounding itself already counts as one step (`round_and_fix_delta`), so the frequency never jumps two steps.

### Message windows

Table 0xFFF7DEDC, 94 records of 16 bytes, index = window id:

| Offset | Size | Meaning |
|---|---|---|
| +0 | 1 | b7-6 class: 0 notice without button, 1 CLOSE, 2 YES/NO, 3 YES/NO/CANCEL; b5 suppresses the YES branch (copied to 0x415 b6, no record uses it); b4 any dial or knob movement closes it |
| +2 | 2 | time-out in 10 ms ticks, English; 0 = none |
| +4 | 2 | time-out, Japanese |
| +6 | 1 | message number of the Controller (see controller_cpu/B_popups_and_windows.md) |
| +8 | 4 | refresh hook, called while the window is drawn |
| +12 | 4 | open hook |

Class to window type sent to the Controller (code at 0xFFF111EE, jumped to by `sub_FFF268CD`): message 0x00-0x1D type 1; 0x1E-0x4F type 2, 3 or 4 for class 1, 2, 3; 0x50-0x53 type 5 (progress bar); 0x54 type 6 (list of active functions); 0x55 type 7 (received position). Type goes to 0xB50C, message number to 0xB50D, pressed key to 0xB50E, extra data from 0xB50F.

| Id | Text shown | Id | Text shown |
|---|---|---|---|
| 01 | Clear? | 2F | Cannot delete during playback. |
| 02 | Duplicate Call Sign. | 30, 3F | Recorder function was turned OFF (card full / locked) |
| 03 | MEMORY FULL! | 32 | SD Card was removed. |
| 04-06 | Delete? | 33-35 | SD error: QSO / Auto Reply / Voice TX recording stopped |
| 07, 08 | Delete all? / Delete all in group? | 37, 38, 41 | QSO Log: error, full, locked |
| 09, 0A | Add write? / Overwrite? | 39, 3A, 42 | RX History Log: error, full, locked |
| 0B, 0C | Cancel edit? / Write? | 3B-3D | too many files / folders |
| 0D | Please set Call Sign. | 3E | SD Card is locked. |
| 0E | Memory is used in DR mode. | 43-45 | RTTY Decode Log: error, full, locked |
| 0F | GPS is invalid. Search by last valid position. | 46 | No repeater is found. |
| 10-13 | SD card: not found, mounting, wrong format, unmounted | 47, 48 | Now recording QSO. / RTTY Decode Log is active. |
| 14, 15, 23 | Recording started / stopped / Stop recording? | 49, 4A | position capture not possible / without altitude |
| 16-19 | Delete file / all files / folder / all folders? | 4B | SELECT All Clear? |
| 1A | Keep 'SKIP' settings in the Repeater List? | 4C, 4D | Set OK? / Initialize Edges? |
| 1B, 1C | Load file? (1C: REF Adjust is changed too) | 4E-50 | All Reset (two steps), Partial Reset? |
| 1D, 1E | COMPLETED! Reboot the IC-7100. | 51, 52 | Go to the Clone Mode / Clone Master Mode? |
| 1F-22 | Save file? / old format / Overwrite (read-only)? | 53 | Set CQ OK? |
| 24, 25 | Data error. Reboot the IC-7100. | 54, 55 | GPS sentence selection limits |
| 26, 2D, 2E | Illegal file name / cannot open / cannot play | 56-59 | FORMATTING, LOADING, SAVING, CHECKING FILE with bar |
| 27, 28 | SD Card error. (timed / CLOSE) | 5A-5C | Function is active. (list) |
| 29, 2A | SD Card is full. (timed / CLOSE) | 5D | received position |
| 2B, 2C | Format OK? / Unmount OK? | 31, 36, 40 | message FF, no text |

Life of a window:

```mermaid
stateDiagram-v2
 [*] --> Open: msg_ask / msg_notice (id in 0x410)
 Open --> Closing: key YES/NO/CLOSE, time-out, dial (flag b4)
 Closing --> [*]: callback returns 2, 4 or 5
 Closing --> Open: callback returns 3 (it opened another window)
```

The callback returns what happens to the window. The key code at 0xFFF23AB4 reads it:

| Return value | Effect | Code |
|---|---|---|
| 2 | close the window | 0xFFF1117C |
| 3 | nothing, the callback has already opened another window | - |
| 4 | close, then open the pending window 0x420 | 0xFFF1118A |
| 5 | close, then call the function in 0x428 | 0xFFF111CA |
| 1 and others | normal end of a key action, window stays | 0xFFF1ED0B |

A separate byte written by the callback is passed on as the result of the key itself.

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| 0x8D58 | b7 fine mode, b6/b5 knob timing valid | 0xFFF10DB9, 0xFFF107BA |
| 0x8D59 | steps of this pass | output of `dial_divide` |
| 0x8D5B / 0x8D5C | divisor / remainder | 0xFFF10DB9, 0xFFF10DEE |
| 0x8D5D b7 | 1 = clockwise (up) | all handlers |
| 0x8D5F | knob speed | 0xFFF107BA |
| 0xB5C2, 0xB5C3 / 0xB1EA, 0xB1EB | knob counters from the Controller, new / old | 0xFFF107BA |
| 0xAAFD, 0xAAFF | free knob clicks, s16 | 0xFFF10CEB, 0xFFF10D0F |
| 0xC142[group*3+filter] | filter width index | 0xFFF10269 |
| 0xC177[mode] / 0xD920 | tuning step index / which half of the step list is shown | 0xFFF101CE |
| 0xC17E[group*3+filter] | AGC time constant index 0-13 | 0xFFF10061 |
| 0xD5C8-0xD5CA, 0xD5CF | tone indexes, digital code of the VFO record 0xD5C1 | 0xFFF100DD, 0xFFF1017A |
| 0x86A | channel of the memory write screen 1-109 | 0xFFF1F761 |
| 0x3420, 0x3422, 0x3424, 0x3426 | list cursor, first line of page, last line, count | 0xFFF10333 |
| 0xC113 / 0xD0F9 | RIT offset, normal / DR | 0xFFF10BE0 |
| 0xC417 / 0xC418 | noise reduction level, normal / DR | 0xFFF10D33 |
| 0x2C14 | service mode item | 0xFFF104E2 |
| 0x410 | open window id, 0 = none | 0xFFF10EC0 |
| 0x411 | last answer: 0 YES, 1 or 2 the other buttons | 0xFFF1111F |
| 0x412 | time-out, compared with timer 0x3704 (10 ms) | 0xFFF110E6 |
| 0x414 | active-function bits: b7 QSO recorder, b5 QSO log, b4 RX history log, b2 RTTY decode log | 0xFFF11285 with Controller window 6 |
| 0x415 | b7 being answered, b6 no YES branch (always set for notices), b5 dismissing counts as YES | 0xFFF10F6D, 0xFFF1104E |
| 0x418 / 0x41C | callback YES / callback NO or CLOSE | 0xFFF10F6D |
| 0x420, 0x424, 0x428 | pending window id, its YES callback, function to call after closing | 0xFFF11025, 0xFFF11030 |
| 0xB50F | progress value 0-255 sent to the Controller | 0xFFF112FF |
| 0x3704 | 10 ms counter. The timer interrupt at 0xFFF3FF.. has a 0.5 ms period; the period follows from the DTMF speeds (see M03_dtmf_nvram_cw_keying.md) | inference |

## Interfaces

- Called by the main loop `sub_FFF28C7C`, the dial dispatcher `sub_FFF0F487` and the key dispatcher `sub_FFF1EC50`.
- `sub_FFF10F6D` and `sub_FFF10FAE` are called from more than 100 places: menus, SD card, recorder, clone, memory.
- Shared helpers: `sub_FFF0FE8B` (add delta to a byte between limits), `sub_FFF4DE08` (redraw), `sub_FFF05BD0` (beep), `sub_FFF24EDF` (value overlay).
- Drawing: `sub_FFF268CD` (M06) jumps into the window code of this part.

## Open questions

- Resolved: `sub_FFF11097(1)` is called from `0xFFF21A70` (XFC toggle) just before `screen_xfc_case(0x83)` closes the CALL SIGN screen `0x83` under split/duplex (`0xD3BE b6`), so it specifically dismisses any open "Clear?" confirmation (window 1) left on that screen when XFC switches out of it.
- Resolved: `0xD60E b7` is the active flag of direct frequency/memory entry (`finp_start` `0xFFF2264C` / `finp_end` `0xFFF22661`, `M05_vfo_memory_direct_entry.md`), so `sub_FFF10760` cancels direct keypad entry (`finp_cancel_key`, `0xFFF22685`) when the dial is turned.

## Functions

- **`0xFFF10061`** `dial_agc_time` (`sub_FFF10061`) — AGC screen: 14 dial counts change the AGC time constant 0xC17E[mode group*3 + filter] by one within 0..13. Does nothing in FM, DV and WFM, where the AGC is fixed. Requests new IF DSP words and a redraw. [high]
- **`0xFFF100DD`** `dial_tone_select` (`sub_FFF100DD`) — TONE screen: moves the tone index in the operating record 0xD5C1 (byte +7, +8 or +9 for the tone type in 0xD60F, from `sub_FFF23764`) between 0 and the highest index of that type (49 or 50 for CTCSS, 103 for DTCS, from `sub_FFF0E601`) and applies it with `sub_FFF3EEF8`. While a tone scan is running (0xC101 bit 2) the dial stops the scan through `sub_FFF422C0` instead. [high]
- **`0xFFF1017A`** `dial_digital_code` (`sub_FFF1017A`) — DSQL screen: changes the D-STAR digital code 0xD5CF between 00 and 99 and stores it in the current VFO or memory with `sub_FFF3EEF8`. [high]
- **`0xFFF101CE`** `dial_tuning_step` (`sub_FFF101CE`) — Tuning step screen: changes the step index 0xC177[mode] within 0..10. Values up to 8 and values 9..10 are shown as two separate groups (group number in 0xD920); if the display shows the other group, the dial first jumps to the edge value of the visible group (0, 8, 9 or 10). [high]
- **`0xFFF10269`** `dial_filter_width` (`sub_FFF10269`) — Filter screen while the width is being edited (0x3462 = 1 and 0xD5A9 bit 6): changes the bandwidth index 0xC142[group*3 + filter] from 0 to the mode maximum of `sub_FFF1A563`, recomputes the passband with `sub_FFF1A6AC` and requests new DSP filter words. [high]
- **`0xFFF10309`** `dial_memory_write_channel` (`sub_FFF10309`) — Memory write screen: one step per 14 counts moves the target channel (0x86A, 1..109) through `sub_FFF1F761`; if a D-STAR ticker is on screen the step only removes it. [high]
- **`0xFFF10333`** `dial_list_cursor` (`sub_FFF10333`) — Menu lists: moves the cursor 0x3420 up or down one entry with `sub_FFF5677A` (skips hidden entries) and turns the page 0x3422 when the cursor leaves the four visible lines. If the cursor is not on the visible page, it goes to the first (dial up) or last (dial down) line of that page instead (`sub_FFF56828`). Clears 0xD7C5 bit 6. [med]
- **`0xFFF103F4`** `dial_dr_mode` (`sub_FFF103F4`) — DR mode: steps the selected repeater or call sign with `sub_FFF4CB5E`. During a DR scan the dial sets the scan direction in 0xC106, or stops the scan with `sub_FFF39EE5` when setting 0xC3F1 is 0. Blocked during transmission and by the dial lock (0xC0CF bit 4). [high]
- **`0xFFF10487`** `dial_scan_direction` (`sub_FFF10487`) — Used in weather mode (0xBF34, read with `sub_FFF435AA`): during a scan the dial only sets the direction bit 0xC100 b4 (or stops the scan when 0xC3F1 is 0); without a scan the counts are thrown away. [high]
- **`0xFFF104E2`** `dial_service_adjust` (`sub_FFF104E2`) — Service mode adjustment by dial (argument 0) or knob. `sub_FFF031AC` gives an action code 1..0x10 for the current item 0x2C14; the code selects the variable, its limits (1-20, 0-255, 0-138 or 0-33) and which output is refreshed (0xD5AB bits 0x02, 0x04, 0x20, 0x40 or 0x80). Codes 6 and 7 are RF power 0xD5BC and the value 0xD507; code 10 changes a per-band calibration byte from `sub_FFF04359`. Some codes only work when 0x88F1 or 0x88F2 is set. [high]
- **`0xFFF10760`** `dial_stops_d60e_function` (`sub_FFF10760`) — While direct frequency/memory entry is active (`0xD60E b7`, `M05_vfo_memory_direct_entry.md`), a dial movement cancels direct entry via `finp_cancel_key` (`sub_FFF22685`) and returns 1 so the movement is not used for tuning. [high]
- **`0xFFF1078A`** `dial_leaves_band_screen` (`sub_FFF1078A`) — On the band select screen (6) a dial movement goes back to the previous screen with beep 2 and returns 1. [high]
- **`0xFFF107BA`** `knob_process` (`sub_FFF107BA`) — Handles one of the two small knobs (0 or 1): calculates the delta and speed, then gives it to the first matching user: release of XFC lock, service mode (item step), message window, MIC GAIN/RF POWER screen 0x20, KEY SPEED/CW PITCH screen 0x21, the free click counters (assignment 0), twin PBT (1), or RIT (any other assignment, first knob only). On screens 0x20 and 0x21 and for RIT the delta is multiplied by a speed factor (1 when turned slowly). MIC GAIN and RF POWER are changed in percent and converted to 0-255, KEY SPEED in steps of a 39-entry table (index 0-38), CW PITCH in 5 Hz steps (300-900 Hz). [high]
- **`0xFFF10B47`** `knob_rit` (`sub_FFF10B47`) — If RIT is on (`sub_FFF2165E`) and CW auto-tune is not running (0x284), changes the offset and shows value overlay 2 for 70 ticks. [high]
- **`0xFFF10B63`** `rit_step` (`sub_FFF10B63`) — Changes the RIT offset by the knob delta in 10 Hz or 1 Hz steps (0xC0CF bit 6), rounds it and limits it to ±9990 or ±9999 Hz. [high]
- **`0xFFF10BE0`** `rit_offset_set` (`sub_FFF10BE0`) — Writes the RIT offset to 0xC113, or to 0xD0F9 in DR mode (0xBF33 not 0), and flags a frequency update. [high]
- **`0xFFF10C0D`** `rit_offset_get` (`sub_FFF10C0D`) — Returns the signed RIT offset in Hz from 0xC113 or its DR copy 0xD0F9. [high]
- **`0xFFF10C32`** `knob_twin_pbt` (`sub_FFF10C32`) — Moves the inner or outer PBT position (pointer from `sub_FFF1A63C`) inside the limits 0x3467/0x3468, beeps at the centre position, recalculates the passband with `sub_FFF1A79B` and shows the bandwidth overlay. [high]
- **`0xFFF10CEB`** `knob1_click` (`sub_FFF10CEB`) — Adds +1 or -1 to the click counter 0xAAFD of the first knob; ignored during CW auto-tune. [high]
- **`0xFFF10D0F`** `knob2_click` (`sub_FFF10D0F`) — Adds +1 or -1 to the click counter 0xAAFF of the second knob; ignored during CW auto-tune. [high]
- **`0xFFF10D33`** `nr_level_set` (`sub_FFF10D33`) — Stores the noise reduction level in 0xC417, or in 0xC418 while DR mode is on. [high]
- **`0xFFF10D4C`** `nr_level_get` (`sub_FFF10D4C`) — Reads and returns the noise reduction level, normal or DR copy; used for DSP command 0x4C and by CI-V. [high]
- **`0xFFF10D67`** `round_to_step` (`sub_FFF10D67`) — Rounds the u32 at the pointer down to the rounding unit 0xFFF7DE18[8*i] of tuning step i; returns 1 if the value changed. [high]
- **`0xFFF10D96`** `round_and_fix_delta` (`sub_FFF10D96`) — Rounds a frequency and, when turning down and the rounding changed something, takes one off the dial delta because the rounding was already a step down. [high]
- **`0xFFF10DB6`** `dial_ratio_identity` (`sub_FFF10DB6`) — Returns its argument. All 30 handlers pass their divisor through it, so it is a leftover hook for scaling the dial resolution. [high]
- **`0xFFF10DB9`** `dial_set_divisor` (`sub_FFF10DB9`) — Sets the encoder counts per step in 0x8D5B (1 in fine mode) and, if it changed, presets the remainder 0x8D5C to half of it. [high]
- **`0xFFF10DEE`** `dial_divide` (`sub_FFF10DEE`) — Converts encoder counts into steps: adds or subtracts them from the remainder according to the direction, divides by 0x8D5B, writes the steps to 0x8D59 and returns them. With at least one step it releases a remote XFC request (`sub_FFF0A067`) and stops a running alarm-type beep pattern (`sub_FFF05D70`). [high]
- **`0xFFF10E72`** `delta_times` (`sub_FFF10E72`) — Returns the step count 0x8D59 multiplied by the argument (the step size in Hz). [high]
- **`0xFFF10E80`** `dial_is_up` (`sub_FFF10E80`) — Returns 1 for clockwise rotation (0x8D5D bit 7). No caller. [high]
- **`0xFFF10E8E`** `msg_init` (`sub_FFF10E8E`) — Power-on reset of the message window variables 0x410-0x42B. [high]
- **`0xFFF10EC0`** `msg_current_id` (`sub_FFF10EC0`) — Returns the id of the open message window, 0 if none. [high]
- **`0xFFF10EC9`** `msg_is_question` (`sub_FFF10EC9`) — True if a window is open and its class is 2 or 3, i.e. it has YES and NO buttons. [high]
- **`0xFFF10EEE`** `msg_has_timeout` (`sub_FFF10EEE`) — True if the open window closes by itself (0x412 not 0). [high]
- **`0xFFF10F04`** `msg_closed_by_dial` (`sub_FFF10F04`) — Returns table flag b4 of the open window: rotation of dial or knob closes it. [high]
- **`0xFFF10F1C`** `msg_is_being_answered` (`sub_FFF10F1C`) — Returns 0x415 bit 7, set while an answer is being processed. [high]
- **`0xFFF10F2B`** `msg_is_delete_5_active` (`sub_FFF10F2B`) — True if the open window is number 5 (one of the three "Delete?" questions) and `txhist_busy` (`sub_FFF5322B`, `M12_repeater_and_call_sign_lists.md`) also returns true. [high]
- **`0xFFF10F43`** `msg_open_common` (`sub_FFF10F43`) — Common start of both open functions: stores the id, closes the quick menu (`sub_FFF373DE`), cancels the D-STAR ticker and runs the open hook of the table record. [high]
- **`0xFFF10F6D`** `msg_ask` (`sub_FFF10F6D`) — Opens a question window: id, callback for YES, callback for NO, and a flag that makes a dismissal (dial, power key) count as YES. Questions never time out. Used by 52 callers. [high]
- **`0xFFF10FAE`** `msg_notice` (`sub_FFF10FAE`) — Opens a notice: id, flag "use the time-out of the table" (separate English and Japanese values, chosen by 0xC336) and a close callback; restarts timer 0x3704. [high]
- **`0xFFF11025`** `msg_set_pending` (`sub_FFF11025`) — Stores the id and callback of the window to open next (0x420, 0x424). Used by YES callbacks that return 4 because they need a second message, for example "Recording stopped". [high]
- **`0xFFF11030`** `msg_set_after_close` (`sub_FFF11030`) — Stores in 0x428 the function to run after the window has closed (callback result 5); used by the SKIP question of the repeater list loader to start loading. [high]
- **`0xFFF11039`** `msg_clear` (`sub_FFF11039`) — Closes the window without callbacks: clears id, answer, time-out and flags, requests a redraw. [high]
- **`0xFFF1104E`** `msg_dismiss` (`sub_FFF1104E`) — Closes the window without a button: marks it as being answered, runs the NO/CLOSE callback (or the YES callback if 0x415 b5 is set) and clears the state unless the callback returned 3 (a new window is open). Returns the action byte written by the callback. [high]
- **`0xFFF11097`** `msg_dismiss_if` (`sub_FFF11097`) — With argument 0 dismisses the window if it is a question. With argument 1 (called by XFC toggle `0xFFF21A70`) dismisses window 1 ("Clear?") on CALL SIGN screen 0x83 when split/duplex (`0xD3BE b6`) is set. Returns the action byte from `msg_dismiss` when dismissed, else its argument. [high]
- **`0xFFF110E6`** `msg_task` (`sub_FFF110E6`) — Main loop task: dismisses the window when the time-out has passed. For window 0x5D it continues at 0xFFF118FE: it polls the station name search, animates the "new position" display and runs the phases of the scrolling text (0x8D73 bits 0-2, 0 to 4). [high]
- **`0xFFF1111F`** `msg_answer` (`sub_FFF1111F`) — Processes a touched button: code 0 runs the YES callback, any other code the NO/CLOSE callback; code 2 also sets the "being answered" bit. Writes the callback result to the caller, requests a redraw for results 2 to 5 and returns the action byte of the callback. [high]
- **`0xFFF1117C`** `msg_cancel_callback` (`sub_FFF1117C`) — Delayed key action for callback result 2: clears the window and returns; installed by the key code at 0xFFF23AC7 so that the window stays visible until the button is released. [high]
- **`0xFFF1118A`** `msg_reopen_pending` (`sub_FFF1118A`) — Opens the pending window 0x420 after the first one has closed: ids 0x56, 0x58 and 0x59 (progress windows) as untimed notices, 0x15 ("Recording stopped.") as a timed notice, any other id as a question with callback 0x424. Used for callback result 4 by the key code at 0xFFF23AD4. [high]
- **`0xFFF111CA`** `msg_close_and_call` (`sub_FFF111CA`) — Clears the window, then calls the function in 0x428 if there is one; used for callback result 5 by the key code at 0xFFF23AE0. [high]
- **`0xFFF111E5`** `msg_dismiss_thunk` (`sub_FFF111E5`) — Branch to `msg_dismiss` (returning its action byte), used by the knob code and the CLOSE key. [high]
- **`0xFFF111E8`** `msg_callback_result4` (`sub_FFF111E8`) — Ready-made "just close" callback: writes key result 4 to `*param_1` and returns 2. No reference was found. The code after it (0xFFF111EE, not a function in IDA) fills the window area of the display map. [high]
- **`0xFFF11285`** `msg_open_active_all` (`sub_FFF11285`) — Open hook of window 0x5A: builds the "Function is active" bits from QSO recorder (0x11AD4), QSO log (0xC3ED), RX history log (0xC3EE) and RTTY decode log (0xC430). [high]
- **`0xFFF112B2`** `msg_open_active_logs` (`sub_FFF112B2`) — Open hook of window 0x5B: the same list but only QSO log and RX history log. [high]
- **`0xFFF112D5`** `msg_open_active_rtty` (`sub_FFF112D5`) — Open hook of window 0x5C: only the RTTY decode log bit. [high]
- **`0xFFF112F0`** `msg_draw_active_list` (`sub_FFF112F0`) — Refresh hook of windows 0x5A-0x5C: copies the bits 0x414 to the display map byte 0xB50F. [high]
- **`0xFFF112FF`** `msg_draw_format_progress` (`sub_FFF112FF`) — Refresh hook of FORMATTING: bar = `sub_FFF5D613` (percentage from the file system) × 150 / 255. [high]
- **`0xFFF11319`** `msg_draw_save_progress` (`sub_FFF11319`) — Refresh hook of SAVING and CHECKING FILE: bar = lines done (0x2C30) × 150 / 3833. [high]
- **`0xFFF11348`** `msg_draw_load_progress` (`sub_FFF11348`) — Refresh hook of LOADING: like the save bar, but the total is 1733 or 3833 lines depending on what is loaded (0x8AC0 = 2). [high]
