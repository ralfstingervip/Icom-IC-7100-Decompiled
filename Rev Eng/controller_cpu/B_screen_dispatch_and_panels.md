# Screen dispatcher, lower panels and text scrolling

The front panel does not decide what is shown. The Main CPU sends a 952-byte display record over USART3; the controller keeps a drawing copy at 0x20001044 and `render_frame` (0x0804054E) paints a complete 200x128 frame from it into the framebuffer at 0x20000008. This file covers the dispatcher, the 20 "lower panels" that share the VFO and DR screens, and the scroll engine that moves texts too long for their field.

## How it works

`render_frame` walks up to six ROM lists of 8-byte `{id, handler}` entries, from back to front:

| Layer | Id byte | ROM list | Content |
|---|---|---|---|
| Page | 0x2000104E (1-32) | 0x08040738 | 1 VFO/memory, 2 DR, 3 numeric keypad, 4 band keys, 5/6 menu and set lists, 10-13 and 17 value editors, 18 text editor, others |
| Lower panel (pages 1, 2 only) | 0x200010DC (0-0x13) | 0x08040848 | table below |
| Popup | 0x2000128E (1-5) | 0x080408F0 | quick menu, choice grids, kuten entry, information |
| Window | 0x20001360 (1-7) | 0x08040928 | messages, buttons, progress, received position |
| Overlay | 0x200013B8 (1-5) | 0x08040968 | BW/SFT, RIT, TBW, 1750Hz TONE, short notices |
| Ticker | 0x200013C7 (1) | 0x08040998 | scrolling D-STAR call information |

Lower panels (key captions F-1 to F-5 come from the Main CPU at 0x200010C2, 5 characters each):

| Id | Handler | Shows |
|---|---|---|
| 0x00 | 0x08057A24 | status line and function keys |
| 0x01 | 0x08057A7A | tuning-step grid |
| 0x02 | 0x08057F68 | mode grid |
| 0x03 | 0x08058200 | transmit frequency or split/duplex offset readout (with mode badge when 0x200010F6=0) |
| 0x04 | 0x08058314 | service-mode readout (two 33-character lines) |
| 0x05 | 0x080583D8 | AGC time constants (FAST, MID, SLOW, one selected) |
| 0x06 | 0x080585AC | concentric knob with two level bars |
| 0x07 | 0x080587A8 | digital filter BW/SFT |
| 0x08 | 0x08058B68 | setting name, level bar, value |
| 0x09 | 0x080592D0 | RTTY decode, tuning FFT, decode threshold |
| 0x0A | 0x08059194 | multi-function meter |
| 0x0B | 0x08058ED2 | manual notch position and width |
| 0x0C | 0x08058FD8 | SWR graph |
| 0x0D | 0x08058CAC (inside sub_8058B68) | scan status (type, P1-P3 edges, delta-F centre and span) |
| 0x0E | 0x08059DDC | band scope, 61 points |
| 0x0F | 0x08059964 | keyer send |
| 0x10 | 0x08059BFC | memory channel |
| 0x11 | 0x0805A084 | RTTY memory list (four tagged 70-character messages) |
| 0x12 | 0x0805A2E8 | DTMF send digits (24-character line) |
| 0x13 | 0x0805A370 | voice TX memories and TX level |

Scrolling: there are 20 slots. Each frame `latch_scroll_generation_counters` reads change counters sent by the Main CPU; when a counter changes, `scroll_field_update` measures the text, stores how many characters do not fit and starts the slot with a delay of two periods. `scroll_advance` in the main task moves the offset by one character every 1 s (slow) or 0.5 s (fast, 0x2000104D bit 4) and requests a redraw with 0x20001FB3.

```mermaid
flowchart LR
 M[Main CPU record 0x200017B4] --> C[copy 0x20001044] --> R[render_frame]
 R --> P[page] --> L[lower panel] --> U[popup] --> W[window] --> O[overlay, ticker] --> F[framebuffer 0x20000008] --> LCD
 T[2 ms tick] --> S[scroll_advance] -->|0x20001FB3| R
```

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| 0x2000104D | flags: bit 7 Japanese system language, 6 Japanese display language, 5 large DR font, 4 fast scroll | 0x080404A6, 0x0803E438 |
| 0x200010C2 | five 5-character function-key captions | 0x0803C10E |
| 0x200010DB | code of the key drawn as pressed (`3` = F-1 ...) | all panels |
| 0x200010DC | lower panel id | 0x0804054E |
| 0x200010E1 | lower-panel height, 2 = tall; panel 0x09 is full height for any nonzero value, panel 0x11 is compact only for 1 | 0x080592D0, 0x0805A084 |
| 0x200010E2 | 20-character status line above the keys | panels |
| 0x200010F6 up | panel-specific data (names, values, flags) | panels |
| 0x20001156 up | 22-byte RTTY lines or 74-byte message records | 0x080592D0, 0x0805A084 |
| 0x20001E64 / E78 | received / last-drawn change counters of the 20 slots | 0x0803E438, 0x0803E4F4 |
| 0x20001EB4, EC8, EDC, EF0 | scroll timer, offset, start delay, length | 0x08044F64 |
| 0x20001F10-19 | 2 ms software timers | 0x08044E3A |
| 0x20001F88-8B | 4 ms timers for the serial link | 0x08044E3A |
| 0x20001FB2 / FB3 | slow-scroll flag / redraw request | 0x08044F64 |

## Interfaces

- Input: the display record. Record offset n is address 0x20001044+n in the drawing copy.
- Called from the UI task (0x08066B96) through `sub_8031BA6`, which clears the framebuffer first and sends it to the LCD on port D afterwards.
- Uses the drawing primitives at 0x0802EEAC-0x0803BD58 (A_ files) and the row renderers in B_menu_and_list_renderers.md.
- The page and panel numbers stored at 0x20001F74/75 are used by B_touch_hit_testing.md.

## Open questions

- None. All lower-panel identities (0x03 transmit/offset, 0x04 service mode, 0x05 AGC, 0x07 nominal filter width at 0x20001105, 0x0D scan, 0x0F keyer send, 0x11 RTTY memory list, 0x12 DTMF) are confirmed by the Main CPU display map renderers (`M06_display_map_renderer.md`).

## Functions

- **`0x0803C10E`** `draw_function_key_row` (`sub_803C10E`) — Draws the five 38x15 function keys (F-1 to F-5) along y=113 at x=1,41,81,121,161 with the 5-character labels received at 0x200010C2+5*i. A key is drawn inverted (style 41 instead of 42) when its code `3`..`7` equals the pressed-key byte 0x200010DB; on panel 0x12 the key with index 0x2000110E is highlighted too. [high]
- **`0x0803E128`** `draw_swr_graph` (`sub_803E128`) — Draws the SWR graph: bitmap frames at (41,90) and (149,90), two optional marker icons (0x200010F8, 0x200010F9), then N bars, N=0x200010FA being 3, 5, 7, 9, 11 or 13 with bar widths 27/15/9/7/5/5 px. Bar i has height 0x200010FF+i and stands on y=120; the bar being measured (0x200010F7-1) gets an arrow under it and the centre bar a tick mark; a dotted reference line runs at y=110. [high]
- **`0x0803E360`** `draw_title_text` (`sub_803E360`) — Prints the title string at x=11, y=1 inverted, followed directly by the 20-character title suffix received at 0x2000104F. Font 7 is downgraded to 6 if a3 says the title is Latin-only. [high]
- **`0x0803E438`** `latch_scroll_generation_counters` (`sub_803E438`) — Called at the start of each frame. Sets the scroll speed from 0x2000104D bit 4 and copies the text-change counters of the received frame (8 from 0x20001063, 4 from 0x200010DD on pages 1-2, 4 from 0x2000128F for popups, 4 from 0x200013C8 for windows) into the 20-entry array 0x20001E64; every slot whose counter is 0 is reset together with its scroll timer. [high]
- **`0x0803E4F4`** `scroll_field_update` (`sub_803E4F4`) — Manages scroll slot a1+a2 for one text descriptor. When the slot's change counter differs from the one last drawn (0x20001E78), it recomputes the scroll length at 0x20001DDC[2*slot] with `sub_8005416` and restarts the timer with a 2-unit delay; it then returns the current character offset in *a5 and a scrolling flag in *a6 for `sub_803A65E`. [high]
- **`0x0803E570`** `scroll_field_update_pair` (`sub_803E570`) — Same as the single-text version but for a field made of two consecutive text descriptors with different fonts (e.g. tag + name), using `sub_8005496`. [high]
- **`0x0803E606`** `draw_trace_graph` (`sub_803E606`) — Draws a connected line through 53 consecutive samples at 0x20001103 (52 steps, one pixel per step) starting at column a1, joining two samples by vertical runs split halfway between neighbouring columns. The curve is drawn in the frame a2..a2+a3. [high]
- **`0x080404A6`** `select_language_fonts` (`sub_80404A6`) — Reads the language bits of 0x2000104D: bit 7 = Japanese (Shift-JIS) system language, bit 6 = Japanese display language. Returns through up to three optional pointers the caption font (7 only if both bits are set, else 3), the data font (7 if bit 7, else 3) and the caption language column (0 English, 1 Japanese). [high]
- **`0x0804054E`** `render_frame` (`sub_804054E`) — Top-level screen painter. Latches scroll counters, stores page/panel/function ids at 0x20001F74..76, then runs up to six handlers found in ROM lists of 8-byte {id, fn}: the page (0x2000104E, 32 pages, table 0x08040738), on pages 1 and 2 the lower panel (0x200010DC, 20 panels, table 0x08040848), the popup (0x2000128E, 0x080408F0), the message/notification window (0x20001360, 0x08040928), the setting window (0x200013B8, 0x08040968) and the entry window (0x200013C7, 0x08040998). For every page except 0x12 (text entry) the visible character count 0x20001F72 and first visible character 0x20001F73 of the text entry field, used for touch, are cleared first. [high]
- **`0x08040724`** `get_screen_state` (`sub_8040724`) — Returns the address of the screen-state record 0x20001F74 {page, panel, 0x200010E1 copy} for the touch/key code. [high]
- **`0x08044E0C`** `scroll_init` (`sub_8044E0C`) — Clears the 20-entry scroll offset, delay and length arrays (0x20001EC8, 0x20001EDC, 0x20001EF0) and the redraw request 0x20001FB3, selects the fast rate and enables the software timers (0x20001FAC=1). [high]
- **`0x08044E3A`** `software_timers_tick` (`sub_8044E3A`) — Runs from the 2 ms system tick while 0x20001FAC is set. Increments the ten 8-bit counters 0x20001F10-19 every tick, the four at 0x20001F88-8B every second tick (4 ms) and the 20 scroll timers at 0x20001EB4 every fourth tick (8 ms). [high]
- **`0x08044F64`** `scroll_advance` (`sub_8044F64`) — Advances the 20 text-scroll slots. A slot whose timer reaches 125 (1 s, slow) or 62 (0.5 s, fast, by 0x20001FB2) is reset; first its start delay counts down, then its character offset increases until it reaches the slot length, setting the redraw flag 0x20001FB3. [high]
- **`0x08045006`** `scroll_set_slow` (`sub_8045006`) — Stores the scroll-rate selector 0x20001FB2 (1 = one character per second, 0 = two). [high]
- **`0x0804500C`** `scroll_slot_start` (`sub_804500C`) — Starts slot a1 (<20): offset 0, length a2, start delay a3 periods, timer 0. [high]
- **`0x0804502A`** `scroll_slot_stop` (`sub_804502A`) — Parks slot a1 (<20) with offset 255 and zero length and delay so that it never advances. [high]
- **`0x08045044`** `scroll_slot_offset` (`sub_8045044`) — Returns the current character offset of slot a1, or 0 for an index of 20 or more. [high]
- **`0x08057A24`** `panel_00_function_keys` (`sub_8057A24`) — Default lower panel (id 0x00): the 20-character status line 0x200010E2 centred in a box at y=103 and the five function keys below it. [high]
- **`0x08057A7A`** `panel_01_tuning_step_select` (`sub_8057A7A`) — Panel 0x01, TS selection grid at y=49-127 with 48x26 cells. Page 0 (0x200010F6=0) shows 0.1k, 1k, 5k, 6.25k, 9k, 10k, 12.5k, 20k, 25k (page 1: 50k, 100k); the cell of the current step (0x200010F7, 0-10) or of the pressed key code `3`..`=` is inverted. A two-step scroll bar and up/down/return keys occupy the right column. [high]
- **`0x08057F5C`** `ts_panel_icon_dx_data` (`sub_8057F5C`) — Not code: 4 bytes of x offsets (0xAA 0xAA 0x0E) for the glyphs in the three right-hand keys of the TS panel, read by `sub_8057A7A`. [high]
- **`0x08057F60`** `ts_panel_icon_dy_data` (`sub_8057F60`) — Not code: 4 bytes of y offsets (0x3B 0x57 0x04) for the same three keys. [high]
- **`0x08057F64`** `ts_panel_key_codes_data` (`sub_8057F64`) — Not code: the key codes `>`, `?`, `@` that mark each right-hand key of the TS panel as pressed. [high]
- **`0x08057F68`** `panel_02_mode_select` (`sub_8057F68`) — Panel 0x02, operating-mode grid: SSB, CW, RTTY / AM, FM, WFM / DV and, if 0x200010F6 is set, DATA. Key codes `3`..`:` invert the pressed cell; code `;` highlights the return key at 151,105. [high]
- **`0x08058200`** `panel_03_number_readout` (`sub_8058200`) — Panel 0x03: shows the 8-character number at 0x200010F7 either as raw large digits starting at 34,95 (0x200010F6=1, 11 px per digit and 4 px per `.`, drawn by `sub_802E3E8`) or, when 0x200010F6=0, formatted with two decimal points (`xxx.xxx.xx`) in large digits at 34,95 via `sub_803B1EC` alongside the operating mode badge from 0x200010FF at 134,100 via `sub_802ED60`, then the status line and function keys. [high]
- **`0x08058314`** `panel_04_three_line_text` (`sub_8058314`) — Panel 0x04 (service-mode readout, Main CPU `render_service_page` 0xFFF284F7): status line at y=88 and two 33-character text lines in the small font at y=90 and y=102 (0x200010F6, 0x20001117), then the function keys through the tail at 0x08058EC0. [high]
- **`0x080583D8`** `panel_05_agc_select` (`sub_80583D8`) — Panel 0x05, AGC time-constant selection (Main CPU `render_agc_panel` 0xFFF278DB): three 4-character FAST/MID/SLOW values (0x200010F6, FA, FE: `OFF`, `0.1s`–`8.0s`, or `---`) at x=43, 83 and 123, the selected one (0x20001102 = 1-3) boxed and inverted, plus the mode name chosen by 0x20001103 (SSB, CW, RTTY, AM, FM, WFM, DV) at the right. [high]
- **`0x080585AC`** `panel_06_dual_knob` (`sub_80585AC`) — Panel 0x06: a drawing of a concentric knob whose outer and inner parts are linked to two lines, each with a 10-character name, a 62 px level bar (0x20001100 and 0x20001111) and two 3-character fields (right- then left-aligned, no slash drawn). Data blocks start at 0x200010F6 and 0x20001107. [high]
- **`0x080587A8`** `panel_07_twin_pbt` (`sub_80587A8`) — Panel 0x07, digital filter/PBT display: passband width `BW` 0x200010FC-FF (3 characters plus a unit character, e.g. `2.4k` or `500 `), shift `SFT` 0x20001100-104 (sign plus the same format), a passband drawing built by `sub_803ADA8` from 5 bytes at 0x200010F7, mode name from 0x200010F6 bits 5-7 (SSB, SSBD, CW, RTTY, AM, FM, WFM, DV), filter suffix -1/-2/-3 from bits 3-4, a filter-shape icon (sharp or soft, `sub_802EE58`) from bits 1-2, and the nominal filter width at 0x20001105 (same 3+1 format), which is inverted when bit 6 of 0x200010F7 is set. [high]
- **`0x08058B68`** `panel_08_setting_bar` (`sub_8058B68`) — Panel 0x08, single-setting panel (the Main CPU uses it for TONE, DSQL, COMP, VOX, BK-IN, NB and NR): status line, 20-character setting name (0x200010F6) placed after it, an optional 62 px level bar (0x2000110A enable, 0x2000110B length 0-60) and the 10-character value text (percent, number, seconds, tone) at 0x2000110C, right-aligned, then the function keys. IDA merged the next routine into this one: panel 0x0D (scan panel, `panel_0d_scan` in `C_recovered_functions.md`) has its own entry at 0x08058CAC (table 0x08040848). [high]
- **`0x08058ED2`** `panel_0b_manual_notch` (`sub_8058ED2`) — Panel 0x0B: a 65 px scale with three ticks, a pointer and marker at position 0x200010F7 when 0x200010F6 is set, and a width word chosen by 0x200010F8 (1 OFF, 2 WIDE, 3 MID, 4 NAR), i.e. the manual notch control. [high]
- **`0x08058FD8`** `panel_0c_swr_graph` (`sub_8058FD8`) — Panel 0x0C, SWR graph: calls `draw_swr_graph`, prints `STEP` with the 4-character step at 0x200010FB, a play or stop glyph on key F-1 depending on 0x200010F6 and the F-5 label at 0x200010D6; keys F-1 and F-5 are drawn pressed when 0x200010DB is `3` (51) or `7` (55). [high]
- **`0x08059194`** `panel_0a_multi_meter` (`sub_8059194`) — Panel 0x0A, multi-function meter. Calls `sub_803B494` seven times with value/peak byte pairs (single value byte with peak 0 for VD and TEMP): S/Po (0x200010F7-F8, flag 0x200010F6, y=69), SWR (0x200010FD-FE, y=110), ALC (0x200010F9-FA, y=90), COMP (0x200010FB-FC, y=97), ID (0x200010FF-100, y=121), VD (0x20001101, y=88) and TEMP (0x20001102, y=108); the scale identities were read from the bitmaps. [high]
- **`0x080592D0`** `panel_09_rtty_decode` (`sub_80592D0`) — Panel 0x09, RTTY decoder. Shows 2 (small view) or 8 (full view, 0x200010E1 set) text lines picked by the order bytes at 0x200010F7 from the 22-byte line buffers at 0x20001156; a first byte of 0xFF marks an RX or TX line and adds the boxed label. In the full view four `n:` memory names (7 characters each, 0x2000113A) are listed at the right. 0x200010F6 bits: 7 = draw an end marker, 6 = `TX` badge, 5 = `THRESHOLD` box (RTTY decode threshold) with a bar of 0-35 from 0x200010FF (0 = empty, n = n+1 columns) and the 2-digit value at 0x20001100. In the full view always, in the small view only when bit 5 is clear, it also draws the `TX` badge, the tuning indicator from the 4 left (bits 7-4) and 4 right (bits 3-0) segment flags in 0x20001102, the 53-point FFT trace at 0x20001103 (`sub_803E606`) and the two mark/space cursor lines at 0x20001138/139. [high]
- **`0x08059958`** `rtty_memory_index_labels` (`sub_8059958`) — Not code: 12 bytes holding the strings `1:`, `2:`, `3:`, `4:` that the RTTY panel copies to its stack. [high]
- **`0x08059964`** `panel_0f_keyer_send` (`sub_8059964`) — Panel 0x0F, memory keyer send page (confirmed by Main CPU `render_keyer_send_panel` 0xFFF26E53). Either four 19-character key texts side by side or, if 0x20001156 is set, one 73-character line (0x200011A3) is shown above five keys whose captions come from 0x200010C2. The key equal to 0x200011EE is highlighted as sending, 0x200011EC gets the count-up arrow and 0x200011ED a repeat frame; the 4-character contest number is printed at top right from 0x200011EF. [high]
- **`0x08059BFC`** `panel_10_memory_channel` (`sub_8059BFC`) — Panel 0x10, memory channel content: 2-character bank (0x200010F7), 2-character channel (0x200010F9), SELECT star (bit 7 of 0x200010F6), `144`/`430` label for call channels (0x200010FB = 1/2), 10-character frequency (0x200010FC), 6-character mode (0x20001106) and the 16-character name (0x2000110C) in scroll slot 8. [high]
- **`0x08059DDC`** `panel_0e_band_scope` (`sub_8059DDC`) — Panel 0x0E, band scope: 61 bars 2 px wide whose heights are the bytes at 0x200010FE, standing on y=106 over a scale; 0x200010F7 is the marker position, 0x200010F8/F9 add the off-screen arrows left and right, 0x200010FA the 4-character step. Key 1 is the play/stop glyph (0x200010F6), keys 2-5 carry their captions from 0x200010C2. [high]
- **`0x0805A084`** `panel_11_message_lines` (`sub_805A084`) — Panel 0x11, RTTY memory list (confirmed by Main CPU `render_rtty_memory_list` 0xFFF27572, RT1-RT4 or RT5-RT8): status line plus four rows, each a 4-character tag and up to 70 characters (records of 74 bytes from 0x20001156). 0x200010E1 selects between the wide spacing starting at y=51 (16 px) and the compact one at y=69 (11 px). [high]
- **`0x0805A2E8`** `panel_12_dtmf_digits` (`sub_805A2E8`) — Panel 0x12, DTMF transmit display (confirmed by Main CPU `render_dtmf_panel` 0xFFF28126): status line and the 24-character DTMF digit string at 0x200010F6 on y=101, then the function keys. [high]
- **`0x0805A370`** `panel_13_voice_tx` (`sub_805A370`) — Panel 0x13, voice transmit: four 16-character memory names (0x200010F6) above the five keys; key 0x20001137 is shown active and 0x20001136 gets the repeat frame. While 0x20001138 is 1 a `TX LEVEL` box with a bar of 0-35 steps (0x20001139) and a 3-character number (0x2000113A) covers the right part of the panel from x=121, i.e. the fourth name. [high]
