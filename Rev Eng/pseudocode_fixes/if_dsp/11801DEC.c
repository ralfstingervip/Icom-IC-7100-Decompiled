/* void speech_compressor(float *in, float *out)       4 samples at 48 kHz, A4 = in, B4 = out
   0x11801DEC-0x11801E94: C above is right here: floor (A11, 0x1182D9C4) = table 0x11822848[level 0..10],
   0.015 for level 0 down to 0.000532 for level 10. */
float *ring = (float *)0x11819E38;          /* last 64 samples, 1.33 ms */

/* 0x11801ED8-0x11801EE8: SPLOOPD ii = 1, ILC = 12, so 12 + 4 = 16 passes of 2 * 8 bytes
   (B6 = even, A3 = odd doublewords). Wrong above: only the first pass is shown. */
if (*(int8_t *)0x1182D9D4) {
    *(int8_t *)0x1182D9D4 = 0;
    for (i = 0; i < 64; i++)
        ring[i] = 0.0f;
}

/* 0x11801F04-0x11801F80: two nested loops. Inner loop SPLOOPD ii = 2, ILC = 61, so 61 + 2 = 63 passes;
   SPMASKR at 0x11801F64 starts it again with 63 from RILC for the next sample (A1 = 3, 2, 1, 0).
   Registers: B5 = &ring[n], B6 = in, A4 = peak, A5 = scan pointer from 0x11819E3C = &ring[1], B8 = peaks.
   Wrong above: the search is reduced to one compare and is missing for samples 1..3; the order of
   the ring write and the peak is mixed up.
   ring[0] is not searched (63 passes from ring[1]); it counts only while it is the newest sample. The compare
   is signed, so only positive peaks count; the 12 kHz signal is symmetrical. */
uint32_t n = *(uint32_t *)0x1182D9D0;       /* 0, 4, .. 60 */
float peaks[4];
for (k = 0; k < 4; k++) {
    float peak = in[k];
    ring[n + k] = in[k];
    for (i = 1; i < 64; i++)
        if (peak < ring[i])
            peak = ring[i];
    peaks[k] = peak;
}
*(float *)0x1182D9CC = peaks[3];
*(uint32_t *)0x1182D9D0 = (n + 4) & 63;

/* 0x11801FB0-0x11802028: C above is right here (2 passes with 2 samples each). Clean form: */
float g;
for (k = 0; k < 4; k++) {
    if (peaks[k] < floor_level)             /* A11 */
        peaks[k] = floor_level;
    g = 0.015f / peaks[k];
    out[k] = in[k] * g * 47.66f;
}
*(float *)0x1182D8A4 = g;                   /* gain of the last sample */

/* 0x11802028-0x11802078: C above is right here */
int m = (int)(log10f(peaks[0] / floor_level) * 200.0f);
*(uint8_t *)0x1181608A = m < 0 ? 0 : (m > 255 ? 255 : m);
