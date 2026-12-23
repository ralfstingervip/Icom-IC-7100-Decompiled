# Recovered Sub CPU function

IDA had attached this routine to a neighbour, so it was missing from `decompiled/sub_cpu`. It was found through a call to an address without a function record.

- **`0x00005B64`** `tx_lines_cache_invalidate` (`sub_5B64`) — Sets the TX output cache `FFE2B2` to FF, a value the pins can never have, so that the next `tx_lines_update` writes them. Called by `tx_lines_init` (0x5BD6). [high]
