/* void if_filter_design_twin_pbt(void)    command word 0x20 at 0x11816008
   Descriptor and section format as in 11807338.c. Checked by computing the responses: all tested
   filters are stable and have a gain of about 1.0 (0.92 to 1.02). */
uint32_t cmd = *(uint32_t *)0x11816008;
int   lo  = ((cmd >> 9) & 0x1FF) - 180;         /* lower edge, 25 Hz steps */
int   hi  = cmd & 0x1FF;                        /* upper edge */
float on  = (hi - lo > -140) ? 1.0f : 0.0f;     /* 0x1182D6F0; 0 when the edges cross */
float sgn = (cmd & 0x400000) ? -1.0f : 1.0f;    /* b22: sideband, mirrors the filter */
float *coef = desc->coef;                       /* *0x11817018 */

/* Quadratic edge cascade. Used in the branches A and C below, 8 times inlined.
   tA, tB, tC: 3 floats per section. Two loads into the same register arrive one cycle apart
   (LDNDW [1],[2], then LDW [0]); the first product uses [1], the next one [0]. This covers all listed
   pairs of the form LDW <- MPYSP. The sum for coef[0] (A4) is ready one cycle after the old A4 = 0x80000000
   was used to invert the sum for coef[1] (B4); these are the pairs ADDSP <- XOR.
   Wrong above: element [0] is used for both products (t^3 and t), and the sign change is shown as an XOR
   of two sums. */
static float *quad_cascade(float *c, const float *tA, const float *tB, const float *tC,
                           int count, float t, float sgn)
{
    for (i = 0; i < count; i++) {
        c[0] = -(t*t * tB[0] + t * tB[1] + tB[2]);
        c[1] = -sgn * (t*t * tA[0] + t * tA[1] + tA[2]);
        c[2] = 1.0f;
        c[3] = sgn * (t*t * tC[0] + t * tC[1] + tC[2]);
        c += 4;  tA += 3;  tB += 3;  tC += 3;
    }
    return c;
}

if (!(cmd & 0x800000) && lo - hi >= -4) {
    /* ---- A, 0x11808000-0x118085D0: b23 = 0, pass band up to about 3.75 kHz: 7 + 7 sections ---- */
    float l = lo / 256.0f, h = hi / 256.0f;     /* 0x1182D6FC, 0x1182D700; |l - h| to 0x1182D708 */
    /* 0x1180806C-0x1180817C: C above is right here (gain, calculated in double) */
    gain = on * (0.0009854392 + 0.0029107232*h + 0.015442844*h*h - 0.017357208*h*h*h + 0.038014185*h*h*h*h)
              * (0.0077665043 - 0.028262015*l + 0.04584365*l*l - 0.03761002*l*l*l + 0.012486832*l*l*l*l);
    /* lower edge: loops 0x11808234-0x118082CC (normal, coef overlaps a table) and
       0x118082E0-0x118083A8 (SPLOOPD ii = 7, ILC = 6, 7 passes; one pass is shown above).
       In the SPLOOP: 0x11808338 uses A4 = tC[0], 0x11808340 moves the OLD A19 = tC[2] (the new load of tB
       arrives one cycle later), 0x11808358 adds the OLD A5 = t*t*tC[0], 0x1180839C uses the OLD B5 = coef[0]. */
    c = quad_cascade(coef, (float *)0x11821990, (float *)0x11821A38, (float *)0x11821AE0, 7, l, sgn);
    /* upper edge: loops 0x11808460-0x118084F0 and 0x11808518-0x118085B0 (identical, 7 passes) */
    c = quad_cascade(c,    (float *)0x118219E4, (float *)0x11821A8C, (float *)0x11821B34, 7, h, sgn);
    n = 14;
}
else if (!(cmd & 0x800000)) {
    /* ---- B, 0x118085D4-0x11808B58: b23 = 0, wider pass band: 4 + 4 sections, cubic tables ----
       b22 and `on` are not used here (the edges cannot cross); 0x1182D708 is not written. */
    float x = 35.0f - lo * 0.25f;               /* 0x1182D6FC */
    float y = hi * 0.25f;                       /* 0x1182D700 */
    const float *g = (float *)0x11822D00;       /* 5 floats */
    #define G4(v) (g[0]*v*v*v*v + g[1]*v*v*v + g[2]*v*v + g[3]*v + g[4])
    gain = G4(x) * G4(y);                       /* 0x11808658-0x118086D0: C above is right here */
    #define CUB(p, v) (p[0]*v*v*v + p[1]*v*v + p[2]*v + p[3])
    const float *tA = (float *)0x11822228, *tB = (float *)0x11822268, *tC = (float *)0x118222A8;

    /* lower edge: loops 0x118087A0-0x11808848 (normal, overlap) and 0x11808854-0x1180892C (SPLOOPD ii = 7,
       ILC = 3, 4 passes). [0],[1] and [2],[3] are loaded into the same register pair, 4 or 5 cycles apart;
       each product takes the value that is still in the register. Wrong above: sums of wrong elements,
       and one pass only.
       Registers: A3/B8 = x^3, B9/B28 = x^2, B27 = x. In the SPLOOP: A5 = tB[1] at 0x11808894 and tC[1] at
       0x118088B8, A6 = x^3*tA[0] at 0x118088BC. */
    for (i = 0; i < 4; i++) {
        const float *a = tA + 4*i, *b = tB + 4*i, *d = tC + 4*i;
        coef[4*i + 0] = -CUB(b, x);
        coef[4*i + 1] =  CUB(a, x);
        coef[4*i + 2] =  1.0f;
        coef[4*i + 3] = -CUB(d, x);
    }
    /* upper edge: loops 0x118089CC-0x11808A70 and 0x11808AA0-0x11808B44 (identical, 4 passes). Same tables,
       signs of the odd coefficients reversed (low-pass from the mirrored high-pass).
       Registers: A3 = y^3, A8 = y^2, B17 = y. Wrong above: coef[0] and the y^3 terms. */
    for (i = 0; i < 4; i++) {
        const float *a = tA + 4*i, *b = tB + 4*i, *d = tC + 4*i;
        coef[16 + 4*i + 0] = -CUB(b, y);
        coef[16 + 4*i + 1] = -CUB(a, y);
        coef[16 + 4*i + 2] =  1.0f;
        coef[16 + 4*i + 3] =  CUB(d, y);
    }
    n = 8;
}
else {
    /* ---- C, 0x11808B60-0x11809288: b23 = 1: 6 + 6 sections and 2 centre sections ---- */
    float l = lo / 256.0f, h = hi / 256.0f;     /* 0x1182D6FC, 0x1182D700; |l - h| to 0x1182D708 */
    float m = ((lo + hi) * 25.0f - 3500.0f) * 0.5f;     /* centre of the pass band - 12000 Hz */
    /* 0x11808BF8-0x11808C8C: C above is right here (gain) */
    gain = on * (0.0028619661f + 0.014156928f*h - 0.01060823f*h*h + 0.058168516f*h*h*h)
              * (0.016862785f - 0.048901543f*l + 0.05524833f*l*l - 0.022853171f*l*l*l) * 0.011857683f;
    /* lower edge: loops 0x11808D48-0x11808DD8 (normal, overlap) and 0x11808DEC-0x11808EB4 (SPLOOPD ii = 7,
       ILC = 5, 6 passes; same schedule as in branch A) */
    c = quad_cascade(coef, (float *)0x11821B88, (float *)0x11821C30, (float *)0x11821CD8, 6, l, sgn);
    /* upper edge: loops 0x11808F6C-0x11808FF8 and 0x1180902C-0x118090B8 (identical, 6 passes) */
    c = quad_cascade(c,    (float *)0x11821BD0, (float *)0x11821C78, (float *)0x11821D20, 6, h, sgn);
    /* 0x118090CC-0x1180927A: C above is right here. Two band-pass sections around m,
       cubic in m with 4 floats each. */
    c[0] = -CUB(((float *)0x11822D58), m);
    c[1] = -sgn * CUB(((float *)0x11822D18), m);
    c[2] = 1.0f;
    c[3] = -2.0f * sgn;
    c[4] = -CUB(((float *)0x11822DE8), m);
    c[5] = -sgn * CUB(((float *)0x11822DB8), m);
    c[6] = 1.0f;
    c[7] = 2.0f * sgn;
    n = 14;
}

desc->gain = gain;                              /* 0x1181701C */
desc->n = n;                                    /* 0x11817020 */
filter_load_iir((filter *)0x11816F10, &(struct { float *c; float g; int16_t n; }){ coef, gain, n });

/* 0x118092E0-0x118092E8: clears the filter state. SPLOOP ii = 1, ILC = n passes of 8 bytes.
   Wrong above: one pass only. */
filter *f = (filter *)0x11816F10;
for (i = 0; i < 2 * f->n; i++)
    f->state[i] = 0;                            /* pointer at 0x11816F34 */
