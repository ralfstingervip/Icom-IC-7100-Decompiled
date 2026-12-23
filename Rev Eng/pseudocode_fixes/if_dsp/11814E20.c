/* 0x11814F20-0x11814F24: C above is right here: SPDP writes the low word one cycle before the high word and
   ADDDP reads them in the same order, so ADDDP gets the new value. The strange term with uVar2 is
   the constant 1.0 (0x3FF00000:00000000). At 0x11814F3C the second factor is B7:B6 (cross path),
   not A7:A6 as printed. Clean form of the function: */
if (exponent_bits(x) < 0x72)                    /* |x| < 2^-13 */
    return x + 1.0f;
if (x > 88.72283f) {
    errno = 2;                                  /* 0x1181CCA4 */
    return 3.4028235e38f;
}
float t = x * 23.08312f + 0.5f;                 /* 16/ln2 */
int   n = (int)t;
if (t < 0.0f)
    n--;                                        /* round down */
float r  = (x - n * 0.043319702f) - n * 1.9966365e-06f;     /* n * ln2/16 in two parts */
float r2 = r * r;
float r3 = r * r2;
float q  = (0.16673619f * r3 + 0.49999997f * r2) + 0.99999988f * r;     /* 0x1182DAF8.. */

/* 0x1182DAC0: {1, 2^(1/4), 2^(2/4), 2^(3/4), 2^(1/16), 2^(2/16), 2^(3/16)} */
int    lo = n & 3;
double s  = tab[(n >> 2) & 3] * tab[lo ? lo + 3 : 0];
s = add_to_exponent(s, n >> 4);                 /* high word + ((n >> 4) << 20) */
return (float)(s * (1.0 + (double)q));
/* no check for large negative x: below about -708 the exponent wraps */
