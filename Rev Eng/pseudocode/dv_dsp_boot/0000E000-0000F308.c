/* @@ 0x0000E000 sub_E000 | 563B | lifted | callers(1): sub_E233 */
void sub_E000(void)
{
    PUSH(T2);
    PUSH(T3);
    PUSH(XAR5);
    PUSH(XAR7);
    PUSH(XAR6);
    SP += -0x86;
    XAR6 = XSP;
    T3 = 1;
    T2 = 0;
    AC0 = 0;
    dbl(*(AR6 + 0x80)) = AC0;
    AC0 = 2;
    dbl(*(AR6 + 0x82)) = AC0;
    XAR3 = &word_20000;
    dbl(*(AR6 + 0x84)) = XAR3;
    AR7 = 6;
    XAR5 = &word_10000;
loc_E036:
    XAR0 = XSP;
    T0 = *(AR6 + 0x83);
    AC0 = dbl(*(AR6 + 0x84));
    sub_E70B();
    AC0 = dbl(*(AR6 + 0x84));
    AC0 += dbl(*(AR6 + 0x82));
    dbl(*(AR6 + 0x84)) = AC0;
    AC0 = dbl(*(AR6 + 0x82));
    AC0 = AC0 & 1;
    if (AC0 == 0) goto loc_E06A;
    AC0 = dbl(*(AR6 + 0x84));
    AC0 += 1;
    dbl(*(AR6 + 0x84)) = AC0;
loc_E06A:
    AR1 = 3;
    TC1 = (AR1 < T2);
    if (TC1) goto loc_E096;
    TC1 = (T2 == AR1);
    if (TC1) goto loc_E16D;
    if (T2 == 0) goto loc_E1C9;
    AR1 = 1;
    TC1 = ((uint)T2 == AR1);
    if (TC1) goto loc_E207;
    AR1 = 2;
    TC1 = ((uint)T2 == AR1);
    if (TC1) goto loc_E1FC;
    goto loc_E210;
loc_E096:
    AR1 = 4;
    TC1 = ((uint)T2 == AR1);
    if (TC1) goto loc_E124;
    AR1 = 5;
    TC1 = ((uint)T2 == AR1);
    if (!TC1) goto loc_E210;
    AC0 = dbl(*(AR6 + 0x82));
    if (AC0 == 0) goto loc_E0D5;
    XAR2 = XSP;
    AC0 = 0;
loc_E0B6:
    AC1 = XAR2;
    AC1 += AC0;
    XAR3 = AC1;
    AC1 = *AR3;
    AR1 = uns(low_byte(*(AR3 + 1)));
    || AC1 = (ulong)AC1 << 8;
    AR1 += AC1;
    *AR5++ = AR1;
    AC0 += 2;
    AC1 = dbl(*(AR6 + 0x82));
    TC1 = ((uint)AC0 < AC1);
    if (TC1) goto loc_E0B6;
loc_E0D5:
    AC0 = dbl(*(AR6 + 0x80));
    AC0 -= dbl(*(AR6 + 0x82));
    dbl(*(AR6 + 0x80)) = AC0;
    AC0 = dbl(*(AR6 + 0x80));
    if (AC0 == 0) goto loc_E118;
    AC1 = 0x80;
    AC0 = dbl(*(AR6 + 0x80));
    TC1 = ((uint)AC0 < AC1);
    AC0 = 0x80;
    if (!TC1)  /* next instruction */
    dbl(*(AR6 + 0x82)) = AC0;
    if (TC1)  /* next instruction */
    AC0 = dbl(*(AR6 + 0x80));
    AC0 = AC0 & 0xffff;
    if (TC1)  /* next instruction */
    dbl(*(AR6 + 0x82)) = AC0;
    goto loc_E210;
loc_E118:
    T2 = 3;
    AC0 = 2;
    dbl(*(AR6 + 0x82)) = AC0;
    goto loc_E210;
loc_E124:
    AC0 = uns(SP[0x1]);
    AC1 = uns(SP[0x0]);
    AR1 = SP[0x3];
    || AC0 += (AC1 << 8);
    AC0 = (ulong)AC0 << 8;
    AC1 = AR1 & 0xff;
    AC0 += uns(SP[0x2]);
    AC0 = (ulong)AC0 << 8;
    AC1 += AC0;
    AC2 = 0x80;
    AC0 = dbl(*(AR6 + 0x80));
    TC1 = ((uint)AC0 < AC2);
    AC0 = 0x80;
    if (!TC1)  /* next instruction */
    dbl(*(AR6 + 0x82)) = AC0;
    if (TC1)  /* next instruction */
    AC0 = dbl(*(AR6 + 0x80));
    AC0 = AC0 & 0xffff;
    if (TC1)  /* next instruction */
    dbl(*(AR6 + 0x82)) = AC0;
    XAR5 = AC1;
    T2 += 1;
    goto loc_E210;
loc_E16D:
    AR1 = SP[0x1];
    AC1 = uns(SP[0x0]);
    || AC0 = AR1 & 0xff;
    AC0 += (AC1 << 8);
    AC1 = AC0 | 0;
    dbl(*(AR6 + 0x80)) = AC1;
    AC1 = dbl(*(AR6 + 0x80));
    if (AC1 == 0) goto loc_E1C2;
    AC1 = dbl(*(AR6 + 0x80));
    AC1 += 3;
    AC1 = AC1 & 0xfffe;
    dbl(*(AR6 + 0x80)) = AC1;
    AC0 += 3;
    AC0 = AC0 & 0xfffe;
    AC1 = AC0 & 3;
    AC0 -= 2;
    if (AC1 == 0)  /* next instruction */
    dbl(*(AR6 + 0x80)) = AC0;
    AC0 = dbl(*(AR6 + 0x80));
    AC0 = (ulong)AC0 << 1;
    dbl(*(AR6 + 0x80)) = AC0;
    T2 += 1;
    AC0 = 4;
    dbl(*(AR6 + 0x82)) = AC0;
    goto loc_E210;
loc_E1C2:
    T2 = 6;
    goto loc_E210;
    || T3 = 0;
loc_E1C9:
    AR1 = SP[0x1];
    AC1 = uns(SP[0x0]);
    || AC0 = AR1 & 0xff;
    AC0 += (AC1 << 8);
    dbl(*(AR6 + 0x80)) = AC0;
    AC1 = 0x9aa;
    AC0 = dbl(*(AR6 + 0x80));
    TC1 = ((uint)AC0 == AC1);
    if (!TC1) T2 = 6;
    if (!TC1) T3 = 1;
    if (TC1) T2 += 1;
    AC0 = 4;
    if (TC1)  /* next instruction */
    dbl(*(AR6 + 0x82)) = AC0;
    goto loc_E210;
loc_E1FC:
    T2 += 1;
    AC0 = 2;
    dbl(*(AR6 + 0x82)) = AC0;
    goto loc_E210;
loc_E207:
    T2 += 1;
    AC0 = 2;
    dbl(*(AR6 + 0x82)) = AC0;
loc_E210:
    XAR3 = XSP;
    REPEAT(0x7f + 1)  /* next instruction */
    *AR3++ = 0xff;
    TC1 = ((uint)T2 < AR7);
    if (TC1) goto loc_E036;
    T0 = T3;
    SP += 0x86;
    XAR6 = POP();
    XAR7 = POP();
    XAR5 = POP();
    T3 = POP();
    T2 = POP();
    return;
}

/* @@ 0x0000E233 sub_E233 | 23B | lifted | callers(1): sub_F0FE */
void sub_E233(void)
{
    SP += -1;
    sub_E000();
    if (T0 != 0) goto loc_E246;
    sub_E95D();
    AC0 = dbl(dword_100);
    (*AC0)();
loc_E246:
    SP += 1;
    return;
}

/* @@ 0x0000E24A sub_E24A | 92B | lifted | callers(1): sub_E2E5 */
void sub_E24A(void)
{
    PUSH(T2);
    PUSH(XAR6);
    SP += -0x83;
    XAR6 = XSP;
    XAR3 = &word_20000;
    dbl(*(AR6 + 0x80)) = XAR3;
    T2 = 0;
loc_E262:
    XAR0 = XSP;
    AC0 = dbl(*(AR6 + 0x80));
    T0 = 0x80;
    sub_E70B();
    XAR3 = XSP;
    REPEAT(0x7f + 1)  /* next instruction */
    T2 += *AR3++;
    AC0 = dbl(*(AR6 + 0x80));
    XAR3 = &0x40000;
    AC0 += 0x80;
    AC1 = XAR3;
    dbl(*(AR6 + 0x80)) = AC0;
    AC0 = dbl(*(AR6 + 0x80));
    TC1 = ((uint)AC0 < AC1);
    if (TC1) goto loc_E262;
    T0 = T2;
    SP += 0x83;
    XAR6 = POP();
    T2 = POP();
    return;
}

/* @@ 0x0000E2A6 sub_E2A6 | 63B | lifted | callers(1): sub_E2E5 */
void sub_E2A6(void)
{
    PUSH(T2);
    PUSH(XAR5);
    SP += -3;
    XAR5 = AR0;
    dbl(SP[0x0]) = AC0;
    || T2 = T0;
    sub_E7E9();
    sub_E69C();
    TC1 = (T0 >> SP[0]) & 1;
    if (!TC1) goto loc_E2CD;
loc_E2C3:
    sub_E69C();
    TC1 = (T0 >> SP[0]) & 1;
    if (TC1) goto loc_E2C3;
loc_E2CD:
    AC0 = dbl(SP[0x0]);
    XAR0 = AR5;
    || T0 = T2;
    sub_E55F();
    sub_E828();
    SP += 3;
    XAR5 = POP();
    T2 = POP();
    return;
}

/* @@ 0x0000E2E5 sub_E2E5 | 138B | lifted | callers(1): sub_E36F */
void sub_E2E5(void)
{
    PUSH(T2);
    XAR0 = &word_5830;
    AR1 = *AR0;
    if (AR1 == 0) goto loc_E32F;
    AR2 = 1;
    TC1 = ((uint)AR1 == AR2);
    if (!TC1) goto loc_E36B;
    AC0 = *(AR0 + 1);
    AC0 = (ulong)AC0 << 8;
    T2 = AC0 + *(AR0 + 2);
    sub_E24A();
    word_582C = T0;
    TC1 = ((uint)T2 != T0);
    if (TC1) goto loc_E36B;
    AR1 = word_593E;
    if (AR1 == 0) goto loc_E36B;
    XAR3 = &0x3fffc;
    XAR0 = &word_F34A;
    T0 = 4;
    AC0 = XAR3;
    sub_E2A6();
    goto loc_E36B;
loc_E32F:
    AC1 = 0;
    AC0 = dbl(dword_5828);
    AC1 = AC1 | 0xffff;
    TC1 = ((uint)AC1 >= AC0);
    || AR1 = 0;
    if (!TC1) AR1 = 1;
    word_593E = AR1;
    TC1 = (word_593E == 1);
    if (!TC1) goto loc_E361;
    AR0++;
    T0 = 0x80;
    sub_E2A6();
    AC0 = dbl(dword_5828);
loc_E361:
    AC0 += 0x80;
    dbl(dword_5828) = AC0;
loc_E36B:
    T2 = POP();
    return;
}

/* @@ 0x0000E36F sub_E36F | 95B | lifted | callers(1): sub_EBAF */
void sub_E36F(void)
{
    PUSH(T2);
    PUSH(XAR5);
    SP += -1;
    XAR5 = AR0;
    TC1 = (word_5940 == 4);
    if (!TC1) goto loc_E3C6;
    if (T0 <= 0) goto loc_E3C2;
    T2 = T0;
loc_E389:
    XAR3 = &word_5830;
    AR1 = word_5938;
    AC0 = XAR3;
    AC1 = AR1 & 0xffff;
    AC0 += AC1;
    XAR2 = AC0;
    AR1 += 1;
    word_5938 = AR1;
    *AR2 = *AR5++;
    TC1 = (word_5938 == 129);
    if (!TC1) goto loc_E3BD;
    *AR3 = 0;
    sub_E2E5();
    word_5938 = 1;
loc_E3BD:
    T2 -= 1;
    if (T2 != 0) goto loc_E389;
loc_E3C2:
    sub_ED7D();
loc_E3C6:
    SP += 1;
    XAR5 = POP();
    T2 = POP();
    return;
}

/* @@ 0x0000E3CE sub_E3CE | 56B | lifted | callers(1): sub_F0FE */
void sub_E3CE(void)
{
    SP += -5;
    XAR0 = XSP;
    XAR3 = &0x3fffc;
    T0 = 4;
    AC0 = XAR3;
    sub_E70B();
    XAR2 = XSP;
    XAR3 = &word_F34A;
    BRC0 = 3;
    BLOCK_REPEAT(BRC + 1, loc_E3FC)  /* loop through loc_E3FC */
    || T0 = 0;
    AR4 = *AR2;
    || AR1 = *AR3;  /* hidden in IDA */
    TC1 = ((uint)AR4 != AR1);
    if (TC1) goto loc_E400;
    AR3++;
loc_E3FC:
    AR2++;
    goto loc_E402;
loc_E400:
    T0 = 1;
loc_E402:
    SP += 5;
    return;
}

/* @@ 0x0000E406 sub_E406 | 115B | lifted | callers(1): sub_E479 */
void sub_E406(void)
{
    PUSH(XAR5);
    PUSH(XAR6);
    SP += -0x81;
    XAR6 = XSP;
    XAR5 = AR0;
    sub_E7E9();
    AC0 = dbl(*AR5);
    sub_E867();
    sub_E69C();
    TC1 = (T0 >> SP[0]) & 1;
    if (!TC1) goto loc_E432;
loc_E428:
    sub_E69C();
    TC1 = (T0 >> SP[0]) & 1;
    if (TC1) goto loc_E428;
loc_E432:
    sub_E828();
    AC0 = dbl(*AR5);
loc_E439:
    XAR0 = XSP;
    T0 = 0x80;
    sub_E70B();
    XAR3 = XSP;
    BRC0 = 0x7f;
    BLOCK_REPEAT(BRC + 1, loc_E459)  /* loop through loc_E459 */
    TC1 = (*AR3 == 255);
    if (TC1) goto loc_E459;
    AR1 = +AR5;
    AR1 -= 1;
    +AR5 = AR1;
    if (AR1 == 0) goto loc_E45B;
loc_E459:
    AR3++;
loc_E45B:
    AC0 = 0x80;
    AC0 += dbl(*AR5);
    dbl(*AR5) = AC0;
    AC1 = dbl(*(AR5 + 2));
    TC1 = ((uint)AC0 < AC1);
    if (TC1) goto loc_E439;
    SP += 0x81;
    XAR6 = POP();
    XAR5 = POP();
    return;
}

/* @@ 0x0000E479 sub_E479 | 101B | lifted | callers(1): sub_E4DE */
void sub_E479(void)
{
    PUSH(T2);
    PUSH(T3);
    PUSH(XAR5);
    PUSH(XAR6);
    SP += -7;
    TC1 = (word_593A == 2);
    if (!TC1) goto loc_E4CE;
    XAR5 = &word_F30C;
    AR6 = 0;
    T3 = 3;
    T2 = 8;
loc_E499:
    AR1 = T2 & 0xe;
    if (AR1 == 0) goto loc_E4C5;
    AC0 = T3 & 0xffff;
    XAR3 = XSP;
    || AC1 = AC0 << 2;
    AC0 = XAR5;
    AC0 += AC1;
    XAR2 = AC0;
    REPEAT(1 + 1)  /* next instruction */
    dbl(*AR3++) = dbl(*AR2++);
    SP[0x4] = 0x64;
    XAR0 = XSP;
    sub_E406();
    AR1 = SP[0x4];
    if (AR1 == 0) AR6 = 1;
    if (AR1 == 0) T2 = 0;
loc_E4C5:
    T2 = (ulong)T2 >> 1;
    T3 -= 1;
    if (T2 != 0) goto loc_E499;
    goto loc_E4D0;
loc_E4CE:
    AR6 = 1;
loc_E4D0:
    T0 = AR6;
    SP += 7;
    XAR6 = POP();
    XAR5 = POP();
    T3 = POP();
    T2 = POP();
    return;
}

/* @@ 0x0000E4DE sub_E4DE | 60B | lifted | callers(2): sub_E51A, sub_EBAF */
void sub_E4DE(void)
{
    SP += -1;
    word_593A = 2;
    sub_E479();
    if (T0 != 0) goto loc_E514;
    T0 = 0x2710;
    sub_F1B7();
    sub_ED86();
    word_5938 = 1;
    XAR3 = &word_20000;
    AC0 = XAR3;
    dbl(dword_5828) = AC0;
    word_5940 = 4;
    goto loc_E516;
loc_E514:
    goto loc_E514;
loc_E516:
    SP += 1;
    return;
}

/* @@ 0x0000E51A sub_E51A | 69B | lifted | callers(1): sub_F0FE */
void sub_E51A(void)
{
    PUSH(T2);
    T2 = T0;
    sub_E7E9();
    T0 = 0;
    sub_E635();
    sub_E69C();
    TC1 = (T0 >> SP[0]) & 1;
    if (!TC1) goto loc_E53B;
loc_E531:
    sub_E69C();
    TC1 = (T0 >> SP[0]) & 1;
    if (TC1) goto loc_E531;
loc_E53B:
    sub_E828();
    XAR3 = &word_5830;
    REPEAT(0x88 + 1)  /* next instruction */
    *AR3++ = 0;
    word_5940 = 3;
    if (T2 != 0) goto loc_E559;
    sub_ED75();
    sub_E4DE();
loc_E559:
    sub_ED4B();
    goto loc_E559;
}

/* @@ 0x0000E55F sub_E55F | 214B | lifted | callers(1): sub_E2A6 */
void sub_E55F(void)
{
    SP += -3;
    AR2 = 0x80;
    AR1 = T0 - 1;
    TC1 = ((uint)AR1 >= AR2);
    if (TC1) goto loc_E631;
    AC1 = XAR0;
    if (AC1 == 0) goto loc_E631;
    AR1 = HI(AC0);
    AC1 = AR1 & 0xff;
    SP[0x0] = AC1;
    AC1 = (ulong)AC0 >> 8;
    AC1 = AC1 & 0xff;
    SP[0x1] = AC1;
    AC0 = AC0 & 0xff;
    SP[0x2] = AC0;
    TC1 = (IOPORT[0x3006] >> 0) & 1;
    if (!TC1) goto loc_E59A;
loc_E592:
    TC1 = (IOPORT[0x3006] >> 0) & 1;
    if (TC1) goto loc_E592;
loc_E59A:
    AR1 = IOPORT[0x3004];
    AR2 = AR1 & 0xf000;
    AR1 = T0 + 3;
    AR1 = AR1 & 0xfff;
    AR1 |= AR2;
    IOPORT[0x3004] = AR1;
    IOPORT[0x3009] = 0x200;
    IOPORT[0x3005] = 0x3a;
loc_E5BB:
    TC1 = (IOPORT[0x3006] >> 1) & 1;
    if (!TC1) goto loc_E5BB;
    TC1 = (IOPORT[0x3006] >> 0) & 1;
    if (!TC1) goto loc_E5D2;
loc_E5CA:
    TC1 = (IOPORT[0x3006] >> 0) & 1;
    if (TC1) goto loc_E5CA;
loc_E5D2:
    XAR3 = XSP;
    BRC0 = 2;
    BLOCK_REPEAT(BRC + 1, loc_E5FF)  /* loop through loc_E5FF */
    AC0 = *AR3;
    AC0 = (ulong)AC0 << 8;
    IOPORT[0x3009] = AC0;
    IOPORT[0x3005] = 0x3a;
loc_E5E8:
    TC1 = (IOPORT[0x3006] >> 1) & 1;
    if (!TC1) goto loc_E5E8;
    TC1 = (IOPORT[0x3006] >> 0) & 1;
    if (!TC1) goto loc_E5FF;
loc_E5F7:
    TC1 = (IOPORT[0x3006] >> 0) & 1;
    if (TC1) goto loc_E5F7;
loc_E5FF:
    AR3++;
    AR1 = T0 - 1;
    BRC0 = AR1;
    BLOCK_REPEAT(BRC + 1, loc_E62F)  /* loop through loc_E62F */
    AC0 = *AR0;
    AC0 = (ulong)AC0 << 8;
    IOPORT[0x3009] = AC0;
    IOPORT[0x3005] = 0x3a;
loc_E618:
    TC1 = (IOPORT[0x3006] >> 1) & 1;
    if (!TC1) goto loc_E618;
    TC1 = (IOPORT[0x3006] >> 0) & 1;
    if (!TC1) goto loc_E62F;
loc_E627:
    TC1 = (IOPORT[0x3006] >> 0) & 1;
    if (TC1) goto loc_E627;
loc_E62F:
    AR0++;
loc_E631:
    SP += 3;
    return;
}

/* @@ 0x0000E635 sub_E635 | 103B | lifted | callers(1): sub_E51A */
void sub_E635(void)
{
    AC1 = T0;
    TC1 = (IOPORT[0x3006] >> 0) & 1;
    if (!TC1) goto loc_E646;
loc_E63E:
    TC1 = (IOPORT[0x3006] >> 0) & 1;
    if (TC1) goto loc_E63E;
loc_E646:
    AR1 = IOPORT[0x3004];
    AC0 = AR1 & 0xf000;
    AC0 |= 1 << SP[0];
    IOPORT[0x3004] = AC0;
    IOPORT[0x3009] = 0x100;
    IOPORT[0x3005] = 0x3a;
loc_E660:
    TC1 = (IOPORT[0x3006] >> 1) & 1;
    if (!TC1) goto loc_E660;
    TC1 = (IOPORT[0x3006] >> 0) & 1;
    if (!TC1) goto loc_E677;
loc_E66F:
    TC1 = (IOPORT[0x3006] >> 0) & 1;
    if (TC1) goto loc_E66F;
loc_E677:
    AC0 = (ulong)AC1 << 8;
    IOPORT[0x3009] = AC0;
    IOPORT[0x3005] = 0x3a;
loc_E683:
    TC1 = (IOPORT[0x3006] >> 1) & 1;
    if (!TC1) goto loc_E683;
    TC1 = (IOPORT[0x3006] >> 0) & 1;
    if (!TC1) goto locret_E69A;
loc_E692:
    TC1 = (IOPORT[0x3006] >> 0) & 1;
    if (TC1) goto loc_E692;
locret_E69A:
    return;
}

/* @@ 0x0000E69C sub_E69C | 111B | lifted | callers(3): sub_E2A6, sub_E406, sub_E51A */
void sub_E69C(void)
{
    TC1 = (IOPORT[0x3006] >> 0) & 1;
    if (!TC1) goto loc_E6AB;
loc_E6A3:
    TC1 = (IOPORT[0x3006] >> 0) & 1;
    if (TC1) goto loc_E6A3;
loc_E6AB:
    AR1 = IOPORT[0x3004];
    AC0 = AR1 & 0xf000;
    AC0 |= 1 << SP[0];
    IOPORT[0x3004] = AC0;
    IOPORT[0x3009] = 0x500;
    IOPORT[0x3005] = 0x3a;
loc_E6C5:
    TC1 = (IOPORT[0x3006] >> 1) & 1;
    if (!TC1) goto loc_E6C5;
    TC1 = (IOPORT[0x3006] >> 0) & 1;
    if (!TC1) goto loc_E6DC;
loc_E6D4:
    TC1 = (IOPORT[0x3006] >> 0) & 1;
    if (TC1) goto loc_E6D4;
loc_E6DC:
    IOPORT[0x3008] = 0;
    IOPORT[0x3009] = 0;
    IOPORT[0x3005] = 0x39;
loc_E6EB:
    TC1 = (IOPORT[0x3006] >> 1) & 1;
    if (!TC1) goto loc_E6EB;
    TC1 = (IOPORT[0x3006] >> 0) & 1;
    if (!TC1) goto loc_E702;
loc_E6FA:
    TC1 = (IOPORT[0x3006] >> 0) & 1;
    if (TC1) goto loc_E6FA;
loc_E702:
    AR1 = IOPORT[0x3008];
    T0 = AR1 & 0xff;
    return;
}

/* @@ 0x0000E70B sub_E70B | 222B | lifted | callers(4): sub_E000, sub_E24A, sub_E3CE, sub_E406 */
void sub_E70B(void)
{
    SP += -3;
    AR2 = 0x80;
    AR1 = T0 - 1;
    TC1 = ((uint)AR1 >= AR2);
    if (TC1) goto loc_E7E5;
    AC1 = XAR0;
    if (AC1 == 0) goto loc_E7E5;
    AR1 = HI(AC0);
    AC1 = AR1 & 0xff;
    SP[0x0] = AC1;
    AC1 = (ulong)AC0 >> 8;
    AC1 = AC1 & 0xff;
    SP[0x1] = AC1;
    AC0 = AC0 & 0xff;
    SP[0x2] = AC0;
    TC1 = (IOPORT[0x3006] >> 0) & 1;
    if (!TC1) goto loc_E746;
loc_E73E:
    TC1 = (IOPORT[0x3006] >> 0) & 1;
    if (TC1) goto loc_E73E;
loc_E746:
    AR1 = IOPORT[0x3004];
    AR2 = AR1 & 0xf000;
    AR1 = T0 + 3;
    AR1 = AR1 & 0xfff;
    AR1 |= AR2;
    IOPORT[0x3004] = AR1;
    IOPORT[0x3009] = 0x300;
    IOPORT[0x3005] = 0x3a;
loc_E767:
    TC1 = (IOPORT[0x3006] >> 1) & 1;
    if (!TC1) goto loc_E767;
    TC1 = (IOPORT[0x3006] >> 0) & 1;
    if (!TC1) goto loc_E77E;
loc_E776:
    TC1 = (IOPORT[0x3006] >> 0) & 1;
    if (TC1) goto loc_E776;
loc_E77E:
    XAR3 = XSP;
    BRC0 = 2;
    BLOCK_REPEAT(BRC + 1, loc_E7AB)  /* loop through loc_E7AB */
    AC0 = *AR3;
    AC0 = (ulong)AC0 << 8;
    IOPORT[0x3009] = AC0;
    IOPORT[0x3005] = 0x3a;
loc_E794:
    TC1 = (IOPORT[0x3006] >> 1) & 1;
    if (!TC1) goto loc_E794;
    TC1 = (IOPORT[0x3006] >> 0) & 1;
    if (!TC1) goto loc_E7AB;
loc_E7A3:
    TC1 = (IOPORT[0x3006] >> 0) & 1;
    if (TC1) goto loc_E7A3;
loc_E7AB:
    AR3++;
    AR1 = T0 - 1;
    BRC0 = AR1;
    BLOCK_REPEAT(BRC + 1, loc_E7E3)  /* loop through loc_E7E3 */
    IOPORT[0x3008] = 0;
    IOPORT[0x3009] = 0;
    IOPORT[0x3005] = 0x39;
loc_E7C5:
    TC1 = (IOPORT[0x3006] >> 1) & 1;
    if (!TC1) goto loc_E7C5;
    TC1 = (IOPORT[0x3006] >> 0) & 1;
    if (!TC1) goto loc_E7DC;
loc_E7D4:
    TC1 = (IOPORT[0x3006] >> 0) & 1;
    if (TC1) goto loc_E7D4;
loc_E7DC:
    AR1 = IOPORT[0x3008];
    AC0 = AR1 & 0xff;
loc_E7E3:
    *AR0++ = AC0;
loc_E7E5:
    SP += 3;
    return;
}

/* @@ 0x0000E7E9 sub_E7E9 | 63B | lifted | callers(3): sub_E2A6, sub_E406, sub_E51A */
void sub_E7E9(void)
{
    TC1 = (IOPORT[0x3006] >> 0) & 1;
    if (!TC1) goto loc_E7F8;
loc_E7F0:
    TC1 = (IOPORT[0x3006] >> 0) & 1;
    if (TC1) goto loc_E7F0;
loc_E7F8:
    AR1 = IOPORT[0x3004];
    AC0 = AR1 & 0xf000;
    IOPORT[0x3004] = AC0;
    IOPORT[0x3009] = 0x600;
    IOPORT[0x3005] = 0x3a;
loc_E80F:
    TC1 = (IOPORT[0x3006] >> 1) & 1;
    if (!TC1) goto loc_E80F;
    TC1 = (IOPORT[0x3006] >> 0) & 1;
    if (!TC1) goto locret_E826;
loc_E81E:
    TC1 = (IOPORT[0x3006] >> 0) & 1;
    if (TC1) goto loc_E81E;
locret_E826:
    return;
}

/* @@ 0x0000E828 sub_E828 | 63B | lifted | callers(3): sub_E2A6, sub_E406, sub_E51A */
void sub_E828(void)
{
    TC1 = (IOPORT[0x3006] >> 0) & 1;
    if (!TC1) goto loc_E837;
loc_E82F:
    TC1 = (IOPORT[0x3006] >> 0) & 1;
    if (TC1) goto loc_E82F;
loc_E837:
    AR1 = IOPORT[0x3004];
    AC0 = AR1 & 0xf000;
    IOPORT[0x3004] = AC0;
    IOPORT[0x3009] = 0x400;
    IOPORT[0x3005] = 0x3a;
loc_E84E:
    TC1 = (IOPORT[0x3006] >> 1) & 1;
    if (!TC1) goto loc_E84E;
    TC1 = (IOPORT[0x3006] >> 0) & 1;
    if (!TC1) goto locret_E865;
loc_E85D:
    TC1 = (IOPORT[0x3006] >> 0) & 1;
    if (TC1) goto loc_E85D;
locret_E865:
    return;
}

/* @@ 0x0000E867 sub_E867 | 137B | lifted | callers(1): sub_E406 */
void sub_E867(void)
{
    SP += -3;
    AR1 = HI(AC0);
    AC1 = AR1 & 0xff;
    SP[0x0] = AC1;
    AC1 = (ulong)AC0 >> 8;
    AC1 = AC1 & 0xff;
    SP[0x1] = AC1;
    AC0 = AC0 & 0xff;
    SP[0x2] = AC0;
    TC1 = (IOPORT[0x3006] >> 0) & 1;
    if (!TC1) goto loc_E88C;
loc_E884:
    TC1 = (IOPORT[0x3006] >> 0) & 1;
    if (TC1) goto loc_E884;
loc_E88C:
    AR1 = IOPORT[0x3004];
    AR1 = AR1 & 0xf000;
    AR1 = AR1 | 3;
    IOPORT[0x3004] = AR1;
    IOPORT[0x3009] = -0x2800;
    IOPORT[0x3005] = 0x3a;
loc_E8A6:
    TC1 = (IOPORT[0x3006] >> 1) & 1;
    if (!TC1) goto loc_E8A6;
    TC1 = (IOPORT[0x3006] >> 0) & 1;
    if (!TC1) goto loc_E8BD;
loc_E8B5:
    TC1 = (IOPORT[0x3006] >> 0) & 1;
    if (TC1) goto loc_E8B5;
loc_E8BD:
    XAR3 = XSP;
    BRC0 = 2;
    BLOCK_REPEAT(BRC + 1, loc_E8EA)  /* loop through loc_E8EA */
    AC0 = *AR3;
    AC0 = (ulong)AC0 << 8;
    IOPORT[0x3009] = AC0;
    IOPORT[0x3005] = 0x3a;
loc_E8D3:
    TC1 = (IOPORT[0x3006] >> 1) & 1;
    if (!TC1) goto loc_E8D3;
    TC1 = (IOPORT[0x3006] >> 0) & 1;
    if (!TC1) goto loc_E8EA;
loc_E8E2:
    TC1 = (IOPORT[0x3006] >> 0) & 1;
    if (TC1) goto loc_E8E2;
loc_E8EA:
    AR3++;
    SP += 3;
    return;
}

/* @@ 0x0000E8F0 sub_E8F0 | 63B | lifted | callers(0):  */
void sub_E8F0(void)
{
    TC1 = (IOPORT[0x3006] >> 0) & 1;
    if (!TC1) goto loc_E8FF;
loc_E8F7:
    TC1 = (IOPORT[0x3006] >> 0) & 1;
    if (TC1) goto loc_E8F7;
loc_E8FF:
    AR1 = IOPORT[0x3004];
    AC0 = AR1 & 0xf000;
    IOPORT[0x3004] = AC0;
    IOPORT[0x3009] = 0x6000;
    IOPORT[0x3005] = 0x3a;
loc_E916:
    TC1 = (IOPORT[0x3006] >> 1) & 1;
    if (!TC1) goto loc_E916;
    TC1 = (IOPORT[0x3006] >> 0) & 1;
    if (!TC1) goto locret_E92D;
loc_E925:
    TC1 = (IOPORT[0x3006] >> 0) & 1;
    if (TC1) goto loc_E925;
locret_E92D:
    return;
}

/* @@ 0x0000E92F sub_E92F | 46B | lifted | callers(1): sub_F0FE */
void sub_E92F(void)
{
    TC1 = (IOPORT[0x1c05] >> 7) & 1;
    if (!TC1) goto loc_E93E;
loc_E936:
    TC1 = (IOPORT[0x1c05] >> 7) & 1;
    if (TC1) goto loc_E936;
loc_E93E:
    IOPORT[0x3001] = 0;
    IOPORT[0x3000] = 6;
    IOPORT[0x3002] = 8;
    IOPORT[0x3003] = 0;
    REPEAT(4 + 1)  /* next instruction */
    IOPORT[0x3001] = -0x8000;
    return;
}

/* @@ 0x0000E95D sub_E95D | 26B | lifted | callers(1): sub_E233 */
void sub_E95D(void)
{
    IOPORT[0x3001] = 0;
    IOPORT[0x3002] = 0xd;
    IOPORT[0x3003] = 0;
    REPEAT(4 + 1)  /* next instruction */
    IOPORT[0x3001] = -0x8000;
    return;
}

/* @@ 0x0000E977 sub_E977 | 118B | lifted | callers(1): sub_EEA7 */
void sub_E977(void)
{
    TC1 = (IOPORT[0x1c05] >> 5) & 1;
    if (!TC1) goto loc_E986;
loc_E97E:
    TC1 = (IOPORT[0x1c05] >> 5) & 1;
    if (TC1) goto loc_E97E;
loc_E986:
    IOPORT[0x3510] = 0x17;
loc_E98B:
    TC1 = (IOPORT[0x3514] >> 0) & 1;
    if (!TC1) goto loc_E98B;
    IOPORT[0x3520] = 1;
    IOPORT[0x3528] = 4;
    IOPORT[0x352d] = 1;
    IOPORT[0x352c] = 0x3c3;
    IOPORT[0x3518] = 0xf;
    IOPORT[0x3519] = 3;
    IOPORT[0x351c] = 5;
    IOPORT[0x351d] = 0;
    IOPORT[0x1c15] = 3;
    AR1 = IOPORT[0x1c3d];
    AR1 |= 1 << SP[0];
    IOPORT[0x1c3d] = AR1;
    *(0) |= 0x800;
    *(0) |= 0x200;
    AR1 = IOPORT[0x3534];
    AR1 |= 1 << SP[0];
    IOPORT[0x3534] = AR1;
    IOPORT[0x3538] = 0xff;
    return;
}

/* @@ 0x0000E9ED sub_E9ED | 13B | lifted | callers(0):  */
void sub_E9ED(void)
{
    AR1 = IOPORT[0x3534];
    AR1 &= ~(1 << SP[0]);
    IOPORT[0x3534] = AR1;
    return;
}

/* @@ 0x0000E9FA sub_E9FA | 14B | lifted | callers(1): sub_ED68 */
void sub_E9FA(void)
{
    XAR3 = &word_560E;
    REPEAT(0x10c + 1)  /* next instruction */
    *AR3++ = 0;
    return;
}

/* @@ 0x0000EA08 sub_EA08 | 35B | lifted | callers(1): sub_EA2B */
void sub_EA08(void)
{
    SP += -1;
    AC0 = (0 << 16);
    AC1 = T0 & 0xffff;
    AC0 = AC0 | 0x7996;
    AC0 += AC1;
    XAR3 = AC0;
    AC0 = *AR3;
    T1 = AC0 & 0xff;
    T0 = BFXTR(0xff00, AC0);
    sub_EDB2();
    SP += 1;
    return;
}

/* @@ 0x0000EA2B sub_EA2B | 351B | lifted | callers(1): sub_ED4B */
void sub_EA2B(void)
{
    PUSH(T2);
    SP += -2;
    sub_EE14();
    if (T0 != 0) goto loc_EB84;
    AR1 = word_5826;
    if (AR1 == 0) goto loc_EB84;
    T2 = word_581E;
    if (T2 != 0) goto loc_EA4E;
    T2 = word_581C;
    goto loc_EA4E;
loc_EA4E:
    if (T2 == 0) goto loc_EAE6;
    AR1 = 6;
    TC1 = ((uint)T2 == AR1);
    if (TC1) goto loc_EABA;
    AR1 = 0xc;
    TC1 = ((uint)T2 == AR1);
    if (TC1) goto loc_EA95;
    AR1 = 0xe;
    TC1 = ((uint)T2 == AR1);
    if (!TC1) goto loc_EB4D;
    SP[0x1] = 0xff;
    TC1 = (word_5826 >> 0xd) & 1;
    if (!TC1) AR1 = 0;
    if (!TC1) goto loc_EB4F;
    word_5826 &= 0xdfff;
    XAR0 = XSP;
    AR0++;
    || T0 = T2;
    sub_EA08();
    AR1 = 1;
    goto loc_EB4F;
loc_EA95:
    SP[0x0] = 0xff;
    TC1 = (word_5826 >> 0xb) & 1;
    if (!TC1) AR1 = 0;
    if (!TC1) goto loc_EB4F;
    word_5826 &= 0xf7ff;
    XAR0 = XSP;
    T0 = T2;
    sub_EA08();
    AR1 = 1;
    goto loc_EB4F;
loc_EABA:
    TC1 = (word_5826 >> 0xe) & 1;
    if (!TC1) AR1 = 0;
    if (!TC1) goto loc_EB4F;
    XAR0 = &word_560E;
    AR1 = *(AR0 + 0x10c);
    AR1 &= ~(1 << SP[0xe]);
    *(AR0 + 0x10c) = AR1;
    AR0 += 0x60;
    || T0 = T2;
    sub_EA08();
    AR1 = 1;
    goto loc_EB4F;
loc_EAE6:
    TC1 = (word_5826 >> 0) & 1;
    if (!TC1) AR1 = 0;
    if (!TC1) goto loc_EB4F;
    XAR0 = &word_560E;
    AR1 = *(AR0 + 0x10c);
    AR1 &= ~(1 << SP[0]);
    word_5826 = AR1;
    *(AR0 + 0xa) = 0;
    *(AR0 + 0xb) = 1;
    *(AR0 + 0xc) = 0;
    *(AR0 + 0xd) = 0;
    *(AR0 + 0xe) = 0;
    *(AR0 + 0xf) = 0;
    *(AR0 + 0x10) = 0;
    *(AR0 + 0x11) = 0;
    *(AR0 + 0x12) = 0;
    *(AR0 + 0x13) = 0;
    *(AR0 + 0x14) = 0;
    *(AR0 + 0x15) = 0;
    AR0 += 0xa;
    || T0 = T2;
    sub_EA08();
    AR1 = 1;
    goto loc_EB4F;
loc_EB4D:
    AR1 = 0;
loc_EB4F:
    AR2 = 0xf;
    T2 += 1;
    TC1 = ((uint)T2 < AR2);
    if (!TC1) T2 = 0;
    AR2 = 1;
    TC1 = ((uint)AR1 == AR2);
    if (TC1) goto loc_EB70;
    AR1 = word_581C;
    TC1 = ((uint)T2 != AR1);
    if (TC1) goto loc_EA4E;
loc_EB70:
    AR1 = word_581E;
    if (AR1 == 0)  /* next instruction */
    word_581C = T2;
    if (AR1 != 0)  /* next instruction */
    word_581E = 0;
loc_EB84:
    SP += 2;
    T2 = POP();
    return;
}

/* @@ 0x0000EB8A sub_EB8A | 37B | lifted | callers(1): sub_EBAF */
void sub_EB8A(void)
{
    AC0 = T0;
    XAR3 = &word_560E;
    AR1 = BFXTR(0xff00, AC0);
    *(AR3 + 0x60) = AR1;
    AC0 = AC0 & 0xff;
    *(AR3 + 0x61) = AC0;
    AR1 = *(AR3 + 0x10c);
    AR1 |= 1 << SP[0xe];
    word_5826 = AR1;
    return;
}

/* @@ 0x0000EBAF sub_EBAF | 284B | lifted | callers(1): sub_ECCB */
void sub_EBAF(void)
{
    PUSH(XAR5);
    AR1 = word_5820;
    XAR5 = &word_560E;
    AC1 = AR1 & 0xffff;
    AC0 = XAR5;
    AC0 += AC1;
    XAR3 = AC0;
    AR1 = *(AR5 + 0x62) - AR1;
    AR3 += 0x62;
    T0 = AR1 + 1;
    AC0 = XAR3;
    XAR0 = AC0;
    sub_EE2A();
    AR1 = T0 + word_5820;
    AR2 = *(AR5 + 0x62);
    TC1 = ((uint)AR2 >= AR1);
    if (TC1) goto loc_ECC2;
    word_5820 = 0;
    XAR3 = AR5;
    AC0 = XAR5;
    AR3 += 0x62;
    AC1 = uns(*AR3);
    AC0 += AC1;
    XAR2 = AC0;
    TC1 = (*(AR2 + 0x62) == 255);
    if (!TC1) goto loc_ECBA;
    AC0 = *AR3;
    XAR0 = AR5;
    || AC0 = (ulong)AC0 << 8;
    T0 = AC0 | *(AR0 + 0x63);
    AR1 = word_5824;
    if (AR1 != 0) goto loc_EC3F;
    AR1 = 0x300;
    TC1 = ((uint)T0 != AR1);
    if (!TC1)  /* next instruction */
    word_5824 = 1;
    AR0 += 0x10c;
    if (!TC1) *AR0 |= 1;
    goto loc_ECC7;
loc_EC3F:
    AR2 = 0x300;
    || AR1 = T0;
    TC1 = ((uint)AR1 == AR2);
    if (TC1) goto loc_ECAB;
    AR2 = 0x40a;
    TC1 = ((uint)AR1 == AR2);
    if (TC1) goto loc_ECA6;
    AR2 = 0x4c1;
    TC1 = ((uint)AR1 == AR2);
    if (TC1) goto loc_EC6F;
    AR2 = 0xacf;
    TC1 = ((uint)AR1 == AR2);
    if (TC1) goto loc_EC9B;
    goto loc_ECC7;
loc_EC6F:
    XAR2 = &word_F352;
    XAR3 = &word_560E;
    AR1 = *AR2;
    AR4 = *(AR3 + 0x64);
    TC1 = ((uint)AR4 != AR1);
    if (TC1) goto loc_ECC7;
    AR1 = *(AR2 + 1);
    AR2 = *(AR3 + 0x65);
    TC1 = ((uint)AR2 != AR1);
    if (TC1) goto loc_ECC7;
    sub_E4DE();
    goto loc_ECC7;
loc_EC9B:
    AR0 += 0x64;
    || T0 = 8;
    sub_E36F();
    goto loc_ECC7;
loc_ECA6:
    sub_EB8A();
    goto loc_ECC7;
loc_ECAB:
    word_5824 = 1;
    word_5826 |= 1;
    goto loc_ECC7;
loc_ECBA:
    word_5822 = 1;
    goto loc_ECC7;
loc_ECC2:
    word_5820 = AR1;
loc_ECC7:
    XAR5 = POP();
    return;
}

/* @@ 0x0000ECCB sub_ECCB | 128B | lifted | callers(1): sub_ED4B */
void sub_ECCB(void)
{
    SP += -1;
    sub_EE91();
    if (T0 == 0) goto loc_ED47;
    AR1 = word_5820;
    if (AR1 != 0) goto loc_ED44;
    SP[0x0] = 0xff;
    XAR0 = XSP;
    T0 = 1;
    sub_EE2A();
    AR1 = word_5822;
    if (AR1 != 0) goto loc_ED36;
    TC1 = (SP[0x0] == 255);
    if (TC1) goto loc_ED47;
    AR2 = 0xa5;
    AR1 = SP[0x0];
    TC1 = ((uint)AR2 < AR1);
    if (TC1) goto loc_ED28;
    AR1 = SP[0x0];
    || AR2 = 3;
    TC1 = ((uint)AR1 < AR2);
    if (TC1) goto loc_ED28;
    AR1 = SP[0x0];
    word_56D2 = AR1;
    word_5820 = 1;
    sub_EE91();
    if (T0 == 0) goto loc_ED47;
    sub_EBAF();
    goto loc_ED47;
loc_ED28:
    word_5820 = 0;
    word_5822 = 1;
    goto loc_ED47;
loc_ED36:
    TC1 = (SP[0x0] == 255);
    if (TC1)  /* next instruction */
    word_5822 = 0;
    goto loc_ED47;
loc_ED44:
    sub_EBAF();
loc_ED47:
    SP += 1;
    return;
}

/* @@ 0x0000ED4B sub_ED4B | 29B | lifted | callers(1): sub_E51A */
void sub_ED4B(void)
{
    SP += -1;
    AR1 = word_5824;
    if (AR1 == 0)  /* next instruction */
    word_5826 = 0;
    if (AR1 == 0) goto loc_ED61;
    sub_EA2B();
loc_ED61:
    sub_ECCB();
    SP += 1;
    return;
}

/* @@ 0x0000ED68 sub_ED68 | 13B | lifted | callers(1): sub_F0FE */
void sub_ED68(void)
{
    SP += -1;
    sub_E9FA();
    sub_EEA7();
    SP += 1;
    return;
}

/* @@ 0x0000ED75 sub_ED75 | 8B | lifted | callers(1): sub_E51A */
void sub_ED75(void)
{
    word_5824 = 1;
    return;
}

/* @@ 0x0000ED7D sub_ED7D | 9B | lifted | callers(1): sub_E36F */
void sub_ED7D(void)
{
    word_5826 |= 0x2000;
    return;
}

/* @@ 0x0000ED86 sub_ED86 | 9B | lifted | callers(1): sub_E4DE */
void sub_ED86(void)
{
    word_5826 |= 0x800;
    return;
}

/* @@ 0x0000ED8F sub_ED8F | 35B | lifted | callers(1): sub_EDB2 */
void sub_ED8F(void)
{
    AR1 = word_5004;
    AC0 = (0 << 16);
    AC1 = AR1 & 0xffff;
    AC0 = AC0 | 0x2a04;
    AC0 += AC1;
    XAR3 = AC0;
    AR1 += 1;
    AR1 = AR1 & 0xff;
    *AR3 = T0;
    word_5004 = AR1;
    return;
}

/* @@ 0x0000EDB2 sub_EDB2 | 98B | lifted | callers(1): sub_EA08 */
void sub_EDB2(void)
{
    SP += -1;
    AR4 = T0;
    sub_ED8F();
    T0 = T1;
    sub_ED8F();
    AR1 = 2;
    TC1 = ((uint)AR1 >= AR4);
    if (TC1) goto loc_EDE3;
    AR1 = AR4 - 3;
    BRC0 = AR1;
    AR2 = 0;
    BLOCK_REPEAT(BRC + 1, loc_EDE1)  /* loop through loc_EDE1 */
    AC1 = AR2 & 0xffff;
    AC0 = XAR0;
    AC0 += AC1;
    XAR3 = AC0;
    T0 = *AR3;
    sub_ED8F();
loc_EDE1:
    AR2 += 1;
loc_EDE3:
    T0 = 0xff;
    sub_ED8F();
    INTM = 1;
    AR1 = IOPORT[0x1c0a];
    AR1 |= 1 << SP[0xf];
    IOPORT[0x1c0a] = AR1;
    INTM = 0;
    word_560A = 4;
    word_5608 = 1;
    word_560C = 1;
    SP += 1;
    return;
}

/* @@ 0x0000EE14 sub_EE14 | 22B | lifted | callers(1): sub_EA2B */
void sub_EE14(void)
{
    AR1 = word_5006;
    AR2 = word_5004;
    T0 = 0;
    TC1 = ((uint)AR2 == AR1);
    if (!TC1) T0 = 1;
    return;
}

/* @@ 0x0000EE2A sub_EE2A | 103B | lifted | callers(2): sub_EBAF, sub_ECCB */
void sub_EE2A(void)
{
    AR3 = T0;
    AR2 = word_5000;
    AR1 = word_5002;
    TC1 = ((uint)AR1 < AR2);
    if (TC1) goto loc_EE52;
    TC1 = ((uint)AR2 < AR1);
    if (!TC1) T0 = 0;
    if (!TC1) goto locret_EE8F;
    AR2 -= AR1;
    T0 = AR2 + 0x200;
    if (T0 != 0) goto loc_EE5D;
    goto locret_EE8F;
loc_EE52:
    T0 = AR2;
    T0 -= AR1;
    TC1 = ((uint)AR2 == AR1);
    if (TC1) goto locret_EE8F;
loc_EE5D:
    TC1 = ((uint)AR3 >= T0);
    if (!TC1) T0 = AR3;
    if (T0 == 0) goto loc_EE8A;
    AR2 = T0 - 1;
    BRC0 = AR2;
    XAR3 = &word_5000;
    BLOCK_REPEAT(BRC + 1, loc_EE88)  /* loop through loc_EE88 */
    AC1 = AR1 & 0xffff;
    AC0 = XAR3;
    AC0 += AC1;
    XAR2 = AC0;
    AR1 += 1;
    AR1 = AR1 & 0x1ff;
    AR2 = +AR2;
loc_EE88:
    *AR0++ = AR2;
loc_EE8A:
    word_5002 = AR1;
locret_EE8F:
    return;
}

/* @@ 0x0000EE91 sub_EE91 | 22B | lifted | callers(1): sub_ECCB */
void sub_EE91(void)
{
    AR1 = word_5002;
    AR2 = word_5000;
    T0 = 0;
    TC1 = ((uint)AR2 == AR1);
    if (!TC1) T0 = 1;
    return;
}

/* @@ 0x0000EEA7 sub_EEA7 | 33B | lifted | callers(1): sub_ED68 */
void sub_EEA7(void)
{
    SP += -1;
    XAR3 = &word_5000;
    REPEAT(0x306 + 1)  /* next instruction */
    *AR3++ = 0;
    sub_E977();
    AR1 = IOPORT[0x1c0a];
    AR1 &= ~(1 << SP[0xf]);
    IOPORT[0x1c0a] = AR1;
    SP += 1;
    return;
}

/* @@ 0x0000EEC8 isr_PROG2_3_I2S1 | 278B | lifted | callers(0):  */
void isr_PROG2_3_I2S1(void)
{
    ST1_55 &= 0xf91f;
    ST1_55 |= 0x4100;
    ARMS = 1;
    AR0LC = 0;
    AR1LC = 0;
    AR2LC = 0;
    AR3LC = 0;
    AR4LC = 0;
    AR5LC = 0;
    AR6LC = 0;
    AR7LC = 0;
    CDPLC = 0;
    PUSH(ST3_55);
    PUSH(dbl(AC0));
    PUSH(AC0G);
    PUSH(dbl(AC1));
    PUSH(AC1G);
    PUSH(XAR1);
    PUSH(XAR2);
    PUSH(XAR3);
    PUSH(XAR4);
    AR2 = IOPORT[0x3518];
    IOPORT[0x3518] = 5;
    AR1 = IOPORT[0x1c15];
    AR1 |= 1 << SP[0];
    IOPORT[0x1c15] = AR1;
    TC1 = (AR2 >> SP[2]) & 1;
    if (!TC1) goto loc_EF6A;
    AR1 = IOPORT[0x353c];
    AR4 = AR1 & 0xff;
    AR1 = word_5000;
    AC0 = (0 << 16);
    AC1 = AR1 & 0xffff;
    AC0 = AC0 | 0x2804;
    AC0 += AC1;
    XAR3 = AC0;
    SATA = 0;
    AR1 += 1;
    AR1 = AR1 & 0x1ff;
    *AR3 = AR4;
    word_5000 = AR1;
    TC1 = (word_5608 == 1);
    if (!TC1) goto loc_EF6A;
    word_560A += -1;
    AR1 = word_560A;
    if (AR1 != 0) goto loc_EF6A;
    word_5608 = 0;
    AR1 = IOPORT[0x1c0a];
    AR1 &= ~(1 << SP[0xf]);
    IOPORT[0x1c0a] = AR1;
loc_EF6A:
    TC1 = (AR2 >> SP[0]) & 1;
    if (!TC1) goto loc_EFC1;
    TC1 = (word_560C == 1);
    if (!TC1) goto loc_EFB9;
    AR2 = word_5006;
    AR1 = word_5004;
    TC1 = ((uint)AR1 != AR2);
    if (!TC1)  /* next instruction */
    word_560C = 0;
    if (!TC1) AR1 = 0xff;
    if (!TC1) goto loc_EFBD;
    AC0 = (0 << 16);
    AC1 = AR2 & 0xffff;
    AC0 = AC0 | 0x2a04;
    AC0 += AC1;
    XAR3 = AC0;
    SATA = 0;
    AR2 += 1;
    AR1 = *AR3;
    || AR2 = AR2 & 0xff;
    word_5006 = AR2;
    goto loc_EFBD;
loc_EFB9:
    AR1 = 0xff;
loc_EFBD:
    IOPORT[0x3538] = AR1;
loc_EFC1:
    XAR4 = POP();
    XAR3 = POP();
    XAR2 = POP();
    XAR1 = POP();
    AC1G = POP();
    dbl(AC1) = POP();
    AC0G = POP();
    dbl(AC0) = POP();
    ST3_55 = POP();
    return;  /* from interrupt */
}

/* @@ 0x0000EFDE sub_EFDE | 51B | lifted | callers(1): sub_F0FE */
void sub_EFDE(void)
{
    SP += -1;
    IOPORT[0x1c04] = 0x20;
    IOPORT[0x1c05] = 0xbf;
    SP[0x0] = 0;
    AR2 = 0x64;
    AR1 = SP[0x0];
    TC1 = ((uint)AR1 >= AR2);
    if (TC1) goto loc_F00D;
loc_EFFD:
    SP[0x0] += 1;
    AR1 = SP[0x0];
    TC1 = ((uint)AR1 < AR2);
    if (TC1) goto loc_EFFD;
loc_F00D:
    SP += 1;
    return;
}

/* @@ 0x0000F011 sub_F011 | 32B | lifted | callers(1): sub_F0FE */
void sub_F011(void)
{
    IOPORT[0x1c02] = 0x3cf9;
    IOPORT[0x1c03] = 0x3d;
    IOPORT[0x1c3a] = 0;
    IOPORT[0x1c3b] = 0;
    IOPORT[SAMPLE] = 0xe;
    IDLE();
    return;
}

/* @@ 0x0000F031 sub_F031 | 129B | lifted | callers(1): sub_F0FE */
void sub_F031(void)
{
    IOPORT[0x1c00] = 0x153f;
    IOPORT[0x1930] = 8;
    IOPORT[0x7004] = 0;
    AR1 = IOPORT[0x1c0b];
    AR1 &= ~(1 << SP[1]);
    IOPORT[0x1c0b] = AR1;
    AR1 = IOPORT[0x1c0a];
    AR1 &= ~(1 << SP[0xf]);
    IOPORT[0x1c0a] = AR1;
    AR1 = IOPORT[0x1c0a];
    AR1 &= ~(1 << SP[0xe]);
    IOPORT[0x1c0a] = AR1;
    AR1 = IOPORT[0x1c0a];
    AR1 &= ~(1 << SP[0xd]);
    IOPORT[0x1c0a] = AR1;
    AR1 = IOPORT[0x1c0a];
    AR1 &= ~(1 << SP[0xc]);
    IOPORT[0x1c0a] = AR1;
    IOPORT[0x1c4e] = 0;
    IOPORT[0x1c07] = 2;
    IOPORT[0x1c06] = -0x1000;
    IOPORT[0x1c17] = 0xf3f;
    IOPORT[0x1c18] = -0x741;
    IOPORT[0x1c19] = -0x3001;
    IOPORT[0x1c4c] = 0;
    IOPORT[0x1c4d] = 0;
    IOPORT[0x1c4f] = 0x7ff;
    IOPORT[0x1c50] = 0x1f3c;
    return;
}

/* @@ 0x0000F0B2 sub_F0B2 | 76B | lifted | callers(1): sub_F0FE */
void sub_F0B2(void)
{
    *(IFR0) = -1;
    *(IFR1) = -1;
    *(0) = 0;
    *(IER1) = 0;
    AR2 = -1;
    AR1 = *(IVPD);
    TC1 = ((uint)AR1 != AR2);
    if (TC1) goto loc_F0EC;
    AR1 = *(IVPH);
    TC1 = ((uint)AR1 != AR2);
    if (!TC1) T0 = 1;
    if (!TC1) goto loc_F0EE;
loc_F0EC:
    T0 = 0;
loc_F0EE:
    *(IVPD) = 0xff;
    *(IVPH) = 0xff;
    return;
}

/* @@ 0x0000F0FE sub_F0FE | 55B | lifted | callers(1): sub_F221 */
void sub_F0FE(void)
{
    PUSH(T2);
    sub_F0B2();
    T2 = T0;
    sub_EFDE();
    sub_F194();
    sub_F031();
    sub_F011();
    sub_E92F();
    if (T2 == 0) goto loc_F125;
    sub_E3CE();
    if (T0 != 0) goto loc_F125;
    sub_E233();
loc_F125:
    sub_ED68();
    INTM = 0;
    T0 = T2;
    sub_E51A();
    T2 = POP();
    return;
}

/* @@ 0x0000F135 sub_F135 | 95B | lifted | callers(1): sub_F194 */
void sub_F135(void)
{
    SP += -1;
    IOPORT[0x1c1f] = 0;
    IOPORT[0x1c22] = 0x4000;
    AC0 = word_5948;
    IOPORT[0x1c20] = AC0;
    IOPORT[0x1c21] = 1;
    IOPORT[0x1c23] = 0;
    IOPORT[0x1c22] = 0;
    REPEAT(0xc000 + 1)  /* next instruction */
    AC1 = (0xbb << 16);
    AC0 = BFXTR(0xff00, AC0);
    AC0 += 1;
    AR1 = BFXTR(0xfffc, AC0);
    AC1 = AC1 | 0x8000;
    AC0 = AR1 & 0xffff;
    sub_F2DE();
    dbl(dword_5944) = AC0;
    IOPORT[0x1c1f] = 1;
    ST3_55 |= 4;
    IOPORT[0x1c24] = -0x8000;
    SP += 1;
    return;
}

/* @@ 0x0000F194 sub_F194 | 27B | lifted | callers(1): sub_F0FE */
void sub_F194(void)
{
    SP += -1;
    XAR3 = &dword_5944;
    REPEAT(3 + 1)  /* next instruction */
    *AR3++ = 0;
    word_5948 = 0x2300;
    sub_F135();
    SP += 1;
    return;
}

/* @@ 0x0000F1AF sub_F1AF | 8B | lifted | callers(0):  */
void sub_F1AF(void)
{
    AC0 = dbl(dword_5944);
    return;
}

/* @@ 0x0000F1B7 sub_F1B7 | 24B | lifted | callers(1): sub_E4DE */
void sub_F1B7(void)
{
    PUSH(dbl(AC0));
    PUSH(dbl(AC1));
    AC0 = T0;
loc_F1BD:
    AC1 = 0xf;
loc_F1BF:
    AC1 -= 1;
    if (AC1 != 0) goto loc_F1BF;
    AC0 -= 1;
    if (AC0 != 0) goto loc_F1BD;
    dbl(AC1) = POP();
    dbl(AC0) = POP();
    return;
}

/* @@ 0x0000F1CF isr_unhandled | 2B | lifted | callers(0):  */
void isr_unhandled(void)
{
    return;
}

/* @@ 0x0000F1D4 _auto_init | 76B | lifted | callers(1): _c_int00 */
void _auto_init(void)
{
    SP += -1;
    XAR0 = &_cinit_table;
    AR7 = ~AR0;
    if (AR7 == 0) goto loc_F20A;
loc_F1E1:
    AR2 = *AR0++;
    if (AR2 == 0) goto loc_F20A;
    AC0 = (uns(*AR0++) << 8);
    || AR2 -= 1;
    AC1 = uns(*AR0++);
    || CSR = AR2;
    AC0 |= (AC1 >> 8);
    AC1 = AC1 & 0xff;
    XAR6 = AC0;
    if (AC1 != 0) goto loc_F202;
    REPEAT(CSR + 1)  /* next instruction */
    *AR6++ = *AR0++;
    goto loc_F1E1;
loc_F202:
    REPEAT(CSR + 1)  /* next instruction */
    *AR6++ = *AR0++;
    goto loc_F1E1;
loc_F20A:
    XAR6 = &0x7fffff;
    AR7 = ~AR6;
    if (AR7 == 0) goto loc_F21D;
loc_F214:
    AC0 = dbl(*AR6++);
    if (AC0 == 0) goto loc_F21D;
    (*AC0)();
    goto loc_F214;
loc_F21D:
    SP += 1;
    return;
}

/* @@ 0x0000F221 sub_F221 | 75B | lifted | callers(1): _c_int00 */
void sub_F221(void)
{
    AC0 = (-1 << 16);
    AC1 = (-1 << 16);
    AC0 = AC0 | 0xffff;
    AC1 = AC1 | 0xffff;
    TC1 = ((uint)AC1 != AC0);
    SP += -1;
    if (!TC1) T0 = 0;
    if (!TC1)  /* next instruction */
    XAR0 = &0;
    if (!TC1) goto loc_F264;
    AC0 = (-1 << 16);
    AC0 = AC0 | 0xffff;
    XAR3 = AC0;
    AC0 = (-1 << 16);
    T0 = *AR3;
    AC0 = AC0 | 0xffff;
    XAR3 = AC0;
    AR3 += 2;
    AC0 = XAR3;
    XAR0 = AC0;
loc_F264:
    sub_F0FE();
    SP += 1;
    return;
}

/* @@ 0x0000F26C sub_F26C | 62B | lifted | callers(1): _c_int00 */
void sub_F26C(void)
{
    PUSH(T2);
    AC0 = dbl(dword_594C);
    T2 = T0;
    (*AC0)();
    AC0 = dbl(dword_5958);
    if (AC0 == 0) goto loc_F28A;
    AC0 = dbl(dword_5958);
    T0 = T2;
    (*AC0)();
loc_F28A:
    AC0 = dbl(dword_5954);
    if (AC0 == 0) goto loc_F29A;
    AC0 = dbl(dword_5954);
    (*AC0)();
loc_F29A:
    AC0 = dbl(dword_5950);
    (*AC0)();
    byte_F303();
    T2 = POP();
    return;
}

/* @@ 0x0000F2AA _c_int00 | 52B | lifted | callers(0):  */
void _c_int00(void)
{
    XSP = &word_C800;
    XSSP = &sub_E000;
    ST1_55 &= 0xf91f;
    ST1_55 |= 0x4100;
    ST2_55 &= 0xfa00;
    ST2_55 |= 0x8000;
    SATA = 0;
    SMUL = 1;
    SST = 0;
    _auto_init();
    sub_F221();
    AR1 = 1;
    sub_F26C();
}

/* @@ 0x0000F2DE sub_F2DE | 19B | lifted | callers(1): sub_F135 */
void sub_F2DE(void)
{
    PUSH(AC1);
    || T0 = AC0;
    AC0 = SP[0x0] * AC0;
    AC1 = AC0 + AC1 * T0;
    AC0 = SP[0x0] * T0 /* unsigned */;
    AC0 += (AC1 << 16);
    || SP += 1;
    return;
}

/* @@ 0x0000F2F1 sub_F2F1 | 8B | lifted | callers(0):  */
void sub_F2F1(void)
{
    dbl(dword_5950) = AC0;
    return;
}

/* @@ 0x0000F2F9 sub_F2F9 | 8B | lifted | callers(0):  */
void sub_F2F9(void)
{
    dbl(dword_594C) = AC0;
    return;
}

/* @@ 0x0000F301 __TI_stub_ret | 2B | lifted | callers(0):  */
void __TI_stub_ret(void)
{
    return;
}

/* @@ 0x0000F308 C$$EXIT_loop | 2B | lifted | callers(0):  */
void C__EXIT_loop(void)
{
    goto C$$EXIT_loop;
}

