/* 0x11809BB4-0x11809BE0: clear the state of the TX input filter 0x11819550 after its reload.
   SPLOOP ii = 1, ILC = n, 8 zero bytes per pass. Wrong above: only the first 8 bytes are cleared. */
static void clear_iir_state(iir_t *f)        /* int16 n at +0, float *state at +0x24 */
{
    for (i = 0; i < f->n; i++) {             /* n <= 0: nothing */
        f->state[2 * i]     = 0.0f;
        f->state[2 * i + 1] = 0.0f;
    }
}
clear_iir_state((iir_t *)0x11819550);

/* 0x11809D58-0x11809E74: input of mode 0x0D. C above is right here: both listed old-value reads are only
   apparent. The load at 0x11809D64 runs when bit 1 of 0x11816000 is set (mute) and the ADD at 0x11809D78 when it is clear;
   INTSP at 0x11809E14 is a delay slot of the loop branch and never falls into 0x11809E1C.
   Simple form (filter 0x11819690, decimation by 2, input is zero when bit 1 of 0x11816000 is set): */
float *tmp = (float *)0x118196C0;
for (i = 0; i < 4; i++) {
    float a = mute ? 0.0f : (float)frame[2 * i]     * 4.656613e-10f;    /* 2^-31 */
    float b = mute ? 0.0f : (float)frame[2 * i + 1] * 4.656613e-10f;
    tmp[i] = filter_process(f, a);
    if (!mute)
        tmp[i] *= 6.4f * flt_1182D964;
    filter_process(f, b);                    /* output not used */
    ((float *)frame)[0xA1 + i] = tmp[i] * flt_1182D8A8;
}

/* 0x11809E78-0x11809EC8: clear the level ring once. SPLOOPW ii = 2, B0 = loop condition, 8 passes of
   16 bytes. Dropped block 0x11809EB6 is the middle of this loop (it ends the loop and stores 8 bytes).
   Wrong above: only 16 bytes are cleared. */
float *ring = (float *)0x118194D0;           /* 32 floats */
if (byte_1182D924) {
    for (i = 0; i < 32; i++)
        ring[i] = 0.0f;
    byte_1182D924 = 0;
}

/* 0x11809ECC-0x11809F90: magnitudes of the 4 samples into the ring. SPLOOPD ii = 4, ILC = 1, so 2 passes
   with two samples each. Registers: A17 = tmp, B5/A4/B16 = index, A3/B4 = ring.
   Wrong above: only the first two samples are stored. */
int k = dword_1182D920;
for (i = 0; i < 4; i++) {
    float v = tmp[i] * 0.06965944f * 0.91068536f;
    ring[k] = v > 0.0f ? v : -v;
    k = (k + 1) & 31;
}
dword_1182D920 = k;

/* 0x11809F94-0x11809FE4: peak of the ring. SPLOOPW ii = 4, 32 passes; A4 = maximum, B5 = counter.
   Wrong above: only ring[0] is examined. */
float peak = 0.0f;
for (i = 0; i < 32; i++)
    if (ring[i] > peak)
        peak = ring[i];
flt_1182D914 = peak;
flt_1182D91C = 0.00976f;

/* 0x11809FE8-0x1180A074: C above is right here (status bit 3 of 0x11816078). Simple form: */
if (!(status & 8)) {
    flt_1182D918 = 0.0122f;                  /* 0x3C47E282 */
    if (peak > 0.0122f)
        status |= 8;
} else if (peak >= flt_1182D918) {
    status |= 8;
} else {
    flt_1182D918 *= 0.999f;                  /* threshold falls while the level is low */
    if (peak > flt_1182D918)
        status |= 8;
    else if (peak < 0.00976f)
        status &= ~8;
}

/* 0x1180A34C-0x1180A5B4: transmit start (byte_1182D955 set): clear the state of twelve filters. Twelve
   copies of the SPLOOP at 0x11809BD6 (ii = 1, ILC = n), at 0x1180A37A, 0x1180A3AE, 0x1180A3E2, 0x1180A412,
   0x1180A446, 0x1180A476, 0x1180A4AA, 0x1180A4DA, 0x1180A50E, 0x1180A542, 0x1180A572, 0x1180A5A6.
   Wrong above: each one clears only the first 8 bytes. */
static iir_t *const list[12] = {
    0x11819578, 0x11819618, 0x118195A0, 0x118195C8, 0x118195F0, 0x11819640,
    0x11819690, 0x11819D08, 0x11819768, 0x11819790, 0x118197B8, 0x118197E0 };
for (j = 0; j < 12; j++)                     /* 0x11819550 and 0x11819668 are not in the list */
    clear_iir_state(list[j]);
flt_1182D958 = 0.0f;                         /* fade-in starts at 0 */

/* 0x1180A6EC-0x1180A764: C above is right here. The load at 0x1180A700 is the last delay slot of the
   branch to 0x1180A76C (its value, the fade-in factor, is used at 0x1180A7A0); 0x1180A704 is another path. */

/* 0x1180A880-0x1180A958: ALC. C above is right here. The listed reads are not old values: the branch at
   0x1180A8AA leaves before 0x1180A8C4, and the two SUBSP at 0x1180A930 and 0x1180A934 have opposite
   conditions. Simple form, a = |x|: */
env -= (env - a) * (env < a ? 0.2f : 0.0003f);
float over = env * gain - 0.03394f;
gain -= gain * over * (over > 0.0f ? 0.3f : 0.015f);
if (gain < 0.03394f) gain = 0.03394f;
if (gain > 1.0f)     gain = 1.0f;

/* 0x1180AA10-0x1180AA70: clear both limiter rings once. Two SPLOOPD, ii = 1, ILC = 28, so 32 passes of
   16 bytes each. Wrong above: only 16 bytes per ring are cleared. */
float *mag = (float *)0x118190C8;            /* 128 floats, |x| */
float *sq  = (float *)0x118192C8;            /* 128 floats, x*x/128 */
if (byte_1182D8E4) {
    for (i = 0; i < 128; i++) mag[i] = 0.0f;
    for (i = 0; i < 128; i++) sq[i]  = 0.0f;
    byte_1182D8E4 = 0;
}

/* 0x1180AA74-0x1180AAD4: peak of the last 128 samples. SPLOOPD ii = 2, ILC = 126, so 128 passes;
   A4 = maximum. Wrong above: only mag[0] is examined. */
mag[dword_1182D8E0] = fabsf(x);
dword_1182D8E0 = (dword_1182D8E0 + 1) & 127;
float pk = 0.0f;
for (i = 0; i < 128; i++)
    if (mag[i] > pk)
        pk = mag[i];

/* 0x1180AAD8-0x1180ABAC: C above is right here: running sum of sq[], pk = max(pk, 1.4142137 * rms) except
   in mode 0x10, then x *= 0.0075 / pk when pk > 0.0075. */

/* 0x1180ADA8-0x1180ADC8: C above is right here: the two MPYSP have opposite conditions (CTCSS level
   0.0011074 in mode 0x0B, else 0.000791). */

/* 0x1180AE54-0x1180AEA4: transmitter off (bit 23 of 0x11816000 clear). Two SPLOOPD, ii = 1, ILC = 0, so
   4 passes each (8 bytes and 4 bytes per pass). Wrong above: only the first pass of each is shown. */
byte_1182D955 = 1;
for (i = 0; i < 8; i++)
    out[i] = 0.0f;                           /* third argument, transmit IF */
frame[0xA0] = 0;
for (i = 0; i < 4; i++)
    frame[0xA1 + i] = 0;                     /* frame + 0x284 */
