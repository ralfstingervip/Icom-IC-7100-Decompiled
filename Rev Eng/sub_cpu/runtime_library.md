# Arithmetic and runtime helpers (Sub CPU)

Small support routines: BCD conversion for the link parameters, the compiler's 32-bit multiply and divide (the H8S has only 16x16 and 32/16 instructions), and memory copy/fill. Several BCD and delay routines are library leftovers that nothing calls.

## How it works

Frequencies arrive as 9 packed BCD digits. They are converted pairwise without division: for a byte `HL`, `L + H*8 + H*2` is computed with shifts, two bytes give 0..9999, and the parts are combined with the 32-bit multiply (x 10,000 and x 100,000,000).

Calling convention seen throughout: ER0 and ER1 are the first arguments and scratch, the result is in ER0 (or R0L), ER2..ER6 are preserved, further arguments are on the stack.

## Key data

These routines have no static data.

## Interfaces

Called from the link, synthesizer and serial code. `0x60D4` and `0x6098` do all the tuning-word arithmetic.

## Open questions

None.

## Functions

- **`0x000041D8`** `bcd_byte_to_bin` (`sub_41D8`) — Converts one packed BCD byte (0..99) to binary with shifts and adds. [high]
- **`0x000041EA`** `bcd4_to_bin` (`sub_41EA`) — Converts two packed BCD bytes at ER0, high byte first, to 0..9999; works on both bytes in parallel in one 16-bit register. [high]
- **`0x00004222`** `bcd8_to_bin` (`sub_4222`) — Converts four packed BCD bytes to a 32-bit value: first pair x 10,000 plus second pair. [high]
- **`0x00004248`** `bcd10_to_bin` (`sub_4248`) — Converts five packed BCD bytes (up to 10 digits) to a 32-bit value: first byte x 100,000,000 plus the remaining eight digits. Turns the received frequency into Hz. [high]
- **`0x00005E94`** `bin_to_bcd3` (`sub_5E94`) — Converts 0..255 to BCD: hundreds in R0H, tens and units in R0L. Unused in this image. [high]
- **`0x00005EAC`** `bin16_to_bcd5` (`sub_5EAC`) — Converts a 16-bit value to five BCD digits in ER0, the ten-thousands digit in E0. Unused in this image. [high]
- **`0x00005EDC`** `bcd_add` (`sub_5EDC`) — Adds two packed BCD numbers of `n` bytes, most significant byte first, using `daa`; result replaces the second operand, final carry is returned in R0L. No callers. [high]
- **`0x00005F12`** `bcd_subtract` (`sub_5F12`) — Subtracts the first packed BCD number from the second (`das`), result in the second operand, final borrow in R0L. No callers. [high]
- **`0x00005F48`** `bcd_negate` (`sub_5F48`) — Replaces a packed BCD number by its ten's complement and returns the borrow; used for signed display values elsewhere in Icom code, but without callers here. [high]
- **`0x00005F74`** `memcpy_short` (`sub_5F74`) — Copies up to 255 bytes from ER0 to ER1 with the `eepmov.b` block instruction; count on the stack. No callers. [high]
- **`0x00005F8A`** `delay_long` (`sub_5F8A`) — Nested busy-wait: R0L outer passes of 246 inner passes, each with a push/pop pair to slow it down. No callers. [high]
- **`0x00005FA0`** `delay_loop` (`sub_5FA0`) — Decrements R0 (16 bit) to zero; used for the baud-rate settle time and the diode matrix settle time. [high]
- **`0x00005FA6`** `empty_function` (`nullsub_2`) — A lone `rts` after the delay routine; nothing refers to it. [high]
- **`0x00006098`** `udiv32` (`sub_6098`) — Unsigned 32/32 divide: quotient in ER0, remainder in ER1. Uses two `divxu.w` steps when the divisor fits in 16 bits, else a 16-step shift-and-subtract loop. In the C listings the remainder appears as `extraout_er1` or `extraout_r1` after the call. [high]
- **`0x000060D4`** `mul32` (`sub_60D4`) — 32 x 32 multiply returning the low 32 bits, built from three 16 x 16 products. [high]
- **`0x000060EC`** `memcpy_fast` (`sub_60EC`) — Copies ER2 bytes from ER0 to ER1, preserving ER0..ER3 (used by `0x6154` to recover the destination pointer). Aligns destination to even first (assumes ER2 > 0 if ER1 is odd), then moves long words and an optional trailing word — directly when ER0 is even, or assembled from byte reads when ER0 is odd — plus a final odd byte. The byte count in ER2 is a hidden argument in the Ghidra C. [high]
- **`0x00006154`** `memcpy` (`sub_6154`) — C library form (destination ER0, source ER1, count on the stack): skips empty or self copies, otherwise swaps the arguments and calls the fast copy. Returns the destination. [high]
- **`0x0000617E`** `memset` (`sub_617E`) — Fills a buffer (ER0, value R1L, count on the stack) from the end towards the start, long words in the middle and single bytes at both ends. [high]
