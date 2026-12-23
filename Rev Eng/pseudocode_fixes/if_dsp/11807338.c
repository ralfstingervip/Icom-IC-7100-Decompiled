/* void if_filter_design_fixed(void)       command word 0x21 at 0x1181600C
   Descriptor at 0x11817018: float *coef, float gain (0x1181701C), int16 n (0x11817020).
   Every section is 4 floats: c[0] = -a2, c[1] = -a1, c[2] = b2, c[3] = b1 (see 1180082C.c).
   Checked by computing the responses: all tested filters are stable, have a gain of 1.0 and a -6 dB
   width of about index * 50 Hz (57 to 540 Hz). */
uint32_t cmd  = *(uint32_t *)0x1181600C;
int idx   = cmd & 0x3F;
int shift = (int)(cmd << 8) >> 19;              /* bits 11-23, signed */
float sgn = (cmd & 0x200) ? -1.0f : 1.0f;       /* b9: sideband, mirrors the filter */
int  b10  = (cmd >> 10) & 1;                    /* shape: 0 = sharper */
float *coef = desc->coef;
float gain = desc->gain;                        /* used as they are if no branch below is taken */
int   n    = desc->n;

/* 0x118073EE-0x11807434: FM filter, idx >= 11. SPLOOPD ii = 6, ILC = 9, so 10 passes of 8 bytes.
   Registers: A3 = source, A6 = destination. Wrong above: only the first doubleword is copied. */
if (idx > 10) {
    int k = (idx < 24) ? 2 : (idx < 30) ? 1 : 0;        /* 0x1182D6F4 */
    *(float *)0x1182D6F8 = (idx < 30) ? 2.0f : 1.0f;    /* discriminator gain */
    const float *src = (float *)(0x118212A8 + k * 0x50);
    for (i = 0; i < 20; i++)
        coef[i] = src[i];
    n    = 5;
    gain = ((float *)0x11822F08)[k];
}

/* 0x11807480-0x118078D8: idx 1-10, shift <= 230, linear tables.
   Four loops with the same result, selected by overlap of coef with the tables and by the count:
     0x11807610-0x11807674  normal loop, 12 passes     0x118076B0-0x11807724  SPLOOPD ii = 5, ILC = 11, 12 passes
     0x118077E0-0x11807844  normal loop, 8 passes      0x11807864-0x118078CC  SPLOOPD ii = 5, ILC = 7, 8 passes
   Registers: B8 = tabA, A4 = tabB, B16 = tabC, B24 = coef, A16 = t, B6 = sgn, B4 = -sgn.
   Wrong above: the SPLOOPs show one pass only, and the values of the sections are mixed. */
if (idx < 11 && shift < 231) {
    float t = (float)(((shift - 10) & 0xFF) + 1.0);
    const float *tabA = (float *)((b10 ? 0x1181E110 : 0x1181ED70) + idx * 96);
    const float *tabB = (float *)((b10 ? 0x1181E530 : 0x1181F190) + idx * 96);
    const float *tabC = (float *)((b10 ? 0x1181E950 : 0x1181F5B0) + idx * 96);
    gain = ((float *)(b10 ? 0x11822818 : 0x11822938))[idx];
    n = (idx < 3 && !b10) ? 8 : 12;
    for (i = 0; i < n; i++) {
        coef[4*i + 0] = -(tabB[2*i + 1] + t * tabB[2*i]);
        coef[4*i + 1] = -sgn * (tabA[2*i + 1] + t * tabA[2*i]);
        coef[4*i + 2] = 1.0f;
        coef[4*i + 3] = sgn * (tabC[2*i + 1] + t * tabC[2*i]);
    }
}

/* 0x118078FC-0x11807B8C: idx 1-10, shift 231..350, linear tables. Same formula, 12 sections.
   Loops 0x11807A64-0x11807ACC (normal, coef overlaps a table) and 0x11807B00-0x11807B80 (SPLOOPD
   ii = 4, ILC = 11, 12 passes).
   0x11807B54 reads the OLD A3 = sum of tabC (0x11807B44); the sum of tabB (0x11807B48) arrives one cycle
   later and goes to coef[0]. Wrong above: one pass only, tabB used for coef[3]. */
if (idx < 11 && shift > 230 && shift < 351) {
    float t = 1.0f + (float)(((shift - 190) / 5) & 0xFF);
    const float *tabA = (float *)(0x1181FDF0 + idx * 96);
    const float *tabB = (float *)(0x11820210 + idx * 96);
    const float *tabC = (float *)(0x11820630 + idx * 96);
    gain = ((float *)0x11822998)[idx];
    n = 12;
    for (i = 0; i < 12; i++) {
        coef[4*i + 0] = -(tabB[2*i + 1] + t * tabB[2*i]);
        coef[4*i + 1] = -sgn * (tabA[2*i + 1] + t * tabA[2*i]);
        coef[4*i + 2] = 1.0f;
        coef[4*i + 3] = sgn * (tabC[2*i + 1] + t * tabC[2*i]);
    }
}

/* 0x11807BA4-0x11807E90: idx 1-10, shift >= 351. tabA and tabC are QUADRATIC (3 floats per section),
   tabB is linear. Loops 0x11807D24-0x11807DB0 (normal, overlap) and 0x11807DE4-0x11807E90 (SPLOOPD
   ii = 6, ILC = 11, 12 passes).
   The overlapping loads LDNDW [1],[2] and LDW [0] into the same register (0x11807D24/28, 0x11807D78/7C,
   0x11807DEC/0x11807E00) arrive one cycle apart, so 0x11807D30, 0x11807D84 and 0x11807E24 multiply [1]
   and the next instruction multiplies [0].
   Wrong above: element [0] is used for both products, which gives t^3 and t terms.
   Registers: A8/B19 = t, A9/B20 = t*t, B6 = sgn, B21 = -sgn, B8 = 1.0. */
if (idx < 11 && shift > 350) {
    float t = (float)((((shift - 202) / 5) & 0xFF) + 1.0);
    const float *tabA = (float *)(0x1181D4B0 + idx * 144);
    const float *tabB = (float *)(0x1181F9D0 + idx * 96);
    const float *tabC = (float *)(0x1181DAE0 + idx * 144);
    gain = ((float *)0x11822968)[idx];
    n = 12;
    for (i = 0; i < 12; i++) {
        coef[4*i + 0] = -(tabB[2*i + 1] + t * tabB[2*i]);
        coef[4*i + 1] = -sgn * (t*t * tabA[3*i] + t * tabA[3*i + 1] + tabA[3*i + 2]);
        coef[4*i + 2] = 1.0f;
        coef[4*i + 3] = sgn * (t*t * tabC[3*i] + t * tabC[3*i + 1] + tabC[3*i + 2]);
    }
}

desc->gain = gain;
desc->n = n;
filter_load_iir((filter *)0x11816F10, &(struct { float *c; float g; int16_t n; }){ coef, gain, n });

/* 0x11807EE6-0x11807EF0: clears the filter state. SPLOOP ii = 1, ILC = n passes of 8 bytes.
   Wrong above: one pass only. */
filter *f = (filter *)0x11816F10;
for (i = 0; i < 2 * f->n; i++)
    f->state[i] = 0;                            /* pointer at 0x11816F34 */
