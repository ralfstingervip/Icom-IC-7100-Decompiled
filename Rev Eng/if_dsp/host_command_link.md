# Host command and status link

The Main CPU controls the IF DSP completely through 32-bit words on the serial port McASP1. Mode, filter widths, AGC, notch, noise reduction, VOX, tones, volumes and transmit/receive switching all arrive as command words. For every word sent, the DSP returns one status word with the S-meter, the VOX and squelch flags, the CW tuning error or the test results.

This file covers the interrupt handler and the command FIFO, the dispatch table with every command handler, the status words, the built-in sensitivity (SINAD) test, and the firmware update over the same link. The signal processing that the commands steer is described in the other files of this folder.

## How it works

```mermaid
flowchart LR
  H[Main CPU] -- 32-bit words, McASP1 --> I[isr_INT7]
  I -- 0x43 beep: at once --> B[beep oscillator]
  I -- all other words --> F[FIFO 256 words]
  F --> L[dsp_main_loop] --> T[table 0x11816898 by top byte] --> R[handler: store + apply]
  R --> C[command registers 0x11816000]
  S[status words 0x11816078] --> I -- EDMA ch 3 --> H
```

### Physical link

* McASP1, one 32-bit slot, external bit clock and frame sync (bit-banged by the Main CPU on P8.0–P8.4 with inter-word timer spacing, see `../main_cpu/M03_if_dsp_link.md`), serializer 1 transmit, serializer 2 receive.
* CPU interrupt 7 (event 0x3D) for both directions. `isr_INT7` tests RSTAT bit 5: set means a received word in RBUF2 (0x288); otherwise it is a transmit event, which is acknowledged in XSTAT bit 6.
* No checksum or framing byte: the frame sync delimits the word. The top byte is the command code.

### Receive path

1. Command 0x43 (beep) is executed inside the interrupt so that key beeps have no delay.
2. Command 0x48 (voice) sets the abort flag of the voice player in the interrupt and is then queued.
3. Every other word is pushed into the FIFO at 0x11817AB8 (256 words, no overflow check; one 0xDEADDEAD sentinel marks the write position).
4. The main loop pops words between audio frames and calls `table[word >> 24]`. Unknown codes point to `cmd_unused`.
5. Commands 0x20, 0x21 (filters) and 0x25 (notch) are expensive because they redesign filters. The loop only remembers the newest one and applies it when the FIFO is empty. This keeps the audio smooth while the user turns the PBT or notch knob.

Every handler keeps the previous word in a shadow array at 0x11816C98 and the current one in 0x11816000.

### Command words

| Code | Register | Content |
|---|---|---|
| 0x00 | 0x11816000 | on/off flags, see below |
| 0x01 | 0x11816004 | b0 receive blanking: hold IF and AGC in reset, b1 CW tuning measurement, b2 voice-squelch detector, b3 use RX HPF/LPF (0x4F) instead of tone control (0x40), b4 ACC/USB output carries the IF (12 kHz) instead of AF |
| 0x20 | 0x11816008 | filter with two edges (twin PBT): b0-8 and b9-17 edge positions, b22 sideband, b23 filter shape (0 sharp, 1 rounder) |
| 0x21 | 0x1181600C | fixed filter: b0-5 bandwidth index, b9 sideband, b10 sharp/soft shape, b11-23 signed shift |
| 0x22 | 0x11816010 | byte1 receive mode, byte2 transmit mode, b0-3 SSB TX bandwidth, b4-5 CW rise time |
| 0x23 | 0x11816014 | b0-3 AGC time constant index, byte1 RF gain |
| 0x24 | 0x11816018 | noise blanker: byte0 level, byte1 averaging time, b16-19 depth |
| 0x25 | 0x1181601C | manual notch: b0-9 offset, b16-17 width, b23 sign |
| 0x27 | 0x11816020 | byte1 IF gain (the Main CPU puts a band calibration value in byte0, which nothing here reads) |
| 0x40 | 0x11816024 | RX bass, RX treble, TX bass, TX treble nibbles (5 = flat), byte2 speech compression 0..10 |
| 0x41 | 0x11816028 | b0-1 RTTY shift, b2-3 RTTY mark tone, b7 twin-peak filter, b8-14 CW pitch 300 + 5·n Hz |
| 0x42 | 0x1181602C | byte0 AF volume, byte1 sidetone level, byte2 beep level |
| 0x43 | 0x11816030 | beep: byte2 × 10 Hz, byte1 duration (0 = until stopped) |
| 0x48 | 0x11816034 | voice phrase: byte0 level, b8-21 phrase number 1..189, b22-23 language |
| 0x49 | 0x11816038 | VOX: byte2 gain, byte1 anti-VOX, b0-1 audio delay (the Main CPU always sends 0) |
| 0x4A | 0x1181603C | byte0 mic gain, byte1 ACC/USB output level, byte2 ACC/USB modulation level |
| 0x4B | 0x11816040 | recorder: byte1 play level, b21 record RX, b22 record TX, b23 play into the transmitter |
| 0x4C | 0x11816044 | noise reduction level |
| 0x4D | 0x11816048 | TX monitor level |
| 0x4E | 0x1181604C | b0-6 CW pitch for the tuning measurement |
| 0x4F | 0x11816050 | RX HPF/LPF of the mode: b5-9 high-pass, b0-4 low-pass, index × 100 Hz (1..24), 0 or above 24 = through |
| 0x61 | 0x11816054 | byte2 CTCSS index 0..51 (52 = 0x34 is sent in weather reception and is valid only for the receive filter), b0-8 DTCS code, b9 DTCS polarity |
| 0x62 | 0x11816058 | DTMF digit, b4 on |
| 0x6B | 0x1181605C | sensitivity test: b1 start, b2-7 target |
| 0x80, 0x81 | 0x11816060/64 | stored only, no effect; the Main CPU never sends them |
| 0xA0-0xAF | 0x11816070 | update data: byte0 data, byte1 offset in page, b16-26 page, b27 last |
| 0xE0 | 0x11816068 | version request, b0 selects the string |
| 0xE1 | 0x1181606C | start firmware update |

Command 0x00 flags:

| Bit | Function | Bit | Function |
|---|---|---|---|
| 0 | send 134.4 Hz DTCS turn-off tone | 12 | auto notch |
| 1 | ACC/USB modulation input mute | 13 | noise reduction |
| 2 | mic mute | 14 | noise blanker |
| 3 | 1750 Hz tone burst | 15 | RTTY mark/space |
| 4 | TX RF envelope on | 16 | CW key |
| 5 | level measurement without audio (band scope sweep) | 17, 18 | DTCS (17) / CTCSS (18) reception, selects sub-audio filters |
| 6 | manual notch | 19 | DTCS encode |
| 7 | fast AGC | 20 | CTCSS encode |
| 8 | AGC on (0 = AGC off) | 21 | CW sidetone key |
| 9 | 4 ms IF blanking pulse (self-clearing) | 22 | receiver active |
| 10 | AF unmute (squelch open) | 23 | transmitter active |
| 11 | tone output carries the demodulated audio (detector output × 3, set in RTTY for the Main CPU's decoder) instead of the FM discriminator signal | | |

Mode codes in command 0x22: 0/1 SSB, 2/3 CW, 4/5 RTTY, 0x0A AM, 0x0B FM with the narrower filters, 0x0C normal FM, 0x0D 9600 bps FM data, 0x0F WFM receive (external demodulator), 0x10 DV; code 0 is USB and 1 is LSB. These names come from the Main CPU's mode table at 0xFFF98628 and `sub_FFF127C3` (see `main_cpu/M03_if_dsp_link.md`):

* 0x0D skips voice filters, produces 48 kHz audio and has its own TX monitor, which fits 9600 bps data.
* 0x0F takes audio straight from the input and has no demodulator, which fits broadcast WFM demodulated by an analog IC.
* 0x10 exchanges audio with the DV DSP.

### Status words

Each word has a sequence counter next to it. The interrupt sends the first one that changed, in this order; if nothing changed it sends the meter word.

| Word | Address | Content |
|---|---|---|
| 0x00 | 0x11816078 | flags: byte0 b3 level of the 9600 bps TX data input above its limit (the Main CPU then takes the carrier off, 0xFFF41DD8), b4 anti-VOX active, b5 VOX active, b6 beep sounding; byte1 b0 voice playing, b5 voice detected (voice squelch), b7 RF envelope not zero; byte3 b1 CW sidetone envelope active |
| 0x70 | 0x11816090 | CW tuning error in Hz (b0-9, ±511), b15 valid |
| 0xF0 | 0x118160A0 | version string: 3 ASCII digits and one hex nibble |
| 0x80 | 0x11816098 | sensitivity test: byte0 result, byte1 b0 busy, b1 failed, b16-25 S-meter |
| 0x10 | 0x11816080 | RX meters: byte0 FM noise level (squelch), byte1 block counter, b16-25 S-meter 0..1023 |
| 0x20 | 0x11816088 | TX meter: byte2 speech compression level |

The meter word is 0x20 while flag 23 (transmit) is set, otherwise 0x10. The FM noise level is the number of band-pass noise samples above a threshold in 96 samples (2 ms), times 2.2; the squelch decision is made by the Main CPU, which then sets flag 10.

### Sensitivity test (command 0x6B)

The DSP can measure SINAD by itself, used by the Main CPU for factory receive-gain alignment (type 7 adjustment, service items 0x56/0x57, `../main_cpu/M01_factory_adjustment.md` `adj_step_rx_gain` 0xFFF03E32). It forces AGC and fast AGC on (bits 7 and 8), sets the IF gain to 0x40, and hooks a state machine behind the product detector.

| State | Action |
|---|---|
| 1 | settle |
| 2 | measure the total level; fail if below −25 dB; switch the notch on |
| 3 | try 7 notch positions and set the notch to the centre of the range within 1 dB of the deepest one; fail if the notch removes less than 10 dB |
| 4 | raise the IF gain (steps 0x20, 0x10 or 8 depending on the distance) until the ratio falls below the target; remember the last good gain |
| 5 | go back to the last good gain and raise it by 1 until the ratio reaches the target; result = IF gain value; fail at 255 |
| 6 | restore hook, notch command, flags and gain; report |
| 7 | idle after the result word was sent |

The target ratio is `n·0.5 + 17.3 dB` (+0.5 dB when bit 23 of command 0x20 is set, i.e. rounder twin-PBT filter shape or after a fixed 0x21 filter invalidated 0x20 to 0xFFFFFFFF).

### Firmware update

1. 0xE1: if GP7[8] is high, erase flash 0x20000-0x3FFFF, and stop audio processing. GP7[6] is low while the DSP is busy and high when it is ready.
2. 0xA0-0xAF: one byte per word into a 256-byte page buffer; offset 0xFF programs the page at 0x20000 + page·256.
3. Bit 27 on the last byte: copy 0x20000-0x3FFFF over 0x00000-0x1FFFF. There is no verification before the running image is overwritten, so a power loss here would leave the DSP without a boot image.

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| 0x11816000..0x11816074 | command registers | all handlers |
| 0x11816078..0x118160A4 | status words `{word, sequence}` | `isr_INT7` |
| 0x11816898 | dispatch table, 256 function pointers | `dispatch_command`; decoded |
| 0x11816C98 | previous command words | handlers |
| 0x11816D10..0x11816D3F | status words already sent | `isr_INT7` |
| 0x11816D40 | sensitivity test object (target, accumulators, state at +0x10) | `sinad_*` |
| 0x11816D68 | 256-byte flash page buffer | `fw_update_write_byte` |
| 0x118176B8 | FIFO storage, 256 words | FIFO init |
| 0x11817AB8 | FIFO object: buffer, capacity, write count, read count, indices, not-full (+0x18), not-empty (+0x19) | `fifo_*` |
| 0x11822F38 | version strings `3060` and `1030`, 5 bytes each | decoded |
| 0x1182D6BA | update finished flag | `fw_update_commit` |
| 0x1182D71C / 0x1182D724 | newest pending filter / notch command | `dsp_main_loop` |
| 0x1182DAA0 / 0x1182DAA4 | last received word / word being sent | `isr_INT7` |

## Interfaces

* Main CPU (RX610) through McASP1; the sender is identified by function (it owns modes, volumes and meters), not by code in this image.
* Handlers call the filter designers ([rx_if_agc_filters.md](rx_if_agc_filters.md)), the demodulator selection ([demodulators_noise_reduction.md](demodulators_noise_reduction.md)), the transmit settings ([tx_chain.md](tx_chain.md)) and the voice player ([audio_frame_and_outputs.md](audio_frame_and_outputs.md)).

## Open questions

* Commands 0x80 and 0x81 are stored but nothing reads them, and the Main CPU has no code that sends them.

## Functions

- **`0x11810D58`** `isr_host_link` (`isr_INT7`) — McASP1 interrupt: a received word is executed at once if it is a beep (0x43), otherwise queued in the FIFO (0x48 also aborts the running voice phrase); on a transmit event it chooses the next status word by priority (0x00, 0x70, 0xF0, 0x80, then meters 0x20 or 0x10) and puts it in 0x1182DAA4 for the EDMA. [high]
- **`0x11811384`** `dispatch_command` (`sub_11811384`) — Calls the handler from the 256-entry table at 0x11816898 selected by the top byte of a command word; the main loop uses an inlined copy. [high]
- **`0x11811C2C`** `command_registers_init` (`sub_11811C2C`) — Fills all command registers and their previous-value copies with defaults (tone controls flat 0x40005555, mode and filters invalid 0xFF), resets the status words and shadows, and computes the AGC parameters. [high]
- **`0x11811A0C`** `fifo_ctor` (`sub_11811A0C`) — Constructs a word FIFO on given storage and capacity: clears counts and indices and derives the not-full and not-empty flags. [high]
- **`0x11804F74`** `fifo_dtor` (`sub_11804F74`) — Destructor of the FIFO object: frees the object only when the delete flag is set, the storage is static. [high]
- **`0x11800000`** `fifo_update_flags` (`sub_11800000`) — Recomputes the two FIFO flags: not-empty when read count < write count, not-full when write count < read count + capacity. [high]
- **`0x11800044`** `fifo_push` (`sub_11800044`) — Updates the flags, stores one word at the write index, increments the write count, wraps the index and writes the sentinel 0xDEADDEAD in the next slot; the interrupt handler has the same code inlined. [high]
- **`0x11810C4C`** `fifo_pop` (`sub_11810C4C`) — Refreshes the FIFO flags, takes the oldest word out of the FIFO and advances the read count and wrapped read index; stand-alone copy of code in the main loop. [high]
- **`0x11811338`** `fifo_is_not_empty` (`sub_11811338`) — Refreshes the FIFO flags and returns the not-empty flag (+0x19). [high]
- **`0x11811650`** `fifo_is_not_full` (`sub_11811650`) — Refreshes the FIFO flags and returns the not-full flag (+0x18); nobody uses it, so overflow is not checked. [high]
- **`0x118093A4`** `cmd_00_flags` (`sub_118093A4`) — Stores the main on/off flags; reconfigures the adaptive filter on the first call or when bits 12/13 (auto notch, noise reduction) change; when bit 9 is set, clears it, sets 0x1182D508 = 1, and starts the 48-tick (4 ms) IF blanking counter only if bit 5 (measurement mode) is clear. [high]
- **`0x11809378`** `cmd_01_flags2` (`sub_11809378`) — Stores the second flag word (receive blanking, CW tuning measurement, voice squelch, RX HPF/LPF, IF output). [high]
- **`0x118092F8`** `cmd_20_twin_pbt_filter` (`sub_118092F8`) — Applies a new two-edge IF filter: stores the word, invalidates command 0x21 (0xFFFFFFFF), and on change calls the twin-PBT filter designer (clearing filter state only when switching from 0x21 or changing sideband bit 22 or shape bit 23). [high]
- **`0x11807F04`** `cmd_21_fixed_filter` (`sub_11807F04`) — Applies a fixed-bandwidth IF filter: stores the word, sets command 0x20 to 0xFFFFFFFF so it is reloaded next time, and on change calls the fixed filter designer (clearing filter state only when switching from 0x20 or changing sideband bit 9 or shape bit 10). [high]
- **`0x11806DCC`** `cmd_22_mode` (`sub_11806DCC`) — Changes the operating mode: installs the receive demodulator behind a 60-tick (5 ms) mute, the detector hook (RTTY twin-peak or pass-through), AGC type and hang time (40 ms, none for CW), resets noise reduction for the mode, and installs the transmit modulator for byte2. [high]
- **`0x11806760`** `cmd_23_agc_rfgain` (`sub_11806760`) — Stores AGC time constant and RF gain and recomputes the derived AGC parameters. [high]
- **`0x11806558`** `cmd_24_noise_blanker` (`sub_11806558`) — Stores the noise blanker word and converts it: threshold 2 + (255 − level)·4/255, averaging constant from the table built at start-up, attenuation from 0x118229C8. [high]
- **`0x1180646C`** `cmd_25_notch` (`sub_1180646C`) — Stores the manual notch position and width and redesigns the notch filter if the word changed. [high]
- **`0x11806444`** `cmd_27_if_gain` (`sub_11806444`) — Keeps the IF gain word in 0x11816020; `agc_apply` picks up the change on its next run. [high]
- **`0x11806418`** `cmd_40_tone_compressor` (`sub_11806418`) — Records bass/treble settings for RX and TX plus the speech compressor level; the equalisers notice the new nibbles themselves. [high]
- **`0x118063F0`** `cmd_41_rtty_cw` (`sub_118063F0`) — Saves the RTTY shift and mark selections, twin-peak switch and CW pitch in 0x11816028, read later by the modulators and sidetone. [high]
- **`0x11806394`** `cmd_42_volumes` (`sub_11806394`) — Stores the three volume bytes and converts sidetone and beep levels to 0..1 floats at once; the AF volume is smoothed in the audio frame. [high]
- **`0x11806290`** `cmd_43_beep` (`sub_11806290`) — Starts or stops the beep oscillator: frequency byte2·10 Hz at 8 kHz sampling, duration from byte1 (0 means continuous), envelope step ±0.1; a frequency of 0 stops the tone with a fade. [high]
- **`0x11806148`** `cmd_48_voice` (`sub_11806148`) — Starts or stops a stored voice phrase: zeroes the player when phrase is 0; if remaining count is 0, updates the level on byte0 change, remaps language code 2 to 3, calls `voice_player_start` (phrases 1..189), and clears the abort flag. [high]
- **`0x11805E74`** `cmd_49_vox` (`sub_11805E74`) — Stores the VOX word and derives gain, anti-VOX threshold and the delay (0, 50, 100 or 200 ms) of the transmit audio delay line. [high]
- **`0x11805CA0`** `cmd_4A_mic_acc_levels` (`sub_11805CA0`) — Files the mic gain and the ACC/USB input and output levels; `tx_chain` and `acc_usb_output` convert them when they change. [high]
- **`0x11805C74`** `cmd_4B_recorder` (`sub_11805C74`) — Holds the recorder control word (sources, destination, play level) that `audio_frame_process` tests for each sample. [high]
- **`0x11805B2C`** `cmd_4C_nr_level` (`sub_11805B2C`) — Stores the noise reduction level and applies it: mix between input and filtered signal, and adaptation rate, depending on the active NR/notch combination. [high]
- **`0x118059CC`** `cmd_4D_monitor` (`sub_118059CC`) — Remembers the transmit monitor level byte for the speaker mix. [high]
- **`0x118059A8`** `cmd_4E_autotune_pitch` (`sub_118059A8`) — Sets the target pitch that `cw_tuning_error` subtracts from the measured beat note; storage only. [high]
- **`0x11805980`** `cmd_4F_rx_hpf_lpf` (`sub_11805980`) — Saves the high-pass and low-pass indices of the set items "RX HPF/LPF", used by `rx_audio_eq` when flag 3 of command 0x01 is set. [high]
- **`0x118058B0`** `cmd_61_ctcss_dtcs` (`sub_118058B0`) — Sets the CTCSS phase step from the 52-entry tone table (67.0 to 254.1 Hz, last entry 1750 Hz) and builds the 23-bit DTCS Golay code word with the requested polarity. [high]
- **`0x118056D0`** `cmd_62_dtmf` (`sub_118056D0`) — Stores the DTMF word and selects the row and column frequencies for the digit. [high]
- **`0x11805544`** `cmd_6B_sensitivity_test` (`sub_11805544`) — Bit 1 set starts the SINAD measurement with the target from bits 2-7; bit 1 clear aborts it through state 6. [high]
- **`0x118053E8`** `cmd_80_store` (`sub_118053E8`) — Writes the word to 0x11816060 and nothing else; no reader was found. [high]
- **`0x118053C0`** `cmd_81_store` (`sub_118053C0`) — Counterpart for code 0x81: only updates 0x11816064 and its previous copy, without any effect on processing. [high]
- **`0x1180538C`** `cmd_A0_update_data` (`sub_1180538C`) — Entry for the sixteen codes 0xA0-0xAF: stores the word and passes it to `fw_update_write_byte`. [high]
- **`0x118050B8`** `cmd_E0_version` (`sub_118050B8`) — Puts the version string `3060` or `1030` (selected by bit 0) into the 0xF0 status word (first three characters as ASCII in bytes 2..0, fourth as a hex nibble in the low nibble of byte 3) and increments its sequence number so that it is sent. [high]
- **`0x11805088`** `cmd_E1_update_begin` (`sub_11805088`) — Stores the update request and calls `fw_update_begin`; the host sees the end of the erase only on the busy/ready pin GP7[6]. [high]
- **`0x11809374`** `cmd_unused` (`sub_11809374`) — Empty handler in the table for all undefined command codes. [high]
- **`0x11804FE4`** `fw_update_begin` (`sub_11804FE4`) — If input GP7[8] is high: pulls GP7[6] low (busy), erases the staging blocks 0x20000-0x3FFFF, clears the update-finished flag (0x1182D6BA), stops audio processing and raises GP7[6] again. [high]
- **`0x118052B0`** `fw_update_write_byte` (`sub_118052B0`) — While 0x1182D6BA is 0, puts one received byte in the page buffer; at offset 0xFF pulls GP7[6] low, programs the page into the staging area, and if bit 27 is set marks 0x1182D6BA = 0xFF, calls `fw_update_commit` and restarts audio; raises GP7[6] on exit. [high]
- **`0x11805200`** `fw_update_commit` (`sub_11805200`) — Installs the new firmware: for each of the two 64 KB blocks erases the boot area and copies 256 pages from the staging area. [high]
- **`0x11804FD0`** `flash_erase_block_n` (`sub_11804FD0`) — Erases the 64 KB flash block with the given number; unused stand-alone copy of the loop body in `fw_update_begin`. [high]
- **`0x118118F4`** `sinad_ctor` (`sub_118118F4`) — Allocates (36 bytes) or takes the sensitivity test object and clears target, accumulator, saved flag and state. [high]
- **`0x1180540C`** `sinad_start` (`sub_1180540C`) — Starts the sensitivity test: saves hook, notch word, flags 6 and 7 and IF gain once, computes the target ratio (n·0.5 + 17.3 dB, +0.5 if command 0x20 bit 23 is set), sets the sample count at +0x14 to 2400, marks status 0x80 busy, forces AGC and fast AGC on (bits 7 and 8), sets IF gain 0x40, enters state 1 and hooks `sinad_audio_hook`. [high]
- **`0x11804748`** `sinad_set_state` (`sub_11804748`) — Changes the state of the sensitivity test and clears its counters; state 6 restores the saved detector hook, notch, flags 6 and 7 and, after a failure, the IF gain. [high]
- **`0x11804824`** `sinad_state_machine` (`sub_11804824`) — Runs the factory receive-gain SINAD test (driven by Main CPU `adj_step_rx_gain` 0xFFF03E32) on each audio sample: averages the squared signal with and without notch, converts to dB, searches the notch position (7 steps, centre of the range within 1 dB of the minimum) and then the IF gain (coarse, then fine) that gives the target ratio, and writes result or error to the 0x80 status word. [high]
- **`0x11804F34`** `sinad_audio_hook` (`sub_11804F34`) — Detector hook used during the test: scales the sample by 0.25 like the normal pass-through and feeds it to `sinad_state_machine`. [high]
- **`0x11803EF0`** `level_to_db` (`sub_11803EF0`) — Converts a mean power to a level as 10.6·log10(x), with a guard for tiny values; the state machine contains inlined copies. [high]
- **`0x11810938`** `set_word` (`sub_11810938`) — Stores its second argument at the address in the first; out-of-line setter of a one-word class, no caller found. [high]
- **`0x11800474`** `get_word` (`sub_11800474`) — Returns the first word of an object; getter that the compiler inlined everywhere else. [high]
- **`0x11800428`** `word_object_ctor_zero` (`sub_11800428`) — Constructor of a one-word object: allocates 4 bytes if no address is given and stores 0. [high]
- **`0x11811B0C`** `word_object_ctor_value` (`sub_11811B0C`) — Constructor of a one-word object with an initial value; allocates 4 bytes when called with a null pointer. [high]
