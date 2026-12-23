# IF DSP link: command builder, status poll, voice audio and firmware update

The IF DSP (TMS320C6745) does all signal processing of the radio: filters, demodulators, AGC, modulator, noise reduction, tones and beeps. It keeps no settings. The Main CPU translates every user setting and operating state into 23 command words and sends those that changed. This file documents the Main CPU side; the DSP side and the meaning of each bit are in `if_dsp/host_command_link.md`.

There are two connections between the chips:

1. a bit-banged 32-bit serial link for commands and status (all of the control);
2. an I2C bus with DMA that carries 8 kHz voice audio blocks for the SD card recorder and player.

The same serial link is used to rewrite the DSP firmware during an update.

## How it works

### Serial link

| Port pin | Direction | Function |
|---|---|---|
| P8.0 | out | clock |
| P8.1 | out | data to the DSP |
| P8.2 | in | data from the DSP |
| P8.3 | out | frame sync for sending |
| P8.4 | out | frame sync for receiving |
| P8.6 | in | from DSP GPIO GP7[6]: "page written" during an update, 10 ms audio clock in normal operation |
| P9.7 | out | set high before an update (goes to DSP GP7[8], inferred) |

A word has 32 bits, most significant bit first, command code in the top byte, no checksum. `dsp_send_word`: wait until the spacing timer (interrupt flag 124, 0x8707C) has expired, 3 empty clocks, sync pulse of one clock, 32 data bits, 1 clock, restart the spacing timer with 0x3D. The spacing protects the receive FIFO of the DSP, which has no overflow check.

### Building commands

```mermaid
flowchart LR
 S["settings and state (0xC0xx..0xD6xx)"] -->|"0xD5AB bit 6"| B[dsp_build_commands]
 B --> N["new words 0x474-0x4CC"]
 N --> C["dsp_send_changed: compare"]
 O["last sent 0x4D0-0x528"] --> C
 C --> W[dsp_send_word]
```

Any code that changes a relevant setting only sets 0xD5AB bit 6. The main loop then calls `dsp_build_commands`, which recalculates all words from scratch. This makes the DSP state independent of the order of user actions.

Slots in the two arrays (4 bytes each) in this order: 00, 01, 20 or 21, 22, 23, 24, 25, 27, 40, 41, 42, 43, 48, 49, 4A, 4B, 4C, 4D, 4E, 4F, 61, 62, 6B.

| Code | Field = source | Power-on word |
|---|---|---|
| 00 | see the flag table below | 0000 0106 |
| 01 | b4 IF instead of AF on ACC/USB = 0xC314; b3 use the RX HPF/LPF of word 4F instead of the tone control, set if the mode has an HPF/LPF setting (table 0xFFF98268, second byte) and its bass and treble 0xC2F5/0xC2FA are flat or absent; b2 voice-squelch detector = `sub_FFF1F38B`; b1 CW tuning measurement = 0x284; b0 receive blanking = 0xD5A9 b7, the DSP holds IF and AGC in reset. The builder only carries b0 over; `dsp_send_rx_blanking` (0xFFF138C8) sets and sends it at once | 0100 0000 |
| 20 | twin PBT filter: edges 0x3484 and 0x3486 in Hz (limited to ±8000) divided by 25; b23 filter shape, b22 sideband | 2002 986C |
| 21 | fixed filter: bandwidth 0x3488 / 50 Hz, or 10 + (bandwidth - 500) / 500 for the wide modes; shift 0x348A / 5 Hz in b11 and up; b10 shape, b9 sideband | - |
| 22 | byte 2 TX mode, byte 1 RX mode (table below), b4-5 CW rise time 0xC400, b0-3 SSB transmit bandwidth (setting 0xC309.. selected by WIDE/MID/NAR 0xC0D6, 0xC0D7) | 2200 0003 |
| 23 | byte 1 RF gain 0xD5BD, b0-3 AGC time constant index (`sub_FFF04C49` of 0xC17E) | 2300 FF08 |
| 24 | noise blanker: byte 0 level 0xC414, byte 1 width 0xC416, b16-19 depth 0xC415 | 2400 0000 |
| 25 | manual notch, built by `dsp_notch_word` | 2500 0000 |
| 27 | byte 1 IF gain by band and preamplifier state (calibration 0xD50A-0xD50D), byte 0 band calibration 0xD461.. (no reader of byte 0 was found in the DSP) | 2700 8080 |
| 40 | nibbles RX bass, RX treble (0xC2F5.., 0xC2FA..), TX bass, TX treble (0xC2FF.., 0xC304..), 5 = flat; byte 2 speech compression 0xC413 | 4000 5555 |
| 41 | b8-14 CW pitch (0xC0D3 - 300) / 5; b7 twin peak filter 0xC40B; b2-3 RTTY mark 0xC40C; b0-1 shift 0xC40D | 4100 0000 |
| 42 | byte 2 beep level 0x89C0, byte 1 sidetone 0x89C1, byte 0 volume 0xD5BB | 4200 0000 |
| 43 | byte 2 beep frequency / 10 Hz from the beep generator 0x89BF while 0x89C2 b5 is set, else 0 = off; the duration byte is always 0 (until stopped) | 4300 0000 |
| 48 | speech: language and voice 0x36E0-0x36E2, phrase number, level 0xC3EC. Sent on request (0x36E8), not on change | 4800 0000 |
| 49 | VOX: byte 2 gain 0x376A, byte 1 anti-VOX 0x376C; the DSP's audio delay (b0-1) is always sent as 0 | 49FF 0600 |
| 4A | byte 0 mic gain 0x8D7F, byte 1 ACC/USB output level 0x8D7E, byte 2 ACC/USB modulation level 0x8D7D | 4A00 0000 |
| 4B | recorder: b23 play into the transmitter, b22 / b21 record TX / RX (0x11AF1 = 2 / 1), byte 1 playback level | 4B00 0000 |
| 4C | noise reduction level 0xC417 or DR copy 0xC418 | 4C00 0000 |
| 4D | transmit monitor level 0xC2B4 if the monitor is on | 4D00 0000 |
| 4E | CW pitch for the tuning measurement | 4E00 0000 |
| 4F | RX HPF/LPF of the mode while word 01 b3 is set: b5-9 HPF index 0xC2E7.. (n x 100 Hz, 0 = through), b0-4 LPF index 0xC2EE.. (n x 100 Hz; 25 is sent as 0 = through) | 4F00 0000 |
| 61 | byte 2 CTCSS number (`ctcss_dsp_index`; 0x34 for the weather alert), b9 DTCS polarity, b0-8 DTCS code from table 0xFFF8867C | 6100 0000 |
| 62 | DTMF digit 0x8D97, b4 = tone on (0x8D98 bits 6 and 5) | 6200 0000 |
| 6B | sensitivity test, service mode items 0x56 and 0x57 only: target 0x1F there, 0x0B otherwise; b1 start | 6B00 0000 |

Flags of command 00:

| Bit | Source | Bit | Source |
|---|---|---|---|
| 23 transmitter | 0xDA85 b4 (output of the transmit sequencer 0xFFF4184B) | 11 demodulated audio on the tone output | RX mode group is RTTY (feeds the RTTY decoder through A/D unit 2) |
| 22 receiver | 0xDA85 b6 | 10 AF open | set by the squelch code, only carried over here |
| 21 sidetone key | 0x89C2 b6 | 9 IF blanking | 0xD5B4 and 0xD5B6 |
| 20-17 tone encode/decode | CTCSS/DTCS state, set with word 61 | 8 AGC on | time constant index not 0 |
| 16 CW key | 0xAA3A b7 | 7 fast AGC | scanning (0xC101 b7) and similar |
| 15 RTTY mark/space | 0xAA3A b6 | 6 manual notch | 0xC0D8 = 2 |
| 14 noise blanker | 0xC0CF b1 | 5 level measurement without audio | 0x8F9, band scope sweep running |
| 13 noise reduction | `sub_FFF1ED5E` | 4 TX envelope | 0xDA85 b2 |
| 12 auto notch | 0xC0D8 = 1 | 3 / 2 / 1 / 0 | 1750 Hz burst 0xAA3A b5 / mic mute 0x8D80 / ACC/USB modulation input mute 0x8D81 / DTCS turn-off 0x8D84 |

Which functions exist in which mode comes from the capability table 0xFFF985F9 (3 bytes per mode group): byte 1 b7 twin PBT, b6 50 Hz filter steps, b5 500 Hz filter steps, b4 noise blanker, b3 noise reduction, b2 auto notch, b1 manual notch, b0 CW auto-tune; byte 2 b7 voice squelch.

Mode codes (table 0xFFF98628, then `dsp_mode_code`):

| Radio mode | Code | DSP mode | Radio mode | Code | DSP mode |
|---|---|---|---|---|---|
| LSB | 0 | 1 | RTTY-R | 5 | 5 |
| USB | 1 | 0 | AM | 6 | 0x0A |
| CW | 2 | 2 | FM | 7 | 0x0C; 0x0B with filter 2 or 3; 0x0D for 9600 bps data |
| CW-R | 3 | 3 | DV | 8 | 0x10 |
| RTTY | 4 | 4 | WFM | 9 | 0x0F (receive); 0 for transmit |

So DSP mode 0x0C is normal FM (filter 1) and 0x0B is FM with the narrower filters. `if_dsp/host_command_link.md` inferred it the other way round; the table on this side decides it.

### Reading status

`dsp_poll_status` clocks up to 7 words out of the DSP. Every word is stored at `0x42C + 4 * (top nibble)`:

| Top nibble | Stored at | Content |
|---|---|---|
| 0 | 0x42C | flags: VOX, voice squelch, sidetone envelope, beep |
| 1 | 0x430 | receive meter b16-25, block counter byte 1, FM noise byte 0 |
| 2 | 0x434 | transmit meter: speech compression |
| 7 | 0x448 | CW tuning error |
| 8 | 0x44C | sensitivity test; decoded to 0x8D87-0x8D89 in service mode |
| 15 | 0x468 | version digits |

Reading stops after a meter word, since the DSP sends one only when nothing else is waiting. After a mode change or a switch between receive and transmit two extra polls (0x8D8E) discard old meter values. Each new block counter value puts the noise byte into the squelch filter (`sub_FFF34B9F`), repeated up to 9 times if polls were missed, so the squelch timing does not depend on the main loop speed.

Version: command E0 with bit 0 = 0 or 1 selects one of two strings; the answer (nibble 15) is kept at 0x46C and 0x470. At most 20 words are read; 0x8D86 = 1 means asked, 2 means answered.

### Firmware update of the DSP

`sub_FFF06567` receives the update from the PC and uses three functions: `dsp_update_begin` sends E1 and waits for P8.6 high; `dsp_update_send_page` sends 256 words `A0pp oodd` (page in b16-26, offset in byte 1, data in byte 0, b27 = last page), then waits for P8.6: up to 10 ticks for a normal page, 200 ticks for the last one (ticks of 100 ms); `dsp_command_init` gives a restarted DSP all settings again.

PC packets on this path (after removing the `FE .. FD` frame): type 0x00 = page data (flag, page number, 256 bytes), 0x01 = expected checksum, 0x0F = end. `0F 00` waits 2 s and restarts the whole radio by watchdog; `0F` with any other byte restarts only the IF DSP (P9.2 low for 260 ms, wait for P8.6, `dsp_command_init`, both version strings read again; 0xFFF0644B).

### Voice audio over I2C

The DSP is I2C slave 0x55. A block is 160 bytes = 80 samples of 16 bits = 10 ms. The DSP toggles P8.6 every block; `audio_pace_poll` runs in the timer interrupt and starts one playback and one record transfer on each edge.

| | Playback (SD card to DSP) | Recording (DSP to SD card) |
|---|---|---|
| I2C unit | RIIC1 (0x88320), address byte 0xAA | RIIC0 (0x88300), address byte 0xAB |
| DMA | DMAC1, 0xD7C6 to ICDRT, 160 bytes | DMAC2, ICDRR to 0xD866, 157 bytes; the last 3 by software because of NACK and stop |
| End interrupt | vector 199 | vector 200 |
| Queue (external RAM) | 0x0700ECDC, 350 entries of 163 bytes `{id, seq u16, 160 data}` = 3.5 s | 0x0701EBBA, 803 entries of 164 bytes `{0, id, seq u16, 160 data}` = 8 s |
| Read / write index | 0x0701CBB6 / 0x0701CBB8 | 0x0703EE26 / 0x0703EE28, full flag 0x0703EE2A |

Every recorded block is also written byte-swapped to a ring of 50 blocks (0.5 s) at 0x693E.

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| 0x474-0x4CF / 0x4D0-0x52B | new / last sent command words | 0xFFF1244D, 0xFFF13422 |
| 0x42C-0x46B | received status words by top nibble | 0xFFF1366C |
| 0x46C, 0x470 | DSP version strings | 0xFFF1374C |
| 0x8D85 | force sending word 22 again | 0xFFF13422 |
| 0x8D86 | version state | 0xFFF1374C |
| 0x8D8A, 0x8D8B, 0x8D8C, 0x8D8D | TX on, RX on, not-transmit-request, special DV/data condition | 0xFFF1268F |
| 0x8D8E | extra status polls to discard | 0xFFF1366C |
| 0x8D8F | 0 during the first transmission of all words | 0xFFF1244D |
| 0x2CC2 | last receive block counter, 0xFFFF = none | 0xFFF1366C |
| 0x8D90, 0x2CC4 | id and sequence number for recorded blocks | 0xFFF13CC3 |
| 0x8D91, 0x2CC6 | id and sequence number of the block being played | 0xFFF13AB3 |
| 0x8D92, 0x8D93, 0x8D94 | recording queue on, audio link on, last level of P8.6 | 0xFFF13CC3, 0xFFF13E1D |
| 0x11AF1, 0x11AF2, 0x11AF3 | recorder source (1 RX, 2 TX), playback requested, playback running | 0xFFF13AB3 |
| 0x116A6 | write index of the 50-block ring | 0xFFF13CC3 |
| 0x8C028, 0x8C048, 0x8C029 | port 8 output, port 8 input, port 9 output | 0xFFF13837, 0xFFF13E1D |

## Interfaces

- Called from the main loop `sub_FFF28C7C`, start-up `sub_FFF1B9B1`, power-off code, beep code and update code.
- Users of the status words: S-meter and squelch (`sub_FFF34BE3`), compression meter (`sub_FFF3563C`), VOX, CW tuning, RTTY decoder (`sub_FFF0EA34`).
- Calls helper functions `sub_FFF18437`, `sub_FFF18461`, `sub_FFF18649` (ACC/USB/mic levels and mutes) before building.
- DTCS: `dtcs_golay_encode` is used by the sub-audible tone decoder of the Main CPU (`sub_FFF40970`); for transmission the DSP makes the code word itself.

## Open questions

- Whether P9.7 is really the DSP pin GP7[8] can only be checked on the schematic.

## Functions

- **`0xFFF1244D`** `dsp_command_init` (`sub_FFF1244D`) — Sets the power-on value of all 23 command words, fills the "last sent" copy with 0xFF so that every word differs, sends them all, then clears the status words and the audio sequence numbers. Used at start and after a DSP update. [high]
- **`0xFFF125CA`** `dsp_voice_squelch_on` (`sub_FFF125CA`) — Returns bit 2 of the last sent word 01: the voice-squelch detector is running. [high]
- **`0xFFF125D9`** `dsp_is_ssb_tx_compressed` (`sub_FFF125D9`) — True if the DSP is transmitting (word 00 b23) in SSB (TX mode 0 or 1) with speech compression not 0; only then the compression meter is valid. [high]
- **`0xFFF125FB`** `dsp_is_cw_tx` (`sub_FFF125FB`) — True if the DSP is not receiving (word 00 b22 = 0) and its transmit mode is CW or CW-R. The caller then reads the sidetone envelope bit. [high]
- **`0xFFF12613`** `dsp_is_rtty_rx` (`sub_FFF12613`) — True while receiving with RX mode 4 or 5; enables the RTTY decoder and the tuning indicator. [high]
- **`0xFFF1262B`** `dsp_is_rtty_tx` (`sub_FFF1262B`) — True while not receiving with TX mode 4 or 5; enables the RTTY transmit shift register. [high]
- **`0xFFF12643`** `dsp_is_fm_rx` (`sub_FFF12643`) — True while receiving with an FM-type mode (0x0B, 0x0C, 0x0D or 0x10); only then the noise value is used for the squelch. [high]
- **`0xFFF12663`** `dsp_is_9600_rx` (`sub_FFF12663`) — True if the RX mode byte is 0x0D (9600 bps data), which needs other squelch thresholds. [high]
- **`0xFFF12671`** `dsp_mic_muted` (`sub_FFF12671`) — Returns bit 2 (mic mute) of the last sent word 00. [high]
- **`0xFFF12680`** `dsp_monitor_on` (`sub_FFF12680`) — True if the last sent transmit monitor level (word 4D) is above 0; together with the mic mute it decides about the monitor indication bit 0xB1F2 b1. [high]
- **`0xFFF1268F`** `dsp_build_commands` (`sub_FFF1268F`) — If 0xD5AB bit 6 is set, recalculates all command words from the settings and operating state as described in the tables above and sends the changed ones. Selects word 20 (twin PBT) or 21 (fixed filter) by the capability table, limits the filter edges, and handles special cases: CW auto-tune, WFM, 9600 bps data, playback into the transmitter and service mode. [high]
- **`0xFFF126F2`** `dsp_update_begin` (`sub_FFF126F2`) — Starts the DSP firmware update: sets P9.7, sends E1000000, waits without time-out until the DSP raises P8.6, and returns 0. [high]
- **`0xFFF1272E`** `dsp_update_send_page` (`sub_FFF1272E`) — Sends one 256-byte flash page as 256 words A0/A8 with page number, offset and byte, then waits for P8.6. Returns 1 on time-out (1 s, or 20 s for the last page, where the DSP checks and copies the image). [high]
- **`0xFFF127AF`** `ctcss_dsp_index` (`sub_FFF127AF`) — Converts the radio's CTCSS index (51 tones, 0-50) to the DSP table order and returns it: tone 50 becomes 24 and indices 24-49 move up by one. [high]
- **`0xFFF127C3`** `dsp_mode_code` (`sub_FFF127C3`) — Converts mode, "narrow" flag and direction into the DSP mode byte (table above) and returns it; chooses 0x0D when the 9600 bps option 0xC325 and data mode are active, and SSB for transmit in WFM. [high]
- **`0xFFF1281D`** `dsp_notch_word` (`sub_FFF1281D`) — Builds and returns the 24-bit payload of word 25 for the manual notch: position from the notch knob (0-255, centre 0x80) times 4 (8 in AM) around 1500 Hz in SSB and RTTY, around the CW pitch in CW, or around 4 units (20 Hz) above the carrier in AM, unit 5 Hz; adds the sign bit (b23) and inverted width `(2 - 0xC19A[group]) & 3` (b17-16). Mirrored for the reverse sideband. [high]
- **`0xFFF133E1`** `dsp_send_flags` (`sub_FFF133E1`) — Sends word 00 if it changed. A change of the transmitter or receiver bit requests 2 extra status polls; bit 9 (IF blanking) is cleared after sending because it is a pulse. [high]
- **`0xFFF13422`** `dsp_send_changed` (`sub_FFF13422`) — Compares words 00 to 62 (21 slots, all except 48 and 6B) with the last sent copy and sends the different ones in slot order; word 48 is sent when 0x36E8 is set, word 6B only in service mode when its start flag 0x88F8 is set or items 0x56/0x57/0x61/0x67 are entered or left. A change of the RX mode while not transmitting, or of the TX mode while not receiving, discards two meter words (0x8D8E = 2); the S-meter filter is restarted (`sub_FFF19693`(5)) only when the RX mode also changes class (table 0xFFF98617: SSB/CW/RTTY, AM, FM/DV) and neither mode is WFM. [high]
- **`0xFFF13669`** `dsp_recv_word_thunk` (`sub_FFF13669`) — Branch to `dsp_recv_word`, returning the received 32-bit word. [high]
- **`0xFFF1366C`** `dsp_poll_status` (`sub_FFF1366C`) — Reads up to 7 status words, stores them by type, feeds FM noise values to the squelch filter and clears the meter that does not belong to the current direction. [high]
- **`0xFFF1374C`** `dsp_read_version` (`sub_FFF1374C`) — Asks for version string 0 (E0000000) and reads up to 20 words until the answer comes; stores it at 0x46C and sets 0x8D86 to 2. Default digits are "0". [high]
- **`0xFFF137C6`** `dsp_read_version_2` (`sub_FFF137C6`) — Same for version string 1 (E0000001), result at 0x470, but 0x8D86 is set to 1 and not to 2 when the answer comes. [high]
- **`0xFFF13837`** `dsp_send_word` (`sub_FFF13837`) — Sends one 32-bit word: waits for the minimum spacing, clocks, sync pulse, 32 bits through `sub_FFF017D1`, restarts the spacing timer. [high]
- **`0xFFF13887`** `dsp_recv_word` (`sub_FFF13887`) — Pulses the receive frame sync P8.4, clocks in one 32-bit word from P8.2 and returns it. [high]
- **`0xFFF138AF`** `dsp_set_af_open` (`sub_FFF138AF`) — Sets or clears bit 10 (AF unmute) of word 00 and sends it at once, so that the squelch opens without waiting for the command builder. [high]
- **`0xFFF1391E`** `dsp_af_is_open` (`sub_FFF1391E`) — Returns bit 10 of the last sent word 00; the recorder uses it to pause while the squelch is closed. [high]
- **`0xFFF1392D`** `audio_i2c_init` (`sub_FFF1392D`) — Sets up DMAC1 and DMAC2, their end interrupts (priority 3) and the two I2C units RIIC1 (playback) and RIIC0 (recording) for the voice audio blocks. [high]
- **`0xFFF13AA0`** `audio_link_enable` (`sub_FFF13AA0`) — Sets the remembered level of P8.6 to 0xFF, which matches neither state, and turns the link on (0x8D93 = 1), so the first poll already starts a block. [high]
- **`0xFFF13AB3`** `audio_play_block_start` (`sub_FFF13AB3`) — If playback is requested and the queue is not empty: copies the next 160-byte block to 0xD7C6, remembers its id and sequence number, starts the I2C write to address 0xAA and lets DMAC1 send the block (playback running, 0x11AF3 = 1). The request flag 0x11AF2 is cleared in either case, also when the queue is empty. [high]
- **`0xFFF13BB8`** `audio_play_dma_end_isr` (`isr_vec_199`) — DMAC1 end interrupt: waits for the last byte, sends the I2C stop condition and clears the status flags. [high]
- **`0xFFF13C0B`** `audio_record_block_start` (`sub_FFF13C0B`) — Starts the I2C read from address 0xAB and lets DMAC2 receive 157 bytes to 0xD866. [high]
- **`0xFFF13CC3`** `audio_record_dma_end_isr` (`isr_vec_200`) — DMAC2 end interrupt: reads the last three bytes with NACK and stop condition, appends the block with id and sequence number to the recording queue if recording is on (sets the full flag when the queue is full), and writes a byte-swapped copy to the 50-block ring. [high]
- **`0xFFF13E1D`** `audio_pace_poll` (`sub_FFF13E1D`) — Called by the 0.5 ms timer interrupt (vector 111): on every edge of P8.6 starts one playback and one recording block. Switched off by 0x8D93 = 0 or 0xDAE6. [high]
- **`0xFFF13E5E`** `audio_play_queue_not_empty` (`sub_FFF13E5E`) — Returns true when the read and write indices of the playback queue differ. [high]
- **`0xFFF13E6E`** `audio_clear_play_id` (`sub_FFF13E6E`) — Clears the id 0x8D91 of the played block; used when the player jumps or changes file. [high]
- **`0xFFF13E78`** `audio_clear_play_seq` (`sub_FFF13E78`) — Clears the sequence number 0x2CC6 of the played block. [high]
- **`0xFFF13E82`** `audio_clear_record_seq` (`sub_FFF13E82`) — Clears the sequence number 0x2CC4 at the start of a recording. [high]
- **`0xFFF13E8C`** `audio_get_play_id` (`sub_FFF13E8C`) — Returns the id of the block being played. [high]
- **`0xFFF13E95`** `audio_get_play_seq` (`sub_FFF13E95`) — Returns the sequence number of the block being played; the player calculates the shown time from it. [high]
- **`0xFFF13EC8`** `audio_get_record_seq` (`sub_FFF13EC8`) — Returns the number of blocks recorded so far (10 ms each). [high]
- **`0xFFF13F05`** `dtcs_golay_encode` (`sub_FFF13F05`) — Builds and returns the 23-bit DTCS code word: 9-bit code plus the fixed bits 0x800 as 12 data bits, then 11 Golay check bits with generator 0xC75. [high]
