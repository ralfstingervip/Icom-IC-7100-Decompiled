/* 0x11802094-0x1180218C: C above is right here (static constructors, filter selection on change). */

/* 0x11802192-0x118021A0: clears the state of the sideband filter object 0x11819D08. SPLOOP ii = 1, ILC = n, so n passes
   of 8 bytes. Registers: A3 = state pointer, A5:A4 = 0.
   Wrong above: only the first doubleword is cleared. */
int    n = *(int16_t *)0x11819D08;
float *s = *(float **)0x11819D2C;
for (i = 0; i < n; i++) {                       /* skipped if n <= 0 */
    s[2 * i]     = 0.0f;
    s[2 * i + 1] = 0.0f;
}

/* 0x118021A2-0x1180221C: C above is right here. Descriptor on the stack: coefficients
   0x11819B58 + 96 * k, gain 0.3962 (0x3ECADABA), 6 biquads. */
for (k = 0; k < 4; k++) {
    struct { float *coef; float gain; int16_t sections; } d = { (float *)(0x11819B58 + 96 * k), 0.3962f, 6 };
    filter_load_iir((void *)(0x11819D40 + 40 * k), &d);     /* 0x118004D8 */
}
filter_load_iir((void *)0x11819DE0, (void *)0x11819CF8);

/* 0x11802220-0x118022EC: C above is right here: two equal loops, chosen by memory overlap of in and tmp.
   carrier = 0x11819D30, tmp = 0x11819E08. */
for (i = 0; i < 4; i++) {
    float y = filter_process((void *)(0x11819D40 + 40 * i), in[i] * carrier[i]);
    tmp[i]  = filter_process((void *)0x11819DE0, y);        /* one common notch filter */
}
speech_compressor(tmp, tmp + 4);                /* 0x11801DEC, output at 0x11819E18 */

/* 0x11802304-0x118023B0: C above is right here: two equal loops, chosen by memory overlap. In the first one IDA prints
   A4 / A5 for A20 / A21 (high register set). */
for (i = 0; i < 4; i++)
    out[i] = filter_process((void *)0x11819D08, flt_1182D8AC * (tmp[4 + i] + tmp[4 + i]));
return;
