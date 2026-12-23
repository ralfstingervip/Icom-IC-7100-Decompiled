/* float biquad_cascade_step(float x, float *c, float *s, int n)
   0x118006CC-0x118006EC: C above is right here: only chooses the loop version. Memory overlap
   (s - c < 16*n && c - s < 8*n, byte distances) -> loop 1, otherwise -> loop 2. Same results. */

/* 0x118006F0-0x1180078A: loop 1, c and s may overlap. Same code as the IIR loop of
   sub_1180082C (0x11800858): kernel 18 cycles, n passes, last section finished in the epilogue.
   Registers: A3/B6 = state read/write, A4 = coefficients, A5 = x/y.
   Wrong above: state writes and all sections but one are missing. */
for (i = 0; i < n; i++) {
    float s0 = s[0], s1 = s[1];
    float w  = (x + c[0] * s0) + c[1] * s1;
    s[0] = s1;
    s[1] = w;
    x = (w + c[2] * s0) + c[3] * s1;
    s += 2;
    c += 4;
}
return x;

/* 0x1180078C-0x11800822: loop 2, no overlap. Kernel 16 cycles, n passes, last section finished in
   the epilogue (0x118007F0-). Registers: B4 = state, A3 = coefficients, A6 = x/y.
   A0 = 1 only in the first pass: it suppresses the store of w and the update of A6.
   Same equations; s[0] is written before w is known, which is why overlap must be excluded.
   Wrong above: old and new register values mixed, sections missing. */
for (i = 0; i < n; i++) {
    float s0 = s[0], s1 = s[1];
    s[0] = s1;
    float w = (x + c[0] * s0) + c[1] * s1;
    s[1] = w;
    x = (c[2] * s0 + w) + c[3] * s1;
    s += 2;
    c += 4;
}
return x;                           /* n <= 0: x unchanged */
