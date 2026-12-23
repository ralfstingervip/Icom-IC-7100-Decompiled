/* 0x11814934-0x11814980: C above is right here for the early exits:
   |x| < 2^-13 returns x, |x| >= 2^26 (also inf and NaN) returns +-pi/2 with the sign of x. */
uint32_t sign = bits(x) & 0x80000000;
int inv = fabsf(x) > 1.05f;                  /* 0x3F866666, B0 */
float t = x;                                 /* A4 */

/* 0x118148EC-0x11814930 (dropped block, inside sub_11814880): reciprocal, only for |x| > 1.05.
   The factor A9 of atan2f is not used here (A2 = 0). Wrong above: the RCPSP estimate is written out as
   an exact 1.0/x with a mask, and "* 1.05" never happens. */
if (inv) {
    float r = RCPSP(x);                      /* 8-bit hardware estimate */
    r = r * (2.0f - x * r);                  /* two Newton steps */
    t = r * (2.0f - x * r);                  /* t = 1/x */
}

/* 0x11814984-0x11814A2C: polynomial. Same terms as in the C above, z = t*t. */
float z = t * t;
float p = z * (-0.3333293f + z * (0.19989301f + z * (-0.14175077f + z * (0.10521499f
        + z * (-0.07235669f + z * (0.03937088f + z * (-0.01394551f + z * 0.0023015821f)))))));
        /* the machine adds the separate powers of z, so rounding differs slightly */

/* 0x11814A30-0x11814A5C, with the dropped block 0x11814A4C: the last add or subtract.
   Wrong above: the case |x| > 1.05 is a call to a function that does not exist (0x11814984 is this code). */
float y = p * t + t;
if (inv)
    return copysignf(1.5707964f, x) - y;     /* +-pi/2 - atan(1/x) */
return (sign ? -0.0f : 0.0f) + y;
