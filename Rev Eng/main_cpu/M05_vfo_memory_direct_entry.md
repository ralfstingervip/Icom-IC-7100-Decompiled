# Key handlers: VFO, split, duplex, memory channels, band keys and direct frequency entry

These handlers move the radio between frequencies: VFO A/B, split, duplex and one-touch repeater, XFC (listen on the transmit frequency), memory channel and bank selection, call channels, memory write and clear, band stacking registers, memo pad, the UP/DOWN keys of the microphone, and the F-INP keypad for typing a frequency, a memory number or a split offset. The MENU key that cycles the function-key panels M-1 to M-3 (D-1/D-2 in DR mode) closes the group.

They are called through the action table (see `M05_voice_history_dr_keys.md` for the key -> action -> handler mechanism and the beep codes) and work on the 36-byte VFO record in the work area at 0xD5C1 (see `M05_operating_state_keys.md`).

## How it works

### Selection state (0xD408)

| Bit | Meaning |
|---|---|
| 7 | call channel mode |
| 6 | memory mode |
| 5 | VFO B is the main VFO |

0xD409 is the memory number, 0xD40A the bank (0-4 = A-E). Memory numbers:

| Number | Shown as |
|---|---|
| 1-99 | normal channels |
| 100-105 | scan edges 1A, 1B, 2A, 2B, 3A, 3B |
| 106, 107 | 144 MHz call channels C1, C2 (selector 0xBB21) |
| 108, 109 | 430 MHz call channels C1, C2 (selector 0xBB22) |

The two halves of a split pair are records 0 (0xD3BF) and 1 (0xD3E3). 0xD3BE b6 is SPLIT, b7 marks a blank channel.

### Rules shared by most handlers

- **DV transmit guard:** `mode == 8 && TX` refuses anything that would change the record during a D-STAR transmission.
- **DR mode guard:** A/B, SPLIT, DUP, band, F-INP, MPAD and memory functions refuse in DR mode (0xBF33).
- After a channel, band or memo-pad change the same clean-up sequence runs: stop QSO recording if set to stop on frequency change (`sub_FFF6626B`), the QSO log contact (`sub_FFF6F173`), voice TX (`sub_FFF688F6`), DTMF (`sub_FFF140A9`), and close pages that show data of the old channel (`sub_FFF3C566`, `sub_FFF3C582`, `sub_FFF3C5A8`).

### Microphone UP/DOWN

`mic_up_down_key` picks the target by operating state and sets the repeat interval 0xAB09 (units of 4 ms); 0xC2CF is the setting "mic Up/Down speed" (inferred), 0 = slow, else fast:

| State | Target | Slow | Fast |
|---|---|---|---|
| VFO | tune by the step table 0xFFF9B5CC | 40 ms | 20 ms |
| memory mode or memory list | next non-blank memory | 400 ms | 200 ms |
| call channel | C1/C2 of the same band | 400 ms | 200 ms |
| weather channel | next of 10 channels (table 0xFFF87614, 161.650-163.275 MHz) | 400 ms | 200 ms |
| DR mode | next call sign in the selected field, or the memory number on the memory-write page 0x24 | 400 ms | 200 ms |

### Direct entry keypad (screen 7)

State byte 0xD60E: b7 keypad open, b6 entry started, b5 after the decimal point. Ten digit cells at 0xD603-0xD60C (0x0F = blank): the first four are MHz, the last six are below 1 MHz. 0xD60D counts the digits typed (stops at 8, later digits push the oldest ones out). Entry has 10 Hz resolution: typed digits end at cell 0xD60B and the 1 Hz cell 0xD60C is always 0. (The code can also enter 1 Hz digits, if 0xAB15 - 0xAB16 were 6, but the values are fixed at 8 and 3.)

```mermaid
stateDiagram-v2
  [*] --> Open : F-INP key, screen 7
  Open --> MHz : first digit clears the cells
  Open --> Fraction : "." first = keep current MHz
  MHz --> Fraction : "."
  MHz --> Freq : ENT (at most 3 digits, "." implied)
  Fraction --> Freq : ENT, missing digits = 0
  MHz --> Memory : MEMO key, 1-3 digits
  MHz --> Split : SPLIT key, 1-4 digits
  Fraction --> Split : "." first = negative offset
  Freq --> [*] : in range, stored, page closes
  Memory --> [*] : 1-109
  Split --> [*] : offset in kHz, split on
  MHz --> Open : CE
```

- **Frequency:** the 10 digits are packed to 5 BCD bytes, rejected above 4 294 967 295 (0xFFF9B60D), converted to Hz and checked by `sub_FFF0E540` (hardware range) and `sub_FFF3F446`.
- **Memory number:** accepted from 1 to 109, only without decimal point.
- **Split offset:** up to 4 digits are kHz; a leading point makes it negative (0xD60E b5). Split is switched on, record 1 becomes a copy of record 0, then the offset is added to record 1.

In the first state (nothing after the point) the item list is digits F0, CE F1, ENT F2, MEMO F3, SPLIT F4. The override list 0xFFF8BAC2 used after the point turns ENT and return into action 47 and MEMO/SPLIT into F5, so only a frequency can be completed there. HM-151 keys work too: digits, 430/CE, F-INP/ENT.

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| 0xD408, 0xD409, 0xD40A | selection flags, memory number, bank | all handlers |
| 0xBB21, 0xBB22, 0xBB24 | call channel index 144 MHz, 430 MHz; call frequency that decides which band is shown | `memory_ch_knob_up` |
| 0xC2C1, 0xC2C2 (s16) | quick split on; split offset, kHz | `split_key`, `split_quick_hold` |
| 0xC2C5 | one-touch repeater direction 0 DUP-, 1 DUP+ | `one_touch_repeater` |
| 0xBC07[13] | which of 3 band-stacking registers is current, per band | `sub_FFF06AB2` |
| 0xBC14-0xBC16, 0xB1C8 | memo pad read position, wrap marker, flag; number of pads | `sub_FFF35BB5` |
| 0xD54E / 0xD572 | memory channel buffer, normal and split halves | memory write and copy |
| 0xC3E3, 0x11AD4 | QSO recording requested / active | `record_stop_*` |
| 0xAB09 | mic UP/DOWN repeat interval, 4 ms units | `mic_up_down_key` |
| 0xD5A8 b6 | XFC: receiver is on the transmit frequency | `xfc_monitor_toggle` |

Band keys: item 0-8 = 1.8, 3.5, 7, 10, 14, 18, 21, 24, 28 MHz, 9 = 50, 10 = 144, 11 = 430, 12 = GENE. `sub_FFF06B8E` blocks 50 MHz and GENE by region flags 0xAF1A/0xAF1B.

## Interfaces

- In: action table; CI-V handlers for band stacking, memory and split share `band_recall`, `memory_context`, `xfc_monitor_toggle` helpers (0xFFF07B3A-0xFFF08244).
- Out: memory storage 0xFFF2A711-0xFFF2B194; VFO swap/equalize 0xFFF3EB0E-0xFFF3EC46; band stacking in EEPROM-backed storage `sub_FFF175AE` / `sub_FFF1754D` (offset 0x20 + band * 0x6C + register * 0x24); scan stop `sub_FFF39EE5`; tuning `sub_FFF0FA8C`.
- `xfc_sync` (0xFFF2433E, `M05_controller_link_and_power.md`) is the second caller of `xfc_monitor_toggle`.

## Open questions

- Resolved: `sub_FFF1F5D7` is `rxcs_key_cancel` (`M04_key_and_touch_dispatch.md`, ends RX>CS state without copying) and `sub_FFF05D70` is `beep_stop_alarm` (`M01_operating_helpers.md`, stops any active alarm beep pattern 7/8/13).
- Action 46 (`finp_cancel_key`) is not produced by any key, touch item or override list that was found; its only known caller is `sub_FFF10760`.

## Functions

- **`0xFFF217A8`** `vfo_ab_key` (`sub_FFF217A8`) — Action 2D, A/B key: short = swap VFO A and B, hold (0.8 s touch, 0.5 s key) = copy one VFO to the other. Refused in DR mode, on a blank channel, and in memory/call mode without split; during DV transmit only the hold function is armed. [high]
- **`0xFFF2183A`** `vfo_ab_swap` (`sub_FFF2183A`) — Short function of A/B: `sub_FFF3EB9F` exchanges the VFOs, updates radio and pages; error beep if refused. [high]
- **`0xFFF21847`** `vfo_ab_equalize` (`sub_FFF21847`) — Hold function of A/B: targets the inactive record (0xD5AE = not 0xD5AD) and copies the active settings into it with `sub_FFF3EBF0`; returns beep 3 on success, 2 on error. [high]
- **`0xFFF21865`** `split_key` (`sub_FFF21865`) — Action 2E, SPLIT key: toggles split at once with `sub_FFF3EC46`. When it was switched on and quick split (0xC2C1) is enabled, not in a call channel, tuner idle and no scan, a hold (0.8 s / 0.5 s) runs `split_quick_hold`. Refused in DR mode and DV transmit. [high]
- **`0xFFF2193A`** `split_quick_hold` (`sub_FFF2193A`) — Quick split: copies the main record to record 1 and adds the preset offset 0xC2C2 kHz to it; beep 3. [high]
- **`0xFFF21955`** `duplex_key` (`sub_FFF21955`) — Action 5A, DUP key. In FM: short = next duplex, hold = one-touch repeater; in other modes the short function runs at once. Refused in DR mode, on a blank channel, when record 1 is active, and in DV transmit. [high]
- **`0xFFF219FD`** `duplex_next` (`sub_FFF219FD`) — If split is on, switches it off first; if the main record then already has a duplex setting that is kept. Otherwise steps the duplex OFF -> DUP- -> DUP+ in 0xD5C6 b2-1, stores it and flags the transmit frequency update `sub_FFF06EFF`. [high]
- **`0xFFF21A61`** `mic_xfc_key` (`sub_FFF21A61`) — Action 3B, XFC key of the HM-151 (repeated while held): turns the XFC monitor on if it is not on yet; `xfc_sync` turns it off on release. [high]
- **`0xFFF21A70`** `xfc_monitor_toggle` (`sub_FFF21A70`) — Toggles 0xD5A8 b6, the "listen on the transmit frequency" state, and reloads the active record. Before that, in every mode, it cancels a pending key action, BW adjust, frequency entry, speech, voice TX and DTMF, and closes popups and pages that would show wrong data. In DR mode it saves the selected FROM/TO field in 0xD619, forces FROM while monitoring and restores the field afterwards. Finally sets all update bits (0xD5AB \|= 0xF0). [high]
- **`0xFFF21BD0`** `one_touch_repeater` (`sub_FFF21BD0`) — Hold function of DUP in FM: switches split off and sets duplex to DUP- or DUP+ (0xC2C5) together with repeater TONE; if exactly that was already set, clears duplex and tone. Returns beep 4. [high]
- **`0xFFF21C64`** `memory_ch_knob_up` (`sub_FFF21C64`) — Actions 34 and 35, M-CH knob (35 enters at 0xFFF21C67 with direction 0): next/previous memory 1-109 with wrap, or C1/C2 of the current band in call mode. Works in VFO mode too (only the number changes). Blocked during DV transmit on a memory and during priority watch. [high]
- **`0xFFF21D2D`** `scan_knob_up` (`sub_FFF21D2D`) — Actions 36 and 37 (memory knob while a memory scan runs; 37 enters at 0xFFF21D30): stops the scan with an error beep when 0xC3F1 = 0, else writes the direction to 0xC100 b4 and requests a step (0xD5C0 = 1). [high]
- **`0xFFF21D5D`** `bank_knob_up` (`sub_FFF21D5D`) — Action 38: next bank, ignoring the result (no beep). [high]
- **`0xFFF21D65`** `bank_knob_down` (`sub_FFF21D65`) — Action 39: previous bank, no beep. [high]
- **`0xFFF21D6D`** `bank_step` (`sub_FFF21D6D`) — Moves the memory bank 0xD40A (A-E, wraps) in the given direction and reloads the channel (returns 1). Refused (returns 2) in DV transmit on a memory, during priority watch, and for channels 100 and up unless the memory list is open. [high]
- **`0xFFF21DD7`** `bank_key` (`sub_FFF21DD7`) — Action 30, BANK function of an HM-151 F key: tail jump to `bank_step(1)`, so it beeps. [high]
- **`0xFFF21EF0`** `vm_key_touch` (`sub_FFF21EF0`) — Action 2F, V/M touch key: calls the shared body at 0xFFF21DDB with variant 1. The body leaves weather mode, DR mode or call mode first if one is active, stops a running scan or priority watch with an error beep, and otherwise arms short = swap VFO/memory, hold 0.8 s = copy memory to VFO. [high]
- **`0xFFF21EF5`** `vm_key_mic` (`sub_FFF21EF5`) — Action 1A, V/M key of the microphone: same body with variant 0, hold time 0.5 s. During DV transmit only the copy function is armed. [high]
- **`0xFFF21EFA`** `vfo_memory_swap` (`sub_FFF21EFA`) — Ends priority watch and changes between VFO and memory mode with `sub_FFF2AC55(new mode, VFO B flag)`. [high]
- **`0xFFF21F1D`** `memory_to_vfo` (`sub_FFF21F1D`) — Hold function of V/M: copies the shown memory channel to the VFO with `sub_FFF2A9CC`; beep 3, or error for a blank or call channel or in DV transmit. [high]
- **`0xFFF21F5D`** `call_channel_key` (`sub_FFF21F5D`) — Action 31, CALL function: toggles call-channel mode with `sub_FFF2AB96` (returns 1). Stops a running scan or priority watch first (error beep 2), refuses during DV transmit (or any TX in DR mode, returning 2), and leaves weather mode or DR mode (removing the RX>CS overlay) with beep 4. [high]
- **`0xFFF21FF6`** `vm_key_immediate` (`sub_FFF21FF6`) — Action 55, touch on the VFO/memory number of the main screen: same body with variant 2, which swaps VFO and memory immediately without a hold function and refuses in DV transmit. [high]
- **`0xFFF21FFB`** `record_stop_yes` (`sub_FFF21FFB`) — YES callback of "Stop recording?" (takes beep-byte pointer): clears the recording flags (`sub_FFF66250`) and 0xC3E3, queues follow-up notice 0x15 "Recording stopped." (`sub_FFF11025`), sets `*param_1 = 4` and returns window action code 4 (close and show follow-up message). [high]
- **`0xFFF2201E`** `record_stop_ask` (`sub_FFF2201E`) — Action 54, touch on the recording icon: if a QSO recording is active (0x11AD4) or requested (0xC3E3) shows message 0x23 "Stop recording?" and returns 1, else 0. [high]
- **`0xFFF2204E`** `mic_gain_rf_power_key` (`sub_FFF2204E`) — Action 32, MIC/RF PWR key: opens screen 0x20 (dials set MIC gain and RF power); refused on a blank channel. [high]
- **`0xFFF2206C`** `key_speed_pitch_key` (`sub_FFF2206C`) — Action 33, SPEED/PITCH key: opens screen 0x21 (dials set keyer speed and CW pitch). [high]
- **`0xFFF2207E`** `memory_write_key` (`sub_FFF2207E`) — Action 40, MW key: tests with `sub_FFF2A711(.., 1)` whether the current settings may go into the selected channel (144/430 call channels accept only their own band) and arms `memory_write_do` for a hold (0.8 s touch, 0.5 s key; returns 1, or 2 swallowing touch on refusal). [high]
- **`0xFFF220CB`** `memory_write_do` (`sub_FFF220CB`) — Writes the VFO content to the selected memory with `sub_FFF2A711(.., 0)`; beep 3, or error. [high]
- **`0xFFF220DD`** `memory_clear_mic_key` (`sub_FFF220DD`) — Action 42, M-CLR function of an HM-151 F key: 0.5 s hold clears a channel. The channel is the current one, or the cursor row on the memory list (only if the cursor is on the visible page). Refused in DR mode, priority watch, VFO mode on the main screen, call mode and channels above 99. [high]
- **`0xFFF22147`** `memory_clear_mic_do` (`sub_FFF22147`) — Hold callback of `memory_clear_mic_key`: clears the channel with `sub_FFF2A98E(context, 0)` unless a DV transmission uses it; beep 3. [high]
- **`0xFFF22189`** `memory_clear_context` (`sub_FFF22189`) — Returns 1 on the MEMO panel (screen 0x16), 2 on the MEMORY LIST (0x29), else 0; tells the clear routine which channel number to use. [high]
- **`0xFFF221A1`** `memory_clear_key` (`sub_FFF221A1`) — Action 41, M-CL touch key of the MEMO panel: checks with `sub_FFF2A950(context, 1)` and arms a 0.8 s hold for the clear; refused during priority watch. [high]
- **`0xFFF221E4`** `memory_clear_do` (`sub_FFF221E4`) — Hold callback of the M-CL key: clears channel 0xD409 with `sub_FFF2A950(context, 0)` (returns beep 3); refused (returns 2) while a DV transmission uses the memory. [high]
- **`0xFFF22226`** `memory_context` (`sub_FFF22226`) — Returns 1 when a page that shows memory contents is open (screens 0x16, 0x29 or 0xCB), meaning memory functions are allowed although the radio is in VFO mode. Also used by CI-V. [high]
- **`0xFFF2223F`** `band_button` (`sub_FFF2223F`) — Action 4F, a button of the band keypad: checks `band_change_allowed`, then short = recall the band and close the keypad, 0.8 s hold = recall and stay. [high]
- **`0xFFF22277`** `band_button_short` (`sub_FFF22277`) — Recalls band item 0xAAFB with `band_recall` and closes screen 6. [high]
- **`0xFFF22294`** `band_button_hold` (`sub_FFF22294`) — Recalls band item 0xAAFB and keeps the keypad open, so repeated holds step through the three stacking registers; beep 4. [high]
- **`0xFFF222AA`** `mic_band_digit_key` (`sub_FFF222AA`) — Action 3E, HM-151 digit keys as band keys: digits 1-9 = items 0-8; swaps items 9 and 10 because on the mic "0" is 144 MHz and "." is 50 MHz. [high]
- **`0xFFF222C0`** `mic_band_430_key` (`sub_FFF222C0`) — Action 3C: tail jump to `band_recall(11)`, 430 MHz. [high]
- **`0xFFF222C4`** `mic_band_gene_key` (`sub_FFF222C4`) — Action 3D: tail jump to `band_recall(12)`, general coverage. [high]
- **`0xFFF222C8`** `band_change_allowed` (`sub_FFF222C8`) — Returns 0 during DV transmit or when the region flags forbid band item 0xAAFB (`sub_FFF06B8E`), else 1. [high]
- **`0xFFF222FA`** `band_recall` (`sub_FFF222FA`) — Loads a band stacking register: `sub_FFF06AB2` saves the current record to the register of its band and loads the requested band's one (the next of three when it is the same band), stores frequency and mode, runs the clean-up sequence and returns 1. Refused (returns 2) in DR mode or when `band_change_allowed` returns 0. [high]
- **`0xFFF2234B`** `memo_pad_key` (`sub_FFF2234B`) — Action 43, MPAD key: short = read the memo pad, 0.5 s hold = write. [high]
- **`0xFFF22362`** `memo_pad_write` (`sub_FFF22362`) — Stores the current 36-byte record as the newest memo pad entry (`sub_FFF35B54` shifts the older ones and drops a duplicate); beep 3; error on a blank channel. [high]
- **`0xFFF2237E`** `memo_pad_read` (`sub_FFF2237E`) — Calls up the next memo pad entry with `sub_FFF35BB5(1)`, stores it as frequency and mode and runs the clean-up sequence. Silently ignored in DR mode, call mode and DV transmit. [high]
- **`0xFFF223EC`** `mic_up_down_key` (`sub_FFF223EC`) — Actions 3/4 and their hold versions EE/EF (DOWN enters at 0xFFF223EF): UP/DOWN of the microphone. Copies repeat flag 0xAAFC b6 into b5, sets the repeat interval, then tunes the VFO by one step, or moves to the next non-blank memory, call channel, weather channel or DR call sign as listed in the table above; returns 0 on repeats, 1 on step, or 2 when refused. [high]
- **`0xFFF22606`** `finp_open_key` (`sub_FFF22606`) — Action 45, F-INP key: opens the direct-entry keypad (on release for a touch, at once for a mic key); refused in DR mode. [high]
- **`0xFFF22640`** `finp_open` (`sub_FFF22640`) — Opens screen 7 and starts the entry state. [high]
- **`0xFFF2264C`** `finp_start` (`sub_FFF2264C`) — Sets 0xD60E b7 (keypad active), requests a redraw and restarts the level popup timer (`sub_FFF0F3E5`). [high]
- **`0xFFF22661`** `finp_end` (`sub_FFF22661`) — If the keypad state is active: ends the current entry (`finp_entry_clear`), clears 0xD60E b7, redraws and restarts the level popup timer (`sub_FFF0F3E5`). Called by every function that leaves the keypad or changes frequency. [high]
- **`0xFFF22685`** `finp_cancel_key` (`sub_FFF22685`) — Action 46: ends the entry, plays the error beep itself and closes the keypad (on release for a touch). Also called from the idle timeout code `sub_FFF10760`. [high]
- **`0xFFF226B1`** `finp_cancel_release` (`sub_FFF226B1`) — Release callback of `finp_cancel_key`: `finp_close_page`, returns 0. [high]
- **`0xFFF226B7`** `finp_return_key` (`sub_FFF226B7`) — Action 47: return key while an entry is in the fraction part; ends the entry with beep 4 and closes the keypad after the 0.15 s highlight. [high]
- **`0xFFF226E4`** `finp_return_release` (`sub_FFF226E4`) — Delayed callback of `finp_return_key`: `finp_close_page`, returns 0. [high]
- **`0xFFF226EA`** `finp_close_page` (`sub_FFF226EA`) — Closes the keypad page if screen 7 is showing; otherwise nothing. [high]
- **`0xFFF226FA`** `finp_digit_key` (`sub_FFF226FA`) — Action F0: translates item 0xAAFB through 0xFFF9B5DA (1-9, 0, 10 = point) and gives it to `finp_add_symbol`; error beep if not accepted. [high]
- **`0xFFF22740`** `finp_ce_key` (`sub_FFF22740`) — Action F1, CE: clears the entry, keeps the keypad open. [high]
- **`0xFFF22762`** `finp_enter_frequency` (`sub_FFF22762`) — Action F2, ENT. Adds the decimal point if it is missing and at most 3 digits were typed (4-8 digits without a point count as units of 10 Hz), shifts zeros in until the fraction is complete, packs the ten digits to BCD and compares with 4294967295, converts to Hz, checks the tuning range and stores the frequency; closes the keypad with beep 4. Any failure runs `finp_reject`. [high]
- **`0xFFF22835`** `finp_enter_release` (`sub_FFF22835`) — Delayed callback after a successful ENT: `finp_close_page`. [high]
- **`0xFFF2283B`** `finp_enter_memory` (`sub_FFF2283B`) — Action F3, MEMO key: takes an entry of 1-3 digits as a memory number 1-109 and selects it with `sub_FFF2ACDD`. Refused with more than 3 digits, with a decimal point, during priority watch and in DV transmit on a memory. [high]
- **`0xFFF228E5`** `finp_memory_release` (`sub_FFF228E5`) — Delayed callback after a memory number was accepted: `finp_close_page`. [high]
- **`0xFFF228EB`** `finp_enter_split` (`sub_FFF228EB`) — Action F4, SPLIT key: 1-4 digits (< 10000) are a split offset in kHz, negative after a leading point. Switches split on, copies the main record to record 1, adds the offset and closes the keypad with beep 4 (or runs `finp_reject` on failure). [high]
- **`0xFFF229A8`** `finp_split_release` (`sub_FFF229A8`) — Delayed callback after a split offset was accepted: `finp_close_page`. [high]
- **`0xFFF229AE`** `split_tx_offset_apply` (`sub_FFF229AE`) — Adds `offset * 1000` Hz to record 1 (the transmit half), limits it to the tunable range in that direction with `sub_FFF0E55D` and stores the frequency. [high]
- **`0xFFF229E6`** `finp_reject` (`sub_FFF229E6`) — Action F5 and common failure path: clears the entry, swallows a touch, plays the error beep itself and returns 0. [high]
- **`0xFFF22A0E`** `finp_add_symbol` (`sub_FFF22A0E`) — Adds a digit 0-9 or the point (10) to the entry. The first symbol clears the cells; the digit count stops at 8 (0xAB15). A point as the first symbol (non-blank channel only) keeps the MHz part of the current frequency 0x084C / 1000000; a later point moves up to 3 (0xAB16) typed digits into the MHz cells. Returns 0 when accepted, 1 if not possible. [high]
- **`0xFFF22AB1`** `finp_point_not_allowed` (`sub_FFF22AB1`) — Returns 1 if the decimal point is already set or more than 3 digits were typed. [high]
- **`0xFFF22ACD`** `finp_set_point` (`sub_FFF22ACD`) — Moves the last typed digits (4 cells from 0xD603 + 0xAB15 - 0xAB16 = 0xD608) into the 4 MHz cells, replaces leading blanks by 0, blanks the 6 fraction cells, sets 0xD60E b5 and restarts the digit count. [high]
- **`0xFFF22AE5`** `finp_set_mhz` (`sub_FFF22AE5`) — Same as `finp_set_point` but copies the 4 MHz digit cells from the 4-byte pointer argument (filled from the current frequency by `finp_add_symbol`). [high]
- **`0xFFF22B0B`** `finp_shift_in` (`sub_FFF22B0B`) — Shifts a digit in from the right, over all 10 cells before the point or the 6 fraction cells after it, returning the shifted-out byte from `sub_FFF1ABFD` (unused by callers). With the normal limits (8 - 3 = 5) the digit is written to 0xD60C first and then shifted, so it lands in the 10 Hz cell 0xD60B and the 1 Hz cell becomes 0; if the difference were 6 it would shift first and use the 1 Hz cell. [high]
- **`0xFFF22B57`** `finp_blanks_to_zero` (`sub_FFF22B57`) — Replaces leading 0x0F cells by 0 from the pointer up to the first digit. [high]
- **`0xFFF22B64`** `finp_entry_start` (`sub_FFF22B64`) — Marks the entry as started (0xD60E b6 set, b5 cleared), zeroes the digit count and blanks the 10 cells. [high]
- **`0xFFF22B88`** `finp_entry_clear` (`sub_FFF22B88`) — Ends a started entry (clears 0xD60E b6) and redraws, so the display shows the real frequency again. [high]
- **`0xFFF22B9F`** `menu_key` (`sub_FFF22B9F`) — Action 44, MENU key: shows the next function panel, M-1, M-2, M-3 (screens 0-2 with wrap) or D-1/D-2 (screens 0x22/0x23) in DR mode. [high]
