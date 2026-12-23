/* 0x1180098E-0x11800998: SPLOOP ii = 1, ILC = n, one doubleword store per pass, n passes.
   Object at 0x11819D08: +0 int16 n (biquads), +0x24 float *state (0x11819D2C).
   Wrong above: only the first store is shown. */
int16_t n     = *(int16_t *)0x11819D08;
float  *state = *(float **)0x11819D2C;
if (n > 0)
    for (i = 0; i < 2 * n; i++)
        state[i] = 0.0f;            /* 8 bytes per biquad */
