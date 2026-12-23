# Voice announcements and the link to the Sub CPU

This document covers two independent services. The first makes the radio speak: frequency, mode, S-meter level and received D-STAR call signs. The Main CPU only builds lists of phrase numbers; the IF DSP contains the voice and plays one phrase per command (word 48 of the link in `M03_if_dsp_link.md`).

The second service is the Main CPU end of the serial link to the Sub CPU (H8S/20102), which controls the synthesizer, two D/A outputs, the transmit gate and some inputs. The other end is described in `../sub_cpu/main_link_and_system.md`. This side answers several questions that were left open there.

## How it works

### Speech: three queues

| Queue | Active index | Buffer | Content | End code |
|---|---|---|---|---|
| frequency or DR call sign | 0x36B2 | 0x36BE | S level, frequency digits, or a call sign | 3A or 10 (frequency), C0 (call sign) |
| mode | 0x36B3 | 0x36D0 (3 bytes) | mode phrase, optional suffix | FF |
| received call sign | 0x36B4 | 0x36B5 | caller's call sign | BF |

Index 0 = idle, 2 = play from the start, 1 = say only "blank" (phrase 0x10). The order of play is: received call sign (if 0xD93C or 0xD93D is set), a mode announcement that has already begun, frequency, then mode. A mode request that comes while something is spoken is stored in 0x36D8-0x36DA with flag 0x36E3 and starts later.

`speech_task` (0xFFF3D6F5) runs in the main loop. For each phrase it waits until the DSP is free (DSP status 0x42E b0), waits the gap time, sends the phrase, and then ignores the DSP status for 48 ms (0x36DE), because the DSP needs this time to report "busy".

```mermaid
flowchart LR
 K["SPEECH key, CI-V 13"] --> F["frequency / mode / DR call"]
 D["end of a DV call"] --> R["request D932, 1 s"]
 H["RX>CS"] --> R2["request D933, 1 s"]
 F --> Q[phrase queues]
 R --> Q
 R2 --> Q
 Q --> T["speech_task: gap, phrase"] --> W["DSP word 48"] --> S["IF DSP speaks"]
```

### Phrase numbers

| Phrase | Meaning | Table |
|---|---|---|
| 01, 02, 03, 04, 05, 06, 07, 08 | FM, USB, LSB, CW, AM, RTTY, WFM, DV | 0xFFF9CA64, indexed by mode code |
| 09, 0B | suffix "data mode", suffix "reverse" (CW-R, RTTY-R) | 0xFFF3D192 |
| 10 | blank channel (instead of a frequency) | 0xFFF9CA63 |
| 11 | end of the S-meter report | 0xFFF3D233 |
| 14-1D | digits 0-9 | 0xFFF9CA74 |
| 1E, 28-2F | Japanese tens 10-90 | 0xFFF9CA7D |
| 30-38 | Japanese hundreds 100-900 | 0xFFF9CA86 |
| 39, 3A | decimal point, end of frequency | |
| 3D | "over S9" part of the S report | |
| 81-89 | digits 1-9 of an English call sign | 0xFFF9CA94 |
| 8A-A3 | letters A-Z, normal | 0xFFF9CA94 |
| A4-BD | letters A-Z, phonetic alphabet | 0xFFF9CA94 |
| 9C | S-meter report prefix (same number as normal letter S) | |
| BE, BF, C0, C2 | not spoken: word gap, end of RX call, end of DR call, longer pause after the S report | |

The words in the table were derived from the code that selects them; the recorded speech itself is in the IF DSP.

Gaps between phrases in ms:

| Situation | Speed 0 (slow) | Speed 1 (fast) |
|---|---|---|
| first phrase, or before the end code BF | 150 | 150 |
| after the pause code C2 | 164 | 164 |
| frequency, English / Japanese | 250 / 150 | 50 / 50 |
| call sign, normal alphabet, English / Japanese | 150 / 225 | 0 / 125 |
| call sign, phonetic, English / Japanese | 220 / 90 | 0 / 70 |
| additional gap after a space in a call sign | 300 | 300 |

### Received call signs

RX Call Sign SPEECH (0xC3E5) has the values 0 = off, 1 = on for short calls, 2 = always. `rx_call_speech_event` is called at the end of each DV reception. Value 1 needs the timer 0xDA75, which is loaded with 2.5 s when the reception **starts**: only a caller who transmitted for less than 2.5 s ("kerchunk") is announced. Answers of a repeater (header flag 1 or 2) are never announced. The announcement starts 1 s after the end of the call; a new signal in this second or during the phrase list cancels the rest. While the operator is having a DV contact (own transmission within the last 5 s, 0xD930) no announcement is made.

### Sub CPU link: signals

| Main CPU pin | Direction | Sub CPU pin | Use |
|---|---|---|---|
| PH0 | out | P25/SCK3_2 | clock, both directions |
| PH1 | in | P27/TXD_2 | data in; low before a frame = "I want to send" |
| PH2 | out | P26/RXD_2 | data out; low while receiving = "Main CPU ready" |
| PH5 | out | P11/IRQ1 | request, low for the whole frame |
| PH6 | in | PB5 | Sub CPU ready, active low |
| PH7 | out | RES | reset (used by the start-up and update code) |

Bits are sent LSB first by software (`subcpu_shift_out_lsb`, `subcpu_shift_in_lsb`). Transmit: wait for PH6 high (free), PH5 low, wait for PH6 low, send the bytes, PH2 and PH5 high. Each wait is limited to 10 ms (16 ms for the wake frame, because the Sub CPU must leave standby). Receive: when PH1 is low, PH2 is pulled low; 50 µs later the bytes are clocked in with about 1 µs pause between them. There is no checksum and no acknowledge.

### Frames from the Main CPU

| Frame | Sent by | Meaning |
|---|---|---|
| `FB 01 FE` | 0xFFF3DC73 | wake up, start |
| `FB 02 FE` | 0xFFF3DC7E | enter firmware update mode |
| `FC off data... FE` | 0xFFF3DFF7, 0xFFF3DD13 | parameters from offset `off` (0-15) |

Data bytes FB-FF are sent as FF and the low nibble. Normally only the range from the first to the last changed byte is sent; the last sent values are kept in 0xD972.

| off | RAM | Source | Content |
|---|---|---|---|
| 0-4 | D962 | 0x774 | frequency in Hz, 10 BCD digits, high digits first |
| 5 | D967 | 0x778, table 0xFFF98187 | mode in CI-V code |
| 6 | D968 | 0x77D, 0x77E | RTTY mark (high nibble) and shift (low nibble) index |
| 7-8 | D969 | 0x780 | CW pitch in Hz, BCD |
| 9 | D96B | 0x77A, 0x782 b6 | high nibble 1 = negative RIT, low nibble 1 = RIT on |
| 10-11 | D96C | 0x77A | amount of RIT in Hz, BCD |
| 12 | D96E | 0xAAF6 b0 | output PB0: **USB Serial Set** start mode (DR + QUICK held at power-on) |
| 13 | D96F | 0xAA3B | output DA0: **TX level of the band** (service mode: 0x88F4) |
| 14 | D970 | 0xAA35 | output DA1: **cooling fan drive** (0x9E in the fan test of the service mode) |
| 15 | D971 | | flag byte, next table |

| Flag | Source | Meaning |
|---|---|---|
| b0 | 0x782 b7 | transmit |
| b1 | 0xD5A8 b6 | **XFC held: receiving on the transmit frequency**, so no RIT |
| b2 | 0xD982 b0 | external serial receiver on; always 0 in this firmware |
| b4 | 0xD983 b3 | send the input report once |
| b5 | 0xD983 b2 | send versions and diodes once |
| b6 | 0xD983 b1 | initialise the synthesizer |

At power-up the Main CPU sends in this order: wake frame; parameters 12-14 with safe values (PB0 as needed, DA0 = FF, fan 0); the report request; and later all 16 parameters with flag b6 (code at 0xFFF3DCF4, part of 0xFFF35FF2) for 14.1 MHz USB with the transmit side muted.

### Frames from the Sub CPU

| Frame | Stored at | Used for |
|---|---|---|
| `FC 00 ...` | 0xD941 onwards (offset + 0xD941) | D941-D944 diode matrix = region word; D945 (6) version text shown with the main versions; D94B (6) version for the update program; D961 inputs; sets 0xD9C3 = report received |
| `FC 20 p6` | 0xD961 | input port 6 |
| `FD ...` | ring 0xDA98 (60 bytes) | 9600 baud data of the external tuner input; never sent, because flag b2 stays 0 |

Inputs in 0xD961, taken from the code that reads them: b0 = plug in the speaker/phones jack of the main unit (`plug_detect_update`), b1 = remote microphone on the main unit, low = plugged (`remote_mic_service`), b2 = external tuner detect line, low = connected (`tuner_detect`).

Received bytes go to 0xD984 first. A frame is dropped if it is longer than 61 bytes or has a wrong escape sequence.

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| 0x36B2-0x36B4 | queue indexes | 0xFFF3D89B |
| 0x36D6 / 0x36DC | gap in ms / gap running | 0xFFF3D6F5 |
| 0x36DD | phrase being sent; 0x36E8 = 1 requests DSP word 48 | 0xFFF3D940, `dsp_send_changed` |
| 0x36DF-0x36E2 | level, language, alphabet, speed, copied from the settings at the start | 0xFFF3D1FB |
| 0xD92F-0xD93F | RX call state: D92F receiving, D930 DV contact hold, D932 / D933 requests, D934 (8) call sign, D93C / D93D RX call / RX>CS is speaking, D93E do not interrupt, D93F call sign (not frequency) in queue 1 | 0xFFF3D613, 0xFFF3DAA5 |
| 0xDA38 (4 ms), 0xDA57 (10 ms), 0xDA75, 0xDA76 (100 ms) | speech timers | timer list in `M09_timers_tone_decoder_tx_request.md` |
| 0xD940-0xD961 | report image of the Sub CPU | 0xFFF3E237 |
| 0xD962 / 0xD972 | 16 parameters / last sent | 0xFFF3DEA8 |
| 0xD982, 0xD983 | external serial request; special requests b0-b3 | 0xFFF3DFF7 |
| 0xD984, 0xD9C2 | receive buffer and count | 0xFFF3E140 |

## Interfaces

- Speech is started by the SPEECH key (`speech_announce`, 0xFFF210FB), by CI-V `13` (0xFFF08385, 0xFFF083D1), by mode changes with MODE SPEECH on (0xFFF2076D, 0xFFF20979), by the DV receiver (0xFFF43DFA) and by RX>CS (0xFFF56CAC, 0xFFF56CE8).
- Speech output: IF DSP word 48; busy bit from the DSP status.
- Sub CPU link: `subcpu_link_service` runs in all main loops. Other code writes the frequency record 0x774-0x782 (`frontend_update`, 0xFFF35D6D) and sets 0xD5AB b1.
- Firmware update of the Sub CPU: 0xFFF05F65 uses the two raw byte functions as a bridge.

## Open questions

- The receive path of the serial tuner is complete but switched off on both sides. Only 0xFFF3DD02 can set 0xD982 b0, and it has no caller and no pointer in the image; the only other write is the clear in 0xFFF3DBFB. The Sub CPU enables its receiver only on flag b2 (`apply_flag_byte`, 0x48C0), so it never sends `FD` frames. On the Main CPU the parser also needs 0x8912 b1, which no code sets. The tuner is therefore driven one way: state frames go out on P54, and its answer is the level of P53 (see `M01_operating_helpers.md`). Why the path was left out is not known.
- 0xFFF3DE2B (ask for the inputs) has no caller either; the inputs come with the full report and when P60 or P61 changes.
- The exact words of the phrases can only be checked by listening or by decoding the DSP data.

## Functions

### Speech

- **`0xFFF3D0F0`** `speech_mode_start` (`sub_FFF3D0F0`) — Starts the announcement of the operating mode; not available in weather channel mode. When something is being spoken the mode, data flag and blank flag are stored and announced later, otherwise the speech settings are copied and queue 2 is filled. [high]
- **`0xFFF3D192`** `speech_mode_phrases` (`sub_FFF3D192`) — Builds the mode phrase list at 0x36D0 from the active record or from the stored request: mode phrase, then 09 for data mode (LSB, USB, AM, FM) or 0B for CW-R and RTTY-R, then FF. [high]
- **`0xFFF3D1FB`** `speech_frequency_start` (`sub_FFF3D1FB`) — Copies the speech settings and starts the frequency announcement; on a blank channel only phrase 0x10 is spoken. [high]
- **`0xFFF3D233`** `speech_put_s_level` (`sub_FFF3D233`) — If S-Level SPEECH (0xC3E7) is on, puts the S report at the write pointer: 9C, 3D when the step from 0xFFF3579A is 10 or more, one digit, 11 and the pause code C2. [high]
- **`0xFFF3D28B`** `speech_put_frequency` (`sub_FFF3D28B`) — Builds the phrases of the operating frequency 0x84C: S report, MHz part (`R1` = 0 English digit by digit, non-zero Japanese with separate hundreds and tens), decimal point, and 5 decimals (6 with the 1 Hz display) without trailing zeros. Ends with 3A. [high]
- **`0xFFF3D39D`** `speech_frequency_and_mode` (`sub_FFF3D39D`) — Starts the frequency announcement and queues the mode behind it. [high]
- **`0xFFF3D3A3`** `speech_char_upper` (`sub_FFF3D3A3`) — Returns a lower case ASCII letter converted to upper case (other bytes unchanged). [high]
- **`0xFFF3D3B5`** `speech_char_phrase` (`sub_FFF3D3B5`) — Converts one character of a call sign to a phrase number. Letters depend on the Alphabet setting (normal or phonetic), digits on the language; space gives BE and every other character BF. [high]
- **`0xFFF3D413`** `speech_put_call` (`sub_FFF3D413`) — Converts a call sign to phrases: "/" is spoken as a word gap, repeated spaces become one, a gap at the end is removed, and the end code given by the caller is added. Returns the number of phrases without the end code, 0 for a blank call. [high]
- **`0xFFF3D468`** `speech_put_rx_call` (`sub_FFF3D468`) — Converts a received call sign into queue 3 (0x36B5) with end code BF and returns the number of phrases (0 if blank). [high]
- **`0xFFF3D47B`** `speech_rx_call_start` (`sub_FFF3D47B`) — Copies the speech settings, fills queue 3 and starts it (0x36B4 = 2). Returns 0 without a start when the call sign gave no phrases (blank call), else 1. [high]
- **`0xFFF3D4AC`** `rx_call_speech_event` (`sub_FFF3D4AC`) — Called at the end of a DV reception with the header flags, the caller's call sign and the "call valid" flag. Requests an announcement (0xD932 = 1, call copied to 0xD934, 1 s delay) if RX Call Sign SPEECH and the level allow it, no repeater answer was received, no protected announcement is running and no voice recording page is open; returns 0 if speech is active on a repeater answer or RX>CS, else 1. [high]
- **`0xFFF3D55A`** `speech_rxcs_request` (`sub_FFF3D55A`) — RX>CS SPEECH: when the option 0xC3E6 is on, requests the announcement of the call sign that was just copied to the destination (0xD933). [high]
- **`0xFFF3D58B`** `speech_dv_contact_hold` (`sub_FFF3D58B`) — Keeps 0xD930 set while the operator transmits in DV and for 5 s after the last own or received transmission. This suppresses announcements of received call signs during a contact. Not used during priority watch. [med]
- **`0xFFF3D613`** `speech_rx_trigger` (`sub_FFF3D613`) — Runs before the speech sequencer. Loads the 2.5 s "short call" timer when a DV reception starts, starts a requested call sign announcement 1 s after the request, and drops the rest of the list when a new DV signal or a playback begins. [high]
- **`0xFFF3D6F5`** `speech_task` (`sub_FFF3D6F5`) — Sequencer in the main loop: waits for the DSP, measures the gap, takes the next phrase and either plays it or handles the end and pause codes. When all queues are empty it clears the RX call flags and starts a stored mode announcement. [high]
- **`0xFFF3D7FE`** `speech_gap_time` (`sub_FFF3D7FE`) — Returns the pause before the next phrase in ms from the tables 0xFFF8CCE8 (frequency), 0xFFF8CCF4 (call signs) and 0xFFF8CCF0 (after a word gap), depending on language, alphabet and speed. [high]
- **`0xFFF3D89B`** `speech_next_phrase` (`sub_FFF3D89B`) — Selects the queue by priority, advances its index (and increments the caller's step counter at `R1` for non-mode queues) and returns the next phrase number. The end code FF of the mode queue also clears its index. [high]
- **`0xFFF3D940`** `speech_play_phrase` (`sub_FFF3D940`) — Sends the phrase 0x36DD to the IF DSP: sets the request 0x36E8 and the update bit 0xD5AB b6 and starts the 48 ms busy delay. [high]
- **`0xFFF3D96E`** `speech_init` (`sub_FFF3D96E`) — Session start: stops speech and clears the RX call state; remembers whether a DV signal is being received at this moment. [high]
- **`0xFFF3D9C6`** `speech_stop_if_active_record` (`sub_FFF3D9C6`) — Frequency or mode of a record was changed: stops the announcement when the edited record is the one in use. [high]
- **`0xFFF3D9D0`** `speech_stop_frequency` (`sub_FFF3D9D0`) — Stops all speech when a frequency (or DR call) announcement is running, because it has become wrong. [high]
- **`0xFFF3D9DE`** `speech_cancel_rx_call` (`sub_FFF3D9DE`) — Withdraws waiting RX call and RX>CS requests and stops a running one; returns 1 if there was anything to cancel, so a key press can be used up by it. [high]
- **`0xFFF3DA0B`** `speech_stop` (`sub_FFF3DA0B`) — Clears all queues and flags and ends in 0xFFF138F1, which sends phrase number 0 to the DSP at once. [high]
- **`0xFFF3DA39`** `speech_stop_jump` (`sub_FFF3DA39`) — Branch to `speech_stop`, used as a separate entry. [high]
- **`0xFFF3DA3B`** `speech_mode_active` (`sub_FFF3DA3B`) — 1 while a mode announcement is running or stored for later. [high]
- **`0xFFF3DA51`** `speech_frequency_active` (`sub_FFF3DA51`) — 1 while queue 1 (frequency or DR call sign) is running. [high]
- **`0xFFF3DA5F`** `speech_active` (`sub_FFF3DA5F`) — 1 while anything is spoken, waiting in a gap, or reported as busy by the DSP. [high]
- **`0xFFF3DA9B`** `speech_mode_pending` (`sub_FFF3DA9B`) — Returns 0x36E3, a mode announcement that waits for the end of another one. [high]
- **`0xFFF3DAA5`** `speech_dr_start` (`sub_FFF3DAA5`) — SPEECH key in DR mode. With the focus on FROM it speaks the S level and the access repeater, or frequency and mode if no repeater is set; with the focus on TO it speaks the destination, where CQCQCQ is shortened to the letters C, Q. [high]
- **`0xFFF3DB72`** `speech_dr_call_phrases` (`sub_FFF3DB72`) — Fills queue 1 with a call sign for the DR announcement, optionally after the S report; end code C0. Returns 0 when nothing was written. [high]
- **`0xFFF3DBA9`** `speech_protect_set` (`sub_FFF3DBA9`) — Writes `R1` (0 or 1) to 0xD93E: when set, an announcement requested by the operator must not be interrupted by a received call sign. [high]
- **`0xFFF3DBB2`** `speech_is_protected` (`sub_FFF3DBB2`) — 1 when such a protected frequency or mode announcement is running. [high]
- **`0xFFF3DBD5`** `speech_active_not_rx_call` (`sub_FFF3DBD5`) — 1 when speech is running that did not come from a received call; used by priority watch and scan to wait. [high]
- **`0xFFF3DBF2`** `speech_is_dr_call` (`sub_FFF3DBF2`) — Returns 0xD93F: queue 1 contains a call sign, not a frequency. [high]

### Sub CPU link

- **`0xFFF3DBFB`** `subcpu_link_init` (`sub_FFF3DBFB`) — Clears the parameter tables, the report image and the receive buffer; sets both version texts to "000000". [high]
- **`0xFFF3DC6A`** `subcpu_report_received` (`sub_FFF3DC6A`) — Returns 0xD9C3, 1 after the first complete report; without it the built-in region word is used. [high]
- **`0xFFF3DC73`** `subcpu_send_wake` (`sub_FFF3DC73`) — Sends `FB 01 FE`, which takes the Sub CPU out of standby. [high]
- **`0xFFF3DC7E`** `subcpu_send_update_mode` (`sub_FFF3DC7E`) — Sends `FB 02 FE`; the Sub CPU then starts its update program and does not return. [high]
- **`0xFFF3DC89`** `subcpu_send_raw_byte` (`sub_FFF3DC89`) — Sends one byte (`R1 & 0xFF`) with full handshake but without time-out; used while the PC updates the Sub CPU through the Main CPU. [high]
- **`0xFFF3DCB1`** `subcpu_read_raw_byte` (`sub_FFF3DCB1`) — Takes one byte into `*R1` if the Sub CPU signals data (PH1 low): PH2 low, 50 µs, 8 clocks. Returns 0 when a byte was read, 1 if PH1 was high. Counterpart of 0xFFF3DC89 in the update bridge. [high]
- **`0xFFF3DCE6`** `subcpu_send_safe_outputs` (`sub_FFF3DCE6`) — Power-up: sends only the parameters 12-14 with DA0 = FF and the fan at 0. The code after it (0xFFF3DCF4) sends all parameters with "initialise synthesizer" and belongs to 0xFFF35FF2. [high]
- **`0xFFF3DD02`** `subcpu_external_serial_enable` (`sub_FFF3DD02`) — Sets or clears bit 0 of 0xD982 (external 9600 baud receiver request) from `R1 & 1`, then rebuilds and sends the parameters. No caller was found. [high]
- **`0xFFF3DD13`** `subcpu_request_config` (`sub_FFF3DD13`) — Power-up: sends `FC 0F flags FE` with the report bits, presets the region word from EEPROM and the version "001000", waits up to 1 ms for an answer and receives it. If the Sub CPU does not answer, the EEPROM value stays valid. [high]
- **`0xFFF3DDF2`** `subcpu_request_versions` (`sub_FFF3DDF2`) — Asks for versions and diodes only (flag b5) and receives the report; used by the update program. [high]
- **`0xFFF3DE2B`** `subcpu_request_inputs` (`sub_FFF3DE2B`) — Asks for the input report (flag b4) and waits up to 10 ms. No caller was found. [high]
- **`0xFFF3DE64`** `subcpu_send_if_needed` (`sub_FFF3DE64`) — When 0xD5AB b1 is set: clears it, calculates the TX level of the band, builds the parameters and sends the changes. [high]
- **`0xFFF3DEA3`** `subcpu_link_service` (`sub_FFF3DEA3`) — Main loop service: sends pending parameters, then receives frames as long as PH1 is low. [high]
- **`0xFFF3DEA8`** `subcpu_build_parameters` (`sub_FFF3DEA8`) — Fills the 16 parameter bytes from the frequency record, level, fan and state flags as listed in the table above. During special requests (0xD983) only the needed groups are written. [high]
- **`0xFFF3DFF7`** `subcpu_send_parameters` (`sub_FFF3DFF7`) — Finds the range to send: changed bytes, all 16, the output group 12-14 or the flag byte alone. After success the values are copied to the "last sent" table; after a failure 0xD5AB b1 is set again for a retry. [high]
- **`0xFFF3E084`** `subcpu_send_frame` (`sub_FFF3E084`) — Sends one frame `(type, data_ptr, offset, count)`: type 0 wake, 1 update mode, 2 parameters with escape sequences. Uses the handshake with time-out and returns 0 on success or 1 when the Sub CPU did not answer. [high]
- **`0xFFF3E140`** `subcpu_receive_frame` (`sub_FFF3E140`) — Receives one frame: `FC` or `FD` starts it, `FE` ends it, `FF` marks an escaped byte. Limits: 122 bytes on the line, 61 in the buffer. Complete frames go to 0xFFF3E237 or 0xFFF3E27F. [high]
- **`0xFFF3E237`** `subcpu_store_report` (`sub_FFF3E237`) — Copies the data of an `FC` frame into the report image at 0xD941 + offset, after a check of the range; offset 0 sets "report received". [high]
- **`0xFFF3E27F`** `subcpu_store_serial` (`sub_FFF3E27F`) — Puts the data of an `FD` frame into the 60-byte ring 0xDA98 for the external tuner protocol. There is no overflow check. [high]
