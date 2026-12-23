/* 0x1180EC40-0x1180ECA8: C above is right here: each of 4 samples from frame + 0x2F0 goes twice through
   the filter object 0x11816838 (hold interpolation by 2), times 0.04765, into 8 floats at 0x11816860. */

/* 0x1180ECAC-0x1180ED4E: volume, limiter and conversion of the 8 samples. SPLOOPD ii = 3, ILC = 6,
   so 8 passes; body 24 cycles. The constants are loaded in the first pass only (SPMASK).
   Registers: A16/B9 = buffer read/write, B7 = output, A8 = volume, B6/B5 = limits, A9 = scale.
   Wrong above: only the first sample is shown. */
float vol = flt_1182D618;
float *buf = (float *)0x11816860;
int32_t *out = (int32_t *)(frame + 0x120);
for (i = 0; i < 8; i++) {
    float y = vol * buf[i];
    if (y > 0.999999f)
        y = 0.999999f;
    if (y < -0.999999f)                      /* tested on the value limited above */
        y = -0.999999f;
    buf[i] = y;                              /* limited value goes back to the buffer */
    out[i] = (int32_t)(y * 2.1260088e9f);    /* 0x4EFD70A4 = 0.99 * 2^31; truncation */
}
return;
