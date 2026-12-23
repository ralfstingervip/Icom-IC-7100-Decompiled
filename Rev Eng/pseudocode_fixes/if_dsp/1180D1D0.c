/* float nr_anf_process(float x). mode = byte_1182D74A: 0 off, 1 one filter, 2 two filters in series.
   Not normalised: the step is a constant, there is no division by the signal power.
   mix = 0x1182D764, step = 0x1182D768, leak = 0x1182D770, len = 0x1182D774. */

/* 0x1180D1D0-0x1180D20C: C above is right here */
if (mode == 0)
    return x;
if (mode != 1) {
    if (*(uint32_t *)0x11816000 & 0x40)                 /* manual notch on */
        return x;

    /* ---- mode 2, first filter: auto notch, 23 taps, delay 32 ---- */

    /* 0x1180D210-0x1180D234: C above is right here */
    float *ring1 = (float *)0x11818360;                 /* 32 */
    float d = ring1[idx1];                              /* idx1 = 0x1182D780 */
    ring1[idx1] = x;
    flt_1182D75C = x;
    idx1 = (idx1 + 1) & 31;

    /* 0x1180D238-0x1180D268: shift of the history. SPLOOPD ii = 1, ILC = 18, so 18 + 4 = 22 passes. A4 = read, B5 = write.
       Wrong above: only one word is moved, and the new sample goes to word 1 instead of word 22. */
    float *h1 = (float *)0x118182E0, *w1 = (float *)0x11818220;
    for (i = 0; i < 22; i++)
        h1[i] = h1[i + 1];
    h1[22] = d;

    /* 0x1180D288-0x1180D2AC: prediction. SPLOOPD ii = 4, ILC = 22, so 22 + 1 = 23 passes. A6 = history, B4 = weights,
       A5 = sum. Wrong above: only the first tap is shown. */
    float y1 = 0.0f;
    for (i = 0; i < 23; i++)
        y1 += w1[i] * h1[i];
    flt_1182D760 = y1;

    /* 0x1180D2B0-0x1180D2E4: C above is right here */
    float e1 = x - y1;
    flt_1182D754 = e1;
    float g1 = (float)((double)e1 * 0.05);
    flt_1182D758 = g1;

    /* 0x1180D2EE-0x1180D3B4: weight update. SPLOOPD ii = 6, ILC = 22, so 23 passes; body 41 cycles.
       Registers: A3 / A20 = weights read / write, B6 = history, B18 = g1 (loaded again in each pass),
       A9:A8 = 0.999995 (double), limits B5 / A4 = +-0.999995f. B21:B20 = -0.999995 (IDA prints B4 for B20 at
       0x1180D396, high register set). Wrong above: only the first weight is updated. */
    for (i = 0; i < 23; i++) {
        float w = (float)((double)w1[i] * 0.999995 + (double)(g1 * h1[i]));
        if (w > 0.999995f)  w = 0.999995f;
        if (w < -0.999995f) w = -0.999995f;
        w1[i] = w;
    }

    /* ---- mode 2, second filter: noise reduction, 23 taps, delay 8 ---- */

    /* 0x1180D3B8-0x1180D3E0: C above is right here */
    float *ring2 = (float *)0x11818340;                 /* 8 */
    d = ring2[idx2];                                    /* idx2 = 0x1182D77C */
    ring2[idx2] = e1;
    flt_1182D75C = e1;
    idx2 = (idx2 + 1) & 7;

    /* 0x1180D3E4-0x1180D410: shift, SPLOOPD ii = 1, ILC = 18, so 22 passes. Wrong above: as in the first filter. */
    float *h2 = (float *)0x11818280, *w2 = (float *)0x118181C0;
    for (i = 0; i < 22; i++)
        h2[i] = h2[i + 1];
    h2[22] = d;

    /* 0x1180D42C-0x1180D450: prediction, SPLOOPD ii = 4, ILC = 22, so 23 passes. Wrong above: only the first tap. */
    float y2 = 0.0f;
    for (i = 0; i < 23; i++)
        y2 += w2[i] * h2[i];
    flt_1182D760 = y2;

    /* 0x1180D454-0x1180D474: C above is right here */
    float e2 = e1 - y2;
    flt_1182D754 = e2;
    float g2 = e2 * step;
    flt_1182D758 = g2;

    /* 0x1180D484-0x1180D544: weight update, SPLOOPD ii = 6, ILC = 22, so 23 passes; same code, other constants. The
       constants are made from those of the first filter by subtracting 94 (B4) from the upper words:
       0x3FEFFFF5 - 94 = 0x3FEFFF97. The value 1.31722e-43 in the C above is this 94, left in B4; it never reaches
       a weight. Wrong above: only the first weight is updated. */
    for (i = 0; i < 23; i++) {
        float w = (float)((double)w2[i] * 0.99995 + (double)(g2 * h2[i]));
        if (w > 0.99995f)  w = 0.99995f;
        if (w < -0.99995f) w = -0.99995f;
        w2[i] = w;
    }

    /* 0x1180D548-0x1180D560: C above is right here */
    return y2 + mix * e2;
}

/* ---- mode 1: one filter, 32 taps, delay len (8 or 32) ---- */

/* 0x1180D564-0x1180D588: C above is right here */
float *ring = (float *)0x11818140;                      /* 32 */
float d = ring[idx];                                    /* idx = 0x1182D778 */
ring[idx] = x;
flt_1182D75C = x;
idx = (idx + 1) % len;                                  /* remu, 0x11815960 */

/* 0x1180D58C-0x1180D5B2: shift of the history. SPLOOPD ii = 1, ILC = 27, so 27 + 4 = 31 passes. A4 = read, B5 = write.
   Wrong above: only one word is moved, and the new sample goes to word 1 instead of word 31. */
float *h = (float *)0x118180C0, *w = (float *)0x11818040;
for (i = 0; i < 31; i++)
    h[i] = h[i + 1];
h[31] = d;

/* 0x1180D5D0-0x1180D65C: prediction. SPLOOPD ii = 4, ILC = 7, so 7 + 1 = 8 passes with 4 taps each; body 11 cycles.
   Registers: A8 / A3 = history (even / odd pairs), B8 / B9 = weights. Two loads in successive cycles use the same
   registers A5:A4 and B5:B4: the products at 0x1180D600 / 0x1180D604 use the first pair, those at 0x1180D60C / 0x1180D610 the
   second. B6 and A6 are used twice: the add in cycle 9 still reads the sum of the pass before (the new product
   arrives in cycle 10), the add in cycle 10 reads the new product.
   Sums: B6 = taps 4i, A6 = 4i+1, B7 = 4i+2, A7 = 4i+3.
   Wrong above: only the first pass is shown, with taps 2 and 3 counted twice. */
float s0 = 0, s1 = 0, s2 = 0, s3 = 0;
for (i = 0; i < 32; i += 4) {
    s0 += w[i]     * h[i];
    s1 += w[i + 1] * h[i + 1];
    s2 += w[i + 2] * h[i + 2];
    s3 += w[i + 3] * h[i + 3];
}
float y = ((s1 + s0) + s3) + s2;
flt_1182D760 = y;

/* 0x1180D660-0x1180D680: C above is right here */
float e = x - y;
flt_1182D754 = e;
float g = e * step;
flt_1182D758 = g;

/* 0x1180D690-0x1180D748: update of weights 0-17, SPLOOPD ii = 5, ILC = 8, so 8 + 1 = 9 passes with 2 weights each.
   0x1180D760-0x1180D80C: the same code for weights 18-31, ILC = 6, so 7 passes. Body 26 cycles.
   Registers: A5 = weights read, B7 / A8 = write (even / odd), B5 = history, A21:A20 = weights, B21:B20 = history,
   B17 = leak, B6 = g. B6 is loaded in each pass (0x1180D6C4, 0x1180D78C), but the first pass multiplies before the load
   arrives (0x1180D6D0, 0x1180D798): the old B6 is the same g, so there is no difference.
   A18 and B20 also carry second values (sign mask, leak); each read gets the right one. IDA prints B2 for B18 at
   0x1180D702, 0x1180D70C, 0x1180D7CA and 0x1180D7D4 (high register set).
   Wrong above: each loop shows only its first pass; the values -0.0 are the sign mask, not weights.
   Leakage and limit are the same variable: 0.99995 (noise reduction) or 0.999995 (notch). */
for (i = 0; i < 32; i++) {
    float v = g * h[i] + leak * w[i];
    if (v > leak)  v = leak;
    if (v < -leak) v = -leak;
    w[i] = v;
}

/* 0x1180D810-0x1180D836: C above is right here */
if (dword_1182D74C != 0)
    return y + mix * e;                                 /* noise reduction */
return e;                                               /* notch: prediction error */
