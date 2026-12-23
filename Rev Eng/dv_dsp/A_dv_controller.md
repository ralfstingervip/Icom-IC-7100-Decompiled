# DV controller (transmit and receive sequencing)

This small layer sits between the GMSK modem, the D-STAR framer, the vocoder and the host link. It owns the "is a DV transmission in progress" state and moves each finished item (voice frame, slow packet, header, status) to the right consumer.

It also holds two small queues for slow data and DD blocks coming from the host, and drives the GP17 line that asks the host for more.

## How it works

On transmit, `dv_tx_next_bit` (`0x000157E1`) is called once per 4800 bit/s symbol. It asks the framer for a bit and then reacts to the framer's state. While voice is being sent it loads the next AMBE frame and tops up slow data from the host queue. At the end it stops the encoder.

On receive, `dv_rx_bit_controller` (`0x00015A70`) is called with a packed word: hard bit in b0, header-sync hit in b5, data-sync hit in b7, soft value in b8-11. It feeds the framer and stores soft bits for the vocoder. It then turns framer status into decoder calls and host messages.

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| `0x93B4` / `0x93B6` | Write / read index of the 8-entry slow-data queue (12 words per entry, word address 0x497A) | `0x00015705`, `0x000157E1` |
| `0x93B8` | TX stop requested | `0x0001579F` |
| `0x93BA` | RX active flag | `0x00015A70` |
| `0x93BE`..`0x93CE` | Copy of the framer's nine RX status words | `0x00015A70` |
| `0x93D2`,`0x93D4`,`0x93D6` | TX bit, underrun and done, copied from the framer | `0x000157E1` and its getters |
| I/O `0x1C0B` bit 1 | GP17: high asks the host for more slow data or DD blocks | `0x00015705`, `0x0001579F` |

## Interfaces

- Upward: `0x00013970` (slow data), `0x000139DA` (header), `0x00013A84` (end reason), `0x00013B7A` (AMBE record) in the host link.
- Downward: framer (`0x0001017B`, `0x00010CDC`) and vocoder (`0x00013EEE`, `0x00014201`).
- Started and stopped by the TX/RX changeover machine `0x0001623F`.

## Open questions

- `0x000159DC` and `0x000159F9` are status getters with no caller.

## Functions

- **`0x000156C5`** `ambe_playback_pump` (`sub_156C5`) — Runs in every audio pass. When an AMBE playback frame is queued and the decoder has room, it loads the frame into the vocoder, decodes it and then updates the playback flow-control line. [high]
- **`0x00015705`** `dv_tx_queue_slow_packet` (`sub_15705`) — Lowers GP17, then adds a 6-byte slow-data packet from the host to the 8-entry TX queue. The TX bit controller raises GP17 again when it wants the next one. [high]
- **`0x00015752`** `dv_tx_queue_dd_block` (`sub_15752`) — Adds a 12-byte DD block from the host to the same TX queue, lowering GP17 first in the same way. [high]
- **`0x0001579F`** `dv_tx_request_stop` (`sub_1579F`) — Sets `0x93B8` so the current transmission ends cleanly, and lowers GP17 to stop further slow data from the host. [high]
- **`0x000157BB`** `dv_tx_start` (`sub_157BB`) — Starts a DV transmission: resets the queues and flags, starts the framer in voice mode and initialises the AMBE encoder. [high]
- **`0x000157E1`** `dv_tx_next_bit` (`sub_157E1`) — Gets the next bit from the TX framer and does the work tied to its state: supplies queued slow data or DD blocks, raises GP17 when more is wanted, turns on the microphone feed to the encoder during the last part of the header (state 5; the encoder itself was started by `dv_tx_start`) and stops the feed and the encoder at the end pattern. For each voice frame it builds the 72-bit block and, if transmit recording is on, sends a copy of the 48 voice bits to the host. Returns the bit in `0x93D2`. [high]
- **`0x000159DC`** `dv_rx_is_receiving` (`sub_159DC`) — Returns 1 when the RX status word `0x93C0` equals 2 (receiving); it has no caller. [high]
- **`0x000159EB`** `dv_tx_get_underrun` (`sub_159EB`) — Returns `0x93D4`, set when the framer needed a voice frame and none was ready. [high]
- **`0x000159F2`** `dv_tx_get_done` (`sub_159F2`) — Returns `0x93D6`, set when the last idle symbol has been generated; the I2S transmit ISR and the bit pump both test it. [high]
- **`0x000159F9`** `dv_rx_get_active` (`sub_159F9`) — Returns the RX-active flag `0x93BA`; unused in this image. [high]
- **`0x00015A00`** `dv_rx_abort` (`sub_15A00`) — Abandons any current DV reception: resets framer status, clears the DV-signal status bit and forces an end-of-reception status to the host. [high]
- **`0x00015A36`** `dv_rx_restart` (`sub_15A36`) — Prepares for a new reception. As well as clearing the status it re-arms the framer, clears the host-side duplicate filters and ends any decoder run. [high]
- **`0x00015A70`** `dv_rx_bit_controller` (`sub_15A70`) — Handles one received symbol. Sync hits open a reception with or without a header; the framer then processes the bit and the soft value is stored for the AMBE decoder. A complete voice frame is decoded and optionally recorded. Slow packets are parsed: type 0xC2 is sent to the host as a squelch-code message, header text (0x51-0x55) is only kept for the header, and all other types are passed on unchanged. Header results 0x64, 0x65, 0x66 and 0x68 become header messages; 0x67 (bad CRC) drops the reception without a message, and so does any header result while receive enable `0x9454` is off. End or loss of sync becomes an end-of-reception message with a reason code. [high]
- **`0x00015CEB`** `dv_rx_get_status` (`sub_15CEB`) — Returns `0x93C0` (1 started, 2 receiving, 3 ended, 4 sync missed) to the decoder re-initialisation code. [high]
- **`0x00015CF2`** `dv_controller_reset` (`sub_15CF2`) — Clears every DV controller variable and queue index and performs a full reset of the RX framer; called when the application starts. [high]
