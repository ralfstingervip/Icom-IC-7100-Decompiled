# Text and number editor

Every name, call sign, message, frequency edge, offset and coordinate that the user types on the touch screen goes through this editor. It is one engine with two halves:

- **text**: up to 70 bytes, phone-style keys with repeated touches ("ABC2"), upper and lower case, call sign and DTMF keypads, and for Japanese radios hiragana, katakana, full-width letters, kana-to-kanji conversion lists and direct entry of a JIS code;
- **numbers**: fixed formats such as frequency, offset, latitude, longitude and altitude, with one or two values.

The caller gives a source, a length, a character class and a callback for the OK key. The Controller only draws the editor page (page 0x12) from the display map and reports the touched key.

## How it works

```mermaid
flowchart LR
 F["field openers FFF2D084.. (table 0xFFF85B58, 36 bytes per field)"] --> O["text_edit_open / numeric_edit_open"]
 O --> B["edit buffer 0x554 or 0x60C"]
 K["touch keys: FFF23C03, FFF23CCC, FFF23F4F ..."] --> E["text_key_press / numeric_digit_key"]
 E --> B
 B --> D["text_entry_draw -> map 0xB217 -> Controller page 0x12"]
 B -->|OK key| C["callback 0x544 or 0x54C + 0x548"]
```

### Key modes

Key table 0xFFF7EAFC: per mode 12 keys of 8 bytes `{2-byte flag, count, pad, pointer to characters}`. Touching the same key again replaces the character by the next one of the list ("composing", 0x5E6).

| Mode (0x5F1) | Content |
|---|---|
| 0 | hiragana, with kanji conversion |
| 1 | full-width katakana |
| 2 / 3 / 4 | full-width ＡＢＣ / ａｂｃ / １２３ |
| 5 / 6 / 7 | ABC / abc / 123 |
| 8 | half-width katakana, with voice marks and long mark on key 10 |
| 9 / 10 | call sign letters with `/` / digits |
| 11, 12 and 13, 14 | two further letter/digit pairs with a symbol key |
| 15 | DTMF pad `1234567890*#ABCD` |
| 0x10 | opens the symbol list |
| 0x11 | opens the JIS code entry |

The class of the field (0x5E7) fixes the start mode (table 0xFFF9AD43) and what may be chosen: 0 and 1 Japanese text (start modes 0 and 5; without the Japanese setting they become class 2), 2 ASCII text (5), 3 call sign (9), 4 CW keyer message (11), 5 RTTY message (13), 6 DTMF (15). The mode popup offers 14 cells per class from table 0xFFF9ACE9.

### Editor states (0x5E8)

| State | Meaning | Left by |
|---|---|---|
| 0 | normal typing | - |
| 1 | the last character was changed to its other case, small kana or voiced kana | next key |
| 2 | kanji candidate list for the kana just typed | choosing a candidate |
| 3 | full symbol list (half-width 41, full-width 378) | choosing, return |
| 4 | short symbol list for CW and RTTY messages | choosing, return |
| 5 | JIS row-cell (kuten) code entry, 4 digits | OK, return |

Candidate lists (0x5E9): 0-93 are the kana readings (each with its small forms and a kanji list from table 0xFFF7E51C), 0x5E half-width symbols, 0x5F all symbols, 0x60 33 ASCII symbols, 0x61 the RTTY list ``!$&?"'-/.,:;()`` and CR, 0x62 the CW list `/?^.,@*`. The popup shows 20 candidates a page at 0xA81D (`{2 characters, length}`). In list 0x5F half-width symbols come first; the page and column where the full-width part starts are kept in 0x5EE/0x5EF, so that a page is never mixed in one cell row.

JIS code entry: digits 1-2 are the row, 3-4 the cell. `kuten_to_sjis` converts to Shift-JIS and `sjis_to_glyph` checks in a table of 103 ranges (0xFFF88754, `{first, last, base}`) that the radio has a picture for the character. Only then the OK key is accepted and the preview in brackets appears.

### Fields with special rules

| Field id (0x540) | Field | Rule |
|---|---|---|
| 0x01 | GPS position comment (0xC3B4, 43 characters) | a mark 0x15 is drawn where the comment is cut when course/speed or altitude are sent too |
| 0x28 | memory name (0xD596, 16 characters) | - |
| 0x07 | RPT call sign | character 8 is only the gateway `G`, toggled by the GW key |
| 0x0F | UR call sign | CQ key asks "Set CQ OK?" and fills `CQCQCQ` |
| 0x12 | MY call sign | 8 characters plus 4 characters after `/`, edited as two separate windows |
| 0x1A | DTMF memory | caption `(d n)`; stored with 0xFF as blank |
| 0x26 | CW keyer message | caption `(M n)`; `*` allowed only once |
| 0x27 | RTTY message | caption `(RT n)` |
| 0x29 | voice memory name | caption `(T n)` |
| 0x08, 0x09, 0x0A/0x17, 0x0B/0x18, 0x21/0x22 | repeater frequency, offset, latitude, longitude, MHz values | numeric |

### Number formats (0x651)

Digits are stored as 0-9, a blank as 0x20. The decimal point only exists on the screen.

| Format | Digits | Use |
|---|---|---|
| 1 | two values, 3 digits before the point | scan and band edges |
| 2 | 3 before the point | frequency |
| 3 | 4 before the point | frequency up to the GHz range |
| 4 | 1 before the point, with sign | duplex offset and similar |
| 5 | 2 before the point | other values |
| 6 | latitude, N/S | position |
| 7 | longitude, E/W | position |
| 8 | altitude with sign, may be "none" (dashes) | position |

Entering fewer digits before the point and then `.` moves them to the right (14. becomes `_14.`). At OK, missing digits become zeros, then the check callback 0x54C may reject the value: the original is restored and the cursor returns to the first digit. Format 1 switches between lower and upper edge with a key; the check function decides whether the pair is valid.

### Cursor

The cursor blinks with timer 0xDA45. Each key restarts the blinking (`cursor_blink_reset`): visible at once after a cursor movement, hidden first while composing so that the new character can be read.

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| 0x540, 0x541, 0x542 | field id, item number, kind (0 text, 1 number) | 0xFFF15617, 0xFFF1565A |
| 0x544 / 0x548, 0x54C | text OK callback / number commit and check callbacks | 0xFFF156B8, 0xFFF16962 |
| 0x554 (70), 0x59A (70) | edit buffer, original text | 0xFFF157F5 |
| 0x5E0, 0x5E4, 0x5E5 | active buffer pointer, length, cursor | 0xFFF157F5 |
| 0x5E6, 0x5F3, 0x5F4, 0x5F6 | composing flag, key, previous key, index inside the key | 0xFFF158E9, 0xFFF15C65 |
| 0x5E7, 0x5E8, 0x5E9 | character class, state, list id | tables above |
| 0x5EA u16, 0x5EC, 0x5ED, 0x5F0 | selected candidate, page, last page, page of the selection | 0xFFF14717, 0xFFF1612A |
| 0x5F1, 0x5F2, 0x5F7, 0x5F8, 0x5F9 | key mode, previous, chosen, marked in the popup, popup open | 0xFFF16573 |
| 0x5FA-0x5FD, 0x5FE, 0x5FF | JIS digits, cursor, code valid | 0xFFF16738 |
| 0x60C, 0x616, 0x620 | number A: value, original, last valid | 0xFFF168A2 |
| 0x62A, 0x634, 0x63E | number B: value, original, last valid | 0xFFF168A2 |
| 0x648, 0x64C, 0x64D, 0x64E | active number pointer, length, cursor, changed | 0xFFF168A2 |
| 0x64F, 0x650, 0x651, 0x652 | altitude present, second value active, format, sign or hemisphere (0/1 plus/minus, 2 N, 3 S, 4 E, 5 W) | 0xFFF16AB2 |
| 0xA81B, 0xA81C, 0xAEF9 b7 | blink states | 0xFFF14568, 0xFFF14587 |
| 0xB217-0xB2D4 | editor page in the display map: type, cursor, text 70 at 0xB21E, length 0xB264, 16 key captions of 8 at 0xB265, special keys from 0xB2AD | 0xFFF14BFD |

## Interfaces

- Opened by the field functions 0xFFF2D084-0xFFF2DA00 (other part) with data from table 0xFFF85B58; closed with `sub_FFF3BF6F` (back) or `sub_FFF3C2D6` (main screen).
- Key actions come from the touch dispatcher around 0xFFF23B7A-0xFFF2426B.
- `cq_confirm_yes` and `cancel_edit_yes` are YES callbacks of message windows 0x53 and 0x0B.
- Helpers: `sub_FFF1B387` (trimmed length for Shift-JIS), `sub_FFF1B3E2` (is lead byte).

## Open questions

- `numeric_step_digit` (change a digit by dial) has no caller, so this feature is not active in this firmware.
- Resolved: in `M06_menus_and_settings.md` (menu `5E GPS-A(DV-A) SET`), `0xC3A7` is setting `0xA4` ("Data Extension", read by `dprs_course_speed` `0xFFF4F59B` and `dprs_comment` `0xFFF4F5D7`) and `0xC3A9` is setting `0xA6` ("Altitude", read by `dprs_put_altitude` `0xFFF4B2A8` and `dprs_comment`).

## Functions

- **`0xFFF14568`** `selection_blink_restart` (`sub_FFF14568`) — Sets the style bit 6 of 0xA81B from the argument, sets its bit 7 (visible) and restarts timer 0xDA47, so that a newly selected entry (memory write channel and other selections) blinks from its visible phase. Requests a redraw. [med]
- **`0xFFF14587`** `cursor_blink_reset` (`sub_FFF14587`) — Restarts the cursor blink timer. With argument 1 the cursor starts visible; with 0 it starts hidden, so that the character just typed can be read first. [high]
- **`0xFFF145AE`** `cursor_blink_reset_inverted` (`sub_FFF145AE`) — Same meaning of the argument, but starts from the other blink phase (0xAEF9 b7 = 0); used by the number editor and the JIS code entry. [high]
- **`0xFFF145D5`** `draw_mode_popup` (`sub_FFF145D5`) — Fills popup type 3 with the captions of the character modes allowed for this class (table 0xFFF9ACE9, texts 0xFFF7F15C) and marks the current one. [high]
- **`0xFFF1469E`** `cq_confirm_yes` (`sub_FFF1469E`) — YES callback of "Set CQ OK?": writes key action 4 to `*param_1`, writes CQCQCQ into the edit buffer and returns 2 to close the window. [high]
- **`0xFFF146A7`** `cancel_edit_yes` (`sub_FFF146A7`) — YES callback of "Cancel edit?": writes key action 4 to `*param_1`, leaves the editor without saving and returns 2 to close the window. [high]
- **`0xFFF146B0`** `candidate_page_count` (`sub_FFF146B0`) — Sets the last page number for the list 0x5E9 (20 entries a page); for the full symbol list also the page and column where full-width symbols start. [high]
- **`0xFFF14717`** `candidate_fill_page` (`sub_FFF14717`) — Loads the 20 candidates of the current page into 0xA81D: small kana first, then kanji for kana lists, or symbols; in the CW list it hides `*` if the message already has one or if another keyer message owns the contest number (0x541 b0 = 0). [high]
- **`0xFFF14968`** `draw_candidate_popup` (`sub_FFF14968`) — Copies the 20 candidates, the selected cell and the page arrows into the popup area of the display map (0xB43F..). [high]
- **`0xFFF14A1F`** `draw_kuten_popup` (`sub_FFF14A1F`) — Draws the JIS code popup: four digits, blinking cursor position and, for a valid code, the character in brackets as preview. [high]
- **`0xFFF14ACF`** `gps_comment_max_length` (`sub_FFF14ACF`) — Returns the number of characters of the GPS position comment that can be transmitted: 43, or 36 if Data Extension (`0xC3A7`, setting `0xA4`, course/speed) is on, and 8 less if Altitude (`0xC3A9`, setting `0xA6`) is on. [high]
- **`0xFFF14AEA`** `insert_comment_limit_mark` (`sub_FFF14AEA`) — Inserts the mark 0x15 at that column into the drawn copy of the GPS comment and corrects length and cursor. [high]
- **`0xFFF14B34`** `digit_to_glyph` (`sub_FFF14B34`) — Converts an entry digit to a display code: 0 to 0x0F (slashed zero glyph), blank to 0x04, others to ASCII. [high]
- **`0xFFF14B4E`** `draw_numeric_keypad` (`sub_FFF14B4E`) — When `param_1 == 0` or (`param_1 == 1` and `param_2 == 0`), writes `"AB12"` (or `"ab12"` when `param_1 == 1` and 0x5F8 == 6) to the mode-toggle key caption at 0xB2AD. When `param_1 == 1` and `param_2 != 0`, writes 1-9, 0 (0x0F) and CE into 0xB265.., plus the decimal point key (0x1C) at 0xB2AD only when `param_2 == 1` (formats 1-5). The sign key is written by `text_entry_draw`. [high]
- **`0xFFF14BFD`** `text_entry_draw` (`sub_FFF14BFD`) — Page renderer of the editor (screens 0x39 and 0xAC-0xD0). Builds title suffix with item number, text or formatted number with point, sign, hemisphere and unit, cursor, 16 key captions for the current mode, and the special keys (shift, dakuten, GW, CQ, `/`, CLR, mode) with their enabled states at 0xB217-0xB2D4. [high]
- **`0xFFF15617`** `text_edit_open` (`sub_FFF15617`) — Opens the text editor: field id, item, source, length, character class and OK callback. Classes 0 and 1 are replaced by 2 if Japanese is not selected. [high]
- **`0xFFF1565A`** `numeric_edit_open` (`sub_FFF1565A`) — Opens the number editor: field id, item, one or two sources, length, format, sign, check and commit callbacks. [high]
- **`0xFFF15698`** `edit_item_index` (`sub_FFF15698`) — Returns the item number 0x541 (channel, line) for the callbacks. [high]
- **`0xFFF156A1`** `toggle_gateway_g` (`sub_FFF156A1`) — GW key: switches the 8th character of the RPT call sign between `G` and blank. [high]
- **`0xFFF156B8`** `text_commit` (`sub_FFF156B8`) — OK key: calls the callback with the buffer and then goes back one screen (result 1) or to the main screen (result 2). [high]
- **`0xFFF156DF`** `edit_cancel` (`sub_FFF156DF`) — Leaves the editor by going back one screen. [high]
- **`0xFFF156E3`** `rpt_call_key` (`sub_FFF156E3`) — Key press `param_1` in the RPT call sign field: limits the length to 7 for the time of the key so that the `G` position cannot be typed, and returns the `text_key_press` beep/result code (or 1 if the cursor is on the 8th character). [high]
- **`0xFFF15713`** `rpt_call_delete` (`sub_FFF15713`) — Delete key in the RPT field: works on the first 7 characters unless the cursor stands on the 8th. [high]
- **`0xFFF15742`** `my_call_key` (`sub_FFF15742`) — Key press `param_1` in the MY call sign field: applies the key only to the 8-character call or the 4-character suffix, whichever has the cursor, and returns the `text_key_press` result code. [high]
- **`0xFFF1578B`** `my_call_delete` (`sub_FFF1578B`) — Delete key in the MY field with the same 8 + 4 split, so that the suffix does not move into the call sign. [high]
- **`0xFFF157D2`** `fill_cqcqcq` (`sub_FFF157D2`) — Writes `CQCQCQ` with blanks into the edit buffer, cursor to the start. [high]
- **`0xFFF157F5`** `text_edit_init` (`sub_FFF157F5`) — Copies the source into the 70-byte buffer (0xFF to blank for DTMF), keeps a copy of the original and resets cursor, state and key mode. [high]
- **`0xFFF15877`** `cursor_char_is_blank` (`sub_FFF15877`) — Returns 1 for a half-width space and 2 for a full-width space under the cursor, else 0; the conversion key uses it to choose the cursor phase. [high]
- **`0xFFF158B3`** `text_was_changed` (`sub_FFF158B3`) — Compares buffer and original; decides if "Cancel edit?" is asked. Always false for the DTMF direct input (field 0x1B). [high]
- **`0xFFF158E9`** `text_key_press` (`sub_FFF158E9`) — Central handler for the 12 (16) character keys. Decides between a new character, the next character of the same key, the case/voice-mark key, the space key and the letter/digit change key, depending on mode and state, and returns 0 to 2 for the kind of beep. [high]
- **`0xFFF15BB9`** `conversion_possible` (`sub_FFF15BB9`) — True if the last key was a kana key for which small forms or kanji can exist. [high]
- **`0xFFF15BD4`** `candidate_selected_length` (`sub_FFF15BD4`) — Returns the stored length (bytes + 1, 0 = empty cell) of the touched candidate cell 0xAAFB. [high]
- **`0xFFF15BE8`** `insert_candidate` (`sub_FFF15BE8`) — Puts the touched candidate into the text: replaces the typed kana (state 2) or inserts a symbol, then returns to state 0 and moves the cursor. [high]
- **`0xFFF15C3E`** `text_has_no_star` (`sub_FFF15C3E`) — True if the buffer does not contain `*` yet; the contest number mark may appear only once. [high]
- **`0xFFF15C65`** `put_multitap_char` (`sub_FFF15C65`) — Takes the character for key, mode and repeat index from the key table and inserts it, or overwrites the composing character. A full-width space at the end is stored as a half-width one if only one byte is free. Returns 0 on insert, 1 on overwrite, 2 if refused. [high]
- **`0xFFF15D3D`** `next_multitap_index` (`sub_FFF15D3D`) — Advances the index inside the character list of a key by 1 or 2 bytes and wraps at the end. [high]
- **`0xFFF15D58`** `text_cursor_right` (`sub_FFF15D58`) — Ends composing and moves the cursor right by one character (1 or 2 bytes), not past the end (with non-zero `param_1`, stops before the 8th `G` slot in RPT call sign field 0x07). Returns 0 if moved or composing ended, 1 if already at the end. [high]
- **`0xFFF15DD7`** `text_cursor_left` (`sub_FFF15DD7`) — Moves the cursor left by one character; walks from the start of the text to find Shift-JIS boundaries. Returns 0 if moved or composing ended, 1 if already at the start. [high]
- **`0xFFF15E38`** `text_cursor_to_touch` (`sub_FFF15E38`) — Sets the cursor to the touched character column `param_1` (bit 7 skips the trimmed-length clamp when non-empty); handles the cut mark, the `/` of the MY call sign, double-byte characters and the end of the text. Returns 1 if updated, 2 if `param_1` is 0xFF. [high]
- **`0xFFF15F59`** `insert_char` (`sub_FFF15F59`) — Inserts one half- or full-width character at the cursor and shifts the rest right; returns 0 on success, or 1 if the last bytes of the field are not blank. [high]
- **`0xFFF15FD6`** `overwrite_char` (`sub_FFF15FD6`) — Writes one or two bytes at the cursor without shifting. [high]
- **`0xFFF15FF2`** `text_delete_key` (`sub_FFF15FF2`) — CLR key: deletes the character under the cursor, or the one before it when the cursor is behind the text; always returns 0. [high]
- **`0xFFF1604D`** `delete_char_at_cursor` (`sub_FFF1604D`) — Removes one character, shifts the rest left and fills with blanks. [high]
- **`0xFFF160A6`** `text_backspace` (`sub_FFF160A6`) — Cursor left, then delete. [high]
- **`0xFFF160AD`** `toggle_space_width` (`sub_FFF160AD`) — Shift key on a space: changes it between full-width (0x8140) and half-width if there is room; returns 0 if toggled, 1 otherwise. [high]
- **`0xFFF1610E`** `candidate_step` (`sub_FFF1610E`) — Returns the next or previous index 0-19 in the candidate page with wrap-around for `(list_id, index, dir)`, or 0xFFFF if `list_id >= 100`. [high]
- **`0xFFF1612A`** `candidate_dial` (`sub_FFF1612A`) — Main dial in a candidate list (direction `param_1`: 1 up, 0 down): moves the selection over filled cells only and turns the page when it runs over the edge. Returns 1 if moved, 0 if the list id is invalid. [high]
- **`0xFFF161C6`** `candidate_page_step` (`sub_FFF161C6`) — Page arrows of the candidate popup. A single touch wraps from the last to the first page; with the key-repeat flag it stops at the ends. Returns 1 if the page changed. [high]
- **`0xFFF16207`** `kana_index_from_key` (`sub_FFF16207`) — Calculates and returns the byte offset in the kana table by adding the character counts of all keys before the pressed one and the repeat index (0 if mode >= 11). [high]
- **`0xFFF1623B`** `small_kana_step` (`sub_FFF1623B`) — Shift key in kana modes: replaces the kana by its next small or voiced form (hiragana entries start at index 47), and returns to the normal form after the last. Returns 0 if changed, 1 otherwise. [high]
- **`0xFFF162F9`** `half_kana_mark_toggle` (`sub_FFF162F9`) — Shift key in half-width katakana mode: exchanges the character with its small form or back; returns 1 if toggled, 2 otherwise. [high]
- **`0xFFF1632A`** `kanji_conversion_key` (`sub_FFF1632A`) — Conversion key: in hiragana mode opens the candidate list for the typed kana if it has more than one entry; in katakana mode steps through the forms directly; in letter modes changes the case; always returns 0. Referenced from the key table. [high]
- **`0xFFF16403`** `swap_to_other_case` (`sub_FFF16403`) — Replaces the composing character by the one at the same place in the partner mode (table 0xFFF9ACDD: ABC/abc, full-width pair, half kana normal/small); returns 0 on success, 1 otherwise. [high]
- **`0xFFF1647D`** `swap_back_case` (`sub_FFF1647D`) — Restores the character of the current mode; a full-width space becomes a half-width one; returns 0 on success, 1 if the index is out of range. [high]
- **`0xFFF164E3`** `open_mode_popup` (`sub_FFF164E3`) — Mode key: opens the character mode popup for classes 0-2; always returns 0. [high]
- **`0xFFF164FB`** `mode_has_no_room` (`sub_FFF164FB`) — Tells if the symbol list or the JIS entry must be disabled: returns 1 if fewer than one or two blank bytes are left at the end, 0 if possible, 2 for other modes. [high]
- **`0xFFF1653F`** `open_short_symbols` (`sub_FFF1653F`) — Symbol key of the RTTY and CW keypads: opens the short list 0x61 (RTTY, class 5) or 0x62 (CW, class 4); always returns 0. [high]
- **`0xFFF16573`** `mode_popup_select` (`sub_FFF16573`) — Applies the touched mode cell: normal modes change the keypad; mode 0x10 opens the symbol list that fits class and free space; mode 0x11 starts the JIS code entry. Returns 1 if there is no room. [high]
- **`0xFFF16628`** `mode_popup_close` (`sub_FFF16628`) — Closes the mode popup and resets the list page. [high]
- **`0xFFF16635`** `edit_text_trimmed_length` (`sub_FFF16635`) — Returns the length of the edit text without trailing blanks; limits where a touch can put the cursor. [high]
- **`0xFFF16649`** `kuten_to_sjis` (`sub_FFF16649`) — Converts a JIS row and cell to Shift-JIS in place and returns true if the code is outside the table or has no glyph in the radio. [high]
- **`0xFFF166C2`** `kuten_enter` (`sub_FFF166C2`) — ENT key of the JIS popup: moves to the next digit, and at the fourth digit inserts the character if the code is valid; returns 0 on advance or valid insert, 1 if blank, invalid or no room. [high]
- **`0xFFF1671C`** `kuten_start` (`sub_FFF1671C`) — Clears the four digits and puts the cursor on the first. [high]
- **`0xFFF16738`** `kuten_digit_key` (`sub_FFF16738`) — Stores a digit, advances the cursor and checks the code as soon as all four digits are present. [high]
- **`0xFFF167A1`** `kuten_cursor_to` (`sub_FFF167A1`) — Touch on the digits: moves the cursor to digit `param_1`, or further left to the first blank one; returns 0 if `param_1 < 4`, else 1. [high]
- **`0xFFF167D7`** `kuten_cursor_right` (`sub_FFF167D7`) — Moves the JIS digit cursor right, up to the fourth digit; returns 0 if moved, 1 otherwise. [high]
- **`0xFFF167FC`** `kuten_cursor_left` (`sub_FFF167FC`) — Moves the JIS digit cursor left, down to the first digit; returns 0 if moved, 1 if already at the first digit. [high]
- **`0xFFF16812`** `kuten_leave` (`sub_FFF16812`) — Return key of the JIS popup: back to state 0. [high]
- **`0xFFF1681D`** `kuten_enter_disabled` (`sub_FFF1681D`) — Returns 1 if the ENT key must be refused: current digit blank, or at the last digit with an invalid code. [high]
- **`0xFFF16847`** `kuten_clear_key` (`sub_FFF16847`) — CLR key: deletes from the current digit to the end, or goes one digit back first if the current one is already blank; always returns 0. [high]
- **`0xFFF16879`** `kuten_blank_from_cursor` (`sub_FFF16879`) — Fills the JIS digits from the cursor to the fourth with blanks. [high]
- **`0xFFF168A2`** `numeric_load` (`sub_FFF168A2`) — Loads value A, and for format 1 also value B, from the sources; keeps originals and last valid copies; blanks leading zeros; sets sign and the "altitude present" flag. [high]
- **`0xFFF1692D`** `numeric_edit_init` (`sub_FFF1692D`) — Stores length and format, loads the values and clears the text editor state. [high]
- **`0xFFF16962`** `numeric_commit` (`sub_FFF16962`) — OK key of the number editor. Without changes it goes back and returns 4. Otherwise it completes the digits, calls the check callback and, if accepted, the commit callback; a rejected value is replaced by the original. Returns the action byte from the check callback. [high]
- **`0xFFF16A45`** `numeric_fill_zeros` (`sub_FFF16A45`) — Right-aligns the part before the point if necessary and changes blanks behind it to zeros. [high]
- **`0xFFF16AB2`** `numeric_sign_key` (`sub_FFF16AB2`) — Sign key: toggles plus/minus for offset and altitude, N/S for latitude, E/W for longitude; returns 2 if no altitude is entered, else 1. [high]
- **`0xFFF16B2A`** `numeric_digit_key` (`sub_FFF16B2A`) — Stores digit `param_1` at the cursor and moves right; starts a new altitude if it was "none"; always returns 1. [high]
- **`0xFFF16B6C`** `numeric_switch_edge` (`sub_FFF16B6C`) — Format 1: completes and checks the edited edge, then moves to the other edge (from edge B it finishes when called by OK; from edge A also OK moves on to B). If the check fails, the edited edge gets its last valid value back and stays selected; result 1 of the check on edge A copies A to B and moves to B. Returns 0 when finished, 1 when switched, 2 if rejected. [high]
- **`0xFFF16C84`** `numeric_step_digit` (`sub_FFF16C84`) — Changes the digit under the cursor by one with wrap-around 0-9, for a dial (bug: clears text buffer 0x554 instead of number buffer 0x60C when starting from "none" altitude). No caller. [high]
- **`0xFFF16D5A`** `altitude_clear` (`sub_FFF16D5A`) — Format 8: fills the field with dashes and marks the altitude as not present. [high]
- **`0xFFF16D86`** `numeric_cursor_to_touch` (`sub_FFF16D86`) — Converts the touched character column into a digit index, taking the point and unit characters of each format into account, and moves the cursor there. [high]
- **`0xFFF16EA9`** `numeric_cursor_right` (`sub_FFF16EA9`) — Moves right; when it passes the decimal point it first aligns the digits before the point. With argument 1 (a digit was typed) all digits behind the cursor are blanked, so typing starts a new end of the number; not for latitude and longitude (formats 6 and 7), which keep them. Returns 3 if moved, 4 if blocked. [high]
- **`0xFFF16F66`** `numeric_cursor_left` (`sub_FFF16F66`) — Moves the number cursor one digit left, not below the first digit; returns 0 if moved, 1 if already at the first digit. [high]
- **`0xFFF16F90`** `numeric_point_key` (`sub_FFF16F90`) — Decimal point key: accepted only if at least one digit before the point exists; jumps to the first digit behind it via `numeric_cursor_right(1)` (returning its 3/4 result), or returns 2 if refused (4 for formats >= 6). [high]
- **`0xFFF1700E`** `numeric_has_integer_part` (`sub_FFF1700E`) — True if any digit before the point is filled (4 digits in format 3, 3 in formats 1 and 2, otherwise 2). [high]
- **`0xFFF1705B`** `numeric_align_integer_part` (`sub_FFF1705B`) — Shifts the digits before the point to the right and removes gaps between them, separately for 4, 3 and 2 digit formats (`param_1`: 0 fails if no integer digit, 1 allows blank, 2 also replaces leading blanks with 0). Returns 0 if `param_1 == 0` and no integer digit, else 1. [high]
- **`0xFFF17212`** `altitude_align` (`sub_FFF17212`) — Moves the typed altitude digits to the right end and fills the front with zeros. [high]
- **`0xFFF1727B`** `numeric_clear_changed` (`sub_FFF1727B`) — Clears the "changed" flag 0x64E. [high]
- **`0xFFF17286`** `numeric_ce_key` (`sub_FFF17286`) — CE key: restores the original number, for format 1 both edges and for format 8 also the "none" state; always returns 3. [high]
- **`0xFFF1731D`** `copy_ff_as_space` (`sub_FFF1731D`) — Copies n bytes and changes 0xFF to blank; loads DTMF memories into the text buffer. [high]
- **`0xFFF1733D`** `numeric_blank_leading_zeros` (`sub_FFF1733D`) — Replaces leading zeros by blanks for display, depending on the format; an all-zero edge of format 1 becomes completely blank and an altitude keeps its last zero. [high]
- **`0xFFF173E9`** `sjis_to_glyph` (`sub_FFF173E9`) — Searches the 103 ranges at 0xFFF88754 for a Shift-JIS code and returns the glyph index, or -1 if the radio has no such character. [high]
- **`0xFFF17430`** `candidate_count` (`sub_FFF17430`) — Returns the number of entries in list `param_1`: small kana plus kanji for readings 0-93, 41, 419, 33 or 32 for the symbol lists, or -1 if `param_1 >= 100`. [high]
- **`0xFFF1746F`** `candidate_get` (`sub_FFF1746F`) — Copies candidate n of a list to the output and returns its length in bytes (2, 1, or 0 if it does not exist). [high]
