# CW keyer sending, VFO-state saving, hardware levels and remote microphone

This part of the Main CPU (0xFFF17D3C-0xFFF19D6B) sits between the operating state (mode, band, TX/RX, set-mode values) and the hardware lines that have to follow it. It contains five small subsystems: the character-to-Morse sender used by the memory keyer and by CI-V CW messages, the EEPROM journal that keeps the live VFO state over a power cut, the periodic "refresh hardware" routines (D/A outputs, tone decoder, audio mute, LEDs, TX audio source, RF power), the power-amplifier temperature protection with fan control, and the decoder of the wired remote-control microphone.

Most of these functions are called once per pass by the three supervisor loops (`sub_FFF28C7C` normal, `sub_FFF28ED0` adjustment mode, `sub_FFF28FBC` cloning). They compare the wanted value with a RAM shadow and write only on a change, so they are cheap to call continuously.

## How it works

### Pending-update flags (0xD5AB)

Any code that changes the state sets a bit in 0xD5AB; the loops consume it. Bits seen in this range: 0x10 = redraw display, 0x20 = refresh TX/RX hardware (`sub_FFF1832D`), 0x04 = reference D/A not yet at target, 0x40 = refresh IF-DSP/audio parameters, 0x02 = TX level parameters changed, 0x80 = TX inhibit/PTT state must be re-evaluated, 0x01 = display map being published to the controller.

### Timers used here (all counted in the TPU1 0.5 ms interrupt `isr_vec_111`, 0xFFF3FE06)

| RAM | Tick | Use |
|---|---|---|
| 0x36EE | 1 ms | keyer gap |
| 0x3708 | 100 ms | keyer auto-repeat |
| 0xDA32 | 4 ms | VFO-state compare period (100 ms) |
| 0xDA62 | 100 ms | VFO-state settle time (1.3 s) |
| 0xDA64 / 0xDA65 / 0xDA66 | 100 ms | fan evaluation (1 s) / fan run-on (2 s) / fan kick start (1 s) |
| 0xDA05 | 1 ms | temporary audio mute |
| 0xD9FE | 0.5 ms | receive blanking after switching |
| 0xDA00 | 0.5 ms | microphone line settle |
| 0xDA55 | 10 ms | remote-mic release time-out (100 ms) |

### Morse sender

The keyer takes text from two sources: the four-memory keyer (pointer 0x654, position 0xA85C, length 0xA85D) and a 65-byte ring buffer filled by CI-V CW messages (0xA85F.., read index 0xA8A0, write index 0xA8A1, free count 0xA8A2 = 64). Both feed one element engine:

```mermaid
stateDiagram-v2
 [*] --> Idle
 Idle --> Char : text started (A85E.7 and .6, or A8A3.7 and .6)
 Char --> Element : morse_lookup found the character
 Char --> Gap : space, or end of character
 Element --> Element : dot/dash request A8B5.7/.6 accepted
 Element --> Gap : element list ended (A85E.4 set)
 Gap --> Char : gap timer 36EE reached 2CD4
 Char --> Wait : end of text
 Wait --> Char : auto repeat after C3FE seconds
```

- Dot length 0x2CD0 (ms) = 51000 / (key speed x 7 + 255). Key speed 0xC0D2 is 0-255, so 200 ms (6 wpm) to 25 ms (48 wpm).
- Dash length 0x2CD2 = dot x 0xC3FF / 10 (Dot/Dash ratio 2.8-4.5 is stored x10).
- BK-IN delay 0x2CCC = dot x 0xC41C / 10.
- Gap between characters is 2 extra dots after the element's own trailing dot; a word space is 7 dots, or 6 when it follows a character.
- `^` in a message joins the neighbouring characters without a gap (for prosigns such as `^AR`).
- Morse table at 0xFFF9AD7C: `character, element, element, ..` where 1 = dot, 2 = dash; every byte >= 0x20 starts the next character; 0xFF ends the table. Lower-case letters are folded to upper case.

### VFO-state journal

The live VFO state is the 0x97-byte block at 0xD3BE. It is stored in the serial EEPROM as eight rotating records of 0xA0 bytes at EEPROM 0x1DE80 (0x97 state bytes plus a 16-bit write counter), and the number of the current record is the byte at EEPROM 0x1FBE0. Rotation spreads wear: only after the 16-bit counter overflows does the firmware move to the next record.

| RAM | Meaning |
|---|---|
| 0xA900 (0x99) | copy of what the EEPROM holds |
| 0xA999 (0x99) | candidate being settled or written; counter at 0xAA30 |
| 0xA8FF / 0xAA32 | target record / record named by the EEPROM index |
| 0x2CD8 | force commit now |
| 0x2CD9 | change waiting to settle |
| 0x2CDA | commit running |
| 0x2CDC / 0x2CDE | write offset / bytes left |

Every 100 ms the live block is compared with the candidate. A difference updates the candidate and restarts a 1.3 s settle timer; when it expires the commit writes 32-byte pieces, each first trimmed to the bytes that really differ, waiting for the EEPROM write time (0xDA28) between them. When a new record was used, the index byte is written last, so a power cut leaves the old record valid.

### RF power and protection

RF power is D/A channel 8. The set value 0xC2E1..0xC2E5 (one per band group, 0-255) is interpolated over {0, 25, 127, 255} into the four calibrated levels of the power class (0 HF, 1 50 MHz, 2 70 MHz, 3 144 MHz, 4 430 MHz) taken from the adjustment data 0xD46B, 0xD470, 0xD475, 0xD47A. While the tuner tunes, the fixed level 0xD4A7 is used instead. Then:

1. `sub_FFF19352` reduces it linearly between two A/D thresholds of the sensor on AN 0x88040 (read by `sub_FFF03CE4`);
2. if the temperature level is 4 or more (0xD5AA.7), it is multiplied by 0xD4AA/255;
3. it is never allowed below the calibrated minimum 0xD46B;
4. while the receiver is off (0xDA85 b6 clear, now and at the previous call), the output moves by only 1 step per call; in receive it is set directly;
5. in AM the carrier factor 0xD4AF/255 is applied.

D/A channel 9 is a companion level (three-point curve from 0xD4D1 per band filter group, against the same power scale); it is forced to 0 in receive (0xDA85 b6 set) and, below 74.8 MHz, with a tuner active.

### Temperature and fan

Once per second (or at once when TX/RX changes) `sub_FFF194A2` converts the A/D value AN 0x88044 (rises when hot) to a level 0-5 using separate threshold tables for HF/50/70 MHz (0xFFF88B28) and VHF/UHF (0xFFF88B40), each with a hysteresis value. Level to fan drive (0xFFF9AEA5): 0 = off, 1 = 0x73, 2 = 0xAD, 3 to 5 = 0xEF. The fan starts with 0xAD for 1 s. In transmit, and for 2 s after, levels 0-5 go through a second map at 0xFFF9AEB1 so that the fan always runs. Level 4 reduces RF power (0xD5AA.7); level 5 inhibits TX (0xD5AA.5).

### TX modulation source

Table 0xFFF9AE82, index = set item: 0 MIC (0x80), 1 ACC (0x40), 2 MIC+ACC (0xC0), 3 USB (0x20). The item is DATA OFF MOD (0xC31A) or DATA MOD (0xC31B) depending on the data-mode bit of the TX operating state. The result is four bytes for the IF DSP: 0x8D7D = external gain, 0x8D7F = mic gain, 0x8D80 = mic muted, 0x8D81 = external muted. The 1750 Hz burst, DTMF memory, the DTCS turn-off code, and DV data or tail without another request (0xDA7E/0xDA80 bits) mute both.

### Remote-control microphone (HM-151 type)

The microphone on the Main Unit connector sends a pulse-distance code captured by TPU0 (0x88110) in `isr_vec_104`. The timer runs at 12.288 MHz, so the period limits are:

| Period | Meaning |
|---|---|
| 300-500 us | bit 0 |
| 500-700 us | bit 1 |
| 900-1100 us | sync, accepted only after 3 to 8 zeros |

A frame is four 10-bit words. In each word bits 0 and 5 must be 0 (they separate the two data nibbles); the four resulting bytes are two code bytes followed by a repeat of both. A frame is used only if the repeat is equal. Without a valid frame for 100 ms the key code is cleared. The same microphone plugged into the controller head is decoded by the controller and arrives in status bytes 0xB5C6/0xB5C7. Both sources are merged into the key bitmap 0xAA3F-0xAA42 (rows 6-9 of the button matrix, see `M04_key_and_touch_dispatch.md`) and two PTT bits.

### Mute and speaker lines

`sub_FFF18D60` is the audio gate. It reduces everything to two decisions, "receiver open" and "audio muted", then drives the IF DSP mute (`sub_FFF138AF`), Main Unit lines 0x78D bits 4 and 2, the USB/ACC audio squelch line 0x78C.3 (set items ACC/USB output select 0xC314 and USB Audio SQL 0xC313), and the controller line 0xB1F2.5. DV mode uses its own rules in `sub_FFF18CB1` (Digital Monitor 0xC33E, DV Auto Detect 0xC342).

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| 0xA85E | keyer flags: b7 active, b6 sending, b5 repeat, b4 end of character, b2 gap running, b1 elements pending | `sub_FFF17D8D`, `sub_FFF17F05` |
| 0xA8A3 | CI-V CW ring: b7 active, b6 sending | `sub_FFF17DE2` |
| 0xA8B5 | element requests: b7 dot, b6 dash; b5/b4 busy | `sub_FFF17F05` |
| 0x078C, 0x078D | Main Unit output-latch image (USB/ACC routing, mic, speaker, audio gates) | `sub_FFF18649`, `sub_FFF18D60` |
| 0x0788 | front-end relay word: preamp/ATT, RX band-pass, band and mode bits | preamp/ATT bits written by `sub_FFF36740` |
| 0x3450-0x345C | last values written to the 12 D/A channels and the reference D/A | `sub_FFF365A3` |
| 0xAA33-0xAA37 | temperature level, fan start state, fan drive, last TX flag, run-on flag | `sub_FFF194A2` |
| 0xAA39 | mic gain after curve | `sub_FFF185E6` |
| 0xAA3C | current RF power D/A value before the AM factor | `sub_FFF190F0` |
| 0xAA3D, 0xD5B4-0xD5B6 | temporary mute length and state | `sub_FFF19602` |
| 0xAA45 | mic flags: b7 = no remote mic, b6 = line settled, b5 = settling | `sub_FFF19934`, `sub_FFF18AF5` |
| 0xAA46 | remote mic present on the controller | `sub_FFF19934` |
| 0xAA47/0xAA48, 0xAA49/0xAA4A | received key code and its repeat | `sub_FFF19A04` |
| 0xB1F1 | controller LEDs: b7 RX, b6 TX, b5 PBT, b4 RIT | `sub_FFF18B18` |
| 0xB1F2 | controller audio lines | several |
| 0xB980.4 | "control bytes changed, send them to the controller" | several |
| 0xD5A8 | b7 transmitting, b6 XFC monitoring, b4 keyed, b3 1750 Hz burst | `sub_FFF18BBE`, `sub_FFF18461` |
| 0xD5B0, 0xD5B1 | squelch open; audio un-muted | `sub_FFF18D60` |
| 0xD5BB, 0xD5BD | effective AF volume, RF gain (255 = full) | `sub_FFF18362`, `sub_FFF1871B` |

## Interfaces

- Calls the EEPROM driver `sub_FFF175AE` (read) and `sub_FFF1754D` (write), the serial D/A driver `sub_FFF365A3`, the IF-DSP parameter code (`sub_FFF13837`, `sub_FFF138AF`) and the controller link (`sub_FFF246FB`).
- Uses `sub_FFF1AB9A` / `sub_FFF1AB13` for all curves (see `M04_filter_fft_and_utility_library.md`).
- Set mode calls the recalculation functions directly when an item changes (for example `sub_FFF18062` after Dot/Dash Ratio).

## Open questions

- Resolved: `0xD5A9 b7` is sent by `dsp_send_rx_blanking` (`0xFFF138C8`) as IF DSP command `0x01` bit 0 (`0x11816004 b0`: "receive blanking: hold IF and AGC in reset", `if_dsp/host_command_link.md`). `0xD5A9 b1` (overload flag, suppressed for 50 ms after `tx_sequencer` `0xFFF4184B` sets `b0`) is NOT sent to the IF DSP; its only reader is `0xFFF36404` (`M08_meters_frontend_priority_memopad.md`), which forces the frontend preamp/ATT byte (`0x0784`) to 0 while overload is active.
- The physical part behind A/D channels 0x88040 (power derating) and 0x88044 (fan) is inferred from use only. The first may be supply voltage or a second sensor.
- D/A channels 6, 10 and 11 are written straight from adjustment bytes 0xD520, 0xD53F, 0xD540; their analogue function is not known.

## Functions

- **`0xFFF17D3C`** `keyer_memory_stop` (`sub_FFF17D3C`) — If a keyer memory is active (0xA85E.7), clears the active and sending bits, calls the keyer output release at 0xFFF17B50 and requests a display redraw. [high]
- **`0xFFF17D5D`** `keyer_civ_ring_reset` (`sub_FFF17D5D`) — Empties the CI-V CW text ring: read and write index = 0, free count = 64, and drops the active/sending bits of 0xA8A3. [high]
- **`0xFFF17D8D`** `keyer_memory_service` (`sub_FFF17D8D`) — Periodic step of the memory keyer. Expires the gap timer, sends the next character while "sending" is set, and otherwise restarts the memory (`sub_FFF17B95(0)`) once 0xC3FE seconds have passed on the 100 ms timer 0x3708. While `sub_FFF36DD6` reports a blocking condition the timer is held at the limit, so the repeat starts immediately afterwards. [high]
- **`0xFFF17DE2`** `keyer_civ_ring_service` (`sub_FFF17DE2`) — Periodic step for CW text received over CI-V. Takes the next byte of the 65-byte ring at 0xA85F, treats `^` as "no gap", space as a 7-dot word gap (6 after a character), and other bytes as Morse characters followed by a 2-dot gap. Stops and resets the ring when it is empty. The main body is the shared chunk at 0xFFF17F4A. [high]
- **`0xFFF17DFC`** `keyer_gap_expired` (`sub_FFF17DFC`) — Clears the "gap running" bit 0xA85E.2 once timer 0x36EE reaches the gap length 0x2CD4. [high]
- **`0xFFF17E1C`** `keyer_memory_next_char` (`sub_FFF17E1C`) — Feeds the memory keyer. When no gap is running it either issues the next dot/dash of the current character or fetches the next byte of the message (pointer 0x654, index 0xA85C, length 0xA85D) with the same `^` and space rules as the ring. At the end of the text it stops, or resets the 100 ms timer for auto-repeat if 0xA85E.5 is set. [high]
- **`0xFFF17EDE`** `keyer_start_gap` (`sub_FFF17EDE`) — Starts a silent gap of R1 dot lengths: 0x2CD4 = n x dot, timer 0x36EE = 0, gap flag set. [high]
- **`0xFFF17F05`** `keyer_next_element` (`sub_FFF17F05`) — If the element generator is idle (0xA8B5 bits 5 and 4 clear), reads the next element through pointer 0x658 and requests a dot (0xA8B5.7) or a dash (0xA8B5.6). Any other value means the character is complete: clears "elements pending" and sets the end-of-character bit 0xA85E.4. [high]
- **`0xFFF18013`** `morse_lookup` (`sub_FFF18013`) — Finds an ASCII character in the Morse table 0xFFF9AD7C, folding a-z to A-Z. Returns a pointer to its element list (1 dot, 2 dash) or 0 when the character has no code. [high]
- **`0xFFF18043`** `keyer_calc_dot_time` (`sub_FFF18043`) — Computes the dot length 0x2CD0 = 51000 / (key speed x 7 + 255) in ms, that is 6 to 48 wpm. [high]
- **`0xFFF18062`** `keyer_calc_dash_time` (`sub_FFF18062`) — Computes the dash length 0x2CD2 from the dot length and the Dot/Dash Ratio item 0xC3FF (tenths). [high]
- **`0xFFF18082`** `keyer_calc_bkin_delay` (`sub_FFF18082`) — Computes the semi break-in hold time 0x2CCC from the dot length and the BK-IN delay 0xC41C (tenths of a dot). [high]
- **`0xFFF180A2`** `vfo_state_load` (`sub_FFF180A2`) — Reads the record index from EEPROM 0x1FBE0 (values above 7 become 0), loads that 0x99-byte record, and copies it to the saved copy, the candidate and the live VFO state 0xD3BE. Clears the journal state. [high]
- **`0xFFF1811E`** `vfo_state_autosave_step` (`sub_FFF1811E`) — State machine of the journal. Idle: every 100 ms compares the live state with the candidate and starts a commit after 1.3 s without change, or at once when forced. Committing: when the EEPROM is ready, writes the differing part of the next 32-byte piece, and finally the record index if the record changed. [high]
- **`0xFFF1825F`** `vfo_state_start_commit` (`sub_FFF1825F`) — Starts a commit if the candidate differs from the saved copy: increments the 16-bit write counter 0xAA30, moves to the next of the 8 records when the counter wraps to 0, and arms a 0x99-byte write. [high]
- **`0xFFF182B7`** `vfo_state_flush` (`sub_FFF182B7`) — Blocking save used at shutdown and after resets. Finishes any running commit, then forces a new one and waits for it. [high]
- **`0xFFF182DB`** `vfo_state_mark_saved` (`sub_FFF182DB`) — Declares the present live state as already saved by copying it to the saved copy and the candidate, so no EEPROM write follows. [high]
- **`0xFFF1830A`** `levels_init` (`sub_FFF1830A`) — Clears the upper flags of 0xAA3A and the RF power shadow 0xAA3C, then loads the band-dependent TX level byte. [high]
- **`0xFFF1832D`** `hardware_refresh` (`sub_FFF1832D`) — Main TX/RX hardware update. If 0xD5AB.5 is set, clears it and runs in order: preamp/attenuator relays (`sub_FFF36740`), tone decoder, RTTY decoder, D/A 0-3, microphone lines, D/A 6, D/A 10/11, LEDs and speaker lines. If 0xD5AB.2 is set it also moves the reference D/A (0x880C0) toward REF Adjust x 4 by at most 127 counts per call (chunk 0xFFF188D4). [high]
- **`0xFFF18362`** `af_volume_to_dsp_level` (`sub_FFF18362`) — Converts the effective AF volume 0xD5BB into the two DSP levels 0x2CE0 and 0x2CE2 through the volume curve. Both are equal because the two correction functions do nothing. [high]
- **`0xFFF18384`** `af_volume_curve` (`sub_FFF18384`) — Volume curve: limits the input to 1-254, subtracts 1 and interpolates {0,92,253} to {0,255,503}. Returns the result (0-503). [high]
- **`0xFFF183A9`** `af_level_trim_a` (`sub_FFF183A9`) — Returns its 16-bit argument unchanged; a place-holder for a correction of the first AF level. [high]
- **`0xFFF183B3`** `af_level_trim_b` (`sub_FFF183B3`) — Identity function for the second AF level; same empty correction hook as 0xFFF183A9. [high]
- **`0xFFF183BD`** `beep_level_update` (`sub_FFF183BD`) — Sets the DSP beep level 0x89C0 from Beep Level 0xC2B5, limited by the volume when Beep Level Limit 0xC2B6 is on. [high]
- **`0xFFF183D3`** `sidetone_level_update` (`sub_FFF183D3`) — Sets the CW sidetone level 0x89C1 from Side Tone Level 0xC3FC and its limit switch 0xC3FD. [high]
- **`0xFFF183E9`** `level_limit_by_volume` (`sub_FFF183E9`) — R1 = level, R2 = limit switch. When the switch is on and the AF volume is above 0x60, multiplies the level by the 8.8 factor table 0xFFF88908[volume], keeping at least 1 for a non-zero input, so beeps stop getting louder with the volume knob. [high]
- **`0xFFF18420`** `acc_usb_output_curve` (`sub_FFF18420`) — Maps a 0-255 output level to {0,100,150} at {0,128,255}. [high]
- **`0xFFF18437`** `acc_usb_output_level_update` (`sub_FFF18437`) — Sets the ACC/USB output level 0x8D7E from the AF level (0xC315) or the IF level (0xC316) depending on the ACC/USB Output Select item 0xC314; 0 while `sub_FFF4382A(0)` is true (an alternate audio user). [high]
- **`0xFFF18461`** `tx_modulation_source_update` (`sub_FFF18461`) — Chooses the TX audio source and writes the four DSP bytes 0x8D7D, 0x8D7F, 0x8D80, 0x8D81. In TX it first handles the special cases that must mute the inputs: 1750 Hz tone burst in FM, DTMF memory (0xDA80 b1), DTCS turn-off code (0xDA80 b9), a DV data transmission or DV tail without any other request (0xDA7E b3, b5, b6), and voice memory (0xDA80 b2) or auto-reply playback, which keep the mic gain 0xC0D1. A DATA jack PTT (0xDA80 b12) opens the external input with DATA MOD Level. Otherwise it applies MIC / ACC / MIC+ACC / USB from the DATA OFF MOD or DATA MOD item with their level curves. In RX it keeps the microphone open only for VOX (0xC0D0.7 with 0xC41E, MIC selected, data mode off) or for the voice recorder screens 0x38/0x3C, which use their own gain 0xC111. In adjustment mode (0xD5B7 = 1) the microphone is always open. [high]
- **`0xFFF185E6`** `mic_gain_curve_update` (`sub_FFF185E6`) — Stores the mic gain R1 converted by {0,128,255} to {0,188,255} in 0xAA39. [high]
- **`0xFFF18603`** `mic_gain_set_raw` (`sub_FFF18603`) — Stores R1 as mic gain 0xC0D1; used by the adjustment/service code. [high]
- **`0xFFF1860C`** `is_mic_modulation_source` (`sub_FFF1860C`) — Returns 1 if the modulation item for the current TX mode (data on or off) includes the microphone. [high]
- **`0xFFF18649`** `external_modulation_routing_update` (`sub_FFF18649`) — Sets latch 0x78D bits 7 (USB modulation path, needs 0xDAE0 = USB audio active) and 6 (DATA jack path), and flag 0xAA3A.4 for 9600 bps FM on the DATA jack when "96 bps mode" 0xC325 is on. [high]
- **`0xFFF1871B`** `rf_gain_from_knob_update` (`sub_FFF1871B`) — Computes RF gain 0xD5BD. The outer knob value 0xB1EC works as RF gain if the RF/SQL item is RF+SQL, or AUTO in SSB/CW/RTTY; positions 0-0x65 give (v-1) x 255 / 101, higher positions and all other cases give 255. [high]
- **`0xFFF1876A`** `tone_decoder_update` (`sub_FFF1876A`) — Programs the receive tone detector. In FM receive it starts CTCSS detection (frequency table 0xFFF885F6, index 0xD5F6), or DTCS (code table 0xFFF8867C, index 0xD5F7, polarity from 0xD5F3.0), or the code being tried by the tone scan (0xC101/0xC102). Otherwise it stops the detector. During a weather channel sample (0xDB6D), or when 0xBF34 (weather mode) and 0xBF36 are both set, it starts the 1050 Hz weather alert detector `sub_FFF40769` instead. [high]
- **`0xFFF18866`** `rtty_decoder_update` (`sub_FFF18866`) — When receiving in RTTY/RTTY-R it starts the software FSK decoder of the Main CPU (`sub_FFF396C9`, mark 2 = 2125 Hz, shift 0 = 170 Hz) if the decoder owner byte 0x88F0 is 0; if it is not 0 (1 tone decoder, 2 the RTTY decoder itself already running) it only sets 0xD5AB.5 again, so in RTTY receive the refresh repeats. When the mode, TX state, a blank channel or a sample (`sub_FFF4382A`) no longer allows it, it stops the decoder if 0x88F0 is 2. [high]
- **`0xFFF188B6`** `reference_dac_init` (`sub_FFF188B6`) — Initialises the on-chip D/A unit: DACR 0x1F, DADR0 = 0x200 (mid-scale) with shadow 0x345C, then enables output 0, which trims the reference oscillator. [high]
- **`0xFFF1892A`** `tx_band_bias_dacs_update` (`sub_FFF1892A`) — Writes D/A channels 0, 1, 2 and 3 from the adjustment bytes 0xD45C, 0xD45E, 0xD45D and 0xD45F in transmit and 0 in receive. Channels 0 and 1 are active below 74.8 MHz, channel 2 above, channel 3 always. In adjustment mode channel 3 gets the driver bias 0x88FB, and with 0x2C10 = 1 only the item being adjusted stays on among channels 0-2. Probably PA bias currents. [med]
- **`0xFFF189E9`** `mic_af_out_lines_update` (`sub_FFF189E9`) — Sets the microphone-connector lines for the MIC AF Output item 0xC2D7 on both units (latch 0x78D bits 5/3 and controller byte 0xB1F2 bits 4/3), taking into account whether a remote mic is present and its line has settled. [med]
- **`0xFFF18A74`** `mic_af_out_lines_init` (`sub_FFF18A74`) — Start-up version of the same line setup, using the raw "remote mic present" inputs 0xB5B9.3 and 0xD961.1, followed by a forced latch write. [med]
- **`0xFFF18AF5`** `mic_line_settle_service` (`sub_FFF18AF5`) — About 3 ms after the mic line was switched (0xDA00 > 5 at 0.5 ms), changes state bit 0xAA45.5 to .6 and requests a hardware refresh. [high]
- **`0xFFF18B18`** `front_leds_update` (`sub_FFF18B18`) — Builds LED byte 0xB1F1: TX/RX LED green when the squelch is open (0xD5B0) or XFC monitoring is on, red in transmit, and the PBT or RIT ring LED according to the function of the dual encoder (`sub_FFF212A4`). All off in clone mode. [high]
- **`0xFFF18BBE`** `is_xfc_monitor_open` (`sub_FFF18BBE`) — Returns 1 while XFC monitoring (0xD5A8.6, listening on the transmit frequency) forces the receiver open: only in receive and not while the frequency record is inhibited (0xB1C9), during tuner tuning (0xDA92.7, 0x8912.7) or a scope sweep (0x08F9). [high]
- **`0xFFF18C06`** `controller_backlight_apply` (`sub_FFF18C06`) — Copies LCD Contrast, LCD Backlight and Key Backlight (0xC326-0xC328) into display-map bytes 0xB1F6, 0xB1F5, 0xB1F4 and asks for transmission. [high]
- **`0xFFF18C26`** `controller_backlight_default_and_flush` (`sub_FFF18C26`) — Sends mid-scale contrast and lights (0x80) before the settings are loaded and pumps the controller link until everything has gone out. [high]
- **`0xFFF18C60`** `controller_backlight_user_and_flush` (`sub_FFF18C60`) — Sends the user's contrast and light settings and waits for the link to finish. [high]
- **`0xFFF18C80`** `voice_squelch_active` (`sub_FFF18C80`) — Thin wrapper that returns `sub_FFF125CA()` (IF DSP command `0x01 b2`, voice-squelch detector active). Used by the audio gate and scan engine. [high]
- **`0xFFF18C84`** `voice_squelch_open` (`sub_FFF18C84`) — Returns IF DSP status bit 0x42E.5 (voice squelch open from `voice_squelch_detector`, `if_dsp/demodulators_noise_reduction.md`), which opens the audio gate while the voice squelch is running. [high]
- **`0xFFF18C93`** `is_rx_mode_dv` (`sub_FFF18C93`) — Returns 1 if the receive operating state 0xD5F2 has mode 8 (DV). [high]
- **`0xFFF18CA3`** `is_dv_digital_signal` (`sub_FFF18CA3`) — Returns DV status bit `0xE9E2.7` (digital squelch open from `digital_squelch_evaluate` `0xFFF44226`, `M10_dv_callsigns_and_reception.md`), used to separate digital from analogue signals in DV mode. [high]
- **`0xFFF18CB1`** `dv_audio_gate_decide` (`sub_FFF18CB1`) — Decides the audio gate in DV mode. Writes "receiver open" to *R1 and "muted" to *R2 from squelch state 0xD5B0, XFC monitoring, digital signal status, the Digital Monitor item (0xC33E: 0 auto, 1 digital, 2 analog) and DV Auto Detect 0xC342. [high]
- **`0xFFF18D60`** `audio_gate_update` (`sub_FFF18D60`) — Combines squelch 0xD5B0, XFC monitoring, tone squelch, DV gate, temporary mute, recorder screens and monitor functions into the final mute and "open" state and drives the DSP mute, latch lines 0x78D.4/.2, the USB/ACC squelch line 0x78C.3 and controller audio line 0xB1F2.5. `0xD5B1` keeps the un-muted decision for CI-V `15 05` (`0xFFF0AE59`) and QSO logging (`0xFFF6F186`). [high]
- **`0xFFF18F4B`** `cw_sidetone_state_update` (`sub_FFF18F4B`) — Switches the CW sidetone key (`0x89C2 b6` -> IF DSP cmd `0x00 b21`, `sub_FFF05D04`/`sub_FFF05D15`) while keyed in CW or CW-R; uses the TX state record 0xD5F8 when break-in is on and the operating record 0xD5EA when it is off. Then follows the tone flag and updates 0xAA3A bits 7-5 (chunk `0xFFF18FC0`). [high]
- **`0xFFF18FA0`** `tx_tone_flag_edge` (`sub_FFF18FA0`) — Watches 0xDA7E.1 and, when it changes, copies it to 0x8D84 and requests a DSP parameter update. [high]
- **`0xFFF190A8`** `rf_power_table_build` (`sub_FFF190A8`) — Rearranges the four 5-byte adjustment rows (0xD46B minimum, 0xD470, 0xD475, 0xD47A maximum) into 16-bit curves 0x2CE4[power class][4]. [high]
- **`0xFFF190F0`** `rf_power_dac_update` (`sub_FFF190F0`) — Computes the RF power D/A channel 8 as described above: set value or tune level, sensor derating, temperature reduction, minimum limit, slew, AM factor. In adjustment mode the raw value 0xD5BC is used. [high]
- **`0xFFF1922B`** `power_derating_thresholds_build` (`sub_FFF1922B`) — Builds the start and end A/D thresholds per power class (0x2D16, 0x2D0C) from a 10-byte row of 0xFFF9AE87 selected by the model variant 0xAF1D bits 5/4 plus trims 0xD508/0xD509, converted to 10-bit counts at 3.3 V full scale. Resets the filter. [med]
- **`0xFFF192AF`** `power_derating_levels_update` (`sub_FFF192AF`) — When the requested power or the power class changes, sets the derating end points: 0x2D28 = requested power, 0x2D26 = the request scaled to the middle of the upper two calibration levels. [med]
- **`0xFFF19305`** `power_derating_thresholds_select` (`sub_FFF19305`) — Copies the thresholds of the current power class to 0x2D22/0x2D24, the x-axis of the derating line. [high]
- **`0xFFF1932F`** `derating_adc_hysteresis` (`sub_FFF1932F`) — Holds the lowest A/D reading in 0x2D20 and lets it rise only when the input is more than 5 counts above; returns the filtered value. [high]
- **`0xFFF19352`** `rf_power_apply_derating` (`sub_FFF19352`) — Reads the sensor through `sub_FFF03CE4`, filters it and returns the RF power R1 after linear derating between the two thresholds. [high]
- **`0xFFF1938A`** `dac9_power_axis_build` (`sub_FFF1938A`) — Builds the x-axis for D/A 9: three calibrated power values (minimum, middle, maximum) per power class at 0x2D2E. [high]
- **`0xFFF193BA`** `dac9_curves_build` (`sub_FFF193BA`) — Calls the axis builder and expands the 4 x 3 adjustment bytes at 0xD4D1 (one row per band group) into 16-bit curves at 0x2D4C. [high]
- **`0xFFF193E0`** `dac9_level_update` (`sub_FFF193E0`) — Computes D/A channel 9 from the present RF power value and the band-group curve, limited to 255. It is 0 in receive (0xDA85 b6 set), and also below 74.8 MHz while tuner flags 0xB1CA.6/.5 or 0x893B are set. In adjustment mode (except item 0x4B) it is the test drive level 0x88FA. [med]
- **`0xFFF1948C`** `fan_control_init` (`sub_FFF1948C`) — Clears the five fan-state bytes 0xAA33-0xAA37 and the 1 s evaluation timer. [high]
- **`0xFFF194A2`** `fan_and_overheat_control` (`sub_FFF194A2`) — Temperature control described above: A/D 0x88044 to level 0-5 with hysteresis, fan drive 0xAA35 with kick start and 2 s run-on after TX, RF power reduction at level 4 and TX inhibit at level 5. [high]
- **`0xFFF195F8`** `temporary_mute_clear` (`sub_FFF195F8`) — Clears the temporary audio mute flag 0xD5B4. [high]
- **`0xFFF19602`** `temporary_mute_start` (`sub_FFF19602`) — Mutes the audio for at least R1 ms (stored in 0xAA3D): sets 0xD5B4-0xD5B6, restarts the timer and requests a DSP update. Used when switching bands, modes or recorder playback. [high]
- **`0xFFF19636`** `temporary_mute_service` (`sub_FFF19636`) — Ends the first phase of the mute after 0xAA3D ms (with a DSP update) and the audio gate after 40 ms in total. [high]
- **`0xFFF19687`** `rx_blanking_clear` (`sub_FFF19687`) — Clears blanking flag 0xD5A9.7 (IF DSP cmd `0x01 b0`, hold IF and AGC in reset) and sends the state to the DSP; called at session start. [high]
- **`0xFFF19693`** `rx_blanking_start` (`sub_FFF19693`) — While receiving, starts a blanking period of R1 ms by setting 0xD5A9.7 (IF DSP cmd `0x01 b0`) and presetting timer 0xD9FE to 30 - 2 x R1; an already running longer period is kept. [high]
- **`0xFFF196CB`** `rx_blanking_service` (`sub_FFF196CB`) — Ends blanking (`0xD5A9.7` / IF DSP cmd `0x01 b0`) when timer 0xD9FE reaches 30 (0.5 ms units) or as soon as the set leaves receive, and tells the DSP. [high]
- **`0xFFF196F3`** `speaker_phones_select_update` (`sub_FFF196F3`) — Chooses the audio destination from Speaker Out item 0xC2D6 and the plug-detect flags 0xD5AC.7/.5: latch 0x78D.1 on the Main Unit, 0xB1F2.7 and .6 on the controller. [med]
- **`0xFFF19765`** `tx_monitor_line_update` (`sub_FFF19765`) — Sets controller line 0xB1F2.1 when the microphone is not muted (`sub_FFF12671` = 0) and the last transmit monitor level sent to the DSP is above 0 (`sub_FFF12680`), so the controller knows that the TX monitor is audible. [med]
- **`0xFFF197B1`** `acc_mod_level_apply` (`sub_FFF197B1`) — Converts ACC MOD Level 0xC317 with the curve {0,128,255} to {50,100,200} for the TX source selection (shared chunk 0xFFF1979A). [high]
- **`0xFFF197BC`** `data_mod_level_apply` (`sub_FFF197BC`) — Same curve as the ACC level, applied to DATA MOD Level 0xC318. [high]
- **`0xFFF197DE`** `usb_mod_level_apply` (`sub_FFF197DE`) — Converts USB MOD Level 0xC319 with the curve {0,128,255} to {0,100,150} (chunk 0xFFF197C7). [high]
- **`0xFFF197E9`** `tx_band_level_update` (`sub_FFF197E9`) — Loads 0xAA3B with the adjustment byte 0xD4B4[band group] of the present band segment and flags the TX level parameters as changed. [high]
- **`0xFFF19816`** `dac6_update` (`sub_FFF19816`) — Writes adjustment byte 0xD520 to D/A channel 6 when it differs from the shadow. [med]
- **`0xFFF19830`** `dac10_11_update` (`sub_FFF19830`) — Writes adjustment bytes 0xD53F and 0xD540 to D/A channels 10 and 11 when changed. [med]
- **`0xFFF19861`** `is_voice_record_screen` (`sub_FFF19861`) — Returns 1 while one of the voice recording screens 0x36, 0x38 or 0x3C is open; the receiver audio is muted there. [med]
- **`0xFFF1987A`** `rx_overload_flag_update` (`sub_FFF1987A`) — In receive, sets 0xD5A9.1 (read by `0xFFF36404` to force preamp/ATT `0x0784` to 0) while A/D 0x88060 is above 0xD8, except during the first 50 ms after switching (`0xD5A9.0` set by `tx_sequencer` `0xFFF4184B` with timer 0xD9FC). [high]
- **`0xFFF198C6`** `remote_mic_init` (`sub_FFF198C6`) — Clears key bitmap, code and PTT bytes and prepares TPU channel 0 (0x88110) for input capture with interrupt vector 104 at priority 3, capture stopped. [high]
- **`0xFFF19934`** `remote_mic_service` (`sub_FFF19934`) — Follows the remote mic input 0xD961.1 (low = plugged: starts capture; high: stops capture and clears the key code), decodes frames while plugged, and merges the Main Unit code (0xAA47/48) and the controller code (0xB5C6/C7) into the key bitmap 0xAA3F-0xAA42 and the PTT bits 0xAA43.7/0xAA44.7. PTT is suppressed by PTT Lock 0xC2C0 or weather mode (0xBF34). [high]
- **`0xFFF19982`** `remote_mic_capture_enable` (`sub_FFF19982`) — Clears the receive state and starts TPU0 capture and interrupt 104. [high]
- **`0xFFF199C4`** `remote_mic_capture_disable` (`sub_FFF199C4`) — Stops TPU0, its interrupt and the input buffer of the mic line. [high]
- **`0xFFF199F0`** `remote_mic_code_clear` (`sub_FFF199F0`) — Zeroes the received key code 0xAA47/0xAA48 so that a key held while unplugging is released. [high]
- **`0xFFF19A04`** `remote_mic_frame_decode` (`sub_FFF19A04`) — Turns the four 10-bit words at 0x2D64 into bytes, rejects the frame if a separator bit is set or the two halves differ, and releases the key bits (keeping bit 7) after 100 ms without a frame. [high]
- **`0xFFF19BE6`** `isr_remote_mic_capture` (`isr_vec_104`) — TPU0 capture interrupt. Classifies the measured period as 0, 1 or sync with floating-point limits, collects 39 bits after a sync (three words of 10 bits and one of 9, to which a 0 is appended), sets "frame ready" 0xB981.1, and aborts on overflow or an invalid period. [high]
- **`0xFFF19D51`** `remote_mic_frame_abort` (`sub_FFF19D51`) — Drops the frame in progress: restarts the timer count, clears the "receiving" bit and the leading-zero counter. [high]
- **`0xFFF19D6B`** `energy_to_log_level` (`sub_FFF19D6B`) — Logarithm by comparison for the RTTY tuning display: converts a 32-bit energy to 0-255 through 51 thresholds spaced by a factor of 1.25 (about 1 dB per step of 5). [high]
