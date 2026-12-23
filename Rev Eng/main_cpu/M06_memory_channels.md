# Memory channels

This subsystem stores and recalls the memory channels: five banks A-E with 99 channels each, six program-scan edges (1A-3B) and two call channels for 144 MHz and two for 430 MHz. It also does M>VFO, memory clear, SELECT marks and the default data after a reset.

## How it works

The **operating state** is the 73-byte (0x49) block at 0xD3BE: one flag byte and two 36-byte frequency records (receive/A and transmit/B). A **memory record** is 89 bytes (0x59): the same flag byte and two records, followed by a 16-character name. Recalling a channel copies the first 73 bytes over the operating state; the VFO state is saved in 0xD40B before memory mode starts, and in 0xBB23 while a call channel is shown.

```mermaid
flowchart LR
 E[(I2C EEPROM 0x59C..)] <-->|89 bytes| B["work buffer 0xD54D, tag D5A6/D5A7"]
 B -->|recall, 73 bytes| O["operating state 0xD3BE"]
 O -->|write| B
 O <-->|memory mode on/off| V["VFO backup 0xD40B"]
 O <-->|call mode on/off| C["call backup 0xBB23"]
```

### Channel numbers

| Number | Meaning | EEPROM address |
|---|---|---|
| 1-99 | normal channel in bank 0-4 | `0x59C + bank * 0x226B + (n - 1) * 0x59` |
| 100-105 | scan edges 1A, 1B, 2A, 2B, 3A, 3B | 0xB1B3 + (n - 100) * 0x59 |
| 106, 107 | 144 MHz C1, C2 | from 0xB3C9 |
| 108, 109 | 430 MHz C1, C2 | following |

Channels from 100 up exist once; their flags use bank 0.

### Memory record

| Offset | Field |
|---|---|
| 0x00 | flags: b7 blank, b6 split |
| 0x01-0x24 | receive record: +0 frequency Hz, +4 filter and mode, +5 data mode, tone type, digital squelch, duplex, DTCS polarity, +0x0A offset, +0x0E digital code, +0x0F call signs |
| 0x25-0x48 | transmit record, same layout |
| 0x49-0x58 | name, 16 characters |

Three arrays are kept in RAM so that lists and scan need no EEPROM access: blank bits (0xB982), SELECT bits (0xB9C8), both 14 bytes per bank, and the mode of each channel (0xBA0E, 4 bits, 55 bytes per bank).

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| 0xD3BE-0xD406 | operating state | FFF2ADFE copies 0x49 bytes |
| 0xD408 | b7 call mode, b6 memory mode, b5 VFO A/B | FFF2AB96, FFF2AC55 |
| 0xD409, 0xD40A | memory channel, bank | everywhere |
| 0xD40B | VFO state saved during memory mode | FFF2AC55 |
| 0xBB21, 0xBB22 | selected call channel (0/1) for 144 and 430 MHz | FFF2B194 |
| 0xBB23 | operating state saved during call mode | FFF2AB96 |
| 0xD54D-0xD5A5 | memory work buffer; name at 0xD596 | FFF2B094 |
| 0xD5A6, 0xD5A7 | channel and bank in the buffer, 0xFF = none | FFF2B080 |
| 0xB982, 0xB9C8, 0xBA0E | blank flags, SELECT flags, modes | FFF2AF36, FFF2AF64, FFF2AFB2 |
| 0x854-0x86B | preview of the channel to be written on the MW screen in DR mode | FFF2B0FD |

## Interfaces
- EEPROM: `sub_FFF175AE` read, `sub_FFF1754D` write (I2C device 0xA0/0xA2).
- Scan edges changed: `sub_FFF3A919` rebuilds the edge texts. A CI-V memory write ends in `sub_FFF3A8AC` instead, which can only advance a running memory scan and does not refresh the scan edges.
- Shown by `render_memory_panel` and `render_memory_list_row` in `M06_display_map_renderer.md`; the lists use `M06_menus_and_settings.md`.
- The remote memory command in `sub_FFF0894A` uses its own save and erase functions (FFF2B1FC, FFF2B25E).

## Open questions
- Resolved: in raw ROM (`extracted/04_main_fw.bin`), the 7 bytes at `0xFFF9C2AB` are `40 81 02 04 08 10 20` — eight ASCII spaces (`"        "`) packed at 7 bits per character (matching `0xFFF57B0A` and the 7-byte UR/R1/R2 call-sign layout at `+0x0F`, `+0x16`, `+0x1D` in `M01_civ_port_and_update_service.md`). So in DR mode, whenever R2 (`+0x1D..+0x23`) is not blank (`!= 0xFFF9C2AB`), the write strips the gateway suffix `'G'` from R1's 8th character (`+0x1C`) and replaces it with a space, enforcing the D-STAR rule that R1 may end in `'G'` only when R2 is blank.

## Functions
- **`0xFFF2A5A1`** `memory_all_reset` (`sub_FFF2A5A1`) — Factory reset of the memories: writes the six default scan edges and four default call channels to the EEPROM, sets all blank bits, clears them again for channels 100-109, and zeroes all SELECT bits and mode nibbles. [high]
- **`0xFFF2A632`** `memory_special_flags_reset` (`sub_FFF2A632`) — Marks channels 100-109 (edges and calls) as not blank and not selected. [high]
- **`0xFFF2A64F`** `text_cut_length` (`sub_FFF2A64F`) — Returns how many bytes of a text can go into a field without cutting a two-byte Japanese character in half, or 0 if the text is blank. [high]
- **`0xFFF2A690`** `dr_memory_name_build` (`sub_FFF2A690`) — Makes the automatic 16-character name for a channel written in DR mode: up to 7 characters of the FROM name, call sign or frequency, then up to 8 characters of the TO name or call sign. [high]
- **`0xFFF2A711`** `memory_write_current` (`sub_FFF2A711`) — Writes the operating state to the selected channel (in DR mode to the channel and bank chosen on the MW screen, 0x86A/0x86B); `param_1` is unused (`memory_channel_get` ignores it), and `param_2 != 0` runs the check only. Returns 1 without writing in call mode, for a blank state, or if a call channel would get a frequency of another band; returns 0 on success. Without split, or for a scan edge channel, only the active frequency record is stored; it is also copied to the transmit half if the channel was blank and is not a scan edge. In DR mode a blank channel gets the automatic name. If the channel is part of the scan edge pair in use, `sub_FFF3A919` rewrites the two edge texts at 0x898 and 0x8A2. [high]
- **`0xFFF2A90F`** `memory_clear_and_reload` (`sub_FFF2A90F`) — Erases channel n of the current bank and, if it is the channel in use in memory mode, recalls it again and restarts the radio settings that depend on it. [high]
- **`0xFFF2A950`** `memory_clear_current` (`sub_FFF2A950`) — Clears the selected channel. Refuses (returns 1) in call mode, in VFO mode unless the first argument allows it, and for channels above 99; returns 0 otherwise. The second argument asks for the test only. [high]
- **`0xFFF2A98E`** `memory_clear_from_list` (`sub_FFF2A98E`) — Same clear for the channel taken from the list cursor when the first argument is 2 (`memory_list_channel_get`); second argument = test only. Returns 1 when refused, 0 otherwise. [high]
- **`0xFFF2A9CC`** `memory_vfo_transfer` (`sub_FFF2A9CC`) — M>VFO. In VFO mode copies the selected channel to the VFO: both records when split is on, otherwise only the active one. In memory mode copies the displayed state to the saved VFO instead. Returns true (error) in call mode and for blank channels. [high]
- **`0xFFF2AAC9`** `memory_select_flag_current` (`sub_FFF2AAC9`) — Clears (0), sets (1) or toggles (2) the SELECT mark of the current channel. Returns 1 (refused) in call mode, VFO mode unless `param_1 != 0`, blank channels and channels above 99, else 0; `param_3 != 0` asks for the test only. [high]
- **`0xFFF2AB29`** `memory_select_flag_channel` (`sub_FFF2AB29`) — Same SELECT flag operation (`param_2`: 0 clear, 1 set, 2 toggle) for an explicit channel `param_1` without checking call/VFO mode, with test-only flag `param_3`; returns 1 if channel > 99 or blank, else 0. Used by the list screen. [high]
- **`0xFFF2AB6F`** `memory_channel_get` (`sub_FFF2AB6F`) — Returns the current memory channel number 0xD409. [high]
- **`0xFFF2AB79`** `memory_list_channel_get` (`sub_FFF2AB79`) — Returns the channel the user means: the cursor row of the list plus 1 when the argument is 2, otherwise 0xD409. [high]
- **`0xFFF2AB96`** `call_mode_set` (`sub_FFF2AB96`) — Turns call-channel mode on or off (0xD408 bit 7). On entry the operating state is saved to 0xBB23 and the duplex offsets to 0xBDD3, then the last used call channel is recalled: 430 MHz if the saved frequency was in the UHF band, otherwise 144 MHz. On exit both blocks are copied back. [high]
- **`0xFFF2AC55`** `memory_mode_set` (`sub_FFF2AC55`) — Switches between VFO and memory mode (0xD408 bit 6). For memory mode recalls the selected channel; for VFO mode restores the saved VFO state with `sub_FFF3EAB4` and exchanges VFO A and B if the second argument asks for the other one. Then restarts the dependent radio settings. [high]
- **`0xFFF2ACBA`** `memory_mode_set_quiet` (`sub_FFF2ACBA`) — Short form of the mode switch for the scan code (0xFFF367FC, 0xFFF36D5D, 0xFFF36D8F): changes mode and recalls the state, without the A/B exchange and without the extra restarts. [high]
- **`0xFFF2ACDD`** `memory_channel_select` (`sub_FFF2ACDD`) — Makes n the memory channel, recalls it when memory mode is on, restarts the panel text scrolling and, on the memory list screen 0x29, moves the cursor to it (code at 0xFFF2CDC3). [high]
- **`0xFFF2AD40`** `call_channel_recall` (`sub_FFF2AD40`) — In call mode loads call channel n (106-109) to the operating state and restarts the dependent radio settings; does nothing otherwise. [high]
- **`0xFFF2AD77`** `memory_channel_step` (`sub_FFF2AD77`) — Returns the next or previous channel number within 1-109; the caller selects it. [high]
- **`0xFFF2AD84`** `memory_bank_select` (`sub_FFF2AD84`) — Makes n the current bank 0xD40A, and in memory mode recalls the same channel number from the new bank. [high]
- **`0xFFF2ADDD`** `memory_bank_step` (`sub_FFF2ADDD`) — Returns the next or previous bank number, wrapping between A (0) and E (4). [high]
- **`0xFFF2ADFE`** `memory_recall` (`sub_FFF2ADFE`) — Loads a channel into the work buffer and copies flags, receive record and (except for scan edges) transmit record to the operating state. Sets or clears the blank flag 0xD3BE bit 7. For a used channel the band offsets 0xBDA3 and 0xBDAF get the region defaults, for a blank one the first word of each is set to 0xFFFFFFFF. [high]
- **`0xFFF2AE7B`** `memory_save_record` (`sub_FFF2AE7B`) — Writes an 89-byte record to the EEPROM address of (bank, channel) and stores its blank flag, SELECT flag and mode nibble. If the work buffer holds this channel it is updated too. [high]
- **`0xFFF2AEF1`** `memory_erase_channel` (`sub_FFF2AEF1`) — Stores the empty template in a channel of a given bank, marks it blank and removes its SELECT mark. [high]
- **`0xFFF2AF18`** `memory_erase_in_bank` (`sub_FFF2AF18`) — The same erase for the current bank 0xD40A. [high]
- **`0xFFF2AF36`** `channel_is_blank` (`sub_FFF2AF36`) — Returns true if the blank bit of (bank, channel) in 0xB982 is set; channels from 100 up use bank 0. [high]
- **`0xFFF2AF57`** `channel_is_blank_cur` (`sub_FFF2AF57`) — Returns true if channel n is blank in the current bank. [high]
- **`0xFFF2AF64`** `channel_is_selected` (`sub_FFF2AF64`) — Returns true if the SELECT bit of (bank, channel) in 0xB9C8 is set; channels from 100 up use bank 0. [high]
- **`0xFFF2AF85`** `channel_is_selected_cur` (`sub_FFF2AF85`) — Returns true if channel n has the SELECT bit set in the current bank. [high]
- **`0xFFF2AFB2`** `channel_mode_get_cur` (`sub_FFF2AFB2`) — Returns the 4-bit mode of a channel of the current bank from 0xBA0E; the mode-select scan uses it to skip channels. [high]
- **`0xFFF2AFBF`** `channel_blank_set` (`sub_FFF2AFBF`) — Sets or clears the blank bit of (bank, channel). [high]
- **`0xFFF2AFDF`** `channel_blank_set_cur` (`sub_FFF2AFDF`) — Writes the blank bit in the current bank. [high]
- **`0xFFF2AFF0`** `channel_select_set` (`sub_FFF2AFF0`) — Sets or clears the SELECT bit of (bank, channel). [high]
- **`0xFFF2B010`** `channel_select_set_cur` (`sub_FFF2B010`) — Writes the SELECT bit in the current bank. [high]
- **`0xFFF2B021`** `channel_mode_set` (`sub_FFF2B021`) — Stores the mode nibble of (bank, channel) in 0xBA0E, leaving the neighbour nibble unchanged. [high]
- **`0xFFF2B044`** `select_flags_clear_bank` (`sub_FFF2B044`) — Clears all SELECT bits of the current bank (menu "SELECT All Clear"). [high]
- **`0xFFF2B05E`** `select_flags_clear_confirmed` (`sub_FFF2B05E`) — Callback of the YES key in the SELECT All Clear question: clears the marks and returns 2 with beep code 3. [high]
- **`0xFFF2B06D`** `channel_has_tx_record` (`sub_FFF2B06D`) — Returns 0 for scan edges 100-105, which have no transmit part, else 1. [high]
- **`0xFFF2B080`** `memory_cache_invalidate` (`sub_FFF2B080`) — Sets the buffer tags 0xD5A6 and 0xD5A7 to 0xFF, so the next access reads the EEPROM. [high]
- **`0xFFF2B094`** `memory_cache_load` (`sub_FFF2B094`) — Loads (bank, channel) into the buffer 0xD54D unless the tags show it is already there. Blank channels are filled from the empty template instead of reading the EEPROM. [high]
- **`0xFFF2B0F0`** `memory_cache_load_cur` (`sub_FFF2B0F0`) — Cache load with the current bank. [high]
- **`0xFFF2B0FD`** `memory_preview_load` (`sub_FFF2B0FD`) — Reads frequency, mode, data flag and name of a channel straight from the EEPROM to 0x854, 0x858, 0x859 and 0x85A for the memory-write panel, without touching the work buffer or the operating state; returns the boolean status of the final EEPROM read. [high]
- **`0xFFF2B186`** `memory_preview_load_cur` (`sub_FFF2B186`) — Preview load with the current bank; returns the boolean status from `memory_preview_load` (unused: no caller). [high]
- **`0xFFF2B194`** `current_channel_number` (`sub_FFF2B194`) — Returns the channel in use: 0xD409, or in call mode 106/107 plus 0xBB21, or 108/109 plus 0xBB22 when the saved frequency 0xBB24 is in the UHF band. [high]
- **`0xFFF2B1CD`** `memory_record_read` (`sub_FFF2B1CD`) — Reads the 89-byte record of (bank, channel) to a caller's buffer; blank channels return the empty template. [high]
- **`0xFFF2B1FC`** `memory_record_store` (`sub_FFF2B1FC`) — Stores a complete record given by `sub_FFF0894A` (remote memory write) like the normal save (work buffer 0xD54D if the channel is the loaded one, EEPROM, blank, SELECT and mode data), and then jumps to 0xFFF3A8AC, which makes the next step of a running memory scan if byte 0x896 is set. The scan edge texts are not rebuilt. [high]
- **`0xFFF2B25E`** `memory_record_erase` (`sub_FFF2B25E`) — Erase for the same remote command: stores the empty template through the function above with the blank flag set. [high]
- **`0xFFF2B285`** `memory_eeprom_address` (`sub_FFF2B285`) — Computes the EEPROM address of (bank, channel) with the formula in the table above. [high]
- **`0xFFF2B2C3`** `memory_eeprom_address_cur` (`sub_FFF2B2C3`) — Tail-branches to `memory_eeprom_address` (`0xFFF2B285`) with the current bank `0xD40A`, returning the EEPROM address in R1 (typed `void` by Ghidra because no direct caller exists). [high]
- **`0xFFF2B2D0`** `memory_ops_not_available` (`sub_FFF2B2D0`) — Returns 1 in DR mode (`0xBF33 != 0`), or while priority watch (`prio_watch_kind` `sub_FFF36DC8`, `0xC103 >> 6 == 2` = memory/DR watch) is active; callers then do not offer memory functions. [high]
