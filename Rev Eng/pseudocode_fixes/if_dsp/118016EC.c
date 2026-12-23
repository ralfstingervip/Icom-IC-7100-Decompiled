/* 0x11801838-0x1180186C: SPLOOPD ii = 1, ILC = 16 - 4 = 12, so 16 passes of 16 bytes
   (B6 = even, A3 = B6 + 8 = odd doublewords). Wrong above: only the first pass is shown. */
float *peak_buf = (float *)0x118198B0;
for (i = 0; i < 64; i++)
    peak_buf[i] = 0.0f;                         /* up to 0x118199AF */

/* 0x118018F8-0x11801980: voice samples, one pass for each of the 4 input samples.
   Inside it 0x11801916-0x11801938 is an SPLOOPD ii = 2, ILC = 64 - 2 = 62, so 64 passes: maximum
   search. Registers: A5 = buffer, A3 = value, A4 = maximum (starts at 0.0043).
   Wrong above: the search shows only the first element. */
float dev = (mode == 0x0B) ? 58.9f : 117.8f;    /* mode = byte 2 of 0x11816010 */
for (k = 0; k < 4; k++) {
    float x = in[k];
    peak_buf[idx] = fabsf(x);                   /* idx = uint8 at 0x1182D999 */
    idx = (idx + 1) & 0x3F;

    float peak = 0.0043f;                       /* 0x3B8CE704, lower limit */
    for (i = 0; i < 64; i++)
        if (peak_buf[i] > peak)
            peak = peak_buf[i];

    float g = float_div(0.0016f, peak);
    tmp[k] = filter_process((void *)0x11819888, x * dev * g);
}
/* The other loops of this function are not software-pipelined. */
