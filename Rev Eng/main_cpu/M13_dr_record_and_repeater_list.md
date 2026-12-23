# DR selection record, call sign helpers and the repeater list store

DR (D-STAR Repeater) mode works with two choices: FROM, the access repeater, and TO, the destination. This part holds the lowest layer of that feature. It owns the DR record (one structure with both choices), keeps it correct when the repeater list or the Your Call Sign memory changes underneath it, and builds the four-call D-STAR routing (UR, R1, R2) from it. The user interface on top is described in M11_dr_from_to_selection.md.

The second half is the repeater list itself: up to 900 repeaters in 25 groups, stored in EEPROM with an order table and a set of RAM caches that make "next usable repeater" searches fast. Between the two sit small helpers for 8-character call signs that are used all over the firmware, among them the 7-bit packing.

## How it works

### From FROM and TO to call signs

`dr_build_call_signs` (0xFFF5785E) gives the calls that go into the operating record and from there into the transmitted header:

| TO type | UR | Comes from |
|---|---|---|
| 0 local CQ | `CQCQCQ` | - |
| 1 gateway CQ | `/` + 6 characters of the destination call + its module letter | TO repeater record |
| 2 Your Call Sign | the stored call | memory 0-199 |
| 3 / 4 RX / TX history | the call kept at 0xF709 | history entry |
| 5 direct input (UR) | the typed call; blank or CQCQCQ is used as it is | record +0x4B |
| 6 direct input (RPT) | `/` + call + module, unless it already starts with `/` or is `CQCQCQ` | record +0x53 |

- R1 is the call of the FROM repeater.
- R2 is its gateway call when there is one (8th character `G`) and the destination needs it; for a local `CQCQCQ` R2 is blank.
- When the FROM repeater has no call sign (a simplex or FM entry) R1 and R2 are both blank.
- When the RX>CS overlay is active (M13_rx_to_call_sign.md) its call replaces UR.

The type actually used can differ from the one selected (`dr_to_effective_type`): with a FROM repeater that has no gateway, types 1 and 6 and any call starting with `/` fall back to local CQ. This is how the display knows to show a destination as not possible.

### Keeping the record valid

The record holds list positions, and positions shift. Every change of a list therefore calls a correction routine:

| Event | FROM | TO |
|---|---|---|
| repeater deleted | `dr_from_after_delete` | `dr_to_after_repeater_delete` |
| repeater moved, added or put in another group | `dr_from_after_move` | `dr_to_after_repeater_move` |
| Your Call Sign deleted | - | `dr_to_after_your_delete` |
| Your Call Sign inserted or moved | - | 0xFFF57772 (merged into the previous one) |
| USE(FROM) flag changed | `dr_use_flags_update` | same |

Add and move leave their old and new position in 0x4338/0x433A (0xFFFF = new entry), so the correction can be done later in the main loop.

At power-on and after cloning `dr_from_revalidate` checks whether the stored position still contains the call sign saved in the record and can still be used as access repeater. If either is not the case, it searches from position 0. Repeaters with USE(FROM) = YES are preferred.

### Repeater list storage

```mermaid
flowchart LR
 P["list position 0-899"] -->|"order table 0xC799"| S["slot 0-899"]
 S --> R["EEPROM record 52 B at 0xB6CB"]
 S --> C["RAM caches: packed call, flags"]
 S -->|"u16 gateway index 0x436E"| G["gateway call 7 B at 0x16D9B"]
```

- Slots never move; only the order table does. Groups are consecutive parts of the order table, with their first positions at 0xCEA1 (0xFFFF = empty group).
- Gateway calls are stored once and shared: many repeaters of one site have the same gateway. `gateway_find` looks for an existing entry by a one-byte sum first and reads EEPROM only for candidates; an entry is freed when its last user is gone.
- When a repeater has no call sign the cached "packed call" is `*` followed by its frequency.
- Add and overwrite run in the storage task (job type 5, `repeater_edit_execute`), because they need several EEPROM writes. Delete, move and flag changes are done directly.

"Usable as access repeater" (bitmap 0x6383) means: frequency inside one of the four bands, and either duplex is set or the entry has no call sign.

### Packed call signs

Eight 7-bit characters in 7 bytes, most significant bit first: byte 0 = c0 << 1 | c1 >> 6, byte 1 = c1 << 2 | c2 >> 5, and so on up to byte 6 = c6 << 7 | c7. The same form is used in the operating records, the repeater and history caches and the EEPROM.

## Key data

DR record at 0xD05C, reached through the pointer at 0x0FC0:

| Offset | Meaning |
|---|---|
| +2 | cleared at reset |
| +3 | focus: 0 FROM, 1 TO |
| +4 | FROM type |
| +5 | u16 FROM list position, 0xFFFF none |
| +7 | 63-byte copy of the FROM repeater (call at +0x29, gateway at +0x31) |
| +0x10 | USE(FROM) flag of FROM |
| +0x43 | FROM group |
| +0x46 | TO type |
| +0x48 | TO: Your Call Sign index, 0xFF none |
| +0x49 | TO: u16 repeater position, 0xFFFF none |
| +0x4B / +0x53 | last direct input UR / RPT |
| +0x5B | 63-byte copy of the TO repeater; its name (+0x65) and call (+0x7D) fields also hold the TO text for the other types |
| +0x64 | USE(FROM) flag of the TO repeater |
| +0x97 | TO group |

Repeater record in RAM (63 B):

| Offset | Meaning |
|---|---|
| +0 / +4 | frequency / offset, u32 Hz |
| +8 | b7-6 duplex, b3-2 accuracy of the position |
| +9 | USE(FROM) |
| +0xA / +0x1A | name 16 / sub name 8 |
| +0x22 / +0x2A | call sign 8 / gateway call 8 |
| +0x32 / +0x36 | packed latitude / longitude |
| +0x3A | UTC offset, 0x7FFF not set |
| +0x3C | group |
| +0x3D | u16 gateway index, 0xFFFF none |

| Address | Meaning | Evidence |
|---|---|---|
| 0xC799 | order table u16[900] | 0xFFF595CA |
| 0xCEA1 | first position of each group, u16[25] | 0xFFF58F90 |
| 0xCED3 | USE(FROM) bitmap by slot | 0xFFF58C82 |
| 0x436C / 0x436A | number of repeaters / copy of it | 0xFFF58AF2 |
| 0x436E | gateway index per slot | 0xFFF58E39 |
| 0x4A76 | packed call per slot, 7 B, or `*` + frequency | 0xFFF5934D |
| 0x6312 | free slots | 0xFFF59251 |
| 0x6383 | usable as access repeater | 0xFFF58D4D |
| 0x63F4 | has a gateway | 0xFFF58D65 |
| 0x6465 | the repeater call equals its gateway call in the first 7 characters | 0xFFF596E2 |
| 0x64D6 / 0x6547 | free gateway entries / one-byte sum per gateway | 0xFFF592AE |
| 0x4338 / 0x433A | old / new position of the last edit | 0xFFF57A26 |
| 0xF709 | call taken from RX or TX history for TO | 0xFFF571A2 |
| 0xFFF87690 | bands: 30 kHz-100 MHz, 100-200, 400-500, 1200-1400 MHz | 0xFFF591D5 |
| EEPROM 0xB6CB, 0x16D9B | 900 records x52, 900 gateway calls x7 | 0xFFF50768 |

## Interfaces

- In: DR user interface (0xFFF4Cxxx-0xFFF4Dxxx), repeater list screens (0xFFF50xxx-0xFFF51xxx), RX>CS, clone merge (0xFFF52319, 0xFFF52343, 0xFFF52433), name search.
- Out: `rpt_record_access` (0xFFF50768) for all EEPROM access, the near-repeater coordinates (0xFFF5C70C, 0xFFF5C73E), the storage task queue.
- No direct contact with another processor. The calls built here go to the DV DSP with the transmit header.

Missed entry points in this range: 0xFFF571DE (set FROM type), 0xFFF5722F (FROM call text), 0xFFF57245 (FROM name text), 0xFFF57772 (TO index after a Your Call Sign insert or move, called by 0xFFF4D2AB), 0xFFF57845 (check FROM if asked, then TO), 0xFFF58E5C and 0xFFF58ECF (name and call by slot), 0xFFF58F06 (position accuracy by slot), 0xFFF58F27 (slot to list position), 0xFFF597FB (queue the edit job), 0xFFF59865 (count groups that have matching entries) and 0xFFF598E7 (first matching entry of a group).

## Open questions

- 0xFB4-0xFBC, 0x433C-0x4342 and 0xF72B are only touched by functions that nothing calls (0xF72B is also cleared at power-on). They look like remains of an earlier design; their purpose is unknown.
- `gateway_find` only looks at gateway entries with an index below the number of repeaters. After many deletions a gateway with a higher index would be stored a second time. That costs nothing but space.

## Functions

### DR record: setup and searches

- **`0xFFF56FD5`** `dr_record_init` (`sub_FFF56FD5`) — Resets the DR record: focus FROM, no FROM and TO positions, both 63-byte repeater copies empty, TO = `CQCQCQ`. With `r1` not 0 the last direct-input texts are blanked too. [high]
- **`0xFFF57053`** `dr_unused_ptrs_set` (`sub_FFF57053`) — Stores its three 32-bit arguments (`r1`, `r2`, `r3`) into `0x0FB4`, `0x0FB8` and `0x0FBC`, immediately before the DR record pointer `0x0FC0` bound by `dr_record_bind`. Unused: no caller, no ROM pointer, and nothing reads those words. [med]
- **`0xFFF57060`** `dr_record_bind` (`sub_FFF57060`) — Stores the address of the DR record in 0x0FC0; the reset code passes 0xD05C. [high]
- **`0xFFF57069`** `dr_unused_433c_flag_get` (`sub_FFF57069`) — Returns byte `+0` (`0x433C`) of an unused 14-byte struct at `0x433C`–`0x4349` (between `repeater_move_note` and `search_result_ur_ptr`). No caller or ROM pointer found. [med]
- **`0xFFF57072`** `dr_unused_433e_word_get` (`sub_FFF57072`) — Returns 16-bit field `+2` (`0x433E`, indexed from `0x433C`) of the unused struct at `0x433C`. No caller or ROM pointer found. [med]
- **`0xFFF5707B`** `dr_unused_4340_word_get` (`sub_FFF5707B`) — Returns 16-bit field `+4` (`0x4340`, indexed from `0x433C`) of the unused struct at `0x433C`. No caller or ROM pointer found. [med]
- **`0xFFF57084`** `dr_unused_4342_buf_ptr` (`sub_FFF57084`) — Returns pointer `0x4342` (field `+6`, 8 bytes before `0x434A`, sized for an 8-character call sign) of the unused struct at `0x433C`. No caller or ROM pointer found. [med]
- **`0xFFF5708B`** `dr_unused_433c_flag_set` (`sub_FFF5708B`) — Stores `r1` in byte `+0` (`0x433C`) of the unused struct at `0x433C`, counterpart of `dr_unused_433c_flag_get`. No caller or ROM pointer found. [med]
- **`0xFFF57094`** `repeater_find_usable` (`sub_FFF57094`) — Searches from position `*r1` in direction `r4` for a repeater that can be the access repeater, until it returns to position `*r2`. Stack arguments: require group `*r3`, and ignore the USE(FROM) flag. Returns 1 and the position and group when found. [high]
- **`0xFFF570FC`** `your_call_find_selectable` (`sub_FFF570FC`) — Searches the Your Call Sign memory from index `*r1` for a call that can be chosen as TO, returning 1 when found or 0 if none. With `r3` = 0 (no gateway) entries starting with `/` are passed over. [high]
- **`0xFFF57144`** `repeater_find_gateway` (`sub_FFF57144`) — Searches for a repeater that has a gateway, i.e. can be a gateway CQ destination, in the whole list or inside group `r3`, returning 1 when found or 0 if none. Same position/stop scheme as `repeater_find_usable`. [high]
- **`0xFFF571A2`** `dr_to_history_call_set` (`sub_FFF571A2`) — Stores the 8-character call taken from the RX or TX history at 0xF709 for TO types 3 and 4. [high]

### DR record: FROM

- **`0xFFF571AF`** `dr_focus_get` (`sub_FFF571AF`) — Returns which line is selected: 0 FROM, 1 TO. [high]
- **`0xFFF571BA`** `dr_focus_toggle` (`sub_FFF571BA`) — Switches the selected line between FROM and TO and tail-calls 0xFFF57845(0) to check TO again, returning its boolean result. [high]
- **`0xFFF571D3`** `dr_from_type_get` (`sub_FFF571D3`) — Returns the FROM type (record +4). The setter at 0xFFF571DE is merged into this function. [high]
- **`0xFFF571E9`** `dr_from_group_get` (`sub_FFF571E9`) — Returns the group of the FROM repeater (record +0x43). [high]
- **`0xFFF571F5`** `dr_from_group_set` (`sub_FFF571F5`) — Stores the group of the FROM repeater. [high]
- **`0xFFF57201`** `dr_from_index_get` (`sub_FFF57201`) — Returns the list position of the FROM repeater (record +5), 0xFFFF for none. [high]
- **`0xFFF5720E`** `dr_from_index_set` (`sub_FFF5720E`) — Stores the list position of the FROM repeater without loading its data. [high]
- **`0xFFF5721B`** `dr_from_record_load` (`sub_FFF5721B`) — Loads the 63-byte repeater record for the FROM position into the DR record. The text getters 0xFFF5722F (call) and 0xFFF57245 (name) follow inside the same IDA function. [high]
- **`0xFFF5725D`** `dr_from_frequency` (`sub_FFF5725D`) — Returns the frequency of the FROM repeater in Hz. [high]
- **`0xFFF5726A`** `dr_from_use_flag` (`sub_FFF5726A`) — Returns the USE(FROM) flag in the FROM copy (record +0x10). [high]
- **`0xFFF57275`** `dr_from_mismatch` (`sub_FFF57275`) — Returns 1 when the FROM position is no longer good: outside the list, not usable as access repeater, or holding another call sign than the copy in the record. [high]
- **`0xFFF572B9`** `dr_from_revalidate` (`sub_FFF572B9`) — Repairs FROM. If position and call still match and the entry is usable it is kept, whatever its USE(FROM) flag says. Otherwise it looks from position 0 for the first usable repeater with USE(FROM) on, then for any usable one. Loads the record, or sets 0xFFFF and returns 1 if there is none. [high]
- **`0xFFF57360`** `dr_from_after_delete` (`sub_FFF57360`) — After the repeater at position `r1` was deleted: clears FROM (0xFFFF, group 0) if it was that one, lowers the position by one if it was behind it. [high]
- **`0xFFF5739C`** `dr_from_after_move` (`sub_FFF5739C`) — After a move from 0x4338 to 0x433A: lets the FROM position follow the moved entry or shifts it by one. [high]
- **`0xFFF573DD`** `dr_from_has_gateway` (`sub_FFF573DD`) — Returns 1 if the FROM repeater has a call sign and a gateway call ending in `G`. [high]

### DR record: TO

- **`0xFFF57405`** `dr_to_type_get` (`sub_FFF57405`) — Returns the TO type 0-6 (record +0x46); 20 callers. [high]
- **`0xFFF57411`** `dr_to_type_set` (`sub_FFF57411`) — Stores the TO type without rebuilding text and call. [high]
- **`0xFFF5741D`** `dr_to_group_get` (`sub_FFF5741D`) — Returns the group of the TO repeater (record +0x97). [high]
- **`0xFFF57429`** `dr_to_group_set` (`sub_FFF57429`) — Stores the group of the TO repeater. [high]
- **`0xFFF57435`** `dr_to_repeater_index_get` (`sub_FFF57435`) — Returns the list position of the destination repeater (record +0x49). [high]
- **`0xFFF57443`** `dr_to_repeater_index_set` (`sub_FFF57443`) — Stores the list position of the destination repeater. [high]
- **`0xFFF57451`** `dr_to_your_index_get` (`sub_FFF57451`) — Returns the Your Call Sign index of TO (record +0x48). [high]
- **`0xFFF5745D`** `dr_to_your_index_set` (`sub_FFF5745D`) — Stores the Your Call Sign index of TO. [high]
- **`0xFFF57469`** `dr_to_record_rebuild` (`sub_FFF57469`) — Fills call and name of TO according to the type: `CQCQCQ`, the repeater record, call and name from the Your Call Sign memory, the history call 0xF709, or one of the direct-input texts. Types without a name get 16 spaces. [high]
- **`0xFFF57583`** `dr_to_call_copy` (`sub_FFF57583`) — Copies up to 8 characters of the TO call sign to `r1`. [high]
- **`0xFFF57599`** `dr_to_name_copy` (`sub_FFF57599`) — Copies up to 16 characters of the TO name to `r1`. [high]
- **`0xFFF575B1`** `dr_to_effective_type` (`sub_FFF575B1`) — Returns the type that can really be used. Without a gateway at the FROM repeater, types 1 and 6 and history or memory calls starting with `/` become 0; type 1 also becomes 0 when the destination repeater has no gateway or no call. With no FROM frequency the type is returned unchanged. [high]
- **`0xFFF57629`** `dr_to_not_allowed` (`sub_FFF57629`) — Returns 1 if the selected TO type is not the effective one, so the destination cannot be reached from this FROM repeater. [high]
- **`0xFFF5763B`** `dr_to_revalidate` (`sub_FFF5763B`) — Replaces the TO type by the effective one and rebuilds the text when they differ. Does nothing while FROM has no frequency. [high]
- **`0xFFF57661`** `dr_to_after_repeater_delete` (`sub_FFF57661`) — After a repeater was deleted: lowers the destination position, or clears it and falls back to local CQ if type 1 used exactly that repeater. [high]
- **`0xFFF576AD`** `dr_to_after_repeater_move` (`sub_FFF576AD`) — After a repeater was moved or edited: follows the entry. If the edited repeater has no gateway any more, the next one with a gateway in the whole list is taken (the group is passed to the search, but its group flag is 0), and without one type 1 falls back to local CQ. [high]
- **`0xFFF5772B`** `dr_to_after_your_delete` (`sub_FFF5772B`) — After Your Call Sign `r1` was deleted: corrects the index, or falls back to local CQ if it was the selected one. The IDA function also contains 0xFFF57772, which does the same after an insert or move. [high]
- **`0xFFF577E2`** `dr_direct_ur_ptr` (`sub_FFF577E2`) — Returns the address of the last direct-input UR call (record +0x4B). [high]
- **`0xFFF577EE`** `dr_direct_rpt_ptr` (`sub_FFF577EE`) — Returns the address of the last direct-input RPT call (record +0x53). [high]
- **`0xFFF577FA`** `dr_from_use_flag_set` (`sub_FFF577FA`) — Stores the USE(FROM) flag in the FROM copy. [high]
- **`0xFFF57805`** `dr_to_use_flag_set` (`sub_FFF57805`) — Stores the USE(FROM) flag in the TO copy (record +0x64). [high]
- **`0xFFF57811`** `dr_use_flags_update` (`sub_FFF57811`) — After the USE(FROM) flag of the positions `r1` to `r2` was changed: updates the copies in the DR record if FROM or a type 1 TO lies in that range. [high]
- **`0xFFF5785E`** `dr_build_call_signs` (`sub_FFF5785E`) — Builds UR, R1 and R2 at the three addresses in the table `r1`, following the rules at the top of this page. All three are blank when there is no valid FROM repeater. [high]
- **`0xFFF57A26`** `repeater_move_note` (`sub_FFF57A26`) — Stores old and new list position of the last edit in 0x4338 and 0x433A for the correction routines. [high]

### Call sign helpers

- **`0xFFF57A31`** `call_equal_module_a` (`sub_FFF57A31`) — Compares two call signs and returns 1 if the first 7 characters are equal and the module letters match in the sense of `module_equal`, else 0. [high]
- **`0xFFF57A58`** `module_equal` (`sub_FFF57A58`) — Compares two module letters and returns 1 if equal (blank and `A` count as the same), else 0. [high]
- **`0xFFF57A78`** `call_is_blank` (`sub_FFF57A78`) — Returns 1 if the 8 characters are all spaces. [high]
- **`0xFFF57A8A`** `call_is_cq` (`sub_FFF57A8A`) — Returns 1 if the call is `CQCQCQ`. [high]
- **`0xFFF57A9C`** `call_is_gateway` (`sub_FFF57A9C`) — Returns 1 if the 8th character is `G`. [high]
- **`0xFFF57AA5`** `call_is_direct` (`sub_FFF57AA5`) — Returns 1 if the text is `DIRECT`, which D-STAR headers carry in the repeater fields of a simplex call. [high]
- **`0xFFF57AB7`** `slash_call_to_normal` (`sub_FFF57AB7`) — Turns `/CALLSN m` back into a repeater call: 6 characters after the slash, a space and the module letter. [high]
- **`0xFFF57ACD`** `call_to_slash` (`sub_FFF57ACD`) — Turns a repeater call into a route: `/`, the first 6 characters and the module letter. Works in place as well. [high]
- **`0xFFF57AF7`** `message_is_blank` (`sub_FFF57AF7`) — Returns 1 if a 20-character D-STAR message is all spaces. [high]
- **`0xFFF57B0A`** `call_pack_7bit` (`sub_FFF57B0A`) — Packs 8 characters of 7 bits into 7 bytes, first character in the high bits; 25 callers. [high]
- **`0xFFF57B6D`** `call_unpack_7bit` (`sub_FFF57B6D`) — Unpacks 7 bytes into 8 characters, inverse of `call_pack_7bit`; 34 callers. [high]
- **`0xFFF57BD6`** `quadrant_store` (`sub_FFF57BD6`) — Stores the hemispheres of a position as a 2-bit number in the array `r1`: 0 NE, 1 NW, 2 SE, 3 SW. Used for the packed GPS memory and repeater coordinates. [high]
- **`0xFFF57BF7`** `quadrant_lat_sign` (`sub_FFF57BF7`) — Returns -1 for a southern position (values 2, 3) in the 2-bit array, otherwise 1. [high]
- **`0xFFF57C08`** `quadrant_lon_sign` (`sub_FFF57C08`) — Returns -1 for a western position (values 1, 3) in the 2-bit array, otherwise 1. [high]

### Repeater list: access by list position

- **`0xFFF58AF2`** `repeater_cache_load_all` (`sub_FFF58AF2`) — Power-on: clears all RAM caches, reads the order table and then record and gateway call of every listed repeater, and fills the caches with `repeater_cache_update`. Consecutive repeaters with the same gateway index read the gateway call only once. [high]
- **`0xFFF58C34`** `repeater_list_init` (`sub_FFF58C34`) — Loads the caches, gives the call and gateway tables to the name search (`search_init`), clears 0xF72B and returns 1. [high]
- **`0xFFF58C53`** `repeater_count` (`sub_FFF58C53`) — Returns the number of repeaters (0x436C). [high]
- **`0xFFF58C5C`** `repeater_count_recalc` (`sub_FFF58C5C`) — Counts the entries of the order table up to the first empty one, stores the count in 0x436C and returns it; used after the clone merge rewrote the table. [high]
- **`0xFFF58C80`** `repeater_count_thunk` (`sub_FFF58C80`) — Two-byte branch to `repeater_count`, returning the repeater count (0x436C). [high]
- **`0xFFF58C82`** `repeater_use_flag` (`sub_FFF58C82`) — Returns the USE(FROM) flag of list position `r1`. [high]
- **`0xFFF58C9A`** `repeater_use_flag_set` (`sub_FFF58C9A`) — Sets or clears the USE(FROM) flag of one list position and updates the DR record copies. [high]
- **`0xFFF58CD1`** `repeater_group_use_flag_set` (`sub_FFF58CD1`) — Sets or clears USE(FROM) for a whole group. It is only switched on for entries usable as access repeater. Returns 0 if at least one entry was changed, otherwise 1. [high]
- **`0xFFF58D4D`** `repeater_is_access` (`sub_FFF58D4D`) — Returns 1 if the entry can be used as access repeater (bitmap 0x6383). [high]
- **`0xFFF58D65`** `repeater_has_gateway` (`sub_FFF58D65`) — Returns 1 if the entry has a call sign and a gateway call ending in `G` (bitmap 0x63F4). [high]
- **`0xFFF58D7D`** `repeater_call_blank` (`sub_FFF58D7D`) — Returns 1 if the entry has no call sign, i.e. its cache starts with `*`. [high]
- **`0xFFF58D9A`** `repeater_frequency_read` (`sub_FFF58D9A`) — Reads and returns the frequency of slot `r1` from EEPROM (field 8). [high]
- **`0xFFF58DB5`** `repeater_frequency_at` (`sub_FFF58DB5`) — Reads the frequency for a list position, 0xFFFFFFFF if the position is empty. Unused: no caller found. [high]
- **`0xFFF58DD4`** `repeater_cached_frequency` (`sub_FFF58DD4`) — Returns the frequency that the call cache holds for entries without a call sign, 0 for all others. [high]
- **`0xFFF58E07`** `repeater_frequency_write` (`sub_FFF58E07`) — Calls the EEPROM access for field 8 with the write flag set. According to its description in M12 field 8 is read only, and the only caller is the unused `repeater_frequency_set_at`. [med]
- **`0xFFF58E22`** `repeater_frequency_set_at` (`sub_FFF58E22`) — Translates a list position to a slot and calls `repeater_frequency_write`. Unused: no caller found. [high]
- **`0xFFF58E39`** `repeater_gateway_index` (`sub_FFF58E39`) — Returns the gateway table index of list position `r1`. [high]
- **`0xFFF58E4E`** `repeater_name_read` (`sub_FFF58E4E`) — Reads the 16-character name of list position `r2` from EEPROM and returns the `rpt_record_access` status byte. The variant at 0xFFF58E5C takes a slot number. [high]
- **`0xFFF58E7A`** `repeater_subname_read` (`sub_FFF58E7A`) — Reads the 8-character sub name of list position `r2` from EEPROM. [high]
- **`0xFFF58EA6`** `repeater_call_text` (`sub_FFF58EA6`) — Unpacks the call sign of list position `r2` from the cache, or gives 8 spaces if there is none. The variant at 0xFFF58ECF takes a slot number. [high]
- **`0xFFF58EEF`** `repeater_gateway_text` (`sub_FFF58EEF`) — Reads the gateway call that belongs to list position `r2`. 0xFFF58F06 (position accuracy) and 0xFFF58F27 (slot to list position) follow inside the same IDA function. [high]
- **`0xFFF58F53`** `repeater_group_of` (`sub_FFF58F53`) — Returns the group of a list position: the last group that starts at or before it. Positions beyond the end give 0x19. [high]
- **`0xFFF58F84`** `repeater_group_start` (`sub_FFF58F84`) — Returns the first list position of group `r1`, 0xFFFF if it is empty. [high]
- **`0xFFF58F90`** `repeater_group_size` (`sub_FFF58F90`) — Returns the number of repeaters in a group: distance to the next group that is not empty, or to the end of the list. [high]
- **`0xFFF58FDE`** `repeater_record_load` (`sub_FFF58FDE`) — Reads the full record of list position `r2` (shown as `in_R2` by Ghidra) into `r1`, adds the gateway call and group number to fill the 63-byte RAM form, and returns the group number. [high]

### Repeater list: changes

- **`0xFFF5901C`** `repeater_store_request` (`sub_FFF5901C`) — Counts the job (`job_pending_inc` 3) and queues add or overwrite of a repeater for the storage task. The queue call goes through 0xFFF597FB, which IDA merged into `repeater_record_write`. [high]
- **`0xFFF59035`** `repeater_delete` (`sub_FFF59035`) — Deletes the entry at position `r1`: closes the gap in the order table, frees slot and caches, corrects FROM and TO. [high]
- **`0xFFF5906F`** `repeater_record_clear` (`sub_FFF5906F`) — Presets a 63-byte record: texts blank, frequency, offset and flags 0, position 0 N 0 E, UTC offset 0x7FFF, group 0, no gateway. [high]
- **`0xFFF590E4`** `repeater_record_load_or_clear` (`sub_FFF590E4`) — Loads the record of a list position or presets an empty one if the position is not used. Unused: no caller found. [high]
- **`0xFFF5910A`** `repeater_list_erase` (`sub_FFF5910A`) — Reset: empties order table and group starts (0xFF), clears the USE(FROM) bitmap and writes the order table to EEPROM. [high]
- **`0xFFF59139`** `repeater_move` (`sub_FFF59139`) — Moves the entry from position `r1` to `r2` inside the order table, notes both positions and corrects FROM and TO. Returns the final position. [high]
- **`0xFFF591D5`** `repeater_band_index` (`sub_FFF591D5`) — Returns the band 0-3 of a frequency from table 0xFFF87690, or 5 if it lies in none of them. [high]
- **`0xFFF591FD`** `repeater_frequency_valid` (`sub_FFF591FD`) — Returns 1 if the frequency lies in one of the four repeater bands. [high]
- **`0xFFF59206`** `bitmap_first_set_900` (`sub_FFF59206`) — Returns the first set bit of a 900-bit map (113 bytes, only 4 bits used in the last), 0xFFFF if none. [high]
- **`0xFFF59251`** `repeater_free_slot` (`sub_FFF59251`) — Returns the first free repeater slot, 0xFFFF when 900 repeaters are stored. [high]
- **`0xFFF5926D`** `gateway_free_slot` (`sub_FFF5926D`) — Returns the first free entry of the gateway call table (bitmap 0x64D6). [high]
- **`0xFFF59275`** `gateway_other_user` (`sub_FFF59275`) — Looks for another slot than `r2` that uses gateway index `r1`; returns 0xFFFF if there is none, so the entry can be freed. [high]
- **`0xFFF592AE`** `gateway_find` (`sub_FFF592AE`) — Searches the gateway table for call `r1`. Entries with the wrong one-byte sum are skipped, the others are read from EEPROM and compared. Returns the index or 0xFFFF. [high]
- **`0xFFF5934D`** `repeater_cache_update` (`sub_FFF5934D`) — Updates all RAM caches for one slot from its record and gateway call: slot used, packed call or `*` + frequency, coordinates, "access" flag, "gateway" flag, "same station as gateway" flag, gateway index and one-byte sum. [high]
- **`0xFFF5945E`** `repeater_cache_clear` (`sub_FFF5945E`) — Frees a slot: clears its flags, coordinates and USE(FROM) bit, and frees the gateway entry if no other repeater uses it. [high]
- **`0xFFF594E1`** `repeater_order_remove` (`sub_FFF594E1`) — Removes a position from the order table: closes the gap, lowers the starts of the later groups, marks the group empty if this was its last entry, and writes the changed part of the table to EEPROM. [high]
- **`0xFFF595AA`** `repeater_order_remove_at` (`sub_FFF595AA`) — The same with the group found from the position. Ignored if the position is beyond the end. [high]
- **`0xFFF595CA`** `repeater_order_insert` (`sub_FFF595CA`) — Inserts slot `r2` at position `r1` (at most the end) of group `r3`: shifts the table and the later group starts, writes the changed part to EEPROM and returns the position. 0xFFFF as position means the end of the group. [high]
- **`0xFFF596B1`** `repeater_change_group` (`sub_FFF596B1`) — If an edited repeater got another group, removes it and inserts it at the end of the new group. Returns the resulting position. [high]
- **`0xFFF596E2`** `gateway_station_mismatch` (`sub_FFF596E2`) — Returns 0 if list position `r1` is a repeater whose first 7 characters equal the packed call `r2` and also equal its own gateway call; otherwise 1. [high]
- **`0xFFF59733`** `is_gateway_station` (`sub_FFF59733`) — Returns bitmap 0x6465 for slot `r1`: the repeater call equals its gateway call apart from the last character. [high]
- **`0xFFF59742`** `gateway_text_read` (`sub_FFF59742`) — Reads the gateway call with index `r2` as 8 characters; an index from 900 gives spaces. [high]
- **`0xFFF59771`** `repeater_order_write_all` (`sub_FFF59771`) — Writes the complete order table (1800 bytes) to EEPROM. [high]
- **`0xFFF59793`** `gateway_write` (`sub_FFF59793`) — Writes gateway call `r1` to entry `r2` (shown as `in_R2` by Ghidra) with `rpt_record_access` queued flag `r3` (omitted by Ghidra) and marks the entry as used. [high]
- **`0xFFF597C0`** `gateway_get_or_add` (`sub_FFF597C0`) — Returns the gateway index `r2` if it is valid; otherwise stores the call in the first free entry and returns that index. [high]
- **`0xFFF597E1`** `repeater_record_write` (`sub_FFF597E1`) — Writes a 63-byte record to slot `r2` through `rpt_record_access` field 0. [high]
- **`0xFFF59803`** `repeater_record_store` (`sub_FFF59803`) — Stores a repeater completely: gets the gateway index (0xFFFF when the gateway call is blank), writes the record and updates the caches. [high]
- **`0xFFF59857`** `repeater_flag_f72b_nonzero` (`sub_FFF59857`) — Returns 1 if byte `0xF72B` (placed right after the three search busy flags `0xF728`–`0xF72A` and cleared as a 16-bit word by `repeater_list_init` at `0xFFF58C34`) is non-zero. Unused: no caller or ROM pointer; group helpers `0xFFF59865` and `0xFFF598E7` follow inside the same IDA function. [med]
- **`0xFFF59960`** `repeater_group_last_match` (`sub_FFF59960`) — Returns the last list position of a group that passes the filter: 1 usable, 2 usable with USE(FROM) on, 3 with gateway; 0xFFFF if none, for an empty group and always for filter 0. Both callers (0xFFF4D105, 0xFFF4D234) are themselves never called, so it is unused. [high]
- **`0xFFF599DD`** `repeater_edit_execute` (`sub_FFF599DD`) — Work of storage job 5. Overwrite: frees the old caches, finds the gateway entry, stores the record in the same slot and changes the group if needed. Add: takes a free slot, stores the record and inserts it at the position. Notes old and new position for the DR record. [high]
- **`0xFFF59A61`** `repeater_call_cache_ptr` (`sub_FFF59A61`) — Returns the address of the packed call cache (0x4A76) for the clone merge. [high]
- **`0xFFF59A68`** `repeater_gateway_index_ptr` (`sub_FFF59A68`) — Returns the address of the gateway index table (0x436E) for the clone merge. [high]
- **`0xFFF59A6F`** `repeater_free_bitmap_ptr` (`sub_FFF59A6F`) — Returns the address of the free-slot bitmap (0x6312) for the clone merge. [high]
