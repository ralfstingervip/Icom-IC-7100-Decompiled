/* 0x118067A8-0x118067C0: SPLOOPD ii = 1, ILC = 12, so 12 + 4 = 16 passes of 2 * 8 bytes.
   Registers: A3 = 0x11818040, B6 = 0x118180C0. Wrong above: only the first store is shown. */
float *weights = (float *)0x11818040;
float *history = (float *)0x118180C0;
for (i = 0; i < 32; i++) {
    history[i] = 0;
    weights[i] = 0;
}

/* 0x118067E0-0x118067EC: SPLOOPD ii = 1, ILC = 4, so 4 + 4 = 8 passes of 16 bytes
   (B6 = even, A3 = odd doublewords). Wrong above: only the first pass is shown. */
float *delay = (float *)0x11818140;
for (i = 0; i < 32; i++)
    delay[i] = 0;                       /* up to 0x118181BF */

*(uint32_t *)0x1182D778 = 0;
*(float *)0x1182D770 = 0.99995f;        /* 0x3F7FFCB9, leakage */
*(int8_t *)0x1182D74A = 1;              /* mode: single filter */
