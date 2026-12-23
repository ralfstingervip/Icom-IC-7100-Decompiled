/* 0x118155FC-0x11815630: C above is right here. The two loads (0x11815600 A11, 0x11815614 A10) only restore the
   caller's registers from the stack; their results arrive after the last use. CMPEQ at 0x11815620 and MV at
   0x1181562C therefore use the old values, which divi (0x11815560) computed, as the C shows. */
/* On entry, from divi: A4 = result of the SUBC steps, A0 = number of bits above the quotient,
   A1 = 1 if |dividend| < |divisor|, A6 / B5 = sign bits of dividend / divisor, A11 = dividend,
   A10 = correction (-1, 0 or +1) for the dividend 0x80000000. */
uint32_t q = (A1 == 0) ? (((uint32_t)A4 << A0) >> A0) : 0;
if (A6 != B5)
    q = -q;
if (A11 == (int32_t)0x80000000)
    q += A10;
return (int32_t)q;
