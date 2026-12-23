# Recovered IF DSP function

IDA had attached this routine to a neighbour, so it was missing from `decompiled/if_dsp`. It was found through a call to an address without a function record.

- **`0x11814984`** `atanf_polynomial` (`sub_11814984`) — Shared core of `atanf` and `atan2f`: evaluates the odd polynomial x + x*(-0.33333 x^2 + 0.19989 x^4 - ... ) up to degree 17, then adds the result to or subtracts it from the angle offset chosen by the caller (0, π/2 or π) and applies the sign. [high]
