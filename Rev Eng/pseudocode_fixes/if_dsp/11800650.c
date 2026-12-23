/* 0x11800650-0x118006BC: FIR, one sample. SPLOOPD ii = 4, ILC = n-2, so n-1 passes (skipped for n = 1);
   body 13 cycles. The last tap is done after the loop. LDNDW reads d[i] and d[i+1] together, 6 cycles
   before d[i] is overwritten. Same loop as 0x118008EC in filter_process.
   Registers: A4/B5 = delay line read/write, A3 = coefficients, A5 = sum, A6 = d[i], A7 = d[i+1].
   Arguments: x = A4, c = B4, d = A6, n = B6 (n >= 1).
   Wrong above: only one pass is shown, without the loop. */
dword_1182D614 = x;                 /* copy of the last input */
d[n - 1] = x;                       /* newest sample at the end */
float sum = 0.0f;
for (i = 0; i < n - 1; i++) {
    float old = d[i];
    d[i] = d[i + 1];
    sum += old * c[i];
}
return d[n - 1] * c[n - 1] + sum;   /* d[n-1] stays; the next call shifts it */
