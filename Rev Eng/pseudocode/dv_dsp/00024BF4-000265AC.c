/* @@ 0x00024BF4 sub_24BF4 | 244B | lifted | callers(1): sub_24CE8 */
void sub_24BF4(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR7);
    PUSH(XAR6);
    SP += -0x104;
    XAR5 = AR0;
    XAR6 = SP[0x0];
    XAR7 = AR1;
    || T3 = T0;
    *(AR6 + 0x102) = T1;
    XAR0 = SP[0x0];
    || T0 = 0;
    T1 = 0x102;
    || T2 = AR2;
    sub_2B5C0();
    AR1 = 0x17f;
    AR1 -= T3;
    *(AR6 + 0x103) = AR1;
    XAR1 = AR5;
    XAR0 = AR5;
    AR1 += T3;
    T0 = *(AR6 + 0x103);
    AR0 += 0xa63;
    AR1 += 0xa63;
    sub_2B5D4();
    AR2 = *(AR6 + 0x103);
    XAR1 = AR5;
    AR1 += AR2;
    XAR0 = AR5;
    AR1 += 0xa63;
    XAR2 = AR7;
    || T0 = T3;
    sub_2A36F();
    XAR7 = AR5;
    AR7 += 0xc;
    XAR0 = AR5;
    XAR4 = AR5;
    XAR1 = SP[0x0];
    XAR3 = AR5;
    || T0 = T2;
    XAR2 = AR7;
    || T1 = T3;
    AR0 += 0x4a2;
    AR4 += 0x3bc;
    AR3 += 0xa63;
    sub_23EEB();
    XAR2 = AR5;
    XAR1 = AR5;
    || T3 = T0;
    XAR0 = AR7;
    || T0 = T2;
    AR2 += 0x991;
    AR1 += 0xa63;
    sub_23A2B();
    XAR1 = AR5;
    XAR0 = AR5;
    T0 = *(AR5 + 0x312);
    T1 = *(AR6 + 0x102);
    AR1 += 0xc;
    || AR2 = T2;
    AR0 += 0xa56;
    sub_2AD9C();
    AR1 = 1;
    XAR7 = AR5;
    || TC1 = (T2 != AR1);
    AR7 += 0xc;
    if (TC1) goto loc_24CD9;
    XAR1 = SP[0x0];
    XAR0 = AR7;
    T0 = 0x102;
    sub_2B5D4();
    *(AR5 + 0x312) = T3;
loc_24CD9:
    SP += 0x104;
    XAR6 = POP();
    XAR7 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x00024CE8 sub_24CE8 | 89B | lifted | callers(1): sub_16CBF */
void sub_24CE8(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR7);
    AR2 = 0x54;
    || T2 = AR2;
    XAR5 = AR3;
    || TC1 = (AR2 < T0);
    SP += -1;
    XAR7 = AR0;
    || T3 = T1;
    if (TC1) goto loc_24D0E;
    AR2 = 0x4c;
    AC0 = T0;
    goto loc_24D12;
    || AC0 = max(AR2, AC0);
loc_24D0E:
    AC0 = 0x54;
loc_24D12:
    T0 = AC0;
    AR2 = T3;
    XAR0 = AR5;
    || T1 = T2;
    sub_24BF4();
    TC1 = (T3 >> SP[0]) & 1;
    if (!TC1) T2 = 0;
    if (!TC1) goto loc_24D35;
    XAR0 = AR7;
    XAR1 = AR5;
    || T0 = T2;
    sub_298B1();
    T2 = T0;
loc_24D35:
    SP += 1;
    T0 = T2;
    XAR7 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x00024D41 sub_24D41 | 55B | lifted | callers(2): sub_16CE1, sub_24D78 */
void sub_24D41(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    T3 = T1;
    XAR5 = AR0;
    || T2 = T0;
    sub_2A937();
    AR1 = 4;
    TC1 = (T0 != AR1);
    if (!TC1) T2 = 0x20;
    XAR0 = AR5;
    || T1 = T3;
    *(AR5 + 0xa58) = T2;
    AR0 += 0xa57;
    T0 = T2;
    sub_2A9B6();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    T0 = 0x4000;
    return;
}

/* @@ 0x00024D78 sub_24D78 | 846B | lifted | callers(1): sub_16D03 */
void sub_24D78(void)
{
    PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR6);
    PUSH(XAR7);
    SP += -0xd;
    dbl(SP[0x0]) = XAR0;
    XAR3 = dbl(SP[0x0]);
    AR3 += 0xc;
    XAR1 = AR3;
    AR3 += 0x370;
    dbl(SP[0x2]) = XAR3;
    XAR3 = dbl(SP[0x0]);
    AR3 += 0xa56;
    dbl(ST0) = XAR3;
    XAR3 = dbl(SP[0x0]);
    T1 = 0xbe2;
    XAR5 = dbl(SP[0x0]);
    dbl(SP[0x4]) = XAR1;
    AR3 += 0x991;
    XAR7 = AR1;
    dbl(SP[0x8]) = XAR3;
    || T0 = 0;
    sub_2B5C0();
    XAR3 = dbl(SP[0x0]);
    AC0 = 0;
    XAR0 = dbl(SP[0x0]);
    dbl(*AR3) = AC0;
    dbl(*(AR3 + 6)) = AC0;
    dbl(+AR3) = AC0;
    dbl(*(AR3 + 0xa)) = AC0;
    dbl(*(AR3 + 8)) = AC0;
    T1 = 0x17f;
    dbl(*(AR3 + 2)) = AC0;
    || T0 = 0;
    AR0 += 0xa63;
    sub_2B5C0();
    XAR6 = dbl(SP[0x0]);
    XAR3 = dbl(SP[0x0]);
    AR6 += 0x4a2;
    *(AR3 + 0x990) = 0;
    T1 = 0x310;
    XAR0 = AR6;
    || T0 = 0;
    sub_2B5C0();
    T1 = 7;
    XAR0 = AR6;
    || T0 = -0xf;
    AR0 += 0x310;
    sub_2B5C0();
    T1 = 7;
    XAR0 = AR6;
    || T0 = 0;
    AR0 += 0x317;
    sub_2B5C0();
    T1 = 0x50;
    XAR0 = AR6;
    || T0 = 0;
    AR0 += 0x31e;
    sub_2B5C0();
    XAR3 = dbl(SP[0x4]);
    AR7 += 0x31b;
    AR5 += 0x3bc;
    *(AR3 + 0x30a) = 0;
    *(AR3 + 0x30b) = 0;
    *(AR3 + 0x30c) = 0x555e;
    *(AR3 + 0x30e) = 0x28f6;
    *(AR3 + 0x30d) = 0x28f6;
    *(AR3 + 0x30f) = 0;
    *(AR3 + 0x310) = 0;
    BRC0 = 4;
    AR3 += 0x311;
    BLOCK_REPEAT(BRC + 1, loc_24E75)  /* loop through loc_24E75 */
    *AR3 = 0x2000;
    -AR3 = 0x7fff;
loc_24E75:
    AR3++;
    XAR3 = AR7;
    XAR6 = AR7;
    AR3 += 0x50;
    || T2 = 5;
    AR6 += 0x28;  /* hidden in IDA */
    || dbl(SP[0xa]) = XAR3;
loc_24E88:
    T1 = 8;
    XAR0 = AR6;
    || T0 = 0;
    sub_2B5C0();
    XAR3 = dbl(SP[0xa]);
    *AR3++ = 0x1e;
    T0 = 0x7fff;
    dbl(SP[0xa]) = XAR3;
    XAR0 = AR7;
    || T1 = 8;
    sub_2B5C0();
    AR7 += 8;
    || T2 -= 1;
    AR6 += 8;
    if (T2 != 0) goto loc_24E88;
    XAR3 = AR5;
    XAR6 = dbl(SP[0x2]);
    AR3 += -0x3b0;
    *(AR3 + 0x3af) = 0;
    *(AR3 + 0x3ae) = 0;
    *(AR3 + 0x3ad) = 0;
    AR6 += 0x14;
    || T2 = 5;
    XAR7 = dbl(SP[0x2]);
loc_24ED5:
    *AR7 = 0;
    -AR7 = 0;
    *(AR7 + 0xa) = 0;
    *(AR7 + 0xf) = -0x1e;
    XAR0 = AR6;
    || T1 = 8;
    T0 = 0x7fff;
    sub_2B5C0();
    AR6 += 8;
    || T2 -= 1;
    AR7++;
    if (T2 != 0) goto loc_24ED5;
    XAR3 = dbl(SP[0x2]);
    XAR0 = dbl(SP[0x4]);
    T1 = 0x183;
    T0 = 0;
    *(AR3 + 0x3c) = -0x20;
    sub_2B5C0();
    XAR0 = dbl(SP[0x4]);
    T1 = 3;
    T0 = 0;
    AR0 += 0x306;
    sub_2B5C0();
    *(AR5 + 0x29) = -0x5bff;
    *(AR5 + 0x2a) = -0x5fff;
    *(AR5 + 0x2b) = -0x63ff;
    *(AR5 + 0x2c) = -0x67ff;
    *(AR5 + 0x2d) = -0x6bff;
    XAR0 = AR5;
    *(AR5 + 0x2e) = -0x6fff;
    T0 = -0x73ff;
    AR0 += 0x2f;
    || T1 = 0xa;
    sub_2B5C0();
    XAR0 = AR5;
    T1 = 0x10;
    AR0 += 0x39;
    || T0 = 5;
    sub_2B5C0();
    XAR0 = AR5;
    T1 = 0x10;
    T0 = 0x7fff;
    AR0 += 0x49;
    sub_2B5C0();
    XAR0 = AR5;
    T1 = 0x10;
    AR0 += 0x59;
    || T0 = 5;
    sub_2B5C0();
    XAR0 = AR5;
    T1 = 0x10;
    T0 = 0x12c;
    AR0 += 0x69;
    sub_2B5C0();
    T1 = 0x20;
    XAR0 = AR5;
    || T0 = 0;
    sub_2B5C0();
    *(AR5 + 0x79) = 0;
    *(AR5 + 0x22) = 0;
    *(AR5 + 0x24) = -0x1dff;
    *(AR5 + 0x28) = -0x2cff;
    XAR0 = AR5;
    || T0 = 0;
    AR0 += 0x7b;
    || T1 = 6;
    sub_2B5C0();
    T1 = 0x30;
    XAR0 = AR5;
    || T0 = 0;
    AR0 += 0x81;
    sub_2B5C0();
    T1 = 3;
    XAR0 = AR5;
    || T0 = 0;
    AR0 += 0x99;
    sub_2B5C0();
    XAR3 = &0xfa000;
    AC0 = XAR3;
    XAR0 = dbl(SP[0x8]);
    XAR3 = dbl(SP[0x8]);
    *(AR5 + 0x9c) = 0;
    *(AR5 + 0x7a) = 0;
    T1 = 0x20;
    dbl(*(AR5 + 0x20)) = AC0;
    *AR3 = 0x2000;
    AR0++;
    || T0 = 0;
    sub_2B5C0();
    XAR3 = dbl(SP[0x8]);
    XAR0 = dbl(SP[0x8]);
    *(AR3 + 0x21) = 0;
    T1 = 0x40;
    AR0 += 0x22;
    || T0 = 0;
    sub_2B5C0();
    XAR0 = dbl(SP[0x8]);
    T1 = 0x60;
    AR0 += 0x62;
    || T0 = 0;
    sub_2B5C0();
    XAR0 = dbl(SP[0x8]);
    T1 = 3;
    T0 = 0;
    AR0 += 0xc2;
    sub_2B5C0();
    XAR0 = dbl(ST0);
    T1 = 0xd;
    T0 = 0;
    sub_2B5C0();
    *(AR5 + 0x69f) = 0xff;
    XAR3 = AR5;
    *(AR5 + 0x6a0) = 0xff;
    AR3 += 0x69a;
    *AR3 = 0;
    *(AR5 + 0x6a1) = -0x4fff;
    *(AR5 + 0x6a2) = -0x4fff;
    *(AR5 + 0x6a3) = -0x4fff;
    *(AR5 + 0x6a4) = -0x4fff;
    XAR0 = dbl(SP[0x0]);
    *(AR3 + 0xb) = -0x4fff;
    *(AR3 + 0xc) = -0x4fff;
    T1 = -0xa;
    T0 = 0x20;
    sub_24D41();
    XAR0 = dbl(SP[0x0]);
    AR0 += 0x45a;
    sub_22943();
    XAR3 = dbl(SP[0x0]);
    AR2 = -0x5a;
    AR1 = -0x19;
    AR1 = max(AR2, AR1);
    *(AR3 + 0x3e2) = AR1;
    SP += 0xd;
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T2 = POP();
    return;
}

/* @@ 0x000250C6 sub_250C6 | 130B | lifted | callers(1): sub_16D23 */
void sub_250C6(void)
{
    PUSH(T2);
    AR2 = *(AR1 + 0xa56);
    if (AR2 != 0) goto loc_25130;
    XAR2 = AR1;
    T2 = 0;
    || BRC0 = 1;
    AC0 = (-0x4fff << 16);
    T0 = 0xff;
    *(AR0 + 1) = -0x4fff;
    *AR0 = 0xff;
    AR2 += 0xa5b;
    T1 = 0x80;
    BLOCK_REPEAT(BRC + 1, loc_2512C)  /* loop through loc_2512C */
    AR4 = 0xff;
    AR3 = *AR2++;
    TC1 = (AR3 == AR4);
    if (TC1) goto loc_2512C;
    AC1 = T2;
    AC0 = XAR1;
    AC1 = (ulong)AC1 << 1;
    AC0 += AC1;
    XAR4 = AC0;
    T0 = AR3;
    TC1 = (T0 >= T1);
    *AR0 = T0;
    XAR3 = AR4;
    AR3 += 0xa5e;
    if (!TC1) AC0 = (*AR3 << 16);
    if (!TC1) goto loc_2512A;
    AC0 = (*(AR4 + 0xa5d) << 16);
    AC0 = (*AR3 << 16);
    || AC1 = AC0 >> 1;
    AC0 = AC0 >> 1;
    AC0 += AC1;
loc_2512A:
    *(AR0 + 1) = HI(AC0);
loc_2512C:
    T2 += 1;
    goto loc_2513C;
loc_25130:
    T0 = *(AR1 + 0xa58);
    *AR0 = T0;
    AC0 = (*(AR1 + 0xa57) << 16);
    *(AR0 + 1) = HI(AC0);
loc_2513C:
    AR0++;
    || T1 = HI(AC0);
    sub_2B420();
    T2 = POP();
    return;
}

/* @@ 0x00025148 sub_25148 | 56B | lifted | callers(1): sub_28CF4 */
void sub_25148(void)
{
    PUSH(XAR5);
    T1 = 0x38;
    XAR5 = AR0;
    || AC0 = 0;
    T0 = 0x6666;
    *(AR5 + 6) = 0x4000;
    *(AR5 + 2) = 0xe;
    *(AR5 + 1) = 0xff;
    *AR5 = 2;
    *(AR5 + 7) = 0;
    dbl(*(AR5 + 0x40)) = AC0;
    AR0 += 0x8;  /* hidden in IDA */
    || dbl(+AR5) = AC0;
    sub_2B5C0();
    *(AR5 + 0x42) = -0x12;
    XAR5 = POP();
    return;
}

/* @@ 0x00025180 sub_25180 | 60B | lifted | callers(2): sub_253D6, sub_29EAB */
void sub_25180(void)
{
    SP += -1;
    *AR0 = *AR1;
    AR2 = *(AR1 + 6);
    *(AR0 + 6) = AR2;
    T0 = 0x38;
    AR2 = *(AR1 + 2);
    *(AR0 + 2) = AR2;
    AR2 = *(AR1 + 1);
    *(AR0 + 1) = AR2;
    AR2 = *(AR1 + 0x42);
    *(AR0 + 0x42) = AR2;
    AC0 = dbl(+AR1);
    dbl(+AR0) = AC0;
    AR2 = *(AR1 + 7);
    || AC0 = 0;
    dbl(*(AR0 + 0x40)) = AC0;
    AR1 += 8;
    *(AR0 + 7) = AR2;
    || AR0 += 0x8;  /* hidden in IDA */
    sub_2B5D4();
    SP += 1;
    return;
}

/* @@ 0x000251BC sub_251BC | 159B | lifted | callers(1): sub_253D6 */
void sub_251BC(void)
{
    PUSH(XAR5);
    XAR5 = AR0;
    AR1 = *AR5;
    || AR2 = 1;
    TC1 = (AR1 == AR2);
    if (TC1) goto loc_25247;
    AR2 = 2;
    TC1 = (AR1 == AR2);
    if (TC1) goto loc_25236;
    AR2 = 3;
    TC1 = (AR1 == AR2);
    if (!TC1) goto loc_25257;
    XAR0 = dbl(*(AR5 + 0x40));
    T1 = 0x38;
    T0 = 0;
    sub_2B5C0();
    T0 = *(AR5 + 1);
    sub_2A937();
    if (T0 == 0) goto loc_25225;
    AR2 = 2;
    AR1 = T0 - 1;
    TC1 = ((uint)AR2 >= AR1);
    if (!TC1) goto loc_25257;
    AC0 = dbl(+AR5);
    XAR3 = dbl(*(AR5 + 0x40));
    AC0 = AC0 >> 8;
    || AR1 = AC0;
    T0 = AC0 & 0xff;
    T0 -= 1;
    AR1 = AR1 & 0xff;
    *(AR3 + T0) = 1;
    T0 = AR1 - 1;
    XAR3 = dbl(*(AR5 + 0x40));
    *(AR3 + T0) = 1;
    goto loc_25257;
loc_25225:
    T0 = -AR5;
    XAR3 = dbl(*(AR5 + 0x40));
    AC0 = 1;
    *(AR3 + T0) = 1;
    dbl(+AR5) = AC0;
    goto loc_25257;
loc_25236:
    XAR0 = dbl(*(AR5 + 0x40));
    T1 = 0x38;
    T0 = 0;
    sub_2B5C0();
    goto loc_25257;
loc_25247:
    XAR0 = dbl(*(AR5 + 0x40));
    AC0 = dbl(+AR5);
    T0 = *(AR5 + 6);
    T1 = *(AR5 + 2);
    sub_2A01B();
loc_25257:
    XAR5 = POP();
    return;
}

/* @@ 0x0002525B sub_2525B | 149B | lifted | callers(1): sub_253D6 */
void sub_2525B(void)
{
    AR1 = 0x3334;
    || PUSH(T3); PUSH(T2);
    AR5 = T0;
    || PUSH(XAR5);
    TC1 = (AR5 < AR1);
    if (!TC1) AR5 = 0x3333;
    HI(AC0) = AR5;
    || PUSH(XAR7);
    SP += -1;
    AC1 = AC0 | 0;
    T0 = 1;
    XAR7 = AR0;
    || T2 = EXP(AC1);
    XAR1 = SP[0x0];
    || AR0 = -4;
    AR0 -= T2;
    || AC0 = AC0 << T2;
    AC0 = (0x4000 << 16);
    || T1 = HI(AC0);
    sub_24152();
    T2 = *(AR7 + 6);
    TC1 = (T2 >= AR5);
    if (TC1) goto loc_252E2;
    XAR3 = AR7;
    AC0 = SP[0x0];
    || FRCT = 1;
    AR3 += 8;
    || AC2 = AC0 << 1;
loc_252A7:
    HI(AC0) = T0;
    || SATD = 0;
    AC0 = T2 * AC0;
    AC1 = AC0 | 0;
    T1 = EXP(AC1);
    AC0 = AC0 << T1;
    AC0 = T1;
    || T3 = HI(AC0);
    AC0 = AC0 << 1;
    || T1 = AC2;
    T1 -= AC0;
    T1 -= 8;
    || HI(AC0) = T3;
    AC0 = T3 * AC0;
    AC0 = AC0 << T1;
    AC0 = AC0 << 0;
    AC0 = *AR3 * AC0;
    *AR3++ = HI(AC0);
    || SATD = 1;
    AC1 = (*(AR7 + 6) << 16);
    || HI(AC0) = T2;
    AC0 += AC1;
    T2 = HI(AC0);
    TC1 = (T2 < AR5);
    if (TC1) goto loc_252A7;
loc_252E2:
    SP += 1;
    XAR7 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    FRCT = 0;
    SATD = 0;
    return;
}

/* @@ 0x000252F0 sub_252F0 | 230B | lifted | callers(1): sub_253D6 */
void sub_252F0(void)
{
    PUSH(T3); PUSH(T2);
    SP += -0x71;
    AR1 = *(AR0 + 2);
    if (AR1 <= 0) goto loc_25314;
    AR1 -= 1;
    BRC0 = AR1;
    XAR2 = SP[0x0];
    XAR3 = AR0;
    XAR4 = SP[0x38];
    T1 = *(AR0 + 0x42);
    AR3 += 8;
    || BLOCK_REPEAT(BRC + 1, loc_25311)  /* loop through loc_25311 */
    *AR4++ = T1;
loc_25311:
    *AR2++ = *AR3++;
loc_25314:
    AR4 = *(AR0 + 6);
    T1 = *(AR0 + 2);
    HI(AC0) = AR4;
    || FRCT = 1;
    AC0 = T1 * AC0;
    AC0 = AC0 << 12;
    AC0 = *(AR0 + 6) * T1;
    || AR1 = HI(AC0);
    AC0 = AC0 << 12;
    AR3 = 0x4cce;
    || AR2 = HI(AC0);
    TC1 = (AR2 < AR3);
    if (TC1) goto loc_25388;
    T2 = T1 - 1;
    XAR3 = SP[0x38];
    || HI(AC0) = AR4;
    T0 = *(AR0 + 0x42);
    XAR2 = SP[0x0];
    || AC2 = AC0 >> 3;
    AR3 += T2;
    || AR2 += T2;
loc_2534E:
    HI(AC0) = AR1;
    || FRCT = 0;
    AC0 = 0x6aab * AC0;
    AC0 = AC0 >> 15;
    T2 = AC0;
    FRCT = 1;
    AC0 = *AR2 * T2;
    T3 = EXP(AC0);
    AC0 = *AR2 * T2;
    AC1 = AC0 | 0;
    || AR4 = T0;
    T2 = EXP(AC1);
    AR4 -= T3;
    AR4 += 1;
    || AC0 = AC0 << T2;
    *AR2-- = HI(AC0);
    || HI(AC0) = AR1;
    *AR3-- = AR4;
    || AC0 -= AC2;
    AR4 = 0x4cce;
    || AR1 = HI(AC0);
    TC1 = (AR1 >= AR4);
    if (TC1) goto loc_2534E;
loc_25388:
    AR1 = 2;
    TC1 = (T1 < AR1);
    T2 = SP[0x38];
    if (TC1) goto loc_253A6;
    AR1 = T1 - 2;
    BRC0 = AR1;
    XAR3 = SP[0x39];
    || BLOCK_REPEAT(BRC + 1, loc_253A2)  /* loop through loc_253A2 */
    AR1 = *AR3++;
    TC1 = (T2 >= AR1);
loc_253A2:
    if (!TC1) T2 = AR1;
loc_253A6:
    if (T1 <= 0) goto loc_253CA;
    XAR3 = AR0;
    XAR2 = SP[0x0];
    AR3 += 8;
    || AR1 = 0;
    XAR4 = SP[0x38];
loc_253B7:
    T1 = *AR4++ - T2;
    AC0 = (*AR2++ << 16);
    AC0 = AC0 << T1;
    *AR3++ = HI(AC0);
    T1 = *(AR0 + 2);
    || AR1 += 1;
    TC1 = (AR1 < T1);
    if (TC1) goto loc_253B7;
loc_253CA:
    *(AR0 + 0x42) = T2;
    SP += 0x71;
    T3 = POP(); T2 = POP();
    FRCT = 0;
    return;
}

/* @@ 0x000253D6 sub_253D6 | 465B | lifted | callers(1): sub_28C0C */
void sub_253D6(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR7);
    PUSH(XAR6);
    SP += -0x122;
    XAR7 = AR2;
    XAR3 = AR7;
    XAR6 = SP[0x0];
    || T3 = T1;
    AR3 += 0x238;
    dbl(*(AR6 + 0x118)) = XAR1;
    dbl(*(AR6 + 0x11a)) = XAR3;
    XAR5 = AR0;
    || T2 = T0;
    XAR1 = dbl(*(AR6 + 0x11a));
    TC1 = (*(AR7 + 0x3be) >> 0) & 1;
    dbl(*(AR6 + 0x11c)) = XAR1;
    if (TC1) goto loc_254CC;
    TC1 = (*AR5 == 1);
    if (TC1) goto loc_25439;
    T1 = 0x38;
    XAR0 = AR7;
    || T0 = 0;
    AR0 += 0xb9;
    sub_2B5C0();
    XAR3 = AR5;
    AR3 += 8;
    dbl(*(AR6 + 0x11e)) = XAR3;
    goto loc_25456;
loc_25439:
    XAR3 = AR5;
    XAR0 = AR7;
    T0 = *(AR5 + 2);
    || AR3 += 8;
    dbl(*(AR6 + 0x11e)) = XAR3;
    XAR1 = dbl(*(AR6 + 0x11e));
    AR0 += 0xb9;
    sub_2A4E5();
loc_25456:
    XAR3 = AR5;
    XAR0 = dbl(*(AR6 + 0x11e));
    T0 = *(AR5 + 2);
    || AR3 += 0x42;
    dbl(*(AR6 + 0x120)) = XAR3;
    XAR1 = dbl(*(AR6 + 0x120));
    sub_2A0EB();
    AR1 = *AR5;
    || AR2 = 1;
    TC1 = (AR1 != AR2);
    if (TC1) goto loc_254B8;
    XAR3 = AR7;
    XAR2 = AR7;
    T0 = *(AR5 + 6);
    T1 = *(AR5 + 2);
    XAR0 = dbl(*(AR6 + 0x11e));
    XAR1 = dbl(*(AR6 + 0x120));
    AR3 += 0x3c2;
    AR2 += 0x3c1;
    sub_261C8();
    XAR2 = AR7;
    T0 = *(AR7 + 0x3c1);
    T1 = *(AR7 + 0x3c2);
    XAR1 = dbl(*(AR6 + 0x11a));
    XAR0 = AR5;
    AR2 += 0x308;
    sub_29717();
    AR1 = *AR5;
loc_254B8:
    AR2 = 2;
    TC1 = (AR1 != AR2);
    if (TC1) goto loc_254CC;
    XAR0 = AR7;
    XAR1 = AR5;
    AR0 += 0x27c;
    sub_25180();
loc_254CC:
    XAR3 = SP[0x0];
    XAR0 = AR5;
    AR3 += 0xa8;
    dbl(*(AR5 + 0x40)) = XAR3;
    sub_251BC();
    XAR3 = dbl(*(AR6 + 0x11c));
    XAR2 = SP[0x0];
    AR2 += 0xe0;
    XAR0 = dbl(*(AR6 + 0x11c));
    dbl(*(AR3 + 0x40)) = XAR2;
    sub_251BC();
    TC1 = (*AR5 == 3);
    if (TC1) goto loc_25522;
    if (T3 != 0) goto loc_25512;
    T0 = *(AR7 + 0x3c0);
    T1 = *(AR5 + 6);
    AC0 = dbl(+AR5);
    sub_2A0A7();
    *(AR7 + 0x3c0) = T0;
loc_25512:
    T0 = *(AR7 + 0x3c0);
    XAR0 = AR5;
    sub_2525B();
    XAR0 = AR5;
    sub_252F0();
loc_25522:
    AC0 = T2;
    XAR0 = SP[0x0];
    || AC0 = AC0 << 1;
    T1 = AC0;
    || T0 = 0;
    sub_2B5C0();
    XAR1 = AR7;
    T1 = *(AR7 + 0x3c0);
    XAR0 = SP[0x0];
    XAR2 = AR5;
    || T0 = T2;
    AR1 += 0x312;
    sub_26FE2();
    XAR1 = AR7;
    T1 = *(AR7 + 0x3c0);
    XAR0 = SP[0x0];
    XAR3 = dbl(*(AR6 + 0x11a));
    XAR2 = AR5;
    AR1 += 0xc;
    || T0 = T2;
    sub_23560();
    XAR0 = SP[0x0];
    XAR1 = SP[0x0];
    XAR2 = AR7;
    || T0 = T2;
    sub_2A2B8();
    XAR0 = dbl(*(AR6 + 0x118));
    XAR1 = SP[0x0];
    || T0 = 0xf;
    T1 = 0x11;
    || AR2 = T2;
    sub_2828E();
    AC0 = 0;
    XAR0 = dbl(*(AR6 + 0x11a));
    dbl(*(AR5 + 0x40)) = AC0;
    XAR1 = AR5;
    sub_25180();
    SP += 0x122;
    XAR6 = POP();
    XAR7 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x000255A7 sub_255A7 | 68B | lifted | callers(1): sub_258FD */
void sub_255A7(void)
{
    PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR6);
    PUSH(XAR7);
    SP += -1;
    XAR5 = AR0;
    XAR6 = AR2;
    XAR7 = AR1;
    XAR0 = AR6;
    || T2 = T0;
    sub_28272();
    if (T2 <= 0) goto loc_255DF;
    AR1 = T2 - 1;
    BRC0 = AR1;
    XAR2 = AR5;
    XAR3 = AR7;
    XAR4 = AR6;
    BLOCK_REPEAT(BRC + 1, loc_255DD)  /* loop through loc_255DD */
    T1 = *AR4++ - T0;
    AC0 = (*AR3++ << T1);
loc_255DD:
    *AR2++ = AC0;
loc_255DF:
    SP += 1;
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T2 = POP();
    return;
}

/* @@ 0x000255EB sub_255EB | 62B | lifted | callers(1): sub_2577F */
void sub_255EB(void)
{
    PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR6);
    PUSH(XAR7);
    SP += -1;
    XAR5 = AR0;
    XAR6 = AR2;
    XAR7 = AR1;
    XAR0 = AR6;
    || T2 = T0;
    sub_28272();
    if (T2 <= 0) goto loc_2561D;
    AR1 = T2 - 1;
    BRC0 = AR1;
    BLOCK_REPEAT(BRC + 1, loc_2561A)  /* loop through loc_2561A */
    T1 = *AR6++ - T0;
    AC0 = dbl(*AR7++);
    AC0 = AC0 << T1;
loc_2561A:
    dbl(*AR5++) = AC0;
loc_2561D:
    SP += 1;
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T2 = POP();
    return;
}

/* @@ 0x00025629 sub_25629 | 57B | lifted | callers(3): sub_21BC1, sub_25662, sub_258FD */
void sub_25629(void)
{
    SP += -1;
    if (AR0 <= 0) T0 = 0x7fff;
    if (AR0 <= 0) goto loc_2565E;
    T0 = T1;
    || HI(AC0) = T0;
    T1 = AR0;
    AR0 = AR1;
    XAR1 = SP[0x0];
    sub_24152();
    T1 = SP[0x0];
    if (T1 > 0) T0 = 0;
    if (T1 > 0) goto loc_2565E;
    HI(AC0) = T0;
    AC0 = AC0 << T1;
    || SATD = 1;
    SATD = 0;
    || AC1 = -AC0;
    AC0 = (0x7fff << 16);
    AC0 += AC1;
    T0 = HI(AC0);
loc_2565E:
    SP += 1;
    return;
}

/* @@ 0x00025662 sub_25662 | 285B | lifted | callers(1): sub_2577F */
void sub_25662(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR6);
    PUSH(XAR7);
    SP += -0x12;
    AC0 = (0x2000 << 16);
    XAR5 = AR0;
    XAR6 = AR1;
    SP[0xa] = T0;
    SP[0xb] = T1;
    XAR1 = SP[0xd];
    SP[0xc] = AR4;
    || AR0 = -4;
    dbl(SP[0x8]) = XAR2;
    T0 = -3;
    || T1 = AR3;
    sub_24152();
    T1 = SP[0xd];
    T1 -= 0xf;
    HI(AC0) = T0;
    AC0 = AC0 << T1;
    dbl(SP[0x0]) = AC0;
    AC0 = AC0 << 1;
    AC0 += dbl(SP[0x0]);
    T2 = HI(AC0);
    AC3 = 0;
    T2 += 1;
    T3 = 1;
    TC1 = (T2 >= T3);
    if (TC1) AC3 += 1;
    T3 = T3 << 1;
    TC1 = (T2 >= T3);
    if (TC1) AC3 += 1;
    T3 = T3 << 1;
    TC1 = (T2 >= T3);
    if (TC1) AC3 += 1;
    T3 = -AC3;
    AR1 = T3;
    AC0 = AC3 + SP[0xa];
    SP[0xa] = AC0;
    AC0 = AC3 + SP[0xb];
    SP[0xb] = AC0;
    AC0 = dbl(SP[0x0]);
    AC0 = AC0 << 1;
    dbl(SP[0x2]) = AC0;
    || AR1 = 8;
    AC0 = 0;
    T3 = AR1;
    dbl(SP[0x4]) = AC0;
    AR3 = 0;
loc_256DE:
    AC0 = dbl(SP[0x2]);
    AC0 += dbl(SP[0x4]);
    AC1 = AC0 | 0;
    AC0 = rnd(AC0);
    AR1 = SP[0xc];
    || AR2 = HI(AC0);
    TC1 = (AR1 >= AR2);
    AR1 = AR3;
    AR1 = (ulong)AR1 << 1;
    XAR7 = AR6;
    || M40 = 1;
    if (!TC1) AC0 = (SP[0xc] << 16);
    AC0 = 0;
    || T2 = HI(AC0);
    dbl(SP[0x4]) = AC1;
    T2 -= AR3;
    AR7 += AR1;
    if (T2 < 0) goto loc_25720;
    XAR3 = dbl(SP[0x8]);
    BRC0 = T2;
    T1 = AR1;
    AR3 += AR1;
    || BLOCK_REPEAT(BRC + 1, loc_2571E)  /* loop through loc_2571E */
    AC3 = dbl(*AR3++);
    AC3 = AC3 << T1;
loc_2571E:
    AC0 += AC3;
loc_25720:
    T3 = -EXP(AC0);
    AC0 = MANT(AC0);
    AR1 = SP[0xb];
    dbl(ST0) = AC0;
    || AR1 += T3;
    AC0 = 0;
    || T3 = AR1;
    AR1 = ST0;
    SP[0xf] = AR1;
    if (T2 < 0) goto loc_25742;
    BRC0 = T2;
    T1 = AR1;
    BLOCK_REPEAT(BRC + 1, loc_25740)  /* loop through loc_25740 */
    AC3 = dbl(*AR7++);
    AC3 = AC3 << T1;
loc_25740:
    AC0 += AC3;
loc_25742:
    T2 = -EXP(AC0);
    AC0 = MANT(AC0);
    AR1 = SP[0xa];
    || T1 = T3;
    AR0 = HI(AC0);
    AR1 += T2;
    T0 = SP[0xf];
    || M40 = 0;
    sub_25629();
    AC0 = dbl(SP[0x4]);
    T3 += -1;
    AR1 = *AR5;
    AC0 -= dbl(SP[0x0]);
    || TC1 = (T0 >= AR1);
    if (!TC1) *AR5 = T0;
    AR1 = T3;
    || AC0 = rnd(AC0);
    AR5++;
    || AR3 = HI(AC0);
    if (AR1 != 0) goto loc_256DE;
    SP += 0x12;
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x0002577F sub_2577F | 165B | lifted | callers(1): sub_23CEF */
void sub_2577F(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR7);
    PUSH(XAR6);
    SP += -0x11e;
    XAR6 = XSP;
    XAR5 = (AR6 + 0xe4);
    AR5++;
    || AC0 = 0;
    XAR7 = SP[0x0];
    dbl(*AR7++) = AC0;
    dbl(*(AR6 + 0xe0)) = XAR1;
    dbl(*(AR6 + 0xe2)) = XAR0;
    *(AR6 + 0xe4) = -0x1e;
    XAR2 = dbl(*(AR6 + 0xe0));
    XAR1 = AR5;
    XAR0 = AR7;
    || T3 = T0;
    sub_2961C();
    XAR2 = AR5;
    XAR1 = AR7;
    XAR0 = AR7;
    || T2 = T0;
    sub_255EB();
    XAR7 = SP[0x70];
    XAR2 = dbl(*(AR6 + 0xe0));
    *(AR6 + 0x11c) = T0;
    AC0 = 0;
    *(AR6 + 0xe4) = -0x1e;
    dbl(*AR7++) = AC0;
    || T0 = T3;
    XAR0 = AR7;
    XAR1 = AR5;
    || T1 = T2;
    sub_2955C();
    XAR2 = AR5;
    XAR1 = AR7;
    XAR0 = AR7;
    || T0 = T2;
    sub_255EB();
    T1 = T0;
    T0 = *(AR6 + 0x11c);
    XAR2 = SP[0x70];
    || AR3 = T3;
    XAR0 = dbl(*(AR6 + 0xe2));
    XAR1 = SP[0x0];
    || AR4 = T2;
    sub_25662();
    SP += 0x11e;
    XAR6 = POP();
    XAR7 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x00025824 sub_25824 | 217B | lifted | callers(1): sub_258FD */
void sub_25824(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR6);
    PUSH(XAR7);
    SP += -0xe;
    T0 = 0x20;
    || T3 = T0;
    XAR5 = AR4;
    dbl(SP[0x2]) = XAR0;
    T2 = AR4;
    dbl(SP[0x4]) = XAR2;
    dbl(ST0) = XAR1;
    XAR0 = AR5;
    || T0 -= T1;
    AR0 += T1;  /* hidden in IDA */
    || dbl(SP[0x8]) = XAR3;
    sub_28327();
    T1 = EXP(AC0);
    AC0 = AC0 << T1;
    SP[0xa] = HI(AC0);
    AR6 = -T1;
    XAR0 = AR5;
    || T1 = 5;
    AR1 = 0x40;
    || T0 = T3;
    sub_296D7();
    T1 = -EXP(AC0);
    AC0 = MANT(AC0);
    SP[0xb] = HI(AC0);
    AR1 = 0x199a;
    TC1 = (AR1 >= T3);
    AR7 = T1;
    if (TC1) goto loc_258D9;
    XAR0 = AR5;
    T0 = 0x20;
    AR0 += T2;
    || T0 -= T2;
    sub_28327();
    AR1 = 0x40;
    T2 = -EXP(AC0);
    AC0 = MANT(AC0);
    XAR0 = AR5;
    || T1 = 4;
    dbl(SP[0x0]) = AC0;
    || T0 = T3;
    sub_296D7();
    T1 = -EXP(AC0);
    AC0 = MANT(AC0);
    T3 = HI(AC0);
    AC0 = (SP[0xa] << 16);
    || AR5 = HI(AC0);
    FRCT = 1;
    AC0 = T3 * AC0;
    AC1 = (SP[0x0] << 16);
    T0 = -EXP(AC0);
    AC0 = MANT(AC0);
    AC1 = SP[0xb] * AC1;
    T3 = -EXP(AC1);
    AC1 = MANT(AC1);
    SP[0xc] = T1;
    || FRCT = 0;
    AR0 = HI(AC1);
    T1 += AR6;
    T1 += T0;
    AR1 = T2;
    AR1 += AR7;
    T0 = HI(AC0);
    AR1 += T3;
    sub_241A1();
    if (T0 == 0) goto loc_258D9;
    AR1 = SP[0x0];
    AR7 = SP[0xc];
    SP[0xa] = AR1;
    || AR6 = T2;
    SP[0xb] = AR5;
loc_258D9:
    XAR3 = dbl(SP[0x2]);
    AR1 = SP[0xb];
    *AR3 = AR1;
    XAR3 = dbl(ST0);
    *AR3 = AR7;
    XAR3 = dbl(SP[0x4]);
    AR1 = SP[0xa];
    *AR3 = AR1;
    XAR3 = dbl(SP[0x8]);
    *AR3 = AR6;
    SP += 0xe;
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x000258FD sub_258FD | 264B | lifted | callers(1): sub_23CEF */
void sub_258FD(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR6);
    PUSH(XAR7);
    SP += -0x1a;
    dbl(SP[0x2]) = XAR0;
    AR2 = T0;
    XAR6 = XAR2;
    XAR2 = (AR0 + 0x20);
    XAR3 = (AR0 + 0x48);
    XAR5 = XAR1;
    XAR4 = (AR0 + 0x54);
    BRC0 = 2;
    BLOCK_REPEAT(BRC + 1, loc_2594A)  /* loop through loc_2594A */
    XAR0 = AR2;
    XAR1 = (AR2 + -0x10);
    REPEAT(7 + 1)  /* next instruction */
    *AR0++ = *AR1++;
    XAR0 = AR3;
    XAR1 = (AR3 + -0x10);
    REPEAT(7 + 1)  /* next instruction */
    *AR0++ = *AR1++;
    XAR1 = (AR4 + -2);
    AR2 -= 8;
    AR3 -= 8;
loc_2594A:
    *AR4-- = *AR1;
    XAR3 = dbl(SP[0x2]);
    || HI(AC1) = T0;
    dbl(SP[0x8]) = XAR3;
    AR3 += 0x28;  /* hidden in IDA */
    || dbl(SP[0x4]) = XAR3;
    dbl(ST0) = XAR3;
    AC0 = AC1 >> 11;
    AC0 += (1 << 16);
    XAR7 = SP[0xa];
    AR3 = HI(AC0);
    T2 = 0;
    || AC0 = AC1 >> 12;
    AC0 += (1 << 16);
    AR4 = HI(AC0);
    || T3 = 8;
loc_25977:
    AR1 = AR4;
    XAR3 = AR6;
    XAR2 = AR5;
    XAR0 = AR7;
    SP[0x0] = AR1;
    T0 = AR2;
    T1 = AR3;
    XAR4 = AR5;
    XAR1 = SP;
    sub_25824();
    XAR3 = dbl(ST0);
    AR0 = AR5;
    T1 = SP;
    *AR3++ = AR0;
    AR1 = AR6;
    T0 = AR1 + *AR6++;
    *AR7++ = T0;
    dbl(ST0) = XAR3;
    T0 = AR7;
    sub_25629();
    XAR3 = dbl(SP[0x8]);
    AR1 = 0x199a;
    *AR3++ = T0;
    || TC1 = (T0 >= AR1);
    dbl(SP[0x8]) = XAR3;
    || T2 = (ulong)T2 << 1;
    AR5 += 0x20;
    || T3 -= 1;
    if (!TC1) T2 += 1;
    if (T3 != 0) goto loc_25977;
    XAR0 = dbl(SP[0x4]);
    XAR1 = dbl(SP[0x4]);
    XAR2 = SP[0xa];
    || T0 = 8;
    sub_255A7();
    XAR4 = dbl(SP[0x2]);
    XAR0 = dbl(SP[0x4]);
    *(AR4 + 0x50) = T0;
    XAR3 = AR0;
    AR1 = *AR3++;
    REPEAT(7 + 1)  /* next instruction */
    || AR2 = 0;
    AR1 = *AR3++;
    || AR2 |= AR1;
    if (AR2 != 0) goto loc_259F7;
    REPEAT(7 + 1)  /* next instruction */
    *AR0++ = 1;
    *(AR4 + 0x50) = -0x1e;
loc_259F7:
    T0 = T2;
    SP += 0x1a;
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x00025A08 sub_25A08 | 62B | lifted | callers(1): sub_25B96 */
void sub_25A08(void)
{
    AR1 = 0x20;
    TC1 = (T0 == AR1);
    if (TC1) goto loc_25A20;
    AR1 = 0x80;
    TC1 = (T0 == AR1);
    XAR2 = &word_193BC;
    goto loc_25A26;
loc_25A20:
    XAR2 = &word_1938A;
loc_25A26:
    AR1 = *AR2++;
    XAR3 = XAR0;
    AR1 -= 1;
    BRC0 = AR1;
    AR0 += *AR2++;
    BLOCK_REPEAT(BRC + 1, loc_25A3E)  /* loop through loc_25A3E */
    AR3 += *AR2++;
    AC0 = dbl(*AR0);
    dbl(*AR0) = dbl(*AR3);
loc_25A3E:
    AR0 += *AR2++;
    || dbl(*AR3) = AC0;
    return;
}

/* @@ 0x00025A46 sub_25A46 | 66B | lifted | callers(1): sub_25B96 */
void sub_25A46(void)
{
    PUSH(T2);
    M40 = 1;
    FRCT = 1;
    T2 = T1;
    AC0 = T0;
    || T0 = 3;
    XAR1 = XAR0;
    || AC0 = AC0 >> 1;
    AR2 = AC0 - 1;
    BRC0 = AR2;
    AR1 += 2;
    XAR2 = XAR1;
    AC0 = (*AR2++ << 16);
    || BLOCK_REPEAT(BRC + 1, loc_25A7C)  /* loop through loc_25A7C */
    AC2 = AC0 + (*AR0 << 16);
    || AC1 = (*POSTADD(AR2, T0) << 16);
    AC3 = (*AR0 << 16) - AC0;
    || *AR0++ = HI((AC2 << T2));
    AC2 = AC1 + (*AR0 << 16);
    || *AR1++ = HI((AC3 << T2));
    AC3 = (*AR0 << 16) - AC1;
    || *POSTADD(AR0, T0) = HI((AC2 << T2));
loc_25A7C:
    *POSTADD(AR1, T0) = HI((AC3 << T2));  /* hidden in IDA */
    || AC0 = (*AR2++ << 16);
    FRCT = 0;
    M40 = 0;
    T2 = POP();
    return;
}

/* @@ 0x00025A88 sub_25A88 | 41B | lifted | callers(1): sub_25B96 */
void sub_25A88(void)
{
    XAR1 = XAR0;
    T0 = T0 >> 1;
    T0 -= 1;
    BRC0 = T0;
    AC0 = dbl(*AR0++);
    AC1 = AC0 + dual(*AR0);
    AC2 = AC0 - dual(*AR0++);
    BLOCK_REPEAT(BRC + 1, loc_25AA9)  /* loop through loc_25AA9 */
    AC0 = dbl(*AR0++);
    AC1 = AC0 + dual(*AR0);
    || dbl(*AR1++) = AC1;  /* hidden in IDA */
loc_25AA9:
    AC2 = AC0 - dual(*AR0++);
    || dbl(*AR1++) = AC2;
    return;
}

/* @@ 0x00025AB1 sub_25AB1 | 92B | lifted | callers(1): sub_25D72 */
void sub_25AB1(void)
{
    M40 = 1;
    FRCT = 1;
    XCDP = &word_18CB4;
    AC0 = *AR0 * *POSTADD(CDP, T0);
    XAR3 = XCDP;
    AR3 += 0x80;
    PUSH(T2); PUSH(T3);
    ARMS = 0;
    T2 = AR2;
    AR2 = T1 - 1;
    BRC0 = AR2;
    XAR2 = XAR1;
    T1 = 3;
    T3 = *POSTADD(AR3, T0);
    AC1 = *AR2++ * T3;
    BLOCK_REPEAT(BRC + 1, loc_25AFF)  /* loop through loc_25AFF */
    AC0 = *AR1++ * *CDP;  /* hidden in IDA */
    || AC1 = AC1 + *POSTADD(AR2, -T1) * *POSTADD(CDP, T0);
    AC0 = AC0 - *AR1-- * T3;
    AC2 = AC0 + (*AR0 << 16);
    || T3 = *POSTADD(AR3, T0);
    AC3 = (*AR0 << 16) - AC0;
    || *AR0++ = HI((AC2 << T2));
    AC2 = AC1 + (*AR0 << 16);
    || *AR1++ = HI((AC3 << T2));
    AC3 = AC1 - (*AR0 << 16);
    || *AR0++ = HI((AC2 << T2));
loc_25AFF:
    *POSTADD(AR1, -T1) = HI((AC3 << T2));  /* hidden in IDA */
    || AC1 = *AR2++ * T3;
    ARMS = 1;
    FRCT = 0;
    M40 = 0;
    T2 = POP(); T3 = POP();
    return;
}

/* @@ 0x00025B0D sub_25B0D | 69B | lifted | callers(2): sub_25B52, sub_25D72 */
void sub_25B0D(void)
{
    if (T0 <= 0) goto loc_25B4E;
    AR4 = T0 - 1;
    BRC0 = AR4;
    XAR3 = XAR1;
    XAR2 = XAR0;
    AR3 += 1;
    AR2 += 1;
    T1 = -1;
    T0 = -2;
    SATD = 0;
    AC0 = *AR0;
    AC1 = AC0 + *AR1;
    BLOCK_REPEAT(BRC + 1, loc_25B48)  /* loop through loc_25B48 */
    AC2 = *AR1++ - AC0;
    AC0 = *AR1;
    || *AR0++ = (AC1 << T1);
    AC2 = AC0 + *AR0;
    || *AR1-- = (AC2 << T1);
    AC1 = *AR0 - AC0;
    || *POSTADD(AR1, T0) = (AC2 << T1);
    AC0 = *(AR0 + 1);
loc_25B48:
    AC1 = AC0 + *AR1;
    || *AR0++ = (AC1 << T1);
loc_25B4E:
    SATD = 0;
    return;
}

/* @@ 0x00025B52 sub_25B52 | 68B | lifted | callers(1): sub_25D72 */
void sub_25B52(void)
{
    if (T0 <= 0) goto loc_25B4E;
    AR4 = T0 - 1;
    BRC0 = AR4;
    XAR3 = XAR1;
    XAR2 = XAR0;
    AR3 += 1;
    AR2 += 1;
    T1 = -1;
    T0 = -2;
    SATD = 0;
    AC0 = *AR0;
    AC1 = AC0 + *AR1;
    BLOCK_REPEAT(BRC + 1, loc_25B8C)  /* loop through loc_25B8C */
    AC2 = AC0 - *AR1++;
    AC0 = *AR1;
    || *AR0++ = (AC1 << T1);
    AC2 = AC0 + *AR0;
    || *AR1-- = (AC2 << T1);
    AC1 = AC0 - *AR0;
    || *POSTADD(AR1, T0) = (AC2 << T1);
    AC0 = *(AR0 + 1);
loc_25B8C:
    AC1 = AC0 + *AR1;
    || *AR0++ = (AC1 << T1);
    SATD = 0;
    return;
}

/* @@ 0x00025B96 sub_25B96 | 396B | lifted | callers(2): sub_25D22, sub_25D49 */
void sub_25B96(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR6);
    PUSH(XAR7);
    SP += -0xc;
    AC0 = 1;
    dbl(SP[0x0]) = XAR0;
    || T2 = T1;
    SP[0x2] = T0;
    || AC0 = AC0 << T2;
    SP[0x3] = AC0;
    || AC0 -= 1;
    SP[0xa] = AC0;
    BRC0 = SP[0xa];
    AC1 = (0x100 << 16);
    || BLOCK_REPEAT(BRC + 1, loc_25BC0)  /* loop through loc_25BC0 */
    AC0 = SQ(*AR0++);
    AC0 = AC0 + SQ(*AR0++);
loc_25BC0:
    AC1 = max(AC0, AC1);
    T3 = EXP(AC1);
    || AR1 = -1;
    T3 -= 1;
    TC1 = (T3 == AR1);
    if (TC1) goto loc_25BE0;
    if (T3 == 0) goto loc_25BDC;
    AR1 = 1;
    TC1 = (T3 == AR1);
    if (TC1) goto loc_25BDC;
    goto loc_25BE2;
    || AR6 = 0;
loc_25BDC:
    goto loc_25BE2;
    || AR6 = -1;
loc_25BE0:
    AR6 = -2;
loc_25BE2:
    T0 = SP[0x3];
    XAR0 = dbl(SP[0x0]);
    sub_25A08();
    XAR0 = dbl(SP[0x0]);
    || T1 = AR6;
    T0 = SP[0x3];
    if (AR6 != 0) goto loc_25BF8;
    sub_25A88();
    goto loc_25BFB;
loc_25BF8:
    sub_25A46();
loc_25BFB:
    AR1 = SP[0x3];
    AR2 = AR1;
    AC0 = AR2;
    ST0 = AR6;
    || AR1 = 2;
    TC1 = (T2 < AR1);
    || AC0 = AC0 >> 2;
    SP[0x4] = AC0;
    if (TC1) goto loc_25D0F;
    AR1 = T2 - 1;
    AR6 = 0x80;
    ST1 = AR1;
    || AR1 = 2;
    SP[0x8] = AR1;
    || AR7 = 1;
    T3 -= 2;
    AR3LC = 1;
    XAR3 = &word_18CB4;
    BSA23 = AR3;
    AR3 = 0x80;
    CDPLC = 1;
    XCDP = &word_18CB4;
    BSAC = CDP;
    CDP = 0;
    || M40 = 1;
loc_25C46:
    TC1 = (AR7 >> SP[0]) & 1;
    XAR0 = dbl(SP[0x0]);
    || if (TC1) goto loc_25C67;
    BRC0 = SP[0xa];
    AC1 = (0x100 << 16);
    || BLOCK_REPEAT(BRC + 1, loc_25C60)  /* loop through loc_25C60 */
    AC0 = SQ(*AR0++);
    AC0 = AC0 + SQ(*AR0++);
loc_25C60:
    AC1 = max(AC0, AC1);
    T3 = EXP(AC1);
    T3 -= 1;
loc_25C67:
    AR1 = 2;
    AR1 = SP[0x8];
    || TC1 = (T3 < AR1);
    T1 = SP[0x8];
    || AR1 = (ulong)AR1 << 1;
    SP[0x9] = AR1;
    || T2 = 0;
    AR1 = SP[0x4];
    SP[0xb] = T3;
    || AR1 -= 1;
    BRC0 = AR1;
    XAR0 = dbl(SP[0x0]);
    || T0 = AR6;
    if (TC1) T2 = -1;
    XAR1 = AR0;
    || FRCT = 1;
    AR1 += SP[0x9];
    AR4 = T1;
    AR4 += T1;
    || AR5 = -1;
    AR5 += AR4;
    || BK03 = 0x200;
    XAR2 = XAR1;
    || BKC = 0x200;
    T3 = T1 - 1;
    AR0 -= AR4;
    BRC1 = T3;
    BLOCK_REPEAT(BRC + 1, loc_25CE2)  /* loop through loc_25CE2 */
    AR0 += AR4;
    AC1 = *AR2++ * *AR3;
    || BLOCK_REPEAT(BRC + 1, loc_25CD4)  /* loop through loc_25CD4 */
    AC0 = *AR1++ * *CDP;  /* hidden in IDA */
    || AC1 = AC1 + *AR2++ * *POSTADD(CDP, T0);
    AC0 = AC0 - *AR1-- * *POSTADD(AR3, T0);
    AC2 = AC0 + (*AR0 << 16);
    || T1 = *AR3;
    AC3 = (*AR0 << 16) - AC0;
    || *AR0++ = HI((AC2 << T2));
    AC2 = AC1 + (*AR0 << 16);
    || *AR1++ = HI((AC3 << T2));
    AC3 = (*AR0 << 16) - AC1;
    || *AR0++ = HI((AC2 << T2));
loc_25CD4:
    *AR1++ = HI((AC3 << T2));  /* hidden in IDA */
    || AC1 = *AR2++ * T1;
    BRC1 = T3;
    AR3 = 0x80;
    || AR2 += AR5;
loc_25CE2:
    CDP = 0;
    || AR1 += AR4;
    AR1 = SP[0x4];
    || FRCT = 0;
    T3 = SP[0xb];
    || AR1 = AR1 >> 1;
    SP[0x4] = AR1;
    AR1 = SP[0x9];
    ST1 += -1;
    SP[0x8] = AR1;
    AR1 = T2 + ST0;
    ST0 = AR1;
    || AR6 = AR6 >> 1;
    AR1 = ST1;
    || AR7 += 1;
    T3 -= 2;
    if (AR1 != 0) goto loc_25C46;
    CDPLC = 0;
    AR3LC = 0;
loc_25D0F:
    T0 = SP[0x2];
    || M40 = 0;
    T0 -= ST0;
    SP += 0xc;
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x00025D22 sub_25D22 | 39B | lifted | callers(2): sub_26282, sub_26FE2 */
void sub_25D22(void)
{
    PUSH(XAR5);
    PUSH(T3); PUSH(T2);
    AR2 = AR1;
    || AR1 = 1;
    XAR5 = AR0;
    T2 = T1 - 1;
    if (AR2 == 0) *(AR5 + 1) = 0;
    sub_25D72();
    XAR0 = AR5;
    || T1 = T2;
    sub_25B96();
    T0 -= T2;
    || T3 = POP(); T2 = POP();
    XAR5 = POP();
    return;
}

/* @@ 0x00025D49 sub_25D49 | 41B | lifted | callers(2): sub_26FE2, sub_2A1F8 */
void sub_25D49(void)
{
    PUSH(XAR5);
    PUSH(T3); PUSH(T2);
    XAR5 = AR0;
    || T2 = T1;
    T1 = T2 - 1;
    T3 = AR1;
    sub_25B96();
    AR1 = 0;
    || AR2 = T3;
    XAR0 = AR5;
    || T1 = T2;
    sub_25D72();
    if (T3 == 0) *(AR5 + 1) = 0;
    T3 = POP(); T2 = POP();
    XAR5 = POP();
    return;
}

/* @@ 0x00025D72 sub_25D72 | 223B | lifted | callers(2): sub_25D22, sub_25D49 */
void sub_25D72(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR6);
    PUSH(XAR7);
    || AC0 = 1;
    AC0 = AC0 << T1;
    SP += -2;
    SP[0x0] = AC0;
    XAR7 = AR0;
    AR3 = SP[0x0];
    XAR6 = AR7;
    || T1 = -T1;
    AC0 = 0x200;
    || T2 = T0;
    XAR5 = AR6;
    || AC0 = AC0 << T1;
    SP[0x1] = AC0;
    || AC0 = AR3;
    AR5 += AR3;
    || AC0 = AC0 >> 2;
    T3 = AC0 - 1;
    if (AR2 == 0) goto loc_25DE1;
    if (AR1 != 0) goto loc_25DC7;
    AC1 = (*AR6++ << 15);
    AC1 += (*AR6-- << 15);
    AC2 = (*AR6++ << 15);
    AC2 -= (*AR6-- << 15);
    *AR5++ = HI(AC2);
    || *AR6++ = HI(AC1);
    *AR5-- = 0;
    *AR6++ = 0;
    || goto loc_25DF5;
loc_25DC7:
    AC1 = (*AR6 << 15);
    AC1 += (*AR5 << 15);
    AC1 = AC1 >> 1;
    AC0 = (*AR6 << 15);
    || *AR6++ = HI(AC1);
    AC0 -= (*AR5 << 15);
    AC0 = AC0 >> 1;
    goto loc_25DF3;
loc_25DE1:
    AC1 = (*AR6++ << 15);
    AC1 += (*AR6-- << 15);
    AC0 = (*AR6++ << 15);
    AC0 -= (*AR6-- << 15);
    *AR6++ = HI(AC1);
loc_25DF3:
    *AR6++ = HI(AC0);
loc_25DF5:
    AR5 -= 2;
    if (AR1 != 0) goto loc_25E07;
    XAR0 = AR6;
    XAR1 = AR5;
    || T0 = T3;
    sub_25B0D();
    goto loc_25E12;
loc_25E07:
    XAR0 = AR6;
    XAR1 = AR5;
    || T0 = T3;
    sub_25B52();
loc_25E12:
    T0 = SP[0x1];
    XAR0 = AR6;
    || AR2 = -1;
    XAR1 = AR5;
    || T1 = T3;
    sub_25AB1();
    AR1 = SP[0x0];
    AR1 = AR1 >> 1;
    AR7 += AR1;
    XAR3 = AR7;
    || AC0 = (*AR7 << 16);
    AR3++;
    || AC0 = AC0 >> 1;
    *AR7 = HI(AC0);
    AC0 = (*AR3 << 16);
    || SATD = 1;
    SATD = 0;
    || AC0 = -AC0;
    AC0 = AC0 >> 1;
    *AR3 = HI(AC0);
    SP += 2;
    XAR7 = POP();
    XAR6 = POP();
    T0 = T2 + 1;
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x00025E54 sub_25E54 | 217B | lifted | callers(1): sub_261C8 */
void sub_25E54(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR6);
    PUSH(XAR7);
    SP += -0xa;
    XAR5 = AR2;
    XAR6 = AR1;
    dbl(SP[0x2]) = XAR0;
    T3 = AR2;
    XAR7 = dbl(AR0);
    SP[0x8] = T0;
    dbl(ST0) = XAR4;
    dbl(SP[0x4]) = XAR3;
    XAR0 = AR6;
    AC3 = 4;
    T2 = 0x10;
    TC1 = (T2 < T3);
    if (TC1) AC3 += 1;
    T2 = T2 << 1;
    TC1 = (T2 < T3);
    if (TC1) AC3 += 1;
    AC3 = -AC3;
    SP[0x9] = AC3;
    XAR2 = AR7;
    || T2 = T1;
    XAR1 = AR7;
    || T0 = T3;
    sub_2A6B1();
    XAR3 = dbl(SP[0x2]);
    *AR3 = HI(AC0);
    T2 = (ulong)T2 << 1;
    AR1 = T2 + *AR6;
    AR1 = *AR3;
    || *AR6 = AR1;
    if (AR1 == 0) goto loc_25F16;
    AR2 = SP[0x8];
    AC0 = AR2;
    AC0 = AC0 << 10;
    AC0 = AC0 >> 4;
    dbl(SP[0x0]) = AC0;
    || M40 = 1;
    AC2 = 0;
    AC3 = dbl(SP[0x0]);
    if (T3 <= 0) goto loc_25EF4;
    AR3 = T3 - 1;
    BRC0 = AR3;
    XAR4 = &word_18CB4;
    XAR1 = AR7;
    XAR2 = dbl(ST0);
    T3 = SP[0x9];
    BLOCK_REPEAT(BRC + 1, loc_25EF1)  /* loop through loc_25EF1 */
    || FRCT = 1;
    AC0 = SQ(*AR1++);
    || T0 = HI(AC3);
    T1 = HI(AC0);
    AC1 = *(AR4 + T0) * T1;
    AC1 = AC1 << T3;
    *AR2++ = *(AR4 + T0);
    || AC2 += AC1;
loc_25EF1:
    AC3 += dbl(SP[0x0]);
loc_25EF4:
    FRCT = 0;
    T0 = -EXP(AC2);
    AC0 = MANT(AC2);
    XAR3 = dbl(SP[0x4]);
    AR2 = -0x8000;
    AR1 = HI(AC0);
    TC1 = (AR1 != AR2);
    T0 -= SP[0x9];
    T2 += T0;
    *AR5 = AR1;
    || *AR3 = T2;
    if (!TC1) *AR5 = -0x7fff;
    goto loc_25F1F;
loc_25F16:
    XAR3 = dbl(SP[0x4]);
    *AR3 = 0;
    *AR5 = 0;
loc_25F1F:
    M40 = 0;
    SP += 0xa;
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x00025F30 sub_25F30 | 71B | lifted | callers(1): sub_261C8 */
void sub_25F30(void)
{
    PUSH(T2);
    T2 = *AR1;
    AR2 = T2;
    AC0 = (-0xccc << 16);
    || AR2 = max(T1, AR2);
    T2 -= AR2;
    || AC0 = (ulong)AC0 << 0;
    AC0 = *AR0 * AC0;
    || T1 -= AR2;
    AC0 = (-0x3334 << 16);
    || AC1 = AC0 << T2;
    AC0 = (ulong)AC0 << 0;
    || T1 -= 4;
    AC0 = T0 * AC0;
    AC0 = AC0 << T1;
    AC0 += AC1;
    T1 = -EXP(AC0);
    AC0 = MANT(AC0);
    AR2 += T1;
    if (AC0 == 0) goto loc_25F67;
    AR3 = -0x11;
    TC1 = (AR3 < AR2);
    if (TC1) goto loc_25F6F;
loc_25F67:
    AR2 = -0x11;
    AC0 = (0x7fff << 16);
loc_25F6F:
    *AR0 = HI(AC0);
    *AR1 = AR2;
    T2 = POP();
    return;
}

/* @@ 0x00025F78 sub_25F78 | 207B | lifted | callers(1): sub_261C8 */
void sub_25F78(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR6);
    PUSH(XAR7);
    SP += -6;
    FRCT = 1;
    SP[0x5] = T0;
    XAR5 = AR1;
    SP[0x4] = AR4;
    T0 = SP[0xd];
    XAR7 = XAR0;
    AC0 = SQ(SP[0x5]);
    dbl(SP[0x0]) = XAR2;
    || T3 = T1;
    XAR6 = XAR3;
    || AC0 = AC0 >> 1;
    AR1 = T3;
    AR1 = (ulong)AR1 << 1;
    T2 = AR1 + 1;
    if (AR4 == 0) goto loc_25FD0;
    T1 = SP[0xc];
    T1 = (ulong)T1 << 1;
    T1 -= T2;
    AC1 = SQ(SP[0x4]);
    AC1 = AC1 << T1;
    AC2 = AC1 | 0;
    AC2 += AC0;
    AC0 -= AC1;
    T1 = HI(AC0);
    SP[0x3] = HI(AC2);
    if (T1 != 0) goto loc_25FD4;
    *AR7 = 0;
    *AR5 = 0;
    *AR2 = 0x7fff;
    *AR6 = 0;
    goto loc_26039;
loc_25FD0:
    T1 = HI(AC0);
    SP[0x3] = HI(AC0);
loc_25FD4:
    AC0 = (SP[0x5] << 16);
    AC0 = T1 * AC0;
    AC0 = T0 * AC0;
    T1 = EXP(AC0);
    FRCT = 0;
    SP[0x2] = T1;
    || AC0 = AC0 << T1;
    AC0 = (0x3cd0 << 16);
    || T0 = HI(AC0);
    AC0 = AC0 | 0x13a9;
    sub_24538();
    T0 = AC0;
    AC0 = (SP[0x3] << 16);
    || FRCT = 1;
    AC0 = T0 * AC0;
    T1 = -EXP(AC0);
    AC0 = MANT(AC0);
    *AR6 = T1;
    XAR3 = dbl(SP[0x0]);
    AR2 = -T2;
    AR2 -= T3;
    AR2 += SP[0x2];
    *AR3 = HI(AC0);
    || AR1 = HI(AC0);
    AR2 += 4;
    if (AR1 == 0) goto loc_26017;
    AR1 = AR2 + *AR6;
    AR1 += T2;
    *AR6 = AR1;
loc_26017:
    AC0 = (SP[0x4] << 16);
    AC0 = SP[0x5] * AC0;
    AC0 = T0 * AC0;
    AC0 = 0x4000 * AC0;
    T1 = -EXP(AC0);
    AC0 = MANT(AC0);
    *AR5 = T1;
    AR1 = HI(AC0);
    *AR7 = AR1;
    if (AR1 == 0) goto loc_26039;
    AR1 = T3 + *AR5;
    AR1 += SP[0xc];
    AR1 += AR2;
    AR1 += 2;
    *AR5 = AR1;
loc_26039:
    FRCT = 0;
    SP += 6;
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x00026048 sub_26048 | 242B | lifted | callers(1): sub_261C8 */
void sub_26048(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR6);
    PUSH(XAR7);
    SP += -0xa;
    SP[0x4] = AR3;
    dbl(SP[0x2]) = XAR1;
    || AR6 = T0;
    XAR5 = AR0;
    || AC0 = AR6;
    SP[0x5] = AR4;
    || AC0 = AC0 >> 3;
    ST0 = AC0;
    || T2 = T1;
    XAR7 = dbl(AR0);
    T1 = *AR1;
    || T3 = AR2;
    XAR1 = AR5;
    || T0 = AC0;
    AR2 = T1 + 1;
    sub_28311();
    AR1 = SP[0x5];
    TC1 = (T3 < AR1);
    if (!TC1) AR1 = T3 + 1;
    if (TC1) AR1 += 1;
    ST1 = AR1;
    AR1 = ST0;
    TC1 = (AR1 >= AR6);
    if (TC1) goto loc_26125;
    T1 = SP[0x5];
    AR1 = SP[0x4];
    AR7 += ST0;
    T1 -= ST1;
    AR5 += ST0;
    || HI(AC0) = AR1;
    AR6 -= ST0;
    || AC0 = AC0 << T1;
    dbl(SP[0x0]) = AC0;
    T3 -= ST1;
loc_260B0:
    FRCT = 1;
    AC0 = *AR7++ * T2;
    AC0 = dbl(SP[0x0]);
    || AC2 = AC0 << T3;
    AC0 -= AC2;
    if (AC0 == 0) goto loc_260F2;
    AR1 = ST1;
    XAR0 = SP[0x8];
    SP[0x8] = AR1;
    || FRCT = 0;
    sub_24059();
    XAR3 = dbl(SP[0x2]);
    T1 = HI(AC0);
    XAR0 = SP[0x8];
    AC0 = *AR5 * T1;
    || AR1 = *AR3;
    AR1 += SP[0x8];
    SP[0x8] = AR1;
    || AC0 = AC0 << 1;
    sub_24059();
    AR1 = SP[0x8];
    || AR2 = 2;
    TC1 = (AR1 < AR2);
    if (TC1) goto loc_260F5;
    SP[0x8] = 1;
    goto loc_26115;
loc_260F2:
    SP[0x8] = 0;
loc_260F5:
    T1 = SP[0x8];
    T1 -= 1;
    AC0 = AC0 << T1;
    AR1 = 0x4ccd;
    || AR2 = HI(AC0);
    TC1 = (AR2 >= AR1);
    SP[0x8] = 1;
    || T1 = HI(AC0);
    if (TC1) goto loc_26115;
    AR1 = 0x2000;
    || T1 = HI(AC0);
    T1 = max(AR1, T1);
    goto loc_26119;
loc_26115:
    T1 = 0x4ccd;
loc_26119:
    FRCT = 1;
    AC0 = *AR5 * T1;
    AR6 -= 1;
    *AR5++ = HI(AC0);
    if (AR6 != 0) goto loc_260B0;
loc_26125:
    XAR3 = dbl(SP[0x2]);
    || FRCT = 0;
    *AR3 += 1;
    SP += 0xa;
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x0002613C sub_2613C | 140B | lifted | callers(1): sub_261C8 */
void sub_2613C(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR6);
    PUSH(XAR7);
    SP += -2;
    T2 = AR2;
    XAR5 = AR0;
    XAR7 = AR1;
    XAR2 = AR7;
    || T3 = T0;
    XAR1 = AR5;
    || AR6 = T1;
    sub_2821D();
    XAR0 = SP[0x0];
    XAR2 = AR5;
    XAR1 = AR5;
    || T0 = T3;
    sub_2A6B1();
    AC0 = SP[0x0];
    || AC1 = AC0 | 0;
    AC0 += (*AR7 << 1);
    || AR1 = HI(AC1);
    SP[0x0] = AC0;
    if (AR1 == 0) goto loc_261BC;
    XAR1 = SP[0x1];
    AR0 = SP[0x0];
    || T0 = T2;
    HI(AC0) = AR6;
    || T1 = HI(AC1);
    sub_24152();
    XAR0 = SP[0x1];
    || HI(AC0) = T0;
    sub_24059();
    XAR1 = AR5;
    || T0 = T3;
    XAR0 = AR5;
    || T1 = HI(AC0);
    sub_28338();
    AR1 = SP[0x1];
    T1 = AR1 + *AR7;
    *AR7 = T1;
    if (T1 <= 0) goto loc_261BC;
    XAR0 = AR5;
    || AR2 = 0;
    XAR1 = AR5;
    || T0 = T3;
    sub_282FB();
    *AR7 = 0;
loc_261BC:
    SP += 2;
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x000261C8 sub_261C8 | 148B | lifted | callers(1): sub_253D6 */
void sub_261C8(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR6);
    PUSH(XAR7);
    SP += -0x46;
    XAR5 = AR1;
    XAR6 = AR2;
    XAR4 = ST0;
    XAR7 = AR0;
    XAR1 = SP[0x3f];
    dbl(SP[0x4]) = XAR3;
    T1 = *AR5;
    || T2 = T1;
    XAR2 = SP[0x40];
    XAR0 = SP[0x3e];
    XAR3 = SP[0x41];
    dbl(SP[0x0]) = XAR7;
    SP[0x2] = T2;
    || T3 = T0;
    sub_25E54();
    T1 = SP[0x3f];
    T0 = SP[0x3e];
    XAR1 = dbl(SP[0x4]);
    XAR0 = AR6;
    sub_25F30();
    AR1 = SP[0x3e];
    if (AR1 <= 0) goto loc_26250;
    AR1 = SP[0x41];
    XAR3 = SP[0x45];
    XAR2 = SP[0x44];
    XAR0 = SP[0x42];
    T0 = SP[0x3e];
    T1 = SP[0x3f];
    AR4 = SP[0x40];
    SP[0x0] = AR1;
    SP[0x1] = T3;
    XAR1 = SP[0x43];
    sub_25F78();
    XAR3 = ST0;
    T1 = SP[0x42];
    AR2 = SP[0x43];
    AR4 = SP[0x45];
    XAR1 = AR5;
    dbl(SP[0x0]) = XAR3;
    XAR0 = AR7;
    AR3 = SP[0x44];
    || T0 = T2;
    sub_26048();
    XAR1 = AR5;
    XAR0 = AR7;
    AR2 = SP[0x3f];
    T1 = SP[0x3e];
    || T0 = T2;
    sub_2613C();
loc_26250:
    SP += 0x46;
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x0002625C sub_2625C | 38B | lifted | callers(1): sub_26282 */
void sub_2625C(void)
{
    TC1 = (T0 >= T1);
    AC1 = 0;
    if (TC1) goto loc_2627D;
    T1 -= T0;
    AR3 = T1 - 1;
    BRC0 = AR3;
    POSTADD(AR0, T0;
    POSTADD(AR1, T0;
    || BLOCK_REPEAT(BRC + 1, loc_26279)  /* loop through loc_26279 */
    AR3 = *AR1++;
    || AC0 = (*AR0++ << 16);
    TC1 = (AR3 == AR2);
loc_26279:
    if (TC1) AC1 = max(AC0, AC1);
loc_2627D:
    T0 = -EXP(AC1);
    AC1 = MANT(AC1);
    return;
}

/* @@ 0x00026282 sub_26282 | 346B | lifted | callers(1): sub_23560 */
void sub_26282(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR6);
    PUSH(XAR7);
    SP += -8;
    XAR5 = AR0;
    XAR6 = AR2;
    dbl(SP[0x0]) = XAR1;
    XAR7 = AR4;
    AR1 = AR0;
    T3 = SP[0xf];
    SP[0x5] = AR1;
    SP[0x4] = T1;
    dbl(SP[0x2]) = XAR3;
    AR1 = T3;
    XAR0 = AR7;
    ST0 = AR1;
    AR2 = SP[0x5];
    || T2 = T0;
    T1 = ST0;
    || T0 = T3;
    XAR1 = dbl(SP[0x2]);
    sub_2625C();
    T1 = 0x100;
    XAR0 = AR5;
    ST1 = T0;
    || T0 = 0;
    sub_2B5C0();
    CDP = T3;
    AR2 = CDP;
    AR1 = ST0;
    TC1 = (AR2 >= AR1);
    T3 = 0;
    if (TC1) goto loc_26397;
    AR3 = CDP;
    AR1 -= AR3;
    AR1 -= 1;
    BRC0 = AR1;
    XAR2 = dbl(SP[0x2]);
    AR2 += CDP;
    BLOCK_REPEAT(BRC + 1, loc_26393)  /* loop through loc_26393 */
    AR3 = SP[0x5];
    AR1 = *AR2;
    TC1 = (AR1 != AR3);
    if (TC1) goto loc_2638E;
    T0 = CDP;
    AR0 = T0 + 1;
    AC0 = (*(AR6 + T0) << 16);
    AC1 = AC0 >> 6;
    HI(AC0) = AR0;
    || FRCT = 1;
    AC0 = T2 * AC0;
    AC1 += (AC0 << 9);
    || AC0 = 0;
    AC0 = AC0 | 0x8000;
    AC0 += AC1;
    AC1 = AC0 >> 9;
    XAR4 = AR7;
    || AR1 = HI(AC1);
    AR4 += CDP;
    AC2 = 0x180;
    || HI(AC3) = AR1;
    AR1 = ST1;
    || AC1 = AC3 | 0;
    T1 = -AR1;
    || AC2 = AC2 << 16;
    if (AC1 < 0) AC1 = AC3 + (1 << 16);
    AC0 -= (AC1 << 9);
    AC0 = AC0 << 6;
    AC0 = 0x200 * AC0;
    AC1 = 0;
    TC1 = (AC0 < AC1);
    AC1 = (-1 << 16);
    if (TC1) AC0 = -AC0;
    AC0 &= AC1;
    if (TC1) AC0 = -AC0;
    AC1 = (0x1ff << 16);
    || AR0 = (ulong)AR0 << 1;
    AC0 &= AC1;
    XAR3 = AR5;
    || T0 = HI(AC0);
    XAR1 = &word_18CB4;
    AR3 += AR0;
    || AC1 = AC0 | 0;
    AC0 = *AR4 * *(AR1 + T0);
    || T0 = HI(AC1);
    AC1 = (0x1ff << 16);
    || AC0 = AC0 << T1;
    AC1 = AC1 | 0xffff;
    *AR3 = HI(AC0);
    || HI(AC0) = T0;
    AC0 += AC2;
    AC1 &= AC0;
    T0 = HI(AC1);
    AC0 = *AR4 * *(AR1 + T0);
    AC0 = AC0 << T1;
    *(AR3 + 1) = HI(AC0);
    T3 += 1;
loc_2638E:
    AR1 = CDP;
    AR1 += 1;
loc_26393:
    AR2++;
    || CDP = AR1;
loc_26397:
    XAR3 = dbl(SP[0x0]);
    AR1 = SP[0x4];
    AR1 += ST1;
    T0 = AR1 + 0x17;
    *AR3 = T0;
    if (T3 <= 0)  /* next instruction */
    XAR3 = dbl(SP[0x0]);
    if (T3 <= 0) *AR3 = -0x20;
    if (T3 <= 0) goto loc_263C4;
    AR1 = 0;
    FRCT = 0;
    XAR0 = AR5;
    || T1 = 8;
    sub_25D22();
    XAR3 = dbl(SP[0x0]);
    *AR3 = T0;
loc_263C4:
    FRCT = 0;
    AR1 = *AR5;
    || SATD = 0;
    *(AR5 + 0x100) = AR1;
    T0 = T3;
    SP += 8;
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x000263DC sub_263DC | 307B | lifted | callers(1): sub_265EF */
void sub_263DC(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR6);
    PUSH(XAR7);
    SP += -0xe;
    dbl(SP[0x0]) = AC0;
    || AR5 = AR3;
    SP[0x8] = T1;
    || T2 = AR2;
    if (AR5 <= 0) goto loc_26503;
    HI(AC0) = T0;
    || FRCT = 1;
    AC1 = T0 * AC0;
    || T1 = 0;
    T1 = -EXP(AC1);
    if (AC1 != 0) AC1 = MANT(AC1);
    HI(AC0) = T2;
    AC0 = T2 * AC0;
    || T3 = 0;
    T3 = -EXP(AC0);
    if (AC0 != 0) AC0 = MANT(AC0);
    AR2 = T3;
    T3 = HI(AC1);
    AC0 = T3 * AC0;
    || T3 = 0;
    T3 = -EXP(AC0);
    if (AC0 != 0) AC0 = MANT(AC0);
    SP[0x9] = HI(AC0);
    || HI(AC0) = T0;
    AC0 = T2 * AC0;
    || AR3 = -8;
    AR3 += T1;
    || T1 = 0;
    T1 = -EXP(AC0);
    if (AC0 != 0) AC0 = MANT(AC0);
    SP[0xb] = HI(AC0);
    || AC0 = T2;
    dbl(ST0) = XAR1;
    || AC0 = AC0 << 16;
    dbl(SP[0x2]) = AC0;
    || AR3 += AR2;
    AR3 += T3;
    || AC0 = 0;
    AR2 = AR3 + 0x1e;
    SP[0xa] = AR2;
    || AR2 = 0xb;
    dbl(SP[0x4]) = AC0;
    || AR2 += T1;
    SP[0xc] = AR2;
    XAR6 = XAR0;
loc_2644D:
    AC0 = dbl(SP[0x4]);
    || SATD = 0;
    AC1 = (1 << 16);
    AC0 += AC1;
    dbl(SP[0x4]) = AC0;
    || FRCT = 1;
    AC0 -= dbl(SP[0x0]);
    || T3 = 0;
    T3 = -EXP(AC0);
    if (AC0 != 0) AC0 = MANT(AC0);
    AC0 = T2 * AC0;
    || T0 = 0;
    T0 = -EXP(AC0);
    if (AC0 != 0) AC0 = MANT(AC0);
    AR1 = SP[0xa];
    SP[0xd] = AR1;
    AR7 = HI(AC0);
    || AR1 = 0xf;
    XAR2 = SP[0xd];
    HI(AC0) = AR7;
    AC0 = SP[0x8] * AC0;
    || AR1 += T3;
    AR1 += T0;
    T3 = AR1 + 0x10;
    T1 = EXP(AC0);
    AR1 = T3;
    AR1 -= T1;
    || AC0 = AC0 << T1;
    T0 = SP[0x9];
    || AR0 = HI(AC0);
    T1 = SP[0xd];
    || FRCT = 0;
    AR1 -= 4;
    sub_241D2();
    XAR0 = SP[0xd];
    HI(AC0) = T0;
    sub_24059();
    AR1 = SP[0xd];
    || T1 = 0;
    T1 = -EXP(AC0);
    if (AC0 != 0) AC0 = MANT(AC0);
    XAR2 = SP[0xd];
    T1 = SP[0xc];
    || AR1 += T1;
    SP[0xd] = AR1;
    T0 = SP[0xb];
    || AR0 = HI(AC0);
    sub_241D2();
    XAR1 = SP[0xd];
    HI(AC0) = AR7;
    || T1 = T0;
    AR0 = SP[0xd];
    || T0 = T3;
    sub_24152();
    T3 = SP[0xd];
    || T1 = T0;
    T3 -= 0xf;
    || HI(AC0) = T1;
    AR1 = SP[0xd];
    || AC1 = AC0 << T3;
    T3 = 0;
    || HI(AC0) = T2;
    T3 = -EXP(AC0);
    if (AC0 != 0) AC0 = MANT(AC0);
    AC1 -= dbl(SP[0x2]);
    if (AC1 >= 0) AR1 = T3 + 0xf;
    if (AC1 >= 0) T1 = HI(AC0);
    *AR6++ = T1;
    XAR3 = dbl(ST0);
    *AR3++ = AR1;
    || AR5 -= 1;
    dbl(ST0) = XAR3;
    if (AR5 != 0) goto loc_2644D;
loc_26503:
    SP += 0xe;
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x0002650F sub_2650F | 52B | lifted | callers(1): sub_23560 */
void sub_2650F(void)
{
    if (AR2 <= 0) goto loc_2653D;
    AR2 -= 1;
    BRC0 = AR2;
    AC2 = 0;
    || HI(AC0) = T0;
    SATD = 1;
    BLOCK_REPEAT(BRC + 1, loc_26538)  /* loop through loc_26538 */
    || AC3 = AC0 << T1;
    T0 = HI(AC2);
    AC1 = (*(AR1 + 1) << 16);
    || FRCT = 0;
    AC0 = dbl(*AR1++);
    || AC1 = (ulong)AC1 << 0;
    AC1 = T0 * AC1;
    AC1 = AC1 >> 15;
    || FRCT = 1;
    AC1 = AC1 + AC0 * T0;
    AC1 += dbl(*AR0);
loc_26538:
    dbl(*AR0++) = AC1;
    || AC2 += AC3;
loc_2653D:
    SATD = 0;
    FRCT = 0;
    return;
}

/* @@ 0x00026543 sub_26543 | 52B | lifted | callers(1): sub_23560 */
void sub_26543(void)
{
    if (AR2 <= 0) goto loc_26573;
    AR2 -= 1;
    BRC0 = AR2;
    HI(AC0) = T0;
    AC3 = AC0 << T1;
    SATD = 1;
    BLOCK_REPEAT(BRC + 1, loc_2656E)  /* loop through loc_2656E */
    || AC0 = 0;
    AC2 = (*(AR1 + 1) << 16);
    || T1 = HI(AC0);
    AC1 = dbl(*AR1++);
    || FRCT = 1;
    AC1 = AC1 - T1 * AC1;
    AC2 = (ulong)AC2 << 0;
    || FRCT = 0;
    AC2 = T1 * AC2;
    AC2 = AC2 >> 15;
    AC1 -= AC2;
    AC1 += dbl(*AR0);
loc_2656E:
    dbl(*AR0++) = AC1;
    || AC0 += AC3;
loc_26573:
    SATD = 0;
    return;
}

/* @@ 0x00026577 sub_26577 | 51B | lifted | callers(2): sub_23159, sub_231C1 */
void sub_26577(void)
{
    PUSH(T2);
    AC1 = (*AR0 << 16);
    AC0 = dbl(*AR0);
    || T1 = 0xf;
    AC0 -= AC1;
    AC0 = AC0 << 15;
    AC0 = AC1 & (0xff << 16);
    || T2 = HI(AC0);
    T0 = HI(AC0);
    || HI(AC1) = T0;
    AC1 = AC1 >> 11;
    AC1 += dbl(*AR0);
    AC0 = (*(AR1 + T0) << T1);
    || AR1++;
    AC1 = (*(AR1 + T0) << T1);
    || dbl(*AR0) = AC1;
    AC1 -= AC0;
    || FRCT = 1;
    AC0 = AC0 + AC1 * T2;
    T2 = POP();
    return;
}

/* @@ 0x000265AA sub_265AA | 2B | lifted | callers(0):  */
void sub_265AA(void)
{
    || FRCT = 0;
}

/* @@ 0x000265AC sub_265AC | 67B | lifted | callers(1): sub_23159 */
void sub_265AC(void)
{
    AC1 = AC1 >> 6;
    AC1 = AC1 << 10;
    AC1 = abs(AC1);
    T0 = HI(AC1);
    || AC3 = (ulong)AC0 << 16;
    XAR3 = &word_18CB4;
    AR1 = T0 + 1;
    T1 = *(AR3 + T0);
    || AC1 = (ulong)AC1 << 16;
    T0 = AR1 & 0x1ff;
    || HI(AC2) = T1;
    AC2 = AC2 - T1 * AC1;
    AC2 = AC2 + *(AR3 + T0) * AC1;
    AC2 = (1 << 15);
    || T0 = HI(AC2);
    AC2 -= T0;
    AC2 = AC2 << 15;
    T0 = HI(AC2);
    || AC2 = AC0;
    AC0 = T0 * AC3;
    FRCT = 1;
    || AC0 = AC0 >> 15;
    AC0 = AC0 + AC2 * T0;
    || FRCT = 0;
    return;
}

