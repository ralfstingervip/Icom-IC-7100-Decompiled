/* @@ 0x0002AFD2 sub_2AFD2 | 183B | lifted | callers(2): sub_22BEB, sub_28560 */
void sub_2AFD2(void)
{
    AR4 = 2;
    TC1 = (T0 == AR4);
    if (TC1) goto loc_2B07F;
    T0 = AR2 - 6;
    XAR4 = &word_184DC;
    AR4 = *(AR4 + T0);
    TC1 = (AR3 < AR4);
    if (TC1) goto loc_2B051;
    T0 = AR3;
    || AR2 = 4;
    TC1 = (T1 == AR2);
    T0 -= AR4;
    if (TC1) goto loc_2B02C;
    AR2 = 5;
    TC1 = (T1 == AR2);
    if (TC1) goto loc_2B024;
    AR2 = 6;
    TC1 = (T1 == AR2);
    if (TC1) goto loc_2B01C;
    AR2 = 8;
    TC1 = (T1 != AR2);
    if (!TC1)  /* next instruction */
    XAR3 = &word_182D4;
    if (!TC1) AC1 = *(AR3 + T0);
    goto loc_2B034;
loc_2B01C:
    XAR3 = &word_18254;
    goto loc_2B032;
loc_2B024:
    XAR3 = &word_18214;
    goto loc_2B032;
loc_2B02C:
    XAR3 = &word_181F4;
loc_2B032:
    AC1 = *(AR3 + T0);
loc_2B034:
    AC1 = AC1 & 0xffff;
    AC2 = AC1 | 0;
    AC2 ^= AC0;
    AC3 = AC2 << 2;
    AC3 &= AC2;
    AC2 = AC1 | 0;
    AC2 &= AC0;
    AC2 |= AC3;
    dbl(*AR0) = AC2;
    dbl(*AR1) = AC1;
    goto locret_2B087;
loc_2B051:
    AR4 = 6;
    TC1 = (AR2 != AR4);
    if (!TC1) AR3 = (ulong)AR3 << 1;
    AC0 = (0 << 16);
    || AC1 = AR3;
    AC0 = AC0 | 0xc272;
    AC1 = (ulong)AC1 << 1;
    AC0 += AC1;
    XAR3 = AC0;
    AC0 = dbl(*AR3);
    AC0 = AC0 & 0xffff;
    dbl(*AR0) = AC0;
    AC0 = dbl(*AR3);
    AC0 = (ulong)AC0 >> 16;
    dbl(*AR1) = AC0;
    goto locret_2B087;
loc_2B07F:
    AC0 = 0;
    dbl(*AR1) = AC0;
    dbl(*AR0) = AC0;
locret_2B087:
    return;
}

/* @@ 0x0002B089 sub_2B089 | 31B | lifted | callers(1): sub_2B0A8 */
void sub_2B089(void)
{
    if (T0 <= 0) goto locret_2B0A6;
    if (T1 != 0) goto loc_2B09B;
    AR2 = T0 - 1;
    CSR = AR2;
    REPEAT(CSR + 1)  /* next instruction */
    *AR1++ = *AR0++;
    goto locret_2B0A6;
loc_2B09B:
    AR2 = T0 - 1;
    CSR = AR2;
    REPEAT(CSR + 1)  /* next instruction */
    *AR0++ = *AR1++;
locret_2B0A6:
    return;
}

/* @@ 0x0002B0A8 sub_2B0A8 | 139B | lifted | callers(2): sub_298B1, sub_29EAB */
void sub_2B0A8(void)
{
    PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR6);
    PUSH(XAR7);
    || T1 = T0;
    SP += -1;
    XAR6 = AR1;
    || T0 = 6;
    sub_2B089();
    XAR3 = AR6;
    AR3 += 7;
    XAR5 = &word_1973E;
    XAR7 = AR3;
    AR3 += 4;
    || T2 = 7;
    XAR4 = &word_1974C;
loc_2B0D6:
    T0 = *AR4++;
    XAR1 = AR3;
    sub_2B089();
    AR1 = *AR5++;
    T2 -= 1;
    AR3 += AR1;
    if (T2 != 0) goto loc_2B0D6;
    XAR1 = AR7;
    || T0 = 4;
    sub_2B089();
    XAR3 = AR6;
    XAR4 = &word_1973E;
    AR3 += 0xb;
    || T2 = 7;
    XAR5 = &word_1974C;
loc_2B104:
    AR2 = *AR5++;
    XAR1 = AR3;
    T0 = *AR4 - AR2;
    || AR1 += AR2;
    sub_2B089();
    AR1 = *AR4++;
    T2 -= 1;
    AR3 += AR1;
    if (T2 != 0) goto loc_2B104;
    XAR1 = AR6;
    AR1 += 6;
    || T0 = 1;
    sub_2B089();
    SP += 1;
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T2 = POP();
    return;
}

/* @@ 0x0002B133 sub_2B133 | 134B | lifted | callers(1): sub_2B1B9 */
void sub_2B133(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR6);
    PUSH(XAR7);
    XAR5 = AR0;
    || T3 = 0;
    XAR7 = AR1;
    || T2 = 0;
    XAR6 = AR7;
loc_2B148:
    XAR0 = AR6;
    || T0 = 0xc;
    sub_2A7B2();
    if (T2 == 0) T3 = T0;
    AR1 = 0xc;
    T1 = 0xc;
    XAR0 = &word_196E6;
    sub_2B538();
    T0 = 0x18;
    XAR0 = AR5;
    sub_2A796();
    AR1 = 2;
    T2 += 1;
    AR6 += 0xc;
    || TC1 = (T2 < AR1);
    XAR5 = AR0;
    if (TC1) goto loc_2B148;
    AR0 -= 0x18;
    || AR1 = 1;
    T0 = 0x18;
    || T1 = T3;
    sub_2B566();
    AC1 = XAR7;
    AC0 = XAR6;
    AC0 -= AC1;
    AR2 = 0x30;
    || AR1 = AC0;
    TC1 = (AR1 >= AR2);
    if (TC1) goto loc_2B1AF;
    T0 = 0x30;
    T0 -= AR1;
    XAR0 = AR5;
    XAR1 = AR6;
    sub_2B5D4();
loc_2B1AF:
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x0002B1B9 sub_2B1B9 | 35B | lifted | callers(1): sub_16DB0 */
void sub_2B1B9(void)
{
    PUSH(XAR5);
    SP += -0x48;
    XAR5 = AR0;
    XAR0 = SP[0x0];
    sub_2B133();
    XAR1 = SP[0x0];
    T0 = 0x48;
    XAR0 = AR5;
    || T1 = 0xc;
    sub_2B505();
    SP += 0x48;
    XAR5 = POP();
    return;
}

/* @@ 0x0002B1DC sub_2B1DC | 77B | lifted | callers(1): sub_27C6E */
void sub_2B1DC(void)
{
    PUSH(T3); PUSH(T2);
    XAR3 = &word_18C9E;
    BRC0 = 0xe;
    SMUL = 1;
    T2 = 0;
    BLOCK_REPEAT(BRC + 1, loc_2B21C)  /* loop through loc_2B21C */
    || FRCT = 1;
    AC0 = dbl(*AR1++);
    if (AC0 == 0) goto loc_2B21C;
    AC1 = (*AR3-- << 16);
    || AR2 = T1;
    T2 = -EXP(AC0);
    if (AC0 != 0) AC0 = MANT(AC0);
    AC1 = rnd(AC1 + *AR3++ * AC0);
    || T2 += T1;
    TC1 = (T2 >> SP[0]) & 1;
    AR3++;
    || T2 += 1;
    AC2 = (*AR3-- << 16);
    || T3 = HI(AC1);
    AC2 = rnd(AC2 + AC0 * T3);
    || T2 = T2 >> 1;
    if (TC1) AC2 = rnd(*(AR3 + 2) * AC2);
    T2 -= T0;
    AC0 = AC2 << T2;
loc_2B21C:
    *AR0++ = rnd(HI(AC0));
    || T2 = 0;
    SMUL = 0;
    FRCT = 0;
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x0002B229 sub_2B229 | 77B | lifted | callers(1): sub_27C6E */
void sub_2B229(void)
{
    PUSH(T3); PUSH(T2);
    SP += -5;
    dbl(SP[0x0]) = XAR1;
    dbl(SP[0x2]) = XAR2;
    XAR1 = XAR0;
    AC1 = 0x2000;
    BRC0 = 0xf;
    AC2 = dbl(SP[0x2]);
    || FRCT = 1;
    XAR2 = dbl(SP[0x0]);
    || M40 = 1;
    T1 = 0x10;
    T2 = 6;
    BRC1 = T2;
    BLOCK_REPEAT(BRC + 1, loc_2B268)  /* loop through loc_2B268 */
    XAR3 = AC2;
    || AC2 += 1;
    BLOCK_REPEAT(BRC + 1, loc_2B25D)  /* loop through loc_2B25D */
    || AC0 = AC1;
    AC3 = *POSTADD(AR3, T1) * *AR2++;
loc_2B25D:
    AC0 += (AC3 >> 3);
    AC0 = AC0 << 2;
    XAR2 = dbl(SP[0x0]);
    || AC0 = SAT(AC0);
loc_2B268:
    *AR1++ = HI(AC0);
    || BRC1 = T2;
    M40 = 0;
    FRCT = 0;
    SP += 5;
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x0002B276 sub_2B276 | 141B | lifted | callers(1): sub_27841 */
void sub_2B276(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR6);
    SP += -0x3b;
    XAR3 = XAR0;
    T2 = T1;
    T3 = T0;
    dbl(SP[0x38]) = XAR0;
    || TC1 = (T2 < T3);
    if (!TC1) T2 = T3;
    AR1 = *AR3;
    SP[0x0] = AR1;
    || AR1 = 2;
    TC1 = (T2 < AR1);
    if (TC1) goto loc_2B2AA;
    XAR0 = SP[0x1];
    XAR1 = (AR3 + 1);
    T0 = T2 - 1;
    sub_281F5();
    || T1 = 1;
loc_2B2AA:
    T0 = T3;
    XAR3 = &word_19540;
    AR5 = *(AR3 + T0);
    AR1 = AR5;
    AR1 = AR1 >> 1;
    AC0 = AR1;
    if (T3 <= 0) goto loc_2B2F5;
    AR1 = T3 - 1;
    BRC0 = AR1;
    XAR3 = dbl(SP[0x38]);
    SMUL = 1;
    AR1 = T2 - 1;
    BLOCK_REPEAT(BRC + 1, loc_2B2F0)  /* loop through loc_2B2F0 */
    || FRCT = 1;
    BRC1 = AR1;
    XAR2 = SP[0x0];
    || AC2 = 0;
    XAR4 = &word_18CB4;
    AC1 = 0x40;
    || BLOCK_REPEAT(BRC + 1, loc_2B2EC)  /* loop through loc_2B2EC */
    AC3 = AC1 >> 7;
    T0 = AC3 & 0x1ff;
    || AC1 += AC0;
loc_2B2EC:
    AC2 = AC2 + *AR2++ * *(AR4 + T0);
loc_2B2F0:
    *AR3++ = rnd(HI(saturate(AC2)));
    || AC0 += AR5;
loc_2B2F5:
    SMUL = 0;
    FRCT = 0;
    SP += 0x3b;
    XAR6 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x0002B303 sub_2B303 | 110B | lifted | callers(2): sub_22BEB, sub_22FE6 */
void sub_2B303(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    T2 = T1;
    T1 = T0;
    XAR5 = AR2;
    || AR2 = T2;
    T2 = T1 - 6;
    AC0 = 0x3e;
    AC0 = AC0 << T2;
    T3 = AC0;
    XAR4 = AR1;
    || TC1 = (AR3 < T3);
    XAR1 = AR5;
    if (TC1) goto loc_2B35F;
    AR2 = AC0;
    TC1 = (AR3 == AR2);
    if (TC1) goto loc_2B34F;
    AC0 = 0x3f;
    AC0 = AC0 << T2;
    AR2 = AC0;
    TC1 = (AR3 == AR2);
    || T0 = 0;
    if (!TC1) *AR0 = 0;
    if (TC1) *AR0 = 3;
    *AR4 = 0;
    *AR1 = 0;
    goto loc_2B36B;
loc_2B34F:
    *AR4 = 0x4000;
    *AR0 = 2;
    T0 = 0x6014;
    *AR1 = 0xe;
    goto loc_2B36B;
loc_2B35F:
    *AR0 = 1;
    XAR0 = AR4;
    || T0 = AR3;
    sub_294E6();
loc_2B36B:
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x0002B371 sub_2B371 | 90B | lifted | callers(1): sub_22BEB */
void sub_2B371(void)
{
    PUSH(T2);
    SP += -4;
    XAR4 = &word_16FB0;
    dbl(SP[0x0]) = XAR0;
    XAR1 = &word_187C4;
    AR3 = 1;
    || T2 = T1;
    AR2 = 5;
    || T1 = T0;
    XAR0 = SP[0x2];
    || T0 = 1;
    sub_2931F();
    T1 = 0xf;
    T0 = T2;
    || AR0 = 5;
    sub_2410F();
    AC0 = (SP[0x2] << 16);
    || HI(AC1) = T0;
    AC0 = AC0 << 0;
    AC0 -= AC1;
    AR2 = 0x7800;
    || AR1 = HI(AC0);
    TC1 = (AR1 >= AR2);
    if (TC1) goto loc_2B3BF;
    AR1 = -0x7800;
    || AC0 = AR1;
    AC0 = max(AR1, AC0);
    SP[0x2] = AC0;
    goto loc_2B3C3;
loc_2B3BF:
    SP[0x2] = 0x77ff;
loc_2B3C3:
    T0 = SP[0x2];
    SP += 4;
    T2 = POP();
    return;
}

/* @@ 0x0002B3CB sub_2B3CB | 85B | lifted | callers(1): sub_28756 */
void sub_2B3CB(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    T3 = 0;
    if (T1 <= 0) goto loc_2B414;
    AR3 = T1 - 1;
    BRC0 = AR3;
    AC3 = (0x7fff << 16);
    ST1_55 |= 0x240;
    T2 = 0;
    AR5 = T0 - 1;
    XAR4 = AR1;
    || AR2 -= T0;
    T0 = AR2;
    T0 -= 1;
    CSR = AR5;
    AC3 = AC3 | 0xffff;
    || BLOCK_REPEAT(BRC + 1, loc_2B410)  /* loop through loc_2B410 */
    XAR3 = AR0;
    || AC1 = 0;
    AC0 = (*AR4++ - *AR3++) << 16;
    || REPEAT(CSR + 1)  /* next instruction */
    SQDST(*AR4++, *AR3++, AC0, AC1);  /* AC1 += HI(AC0)^2; AC0 = (*AR4++ - *AR3++) << 16 */
    AC3 = min(AC1, AC3);
    || CSR = AR5;
    if (!CARRY) T3 = T2;
loc_2B410:
    POSTADD(AR4, T0;
    || T2 += 1;
loc_2B414:
    FRCT = 0;
    SATD = 0;
    T0 = T3;
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x0002B420 sub_2B420 | 67B | lifted | callers(1): sub_250C6 */
void sub_2B420(void)
{
    PUSH(T2);
    PUSH(XAR5);
    SP += -1;
    XAR5 = AR0;
    || T2 = T1;
    sub_2A937();
    if (T0 == 0) goto loc_2B451;
    AR2 = 1;
    AR1 = T0 - 1;
    TC1 = ((uint)AR2 >= AR1);
    if (!TC1) *AR5 = -0x5a;
    if (!TC1) T0 = 0;
    if (!TC1) goto loc_2B45B;
    AC0 = (0x800 << 16);
    || HI(AC1) = T2;
    AC0 += AC1;
    T2 = HI(AC0);
loc_2B451:
    T0 = T2;
    sub_2A9F6();
    *AR5 = T0;
    || T0 = 1;
loc_2B45B:
    SP += 1;
    XAR5 = POP();
    T2 = POP();
    return;
}

/* @@ 0x0002B463 sub_2B463 | 59B | lifted | callers(1): sub_22BEB */
void sub_2B463(void)
{
    AC2 = (-0x5556 << 16);
    AC2 = AC2 | 0xaaaa;
    AC2 &= AC0;
    if (AC2 == 0) goto loc_2B499;
    if (T0 <= 0) goto loc_2B490;
    AC0 = (-0x5556 << 16);
    AC0 = AC0 | 0xaaaa;
    AC0 &= AC1;
    if (AC0 == 0) goto loc_2B490;
    HI(AC0) = T1;
    AC1 = AC0 << 8;
    HI(AC0) = T0;
    AC0 -= AC1;
loc_2B489:
    AC0 = (ulong)AC0 >> 16;
    *AR0 = AC0;
    goto locret_2B49C;
loc_2B490:
    HI(AC0) = T1;
    AC0 = AC0 << 8;
    goto loc_2B489;
    || AC0 = AC0 >> 1;
loc_2B499:
    *AR0 = 0;
locret_2B49C:
    return;
}

/* @@ 0x0002B49E sub_2B49E | 19B | lifted | callers(3): sub_285CD, sub_28689, sub_29252 */
void sub_2B49E(void)
{
    SP += -1;
    SP[0x0] = T0;
    T1 -= 1;
    CSR = T1;
    REPEAT(CSR + 1)  /* next instruction */
    AC0 = SUBC(AC0, SP[0x0]);  /* divide step */
    SP += 1;
    T0 = AC0;
    return;
}

/* @@ 0x0002B4B1 sub_2B4B1 | 34B | lifted | callers(2): sub_285CD, sub_291D3 */
void sub_2B4B1(void)
{
    HI(AC1) = T0;
    XAR3 = &sub_20000;
    AC1 = AC1 << 1;
    HI(AC0) = AR0;
    AC1 -= AC0;
    AC0 = XAR3;
    AC0 += AC1;
    || FRCT = 1;
    AC0 = T1 * AC0;
    || T1 = 0xe;
    T1 -= AR1;
    AC0 = AC0 << T1;
    T0 = HI(AC0);
    FRCT = 0;
    return;
}

/* @@ 0x0002B4D3 sub_2B4D3 | 50B | lifted | callers(1): sub_269B9 */
void sub_2B4D3(void)
{
    XAR3 = AR0;
    POSTADD(AR3, T0;
    AC1 = XAR3;
    if (T1 <= 0) goto locret_2B503;
    AR2 = T1 - 1;
    BRC0 = AR2;
    BLOCK_REPEAT(BRC + 1, loc_2B501)  /* loop through loc_2B501 */
    AC0 = XAR0;
    AC2 = AC0 | 0;
    TC1 = ((uint)AC2 >= AC1);
    if (TC1) goto loc_2B501;
loc_2B4F1:
    XAR3 = AC0;
    *POSTADD(AR3, T1) = *AR1++;
    AC0 = XAR3;
    AC2 = AC0 | 0;
    TC1 = ((uint)AC2 < AC1);
    if (TC1) goto loc_2B4F1;
loc_2B501:
    AR0++;
locret_2B503:
    return;
}

/* @@ 0x0002B505 sub_2B505 | 50B | lifted | callers(1): sub_2B1B9 */
void sub_2B505(void)
{
    XAR3 = AR1;
    POSTADD(AR3, T0;
    AC1 = XAR3;
    if (T1 <= 0) goto locret_2B535;
    AR2 = T1 - 1;
    BRC0 = AR2;
    BLOCK_REPEAT(BRC + 1, loc_2B533)  /* loop through loc_2B533 */
    AC0 = XAR1;
    AC2 = AC0 | 0;
    TC1 = ((uint)AC2 >= AC1);
    if (TC1) goto loc_2B533;
loc_2B523:
    XAR3 = AC0;
    *AR0++ = *POSTADD(AR3, T1);
    AC0 = XAR3;
    AC2 = AC0 | 0;
    TC1 = ((uint)AC2 < AC1);
    if (TC1) goto loc_2B523;
loc_2B533:
    AR1++;
locret_2B535:
    return;
}

/* @@ 0x0002B538 sub_2B538 | 44B | lifted | callers(1): sub_2B133 */
void sub_2B538(void)
{
    AR2 = AR1;
    || AC1 = T0;
    if (AR1 <= 0) goto loc_2B55E;
    || AC0 = 0;
    AR1 -= 1;
    AC2 = 1;
    || BRC0 = AR1;
    AC3 = *AR0++;
    || AC2 = AC2 << T1;
    BLOCK_REPEAT(BRC + 1, loc_2B55A)  /* loop through loc_2B55A */
    || AC2 -= 1;
    AC3 &= AC1;
    T0 = POPCOUNT(AC3 & AC2); TC1 = T0 & 1;
    AR1 = T0 & 1;
    || AC0 = AC0 << 1;
loc_2B55A:
    AC3 = *AR0++;
    || AC0 |= AR1;
loc_2B55E:
    T0 = AR2;
    AC1 = AC1 << T0;
    return;
}

/* @@ 0x0002B564 sub_2B564 | 2B | lifted | callers(0):  */
void sub_2B564(void)
{
    || AC0 |= AC1;
}

/* @@ 0x0002B566 sub_2B566 | 45B | lifted | callers(2): sub_26766, sub_2B133 */
void sub_2B566(void)
{
    AR0--;
    || if (T0 <= 0) goto locret_2B591;
    AR3 = T0 - 1;
    || AC0 = T1;
    AC0 = AC0 << 4;
    || BRC0 = AR3;
    AC1 = 0x3619;
    || T1 = AC0;
    BLOCK_REPEAT(BRC + 1, loc_2B58D)  /* loop through loc_2B58D */
    || AR2 = 0;
    AC0 = AC1 + T1 * 0xad;
    AR0++;
    || T1 = AC0;
    if (T1 < 0) AR4 = AR1 - *AR0;
loc_2B58D:
    if (T1 < 0) *AR0 = AR4;
locret_2B591:
    return;
}

/* @@ 0x0002B593 sub_2B593 | 45B | lifted | callers(2): sub_22BEB, sub_287E7 */
void sub_2B593(void)
{
    SP += -1;
    *AR0 = *AR1;
    AR2 = *(AR1 + 1);
    T0 = 0x38;
    *(AR0 + 1) = AR2;
    AR2 = *(AR1 + 2);
    *(AR0 + 2) = AR2;
    AC0 = dbl(*(AR1 + 4));
    dbl(*(AR0 + 4)) = AC0;
    AR2 = *(AR1 + 6);
    *(AR0 + 6) = AR2;
    AR2 = *(AR1 + 7);
    || AR1 += 8;
    *(AR0 + 7) = AR2;
    || AR0 += 0x8;  /* hidden in IDA */
    sub_2B5D4();
    SP += 1;
    return;
}

/* @@ 0x0002B5C0 sub_2B5C0 | 20B | lifted | callers(24): sub_22943, sub_22A89, sub_22FE6, sub_23560, sub_24BF4 */
void sub_2B5C0(void)
{
    if (T1 <= 0) goto loc_2B5CF;
    AR1 = T1 - 1;
    CSR = AR1;
    XAR3 = AR0;
    || REPEAT(CSR + 1)  /* next instruction */
    *AR3++ = T0;
loc_2B5CF:
    AR0 += T1;
    || return;
}

/* @@ 0x0002B5D4 sub_2B5D4 | 20B | lifted | callers(24): sub_20B31, sub_22BEB, sub_22F67, sub_23560, sub_23A2B */
void sub_2B5D4(void)
{
    if (T0 <= 0) goto loc_2B5E4;
    AR2 = T0 - 1;
    CSR = AR2;
    XAR3 = AR0;
    || REPEAT(CSR + 1)  /* next instruction */
    *AR3++ = *AR1++;
loc_2B5E4:
    POSTADD(AR0, T0;
    return;
}

/* @@ 0x0002B5E8 sub_2B5E8 | 35B | lifted | callers(5): sub_22BEB, sub_287E7, sub_291D3, sub_2931F, sub_29BCB */
void sub_2B5E8(void)
{
    PUSH(T2);
    PUSH(XAR5);
    SP += -1;
    XAR5 = AR0;
    || T2 = T0;
    XAR0 = dbl(*AR5);
    sub_2A7B2();
    XAR3 = dbl(*AR5);
    AR3 += T2;  /* hidden in IDA */
    || dbl(*AR5) = XAR3;
    SP += 1;
    XAR5 = POP();
    T2 = POP();
    return;
}

/* @@ 0x0002B60B sub_2B60B | 25B | lifted | callers(6): sub_22A89, sub_22FE6, sub_26B22, sub_285CD, sub_28756 */
void sub_2B60B(void)
{
    PUSH(XAR5);
    AR1 = T1;
    T1 = T0;
    XAR5 = AR0;
    || T0 = AR1;
    XAR0 = dbl(*AR5);
    sub_2A734();
    dbl(*AR5) = XAR0;
    XAR5 = POP();
    return;
}

/* @@ 0x0002B624 sub_2B624 | 11B | lifted | callers(4): sub_23CEF, sub_2668F, sub_26766, sub_2A0A7 */
void sub_2B624(void)
{
    AC2 = 1;
    AC2 = AC2 << T0;
    AC2 -= 1;
    T0 = POPCOUNT(AC0 & AC2); TC1 = T0 & 1;
    return;
}

/* @@ 0x0002B62F sub_2B62F | 5B | lifted | callers(3): sub_22A89, sub_22BEB, sub_22FE6 */
void sub_2B62F(void)
{
    dbl(*AR0) = XAR1;
    return;
}

