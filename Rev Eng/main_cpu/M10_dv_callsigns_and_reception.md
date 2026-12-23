# D-STAR call signs, received headers, digital squelch and auto reply

This is the layer between the DV DSP link and the rest of the radio. For transmission it builds the D-STAR radio header (flags and call signs). For reception it takes the events of the link (`M10_dv_dsp_link.md`), checks and publishes the received call signs, decides whether the digital squelch opens, handles break-in (BK) and EMR calls, and prepares an automatic reply. It also keeps a D-STAR reception alive while the receiver leaves the frequency for a moment (priority watch, weather alert sample).

## How it works

### Events

The link sets event bits in 0xDBD0. One small function per event runs in every main loop pass, clears its bit and marks "squelch must be evaluated again" in 0xDB83:

| 0xDBD0 | Meaning | Handler | 0xDB83 |
|---|---|---|---|
| b7 | DSP status changed (reception started or ended) | FFF43DFA | - |
| b6 | received flag byte 1 available | FFF43F71 | b7 |
| b5 | received header available | FFF44187 | b6 |
| b4 | start of a signal for the squelch | FFF441E1 | b4 |
| b3 | digital code received | FFF44211 | b5 |
| b2 | bit error rate received | FFF43DEA | - (redraw) |

`digital_squelch_task` then sets 0xE9E2 b7 = audio open.

### Received header

1. The header counts only if the DSP's result byte 0xDC0B says so: b4 = rebuilt from slow data, b3 = not valid. A second header in the same reception is ignored (0xDBD1).
2. Repeater fields that read `DIRECT  ` are blanked. If one of the two repeater fields or the called station contains characters other than A-Z, 0-9, `/` and space, everything is blanked (the caller itself is not checked).
3. If the call is addressed to the own call sign, the response bits 2-0 and bit 6 (via repeater) of flag byte 1 are 0, the header came by radio (not rebuilt from slow data), the caller is not blank or `CQCQCQ  `, automatic TX is not locked (0xE9E1 b7) and Auto Reply (0xC33C) is on, the reply is prepared: UR = caller, and the two repeater fields are swapped.
4. Unless the header was rebuilt from slow data, the result is copied to the display block and 0xE9E2 b2 requests publishing: time stamp, frequency, received-call log, history, EMR/BK, ticker window, controller display and CI-V.

Flag byte 1 as used by this firmware (transmit 0xDB80, receive 0xE9E4):

| Bits | Meaning |
|---|---|
| 6 | via repeater (duplex set, not split) |
| 5 | break-in, setting BK 0xC344 |
| 4 | repeater control data |
| 3 | EMR, setting 0xC345 |
| 2-0 | 6 = auto reply, 7 = repeater control, 1 and 2 = repeater answers (other end beep 0x18) |

With the hidden start-up option for repeater control (0xE9E0 b3) the byte is fixed at 0x57.

### Transmitted header

| Field | Simplex | Through a repeater | Auto reply |
|---|---|---|---|
| RPT2 | `DIRECT  ` | 0xDB86; if empty 0xDB8E | 0xDBA6 |
| RPT1 | `DIRECT  ` | 0xDB8E; if empty 0xDB86, a `G` in the 8th place becomes a space | 0xDBAE |
| UR | 0xDB96, or `CQCQCQ  ` if blank | same | 0xDB9E |
| MY | 0xDB72, 8 characters plus 4 characters note | same | same |

A copy goes to 0x1168C (UR), 0x11694 (RPT1) and 0x1169C (RPT2) for the QSO recorder.

### Digital squelch

Type 0xE6E7: 0 off, 1 = DSQL (call sign), 2 = CSQL (digital code 0xE6E8). DSQL opens when the received UR is the own call sign, or for a BK call when the received UR equals the own UR setting. An EMR call always opens. The code byte is sent to the DSP for transmission; 0xFF means none.

### EMR and BK

An EMR call raises the volume to the EMR AF level (0xC346), sets the RF gain to maximum and limits the squelch to 0x2A. The knobs are marked as "set remotely" (0xD616), so they do not jump back.

### Auto reply

0xDB7F b7 = a reply is prepared, b6 = reply is being sent, b5 = own flag for the log. 500 ms after the last reception event the request collector starts it. In mode 2 (voice) the recorded message is played and transmission ends with it; if playback has not started within 5 s it is cancelled; in mode 1 only the header and an empty transmission are sent.

### Suspended reception

0xDBBF: 0 none, 1 = receiver is away, state saved in 0xDBC0-0xDBCC, 2 = receiver is back and waits 1 s (0xE9DA) for the same signal. If a repeated or slow-data header arrives in that time, the reception goes on without a new log entry; after 1 s the saved state is dropped.

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| 0xDB72 (12) | own call sign MY and note | FFF43BC1 |
| 0xDB7E b2 | digital carrier sense: also wait after non-digital signals (EEPROM 0x1FBC1) | FFF449D0, 0xFFF44563 |
| 0xDB86, 0xDB8E, 0xDB96 (8 each) | RPT2, RPT1, UR for transmission | FFF43B83 |
| 0xDB9E, 0xDBA6, 0xDBAE (8 each) | auto reply: UR, RPT2, RPT1 | FFF43FC3 |
| 0xDBB6 (8) | received UR for DSQL | FFF44226 |
| 0xDB85 | digital data may be sent (reception history clean) | FFF445A6 |
| 0xE9E2 | b7 squelch open, b6 receiving DV, b5 EMR, b4 BK, b2 publish | FFF43DFA, FFF4440A |
| 0xE9E4, 0xE9F4 (12), 0xEA00, 0xEA08, 0xEA10 | received flag 1, caller, RPT1, RPT2, called station | FFF43FC3 |
| 0xEA22 (8) | own call sign used for comparison | FFF43FC3 |
| 0x3FCC | 500 ms after the last DV signal; blocks automatic transmissions | FFF44187, 0xFFF44563 |
| 0xFFF9CC89, 0xFFF9CC91, 0xFFF9CCA5 | `CQCQCQ  `, blanks, `DIRECT  ` | dumped |
| 0xFFF8D142 | CRC table, 256 words | FFF44A42 |

## Interfaces

- Settings are read through accessors in the next part: 0xFFF4DE11 (BK), 0xFFF4DE1B (EMR), 0xFFF4DE55 (repeater use), 0xFFF4EE84 and 0xFFF4EE8D (digital squelch).
- Publishing: `sub_FFF06F43` (CI-V), `dstar_ticker_request` (0xFFF11A7B), history `sub_FFF582CB`, recorder data 0xFFF6DA17-0xFFF6DA6A.
- Priority watch (0xFFF36D5D, 0xFFF36D8F) and the weather monitor use the suspend functions.

## Open questions

- The exact meaning of the response codes 1 and 2 for the user; the D-STAR standard uses them for "relay not available" and "no reply".
- The scrambler and the convolutional encoder at 0xFFF44A77 and 0xFFF44A95 are never called. The DV DSP does this work.

## Functions

- **`0xFFF43AA4`** `dstar_layer_reset` (`sub_FFF43AA4`) — Session start: blanks all own, reply and received call signs, clears the transmit flag bytes, the event marks and the auto reply state, and allows data transmission (0xDB85 = 1). [high]
- **`0xFFF43B75`** `rx_ur_call_clear` (`sub_FFF43B75`) — Fills the received UR call sign 0xDBB6 with spaces, at reset and at the end of a reception. [high]
- **`0xFFF43B83`** `tx_calls_load` (`sub_FFF43B83`) — Loads UR, RPT1 and RPT2 for transmission through the three getters at 0xFFF4E033, 0xFFF4E06B and 0xFFF4E0A5. [high]
- **`0xFFF43BAE`** `tx_digital_code_update` (`sub_FFF43BAE`) — Sends the CSQL code to the DV DSP if the digital squelch type is 2, else 0xFF for "no code". [high]
- **`0xFFF43BC1`** `tx_header_build` (`sub_FFF43BC1`) — Builds the complete transmit header: flag bytes through the next function, then (code at 0xFFF43C4F) the four call sign fields according to the table above, stores the copy for the recorder and hands everything to the link. [high]
- **`0xFFF43BC7`** `tx_header_flags` (`sub_FFF43BC7`) — Calculates flag byte 1 (repeater, BK, EMR, auto reply code 6, or 0x57 for repeater control) and passes it with the always-zero bytes 2 and 3 to the link. [high]
- **`0xFFF43DEA`** `dv_event_bit_errors` (`sub_FFF43DEA`) — Event b2: requests a redraw when a new bit error value arrived and clears the event. [high]
- **`0xFFF43DFA`** `dv_event_status` (`sub_FFF43DFA`) — Event b7: follows the start and end of a DV reception in 0xE9E2 b6. At the end it clears the code and the received UR, closes log and recorder data and plays the standby beep (0xC347): 0x18 after a repeater answer, 0x1C after a call to the own call sign (only with setting value 2), 0x17 otherwise. The code at 0xFFF44563 then restarts the 500 ms hold 0x3FCC while a signal is present. [high]
- **`0xFFF43F29`** `dv_reception_continues` (`sub_FFF43F29`) — Returns 1 if the new header belongs to a suspended reception, which is then continued; otherwise drops the saved state. [high]
- **`0xFFF43F71`** `dv_event_flags` (`sub_FFF43F71`) — Event b6: takes the received flag byte 1 into 0xE9E4 (0 when the header is not valid, unchanged when it was rebuilt from slow data) unless a suspended reception continues. [high]
- **`0xFFF43F86`** `rx_calls_blank` (`sub_FFF43F86`) — Blanks the four received call signs of the display block and requests publishing, for a header that could not be decoded. [high]
- **`0xFFF43FC3`** `rx_header_process` (`sub_FFF43FC3`) — Checks a received header, prepares an auto reply if the call is for this station, stores the received UR for DSQL and, unless the header was rebuilt from slow data, copies all call signs to the display block; steps 2 to 4 above. [high]
- **`0xFFF44187`** `dv_event_header` (`sub_FFF44187`) — Event b5: restarts the 500 ms hold and, for the first header of a reception, processes it or blanks the display. [high]
- **`0xFFF441E1`** `dv_event_signal` (`sub_FFF441E1`) — Event b4, delayed while timer 0xE9CC runs: requests a new squelch evaluation and marks a running signal in 0xE9E3 b0. [med]
- **`0xFFF44211`** `dv_event_code` (`sub_FFF44211`) — Event b3: a digital code was received, so the squelch must be evaluated. [high]
- **`0xFFF44226`** `digital_squelch_evaluate` (`sub_FFF44226`) — Sets or clears 0xE9E2 b7 according to type, received UR, code, BK and EMR; on the watched priority channel an open squelch also calls `qso_dv_new_header` (0xFFF6F48C), which finishes a QSO log record that already has a header. [high]
- **`0xFFF442C2`** `digital_squelch_task` (`sub_FFF442C2`) — Runs the evaluation when an event is marked and a DV signal is present, closes the squelch otherwise; also lets the 1 s limit of a suspended reception expire. [high]
- **`0xFFF442F7`** `has_invalid_call_char` (`sub_FFF442F7`) — Returns 1 if one of R2 characters at R1 is not a space, `/`, digit or capital letter. [high]
- **`0xFFF44327`** `rx_record_time_stamp` (`sub_FFF44327`) — Writes local time (from UTC offset 0xC338) to +0x28 and the operating frequency 0x84C to +0x24 of the received-call record at R1. [high]
- **`0xFFF44368`** `rx_call_publish` (`sub_FFF44368`) — When 0xE9E2 b2 is set: stamps the received call and passes it to history, EMR/BK handling, ticker, position data (cleared), recorder and CI-V. [high]
- **`0xFFF4440A`** `emr_bk_apply` (`sub_FFF4440A`) — Handles the EMR and BK bits of the received flag byte: volume, RF gain and squelch for EMR, and the indicator bits 0xE9E2 b5 and b4 (EMR has priority). [high]
- **`0xFFF444B6`** `rx_call_ticker` (`sub_FFF444B6`) — If RX call sign display 0xC32C is on, requests ticker text type 5 with a flag byte: b5 call for this station, b7-b6 repeater answer 1 or 2. [high]
- **`0xFFF44540`** `digital_squelch_reevaluate` (`sub_FFF44540`) — Marks a changed digital squelch setting in 0xDB83 b3. [high]
- **`0xFFF44549`** `is_reevaluate_marked` (`sub_FFF44549`) — Returns 0xDB83 b3; no caller found. [high]
- **`0xFFF4459C`** `data_tx_block` (`sub_FFF4459C`) — Sets 0xDB85 = 0: no automatic data transmission until the next status pass sets it again. [med]
- **`0xFFF445A6`** `is_data_tx_allowed` (`sub_FFF445A6`) — Returns 0xDB85 for the user data sender. [med]
- **`0xFFF445AF`** `is_auto_reply_due` (`sub_FFF445AF`) — Returns 1 if a reply is prepared and the channel was free of DV signals for 500 ms. [high]
- **`0xFFF445C9`** `auto_reply_forget` (`sub_FFF445C9`) — Clears the "reply prepared" bit 0xDB7F b7; called for example when the frequency or the setting changes. [high]
- **`0xFFF445D2`** `auto_reply_active_set` (`sub_FFF445D2`) — Sets or clears "auto reply is being sent" (0xDB7F b6). [high]
- **`0xFFF445DE`** `is_auto_reply_active` (`sub_FFF445DE`) — Returns 0xDB7F b6; makes the header use the reply call signs and counts as a transmit request. [high]
- **`0xFFF445EC`** `auto_reply_log_flag_set` (`sub_FFF445EC`) — Sets or clears 0xDB7F b5, which tells the transmit log to store the reply call signs. [med]
- **`0xFFF445F8`** `is_auto_reply_log_flag` (`sub_FFF445F8`) — Returns 0xDB7F b5 for the transmit log at 0xFFF5842A. [med]
- **`0xFFF44606`** `auto_reply_get_ur` (`sub_FFF44606`) — Copies the UR call sign of the reply (0xDB9E) to R1 for the ticker. [high]
- **`0xFFF44611`** `auto_reply_get_calls` (`sub_FFF44611`) — Copies 24 bytes for the log: reply UR, RPT1, RPT2. [high]
- **`0xFFF4463C`** `auto_reply_cancel` (`sub_FFF4463C`) — Clears both the active and the prepared bit. [high]
- **`0xFFF44643`** `auto_reply_start` (`sub_FFF44643`) — Starts a due reply from the request collector: sets the active bits, and in voice mode (0xC33C = 2) starts playing the reply recording. Cancelled if 0xE9E1 b7 is set. [high]
- **`0xFFF44688`** `auto_reply_run` (`sub_FFF44688`) — Called by the TX sequencer: ends the reply when the DSP reports transmission (header-only mode) or when the recording is finished; if playback has not started within 5 s it is stopped. [med]
- **`0xFFF4470D`** `is_auto_reply_for_me` (`sub_FFF4470D`) — Returns 1 if the received header has response code 6, a caller and the own call sign as destination; opens the reply position window. [high]
- **`0xFFF44751`** `is_reception_not_suspended` (`sub_FFF44751`) — Returns true if 0xDBBF is 0; used by ticker and recorder. [high]
- **`0xFFF4475F`** `suspended_rx_state` (`sub_FFF4475F`) — Returns state 0xDBBF and drops the saved reception when the 1 s limit in state 2 is over. [high]
- **`0xFFF44785`** `suspended_rx_drop` (`sub_FFF44785`) — Sets state 0 and clears the saved data if a reception was suspended. [high]
- **`0xFFF44799`** `rx_suspend` (`sub_FFF44799`) — Called before the receiver leaves the channel: during a DV reception saves the EMR, BK, reception (0xE9E2 b6) and signal bits, the received UR and code, sets state 1 and also keeps two bits of 0xE9E3 with their timer. [high]
- **`0xFFF44847`** `rx_resume_wait` (`sub_FFF44847`) — Called when the receiver is back: state 1 becomes 2 with 1 s limit; without a saved reception restores the bits and timer of 0xE9E3. [high]
- **`0xFFF448A2`** `rx_suspend_cancel` (`sub_FFF448A2`) — Drops the saved reception, or only the saved 0xE9E3 bits, when the radio stays on the new channel. [high]
- **`0xFFF448AD`** `rx_saved_clear` (`sub_FFF448AD`) — Clears the saved EMR/BK bits, state, call sign and code. [high]
- **`0xFFF448F9`** `rx_saved_flags_reset` (`sub_FFF448F9`) — Clears the saved 0xE9E3 bits and sets the saved timer to 750 units (3 s). [med]
- **`0xFFF4490E`** `rx_resume` (`sub_FFF4490E`) — In state 2 with R1 = 1 (header belongs to the same signal) writes the saved bits, UR and code back and marks the header as processed; returns 1 if the reception continues. [high]
- **`0xFFF4498E`** `is_reception_suspended` (`sub_FFF4498E`) — Returns true while 0xDBBF is not 0. [high]
- **`0xFFF4499C`** `carrier_sense_option_read` (`sub_FFF4499C`) — Reads and returns the hidden digital carrier sense option byte from EEPROM address 0x1FBC1. [high]
- **`0xFFF449B5`** `carrier_sense_option_write` (`sub_FFF449B5`) — Writes byte R1 (the digital carrier sense option) to EEPROM address 0x1FBC1 and returns the EEPROM write result. [high]
- **`0xFFF449D0`** `carrier_sense_option_apply` (`sub_FFF449D0`) — Copies the option to 0xDB7E b2. [high]
- **`0xFFF449E7`** `has_invalid_call_char_2` (`sub_FFF449E7`) — Unused second copy of 0xFFF442F7 with a 32-bit length; returns 1 if an invalid character is found, 0 otherwise. [high]
- **`0xFFF44A15`** `crc16_range` (`sub_FFF44A15`) — Calculates and returns the raw (uninverted) D-STAR / X.25 CRC (start value 0xFFFF, reflected table 0xFFF8D142) over R1 to R2 inclusive; used for the `$$CRC` text of D-PRS. [high]
- **`0xFFF44A42`** `crc16_byte` (`sub_FFF44A42`) — Adds one byte to the CRC in 0x376E. [high]
- **`0xFFF44A63`** `crc16_init` (`sub_FFF44A63`) — Sets the running CRC 0x376E to 0xFFFF before a `$$CRC` text is checked. [high]
- **`0xFFF44A6E`** `crc16_get` (`sub_FFF44A6E`) — Returns the CRC value; the caller inverts it. [high]
- **`0xFFF44A77`** `dstar_scramble_bit` (`sub_FFF44A77`) — Scrambles bit 0 of R1 with the 7-bit register at R2 (x^7 + x^4 + 1) and returns the scrambled bit; no caller. [high]
- **`0xFFF44A95`** `dstar_convolution_encode` (`sub_FFF44A95`) — Rate 1/2, constraint length 3 convolutional encoder over R3 bytes plus two tail bits; no caller. [high]
