/* 0x11814F80-0x11814F9C: float log10f(float x)
   0x11814F84 is a jump into the log kernel (0x11814FB4 in sub_11814FA0) with its delay slots, which
   are executed: x to double, 1/x estimate, scale B1:B0 = 0x3FDBCB7B1526E50E = 0.4342944819032518
   (1/ln 10). It is the start of logf with another scale. C above is right here, except for the names;
   the kernel is written out once more: */
const double scale = 0.4342944819032518;
double r = rcp_estimate((double)x);     /* RCPDP */
r = keep_sign_exponent_and_3_mantissa_bits(r);
int    e   = exponent(r);               /* r = 2^e * (1 + idx/8) */
int    idx = (mantissa_hi(r) >> 17) & 7;
double fd  = (double)x * r - 1.0;
float  f   = (float)fd;
double t   = idx ? table[idx - 1] : 0.0;        /* 0x1182DB20: -ln(1 + idx/8), idx = 1..7 */

float poly = 0.33331645f * f*f*f
           + (0.19081688f * f - 0.25059053f - 0.23028938f * f*f) * f*f*f*f
           - 0.50000018f * f*f;
float result = (float)((t - e * 0.693147180559945) * scale + fd * scale
                       + (double)(poly * (float)scale));

int expo = (float_bits(x) >> 23) & 0xFF;
if (expo == 0)                          /* 0 and denormals */
    result = -87.33655f * (float)scale;         /* -37.92978 */
if (expo == 255)                        /* infinity, NaN */
    result = 88.72284f * (float)scale;          /* see note */
if (x is negative or -0.0) {            /* sign bit */
    errno = 1;                          /* 0x1181CCA4, EDOM */
    result = -3.4028235e38f;
}
else if (x == 0) {
    errno = 2;                          /* ERANGE */
    result = -3.4028235e38f;
}
return result;
/* Note: the low half of 88.72284f (0x42B17218) is loaded at 0x11815088 under the OLD A1 = idx,
   the high half at 0x11815090 under the new A1 = (expo == 255). With idx = 0 the low half keeps bits
   of the polynomial, so the value is somewhere in 88.5 .. 89.0 (times scale). C above shows this too. */
