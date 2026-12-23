/* float rx_chain(int32_t *rx)      returns the last 12 kHz audio sample (0 when off); one frame: 8 IF samples at 96 kHz in rx[0..7]
   Parts not listed here: C above is right. Stack buffers (S = stack pointer): x = S+0x28 (8 floats),
   y = S+0x68 (8), b = S+0x58 (4), c = S+0x48 (4 or 8), d = S+0x88 (4), z = S+8 (4), zr = S+0x18 (4).
   IDA shows wrong constants for some 16-bit "ADDAW B15" (3 instead of 10 words and so on).
   Bits of flags = *(uint32_t *)0x11816000, test = *(uint32_t *)0x11816004. */

/* 0x1180DBCA-0x1180DBD4: SPLOOP ii = 1, ILC = n, exactly n passes of 8 bytes.
   Clears the channel filter state (object 0x11816F10: +0 count, +0x24 state) when reception starts.
   Wrong above: only the first word is shown. */
int n = *(int16_t *)0x11816F10;
float *state = *(float **)0x11816F34;
for (i = 0; i < n; i++) {                   /* skipped for n <= 0 */
    state[2 * i]     = 0.0f;
    state[2 * i + 1] = 0.0f;
}

/* 0x1180DBE4-0x1180DC1A: SPLOOPD ii = 1, ILC = 4, so 4 + 4 = 8 passes.
   Registers: A5 = rx, A6 = 2^-31, B5 = s. Wrong above: only the first sample is shown. */
float *s = (float *)0x118183F0;
for (i = 0; i < 8; i++)
    s[i] = (float)rx[i] * 4.656613e-10f;    /* 0x30000000 = 2^-31 */

/* 0x1180DC20-0x1180DD28: start mute and fade-in. ramp = 0x1182D788, x = output.
   Case 1 (0x1180DD20) and case 2 (0x1180DCFA): SPLOOPD ii = 1, ILC = 0, so 4 passes of 8 bytes.
   Case 3 (0x1180DC70-0x1180DCD8): SPLOOPD ii = 9, ILC = 7, so 7 + 1 = 8 passes, body 18 cycles.
   Registers: A17 = ramp, A7 = 1.0, A6 = 0, A16 = &s[i], B5 / B4 = &x[i + 1].
   Wrong above: one pass only, always with s[0], and x is cleared or written once at the end. */
float ramp = *(float *)0x1182D788;
if (test & 1) {                             /* 1: input off */
    ramp = -1.0f;
    for (i = 0; i < 8; i++) x[i] = 0.0f;
} else if (*(int16_t *)0x1182D50A > 0 && ramp >= 0.0f) {    /* 2: 4 ms blanking pulse */
    ramp = 0.0f;
    for (i = 0; i < 8; i++) x[i] = 0.0f;
} else {                                    /* 3 */
    for (i = 0; i < 8; i++) {
        ramp += 0.0010416667f;              /* 1/960: 0 to 1 in 10 ms at 96 kHz */
        if (ramp > 1.0f) ramp = 1.0f;
        x[i] = (ramp > 0.0f) ? ramp * s[i] : 0.0f;
    }
}
*(float *)0x1182D788 = ramp;

if (((*(uint32_t *)0x11816010 >> 8) & 0xFF) == 0x0F) {
    /* ---- mode 0x0F: bypass ---- */
    /* 0x1180E030-0x1180E094: SPLOOPD ii = 2, ILC = 2, so 2 + 2 = 4 passes with 2 samples each.
       Registers: A16 = x, A8 = c, A9 = 0.281838, B5 / B4 = rx + 0x50 / 0x51.
       Wrong above: only 2 of 8 samples are shown. */
    for (i = 0; i < 8; i++) {
        c[i] = x[i] * 0.281838f;            /* 0x3E904D12, -11 dB */
        rx[0x50 + i] = 0x4FD566DC;          /* AGC DAC, integer: 0.63 * 0.99 * 2^31 */
    }
    /* 0x1180E0AE-0x1180E0B4: SPLOOPD ii = 1, ILC = 0, so 4 passes */
    for (i = 0; i < 4; i++)
        ((float *)rx)[0xBC + i] = 0.0f;
    /* 0x1180E0B8-0x1180E1A4: C above is right here, except: the result of sub_1180B664(0x11818438, c[i])
       is stored as float in rx[0xC0 + i] (not the address), and c[] is read in both loops as c[0..7].
       "in" for the part below is the last result of sub_1180082C(0x11818410, c[i]). */
} else {
    /* ---- normal modes ---- */
    /* 0x1180DD44-0x1180DE74: C above is right here. Result of the noise blanker settings (new command only):
       threshold thr = 0x1182D730 = (255 - b0) / 63.75 + 2;   a = table 0x11817C40[b1];
       0x11817C38 = { 1 - a, a };   depth = 0x1182D734 = table 0x118229C8[b2 & 15];
       env = 0x1182D744 becomes 0 after a new command or when flag 14 changes. */
    sub_1180B804(x, &rx[0x50]);             /* analog AGC */

    /* 0x1180DE8A-0x1180DEF4: noise blanker, inline copy of noise_blanker. SPLOOPD ii = 8, ILC = 7, so
       7 + 1 = 8 passes; body 26 cycles.
       Listed reads: 0x1180DEB8 copies the OLD A6 = x (the product at 0x1180DEB0 arrives two cycles later),
       0x1180DEBC copies the OLD A5 = |x|. So A3 = x, A4 = |x|, while A6 / A5 become the two products.
       Wrong above: the compare uses the wrong values, the sign of x is lost, one sample only. */
    float a1 = ((float *)0x11817C38)[0];    /* 1 - a */
    float a  = ((float *)0x11817C38)[1];
    for (i = 0; i < 8; i++) {
        float m = fabsf(x[i]);
        env  = m * a + env * a1;
        y[i] = (thr * env < m) ? depth * x[i] : x[i];
    }
    *(float *)0x1182D744 = env;             /* runs also when the blanker is off */

    /* 0x1180DF0C-0x1180DF28: SPLOOPD ii = 2, ILC = 2, so 4 passes of 8 bytes */
    if (!(flags & (1 << 14)))
        for (i = 0; i < 8; i++)
            y[i] = x[i];

    sub_1180BE6C(y, b);                     /* decimate to 48 kHz: 4 samples */
    sub_1180C040(b, c);                     /* manual notch */
    sub_1180C0F8(c, d);                     /* channel filter */
    sub_1180C6D8(d, z);                     /* digital AGC */

    /* 0x1180DF80-0x1180DFB4: ordinary loop, 4 passes, no overlap (the reported place 0x1180DF90 is harmless).
       Wrong above: for ramp > 1 the C stores before it loads. ramp never exceeds 1.0. */
    for (i = 0; i < 4; i++) {
        if (ramp > 1.0f)       zr[i] = z[i];
        else if (ramp >= 0.0f) zr[i] = ramp * z[i];
        else                   zr[i] = 0.0f;
    }
    /* 0x1180DFC6-0x1180DFD4: SPLOOPD ii = 1, ILC = 0, so 4 passes. Without ramp. */
    for (i = 0; i < 4; i++)
        ((float *)rx)[0xBC + i] = z[i];

    if (test & 2)
        sub_1180CAB4(zr);                   /* CW tuning error */
    in = demod(rx, zr);                     /* pointer in 0x1182D784; returns one 12 kHz sample, A11 */
    ((float *)rx)[0xBB] = in * 3.0f;
}
/* 0x1180E1A8-0x1180E1D8: C above is right here. After the bypass with audio already written: return 0. */

/* ======== mode byte 0x1182D74A: 0 = off, 1 = one filter, 2 = notch + noise reduction ========
   Leaky LMS predictors with fixed step; weights are limited. "in" = demodulated sample. */

/* ---- mode 1, 0x1180E560-0x1180E840: 32 taps ---- */
float *w    = (float *)0x11818040;          /* 32 weights */
float *h    = (float *)0x118180C0;          /* 32 past samples, newest at the end */
float *ring = (float *)0x11818140;          /* delay line */
uint32_t p  = *(uint32_t *)0x1182D778;
float delayed = ring[p];
ring[p] = in;
*(float *)0x1182D75C = in;
*(uint32_t *)0x1182D778 = (p + 1) % *(uint32_t *)0x1182D774;    /* delay length */

/* 0x1180E5A0-0x1180E5B2: SPLOOPD ii = 1, ILC = 27, so 27 + 4 = 31 passes, then the new sample.
   Wrong above: only one move is shown and the new sample is stored too late. */
for (i = 0; i < 31; i++)
    h[i] = h[i + 1];
h[31] = delayed;

/* 0x1180E5D8-0x1180E658: SPLOOPD ii = 4, ILC = 7, so 7 + 1 = 8 passes with 4 taps each.
   Listed reads: 0x1180E604/08 use the pair loaded at 0x1180E5EC/F0 (taps 4i, 4i+1), 0x1180E60C/10 the
   pair from 0x1180E5F4/F8 (taps 4i+2, 4i+3). 0x1180E620/24 add the first products to B6 / A6 before
   the second products arrive in the same registers; 0x1180E62C/30 then read the second products.
   Registers of the sums: B6, A6, B7, A7. Wrong above: one pass, products and sums mixed. */
float s0 = 0, s1 = 0, s2 = 0, s3 = 0;
for (i = 0; i < 32; i += 4) {
    s0 += w[i]     * h[i];
    s1 += w[i + 1] * h[i + 1];
    s2 += w[i + 2] * h[i + 2];
    s3 += w[i + 3] * h[i + 3];
}
float pred = ((s0 + s1) + s3) + s2;         /* prediction, 0x1182D760 */
float err  = in - pred;                     /* 0x1182D754 */
float step = err * *(float *)0x1182D768;    /* 0x1182D758; 0.16, 0.25 or 0.35 */

/* 0x1180E690-0x1180E748 (taps 0..17) and 0x1180E760-0x1180E80C (taps 18..31): SPLOOPD ii = 5,
   ILC = 8 and 6, so 9 and 7 passes with 2 taps each; body 26 cycles, same code.
   Listed reads 0x1180E6D0, 0x1180E798: B6 is the value of an earlier load (in the first pass the register from
   0x1180E674); all are the same number, step, because 0x1182D758 does not change in the loop.
   0x1180E702, 0x1180E70C (and 0x1180E7CA, 0x1180E7D4) read B18 (IDA: B2), the new even weight.
   Registers: A8 / B7 = write pointers of odd / even weights. Wrong above: one pass each and the new
   odd weight is replaced by -0.0. */
float leak = *(float *)0x1182D770;          /* 0.99995 or 0.999995: leakage and limit at the same time */
for (i = 0; i < 32; i++) {
    float v = step * h[i] + leak * w[i];
    if (v > leak)  v = leak;
    if (v < -leak) v = -leak;
    w[i] = v;
}

/* 0x1180E810-0x1180E840: C above is right here */
if (*(int32_t *)0x1182D74C == 0)
    result = err;                           /* automatic notch */
else
    result = *(float *)0x1182D764 * err + pred;     /* noise reduction with a share of the rest */

/* ---- mode 2, 0x1180E1E8-0x1180E550: notch, then noise reduction, 23 taps each ----
   (flag 6, manual notch, on: result = in, nothing is updated) */
float *wn = (float *)0x11818220, *hn = (float *)0x118182E0, *rn = (float *)0x11818360;  /* notch */
float *wr = (float *)0x118181C0, *hr = (float *)0x11818280, *rr = (float *)0x11818340;  /* NR */

p = *(uint32_t *)0x1182D780;
delayed = rn[p];
rn[p] = in;
*(uint32_t *)0x1182D780 = (p + 1) & 31;     /* delay 32 */

/* 0x1180E234-0x1180E250: SPLOOPD ii = 1, ILC = 18, so 22 passes. Wrong above: one move only. */
for (i = 0; i < 22; i++)
    hn[i] = hn[i + 1];
hn[22] = delayed;

/* 0x1180E26C-0x1180E298: SPLOOPD ii = 4, ILC = 22, so 23 passes. A6 = hn, B4 = wn, A5 = sum.
   The packet has protected loads. Wrong above: one tap only. */
pred = 0.0f;
for (i = 0; i < 23; i++)
    pred += wn[i] * hn[i];
err = in - pred;                            /* 0x1182D754 and 0x1182D75C; notch output */
step = (float)((double)err * 0.05);         /* 0x1182D758 */

/* 0x1180E2D2-0x1180E398: SPLOOPD ii = 6, ILC = 22, so 23 passes; body 41 cycles. The SPMASK instructions only
   load constants. The history is loaded into B22 (0x1180E2E0, IDA: B6), the lower limit is B21:B20
   (0x1180E37A, IDA: B4). Leakage and compare in double, step product in single precision.
   Wrong above: one weight only. */
for (i = 0; i < 23; i++) {
    float v = (float)((double)(step * hn[i]) + (double)wn[i] * 0.999995);
    if ((double)v > 0.999995)  v = 0.999995f;
    if ((double)v < -0.999995) v = -0.999995f;
    wn[i] = v;
}

p = *(uint32_t *)0x1182D77C;
delayed = rr[p];
rr[p] = err;
*(float *)0x1182D75C = err;
*(uint32_t *)0x1182D77C = (p + 1) & 7;      /* delay 8 */

/* 0x1180E3D8-0x1180E3F4: as 0x1180E234, 22 passes */
for (i = 0; i < 22; i++)
    hr[i] = hr[i + 1];
hr[22] = delayed;

/* 0x1180E410-0x1180E440: as 0x1180E26C, 23 passes */
pred = 0.0f;
for (i = 0; i < 23; i++)
    pred += wr[i] * hr[i];
float err2 = err - pred;                    /* 0x1182D754 */
step = err2 * *(float *)0x1182D768;

/* 0x1180E468-0x1180E528: as 0x1180E2D2, 23 passes, with 0.99995 (high word made from the old
   constants in A7 and B21 minus 94; 0x1180E50A writes B20, IDA: B4) */
for (i = 0; i < 23; i++) {
    float v = (float)((double)(step * hr[i]) + (double)wr[i] * 0.99995);
    if ((double)v > 0.99995)  v = 0.99995f;
    if ((double)v < -0.99995) v = -0.99995f;
    wr[i] = v;
}
result = *(float *)0x1182D764 * err2 + pred;

/* ---- end, 0x1180E84C-0x1180E8AC ----  mode 0: result = in.
   C above is right here, but the return value of sub_1180D994 is missing: */
*(float *)0x1182D7A0 = result;
float out = sub_1180D994(0x11818460, result);       /* tone control */
*(float *)0x1182D7A0 = out;
return out;
