# Host link (main CPU to DSP over SPI)

All control, status and voice-memory traffic between the RX610 main CPU and the DV DSP uses this link. The DSP is a slave on its McSPI port (I/O 0x3510-0x353C): SPI mode 3, 8-bit words, chip select active low. The idle byte in both directions is 0xFF.

The interrupt at `0x0001668A` is labelled "PROG2/3 I2S1" by IDA, but the registers it uses match the McSPI register table in TI's TMS320C5517 data sheet (SPRS727C, table 6-16), so it is the SPI interrupt.

The DSP raises GP15 when it has something to send. Two further lines, GP12 and GP17, tell the main CPU when it may send more playback data or slow data.

## How it works

**Frame format, both directions:** `[len][cmd][payload: len−2 bytes][0xFF]`, where `len` counts itself and the command byte. Host frames with a length outside 3..0xA5, or without the final 0xFF, are dropped, and the parser then discards bytes until it sees 0xFF.

**Receive.** The ISR stores each byte in a 4096-word ring. `host_rx_task` (`0x0001384F`) assembles a frame and `host_command_dispatch` (`0x000133B3`) switches on `(len << 8) | cmd`. Until the version request `03 00` arrives, every other command is ignored.

**Transmit.** Producers fill a message area and set a pending bit in `0x8AE0`. `host_tx_scheduler` (`0x00012EBC`) scans 11 items in rotating priority and sends one frame when the 256-word TX ring is empty.

### Host to DSP commands

| Len,Cmd | Meaning |
|---|---|
| `03 00` | Version request; also enables the link |
| `04 01` | Mode flags (two bytes, below) |
| `03 05` | Digital-squelch code to transmit |
| `08 07` | 6-byte slow-data packet to transmit |
| `04 0A` | DSP clock multiplier; answered with `04 0B` (payload ignored, see open questions) |
| `A2 10` | 160 bytes: 80 PCM samples, 16-bit little-endian, for playback |
| `08 12` | 6-byte AMBE frame for playback |
| `04 14` | Record gain, playback gain |
| `04 15` | Speaker volume, microphone gain |
| `04 16` | Tone filter selection |
| `0E 22` | 12-byte DD data block |
| `29 03` | 39-byte D-STAR TX header |
| `12 30` | Eight 16-bit modem parameters |
| `0C 31` | Five 16-bit D-STAR sync parameters |
| `04 40` | Test mode (0 = off, 1 = 0101 pattern, 2 = PN9, 3 = normal data) and debug replay (0 = off). The Main CPU uses only 0 and 2 for both |
| `04 C1 33 93` | Restart into the stage-1 loader through the vector at 0xFF00 (firmware update) |

The Main CPU of this firmware never sends `04 0A`, `A2 10`, `08 12`, `04 14`, `04 15`, `04 16` and `0E 22`. Its link code also has senders for `04 20`, `07 21` and `03 50`; they are never used, and this dispatcher ignores these commands (see `../main_cpu/M10_dv_dsp_link.md`).

`04 01`, first byte: b0 transmit, b1 inhibit user slow data, b2 reset reception, b3 receive enable, b4 mic mute, b5 record mute, b6 and b7 path selects (`0x944C`, `0x9438`).
Second byte: b0 DV, b1 record source is TX, b2 record, b3 playback, b4 PCM rather than AMBE, b5 stored only, b6 play AMBE to speaker, b7 BER reports.

### DSP to host messages

| Len,Cmd | Pending bit | Content |
|---|---|---|
| `0E 00` | 0 | Version digits and board-strap flags |
| `04 02` | 1 | Two status bytes: b0 TX, b1 DV signal, b2 end of reception, b5 packet loss, b6 playback busy; second byte is the end reason |
| `2C 04` | 2 | 41-byte received header and a result byte |
| `03 06` | 3 | Received digital-squelch code |
| `08 08` | 4 | Received 6-byte slow-data packet |
| `04 09` | 5 | Bit-error rate |
| `04 0B` | 14 | Current clock multiplier |
| `A3 11` | 6 | Recorded audio: level byte and 160 PCM bytes; too long for the Main CPU's receiver (0x30 bytes) |
| `08 13` | 7 | Recorded 6-byte AMBE frame |
| `0E 23` | 8 | Received 12-byte DD block |
| `10 51` | 9 | 14 bytes from message area +0x58; nothing in this range sets it, and the Main CPU accepts type 51 only with length 3 to 10 |

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| word 0x2DFF; `0x5BF6`/`0x5BF8` | RX byte ring (4096) and write/read indexes | `0x0001668A`, `0x000164AF` |
| word 0x3DFF; `0x5BFA`/`0x5BFC` | TX byte ring (256) and write/read indexes | `0x00016413`, `0x0001668A` |
| `0x7DFE`,`0x7E00`,`0x7E02` | GP15 pulse active, bytes left until it drops (4), TX active | `0x00016437`, `0x0001668A` |
| `0x7E04` | Message area; first two words are the status bytes | `0x00012EBC` |
| `0x7EC8` | Received command buffer (area +0x62) | `0x0001384F` |
| `0x8ADE` | Link enabled by the first version request | `0x000133B3` |
| `0x8AE0` | Pending-message bits | `0x00012EBC` |
| `0x8AE2` | b0/b1 force a status message, b2 delayed end-of-reception | `0x00013967`, `0x00013A84` |
| `0xA4EC` | Eleven (length, command) pairs for outgoing messages | dumped |

## Interfaces

- McSPI: SYSCONFIG 0x3510, IRQSTATUS 0x3518, MODULCTRL 0x3528 = 4 (slave), CH0CONF 0x352C/D = 0x000103C3, CH0CTRL 0x3534, TX 0x3538, RX 0x353C.
- Lines to the main CPU: GP15 "data ready", GP12 "playback buffer wants data", GP17 "slow-data queue wants data". GP16 is an input that lets the DSP sleep.
- Commands reach the DV controller, framer, modem, audio paths and platform code.

## Open questions

- **Broken AMBE and DD senders (confirmed in raw assembly).** Raw C55x opcodes confirm there are no hidden parallel instructions or aliases: `host_queue_ambe_frame` (`0x00013B7A`) copies 6 words into the 8-entry ring at message area `+0x637` (word `0x4539`, byte `0x8A72`) and advances write index `0x8AD2` (`+0x667`), but `host_tx_scheduler` (`0x00012EBC`, case bit 7 at `0x00012FA0..0x00012FC9`) simply clears pending bit 7 and transmits 6 words from `word_7E04 + 0x46` (byte `0x7E90`, always zero and never written anywhere in the image). The reserved AMBE read index slot at `0x8AD4` (`+0x668`) has zero references. Similarly, for a received DD block (case bit 8 at `0x00012F32..0x00012F99`), the sender pops 12 words from the `+0x107` ring into `+0x4C` (`AR2`) but transmits from `+0x40` (`AR0`, the old flat slow-data slot). Both are unfinished ring-buffer conversions from an earlier flat staging layout (`+0x40` slow data, `+0x46` AMBE, `+0x4C` DD) and are harmless on the IC-7100 because the Main CPU never reads `08 13` or `0E 23`.
- For `04 0A` the value passed to the PLL code is the command key (0x040A), not the payload. The assembly at 0x00013571 confirms this, and the stage-1 loader answers the same command with `04 0B 04 0A`. It looks like a bug without effect, because the Main CPU never sends the command.

## Functions

- **`0x00012E62`** `host_link_resume` (`sub_12E62`) — Re-initialises the SPI port after a wake from sleep, leaving message state alone. [high]
- **`0x00012E6C`** `host_reset_duplicate_filters` (`sub_12E6C`) — Sets the last-sent squelch code and BER bytes to 0xFF, so that the next values are always transmitted. [high]
- **`0x00012E84`** `host_message_area_reset` (`sub_12E84`) — Clears the outgoing message state and resets the duplicate filters. [high]
- **`0x00012E99`** `host_send_item` (`sub_12E99`) — Looks up the length and command of message index T0 in the table at `0xA4EC` and passes the payload at AR0 to the frame writer. [high]
- **`0x00012EBC`** `host_tx_scheduler` (`sub_12EBC`) — Sends at most one pending message when the TX ring is empty. It starts from the item after the last one sent and handles 11 item types. The version reply packs the digits of the `1.00` and `2.00` strings with the board-strap flags. Status, squelch code and BER are sent only if they changed, unless forced; slow data and PCM are read from rings. [high]
- **`0x00013355`** `host_status_set_playback_busy` (`sub_13355`) — Sets status bit 6 (playback busy) and requests a status message. [high]
- **`0x0001336D`** `host_queue_clock_reply` (`sub_1336D`) — Splits the clock-multiplier word in T0 into two bytes at area +0x60 and marks message `04 0B` as pending. [high]
- **`0x00013392`** `host_cancel_delayed_end` (`sub_13392`) — Clears bit 2 of `0x8AE2`, cancelling a delayed end-of-reception report because a new reception began. [high]
- **`0x0001339B`** `host_status_clear_playback_busy` (`sub_1339B`) — Clears status bit 6 and requests a status message when playback has finished. [high]
- **`0x000133B3`** `host_command_dispatch` (`sub_133B3`) — Decodes one received command frame by its combined length and command value and applies it. It covers mode flags (starting or stopping record, playback, DV and receive paths as bits change), TX header, squelch code, slow data, DD blocks, PCM and AMBE playback, gains, tone filters, modem and sync parameters, test modes, and the `C1 33 93` jump to the boot loader. Everything except the version request is ignored until the link is enabled. [high]
- **`0x0001384F`** `host_rx_task` (`sub_1384F`) — Reads the length byte (ignoring idle 0xFF), checks that it is 3..0xA5, stores it in `0x7EC8` and hands off to `host_command_dispatch` (`0x000133B3`) once more bytes are waiting to collect the body, verify the closing 0xFF and dispatch. After an invalid length or framing error it skips bytes until the next 0xFF. [high]
- **`0x000138CF`** `host_link_task` (`sub_138CF`) — Main-loop entry for the link. If the link is enabled and GP16 is low it runs the transmit scheduler; if the link is not enabled it drops pending messages. It then processes received commands. [high]
- **`0x000138F1`** `host_link_init` (`sub_138F1`) — Resets the message area and initialises the SPI port and rings at power-on. [high]
- **`0x000138FE`** `host_link_enable` (`sub_138FE`) — Sets `0x8ADE` to 1 so that all commands are accepted; done at once on a warm restart. [high]
- **`0x00013906`** `host_queue_ber` (`sub_13906`) — Splits the BER value in T0 into two bytes of the message area and marks the BER message as pending. [high]
- **`0x00013927`** `host_reset_ber_filter` (`sub_13927`) — Sets only the two last-sent BER bytes to 0xFF; no caller in this build. [high]
- **`0x0001393B`** `host_status_set_tx` (`sub_1393B`) — Copies T0 bit 0 to status bit 0 (transmitting) and forces a status message. [high]
- **`0x00013967`** `host_force_status` (`sub_13967`) — Sets bit 1 of `0x8AE2` so that the next status message goes out even if unchanged. [high]
- **`0x00013970`** `host_queue_slow_data` (`sub_13970`) — Copies the received 6-byte slow packet into a three-entry ring and marks message `08 08` as pending. [high]
- **`0x000139B7`** `host_status_set_packet_loss` (`sub_139B7`) — Copies T0 bit 0 to status byte 0 bit 5 (`0x7E04`) and sets pending bit 1 (`04 02`) in `0x8AE0`; called by `dv_rx_bit_controller` (`0x00015A70`) when the framer detects the packet-loss filler pattern (matches Main CPU `04 02` status bit 5). [high]
- **`0x000139DA`** `host_queue_rx_header` (`sub_139DA`) — Copies the received 41-byte header into the message area and builds the result byte (bit 1 from the DV-signal status, bit 3 from T0, bit 4 when the header came from slow data), then marks message `2C 04` as pending. Skipped while a delayed end-of-reception is pending. [high]
- **`0x00013A3D`** `host_queue_dd_block` (`sub_13A3D`) — Copies a received 12-byte DD block into the three-entry ring shared with slow data and marks message `0E 23` as pending. [high]
- **`0x00013A84`** `host_report_end_of_rx` (`sub_13A84`) — Reports the end of a reception: sets status bit 2, clears the DV-signal and packet-loss bits and forces a status message at top priority. Reason 4 (signal lost without an end pattern) only marks the report as delayed and starts the 2-second timer, in case the signal returns. [high]
- **`0x00013ACC`** `host_status_set_dv_signal` (`sub_13ACC`) — Copies T0 to status bit 1 (valid DV signal present) and requests a status message. While a delayed end-of-reception is pending it only sets the bit and sends nothing. [high]
- **`0x00013B01`** `host_queue_csql_code` (`sub_13B01`) — Stores the received digital-squelch code in the message area and marks message `03 06` as pending. [high]
- **`0x00013B17`** `host_queue_pcm_block` (`sub_13B17`) — Copies a level byte and 160 PCM bytes into an eight-entry ring of 161 words and marks message `A3 11` as pending. [high]
- **`0x00013B60`** `host_send_delayed_end` (`sub_13B60`) — If a delayed end-of-reception report is still waiting, issues it now; called by the 2-second timer. [high]
- **`0x00013B7A`** `host_queue_ambe_frame` (`sub_13B7A`) — Copies a 6-byte recorded AMBE frame into an eight-entry ring at area +0x637 and marks message `08 13` as pending. [high]
- **`0x00016413`** `spi_tx_put_byte` (`sub_16413`) — Writes one byte to the 256-entry TX ring and advances the write index. [high]
- **`0x00016437`** `spi_send_frame` (`sub_16437`) — Queues length, command, payload and closing 0xFF, marks transmission active and raises GP15 for the next four received bytes. [high]
- **`0x00016499`** `spi_tx_not_empty` (`sub_16499`) — Returns whether the TX ring still holds bytes; used by the scheduler and by the sleep check. [high]
- **`0x000164AF`** `spi_rx_read` (`sub_164AF`) — Copies up to T0 bytes from the 4096-byte RX ring to the caller's buffer, handles wrap-around and returns the number copied. [high]
- **`0x00016523`** `spi_rx_not_empty` (`sub_16523`) — Compares the RX ring indexes and returns 1 when bytes are waiting. [high]
- **`0x00016539`** `spi_link_init` (`sub_16539`) — Clears both ring index pairs and the GP15 control words, then configures the McSPI hardware. [high]
- **`0x0001668A`** `isr_mcspi_host` (`isr_PROG2_3_I2S1`) — SPI slave interrupt, installed on vectors 9 and 11. A receive event stores the byte in the RX ring and counts down until GP15 is dropped. A transmit event loads the next TX ring byte, or 0xFF when idle. [high]
- **`0x00016A9A`** `mcspi_slave_init` (`sub_16A9A`) — Resets the McSPI module and configures channel 0 as an 8-bit mode 3 slave, enables its RX-full and TX-empty interrupts and IER0 bits 9 and 11, and preloads 0xFF. [high]
- **`0x00016B10`** `mcspi_channel_disable` (`sub_16B10`) — Clears the enable bit in the McSPI channel 0 control register; not called. [high]
