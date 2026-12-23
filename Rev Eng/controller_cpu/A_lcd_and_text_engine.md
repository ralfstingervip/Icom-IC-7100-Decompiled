# LCD graphics and text engine

A 1-bit software renderer for the 200x128 display. Everything is drawn into one frame buffer in RAM and copied to the panel by `lcd_flush` (`A_front_panel_inputs.md`). It offers bitmap
blits, lines, rectangles, proportional Latin and half-width katakana fonts, a 12x16 Shift-JIS kanji font, scrolling text, compass and satellite pictures, and small helpers for numbers and names. It also contains the widget layer (boxes, buttons, bars, dialogs) used by every screen.

## How it works

**Frame buffer.** 0x20000008, 3200 bytes = 16 pages x 200 columns. One byte is 8 vertical pixels, bit 0 on top. Pixel (x, y) is bit `y & 7` of byte `0x20000008 + x + 200*(y >> 3)`.

**Bitmaps.** An icon record is 8 bytes: width (u8), height in pages (u8), pad (u16), data pointer (u32). `draw_icon` picks one of three blitters from `y mod 8`. Draw operation: 0 = OR, 1 = XOR, 2 = AND.

**Text pipeline.** `draw_text_in_rect` (alignment) -> `draw_text` -> per character: Shift-JIS lead byte -> `sjis_to_glyph_index`, otherwise `char_to_glyph_index` -> `font_get_glyph` -> `draw_glyph`.
A text descriptor used by the widget layer is {font u8, pointer at +4, length at +8, alignment at +9 (0 left, 1 centre, 2 right), extra at +10}; a rectangle is {x, y, w, h} as bytes.

| Font id | Glyphs | Cell | Data |
|---:|---:|---|---|
| 0 | 143 | 5x8 | 0x08045B0C |
| 1 | 206 | 6x8 | 0x0804543C |
| 2 | 206 | 2-10 x 16 | 0x08046454 |
| 3 | 143 | 2-16 x 16 (main UI font) | 0x080471DC |
| 4 | 206 | 2-16 x 16 bold | 0x08049480 |
| 5 | 143 | 8-21 x 24 | 0x0804A65C |
| 6, 7 | - | mixed: Latin/half-width from font 3 or 10 and kanji from 11 | no data of their own |
| 8, 9 | - | like 7 at double width, and double width and height | |
| 10 | 206 | 6x16 half-width | 0x08047F68 |
| 11 | 6953 | 12x16 kanji, 24 bytes each | 0x08005668-0x0802E240 |

Shift-JIS codes map to kanji glyphs through 103 ranges at 0x08004934: {first code BE16, last code BE16, first glyph LE16}. When the Japanese-font flag (display map 0x2000104D bit 7) is off, two-byte characters are replaced by glyph 0x10.

**Scrolling.** Fields too wide for their box use a slot of the array 0x20001DDC (maximum offset, "still scrolling" flag). The offset advances by a software timer (see `scroll_field_update` in the `B_` files); a partially visible first or last character is clipped by the draw routine.

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| 0x20000008 | frame buffer | every drawing function |
| 0x08005608 | font table, 12 x {pointer, glyph count u16, gap u8} | `font_get_glyph` |
| 0x080300E4, 0x0802F174 | vertical bit masks for rectangles and lines | `clear_rect`, `draw_vline` |
| 0x08030470 | sine table 0-90 degrees x 10000 | `plot_satellite` |
| 0x0802E484 | large digits 9x16 | `draw_large_digit_char` |
| 0x0802ECD0 | 18 mode icons 42x16: LSB, LSB-D, USB, USB-D, CW, CW-R, RTTY, RTTY-R, AM, AM-D, FM, FM-D, WFM, DV, DV-G, DV-A, -A, -G | rendered |
| 0x0802F5A0, 0x0802F8A0 | APRS symbol icons, primary and alternate table | rendered |
| 0x0802E72C, 0x0802EA0C | compass arrows small and large, 16 directions | rendered |
| 0x0804C474, 0x0804C498, 0x0804C6E0 | S-meter scale, meter bar segments, Po/SWR/ALC/COMP scales | rendered |

## Interfaces
- Callers: all screens (`A_screens.md` and the `B_` files). Output goes to the LCD only through `lcd_flush`.
- Reads language and bold flags from display map byte 9; no other input.

## Open questions
- The practical difference between the two identical zero-substitution functions; both are used by different callers.

## Functions
- **`0x08004130`** `blit_aligned` (`App_StartCode_08004130`) — Copies a bitmap into the frame buffer when y is a multiple of 8, so whole bytes can be combined with OR, XOR or AND. Clips at column 200 and page 16. The IDA name is misleading: it is not start-up code. [high]
- **`0x08004258`** `blit_shift_up` (`sub_8004258`) — Blitter for y mod 8 = 5..7 (when (y >> 3) + 1 < 14): places each column at page (y >> 3) + 1 in a 17-byte buffer, shifts it up by 8-n bits and combines it with OR, XOR or AND, clipped at column 200 and page 16. [high]
- **`0x080043F2`** `blit_shift_down` (`sub_80043F2`) — Blitter for y mod 8 = 1..4 (and the fallback at the bottom edge): shifts each column down by n bits, spreading it over one more page. [high]
- **`0x08004596`** `draw_icon` (`sub_8004596`) — Public bitmap call (record, x, y, operation): ignores records without data and selects the aligned, shift-up or shift-down blitter. [high]
- **`0x080045D4`** `draw_glyph` (`sub_80045D4`) — Draws one character bitmap with optional left clipping, width limit and top clipping, in normal, double-width or double-width-and-height style, either OR-ed or XOR-ed. Handles unaligned y itself. [high]
- **`0x080048B4`** `sjis_to_placeholder` (`sub_80048B4`) — When Japanese fonts are disabled, copies a string of up to 0x49 bytes replacing every 2-byte Shift-JIS character by the single code 0x10, so the layout does not break. [high]
- **`0x080048F2`** `sjis_to_glyph_index` (`sub_80048F2`) — Searches the 103 code ranges at 0x08004934 for a big-endian Shift-JIS code and returns its kanji glyph number, or 0xFFFF if the font has no such character. [high]
- **`0x08004BA0`** `draw_text` (`sub_8004BA0`) — Main string routine: (font, text, length, &x, y, xor). Resolves the mixed fonts per character, advances x by glyph width plus font gap and stops at the right edge. [high]
- **`0x08004D84`** `draw_text_double_size` (`sub_8004D84`) — Copy of `draw_text` that passes scale 2 (double width and height) for plain fonts other than 6-9 (e.g. font 1, used by `draw_aprs_symbol_double`), but leaves the x-advance multiplier at 1 (so multi-character strings advance by single width + gap and overlap) and leaves fonts 6-9 unchanged from `draw_text`. [high]
- **`0x08004F70`** `draw_kanji_char` (`sub_8004F70`) — Draws one 2-byte Shift-JIS character at the given size and advances x; used where a single symbol such as an arrow is needed. [high]
- **`0x08004FE4`** `draw_text_pair_scrolled` (`sub_8004FE4`) — Draws two strings with different fonts one after the other as a single field, applying a common scroll offset and clip width (adding +3 px to y for the second string when pairing font 4 with font 7). [high]
- **`0x080050A6`** `draw_text_scrolled` (`sub_80050A6`) — Draws a string from character offset a6 within a limited pixel width. A character cut by the right edge is drawn partially if allowed (a7). If the offset falls on the second byte of a 2-byte character, only the right half of that character is drawn first. [high]
- **`0x08005416`** `scroll_state_single` (`sub_8005416`) — Computes the scroll limit of one text for its slot in 0x20001DDC on first use, clears the slot's second byte ("still scrolling") once the remaining tail from offset-1 fits the width, and returns the offset to draw (wrapped to 0 past the end) and whether scrolling goes on. [high]
- **`0x08005496`** `scroll_state_pair` (`sub_8005496`) — The same for a field made of two strings, using their combined trimmed length and pixel width, except it does not update the slot's second flag byte and always uses `trimmed_length` (not `trimmed_length_mixed`). [high]
- **`0x08005540`** `scroll_max_offset` (`sub_8005540`) — Returns 0 if the trimmed text fits the field width, otherwise its length plus one, which is the number of scroll steps. [high]
- **`0x080055A4`** `font_get_glyph` (`sub_80055A4`) — Fills a glyph descriptor (width, height, data) and the inter-character gap for (font, index). An index beyond the font returns the width of glyph 0 with no data, i.e. a blank. [high]
- **`0x0802E240`** `char_to_digit_index` (`sub_802E240`) — Maps raw 0-9, ASCII `0`-`9`, `.`, `+`, `-`, and case-insensitive `A`-`E`, `M`, `K` to indices 0-19 of the numeric icon tables; 255 for anything else, which callers treat as a blank cell. [high]
- **`0x0802E2C4`** `weekday_string` (`sub_802E2C4`) — Copies the weekday name for 1-7 to the destination: `(Sun)` style in English, `(日)` style for the Japanese font. [high]
- **`0x0802E3E8`** `draw_large_digit_char` (`sub_802E3E8`) — Draws one of `+ - . 0-9 A B C M k` at value-passed (x, y) from the 20-entry icon table at 0x0802E484 (9x16 except 2x16 `.`; unrecognized codes pick empty entry 17) via the shared tail in `draw_letter_a_to_e`. Does not advance x. [high]
- **`0x0802E524`** `draw_compass` (`sub_802E524`) — Draws a compass at (x, y): ring in one of the heading modes, the N/E/S/W letters (only an N in the small size) and an arrow for direction 1-16 (0 = centre dot only), in small 15 px or large 57 px size. [high]
- **`0x0802E7BC`** `draw_compass_rotated` (`sub_802E7BC`) — Large (57 px) compass whose letters are rotated by the current heading (1-16), so the arrow is relative to the direction of travel; letters and arrow can be suppressed. [high]
- **`0x0802EAD4`** `draw_letter_a_to_e` (`sub_802EAD4`) — Draws a large 8x16 letter A-E, the memory bank or programmed scan group, from the icon table at 0x0802EB10. [high]
- **`0x0802EBA0`** `char_to_glyph_index` (`sub_802EBA0`) — Converts a single-byte character to a font index: printable ASCII (0x20-0x7F) from 0, control-code symbols 0x01-0x1F after it, special codes 0xF0-0xFE, and half-width katakana 0xA0-0xDF (mapped to glyph 0x3F `_` when Japanese mode is off, or 0xFF in font 3). Shows a yen sign (0x8E) for backslash in Japanese mode; returns 0xFF for unmapped bytes. [high]
- **`0x0802EC0C`** `draw_mode_icon` (`sub_802EC0C`) — Draws the operating mode icon (LSB, USB, CW, RTTY, AM, FM, WFM, DV, with -D, -G and -A variants) in its 42x15 rounded box from display map bytes 0x20001098 (bit 7 valid, bits 6:2 mode, bits 1:0 -G/-A) and 0x20001099 (bit 7 data mode); mode 0 without -G/-A draws an empty frame. [high]
- **`0x0802ED60`** `draw_mode_text` (`sub_802ED60`) — Text version of the mode indicator for list screens, taken from map byte 0x200010FF (bits 7:3 mode, bit 2 `-D` data flag), drawn in font 2 (XOR), left or right aligned. [high]
- **`0x0802EE58`** `draw_filter_shape_icon` (`sub_802EE58`) — Draws the IF filter shape symbol for map byte 0x200010F6 bits 2-1: straight trapezoid for SHARP, rounded for SOFT. [high]
- **`0x0802EEAC`** `draw_hline` (`sub_802EEAC`) — Horizontal line (x, y, length), clipped at column 200. [high]
- **`0x0802EEEC`** `draw_dashed_hline` (`sub_802EEEC`) — Horizontal dashed line with given dash and gap lengths, used for graph reference lines. [high]
- **`0x0802EF6C`** `scrollbar_thumb` (`sub_802EF6C`) — From total items, position and visible page computes the scroll bar thumb length (at least 8 pixels) and its offset within the bar length. [high]
- **`0x0802EFF2`** `clamp` (`sub_802EFF2`) — Limits the middle argument to the range given by the first and third. [high]
- **`0x0802F002`** `draw_touch_frame` (`sub_802F002`) — Draws a 2-pixel rounded frame (x, y, w, h) with four corner icons. Screens put it around the key that is being touched, together with an inverted interior. [high]
- **`0x0802F0FA`** `draw_vline` (`sub_802F0FA`) — Vertical line (x, y, length), written byte-wise with masks for the first and last page. [high]
- **`0x0802F180`** `draw_rit_offset` (`sub_802F180`) — Prints the RIT offset (sign, digits, decimal point) from six map characters at 0x2000106F in font 2 at fixed column offsets (+0, +6, +13, +15, +21, +27), replacing `0` with undotted zero 0x0F in place. [high]
- **`0x0802F270`** `draw_memory_channel_number` (`sub_802F270`) — Prints the memory channel: five-character text at 0x20001080 for call channels, otherwise a bank letter and two large digits. [high]
- **`0x0802F2E2`** `draw_memory_name` (`sub_802F2E2`) — Prints the 16-character memory name at 0x20001085 from the given x, or right-aligned to column 199 when it is wider than 141 pixels. The font follows the language flags: 3, 7 or double-width 8. [high]
- **`0x0802F358`** `draw_aprs_symbol` (`sub_802F358`) — Draws the 15 px icon for a two-character APRS symbol (table + code). Overlay characters are drawn on top of the alternate-table icon; unknown symbols show a bracket frame with the code. [high]
- **`0x0802F47E`** `draw_aprs_symbol_double` (`sub_802F47E`) — Double-size version of the APRS symbol icon, used on the symbol edit screen. [high]
- **`0x0802FBA8`** `aprs_symbol_name_ptr` (`sub_802FBA8`) — Returns the 12-byte name record (flag, English pointer, Japanese pointer) of an APRS symbol from the primary (`/`) or alternate table. [high]
- **`0x0802FBE8`** `fill_rect` (`sub_802FBE8`) — Fills a rectangle by OR (a5 = 0) or inverts it by XOR (a5 = 1). The XOR form is how selected and touched items are highlighted. [high]
- **`0x0802FC9C`** `draw_text_undotted_zero` (`sub_802FC9C`) — Draws up to 5 characters in font 3 at (x, y), with every `0` replaced by the undotted zero 0x0F; nothing is blanked. Its two callers use it for the arrow glyphs 0x1D and 0x1E of the scroll keys. [high]
- **`0x0802FCD8`** `draw_text_centered` (`sub_802FCD8`) — Measures a string and draws it centred on the 200-pixel line at height y. [high]
- **`0x0802FD28`** `trimmed_length` (`sub_802FD28`) — Length of a fixed-size text field without trailing blanks (0x20, and the 2-byte Shift-JIS space 0x8140 when the Japanese-font flag is on); zero bytes are not trimmed. Called before nearly every text draw. [high]
- **`0x0802FD88`** `text_width` (`sub_802FD88`) — Shorthand for `text_measure` starting at the first character. [high]
- **`0x0802FD98`** `text_measure` (`sub_802FD98`) — Returns the pixel width of a string in any font, starting at character a4. The width is always that of the whole rest of the string; if a6 is given, it also receives the number of bytes (skipped ones included) that fit in a5 pixels, without splitting a 2-byte character. This drives wrapping and scrolling. [high]
- **`0x0802FFD2`** `draw_text_right_aligned` (`sub_802FFD2`) — Draws a string so that it ends at the given x position. [high]
- **`0x0803002E`** `blank_zero_digits` (`sub_803002E`) — Replaces character `0` by code 0x0F in a digit buffer of length a2. Code 0x0F is the alternative zero glyph used in clock and numeric fields. [high]
- **`0x08030046`** `blank_zero_digits_2` (`sub_8030046`) — Second, byte-identical copy of the `0` to 0x0F replacement; this one is called by the clock widget. [high]
- **`0x0803005E`** `clear_rect` (`sub_803005E`) — Clears a rectangle of the frame buffer to white with page-aligned masks. [high]
- **`0x08030124`** `draw_gps_satellite` (`sub_8030124`) — Draws one satellite marker at (x, y) using the status byte set by the Main CPU (`sub_FFF498AF`): type 1 a 7x7 open circle with cleared interior (in view from GSV, not in the GSA fix list), type 2 a black two-digit satellite number with a cleared 1-pixel white halo (used in the GSA fix with SNR <= 37 dB), and type 3 a solid 13x9 inverted box with a white two-digit number (used in the GSA fix with SNR > 37 dB). [high]
- **`0x08030348`** `draw_gps_sky_view` (`sub_8030348`) — Draws the 101x104 polar grid and up to 36 satellites from 5-byte records in the display map (0x20001158-0x2000120B), in three passes so that the solid type 3 markers end up on top. [high]
- **`0x080303B0`** `plot_satellite` (`sub_80303B0`) — Converts elevation and azimuth to screen position: radius 46*(90-elevation)/90 and the 0-90 degree sine table, then draws the marker. [high]
- **`0x08030528`** `trimmed_length_mixed` (`sub_8030528`) — Trimmed length for the mixed font 6, treating 2-byte blanks accordingly. [high]
- **`0x08030588`** `string_is_blank` (`sub_8030588`) — Returns 1 if every character of a field is a blank (0x20 or the Shift-JIS space 0x8140) or the optional padding character a3; zero bytes do not count as blank. Returns 0 for a null pointer. Its only caller (text entry touch) passes 0x15 as padding. [high]
- **`0x08030650`** `is_sjis_lead` (`sub_8030650`) — Tests whether a byte starts a 2-byte Shift-JIS character (0x81-0x9F or 0xE0-0xEF). [high]
- **`0x08030664`** `sjis_char_class` (`sub_8030664`) — Classifies a byte: 1 = Shift-JIS lead byte, 2 = half-width katakana (0xA1-0xDF), 0 = other. [high]
- **`0x08030754`** `interp_table` (`sub_8030754`) — Linear interpolation of x in a small table of 16-bit points with selectable extrapolation at each end, saturated to 0-65535. Used for touch coordinates and the contrast curve. [high]
- **`0x0803A2E0`** `draw_edit_string_with_cursor` (`sub_803A2E0`) — Draws the text being edited with an underline or block cursor (style in map byte 0x2000106E) at the cursor index, handling 2-byte characters. Stores each character and its width at 0x20001C00 so a touch can be mapped back to a character. [high]
- **`0x0803A48C`** `draw_box` (`sub_803A48C`) — General panel (rectangle, style bits). Low two bits = 1: keep the background, and with bit 2 (4) invert the area; any other value: clear the area first. Bit 5 (0x20) = apply border: with 8 and low bits 1 a filled button, with 4 and 2 a thin one-pixel outline, with 4 alone none, otherwise a rounded two-pixel border with corner icons. Styles 37, 38, 41 and 42 are the common ones: bar fill, plain frame, pressed button, button. [high]
- **`0x0803A5D4`** `draw_text_in_rect` (`sub_803A5D4`) — Draws a text descriptor inside a rectangle with left, centre or right alignment, optionally inverted. The standard label call of all screens. [high]
- **`0x0803A65E`** `draw_text_in_rect_scrolled` (`sub_803A65E`) — Label call for long names: clips to the rectangle and starts at the scroll offset supplied by the scroll manager. [high]
- **`0x0803A6F0`** `draw_text_pair_in_rect` (`sub_803A6F0`) — Draws two descriptors (for example a name and a second name in brackets) as one scrolling field inside a rectangle. [high]
- **`0x0803A74A`** `draw_icon_in_rect` (`sub_803A74A`) — Draws an icon through a pointer to its record at the rectangle's top-left corner. [high]
- **`0x0803A76A`** `draw_wrapped_text` (`sub_803A76A`) — Draws text over up to a3 lines, breaking when the next character no longer fits the width; a4 is the extra line spacing. Breaks anywhere, not only at blanks. [high]
- **`0x0803A7F6`** `draw_bar_gauge` (`sub_803A7F6`) — Draws a framed bar and fills it over length a3, limited to the size minus 2. Direction a2: 0 = from the left (the only value used by the callers), 1 = from the top. For 2 (x - a3) and 3 (y - height) the computed fill lies outside the frame, so the right and bottom variants do not work and are unused. [high]
- **`0x0803A884`** `draw_scrollbar` (`sub_803A884`) — Draws a horizontal or vertical scroll bar: outline plus a thumb from `scrollbar_thumb`. [high]
- **`0x0803A8E2`** `draw_panel_tab_title` (`sub_803A8E2`) — Draws the title tab of a lower panel, always inverted text: style 1 sizes the tab to the text (up to 20 characters) and adds two end-cap icons, style 3 uses a fixed tab icon 23 px wide with the text in a 20 px field. [high]
- **`0x0803A99A`** `draw_rect_outline` (`sub_803A99A`) — One-pixel rectangle from two horizontal and two vertical lines; its last instructions are shared by other frame routines. [high]
- **`0x0803A9DA`** `draw_button_border` (`sub_803A9DA`) — Draws the two-pixel straight edges of a rounded button, leaving 4 px at each corner for the corner icons. [high]
- **`0x0803AA9A`** `draw_button` (`sub_803AA9A`) — Draws a button: box of the given style, then either a vertically centred label (horizontal alignment from its descriptor) or, only if no label is given, an icon at an offset. The content is inverted when style bit 0 is set, as in the pressed style 41. [high]
- **`0x0803AB20`** `draw_dialog_edges` (`sub_803AB20`) — Draws the straight edges of a dialog frame, with a second line on the right and bottom as a shadow. [high]
- **`0x0803ABC8`** `draw_dialog_frame` (`sub_803ABC8`) — Clears a rectangle of at least 11x11 pixels, draws four 5 px corner icons (two styles) and the shadowed edges. [high]
- **`0x0803AC5C`** `draw_dialog_frame_checked` (`sub_803AC5C`) — Calls `draw_dialog_frame` only if the rectangle pointer is valid and the style is 0 or 1. [high]
- **`0x0803C078`** `draw_icon_at` (`sub_803C078`) — Convenience call: builds a rectangle from x and y and draws an icon record with the given operation. [high]
- **`0x0803C09A`** `draw_text_button_at` (`sub_803C09A`) — Convenience call: a style 42 button at (x, y, w, h) with a centred font 3 label. [high]
- **`0x0803C0DE`** `draw_icon_button_at` (`sub_803C0DE`) — Convenience call: a style 42 button at (x, y, w, h) with an icon at offset (dx, dy); used for return, up, down, plus and minus keys. [high]
