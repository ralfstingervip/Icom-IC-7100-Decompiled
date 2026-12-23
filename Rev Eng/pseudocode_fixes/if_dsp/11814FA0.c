/* 0x11814FA0-0x118150FC: x = A4, scale = double in B1:B0. This entry sets scale = 1.0 (natural logarithm).
   log2f (0x11814F60, scale 1.4426950408889634) and 0x11814F80 (scale 0.4342944819032518, log10f) do
   the first steps themselves and jump to 0x11814FB4. Dropped block 0x11814FA8 is only the straight path.

   The five listed old-value reads are no error: double instructions read the low word in their first cycle
   and the high word later (ADDDP/SUBDP one cycle later, MPYDP in cycles 3-4), exactly when the high word
   of the earlier result arrives. The C above has the right values there; clean form: */
double r   = RCPDP((double)x);               /* 8-bit hardware estimate of 1/x */
r          = keep_top_3_mantissa_bits(r);    /* CLR bits 0-16 of the high word, low word is 0 */
int    e   = exponent(r);                    /* unbiased */
int    k   = mantissa_top_3_bits(r);         /* 0..7 */
double f   = (double)x * r - 1.0;
double tab = k ? table_1182DB20[k - 1] : 0.0;       /* -ln(1 + k/8) */
float  g   = (float)f;
float  g2  = g * g;
float  p   = g2 * g * 0.33331645f
           + (-0.25059053f + 0.19081688f * g + -0.23028938f * g2) * (g2 * g2)
           + -0.50000018f * g2;
double y   = (tab - e * 0.693147180559945) * scale + f * scale + (double)(p * (float)scale);

/* 0x11815048-0x118150FC: special cases. C above is right here except for the type of the error codes:
   0x1181CCA4 is the integer errno, the "float" values 1.4e-45 and 2.8e-45 are 1 and 2. */
int ex = bits(x) >> 23 & 0xFF;
if (bits(x) >> 31) {                         /* negative, also -0.0 */
    errno = 1;
    return -3.4028235e38f;                   /* not scaled */
}
if (bits(x) == 0) {
    errno = 2;
    return -3.4028235e38f;                   /* not scaled */
}
if (ex == 0)                                 /* denormal */
    return -87.33655f * (float)scale;
if (ex == 255)                               /* +inf, NaN */
    return big * (float)scale;
    /* big should be 88.72284 (0x42B17218), but the low half is loaded under the old value of A1 (= k,
       0x11815088). For +inf r = 0, so k = 0 and the low half keeps bits of an earlier float result:
       big is then 0x42B1xxxx, between 88.5 and 89.0. The exact bits were not worked out. */
return (float)y;
