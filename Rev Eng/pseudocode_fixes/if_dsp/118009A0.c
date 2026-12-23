/* 0x118009A0-0x11800A86: clears the state memory of four IIR filter objects.
   Four equal loops, SPLOOP ii = 1, ILC = n, so n passes of 8 bytes: 0x118009CA-0x118009D4,
   0x11800A04-0x11800A0C, 0x11800A40-0x11800A48, 0x11800A76-0x11800A84.
   Registers: A3 = state pointer, A5:A4 = 0, n = int16 at object + 0. State pointer at object + 0x24.
   Wrong above: only the first doubleword of each state memory is cleared. */
static const uint32_t obj[4] = { 0x11819768, 0x11819790, 0x118197B8, 0x118197E0 };
for (k = 0; k < 4; k++) {
    int    n = *(int16_t *)obj[k];              /* number of biquads */
    float *s = *(float **)(obj[k] + 0x24);      /* 2 floats per biquad */
    for (i = 0; i < n; i++) {                   /* n <= 0: loop is skipped */
        s[2 * i]     = 0.0f;
        s[2 * i + 1] = 0.0f;
    }
}
return;
