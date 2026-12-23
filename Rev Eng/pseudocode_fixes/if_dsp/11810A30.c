/* f = A4 (+0 int16 n, +8 float *coef, +0x20 int32 format). Sections of 5 floats (20 bytes). f->n and f->coef are
   read again in every pass. format >= 2 (unsigned; negative too): nothing is done. */

/* 0x11810A9A-0x11810B20, format 0: C above is right here. The SET at 0x11810AE8 reads the old B6 = 0 (from
   0x11810AE4), not the word loaded at 0x11810AE0, so the mask is 0x80000000; the XOR after it uses the word. */
if (f->format == 0) {
    for (i = 0; i < f->n; i++) {
        f->coef[5 * i + 1] = -f->coef[5 * i + 1];
        f->coef[5 * i + 3] = -f->coef[5 * i + 3];
    }
}

/* 0x11810A50-0x11810A96, format 1: SPLOOPW ii = 14, body 28 cycles, B0 = "another section". The flag is ready at
   cycle 24, before the boundary at cycle 28; the next pass, already started, skips its load ([B0]) and ends
   before its store. So the loop runs exactly n passes; n <= 0 was sorted out before.
   Registers: A5 = byte offset (0, 20, ...), B5 = i. Wrong above: only the first section is shown. */
else if (f->format == 1) {
    for (i = 0; i < f->n; i++)
        f->coef[5 * i + 3] = -f->coef[5 * i + 3];   /* sign bit inverted (XOR 0x80000000) */
}
return;
