# Cloning and ICF files

The complete user configuration of the IC-7100 (memories, set mode, call signs, repeater list, voice/keyer/RTTY texts) lives in one image of 0x1DF40 bytes in external non-volatile memory. This part moves that image out of and into the radio in two ways: over the serial line with Icom's clone protocol (PC cloning software or another IC-7100), and as a text file with extension `.icf` on the SD card. Both use the same record form (address, length, data in ASCII hex) and the same checks after loading.

The image is only accepted when it carries the format mark `IcomCloneFormat3` and a known map revision. After that every group of records is checked and repaired, and if the VFO settings are not usable for this radio's bands the next start performs a partial VFO reset.

## How it works

### Serial clone protocol

Port SCI2, the CI-V/USB line, at 9600 baud, optionally raised to 38400 by command E8. Frames are `FE FE <to> <from> <cmd> <data> FD`. Received frames must be addressed to `EE`; the sender's address is kept in 0381 and used for the answers, which come from `EE`.

| Cmd | Direction | Data | Action |
|---|---|---|---|
| E0 | to radio | model `33 93 00 01` (either half may be 00) | radio answers E1 |
| E1 | from radio | model, then 38 bytes: `26 02`, comment (16), region/option bytes AF1A-AF1D as 8 nibbles, option values, firmware tag `4.12-E00` (8) | identity |
| E2 | to radio | model | radio sends E3, all E4 records, E5 |
| E3 | both | model, optional option byte | start of an image |
| E4 | both | ASCII hex: address (8 digits), length (2, up to 0x20), data, checksum (2) | one record |
| E5 | both | `Icom Inc.` and record count modulo 256 as 2 hex digits | end of image |
| E6 | from receiver | `00` accepted, `01` failed | result |
| E8 | both | model, `00 00 02 n`: n = 0 gives 9600, n = 1 gives 38400 baud. The radio itself sends n = 1, or model and `03` (0388 b7) | link control |

Checksum of E4: two's complement of the sum of the binary bytes (address, length, data). Permitted frame lengths, counted with only one `FE` (table 0xFFF9824B): E0 and E2 9, E3 9-10, E4 17-81, E5 16, E8 10-28. E1, E6 and E7 are not accepted.

Condition bits per command (table 0xFFF9825D: E0 `50`, E1 `C6`, E2 `56`, E3 `5A`, E4 `AE`, E5 `AE`, E6 `C6`, E7 `C6`, E8 `52`): b7 only while receiving, b6 not while receiving, b5 the peer address must be the one already known, b4 model must match, b3 not when this radio is the master, b2 not after an error, b1 not in the SD states of 0xFFF68CCA.

| State 0374 | Meaning |
|---|---|
| 0 | idle |
| 1 | ready (clone screen open) |
| 2 | receiving an image |
| 3 | sending an image |
| 4 | finished correctly |
| 5 | error |

Radio-to-radio cloning: the master sends E8 (38400 baud), waits 0x14 ticks, switches its own port and starts sending E3 as if E2 had been received.

### Image addresses

| Address in frame / file | Location in non-volatile memory |
|---|---|
| 00000-1DE7F | same address |
| 1DE80-1DF1F | + A8FF x 0xA0: the current slot of the rotating operating-state store |
| 1DF20-1DF2F | 1E380 |
| 1DF30-1DF3F | 1E390, format mark `IcomCloneFormat3` |

Ranges sent: 0-1DF3F (0xFFF7DD70), or without byte 1CD33 when this radio is the master (0xFFF7DD80). At the start of a serial load the marks at 1FBF0 and 1E390 are overwritten with FF, so that a broken transfer is noticed at the next start.

### ICF file

Plain ASCII, every line ended by CR LF:

```
33930001
#Comment=<text>
#MapRev=<1 or 2>
#EtcData=<8 hex digits>
<address 8 digits><length 2 digits><data 2 x length digits>
...
#CD=<32 hex digits>
```

Data lines carry no checksum. `#CD` is a standard MD5 digest (`md5_init` 0xFFF29C7C, `md5_update` 0xFFF29C9F, `md5_final` 0xFFF29D18, `md5_transform` 0xFFF29D98). The hashed message is the 6 bytes `33 33 99 33 33 93` from 0xFFF9823C, followed by every data line in file order, converted from hex text to bytes: address (4 bytes), length (1 byte) and data. The first line, the `#` lines and the line ends are not hashed. Loading and saving use the same calculation (0xFFF0DB2F). `#MapRev` may be 1 or 2; when saving in the older format (C433 = 1) the revision byte at 1C385 is changed in the output.

`#EtcData` describes the hardware the file was made on:

| Bits | Content |
|---|---|
| 29, 27 | results of 0xFFF29BAE and (inverted) 0xFFF29B28 |
| 26, 25 | AF1A b7, b1 |
| 24 | AF1B b5 |
| 21-18 | region number (0xFFF29B69) |
| 17-16 | 0xFFF29B9C (AF1B b7-b6) |
| 14, 13, 11, 7 | AF1C b5, b1, b0, b7 |
| 10 | AF1D b7 |
| 9, 8 | AF1B b1, b0 |
| 6, 3, 0 | number of ones in the other bits, modulo 8 |

### SD card state machine (0xFFF0DB2F, state 8B70)

Loading (8B6F = 1) reads the file twice. The first pass (8AC3 = 1) checks the first line, map revision, `#EtcData` and every line and calculates the digest; only if it equals the `#CD` line the file is rewound and programmed in the second pass.

| State | Loading | Saving |
|---|---|---|
| 9 | wait until the file system reports 11C58 = 0E, open the file named at 11C83 | wait for 11C58 = 0D, look for the folder |
| 2 | wait for open | - |
| 3 | read a line (up to 0x51 characters into 8B74) | build and write the next line |
| 4 | process the line | wait for the write |
| 7 | rewind finished, start second pass | - |
| 5 | close, then validate and report | - |
| 6, 8 | - | check free space / create the folder |
| 1, 0B, 0C | - | test for an existing file, open it or create a new one |
| 0F | - | close and finish |
| 0E, 0A, 0D | - | after an error: close, delete the file, finish |

When DAE6 becomes nonzero (inferred: abort request) the code from 0xFFF0E366 waits for pending file operations, closes and deletes the unfinished file. Card full (8B72) and other errors (8B73) show message 0x2A or 0x28.

The load filter 8AC0 selects which addresses may be changed (table 0xFFF7DDE8):

| 8AC0 | Address ranges | Matches menu choice (inferred) |
|---|---|---|
| 0 | 0-1DF3F | ALL |
| 1 | 0-187C6, 1880F-1B5B8, 1B61D-1D23F, 1D242-1DF3F | Except My Station |
| 2 | B6CB-187C6, 1D242-1D9EC | Repeater List Only |

### Checks after loading (0xFFF0D4F9)

Format mark and map revision; operating states (frequency and mode of VFO, call channel, DR and weather mode); all memories of the 5 banks (channels 1-109 in the first bank, 1-99 in the others); last frequency; 11 memo pad records; 13 x 3 band stacking registers; 30 user band edges; auto-repeater ranges; repeater list. The result is 0 (rejected), 1 (accepted, something was corrected) or 2 (accepted unchanged). Then C42E/C42F and the preserved byte 1CD33 are restored and the valid-memory mark `SX3393 V4.01-E00` is written to 1FBF0, or `VFO Rst` if the VFOs have to be reset.

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| 0374 | clone state | 0xFFF0C186 |
| 0378, 037C, 0380 | range list pointer, current address, record counter | 0xFFF0CE27 |
| 0381, 0382 | peer address, command being sent | 0xFFF0C852, 0xFFF0CD6B |
| 0385 | b7 bad command, b6 framing error, b5 confirmed, b4 sending finished, b3 stay on the screen, b2 master, b1 started by this radio, b0 load finished | 0xFFF0C852 ff. |
| 0386 | b7 failed, b5 option from E3, b2 file digest correct, b1 entries corrected, b0 VFO reset needed | 0xFFF0C33E, 0xFFF0D598 |
| 0387 | b7 send E1, b6 send image, b5 send E6, b4 send E8, b2 start delay | 0xFFF0CAC9 |
| 02A4, 02A8 | transmit pointer and busy flag | 0xFFF0CAC9 |
| 02B0 (0xC1), 02AC, 03F4 | receive ring, write and read index | 0xFFF0C95B |
| 8ACC, 03F8 | received frame and length (up to 0x50) | 0xFFF0CA0D |
| 8B1D | transmit frame | 0xFFF0CFC1 |
| 8B6F, 8B70 | SD operation (1 load, 2 save), state | 0xFFF0C94B |
| 8B74, 0400, 0404 | line buffer, file handle, transferred length | 0xFFF0DB2F ff. |
| 8BC8 / 03E4 | digest from the file / calculated digest | 0xFFF0C94B |
| NV 1C375 / 1C385 | image comment (16) / map revision (2) | 0xFFF0D746, 0xFFF0D705 |
| NV 1C3A0, 1C3E6, 1C42C | blank, select and mode bitmaps of the memories | 0xFFF0D49E |
| NV 1C951, 1C952 | saved DR and weather mode flags (BF33, BF34) | 0xFFF0D444, 0xFFF0D47F |
| NV 1FBF0 | valid-memory mark | 0xFFF1D4BD |

## Interfaces

- 0xFFF0C94B is called from the main loop and the file task. Bytes arrive through the SCI2 receive interrupt into the ring 02B0.
- Non-volatile memory: 0xFFF175AE read, 0xFFF1754D write. File system: 0xFFF5E13A open, 0xFFF5E1E1 read line, 0xFFF5E175 write, 0xFFF5E1CD close, 0xFFF5E20D rewind, 0xFFF5DF48 delete, 0xFFF5E27D poll result.
- Several verification functions here are short entries that jump into 0xFFF3F8DC-0xFFF3FD54; their code belongs to them (IDA stores it as a second chunk).

## Open questions

- What the option byte of E3 (8AD4 = 1, sets 0386 b5 and leaves the marks untouched) is used for by the PC software.


## Functions

- **`0xFFF0C17D`** `clone_state_get` (`sub_FFF0C17D`) — Returns the clone link state 0374 (0 idle, 1 ready, 2 receiving, 3 sending, 4 done, 5 error). [high]
- **`0xFFF0C186`** `clone_state_set` (`sub_FFF0C186`) — Stores the clone link state in 0374 and jumps to 0xFFF26A5C, which refreshes what depends on it. [high]
- **`0xFFF0C192`** `clone_tx_busy` (`sub_FFF0C192`) — Returns 02A8, nonzero while a clone frame is still leaving through SCI2. [high]
- **`0xFFF0C19B`** `clone_wait_tx_done` (`sub_FFF0C19B`) — Waits until 02A8 is zero and then programs the port back to baud code 3 (9600). [high]
- **`0xFFF0C1B1`** `clone_is_master` (`sub_FFF0C1B1`) — Returns 0385 b2, set when this radio drives another radio (radio-to-radio cloning). [high]
- **`0xFFF0C1C0`** `clone_enter_ready` (`sub_FFF0C1C0`) — Puts the link into state 1, clears the finished and failed flags (0385 b0, 0386 b7) and closes the voice/SD users 0xFFF66283, 0xFFF6F249, 0xFFF6F253 and 0xFFF6D9C0. [high]
- **`0xFFF0C1E9`** `clone_start_master` (`sub_FFF0C1E9`) — Resets the clone variables (0xFFF0C249), sets the master flag 0385 b2 and selects the clone baud rate through 0xFFF1C75C. [high]
- **`0xFFF0C1FC`** `clone_start_slave` (`sub_FFF0C1FC`) — Resets the clone variables without the master flag and selects the clone baud rate, the state in which the radio waits for a PC or another radio. [high]
- **`0xFFF0C20F`** `clone_progress_percent` (`sub_FFF0C20F`) — Returns (037C * 100 + 0xC80) / 0x1DF40, the percentage of the image already transferred, from the current address. [high]
- **`0xFFF0C249`** `clone_reset_vars` (`sub_FFF0C249`) — Zeroes the 24 bytes 0374-038B (state, address, counter, flags), the transmit busy flag 02A8 and the SD variables 8B6F-8B71, 8BC5, 8AC3, 8AC6, 8AC8, sets the stored map revision 8BC6 to 0xFF and the file handle 0400 to -1. [high]
- **`0xFFF0C2E0`** `clone_set_baud` (`sub_FFF0C2E0`) — Selects a baud code for SCI2 with 0xFFF06BE1 and re-enables reception (shared tail 0xFFF0C2B3). [high]
- **`0xFFF0C2E8`** `clone_begin_send` (`sub_FFF0C2E8`) — Closes the SD/voice users, clears range pointer, address and record count, sets state 3 and, when the request came from the other side (argument set, 0385 b1 clear), sounds beep 0x0F. [high]
- **`0xFFF0C33E`** `clone_finish_receive` (`sub_FFF0C33E`) — End of a received image: runs the checks of 0xFFF0D4F9. Result 0 goes to 0xFFF0CA3F; result 1 (accepted but entries were corrected) sets 0386 b1, any other result clears it. Then sets state 4, applies the fix-ups 0xFFF0D598 and, for a serial transfer, sounds beep 0x11. [high]
- **`0xFFF0C3B9`** `clone_begin_receive` (`sub_FFF0C3B9`) — Start of a received image (E3, argument 1, or SD load, argument 0): saves C42E/C42F in 8AC9/8ACA so that they survive the load, clears address and counter and sets state 2. A serial load also overwrites the marks at 1FBF0 and 1E390 with FF (0xFFF1D4EB, 0xFFF1D52B), so an interrupted transfer cannot leave a half-valid image; option byte 8AD4 = 1 skips that and sets 0386 b5. [high]
- **`0xFFF0C488`** `icf_store_line` (`sub_FFF0C488`) — Decodes one ASCII-hex record `address, length, data` of an ICF line (its only caller is 0xFFF0D815; serial E4 frames are stored by 0xFFF0C816 itself). Rejects bad hex, odd or too long data. Compares the span with the allowed ranges of the chosen load filter 8AC0: a record outside all ranges is skipped without being counted; of a record that crosses a range limit the bytes outside keep their present value; the rest is written with 0xFFF1754D. Then sets the progress address 037C to the record address and increments the record counter 0380. [high]
- **`0xFFF0C7BE`** `clone_model_mismatch` (`sub_FFF0C7BE`) — Compares the model bytes of a received frame with `33 93` and `00 01`; either pair may also be zero. Returns nonzero when the frame is for another model. [high]
- **`0xFFF0C816`** `clone_execute_command` (`sub_FFF0C816`) — Acts on a valid frame: E0 schedules the E1 identity, E2 starts a memory dump, E3 begins a load, E4 checks address (up to 1DF3F), length (up to 32) and checksum and writes the record straight to non-volatile memory with the address translation described above, E5 checks `Icom Inc.` and the record count, validates the image and answers E6 at once, E8 `00 00 02 n` selects 9600 (n=0) or 38400 (n=1) from 0xFFF98266. [high]
- **`0xFFF0C852`** `clone_validate_command` (`sub_FFF0C852`) — Checks a received frame: `EE` as destination, command E0-E8, length between the limits in table 0xFFF9824B, and the condition bits of table 0xFFF9825D (state, peer address, model, master, error, SD busy). A violation sets 0385 b7 instead of running 0xFFF0C816. [high]
- **`0xFFF0C94B`** `clone_poll` (`sub_FFF0C94B`) — Periodic task of cloning and ICF files. Without an SD job (8B6F = 0) it services the serial receiver, errors, the transmitter, finished transmissions and the delayed start. With an SD job it instead steps the state machine 8B70 (chunk at 0xFFF0DB2F) that loads (8B6F = 1) or saves (8B6F = 2) an ICF file: open, read and check every line in a first pass, compare the digest, rewind, program every line in a second pass, or write header, data lines and the `#CD=` line. Any error closes the file; an incomplete new file is deleted. [high]
- **`0xFFF0C95B`** `clone_rx_drain` (`sub_FFF0C95B`) — Takes the bytes collected in the ring 02B0 (write index 02AC, read 03F4) and routes `FE` to 0xFFF0C9A8, `FD` to 0xFFF0C9C9 and all others to 0xFFF0CA0D; returns 1 if any `FD` was processed, else 0. [high]
- **`0xFFF0C9A8`** `clone_rx_start` (`sub_FFF0C9A8`) — Handles `FE`: puts it at the start of frame buffer 8ACC with length 1; an unfinished frame of two or more bytes is reported as framing error (0385 b6). [high]
- **`0xFFF0C9C9`** `clone_rx_end` (`sub_FFF0C9C9`) — Handles `FD`: closes the frame. Fewer than five bytes is a framing error; a pending framing error is confirmed as 0385 b5. Then calls the validator 0xFFF0C852 and clears the buffer. [high]
- **`0xFFF0CA0D`** `clone_rx_store` (`sub_FFF0CA0D`) — Appends one byte to the frame buffer at 8ACC + 03F8; more than 0x50 bytes marks a framing error. [high]
- **`0xFFF0CA3F`** `clone_fail` (`sub_FFF0CA3F`) — Ends the transfer with failed flag 0386 b7, state 5, beep 0x14 (when its argument is nonzero, i.e. serial transfers) and baud code 3. [high]
- **`0xFFF0CA6C`** `clone_handle_errors` (`sub_FFF0CA6C`) — If one of 0385 b7-b5 (bad command, framing error) is set, clears them; during reception it marks the image as failed (0386 b7), enters state 5 and sounds beep 0x14. In every state except idle and sending it returns the port to 9600 baud. [high]
- **`0xFFF0CAC9`** `clone_tx_service` (`sub_FFF0CAC9`) — Chooses the next frame when the transmitter is free: E1 identity, E8 baud select, E6 result, the E3/E4/E5 stream, E8 stop, in that priority. Builds it with 0xFFF0CFC1 and starts SCI2 (TDR 0x88253) with the first byte. [high]
- **`0xFFF0CD6B`** `clone_stream_next` (`sub_FFF0CD6B`) — State machine of the outgoing dump: E3 header, one E4 record of up to 32 bytes per call over the range list chosen by 0xFFF0CE27 (0xFFF7DD70, or 0xFFF7DD80 as master), then E5 with the record count, and finally the finished flag 0385 b4. It does not wait for an E6 result, also not as master. [high]
- **`0xFFF0CE27`** `clone_range_init` (`sub_FFF0CE27`) — Selects the address range list for a dump: 0xFFF7DD80 (skips byte 1CD33) when this radio started a radio-to-radio transfer, otherwise 0xFFF7DD70 (0-1DF3F). Loads the start address into 037C, sets the record counter to 1 and the next command to E4. [high]
- **`0xFFF0CEE9`** `clone_range_next` (`sub_FFF0CEE9`) — Steps to the next address range when 037C has passed the current range end; sets next command 0382 to E5 at the sentinel range, otherwise increments the record counter 0380 (and 2C30). [high]
- **`0xFFF0CFC1`** `clone_build_frame` (`sub_FFF0CFC1`) — Writes `FE FE`, the peer address 0381, `EE` and the command to 8B1D, calls the payload builder for commands E1, E3, E4, E5, E6 and E8 (others get no payload) and appends `FD`. [high]
- **`0xFFF0D035`** `clone_put_E1_identity` (`sub_FFF0D035`) — Payload of E1: model bytes, then 38 bytes with `26 02`, the 16-character comment, region/option bytes AF1A-AF1D split into nibbles, option values and the 8-character firmware tag from 0xFFF9B480 (`4.12-E00`); returns the next pointer. [high]
- **`0xFFF0D0C4`** `clone_put_E3_header` (`sub_FFF0D0C4`) — Payload of E3: jumps to 0xFFF0D32C, writing the model bytes only and returning the next pointer. [high]
- **`0xFFF0D0C7`** `clone_put_E4_record` (`sub_FFF0D0C7`) — Payload of E4: reads up to 32 bytes (aligned to a 32-byte boundary and clamped to the range end) from non-volatile memory at 037C, writes address, length and data as ASCII hex, appends the two-digit checksum (two's complement of the byte sum, 0xFFF1AE9E), advances 037C and returns the next pointer. [high]
- **`0xFFF0D1AF`** `icf_build_line` (`sub_FFF0D1AF`) — Builds the ICF text form of one record (up to 32 bytes aligned to a 32-byte boundary): 8 hex digits address, 2 digits length and data without checksum, advances 037C and returns the next pointer; the caller 0xFFF0D89D adds CR LF. The map-revision byte at 1C385 is replaced by 2 - C433 so that older format files can be written. [high]
- **`0xFFF0D2C4`** `clone_put_E5_end` (`sub_FFF0D2C4`) — Payload of E5: the nine characters `Icom Inc.` and the low byte of the record counter 0380 as two hex digits; returns the next pointer. [high]
- **`0xFFF0D2E8`** `clone_put_E6_result` (`sub_FFF0D2E8`) — Payload of E6: 00 when the image was accepted, 01 when the engine state 0374 is 5 (failure); returns the next pointer. [high]
- **`0xFFF0D2FD`** `clone_put_E8_control` (`sub_FFF0D2FD`) — Payload of E8: model bytes followed by `00 00 02 01` for the baud request (0387 b4) or `03` for the stop request (0388 b7); returns the next pointer. [high]
- **`0xFFF0D32C`** `clone_put_model` (`sub_FFF0D32C`) — Writes the model number `33 93 00 01` and returns the next position. [high]
- **`0xFFF0D343`** `clone_put_baud_option` (`sub_FFF0D343`) — Writes the bytes `00 02 01` that ask the peer for the faster baud rate and returns the next position. [high]
- **`0xFFF0D353`** `clone_after_send` (`sub_FFF0D353`) — When a dump has left the port (state 3, 0385 b4) sets state 1, 4 or 5 depending on whether the transfer ends the session, sounds beep 0x11 and restores 9600 baud; without the stay flag it resets the variables and requests a screen change with D906 b7. [high]
- **`0xFFF0D3B1`** `icf_save_finish` (`sub_FFF0D3B1`) — End of an SD save: clears 0385 b4, returns to clone state 0, clears the file-system request 11C58 and closes the progress window (0xFFF5CFDB, 0xFFF373DE, 0xFFF1104E, 0xFFF11025). [high]
- **`0xFFF0D3E6`** `nv_state_is_call_mode` (`sub_FFF0D3E6`) — Reads call channel mode (D408 b7) out of a stored operating state: first record n at 1DE80 + n*0xA0 (+0x4A), then, if DR or weather mode was active, the same byte of the state parked by that mode, 1C5D4 or 1C621. If set, 0xFFF3F8DC also checks the state parked by call mode at 1C541. [high]
- **`0xFFF0D444`** `nv_state_is_dr` (`sub_FFF0D444`) — Returns the saved DR-mode flag at 1C951 (copy of BF33), or 1 when the saved byte 1CB34 (copy of C103) has 2 in bits 7-6. [med]
- **`0xFFF0D47F`** `nv_state_is_weather` (`sub_FFF0D47F`) — Returns the saved weather mode flag at 1C952 (copy of BF34). [high]
- **`0xFFF0D498`** `image_check_vfo_states` (`sub_FFF0D498`) — Checks the operating states inside a newly loaded image: the active 0x49-byte state in slot 1FBE0, its second copy, and the states parked by call channel mode (1C541), DR mode (1C58A) and weather mode (1C5D7), each with 0xFFF3F8B9. If one is invalid, sets the partial-VFO-reset flag (0xFFF0E46C). [high]
- **`0xFFF0D49E`** `image_check_memories` (`sub_FFF0D49E`) — Checks the memories of all five banks in the loaded image (channels 1-109 in the first bank, 1-99 in the others): for every channel not marked blank in the bitmap at 1C3A0 calls 0xFFF3F9EA, writes the blank, select and mode bitmaps (1C3A0, 1C3E6, 1C42C) back when channels had to be blanked, and returns the updated 0/1/2 validation result. [high]
- **`0xFFF0D4A6`** `image_check_aux_records` (`sub_FFF0D4A6`) — Checks eleven 0x24-byte operating records at 1C635 with 0xFFF3FBCE and writes back every one that was corrected. [high]
- **`0xFFF0D4AC`** `image_check_band_stacks` (`sub_FFF0D4AC`) — Checks the 13 x 3 band stacking registers: the frequency must belong to its band and lie in a receive band; replaces a bad register with the default from 0xFFF06A88. In strict mode (second argument set) a frequency of another band makes it return 0 instead. [high]
- **`0xFFF0D4B4`** `image_check_user_band_edges` (`sub_FFF0D4B4`) — Loads the 0xF0-byte user band-edge table (1CBF1) to C1C0 and checks it with 0xFFF29570. An invalid table is replaced by the built-in transmit bands (0xFFF29536) and written back, or refused in strict mode. [high]
- **`0xFFF0D4BC`** `image_check_last_freq` (`sub_FFF0D4BC`) — Reads the frequency stored at 1DB0C; if it is not zero and outside the receive bands requests the partial VFO reset. Returns its argument unchanged. [med]
- **`0xFFF0D4C2`** `image_check_repeater_list` (`sub_FFF0D4C2`) — Runs the repeater-list checker 0xFFF52433 (up to 900 entries of 0x34 bytes at B6CB) and returns 1 if it changed something, else the incoming result. [med]
- **`0xFFF0D4CA`** `image_prepare_defaults` (`sub_FFF0D4CA`) — Before a load writes the default bytes from 0xFFF82984 and 0xFFF82DA4 (both 0) to 1CE7F and 1CE80 and stamps the current map revision 2 at 1C385. [high]
- **`0xFFF0D4F9`** `image_validate` (`sub_FFF0D4F9`) — Complete check of a loaded image: clone format mark `IcomCloneFormat3` and map revision (0xFFF1D658), then VFO states, memories, last frequency, auxiliary records, band stacks, user band edges, auto-repeater ranges (0xFFF05600) and repeater list. Returns 0 for an unusable image, 1 when something was corrected and 2 when everything was good; the argument selects strict checking for serial loads. [high]
- **`0xFFF0D598`** `image_apply_fixups` (`sub_FFF0D598`) — After a good load clears bit 3 of 1CB01 and byte 1CE30, requests VFO reset (0386 b0) for a Repeater-List-Only SD load in DR mode or weather mode on a non-weather region (0xFFF29B8A = 0), restores the saved C42E/C42F at 1CE7B/1CE7C, clears 1C954 for non-weather regions, writes the valid-memory mark to 1FBF0 (0xFFF1D4BD) and, when 0386 b0 is set, replaces it by the `VFO Rst` mark so that the next start resets the VFOs. [high]
- **`0xFFF0D661`** `clone_key_handler` (`sub_FFF0D661`) — Key handler that arms 0xFFF0D675 as the key-release action through 0xFFF1EC50 and returns 1. [high]
- **`0xFFF0D675`** `clone_out_start` (`sub_FFF0D675`) — Key action on the clone screen: if this radio is master, ready (state 1) and no start delay is pending, sets the flags for a session (0385 b3), queues the baud request E8 and a start delay (0387 b4, b2), restarts tick counter DA1E and uses EE as peer address; returns 0. [high]
- **`0xFFF0D6AF`** `clone_out_kick` (`sub_FFF0D6AF`) — After 0x14 ticks of delay switches the port to baud code 6 (38400) and starts the dump itself: command state E2, stream flag 0387 b6 and `we initiated` flag 0385 b1, then 0xFFF0C2E8. [high]
- **`0xFFF0D6E7`** `map_rev_differs` (`sub_FFF0D6E7`) — Reads the map revision byte 1C385 and returns 1 when it is not 2. [high]
- **`0xFFF0D705`** `map_rev_write` (`sub_FFF0D705`) — Writes map revision 2 to 1C385 and returns the write result from 0xFFF1754D. [high]
- **`0xFFF0D746`** `clone_comment_read` (`sub_FFF0D746`) — Reads the 16-character image comment from 1C375 and masks every byte to 7 bits. [high]
- **`0xFFF0D778`** `clone_comment_clear` (`sub_FFF0D778`) — Fills the comment field 1C375 with spaces. [high]
- **`0xFFF0D799`** `icf_load_start` (`sub_FFF0D799`) — Starts loading an ICF file if the SD machine is idle: 8B6F = 1, clears the result flags, prepares reception with 0xFFF0C3B9(0), closes other SD users and sets state 8B70 = 9 (wait for the file system). [high]
- **`0xFFF0D815`** `icf_line_to_store` (`sub_FFF0D815`) — Copies an ICF text line to 8AD0, sets the length 03FC to line length + 5 as if it were an E4 frame and calls the decoder 0xFFF0C488. [high]
- **`0xFFF0D836`** `clone_state_idle` (`sub_FFF0D836`) — Sets clone state 0; referenced only through a pointer. [high]
- **`0xFFF0D83B`** `icf_save_start` (`sub_FFF0D83B`) — Starts saving an ICF file if the SD machine is idle: 8B6F = 2, clears the result and error flags 8B71-8B73, closes other SD users and sets state 8B70 = 9. [high]
- **`0xFFF0D89D`** `icf_next_line` (`sub_FFF0D89D`) — Writes the next data line (plus CR LF) into buffer `param_1` and its byte length into `*param_2`, initialising the send on the first call or advancing with 0xFFF0CEE9; returns true (1) while a line was written or false (0) after the last range (`0382 = E5`). [high]
- **`0xFFF0D8E7`** `icf_etcdata_build` (`sub_FFF0D8E7`) — Packs the hardware configuration (region, options of AF1A-AF1D) into the 32-bit `#EtcData` word and inserts a population-count check (count mod 8 in bits 6, 3 and 0). [high]
- **`0xFFF0DA02`** `icf_etcdata_check` (`sub_FFF0DA02`) — Extracts bits 22-18 (5-bit region field) of a received `#EtcData` word into `*param_2`, recalculates the population count and returns whether the three check bits agree. [high]
- **`0xFFF0DA4A`** `icf_build_header` (`sub_FFF0DA4A`) — Writes the header lines: `33930001`, `#Comment=`, `#MapRev=` (1 or 2, from 2 - C433) and `#EtcData=` with eight hex digits, each ended by CR LF. Returns the length. [high]
- **`0xFFF0E445`** `icf_operation_get` (`sub_FFF0E445`) — Returns 8B6F: 0 none, 1 loading, 2 saving an ICF file. [high]
- **`0xFFF0E44E`** `icf_verify_passed` (`sub_FFF0E44E`) — Returns 0386 b2, set when the first pass over the file matched its digest. [high]
- **`0xFFF0E45D`** `icf_result_corrected` (`sub_FFF0E45D`) — Returns 0386 b1, set when the loaded image was accepted but some entries had to be corrected. [high]
- **`0xFFF0E46C`** `image_request_vfo_reset` (`sub_FFF0E46C`) — Copies its argument to 0386 b0, which makes 0xFFF0D598 store the partial-VFO-reset mark. [high]
