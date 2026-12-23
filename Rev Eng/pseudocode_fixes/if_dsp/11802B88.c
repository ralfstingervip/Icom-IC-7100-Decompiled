/* void fm_demod(void *out, const float *in)
   The rest of the C above is right apart from missing return values of calls (atan2f). */

/* 0x11803060-0x1180306E (and the store 0x11803070): clears the delay line of the quadrature FIR.
   SPLOOPD ii = 1, ILC = 3, so 3 + 4 = 7 passes of 8 bytes, then one word.
   Wrong above: only the first doubleword is cleared. */
float *x = (float *)0x118187D0;         /* 15 floats, x[0] = newest */
for (i = 0; i < 15; i++)
    x[i] = 0;

/* 0x11803804-0x118038E8: one 48 kHz sample: 15-tap Hilbert FIR, then the delay line is shifted.
   Loop 0x11803832-0x1180384C: SPLOOPD ii = 4, ILC = 15 - 1, so 15 passes; the sum starts at 0.
   Registers: B5 = x[], A6 = h[], A5 = sum (B6 afterwards), A24 = x[7] read before the shift.
   Wrong above: only the first product is shown. */
static const float h[15] = {            /* 0x118224A8; a 16th value 0.0 is not used */
    -0.0190415f, -2.2593e-6f, -0.0613265f, -5.2865e-6f, -0.1654892f, -7.7658e-6f, -0.6196885f, 0.0f,
     0.6196885f,  7.7658e-6f,  0.1654892f,  5.2865e-6f,  0.0613265f,  2.2593e-6f,  0.0190415f };
x[0] = *in++;
float q = 0;
for (k = 0; k < 15; k++)
    q += h[k] * x[k];
float i_ = x[7];                        /* centre tap = in-phase signal, same delay */
for (k = 14; k > 0; k--)                /* unrolled with doublewords in the machine code */
    x[k] = x[k - 1];

/* 0x118038EC-0x11803948: phase of the 12 kHz signal */
float phase;
if (fabs((double)i_) < 1.0e-6 && fabs((double)q) < 1.0e-6)
    phase = 0;                          /* i_ is the value before the shift */
else
    phase = atan2f(q, i_);

/* 0x11803A20-0x11803A58: C above is right here. The compare at 0x11803A50 looks as if it read A3 too
   early, but the subtraction at 0x11803A40 has the opposite condition ([!B0] / [B0]): */
float d = phase - *(float *)0x1182D850 - 1.5707964f;    /* minus 12 kHz at 48 kHz */
*(float *)0x1182D850 = phase;
if (d >= 3.1415927f)       d -= 6.2831855f;
else if (d < -3.1415927f)  d += 6.2831855f;

/* 0x11803AA4-0x11803ADC: C above is right here, for the same reason (0x11803AC4 / 0x11803AD4): */
float d2 = phase - *(float *)0x1182D848;
*(float *)0x1182D848 = phase;
if (d2 >= 3.1415927f)      d2 -= 6.2831855f;
else if (d2 < -3.1415927f) d2 += 6.2831855f;
*raw++ = *(float *)0x1182D6F8 * d2;     /* 0x11818638[4], input of the squelch noise filter */

/* 0x118037B8 (dropped block): C above is right here. It is only the jump out of the noise count loop
   0x118036E8 of mode 0x0D to the end of the function (0x11803EB8), with the condition [!B1] opposite
   to the loop jump [B1] at 0x118037B4. */
