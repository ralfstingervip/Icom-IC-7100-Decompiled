/* 0x11814880-0x11814930: float atan2f(float y, float x)        A4 = y, B4 = x
   No loop, no old-value read. "Dropped block" 0x118148EC: Ghidra has merged it (the division below).
   Wrong above: the result of the tail call at 0x11814924 (kernel of atanf, 0x11814984 in
   sub_11814934) is not returned, and its register arguments B0 = swap, B6 = sign of x,
   B4 = pi/2 are missing. */
if (x == 0)
    errno = (y == 0);                   /* 0x1181CCA4: EDOM = 1 for (0,0), otherwise set to 0 */
if (y == 0)
    return 0.0f;                        /* for every x: also for x < 0, where pi would be right */
if (x == 0)
    return y < 0 ? -1.5707964f : 1.5707964f;

int   swap = fabsf(x) < fabsf(y);
float num  = swap ? x : y;
float den  = swap ? y : x;

/* 0x118148EC-0x1181492C: num / den, estimate and two Newton steps. atanf enters here with A2 = 0
   and gets the reciprocal alone. */
float r = rcp_estimate(den);            /* RCPSP */
r = r * (2.0f - den * r);
float q = (r * num) * (2.0f - den * r);

/* 0x11814984: atan of |q| <= 1 by polynomial (see sub_11814934), then the quadrant */
float a = atan_poly(q);
if (swap)
    return (y < 0 ? -1.5707964f : 1.5707964f) - a;
if (x < 0)
    return (y < 0 ? -3.1415927f : 3.1415927f) + a;
return a;
