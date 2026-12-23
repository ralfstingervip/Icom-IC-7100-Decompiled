/* 0x1180BBB0-0x1180BC64: C above is right here: threshold and averaging pair when level or time byte change.
   thr (0x1182D730) = (255 - level) * 0.0156863 + 2; a = ((float *)0x11817C40)[time]; pair 0x11817C38 = { 1 - a, a }. */

/* 0x1180BC68-0x1180BCB8: depth factor. The fetch packet 0x1180BC80 is protected, so the store 0x1180BC84 gets the new
   table value, not the old B5. Wrong above: the store to 0x1182D734 is missing. */
if (n != dword_1182D740) {                              /* n = bits 16-19 of 0x11816018 */
    depth = ((float *)0x118229C8)[n];                   /* 0.562, 0.278, 0.138, .. 0.00202, 0 */
    flt_1182D734 = depth;
}
/* then: old values saved, average = 0, "changed" flag 0x1182D748 = 0. If the on/off state (flag 14) changes: average = 0. */

/* 0x1180BD10-0x1180BD6C: blocks overlap: 8 passes (BDEC, A0 = 7), pass of 26 cycles, nothing overlaps.
   Registers: B7 = in, B6 = out, A5 = average, A4 = thr, A9:A8 = { a, 1 - a }.
   0x1180BD72-0x1180BE08: no overlap: the first pass only loads in[0] (A1 = 1 suppresses the store and the update of the average),
   passes 2-8 finish in[0..6], the code from 0x1180BDC8 finishes in[7]. Registers: A5 = in, B8 = out,
   B6 = average, B4 = thr, B9 = pair; IDA prints B1:B0 for B17:B16 at 0x1180BDCC (high register set).
   Blocks 0x1180BD80, 0x1180BD98 and 0x1180BDC0 are the instructions suppressed in the first pass.
   Same result in both versions. Wrong above: only one sample is processed. */
for (i = 0; i < 8; i++) {
    float x = in[i], mag = fabsf(x);
    average = average * (1.0f - a) + mag * a;
    out[i]  = (mag > average * thr) ? depth * x : x;
}
flt_1182D744 = average;

/* 0x1180BE20-0x1180BE68 (part 0x1180BE56 included): blanker off (flag 14 = 0): the input is copied over the result.
   SPLOOPD ii = 6, ILC = 7, 7 + 1 = 8 passes if the blocks overlap (0x1180BE48); SPLOOPD ii = 1,
   ILC = 4, 4 + 4 = 8 passes if not (0x1180BE58).
   Wrong above: only one sample is copied. If in == out, in[] already holds the blanked samples here and the
   copy changes nothing. The function has no return value. */
if (!((flags >> 14) & 1))
    for (i = 0; i < 8; i++)
        out[i] = in[i];
return;
