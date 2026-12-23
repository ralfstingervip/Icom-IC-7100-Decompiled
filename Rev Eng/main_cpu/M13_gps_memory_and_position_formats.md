# GPS memories, position formats and the GPS alarm geometry

The radio can keep 100 positions as GPS memories, each with a name, date, time and one of 27 groups ((No Group), A-Z). This code is the whole feature apart from the drawing: the memory store in EEPROM with its order table in RAM, the group and memory lists, the edit page with its editors, and the "Cancel edit?" handling. The same lists are also used to choose the source of the GPS alarm.

The second part converts positions. Inside the radio a position exists in three forms: packed binary (degrees + 1/1000 minute), ASCII digits as they come from NMEA (`ddmm.mmmm`), and display text in one of the two Position Format styles. The functions here convert between them.

The third part is the arithmetic behind the GPS alarm and the distance display: is a position inside the alarm area of a group, and how far away and in which direction is one position from another.

## How it works

### Two copies of the state

- **Store** (0xFFF5B49D-0xFFF5B846 plus 0xFFF5BA00-0xFFF5C6xx in the next part): records in EEPROM; order table, group starts, free-slot bitmap and packed coordinates in RAM. A memory is addressed by (group, index in group); `order[group_start[group] + index]` gives the slot 0-99.
- **UI** (0xFFF552EC-0xFFF55D55): four-row window caches at 0xF220-0xF27B and one 31-byte edit record at 0xF1EB.

Changing a record is not done directly. `gps_mem_store_request` converts local time to UTC and queues job type 6 for the storage task (see M13_storage_task_and_histories.md). When the main loop sees the done flag 0xF718 it calls `gps_mem_store_done_service`, which looks at the two flags in 0xF281 to know whether an add or an overwrite was running, and returns to the list.

### List kinds

One set of routines serves all GPS memory screens. `gps_screen_kind` maps the screen number to a kind; most other functions switch on it.

| Kind | Screens | Rows | Row builder (table 0xFFF87678) |
|---|---|---|---|
| 1 | 7A, 7F, 81 | all 27 groups | 0xFFF55A86 |
| 2 | 7B | memories of one group | 0xFFF55B61 |
| 3 | 7E | move: same list, choosing the new place | 0xFFF55BEF (calls 55B61) |
| 4 | 7C | detail view | 0xFFF55BF2 (empty) |
| 5 | 7D | edit | 0xFFF55BF3 (empty) |
| 6 | 80, 82 | only groups that contain memories | 0xFFF55A86 |
| 7, 10, 11 | B7, B8, B9 | - | - |
| 8, 9, 12 | page 26 while the setting editor (0x341E) works on setting F9, FC, FF | - | - |
| 0 | anything else | - | - |

The table is indexed with kind - 1 by 0xFFF55069.

### Quick menu of the GPS memory lists

Menu 6 has the ten rows 0x35-0x3E. The row filter really starts at **0xFFF5575D**, which IDA attached to `sub_FFF37B63`; it uses the jump table 0xFFF9FB9C (ten u16 offsets from 0xFFF557AC), and its case bodies became the two "functions" 0xFFF557AE and 0xFFF5583B. A row is hidden when its bit in the mask for the list kind is set, or when its own condition fails.

| Row | Text | Shown when (besides the mask) |
|---|---|---|
| 35 | Detail | purpose 4 (opened from the GPS POSITION MEM page) and the group is not empty |
| 36 | Add | - |
| 37 | Edit | group is not empty |
| 38 | Edit Name | group is A-Z (1-26) |
| 39 | Move | group is not empty |
| 3A | Delete | group is not empty |
| 3B | Delete All | a real group; for kind 2 it must not be empty |
| 3C | Add Write | edit record is new (0xF280 b7) |
| 3D | Overwrite | edit record is not new |
| 3E | Default | only while choosing the alarm source (purpose 1 or 2), where all other rows are hidden |

Masks (0xFFF8D390, u16 per kind, bit 15 = row 35, bit 6 = row 3E): kind 0 FFC0, 1 ED80, 2 1180, 3 FFC0, 4 DBC0, 5 FE40, 6 ED80, from 7 FFC0.

### Position formats

| Form | Layout | Used by |
|---|---|---|
| packed latitude (4 B) | u8 degrees, u16 minutes x 1000 (big-endian), 'N'/'S' | GPS memory, repeater record |
| packed longitude (4 B) | u8 degrees, u16 minutes x 1000, 'E'/'W' | same |
| ASCII latitude | `ddmmffff` + 'N'/'S' (9 B) | GPS receiver, D-PRS, alarm |
| ASCII longitude | `dddmmffff` + 'E'/'W' (10 B) | same |
| display, Position Format 0 | `dd°mm.mm'N` / `ddd°mm.mm'E` | screens |
| display, Position Format 1 | `dd°mm'ss"N` / `ddd°mm'ss"E` | screens |

The degree, minute and second signs are the font codes 0xE0, 0xE1 and 0xE2. Seconds are the four fraction digits x 60 / 10000, rounded; 60 carries into the minutes and 60 minutes into the degrees.

Unset date and time bytes are BCD 0x99. Stored times are UTC; the lists show local time (UTC + 0xC338 x 5 minutes).

### GPS alarm

The alarm source has three bytes: type (0 off, 1 received station, 2 group, 3 single memory), group, index.

- **Group alarm** (`gps_group_area_check`): works in whole 1/1000 arc minutes, no trigonometry. A memory counts as "inside" when both |own latitude - memory latitude| and |own longitude - memory longitude| are not larger than the Alarm Area setting (0x6932, 80-59990 = 0.08'-59.99'). So the area is a box in latitude and longitude, and its east-west size in metres shrinks with latitude. Near the 180-degree line negative longitudes are shifted by 360 degrees.
- **Distance and direction** (`gps_distance_direction_calc`): converts both positions to arc minutes in double precision (degrees x 60 + minutes, fraction / 10000, sign from the hemisphere), adds 21600 to a longitude below -10800, and calls the great-circle routine 0xFFF54111 with unit 0 (km). Results:

| Output | Meaning |
|---|---|
| u32 | distance in km x 10000 (0.1 m steps) |
| u8 | direction in 16 steps of 22.5 degrees (0 = north), 0xFF when both positions are the same or unknown |
| u16 | distance in m, limited to 10 km, for the alarm of a single station (0xFFFF unknown); calculated in a separate call |

This routine runs in task 2 (`calc_rx_station`, `calc_alarm_memory`, `calc_target`), because software double-precision trigonometry is slow on this CPU.

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| 0xF1EB | edit record, 31 B: +0 latitude 4, +4 longitude 4, +8 day, month, year (BCD), +0xB hour, minute, second (BCD), +0xE name 16, +0x1E group | 0xFFF553A7, 0xFFF553E1, 0xFFF554C7, 0xFFF55D71 |
| 0xF20A | name of the group of the edit record | 0xFFF55D02 |
| 0xF21A | list purpose: 0 normal, 1 choose alarm group, 2 choose alarm memory, 4 opened from GPS POSITION, 5 add from a received position | 0xFFF55953, 0xFFF55713 |
| 0xF21B / 0xF21C / 0xF21D | shown group / position in the group / source position of a move | 0xFFF55871, 0xFFF55657 |
| 0xF21E / 0xF21F | number of memories in the group / number of listed groups | 0xFFF559A0, 0xFFF55997 |
| 0xF220, 0xF260, 0xF26C | window cache: 4 names x16, 4 dates x3, 4 times x3 | 0xFFF55AF7 |
| 0xF27C[4] | item number of each visible row, 0xFF = empty | 0xFFF55C5C, 0xFFF55CC7 |
| 0xF280 | b7 edit record is a new memory | 0xFFF559C6 |
| 0xF281 | b7 add queued, b6 overwrite queued | 0xFFF5573B |
| 0xF282 | 31-byte copy for change detection | 0xFFF5592B |
| 0xD0FC[100] | order table: slot number of each list position | 0xFFF5B4AB |
| 0xD160[27] | start position of each group, 0xFF empty | 0xFFF5B4AB |
| 0xD187 / 0xD188 | group / index of the memory shown on the MEM page of GPS POSITION | 0xFFF56576 |
| 0xD189-0xD18B | GPS alarm source: type, group, index | 0xFFF56523 |
| 0xFF1E (13 B) / 0xFF2B | free-slot bitmap / number of stored memories | 0xFFF5B712, 0xFFF55D2C |
| 0xFC9A | packed coordinates 100 x 6 B, hemispheres as 2-bit array at 0xFEF2 | 0xFFF5C13E |
| 0x6932 | alarm area in 1/1000 minute | 0xFFF5B197 |
| 0x1288 / 0x128C / 0x128E | distance km x 10000 / metres / direction | 0xFFF5B1A0 |
| 0x1290 / 0x1298 | doubles: distance km / bearing in degrees | 0xFFF5B1A0 |
| EEPROM 0x1B61D | 100 records of 30 B (the edit record without the group byte) | 0xFFF5649F |
| EEPROM 0x1C1D5 | 26 group names of 16 B | 0xFFF5649F |
| 0xFFF87678 | row builder per list kind | 0xFFF55069 |
| 0xFFF8D390 | hidden-row masks of quick menu 6 | 0xFFF55848 |

## Interfaces

- Opened from the menu GPS pages, the GPS POSITION screen and the RX history (add a received position). The text and number editors are the general ones, with fields 0x15-0x18; this code supplies the check and OK callbacks.
- EEPROM access: `gps_mem_storage_access` takes a parameter block whose byte 0 selects the direct driver (0) or the request mailbox served by the main loop (not 0), through the tables 0xFFF87668 (write) and 0xFFF87670 (read).
- `own_position_changed_set` (0xFFF54D1B) is called after every change that can affect the alarm.
- No direct contact with another processor. Own positions come from the GPS/NMEA parser, received ones from the D-STAR slow data.

Missed entry points (code inside another function's range): 0xFFF5575D (row filter, see above); 0xFFF55FD4 latitude degrees/minutes/seconds text; 0xFFF560A5 latitude `mm.mm` text; 0xFFF5610E longitude seconds text; 0xFFF5621D longitude `mm.mm` text.

## Open questions

- `gps_clock_text` (0xFFF55F6A) has no caller and is in no table; it looks like an older version of a clock field.
- `gps_distance_to_target` and `gps_distance_to_target_2` are byte-identical. The reason for two copies is not visible.

## Functions

### GPS memory lists and edit page

- **`0xFFF552EC`** `gps_mem_overwrite_done` (`sub_FFF552EC`) — Finishes an overwrite after the storage job. If the edited group (0xF209) is not the shown group, the memory was moved to the end of that group, so the position becomes its last entry. Then reloads group, count and window and closes back to list 0x7B. [high]
- **`0xFFF55329`** `gps_group_window_row` (`sub_FFF55329`) — Returns which of the four visible rows (0xF27C) holds the selected group 0xF21B, or 0 when it is not visible. [high]
- **`0xFFF5534F`** `gps_group_name_edit_ok` (`sub_FFF5534F`) — OK callback of text editor field 0x16: copies the 16 characters to the row cache 0xF220 and to EEPROM (`gps_group_name_write`), sets the editor result to 4 (close) and returns 1. [high]
- **`0xFFF5537F`** `gps_group_name_edit_open` (`sub_FFF5537F`) — Opens the text editor for the name of the group under the cursor: field 0x16, 16 characters, OK callback 0xFFF5534F. Called from the screen-enter code 0xFFF3BA03. [high]
- **`0xFFF553A7`** `gps_mem_name_edit_ok` (`sub_FFF553A7`) — OK callback of text editor field 0x15: copies the entered text into the name of the edit record (0xF1F9). Nothing is stored yet. [high]
- **`0xFFF553C0`** `gps_mem_name_edit_open` (`sub_FFF553C0`) — Opens the text editor for the memory name: field 0x15, 16 characters, OK callback 0xFFF553A7. Called from 0xFFF3BA07. [high]
- **`0xFFF553E1`** `gps_mem_latitude_edit_ok` (`sub_FFF553E1`) — OK callback of the latitude editor: converts the typed digits with 0xFFF2DAAE and stores the packed latitude in the edit record at 0xF1EB. [high]
- **`0xFFF5540B`** `gps_mem_latitude_edit_open` (`sub_FFF5540B`) — Opens number editor field 0x17 for the latitude, in the style of Position Format (0xC34D), with range check 0xFFF2DD58 and OK callback 0xFFF553E1. [high]
- **`0xFFF55454`** `gps_mem_longitude_edit_ok` (`sub_FFF55454`) — OK callback of the longitude editor: converts the typed digits and stores the packed longitude at 0xF1EF. [high]
- **`0xFFF5547E`** `gps_mem_longitude_edit_open` (`sub_FFF5547E`) — Opens number editor field 0x18 for the longitude, with range check 0xFFF2DDAA and OK callback 0xFFF55454. [high]
- **`0xFFF554C7`** `gps_mem_date_step` (`sub_FFF554C7`) — Turns one date field of the edit record by dial steps. An unset date (0x99) first becomes today's date from the clock; otherwise the BCD bytes are converted to binary, stepped by 0xFFF2CCBC and converted back. A result of 2000-01-01 or 2099-12-31 is passed through the step routine once more with fixed arguments. An unset time is filled with the current time as well. Returns whether something changed. [high]
- **`0xFFF555B3`** `gps_mem_time_step` (`sub_FFF555B3`) — The same for hour, minute and second (0xF1F6-0xF1F8) with 0xFFF2CD5F. If the date is still unset it is filled with today's date, so a memory never has a time without a date. [high]
- **`0xFFF55657`** `gps_mem_move_begin` (`sub_FFF55657`) — Starts a move: remembers the source position (0xF21D = 0xF21C), rebuilds the rows and restarts the blink timer. Called when screen 0x7E opens. [high]
- **`0xFFF5566A`** `gps_mem_delete_selected` (`sub_FFF5566A`) — Deletes the memory under the cursor with `gps_mem_delete`, closes back to list 0x7B, takes the new count, limits the cursor position to the last entry and reloads the window. [high]
- **`0xFFF556B8`** `gps_mem_group_delete_all` (`sub_FFF556B8`) — Deletes all memories of the selected group. In the memory list (kind 2) the empty list is shown; in the list of non-empty groups (kind 6) the group disappears, so the cursor steps back to the previous group that still has entries. [high]
- **`0xFFF55713`** `gps_mem_edit_close` (`sub_FFF55713`) — Leaves the edit page: closes back to 0x7D and then one level more. For purpose 5 (add from a received position) it first ends the module with 0xFFF55051, because there is no list underneath. [high]
- **`0xFFF5572C`** `gps_mem_edit_cancel_yes` (`sub_FFF5572C`) — YES callback of the question "Cancel edit?" (set by 0xFFF20166): closes the edit page, sets result code 4 and returns 2. [high]
- **`0xFFF5573B`** `gps_mem_store_done_service` (`sub_FFF5573B`) — Runs when a GPS memory job of the storage task has ended: 0xF281 b7 leads to the "add done" step 0xFFF552A5, b6 to `gps_mem_overwrite_done`. [high]
- **`0xFFF5575A`** `gps_mem_load_selected_thunk` (`sub_FFF5575A`) — Three-byte jump to `gps_mem_edit_load`. The bytes after it (0xFFF5575D) are the real start of the quick menu row filter. [high]
- **`0xFFF557AE`** `gps_menu_row_conditions` (`sub_FFF557AE`) — Not a function of its own: the case bodies for rows 0x35-0x3D of the row filter that starts at 0xFFF5575D. Each case tests its mask bit and its extra condition (count not 0, group 1-26, new or existing record) and returns 1 to hide the row. [high]
- **`0xFFF5583B`** `gps_menu_row_default_case` (`sub_FFF5583B`) — Last case body of the same row filter: row 0x3E "Default" is hidden when bit 6 of the mask is set. [high]
- **`0xFFF55848`** `gps_menu_mask` (`sub_FFF55848`) — Returns the hidden-row mask for the current list kind: `0xFFF8D390[kind] | 0x3F`. [high]
- **`0xFFF5585A`** `gps_menu_available` (`sub_FFF5585A`) — Returns quick menu number 6 if at least one row is allowed for the current list kind (mask is not 0xFFFF), otherwise 0. [high]
- **`0xFFF55871`** `gps_menu_select_cursor_row` (`sub_FFF55871`) — Makes the row under the cursor (0x3420 & 3) the selected item before a menu action: a group for kinds 1 and 6, a memory for kind 2. [high]
- **`0xFFF5589B`** `gps_screen_kind` (`sub_FFF5589B`) — Maps the current screen number, and for page 0x26 the setting being edited (0x341E), to the list kind 0-12 of the table above. [high]
- **`0xFFF5592B`** `gps_mem_edit_changed` (`sub_FFF5592B`) — Returns 1 when an edit page is open (kind above 4) and the 31-byte edit record differs from its copy at 0xF282. Decides whether "Cancel edit?" is asked. [high]
- **`0xFFF55953`** `gps_list_purpose` (`sub_FFF55953`) — Returns 0xF21A, the reason why the GPS memory list was opened. [high]
- **`0xFFF5595C`** `gps_selected_group` (`sub_FFF5595C`) — Returns the selected group 0xF21B (0 = no group, 1-26 = A-Z). [high]
- **`0xFFF55965`** `gps_select_group_from_row` (`sub_FFF55965`) — Makes the group shown in window row `r1` the selected group (0xF21B = 0xF27C[r1]). [high]
- **`0xFFF55979`** `gps_select_group_from_alarm_row` (`sub_FFF55979`) — Sets the selected group in the alarm group list. `r1` = 0: the number in window row `r2` plus one, because that list has an extra first row; `r1` not 0: group 0. [high]
- **`0xFFF55997`** `gps_group_count` (`sub_FFF55997`) — Returns 0xF21F, the number of groups in the list. [high]
- **`0xFFF559A0`** `gps_mem_count_in_group` (`sub_FFF559A0`) — Returns 0xF21E, the number of memories in the selected group. [high]
- **`0xFFF559A9`** `gps_mem_position` (`sub_FFF559A9`) — Returns 0xF21C, the position of the selected memory inside its group. [high]
- **`0xFFF559B2`** `gps_select_mem_from_row` (`sub_FFF559B2`) — Makes the memory shown in window row `r1` the selected one (0xF21C = 0xF27C[r1]). [high]
- **`0xFFF559C6`** `gps_mem_edit_is_new` (`sub_FFF559C6`) — Returns 0xF280 b7: the edit record will be stored as a new memory. [high]
- **`0xFFF559D5`** `gps_cached_name_copy` (`sub_FFF559D5`) — Copies the 16-character cached name of window row `r2` (0xF220) to `r1`. [high]
- **`0xFFF559E7`** `gps_date_time_label` (`sub_FFF559E7`) — Writes the 19-character label `20yy/mm/dd hh:mm:ss` (10-character date, space, 8-character time) from BCD date `r2` and time `r3`. Used for memories without a name. [high]
- **`0xFFF55A13`** `gps_group_window_load` (`sub_FFF55A13`) — Counts the listed groups (27, or only the non-empty ones for kind 6, (No Group) always included) in 0xF21F and loads the names of the four groups whose numbers are already in the window 0xF27C; (No Group) gets a blank name. [high]
- **`0xFFF55A86`** `gps_group_rows_build` (`sub_FFF55A86`) — Row builder of kinds 1 and 6: writes item number, row kind, group letter with ':' and the name for four rows to the display page at 0x8FC. [high]
- **`0xFFF55AF7`** `gps_mem_window_load` (`sub_FFF55AF7`) — Reads the four visible memories of the group and fills the caches for names, local dates and local times. [high]
- **`0xFFF55B61`** `gps_mem_rows_build` (`sub_FFF55B61`) — Row builder of kind 2: each row shows the name of the memory, or its date and time when the name is blank. [high]
- **`0xFFF55BEF`** `gps_move_rows_build` (`sub_FFF55BEF`) — Row builder of kind 3 (move): only a branch to `gps_mem_rows_build`. [high]
- **`0xFFF55BF2`** `gps_view_rows_none` (`sub_FFF55BF2`) — Row builder of kind 4 (detail page): empty, because this page has no list rows. [high]
- **`0xFFF55BF3`** `gps_edit_rows_none` (`sub_FFF55BF3`) — Row builder of kind 5 (edit page): returns at once, the edit fields are drawn elsewhere. [high]
- **`0xFFF55BF4`** `gps_group_to_row` (`sub_FFF55BF4`) — Converts a group number to its list row: the same number for kind 1, the number of non-empty groups before it for kind 6, otherwise 0. [high]
- **`0xFFF55C27`** `gps_row_to_group` (`sub_FFF55C27`) — Inverse of `gps_group_to_row`: for kind 6 it walks over the groups and returns the n-th one that has memories. [high]
- **`0xFFF55C5C`** `gps_group_window_fill` (`sub_FFF55C5C`) — Chooses the four group numbers of the window page that contains group `r1`. Empty groups are left out for kind 6, purpose 1 adds the extra first row, unused rows get 0xFF. [high]
- **`0xFFF55CB0`** `gps_group_is_empty` (`sub_FFF55CB0`) — Returns 1 if group `r1` has no memories. Group 0 (No Group) never counts as empty. [high]
- **`0xFFF55CC7`** `gps_mem_window_fill` (`sub_FFF55CC7`) — Writes the four consecutive memory positions of the page containing `r1` to 0xF27C; numbers from 100 become 0xFF. [high]
- **`0xFFF55CF1`** `gps_mem_ui_init` (`sub_FFF55CF1`) — Branch to 0xFFF54F8D, which clears the "add queued" and "overwrite queued" flags in 0xF281. [high]
- **`0xFFF55CF4`** `gps_alarm_reset_default` (`sub_FFF55CF4`) — Sets the alarm source to OFF (0, 0, 0) with 0xFFF5BFA4 and has the alarm checked again. Used by the menu item Default (0xFFF38814, 0xFFF38DB3) and the reset step 0xFFF5450A. [high]
- **`0xFFF55D02`** `gps_mem_edit_load` (`sub_FFF55D02`) — Loads the selected memory with local time into the edit record 0xF1EB and the name of its group into 0xF20A. [high]
- **`0xFFF55D2C`** `gps_mem_has_free` (`sub_FFF55D2C`) — Returns 1 while fewer than 100 memories are stored (0xFF2B). [high]
- **`0xFFF55D37`** `gps_group_names_load4` (`sub_FFF55D37`) — Reads the names of up to four groups starting at group `r1` into the cache 0xF220; group 0 and numbers above 26 are skipped. [high]
- **`0xFFF55D71`** `gps_mem_record_clear` (`sub_FFF55D71`) — Sets a 31-byte record to empty: 0 degrees N, 0 degrees E, date and time 0x99, name 16 spaces, group 0. [high]
- **`0xFFF55DAF`** `gps_mem_store_request` (`sub_FFF55DAF`) — Copies the record, converts its local date and time to UTC (minus 0xC338 x 5 minutes) and queues storage job 6 with group, index and the insert flag. Returns whether it was accepted. [high]
- **`0xFFF55E08`** `gps_mem_read_local` (`sub_FFF55E08`) — Reads the memory (group, index) and converts date and time from UTC to local time. If the time is unset (0x99) the date is set to 0x99 as well. [high]
- **`0xFFF55E6A`** `gps_mem_move_commit` (`sub_FFF55E6A`) — Ends a move with `gps_mem_move` from 0xF21D to the cursor position, takes over the new position and reloads the list. [high]

### Position, time and area text

- **`0xFFF55E94`** `min_fraction_to_seconds` (`sub_FFF55E94`) — Converts four ASCII digits of a minute fraction into two digits of seconds (x 60 / 10000, rounded). Returns 1 and "00" when rounding gives 60, so that the caller can carry into the minutes. An empty string gives "00". [high]
- **`0xFFF55F00`** `minutes_to_hhmm_text` (`sub_FFF55F00`) — Adds the UTC offset to a time in minutes, wraps it into 0-1439 and writes it as `hhmm` digits. [high]
- **`0xFFF55F6A`** `gps_clock_text` (`sub_FFF55F6A`) — Writes the time of day kept at 0xB1A (UTC) with the UTC offset applied, with the prefix `UTC` when the offset is 0 and a blank prefix otherwise. No caller and no table entry: unused. [high]
- **`0xFFF560FE`** `latitude_text` (`sub_FFF560FE`) — Writes a latitude from ASCII digits as 10 characters: `dd°mm.mm'` + N/S for format 0 or `dd°mm'ss"` + N/S for format 1; dashes when there is no valid position. The two bodies are at 0xFFF55FD4 and 0xFFF560A5. [high]
- **`0xFFF56285`** `longitude_text` (`sub_FFF56285`) — The same for longitudes with three degree digits (11 characters, E/W). The two bodies are at 0xFFF5610E and 0xFFF5621D. [high]
- **`0xFFF56295`** `alarm_area_seconds_text` (`sub_FFF56295`) — Writes the alarm area in the minutes-and-seconds style, four digits `mmss`, from the digits `mmffff` (four fraction digits), limited to 59 minutes 59 seconds; dashes when not valid. [high]
- **`0xFFF56301`** `alarm_area_minutes_text` (`sub_FFF56301`) — Writes the alarm area in the decimal-minute style: copies the four digits, or dashes when not valid. [high]
- **`0xFFF56322`** `alarm_area_text` (`sub_FFF56322`) — Chooses between the two alarm area texts by the position format argument. [high]
- **`0xFFF56332`** `u16_minutes_to_digits` (`sub_FFF56332`) — Writes a number of 1/1000 minutes as five decimal digits followed by '0', so that it has the four fraction digits of the ASCII form. [high]
- **`0xFFF5637B`** `minutes_pack` (`sub_FFF5637B`) — Combines whole minutes and either hundredths or seconds into the u16 "minutes x 1000" of the packed form. [high]
- **`0xFFF563B5`** `minutes_unpack` (`sub_FFF563B5`) — Inverse of `minutes_pack`: splits the u16 into minutes and hundredths or minutes and seconds, depending on the format. [high]
- **`0xFFF5640D`** `position_pack` (`sub_FFF5640D`) — Builds a packed coordinate from editor numbers. Mode bit 1 selects seconds instead of hundredths, bit 0 also stores degrees and the hemisphere letter. [high]
- **`0xFFF56456`** `position_unpack` (`sub_FFF56456`) — Splits a packed coordinate into degrees, minutes, hundredths or seconds and hemisphere for the editor, with the same mode bits as `position_pack`. [high]

### GPS memory EEPROM access and alarm source

- **`0xFFF5649F`** `gps_mem_storage_access` (`sub_FFF5649F`) — Reads or writes one item in EEPROM. Parameter block: +0 use mailbox, +1 result, +2 write, +4 kind (0 = 30-byte record at 0x1B61D + n x 30, 3 = 16-byte group name at 0x1C1D5 + n x 16), +8 index, +0xC buffer. [high]
- **`0xFFF56523`** `gps_alarm_source_get` (`sub_FFF56523`) — Copies alarm type, group and index (0xD189-0xD18B) to three pointers with task switching locked, so that the three belong together. A NULL pointer is skipped. [high]
- **`0xFFF56558`** `gps_alarm_source_set_raw` (`sub_FFF56558`) — Stores alarm type, group and index under the same lock, without checking the alarm again. [high]
- **`0xFFF56576`** `gps_mem_page_get` (`sub_FFF56576`) — Returns group and index of the memory shown on the MEM page of the GPS POSITION screen (0xD187, 0xD188). [high]
- **`0xFFF56582`** `gps_mem_page_set` (`sub_FFF56582`) — Stores group and index of the MEM page memory; 0xFF, 0xFF means none. [high]

### Alarm geometry

- **`0xFFF5AFB2`** `gps_distance_to_target` (`sub_FFF5AFB2`) — Runs `gps_distance_direction_calc` for own and target position and copies the results: with flag 0 distance (0x1288) and direction (0x128E), otherwise only the metres (0x128C). Used by `calc_rx_station` (0xFFF54641). [high]
- **`0xFFF5AFE0`** `gps_distance_to_target_2` (`sub_FFF5AFE0`) — Byte-identical second copy of `gps_distance_to_target`, used by `calc_alarm_memory` and `calc_target` (0xFFF54755, 0xFFF5484A). [high]
- **`0xFFF5B00E`** `gps_group_area_check` (`sub_FFF5B00E`) — Group alarm. For source type 2 it converts the own position to 1/1000 minutes and compares it with every memory of the group (0 = all groups). Returns 1 as soon as latitude and longitude are both within the own position +/- the alarm area 0x6932. When the own longitude is beyond 90 degrees, negative longitudes are shifted by 360 degrees so that the 180-degree line does no harm. [high]
- **`0xFFF5B185`** `gps_distance_results_clear` (`sub_FFF5B185`) — Resets the working results at power-on: distance 0xFFFFFFFF, metres 0xFFFF, direction 0xFF. [high]
- **`0xFFF5B197`** `gps_alarm_area_set` (`sub_FFF5B197`) — Stores the Alarm Area (Group) setting in 0x6932, in 1/1000 minute. [high]
- **`0xFFF5B1A0`** `gps_distance_direction_calc` (`sub_FFF5B1A0`) — Converts two ASCII positions to arc minutes in double precision and calls the great-circle routine 0xFFF54111 for km and degrees (0x1290, 0x1298). With flag 0 it stores km x 10000 in 0x1288 and the direction in 16 steps, rounded to the nearest 22.5 degrees, in 0x128E (0xFF when the bearing is negative, i.e. both positions are the same). With flag 1 it limits the distance to 10 km and stores metres in 0x128C. [high]
- **`0xFFF5B3F8`** `lat_whole_minutes` (`sub_FFF5B3F8`) — Returns degrees x 60 + minutes of an ASCII latitude `ddmm`. [high]
- **`0xFFF5B41C`** `lon_whole_minutes` (`sub_FFF5B41C`) — Returns degrees x 60 + minutes of an ASCII longitude `dddmm`. [high]
- **`0xFFF5B448`** `four_digits_value` (`sub_FFF5B448`) — Returns the value of four ASCII digits (the minute fraction, 0-9999). [high]
- **`0xFFF5B46D`** `hemisphere_sign` (`sub_FFF5B46D`) — Returns +1 for 'N' or 'E' and -1 for every other letter. [high]
- **`0xFFF5B47E`** `dddmmfff_to_milliminutes` (`sub_FFF5B47E`) — Converts a signed number of the form degrees x 100000 + mmfff in place to 1/1000 arc minutes (degrees x 60000 + rest), the unit of the group check. [high]

### GPS memory store

- **`0xFFF5B49D`** `gps_group_name_write` (`sub_FFF5B49D`) — Writes the 16-character name of group `r1` (1-26) to EEPROM entry group - 1. [high]
- **`0xFFF5B4AB`** `gps_mem_order_insert` (`sub_FFF5B4AB`) — Inserts slot `r2` at index `r1` of group `r3`: shifts the order table 0xD0FC up, raises the starts of the later groups in 0xD160, marks the slot used and increments the count. It then asks for the table to be saved (0xFFF5C07A), but 0xFFF5649F ignores that kind of item, so nothing is written to EEPROM. [high]
- **`0xFFF5B56C`** `gps_mem_order_remove` (`sub_FFF5B56C`) — Removes entry (group, index) from the order table: closes the gap, puts 0xFF at the end, lowers the starts of later groups, sets the start to 0xFF if the group becomes empty and frees the slot. [high]
- **`0xFFF5B624`** `gps_mem_delete` (`sub_FFF5B624`) — Deletes one memory and corrects everything that refers to it: the group alarm is checked again, the alarm source and the MEM page either lose the memory or have their index lowered by one. [high]
- **`0xFFF5B651`** `gps_mem_delete_group` (`sub_FFF5B651`) — Deletes all memories of a group in one go: frees their slots, moves the rest of the order table down, corrects the group starts, and clears alarm source and MEM page if they pointed into the group. [high]
- **`0xFFF5B712`** `gps_mem_clear_all` (`sub_FFF5B712`) — Clears the store: order table and group starts 0xFF, all slots free, count 0. [high]
- **`0xFFF5B74F`** `gps_mem_move` (`sub_FFF5B74F`) — Moves an entry inside its group from index `r2` to `r3` in the order table and lets alarm source and MEM page follow it (0xFFF5C2BF). Returns the new index. [high]
- **`0xFFF5B846`** `longitude_digits_pack` (`sub_FFF5B846`) — Converts ASCII longitude `dddmmfff.` + hemisphere (byte 9) to the packed 4-byte form; the fourth fraction digit is dropped. [high]
- **`0xFFF5B899`** `latitude_digits_pack` (`sub_FFF5B899`) — Converts ASCII latitude `ddmmfff.` + hemisphere (byte 8) to the packed 4-byte form; the fourth fraction digit is dropped. [high]
- **`0xFFF5B8E1`** `longitude_unpack_digits` (`sub_FFF5B8E1`) — Converts a packed longitude to ten ASCII characters: three degree digits, five digits of 1/1000 minutes, '0' and the hemisphere letter. [high]
