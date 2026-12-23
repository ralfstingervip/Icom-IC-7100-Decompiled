# Key, touch and encoder input: from button to action

Every user control of the IC-7100 ends up here: the front-panel buttons and touch screen (reported by the controller in its 32-byte status block), the microphone UP/DOWN and external keypad, the remote-control microphone, and the two rotary encoders. The code turns each of them into an **event number**, maps the event to an **action number**, changes that action according to the current screen and operating state, and calls the action's handler from one table with 280 entries. The second half of the part contains the first group of handlers: NR, NB, meter, tuner, preamp/attenuator, AGC, VOX, BK-IN, compressor, memory pad, and the generic menu/list keys.

To find what any key or touch field does: take its action number from the tables below, then the handler from the action table.

## How it works

```mermaid
flowchart LR
 A["controller status 0xB5B6-0xB5BA"] --> M[key_matrix_scan 1DFA9]
 B["Main Unit mic A/D 88064 -> AB04"] --> M
 C["remote mic keys AA3F-AA42"] --> M
 T["touch 0xB5BC-0xB5BE"] --> S[touch_state_machine 1D8CA]
 E["encoder counters AAFD, AAFF"] --> D[encoder_events 1DD75]
 M --> EV["event 0xAB08"]
 S --> EV
 D --> EV
 EV --> H[input_event_handler 1E125]
 H --> R["action 0x3418, context remap tables"]
 R --> X["action_dispatch 1D825 -> handler"]
 X --> P["return value = beep code (05BD0)"]
```

`input_task` (0xFFF1DECF) runs once per main-loop pass. Priority: touch, then encoders, then the key matrix (one matrix byte per pass), then mic UP/DOWN auto-repeat. While a long-press decision is pending (0xAAFC.7) no new event is taken.

### Handler convention

A handler has no arguments. It returns a beep code for `sub_FFF05BD0`: 0 none, 1 key accepted, 2 error, 3 and 4 the "done" and "hold / closed" beeps. The index of a list row, softkey or keypad field is in 0xAAFB, and 0xAB08 = 0x30 tells the handler that the action came from the touch panel.

### Short and long press

Most keys do one thing on release and another when held. The handler does not wait: it registers two callbacks with `key_defer_short_long` (0xFFF1EC50) and returns.

| Argument | Meaning |
|---|---|
| R1 | function called when the key is released before the hold time |
| R2 | function called when the hold time is reached; 0 = never |
| R3 | hold time in 4 ms units: 0x7D = 0.5 s (keys), 200 = 0.8 s (touch), 0x25 = 0.15 s (large touch fields) |
| R4 | what `key_defer_cancel` does: 0 = drop, 1 = only swallow the key until release (not counted as pending), 2 = run the hold (or short) function at once |

`key_defer_service` (0xFFF1EBB1) checks the key each pass and runs the chosen callback; the callback's return value is again a beep code. The common pair `(action_none, 0, 0, 1)` means "ignore this key until it is released".

### Event numbers

The matrix is 10 bytes x 8 bits; index = byte x 8 + bit; table 0xFFF9B4D0 gives the event.

| Source byte | b0 | b1 | b2 | b3 | b4 | b5 | b6 | b7 |
|---|---|---|---|---|---|---|---|---|
| 0xB5B6 | - | - | - | - | - | 05 SPEECH/LOCK | 04 (no action, probably PWR) | 03 MPAD |
| 0xB5B7 | 0D P.AMP/ATT | 0C SPEED/PITCH | 0B NB | 0A MENU | 09 MIC/RF PWR | 08 TUNER | 07 RIT | 06 PBT CLEAR |
| 0xB5B8 | - | 13 AUTOTUNE/RX>CS | 12 QUICK | 11 SET | - | 10 DR | 0F NOTCH | 0E NR |
| 0xB5BA (controller mic) | - | - | 35 | 34 | 33 | 32 keypad 1-4 | 02 DOWN | 01 UP |
| 0xAB04 (Main Unit mic) | - | - | 3B | 3A | 39 | 38 keypad 1-4 | 37 DOWN | 36 UP |
| 0xAA3F-0xAA42 | remote mic keys, events 1A-2F and 01/02 (18 = unused code) ||||||||

Other events: 14/15 = M-CH knob up/down, 16/17 = BANK knob up/down, 1D = any remote-mic key while the mic is locked, 30 = touch press, 31 = touch repeat, 3C/3D = mic UP/DOWN repeat. Events 01-24 are mapped to actions by the word table at 0xFFF8AF8A (index = event); events 25-2E are the numeric keys of the remote mic and give action 3F with the digit in 0xAAFB.

### Main Unit microphone A/D levels (0x88064, 8-bit scale)

| Level | 0-1E | 27-4D | 67-80 | 90-A7 | AF-C3 | CA-DC | E6-FF |
|---|---|---|---|---|---|---|---|
| Key byte 0xAB04 | 80 UP | 40 DOWN | 20 | 10 | 08 | 04 | 00 none |

Values between the ranges are ignored, and two equal readings 20 ms apart are needed.

### Touch codes

The controller sends {page, key, extra}. The key number selects a layer (0 lower panel < 0x33, 1 page, 2 popup from 0x65, 3 window from 0x97; start values at 0xFFF9B54B), and page and layer select a row in the table at 0xFFF8C28E of {action, repeat allowed}. A touch is accepted only if its page number equals the page now displayed in that layer, so a late touch on a screen that has just changed is discarded. Repeat starts after 0.5 s and continues every 80 ms, or 8 ms for number spinners.

| Page | Actions of its touch fields |
|---|---|
| 1 main screen | 4C mode, 2C filter, 49/4A/4B MHz/kHz/Hz digits, 06 meter, 54 REC, 55 V/M |
| 2 DR screen | 01, 2C, 06, E6, E7 TO/FROM fields, E4, E5 TO/FROM selector, 54 |
| 3 frequency keypad | F0 x 11 digits and point, F1 CE, F4, F3, F2, ED return |
| 4 band keypad | 4F x 13 bands, 45 F-INP, ED return |
| 5 menu list | B8 x 4 rows, BB/BC page up/down, ED return, BA x 4 |
| lower panel | 50 = softkey 0-4, EC = panel body |

### Softkeys (action 50)

`softkey_row_get` turns the screen number into a row of 0xFFF8AFEA (5 entries of {action, repeat}). Rows change with the mode, scan type and memory page:

| Screen | F1 | F2 | F3 | F4 | F5 |
|---|---|---|---|---|---|
| 0 M-1 | 5D SCAN | 2E SPLIT | 2D A/B | 2F V/M | 40 MW |
| 1 M-2 SSB | 5A DUP | 56 AGC | 8D VOICE | 57 COMP | 58 TBW |
| 1 M-2 CW / RTTY | 5A DUP | 56 AGC | 60 KEYER / 75 DEC | - / 76 RTTY | 59 1/4 |
| 1 M-2 FM / DV | 5A DUP | 5B TONE / A7 DSQL | 8D VOICE | - / A8 CS | - / A9 CD |
| 2 M-3 | 5E MEMO | 5C SCOPE | 62 SWR | 96 DTMF (FM, DV) | 0B VOX / 0C BK-IN |
| 9 SCAN | 66 PROG or 67 MEMO | 68 F | 69 FINE / 6A SEL | 6B SPAN | 6D SET |
| 0A AGC | - | 9F FAST | 9F MID | 9F SLOW | A0 DEF |
| 0E voice TX | 91 T1 | 91 T2 | 91 T3 | 91 T4 | 93 LEVEL |
| 11 keyer send | 72 M1 | 72 M2 | 72 M3 | 72 M4 | 74 +1/-1 |
| 16 memory | 5F LIST | 86 SEL | 40 MW | 41 M-CL | 2F V/M |
| 22 D-1 | 5D SCAN | AD SKIP | 8D VOICE | A8 CS | A9 CD |
| 23 D-2 | 40 MW | A7 DSQL | - | 96 DTMF | 0B VOX |
| adjustment | 125 ID | 126 TX | 127 REF | 128 RX | 12D SET |

### Context remapping

`input_event_handler` keeps the action in 0x3418 and passes it through up to about 60 lists of {from, to} pairs (0xFFF8B49A-0xFFF8C28A). Each list belongs to one condition; 0xFFFE as "from" replaces every remaining action. This is where most "key does something else now" rules live:

| Condition | Effect |
|---|---|
| panel lock active | everything except SPEECH/LOCK, voice/keyer keys and remote-mic keys becomes 10 (locked notice) |
| remote-mic [F-1]/[F-2] | replaced by the function chosen in items 0xC2D8/0xC2D9 (table 0xFFF9B5ED) |
| screens above M-1..D-2 | MENU becomes EC = close panel |
| screen 3, 5 or 6 open | most keys only close it |
| full-page menu open (screen >= 0x25) | operating keys give an error beep (1) |
| DV mode | AUTOTUNE becomes AA RX>CS, TONE becomes A7 DSQL |
| DR mode | dial and bank events become E0-E3; bank key and TS are blocked |
| scanning | V/M, band, split, dial keys become F8 = stop scan |
| tuner tuning | most keys become F7 = stop tuning |
| keyer memory, voice memory or DTMF sending | the same key stops it (F6, 95, 9A) |
| transmitting | keys that would change frequency or mode give an error beep |
| filter bandwidth edit (0xD5A9.6) | every key not needed for the edit ends it (89) |
| D-STAR ticker visible | close and SET keys become B6 = remove the ticker first |
| popup or message window open | keys become 11C/11E = close it |
| screen 0x24 (memory pad write) | dial = B1/B2 channel, bank = B3/B4 |
| key of the page just open (NOTCH on NOTCH screen, ..) | EC = close |
| adjustment mode | separate small key set 123-12E |

### Action table (0xFFF7F208), all numbers hexadecimal

Handler addresses are given without the leading 0xFFF (1ED0E means 0xFFF1ED0E). Actions 00, 12, 13 and 50 have no handler of their own (nothing, remote-mic F-1/F-2, softkey). Names are those used in the documentation of the part that contains the handler.

| Action | Handler | Action | Handler | Action | Handler |
|---|---|---|---|---|---|
| 01 | 1ED0E action_error_swallow | 75 | 22FC6 rtty_decode_page_key | D3 | 1FF17 rec_mic_gain_up_key |
| 03 | 223EC mic_up_down_key | 76 | 23009 rtty_set_page_key | D4 | 1FF44 rec_mic_gain_down_key |
| 04 | 223EF | 77 | 23026 rtty_decode_set_page_key | D5 | 1FF70 rec_level_box_key |
| 05 | 1EEBE tuner_key | 78 | 23188 rtty_hold_key | D6 | 1FF73 rec_mic_gain_close_key |
| 06 | 1EE74 meter_key | 79 | 231CF rtty_clear_key | D7 | 1FF91 rx_history_row_key |
| 07 | 1ED86 nr_key | 7A | 22FEC rtty_threshold_page_key | D8 | 1FFCB rx_history_next_key |
| 08 | 21507 notch_key | 7B | 23068 rtty_key_page_key | D9 | 1FFF1 rx_history_prev_key |
| 09 | 1EFDD preamp_att_key | 7C | 230E3 rtty_wide_key | DA | 20017 rx_detail_area_key |
| 0A | 1EDFE nb_key | 7D | 23090 rtty_memory_page_key | DB | 2006D rx_detail_page_next_key |
| 0B | 1F125 vox_key | 7E | 23107 rtty_edit_page_key | DC | 20093 rx_detail_page_prev_key |
| 0C | 1F192 bkin_key | 7F | 23153 rtty_log_page_key | DD | 200B9 rpt_edit_cancel_key |
| 0D | 21333 pbt_clr_key | 80 | 23576 rtty_threshold_default_key | DE | 20101 ur_edit_cancel_key |
| 0E | 2168C rit_key | 81 | 0F1D8 rtty_memory_key_press | DF | 20142 gps_mem_edit_cancel_key |
| 0F | 21066 speech_lock_key | 82 | 0F289 rtty_memory_toggle | E0 | 20179 dr_dial_up |
| 10 | 21200 panel_locked_notice | 84 | 0F300 rtty_tx_abort_key | E1 | 2017C |
| 11 | 21170 mic_lock_key | 85 | 0F30B rtty_bank_key_press | E2 | 201D5 dr_bank_knob_up |
| 14 | 203EA dr_toggle_field_key | 86 | 23411 memory_select_mark_key | E3 | 201D8 |
| 15 | 2332F mic_scan_key | 87 | 4224B | E4 | 20231 dr_select_to |
| 16 | 2338B scan_menu_mic_select | 88 | 23770 bw_adjust_key | E5 | 2026D dr_select_from |
| 17 | 22E7F voice_tx_t1_mic_key | 89 | 23881 bw_adjust_refuse_key | E6 | 202A9 dr_to_field_touch |
| 18 | 211EB mic_locked_notice | 8A | 2381A filter_shape_key | E7 | 20337 dr_from_field_touch |
| 1A | 21EF5 vm_key_mic | 8B | 23913 swr_plot_key | E8 | 2040D manual_pos_edit_cancel_key |
| 2B | 21231 speech_key_no_lock | 8C | 2398F swr_set_key | E9 | 20451 gps_position_area_key |
| 2C | 20C04 filter_key | 8D | 22CAB voice_page_key | EA | 2048A gps_position_prev_page_key |
| 2D | 217A8 vfo_ab_key | 8E | 22D03 voice_send_page_key | EB | 2048D |
| 2E | 21865 split_key | 8F | 22D3E voice_rec_page_key | EC | 233E4 return_or_close_popup_key |
| 2F | 21EF0 vm_key_touch | 90 | 22D7A voice_set_page_key | ED | 233F7 return_touch_key |
| 30 | 21DD7 bank_key | 91 | 22E6C voice_tx_memory_key | EE | 223EC mic_up_down_key |
| 31 | 21F5D call_channel_key | 93 | 22EBA voice_tx_level_page_key | EF | 223EF |
| 32 | 2204E mic_gain_rf_power_key | 94 | 22ED6 voice_tx_level_default_key | F0 | 226FA finp_digit_key |
| 33 | 2206C key_speed_pitch_key | 95 | 22F08 voice_tx_stop_key | F1 | 22740 finp_ce_key |
| 34 | 21C64 memory_ch_knob_up | 96 | 22F2B dtmf_page_key | F2 | 22762 finp_enter_frequency |
| 35 | 21C67 | 97 | 22F48 dtmf_send_key | F3 | 2283B finp_enter_memory |
| 36 | 21D2D scan_knob_up | 98 | 22F69 dtmf_edit_page_key | F4 | 228EB finp_enter_split |
| 37 | 21D30 | 99 | 22F86 dtmf_set_page_key | F5 | 229E6 finp_reject |
| 38 | 21D5D bank_knob_up | 9A | 22FA3 dtmf_stop_key | F6 | 23553 keyer_stop_key |
| 39 | 21D65 bank_knob_down | 9B | 3CDAD | F7 | 1EFD2 tuner_stop_key |
| 3A | 208AD mic_mode_key | 9C | 3CDAA | F8 | 39EE5 |
| 3B | 21A61 mic_xfc_key | 9D | 3CDD6 | F9 | 4228C |
| 3C | 222C0 mic_band_430_key | 9E | 215E0 notch_width_key | FA | 422A2 |
| 3D | 222C4 mic_band_gene_key | 9F | 235A6 agc_select_key | FB | 422C0 |
| 3E | 222AA mic_band_digit_key | A0 | 235F7 agc_default_key | FC | 23B13 wx_channel_knob_up |
| 40 | 2207E memory_write_key | A1 | 23673 tone_edit_type_key | FD | 23B16 |
| 41 | 221A1 memory_clear_key | A2 | 23709 tone_default_key | FE | 23B50 wx_dr_key |
| 42 | 220DD memory_clear_mic_key | A3 | 236AF dtcs_polarity_key | FF | 23BB1 edit_return_key |
| 43 | 2234B memo_pad_key | A4 | 23791 bw_default_key | 100 | 23C03 edit_char_key |
| 44 | 22B9F menu_key | A5 | 05B47 key_cw_autotune | 101 | 23CAC edit_text_area_key |
| 45 | 22606 finp_open_key | A6 | 05B87 key_cancel_autotune | 102 | 23D4A edit_cursor_left_key |
| 46 | 22685 finp_cancel_key | A7 | 1F3A9 dsql_key | 103 | 23D77 edit_cursor_right_key |
| 47 | 226B7 finp_return_key | A8 | 1F43F cs_key | 104 | 23DA8 edit_delete_or_sign_key |
| 48 | 20AE5 ts_key | A9 | 1F45C cd_key | 105 | 23E4F edit_mode_key |
| 49 | 20A88 mhz_digits_touch | AA | 1F479 rxcs_key | 106 | 23F5B edit_enter_key |
| 4A | 20B0F khz_digits_touch | AB | 1F4C0 rxcs_key_close | 107 | 23F96 edit_return_touch |
| 4B | 20B71 hz_digits_touch | AC | 1F5EE rxcs_stop_key | 108 | 24012 edit_candidate_key |
| 4C | 2059A mode_grid_open_key | AD | 1F60A dr_skip_key | 109 | 24031 edit_candidate_page_up_key |
| 4D | 2066D mode_grid_button | AE | 1F667 csql_default_key | 10A | 2405D edit_candidate_page_down_key |
| 4E | 20979 data_mode_key | AF | 20A0A dr_key | 10B | 2409F edit_candidate_close_key |
| 4F | 2223F band_button | B0 | 1F69A dr_memory_write_key | 10C | 24104 edit_charset_key |
| 51 | 20E9A step_select_button | B1 | 1F7A5 mw_channel_up | 10D | 2417B edit_charset_close_key |
| 52 | 20EDA step_list_page1_key | B2 | 1F7A9 mw_channel_down | 10E | 2418E edit_rowcell_digit_key |
| 53 | 20F0B step_list_page2_key | B3 | 1F7F5 mw_bank_up | 10F | 241B6 edit_rowcell_cursor_place |
| 54 | 2201E record_stop_ask | B4 | 1F7F9 mw_bank_down | 110 | 241DB edit_rowcell_left_key |
| 55 | 21FF6 vm_key_immediate | B5 | 1F7FD close_screen_error | 111 | 241F5 edit_rowcell_right_key |
| 56 | 1F04E agc_key | B6 | 1F804 ticker_close_key | 112 | 2420F edit_rowcell_delete_key |
| 57 | 1F1F9 comp_key | B7 | 1F80B set_key | 113 | 2423E edit_rowcell_enter_key |
| 58 | 1F2A9 tx_bandwidth_key | B8 | 1F93E menu_list_row_key | 114 | 2427C edit_rowcell_close_key |
| 59 | 1F315 quarter_tuning_key | B9 | 1F9AE page_hold_key_b9 | 115 | 242D0 detail_view_prev_key |
| 5A | 21955 duplex_key | BA | 1F9CC memory_list_select_mark_key | 116 | 242F0 detail_view_next_key |
| 5B | 20DEC tone_key | BB | 1FA15 list_page_up_key | 117 | 24324 detail_view_close_key |
| 5C | 22BDD scope_page_key | BC | 1FA3D list_page_down_key | 118 | 239AC quick_key |
| 5D | 23272 scan_page_key | BD | 1FA83 list_arrow_disabled_key | 119 | 239E6 quick_menu_up_key |
| 5E | 23213 memo_page_key | BE | 1FA65 page_hold_key_be | 11A | 23A0C quick_menu_down_key |
| 5F | 23230 memory_list_key | BF | 1FA91 option_row_key | 11B | 23A32 quick_menu_row_key |
| 60 | 22C0B keyer_page_key | C0 | 1FB33 value_up_key | 11C | 23A8C quick_menu_close_key |
| 62 | 233C7 swr_page_key | C1 | 1FB53 value_down_key | 11D | 23A93 quick_menu_close_touch |
| 63 | 3AADC | C2 | 1FB73 value_field_key | 11E | 23AAD window_close_key |
| 64 | 3ABC5 | C3 | 1FBA0 item_set_key | 11F | 23B01 window_button1_key |
| 65 | 3AB5C | C4 | 1FBD2 symbol_edit_cancel_key | 120 | 23B05 window_button2_key |
| 66 | 23307 program_scan_key | C5 | 1FBF0 symbol_edit_return_key | 121 | 23B09 window_button3_key |
| 67 | 2331B memory_scan_key | C6 | 1FC19 edit_field_key | 122 | 23B0D window_return_key |
| 68 | 39D11 | C7 | 1FC46 item_area_hold_key | 123 | 0D661 clone_key_handler |
| 69 | 39DF8 | C8 | 1FC64 player_prev_file_key | 124 | 24337 touch_calibration_cancel |
| 6A | 39E20 | C9 | 1FC8A player_rewind_key | 125 | 0352E adj_key_open_subpage |
| 6B | 39E5C | CA | 1FCB0 player_play_pause_key | 126 | 035C6 adj_key_group_tx |
| 6C | 39D98 | CB | 1FD08 player_forward_key | 127 | 035FA adj_key_group_misc |
| 6D | 233AA scan_set_key | CC | 1FD2E player_next_file_key | 128 | 03592 adj_key_group_rx |
| 6E | 22C37 keyer_send_page_key | CD | 1FD54 rec_title_hold_key | 129 | 0362E adj_key_step_item |
| 6F | 22C54 keyer_edit_page_key | CE | 1FD72 rec_start_key | 12A | 03660 adj_item_next |
| 70 | 22C71 keyer_001_page_key | CF | 1FDF3 rec_play_key | 12B | 03664 adj_item_prev |
| 71 | 22C8E keyer_set_page_key | D0 | 1FE8E rec_stop_key | 12C | 03668 adj_key_back |
| 72 | 23499 keyer_send_memory_key | D1 | 1FEA8 rec_return_key | 12D | 03691 adj_key_start |
| 74 | 2351D keyer_count_down_key | D2 | 1FEC2 rec_mic_gain_panel_key | 12E | 03742 adj_key_restart_radio |

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| 0x3418 | current action | `sub_FFF1E125` |
| 0xAB07 / 0xAB08 | matrix index of the key (0xFF = touch) / event | `sub_FFF1DFA9` |
| 0xAAFB | row, field or digit index for the handler | `sub_FFF1DA7C` |
| 0xAAFC | b7 long-press pending, b6 repeat event, b5 mic repeat running, b4 repeat allowed, b3 touched, b2 ignore until release, b1 wait for mic UP/DOWN release | several |
| 0xB1DE-0xB1E2, 0xAB05, 0xAB11-0xAB14 | previous matrix bytes | `sub_FFF1DF82` |
| 0xAB0B-0xAB0D | touch echo sent to the display for highlighting | `sub_FFF1D8B4` |
| 0x65C-0x66A | pending press: key, time, short function 0x660, hold function 0x664, flags | `sub_FFF1EC50` |
| 0xDA2D / 0xDA2E | hold timer / mic repeat timer (4 ms) | `isr_vec_111` |
| 0xDA22 | touch repeat timer (2 ms) | `sub_FFF1D8CA` |
| 0x341E, 0x3420, 0x3422 | menu item, selected row, first visible row | `sub_FFF1F914` |
| 0xC0CF | b0 NR, b1 NB, b2 mic lock, b3 panel/dial lock, b5 1/4 tuning | handlers |
| 0xC0D0 | b7 VOX, b6 COMP, b5 twin peak filter, b4 VSC | handlers |
| 0xC0D5, 0xC0D6/0xC0D7 | BK-IN 0 off, 1 semi, 2 full; TX bandwidth without/with COMP | handlers |
| 0xD5FF, 0xD600 | AGC 0-2; b7-6 preamp 0-2, b5 attenuator | handlers |
| 0xD7C5 | RX>CS key: b7 active, b6 not yet long | `sub_FFF1F4C7` |
| 0x86A, 0x86B | memory channel 1-109 and bank 0-4 for memory write in DR mode | `sub_FFF1F761` |

## Interfaces

- `sub_FFF3C0ED(screen)` opens a screen, `sub_FFF3BF6F` closes it, `sub_FFF1F84C` (chunk) opens the option window of a list row, `sub_FFF05BD0(code)` beeps, `sub_FFF24EDF(type, time)` shows an overlay.
- `sub_FFF2103B` tells whether the panel lock must block keys; `sub_FFF24386` cancels auto power-off and notices on any key.
- CI-V command handlers call the same setters (for example VOX 0xFFF1F0FD for `16 46`, VSC 0xFFF1F374 for `16 4C`).
- The generic list keys call the menu engine at 0xFFF2C0D2-0xFFF2CDF0.

## Open questions

- Event 04 has no action except "locked notice/none"; it is taken as the power key because three service combinations need it at power-on.
- Resolved: decoded from `0xFFF7D33C` (`0xFFF05C3A`, 2 ms tick `0xDA16`): beep 1 = 1000 Hz 36 ms (`a0 48`), beep 2 = 500 Hz 100 ms (`80 c8`, error), beep 3 = double 1000 Hz 36 ms / 60 ms off / 36 ms (`a0 48 00 78 a0 48`, "pi-pi"), beep 4 = 1000 Hz 100 ms (`a0 c8`, long confirm).
- `sub_FFF24565` always returns 0, so the "refuse" branches of the hold functions for NR, NB, VOX and BK-IN are dead code.

## Functions

- **`0xFFF1D6DD`** `current_mode_group` (`sub_FFF1D6DD`) — Returns the mode group (0 SSB, 1 CW, 2 RTTY, 3 AM, 4 FM, 5 DV, 6 WFM) of the selected VFO record; 0 on a blank channel. [high]
- **`0xFFF1D708`** `current_filter_group` (`sub_FFF1D708`) — Returns the filter group (0 SSB, 1 SSB-D, 2 CW, 3 RTTY, 4 AM, 5 FM, 6 DV, 7 WFM) of the selected VFO record, including the data-mode bit; 0 on a blank channel. [high]
- **`0xFFF1D739`** `softkey_row_get` (`sub_FFF1D739`) — Returns the softkey row number for the current screen: base from 0xFFF9B520, plus an offset by filter group on M-2/M-3 and variants for scan type, tone scan, RTTY decode page 2 and RTTY memory page 2; rows 0x37-0x3B in adjustment mode. [high]
- **`0xFFF1D825`** `action_dispatch` (`sub_FFF1D825`) — Looks up action R1 in the 280-entry table 0xFFF7F208 {action, handler} and jumps to the handler; unknown actions use `action_none`. The handler's return value (beep code) is passed back. The tail 0xFFF1D84D is the shared "apply remap list" routine. [high]
- **`0xFFF1D874`** `touch_echo_clear` (`sub_FFF1D874`) — Clears the touched-field echo 0xAB0B-0xAB0D, so no field is highlighted. [high]
- **`0xFFF1D881`** `touch_ignore_until_release` (`sub_FFF1D881`) — Clears the echo and sets 0xAAFC.2, which discards the present touch until the finger is lifted. [high]
- **`0xFFF1D88D`** `touch_layer_of_key` (`sub_FFF1D88D`) — Returns the display layer of touch key R1: 0 lower panel, 1 page, 2 popup, 3 window, or -1 for 0xFF. [high]
- **`0xFFF1D8B4`** `touch_echo_ptr` (`sub_FFF1D8B4`) — Returns the address of the touch echo 0xAB0B for the display renderer. [high]
- **`0xFFF1D8BB`** `is_touch_press_event` (`sub_FFF1D8BB`) — Returns 1 if the current event is a new touch (0x30). [high]
- **`0xFFF1D8CA`** `touch_state_machine` (`sub_FFF1D8CA`) — Compares the touch report 0xB5BC-0xB5BE with the previous one and sets event 0x30 (press), 0x31 (repeat) or none. Rejects touches for a page or popup that is no longer shown and slides from one field to another. Repeat times 500, 80 and 8 ms. Returns 1 while a valid touch is held. [high]
- **`0xFFF1DA7C`** `touch_to_action` (`sub_FFF1DA7C`) — Converts the touch report to an action number through the page and layer tables, resolves softkeys (action 0x50) and stores the field index in 0xAAFB (row, digit, list line, or up/down pair number). R1 is the event, and repeats are only accepted for fields marked as repeating. [high]
- **`0xFFF1DC87`** `mic_key_init` (`sub_FFF1DC87`) — Clears the last A/D class and the key byte 0xAB04 of the Main Unit microphone. [high]
- **`0xFFF1DC9A`** `mic_key_adc_decode` (`sub_FFF1DC9A`) — Every 20 ms converts the microphone key voltage (A/D 0x88064) to one of six keys with guard bands and stores a stable result in 0xAB04. [high]
- **`0xFFF1DD54`** `encoder_sync` (`sub_FFF1DD54`) — Copies both encoder counters to their "last seen" bytes so that earlier movement is ignored. [high]
- **`0xFFF1DD75`** `encoder_events` (`sub_FFF1DD75`) — Returns event 0x14/0x15 for movement of the M-CH (inner) knob or 0x16/0x17 for the BANK (outer) knob, 0 if none. In adjustment mode the first encoder steps the adjustment item directly. [high]
- **`0xFFF1DE03`** `plug_detect_update` (`sub_FFF1DE03`) — Copies the speaker/phones plug inputs of the Main Unit (0xD961.0) and the controller (0xB5B9.0) into 0xD5AC.7 and .5 and requests a hardware refresh on a change. [high]
- **`0xFFF1DE4F`** `input_init` (`sub_FFF1DE4F`) — Presets the "previous" bytes of the panel keys (0xB5B6-0xB5B8, from 0xFFF9B554) and of the remote mic to pressed, so those keys held during start-up give no event; the bytes of the controller and Main Unit microphones start as released. Also initialises touch, encoder and plug state. [high]
- **`0xFFF1DECF`** `input_task` (`sub_FFF1DECF`) — Main-loop entry of the input subsystem: collects one event by priority, runs the event handler, services the pending long press, and requests a redraw when the touch highlight changes. Nothing is dispatched while `sub_FFF05D26` reports a beep/speech lock-out. [high]
- **`0xFFF1DF5B`** `key_byte_ptr` (`sub_FFF1DF5B`) — Returns the address of present matrix byte R1: 0-4 = 0xB5B6-0xB5BA, 5 = 0xAB04, 6-9 = 0xAA3F-0xAA42. [high]
- **`0xFFF1DF82`** `key_prev_byte_ptr` (`sub_FFF1DF82`) — Returns the address of the previous value of matrix byte R1: 0xB1DE-0xB1E2, 0xAB05, 0xAB11-0xAB14. [high]
- **`0xFFF1DFA9`** `key_matrix_scan` (`sub_FFF1DFA9`) — Checks one of the ten matrix bytes per call. For a new press it stores the matrix index in 0xAB07 and the event in 0xAB08 and returns the event. Mic UP/DOWN are masked when they act as keyer paddles (0xC403), and remote-mic keys become event 0x1D while the mic lock is on, except the lock key itself. [high]
- **`0xFFF1E050`** `mic_updown_repeat` (`sub_FFF1E050`) — Auto-repeat for UP/DOWN of all microphones: when exactly one of them is held it returns 0x3C (UP) or 0x3D (DOWN) after 0.5 s and then at intervals of 0xAB09 x 4 ms, which the MIC Up/Down Speed item sets. [high]
- **`0xFFF1E125`** `input_event_handler` (`sub_FFF1E125`) — Translates event 0xAB08 to an action, stops remote XFC and speech where needed, handles the external keypad items 0xC310-0xC312 (voice, keyer or RTTY memory 1-4, chosen by the transmit mode; RTTY only on screens 0x12-0x14), applies all context remap lists, records the touch echo, dispatches the action and sounds the returned beep. [high]
- **`0xFFF1EBB1`** `key_defer_service` (`sub_FFF1EBB1`) — Runs the pending long press: when the key is up it calls the short function, when the hold time has passed it calls the hold function, then beeps with the returned code. [high]
- **`0xFFF1EC0A`** `is_key_still_down` (`sub_FFF1EC0A`) — Returns 1 while matrix key R1 is held, or for R1 = 0xFF while the screen is touched. [high]
- **`0xFFF1EC50`** `key_defer_short_long` (`sub_FFF1EC50`) — Registers what the key just pressed will do: R1 = function on short press, R2 = function on hold (0 = none), R3 = hold time in 4 ms units, R4 = behaviour on cancel (see table above). Stores the key index, sets the pending flag and restarts the hold timer. It returns at once; the callbacks run later from `key_defer_service`. [high]
- **`0xFFF1EC80`** `key_defer_cancel` (`sub_FFF1EC80`) — Cancels the pending press when something else happens (PTT, dial, screen change). With R1 = 0 an entry that has 0x668 set (only the VOX and BK-IN softkeys do this) stays pending and only its hold function is blocked. In all other cases mode 0 is dropped, mode 2 runs the hold (or short) function immediately, and mode 1 (swallow) is dropped only for R1 = 2. [high]
- **`0xFFF1ECF1`** `is_key_defer_pending` (`sub_FFF1ECF1`) — Returns 1 while a real long-press decision is pending; "swallow" entries (mode 1) do not count. [high]
- **`0xFFF1ED0B`** `action_none` (`sub_FFF1ED0B`) — Does nothing and returns 0 (no beep); default handler and universal empty callback. [high]
- **`0xFFF1ED0E`** `action_error_swallow` (`sub_FFF1ED0E`) — Action 1: error beep; a touch is ignored until release. Target of most "not allowed now" remaps. [high]
- **`0xFFF1ED2D`** `action_empty_return` (`sub_FFF1ED2D`) — Single return instruction, not referenced by the action table. [high]
- **`0xFFF1ED2E`** `nr_set` (`sub_FFF1ED2E`) — Switches noise reduction on or off (R1): 0xC0CF.0, or 0xD0F6 in DR mode, and updates DSP and display. [high]
- **`0xFFF1ED5E`** `nr_get` (`sub_FFF1ED5E`) — Returns the noise reduction state for the present context (normal or DR mode). [high]
- **`0xFFF1ED86`** `nr_key` (`sub_FFF1ED86`) — Action 7, NR key: short = toggle, 0.5 s hold = NR level screen; error on a blank channel. [high]
- **`0xFFF1EDB0`** `nr_key_short` (`sub_FFF1EDB0`) — Short press of NR: inverts the noise reduction state of the present context with `nr_set`; no second beep. [high]
- **`0xFFF1EDBE`** `nr_key_hold` (`sub_FFF1EDBE`) — Opens the NR level screen 0x1D, or 0x1E in DR mode. [high]
- **`0xFFF1EDE8`** `nb_set` (`sub_FFF1EDE8`) — Switches the noise blanker 0xC0CF.1 on or off and updates DSP and display. [high]
- **`0xFFF1EDFE`** `nb_key` (`sub_FFF1EDFE`) — Action 0xA, NB key: short = toggle, hold = settings. Refused in FM, DV, WFM, DR mode and on a blank channel. [high]
- **`0xFFF1EE4A`** `nb_key_short` (`sub_FFF1EE4A`) — Toggles the noise blanker. [high]
- **`0xFFF1EE5B`** `nb_key_hold` (`sub_FFF1EE5B`) — Opens the NB level/depth/width screen 0x1C. [high]
- **`0xFFF1EE74`** `meter_key` (`sub_FFF1EE74`) — Action 6, meter touch or key: short = next TX meter, hold (0.8 s touch, 0.5 s key) = multi-function meter. [high]
- **`0xFFF1EE9A`** `meter_key_short` (`sub_FFF1EE9A`) — Steps the TX meter type 0xC2B0 through 0-3 (Po, SWR, ALC, COMP) with `sub_FFF359A8`. [high]
- **`0xFFF1EEB5`** `meter_key_hold` (`sub_FFF1EEB5`) — Opens the multi-function meter, screen 8. [high]
- **`0xFFF1EEBE`** `tuner_key` (`sub_FFF1EEBE`) — Action 5, TUNER key. Error if no tuner is usable on this band (`sub_FFF425CF`); otherwise continues with the external-controller type (AT-type on the tuner line, `sub_FFF425F8`) or the internal-control type. [high]
- **`0xFFF1EEDF`** `tuner_key_type_a` (`sub_FFF1EEDF`) — For the first tuner type (0xDA93.7): if it is on and idle, short = through, hold = tune; if it is off or failed, starts tuning immediately. [med]
- **`0xFFF1EF17`** `tuner_type_a_bypass` (`sub_FFF1EF17`) — Switches the first tuner type to "through" with `sub_FFF426FB`. [med]
- **`0xFFF1EF1E`** `tuner_type_a_tune` (`sub_FFF1EF1E`) — Starts a tuning cycle (`sub_FFF426A9`) unless transmission is not permitted or DV transmission is running; returns 2 then. [med]
- **`0xFFF1EF3F`** `tuner_key_type_b` (`sub_FFF1EF3F`) — For the second tuner type: switches the tuner on at once if it was off, or arms short = off; hold = tune. Refused in emergency mode without tuner. [med]
- **`0xFFF1EFA8`** `tuner_type_b_off` (`sub_FFF1EFA8`) — Short press: switches the second tuner type off (`sub_FFF05085(0)`). [high]
- **`0xFFF1EFB1`** `tuner_type_b_tune` (`sub_FFF1EFB1`) — Hold: starts manual tuning with `sub_FFF42629` unless TX is not permitted or DV is transmitting. [high]
- **`0xFFF1EFD2`** `tuner_stop_key` (`sub_FFF1EFD2`) — Action 0xF7: aborts a running tuning cycle for both tuner types. [high]
- **`0xFFF1EFDD`** `preamp_att_key` (`sub_FFF1EFDD`) — Action 9, P.AMP/ATT key. With the attenuator on it switches it off at once; otherwise short = next preamp, hold = attenuator on. Refused where `sub_FFF3F6A2` says there is no front-end choice. [high]
- **`0xFFF1F00D`** `preamp_key_short` (`sub_FFF1F00D`) — Steps the preamp off - P.AMP1 - P.AMP2 below 74.8 MHz, off - on above. [high]
- **`0xFFF1F036`** `attenuator_toggle` (`sub_FFF1F036`) — Toggles the attenuator bit 0xD600.5 through `sub_FFF366E3`. [high]
- **`0xFFF1F04E`** `agc_key` (`sub_FFF1F04E`) — Action 0x56, AGC softkey: short = next time constant, hold = AGC screen; error when the receive state is invalid. [high]
- **`0xFFF1F09B`** `agc_key_short` (`sub_FFF1F09B`) — Steps AGC FAST - MID - SLOW, except in FM, DV and WFM where it is fixed. [high]
- **`0xFFF1F0CD`** `agc_key_hold` (`sub_FFF1F0CD`) — Opens the AGC screen 0x0A, or closes it if already open. [high]
- **`0xFFF1F0E6`** `agc_set` (`sub_FFF1F0E6`) — Stores AGC selection R1 (0-2) in 0xD5FF, saves it for the mode and updates DSP and display. [high]
- **`0xFFF1F0FD`** `vox_set` (`sub_FFF1F0FD`) — Switches VOX (0xC0D0.7) on or off and updates DSP and display. [high]
- **`0xFFF1F114`** `bkin_set` (`sub_FFF1F114`) — Stores the break-in mode R1 (0 off, 1 semi, 2 full) in 0xC0D5 and requests a redraw. [high]
- **`0xFFF1F125`** `vox_key` (`sub_FFF1F125`) — Action 0xB, VOX softkey: short = toggle, 0.8 s hold = VOX settings; refused when the receive state is invalid. [high]
- **`0xFFF1F161`** `vox_key_short` (`sub_FFF1F161`) — Short press of the VOX softkey: inverts 0xC0D0.7 with `vox_set`; no second beep. [high]
- **`0xFFF1F179`** `vox_key_hold` (`sub_FFF1F179`) — Opens the VOX gain/anti-VOX/delay screen 0x1A. [high]
- **`0xFFF1F192`** `bkin_key` (`sub_FFF1F192`) — Action 0xC, BK-IN softkey: short = next mode, 0.8 s hold = delay screen. [high]
- **`0xFFF1F1B1`** `bkin_key_short` (`sub_FFF1F1B1`) — Steps break-in off - semi - full. [high]
- **`0xFFF1F1C9`** `bkin_key_hold` (`sub_FFF1F1C9`) — Opens the break-in delay screen 0x1B. [high]
- **`0xFFF1F1E2`** `comp_set` (`sub_FFF1F1E2`) — Switches the speech compressor (0xC0D0.6) on or off and updates DSP and display. [high]
- **`0xFFF1F1F9`** `comp_key` (`sub_FFF1F1F9`) — Action 0x57, COMP softkey, only for SSB without data mode: short = toggle, hold = compression level. [high]
- **`0xFFF1F256`** `comp_key_short` (`sub_FFF1F256`) — Short press of the COMP softkey: inverts 0xC0D0.6 with `comp_set`; no second beep. [high]
- **`0xFFF1F26E`** `comp_key_hold` (`sub_FFF1F26E`) — Opens the COMP level screen 0x15, or closes it if open. [high]
- **`0xFFF1F289`** `tx_bandwidth_set` (`sub_FFF1F289`) — Stores the SSB transmit bandwidth R1 (0 wide, 1 mid, 2 narrow) separately for compressor off (0xC0D6) and on (0xC0D7). [high]
- **`0xFFF1F2A9`** `tx_bandwidth_key` (`sub_FFF1F2A9`) — Action 0x58, TBW softkey in SSB: short press shows the present setting for 1 s, hold changes it. [high]
- **`0xFFF1F2E7`** `tx_bandwidth_key_hold` (`sub_FFF1F2E7`) — Steps wide - mid - narrow and shows the result in overlay 3 for 0.7 s. [high]
- **`0xFFF1F315`** `quarter_tuning_key` (`sub_FFF1F315`) — Action 0x59, 1/4 softkey: toggles the 1/4 tuning function 0xC0CF.5. [high]
- **`0xFFF1F33F`** `vsc_is_available` (`sub_FFF1F33F`) — Returns 1 if voice squelch control may be used: valid receive state, no data mode, and mode SSB, AM, FM or WFM (table 0xFFF9B55D). [high]
- **`0xFFF1F374`** `vsc_set` (`sub_FFF1F374`) — Switches voice squelch control (0xC0D0.4) on or off; used by the QUICK menu and CI-V `16 4C`. [high]
- **`0xFFF1F38B`** `vsc_get` (`sub_FFF1F38B`) — Returns the voice squelch control state, always 0 in weather-channel mode. [high]
- **`0xFFF1F3A9`** `dsql_key` (`sub_FFF1F3A9`) — Action 0xA7, DSQL softkey in DV mode: short = next digital squelch type, hold = CSQL code screen. [high]
- **`0xFFF1F3DE`** `dsql_key_short` (`sub_FFF1F3DE`) — In receive, steps the digital squelch field (0xD5C6 bits 4-3) off - DSQL - CSQL and writes it back to the VFO. [high]
- **`0xFFF1F426`** `dsql_key_hold` (`sub_FFF1F426`) — Opens the digital code squelch screen 0x0C, or closes it if open. [high]
- **`0xFFF1F43F`** `cs_key` (`sub_FFF1F43F`) — Action 0xA8, CS softkey: opens the call sign screen after 0.15 s or on release. [high]
- **`0xFFF1F452`** `cs_key_open` (`sub_FFF1F452`) — Opens screen 0x83 (call sign selection for transmission). [high]
- **`0xFFF1F45C`** `cd_key` (`sub_FFF1F45C`) — Action 0xA9, CD softkey: opens the received-call record after 0.15 s or on release. [high]
- **`0xFFF1F46F`** `cd_key_open` (`sub_FFF1F46F`) — Opens screen 0x8B, the received call list. [high]
- **`0xFFF1F479`** `rxcs_key` (`sub_FFF1F479`) — Action 0xAA, RX>CS key: if a received call is available and the set is not transmitting, opens the selection screen 0x8D and starts the 1 s hold measurement (0xD7C5 = b7+b6). [high]
- **`0xFFF1F4C0`** `rxcs_key_close` (`sub_FFF1F4C0`) — Action 0xAB: closes the RX>CS screen when the key is pressed again. [high]
- **`0xFFF1F4C7`** `rxcs_key_service` (`sub_FFF1F4C7`) — Main-loop step while RX>CS is active. Holding the key (or a remote-mic function key set to it) for 1 s copies the last received call sign to the transmit call sign, announces it and closes the screen. If the key is released after a selection was made with the dial, the selected call is copied instead. Transmission cancels it. [med]
- **`0xFFF1F5D7`** `rxcs_key_cancel` (`sub_FFF1F5D7`) — Ends the RX>CS state without copying anything. [high]
- **`0xFFF1F5EE`** `rxcs_stop_key` (`sub_FFF1F5EE`) — Action 0xAC: leaves a running RX>CS mode in DR (`rx_select_close_8d` `sub_FFF56FA5` closes screen 0x8D, `rx_to_cs_dr_cancel` `sub_FFF56CD2` cancels the overlay and reloads DR call signs, `M13_rx_to_call_sign.md`); error beep while transmitting. [high]
- **`0xFFF1F60A`** `dr_skip_key` (`sub_FFF1F60A`) — Action 0xAD, SKIP softkey on D-1: toggles the scan-skip mark of the selected repeater (number 0xD061), if no scan runs and a list entry is selected. [high]
- **`0xFFF1F667`** `csql_default_key` (`sub_FFF1F667`) — Action 0xAE, DEF softkey of the CSQL screen: acts after a 0.8 s hold. [high]
- **`0xFFF1F67E`** `csql_default_hold` (`sub_FFF1F67E`) — Sets the digital code 0xD5CF to 00 and stores it in the VFO. [high]
- **`0xFFF1F69A`** `dr_memory_write_key` (`sub_FFF1F69A`) — Action 0xB0, MW in DR mode: the first press opens the memory-write screen 0x24; on that screen a hold (0.5/0.8 s) writes the DR settings to the shown channel. [high]
- **`0xFFF1F72D`** `dr_memory_write_open` (`sub_FFF1F72D`) — Opens the memory-write screen 0x24. [high]
- **`0xFFF1F737`** `dr_memory_write_hold` (`sub_FFF1F737`) — Writes the current state to channel 0x86A of bank 0x86B with `sub_FFF2A711`, updates the list position and closes the screen. [high]
- **`0xFFF1F761`** `mw_channel_step` (`sub_FFF1F761`) — Steps channel 0x86A within 1-109 (100-105 scan edges, 106-109 call channels) in direction R1 and loads its preview if it is not blank. [high]
- **`0xFFF1F7A5`** `mw_channel_up` (`sub_FFF1F7A5`) — Action 0xB1: next channel on the memory-write screen. [high]
- **`0xFFF1F7A9`** `mw_channel_down` (`sub_FFF1F7A9`) — Action 0xB2: previous channel on the memory-write screen. [high]
- **`0xFFF1F7F5`** `mw_bank_up` (`sub_FFF1F7F5`) — Action 0xB3: next memory bank A-E (0x86B, wraps) through the shared chunk 0xFFF1F7AD, then refreshes the preview. [high]
- **`0xFFF1F7F9`** `mw_bank_down` (`sub_FFF1F7F9`) — Action 0xB4: previous memory bank on the memory-write screen. [high]
- **`0xFFF1F7FD`** `close_screen_error` (`sub_FFF1F7FD`) — Action 0xB5: closes the current screen with an error beep; used for all other keys on the memory-write screen. [high]
- **`0xFFF1F804`** `ticker_close_key` (`sub_FFF1F804`) — Action 0xB6: removes the scrolling D-STAR ticker with `sub_FFF11A3B`; close and SET keys are remapped to it while a ticker is visible. [high]
- **`0xFFF1F80B`** `set_key` (`sub_FFF1F80B`) — Action 0xB7, SET key: opens the Set menu (screen 0x25) from an operating screen, or leaves the menu completely. [high]
- **`0xFFF1F829`** `list_row_has_quick_menu` (`sub_FFF1F829`) — Tests whether list row R1 has a quick menu: sets the cursor 0x3420 to R1 for the test (R1 = 0xFFFF keeps it), returns the 0/1 result of `quick_menu_available` (0xFFF37277) and restores the cursor. Draws nothing. [high]
- **`0xFFF1F914`** `list_row_defer` (`sub_FFF1F914`) — Registers R1 as short and R2 as 0.8 s hold function for list row R3 (0xFFFF = row under the cursor). The hold function is left out if the row has no quick menu (`sub_FFF1F829` = 0). Returns 1 if the hold was registered, else 0. [high]
- **`0xFFF1F93E`** `menu_list_row_key` (`sub_FFF1F93E`) — Action 0xB8, touch on a menu row: if the row exists, short = select/enter, 0.8 s hold = open the option window for the item. Rows that are not selectable react only to the hold. [high]
- **`0xFFF1F998`** `menu_list_row_short` (`sub_FFF1F998`) — Enters the touched menu row with `sub_FFF2C161(0xAAFB)`. [high]
- **`0xFFF1F9A7`** `menu_list_row_hold` (`sub_FFF1F9A7`) — Hold on a menu row: moves the cursor to the touched row and opens the option window (Default, Edit, Delete, ..) for it. Body is the shared chunk 0xFFF1F84C: build the option list with `sub_FFF37194`, open it with `sub_FFF372A8`, return 4 on success, 2 if there are no options. [high]
- **`0xFFF1F9AE`** `page_hold_key_b9` (`sub_FFF1F9AE`) — Action 0xB9: touch field that only reacts to a 0.8 s hold. [high]
- **`0xFFF1F9C5`** `page_hold_b9` (`sub_FFF1F9C5`) — Hold function of action 0xB9; opens the option window of the page (chunk 0xFFF1F84C). [med]
- **`0xFFF1F9CC`** `memory_list_select_mark_key` (`sub_FFF1F9CC`) — Action 0xBA, SEL field of a row in the memory list (screen 0x29): changes the select-scan mark of that channel with `sub_FFF2CDF0`; error beep for blank channels or other lists. [high]
- **`0xFFF1FA15`** `list_page_up_key` (`sub_FFF1FA15`) — Action 0xBB: moves a list one page back (direction 0) through `sub_FFF2C025`; silent on repeat, error beep at the end. [high]
- **`0xFFF1FA3D`** `list_page_down_key` (`sub_FFF1FA3D`) — Action 0xBC: moves a list one page on (direction 1); same beep rules as the up key. [high]
- **`0xFFF1FA65`** `page_hold_key_be` (`sub_FFF1FA65`) — Action 0xBE: another page field that acts only after 0.8 s. [high]
- **`0xFFF1FA7C`** `page_hold_be` (`sub_FFF1FA7C`) — Hold function of action 0xBE; option window of the page. [med]
- **`0xFFF1FA83`** `list_arrow_disabled_key` (`sub_FFF1FA83`) — Action 0xBD: arrow field without function; error beep on the first touch, silent on repeats. [high]
- **`0xFFF1FA91`** `option_row_key` (`sub_FFF1FA91`) — Action 0xBF, touch on an option of a set-mode item: short = choose it, hold = "Default" option window. For items 0xA8-0xAB (GPS symbols) it first updates the preview, and for items that cannot be changed now only the hold works. [high]
- **`0xFFF1FB1D`** `option_row_short` (`sub_FFF1FB1D`) — Selects option 0xAAFB with `sub_FFF2C291`. [high]
- **`0xFFF1FB2C`** `option_row_hold` (`sub_FFF1FB2C`) — Opens the option window for an option row, chunk 0xFFF1F84C with second argument 1. [med]
- **`0xFFF1FB33`** `value_up_key` (`sub_FFF1FB33`) — Action 0xC0, "+" of a number page: selects the field 0xAAFB and steps it up; beeps only on the first touch. [high]
- **`0xFFF1FB53`** `value_down_key` (`sub_FFF1FB53`) — Action 0xC1, "-" of a number page: selects the field and steps it down. [high]
- **`0xFFF1FB73`** `value_field_key` (`sub_FFF1FB73`) — Action 0xC2, touch on a number field: short = select it, hold = option window. [high]
- **`0xFFF1FB8A`** `value_field_short` (`sub_FFF1FB8A`) — Makes field 0xAAFB the active one (`sub_FFF2C3FB`). [high]
- **`0xFFF1FB99`** `value_field_hold` (`sub_FFF1FB99`) — Opens the option window for a number field (chunk 0xFFF1F84C with 0, 0). [med]
- **`0xFFF1FBA0`** `item_set_key` (`sub_FFF1FBA0`) — Action 0xC3, on-screen SET key of the date, time and GPS-A symbol pages (accepted by `sub_FFF2C42E`): beep 3 and commit after 0.15 s or on release. [high]
- **`0xFFF1FBCB`** `item_set_commit` (`sub_FFF1FBCB`) — Callback of action 0xC3; `sub_FFF2C44B` writes the clock, or stores the symbol and goes back to the symbol list. [high]
- **`0xFFF1FBD2`** `symbol_edit_cancel_key` (`sub_FFF1FBD2`) — Action 0xC4: on the GPS-A symbol character editor (screens accepted by `sub_FFF3BDDB`) a close command returns to the symbol options with `sub_FFF2CA1E`, always with beep 4. [high]
- **`0xFFF1FBF0`** `symbol_edit_return_key` (`sub_FFF1FBF0`) — Action 0xC5: return field of the GPS-A symbol character editor; acts after 0.15 s or on release. [high]
- **`0xFFF1FC03`** `symbol_edit_return` (`sub_FFF1FC03`) — Callback of action 0xC5; leaves the character editor if it is still open. [high]
- **`0xFFF1FC19`** `edit_field_key` (`sub_FFF1FC19`) — Action 0xC6: touch on one field of a page with several fields (menu items 0x26 and 0x9E); short = make it the active field, 0.8 s hold = option window. [high]
- **`0xFFF1FC30`** `edit_field_short` (`sub_FFF1FC30`) — Selects the field given by 0xAAFB through the field maps used by `sub_FFF2C813`. [high]
- **`0xFFF1FC3F`** `edit_field_hold` (`sub_FFF1FC3F`) — Option window for a multi-field page: chunk 0xFFF1F84C with second argument 2, which leaves the list cursor alone. [high]
- **`0xFFF1FC46`** `item_area_hold_key` (`sub_FFF1FC46`) — Action 0xC7: background of an item page; only the hold function is used. [high]
- **`0xFFF1FC5D`** `item_area_hold` (`sub_FFF1FC5D`) — Hold function of action 0xC7; opens the option window of the item. [med]
