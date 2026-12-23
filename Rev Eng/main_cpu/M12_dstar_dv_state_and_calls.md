# D-STAR operating state, call sign fields and DV storage

This is the middle layer of the D-STAR function in the Main CPU. It sits between the DV DSP link (`M10_dv_dsp_link.md`), the header logic (`M10_dv_callsigns_and_reception.md`), the DR screen (`M11_dr_from_to_selection.md`) and the operating record of the radio.

It decides when the DV DSP may receive or transmit, mutes the microphone until the transmitter is up, notices changes of call signs and digital squelch and passes them on, detects analogue signals on a DV channel, sends the TX message every 30 s, and keeps the 10-minute limit of a repeater. It also holds the read and write functions for UR, R1, R2, MY call and TX messages, the EEPROM access for the RX and TX history, the text pieces of a D-PRS position report, and the timer block of the whole D-STAR code.

## How it works

### Main loop service

`dstar_service` (0xFFF4EBC0) runs in every main loop pass. Each step compares the present state with a copy and orders a DSP message only on a change:

| Step | Watches | Result |
|---|---|---|
| `dv_mode_edge` | receive mode is DV | clears receive flags and the other-signal detector |
| (own code) | DV check flag 0xAAF5, mode, monitor key | 0xE9E0 b7 reception wanted, b4 test mode |
| `dsp_rx_enable_update` | above, not transmitting, 0xD5B2/0xD5B3 | receive enable bit of `04 01` |
| `dv_tx_edges` | transmitter, TX request, sources | mute, transmit bit, log request, auto TX lock |
| `call_sign_change_push` | packed UR, R1, R2 | new TX header |
| `digital_squelch_push` | type, code | new squelch message |
| `gps_tx_config_push` | GPS TX mode, sentence choice | NMEA sender and D-PRS string |
| `other_signal_detect`, `dv_analog_monitor_select` | squelch, DV frames, timer 0x3FCA | mode display blinks, FM audio path |

Copies are preset with 0xFF at start-up (0xFFF4EB62), so everything is sent once.

### Start of a DV transmission

```mermaid
sequenceDiagram
 participant S as TX sequencer
 participant D as dv_tx_edges
 participant P as DV DSP
 S->>D: request bits 0xDA7C, transmitter on (0xDA85 b4)
 D->>D: log request 0xEBEB, TX call sign ticker
 D->>P: microphone muted (04 01, b4)
 S->>D: RF envelope up (0xDA85 b2)
 D->>D: load 0xDA12 = 10, wait until it is 0
 D->>P: mute off, transmit bit on
 Note over D,P: message at the start, then every 30 s (0xE9C9)
```

A transmission by the operator switches Auto Reply off. `dv_tx_edges` also keeps 0xE9E1 b7, the lock for automatic transmissions (GPS Auto TX, Auto Reply): it is set outside DV, on menu pages, during scan, in service mode and in the last phase of the repeater time limit.

### Analogue signal on a DV channel

While the squelch is open and no DV frame has been decoded, a 3 s timer runs. After 0.5 s 0xE9E3 b2 is set (display blinks), after 3 s b1 (signal is not DV). If DV Auto Detect is on and no digital squelch is set, b1 switches the audio path to FM. A DV frame ends the state at once.

### Repeater time limit

Only for duplex without split. `tx_timeout_control` (0xFFF41F9C) starts three phases with 0x3FC8 in seconds: 570, 20 and 5. Together this is the 10-minute limit of a D-STAR repeater with a warning before it.

### EEPROM from other tasks

Only the main task drives the I2C bus. Other tasks go through one request block at 0x870 {kind, address, buffer, length} and wait. The main loop serves it, writes in pieces that do not cross a 32-byte EEPROM page. The history and repeater access functions choose the way with their first parameter byte and the function pairs 0xFFF87668 (write) and 0xFFF87670 (read).

### D-PRS text pieces

The position report builder (0xFFF4A2C6) puts the string together from: unproto address, type `!` or `/`, time stamp `ddhhmmz` or `hhmmssh`, latitude `ddmm.mmN`, symbol, longitude `dddmm.mmE`, `ccc/sss`, altitude and comment. A manual position has no time stamp and no course.

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| 0xD3BF + 0x24 * n | operating records; +4 mode (low nibble 8 = DV) and filter, +5 b4-3 digital squelch, b2-1 duplex, +0xE digital code, +0xF UR, +0x16 R1, +0x1D R2 (7 bytes packed each) | 0xFFF4DE39, 0xFFF4E033 |
| 0xD5AD, 0xD5C1 | index of the active record; work copy of a record | 0xFFF4E48E |
| 0xE9E0 | b7 DV reception wanted, b4 test mode | 0xFFF4EBC0 |
| 0xE9E1 | b7 automatic TX locked, b6 receiver not in DV, b5 TX hold (mute), b4 DV signal received, b3 audio opened in this reception | 0xFFF4E93D, 0xFFF4F2FF |
| 0xE9E3 | b2 other signal suspected, b1 confirmed, b0 DV frame seen | 0xFFF4E774 |
| 0xD618 | history bits for the "last call ended" status of CI-V `20 02` | 0xFFF4E3C5 |
| 0xE6E5 | requests: b7 test mode, b6 mute, b5 receiver restart | 0xFFF4ED9B-0xFFF4EDE1 |
| 0xE6E6 | rebuild the GPS TX set-up | 0xFFF4EE0F |
| 0xE6E7, 0xE6E8 | digital squelch type and code last sent | 0xFFF4EAF2 |
| 0xE6EA, 0xE6F1, 0xE6F8 | R2, R1, UR last used for the header | 0xFFF4ED2A |
| 0xEA22 | own MY call, 8 + 4 characters | 0xFFF4E555 |
| 0xC797, 0xD697 | selected TX message (0 off, 1-5) and its text | 0xFFF4DFD2 |
| 0xE9DE, 0xE9DD b7 | DSP is transmitting; TX message started | 0xFFF50579, 0xFFF505CB |
| 0x3B2A (768), 0xE708 (200), 0xE7D2 (200) | rings: received DV data, DV data to send, GPS receive bytes | 0xFFF4F393-0xFFF4F46F |

EEPROM:

| Address | Content |
|---|---|
| 0x187C7 + n*12 | MY call sign 1-6 |
| 0x19ACE + n | flag byte of RX history record n (1-50) |
| 0x19B01 + (n-1)*46 | RX history records |
| 0x1A3FD + (n-1)*20 | received messages |
| 0x1A7E5 + (n-1)*66 | received positions |
| 0x1B4C9 + n*8 | TX history: 10 access repeaters |
| 0x1B519 + n*8 | TX history: 20 called stations |
| 0x1B5B9 + (n-1)*20 | five TX messages |

RX history field codes (`rx_history_eeprom_access`):

| Field | Offset, length | Field | Offset, length |
|---|---|---|---|
| 0 | 0x00, 12 caller and note | 5 | 0x28, 3 |
| 1 | 0x00, 8 caller (read only) | 6 | 0x24, 4 |
| 2 | 0x0C, 8 repeater call | 7 | 0x2B, 3 |
| 3 | 0x14, 8 repeater call | 9 | flag byte |
| 4 | 0x1C, 8 called station | 0x0A / 0x0B / 0xFF | message / position / whole record |

Timer block, tick 1 ms from interrupt vector 111 (`dstar_timers_tick`):

| Unit | Count down | Count up |
|---|---|---|
| 1 ms | 0xE9CB, 0x3FCC, 0xE9CC, 0x3FCE, 0xE9CD, 0x3FD6 | 0xE9DB (prescaler) |
| 4 ms | 0xE9D7, 0xE9DA, 0x3FCA | 0xE9D9 |
| 200 ms | 0xE9C9, 0xE9D6 | 0xE9CA, 0xE9D8, 0xE9DC (prescaler) |
| 1 s | 0x3FD0, 0xE9CE-0xE9D5, 0x3FD4, 0x3FD2, 0x3FC8 | |

## Interfaces

- DV DSP: this code sets bits in the mode message `04 01` (transmit, reception reset, receive enable, microphone mute) and the test message `04 40` through 0xFFF44DE5-0xFFF44E47 and 0xFFF453C8 / 0xFFF453E0. The frames themselves are built in `M10_dv_dsp_link.md`.
- CI-V: `20 02` status byte (`civ_dv_rx_status`) and the call sign commands (`civ_set_ur_call`, `civ_set_r1_call`, `civ_set_r2_call`), called from `M02_civ_command_table_and_set_handlers.md`.
- Quick menu lists 16 and 17 use `dr_from_group_select` and `dr_to_group_select`. Their row filters are the chunks 0xFFF4DB42 (FROM: group has a usable repeater) and 0xFFF4DB64 (TO: group has a gateway repeater), entered from 0xFFF37FCC and 0xFFF37FD6 and not separate functions in IDA.
- TX sequencer: 0xFFF41339, 0xFFF416F9 and 0xFFF4184B ask `tx_source_is_operator`, `dv_auto_tx_pending`, `dsp_tx_running` and run the message service.

## Open questions

- `setting_gps_auto_tx` and `setting_dv_data_tx` have no caller and no table entry.

*(Resolved: `0xDA7E`/`0xDA7F` are the previous 16-bit TX request word from `M10_transmit_control_and_tuner.md` — high byte `0xDA7E`: b7 CI-V `1C 00`, b6 VOX, b5 CW break-in, b4 DATA jack PTT, b3 SEND input P35/P36, b2 second PTT P37, b1 FM DTCS turn-off tail, b0 tuner carrier; low byte `0xDA7F`: b7 unused, b6 DV TX end running, b5 DV auto data TX, b4 controller mic PTT, b3 DV TX hold, b2 voice memory, b1 DTMF memory, b0 RTTY memory. `0x0850`, written only by `freq_record_update` at `0xFFF35D9B` and cleared by `0xFFF35FF2`, caches the previous DV receive frequency in Hz so a jump of 5000 Hz or more triggers `dv_link_restart`.)*

## Functions

- **`0xFFF4DB38`** `dr_to_field_selected` (`sub_FFF4DB38`) — Returns 1 when the DR screen cursor is on the TO field (`sub_FFF571AF` not 0), 0 when it is on FROM; row test for quick-menu row 0x2A (SKIP), which is hidden if TO is selected. [high]
- **`0xFFF4DB72`** `dr_from_group_select` (`sub_FFF4DB72`) — Makes group `r1` the FROM group. If it differs from the present one, `sub_FFF4D0F5(group,1)` finds its first usable repeater; when there is none (0xFFFF) it returns 1 and changes nothing. Otherwise the repeater and group are stored (`sub_FFF5720E`, `sub_FFF5721B`), the repeater is written into the operating record (`sub_FFF3EFC1`) and the DR screen is refreshed; returns 0. Also stepped through by the group key (0xFFF4CBF0). The quick-menu row filter for it is the tail chunk 0xFFF4DB42. [high]
- **`0xFFF4DBB2`** `dr_to_group_select` (`sub_FFF4DBB2`) — The same for the TO field: only when TO is not yet a gateway repeater of group `r1` does it take the first repeater of the group that has a gateway call (`sub_FFF4D22C`), set the TO type to 1 and apply it (`sub_FFF3EFEA`). Returns 1 when the group has no gateway repeater. Row filter: tail chunk 0xFFF4DB64. [high]
- **`0xFFF4DBF6`** `dstar_reset_defaults` (`sub_FFF4DBF6`) — Reset of the D-STAR user data: with `r1` = 0 blanks the five TX messages in EEPROM, the 20-character GPS message 0xC35B and the six MY call signs. In every case clears the RX history (`sub_FFF59A9E`) and TX history (`sub_FFF5A8A8`) and puts the DSP option flags back (`sub_FFF449D0(0)`, `sub_FFF449B5` with 0xDB7E b2). [high]
- **`0xFFF4DC43`** `dstar_clear_selected_slots` (`sub_FFF4DC43`) — Clears 0xC797 and 0xC798 together: no TX message selected, MY call sign memory 1. Part of the reset sequence at 0xFFF1C774. [high]
- **`0xFFF4DC4D`** `dstar_session_init` (`sub_FFF4DC4D`) — Power-on initialisation of all D-STAR parts: DV link and slow-data modules (0xFFF468B8 .. 0xFFF460BA), PTT lock bit and repeater time limit phase (`sub_FFF5054D`), own call sign from slot 0xC798 into 0xEA22, received call data, data rings; its tail at 0xFFF4EB62 presets the request byte 0xE6E5 and the shadow values 0xE6E7-0xE6FE to 0xFF so that everything is sent once, clears 0xE6FF-0xE702 and 0xE704-0xE706, and clears the reception-wanted and test bits of 0xE9E0. [high]
- **`0xFFF4DC97`** `dv_unit_set_present` (`sub_FFF4DC97`) — Sets 0xE9DF = 1, the flag "DV circuit fitted" that the data port code tests. [high]
- **`0xFFF4DCA1`** `rx_mode_shown` (`sub_FFF4DCA1`) — Returns the operating mode of the displayed channel (low nibble of 0xD5EB; 8 = DV) or 0xFF when the channel is blank (0xD3BE b7). [high]
- **`0xFFF4DCB9`** `tx_mode_is_dv` (`sub_FFF4DCB9`) — Returns 1 if the transmit record is valid (0xD5F8 b7 clear) and its mode nibble in 0xD5F9 is 8, DV. [high]
- **`0xFFF4DCCF`** `rx_mode_is_dv` (`sub_FFF4DCCF`) — Returns 1 if the receiver really works in DV: normally the mode of 0xD5F2, during a scan of kind 1 the mode of the scanned record 0xD410; for other scan kinds it always returns 1. [high]
- **`0xFFF4DCFA`** `is_transmitting` (`sub_FFF4DCFA`) — Returns bit 7 of 0xD5A8, the transmit state of the radio. [high]
- **`0xFFF4DD08`** `tx_source_is_operator` (`sub_FFF4DD08`) — Returns 1 if any operator/voice/DTMF TX source bit in `0xDA7E`/`0xDA7F` is active (`0xDA7E` b7 CI-V, b6 VOX, b3 SEND, b2 second PTT; `0xDA7F` b7 unused, b4 controller mic PTT, b2 voice memory, b1 DTMF memory), excluding automatic DV data/hold, tuner, DTCS tail, DATA PTT, CW break-in and RTTY. [high]
- **`0xFFF4DD34`** `dv_auto_tx_pending` (`sub_FFF4DD34`) — Returns 1 if an automatic DV transmission waits or runs: a message (0xDCB9 b6), user data or a position (0xDCB9 b7) or an auto reply (0xDB7F b6). [high]
- **`0xFFF4DD55`** `any_tx_request` (`sub_FFF4DD55`) — Returns 1 if any of ten request bits in the TX request word 0xDA7C/0xDA7D is set (b7, b6, b3, b2 of the first byte, b7, b5, b4, b3, b2, b1 of the second). [high]
- **`0xFFF4DD8B`** `dv_reset_on_mode_change` (`sub_FFF4DD8B`) — Called when the operating record was applied: if the receive mode or the blank state differs from the copies 0xD614/0xD615, orders a DV reception reset (`sub_FFF44E23`), drops a prepared auto reply (`sub_FFF445C9`, 0xDB7F b7) and ends the current received call. While transmitting it only sets the mode copy to 0xFF, so the reset follows when TX ends. [high]
- **`0xFFF4DDEF`** `duplicate_check_running` (`sub_FFF4DDEF`) — Returns 1 while the repeater editor (0xEAEC) or the call sign editor (0xF1E5) waits for its duplicate call sign search. [high]
- **`0xFFF4DE08`** `request_display_update` (`sub_FFF4DE08`) — Sets 0xD5AB b4, the general "redraw the screen" request; 53 callers. [high]
- **`0xFFF4DE11`** `setting_bk` (`sub_FFF4DE11`) — Returns setting 0xC344, BK (break-in communication flag of the TX header). [high]
- **`0xFFF4DE1B`** `setting_emr` (`sub_FFF4DE1B`) — Returns setting 0xC345, EMR (emergency flag of the TX header). [high]
- **`0xFFF4DE25`** `setting_gps_auto_tx` (`sub_FFF4DE25`) — Returns setting 0xC349, the GPS Auto TX interval index. No caller found. [high]
- **`0xFFF4DE2F`** `setting_dv_data_tx` (`sub_FFF4DE2F`) — Returns setting 0xC33D, DV Data TX (PTT or automatic). No caller found. [high]
- **`0xFFF4DE39`** `digital_squelch_type` (`sub_FFF4DE39`) — Returns bits 4-3 of record byte +5 of the active 36-byte operating record (0xD3BF + 0xD5AD * 0x24): 0 off, 1 DSQL call sign squelch, 2 CSQL code squelch. [high]
- **`0xFFF4DE55`** `duplex_active_no_split` (`sub_FFF4DE55`) — Returns 1 if the active record has a duplex direction (byte +5 bits 2-1) and split is off (0xD3BE b6). Its two callers use it for the "via repeater" flag of the D-STAR header. [high]
- **`0xFFF4DE82`** `digital_code_value` (`sub_FFF4DE82`) — Returns record byte +0x0E, the CSQL digital code 00-99. [high]
- **`0xFFF4DE97`** `auto_reply_get` (`sub_FFF4DE97`) — Returns setting 0xC33C, Auto Reply (0 off, 1 on, 2 voice). [high]
- **`0xFFF4DEA1`** `auto_reply_set` (`sub_FFF4DEA1`) — Writes Auto Reply 0xC33C; value 0 also clears 0xD6BF b7. Requests a redraw. [high]
- **`0xFFF4DEC0`** `gps_sentence_mask` (`sub_FFF4DEC0`) — Builds and returns the bit mask of NMEA sentences for DV-G transmission from settings 0xC355-0xC35A: RMC 0x10, GGA 0x08, GLL 0x04, GSA 0x02, VTG 0x01, GSV 0x20. GSA, VTG and GSV are left out when the position is typed in by hand (`sub_FFF54E36`). An empty mask becomes 0x08 (GGA). [high]
- **`0xFFF4DF0E`** `tx_message_read` (`sub_FFF4DF0E`) — Reads DV TX message `r2` (1-5), 20 characters, from EEPROM 0x1B5B9 + (n-1)*20 to `r1` and returns the EEPROM read result. [high]
- **`0xFFF4DF2A`** `tx_message_write` (`sub_FFF4DF2A`) — Writes DV TX message `r2` (1-5) to EEPROM 0x1B5B9 + (n-1)*20 and returns the EEPROM write result. [high]
- **`0xFFF4DF46`** `tx_message_editor_ok` (`sub_FFF4DF46`) — OK callback of the TX message editor (set at 0xFFF4DF5F): stores the text into the message of the cursor row 0x3420, sets beep 4 and returns 1. [high]
- **`0xFFF4DF5F`** `tx_message_editor_open` (`sub_FFF4DF5F`) — Copies the message of the cursor row to 0xD6AB and opens the text editor on it (field 3, 20 characters). [high]
- **`0xFFF4DF92`** `tx_message_clear` (`sub_FFF4DF92`) — Blanks TX message `r1`: the visible row text at 0x904 + (n&3)*20, the EEPROM copy and, if this message is the one in use (0xD696), the active text 0xD697; returns the EEPROM write result. [high]
- **`0xFFF4DFD2`** `tx_message_select` (`sub_FFF4DFD2`) — Selects the message to transmit: stores the number in 0xC797 (0 = off) and loads its 20 characters into 0xD697, from pointer `r2` when given, else from EEPROM. [high]
- **`0xFFF4E02F`** `tx_message_list_rows` (`sub_FFF4E02F`) — Fills the four visible rows of the TX MESSAGE page starting at message `r1`: number to 0x8FC, text to 0x904; rows after message 5 get 0xFFFF. The loop is the shared code at 0xFFF4DFF7. [high]
- **`0xFFF4E033`** `ur_call_get` (`sub_FFF4E033`) — Unpacks the UR call sign (record +0x0F) of the active operating record to 8 characters at `r1`. [high]
- **`0xFFF4E04A`** `ur_call_packed_ptr` (`sub_FFF4E04A`) — Returns a pointer to the 7-byte packed UR call sign of the active record, 0xD3CE + 0xD5AD*0x24. [high]
- **`0xFFF4E05E`** `rec_ur_call_set` (`sub_FFF4E05E`) — Packs the 8-character call `r2` into field +0x0F (UR) of operating record `r1`. [high]
- **`0xFFF4E064`** `rec_ur_call_copy` (`sub_FFF4E064`) — Copies an already packed 7-byte call `r2` into the UR field +0x0F of record `r1`. [high]
- **`0xFFF4E06B`** `r1_call_get` (`sub_FFF4E06B`) — Unpacks the access repeater call R1 (record +0x16) of the active record to `r1`. [high]
- **`0xFFF4E082`** `r1_call_packed_ptr` (`sub_FFF4E082`) — Returns a pointer to the packed R1 call of the active record, 0xD3D5 + 0xD5AD*0x24. [high]
- **`0xFFF4E096`** `rec_r1_call_set` (`sub_FFF4E096`) — Packs an 8-character call into the R1 field +0x16 of a record. [high]
- **`0xFFF4E09D`** `rec_r1_call_copy` (`sub_FFF4E09D`) — Copies a packed call into the R1 field +0x16 of a record. [high]
- **`0xFFF4E0A5`** `r2_call_get` (`sub_FFF4E0A5`) — Unpacks the gateway/link repeater call R2 (record +0x1D) of the active record to `r1`. [high]
- **`0xFFF4E0BC`** `r2_call_packed_ptr` (`sub_FFF4E0BC`) — Returns a pointer to the packed R2 call of the active record, 0xD3DC + 0xD5AD*0x24. [high]
- **`0xFFF4E0D0`** `rec_r2_call_set` (`sub_FFF4E0D0`) — Packs an 8-character call into the R2 field +0x1D of a record. [high]
- **`0xFFF4E0D7`** `rec_r2_call_copy` (`sub_FFF4E0D7`) — Copies a packed call into the R2 field +0x1D of a record. [high]
- **`0xFFF4E0DF`** `name_append_gateway_g` (`sub_FFF4E0DF`) — Adds " G" (0x20 0x47) after the last visible character of repeater name `r1`, trimmed to at most `r2` - 2 characters by `sub_FFF1B387`; an empty name stays empty. Marks a gateway in tickers and lists. [high]
- **`0xFFF4E101`** `rx_call_auto_write` (`sub_FFF4E101`) — Carries out RX Call Sign Write and RX Repeater Write after a call to this station, only outside DR mode and only when the response bits of the header (0xE9E4 b2-0) are 0. With 0xC340 on and the UR page (screen 0xBB) not open, the caller 0xE9F4 becomes UR. With 0xC341 on, the "via repeater" bit 6 clear and none of screens 0xBC, 0xBD, 0x85 open, the received calls 0xEA08 and 0xEA00 become R1 and R2. Blank or unchanged calls are skipped; the CS page 0x83 is redrawn. [high]
- **`0xFFF4E38A`** `rx_header_for_me` (`sub_FFF4E38A`) — Run for every published header: if the called station 0xEA10 equals the own call 0xEA22 (8 characters, not blank), loads the active record to the work area, runs `rx_call_auto_write` and then the Digital Repeater Set step at 0xFFF4E266. That step needs setting 0xC33F, no DR mode and response bits = 1 (answer of a repeater that cannot relay): it sets R1 to the repeater's call 0xEA08 when it differs (module letters 'A' and space count as equal), R2 as well if it was the same as R1, and R2 to 0xEA00 when that ends in 'G'. A change shows the "SET:" ticker (type 4) with beep 3. [high]
- **`0xFFF4E3C5`** `civ_dv_rx_status` (`sub_FFF4E3C5`) — Builds and returns the DV status byte for CI-V `20 02`: b6 DV signal received (0xE9E1 b4), b5 the last call was ended normally by the other station (0xD618 b7; also set at power-on and when the reception is broken off by a mode change, transmission or power save), b4 audio open (0xE9E2 b7 or 0xD618 b6), b3 BK call, b2 EMR call, b1 signal other than DV (0xE9E3 b1), b0 packet loss (L icon, `sub_FFF24D3D`). When the shown mode is not DV only b5 can be set. It keeps b7, b1 and b0 of 0xD618 so that b5 survives a change of mode. [high]
- **`0xFFF4E488`** `my_call_slot_read` (`sub_FFF4E488`) — Reads MY call sign memory `r2` (0-5) to `r1` and returns the EEPROM read result; plain forward to `sub_FFF4EEB5`. [high]
- **`0xFFF4E48E`** `civ_set_ur_call` (`sub_FFF4E48E`) — Sets UR of the active record to the 8 characters at `r1` through the work area 0xD5C1 (read record, pack, write back). Called by the CI-V call sign command. [high]
- **`0xFFF4E4AB`** `civ_set_r1_call` (`sub_FFF4E4AB`) — Sets R1 the same way. If the new call ends in 'G' in column 8 and R2 is not blank, that 'G' of R1 is replaced by a space (an access repeater cannot be the gateway) and 1 is returned; else 0. [high]
- **`0xFFF4E4FC`** `civ_set_r2_call` (`sub_FFF4E4FC`) — Sets R2. When the present R1 ends in 'G' and the new R2 is not blank, the 'G' of R1 is replaced by a space and the function returns 1. [high]
- **`0xFFF4E555`** `my_call_select` (`sub_FFF4E555`) — Selects MY call sign memory `r1`: number to 0xC798, the 8+4 characters to 0xEA22 (from `r2` or EEPROM), then has the NMEA block (`sub_FFF47156`), the D-PRS string (`sub_FFF4A2BD`) and the DV TX header (0xFFF43BA1) rebuilt with the new call. [high]
- **`0xFFF4E58B`** `tx_message_state_init` (`sub_FFF4E58B`) — Start-up: clears 0xD7C5 b7-b6 and copies the selected message number 0xC797 to the working copy 0xD696. [high]
- **`0xFFF4E5A6`** `eeprom_queue_init` (`sub_FFF4E5A6`) — Marks the one-entry EEPROM request block at 0x870 as free. [high]
- **`0xFFF4E5B0`** `eeprom_queued_read` (`sub_FFF4E5B0`) — EEPROM read for code outside the main task: files request 1 with address 0x874, buffer 0x878, length 0x87C, yields (`sub_FFF430F9`) until the main loop has served it and returns 0. Reached through table 0xFFF87670[0]. [high]
- **`0xFFF4E5D2`** `eeprom_queued_write` (`sub_FFF4E5D2`) — The write counterpart (request 2, returns 0), reached through table 0xFFF87668[0]. [high]
- **`0xFFF4E5F4`** `eeprom_queue_serve` (`sub_FFF4E5F4`) — Main-loop side of the queue: does nothing while 0xDA28 (bus busy delay) runs; a read is done at once, a write one 32-byte EEPROM page per call, moving address and length forward until nothing is left, then frees the block. [high]
- **`0xFFF4E661`** `worker_drain_at_shutdown` (`sub_FFF4E661`) — Before power-off: keeps running the EEPROM queue and the worker result handler (`sub_FFF57EA9`) until the worker task has no job left (`sub_FFF57E9A`). [high]
- **`0xFFF4E675`** `dv_test_mode_off` (`sub_FFF4E675`) — Clears 0xE703 and sends DSP test mode 0 (`sub_FFF453E0(0)`). [high]
- **`0xFFF4E683`** `dv_test_mode_follow` (`sub_FFF4E683`) — Follows the DV check flag 0xAAF5: when it switches on sets the second byte (debug replay) of DSP command `04 40` to 2, when it switches off to 0, each time with a reception reset. [high]
- **`0xFFF4E6B0`** `dv_mode_edge` (`sub_FFF4E6B0`) — Compares "receiver is in DV" with 0xE6FF; on the watched channel of the priority watch the mode of 0xD410 counts, and a DR watch always counts as DV. On a change clears the receive flags 0xE9E2/0xE9E3 and the other-signal detector and redraws if an icon was on. [high]
- **`0xFFF4E732`** `other_signal_weak_set` (`sub_FFF4E732`) — Sets or clears 0xE9E3 b2, "squelch open without DV frames" (first stage), and redraws on a change. [high]
- **`0xFFF4E753`** `other_signal_confirmed_set` (`sub_FFF4E753`) — Sets or clears 0xE9E3 b1, "signal is not DV" (second stage), and redraws on a change. [high]
- **`0xFFF4E774`** `other_signal_detect` (`sub_FFF4E774`) — Detects an analogue signal in DV mode. Timer 0x3FCA (4 ms units, start 750 = 3 s) runs while the squelch is open and no DV frame has been seen (0xE9E3 b0 = 0): after 0.5 s stage b2 is set, after 3 s stage b1. A decoded frame (b0) clears both, closing the squelch clears b2 at once and b1 after another 3 s. While a weather channel is being sampled (`sub_FFF4382A(1)` not 0) nothing changes in DV. Receiver off resets everything, also the EMR and BK bits. [high]
- **`0xFFF4E840`** `other_signal_reset` (`sub_FFF4E840`) — Clears 0xE9E3 b2-b0 and restarts the 3 s timer. [high]
- **`0xFFF4E85D`** `dv_analog_monitor_select` (`sub_FFF4E85D`) — Decides whether the audio path must be switched to FM while the mode is DV and mirrors the result to 0xD5AC b3 with an audio update. With the monitor key (0xD5A8 b6): setting 0xC33E analogue → yes, auto → yes unless a DV frame was seen, digital → no. Without the key: yes when the signal was found not to be DV, DV Auto Detect 0xC342 is on and no digital squelch is set. [high]
- **`0xFFF4E8EF`** `not_on_main_screen` (`sub_FFF4E8EF`) — Returns 1 if a menu page is shown (screen number 0xC0D9 above 0x24 except 0x77) or the quick menu 0x0B is open. [high]
- **`0xFFF4E912`** `auto_tx_blocked` (`sub_FFF4E912`) — Returns 1 when no automatic DV transmission may start: menu page open (`sub_FFF4E8EF`), scan running (`sub_FFF36DD6`), scan active flag `0xC101` b7 set, or PTT refused (`tx_blocked` `0xFFF0E697`). [high]
- **`0xFFF4E93D`** `dv_tx_edges` (`sub_FFF4E93D`) — Follows the transmitter in DV. At TX start it requests the TX history/log entry (`sub_FFF5354F`) and the TX call sign ticker if 0xC32F is on and no DTMF memory is being sent. When the RF envelope is up (0xDA85 b2) and 0xDA12 has expired it clears the data hold and tells the DSP to transmit (`sub_FFF44E47(1)`); otherwise it holds. A transmission by the operator switches Auto Reply off. It also keeps 0xE9E1 b7 "automatic TX not allowed" (transmit mode not DV, menu, scan, watched priority channel, PTT refused, service mode, time-out phase 3) and b6 "receiver not in DV" (also set together with b7). A change of b7 restarts or stops the GPS Auto TX timer; a change of b6, or b7 being set, drops a prepared auto reply. [high]
- **`0xFFF4EAF2`** `digital_squelch_push` (`sub_FFF4EAF2`) — Compares squelch type and digital code with the copies 0xE6E7/0xE6E8 and orders a new squelch message to the DV DSP (`sub_FFF44540`) if the type changed, or if the code changed while CSQL is on. [high]
- **`0xFFF4EB2B`** `dv_tx_header_at_ptt` (`sub_FFF4EB2B`) — Once per DV transmission (latch 0xE705) sends the header flags and squelch data (`sub_FFF43BC1`, `sub_FFF43BAE`) and resets the DSP TX state (`sub_FFF44E36`). [high]
- **`0xFFF4EBC0`** `dstar_service` (`sub_FFF4EBC0`) — Main-loop service of the DV state. Copies the DV check condition 0xAAF5 to 0xE700 b7 (0xE700 b6 and b3-0 form a four-pass filter, but b7 follows at once in both directions; always 0 outside DV), sets 0xE9E0 b7 "DV reception wanted" (mode DV, no clone running, not analogue monitor) and b4 "test mode", then runs fourteen sub-services: DSP receive enable, TX edges, call sign changes, squelch, timer, GPS setup, other-signal detector, monitor choice and the GPS icon refresh. [high]
- **`0xFFF4ECED`** `dsp_rx_enable_update` (`sub_FFF4ECED`) — Tells the DV DSP to receive only if DV reception is wanted, the radio is not transmitting and a signal condition 0xD5B2 or 0xD5B3 is present (`sub_FFF44E04`, 0xFFF44557). [high]
- **`0xFFF4ED2A`** `call_sign_change_push` (`sub_FFF4ED2A`) — Compares UR, R1 and R2 of the active record with the copies 0xE6F8, 0xE6F1, 0xE6EA; on any difference refreshes the copies and rebuilds the TX header (`sub_FFF43B83`). [high]
- **`0xFFF4ED9B`** `dsp_test_flag_push` (`sub_FFF4ED9B`) — Serves request 0xE6E5 b7: sets the first byte of DSP command `04 40` to 2 (PN9 pattern) or 0 (off) according to 0xE9E0 b4 (`sub_FFF453C8`). [high]
- **`0xFFF4EDBF`** `dsp_mic_mute_push` (`sub_FFF4EDBF`) — Serves request 0xE6E5 b6: sends the TX hold state 0xE9E1 b5 as the microphone mute bit (`sub_FFF44DE5`). [high]
- **`0xFFF4EDE1`** `dv_link_restart` (`sub_FFF4EDE1`) — Serves request 0xE6E5 b5 (set by `freq_record_update` on a >= 5 kHz DV frequency jump from cached `0x0850`): clears 0xE6E5 b5, loads the 210 ms timer 0xE9CC and resets the DV receiver state (`dv_rx_signal_clear` `0xFFF4547F`, `dv_event_status_force` `0xFFF45DB3`, `dv_rx_restart` `0xFFF44E23`). [high]
- **`0xFFF4EE03`** `gps_auto_tx_stop_outside_dv` (`sub_FFF4EE03`) — Reloads the GPS Auto TX timer on every pass while the transmit mode is not DV, so it never expires there. [high]
- **`0xFFF4EE0F`** `gps_tx_config_push` (`sub_FFF4EE0F`) — On a change of GPS TX Mode 0xC348 between off and on, or on request 0xE6E6, computes the sentence mask (0 when off, in test mode or without GPS source) and hands it to the NMEA sender (`sub_FFF4715F`), then restarts it and rebuilds the D-PRS string. [high]
- **`0xFFF4EE84`** `active_squelch_type` (`sub_FFF4EE84`) — Returns 0xE6E7, the digital squelch type last given to the DSP. [high]
- **`0xFFF4EE8D`** `active_digital_code` (`sub_FFF4EE8D`) — Returns 0xE6E8, the digital code last given to the DSP. [high]
- **`0xFFF4EE96`** `my_calls_blank_all` (`sub_FFF4EE96`) — Writes 12 spaces into each of the six MY call sign memories. [high]
- **`0xFFF4EEB5`** `my_call_eeprom_read` (`sub_FFF4EEB5`) — Reads the 12 bytes (call 8 + note 4) of MY call memory `r2` from EEPROM 0x187C7 + n*12 and returns the EEPROM read result. [high]
- **`0xFFF4EECD`** `my_call_eeprom_write` (`sub_FFF4EECD`) — Writes MY call memory `r2`, 12 bytes, at EEPROM 0x187C7 + n*12 and returns the EEPROM write result. [high]
- **`0xFFF4EEE5`** `rx_history_eeprom_access` (`sub_FFF4EEE5`) — Reads or writes one field of an RX history record in EEPROM and returns byte +1 of the parameter block. The parameter block holds +0 queued flag (1 = through the main loop, 0 = direct; selects the entry in the routine table), +1 return value, +2 write (table 0xFFF87668) or 0 read (table 0xFFF87670), +3 field, +4 record 1-50, +8 buffer. Base 0x19B01, 46 bytes per record; field codes are listed under Key data. Writing field 9 (flag byte at 0x19ACE + n) also updates the two RAM flag bitmaps (`sub_FFF59D52`). [high]
- **`0xFFF4F197`** `tx_history_eeprom_access` (`sub_FFF4F197`) — The same kind of access for the transmit history (returning byte +1 of the parameter block): field 0 = access repeater list at 0x1B4C9 (10 x 8), field 1 = called station list at 0x1B519 (20 x 8), index in +4. [high]
- **`0xFFF4F20F`** `rx_call_data_clear` (`sub_FFF4F20F`) — Clears all data of the received call: header flags 0xE9E4, receive flags, caller, both repeater calls, called station and message (spaces), and sets the markers "no call received" (0xE9E7 b7) and "no message received" (b6). [high]
- **`0xFFF4F2D1`** `dv_tx_hold_on` (`sub_FFF4F2D1`) — Sets 0xE9E1 b5, which keeps the DSP microphone muted, and requests the DSP message. [high]
- **`0xFFF4F2E6`** `dv_tx_hold_off` (`sub_FFF4F2E6`) — Releases the mute bit 0xE9E1 b5 and requests the DSP message, when it was set. [high]
- **`0xFFF4F2FB`** `active_record_write_back` (`sub_FFF4F2FB`) — Forward to `sub_FFF3EEFF`: stores the work area 0xD5C1 into the active operating record. [high]
- **`0xFFF4F2FF`** `dv_audio_opened_latch` (`sub_FFF4F2FF`) — While a DV signal is received (0xE9E1 b4 and 0xE9E2 b6), copies the digital squelch state 0xE9E2 b7 into 0xE9E1 b3. At the end of the reception this bit decides about the standby beep. [high]
- **`0xFFF4F318`** `dv_reception_abort` (`sub_FFF4F318`) — If a DV signal was being received (0xE9E1 b4), clears 0xE9E1 b4 and b3 and sets 0xD618 b7. Called when the receiver is taken away: mode change, transmission, power save. [high]
- **`0xFFF4F32F`** `dv_data_rings_clear` (`sub_FFF4F32F`) — Empties the ring of received DV data (0x3E2A and 0x3E2C) and the ring of DV data to transmit (0xE7D0). [high]
- **`0xFFF4F342`** `ring200_put` (`sub_FFF4F342`) — Appends `r3` bytes from `r2` to a 200-byte ring at `r1` whose write index is the byte at +0xC8. No overflow test. [high]
- **`0xFFF4F393`** `dv_rx_data_put` (`sub_FFF4F393`) — Appends received DV slow data to the 768-byte ring 0x3B2A (write index 0x3E2A); the copy loop is at 0xFFF4F369. [high]
- **`0xFFF4F3A3`** `dv_tx_data_put` (`sub_FFF4F3A3`) — Appends host data to the 200-byte transmit data ring 0xE708. [high]
- **`0xFFF4F3B3`** `dv_rx_data_to_port` (`sub_FFF4F3B3`) — Sends received DV data out of the serial port set to DV Data: takes up to 15 bytes from ring 0x3B2A when the TX buffer is free (0xDB8 = 0) and starts them with `sub_FFF50505`. If the DV unit is missing, the mode is not DV, the port sends GPS data or no port has the function, the ring is emptied. [high]
- **`0xFFF4F435`** `gps_rx_ring_clear` (`sub_FFF4F435`) — Clears both indices 0xE89A/0xE89B of the GPS receive ring. [high]
- **`0xFFF4F46F`** `gps_rx_ring_put` (`sub_FFF4F46F`) — Appends bytes from the GPS port to the 200-byte ring 0xE7D2 through the loop at 0xFFF4F43F. [high]
- **`0xFFF4F482`** `gps_tx_mode_is_dva` (`sub_FFF4F482`) — Returns 1 if GPS TX Mode 0xC348 is 2 (DV-A, D-PRS). Used by the slow-data receive code. [high]
- **`0xFFF4F491`** `gps_tx_mode_is_dva_nmea` (`sub_FFF4F491`) — Returns 1 if GPS TX Mode 0xC348 is 2 (DV-A); second copy of the DV-A test, used by the NMEA parser. [high]
- **`0xFFF4F4A0`** `dprs_unproto_copy` (`sub_FFF4F4A0`) — Copies the unproto address 0xC36F (56 characters) without trailing spaces to `r1` and returns its length. [high]
- **`0xFFF4F4C9`** `dprs_data_type_char` (`sub_FFF4F4C9`) — Writes the APRS data type: '/' (position with time) if Time Stamp 0xC3A8 is on and the position is not manual (`r2` = 0), else '!'. Returns 1. [high]
- **`0xFFF4F4E5`** `dprs_time_stamp` (`sub_FFF4F4E5`) — Writes the 7-character APRS time stamp: setting 1 = day/hour/minute from 0xC02 plus 'z', setting 2 = hour/minute/second from 0xBFC plus 'h'. Returns 7, or 0 when off or for a manual position. [high]
- **`0xFFF4F527`** `dprs_latitude` (`sub_FFF4F527`) — Writes the 8-character latitude `ddmm.mmN`: GPS text 0xC08, or the manual position with the point inserted. Returns 8. [high]
- **`0xFFF4F55D`** `dprs_longitude` (`sub_FFF4F55D`) — Writes the 9-character longitude `dddmm.mmE`: GPS text 0xC10 or the manual position. Returns 9. [high]
- **`0xFFF4F59B`** `dprs_course_speed` (`sub_FFF4F59B`) — Writes the data extension `ccc/sss` from course 0xC19 and speed 0xC1C if setting 0xC3A7 is on and the position is from GPS. Returns 7 or 0. [high]
- **`0xFFF4F5D7`** `dprs_comment` (`sub_FFF4F5D7`) — Copies the D-PRS comment 0xC3B4 without trailing spaces; the maximum is 43 characters, 36 with course/speed, and 8 less when the altitude is sent. Returns the length. [high]
- **`0xFFF5054D`** `tx_message_timer_init` (`sub_FFF5054D`) — Start-up: clears 0xE9E6 b7 (a PTT lock tested by `tx_blocked` 0xFFF0E697) and the repeater time limit phase 0xE9C8. [high]
- **`0xFFF5055F`** `tx_message_enabled` (`sub_FFF5055F`) — Returns 1 if a TX message is selected (0xC797 not 0) and the DSP is not in test mode (0xE9E0 b4). [high]
- **`0xFFF50579`** `dsp_tx_state_poll` (`sub_FFF50579`) — Copies the "transmitting" status bit of the DV DSP (`sub_FFF45471`) to 0xE9DE. If the DSP still reports transmission although the transmit bit is no longer requested (`sub_FFF45D76` = 0) and counter 0xDA3B has reached 125, it clears the state and the stored status bit (0xFFF45488). [high]
- **`0xFFF505AE`** `dsp_tx_running` (`sub_FFF505AE`) — Returns 1 if the DV DSP is transmitting (0xE9DE = 1) and the transmit mode is DV (`tx_mode_is_dv` `0xFFF4DCB9`); asked by the TX sequencer before it drops the carrier. [high]
- **`0xFFF505CB`** `tx_message_send_service` (`sub_FFF505CB`) — During a DV transmission sends the selected TX message once at the start (latch 0xE9DD b7, and 0xDB71 b7) and again each time timer 0xE9C9 expires, that is every 30 s. Ends the latch when the transmission ends. [high]
- **`0xFFF5062F`** `dv_timeout_phase1` (`sub_FFF5062F`) — Starts the repeater time-out: 0x3FC8 = 570 s, phase 0xE9C8 = 1, but only when working duplex without split (via a repeater). Called by the TX time-out control at 0xFFF41F9C. [high]
- **`0xFFF5065F`** `dv_timeout_phase2` (`sub_FFF5065F`) — Phase 2 of the DV repeater time-out (`M10_transmit_control_and_tuner.md`): loads 0x3FC8 = 20 s and sets phase 0xE9C8 = 2 (the warning period between 570 s and the 590 s forced stop). [high]
- **`0xFFF50672`** `dv_timeout_phase3` (`sub_FFF50672`) — Phase 3 of the DV repeater time-out: loads 0x3FC8 = 5 s and sets phase 0xE9C8 = 3 (5 s post-stop interval in which `dv_tx_edges` keeps automatic transmission locked). [high]
- **`0xFFF50685`** `dv_timeout_cancel` (`sub_FFF50685`) — Clears phase and timer 0x3FC8 if a phase was active. [high]
- **`0xFFF5069E`** `tx_message_timer_reload` (`sub_FFF5069E`) — Loads 0xE9C9 with 150 ticks of 200 ms = 30 s until the message is repeated. [high]
- **`0xFFF52592`** `dstar_timers_clear` (`sub_FFF52592`) — Sets all 26 D-STAR timers and the prescalers 0xE9DB/0xE9DC to 0 at start-up. [high]
- **`0xFFF52675`** `dstar_timers_tick` (`sub_FFF52675`) — Called every millisecond from the timer interrupt (vector 111). Counts down the 1 ms timers, every 4th call the 4 ms timers, every 200th the 200 ms timers and every 5th of those the 1 s timers; 0xE9D9, 0xE9CA and 0xE9D8 count up. The list is under Key data. [high]
- **`0xFFF53545`** `tx_log_request_clear` (`sub_FFF53545`) — Start-up: clears the "log this transmission" request 0xEBEB. [high]
- **`0xFFF5354F`** `tx_log_request` (`sub_FFF5354F`) — Sets 0xEBEB: the DV transmission that has just begun must be entered in the TX history. [high]
- **`0xFFF53559`** `tx_log_service` (`sub_FFF53559`) — Main-loop service for that request: as soon as worker queue 3 is empty and the name search of the access repeaters has ended, posts the TX history job (`sub_FFF5842A`), calls `sub_FFF445EC(0)` and clears the request. [high]
