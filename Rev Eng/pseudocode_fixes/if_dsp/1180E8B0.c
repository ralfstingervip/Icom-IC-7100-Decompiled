/* Arguments: A4 = frame, B4 = voice (one float at 12 kHz). The code from 0x1180EC40 on is the second part (1180EC40.c).
   buf = 0x11816860 (8 floats), flags0 = *(uint32_t *)0x11816000, flags1 = *(uint32_t *)0x11816004. */

/* 0x1180E8B0-0x1180EA14: C above is right here: constructors, level curve (powf(10, x), x = 0.02n - 2 up to 100, 0.01n - 1 up to 200, then 0),
   loading of the filters 0x11816810 and 0x11816838. */

/* 0x1180EA16-0x1180EA2C: SPLOOPD ii = 1, ILC = 0, so 4 passes of 8 bytes. A3 = buf, A5:A4 = 0.
   Wrong above: only the first pass is shown. */
for (i = 0; i < 8; i++)
    buf[i] = 0.0f;

if (!(flags0 & (1 << 22))) {                            /* receiver not active */
    if (flags1 & 0x10) {
        /* 0x1180EB34-0x1180EB50: SPLOOPD ii = 1, ILC = 0, so 4 passes of 8 bytes: silence.
           Wrong above: only the first pass is shown. */
        for (i = 0; i < 8; i++)
            buf[i] = 0.0f;
    } else if (((*(uint32_t *)0x11816010 >> 16) & 0xFF) == 0x0D) {
        /* 0x1180EA60-0x1180EACC: C above is right here: every sample goes twice through the filter */
        float *p = (float *)(frame + 0x284);
        for (i = 0; i < 4; i++) {
            buf[2 * i]     = 0.3285f * filter_process((void *)0x11816838, p[i]);
            buf[2 * i + 1] = 0.3285f * filter_process((void *)0x11816838, p[i]);
        }
    } else {
        /* 0x1180EAD0-0x1180EB30: C above is right here: the same sample 8 times */
        for (i = 0; i < 8; i++)
            buf[i] = 0.3285f * filter_process((void *)0x11816810, *(float *)(frame + 0x280));
    }
} else if (flags1 & 0x10) {
    /* 0x1180EB54-0x1180EB68 and 0x1180EC40-0x1180ECA8: C above is right here: IF output */
    float *p = (float *)(frame + 0x2F0);
    for (i = 0; i < 4; i++) {
        buf[2 * i]     = 0.04765f * filter_process((void *)0x11816838, p[i]);
        buf[2 * i + 1] = 0.04765f * filter_process((void *)0x11816838, p[i]);
    }
} else if (((*(uint32_t *)0x11816010 >> 8) & 0xFF) != 0x0D) {
    /* 0x1180EB80-0x1180EBF0: C above is right in effect; the two calls with bVar1 / bVar2 are the first call (0x1180EB88) and
       the call in the delay slots of the loop branch (0x1180EBE4), one per pass. The dropped block 0x1180EBEC
       is the exit of the loop (output pointer frame + 0x120). */
    float *p = (float *)(frame + 0x300);
    for (i = 0; i < 8; i++)
        buf[i] = 0.3285f * (p[i] + filter_process((void *)0x11816810, voice));
} else {
    /* 0x1180EBF4-0x1180EC38: SPLOOPD ii = 1, ILC = 4, so 4 + 4 = 8 passes; body 10 cycles.
       Registers: A4 = input, B5 = buf, B6 = 0.67418 (0x3F2C970F). Wrong above: only the first pass is shown. */
    float *p = (float *)(frame + 0x300);
    for (i = 0; i < 8; i++)
        buf[i] = 0.67418f * p[i];
}

/* 0x1180ECB4-0x1180ED4E: volume, limiter, conversion. SPLOOPD ii = 3, ILC = 6, so 8 passes. Details in 1180EC40.c.
   Wrong above: only the first pass is shown. */
int32_t *out = (int32_t *)(frame + 0x120);
for (i = 0; i < 8; i++) {
    float y = flt_1182D618 * buf[i];
    if (y > 0.999999f)
        y = 0.999999f;
    if (y < -0.999999f)
        y = -0.999999f;
    buf[i] = y;
    out[i] = (int32_t)(y * 2126008832.0f);
}
return;
