/* @@ 0x00029717 sub_29717 | 410B | lifted | callers(1): sub_253D6 */
void sub_29717(void)
{
    PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR6);
    PUSH(XAR7);
    XAR5 = AR0;
    XAR6 = AR1;
    SP += -5;
    XAR7 = AR2;
    if (T0 == 0) goto loc_29844;
    AR1 = *(AR7 + 1);
    AR2 = *AR7;
    TC1 = (AR1 < AR2);
    if (TC1) goto loc_29746;
    AC0 = *(AR7 + 3) * 3;
    AR2 = *(AR7 + 5);
    || AR1 = AC0;
    TC1 = (AR1 < AR2);
    if (TC1) goto loc_29844;
loc_29746:
    T1 += 0x1e;
    AR0 = 5;
    sub_2410F();
    AC0 = T0;
    AC1 = AC0 << 13;
    AC1 += (AC0 << 14);
    AC0 = (0x1600 << 16);
    AC0 += AC1;
    dbl(SP[0x2]) = AC0;
    AC0 = *AR7;
    AC1 = AC0 << 13;
    AC1 += (AC0 << 15);
    AR1 = *(AR7 + 1);
    || AR2 = HI(AC1);
    TC1 = (AR1 < AR2);
    if (TC1) goto loc_2979F;
    AC2 = *(AR7 + 5);
    AR2 = *(AR7 + 3);
    AC0 = AC2 << 1;
    HI(AC0) = AR2;
    || AR1 = AC0;
    AC1 = 3 * AC0;
    AR3 = AC1;
    TC1 = (AR3 >= AR1);
    if (TC1) goto loc_2979F;
    AR1 = AR2;
    AC1 = AR1;
    AC0 = AC1 << 11;
    AC0 += (AC1 << 13);
    || T0 = AC2;
    sub_24538();
    AR1 = AC0;
    goto loc_297A3;
    || HI(AC1) = AR1;
loc_2979F:
    AC1 = (0x1400 << 16);
loc_297A3:
    AC0 = dbl(SP[0x2]);
    AC0 -= AC1;
    dbl(SP[0x2]) = AC0;
    AC0 = dbl(SP[0x2]);
    AR2 = 0x3c00;
    || AC0 = rnd(AC0);
    dbl(SP[0x2]) = AC0;
    AR1 = SP[0x2];
    TC1 = (AR1 >= AR2);
    if (TC1) goto loc_297C8;
    AR1 = -0x3bff;
    || T0 = AR1;
    goto loc_297CC;
    || T0 = max(AR1, T0);
loc_297C8:
    T0 = 0x3bff;
loc_297CC:
    AR0 = 0xf;
    T1 = 5;
    sub_244D7();
    AC0 = *(AR6 + 6);
    AR2 = *(AR5 + 2);
    || AC0 = AC0 << 6;
    AR1 = *(AR6 + 2);
    || AC0 = AC0 >> 4;
    AC3 = AC0 >> 1;
    || AR1 = min(AR2, AR1);
    AC1 = AC3 | 0;
    if (AR1 <= 0) goto loc_29844;
    AR1 -= 1;
    BRC0 = AR1;
    T2 = *(AR5 + 0x42);
    XAR3 = AR5;
    AR3 += 8;
    || BLOCK_REPEAT(BRC + 1, loc_29842)  /* loop through loc_29842 */
    AR1 = 0x10;
    AC0 = (*AR3++ << 16);
    || T1 = HI(AC1);
    AC0 = AC0 << T2;
    || TC1 = (T1 < AR1);
    if (!TC1) T1 = 0xf;
    AR1 = HI(AC0);
    TC1 = (T0 >= AR1);
    T1 = (ulong)T1 << 1;
    if (TC1) goto loc_29842;
    AC0 = 1;
    AC0 = AC0 << T1;
    AC2 = dbl(*(AR6 + 4));
    AC0 = AC0L;
    AC0 &= AC2;
    if (AC0 == 0) goto loc_29842;
    AC0 = 3;
    AC0 = AC0 << T1;
    AR1 = ~AC0;
    AC2 = dbl(*(AR5 + 4));
    || AC0 = AR1;
    AC0 &= AC2;
    dbl(*(AR5 + 4)) = AC0;
    || AC0 = 1;
    AC2 = dbl(*(AR5 + 4));
    || AC0 = AC0 << T1;
    AC0 |= AC2;
    dbl(*(AR5 + 4)) = AC0;
loc_29842:
    AC1 += AC3;
loc_29844:
    XAR7 = AR5;
    T0 = *(AR5 + 2);
    || AR7 += 8;
    XAR0 = AR7;
    sub_28327();
    T1 = *(AR5 + 0x42);
    T1 += 0xa;
    AC0 = AC0 << T1;
    AR2 = 0x140;
    || AR1 = HI(AC0);
    TC1 = (AR2 >= AR1);
    if (TC1) goto loc_298A5;
    T0 = 6;
    || AC1 = AC0 << 0;
    T2 = EXP(AC1);
    || AR0 = 6;
    AC1 = (0x140 << 16);
    XAR1 = SP[0x0];
    || T1 = EXP(AC1);
    AC0 = AC0 << T2;
    || T0 -= T1;
    AR0 -= T2;
    || AC1 = AC1 << T1;
    AC0 = AC1 | 0;
    || T1 = HI(AC0);
    sub_24152();
    T0 = *(AR5 + 2);
    || T1 = T0;
    XAR1 = AR7;
    XAR0 = AR7;
    sub_28338();
    AR1 = SP[0x0];
    AR1 += *(AR5 + 0x42);
    *(AR5 + 0x42) = AR1;
loc_298A5:
    SP += 5;
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T2 = POP();
    return;
}

/* @@ 0x000298B1 sub_298B1 | 405B | lifted | callers(1): sub_24CE8 */
void sub_298B1(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR7);
    PUSH(XAR6);
    SP += -0x17c;
    XAR5 = AR1;
    XAR3 = AR5;
    AR3 += 0x327;
    XAR6 = SP[0x0];
    dbl(*(AR6 + 0x9c)) = XAR3;
    AR3 += 0x28;
    dbl(*(AR6 + 0x9e)) = XAR3;
    XAR3 = AR5;
    AR3 += 0x31d;
    dbl(*(AR6 + 0xa0)) = XAR3;
    AR3 += 5;
    dbl(*(AR6 + 0xa2)) = XAR3;
    XAR3 = AR5;
    AR3 += 0xc;
    dbl(*(AR6 + 0xa6)) = XAR3;
    XAR3 = AR5;
    AR3 += 0x312;
    dbl(*(AR6 + 0xa8)) = XAR3;
    XAR3 = AR5;
    AR3 += 0x37c;
    dbl(*(AR6 + 0xaa)) = XAR3;
    AC0 = (2 << 16);
    AR1 = *(AR5 + 0x3de);
    AR3 += 0x14;
    dbl(*(AR6 + 0xac)) = XAR3;
    AC0 = AC0 | 0x7573;
    *(AR6 + 0xae) = AR1;
    dbl(*(AR6 + 0xb4)) = AC0;
    XAR3 = AR5;
    || T2 = T0;
    AR3 += 0x437;
    dbl(*(AR6 + 0xb0)) = XAR3;
    AR1 = *(AR5 + 0x3e0);
    XAR7 = AR0;
    || AC0 = T2;
    AR2 = *(AR5 + 0x318);
    XAR3 = AR5;
    || AC0 = AC0 >> 6;
    AR3 += 0x991;
    *(AR6 + 0xb7) = AR1;
    dbl(*(AR6 + 0xb2)) = XAR3;
    *(AR6 + 0xb6) = -0x179;
    *(AR6 + 0xa4) = AR2;
    AR1 = *(AR5 + 0x459);
    XAR3 = AR5;
    || AC0 = AC0 & 1;
    *(AR6 + 0xaf) = AC0;
    AR3 += 0x3bc;
    *(AR6 + 0xb8) = AR1;
    dbl(*(AR6 + 0x17a)) = XAR3;
    XAR0 = dbl(*(AR6 + 0x17a));
    sub_20DE7();
    TC1 = (T2 >> SP[0xe]) & 1;
    XAR2 = AR5;
    || T3 = T0;
    AR2 += 0xa56;
    if (TC1) goto loc_299EF;
    XAR0 = SP[0x2];
    XAR1 = SP[0x3];
    sub_20E07();
    if (T0 != 0) goto loc_299F7;
    if (T3 != 0) goto loc_299C3;
    TC1 = (T2 >> SP[0xb]) & 1;
    if (!TC1) goto loc_299C3;
    XAR0 = SP[0x0];
    XAR1 = dbl(*(AR6 + 0x17a));
    AR0 += 0x8c;
    sub_20D15();
    T2 = T0;
    goto loc_299C8;
    || T0 = 2;
loc_299C3:
    T0 = 1;
    T2 = T3 | 2;
loc_299C8:
    XAR3 = SP[0x0];
    XAR4 = SP[0x0];
    AR3 += 0x9c;
    XAR1 = SP[0x4];
    dbl(SP[0x0]) = XAR3;
    XAR2 = SP[0x48];
    XAR0 = AR7;
    AR4 += 0x8c;
    XAR3 = AR5;
    AR3 += 0x45a;
    sub_22FE6();
    goto loc_29A13;
loc_299EF:
    AR1 = *(AR2 + 2);
    SP[0x2] = AR1;
    AR1 = *(AR2 + 1);
    SP[0x3] = AR1;
loc_299F7:
    XAR3 = AR5;
    XAR1 = SP[0x4];
    XAR2 = SP[0x48];
    T0 = SP[0x2];
    T1 = SP[0x3];
    XAR0 = AR7;
    AR3 += 0x45a;
    sub_22A89();
    T2 = T3 | 0x8002;
loc_29A13:
    XAR0 = SP[0x0];
    XAR1 = AR7;
    || T0 = 1;
    AR0 += 0xba;
    sub_2B0A8();
    XAR1 = SP[0x0];
    T0 = 0x48;
    XAR0 = AR7;
    AR1 += 0xba;
    sub_2B5D4();
    SP += 0x17c;
    XAR6 = POP();
    XAR7 = POP();
    T0 = T2;
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x00029A46 sub_29A46 | 389B | lifted | callers(1): sub_22A89 */
void sub_29A46(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    T3 = T0;
    T0 = -0x5000;
    || PUSH(XAR6);
    XAR5 = AR0;
    || PUSH(XAR7);
    T1 = 0x38;
    || AR6 = T1;
    *AR5 = 3;
    AR0 += 0x8;  /* hidden in IDA */
    || *(AR5 + 1) = T3;
    XAR7 = AR1;
    sub_2B5C0();
    AR1 = 0x80;
    TC1 = (T3 < AR1);
    if (TC1) goto loc_29A7F;
    AR1 = 0xa4;
    TC1 = (T3 < AR1);
    if (TC1) goto loc_29ADC;
loc_29A7F:
    AC0 = T3;
    XAR3 = &sub_20000;
    AC0 = AC0 >> 4;
    T2 = AC0;
    AC1 = XAR3;
    HI(AC2) = T2;
    AC1 += AC2;
    HI(AC0) = T3;
    AC1 = AC1 << 8;
    T0 = HI(AC1);
    || AC0 = AC0 << 4;
    sub_24538();
    AR1 = 0x380;
    AR2 = T2 + 1;
    *(AR5 + 6) = AC0;
    || TC1 = (T3 >= AR1);
    *(AR5 + 2) = AR2;
    if (TC1) goto loc_29ABA;
    AR1 = 9;
    AC0 = AR2;
    goto loc_29ABE;
    || AC0 = max(AR1, AC0);
loc_29ABA:
    AC0 = 0x38;
loc_29ABE:
    *(AR5 + 2) = AC0;
    XAR3 = AR5;
    || AC0 = T2;
    AR3 += T2;
    || AC0 = AC0 >> 3;
    AC0 = 1;
    || T2 = AC0;
    *(AR3 + 8) = AR6;
    T3 += 0x20;
    || AC0 = AC0 << T2;
    goto loc_29B6B;
loc_29ADC:
    AR1 = 0xa0;
    TC1 = (T3 < AR1);
    T0 = T3 - 0x80;
    if (TC1) goto loc_29AFD;
    AR1 = 0xa4;
    TC1 = (T3 >= AR1);
    if (!TC1) T3 -= 0x10;
    if (!TC1) T0 -= 0x10;
loc_29AFD:
    AC0 = (0 << 16);
    || AC1 = T0;
    XAR3 = &word_19286;
    AC0 = AC0 | 0xc967;
    AC1 = (ulong)AC1 << 1;
    AR1 = *(AR3 + T0);
    || AC0 += AC1;
    XAR3 = AC0;
    AR2 = 0x38;
    *(AR5 + 6) = AR1;
    T2 = *AR3;
    AR3++;
    T1 = *AR3;
    AR1 = T1 + 1;
    *(AR5 + 2) = AR1;
    AR1 = *AR3;
    AR1 += 1;
    TC1 = (AR2 < AR1);
    if (TC1) goto loc_29B39;
    AC0 = AR1;
    AR1 = 9;
    goto loc_29B3D;
    || AC0 = max(AR1, AC0);
loc_29B39:
    AC0 = 0x38;
loc_29B3D:
    *(AR5 + 2) = AC0;
    || AC0 = T2;
    XAR3 = AR5;
    || AC0 = AC0 >> 3;
    AR3 += T2;
    || T2 = AC0;
    AC0 = 1;
    T3 -= 0x80;
    || AC1 = AC0 << T2;
    *(AR3 + 7) = AR6;
    || AC0 = T1;
    XAR3 = AR5;
    || AC0 = AC0 >> 3;
    AR3 += T1;
    || T1 = AC0;
    AC0 = 1;
    *(AR3 + 7) = AR6;
    || AC0 = AC0 << T1;
    AC0 |= AC1;
loc_29B6B:
    AC0 = AC0L;
    XAR0 = AR7;
    T1 = 0x7e;
    dbl(*(AR5 + 4)) = AC0;
    || T0 = 7;
    sub_2B60B();
    XAR3 = dbl(*AR7);
    T0 = 8;
    AR3 += 0x4;  /* hidden in IDA */
    || dbl(*AR7) = XAR3;
    XAR0 = AR7;
    || T1 = T3;
    sub_2B60B();
    AC0 = AR6;
    AC1 = AC0 << 1;
    AC1 += (AC0 << 5);
    AC0 = AC1 << 4;
    AR1 = 0x100;
    || AR6 = HI(AC0);
    TC1 = (AR6 >= AR1);
    if (TC1) goto loc_29BB2;
    AR1 = 0;
    AC0 = AR6;
    AC0 = max(AR1, AC0);
    goto loc_29BB6;
    || AR6 = AC0;
loc_29BB2:
    AR6 = 0xff;
loc_29BB6:
    T1 = AR6;
    XAR0 = AR7;
    || T0 = 8;
    sub_2B60B();
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x00029BCB sub_29BCB | 321B | lifted | callers(1): sub_29D0C */
void sub_29BCB(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR6);
    PUSH(XAR7);
    SP += -0x16;
    XAR5 = AR0;
    dbl(AR2) = XAR2;
    AR0 = T1;
    AR1 = T0;
    dbl(T3) = XAR3;
    XAR7 = AR1;
    XAR0 = dbl(AR2);
    T1 = AR1;
    || T0 = 0;
    sub_2B5C0();
    XAR1 = AR5;
    T0 = AR1;
    AR2 = 0x6666;
    T1 = *(AR5 + 1);
    || AR1 += 0xa;
    XAR0 = AR7;
    sub_277D8();
    T0 = AR1;
    XAR0 = SP[0xa];
    sub_277BF();
    XAR7 = &word_1973E;
    SP[0x2] = 0;
    XAR1 = dbl(T3);
    XAR5 = &word_16FB0;
    dbl(SP[0x0]) = XAR1;
    XAR0 = SP[0x3];
    T1 = *(AR7 + 1);
    || T0 = 3;
    XAR4 = AR5;
    || AR2 = 9;
    AR4++;
    || AR3 = 3;
    XAR1 = &word_16FF4;
    sub_2931F();
    XAR1 = dbl(T3);
    AR5 += 0x4;  /* hidden in IDA */
    || dbl(SP[0x0]) = XAR1;
    T1 = *(AR7 + 2);
    || AR2 = 7;
    XAR0 = ST0;
    || T0 = 4;
    XAR4 = AR5;
    || AR3 = 4;
    XAR1 = &word_17BF4;
    sub_2931F();
    AR1 = 0;
    XAR5 = dbl(AR2);
    AR7 += 0x3;  /* hidden in IDA */
    || AR4 = AR1;
    XAR6 = SP[0xa];
loc_29C6B:
    T3 = *AR6++;
    T0 = T3 - 2;
    T2 = *AR7++;
    if (T0 <= 0) goto loc_29CB9;
    AC0 = (AR4 << 2);
    AR1 = AC0;
    XAR4 = &word_16FC0;
    AR2 = 4;
    AR4 += AR1;  /* hidden in IDA */
    || AR1 = AR4;
    XAR0 = AR5;
    || AR3 = 4;
    AC0 = AR1;
    || TC1 = (AR2 >= T0);
    XAR2 = dbl(T3);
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
    sub_2931F();
    goto loc_29CDA;
loc_29CB9:
    AR1 = 0x10;
    TC1 = (AR1 >= T2);
    if (TC1) goto loc_29CD1;
    XAR0 = dbl(T3);
    T0 = 0x10;
    sub_2B5E8();
    T2 -= 0x10;
loc_29CD1:
    XAR0 = dbl(T3);
    T0 = T2;
    sub_2B5E8();
loc_29CDA:
    AR4 += 1;
    AR1 = AR4;
    || AR2 = 4;
    TC1 = (AR1 < AR2);
    AR5 += T3;
    if (TC1) goto loc_29C6B;
    XAR0 = dbl(AR2);
    T0 = AR1;
    XAR1 = SP[0x2];
    XAR2 = dbl(AR2);
    XAR3 = SP[0xa];
    T1 = AR0;
    sub_27841();
    SP += 0x16;
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x00029D0C sub_29D0C | 47B | lifted | callers(1): sub_22BEB */
void sub_29D0C(void)
{
    PUSH(XAR5);
    XAR5 = AR1;
    SP += -0x38;
    XAR4 = AR5;
    T1 = *(AR2 + 1);
    XAR1 = SP[0x0];
    T0 = *(AR5 + 2);
    || AR4 += 8;
    XAR2 = AR4;
    sub_29BCB();
    XAR0 = AR5;
    XAR1 = SP[0x0];
    T0 = *(AR5 + 2);
    || AR0 += 8;
    sub_277FA();
    SP += 0x38;
    XAR5 = POP();
    return;
}

/* @@ 0x00029D3B sub_29D3B | 96B | lifted | callers(1): sub_21BC1 */
void sub_29D3B(void)
{
    AC0 = 0;
    if (T0 <= 0) goto loc_29D53;
    AR2 = T0 - 1;
    BRC0 = AR2;
    XAR3 = AR0;
    || BLOCK_REPEAT(BRC + 1, loc_29D51)  /* loop through loc_29D51 */
    AC2 = dbl(*AR3++);
    AC2 = AC2 >> 7;
loc_29D51:
    AC0 += AC2;
loc_29D53:
    AC2 = (0x7fff << 16);
    || HI(AC1) = T0;
    AC1 = 0x7f * AC1;
    AC2 = AC2 | 0xffff;
    AC3 = AC1L;
    AC2 -= AC3;
    AC2 = AC2 >> 7;
    TC1 = (AC0 >= AC2);
    if (TC1) goto loc_29D88;
    AC0 = 0;
    if (T0 <= 0) goto loc_29D7D;
    AR2 = T0 - 1;
    CSR = AR2;
    REPEAT(CSR + 1)  /* next instruction */
    AC0 += dbl(*AR0++);
loc_29D7D:
    AC1 = AC0 << 0;
    T1 = EXP(AC1);
    AR2 = *AR1 - T1;
    goto loc_29D93;
loc_29D88:
    AC1 = AC0 << 0;
    T1 = EXP(AC1);
    AR2 = *AR1 - T1;
    AR2 += 7;
loc_29D93:
    AC0 = AC0 << T1;
    T0 = HI(AC0);
    *AR1 = AR2;
    return;
}

/* @@ 0x00029D9B sub_29D9B | 272B | lifted | callers(1): sub_21BC1 */
void sub_29D9B(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR6);
    PUSH(XAR7);
    XAR5 = AR1;
    SP += -2;
    XAR6 = AR2;
    || T3 = T0;
    XAR7 = AR0;
    || T2 = T1;
    sub_2400E();
    AC0 = T3;
    || AR2 = AC0;
    AC0 = AC0 << 9;
    AC1 = AC0 << T2;
    AC0 = AC1 | 0;
    AC2 = AC0 >> 1;
    dbl(SP[0x0]) = AC2;
    AR1 = SP[0x0];
    || AR3 = 2;
    AR1 += 1;
    TC1 = (AR1 < AR3);
    if (TC1) goto loc_29DF6;
    TC1 = (AR3 >= AR1);
    if (TC1) goto loc_29DF2;
    AR3 = 4;
    TC1 = (AR3 >= AR1);
    if (TC1) goto loc_29DEE;
    AR3 = 8;
    TC1 = (AR3 < AR1);
    AR1 = 3;
    if (TC1) AR1 = 4;
    goto loc_29DF8;
loc_29DEE:
    goto loc_29DF8;
    || AR1 = 2;
loc_29DF2:
    goto loc_29DF8;
    || AR1 = 1;
loc_29DF6:
    AR1 = 0;
loc_29DF8:
    SATD = 1;
    || AC1 = AC1 >> 2;
    XAR3 = &sub_20000;
    AC2 = -AC1;
    AC1 = XAR3;
    || SATD = 0;
    AC1 += AC2;
    if (AR2 <= 0) goto loc_29E15;
    AR2 -= 1;
    CSR = AR2;
    REPEAT(CSR + 1)  /* next instruction */
    AC1 += AC0;
loc_29E15:
    dbl(*AR6) = AC1;
    AC1 += dbl(SP[0x0]);
    || AR3 = HI(AC1);
    AR4 = HI(AC1);
    T1 = 0x80;
    || AR2 = HI(AC1);
    TC1 = (T1 < AR4);
    AR2 -= AR3;
    || AC0 = 0;
    if (TC1) goto loc_29E63;
loc_29E2F:
    if (AR2 <= 0) goto loc_29E4B;
    AR2 -= 1;
    BRC0 = AR2;
    || AC2 = AR3;
    AC3 = XAR5;
    AC2 = (ulong)AC2 << 1;
    AC3 += AC2;
    XAR3 = AC3;
    BLOCK_REPEAT(BRC + 1, loc_29E49)  /* loop through loc_29E49 */
    || T1 = -AR1;
    AC2 = dbl(*AR3++);
    AC2 = AC2 << T1;
loc_29E49:
    AC0 += AC2;
loc_29E4B:
    AC1 += dbl(SP[0x0]);
    AC1 += dbl(SP[0x0]);
    || AR3 = HI(AC1);
    AR4 = HI(AC1);
    T1 = 0x80;
    || AR2 = HI(AC1);
    TC1 = (T1 >= AR4);
    AR2 -= AR3;
    if (TC1) goto loc_29E2F;
loc_29E63:
    AR2 = 0x80;
    TC1 = (AR3 >= AR2);
    if (TC1) goto loc_29E8A;
    AR2 = 0x7f;
    AR2 -= AR3;
    BRC0 = AR2;
    || AC2 = AR3;
    AC1 = XAR5;
    AC2 = (ulong)AC2 << 1;
    AC1 += AC2;
    XAR5 = AC1;
    BLOCK_REPEAT(BRC + 1, loc_29E88)  /* loop through loc_29E88 */
    || T1 = -AR1;
    AC1 = dbl(*AR5++);
    AC1 = AC1 << T1;
loc_29E88:
    AC0 += AC1;
loc_29E8A:
    if (AC0 == 0) *AR7 = 0;
    if (AC0 == 0) goto loc_29E9D;
    AC1 = AC0 << 0;
    T1 = EXP(AC1);
    AR1 -= T1;
    *AR7 = AR1;
    || AC0 = AC0 << T1;
loc_29E9D:
    SP += 2;
    T0 = HI(AC0);
    || XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x00029EAB sub_29EAB | 368B | lifted | callers(1): sub_28C0C */
void sub_29EAB(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR7);
    PUSH(XAR6);
    SP += -0xc8;
    XAR5 = AR3;
    XAR7 = AR1;
    || T2 = T0;
    AR1 = *(AR5 + 0x3be);
    AR1 = (ulong)AR1 << 1;
    *(AR5 + 0x3be) = AR1;
    XAR6 = SP[0x0];
    || AR1 = 0;
    *(AR6 + 0xc6) = AR1;
    *(AR6 + 0xc7) = AR1;
    dbl(*(AR6 + 0xc4)) = XAR0;
    *(AR6 + 0xc2) = T1;
    AR1 = T2 & 0xc;
    dbl(*(AR6 + 0xc0)) = XAR2;
    if (AR1 != 0) goto loc_29F45;
    T3 = *(AR5 + 0x310);
    XAR0 = SP[0x0];
    XAR1 = dbl(*(AR6 + 0xc4));
    T0 = 0x48;
    sub_2B5D4();
    XAR1 = dbl(*(AR6 + 0xc4));
    XAR0 = SP[0x0];
    || T0 = 0;
    sub_2B0A8();
    XAR2 = AR5;
    XAR1 = dbl(*(AR6 + 0xc0));
    T0 = *(AR6 + 0xc2);
    XAR3 = dbl(*(AR6 + 0xc4));
    XAR0 = AR7;
    AR2 += 0x2c0;
    sub_22BEB();
    T3 |= T0;
    if (T3 == 0) goto loc_29F45;
    TC1 = (T3 >> SP[1]) & 1;
    if (!TC1) AR1 = 1;
    if (!TC1)  /* next instruction; address phase always runs */
    *(AR6 + 0xc7) = AR1;
    if (TC1) AR1 = 1;
    if (TC1)  /* next instruction; address phase always runs */
    *(AR6 + 0xc6) = AR1;
loc_29F45:
    XAR3 = AR5;
    TC1 = (T2 >> SP[0xe]) & 1;
    AR3 += 0x2c0;
    dbl(*(AR6 + 0xc4)) = XAR3;
    if (TC1) goto loc_29FDD;
    TC1 = (T2 >> SP[3]) & 1;
    if (TC1) goto loc_29FAE;
    TC1 = (T2 >> SP[2]) & 1;
    if (TC1) goto loc_29F97;
    AR1 = *(AR6 + 0xc6);
    if (AR1 != 0) goto loc_29FAE;
    AR1 = *(AR6 + 0xc7);
    if (AR1 != 0) goto loc_29F97;
    AR1 = *AR7;
    || AR2 = 1;
    TC1 = (AR1 == AR2);
    if (TC1) goto loc_29F92;
    AR2 = 2;
    TC1 = (AR1 == AR2);
    if (TC1) goto loc_29F8D;
    AR2 = 3;
    TC1 = (AR1 == AR2);
    if (!TC1) goto loc_29F97;
    goto loc_29FF8;
loc_29F8D:
    goto loc_29FFC;
    || T2 = 0;
loc_29F92:
    goto loc_29FFC;
    || T2 = 2;
loc_29F97:
    AR1 = *(AR5 + 0x3be);
    AR1 = AR1 & 0xe;
    AR2 = 0xe;
    TC1 = (AR1 == AR2);
    if (TC1) goto loc_29FAE;
    XAR1 = AR5;
    AR1 += 0x238;
    goto loc_29FB5;
loc_29FAE:
    XAR1 = AR5;
    AR1 += 0x27c;
loc_29FB5:
    XAR0 = AR7;
    sub_25180();
    XAR0 = dbl(*(AR6 + 0xc0));
    XAR1 = AR7;
    sub_25180();
    *(AR5 + 0x3be) |= 1;
    XAR0 = dbl(*(AR6 + 0xc4));
    sub_277B7();
    T0 = 0x20;
    goto loc_2A00C;
loc_29FDD:
    T0 = *(AR5 + 0x3bd);
    T1 = *(AR5 + 0x3bc);
    XAR0 = AR7;
    sub_28A00();
    XAR0 = dbl(*(AR6 + 0xc0));
    XAR1 = AR7;
    sub_25180();
loc_29FF8:
    T2 = -0x7ffe;
loc_29FFC:
    *(AR5 + 0x3bf) = 0;
    XAR0 = dbl(*(AR6 + 0xc4));
    sub_277B7();
    T0 = T2;
loc_2A00C:
    SP += 0xc8;
    XAR6 = POP();
    XAR7 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x0002A01B sub_2A01B | 140B | lifted | callers(1): sub_251BC */
void sub_2A01B(void)
{
    PUSH(T2);
    SP += -0x10;
    XAR3 = XSP;
    AR3 += 0;
    AR1 = 0xe;
    BRC0 = 7;
    BLOCK_REPEAT(BRC + 1, loc_2A037)  /* loop through loc_2A037 */
    T2 = -AR1;
    AC1 = AC0 << T2;
    AR2 = AC1 & 3;
    *(AR3 + 1) = AR2;
    || AR1 -= 2;
loc_2A037:
    *AR3 = AR2;
    || AR3 += 0x2;  /* hidden in IDA */
    HI(AC0) = T0;
    || FRCT = 1;
    AC0 = 0x20 * AC0;
    AC2 = AC0 >> 4;
    AC0 = AC2 | 0;
    if (T1 <= 0) goto loc_2A085;
    T2 = 0xf;
    AR1 = T1 - 1;
    BRC0 = AR1;
    T0 = HI(AC0);
    T0 = min(T2, T0);
    XAR2 = AR0;
    XAR3 = XSP;
    AR3 += 0;
    BLOCK_REPEAT(BRC + 1, loc_2A083)  /* loop through loc_2A083 */
    *AR2 = *(AR3 + T0);
    || T0 += 1;
    T0 = min(T2, T0);
    AR1 = *(AR3 + T0);
    AR1 = AR1 | *AR2;
    AR1 = 3;
    || AR4 = AR1;
    TC1 = (AR4 < AR1);
    || AC0 += AC2;
    *AR2 = AR4;
    || T0 = HI(AC0);
    T0 = min(T2, T0);
    if (!TC1) *AR2 = 1;
loc_2A083:
    AR2++;
loc_2A085:
    AR1 = 0x38;
    TC1 = (T1 >= AR1);
    if (TC1) goto loc_2A09F;
    AR1 = 0x37;
    AR1 -= T1;
    CSR = AR1;
    AR0 += T1;
    || REPEAT(CSR + 1)  /* next instruction */
    *AR0++ = 0;
loc_2A09F:
    FRCT = 0;
    SP += 0x10;
    T2 = POP();
    return;
}

/* @@ 0x0002A0A7 sub_2A0A7 | 68B | lifted | callers(1): sub_253D6 */
void sub_2A0A7(void)
{
    PUSH(T3); PUSH(T2);
    SP += -1;
    AC1 = AC0 | 0;
    AC0 = (0x5555 << 16);
    || T2 = T0;
    AC0 = AC0 | 0x5555;
    || T3 = T1;
    T0 = 0x20;
    || AC0 &= AC1;
    sub_2B624();
    AR1 = 8;
    TC1 = (T0 < AR1);
    if (TC1) goto loc_2A0E3;
    AC0 = (-0xcce << 16);
    AC1 = (ulong)AC0 << 0;
    AC0 = (-0x3334 << 16);
    AC0 = (ulong)AC0 << 0;
    AC0 = T3 * AC0;
    AC0 = AC0 >> 4;
    AC0 = AC0 + AC1 * T2;
    T2 = HI(AC0);
loc_2A0E3:
    T0 = T2;
    SP += 1;
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x0002A0EB sub_2A0EB | 156B | lifted | callers(1): sub_253D6 */
void sub_2A0EB(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR6);
    PUSH(XAR7);
    SP += -2;
    XAR6 = AR1;
    || T3 = T0;
    XAR7 = AR0;
    if (T3 <= 0) goto loc_2A11B;
    AR1 = T3 - 1;
    BRC0 = AR1;
    AR1 = -0x77ff;
    AR4 = 0x77ff;
    XAR3 = AR7;
    || BLOCK_REPEAT(BRC + 1, loc_2A119)  /* loop through loc_2A119 */
    AR2 = *AR3;
    AR2 = max(AR1, AR2);
    AR2 = min(AR4, AR2);
loc_2A119:
    *AR3++ = AR2;
loc_2A11B:
    AC1 = (-0x8000 << 16);
    if (T3 <= 0) goto loc_2A130;
    AR1 = T3 - 1;
    BRC0 = AR1;
    XAR3 = AR7;
    || BLOCK_REPEAT(BRC + 1, loc_2A12E)  /* loop through loc_2A12E */
    AC0 = (*AR3++ << 16);
loc_2A12E:
    AC1 = max(AC0, AC1);
loc_2A130:
    AC0 = AC1 << 0;
    AC1 = AC0 >> 11;
    AC0 = 1;
    AC0 = AC0 << 16;
    AC1 += AC0;
    SP[0x0] = HI(AC1);
    if (T3 <= 0) goto loc_2A163;
    T2 = T3;
    XAR5 = AR7;
    XAR0 = SP[0x1];
    AR1 = T3 - 1;
    BRC0 = AR1;
    BLOCK_REPEAT(BRC + 1, loc_2A160)  /* loop through loc_2A160 */
    AC0 = (*AR5 << 5);
    sub_24488();
    AR1 = *AR0;
    T1 = AR1 - SP[0x0];
loc_2A160:
    *AR5++ = rnd(HI(saturate((AC0 << T1))));
loc_2A163:
    AR1 = SP[0x0];
    T1 = 0x38;
    XAR0 = AR7;
    AR1 -= 0xf;
    AR0 += T3;
    || T0 = 0;
    *AR6 = AR1;
    || T1 -= T3;
    sub_2B5C0();
    SP += 2;
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x0002A187 sub_2A187 | 113B | lifted | callers(2): sub_27C6E, sub_2A1F8 */
void sub_2A187(void)
{
    PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR7);
    AR4 = T1;
    T1 = T0;
    T0 = AR3;
    T0 = T0 >> 1;
    XAR5 = AR2;
    POSTADD(AR1, T0;
    POSTADD(AR5, T0;
    XAR7 = AR1;
    AR5--;
    AR7--;
    if (AR4 != 0) goto loc_2A1B4;
    XAR4 = AR0;
    TC1 = (AR3 >> SP[0]) & 1;
    AR4 += T1;
    AR4--;
    if (TC1) goto loc_2A1C1;
    goto loc_2A1C9;
loc_2A1B4:
    AR0 += AR4;
    TC1 = (AR3 >> SP[0]) & 1;
    XAR4 = AR0;
    AR4--;
    if (!TC1) goto loc_2A1C9;
loc_2A1C1:
    FRCT = 1;
    AC0 = rnd(*(AR2 + T0) * *AR1++);
    *AR0++ = HI(AC0);
loc_2A1C9:
    if (T0 <= 0) goto loc_2A1E4;
    AR2 = T0 - 1;
    BRC0 = AR2;
    XCDP = AR5;
    ST1_55 |= 0x240;
    BLOCK_REPEAT(BRC + 1, loc_2A1E0)  /* loop through loc_2A1E0 */
    AC0 = rnd(*AR7-- * *CDP);  /* hidden in IDA */
    || AC1 = rnd(*AR1++ * *CDP--);
loc_2A1E0:
    *AR0++ = HI(AC1);
    || *AR4-- = HI(AC0);
loc_2A1E4:
    FRCT = 0;
    SATD = 0;
    T0 = 0;
    || T1 -= AR3;
    sub_2B5C0();
    XAR7 = POP();
    XAR5 = POP();
    T2 = POP();
    return;
}

/* @@ 0x0002A1F8 sub_2A1F8 | 85B | lifted | callers(2): sub_24674, sub_2A24D */
void sub_2A1F8(void)
{
    PUSH(T2); PUSH(T3);
    PUSH(XAR6);
    PUSH(XAR7);
    SP += -1;
    T2 = SP[0x8];
    || AR6 = T1;
    T1 = AR4;
    || AC0 = 1;
    XAR7 = AR0;
    || AC0 = AC0 << T2;
    SP[0x0] = T0;
    || T3 = AC0;
    XAR0 = dbl(ST0);
    T0 = T3;
    sub_2A187();
    T1 = T2;
    XAR0 = dbl(ST0);
    T0 = AR6 + SP[0x0];
    AR1 = SP[0x9];
    sub_25D49();
    AC0 = XAR7;
    || T2 = T0;
    if (AC0 == 0) goto loc_2A241;
    || T0 = T3;
    XAR0 = AR7;
    || T2 = (ulong)T2 << 1;
    T0 = T0 >> 1;
    T0 += SP[0x9];
    XAR1 = dbl(ST0);
    sub_2818E();
loc_2A241:
    T0 = T2;
    SP += 1;
    XAR7 = POP();
    XAR6 = POP();
    T2 = POP(); T3 = POP();
    return;
}

/* @@ 0x0002A24D sub_2A24D | 107B | lifted | callers(2): sub_23A2B, sub_23CEF */
void sub_2A24D(void)
{
    PUSH(T2); PUSH(T3);
    PUSH(XAR5);
    PUSH(XAR7);
    PUSH(XAR6);
    SP += -0x108;
    XAR6 = XSP;
    XAR5 = AR2;
    XAR7 = AR4;
    || T2 = T1;
    dbl(SP[0x4]) = XAR0;
    ST0 = 0;
    || T3 = T0;
    ST1 = AR3;
    || T0 = T2;
    XAR0 = SP[0x8];
    sub_2B5D4();
    XAR1 = SP[0x8];
    XAR2 = ST0;
    T0 = T2;
    XAR0 = SP[0x8];
    sub_2821D();
    AR1 = *(AR6 + 0x10f);
    SP[0x3] = AR1;
    AR1 = *(AR6 + 0x10e);
    dbl(SP[0x0]) = XAR7;
    XAR2 = AR5;
    SP[0x2] = AR1;
    AR4 = ST1;
    XAR0 = dbl(SP[0x4]);
    T0 = ST0;
    || T1 = T3;
    AR3 = T2;
    XAR1 = SP[0x8];
    sub_2A1F8();
    SP += 0x108;
    XAR6 = POP();
    XAR7 = POP();
    XAR5 = POP();
    T2 = POP(); T3 = POP();
    return;
}

/* @@ 0x0002A2B8 sub_2A2B8 | 183B | lifted | callers(2): sub_253D6, sub_2A36F */
void sub_2A2B8(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR6);
    PUSH(XAR7);
    if (T0 <= 0) goto loc_2A367;
    AR3 = T0 - 1;
    BRC0 = AR3;
    XAR3 = AR2;
    T2 = 0x7c20;
    T3 = 0x78ab;
    AR6 = 0x78af;
    AR3 += 6;
    BLOCK_REPEAT(BRC + 1, loc_2A364)  /* loop through loc_2A364 */
    AC1 = dbl(*AR0);
    || AR3 -= 6;
    AC1 = AC1 >> 3;
    AC3 = dbl(*AR3++);
    || T0 = 4;
    AC1 -= (AC3 >> 3);
    AC0 = *(AR3 + 1) * T3 /* unsigned */;
    AC0 = AC0 >> 15;
    || FRCT = 1;
    AC0 = AC0 + *AR3 * T3;
    || FRCT = 0;
    AC0 = AC0 >> 3;
    AC0 += AC1;
    || T1 = AR6;
    AC3 = AC0 << 3;
    AC3 = SAT(AC3);
    dbl(*AR3--) = AC3;
    dbl(*POSTADD(AR3, T0)) = dbl(*AR0++);
    XAR4 = AR3;
    || M40 = 1;
    AC3 = dbl(*POSTADD(AR3, T0));
    AC3 = dbl(*POSTADD(AR3, -T0));
    || AC0 -= (AC3 >> 2);
    AC1 = dbl(*POSTADD(AR3, T0));
    || AC0 += (AC3 >> 3);
    dbl(*AR3) = AC1;
    || AR3 -= 6;
    dbl(*AR4) = dbl(*POSTADD(AR3, T0));
    AC2 = dbl(*AR3);
    || M40 = 0;
    AC1 = *(AR3 + 1) * T2 /* unsigned */;
    AC1 = AC1 >> 15;
    || FRCT = 1;
    AC1 = AC1 + *POSTADD(AR3, T0) * T2;
    || FRCT = 0;
    AC2 = dbl(*AR3);
    || AC0 += (AC1 >> 2);
    XAR4 = AR3;
    AC1 = *(AR3 + 1) * T1 /* unsigned */;
    AC1 = AC1 >> 15;
    || FRCT = 1;
    AC1 = AC1 + *POSTADD(AR3, -T0) * T1;
    || FRCT = 0;
    dbl(*AR4) = dbl(*AR3);
    || AC0 -= (AC1 >> 3);
    AC3 = AC0 << 3;
    AC3 = SAT(AC3);
    dbl(*AR3) = AC3;
loc_2A364:
    dbl(*AR1++) = AC3;
loc_2A367:
    XAR7 = POP();
    XAR6 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x0002A36F sub_2A36F | 119B | lifted | callers(1): sub_24BF4 */
void sub_2A36F(void)
{
    PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR6);
    SP += -0xa8;
    XAR6 = XSP;
    XAR4 = AR0;
    XAR5 = AR1;
    || T2 = T0;
    if (T2 <= 0) goto loc_2A39C;
    AR1 = T2 - 1;
    AC0 = (*AR2++ << 16);
    || BRC0 = AR1;
    XAR3 = SP[0x0];
    || BLOCK_REPEAT(BRC + 1, loc_2A397)  /* loop through loc_2A397 */
    AC0 = AC0 >> 2;
loc_2A397:
    AC0 = (*AR2++ << 16);
    || dbl(*AR3++) = AC0;
loc_2A39C:
    XAR0 = SP[0x0];
    XAR1 = SP[0x0];
    XAR2 = AR4;
    sub_2A2B8();
    if (T2 <= 0) goto loc_2A3D9;
    AR1 = T2 - 1;
    XAR2 = SP[0x0];
    AC1 = (-0xeac << 16);
    BRC0 = AR1;
    T1 = 0x3c55;
    XAR3 = (AR2 + 1);
    AC2 = (ulong)AC1 << 0;
    T0 = 2;
    BLOCK_REPEAT(BRC + 1, loc_2A3D4)  /* loop through loc_2A3D4 */
    AC0 = *POSTADD(AR3, T0) * T1 /* unsigned */;
    AC0 = AC0 >> 14;
    AC0 = AC0 + *POSTADD(AR2, T0) * AC2;
    || SATD = 1;
    AC0 = AC0 << 2;
loc_2A3D4:
    *AR5++ = rnd(HI(saturate(AC0)));
    || SATD = 0;
loc_2A3D9:
    SP += 0xa8;
    XAR6 = POP();
    XAR5 = POP();
    T2 = POP();
    return;
}

/* @@ 0x0002A3E6 sub_2A3E6 | 144B | lifted | callers(2): sub_2A476, sub_2A4E5 */
void sub_2A3E6(void)
{
    PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR6);
    PUSH(XAR7);
    SP += -1;
    XAR7 = AR0;
    XAR6 = AR1;
    AR0 += 0x14;
    || T2 = T0;
    *(AR7 + 0x13) = 0;
    sub_2B5D4();
    XAR5 = (AR7 + 0x13);
    AR1 = 0x40;
    XAR3 = AR6;
    AR3 += T2;
    || TC1 = (T2 >= AR1);
    AC0 = (*(AR3 + -1) << 16);
    if (TC1) goto loc_2A43D;
    AR1 = 0x3f;
    AR1 -= T2;
    BRC0 = AR1;
    XAR3 = (AR7 + 0x14);
    AR3 += T2;
    || SATD = 1;
    AC2 = (0x5c5 << 16);
    CSR = AR1;
    REPEAT(CSR + 1)  /* next instruction */
    || AC0 -= AC2;
    *AR3++ = HI(AC0);
    || AC0 -= AC2;
loc_2A43D:
    AR1 = 0x2e;
    TC1 = (T2 < AR1);
    XAR3 = (AR5 + 0x3f);
    if (TC1) goto loc_2A45C;
    AR1 = T2 - 0x2e;
    CSR = AR1;
    XAR2 = (AR5 + 0x41);
    REPEAT(CSR + 1)  /* next instruction */
    *AR2++ = *AR3--;
loc_2A45C:
    XAR3 = AR5;
    AR5++;
    AR3--;
    || REPEAT(0x12 + 1)  /* next instruction */
    *AR3-- = *AR5++;
    SATD = 0;
    SP += 1;
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T2 = POP();
    return;
}

/* @@ 0x0002A476 sub_2A476 | 111B | lifted | callers(1): sub_2A4E5 */
void sub_2A476(void)
{
    PUSH(T3); PUSH(T2);
    SP += -3;
    T2 = T0;
    dbl(SP[0x0]) = XAR0;
    if (T2 <= 0) goto loc_2A45C;
    XAR2 = XAR1;
    AR1 += 0x15;
    AR2 += 0x13;
    T3 = T2 - 1;
    BRC0 = T3;
    FRCT = 1;
    SMUL = 1;
    T1 = 0xe;
    T0 = 2;
    BLOCK_REPEAT(BRC + 1, loc_2A4C5)  /* loop through loc_2A4C5 */
    || AC1 = 0;
    XCDP = &word_1975A;
    REPEAT(9 + 1)  /* next instruction */
    || AC0 = 0;
    AC1 = AC1 + *POSTADD(AR2, -T0) * *CDP;  /* hidden in IDA */
    || AC0 = AC0 + *POSTADD(AR1, T0) * *CDP++;
    AR1 -= 0x13;
    || AC0 -= AC1;
    AC1 = AC0 >> 14;
    AR3 = HI(AC1);
    AR2 += 0x15;
    || HI(AC2) = AR3;
    if (AC2 < 0) AC2 += (1 << 16);
    AC0 -= (AC2 << T1);
loc_2A4C5:
    *AR0++ = HI((AC0 << 1));
    || AC1 = 0;
    SMUL = 0;
    FRCT = 0;
    XAR0 = dbl(SP[0x0]);
    T1 = 0x38;
    AR0 += T2;
    || T0 = 0;
    sub_2B5C0();
    || T1 -= T2;
    SP += 3;
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x0002A4E5 sub_2A4E5 | 36B | lifted | callers(1): sub_253D6 */
void sub_2A4E5(void)
{
    PUSH(T2);
    PUSH(XAR5);
    SP += -0x69;
    XAR5 = AR0;
    XAR0 = SP[0x0];
    || T2 = T0;
    sub_2A3E6();
    XAR1 = SP[0x0];
    XAR0 = AR5;
    || T0 = T2;
    sub_2A476();
    SP += 0x69;
    XAR5 = POP();
    T2 = POP();
    return;
}

/* @@ 0x0002A509 sub_2A509 | 128B | lifted | callers(1): sub_2668F */
void sub_2A509(void)
{
    SP += -5;
    BRC0 = 0x16;
    dbl(SP[0x0]) = AC0;
    AC2 = 0x40;
    AC2 = AC2 << 16;
    AC1 = 0;
    BLOCK_REPEAT(BRC + 1, loc_2A52E)  /* loop through loc_2A52E */
    AC3 = AC0;
    AC1 = (ulong)AC1 << 1;
    AC3 &= AC2;
    if (AC3 != 0) AC1 ^= 1 << SP[0];
    AC3 = AC1 & 0x800;
    AC2 = AC2 >> 1;
loc_2A52E:
    if (AC3 != 0) AC1 = AC1 ^ 0x475;
    T0 = 3;
    XAR1 = SP[0x2];
    || T1 = 0;
    XAR0 = SP[0x0];
    || AR2 = 0;
    dbl(SP[0x2]) = AC1;
    || AR3 = 0;
    sub_2A589();
    if (T0 != 0) AC0 = dbl(SP[0x0]);
    if (T0 != 0) goto loc_2A585;
    AR3 = 0x366;
    XAR1 = SP[0x2];
    || AR2 = 1;
    T1 = 0x366;
    XAR0 = SP[0x0];
    || T0 = 2;
    sub_2A589();
    if (T0 != 0) AC0 = dbl(SP[0x0]);
    if (T0 != 0) goto loc_2A585;
    AR3 = 0x6cc;
    XAR1 = SP[0x2];
    || AR2 = 2;
    T1 = 0x6cc;
    XAR0 = SP[0x0];
    || T0 = 2;
    sub_2A589();
    AC0 = dbl(SP[0x0]);
loc_2A585:
    SP += 5;
    return;
}

/* @@ 0x0002A589 sub_2A589 | 160B | lifted | callers(1): sub_2A509 */
void sub_2A589(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR6);
    PUSH(XAR7);
    SP += -5;
    XAR5 = AR0;
    XAR7 = AR1;
    AR6 = 0x16;
    T2 = *(AR7 + 1);
    SP[0x3] = T0;
    SP[0x2] = T1;
    SP[0x1] = AR2;
    SP[0x0] = AR3;
    || AR1 = 0;
    SP[0x4] = AR1;
    AC2 = 1;
    AC2 = AC2 << 11;
    AC2 -= 1;
    AR1 = SP[0x3];
    BRC0 = 0x16;
    BLOCK_REPEAT(BRC + 1, loc_2A5D7)  /* loop through loc_2A5D7 */
    T2 = T2 & 0x7ff;
    AC0 = SP[0x2];
    AC0 ^= T2;
    T0 = POPCOUNT(AC0 & AC2); TC1 = T0 & 1;
    TC2 = (AR1 >= T0);
    if (!TC2) T2 = (ulong)T2 << 1;
    TC1 = (T2 >> SP[0xb]) & 1;
    if (TC1 && !TC2) T2 = T2 ^ 0x475;
loc_2A5D7:
    if (!TC2) AR6 -= 1;
    AC0 = T2;
    dbl(*AR7) = AC0;
    AR1 = SP[0x1];
    || if (AR6 < 0) goto loc_2A60B;
    T2 = T2 ^ SP[0x0];
    || HI(AC0) = AR1;
    T1 = AR6 + 1;
    || AC1 = T2;
    AC1 |= AC0;
    T1 = AR6 - 0x16;
    || AC0 = AC1 << T1;
    AC2 = AC1 << T1;
    AC0 = dbl(*AR5);
    || AC2 ^= AC0;
    dbl(*AR7) = AC1;
    || AC0 ^= AC2;
    dbl(*AR5) = AC0;
    || AR1 = 1;
    SP[0x4] = AR1;
loc_2A60B:
    T0 = SP[0x4];
    XAR3 = &0x7fffff;
    AC1 = dbl(*AR5);
    AC0 = XAR3;
    AC0 &= AC1;
    dbl(*AR5) = AC0;
    SP += 5;
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x0002A629 sub_2A629 | 136B | lifted | callers(4): sub_20EEE, sub_213DB, sub_21602, sub_2181A */
void sub_2A629(void)
{
    AR2 = 0x80;
    TC1 = (AR2 < T0);
    if (TC1) goto loc_2A688;
    AR2 = 0x40;
    TC1 = (AR2 < T0);
    if (TC1) goto loc_2A684;
    AR2 = 0x20;
    TC1 = (AR2 < T0);
    if (TC1) goto loc_2A680;
    AR2 = 0x10;
    TC1 = (AR2 < T0);
    if (TC1) goto loc_2A67C;
    AR2 = 8;
    TC1 = (AR2 < T0);
    if (TC1) goto loc_2A678;
    AR2 = 4;
    TC1 = (AR2 < T0);
    if (TC1) goto loc_2A674;
    AR2 = 2;
    TC1 = (AR2 < T0);
    if (TC1) goto loc_2A68A;
    TC1 = (T0 >= AR2);
    AR2 = 0;
    if (TC1) AR2 = 1;
    goto loc_2A68A;
loc_2A674:
    goto loc_2A68A;
    || AR2 = 3;
loc_2A678:
    goto loc_2A68A;
    || AR2 = 4;
loc_2A67C:
    goto loc_2A68A;
    || AR2 = 5;
loc_2A680:
    goto loc_2A68A;
    || AR2 = 6;
loc_2A684:
    goto loc_2A68A;
    || AR2 = 7;
loc_2A688:
    AR2 = 8;
loc_2A68A:
    AC0 = 0;
    if (T0 <= 0) goto loc_2A6A0;
    AR3 = T0 - 1;
    BRC0 = AR3;
    BLOCK_REPEAT(BRC + 1, loc_2A69E)  /* loop through loc_2A69E */
    || T1 = -AR2;
    AC1 = dbl(*AR0++);
    AC1 = AC1 << T1;
loc_2A69E:
    AC0 += AC1;
loc_2A6A0:
    AR2 += *AR1;
    || AC1 = AC0 << 0;
    T1 = EXP(AC1);
    AR2 -= T1;
    *AR1 = AR2;
    AC0 = AC0 << T1;
    return;
}

/* @@ 0x0002A6B1 sub_2A6B1 | 131B | lifted | callers(3): sub_25E54, sub_2613C, sub_26E50 */
void sub_2A6B1(void)
{
    AR3 = 0x80;
    TC1 = (AR3 < T0);
    if (TC1) goto loc_2A709;
    AR3 = 0x40;
    TC1 = (AR3 < T0);
    if (TC1) goto loc_2A705;
    AR3 = 0x20;
    TC1 = (AR3 < T0);
    if (TC1) goto loc_2A701;
    AR3 = 0x10;
    TC1 = (AR3 < T0);
    if (TC1) goto loc_2A6FD;
    AR3 = 8;
    TC1 = (AR3 < T0);
    if (TC1) goto loc_2A6F9;
    AR3 = 4;
    TC1 = (AR3 < T0);
    if (TC1) goto loc_2A6F5;
    AR3 = 2;
    TC1 = (AR3 < T0);
    AR3 = 1;
    if (TC1) AR3 = 2;
    goto loc_2A70B;
loc_2A6F5:
    goto loc_2A70B;
    || AR3 = 3;
loc_2A6F9:
    goto loc_2A70B;
    || AR3 = 4;
loc_2A6FD:
    goto loc_2A70B;
    || AR3 = 5;
loc_2A701:
    goto loc_2A70B;
    || AR3 = 6;
loc_2A705:
    goto loc_2A70B;
    || AR3 = 7;
loc_2A709:
    AR3 = 8;
loc_2A70B:
    AC0 = 0;
    if (T0 <= 0) goto loc_2A726;
    T1 = T0 - 1;
    BRC0 = T1;
    AR4 = AR3 - 1;
    BLOCK_REPEAT(BRC + 1, loc_2A724)  /* loop through loc_2A724 */
    || T1 = -AR4;
    AC1 = *AR2++ * *AR1++;
    AC1 = AC1 << T1;
loc_2A724:
    AC0 += AC1;
loc_2A726:
    AC1 = AC0 << 0;
    T1 = EXP(AC1);
    AR3 -= T1;
    *AR0 = AR3;
    AC0 = AC0 << T1;
    return;
}

/* @@ 0x0002A734 sub_2A734 | 29B | lifted | callers(3): sub_26766, sub_2A751, sub_2B60B */
void sub_2A734(void)
{
    if (T1 <= 0) goto loc_2A74C;
    AR1 = T1 - 1;
    BRC0 = AR1;
    XAR3 = AR0;
    AR3 += AR1;
    || BLOCK_REPEAT(BRC + 1, loc_2A74A)  /* loop through loc_2A74A */
    T0 = T0 >> 1;
    || AC0 = T0 & 1;
loc_2A74A:
    *AR3-- = AC0;
loc_2A74C:
    AR0 += T1;
    || return;
}

/* @@ 0x0002A751 sub_2A751 | 69B | lifted | callers(0):  */
void sub_2A751(void)
{
    PUSH(T3); PUSH(T2);
    AR5 = T0;
    || PUSH(XAR5);
    XAR2 = AR1;
    AR1 = 0x10;
    || AC0 = AR5;
    TC1 = (AR5 < AR1);
    || AC0 = AC0 >> 4;
    T3 = AC0;
    if (TC1) goto loc_2A77E;
    T1 = 0x10;
    || T2 = T3;
    XAR4 = AR2;
loc_2A774:
    T0 = *AR4++;
    sub_2A734();
    T2 -= 1;
    if (T2 != 0) goto loc_2A774;
loc_2A77E:
    AC0 = T3;
    AC0 = AC0 << 4;
    AR5 -= AC0;
    if (AR5 <= 0) goto loc_2A790;
    T0 = T3;
    T0 = *(AR2 + T0);
    || T1 = AR5;
    sub_2A734();
loc_2A790:
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x0002A796 sub_2A796 | 28B | lifted | callers(1): sub_2B133 */
void sub_2A796(void)
{
    if (T0 <= 0) goto loc_2A7AE;
    AR1 = T0 - 1;
    BRC0 = AR1;
    XAR3 = AR0;
    AR3 += AR1;
    || BLOCK_REPEAT(BRC + 1, loc_2A7AA)  /* loop through loc_2A7AA */
    AC1 = AC0 & 1;
loc_2A7AA:
    *AR3-- = AC1;
    || AC0 = AC0 >> 1;
loc_2A7AE:
    POSTADD(AR0, T0;
    return;
}

/* @@ 0x0002A7B2 sub_2A7B2 | 21B | lifted | callers(3): sub_2A7C7, sub_2B133, sub_2B5E8 */
void sub_2A7B2(void)
{
    AC0 = 0;
    if (T0 <= 0) goto loc_2A7C3;
    AR1 = T0 - 1;
    BRC0 = AR1;
    BLOCK_REPEAT(BRC + 1, loc_2A7C0)  /* loop through loc_2A7C0 */
    AC0 = AC0 << 1;
loc_2A7C0:
    AC0 = AC0 | *AR0++;
loc_2A7C3:
    T0 = AC0;
    return;
}

/* @@ 0x0002A7C7 sub_2A7C7 | 92B | lifted | callers(0):  */
void sub_2A7C7(void)
{
    T3 = T1;
    || PUSH(T3); PUSH(T2);
    XAR2 = AR1;
    AR1 = 0x10;
    || AC0 = T3;
    AC0 = AC0 >> 4;
    || TC1 = (T3 < AR1);
    SP += -1;
    XAR3 = AR0;
    || T2 = AC0;
    if (TC1) goto loc_2A7FD;
    XAR4 = AR3;
    || T1 = T2;
loc_2A7E9:
    XAR0 = AR2;
    T0 = 0x10;
    sub_2A7B2();
    T1 -= 1;
    AR2 += 0x10;  /* hidden in IDA */
    || *AR4++ = T0;
    if (T1 != 0) goto loc_2A7E9;
loc_2A7FD:
    AC0 = T2;
    AC0 = AC0 << 4;
    T3 -= AC0;
    if (T3 <= 0) goto loc_2A81D;
    XAR0 = AR2;
    || T0 = T3;
    sub_2A7B2();
    T0 = T2;
    || AC0 = T0;
    T1 = 0x10;
    T1 -= T3;
    AC0 = AC0 << T1;
    *(AR3 + T0) = AC0;
loc_2A81D:
    SP += 1;
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x0002A823 sub_2A823 | 20B | lifted | callers(0):  */
void sub_2A823(void)
{
    AC0 = 0;
    if (T0 <= 0) goto locret_2A835;
    AR1 = T0 - 1;
    BRC0 = AR1;
    BLOCK_REPEAT(BRC + 1, loc_2A833)  /* loop through loc_2A833 */
    AC1 = *AR0++;
    || AC0 = AC0 << 1;
loc_2A833:
    AC0 |= AC1;
locret_2A835:
    return;
}

/* @@ 0x0002A837 sub_2A837 | 256B | lifted | callers(1): sub_22EE6 */
void sub_2A837(void)
{
    AR4 = T0;
    || PUSH(T3); PUSH(T2);
    SP += -1;
    if (T1 <= 0) goto loc_2A8A0;
    AR3 = T1;
    T2 = AR3 - 1;
    T3 = 0x199a;
    XAR3 = AR1;
    AR3 += T2;
    AR3 = *AR3;
    TC1 = (AR3 >= T3);
    if (TC1) goto loc_2A8A0;
    T0 = T1;
    AC1 = (*(AR1 + T0) << 16);
    || HI(AC0) = AR3;
    AC1 = AC1 >> 1;
    TC1 = (AC0 >= AC1);
    if (TC1) goto loc_2A8A0;
    AR3 = T1;
    T0 = AR3 + 1;
    AC1 = (*(AR1 + T0) << 16);
    AC1 = AC1 >> 1;
    TC1 = (AC0 >= AC1);
    if (TC1) goto loc_2A8A0;
    T0 = T2;
    AC0 = (*(AR0 + T0) << 16);
    || T0 = T1;
    AC0 = (*(AR0 + T0) << 16);
    || AC1 = AC0 >> 1;
    AC2 = AC0 | 0;
    AC2 -= AC1;
    AC2 = AC2 << 0;
    || SATD = 1;
    SATD = 0;
    || AC2 = abs(AC2);
    AC1 = AC1 >> 2;
    TC1 = (AC2 >= AC1);
    if (TC1) goto loc_2A8A0;
    AC0 = AC0 << 1;
loc_2A89B:
    goto loc_2A918;
    || T0 = HI(AC0);
loc_2A8A0:
    T0 = T1;
    T2 = 0x3334;
    AR3 = *(AR1 + T0);
    TC1 = (AR3 < T2);
    if (TC1) goto loc_2A916;
    T0 = AR2;
    T1 = 0x3333;
    AR3 = *(AR1 + T0);
    TC1 = (AR3 < T1);
    if (TC1) goto loc_2A8DD;
    BRC0 = 3;
    XAR3 = AR1;
    || T2 = 1;
    AR2 = *AR1;
    || T0 = 0;
    AR3++;
    || BLOCK_REPEAT(BRC + 1, loc_2A8D7)  /* loop through loc_2A8D7 */
    T1 = *AR3++;
    TC1 = (T1 >= AR2);
    if (!TC1) T0 = T2;
    T2 += 1;
loc_2A8D7:
    if (!TC1) AR2 = *(AR1 + T0);
    goto loc_2A8DF;
loc_2A8DD:
    AR2 = *(AR1 + T0);
loc_2A8DF:
    AR1 = 0x3333;
    TC1 = (AR2 < AR1);
    if (TC1) goto loc_2A916;
    XAR3 = AR0;
    || BRC0 = 3;
    AC0 = (*AR0 << 16);
    || T0 = 1;
    AR3++;
    || BLOCK_REPEAT(BRC + 1, loc_2A911)  /* loop through loc_2A911 */
    AR1 = *AR3++ - AR4;
    SATA = 1;
    AR2 = abs(AR1);
    SATA = 0;
    AR1 = HI(AC0);
    AR1 -= AR4;
    SATA = 1;
    AR1 = abs(AR1);
    TC1 = (AR2 >= AR1);
    SATA = 0;
    if (!TC1) AC0 = (*(AR0 + T0) << 16);
loc_2A911:
    T0 += 1;
    goto loc_2A89B;
loc_2A916:
    T0 = *(AR0 + T0);
loc_2A918:
    AR1 = 0x6bca;
    TC1 = (AR1 < T0);
    if (TC1) goto loc_2A92D;
    AR1 = 0x1079;
    AC0 = T0;
    AC0 = max(AR1, AC0);
    T0 = AC0;
    goto loc_2A931;
loc_2A92D:
    T0 = 0x6bca;
loc_2A931:
    SP += 1;
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x0002A937 sub_2A937 | 76B | lifted | callers(8): sub_22A89, sub_24D41, sub_251BC, sub_28A00, sub_28B54 */
void sub_2A937(void)
{
    AR1 = 5;
    TC1 = (T0 < AR1);
    if (TC1) goto loc_2A97F;
    AR1 = 0x7a;
    TC1 = (AR1 < T0);
    if (!TC1) T0 = 0;
    if (!TC1) goto locret_2A981;
    AR1 = 0x80;
    TC1 = (T0 < AR1);
    if (TC1) goto loc_2A97F;
    AR1 = 0x90;
    TC1 = (T0 >= AR1);
    if (!TC1) T0 = 1;
    if (!TC1) goto locret_2A981;
    AR1 = 0xa0;
    TC1 = (T0 >= AR1);
    if (!TC1) T0 = 3;
    if (!TC1) goto locret_2A981;
    AR1 = 0xa4;
    TC1 = (T0 >= AR1);
    if (!TC1) T0 = 2;
    if (!TC1) goto locret_2A981;
loc_2A97F:
    T0 = 4;
locret_2A981:
    return;
}

/* @@ 0x0002A983 sub_2A983 | 51B | lifted | callers(1): sub_2A9B6 */
void sub_2A983(void)
{
    AR1 = 4;
    TC1 = (T0 >= AR1);
    if (TC1) goto loc_2A997;
    AR1 = -0x3c;
    AC0 = T0;
    AC0 = max(AR1, AC0);
    goto loc_2A999;
    || T1 = AC0;
loc_2A997:
    T1 = 3;
loc_2A999:
    AC0 = (-0x55ea << 16);
    AC1 = (ulong)AC0 << 0;
    AC0 = (0x73ca << 16);
    AC0 = AC0 >> 9;
    AC1 = (0x800 << 16);
    || AC0 = AC0 + AC1 * T1;
    AC0 = AC0 << 9;
    AC0 -= AC1;
    T0 = HI(AC0);
    return;
}

/* @@ 0x0002A9B6 sub_2A9B6 | 64B | lifted | callers(2): sub_24D41, sub_28C83 */
void sub_2A9B6(void)
{
    SP += -1;
    sub_2A937();
    if (T0 == 0) goto loc_2A9E9;
    AR2 = 1;
    AR1 = T0 - 1;
    TC1 = ((uint)AR2 >= AR1);
    if (!TC1) T0 = 0;
    if (!TC1) *AR0 = 0;
    if (!TC1) goto loc_2A9F2;
    T0 = T1;
    sub_2A983();
    AC1 = (0x800 << 16);
    || HI(AC0) = T0;
    AC0 -= AC1;
    AC0 = (ulong)AC0 >> 16;
    *AR0 = T0;
    || T0 = AC0;
    goto loc_2A9EE;
loc_2A9E9:
    T0 = T1;
    sub_2A983();
loc_2A9EE:
    *AR0 = T0;
    || T0 = 1;
loc_2A9F2:
    SP += 1;
    return;
}

/* @@ 0x0002A9F6 sub_2A9F6 | 54B | lifted | callers(2): sub_28B54, sub_2B420 */
void sub_2A9F6(void)
{
    AC0 = (0x800 << 16);
    || HI(AC1) = T0;
    AC0 += AC1;
    AC0 = AC0 << 0;
    AC1 = (0x73ca << 16);
    AC0 -= AC1;
    AC0 = (-0x3f58 << 16);
    || T1 = HI(AC0);
    AC0 = (ulong)AC0 << 0;
    AC0 = T1 * AC0;
    AC0 = AC0 >> 8;
    AC0 = rnd(AC0);
    T0 = HI(AC0);
    || AR1 = 4;
    TC1 = (T0 >= AR1);
    if (!TC1) AR1 = -0x3c;
    T0 = max(AR1, T0);
    if (TC1) T0 = 3;
    return;
}

/* @@ 0x0002AA2C sub_2AA2C | 241B | lifted | callers(3): sub_26A31, sub_27260, sub_278FD */
void sub_2AA2C(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR6);
    PUSH(XAR7);
    SP += -0x3c;
    XAR7 = AR0;
    XAR0 = XSP;
    AR0 += 0;
    T2 = T1;
    AR5 = T0;
    || AR1 = 2;
    TC1 = (AR5 < AR1);
    if (TC1) goto loc_2AA89;
    TC1 = (AR1 >= AR5);
    if (TC1) goto loc_2AA85;
    AR1 = 4;
    TC1 = (AR1 >= AR5);
    if (TC1) goto loc_2AA81;
    AR1 = 8;
    TC1 = (AR1 >= AR5);
    if (TC1) goto loc_2AA7D;
    AR1 = 0x10;
    TC1 = (AR1 >= AR5);
    if (TC1) goto loc_2AA79;
    AR1 = 0x20;
    TC1 = (AR1 < AR5);
    AR6 = -5;
    if (TC1) AR6 = -6;
    goto loc_2AA8B;
loc_2AA79:
    goto loc_2AA8B;
    || AR6 = -4;
loc_2AA7D:
    goto loc_2AA8B;
    || AR6 = -3;
loc_2AA81:
    goto loc_2AA8B;
    || AR6 = -2;
loc_2AA85:
    goto loc_2AA8B;
    || AR6 = -1;
loc_2AA89:
    AR6 = 0;
loc_2AA8B:
    SP[0x38] = AR6;
    XAR1 = AR7;
    || AR5 = T0;
    AR2 = T0 - 1;
    CSR = AR2;
    REPEAT(CSR + 1)  /* next instruction */
    *AR0++ = *AR1++;
    T0 = AR5;
    AR2 = AR5;
    XAR3 = &word_19540;
    AR2 = min(T2, AR2);
    AR1 = *(AR3 + T0);
    if (AR2 <= 0) goto loc_2AB0D;
    XAR6 = XSP;
    AR0 += 0;
    AR2 -= 1;
    BRC0 = AR2;
    XAR4 = AR7;
    || AC3 = 0;
    XAR2 = &word_18CB4;
    T2 = AR5 - 1;
    BRC1 = T2;
    M40 = 1;
    FRCT = 1;
    T3 = AR1;
    BLOCK_REPEAT(BRC + 1, loc_2AB08)  /* loop through loc_2AB08 */
    || T1 = 0;
    XAR3 = XAR6;
    || AC0 = AC3 >> 1;
    AC1 = AC0 + 0x40;
    T2 = SP[0x38];
    BLOCK_REPEAT(BRC + 1, loc_2AAF5)  /* loop through loc_2AAF5 */
    || AC0 = 0;
    dbl(SP[0x3a]) = AC0;
    || AC2 = AC1 >> 7;
    T0 = AC2 & 0x1ff;
    || AC1 += AC3;
    AC0 = *(AR2 + T0) * *AR3++;
    AC0 = AC0 << T2;
loc_2AAF5:
    AC0 += dbl(SP[0x3a]);
    T2 = 0;
    T2 = -EXP(AC0);
    if (AC0 != 0) AC0 = MANT(AC0);
    T2 -= SP[0x38];
    || AC0 = T3 * AC0;
    AC0 = AC0 << T2;
    || T1 += 1;
loc_2AB08:
    *AR4++ = rnd(HI(AC0));
    || AC3 += AR1;
loc_2AB0D:
    M40 = 0;
    FRCT = 0;
    SP += 0x3c;
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x0002AB1D sub_2AB1D | 62B | lifted | callers(1): sub_2AB5B */
void sub_2AB1D(void)
{
    PUSH(T2);
    AR1 = 0x109a;
    || T2 = T1;
    T1 = -4;
    || TC1 = (T0 >= AR1);
    if (!TC1) T0 = 0x109a;
    sub_240D0();
    AC0 = AC0 << 10;
    AR1 = HI(AC0);
    AC0 = (-0x10fe << 16);
    || HI(AC1) = AR1;
    AC0 -= AC1;
    AC0 = (-0x483a << 16);
    || T1 = HI(AC0);
    AC0 = (ulong)AC0 << 0;
    AC0 = T1 * AC0;
    T1 = T2 - 6;
    || T2 = POP();
    AC0 = AC0 >> 5;
    AC0 = AC0 << T1;
    T0 = HI(AC0);
    return;
}

/* @@ 0x0002AB5B sub_2AB5B | 160B | lifted | callers(2): sub_22A89, sub_22FE6 */
void sub_2AB5B(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR6);
    PUSH(XAR7);
    T2 = AR3;
    XAR7 = AR1;
    || T3 = T1;
    XAR5 = AR0;
    || AR1 = 1;
    XAR6 = AR2;
    || TC1 = (T0 == AR1);
    SP += -2;
    if (TC1) goto loc_2ABD6;
    AR1 = 2;
    TC1 = (T0 == AR1);
    if (TC1) goto loc_2ABA6;
    AR1 = 0x7674;
    *AR5 = 0;
    || TC1 = (T2 == AR1);
    if (!TC1) T1 = T3 - 6;
    if (!TC1) AC0 = 0x3e;
    if (TC1) T1 = T3 - 6;
    if (TC1) AC0 = 0x3c;
    goto loc_2ABC3;
loc_2ABA6:
    AR1 = 0x7674;
    TC1 = (T2 == AR1);
    *AR7 = 0x4000;
    if (TC1) goto loc_2ABC9;
    *AR5 = 0x6014;
    *AR6 = 0xe;
    AC0 = 0x3e;
loc_2ABBF:
    T1 = T3 - 6;
loc_2ABC3:
    AC0 = AC0 << T1;
    SP[0x0] = AC0;
    goto loc_2ABED;
loc_2ABC9:
    *AR5 = 0x5000;
    AC0 = 0x3c;
    *AR6 = 0xf;
    goto loc_2ABBF;
loc_2ABD6:
    T0 = *AR7;
    sub_2AB1D();
    SP[0x0] = T0;
    XAR1 = AR6;
    || AR2 = T2;
    XAR0 = AR7;
    || T1 = T3;
    sub_294E6();
    *AR5 = T0;
loc_2ABED:
    T0 = SP[0x0];
    SP += 2;
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x0002ABFB sub_2ABFB | 133B | lifted | callers(2): sub_22A1D, sub_22BEB */
void sub_2ABFB(void)
{
    PUSH(XAR5);
    PUSH(XAR7);
    XAR5 = AR1;
    SP += -1;
    XAR7 = AR0;
    *AR7 = *AR5;
    AR1 = *AR5;
    AR1 -= 1;
    if (AR1 != 0) goto loc_2AC1E;
    AC0 = dbl(*(AR5 + 4));
    dbl(*(AR7 + 6)) = AC0;
    AR2 = *(AR5 + 7);
    *(AR7 + 0x43) = AR2;
    goto loc_2AC28;
loc_2AC1E:
    AC0 = 0;
    *(AR7 + 0x43) = 0;
    dbl(*(AR7 + 6)) = AC0;
loc_2AC28:
    if (AR1 == 0) goto loc_2AC2D;
    if (T0 == 0) goto loc_2AC73;
loc_2AC2D:
    AR1 = *(AR5 + 2);
    *(AR7 + 1) = AR1;
    AR1 = *(AR5 + 6);
    *(AR7 + 8) = AR1;
    AR0 += 0xa;
    T0 = 0x38;
    XAR1 = AR5;
    AR1 += 8;
    sub_2B5D4();
    AR1 = 0x38;
    AR2 = *(AR5 + 2);
    TC1 = (AR2 >= AR1);
    if (TC1) goto loc_2AC73;
    AR1 = 0x37;
    AR1 -= AR2;
    BRC0 = AR1;
    XAR3 = AR7;
    AR3 += AR2;
    AR3 += 0xa;
    || BLOCK_REPEAT(BRC + 1, loc_2AC71)  /* loop through loc_2AC71 */
    AC1 = *(AR5 + 2);
    AC0 = XAR5;
    AC0 += AC1;
    XAR2 = AC0;
    AR1 = *(AR2 + 7);
loc_2AC71:
    *AR3++ = AR1;
loc_2AC73:
    *(AR7 + 0x46) = 0;
    SP += 1;
    XAR7 = POP();
    XAR5 = POP();
    return;
}

/* @@ 0x0002AC80 sub_2AC80 | 76B | lifted | callers(1): sub_22BEB */
void sub_2AC80(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR7);
    XAR5 = AR0;
    SP += -0x71;
    XAR0 = SP[0x0];
    || T3 = T0;
    XAR7 = AR2;
    || T2 = AR3;
    sub_2772B();
    XAR0 = SP[0x38];
    || T1 = T2;
    XAR1 = AR7;
    || T0 = T3;
    sub_2772B();
    if (T3 <= 0) goto loc_2ACC2;
    AR1 = T3 - 1;
    BRC0 = AR1;
    XAR2 = SP[0x0];
    XAR3 = SP[0x38];
    || BLOCK_REPEAT(BRC + 1, loc_2ACC0)  /* loop through loc_2ACC0 */
    AC0 = *AR2++;
    AC0 += *AR3++;
    AC0 = AC0 << 15;
loc_2ACC0:
    *AR5++ = HI(AC0);
loc_2ACC2:
    SP += 0x71;
    XAR7 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x0002ACCC sub_2ACCC | 208B | lifted | callers(1): sub_27C6E */
void sub_2ACCC(void)
{
    PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR7);
    SP += -0x20;
    XAR5 = (AR0 + 0x1f);
    XAR1 = XSP;
    AR2 = *AR0;
    XAR4 = SP[0x0];
    XAR7 = XAR0;
    AR2 = AR2 >> 1;
    AR1 += 0x11;
    *AR4 = AR2;
    || AR7 += 1;
    XAR3 = XAR1;
    XAR2 = XAR4;
    || BRC0 = 0xe;
    M40 = 1;
    T0 = -0x11;
    BLOCK_REPEAT(BRC + 1, loc_2AD06)  /* loop through loc_2AD06 */
    || AR2 += 1;
    AC0 = *AR7 + *AR5;
    *AR2++ = (AC0 << T0);
    AC0 = (*AR7++ - *AR5--) << 16;
loc_2AD06:
    *AR3++ = (AC0 << T0);
    XAR3 = XAR4;
    AR2 = *(AR0 + 0x10);
    AR2 = AR2 >> 1;
    *(AR4 + 0x10) = AR2;
    REPEAT(0x10 + 1)  /* next instruction */
    || AC0 = 0;
    AC0 += *AR3++;
    BRC0 = 0xe;
    *(AR0 + 1) = 0;
    || AC0 = AC0 >> 3;
    *AR0 = AC0;
    || T1 = 1;
    BK03 = 0x20;
    AR2LC = 1;
    AR3LC = 1;
    XAR2 = &word_196FE;
    XAR3 = &word_196FE;
    BSA23 = AR2;
    XAR4 = SP[0x0];
    XAR5 = SP[0x0];
    AR5 += 0x11;
    BRC1 = 0xe;
    XAR1 = XAR5;
    AR0 += 2;
    T2 = 9;
    T0 = -0x12;
    BLOCK_REPEAT(BRC + 1, loc_2AD88)  /* loop through loc_2AD88 */
    AC1 = 0;
    || AR3 = T2;
    AC0 = (*AR4++ << 13);
    || AR2 = T1;
    AC2 = *AR4++ * *POSTADD(AR2, T1);
    BLOCK_REPEAT(BRC + 1, loc_2AD79)  /* loop through loc_2AD79 */
    || AC0 += (AC2 >> 2);
    AC2 = *AR4++ * *POSTADD(AR2, T1);
    AC0 += (AC2 >> 2);
    AC2 = *AR5++ * *POSTADD(AR3, T1);
loc_2AD79:
    AC1 += (AC2 >> 2);
    XAR5 = XAR1;
    *AR0++ = HI(AC0);
    || T1 += 1;
    XAR4 = SP[0x0];
    || BRC1 = 0xe;
loc_2AD88:
    *AR0++ = HI(AC1);
    || T2 += 1;
    AR2LC = 0;
    AR3LC = 0;
    M40 = 0;
    SP += 0x20;
    XAR7 = POP();
    XAR5 = POP();
    T2 = POP();
    return;
}

/* @@ 0x0002AD9C sub_2AD9C | 196B | lifted | callers(1): sub_24BF4 */
void sub_2AD9C(void)
{
    PUSH(T2);
    PUSH(XAR5);
    TC1 = (T1 >> SP[0xc]) & 1;
    T2 = AR2;
    XAR5 = AR0;
    || PUSH(XAR7);
    SP += -2;
    if (!TC1) goto loc_2AE3A;
    AC1 = T2;
    AC0 = XAR5;
    AC1 = (ulong)AC1 << 1;
    AC0 += AC1;
    XAR3 = AC0;
    AR3 += 7;
    AC0 = XAR3;
    XAR7 = AC0;
    AR2 = *AR7;
    SP[0x0] = AR2;
    AR2 = *(AR7 + 1);
    SP[0x1] = AR2;
    XAR0 = SP[0x0];
    XAR2 = AR5;
    || T1 = 0;
    sub_2181A();
    AR1 = 0xff;
    TC1 = (T0 != AR1);
    if (TC1) goto loc_2AE1E;
    AR2 = 0x80;
    AR1 = *(AR5 + 4);
    TC1 = (AR1 < AR2);
    if (TC1) goto loc_2AE09;
    AR2 = *(AR5 + 3);
    if (AR2 <= 0) goto loc_2AE09;
    XAR3 = AR5;
    AR3 += T2;
    AR3 += 5;
    *AR3 = AR1;
    *(AR5 + 3) += -1;
    *(AR7 + 1) = -0x4fff;
    *AR7 = -0x4fff;
    goto loc_2AE34;
loc_2AE09:
    XAR3 = AR5;
    AR3 += T2;
    AR3 += 5;
    *AR3 = 0xff;
    *AR7 = 0;
    *(AR7 + 1) = 0;
    goto loc_2AE34;
loc_2AE1E:
    XAR3 = AR5;
    AR3 += T2;
    AR1 = SP[0x0];
    || AR3 += 5;
    *AR3 = T0;
    *AR7 = AR1;
    AR1 = SP[0x1];
    *(AR7 + 1) = AR1;
    *(AR5 + 3) = 0;
loc_2AE34:
    AR1 = *AR3;
    *(AR5 + 4) = AR1;
    goto loc_2AE56;
loc_2AE3A:
    AC1 = T2;
    AC0 = XAR5;
    AC1 = (ulong)AC1 << 1;
    XAR3 = AR5;
    || AC0 += AC1;
    XAR5 = AC0;
    AR3 += T2;
    *(AR3 + 5) = 0xff;
    *(AR5 + 8) = 0;
    *(AR5 + 7) = 0;
loc_2AE56:
    SP += 2;
    XAR7 = POP();
    XAR5 = POP();
    T2 = POP();
    return;
}

/* @@ 0x0002AE60 sub_2AE60 | 95B | lifted | callers(2): sub_26CEB, sub_2AEBF */
void sub_2AE60(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR7);
    T2 = T1;
    XAR5 = AR0;
    || T1 = 0xf;
    SP += -3;
    XAR7 = AR1;
    || AR0 = 5;
    sub_2410F();
    T3 = T0;
    AC0 = T3;
    AC0 += *AR5;
    AR3 = 1;
    || AC0 = AC0 << 16;
    XAR0 = SP[0x2];
    || AC0 = AC0 << 0;
    AR2 = 5;
    || AC0 = AC0 << 0;
    XAR4 = &word_16FB0;
    SP[0x2] = rnd(HI(AC0));
    || T1 = T2;
    XAR1 = &word_187C4;
    dbl(SP[0x0]) = XAR7;
    || T0 = 1;
    sub_28756();
    AC0 = (SP[0x2] << 16);
    || HI(AC1) = T3;
    AC0 = AC0 << 0;
    AC0 -= AC1;
    *AR5 = HI(AC0);
    SP += 3;
    XAR7 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x0002AEBF sub_2AEBF | 90B | lifted | callers(1): sub_22A1D */
void sub_2AEBF(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR6);
    PUSH(XAR7);
    XAR5 = AR0;
    XAR0 = AR1;
    || T3 = T1;
    SP += -2;
    XAR7 = AR2;
    || T2 = T0;
    sub_28383();
    AR6 = T0;
    SP[0x0] = AR6;
    XAR0 = SP[0x0];
    || T1 = T3;
    XAR1 = AR7;
    || T0 = T2;
    sub_2AE60();
    AR1 = SP[0x0];
    *AR5 = AR1;
    AR1 = 0x3e66;
    TC1 = (AR1 >= AR6);
    if (TC1) goto loc_2AF0B;
    AC0 = 0x200;
    || AC1 = AR6;
    AC1 -= SP[0x0];
    TC1 = (AC0 >= AC1);
    if (!TC1) T0 = 1;
    if (!TC1) goto loc_2AF0D;
loc_2AF0B:
    T0 = 0;
loc_2AF0D:
    SP += 2;
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x0002AF19 sub_2AF19 | 185B | lifted | callers(1): sub_22F67 */
void sub_2AF19(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR7);
    PUSH(XAR6);
    SP += -0x106;
    XAR5 = AR1;
    XAR6 = SP[0x0];
    || T3 = T0;
    XAR7 = AR0;
    || T2 = T1;
    AR1 = *(AR6 + 0x10d);
    dbl(*(AR6 + 0x104)) = AC0;
    *(AR6 + 0x102) = AR2;
    T0 = *(AR6 + 0x10c);
    if (AR1 == 0) goto loc_2AF76;
    TC1 = (*AR5 == 3);
    if (TC1) goto loc_2AF76;
    AC1 = T0;
    AC0 = XAR3;
    AC2 = AC1 << 1;
    AC2 += (AC1 << 8);
    AC0 += AC2;
    AC1 = *(AR4 + T0);
    || T0 += 1;
    XAR1 = AC0;
    XAR0 = SP[0x0];
    T1 = *(AR4 + T0);
    XAR2 = AR1;
    || T0 = AC1;
    AR2 += 0x102;
    sub_27F12();
    goto loc_2AF8E;
    || AR2 = T0;
loc_2AF76:
    AC1 = T0;
    AC0 = XAR3;
    AC2 = AC1 << 1;
    AC2 += (AC1 << 8);
    AC0 += AC2;
    XAR3 = AC0;
    XAR2 = SP[0x0];
    || REPEAT(0x80 + 1)  /* next instruction */
    dbl(*AR2++) = dbl(*AR3++);
    AR2 = *(AR4 + T0);
loc_2AF8E:
    AR3 = *(AR6 + 0x102);
    XAR1 = SP[0x0];
    || T1 = T2;
    XAR0 = AR7;
    || T0 = T3;
    sub_27F89();
    XAR0 = AR7;
    || T0 = T2;
    sub_2814E();
    AC0 = dbl(*(AR6 + 0x104));
    AC0 = AC0 & 0x4000;
    if (AC0 == 0) goto loc_2AFC3;
    XAR1 = AR5;
    XAR0 = AR7;
    AR1 += 0x42;
    || T0 = T3;
    sub_280CB();
loc_2AFC3:
    SP += 0x106;
    XAR6 = POP();
    XAR7 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

