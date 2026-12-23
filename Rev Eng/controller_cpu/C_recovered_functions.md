# Recovered controller functions

29 routines that IDA had merged into a neighbouring function, so they were missing from `decompiled/controller_cpu`. They were found through
handler tables, the vector table and calls to addresses without a function record. They are listed in `Rev Eng/extra_functions.json`, and their C (from Ghidra) is in `Rev Eng/pseudocode/controller_cpu`.

## How it works
Twenty are full-screen page painters called by `render_frame` through the page table at 0x08040738 (page id -> handler). A painter only turns bytes of
the 952-byte display map into pixels; the Main CPU chooses the page and fills the map. `A_screens.md` has the page table with the fields each page reads.
The rest are one panel, one window, one overlay, one interrupt handler and six shared helpers.

## Functions

- **`0x08032358`** `dial_exti1_isr` (`sub_8032358`) — EXTI1 handler for the dial encoder: acknowledges line 1, reads port D and compares PD0 with PD1; equal steps the 16-bit count at 0x20001E3B/3C up, different steps it down. Mirror of the EXTI0 handler at 0x08032316. [high]
- **`0x08035368`** `screen_two_field_setting` (`sub_8035368`) — Page 11: a setting with two fields (4-character value and 2-character unit each, from 0x2000106E and 0x20001072), a + key above and a - key below each field, and SET. Key highlights come from 0x2000107A/7B. [high]
- **`0x080356D8`** `screen_date_setting` (`sub_80356D8`) — Page 12: year, month and day fields at 0x2000106F, 73 and 75 with the weekday from 0x2000107B; key highlights at 0x2000107C/7D. [high]
- **`0x08035CA8`** `screen_bar_value_setting` (`sub_8035CA8`) — Page 13: value setting shown as a 102-pixel bar (0x2000106D) plus a 4-character value (0x2000106E) between - and + keys; touched key in 0x20001072. [high]
- **`0x08035F98`** `screen_grouped_name_list` (`sub_8035F98`) — Page 9: four-row list of grouped names from 0x20001071, with the selected and touched rows at 0x200010BD/BE. [high]
- **`0x080363B0`** `screen_gps_symbol_list` (`sub_80363B0`) — Page 16: four-row choice of GPS (APRS) symbols from 0x20001071, highlighted by 0x20001079/7A. [high]
- **`0x0803654C`** `screen_gps_symbol_edit` (`sub_803654C`) — Page 17: edits the two symbol characters at 0x2000106D/6E with up/down keys, and draws the matching icon and its name live. [high]
- **`0x080369CC`** `screen_text_entry` (`sub_80369CC`) — Page 18: text entry for up to 70 characters (text 0x20001072, length 0x200010B8, cursor 0x2000106F) with a telephone-style keypad, or a 1-9 * 0 # keypad with a TX key. Captions come from 0x200010B9 and the pressed key from 0x20001129. [high]
- **`0x080377B0`** `screen_message_with_substitution` (`sub_80377B0`) — Page 21: message page that replaces `*` in the stored text with a value from the display map (0x2000106B-B9). [high]
- **`0x080378C0`** `screen_message_plain` (`sub_80378C0`) — Page 22: message page showing 70 plain characters from 0x2000106B-B6, without substitution. [high]
- **`0x080379DC`** `screen_dv_rx_history` (`sub_80379DC`) — Page 19: D-STAR received-call history list with the clock, drawn from 0xA0 bytes at 0x2000106B. [high]
- **`0x08037B4E`** `screen_dv_rx_history_detail` (`sub_8037B4E`) — Page 20: details of one received D-STAR call, spread over five pages chosen by 0x20001072; touched field at 0x200010BF. [high]
- **`0x08037CB8`** `screen_cloning` (`sub_8037CB8`) — Page 23: cloning status. 0x2000106D selects the picture (radio-to-radio master or sub, radio and PC, "Push PWR", or error), 0x2000106F fills up to three arrows and 0x2000106E is the progress. [high]
- **`0x0803801C`** `screen_sd_card_info` (`sub_803801C`) — Page 24: SD card free space, recording time left and capacity, from 0x2000106F, 70, 7A and 84. [high]
- **`0x08038380`** `screen_rx_gps_details` (`sub_8038380`) — Page 28: received station GPS details (name, type, position, altitude, distance, time) and a compass, from 0x2000106D-B0. [high]
- **`0x08038814`** `screen_gps_position` (`sub_8038814`) — Page 27: GPS position page; 0x20001090 selects own position, received station, or memory/alarm. [high]
- **`0x08038958`** `screen_voice_playback` (`sub_8038958`) — Page 25: playback of a voice recording with file times, progress bar (0x20001099) and transport keys whose state is at 0x20001097/98. [high]
- **`0x080390E0`** `screen_voice_recorder` (`sub_80390E0`) — Page 26: voice or TX-voice recorder with state (0x20001080), progress (0x20001081), record level meter (0x2000108D/8E) and MIC gain. [high]
- **`0x08039842`** `screen_opening` (`sub_8039842`) — Page 29: power-on screen with the maker logo, `IC-7100`, and one or two 33-character lines such as call sign and firmware version, from 0x2000106B-6F. [high]
- **`0x08039A28`** `screen_mode_checkboxes` (`sub_8039A28`) — Page 14: check boxes for the operating modes SSB, CW, RTTY, AM, FM, WFM and DV (bits of 0x2000106D); touched box in 0x2000106E. [high]
- **`0x08058CAC`** `panel_0d_scan` (`sub_8058CAC`) — Panel 0x0D, scan panel (table 0x08040848; confirmed by Main CPU `render_scan_panel` 0xFFF27B3C): a 20-character status line (0x200010E2), scan type name (0x200010F6, 18 chars), delta-F span (0x20001108, 12 chars), edge tag (0x20001114, 4 chars, e.g. `P1:`), and the two 10-character edge/centre frequencies (0x20001118 and 0x20001122) joined by the 1-character separator at 0x2000112C, then the function keys via 0x0803C10E. [high]
- **`0x0805E3B8`** `window_3_two_buttons` (`sub_805E3B8`) — Window type 3 of table 0x08040928: message box from the bilingual table at 0x0805E5E0 (message number 0x20001361) with two buttons at x=53 and x=123, highlighted for key codes 151 and 152 in 0x20001362. [high]
- **`0x08065EEC`** `overlay_4_1750hz_tone` (`sub_8065EEC`) — Overlay type 4: a 77-pixel frame with the fixed text `1750Hz TONE`. [high]
- **`0x080016CC`** `boot_flash_unlock_body` (`sub_80016CC`) — Real entry of the flash unlock routine: writes the keys 0x45670123 and 0xCDEF89AB to FLASH_KEYR and FLASH_KEYR2, one register per flash bank. IDA starts the function 8 bytes earlier, on two RAM entry pointers. [high]
- **`0x08001D58`** `gpio_init` (`sub_8001D58`) — Configures port pins from a record {16-bit pin mask, speed, mode} in the style of the ST library: writes the 4-bit field of every selected pin to CRL and CRH, and sets the output latch low for mode 0x28 (pull-down) or high for 0x48 (pull-up). [high]
- **`0x080306A8`** `memcpy_aligned` (`sub_80306A8`) — Copies a3 bytes between word-aligned buffers, 16 bytes at a time, then the remaining 8, 4, 2 and 1. [high]
- **`0x080397F8`** `draw_opening_logo_1` (`sub_80397F8`) — Draws the first picture of the opening screen (icon record 0x08050A74) at x=56, y=29. [high]
- **`0x08039818`** `draw_opening_logo_2` (`sub_8039818`) — Draws the second picture of the opening screen (icon record 0x08050B18) at x=61, y=79. [high]
- **`0x08066C94`** `tslp_tsk` (`sub_8066C94`) — Kernel service: the calling task sleeps until it is woken or a1 ticks have passed (-1 waits forever). A pending wake-up is used up instead of sleeping. Returns 0, or the µITRON errors -50 (time-out with a1 = 0), -25 (called from a wrong context), -17 (bad time) and -9. [high]
