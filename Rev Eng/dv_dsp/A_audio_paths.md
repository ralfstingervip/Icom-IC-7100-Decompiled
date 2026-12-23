# Audio paths (microphone, receive audio, speaker, record and playback)

This subsystem moves audio between the I2S0 codec link (48 kHz), the vocoder and voice-memory traffic on the host link (both 8 kHz). It does the rate conversion, tone shaping, gains and limiting.

Every stream has its own ring buffer, so the interrupt handlers only copy samples and all filtering runs in the main loop. The same paths carry analog modes and DV: in analog modes the microphone audio is filtered and sent to the modulator, in DV it goes to the AMBE encoder.

Voice recording and playback use the same chain. Audio leaves for and arrives from the main CPU as 80-sample PCM blocks or as 6-byte AMBE frames.

## How it works

**Microphone / TX.** `audio_pull_mic_block` (`0x000149C0`) takes 6 samples at 48 kHz. `mic_chain_process` (`0x00012737`) decimates them to one 8 kHz sample with a 91-tap low-pass, then applies gain and a peak limiter. Playback audio can replace the sample and it can be tapped for recording. The result goes to the analog TX ring, or through a high-pass to the encoder input.

**Receive.** Each FM/detected sample from the RX ring goes to the analog record filter or to the GMSK demodulator. Decoded voice is shaped by `rx_voice_enhance` (`0x00012B3D`): optional bass enhancement, two host-selected tone filters and a gain, then the record tap.

**Speaker.** `speaker_pump` (`0x00014CF8`) picks one 8 kHz source: decoded voice, PCM playback or silence. `speaker_output_block` (`0x00012D5C`) applies volume and interpolates by 6 with a 132-tap filter into the speaker ring. Output starts only after about 2000 samples are queued.

**Flow control.** GP12 is high when the PCM or AMBE playback buffer can take more data from the host. The PCM ring holds 25 blocks: playback starts at 10, GP12 goes low above 15 and high again below 10.

**Biquads** use Q14 coefficients in the order {a2, a1, b2, b1, b0}. The responses below were computed from the ROM tables at 8 kHz.

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| `0x9418` / `0x941A` | Record gain code / playback gain code | command `04 14`, `0x0001209C` |
| `0x941C` / `0x941E` | Speaker volume / microphone gain | command `04 15`, `0x00012151` |
| `0x9420`..`0x9434` | Selected tone filters, option bits and RX voice gain | `0x000120A8` |
| `0x9438`..`0x9450` | Path flags from host command `04 01` (DV, record, playback, PCM/AMBE, mutes) | `0x000133B3` |
| `0x9E94` | 132-tap ×6 interpolation low-pass, −4 dB at 4 kHz, −50 dB at 5 kHz | table response |
| `0xA064` | 91-tap ÷6 microphone low-pass, passband to about 3.4 kHz | table response |
| `0xA24C`, `0xA11A` | 67-tap 300 Hz and 81-tap 500 Hz low-passes for bass enhancement | table response |
| `0xA50A`,`0xA528`,`0xA56E` | High-pass choices: −3 dB region about 600, 400 and 280 Hz, 1-2 dB insertion loss | table response |
| `0xA55A` | High-pass at about 250 Hz with 3 dB gain (analog record) | table response |
| `0xA5D6`,`0xA5EA`,`0xA5E0` | Bass shelves: +5 dB relative below 200 Hz, flat, −7 dB | table response |
| `0xA5FE`,`0xA612`,`0xA608` | Treble shelves: +5 dB relative above 3 kHz, flat, −3 dB | table response |
| `0xA61C`,`0xA626`,`0xA630` | Gentler treble shelves (+2, −2 dB) and flat, all at −2 dB | table response |
| `0xA5F4` | Speaker notch, −3.4 dB near 300 Hz | table response |
| `0xA448` | 28-step peak-to-level table for recording | `0x0001219D` |
| `0x3071C`, `0x316BE`.. | 25 × 80 PCM playback ring and its indexes | `0x000122C5` |
| `0x316CA` / `0x316CC` | Write / read index of the 212-entry AMBE playback ring, which shares the memory at `0x3071C` with the PCM ring | `0x00012548` |
| `0x3195E` | Microphone limiter gain in percent; threshold 7034 | `0x00012737` |

## Interfaces

- Interrupt side: `0x00015D28` drains the modulation and speaker rings, `0x00015FAD` fills the RX and mic rings.
- Vocoder side: `0x000143A1` pushes encoder samples, `0x00014515` pops decoded samples.
- Host side: `A2 10` PCM blocks and `08 12` AMBE frames arrive; `A3 11` PCM blocks leave through `0x00013B17`.
- Modem side: `0x00015091` and `0x00014E87`.

## Open questions

- A second RX ring (indexes `0x3214`/`0x3216`) is read when `0x9438` is set, but no code writes its index in this image.
- Flag `0x9446` from the host is stored and never read.

## Functions

- **`0x00011F4C`** `apply_gain_code` (`sub_11F4C`) — Multiplies the sample in T0 by a gain selected by the code in T1, with saturation. Codes 1-9 amplify by 1.4, 2, 2.5, 3.2, 3.5, 1.25, 1.8, 2.25 and 4. Codes 0xF8-0xFF attenuate by 0.8, 1/11, 1/16, 2/11, 1/4, 5/14, 1/2 and 0.6. Zero means unity. [high]
- **`0x0001208E`** `apply_playback_gain` (`sub_1208E`) — Applies the host-set playback gain code `0x941A` to one sample. [high]
- **`0x0001209C`** `set_record_playback_gain` (`sub_1209C`) — Stores the record gain in `0x9418` and the playback gain in `0x941A`. [high]
- **`0x000120A8`** `select_tone_filters` (`sub_120A8`) — Decodes the tone/filter command: picks two TX filter pointers from T0 (`0x9420` high-pass, `0x9424` treble) and two RX shelf pointers from T1 (`0x9428` bass, `0x942C` treble), stores T1 bits 4 and 5 in `0x9430`/`0x9432`, looks up the RX voice gain in the 32-entry table at `0xA3C8` using T1 bits 0-4, and zeroes the 12-word TX filter state at `0x303B0`. [high]
- **`0x00012151`** `set_volume_mic_gain` (`sub_12151`) — Stores the speaker volume in `0x941C` and the microphone gain in `0x941E`. [high]
- **`0x0001215D`** `record_send_silence` (`sub_1215D`) — Counts 80 sample periods and then sends the host an all-zero PCM block, which keeps a recording continuous while the squelch is closed. [high]
- **`0x0001219D`** `record_tap_sample` (`sub_1219D`) — Mutes the sample when record mute `0x944E` is set, applies the record gain, tracks the peak, clears the silence-record counter `0x30714`, and stores the sample as two little-endian bytes at `0x305C4`. After 80 samples it converts the peak to a level code with the 28-step table and sends the block to the host. [high]
- **`0x00012256`** `record_start_pcm` (`sub_12256`) — Clears the PCM record buffer and counters, enables the microphone path as needed and clears the pending-tick counters. [high]
- **`0x0001226F`** `record_stop_tx_source` (`sub_1226F`) — When not transmitting and the record source is the microphone, stops the AMBE encoder and re-evaluates the microphone path. [high]
- **`0x0001228B`** `record_start_ambe_mic` (`sub_1228B`) — When not transmitting and the source is the microphone, clears the record buffer and starts the encoder so the voice memo is stored as AMBE. [high]
- **`0x000122B8`** `clear_gain_settings` (`sub_122B8`) — Zeroes the four gain codes at `0x9418`-`0x941E` at power-on. [high]
- **`0x000122C5`** `pcm_playback_push_block` (`sub_122C5`) — Converts an 80-sample little-endian block from the host, applies the playback gain and stores it in the 25-block ring at `0x3071C`. Marks playback ready once 10 blocks are queued and lowers GP12 when more than 15 are waiting. [high]
- **`0x0001238E`** `pcm_playback_pop_tx` (`sub_1238E`) — Takes the next playback sample for the transmit path using its own block and sample indexes (`0x316C2`, `0x316C6`). [high]
- **`0x000123F7`** `pcm_playback_pop_speaker` (`sub_123F7`) — Takes the next playback sample for local monitoring through the speaker, using read indexes `0x316C0` and `0x316C4`. [high]
- **`0x00012460`** `pcm_playback_reset` (`sub_12460`) — Empties the PCM playback ring, clears its indexes and raises GP12 to invite data from the host. [high]
- **`0x00012482`** `pcm_playback_flow_control` (`sub_12482`) — Counts the queued PCM blocks and raises GP12 again when fewer than 10 remain. [high]
- **`0x000124DB`** `pcm_playback_ready_tx` (`sub_124DB`) — Returns whether the TX path has a playback sample available. [high]
- **`0x000124F9`** `pcm_playback_ready_speaker` (`sub_124F9`) — Returns whether the speaker path has a playback sample available. [high]
- **`0x00012517`** `playback_stop` (`sub_12517`) — Ends playback: lowers GP12, clears all playback rings and, when not transmitting, gives the AMBE decoder back to any DV reception in progress. [high]
- **`0x00012548`** `ambe_playback_push` (`sub_12548`) — Lowers GP12, then packs a 6-byte AMBE frame from the host into three big-endian words of the 212-entry ring. Playback is marked as started once at least two frames are queued. [high]
- **`0x000125E0`** `ambe_playback_next` (`sub_125E0`) — Returns the address of the next queued AMBE frame and advances the ring's read index. [high]
- **`0x00012618`** `ambe_playback_start` (`sub_12618`) — Prepares AMBE voice-memory playback: clears its ring and the speaker ring, re-initialises the decoder and raises GP12. [high]
- **`0x00012646`** `ambe_playback_flow_control` (`sub_12646`) — Raises GP12 to ask the host for more AMBE frames when playback has not started or two or fewer are left; clears the started flag when the ring is empty. [high]
- **`0x000126B5`** `ambe_playback_available` (`sub_126B5`) — Returns 1 when AMBE playback has started and its ring is not empty. [high]
- **`0x000126D3`** `biquad_cascade` (`sub_126D3`) — Runs one sample through T1 direct-form-II biquad sections, with Q14 coefficients ordered {a2,a1,b2,b1,b0} and two 32-bit state values (four words) per section, writing the result through AR1. [high]
- **`0x00012737`** `mic_chain_process` (`sub_12737`) — Turns 6 microphone samples into one 8 kHz sample with the 91-tap filter, applies microphone gain and a limiter that reduces `0x3195E` above a peak of 7034 and recovers after 240 quiet samples. It substitutes playback audio or mute when selected and feeds the record tap. In analog modes the result goes to the 320-sample TX ring; in DV it is high-pass filtered and passed to the AMBE encoder. [high]
- **`0x0001295E`** `mic_chain_reset` (`sub_1295E`) — Clears the microphone filter histories and restores the limiter to 100 percent. [high]
- **`0x00012993`** `analog_tx_get_stop` (`sub_12993`) — Returns the analog TX stop flag `0x31954`, tested by the I2S transmit interrupt. [high]
- **`0x0001299A`** `analog_tx_request_stop` (`sub_1299A`) — Sets `0x31954` so that analog modulation ends once queued samples have been sent. [high]
- **`0x000129A2`** `analog_tx_ring_clear` (`sub_129A2`) — Resets the indexes of the 320-sample analog TX ring at `0x316CE` and clears the stop flag. [high]
- **`0x000129BC`** `analog_tx_ring_ready` (`sub_129BC`) — Returns whether the analog TX ring holds enough samples for the modulation pump. [high]
- **`0x000129E2`** `analog_rx_filter_clear` (`sub_129E2`) — Zeroes the delay lines used when recording received analog audio. [high]
- **`0x00012A04`** `analog_tx_ring_pop` (`sub_12A04`) — Removes one 8 kHz sample from the analog TX ring, wrapping at 320. [high]
- **`0x00012A38`** `interpolate_x6_tx` (`sub_12A38`) — Expands one 8 kHz sample to six 48 kHz samples with the 132-tap interpolation filter for the analog modulator. [high]
- **`0x00012A5F`** `analog_rx_record_process` (`sub_12A5F`) — Filters every received 48 kHz sample with the 100-tap low-pass at `0x9F9C`; every sixth sample is scaled (`>> 3`), passed through the 2-section 250 Hz high-pass at `0xA55A`, rescaled (`<< 2`) with gain code 1 (×1.4), and given to the record tap when RX PCM recording is enabled (`0x9440` and `0x9444` set, `0x943E` clear). [high]
- **`0x00012AEA`** `tone_filter_defaults` (`sub_12AEA`) — Loads the start-up tone filter pointers and unity options before the host sends its settings. [high]
- **`0x00012B3D`** `rx_voice_enhance` (`sub_12B3D`) — Shapes one decoded 8 kHz voice sample. With bass enhancement on, it isolates content below 300 Hz, rectifies it around a −0x16D0 offset, low-passes the result at 500 Hz and mixes it with the signal delayed by 73 samples, under a limiter at 11654. It then applies the bass and treble shelves and voice gain, and feeds the record tap. Recorded AMBE playback bypasses the shaping. [high]
- **`0x00012D5C`** `speaker_output_block` (`sub_12D5C`) — Scales one sample (`>> 3`), applies the speaker equaliser `0xA5F4`, rescales (`<< 3`) and applies volume `0x941C`, then repeats it six times through the 132-tap `dsplib_fir2` filter at `0x9E94` to produce six 48 kHz samples. [high]
- **`0x00012DCC`** `rx_audio_reset` (`sub_12DCC`) — Clears all receive-audio filter states, the bass-enhancement delay line and its limiter (`0x31960..0x31964`), as well as the speaker interpolation delay, analog TX ring and PCM record buffer. [high]
- **`0x000145EF`** `squelch_tail_timer_start` (`sub_145EF`) — Sets `0x9452` and loads 96000 ticks (2 s at 48 kHz) into timer `0x3240`; run when the host closes the receive enable. [high]
- **`0x00014605`** `end_of_rx_timer_start` (`sub_14605`) — Loads 96000 ticks (2 s) into timer `0x3244`, which delays the end-of-reception report. [high]
- **`0x00014615`** `tx_drained` (`sub_14615`) — Returns whether the modulation ring and generator have finished, so TX can change over to RX. [high]
- **`0x0001463B`** `mic_path_update` (`sub_1463B`) — Sets or clears the microphone-active flag `0x3230` according to transmit, record and source flags, and resets the microphone ring when it turns on. [high]
- **`0x00014686`** `tx_end` (`sub_14686`) — Ends modulation output and re-evaluates whether the microphone path is still needed. [high]
- **`0x0001469B`** `tx_begin` (`sub_1469B`) — Prepares transmission: clears the TX rings and Gaussian filter state, presets the output to the DC offset and enables the microphone. [high]
- **`0x000146EF`** `audio_rings_reset` (`sub_146EF`) — Clears every audio ring index and tick counter in the 0x3200 area at application start. [high]
- **`0x0001473C`** `analog_tx_pump` (`sub_1473C`) — Keeps the 1024-sample modulation ring filled below 0x3D0 samples in analog modes, six samples at a time with DC offset `0x322A` added, and enables output when the write index passes 0x39C. [high]
- **`0x0001486F`** `dv_tx_pump` (`sub_1486F`) — Keeps the modulation ring filled in DV mode with 10 samples per bit. Bits come from the DV controller, or from the 0101 or PN9 generators in test mode, and it watches for underrun and completion. [high]
- **`0x000149C0`** `audio_pull_mic_block` (`sub_149C0`) — When at least six samples are queued in the 1024-sample microphone ring, pulls one group of six and passes it to the microphone chain. [high]
- **`0x00014A30`** `timer_task` (`sub_14A30`) — Subtracts the elapsed 48 kHz ticks counted by the receive interrupt from two 32-bit timers. The first clears the squelch-tail flag `0x9452` once expired while receive enable `0x9454` is off; the second sends the delayed end-of-reception report. [high]
- **`0x00014AC5`** `tx_load_dc_offset` (`sub_14AC5`) — Copies the modem DC offset to `0x322A`, the idle value of the modulation output. [high]
- **`0x00014AD4`** `rx_ring_clear` (`sub_14AD4`) — Empties the receive sample ring by zeroing both of its indexes. [high]
- **`0x00014AE7`** `rx_path_enable` (`sub_14AE7`) — Enables the receive path (`0x3232`=1) and resets either the analog record filter or the GMSK demodulator, depending on the DV flag. [high]
- **`0x00014B09`** `rx_tick_clear` (`sub_14B09`) — Zeroes tick counters `0x3218` and `0x321A`, which pace silent record blocks. [high]
- **`0x00014B17`** `rx_pump` (`sub_14B17`) — Processes the queued received samples until the ring is empty or 48 sample periods (1 ms, counted by the receive interrupt in `0x323E`) have passed. Analog samples go to the record filter. DV samples go to the demodulator and each finished symbol to the DV controller. When recording PCM with nothing decoded, it inserts silent samples to keep time. [high]
- **`0x00014CEA`** `dv_tx_mic_enable` (`sub_14CEA`) — Stores T0 in `0x3234` and re-evaluates the microphone path. The TX bit controller calls it with 1 as the header ends and with 0 at the end pattern, so the encoder gets audio only while voice frames are sent. [high]
- **`0x00014CF8`** `speaker_pump` (`sub_14CF8`) — Fills the 2048-sample speaker ring. It chooses decoded DV voice, PCM playback or silence, runs the voice shaping and ×6 output stage, starts the output above 0x7D0 queued samples, and clears the playback-busy status when playback runs out. [high]
- **`0x00014E58`** `speaker_ring_clear` (`sub_14E58`) — Resets the speaker ring indexes and its started flag. [high]
- **`0x00014E72`** `speaker_underrun_clear` (`sub_14E72`) — Clears `0x3226`, the flag the I2S transmit interrupt sets when the speaker ring runs empty. [high]
