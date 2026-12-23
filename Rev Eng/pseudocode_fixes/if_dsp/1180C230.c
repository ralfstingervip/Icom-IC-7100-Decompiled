/* 0x1180C230-0x1180C330: C above is right here: copies five tables of 4 floats to the stack and selects the path. */

/* 0x1180C334-0x1180C418: C above is right here, no old-value problem. The listed pair 0x1180C3E8 / 0x1180C3EC is
   "if (!A0) A6 = A30 + A6; if (A0) A6 = B8 + A6": only one of them runs, both read the same old A6.
   The pairs at 0x1180C380 / 0x1180C384, 0x1180C3A4 / 0x1180C3A8 and 0x1180C40C / 0x1180C410 work the same way.
   Clean form: level detector over 4 samples, power of two successive samples (12 kHz IF at
   48 kHz: 90 degrees apart, so the sum is the squared amplitude). */
static const float up[4]   = { 1.0f, 0.02f, 0.5f, 0.5f };   /* 0x11822D68, power above level */
static const float down[4] = { 1.0f, 0.02f, 0.1f, 0.1f };   /* 0x11822DA8, power below or equal */
int k = dword_1182D540 + ((flags & 0xA0) ? 2 : 0);          /* flags = *(uint32_t *)0x11816000, bits 5 and 7 */
float level = flt_1182D584, last = flt_1182D594;            /* last = x[3]^2 of the previous call */
for (i = 0; i < 4; i++) {
    float sq = x[i] * x[i];
    float p  = last + sq;
    level += (p > level ? up[k] : down[k]) * (p - level);
    last = sq;
}
flt_1182D594 = last;
flt_1182D584 = level;

/* 0x1180C41C-0x1180C6D4: C above is right here (thresholds, attack, hang, release, S-meter, gain).
   All late results are waited for. The line "_DAT_1182d57c = _DAT_1182d580" has no store of its own: both hold the
   same value there. Table 0x11822D28 = threshold (0.14), 0x11822DD8 = attack limit { 2, 1, 5, 5 },
   0x11822E18 = attack factor { 0.004, 0.0003, 0.005, 0.005 }. Result:
   g = powf(10.0f, -30.0f * max(control, floor)); return g * g * flt_1182D514; */
