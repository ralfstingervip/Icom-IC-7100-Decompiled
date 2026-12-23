# Transmit sequencer, time-out timers, SEND lines, external tuner control and VOX

This part decides when the radio really transmits. Another routine (`sub_FFF41339`, previous part) collects every reason to transmit (microphone PTT, CI-V, VOX, CW break-in, SEND inputs, voice memory, DTMF, DV data) into one 16-bit request word. The code here applies the time-out timers, runs an 8-state sequencer that switches receiver, relays, power stage and modulation one after the other with the right delays, drives the SEND outputs and the band relays, and tells all other subsystems that transmission started or ended.

It also contains the low-level side of the external antenna tuner: the two-wire START/KEY handshake (AH-4 type) and the inverted 9600 baud software UART for the serial tuner type. The protocol of the serial tuner is in `M01_operating_helpers.md`.

## How it works

### Request word

`0xDA7A` is the collected request, `0xDA7C` the request after the time-out logic, `0xDA7E` the previous one, `0xDA80` the last one that was not 0, `0xDA82` the one that started this transmission. `0xDA8E` is the request plus the DV hold bits and is used by the collector.

| Bit | Source (from `sub_FFF41339`) | Bit | Source |
|---|---|---|---|
| 15 | CI-V `1C 00` (0xD5A8 b5) | 7 | not used by the collector; ignored by the time-out test |
| 14 | VOX | 6 | DV: end of transmission still running |
| 13 | CW break-in | 5 | DV: automatic data transmission |
| 12 | DATA jack PTT (A/D input 0x88066 below 0x137) | 4 | microphone PTT of the controller (0xB5B9 b1) |
| 11 | SEND input of the TX band (P35 or P36) | 3 | DV transmitter not yet finished |
| 10 | second PTT line, P37 | 2 | voice memory transmission |
| 9 | FM with DTCS: turn-off code after release, at most 180 ms | 1 | DTMF memory |
| 8 | tuner asks for a carrier | 0 | RTTY memory |

### Sequencer

`tx_sequencer` (0xFFF4184B) runs once per main loop pass. The state is 0xDA84. Table 0xFFF875B8 holds two functions per state: first for "no request", second for "request". Each returns the next state; a change restarts the 0.5 ms counter 0xD9FC. The output byte of each state comes from 0xFFF9CC43 and goes to 0xDA85, from where all other code takes it.

| State | Outputs 0xDA85 | No request | Request |
|---|---|---|---|
| 0 receive | 40 | stay | 1 |
| 1 receiver off | 80 | 7 | 2 after 3.5 ms |
| 2 power stage on, no envelope | B0 | 7 | 3 after 3.5 ms + TX delay |
| 3 transmit | BE | CW: 4 while the DSP envelope is up, else 5; other modes: 6 | stay |
| 4 CW envelope decays | BC | 5 when the envelope is 0 or after 20 ms | 3 |
| 5 CW, envelope is 0 | B0 | 7 after 2 ms | 3 |
| 6 tail of other modes | B0 | 7 after 5 ms | 3 |
| 7 all off | 00 | 0 after 3.5 ms | 1 |

Output bits: 7 "transmitting" (copied to 0xD5A8 b7), 6 receiver on, 5 monitor and display allowed, 4 transmitter hardware on, 2 envelope on (IF DSP word 00 b4), 1 and 3 used by other parts only. The TX DELAY settings 0xC2BA-0xC2BE add 0, 3, 8, 13, 18 or 23 ms (table 0xFFF9CC4F in 0.5 ms), so the total time to state 3 is 7, 10, 15, 20, 25 or 30 ms, which matches the menu texts OFF, 10-30 ms.

```mermaid
stateDiagram-v2
 0 --> 1: request
 1 --> 2: 3.5 ms
 2 --> 3: 3.5 ms + TX delay
 3 --> 6: released
 3 --> 4: released, CW envelope up
 3 --> 5: released, CW
 4 --> 5
 5 --> 7: 2 ms
 6 --> 7: 5 ms
 1 --> 7: released
 2 --> 7: released
 7 --> 0: 3.5 ms
```

In states with bit 5 the hardware bits 4, 2 and 1 are removed when transmission is inhibited: 0xB1C9 set (see Key data), 0xB1CB b7 (first 0.8 s after power-up) in LSB, USB or AM, or too much audio on the DATA jack in 9600 bps mode (IF DSP status word 0 b3). In the last case the TX LED blinks with 150 ms.

At the start of a transmission the sequencer also stops scan, tone scan, weather sampling, CW auto tune, keypad entry, RX>CS and name windows, and closes menu pages (or remembers to do so in 0xDA8D while the SD card is busy). At the end it cancels XFC side effects and restores the receive state.

### Time-out timers

- **Setting "Time-Out Timer" (0xC2BF):** limits 180, 300, 600, 1200, 1800 s from 0xFFF8D124. During the last 10 s the remaining seconds are shown with a beep every second. After the limit 0xDA87 = 2 blocks transmission until all requests are gone.
- **DV repeater limit:** only in DV mode with duplex on (use through a repeater). 570 s after the start beep pattern 0x19 sounds; 20 s later (at 590 s) beep 0x1A sounds and transmission is stopped at once (0xE9E6 b7), followed by a 5 s post-stop interval (phase 3). This keeps an over under 10 minutes.

### SEND lines

Latch 0x78C holds three active-low outputs: b0 (HF/50 MHz band SEND), b1 (VHF/UHF SEND), b2 (second PTT line, probably the microphone connector of the main unit). Each line is also an input: P35, P36, P37. When the radio transmits for another reason it pulls the lines, but never the one that is itself the source. After releasing a line, `sub_FFF4050A` makes the input ignore it for a short time. VSEND Select (0xC30F) decides which line is used: 0 = b0 for all bands, 1 = b1 for bands above 0x1B (430 MHz), 2 = b1 for bands above 0x16 (144 MHz and up).

### Receive path lines

`band_relay_update` (0xFFF41ED8, stored by IDA as a tail of the sequencer) writes port C and PH3 from 0xDA85. While b6 (receiver on, state 0) is set, PC2 and one of PC3/PC4/PC5 are high; in every other state all four are low. They are therefore receive paths, not transmit paths. The path number is byte 0 of the 16-byte record at 0xFFF873D4: 0 = PC3 for bands 0-22 (below 74.8 MHz), 1 = PC4 for bands 23-27 (74.8-400 MHz), 2 = PC5 for band 28 (400 MHz and up). PH3 = transmitter on (b4 while b6 is 0). When the line of the band goes on it blanks the receiver for 2 ms, when it goes off for 5 ms, and starts time-out B with 0x31; the new levels are written when interrupt flag 123 (time-out B) is set.

### External tuner, two-wire type (AH-4 style)

P54 is the START output, P53 the KEY input (low = tuner asks for a carrier). Flags in 0xDA92: b7 tuning, b6 abort in progress, b5 "through" pulse requested, b4 last result good, b3 START active, b2 long pulse, b1 recovery time, b0 KEY level.

| 0xDA96 | Function | Action |
|---|---|---|
| 0 | FFF42760 | KEY already low: fail. Else START for 500 ms, go to 1 |
| 1 | FFF4278F | START ended and KEY never went low: fail. KEY low: request a carrier (request bit 8), go to 3 |
| 2 | FFF427A6 | entry used when the tuner itself pulls KEY: request a carrier, go to 3 |
| 3 | FFF427CB | wait until the START pulse ends |
| 4 | FFF427DB | wait for KEY high, carrier off |
| 5 | FFF427FE | 52 ms later: KEY high = success (F0), low = 6 |
| 6 | FFF4281B | 252 ms later: fail (F1) |

F2 = aborted. A START pulse of 72 ms (0x12 ticks of 4 ms) sets the tuner to "through"; after every pulse 0.8 s must pass. With "Tuner (PTT Start)" on, a tuning cycle is started by PTT when the frequency is more than 1 % away from the last tuned one (0xB00 / 0xB08).

### Serial tuner line

Transmit: P54 through DMA channel 0. Ten bytes with the level of bit 4 are prepared at 0xDAD6 (inverted: start bit = high) and written to the port 5 output register at each compare match of TPU6 (1280 counts of 12.288 MHz = 104.2 us = 9600 baud). Receive: the code expects the bytes of the Sub CPU's 9600 baud input in `FD` frames (see `../sub_cpu/main_link_and_system.md`); `sub_FFF3E27F` puts them in the 60-byte ring 0xDA98. A frame starts with a byte B0-EF and ends with A0-AF. This path is dead in this firmware: nothing sets the flag 0xD982 b0 that turns the Sub CPU's receiver on, and the parser also needs 0x8912 b1, which is never set. The tuner answers only through the level of P53.

### VOX

The IF DSP detects speech. `vox_poll` reads its status word 0 (b5 VOX active, b4 anti-VOX active) and makes the request flag 0xDB69 b5. The flag is blocked during the first 20 ms and for 200 ms after the last anti-VOX indication. Hold time (VOX delay) is applied by the request collector.

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| 0xDA7A-0xDA82, 0xDA8E | request words, see above | FFF4184B, FFF41339 |
| 0xDA84 / 0xDA85 | sequencer state / output bits | FFF4184B |
| 0xDA86 b7 | TX LED blink phase during DATA overload | FFF41E05, read in FFF18B18 |
| 0xDA87, 0xDA88 | time-out state (0 off, 1 running, 2 expired), last shown second | FFF41F9C |
| 0x370C | time-out counter, 100 ms | FFF41F9C, timer ISR FFF3FE06 |
| 0xE9C8, 0x3FC8 | DV repeater limit: phase 0-3, seconds left | FFF41F9C, FFF5062F |
| 0xB1C9 | frequency record inhibited, copy of 0x782 b5: blank memory, scope sweep point out of range, or transmitting where 0xFFF0E62F does not allow it | 0xFFF35D9B |
| 0xB1CB b7 | front end still in the start-up phase, ends after 800 ms | 0xFFF362FF, 0xFFF362DD |
| 0xDA89-0xDA8B, 0xDA8C | last written levels of the receive paths PC3-PC5 and of PH3 (transmitter), 0xFF = unknown | 0xFFF41ED8 |
| 0xDA8D | close menus when the SD card is free | FFF4184B |
| 0x78C / 0x79C | output latch image: wanted / last sent | FFF421AC, sender FFF36573 |
| 0x8912 | serial tuner flags (b7 link in use, b6 tuning, b2 frame complete) | FFF42629 |
| 0xDA92-0xDA96 | two-wire tuner flags, "AH-4 type present" (0xDA93 b7), "any tuner" (0xDA94 b6), lamp (0xDA94 b7), last blink kind, state | FFF42595, FFF42830 |
| 0xDA97 b7, 0xDAD6 (10) | software UART busy, bit buffer | FFF42BFE |
| 0xDA98 (60), 0xDAD4, 0xDAD5 | received tuner bytes, write and read index | FFF42CEB |
| 0xDB69 | VOX flags: b7 start-up, b6 anti-VOX hold, b5 keyed | FFF43173 |
| 0x376A, 0x376C | VOX gain and anti-VOX words for DSP command 49 | FFF43222 |
| 0xFFF875B8 / 0xFFF875F8 | function tables of the sequencer / the tuner | dumped |
| 0xFFF9CC43, 0xFFF9CC4F | state outputs, TX delay table | dumped |

Timer units (`isr_vec_111`, 0.5 ms tick): 0xD9FC-0xDA00 0.5 ms; 0xDA02-0xDA15 and 0x36EA-0x36F6 1 ms; 0xDA16-0xDA2A 2 ms; 0xDA2B-0xDA42 and 0x36F8-0x3702 4 ms; 0xDA43-0xDA5F and 0x3704-0x3706 10 ms; 0xDA61-0xDA77 and 0x3708-0x3712 100 ms.

## Interfaces

- Main loop `sub_FFF28C7C`: `sub_FFF41339` and `sub_FFF416F9` (requests), then `tx_sequencer`, `tuner_a_poll`, `tuner_lamp_update`, `vox_poll`.
- To the IF DSP: 0xDA85 feeds command word 00 (b23, b22, b4). To the Sub CPU: the transmit flag of the state frame. To the controller: PTT line bit 0xB1F2 b2.
- CI-V: tuner command `1C 01` (`sub_FFF09ECD`) and message `1C 00` on every change of the transmit state.

## Open questions

- The ring reader `tuner_rx_drain` never wraps its index at 60, while the writer does. After 60 received bytes it would read up to 196 bytes of other variables before it reaches the write index again. It looks like a bug, but it has no effect here because the ring is never filled (see "Serial tuner line").
- The connector of the P37 line.

## Functions

- **`0xFFF4184B`** `tx_sequencer` (`sub_FFF4184B`) — Runs the 8-state transmit/receive sequencer once per loop: updates the SEND outputs and the controller PTT line from the request word 0xDA7C, calls the state function from table 0xFFF875B8, derives the output byte 0xDA85 with protection masking, and on a TX start or end informs all other subsystems (stops scans, windows and menus, updates VFO selection, CI-V transmit message, relays, monitor bit 0xD5AC b2). Its tail at 0xFFF41ED8 switches the receive path lines on port C (from 0xDA85 b6) and PH3 (transmitter) with receiver blanking. [high]
- **`0xFFF41CF0`** `txs0_idle_stay` (`sub_FFF41CF0`) — State 0 without request (table entry 0xFFF875B8): returns its argument, so the radio stays in receive. [high]
- **`0xFFF41CF3`** `txs0_start` (`sub_FFF41CF3`) — State 0 with request (entry 0xFFF875BC): returns 1, receiver off. [high]
- **`0xFFF41CF6`** `txs1_abort` (`sub_FFF41CF6`) — State 1 when the request disappeared (entry 0xFFF875C0): returns 7, the all-off state. [high]
- **`0xFFF41CF9`** `txs1_wait_rx_off` (`sub_FFF41CF9`) — State 1 with request (entry 0xFFF875C4): returns 2 after 7 ticks of 0.5 ms, else returns R1. [high]
- **`0xFFF41D0C`** `txs2_abort` (`sub_FFF41D0C`) — State 2 without request (entry 0xFFF875C8): returns 7 because nothing was sent yet. [high]
- **`0xFFF41D0F`** `txs2_wait_tx_delay` (`sub_FFF41D0F`) — State 2 with request (entry 0xFFF875CC): returns 3 after 7 ticks plus the TX DELAY setting of the band group (0xC2BA + group, ticks from 0xFFF9CC4F), else returns R1. [high]
- **`0xFFF41D48`** `txs3_release` (`sub_FFF41D48`) — State 3 without request (entry 0xFFF875D0): returns the exit state, 6 for all modes except CW, 4 for CW while the sidetone envelope of the DSP (0x42E b7) is still up, 5 for CW when it is already 0. [high]
- **`0xFFF41D62`** `txs3_transmit_stay` (`sub_FFF41D62`) — State 3 with request (entry 0xFFF875D4): returns its argument, transmission continues. [high]
- **`0xFFF41D65`** `txs4_wait_cw_envelope` (`sub_FFF41D65`) — State 4 without request (entry 0xFFF875D8): stays until the CW envelope is finished or 40 ticks (20 ms) passed, then 5; if the mode is no longer CW it returns 6. [high]
- **`0xFFF41D93`** `txs4_resume` (`sub_FFF41D93`) — State 4 with a new request (entry 0xFFF875DC): returns 3, so fast CW keying does not run the whole sequence again. [high]
- **`0xFFF41D96`** `txs5_cw_tail` (`sub_FFF41D96`) — State 5 without request (entry 0xFFF875E0): returns 7 after 4 ticks (2 ms), else returns R1. [high]
- **`0xFFF41DA9`** `txs5_resume` (`sub_FFF41DA9`) — State 5 with a new request (entry 0xFFF875E4): returns to 3. [high]
- **`0xFFF41DAC`** `txs6_phone_tail` (`sub_FFF41DAC`) — State 6 without request (entry 0xFFF875E8): returns 7 after 10 ticks (5 ms) so that audio in the DSP is still sent, else returns R1. [high]
- **`0xFFF41DBF`** `txs6_resume` (`sub_FFF41DBF`) — State 6 with a new request (entry 0xFFF875EC): returns 3 without leaving transmit. [high]
- **`0xFFF41DC2`** `txs7_wait_tx_off` (`sub_FFF41DC2`) — State 7 without request (entry 0xFFF875F0): returns to receive (0) after 7 ticks (3.5 ms). [high]
- **`0xFFF41DD5`** `txs7_restart` (`sub_FFF41DD5`) — State 7 with a new request (entry 0xFFF875F4): returns 1, start of a new transmission. [high]
- **`0xFFF41DD8`** `is_data_9600_overload` (`sub_FFF41DD8`) — Returns 1 if the DATA jack modulation path is selected (0x79D b6), 9600 bps mode is on (0xAA3A b4) and the IF DSP reports b3 of status word 0 (its input level flag). Used to stop the carrier. [med]
- **`0xFFF41DFC`** `data_overload_blink_reset` (`sub_FFF41DFC`) — Clears the blink phase 0xDA86 b7 at session start. [high]
- **`0xFFF41E05`** `data_overload_blink` (`sub_FFF41E05`) — While transmitting with DATA overload toggles 0xDA86 b7 every 150 ms and requests a hardware refresh, which makes the TX LED blink; otherwise clears it. [high]
- **`0xFFF41E6D`** `send_line_band_change` (`sub_FFF41E6D`) — After a band change moves an active SEND output to the line that belongs to the new TX band according to VSEND Select 0xC30F: releases b0 and pulls b1 of latch 0x78C, or the other way round. [high]
- **`0xFFF41EC1`** `band_relay_state_reset` (`sub_FFF41EC1`) — Sets the last relay levels 0xDA89-0xDA8C to 0xFF, so that the next pass writes the port lines. [high]
- **`0xFFF41F9C`** `tx_timeout_control` (`sub_FFF41F9C`) — Takes the request word and returns the permitted one. Runs the Time-Out Timer (countdown display and beep 0x12 in the last 10 s, blocked state 0xDA87 = 2) and the 10-minute limit for DV through a repeater (0xE9C8 phases, beeps 0x19 and 0x1A). When a limit is reached it drops the CI-V PTT flag, keeps only the bits in mask 0x3E8 and stops tuning. [high]
- **`0xFFF421AB`** `tx_control_stub` (`sub_FFF421AB`) — Empty function called from the service-mode main loop. [high]
- **`0xFFF421AC`** `is_band_send_active` (`sub_FFF421AC`) — Returns true if the SEND output of band R1 is pulled in the last sent latch 0x79C (b1 for VHF/UHF as selected by 0xC30F, else b0; active low). [high]
- **`0xFFF421E2`** `band_send_set` (`sub_FFF421E2`) — Sets the SEND output of band R1 in latch image 0x78C: R2 = 1 pulls the line (bit cleared), 0 releases it. The caller sends the latch. [high]
- **`0xFFF42218`** `band_send_input` (`sub_FFF42218`) — Reads the external SEND input of band R1 (P36 if the band uses the VHF/UHF line, else P35) and returns 1 if high, 0 if pulled low. [high]
- **`0xFFF42595`** `tuner_detect` (`sub_FFF42595`) — At power-up: if Main Unit input 0xD961 b2 is low, a tuner is connected (0xDA94 b6); if also KEY (P53) is high it is the two-wire type (0xDA93 b7). [high]
- **`0xFFF425BE`** `tuner_flags_clear` (`sub_FFF425BE`) — Clears the "tuning" bits of both tuner types (0x8912 b7, 0xDA92 b7) at session start. [high]
- **`0xFFF425CF`** `is_tuner_unusable` (`sub_FFF425CF`) — Returns 1 on a blank channel, on bands above 0x15 (above 50 MHz range) or when no tuner was detected. [high]
- **`0xFFF425F8`** `is_two_wire_tuner` (`sub_FFF425F8`) — Returns 1 if the two-wire (START/KEY) tuner was detected at power-up, 0 for the serial type. [high]
- **`0xFFF42614`** `tuner_serial_init` (`sub_FFF42614`) — Sets the serial tuner to off and not tuning and resets its link frames. [high]
- **`0xFFF42629`** `tuner_serial_start` (`sub_FFF42629`) — Starts tuning with the serial tuner: switches it on, sets the tuning, link and request flags in 0x8912, requests a carrier (0xDA7A = 0x100) and stops everything else through the common code at 0xFFF4270F. [high]
- **`0xFFF4265D`** `tuner_serial_abort` (`sub_FFF4265D`) — If the serial tuner is tuning: aborts it, removes the carrier request and restores receive. [high]
- **`0xFFF42681`** `tuner_serial_poll` (`sub_FFF42681`) — Runs the serial tuner service and, when the tuning flag is gone while the link flag is still set, ends the cycle (carrier off, refresh). [high]
- **`0xFFF42697`** `tuner_wire_init` (`sub_FFF42697`) — Releases the START line of the two-wire tuner and resets its flags; KEY is assumed high. [high]
- **`0xFFF426A9`** `tuner_wire_start` (`sub_FFF426A9`) — Starts a tuning cycle with the two-wire tuner from state 0, unless an abort is still running. The second entry 0xFFF426BC starts in state 2 for a cycle requested by the tuner. The shared body at 0xFFF4270F stops keypad, scans, tone scan, voice and DTMF transmission, and forces the CW key down to make the carrier. [high]
- **`0xFFF426DA`** `tuner_wire_abort` (`sub_FFF426DA`) — Stops a running two-wire cycle: carrier off, refresh, and 0xDA92 b6 so that the state machine finishes cleanly. [high]
- **`0xFFF426FB`** `tuner_wire_through` (`sub_FFF426FB`) — Requests the short START pulse that sets the tuner to "through" (0xDA92 b5) and stores the present frequency as handled. [high]
- **`0xFFF42747`** `tuner_carrier_end` (`sub_FFF42747`) — Releases the forced CW key and refreshes the receive settings, DSP words and display (0xD5AB = F0). [high]
- **`0xFFF42760`** `tws0_begin` (`sub_FFF42760`) — Tuner state 0 (table 0xFFF875F8): returns 0xF1 if KEY is already low, 0xF2 if aborted, or starts the 500 ms START pulse once the recovery time is over and returns 1 (else returns R1). [high]
- **`0xFFF4278F`** `tws1_wait_key` (`sub_FFF4278F`) — Tuner state 1: if the START pulse ended without an answer returns 0xF1, else checks KEY like state 2. [high]
- **`0xFFF427A6`** `tws2_key_low` (`sub_FFF427A6`) — Tuner state 2: when KEY is low requests the carrier (unless aborting) and returns 3 (else returns R1). [high]
- **`0xFFF427CB`** `tws3_wait_start_end` (`sub_FFF427CB`) — Tuner state 3: returns 4 when the START pulse is over, else returns R1. [high]
- **`0xFFF427DB`** `tws4_wait_key_high` (`sub_FFF427DB`) — Tuner state 4: when KEY goes high removes the carrier request, restarts timer 0xDA31 and returns 5 (else returns R1). [high]
- **`0xFFF427FE`** `tws5_check_result` (`sub_FFF427FE`) — Tuner state 5: 52 ms after the end reads KEY and returns 0xF0 (matched) if high or 6 if low (else returns R1). [high]
- **`0xFFF4281B`** `tws6_fail_wait` (`sub_FFF4281B`) — Tuner state 6: waits 252 ms and returns 0xF1, not matched. [high]
- **`0xFFF42830`** `tuner_wire_poll` (`sub_FFF42830`) — Main service of the two-wire tuner: ends START pulses (72 or 500 ms) and the 0.8 s recovery, follows the KEY input, starts a cycle when the tuner itself pulls KEY and transmission is allowed, runs the state table 0xFFF875F8, evaluates the end codes 0xF0-0xF2 and performs the "through" pulse. [high]
- **`0xFFF42956`** `tuner_start_line` (`sub_FFF42956`) — Drives START (P54) high for the long pulse and restarts its timer 0xDA30. Two more entries: 0xFFF42962 = short pulse, 0xFFF4296E = line low and recovery time started. [high]
- **`0xFFF42998`** `tuned_frequency_reset` (`sub_FFF42998`) — Marks both records of the last tuned frequency (0xB00 two-wire, 0xB08 serial) as empty. [high]
- **`0xFFF429AC`** `tuner_ptt_start` (`sub_FFF429AC`) — Called when a transmission is requested: with "Tuner (PTT Start)" 0xC2C8 on, a usable tuner and a frequency that needs tuning it starts a tuning cycle of the right type first. [high]
- **`0xFFF42A00`** `is_retune_needed` (`sub_FFF42A00`) — Compares the present TX frequency with the last tuned one; returns 1 if they differ by more than 1 % or the tuner type byte changed. [high]
- **`0xFFF42A39`** `tuned_frequency_store` (`sub_FFF42A39`) — Stores tuner type (0xFF on a blank channel) and present TX frequency in the record of the active tuner. [high]
- **`0xFFF42A5B`** `tuned_frequency_record` (`sub_FFF42A5B`) — Returns the address of the last-tuned record: 0xB00 for the two-wire tuner, 0xB08 for the serial one. [high]
- **`0xFFF42A6F`** `tuner_lamp_update` (`sub_FFF42A6F`) — Decides the TUNE indicator 0xDA94 b7: off, on, or blinking with 252 or 500 ms, from the two-wire flags or, for the serial tuner, from display state 0x8911 through table 0xFFF9CC55; requests a redraw on a change. [high]
- **`0xFFF42B44`** `tuner_uart_init` (`sub_FFF42B44`) — Clears the busy flag 0xDA97 b7 and the ring indexes and, if R1 is not 0, also clears the bit buffer and sets up TPU6 (period 1280 counts, 9600 baud) and DMA channel 0 (memory to port 5, one byte per timer event) with its end interrupt 198. [high]
- **`0xFFF42BFE`** `tuner_uart_send_byte` (`sub_FFF42BFE`) — Sends one byte to the serial tuner: waits for the previous one, prepares 10 port values with inverted level (start, 8 data bits LSB first, stop) and starts DMA and timer. [high]
- **`0xFFF42CB5`** `isr_tuner_uart_done` (`isr_vec_198`) — DMA channel 0 end interrupt: clears the busy flag 0xDA97 b7 and stops TPU6. [high]
- **`0xFFF42CCD`** `tuner_rx_poll` (`sub_FFF42CCD`) — Branch into the loop of `tuner_rx_drain`; the entry used by the tuner service. [high]
- **`0xFFF42CEB`** `tuner_rx_drain` (`sub_FFF42CEB`) — Takes bytes from ring 0xDA98 and gives them to the frame collector until the ring is empty or a complete frame is waiting (0x8912 b2). The read index is not wrapped at 60, see open questions. [high]
- **`0xFFF42CFE`** `tuner_rx_byte` (`sub_FFF42CFE`) — Frame collector: a byte B0-EF starts a frame at 0x8917, A0-AF ends it; the finished frame is copied to 0x8927 with its length without the end byte in 0x8915, and 0x8912 b2 is set. [high]
- **`0xFFF43158`** `vox_init` (`sub_FFF43158`) — Sets the start-up block 0xDB69 b7, clears the other VOX flags and calculates the DSP levels. [high]
- **`0xFFF43170`** `vox_available_stub` (`sub_FFF43170`) — Always returns 1; the "VOX not available" branch in the caller is therefore never used. [high]
- **`0xFFF43173`** `vox_poll` (`sub_FFF43173`) — Builds the VOX result 0xDB69 b5 from the DSP flags "VOX active" and "anti-VOX active", with a 20 ms start-up block and a 200 ms anti-VOX hold. [high]
- **`0xFFF4320A`** `vox_level_curve` (`sub_FFF4320A`) — Converts a 0-255 setting (R1) with a 3-point curve (x = 0, 128, 255 at 0xFFF8D130) and the y table given in R2, returning the interpolated value. [high]
- **`0xFFF43222`** `vox_levels_update` (`sub_FFF43222`) — Converts VOX Gain 0xC419 and Anti-VOX 0xC41A (0, 128, 255 give 255, 43, 6) into the words 0x376A and 0x376C and requests a DSP update. Also the apply function of those settings. [high]
- **`0xFFF4325D`** `is_vox_keyed` (`sub_FFF4325D`) — Returns the VOX result 0xDB69 b5 to the request collector. [high]
