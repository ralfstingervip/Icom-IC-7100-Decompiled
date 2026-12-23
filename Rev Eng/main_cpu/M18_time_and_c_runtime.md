# Calendar functions and C runtime library

The end of the application, 0xFFF7A898 to 0xFFF7CC23. The first part converts between calendar dates and seconds since 1970; it belongs to the file system but the GPS log and history code use it too. The rest is the library of the Renesas RX compiler: double-precision arithmetic, mathematical functions and a few string functions.

The RX610 has a floating-point unit for single precision only. Every calculation with `double` therefore runs through the subroutines here. The heaviest users are the distance and bearing calculations (0xFFF1AF5E, 0xFFF54111) and the repeater search.

Identification is by content: the constants, the breakpoints and the special cases match the standard functions named below. The library contains no name strings.

## How it works

### Calendar

Dates are held in an 8-byte record:

| Offset | Content |
|---|---|
| +0, +1, +2 | second, minute, hour |
| +3, +4 | day 1-31, month 1-12 |
| +5 | weekday, 0 = Sunday |
| +6 | year, 16 bits, e.g. 2015 |

`day_number` counts days from year 0 with the Gregorian leap rule. Seconds = (day number - day number of 1 January 1970) x 86400 + time of day - zone offset. The zone offset is a fixed **+9 hours (Japan)**. The way back adds the same offset, so file times come out as the time on the radio's own clock. Years up to 70 before or after 1970 are accepted, but as the seconds are a signed 32-bit number the range ends in January 2038; only `mktime_checked` detects that.

The time stamp for files comes from the radio's clock copy at 0x11C39 (BCD). Two-digit years from 70 up mean 19xx.

### Calling convention for `double`

A `double` occupies a register pair, **R1 = low word, R2 = high word** for the first operand and the result, R3 and R4 for the second one. The C listings show these pairs as `double`. Compare functions return 0 or 1 in R1.

### Arithmetic

Add, multiply and divide keep 53 bits plus guard bits and round to the nearest even number. Subtract flips the sign of the second operand and runs into the add code. The five compare functions (`eq`, `gt`, `le`, `lt`, `ge`; there is no `ne`) handle +0 = -0; for "not a number", `double_eq`, `double_gt` and `double_ge` return 0, while `double_le` and `double_lt` return 1 (a CC-RX library quirk).

Conversions to integers cut off the fraction and stop at the largest or smallest value.

### Mathematical functions

| Function | Method |
|---|---|
| `sqrt` | table-free: fixed-point polynomial for 1/sqrt, Newton steps, final rounding |
| `sin`, `cos` | nearest multiple of π/2 removed (counted in steps of π/4, with π/4 split in two parts), then a polynomial of degree 13 or 14; from 2^30 up `fmod(x, 2π)` first |
| `atan` | breakpoints 0.4, 0.72, 1.4, 3.0; centres 0.5, 1, 2, 5; atan(x) = atan(c) + atan((x-c)/(1+cx)) |
| `asin` | below 0.5 a polynomial, else atan(x / sqrt((1-x)(1+x))) |
| `acos` | below 0.8 π/2 - asin(x), else sqrt(1-x) x polynomial |
| `fmod`, `ldexp` | bit operations on the number format |

Wrong arguments set the error number at 0x2C0C: 0x21 (domain), 0x22 (range). No code of the application was seen to read it.

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| 0x2C00 | base year, 1970 | 0xFFF7A9AC |
| 0x2C04 | day number of 1 January of the base year, -1 = not calculated yet | 0xFFF7A9FF |
| 0x2C08 | zone offset in seconds, 32400 | 0xFFF7AA96, initial data |
| 0x2C0C | error number (errno): 0x21, 0x22, 0x450 text too long | 0xFFF7C1D4, 0xFFF7CAC7 |
| 0xFFF96FDC | days before each month, 16 bits: 0, 0, 31, 59 ... 334 | 0xFFF7AB17 |
| 0xFFF9D539 | length of each month | 0xFFF7A90C |
| 0xFFF9D546 | character classes: bit 2 digit, bit 6 space, bits 0-2 letter or digit | 0xFFF7B5F3 |
| 0xFFF88160, 88168, 88170 | not-a-number, +infinity, -infinity | compare with the format |
| 0xFFF88184, 0xFFF881DC | +0 and -0 | same |

## Interfaces

- `fs_get_time` (0xFFF7A5B1) calls `time_from_clock`; the FAT date code calls 0xFFF7A9FF and 0xFFF7AB17.
- `mktime` and `localtime` serve the GPS log, folder and history code (0xFFF5D853, 0xFFF5FFF0, 0xFFF604CE, 0xFFF6D22D, 0xFFF5CFEE).
- `double` arithmetic is used by distance and bearing (0xFFF1AF5E, 0xFFF54111, 0xFFF5B1A0, 0xFFF5C7D2), tone sampling set-up (0xFFF4068F), the CW key task (0xFFF1769D) and the remote microphone interrupt (vector 104).
- `memcmp` is the most used function of the group (158 callers).

**Entry points inside other functions.** Three routines are reached directly but listed under a neighbour: `double` to signed integer 0xFFF7BCD4 (inside 0xFFF7BCD1), unsigned 64-bit integer to `double` 0xFFF7CAF8 (inside 0xFFF7CAE4), and the number parser 0xFFF7C62E (part of 0xFFF7B5F3).

## Open questions

- The exact version of the compiler library is unknown.

## Functions

### Calendar

- **`0xFFF7A898`** `time_from_clock` (`sub_FFF7A898`) — Reads the radio's clock copy, converts the BCD digits to numbers, adds 2000 to the year (1900 from 70 up) and returns the seconds since 1970, which it also stores through R1 if that is not 0. An impossible date gives -1. [high]
- **`0xFFF7A909`** `time_stub_zero` (`sub_FFF7A909`) — Returns 0 (`mov.l #0, r1; rts`) with no callers; placed directly between `time_from_clock` (`0xFFF7A898`) and `day_number` (`0xFFF7A90C`), matching the unused GR-FILE clock-set OS porting hook (`grp_time_set`). [med]
- **`0xFFF7A90C`** `day_number` (`sub_FFF7A90C`) — Counts days for year, month and day with the full Gregorian rule (leap year every 4, not 100, but 400 years). Checks the day against the month table and returns -1 for a wrong date. [high]
- **`0xFFF7A9AC`** `epoch_day_init` (`sub_FFF7A9AC`) — Calculates the day number of 1 January of the base year once and keeps it at 0x2C04. [high]
- **`0xFFF7A9C4`** `time_set_base_year` (`sub_FFF7A9C4`) — Changes the base year from 1970 to another one and recalculates its day number. Unused. [high]
- **`0xFFF7A9D7`** `time_set_zone_seconds` (`sub_FFF7A9D7`) — Stores a new zone offset, reduced to less than one day. Nothing calls it, so the +9 hours remain. [high]
- **`0xFFF7A9EE`** `time_get_settings` (`sub_FFF7A9EE`) — Returns base year and zone offset through two pointers. Unused. [high]
- **`0xFFF7A9FF`** `mktime_checked` (`sub_FFF7A9FF`) — Date record to seconds since 1970, with range checks on every field and a test that the 32-bit result has not run over. Returns -1 on error. Used for file time stamps. [high]
- **`0xFFF7AA96`** `mktime` (`sub_FFF7AA96`) — Same calculation and field checks without the overflow test. Ten callers in the log, history and folder code. [high]
- **`0xFFF7AB17`** `localtime` (`sub_FFF7AB17`) — Seconds since 1970 to a date record, including the weekday. Estimates the year from days / 365 and steps down until it fits. Returns 0, or -1 for a date before year 0. Firmware bug: the weekday truncates `days + 6` to an unsigned byte (`movu.b`) before dividing by 7 (`((days + 6) & 0xFF) % 7` instead of `(days + 6) % 7`), so the weekday is wrong for most dates and jumps every 256 days. [high]

### Mathematical functions

- **`0xFFF7AC43`** `acos_near_one` (`sub_FFF7AC43`) — Core of `acos` for arguments from 0.8 to 1: sqrt(1-x) times a degree-9 polynomial with 10 coefficients in 1-x (from 0xFFF87FA0). [high]
- **`0xFFF7ADB7`** `acos` (`sub_FFF7ADB7`) — Arc cosine. Below 0.8 it calculates asin(-x) + π/2 with π/2 added in two parts (arguments below -1 are caught by `asin`), from 0.8 to 1 it calls `acos_near_one`. Arguments outside -1..1, infinity and not-a-number give not-a-number and error 0x21. Used for the great-circle distance. [high]
- **`0xFFF7AE42`** `atan_poly` (`sub_FFF7AE42`) — Degree-23 odd polynomial for the arc tangent of a small, already reduced argument; alternating-sign terms are summed separately in x^4. [high]
- **`0xFFF7AF85`** `atan_special` (`sub_FFF7AF85`) — Arc tangent of infinity (plus or minus π/2) and of not-a-number (error 0x21). [high]
- **`0xFFF7AFB4`** `atan` (`sub_FFF7AFB4`) — Arc tangent of one `double`. Chooses one of five ranges at 0.4, 0.72, 1.4 and 3.0, reduces the argument to the centre of the range, evaluates `atan_poly`, adds the stored arc tangent of the centre and restores the sign. [high]
- **`0xFFF7B349`** `cos_large_arg` (`sub_FFF7B349`) — For arguments of 2^30 and more: reduces with `fmod` by 2π and calls `cos` again; infinity and not-a-number give error 0x21. [high]
- **`0xFFF7B389`** `cos` (`sub_FFF7B389`) — Cosine. Counts the steps of π/4 in x, rounds up to an even count, subtracts that multiple in two parts to keep accuracy, and picks the sine or cosine polynomial and the sign by the count. [high]
- **`0xFFF7B493`** `sin_large_arg` (`sub_FFF7B493`) — The reduction by 2π for very large arguments, for `sin`; otherwise built like `cos_large_arg`. [high]
- **`0xFFF7B4D3`** `sin` (`sub_FFF7B4D3`) — Sine, with the same reduction as `cos`. A zero is returned unchanged, so -0 keeps its sign. [high]
- **`0xFFF7BF4A`** `asin_poly` (`sub_FFF7BF4A`) — Core of `asin` for arguments below 0.5: x times (1 + x² times a polynomial). [high]
- **`0xFFF7C0B4`** `asin` (`sub_FFF7C0B4`) — Arc sine: returns ±0 unchanged, polynomial for |x| < 0.5, else atan(x / sqrt((1-x)(1+x))), exactly ±π/2 at ±1, not-a-number with error 0x21 for |x| > 1, infinity or not-a-number. Only `acos` calls it. [high]
- **`0xFFF7C1D4`** `fmod` (`sub_FFF7C1D4`) — Floating-point remainder: calls `fmod_core` and sets the error number for infinite or invalid arguments. [high]
- **`0xFFF7C236`** `sqrt_special` (`sub_FFF7C236`) — Handles what the normal square root path cannot: ±0 returned unchanged, negative non-zero numbers and not-a-number (error 0x21, quiet NaN), +infinity (error 0x22, +infinity), and positive denormal numbers, which it converts as 64-bit integers and scales back by 2^-537. [high]
- **`0xFFF7C2BD`** `sqrt_mantissa` (`sub_FFF7C2BD`) — Integer core of the square root: estimates 1/sqrt of the mantissa with a polynomial and improves it with Newton steps using high-word multiplications. [high]
- **`0xFFF7C385`** `sqrt` (`sub_FFF7C385`) — Square root of a `double`. Halves the exponent, gets the mantissa from `sqrt_mantissa` and decides the last bit by a trial multiplication. [high]
- **`0xFFF7C451`** `double_nan` (`sub_FFF7C451`) — Returns the quiet not-a-number 0x7FF8000000000000 for functions with a wrong argument. [high]
- **`0xFFF7C462`** `cos_poly` (`sub_FFF7C462`) — Cosine polynomial up to x^14 for arguments within one octant. [high]
- **`0xFFF7C53E`** `cos_poly_neg` (`sub_FFF7C53E`) — Calls `cos_poly` and changes the sign of the result, for the octants where the value is negative. [high]
- **`0xFFF7C549`** `sin_poly` (`sub_FFF7C549`) — Sine polynomial up to x^13 for arguments within one octant. [high]
- **`0xFFF7C8D9`** `ldexp` (`sub_FFF7C8D9`) — Multiplies a `double` by a power of two through `ldexp_core` and sets the error number when the argument was infinite or not a number. [high]
- **`0xFFF7C919`** `fmod_core` (`sub_FFF7C919`) — Remainder by repeated doubling and halving of the divisor with subtraction. Also returns the low 32 bits of the quotient; the sign of the dividend is restored at the end. [high]
- **`0xFFF7CB82`** `ldexp_core` (`sub_FFF7CB82`) — Adds a number to the exponent field of a `double`; NaN and ±infinity pass through, overflow gives ±infinity, and denormal inputs or underflow flush to ±0, sign kept. [high]

### Double-precision arithmetic

- **`0xFFF7B729`** `double_div` (`sub_FFF7B729`) — Division of two `double` values with rounding to nearest even, including denormal numbers, infinity and 0/0. [high]
- **`0xFFF7B834`** `double_sub` (`sub_FFF7B834`) — Subtraction: flips the sign bit of the second operand and continues in `double_add` directly behind it. [high]
- **`0xFFF7B83B`** `double_add` (`sub_FFF7B83B`) — Addition: lines up the exponents, adds or subtracts the mantissas, normalises and rounds to nearest even. [high]
- **`0xFFF7BAA9`** `double_eq` (`sub_FFF7BAA9`) — Compare "equal": 1 for equal values and for +0 against -0, 0 if one is not a number. [high]
- **`0xFFF7BB04`** `double_gt` (`sub_FFF7BB04`) — Compare "greater than" (returns 0 on NaN or ±0 vs ±0), used mainly for range checks of the arc functions. [high]
- **`0xFFF7BB78`** `double_le` (`sub_FFF7BB78`) — Compare "less than or equal" (returns 1 if either operand is NaN, and 1 for ±0 vs ±0); the remote microphone interrupt sorts its pulse lengths with it. [high]
- **`0xFFF7BBF0`** `double_lt` (`sub_FFF7BBF0`) — Compare "less than" (returns 1 if either operand is NaN, 0 for ±0 vs ±0), the most used of the compare functions (9 callers). [high]
- **`0xFFF7BC64`** `int_to_double` (`sub_FFF7BC64`) — Signed 32-bit integer to `double`; always exact. [high]
- **`0xFFF7BCA1`** `uint_to_double` (`sub_FFF7BCA1`) — Unsigned 32-bit integer to `double`, exact as well. [high]
- **`0xFFF7BCD1`** `double_to_uint` (`sub_FFF7BCD1`) — `double` to unsigned 32-bit integer, fraction cut off, limited to the range. A second entry at 0xFFF7BCD4 does the signed conversion with the shared code. [high]
- **`0xFFF7BD59`** `double_mul` (`sub_FFF7BD59`) — Multiplication through 32 x 32-bit partial products, with rounding and all special values; 14 callers. [high]
- **`0xFFF7C218`** `mulhi_u32` (`sub_FFF7C218`) — High word of the unsigned 64-bit product of two 32-bit numbers. [high]
- **`0xFFF7C225`** `mulhi_s32` (`sub_FFF7C225`) — High word of the product when both numbers are signed. [high]
- **`0xFFF7C861`** `double_ge` (`sub_FFF7C861`) — Compare "greater than or equal" (returns 0 on NaN, 1 for ±0 vs ±0), needed by `acos` and `atan` to select their ranges. [high]
- **`0xFFF7CAE4`** `int64_to_double` (`sub_FFF7CAE4`) — Signed 64-bit integer to `double` with rounding. The second entry 0xFFF7CAF8 takes an unsigned value and is the one the square root uses. [high]
- **`0xFFF7CB76`** `mul64` (`sub_FFF7CB76`) — Product of two 64-bit integers, low 64 bits; the base of the two high-word functions. [high]

### Strings and memory

- **`0xFFF7B5F3`** `atoi` (`sub_FFF7B5F3`) — Text to integer in base 10. It loads the base and jumps to the general number parser at 0xFFF7C62E, which the listing counts as part of this function: skips spaces, takes a sign, bases 2 to 36 and the prefixes 0 and 0x, and stops at the 32-bit limits with error 0x22. Used for the number in short file names. [high]
- **`0xFFF7B5FB`** `memcmp` (`sub_FFF7B5FB`) — Compares R3 bytes and returns the difference of the first unequal pair, or 0. It does not stop at a zero byte. [high]
- **`0xFFF7B621`** `strstr` (`sub_FFF7B621`) — Finds a text inside another one: looks for the first character with `strchr`, then compares the rest. Used when an ICF file is loaded, to find `MapRev=` in a comment line. [high]
- **`0xFFF7C617`** `strchr` (`sub_FFF7C617`) — Finds the first occurrence of a character in a text, or returns 0. [high]
- **`0xFFF7CAC7`** `string_length_guard` (`sub_FFF7CAC7`) — Safety stop of the number parser: when it has read 512 characters and the text still goes on, it sets error number 0x450 and returns 1. [high]
