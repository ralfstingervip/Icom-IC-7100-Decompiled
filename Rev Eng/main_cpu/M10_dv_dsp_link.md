# Link to the DV DSP (SPI, main CPU side)

The Main CPU controls the DV DSP (TMS320VC5505, D-STAR voice codec and modem) over a software SPI bus with short frames. This file covers the bus driver, the frame receiver and sender, the image of all DSP settings with "changed" flags, the store of received messages with event flags, and the start of the DSP's flash loader for firmware updates. The DSP side is described in `../dv_dsp/A_host_link.md`.

## How it works

### Bus

| Signal | Port | Direction | DSP pin |
|---|---|---|---|
| Clock | P70 | out, idle high | SPI clock |
| Data from DSP | P71 | in | |
| Data to DSP | P72 | out | |
| Chip select, low while a byte is exchanged | P73 | out | |
| Sleep request, high = DSP may stop its clocks | P74 | out | GP16 |
| "Slow data wanted" | P75 | in | GP17 |
| "Message available" | P76, IRQ14, vector 78 | in | GP15 |

Timer TPU10 (PCLK/4) paces the transfer. The compare interrupt, vector 161, exchanges exactly one byte with `dv_dsp_spi_xfer8` (0xFFF01F95) and sets the next compare to 45 us (0x22C counts) later; the first one comes after 50 us (0x266). When nothing is left to send or receive the timer stops.

### Frames

`[len][cmd][payload][FF]` in both directions; `len` counts itself and `cmd`. The idle byte is FF. The receiver accepts lengths 1 to 0x30. If the length is out of range or the last byte is not FF, it ignores everything up to the next FF. Known length/command pairs are copied to 0x37A5 and 0x37D8 is set; the main loop empties this single buffer. A new frame that arrives before that overwrites it, but the sender waits while the buffer is full.

**Main CPU to DV DSP.** Setters write into an image and set a flag; `dv_link_send_task` looks at one item after the other in rotating order and sends one frame at a time.

| Frame | Flag | Data | Meaning |
|---|---|---|---|
| `03 00 xx` | 0xDC61 b7 | 0xDC64 = 1 | link start and version request. Sent before all others; nothing else is sent until `0E 00` came back |
| `04 01 m1 m2` | 0xDC61 b6 | 0xDC65, 0xDC66 | mode bits (table below) |
| `29 03` + 39 bytes | 0xDC61 b5 | 0xDC67 | transmit header: 3 flags, RPT2 (8), RPT1 (8), UR (8), MY (12) |
| `03 05 xx` | 0xDC61 b4 | 0xDC8E | digital code to transmit, FF = none |
| `08 07` + 6 | 0xDC61 b3 | 0xDC8F | slow data: type byte and 5 bytes |
| `04 0A xx xx` | 0xDC61 b2 | 0x37DE | clock multiplier (never used) |
| `04 14 xx xx` | 0xDC62 b7 | 0xDC9B | record and playback gain (never used) |
| `04 15 xx xx` | 0xDC62 b6 | 0xDC9D | speaker volume and microphone gain (never used) |
| `04 16 xx xx` | 0xDC62 b5 | 0xDC9F | tone filters (never used) |
| `04 20 xx xx` | 0xDC62 b4 | 0xDCA1 | no setter; not known to the DSP firmware |
| `07 21` + 5 | 0xDC62 b3 | 0xDCA3 | no setter; not known to the DSP firmware |
| `0E 22` + 12 | 0xDC62 b2 | 0xDCA8 | DD data block; no setter |
| `12 30` + 16 | 0xDC62 b1 | 0x37E0 | eight modem parameters, big-endian: 6000, 0000, 2AF8, 000A, 0050, 0050, 0001, 0001. Sent once at start |
| `0C 31` + 10 | 0xDC62 b0 | 0x37F0 | five sync parameters: 0278, 0001, 0003, 0005, 0002. Sent once at start |
| `04 40 xx xx` | 0xDC63 b7 | 0xDCB4 | test modes: first byte 2 = PN9, second byte 2 = debug replay. 0 = off |
| `03 50 xx` | 0xDC63 b6 | 0xDCB6 | no caller; not known to the DSP firmware |
| `04 C1 33 93` | direct | - | start the flash loader; answer `02 C1` within 10 s |
| `0A CF` + 8 | direct | - | 8 bytes of a flash page; answer `02 CE` within 30 ms, 32 frames per 256-byte page |

The playback commands `A2 10` and `08 12` of the DSP are not used: the item for `08 12` (0xDC61 b0) has a setter but no sender.

Mode bytes of `04 01`:

| Bit | m1 (0xDC65, start value 34) | m2 (0xDC66, start value 31) |
|---|---|---|
| 0 | transmit | DV mode |
| 1 | end the slow data of this transmission (one shot) | record source is the transmitter |
| 2 | reset the receiver (one shot) | record |
| 3 | receiver on | playback |
| 4 | microphone muted | PCM instead of AMBE |
| 5 | recorder audio muted | stored only by the DSP |
| 6, 7 | path selects | 6: AMBE to the speaker, 7: send bit error rate |

**DV DSP to Main CPU.**

| Frame | Stored at | Event 0xDBD0 | Meaning |
|---|---|---|---|
| `0E 00` + 12 | 0xDBD4 | 0xDBCF = 1 | version text and strap flags; opens the link |
| `04 02 s1 s2` | 0xDBE0 | b7, b4 | status: s1 b0 transmitting, b1 DV signal, b2 end of reception, b5 packet loss, b6 playback busy; s2 reason for the end of reception, not read |
| `2C 04` + 42 | 0xDBE2 | b7, b6, b5, b4 | received header: 3 flags, RPT2, RPT1, UR, MY (12), CRC (2), result byte |
| `03 06 xx` | 0xDC0C | b3 | received digital code |
| `08 08` + 6 | 0xDC0D | 0xDBCD b3 | received slow data packet |
| `04 09 xx xx` | 0x37DA | b2 | bit error rate |
| `04 0B xx xx` | 0x37DC | b1 | clock multiplier; only the first payload byte is kept. Sent only as the answer to `04 0A`, so never in practice |
| `08 13` + 6 | 0xDC13 | - | recorded AMBE frame, not read |
| `0E 23` + 12 | 0xDC19 | - | received DD block, not read |
| `nn 51` + 1..8 | 0xDC25 | - | debug data, not read. The DSP firmware has only `10 51` (14 bytes), which it never sends and which this receiver would reject |
| `02 C1`, `02 CE`, `03 C0`, `07 CC` | 0x37A5 | - | answers of the flash loader; it sends only `02 C1` and `02 CE` |

`A3 11` (recorded PCM audio) is too long for this receiver and would be dropped. So the recorder of the radio cannot take its audio from this link.

The result byte 0xDC0B: b0-b2 copy of the status bits, b3 header not valid, b4 header rebuilt from slow data. A header message leaves status bits b0-b2 consistent with it.

### Sleep

`dv_dsp_sleep_control` raises P74 when the operating mode is not DV and nothing waits to be sent. After P74 goes low again, frames are held back for 7 ms, the wake-up time of the DSP. In DV mode sleep is blocked by 0xDC60 b4.

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| 0x3772, 0x3774 | transmit index and remaining bytes | FFF45673 |
| 0x3776, 0x37D2 | receive state (0 = wait for length, FF = command follows, else index) and length | FFF45673 |
| 0x3778 (45), 0x37A5 (45) | receive buffer and complete frame | FFF45760 |
| 0x37D4, 0x37D5, 0x37D6, 0x37D7, 0x37D8 | resynchronise, DSP request, transfer running, next byte, frame waiting | FFF45673 |
| 0xDC2D (50) | transmit buffer | FFF459AB |
| 0xDC5F | rotating item number 1-15 | FFF458BE |
| 0xDC60 | b7, b6 sleeping / waking, b5 nothing to send, b4 no sleep in DV mode, b0-b3 other sleep blocks | FFF45E82 |
| 0xDC61-0xDC63 | "changed" flags | FFF458BE |
| 0xDC64-0xDCB6, 0x37DE-0x37F8 | image of all settings | setters |
| 0xDBCD, 0xDBD0 | event flags for the main loop | FFF4577C |
| 0xDBD1 | header of this reception already processed | FFF45FD5 |
| 0xFFF9CCAD, 0xFFF9CCB7 | two gain tables, F9..02 (-7 to +2), 10 entries each | dumped |

## Interfaces

- Used by `M10_dv_callsigns_and_reception.md` (headers, squelch) and `M10_slow_data_and_gps.md` (slow data), and by the DV control functions at 0xFFF4E683-0xFFF4EDE1.
- Firmware update: `sub_FFF063A0` and `sub_FFF062B6`.

## Open questions

- Commands `04 20`, `07 21` and `03 50` are prepared here but do not appear in the DSP's command dispatcher. They probably belong to another product with the same source code.

## Functions

- **`0xFFF44B1E`** `dv_rx_store_clear` (`sub_FFF44B1E`) — Clears everything received from the DSP (status, header, code, slow data, bit error rate) and the event flags (0xDBCD, 0xDBD0 b7-b2; b1-b0 stay); sets the code to 0xFF. The version text 0xDBD4 and the AMBE frame 0xDC13 are not touched. [high]
- **`0xFFF44BE2`** `dv_link_init` (`sub_FFF44BE2`) — Power-up: sets the whole settings image to its start values, including modem and sync parameters whose flags are set, and resets the receive and transmit state. [high]
- **`0xFFF44D6E`** `dv_link_start_request` (`sub_FFF44D6E`) — Requests frame `03 00` with parameter R1 (1 at power-up), which opens the link and asks for the DSP version. [high]
- **`0xFFF44D88`** `dv_mode_path_b7` (`sub_FFF44D88`) — Sets path select bit 7 of mode byte 1 from R1; no caller. [high]
- **`0xFFF44DA7`** `dv_mode_path_b6` (`sub_FFF44DA7`) — Sets path select bit 6 of mode byte 1 from R1; no caller. [high]
- **`0xFFF44DC6`** `dv_mode_record_mute` (`sub_FFF44DC6`) — Sets or clears bit 5 of mode byte 1, recorder audio mute; no caller, so it stays at its start value 1. [high]
- **`0xFFF44DE5`** `dv_mode_mic_mute` (`sub_FFF44DE5`) — Sets bit 4 of mode byte 1, microphone mute, from flag 0xE9E1 b5 of the caller. [high]
- **`0xFFF44E04`** `dv_mode_rx_enable` (`sub_FFF44E04`) — Sets bit 3 of mode byte 1: the DSP receives only in DV mode with a signal present. [high]
- **`0xFFF44E23`** `dv_rx_restart` (`sub_FFF44E23`) — Requests the one-shot receiver reset (mode byte 1 b2) and clears the stored header. [high]
- **`0xFFF44E36`** `dv_slow_data_end` (`sub_FFF44E36`) — Requests the one-shot bit 1 of mode byte 1, which stops user slow data in the DSP. [med]
- **`0xFFF44E47`** `dv_mode_tx` (`sub_FFF44E47`) — Switches the DSP between transmit and receive (mode byte 1 b0). Clears the stored header; at the start prepares the slow data sender, at the end restarts timer 0xDA3C. [high]
- **`0xFFF44EA1`** `dv_mode_ambe_to_speaker` (`sub_FFF44EA1`) — Sets bit 6 of mode byte 2 and the matching sleep block 0xDC60 b0; no caller. The code before it at 0xFFF44E80 sets bit 7, bit error reports, for the voice error display. [high]
- **`0xFFF44EC5`** `dv_mode2_b5` (`sub_FFF44EC5`) — Sets bit 5 of mode byte 2, which the DSP only stores; no caller. [high]
- **`0xFFF44EE6`** `dv_mode_pcm` (`sub_FFF44EE6`) — Selects PCM or AMBE for record and playback (mode byte 2 b4); no caller, start value PCM. [high]
- **`0xFFF44F07`** `dv_mode_playback` (`sub_FFF44F07`) — Switches playback in the DSP on or off (mode byte 2 b3); unused in this firmware. [high]
- **`0xFFF44F28`** `dv_mode_record` (`sub_FFF44F28`) — Switches recording in the DSP on or off (mode byte 2 b2); unused in this firmware. [high]
- **`0xFFF44F49`** `dv_mode_record_source` (`sub_FFF44F49`) — Chooses receiver or transmitter as record source (mode byte 2 b1); unused. [high]
- **`0xFFF44F6A`** `dv_mode_dv` (`sub_FFF44F6A`) — Sets bit 0 of mode byte 2, DV mode; no caller, always on. [high]
- **`0xFFF44F8B`** `dv_tx_flag1` (`sub_FFF44F8B`) — Stores header flag byte 1 for transmission (0xDC67) and marks the header if it changed. [high]
- **`0xFFF44FA2`** `dv_tx_flag2` (`sub_FFF44FA2`) — Stores header flag byte 2 (0xDC68). The same function for byte 3 follows at 0xFFF44FBA. [high]
- **`0xFFF44FD2`** `dv_tx_rpt2` (`sub_FFF44FD2`) — Compares and stores the RPT2 field of the transmit header (0xDC6A, 8 bytes). [high]
- **`0xFFF44FFF`** `dv_tx_rpt1` (`sub_FFF44FFF`) — Compares and stores the RPT1 field of the transmit header (0xDC72). [high]
- **`0xFFF4502C`** `dv_tx_ur` (`sub_FFF4502C`) — Compares and stores the UR call sign of the transmit header (0xDC7A). [high]
- **`0xFFF45059`** `dv_tx_my` (`sub_FFF45059`) — Compares and stores the 12 characters MY and note (0xDC82). The setter of the digital code 0xDC8E follows at 0xFFF45086. [high]
- **`0xFFF4509D`** `dv_slow_data_type` (`sub_FFF4509D`) — Stores the type byte of the next slow data packet and marks the packet. [high]
- **`0xFFF450AE`** `dv_slow_data_bytes` (`sub_FFF450AE`) — Stores the five data bytes of the next slow data packet and marks it. [high]
- **`0xFFF450C3`** `dv_clock_multiplier` (`sub_FFF450C3`) — Stores the DSP clock multiplier for command `04 0A`; no caller. [med]
- **`0xFFF450DB`** `is_slow_data_pending` (`sub_FFF450DB`) — Returns true while a slow data packet has not been sent to the DSP yet. [high]
- **`0xFFF450E9`** `dv_ambe_playback_frame` (`sub_FFF450E9`) — Stores a 6-byte AMBE frame at 0xDC95 and sets flag 0xDC61 b0; no caller, and no sender uses the flag. [high]
- **`0xFFF450FE`** `is_ambe_playback_pending` (`sub_FFF450FE`) — Returns flag 0xDC61 b0; no caller. [high]
- **`0xFFF4510C`** `dv_record_gain` (`sub_FFF4510C`) — Translates step R1 with table 0xFFF9CCAD and stores the first byte of command `04 14`; no caller. [med]
- **`0xFFF4512D`** `dv_playback_gain` (`sub_FFF4512D`) — Same table, second byte of command `04 14`; no caller. [med]
- **`0xFFF4514F`** `dv_speaker_volume` (`sub_FFF4514F`) — Translates step R1 with table 0xFFF9CCB7 for the first byte of command `04 15`; no caller. [med]
- **`0xFFF45170`** `dv_mic_gain` (`sub_FFF45170`) — Same table, second byte of command `04 15`; no caller. [med]
- **`0xFFF45192`** `dv_filter1_b3_2` (`sub_FFF45192`) — Sets the 2-bit field b3-2 of the first tone filter byte 0xDC9F (command `04 16`); no caller. [med]
- **`0xFFF451BD`** `dv_filter1_b1_0` (`sub_FFF451BD`) — Sets the 2-bit field b1-0 of the first tone filter byte 0xDC9F; no caller. [med]
- **`0xFFF451E3`** `dv_filter2_b5` (`sub_FFF451E3`) — Sets switch bit 5 of the second tone filter byte 0xDCA0; no caller. [med]
- **`0xFFF45205`** `dv_filter2_b4` (`sub_FFF45205`) — Sets switch bit 4 of the second tone filter byte 0xDCA0; no caller. [med]
- **`0xFFF45227`** `dv_filter2_b3_2` (`sub_FFF45227`) — Sets field b3-2 of the second tone filter byte 0xDCA0; no caller. [med]
- **`0xFFF45252`** `dv_filter2_b1_0` (`sub_FFF45252`) — Sets field b1-0 of the second tone filter byte 0xDCA0; no caller. [med]
- **`0xFFF45278`** `dv_modem_param_1` (`sub_FFF45278`) — Stores modem parameter 1 (0x37E0, start value 0x6000) if changed and requests command `12 30`; no caller. [high]
- **`0xFFF45291`** `dv_modem_param_2` (`sub_FFF45291`) — Setter without caller for modem parameter 2 (0x37E2, start value 0). [high]
- **`0xFFF452AB`** `dv_modem_param_3` (`sub_FFF452AB`) — Setter without caller for modem parameter 3 (0x37E4, 0x2AF8 = 11000). [high]
- **`0xFFF452C5`** `dv_modem_param_4` (`sub_FFF452C5`) — Unused setter of modem parameter 4 at 0x37E6; the default is 10. [high]
- **`0xFFF452DF`** `dv_modem_param_5` (`sub_FFF452DF`) — Unused setter of modem parameter 5 at 0x37E8; default 0x50, same as parameter 6. [high]
- **`0xFFF452F9`** `dv_modem_param_6` (`sub_FFF452F9`) — Never called; would change modem parameter 6 (0x37EA). [high]
- **`0xFFF45313`** `dv_modem_param_7` (`sub_FFF45313`) — Never called; would change modem parameter 7 (0x37EC), a switch with default 1. [high]
- **`0xFFF4532D`** `dv_modem_param_8` (`sub_FFF4532D`) — Never called; changes the last modem word 0x37EE, default 1. [high]
- **`0xFFF45347`** `dv_sync_param_1` (`sub_FFF45347`) — Stores sync parameter 1 (0x37F0, start value 0x278 = 632) and requests command `0C 31`; no caller. [high]
- **`0xFFF45360`** `dv_sync_param_2` (`sub_FFF45360`) — Setter without caller for sync parameter 2 (0x37F2, default 1). [high]
- **`0xFFF4537A`** `dv_sync_param_3` (`sub_FFF4537A`) — Unused setter of sync parameter 3 at 0x37F4 with default 3. [high]
- **`0xFFF45394`** `dv_sync_param_4` (`sub_FFF45394`) — Never called; would change sync parameter 4 (0x37F6, default 5). [high]
- **`0xFFF453AE`** `dv_sync_param_5` (`sub_FFF453AE`) — Never called; changes the last sync word 0x37F8, default 2. [high]
- **`0xFFF453C8`** `dv_test_pattern` (`sub_FFF453C8`) — Sets the first byte of command `04 40`; its caller uses 2 (PN9 pattern) in the test state 0xE9E0 b4 and 0 otherwise. [med]
- **`0xFFF453E0`** `dv_test_option` (`sub_FFF453E0`) — Sets the second byte of command `04 40`: 2 while the service flag 0xAAF5 is set, else 0. [med]
- **`0xFFF453F9`** `dv_command_50_value` (`sub_FFF453F9`) — Stores the byte for command `03 50` (0xDCB6); no caller. [med]
- **`0xFFF45411`** `dv_version_text` (`sub_FFF45411`) — Returns the address of the 12-byte version message 0xDBD4 (first 4 bytes = first version number). [high]
- **`0xFFF45418`** `dv_version_text_main` (`sub_FFF45418`) — Returns 0xDBD8, the main program version digits shown on the service page. [high]
- **`0xFFF4541F`** `dv_version_flags` (`sub_FFF4541F`) — Returns 0xDBDC, the last four bytes of the version message; no caller. [med]
- **`0xFFF45426`** `is_dv_playback_busy` (`sub_FFF45426`) — Returns status bit 6 of the DSP; no caller. [high]
- **`0xFFF45434`** `is_dv_packet_loss` (`sub_FFF45434`) — Returns true if a DV signal is received and the DSP reports lost packets (status b1 and b5); drives the blinking L icon. [high]
- **`0xFFF45449`** `is_dv_rx_end` (`sub_FFF45449`) — Returns status bit 2, a regular end of reception; only then the standby beep sounds. [high]
- **`0xFFF45457`** `is_dv_rx_signal` (`sub_FFF45457`) — Returns status bit 1, DV signal present. [high]
- **`0xFFF45465`** `dv_rx_signal_set` (`sub_FFF45465`) — Writes status bit 1 in the stored copy when a suspended reception continues. [high]
- **`0xFFF45471`** `is_dv_tx_active` (`sub_FFF45471`) — Returns status bit 0: the DSP is transmitting. [high]
- **`0xFFF4547F`** `dv_rx_signal_clear` (`sub_FFF4547F`) — Clears the stored signal bit when the receiver is restarted. A function that clears the transmit bit b0 is at 0xFFF45488. [high]
- **`0xFFF45491`** `dv_rx_flag1` (`sub_FFF45491`) — Returns flag byte 1 of the received header (0xDBE2). [high]
- **`0xFFF4549A`** `dv_rx_flag2` (`sub_FFF4549A`) — Returns received flag byte 2 (0xDBE3); no caller. [high]
- **`0xFFF454A3`** `dv_rx_flag3` (`sub_FFF454A3`) — Returns received flag byte 3 (0xDBE4); no caller. [high]
- **`0xFFF454AC`** `dv_rx_get_rpt2` (`sub_FFF454AC`) — Copies the 8 characters of the received RPT2 field (0xDBE5) to R1. [high]
- **`0xFFF454B7`** `dv_rx_get_rpt1` (`sub_FFF454B7`) — Copies the received RPT1 field from 0xDBED to R1. [high]
- **`0xFFF454C2`** `dv_rx_get_ur` (`sub_FFF454C2`) — Copies the called station of the received header (0xDBF5) to R1. [high]
- **`0xFFF454CD`** `dv_rx_get_my` (`sub_FFF454CD`) — Copies the caller with its note, 12 characters at 0xDBFD, to R1. [high]
- **`0xFFF454D8`** `dv_rx_header_crc` (`sub_FFF454D8`) — Returns the two CRC bytes of the received header (0xDC09) as a word; no caller. [high]
- **`0xFFF454E8`** `is_rx_header_from_slow_data` (`sub_FFF454E8`) — Returns bit 4 of the header result: header rebuilt from slow data, no radio header received. [high]
- **`0xFFF454F7`** `is_rx_header_invalid` (`sub_FFF454F7`) — Returns bit 3 of the header result: call signs not usable. [high]
- **`0xFFF45506`** `dv_rx_code` (`sub_FFF45506`) — Returns the received digital code 0xDC0C, 0xFF if none. [high]
- **`0xFFF4550F`** `dv_rx_code_clear` (`sub_FFF4550F`) — Sets the received digital code to "none" at the end of a reception. [high]
- **`0xFFF45519`** `dv_rx_code_set` (`sub_FFF45519`) — Restores the digital code of a suspended reception. [high]
- **`0xFFF45522`** `dv_rx_get_slow_data` (`sub_FFF45522`) — Copies the received 6-byte slow data packet from 0xDC0D to R1. [high]
- **`0xFFF4552D`** `dv_rx_bit_errors` (`sub_FFF4552D`) — Returns the bit error value 0x37DA for the hidden voice error display. [high]
- **`0xFFF45536`** `dv_clock_multiplier_reported` (`sub_FFF45536`) — Returns the clock multiplier 0x37DC reported by the DSP; no caller. [high]
- **`0xFFF4553F`** `dv_link_port_init` (`sub_FFF4553F`) — Clears direction bit 3 of port 9 (P93 as input), "version received" and "frame waiting" at power-up. [med]
- **`0xFFF4555A`** `dv_link_interrupt_init` (`sub_FFF4555A`) — Sets up IRQ14 on P76 (vector 78, rising edge, priority 3) and TPU10 with compare interrupt 161 (level 3, first period 50 us). The timer start at 0xFFF455D8 is separate. [high]
- **`0xFFF455E0`** `dv_link_timer_stop` (`sub_FFF455E0`) — Stops TPU10 when a transfer is complete. [high]
- **`0xFFF455E8`** `isr_dv_dsp_request` (`isr_vec_078`) — IRQ14, the DSP has a message: sets 0x37D5, and the main loop starts a transfer. [high]
- **`0xFFF455FB`** `dv_frame_check` (`sub_FFF455FB`) — Compares length and command of a received frame with the 13 allowed pairs and `nn 51` (3 to 10); returns 0 if known. [high]
- **`0xFFF45673`** `isr_dv_link_byte` (`isr_vec_161`) — Exchanges one byte, runs the frame receiver with resynchronisation, selects the next transmit byte or FF and stops the timer when both directions are finished. [high]
- **`0xFFF45760`** `dv_frame_store` (`sub_FFF45760`) — Copies the 45-byte receive buffer to 0x37A5 and sets "frame waiting". [high]
- **`0xFFF4577C`** `dv_link_receive_task` (`sub_FFF4577C`) — Main loop: sorts a waiting frame by command into the store and sets the events of the table above; keeps the status bits when a header message arrives. [high]
- **`0xFFF458BE`** `dv_link_send_task` (`sub_FFF458BE`) — Main loop: if the bus is free, the DSP is awake and no frame waits, builds the next marked frame (rotating over 15 items) and starts the transfer; a request of the DSP alone also starts one. Firmware bug: its quick pending test checks only `0xDC61` and `0xDC62` and omits `0xDC63`, so `04 40` (test modes) and `03 50` are not sent while `0xDC61` and `0xDC62` are both 0. [high]
- **`0xFFF459AB`** `dv_send_00_start` (`sub_FFF459AB`) — Item 0, always first: if `0xDC61 b7` is set, clears it, builds `03 00` with 0xDC64 and returns 1 (else 0). [high]
- **`0xFFF459DE`** `dv_send_01_mode` (`sub_FFF459DE`) — Item 1: if `0xDC61 b6` is set, clears it, builds `04 01` from the two mode bytes, clears the one-shot bits 1 and 2 of the first and returns 1 (else 0). [high]
- **`0xFFF45A15`** `dv_send_03_header` (`sub_FFF45A15`) — Item 2: if `0xDC61 b5` is set, clears it, builds `29 03` with the 39-byte transmit header and returns 1 (else 0). [high]
- **`0xFFF45A55`** `dv_send_05_code` (`sub_FFF45A55`) — Item 3: if `0xDC61 b4` is set, clears it, builds `03 05` with the digital code and returns 1 (else 0). [high]
- **`0xFFF45A88`** `dv_send_07_slow_data` (`sub_FFF45A88`) — Item 4: if `0xDC61 b3` is set, clears it, builds `08 07` with type byte and 5 data bytes and returns 1 (else 0). [high]
- **`0xFFF45AC5`** `dv_send_0A_clock` (`sub_FFF45AC5`) — Item 5: if `0xDC61 b2` is set, clears it, builds `04 0A` with word 0x37DE and returns 1 (else 0); its flag is never set. [high]
- **`0xFFF45AFE`** `dv_send_14_gains` (`sub_FFF45AFE`) — Item 6: if `0xDC62 b7` is set, clears it, builds `04 14` with record and playback gain and returns 1 (else 0). [high]
- **`0xFFF45B33`** `dv_send_15_levels` (`sub_FFF45B33`) — Item 7: if `0xDC62 b6` is set, clears it, builds `04 15` with speaker volume and microphone gain and returns 1 (else 0). [high]
- **`0xFFF45B68`** `dv_send_16_filters` (`sub_FFF45B68`) — Item 8: if `0xDC62 b5` is set, clears it, builds `04 16` with the two tone filter bytes and returns 1 (else 0). [high]
- **`0xFFF45B9D`** `dv_send_20` (`sub_FFF45B9D`) — Item 9: if `0xDC62 b4` is set, clears it, builds `04 20` with word 0xDCA1 and returns 1 (else 0); the meaning is unknown and the flag is never set. [med]
- **`0xFFF45BD2`** `dv_send_21` (`sub_FFF45BD2`) — Item 10: if `0xDC62 b3` is set, clears it, builds `07 21` with 5 bytes from 0xDCA3 and returns 1 (else 0); never requested. [med]
- **`0xFFF45C11`** `dv_send_22_dd_block` (`sub_FFF45C11`) — Item 11: if `0xDC62 b2` is set, clears it, builds `0E 22` with a 12-byte DD block and returns 1 (else 0); never requested. [high]
- **`0xFFF45C50`** `dv_send_30_modem` (`sub_FFF45C50`) — Item 12: if `0xDC62 b1` is set, clears it, builds `12 30` with the eight modem parameters (once after power-up) and returns 1 (else 0). [high]
- **`0xFFF45C91`** `dv_send_31_sync` (`sub_FFF45C91`) — Item 13: if `0xDC62 b0` is set, clears it, builds `0C 31` with the five sync parameters (once after power-up) and returns 1 (else 0). [high]
- **`0xFFF45CD0`** `dv_send_40_test` (`sub_FFF45CD0`) — Item 14: if `0xDC63 b7` is set, clears it, builds `04 40` with the test mode bytes and returns 1 (else 0). [high]
- **`0xFFF45D05`** `dv_send_50` (`sub_FFF45D05`) — Item 15: if `0xDC63 b6` is set, clears it, builds `03 50` with byte 0xDCB6 and returns 1 (else 0); never requested. [med]
- **`0xFFF45D3A`** `dv_transfer_start` (`sub_FFF45D3A`) — Selects the DSP, loads the first byte of the transmit buffer (or FF if only the DSP has data) and starts the byte timer. [high]
- **`0xFFF45D6D`** `is_dv_version_received` (`sub_FFF45D6D`) — Returns 0xDBCF; the power-up code waits for it. [high]
- **`0xFFF45D76`** `is_dv_tx_requested` (`sub_FFF45D76`) — Returns the transmit bit of mode byte 1. [high]
- **`0xFFF45D84`** `is_dv_tx_commanded` (`sub_FFF45D84`) — Returns 1 if transmit is on and the mode frame has already been sent to the DSP. [high]
- **`0xFFF45D9C`** `dv_event_status_test` (`sub_FFF45D9C`) — Returns event b7 of 0xDBD0, status changed. [high]
- **`0xFFF45DAA`** `dv_event_status_clear` (`sub_FFF45DAA`) — Clears event b7 of 0xDBD0 when the status change is handled. [high]
- **`0xFFF45DB3`** `dv_event_status_force` (`sub_FFF45DB3`) — Sets event b7 so that the end of a reception is processed after a receiver restart. [high]
- **`0xFFF45DBC`** `dv_event_flags_test` (`sub_FFF45DBC`) — Returns event b6, flag byte received. [high]
- **`0xFFF45DCA`** `dv_event_flags_clear` (`sub_FFF45DCA`) — Clears event b6; also used when a header contains invalid characters. [high]
- **`0xFFF45DD3`** `dv_event_header_test` (`sub_FFF45DD3`) — Returns event b5, header received. [high]
- **`0xFFF45DE1`** `dv_event_header_clear` (`sub_FFF45DE1`) — Clears event b5, also at the end of a reception. [high]
- **`0xFFF45DEA`** `dv_event_signal_test` (`sub_FFF45DEA`) — Returns event b4, set by status and header messages. [high]
- **`0xFFF45DF8`** `dv_event_signal_clear` (`sub_FFF45DF8`) — Clears event b4 of 0xDBD0. [high]
- **`0xFFF45E01`** `dv_event_code_test` (`sub_FFF45E01`) — Returns event b3, digital code received. [high]
- **`0xFFF45E0F`** `dv_event_code_clear` (`sub_FFF45E0F`) — Clears event b3 after the squelch was marked for evaluation. [high]
- **`0xFFF45E18`** `dv_event_bit_errors_test` (`sub_FFF45E18`) — Returns event b2, new bit error value; the clear function follows at 0xFFF45E26. [high]
- **`0xFFF45E2F`** `dv_event_clock_test` (`sub_FFF45E2F`) — Returns event b1, clock multiplier reported; no caller. [high]
- **`0xFFF45E3D`** `dv_event_clock_clear` (`sub_FFF45E3D`) — Clears event b1; no caller. [high]
- **`0xFFF45E46`** `dv_sleep_block_dv_mode` (`sub_FFF45E46`) — Sets or clears 0xDC60 b4, "stay awake in DV mode"; no caller, start value 1. [high]
- **`0xFFF45E52`** `dv_sleep_block_b3` (`sub_FFF45E52`) — Sets or clears sleep block bit 3 in 0xDC60; not used. [high]
- **`0xFFF45E5E`** `dv_sleep_block_b2` (`sub_FFF45E5E`) — Sets or clears sleep block bit 2; not used in this firmware. [high]
- **`0xFFF45E6A`** `dv_sleep_block_b1` (`sub_FFF45E6A`) — Sets or clears sleep block bit 1, without a caller. The one for bit 0 is at 0xFFF45E76. [high]
- **`0xFFF45E82`** `dv_dsp_sleep_control` (`sub_FFF45E82`) — Drives the sleep line P74: high if nothing is to be sent, no transfer runs, no block bit is set and the mode is not DV; otherwise low, followed by a 7 ms wait before the next frame. [high]
- **`0xFFF45EE3`** `dv_send_blocking` (`sub_FFF45EE3`) — Sends R2 bytes from R1 as they are and waits until the transfer is finished; for the firmware update. [high]
- **`0xFFF45F0B`** `dv_wait_answer` (`sub_FFF45F0B`) — Waits up to R2 ms for a frame of length 2, starting transfers when the DSP asks; copies its two bytes to R1. Returns 0, or 1 on time-out or another length. [high]
- **`0xFFF45F56`** `dv_loader_start` (`sub_FFF45F56`) — Sends `04 C1 33 93` and waits up to 10 s for `02 C1`: the DSP restarts in its flash loader. Returns 0 on success. [high]
- **`0xFFF45F85`** `dv_loader_write_page` (`sub_FFF45F85`) — Sends the 256 data bytes at R1 + 4 as 32 frames `0A CF`, each acknowledged with `02 CE` within 30 ms. Only a failure of the first frame is reported (returns 1); a missing answer to a later frame is ignored, because the status is never set back to 1. [high]
- **`0xFFF45FCC`** `is_rx_header_done` (`sub_FFF45FCC`) — Returns 0xDBD1: the header of the present reception was already processed. [high]
- **`0xFFF45FD5`** `rx_header_done_set` (`sub_FFF45FD5`) — Sets 0xDBD1 after a header was processed or a reception continues. [high]
- **`0xFFF45FDF`** `rx_header_done_reset` (`sub_FFF45FDF`) — Clears 0xDBD1 when the DSP reports a regular end of reception. [high]
- **`0xFFF45FF2`** `rx_header_store_clear` (`sub_FFF45FF2`) — Sets the stored header, its result byte and 0xDBD1 to zero, at a receiver restart and at every change between receive and transmit. [high]
- **`0xFFF4604C`** `is_rx_header_repeat` (`sub_FFF4604C`) — Returns 1 if the header is invalid, came from slow data or is completely blank, that is, it can belong to a reception that was already running. [high]
