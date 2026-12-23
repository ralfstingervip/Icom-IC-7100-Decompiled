# Boot, runtime library and interrupt vectors

This subsystem starts the TMS320C6745 after the ROM boot loader has copied the seven AIS sections into L2 RAM, initialises C variables and C++ static objects, and calls the application. It also holds the TI run-time support library: single-precision maths (sin, cos, atan2, exp, log, pow, sqrt, divide), integer divide/remainder, `memcpy`/`memset`, the heap and the C++ `new`/`delete` glue.

The radio-specific work begins in `dsp_init` and `dsp_main_loop`, documented in [peripherals.md](peripherals.md) and [audio_frame_and_outputs.md](audio_frame_and_outputs.md). Everything here is generic, but the static constructors tell which DSP objects exist and what their default state is.

## How it works

```mermaid
flowchart LR
  R[vec_RESET 0x1182DC00] --> C[_c_int00 0x11815D00]
  C --> A[_auto_init: 431 .cinit records]
  A --> P[9 .pinit constructors]
  P --> M[_args_main 0x11815E80]
  M --> I[dsp_init] --> L[dsp_main_loop, never returns]
```

1. `_c_int00` sets SP (B15) = 0x11826F48 and DP (B14) = 0x1182D508, then runs `_auto_init`.
2. `_auto_init` walks the `.cinit` table at 0x1182AF50. Each record is `{int32 byte_count, uint32 dest, data..., pad to 8}`; a zero count ends the table. There are 431 records. It then calls the function pointers of `.pinit` (0x1182DB58).
3. `_args_main` calls `dsp_init` and `dsp_main_loop`. `main` at 0x118145E0 has the same body.
4. Interrupts: the vector table is `.vecs` at 0x1182DC00 (ISTP). Only INT7 has a real handler (`isr_INT7`, the host serial link). All other vectors branch to `isr_default`.

Static constructors and destructors: file-scope C++ objects are built by `pinit_ctor_0..8`; objects local to a function are built on first use behind a `if (guard == 0)` word in `.bss`. Destructors are chained by `static_dtor_register` and would be run by `exit`, which the firmware never reaches in normal use.

Heap: `malloc` is a first-fit allocator over a size-ordered free list with a header before each block. Users are `operator new[]` for the filter coefficient and state arrays, so all heap traffic happens when filters are loaded.

The single-precision maths kernels are normal C functions; there is no `double` maths library, but the compiler uses the hardware double instructions inline (for example the `|x| < 1e-6` tests).

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| 0x1182AF50 | `.cinit` initialisation records (431) | parsed by `_auto_init`; re-parsed with a script |
| 0x1182DB58 | `.pinit` constructor pointers (9) | called by `_auto_init` |
| 0x1182DC00 | interrupt vector table, 32 bytes per vector | `vec_*` |
| 0x1182D508 | DP (B14) base of near data | `_c_int00` |
| 0x11826F48 | initial stack pointer | `_c_int00` |
| 0x1181688C | static-destructor record of the beep oscillator | `pinit_ctor_5` |
| 0x11817AD4 | static-destructor record of the command FIFO | `pinit_ctor_7` |

## Interfaces

* Entered by the C6745 ROM boot loader (AIS `JUMP_CLOSE` to 0x11815D00).
* Calls `dsp_init` 0x11811F60 and `dsp_main_loop` 0x118113A8.
* `float_div`, `memset`, `log10f`, `powf`, `sinf`, `sqrtf` and `operator new[]` are used by every other subsystem.

## Open questions

* Most `callers(0)` maths wrappers (`exp2f`, `log2f`, `cosf`) are linked library members that no code in this image was seen to call.

## Functions

- **`0x118145E0`** `main` (`main`) — Standard C entry: calls `dsp_init`, then `dsp_main_loop`; the boot path uses the identical body in `_args_main`, so this copy is not reached. [high]
- **`0x11814600`** `free` (`sub_11814600`) — Heap release: finds the block header before the pointer, returns the block to the size-ordered free list and merges it with the free neighbour before and after it (using the list unlink and insert helpers). [high]
- **`0x11814880`** `atan2f` (`sub_11814880`) — Four-quadrant arctangent: divides the smaller by the larger magnitude, jumps into the polynomial part of `atanf`, which corrects by ±π/2 or ±π from the signs; returns 0 for y = 0 even when x is negative; used by the FM and CW frequency discriminators. [high]
- **`0x11814934`** `atanf` (`sub_11814934`) — Single-precision arctangent: replaces x by its reciprocal when |x| > 1.05, evaluates an odd polynomial of degree 17, and returns ±π/2 for very large arguments. [high]
- **`0x11814A60`** `vec_ctor` (`sub_11814A60`) — C++ array-construction helper: optionally allocates the array, stores the element-count cookie and fills the memory with zeros, then calls the element constructor through a pointer for each element at the given stride; with a source array it passes the matching source element (copy construction). [high]
- **`0x11814B6E`** `vec_ctor_loop_part` (`sub_11814B6E`) — Not a separate function: the element loop in the middle of `vec_ctor` (0x11814A60), split off by the disassembler. [high]
- **`0x11814BE8`** `vec_ctor_epilogue_part` (`sub_11814BE8`) — Not a separate function: the register-restore and return tail of `vec_ctor` (0x11814A60). [high]
- **`0x11814C20`** `malloc` (`sub_11814C20`) — Allocates heap memory from the free list, which starts as one block of 0x3FF8 bytes (`__sysmem` 0x11826F50, header written by `.cinit`): rounds the size up to 8 bytes, takes the first free block that is large enough and splits off the rest; returns 0 when none fits. [high]
- **`0x11814DC0`** `exp2f` (`sub_11814DC0`) — 2^x: multiplies the argument by ln 2 and passes it to `expf`. [high]
- **`0x11814DF0`** `exp10f` (`sub_11814DF0`) — 10^x: multiplies the argument by ln 10 and passes it to `expf`. [high]
- **`0x11814E20`** `expf` (`sub_11814E20`) — e^x in single precision: splits the argument into steps of ln2/16, takes 2^(n/16) from a small table at 0x1182DAC0, corrects with a cubic polynomial, and clamps to the largest float above 88.72. [high]
- **`0x11814F60`** `log2f` (`sub_11814F60`) — Base-2 logarithm: calls the shared logarithm kernel at 0x11814FA0 with the scale for base 2. [high]
- **`0x11814F80`** `log10f` (`sub_11814F80`) — Base-10 logarithm through the same kernel with the scale 1/ln 10; used by the S-meter, the compression meter and the SINAD test. [high]
- **`0x11814FA0`** `logf_scaled` (`sub_11814FA0`) — Logarithm kernel: reduces the mantissa with a 3-bit reciprocal and the matching logarithm from a table at 0x1182DB20, adds a polynomial and the exponent times ln 2, then applies the caller's scale; zero and negative input give the most negative float. [high]
- **`0x11815100`** `powf` (`sub_11815100`) — x^y in single precision by exp(y·log x) with the special cases for zero, negative base and overflow; used for level curves of the form 10^(a·n+b). [high]
- **`0x11815260`** `cosf` (`sub_11815260`) — Adds π/2 to the argument and falls through into `sinf`. [high]
- **`0x11815274`** `sinf` (`sub_11815274`) — Sine in single precision: reduces the argument by multiples of π and evaluates an odd polynomial of degree 9; generates every tone in the DSP. [high]
- **`0x11815380`** `run_static_dtors` (`sub_11815380`) — Walks the linked list built by `static_dtor_register` and calls each registered destructor with its object; belongs to program exit. [high]
- **`0x11815480`** `_auto_init` (`_auto_init`) — Copies all 431 `.cinit` records to their destination addresses, then calls the nine constructor pointers in `.pinit`. [high]
- **`0x11815560`** `divi` (`sub_11815560`) — Signed 32-bit integer division (TI `_divi`) with the conditional-subtract instruction SUBC. [high]
- **`0x118155FC`** `divi_tail` (`sub_118155FC`) — Not a separate function: the last part of the signed division at 0x11815560 (result selection and sign correction). [high]
- **`0x11815640`** `exit` (`exit`) — C library exit: runs the registered exit handlers and static destructors through hook pointers and then `abort`; the firmware main loop never returns, so it is unused. [high]
- **`0x11815720`** `memset` (`sub_11815720`) — Fills a memory block with a byte value, aligned to doublewords where possible; `dsp_init` uses it to clear the 800-byte audio frame structure. [high]
- **`0x11815800`** `remi` (`sub_11815800`) — Signed 32-bit remainder (TI `_remi`); used for the ring counters modulo 12 and 80 in the audio frame. [high]
- **`0x11815878`** `remi_tail` (`sub_11815878`) — Not a separate function: the closing part of the signed remainder at 0x11815800. [high]
- **`0x118158C0`** `operator_new` (`sub_118158C0`) — C++ `operator new`: calls `malloc` (at least one byte) and, on failure, calls the installed new-handler and tries again; without an installed handler it calls the empty default 0x11815F00 and returns 0. [high]
- **`0x11815960`** `remu` (`sub_11815960`) — Unsigned 32-bit remainder (TI `_remu`); used by the noise reducer and delay lines to wrap indices. [high]
- **`0x118159D4`** `remu_tail` (`sub_118159D4`) — Not a separate function: the end of the unsigned remainder at 0x11815960. [high]
- **`0x11815A00`** `memcpy` (`memcpy`) — Copies a byte count between non-overlapping buffers, with unaligned doubleword loads and stores for the bulk. [high]
- **`0x11815AA0`** `heap_list_insert` (`sub_11815AA0`) — Inserts a free block into the heap's free list at the position given by its size. [high]
- **`0x11815B40`** `heap_list_unlink` (`sub_11815B40`) — Searches the heap's free list for a given block and removes it, used when a block is allocated or merged. [high]
- **`0x11815BE0`** `sqrtf` (`sub_11815BE0`) — Square root: starts from the hardware reciprocal-square-root estimate (RSQRSP) and refines it by two Newton iterations; zero gives 0, negative input sets the error flag 0x1181CCA4 and returns the root of the absolute value. [high]
- **`0x11815C80`** `float_to_uint` (`sub_11815C80`) — Converts a float to an unsigned 32-bit integer in software (TI `_fixfu`) by extracting and shifting the IEEE-754 mantissa and exponent: handles values up to 2^32 − 1, returns 0 for |x| < 1, saturates overflow to 0xFFFFFFFF (positive) or 0x80000000 (negative), and negates negative in-range values. [high]
- **`0x11815D00`** `_c_int00` (`_c_int00`) — Boot entry point: loads the stack pointer 0x11826F48 and data page pointer 0x1182D508, sets the control registers for floating point, runs `_auto_init`, then `_args_main`, then `exit`. [high]
- **`0x11815D80`** `vec_ctor_simple` (`sub_11815D80`) — Wrapper that calls `vec_ctor` with no cookie and no allocation; builds the arrays of 4 SSB filters and 7 tone filters. [high]
- **`0x11815DE0`** `float_div` (`sub_11815DE0`) — Single-precision division a/b: hardware reciprocal estimate (RCPSP) with two Newton steps. [high]
- **`0x11815E40`** `static_dtor_register` (`sub_11815E40`) — Links a `{next, object, destructor}` record into the global list so the object is destroyed at exit. [high]
- **`0x11815E80`** `_args_main` (`_args_main`) — Would fetch argc and argv for `main`; here it runs the inlined body of `main`, that is `dsp_init` followed by `dsp_main_loop`. [high]
- **`0x11815EC0`** `copy_words` (`sub_11815EC0`) — Copies a structure word by word with a software-pipelined loop; the analog AGC code uses it to bring its 13-point gain table onto the stack. [high]
- **`0x11815F00`** `default_new_handler` (`sub_11815F00`) — Empty stub used by `operator_new` (0x118158C0) as the default out-of-memory handler when no user handler is installed in `0x1182DAB8` (tested by pointer equality to abort the retry loop). [high]
- **`0x11815F20`** `operator_delete` (`sub_11815F20`) — C++ `operator delete`: passes the pointer to `free`. [high]
- **`0x11815F40`** `operator_delete_array` (`sub_11815F40`) — C++ `operator delete[]`: passes the array pointer to `free`; called when a filter gets a larger coefficient array. [high]
- **`0x11815F60`** `bzero` (`sub_11815F60`) — Clears a memory block by calling `memset` with the value 0. [high]
- **`0x11815F80`** `operator_new_array` (`sub_11815F80`) — C++ `operator new[]`: calls `operator new`; allocates the coefficient and state arrays of the filters. [high]
- **`0x11815FA0`** `rts_lock_stub` (`sub_11815FA0`) — Empty stub stored in the RTS lock/unlock pointers (`0x1181CC94` and `0x1181CC98`) and called around `malloc`, `free` and `exit` in this bare-metal build. [high]
- **`0x11815FC0`** `abort` (`sub_11815FC0`) — Endless loop where the program ends if `exit` is ever reached. [high]
- **`0x11815FE0`** `isr_default` (`isr_default`) — Shared target of all unused interrupt vectors: a bare `B B3` return. It does not use `B IRP`, so a stray interrupt would not return correctly; this is harmless because only INT7 is enabled. [high]
- **`0x11811850`** `pinit_ctor_0` (`pinit_ctor_0`) — Static constructor for the SSB transmit sideband filter object: sets its gain field (0x11819D0C) to 1.0. [high]
- **`0x1181186C`** `pinit_ctor_1` (`pinit_ctor_1`) — Static constructor for the main IF channel filter at 0x11816F10: sets its gain (0x11816F14) to 1.0 and the initial gain in the filter descriptor (0x1181701C) from 0x1182D6EC. [high]
- **`0x11811894`** `pinit_ctor_2` (`pinit_ctor_2`) — Static constructor that sets the gain of the four AM modulator filters (0x11819768, 0x11819790, 0x118197B8, 0x118197E0) to 1.0. [high]
- **`0x118118D0`** `pinit_ctor_3` (`pinit_ctor_3`) — Static constructor for the two FM noise-squelch band-pass filters: writes 1.0 to the gains at 0x1181857C and 0x118185A4. [high]
- **`0x11811930`** `pinit_ctor_4` (`pinit_ctor_4`) — Static constructor of the SINAD test object: clears its fields at 0x11816D40 and 0x11816D44, so the test starts in state 0 (idle). [high]
- **`0x11811950`** `pinit_ctor_5` (`pinit_ctor_5`) — Static constructor of the beep oscillator at 0x1181625C and its level objects, and registration of the oscillator destructor. [high]
- **`0x118119E0`** `pinit_ctor_6` (`pinit_ctor_6`) — Static constructor of the noise-reduction adaptive filter object: sets the initial constants 0.0319 (0x11818B10) and 0.0205 (0x11818B30). [high]
- **`0x11811AC4`** `pinit_ctor_7` (`pinit_ctor_7`) — Registers the destructor of the host command FIFO (0x11817AB8) in the static-destructor list. [high]
- **`0x11811AE0`** `pinit_ctor_8` (`pinit_ctor_8`) — Static constructor for the three receive front-end filters: gain 1.0 for the manual notch (0x11817AE0), the IIR decimator (0x11817B08) and the FIR decimator (0x11817B30). [high]
- **`0x1182DC00`** `vec_RESET` (`vec_RESET`) — Reset vector: branches to `_c_int00`. [high]
- **`0x1182DC20`** `vec_NMI` (`vec_NMI`) — Non-maskable interrupt slot; no NMI source is used, so it goes to `isr_default`. [high]
- **`0x1182DC40`** `vec_RSVD2` (`vec_RSVD2`) — First of the two slots that the C6000 architecture reserves between NMI and the maskable interrupts; filled with the default branch. [high]
- **`0x1182DC60`** `vec_RSVD3` (`vec_RSVD3`) — Second architecture-reserved slot, also filled with a branch to the default handler. [high]
- **`0x1182DC80`** `vec_INT4` (`vec_INT4`) — Maskable interrupt 4: mapped in INTMUX1 to event 4 but never enabled; ends in `isr_default`. [high]
- **`0x1182DCA0`** `vec_INT5` (`vec_INT5`) — Vector for CPU interrupt 5, left at its default event and default handler. [high]
- **`0x1182DCC0`** `vec_INT6` (`vec_INT6`) — Vector for CPU interrupt 6: unused by this firmware, points to the common dummy handler. [high]
- **`0x1182DCE0`** `vec_INT7` (`vec_INT7`) — The only active maskable vector: event 0x3D (McASP1) enters `isr_INT7`, the host command and status link. [high]
- **`0x1182DD00`** `vec_INT8` (`vec_INT8`) — Unused slot after the active one; a stray interrupt 8 would only run the default handler. [high]
- **`0x1182DD20`** `vec_INT9` (`vec_INT9`) — Interrupt 9 entry, not enabled in IER; default branch only. [high]
- **`0x1182DD40`** `vec_INT10` (`vec_INT10`) — Interrupt 10 entry with no event routed to it; jumps to the dummy ISR. [high]
- **`0x1182DD60`** `vec_INT11` (`vec_INT11`) — Interrupt 11 entry: placeholder that keeps the table complete, branches to `isr_default`. [high]
- **`0x1182DD80`** `vec_INT12` (`vec_INT12`) — Last vector present in this image; INT13 to INT15 have no code and INT12 itself is unused. [high]
