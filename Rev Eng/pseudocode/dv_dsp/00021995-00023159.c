/* @@ 0x00021995 sub_21995 | 93B | lifted | callers(1): sub_21A7C */
void sub_21995(void)
{
    PUSH(T2);
    PUSH(XAR5);
    SP += -5;
    dbl(SP[0x0]) = AC0;
    AC1 -= dbl(SP[0x0]);
    XAR5 = AR0;
    if (AC1 <= 0) goto loc_219D8;
    T0 = -EXP(AC0);
    AC0 = MANT(AC0);
    dbl(SP[0x0]) = AC0;
    T2 = -EXP(AC1);
    AC0 = MANT(AC1);
    XAR1 = SP[0x2];
    || AR0 = T2;
    AC0 = dbl(SP[0x0]);
    || T1 = HI(AC0);
    sub_24152();
    AR1 = SP[0x2];
    || AR2 = 8;
    TC1 = (AR1 >= AR2);
    if (TC1) goto loc_219D8;
    TC1 = (SP[0x2] == 7);
    if (TC1) AR1 = 0x6400;
    if (TC1) T0 = min(AR1, T0);
    goto loc_219DF;
loc_219D8:
    T0 = 0x6400;
    SP[0x2] = 7;
loc_219DF:
    AR1 = SP[0x2];
    AC0 = dbl(SP[0x0]);
    *AR5 = AR1;
    if (AC0 < 0) T0 = 0;
    SP += 5;
    XAR5 = POP();
    T2 = POP();
    return;
}

/* @@ 0x000219F2 sub_219F2 | 138B | lifted | callers(1): sub_21A7C */
void sub_219F2(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR7);
    SP += -3;
    T2 = T0;
    XAR7 = AR0;
    || FRCT = 1;
    AC0 = *(AR7 + 2) * T2;
    T1 = -EXP(AC0);
    AC0 = MANT(AC0);
    AR1 = T1 + *(AR7 + 3);
    AR5 = AR1 + 0xf;
    dbl(SP[0x0]) = AC0;
    T1 = HI(AC0);
    XAR2 = (AR7 + 7);
    AC1 = +AR7 * T1;
    AR1 = AR5 + -AR7;
    T0 = *(AR7 + 6);
    T3 = -EXP(AC1);
    || AC1 = MANT(AC1);
    FRCT = 0;
    AR1 += T3;
    T1 = *AR2;
    || AR0 = HI(AC1);
    sub_241D2();
    AC0 = (SP[0x0] << 16);
    || FRCT = 1;
    AC0 = T2 * AC0;
    T2 = -EXP(AC0);
    AC0 = MANT(AC0);
    *(AR7 + 6) = T0;
    || AR5 += T2;
    AR1 = AR5 + 0xf;
    XAR2 = AR7;
    || FRCT = 0;
    T1 = *(AR7 + 9);
    AR2 += 9;
    || AR0 = HI(AC0);
    T0 = *(AR7 + 8);
    sub_241D2();
    *(AR7 + 8) = T0;
    T1 = T0;
    if (T1 <= 0) goto loc_21A72;
    XAR1 = (AR7 + 1);
    AC0 = (*(AR7 + 6) << 16);
    T0 = *(AR7 + 7);
    AR0 = *(AR7 + 9);
    sub_24152();
    *(AR7 + 0) = T0;
loc_21A72:
    SP += 3;
    XAR7 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x00021A7C sub_21A7C | 231B | lifted | callers(1): sub_21FE4 */
void sub_21A7C(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR6);
    PUSH(XAR7);
    SP += -0x10;
    T2 = T0;
    AR7 = T1;
    XAR5 = AR0;
    || T0 = AR7;
    AR0 += T2;
    || T0 -= T2;
    sub_2824A();
    T1 = AR7;
    XAR0 = AR5;
    || T0 += T2;
    sub_218BF();
    T1 = -EXP(AC0);
    AC0 = MANT(AC0);
    || AR1 = 0xf;
    ST0 = HI(AC0);
    || AR1 += T1;
    ST1 = AR1;
    SP[0xa] = HI(AC0);
    SP[0xf] = 0;
    T3 = 0;
    SP[0xd] = 0;
    SP[0xc] = 0;
    SP[0xb] = AR1;
    T3 = 1;
loc_21ABF:
    T1 = ST1;
    T0 = ST0;
    || AR2 = AR7;
    XAR0 = SP[0x2];
    || AR1 = T3;
    sub_21918();
    AR1 = 1;
    TC1 = (T0 == AR1);
    if (TC1) goto loc_21B4D;
    T2 = SP[0x4];
    AR1 = SP[0x5] - T2;
    AR6 = AR1 + 1;
    AR1 = 2;
    TC1 = (T3 < AR1);
    if (TC1) goto loc_21B09;
    XAR0 = AR5;
    AR0 += T2;
    || T0 = AR6;
    sub_2824A();
    T1 = AR7;
    T2 += T0;
    XAR0 = AR5;
    || T0 = T2;
    sub_218BF();
    T1 = -EXP(AC0);
    AC0 = MANT(AC0);
    || AR1 = 0xf;
    AR1 += T1;
    SP[0xb] = AR1;
    SP[0xa] = HI(AC0);
loc_21B09:
    AR1 = SP[0x2];
    XAR0 = AR5;
    AR1 = SP[0x3] - AR1;
    || AR0 += AR1;
    T0 = AR1 + 1;
    sub_28327();
    dbl(SP[0x0]) = AC0;
    AC1 = SP[0x4];
    AC0 = XAR5;
    AC0 += AC1;
    || T0 = AR6;
    XAR0 = AC0;
    sub_28327();
    XAR0 = SP[0x9];
    AC1 = dbl(SP[0x0]);
    sub_21995();
    SP[0x8] = T0;
    XAR0 = ST0;
    || T0 = T3;
    sub_219F2();
    AR1 = 0x10;
    T3 += 1;
    TC1 = (T3 < AR1);
    if (TC1) goto loc_21ABF;
loc_21B4D:
    AC0 = (ST0 << 16);
    T1 = ST1;
    T1 -= 5;
    AC0 = AC0 << T1;
    T0 = HI(AC0);
    SP += 0x10;
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x00021B63 sub_21B63 | 94B | lifted | callers(1): sub_21CA8 */
void sub_21B63(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    SP += -2;
    T3 = T1;
    T1 = AR2 - 0x10;
    || HI(AC0) = AR1;
    AC1 = AC0 << T1;
    AC0 = (1 << 16);
    AC0 += AC1;
    AR1 = HI(AC0);
    T0 = 0x20;
    || AR5 = T0;
    AR0 += AR1;
    || T0 -= AR1;
    sub_28327();
    if (AC0 <= 0) T0 = 0x7fff;
    if (AC0 <= 0) goto loc_21BB9;
    T2 = -EXP(AC0);
    AC0 = MANT(AC0);
    XAR1 = SP[0x0];
    || T0 = T3;
    AR0 = T2;
    T1 = HI(AC0);
    || HI(AC0) = AR5;
    sub_24152();
    T1 = SP[0x0];
    if (T1 > 0) T0 = 0;
    if (T1 > 0) goto loc_21BB9;
    HI(AC0) = T0;
    AC1 = (0x7fff << 16);
    || AC0 = AC0 << T1;
    AC1 -= AC0;
    T0 = HI(AC1);
loc_21BB9:
    SP += 2;
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x00021BC1 sub_21BC1 | 231B | lifted | callers(1): sub_21CA8 */
void sub_21BC1(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR6);
    PUSH(XAR7);
    SP += -6;
    XAR3 = &word_40000;
    AC0 = XAR3;
    XAR5 = AR0;
    XAR1 = AR0;
    XAR0 = SP[0x2];
    || T3 = T0;
    XAR2 = SP[0x0];
    || AR6 = T1;
    sub_29D9B();
    AC0 = T0;
    if (AC0 == 0) T0 = -1;
    if (AC0 == 0) goto loc_21C9C;
    T1 = AR6 - 7;
    || AC0 = T3;
    AC1 = AC0 << 13;
    AC1 += (AC0 << 14);
    AC0 = AC1 << T1;
    AC0 = dbl(SP[0x0]) - AC0;
    AR2 = HI(AC0);
    AR1 = AR2;
    AR1 = (ulong)AR1 << 1;
    XAR0 = AR5;
    T0 = 0x80;
    || AR7 = T0;
    SP[0x3] = 0;
    || AR0 += AR1;
    XAR1 = SP[0x3];
    || T0 -= AR2;
    sub_29D3B();
    AR1 = SP[0x2];
    T1 = AR1 - SP[0x3];
    HI(AC0) = AR7;
    AC0 = AC0 << T1;
    AC1 = (-0x1746 << 16);
    || T2 = T0;
    AC1 = (ulong)AC1 << 0;
    AC0 = AC0 - T2 * AC1;
    if (AC0 <= 0) T0 = -1;
    if (AC0 <= 0) goto loc_21C9C;
    T1 = AR6 - 8;
    || AC0 = T3;
    HI(AC0) = T3;
    AC1 = AC0 << T1;
    AC0 = AC1 + (1 << 16);
    AR1 = HI(AC0);
    AR2 = AR1;
    AR2 = (ulong)AR2 << 1;
    T0 = 0x80;
    T0 -= AR1;
    XAR0 = AR5;
    XAR1 = SP[0x4];
    SP[0x4] = 0;
    || AR0 += AR2;
    sub_29D3B();
    AR1 = SP[0x3];
    T1 = AR1 - SP[0x4];
    HI(AC0) = T2;
    || AR7 = T0;
    T1 = 0x1998;
    || AC0 = AC0 << T1;
    HI(AC1) = AR7;
    AC0 = AC0 - T1 * AC1;
    if (AC0 <= 0) T0 = -1;
    if (AC0 <= 0) goto loc_21C9C;
    XAR0 = SP[0x2];
    XAR2 = SP[0x0];
    T1 = AR6;
    || AC0 = T3;
    XAR1 = AR5;
    || T0 = T3;
    sub_29D9B();
    AR1 = SP[0x4];
    T1 = SP[0x2];
    || AR0 = AR7;
    sub_25629();
loc_21C9C:
    SP += 6;
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x00021CA8 sub_21CA8 | 540B | lifted | callers(1): sub_21FE4 */
void sub_21CA8(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR6);
    PUSH(XAR7);
    SP += -8;
    dbl(SP[0x2]) = XAR1;
    || AR7 = AR4;
    XAR4 = AR0;
    XAR0 = AR2;
    ST0 = AR3;
    AR1 = 0x3333;
    || T2 = T0;
    ST1 = T1;
    || TC1 = (T2 < AR1);
    dbl(SP[0x4]) = XAR4;
    if (TC1) goto loc_21CDA;
    T1 = -4;
    sub_21BC1();
    AR5 = T0;
    if (AR5 >= 0) goto loc_21EAD;
loc_21CDA:
    XAR0 = dbl(SP[0x2]);
    T1 = 5;
    AR1 = 0x40;
    || T0 = T2;
    sub_296D7();
    XAR0 = dbl(SP[0x2]);
    T3 = EXP(AC0);
    AC0 = AC0 << T3;
    dbl(SP[0x0]) = AC0;
    AR1 = SP[0x0];
    || AR6 = -T3;
    T0 = AR1;
    T1 = AR6;
    || AR2 = 5;
    AR1 = T2;
    sub_21B63();
    AR1 = 0x199a;
    TC1 = (AR1 >= T2);
    AR5 = T0;
    if (TC1) goto loc_21EAD;
    XAR0 = dbl(SP[0x2]);
    T1 = 4;
    AR1 = 0x40;
    || T0 = T2;
    sub_296D7();
    AR2 = AR6 + 1;
    T1 = EXP(AC0);
    AR3 = -T1;
    TC1 = (AR2 < AR3);
    || AC0 = AC0 << T1;
    T0 = HI(AC0);
    if (TC1) goto loc_21DAA;
    AR1 = SP[0x0];
    || T3 -= T1;
    AC0 = (-0x75a0 << 16);
    || T1 = HI(AC0);
    AC0 = (ulong)AC0 << 0;
    HI(AC1) = AR1;
    || T3 -= 1;
    SATD = 1;
    || AC0 = T1 * AC0;
    SATD = 0;
    || AC0 = AC0 << T3;
    AC1 = AC1 >> 1;
    TC1 = (AC1 >= AC0);
    if (TC1) goto loc_21DAA;
    AR1 = 3;
    TC1 = (AR7 < AR1);
    if (TC1) goto loc_21D82;
    AC0 = (-0x199a << 16);
    T3 = AR0;
    || AC1 = (ulong)AC0 << 0;
    HI(AC0) = T2;
    AC0 = AC0 - T3 * AC1;
    AR1 = HI(AC0);
    if (AR1 < 0) goto loc_21D82;
    AC0 = (-0x1746 << 16);
    || AR1 = T3;
    AC0 = (ulong)AC0 << 0;
    HI(AC1) = AR1;
    AC0 = T2 * AC0;
    AC0 -= AC1;
    AR1 = HI(AC0);
    if (AR1 <= 0) goto loc_21DAA;
loc_21D82:
    AC0 = (-0x2666 << 16);
    T3 = T3;
    || AC1 = (ulong)AC0 << 0;
    HI(AC0) = T2;
    AC0 = AC0 - T3 * AC1;
    AR1 = HI(AC0);
    if (AR1 < 0) goto loc_21E8D;
    AC0 = (-0x2164 << 16);
    || AR1 = T3;
    AC0 = (ulong)AC0 << 0;
    HI(AC1) = AR1;
    AC0 = T2 * AC0;
    AC0 -= AC1;
    AR1 = HI(AC0);
    if (AR1 > 0) goto loc_21E8D;
loc_21DAA:
    AR1 = SP[0x0];
    AC1 = (-0x1746 << 16);
    || HI(AC0) = AR1;
    AC1 = (ulong)AC1 << 0;
    || AR1 = AR3;
    AC0 = AC0 >> 1;
    || AR1 -= AR6;
    T3 = AR1 - 1;
    SATD = 1;
    || AC1 = T0 * AC1;
    AC3 = AC0 | 0;
    AC1 = AC1 << T3;
    TC1 = (AC3 >= AC1);
    if (TC1) goto loc_21E61;
    AR1 = AR1;
    TC1 = (AR1 < AR5);
    if (TC1) goto loc_21DE2;
    AR1 = 0x199a;
    AR2 = AR1;
    TC1 = (AR2 >= AR1);
    if (TC1) goto loc_21DE7;
loc_21DE2:
    AR1 = AR2;
    if (AR1 != 0) goto loc_21E47;
loc_21DE7:
    AR2 = 0xccd;
    AR1 = ST0;
    TC1 = (AR1 < AR2);
    if (TC1) goto loc_21E2F;
    T1 = 0x2666;
    AC1 = (ST0 << 16);
    || SATD = 0;
    AC0 = (0x599a << 16);
    AC0 = AC0 - T1 * AC1;
    || FRCT = 1;
    HI(AC1) = T0;
    AC0 = SP[0x0] * AC0;
    || SATD = 1;
    AC1 = AC1 << T3;
    TC1 = (AC0 >= AC1);
    if (TC1) goto loc_21E61;
    AR1 = ST1;
    HI(AC0) = T2;
    HI(AC1) = AR1;
    AC2 = AC0 | 0;
    AC2 -= AC1;
    AC2 = abs(AC2);
    AC0 = AC0 >> 1;
    AC0 -= AC1;
    AC0 = abs(AC0);
    TC1 = (AC0 >= AC2);
    if (TC1) goto loc_21E61;
    goto loc_21E8D;
loc_21E2F:
    AC1 = (-0x4924 << 16);
    AC1 = (ulong)AC1 << 0;
    || SATD = 0;
    SATD = 1;
    || AC1 = T0 * AC1;
    AC1 = AC1 << T3;
    TC1 = (AC0 >= AC1);
    if (TC1) goto loc_21E61;
    goto loc_21E8D;
loc_21E47:
    AR1 = SP[0xf];
    HI(AC0) = T2;
    HI(AC1) = AR1;
    AC2 = AC0 | 0;
    AC2 -= AC1;
    AC2 = abs(AC2);
    AC0 = AC0 >> 1;
    AC0 -= AC1;
    AC0 = abs(AC0);
    TC1 = (AC0 < AC2);
    if (TC1) goto loc_21E8D;
loc_21E61:
    AR1 = 3;
    TC1 = (AR7 < AR1);
    if (TC1) goto loc_21EAD;
    HI(AC0) = T0;
    AC0 = AC0 << T3;
    TC1 = (AC0 < AC3);
    if (TC1) goto loc_21EAD;
    AR1 = SP[0xf];
    HI(AC1) = T2;
    HI(AC2) = AR1;
    AC0 = AC1 | 0;
    AC0 -= AC2;
    AC0 = abs(AC0);
    AC1 = AC1 >> 1;
    AC1 -= AC2;
    AC1 = abs(AC1);
    TC1 = (AC1 >= AC0);
    if (TC1) goto loc_21EAD;
loc_21E8D:
    XAR0 = dbl(SP[0x2]);
    FRCT = 0;
    SATD = 0;
    T1 = AR3;
    AR1 = T2;
    || AR2 = 4;
    sub_21B63();
    XAR3 = dbl(SP[0x4]);
    HI(AC0) = T2;
    AC0 = AC0 >> 1;
    *AR3 = T0;
    || AC0 = rnd(AC0);
    goto loc_21EB2;
    || T2 = HI(AC0);
loc_21EAD:
    XAR3 = dbl(SP[0x4]);
    *AR3 = AR5;
loc_21EB2:
    FRCT = 0;
    SATD = 0;
    T0 = T2;
    SP += 8;
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x00021EC4 sub_21EC4 | 288B | lifted | callers(1): sub_21FE4 */
void sub_21EC4(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR6);
    PUSH(XAR7);
    AC3 = *(AR0 + 6);
    AR1 = 0xccd;
    || AC1 = AR1;
    T1 = *(AR0 + 2);
    || AR3 = T1;
    T2 = +AR0;
    T3 = *(AR0 + 1);
    || AR4 = T0;
    T0 = *(AR0 + 0);
    AR5 = *(AR0 + 3);
    || TC1 = (AR3 >= AR1);
    AR6 = -AR0;
    AR7 = T1;
    if (TC1) goto loc_21EFF;
    AC0 = (-0x4ccc << 16);
    AC0 = (ulong)AC0 << 0;
    T1 = AR4;
    || AC0 = T1 * AC0;
    AC0 = AC0 + T1 * 0x4ccc;
    AR7 = HI(AC0);
loc_21EFF:
    AR1 = AR4;
    AC1 = AC1L;
    AC0 = AR1;
    AC2 = (-0x6666 << 16);
    || AC0 -= AC1;
    AC2 = (ulong)AC2 << 0;
    AC1 = AC0 << 16;
    || T1 = AR4;
    AC0 = AC1 << 0;
    || SATD = 1;
    SATD = 0;
    || AC0 = abs(AC0);
    AR1 = 0x199a;
    || AC2 = T1 * AC2;
    AC2 = AC2 >> 2;
    TC1 = (AC0 < AC2);
    if (!TC1) AC3 = 0;
    if (TC1) AC3 += 1;
    TC1 = (AR3 >= AR1);
    if (TC1) goto loc_21F6B;
    TC1 = (AR2 >= AR1);
    if (TC1) goto loc_21F6B;
    TC1 = (AC0 >= AC2);
    if (TC1) goto loc_21F6B;
    T3 = -EXP(AC1);
    AC0 = MANT(AC1);
    AC0 = (-0x51e << 16);
    || T0 = HI(AC0);
    AC1 = (ulong)AC0 << 0;
    AC0 = (-0x5c28 << 16);
    || T2 = AR4;
    AC0 = (ulong)AC0 << 0;
    AC0 = T2 * AC0;
    || T1 = AR5;
    AC0 = AC0 >> 5;
    AC0 = AC0 + AC1 * T1;
    AR6 = 0x7fff;
    || AC0 = rnd(AC0);
    goto loc_21F88;
    || AR5 = HI(AC0);
loc_21F6B:
    AC0 = (-0x3334 << 16);
    AC0 = (ulong)AC0 << 0;
    AC0 = T0 * AC0;
    T1 = -EXP(AC0);
    AC0 = MANT(AC0);
    T3 += T1;
    T0 = HI(AC0);
    AC0 = (-0x199a << 16);
    || T1 = AR6;
    AC0 = (ulong)AC0 << 0;
    AC0 = T1 * AC0;
    AR6 = HI(AC0);
loc_21F88:
    AC0 = (-0x199a << 16);
    *(AR0 + 2) = AR7;
    || AC0 = (ulong)AC0 << 0;
    AR1 = 0x7c00;
    || HI(AC1) = T2;
    AC2 = (-0x3334 << 16);
    AC2 = (ulong)AC2 << 0;
    || T1 = AR5;
    -AR0 = AR6;
    || AC2 = T1 * AC2;
    *(AR0 + 3) = AR5;
    || AC2 = AC2 >> 3;
    FRCT = 1;
    || AC0 = T0 * AC0;
    SATD = 1;
    || AC0 = AC0 << T3;
    AC1 = 0x7333 * AC1;
    FRCT = 0;
    || AC1 += AC0;
    *(AR0 + 1) = T3;
    || AC1 += AC2;
    T2 = HI(AC1);
    TC1 = (AR1 < T2);
    if (!TC1) AR1 = 0xccd;
    SATD = 0;
    T2 = max(AR1, T2);
    if (TC1) T2 = 0x7c00;
    +AR0 = T2;
    *(AR0 + 0) = T0;
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    *(AR0 + 6) = AC3;
    || return;
}

/* @@ 0x00021FE4 sub_21FE4 | 315B | lifted | callers(1): sub_23CEF */
void sub_21FE4(void)
{
    PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR6);
    PUSH(XAR7);
    SP += -9;
    dbl(ST0) = XAR3;
    XAR5 = AR1;
    XAR6 = AR2;
    XAR7 = AR0;
    || BRC0 = 2;
    XAR3 = AR5;
    || T2 = T0;
    AR3 += 2;
    || BLOCK_REPEAT(BRC + 1, loc_2200F)  /* loop through loc_2200F */
    AR1 = *AR3;
    *(AR3 + 2) = AR1;
    AR1 = -AR3;
    *(AR3 + 7) = AR1;
loc_2200F:
    AR3--;
    if (T2 == 0) *(AR7 + 6) = 0;
    AR2 = *(AR7 + 6);
    || AR1 = 3;
    TC1 = (AR2 < AR1);
    T0 = 4;
    if (TC1) goto loc_2204F;
    AR2 = 0x2400;
    AR1 = *(AR7 + 2);
    TC1 = (AR1 < AR2);
    if (TC1) goto loc_22039;
    AR3 = 0x2400;
    AR2 = *(AR5 + 2);
    TC1 = (AR2 >= AR3);
    if (TC1) goto loc_2204D;
loc_22039:
    AR2 = 0x2000;
    TC1 = (AR1 < AR2);
    if (TC1) goto loc_2204F;
    AR1 = *(AR5 + 2);
    TC1 = (AR1 < AR2);
    if (!TC1) T0 = 5;
    goto loc_2204F;
loc_2204D:
    T0 = 6;
loc_2204F:
    XAR0 = AR6;
    T1 = 0x20;
    sub_21A7C();
    AR1 = 0x7c00;
    AR4 = *(AR7 + 6);
    TC1 = (AR1 < T0);
    if (!TC1) AR1 = 0xccd;
    if (!TC1) T0 = max(AR1, T0);
    XAR0 = (AR5 + 5);
    AR1 = *(AR7 + 2);
    T1 = +AR7;
    if (AR4 <= 0) AR2 = AR1;
    AR3 = *(AR5 + 2);
    if (AR4 > 0) AR2 = AR3;
    SP[0x0] = AR1;
    if (TC1) T0 = 0x7c00;
    SP[0x1] = AR2;
    AR1 = *(AR5 + 7);
    SP[0x2] = AR3;
    SP[0x3] = AR1;
    SP[0x4] = T2;
    AR3 = -AR7;
    XAR2 = dbl(ST0);
    XAR1 = AR6;
    sub_21CA8();
    T1 = -AR5;
    AR1 = *(AR5 + 2);
    AR2 = *(AR5 + 7);
    XAR0 = AR7;
    *(AR5 + 0) = T0;
    sub_21EC4();
    AR3 = -AR5;
    AR1 = 0x3334;
    TC1 = (AR3 < AR1);
    if (TC1) goto loc_220C3;
    AR2 = 0x3333;
    AR1 = *(AR5 + 7);
    TC1 = (AR1 < AR2);
    if (TC1) goto loc_22107;
loc_220C3:
    AR2 = 0x3334;
    AR1 = *(AR5 + 7);
    TC1 = (AR1 < AR2);
    if (TC1) goto loc_220D8;
    AR2 = 0x3333;
    TC1 = (AR3 < AR2);
    if (TC1) goto loc_220FF;
loc_220D8:
    AR2 = 0x199a;
    TC1 = (AR2 >= AR1);
    if (TC1) goto loc_220E9;
    AR1 = AR1 >> 1;
    TC1 = (AR3 < AR1);
    if (TC1) goto loc_220FF;
loc_220E9:
    AC0 = *AR5;
    AC0 += *(AR5 + 2);
    AC0 = AC0 >> 1;
    *(AR5 + 1) = AC0;
    AC0 = -AR5;
    AC0 += *(AR5 + 7);
    AC0 = AC0 >> 1;
    *(AR5 + 6) = AC0;
    goto loc_2210F;
loc_220FF:
    AR1 = *AR5;
    *(AR5 + 1) = AR1;
    AR1 = -AR5;
    goto loc_2210D;
loc_22107:
    AR1 = *(AR5 + 2);
    *(AR5 + 1) = AR1;
    AR1 = *(AR5 + 7);
loc_2210D:
    *(AR5 + 6) = AR1;
loc_2210F:
    T0 = *(AR5 + 0);
    SP += 9;
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T2 = POP();
    return;
}

/* @@ 0x0002211F sub_2211F | 467B | lifted | callers(1): sub_223F0 */
void sub_2211F(void)
{
    BRC0 = 0xe;
    AR0 += 0x1a;
    || AR4 = T1;
    AR1 += 0x14;
    || PUSH(T3); PUSH(T2);
    T3 = T0;
    || T1 = 0;
    BRC1 = 3;
    BLOCK_REPEAT(BRC + 1, loc_2214A)  /* loop through loc_2214A */
    || PUSH(XAR5);
    AR1 += 0x18;
    XAR3 = AR1;
    || BLOCK_REPEAT(BRC + 1, loc_22146)  /* loop through loc_22146 */
    T2 = *AR3++;
    TC1 = (T1 >= T2);
loc_22146:
    if (!TC1) T1 = T2;
loc_2214A:
    BRC0 = 0xe;
    BLOCK_REPEAT(BRC + 1, loc_22171)  /* loop through loc_22171 */
    || T0 = 0;
    AR0 += 0x1a;
    if (AR2 <= 0) goto loc_22171;
    T2 = AR2 - 1;
    BRC1 = T2;
    XAR3 = AR0;
    AR3 -= 0x16;
    || BLOCK_REPEAT(BRC + 1, loc_2216D)  /* loop through loc_2216D */
    T2 = *AR3++;
    TC1 = (T0 >= T2);
loc_2216D:
    if (!TC1) T0 = T2;
loc_22171:
    AR0 += -0x186;
    if (T1 == 0) goto loc_222D4;
    AR1 += -0x17c;
    if (T0 == 0) goto loc_222B7;
    AR3 = T3;
    || HI(AC0) = T0;
    T2 = EXP(AC0);
    AR3 -= T2;
    HI(AC1) = T1;
    AC0 = AR3;
    T2 = EXP(AC1);
    AR3 = AR4;
    AR3 -= T2;
    AC0 = max(AR3, AC0);
    || T1 = AR4;
    T0 = AC0;
    T3 -= T0;
    T1 -= T0;
    T2 = T3;
    if (T1 > 0) goto loc_22213;
    TC1 = (AR4 == T0);
    if (TC1) goto loc_221F5;
    AR3 = -0xf;
    TC1 = (AR3 < T1);
    if (TC1) goto loc_221CA;
    BRC0 = 0xe;
    XAR4 = AR0;
    || BLOCK_REPEAT(BRC + 1, loc_221C4)  /* loop through loc_221C4 */
    XAR3 = AR4;
    || REPEAT(3 + 1)  /* next instruction */
    *AR3++ = 0;
loc_221C4:
    AR4 += 0x1a;
    goto loc_22237;
loc_221CA:
    XAR3 = AR0;
    || BRC0 = 0xe;
    AR1 += 0x2c;
    || T3 = -T1;
    BRC1 = 3;
    BLOCK_REPEAT(BRC + 1, loc_221EF)  /* loop through loc_221EF */
    || T1 = -T3;
    XAR4 = AR1;
    XAR5 = AR3;
    || BLOCK_REPEAT(BRC + 1, loc_221EA)  /* loop through loc_221EA */
    AC0 = *AR4++;
    AC0 = AC0 << T1;
loc_221EA:
    *AR5++ = AC0;
    AR3 += 0x1a;
loc_221EF:
    AR1 += 0x18;
    goto loc_22237;
loc_221F5:
    BRC0 = 0xe;
    AR1 += 0x2c;
    XAR3 = AR0;
    || BLOCK_REPEAT(BRC + 1, loc_2220E)  /* loop through loc_2220E */
    XAR4 = AR1;
    XAR5 = AR3;
    || REPEAT(3 + 1)  /* next instruction */
    *AR5++ = *AR4++;
    AR3 += 0x1a;
loc_2220E:
    AR1 += 0x18;
    goto loc_22237;
loc_22213:
    BRC0 = 0xe;
    AR1 += 0x2c;
    BRC1 = 3;
    XAR3 = AR0;
    || BLOCK_REPEAT(BRC + 1, loc_22234)  /* loop through loc_22234 */
    XAR4 = AR1;
    XAR5 = AR3;
    || BLOCK_REPEAT(BRC + 1, loc_2222F)  /* loop through loc_2222F */
    AC0 = (*AR4++ << 16);
    AC0 = AC0 << T1;
loc_2222F:
    *AR5++ = HI(AC0);
    AR3 += 0x1a;
loc_22234:
    AR1 += 0x18;
loc_22237:
    if (T2 > 0) goto loc_2228F;
    AR1 = -0xf;
    TC1 = (AR1 >= T2);
    if (TC1) goto loc_22271;
    if (T2 >= 0) goto loc_222EC;
    BRC0 = 0xe;
    AR0 += 4;
    BLOCK_REPEAT(BRC + 1, loc_2226B)  /* loop through loc_2226B */
    || AR1 = -T2;
    if (AR2 <= 0) goto loc_2226B;
    T1 = AR2 - 1;
    BRC1 = T1;
    XAR3 = AR0;
    XAR4 = AR3;
    BLOCK_REPEAT(BRC + 1, loc_22269)  /* loop through loc_22269 */
    || T1 = -AR1;
    AC0 = *AR3++;
    AC0 = AC0 << T1;
loc_22269:
    *AR4++ = AC0;
loc_2226B:
    AR0 += 0x1a;
    goto loc_222EC;
loc_22271:
    AR1 = AR2 - 1;
    CSR = AR1;
    BRC0 = 0xe;
    AR0 += 4;
    || BLOCK_REPEAT(BRC + 1, loc_22289)  /* loop through loc_22289 */
    if (AR2 <= 0) goto loc_22289;
    XAR3 = AR0;
    || REPEAT(CSR + 1)  /* next instruction */
    *AR3++ = 0;
loc_22289:
    AR0 += 0x1a;
    goto loc_222EC;
loc_2228F:
    BRC0 = 0xe;
    AR0 += 4;
    || T1 = T2;
    AR1 = AR2 - 1;
    || BLOCK_REPEAT(BRC + 1, loc_222B2)  /* loop through loc_222B2 */
    if (AR2 <= 0) goto loc_222B2;
    BRC1 = AR1;
    XAR3 = AR0;
    XAR4 = AR3;
    || BLOCK_REPEAT(BRC + 1, loc_222B0)  /* loop through loc_222B0 */
    AC0 = (*AR3++ << 16);
    AC0 = AC0 << T1;
loc_222B0:
    *AR4++ = HI(AC0);
loc_222B2:
    AR0 += 0x1a;
    goto loc_222EC;
loc_222B7:
    BRC0 = 0xe;
    AR1 += 0x2c;
    || BLOCK_REPEAT(BRC + 1, loc_222CD)  /* loop through loc_222CD */
    XAR2 = AR0;
    XAR3 = AR1;
    || REPEAT(3 + 1)  /* next instruction */
    *AR2++ = *AR3++;
    AR1 += 0x18;
loc_222CD:
    AR0 += 0x1a;
    T3 = AR4;
    goto loc_222EA;
loc_222D4:
    BRC0 = 0xe;
    BLOCK_REPEAT(BRC + 1, loc_222E1)  /* loop through loc_222E1 */
    XAR3 = AR0;
    || REPEAT(3 + 1)  /* next instruction */
    *AR3++ = 0;
loc_222E1:
    AR0 += 0x1a;
    if (T0 != 0) goto loc_222EA;
    T0 = 0;
    goto loc_222EC;
loc_222EA:
    T0 = T3;
loc_222EC:
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x000222F2 sub_222F2 | 122B | lifted | callers(1): sub_223F0 */
void sub_222F2(void)
{
    XAR2 = AR0;
    XAR3 = AR0;
    || BRC0 = 0xe;
    AR2 += 0x1a;
    || PUSH(T2);
    AR0 += 0x1d;
    || PUSH(XAR5);
    SP += -1;
    AR3 += 0x1e;
    || BLOCK_REPEAT(BRC + 1, loc_22361)  /* loop through loc_22361 */
    XAR4 = AR0;
    XAR1 = AR3;
    T1 = *AR4;
    if (T0 <= 0) goto loc_2233A;
    T2 = T0 - 1;
    BRC1 = T2;
    AR4++;
    || BLOCK_REPEAT(BRC + 1, loc_22338)  /* loop through loc_22338 */
    T2 = *AR4++;
    TC1 = (T1 < T2);
    if (TC1) goto loc_22336;
    AC0 = (-0x1d5e << 16);
    AC0 = (ulong)AC0 << 0;
    AC0 = T1 * AC0;
    T2 = HI(AC0);
loc_22336:
    T1 = T2;
loc_22338:
    *AR1++ = T1;
loc_2233A:
    if (T0 <= 0) goto loc_2235B;
    T1 = T0 - 1;
    BRC1 = T1;
    XAR5 = AR3;
    XAR4 = AR2;
    XAR1 = AR4;
    || BLOCK_REPEAT(BRC + 1, loc_22359)  /* loop through loc_22359 */
    T1 = *AR4++;
    T1 = *AR5++ - T1;
    if (T1 < 0) T1 = 0;
loc_22359:
    *AR1++ = T1;
loc_2235B:
    AR3 += 0x1a;
    AR2 += 0x1a;
loc_22361:
    AR0 += 0x1a;
    SP += 1;
    XAR5 = POP();
    T2 = POP();
    return;
}

/* @@ 0x0002236C sub_2236C | 132B | lifted | callers(1): sub_223F0 */
void sub_2236C(void)
{
    AR2 = T1;
    T1 = T0;
    || PUSH(T2);
    SP += -2;
    if (T1 == 0) goto loc_223E6;
    AC0 = dbl(*(AR0 + 0xe));
    AC3 = AC0 << 1;
    AC0 = dbl(*(AR0 + 0xc));
    AC0 = dbl(+AR0);
    || AC1 = AC0 << 1;
    AC0 = AC0 << 1;
    AC0 += dbl(*(AR0 + 2));
    AC2 = AC0 + dbl(*(AR0 + 6));
    AC0 = dbl(*(AR0 + 6));
    AC0 = AC0 << 1;
    AC0 += AC2;
    AC2 = dbl(*(AR0 + 8));
    AC2 = AC2 << 2;
    AC2 += AC0;
    AC0 = dbl(*(AR0 + 0xa));
    AC2 += dbl(*(AR0 + 0xa));
    AC0 = AC0 << 2;
    AC0 += AC2;
    AC2 = AC1 << 1;
    AC2 += AC0;
    AC2 += dbl(*(AR0 + 0xe));
    AC0 = AC3 << 1;
    AC0 += AC2;
    AC0 += AC1;
    || T0 = AR1;
    AC0 += AC3;
    AC1 = AC0 << 0;
    T2 = EXP(AC1);
    XAR1 = SP[0x0];
    || AR0 = AR2;
    AC0 = AC0 << T2;
    || T0 -= T2;
    sub_24152();
    T1 = SP[0x0];
    T1 -= 7;
    HI(AC0) = T0;
    AC0 = AC0 << T1;
    T0 = HI(AC0);
    goto loc_223EA;
loc_223E6:
    T0 = 0x400;
loc_223EA:
    SP += 2;
    T2 = POP();
    return;
}

/* @@ 0x000223F0 sub_223F0 | 1363B | lifted | callers(1): sub_23BA2 | strings: 1.00-0000 */
void sub_223F0(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    T3 = 0x2a;
    || PUSH(XAR7);
    XAR5 = AR0;
    || PUSH(XAR6);
    SP += -0x62;
    XAR3 = AR5;
    XAR4 = AR5;
    dbl(SP[0x48]) = XAR2;
    SSP = T0;
    XAR6 = SP[0x0];
    dbl(SP[0x4a]) = XAR1;
    XAR2 = AR5;
    || BRC0 = 3;
    AR3 += 0x3;  /* hidden in IDA */
    || SP = T1;
    T3 -= SSP;
    || AR4 += 0x2c;
    AR2 += 0x34;
    || BLOCK_REPEAT(BRC + 1, loc_22451)  /* loop through loc_22451 */
    AR1 = *AR3;
    *(AR3 + 1) = AR1;
    AR1 = -AR3;
    *(AR3 + 6) = AR1;
    AR1 = *(AR3 + 0xa);
    *(AR3 + 0xb) = AR1;
    AR1 = *(AR3 + 0xf);
    *(AR3 + 0x10) = AR1;
    XAR7 = AR2;
    XAR1 = AR4;
    || REPEAT(7 + 1)  /* next instruction */
    *AR7++ = *AR1++;
    AR4 -= 8;
    AR2 -= 8;
loc_22451:
    AR3--;
    T1 = *(AR5 + 0x3c);
    XAR0 = dbl(SP[0x48]);
    XAR1 = dbl(SP[0x4a]);
    T0 = SP;
    AR2 = SSP;
    sub_2211F();
    SP = T0;
    XAR0 = dbl(SP[0x48]);
    T0 = SSP;
    sub_222F2();
    AR1 = *(AR5 + 0x3c);
    AR2 = SP;
    TC1 = (AR1 < AR2);
    if (TC1) goto loc_22480;
    AR2 = AR1;
    AR2 -= SP;
    goto loc_22484;
loc_22480:
    AR1 = SP;
    || AR2 -= AR1;
loc_22484:
    SP[0x4f] = AR1;
    || AR1 = 4;
    TC1 = (AR1 >= T3);
    SP[0x4e] = AR2;
    || AC1 = 0;
    if (TC1) goto loc_224C6;
    AR1 = T3 - 5;
    BRC0 = AR1;
    XAR4 = SP[0x2];
    XAR3 = dbl(SP[0x4a]);
    T2 = T3 - 4;
    AR3 -= T3;
    AR3 += 0x30;
    || BLOCK_REPEAT(BRC + 1, loc_224C1)  /* loop through loc_224C1 */
    AC0 = 0;
    XAR2 = AR3;
    REPEAT(0xe + 1)  /* next instruction */
    AC0 += *AR2;
    || AR2 += 0x18;
    AR1 = SP[0x4e];
    T1 = -AR1;
    AC1 += AC0;
    AR3++;
    || AC0 = AC0 << T1;
loc_224C1:
    dbl(*AR4++) = AC0;
    goto loc_224C8;
loc_224C6:
    T2 = 0;
loc_224C8:
    XAR7 = dbl(SP[0x4a]);
    AR1 = 0x23;
    TC1 = (T2 >= AR1);
    AR7 -= T3;
    || AC0 = 0;
    if (TC1) goto loc_2250B;
    AR1 = 0x22;
    XAR2 = SP[0x2];
    || AR1 -= T2;
    XAR3 = dbl(SP[0x48]);
    BRC0 = AR1;
    || AC2 = T2;
    AC3 = XAR2;
    AC2 = (ulong)AC2 << 1;
    AC3 += AC2;
    XAR2 = AC3;
    AR3 += 0x1a;
    || BLOCK_REPEAT(BRC + 1, loc_22507)  /* loop through loc_22507 */
    AC2 = 0;
    XAR4 = AR3;
    REPEAT(0xe + 1)  /* next instruction */
    AC2 += *AR4;
    || AR4 += 0x1a;
    dbl(*AR2++) = AC2;
loc_22507:
    AR3++;
    || AC0 += AC2;
loc_2250B:
    AR1 = SP[0x4e];
    T1 = -AR1;
    XAR2 = SP[0x2];
    || AC1 = AC1 << T1;
    AC0 = 0;
    || AC1 += AC0;
    dbl(SP[0x50]) = AC1;
    || REPEAT(7 + 1)  /* next instruction */
    AC0 += dbl(*AR2++);
    BRC0 = 0x1a;
    || AR4 = 0;
    XAR3 = AR2;
    || AR1 = 1;
    SP[0x52] = AR4;
    || AC1 = AC0 | 0;
    AR3 -= 0x10;
    || BLOCK_REPEAT(BRC + 1, loc_22546)  /* loop through loc_22546 */
    AC0 += dbl(*AR2++);
    AC0 -= dbl(*AR3++);
    TC1 = (AC1 >= AC0);
    if (!TC1) SP[0x52] = AR1;
    if (!TC1) AC1 = AC0 | 0;
loc_22546:
    AR1 += 1;
    AC0 = dbl(SP[0x50]);
    AR1 = SP[0x4f];
    || T1 = EXP(AC0);
    AC0 = dbl(SP[0x50]);
    AC0 = AC0 << T1;
    || AR1 -= T1;
    dbl(SP[0x50]) = AC0;
    || AC0 = AC1 << 0;
    T1 = EXP(AC0);
    SP[0x53] = AR1;
    AR1 = SP[0x4f];
    || AC0 = AC1 << T1;
    dbl(SP[0x54]) = AC0;
    AC0 = dbl(SP[0x50]);
    || AR1 -= T1;
    SP[0x56] = AR1;
    if (AC0 == 0) T2 = 0x7fff;
    if (AC0 == 0) goto loc_225A1;
    T0 = AR1;
    T1 = SP[0x50];
    AC0 = dbl(SP[0x54]);
    AR0 = SP[0x53];
    XAR1 = SP[0x0];
    sub_24152();
    T1 = SP[0x0];
    T1 -= 1;
    HI(AC0) = T0;
    AC0 = AC0 << T1;
    T0 = HI(AC0);
    AC0 = (0x2000 << 16);
    || AC1 = T0;
    AC0 -= (AC1 << 15);
    AC0 = AC0 << 2;
    T2 = HI(AC0);
loc_225A1:
    AR1 = SP[0x52];
    XAR3 = SP[0x2];
    T1 = SP[0x56];
    || AC1 = AR1;
    AC0 = XAR3;
    T0 = SP[0x54];
    || AC1 = (ulong)AC1 << 1;
    AR1 = SP[0x4f];
    || AC0 += AC1;
    XAR0 = AC0;
    sub_2236C();
    AR1 = SP[0x52];
    XAR3 = &0x110000;
    HI(AC1) = AR1;
    AC0 = XAR3;
    AC1 -= AC0;
    HI(AC0) = T0;
    XAR3 = AR7;
    || AC1 = AC1 << 8;
    AR1 = SP[0x53];
    || AC1 += AC0;
    AR3 += 0x18;
    || AC0 = AC1 >> 16;
    *(AR5 + 0xf) = AR1;
    dbl(SP[0x54]) = XAR3;
    || AC0 = AC0 << 2;
    *AR5 = AC0;
    AR1 = SP[0x52];
    XAR3 = dbl(SP[0x48]);
    AC0 = dbl(SP[0x50]);
    || T3 -= 4;
    AR7 += 0x30;  /* hidden in IDA */
    || -AR5 = T2;
    dbl(SP[0x50]) = XAR3;
    || AR1 += 8;
    SSP += 4;
    dbl(SP[0x58]) = XAR7;
    || TC1 = (T3 >= AR1);
    *(AR5 + 0xa) = HI(AC0);
    AR3 += 0x1a;  /* hidden in IDA */
    || dbl(SP[0x5a]) = XAR3;
    if (TC1) goto loc_22633;
    AR1 = SP[0x52];
    TC1 = (AR1 < T3);
    if (TC1) goto loc_22625;
    AR1 -= T3;
    SP[0x5c] = AR1;
    || AR1 = 0;
    SP[0x56] = AR1;
    || AR1 = 8;
    SP[0x53] = AR1;
    goto loc_2263F;
loc_22625:
    AR1 = T3;
    AR1 -= SP[0x52];
    SP[0x56] = AR1;
    || AR1 = 8;
    AR1 -= SP[0x56];
    goto loc_22639;
loc_22633:
    AR1 = 8;
    SP[0x56] = AR1;
    || AR1 = 0;
loc_22639:
    SP[0x53] = AR1;
    || AR1 = 0;
    SP[0x5c] = AR1;
loc_2263F:
    if (T3 <= 0) goto loc_2264F;
    AR1 = T3 - 1;
    CSR = AR1;
    XAR3 = dbl(SP[0x54]);
    REPEAT(CSR + 1)  /* next instruction */
    *AR3++ = 0;
loc_2264F:
    AR1 = 0x2a;
    TC1 = (T3 >= AR1);
    if (TC1) goto loc_22666;
    AR1 = SSP;
    AR1 -= 1;
    CSR = AR1;
    XAR3 = dbl(SP[0x50]);
    REPEAT(CSR + 1)  /* next instruction */
    *AR3++ = 0;
loc_22666:
    AR1 = 0x23;
    XAR7 = AR5;
    || AR1 -= T3;
    SP[0x5d] = AR1;
    || AR1 = 8;
    AR7 += 0x14;  /* hidden in IDA */
    || SP[0x5e] = AR1;
loc_22678:
    AR1 = SP[0x56];
    if (AR1 <= 0) AC0 = 0;
    if (AR1 <= 0) dbl(SP[0x60]) = AC0;
    if (AR1 <= 0) goto loc_226B9;
    AR1 = SP[0x52];
    XAR3 = dbl(SP[0x58]);
    XAR2 = dbl(SP[0x54]);
    AR3 += AR1;
    AR2 += AR1;  /* hidden in IDA */
    || AR1 = SP[0x56];
    AR1 -= 1;
    CSR = AR1;
    REPEAT(CSR + 1)  /* next instruction */
    || AC0 = 0;
    AC0 += *AR2++;
    AR1 = SP[0x56];
    AR1 -= 1;
    CSR = AR1;
    dbl(SP[0x60]) = AC0;
    REPEAT(CSR + 1)  /* next instruction */
    || AC0 = 0;
    AC0 += *AR3++;
    AC1 = dbl(SP[0x60]);
    AC1 += AC0;
    dbl(SP[0x60]) = AC1;
loc_226B9:
    AR1 = SP[0x53];
    if (AR1 <= 0) AC1 = 0;
    if (AR1 <= 0) goto loc_226EC;
    AR1 = SP[0x5c];
    XAR3 = dbl(SP[0x5a]);
    XAR2 = dbl(SP[0x50]);
    AR3 += AR1;
    AR2 += AR1;  /* hidden in IDA */
    || AR1 = SP[0x53];
    AR1 -= 1;
    CSR = AR1;
    REPEAT(CSR + 1)  /* next instruction */
    || AC1 = 0;
    AC1 += *AR2++;
    AR1 = SP[0x53];
    AR1 -= 1;
    CSR = AR1;
    REPEAT(CSR + 1)  /* next instruction */
    || AC0 = 0;
    AC0 += *AR3++;
    AC1 += AC0;
loc_226EC:
    AC3 = 0;
    if (T3 <= 0) goto loc_226FE;
    AR1 = T3 - 1;
    CSR = AR1;
    XAR3 = dbl(SP[0x54]);
    REPEAT(CSR + 1)  /* next instruction */
    AC3 += *AR3++;
loc_226FE:
    AC0 = 0;
    if (T3 <= 0) goto loc_22710;
    AR1 = T3 - 1;
    CSR = AR1;
    XAR3 = dbl(SP[0x58]);
    REPEAT(CSR + 1)  /* next instruction */
    AC0 += *AR3++;
loc_22710:
    AR1 = 0x23;
    TC1 = (T3 >= AR1);
    AC3 += AC0;
    || AC2 = 0;
    if (TC1) goto loc_2272B;
    AR1 = SP[0x5d];
    AR1 -= 1;
    CSR = AR1;
    XAR3 = dbl(SP[0x50]);
    REPEAT(CSR + 1)  /* next instruction */
    AC2 += *AR3++;
loc_2272B:
    AR1 = 0x23;
    TC1 = (T3 >= AR1);
    AC0 = 0;
    if (TC1) goto loc_22744;
    AR1 = SP[0x5d];
    AR1 -= 1;
    CSR = AR1;
    XAR3 = dbl(SP[0x5a]);
    REPEAT(CSR + 1)  /* next instruction */
    AC0 += *AR3++;
loc_22744:
    AR1 = SP[0x4e];
    T1 = -AR1;
    AC2 += AC0;
    AC0 = AC3 << T1;
    T1 = -AR1;
    || AC0 += AC2;
    AC0 = dbl(SP[0x60]);
    || AC2 = AC0 | 0;
    AC0 = AC0 << T1;
    if (AC2 == 0) *AR7 = 0x6000;
    AC0 += AC1;
    if (AC2 == 0) goto loc_227A1;
    AC1 = AC2 << 0;
    T2 = EXP(AC1);
    T0 = SP[0x4f];
    || AC1 = AC0 << 0;
    AR0 = SP[0x4f];
    || T1 = EXP(AC1);
    XAR1 = SP[0x1];
    || T0 -= T1;
    AR0 -= T2;
    || AC2 = AC2 << T2;
    T1 = HI(AC2);
    || AC0 = AC0 << T1;
    sub_24152();
    T1 = SP[0x1];
    T1 -= 1;
    HI(AC0) = T0;
    AC0 = AC0 << T1;
    T0 = HI(AC0);
    AC0 = T0;
    AC1 = AC0 << 13;
    AC1 += (AC0 << 14);
    AC0 = (0x1800 << 16);
    AC0 -= AC1;
    AC0 = AC0 << 2;
    *AR7 = HI(AC0);
loc_227A1:
    XAR3 = dbl(SP[0x5a]);
    AR3 += 0x34;  /* hidden in IDA */
    || dbl(SP[0x5a]) = XAR3;
    XAR3 = dbl(SP[0x50]);
    AR3 += 0x34;  /* hidden in IDA */
    || dbl(SP[0x50]) = XAR3;
    XAR3 = dbl(SP[0x58]);
    AR3 += 0x30;  /* hidden in IDA */
    || dbl(SP[0x58]) = XAR3;
    XAR3 = dbl(SP[0x54]);
    SP[0x5e] += -1;
    AR1 = SP[0x5e];
    AR7++;
    AR3 += 0x30;  /* hidden in IDA */
    || dbl(SP[0x54]) = XAR3;
    if (AR1 != 0) goto loc_22678;
    AR1 = 0x12;
    TC1 = (AR1 < T3);
    if (TC1) goto loc_22802;
    XAR3 = dbl(SP[0x48]);
    AR1 = SSP;
    XAR2 = dbl(SP[0x4a]);
    AR3 += AR1;
    || BRC0 = 0xf;
    AR3 -= 0x18;
    || BLOCK_REPEAT(BRC + 1, loc_227FC)  /* loop through loc_227FC */
    XAR1 = AR2;
    XAR4 = AR3;
    || REPEAT(0x17 + 1)  /* next instruction */
    *AR1++ = *AR4++;
    AR3 += 0x1a;
loc_227FC:
    AR2 += 0x18;
    goto loc_22882;
loc_22802:
    XAR7 = dbl(SP[0x4a]);
    AR1 = 0x18;
    AR1 -= SSP;
    SP[0x52] = AR1;
    AR1 = SSP;
    XAR3 = AR7;
    AR3 += AR1;
    AR3 -= 0x4;  /* hidden in IDA */
    || dbl(SP[0x4a]) = XAR3;
    T2 = 0x10;
    XAR3 = AR7;
    AR3 -= AR1;
    AR3 += 0x18;  /* hidden in IDA */
    || dbl(SP[0x50]) = XAR3;
    XAR3 = dbl(SP[0x48]);
    dbl(SP[0x54]) = XAR3;
loc_22832:
    T1 = *(AR5 + 0x3c);
    XAR1 = dbl(SP[0x4a]);
    T0 = SP[0x52];
    AR2 = SP;
    XAR0 = AR7;
    sub_28311();
    AR1 = 0x2a;
    TC1 = (T3 >= AR1);
    if (TC1) goto loc_2285F;
    AR1 = SSP;
    AR1 -= 1;
    CSR = AR1;
    XAR3 = dbl(SP[0x54]);
    XAR2 = dbl(SP[0x50]);
    REPEAT(CSR + 1)  /* next instruction */
    *AR2++ = *AR3++;
loc_2285F:
    XAR3 = dbl(SP[0x4a]);
    AR3 += 0x18;  /* hidden in IDA */
    || dbl(SP[0x4a]) = XAR3;
    XAR3 = dbl(SP[0x50]);
    AR3 += 0x18;  /* hidden in IDA */
    || dbl(SP[0x50]) = XAR3;
    XAR3 = dbl(SP[0x54]);
    AR7 += 0x18;
    || T2 -= 1;
    AR3 += 0x1a;  /* hidden in IDA */
    || dbl(SP[0x54]) = XAR3;
    if (T2 != 0) goto loc_22832;
loc_22882:
    AR1 = SP;
    *(AR5 + 0x3c) = AR1;
    AR1 = *(AR5 + 1);
    if (AR1 <= 0) goto loc_228E0;
    AR2 = *(AR5 + 0xf);
    AR3 = 2;
    AR2 = *(AR5 + 0x10) - AR2;
    TC1 = (AR2 < AR3);
    if (TC1) goto loc_228E0;
    T1 = 2;
    AC0 = *(AR5 + 0xa);
    T1 -= AR2;
    AR3 = *(AR5 + 0xb);
    AC0 = AC0 << T1;
    AR2 = AC0;
    TC1 = (AR3 < AR2);
    if (TC1) goto loc_228E0;
    AR2 = -AR5;
    AR3 = *(AR5 + 6);
    || AR2 = AR2 >> 1;
    TC1 = (AR2 < AR3);
    if (TC1) goto loc_228E0;
    AR1 -= 0x5000;
    XAR3 = AR5;
    *AR5 = AR1;
    || BRC0 = 7;
    AR3 += 0x14;
    || BLOCK_REPEAT(BRC + 1, loc_228DE)  /* loop through loc_228DE */
    AR1 = *(AR3 + 8);
    AR2 = *AR3;
    TC1 = (AR1 >= AR2);
    if (!TC1) *AR3 = AR1;
loc_228DE:
    AR3++;
loc_228E0:
    AR1 = *AR5;
    if (AR1 >= 0) goto loc_22937;
    AR2 = *(AR5 + 0x10);
    AR3 = 2;
    AR2 = *(AR5 + 0xf) - AR2;
    TC1 = (AR2 < AR3);
    if (TC1) goto loc_22937;
    T1 = 2;
    AC0 = *(AR5 + 0xb);
    T1 -= AR2;
    AR3 = *(AR5 + 0xa);
    AC0 = AC0 << T1;
    AR2 = AC0;
    TC1 = (AR3 < AR2);
    if (TC1) goto loc_22937;
    AR2 = *(AR5 + 6);
    AR3 = -AR5;
    || AR2 = AR2 >> 1;
    TC1 = (AR2 < AR3);
    if (TC1) goto loc_22937;
    AR1 += 0x5000;
    *(AR5 + 1) = AR1;
    || BRC0 = 7;
    AR5 += 0x14;
    || BLOCK_REPEAT(BRC + 1, loc_22935)  /* loop through loc_22935 */
    AR1 = *AR5;
    AR2 = *(AR5 + 8);
    TC1 = (AR1 >= AR2);
    if (!TC1)  /* next instruction; address phase always runs */
    *(AR5 + 8) = AR1;
loc_22935:
    AR5++;
loc_22937:
    SP += 0x62;
    XAR6 = POP();
    XAR7 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x00022943 sub_22943 | 81B | lifted | callers(2): sub_24D78, sub_28CF4 */
void sub_22943(void)
{
    PUSH(XAR5);
    AC0 = 0;
    T1 = 0x38;
    XAR5 = AR0;
    || T0 = 0;
    *AR5 = 1;
    *(AR5 + 1) = 0xe;
    +AR5 = -1;
    *(AR5 + 2) = 0x6014;
    *(AR5 + 3) = -1;
    *(AR5 + 8) = 0x4000;
    *(AR5 + 9) = 0;
    *(AR5 + 0x43) = 0;
    AR0 += 0xa;  /* hidden in IDA */
    || dbl(*(AR5 + 6)) = AC0;
    sub_2B5C0();
    *(AR5 + 0x42) = 0x3333;
    *(AR5 + 0x44) = 0;
    *(AR5 + 0x45) = 0x3800;
    *(AR5 + 0x46) = 0;
    XAR5 = POP();
    return;
}

/* @@ 0x00022994 sub_22994 | 137B | lifted | callers(1): sub_22A89 */
void sub_22994(void)
{
    AR2 = -0x77ff;
    TC1 = (T1 >= AR2);
    if (!TC1) T1 = -0x77ff;
    AR4 = T1;
    if (T0 <= 0) goto loc_229D9;
    AR2 = T0 - 1;
    BRC0 = AR2;
    HI(AC1) = AR1;
    || SATD = 1;
    XAR3 = AR0;
    || AC0 = AC1 | 0;
    AR3 += AR2;
    || BLOCK_REPEAT(BRC + 1, loc_229D7)  /* loop through loc_229D7 */
    AR2 = *AR3;
    || HI(AC2) = AR4;
    AC2 -= AC0;
    || TC1 = (AR2 >= AR4);
    if (!TC1) *AR3 = AR4;
    AR2 = -0x77ff;
    || AR4 = HI(AC2);
    TC1 = (AR4 >= AR2);
    if (!TC1) AR4 = -0x77ff;
loc_229D7:
    AR3--;
loc_229D9:
    AR2 = 0x37;
    TC1 = (T0 >= AR2);
    if (TC1) goto loc_22A19;
    AR2 = T0 + 1;
    AR1 = 0x36;
    || HI(AC1) = AR1;
    AR1 -= T0;
    BRC0 = AR1;
    SATD = 1;
    AC0 = AC1 | 0;
    AR0 += AR2;
    || BLOCK_REPEAT(BRC + 1, loc_22A17)  /* loop through loc_22A17 */
    AR1 = *AR0;
    || HI(AC2) = T1;
    AC2 -= AC0;
    || TC1 = (AR1 >= T1);
    if (!TC1) *AR0 = T1;
    AR1 = -0x77ff;
    || T1 = HI(AC2);
    TC1 = (T1 >= AR1);
    if (!TC1) T1 = -0x77ff;
loc_22A17:
    AR0++;
loc_22A19:
    SATD = 0;
    return;
}

/* @@ 0x00022A1D sub_22A1D | 108B | lifted | callers(2): sub_22A89, sub_22FE6 */
void sub_22A1D(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR6);
    PUSH(XAR7);
    XAR5 = AR0;
    SP += -4;
    XAR6 = AR3;
    XAR7 = AR1;
    || T2 = T0;
    SP[0x2] = AR2;
    || T3 = T1;
    if (T2 != 0) goto loc_22A52;
    XAR1 = AR5;
    XAR0 = SP[0x1];
    T1 = word_1973E;
    XAR2 = AR6;
    T0 = *(AR5 + 2);
    || AR1 += 8;
    sub_2AEBF();
    goto loc_22A55;
loc_22A52:
    SP[0x1] = 0;
loc_22A55:
    XAR2 = SP[0x0];
    AR3 = SP[0x2];
    XAR0 = AR7;
    XAR1 = AR5;
    || T1 = T3;
    XAR4 = AR6;
    || T0 = T2;
    sub_26CEB();
    AR1 = SP[0x1];
    *(AR7 + 9) = AR1;
    XAR0 = AR7;
    XAR1 = AR5;
    || T0 = 1;
    sub_2ABFB();
    SP += 4;
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x00022A89 sub_22A89 | 354B | lifted | callers(1): sub_298B1 */
void sub_22A89(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR6);
    PUSH(XAR7);
    SP += -8;
    XAR5 = AR1;
    XAR6 = AR3;
    SP[0x4] = T1;
    dbl(ST0) = XAR0;
    XAR7 = AR2;
    || T2 = T0;
    sub_2A937();
    XAR0 = dbl(ST0);
    T1 = 0x48;
    T0 = 0;
    || T3 = T0;
    sub_2B5C0();
    XAR0 = SP[0x2];
    XAR1 = dbl(ST0);
    sub_2B62F();
    AR1 = 2;
    TC1 = (AR1 >= T3);
    if (TC1) goto loc_22BD1;
    AR1 = SP[0x4];
    XAR3 = AR5;
    AC1 = (0x5000 << 16);
    AR1 = 1;
    || HI(AC0) = AR1;
    *AR7 = AR1;
    AR3 += 0x8;  /* hidden in IDA */
    || *AR5 = AR1;
    AR1 = 0xff;
    || AC0 -= AC1;
    *(AR7 + 1) = AR1;
    || T3 = HI(AC0);
    *(AR5 + 1) = AR1;
    || REPEAT(0x37 + 1)  /* next instruction */
    *AR3++ = -0x77ff;
    AR1 = 0xa3;
    TC1 = (T2 == AR1);
    if (TC1) goto loc_22B29;
    T0 = T2 - 0x80;
    AC0 = (0 << 16);
    || AC1 = T2;
    XAR3 = &word_19286;
    AC0 = AC0 | 0xc967;
    AC1 = (ulong)AC1 << 1;
    AR1 = *(AR3 + T0);
    || AC0 += AC1;
    XAR3 = AC0;
    *(AR5 + 6) = AR1;
    AR1 = *(AR3 + -0x100);
    T2 = AR1 - 1;
    AR1 = *(AR3 + -0xff);
    AR7 = AR1 - 1;
    goto loc_22B31;
loc_22B29:
    AR7 = 2;
    *(AR5 + 6) = 0x2e14;
    T2 = 1;
loc_22B31:
    XAR3 = AR5;
    XAR0 = AR5;
    AR3 += T2;  /* hidden in IDA */
    || AR1 = SP[0x4];
    T3 += 0x1800;
    *(AR3 + 8) = AR1;
    XAR3 = AR5;
    || T0 = T2;
    AR3 += AR7;
    || AR0 += 8;
    *(AR3 + 8) = AR1;
    AR1 = 0x200;
    || T1 = T3;
    sub_22994();
    AR1 = 0x200;
    XAR0 = AR5;
    || T0 = AR7;
    AR0 += 8;
    || T1 = T3;
    sub_22994();
    XAR2 = AR5;
    XAR1 = AR5;
    AC0 = 0x5555;
    XAR0 = SP[0x0];
    || T1 = 7;
    AR3 = 0x7674;
    T0 = *AR5;
    || AR2 += 2;
    AR1 += 0x6;  /* hidden in IDA */
    || dbl(+AR5) = AC0;
    sub_2AB5B();
    T1 = T0;
    XAR0 = SP[0x2];
    || T0 = 7;
    sub_2B60B();
    T1 = 0xf;
    XAR0 = SP[0x2];
    || T0 = 4;
    sub_2B60B();
    AR1 = *(AR5 + 2);
    TC1 = (T2 < AR1);
    if (!TC1) T2 = AR1 - 1;
    TC1 = (AR7 < AR1);
    if (!TC1) AR7 = AR1 - 1;
    XAR0 = AR5;
    || T0 = 1;
    XAR3 = SP[0x2];
    || T1 = T2;
    XAR1 = AR6;
    || AR2 = AR7;
    sub_22A1D();
    AR1 = SP[0x0];
    *(AR6 + 2) = AR1;
    goto loc_22BDF;
loc_22BD1:
    T1 = SP[0x4];
    XAR1 = SP[0x2];
    XAR0 = AR5;
    || T0 = T2;
    sub_29A46();
loc_22BDF:
    SP += 8;
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x00022BEB sub_22BEB | 763B | lifted | callers(1): sub_29EAB */
void sub_22BEB(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR6);
    XAR4 = AR1;
    XAR1 = AR3;
    XAR6 = AR0;
    || PUSH(XAR7);
    SP += -0xa;
    XAR5 = AR4;
    XAR0 = SP[0x0];
    SP[0x4] = T0;
    XAR7 = AR2;
    sub_2B62F();
    XAR0 = SP[0x0];
    || T0 = 7;
    sub_2B5E8();
    T2 = T0;
    XAR0 = SP[0x0];
    || T0 = 4;
    sub_2B5E8();
    XAR2 = AR6;
    XAR1 = AR6;
    T1 = 0x7674;
    XAR0 = AR6;
    || T3 = T0;
    AR2 += 2;
    || T0 = 7;
    AR1 += 6;
    || AR3 = T2;
    sub_2B303();
    SP[0x5] = T0;
    || AR1 = 0;
    ST0 = AR1;
    if (T3 != 0) goto loc_22CCA;
    AR1 = 0x40;
    TC1 = (T2 < AR1);
    if (TC1) goto loc_22C79;
    AR1 = word_184DE;
    AR1 += 0x40;
    TC1 = (AR1 >= T2);
    if (TC1) goto loc_22CA5;
    AR1 = 0x7c;
    TC1 = (T2 >= AR1);
    if (TC1) goto loc_22CA5;
    AR2 = 5;
    AR1 = *(AR7 + 0x44);
    TC1 = (AR1 >= AR2);
    if (TC1) goto loc_22CA5;
    goto loc_22C90;
loc_22C79:
    AR1 = word_184D6;
    TC1 = (T2 == AR1);
    if (TC1) goto loc_22C94;
    AR2 = 5;
    AR1 = *(AR7 + 0x44);
    TC1 = (AR1 >= AR2);
    if (TC1) goto loc_22CA5;
loc_22C90:
    goto loc_22CA1;
    || AR1 += 1;
loc_22C94:
    AR2 = -5;
    AR1 = *(AR7 + 0x44);
    TC1 = (AR2 >= AR1);
    if (TC1) goto loc_22CAC;
    AR1 -= 1;
loc_22CA1:
    *(AR7 + 0x44) = AR1;
loc_22CA5:
    AR1 = *(AR7 + 0x44);
    if (AR1 > 0) goto loc_22CC3;
loc_22CAC:
    AR1 = word_184D6;
    TC1 = (T2 == AR1);
    if (TC1) goto loc_22CC3;
    AR1 = word_184DE;
    T3 = T2 & 0x3f;
    TC1 = (AR1 >= T3);
    if (TC1) goto loc_22CD0;
loc_22CC3:
    T3 = word_184DE;
    goto loc_22CD0;
loc_22CCA:
    T3 += word_184DE;
loc_22CD0:
    XAR1 = AR6;
    XAR0 = AR5;
    AC0 = dbl(*(AR7 + 6));
    T0 = *AR6;
    || T1 = 4;
    AR1 += 4;
    || AR2 = 7;
    AR0 += 4;
    || AR3 = T3;
    sub_2AFD2();
    AR1 = *AR6;
    || AR2 = 1;
    TC1 = (AR1 == AR2);
    if (TC1) goto loc_22CFC;
    AR2 = 2;
    TC1 = (AR1 != AR2);
    if (TC1) goto loc_22D61;
loc_22CFC:
    AR2 = 0xff;
    *(AR6 + 1) = AR2;
    *AR5 = AR1;
    *(AR5 + 1) = AR2;
    TC1 = (*AR6 == 2);
    if (TC1) goto loc_22D2D;
    XAR1 = AR5;
    XAR0 = AR5;
    AC1 = dbl(*(AR7 + 6));
    T0 = SP[0x5];
    AR2 = 0x7674;
    AC0 = dbl(+AR6);
    || AR1 += 2;
    T1 = *(AR7 + 2);
    || AR0 += 6;
    sub_294C5();
    goto loc_22D35;
loc_22D2D:
    AR1 = *(AR6 + 6);
    *(AR5 + 6) = AR1;
    AR1 = *(AR6 + 2);
    *(AR5 + 2) = AR1;
loc_22D35:
    XAR0 = AR5;
    T0 = *(AR7 + 0x43);
    AC1 = dbl(*(AR7 + 6));
    T1 = SP[0x4];
    AC0 = dbl(+AR5);
    || AR0 += 7;
    sub_2B463();
    XAR0 = AR6;
    T0 = *(AR5 + 7);
    T1 = SP[0x4];
    AC1 = dbl(+AR5);
    AC0 = dbl(+AR6);
    || AR0 += 7;
    sub_2B463();
    AR1 = *AR6;
loc_22D61:
    AR2 = 1;
    TC1 = (AR1 == AR2);
    if (TC1) goto loc_22D97;
    AR2 = 2;
    TC1 = (AR1 == AR2);
    if (TC1) goto loc_22D97;
    AR2 = 3;
    TC1 = (AR1 == AR2);
    if (!TC1) AR1 = 1;
    if (!TC1) ST0 = AR1;
    if (!TC1) goto loc_22ED8;
    XAR2 = SP[0x0];
    XAR3 = AR7;
    XAR1 = AR5;
    XAR0 = AR6;
    sub_287E7();
    ST0 = T0;
    goto loc_22ED8;
loc_22D97:
    T1 = *(AR6 + 2);
    XAR0 = SP[0x0];
    T0 = word_1973E;
    sub_2B371();
    TC1 = (*AR6 == 1);
    SP[0x3] = T0;
    if (!TC1) goto loc_22DD5;
    AC0 = SP[0x3];
    AR2 = 0x7800;
    AC0 += *(AR7 + 9);
    AC0 = AC0 << 15;
    SP[0x2] = HI(AC0);
    AR1 = SP[0x2];
    TC1 = (AR1 >= AR2);
    if (TC1) goto loc_22DCF;
    AR1 = SP[0x2];
    AR2 = -0x7800;
    goto loc_22DD7;
    || AR1 = max(AR2, AR1);
loc_22DCF:
    AR1 = 0x77ff;
    goto loc_22DD7;
loc_22DD5:
    AR1 = SP[0x3];
loc_22DD7:
    SP[0x2] = AR1;
    AR1 = SP[0x3];
    *(AR7 + 9) = AR1;
    XAR2 = SP[0x2];
    XAR3 = SP[0x0];
    XAR0 = AR7;
    XAR1 = AR6;
    sub_29D0C();
    AR1 = *AR7;
    || AR2 = 2;
    TC1 = (AR1 == AR2);
    if (TC1) goto loc_22E9A;
    TC1 = (*AR6 == 2);
    if (!TC1) goto loc_22E7C;
    AR3 = 2;
    AR2 = *(AR7 + 0x46);
    TC1 = (AR2 >= AR3);
    if (TC1) goto loc_22E43;
    AR2 = 3;
    TC1 = (AR1 == AR2);
    if (TC1) goto loc_22E43;
    *AR5 = AR1;
    AR1 = *(AR7 + 1);
    *(AR5 + 2) = AR1;
    AC0 = dbl(*(AR7 + 6));
    dbl(+AR5) = AC0;
    AR1 = *(AR7 + 8);
    *(AR5 + 6) = AR1;
    AR1 = *(AR7 + 0x43);
    *(AR5 + 7) = AR1;
    XAR0 = AR5;
    T0 = 0x38;
    AR0 += 8;
    XAR1 = AR7;
    AR1 += 0xa;
    sub_2B5D4();
    goto loc_22E4D;
loc_22E43:
    XAR1 = AR6;
    XAR0 = AR5;
    sub_2B593();
loc_22E4D:
    AR1 = *(AR5 + 7);
    if (AR1 > 0) goto loc_22E68;
    AC0 = (0x5555 << 16);
    AC1 = dbl(+AR5);
    AC0 = AC0 | 0x5555;
    *(AR5 + 7) = 0;
    || AC0 &= AC1;
    dbl(+AR5) = AC0;
    goto loc_22EC8;
loc_22E68:
    XAR3 = &0x500000;
    AC0 = XAR3;
    AC0 = (*(AR5 + 7) << 16);
    || AC1 = AC0 << 8;
    AC0 -= AC1;
    *(AR5 + 7) = HI(AC0);
    goto loc_22EC8;
loc_22E7C:
    XAR2 = AR6;
    XAR1 = AR7;
    XAR0 = AR5;
    AR3 = *(AR6 + 2);
    || AR2 += 8;
    T1 = *(AR7 + 1);
    || AR1 += 0xa;
    T0 = *(AR5 + 2);
    || AR0 += 8;
    sub_2AC80();
    goto loc_22EC8;
loc_22E9A:
    AC0 = dbl(+AR5);
    T2 = *(AR5 + 7);
    XAR1 = AR6;
    XAR0 = AR5;
    dbl(SP[0x8]) = AC0;
    sub_2B593();
    AC0 = dbl(SP[0x8]);
    *(AR5 + 7) = T2;
    dbl(+AR5) = AC0;
    TC1 = (*AR6 == 2);
    if (TC1) goto loc_22EC8;
    BRC0 = 0x37;
    AR5 += 8;
    || BLOCK_REPEAT(BRC + 1, loc_22EC6)  /* loop through loc_22EC6 */
    AR1 = *AR5;
    AR1 = AR1 >> 1;
loc_22EC6:
    *AR5++ = AR1;
loc_22EC8:
    XAR0 = AR7;
    XAR1 = AR6;
    || T0 = 1;
    sub_2ABFB();
    AR1 = SP[0x5];
    *(AR7 + 2) = AR1;
loc_22ED8:
    T0 = ST0;
    SP += 0xa;
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x00022EE6 sub_22EE6 | 129B | lifted | callers(1): sub_22FE6 */
void sub_22EE6(void)
{
    AC0 = XAR1;
    || PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR6);
    XAR1 = AR2;
    XAR5 = AR4;
    XAR6 = AR3;
    || PUSH(XAR7);
    SP += -5;
    XAR3 = SP[0x4];
    AR2 = *(AR5 + 0x1c);
    XAR7 = AR0;
    || T2 = T0;
    dbl(SP[0x0]) = XAR3;
    || T1 = T2;
    AR2 = *(AR5 + 0x1b) - AR2;
    T0 = *(AR5 + 0x12);
    XAR0 = AC0;
    SP[0x2] = AR2;
    || AR4 = 1;
    XAR3 = dbl(*(AR5 + 2));
    XAR2 = dbl(*AR5);
    sub_27260();
    AC1 = 0x10;
    dbl(+AR7) = AC0;
    || AC0 = T2;
    XAR3 = dbl(*(AR5 + 0x10));
    AC1 += (AC0 << 3);
    AC0 = XAR3;
    XAR0 = AR6;
    || AC0 += AC1;
    XAR1 = AC0;
    || T0 = 0;
    sub_2739A();
    T0 = *(AR5 + 8);
    XAR0 = dbl(+AR5);
    XAR1 = dbl(*(AR5 + 6));
    T1 = T2;
    || AR2 = 1;
    AR2 -= T2;
    sub_2A837();
    *(AR7 + 6) = T0;
    SP += 5;
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T2 = POP();
    return;
}

/* @@ 0x00022F67 sub_22F67 | 127B | lifted | callers(1): sub_22FE6 */
void sub_22F67(void)
{
    PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR7);
    SP += -2;
    XAR7 = AR0;
    || T2 = T0;
    TC1 = (*AR7 == 2);
    XAR5 = AR2;
    || AR4 = 0;
    if (TC1) goto loc_22FA6;
    if (T2 != 0) goto loc_22FB9;
    SP[0x0] = T2;
    T0 = *(AR7 + 6);
    T1 = *(AR7 + 2);
    AC0 = dbl(+AR7);
    AR2 = *(AR5 + 0x1a);
    XAR3 = dbl(*(AR5 + 0xa));
    XAR4 = dbl(*(AR5 + 0xc));
    AR0 += 0x8;  /* hidden in IDA */
    || SP[0x1] = 0;
    sub_2AF19();
    goto loc_22FB7;
loc_22FA6:
    if (T2 != 0) goto loc_22FB9;
    AR3++;
    T0 = *(AR7 + 2);
    || AR0 += 8;
    XAR1 = AR3;
    sub_2B5D4();
loc_22FB7:
    AR4 = 1;
loc_22FB9:
    AR1 = *(AR5 + 0x13);
    if (AR1 == 0) goto loc_22FDC;
    T0 = *(AR5 + 0x12);
    XAR0 = dbl(*(AR5 + 0x16));
    XAR2 = dbl(*(AR5 + 0x14));
    AC0 = dbl(*(AR5 + 0x18));
    AR3 = T2;
    XAR1 = AR7;
    || T1 = T2;
    (*AC0)();
loc_22FDC:
    SP += 2;
    XAR7 = POP();
    XAR5 = POP();
    T2 = POP();
    return;
}

/* @@ 0x00022FE6 sub_22FE6 | 371B | lifted | callers(1): sub_298B1 */
void sub_22FE6(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR6);
    T1 = 0x48;
    || PUSH(XAR7);
    SP += -0x3e;
    XAR5 = AR1;
    dbl(SP[0x36]) = XAR4;
    XAR6 = AR3;
    dbl(SP[0x38]) = XAR0;
    XAR4 = dbl(SP[0x44]);
    SP[0x2] = 0;
    XAR7 = AR2;
    || T2 = T0;
    dbl(SP[0x3a]) = XAR4;
    || T0 = 0;
    sub_2B5C0();
    XAR1 = dbl(SP[0x38]);
    XAR0 = SP[0x4];
    sub_2B62F();
    *AR7 = T2;
    AR1 = 0xff;
    *AR5 = T2;
    *(AR7 + 1) = AR1;
    *(AR5 + 1) = AR1;
    || AR1 = 1;
    TC1 = (T2 != AR1);
    if (TC1) goto loc_2305A;
    XAR1 = T3;
    XAR2 = DP;
    XAR3 = XPC;
    XAR4 = dbl(SP[0x3a]);
    XAR0 = AR7;
    || T0 = 1;
    sub_22EE6();
    XAR4 = dbl(SP[0x3a]);
    XAR1 = ST0;
    XAR2 = SP[0x26];
    XAR3 = AR6;
    XAR0 = AR5;
    || T0 = 0;
    sub_22EE6();
loc_2305A:
    XAR3 = AR5;
    AR3 += 0x2;  /* hidden in IDA */
    || dbl(SP[0x38]) = XAR3;
    T0 = *AR5;
    XAR0 = SP[0x2];
    XAR3 = AR5;
    || T1 = 7;
    AR3 += 0x6;  /* hidden in IDA */
    || dbl(SP[0x3c]) = XAR3;
    XAR2 = dbl(SP[0x38]);
    XAR1 = dbl(SP[0x3c]);
    AR3 = 0x7674;
    sub_2AB5B();
    AR1 = 2;
    TC1 = (T2 == AR1);
    T3 = T0;
    if (TC1) goto loc_230F5;
    XAR1 = AR5;
    XAR0 = AR7;
    SP[0x0] = 7;
    AC0 = dbl(*(AR6 + 6));
    XAR2 = ST0;
    XAR3 = AR6;
    XAR4 = SP[0x26];
    AR1 += 4;
    || T0 = T2;
    AR0 += 4;
    || T1 = 4;
    sub_28560();
    T2 = T0;
    AR1 = word_184DE;
    TC1 = (T2 < AR1);
    if (TC1) goto loc_230D6;
    AR1 = word_184DE;
    TC1 = (T2 == AR1);
    if (TC1) goto loc_230CF;
    T2 -= word_184DE;
    if (T2 == 0) goto loc_230DC;
    goto loc_230FF;
loc_230CF:
    T3 = word_184D6;
    goto loc_230DA;
loc_230D6:
    T3 = T2 + 0x40;
loc_230DA:
    T2 = 0;
loc_230DC:
    XAR1 = dbl(SP[0x3c]);
    XAR2 = dbl(SP[0x38]);
    T1 = 0x7674;
    || AR3 = T3;
    XAR0 = AR5;
    || T0 = 7;
    sub_2B303();
    SP[0x2] = T0;
    goto loc_230FF;
loc_230F5:
    AC0 = 0;
    dbl(+AR7) = AC0;
    dbl(+AR5) = AC0;
    || T2 = 0;
loc_230FF:
    XAR0 = SP[0x4];
    T0 = 7;
    || T1 = T3;
    sub_2B60B();
    T1 = T2;
    XAR0 = SP[0x4];
    || T0 = 4;
    sub_2B60B();
    XAR2 = dbl(SP[0x3a]);
    XAR3 = dbl(SP[0x36]);
    XAR1 = AR6;
    XAR0 = AR7;
    || T0 = 1;
    sub_22F67();
    XAR2 = dbl(SP[0x3a]);
    XAR3 = dbl(SP[0x36]);
    XAR1 = AR6;
    XAR0 = AR5;
    || T0 = 0;
    sub_22F67();
    XAR3 = SP[0x4];
    || T0 = 0;
    XAR1 = AR6;
    || AR2 = 0;
    XAR0 = AR5;
    || T1 = 0;
    sub_22A1D();
    AR1 = SP[0x2];
    *(AR6 + 2) = AR1;
    SP += 0x3e;
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x00023159 sub_23159 | 104B | lifted | callers(1): sub_231C1 */
void sub_23159(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR6);
    PUSH(XAR7);
    SP += -6;
    XAR5 = AR0;
    XAR7 = AR1;
    dbl(SP[0x2]) = AC1;
    || T3 = AR2;
    dbl(SP[0x0]) = AC0;
    || T2 = T0;
    if (T1 <= 0) goto loc_231B0;
    HI(AC0) = AR3;
    dbl(SP[0x4]) = AC0;
    || AR6 = T1;
loc_2317D:
    XAR0 = SP[0x0];
    || SATD = 0;
    XAR1 = AR7;
    || T0 = T3;
    sub_26577();
    AC1 = dbl(SP[0x2]);
    sub_265AC();
    AC1 = dbl(SP[0x2]);
    || AC0 = AC0 << T2;
    AC1 += dbl(SP[0x4]);
    AC0 = AC0 << 0;
    dbl(SP[0x2]) = AC1;
    || SATD = 1;
    AC0 += dbl(*AR5);
    || AR6 -= 1;
    dbl(*AR5++) = AC0;
    if (AR6 != 0) goto loc_2317D;
loc_231B0:
    AC0 = dbl(SP[0x0]);
    SP += 6;
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    SATD = 0;
    return;
}

