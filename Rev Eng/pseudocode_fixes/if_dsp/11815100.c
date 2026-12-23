/* 0x11815100-0x11815254: float powf(float x, float y)
   No loop. 0x11815228 reads the OLD A10 (return address of powf, bit 0 = negate flag), not the word
   loaded at 0x1181521C: this restores B3, then the caller's A10 arrives.
   Wrong above: the sign for negative x with odd y is lost (0x11815240-0x11815254), the "jump table" is
   the plain return, and expf (sub_11814E20) is shown inlined. */
int   expo = (float_bits(x) >> 23) & 0xFF;
int   neg  = float_bits(x) >> 31;
int   yi   = (int)y;                    /* rounded to zero */
int   negate = 0;
int   special = 0;
float result = 0.0f;                    /* value of the special cases */

if (y == 0)    { result = 1.0f; special = 1; }
else {
    if (expo >= 254) { result = INFINITY; special = 1; }    /* |x| >= 2^127, for any sign of y */
    if (expo <= 1)     special = 1;                         /* 0 and very small x: 0.0 */
}
if (neg) {
    if ((float)yi == y) negate = yi & 1;
    else { result = NAN; special = 1; }                     /* bits 0xFFFFFFFF */
}
if ((x is +0.0 && y <= 0) || (neg && (float)yi != y))
    errno = 1;                          /* 0x1181CCA4, EDOM; 0^negative still returns 0.0 */
if (special)
    return result;

float t = y * logf(fabsf(x));           /* sub_11814FA0 */
if (t < -87.33655f) return 0.0f;        /* 0xC2AEAC50 */
if (t >  88.02969f) return INFINITY;    /* 0x42B00F34; also when negate is set */
if (negate)
    return -expf(t);                    /* 0x11815240: sign bit inverted after the call */
return expf(t);                         /* sub_11814E20, jump, returns directly to the caller */
