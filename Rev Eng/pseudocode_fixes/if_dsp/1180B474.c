/* 0x1180B4A2-0x1180B4AC: SPLOOP ii = 1, ILC = n, one doubleword store per pass, n passes.
   Same code as sub_11800964, for the object at 0x11816F10: +0 int16 n (biquads),
   +0x24 float *state (0x11816F34). Wrong above: only the first store is shown. */
int16_t n     = *(int16_t *)0x11816F10;
float  *state = *(float **)0x11816F34;
if (n > 0)
    for (i = 0; i < 2 * n; i++)
        state[i] = 0.0f;            /* 8 bytes per biquad */
