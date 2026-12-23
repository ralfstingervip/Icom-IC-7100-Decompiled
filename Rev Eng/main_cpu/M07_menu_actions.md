# Menu actions: what happens when a menu row is pressed

Some menu rows do not open a submenu or a setting; they do something: select a call sign, move an entry, start a reset. Each such row has a number into the **action table** at 0xFFF7FAEC. This file covers the action functions and their check functions, the YES callbacks of the question windows they open, the touch screen calibration, and two small menu helpers.

Every action comes as a pair. The **check** runs first, says whether the row may be pressed and chooses the beep. The **run** function then does the work. That is why many functions here are only a few instructions long.

## How it works

Action record, 12 bytes: run function (u32), check function (u32), +8 row class for the controller, +9 touch layout flags.

A check function returns 0 for "allowed" and any other value for "refused", and writes a beep number through its pointer argument: 0 none, 1 normal, 2 error, 3 accepted.

```mermaid
flowchart LR
  K[row touched] --> C{check function}
  C -- not 0 --> B[error beep]
  C -- 0 --> R[run function]
  R --> Q[question window] -- YES --> Y[YES callback]
  R --> S[store and go back]
```

| Action | Row | Screens |
|---|---|---|
| 00, 01, 02 | memory channel row, band edge row, GPS-A symbol row | 29, band edges, symbol menu |
| 03-10, 13-17 | SD card functions (other part, 0xFFF6Axxx) | SD CARD |
| 11, 12 | <<REC Start>>, <<REC Stop>>: texts only, shown in place of row 10 | 33 |
| 18, 19 | -- No Folder --, -- No File -- | file lists |
| 1A, 1B / 1C, 1D | <<Add Write>>, <<Overwrite>> for UR call / repeater | A8 / A9 |
| 1E, 1F, 20 | GPS memory add, overwrite; <<Write>> manual position | 7D, AB |
| 21, 22, 23 | your call sign row, CQCQCQ, local CQ | 88, 99 |
| 24, 25, 26 | RX history row, TX history row, repeater row | 89, 9A, 8A, 9B, 9F, 8E |
| 27, 28, 2A, 29 | NOT USED, GW, repeater row for RPT2; R1 row | 85, 83 |
| 2B, 2C | MY call row, RX>CS row | 86, A1, 8D |
| 2D, 2E | No Repeater Found, near repeater row | 9E |
| 2F, 30 | TX message OFF, TX message row | A2 |
| 31, 32 / 33, 34 | move target and <<Move End>> for UR calls / repeaters | A3 / A4 |
| 35, 36, 37, 38, 39 | all memories, no group, group, memory, <<Move End>> | 7A, 7B, 7E, alarm lists |
| 3A, 3B, 3C | alarm OFF, alarm RX, -- Blank -- | 5B |
| 3D, 3E, 3F, 40, 41 | Clone Mode, Clone Master Mode, Touch Screen Calibration, Partial Reset, All Reset | Others |

### Choosing a call sign

The same list serves several purposes; a "destination" value set when the list was opened decides what a press does: open the detail page, use the entry as TO or FROM in DR mode, or write it into UR (0xD5D0), RPT1 (0xD5D7) or RPT2 (0xD5DE) of the active frequency record. Those three call signs are 8 characters packed to 7 bits each, 7 bytes per call (pack 0xFFF57B0A, unpack 0xFFF57B6D). The record is loaded with 0xFFF3E934 and 0xFFF3EA12 and stored with 0xFFF3EEFF.

### Resets, clone and calibration

These rows only open a question window; the YES callback does the work. All Reset asks twice. Partial and All Reset do not reset the chip here: they set a restart reason (8 or 3) and the main loop ends the session (see `M04_power_on_reset_and_shutdown.md`).

Touch calibration sets the first display map byte 0xB1F0 to 2, which puts the **controller** into calibration. The Main CPU then only watches the controller status byte 0xB5A8: value 4 means running, 0 afterwards means finished.

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| 0xFFF7FAEC | action table, 12-byte records | menu dispatcher |
| 0x3420, 0x3422, 0xAAFB | cursor row, first visible row, touched row | run functions |
| 0x8D61 | message number prepared by a check of the entry being saved | 0xFFF3453E |
| 0xD5C1 | edit copy of the active frequency record, 36 bytes | 0xFFF341BC |
| 0xC797, 0xC798 | selected TX message (0 = OFF), selected MY call slot | 0xFFF347B9, 0xFFF346E2 |
| 0xD697 | text of the TX message in use, 20 characters | 0xFFF347D3 |
| 0xD187-0xD18B | GPS memory shown, GPS alarm source | 0xFFF34866, 0xFFF34916 |
| 0xAF89 | calibration started flag | 0xFFF34A4E |
| 0x11C58, 0x11C59 | SD request/save state, file name | 0xFFF34ACC |
| 0xFFF855F4 | menu table, 12-byte records, byte 0 = number of entries | 0xFFF34ABE |

## Interfaces

- **Menu code** (`M06_menus_and_settings.md`) calls run and check through the table.
- **Message windows:** 0xFFF10F6D opens question windows 09, 0A, 0C, 4E, 50-52 with a callback, 0xFFF11025 queues 4F, and 0xFFF10FAE shows notices without a question.
- **D-STAR/DR code** 0xFFF4Cxxx-0xFFF56xxx does the list and call sign work.
- **Controller CPU:** calibration request in the map (0xB1F0), answer in status 0xB5A8.

## Open questions

- Resolved: in `M12_repeater_and_call_sign_lists.md`, `rpt_move_finish` (`0xFFF50ED5`) clamps the target row to the group end and calls `0xFFF59139` to move entry `0xCCE` to `0xCC6`, and `your_move_finish` (`0xFFF53AA8`) moves entry `0xF1C4` to the cursor row and reloads the list.

## Functions

### Memory, band edge and symbol rows

- **`0xFFF34127`** `memory_list_row_run` (`sub_FFF34127`) — Action 00: recalls the memory channel under the cursor (0xFFF2ACDD with cursor + 1) and leaves the menu. [high]
- **`0xFFF3413B`** `memory_list_row_check` (`sub_FFF3413B`) — Refuses a memory row with the error beep during a scan (0xFFF36DC8 not 0), or when 0xD408 b6 is set while transmitting (0xD5A8 b7) in DV mode; all three conditions must be true for the second case. [high]
- **`0xFFF34181`** `band_edge_row_check` (`sub_FFF34181`) — Check of a band edge row: beep 1 in any case, the verdict comes from 0xFFF2C498 for the touched edge. [high]
- **`0xFFF34199`** `band_edge_row_run` (`sub_FFF34199`) — Action 01: opens the band edge editor, screen C7. [high]
- **`0xFFF341A0`** `gpsa_symbol_row_run` (`sub_FFF341A0`) — Action 02: stores the cursor as GPS-A symbol choice 0xC3AA, applies setting A7 and goes back. [high]

### UR call sign and DR destination rows

- **`0xFFF341BC`** `ur_cqcqcq_run` (`sub_FFF341BC`) — Action 22: copies the packed `CQCQCQ` constant 0xFFF9ED2B into the UR field 0xD5D0, stores the frequency record and goes back. [high]
- **`0xFFF341E8`** `ur_cqcqcq_check` (`sub_FFF341E8`) — Always allows the CQCQCQ row, with the normal beep. [high]
- **`0xFFF341EE`** `local_cq_run` (`sub_FFF341EE`) — Action 23: sets the DR destination to local CQ (0xFFF4CC77, TO type 0) and leaves the menus. [high]
- **`0xFFF341F6`** `local_cq_check` (`sub_FFF341F6`) — Check of the local CQ row; no condition, beep 1. [high]
- **`0xFFF341FC`** `repeater_row_run` (`sub_FFF341FC`) — Action 26: uses a repeater list row according to the list destination 0xFFF51462: 0 opens the detail page 95, 1 sets it as FROM, 2 as gateway CQ in TO, 3 writes `/`, the first six characters and the last character (port letter) of the repeater call into UR and goes back three levels. [high]
- **`0xFFF342AD`** `repeater_row_check` (`sub_FFF342AD`) — Accepts any repeater list row. [high]
- **`0xFFF342B3`** `your_call_row_run` (`sub_FFF342B3`) — Action 21: uses a "your call sign" row according to 0xFFF53E99: 0 opens detail page 96, 1 sets the DR destination, 2 writes the call into UR 0xD5D0. [high]
- **`0xFFF34330`** `your_call_row_check` (`sub_FFF34330`) — Permits every row of the "your call sign" list. [high]
- **`0xFFF34336`** `rx_history_row_run` (`sub_FFF34336`) — Action 24: takes a call sign from the RX history, either as DR destination (0xFFF566E4 = 1) or as UR call (2). [high]
- **`0xFFF343B0`** `rx_history_row_check` (`sub_FFF343B0`) — For a DR destination, looks at where the received call is known from: direct input (type 3) and call list entries (type 1) are allowed, except that a type 1 call starting with `/` is refused with beep 1 when the FROM repeater has no gateway (0xFFF4D14F = 0); repeater entries (type 2) are always refused with beep 1, and any other type is refused silently. Use as UR call is always allowed. [high]
- **`0xFFF34425`** `tx_history_row_run` (`sub_FFF34425`) — Action 25: takes an entry of the TX history as FROM repeater, as TO destination or as UR call, by destination value 0, 1 or 2 from 0xFFF53198. [high]
- **`0xFFF344AC`** `tx_history_row_check` (`sub_FFF344AC`) — Refuses silently while 0xEBEA b7 shows the TX history is busy. For TO it does a dry run of 0xFFF4CF29; for UR it refuses calls starting with `/` when split is on (0xD3BE b6) or the active frequency has no duplex setting; FROM is always allowed. [high]

### Saving list entries

- **`0xFFF3453E`** `your_call_add_ask` (`sub_FFF3453E`) — Action 1A: if the check left message 9 or 0x0A in 0x8D61, asks that question with callback 0xFFF5363A; any other message is shown as a notice, and 0 does nothing but reset 0x8D61 to 0x5E. [high]
- **`0xFFF34566`** `your_call_add_check` (`sub_FFF34566`) — Runs the add test 0xFFF53762 (list full, call sign blank), which leaves the message number in 0x8D61. The row is always allowed; only the beep changes to 2 when the test failed. [high]
- **`0xFFF3457D`** `your_call_overwrite_ask` (`sub_FFF3457D`) — Action 1B: same handling for overwriting a "your call sign" entry, with callback 0xFFF53658. [high]
- **`0xFFF345A5`** `your_call_overwrite_check` (`sub_FFF345A5`) — Runs the overwrite test 0xFFF53676 for the "your call sign" entry; error beep if it fails, but the run function is still called so that it can show the message. [high]
- **`0xFFF345BC`** `repeater_add_ask` (`sub_FFF345BC`) — Action 1C: asks before adding a repeater list entry; YES runs 0xFFF50A7E. [high]
- **`0xFFF345E4`** `repeater_add_check` (`sub_FFF345E4`) — Passes the beep pointer to the repeater add test 0xFFF50BFB and always returns "allowed"; the message number decides later. [high]
- **`0xFFF345EB`** `repeater_overwrite_ask` (`sub_FFF345EB`) — Action 1D: asks before replacing the repeater entry; YES runs 0xFFF50AA5. [high]
- **`0xFFF34613`** `repeater_overwrite_check` (`sub_FFF34613`) — Passes the beep pointer to the repeater overwrite test 0xFFF50ACC; never refuses by itself. [high]
- **`0xFFF3461A`** `gps_memory_add_yes` (`sub_FFF3461A`) — YES callback: adds the edited GPS memory (0xFFF55246), beeps 3 and closes the window with result 2. [high]
- **`0xFFF3462A`** `gps_memory_add_ask` (`sub_FFF3462A`) — Action 1E: opens window 09 (Add write?) for the GPS memory. [high]
- **`0xFFF3463A`** `gps_memory_add_check` (`sub_FFF3463A`) — No condition for adding a GPS memory; the storage function handles a full list. [high]
- **`0xFFF34640`** `gps_memory_overwrite_yes` (`sub_FFF34640`) — YES callback: overwrites the GPS memory with 0xFFF552C0, beeps 3 and returns 2. [high]
- **`0xFFF34650`** `gps_memory_overwrite_ask` (`sub_FFF34650`) — Action 1F: opens window 0A (Overwrite?) for the GPS memory. [high]
- **`0xFFF34660`** `gps_memory_overwrite_check` (`sub_FFF34660`) — Lets the GPS memory <<Overwrite>> row through unconditionally. [high]
- **`0xFFF34666`** `manual_position_write_ask` (`sub_FFF34666`) — Action 20: opens window 0C (Write?) for the manual own position. [high]
- **`0xFFF34676`** `manual_position_write_check` (`sub_FFF34676`) — Check of the manual position <<Write>> row: allowed, beep 1. [high]
- **`0xFFF3467C`** `manual_position_write_yes` (`sub_FFF3467C`) — YES callback: stores the edited position (0xFFF2C73D), puts it into use at once with 0xFFF4A2BD if the GPS source is Manual, beeps 3 and returns 2. [high]

### Repeater, MY call, RX>CS and message rows

- **`0xFFF34697`** `rpt1_row_noop` (`sub_FFF34697`) — Action 29: empty function for the R1 row of the CALL SIGN menu. [high]
- **`0xFFF34698`** `rpt1_row_check` (`sub_FFF34698`) — Always refuses the R1 row, so RPT1 cannot be edited there. [high]
- **`0xFFF3469E`** `rpt2_row_run` (`sub_FFF3469E`) — Actions 27, 28 and 2A: takes the call sign of the touched row (0xFFF4C5E1) into RPT2 0xD5DE, lets 0xFFF4C334 replace a `G` at the end of RPT1 by a blank when the new RPT2 is not blank, stores the record and goes back. [high]
- **`0xFFF346DC`** `rpt2_row_check` (`sub_FFF346DC`) — Accepts all rows of the RPT2 list. [high]
- **`0xFFF346E2`** `my_call_row_run` (`sub_FFF346E2`) — Action 2B: selects the MY call sign memory under the cursor with 0xFFF4E555, passing the call text of the touched row (0x904 + 12 n), and goes back. [high]
- **`0xFFF34706`** `my_call_row_check` (`sub_FFF34706`) — No restriction on choosing a MY call sign. [high]
- **`0xFFF3470C`** `rx_to_call_sign_run` (`sub_FFF3470C`) — Action 2C: copies the call signs of the RX history row to the operating call signs, with 0xFFF56BF2 in DR mode (0xBF33) and 0xFFF56BE5 otherwise. When that returns 0 it refreshes the DR state (0xFFF4D82A); in all cases it goes back and clears the top two bits of 0xD7C5. [high]
- **`0xFFF3475A`** `rx_to_call_sign_check` (`sub_FFF3475A`) — Only chooses the beep for an RX>CS row: error beep 2 if the caller is blank, otherwise the "accepted" beep 3. The row itself is always allowed. [high]
- **`0xFFF3478B`** `blank_row_noop` (`sub_FFF3478B`) — Action 3C: empty function behind the `-- Blank --` row. [high]
- **`0xFFF3478C`** `blank_row_check` (`sub_FFF3478C`) — Returns "refused" for the `-- Blank --` row but with the normal beep 1. [high]
- **`0xFFF34792`** `no_repeater_row_noop` (`sub_FFF34792`) — Action 2D: empty function behind `No Repeater Found`. [high]
- **`0xFFF34793`** `no_repeater_row_check` (`sub_FFF34793`) — Refuses the `No Repeater Found` row with the error beep. [high]
- **`0xFFF34799`** `near_repeater_row_run` (`sub_FFF34799`) — Action 2E: sets the touched near repeater (first row + touched row) as FROM through 0xFFF4D0A0. [high]
- **`0xFFF347B3`** `near_repeater_row_check` (`sub_FFF347B3`) — Near repeater rows are always selectable. [high]
- **`0xFFF347B9`** `tx_message_off_run` (`sub_FFF347B9`) — Action 2F: switches the DV TX message off by selecting the cursor row (0) through 0xFFF4DFD2, which stores it in 0xC797. [high]
- **`0xFFF347CD`** `tx_message_off_check` (`sub_FFF347CD`) — Allows the OFF row of the TX message menu. [high]
- **`0xFFF347D3`** `tx_message_row_run` (`sub_FFF347D3`) — Action 30: selects TX message n and copies its 20 characters from the row workspace (0x904 + 20 n) to 0xD697. [high]
- **`0xFFF347F8`** `tx_message_row_check` (`sub_FFF347F8`) — Allows the numbered TX message rows, blank ones included. [high]

### Moving entries

- **`0xFFF347FE`** `your_call_move_run` (`sub_FFF347FE`) — Action 31: notes the touched row as target (0xFFF53EAF), moves the held "your call sign" entry there with 0xFFF53AA8 and leaves move mode. [high]
- **`0xFFF34812`** `your_call_move_check` (`sub_FFF34812`) — Move target check of the "your call sign" list; no condition, beep 3. [high]
- **`0xFFF34818`** `your_call_move_end_run` (`sub_FFF34818`) — Action 32: byte-for-byte the same steps as 0xFFF347FE, but attached to the <<Move End>> row, whose row number stands for the end of the list. [high]
- **`0xFFF3482C`** `your_call_move_end_check` (`sub_FFF3482C`) — Check of <<Move End>> in the call sign list; accepted with beep 3. [high]
- **`0xFFF34832`** `repeater_move_run` (`sub_FFF34832`) — Action 33: notes the touched row as target (0xFFF51487), moves the held repeater there with 0xFFF50ED5 and leaves move mode. [high]
- **`0xFFF34846`** `repeater_move_check` (`sub_FFF34846`) — Accepts a repeater move target and gives the "done" beep 3. [high]
- **`0xFFF3484C`** `repeater_move_end_run` (`sub_FFF3484C`) — Action 34: same steps as 0xFFF34832 for the <<Move End>> row of the repeater group. [high]
- **`0xFFF34860`** `repeater_move_end_check` (`sub_FFF34860`) — Check of <<Move End>> in the repeater list; no condition, beep 3. [high]

### GPS memory and alarm rows

- **`0xFFF34866`** `gps_alarm_source_set` (`sub_FFF34866`) — Stores alarm type, group and memory index in 0xD189-0xD18B through 0xFFF5BFA4. If the source differs from the old one it first stops the running alarm (0xFFF54D93, 0xFFF54D69). Then it recalculates the target and closes the menus back past screen 5B. [high]
- **`0xFFF348C8`** `alarm_all_memories_run` (`sub_FFF348C8`) — Action 35: chooses all GPS memories as alarm source, only when the list was opened for the alarm (0xFFF55953 = 1). [high]
- **`0xFFF348DD`** `alarm_all_memories_check` (`sub_FFF348DD`) — Lets the All Memories row through. [high]
- **`0xFFF348E3`** `gps_group_row_run` (`sub_FFF348E3`) — Actions 36 and 37: when the list was opened for the alarm, makes the group the alarm source; otherwise opens the memory list 7B of that group. [high]
- **`0xFFF34910`** `gps_group_row_check` (`sub_FFF34910`) — All GPS group rows, including `(No Group)`, can be entered. [high]
- **`0xFFF34916`** `gps_memory_row_run` (`sub_FFF34916`) — Actions 38 and 39: depending on the purpose of the list, finishes a move (0xFFF55E6A), sets the memory as alarm source 3, selects it for the MEM page (0xD187/0xD188) and returns to screen 77, or opens its detail page 7C. [high]
- **`0xFFF34970`** `gps_memory_row_check` (`sub_FFF34970`) — Always allowed; beep 3 on the move screen, beep 1 elsewhere. [high]
- **`0xFFF34987`** `alarm_off_run` (`sub_FFF34987`) — Action 3A: switches the GPS alarm off (source 0). [high]
- **`0xFFF3498C`** `alarm_rx_run` (`sub_FFF3498C`) — Action 3B: makes the received station the alarm source (source 1). [high]

### Reset, clone and calibration

- **`0xFFF34991`** `partial_reset_yes` (`sub_FFF34991`) — YES callback of window 50: beeps 1, closes the window, requests a restart with reason 8 (partial reset), clears the beep byte and returns 3. [high]
- **`0xFFF349AD`** `partial_reset_ask` (`sub_FFF349AD`) — Action 40: opens window 50 (Partial Reset?). [high]
- **`0xFFF349BE`** `all_reset_yes` (`sub_FFF349BE`) — Final YES of the second All Reset window: beeps 1, closes the window, requests a restart with reason 3, clears the beep byte and returns 3. [high]
- **`0xFFF349DA`** `all_reset_first_answer` (`sub_FFF349DA`) — Answer callback of the first All Reset window: queues the second question, window 4F, and returns 4. [high]
- **`0xFFF349F3`** `all_reset_ask` (`sub_FFF349F3`) — Action 41: opens window 4E, the first of the two All Reset questions. Its callback sits in the other answer slot, unlike all other questions here. [high]
- **`0xFFF34A04`** `clone_mode_yes` (`sub_FFF34A04`) — YES callback of window 51: closes the window, enters clone mode with 0xFFF0C1FC, sets beep 4 and returns 3. [high]
- **`0xFFF34A18`** `clone_mode_ask` (`sub_FFF34A18`) — Action 3D: opens window 51 (Go to the Clone Mode?). [high]
- **`0xFFF34A29`** `clone_master_yes` (`sub_FFF34A29`) — YES callback of window 52: closes the window, enters clone master mode with 0xFFF0C1E9, sets beep 4 and returns 3. [high]
- **`0xFFF34A3D`** `clone_master_ask` (`sub_FFF34A3D`) — Action 3E: opens window 52 (Go to the Clone Master Mode?). [high]
- **`0xFFF34A4E`** `touch_calibration_start` (`sub_FFF34A4E`) — Action 3F: clears 0xAF89, sets display map byte 0xB1F0 to 2 and requests sending it (0xB980 b4), which starts calibration in the controller. [high]
- **`0xFFF34A69`** `touch_calibration_poll` (`sub_FFF34A69`) — Main-loop task during calibration: remembers in 0xAF89 that controller status 0xB5A8 became 4, and when it returns to 0 ends calibration with beep 3. [high]
- **`0xFFF34AA5`** `touch_calibration_end` (`sub_FFF34AA5`) — Puts 0xB1F0 back to 0 and sends it, so the controller shows normal pages again. [high]

### Other helpers

- **`0xFFF34AB7`** `list_info_row_noop` (`sub_FFF34AB7`) — Empty function of actions 18 and 19 (`-- No Folder --`, `-- No File --`). Actions 11 and 12 use it too: they only supply the `<<REC Start>>` and `<<REC Stop>>` texts that replace row 10 on the screen. [high]
- **`0xFFF34AB8`** `list_info_row_check` (`sub_FFF34AB8`) — Check for the empty-folder rows: refuses the press. [high]
- **`0xFFF34ABE`** `menu_entry_count` (`sub_FFF34ABE`) — Returns the number of entries of a menu, byte 0 of its record in 0xFFF855F4 (12 bytes each). [high]
- **`0xFFF34ACC`** `setting_file_name_commit` (`sub_FFF34ACC`) — Called when the name of a setting file has been typed (edit record 0x0A), taking the name pointer and a beep pointer. An illegal name (0xFFF6505E) shows notice 26 and writes beep 2; otherwise it writes beep 1 and starts the save by setting 0x11C58 = 0x0A if no request is pending. The name is copied to 0x11C59 with `.icf` added in both cases. [high]
