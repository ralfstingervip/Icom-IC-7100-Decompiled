/* 0x1180B864-0x1180B8B4: wideband power of 8 input samples. SPLOOPD ii = 4, ILC = 3, so 4 passes with two
   samples each; body 16 cycles, constants are set in the first pass only.
   Registers: A6 = in, A7/B6 = the two sums, A5 = 0.5.
   Wrong above: only the first two samples are added. */
float sum_odd = 0.0f, sum_even = 0.0f;
for (i = 0; i < 4; i++) {
    sum_even += in[2 * i]     * in[2 * i]     * 0.5f;
    sum_odd  += in[2 * i + 1] * in[2 * i + 1] * 0.5f;
}
float power = sum_odd + sum_even;            /* fVar5 above */

/* 0x1180B8B8-0x1180BB00: C above is right here. In short, m = dword_1182D540:
   level = prev + (power - prev) * (power > prev ? table_118160B0[m] : table_118160C0[m]);
   flt_1182D55C = table_118160B8[m] * level;      0 when the AGC is off or the wait counter runs
   Start values: B0 and C0 = {0.999999, 0.01}, B8 = {0.0, 0.9999999}. The integrator uses level - 0.008
   (the value before the B8 factor). */

/* 0x1180BB04-0x1180BB64: DAC ramp. SPLOOPD ii = 4, ILC = 7, so 8 passes.
   Registers: A5 = y, A6 = step, A7 = out, A8 = 0x4EFD70A4. A pass stores the value before the step.
   Wrong above: only one output sample and one step are shown. */
float y    = flt_1182D56C;
float step = (flt_1182D570 - y) * 0.125f;    /* flt_1182D570 = 0.32 - 1.94 * x */
for (i = 0; i < 8; i++) {
    out[i] = (int32_t)(y * 2.1260088e9f);    /* 0.99 * 2^31; truncation */
    y += step;
}
flt_1182D56C = y;                            /* now flt_1182D570, apart from rounding */

/* 0x1180BB68-0x1180BBA8: C above is right here (the first store to 0x1182D534 is only a Ghidra artefact):
   flt_1182D534 = flt_1182D538 * expf(-14.0 * x); flt_1182D530 = 1.0 / flt_1182D534; */
