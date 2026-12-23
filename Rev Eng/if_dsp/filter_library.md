# Filter library

All filters of the DSP are objects of one small C++ class: a cascade of second-order IIR sections or an FIR filter, with single-precision coefficients. This file describes the class, its loading functions and its processing kernels, because every other subsystem depends on them.

The compiler inlined most of the small methods. Many functions here are therefore the unused out-of-line copies, and only `filter_ctor`, `filter_load_iir`, `filter_load_fir` and `filter_process` have many callers.

## How it works

### Object layout (0x28 bytes)

| Offset | Type | Meaning |
|---|---|---|
| +0x00 | int16 | number of biquads, or number of FIR taps |
| +0x02 | int8 | 1 = FIR |
| +0x04 | float | input gain (IIR) |
| +0x08 | float* | coefficients |
| +0x0C | int16 | allocated size, so that memory is only replaced when a filter grows |
| +0x10 | int64 | −100000 after construction, use not found |
| +0x18 | int64 | 50000 after construction, use not found |
| +0x20 | int32 | coefficient format, read only by `filter_mirror_spectrum` |
| +0x24 | float* | state, 2 floats per biquad or one per tap |

An IIR filter is described in ROM by a 12-byte descriptor `{float *coefficients, float gain, int16 count}`; an FIR filter uses an 8-byte descriptor `{float *coefficients, int16 count}` without a gain. Loading copies the coefficients into heap memory of the object.

### Biquad

Four coefficients c0..c3 per section, direct form II, numerator b0 normalised to 1:

```
w  = x + c0·w[n-2] + c1·w[n-1]
y  = w + c2·w[n-2] + c3·w[n-1]
H(z) = (1 + c3·z⁻¹ + c2·z⁻²) / (1 − c1·z⁻¹ − c0·z⁻²)
```

The Ghidra C of these kernels is wrong because the assembly is software-pipelined. The equations come from the assembly. They were checked by computing the responses of all ROM filters: the results match known radio values (for example SSB filters at 60-2556 Hz, RTTY filters at 2125 and 2295 Hz, and tone filters just above the CTCSS tones).

### Filters found in ROM

The sampling rates come from the place of use. Corner values are −6 dB points computed from the coefficients.

| Descriptor | Order | Rate | Response | Use |
|---|---|---|---|---|
| 0x11817B88 | 4 biquads | 96 kHz | high-pass 25.8 kHz | IF decimation |
| 0x11817C04 | 27-tap FIR | 96 kHz | high-pass 26.5 kHz | IF decimation, mode 0x0D |
| 0x1181622C | 5 | 96 kHz | low-pass 21.5 kHz | ACC/IF output, TX |
| 0x11816238 | 3 | 96 kHz | high-pass 28.9 kHz | TX image selection |
| 0x11816244 | 5 | 96 kHz | low-pass 5.4 kHz | audio 12 to 96 kHz |
| 0x11816250 | 5 | 96 kHz | low-pass 3.6 kHz | 8 kHz voice and tones to 96 kHz |
| 0x11818CA8 | 5 | 96 kHz | low-pass 3.1 kHz | TX audio decimation |
| 0x11816220 | 4 | 48 kHz | low-pass 5.1 kHz | TX 12 to 48 kHz |
| 0x11818C90 | 4 | 12 kHz | high-pass 73 Hz | TX audio |
| 0x11818C9C | 3 | 12 kHz | rising to 3.2 kHz | FM pre-emphasis |
| 0x118185D4 | 6 | 48 kHz | 0.2-0.85 kHz with falling slope | FM de-emphasis |
| 0x1181861C / 0x11818628 | 4 | 48 kHz | high-pass 301 / 228 Hz | FM voice, removes sub-audible tones |
| 0x118185EC / 0x118185F8 | 2 | 48 kHz | 4.0-8.6 / 4.7-9.1 kHz | squelch noise |
| 0x118189F0 / 0x118189FC | 2 / 1 | 48 / 12 kHz | low-pass 7.9 kHz / high-pass 76 Hz | product detector |
| 0x118184B0, 0x118184BC, 0x118184C8 | 2 | 48, 48, 12 kHz | low-pass 9.6, 5.1 kHz, high-pass 160 Hz | AM detector |
| 0x11818AA4 / 0x11818AB0 | 5 | 12 kHz | 2049-2205 / 2220-2376 Hz | RTTY twin peak |
| 0x11819740 | 12 | 48 kHz | 8.9-15.1 kHz | AM transmit |
| 0x11819CF8 | 2 | 48 kHz | notch 12 kHz, 60 Hz wide | SSB carrier suppression |
| 0x1181C4B8 | 2 | 12 kHz | 0.6-4.2 Hz | syllable detector for voice squelch |

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| 0x1182D614, 0x1182D710 | copies of the last FIR input, no reader found | `filter_process` |
| 0x1181CCB0..0x11822F00 | coefficient tables | decoded |

## Interfaces

* Uses `operator new[]` and `operator delete[]` from [boot_runtime.md](boot_runtime.md).
* `filter_process` is called from 23 functions in all signal chains.

## Open questions

* The two 64-bit constants in the object and the format field at +0x20 are never used by a reachable function. They look like parts of a larger general-purpose class.

## Functions

- **`0x118003C0`** `filter_ctor` (`sub_118003C0`) — Constructs a filter object (allocates 40 bytes if no address is given): no sections, gain 1.0, IIR type, and the constants −100000 and 50000. [high]
- **`0x1180B4B0`** `filter_ctor_twice_wrapped` (`sub_1180B4B0`) — Constructor of a class that contains just one filter; the compiler inlined two constructor levels, so the null test and allocation appear twice. Used for filter objects in `rx_chain`. [high]
- **`0x1180D844`** `rx_eq_object_ctor` (`sub_1180D844`) — Constructs a filter-type member of the receive chain (`rx_chain`) by forwarding to `filter_ctor`, after allocating 40 bytes if needed. [high]
- **`0x11800A88`** `tone_eq_ctor` (`sub_11800A88`) — Constructor of the tone control object used by `tx_chain` and `rx_chain`: a filter object in a wrapper class, built with `filter_ctor`. [high]
- **`0x118004D8`** `filter_load_iir` (`sub_118004D8`) — Loads an IIR filter from a descriptor: enlarges coefficient (16 bytes per section) and state memory (8 bytes) if needed, copies coefficients and gain, and clears the state only after a new allocation. [high]
- **`0x11800638`** `filter_load_iir_checked` (`sub_11800638`) — Calls `filter_load_iir` unless the descriptor pointer is null. [high]
- **`0x11800AAC`** `filter_load_iir_from_copy` (`sub_11800AAC`) — Copies a 12-byte descriptor to the stack and passes the copy to `filter_load_iir`; out-of-line method of the tone control class. [high]
- **`0x11802894`** `filter_load_fir` (`sub_11802894`) — Loads an FIR filter from an 8-byte `{float *coefficients, int16 count}` descriptor (ignored if null): one coefficient and one state word per tap, reallocating and clearing state only when the tap count grows, sets the FIR flag at +2 and clears the format field at +0x20. [high]
- **`0x1180082C`** `filter_process` (`sub_1180082C`) — Filters one sample: for IIR multiplies by the gain and runs the biquad cascade, for FIR shifts the delay line and sums the products; interrupts are disabled inside the pipelined loop. [high]
- **`0x118006C0`** `biquad_cascade_step` (`sub_118006C0`) — Runs one sample through n biquads given by separate coefficient and state pointers, without gain; stand-alone form of the loop in `filter_process`, with a second, faster version for the case that the two arrays do not overlap. [high]
- **`0x11800650`** `fir_step` (`sub_11800650`) — FIR kernel for one sample: puts the sample at the end of the delay line, shifts it and returns the sum of products; stand-alone form of the FIR branch. [high]
- **`0x11800478`** `filter_clear_state` (`sub_11800478`) — Sets the 2·n state words of an IIR filter to zero. [high]
- **`0x118116D4`** `filter_scale_state` (`sub_118116D4`) — Multiplies all 2·n IIR state words of a filter by a float factor (ignoring the FIR flag), which changes the level of the stored signal without a restart; no caller found. [high]
- **`0x11810924`** `filter_set_bypass` (`sub_11810924`) — Turns a filter into a pass-through: zero sections and gain 1.0. [high]
- **`0x11810D2C`** `filter_set_silent` (`sub_11810D2C`) — Reduces a filter to one section with gain 0 and five zero coefficients, so that its output is 0; the five words show the older 5-coefficient section format. [high]
- **`0x11810B28`** `filter_resize` (`sub_11810B28`) — Changes the number of sections: reallocates the coefficient and state arrays when needed, fills them with zero and sets the gain to 0; no caller found. [high]
- **`0x11810A30`** `filter_mirror_spectrum` (`sub_11810A30`) — Inverts the sign of the z⁻¹ coefficients of every section (stride 20 bytes; two or one per section depending on the format field), which replaces z by −z and mirrors the frequency response around fs/4; no caller found. [high]
