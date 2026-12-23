/* 0x11800858-0x118008E8: IIR cascade, one sample through n biquads (kernel of 18 cycles, a section
   is finished in the next pass; BDEC runs n passes, the last section is finished in the epilogue).
   Object f: f[0] int16 n, +2 int8 is_fir, +4 float gain, +8 float *c, +0x24 float *s.
   Registers: A3 = state (read), B6 = state (write), A4 = coefficients, A5 = x/y, A16 = c3*s1.
   A0 = 1 only in the first pass: it suppresses the stores and the update of A5.
   Wrong above: the state writes and all sections but one are missing, coefficients mixed up.
   Interrupts are off from DINT 0x11800850 to RINT 0x118008CC. */
float x = f->gain * in;             /* A5 */
float *s = f->state;                /* 2 floats per section: s[0] = w[n-2], s[1] = w[n-1] */
float *c = f->coef;                 /* 4 floats per section */
for (i = 0; i < f->n; i++) {        /* n <= 0: returns gain * in */
    float s0 = s[0], s1 = s[1];
    float w  = (x + c[0] * s0) + c[1] * s1;
    s[0] = s1;
    s[1] = w;
    x = (w + c[2] * s0) + c[3] * s1;    /* input of the next section */
    s += 2;
    c += 4;
}
return x;

/* 0x118008EC-0x11800960: FIR branch, SPLOOPD ii = 4, ILC = n-2, so n-1 passes. The last tap is
   done after the loop (it is the only one when n = 1). LDNDW reads s[i] and s[i+1] together, 6 cycles
   before s[i] is overwritten. Registers: A4/B5 = state read/write, A3 = coefficients, A5 = sum.
   Wrong above: only one pass is shown, without the loop. */
dword_1182D710 = in;
dword_1182D614 = in;
s = f->state;
c = f->coef;
s[f->n - 1] = in;                   /* newest sample at the end */
float sum = 0.0f;
for (i = 0; i < f->n - 1; i++) {
    float old = s[i];
    s[i] = s[i + 1];
    sum += old * c[i];
}
return s[f->n - 1] * c[f->n - 1] + sum;   /* s[n-1] stays; it is shifted by the next call */
