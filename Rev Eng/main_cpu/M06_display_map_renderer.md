# Display map renderer (main screen, DR screen, lower panels)

The Main CPU never draws pixels. It fills a 952-byte **display map** at RAM 0xB1F0 with text and small flag fields, and a sender in the previous part (`sub_FFF246FB`) ships the changed
bytes to the front-panel controller, which paints them. This subsystem builds that map: the normal VFO/memory screen, the D-STAR DR screen, the 20 lower panels (M-1, SCAN, AGC, KEYER, SCOPE, ...),
the clone page, the opening screen and the service-mode lines. Menu and set-mode pages (screen numbers 0x25 and up) are rendered from `sub_FFF2E6C3` onwards (next part) but are entered from the same dispatcher.

**Address rule:** map byte *n* is Main CPU RAM `0xB1F0 + n` and controller RAM `0x20001044 + n`. So `controller address = main address + 0x1FFF5E54`.

## How it works

`sub_FFF24FE3` runs `render_display_map` (0xFFF288CC) when flag bit 4 of 0xD5AB is set ("something changed") and bit 0 is clear (previous map already taken by the sender). `render_display_map`:

1. clears the map from byte 0x009 to the end, sets map byte 7 = 1 (normal screens), copies the text-scroll counters, sets language and scroll-speed bits in map byte 9;
2. picks one body in this order: 0xD5B7 = 4 -> copyright screen; clone state (0x374) not 0 -> clone page; 0xD602 not 0 -> start-up reminder page (RF power, APO, RIT); 0xD5B7 = 1 -> service mode; else the screen number in 0xC0D9;
3. adds the popup, message window, overlay and ticker layers.

```mermaid
flowchart TD
 A["0xD5AB bit 4 set"] --> B[render_display_map FFF288CC]
 B -->|"C0D9 < 0x25"| C[base screen FFF2652E: page 1 or 2] --> D["lower panel renderer, table FFF84710"]
 B -->|"C0D9 >= 0x25"| E["full page renderer, table FFF817B4"]
 B -->|clone| F[page 0x17 FFF26956]
 B -->|service mode| G[FFF284F7, panel 4]
 D --> H[popup FFF268D9] --> I[window FFF268CD] --> J[overlay FFF26811]
 E --> H
 J --> S["map 0xB1F0..0xB5A7 -> controller 0x20001044.."]
```

### Screen table 1: screens drawn over the base screen (0xFFF84710, 28 bytes each: id, flags, 20-character title, handler at +0x18)

Flags: bit 7 = the id is a full page (written to map byte 0x00A), otherwise it is a lower panel (map byte 0x098); bit 6 = draw the five F-key captions; bits 5-4 = value of map byte 0x09D (panel height variant).

| Screen (0xC0D9) | Title | Controller page/panel | Handler |
|---|---|---|---|
| 00, 01, 02 | M-1, M-2, M-3 | panel 00, or 03 while split/duplex is on | FFF26A6F (entries FFF26AB8 and FFF26ABA are branches to it) |
| 03 | mode select | panel 02 | FFF2769F |
| 04 | digital filter | panel 07 | FFF27A65 |
| 05 | tuning step | panel 01 | FFF276C4 |
| 06 | band select | page 04 | FFF276EB |
| 07 | direct frequency entry | page 03 | FFF27798 |
| 08 | multi-function meter | panel 0A | FFF28176 |
| 09 | SCAN | panel 0D | FFF27B3C |
| 0A | AGC | panel 05 | FFF278DB |
| 0B | TONE | panel 08 | FFF27D6B |
| 0C | DSQL | panel 08 | FFF27E22 |
| 0D | VOICE | panel 08 | FFF26E52 (empty) |
| 0E, 0F | VOICE TX | panel 13 | FFF26F4D, FFF26FF4 (with TX LEVEL box) |
| 10 | KEYER | panel 08 | FFF26E52 (empty) |
| 11 | KEYER SEND | panel 0F | FFF26E53 |
| 12, 13 | RTTY decode | panel 09 | FFF2739D, FFF273A0 |
| 14 | RTTY MEMORY | panel 11 | FFF27572 |
| 15 | COMP | panel 08 | FFF26E48 |
| 16, 24 | MEMO, MW (memory write) | panel 10 | FFF2739A |
| 17 | SCOPE | panel 0E | FFF28066 |
| 18 | SWR | panel 0C | FFF2811C |
| 19 | DTMF | panel 12 | FFF28126 |
| 1A, 1B | VOX, BK-IN | panel 08 | FFF26E4E, FFF26E50 |
| 1C, 1D, 1E | NB, NR, NR | panel 08 | FFF26E4A, FFF26E4C |
| 1F | NOTCH | panel 0B | FFF27863 |
| 20, 21 | MIC GAIN/RF POWER, KEY SPEED/CW PITCH | panel 06 | FFF27E81, FFF27F2F |
| 22, 23 | D-1, D-2 | panel 00 | FFF27FF7 |

### Screen table 2: full pages (0xFFF817B4, 8 bytes each: handler, controller page id, one more byte). Index = screen - 0x25

| Controller page | Screens | Handler |
|---|---|---|
| 05 menu list | most of 25-B4 | FFF2E6C3 and special versions FFF32E08 (34), FFF32E1E (35), FFF31A76 (5B), FFF34119 (75), FFF318CA (7A, 7F-82), FFF318D0 (7B), FFF3197B (7D), FFF31A43 (7E), FFF2F639 (83), FFF2F770 (85), FFF31819/FFF317DE/FFF31812 (88-8A, 99-9B, 9F), FFF31820 (8E), FFF317E5 (9E), FFF3185E (A3), FFF31894 (A4), FFF317D7 (A8), FFF306CB (A9), FFF31B15 (AB) |
| 06 | 7C, 95, 96, AA | FFF31967, FFF306D2, FFF317C2, FFF31B04 |
| 07 set-mode item | 26 | FFF2F4CF |
| 12 text editor | 39, AC-B4 | FFF14BFD |
| 13 / 14 received call list / detail | 8B / 8C | FFF3006C / FFF30325 |
| 15, 16 message pages | 2B / 2F, 6E-70 | FFF32966 / FFF32C52 |
| 18 SD card information | 76 | FFF34034 |
| 19 voice player | 36 | FFF33A74 |
| 1A voice recorder | 38, 3C | FFF33C9F |
| 1B GPS position | 77, 78 | FFF308DF, FFF30939 |
| 1C GPS/message detail | 8F-94 | FFF306E7 |
| 1F GPS status | 79 | FFF315A4 |
| 20 text page | 64 | FFF32C92 |

### Base screen fields (page 1 = VFO/memory, page 2 = DR)

| Item | Page 1 (main RAM -> panel) | Page 2 | Source |
|---|---|---|---|
| GPS icon / alarm | B218 b7-6 / b5 -> 0x2000106C | same | 0xC34C, 0xDD28, 0xDD29, blink 0xAF01; alarm 0xD189 |
| Voice/keyer channel M1-M4 (1-4), T1-T4 (5-8) | B218 b4-0 | same, voice only, as 1-4 | 0xA85B/0xA85E keyer, 0x11C46 voice TX |
| Tuning-step mark | B219 b6-5 | B21A b7 | 0xC0CF b5-b3 |
| Weather alert WX | B21A b4 | B21A b0 | 0xBF36 b0 |
| Meter kind 1-4, bar, two peaks | B221, B222, B223, B224 | B21B b7-5, B21C, B21D, B21E | 0xC2B0; 0xB17D-0xB17F |
| Clock hhmm + colon | B225-B229 | B221-B225 | RTC copy 0xD907, 0xD90F; shown in UTC when 0xC33A is set |
| Tone mode (TONE, TSQL, DTCS, DSQL, CSQL) | B22A b7-5 | B219 b5-4 (DSQL, CSQL) | VFO record byte 5 |
| DUP-, DUP+ / SPLIT | B22B b4-3 / B241 b0 | - | VFO record byte 5 b2-1; 0xD3BE b6 |
| Memory name | B231-B240, valid flag B22A b0 | - | 0xD596, only if 0xC410 = 1 or 2 |
| Touched field | B257 | B220 | `sub_FFF2501F` |

DR body (page 2): B226 flags (b7 which line comes first, b6-5 line colour/selection, b4-3 small box type), B227 TO type, B228 TO name empty, B229 TO name (16), B239 TO call sign (8), B242 which FROM text is valid
(0 name, 1 call sign, 2 only frequency), B243 FROM name (16), B253 FROM call sign (8), B25B frequency (10, `MMM.kkk.hh`), B265 SKIP mark, B266 small box: `nnn/nnn` position and count, or `GROUP nn`.

### Setting-with-bar panels (panel 08, screens 15, 1A-1E)

Index 0xD928 selects a 32-byte record at 0xFFF87280: value pointer, step data, minimum at +0x0C, maximum at +0x10, apply function at +0x14, title at +0x18, formatter number at +0x1C (table 0xFFF8469C).

| # | Title | Value | Range | Formatter |
|---|---|---|---|---|
| 0 | COMP Level | 0xC413 | 0-10 | number |
| 1 | 1: NB Level | 0xC414 | 0-255 | percent |
| 2 | 2: NB Depth | 0xC415 | 0-9 | value + 1 |
| 3 | 3: NB Width | 0xC416 | 0-255 | 1-100 |
| 4, 5 | NR Level | 0xC417, 0xC418 | 0-15 | number |
| 6 | 1: VOX Gain | 0xC419 | 0-255 | percent |
| 7 | 2: Anti-VOX | 0xC41A | 0-255 | percent |
| 8 | 3: VOX Delay | 0xC41B | 0-20 | n.n sec |
| 9 | Break-IN Delay | 0xC41C | 20-130 | nn.n d (dots) |

The bar is `(value - min) * 60 / (max - min)` pixels.

### Text scrolling counters

0xAF05 holds 5 groups of 4 counters (groups 0-1 page fields, 2 lower panel, 3 popup, 4 window). The controller restarts a scrolling text when its counter changes. Counters run 1-127; a value with bit 7 set is sent as 0, which parks the scroll.

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| 0xB1F0-0xB5A7 | display map being built | page id at +0x00A, panel at +0x098, popup +0x24A, overlay +0x374 match the controller |
| 0xC0D9 | current screen number (16 bit) | table index in FFF288CC |
| 0xD5AB | b4 redraw request, b0 map waiting for the sender | FFF24FE3 |
| 0xD5B7 | operating variant: 1 service mode, 4 copyright screen | FFF288CC |
| 0xD602 | start-up reminder step 1-4 | FFF28BE6 |
| 0xBF33 | 1 = DR mode | parameter of the base screen |
| 0xD3BE | b7 blank channel, b6 split | many |
| 0xD3BF, 0xD3E3 | active and second frequency record, 36 bytes: +0 frequency (Hz, u32), +4 filter (high nibble) and mode (low nibble), +5 b7 data mode, b6-5 tone mode, b4-3 digital squelch, b2-1 duplex, +0x0A offset (u32), +0x0E digital code | renderers, memory code |
| 0xD5AD | which of the two records is in use | index * 0x24 |
| 0xAEF9 b7 | blink phase | icons blink with it |
| 0xAEFA, 0xAEFC | overlay kind, short-notice number (0x0B = POWER OFF) | FFF26811, controller overlay table |
| 0x3462-0x347C | filter state: 0x3462 DSP filter in use, 0x3464 width in Hz, 0x3470/72 the two shifts, 0x3478 effective width, 0x347C centre shift | FFF27959 |
| 0xB17D-0xB18B | meter values for S/Po, SWR, ALC, COMP, ID, VD, TEMP | FFF28176 |
| 0xFFF9B691 | overlay kind -> controller overlay id (1 BW, 2 RIT, 3 TBW, 4 tone, 5 notice) | FFF26811 |
| 0xFFF9B69D | names of special memories: 1A 1B 2A 2B 3A 3B C1 C2 C1 C2 | memory renderers |
| 0xFFF9B6C5 | mode code -> panel mode number | band and split displays |
| 0xFFF9B702 / 0xFFF9B8C4 | 5-character F-key captions / caption numbers per key set (5 each) | FFF266AD |
| 0xFFF9B9F3 | mode names, 6 characters, normal and data: LSB USB CW CW-R RTTY RTTY-R AM FM DV WFM (codes 0-9) | string dump |
| 0xFFF9BA7D | AGC times OFF, 0.1-8.0s, --- | FFF278DB |
| 0xFFF9BB7A | service mode: list of adjustment values shown per step | FFF2842B |

## Interfaces
- Called by `sub_FFF24FE3`; the finished map goes out through `sub_FFF246FB` (serial frames `FE hi lo data FD`, see `../controller_cpu/A_main_cpu_link.md`).
- The remaining icon renderers of the base screen (0xFFF25296-0xFFF25DAE) belong to the previous part.
- Layers from other parts: windows `FUN_fff111ee`, ticker `FUN_fff11e36`, kuten and choice grids 0xFFF145D5/14968/14A1F, quick menu 0xFFF37575, received information 0xFFF3324E/33682, SWR graph 0xFFF3E78D.
- Controller side: `../controller_cpu/A_screens.md`, `B_screen_dispatch_and_panels.md`, `B_popups_and_windows.md`.

## Open questions
- Panel 04 is the service-mode readout and panel 03 the transmit frequency or offset readout; this answers two open questions of the controller documents. The third number of panel 07 is the nominal filter width (0x3464).
- Resolved: `0xD5A8 bit 6` is confirmed to be **XFC monitoring active** (`M05_vfo_memory_direct_entry.md`, toggled by `0xFFF21A70`), so panel 03 shows the duplex offset while XFC is held and the transmit frequency otherwise.
- Resolved: the second metadata byte (`+5`, `0xFFF817B9`) of screen table 2 (`0xFFF817B4`) is read only by `menu_list_page_render` (`0xFFF2E6C3`, `M07_menu_list_and_setting_pages.md`) for type-1 submenu rows to select the linked screen's row-caption/subtitle format (e.g., `6` formats a numbered group prefix `nn:`).

## Functions
- **`0xFFF25DE6`** `render_weather_alert_icon` (`sub_FFF25DE6`) — Copies weather-alert flag 0xBF36 bit 0 to the WX icon: bit 4 of 0xB21A on page 1 (argument 0) or bit 0 of 0xB21A on the DR page. [med]
- **`0xFFF25E09`** `render_split_duplex_icon` (`sub_FFF25E09`) — Page 1 only. With split on (0xD3BE bit 6) sets the SPLIT flag 0xB241 bit 0; otherwise writes DUP-/DUP+ (1/2) from the VFO duplex bits to 0xB22B bits 4-3. While 0xD5A8 bits 7/6 are active and 0xD5AF is set the icon blinks with 0xAEF9 bit 7. [high]
- **`0xFFF25E7C`** `render_tone_mode_icon` (`sub_FFF25E7C`) — In FM maps the tone bits of the active record to TONE/TSQL/DTCS (1-3), in DV the digital squelch bits to DSQL/CSQL (4-5), else 0, and stores it in 0xB22A bits 7-5. On the DR page stores the DSQL/CSQL value (0-2) in 0xB219 bits 5-4. [high]
- **`0xFFF25F11`** `render_meter_fields` (`sub_FFF25F11`) — Writes the selected meter kind (0xC2B0 mapped to 1-4: Po, SWR, ALC, COMP) and the bar and two peak positions from 0xB17D-0xB17F to 0xB221-0xB224 (page 1) or 0xB21B-0xB21E (DR page). [high]
- **`0xFFF25F88`** `render_tuning_step_icon` (`sub_FFF25F88`) — Works out the tuning mark: 1 if 0xC0CF bit 4 or 3 is set, 2 if bit 5 is set, the channel is not blank and the mode is SSB-D, CW or RTTY (the 1/4 speed function), else 0. Stores it in 0xB219 bits 6-5, or as one bit in 0xB21A bit 7 on the DR page. [high]
- **`0xFFF260C0`** `gps_icon_blink_reset` (`sub_FFF260C0`) — Clears the GPS icon blink state 0xAF01 and reloads its timer 0xDA42 with 0xAF; called by the GPS receiver code at 0xFFF4877B. [med]
- **`0xFFF260D3`** `render_gps_icons` (`sub_FFF260D3`) — GPS state into 0xB218 bits 7-6: 0 when 0xC34C is off or 0xDD29 is not 1, 3 when the position is valid (0xDD28 = 1), else the blinking value 0xAF01. Bit 5 is the GPS alarm bell: on when 0xD189 is set, blinking when `sub_FFF54D60` reports the alarm active. [high]
- **`0xFFF26150`** `is_text_blank` (`sub_FFF26150`) — Returns true if a fixed-length text has no visible character, using `sub_FFF1B387` (trimmed length) with the current character set, so a full-width space also counts as blank. [high]
- **`0xFFF2616C`** `voice_error_display_active` (`sub_FFF2616C`) — Returns 1 when the hidden "Voice Error Display" option (0xC0D0 bit 1) is on, the mode is DV and timer 0xDA74 has reached 10; the name fields then show the DV error counter. [high]
- **`0xFFF26196`** `format_voice_error_text` (`sub_FFF26196`) — Writes `V Err ` and the last three digits of the DV voice error counter 0x37DA (from `sub_FFF4552D`) to a 9-character field. [high]
- **`0xFFF261CE`** `voice_error_display_restart` (`sub_FFF261CE`) — Clears timer 0xDA74 so the voice error counter stays hidden for ten more ticks. [high]
- **`0xFFF261D8`** `render_dr_body` (`sub_FFF261D8`) — Fills the DR page body: TO type, name and call sign, FROM name or call sign, repeater frequency with two decimal points, SKIP mark, order and highlight flags, and the small box with `position/count` (three digits each, no leading zeros) or `GROUP nn`. During a DR scan the two decimal points of the frequency blink (glyph 0x0A instead of 0x09 while 0xAEF9 bit 7 is clear). FROM text is replaced by the voice error counter when that option is active. [high]
- **`0xFFF2649D`** `format_clock_field` (`sub_FFF2649D`) — Writes `hhmm` and the colon state (0xD90F) to a 5-byte field. If the second argument is set the time is first moved by -5 x 0xC338 minutes (UTC offset) with `sub_FFF5CBFC`. Writes blanks when the clock is not set (0xD910 = 0). [high]
- **`0xFFF26510`** `render_clock` (`sub_FFF26510`) — Calls the clock formatter for 0xB225 (page 1) or 0xB221 (DR page) with the UTC display option 0xC33A. [high]
- **`0xFFF2652E`** `render_base_screen` (`sub_FFF2652E`) — Builds page 1 (argument 0) or the DR page 2. Page 1: memory name (option 0xC410; 1 small, 2 large font), or voice error text, frequency or ALT/WX channel, memory number and all status icons. Page 2: `render_dr_body`. Then the shared icons, meter, clock and touched field. At the end it encodes the running keyer or voice TX memory in 0xB218 bits 4-0 (page 1: 1-4 keyer, 5-8 voice; DR page: 1-4 voice, keyer not shown), blinking while waiting for a repeat. [high]
- **`0xFFF266AD`** `render_function_key_labels` (`sub_FFF266AD`) — Fills the five 5-character F-key captions at 0xB26E. The key set number comes from `sub_FFF1D739`, five caption numbers from 0xFFF9B8C4, texts from 0xFFF9B702. Two captions depend on state: 0x2D shows `BW` only if the filter width can be changed, 0x2E shows `SHARP` or `SOFT`. [high]
- **`0xFFF2677D`** `format_hz_value` (`sub_FFF2677D`) — Formats a width or shift in 4 characters: below 1000 as plain Hz with a trailing blank, from 1000 as `n.nk` or `nn k` style with `k`. The third argument adds a sign column (1 = minus only, 2 = plus and minus). [high]
- **`0xFFF26811`** `render_overlay` (`sub_FFF26811`) — Draws the small value overlay selected by 0xAEFA: writes the controller overlay id to 0xB564 and calls the matching filler (1 BW/shift, 2 RIT, 3 SSB transmit bandwidth TBW, 5 notice). Then lets the D-STAR ticker code (0xFFF11E36) add its line if 0x2C38 is active. [high]
- **`0xFFF2685D`** `overlay_fill_filter` (`sub_FFF2685D`) — Overlay 1: writes the 13-byte filter record (flags, picture, width and shift texts) to 0xB565. [high]
- **`0xFFF26866`** `overlay_fill_tbw` (`sub_FFF26866`) — Overlay 3: writes the SSB transmit bandwidth WIDE/MID/NAR code (mapped via `0xFFF9B9F0`) to 0xB565, read from 0xC0D6 (COMP off) or 0xC0D7 (COMP on, 0xC0D0 bit 6). [high]
- **`0xFFF2688F`** `overlay_fill_rit` (`sub_FFF2688F`) — Overlay 2: writes the signed RIT offset from `sub_FFF10C0D` as text with `k` to 0xB565, with one more digit when 1 Hz tuning is on (0xC0CF bit 6). [high]
- **`0xFFF268BA`** `overlay_fill_notice` (`sub_FFF268BA`) — Overlay 5: copies the short-notice number 0xAEFC (AUTO POWER OFF, PANEL LOCK ON, ...) to 0xB565. [high]
- **`0xFFF268CD`** `render_message_window` (`sub_FFF268CD`) — If a message window is open (0x410 not 0) jumps to 0xFFF111EE, which fills the window area at map offset 0x31C. [high]
- **`0xFFF268D9`** `render_popup` (`sub_FFF268D9`) — Chooses and fills the popup and writes its type to 0xB43A: 1 quick menu (0x7AC set), on text-editor screens (0x5F9, 0x5E8) 2 candidate list, 3 character-mode choice or 4 kuten character entry, 5 received information (0xAF79 = 1 or 2), 0 none. [high]
- **`0xFFF26956`** `render_clone_page` (`sub_FFF26956`) — Page 0x17. The clone state 1-5 selects the picture: 1 waiting as master or sub, 2 receiving (title suffix ` IN`), 3 sending to radio or PC (` OUT`), 4 finished (` END`, 100 %), 5 error. Adds progress in percent, the arrow animation 0x8AC7 and the pressed key. Suffixes also exist in Japanese. [high]
- **`0xFFF26A6F`** `render_m_panel` (`sub_FFF26A6F`) — Handler of M-1 to M-3. In simplex it only sets the D-STAR ticker flag. With split or duplex on it switches to panel 03 and shows the transmit frequency and mode; with 0xD5A8 bit 6 set it shows the signed difference to the receive frequency instead, scaled by the table at 0xFFF8466C to `M` or `k` with 1-3 integer digits. [high]
- **`0xFFF26BB9`** `scale_to_bar` (`sub_FFF26BB9`) — Stores `(value - min) * length / (max - min)` as one byte; used for level bars and percentages. The maximum is the fifth argument. [high]
- **`0xFFF26BD2`** `format_percent` (`sub_FFF26BD2`) — Writes a 0-255 value as three right-aligned digits (value x 100 / 255) and `%`. [high]
- **`0xFFF26C04`** `setting_bar_draw` (`sub_FFF26C04`) — Enables the bar of panel 08 (0xB2B6 = 1) and writes its length 0-60 to 0xB2B7 from the value, minimum and maximum of a setting record. [high]
- **`0xFFF26C27`** `setting_format_none` (`sub_FFF26C27`) — Empty formatter number 0 of the setting panel; a single return instruction. [high]
- **`0xFFF26C28`** `setting_text_2digit` (`sub_FFF26C28`) — Clears the 10-character value field at 0xB2B8 and writes the setting value as up to two digits. [high]
- **`0xFFF26C59`** `setting_format_percent` (`sub_FFF26C59`) — Formatter 1: `nnn%` plus bar; NB level, VOX gain and anti-VOX use it. [high]
- **`0xFFF26C7D`** `setting_format_number` (`sub_FFF26C7D`) — Formatter 2: plain two-digit number plus bar; COMP level and NR level use it. [high]
- **`0xFFF26C8B`** `setting_format_seconds` (`sub_FFF26C8B`) — Formatter 3: value in tenths as `n.nsec` plus bar; used for the VOX delay (0-2.0 s). [high]
- **`0xFFF26CE8`** `setting_format_dots` (`sub_FFF26CE8`) — Formatter 4: value in tenths as `nn.nd` plus bar; used for the break-in delay (2.0-13.0 dots). [high]
- **`0xFFF26D29`** `setting_format_plus_one` (`sub_FFF26D29`) — Formatter 5: shows value + 1 as two digits plus bar; used for the NB depth 1-10. [high]
- **`0xFFF26D6A`** `setting_format_1_to_100` (`sub_FFF26D6A`) — Formatter 6: maps 0-255 to 1-100 with `value * 99 / 255 + 1` and draws the bar; used for the NB width. [high]
- **`0xFFF26DB3`** `setting_format_text_list` (`sub_FFF26DB3`) — Formatter 7: copies entry `value` of a table of fixed-length texts (length and pointer in the second argument, at most 10 characters) to 0xB2B8, without a bar. The table of formatter 7 is OFF/Short/Mid/Long; none of the ten records uses it. [high]
- **`0xFFF26DE1`** `render_setting_panel` (`sub_FFF26DE1`) — Panel 08 for the setting numbered 0xD928: writes the title of record 0xFFF87280 + 32 n to 0xB2A2 (20 characters) and calls the record's formatter from 0xFFF8469C. [high]
- **`0xFFF26E48`** `render_comp_panel` (`sub_FFF26E48`) — Screen 0x15 (COMP) entry; a branch to the generic setting panel. [high]
- **`0xFFF26E4A`** `render_nb_panel` (`sub_FFF26E4A`) — Screen 0x1C (NB) entry; a branch to the generic setting panel. [high]
- **`0xFFF26E4C`** `render_nr_panel` (`sub_FFF26E4C`) — Entry of screens 0x1D and 0x1E (NR); a branch to the generic setting panel. [high]
- **`0xFFF26E4E`** `render_vox_panel` (`sub_FFF26E4E`) — Screen 0x1A (VOX) entry; a branch to the generic setting panel. [high]
- **`0xFFF26E50`** `render_bkin_panel` (`sub_FFF26E50`) — Screen 0x1B (BK-IN) entry; a branch to the generic setting panel. [high]
- **`0xFFF26E52`** `render_empty_panel` (`sub_FFF26E52`) — Return instruction only: the VOICE (0x0D) and KEYER (0x10) root panels have a title and F-keys but no body. [high]
- **`0xFFF26E53`** `render_keyer_send_panel` (`sub_FFF26E53`) — Panel 0x0F. Copies the first 19 characters of the four 70-byte keyer memories at 0xBE1B if 0xC332 is on, the text being sent from pointer 0x654 between indexes 0xA85C and 0xA85D, the sending, repeating and count-up memory numbers (0xA85B, 0xC3F9), and the contest number when 0xA859 is set. [high]
- **`0xFFF26F21`** `format_contest_number` (`sub_FFF26F21`) — Writes the keyer contest serial number 0x2CCE as at least three digits. [high]
- **`0xFFF26F4D`** `render_voice_tx_panel` (`sub_FFF26F4D`) — Panel 0x13. Shows the four 16-character voice memory names (24-byte records from 0x17A8, valid when the first byte is 1, option 0xC331), the memory being sent in 0xB2E3 and the repeat mark in 0xB2E2; blinks the active key between repeats. [high]
- **`0xFFF26FF4`** `render_voice_tx_level_panel` (`sub_FFF26FF4`) — Voice TX panel with the `TX LEVEL` box: enable byte 0xB2E4, bar 0-35 and percent text from the level 0xC110, then the normal voice panel. [high]
- **`0xFFF27052`** `render_memory_panel` (`sub_FFF27052`) — Panel 0x10. For the MW screen (0x24) uses the preview copied by `mem_preview_load` (0x854-0x86B), otherwise reads the selected channel. Writes bank letter and channel number or scan edge/call name, SELECT star, 144/430 call label, frequency, mode with `-D`, and name; blank channels show `---.---.--` and `------`. [high]
- **`0xFFF27237`** `render_memory_list_row` (`sub_FFF27237`) — Fills one row (78 bytes at 0xB302 + 0x4E x row) of the memory list page for a channel: number, call band, SELECT flag, frequency, mode, `SPLIT`/`DUP-`/`DUP+`, 16-character name. Also writes the title suffix ` BANK-A`..`E`. [high]
- **`0xFFF2739A`** `render_memory_panel_entry` (`sub_FFF2739A`) — Table entry of screens 0x16 and 0x24; calls the memory panel renderer. [high]
- **`0xFFF2739D`** `render_rtty_panel` (`sub_FFF2739D`) — Panel 0x09, RTTY decode: end mark and TX badge (0x8CDA, 0x8CE1), 53 FFT points from 0xAA4F divided by 18 (small) or 9 (tall) and limited to 13 or 26, the mark and space positions, tuning indicator bits from 0xB18C-0xB18E and, in the tall view (0xC0DD bit 7), the first 7 characters of RT1-RT4. A second entry at 0xFFF273A0 (screen 0x13) passes 1 and adds the threshold setting: 0xB2A2 bit 5, a bar `0xC10E * 35 / 15` at 0xB2AB and the value 0-15 as two digits at 0xB2AC. [high]
- **`0xFFF27510`** `render_rtty_lines` (`sub_FFF27510`) — Copies the eight 22-character RTTY text lines from ring buffer 0x8C29 to 0xB302 and writes the order of the 2 or 8 visible lines, starting at the line returned by `sub_FFF0E98A` modulo 8. [high]
- **`0xFFF27572`** `render_rtty_memory_list` (`sub_FFF27572`) — Panel 0x11: four rows of tag and 70-character text, RT1-RT4 from 0xD18E or RT5-RT8 from 0xD2A6 (70 bytes apart) depending on page bit 0xC10F bit 6; tall layout when 0xC0DD bit 7 is set. [high]
- **`0xFFF2769F`** `render_mode_select_panel` (`sub_FFF2769F`) — Panel 0x02: sets 0xB2A2 = 1 when the present mode allows a data mode, which makes the DATA key visible. [high]
- **`0xFFF276C4`** `render_tuning_step_panel` (`sub_FFF276C4`) — Panel 0x01: page number 0xD920 and the tuning step of the present mode group (0xC177 + group) mapped through 0xFFF9BA6B. [high]
- **`0xFFF276EB`** `render_band_select_page` (`sub_FFF276EB`) — Page 4: digit style flags, current frequency (9 characters at 0xB219) and mode with data flag in 0xB217. [high]
- **`0xFFF27798`** `render_direct_entry_page` (`sub_FFF27798`) — Page 3: while an entry is in progress (0xD60E bit 6) shows the typed digits from 0xD604 on with leading zeros blanked, otherwise the current frequency; 0xB221 marks 0xD60E bit 5 and 0xB217 holds the digit style flags. [high]
- **`0xFFF27863`** `render_notch_panel` (`sub_FFF27863`) — Panel 0x0B: if the mode supports the manual notch, position = `(0xC19E * 64 + 128) / 255` and width WIDE/MID/NAR from 0xC19A + mode group; otherwise the pointer is hidden and the width shows OFF. [high]
- **`0xFFF278DB`** `render_agc_panel` (`sub_FFF278DB`) — Panel 0x05: the three AGC times (FAST, MID, SLOW) of the present mode group from 0xC17E + 3 x group as texts OFF, 0.1s-8.0s; FM, DV and WFM show only the first and `---` for the rest. Adds the active setting 0xD5FF and the mode name number. [high]
- **`0xFFF27959`** `format_filter_record` (`sub_FFF27959`) — Fills the 13-byte filter record used by panel 07 and overlay 1: flags (no DSP filter, editing, narrow scale, PBT moved), picture height, width and two shifts in pixels, width text and signed shift text. One pixel is 50 Hz up to 500 Hz width, 150 Hz above, 600 Hz for AM and for the modes without DSP filter (FM, DV). WFM shows a fixed `280k`. [high]
- **`0xFFF27A65`** `render_filter_panel` (`sub_FFF27A65`) — Panel 0x07 (digital filter): mode name, FIL1-3 suffix, the filter record, the nominal width at 0xB2B1 and the filter shape SHARP/SOFT (from `sub_FFF1A920`) in 0xB2A2 bits 2-1. [high]
- **`0xFFF27B3C`** `render_scan_panel` (`sub_FFF27B3C`) — Panel 0x0D: scan type name (PROG, MEMO, FINE delta-F, FINE PROG, SEL-MEMO, MODE-SEL), blinking with ` SCAN` while running, program scan edges P1-P3 with both limits, and at right the delta-F span +-5k to 1M (0xC100 bits 7-5); while a delta-F scan runs its centre frequency 0xC107 stands before that span, and during the other scans that place stays empty. [high]
- **`0xFFF27CCA`** `format_ctcss_tone` (`sub_FFF27CCA`) — Writes CTCSS tone n from the ROM table 0xFFF885F6 (tenths of Hz) as `nnn.nHz`; the decimal point is replaced by a narrow glyph when the third argument is 0. [high]
- **`0xFFF27D12`** `format_dtcs_code` (`sub_FFF27D12`) — Writes DTCS code n from 0xFFF8867C as three octal digits followed by `-` and the transmit/receive polarity `N` or `R`. [high]
- **`0xFFF27D6B`** `render_tone_panel` (`sub_FFF27D6B`) — TONE screen: name `Repeater Tone`, `TSQL Tone` or `DTCS Code`; during a tone scan (0xC101 bit 2) ` SCAN` is added and the whole name blinks, and the tone, or DTCS code with polarity, of the active record or scan position 0xC102. [high]
- **`0xFFF27E22`** `render_csql_panel` (`sub_FFF27E22`) — DSQL screen: text `CSQL Digital Code` and the two-digit code from byte 14 of the active record. [high]
- **`0xFFF27E81`** `render_micgain_rfpower_panel` (`sub_FFF27E81`) — Panel 0x06: MIC GAIN (0xC0D1) and RF POWER (0xD5BC) as names, 0-60 bars and percent texts at 0xB2A2 and 0xB2B3. [high]
- **`0xFFF27F2F`** `render_keyspeed_pitch_panel` (`sub_FFF27F2F`) — Panel 0x06 for CW. Key speed: dot time in ms = 51000 / (7 x 0xC0D2 + 255), speed = 1200 / dot time, i.e. 6-48 wpm. CW pitch 0xC0D3 is shown in Hz (300-900). Both get a 0-60 bar. [high]
- **`0xFFF27FF7`** `render_d_panel` (`sub_FFF27FF7`) — D-1 and D-2 screens: 0xB2A2 = 1 when the received-call ticker is active (0x2C38), so the panel leaves room for it. [med]
- **`0xFFF2800A`** `format_callsign_slash` (`sub_FFF2800A`) — Copies an 8-character call sign and adds `/` and the 4-character suffix unless the suffix is blank; the third argument forces the suffix. [high]
- **`0xFFF28039`** `put_text_in_parens` (`sub_FFF28039`) — Writes `(`, n characters and `)`. [high]
- **`0xFFF28053`** `replace_char` (`sub_FFF28053`) — Replaces every occurrence of one byte by another in the first n bytes. The renderers use it to swap `.` and `0` for the narrow point 0x09 and undotted zero 0x0F glyphs of the panel font. [high]
- **`0xFFF28066`** `render_scope_panel` (`sub_FFF28066`) — Panel 0x0E band scope: run state 0x8AC, marker position 1-61 or the sweep position, blinking left or right arrow when the receive frequency is off screen, 61 levels from 0x8BC and the step text (.5k-25k) chosen by 0xC0FF. [high]
- **`0xFFF2811C`** `render_swr_panel` (`sub_FFF2811C`) — Panel 0x0C: passes the map address to 0xFFF3E78D, which writes the run state, bar being measured, number of steps, up to 13 bar heights and the step width (10k, 50k, 100k, 500k). [high]
- **`0xFFF28126`** `render_dtmf_panel` (`sub_FFF28126`) — While a DTMF memory is being sent (0x8D98 bit 7) and 0xC10C is on, shows the digits from pointer 0x52C, as many as given by indexes 0x8D95-0x8D96, with undotted zeros. [high]
- **`0xFFF28176`** `render_multi_meter_panel` (`sub_FFF28176`) — Panel 0x0A: copies 13 meter bytes from 0xB17D-0xB18B to 0xB2A2 in the order the controller expects (S/Po, ALC, COMP, SWR, ID each with peaks, then VD and TEMP). [high]
- **`0xFFF281D3`** `render_panel_title` (`sub_FFF281D3`) — Clears the 20-character status line at 0xB28E and copies the screen title from table 0xFFF84710. [high]
- **`0xFFF28217`** `copy_with_letter_o` (`sub_FFF28217`) — Copies n characters and turns `0` into the letter `O`, because the small panel font draws a dotted zero; used for version texts. [high]
- **`0xFFF2822F`** `copy_digits_with_letter_o` (`sub_FFF2822F`) — Converts n binary digits to ASCII, with zero shown as `O`. [high]
- **`0xFFF28281`** `format_main_version` (`sub_FFF28281`) — Service page: `M:` and the 8-character Main CPU version from `sub_FFF1D6D6`. [high]
- **`0xFFF2829F`** `format_sub_version` (`sub_FFF2829F`) — Service page: Sub CPU version as `S:n.nn-nnn` from the bytes received at 0xD945-0xD94A. [high]
- **`0xFFF282D5`** `format_user_area_version` (`sub_FFF282D5`) — Service page: `USER AREA:` and the 8-character main EEPROM signature version returned by `version_eeprom_text` (`sub_FFF1D6CF`, `0xFFF9B4A0`). [high]
- **`0xFFF282F3`** `format_adjust_area_version` (`sub_FFF282F3`) — Service page: `ADJ  AREA:` and the 8-character adjustment signature version returned by `version_adjust_text` (`sub_FFF1D6C8`, `0xFFF9B490`). [high]
- **`0xFFF28311`** `format_if_dsp_version` (`sub_FFF28311`) — Service page: IF DSP version `IF DSP:n.nn-n` built from the reply word at 0x46C; the last digit is hexadecimal. [high]
- **`0xFFF283AD`** `render_version_line_cpus` (`sub_FFF283AD`) — Service page 2: clears two 33-character lines and writes main and sub versions, then (code at 0xFFF2824C) the controller version `C:n.nn-nnn` from 0xB1D8. The sub version is optional. [high]
- **`0xFFF283D4`** `render_version_line_dsps` (`sub_FFF283D4`) — Service page 3: IF DSP version on line 1 and (code at 0xFFF28351) DV DSP version `DV DSP:n.nn-nnn`, from `sub_FFF45418`, on line 2. [high]
- **`0xFFF283E5`** `render_service_group_title` (`sub_FFF283E5`) — Puts a three-letter group name (ADJ, ID, TX, REF, RX) in the status line, chosen by the service step 0x2C10 or, in the root menu, by 0x2C1E. [high]
- **`0xFFF2842B`** `render_service_values` (`sub_FFF2842B`) — Service mode: walks the packed list at 0xFFF9BB7A to entry 0x2C14 and writes up to four values as hex into the F-key captions. List words are offsets into the adjustment data at 0xD455; 0xFFFD means RF power, 0xFFFC a reading from `sub_FFF04B41`, 0xFFFE switches to 16-bit values. [high]
- **`0xFFF284F7`** `render_service_page` (`sub_FFF284F7`) — Service mode body on panel 04: the name of the running adjustment step with its values, or an information page selected by 0x88F3 (area identifiers, CPU versions, DSP versions, or the 4-byte destination word 0xAF1A in hex). [high]
- **`0xFFF28586`** `render_opening_screen` (`sub_FFF28586`) — Page 0x1D: logo and title flags, line count and 66 characters chosen by 0xAEFF: 1 `- ADJUST -`, 2 own call sign from 0xEA22, 3 ALL RESET, 4 PARTIAL RESET (Japanese on Japanese models), 6 EMERGENCY MODE(4.630MHz), 7 Auto Repeater Set, 9 USB Serial Set(Temporary), 10 Repeater Control, 11 Voice Error Display, 12 Digital Carrier sense ON/OFF, 13 DV Check Mode, 14 copyright text. [high]
- **`0xFFF285C4`** `opening_text_adjust` (`sub_FFF285C4`) — Not a function: switch case 1 of the opening screen (R6 = text area base 0xB1FA, R7 = 0xB21A), copies `- ADJUST -`. [high]
- **`0xFFF285D7`** `opening_text_callsign` (`sub_FFF285D7`) — Switch case 2 of the opening screen: shows the user's own call sign 0xEA22, with `/` and suffix if it has one. [high]
- **`0xFFF2860D`** `opening_text_all_reset` (`sub_FFF2860D`) — Switch case 3 of the opening screen: ALL RESET, in Japanese with language bits set when the region code is 0. [high]
- **`0xFFF2864D`** `opening_text_partial_reset` (`sub_FFF2864D`) — Switch case 4 of the opening screen: PARTIAL RESET text pair from 0xFFF9BE2E. [high]
- **`0xFFF2868D`** `opening_text_emergency` (`sub_FFF2868D`) — Switch case 6 of the opening screen: line style 3 and `EMERGENCY MODE(4.630MHz)`, the Alaska/Japan emergency frequency message. [high]
- **`0xFFF286A0`** `opening_text_auto_repeater` (`sub_FFF286A0`) — Switch case 7 of the opening screen: `Auto Repeater Set`. [high]
- **`0xFFF286B3`** `opening_text_none` (`sub_FFF286B3`) — Switch case 8 of the opening screen: line count 0, logo only. [high]
- **`0xFFF286B9`** `opening_text_usb_serial` (`sub_FFF286B9`) — Switch case 9 of the opening screen: `USB Serial Set(Temporary)` in the small style. [high]
- **`0xFFF286D0`** `opening_text_repeater_control` (`sub_FFF286D0`) — Switch case 10 of the opening screen: `Repeater Control`. [high]
- **`0xFFF286E3`** `opening_text_voice_error` (`sub_FFF286E3`) — Switch case 11 of the opening screen: `Voice Error Display`. [high]
- **`0xFFF286F6`** `opening_text_carrier_sense` (`sub_FFF286F6`) — Switch case 12 of the opening screen: `Digital Carrier sense ON` or `OFF` depending on 0xDB7E bit 2. [high]
- **`0xFFF2871C`** `opening_text_dv_check` (`sub_FFF2871C`) — Switch case 13 of the opening screen: `DV Check Mode`. [high]
- **`0xFFF2872F`** `opening_text_copyright` (`sub_FFF2872F`) — Switch case 14 of the opening screen: decodes the hidden string at 0xFFF9B467 (XOR 0x55), `ICOM INC. (C)2013`, straight into the map. [high]
- **`0xFFF2873B`** `render_copyright_screen` (`sub_FFF2873B`) — Selects opening text 14 and draws the opening page with both logo flags set. [high]
- **`0xFFF2874B`** `scroll_counters_clear` (`sub_FFF2874B`) — Zeroes the 20 text-scroll counters at 0xAF05. [high]
- **`0xFFF28759`** `scroll_restart_layer` (`sub_FFF28759`) — Restarts all scrolling texts of one layer by bumping its counters: 0 = page fields (groups 0 and 1), 1 = lower panel, 2 = popup, 5 = window. Requests a redraw. [high]
- **`0xFFF287BA`** `scroll_dr_focus_changed` (`sub_FFF287BA`) — In DR mode, below screen 0x25, restarts scrolling of the line (TO or FROM) that has the dial focus and parks the other one by setting bit 7 of its counter. [high]
- **`0xFFF28801`** `scroll_counter_bump` (`sub_FFF28801`) — Increments counter (group, index) in 0xAF05, clearing a park bit first and wrapping from 127 to 1. [high]
- **`0xFFF2884A`** `scroll_counters_copy` (`sub_FFF2884A`) — Copies four scroll counters into the map, sending 0 for parked ones. [high]
- **`0xFFF28862`** `mask_unprintable_chars` (`sub_FFF28862`) — Replaces characters that are not allowed in the current region's character bitmap (0xFFF980D1 Japanese, 0xFFF980F1 others) by `_`; used on received D-STAR texts. [high]
- **`0xFFF28898`** `callsign_with_suffix_length` (`sub_FFF28898`) — Display length of an 8+4 character call sign: trimmed length, or 9 plus the suffix length if a suffix exists. [high]
- **`0xFFF288CC`** `render_display_map` (`sub_FFF288CC`) — Top level of the renderer described above: clears the map, sets language and scroll bits, selects copyright, clone, reminder, service or normal screen, looks up the screen tables and adds popup, window and overlay. In the special modes the overlay is drawn only for the POWER OFF notice. [high]
- **`0xFFF28A97`** `resolve_pending_call_names` (`sub_FFF28A97`) — For the four call sign texts at 0xD61D (caller), 0xD62F (called), 0xD641 (RXRPT1) and 0xD653 (RXRPT2), 18 characters each: when the look-up result from 0x3F24-0x3F30 is ready and the pending bit in 0xD665 is set, writes the name via `0xFFF4FAB6`, adds ` G` (`0xFFF4E0DF`) for a repeater gateway (result type 2 with gateway flag set) on caller/RXRPT1/RXRPT2 (not called), then restarts scrolling and redraws. [high]
- **`0xFFF28BA7`** `startup_reminder_begin` (`sub_FFF28BA7`) — Starts the reminder pages after power-on (0xD602 = 1) if option 0xC334 is on and no special start mode is active. [high]
- **`0xFFF28BE6`** `startup_reminder_step` (`sub_FFF28BE6`) — Every second steps through the reminder pages: RF power (skipped if channel blank, `0xD3BE` b7), automatic power-off time (if 0xC33B is set) and RIT offset (if RIT is on), each with beep 1 and a final beep 4 (suppressed when `0x89C2` b7 is set). Transmitting or XFC (`0xD5A8` b7/b6) ends the sequence at once. [high]
