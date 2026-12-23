/* 0x11815DE0-0x11815E30: straight code, no loop. The removed block 0x11815DE0 is only the inner part of
   the RCPSP instruction. C above is right here, except for the order of the last products
   (rounding): the second Newton step is finished before the multiplication by a. */
float r = RCPSP(b);                             /* 8-bit hardware estimate of 1/b */
r = r * (2.0f - b * r);
r = r * (2.0f - b * r);
if (((bits(b) >> 23) & 0xFF) == 0)              /* b = 0 or denormal */
    return from_bits(bits(a) | 0x7FFFFFFF);     /* NaN pattern with the sign of a */
return a * r;
