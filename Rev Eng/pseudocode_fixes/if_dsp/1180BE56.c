/* 0x1180BE56-0x1180BE66: end part of noise_blanker (sub_1180BBB0), not a function.
   SPLOOPD ii = 1, ILC = count - 4, so `count` passes. The only jump goes to 0x1180BE58 with
   ILC already 8 - 4, so 8 words are copied; the subtraction at 0x1180BE56 is never reached.
   Registers: A4 = in, B5 = out. Used when the two blocks do not overlap (A2 = 1).
   Wrong above: only one word is shown. */
for (i = 0; i < 8; i++)
    out[i] = in[i];                     /* float */
/* 0x1180BE68: return of noise_blanker */
