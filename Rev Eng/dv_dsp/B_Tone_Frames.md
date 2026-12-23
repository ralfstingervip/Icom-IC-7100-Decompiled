# DV DSP vocoder: tone detection and tone frames

The vocoder has a separate path for signals that a speech model codes badly: single tones, DTMF, KNOX digits and call-progress tones. The encoder looks for them in the short-window spectrum. If one is found (or forced by the host), the frame is sent either as a dedicated tone frame or as a specially shaped voiced frame. The decoder regenerates the tone from its index and level, and the host can read back what was detected or received.

## How it works

Every tone has an 8-bit index:

| Index | Class (`tone_class`) | Meaning |
|---|---|---|
| 5..122 | 0 | Single tone, index × 31.25 Hz (bin of a 256-point FFT at 8 kHz) |
| 0x80..0x8F | 1 | DTMF pair |
| 0xA0..0xA3 | 2 | Call-progress pair |
| 0x90..0x9F | 3 | KNOX pair |
| other, 0xFF | 4 | No tone. 0x20 is the "nothing forced" initial index |

**Detection.** `encoder_tone_detect` runs once per half-frame when encoder flag bit 12 is set. It hands the 128-bin power spectrum to `classify_tone_spectrum`, which tries DTMF/KNOX pairs, then a single tone, then call progress. A pair is accepted only if the energy outside the tone windows is small enough (log-domain thresholds) and, for call progress, if the two tones are balanced. There is code to hold a dropped pair tone for a number of half-frames, but nothing was found that starts its counter (+3).

**Encoding.** `encode_tone_frame` handles classes 0-2 as native tone frames. These start with a 7-bit marker 0x7E in the b0 position. The four b1 bits stay 0, and an 8-bit code and an 8-bit level follow. The code is index+0x20 for single tones, index−0x80 for DTMF and index−0x90 for call progress. KNOX digits (and class 4) have no code in the bitstream. They are emulated as a voiced frame whose spectrum has two peaks at the right harmonics with linear skirts.

**Decoding.** `decode_tone_frame` reverses the mapping. It converts the index into (f0, harmonic numbers) with the tables below, so the ordinary voiced synthesiser can generate the tone. For single tones f0 = index/(harmonic+½) with harmonic = index/16.

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| `0x1966C` | DTMF low group 697/770/852/941 Hz (unit 8000/131072 Hz) | decoded values |
| `0x19674` | DTMF high group 1209/1336/1477/1633 Hz | decoded values |
| `0x1968C`, `0x1969C` | KNOX low 606/672/743/820 Hz and high 1052/1162/1297/1430 Hz | decoded values |
| `0x196AC` | Call-progress pairs {9,12} {12,13} {13,18} {9,15}, given as the first bin of each 5-bin window | `pick_call_progress_pair` |
| `0x19286` | f0 (Q15, 1.0 = 500 Hz) for each index 0x80..0xA3 | `decode_tone_frame`, `encode_native_tone` |
| `0x192CE` | Harmonic-number pair for each index 0x80..0xA3 | same; word address 0xC967 |
| encoder +0xA56 | Tone state: +1 forced level, +2 forced index, +3 hold counter, +4 last index, +5/+6 index per half-frame, +7..+0xA levels | `encoder_tone_detect`, `encoder_force_tone` |
| decoder +0x3BC/+0x3BD | Forced tone index and level | `decoder_force_tone` |

Example check: index 0x80 has f0 = 11369/32768 × 500 = 173.5 Hz and harmonics 4 and 7. That gives 694 Hz and 1214 Hz, which is the DTMF pair 697 + 1209 Hz.

## Interfaces

- Host calls: thunks `0x16CE1` (force tone in encoder), `0x16CEB` (force tone in decoder), `0x16D19` (read tone in the received frame) and `0x16D23` (read tone detected by the encoder).
- Levels cross the API in dB, clamped to about −60..+3. Internally they are Q11 log2 amplitudes (340 units per dB). −90 dB (−0x5A) is returned when there is no tone.
- The DTMF/KNOX pair search itself (`0x210AF`) and the purity test (`0x2134A`) lie in the lower half of the range.

## Open questions

- KNOX emulation uses a fixed fallback (f0 = 0x2E14, harmonics 2 and 3) for index 0xA3. The reason for this special case is not visible, since 0xA3 is a call-progress index and normally takes the native path.

## Functions

- **`0x000213DB`** `detect_single_tone` (`sub_213DB`) — Looks for one dominant tone. It takes the arg-max over 118 bins starting at bin 5, sums a 7-bin window around it and requires its log level to exceed that of the remaining energy by 0x1A93 (20 dB); this limit is stricter for peaks at or below bin 18 (0x2138, 25 dB) and again at or below bin 10 (0x2689, 29 dB). It then calls the purity test. It gives up at once if the previous index was a pair tone. The level is smoothed 0.875/0.125 when the same tone (±1 bin) was present before. It returns 1 and writes the index and two equal levels on success. [high]
- **`0x00021562`** `pick_call_progress_pair` (`sub_21562`) — Scores the four bin pairs at `0x196AC` by summing a 5-bin energy window around each tone, subtracting the energy between the tones when they are at least 6 bins apart, and returns the best pair index. [high]
- **`0x00021602`** `detect_call_progress` (`sub_21602`) — Decides whether the best call-progress pair is really present. It requires both tones to be within a factor of 4 in energy and the pair to exceed the residual energy by 0x23E0 (27 dB) in log level. Pairs less than 4 bins apart are rejected if the purity test finds only a single tone. It keeps the previous pair if one was active. It returns index 0xA0..0xA3 and one level per tone reduced by 0x400. [high]
- **`0x0002181A`** `classify_tone_spectrum` (`sub_2181A`) — Top of tone classification for one spectrum. It sums the 128 bins, gives up with 0xFF if the frame is silent, then tries DTMF/KNOX, single-tone and call-progress detectors in that order and returns the first index found. [high]
- **`0x00022994`** `write_tone_skirt` (`sub_22994`) — Fills log amplitudes on both sides of a tone harmonic with a straight-line decay. It starts at level T1 on the harmonics next to T0 and falls by AR1 per harmonic (0x200 in the caller), floored at −0x77FF. An existing larger value is not overwritten. [high]
- **`0x00022A89`** `encode_tone_frame` (`sub_22A89`) — Encodes a detected or forced tone. Classes 0-2 go to `encode_native_tone`. Otherwise it builds a voiced parameter set with the two tone harmonics from tables `0x19286`/`0x192CE`, adds skirts around both, quantises pitch, writes voicing index 15 (all bands voiced) and quantises the amplitudes like speech. It also stores the pitch value in the predictor state. [high]
- **`0x00024D41`** `encoder_force_tone` (`sub_24D41`) — API routine that stores a requested tone index and the converted log2 level in the encoder tone state (+0xA57/+0xA58), and returns flag 0x4000 for the caller to pass to the encoder. The encoder initialiser calls it with index 0x20 and −10 dB. [high]
- **`0x000250C6`** `encoder_get_detected_tone` (`sub_250C6`) — API routine reporting the tone the encoder last detected. It takes the later valid one of the two half-frame indices (0xFF if none), averages its two levels for pair tones (index ≥ 0x80) or uses the single level otherwise, and converts the result to dB for the caller. If word +0xA56 is non-zero it reports the forced tone (+0xA58, +0xA57) instead. [high]
- **`0x000287E7`** `decode_tone_frame` (`sub_287E7`) — Decodes a received tone frame. It reads the 8-bit code and 8-bit level and maps codes 0-15 to DTMF, 16-19 to call progress and 0x25-0x9A to single tones; any other code is rejected with return value 1. For single tones it chooses harmonic index/16, with hysteresis against the harmonic used in the previous frame, and computes f0 by division. For pairs it takes f0 and both harmonics from the tables. All other amplitudes are set to −0x5000 and the result is copied to both half-frames. [high]
- **`0x00028A00`** `build_forced_tone_params` (`sub_28A00`) — Builds a type-3 (tone) parameter set for a host-requested tone in the decoder. It handles single tones with an `fdiv` for f0 and pairs through the two tables, clamps the harmonic count to 9..56 and returns 0 if the index is not a tone. [high]
- **`0x00028B1C`** `amp_to_log2_clamped` (`sub_28B1C`) — Converts a linear amplitude and exponent back to Q11 log2 amplitude (`log2_l` + 15, clamped to 0..0x7800); a zero amplitude returns 0. Used by `0x00028B54` when reading a decoded tone level after synthesis has linearised it. [high]
- **`0x00028B54`** `params_get_tone` (`sub_28B54`) — Extracts tone index and dB level from a parameter set. It finds the tone's harmonic from the class, reads the amplitude (T0 selects linear or log form), adds the 0x800 pair correction where needed and converts to dB. Without a tone it writes 0xFF and −90 and returns 0. [high]
- **`0x00028C83`** `decoder_force_tone` (`sub_28C83`) — API routine that stores a tone index and level in the decoder state (+0x3BC/+0x3BD). An index of class 4 is replaced by 0x20. It returns flag 0x4000, which the caller passes to the decoder to activate the tone. [high]
- **`0x00028DF5`** `decoder_get_received_tone` (`sub_28DF5`) — API wrapper around `params_get_tone` applied to the decoder's last synthesised parameters (+0x238), using the linear-amplitude form. [high]
- **`0x00029A46`** `encode_native_tone` (`sub_29A46`) — Writes a dedicated tone frame. It fills a type-3 parameter set (f0, one or two harmonics at the tone level, everything else −0x5000), then emits marker 0x7E in 7 bits, skips the four b1 bits (left 0), and writes the 8-bit tone code and an 8-bit level computed as level × 34/4096 limited to 0..255. For call-progress tones it reads f0 and the harmonics from table entries 0x90-0x93 (KNOX) instead of 0xA0-0xA3; the transmitted bits do not depend on this. [high]
- **`0x0002A937`** `tone_class` (`sub_2A937`) — Maps a tone index to its class: 0 single, 1 DTMF, 2 call progress, 3 KNOX, 4 none. Nearly every tone routine starts with this call. [high]
- **`0x0002A983`** `tone_db_to_log2` (`sub_2A983`) — Converts a level in dB, limited to −60..+3, to the internal Q11 log2 amplitude by a multiply and offset. [high]
- **`0x0002A9B6`** `tone_level_to_log2` (`sub_2A9B6`) — Converts a requested dB level for a given tone. It calls `tone_db_to_log2` and subtracts 0x800 (6 dB) for DTMF and call-progress pairs so the pair does not exceed the requested total. For KNOX or no tone it stores level 0 and returns 0; otherwise it returns 1. [high]
- **`0x0002A9F6`** `log2_to_tone_db` (`sub_2A9F6`) — Inverse conversion from Q11 log2 amplitude to dB with rounding, limited to −0x3C..+3. [high]
- **`0x0002AD9C`** `encoder_tone_detect` (`sub_2AD9C`) — Runs the tone classifier for half-frame T2 when encoder flag bit 12 is set and stores index and levels in the tone state. If a pair tone (index ≥ 0x80) disappears, the previous index is kept while the hold counter at +3 is positive, with levels set to −0x4FFF. The counter is cleared at every detection and no code was found that sets it above 0, so this hold appears to be inactive. With detection disabled it writes 0xFF and zero levels. [high]
- **`0x0002B420`** `tone_level_to_db` (`sub_2B420`) — Converts an internal tone level to dB for the API, adding 0x800 for DTMF and call-progress pairs. For KNOX or no tone it stores −90 dB and returns 0. [high]
