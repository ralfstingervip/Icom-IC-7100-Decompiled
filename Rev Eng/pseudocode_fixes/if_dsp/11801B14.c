/* Common to the four copy loops: src = 0x1181CCB0 + 128 * (cmd22 & 15), dst = *(float **)0x11819E28,
   32 floats = 8 biquads of c[0..3]; cmd22 = word at 0x11816010. The loop pairs differ only in speed: the
   plain loop is used if (src - dst < 0x80 && dst - src < 0xFC), i.e. if the areas could overlap. */

/* 0x11801BF8-0x11801C10 (overlap case) and 0x11801C20-0x11801C40 (SPLOOPD ii = 3, ILC = 6, so 8 passes
   of 16 bytes): plain copy, byte 2 of cmd22 = 0.
   Wrong above: in the first loop the second 8 bytes of every pass are copied only once, after the loop (they
   sit in the delay slots of BDEC and belong to every pass); in the second loop only one pass is shown. */
if (((cmd22 >> 16) & 0xFF) == 0) {
    phase[0] = -0.04829f;           /* 0x11819D30 */
    phase[1] = -0.0353686f;
    phase[2] =  0.04829f;
    phase[3] =  0.0353686f;
    for (i = 0; i < 32; i++)
        dst[i] = src[i];
}

/* 0x11801CD0-0x11801D00 (overlap case, 8 passes) and 0x11801D0C-0x11801D54 (SPLOOPD ii = 3, ILC = 6, so
   8 passes of 16 bytes): copy with the sign of every odd coefficient inverted. XOR 0x80000000 acts on the
   high word of each 8-byte pair, which is the second float.
   Old value: 0x11801CF4 reads A4 = 0 (from 0x11801CF2), not the word loaded at 0x11801CE8; so the mask is
   0x80000000, and the store at 0x11801D00 writes the loaded A4 unchanged.
   Wrong above: same faults as in the plain copy. */
else {
    phase[0] = -0.04829f;
    phase[1] =  0.0353686f;
    phase[2] =  0.04829f;
    phase[3] = -0.0353686f;
    for (i = 0; i < 32; i += 2) {
        dst[i]     =  src[i];
        dst[i + 1] = -src[i + 1];   /* c[1] and c[3]: the z^-1 terms */
    }
}

/* 0x11801D58-0x11801DB0: load the filter, then clear its state. SPLOOP ii = 1, ILC = n, so n passes of
   8 bytes. Wrong above: only one pass is shown. */
desc.coef  = dst;
desc.gain  = gain;                  /* ((float *)0x11822368)[cmd22 & 15], also stored at 0x11819E2C */
desc.count = *(int16_t *)0x11819E30;
filter_load_iir(f, &desc);          /* f = 0x11819D08 */
if (f->n > 0)
    for (i = 0; i < f->n; i++) {    /* f->state = *(float **)0x11819D2C */
        f->state[2 * i]     = 0.0f;
        f->state[2 * i + 1] = 0.0f;
    }
return;
