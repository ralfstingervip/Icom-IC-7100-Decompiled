/* @@ 0x00027F12 sub_27F12 | 119B | lifted | callers(1): sub_2AF19 */
void sub_27F12(void)
{
    PUSH(T3); PUSH(T2);
    XAR3 = AR2;
    || T2 = T0;
    XAR2 = AR1;
    || TC1 = (T1 < T2);
    XAR1 = AR3;
    if (TC1) goto loc_27F32;
    T3 = 0x6000;
    || T0 = T1;
    T2 = 0x2000;
    || T1 = T2;
    goto loc_27F40;
loc_27F32:
    XAR3 = AR2;
    T3 = 0x2000;
    XAR2 = AR1;
    T2 = 0x6000;
loc_27F40:
    AR4 = T0;
    T1 -= AR4;
    XAR1 = AR2;
    AR2++;
    XAR4 = AR3;
    || BRC0 = 0x80;
    FRCT = 0;
    AR3++;
    || BLOCK_REPEAT(BRC + 1, loc_27F7B)  /* loop through loc_27F7B */
    SATD = 0;
    AC0 = *(AR4 + 1) * T2 /* unsigned */;
    AC0 = AC0 >> 15;
    || FRCT = 1;
    AC0 = AC0 + *AR4 * T2;
    || FRCT = 0;
    AC1 = *(AR1 + 1) * T3 /* unsigned */;
    AC1 = AC1 >> 15;
    || FRCT = 1;
    AC1 = AC1 + *AR1 * T3;
    || FRCT = 0;
    AC1 = AC1 << T1;
    || SATD = 1;
    AR4 += 2;
    || AC0 += AC1;
loc_27F7B:
    AR1 += 0x2;  /* hidden in IDA */
    || dbl(*AR0++) = AC0;
    FRCT = 0;
    SATD = 0;
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x00027F89 sub_27F89 | 322B | lifted | callers(1): sub_2AF19 */
void sub_27F89(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR6);
    PUSH(XAR7);
    SP += -0xc;
    SMUL = 1;
    FRCT = 1;
    AC1 = 0;
    || HI(AC0) = T0;
    AC0 = 0x100 * AC0;
    AC0 = AC0 >> 4;
    AC3 = 0;
    T2 = HI(AC0);
    T2 += 1;
    T3 = 1;
    TC1 = (T3 < T2);
    if (TC1) AC3 += 1;
    T3 = T3 << 1;
    TC1 = (T3 < T2);
    if (TC1) AC3 += 1;
    T3 = T3 << 1;
    TC1 = (T3 < T2);
    if (TC1) AC3 += 1;
    T3 = T3 << 1;
    TC1 = (T3 < T2);
    if (TC1) AC3 += 1;
    T3 = T3 << 1;
    TC1 = (T3 < T2);
    if (TC1) AC3 += 1;
    AR2 += AC3;
    AC3 = -AC3;
    T3 = AR3;
    dbl(SP[0x0]) = AC0;
    || AC0 = AC0 >> 1;
    AC1 = AC1 | 0x8000;
    || AR5 = AR2;
    AC0 = dbl(AC0H);
    dbl(SP[0x2]) = XAR1;
    || AC0 += AC1;
    SP[0xa] = AC0;
    || AR6 = HI(AC0);
    if (T1 <= 0) goto loc_280BB;
    dbl(SP[0x4]) = XAR0;
    || T2 = T1;
    XAR4 = XAR0;
loc_27FFF:
    AR1 = SP[0xa];
    AC1 = dbl(SP[0x0]);
    || HI(AC2) = AR6;
    XAR3 = dbl(SP[0x2]);
    || AC2 |= AR1;
    AC2 += AC1;
    || AR7 = AR6;
    dbl(SP[0x8]) = AC2;
    || AC0 = AR7;
    AC0 = (ulong)AC0 << 1;
    || FRCT = 0;
    AR1 = 0x7f;
    || AR3 += AC0;
    dbl(ST0) = XAR3;
    || SMUL = 0;
    AR6 = HI(AC2);
    AC0 = SP[0xa];
    || AR6 = min(AR1, AR6);
    T0 = BFXTR(0xfffe, AC0);
    AC0 = *(AR3 + 1) * T0 /* unsigned */;
    AC0 = AC0 >> 15;
    || FRCT = 1;
    AC0 = AC0 + *AR3 * T0;
    || FRCT = 0;
    AC2 = dbl(*AR3) - AC0;
    T0 = AC3;
    AC2 = AC2 << T0;
    AR1 = SP[0x9];
    || AC0 = AR6;
    T0 = AR1;
    SP[0xa] = AR1;
    || T0 = (ulong)T0 >> 1;
    XAR1 = dbl(SP[0x2]);
    || AC0 = (ulong)AC0 << 1;
    AR1 += AC0;
    AC0 = *(AR1 + 1) * T0 /* unsigned */;
    AC0 = AC0 >> 15;
    || FRCT = 1;
    AC0 = AC0 + *AR1 * T0;
    || FRCT = 0;
    M40 = 1;
    T0 = AC3;
    AC0 = AC0 << T0;
    AC2 += AC0;
    || AR1 = AR6;
    AR1 -= AR7;
    || AR2 = 2;
    TC1 = (AR1 < AR2);
    if (TC1) goto loc_28085;
    || AR1 -= 2;
    BRC0 = AR1;
    AR3 += 2;
    BLOCK_REPEAT(BRC + 1, loc_28083)  /* loop through loc_28083 */
    AC1 = dbl(*AR3++);
    AC1 = AC1 << T0;
loc_28083:
    AC2 += AC1;
loc_28085:
    AR7 = AR5;
    T0 = -EXP(AC2);
    AC0 = MANT(AC2);
    AR1 = -0x3b;
    || AR7 += T0;
    TC1 = (AR7 < AR1);
    M40 = 0;
    *AR4 = -0x7800;
    if (TC1) goto loc_280B1;
    || T0 = HI(AC0);
    if (T0 == 0) goto loc_280B1;
    T1 = AR7 + 0x1e;
    sub_2410F();
    || AR0 = 5;
    AR1 = T3;
    AR1 += T0;
    *AR4 = AR1;
loc_280B1:
    T2 -= 1;
    AR4++;
    || AR1 += 1;
    if (T2 != 0) goto loc_27FFF;
loc_280BB:
    SMUL = 0;
    FRCT = 0;
    SP += 0xc;
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x000280CB sub_280CB | 131B | lifted | callers(1): sub_2AF19 */
void sub_280CB(void)
{
    PUSH(T3); PUSH(T2);
    AR2 = 0x3333;
    T1 = *AR1;
    || TC1 = (AR2 < T0);
    if (TC1) goto loc_2812F;
    AR2 = 0x199a;
    TC1 = (AR2 < T0);
    if (TC1) goto loc_280F1;
    AR2 = 0x1111;
    TC1 = (AR2 < T0);
    AR2 = 2;
    if (TC1) AR2 = 1;
    goto loc_280F3;
loc_280F1:
    AR2 = 0;
loc_280F3:
    AR3 = AR2 + 1;
    HI(AC0) = AR3;
    AC1 = (-0x3334 << 16);
    AC1 = (ulong)AC1 << 0;
    AC0 = T0 * AC0;
    AC0 = AC0 << 16;
    AC0 = AC0 - T1 * AC1;
    AR4 = HI(AC0);
    AR0 += AR2;
    || FRCT = 1;
    XAR3 = (AR0 + 1);
    BRC0 = AR2;
    HI(AC1) = T0;
    SATD = 1;
    AC3 = -0x1e00 * AC1;
    BLOCK_REPEAT(BRC + 1, loc_2812B)  /* loop through loc_2812B */
    AC1 = (*AR3-- << 16);
    AC1 += AC3;
    T3 = *AR0;
    || T2 = HI(AC1);
    TC1 = (T3 >= T2);
    AR4 -= T0;
loc_2812B:
    if (!TC1) *AR0-- = T2;
loc_2812F:
    AC0 = (-0x199a << 16);
    FRCT = 0;
    || AC1 = (ulong)AC0 << 0;
    AC0 = (-0x3334 << 16);
    SATD = 0;
    || AC0 = (ulong)AC0 << 0;
    AC0 = T0 * AC0;
    AC0 = AC0 >> 3;
    AC0 = AC0 + AC1 * T1;
    T3 = POP(); T2 = POP();
    *AR1 = HI(AC0);
    || return;
}

/* @@ 0x0002814E sub_2814E | 32B | lifted | callers(1): sub_2AF19 */
void sub_2814E(void)
{
    if (T0 <= 0) goto loc_2816A;
    AR1 = T0 - 1;
    BRC0 = AR1;
    SATD = 1;
    AR1 = 0x77ff;
    || BLOCK_REPEAT(BRC + 1, loc_28168)  /* loop through loc_28168 */
    AR2 = 0xaa;
    AR2 += *AR0;
    AR2 = min(AR1, AR2);
loc_28168:
    *AR0++ = AR2;
loc_2816A:
    SATD = 0;
    return;
}

/* @@ 0x0002816E sub_2816E | 32B | lifted | callers(1): sub_282AA */
void sub_2816E(void)
{
    AC0 = 0;
    if (T0 <= 0) goto loc_28185;
    AR1 = T0 - 1;
    BRC0 = AR1;
    AC1 = dbl(*AR0++);
    BLOCK_REPEAT(BRC + 1, loc_28180)  /* loop through loc_28180 */
    AC1 = abs(AC1);
loc_28180:
    AC1 = dbl(*AR0++);
    || AC0 = max(AC1, AC0);
loc_28185:
    T0 = -EXP(AC0);
    AC0 = MANT(AC0);
    if (AC0 == 0) T0 = 0;
    return;
}

/* @@ 0x0002818E sub_2818E | 35B | lifted | callers(2): sub_27C6E, sub_2A1F8 */
void sub_2818E(void)
{
    if (T0 <= 0) goto loc_281AB;
    || FRCT = 1;
    AR2 = T0 - 1;
    SMUL = 1;
    BRC0 = AR2;
    XAR2 = XAR1;
    AC0 = SQ(*AR1++);
    || BLOCK_REPEAT(BRC + 1, loc_281A5)  /* loop through loc_281A5 */
    AC0 = AC0 + SQ(*AR1++);
loc_281A5:
    AC0 = SQ(*AR1++);
    || dbl(*AR0++) = AC0;
loc_281AB:
    SMUL = 0;
    FRCT = 0;
    return;
}

/* @@ 0x000281B1 sub_281B1 | 34B | lifted | callers(0):  */
void sub_281B1(void)
{
    PUSH(T2);
    if (T1 == 0) goto loc_281CB;
    if (T0 <= 0) goto loc_281CF;
    AR2 = T0 - 1;
    BRC0 = AR2;
    BLOCK_REPEAT(BRC + 1, loc_281C7)  /* loop through loc_281C7 */
    T2 = -T1;
    AC0 = *AR1++;
    AC0 = AC0 << T2;
loc_281C7:
    *AR0++ = AC0;
    goto loc_281CF;
loc_281CB:
    sub_2B5D4();
loc_281CF:
    T2 = POP();
    return;
}

/* @@ 0x000281D3 sub_281D3 | 34B | lifted | callers(1): sub_2821D */
void sub_281D3(void)
{
    AR2 = 0;
    if (T0 <= 0) goto loc_281E8;
    AR1 = T0 - 1;
    BRC0 = AR1;
    AR1 = *AR0++;
    BLOCK_REPEAT(BRC + 1, loc_281E4)  /* loop through loc_281E4 */
    AR1 = abs(AR1);
loc_281E4:
    AR1 = *AR0++;
    || AR2 = max(AR1, AR2);
loc_281E8:
    HI(AC0) = AR2;
    T1 = 0;
    if (AC0 != 0) T1 = EXP(AC0);
    T0 = -T1;
    return;
}

/* @@ 0x000281F5 sub_281F5 | 40B | lifted | callers(2): sub_2821D, sub_2B276 */
void sub_281F5(void)
{
    SP += -1;
    if (T1 == 0) goto loc_28215;
    AR2 = 2;
    AC0 = (*AR1++ << 16);
    || TC1 = (T0 < AR2);
    if (TC1) goto loc_28210;
    AR2 = T0 - 2;
    CSR = AR2;
    REPEAT(CSR + 1)  /* next instruction */
    AC0 = (*AR1++ << 16);
    || *AR0++ = HI((AC0 << T1));
loc_28210:
    *AR0++ = HI((AC0 << T1));
    goto loc_28219;
loc_28215:
    sub_2B5D4();
loc_28219:
    SP += 1;
    return;
}

/* @@ 0x0002821D sub_2821D | 45B | lifted | callers(3): sub_2613C, sub_27D85, sub_2A24D */
void sub_2821D(void)
{
    PUSH(T3); PUSH(T2);
    SP += -3;
    XAR4 = XAR0;
    XAR3 = XAR1;
    dbl(SP[0x0]) = XAR2;
    XAR0 = XAR3;
    sub_281D3();
    || T3 = T0;
    T2 = T0;
    XAR1 = XAR3;
    XAR0 = XAR4;
    T0 = T3;
    sub_281F5();
    || T1 = -T2;
    XAR3 = dbl(SP[0x0]);
    AR1 = T2 + *AR3;
    *AR3 = AR1;
    SP += 3;
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x0002824A sub_2824A | 40B | lifted | callers(2): sub_21A7C, sub_28272 */
void sub_2824A(void)
{
    AR2 = 2;
    AC0 = *AR0++;
    || TC1 = (T0 < AR2);
    AR3 = 0;
    if (TC1) goto loc_2826C;
    AR4 = T0 - 2;
    BRC0 = AR4;
    AC1 = *AR0++;
    || AR2 = 1;
    BLOCK_REPEAT(BRC + 1, loc_28268)  /* loop through loc_28268 */
    AC0 = max(AC1, AC0);
    if (!CARRY) AR3 = AR2;
loc_28268:
    AC1 = *AR0++;
    || AR2 += 1;
loc_2826C:
    T0 = AR3;
    AR1 = AC0;
    return;
}

/* @@ 0x00028272 sub_28272 | 28B | lifted | callers(3): sub_24804, sub_255A7, sub_255EB */
void sub_28272(void)
{
    AR2 = 2;
    AC0 = *AR0++;
    || TC1 = (T0 < AR2);
    if (TC1) goto loc_2826C;
    AR4 = T0 - 2;
    CSR = AR4;
    AC1 = *AR0++;
    REPEAT(CSR + 1)  /* next instruction */
    AC1 = *AR0++;
    || AC0 = max(AC1, AC0);
    T0 = AC0;
    return;
}

/* @@ 0x0002828E sub_2828E | 28B | lifted | callers(2): sub_253D6, sub_282AA */
void sub_2828E(void)
{
    if (AR2 <= 0) goto loc_282A6;
    AR2 -= 1;
    BRC0 = AR2;
    T1 -= T0;
    SATD = 1;
    AC1 = dbl(*AR1++);
    BLOCK_REPEAT(BRC + 1, loc_282A3)  /* loop through loc_282A3 */
    AC1 = dbl(*AR1++);
    || AC0 = AC1 << T1;
loc_282A3:
    *AR0++ = rnd(HI(saturate(AC0)));
loc_282A6:
    SATD = 0;
    return;
}

/* @@ 0x000282AA sub_282AA | 33B | lifted | callers(6): sub_20FDC, sub_213DB, sub_21602, sub_245B8, sub_24804 */
void sub_282AA(void)
{
    PUSH(XAR5);
    XAR4 = XAR1;
    XAR5 = XAR0;
    XAR3 = XAR2;
    XAR0 = XAR4;
    sub_2816E();
    || AR2 = T0;
    XAR1 = XAR4;
    XAR0 = XAR5;
    sub_2828E();
    || T1 = 0;
    AR1 = T0 + *AR3;
    *AR3 = AR1;
    XAR5 = POP();
    return;
}

/* @@ 0x000282CB sub_282CB | 48B | lifted | callers(1): sub_213DB */
void sub_282CB(void)
{
    AR1 = 2;
    AC0 = dbl(*AR0);
    || TC1 = (T0 < AR1);
    AR2 = 0;
    if (TC1) goto loc_282F7;
    AR3 = T0 - 2;
    BRC0 = AR3;
    AR0 += 2;
    AR1 = 1;
    BLOCK_REPEAT(BRC + 1, loc_282F5)  /* loop through loc_282F5 */
    AC1 = dbl(*AR0);
    TC1 = (AC0 >= AC1);
    if (!TC1) AC0 = dbl(*AR0);
    AR0 += 2;
    if (!TC1) AR2 = AR1;
loc_282F5:
    AR1 += 1;
loc_282F7:
    T0 = AR2;
    return;
}

/* @@ 0x000282FB sub_282FB | 22B | lifted | callers(1): sub_2613C */
void sub_282FB(void)
{
    if (T0 <= 0) goto locret_2830F;
    T1 -= AR2;
    AR2 = T0 - 1;
    CSR = AR2;
    AC1 = (*AR1++ << 16);
    || REPEAT(CSR + 1)  /* next instruction */
    AC1 = (*AR1++ << 16);
    || *AR0++ = HI(saturate((AC1 << T1)));
locret_2830F:
    return;
}

/* @@ 0x00028311 sub_28311 | 22B | lifted | callers(4): sub_223F0, sub_24674, sub_26048, sub_27D85 */
void sub_28311(void)
{
    if (T0 <= 0) goto locret_28325;
    T1 -= AR2;
    AR2 = T0 - 1;
    CSR = AR2;
    AC1 = (*AR1++ << 16);
    || REPEAT(CSR + 1)  /* next instruction */
    AC1 = (*AR1++ << 16);
    || *AR0++ = HI((AC1 << T1));
locret_28325:
    return;
}

/* @@ 0x00028327 sub_28327 | 17B | lifted | callers(4): sub_21A7C, sub_21B63, sub_25824, sub_29717 */
void sub_28327(void)
{
    AC0 = 0;
    if (T0 <= 0) goto locret_28336;
    AR1 = T0 - 1;
    CSR = AR1;
    REPEAT(CSR + 1)  /* next instruction */
    AC0 += *AR0++;
locret_28336:
    return;
}

/* @@ 0x00028338 sub_28338 | 37B | lifted | callers(2): sub_2613C, sub_29717 */
void sub_28338(void)
{
    AR2 = 2;
    FRCT = 1;
    HI(AC0) = T1;
    || SMUL = 1;
    TC1 = (T0 < AR2);
    AC1 = *AR1++ * AC0;
    if (TC1) goto loc_28355;
    AR2 = T0 - 2;
    CSR = AR2;
    REPEAT(CSR + 1)  /* next instruction */
    AC1 = *AR1++ * AC0;
    || *AR0++ = HI(AC1);
loc_28355:
    SMUL = 0;
    FRCT = 0;
    *AR0++ = HI(AC1);
    return;
}

/* @@ 0x0002835D sub_2835D | 38B | lifted | callers(1): sub_28FF2 */
void sub_2835D(void)
{
    PUSH(T2);
    AR4 = 0;
    FRCT = 1;
    SMUL = 1;
    T0 -= 1;
    TC1 = (T0 < AR4);
    AC1 = *AR1++ * T1;
    if (TC1) goto loc_2837B;
    CSR = T0;
    T2 = AR2;
    T2 -= AR3;
    REPEAT(CSR + 1)  /* next instruction */
    *AR0++ = HI((AC1 << T2));  /* hidden in IDA */
    || AC1 = *AR1++ * T1;
loc_2837B:
    FRCT = 0;
    SMUL = 0;
    T2 = POP();
    return;
}

/* @@ 0x00028383 sub_28383 | 27B | lifted | callers(1): sub_2AEBF */
void sub_28383(void)
{
    SP += -1;
    AC0 = 0;
    if (T0 <= 0) goto loc_28394;
    AR1 = T0 - 1;
    CSR = AR1;
    REPEAT(CSR + 1)  /* next instruction */
    AC0 += *AR0++;
loc_28394:
    sub_2400E();
    T0 = AC0;
    SP += 1;
    return;
}

/* @@ 0x0002839E sub_2839E | 450B | lifted | callers(1): sub_28560 | strings: 1.00-0000 */
void sub_2839E(void)
{
    XAR3 = &word_184DC;
    BRC0 = 0xf;
    || PUSH(T3); PUSH(T2);
    AR0 += 0xf;
    || T2 = T0;
    T0 = T1 - 6;
    || PUSH(XAR5);
    AR2 += 0xf;
    || PUSH(XAR6);
    AR1 += 0xf;
    || PUSH(XAR7);
    SP += -0x66;
    dbl(SP[0x60]) = AC0;
    || FRCT = 1;
    AR6 = *(AR3 + T0);
    || AC0 = 1;
    AC0 = AC0 << T2;
    || AR3 = 7;
    XAR4 = T0;
    || TC1 = (T1 >= AR3);
    if (!TC1) AR7 = 4;
    XAR5 = SP[0x40];
    || T0 = AC0;
    if (TC1) AR7 = 2;
    XAR3 = SP[0x0];
    || BLOCK_REPEAT(BRC + 1, loc_28449)  /* loop through loc_28449 */
    AC0 = (0x7fff << 16);
    AC0 -= (*AR0 << 16);
    AC1 = (0x7fff << 16);
    || AC0 = SQ(AC0);
    AC0 = *AR2 * AC0;
    AC2 = (*AR1 << 16);
    || AC0 = AC0 >> 4;
    AC3 = SQ(*AR0);
    || dbl(*AR3++) = AC0;
    AC0 = (0x7fff << 16);
    || AC1 -= AC2;
    AC0 = AC0 | 0xffff;
    AC2 = AC0 << 0;
    AC1 = SQ(AC1);
    AC0 -= AC3;
    T3 = HI(AC0);
    || AC3 = AC3 >> 16;
    AC0 = T3 * AC1;
    AC0 = AC0 >> 17;
    AC3 += AC0;
    AC0 = AC3 << 16;
    AC0 = *AR2 * AC0;
    AC0 = AC0 >> 4;
    AC1 = SQ(*AR0--);
    || dbl(*AR4++) = AC0;
    AC2 -= AC1;
    T1 = HI(AC2);
    || AC1 = AC1 >> 16;
    AC0 = SQ(*AR1);
    AC0 = T1 * AC0;
    AC0 = AC0 >> 17;
    AC1 += AC0;
    AC0 = AC1 << 16;
    AC0 = *AR2-- * AC0;
    AR1--;
    || AC0 = AC0 >> 4;
loc_28449:
    dbl(*AR5++) = AC0;
    AC0 = (0x7fff << 16);
    AC0 = AC0 | 0xffff;
    dbl(SP[0x62]) = AC0;
    || AR1 = 0;
    if (AR6 <= 0) goto loc_284A7;
    AR3 = AR6 - 1;
    BRC0 = AR3;
    XAR2 = &word_184E4;
    AR4 = -1;
    T1 = 2;
    BRC1 = 0xf;
    T3 = T0;
    T0 = 2;
    BLOCK_REPEAT(BRC + 1, loc_284A3)  /* loop through loc_284A3 */
    AC2 = dbl(*AR2);
    || AR2 += AR7;  /* hidden in IDA */
    XAR0 = T0;
    XAR5 = SP[0x40];
    BLOCK_REPEAT(BRC + 1, loc_28496)  /* loop through loc_28496 */
    || AC3 = 0;
    AR3 = AC2 & 3;
    || AC2 = AC2 >> 2;
    AC1 = dbl(*AR0++);
    || TC1 = (AR3 == T1);
    if (!TC1) AC1 = dbl(*AR5);
loc_28496:
    POSTADD(AR5, T0;
    || AC3 += AC1;
    TC1 = (AC3 >= AC0);
    || AR4 += 1;
    if (!TC1) AR1 = AR4;
loc_284A3:
    if (!TC1) AC0 = AC3;
loc_284A7:
    dbl(SP[0x62]) = AC0;
    AR2 = 4;
    TC1 = (T2 == AR2);
    if (TC1) goto loc_284D7;
    AR2 = 5;
    TC1 = (T2 == AR2);
    if (TC1) goto loc_284CF;
    AR2 = 6;
    TC1 = (T2 == AR2);
    XAR2 = &word_182D4;
    if (TC1)  /* next instruction */
    XAR2 = &word_18254;
    goto loc_284DD;
loc_284CF:
    XAR2 = &word_18214;
    goto loc_284DD;
loc_284D7:
    XAR2 = &word_181F4;
loc_284DD:
    AC1 = 0x5555;
    AC0 = dbl(SP[0x60]);
    AC0 &= AC1;
    dbl(SP[0x60]) = AC0;
    if (T3 <= 0) goto loc_28550;
    AR3 = T3 - 1;
    BRC0 = AR3;
    AR4 = 0;
    BRC1 = 0xf;
    BLOCK_REPEAT(BRC + 1, loc_2854C)  /* loop through loc_2854C */
    || T1 = 1;
    AR3 = *AR2;
    AC2 = AR3 & 0xffff;
    AC1 = dbl(SP[0x60]);
    || AC0 = AC2 | 0;
    XAR0 = SP[0x0];
    || AC0 ^= AC1;
    XAR5 = SP[0x40];
    || AC1 = AC0 << 2;
    AC1 &= AC0;
    AC0 = AC2 << 16;
    || AC3 = 0;
    AC0 = dbl(SP[0x60]);
    || AC1 |= AC0;
    AC0 = 0;
    || AC2 &= AC0;
    BLOCK_REPEAT(BRC + 1, loc_28538)  /* loop through loc_28538 */
    || AC2 |= AC1;
    AR3 = AC2 & 3;
    || AC2 = AC2 >> 2;
    AC1 = dbl(*AR0++);
    || TC1 = (AR3 == T1);
    if (!TC1) AC1 = dbl(*AR5);
loc_28538:
    POSTADD(AR5, T0;
    || AC3 += AC1;
    AC0 = AC3 - dbl(SP[0x62]);
    if (AC0 < 0) AR1 = AR6;
    if (AC0 < 0) dbl(SP[0x62]) = AC3;
    if (AC0 < 0) AR1 += AR4;
loc_2854C:
    AR2++;
    || AR4 += 1;
loc_28550:
    SP += 0x66;
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    AC0 = AR1;
    FRCT = 0;
    return;
}

/* @@ 0x00028560 sub_28560 | 109B | lifted | callers(1): sub_22FE6 */
void sub_28560(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR6);
    PUSH(XAR7);
    XAR7 = AR1;
    SP += -2;
    XAR5 = AR0;
    || AR1 = 1;
    dbl(SP[0x0]) = AC0;
    || TC1 = (T0 == AR1);
    T3 = SP[0x8];
    || T2 = T1;
    if (TC1) goto loc_28595;
    T1 = T2 - 7;
    AC0 = 0x40;
    AC0 = AC0 << T1;
    AC0 = 0;
    || AR6 = AC0;
    dbl(*AR7) = AC0;
    dbl(*AR5) = AC0;
    goto loc_285BF;
loc_28595:
    XAR0 = AR2;
    AC0 = dbl(SP[0x0]);
    XAR1 = AR3;
    || T0 = T2;
    XAR2 = AR4;
    || T1 = T3;
    sub_2839E();
    AR6 = AC0;
    T1 = T2;
    AC0 = dbl(SP[0x0]);
    || T0 = 1;
    XAR1 = AR7;
    || AR2 = T3;
    XAR0 = AR5;
    || AR3 = AR6;
    sub_2AFD2();
loc_285BF:
    SP += 2;
    XAR7 = POP();
    || T0 = AR6;
    XAR6 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x000285CD sub_285CD | 188B | lifted | callers(1): sub_28689 */
void sub_285CD(void)
{
    PUSH(T3); PUSH(T2);
    AR1 = 0xc;
    || T2 = AR1;
    AC0 = T1;
    AC0 = min(AR1, AC0);
    || PUSH(XAR5);
    PUSH(XAR6);
    || T3 = AC0;
    AC0 = 1;
    || PUSH(XAR7);
    SP += -8;
    dbl(SP[0x0]) = XAR4;
    || AC0 = AC0 << T3;
    SP[0x3] = AC0;
    || T1 -= T3;
    SP[0x2] = T1;
    if (T0 <= 0) goto loc_2867D;
    XAR7 = AR3;
    XAR5 = AR0;
    XAR6 = AR2;
    SP[0x4] = T0;
loc_28600:
    FRCT = 1;
    AC0 = *AR6 * T2;
    AC0 = AC0 >> 3;
    SP[0x5] = HI(AC0);
    AC0 = *AR7;
    AC0 = *AR5 - AC0;
    AC0 = AC0 << 16;
    AR1 = HI(AC0);
    AR1 = SP[0x5];
    || HI(AC1) = AR1;
    HI(AC0) = AR1;
    AC0 = AC0 >> 1;
    AC0 += AC1;
    AR3 = HI(AC0);
    AR2 = SP[0x3];
    if (AR3 < 0) goto loc_2863C;
    TC1 = (AR3 >= AR1);
    if (TC1) goto loc_28636;
    FRCT = 0;
    T0 = AR1;
    T1 = T3;
    sub_2B49E();
    goto loc_2863E;
loc_28636:
    T0 = AR2 - 1;
    goto loc_2863E;
loc_2863C:
    T0 = 0;
loc_2863E:
    XAR0 = dbl(SP[0x0]);
    ST0 = T0;
    || FRCT = 0;
    T1 = ST0;
    || T0 = T3;
    sub_2B60B();
    AR1 = SP[0x2];
    if (AR1 <= 0) goto loc_2865C;
    XAR0 = dbl(SP[0x0]);
    T1 = 0;
    || T0 = AR1;
    sub_2B60B();
loc_2865C:
    T1 = SP[0x5];
    AR0 = SP[0x3];
    T0 = ST0;
    || AR1 = T3;
    sub_2B4B1();
    AC0 = T0;
    AC0 += *AR7++;
    AC0 = AC0 << 16;
    *AR5++ = HI(AC0);
    SP[0x4] += -1;
    AR1 = SP[0x4];
    AR6++;
    if (AR1 != 0) goto loc_28600;
loc_2867D:
    SP += 8;
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x00028689 sub_28689 | 205B | lifted | callers(1): sub_28756 */
void sub_28689(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR6);
    PUSH(XAR7);
    SP += -6;
    XAR5 = AR1;
    || HI(AC0) = T1;
    dbl(SP[0x2]) = AC0;
    XAR6 = AR2;
    AC0 = dbl(SP[0x2]);
    || T1 = 5;
    XAR7 = AR0;
    || T2 = T0;
    dbl(SP[0x0]) = XAR3;
    || AC0 = AC0 >> 5;
    sub_2B49E();
    SP[0x4] = T0;
    AC0 = SP[0x4] * T2;
    AR1 = AC0;
    AC0 = dbl(SP[0x2]);
    || HI(AC1) = AR1;
    AC0 -= AC1;
    T3 = HI(AC0);
    if (T3 <= 0) goto loc_286F3;
    AR1 = T0;
    || AR2 = 8;
    TC1 = (AR1 >= AR2);
    T1 = AR1 + 1;
    if (TC1) goto loc_286DD;
    XAR3 = &word_16FA0;
    AR1 = *(AR3 + T0);
    goto loc_286E2;
loc_286DD:
    AR1 = word_16FAE;
loc_286E2:
    XAR4 = dbl(SP[0x0]);
    XAR2 = AR6;
    XAR0 = AR7;
    XAR3 = AR5;
    || T0 = T3;
    sub_285CD();
loc_286F3:
    SP[0x4] += -1;
    AR1 = SP[0x4];
    if (AR1 < 0) goto loc_28736;
    AR2 = 8;
    TC1 = (AR1 >= AR2);
    T1 = AR1 + 1;
    if (TC1) goto loc_28713;
    T0 = AR1;
    XAR3 = &word_16FA0;
    AR1 = *(AR3 + T0);
    goto loc_28718;
loc_28713:
    AR1 = word_16FAE;
loc_28718:
    AR6 += T3;
    || AR5 += T3;
    XAR0 = AR7;
    XAR4 = dbl(SP[0x0]);
    XAR3 = AR5;
    XAR2 = AR6;
    || T0 = T2;
    AR0 += T3;
    || T0 -= T3;
    sub_285CD();
    goto loc_2874A;
loc_28736:
    AR5 += T3;
    XAR0 = AR7;
    XAR1 = AR5;
    || T0 = T2;
    AR0 += T3;
    || T0 -= T3;
    sub_2B5D4();
loc_2874A:
    SP += 6;
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x00028756 sub_28756 | 145B | lifted | callers(3): sub_26B22, sub_26BD1, sub_2AE60 */
void sub_28756(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR6);
    PUSH(XAR7);
    SP += -6;
    XAR5 = AR1;
    XAR7 = AR0;
    SP[0x3] = AR3;
    || T3 = T1;
    SP[0x2] = T0;
    || T2 = AR2;
    dbl(SP[0x0]) = XAR4;
    || TC1 = (T3 >= T2);
    XAR6 = dbl(SP[0xc]);
    if (TC1) goto loc_28788;
    T2 -= T3;
    AC0 = 1;
    AC0 = AC0 << T2;
    T1 = AC0;
    AC0 = SP[0x3] * T1;
    SP[0x3] = AC0;
    T2 = T3;
loc_28788:
    AC0 = 1;
    AC0 = AC0 << T2;
    AR2 = SP[0x3];
    || T1 = AC0;
    sub_2B3CB();
    SP[0x4] = T0;
    XAR0 = AR6;
    T1 = SP[0x4];
    || T0 = T2;
    sub_2B60B();
    T3 -= T2;
    if (T3 != 0) goto loc_287BE;
    AC0 = (SP[0x4] << 16);
    AC0 = SP[0x3] * AC0;
    AR1 = AC0;
    XAR0 = AR7;
    AR5 += AR1;  /* hidden in IDA */
    || T0 = SP[0x2];
    XAR1 = AR5;
    sub_2B5D4();
    goto loc_287DB;
loc_287BE:
    AC0 = (SP[0x4] << 16);
    AC0 = SP[0x3] * AC0;
    AR1 = AC0;
    XAR2 = dbl(SP[0x0]);
    XAR3 = AR6;
    XAR0 = AR7;
    AR5 += AR1;  /* hidden in IDA */
    || T0 = SP[0x2];
    XAR1 = AR5;
    || T1 = T3;
    sub_28689();
loc_287DB:
    SP += 6;
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x000287E7 sub_287E7 | 537B | lifted | callers(1): sub_22BEB */
void sub_287E7(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR6);
    XAR5 = AR0;
    || PUSH(XAR7);
    SP += -4;
    XAR6 = AR2;
    dbl(SP[0x0]) = XAR1;
    XAR0 = AR6;
    XAR7 = AR3;
    || T0 = 8;
    sub_2B5E8();
    T2 = T0;
    XAR0 = AR6;
    || T0 = 8;
    sub_2B5E8();
    T3 = T0;
    HI(AC0) = T3;
    AC0 = 0x7878 * AC0;
    AC0 = AC0 << 8;
    T3 = HI(AC0);
    if (T2 < 0) goto loc_2885B;
    AR1 = 0x10;
    TC1 = (T2 < AR1);
    if (TC1) goto loc_28855;
    AR1 = 0x14;
    TC1 = (T2 < AR1);
    if (TC1) goto loc_2884F;
    AR1 = 0x25;
    TC1 = (T2 < AR1);
    if (TC1) goto loc_2885B;
    AR1 = 0x9a;
    TC1 = (AR1 < T2);
    if (TC1) goto loc_2885B;
    T2 -= 0x20;
    goto loc_2885D;
loc_2884F:
    T2 += 0x90;
    goto loc_2885D;
loc_28855:
    T2 += 0x80;
    goto loc_2885D;
loc_2885B:
    T2 = -1;
loc_2885D:
    XAR0 = AR5;
    T1 = 0x38;
    T0 = -0x5000;
    AR0 += 8;
    sub_2B5C0();
    AR1 = 0x80;
    TC1 = (T2 < AR1);
    *AR5 = 3;
    if (TC1) goto loc_28886;
    AR1 = 0xa4;
    TC1 = (T2 < AR1);
    if (TC1) goto loc_2895F;
loc_28886:
    AR1 = 5;
    TC1 = (T2 < AR1);
    if (TC1) goto loc_28957;
    AR1 = 0x7a;
    TC1 = (AR1 < T2);
    if (TC1) goto loc_28957;
    AC0 = T2;
    AR1 = *(AR7 + 4);
    || AC0 = AC0 >> 4;
    AR6 = AC0;
    if (AR1 <= 0) goto loc_288E8;
    AR2 = 2;
    || AR1 -= AR6;
    if (AR1 < 0) AR1 = -AR1;
    TC1 = (AR1 >= AR2);
    if (TC1) goto loc_288E8;
    XAR3 = &sub_20000;
    AR1 = *(AR7 + 4);
    AC0 = XAR3;
    HI(AC1) = AR1;
    AC0 += AC1;
    AC0 = AC0 << 8;
    HI(AC0) = T2;
    || T1 = HI(AC0);
    AC1 = AC0 << 4;
    AC0 = (-0x24a << 16);
    AC2 = (ulong)AC0 << 0;
    AC0 = AC1 | 0;
    AC0 = AC0 - T1 * AC2;
    if (AC0 >= 0) goto loc_288E8;
    AC0 = T1;
    AC2 = AC0 << 12;
    AC2 += (AC0 << 14);
    AC1 -= AC2;
    if (AC1 > 0) AR6 = AR1;
loc_288E8:
    XAR3 = &sub_20000;
    HI(AC2) = AR6;
    AC0 = AR6;
    AC1 = XAR3;
    AC1 += AC2;
    dbl(SP[0x2]) = AC0;
    || HI(AC0) = T2;
    AC1 = AC1 << 8;
    T0 = HI(AC1);
    || AC0 = AC0 << 4;
    sub_24538();
    AR1 = 0x38;
    AR2 = AR6 + 1;
    *(AR5 + 6) = AC0;
    || TC1 = (AR6 >= AR1);
    *(AR5 + 2) = AR2;
    if (TC1) goto loc_28921;
    AR1 = 9;
    AC0 = AR2;
    goto loc_28925;
    || AC0 = max(AR1, AC0);
loc_28921:
    AC0 = 0x38;
loc_28925:
    AR1 = 0x7800;
    TC1 = (T3 >= AR1);
    *(AR5 + 2) = AC0;
    if (TC1) goto loc_2893C;
    AR1 = -0x5000;
    AC0 = T3;
    AC0 = max(AR1, AC0);
    goto loc_28940;
    || T3 = AC0;
loc_2893C:
    T3 = 0x77ff;
loc_28940:
    XAR3 = AR5;
    AR3 += AR6;  /* hidden in IDA */
    || AC0 = dbl(SP[0x2]);
    *(AR3 + 8) = T3;
    *(AR5 + 1) = T2;
    dbl(*(AR5 + 4)) = AC0;
    *(AR7 + 4) = AR6;
    goto loc_289E6;
loc_28957:
    *(AR7 + 4) = -1;
    goto loc_289E8;
    || T2 = 1;
loc_2895F:
    T2 -= 0x80;
    T0 = T2;
    XAR3 = &word_19286;
    AC0 = (0 << 16);
    || AC1 = T2;
    AC0 = AC0 | 0xc967;
    AC1 = (ulong)AC1 << 1;
    AR1 = *(AR3 + T0);
    || AC0 += AC1;
    XAR3 = AC0;
    *(AR5 + 6) = AR1;
    AR1 = *AR3;
    AR3++;
    AR2 = *AR3;
    AR4 = AR2 + 1;
    *(AR5 + 2) = AR4;
    AR3 = *AR3;
    AR4 = 0x38;
    AR3 += 1;
    TC1 = (AR4 < AR3);
    if (TC1) goto loc_289A1;
    AC0 = AR3;
    AR3 = 9;
    goto loc_289A5;
    || AC0 = max(AR3, AC0);
loc_289A1:
    AC0 = 0x38;
loc_289A5:
    AR3 = 0x7000;
    TC1 = (T3 >= AR3);
    *(AR5 + 2) = AC0;
    if (TC1) goto loc_289BC;
    AR3 = -0x5000;
    AC0 = T3;
    AC0 = max(AR3, AC0);
    goto loc_289C0;
    || T3 = AC0;
loc_289BC:
    T3 = 0x6fff;
loc_289C0:
    XAR3 = AR5;
    AR3 += AR1;
    *(AR3 + 7) = T3;
    || AC1 = AR1;
    XAR3 = AR5;
    || AC0 = AR2;
    AR3 += AR2;
    || AC0 += (AC1 << 8);
    AR1 = T2 + 0x80;
    *(AR3 + 7) = T3;
    AC0 = AC0L;
    *(AR5 + 1) = AR1;
    dbl(*(AR5 + 4)) = AC0;
    *(AR7 + 4) = -1;
loc_289E6:
    T2 = 0;
loc_289E8:
    XAR0 = dbl(SP[0x0]);
    XAR1 = AR5;
    sub_2B593();
    SP += 4;
    XAR7 = POP();
    XAR6 = POP();
    T0 = T2;
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x00028A00 sub_28A00 | 284B | lifted | callers(1): sub_29EAB */
void sub_28A00(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    AC0 = 0;
    || T3 = T1;
    T1 = 0x38;
    || PUSH(XAR6);
    XAR5 = AR0;
    || PUSH(XAR7);
    SP += -2;
    *AR5 = 3;
    AR0 += 0x8;  /* hidden in IDA */
    || dbl(*(AR5 + 4)) = AC0;
    T0 = -0x4fff;
    || AR7 = T0;
    sub_2B5C0();
    T0 = T3;
    sub_2A937();
    if (T0 == 0) goto loc_28A95;
    AR2 = 2;
    AR1 = T0 - 1;
    TC1 = ((uint)AR2 >= AR1);
    if (TC1) goto loc_28A4A;
    AR1 = 4;
    TC1 = (T0 == AR1);
    if (!TC1) goto loc_28AF5;
    goto loc_28B10;
    || T0 = 0;
loc_28A4A:
    T0 = T3 - 0x80;
    AC0 = (0 << 16);
    || AC1 = T3;
    XAR3 = &word_19286;
    AC0 = AC0 | 0xc967;
    AC1 = (ulong)AC1 << 1;
    AR1 = *(AR3 + T0);
    || AC0 += AC1;
    XAR3 = AC0;
    XAR2 = AR3;
    AR2 += -0x100;
    AC1 = XAR5;
    AC2 = *AR2;
    AC1 += AC2;
    XAR4 = AC1;
    AR3 += -0xff;
    *(AR5 + 6) = AR1;
    AC0 = XAR5;
    AC1 = *AR3;
    *(AR4 + 7) = AR7;
    || AC0 += AC1;
    XAR4 = AC0;
    AR1 = *AR3;
    AC0 = (*AR2 << 8);
    AC0 |= AR1;
    *(AR4 + 7) = AR7;
    AC0 = AC0L;
    goto loc_28AF0;
loc_28A95:
    AC0 = T3;
    XAR3 = &sub_20000;
    AC0 = AC0 >> 4;
    AR6 = AC0;
    AC1 = XAR3;
    HI(AC0) = AR6;
    AC1 += AC0;
    AC0 = AC1 << 0;
    T2 = EXP(AC0);
    AR0 = 0x17;
    || HI(AC0) = T3;
    AC2 = AC0 | 0;
    T1 = EXP(AC2);
    || T0 = 0xf;
    XAR1 = SP[0x0];
    || T0 -= T1;
    AR0 -= T2;
    || AC1 = AC1 << T2;
    T1 = HI(AC1);
    || AC0 = AC0 << T1;
    sub_24152();
    T1 = SP[0x0];
    T1 += 4;
    HI(AC0) = T0;
    AC0 = AC0 << T1;
    *(AR5 + 6) = HI(AC0);
    XAR3 = AR5;
    AR1 = 0x77ff;
    AC0 = AR7;
    AR3 += AR6;
    AR1 = AR6 + 1;
    || AC0 = min(AR1, AC0);
    *(AR3 + 8) = AC0;
    AC0 = AR6;
loc_28AF0:
    dbl(*(AR5 + 4)) = AC0;
    *(AR5 + 2) = AR1;
loc_28AF5:
    AR1 = *(AR5 + 2);
    AR2 = 0x38;
    *(AR5 + 1) = T3;
    || TC1 = (AR2 < AR1);
    if (!TC1) AR2 = 9;
    AR1 = max(AR2, AR1);
    if (TC1) AR1 = 0x38;
    *(AR5 + 2) = AR1;
    || T0 = 1;
loc_28B10:
    SP += 2;
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x00028B1C sub_28B1C | 56B | lifted | callers(1): sub_28B54 */
void sub_28B1C(void)
{
    SP += -1;
    if (T0 == 0) AC0 = (0 << 16);
    if (T0 == 0) goto loc_28B4E;
    sub_240D0();
    AC1 = (0x7800 << 16);
    AC1 = AC1 >> 11;
    AC0 += AC1;
    TC1 = (AC1 < AC0);
    if (TC1) goto loc_28B48;
    AC1 = 0;
    AC1 = AC1 >> 11;
    TC1 = (AC0 >= AC1);
    if (!TC1) AC0 = AC1 | 0;
    goto loc_28B4B;
loc_28B48:
    AC0 = AC1 | 0;
loc_28B4B:
    AC0 = AC0 << 11;
loc_28B4E:
    T0 = HI(AC0);
    SP += 1;
    return;
}

/* @@ 0x00028B54 sub_28B54 | 184B | lifted | callers(1): sub_28DF5 */
void sub_28B54(void)
{
    PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR6);
    XAR5 = AR2;
    || PUSH(XAR7);
    SP += -1;
    XAR6 = AR1;
    T0 = *(AR5 + 1);
    || T2 = T0;
    XAR7 = AR0;
    sub_2A937();
    if (T0 == 0) goto loc_28BC9;
    AR2 = 2;
    AR1 = T0 - 1;
    TC1 = ((uint)AR2 >= AR1);
    if (!TC1) goto loc_28BF7;
    AR2 = *(AR5 + 1);
    AC0 = (0 << 16);
    || AC1 = AR2;
    AC0 = AC0 | 0xc867;
    AC1 = (ulong)AC1 << 1;
    AC0 += AC1;
    XAR3 = AC0;
    AR1 = *AR3;
    AR1 -= 1;
    *AR7 = AR2;
    if (T2 == 0) AR5 += AR1;
    if (T2 == 0)  /* next instruction */
    T0 = *(AR5 + 8);
    if (T2 == 0) goto loc_28BB5;
    XAR3 = AR5;
    T1 = *(AR5 + 0x42);
    AR3 += AR1;
    T0 = *(AR3 + 8);
    sub_28B1C();
loc_28BB5:
    AC0 = (0x800 << 16);
    || HI(AC1) = T0;
    AC0 += AC1;
loc_28BBD:
    T0 = HI(AC0);
    sub_2A9F6();
    *AR6 = T0;
    goto loc_28C00;
    || T0 = 1;
loc_28BC9:
    AR1 = *(AR5 + 1);
    *AR7 = AR1;
    AC0 = *(AR5 + 1);
    AC0 = AC0 >> 4;
    AR1 = AC0;
    if (T2 == 0) AR5 += AR1;
    if (T2 == 0)  /* next instruction */
    AC0 = (*(AR5 + 8) << 16);
    if (T2 == 0) goto loc_28BBD;
    XAR3 = AR5;
    T1 = *(AR5 + 0x42);
    AR3 += AR1;
    T0 = *(AR3 + 8);
    sub_28B1C();
    goto loc_28BBD;
    || HI(AC0) = T0;
loc_28BF7:
    *AR7 = 0xff;
    T0 = 0;
    *AR6 = -0x5a;
loc_28C00:
    SP += 1;
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T2 = POP();
    return;
}

/* @@ 0x00028C0C sub_28C0C | 119B | lifted | callers(1): sub_16CD0 */
void sub_28C0C(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    XAR5 = AR3;
    XAR3 = AR1;
    || PUSH(XAR7);
    AR1 = 0x54;
    TC1 = (AR1 < T0);
    SP += -0x45;
    XAR7 = AR0;
    if (TC1) goto loc_28C33;
    AR1 = 0x4c;
    AC0 = T0;
    AC0 = max(AR1, AC0);
    goto loc_28C37;
    || T2 = AC0;
loc_28C33:
    T2 = 0x54;
loc_28C37:
    *(AR5 + 0xb8) = 0x50;
    if (AR2 != 0) goto loc_28C60;
    XAR0 = AR3;
    XAR1 = AR5;
    XAR2 = SP[0x0];
    || T0 = T1;
    XAR3 = AR5;
    || T1 = T2;
    AR1 += 0x1f4;
    sub_29EAB();
    XAR0 = SP[0x0];
    || T3 = T0;
    goto loc_28C6B;
    || T1 = 0;
loc_28C60:
    T3 = 0;
    XAR0 = AR5;
    || T1 = 1;
    AR0 += 0x1f4;
loc_28C6B:
    XAR1 = AR7;
    XAR2 = AR5;
    || T0 = T2;
    sub_253D6();
    SP += 0x45;
    XAR7 = POP();
    T0 = T3;
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x00028C83 sub_28C83 | 55B | lifted | callers(2): sub_16CEB, sub_28CF4 */
void sub_28C83(void)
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
    *(AR5 + 0x3bc) = T2;
    AR0 += 0x3bd;
    T0 = T2;
    sub_2A9B6();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    T0 = 0x4000;
    return;
}

/* @@ 0x00028CBA sub_28CBA | 58B | lifted | callers(1): sub_16CF5 */
void sub_28CBA(void)
{
    AR2 = *AR1;
    *(AR0 + 0x308) = AR2;
    AR2 = *(AR1 + 1);
    *(AR0 + 0x309) = AR2;
    AR2 = *(AR1 + 3);
    *(AR0 + 0x30b) = AR2;
    AR2 = *(AR1 + 5);
    *(AR0 + 0x30d) = AR2;
    AR2 = *(AR1 + 8);
    *(AR0 + 0x310) = AR2;
    AR2 = *(AR1 + 2);
    *(AR0 + 0x30a) = AR2;
    AR2 = *(AR1 + 4);
    *(AR0 + 0x30c) = AR2;
    AR2 = *(AR1 + 6);
    *(AR0 + 0x30e) = AR2;
    AR1 = *(AR1 + 7);
    *(AR0 + 0x30f) = AR1;
    return;
}

/* @@ 0x00028CF4 sub_28CF4 | 257B | lifted | callers(1): sub_16D0D */
void sub_28CF4(void)
{
    PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR6);
    XAR6 = AR0;
    XAR3 = AR6;
    || PUSH(XAR7);
    SP += -3;
    AR3 += 0x312;
    dbl(SP[0x0]) = XAR3;
    *(AR6 + 0x3be) = 0;
    *(AR6 + 0x3bf) = 0;
    *(AR6 + 0x3c1) = 0;
    *(AR6 + 0x3c2) = -0x1e;
    *(AR6 + 0x3c0) = 0x1c94;
    AR0 += 0x238;
    sub_25148();
    XAR0 = AR6;
    AR0 += 0x27c;
    sub_25148();
    XAR5 = dbl(SP[0x0]);
    XAR3 = dbl(SP[0x0]);
    XAR7 = AR6;
    T2 = 0x54;
    *(AR6 + 0x3bb) = 0;
    AR5++;
    AR7 += 0xc;  /* hidden in IDA */
    || *AR3 = 0;
loc_28D52:
    XAR0 = dbl(SP[0x0]);
    sub_240A9();
    T2 -= 1;
    *AR5++ = T0;
    if (T2 != 0) goto loc_28D52;
    XAR0 = dbl(SP[0x0]);
    T1 = 0x54;
    AR0 += 0x55;
    || T0 = 0;
    sub_2B5C0();
    AC0 = 0;
    *(AR7 + 0xac) = 0;
    *(AR7 + 0xaa) = 0;
    *(AR7 + 0xab) = 0;
    dbl(*(AR7 + 0xa8)) = AC0;
    T1 = 0xa8;
    XAR0 = AR7;
    || T0 = 0;
    sub_2B5C0();
    T1 = 0x38;
    XAR0 = AR7;
    || T0 = 0;
    AR0 += 0xad;
    sub_2B5C0();
    *(AR7 + 0xe5) = 0;
    T1 = 0x101;
    XAR0 = AR7;
    || T0 = 0;
    AR0 += 0xe6;
    sub_2B5C0();
    XAR0 = AR6;
    || AC0 = 0;
    dbl(*(AR6 + 2)) = AC0;
    dbl(*AR6) = AC0;
    dbl(*(AR6 + 6)) = AC0;
    dbl(*(AR6 + 4)) = AC0;
    dbl(*(AR6 + 0xa)) = AC0;
    dbl(*(AR6 + 8)) = AC0;
    AR0 += 0x2c0;
    sub_22943();
    T0 = 0x20;
    XAR0 = AR6;
    || T1 = -0xa;
    sub_28C83();
    SP += 3;
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T2 = POP();
    return;
}

/* @@ 0x00028DF5 sub_28DF5 | 24B | lifted | callers(1): sub_16D19 */
void sub_28DF5(void)
{
    XAR2 = AR1;
    SP += -1;
    XAR1 = AR0;
    AR2 += 0x238;
    AR1++;
    || T0 = 1;
    sub_28B54();
    SP += 1;
    return;
}

/* @@ 0x00028E10 sub_28E10 | 296B | lifted | callers(1): sub_28F54 */
void sub_28E10(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR7);
    SP += -0x20;
    T2 = AR2;
    || AC0 = 1;
    AC0 = AC0L;
    XAR4 = SP[0x0];
    XAR7 = SP[0x0];
    XAR2 = AR0;
    XAR5 = AR0;
    T2 = T1 - 1;
    || AC0 = AC0 << T2;
    AR4 += T2;
    AR7 += T2;
    AR7--;
    AR5 += T2;
    AR2 += T2;
    AR5--;
    if (T1 <= 0) goto loc_28E48;
    CSR = T2;
    XAR3 = SP[0x0];
    REPEAT(CSR + 1)  /* next instruction */
    *AR3++ = AC0;
loc_28E48:
    AR1 += T0;
    || AR3 = 1;
    AR1 -= AR3;
    if (T0 <= 0) goto loc_28F17;
    AR3 = T0 - 1;
    BRC0 = AR3;
    T3 = 0;
    T0 = T2 - 3;
    if (T0 < 0) goto loc_28ED0;
    BLOCK_REPEAT(BRC + 1, loc_28ECB)  /* loop through loc_28ECB */
    AC3 = (*AR1-- << 1);
    AC3 -= AC0;
    T2 = AC3 + 1;
    T2 = abs(T2);
    AC3 = SP[0x0] - T2;
    || T0 = 2;
    AC3 = SP[0x1] - T2;
    || if (AC3 <= 0) goto loc_28E9A;
    *AR4-- = *AR7--;
    *AR2-- = *AR5--;
    *AR4-- = *AR7--;
    *AR2-- = *AR5--;
    *AR4-- = *POSTADD(AR7, T0);
    *AR2-- = *POSTADD(AR5, T0);
    *POSTADD(AR4, T0) = T2;
    *POSTADD(AR2, T0) = T3;
    AR2++;
    AR4++;
    || goto loc_28ECB;
loc_28E9A:
    AC3 = SP[0x2] - T2;
    || if (AC3 <= 0) goto loc_28EB2;
    *AR4-- = *AR7--;
    *AR2-- = *AR5--;
    *AR4-- = *AR7++;
    *AR2-- = *AR5++;
    *POSTADD(AR4, T0) = T2;
    *POSTADD(AR2, T0) = T3;
    || goto loc_28ECB;
loc_28EB2:
    if (AC3 <= 0) goto loc_28EC0;
    *AR4-- = *AR7;
    *AR2-- = *AR5;
    *AR4++ = T2;
    *AR2++ = T3;
    || goto loc_28ECB;
loc_28EC0:
    AC3 = SP[0x3] - T2;
    if (AC3 > 0) *AR4 = T2;
    if (AC3 > 0) *AR2 = T3;
loc_28ECB:
    T3 += 1;
    goto loc_28F17;
loc_28ED0:
    BLOCK_REPEAT(BRC + 1, loc_28F15)  /* loop through loc_28F15 */
    AC3 = (*AR1-- << 1);
    AC3 -= AC0;
    T2 = AC3 + 1;
    T2 = abs(T2);
    AC3 = SP[0x0] - T2;
    || T0 = 2;
    AC3 = SP[0x1] - T2;
    || if (AC3 <= 0) goto loc_28EFC;
    *AR4-- = *AR7--;
    *AR2-- = *AR5--;
    *AR4-- = *AR7++;
    *AR2-- = *AR5++;
    *POSTADD(AR4, T0) = T2;
    *POSTADD(AR2, T0) = T3;
    || goto loc_28F15;
loc_28EFC:
    if (AC3 <= 0) goto loc_28F0A;
    *AR4-- = *AR7;
    *AR2-- = *AR5;
    *AR4++ = T2;
    *AR2++ = T3;
    || goto loc_28F15;
loc_28F0A:
    AC3 = SP[0x2] - T2;
    if (AC3 > 0) *AR4 = T2;
    if (AC3 > 0) *AR2 = T3;
loc_28F15:
    T3 += 1;
loc_28F17:
    if (T1 <= 0) goto loc_28F2E;
    AR1 = T1 - 1;
    BRC0 = AR1;
    XAR3 = AR0;
    BLOCK_REPEAT(BRC + 1, loc_28F2B)  /* loop through loc_28F2B */
    || AC2 = 1;
    T1 = *AR3++;
    AC0 = AC2 << T1;
loc_28F2B:
    dbl(*AR0++) = AC0;
loc_28F2E:
    SP += 0x20;
    XAR7 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x00028F38 sub_28F38 | 28B | lifted | callers(1): sub_28F54 */
void sub_28F38(void)
{
    AR2 = T1 - 1;
    AC0 = 0;
    if (T0 <= 0) goto locret_28F52;
    AR1 = T0 - 1;
    BRC0 = AR1;
    T1 = -AR2;
    BLOCK_REPEAT(BRC + 1, loc_28F50)  /* loop through loc_28F50 */
    AC1 = (*AR0++ << T1);
    AC0 = AC0 << 1;
loc_28F50:
    AC0 |= AC1;
locret_28F52:
    return;
}

/* @@ 0x00028F54 sub_28F54 | 111B | lifted | callers(1): sub_2668F */
void sub_28F54(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR6);
    PUSH(XAR7);
    SP += -6;
    T2 = T1;
    T3 = T0;
    AR2 = 8;
    XAR5 = AR1;
    || T1 = 3;
    XAR7 = AR0;
    || AR6 = AR2;
    XAR0 = SP[0x0];
    || AR2 = T2;
    sub_28E10();
    T1 = T2;
    XAR0 = AR5;
    || T0 = T3;
    sub_28F38();
    XAR0 = SP[0x0];
    dbl(*AR7) = AC0;
    AC2 = dbl(*AR7++);
    AR2 = 1;
    T0 = AR6 - 2;
    if (T0 <= 0) goto loc_28FB7;
    BRC0 = T0;
    BRC1 = 2;
    AC3 = 1;
    BLOCK_REPEAT(BRC + 1, loc_28FB4)  /* loop through loc_28FB4 */
    T1 = 0;
    BLOCK_REPEAT(BRC + 1, loc_28FAC)  /* loop through loc_28FAC */
    || AC1 = AC2;
    AC0 = AC3 << T1;
    AC0 &= AR2;
    || T1 += 1;
    AC0 = dbl(*AR0++);
    || AR3 = AC0;
loc_28FAC:
    if (AR3 != 0) AC1 ^= AC0;
    AR2++;
    || AR0 -= 6;
loc_28FB4:
    dbl(*AR7++) = AC1;
loc_28FB7:
    SP += 6;
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x00028FC3 sub_28FC3 | 47B | lifted | callers(1): sub_2668F */
void sub_28FC3(void)
{
    AC1 = 1;
    AC1 = AC1 << T1;
    AR2 = AC1 - 1;
    AC1 = 0;
    if (T0 <= 0) goto loc_28FEE;
    AR1 = T0 - 1;
    BRC0 = AR1;
    AR0 += AR1;
    || BLOCK_REPEAT(BRC + 1, loc_28FEC)  /* loop through loc_28FEC */
    TC1 = (AC0 >> SP[0]) & 1;
    if (!TC1) T1 = *AR0;
    if (TC1) T1 = *AR0-- - AR2;
    AC0 = AC0 >> 1;
    HI(AC2) = T1;
loc_28FEC:
    AC1 = AC1 + AC2 * T1;
loc_28FEE:
    T0 = AC1;
    return;
}

/* @@ 0x00028FF2 sub_28FF2 | 481B | lifted | callers(1): sub_26FE2 */
void sub_28FF2(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR6);
    XAR5 = AR2;
    || PUSH(XAR7);
    SP += -0x16;
    dbl(ST0) = XAR1;
    TC1 = (*AR5 == 2);
    dbl(SP[0x8]) = XAR0;
    || AR1 = 0;
    if (TC1) AR1 = 1;
    SP[0xa] = AR1;
    SP[0x4] = T0;
    || AR1 = T0;
    XAR0 = AR5;
    || AR1 = AR1 >> 1;
    SP[0xb] = AR1;
    SP[0x3] = T1;
    || T2 = AR3;
    XAR1 = dbl(*(AR5 + 0x40));
    T0 = *(AR5 + 2);
    || AR0 += 8;
    sub_26DB0();
    AR1 = SP[0xa];
    SP[0xc] = T0;
    if (AR1 != 0) goto loc_2904F;
    AC0 = *(AR5 + 2) * T2;
    AC0 = (-0x794a << 16);
    || T1 = AC0;
    XAR0 = SP[0x2];
    || AC0 = (ulong)AC0 << 0;
    SP[0x2] = 0x11;
    || AC0 = T1 * AC0;
    sub_24059();
    goto loc_2907A;
loc_2904F:
    AC0 = (-0x794a << 16);
    XAR0 = SP[0x2];
    SP[0x2] = 0x11;
    || AC0 = (ulong)AC0 << 0;
    AC0 = *(AR5 + 2) * AC0;
    sub_24059();
    XAR3 = dbl(ST0);
    AR1 = SP[0x2];
    AC0 = (-0x500c << 16);
    || T1 = HI(AC0);
    AR1 += *AR3;
    AR1 += 1;
    || AC0 = (ulong)AC0 << 0;
    SP[0x2] = AR1;
    || AC0 = T1 * AC0;
loc_2907A:
    T1 = SP[0x4];
    AR1 = SP[0xc];
    || FRCT = 1;
    XAR3 = &sub_20000;
    AC0 = *(AR5 + 6) * T1;
    || T2 = HI(AC0);
    XAR0 = dbl(SP[0x8]);
    AR1 += SP[0x2];
    || AC0 = AC0 >> 4;
    dbl(T3) = AC0;
    AC0 = XAR3;
    || AR1 += 2;
    AC0 += dbl(T3);
    SP[0xd] = AR1;
    || AC0 = AC0 >> 1;
    dbl(AR0) = AC0;
    AR1 = AR0;
    AR2 = AR1;
    AC0 = (AR2 << 1);
    || FRCT = 0;
    T1 = AC0;
    || T0 = 0;
    sub_2B5C0();
    AR1 = 0;
    AR3 = AR1;
    AR1 = *(AR5 + 2);
    XAR7 = AR0;
    if (AR1 <= 0) goto loc_29174;
    AR1 = 0;
    AR4 = AR1;
loc_290C9:
    AC0 = dbl(AR0);
    AR1 = AR2;
    T0 = AR4;
    AC0 += dbl(T3);
    XAR3 = dbl(*(AR5 + 0x40));
    dbl(AR0) = AC0;
    AR2 = AR0;
    AR2 = AR2;
    || AR2 -= AR1;
    AR5 = AR2;
    AR1 = *(AR3 + T0);
    if (AR1 != 0) goto loc_29151;
    AR1 = SP[0xc];
    T3 = -AR1;
    AR1 = T0;
    XAR6 = AR5;
    AR6 += AR1;  /* hidden in IDA */
    || AR1 = SP[0xa];
    AR6 += 8;
    if (AR1 != 0) goto loc_2911B;
    XAR0 = SP[0x1];
    XAR1 = SP[0x0];
    T0 = AR5;
    XAR2 = AR7;
    sub_26E50();
    AR1 = SP[0x2];
    || FRCT = 1;
    AC0 = SP[0x1] * T2;
    AR1 += SP[0x0];
    SP[0x1] = HI(AC0);
    goto loc_2911F;
loc_2911B:
    SP[0x1] = T2;
    AR1 = SP[0x2];
loc_2911F:
    SP[0x0] = AR1;
    T1 = SP[0x1];
    AR1 = SP[0xc];
    AR3 = SP[0xd];
    || FRCT = 1;
    AC0 = *AR6 * T1;
    AR2 = AR1 + SP[0x0];
    XAR0 = AR7;
    || AC0 = AC0 << T3;
    SP[0x0] = AR2;
    || T1 = HI(AC0);
    AC0 = (AR5 << 1);
    || FRCT = 0;
    XAR1 = AR7;
    || T3 = AC0;
    SP[0x1] = T1;
    || T0 = T3;
    sub_2835D();
    AR3 += 1;
    goto loc_29162;
loc_29151:
    AC0 = (AR5 << 1);
    T0 = 0;
    || T3 = AC0;
    XAR0 = AR7;
    || T1 = T3;
    sub_2B5C0();
loc_29162:
    AR4 += 1;
    AR2 = *(AR5 + 2);
    AR1 = AR4;
    TC1 = (AR1 < AR2);
    AR7 += T3;
    if (TC1) goto loc_290C9;
loc_29174:
    AR1 = SP[0xb];
    AR1 -= AR2;
    AC0 = AR1;
    XAR0 = dbl(SP[0x8]);
    AR1 = SP[0xb];
    AR1 -= 0x79;
    AR1 = SP[0x4];
    || AC0 = max(AR1, AC0);
    AC0 = AC0 << 1;
    T1 = AC0;
    AR0 += AR1;
    || AR1 = T1;
    AR0 -= AR1;
    || T0 = 0;
    sub_2B5C0();
    AC0 = (SP[0x4] << 16);
    || FRCT = 1;
    AC0 = SP[0x3] * AC0;
    AC1 = AC0 >> 4;
    AC0 = AC1 >> 16;
    XAR0 = dbl(SP[0x8]);
    FRCT = 0;
    || AC0 = AC0 << 1;
    T1 = AC0;
    || T0 = 0;
    sub_2B5C0();
    XAR3 = dbl(ST0);
    AR1 = SP[0xd];
    AR1 += *(AR5 + 0x42);
    T0 = AR3;
    *AR3 = AR1;
    SP += 0x16;
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x000291D3 sub_291D3 | 127B | lifted | callers(1): sub_29252 */
void sub_291D3(void)
{
    PUSH(T3); PUSH(T2);
    AR1 = 0xc;
    || T2 = AR1;
    AC0 = T1;
    AC0 = min(AR1, AC0);
    || PUSH(XAR5);
    PUSH(XAR6);
    || T3 = AC0;
    AC0 = 1;
    || PUSH(XAR7);
    SP += -8;
    dbl(SP[0x0]) = XAR4;
    || AC0 = AC0 << T3;
    SP[0x3] = AC0;
    || T1 -= T3;
    SP[0x2] = T1;
    if (T0 <= 0) goto loc_29246;
    SP[0x4] = T0;
    XAR6 = AR2;
    XAR5 = AR0;
    XAR7 = AR3;
loc_29203:
    FRCT = 1;
    AC0 = *AR6++ * T2;
    XAR0 = dbl(SP[0x0]);
    AC0 = AC0 >> 3;
    || T0 = T3;
    SP[0x5] = HI(AC0);
    || FRCT = 0;
    sub_2B5E8();
    AR1 = SP[0x2];
    ST0 = T0;
    if (AR1 <= 0) goto loc_29227;
    XAR0 = dbl(SP[0x0]);
    T0 = AR1;
    sub_2B5E8();
loc_29227:
    T1 = SP[0x5];
    AR0 = SP[0x3];
    T0 = ST0;
    || AR1 = T3;
    sub_2B4B1();
    AC0 = T0;
    AC0 += *AR7++;
    AC0 = AC0 << 16;
    *AR5++ = HI(AC0);
    SP[0x4] += -1;
    AR1 = SP[0x4];
    if (AR1 != 0) goto loc_29203;
loc_29246:
    SP += 8;
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x00029252 sub_29252 | 205B | lifted | callers(1): sub_2931F */
void sub_29252(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR6);
    PUSH(XAR7);
    SP += -6;
    XAR5 = AR1;
    || HI(AC0) = T1;
    dbl(SP[0x2]) = AC0;
    XAR6 = AR2;
    AC0 = dbl(SP[0x2]);
    || T1 = 5;
    XAR7 = AR0;
    || T2 = T0;
    dbl(SP[0x0]) = XAR3;
    || AC0 = AC0 >> 5;
    sub_2B49E();
    SP[0x4] = T0;
    AC0 = SP[0x4] * T2;
    AR1 = AC0;
    AC0 = dbl(SP[0x2]);
    || HI(AC1) = AR1;
    AC0 -= AC1;
    T3 = HI(AC0);
    if (T3 <= 0) goto loc_292BC;
    AR1 = T0;
    || AR2 = 8;
    TC1 = (AR1 >= AR2);
    T1 = AR1 + 1;
    if (TC1) goto loc_292A6;
    XAR3 = &word_16FA0;
    AR1 = *(AR3 + T0);
    goto loc_292AB;
loc_292A6:
    AR1 = word_16FAE;
loc_292AB:
    XAR4 = dbl(SP[0x0]);
    XAR2 = AR6;
    XAR0 = AR7;
    XAR3 = AR5;
    || T0 = T3;
    sub_291D3();
loc_292BC:
    SP[0x4] += -1;
    AR1 = SP[0x4];
    if (AR1 < 0) goto loc_292FF;
    AR2 = 8;
    TC1 = (AR1 >= AR2);
    T1 = AR1 + 1;
    if (TC1) goto loc_292DC;
    T0 = AR1;
    XAR3 = &word_16FA0;
    AR1 = *(AR3 + T0);
    goto loc_292E1;
loc_292DC:
    AR1 = word_16FAE;
loc_292E1:
    AR6 += T3;
    || AR5 += T3;
    XAR0 = AR7;
    XAR4 = dbl(SP[0x0]);
    XAR3 = AR5;
    XAR2 = AR6;
    || T0 = T2;
    AR0 += T3;
    || T0 -= T3;
    sub_291D3();
    goto loc_29313;
loc_292FF:
    AR5 += T3;
    XAR0 = AR7;
    XAR1 = AR5;
    || T0 = T2;
    AR0 += T3;
    || T0 -= T3;
    sub_2B5D4();
loc_29313:
    SP += 6;
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x0002931F sub_2931F | 130B | lifted | callers(2): sub_29BCB, sub_2B371 */
void sub_2931F(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR6);
    PUSH(XAR7);
    SP += -4;
    XAR5 = AR1;
    XAR7 = AR0;
    || T3 = AR2;
    XAR6 = dbl(SP[0xa]);
    SP[0x3] = AR3;
    || T2 = T1;
    SP[0x2] = T0;
    || TC1 = (T2 >= T3);
    dbl(SP[0x0]) = XAR4;
    if (TC1) goto loc_29354;
    T1 = T3;
    T1 -= T2;
    AC0 = 1;
    AC0 = AC0 << T1;
    T1 = AC0;
    AC0 = SP[0x3] * T1;
    SP[0x3] = AC0;
    T3 = T2;
loc_29354:
    XAR0 = AR6;
    || T0 = T3;
    sub_2B5E8();
    T2 -= T3;
    HI(AC0) = T0;
    if (T2 != 0) goto loc_2937A;
    AC0 = SP[0x3] * AC0;
    AR1 = AC0;
    XAR0 = AR7;
    AR5 += AR1;  /* hidden in IDA */
    || T0 = SP[0x2];
    XAR1 = AR5;
    sub_2B5D4();
    goto loc_29395;
loc_2937A:
    AC0 = SP[0x3] * AC0;
    AR1 = AC0;
    XAR2 = dbl(SP[0x0]);
    XAR3 = AR6;
    XAR0 = AR7;
    AR5 += AR1;  /* hidden in IDA */
    || T0 = SP[0x2];
    XAR1 = AR5;
    || T1 = T2;
    sub_29252();
loc_29395:
    SP += 4;
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x000293A1 sub_293A1 | 114B | lifted | callers(1): sub_29519 */
void sub_293A1(void)
{
    HI(AC0) = T1;
    || PUSH(T2);
    AC0 = AC0 >> 3;
    || T2 = T0;
    sub_24538();
    AC0 = AC0L;
    AC0 = AC0 << 7;
    T0 = HI(AC0);
    HI(AC0) = T0;
    XAR3 = &0x400000;
    AC1 = AC0 << 7;
    AC0 = XAR3;
    AC0 += AC1;
    AC0 = AC0 << 0;
    || FRCT = 1;
    AC0 = (0x400 << 16);
    || AC1 = T2 * AC0;
    TC1 = (AC1 < AC0);
    if (TC1) goto loc_293F2;
    FRCT = 0;
    AC0 = (0x1000 << 16);
    || T0 = T2;
    sub_24538();
    AC1 = 0;
    AC0 = AC0L;
    AC1 = AC1 | 0x8000;
    AC0 = AC0 << 7;
    AC0 -= AC1;
    T0 = HI(AC0);
loc_293F2:
    AR1 = 0x38;
    TC1 = (AR1 < T0);
    if (TC1) goto loc_29405;
    AR1 = 9;
    AC0 = T0;
    AC0 = max(AR1, AC0);
    goto loc_29409;
    || T0 = AC0;
loc_29405:
    T0 = 0x38;
loc_29409:
    T2 = POP();
    HI(AC0) = T0;
    T0 = HI(AC0);
    FRCT = 0;
    return;
}

/* @@ 0x00029413 sub_29413 | 178B | lifted | callers(2): sub_294C5, sub_294E6 */
void sub_29413(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    AC0 = T0;
    AC1 = AC0 << 5;
    XAR5 = AR1;
    || AR1 = AC1;
    AR1 = (ulong)AR1 >> 1;
    AC1 = AR1;
    || T2 = T1;
    T1 = AC1 - 0x4000;
    HI(AC1) = T1;
    AC1 = T1 * AC1;
    AR3 = HI(AC1);
    HI(AC1) = AR3;
    AC1 = T1 * AC1;
    T3 = HI(AC1);
    AC0 = AC0L;
    HI(AC1) = T3;
    AC1 = T1 * AC1;
    AC0 = AC0 >> 11;
    || T0 = HI(AC1);
    HI(AC1) = AR3;
    HI(AC2) = T0;
    AC1 = 0x56f9 * AC1;
    AC2 = T1 * AC2;
    AC1 = AC1 + T1 * 0x7d79;
    AC1 = AC1 + T3 * 0x2830;
    || T1 = HI(AC2);
    AC1 = AC1 + T0 * 0xdee;
    AC2 = AC1 + T1 * 0x3dd;
    AC1 = (0x5a82 << 16);
    || PUSH(XAR7);
    AC1 += AC2;
    || T1 = AC0;
    T1 -= 0xe;
    SP += -1;
    AC0 = AC1 << T1;
    XAR7 = AR0;
    || T3 = HI(AC0);
    AC0 = (0x400 << 16);
    || T0 = T3;
    sub_2400E();
    AR2 = 0x6bca;
    || AR1 = AC0;
    TC1 = (AR2 < AR1);
    if (TC1) goto loc_29496;
    AR1 = 0x109a;
    AC0 = AC0L;
    AC0 = max(AR1, AC0);
    *AR7 = AC0;
    goto loc_2949A;
loc_29496:
    *AR7 = 0x6bca;
loc_2949A:
    HI(AC0) = T3;
    || FRCT = 1;
    AC0 = T2 * AC0;
    AC0 = AC0 >> 8;
    AR2 = 0x38;
    || AR1 = HI(AC0);
    TC1 = (AR2 < AR1);
    if (TC1) goto loc_294B6;
    AR2 = 9;
    AR1 = max(AR2, AR1);
    *AR5 = AR1;
    goto loc_294B9;
loc_294B6:
    *AR5 = 0x38;
loc_294B9:
    SP += 1;
    XAR7 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    FRCT = 0;
    return;
}

/* @@ 0x000294C5 sub_294C5 | 33B | lifted | callers(1): sub_22BEB */
void sub_294C5(void)
{
    SP += -1;
    if (AC0 == 0) goto loc_294DB;
    if (AC1 == 0) HI(AC0) = T0;
    if (AC1 == 0) goto loc_294D9;
    AC1 = T0;
    AC0 = T1;
    AC0 += AC1;
    AC0 = AC0 << 15;
loc_294D9:
    T1 = HI(AC0);
loc_294DB:
    T0 = T1;
    T1 = AR2;
    sub_29413();
    SP += 1;
    return;
}

/* @@ 0x000294E6 sub_294E6 | 51B | lifted | callers(2): sub_2AB5B, sub_2B303 */
void sub_294E6(void)
{
    HI(AC0) = T0;
    XAR3 = &sub_20000;
    AC1 = AC0 << 1;
    AC0 = XAR3;
    || PUSH(T2);
    AC0 += AC1;
    || T2 = 0xd;
    T2 -= T1;
    || AC0 = AC0 << 0;
    AC0 = 0x5927 * AC0;
    AC0 = (0x59fc << 16);
    || AC1 = AC0 << T2;
    AC0 += AC1;
    T2 = HI(AC0);
    T1 = AR2;
    T0 = T2;
    sub_29413();
    T0 = T2;
    T2 = POP();
    return;
}

/* @@ 0x00029519 sub_29519 | 67B | lifted | callers(0):  */
void sub_29519(void)
{
    PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR7);
    T2 = T1;
    XAR5 = AR0;
    || T1 = 3;
    XAR7 = AR1;
    || AR0 = -4;
    sub_244D7();
    AR1 = 0x6bca;
    TC1 = (AR1 < T0);
    *AR5 = T0;
    if (TC1) goto loc_29545;
    AR1 = 0x1079;
    AC0 = T0;
    goto loc_29549;
    || AC0 = max(AR1, AC0);
loc_29545:
    AC0 = 0x6bca;
loc_29549:
    T0 = AC0;
    *AR5 = AC0;
    || T1 = T2;
    sub_293A1();
    *AR7 = T0;
    XAR7 = POP();
    XAR5 = POP();
    T2 = POP();
    return;
}

/* @@ 0x0002955C sub_2955C | 192B | lifted | callers(1): sub_2577F */
void sub_2955C(void)
{
    PUSH(T3); PUSH(T2);
    SP += -5;
    AC0 = T0;
    AC2 = AC0 << 4;
    || FRCT = 1;
    AC3 = AC2 >> 1;
    || M40 = 1;
    T2 = HI(AC3);
    AC3 = 0;
    T2 += 1;
    T3 = 1;
    TC1 = (T3 < T2);
    if (TC1) AC3 += 1;
    T3 = T3 << 1;
    TC1 = (T3 < T2);
    if (TC1) AC3 += 1;
    T3 = T3 << 1;
    TC1 = (T3 < T2);
    if (TC1) AC3 += 1;
    T3 = T3 << 1;
    TC1 = (T3 < T2);
    if (TC1) AC3 += 1;
    T3 = -AC3;
    SP[0x0] = T3;
    AC3 = AC2 >> 1;
    T3 = 0x7f;
    AC3 += AC2;
    || T1 -= 1;
    AC3 += (1 << 15);
    || BRC0 = T1;
    T2 = AC3;
    T2 = (ulong)T2 >> 1;
    BLOCK_REPEAT(BRC + 1, loc_2960E)  /* loop through loc_2960E */
    T0 = HI(AC3);
    || AC3 += AC2;
    XAR3 = AR2;
    || T1 = HI(AC3);
    T1 = min(T3, T1);
    POSTADD(AR3, T0;
    || T1 -= T0;
    POSTADD(AR3, T0;
    || T1 -= 2;
    AC0 = *AR3++ * T2;
    || BRC1 = T1;
    AC1 = (uns(*AR3--) << 16);
    AC1 = T2 * AC1;
    || T2 = AC3;
    AC1 = AC1 >> 16;
    || T2 = (ulong)T2 >> 1;
    AC0 += AC1;
    AC1 = dbl(*AR3++);
    || AC0 = -AC0;
    T1 = SP[0x0];
    || AC0 += AC1;
    BLOCK_REPEAT(BRC + 1, loc_295EC)  /* loop through loc_295EC */
    || AC0 = AC0 << T1;
    AC1 = dbl(*AR3++);
    AC1 = AC1 << T1;
loc_295EC:
    AC0 += AC1;
    AC1 = *AR3++ * T2;
    AC1 = AC1 << T1;
    AC0 += AC1;
    AC1 = (uns(*AR3--) << 16);
    AC1 = T2 * AC1;
    AC1 = AC1 >> 16;
    AC1 = AC1 << T1;
    AC0 += AC1;
    T0 = -EXP(AC0);
    AC0 = MANT(AC0);
    dbl(*AR0++) = AC0;
    || AC3 += AC2;
    T2 = AC3;
    T0 -= T1;
loc_2960E:
    *AR1++ = T0;
    || T2 = (ulong)T2 >> 1;
    M40 = 0;
    FRCT = 0;
    SP += 5;
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x0002961C sub_2961C | 187B | lifted | callers(1): sub_2577F */
void sub_2961C(void)
{
    PUSH(T3); PUSH(T2);
    SP += -3;
    AC0 = T0;
    AC0 = AC0 << 5;
    dbl(SP[0x0]) = AC0;
    AC3 = 0;
    T2 = HI(AC0);
    T2 += 1;
    T3 = 1;
    TC1 = (T3 < T2);
    if (TC1) AC3 += 1;
    T3 = T3 << 1;
    TC1 = (T3 < T2);
    if (TC1) AC3 += 1;
    T3 = T3 << 1;
    TC1 = (T3 < T2);
    if (TC1) AC3 += 1;
    T3 = T3 << 1;
    TC1 = (T3 < T2);
    if (TC1) AC3 += 1;
    T3 = -AC3;
    AC3 = AC0 >> 1;
    AC3 += (1 << 15);
    T0 = HI(AC3);
    T2 = AC3;
    T2 = (ulong)T2 >> 1;
    AC3 += dbl(SP[0x0]);
    POSTADD(AR2, T0;
    || T1 = HI(AC3);
    POSTADD(AR2, T0;
    || M40 = 1;
    FRCT = 1;
    AC2 = *AR2++ * T2;
    || AR4 = 0;
    AC1 = (uns(*AR2--) << 16);
    AR3 = 0x80;
    || AC1 = T2 * AC1;
    AC1 = AC1 >> 16;
    AC2 += AC1;
loc_29684:
    AC0 = -AC2;
    || T1 -= T0;
    T1 -= 2;
    BRC0 = T1;
    T2 = AC3;
    AC1 = dbl(*AR2++);
    AC0 += AC1;
    AC0 = AC0 << T3;
    BLOCK_REPEAT(BRC + 1, loc_2969E)  /* loop through loc_2969E */
    || T2 = (ulong)T2 >> 1;
    AC1 = dbl(*AR2++);
    AC1 = AC1 << T3;
loc_2969E:
    AC0 += AC1;
    AC2 = *AR2++ * T2;
    AC1 = (uns(*AR2--) << 16);
    AC1 = T2 * AC1;
    AC1 = AC1 >> 16;
    AC2 += AC1;
    AC1 = AC2 << T3;
    AR4++;
    || AC0 += AC1;
    T0 = -EXP(AC0);
    AC0 = MANT(AC0);
    T0 -= T3;
    *AR1++ = T0;
    || T0 = HI(AC3);
    dbl(*AR0++) = AC0;
    AC3 += dbl(SP[0x0]);
    T1 = HI(AC3);
    TC1 = (T1 < AR3);
    if (TC1) goto loc_29684;
    M40 = 0;
    FRCT = 0;
    T0 = AR4;
    SP += 3;
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x000296D7 sub_296D7 | 64B | lifted | callers(2): sub_21CA8, sub_25824 */
void sub_296D7(void)
{
    T1 -= 0xf;
    || HI(AC0) = T0;
    AC1 = AC0 << T1;
    AC2 = AC1 | 0;
    AC0 = AC1 >> 2;
    AC2 -= AC0;
    AC2 += (1 << 16);
    || AR1 = AR1 >> 1;
    AR2 = HI(AC2);
    || AC0 = 0;
    AC3 = AC1 >> 1;
loc_296F4:
    XAR4 = AR0;
    || AC2 += AC3;
    AR4 += AR2;
    || AR3 = HI(AC2);
    AR3 = min(AR1, AR3);
    AR3 -= AR2;
    AR3 -= 1;
    CSR = AR3;
    || AC2 += AC3;
    AR2 = HI(AC2);
    TC1 = (AR2 < AR1);
    REPEAT(CSR + 1)  /* next instruction */
    AC0 += *AR4++;
    if (TC1) goto loc_296F4;
    return;
}

