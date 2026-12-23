/* @@ 0x000265EF sub_265EF | 117B | lifted | callers(1): sub_23560 */
void sub_265EF(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR6);
    PUSH(XAR7);
    SP += -0x30;
    dbl(SP[0x0]) = XAR1;
    XAR5 = AR0;
    AR1 = SP[0x38];
    dbl(SP[0x2]) = XAR2;
    DP = T0;
    PDP = AR1;
    XAR0 = ST0;
    XAR1 = SP[0x1a];
    dbl(SP[0x4]) = XAR3;
    AR2 = SP[0x37];
    T0 = SP[0x36];
    || T3 = T1;
    AR3 = PDP;
    || T1 = AR4;
    sub_263DC();
    AR1 = PDP;
    if (AR1 <= 0) goto loc_26642;
    XAR7 = SP[0x1a];
    XAR6 = ST0;
    T2 = AR1;
loc_2662B:
    AR1 = DP;
    XAR2 = dbl(SP[0x4]);
    T1 = *AR7++;
    XAR0 = AR5;
    T0 = *AR6++;
    || AR3 = T3;
    sub_231C1();
    T2 -= 1;
    if (T2 != 0) goto loc_2662B;
loc_26642:
    T0 = PDP;
    T0 -= 1;
    XAR2 = dbl(SP[0x0]);
    XAR3 = ST0;
    *AR2 = *(AR3 + T0);
    XAR2 = dbl(SP[0x2]);
    XAR3 = SP[0x1a];
    *AR2 = *(AR3 + T0);
    SP += 0x30;
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x00026664 sub_26664 | 43B | lifted | callers(1): sub_16D9E */
void sub_26664(void)
{
    *AR0 = *AR1;
    AR2 = *(AR1 + 1);
    *(AR0 + 1) = AR2;
    AR2 = *(AR1 + 3);
    *(AR0 + 3) = AR2;
    AR2 = *(AR1 + 5);
    *(AR0 + 5) = AR2;
    AR2 = *(AR1 + 8);
    *(AR0 + 8) = AR2;
    AR2 = *(AR1 + 2);
    *(AR0 + 2) = AR2;
    AR2 = *(AR1 + 4);
    *(AR0 + 4) = AR2;
    AR2 = *(AR1 + 6);
    || T0 = 0;
    *(AR0 + 6) = AR2;
    AR1 = *(AR1 + 7);
    *(AR0 + 7) = AR1;
    return;
}

/* @@ 0x0002668F sub_2668F | 215B | lifted | callers(1): sub_26766 */
void sub_2668F(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR6);
    XAR5 = AR1;
    || PUSH(XAR7);
    SP += -6;
    XAR6 = AR2;
    SP[0x0] = T0;
    XAR7 = AR0;
    XAR1 = AR6;
    T1 = SP[0x0];
    XAR0 = AR5;
    T0 = 0x18;
    sub_28F54();
    AC0 = dbl(*AR5);
    AC0 = AC0 >> 1;
    sub_2A509();
    dbl(SP[0x2]) = AC0;
    AC0 = dbl(SP[0x2]);
    T0 = 0x17;
    sub_2B624();
    AC0 = dbl(SP[0x2]);
    || AR1 = T0 & 1;
    AR2 = 2;
    || AC1 = AC0 << 1;
    AR1 = SP[0x0];
    || AC0 = AR1;
    TC1 = (AR1 < AR2);
    || AC0 |= AC1;
    dbl(SP[0x2]) = AC0;
    || T3 = 0;
    if (TC1) goto loc_26755;
    AC1 = dbl(*AR5);
    AC0 = dbl(SP[0x2]);
    TC1 = (AC0 == AC1);
    if (TC1) goto loc_26755;
    AC0 = dbl(SP[0x2]);
    XAR0 = AR6;
    T0 = 0x18;
    || T1 = AR1;
    sub_28FC3();
    T3 = T0;
    || T2 = 7;
    AR5 += 2;
loc_2670B:
    AC0 = dbl(*AR5++);
    AC0 = AC0 >> 1;
    sub_2A509();
    dbl(SP[0x4]) = AC0;
    AC0 = dbl(SP[0x4]);
    T0 = 0x17;
    sub_2B624();
    AC0 = dbl(SP[0x4]);
    || AR1 = T0 & 1;
    AC1 = AC0 << 1;
    AC0 = AR1;
    AC0 |= AC1;
    dbl(SP[0x4]) = AC0;
    T1 = SP[0x0];
    AC0 = dbl(SP[0x4]);
    XAR0 = AR6;
    T0 = 0x18;
    sub_28FC3();
    TC1 = (T0 >= T3);
    if (TC1) goto loc_26750;
    AC0 = dbl(SP[0x4]);
    dbl(SP[0x2]) = AC0;
    || T3 = T0;
loc_26750:
    T2 -= 1;
    if (T2 != 0) goto loc_2670B;
loc_26755:
    *AR7 = T3;
    AC0 = dbl(SP[0x2]);
    SP += 6;
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x00026766 sub_26766 | 201B | lifted | callers(1): sub_26916 */
void sub_26766(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR6);
    PUSH(XAR7);
    SP += -0x20;
    dbl(AR4) = XAR3;
    dbl(SP) = XAR0;
    XAR3 = dbl(SP);
    dbl(AR6) = XAR1;
    XAR3 = dbl(*AR3);
    dbl(SP[0x1a]) = XAR3;
    XAR3 = dbl(AR6);
    XAR7 = dbl(AR4);
    XAR5 = AR2;
    || T3 = 0;
    dbl(AR2) = XAR4;
    || T2 = T0;
    XAR6 = dbl(*AR3);
loc_26795:
    XAR0 = SP[0x0];
    XAR1 = SP[0x2];
    XAR2 = AR6;
    || T0 = T2;
    sub_2668F();
    AR1 = SP[0x0];
    AR1 += *AR5;
    dbl(REA0L) = AC0;
    *AR5 = AR1;
    if (T3 != 0) goto loc_267B6;
    XAR3 = dbl(AR2);
    AR1 = SP[0x0];
    *(AR3 + 6) = AR1;
loc_267B6:
    AC0 = dbl(SP[0x2]);
    AC1 = dbl(REA0L);
    T0 = 0x18;
    || AC0 ^= AC1;
    sub_2B624();
    *AR7++ = T0;
    AC0 = dbl(REA0L);
    AC0 = AC0 >> 12;
    AC0 = AC0 & 0xfff;
    XPC = AC0;
    if (T3 != 0) goto loc_267EF;
    XAR0 = AR6;
    T1 = XPC;
    || AC0 = 1;
    T0 = 0x18;
    AR0 += 0x18;
    || AC0 = AC0 << T2;
    AR1 = AC0 - 1;
    sub_2B566();
loc_267EF:
    XAR0 = dbl(SP[0x1a]);
    T0 = XPC;
    || T1 = 0xc;
    sub_2A734();
    AR1 = 2;
    T3 += 1;
    TC1 = (T3 < AR1);
    AR6 += 0x18;  /* hidden in IDA */
    || dbl(SP[0x1a]) = XAR0;
    if (TC1) goto loc_26795;
    XAR3 = dbl(AR4);
    AR1 = *(AR3 + 1);
    XAR3 = dbl(AR2);
    *(AR3 + 7) = AR1;
    XAR3 = dbl(SP);
    XAR2 = dbl(SP[0x1a]);
    dbl(*AR3) = XAR2;
    XAR3 = dbl(AR6);
    dbl(*AR3) = XAR6;
    SP += 0x20;
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x0002682F sub_2682F | 231B | lifted | callers(1): sub_26916 */
void sub_2682F(void)
{
    PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR7);
    XAR7 = AR1;
    XAR5 = AR0;
    || BRC0 = 0x11;
    XAR3 = AR7;
    || T2 = T1;
    *(AR5 + 2) = T0;
    || AR1 = 0;
    *(AR5 + 8) = 0;
    *(AR5 + 3) = 0;
    || BLOCK_REPEAT(BRC + 1, loc_26854)  /* loop through loc_26854 */
    AR1 += *AR3++;
loc_26854:
    *(AR5 + 3) = AR1;
    T0 = 0x30;
    || HI(AC0) = AR1;
    sub_24538();
    AC0 = (-0x5c28 << 16);
    || T1 = AC0;
    AC0 = (ulong)AC0 << 0;
    AC1 = (-0x290 << 16);
    || AC0 = T1 * AC0;
    AC1 = (ulong)AC1 << 0;
    AC0 = AC0 >> 6;
    || AR1 = 2;
    AC0 = AC0 + *AR5 * AC1;
    || TC1 = (T2 >= AR1);
    AR2 = HI(AC0);
    *AR5 = AR2;
    if (TC1) goto loc_268B4;
    AR1 = *AR7;
    || AR3 = 4;
    TC1 = (AR1 >= AR3);
    if (TC1) goto loc_2689E;
    AR3 = 2;
    TC1 = (AR1 < AR3);
    if (TC1) goto loc_268A4;
    AR1 = *(AR5 + 5);
    AR3 = *(AR5 + 3);
    TC1 = (AR3 < AR1);
    if (TC1) goto loc_268A4;
loc_2689E:
    *(AR5 + 8) |= 1;
loc_268A4:
    AC0 = (*(AR5 + 5) << 16);
    AC0 = 0x148 * AC0;
    AC1 = AC0 << 15;
    AC0 = (0x3d7 << 16);
    goto loc_268FB;
loc_268B4:
    AR1 = *AR7;
    || AR3 = 2;
    TC1 = (AR1 < AR3);
    if (TC1) goto loc_268EC;
    AC0 = 1;
    AR1 = *(AR5 + 4);
    || AC0 = AC0 << T2;
    T1 = AC0 - 1;
    HI(AC0) = AR1;
    AC0 = T1 * AC0;
    AC1 = AC0 << 16;
    AC0 = T1 * AC1;
    AR4 = *(AR5 + 2);
    || AR3 = AC0;
    TC1 = (AR4 < AR3);
    if (TC1) goto loc_268EE;
    AR3 = *(AR5 + 5);
    AR4 = *(AR5 + 3);
    TC1 = (AR4 < AR3);
    if (!TC1)  /* next instruction */
    *(AR5 + 8) |= 1;
    goto loc_268EE;
loc_268EC:
    AR1 = *(AR5 + 4);
loc_268EE:
    HI(AC0) = AR1;
    AC0 = 0x148 * AC0;
    AC1 = AC0 << 15;
    AC0 = (0x666 << 16);
loc_268FB:
    AC0 += AC1;
    AR1 = HI(AC0);
    TC1 = (AR1 >= AR2);
    AR1 = AR1 >> 1;
    *(AR5 + 1) = AR1;
    if (!TC1)  /* next instruction */
    *(AR5 + 8) |= 3;
    XAR7 = POP();
    XAR5 = POP();
    T2 = POP();
    return;
}

/* @@ 0x00026916 sub_26916 | 163B | lifted | callers(1): sub_269B9 */
void sub_26916(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR7);
    T1 = 0x12;
    XAR5 = AR0;
    SP += -0x17;
    XAR7 = AR2;
    XAR0 = SP[0x5];
    dbl(SP[0x2]) = XAR1;
    SP[0x4] = 0;
    || T2 = T0;
    dbl(SP[0x0]) = XAR5;
    || T0 = 0;
    *(AR7 + 6) = 0;
    *(AR7 + 7) = 0;
    sub_2B5C0();
    XAR3 = SP[0x5];
    XAR2 = SP[0x4];
    XAR0 = SP[0x0];
    XAR1 = SP[0x2];
    XAR4 = AR7;
    || T0 = T2;
    sub_26766();
    XAR3 = dbl(SP[0x0]);
    AC1 = XAR5;
    AC0 = XAR3;
    AR1 = 0x30;
    || AC0 -= AC1;
    AR3 = AC0;
    TC1 = (AR3 >= AR1);
    if (TC1) goto loc_269A2;
    AR1 -= AR3;
    T3 = T2 - 1;
    if (AR1 <= 0) goto loc_26990;
    XAR3 = dbl(SP[0x0]);
    AC0 = XAR3;
    AR4 = 0x2f;
    || AC0 -= AC1;
    AR4 -= AC0;
    BRC0 = AR4;
    XAR2 = dbl(SP[0x2]);
    BLOCK_REPEAT(BRC + 1, loc_2698E)  /* loop through loc_2698E */
    || T1 = -T3;
    AC0 = *AR2++;
    AC0 = AC0 << T1;
loc_2698E:
    *AR3++ = AC0;
loc_26990:
    XAR3 = dbl(SP[0x0]);
    AR3 += AR1;  /* hidden in IDA */
    || dbl(SP[0x0]) = XAR3;
    XAR3 = dbl(SP[0x2]);
    AR3 += AR1;  /* hidden in IDA */
    || dbl(SP[0x2]) = XAR3;
loc_269A2:
    T0 = SP[0x4];
    XAR1 = SP[0x5];
    XAR0 = AR7;
    || T1 = T2;
    sub_2682F();
    SP += 0x17;
    XAR7 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x000269B9 sub_269B9 | 93B | lifted | callers(1): sub_16DBA */
void sub_269B9(void)
{
    PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR7);
    PUSH(XAR6);
    SP += -0xc1;
    XAR5 = AR2;
    XAR7 = AR0;
    || AR2 = T1 & 0xc;
    XAR6 = SP[0x0];
    || T2 = T0;
    if (AR2 != 0) goto loc_269F8;
    XAR0 = SP[0x0];
    || T1 = 0xc;
    T0 = 0x48;
    sub_2B4D3();
    XAR1 = SP[0x0];
    XAR2 = AR5;
    XAR0 = AR7;
    || T0 = T2;
    sub_26916();
    T0 = *(AR5 + 8);
    goto loc_26A07;
loc_269F8:
    T0 = 4;
    *(AR5 + 3) = 0;
    *(AR5 + 2) = 0;
    *(AR5 + 1) = 0;
    *(AR5 + 8) = T0;
loc_26A07:
    SP += 0xc1;
    XAR6 = POP();
    XAR7 = POP();
    XAR5 = POP();
    T2 = POP();
    return;
}

/* @@ 0x00026A16 sub_26A16 | 27B | lifted | callers(1): sub_16D94 */
void sub_26A16(void)
{
    *AR0 = 0;
    *(AR0 + 1) = 0;
    *(AR0 + 2) = 0;
    *(AR0 + 3) = 0;
    T0 = 0;
    *(AR0 + 8) = 0;
    *(AR0 + 5) = 8;
    *(AR0 + 4) = 0xa;
    return;
}

/* @@ 0x00026A31 sub_26A31 | 241B | lifted | callers(1): sub_26BD1 */
void sub_26A31(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR6);
    XAR5 = AR1;
    || PUSH(XAR7);
    SP += -2;
    XAR6 = AR4;
    dbl(SP[0x0]) = XAR0;
    if (T0 <= 0) goto loc_26A6F;
    AR4 = T0 - 1;
    BRC0 = AR4;
    BLOCK_REPEAT(BRC + 1, loc_26A6D)  /* loop through loc_26A6D */
    AC0 = *AR2++;
    AC1 = *AR3++ - AC0;
    || AC0 = 0;
    AC0 = AC0 | 0x8000;
    TC1 = (AC1 >= AC0);
    if (!TC1) AC0 = -0x7fff;
    if (!TC1) AC0 = max(AC1, AC0);
    if (TC1) AC0 = 0x7fff;
loc_26A6D:
    *AR1++ = AC0;
loc_26A6F:
    XAR7 = dbl(SP[0x0]);
    T2 = 4;
loc_26A74:
    T3 = *AR6++;
    || T1 = 6;
    XAR0 = AR5;
    || T0 = T3;
    sub_2AA2C();
    AR1 = *(AR5 + 1);
    *AR7 = *AR5;
    XAR0 = AR5;
    || T0 = 0;
    T1 = T3 - 6;
    AR0 += 0x6;  /* hidden in IDA */
    || *(AR7 + 1) = AR1;
    sub_2B5C0();
    T2 -= 1;
    AR7 += 2;
    || AR5 += T3;
    if (T2 != 0) goto loc_26A74;
    XAR3 = dbl(SP[0x0]);
    BRC0 = 3;
    BLOCK_REPEAT(BRC + 1, loc_26B06)  /* loop through loc_26B06 */
    AC0 = (-0x4afc << 16);
    AR1 = *AR3;
    AC1 = (ulong)AC0 << 0;
    T1 = *(AR3 + 1);
    || HI(AC0) = AR1;
    AC0 = AC0 >> 1;
    AC0 = AC0 + AC1 * T1;
    AC0 = 0;
    || AC1 = AC0 >> 15;
    AC0 = AC0 | 0x8000;
    TC1 = (AC1 >= AC0);
    if (!TC1) AC0 = -0x7fff;
    if (!TC1) AC0 = max(AC1, AC0);
    if (TC1) AC0 = 0x7fff;
    *AR3 = AC0;
    AC0 = (-0x4afc << 16);
    AC1 = (ulong)AC0 << 0;
    HI(AC0) = AR1;
    AC0 = AC0 >> 1;
    AC0 = AC0 - T1 * AC1;
    AC0 = 0;
    || AC1 = AC0 >> 15;
    AC0 = AC0 | 0x8000;
    TC1 = (AC1 >= AC0);
    if (!TC1) AC0 = -0x7fff;
    if (!TC1) AC0 = max(AC1, AC0);
    if (TC1) AC0 = 0x7fff;
loc_26B06:
    *(AR3 + 1) = AC0;
    || AR3 += 0x2;  /* hidden in IDA */
    XAR0 = dbl(SP[0x0]);
    T1 = 8;
    T0 = 8;
    sub_2AA2C();
    SP += 2;
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x00026B22 sub_26B22 | 175B | lifted | callers(1): sub_26BD1 */
void sub_26B22(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR6);
    PUSH(XAR7);
    XAR5 = AR0;
    SP += -6;
    XAR7 = AR1;
    XAR6 = &word_19744;
    dbl(SP[0x2]) = XAR2;
    || AR1 = 0;
    SP[0x4] = AR1;
loc_26B3F:
    T3 = *AR7++;
    T0 = T3 - 2;
    T2 = *AR6++;
    if (T0 <= 0) goto loc_26B8D;
    AC0 = (SP[0x4] << 2);
    AR1 = AC0;
    XAR4 = &word_16FC0;
    AR2 = 4;
    AR4 += AR1;  /* hidden in IDA */
    || AR1 = SP[0x4];
    XAR0 = AR5;
    || AR3 = 4;
    AC0 = AR1;
    || TC1 = (AR2 >= T0);
    XAR2 = dbl(SP[0x2]);
    AR0 += 2;
    || AC1 = AC0 << 6;
    if (!TC1) T0 = 4;
    AC0 = (0 << 16);
    AC0 = AC0 | 0xbffa;
    || T1 = T2;
    dbl(SP[0x0]) = XAR2;
    || AC0 += AC1;
    XAR1 = AC0;
    || AR2 = 4;
    sub_28756();
    goto loc_26BB3;
loc_26B8D:
    AR1 = 0x10;
    TC1 = (AR1 >= T2);
    if (TC1) goto loc_26BA8;
    XAR0 = dbl(SP[0x2]);
    T1 = 0;
    T0 = 0x10;
    sub_2B60B();
    T2 -= 0x10;
loc_26BA8:
    XAR0 = dbl(SP[0x2]);
    T0 = T2;
    || T1 = 0;
    sub_2B60B();
loc_26BB3:
    SP[0x4] += 1;
    AR1 = SP[0x4];
    || AR2 = 4;
    TC1 = (AR1 < AR2);
    AR5 += T3;
    if (TC1) goto loc_26B3F;
    SP += 6;
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x00026BD1 sub_26BD1 | 282B | lifted | callers(1): sub_26CEB */
void sub_26BD1(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR6);
    XAR6 = AR1;
    || PUSH(XAR7);
    SP += -0x16;
    AR1 = XPC;
    AR2 = AR1;
    XAR7 = AR3;
    AR1 = PMST;
    T3 = T1;
    XAR3 = dbl(T0);
    AR3 = AR1;
    XAR5 = AR2;
    SP[0xf] = T0;
    T1 = *(AR0 + 1);
    XAR1 = AR0;
    T3 = REA0L;
    AR1 += 0xa;  /* hidden in IDA */
    || dbl(AR0) = XAR3;
    XAR0 = AR6;
    || AR2 = AR4;
    sub_277D8();
    if (T3 == 0) T2 = 0;
    if (T3 == 0) goto loc_26C34;
    T0 = AR3;
    AC0 = (*(AR5 + T0) << 16);
    T0 = AR2;
    AC0 = (*(AR5 + T0) << 16);
    || AC1 = AC0 >> 1;
    T0 = AR3;
    AC0 = AC0 >> 1;
    AC1 = (*(AR6 + T0) << 16);
    || AC0 += AC1;
    T0 = AR2;
    AC1 = AC1 >> 1;
    AC1 = (*(AR6 + T0) << 16);
    || AC0 -= AC1;
    AC1 = AC1 >> 1;
    AC0 -= AC1;
    T2 = HI(AC0);
loc_26C34:
    XAR0 = SP[0xa];
    T0 = SP[0xf];
    sub_277BF();
    XAR4 = SP[0xa];
    T0 = SP[0xf];
    XAR0 = SP[0x2];
    XAR3 = AR5;
    XAR2 = AR6;
    XAR1 = AR5;
    sub_26A31();
    XAR3 = &word_16FB0;
    SP[0x2] = 0;
    dbl(AR4) = XAR3;
    dbl(SP[0x0]) = XAR7;
    XAR4 = dbl(AR4);
    XAR6 = &word_1973E;
    XAR0 = SP[0x3];
    || AR2 = 9;
    T1 = *(AR6 + 1);
    || T0 = 3;
    XAR1 = &word_16FF4;
    AR4++;
    || AR3 = 3;
    sub_28756();
    dbl(SP[0x0]) = XAR7;
    XAR4 = dbl(AR4);
    AR3 = 4;
    AR2 = 7;
    XAR0 = ST0;
    || T0 = 4;
    XAR1 = &word_17BF4;
    T1 = *(AR6 + 2);
    || AR4 += 4;
    sub_28756();
    XAR1 = SP[0xa];
    XAR0 = AR5;
    XAR2 = AR7;
    sub_26B22();
    T0 = SP[0xf];
    T1 = T3;
    XAR1 = SP[0x2];
    XAR3 = SP[0xa];
    XAR2 = AR5;
    XAR0 = AR5;
    sub_27841();
    XAR3 = dbl(AR0);
    dbl(*AR3) = AC0;
    if (T3 == 0) goto loc_26CDD;
    T0 = AR3;
    AC0 = (*(AR5 + T0) << 16);
    T0 = AR2;
    AC1 = AC0 >> 1;
    HI(AC0) = T2;
    AC1 = (*(AR5 + T0) << 16);
    || AC0 -= AC1;
    AC1 = AC1 >> 1;
    AC0 -= AC1;
    T2 = HI(AC0);
loc_26CDD:
    SP += 0x16;
    T0 = T2;
    || XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x00026CEB sub_26CEB | 197B | lifted | callers(1): sub_22A1D */
void sub_26CEB(void)
{
    PUSH(T2);
    PUSH(XAR5);
    XAR5 = AR4;
    || AR4 = AR3;
    PUSH(XAR6);
    PUSH(XAR7);
    XAR3 = AR5;
    SP += -0x47;
    XAR5 = AR1;
    || T2 = T0;
    XAR7 = AR2;
    if (T2 == 0) goto loc_26D1A;
    XAR2 = dbl(*AR3);
    AC1 = word_1973E;
    AC0 = XAR2;
    AC0 += AC1;
    dbl(*AR3) = AC0;
    dbl(SP[0x42]) = XAR2;
loc_26D1A:
    SP[0x0] = T2;
    XAR2 = ST0;
    XAR6 = AR5;
    SP[0x1] = T1;
    T0 = *(AR5 + 2);
    SP[0x2] = AR4;
    dbl(SP[0x4]) = XAR2;
    XAR1 = SP[0x9];
    T1 = *(AR7 + 1);
    || AR6 += 8;
    AR4 = 0x6666;
    XAR2 = AR6;
    sub_26BD1();
    SP[0x8] = T0;
    if (T2 == 0) goto loc_26D98;
    T0 = *(AR5 + 2);
    XAR0 = SP[0x8];
    XAR1 = SP[0x42];
    T1 = word_1973E;
    sub_2AE60();
    AR1 = SP[0x8];
    *(AR7 + 1) = AR1;
    AC0 = dbl(ST0);
    T0 = *(AR5 + 2);
    sub_24538();
    dbl(SP[0x44]) = AC0;
    T0 = *(AR5 + 2);
    AC0 = dbl(ST0);
    || FRCT = 1;
    AC0 = AC0 + SP[0x8] * T0;
    dbl(ST0) = AC0;
    || FRCT = 0;
    sub_24538();
    AR1 = *(AR5 + 2);
    AC0 -= SP[0x45];
    SP[0x8] = AC0;
    if (AR1 <= 0) goto loc_26D98;
    AC0 = (SP[0x8] << 16);
    || AR1 = 0;
    XAR3 = AR6;
loc_26D88:
    AC1 = (*AR3 << 16);
    AC1 += AC0;
    *AR3++ = HI(AC1);
    AR2 = *(AR5 + 2);
    || AR1 += 1;
    TC1 = (AR1 < AR2);
    if (TC1) goto loc_26D88;
loc_26D98:
    T0 = *(AR5 + 2);
    XAR1 = SP[0x9];
    XAR0 = AR6;
    sub_277FA();
    SP += 0x47;
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T2 = POP();
    return;
}

/* @@ 0x00026DB0 sub_26DB0 | 31B | lifted | callers(1): sub_28FF2 */
void sub_26DB0(void)
{
    AR2 = T0;
    AC1 = 0;
    if (AR2 <= 0) goto loc_26DCA;
    AR2 -= 1;
    BRC0 = AR2;
    BLOCK_REPEAT(BRC + 1, loc_26DC6)  /* loop through loc_26DC6 */
    || T0 = 0;
    AR2 = *AR1++;
    || AC0 = (*AR0++ << 16);
    TC1 = (AR2 == T0);
loc_26DC6:
    if (TC1) AC1 = max(AC0, AC1);
loc_26DCA:
    T0 = -EXP(AC1);
    AC1 = MANT(AC1);
    return;
}

/* @@ 0x00026DCF sub_26DCF | 129B | lifted | callers(1): sub_26FE2 */
void sub_26DCF(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR6);
    PUSH(XAR7);
    SP += -2;
    AR6 = T0;
    HI(AC1) = AR6;
    || T3 = T1;
    T2 = -EXP(AC1);
    AC1 = MANT(AC1);
    XAR5 = AR1;
    || HI(AC0) = T3;
    XAR1 = SP[0x0];
    T0 = -EXP(AC0);
    AC0 = MANT(AC0);
    XAR7 = AR0;
    || T1 = HI(AC1);
    AR0 = T2;
    sub_24152();
    T1 = SP[0x0];
    T1 -= 0xf;
    HI(AC0) = T0;
    AC3 = AC0 << T1;
    || AR1 = 2;
    TC1 = (AR6 < AR1);
    *AR7 = *AR5;
    || AC2 = AC3 | 0;
    if (TC1) goto loc_26E3A;
    AR1 = AR6 - 2;
    BRC0 = AR1;
    XAR3 = AR7;
    || FRCT = 1;
    XAR2 = (AR5 + 1);
    T0 = HI(AC2);
    || AC0 = (ulong)AC2 << 16;
    AR3++;
    || BLOCK_REPEAT(BRC + 1, loc_26E35)  /* loop through loc_26E35 */
    AC0 = (ulong)AC0 >> 1;
    AC1 = (*(AR5 + T0) << 16);
    || AC2 += AC3;
    AC1 = AC1 + *(AR2 + T0) * AC0;
    AC1 = AC1 - *(AR5 + T0) * AC0;
    || T0 = HI(AC2);
loc_26E35:
    *AR3++ = HI(AC1);
    || AC0 = (ulong)AC2 << 16;
loc_26E3A:
    T0 = T3;
    AR7 += AR6;
    *AR7 = *(AR5 + T0);
    || FRCT = 0;
    SP += 2;
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x00026E50 sub_26E50 | 164B | lifted | callers(1): sub_28FF2 */
void sub_26E50(void)
{
    PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR7);
    T2 = T0;
    SP += -3;
    XAR7 = AR0;
    XAR5 = AR1;
    || AC0 = T2;
    XAR0 = SP[0x1];
    || AC0 = AC0 << 1;
    XAR1 = AR2;
    || T0 = AC0;
    sub_2A6B1();
    HI(AC0) = T2;
    || T0 = HI(AC0);
    T1 = -EXP(AC0);
    if (AC0 != 0) AC0 = MANT(AC0);
    AR1 = 0xf;
    AC1 = AC0 | 0;
    || AR1 += T1;
    SP[0x0] = AR1;
    || AR1 = HI(AC1);
    TC1 = (AR1 < T0);
    if (!TC1) AC0 = AC1 >> 1;
    if (!TC1) SP[0x0] += 1;
    AC2 = T0;
    AC1 = AC0;
    AC1 ^= AC2;
    AC2 = abs(AC2);
    AC0 = abs(AC0);
    || FRCT = 1;
    SP[0x2] = AC2;
    || TC1 = (AC0 < AC2);
    AC0 = AC0 >> 1;
    REPEAT_WHILE(0xf + 1, !TC1)  /* next instruction */
    AC0 = SUBC(AC0, SP[0x2]);  /* divide step */
    if (TC1) AC0 = 0;
    if (AC1 < 0) AC0 = -AC0;
    AR1 = AC0;
    AR1 = SP[0x1];
    || HI(AC0) = AR1;
    AR1 = SP[0x0] - AR1;
    T1 = 0;
    XAR3 = &word_18C9C;
    T1 = -EXP(AC0);
    if (AC0 != 0) AC0 = MANT(AC0);
    AC1 = rnd(*AR3++ * AC0);
    AC1 += (*AR3++ << 16);
    || AR1 += T1;
    AC1 = (*AR3++ << 16);
    || T1 = HI(AC1);
    TC1 = (AR1 >> SP[0]) & 1;
    AC0 = rnd(AC1 + AC0 * T1);
    || AR1 += 1;
    if (TC1) AC0 = rnd(*AR3 * AC0);
    AR1 = AR1 >> 1;
    *AR7 = HI(AC0);
    || FRCT = 0;
    *AR5 = AR1;
    SP += 3;
    XAR7 = POP();
    XAR5 = POP();
    T2 = POP();
    return;
}

/* @@ 0x00026EF4 sub_26EF4 | 117B | lifted | callers(1): sub_26FE2 */
void sub_26EF4(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    if (T0 <= 0) goto loc_26F11;
    T2 = T0 - 1;
    BRC0 = T2;
    XAR4 = AR2;
    XAR5 = AR3;
    BLOCK_REPEAT(BRC + 1, loc_26F0F)  /* loop through loc_26F0F */
    || FRCT = 1;
    AC0 = *AR4++ * *AR5++;
loc_26F0F:
    *AR0++ = HI(AC0);
loc_26F11:
    T2 = 0x53;
    T2 -= T0;
    if (T2 < 0) goto loc_26F28;
    CSR = T2;
    XAR4 = AR2;
    XAR5 = AR4;
    POSTADD(AR5, T0;
    || REPEAT(CSR + 1)  /* next instruction */
    *AR4++ = *AR5++;
loc_26F28:
    AC0 = *AR1;
    T3 = T0 - 1;
    if (T0 <= 0) goto loc_26F45;
    BRC0 = T3;
    FRCT = 0;
    AC1 = 0x3619;
    BLOCK_REPEAT(BRC + 1, loc_26F41)  /* loop through loc_26F41 */
    || T2 = AC0;
    AC0 = AC1 + T2 * 0xad;
loc_26F41:
    *AR4++ = AC0;
    || T2 = AC0;
loc_26F45:
    *AR1 = AC0;
    if (T0 <= 0) goto loc_26F57;
    BRC0 = T3;
    POSTADD(AR3, T0;
    BLOCK_REPEAT(BRC + 1, loc_26F55)  /* loop through loc_26F55 */
    || FRCT = 1;
    AC0 = *AR2++ * *AR3--;
loc_26F55:
    *AR0++ = HI(AC0);
loc_26F57:
    T0 = (ulong)T0 << 1;
    FRCT = 0;
    T0 = 0;
    || T1 -= T0;
    sub_2B5C0();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x00026F69 sub_26F69 | 121B | lifted | callers(1): sub_26FE2 */
void sub_26F69(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR6);
    PUSH(XAR7);
    XAR5 = AR2;
    XAR7 = AR3;
    || T3 = T1;
    if (T3 <= 0) goto loc_26FB2;
    AR6 = T0;
    AR6 = T3 - 1;
    T2 = T0 - 2;
    XAR3 = AR4;
    || BRC0 = AR6;
    AR6 = *AR7;
    T1 = AR6 - 2;
    ST1_55 |= 0x240;
    XAR6 = AR1;
    AR3 += T3;
    || BLOCK_REPEAT(BRC + 1, loc_26FAF)  /* loop through loc_26FAF */
    AC0 = *AR6++ * *AR4++;
    AC1 = AC0 << T2;
    AC0 = *AR2++ * *AR3--;
    AC0 = AC0 << T1;
    AC1 += AC0;
    AC0 = AC1 + dbl(*AR0);
loc_26FAF:
    dbl(*AR0++) = AC0;
loc_26FB2:
    AR1 += T3;
    || SATD = 0;
    if (T3 <= 0) goto loc_26FC4;
    AR2 = T3 - 1;
    CSR = AR2;
    REPEAT(CSR + 1)  /* next instruction */
    *AR5++ = *AR1++;
loc_26FC4:
    T1 = 0x53;
    AR3 = 0;
    || T1 -= T3;
    if (T1 < 0) goto loc_26FD4;
    CSR = T1;
    REPEAT(CSR + 1)  /* next instruction */
    *AR5++ = AR3;
loc_26FD4:
    *AR7 = T0;
    || FRCT = 0;
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x00026FE2 sub_26FE2 | 256B | lifted | callers(1): sub_253D6 */
void sub_26FE2(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR7);
    PUSH(XAR6);
    SP += -0x15c;
    XAR6 = XSP;
    XAR5 = AR1;
    AR1 = 0x80;
    T2 = 8;
    || T3 = T0;
    TC1 = (AR1 >= T3);
    dbl(*(AR6 + 0x100)) = XAR0;
    dbl(*(AR6 + 0x102)) = XAR2;
    *(AR6 + 0x159) = T1;
    if (TC1) goto loc_2701D;
loc_2700F:
    AC0 = 1;
    AC0 = AC0 << T2;
    AR1 = AC0;
    TC1 = (AR1 < T3);
    T2 += 1;
    if (TC1) goto loc_2700F;
loc_2701D:
    XAR0 = (AR6 + 0x104);
    XAR1 = &word_1949E;
    T1 = 0x50;
    sub_26DCF();
    XAR3 = dbl(*(AR6 + 0x102));
    XAR7 = SP[0x0];
    TC1 = (*(AR3 + 0) == 3);
    if (TC1) goto loc_2709E;
    AC0 = 1;
    XAR3 = (AR6 + 0x104);
    XAR2 = (AR5 + 1);
    XAR0 = AR7;
    || T0 = T3;
    XAR1 = AR5;
    || AC0 = AC0 << T2;
    *(AR6 + 0x15a) = AC0;
    T1 = AC0;
    sub_26EF4();
    T1 = T2;
    XAR0 = AR7;
    || T0 = 0;
    AR1 = 0;
    sub_25D49();
    *(AR6 + 0x15b) = T0;
    XAR1 = (AR6 + 0x15b);
    T1 = *(AR6 + 0x159);
    XAR0 = AR7;
    || AR3 = T3;
    XAR2 = dbl(*(AR6 + 0x102));
    T0 = *(AR6 + 0x15a);
    sub_28FF2();
    T0 = *(AR6 + 0x15b);
    XAR0 = AR7;
    || T1 = T2;
    AR1 = 0;
    sub_25D22();
    *(AR6 + 0x15b) = T0;
    goto loc_270B3;
loc_2709E:
    XAR0 = (AR5 + 1);
    || T0 = 0;
    REPEAT(0x53 + 1)  /* next instruction */
    *AR0++ = T0;
    XAR0 = AR7;
    REPEAT(0xff + 1)  /* next instruction */
    *AR0++ = T0;
    *(AR6 + 0x15b) = 0;
loc_270B3:
    XAR4 = (AR6 + 0x104);
    XAR3 = (AR5 + 0xa9);
    XAR2 = (AR5 + 0x55);
    T0 = *(AR6 + 0x15b);
    XAR0 = dbl(*(AR6 + 0x100));
    XAR1 = AR7;
    || T1 = T3;
    sub_26F69();
    SP += 0x15c;
    XAR6 = POP();
    XAR7 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x000270E2 sub_270E2 | 102B | lifted | callers(1): sub_27260 */
void sub_270E2(void)
{
    T3 = T1;
    || PUSH(T3); PUSH(T2);
    T3 += AR4;
    T3 += 2;
    AC0 = 1;
    AC0 = AC0 << T3;
    AC0 &= T0;
    T2 = AC0;
    if (T2 == 0) XAR3 = AR1;
    T2 = AR4;
    T2 -= T1;
    T2 += 2;
    AC0 = 1;
    AC0 = AC0 << T2;
    AC0 &= T0;
    AR4 = AC0;
    BRC0 = 7;
    SP += -1;
    if (AR4 == 0) XAR2 = AR1;
    BLOCK_REPEAT(BRC + 1, loc_27140)  /* loop through loc_27140 */
    T1 = *AR2;
    || AR4 = *AR3;  /* hidden in IDA */
    TC1 = (AR4 >= T1);
    if (TC1) goto loc_27123;
    T2 = *AR1;
    TC1 = (T1 < T2);
    if (TC1) goto loc_27137;
loc_27123:
    TC1 = (AR4 < T1);
    if (TC1) goto loc_27133;
    T1 = *AR1;
    TC1 = (AR4 >= T1);
    if (!TC1) AC0 = (*AR3 << 16);
    if (!TC1) goto loc_27139;
loc_27133:
    AC0 = (*AR1 << 16);
    goto loc_27139;
loc_27137:
    AC0 = (*AR2 << 16);
loc_27139:
    AR1++;
    dbl(*AR0++) = AC0;
    AR3++;
loc_27140:
    AR2++;
    SP += 1;
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x00027148 sub_27148 | 128B | lifted | callers(1): sub_27260 */
void sub_27148(void)
{
    T1 += AR3;
    T1 += 2;
    AC0 = 1;
    || PUSH(T3); PUSH(T2);
    AC0 = AC0 << T1;
    || T3 = 0;
    AC0 &= T0;
    || PUSH(XAR5);
    T2 = AC0;
loc_2715A:
    if (T2 == 0) goto loc_271AF;
    T1 = AR3 + 2;
    AC0 = 1;
    AC0 = AC0 << T1;
    AC0 &= T0;
    AR4 = AC0;
    if (AR4 == 0) goto loc_271AF;
    XAR4 = AR2;
    AR5 = 0x1127;
    AR4 += T3;
    T1 = *AR4;
    TC1 = (T1 < AR5);
    if (TC1) goto loc_271A1;
    AR5 = 0x199a;
    TC1 = (T1 < AR5);
    if (!TC1) AC0 = (*AR1 << 16);
    if (!TC1) goto loc_271B1;
    AC0 = *AR4;
    AC1 = AC0 << 13;
    AC1 += (AC0 << 15);
    AC0 = AC1 << 3;
    AC0 = AC0 << 0;
    || FRCT = 1;
    AC0 = *AR1 * AC0;
    goto loc_271B1;
loc_271A1:
    AC0 = (-0x547a << 16);
    AC0 = (ulong)AC0 << 0;
    || FRCT = 0;
    AC0 = *AR1 * AC0;
    goto loc_271B1;
loc_271AF:
    AC0 = (*AR1 << 16);
loc_271B1:
    T3 += 1;
    AR4 = 8;
    AR1++;
    || TC1 = (T3 < AR4);
    dbl(*AR0++) = AC0;
    if (TC1) goto loc_2715A;
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    FRCT = 0;
    return;
}

/* @@ 0x000271C8 sub_271C8 | 152B | lifted | callers(1): sub_27260 */
void sub_271C8(void)
{
    PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR6);
    PUSH(XAR7);
    XAR5 = AR0;
    SP += -5;
    XAR7 = AR3;
    dbl(SP[0x2]) = XAR2;
    dbl(SP[0x0]) = XAR4;
    || T2 = 0;
    XAR6 = AR1;
loc_271E3:
    *AR6++ = *AR7;
    AR1 = *AR7++;
    if (AR1 == 0) goto loc_27243;
    AC0 = dbl(SP[0x2]);
    || AC1 = T2;
    AC1 = (ulong)AC1 << 1;
    || SATD = 0;
    AC0 += AC1;
    XAR3 = AC0;
    T0 = T2;
    AC0 = dbl(*AR3);
    XAR3 = dbl(SP[0x0]);
    T1 = *(AR3 + T0);
    SATD = 1;
    AC0 = AC0 << T1;
    T0 = HI(AC0);
    if (T0 == 0) goto loc_2723D;
    SATD = 0;
    T1 = 0;
    sub_240D0();
    AC1 = 0;
    SATD = 1;
    || AC0 = AC0 >> 1;
    AC1 = AC1 | 0xa934;
    SATD = 0;
    || AC0 = -AC0;
    AC0 -= AC1;
    if (AC0 < 0) goto loc_27243;
    AC1 = 0;
    AC1 = AC1 | 0xfffe;
    TC1 = (AC1 < AC0);
    if (TC1) goto loc_2723D;
    AC0 = AC0 << 15;
    AC0 = AC0 << 0;
    *AR5 = rnd(HI(AC0));
    goto loc_27246;
loc_2723D:
    *AR5 = 0x7fff;
    goto loc_27246;
loc_27243:
    *AR5 = 0;
loc_27246:
    AR1 = 8;
    T2 += 1;
    TC1 = (T2 < AR1);
    AR5++;
    if (TC1) goto loc_271E3;
    SP += 5;
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T2 = POP();
    SATD = 0;
    return;
}

/* @@ 0x00027260 sub_27260 | 314B | lifted | callers(1): sub_22EE6 */
void sub_27260(void)
{
    PUSH(T3); PUSH(T2);
    AC0 = XAR3;
    || PUSH(XAR5);
    PUSH(XAR6);
    || T2 = T1;
    PUSH(XAR7);
    || T3 = T2;
    SP += -0x22;
    SP = AR4;
    || AC1 = T2;
    T3 -= SP;
    || AC1 = AC1 << 3;
    AC0 += AC1;
    XAR7 = AC0;
    || AC0 = T3;
    AC2 = AC0 << 3;
    AC0 = XAR2;
    AC0 += AC2;
    dbl(REA0L) = AC0;
    AC0 = XAR2;
    AR3 = T2 + SP;
    T1 = T2 + 2;
    || AC0 += AC1;
    dbl(XPC) = AC0;
    || AC0 = AR3;
    AC1 = AC0 << 3;
    AC0 = XAR2;
    SP[0x19] = T0;
    || AC0 += AC1;
    dbl(T0) = AC0;
    || AC0 = 1;
    XAR6 = dbl(SP[0x28]);
    dbl(SP[0x1a]) = XAR1;
    || AC0 = AC0 << T1;
    AC0 = AC0 & SP[0x19];
    AR1 = AC3H;
    || AR2 = AC0;
    XAR5 = AR0;
    if (AR2 != 0) goto loc_272DE;
    AR2 = 0x1600;
    TC1 = (AR2 >= AR1);
    if (TC1) goto loc_272DE;
    XAR3 = dbl(SP[0x1a]);
    BRC0 = 7;
    XAR2 = AR5;
    || BLOCK_REPEAT(BRC + 1, loc_272D5)  /* loop through loc_272D5 */
    *AR2++ = 0;
loc_272D5:
    *AR3++ = *AR7++;
    *AR6 = 0;
    goto loc_27373;
loc_272DE:
    XAR1 = AR7;
    || T0 = 8;
    sub_2B5D4();
    T1 = 2;
    XAR0 = AR5;
    || T0 = 8;
    sub_2AA2C();
    AC0 = (*AR5 << 16);
    SATD = 1;
    || AC0 = AC0 >> 1;
    AC1 = (*(AR5 + 1) << 16);
    || AC0 = -AC0;
    TC1 = (AC1 < AC0);
    if (!TC1) AR1 = 0;
    if (!TC1) *AR6 = 0;
    if (TC1) AR1 = 1;
    if (TC1) *AR6 = AR1;
    XAR3 = AR0;
    || REPEAT(3 + 1)  /* next instruction */
    *AR3++ = 0;
    XAR3 = AR4;
    || REPEAT(3 + 1)  /* next instruction */
    *AR3++ = AR1;
    if (T2 == 0) goto loc_2734D;
    SATD = 0;
    T1 = T3 + 2;
    AC0 = 1;
    AC0 = AC0 << T1;
    AC0 = AC0 & SP[0x19];
    AR1 = AC0;
    if (AR1 == 0) goto loc_2734D;
    XAR1 = dbl(XPC);
    XAR2 = dbl(REA0L);
    XAR3 = dbl(T0);
    T0 = SP[0x19];
    T1 = SP;
    XAR0 = SP[0x0];
    || AR4 = T2;
    sub_270E2();
    goto loc_27361;
loc_2734D:
    XAR1 = dbl(XPC);
    XAR2 = dbl(T0);
    T1 = SP;
    T0 = SP[0x19];
    || SATD = 0;
    XAR0 = SP[0x0];
    || AR3 = T2;
    sub_27148();
loc_27361:
    XAR1 = dbl(SP[0x1a]);
    XAR2 = SP[0x0];
    XAR4 = AR0;
    XAR3 = AR7;
    XAR0 = AR5;
    sub_271C8();
loc_27373:
    BRC0 = 7;
    AR5 += 7;
    || AC0 = 0;
    AR2 = 0x4000;
    || BLOCK_REPEAT(BRC + 1, loc_27389)  /* loop through loc_27389 */
    AR1 = *AR5--;
    TC1 = (AR2 >= AR1);
    || AC0 = AC0 << 2;
loc_27389:
    if (!TC1) AC0 |= 1 << SP[0];
    SP += 0x22;
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x0002739A sub_2739A | 102B | lifted | callers(1): sub_22EE6 */
void sub_2739A(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR7);
    XAR5 = AR0;
    || T3 = 0;
    XAR7 = AR1;
    || T2 = T0;
    SP += -1;
loc_273AC:
    T0 = *AR7++;
    if (T0 == 0) goto loc_273E4;
    SATD = 0;
    AR0 = 6;
    T1 = 0;
    sub_2410F();
    AC0 = (-0x4a3 << 16);
    || HI(AC1) = T0;
    AC0 -= AC1;
    if (T2 == 0) goto loc_273D4;
    AR1 = 4;
    TC1 = (T3 < AR1);
    if (!TC1) AC1 = (0x200 << 16);
    if (!TC1) AC0 -= AC1;
loc_273D4:
    if (AC0 < 0) AC0 = 0;
    AC0 = AC0 << 0;
    || SATD = 1;
    AC0 = AC0 << 5;
    *AR5 = HI(AC0);
    goto loc_273E8;
loc_273E4:
    *AR5 = 0x7fff;
loc_273E8:
    AR1 = 8;
    T3 += 1;
    TC1 = (T3 < AR1);
    AR5++;
    if (TC1) goto loc_273AC;
    SP += 1;
    XAR7 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    SATD = 0;
    return;
}

/* @@ 0x00027400 sub_27400 | 371B | lifted | callers(1): sub_27573 */
void sub_27400(void)
{
    PUSH(T2);
    PUSH(XAR5);
    SP += -0x43;
    XAR5 = AR0;
    if (AR2 != 0) goto loc_274EC;
    if (AR3 == 0) goto loc_27567;
    AR2 = T1;
    AR2 -= T0;
    T2 = AR2 - 2;
    if (T2 < 0) goto loc_27478;
    AR2 = T1 + 1;
    SP[0x0] = AR2;
    T0 -= T1;
    XAR3 = SP[0x2];
    || BRC0 = 0x1f;
    T2 = T0 - 1;
    XAR2 = AR5;
    || BLOCK_REPEAT(BRC + 1, loc_27472)  /* loop through loc_27472 */
    AC1 = (-0x5556 << 16);
    AC0 = (*AR2 << 16);
    || AC1 = (ulong)AC1 << 0;
    AC0 = AC0 << T2;
    AC1 = *AR1 * AC1;
    AC1 = AC1 >> 2;
    TC1 = (AC1 < AC0);
    if (!TC1) dbl(*AR3) = AC0;
    if (!TC1) goto loc_2746E;
    AC0 = (-0x3334 << 16);
    AC0 = (ulong)AC0 << 0;
    AC0 = *AR1 * AC0;
    AC1 = AC0 >> 4;
    AC0 = (-0x199a << 16);
    AC0 = (ulong)AC0 << 0;
    AC0 = *AR2 * AC0;
    AC0 = AC0 << T2;
    AC0 += AC1;
    dbl(*AR3) = AC0;
loc_2746E:
    AR2++;
    AR1++;
loc_27472:
    AR3 += 2;
    goto loc_274CF;
loc_27478:
    AR2 = T0 + 1;
    SP[0x0] = AR2;
    T1 = T2 - 2;
    XAR3 = SP[0x2];
    || BRC0 = 0x1f;
    XAR2 = AR5;
    || BLOCK_REPEAT(BRC + 1, loc_274CC)  /* loop through loc_274CC */
    AC1 = (-0x5556 << 16);
    AC0 = (*AR2 << 16);
    || AC1 = (ulong)AC1 << 0;
    AC0 = AC0 >> 1;
    AC1 = *AR1 * AC1;
    AC1 = AC1 << T2;
    TC1 = (AC1 < AC0);
    if (!TC1) dbl(*AR3) = AC0;
    if (!TC1) goto loc_274C8;
    AC0 = (-0x3334 << 16);
    AC0 = (ulong)AC0 << 0;
    AC0 = *AR1 * AC0;
    AC0 = (-0x199a << 16);
    || AC1 = AC0 << T1;
    AC0 = (ulong)AC0 << 0;
    AC0 = *AR2 * AC0;
    AC0 = AC0 >> 1;
    AC0 += AC1;
    dbl(*AR3) = AC0;
loc_274C8:
    AR2++;
    AR1++;
loc_274CC:
    AR3 += 2;
loc_274CF:
    XAR1 = SP[0x2];
    XAR2 = SP[0x0];
    T0 = 0x20;
    sub_282AA();
    AR1 = 0;
    T0 = SP[0x0];
    || REPEAT(0x1f + 1)  /* next instruction */
    AR1 = AR1 | *AR5++;
    if (AR1 == 0) goto loc_27562;
    goto loc_27567;
loc_274EC:
    AR2 = T1;
    AR2 -= T0;
    T2 = AR2 - 3;
    if (T2 < 0) goto loc_27524;
    AR2 = T1 + 1;
    SP[0x0] = AR2;
    T0 -= T1;
    XAR3 = SP[0x2];
    || BRC0 = 0x1f;
    T1 = T0 - 1;
    XAR2 = AR5;
    || BLOCK_REPEAT(BRC + 1, loc_2751F)  /* loop through loc_2751F */
    AC0 = *AR2++;
    AC1 = AC0 << 14;
    AC1 += (AC0 << 15);
    AC0 = (*AR1++ << 16);
    || AC1 = AC1 << T1;
    AC0 = AC0 >> 3;
    AC0 += AC1;
loc_2751F:
    dbl(*AR3++) = AC0;
    goto loc_27549;
loc_27524:
    AR2 = T0 + 1;
    SP[0x0] = AR2;
    XAR3 = SP[0x2];
    || BRC0 = 0x1f;
    XAR2 = AR5;
    || BLOCK_REPEAT(BRC + 1, loc_27546)  /* loop through loc_27546 */
    AC0 = *AR2++;
    AC1 = AC0 << 14;
    AC1 += (AC0 << 15);
    AC0 = (*AR1++ << 16);
    || AC1 = AC1 >> 1;
    AC0 = AC0 << T2;
    AC0 += AC1;
loc_27546:
    dbl(*AR3++) = AC0;
loc_27549:
    XAR1 = SP[0x2];
    XAR2 = SP[0x0];
    T0 = 0x20;
    sub_282AA();
    AR1 = 0;
    T0 = SP[0x0];
    || REPEAT(0x1f + 1)  /* next instruction */
    AR1 = AR1 | *AR5++;
    if (AR1 != 0) goto loc_27567;
loc_27562:
    SP[0x0] = 0;
    goto loc_27569;
loc_27567:
    SP[0x0] = T0;
loc_27569:
    T0 = SP[0x0];
    SP += 0x43;
    XAR5 = POP();
    T2 = POP();
    return;
}

/* @@ 0x00027573 sub_27573 | 367B | lifted | callers(0):  */
void sub_27573(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR6);
    PUSH(XAR7);
    AC0 = (0x5555 << 16);
    || T2 = AR4;
    AC0 = AC0 | 0x5555;
    || T3 = T0;
    SP += -0x26;
    XAR7 = AR1;
    || AR4 = AR3;
    T1 = T2;
    || AR3 = 0;
    AC1 = dbl(*(AR7 + 4));
    || T2 = AR4;
    T0 = AR4 + 2;
    T2 -= T1;
    || AC0 &= AC1;
    if (AC0 == 0) AR3 = 1;
    T2 += 2;
    AC0 = 0xf;
    AC0 = AC0 << T2;
    AC0 = AC0L;
    AC0 = AC0 >> 2;
    AC0 = (*(AR2 + T0) << 16);
    || T2 = AC0;
    T0 = AR4 + 3;
    XAR5 = AR0;
    AC0 = (*(AR2 + T0) << 16);
    || AC1 = AC0 >> 1;
    AC0 = AC0 >> 1;
    || AR1 = T2;
    AR1 &= T3;
    || AC0 += AC1;
    T2 = HI(AC0);
    || AC2 = 0;
    if (AR1 != 0) goto loc_275E7;
    T0 = AR4 + 1;
    AC0 = (*(AR2 + T0) << 16);
    AC0 = AC0 >> 1;
    AC0 += AC1;
    AR2 = -0x800;
    || AR1 = HI(AC0);
    TC1 = (AR1 >= AR2);
    if (!TC1) AC2 = 1;
loc_275E7:
    AR1 = 2;
    AR1 -= AR4;
    AC0 = AR1;
    XAR6 = AR5;
    || AC1 = AC0 << 5;
    AC0 = XAR5;
    AR6 -= AR4;
    || AC0 += AC1;
    XAR4 = AC0;
    AR6 += 0xc4;
    T0 = *(AR5 + 0x21);
    AR0++;
    T1 = *AR6;
    || AR4 += 0x62;
    AC0 = XAR4;
    dbl(SP[0x24]) = AC0;
    || AR2 = AC2;
    XAR1 = dbl(SP[0x24]);
    sub_27400();
    *(AR5 + 0x21) = T0;
    XAR1 = AR5;
    XAR2 = dbl(SP[0x24]);
    XAR0 = SP[0x0];
    T0 = *(AR5 + 0x21);
    AC0 = dbl(*(AR7 + 4));
    T1 = *AR6;
    AR1++;
    sub_279B2();
    XAR2 = AR5;
    XAR1 = AR5;
    XAR0 = SP[0x0];
    AR2 += 0x42;
    AR1 += 0x22;
    sub_27A8E();
    AR1 = T2;
    HI(AC0) = AR1;
    || SATD = 1;
    AC0 = -AC0;
    AC0 = AC0 << 2;
    AR1 = 0x4000;
    || T1 = HI(AC0);
    TC1 = (AR1 < T1);
    if (!TC1) AR1 = 0;
    if (!TC1) T1 = max(AR1, T1);
    AR1 = T2;
    AR1 &= T3;
    if (TC1) T1 = 0x4000;
    if (AR1 == 0) goto loc_27687;
    T2 = T2 >> 1;
    T2 &= T3;
    if (T2 == 0) goto loc_27698;
    AC0 = (-0x7a52 << 16);
    AC0 = (ulong)AC0 << 0;
    || SATD = 0;
    AC0 = *AR5 * AC0;
    AC0 = AC0 << 1;
    goto loc_27693;
loc_27687:
    AC0 = (-0xa74 << 16);
    AC0 = (ulong)AC0 << 0;
    || SATD = 0;
    AC0 = *AR5 * AC0;
loc_27693:
    AC0 = (ulong)AC0 >> 16;
    *AR5 = AC0;
loc_27698:
    T0 = *AR5;
    AR1 = 0x2000;
    XAR0 = SP[0x0];
    || TC1 = (AR1 < T0);
    if (!TC1) AR1 = 0x1000;
    T0 = max(AR1, T0);
    if (TC1) T0 = 0x2000;
    *AR5 = T0;
    AC0 = dbl(*(AR7 + 4));
    || SATD = 0;
    sub_27AF4();
    AR1 = T1;
    if (AR1 == 0) goto loc_276D6;
    XAR0 = AR7;
    T1 = *(AR7 + 6);
    AC0 = dbl(*(AR7 + 4));
    XAR1 = SP[0x0];
    T0 = *(AR7 + 2);
    || AR0 += 8;
    sub_27B5D();
loc_276D6:
    SP += 0x26;
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x000276E2 sub_276E2 | 73B | lifted | callers(1): sub_277D8 */
void sub_276E2(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    T3 = T0;
    HI(AC1) = T3;
    AC1 = AC1 << 9;
    || T2 = T1;
    XAR5 = AR0;
    || T0 = HI(AC1);
    sub_24538();
    AR1 = AC0;
    HI(AC0) = AR1;
    || FRCT = 1;
    AC0 = T2 * AC0;
    AC0 = -AC0;
    AC0 = AC0 >> 1;
    if (T3 <= 0) goto loc_27721;
    AR1 = T3 - 1;
    BRC0 = AR1;
    SATD = 1;
    XAR3 = AR5;
    || BLOCK_REPEAT(BRC + 1, loc_2771F)  /* loop through loc_2771F */
    AC1 = *AR3 * T2;
    AC1 = AC1 >> 1;
    AC1 += AC0;
    AC1 = AC1 << 1;
loc_2771F:
    *AR3++ = HI(AC1);
loc_27721:
    FRCT = 0;
    SATD = 0;
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x0002772B sub_2772B | 140B | lifted | callers(2): sub_277D8, sub_2AC80 */
void sub_2772B(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR7);
    SP += -3;
    XAR3 = &0x80000;
    AC0 = XAR3;
    XAR5 = AR1;
    || T3 = T0;
    XAR7 = AR0;
    || T2 = T1;
    sub_24538();
    AR1 = AC0;
    HI(AC0) = AR1;
    HI(AC0) = T2;
    || T1 = HI(AC0);
    AC0 = AC0 << 9;
    AC0 = AC0 << 0;
    || FRCT = 1;
    AC0 = T1 * AC0;
    AC0 = AC0 >> 12;
    dbl(SP[0x0]) = AC0;
    AC0 = 0;
    AC3 = dbl(SP[0x0]);
    if (T3 <= 0) goto loc_277AB;
    AR1 = T3 - 1;
    BRC0 = AR1;
    XAR3 = AR7;
    || BLOCK_REPEAT(BRC + 1, loc_277A9)  /* loop through loc_277A9 */
    AR2 = 0x37;
    || AR1 = HI(AC3);
    AR1 = min(AR2, AR1);
    if (AR1 == 0) AC1 = (*AR5 << 16);
    if (AR1 == 0) goto loc_277A1;
    XAR2 = AR5;
    AR2 += AR1;
    || AR1 = AC3;
    HI(AC2) = AR1;
    AC2 = (ulong)AC2 >> 1;
    T1 = *(AR2 + -1);
    T2 = HI(AC2);
    HI(AC1) = T1;
    AC2 = AC1 + *AR2 * T2;
    AC1 = T2 * AC1;
    AC1 = -AC1;
    AC1 += AC2;
loc_277A1:
    AC3 += dbl(SP[0x0]);
    *AR3++ = HI(AC1);
    || AC1 = AC1 >> 6;
loc_277A9:
    AC0 += AC1;
loc_277AB:
    FRCT = 0;
    SP += 3;
    XAR7 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x000277B7 sub_277B7 | 8B | lifted | callers(1): sub_29EAB */
void sub_277B7(void)
{
    *(AR0 + 0x46) += 1;
    return;
}

/* @@ 0x000277BF sub_277BF | 25B | lifted | callers(2): sub_26BD1, sub_29BCB */
void sub_277BF(void)
{
    XAR3 = &0x80b707;
    BRC0 = 3;
    AC0 = *(AR3 + T0);
    || BLOCK_REPEAT(BRC + 1, loc_277D4)  /* loop through loc_277D4 */
    AR1 = AC0 & 0xf;
    AC0 = AC0 >> 4;
    || AR1 += 2;
loc_277D4:
    *AR0++ = AR1;
    return;
}

/* @@ 0x000277D8 sub_277D8 | 34B | lifted | callers(2): sub_26BD1, sub_29BCB */
void sub_277D8(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    SP += -2;
    XAR5 = AR0;
    || T2 = T0;
    SP[0x0] = AR2;
    sub_2772B();
    T1 = SP[0x0];
    XAR0 = AR5;
    || T0 = T2;
    sub_276E2();
    SP += 2;
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x000277FA sub_277FA | 71B | lifted | callers(2): sub_26CEB, sub_29D0C */
void sub_277FA(void)
{
    if (T0 <= 0) goto loc_27820;
    AR2 = T0 - 1;
    BRC0 = AR2;
    XAR3 = AR0;
    AC3 = (0x77ff << 16);
    SATD = 1;
    AC1 = (-0x7800 << 16);
    || BLOCK_REPEAT(BRC + 1, loc_2781E)  /* loop through loc_2781E */
    AC0 = *AR3;
    AC0 += *AR1++;
    AC0 = AC0 << 16;
    AC0 = min(AC3, AC0);
    AC0 = max(AC1, AC0);
loc_2781E:
    *AR3++ = HI(AC0);
loc_27820:
    SATD = 0;
    AR2 = 0x38;
    POSTADD(AR0, T0;
    || TC1 = (T0 >= AR2);
    AR1 = *(AR0 + -1);
    if (TC1) goto loc_2783D;
    AR2 = 0x37;
    AR2 -= T0;
    CSR = AR2;
    REPEAT(CSR + 1)  /* next instruction */
    *AR0++ = AR1;
loc_2783D:
    SATD = 0;
    return;
}

/* @@ 0x00027841 sub_27841 | 188B | lifted | callers(2): sub_26BD1, sub_29BCB */
void sub_27841(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR6);
    PUSH(XAR7);
    SP += -0xc;
    SP[0x8] = T1;
    dbl(SP[0x4]) = XAR2;
    dbl(SP[0x0]) = XAR0;
    || T2 = T0;
    dbl(SP[0x2]) = XAR1;
    || T0 = 8;
    dbl(ST0) = XAR3;
    || T1 = 8;
    XAR5 = dbl(SP[0x4]);
    XAR0 = dbl(SP[0x2]);
    sub_2B276();
    XAR3 = dbl(SP[0x2]);
    BRC0 = 3;
    AC3 = (-0x4afc << 16);
    BLOCK_REPEAT(BRC + 1, loc_2788B)  /* loop through loc_2788B */
    || AC3 = (ulong)AC3 << 0;
    AC2 = (*(AR3 + 1) << 15);
    AC0 = (*AR3 << 15);
    AC1 = AC0 | 0;
    AC0 -= AC2;
    AC1 += AC2;
    *AR3++ = HI(AC1);
    || AC0 = AC3 * AC0;
loc_2788B:
    *AR3++ = HI(AC0);
    XAR7 = dbl(SP[0x2]);
    T3 = 4;
    XAR6 = dbl(ST0);
loc_27895:
    *AR5 = *AR7++;
    AR1 = *AR7++;
    XAR0 = AR5;
    *(AR5 + 1) = AR1;
    T0 = *AR6++;
    || T1 = 6;
    AR5 += T0;
    sub_2B276();
    T3 -= 1;
    if (T3 != 0) goto loc_27895;
    AC0 = SP[0x8];
    XAR3 = dbl(SP[0x2]);
    XAR2 = dbl(ST0);
    AC0 = AC0 << 16;
    || T0 = 2;
    FRCT = 1;
    REPEAT(3 + 1)  /* next instruction */
    || AC0 = T2 * AC0;
    AC0 = AC0 - *POSTADD(AR3, T0) * *AR2++;
    dbl(SP[0xa]) = AC0;
    FRCT = 0;
    T0 = T2;
    sub_24538();
    if (T2 <= 0) goto loc_278EC;
    AR1 = AC0;
    AR1 = T2 - 1;
    || HI(AC1) = AR1;
    XAR3 = dbl(SP[0x4]);
    || BRC0 = AR1;
    XAR2 = dbl(SP[0x0]);
    || SATD = 1;
    BLOCK_REPEAT(BRC + 1, loc_278EA)  /* loop through loc_278EA */
    AC0 = AC1 + (*AR3++ << 16);
loc_278EA:
    *AR2++ = HI(AC0);
loc_278EC:
    AC0 = dbl(SP[0xa]);
    SATD = 0;
    SP += 0xc;
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x000278FD sub_278FD | 181B | lifted | callers(0):  */
void sub_278FD(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR6);
    PUSH(XAR7);
    SP += -2;
    XAR5 = AR1;
    dbl(SP[0x0]) = XAR0;
    if (T0 <= 0) goto loc_2792B;
    T1 = T0 - 1;
    BRC0 = T1;
    T0 = -0x7fff;
    T1 = 0x7fff;
    BLOCK_REPEAT(BRC + 1, loc_27929)  /* loop through loc_27929 */
    AC0 = *AR2++;
    AC0 = *AR3++ - AC0;
    AC0 = min(T1, AC0);
    AC0 = max(T0, AC0);
loc_27929:
    *AR1++ = AC0;
loc_2792B:
    T3 = 4;
    XAR7 = dbl(SP[0x0]);
    XAR6 = AR4;
loc_27933:
    T2 = *AR6++;
    || T1 = 6;
    XAR0 = AR5;
    || T0 = T2;
    sub_2AA2C();
    *AR7 = *AR5;
    XAR0 = AR5;
    AR1 = *(AR5 + 1);
    || T0 = 0;
    T1 = T2 - 6;
    AR0 += 0x6;  /* hidden in IDA */
    || *(AR7 + 1) = AR1;
    sub_2B5C0();
    T3 -= 1;
    AR7 += 2;
    || AR5 += T2;
    if (T3 != 0) goto loc_27933;
    XAR3 = dbl(SP[0x0]);
    T0 = -0x7fff;
    T2 = 0x7fff;
    AC0 = (-0x4afc << 16);
    AC1 = (ulong)AC0 << 0;
    BRC0 = 3;
    BLOCK_REPEAT(BRC + 1, loc_27999)  /* loop through loc_27999 */
    AR1 = *AR3;
    T1 = *(AR3 + 1);
    || HI(AC0) = AR1;
    AC0 = AC0 >> 1;
    AC2 = AC0 << 0;
    AC0 = AC0 + AC1 * T1;
    AC0 = AC0 >> 15;
    AC0 = min(T2, AC0);
    AC0 = max(T0, AC0);
    *AR3++ = AC0;
    AC2 = AC2 - T1 * AC1;
    AC2 = AC2 >> 15;
    AC2 = min(T2, AC2);
    AC2 = max(T0, AC2);
loc_27999:
    *AR3++ = AC2;
    XAR0 = dbl(SP[0x0]);
    T1 = 8;
    T0 = 8;
    sub_2AA2C();
    SP += 2;
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x000279B2 sub_279B2 | 220B | lifted | callers(1): sub_27573 */
void sub_279B2(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR6);
    PUSH(XAR7);
    SP += -8;
    XAR5 = AR0;
    XAR7 = AR1;
    dbl(SP[0x2]) = XAR2;
    dbl(SP[0x0]) = AC0;
    SP[0x5] = T1;
    SP[0x4] = T0;
    || AR1 = 0;
    ST0 = AR1;
    T3 = 0;
loc_279D2:
    XAR3 = dbl(SP[0x2]);
    AR1 = 0x20;
    TC1 = (T3 < AR1);
    T1 = *AR3;
    AR0 = SP[0x5];
    if (TC1) goto loc_279EF;
    AC0 = dbl(SP[0x0]);
    AC0 = AC0 >> 2;
    dbl(SP[0x0]) = AC0;
    T3 -= 0x20;
loc_279EF:
    AR1 = SP[0x1];
    AR1 = AR1 & 1;
    if (AR1 != 0) goto loc_27A1B;
    T0 = ST0;
    XAR3 = &word_1961A;
    AC1 = (*(AR3 + T0) << 15);
    AC0 = (0x2000 << 16);
    AC0 += AC1;
    || FRCT = 1;
    T2 = -EXP(AC0);
    AC0 = MANT(AC0);
    AC0 = T1 * AC0;
    AR0 += T2;
    T1 = -EXP(AC0);
    AC0 = MANT(AC0);
    AR0 += T1;
    T1 = HI(AC0);
    AR0 += 1;
loc_27A1B:
    AC0 = (*AR7++ << 16);
    T2 = -EXP(AC0);
    AC0 = MANT(AC0);
    HI(AC1) = T1;
    T0 = SP[0x4];
    T1 = -EXP(AC1);
    || AC1 = MANT(AC1);
    T3 += 0x10;
    T0 += T2;
    AR0 += T1;
    if (AC1 == 0) goto loc_27A68;
    TC1 = (AR0 >= T0);
    if (TC1) goto loc_27A3A;
    if (AC0 != 0) goto loc_27A68;
loc_27A3A:
    TC1 = (T0 != AR0);
    if (TC1) goto loc_27A45;
    TC1 = (AC0 < AC1);
    if (!TC1) goto loc_27A68;
loc_27A45:
    FRCT = 0;
    XAR1 = ST1;
    || T1 = HI(AC1);
    sub_24152();
    T1 = ST1;
    HI(AC0) = T0;
    AC0 = AC0 << T1;
    || SATD = 1;
    AC0 += (-0x8000 << 16);
    SATD = 0;
    AC0 = -0x5666 * AC0;
    AC0 = AC0 << 1;
    *AR5++ = HI(AC0);
    goto loc_27A6B;
loc_27A68:
    *AR5++ = 0;
loc_27A6B:
    ST0 += 1;
    AR2 = 0x20;
    AR1 = ST0;
    TC1 = (AR1 < AR2);
    SP[0x3] += 1;
    if (TC1) goto loc_279D2;
    FRCT = 0;
    SP += 8;
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x00027A8E sub_27A8E | 102B | lifted | callers(1): sub_27573 */
void sub_27A8E(void)
{
    PUSH(XAR5);
    AR5 = *(AR0 + 0x1f);
    *(AR0 + 0x20) = AR5;
    FRCT = 1;
    AC1 = XAR0;
    || BRC0 = 0x1d;
    T1 = 0x2000;
    T0 = 2;
    XAR4 = &word_1965A;
    BLOCK_REPEAT(BRC + 1, loc_27ADC)  /* loop through loc_27ADC */
    AC0 = *AR4++ * *AR2++;
    AC0 = AC0 + *AR4++ * *AR2++;
    AC0 = AC0 + *AR4++ * *POSTADD(AR2, -T0);
    AC0 = AC0 + *AR4++ * *AR1++;
    AC0 = AC0 + *AR4++ * *AR1++;
    AC0 = AC0 + *AR4++ * *POSTADD(AR1, -T0);
    AC0 = AC0 + *AR4++ * *AR0++;
    AC0 = AC0 + *AR4++ * *AR0++;
    AC0 = AC0 + *AR4++ * *POSTADD(AR0, -T0);
    *AR2++ = *AR1;
    *AR1++ = *AR0;
    *AR0++ = T1;
    || AR4 -= 9;
loc_27ADC:
    T1 = HI(AC0);
    || AC0 = 0;
    XAR0 = AC1;
    FRCT = 0;
    *(AR0 + 0x1e) = T1;
    *(AR0 + 0x1f) = T1;
    AR1 = *(AR0 + 1);
    *AR0 = AR1;
    XAR5 = POP();
    return;
}

/* @@ 0x00027AF4 sub_27AF4 | 105B | lifted | callers(1): sub_27573 */
void sub_27AF4(void)
{
    PUSH(T3); PUSH(T2);
    AC1 = T1;
    AC2 = AC1 << 16;
    AC1 = (0x4000 << 16);
    AC1 -= AC2;
    || FRCT = 1;
    AC3 = AC1 | 0;
    AR3 = 0;
    XAR1 = &word_1961A;
    BRC0 = 0x1f;
    BLOCK_REPEAT(BRC + 1, loc_27B55)  /* loop through loc_27B55 */
    AR2 = 0x20;
    TC1 = (AR3 < AR2);
    T2 = T0;
    if (!TC1) AC0 = AC0 >> 2;
    AR2 = AC0 & 1;
    if (!TC1) AR3 -= 0x20;
    AC1 = *AR1++ * T2;
    AC1 = AC1 << 1;
    if (AR2 == 0)  /* next instruction; address phase always runs */
    T2 = HI(AC1);
    AR2 = 0x4000;
    T3 = *AR0;
    || HI(AC2) = T2;
    TC1 = (AR2 < T3);
    T3 = max(T2, T3);
    if (TC1) T3 = 0x4000;
    AR3 += 0x10;
    || AC1 = T3 * AC3;
    AR2 = 0x20;
    || AC1 = AC1 + AC2 * T1;
    AC1 = AC1 << 1;
loc_27B55:
    *AR0++ = HI(AC1);
    FRCT = 0;
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x00027B5D sub_27B5D | 273B | lifted | callers(1): sub_27573 */
void sub_27B5D(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR6);
    PUSH(XAR7);
    SP += -0xc;
    AC1 = 0;
    AC1 = AC1 | 0x8000;
    || T2 = T1;
    dbl(SP[0x0]) = AC0;
    || HI(AC0) = T2;
    AC0 = 0x40 * AC0;
    AC0 = AC0 >> 3;
    dbl(SP[0x2]) = AC0;
    AC0 = dbl(SP[0x2]);
    AC0 -= AC1;
    dbl(SP[0x4]) = AC0;
    || AC0 = T2;
    AC0 = AC0 << 5;
    AC0 = AC0 << 0;
    XAR6 = AR1;
    || AC0 = AC0 >> 3;
    dbl(ST0) = AC0;
    AC0 = dbl(ST0);
    dbl(SP[0x8]) = AC0;
    if (T0 <= 0) goto loc_27C60;
    AR1 = 0;
    SP[0xa] = AR1;
    || AR5 = T0;
    XAR7 = AR0;
loc_27BA9:
    T0 = SP[0x4];
    XAR3 = (AR6 + T0);
    AC0 = (*(AR3 + 1) << 16);
    AC0 -= (*AR3 << 16);
    || FRCT = 0;
    AC0 = (SP[0x5] << 16);
    || T1 = HI(AC0);
    AC0 = (ulong)AC0 << 0;
    AC0 = T1 * AC0;
    AC0 += (*AR3 << 16);
    || T3 = 0;
    T3 = -EXP(AC0);
    if (AC0 != 0) AC0 = MANT(AC0);
    if (AC0 == 0) T0 = -0x8000;
    T1 = T3 + 1;
    if (AC0 == 0) goto loc_27BDD;
    AR0 = 4;
    || T0 = HI(AC0);
    sub_2410F();
loc_27BDD:
    T1 = SP[0x8];
    T1 = (ulong)T1 << 1;
    AC0 = 1;
    AC0 = dbl(SP[0x0]);
    || AC1 = AC0 << T1;
    AC1 &= AC0;
    if (AC1 == 0) goto loc_27C2B;
    XAR3 = &0x2b333;
    AC0 = dbl(SP[0x4]);
    AC1 = XAR3;
    TC1 = (AC0 < AC1);
    if (TC1) goto loc_27C24;
    XAR3 = &0x5e666;
    AC1 = XAR3;
    TC1 = (AC0 >= AC1);
    if (TC1) goto loc_27C2B;
    AC0 = (SP[0xa] << 16);
    AC0 = 0xa * AC0;
    AC0 += 0xa;
    AC0 = AC0 << 16;
    AC0 = T2 * AC0;
    AC0 = AC0 >> 4;
    AC0 = AC0 << 16;
    || FRCT = 1;
    goto loc_27C29;
    || AC0 = T0 * AC0;
loc_27C24:
    HI(AC0) = T0;
    AC0 = AC0 >> 1;
loc_27C29:
    T0 = HI(AC0);
loc_27C2B:
    SATD = 1;
    || AC1 = T0;
    AC0 = (*AR7 << 16);
    || AC1 = AC1 << 16;
    AC0 += AC1;
    AR1 = -0x7800;
    || AR2 = HI(AC0);
    AR2 = max(AR1, AR2);
    HI(AC0) = AR2;
    *AR7++ = HI(AC0);
    AC0 = dbl(SP[0x2]);
    AC0 += dbl(SP[0x4]);
    dbl(SP[0x4]) = AC0;
    AC0 = dbl(ST0);
    || AR5 -= 1;
    AC0 += dbl(SP[0x8]);
    || SATD = 0;
    SP[0xa] += 1;
    dbl(SP[0x8]) = AC0;
    if (AR5 != 0) goto loc_27BA9;
loc_27C60:
    FRCT = 0;
    SP += 0xc;
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x00027C6E sub_27C6E | 279B | lifted | callers(1): sub_27D85 */
void sub_27C6E(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR6);
    PUSH(XAR7);
    SP += -0x60;
    XAR5 = AR2;
    SP[0x54] = T0;
    dbl(SP[0x56]) = XAR1;
    XAR6 = AR4;
    AC0 = (SP[0x54] << 1);
    dbl(SP[0x58]) = XAR0;
    AR1 = SP[0x66];
    dbl(SP[0x52]) = XAR3;
    SP[0x50] = T1;
    AR5 += 0x4;  /* hidden in IDA */
    || SP[0x5a] = AC0;
    if (AR1 <= 0) goto loc_27D79;
    XAR3 = dbl(SP[0x56]);
    SP[0x5e] = AR1;
    || AR1 = 0;
    SP[0x5f] = AR1;
    AR3 += 0x20;  /* hidden in IDA */
    || dbl(SP[0x5c]) = XAR3;
loc_27CA9:
    XAR7 = dbl(SP[0x56]);
    AR7 += 0x50;
    || T2 = 2;
loc_27CB1:
    XAR0 = SP[0x30];
    XAR2 = &word_195B2;
    XAR1 = AR6;
    AR3 = 0x20;
    T1 = 0x10;
    T0 = 0x20;
    sub_2A187();
    XAR0 = SP[0x30];
    sub_2ACCC();
    T3 = SP[0x30];
    XAR0 = AR0;
    XAR1 = SP[0x30];
    T0 = 0x10;
    sub_2818E();
    T1 = SP[0x5a];
    XAR3 = dbl(SP[0x52]);
    XAR2 = AR0;
    || BRC0 = 0xf;
    T1 -= SP[0x50];
    || BLOCK_REPEAT(BRC + 1, loc_27CFC)  /* loop through loc_27CFC */
    AC0 = dbl(*AR2++);
    AC0 = AC0 << T1;
    AC0 += dbl(*AR3);
loc_27CFC:
    dbl(*AR3++) = AC0;
    AR1 = 0;
    AR1 = AR1 & 0xffff;
    XAR0 = AR7;
    || AR1 = max(T3, AR1);
    *AR7 = AR1;
    T0 = SP[0x54];
    T1 = SP[0x5a];
    AR0++;
    XAR1 = AR2;
    sub_2B1DC();
    BRC0 = 0xf;
    XAR3 = AR7;
    || BLOCK_REPEAT(BRC + 1, loc_27D24)  /* loop through loc_27D24 */
    *AR5 = *AR3++;
loc_27D24:
    AR5 += 0x1a;
    AR6 += 4;
    AR7 += 0x10;
    || T2 -= 1;
    AR5 += -0x19f;
    if (T2 != 0) goto loc_27CB1;
    XAR0 = SP[0x0];
    XAR2 = dbl(SP[0x56]);
    XAR1 = &word_195D2;
    sub_2B229();
    XAR0 = dbl(SP[0x56]);
    XAR1 = dbl(SP[0x5c]);
    T0 = 0x50;
    sub_2B5D4();
    AR1 = SP[0x5f];
    XAR3 = dbl(SP[0x58]);
    XAR2 = SP[0x0];
    || BRC0 = 0xf;
    AR3 += AR1;
    || BLOCK_REPEAT(BRC + 1, loc_27D68)  /* loop through loc_27D68 */
    *AR3 = *AR2++;
loc_27D68:
    AR3 += 0xb;
    SP[0x5e] += -1;
    AR1 = SP[0x5e];
    SP[0x5f] += 1;
    if (AR1 != 0) goto loc_27CA9;
loc_27D79:
    SP += 0x60;
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x00027D85 sub_27D85 | 397B | lifted | callers(1): sub_23BA2 */
void sub_27D85(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR7);
    PUSH(XAR6);
    SP += -0xf4;
    XAR6 = SP[0x0];
    XAR7 = AR0;
    dbl(*(AR6 + 0xec)) = XAR2;
    AR2 = T1 + *(AR7 + 0x4ee);
    *(AR7 + 0x4ee) = AR2;
    dbl(*(AR6 + 0xee)) = XAR1;
    AR2 = *(AR7 + 0x4ee);
    dbl(*(AR6 + 0xea)) = XAR3;
    AC0 = AR2;
    XAR1 = dbl(*(AR6 + 0xfa));
    AC0 = AC0 >> 3;
    AC0 = AC0 << 3;
    || T2 = AC0;
    XAR3 = AR7;
    || AR2 -= AC0;
    T3 = AC0 + 0x1c;
    POSTADD(AR1, T0;
    *(AR7 + 0x4ee) = AR2;
    AR3 += 0x317;
    AR2 = *(AR7 + 0x4ee);
    AR1 -= T3;
    dbl(*(AR6 + 0xe8)) = XAR4;
    XAR0 = SP[0x3];
    dbl(*(AR6 + 0xf0)) = XAR3;
    AR1 -= AR2;
    || T0 = T3;
    sub_2B5D4();
    XAR3 = AR7;
    AR3 += 0x31e;
    dbl(*(AR6 + 0xf2)) = XAR3;
    XAR0 = SP[0x77];
    XAR1 = dbl(*(AR6 + 0xf2));
    T0 = 0x50;
    sub_2B5D4();
    XAR5 = AR7;
    AR5 += 0x310;
    BRC0 = 5;
    AR7 += 0x318;
    XAR3 = dbl(*(AR6 + 0xf0));
    BLOCK_REPEAT(BRC + 1, loc_27E2F)  /* loop through loc_27E2F */
    AR2 = *AR7++ - T2;
    || AR1 = 0;
    AR1 = AR1 & 0xffff;
    AR1 = max(AR2, AR1);
loc_27E2F:
    *AR3++ = AR1;
    AR1 = 0x3a;
    XAR3 = dbl(*(AR6 + 0xf0));
    XAR4 = dbl(*(AR6 + 0xf0));
    XAR2 = AR5;
    || BRC0 = 5;
    T0 = 1;
    || AR1 -= T2;
    *(AR5 + 0xd) = AR1;
    AR3++;
    || BLOCK_REPEAT(BRC + 1, loc_27E61)  /* loop through loc_27E61 */
    AR1 = *AR4++;
    AR1 = *AR3++ - AR1;
    if (AR1 > 0) *AR2 = *(AR5 + T0);
    if (AR1 <= 0) *AR2 = -0x8000;
loc_27E61:
    AR2++;
    || T0 += 1;
    XAR3 = dbl(*(AR6 + 0xe8));
    AC0 = T2;
    XAR0 = dbl(*(AR6 + 0xea));
    AC0 = AC0 << 1;
    T1 = 0x20;
    *AR3 = AC0;
    || T0 = 0;
    sub_2B5C0();
    SP[0x2] = 0;
    XAR1 = SP[0x3];
    XAR2 = SP[0x2];
    XAR0 = SP[0x3];
    || T0 = T3;
    sub_2821D();
    AR7 = *(AR5 + 6);
    AR1 = SP[0x2];
    TC1 = (AR7 < AR1);
    if (TC1) goto loc_27EB7;
    AR1 = SP[0x2];
    TC1 = (AR1 >= AR7);
    if (TC1) goto loc_27EC9;
    T1 = SP[0x2];
    XAR1 = SP[0x3];
    || AR2 = AR7;
    XAR0 = SP[0x3];
    || T0 = T3;
    sub_28311();
    SP[0x2] = AR7;
    goto loc_27EC9;
loc_27EB7:
    XAR0 = SP[0x77];
    XAR1 = SP[0x77];
    AR2 = SP[0x2];
    T0 = 0x50;
    || T1 = AR7;
    sub_28311();
loc_27EC9:
    AR1 = SP[0x2];
    SP[0x0] = T2;
    *(AR5 + 6) = AR1;
    XAR0 = dbl(*(AR6 + 0xee));
    XAR2 = dbl(*(AR6 + 0xec));
    AR1 = SP[0x2];
    AR1 = (ulong)AR1 << 1;
    T1 = AR1 + 7;
    XAR3 = dbl(*(AR6 + 0xea));
    XAR4 = SP[0x3];
    T0 = SP[0x2];
    XAR1 = SP[0x77];
    sub_27C6E();
    XAR0 = dbl(*(AR6 + 0xf2));
    XAR1 = SP[0x77];
    T0 = 0x50;
    sub_2B5D4();
    SP += 0xf4;
    XAR6 = POP();
    XAR7 = POP();
    T0 = T2;
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

