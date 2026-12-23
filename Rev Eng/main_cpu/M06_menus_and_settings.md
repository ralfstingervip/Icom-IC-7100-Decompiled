# Menus and settings

Everything behind the SET, MENU and QUICK editing pages: the menu tree, list scrolling, the 260-entry setting table with defaults and limits, and the editors for text, numbers, positions, dates, band edges, check boxes and APRS symbols.
The pages themselves are drawn by `sub_FFF2E6C3` and `sub_FFF2F4CF` (next part) from the state kept here. Names in the tables come from the controller firmware, which holds the menu texts (setting names at 0x080559A4, 32 bytes per entry, page titles at 0x0805B75C, 20 bytes per entry); the Main CPU sends only numbers.

## How it works

### Menu tree

Each screen from 0x25 up has a 24-byte definition at 0xFFF86248; its byte +6 is a **menu number** (0xFF = none, kept in 0x36AD). The menu table 0xFFF855F4 has 12 bytes per menu: entry count, pointer to entries, scroll flags (bit 7 = the cursor wraps, bit 6 = page scrolling wraps). An entry is 3 bytes, `{type, number16}`:

| Type | Meaning |
|---|---|
| 1 | open screen *number* |
| 2 | open setting *number* on screen 0x26 (number goes to 0x341E) |
| 3 | run action *number*: table 0xFFF7FAEC, 12 bytes each `{function, "is it blocked now" check, touch layout}` |

`menu_list_build` copies the visible entries to the row buffer 0xAF8A (3 bytes per row, 152 rows). Static menus are copied whole, without rows that do not apply (region, SD card or GPS state). Dynamic lists (files, call signs, repeaters, GPS memories, band edges) keep only one window of 4 rows, and the list owner fills the texts.

```mermaid
flowchart LR
 S["screen C0D9"] --> D["definition FFF86248 +6"] --> M["menu 36AD, table FFF855F4"] --> R["rows AF8A"]
 R -->|type 1| S
 R -->|type 2| I["setting 341E, screen 26"] --> T["setting table FFF81D1C"] --> V["value in C2B3-C433"] --> C["apply callback"]
 R -->|type 3| A["action table FFF7FAEC"]
```

List state: 0x3420 cursor, 0x3422 first visible row (multiple of 4), 0x3424 last row, 0x3426 number of rows, 0x3428/0x342A cursor and last row for dynamic lists. The last position of every menu is saved in 0xC4B8, and the entry itself in 0xC65C, so that the cursor finds its item again when hidden rows change.

### Setting table 0xFFF81D1C (32 bytes per setting, 0x104 settings)

| Offset | Meaning |
|---|---|
| +0x00 | RAM address of the value |
| +0x04 | size in bytes (1, 2, 4, 0 = no direct value) |
| +0x08 | default (value, or pointer for other sizes) |
| +0x0C, +0x10 | minimum, maximum |
| +0x14 | callback that applies the new value to the radio |
| +0x18, +0x19 | number of fields on the page, index of this field |
| +0x1A | editor type: 7, 8, 9, 0x10 option list; 0x0A-0x0D, 0x11 value editors; 0x0E check boxes for modes; 0x0F check boxes for GPS sentences |
| +0x1B-0x1D | layout data for the page renderer |

An option list writes the value and calls the callback at once. Value editors change the value with the dial. Date, time and the APRS symbol characters are edited in a copy at 0xB152 and stored only with the SET key.

### Text and number editors

Screens 0xC1-0xCF and 0x39 use the character editor of the FFF14xxx-FFF16xxx part. The edit record table 0xFFF85B58 (36 bytes each) tells what is edited: +0 destination, +4 length, +5 default type, +8 work buffer, +0x0C editor caption, +0x0D character set or field type, +0x10 open function, +0x14 commit text, +0x18 check numbers, +0x1C commit numbers, +0x20 callback after a change. Table 0xFFF8C9DA (18 entries of 6 bytes) links list screen, editor screen and record.

| Record | Editor screen | Edited data | Default type |
|---|---|---|---|
| 1 | C7 User Band Edge | 0xC1C0, two 9-digit frequencies | - |
| 2 | C5 DUP Offset | 0xD5CB, 5 digits, 100 Hz steps | 3 region offset |
| 3 | C6 SPLIT Offset | 0xC2C2, signed kHz, +-9999 | 5 zero |
| 4 | CB MEMORY NAME | 0xD596, 16 characters | - |
| 5 | CC KEYER MEMORY | 0xBE1B, 70 characters x 4 | - |
| 6 | CD RTTY MEMORY | 0xD18E, 70 characters x 8 | - |
| 7 | 39 VOICE TX RECORD | names at 0x17A9, 16 characters x 4 | - |
| 8 | CE DTMF MEMORY | 0xBF37, 24 digits x 16 | - |
| 9 | CF DTMF DIRECT INPUT | 0xC0B7, 24 digits | - |
| 0x0A | D0 FILE NAME | 0x11C59, 15 characters | - |
| 0x0B-0x0D | C8, C9, CA LATITUDE, LONGITUDE, ALTITUDE | 0xAF7C, 0xAF80, 0xAF84 | - |
| 0x0E | C2 GPS Message | 0xC35B, 20 characters | 1 blanks |
| 0x0F | C3 Unproto Address | 0xC36F, 56 characters | 2 `API710,DSTAR*` |
| 0x10 | C4 Comment | 0xC3B4, 43 characters | 1 blanks |

Return codes of the commit functions: the byte written through the second pointer is a beep number (4 = accepted, 2 = error).

### Default key

The unnamed code at 0xFFF2E4FA (reached from the quick menu, `sub_FFF38DB3`) resets the selected row: a setting through `setting_load_default` for all fields of its page, a text through `edit_target_load_default`.

### Static menus

Numbers without a word are settings from the next table. Menus 0x37-0x63 are the lists of DTMF, SWR, RTTY, SD card, GPS, D-STAR and repeater screens and are described with their owners.

| Menu | Screen | Entries |
|---|---|---|
| 00 | 25 SET | screen 32 VOICE MEMO, screen 83 CALL SIGN, screen 8B RX HISTORY, screen A5 DV MEMORY, screen A0 MY STATION, screen 3D DV SET, screen 58 GPS, screen 3E SPEECH, screen 3F QSO/RX LOG, screen 41 FUNCTION, screen 46 TONE CONTROL, screen 54 CONNECTORS, screen 5F DISPLAY, screen 60 TIME SET, screen 71 SD CARD, screen 62 OTHERS |
| 01 | 27 SCAN SET | C3, C4, C5, C6, C2 |
| 02 | 28 VOICE TX SET | C7, C8 |
| 03 | 29 MEMORY LIST | action 00 |
| 04 | 2A KEYER MEMORY | screen 2B KEYER MEMORY |
| 05 | 2C KEYER 001 | C9, CA, CB |
| 06 | 2D KEYER SET | CC, CD, CE, CF, D0, D1, D2, D3 |
| 07 | 2E RTTY MEMORY | screen 2F RTTY MEMORY |
| 08 | 30 RTTY SET | DC, DD, DE, DF |
| 09 | 31 RTTY DECODE SET | D4, D5, D6 |
| 0A | 32 VOICE MEMO | screen 33 QSO RECORDER, action 17 |
| 0B | 33 QSO RECORDER | action 10, action 13, screen 3A RECORDER SET, screen 3B PLAYER SET |
| 0C | 3A RECORDER SET | B1, B2, B3, B4 |
| 0D | 3B PLAYER SET | B5 |
| 0E | 3D DV SET | 90, 85, 86, 87, 88, 89, 8A, 8B, 8C, 8D, 8E, 8F |
| 0F | 3E SPEECH | B6, B7, B8, B9, BA, BB, BC, BD |
| 10 | 3F QSO/RX LOG | BE, BF, screen 40 CSV FORMAT |
| 11 | 40 CSV FORMAT | C0, C1 |
| 12 | 41 FUNCTION | 00, 01, 02, 03, 04, 05, screen 6C User Band Edge, 06, screen 42 TX DELAY, 0C, 0D, screen 43 SPLIT/DUP, screen 44 TUNER, 17, 18, 19, 1A, 1B, 1C, 1D, 1E, 1F, 20, 21, 22, 23, screen 45 RC MIC, 2D, 2E |
| 13 | 42 TX DELAY | 07, 08, 09, 0A, 0B |
| 14 | 43 SPLIT/DUP | 0E, screen C6 SPLIT Offset, 0F, screen C5 DUP Offset, 10, 11, 12 |
| 15 | 44 TUNER | 13, 14, 16 |
| 16 | 45 RC MIC | 24, 25, 26 |
| 17 | 46 TONE CONTROL | screen 47 RX, screen 4F TX |
| 18 | 47 RX | screen 48 SSB, screen 49 AM, screen 4A FM, screen 4B DV, screen 4C WFM, screen 4D CW, screen 4E RTTY |
| 19 | 48 SSB | 2F, 31, 32 |
| 1A | 49 AM | 33, 35, 36 |
| 1B | 4A FM | 37, 39, 3A |
| 1C | 4B DV | 3B, 3D, 3E |
| 1D | 4C WFM | 3F, 40 |
| 1E | 4D CW | 41 |
| 1F | 4E RTTY | 43 |
| 20 | 4F TX | screen 50 SSB, screen 51 AM, screen 52 FM, screen 53 DV |
| 21 | 50 SSB | 45, 46, 4D, 4F, 51 |
| 22 | 51 AM | 47, 48 |
| 23 | 52 FM | 49, 4A |
| 24 | 53 DV | 4B, 4C |
| 25 | 54 CONNECTORS | 57, 58, 59, 5A, 5B, 5C, 5D, 5E, 5F, screen 55 EXTERNAL KEYPAD, screen 56 CI-V, screen 57 USB2/DATA1 FUNCTION, 53, 69 |
| 26 | 55 EXTERNAL KEYPAD | 54, 55, 56 |
| 27 | 56 CI-V | 60, 61, 62, 63 |
| 28 | 57 USB2/DATA1 FUNCTION | 64, 65, 66, 67, 68 |
| 29 | 58 GPS | screen 59 GPS SET, screen 79 GPS INFORMATION, screen 77 GPS POSITION, screen 7A GPS MEMORY, screen 5A GPS ALARM, 91, 92 |
| 2A | 59 GPS SET | 93, 94, screen AA MANUAL POSITION, 95, 96, 97, 98 |
| 2B | 5A GPS ALARM | screen 5B ALARM SELECT, 99, 9B |
| 2C | 5B ALARM SELECT | action 3A, action 3B, screen 7F GROUP, screen 80 MEMORY |
| 2D | 5C GPS LOGGER | 9C, 9D |
| 2E | 5D GPS(DV-G) SET | 9E, screen 6E GPS Message |
| 2F | 5E GPS-A(DV-A) SET | screen 6F Unproto Address, A4, A5, A6, screen 6D GPS-A Symbol, B0, screen 70 Comment |
| 30 | 5F DISPLAY | 6A, 6B, 6C, 6D, 6E, 6F, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 7A |
| 31 | 60 TIME SET | screen 61 DATE/TIME, 80, 81, 82, 83 |
| 32 | 61 DATE/TIME | 7B, 7E |
| 33 | 62 OTHERS | screen 63 INFORMATION, screen 65 CLONE, action 3F, screen 66 RESET |
| 34 | 63 INFORMATION | screen 64 VERSION |
| 35 | 65 CLONE | action 3D, action 3E |
| 36 | 66 RESET | action 40, action 41 |

### Settings

| No. | Name | Value at | Size | Default | Range | Page (screen) |
|---|---|---|---|---|---|---|
| 00 | Monitor | 0xC2B3 | 1 | 0 | 0..1 | 41 FUNCTION |
| 01 | Monitor Level | 0xC2B4 | 1 | 128 | 0..255 | 41 FUNCTION |
| 02 | Beep Level | 0xC2B5 | 1 | 128 | 0..255 | 41 FUNCTION |
| 03 | Beep Level Limit | 0xC2B6 | 1 | 1 | 0..1 | 41 FUNCTION |
| 04 | Beep (Confirmation) | 0xC2B7 | 1 | 1 | 0..1 | 41 FUNCTION |
| 05 | Band Edge Beep | 0xC2B8 | 1 | 1 | 0..3 | 41 FUNCTION |
| 06 | RF/SQL Control | 0xC2B9 | 1 | 2 | 0..2 | 41 FUNCTION |
| 07 | TX Delay (HF) | 0xC2BA | 1 | 0 | 0..5 | 42 TX DELAY |
| 08 | TX Delay (50M) | 0xC2BB | 1 | 0 | 0..5 | 42 TX DELAY |
| 09 | TX Delay (70M) | 0xC2BC | 1 | 0 | 0..5 | 42 TX DELAY |
| 0A | TX Delay (144M) | 0xC2BD | 1 | 0 | 0..5 | 42 TX DELAY |
| 0B | TX Delay (430M) | 0xC2BE | 1 | 0 | 0..5 | 42 TX DELAY |
| 0C | Time-Out Timer | 0xC2BF | 1 | 0 | 0..5 | 41 FUNCTION |
| 0D | PTT Lock | 0xC2C0 | 1 | 0 | 0..1 | 41 FUNCTION |
| 0E | Quick SPLIT | 0xC2C1 | 1 | 1 | 0..1 | 43 SPLIT/DUP |
| 0F | SPLIT LOCK | 0xC2C4 | 1 | 0 | 0..1 | 43 SPLIT/DUP |
| 10 | One Touch Repeater | 0xC2C5 | 1 | 0 | 0..1 | 43 SPLIT/DUP |
| 11 | Auto Repeater | 0xC2C6 | 1 | 1 | 0..2 | 43 SPLIT/DUP |
| 12 | Auto Repeater | 0xC2C6 | 1 | 1 | 0..2 | 43 SPLIT/DUP |
| 13 | Tuner (Auto Start) | 0xC2C7 | 1 | 0 | 0..1 | 44 TUNER |
| 14 | Tuner (PTT Start) | 0xC2C8 | 1 | 0 | 0..1 | 44 TUNER |
| 15 | Tuner Preset Memory Clear | 0xC2C9 | 1 | 0 | 0..2 | - |
| 16 | [TUNER] Switch | 0xC2CA | 1 | 1 | 0..1 | 44 TUNER |
| 17 | [SPEECH/LOCK] Switch | 0xC2CB | 1 | 0 | 0..1 | 41 FUNCTION |
| 18 | Lock Function | 0xC2CC | 1 | 0 | 0..1 | 41 FUNCTION |
| 19 | Memopad Numbers | 0xC2CD | 1 | 0 | 0..1 | 41 FUNCTION |
| 1A | MAIN DIAL Auto TS | 0xC2CE | 1 | 2 | 0..2 | 41 FUNCTION |
| 1B | MIC Up/Down Speed | 0xC2CF | 1 | 1 | 0..1 | 41 FUNCTION |
| 1C | [NOTCH] Switch (SSB) | 0xC2D0 | 1 | 2 | 0..2 | 41 FUNCTION |
| 1D | [NOTCH] Switch (AM) | 0xC2D1 | 1 | 2 | 0..2 | 41 FUNCTION |
| 1E | SSB/CW Sync Tuning | 0xC2D2 | 1 | 0 | 0..1 | 41 FUNCTION |
| 1F | CW Normal Side | 0xC2D3 | 1 | 0 | 0..1 | 41 FUNCTION |
| 20 | VOICE 1st Menu | 0xC2D4 | 1 | 1 | 0..1 | 41 FUNCTION |
| 21 | KEYER 1st Menu | 0xC2D5 | 1 | 1 | 0..1 | 41 FUNCTION |
| 22 | Speaker Out | 0xC2D6 | 1 | 1 | 0..1 | 41 FUNCTION |
| 23 | MIC AF Out | 0xC2D7 | 1 | 0 | 0..1 | 41 FUNCTION |
| 24 | RC MIC [F-1] | 0xC2D8 | 1 | 12 | 0..22 | 45 RC MIC |
| 25 | RC MIC [F-2] | 0xC2D9 | 1 | 13 | 0..22 | 45 RC MIC |
| 26 | Mode Select [field 1 of 7] | 0xC2DA | 1 | 1 | 0..1 | 45 RC MIC |
| 27 | Mode Select [field 2 of 7] | 0xC2DB | 1 | 1 | 0..1 | 45 RC MIC |
| 28 | Mode Select [field 3 of 7] | 0xC2DC | 1 | 1 | 0..1 | 45 RC MIC |
| 29 | Mode Select [field 4 of 7] | 0xC2DD | 1 | 1 | 0..1 | 45 RC MIC |
| 2A | Mode Select [field 5 of 7] | 0xC2DE | 1 | 1 | 0..1 | 45 RC MIC |
| 2B | Mode Select [field 6 of 7] | 0xC2DF | 1 | 1 | 0..1 | 45 RC MIC |
| 2C | Mode Select [field 7 of 7] | 0xC2E0 | 1 | 1 | 0..1 | 45 RC MIC |
| 2D | P-OFF (With No Controller) | 0xC431 | 1 | 1 | 0..1 | 41 FUNCTION |
| 2E | REF Adjust | 0xC2E6 | 1 | 128 | 0..255 | 41 FUNCTION |
| 2F | SSB RX HPF/LPF [field 1 of 2] | 0xC2E7 | 1 | 0 | 0..20 | 48 SSB |
| 30 | SSB RX HPF/LPF [field 2 of 2] | 0xC2EE | 1 | 25 | 5..25 | 48 SSB |
| 31 | SSB RX Bass | 0xC2F5 | 1 | 5 | 0..10 | 48 SSB |
| 32 | SSB RX Treble | 0xC2FA | 1 | 5 | 0..10 | 48 SSB |
| 33 | AM RX HPF/LPF [field 1 of 2] | 0xC2E8 | 1 | 0 | 0..20 | 49 AM |
| 34 | AM RX HPF/LPF [field 2 of 2] | 0xC2EF | 1 | 25 | 5..25 | 49 AM |
| 35 | AM RX Bass | 0xC2F6 | 1 | 5 | 0..10 | 49 AM |
| 36 | AM RX Treble | 0xC2FB | 1 | 5 | 0..10 | 49 AM |
| 37 | FM RX HPF/LPF [field 1 of 2] | 0xC2E9 | 1 | 0 | 0..20 | 4A FM |
| 38 | FM RX HPF/LPF [field 2 of 2] | 0xC2F0 | 1 | 25 | 5..25 | 4A FM |
| 39 | FM RX Bass | 0xC2F7 | 1 | 5 | 0..10 | 4A FM |
| 3A | FM RX Treble | 0xC2FC | 1 | 5 | 0..10 | 4A FM |
| 3B | DV RX HPF/LPF [field 1 of 2] | 0xC2EB | 1 | 0 | 0..20 | 4B DV |
| 3C | DV RX HPF/LPF [field 2 of 2] | 0xC2F2 | 1 | 25 | 5..25 | 4B DV |
| 3D | DV RX Bass | 0xC2F9 | 1 | 5 | 0..10 | 4B DV |
| 3E | DV RX Treble | 0xC2FE | 1 | 5 | 0..10 | 4B DV |
| 3F | WFM RX Bass | 0xC2F8 | 1 | 5 | 0..10 | 4C WFM |
| 40 | WFM RX Treble | 0xC2FD | 1 | 5 | 0..10 | 4C WFM |
| 41 | CW RX HPF/LPF [field 1 of 2] | 0xC2EC | 1 | 0 | 0..20 | 4D CW |
| 42 | CW RX HPF/LPF [field 2 of 2] | 0xC2F3 | 1 | 25 | 5..25 | 4D CW |
| 43 | RTTY RX HPF/LPF [field 1 of 2] | 0xC2ED | 1 | 0 | 0..20 | 4E RTTY |
| 44 | RTTY RX HPF/LPF [field 2 of 2] | 0xC2F4 | 1 | 25 | 5..25 | 4E RTTY |
| 45 | SSB TX Bass | 0xC2FF | 1 | 5 | 0..10 | 50 SSB |
| 46 | SSB TX Treble | 0xC304 | 1 | 5 | 0..10 | 50 SSB |
| 47 | AM TX Bass | 0xC300 | 1 | 5 | 0..10 | 51 AM |
| 48 | AM TX Treble | 0xC305 | 1 | 5 | 0..10 | 51 AM |
| 49 | FM TX Bass | 0xC301 | 1 | 5 | 0..10 | 52 FM |
| 4A | FM TX Treble | 0xC306 | 1 | 5 | 0..10 | 52 FM |
| 4B | DV TX Bass | 0xC303 | 1 | 5 | 0..10 | 53 DV |
| 4C | DV TX Treble | 0xC308 | 1 | 5 | 0..10 | 53 DV |
| 4D | SSB TBW (WIDE) [field 1 of 2] | 0xC309 | 1 | 0 | 0..3 | 50 SSB |
| 4E | SSB TBW (WIDE) [field 2 of 2] | 0xC30A | 1 | 3 | 0..3 | 50 SSB |
| 4F | SSB TBW (MID) [field 1 of 2] | 0xC30B | 1 | 2 | 0..3 | 50 SSB |
| 50 | SSB TBW (MID) [field 2 of 2] | 0xC30C | 1 | 1 | 0..3 | 50 SSB |
| 51 | SSB TBW (NAR) [field 1 of 2] | 0xC30D | 1 | 3 | 0..3 | 50 SSB |
| 52 | SSB TBW (NAR) [field 2 of 2] | 0xC30E | 1 | 0 | 0..3 | 50 SSB |
| 53 | VSEND Select | 0xC30F | 1 | 2 | 0..2 | 54 CONNECTORS |
| 54 | External Keypad (VOICE) | 0xC310 | 1 | 0 | 0..1 | 55 EXTERNAL KEYPAD |
| 55 | External Keypad (KEYER) | 0xC311 | 1 | 0 | 0..1 | 55 EXTERNAL KEYPAD |
| 56 | External Keypad (RTTY) | 0xC312 | 1 | 0 | 0..1 | 55 EXTERNAL KEYPAD |
| 57 | USB Audio SQL | 0xC313 | 1 | 0 | 0..1 | 54 CONNECTORS |
| 58 | ACC/USB Output Select | 0xC314 | 1 | 0 | 0..1 | 54 CONNECTORS |
| 59 | ACC/USB AF Level | 0xC315 | 1 | 128 | 0..255 | 54 CONNECTORS |
| 5A | ACC/USB IF Level | 0xC316 | 1 | 128 | 0..255 | 54 CONNECTORS |
| 5B | ACC MOD Level | 0xC317 | 1 | 128 | 0..255 | 54 CONNECTORS |
| 5C | DATA MOD Level | 0xC318 | 1 | 128 | 0..255 | 54 CONNECTORS |
| 5D | USB MOD Level | 0xC319 | 1 | 128 | 0..255 | 54 CONNECTORS |
| 5E | DATA OFF MOD | 0xC31A | 1 | 2 | 0..3 | 54 CONNECTORS |
| 5F | DATA MOD | 0xC31B | 1 | 1 | 0..3 | 54 CONNECTORS |
| 60 | CI-V Baud Rate | 0xC31C | 1 | 5 | 0..5 | 56 CI-V |
| 61 | CI-V Address | 0xC31D | 1 | 136 | 1..223 | 56 CI-V |
| 62 | CI-V Transceive | 0xC31E | 1 | 1 | 0..1 | 56 CI-V |
| 63 | CI-V Output (for ANT) | 0xC432 | 1 | 0 | 0..1 | 56 CI-V |
| 64 | USB2 Function | 0xC320 | 1 | 0 | 0..2 | 57 USB2/DATA1 FUNCTION |
| 65 | DATA1 Function | 0xC321 | 1 | 3 | 0..3 | 57 USB2/DATA1 FUNCTION |
| 66 | GPS Out | 0xC322 | 1 | 0 | 0..1 | 57 USB2/DATA1 FUNCTION |
| 67 | DV Data/GPS Out Baud | 0xC323 | 1 | 0 | 0..1 | 57 USB2/DATA1 FUNCTION |
| 68 | RTTY Decode Baud | 0xC324 | 1 | 3 | 0..4 | 57 USB2/DATA1 FUNCTION |
| 69 | 9600bps Mode | 0xC325 | 1 | 0 | 0..1 | 54 CONNECTORS |
| 6A | LCD Contrast | 0xC326 | 1 | 128 | 0..255 | 5F DISPLAY |
| 6B | LCD Backlight | 0xC327 | 1 | 128 | 0..255 | 5F DISPLAY |
| 6C | Key Backlight | 0xC328 | 1 | 128 | 0..255 | 5F DISPLAY |
| 6D | Meter Peak Hold | 0xC329 | 1 | 1 | 0..1 | 5F DISPLAY |
| 6E | BW Popup (PBT) | 0xC32A | 1 | 1 | 0..1 | 5F DISPLAY |
| 6F | BW Popup (FIL) | 0xC32B | 1 | 1 | 0..1 | 5F DISPLAY |
| 70 | RX Call Sign Display | 0xC32C | 1 | 1 | 0..2 | 5F DISPLAY |
| 71 | RX Message Display | 0xC32D | 1 | 1 | 0..1 | 5F DISPLAY |
| 72 | Reply Position Display | 0xC32E | 1 | 1 | 0..1 | 5F DISPLAY |
| 73 | TX Call Sign Display | 0xC32F | 1 | 1 | 0..2 | 5F DISPLAY |
| 74 | Scroll Speed | 0xC330 | 1 | 1 | 0..1 | 5F DISPLAY |
| 75 | VOICE TX Name Display | 0xC331 | 1 | 1 | 0..1 | 5F DISPLAY |
| 76 | KEYER Memory Display | 0xC332 | 1 | 1 | 0..1 | 5F DISPLAY |
| 77 | Opening Message | 0xC333 | 1 | 1 | 0..1 | 5F DISPLAY |
| 78 | Power ON Check | 0xC334 | 1 | 1 | 0..1 | 5F DISPLAY |
| 79 | Display Language | 0xC335 | 1 | 0 | 0..1 | 5F DISPLAY |
| 7A | System Language | 0xC336 | 1 | 0 | 0..1 | 5F DISPLAY |
| 7B | DATE [field 1 of 3] | - | 0 | edit copy | - | 61 DATE/TIME |
| 7C | DATE [field 2 of 3] | - | 0 | edit copy | - | 61 DATE/TIME |
| 7D | DATE [field 3 of 3] | - | 0 | edit copy | - | 61 DATE/TIME |
| 7E | TIME [field 1 of 2] | - | 0 | edit copy | - | 61 DATE/TIME |
| 7F | TIME [field 2 of 2] | - | 0 | edit copy | - | 61 DATE/TIME |
| 80 | GPS Time Correct | 0xC337 | 1 | 1 | 0..1 | 60 TIME SET |
| 81 | UTC Offset | 0xC338 | 2 | 0 | -168..168 | 60 TIME SET |
| 82 | Clock Display | 0xC33A | 1 | 0 | 0..1 | 60 TIME SET |
| 83 | Auto Power OFF | 0xC33B | 1 | 0 | 0..4 | 60 TIME SET |
| 84 | Save Form | 0xC433 | 1 | 0 | 0..1 | 71 SD CARD |
| 85 | Auto Reply | 0xC33C | 1 | 0 | 0..2 | 3D DV SET |
| 86 | DV Data TX | 0xC33D | 1 | 1 | 0..1 | 3D DV SET |
| 87 | Digital Monitor | 0xC33E | 1 | 0 | 0..2 | 3D DV SET |
| 88 | Digital Repeater Set | 0xC33F | 1 | 1 | 0..1 | 3D DV SET |
| 89 | RX Call Sign Write | 0xC340 | 1 | 0 | 0..1 | 3D DV SET |
| 8A | RX Repeater Write | 0xC341 | 1 | 0 | 0..1 | 3D DV SET |
| 8B | DV Auto Detect | 0xC342 | 1 | 0 | 0..1 | 3D DV SET |
| 8C | RX Record (RPT) | 0xC343 | 1 | 0 | 0..1 | 3D DV SET |
| 8D | BK | 0xC344 | 1 | 0 | 0..1 | 3D DV SET |
| 8E | EMR | 0xC345 | 1 | 0 | 0..1 | 3D DV SET |
| 8F | EMR AF Level | 0xC346 | 1 | 128 | 0..255 | 3D DV SET |
| 90 | Standby Beep | 0xC347 | 1 | 1 | 0..2 | 3D DV SET |
| 91 | GPS TX Mode | 0xC348 | 1 | 0 | 0..2 | 58 GPS |
| 92 | GPS Auto TX | 0xC349 | 1 | 0 | 0..8 | 58 GPS |
| 93 | GPS Select | 0xC34A | 1 | 1 | 0..2 | 59 GPS SET |
| 94 | GPS Receiver Baud Rate | 0xC34B | 1 | 0 | 0..1 | 59 GPS SET |
| 95 | GPS Indicator | 0xC34C | 1 | 1 | 0..1 | 59 GPS SET |
| 96 | Position Format | 0xC34D | 1 | 0 | 0..1 | 59 GPS SET |
| 97 | Altitude/Distance Units | 0xC34E | 1 | 0 | 0..1 | 59 GPS SET |
| 98 | Speed Units | 0xC34F | 1 | 0 | 0..2 | 59 GPS SET |
| 99 | Alarm Area (Group) [field 1 of 2] | 0xC350 | 2 | 250 | 80..59990 | 5A GPS ALARM |
| 9A | Alarm Area (Group) [field 2 of 2] | - | 0 | edit copy | - | 5A GPS ALARM |
| 9B | Alarm Area (RX/Memory) | 0xC352 | 1 | 2 | 0..2 | 5A GPS ALARM |
| 9C | GPS Logger | 0xC353 | 1 | 0 | 0..1 | 5C GPS LOGGER |
| 9D | Record Interval | 0xC354 | 1 | 0 | 0..4 | 5C GPS LOGGER |
| 9E | GPS Sentence [field 1 of 6] | 0xC355 | 1 | 0 | 0..1 | 5D GPS(DV-G) SET |
| 9F | GPS Sentence [field 2 of 6] | 0xC356 | 1 | 1 | 0..1 | 5D GPS(DV-G) SET |
| A0 | GPS Sentence [field 3 of 6] | 0xC357 | 1 | 0 | 0..1 | 5D GPS(DV-G) SET |
| A1 | GPS Sentence [field 4 of 6] | 0xC358 | 1 | 0 | 0..1 | 5D GPS(DV-G) SET |
| A2 | GPS Sentence [field 5 of 6] | 0xC359 | 1 | 0 | 0..1 | 5D GPS(DV-G) SET |
| A3 | GPS Sentence [field 6 of 6] | 0xC35A | 1 | 0 | 0..1 | 5D GPS(DV-G) SET |
| A4 | Data Extension | 0xC3A7 | 1 | 0 | 0..1 | 5E GPS-A(DV-A) SET |
| A5 | Time Stamp | 0xC3A8 | 1 | 0 | 0..2 | 5E GPS-A(DV-A) SET |
| A6 | Altitude | 0xC3A9 | 1 | 0 | 0..1 | 5E GPS-A(DV-A) SET |
| A7 | GPS-A Symbol | 0xC3AA | 1 | 0 | 0..3 | - |
| A8 | GPS-A Symbol No.1 | 0xC3AB | 2 | 3 | 0..64 | - |
| A9 | GPS-A Symbol No.2 | 0xC3AD | 2 | 10 | 0..64 | - |
| AA | GPS-A Symbol No.3 | 0xC3AF | 2 | 40 | 0..64 | - |
| AB | GPS-A Symbol No.4 | 0xC3B1 | 2 | 35 | 0..64 | - |
| AC | GPS-A Symbol No.1 [field 1 of 2] | - | 0 | edit copy | - | - |
| AD | GPS-A Symbol No.2 [field 1 of 2] | - | 0 | edit copy | - | - |
| AE | GPS-A Symbol No.3 [field 1 of 2] | - | 0 | edit copy | - | - |
| AF | GPS-A Symbol No.4 [field 1 of 2] | - | 0 | edit copy | - | - |
| B0 | SSID | 0xC3B3 | 1 | 0 | 0..42 | 5E GPS-A(DV-A) SET |
| B1 | REC Mode | 0xC3DF | 1 | 0 | 0..1 | 3A RECORDER SET |
| B2 | RX REC Condition | 0xC3E0 | 1 | 1 | 0..1 | 3A RECORDER SET |
| B3 | File Split | 0xC3E1 | 1 | 1 | 0..1 | 3A RECORDER SET |
| B4 | PTT Auto REC | 0xC3E2 | 1 | 0 | 0..1 | 3A RECORDER SET |
| B5 | Skip Time | 0xC3E4 | 1 | 2 | 0..3 | 3B PLAYER SET |
| B6 | RX Call Sign SPEECH | 0xC3E5 | 1 | 1 | 0..2 | 3E SPEECH |
| B7 | RX>CS SPEECH | 0xC3E6 | 1 | 1 | 0..1 | 3E SPEECH |
| B8 | S-Level SPEECH | 0xC3E7 | 1 | 1 | 0..1 | 3E SPEECH |
| B9 | MODE SPEECH | 0xC3E8 | 1 | 0 | 0..1 | 3E SPEECH |
| BA | SPEECH Language | 0xC3E9 | 1 | 0 | 0..1 | 3E SPEECH |
| BB | Alphabet | 0xC3EA | 1 | 0 | 0..1 | 3E SPEECH |
| BC | SPEECH Speed | 0xC3EB | 1 | 1 | 0..1 | 3E SPEECH |
| BD | SPEECH Level | 0xC3EC | 1 | 128 | 0..255 | 3E SPEECH |
| BE | QSO Log | 0xC3ED | 1 | 0 | 0..1 | 3F QSO/RX LOG |
| BF | RX History Log | 0xC3EE | 1 | 0 | 0..1 | 3F QSO/RX LOG |
| C0 | Separator/Decimal | 0xC3EF | 1 | 0 | 0..2 | 40 CSV FORMAT |
| C1 | Date | 0xC3F0 | 1 | 0 | 0..2 | 40 CSV FORMAT |
| C2 | MAIN DIAL (SCAN) | 0xC3F1 | 1 | 1 | 0..1 | 27 SCAN SET |
| C3 | SCAN Speed | 0xC3F2 | 1 | 1 | 0..1 | 27 SCAN SET |
| C4 | SCAN Resume | 0xC3F3 | 1 | 1 | 0..1 | 27 SCAN SET |
| C5 | Pause Timer | 0xC3F4 | 1 | 4 | 0..10 | 27 SCAN SET |
| C6 | Resume Timer | 0xC3F5 | 1 | 2 | 0..6 | 27 SCAN SET |
| C7 | Repeat Time | 0xC3F6 | 1 | 4 | 0..14 | 28 VOICE TX SET |
| C8 | Auto Monitor | 0xC3F7 | 1 | 1 | 0..1 | 28 VOICE TX SET |
| C9 | Number Style | 0xC3F8 | 1 | 0 | 0..4 | 2C KEYER 001 |
| CA | Count Up Trigger | 0xC3F9 | 1 | 2 | 1..4 | 2C KEYER 001 |
| CB | Present Number | 0xC3FA | 2 | 1 | 1..9999 | 2C KEYER 001 |
| CC | Side Tone Level | 0xC3FC | 1 | 128 | 0..255 | 2D KEYER SET |
| CD | Side Tone Level Limit | 0xC3FD | 1 | 1 | 0..1 | 2D KEYER SET |
| CE | Keyer Repeat Time | 0xC3FE | 1 | 2 | 1..60 | 2D KEYER SET |
| CF | Dot/Dash Ratio | 0xC3FF | 1 | 30 | 28..45 | 2D KEYER SET |
| D0 | Rise Time | 0xC400 | 1 | 1 | 0..3 | 2D KEYER SET |
| D1 | Paddle Polarity | 0xC401 | 1 | 0 | 0..1 | 2D KEYER SET |
| D2 | Keyer Type | 0xC402 | 1 | 2 | 0..2 | 2D KEYER SET |
| D3 | MIC Up/Down Keyer | 0xC403 | 1 | 0 | 0..1 | 2D KEYER SET |
| D4 | RTTY Decode USOS | 0xC404 | 1 | 1 | 0..1 | 31 RTTY DECODE SET |
| D5 | RTTY Decode New Line | 0xC405 | 1 | 0 | 0..1 | 31 RTTY DECODE SET |
| D6 | RTTY TX USOS | 0xC406 | 1 | 1 | 0..1 | 31 RTTY DECODE SET |
| D7 | Time Stamp | 0xC407 | 1 | 1 | 0..1 | 6B RTTY DECODE LOG SET |
| D8 | Time Stamp (Time) | 0xC408 | 1 | 0 | 0..1 | 6B RTTY DECODE LOG SET |
| D9 | Time Stamp (Frequency) | 0xC409 | 1 | 1 | 0..1 | 6B RTTY DECODE LOG SET |
| DA | Decode Log | 0xC430 | 1 | 0 | 0..1 | 6A RTTY DECODE LOG |
| DB | File Type | 0xC40A | 1 | 0 | 0..1 | 6B RTTY DECODE LOG SET |
| DC | Twin Peak Filter | 0xC40B | 1 | 0 | 0..1 | 30 RTTY SET |
| DD | RTTY Mark Frequency | 0xC40C | 1 | 2 | 0..2 | 30 RTTY SET |
| DE | RTTY Shift Width | 0xC40D | 1 | 0 | 0..2 | 30 RTTY SET |
| DF | RTTY Keying Polarity | 0xC40E | 1 | 0 | 0..1 | 30 RTTY SET |
| E0 | Number of Graph Bar | 0xD9C5 | 1 | 1 | 0..5 | 69 SWR GRAPH SET |
| E1 | Measuring Step | 0xD9C4 | 1 | 0 | 0..3 | 69 SWR GRAPH SET |
| E2 | Measuring Step | 0xD9C6 | 1 | 0 | 0..3 | 69 SWR GRAPH SET |
| E3 | Measuring Step | 0xD9C8 | 1 | 0 | 0..3 | 69 SWR GRAPH SET |
| E4 | Measuring Step | 0xD9CA | 1 | 0 | 0..3 | 69 SWR GRAPH SET |
| E5 | Measuring Step | 0xD9CC | 1 | 0 | 0..3 | 69 SWR GRAPH SET |
| E6 | Measuring Step | 0xD9CE | 1 | 0 | 0..3 | 69 SWR GRAPH SET |
| E7 | Measuring Step | 0xD9D0 | 1 | 0 | 0..3 | 69 SWR GRAPH SET |
| E8 | Measuring Step | 0xD9D2 | 1 | 0 | 0..3 | 69 SWR GRAPH SET |
| E9 | Measuring Step | 0xD9D4 | 1 | 0 | 0..3 | 69 SWR GRAPH SET |
| EA | Measuring Step | 0xD9D6 | 1 | 0 | 0..3 | 69 SWR GRAPH SET |
| EB | Measuring Step | 0xD9D8 | 1 | 0 | 0..3 | 69 SWR GRAPH SET |
| EC | Measuring Step | 0xD9DA | 1 | 0 | 0..3 | 69 SWR GRAPH SET |
| ED | Measuring Step | 0xD9DC | 1 | 0 | 0..3 | 69 SWR GRAPH SET |
| EE | Measuring Step | 0xD9DE | 1 | 0 | 0..3 | 69 SWR GRAPH SET |
| EF | Measuring Step | 0xD9E0 | 1 | 0 | 0..3 | 69 SWR GRAPH SET |
| F0 | Measuring Step | 0xD9E2 | 1 | 0 | 0..3 | 69 SWR GRAPH SET |
| F1 | Measuring Step | 0xD9E4 | 1 | 0 | 0..3 | 69 SWR GRAPH SET |
| F2 | Measuring Step | 0xD9E6 | 1 | 0 | 0..3 | 69 SWR GRAPH SET |
| F3 | DTMF Speed | 0xC40F | 1 | 0 | 0..3 | 68 DTMF SET |
| F4 | UTC OFFSET | 0x36B0 | 2 | 0 | -168..168 | A9 REPEATER LIST EDIT |
| F5 | GROUP | 0xD92B | 1 | 0 | 0..24 | A9 REPEATER LIST EDIT |
| F6 | USE(FROM) | 0xD92C | 1 | 0 | 0..1 | A9 REPEATER LIST EDIT |
| F7 | DUP | 0xD92D | 1 | 0 | 0..2 | A9 REPEATER LIST EDIT |
| F8 | POSITION | 0xD92E | 1 | 0 | 0..2 | A9 REPEATER LIST EDIT |
| F9 | DATE [field 1 of 3] | 0xF1F3 | 1 | 0 | 0..0 | 7C GPS MEMORY |
| FA | DATE [field 2 of 3] | 0xF1F4 | 1 | 0 | 0..0 | 7C GPS MEMORY |
| FB | DATE [field 3 of 3] | 0xF1F5 | 1 | 0 | 0..0 | 7C GPS MEMORY |
| FC | TIME [field 1 of 3] | 0xF1F6 | 1 | 0 | 0..0 | 7C GPS MEMORY |
| FD | TIME [field 2 of 3] | 0xF1F7 | 1 | 0 | 0..0 | 7C GPS MEMORY |
| FE | TIME [field 3 of 3] | 0xF1F8 | 1 | 0 | 0..0 | 7C GPS MEMORY |
| FF | GROUP | 0xF209 | 1 | 0 | 0..26 | 7C GPS MEMORY |
| 100 | (no text) | 0xBF36 | 1 | 0 | 0..1 | - |
| 101 | (no text) | 0xC410 | 1 | 1 | 0..2 | - |
| 102 | (no text) | 0xC411 | 1 | 0 | 0..1 | - |
| 103 | (no text) | 0xC412 | 1 | 1 | 0..2 | - |

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| 0x341E | setting shown on screen 0x26 | FFF2C161 |
| 0x3420-0x342A | list state, see above | FFF2B8AD |
| 0x36AD | current menu number | FFF2B8AD |
| 0xAF8A | visible rows | FFF2B8AD |
| 0xAF7C-0xAF87 | manual position being edited: latitude, longitude, altitude | FFF2C73D |
| 0xD17B-0xD186 | manual position in use; altitude in 0.1 ft, 0x7FFFFFFF = none | FFF2C70E, FFF2D54C |
| 0xB152 | edited copy: date and time bytes, languages, symbol slot, edit record number | several |
| 0xC2DA-0xC2E0 | Mode Select check boxes (page RC MIC): SSB, CW, RTTY, AM, FM, DV, WFM may be selected | FFF2C84E, names at 0xFFF85AE0; checked by `sub_FFF2070A` when a mode is chosen |
| 0xC355-0xC35A | GPS sentences RMC, GGA, GLL, GSA, VTG, GSV | FFF2C93B, names at 0xFFF85B18 |
| 0xC3AB-0xC3B2 | four APRS symbols, two characters each | FFF2CAB4 |
| 0x8FC, 0x904 | band edge rows: slot numbers and 23-character texts | FFF2C54B |

## Interfaces
- Key handlers in the previous parts (FFF1Fxxx) call the row, option and field functions here; the quick menu (`sub_FFF38DB3` and neighbours) uses the edit, clear and band edge functions.
- Apply callbacks are mostly in FFF3CA6A-FFF3CDA0 (a bare return for settings that are only read when needed).
- `sub_FFF3C0ED` opens a screen, `sub_FFF3BF6F` goes back, `sub_FFF10FAE` and `sub_FFF10F6D` open message windows.
- List contents come from the D-STAR, GPS and SD card parts (FFF4Bxxx-FFF56xxx, FFF6B4D7 and others).

## Open questions
- Resolved: setting table (`0xFFF81D1C`) layout bytes `+0x1B..+0x1D`: `+0x1B` (`0xFFF81D37`) selects the inline list-row preview formatter in `menu_list_page_render` (`0xFFF2E6C3`); `+0x1C` (`0xFFF81D38`) selects the full editor/detail widget type dispatched by `0xFFF2F3DC` and `0xFFF31B1B..0xFFF31C77` (3 = unsigned bar, 4 = signed bar, 5–0x0F = specialized formatters); `+0x1D` (`0xFFF81D39`) is a quick-menu availability mask read by `0xFFF2DF83` (`b7` hide Default/Reset, `b6` hide Clear, `b5` hide Edit).
- Resolved: items `0x100-0x103` have no Controller menu title because they are quick-menu / internal options: `0xBF36` Weather Alert, `0xC410` Memory Name display, `0xC411` Large DR text, and `0xC412` Compass Direction display mode (`qm_compass_set` `0xFFF38022` / `qm_compass_init` `0xFFF38040`, `M08_quick_menu.md`).

## Functions
- **`0xFFF2B301`** `setting_load_default` (`sub_FFF2B301`) — Writes the default of one setting. Exceptions by region: Japanese models get Japanese language (0x79, 0x7A), position format and speech language 1 and UTC offset 0x6C (9 hours); USA models get altitude and speed units 1; CSV separator and date format come from table 0xFFF9C955. REF Adjust is taken from the factory value 0xD507 and is left alone in a partial reset. [high]
- **`0xFFF2B412`** `settings_load_all_defaults` (`sub_FFF2B412`) — Loads the defaults of all 0x104 settings, clears 0xC31F and resets the editable texts. Argument not 0 = partial reset. [high]
- **`0xFFF2B438`** `menu_positions_clear` (`sub_FFF2B438`) — Zeroes the saved cursor positions and entries of all menus. [high]
- **`0xFFF2B455`** `temporary_info_clear` (`sub_FFF2B455`) — Fills the 16 characters at 0xB167 with blanks and the 6 bytes at 0xB177-0xB17C with BCD 0x99, which marks a date and time as invalid; run when the operating screen starts. [med]
- **`0xFFF2B47F`** `menu_entry_region_check` (`sub_FFF2B47F`) — Decides if an entry depends on the radio version: 0 show, 1 hide, 0xFF not affected. Covers display language, the SWR graph steps (only the one for the present band), TX Delay for 50 and 70 MHz, the two Auto Repeater variants, and the User Band Edge screen, which is hidden unless Band Edge Beep is set to a user mode. [high]
- **`0xFFF2B535`** `menu_row_hidden` (`sub_FFF2B535`) — Checks one row of the current menu with special rules per menu, e.g. the `<<New File>>` row only on the first page and when the file count is known and no file job runs, the "No Folder/No File" rows only for an empty list, the frequency, DUP and offset rows of a repeater only with USE(FROM) on and its latitude/longitude rows only with a position kind set; then applies the region check. [high]
- **`0xFFF2B7B5`** `menu_has_region_rows` (`sub_FFF2B7B5`) — Returns 1 if any entry of a menu is subject to the region check; used by the Default function. [high]
- **`0xFFF2B7F1`** `menu_position_store` (`sub_FFF2B7F1`) — Stores cursor and first row of the current menu in 0xC4B8 + 4 x menu. [high]
- **`0xFFF2B808`** `menu_position_remember` (`sub_FFF2B808`) — Saves the position of the current menu; for static menus also the 3-byte entry under the cursor, for the file and folder lists also the position inside the directory. [high]
- **`0xFFF2B87B`** `menu_position_preset` (`sub_FFF2B87B`) — Sets the saved cursor of the current menu to row n and forgets the saved entry; callers use it before opening a list at a certain item. [high]
- **`0xFFF2B8AD`** `menu_list_build` (`sub_FFF2B8AD`) — Builds the row buffer of the current menu. Argument 0 = static menu (restore the saved position, search the saved entry again), 1 = dynamic list at the position 0x3428, -1 = rebuild after scrolling. Limits the cursor, restarts text scrolling and calls the loader of the list shown (files, folders, call signs, repeaters, TX/RX history, GPS memories, band edges). [high]
- **`0xFFF2BC7E`** `setting_editor_prepare` (`sub_FFF2BC7E`) — Prepares screen 0x26 for setting 0x341E with two flags `(param_1, param_2)`. Option lists: makes one row per allowed value (leaving out Auto Repeater value 1 or GPS Auto TX value 1 when not allowed) and puts the cursor on the present value (`param_1 != 0` keeps APRS symbol page offset from `0xB153`; `param_2 != 0` keeps `0x3422` and skips restarting scroll). Value editors: when both args are 0 resets cursor/page to 0 and loads the clock for date/time (`0x7B`/`0x7E`); loads GPS group names via `0xFFF55D37` for setting `0xFF`. [high]
- **`0xFFF2BE00`** `setting_apply_current` (`sub_FFF2BE00`) — Calls the apply callback of the setting being edited and requests a redraw. [high]
- **`0xFFF2BE08`** `setting_apply` (`sub_FFF2BE08`) — Calls the apply callback of setting n and requests a redraw; the entry point for remote changes. [high]
- **`0xFFF2BE21`** `system_language` (`sub_FFF2BE21`) — Returns the system language (0 English, 1 Japanese) 0xC336, or the edited value while a language setting is open. [high]
- **`0xFFF2BE53`** `language_edit_begin` (`sub_FFF2BE53`) — Copies display and system language to the edit bytes 0xB152 and 0xB153. [high]
- **`0xFFF2BE69`** `display_language_setting` (`sub_FFF2BE69`) — Returns the display language 0xC335, forced to English if the system language is English. [high]
- **`0xFFF2BE7B`** `display_language` (`sub_FFF2BE7B`) — Returns the display language to use now: the edited value while a language setting is open, else the stored one. [high]
- **`0xFFF2BEA3`** `gps_auto_tx_5s_forbidden` (`sub_FFF2BEA3`) — Returns 1 when GPS TX mode is 1 and all four allowed sentences are on; the shortest GPS Auto TX interval (value 1) is then not offered. [med]
- **`0xFFF2BEC1`** `list_window_reload` (`sub_FFF2BEC1`) — After scrolling reloads the 4-row window of a dynamic list, or the D-STAR group names on the option list of setting 0xFF. [high]
- **`0xFFF2BEFF`** `list_cursor_move` (`sub_FFF2BEFF`) — Moves the list cursor by n rows with or without wrap-around; if the cursor is not on the visible page it is brought there first. On option lists the new value takes effect at once. Locked settings do not move. Returns true when the cursor changed. [high]
- **`0xFFF2C025`** `list_page_move` (`sub_FFF2C025`) — Moves the view one page (4 rows) up or down (`param_1` mode, `param_2` direction, `param_3` suppress wrap), wrapping only if the menu flags allow it. The cursor stays where it was, except in menus 0x5C and 0x61. Returns 1 if the page changed, 0 otherwise. [high]
- **`0xFFF2C0D2`** `list_row_exists` (`sub_FFF2C0D2`) — True if visible row n (0-3) contains an entry. [high]
- **`0xFFF2C0EB`** `menu_row_blocked_query` (`sub_FFF2C0EB`) — Asks whether the touched row may be used now: calls the check function of the target screen or action (settings are always allowed). A result other than 0 makes the key handler ignore the touch; the beep number is returned through the second pointer. [high]
- **`0xFFF2C146`** `menu_action_blocked_query` (`sub_FFF2C146`) — Calls the check function (+4) of action n in table 0xFFF7FAEC, e.g. recalling a memory is refused while transmitting or scanning. Without a check function returns 0 (allowed) and beep 1. [high]
- **`0xFFF2C161`** `menu_row_activate` (`sub_FFF2C161`) — Executes the touched row: saves the position, then opens the screen, opens the setting on screen 0x26 or calls the action function. [high]
- **`0xFFF2C1DF`** `menu_row_select` (`sub_FFF2C1DF`) — Puts the cursor on visible row n and saves the position without opening it. [high]
- **`0xFFF2C1F5`** `option_store_and_apply` (`sub_FFF2C1F5`) — Stores the value of option row n in the current setting and applies it. For the APRS symbols it writes the two-character code instead, keeping a self-edited symbol if it is the one selected. [high]
- **`0xFFF2C26A`** `option_locked_while_tx` (`sub_FFF2C26A`) — Returns 1 for BK (0x8D) and EMR (0x8E) during a DV transmission, when they must not change, else 0. [high]
- **`0xFFF2C291`** `option_row_touch` (`sub_FFF2C291`) — Stores the touched option and goes back one screen. GPS TX mode (0x91) is special: values 1 and 2 open the settings of that mode (screen 0x5D or 0x5E) instead. [high]
- **`0xFFF2C2CD`** `menu_row_select_direct` (`sub_FFF2C2CD`) — Branch to `menu_row_select` for a caller outside this module. [high]
- **`0xFFF2C2D2`** `setting_value_adjust` (`sub_FFF2C2D2`) — Changes the current field by n dial steps (`param_1` direction, `param_2` count). UTC offset (`0x81`) and memory UTC offset (`0xF4`) are signed 16-bit with limits (0x7FFF = not set); alarm area, symbol characters, clock date/time and GPS memory date/time (`0xF9`/`0xFC`) have their own functions; all others use the limits of the setting table. Applies the value and returns true if it changed, else false. [high]
- **`0xFFF2C3FB`** `setting_field_select` (`sub_FFF2C3FB`) — Selects field n on a page with several fields (HPF and LPF, date parts, lower and upper TBW limit); requests a redraw and returns 1 if valid and changed, else 0. [high]
- **`0xFFF2C42E`** `setting_needs_set_key` (`sub_FFF2C42E`) — Returns 1 for date/time (`0x7B`–`0x7F`) and the four symbol character pages (`0xAC`–`0xAF`), whose edits are kept in a copy until SET is pressed, else 0. [high]
- **`0xFFF2C44B`** `setting_commit_set_key` (`sub_FFF2C44B`) — SET key on those pages: writes the clock and goes back one screen, or stores the symbol and returns to the symbol list (screen 0x6D). [high]
- **`0xFFF2C498`** `band_edge_slot_unusable` (`sub_FFF2C498`) — For an empty band edge slot checks if any transmit frequency is left between its neighbours; returns 1 if a new edge cannot fit there. [high]
- **`0xFFF2C53B`** `band_edge_list_rows_first` (`sub_FFF2C53B`) — Loads the first window of the User Band Edge list at the saved position (0xC5AC) before the screen opens. [high]
- **`0xFFF2C54B`** `band_edge_list_rows` (`sub_FFF2C54B`) — Formats 4 rows of the User Band Edge list from slot n: slot number (0xFFFF beyond 30) and `low - high` text, or only a dash for an empty slot. [high]
- **`0xFFF2C5E3`** `band_edge_insert` (`sub_FFF2C5E3`) — Inserts an empty slot at row n by moving the following pairs down; possible only when slot 30 (`0xC2A8`) is empty. The second argument 0 only tests; returns 1 if possible/inserted, 0 if full. [high]
- **`0xFFF2C63C`** `band_edge_insert_possible` (`sub_FFF2C63C`) — Test call of `band_edge_insert` for the row under the cursor; returns 1 if a slot can be inserted, 0 if full. [high]
- **`0xFFF2C64A`** `band_edge_insert_and_edit` (`sub_FFF2C64A`) — Inserts a slot at the cursor and, if a frequency can fit there, opens the edge editor (screen 0xC7). [high]
- **`0xFFF2C6C0`** `band_edge_delete` (`sub_FFF2C6C0`) — Deletes the pair under the cursor: moves the following pairs up, clears slot 30 and refreshes the list (code at 0xFFF2C675). [high]
- **`0xFFF2C6CC`** `band_edges_reset_confirmed` (`sub_FFF2C6CC`) — YES callback: reloads all user band edges from the transmit plan, moves the cursor to the top, rebuilds the list, writes beep code 3 to `*param_1` and returns 2. [high]
- **`0xFFF2C6FD`** `band_edges_reset_ask` (`sub_FFF2C6FD`) — Opens question window 0x4D (reset all band edges) with the callback above. [high]
- **`0xFFF2C70E`** `manual_position_store` (`sub_FFF2C70E`) — Stores a 12-byte position (latitude, longitude, altitude) as the manual position 0xD17B with interrupts of the clock task masked; if GPS Select is Manual restarts alarm, distance and logger calculations. [high]
- **`0xFFF2C73D`** `manual_position_save_edit` (`sub_FFF2C73D`) — Stores the edited position 0xAF7C and goes back one screen. [high]
- **`0xFFF2C74E`** `position_capture_from_gps` (`sub_FFF2C74E`) — Takes the present GPS position as manual position, with the altitude rounded to whole units. Shows message 0x49 if no GPS data is available and 0x4A if the altitude is missing or above 10000 m. Argument 0 only tests; returns 2 for failure and 3 for success. [high]
- **`0xFFF2C813`** `checkbox_touch` (`sub_FFF2C813`) — Touch on a check box page: maps the box position to a mode (setting 0x26) or GPS sentence (setting 0x9E), toggles it and returns the toggle result (0/1, 0xF0/0xF1 for GPS sentence limits, or 0xFF for other settings). [high]
- **`0xFFF2C84E`** `mode_select_checkbox_toggle` (`sub_FFF2C84E`) — Toggles one mode of the Mode Select setting (0xC2DA + mode group), applies it and returns the new value (0 or 1). [high]
- **`0xFFF2C8C0`** `gps_sentence_count` (`sub_FFF2C8C0`) — Returns the count (0-6) of GPS sentences switched on in 0xC355-0xC35A. [high]
- **`0xFFF2C8DA`** `gps_sentence_validate` (`sub_FFF2C8DA`) — If no sentence or more than four are on, restores the defaults of the six flags; if four are on and GPS Auto TX is at its shortest interval, changes that to the next value. [high]
- **`0xFFF2C904`** `gps_sentence_checkbox_touch` (`sub_FFF2C904`) — Toggles a sentence and applies it, or shows message 0x54 (at least one needed) or 0x55 (four at most); returns the result from `gps_sentence_toggle` (0/1, 0xF0 or 0xF1). [high]
- **`0xFFF2C93B`** `gps_sentence_toggle` (`sub_FFF2C93B`) — Toggles sentence n with the limits 1 to 4; returns the new state, 0xF0 for "last one" or 0xF1 for "too many". [high]
- **`0xFFF2C977`** `aprs_symbol_choice_open` (`sub_FFF2C977`) — Opens the option list for GPS-A symbol slot n and keeps its present two characters in 0xB154. [high]
- **`0xFFF2C9AD`** `aprs_symbol_edit_open` (`sub_FFF2C9AD`) — Opens the two-character editor for the slot, starting with the picked symbol, or with the present characters if that symbol was already chosen. [high]
- **`0xFFF2C9ED`** `aprs_symbol_normalize` (`sub_FFF2C9ED`) — Rewrites a symbol code as the standard table and code pair of the symbol it stands for. [high]
- **`0xFFF2C9FF`** `aprs_symbol_row_changed` (`sub_FFF2C9FF`) — When the cursor moves to another symbol, normalizes the working copy 0xB154, so overlay characters of the old choice are dropped. [med]
- **`0xFFF2CA1E`** `aprs_symbol_edit_cancel` (`sub_FFF2CA1E`) — Leaves the character editor, returns to the option list of the same slot and returns beep code 4. [high]
- **`0xFFF2CA39`** `aprs_symbol_char_step` (`sub_FFF2CA39`) — Steps one of the two characters (`param_1` index, `param_2` steps, `param_3` direction): the first through `/`, `\`, 0-9 and A-Z (38 values), the second through `!` to `~` (94 values). Restarts scroll, requests redraw and returns true if changed, else false. [high]
- **`0xFFF2CAB4`** `aprs_symbol_commit` (`sub_FFF2CAB4`) — Stores the edited pair in slot n at 0xC3AB and applies setting 0xA7. [high]
- **`0xFFF2CACF`** `gps_alarm_area_step` (`sub_FFF2CACF`) — Changes minutes or fraction of the group alarm area (`param_1` ptr, `param_2` field, `param_3` unused step count, `param_4` direction — always steps by 1) in the present position format, with minimum 0.08' or 0'05"; returns true if changed, else false. [high]
- **`0xFFF2CB80`** `clock_edit_load` (`sub_FFF2CB80`) — Reads the clock to 0xB152-0xB158 (year, month, day, weekday, hour, minute, second), converts BCD to binary and sets the seconds to 0 for the time page. [high]
- **`0xFFF2CBB1`** `date_edit_step` (`sub_FFF2CBB1`) — Steps year, month or day of the edited date and returns true if changed, else false. [high]
- **`0xFFF2CBC6`** `time_edit_step` (`sub_FFF2CBC6`) — Steps hour or minute of the edited time through `time_step` and returns true if changed, else false. [high]
- **`0xFFF2CBE2`** `clock_edit_store` (`sub_FFF2CBE2`) — Writes the edited date (bytes 0-3) or time (bytes 4-6) back to the clock in BCD, leaving the other half as it is. [high]
- **`0xFFF2CC2E`** `year_step` (`sub_FFF2CC2E`) — Returns the next or previous year in 0-99. [high]
- **`0xFFF2CC3B`** `month_step` (`sub_FFF2CC3B`) — Returns the next or previous month in 1-12. [high]
- **`0xFFF2CC47`** `day_step` (`sub_FFF2CC47`) — Returns the next or previous day, with the length of the month (leap years included). [high]
- **`0xFFF2CCA2`** `hour_step` (`sub_FFF2CCA2`) — Returns the next or previous hour in 0-23. [high]
- **`0xFFF2CCAF`** `minute_step` (`sub_FFF2CCAF`) — Returns the next or previous minute in 0-59; also used for seconds. [high]
- **`0xFFF2CCBC`** `date_step_and_weekday` (`sub_FFF2CCBC`) — Applies n steps to one part of a date, corrects a day that no longer exists (e.g. 31 after a month change) and recalculates the weekday. Returns true if the date changed. [high]
- **`0xFFF2CD5F`** `time_step` (`sub_FFF2CD5F`) — Applies n steps to hour, minute or second of a 3-byte time; clears the seconds unless the last argument is set. Returns true if the time changed; the GPS memory editor uses it too. [high]
- **`0xFFF2CDF0`** `memory_list_select_toggle` (`sub_FFF2CDF0`) — On the memory list screen (0x29) toggles the SELECT mark of row n; returns 1 if this is not possible. [high]
- **`0xFFF2CE24`** `gps_position_page_step` (`sub_FFF2CE24`) — Moves the GPS POSITION screen to the next or previous of its four pages (0xC0FD, 0-3) and restarts it; returns true if the page changed. [high]
- **`0xFFF2CE54`** `gps_position_add_to_memory` (`sub_FFF2CE54`) — Prepares a new GPS memory from the page shown: page 0 own position with GPS time and blank name, page 1 position and call sign of the received station. Missing time data is replaced by the clock. The GPS memory editor is then opened by `sub_FFF55150`. Argument 0 only tests; returns 0 if possible. [high]
- **`0xFFF2CF83`** `edit_target_load_default` (`sub_FFF2CF83`) — Resets the data of edit record n according to its type: 1 blanks, 2 blanks with `API710,DSTAR*` in front, 3 the default duplex offset of the band, 4-6 zero in 1, 2 or 4 bytes. [high]
- **`0xFFF2D01A`** `edit_target_apply` (`sub_FFF2D01A`) — Calls the after-change callback of edit record n, if any, and requests a redraw. [high]
- **`0xFFF2D037`** `edit_target_apply_current` (`sub_FFF2D037`) — Same for the record being edited, whose number is in 0xB152. [high]
- **`0xFFF2D041`** `edit_targets_load_defaults` (`sub_FFF2D041`) — Resets all 17 edit records after a reset; record 0x10 (Comment) is kept in a partial reset. [high]
- **`0xFFF2D084`** `text_editor_open_generic` (`sub_FFF2D084`) — Opens the text editor for GPS message, unproto address and comment with the settings of the edit record. [high]
- **`0xFFF2D0AE`** `text_commit_generic` (`sub_FFF2D0AE`) — Stores an edited text if it changed (keyer memory, RTTY memory, or the fixed destination of the record), runs the callback, sets beep code 4 in `*param_2` and returns 1. [high]
- **`0xFFF2D10F`** `gps_message_commit` (`sub_FFF2D10F`) — Stores the 20-character GPS message at 0xC35B if it changed, runs the callback, sets beep code 4 in `*param_2` and returns 1. [high]
- **`0xFFF2D13E`** `memory_name_editor_open` (`sub_FFF2D13E`) — Loads the channel under the cursor into the memory buffer (bank 0 for channels from 100 up) and opens the editor for its 16-character name. [high]
- **`0xFFF2D184`** `memory_name_editor_is_open` (`sub_FFF2D184`) — Returns 1 while the name of the given bank and channel is being edited (screen `0xCB`), else 0; the remote memory write uses it to avoid a conflict. [high]
- **`0xFFF2D1AC`** `memory_name_commit` (`sub_FFF2D1AC`) — Writes the new name into the channel record if it changed, saves the channel with its flags unchanged, sets beep code 4 in `*param_2` and returns 1. [high]
- **`0xFFF2D217`** `keyer_memory_editor_open` (`sub_FFF2D217`) — Opens the editor for keyer memory M1-M4. The variant number also tells if the contest number mark may be used, because only one memory may contain it. [high]
- **`0xFFF2D263`** `keyer_memory_after_edit` (`sub_FFF2D263`) — Callback after a keyer memory change: looks for the contest number mark again with `sub_FFF17AE8`. [high]
- **`0xFFF2D26F`** `keyer_memory_clear` (`sub_FFF2D26F`) — Fills the keyer memory selected by 0xC10B with 70 blanks and updates the contest number state. [high]
- **`0xFFF2D28F`** `rtty_memory_editor_open` (`sub_FFF2D28F`) — Opens the editor for RTTY memory RT1-RT8 (70 characters each from 0xD18E). [high]
- **`0xFFF2D2CA`** `rtty_memory_clear` (`sub_FFF2D2CA`) — Fills the RTTY memory selected by 0xC10F bits 5-2 with blanks. [high]
- **`0xFFF2D2EF`** `voice_tx_name_editor_open` (`sub_FFF2D2EF`) — Opens the name editor for a voice TX memory, with blanks if the memory is empty. [high]
- **`0xFFF2D34E`** `voice_tx_name_commit` (`sub_FFF2D34E`) — Passes a changed voice memory name to `sub_FFF686A4` (renames on SD card), sets beep code 4 in `*param_2` and returns 1. [high]
- **`0xFFF2D383`** `file_name_editor_open` (`sub_FFF2D383`) — Opens the editor for the 15-character name of a settings file (0x11C59). [high]
- **`0xFFF2D3B0`** `dtmf_memory_editor_open` (`sub_FFF2D3B0`) — Opens the digit editor for one of the 16 DTMF memories (24 digits each from 0xBF37). [high]
- **`0xFFF2D3E7`** `dtmf_memory_commit` (`sub_FFF2D3E7`) — Stores an edited DTMF memory if changed, replaces blanks by 0xFF, sets beep code 4 in `*param_2` and returns 1. [high]
- **`0xFFF2D43A`** `dtmf_direct_editor_open` (`sub_FFF2D43A`) — Opens the digit editor for DTMF direct input (0xC0B7). [high]
- **`0xFFF2D46A`** `dtmf_direct_commit` (`sub_FFF2D46A`) — Stores the typed digits, selects the direct input memory (0xC10C = 0x11) and starts sending (`sub_FFF13F93(0)`) unless PTT Lock is on or weather mode is active: sets `*param_2` to 1 (TX started) or 2 (error/blocked) and returns 0 if `dtmf_send_start` returned false, else 1. [high]
- **`0xFFF2D4DC`** `dtmf_memory_clear` (`sub_FFF2D4DC`) — Fills the DTMF memory selected by 0xC10D with 0xFF. [high]
- **`0xFFF2D4F9`** `split_offset_convert` (`sub_FFF2D4F9`) — Converts the split offset between a signed kHz value and four digits plus sign field; the last argument selects the direction. [high]
- **`0xFFF2D54C`** `altitude_convert` (`sub_FFF2D54C`) — Converts the altitude between internal 0.1 ft units and five digits plus sign in metres or feet; five dashes stand for "no altitude". [high]
- **`0xFFF2D617`** `dup_offset_to_text` (`sub_FFF2D617`) — Updates the duplex offset of the present band and writes 0xD5CB as five digits to the work buffer. [high]
- **`0xFFF2D64C`** `dup_offset_editor_open` (`sub_FFF2D64C`) — Opens the number editor for the duplex offset. [high]
- **`0xFFF2D68E`** `dup_offset_commit` (`sub_FFF2D68E`) — Stores the typed duplex offset in 0xD5CB if it changed, runs the callback and returns 1. [high]
- **`0xFFF2D6C1`** `split_offset_to_text` (`sub_FFF2D6C1`) — Writes the split offset as digits and sign to the work buffer. [high]
- **`0xFFF2D6DF`** `split_offset_editor_open` (`sub_FFF2D6DF`) — Opens the number editor for the split offset with its sign key. [high]
- **`0xFFF2D725`** `split_offset_check` (`sub_FFF2D725`) — Accepts a split offset from -9999 to +9999 kHz; otherwise returns 1 with the error beep. [high]
- **`0xFFF2D758`** `split_offset_commit` (`sub_FFF2D758`) — Stores a changed split offset in 0xC2C2, runs the callback and returns 1. [high]
- **`0xFFF2D83C`** `latitude_editor_open` (`sub_FFF2D83C`) — Opens the number editor for the latitude (shared code at 0xFFF2D791, field type 6). [high]
- **`0xFFF2D841`** `latitude_commit` (`sub_FFF2D841`) — Converts the typed latitude and stores it in the edited position (shared code at 0xFFF2D7ED). [high]
- **`0xFFF2D84F`** `longitude_editor_open` (`sub_FFF2D84F`) — Opens the number editor for the longitude, with three degree digits (field type 7). [high]
- **`0xFFF2D854`** `longitude_commit` (`sub_FFF2D854`) — Converts and stores the typed longitude. [high]
- **`0xFFF2D862`** `altitude_editor_open` (`sub_FFF2D862`) — Opens the number editor for the altitude in the unit chosen by 0xC34E. [high]
- **`0xFFF2D8AE`** `altitude_check` (`sub_FFF2D8AE`) — Accepts altitudes up to +-32808.4 ft (10000 m) or "none" (beep 4, returns 0); otherwise beep 2 and returns 1. [high]
- **`0xFFF2D8EB`** `altitude_commit` (`sub_FFF2D8EB`) — Stores a changed altitude in the edited position, runs the callback and returns 1. [high]
- **`0xFFF2D924`** `manual_position_changed` (`sub_FFF2D924`) — True if the edited position 0xAF7C differs from the stored one; asked before leaving the page. [high]
- **`0xFFF2D93C`** `band_edge_editor_open` (`sub_FFF2D93C`) — Opens the editor for one user band edge with two 9-digit frequencies. [high]
- **`0xFFF2D9B5`** `band_edge_check` (`sub_FFF2D9B5`) — Checks the typed lower or upper limit: inside a transmit segment, both in the same segment, lower not above upper, and between the neighbouring slots. Returns 0 (good), 1 or 2 (which field to correct). [high]
- **`0xFFF2DA5A`** `band_edge_commit` (`sub_FFF2DA5A`) — Stores a changed pair in 0xC1C0, runs the callback, refreshes the list (`0xFFF2C54B(0xB152)`) and returns 1. [high]
- **`0xFFF2DAAE`** `position_convert` (`sub_FFF2DAAE`) — Converts latitude or longitude between the packed internal form and digits plus hemisphere code (2 N, 3 S, 4 E, 5 W), in minutes with decimals or minutes and seconds. The first argument selects three degree digits. Also used by the repeater and GPS memory editors. [high]
- **`0xFFF2DBDA`** `offset5_convert` (`sub_FFF2DBDA`) — Converts a frequency offset in Hz to or from five digits (n.nnnn MHz, 100 Hz steps). [high]
- **`0xFFF2DC36`** `offset6_convert` (`sub_FFF2DC36`) — Same with six digits (nn.nnnn MHz), for the repeater list. [high]
- **`0xFFF2DC9D`** `freq9_convert` (`sub_FFF2DC9D`) — Converts a frequency in Hz to or from nine digits; blanks count as zeros. [high]
- **`0xFFF2DCFC`** `freq10_convert` (`sub_FFF2DCFC`) — Ten-digit version of the frequency conversion, used for repeater frequencies. [high]
- **`0xFFF2DD58`** `latitude_check` (`sub_FFF2DD58`) — Rejects a latitude above 90 degrees or with minutes or seconds of 60 and more: sets `*param_4 = 4` and returns 0 when valid, or `*param_4 = 2` and returns 1 when rejected. [high]
- **`0xFFF2DDAA`** `longitude_check` (`sub_FFF2DDAA`) — Rejects a longitude above 180 degrees or with minutes or seconds of 60 and more: sets `*param_4 = 4` and returns 0 when valid, or `*param_4 = 2` and returns 1 when rejected. [high]
- **`0xFFF2DE06`** `dup_offset_check` (`sub_FFF2DE06`) — Rejects a duplex offset above the band limit returned by `sub_FFF3F409`: sets `*param_4 = 4` and returns false (0) when valid, or `*param_4 = 2` and returns true (1) when too large. [high]
- **`0xFFF2DE2F`** `menu_row_target` (`sub_FFF2DE2F`) — Finds what the cursor row stands for: setting number (default 0x104 = none), screen (default 0xAD) and action (default 0x42). Any result pointer may be 0. Returns the row entry. [high]
- **`0xFFF2DEE2`** `editor_for_screen` (`sub_FFF2DEE2`) — Looks up a list or editor screen in table 0xFFF8C9DA and writes the editor screen (0xD2 = none) and edit record (0x11 = none) through optional output pointers. [high]
- **`0xFFF2DF2D`** `editor_for_menu_row` (`sub_FFF2DF2D`) — Combines the two functions above and returns the editor screen number (`0xD2` if none) for the row under the cursor, or for the present screen if the row is an action. [high]
- **`0xFFF2DF58`** `editor_is_open` (`sub_FFF2DF58`) — Returns 1 while the editor of the given edit record is on the screen, else 0; the CI-V code uses it before overwriting the data. [high]
- **`0xFFF2E3BE`** `menu_row_edit` (`sub_FFF2E3BE`) — Quick menu "Edit": takes over the memory number from the cursor for keyer, RTTY or DTMF lists and opens the editor screen. [high]
- **`0xFFF2E41D`** `menu_row_clear` (`sub_FFF2E41D`) — Quick menu "Clear": clears the TX message, keyer, RTTY or DTMF memory under the cursor, or fills the GPS message, unproto address or comment with blanks. [high]
- **`0xFFF2E4F0`** `altitude_none_key` (`sub_FFF2E4F0`) — When screen argument `param_1 == 0xCA` (altitude editor), calls `sub_FFF16D5A` to fill the entry with dashes for "no altitude"; does nothing for other screens. [high]
- **`0xFFF2E648`** `position_save_confirmed` (`sub_FFF2E648`) — YES callback of the save question: stores the position and returns 2 with beep code 3. [high]
- **`0xFFF2E657`** `position_save_if_open` (`sub_FFF2E657`) — Stores the edited manual position if its page (screen 0xAB) is still shown. [high]
- **`0xFFF2E667`** `list_page_numbers` (`sub_FFF2E667`) — Writes page number and page count of the current list to the map as 16-bit values and the cursor row 1-4, or 0 if the cursor is on another page. [high]
- **`0xFFF2E6B7`** `map_put_u16le` (`sub_FFF2E6B7`) — Stores a 16-bit number low byte first, the byte order of the little-endian controller. [high]
