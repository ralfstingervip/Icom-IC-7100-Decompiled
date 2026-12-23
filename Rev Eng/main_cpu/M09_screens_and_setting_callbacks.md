# Screen stack helpers, page checks and setting callbacks

This part holds the small functions that sit between the menu system and the radio. The first group works on the screen stack: it closes pages, enters and leaves the DR screens and remembers where to return. The second group answers the question "may this page open now?" for 24 pages (24 functions, one of them unused). The third and largest group is the set of callbacks that run after a setting has been changed; they are reached only through tables, so none of them has a direct caller in the code.

The last group is the bar-setting panel (screen 0x20), where COMP, NB, NR, VOX and BK-IN levels are changed with the dial. The menu tables themselves are described in `M06_menus_and_settings.md`.

## How it works

### Screen stack

The number of the screen being shown is 0xC0D9. Screens 0x00-0x24 are base panels, 0x25-0xD1 are pages. When a page is opened, the old number is pushed to 0xC0E0 (16-bit entries, depth in 0xC0F4). `sub_FFF3C0ED` opens a screen, `sub_FFF3BF6F` closes one level, `sub_FFF3C2D6` closes all levels (all three belong to the previous part).

DR mode uses its own base panels. On entry the current pair of panel numbers is parked in 0xC0F5/0xC0F7 and screen 0x22 is opened; on exit the pair is restored. During a priority watch between a VFO frequency and a DR channel the radio changes between both modes all the time. For this case two pairs exist (0xC0F5/F7 for the VFO side, 0xC0F9/FB for the DR side), and the new panel is only drawn if no page (screen number above 0x24) lies on top.

### "May this page open" checks

Offset +0x0C of the 24-byte screen definition (0xFFF86248 + (screen − 0x25) * 24) is a check function, or 0 when the page can always open. The menu code calls it with a pointer to a beep code. Result 1 = blocked, 0 = open the page. Beep code 0 = no sound, 1 = normal, 2 = error beep. Some checks also show a notice with `msg_notice`.

| Screen | Title | Check | Blocked when |
|---|---|---|---|
| 3C | DV Auto Reply (record) | 0xFFF3C5CB | the QSO recorder is running (notice 0x47) or the voice module refuses |
| 40 | CSV FORMAT | 0xFFF3C620 | QSO Log or RX History Log is on (notice 0x5B) |
| 6B | RTTY DECODE LOG SET | 0xFFF3C64A | the decode log is on (notice 0x48) |
| 76 | SD CARD INFO | 0xFFF3C603 | the card is not ready (the reason is shown) |
| 83 | CALL SIGN | 0xFFF3C69F | weather channel mode or blank channel |
| 84 | YOUR SELECT | 0xFFF3C6BF | DR mode, transmitting, name search still running |
| 85 | RPT2 SELECT | 0xFFF3C6FB | DR, no duplex, split, transmitting, name search still running |
| 86, A1 | MY CALL SIGN | 0xFFF3C762 | transmitting |
| 87 / 98 / 9D | REPEATER GROUP (TO, second TO, FROM) | 0xFFF3C775 / 0xFFF3C86D / 0xFFF3C954 | no usable repeater group |
| 88 / 99 | YOUR CALL SIGN | 0xFFF3C790 / 0xFFF3C890 | no selectable call sign |
| 89 / 9A / 8B | RX HISTORY | 0xFFF3C7D0 / 0xFFF3C8B7 / 0xFFF3C852 | history in use or without usable entry |
| 8A / 9B / 9F | TX HISTORY | 0xFFF3C7F9 / 0xFFF3C8E0 / 0xFFF3C9A1 | history in use or without usable entry |
| 9E | NEAR REPEATER | 0xFFF3C971 | GPS off, or no valid position |
| C0 | DIRECT INPUT(RPT) | 0xFFF3C939 | the FROM repeater has no gateway |
| C5 | DUP Offset | 0xFFF3C671 | DR, weather channel mode or blank channel |

### Setting callbacks

Three tables hold callback addresses. Each callback runs after the new value is in RAM.

| Table | Entry size, callback offset | Content |
|---|---|---|
| 0xFFF81D1C | 32, +0x14 | 0x104 settings (SET menu) |
| 0xFFF85B58 | 36, +0x20 | edit records (typed numbers and texts) |
| 0xFFF87280 | 32, +0x14 | 10 bar items (COMP, NB, NR, VOX, BK-IN) |

Many callbacks only set a "work to do" bit in 0xD5AB; the main loop does the work later:

| Bit | Work |
|---|---|
| 1 | send new parameters to the Sub CPU (`sub_FFF3DE64`) |
| 2 | write the reference D/A converter |
| 4 | redraw the display |
| 5 | refresh relays, filters and other hardware (`hardware_refresh`, 0xFFF1832D) |
| 6 | update the IF DSP parameters |
| 7 | recalculate the RF front end: synthesizer record 0x774, relays, filters, level tables (0xFFF35D6D) |

RX tone control has two rules. HPF and LPF must keep HPF < LPF; when they meet, the field that is not under the cursor moves by one step. For SSB, AM, FM and DV the HPF/LPF pair and the bass/treble pair exclude each other: changing one pair puts the other pair back to its default (HPF 0 = off, LPF 0x19 = off, bass and treble 5 = flat).

### Bar-setting panel

Each bar item has 32 bytes at 0xFFF87280: value pointer, size (+4), step (+5), "skip" flag (+6), default (+8), minimum (+0x0C), maximum (+0x10), callback (+0x14), title (+0x18) and number formatter (+0x1C).

| Item | Title | RAM | Range, default, step | Callback |
|---|---|---|---|---|
| 0 | COMP Level | C413 | 0-10, 5, 14 counts | 0xFFF3CB75 |
| 1 | 1: NB Level | C414 | 0-255, 128, 1 | 0xFFF3CB75 |
| 2 | 2: NB Depth | C415 | 0-9, 7, 14 | 0xFFF3CB75 |
| 3 | 3: NB Width | C416 | 0-255, 128, 1 | 0xFFF3CB75 |
| 4 / 5 | NR Level (normal / DR) | C417 / C418 | 0-15, 4, 10 | 0xFFF3CB75 |
| 6 | 1: VOX Gain | C419 | 0-255, 128, 1 | 0xFFF3CCE6 |
| 7 | 2: Anti-VOX | C41A | 0-255, 128, 1 | 0xFFF3CCE6 |
| 8 | 3: VOX Delay | C41B | 0-20 (0.1 s), 2, 7 | 0xFFF3CA6A (nothing to do) |
| 9 | Break-IN Delay | C41C | 20-130 (0.1 dot), 75, 2 | 0xFFF3CCEA |

Items are arranged in 6 groups (0x36AC); the last item number of each group is in 0xFFF9CA4E = 0, 2, 0, 0, 2, 0. The cursor of each group is remembered at 0xC468 + 4 * group. The panel key steps to the next item; holding the default key for 0.8 s writes the default.

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| 0xC0D9 / 0xC0DB | current screen / base panel to return to | all of the first group |
| 0xC0E0, 0xC0F4 | screen stack and its depth | 0xFFF3C334, 0xFFF3C300 |
| 0xC0F5-0xC0FB | parked panel pairs for VFO and DR | 0xFFF3C37C, 0xFFF3C3AD |
| 0x36AA, 0x36AE | return screen, previous screen | 0xFFF3C400, 0xFFF3C52B |
| 0xFFF8CCD4 | DR replacement of return screens: panels 0D, 1A, 0C, 19 give 22, 23, 23, 23 | dumped |
| 0xC2E7 / C2EE / C2F5 / C2FA | RX HPF, LPF, bass, treble, 7, 7, 5 and 5 modes (SSB, AM, FM, WFM, DV, CW, RTTY) | 0xFFF3CA04 and the setting table |
| 0x3420 | cursor in the page: which field was edited | HPF/LPF callbacks |
| 0xD923-0xD928 | bar panel: item, top row, last item, visible rows, first flat index, flat index | 0xFFF3CF18 |
| 0xC468 (80 bytes) | saved cursor and top row per bar group | 0xFFF3CFAF |
| 0xE9DF | allows bar items with the skip flag | 0xFFF3CFD6 |

## Interfaces

- Called by the menu system (`M06_menus_and_settings.md`) through the tables above, and by `session_init` (0xFFF1B9B1) at power-up.
- To the IF DSP, Sub CPU and hardware only through 0xD5AB.
- To CI-V: `civ_queue_tx_freq` (0xFFF06EFF) after a new duplex offset and `civ_port_restart` (0xFFF06BE1) after a new baud rate.
- To the D-STAR lists (parts from 0xFFF4B000 up): tests for usable repeater groups, call signs and histories (`M11_dr_from_to_selection.md`).

## Open questions

- `sub_FFF3C52B`, `sub_FFF3C5BC` and `sub_FFF3C5C5` have no caller and no table entry in this firmware.
- Resolved: beep code 1 is the standard short 1000 Hz confirm beep (36 ms, `a0 48 00 00` in `0xFFF7D33C`, played via `beep_play` `0xFFF05BD0`, `M01_operating_helpers.md`) returned by menu checks (`menu_action_blocked_query` `0xFFF2C146`) together with result 0 ("action allowed").

## Functions

### Screen stack

- **`0xFFF3C300`** `screen_close_until` (`sub_FFF3C300`) — Closes stacked pages one by one until screen `R1` is the current one or the stack is empty. Used by many "back to page X" paths, also by CI-V handlers. [high]
- **`0xFFF3C31E`** `screen_close_everything` (`sub_FFF3C31E`) — Hard return to the base panel: cancels the quick menu (`sub_FFF373DE`), dismisses the message window, clears 0xAF79 and closes all pages, then continues in 0xFFF3C2E8. [high]
- **`0xFFF3C334`** `screen_in_stack` (`sub_FFF3C334`) — Searches the stack at 0xC0E0 for screen `R1`; 1 when it is one of the pages below the current one. [high]
- **`0xFFF3C35B`** `screen_open_or_stacked` (`sub_FFF3C35B`) — 1 when screen `R1` is the current screen (0xC0D9) or lies in the stack. [high]
- **`0xFFF3C37C`** `screen_enter_dr` (`sub_FFF3C37C`) — Used when DR mode is switched on: closes all pages, saves the current panel pair to 0xC0F5/0xC0F7 and opens the DR panel 0x22. [high]
- **`0xFFF3C392`** `screen_leave_dr` (`sub_FFF3C392`) — Used when DR mode is switched off: closes all pages, restores the panel pair from 0xC0F5/0xC0F7, opens the panel, hides the overlay and cancels the D-STAR ticker. [high]
- **`0xFFF3C3AD`** `screen_swap_dr_priority` (`sub_FFF3C3AD`) — Panel exchange for a priority watch that changes between VFO and DR. `R1` = 0 with `R2` = 1 parks the DR pair in 0xC0F9/0xC0FB and brings the VFO pair back; `R1` = `R2` = 0 does the opposite; `R1` = 1 only restores the DR pair. The panel is opened only when the current screen is a base panel (below 0x25). [med]
- **`0xFFF3C400`** `screen_dr_return_fixup` (`sub_FFF3C400`) — Called while a screen is opened. In DR mode it replaces the return screen 0x36AA and the base panel 0xC0DB with DR panels when the current panel is 0D, 1A, 0C or 19 (table 0xFFF8CCD4, 0xFFFF = leave). [high]
- **`0xFFF3C45E`** `screen_show_scan_panel` (`sub_FFF3C45E`) — Called when a scan starts (`R1` = 1): ends touch calibration, closes pages down to the M panels 0-2, opens panel 0 if needed and then panel 9 (SCAN). Nothing happens when panel 9 is already shown. [high]
- **`0xFFF3C492`** `screen_close_not_restorable` (`sub_FFF3C492`) — Session start: closes every page whose definition has bit 0 of byte +0x11 set, because such a page must not be shown after power-on. After 255 rounds it gives up and opens the home panel 0, or 0x22 in DR mode. [high]
- **`0xFFF3C4DD`** `screen_close_memory_name` (`sub_FFF3C4DD`) — Closes page CB (MEMORY NAME) if it is the one being shown. [high]
- **`0xFFF3C4ED`** `screen_close_keyer_editor` (`sub_FFF3C4ED`) — Closes page CC, the text editor of a KEYER MEMORY, if it is on top. [high]
- **`0xFFF3C4FD`** `screen_close_tone_panel` (`sub_FFF3C4FD`) — Closes panel 0B (repeater tone / TSQL / DTCS frequency) if shown. [high]
- **`0xFFF3C50C`** `screen_close_dsql_panel` (`sub_FFF3C50C`) — Closes panel 0C (digital squelch) if shown. [high]
- **`0xFFF3C51B`** `screen_close_mw_panel` (`sub_FFF3C51B`) — Closes panel 24, the memory write (MW) panel, if shown. [high]
- **`0xFFF3C52B`** `screen_reopen_previous` (`sub_FFF3C52B`) — Opens the screen number stored in 0x36AE. No caller was found. [high]
- **`0xFFF3C536`** `screen_back_from_my_call` (`sub_FFF3C536`) — After the choice of a MY CALL SIGN: goes from page 86 back to page 83 (CALL SIGN), or from page A1 back to page A0 (MY STATION), depending on which one is in the stack. [high]
- **`0xFFF3C566`** `screen_close_call_editors` (`sub_FFF3C566`) — Closes the call sign text editors BB (YOUR), BC (RPT1) and BD (RPT2) including a message window on top of them; needed when the edited call sign is no longer valid. [high]
- **`0xFFF3C582`** `screen_back_from_call_select` (`sub_FFF3C582`) — When page 84 (YOUR SELECT) is open or page 85 (RPT2 SELECT) is shown, closes pages down to 83 (CALL SIGN). [high]
- **`0xFFF3C5A8`** `screen_close_dup_offset` (`sub_FFF3C5A8`) — Closes page C5 (DUP Offset) and cancels its quick menu, for example when the channel becomes blank. [high]
- **`0xFFF3C5BC`** `screen_previous_get` (`sub_FFF3C5BC`) — Returns the previous screen number 0x36AE. No caller was found. [high]

### Checks before a page opens

- **`0xFFF3C5C5`** `page_check_always_blocked` (`sub_FFF3C5C5`) — Constant answer 1 (blocked). No screen definition uses it. [high]
- **`0xFFF3C5CB`** `page_check_dv_auto_reply` (`sub_FFF3C5CB`) — Page 3C, recording of the DV Auto Reply voice: refused with notice 0x47 ("Now recording QSO") and error beep while the QSO recorder is active (0xC3E3 = 1 or 0x11AD4 = 1); otherwise the recorder's own test `sub_FFF6AC8C` decides. [high]
- **`0xFFF3C603`** `page_check_sd_info` (`sub_FFF3C603`) — Page 76, SD CARD INFO: asks `sub_FFF6B3C0(0x0E)` whether the card is usable and lets `sub_FFF6B3F3` display the reason when it is not. [high]
- **`0xFFF3C620`** `page_check_csv_format` (`sub_FFF3C620`) — Page 40, CSV FORMAT: while QSO Log (0xC3ED) or RX History Log (0xC3EE) is on the format must not change; shows notice 0x5B. [high]
- **`0xFFF3C64A`** `page_check_rtty_log_set` (`sub_FFF3C64A`) — Page 6B, RTTY DECODE LOG SET: refused with notice 0x48 while Decode Log (0xC430) is on. [high]
- **`0xFFF3C671`** `page_check_dup_offset` (`sub_FFF3C671`) — Page C5, DUP Offset: refused with an error beep in DR mode (0xBF33), in weather channel mode and on a blank channel. [high]
- **`0xFFF3C69F`** `page_check_call_sign` (`sub_FFF3C69F`) — Page 83, CALL SIGN: refused with an error beep in weather channel mode or on a blank channel. [high]
- **`0xFFF3C6BF`** `page_check_your_select` (`sub_FFF3C6BF`) — Page 84, YOUR SELECT: error beep in DR mode or while transmitting; silently refused while the search for the present UR call in the lists is still running (first byte of 0x3F3C = 0). [high]
- **`0xFFF3C6FB`** `page_check_rpt2_select` (`sub_FFF3C6FB`) — Page 85, RPT2 SELECT: loads the work copy of the record first. Needs normal mode, a duplex direction, no split and receive state; otherwise error beep. Refused without beep while the list search for the R1 or R2 call is still running (0x3F40, 0x3F44). [high]
- **`0xFFF3C762`** `page_check_my_call` (`sub_FFF3C762`) — Pages 86 and A1, MY CALL SIGN: the own call sign may not be changed during a transmission (0xD5A8 b7). [high]
- **`0xFFF3C775`** `page_check_to_repeater_group` (`sub_FFF3C775`) — Page 87, REPEATER GROUP for the TO side: refused when no group contains a repeater with gateway (`gateway_groups_count`, 0xFFF4D226). [high]
- **`0xFFF3C790`** `page_check_to_your_call` (`sub_FFF3C790`) — Page 88, YOUR CALL SIGN: refused when `your_call_count` (`sub_FFF5AE91`, `M13_storage_task_and_histories.md`) returns 0. In simplex or split the argument is 1 (excluding entries that contain only `/` repeater calls, requiring `0xF1E2` non-zero). [high]
- **`0xFFF3C7D0`** `page_check_to_rx_history` (`sub_FFF3C7D0`) — Page 89, RX HISTORY as TO source: silently refused while the history is being updated (`rx_history_busy`, `0xFFF4B324`, `M11_rx_history_and_call_sign_screens.md`), error beep when it has no call sign for list type 2. [high]
- **`0xFFF3C7F9`** `page_check_to_tx_history` (`sub_FFF3C7F9`) — Page 8A, TX HISTORY as TO source: silently refused while the names are still being searched; else it looks for the first resolved entry and opens the list at that position with `sub_FFF53046(index, count, 2)`. [high]
- **`0xFFF3C852`** `page_check_rx_history_view` (`sub_FFF3C852`) — Page 8B, RX HISTORY as opened from the SET menu: only tests that the history is not being updated. [high]
- **`0xFFF3C86D`** `page_check_dr_repeater_group` (`sub_FFF3C86D`) — Page 98, REPEATER GROUP opened from the DR TO menu: needs a group with gateway repeaters, and the FROM repeater must have a gateway itself (`from_has_gateway`, 0xFFF4D14F). [high]
- **`0xFFF3C890`** `page_check_dr_your_call` (`sub_FFF3C890`) — Page 99, YOUR CALL SIGN in DR mode: same `your_call_count` (`0xFFF5AE91`) check as `0xFFF3C790`, passing argument 1 (exclude `/` calls) when the FROM repeater has no gateway. [high]
- **`0xFFF3C8B7`** `page_check_dr_rx_history` (`sub_FFF3C8B7`) — Page 9A, RX HISTORY in DR mode: refused while updating (`rx_history_busy`, `0xFFF4B324`), or without an entry of list type 1. [high]
- **`0xFFF3C8E0`** `page_check_dr_tx_history` (`sub_FFF3C8E0`) — Page 9B, TX HISTORY in DR mode: finds the first usable destination and opens the list with mode 1. [high]
- **`0xFFF3C939`** `page_check_direct_rpt` (`sub_FFF3C939`) — Page C0, DIRECT INPUT(RPT): typing a destination repeater is only useful when the FROM repeater has a gateway. [high]
- **`0xFFF3C954`** `page_check_from_repeater_group` (`sub_FFF3C954`) — Page 9D, REPEATER GROUP for the FROM side: refused when `sub_FFF4D0E7(0)` (`repeater_groups_usable_count`) finds no group with an access repeater. [high]
- **`0xFFF3C971`** `page_check_near_repeater` (`sub_FFF3C971`) — Page 9E, NEAR REPEATER: needs GPS Select (0xC34A) on, and either the manual position (value 2) or a received valid position (0x11527 not −1). [high]
- **`0xFFF3C9A1`** `page_check_from_tx_history` (`sub_FFF3C9A1`) — Page 9F, TX HISTORY for the FROM side: searches the history for repeaters that can be used for access (count `sub_FFF4D3BE`, test `sub_FFF4D399`) and opens the list with mode 0. [high]

### Setting callbacks: general

- **`0xFFF3CA04`** `rx_tone_reset_if_hpf_lpf` (`sub_FFF3CA04`) — If the RX HPF or LPF of mode index `R1` differs from "off" (0 and 0x19), sets bass and treble of the same mode back to 5 (flat). [high]
- **`0xFFF3CA36`** `rx_hpf_lpf_reset_if_tone` (`sub_FFF3CA36`) — Counterpart of 0xFFF3CA04: if bass or treble of mode index `R1` is not 5, switches HPF and LPF of that mode off. [high]
- **`0xFFF3CA6A`** `setting_apply_none` (`sub_FFF3CA6A`) — Single return instruction. It is the callback of about 100 settings that are read only at the moment of use, of the SPLIT Offset edit record and of the VOX Delay bar. [high]
- **`0xFFF3CA6B`** `apply_lcd_brightness` (`sub_FFF3CA6B`) — Settings 6A-6C, LCD Contrast, LCD Backlight and Key Backlight: sends the three levels to the controller. [high]
- **`0xFFF3CA6F`** `apply_beep_level` (`sub_FFF3CA6F`) — Settings 02 and 03, Beep Level and its limit switch: recalculates the beep volume and requests a DSP update. [high]
- **`0xFFF3CA7C`** `apply_user_band_edge` (`sub_FFF3CA7C`) — Edit record 1, User Band Edge: sets 0xD5AB b7. The RF front end code (0xFFF35D6D) then also tests again whether transmitting is allowed. [high]
- **`0xFFF3CA85`** `apply_ref_adjust` (`sub_FFF3CA85`) — Setting 2E, REF Adjust: sets 0xD5AB b2, which writes the new value to the D/A converter of the reference oscillator. [high]
- **`0xFFF3CA8E`** `apply_connector_setting` (`sub_FFF3CA8E`) — Settings 53 (VSEND Select) and 5B-5F (ACC, DATA and USB modulation inputs): requests the hardware refresh and a DSP update. [high]
- **`0xFFF3CA99`** `apply_band_edge_beep` (`sub_FFF3CA99`) — Setting 05, Band Edge Beep: sets the same RF front end bit 0xD5AB b7, because value 3 changes the permitted transmit ranges to the user edges. [high]
- **`0xFFF3CAA2`** `apply_rf_sql_control` (`sub_FFF3CAA2`) — Setting 06, RF/SQL Control: evaluates the RF/SQL knob again with `rf_sql_knob_apply`, unless 0xD5A8 b2 is set or the value was last set by CI-V (0xD616 b6). [high]
- **`0xFFF3CABA`** `apply_dup_offset` (`sub_FFF3CABA`) — Edit record 2, DUP Offset: stores the record with 0xFFF3EEF8; with duplex on and split off the transmit frequency changes, so CI-V message 1C 03 is queued. Requests a complete frequency update. [high]
- **`0xFFF3CAEC`** `apply_tuner_preset_clear` (`sub_FFF3CAEC`) — Setting 15, Tuner Preset Memory Clear: copies "item armed" to 0xD929 and restarts the blinking of the selection. [med]
- **`0xFFF3CB0A`** `apply_9600_mode` (`sub_FFF3CB0A`) — Setting 69, 9600bps Mode: hardware refresh and DSP update, because the DATA jack signal path changes. [high]
- **`0xFFF3CB15`** `apply_tuner_switch` (`sub_FFF3CB15`) — Setting 16, [TUNER] Switch (common or per band): continues in `tuner_mode_setting_changed`. [high]
- **`0xFFF3CB19`** `apply_lock_function` (`sub_FFF3CB19`) — Setting 18, Lock Function: an active lock is kept but changes its kind, from panel lock (0xC0CF b3) to dial lock (b4) or back. [high]
- **`0xFFF3CB41`** `apply_memopad_count` (`sub_FFF3CB41`) — Setting 19, Memopad Numbers (5 or 10): continues in the memo pad code, which adapts the list. [high]
- **`0xFFF3CB45`** `apply_cw_normal_side` (`sub_FFF3CB45`) — Setting 1F, CW Normal Side (LSB/USB): sets the three bits 0xE0, because the carrier point and the filter side change. [high]
- **`0xFFF3CB54`** `apply_civ_baud` (`sub_FFF3CB54`) — Setting 60, CI-V Baud Rate: restarts the CI-V serial port with the value 0xC31C. [high]
- **`0xFFF3CB61`** `apply_usb2_function` (`sub_FFF3CB61`) — Setting 64, USB2 Function: calls the port assignment `0xFFF4FEE1` for port 1. [high]
- **`0xFFF3CB67`** `apply_data1_function` (`sub_FFF3CB67`) — Setting 65, DATA1 Function: the same assignment for port 2, the DATA1 jack. [high]
- **`0xFFF3CB6D`** `apply_gps_out` (`sub_FFF3CB6D`) — Setting 66, GPS Out: continues in `gps_out_setting_changed`, which empties the output ring when the output was switched on. [high]
- **`0xFFF3CB71`** `apply_dv_data_baud` (`sub_FFF3CB71`) — Setting 67, DV Data/GPS Out Baud: continues in `gps_out_mode_setting_changed`, which blocks the output until the next start (0xDD2B = 1) and empties the ring. [high]
- **`0xFFF3CB75`** `apply_dsp_update` (`sub_FFF3CB75`) — Sets 0xD5AB b6. Shared by the settings that only change numbers in the IF DSP: 00 and 01 (Monitor), 45-52 (TX tone and SSB TBW), 58-5A (ACC/USB output), BA, BC, BD (speech), D0 (CW rise time), and by the bar items COMP, NB and NR. [high]
- **`0xFFF3CB7E`** `apply_speaker_out` (`sub_FFF3CB7E`) — Setting 22, Speaker Out: sets 0xD5AB b5, so the audio path is switched by the hardware refresh. [high]
- **`0xFFF3CB87`** `apply_mic_af_out` (`sub_FFF3CB87`) — Setting 23, MIC AF Out: when it was switched off, clears 0xAA45 b6, sets b5 and restarts the timer 0xDA00 to end the audio on the microphone connector cleanly; then requests the hardware refresh. [med]

### Setting callbacks: SWR graph

The 18 step callbacks belong to settings E1-F2. Each passes its band slot to 0xFFF3CBB0, which overwrites the stored plot of the band in EEPROM with the blank record 0xFFF9CAE4 (0xFFF3E87B) and redraws the graph if this band is shown (0xFFF3E43E).

- **`0xFFF3CBB6`** `apply_swr_step_lf` (`sub_FFF3CBB6`) — Setting E1: erases the plot of slot 0, below 1.6 MHz. [high]
- **`0xFFF3CBBA`** `apply_swr_step_160m` (`sub_FFF3CBBA`) — Setting E2: new step for 1.6-2 MHz, plot of slot 1 erased. [high]
- **`0xFFF3CBBE`** `apply_swr_step_80m` (`sub_FFF3CBBE`) — Setting E3: drops the stored 80 m plot (slot 2, 2-6 MHz). [high]
- **`0xFFF3CBC2`** `apply_swr_step_40m` (`sub_FFF3CBC2`) — Setting E4: slot 3, 6-8 MHz; the measured 40 m values do not fit the new step and are cleared. [high]
- **`0xFFF3CBC6`** `apply_swr_step_30m` (`sub_FFF3CBC6`) — Setting E5: slot 4 covers 8-11 MHz (30 m); clears its plot. [high]
- **`0xFFF3CBCA`** `apply_swr_step_20m` (`sub_FFF3CBCA`) — Setting E6: 20 m graph, slot 5 (11-15 MHz). [high]
- **`0xFFF3CBCE`** `apply_swr_step_17m` (`sub_FFF3CBCE`) — Setting E7: 17 m graph, slot 6 (15-20 MHz). [high]
- **`0xFFF3CBD2`** `apply_swr_step_15m` (`sub_FFF3CBD2`) — Setting E8: invalidates the 15 m curve, slot 7 (20-22 MHz). [high]
- **`0xFFF3CBD6`** `apply_swr_step_12m` (`sub_FFF3CBD6`) — Setting E9: invalidates the 12 m curve, slot 8 (22-26 MHz). [high]
- **`0xFFF3CBDA`** `apply_swr_step_10m` (`sub_FFF3CBDA`) — Setting EA: step changed on 10 m; slot 9 (26-30 MHz) is blanked. [high]
- **`0xFFF3CBDE`** `apply_swr_step_30_45` (`sub_FFF3CBDE`) — Setting EB: slot 10 is the general range 30-45 MHz without amateur band; still gets its own blank plot. [high]
- **`0xFFF3CBE2`** `apply_swr_step_6m` (`sub_FFF3CBE2`) — Setting EC: 6 m, slot 11 (45-60 MHz, and 60-74.8 MHz in radios without 70 MHz). [high]
- **`0xFFF3CBE6`** `apply_swr_step_4m` (`sub_FFF3CBE6`) — Setting ED: 4 m, slot 12 (60-74.8 MHz) of European radios. [high]
- **`0xFFF3CBEA`** `apply_swr_step_vhf_low` (`sub_FFF3CBEA`) — Setting EE: slot 13, 74.8-129 MHz, a receive-only range. [high]
- **`0xFFF3CBEE`** `apply_swr_step_airband` (`sub_FFF3CBEE`) — Setting EF: slot 14, 129-144 MHz, also receive only. [high]
- **`0xFFF3CBF2`** `apply_swr_step_2m` (`sub_FFF3CBF2`) — Setting F0: 2 m graph, slot 15 (144-148 MHz). [high]
- **`0xFFF3CBF6`** `apply_swr_step_148_400` (`sub_FFF3CBF6`) — Setting F1: slot 16, 148-400 MHz. [high]
- **`0xFFF3CBFB`** `apply_swr_step_70cm` (`sub_FFF3CBFB`) — Setting F2: 70 cm graph, slot 17 (400 MHz and up). [high]
- **`0xFFF3CC00`** `apply_swr_bar_count` (`sub_FFF3CC00`) — Setting E0, Number of Graph Bar: one value 0xD9C5 is used for all bands; requests a new graph through 0xFFF3E443. [high]

### Setting callbacks: tone control, keyer, RTTY

- **`0xFFF3CC12`** `apply_ssb_rx_tone` (`sub_FFF3CC12`) — Settings 31 and 32, SSB RX bass and treble: resets the SSB HPF/LPF when needed (index 0) and requests a DSP update. [high]
- **`0xFFF3CC16`** `apply_am_rx_tone` (`sub_FFF3CC16`) — Settings 35 and 36, AM RX bass and treble (index 1), otherwise like SSB. [high]
- **`0xFFF3CC1A`** `apply_fm_rx_tone` (`sub_FFF3CC1A`) — Settings 39 and 3A: FM RX bass/treble, index 2. [high]
- **`0xFFF3CC1E`** `apply_dv_rx_tone` (`sub_FFF3CC1E`) — Settings 3D and 3E: DV RX bass/treble, index 4. [high]
- **`0xFFF3CC22`** `apply_wfm_rx_tone` (`sub_FFF3CC22`) — Settings 3F and 40: broadcast FM bass/treble. WFM has no HPF/LPF, so only the DSP update is requested. [high]
- **`0xFFF3CC6D`** `apply_ssb_rx_hpf_lpf` (`sub_FFF3CC6D`) — Settings 2F and 30: keeps HPF below LPF for SSB (index 0) by moving the field that is not under the cursor (0x3420), then resets bass/treble when a filter is on, and requests a DSP update. [high]
- **`0xFFF3CC71`** `apply_am_rx_hpf_lpf` (`sub_FFF3CC71`) — Settings 33 and 34: the HPF/LPF rule for AM (index 1). [high]
- **`0xFFF3CC75`** `apply_fm_rx_hpf_lpf` (`sub_FFF3CC75`) — Settings 37 and 38: the HPF/LPF rule for FM (index 2). [high]
- **`0xFFF3CC79`** `apply_dv_rx_hpf_lpf` (`sub_FFF3CC79`) — Settings 3B and 3C: the HPF/LPF rule for DV (index 4). [high]
- **`0xFFF3CC7D`** `apply_cw_rx_hpf_lpf` (`sub_FFF3CC7D`) — Settings 41 and 42: HPF/LPF order for CW (index 5); CW has no bass/treble, so nothing else is reset. [high]
- **`0xFFF3CC81`** `apply_rtty_rx_hpf_lpf` (`sub_FFF3CC81`) — Settings 43 and 44: HPF/LPF order for RTTY (index 6), also without bass/treble. [high]
- **`0xFFF3CC85`** `apply_contest_number` (`sub_FFF3CC85`) — Setting CB, Present Number: refreshes the displayed contest number (`contest_number_for_display`). [high]
- **`0xFFF3CC89`** `apply_side_tone_level` (`sub_FFF3CC89`) — Settings CC and CD, Side Tone Level and limit: calculates the new sidetone level and requests a DSP update. [high]
- **`0xFFF3CC96`** `apply_keyer_memory_display` (`sub_FFF3CC96`) — Setting 76, KEYER Memory Display: only a redraw (0xD5AB b4). [high]
- **`0xFFF3CC9F`** `apply_dot_dash_ratio` (`sub_FFF3CC9F`) — Setting CF, Dot/Dash Ratio: calculates the dash length again (`keyer_calc_dash_time`). [high]
- **`0xFFF3CCA3`** `apply_twin_peak_filter` (`sub_FFF3CCA3`) — Setting DC, Twin Peak Filter: switching on goes through `twin_peak_filter_set(1)`, which also forces the matching mark and shift; then DSP update. [high]
- **`0xFFF3CCBF`** `apply_rtty_mark_shift` (`sub_FFF3CCBF`) — Settings DD and DE, RTTY Mark Frequency and Shift Width: anything other than 2125 Hz (index 2) and the 170 Hz shift (index 0) switches the twin peak filter off. Recalculates the passband and requests DSP and frequency updates. [high]
- **`0xFFF3CCE6`** `apply_vox_levels` (`sub_FFF3CCE6`) — Bar items 6 and 7, VOX Gain and Anti-VOX: calculates the detector words with `vox_levels_update`. [high]
- **`0xFFF3CCEA`** `apply_bkin_delay` (`sub_FFF3CCEA`) — Bar item 9, Break-IN Delay: calculates the semi break-in hold time (`keyer_calc_bkin_delay`). [high]
- **`0xFFF3CCEE`** `apply_ptt_lock` (`sub_FFF3CCEE`) — Setting 0D, PTT Lock: withdraws a transmit request that came from CI-V (0xD5A8 b5). [high]
- **`0xFFF3CCF7`** `apply_time_out_timer` (`sub_FFF3CCF7`) — Setting 0C, Time-Out Timer: restarts the transmit time counter 0x370C, clears the last shown second 0xDA88 and closes the countdown notice. [high]
- **`0xFFF3CD0D`** `apply_auto_power_off` (`sub_FFF3CD0D`) — Setting 83, Auto Power OFF: counts as user activity, so the new delay starts now. [high]

### Setting callbacks: D-STAR and GPS

- **`0xFFF3CD11`** `apply_auto_reply` (`sub_FFF3CD11`) — Setting 85, Auto Reply: drops a pending automatic reply (0xDB7F b7). [high]
- **`0xFFF3CD15`** `apply_rx_record_rpt` (`sub_FFF3CD15`) — Setting 8C, RX Record (RPT): copies the option 0xC343 to the working flag 0xFB63. [med]
- **`0xFFF3CD22`** `apply_gps_alarm_group_area` (`sub_FFF3CD22`) — Settings 99 and 9A, Alarm Area (Group): gives the new size 0xC350 to `sub_FFF5B197` and marks the own position as changed (`own_position_changed_set`), so the alarm distance is tested again. [high]
- **`0xFFF3CD32`** `apply_gps_alarm_rx_area` (`sub_FFF3CD32`) — Setting 9B, Alarm Area (RX/Memory): only marks the own position as changed. [high]
- **`0xFFF3CD36`** `apply_gps_auto_tx` (`sub_FFF3CD36`) — Setting 92, GPS Auto TX: restarts the interval counter of the automatic position transmission (`gps_auto_tx_timer_restart`). [high]
- **`0xFFF3CD3A`** `apply_gps_tx_mode` (`sub_FFF3CD3A`) — Setting 91, GPS TX Mode: validates the selected sentences and requests a new GPS message (0xE6E6 = 1). [high]
- **`0xFFF3CD48`** `apply_gps_select` (`sub_FFF3CD48`) — Setting 93, GPS Select (off, external, manual): continues in `position_source_changed` (0xFFF544D3). [high]
- **`0xFFF3CD4C`** `apply_gps_sentences` (`sub_FFF3CD4C`) — Settings 9E-A3, the six GPS Sentence check boxes: `gps_sentence_validate` allows at most four; then 0xE6E6 = 1 as for the TX mode. [high]
- **`0xFFF3CD5A`** `apply_gps_message` (`sub_FFF3CD5A`) — Edit record 0E, GPS Message text: marks the text as changed (0xE1A3 b7). [high]
- **`0xFFF3CD5E`** `apply_gps_a_setting` (`sub_FFF3CD5E`) — Settings A4-B0 and the edit records 0F and 10, all items of the GPS-A (D-PRS) position report: sets 0xE439 b7, so the report is built again. [high]
- **`0xFFF3CD62`** `apply_rpt_utc_offset` (`sub_FFF3CD62`) — Setting F4 of the page REPEATER LIST EDIT: writes the UTC offset 0x36B0 into the repeater entry being edited. Also called by the editor `sub_FFF51355`. [high]
- **`0xFFF3CD6E`** `apply_rpt_group` (`sub_FFF3CD6E`) — Setting F5: writes the group number 0xD92B into the edited repeater entry. [high]
- **`0xFFF3CD7A`** `apply_rpt_use_from` (`sub_FFF3CD7A`) — Setting F6, USE(FROM): stores whether the repeater may be selected as access repeater (0xD92C). [high]
- **`0xFFF3CD86`** `apply_rpt_dup` (`sub_FFF3CD86`) — Setting F7, DUP: stores the duplex direction 0xD92D of the edited repeater. [high]
- **`0xFFF3CD92`** `apply_rpt_position` (`sub_FFF3CD92`) — Setting F8, POSITION: stores the position type (none, approximate, exact) 0xD92E of the edited repeater. [high]
- **`0xFFF3CD9E`** `apply_display_type` (`sub_FFF3CD9E`) — Setting 0x102, "Display Type" of the quick menu (0xC411, size of the text on the base screen): calls `scroll_dr_focus_changed` for the current screen, so the scrolling DR lines start again with the new layout. [high]

### Bar-setting panel

- **`0xFFF3CDAA`** `bar_key_next_item` (`sub_FFF3CDAA`) — Key action (table 0xFFF7F634): selects the next item of the group; only if the selection moved (result of `bar_step_item`) it saves the cursor, redraws and clears the partial dial counts. The returned beep code depends on 0xAAFC b4 only, not on whether the selection moved. [high]
- **`0xFFF3CDD6`** `bar_key_default` (`sub_FFF3CDD6`) — Key action (table 0xFFF7F63C): registers "hold for 200 * 4 ms = 0.8 s" with 0xFFF3CDEE as the hold function; a short press does nothing. [high]
- **`0xFFF3CDEE`** `bar_set_default` (`sub_FFF3CDEE`) — Hold function of the default key: copies the default of the selected item from the table to its variable, applies it, and returns beep code 3. [high]
- **`0xFFF3CE13`** `bar_defaults_all` (`sub_FFF3CE13`) — Factory reset: loads the defaults of all ten bar items. [high]
- **`0xFFF3CE51`** `settings_clear_volatile` (`sub_FFF3CE51`) — Session start: switches off options that must not survive power-off: 0xC31F, Tuner Preset Memory Clear (0xC2C9), BK (0xC344), EMR (0xC345), GPS Logger (0xC353) and 0xC41E. [high]
- **`0xFFF3CE6C`** `bar_cursors_clear` (`sub_FFF3CE6C`) — Clears the 80-byte table 0xC468 with the saved cursor positions. [high]
- **`0xFFF3CE7A`** `list_window_clamp` (`sub_FFF3CE7A`) — General list helper: from cursor, last item, wanted top row, number of visible rows and margin it returns the top row that keeps the cursor visible and the window inside the list. [high]
- **`0xFFF3CEFD`** `bar_close_if_blank` (`sub_FFF3CEFD`) — Closes the bar panel (screen 0x20) when the channel is blank. [high]
- **`0xFFF3CF18`** `bar_open_group` (`sub_FFF3CF18`) — Prepares group 0x36AC: last item, saved cursor (limited to the last item), top row and the flat index of the first item. `state_apply` also has a call to it (0xFFF3CECF), which is never reached because its condition compares 0x36AC with itself. [high]
- **`0xFFF3CF8C`** `bar_update_index` (`sub_FFF3CF8C`) — Calculates the flat index 0xD928 of the selected item from group and item. [high]
- **`0xFFF3CFAF`** `bar_save_cursor` (`sub_FFF3CFAF`) — Saves cursor and top row of the current group in 0xC468. [high]
- **`0xFFF3CFD6`** `bar_step_item` (`sub_FFF3CFD6`) — Moves the selection by one in direction `R1`. Items with the skip flag are passed over unless 0xE9DF is set; when no other item can be selected the old one stays. Returns 1 if the selection moved, else 0. [high]
- **`0xFFF3D03E`** `bar_next_item` (`sub_FFF3D03E`) — Moves the cursor to the following item and scrolls the window when needed. Stops at the last item; returns 1 when the cursor moved. [high]
- **`0xFFF3D08A`** `bar_previous_item` (`sub_FFF3D08A`) — Moves the cursor one item back, down to item 0, and scrolls up when needed; returns 1 when it moved. In this firmware only the unused direction 0 of 0xFFF3CFD6 calls it. [high]
- **`0xFFF3D0BA`** `bar_apply_current` (`sub_FFF3D0BA`) — Runs the callback of the item under the cursor. [high]
- **`0xFFF3D0C2`** `bar_apply_item` (`sub_FFF3D0C2`) — Runs the callback of bar item `R1`; used by CI-V set commands that change the same variables. [high]
- **`0xFFF3D0DB`** `auto_repeater_region_check` (`sub_FFF3D0DB`) — Session start: switches Auto Repeater (0xC2C6) off in regions without this function (0xAF1C b0 = 0). [high]
- **`0xFFF3D0EF`** `startup_hook_empty` (`sub_FFF3D0EF`) — Empty function in the initialisation list; does nothing. [high]
