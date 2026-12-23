# CI-V command table and set handlers

CI-V is Icom's one-wire remote control bus. In the IC-7100 it shares serial channel SCI2 of the main CPU with the USB port and the cloning protocol. A controller (PC, logger, another radio) sends `FE FE <to> <from> <cmd> [<sub>] [<data>...] FD`; the radio answers with data, with `FB` (OK) or with `FA` (NG). This file documents every command and sub-command the firmware knows and the handlers that change a setting. The read side, the dispatcher and the receive interrupt are in `M02_civ_dispatch_and_replies.md`; frame parsing helpers and the transmit scheduler (0xFFF06F87, 0xFFF070F8, 0xFFF0735C ff.) and the handlers for commands 00, 01, 05 and 06 (0xFFF07847-0xFFF07949) belong to part M01.

A set handler finds its data at 89C5 (sub-command or first data byte), 89C6 ... and gets the number of data bytes in R1. It checks the BCD digits and range, refuses if the operating state does not allow the change, writes the setting through the same function that the front panel uses, requests a redraw in D5AB, and returns 0 (OK), 1 (NG, but something was stopped, for example a scan) or 2 (NG).

## How it works

### Command table

Three tables drive everything. The command map at 0xFFF7D3A8 has 8 bytes per command 00-26 (first descriptor index, pointer to the list of sub-commands, ended by `FD`; a leading `FE` stands for "no sub-command"). The descriptor table at 0xFFF7D4E0 has 16 bytes per entry: flags, set handler, read reply builder, read pre-check.

"Read" and "write" below give the number of data bytes after command and sub-command. "Read" is the length of a read request, a dash means that the direction does not exist. Commands 12, 1D and 22-24 are not implemented. The access column: N = normal operation, A = adjustment mode, T = also while tuning or voice transmission is active, S = also in standby, D = refused in DR mode while the SD card is busy, B = refused while the SD card is busy (0xFFF68CB4), C = refused in the SD states marked 0x40 in table 0xFFF9CFC1 (0xFFF68CCA).

| Cmd | Sub | Function | Read | Write | Access | Set handler | Read builder | Read check |
|---|---|---|---|---|---|---|---|---|
| 00 | - | Set frequency (transceive message, never answered) | - | 1-5 | N | 0xFFF07847 | - | - |
| 01 | - | Set mode (transceive message, never answered) | - | 1-2 | N | 0xFFF07938 | - | - |
| 02 | - | Receive band edges | 0 | - | N | - | `civ_read_02_band_edges` 0xFFF0ACC8 | `civ_check_ok` 0xFFF0A6E2 |
| 03 | - | Operating frequency | 0 | - | N | - | `civ_read_03_frequency` 0xFFF0AD23 | `civ_check_ok` 0xFFF0A6E2 |
| 04 | - | Operating mode and filter | 0 | - | N | - | `civ_read_04_mode` 0xFFF0AD41 | `civ_check_ok` 0xFFF0A6E2 |
| 05 | - | Set frequency | - | 1-5 | N | 0xFFF0784F | - | - |
| 06 | - | Set mode and filter | - | 1-2 | N | 0xFFF07941 | - | - |
| 07 | none | VFO mode | - | 0 | ND | `civ_07_select_vfo` 0xFFF07B3A | - | - |
| 07 | 00 | VFO A | - | 0 | ND | `civ_07_select_vfo` 0xFFF07B61 | - | - |
| 07 | 01 | VFO B | - | 0 | ND | `civ_07_select_vfo` 0xFFF07B64 | - | - |
| 07 | A0 | Equalise VFO A and B | - | 0 | N | `civ_07_A0_equalize_vfo` 0xFFF07C12 | - | - |
| 07 | B0 | Exchange VFO A and B | - | 0 | N | `civ_07_B0_exchange_vfo` 0xFFF07C70 | - | - |
| 08 | none | Memory mode, or select channel 1-109 | - | 0-2 | ND | `civ_08_select_memory` 0xFFF07CB4 | - | - |
| 08 | A0 | Select memory bank 1-5 (A-E) | - | 1-2 | ND | `civ_08_A0_select_bank` 0xFFF07E0E | - | - |
| 09 | - | Memory write | - | 0 | N | `civ_09_memory_write` 0xFFF07EF7 | - | - |
| 0A | - | Memory to VFO | - | 0 | N | `civ_0A_memory_to_vfo` 0xFFF07F4C | - | - |
| 0B | - | Memory clear | - | 0 | N | `civ_0B_memory_clear` 0xFFF07FAC | - | - |
| 0C | - | Duplex offset (read) | 0 | - | N | - | `civ_read_0C_offset` 0xFFF0AD6C | `civ_check_not_weather_offset` 0xFFF0A6E5 |
| 0D | - | Duplex offset (set), 100 Hz units | - | 1-3 | N | `civ_0D_set_offset` 0xFFF08046 | - | - |
| 0E | none | `A1`-`A7`: ΔF scan span | - | 1 | N | `civ_0E_Ax_set_df_span` 0xFFF08159 | - | - |
| 0E | 00 | Stop scan | - | 0 | N | `civ_0E_00_stop_scan` 0xFFF080CC | - | - |
| 0E | 01 | Programmed or memory scan | - | 0 | NB | `civ_0E_start_scan` 0xFFF080D7 | - | - |
| 0E | 02 | Programmed scan | - | 0 | NB | `civ_0E_start_scan` 0xFFF080E7 | - | - |
| 0E | 03 | ΔF scan | - | 0 | NB | `civ_0E_start_scan` 0xFFF080EB | - | - |
| 0E | 12 | Fine programmed scan | - | 0 | NB | `civ_0E_start_scan` 0xFFF080EF | - | - |
| 0E | 13 | Fine ΔF scan | - | 0 | NB | `civ_0E_start_scan` 0xFFF080F3 | - | - |
| 0E | 22 | Memory scan | - | 0 | NB | `civ_0E_start_scan` 0xFFF080F6 | - | - |
| 0E | 23 | Select memory scan | - | 0 | NB | `civ_0E_start_scan` 0xFFF080F9 | - | - |
| 0E | 24 | Mode select scan | - | 0 | NB | `civ_0E_start_scan` 0xFFF080FC | - | - |
| 0E | B0 | Clear select mark | - | 0 | N | `civ_0E_Bx_select_mark` 0xFFF0818E | - | - |
| 0E | B1 | Set select mark | - | 0 | N | `civ_0E_Bx_select_mark` 0xFFF08191 | - | - |
| 0E | D0 | Scan resume off | - | 0 | N | `civ_0E_Dx_scan_resume` 0xFFF081D0 | - | - |
| 0E | D3 | Scan resume on | - | 0 | N | `civ_0E_Dx_scan_resume` 0xFFF081D3 | - | - |
| 0F | none | Read split/duplex state | 0 | - | N | - | `civ_read_0F_split_duplex` 0xFFF0AD93 | `civ_check_not_blank` 0xFFF0A708 |
| 0F | 00 | Split off | - | 0 | N | `civ_0F_split` 0xFFF081E9 | - | - |
| 0F | 01 | Split on | - | 0 | N | `civ_0F_split` 0xFFF081E9 | - | - |
| 0F | 10 | Simplex | - | 0 | N | `civ_0F_duplex` 0xFFF08244 | - | - |
| 0F | 11 | DUP- | - | 0 | N | `civ_0F_duplex` 0xFFF08247 | - | - |
| 0F | 12 | DUP+ | - | 0 | N | `civ_0F_duplex` 0xFFF0824A | - | - |
| 10 | - | Tuning step 0-12 | 0 | 1 | N | `civ_10_set_tuning_step` 0xFFF0832A | `civ_read_10_step` 0xFFF0ADF0 | `civ_check_step_available` 0xFFF0A6E9 |
| 11 | - | Attenuator `00`/`12` | 0 | 1 | N | `civ_11_set_attenuator` 0xFFF08408 | `civ_read_11_attenuator` 0xFFF0AEAB | `civ_check_rf_frontend` 0xFFF0A730 |
| 13 | 00 | Speech: all | - | 0 | N | `civ_13_speak` 0xFFF08385 | - | - |
| 13 | 01 | Speech: frequency and S-level | - | 0 | N | `civ_13_speak` 0xFFF08385 | - | - |
| 13 | 02 | Speech: mode | - | 0 | N | `civ_13_02_speak_mode` 0xFFF083D1 | - | - |
| 14 | 01 | AF volume | 0 | 1-2 | N | `civ_14_01_set_af` 0xFFF08471 | `civ_read_14_01_af` 0xFFF0AEC3 | `civ_check_ok` 0xFFF0A6E2 |
| 14 | 02 | RF gain | 0 | 1-2 | N | `civ_14_02_set_rf` 0xFFF08488 | `civ_read_14_02_rf` 0xFFF0AECE | `civ_check_ok` 0xFFF0A6E2 |
| 14 | 03 | Squelch | 0 | 1-2 | N | `civ_14_03_set_sql` 0xFFF08491 | `civ_read_14_03_sql` 0xFFF0AED9 | `civ_check_ok` 0xFFF0A6E2 |
| 14 | 06 | NR level | 0 | 1-2 | N | `civ_14_set_level_callback` 0xFFF084DF | `civ_read_14_06_nr` 0xFFF0AEE4 | `civ_check_ok` 0xFFF0A6E2 |
| 14 | 07 | Twin PBT inside | 0 | 1-2 | N | `civ_14_set_pbt` 0xFFF0860D | `civ_read_14_pbt` 0xFFF0AFC2 | `civ_check_pbt` 0xFFF0A734 |
| 14 | 08 | Twin PBT outside | 0 | 1-2 | N | `civ_14_set_pbt` 0xFFF08612 | `civ_read_14_pbt` 0xFFF0AFC5 | `civ_check_pbt` 0xFFF0A737 |
| 14 | 09 | CW pitch | 0 | 1-2 | N | `civ_14_set_level_callback` 0xFFF084E9 | `civ_read_14_09_pitch` 0xFFF0AEFC | `civ_check_ok` 0xFFF0A6E2 |
| 14 | 0A | RF power | 0 | 1-2 | N | `civ_14_set_level_callback` 0xFFF084F3 | `civ_read_14_0A_power` 0xFFF0AF23 | `civ_check_not_blank` 0xFFF0A708 |
| 14 | 0B | Mic gain | 0 | 1-2 | N | `civ_14_set_level_callback` 0xFFF0850C | `civ_read_14_0B_mic` 0xFFF0AF2E | `civ_check_ok` 0xFFF0A6E2 |
| 14 | 0C | Key speed | 0 | 1-2 | N | `civ_14_set_level_callback` 0xFFF08516 | `civ_read_14_0C_key_speed` 0xFFF0AF39 | `civ_check_ok` 0xFFF0A6E2 |
| 14 | 0D | Manual notch position | 0 | 1-2 | N | `civ_14_set_level_callback` 0xFFF0851F | `civ_read_14_0D_notch` 0xFFF0AF44 | `civ_check_ok` 0xFFF0A6E2 |
| 14 | 0E | COMP level | 0 | 1-2 | N | `civ_14_set_scaled_item` 0xFFF0855F | `civ_read_14_scaled_item` 0xFFF0AF57 | `civ_check_ok` 0xFFF0A6E2 |
| 14 | 0F | Break-in delay | 0 | 1-2 | N | `civ_14_set_scaled_item` 0xFFF08567 | `civ_read_14_scaled_item` 0xFFF0AF5D | `civ_check_ok` 0xFFF0A6E2 |
| 14 | 12 | NB level | 0 | 1-2 | N | `civ_14_set_scaled_item` 0xFFF0856F | `civ_read_14_scaled_item` 0xFFF0AF63 | `civ_check_ok` 0xFFF0A6E2 |
| 14 | 15 | Monitor level | 0 | 1-2 | N | `civ_14_set_scaled_item` 0xFFF08577 | `civ_read_14_scaled_item` 0xFFF0AF69 | `civ_check_ok` 0xFFF0A6E2 |
| 14 | 16 | VOX gain | 0 | 1-2 | N | `civ_14_set_scaled_item` 0xFFF0857F | `civ_read_14_scaled_item` 0xFFF0AF6F | `civ_check_ok` 0xFFF0A6E2 |
| 14 | 17 | Anti-VOX | 0 | 1-2 | N | `civ_14_set_scaled_item` 0xFFF08587 | `civ_read_14_scaled_item` 0xFFF0AF75 | `civ_check_ok` 0xFFF0A6E2 |
| 14 | 18 | LCD contrast | 0 | 1-2 | N | `civ_14_set_scaled_item` 0xFFF0858F | `civ_read_14_scaled_item` 0xFFF0AF7B | `civ_check_ok` 0xFFF0A6E2 |
| 14 | 19 | LCD backlight | 0 | 1-2 | N | `civ_14_set_scaled_item` 0xFFF08597 | `civ_read_14_scaled_item` 0xFFF0AF81 | `civ_check_ok` 0xFFF0A6E2 |
| 15 | 01 | Squelch open | 0 | - | N | - | `civ_read_15_01_squelch` 0xFFF0AE2F | `civ_check_ok` 0xFFF0A6E2 |
| 15 | 02 | S meter | 0 | - | N | - | `civ_read_15_meter` 0xFFF0AE55 | `civ_check_ok` 0xFFF0A6E2 |
| 15 | 05 | Second squelch state | 0 | - | N | - | `civ_read_15_meter` 0xFFF0AE59 | `civ_check_ok` 0xFFF0A6E2 |
| 15 | 11 | Power meter | 0 | - | N | - | `civ_read_15_meter` 0xFFF0AE78 | `civ_check_ok` 0xFFF0A6E2 |
| 15 | 12 | SWR | 0 | - | N | - | `civ_read_15_meter` 0xFFF0AE7C | `civ_check_ok` 0xFFF0A6E2 |
| 15 | 13 | ALC | 0 | - | N | - | `civ_read_15_meter` 0xFFF0AE80 | `civ_check_ok` 0xFFF0A6E2 |
| 15 | 14 | COMP meter | 0 | - | N | - | `civ_read_15_meter` 0xFFF0AE83 | `civ_check_ok` 0xFFF0A6E2 |
| 15 | 15 | Drain voltage | 0 | - | N | - | `civ_read_15_meter` 0xFFF0AE86 | `civ_check_ok` 0xFFF0A6E2 |
| 15 | 16 | Drain current | 0 | - | N | - | `civ_read_15_meter` 0xFFF0AE89 | `civ_check_ok` 0xFFF0A6E2 |
| 16 | 02 | Preamp 0-2 | 0 | 1 | N | `civ_16_02_set_preamp` 0xFFF086A4 | `civ_read_16_02_preamp` 0xFFF0AFFB | `civ_check_rf_frontend` 0xFFF0A730 |
| 16 | 12 | AGC 1-3 | 0 | 1 | N | `civ_16_12_set_agc` 0xFFF086D5 | `civ_read_16_12_agc` 0xFFF0B028 | `civ_check_agc` 0xFFF0A775 |
| 16 | 22 | Noise blanker | 0 | 1 | N | `civ_16_set_switch` 0xFFF0871A | `civ_read_16_22_nb` 0xFFF0B036 | `civ_check_ok` 0xFFF0A6E2 |
| 16 | 40 | Noise reduction | 0 | 1 | N | `civ_16_set_switch` 0xFFF08723 | `civ_read_16_40_nr` 0xFFF0B045 | `civ_check_ok` 0xFFF0A6E2 |
| 16 | 41 | Auto notch | 0 | 1 | N | `civ_16_set_notch_mode` 0xFFF087C3 | `civ_read_16_41_auto_notch` 0xFFF0B055 | `civ_check_ok_auto_notch` 0xFFF0A784 |
| 16 | 42 | Repeater tone | 0 | 1 | N | `civ_16_set_tone_type` 0xFFF087F7 | `civ_read_16_42_tone` 0xFFF0B065 | `civ_check_not_blank` 0xFFF0A708 |
| 16 | 43 | TSQL | 0 | 1 | N | `civ_16_set_tone_type` 0xFFF087FA | `civ_read_16_43_tsql` 0xFFF0B07B | `civ_check_not_blank` 0xFFF0A708 |
| 16 | 44 | Speech compressor | 0 | 1 | N | `civ_16_set_switch` 0xFFF0872C | `civ_read_16_44_comp` 0xFFF0B091 | `civ_check_ok` 0xFFF0A6E2 |
| 16 | 45 | Monitor | 0 | 1 | N | `civ_16_set_switch` 0xFFF08778 | `civ_read_16_45_monitor` 0xFFF0B0A1 | `civ_check_ok` 0xFFF0A6E2 |
| 16 | 46 | VOX | 0 | 1 | N | `civ_16_set_switch` 0xFFF0877E | `civ_read_16_46_vox` 0xFFF0B0AD | `civ_check_ok` 0xFFF0A6E2 |
| 16 | 47 | Break-in 0-2 | 0 | 1 | N | `civ_16_47_set_bkin` 0xFFF08865 | `civ_read_16_47_bkin` 0xFFF0B0BD | `civ_check_ok` 0xFFF0A6E2 |
| 16 | 48 | Manual notch | 0 | 1 | N | `civ_16_set_notch_mode` 0xFFF087C6 | `civ_read_16_48_manual_notch` 0xFFF0B0C9 | `civ_check_ok_manual_notch` 0xFFF0A787 |
| 16 | 4B | DTCS | 0 | 1 | N | `civ_16_set_tone_type` 0xFFF087FD | `civ_read_16_4B_dtcs` 0xFFF0B0D9 | `civ_check_not_blank` 0xFFF0A708 |
| 16 | 4C | VSC | 0 | 1 | N | `civ_16_set_switch` 0xFFF08786 | `civ_read_16_4C_vsc` 0xFFF0B0EF | `civ_check_ok_vsc` 0xFFF0A78A |
| 16 | 4F | Twin peak filter | 0 | 1 | N | `civ_16_set_switch` 0xFFF0878E | `civ_read_16_4F_twin_peak` 0xFFF0B0FF | `civ_check_ok` 0xFFF0A6E2 |
| 16 | 50 | Lock | 0 | 1 | N | `civ_16_set_switch` 0xFFF08795 | `civ_read_16_50_lock` 0xFFF0B10D | `civ_check_ok` 0xFFF0A6E2 |
| 16 | 56 | DSP filter shape 0-1 | 0 | 1 | N | `civ_16_56_set_filter_shape` 0xFFF09AB3 | `civ_read_16_56_filter_shape` 0xFFF0B5FB | `civ_check_filter_shape` 0xFFF0A89F |
| 16 | 57 | Manual notch width 0-2 | 0 | 1 | N | `civ_16_57_set_notch_width` 0xFFF09B14 | `civ_read_16_57_notch_width` 0xFFF0B635 | `civ_check_notch_width` 0xFFF0A900 |
| 16 | 58 | SSB TX bandwidth 0-2 | 0 | 1 | N | `civ_16_58_set_ssb_tx_bw` 0xFFF09A9C | `civ_read_16_58_tx_bw` 0xFFF0B5E2 | `civ_check_ok` 0xFFF0A6E2 |
| 16 | 5B | Digital squelch: off, DSQL, CSQL | 0 | 1 | N | `civ_16_5B_set_digital_squelch` 0xFFF09B4C | `civ_read_16_5B_dsql` 0xFFF0B136 | `civ_check_dsql` 0xFFF0A716 |
| 17 | none | Send CW text (`FF` stops) | - | 1-30 | N | `civ_17_send_cw_text` 0xFFF0887C | - | - |
| 18 | 00 | Power off | - | 0 | NSC | `civ_18_00_power_off` 0xFFF0891C | - | - |
| 18 | 01 | Power on (works in standby) | - | 0 | NS | `civ_18_01_power_on` 0xFFF08933 | - | - |
| 19 | 00 | Transceiver ID, returns 88 | 0 | - | N | - | `civ_read_19_id` 0xFFF0AE9E | `civ_check_ok` 0xFFF0A6E2 |
| 1A | 00 | Memory contents | 3 | 4-114 | N | `civ_1A_00_write_memory` 0xFFF0894A | `civ_read_1A_00_memory` 0xFFF0B146 | `civ_check_memory_number` 0xFFF0A78D |
| 1A | 01 | Band stacking register | 2 | 17-49 | N | `civ_1A_01_write_band_stack` 0xFFF08AAF | `civ_read_1A_01_band_stack` 0xFFF0B1DC | `civ_check_band_stack_number` 0xFFF0A7B1 |
| 1A | 02 | Keyer memory | 1 | 2-71 | N | `civ_1A_02_write_keyer_memory` 0xFFF08AFC | `civ_read_1A_02_keyer` 0xFFF0B216 | `civ_check_keyer_number` 0xFFF0A7C2 |
| 1A | 03 | DSP filter width | 0 | 1 | N | `civ_1A_03_set_filter_width` 0xFFF08BBB | `civ_read_1A_03_filter_width` 0xFFF0B238 | `civ_check_filter_width` 0xFFF0A7CD |
| 1A | 04 | AGC time constant | 0 | 1 | N | `civ_1A_04_set_agc_time` 0xFFF08C33 | `civ_read_1A_04_agc_time` 0xFFF0B270 | `civ_check_agc_time` 0xFFF0A7DB |
| 1A | 05 | Set-mode item (next table) | 2 | 3-58 | N | `civ_1A_05_write` 0xFFF09993 | `civ_read_1A_05` 0xFFF0B55D | `civ_check_set_item` 0xFFF0A7F9 |
| 1A | 06 | Data mode and filter | 0 | 1-2 | N | `civ_1A_06_set_data_mode` 0xFFF099E7 | `civ_read_1A_06_data_mode` 0xFFF0B5AD | `civ_check_data_mode` 0xFFF0A830 |
| 1A | D0 | Service: request start mode 3 | - | 0 | NC | `civ_1A_D0_request_mode3` 0xFFF09BBD | - | - |
| 1A | D1 | Service: request start mode 5/4 | - | 1 | NC | `civ_1A_D1_request_mode45` 0xFFF09BC6 | - | - |
| 1A | D2 | Service: enter DV check, data `SX-3393 DV Check` | - | 16 | N | `civ_1A_D2_enter_dv_check` 0xFFF09BED | - | - |
| 1A | D3 | Service: serial tuner command 2 (`0x8937=1, 0x8938=2, 0x8939=0`; always NG in this firmware) | - | 0 | N | `civ_1A_D3_tuner_cmd` 0xFFF09C29 | - | - |
| 1A | E0 | Service: enter adjustment mode, data `SX-3393 Adjust` | - | 14 | NC | `civ_1A_E0_enter_adjust` 0xFFF09C4D | - | - |
| 1A | E1 | Adjustment: leave | - | 0 | AC | `civ_1A_E1_leave_adjust` 0xFFF09C73 | - | - |
| 1A | E2 | Adjustment: select item | - | 1-2 | A | `civ_1A_E2_select_adjust_item` 0xFFF09C87 | - | - |
| 1A | E3 | Adjustment: execute step | - | 0 | A | `civ_1A_E3_adjust_execute` 0xFFF09CB5 | - | - |
| 1A | E4 | Adjustment: read status | 0 | - | A | - | `civ_read_1A_E4_adjust_status` 0xFFF0B653 | `civ_check_ok_adjust_status` 0xFFF0A8FD |
| 1A | E5 | Adjustment: write value | - | 2-4 | A | `civ_1A_E5_write_adjust_value` 0xFFF09CC7 | - | - |
| 1B | 00 | Repeater tone frequency | 0 | 2-3 | N | `civ_1B_set_tone` 0xFFF09D0F | `civ_read_1B_00_tone` 0xFFF0B65F | `civ_check_tone` 0xFFF0A8D4 |
| 1B | 01 | TSQL tone frequency | 0 | 2-3 | N | `civ_1B_set_tone` 0xFFF09D14 | `civ_read_1B_01_tsql` 0xFFF0B66A | `civ_check_tone` 0xFFF0A8D4 |
| 1B | 02 | DTCS polarity and code | 0 | 2-3 | N | `civ_1B_02_set_dtcs` 0xFFF09D8E | `civ_read_1B_02_dtcs` 0xFFF0B675 | `civ_check_tone` 0xFFF0A8D4 |
| 1B | 07 | CSQL code 0-99 | 0 | 1 | N | `civ_1B_07_set_csql` 0xFFF09E05 | `civ_read_1B_07_csql` 0xFFF0B68C | `civ_check_dv_record` 0xFFF0A84B |
| 1C | 00 | PTT / transmit state | 0 | 1 | N | `civ_1C_00_set_ptt` 0xFFF09E69 | `civ_read_1C_00_tx` 0xFFF0B6A4 | `civ_check_ok` 0xFFF0A6E2 |
| 1C | 01 | Tuner off, on, tune | 0 | 1 | NT | `civ_1C_01_set_tuner` 0xFFF0A010 | `civ_read_1C_01_tuner` 0xFFF0B6B3 | `civ_check_tuner` 0xFFF0A918 |
| 1C | 02 | XFC (transmit frequency monitor) | 0 | 1 | N | `civ_1C_02_set_xfc` 0xFFF0A07C | `civ_read_1C_02_xfc` 0xFFF0B6C2 | `civ_check_ok` 0xFFF0A6E2 |
| 1C | 03 | Transmit frequency | 0 | - | N | - | `civ_read_1C_03_tx_freq` 0xFFF0B6D1 | `civ_check_tx_freq` 0xFFF0A91C |
| 1C | 04 | CI-V output for antenna controller | 0 | 1 | N | `civ_1C_04_set_ant_output` 0xFFF0A0CE | `civ_read_1C_04_ant_output` 0xFFF0B706 | `civ_check_ok` 0xFFF0A6E2 |
| 1E | 00 | Number of TX bands | 0 | - | N | - | `civ_read_1E_00_band_count` 0xFFF0B714 | `civ_check_ok_band_count` 0xFFF0A937 |
| 1E | 01 | TX band edges n | 1 | - | N | - | `civ_read_1E_01_band_edges` 0xFFF0B727 | `civ_check_tx_band_number` 0xFFF0A93A |
| 1E | 02 | Number of user TX band edges (30) | 0 | - | N | - | `civ_read_1E_02_user_band_count` 0xFFF0B75E | `civ_check_ok_user_band_count` 0xFFF0A95B |
| 1E | 03 | User TX band edges n | 1 | 2-12 | N | `civ_1E_03_set_user_band_edge` 0xFFF0A0F0 | `civ_read_1E_03_user_band_edges` 0xFFF0B771 | `civ_check_user_band_number` 0xFFF0A95E |
| 1F | 00 | DV MY call sign and note | 0 | 12 | N | `civ_1F_00_set_my_call` 0xFFF0A1FA | `civ_read_1F_00_my_call` 0xFFF0B7BF | `civ_check_dv_unit` 0xFFF0A872 |
| 1F | 01 | DV UR, R1, R2 | 0 | 24 | N | `civ_1F_01_set_ur_r1_r2` 0xFFF0A281 | `civ_read_1F_01_ur_r1_r2` 0xFFF0B7D5 | `civ_check_dv_record` 0xFFF0A84B |
| 1F | 02 | DV TX message | 0 | 1-20 | N | `civ_1F_02_set_tx_message` 0xFFF0A3BA | `civ_read_1F_02_tx_message` 0xFFF0B80F | `civ_check_dv_unit` 0xFFF0A872 |
| 20 | 00 | Received call signs (auto output / read) | 1 | 2 | N | `civ_20_00_set_auto_output` 0xFFF0A45D | `civ_read_20_00` 0xFFF0B8A1 | `civ_check_dv_output` 0xFFF0A880 |
| 20 | 01 | Received message (auto output / read) | 1 | 2 | N | `civ_20_01_set_auto_output` 0xFFF0A496 | `civ_read_20_01` 0xFFF0B911 | `civ_check_dv_output` 0xFFF0A880 |
| 20 | 02 | DV receive status (auto output / read) | 1 | 2 | N | `civ_20_02_set_auto_output` 0xFFF0A4CF | `civ_read_20_02` 0xFFF0B961 | `civ_check_dv_output` 0xFFF0A880 |
| 21 | 00 | RIT frequency | 0 | 1-3 | N | `civ_21_00_set_rit` 0xFFF0A529 | `civ_read_21_00_rit` 0xFFF0B991 | `civ_check_rit` 0xFFF0A97C |
| 21 | 01 | RIT on/off | 0 | 1 | N | `civ_21_01_set_rit_on` 0xFFF0A5A9 | `civ_read_21_01_rit_on` 0xFFF0B9A2 | `civ_check_rit_switch` 0xFFF0A980 |
| 25 | - | Frequency of selected/unselected VFO | 1 | 2-6 | N | `civ_25_set_freq_sel_unsel` 0xFFF0A61C | `civ_read_25_freq` 0xFFF0B9B2 | `civ_check_sel_unsel` 0xFFF0A984 |
| 26 | - | Mode of selected/unselected VFO | 1 | 2-4 | N | `civ_26_set_mode_sel_unsel` 0xFFF0A686 | `civ_read_26_mode` 0xFFF0BA0F | `civ_check_sel_unsel` 0xFFF0A984 |

Levels in `14` and meters in `15` are always 0-255 in two BCD bytes (`00 00` to `02 55`). Frequencies are five BCD bytes, least significant pair first. Mode codes are `00` LSB, `01` USB, `02` AM, `03` CW, `04` RTTY, `05` FM, `06` WFM, `07` CW-R, `08` RTTY-R, `17` DV (table 0xFFF98187, internal order LSB, USB, CW, CW-R, RTTY, RTTY-R, AM, FM, DV, WFM).

### Memory record of `1A 00`

| Offset | Length | Content |
|---|---|---|
| 0 | 1 | bank 1-5 |
| 1 | 2 | channel 0001-0109 (100-105 scan edges, 106-107 call channels 144 MHz, 108-109 call channels 430 MHz) |
| 3 | 1 | split in the high nibble, select mark in the low nibble; `FF` = erase / empty |
| 4 | 47 | operating record, receive side |
| 51 | 47 | operating record, transmit (split) side |
| 98 | 16 | name |

Operating record (47 bytes, also sent in `1A 01` after the band number 1-13 and register number 1-3):

| Offset | Length | Content | Internal field |
|---|---|---|---|
| 0 | 5 | frequency | +0 u32 Hz |
| 5 | 2 | mode code, filter 1-3 | +4 |
| 7 | 1 | data mode | +5 b7 |
| 8 | 1 | duplex (high nibble 0/1/2), tone type (low nibble 0 off, 1 tone, 2 TSQL, 3 DTCS) | +5 b2-1, b6-5 |
| 9 | 1 | digital squelch in the high nibble (0 off, 1 DSQL, 2 CSQL) | +5 b4-3 |
| 10 | 3 | repeater tone frequency | +7 index |
| 13 | 3 | TSQL tone frequency | +8 index |
| 16 | 3 | DTCS polarity and code | +9 index, +5 b0, +6 b7 |
| 19 | 1 | CSQL code | +0xE |
| 20 | 3 | duplex offset, 100 Hz units | +0xA u32 |
| 23 | 8 | UR call sign | +0xF, 7 bytes packed |
| 31 | 8 | R1 | +0x16 packed |
| 39 | 8 | R2 | +0x1D packed |

### Set-mode items, `1A 05 <number>`

The four-digit number (0001-0221) selects a 4-byte entry at 0xFFF88282: encoding type, item group and item index. Group 1 items are the ordinary set-mode items (table 0xFFF81D1C, 32 bytes each), group 0 the quick-menu levels (0xFFF87280, 32 bytes each), group 2 the text and position items (0xFFF85B58, 36 bytes each). Item names come from the menu table of the display unit (controller flash 0x080559B0, 32 bytes per item, same index), so they are the names the user sees.

| No. | Item | Encoding | RAM | Range | Default |
|---|---|---|---|---|---|
| 0001 | Monitor | BCD1 | C2B3 | 0-1 | 0 |
| 0002 | Monitor Level | LEVEL | C2B4 | 0-255 | 128 |
| 0003 | Beep Level | LEVEL | C2B5 | 0-255 | 128 |
| 0004 | Beep Level Limit | BCD1 | C2B6 | 0-1 | 1 |
| 0005 | Beep (Confirmation) | BCD1 | C2B7 | 0-1 | 1 |
| 0006 | Band Edge Beep | BCD1 | C2B8 | 0-3 | 1 |
| 0007 | RF/SQL Control | BCD1 | C2B9 | 0-2 | 2 |
| 0008 | TX Delay (HF) | BCD1 | C2BA | 0-5 | 0 |
| 0009 | TX Delay (50M) | BCD1 | C2BB | 0-5 | 0 |
| 0010 | TX Delay (70M) | BCD1 | C2BC | 0-5 | 0 |
| 0011 | TX Delay (144M) | BCD1 | C2BD | 0-5 | 0 |
| 0012 | TX Delay (430M) | BCD1 | C2BE | 0-5 | 0 |
| 0013 | Time-Out Timer | BCD1 | C2BF | 0-5 | 0 |
| 0014 | PTT Lock | BCD1 | C2C0 | 0-1 | 0 |
| 0015 | Quick SPLIT | BCD1 | C2C1 | 0-1 | 1 |
| 0016 | Split offset | SPLIT | C2C2 | - | - |
| 0017 | SPLIT LOCK | BCD1 | C2C4 | 0-1 | 0 |
| 0018 | Duplex offset (current record) | OFFSET | - | - | - |
| 0019 | One Touch Repeater | BCD1 | C2C5 | 0-1 | 0 |
| 0020 | Auto Repeater | REMAP | C2C6 | 0-2 | 1 |
| 0021 | Tuner (Auto Start) | BCD1 | C2C7 | 0-1 | 0 |
| 0022 | Tuner (PTT Start) | BCD1 | C2C8 | 0-1 | 0 |
| 0023 | [TUNER] Switch | BCD1 | C2CA | 0-1 | 1 |
| 0024 | [SPEECH/LOCK] Switch | BCD1 | C2CB | 0-1 | 0 |
| 0025 | Lock Function | BCD1 | C2CC | 0-1 | 0 |
| 0026 | Memopad Numbers | BCD1 | C2CD | 0-1 | 0 |
| 0027 | MAIN DIAL Auto TS | BCD1 | C2CE | 0-2 | 2 |
| 0028 | MIC Up/Down Speed | BCD1 | C2CF | 0-1 | 1 |
| 0029 | [NOTCH] Switch (SSB) | BCD1 | C2D0 | 0-2 | 2 |
| 0030 | [NOTCH] Switch (AM) | BCD1 | C2D1 | 0-2 | 2 |
| 0031 | SSB/CW Sync Tuning | BCD1 | C2D2 | 0-1 | 0 |
| 0032 | CW Normal Side | BCD1 | C2D3 | 0-1 | 0 |
| 0033 | VOICE 1st Menu | BCD1 | C2D4 | 0-1 | 1 |
| 0034 | KEYER 1st Menu | BCD1 | C2D5 | 0-1 | 1 |
| 0035 | Speaker Out | BCD1 | C2D6 | 0-1 | 1 |
| 0036 | MIC AF Out | BCD1 | C2D7 | 0-1 | 0 |
| 0037 | RC MIC [F-1] | BCD1 | C2D8 | 0-22 | 12 |
| 0038 | RC MIC [F-2] | BCD1 | C2D9 | 0-22 | 13 |
| 0039 | Mode Select | BCD1 | C2DA | 0-1 | 1 |
| 0040 | Mode Select | BCD1 | C2DB | 0-1 | 1 |
| 0041 | Mode Select | BCD1 | C2DC | 0-1 | 1 |
| 0042 | Mode Select | BCD1 | C2DD | 0-1 | 1 |
| 0043 | Mode Select | BCD1 | C2DE | 0-1 | 1 |
| 0044 | Mode Select | BCD1 | C2DF | 0-1 | 1 |
| 0045 | Mode Select | BCD1 | C2E0 | 0-1 | 1 |
| 0046 | P-OFF (With No Controller) | BCD1 | C431 | 0-1 | 1 |
| 0047 | REF Adjust | LEVEL | C2E6 | 0-255 | 128 |
| 0048 | RX Call Sign SPEECH | BCD1 | C3E5 | 0-2 | 1 |
| 0049 | RX>CS SPEECH | BCD1 | C3E6 | 0-1 | 1 |
| 0050 | S-Level SPEECH | BCD1 | C3E7 | 0-1 | 1 |
| 0051 | MODE SPEECH | BCD1 | C3E8 | 0-1 | 0 |
| 0052 | SPEECH Language | BCD1 | C3E9 | 0-1 | 0 |
| 0053 | Alphabet | BCD1 | C3EA | 0-1 | 0 |
| 0054 | SPEECH Speed | BCD1 | C3EB | 0-1 | 1 |
| 0055 | SPEECH Level | LEVEL | C3EC | 0-255 | 128 |
| 0056 | SSB RX HPF/LPF | HPF/LPF | C2E7 | 0-20 | 0 |
| 0057 | SSB RX Bass | BCD1 | C2F5 | 0-10 | 5 |
| 0058 | SSB RX Treble | BCD1 | C2FA | 0-10 | 5 |
| 0059 | AM RX HPF/LPF | HPF/LPF | C2E8 | 0-20 | 0 |
| 0060 | AM RX Bass | BCD1 | C2F6 | 0-10 | 5 |
| 0061 | AM RX Treble | BCD1 | C2FB | 0-10 | 5 |
| 0062 | FM RX HPF/LPF | HPF/LPF | C2E9 | 0-20 | 0 |
| 0063 | FM RX Bass | BCD1 | C2F7 | 0-10 | 5 |
| 0064 | FM RX Treble | BCD1 | C2FC | 0-10 | 5 |
| 0065 | DV RX HPF/LPF | HPF/LPF | C2EB | 0-20 | 0 |
| 0066 | DV RX Bass | BCD1 | C2F9 | 0-10 | 5 |
| 0067 | DV RX Treble | BCD1 | C2FE | 0-10 | 5 |
| 0068 | WFM RX Bass | BCD1 | C2F8 | 0-10 | 5 |
| 0069 | WFM RX Treble | BCD1 | C2FD | 0-10 | 5 |
| 0070 | CW RX HPF/LPF | HPF/LPF | C2EC | 0-20 | 0 |
| 0071 | RTTY RX HPF/LPF | HPF/LPF | C2ED | 0-20 | 0 |
| 0072 | SSB TX Bass | BCD1 | C2FF | 0-10 | 5 |
| 0073 | SSB TX Treble | BCD1 | C304 | 0-10 | 5 |
| 0074 | SSB TBW (WIDE) | BW | C309 | 0-3 | 0 |
| 0075 | SSB TBW (MID) | BW | C30B | 0-3 | 2 |
| 0076 | SSB TBW (NAR) | BW | C30D | 0-3 | 3 |
| 0077 | AM TX Bass | BCD1 | C300 | 0-10 | 5 |
| 0078 | AM TX Treble | BCD1 | C305 | 0-10 | 5 |
| 0079 | FM TX Bass | BCD1 | C301 | 0-10 | 5 |
| 0080 | FM TX Treble | BCD1 | C306 | 0-10 | 5 |
| 0081 | DV TX Bass | BCD1 | C303 | 0-10 | 5 |
| 0082 | DV TX Treble | BCD1 | C308 | 0-10 | 5 |
| 0083 | USB Audio SQL | BCD1 | C313 | 0-1 | 0 |
| 0084 | ACC/USB Output Select | BCD1 | C314 | 0-1 | 0 |
| 0085 | ACC/USB AF Level | LEVEL | C315 | 0-255 | 128 |
| 0086 | ACC/USB IF Level | LEVEL | C316 | 0-255 | 128 |
| 0087 | ACC MOD Level | LEVEL | C317 | 0-255 | 128 |
| 0088 | DATA MOD Level | LEVEL | C318 | 0-255 | 128 |
| 0089 | USB MOD Level | LEVEL | C319 | 0-255 | 128 |
| 0090 | DATA OFF MOD | BCD1 | C31A | 0-3 | 2 |
| 0091 | DATA MOD | BCD1 | C31B | 0-3 | 1 |
| 0092 | External Keypad (VOICE) | BCD1 | C310 | 0-1 | 0 |
| 0093 | External Keypad (KEYER) | BCD1 | C311 | 0-1 | 0 |
| 0094 | External Keypad (RTTY) | BCD1 | C312 | 0-1 | 0 |
| 0095 | CI-V Transceive | BCD1 | C31E | 0-1 | 1 |
| 0096 | USB2 Function | BCD1 | C320 | 0-2 | 0 |
| 0097 | DATA1 Function | BCD1 | C321 | 0-3 | 3 |
| 0098 | GPS Out | BCD1 | C322 | 0-1 | 0 |
| 0099 | DV Data/GPS Out Baud | BCD1 | C323 | 0-1 | 0 |
| 0100 | RTTY Decode Baud | BCD1 | C324 | 0-4 | 3 |
| 0101 | VSEND Select | BCD1 | C30F | 0-2 | 2 |
| 0102 | 9600bps Mode | BCD1 | C325 | 0-1 | 0 |
| 0103 | LCD Contrast | LEVEL | C326 | 0-255 | 128 |
| 0104 | LCD Backlight | LEVEL | C327 | 0-255 | 128 |
| 0105 | Key Backlight | LEVEL | C328 | 0-255 | 128 |
| 0106 | Meter Peak Hold | BCD1 | C329 | 0-1 | 1 |
| 0107 | BW Popup (PBT) | BCD1 | C32A | 0-1 | 1 |
| 0108 | BW Popup (FIL) | BCD1 | C32B | 0-1 | 1 |
| 0109 | RX Call Sign Display | BCD1 | C32C | 0-2 | 1 |
| 0110 | RX Message Display | BCD1 | C32D | 0-1 | 1 |
| 0111 | Reply Position Display | BCD1 | C32E | 0-1 | 1 |
| 0112 | TX Call Sign Display | BCD1 | C32F | 0-2 | 1 |
| 0113 | Scroll Speed | BCD1 | C330 | 0-1 | 1 |
| 0114 | VOICE TX Name Display | BCD1 | C331 | 0-1 | 1 |
| 0115 | KEYER Memory Display | BCD1 | C332 | 0-1 | 1 |
| 0116 | Opening Message | BCD1 | C333 | 0-1 | 1 |
| 0117 | Power ON Check | BCD1 | C334 | 0-1 | 1 |
| 0118 | Display Language | BCD1 | C335 | 0-1 | 0 |
| 0119 | System Language | BCD1 | C336 | 0-1 | 0 |
| 0120 | DATE | DATE | - | - | - |
| 0121 | TIME | TIME | - | - | - |
| 0122 | GPS Time Correct | BCD1 | C337 | 0-1 | 1 |
| 0123 | UTC Offset | UTC | C338 | -14:00 to +14:00 | 0 |
| 0124 | Clock Display | BCD1 | C33A | 0-1 | 0 |
| 0125 | Auto Power OFF | BCD1 | C33B | 0-4 | 0 |
| 0126 | COMP Level | BCD1 | C413 | 0-10 | 5 |
| 0127 | Repeat Time | BCD1 | C3F6 | 0-14 | 4 |
| 0128 | Auto Monitor | BCD1 | C3F7 | 0-1 | 1 |
| 0129 | Number Style | BCD1 | C3F8 | 0-4 | 0 |
| 0130 | Count Up Trigger | BCD1 | C3F9 | 1-4 | 2 |
| 0131 | Present Number | NUM4 | C3FA | 1-9999 | 1 |
| 0132 | Side Tone Level | LEVEL | C3FC | 0-255 | 128 |
| 0133 | Side Tone Level Limit | BCD1 | C3FD | 0-1 | 1 |
| 0134 | Keyer Repeat Time | BCD1 | C3FE | 1-60 | 2 |
| 0135 | Dot/Dash Ratio | BCD1 | C3FF | 28-45 | 30 |
| 0136 | Rise Time | BCD1 | C400 | 0-3 | 1 |
| 0137 | Paddle Polarity | BCD1 | C401 | 0-1 | 0 |
| 0138 | Keyer Type | BCD1 | C402 | 0-2 | 2 |
| 0139 | MIC Up/Down Keyer | BCD1 | C403 | 0-1 | 0 |
| 0140 | Twin Peak Filter | BCD1 | C40B | 0-1 | 0 |
| 0141 | RTTY Mark Frequency | BCD1 | C40C | 0-2 | 2 |
| 0142 | RTTY Shift Width | BCD1 | C40D | 0-2 | 0 |
| 0143 | RTTY Keying Polarity | BCD1 | C40E | 0-1 | 0 |
| 0144 | RTTY Decode USOS | BCD1 | C404 | 0-1 | 1 |
| 0145 | RTTY Decode New Line | BCD1 | C405 | 0-1 | 0 |
| 0146 | RTTY TX USOS | BCD1 | C406 | 0-1 | 1 |
| 0147 | Decode Log | BCD1 | C430 | 0-1 | 0 |
| 0148 | File Type | BCD1 | C40A | 0-1 | 0 |
| 0149 | Time Stamp | BCD1 | C407 | 0-1 | 1 |
| 0150 | Time Stamp (Time) | BCD1 | C408 | 0-1 | 0 |
| 0151 | Time Stamp (Frequency) | BCD1 | C409 | 0-1 | 1 |
| 0152 | DTMF Speed | BCD1 | C40F | 0-3 | 0 |
| 0153 | SCAN Speed | BCD1 | C3F2 | 0-1 | 1 |
| 0154 | SCAN Resume | BCD1 | C3F3 | 0-1 | 1 |
| 0155 | Pause Timer | BCD1 | C3F4 | 0-10 | 4 |
| 0156 | Resume Timer | BCD1 | C3F5 | 0-6 | 2 |
| 0157 | MAIN DIAL (SCAN) | BCD1 | C3F1 | 0-1 | 1 |
| 0158 | NB Level | LEVEL | C414 | 0-255 | 128 |
| 0159 | NB Depth | BCD1 | C415 | 0-9 | 7 |
| 0160 | NB Width | LEVEL | C416 | 0-255 | 128 |
| 0161 | NR Level | BCD1 | C417 | 0-15 | 4 |
| 0162 | NR Level | BCD1 | C418 | 0-15 | 4 |
| 0163 | VOX Gain | LEVEL | C419 | 0-255 | 128 |
| 0164 | Anti-VOX | LEVEL | C41A | 0-255 | 128 |
| 0165 | VOX Delay | BCD1 | C41B | 0-20 | 2 |
| 0166 | Break-IN Delay | LEVEL | C41C | 20-130 | 75 |
| 0167 | REC Mode | BCD1 | C3DF | 0-1 | 0 |
| 0168 | RX REC Condition | BCD1 | C3E0 | 0-1 | 1 |
| 0169 | File Split | BCD1 | C3E1 | 0-1 | 1 |
| 0170 | PTT Auto REC | BCD1 | C3E2 | 0-1 | 0 |
| 0171 | Skip Time | BCD1 | C3E4 | 0-3 | 2 |
| 0172 | Standby Beep | BCD1 | C347 | 0-2 | 1 |
| 0173 | Auto Reply | BCD1 | C33C | 0-2 | 0 |
| 0174 | DV Data TX | BCD1 | C33D | 0-1 | 1 |
| 0175 | Digital Monitor | BCD1 | C33E | 0-2 | 0 |
| 0176 | Digital Repeater Set | BCD1 | C33F | 0-1 | 1 |
| 0177 | RX Call Sign Write | BCD1 | C340 | 0-1 | 0 |
| 0178 | RX Repeater Write | BCD1 | C341 | 0-1 | 0 |
| 0179 | DV Auto Detect | BCD1 | C342 | 0-1 | 0 |
| 0180 | RX Record (RPT) | BCD1 | C343 | 0-1 | 0 |
| 0181 | BK | BCD1 | C344 | 0-1 | 0 |
| 0182 | EMR | BCD1 | C345 | 0-1 | 0 |
| 0183 | EMR AF Level | LEVEL | C346 | 0-255 | 128 |
| 0184 | GPS Select | BCD1 | C34A | 0-2 | 1 |
| 0185 | GPS Receiver Baud Rate | BCD1 | C34B | 0-1 | 0 |
| 0186 | Own position (latitude, longitude, altitude) | POS | AF7C | - | - |
| 0187 | GPS Indicator | BCD1 | C34C | 0-1 | 1 |
| 0188 | Position Format | BCD1 | C34D | 0-1 | 0 |
| 0189 | Altitude/Distance Units | BCD1 | C34E | 0-1 | 0 |
| 0190 | Speed Units | BCD1 | C34F | 0-2 | 0 |
| 0191 | Alarm Area (Group) | AREA | C350 | 80-59990 m | 250 |
| 0192 | Alarm Area (RX/Memory) | BCD1 | C352 | 0-2 | 2 |
| 0193 | GPS TX Mode | BCD1 | C348 | 0-2 | 0 |
| 0194 | GPS Sentence | BCD1 | C355 | 0-1 | 0 |
| 0195 | GPS Sentence | BCD1 | C356 | 0-1 | 1 |
| 0196 | GPS Sentence | BCD1 | C357 | 0-1 | 0 |
| 0197 | GPS Sentence | BCD1 | C358 | 0-1 | 0 |
| 0198 | GPS Sentence | BCD1 | C359 | 0-1 | 0 |
| 0199 | GPS Sentence | BCD1 | C35A | 0-1 | 0 |
| 0200 | GPS message | TEXT | C35B | 20 characters | - |
| 0201 | GPS-A text, 56 characters (inferred: unproto address) | TEXT | C36F | 56 characters | - |
| 0202 | Data Extension | BCD1 | C3A7 | 0-1 | 0 |
| 0203 | Time Stamp | BCD1 | C3A8 | 0-2 | 0 |
| 0204 | Altitude | BCD1 | C3A9 | 0-1 | 0 |
| 0205 | GPS-A Symbol | BCD1 | C3AA | 0-3 | 0 |
| 0206 | GPS-A Symbol No.1 | SYM | - | - | - |
| 0207 | GPS-A Symbol No.2 | SYM | - | - | - |
| 0208 | GPS-A Symbol No.3 | SYM | - | - | - |
| 0209 | GPS-A Symbol No.4 | SYM | - | - | - |
| 0210 | SSID | BCD1 | C3B3 | 0-42 | 0 |
| 0211 | GPS-A comment | TEXT | C3B4 | 43 characters | - |
| 0212 | GPS Auto TX | BCD1 | C349 | 0-8 | 0 |
| 0213 | QSO Log | BCD1 | C3ED | 0-1 | 0 |
| 0214 | RX History Log | BCD1 | C3EE | 0-1 | 0 |
| 0215 | Separator/Decimal | BCD1 | C3EF | 0-2 | 0 |
| 0216 | Date | BCD1 | C3F0 | 0-2 | 0 |
| 0217 | (no menu name) | BCD1 | BF36 | 0-1 | 0 |
| 0218 | (no menu name) | BCD1 | C410 | 0-2 | 1 |
| 0219 | (no menu name) | BCD1 | C411 | 0-1 | 0 |
| 0220 | (no menu name) | BCD1 | C412 | 0-2 | 1 |
| 0221 | CI-V Output (for ANT) | BCD1 | C432 | 0-1 | 0 |

Encodings (type numbers are per group):

| Name | Bytes | Meaning |
|---|---|---|
| BCD1 | 1 | value 0-99 |
| LEVEL | 2 | 0000-0255 |
| NUM4 | 2 | 0000-9999 |
| UTC | 3 | hours, minutes, sign (0 plus, 1 minus); stored in units of 5 minutes |
| BW | 1 | two nibbles: lower and upper transmit band edge selection, two neighbouring items |
| HPF/LPF | 2 | high-pass index, low-pass index; high-pass must be below low-pass |
| AREA | 3 | alarm area in units of 0.1 m, 6 BCD digits; stored in metres (value / 10) |
| REMAP | 1 | value order depends on region bits AF1C b0 and AF1D b7 |
| DATE | 4 | yyyy mm dd, years starting with 20 |
| TIME | 2 | hh mm |
| SYM | 2 | two characters of the GPS-A symbol, stored at C3AB + 2n |
| OFFSET | 3 | duplex offset in 100 Hz units, least significant byte first |
| SPLIT | 4 | split offset in kHz, 3 BCD bytes and sign |
| TEXT | up to 56 | characters, padded with spaces |
| POS | 15 | own position: latitude, N/S, longitude, E/W, altitude (or FF bytes) and sign |

The seven `Mode Select` items 0039-0045 are one switch per mode for the MODE screen. The six `GPS Sentence` items 0194-0199 are one switch per NMEA sentence; at least one and at most four must be on. Which bit belongs to which mode or sentence is fixed by the item order and was not decoded.

### Service commands

`1A D0`-`D3` and `E0` are accepted in normal operation, `1A E1`-`E5` only while adjustment mode is active (D5B7 = 1). `1A E0` with the ASCII text `SX-3393 Adjust` enters the factory adjustment mode, `1A D2` with `SX-3393 DV Check` starts the DV unit check. In adjustment mode `E2` selects an item, `E3` runs it, `E4` returns the status byte 2C1D and `E5` writes a value. The adjustment items themselves are handled by part M01 (0xFFF03751, 0xFFF03794, 0xFFF037BC).

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| 0xFFF7D3A8 | command map, 8 bytes x 39 | read in 0xFFF0BA9F |
| 0xFFF7D4E0 | descriptor table, 16 bytes x 137 | read in 0xFFF0BA9F, 0xFFF0BBF7, 0xFFF0BD6A |
| 0xFFF88282 | `1A 05` number to item map, 4 bytes x 221 | 0xFFF08C88, 0xFFF09993 |
| 0xFFF87280 / 0xFFF81D1C / 0xFFF85B58 | item tables of groups 0, 1, 2 | writers 0xFFF08D70, 0xFFF0911D, 0xFFF08DD6 |
| 0xFFF98091, 980B1, 980D1, 98111, 98131 | 256-bit character maps for keyer text, call signs, free text and GPS-A symbols | 0xFFF1AAED calls |
| 0xFFF98169 / 0xFFF98179 | pass texts `SX-3393 DV Check`, `SX-3393 Adjust` | 0xFFF09BED, 0xFFF09C4D |
| 0xFFF98187 | CI-V mode codes of the 10 internal modes | 0xFFF0A9E5 |
| 89C0-8A37 | received frame; 89C3 sender, 89C4 command, 89C5.. data | 0xFFF0BE18 |
| D5C1 (36 bytes) | working copy of the operating record being changed | 0xFFF3EA12 copies it from D3BF |
| D5AE / D5AD | record selected for editing / active record | 0xFFF3E934 |
| D3BE | b7 blank channel, b6 split | 0xFFF081E9, 0xFFF0A708 |
| BF33, BF34 | DR mode active; weather channel mode active | 0xFFF3EFFB, 0xFFF435B5 |
| D5A8 | b7 transmitting, b6 XFC active, b5 CI-V PTT, b0 CI-V XFC | 0xFFF09E69, 0xFFF0A07C |
| C31D, C31E, C31F, C432 | CI-V address, transceive, 4-byte frequency mode, antenna output | item table, 0xFFF0AB97 |
| C177[7] | tuning step index per mode group | 0xFFF0832A |
| C142, C17E | filter width and AGC time constant, 3 per group | 0xFFF08BBB, 0xFFF08C33 |
| C1C0 | 30 user transmit band edges (two u32 each) | 0xFFF0A0F0 |
| A85F, A8A0-A8A2 | CW text ring for command 17, read/write/free | 0xFFF0887C |
| DA92, 8912, 8913 | tuner state for the two tuner types | 0xFFF09ECD |

## Interfaces

- Called only through the descriptor table by 0xFFF0BBF7. Return value decides between `FB` and `FA`.
- Settings are changed through the same setters as the keys and menus: 0xFFF2AC55/0xFFF2ACDD (VFO/memory), 0xFFF39FB2 (scan), 0xFFF2BE08 and 0xFFF3D0C2 (item commit), 0xFFF1754D (non-volatile write).
- The transmit side effect of `1C 00` is a request bit (D5A8 b5) that the PTT logic of another part evaluates.

## Open questions

- Resolved: in `session_init` (`0xFFF1B9B1`, `M04_power_on_reset_and_shutdown.md`), restart mode 2 leaves factory adjustment mode (`0xD5B7 = 0`), mode 3 (`1A D0`) performs an All Reset (`sub_FFF1C721`, `0xAAF2 = 1`), mode 4 (`1A D1 01`) enables Emergency Mode (`emergency_mode_set(1)`), and mode 5 (`1A D1 00`) disables Emergency Mode (`emergency_mode_set(0)`). `1A D3` (`0xFFF09C29`) queues serial tuner command 2 (`C0 F2 F0 00 00 AB`) when `0x8912 b1` is set (always NG in this build).
- Resolved: items 0217-0220 (`0xBF36`, `0xC410`, `0xC411`, `0xC412`) have no Controller menu title because they are quick-menu / internal options: Weather Alert (`0xBF36`), Memory Name display (`0xC410`), Large DR text (`0xC411`), and Compass Direction display mode (`0xC412`, `qm_compass_set`/`qm_compass_init` in `M08_quick_menu.md`).

## Functions

- **`0xFFF07B3A`** `civ_07_select_vfo` (`sub_FFF07B3A`) — CI-V `07` (no data), `07 00` (entry 0x7B61) and `07 01` (entry 0x7B64): ends call channel mode (D408 b7, 0xFFF2AB96), the weather mode (BF34) (0xFFF435B5) and DR mode (0xFFF3EFFB), stops a running scan and selects VFO mode through 0xFFF2AC55 with the currently used VFO (D408 b5) or with VFO A/B. Returns NG while transmitting in DR mode, and while transmitting in mode group 5 (DV) if this would leave memory, call channel or weather mode or change the VFO. [high]
- **`0xFFF07C12`** `civ_07_A0_equalize_vfo` (`sub_FFF07C12`) — CI-V `07 A0`: points the working copy selector D5AE at the other VFO and copies the active VFO into it with 0xFFF3EBF0 (A=B). If CW auto tune (0xFFF0589B, reloading the working VFO), a scan or a tone scan was running it is only stopped and 1 is returned; NG in DR or the weather mode (BF34). [high]
- **`0xFFF07C70`** `civ_07_B0_exchange_vfo` (`sub_FFF07C70`) — CI-V `07 B0`: cancels CW auto tune (0xFFF0589B, reloading the working VFO if active), exchanges VFO A and B with 0xFFF3EB9F, stops any running scan (0xFFF3A18B) and refreshes the two scan screens (0xFFF3C4FD, 0xFFF3C50C). NG in DR (BF33) or weather mode (BF34). [high]
- **`0xFFF07CB4`** `civ_08_select_memory` (`sub_FFF07CB4`) — CI-V `08`: without data switches from VFO to memory mode on the current channel (0xFFF2AC55 with 1). With one or two BCD bytes parses channel 1-109 (0xFFF0738E), leaves weather mode (0xFFF435B5), DR mode and call channel mode and selects that channel with 0xFFF2ACDD (in VFO mode it only becomes the memory channel). NG while transmitting in DR mode or in mode group 5; with a channel number the latter applies only in memory or call channel mode. A running VFO/memory priority watch is only stopped (returns 1). [high]
- **`0xFFF07E0E`** `civ_08_A0_select_bank` (`sub_FFF07E0E`) — CI-V `08 A0 nn`: parses memory bank 1-5 (0xFFF073B4, banks A-E) and selects bank n-1 with 0xFFF2AD84 after leaving weather, DR and call channel mode; in memory mode a scan is stopped afterwards. NG while transmitting in DR mode, or in mode group 5 in memory or call channel mode. A running VFO/memory priority watch is only stopped (returns 1). [high]
- **`0xFFF07EF7`** `civ_09_memory_write` (`sub_FFF07EF7`) — CI-V `09`: stops any scan first (returns 1 then), otherwise writes the current VFO contents into the selected memory with 0xFFF2A711 and refreshes the screens that show the channel. [high]
- **`0xFFF07F4C`** `civ_0A_memory_to_vfo` (`sub_FFF07F4C`) — CI-V `0A`: copies the selected memory into the VFO with 0xFFF2A9CC. NG in DR/weather modes and, in VFO mode, while transmitting in mode group 5. [high]
- **`0xFFF07FAC`** `civ_0B_memory_clear` (`sub_FFF07FAC`) — CI-V `0B`: blanks the selected memory with 0xFFF2A950 (which accepts only channels 1-99). Returns 1 if it only stopped a scan or a priority watch. NG in DR and weather mode and while transmitting in mode group 5 (DV) in memory mode; transmitting in other modes does not prevent it. [high]
- **`0xFFF0801F`** `civ_stop_scan_if_active` (`sub_FFF0801F`) — Shared start of commands 09/0A/0B: stops the job at 0x284 (0xFFF05884), a frequency/memory scan (0xFFF3A18B) or a tone scan (0xFFF423A3). Returns 1 when one of them was running, 0 when idle. [high]
- **`0xFFF08046`** `civ_0D_set_offset` (`sub_FFF08046`) — CI-V `0D`: overlays 1-3 BCD bytes (least significant first, 100 Hz units) on the current duplex offset, rejects values above the limit of 0xFFF3F409(0) = 9,999,900 Hz, stores the result in D5CB and commits it through text/number item 2. [high]
- **`0xFFF080CC`** `civ_0E_00_stop_scan` (`sub_FFF080CC`) — CI-V `0E 00`: cancels a scan (0xFFF3A18B) and a VSC/watch cycle (0xFFF368A8). Always answers OK. [high]
- **`0xFFF080D7`** `civ_0E_start_scan` (`sub_FFF080D7`) — CI-V `0E 01/02/03/12/13/22/23/24`, eight entry points (0x80D7, 80E7, 80EB, 80EF, 80F3, 80F6, 80F9, 80FC) that load scan type 1-or-2 (VFO/memory), 1, 0, 5, 4, 2, 6 or 10 and call 0xFFF39FB2(type, 1). A scan of the same type that already runs simply continues (OK). Returns 1 when another running scan was stopped but the new one did not start, or when only a CW auto tune was cancelled; NG if C101 b7 shows that no scan started, and in DR or weather mode. [high]
- **`0xFFF08159`** `civ_0E_Ax_set_df_span` (`sub_FFF08159`) — CI-V `0E A1`-`A7`: stores n-1 in the top three bits of C100, the ΔF scan span, and restarts a running ΔF scan through 0xFFF39EB9. [high]
- **`0xFFF0818E`** `civ_0E_Bx_select_mark` (`sub_FFF0818E`) — CI-V `0E B0` / `0E B1` (entry 0x8191): clears or sets the select-scan mark of the current memory with 0xFFF2AAC9(`memory_context`, mark, 0), so in VFO mode it only works while a memory page is open. Returns 1 if the command only stopped a scan. [high]
- **`0xFFF081D0`** `civ_0E_Dx_scan_resume` (`sub_FFF081D0`) — CI-V `0E D0` / `0E D3` (entry 0x81D3): writes 0 or 1 to C3F3 (set-mode item SCAN Resume) and commits set item 0xC4. [high]
- **`0xFFF081E9`** `civ_0F_split` (`sub_FFF081E9`) — CI-V `0F 00/01`: switches split with 0xFFF3EC46 and answers OK only if D3BE b6 then equals the request. NG on a blank memory, in DR/weather mode or while transmitting. [high]
- **`0xFFF08244`** `civ_0F_duplex` (`sub_FFF08244`) — CI-V `0F 10/11/12` (entries 0x8244, 0x8247, 0x824A): turns split off, writes 0, 1 or 2 (simplex, DUP-, DUP+) into bits 2-1 of D5C6, stores the working record and, when the value changed, schedules the unsolicited TX-frequency message with 0xFFF06EFF. [high]
- **`0xFFF082E7`** `bcd_byte_to_bin_checked` (`sub_FFF082E7`) — Checks one byte for valid BCD (0xFFF1AABF) and returns 0-99, or 0xFF when a digit is above 9. [high]
- **`0xFFF08304`** `bcd_word_to_bin_checked` (`sub_FFF08304`) — Converts two BCD bytes to 0-9999, or returns 0xFFFF when either byte is not BCD. [high]
- **`0xFFF0832A`** `civ_10_set_tuning_step` (`sub_FFF0832A`) — CI-V `10`: 0 turns the programmed tuning step off, 1-11 stores step n-1 in C177[mode group] and turns it on, 12 selects the third state (1 MHz quick tuning). The state goes to 0xFFF20E56 as 0, 1 or 2. [high]
- **`0xFFF08385`** `civ_13_speak` (`sub_FFF08385`) — CI-V `13 00` / `13 01`: cancels phrases in progress (0xFFF3DA0B) and starts the frequency announcement through 0xFFF210FB(0,0); for `13 00` it also queues the mode announcement (0xFFF3D0F0). Returns OK only when the speech engine then reports a phrase running (0xFFF3DA51). [high]
- **`0xFFF083D1`** `civ_13_02_speak_mode` (`sub_FFF083D1`) — CI-V `13 02`: starts the spoken mode announcement and returns OK only if the speech engine reports activity (0xFFF3DA3B). [med]
- **`0xFFF08408`** `civ_11_set_attenuator` (`sub_FFF08408`) — CI-V `11`: looks the data byte up in the two-entry table 0xFFF98163 (`00`, `12` dB) and calls 0xFFF366E3(0/1). NG for any other byte or when 0xFFF3F6A2 says the attenuator is not available. [high]
- **`0xFFF08443`** `set_rf_gain_remote` (`sub_FFF08443`) — Callback for `14 02`: stores the value in D5BD (RF gain), sets redraw bit 6 and clears D616 b6 so that the front-panel knob no longer drives the setting. [high]
- **`0xFFF0845C`** `set_squelch_remote` (`sub_FFF0845C`) — Callback for `14 03`: stores D5BE (squelch level), recalculates the squelch threshold with 0xFFF34F20 and clears D616 b6. [high]
- **`0xFFF08471`** `civ_14_01_set_af` (`sub_FFF08471`) — CI-V `14 01`: runs 0xFFF08499 with callback 0xFFF4356F (AF volume) and clears D616 b7 when it succeeded. [high]
- **`0xFFF08488`** `civ_14_02_set_rf` (`sub_FFF08488`) — CI-V `14 02`: enters 0xFFF08499 with the RF-gain callback 0xFFF08443. [high]
- **`0xFFF08491`** `civ_14_03_set_sql` (`sub_FFF08491`) — CI-V `14 03`: loads the squelch callback 0xFFF0845C and falls through into 0xFFF08499. [high]
- **`0xFFF08499`** `civ_set_knob_level` (`sub_FFF08499`) — Parses the 0000-0255 BCD level, passes it to the callback in R2, sets D5A8 b2 and copies the present knob positions B5C4.. to B1EC.., so the physical knob takes over again only after it is moved. [high]
- **`0xFFF084DF`** `civ_14_set_level_callback` (`sub_FFF084DF`) — Six entries that parse 0-255 and call one setter: `14 06` NR level (0xFFF43483), 0x84E9 `14 09` CW pitch (0xFFF43507, 300-900 Hz in 5 Hz steps), 0x84F3 `14 0A` RF power (0xFFF434CD, NG on a blank channel), 0x850C `14 0B` mic gain (0xFFF434B6), 0x8516 `14 0C` key speed (0xFFF43542), 0x851F `14 0D` manual notch position (0xFFF434A4). Then requests a redraw. [high]
- **`0xFFF0855F`** `civ_14_set_scaled_item` (`sub_FFF0855F`) — Eight entries for `14 0E` COMP, `0F` break-in delay, `12` NB, `15` monitor, `16` VOX gain, `17` anti-VOX, `18` LCD contrast and `19` backlight (0x855F to 0x8597, 8 bytes apart). Scales 0-255 to the item's own minimum-maximum (0xFFF072F3), writes the item and commits it with 0xFFF3D0C2 (quick items 0, 9, 1, 6, 7) or 0xFFF2BE08 (set items 0x01, 0x6A, 0x6B). [high]
- **`0xFFF0860D`** `civ_14_set_pbt` (`sub_FFF0860D`) — CI-V `14 07` / `14 08` (entry 0x8612): only valid when 3462 is 1 (digital PBT active), and not on a blank channel (D5F1 b7), during XFC in receive, or while the bandwidth is being adjusted (D5A9 b6). Converts 0-255 with 128 as centre to a signed shift using half range 3467 and offset 3468, stores it with 0xFFF1A678(value, inner/outer) and recomputes the filter with 0xFFF1A79B. [high]
- **`0xFFF086A4`** `civ_16_02_set_preamp` (`sub_FFF086A4`) — CI-V `16 02`: accepts 0 up to the band maximum from 0xFFF366FC (2 on HF/50 MHz, 1 above) and applies it with 0xFFF366B6. [high]
- **`0xFFF086D5`** `civ_16_12_set_agc` (`sub_FFF086D5`) — CI-V `16 12`: accepts 1-3 (fast, mid, slow) but only 1 in FM, DV and WFM (modes 7-9), then calls 0xFFF1F0E6(n-1). [high]
- **`0xFFF0871A`** `civ_16_set_switch` (`sub_FFF0871A`) — On/off functions with one entry each: `16 22` NB (0xFFF1EDE8), 0x8723 `16 40` NR (0xFFF1ED2E), 0x872C `16 44` COMP (0xFFF1F1E2), 0x8778 `16 45` monitor (set item 0), 0x877E `16 46` VOX (0xFFF1F0FD), 0x8786 `16 4C` VSC (0xFFF1F374), 0x878E `16 4F` twin peak filter (set item 0xDC) and 0x8795 `16 50` dial or panel lock (0xFFF20F77 / 0xFFF20F9F depending on C2CC). Only data 0 and 1 are accepted. [high]
- **`0xFFF087C3`** `civ_16_set_notch_mode` (`sub_FFF087C3`) — CI-V `16 41` auto notch (value 1) and `16 48` manual notch (value 2, entry 0x87C6): on writes that value to C0D8 with 0xFFF2148C, off writes 0 only if that same notch type is active. [high]
- **`0xFFF087F7`** `civ_16_set_tone_type` (`sub_FFF087F7`) — CI-V `16 42` repeater tone, `16 43` TSQL (0x87FA) and `16 4B` DTCS (0x87FD): puts 1, 2 or 3 in bits 6-5 of D5C6, or 0 when switched off while that type was active, and stores the working record in the active VFO. [high]
- **`0xFFF08865`** `civ_16_47_set_bkin` (`sub_FFF08865`) — CI-V `16 47`: 0 off, 1 semi, 2 full break-in, applied with 0xFFF1F114 (C0D5). [high]
- **`0xFFF0887C`** `civ_17_send_cw_text` (`sub_FFF0887C`) — CI-V `17`: needs CW as transmit mode group. A single `FF` byte aborts the message (0xFFF17D5D); otherwise up to 30 characters are appended to the 65-byte ring at A85F (write index A8A1, read A8A0, free count A8A2) and the keyer is started with 0xFFF17C27. NG if the ring has too little room. [high]
- **`0xFFF0891C`** `civ_18_00_power_off` (`sub_FFF0891C`) — CI-V `18 00`: when the power state AAF8 is 1 (running) sets the power-off request 8A3A. [high]
- **`0xFFF08933`** `civ_18_01_power_on` (`sub_FFF08933`) — CI-V `18 01`: when the power state AAF8 is 3 (standby) sets the power-on request 8A39. [high]
- **`0xFFF0894A`** `civ_1A_00_write_memory` (`sub_FFF0894A`) — CI-V `1A 00`: bank 1-5, channel 1-109. Four data bytes ending in `FF` erase the channel (0xFFF2B25E, only channels 1-99). The full 114-byte form parses split/select flags (split refused for scan edges 100-105, select for all channels from 100), two 47-byte operating records and a 16-character name; both frequencies must lie in 74.8-400 MHz (segments 23-27) for call channels 106-107 and at 400 MHz or above (segment 28) for 108-109, and name bytes FC-FE are refused. Stores with 0xFFF2B1FC and reloads the channel if it is the selected one. [high]
- **`0xFFF08AAF`** `civ_1A_01_write_band_stack` (`sub_FFF08AAF`) — CI-V `1A 01`: band 1-13, register 1-3, 47-byte operating record. Finds the slot with 0xFFF06BB6 (0x20 + band*0x6C + register*0x24), refuses a frequency of another band and writes 0x24 bytes to non-volatile memory. [high]
- **`0xFFF08AFC`** `civ_1A_02_write_keyer_memory` (`sub_FFF08AFC`) — CI-V `1A 02`: memory 1-4 and up to 70 characters checked with the bitmap 0xFFF98091 (space * , . / 0-9 ? @ A-Z ^ a-z). At most one `*` counter is allowed, and only if no memory (A859 = 0) or this memory owns the counter. Pads with spaces, stores at 0xFFF17B85(n) and commits with 0xFFF17AE8. [high]
- **`0xFFF08BBB`** `civ_1A_03_set_filter_width` (`sub_FFF08BBB`) — CI-V `1A 03`: stores a width index up to the mode's maximum (table 0xFFF9AFEC) in C142[group*3 + filter] and re-applies the DSP filter. [high]
- **`0xFFF08C33`** `civ_1A_04_set_agc_time` (`sub_FFF08C33`) — CI-V `1A 04`: stores AGC time constant 0-13 in C17E[group*3 + AGC speed]. Not valid for mode groups 4, 5 and 6 (FM, DV, WFM). [high]
- **`0xFFF08C88`** `civ_1A_05_lookup` (`sub_FFF08C88`) — Turns the 4-digit BCD number of `1A 05` into index 0-220 of table 0xFFF88282, or 0xFFFF when out of range or when the item is hidden for this region or for a radio without the DV unit (E9DF). [high]
- **`0xFFF08D70`** `civ_1A_05_write_group0` (`sub_FFF08D70`) — Writes one quick-menu item (table 0xFFF87280) given `(type, data_len, item_index)`: type 0 takes one BCD byte, type 1 two bytes 0-255. Checks the table minimum/maximum, stores the value, commits with 0xFFF3D0C2 and returns 0 on success or 1 on error. [high]
- **`0xFFF08DD6`** `civ_1A_05_write_group2` (`sub_FFF08DD6`) — Writes the text and multi-byte items of table 0xFFF85B58 given `(type, data_len, item_index)`: type 4 duplex offset (3 BCD bytes), type 5 split offset (3 bytes plus sign), type 7 text (characters checked with bitmap 0xFFF980D1; GPS message, sentence and comments) and type 0xD the 15-byte own GPS position with range checks on degrees, minutes and altitude. Commits with 0xFFF2D01A, refreshes an open editor of the same item and returns 0 on success or 1 on error. [high]
- **`0xFFF0911D`** `civ_1A_05_write_group1` (`sub_FFF0911D`) — Writes one of the ordinary set-mode items (table 0xFFF81D1C) given `(type, data_len, item_index)`. The type byte 0-0xE selects the encoding (see table), then minimum/maximum and special rules are checked (HPF below LPF, one to four GPS sentences, GPS-A symbol characters), the value is stored, committed with 0xFFF2BE08 and the affected screens (clock, GPS, D-STAR, RTTY decode) are refreshed; returns 0 on success or 1 on error. [high]
- **`0xFFF09993`** `civ_1A_05_write` (`sub_FFF09993`) — Entry of CI-V `1A 05` writes: looks the item up with 0xFFF08C88 and jumps to the writer for group 0, 1 or 2 of table 0xFFF88282. [high]
- **`0xFFF099E7`** `civ_1A_06_set_data_mode` (`sub_FFF099E7`) — CI-V `1A 06`: data mode 0 or 1 plus, when on, filter 1-3. Writes D5C6 b7 and the filter nibble of D5C5 if the mode allows data operation (0xFFF0E4BE), stores the VFO and applies the mode change. [high]
- **`0xFFF09A9C`** `civ_16_58_set_ssb_tx_bw` (`sub_FFF09A9C`) — CI-V `16 58`: SSB transmit bandwidth 0 wide, 1 mid, 2 narrow with 0xFFF1F289 (C0D6, separate value for COMP on). [high]
- **`0xFFF09AB3`** `civ_16_56_set_filter_shape` (`sub_FFF09AB3`) — CI-V `16 56`: sets the DSP filter shape 0 sharp / 1 soft for the current mode and filter with 0xFFF1A938 after 0xFFF1A920 confirms that the mode has a shape setting. [high]
- **`0xFFF09B14`** `civ_16_57_set_notch_width` (`sub_FFF09B14`) — CI-V `16 57`: manual notch width 0-2 stored with 0xFFF214CF; NG when 0xFFF2149F reports no notch for the mode group. [high]
- **`0xFFF09B4C`** `civ_16_5B_set_digital_squelch` (`sub_FFF09B4C`) — CI-V `16 5B`: writes 0 off, 1 DSQL or 2 CSQL into bits 4-3 of D5C6; needs the DV unit and a non-blank channel. [high]
- **`0xFFF09BBD`** `civ_1A_D0_request_mode3` (`sub_FFF09BBD`) — CI-V `1A D0`: requests restart mode 3 (All Reset in `session_init`, `0xFFF1B9B1`) in `0xD5B8` through `0xFFF1CF2E` and returns 0. [high]
- **`0xFFF09BC6`** `civ_1A_D1_request_mode45` (`sub_FFF09BC6`) — CI-V `1A D1 00/01`: if destination-word emergency option `0xAF1C b4` is set, requests restart mode 5 (`00`, leave Emergency Mode) or mode 4 (`01`, enter Emergency Mode) in `session_init` (`0xFFF1B9B1`) via `0xFFF1CF2E` and returns 0, else 2. [high]
- **`0xFFF09BED`** `civ_1A_D2_enter_dv_check` (`sub_FFF09BED`) — CI-V `1A D2`: compares 16 data bytes with the text `SX-3393 DV Check` (0xFFF98169) and, if the DV unit is present, sets AAF5=1 to enter the DV check mode. [high]
- **`0xFFF09C29`** `civ_1A_D3_tuner_cmd` (`sub_FFF09C29`) — CI-V `1A D3`: returns 2 (NG) unless serial-tuner flag `0x8912` bit 1 is set (cleared by `0xFFF1B771` and never set in this firmware); when set and no command ack is pending (`0x893A == 0`), writes pending flag `1` to `0x8937`, command code `2` to `0x8938` (via Big-Endian 16-bit store `0x0102`) and parameter `0` to `0x8939` so `tuner_transmit` (`0xFFF05171`) sends the 6-byte serial tuner frame `C0 F2 F0 00 00 AB`, and returns 0 (OK). [high]
- **`0xFFF09C4D`** `civ_1A_E0_enter_adjust` (`sub_FFF09C4D`) — CI-V `1A E0`: compares 14 bytes with `SX-3393 Adjust` (0xFFF98179) and on a match requests operating mode 1, the factory adjustment mode, with 0xFFF1CF2E. [high]
- **`0xFFF09C73`** `civ_1A_E1_leave_adjust` (`sub_FFF09C73`) — CI-V `1A E1` (adjustment mode only): requests restart mode 2 (leave factory adjustment mode and reload calibration/menus in `session_init`, `0xFFF1B9B1`) with `0xFFF1CF2E` when no adjustment step is running (`0x2C16 = 0`); returns 0 or 2. [high]
- **`0xFFF09C87`** `civ_1A_E2_select_adjust_item` (`sub_FFF09C87`) — CI-V `1A E2`: converts 1-2 BCD bytes to an item number and selects that adjustment item with 0xFFF03751. [high]
- **`0xFFF09CB5`** `civ_1A_E3_adjust_execute` (`sub_FFF09CB5`) — CI-V `1A E3`: starts the automatic step of the selected adjustment item with 0xFFF03794. [high]
- **`0xFFF09CC7`** `civ_1A_E5_write_adjust_value` (`sub_FFF09CC7`) — CI-V `1A E5`: takes a BCD index byte and a value of up to 65535 in three BCD bytes and writes it to the adjustment data with 0xFFF037BC(index, value). [high]
- **`0xFFF09D0F`** `civ_1B_set_tone` (`sub_FFF09D0F`) — CI-V `1B 00` repeater tone and `1B 01` TSQL tone (entry 0x9D14): searches the tone frequency (0.1 Hz units) in the table and stores the index in D5C8 or D5C9. After storing it stops a tone scan of the same tone type. NG in DR or weather mode, on a blank channel and for an unknown tone. [high]
- **`0xFFF09D8E`** `civ_1B_02_set_dtcs` (`sub_FFF09D8E`) — CI-V `1B 02`: first byte is the polarity (high nibble TX to D5C7 b7, low nibble RX to D5C6 b0), then the octal code which is looked up among the 104 DTCS codes and stored in D5CA. [high]
- **`0xFFF09E05`** `civ_1B_07_set_csql` (`sub_FFF09E05`) — CI-V `1B 07`: digital code squelch code 0-99, stored in D5CF of the working record and copied to the active VFO. [high]
- **`0xFFF09E69`** `civ_1C_00_set_ptt` (`sub_FFF09E69`) — CI-V `1C 00`: 1 sets and 0 clears the remote PTT request D5A8 b5. PTT on is refused when PTT lock C2C0, weather mode (BF34), DA87=2 or E9E6 b7 is active. [high]
- **`0xFFF09EB9`** `tuner_is_on` (`sub_FFF09EB9`) — Returns 1 when DA92 b4 is set and b5 and b6 are clear, i.e. the built-in-type tuner is switched on and idle. [med]
- **`0xFFF09ECD`** `tuner_control` (`sub_FFF09ECD`) — Common tuner action: 0 off, 1 on, 2 start tuning; with the two-wire tuner (DA92) 1 also starts a tuning cycle unless the tuner is already on. Uses either the tuner state DA92 or the alternative one in 8912/8913 depending on 0xFFF425F8 and returns 1 when the request is refused. [high]
- **`0xFFF09FD2`** `tuner_status` (`sub_FFF09FD2`) — Returns 0 tuner off, 1 on, 2 tuning, from DA92 b7 or 8912 b7 according to the tuner type in use. [high]
- **`0xFFF0A010`** `civ_1C_01_set_tuner` (`sub_FFF0A010`) — CI-V `1C 01`: accepts 0-2 and calls 0xFFF09ECD; NG when no tuner can be used (0xFFF425CF) or a tuner job is pending (893A). [high]
- **`0xFFF0A053`** `xfc_release` (`sub_FFF0A053`) — Clears the remote XFC request D5A8 b0, runs 0xFFF4341F if it had been set, and returns whether it was active. [high]
- **`0xFFF0A067`** `xfc_release_beep` (`sub_FFF0A067`) — Calls 0xFFF0A053, sounds the error beep (0xFFF05BD0 with 2) when something was released, and returns whether remote XFC was active. [high]
- **`0xFFF0A07C`** `civ_1C_02_set_xfc` (`sub_FFF0A07C`) — CI-V `1C 02`: sets or clears D5A8 b0, the transmit-frequency monitor (XFC) request, unless the front-panel key is being held. [high]
- **`0xFFF0A0CE`** `civ_1C_04_set_ant_output` (`sub_FFF0A0CE`) — CI-V `1C 04`: stores 0 or 1 in C432 (`CI-V Output (for ANT)`), which enables the unsolicited `1C 00`/`1C 03` messages, and commits set item 0x63. [high]
- **`0xFFF0A0F0`** `civ_1E_03_set_user_band_edge` (`sub_FFF0A0F0`) — CI-V `1E 03`: number 1-30, then `FF` to delete or lower edge, `2D`, upper edge. Requires both edges in one transmit band, lower not above upper (equal is accepted) and no overlap or common edge with the neighbouring entries (0xFFF295CD), then stores the pair in C1C0. [high]
- **`0xFFF0A1FA`** `civ_1F_00_set_my_call` (`sub_FFF0A1FA`) — CI-V `1F 00`: 8 characters call and 4 characters note, checked with bitmap 0xFFF980B1 (space / 0-9 A-Z), stored in the selected MY slot C798 through 0xFFF4E555 and 0xFFF4EECD. [high]
- **`0xFFF0A281`** `civ_1F_01_set_ur_r1_r2` (`sub_FFF0A281`) — CI-V `1F 01`: 24 characters UR, R1, R2 (8 each) checked with bitmap 0xFFF980B1. While transmitting DV the three calls must equal the ones in use. Rejects R1 ending in `G` with an R2 other than blank. Stores them with 0xFFF4E48E, 0xFFF4E4AB (R1) and 0xFFF4E4FC (R2). [med]
- **`0xFFF0A3BA`** `civ_1F_02_set_tx_message` (`sub_FFF0A3BA`) — CI-V `1F 02`: `FF` selects "no DV transmit message" (C797 = 0; the stored texts are kept), otherwise up to 20 characters (bitmap 0xFFF980D1) are stored in the selected message slot C797, or in slot 1, which is then selected, if none was. [high]
- **`0xFFF0A45D`** `civ_20_00_set_auto_output` (`sub_FFF0A45D`) — CI-V `20 00 00 nn`: enables or disables automatic output of received call signs (8A3C b7) and remembers the requesting address 89C3 in 8A43. [high]
- **`0xFFF0A496`** `civ_20_01_set_auto_output` (`sub_FFF0A496`) — CI-V `20 01 00 nn`: same for the received DV message, flag 8A3C b6. [high]
- **`0xFFF0A4CF`** `civ_20_02_set_auto_output` (`sub_FFF0A4CF`) — CI-V `20 02 00 nn`: same for the DV receive status, flag 8A3C b5; also samples the present status 0xFFF4E3C5 into D617 so that only later changes are sent. [high]
- **`0xFFF0A529`** `civ_21_00_set_rit` (`sub_FFF0A529`) — CI-V `21 00`: two BCD bytes (least significant first) and a sign byte give -9999..+9999 Hz, applied with 0xFFF10BE0. [high]
- **`0xFFF0A5A9`** `civ_21_01_set_rit_on` (`sub_FFF0A5A9`) — CI-V `21 01`: switches RIT on with 0xFFF21631 or off with 0xFFF212F5. [high]
- **`0xFFF0A5E1`** `civ_25_unselected_blocked` (`sub_FFF0A5E1`) — Returns 1 when commands 25/26 may not be used: DR or weather mode (BF34), or one of the scan-edge memories (channels 100-105, 0xFFF2B06D = 0) is selected, because these hold no second record. [high]
- **`0xFFF0A61C`** `civ_25_set_freq_sel_unsel` (`sub_FFF0A61C`) — CI-V `25`: first byte 0 selected / 1 unselected VFO is put in D5AE, the remaining data are shifted down one place and handled by the frequency writer 0xFFF0785E. [high]
- **`0xFFF0A686`** `civ_26_set_mode_sel_unsel` (`sub_FFF0A686`) — CI-V `26`: selector byte as in command 25, followed by mode, data mode and filter which go to the mode writer 0xFFF07949. [high]
