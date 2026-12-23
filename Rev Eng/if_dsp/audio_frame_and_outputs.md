# Audio frame, main loop, speaker and recorder outputs

This subsystem is the heartbeat of the DSP. The main loop waits for the audio DMA, unpacks one block of samples, runs receive and transmit processing, and prepares the output block. It mixes everything that the operator hears: received audio, transmit monitor, CW sidetone, key beeps, spoken announcements and recorder playback.

It also contains the voice announcement player (IMA ADPCM phrases from the SPI flash) and the exchange of 8 kHz audio with an external recorder over I2C.

## How it works

### Main loop

`dsp_main_loop` polls the EDMA pending register. When completion code 1 or 2 (or both) is set, `audio_dma_service` is called with the state of code 2 as buffer selector (ping or pong). Then at most one host command is taken from the FIFO before the audio check is repeated. No audio work is done in an interrupt.

### Sample rates

| Rate | Where | Evidence |
|---|---|---|
| 96 kHz | McASP0 samples, 8 per frame | 8 samples per 12 kHz tick |
| 48 kHz | IF processing after decimation, 4 per frame | loops of 4 |
| 12 kHz | audio, AGC, one per frame | 1750 Hz tone uses phase step 1750/6000·π; DTCS bit = 89 ticks = 134.8 Hz |
| 8 kHz | beep, sidetone, voice, recorder | frequencies are divided by 8000; two of three ticks |

So one frame is 83.3 µs. The CPU has to finish all processing within that time.

### Audio connections (McASP0)

| Direction | Serializer / slot | Frame offset | Signal |
|---|---|---|---|
| in | A left | +0x00 | receive IF (36 kHz range) or ACC/USB audio input in transmit |
| in | B left | +0x20 | microphone |
| in | B right | +0x40 | receive audio from the DV DSP |
| in | A right | +0x60 | modulation signal from the DV DSP |
| out | left 1 | +0x120 | ACC/USB audio (or 12 kHz IF) |
| out | left 2 | +0x160 | TX IF at 36 kHz range in transmit; tone signal (FM) or demodulated audio (RTTY) in receive |
| out | left 3 | +0x1A0 | FM discriminator output to the DV DSP |
| out | right 1 | +0x140 | analog AGC control voltage |
| out | right 2 | +0x180 | speaker audio |
| out | right 3 | +0x1C0 | microphone audio to the DV DSP |

The DV DSP connections agree with the other side: the DV DSP documentation finds on its I2S0 port modulation and speaker audio out, detected signal and microphone in, at 48 kHz. The IF DSP writes and reads these signals with 48 kHz content (every value covers two 96 kHz slots). The other partner names are inferred from the use of the signals. The offsets are taken from the code.

### Frame processing (`audio_frame_process`)

1. Prefetch the next 8 bytes of a voice phrase from flash, if requested.
2. `rx_chain` returns one block of receive audio; `acc_usb_output` makes the ACC/USB signal.
3. Mute and fade: flag 10 of command 0x00 opens the audio after 60 samples at 96 kHz (0.6 ms; the counter runs 8 times per frame) with a smooth rise (0.979/0.0206); closing fades with factor 0.825 per sample.
4. Sidetone, beep and voice at 8 kHz, interpolated to 96 kHz with a 3.6 kHz low-pass.
5. Recorder: every 12th 96 kHz sample (8 kHz) one playback sample is taken from the I2C receive block and one record sample is written. Peak limiters hold playback below 0.14137 (peak of the last 64 samples, 8 ms) and recording below 1.0 (last 128 samples, 16 ms). After 80 samples the blocks are exchanged and the DMA is re-armed.
6. Mix with volume (taper `min(x, 0.03x + 1.8x³)`, smoothed), clip, convert to integer (×2.126e9).
7. `tx_chain` for transmit, then the outputs for the DV DSP.

### Voice announcements

The flash holds a directory at 0x40000: entry `((phrase − 1)·4 + language)·8` = `{start address, length}`. The data are 4-bit IMA ADPCM at 8 kHz. The player keeps two 8-byte caches so that the SPI read of the next block happens once per frame outside the sample path. Command 0x48 stops a phrase at once by setting the abort flag in the interrupt.

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| 0x11817348 | audio frame structure, 800 bytes | cleared in `dsp_init`, filled by `audio_dma_service` |
| frame +0x80 / +0x1E0 | 80 playback / record samples (int16) | copied with the I2C buffers |
| frame +0x300 / +0x294 | receive audio, 8 floats, before the sum with the `rx_chain` result / after sum, mute gain and factor 0.45 | frame code |
| frame +0x2B4, +0x2B8, +0x2D8 | TX audio for recorder, playback to speaker, playback to TX | frame code |
| 0x1181625C | beep oscillator object | command 0x43 |
| 0x1181629C | sidetone oscillator object | `sidetone_and_beep` |
| oscillator | +0 cycles/sample, +4 phase, +8 duration step, +0xC duration counter (−1..0), +0x10 envelope (−1..0), +0x14 envelope step | `osc_next` |
| 0x1182DA9C | pointer to the voice player object (48 bytes) | `voice_player_ctor` |
| 0x11818A58 / 0x11818A5C | ADPCM predictor / step index | `ima_adpcm_decode` |
| 0x11821618 | IMA step table, 89 entries | decoded |
| 0x11822EC8 | IMA index adjustment, 16 entries | decoded |
| 0x1182D654 | sample index 0..79 of the I2C block | frame code |
| 0x1182D65C | level of GP7[6], toggled per block | frame code |
| 0x1182D6A0 / 0x1182D6A4 | mute gain / unmute delay | frame code |
| 0x1182DAB0 | audio processing enable | cleared during a firmware update |

## Interfaces

* Calls `rx_chain` ([rx_if_agc_filters.md](rx_if_agc_filters.md)) and `tx_chain` ([tx_chain.md](tx_chain.md)) once per frame.
* DV DSP through McASP0: discriminator and mic audio out, voice audio and modulation signal in.
* Main CPU (RX610) as I2C master through I2C0 (play, RX610 RIIC1 `0xAA` via DMAC1) and I2C1 (record, RX610 RIIC0 `0xAB` via DMAC2), 16-bit PCM, 8 kHz, 80 samples per block, paced at 10 ms by edges of GP7[6] on RX610 P8.6 (`../main_cpu/M03_if_dsp_link.md`).

## Open questions

* An IMA encoder exists but has no caller; recording is sent as plain PCM.

## Functions

- **`0x118113A8`** `dsp_main_loop` (`dsp_main_loop`) — Endless loop: services the ping or pong audio buffer when EDMA completion 1 or 2 is pending, then executes queued host commands; the newest filter (0x20/0x21) and notch (0x25) words are held back until the queue is empty. [high]
- **`0x11811204`** `audio_dma_service` (`sub_11811204`) — Clears the EDMA flags (0x66), and if audio is enabled splits the received block into the four input arrays of the frame, copies the six output arrays of the previous frame into the free transmit buffer, and runs `audio_frame_process`. [high]
- **`0x1180F498`** `audio_frame_process` (`sub_1180F498`) — Handles one 83 µs frame: voice prefetch, receive chain, ACC/USB output, mute fade, 8 kHz tones and voice, recorder playback and recording over I2C, speaker mix with volume and clipping, transmit chain, and conversion of the outputs for the DV DSP and the tone output. [high]
- **`0x11810788`** `audio_frame_process_part` (`sub_11810788`) — Not a separate function: tail section of `audio_frame_process` that selects the +0x160 output, clips it at ±0.999 and converts it to integer: in transmit the result of `tx_chain`, else with flag 11 of command 0x00 the demodulated audio (+0x2EC), else in modes 0x0B-0x0D the tone signal (+0x2DC), else silence. [high]
- **`0x1180ED60`** `af_mute_fade` (`sub_1180ED60`) — Out-of-line copy of the squelch mute, one 96 kHz sample per call: delay of 60 calls (0.6 ms) and exponential rise when flag 10 is set, fast exponential decay to zero when it is cleared. [high]
- **`0x11800258`** `volume_taper` (`sub_11800258`) — Converts a volume byte to gain: values below 2 give 0, else x = n/256 and result min(x, 0.03x + 1.8x³), an approximately logarithmic knob law; out-of-line copy. [high]
- **`0x118002D4`** `af_volume_apply` (`sub_118002D4`) — Multiplies a sample by the AF volume: recomputes the taper (with the < 2 deadzone) when command 0x42 changed and smooths the gain with 0.01/0.99 to avoid clicks; out-of-line copy of code inlined in the frame code. [high]
- **`0x1180EE70`** `sidetone_and_beep` (`sub_1180EE70`) — Produces one 8 kHz sample of CW sidetone (pitch 300 + 5·n Hz, keyed by flag 21) plus beep, each with its level, and updates the "beep sounding" and "sidetone active" status bits. [high]
- **`0x11800F9C`** `osc_start_continuous` (`sub_11800F9C`) — Sets an oscillator to a frequency without time limit and starts the attack ramp; a frequency near zero starts the release ramp instead. [high]
- **`0x11806234`** `osc_start` (`sub_11806234`) — Starts an oscillator with a frequency and a duration step, so that the duration counter runs from −1 to 0 and then releases the tone. [high]
- **`0x11800FF8`** `osc_ctor` (`sub_11800FF8`) — Constructs a 24-byte tone oscillator (allocating 24 bytes if null) from a cycles-per-sample frequency: phase 0, duration step 0, duration counter −1; when |freq| ≥ 1e-6 sets full-level envelope (−1) and attack step −0.1, otherwise sets release step +0.1 (leaving the envelope field untouched). [high]
- **`0x11801098`** `osc_next` (`sub_11801098`) — Returns the next sample of a tone: advances duration, envelope (0 silent to −1 full level, ±0.1 steps) and phase, returning sin(2π·phase) × envelope, and zeroes frequency, phase, envelope and step once envelope reaches 0; also used for the RTTY tones. [high]
- **`0x1180EE3C`** `osc_is_active` (`sub_1180EE3C`) — Tells whether a tone oscillator still produces sound, by testing whether its frequency word (+0) is at least 1e-6 in magnitude; `osc_next` zeroes that word when the tone has faded out. The beep status bit uses an inlined copy. [high]
- **`0x11809470`** `osc_dtor` (`sub_11809470`) — Destructor of the oscillator class: frees the memory only if the delete flag is set. [high]
- **`0x11800454`** `level_set_u8` (`sub_11800454`) — Stores byte/255 as a float in a level object (sidetone or beep volume). [high]
- **`0x11806374`** `level_set_u8_b` (`sub_11806374`) — Second instance of the byte-to-level conversion (n/255) for another level class; no separate caller, the code is inlined in command 0x42. [high]
- **`0x11810940`** `level_set_u16` (`sub_11810940`) — Stores a 16-bit value divided by 65535 as level; unused variant with finer resolution. [high]
- **`0x11811B40`** `voice_player_ctor` (`sub_11811B40`) — Creates the 48-byte voice player object (allocating 48 bytes if null) and zeroes all of its fields (not playing, cache addresses and buffers 0, abort flag 0); does not touch the static ADPCM state. [high]
- **`0x11806044`** `voice_player_reset` (`sub_11806044`) — Stops playback: clears the remaining count and the ADPCM predictor and step index. [high]
- **`0x11806070`** `voice_player_start` (`sub_11806070`) — Reads the 8-byte directory entry of a phrase and language from flash 0x40000 and sets start address, number of 4-bit samples and the first block request. [high]
- **`0x1180B428`** `voice_cache_prefetch` (`sub_1180B428`) — When the wanted block address changed, reads the next 8 ADPCM bytes from the SPI flash into cache B; called once per frame. [high]
- **`0x1180F1A4`** `voice_cache_select` (`sub_1180F1A4`) — Makes cache B current when it holds the needed block, returns the wanted ADPCM byte (loaded into A4; omitted by Ghidra) and prefetches the next block when remaining > 14; requests the needed block and returns 0 if neither cache has it; out-of-line copy. [high]
- **`0x1180F230`** `ima_adpcm_decode` (`sub_1180F230`) — Decodes one 4-bit IMA ADPCM code (returning 0 if the state pointer is null): difference ((2·(code&7)+1)·step + 1) >> 3 with sign, clamp to 16 bits, step index update within 0..88; out-of-line copy. [high]
- **`0x1180F2E0`** `voice_player_next_sample` (`sub_1180F2E0`) — Returns the next voice sample at 8 kHz (0 while the signed byte offset is negative): promotes/queries the 8-byte cache, requests the next block when remaining > 14, takes low nibble on even remaining count or high nibble with byte advance on odd, decodes it and counts down; resets the ADPCM state when called with remaining 0; out-of-line copy. [high]
- **`0x11811764`** `ima_adpcm_encode` (`sub_11811764`) — Compresses a 16-bit sample to an IMA ADPCM nibble with the same tables; no caller, left from a recorder function. [high]
- **`0x1180E8B0`** `acc_usb_output` (`sub_1180E8B0`) — Makes the ACC/USB output: receive audio, transmit monitor or, with flag 4 of command 0x01, the 12 kHz IF (silence in transmit); low-pass 5.4 kHz (AF) or 21 kHz (IF), level curve 10^(0.02n−2) up to 100 and 10^(0.01n−1) up to 200, then clip. [high]
- **`0x1180EC40`** `acc_usb_output_part` (`sub_1180EC40`) — Not a separate function: the branch of `acc_usb_output` that sends the post-AGC IF signal instead of audio. [high]
- **`0x118116A4`** `clamp_symmetric` (`sub_118116A4`) — Limits a float to ±limit; utility that is inlined at all output stages. [high]
- **`0x11811738`** `lerp` (`sub_11811738`) — Linear interpolation a + (b − a)·t; stand-alone copy of the arithmetic in the analog AGC curve. [high]
- **`0x11810CC4`** `poly_eval` (`sub_11810CC4`) — Evaluates a polynomial with the Horner scheme from a coefficient array; the filter designers contain inlined versions. [high]
- **`0x11810960`** `split_mantissa` (`sub_11810960`) — Halves the magnitude of a float until it is below 1 (at most 31 times), writes the reduced value back with its sign and returns the number of halvings; like `frexp` for values above 1. For magnitudes from 2^31 up and NaN it writes 0 and returns 0. No caller found. [high]
