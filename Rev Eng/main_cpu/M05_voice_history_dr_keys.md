# Key handlers: voice player and recorder, received-call history, DR screen

These are the functions that run when the operator touches or presses something on the voice player page (screen 0x36), the voice-TX / auto-reply recorder pages (screens 0x38 and 0x3C), the D-STAR RX HISTORY pages (screens 0x8B and 0x8C) and the DR (D-STAR repeater) screen. The group also holds the "Cancel edit?" confirmations of the four D-STAR/GPS edit pages.

Every function here is a small *action handler*: it checks whether the action is allowed, starts the work in another subsystem, and returns a code that tells the dispatcher which beep to make.

## How it works

### From key to handler (applies to all `M05_` key files)

1. The Controller reports panel keys, touch position and knobs in a 32-byte status block (RAM 0xB5A8, see `M05_controller_link_and_power.md`). `sub_FFF1DECF` (previous part) turns this into a key code in 0xAB08. Code 0x30 means "touch pressed", 0x31 "touch still held, repeat".
2. The key code or touched item is converted to an **action number** in 0x3418 through tables at 0xFFF8AF8A, then replaced by state-dependent override lists `{u16 from, u16 to}` at 0xFFF8B4DA-0xFFF8C290 (chosen in `sub_FFF1E125`).
3. `sub_FFF1D825` looks the action up in the table at **0xFFF7F208** (280 entries, `{u16 action, u16 0, u32 handler}`) and calls the handler. "Action NN" below means a row of that table.
4. The return value selects the beep in `sub_FFF05BD0`:

| Return | Meaning (inferred from use) |
|---|---|
| 0 | no beep |
| 1 | accepted |
| 2 | refused / error |
| 3 | done after a long press (clear, copy, default) |
| 4 | page opened or closed, state changed by a long press |

### Short press, long press and visible touch feedback

Handlers rarely act at once. They call `sub_FFF1EC50(short_cb, long_cb, time, type)` which stores the callbacks at 0x660 and 0x664 and the time at 0x65D (unit 4 ms) and sets bit 7 of 0xAAFC:

| Call pattern | Effect |
|---|---|
| `(a, b, 0x7D, 0)` | panel key: `a` when released before 0.5 s, `b` when held 0.5 s |
| `(a, b, 200, 0)` | touch: the same with 0.8 s |
| `(a, a, 0x25, 0)` | run `a` on release or after 0.15 s, so that the touched field is seen highlighted first |
| `(sub_FFF1ED0B, 0, 0, 1)` | do nothing more and swallow the key until it is released (`sub_FFF1ED0B` only returns 0) |
| `(a, 0, 0, 2)` | run `a` on release, also when the press is cancelled |

`sub_FFF1F914(short_cb, long_cb, 0xFFFF)` does the same with a 0.8 s hold for fields that own a QUICK menu. In all of them the long callback is a private 7-byte stub that jumps to the shared body at 0xFFF1F84C with arguments (0,0): move the list cursor to the touched row and open that row's quick menu. IDA counts the shared body into each stub, which is why six 7-byte functions in this file are listed with 207 bytes.

Repeating keys (page up/down, skip) are called again while held; bit 6 of 0xAAFC is then set and the handler returns 0 so that only the first step beeps.

### Voice player page (screen 0x36)

| Touch item | Action | Function |
|---|---|---|
| previous / next file | C8 / CC | restart the title scrolling, go to the beginning or previous file / next file |
| rewind / forward | C9 / CB | skip by the configured skip time (`sub_FFF6BCCE`) |
| play / pause | CA | toggle between player state 0x1AB9 = 1 (playing) and 2 (paused); from states 3 and 4 the choice depends on 0x1AD0 bit 3 |

All of them need 0x11AD8 bit 7 (player active) and bit 6 clear.

### Voice-TX and auto-reply recorder (screens 0x38, 0x3C)

`rec_start_key` does nothing while the voice memory status is 0 (`sub_FFF6BE93`, from header bytes 0x2118/0x2119: 0 = none loaded, 1 = valid file, 2 = file not usable). The SD card must be ready (state 0x11A24 = 3 or 4), not write-protected (`sub_FFF659E5`, message 0x3E "SD Card is locked."), and no other recording or playback in progress. The file is `C:\IC-7100\VoiceTx\voicetx<n>.wav` for memory n = 0x11C46 + 1 on screen 0x38, or `C:\IC-7100\Reply\reply.wav` on screen 0x3C. A small sub-panel (0xAF88) shows - and + for the MIC gain (0xC111, 0-255).

### Edit pages with "Cancel edit?"

`sub_FFF1E125` replaces the return/back actions EC, ED and B7 on an edit page that has unsaved changes. Each replacement shows message 0x0B ("Cancel edit?") with its own YES callback:

| Page | Test for changes | Action | After YES |
|---|---|---|---|
| 0xA9 REPEATER LIST EDIT | `sub_FFF51322` | DD | close back to 0xA9, then leave it |
| 0xA8 YOUR CALL SIGN EDIT | `sub_FFF53CF9` | DE | leave the page |
| 0x7D GPS MEMORY EDIT | `sub_FFF5592B` | DF | `sub_FFF5572C`: release the edit buffer, close 0x7D |
| 0xAB MANUAL POSITION EDIT | `sub_FFF2D924` | E8 | close back to 0xAA MANUAL POSITION |

### DR screen fields

The DR screen has two selectable fields. 0 = FROM (access repeater), 1 = TO (destination), stored through `sub_FFF4CB2B` and read with `sub_FFF4CB27`. The first touch selects a field. A second touch opens the list page: 0x97 TO SELECT or 0x9C FROM SELECT. A 0.8 s hold opens the quick menu. All changes are refused while transmitting (0xD5A8 bit 7) or while the TX frequency is being monitored with XFC (bit 6). If the RX>CS (received call) overlay is shown (0xFB98 bit 7) a touch only removes it.

With the DR screen active the memory knob (keys 0x14/0x15, actions 34/35) is translated to E0/E1 = next/previous call sign, and the BANK knob (38/39) to E2/E3 = next/previous group. During a DR scan the same knobs either stop the scan (setting 0xC3F1 = 0) or set the scan direction (0xC3F1 = 1).

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| 0x11AD8 | player flags: b7 active, b6 busy | tested by every player key |
| 0x1AB9 / 0x1AD0 b3 | player state (1 playing, 2 paused, 3 and 4 skip states, inferred) / flag used to pick play or pause from states 3 and 4 | `player_play_pause_key` |
| 0x11A24, 0x11AD6, 0x11AD7, 0x1AB8 | card state (3 or 4 needed), record request, recording, playing | `rec_start_key` |
| 0x11C46 | voice memory index 0-3 | file name `voicetx1..4` at 0x20-byte steps from the string table |
| 0x15F90, 0x2710 | file information blocks used for voice TX and auto-reply playback | `rec_play_do` |
| 0xAF88 | recorder MIC gain sub-panel open | toggled by action D2 |
| 0xC111 | MIC gain 0-255 | +/- keys, also the MIC GAIN dial (screen 0x20) |
| 0xD61A high byte | selected row of the RX history list | `sub_FFF4B361` |
| 0xD61C | page shown on the RX history detail (0 to 2 or 0 to 4) | page count from `sub_FFF4B45C` = 3 or 5 |
| 0xD00C[50] | RX history slot order, 0xFF = free | counted by `sub_FFF59FB1` |
| 0xC0FD | GPS position page 0-3 | `sub_FFF2CE24` |
| 0xBF33 | DR mode on | everywhere |
| 0xC3F1, 0xC106, 0xD5C0 | setting "dial during scan": 0 stops it, 1 changes direction (name inferred); DR scan direction; step request | `dr_dial_up` |

## Interfaces

- Called only through the action table 0xFFF7F208 or as callbacks; `callers(0)` in the listing is therefore normal.
- Player and recorder engine: 0xFFF65F8D-0xFFF66158, 0xFFF6BCC6-0xFFF6BF5C. RX history: 0xFFF4B361-0xFFF4B45C. DR call sign lists: 0xFFF4CB5E, 0xFFF4CBF0. Screen manager: open `sub_FFF3C0ED`, close one `sub_FFF3BF6F`, close back to `sub_FFF3C300`. Message window: `sub_FFF10F6D(message, yes_callback, 0, 0)`.
- 0xD5AB bit 4 set = redraw the display map, bit 6 = update the IF DSP commands (0xFFF1268F), bit 7 = recalculate the RF front end (0xFFF35D6D).

## Open questions

- Resolved: in `M15_voice_recorder_and_player.md` and `M16_sd_card_pages.md`, player state `0x1AB9` is 0 stop, 1 play, 2 pause, 3 seek, 4 change file; `0x1AD0 b3` (`play_request_seek` / `play_request_file` / `play_do_seek`) means playback will resume once the pending seek or file change completes.
- Action D5 (touch item 8 on the recorder page) is an empty handler. It is probably the level value box between - and +.

## Functions

- **`0xFFF1FC64`** `player_prev_file_key` (`sub_FFF1FC64`) — Action C8 on the voice player. If a file is loaded (0x11AD8 b7) and the player is not busy (b6), restarts scrolling text slot 0 and calls `sub_FFF6BD78` (go to start of file, or previous file when already at the start). Beeps only on the first call, not on repeats. [high]
- **`0xFFF1FC8A`** `player_rewind_key` (`sub_FFF1FC8A`) — Action C9: skips back in the playing file by the configured skip time through `sub_FFF6BCEC` (which jumps to the previous file when less than 1 s has played) and requests a redraw. Repeats while held. [high]
- **`0xFFF1FCB0`** `player_play_pause_key` (`sub_FFF1FCB0`) — Action CA. If the state 0x1AB9 is 1 (playing), or 3/4 with 0x1AD0 b3 set, calls `sub_FFF6BCCA` which sets the state to 2 (paused); otherwise calls `sub_FFF6BCC6` which sets it to 1 (play). Does nothing while 0x11AD8 b6 is set. Swallows the touch until release. [high]
- **`0xFFF1FD08`** `player_forward_key` (`sub_FFF1FD08`) — Action CB: skips forward by the skip time with `sub_FFF6BD3E`, then redraws. Repeats while held. [high]
- **`0xFFF1FD2E`** `player_next_file_key` (`sub_FFF1FD2E`) — Action CC: restarts scrolling text slot 0 and starts the next file with `sub_FFF6BD59`. Same guard bits as the other player keys. [high]
- **`0xFFF1FD54`** `rec_title_hold_key` (`sub_FFF1FD54`) — Action CD, title field of the recorder page: nothing on a short touch, quick menu on a 0.8 s hold (callback 0xFFF1FD6B). [high]
- **`0xFFF1FD6B`** `rec_title_open_quick_menu` (`sub_FFF1FD6B`) — Hold callback of `rec_title_hold_key`; stub that jumps to the shared quick-menu opener at 0xFFF1F84C with (0,0). [high]
- **`0xFFF1FD72`** `rec_start_key` (`sub_FFF1FD72`) — Action CE, REC button. Returns silently while the voice memory status (`sub_FFF6BE93`) is 0; with a write-protected card shows message 0x3E "SD Card is locked."; when the card state 0x11A24 is 3 or 4 and nothing is recording, playing or queued (0x11AD6, 0x11AD7, 0x1AB8, `sub_FFF63129` < 1) arms `rec_start_do`. Returns 2 (error beep) in all other cases. [high]
- **`0xFFF1FDE8`** `rec_start_do` (`sub_FFF1FDE8`) — Delayed part of the REC button: `sub_FFF6BF5C` stops playback and sets 0x11CB6/0x11CB7, `sub_FFF65F8D` sets the record request 0x11AD6 and clears the elapsed counters. [high]
- **`0xFFF1FDF3`** `rec_play_key` (`sub_FFF1FDF3`) — Action CF, play button of the recorder page. Arms `rec_play_do` when the voice memory status `sub_FFF6BE93` is 1 (valid file), is silent when it is 0 (no file) and gives the error beep when it is 2 (file not usable). [high]
- **`0xFFF1FE36`** `rec_play_do` (`sub_FFF1FE36`) — Unless a file is already playing on this page, starts playback with `sub_FFF65FF8` of `C:\IC-7100\VoiceTx\voicetx1.wav` + 0x20 * 0x11C46 (screen 0x38, info block 0x15F90) or `C:\IC-7100\Reply\reply.wav` (other screen, info block 0x2710), then redraws. [high]
- **`0xFFF1FE8E`** `rec_stop_key` (`sub_FFF1FE8E`) — Action D0, stop button: calls `sub_FFF6BEEC` at once (stops playback or recording, whichever runs) and holds the touch highlight for 0.15 s. While playing or recording the CE and CF buttons are also mapped to it. [high]
- **`0xFFF1FEA5`** `rec_stop_release` (`sub_FFF1FEA5`) — Empty callback (returns 0) that only ends the highlight time of the stop button. [high]
- **`0xFFF1FEA8`** `rec_return_key` (`sub_FFF1FEA8`) — Action D1, return button of the recorder page: arms `rec_return_do` and returns the page-change beep 4. [high]
- **`0xFFF1FEBB`** `rec_return_do` (`sub_FFF1FEBB`) — Closes the recorder page with `sub_FFF3BF6F`. [high]
- **`0xFFF1FEC2`** `rec_mic_gain_panel_key` (`sub_FFF1FEC2`) — Action D2: opens the MIC gain sub-panel if 0xAF88 is 0 (callback 0xFFF1FF03, beep 1) or closes it (callback 0xFFF1FEEF, beep 4). [high]
- **`0xFFF1FEEF`** `rec_mic_gain_panel_hide` (`sub_FFF1FEEF`) — Clears 0xAF88 (MIC gain sub-panel) and requests a redraw. [high]
- **`0xFFF1FF03`** `rec_mic_gain_panel_show` (`sub_FFF1FF03`) — Sets 0xAF88 = 1 (MIC gain sub-panel visible) and requests a redraw. [high]
- **`0xFFF1FF17`** `rec_mic_gain_up_key` (`sub_FFF1FF17`) — Action D3, "+" button: calls the increment at 0xFFF1FF26 and beeps only on the first step of a hold. [high]
- **`0xFFF1FF26`** `mic_gain_increment` (`sub_FFF1FF26`) — Adds 1 to the MIC gain 0xC111 unless it is 255; flags redraw and IF DSP update (0xD5AB \|= 0x50). [high]
- **`0xFFF1FF44`** `rec_mic_gain_down_key` (`sub_FFF1FF44`) — Action D4, "-" button: calls the decrement at 0xFFF1FF53, with the same first-step-only beep. [high]
- **`0xFFF1FF53`** `mic_gain_decrement` (`sub_FFF1FF53`) — Subtracts 1 from the MIC gain 0xC111 unless it is 0; flags redraw and IF DSP update. [high]
- **`0xFFF1FF70`** `rec_level_box_key` (`sub_FFF1FF70`) — Action D5: empty handler, returns 0 (touch on that box is accepted silently). [high]
- **`0xFFF1FF73`** `rec_mic_gain_close_key` (`sub_FFF1FF73`) — Action D6: arms `rec_mic_gain_close_do`, returns beep 4. [high]
- **`0xFFF1FF86`** `rec_mic_gain_close_do` (`sub_FFF1FF86`) — Clears 0xAF88. Unlike 0xFFF1FEEF it does not request a redraw itself. [high]
- **`0xFFF1FF91`** `rx_history_row_key` (`sub_FFF1FF91`) — Action D7, touch on an RX HISTORY row: short touch opens the detail page, 0.8 s hold opens the quick menu; error beep if `sub_FFF1F914` cannot arm. [high]
- **`0xFFF1FFB3`** `rx_history_open_detail` (`sub_FFF1FFB3`) — Opens screen 0x8C (RX HISTORY detail) if at least one of the 50 history slots is in use (`sub_FFF59FB1`). [high]
- **`0xFFF1FFC4`** `rx_history_row_open_quick_menu` (`sub_FFF1FFC4`) — Hold callback of the RX HISTORY row (action D7); stub into the shared opener 0xFFF1F84C(0,0). [high]
- **`0xFFF1FFCB`** `rx_history_next_key` (`sub_FFF1FFCB`) — Action D8: selects the next entry (index + 1) with `sub_FFF4B361(1)`; error beep at the end of the list, silent on repeats. [high]
- **`0xFFF1FFF1`** `rx_history_prev_key` (`sub_FFF1FFF1`) — Action D9: selects the previous entry (index - 1) with `sub_FFF4B361(0)`; error beep at the first entry. [high]
- **`0xFFF20017`** `rx_detail_area_key` (`sub_FFF20017`) — Action DA, touch on the body of the RX HISTORY detail page: short = next page or leave (0xFFF20046), 0.8 s hold = quick menu. Returns the page-change beep when the last page is showing. [high]
- **`0xFFF20046`** `rx_detail_next_or_close` (`sub_FFF20046`) — If 0xD61C is the last page (`sub_FFF4B45C` - 1) closes the detail screen, otherwise steps to the next page with `sub_FFF4B3A5(1)`. [high]
- **`0xFFF20066`** `rx_detail_open_quick_menu` (`sub_FFF20066`) — Hold callback of the RX HISTORY detail page (action DA); stub into 0xFFF1F84C(0,0). [high]
- **`0xFFF2006D`** `rx_detail_page_next_key` (`sub_FFF2006D`) — Action DB: next detail page through `sub_FFF4B3A5(1)`, refused with the error beep on the last page. [high]
- **`0xFFF20093`** `rx_detail_page_prev_key` (`sub_FFF20093`) — Action DC: previous detail page through `sub_FFF4B3A5(0)`, refused on the first page. [high]
- **`0xFFF200B9`** `rpt_edit_cancel_key` (`sub_FFF200B9`) — Action DD, leaving REPEATER LIST EDIT (screen 0xA9) with unsaved changes: shows the cancel question at once for a panel key, after the 0.15 s highlight for a touch. [high]
- **`0xFFF200DD`** `rpt_edit_cancel_ask` (`sub_FFF200DD`) — Shows message window 0x0B "Cancel edit?" with YES callback 0xFFF200F0. [high]
- **`0xFFF200F0`** `rpt_edit_cancel_yes` (`sub_FFF200F0`) — YES callback (takes beep-byte pointer): sets the caller's beep byte to 4, closes back to screen 0xA9, closes 0xA9 itself and returns window-close code 2. [high]
- **`0xFFF20101`** `ur_edit_cancel_key` (`sub_FFF20101`) — Action DE, leaving YOUR CALL SIGN EDIT (screen 0xA8) with unsaved changes; panel key asks at once, touch after the highlight. [high]
- **`0xFFF20125`** `ur_edit_cancel_ask` (`sub_FFF20125`) — Shows "Cancel edit?" (message 0x0B) with YES callback 0xFFF20138. [high]
- **`0xFFF20138`** `ur_edit_cancel_yes` (`sub_FFF20138`) — YES callback (takes beep-byte pointer): sets beep byte 4, closes the current page only and returns window-close code 2. [high]
- **`0xFFF20142`** `gps_mem_edit_cancel_key` (`sub_FFF20142`) — Action DF, leaving GPS MEMORY EDIT (screen 0x7D) with unsaved changes; same two timings as DD and DE. [high]
- **`0xFFF20166`** `gps_mem_edit_cancel_ask` (`sub_FFF20166`) — Shows "Cancel edit?" with YES callback `sub_FFF5572C`, which drops the edit buffer and closes back past screen 0x7D. [high]
- **`0xFFF20179`** `dr_dial_up` (`sub_FFF20179`) — Actions E0 and E1 (memory knob on the DR screen; E1 enters 3 bytes later at 0xFFF2017C with direction 0). When not transmitting, not in XFC monitor and no RX>CS overlay: selects the next/previous call sign with `sub_FFF4CB5E(dir)`, or during a scan stops it with an error beep (`sub_FFF39EE5`) when 0xC3F1 is 0, else stores the direction in 0xC106 and requests a step with 0xD5C0 = 1. Returns 0. [high]
- **`0xFFF201D5`** `dr_bank_knob_up` (`sub_FFF201D5`) — Actions E2 and E3 (BANK knob on the DR screen; E3 enters at 0xFFF201D8 with direction 0). Same guards and scan behaviour as `dr_dial_up`, but calls `sub_FFF4CBF0(dir)`, which steps through the 25 repeater/position groups and skips unusable ones. [high]
- **`0xFFF20231`** `dr_select_to` (`sub_FFF20231`) — Action E4 and helper of `dr_toggle_field_key`: makes TO (value 1) the selected DR field (returns 1). Refused (beep 2) during XFC monitor, or during TX when the RX>CS overlay is shown; outside TX/XFC, if the RX>CS overlay is on it is removed instead (`sub_FFF56CD2`, beep 4). [high]
- **`0xFFF2026D`** `dr_select_from` (`sub_FFF2026D`) — Action E5: makes FROM (value 0) the selected DR field, with the same guards and return codes as `dr_select_to`. [high]
- **`0xFFF202A9`** `dr_to_field_touch` (`sub_FFF202A9`) — Action E6, touch on the TO field. If TO is already selected, arms short = open screen 0x97 (TO SELECT; no-op during TX or XFC) and 0.8 s hold = quick menu (returns 1). Otherwise selects TO (returns 1), or gives the error beep (2) when blocked by XFC or by TX with the RX>CS overlay on; unlike `dr_from_field_touch` it does not remove the overlay. [high]
- **`0xFFF20326`** `dr_open_to_select` (`sub_FFF20326`) — Opens screen 0x97, TO SELECT. [high]
- **`0xFFF20330`** `dr_to_open_quick_menu` (`sub_FFF20330`) — Hold callback of the TO field (action E6); stub into 0xFFF1F84C(0,0). [high]
- **`0xFFF20337`** `dr_from_field_touch` (`sub_FFF20337`) — Action E7, touch on the FROM field. Mirrors `dr_to_field_touch`: removes the RX>CS overlay first if it is shown, selects FROM on the first touch, opens screen 0x9C (FROM SELECT) on the second, quick menu on hold. During TX the hold still works but the list is not opened. [high]
- **`0xFFF203D9`** `dr_open_from_select` (`sub_FFF203D9`) — Opens screen 0x9C, FROM SELECT. [high]
- **`0xFFF203E3`** `dr_from_open_quick_menu` (`sub_FFF203E3`) — Hold callback of the FROM field (action E7); stub into 0xFFF1F84C(0,0). [high]
- **`0xFFF203EA`** `dr_toggle_field_key` (`sub_FFF203EA`) — Action 14 (HM-151 F key function "FROM/TO"): switches between TO and FROM; error beep outside DR mode. [high]
- **`0xFFF2040D`** `manual_pos_edit_cancel_key` (`sub_FFF2040D`) — Action E8, leaving MANUAL POSITION EDIT (screen 0xAB) with unsaved changes; asks at once for a key, after 0.15 s for a touch. [high]
- **`0xFFF20431`** `manual_pos_edit_cancel_ask` (`sub_FFF20431`) — Shows "Cancel edit?" with YES callback 0xFFF20444. [high]
- **`0xFFF20444`** `manual_pos_edit_cancel_yes` (`sub_FFF20444`) — YES callback (takes beep-byte pointer): sets beep byte 4, closes back to screen 0xAA (MANUAL POSITION), which stays open, and returns window-close code 2. [high]
- **`0xFFF20451`** `gps_position_area_key` (`sub_FFF20451`) — Action E9, touch on the GPS POSITION page: no short function, 0.8 s hold opens the quick menu (returns 1, or 2 if `sub_FFF1F914` cannot arm). Ignored (returns 0) on screen 0x78 (GPS MEMORY DETAIL), which uses the same touch page. [high]
- **`0xFFF20483`** `gps_position_open_quick_menu` (`sub_FFF20483`) — Hold callback of the GPS POSITION page (action E9); stub into 0xFFF1F84C(0,0). [high]
- **`0xFFF2048A`** `gps_position_prev_page_key` (`sub_FFF2048A`) — Actions EA and EB (EA enters here with direction 0, EB at 0xFFF2048D with direction 1): steps the GPS POSITION sub-page 0xC0FD (0-3, no wrap) with `sub_FFF2CE24`. Not available on screen 0x78. Error beep at the ends, silent on repeats. [high]
