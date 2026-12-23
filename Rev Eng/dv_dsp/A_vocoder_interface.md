# Vocoder interface (AMBE wrapper)

This layer hides the AMBE voice codec behind a small set of calls. It buffers 8 kHz samples into 20 ms (160-sample) frames, calls the encoder and decoder, adds or removes error correction and packs voice bits for the air and for the host.

The codec core and the FEC routines are outside this range (`0x000213DB` and above). They are reached through a row of short wrapper functions at `0x00016CBF`-`0x00016DCA`, which is typical of a licensed library's public interface.

D-STAR voice is 72 bits every 20 ms: 48 voice bits (2400 bit/s) and 24 FEC bits (1200 bit/s).

## How it works

**Encode.** `vocoder_push_mic_sample` (`0x000143A1`) fills a one-frame (160-sample) input ring and raises `0x5BF2` after each 160 samples. `vocoder_encode_task` (`0x00013D0B`) copies the frame with a soft-start ramp, calls the encoder and queues 48 bits in a five-frame ring. When the framer wants a frame, `vocoder_build_tx_frame` (`0x00014201`) adds FEC and writes 72 bits. An unused silence-mode branch (`0x5A00`) unpacks the 72-bit pattern `9E 8D 32 88 26 1A 3F 61 E8` into the 48-word ring slot and still falls through into the FEC encoder.

**Decode.** `vocoder_decode_frame` (`0x00013EEE`) takes either 72 received soft bits (4 bits each) through the FEC decoder, or 48 clean bits from a host playback frame. The decoded 160 samples, halved in level, go to a four-frame output ring. FEC error counts are smoothed for the BER report to the host.

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| `0x3248` | Vocoder workspace (0x14D5 words); encoder state at +0, decoder state at +0xBF6 | `0x000140ED`, `0x0001432E` |
| +0xBE2 / +0xBEC | FEC encoder / decoder state | arguments to `0x00016D94` |
| +0xFC0 / +0x1062 | Encoder input ring / decoded PCM ring (4 × 160) | `0x000143A1`, `0x00013E46` |
| +0x12E9 | Ring of five 48-bit encoded frames | `0x00013C83` |
| `0x5BEC` | Encoder option word, 0x1840 at start | `0x000140ED`, `0x0001432E` |
| `0x5BEE` / `0x5BF0` | Encoder running / decoder running | `0x0001432E`, `0x000144B0` |
| `0x5BF2` | An input frame is ready to encode | `0x00013D0B` |
| `0x5A02`..`0x5A0E` | Codec parameters with fixed defaults | `0x000140BF` |
| `0x5818` | Smoothed error rate, limited to 999 | `0x00013DE1` |
| `0xA63A` | 72-bit AMBE silence frame | dumped; also at `0xA5C2` |
| `0xA1BC` | 72 default soft bits, 0 or 0xF | dumped; `0x00013EEE` |

## Interfaces

- Audio: `0x00012737` pushes, `0x00014CF8` pops.
- Framing: `0x000157E1` pulls TX frames, `0x00015A70` pushes soft bits and starts decoding.
- Core codec: `0x00024CE8` encode, `0x00028C0C` decode, `0x0002B1B9` FEC encode, `0x000269B9` FEC decode.

## Open questions

- Six parameter setters and several library wrappers are never called. The codec always runs with the defaults.
- Seven stubs that only return 0 sit among the wrappers; they are probably disabled library features.

## Functions

- **`0x00013BBC`** `vocoder_fetch_input_frame` (`sub_13BBC`) — Copies T0 samples (80, half a frame) from the input ring to the encoder work buffer. After an encoder start it shifts samples right by `0x5BF4`, which begins at 15 and drops by one every 10 samples, giving a soft start of about 19 ms. [high]
- **`0x00013C83`** `vocoder_queue_encoded_frame` (`sub_13C83`) — Stores the 48 encoded bits in the five-frame ring and advances the write index; if the ring is full it drops the two oldest frames. [high]
- **`0x00013D0B`** `vocoder_encode_task` (`sub_13D0B`) — When a frame is ready, encodes it in two 80-sample halves: each half is fetched and passed to the AMBE encoder, and the 48 result bits are queued after the second. If the encoder reports a tone (result bit 15) it also reads the tone details. [high]
- **`0x00013D96`** `pack_48_bits` (`sub_13D96`) — Packs 48 one-bit words into 6 bytes, most significant bit first, for the voice frame sent to the host. [high]
- **`0x00013DE1`** `ber_update` (`sub_13DE1`) — Smooths the FEC error count in `0x5818` via `(old + new) / 2`, clamps it to 999, and every 29 frames reports it to the host when `0x944A` is set and then resets `0x5818` to zero. [high]
- **`0x00013E46`** `vocoder_store_decoded_pcm` (`sub_13E46`) — Halves decoded samples with rounding toward zero and writes them to the four-frame output ring; marks output as started (`0x5814` = 1) once three frames are waiting. [high]
- **`0x00013EEE`** `vocoder_decode_frame` (`sub_13EEE`) — Decodes one voice frame. For received audio it runs the FEC decoder on 72 soft bits, updates error statistics and keeps a packed copy for recording; for playback it runs the FEC decoder on the 72 fixed default soft bits at `0xA1BC` and then replaces the 48 decoded bits with those unpacked from the host frame. It then calls the AMBE decoder twice (two half frames) and stores the PCM. [high]
- **`0x0001406C`** `vocoder_set_param_5A0C_5A0E` (`sub_1406C`) — Stores T0 and T1 in codec parameters `0x5A0C` and `0x5A0E` (defaults 0x50); has no caller. [high]
- **`0x00014078`** `vocoder_set_param_5A0A` (`sub_14078`) — Sign-extends an 8-bit value and stores it in `0x5A0A` (default −22), the level later passed to the tone set-up. Not called. [high]
- **`0x00014088`** `vocoder_set_param_5A08` (`sub_14088`) — Stores T0 in codec parameter `0x5A08`, whose default is 0x21; unused. [high]
- **`0x0001408F`** `vocoder_set_param_5A04` (`sub_1408F`) — Stores T0 in codec parameter `0x5A04`, default 4; nothing in the image calls it. [high]
- **`0x00014096`** `vocoder_set_param_5A06` (`sub_14096`) — Stores T0 in `0x5A06`; bit 7 of that word becomes encoder option bit 12. No caller. [high]
- **`0x0001409D`** `vocoder_set_param_5A02` (`sub_1409D`) — Stores T0 in the codec feature mask `0x5A02`, from which encoder option bits 6 and 11 are derived. No caller. [high]
- **`0x000140A4`** `vocoder_clear_output_ring` (`sub_140A4`) — Resets the read, write and started state of the decoded-PCM ring. [high]
- **`0x000140B2`** `vocoder_load_playback_frame` (`sub_140B2`) — Copies a three-word AMBE frame from the playback ring to `0x5BDA`, where the decoder looks for it. [high]
- **`0x000140BF`** `vocoder_param_defaults` (`sub_140BF`) — Writes the default codec parameters: feature mask, 4, 0x21, −22, 0x50 and 0x50. [high]
- **`0x000140ED`** `vocoder_workspace_init` (`sub_140ED`) — Clears the whole vocoder workspace at `0x3248`, loads the defaults and sets option word `0x5BEC` to 0x1840 with encoder and decoder stopped. [high]
- **`0x0001411E`** `vocoder_drop_encoded_frame` (`sub_1411E`) — Advances the read index of the five-frame encoded ring after a frame has been used. [high]
- **`0x0001413A`** `encoder_set_option_bit14` (`sub_1413A`) — Sets or clears bit 14 (`0x4000`, forced tone insertion) of the encoder option word `0x5BEC` according to T0. [high]
- **`0x0001414E`** `encoder_tone_configure` (`sub_1414E`) — With T0 zero, clears option bit 14 to turn tone insertion off. Otherwise it sets bit 14 and calls `ambe_encoder_set_tone` (`0x00016CE1`) with tone number T0 and level `0x5A0A`. The only caller (`0x0001432E`) passes zero. [high]
- **`0x00014175`** `vocoder_set_silence_mode` (`sub_14175`) — Stores a silence flag in `0x5A00` and arms three frames of forced silence in `0x59FE` when it is turned on; there is no caller. [high]
- **`0x00014198`** `vocoder_pack_tx_frame_for_host` (`sub_14198`) — Packs the 48 bits of the next encoded frame into 6 bytes at workspace +0x14CC and returns that pointer in XAR0 for recording transmitted audio. [high]
- **`0x00014201`** `vocoder_build_tx_frame` (`sub_14201`) — Takes the next encoded frame, runs the FEC encoder and writes 72 bits for the framer, then consumes the frame. An unused silence-mode branch (`0x5A00` != 0) counts down `0x59FE` and then unpacks 72 bits from `0xA63A` into the 48-word ring slot (overflowing 24 words) before still falling through to `fec_encode_frame`. [high]
- **`0x000142CA`** `vocoder_encoded_available` (`sub_142CA`) — Returns 1 when the encoded-frame ring is not empty. [high]
- **`0x000142E0`** `encoder_set_option_bit6` (`sub_142E0`) — Copies bit 2 of feature mask `0x5A02` to bit 6 of the encoder option word. [high]
- **`0x000142FA`** `encoder_set_option_bit11` (`sub_142FA`) — Copies bit 7 of feature mask `0x5A02` to encoder option bit 11, which enables the VAD-based path in `0x000298B1`. [high]
- **`0x00014314`** `encoder_set_option_bit12` (`sub_14314`) — Copies bit 7 of `0x5A06` to bit 12 of the encoder option word. [high]
- **`0x0001432E`** `encoder_start` (`sub_1432E`) — If the encoder is not running, initialises its state and FEC, clears the input and frame rings, sets the soft-start shift to 15, derives the option bits when bit 0 of `0x5A02` is set, disables tones, clears `0x5BF0` (stopping the decoder) and marks the encoder running. [high]
- **`0x000143A1`** `vocoder_push_mic_sample` (`sub_143A1`) — Adds one 8 kHz sample to the encoder input ring and sets the frame-ready flag after every 160 samples. [high]
- **`0x00014401`** `encoder_stop` (`sub_14401`) — Clears the encoder-running flag `0x5BEE`. [high]
- **`0x00014409`** `vocoder_store_soft_bit` (`sub_14409`) — Extracts the 4-bit soft value from bits 8-11 of the symbol and stores it at de-interleaved position T1 of the current voice frame. [high]
- **`0x00014425`** `decoder_start_playback` (`sub_14425`) — Clears the output ring and host frame, re-initialises the decoder and FEC, stops the encoder and marks the decoder running for voice-memory playback. [high]
- **`0x00014466`** `decoder_resume_after_playback` (`sub_14466`) — Stops the decoder after playback, but starts it afresh if a DV reception has started or is in progress. [high]
- **`0x000144B0`** `decoder_start_rx` (`sub_144B0`) — Starts the decoder for a received DV signal if it is not already running; clears its ring and stops the encoder. [high]
- **`0x000144ED`** `decoder_end_rx` (`sub_144ED`) — Stops the decoder at the end of a reception unless playback is using it, and sends a zero BER when BER reporting is on. [high]
- **`0x00014515`** `vocoder_pop_decoded_sample` (`sub_14515`) — Returns the next decoded sample and advances the ring; playback audio also gets the playback gain. [high]
- **`0x0001457D`** `vocoder_decoded_available` (`sub_1457D`) — Returns 1 when decoded audio has started and the ring is not empty; clears the started flag when it runs dry. [high]
- **`0x000145A7`** `vocoder_output_has_room` (`sub_145A7`) — Returns 1 when fewer than three decoded frames are queued, which paces voice-memory decoding. [high]
- **`0x00016CBF`** `ambe_encode_frame` (`sub_16CBF`) — Library entry that calls the AMBE encoder `0x00024CE8` with a stack argument added. [high]
- **`0x00016CD0`** `ambe_decode_frame` (`sub_16CD0`) — Library entry that calls the AMBE decoder `0x00028C0C` with a stack argument added. [high]
- **`0x00016CE1`** `ambe_encoder_set_tone` (`sub_16CE1`) — Library entry for encoder forced-tone insertion; calls `0x00024D41` to validate the tone index (defaulting invalid type 4 to `0x20`), store index at `+0xA58` and converted level at `+0xA57`, and return `0x4000`. [high]
- **`0x00016CEB`** `ambe_decoder_set_tone` (`sub_16CEB`) — Library entry for decoder forced-tone insertion; calls `0x00028C83` to store tone index at `+0x3BC` and converted level at `+0x3BD`, returning `0x4000`. Not used by the application. [high]
- **`0x00016CF5`** `ambe_decoder_set_error_stats` (`sub_16CF5`) — Library entry that calls `0x00028CBA` to copy nine FEC statistics words into the decoder state. [high]
- **`0x00016CFF`** `ambe_lib_empty_1` (`nullsub_4`) — Empty library entry that returns at once; it follows the decoder statistics wrapper and has no callers. [high]
- **`0x00016D01`** `ambe_lib_empty_2` (`nullsub_5`) — Empty library entry just before the encoder-initialisation wrapper; contains only a return instruction. [high]
- **`0x00016D03`** `ambe_encoder_init` (`sub_16D03`) — Library entry that initialises the encoder state through `0x00024D78`. [high]
- **`0x00016D0D`** `ambe_decoder_init` (`sub_16D0D`) — Library entry that initialises the decoder state through `0x00028CF4`. [high]
- **`0x00016D17`** `ambe_lib_empty_3` (`nullsub_6`) — Empty slot between the decoder-initialisation and frame-fetch wrappers; two bytes, returns only. [high]
- **`0x00016D19`** `ambe_decoder_get_frame_info` (`sub_16D19`) — Library entry for querying decoded tone info (decoder counterpart of `ambe_encoder_get_tone`): calls `0x00028DF5` → `0x00028B54` on the last synthesised parameter set (`+0x238`, linearised flag `T0=1`), writing the decoded tone index and dB level to the caller's two-word buffer (`0xFF` and `-90` when not a tone) and returning 1 for a tone frame or 0 otherwise. [high]
- **`0x00016D23`** `ambe_encoder_get_tone` (`sub_16D23`) — Library entry that calls `0x000250C6` to read the tone number (0xFF when none) and level the encoder detected. [high]
- **`0x00016D2D`** `ambe_lib_return0_a` (`sub_16D2D`) — First of four consecutive library stubs after the tone query; sets T0 to 0 and returns. [high]
- **`0x00016D31`** `ambe_lib_return0_b` (`sub_16D31`) — Unused library stub: second in the group at 0x16D2D, always reports zero. [high]
- **`0x00016D35`** `ambe_lib_return0_c` (`sub_16D35`) — Third stub of the group; it has no callers and returns a constant 0 in T0. [high]
- **`0x00016D39`** `ambe_lib_return0_d` (`sub_16D39`) — Last stub before the bit-packing helpers, returning 0 without touching memory. [high]
- **`0x00016D3D`** `unpack_words_to_bytes` (`sub_16D3D`) — Splits each 16-bit word into two byte-per-word values, high byte first; unused helper for the packed codec format. [high]
- **`0x00016D63`** `pack_bytes_to_words` (`sub_16D63`) — Reverse of the previous helper: joins pairs of bytes, high byte first, into 16-bit words. Not called. [high]
- **`0x00016D90`** `fec_lib_return0_a` (`sub_16D90`) — Stub at the start of the FEC wrapper group; only returns zero. [high]
- **`0x00016D94`** `fec_init` (`sub_16D94`) — Library entry that initialises FEC encoder or decoder state through `0x00026A16`. [high]
- **`0x00016D9E`** `fec_get_error_stats` (`sub_16D9E`) — Library entry that calls `0x00026664`, which copies nine error-statistics words out of the FEC decoder state. [high]
- **`0x00016DA8`** `fec_lib_return0_b` (`sub_16DA8`) — Uncalled stub placed after the statistics wrapper; the result is always 0. [high]
- **`0x00016DAC`** `fec_lib_return0_c` (`sub_16DAC`) — Uncalled stub placed directly before the FEC encode wrapper; does nothing except clear T0. [high]
- **`0x00016DB0`** `fec_encode_frame` (`sub_16DB0`) — Library entry that expands 48 voice bits to 72 coded bits through `0x0002B1B9`. [high]
- **`0x00016DBA`** `fec_decode_frame` (`sub_16DBA`) — Library entry that corrects 72 received soft bits through `0x000269B9`, adding one stack argument. [high]
- **`0x00016DFD`** `popcount_words` (`sub_16DFD`) — Counts the one bits in T0 consecutive 16-bit words; it has no direct caller. [high]
