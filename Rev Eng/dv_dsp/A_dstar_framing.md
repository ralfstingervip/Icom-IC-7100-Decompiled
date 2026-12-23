# D-STAR framing (bit-level transmit and receive)

This is the D-STAR protocol layer of the DV DSP. It turns header, voice, slow-data and DD blocks into a serial bit stream for the GMSK modulator, and turns demodulated bits back into a checked radio header, 72-bit voice frames and 6-byte slow-data packets.

It never touches audio samples or hardware. The DV controller (`A_dv_controller.md`) calls it once per bit in each direction. The GMSK modem supplies hard and soft bits; the vocoder interface supplies and consumes the 72-bit voice frames.

Several header-repair functions (station-history matching, brute-force correction of one character) are complete in the image but nothing calls them in this build.

## How it works

**Transmit.** `dstar_tx_bit_generator` (`0x0001017B`) is a state machine on `0x8F50`. It sends an alternating preamble (632 bits by default), the 15-bit frame sync `111011001010000`, then the 660-bit coded header. After that it repeats 72 voice bits and 24 slow-data bits. A 24-bit data sync `101010101011010001101000` replaces the slow data at the start of every 21-frame superframe. The end of a transmission is 32 alternating bits followed by `000100110101111 0`.

**Header coding.** The 41-byte header (3 flag bytes, RPT2, RPT1, UR, MY 8+4, CRC) is protected with the reflected CRC-CCITT (initial value 0xFFFF, inverted, low byte first). It then goes through a rate-1/2, K=3 convolutional code with G1 = 1+D+D² and G2 = 1+D², a 24-bit-stride interleaver, and the x⁷+x⁴+1 scrambler seeded with 0xFF. The scrambler restarts for every slow-data block.

**Receive.** `dstar_rx_bit_machine` (`0x00010CDC`) uses state `0x8F3E`. It collects 660 hard bits for the header (de-interleaved and descrambled), or enters late on a data sync. It gives each voice bit its position in the frame (LSB first within each byte), descrambles slow data, and re-synchronises on the last 16 bits (`0xB468`) of the data sync. It tolerates a host-set number of sync bit errors and declares end of transmission on the end pattern or after too many missed syncs.

**Slow data.** Packets are 6 bytes, sent across two voice frames. The type byte is 0x5n for header text in 5-byte pieces, 0xC2 for digital code squelch (the same BCD byte twice), or 0x66 for filler. Everything else goes to the host unchanged.

**Priority after each voice frame:** digital-squelch packet, the first header copies, user slow data, then repeated header or filler.

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| `0x8F50` | TX state: 2 preamble, 3 frame sync, 4/5 header, 6 voice, 7 squelch code, 8 user packet, 9 filler, A header in slow data, B data sync, C/D end pattern, E idle, F DD block | switch in `0x0001017B` |
| `0x8F3E` | RX state: 0x11 reset, 0x13 hunting, 0x15/0x16 header, 0x17 voice, 0x18 slow data, 0x19 sync gap, 0x1A DD bytes | switch in `0x00010CDC` |
| `0x8E68` | RX bit shift register; its last 32 bits are compared with 0x555509AF (end pattern) | `0x00010CDC` |
| `0x8AE4` | 41-byte TX header, one byte per word | `0x00011E9A`, `0x00010AD1` |
| `0x8E8A` | 83 bytes of convolutionally coded TX header | `0x00010AD1` |
| `0x8B5C` | RX header work area; +0x7B and +0xF6 are the station-history tables | `0x00011B29` |
| `0x8E4E` | Header result: 0x64 CRC good on air, 0x65 good from slow data, 0x67 CRC bad, 0x68 default/unrepaired | `0x00011D2F`, `0x00015A70` |
| `0x8F5C`..`0x8F64` | Preamble length, two sync-error limits, lost-sync limit, end-pattern limit (defaults 632,1,3,5,2) | `0x00011ED0`, `0x00011F35` |
| `0x8B5A` | Digital-squelch code to transmit; 100 or more disables it | `0x0001017B`, `0x00010133` |
| `0x9C94` | CRC-CCITT reflected table (0x0000, 0x1189, 0x2312, 0x329B, …) | dumped and compared |
| `0x9494`,`0x9694`,`0x9894`,`0x9A94` | Four 4-state decoder tables, 8-bit window | `0x00011C50` |
| `0xA582` | Bit masks 01..80 used by the interleaver | dumped |
| `0xA37A` / `0xA328` | Default TX header (`DIRECT`) / blank RX header | dumped |
| `0xA592` / `0xA5A2` | `CQCQCQ  ` / `DIRECT  ` | dumped |

## Interfaces

- Called by the DV controller: `0x000157BB` starts TX, `0x000157E1` pulls each TX bit, `0x00015A70` pushes each RX bit.
- Host commands reach it through `0x000133B3`: TX header (`29 03`), squelch code (`03 05`), sync parameters (`0C 31`).
- Voice bits come from `0x00014201` (vocoder) through the buffer returned by `0x00010BFE`.

## Open questions

- The history and brute-force repair functions have no callers. They may belong to a feature disabled in this build or be reached only in another product.
- State 0xF and 0x1A carry 12-byte blocks that match the DD path of the host link, but the IC-7100 has no documented DD mode. The receive-side forwarding also looks unfinished (see `A_host_link.md`).

## Functions

- **`0x00010000`** `dstar_rx_copy_slow_packet` (`sub_10000`) — Copies the six received slow-data bytes at `0x8E5A` to the caller's buffer in AR0. [high]
- **`0x0001000D`** `dstar_rx_decode_csql_code` (`sub_1000D`) — Converts the packed BCD squelch code at `0x8E5C` to a binary value 0-99; returns 0xFF when either digit is not a decimal digit. [high]
- **`0x00010046`** `dstar_rx_process_slow_packet` (`sub_10046`) — Sorts one 6-byte received slow packet. Type 0xC2 with two equal data bytes returns the squelch code. Types 0x51-0x55 copy the next 5 header characters (1 for the ninth block) into `0x8B5C` at index `0x8F38`; after nine blocks it sets `0x8F44` to 3 so the header is checked again. Clears the packet-ready flag `0x8F4A`. [high]
- **`0x000100EC`** `dstar_rx_get_slow_type` (`sub_100EC`) — Returns the first byte (packet type) of the current received slow-data packet from `0x8E5A`. [high]
- **`0x000100F3`** `dstar_rx_copy_dd_block` (`sub_100F3`) — Copies a received 12-byte data block from `0x8E50` to AR0 and sets `0x8F4A` to 2, meaning taken. [high]
- **`0x00010106`** `dstar_tx_request_end` (`sub_10106`) — Clears `0x8F3A`, which tells the TX bit generator to finish with trailing frames and the end pattern. [high]
- **`0x0001010E`** `dstar_scramble_bit` (`sub_1010E`) — Advances the 7-bit scrambler x⁷+x⁴+1 whose state AR0 points to and XORs its output with the bit in T0. The same routine scrambles on TX and descrambles on RX. [high]
- **`0x00010133`** `dstar_tx_write_csql_bcd` (`sub_10133`) — Takes the squelch code `0x8B5A` modulo 100, converts it to two BCD digits in one byte and stores it through AR0, advancing the pointer. [high]
- **`0x0001017B`** `dstar_tx_bit_generator` (`sub_1017B`) — Produces the next transmitted bit from the state in `0x8F50`: preamble, frame sync, interleaved and scrambled header, then alternating 72-bit voice and 24-bit slow-data blocks. It inserts the data sync every 21 frames (`0x8E72`), chooses squelch, header, user or filler slow data, and sends a header repeated inside slow data in 5-byte pieces. If no voice frame is ready it sets the underrun flag `0x8F54`. When the end is requested it sends three trailing frames, 32 alternating bits, the 16-bit end word and two idle symbols (value 0xF), then sets done in `0x8F56`. It copies six status words from `0x8F50` to the caller. [high]
- **`0x00010ABE`** `dstar_tx_load_user_packet` (`sub_10ABE`) — Copies a 6-byte user slow-data packet into `0x8B40` and marks it pending by setting `0x8F5A` to 1. [high]
- **`0x00010AD1`** `dstar_tx_encode_header` (`sub_10AD1`) — Convolutionally encodes the 41 header bytes at `0x8AE4` plus tail bits (rate 1/2, K=3, G1=1+D+D², G2=1+D²) and packs the 660 result bits into 83 bytes at `0x8E8A`. [high]
- **`0x00010B8E`** `dstar_tx_start` (`sub_10B8E`) — Resets every TX framing variable, stores the data-mode flag T0 in `0x8F3C`, seeds the scramblers, encodes the header and puts the generator in the preamble state. [high]
- **`0x00010BE5`** `dstar_tx_load_dd_block` (`sub_10BE5`) — Copies a 12-byte data block from AR0 into the TX buffer and sets `0x8F5A` to 3 so the generator sends it as a DD block. [high]
- **`0x00010BFE`** `dstar_tx_get_voice_buffer` (`sub_10BFE`) — Clears the 72-bit voice buffer at `0x8B36`, marks it filled (`0x8F58`=1) and returns its address for the vocoder to write into. [high]
- **`0x00010C1D`** `dstar_rx_reset_status` (`sub_10C1D`) — Resets the RX status words around `0x8F40` and copies the nine-word status block to the caller. [high]
- **`0x00010C58`** `popcount32` (`sub_10C58`) — Counts the ones in the 32-bit accumulator; used to count bit errors against the sync and end patterns. [high]
- **`0x00010C6A`** `dstar_rx_enter_hunt` (`sub_10C6A`) — Clears the bit counters, shift register and packet flags, seeds the scrambler (`0x8F32`) to 0xFF and `0x8E82` to 0x60 (plus `0x8E86` to 0x30 if `0x8F40` is 2), then puts the RX framer in state 0x13 (hunting for sync). [high]
- **`0x00010CDC`** `dstar_rx_bit_machine` (`sub_10CDC`) — Consumes one hard bit (bit 0 of T0; the soft value is not used here) and advances state `0x8F3E`. It fills the 83-byte hard header buffer `0x8E8A`, de-interleaved and descrambled, writes the position of each voice bit in the 72-bit frame (LSB first within each byte) to `0x8F48` with flag `0x8F46` (1 valid, 3 frame complete), and gathers descrambled slow data in threes, raising `0x8F4A` for each full packet. In the window of 22-26 bits (`0x8E82`) around the expected data sync it compares only the last 16 bits with the sync tail `0xB468`: the first sync may have up to `0x8F5E` bit errors, later ones fewer than `0x8F60`. Reception ends (`0x8F40`=3) on the end pattern or when missed syncs exceed `0x8F62`; `0x8F40`=4 means no sync was found in the first window. A voice frame equal to the null pattern 9E 8D 32 88 26 1A 3F 61 E8 sets `0x8F4C` to 2; if the slow data after it is the packet-loss filler E7 84 76, `0x8F4C` becomes 1 and the slow data is replaced. [high]
- **`0x000115A1`** `dstar_rx_arm` (`sub_115A1`) — Stores the expected data-mode flag T0 in `0x8F3C` and re-initialises the RX status words so that a new transmission can be received. [high]
- **`0x000115DA`** `dstar_rx_set_header_result` (`sub_115DA`) — Stores T0 in the header-result word `0x8E4E`; no caller in this image. [high]
- **`0x000115E1`** `dstar_rx_get_header_result` (`sub_115E1`) — Returns the header-result word `0x8E4E`; no caller in this image. [high]
- **`0x000115E8`** `dstar_rx_clear_header_result` (`sub_115E8`) — Writes zero to `0x8E4E` once the DV controller has handled the header event. [high]
- **`0x000115F0`** `history_match_call8` (`sub_115F0`) — Compares an 8-character callsign with the same field in three stored headers (stride 0x29 words). When fewer than two characters differ, the stored callsign overwrites the received one. [high]
- **`0x00011645`** `history_match_mycall12` (`sub_11645`) — Does the history comparison for the 12-character MY field (callsign plus 4-character suffix) and copies the stored text on a near match. [high]
- **`0x0001169A`** `crc_ccitt_step` (`sub_1169A`) — Folds one byte into the running reflected CRC-CCITT at `0x8F36` using the 256-entry table at `0x9C94`. [high]
- **`0x000116BE`** `crc_ccitt_range` (`sub_116BE`) — Runs the header CRC over all bytes from AR0 to AR1, starting at 0xFFFF, and returns the inverted result. [high]
- **`0x000116EC`** `dstar_header_crc_check` (`sub_116EC`) — Calculates the CRC over the first 39 header bytes and compares it with bytes 0x27/0x28; returns 0 when they agree. [high]
- **`0x00011713`** `header_repair_from_history_b` (`sub_11713`) — Tries to repair a header with a bad CRC by replacing its UR and MY fields with near matches from history table B at +0xF6. The CRC is checked once, after both replacements: if it is good the header is accepted with result 0x64, otherwise the result is 0x68. Has no caller. [high]
- **`0x0001178A`** `match_direct_keyword` (`sub_1178A`) — Counts differences between an 8-character field and `DIRECT  `, and writes the exact keyword when the field is close enough. [high]
- **`0x000117C9`** `match_cqcqcq_keyword` (`sub_117C9`) — Counts differences between the UR field and `CQCQCQ  `, and writes the exact text when the field is close enough. [high]
- **`0x00011808`** `header_repair_all_fields` (`sub_11808`) — Attempts a full header repair: repeater fields against `DIRECT` (a match in one is copied to the other and the first flag byte is cleared), UR against `CQCQCQ`, MY and every field without a keyword match against history table A at +0x7B. The CRC is checked once, at the end: result 0x64 if good, else 0x68. Not referenced in this build. [high]
- **`0x0001190D`** `dstar_rx_get_header_result_2` (`sub_1190D`) — Second accessor that returns `0x8E4E`; it is identical in effect to `0x000115E1` and also unused. [high]
- **`0x00011914`** `history_restore_exact_header` (`sub_11914`) — Compares the 36 callsign characters of the received header with the three entries of history table A. On an exact match it copies the whole stored header over the received one and returns 0, else 1. [high]
- **`0x00011980`** `history_lookup_wrapper` (`sub_11980`) — If the history search finds the same callsigns, accepts the stored header as good (result 0x64); otherwise records result 0x68. Part of the repair feature that nothing calls. [high]
- **`0x000119B9`** `header_bruteforce_letter` (`sub_119B9`) — Tries A to Z, space and `/` in one character position and checks the CRC for each; stops at the first value that gives a valid header. [high]
- **`0x00011A12`** `header_bruteforce_digit` (`sub_11A12`) — Tries the digits 0 to 9 in one character position, checking the header CRC each time. [high]
- **`0x00011A4D`** `header_repair_single_char` (`sub_11A4D`) — Scans the callsign fields for characters outside A-Z, 0-9, space and `/`. If exactly one is invalid it calls the letter and digit searches on that position, copying the repaired header to `0x8BAE` and returning 0x64 on success, or returning 0x68 on failure. Unused in this build. [high]
- **`0x00011B29`** `history_update_lru` (`sub_11B29`) — Records a header in one of the two three-entry history tables: table A (+0x7B) when the result `0x8E4E` is 0x64, else table B (+0xF6). A header already in the table is only made the newest; otherwise the entry whose age counter (+0x171 for A, +0x174 for B) is 0 is overwritten. The newest entry gets counter 2, the more recent others drop by one, and the index is kept at +0x177/+0x178. No caller found. [high]
- **`0x00011C2A`** `dstar_rx_copy_header` (`sub_11C2A`) — Copies the accepted 41-byte header at `0x8BAE` to AR0 for the host-link header message. [high]
- **`0x00011C37`** `dstar_rx_load_blank_header` (`sub_11C37`) — Overwrites the RX header work area `0x8B5C` with the blank template at `0xA328`. [high]
- **`0x00011C50`** `dstar_header_conv_decode` (`sub_11C50`) — Decodes the rate-1/2 convolutional header. It follows a 4-state machine for 332 steps, using an 8-bit window of received bits as index into one table per state (`0x9494`, `0x9694`, `0x9894`, `0x9A94`). Each table entry holds the next state in bits 0-1 and the decoded bit in bit 4, so this is a table-driven look-ahead decoder rather than a full Viterbi search. [high]
- **`0x00011D2F`** `dstar_rx_evaluate_header` (`sub_11D2F`) — Evaluates the received header when `0x8F42` bit 1 is set. On late entry without a header (`0x8F44` b0 clear, `0x8F42` b0 set) it loads the blank header `0xA328` into `0x8B5C`/`0x8BAE` with result 0x68. Otherwise it decodes air headers, copies `0x8B5C` to `0x8BAE` and CRC-checks: good headers are copied to `0x8C00` (result 0x64 air, 0x65 slow data); a bad air header is still copied to `0x8C00` with result 0x67, while a bad slow-data header sets result 0. Returns `0x8E4E`. [high]
- **`0x00011E14`** `dstar_rx_begin_reception` (`sub_11E14`) — Loads the blank header, returns the framer to its start condition and sets `0x8F40` to 1 (reception started). [high]
- **`0x00011E26`** `dstar_rx_start_on_header_sync` (`sub_11E26`) — Called when the demodulator finds the 15-bit frame sync: begins reception and moves to state 0x15 to collect header bits. [high]
- **`0x00011E35`** `dstar_rx_start_on_data_sync` (`sub_11E35`) — Late entry when the demodulator finds the 24-bit data sync: begins reception, sets `0x8F42` to 3 and goes straight to voice state 0x17 without a header. [high]
- **`0x00011E4A`** `dstar_rx_full_reset` (`sub_11E4A`) — Clears all receive framing data, status words and flags and returns to hunting; used when DV mode is initialised. [high]
- **`0x00011E9A`** `dstar_tx_set_header` (`sub_11E9A`) — Copies 39 header bytes from AR0 to `0x8AE4`, calculates the CRC and appends it low byte first. [high]
- **`0x00011ED0`** `dstar_framing_defaults` (`sub_11ED0`) — Loads start-up defaults: the `DIRECT` header, 632 preamble bits, limits 1, 3, 5 and 2, and squelch code 0xFF (off). [high]
- **`0x00011F27`** `dstar_tx_set_inhibit_user_data` (`sub_11F27`) — Stores T0 in `0x8E78`, which stops the TX generator from choosing user slow-data packets. [high]
- **`0x00011F2E`** `dstar_tx_set_csql_code` (`sub_11F2E`) — Stores the digital-squelch code sent by the host in `0x8B5A`. [high]
- **`0x00011F35`** `dstar_set_sync_params` (`sub_11F35`) — Reads five big-endian 16-bit values from the host buffer into `0x8F5C`-`0x8F64`: preamble length, the sync error limits, lost-sync limit and end-pattern limit. [high]
