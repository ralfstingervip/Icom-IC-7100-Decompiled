/* @@ 0x000139DA sub_139DA | 99B | lifted | callers(1): sub_15A70 */
void sub_139DA(void)
{
    PUSH(T2);
    PUSH(T3);
    PUSH(XAR5);
    T2 = T0;
    T3 = T1;
    XAR5 = &word_7E04;
    XAR0 = AR5;
    TC1 = (*(AR0 + 0x66f) >> 2) & 1;
    if (TC1) goto loc_13A35;
    AR0 += 0x16;
    sub_11C2A();
    *(AR5 + 0x3f) = 0;
    XAR3 = AR5;
    AR3 += 0x3f;
    AR1 = *AR3;
    AR2 = AR1 & 0xfff5;
    AR1 = *AR5;
    AR1 = AR1 & 2;
    AR1 |= AR2;
    || AC0 = T2 & 1;
    AC0 = AC0 << 3;
    AC0 |= AR1;
    *AR3 = AC0;
    AR1 = 0x65;
    TC1 = (T3 != AR1);
    AR1 = AC0 | 0x10;
    if (!TC1) *AR3 = AR1;
    word_8AE0 |= 4;
loc_13A35:
    XAR5 = POP();
    T3 = POP();
    T2 = POP();
    return;
}

/* @@ 0x00013A3D sub_13A3D | 71B | lifted | callers(1): sub_15A70 */
void sub_13A3D(void)
{
    PUSH(T2);
    AR1 = 3;
    T2 = word_805A;
    TC1 = ((uint)T2 < AR1);
    if (!TC1) T2 = 0;
    AC0 = T2 & 0xffff;
    AC1 = AC0 << 2;
    AC1 += (AC0 << 3);
    AC0 = (0 << 16);
    AC0 = AC0 | 0x4009;
    AC0 += AC1;
    XAR0 = AC0;
    sub_100F3();
    AR1 = 3;
    T2 += 1;
    TC1 = ((uint)T2 < AR1);
    if (!TC1) T2 = 0;
    word_805A = T2;
    word_8AE0 |= 0x100;
    T2 = POP();
    return;
}

/* @@ 0x00013A84 sub_13A84 | 72B | lifted | callers(2): sub_13B60, sub_15A70 */
void sub_13A84(void)
{
    SP += -1;
    AR1 = 4;
    TC1 = ((uint)T0 == AR1);
    if (TC1) goto loc_13ABD;
    XAR3 = &word_7E04;
    *AR3 |= 4;
    AR1 = *(AR3 + 0x66f);
    AR1 |= 1 << SP[0];
    word_8AE2 = AR1;
    *AR3 &= 0xffdd;
    word_8AD8 = 1;
    AR1 = *(AR3 + 0x66e);
    AR1 |= 1 << SP[1];
    word_8AE0 = AR1;
    goto loc_13AC8;
loc_13ABD:
    word_8AE2 |= 4;
    sub_14605();
loc_13AC8:
    SP += 1;
    return;
}

/* @@ 0x00013ACC sub_13ACC | 53B | lifted | callers(3): sub_15A00, sub_15A36, sub_15A70 */
void sub_13ACC(void)
{
    AC0 = T0;
    XAR3 = &word_7E04;
    TC1 = (*(AR3 + 0x66f) >> 2) & 1;
    if (TC1) goto loc_13AF8;
    AR1 = *AR3;
    AR1 &= ~(1 << SP[1]);
    || AC0 = AC0 << 1;
    AR2 = AC0 & 3;
    AR2 |= AR1;
    *AR3 = AR2;
    AR1 = *(AR3 + 0x66e);
    AR1 |= 1 << SP[1];
    word_8AE0 = AR1;
    goto locret_13AFF;
loc_13AF8:
    word_7E04 |= 2;
locret_13AFF:
    return;
}

/* @@ 0x00013B01 sub_13B01 | 22B | lifted | callers(1): sub_15A70 */
void sub_13B01(void)
{
    XAR3 = &word_7E04;
    *(AR3 + 2) = T0;
    AR1 = *(AR3 + 0x66e);
    AR1 |= 1 << SP[3];
    word_8AE0 = AR1;
    return;
}

/* @@ 0x00013B17 sub_13B17 | 73B | lifted | callers(2): sub_1215D, sub_1219D */
void sub_13B17(void)
{
    AR2 = 8;
    AR1 = word_8A6E;
    TC1 = ((uint)AR1 < AR2);
    if (!TC1) AR1 = 0;
    HI(AC0) = AR1;
    AC0 = (ulong)AC0 << 0;
    AC1 = 0xa1 * AC0;
    AC0 = (0 << 16);
    AC0 = AC0 | 0x3f02;
    AC0 += AC1;
    XAR3 = AC0;
    *(AR3 + 0x12d) = T0;
    AR3 += 0x12e;
    REPEAT(0x9f + 1)  /* next instruction */
    *AR3++ = *AR0++;
    AR1 += 1;
    TC1 = ((uint)AR1 < AR2);
    if (!TC1) AR1 = 0;
    word_8A6E = AR1;
    word_8AE0 |= 0x40;
    return;
}

/* @@ 0x00013B60 sub_13B60 | 26B | lifted | callers(2): sub_14A30, sub_15A70 */
void sub_13B60(void)
{
    SP += -1;
    TC1 = (word_8AE2 >> 2) & 1;
    if (!TC1) goto loc_13B76;
    word_8AE2 &= 0xfffb;
    T0 = 3;
    sub_13A84();
loc_13B76:
    SP += 1;
    return;
}

/* @@ 0x00013B7A sub_13B7A | 66B | lifted | callers(2): sub_157E1, sub_15A70 */
void sub_13B7A(void)
{
    AR2 = 8;
    AR1 = word_8AD2;
    TC1 = ((uint)AR1 < AR2);
    if (!TC1) AR1 = 0;
    AC0 = AR1 & 0xffff;
    AC1 = AC0 << 1;
    AC1 += (AC0 << 2);
    AC0 = (0 << 16);
    AC0 = AC0 | 0x4539;
    AC0 += AC1;
    XAR3 = AC0;
    REPEAT(5 + 1)  /* next instruction */
    *AR3++ = *AR0++;
    AR1 += 1;
    TC1 = ((uint)AR1 < AR2);
    if (!TC1) AR1 = 0;
    word_8AD2 = AR1;
    word_8AE0 |= 0x80;
    return;
}

/* @@ 0x00013BBC sub_13BBC | 199B | lifted | callers(1): sub_13D0B */
void sub_13BBC(void)
{
    PUSH(T2);
    PUSH(T3);
    PUSH(XAR5);
    XAR3 = &word_3248;
    XAR2 = AR3;
    AR2 += 0x13e5;
    if (T0 <= 0) goto loc_13C7B;
    AR1 = T0 - 1;
    BRC0 = AR1;
    T3 = 0xa0;
    AR5 = -1;
    T2 = 0;
    T0 = 0xa0;
    BLOCK_REPEAT(BRC + 1, loc_13C79)  /* loop through loc_13C79 */
    AR1 = word_530A;
    AR4 = word_5BF4;
    if (AR4 <= 0) goto loc_13C51;
    AR4 = AR1 + 1;
    AC1 = AR1 & 0xffff;
    AC0 = XAR3;
    word_530A = AR4;
    AC0 += AC1;
    XAR4 = AC0;
    AR1 = word_5BF4;
    T1 = -AR1;
    AC0 = *(AR4 + 0xfc0);
    AC0 = AC0 << T1;
    *AR2++ = AC0;
    AR1 = T2 + 1;
    AC0 = AR1;
    AC1 = AC0 >> 31;
    HI(AC0) = AR1;
    AC0 = 0x6667 * AC0;
    AC0 = AC0 >> 18;
    AC0 -= AC1;
    AC0 = AC0 << 16;
    AC0 = 0xa * AC0;
    || AR1 = T2;
    AR1 -= AC0;
    TC1 = (AR1 != AR5);
    if (TC1) goto loc_13C68;
    word_5BF4 += -1;
    AR1 = word_530A;
    TC1 = ((uint)AR1 >= T0);
    if (TC1) goto loc_13C73;
    goto loc_13C79;
loc_13C51:
    AC1 = AR1 & 0xffff;
    AC0 = XAR3;
    AC0 += AC1;
    XAR4 = AC0;
    word_530A += 1;
    AR1 = *(AR4 + 0xfc0);
    *AR2++ = AR1;
loc_13C68:
    AR1 = word_530A;
    TC1 = ((uint)AR1 < T3);
    if (TC1) goto loc_13C79;
loc_13C73:
    word_530A = 0;
loc_13C79:
    T2 += 1;
loc_13C7B:
    XAR5 = POP();
    T3 = POP();
    T2 = POP();
    return;
}

/* @@ 0x00013C83 sub_13C83 | 136B | lifted | callers(1): sub_13D0B */
void sub_13C83(void)
{
    AR1 = word_59FA;
    AC0 = AR1 & 0xffff;
    AR2 = AR1 + 1;
    XAR3 = &word_3248;
    AC1 = AC0 << 4;
    word_59FA = AR2;
    AC1 += (AC0 << 5);
    AC0 = XAR3;
    AC0 += AC1;
    XAR2 = AC0;
    AR3 += 0x1439;
    AR2 += 0x12e9;
    REPEAT(0x2f + 1)  /* next instruction */
    *AR2++ = *AR3++;
    AR2 = 5;
    AR1 = word_59FA;
    TC1 = ((uint)AR1 < AR2);
    if (!TC1)  /* next instruction */
    word_59FA = 0;
    if (!TC1)  /* next instruction */
    AR1 = word_59FA;
    AR2 = word_59FC;
    TC1 = ((uint)AR2 != AR1);
    if (TC1) goto locret_13D09;
    AR1 = AR2 + 1;
    word_59FC = AR1;
    AR2 = 5;
    TC1 = ((uint)AR1 < AR2);
    if (!TC1)  /* next instruction */
    word_59FC = 0;
    word_59FC += 1;
    AR1 = word_59FC;
    TC1 = ((uint)AR1 < AR2);
    if (!TC1)  /* next instruction */
    word_59FC = 0;
locret_13D09:
    return;
}

/* @@ 0x00013D0B sub_13D0B | 139B | lifted | callers(1): sub_16355 */
void sub_13D0B(void)
{
    PUSH(T2);
    PUSH(XAR5);
    SP += -5;
    T2 = word_5A0C;
    AR1 = word_5BF2;
    if (AR1 == 0) goto loc_13D8E;
    word_5BF2 = 0;
    T0 = T2;
    sub_13BBC();
    XAR5 = &word_3248;
    AR4 = 0;
    XAR0 = AR5;
    || AR3 = 0;
    AR2 = word_5BEC;
    XAR1 = AR5;
    || T0 = 0;
    dbl(SP[0x0]) = XAR5;
    || T1 = T2;
    AR0 += 0x1439;
    AR1 += 0x13e5;
    sub_16CBF();
    T0 = T2;
    sub_13BBC();
    dbl(SP[0x0]) = XAR5;
    T0 = 0;
    || T1 = T2;
    XAR0 = AR5;
    || AR3 = 1;
    AR2 = word_5BEC;
    XAR1 = AR5;
    || AR4 = 0;
    AR0 += 0x1439;
    AR1 += 0x13e5;
    sub_16CBF();
    AR1 = T0 & 0x8000;
    if (AR1 == 0) goto loc_13D8B;
    XAR0 = XSP;
    XAR1 = AR5;
    AR0 += 2;
    sub_16D23();
loc_13D8B:
    sub_13C83();
loc_13D8E:
    SP += 5;
    XAR5 = POP();
    T2 = POP();
    return;
}

/* @@ 0x00013D96 sub_13D96 | 75B | lifted | callers(1): sub_13EEE */
void sub_13D96(void)
{
    PUSH(T2);
    PUSH(T3);
    PUSH(XAR5);
    PUSH(XAR7);
    SP += -7;
    XAR5 = AR0;
    XAR3 = XSP;
    REPEAT(5 + 1)  /* next instruction */
    *AR3++ = 0;
    XAR7 = &word_3248;
    T3 = 0x30;
    T2 = 0;
loc_13DB7:
    XAR0 = XSP;
    T1 = *(AR7 + 0x1439);
    T0 = T2;
    sub_165CE();
    T2 += 1;
    TC1 = ((uint)T2 < T3);
    AR7++;
    if (TC1) goto loc_13DB7;
    XAR3 = XSP;
    REPEAT(5 + 1)  /* next instruction */
    *AR5++ = *AR3++;
    SP += 7;
    XAR7 = POP();
    XAR5 = POP();
    T3 = POP();
    T2 = POP();
    return;
}

/* @@ 0x00013DE1 sub_13DE1 | 101B | lifted | callers(1): sub_13EEE */
void sub_13DE1(void)
{
    SP += -1;
    AC0 = T0;
    AR1 = word_5818;
    AR1 = (ulong)AR1 >> 1;
    AR2 = BFXTR(0xfffe, AC0);
    AR2 += AR1;
    word_5818 = AR2;
    AR2 = 0x3e7;
    AR1 = word_5818;
    TC1 = ((uint)AR2 >= AR1);
    if (!TC1)  /* next instruction */
    word_5818 = 0x3e7;
    AR2 = 0x1c;
    AR1 = word_5816;
    TC1 = ((uint)AR1 < AR2);
    if (TC1) goto loc_13E3B;
    word_5816 = 0;
    AR1 = word_944A;
    if (AR1 == 0) goto loc_13E33;
    T0 = word_5818;
    sub_13906();
loc_13E33:
    word_5818 = 0;
    goto loc_13E42;
loc_13E3B:
    word_5816 += 1;
loc_13E42:
    SP += 1;
    return;
}

/* @@ 0x00013E46 sub_13E46 | 168B | lifted | callers(1): sub_13EEE */
void sub_13E46(void)
{
    PUSH(T2);
    XAR3 = &word_3248;
    XAR2 = AR3;
    AR2 += 0x13e5;
    T1 = word_5810;
    T2 = word_580C;
    if (T0 <= 0) goto loc_13E92;
    AR1 = T0 - 1;
    BRC0 = AR1;
    AC0 = T2 & 0xffff;
    AC1 = AC0 << 5;
    BLOCK_REPEAT(BRC + 1, loc_13E8E)  /* loop through loc_13E8E */
    || AC1 += (AC0 << 7);
    AC0 = *AR2++;
    AR1 = BFXTR(0x8000, AC0);
    AR1 += AC0;
    AR1 = AR1 >> 1;
    AC0 = T1 & 0xffff;
    AC0 += AC1;
    AC2 = AC0 + 0x1062;
    AC0 = XAR3;
    AC0 += AC2;
    XAR4 = AC0;
loc_13E8E:
    *AR4 = AR1;
    || T1 += 1;
loc_13E92:
    AR1 = 0xa0;
    TC1 = ((uint)T1 < AR1);
    if (TC1) goto loc_13EE5;
    AR1 = 4;
    T2 += 1;
    TC1 = ((uint)T2 < AR1);
    if (!TC1) T2 = 0;
    AR2 = word_580E;
    T1 = 0;
    TC1 = ((uint)AR2 < T2);
    if (TC1) goto loc_13ECE;
    TC1 = ((uint)T2 >= AR2);
    if (TC1) goto loc_13EE0;
    AR1 = T2;
    AR2 = 2;
    || AR1 -= AR2;
    AR1 += 4;
    TC1 = ((uint)AR2 < AR1);
    if (TC1) goto loc_13EDA;
    goto loc_13EE0;
loc_13ECE:
    AR1 = T2;
    AR2 = 2;
    || AR1 -= AR2;
    TC1 = ((uint)AR2 >= AR1);
    if (TC1) goto loc_13EE0;
loc_13EDA:
    word_5814 = 1;
loc_13EE0:
    word_580C = T2;
loc_13EE5:
    word_5810 = T1;
    T2 = POP();
    return;
}

/* @@ 0x00013EEE sub_13EEE | 382B | lifted | callers(2): sub_156C5, sub_15A70 */
void sub_13EEE(void)
{
    PUSH(T2);
    PUSH(T3);
    PUSH(XAR5);
    PUSH(XAR6);
    PUSH(XAR7);
    SP += -0x14;
    dbl(AR2) = XAR0;
    T1 = word_5A04;
    AR1 = word_5A0E;
    SP[0xc] = AR1;
    TC1 = (word_5A02 >> 6) & 1;
    T3 = 0;
    if (TC1) T3 = 8;
    XAR7 = &word_3248;
    AC0 = *(AR7 + 0x13dd);
    AR1 = BFXTR(0xfff8, AC0);
    AR1 = AR1 & 4;
    T3 |= AR1;
    AR1 = word_9442;
    if (AR1 == 0) goto loc_13F37;
    AR1 = word_9444;
    if (AR1 == 0) goto loc_13F61;
loc_13F37:
    AR1 = word_9448;
    if (AR1 != 0) goto loc_13F61;
    XAR3 = AR7;
    XAR6 = AR7;
    AR3 += 0xbec;
    AR6 += 0x1439;
    dbl(AR0) = XAR3;
    XAR1 = AR6;
    || T0 = 0;
    XAR0 = AR6;
    || AR2 = T3;
    sub_16DBA();
    goto loc_13FB9;
loc_13F61:
    XAR6 = AR7;
    XAR3 = &word_A1BC;
    AR6 += 0x1439;
    XAR2 = AR6;
    || REPEAT(0x47 + 1)  /* next instruction */
    *AR2++ = *AR3++;
    XAR3 = AR7;
    XAR0 = AR6;
    XAR1 = AR6;
    || T0 = 0;
    AR3 += 0xbec;
    dbl(AR0) = XAR3;
    || AR2 = T3;
    sub_16DBA();
    XAR5 = AR7;
    AR5 += 0x1439;
    XAR3 = AR7;
    AR3 += 0x14c9;
    dbl(T3) = XAR3;
    T2 = 0;
loc_13FA1:
    XAR0 = dbl(T3);
    T0 = T2;
    sub_1665C();
    *AR5++ = T0;
    AR1 = 0x30;
    T2 += 1;
    TC1 = (T2 < AR1);
    if (TC1) goto loc_13FA1;
loc_13FB9:
    XAR0 = XSP;
    XAR1 = dbl(AR0);
    sub_16D9E();
    AR1 = SP[0x3];
    || AR2 = 4;
    TC1 = (AR1 < AR2);
    if (TC1) goto loc_13FE1;
    AR1 = ST0;
    AR2 = 0x6a6;
    AR1 += SP[0x2];
    TC1 = (AR1 < AR2);
    if (!TC1) SP[0x8] = 1;
    if (!TC1) goto loc_13FE4;
loc_13FE1:
    SP[0x8] = 0;
loc_13FE4:
    XAR1 = XSP;
    XAR5 = AR7;
    AR5 += 0xbf6;
    XAR0 = AR5;
    sub_16CF5();
    AR1 = word_9440;
    if (AR1 == 0) goto loc_14008;
    AR1 = word_9444;
    if (AR1 != 0) goto loc_14008;
    XAR0 = dbl(AR2);
    sub_13D96();
loc_14008:
    T0 = SP[0x2];
    sub_13DE1();
    AR7 += 0x13e5;
    XAR4 = AR5;
    XAR1 = AR6;
    || T1 = 0;
    XAR0 = AR7;
    || AR2 = T3;
    T0 = SP[0xc];
    || AR3 = 0;
    sub_16CD0();
    T2 = T0;
    T0 = SP[0xc];
    sub_13E46();
    XAR1 = AR6;
    || T1 = 0;
    XAR4 = AR5;
    || AR2 = T3;
    XAR0 = AR7;
    || AR3 = 1;
    sub_16CD0();
    T0 = SP[0xc];
    sub_13E46();
    TC1 = (T2 >> SP[5]) & 1;
    if (TC1) goto loc_1405E;
    AR1 = T2 & 0x8000;
    if (AR1 == 0) goto loc_1405E;
    XAR0 = XSP;
    XAR1 = AR5;
    AR0 += 0xa;
    sub_16D19();
loc_1405E:
    SP += 0x14;
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T3 = POP();
    T2 = POP();
    return;
}

/* @@ 0x0001406C sub_1406C | 12B | lifted | callers(0):  */
void sub_1406C(void)
{
    word_5A0C = T0;
    word_5A0E = T1;
    return;
}

/* @@ 0x00014078 sub_14078 | 16B | lifted | callers(0):  */
void sub_14078(void)
{
    TC1 = (T0 >> SP[7]) & 1;
    if (!TC1) goto loc_14081;
    T0 = T0 | 0xff00;
loc_14081:
    word_5A0A = T0;
    return;
}

/* @@ 0x00014088 sub_14088 | 7B | lifted | callers(0):  */
void sub_14088(void)
{
    word_5A08 = T0;
    return;
}

/* @@ 0x0001408F sub_1408F | 7B | lifted | callers(0):  */
void sub_1408F(void)
{
    word_5A04 = T0;
    return;
}

/* @@ 0x00014096 sub_14096 | 7B | lifted | callers(0):  */
void sub_14096(void)
{
    word_5A06 = T0;
    return;
}

/* @@ 0x0001409D sub_1409D | 7B | lifted | callers(0):  */
void sub_1409D(void)
{
    word_5A02 = T0;
    return;
}

/* @@ 0x000140A4 sub_140A4 | 14B | lifted | callers(4): sub_140ED, sub_14425, sub_14466, sub_144B0 */
void sub_140A4(void)
{
    XAR3 = &word_530C;
    REPEAT(0x286 + 1)  /* next instruction */
    *AR3++ = 0;
    return;
}

/* @@ 0x000140B2 sub_140B2 | 13B | lifted | callers(1): sub_156C5 */
void sub_140B2(void)
{
    XAR3 = &word_5BDA;
    REPEAT(2 + 1)  /* next instruction */
    *AR3++ = *AR0++;
    return;
}

/* @@ 0x000140BF sub_140BF | 46B | lifted | callers(1): sub_140ED */
void sub_140BF(void)
{
    word_5A02 |= 0xff;
    word_5A02 &= 0xff84;
    word_5A04 = 4;
    word_5A08 = 0x21;
    word_5A0A = -0x16;
    word_5A0C = 0x50;
    word_5A0E = 0x50;
    return;
}

/* @@ 0x000140ED sub_140ED | 49B | lifted | callers(1): sub_1638A */
void sub_140ED(void)
{
    SP += -1;
    XAR3 = &word_3248;
    REPEAT(0x14d5 + 1)  /* next instruction */
    *AR3++ = 0;
    sub_140BF();
    sub_140A4();
    word_5BEC = 0x1840;
    word_5BF2 = 0;
    word_5BEE = 0;
    word_5BF0 = 0;
    SP += 1;
    return;
}

/* @@ 0x0001411E sub_1411E | 28B | lifted | callers(2): sub_14201, sub_157E1 */
void sub_1411E(void)
{
    word_59FC += 1;
    AR2 = 5;
    AR1 = word_59FC;
    TC1 = ((uint)AR1 < AR2);
    if (!TC1)  /* next instruction */
    word_59FC = 0;
    return;
}

/* @@ 0x0001413A sub_1413A | 20B | lifted | callers(1): sub_1414E */
void sub_1413A(void)
{
    if (T0 == 0)  /* next instruction */
    word_5BEC &= 0xbfff;
    if (T0 != 0)  /* next instruction */
    word_5BEC |= 0x4000;
    return;
}

/* @@ 0x0001414E sub_1414E | 39B | lifted | callers(1): sub_1432E */
void sub_1414E(void)
{
    SP += -1;
    AR1 = T0;
    if (AR1 != 0) goto loc_1415B;
    T0 = 0;
    sub_1413A();
    goto loc_14171;
loc_1415B:
    T0 = 1;
    sub_1413A();
    XAR0 = &word_3248;
    T1 = word_5A0A;
    T0 = AR1;
    sub_16CE1();
loc_14171:
    SP += 1;
    return;
}

/* @@ 0x00014175 sub_14175 | 35B | lifted | callers(0):  */
void sub_14175(void)
{
    AR1 = word_5A00;
    TC1 = ((uint)AR1 == T0);
    if (TC1) goto locret_14196;
    word_5A00 = T0;
    if (T0 == 0)  /* next instruction */
    word_59FE = 0;
    if (T0 != 0)  /* next instruction */
    word_59FE = 3;
locret_14196:
    return;
}

/* @@ 0x00014198 sub_14198 | 105B | lifted | callers(1): sub_157E1 */
void sub_14198(void)
{
    PUSH(T2);
    PUSH(T3);
    PUSH(XAR5);
    PUSH(XAR7);
    SP += -1;
    BRC0 = 5;
    XAR5 = &word_3248;
    XAR3 = AR5;
    || BLOCK_REPEAT(BRC + 1, loc_141B5)  /* loop through loc_141B5 */
    *(AR3 + 0x14cc) = 0;
loc_141B5:
    AR3++;
    XAR7 = AR5;
    AR7 += 0x14cc;
    T3 = 0x30;
    T2 = 0;
loc_141C4:
    AC0 = uns(word_59FC);
    AC1 = AC0 << 4;
    AC1 += (AC0 << 5);
    AC0 = T2 & 0xffff;
    AC1 += AC0;
    AC0 = XAR5;
    AC0 += AC1;
    XAR3 = AC0;
    XAR0 = AR7;
    || T0 = T2;
    T1 = *(AR3 + 0x12e9);
    sub_165CE();
    T2 += 1;
    TC1 = ((uint)T2 < T3);
    if (TC1) goto loc_141C4;
    XAR0 = AR7;
    SP += 1;
    XAR7 = POP();
    XAR5 = POP();
    T3 = POP();
    T2 = POP();
    return;
}

/* @@ 0x00014201 sub_14201 | 201B | lifted | callers(1): sub_157E1 */
void sub_14201(void)
{
    PUSH(T2);
    PUSH(T3);
    PUSH(XAR5);
    PUSH(XAR6);
    PUSH(XAR7);
    SP += -0x48;
    XAR7 = AR0;
    AC0 = XAR7;
    if (AC0 == 0) goto loc_142BC;
    AR1 = word_5A00;
    if (AR1 == 0) goto loc_14271;
    AR1 = word_59FE;
    if (AR1 != 0) goto loc_1426A;
    XAR6 = &word_A63A;
    XAR5 = &word_3248;
    T3 = 0x48;
    T2 = 0;
loc_1423A:
    XAR0 = AR6;
    || T0 = T2;
    sub_1665C();
    AC0 = uns(word_59FC);
    AC1 = AC0 << 4;
    AC1 += (AC0 << 5);
    AC0 = T2 & 0xffff;
    AC1 += AC0;
    AC0 = XAR5;
    AC0 += AC1;
    XAR3 = AC0;
    *(AR3 + 0x12e9) = T0;
    T2 += 1;
    TC1 = ((uint)T2 < T3);
    if (TC1) goto loc_1423A;
    goto loc_14271;
loc_1426A:
    word_59FE += -1;
loc_14271:
    AC0 = uns(word_59FC);
    XAR2 = &word_3248;
    AC1 = AC0 << 4;
    AC1 += (AC0 << 5);
    AC0 = XAR2;
    AC0 += AC1;
    XAR3 = AC0;
    XAR0 = XSP;
    T0 = 0;
    AR2 += 0xbe2;
    AR3 += 0x12e9;
    AC0 = XAR3;
    XAR1 = AC0;
    sub_16DB0();
    sub_1411E();
    XAR5 = XSP;
    T2 = 0;
    T3 = 0x48;
loc_142A8:
    T1 = *AR5++;
    XAR0 = AR7;
    || T0 = T2;
    sub_165FE();
    T2 += 1;
    TC1 = ((uint)T2 < T3);
    if (TC1) goto loc_142A8;
loc_142BC:
    SP += 0x48;
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T3 = POP();
    T2 = POP();
    return;
}

/* @@ 0x000142CA sub_142CA | 22B | lifted | callers(1): sub_157E1 */
void sub_142CA(void)
{
    AR1 = word_59FC;
    AR2 = word_59FA;
    TC1 = ((uint)AR2 != AR1);
    T0 = 0;
    if (TC1) T0 = 1;
    return;
}

/* @@ 0x000142E0 sub_142E0 | 26B | lifted | callers(1): sub_1432E */
void sub_142E0(void)
{
    TC1 = (word_5A02 >> 2) & 1;
    if (!TC1)  /* next instruction */
    word_5BEC &= 0xffbf;
    if (TC1)  /* next instruction */
    word_5BEC |= 0x40;
    return;
}

/* @@ 0x000142FA sub_142FA | 26B | lifted | callers(1): sub_1432E */
void sub_142FA(void)
{
    TC1 = (word_5A02 >> 7) & 1;
    if (!TC1)  /* next instruction */
    word_5BEC &= 0xf7ff;
    if (TC1)  /* next instruction */
    word_5BEC |= 0x800;
    return;
}

/* @@ 0x00014314 sub_14314 | 26B | lifted | callers(1): sub_1432E */
void sub_14314(void)
{
    TC1 = (word_5A06 >> 7) & 1;
    if (!TC1)  /* next instruction */
    word_5BEC &= 0xefff;
    if (TC1)  /* next instruction */
    word_5BEC |= 0x1000;
    return;
}

/* @@ 0x0001432E sub_1432E | 115B | lifted | callers(2): sub_1228B, sub_157BB */
void sub_1432E(void)
{
    PUSH(XAR5);
    AR1 = word_5BEE;
    if (AR1 != 0) goto loc_1439D;
    XAR5 = &word_3248;
    T0 = 1;
    XAR0 = AR5;
    || T1 = 1;
    sub_16D03();
    XAR0 = AR5;
    || T0 = 1;
    AR0 += 0xbe2;
    sub_16D94();
    XAR3 = AR5;
    XAR2 = AR3;
    AR2 += 0x12e9;
    REPEAT(0xf3 + 1)  /* next instruction */
    *AR2++ = 0;
    AR3 += 0xfc0;
    REPEAT(0xa1 + 1)  /* next instruction */
    *AR3++ = 0;
    word_5BEC = 0x1840;
    word_5BF4 = 0xf;
    TC1 = (word_5A02 >> 0) & 1;
    if (!TC1) goto loc_1438C;
    sub_142E0();
    sub_142FA();
    sub_14314();
loc_1438C:
    T0 = 0;
    sub_1414E();
    word_5BF0 = 0;
    word_5BEE = 1;
loc_1439D:
    XAR5 = POP();
    return;
}

/* @@ 0x000143A1 sub_143A1 | 96B | lifted | callers(1): sub_12737 */
void sub_143A1(void)
{
    AR1 = word_5308;
    AC0 = (0 << 16);
    AR2 = AR1 + 1;
    AC1 = AR1 & 0xffff;
    AC0 = AC0 | 0x28e4;
    AC0 += AC1;
    XAR3 = AC0;
    word_5308 = AR2;
    *AR3 = T0;
    AR2 = 0xa0;
    AR1 = word_5308;
    TC1 = ((uint)AR1 < AR2);
    if (!TC1)  /* next instruction */
    word_5308 = 0;
    if (!TC1)  /* next instruction */
    AR1 = word_5308;
    T1 = -0x3333;
    AC0 = word_5308 * T1 /* unsigned */;
    AC0 = (ulong)AC0 >> 23;
    AC0 = AC0 << 16;
    AC0 = 0xa0 * AC0;
    AR2 = AC0;
    TC1 = ((uint)AR1 != AR2);
    if (!TC1)  /* next instruction */
    word_5BF2 = 1;
    return;
}

/* @@ 0x00014401 sub_14401 | 8B | lifted | callers(2): sub_1226F, sub_157E1 */
void sub_14401(void)
{
    word_5BEE = 0;
    return;
}

/* @@ 0x00014409 sub_14409 | 28B | lifted | callers(1): sub_15A70 */
void sub_14409(void)
{
    AC0 = (0 << 16);
    AC1 = T1 & 0xffff;
    AC0 = AC0 | 0x2d5d;
    AC0 += AC1;
    XAR3 = AC0;
    AC1 = T0;
    AC1 = AC1 >> 8;
    AC1 = AC1 & 0xf;
    *AR3 = AC1;
    return;
}

/* @@ 0x00014425 sub_14425 | 65B | lifted | callers(1): sub_12618 */
void sub_14425(void)
{
    PUSH(XAR5);
    sub_140A4();
    XAR5 = &word_3248;
    XAR3 = AR5;
    AR3 += 0x14c9;
    REPEAT(2 + 1)  /* next instruction */
    *AR3++ = 0;
    XAR0 = AR5;
    || T0 = 1;
    AR0 += 0xbf6;
    sub_16D0D();
    XAR0 = AR5;
    || T0 = 1;
    AR0 += 0xbec;
    sub_16D94();
    word_5BEE = 0;
    word_5BF0 = 1;
    XAR5 = POP();
    return;
}

/* @@ 0x00014466 sub_14466 | 74B | lifted | callers(1): sub_12517 */
void sub_14466(void)
{
    PUSH(XAR5);
    sub_15CEB();
    word_5BF0 = 0;
    AR1 = 2;
    TC1 = ((uint)T0 == AR1);
    if (TC1) goto loc_14483;
    AR1 = 1;
    TC1 = ((uint)T0 != AR1);
    if (TC1) goto loc_144AC;
loc_14483:
    sub_140A4();
    XAR5 = &word_3248;
    XAR0 = AR5;
    || T0 = 1;
    AR0 += 0xbf6;
    sub_16D0D();
    XAR0 = AR5;
    || T0 = 1;
    AR0 += 0xbec;
    sub_16D94();
    word_5BF0 = 1;
loc_144AC:
    XAR5 = POP();
    return;
}

/* @@ 0x000144B0 sub_144B0 | 61B | lifted | callers(1): sub_15A70 */
void sub_144B0(void)
{
    PUSH(XAR5);
    AR1 = word_5BF0;
    if (AR1 != 0) goto loc_144E9;
    sub_140A4();
    XAR5 = &word_3248;
    XAR0 = AR5;
    || T0 = 1;
    AR0 += 0xbf6;
    sub_16D0D();
    XAR0 = AR5;
    || T0 = 1;
    AR0 += 0xbec;
    sub_16D94();
    word_5BEE = 0;
    word_5BF0 = 1;
loc_144E9:
    XAR5 = POP();
    return;
}

/* @@ 0x000144ED sub_144ED | 40B | lifted | callers(2): sub_15A36, sub_15A70 */
void sub_144ED(void)
{
    SP += -1;
    AR1 = word_9448;
    if (AR1 == 0)  /* next instruction */
    word_5BF0 = 0;
    AR1 = word_944A;
    if (AR1 == 0) goto loc_14511;
    word_5818 = 0;
    T0 = 0;
    sub_13906();
loc_14511:
    SP += 1;
    return;
}

/* @@ 0x00014515 sub_14515 | 104B | lifted | callers(1): sub_14CF8 */
void sub_14515(void)
{
    PUSH(T2);
    PUSH(T3);
    SP += -1;
    T2 = word_580E;
    AC0 = T2 & 0xffff;
    AR1 = word_5812;
    AC1 = AC0 << 5;
    AC1 += (AC0 << 7);
    AC0 = AR1 & 0xffff;
    AC0 = (0 << 16);
    || AC1 += AC0;
    AC0 = AC0 | 0x2986;
    AC0 += AC1;
    XAR3 = AC0;
    T3 = AR1 + 1;
    T0 = *AR3;
    AR1 = word_9448;
    if (AR1 == 0) goto loc_14552;
    sub_1208E();
loc_14552:
    AR1 = 0xa0;
    TC1 = ((uint)T3 < AR1);
    if (TC1) goto loc_14570;
    AR1 = 4;
    T2 += 1;
    TC1 = ((uint)T2 < AR1);
    if (!TC1) T2 = 0;
    word_580E = T2;
    T3 = 0;
loc_14570:
    word_5812 = T3;
    SP += 1;
    T3 = POP();
    T2 = POP();
    return;
}

/* @@ 0x0001457D sub_1457D | 42B | lifted | callers(1): sub_14CF8 */
void sub_1457D(void)
{
    AR1 = word_5814;
    if (AR1 == 0) T0 = 0;
    if (AR1 == 0) goto locret_145A5;
    AR1 = word_580E;
    AR2 = word_580C;
    TC1 = ((uint)AR2 == AR1);
    T0 = 1;
    if (TC1)  /* next instruction */
    word_5814 = 0;
    if (TC1) T0 = 0;
locret_145A5:
    return;
}

/* @@ 0x000145A7 sub_145A7 | 72B | lifted | callers(1): sub_156C5 */
void sub_145A7(void)
{
    TC1 = (word_5814 == 1);
    if (!TC1) goto loc_145EB;
    AR1 = word_580C;
    AR2 = word_580E;
    T0 = 0;
    TC1 = ((uint)AR2 < AR1);
    if (TC1) goto loc_145DD;
    TC1 = ((uint)AR1 < AR2);
    if (!TC1) T0 = 1;
    if (!TC1) goto locret_145ED;
    AR2 = 3;
    || AR1 -= AR2;
    AR1 += 4;
    TC1 = ((uint)AR1 < AR2);
    if (TC1) goto loc_145E7;
    goto locret_145ED;
loc_145DD:
    AR1 -= AR2;
    AR2 = 3;
    TC1 = ((uint)AR1 >= AR2);
    if (TC1) goto locret_145ED;
loc_145E7:
    T0 = 1;
    goto locret_145ED;
loc_145EB:
    T0 = 1;
locret_145ED:
    return;
}

/* @@ 0x000145EF sub_145EF | 22B | lifted | callers(1): sub_133B3 */
void sub_145EF(void)
{
    word_9452 = 1;
    XAR3 = &word_2EE00;
    AC0 = XAR3;
    dbl(dword_3240) = AC0;
    return;
}

/* @@ 0x00014605 sub_14605 | 16B | lifted | callers(1): sub_13A84 */
void sub_14605(void)
{
    XAR3 = &word_2EE00;
    AC0 = XAR3;
    dbl(dword_3244) = AC0;
    return;
}

/* @@ 0x00014615 sub_14615 | 38B | lifted | callers(1): sub_1623F */
void sub_14615(void)
{
    T0 = 0;
    AR1 = word_943C;
    if (AR1 != 0) goto loc_14627;
    AR1 = word_320E;
    if (AR1 == 0) T0 = 1;
loc_14627:
    TC1 = (word_320A == 1);
    if (TC1) goto loc_14637;
    AR1 = word_945C;
    if (AR1 == 0) goto locret_14639;
loc_14637:
    T0 = 1;
locret_14639:
    return;
}

/* @@ 0x0001463B sub_1463B | 75B | lifted | callers(7): sub_12256, sub_1226F, sub_1228B, sub_133B3, sub_14686 */
void sub_1463B(void)
{
    AR1 = word_9458;
    if (AR1 != 0) goto loc_1464C;
    AR1 = word_943E;
    if (AR1 != 0) goto loc_14669;
    goto loc_1467F;
loc_1464C:
    AR1 = word_943C;
    if (AR1 != 0) goto loc_14661;
    AR1 = 1;
    TC1 = (word_3230 == 1);
    if (!TC1) goto loc_14674;
    goto loc_1467F;
loc_14661:
    AR1 = word_3234;
    if (AR1 == 0) goto loc_1467F;
loc_14669:
    AR2 = word_3230;
    TC1 = (AR2 == AR1);
    if (TC1) goto loc_1467F;
loc_14674:
    XAR3 = &word_321C;
    REPEAT(1 + 1)  /* next instruction */
    *AR3++ = 0;
loc_1467F:
    word_3230 = AR1;
    return;
}

/* @@ 0x00014686 sub_14686 | 21B | lifted | callers(1): sub_1623F */
void sub_14686(void)
{
    SP += -1;
    word_320E = 0;
    word_3234 = 0;
    sub_1463B();
    SP += 1;
    return;
}

/* @@ 0x0001469B sub_1469B | 84B | lifted | callers(1): sub_1623F */
void sub_1469B(void)
{
    SP += -1;
    word_3234 = 0;
    word_3230 = 0;
    XAR3 = &word_3200;
    REPEAT(7 + 1)  /* next instruction */
    *AR3++ = 0;
    AR1 = word_3200;
    AC0 = (0 << 16);
    AC1 = AR1 & 0xffff;
    AC0 = AC0 | 0x100;
    AC0 += AC1;
    XAR3 = AC0;
    AR1 += 1;
    word_3200 = AR1;
    AR1 = word_322A;
    *AR3 = AR1;
    AR1 = word_943C;
    if (AR1 != 0) goto loc_146E7;
    sub_129A2();
    sub_1463B();
    goto loc_146EB;
loc_146E7:
    sub_14E7A();
loc_146EB:
    SP += 1;
    return;
}

/* @@ 0x000146EF sub_146EF | 77B | lifted | callers(1): sub_1619A */
void sub_146EF(void)
{
    word_3232 = 0;
    word_3234 = 0;
    word_3224 = 0;
    XAR3 = &word_200;
    REPEAT(0x17ff + 1)  /* next instruction */
    *AR3++ = 0;
    XAR3 = &word_3200;
    REPEAT(0x14 + 1)  /* next instruction */
    *AR3++ = 0;
    XAR3 = &word_322A;
    REPEAT(5 + 1)  /* next instruction */
    *AR3++ = 0;
    XAR3 = &word_323C;
    REPEAT(5 + 1)  /* next instruction */
    *AR3++ = 0;
    word_3236 = 0;
    word_3238 = 0;
    return;
}

/* @@ 0x0001473C sub_1473C | 209B | lifted | callers(1): sub_16355 */
void sub_1473C(void)
{
    PUSH(T2);
    PUSH(T3);
    PUSH(XAR5);
    SP += -6;
    AR1 = word_3200;
    AR3 = word_3202;
    TC1 = ((uint)AR3 < AR1);
    if (TC1) goto loc_14768;
    TC1 = ((uint)AR1 >= AR3);
    if (TC1) goto loc_14803;
    AR1 -= AR3;
    AR2 = AR1 + 0x400;
    if (AR2 != 0) goto loc_14774;
    goto loc_14803;
loc_14768:
    AR2 = AR1;
    AR2 -= AR3;
    TC1 = ((uint)AR1 == AR3);
    if (TC1) goto loc_14803;
loc_14774:
    AR1 = 0x3d0;
    TC1 = ((uint)AR2 >= AR1);
    if (TC1) goto loc_14803;
    AR1 = word_320C;
    if (AR1 != 0) goto loc_1479D;
    sub_129BC();
    if (T0 == 0)  /* next instruction */
    word_320C = 0;
    if (T0 == 0) goto loc_14803;
    word_320C = 1;
loc_1479D:
    sub_12A04();
    XAR0 = XSP;
    sub_12A38();
    T2 = 0x39c;
    T3 = 0x400;
    BRC0 = 5;
    T0 = word_322A;
    T1 = word_320E;
    AR1 = word_3200;
    XAR3 = &word_200;
    XAR2 = XSP;
    || BLOCK_REPEAT(BRC + 1, loc_147F6)  /* loop through loc_147F6 */
    AC1 = AR1 & 0xffff;
    AC0 = XAR3;
    AC0 += AC1;
    XAR4 = AC0;
    AR5 = T0 + *AR2;
    AR1 += 1;
    *AR4 = AR5;
    || TC1 = ((uint)AR1 < T3);
    if (!TC1) AR1 = 0;
    if (T1 != 0) goto loc_147F6;
    TC1 = ((uint)T2 >= AR1);
    if (!TC1) T1 = 1;
    if (!TC1)  /* next instruction */
    word_320E = 1;
loc_147F6:
    AR2++;
    word_3200 = AR1;
    word_320C = 0;
loc_14803:
    SP += 6;
    XAR5 = POP();
    T3 = POP();
    T2 = POP();
    return;
}

/* @@ 0x0001480D sub_1480D | 47B | lifted | callers(1): sub_1486F */
void sub_1480D(void)
{
    AR1 = word_323A;
    AR1 = AR1 & 0x110;
    if (AR1 == 0) goto loc_14826;
    AR2 = 0x110;
    TC1 = ((uint)AR1 == AR2);
    if (!TC1) T0 = 1;
    if (!TC1) goto loc_14828;
loc_14826:
    T0 = 0;
loc_14828:
    AR1 = word_323A;
    AR1 = (ulong)AR1 << 1;
    AR1 = AR1 & 0x1ff;
    AR1 += T0;
    word_323A = AR1;
    return;
}

/* @@ 0x0001483C sub_1483C | 51B | lifted | callers(1): sub_1486F */
void sub_1483C(void)
{
    SP += -1;
    SP[0x0] = 0x5555;
    XAR0 = XSP;
    T0 = word_3206;
    AR1 = T0 + 1;
    word_3206 = AR1;
    sub_1665C();
    AR2 = 0x10;
    AR1 = word_3206;
    TC1 = ((uint)AR1 < AR2);
    if (!TC1)  /* next instruction */
    word_3206 = 0;
    SP += 1;
    return;
}

/* @@ 0x0001486F sub_1486F | 337B | lifted | callers(1): sub_16355 */
void sub_1486F(void)
{
    PUSH(T2);
    PUSH(T3);
    PUSH(XAR5);
    SP += -0xa;
    AR1 = word_3200;
    AR3 = word_3202;
    TC1 = ((uint)AR3 < AR1);
    if (TC1) goto loc_1489B;
    TC1 = ((uint)AR1 >= AR3);
    if (TC1) goto loc_149B6;
    AR1 -= AR3;
    AR2 = AR1 + 0x400;
    if (AR2 != 0) goto loc_148A7;
    goto loc_149B6;
loc_1489B:
    AR2 = AR1;
    AR2 -= AR3;
    TC1 = ((uint)AR1 == AR3);
    if (TC1) goto loc_149B6;
loc_148A7:
    AR1 = 0x3ce;
    TC1 = ((uint)AR2 >= AR1);
    if (TC1) goto loc_149B6;
    AR1 = word_320C;
    if (AR1 != 0) goto loc_14940;
    word_320C = 1;
    AR1 = word_945C;
    if (AR1 == 0) goto loc_148E5;
    AR2 = 1;
    TC1 = ((uint)AR1 == AR2);
    if (TC1) goto loc_14938;
    AR2 = 2;
    TC1 = ((uint)AR1 == AR2);
    if (TC1) goto loc_1492E;
    AR2 = 3;
    TC1 = ((uint)AR1 == AR2);
    if (!TC1) goto loc_14926;
loc_148E5:
    AR1 = word_320A;
    if (AR1 == 0) goto loc_148F8;
    AR2 = 1;
    TC1 = (AR1 == AR2);
    if (TC1) goto loc_1491E;
    goto loc_14940;
loc_148F8:
    sub_159F2();
    if (T0 != 0) goto loc_14916;
    sub_157E1();
    word_3204 = T0;
    sub_159EB();
    if (T0 != 0)  /* next instruction */
    word_320C = 0;
    goto loc_14940;
loc_14916:
    word_320C = 0;
    goto loc_14940;
loc_1491E:
    word_3204 = 0;
    goto loc_14940;
loc_14926:
    word_320C = 0;
    goto loc_14940;
loc_1492E:
    sub_1480D();
    word_3204 = T0;
    goto loc_14940;
loc_14938:
    sub_1483C();
    word_3204 = T0;
loc_14940:
    sub_159EB();
    if (T0 != 0) goto loc_149B6;
    AR1 = word_320C;
    if (AR1 == 0) goto loc_149B6;
    XAR0 = XSP;
    T0 = word_3204;
    sub_14E87();
    T2 = 0x39c;
    T3 = 0x400;
    BRC0 = 9;
    XAR3 = &word_200;
    T1 = word_320E;
    AR1 = word_3200;
    T0 = word_322A;
    XAR2 = XSP;
    || BLOCK_REPEAT(BRC + 1, loc_149A9)  /* loop through loc_149A9 */
    AC1 = AR1 & 0xffff;
    AC0 = XAR3;
    AC0 += AC1;
    XAR4 = AC0;
    AR5 = T0 + *AR2;
    AR1 += 1;
    *AR4 = AR5;
    || TC1 = ((uint)AR1 < T3);
    if (!TC1) AR1 = 0;
    if (T1 != 0) goto loc_149A9;
    TC1 = ((uint)T2 >= AR1);
    if (!TC1) T1 = 1;
    if (!TC1)  /* next instruction */
    word_320E = 1;
loc_149A9:
    AR2++;
    word_3200 = AR1;
    word_320C = 0;
loc_149B6:
    SP += 0xa;
    XAR5 = POP();
    T3 = POP();
    T2 = POP();
    return;
}

/* @@ 0x000149C0 sub_149C0 | 112B | lifted | callers(1): sub_16355 */
void sub_149C0(void)
{
    SP += -7;
    AR1 = word_321C;
    T1 = word_321E;
    TC1 = ((uint)T1 < AR1);
    if (TC1) goto loc_149EB;
    TC1 = ((uint)AR1 >= T1);
    if (TC1) goto loc_14A2C;
    AR2 = 6;
    || AR1 -= T1;
    AR1 += 0x400;
    TC1 = ((uint)AR1 >= AR2);
    if (TC1) goto loc_149F6;
    goto loc_14A2C;
loc_149EB:
    AR1 -= T1;
    || AR2 = 6;
    TC1 = ((uint)AR1 < AR2);
    if (TC1) goto loc_14A2C;
loc_149F6:
    BRC0 = 5;
    XAR3 = &word_200;
    AR1 = 0x400;
    XAR2 = XSP;
    || BLOCK_REPEAT(BRC + 1, loc_14A1D)  /* loop through loc_14A1D */
    AC1 = T1 & 0xffff;
    AC0 = XAR3;
    AC0 += AC1;
    XAR4 = AC0;
    AR4 = *(AR4 + 0xc00);
    *AR2++ = AR4;
    T1 += 1;
    TC1 = ((uint)T1 < AR1);
loc_14A1D:
    if (!TC1) T1 = 0;
    word_321E = T1;
    XAR0 = XSP;
    sub_12737();
loc_14A2C:
    SP += 7;
    return;
}

/* @@ 0x00014A30 sub_14A30 | 149B | lifted | callers(1): sub_1638A */
void sub_14A30(void)
{
    SP += -1;
    INTM = 1;
    AR1 = word_323C;
    word_323C = 0;
    INTM = 0;
    if (AR1 == 0) goto loc_14AC1;
    AC1 = dbl(dword_3240);
    if (AC1 != 0) goto loc_14A6C;
    AR2 = word_9454;
    if (AR2 != 0) goto loc_14A94;
    word_9452 = 0;
    AC1 = dbl(dword_3244);
    if (AC1 != 0) goto loc_14A9D;
    goto loc_14AC1;
loc_14A6C:
    AC2 = AR1 & 0xffff;
    AC0 = AC1 | 0;
    AC0 -= AC2;
    TC1 = ((uint)AC1 < AC0);
    if (TC1) goto loc_14A8C;
    dbl(dword_3240) = AC0;
    AC1 = dbl(dword_3244);
    if (AC1 != 0) goto loc_14A9D;
    goto loc_14AC1;
loc_14A8C:
    AC0 = 0;
    dbl(dword_3240) = AC0;
loc_14A94:
    AC1 = dbl(dword_3244);
    if (AC1 == 0) goto loc_14AC1;
loc_14A9D:
    AC2 = AR1 & 0xffff;
    AC0 = AC1 | 0;
    AC0 -= AC2;
    TC1 = ((uint)AC1 < AC0);
    if (TC1) goto loc_14AB5;
    dbl(dword_3244) = AC0;
    if (AC0 == 0) goto loc_14ABD;
    goto loc_14AC1;
loc_14AB5:
    AC0 = 0;
    dbl(dword_3244) = AC0;
loc_14ABD:
    sub_13B60();
loc_14AC1:
    SP += 1;
    return;
}

/* @@ 0x00014AC5 sub_14AC5 | 15B | lifted | callers(1): sub_1619A */
void sub_14AC5(void)
{
    SP += -1;
    sub_14F1A();
    word_322A = T0;
    SP += 1;
    return;
}

/* @@ 0x00014AD4 sub_14AD4 | 19B | lifted | callers(2): sub_133B3, sub_1623F */
void sub_14AD4(void)
{
    word_3232 = 0;
    XAR3 = &word_3210;
    REPEAT(5 + 1)  /* next instruction */
    *AR3++ = 0;
    return;
}

/* @@ 0x00014AE7 sub_14AE7 | 34B | lifted | callers(4): sub_133B3, sub_15A70, sub_1619A, sub_1623F */
void sub_14AE7(void)
{
    SP += -1;
    AR1 = word_943C;
    if (AR1 != 0) goto loc_14AF6;
    sub_129E2();
    goto loc_14AFF;
loc_14AF6:
    T0 = word_945E;
    sub_14F28();
loc_14AFF:
    word_3232 = 1;
    SP += 1;
    return;
}

/* @@ 0x00014B09 sub_14B09 | 14B | lifted | callers(2): sub_12256, sub_1228B */
void sub_14B09(void)
{
    word_3218 = 0;
    word_321A = 0;
    return;
}

/* @@ 0x00014B17 sub_14B17 | 467B | lifted | callers(1): sub_16355 */
void sub_14B17(void)
{
    PUSH(T2);
    PUSH(T3);
    PUSH(XAR5);
    PUSH(XAR6);
    PUSH(XAR7);
    SP += -2;
    word_323E = 0;
    T2 = word_3212;
    AR1 = word_3210;
    TC1 = ((uint)AR1 == T2);
    if (TC1) goto loc_14C72;
    XAR5 = &word_200;
    T3 = 0x30;
    AR6 = 0x30;
    AR7 = 0x30;
loc_14B4D:
    AC1 = T2 & 0xffff;
    AC0 = XAR5;
    AC0 += AC1;
    XAR3 = AC0;
    T0 = *(AR3 + 0x400);
    AR1 = word_943C;
    AR2 = 0x400;
    T2 += 1;
    TC1 = ((uint)T2 < AR2);
    if (!TC1) T2 = 0;
    if (AR1 != 0) goto loc_14B92;
    AR1 = word_9438;
    if (AR1 != 0) goto loc_14C5A;
    sub_12A5F();
    AR2 = 0x30;
    AR1 = word_323E;
    TC1 = ((uint)AR1 < AR2);
    if (TC1) goto loc_14C65;
    goto loc_14C72;
loc_14B92:
    SP[0x0] = T0;
    AR1 = word_944C;
    if (AR1 != 0) goto loc_14BAA;
    AC0 = T0;
    T0 = BFXTR(0x8000, AC0);
    T0 += SP[0x0];
    T0 = T0 >> 1;
    AC0 = T0;
    SP[0x0] = AC0;
loc_14BAA:
    sub_15091();
    if (T0 == 0) goto loc_14BB8;
    sub_14F21();
    sub_15A70();
loc_14BB8:
    AR1 = word_9438;
    if (AR1 != 0) goto loc_14C5A;
    AR1 = word_9440;
    if (AR1 == 0) goto loc_14C5A;
    AR1 = word_9444;
    if (AR1 == 0) goto loc_14C5A;
    AR1 = word_943E;
    if (AR1 != 0) goto loc_14C5A;
    AR1 = word_944C;
    if (AR1 != 0) goto loc_14C47;
    AR1 = word_3224;
    if (AR1 == 0) goto loc_14BF2;
    AR1 = word_943A;
    if (AR1 == 0) goto loc_14C5A;
loc_14BF2:
    AR2 = word_321A;
    AR3 = word_3218;
    TC1 = ((uint)AR3 == AR2);
    if (TC1) goto loc_14C5A;
    AR1 = word_322E;
loc_14C08:
    AR2 += 1;
    word_321A = AR2;
    if (AR1 != 0) goto loc_14C2B;
    word_322E = 6;
    sub_1215D();
    AR3 = word_3218;
    AR2 = word_321A;
    AR1 = word_322E;
loc_14C2B:
    AR1 -= 1;
    TC1 = ((uint)AR3 != AR2);
    if (TC1) goto loc_14C08;
    word_322E = AR1;
    AR1 = word_323E;
    TC1 = ((uint)AR1 < AR7);
    if (TC1) goto loc_14C65;
    goto loc_14C72;
loc_14C47:
    T0 = SP[0x0];
    sub_12A5F();
    AR1 = word_323E;
    TC1 = ((uint)AR1 < AR6);
    if (TC1) goto loc_14C65;
    goto loc_14C72;
loc_14C5A:
    AR1 = word_323E;
    TC1 = ((uint)AR1 >= T3);
    if (TC1) goto loc_14C72;
loc_14C65:
    AR1 = word_3210;
    TC1 = ((uint)AR1 != T2);
    if (TC1) goto loc_14B4D;
loc_14C72:
    word_3212 = T2;
    AR1 = word_9438;
    if (AR1 == 0) goto loc_14CDC;
    T2 = word_3216;
    word_323E = 0;
    AR1 = word_3214;
    TC1 = ((uint)AR1 == T2);
    if (TC1) goto loc_14CD7;
    XAR5 = &word_200;
    T3 = 0x30;
    AR6 = 0x400;
loc_14CA4:
    AC1 = T2 & 0xffff;
    AC0 = XAR5;
    AC0 += AC1;
    XAR3 = AC0;
    T0 = *(AR3 + 0x800);
    T2 += 1;
    TC1 = ((uint)T2 < AR6);
    if (!TC1) T2 = 0;
    sub_12A5F();
    AR1 = word_323E;
    TC1 = ((uint)AR1 >= T3);
    if (TC1) goto loc_14CD7;
    AR1 = word_3214;
    TC1 = ((uint)AR1 != T2);
    if (TC1) goto loc_14CA4;
loc_14CD7:
    word_3216 = T2;
loc_14CDC:
    SP += 2;
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T3 = POP();
    T2 = POP();
    return;
}

/* @@ 0x00014CEA sub_14CEA | 14B | lifted | callers(1): sub_157E1 */
void sub_14CEA(void)
{
    SP += -1;
    word_3234 = T0;
    sub_1463B();
    SP += 1;
    return;
}

/* @@ 0x00014CF8 sub_14CF8 | 352B | lifted | callers(1): sub_16355 */
void sub_14CF8(void)
{
    PUSH(T2);
    PUSH(T3);
    PUSH(XAR5);
    SP += -6;
    AR1 = word_3220;
    AR2 = word_3222;
    T3 = 0;
    T2 = 0;
    TC1 = ((uint)AR2 < AR1);
    if (TC1) goto loc_14D41;
    TC1 = ((uint)AR1 < AR2);
    if (TC1) goto loc_14D2D;
    AR1 = word_9448;
    AR1 = AR1 | word_943C;
    if (AR1 != 0) goto loc_14D5D;
    goto loc_14D6F;
loc_14D2D:
    AR2 = 0x7f4;
    || AR1 -= AR2;
    AR1 += 0x800;
    TC1 = ((uint)AR1 < AR2);
    if (TC1) goto loc_14D4F;
    goto loc_14E20;
loc_14D41:
    AR2 = 0x7f4;
    || AR1 -= AR2;
    TC1 = ((uint)AR1 >= AR2);
    if (TC1) goto loc_14E20;
loc_14D4F:
    AR1 = word_9448;
    AR1 = AR1 | word_943C;
    if (AR1 == 0) goto loc_14D6F;
loc_14D5D:
    sub_1457D();
    if (T0 == 0) goto loc_14D6F;
    sub_14515();
    sub_12B3D();
    T3 = T0;
    T2 = 1;
loc_14D6F:
    AR1 = word_9442;
    if (AR1 == 0) goto loc_14D7D;
    AR1 = word_9444;
    if (AR1 != 0) goto loc_14D83;
loc_14D7D:
    if (T2 != 0) goto loc_14D9B;
    goto loc_14E20;
loc_14D83:
    sub_124F9();
    if (T0 != 0) goto loc_14D91;
    if (T2 == 0) goto loc_14E20;
    goto loc_14D9B;
    || T3 = 0;
loc_14D91:
    sub_123F7();
    T3 = T0;
    sub_12482();
loc_14D9B:
    XAR0 = XSP;
    T0 = T3;
    sub_12D5C();
    T2 = 0x7d0;
    BRC0 = 5;
    T3 = 0x7d0;
    XAR3 = &word_200;
    T0 = 0x800;
    T1 = word_3220;
    XAR2 = XSP;
    || BLOCK_REPEAT(BRC + 1, loc_14E19)  /* loop through loc_14E19 */
    AC1 = T1 & 0xffff;
    AC0 = XAR3;
    AC0 += AC1;
    XAR4 = AC0;
    AR1 = *AR2;
    AR5 = word_3224;
    *(AR4 + 0x1000) = AR1;
    AR1 = T1 + 1;
    TC1 = ((uint)AR1 < T0);
    if (!TC1) AR1 = 0;
    T1 = AR1;
    AR4 = T1;
    if (AR5 != 0) goto loc_14E19;
    AR5 = word_3222;
    TC1 = ((uint)AR5 < AR4);
    if (TC1) goto loc_14E0B;
    TC1 = ((uint)AR4 >= AR5);
    if (TC1) goto loc_14E19;
    AR1 -= AR5;
    AR1 += 0x800;
    TC1 = ((uint)T3 < AR1);
    if (TC1) goto loc_14E13;
    goto loc_14E19;
loc_14E0B:
    AR1 -= AR5;
    TC1 = ((uint)T2 >= AR1);
    if (TC1) goto loc_14E19;
loc_14E13:
    word_3224 = 1;
loc_14E19:
    AR2++;
    word_3220 = AR4;
loc_14E20:
    AR1 = word_3224;
    if (AR1 != 0) goto loc_14E4E;
    AR1 = word_943A;
    if (AR1 != 0)  /* next instruction */
    word_943A = 0;
    AR1 = word_3226;
    if (AR1 == 0) goto loc_14E4E;
    word_3226 = 0;
    AR1 = word_9448;
    if (AR1 == 0) goto loc_14E4E;
    sub_1339B();
loc_14E4E:
    SP += 6;
    XAR5 = POP();
    T3 = POP();
    T2 = POP();
    return;
}

/* @@ 0x00014E58 sub_14E58 | 26B | lifted | callers(1): sub_12618 */
void sub_14E58(void)
{
    word_3224 = 0;
    word_3226 = 0;
    word_3220 = 0;
    word_3222 = 0;
    return;
}

/* @@ 0x00014E72 sub_14E72 | 8B | lifted | callers(1): sub_133B3 */
void sub_14E72(void)
{
    word_3226 = 0;
    return;
}

/* @@ 0x00014E7A sub_14E7A | 13B | lifted | callers(1): sub_1469B */
void sub_14E7A(void)
{
    XAR3 = &word_8FC0;
    REPEAT(0x22 + 1)  /* next instruction */
    *AR3++ = 0;
    return;
}

/* @@ 0x00014E87 sub_14E87 | 95B | lifted | callers(1): sub_1486F */
void sub_14E87(void)
{
    SP += -0xb;
    XAR2 = AR0;
    XAR3 = XSP;
    REPEAT(9 + 1)  /* next instruction */
    *AR3++ = 0;
    if (T0 != 0) goto loc_14EA7;
    AR1 = word_92E4;
    AR3 = -AR1;
    AR1 = word_92F2;
    if (AR1 == 0) goto loc_14EC6;
    goto loc_14EC8;
loc_14EA7:
    AR1 = 1;
    TC1 = ((uint)T0 == AR1);
    if (TC1) goto loc_14EBA;
    AR3 = 0;
    AR1 = word_92F2;
    if (AR1 == 0) goto loc_14EC6;
    goto loc_14EC8;
loc_14EBA:
    AR3 = word_92E4;
    AR1 = word_92F2;
    if (AR1 != 0) goto loc_14EC8;
loc_14EC6:
    AR3 = -AR3;
loc_14EC8:
    SP[0x9] = AR3;
    XAR0 = XSP;
    XAR1 = &word_A408;
    T1 = 0x20;
    T0 = 0xa;
    XAR3 = &word_8FC2;
    sub_A654();
    SP += 0xb;
    return;
}

/* @@ 0x00014EE6 sub_14EE6 | 52B | lifted | callers(1): sub_1638A */
void sub_14EE6(void)
{
    word_92E4 = 0x6000;
    word_92E6 = 0;
    word_92E8 = 0x2af8;
    word_92EA = 0xa;
    word_92EC = 0x50;
    word_92EE = 0x50;
    word_92F0 = 0;
    word_92F2 = 1;
    return;
}

/* @@ 0x00014F1A sub_14F1A | 7B | lifted | callers(1): sub_14AC5 */
void sub_14F1A(void)
{
    T0 = word_92E6;
    return;
}

/* @@ 0x00014F21 sub_14F21 | 7B | lifted | callers(1): sub_14B17 */
void sub_14F21(void)
{
    T0 = word_8FDA;
    return;
}

/* @@ 0x00014F28 sub_14F28 | 50B | lifted | callers(1): sub_14AE7 */
void sub_14F28(void)
{
    XAR3 = &word_8FC0;
    REPEAT(0x191 + 1)  /* next instruction */
    *AR3++ = 0;
    XAR3 = &word_8F66;
    REPEAT(0x2c + 1)  /* next instruction */
    *AR3++ = 0;
    word_92D8 = 0x800;
    word_92DC = 0x800;
    word_8FCE = 3;
    word_92E2 = T0;
    return;
}

/* @@ 0x00014F5A sub_14F5A | 172B | lifted | callers(1): sub_15091 */
void sub_14F5A(void)
{
    SP += -3;
    T1 = word_92D6;
    AC0 = (0 << 16);
    AC1 = T1 & 0xffff;
    AC0 = AC0 | 0x47ee;
    AC0 += AC1;
    XAR2 = AC0;
    XAR3 = &word_A4A6;
    AC0 = *AR2;
    AC0 = AC0 >> 10;
    AC2 = T1 & 0xffff;
    || AR4 = AC0;
    AR1 = AR4 - *AR3;
    BRC0 = 0x12;
    BLOCK_REPEAT(BRC + 1, loc_14F9E)  /* loop through loc_14F9E */
    || AC1 = 0;
    AC0 = *AR2;
    AC0 = AC0 >> 10;
    T1 = AC0 - *AR3++;
    HI(AC0) = T1;
    T1 = HI(AC0);
    T1 -= AR1;
    HI(AC0) = T1;
    AC1 += abs(AC0);
loc_14F9E:
    AR2 += 0xa;
    SP[0x0] = AC1;
    AR1 = AR4 - word_A480;
    AR3 = 0x270f;
    AR2 = word_92EE;
    TC1 = ((uint)AR2 < AR3);
    if (!TC1) SP[0x1] = 0x270f;
    if (!TC1) XAR3 = XSP;
    if (!TC1) goto loc_14FF9;
    AC0 = (0 << 16);
    AC1 = AC2 + 0xe;
    AC0 = AC0 | 0x47e0;
    AC0 += AC1;
    XAR2 = AC0;
    XAR3 = &word_A480;
    BRC0 = 0x12;
    BLOCK_REPEAT(BRC + 1, loc_14FF2)  /* loop through loc_14FF2 */
    || AC1 = 0;
    AC0 = *AR2;
    AC0 = AC0 >> 10;
    AR4 = AC0 - *AR3++;
    HI(AC0) = AR4;
    AR4 = HI(AC0);
    AR4 -= AR1;
    HI(AC0) = AR4;
    AC1 += abs(AC0);
loc_14FF2:
    AR2 += 0xa;
    SP[0x1] = AC1;
    XAR3 = XSP;
loc_14FF9:
    AC0 = XAR0;
    if (AC0 == 0) goto loc_15002;
    REPEAT(1 + 1)  /* next instruction */
    *AR0++ = *AR3++;
loc_15002:
    SP += 3;
    return;
}

/* @@ 0x00015006 sub_15006 | 139B | lifted | callers(1): sub_15091 */
void sub_15006(void)
{
    AR1 = word_8FD2;
    if (AR1 == 0) goto loc_15014;
    AR1 -= 1;
    word_8FD2 = AR1;
loc_15014:
    AC0 = word_8FD4;
    AC1 = word_8FD8;
    AR4 = word_8FCC;
    AR3 = BFXTR(0x8000, AC0);
    AR2 = BFXTR(0x8000, AC1);
    AR1 = AR4;
    AR3 += AC0;
    AR2 += AC1;
    AR3 = AR3 >> 1;
    AR2 = AR2 >> 1;
    AR1 -= AR3;
    AR1 -= AR2;
    AC0 = AR1;
    AC0 = AC0 >> 9;
    AR2 = BFXTR(0xffc0, AC0);
    AR2 += AR1;
    AC0 = AR2;
    AC0 = AC0 >> 10;
    AR2 = AC0;
    if (AR2 != 0) goto loc_15084;
    if (AR1 > 0) goto loc_1506D;
    if (AR1 >= 0) goto locret_1508F;
    AR1 = AR4 + 1;
    word_8FCC = AR1;
    AR1 = word_8FD2;
    if (AR1 != 0)  /* next instruction */
    word_8FCC += 2;
    goto locret_1508F;
loc_1506D:
    word_8FCC += -1;
    AR1 = word_8FD2;
    if (AR1 != 0)  /* next instruction */
    word_8FCC += -2;
    goto locret_1508F;
loc_15084:
    AR1 = word_8FCC - AR2;
    word_8FCC = AR1;
locret_1508F:
    return;
}

/* @@ 0x00015091 sub_15091 | 1565B | lifted | callers(1): sub_14B17 */
void sub_15091(void)
{
    PUSH(T2);
    PUSH(XAR5);
    SP += -5;
    SP[0x0] = T0;
    AR1 = word_92F0;
    if (AR1 != 0) goto loc_150A6;
    AR1 = SP[0x0];
    AR1 = -AR1;
    SP[0x0] = AR1;
loc_150A6:
    XAR2 = XSP;
    XAR0 = XSP;
    XAR3 = &word_8F66;
    XAR1 = &word_A2D2;
    T1 = 0x2b;
    AR2++;
    || T0 = 1;
    sub_A6DF();
    AR1 = word_8FD4;
    word_8FD6 = AR1;
    AR1 = SP[0x1];
    word_8FD4 = AR1;
    AR2 = 0xbe;
    AR1 = word_92D4;
    TC1 = ((uint)AR1 < AR2);
    if (!TC1) AR1 = 0;
    XAR3 = &word_8FC0;
    AC0 = AR1 & 0xffff;
    AC1 = XAR3;
    AC0 += AC1;
    XAR2 = AC0;
    AR4 = SP[0x1];
    *(AR2 + 0xe) = AR4;
    *(AR2 + 0xcc) = AR4;
    XAR5 = AR3;
    AC1 = AR1 & 0xffff;
    AC0 = XAR5;
    AC0 += AC1;
    XAR3 = AC0;
    AR2 = *(AR3 + 0xc2);
    word_8FD8 = AR2;
    AR3 = 0xbe;
    AR2 = AR1 + 0xa;
    TC1 = ((uint)AR2 < AR3);
    if (TC1) goto loc_15130;
    AC0 = AR2 & 0xffff;
    XAR3 = AC0;
    AR3 += -0xbe;
    AC0 = XAR3;
    AR2 = AC0;
loc_15130:
    word_92D6 = AR2;
    AR1 += 1;
    AR2 = 0xbe;
    TC1 = ((uint)AR1 < AR2);
    if (!TC1) AR1 = 0;
    word_92D4 = AR1;
    T2 = 0;
    AR2 = word_8FCA;
    AR1 = 1;
    TC1 = ((uint)AR2 == AR1);
    if (TC1) goto loc_1531D;
    AR3 = 2;
    AR1 = word_92E2;
    TC1 = ((uint)AR1 == AR3);
    if (TC1) goto loc_1531D;
    if (AR2 != 0) goto loc_155AF;
    if (AR1 != 0) goto loc_155AF;
    AR1 = word_92D8;
    word_92DA = AR1;
    AR1 = word_92DC;
    word_92DE = AR1;
    XAR0 = XSP;
    AR0 += 2;
    sub_14F5A();
    AR1 = SP[0x2];
    word_92D8 = AR1;
    AR1 = word_92EC;
    AR2 = word_92D8;
    TC1 = ((uint)AR1 < AR2);
    if (!TC1)  /* next instruction */
    word_92E0 |= 0x10;
    AR1 = word_92E0;
    TC1 = (AR1 >> SP[4]) & 1;
    if (!TC1) goto loc_15249;
    AR2 = word_92DA;
    AR3 = word_92D8;
    TC1 = ((uint)AR2 >= AR3);
    if (TC1) goto loc_15249;
    AR2 = word_92D6;
    AR2 -= 1;
    AC0 = XAR5;
    AC1 = AR2 & 0xffff;
    AC0 += AC1;
    XAR3 = AC0;
    AR2 = *(AR3 + 0x90);
    AR2 += *(AR3 + 0x9a);
    AR2 += *(AR3 + 0x2c);
    AR2 += *(AR3 + 0x22);
    AC0 = AR2;
    AC0 = AC0 >> 3;
    AR3 = BFXTR(0xf000, AC0);
    AR3 += AR2;
    AC0 = AR3;
    AC0 = AC0 >> 4;
    AR1 = AR1 | 0x20;
    word_92E0 = AR1;
    word_8FC8 = 1;
    word_8FCE = 3;
    word_8FD0 = 0;
    word_8FC0 = 0x270f;
    word_8FC2 = 0;
    word_8FC4 = 0x270f;
    word_8FC6 = 0;
    word_8FCC = AC0;
    word_8FD2 = 0xa;
    word_92D8 = 0x400;
    word_8FCA = 1;
loc_15249:
    AR1 = SP[0x3];
    word_92DC = AR1;
    AR2 = word_92DC;
    AR1 = word_92EE;
    TC1 = ((uint)AR1 < AR2);
    if (!TC1)  /* next instruction */
    word_92E0 |= 0x40;
    TC1 = (word_92E0 >> 6) & 1;
    if (!TC1) goto loc_155AF;
    AR1 = word_92DE;
    AR2 = word_92DC;
    TC1 = ((uint)AR1 >= AR2);
    if (TC1) goto loc_155AF;
    AR1 = word_9454;
    if (AR1 == 0)  /* next instruction */
    word_92E0 = 0;
    if (AR1 == 0) goto loc_155AF;
    AR1 = word_92D6;
    AR1 -= 1;
    AC0 = XAR5;
    AC1 = AR1 & 0xffff;
    AC0 += AC1;
    XAR3 = AC0;
    AR1 = *(AR3 + 0x9a);
    AR1 += *(AR3 + 0xa4);
    AR1 += *(AR3 + 0x5e);
    AR1 += *(AR3 + 0x54);
    AC0 = AR1;
    AC0 = AC0 >> 3;
    AR2 = BFXTR(0xf000, AC0);
    AR2 += AR1;
    AC0 = AR2;
    AC0 = AC0 >> 4;
    word_92E0 |= 0x80;
    word_8FC8 = 1;
    word_8FCE = 3;
    word_8FD0 = 0;
    word_8FC0 = 0x270f;
    word_8FC2 = 0;
    word_8FC4 = 0x270f;
    word_8FC6 = 0;
    word_8FCC = AC0;
    word_8FD2 = 0xa;
    word_92D8 = 0x400;
    word_92DC = 0x400;
    word_8FCA = 1;
    goto loc_155AF;
loc_1531D:
    AR1 = word_8FD6;
    AR2 = word_8FD4;
    TC1 = (AR1 >= AR2);
    if (TC1) goto loc_153CA;
    AR1 = word_8FC2;
    if (AR1 == 0) goto loc_153C2;
    AR2 = 0xb;
    AR1 = word_8FC0;
    TC1 = ((uint)AR1 == AR2);
    if (TC1) goto loc_1534E;
    AR2 = 0xc;
    TC1 = ((uint)AR1 != AR2);
    if (TC1) goto loc_153B3;
loc_1534E:
    AR2 = 2;
    AR1 = word_8FC8;
    TC1 = (AR2 < AR1);
    if (TC1) goto loc_15372;
    TC1 = (AR1 == AR2);
    if (TC1) goto loc_1539B;
    if (AR1 == 0) goto loc_153AC;
    AR2 = 1;
    TC1 = ((uint)AR1 == AR2);
    if (TC1) goto loc_153A4;
    goto loc_153B3;
loc_15372:
    AR3 = 3;
    AR2 = AR1 - 3;
    TC1 = ((uint)AR3 >= AR2);
    if (TC1) goto loc_15392;
    AR2 = 2;
    AR1 -= 7;
    TC1 = ((uint)AR2 >= AR1);
    if (TC1)  /* next instruction */
    word_8FD0 += 2;
    goto loc_153B3;
loc_15392:
    word_8FD0 += -2;
    goto loc_153B3;
loc_1539B:
    word_8FD0 += -1;
    goto loc_153B3;
loc_153A4:
    word_8FD0 = 0;
    goto loc_153B3;
loc_153AC:
    word_8FD0 += 1;
loc_153B3:
    word_8FC2 = 0;
    word_8FC0 = 0x270f;
    goto loc_153D0;
loc_153C2:
    word_8FC0 = 0;
    goto loc_153D0;
loc_153CA:
    word_8FC2 = 1;
loc_153D0:
    AR2 = 0x270f;
    AR1 = word_8FC0;
    TC1 = ((uint)AR1 == AR2);
    if (TC1) goto loc_1541A;
    AR1 += 1;
    word_8FC0 = AR1;
    TC1 = (word_8FC0 == 6);
    if (!TC1) goto loc_1541A;
    AC0 = word_92E8;
    AR2 = word_8FD4;
    AR1 = BFXTR(0x8000, AC0);
    AR2 = abs(AR2);
    AR1 += AC0;
    AR1 = AR1 >> 1;
    TC1 = (AR1 >= AR2);
    if (!TC1)  /* next instruction */
    word_8FC2 = 0;
    if (!TC1)  /* next instruction */
    word_8FC0 = 0x270f;
loc_1541A:
    AR1 = word_8FD6;
    AR2 = word_8FD4;
    TC1 = (AR2 >= AR1);
    if (TC1) goto loc_154C7;
    AR1 = word_8FC6;
    if (AR1 == 0) goto loc_154BF;
    AR2 = 0xb;
    AR1 = word_8FC4;
    TC1 = ((uint)AR1 == AR2);
    if (TC1) goto loc_1544B;
    AR2 = 0xc;
    TC1 = ((uint)AR1 != AR2);
    if (TC1) goto loc_154B0;
loc_1544B:
    AR2 = 2;
    AR1 = word_8FC8;
    TC1 = (AR2 < AR1);
    if (TC1) goto loc_1546F;
    TC1 = (AR1 == AR2);
    if (TC1) goto loc_15498;
    if (AR1 == 0) goto loc_154A9;
    AR2 = 1;
    TC1 = ((uint)AR1 == AR2);
    if (TC1) goto loc_154A1;
    goto loc_154B0;
loc_1546F:
    AR3 = 3;
    AR2 = AR1 - 3;
    TC1 = ((uint)AR3 >= AR2);
    if (TC1) goto loc_1548F;
    AR2 = 2;
    AR1 -= 7;
    TC1 = ((uint)AR2 >= AR1);
    if (TC1)  /* next instruction */
    word_8FD0 += 2;
    goto loc_154B0;
loc_1548F:
    word_8FD0 += -2;
    goto loc_154B0;
loc_15498:
    word_8FD0 += -1;
    goto loc_154B0;
loc_154A1:
    word_8FD0 = 0;
    goto loc_154B0;
loc_154A9:
    word_8FD0 += 1;
loc_154B0:
    word_8FC6 = 0;
    word_8FC4 = 0x270f;
    goto loc_154CD;
loc_154BF:
    word_8FC4 = 0;
    goto loc_154CD;
loc_154C7:
    word_8FC6 = 1;
loc_154CD:
    AR2 = 0x270f;
    AR1 = word_8FC4;
    TC1 = ((uint)AR1 == AR2);
    if (TC1) goto loc_15517;
    AR1 += 1;
    word_8FC4 = AR1;
    TC1 = (word_8FC4 == 6);
    if (!TC1) goto loc_15517;
    AC0 = word_92E8;
    AR2 = word_8FD4;
    AR1 = BFXTR(0x8000, AC0);
    AR2 = abs(AR2);
    AR1 += AC0;
    AR1 = AR1 >> 1;
    TC1 = (AR1 >= AR2);
    if (!TC1)  /* next instruction */
    word_8FC6 = 0;
    if (!TC1)  /* next instruction */
    word_8FC4 = 0x270f;
loc_15517:
    AR1 = word_8FC8;
    if (AR1 == 0) goto loc_1556C;
    AR2 = 1;
    TC1 = ((uint)AR1 == AR2);
    if (TC1) goto loc_15533;
    AR2 = 3;
    TC1 = ((uint)AR1 == AR2);
    if (TC1) goto loc_1559F;
    goto loc_155AF;
loc_15533:
    AR2 = word_92EA;
    AR1 = word_8FD0;
    AR3 = -AR2;
    TC1 = (AR3 >= AR1);
    if (TC1) goto loc_1555D;
    TC1 = (AR1 < AR2);
    if (!TC1)  /* next instruction */
    word_8FCE = 4;
    if (!TC1)  /* next instruction */
    word_8FD0 = 0;
    goto loc_155AF;
loc_1555D:
    word_8FCE = 2;
    word_8FD0 = 0;
    goto loc_155AF;
loc_1556C:
    AR1 = word_8FCC;
    AR2 = word_8FD4;
    TC1 = (AR1 < AR2);
    if (TC1) goto loc_1558E;
    AR2 = word_8FD8;
    TC1 = (AR1 >= AR2);
    if (TC1) goto loc_155AF;
    sub_15006();
    goto loc_155AF;
loc_1558E:
    AR2 = word_8FD8;
    TC1 = (AR2 >= AR1);
    if (TC1) goto loc_155AF;
    sub_15006();
    goto loc_155AF;
loc_1559F:
    AR1 = word_8FCE;
    word_8FC8 = AR1;
    word_8FCE = 3;
loc_155AF:
    AR0 = word_8FC8;
    if (AR0 != 0) goto loc_1567D;
    AR1 = word_8FD4;
    AR2 = AR1 - word_8FCC;
    AR3 = AR2;
    AR4 = word_8FD8;
    TC1 = (AR1 < AR4);
    AC0 = word_92E8;
    if (TC1) goto loc_155ED;
    TC1 = (AR4 >= AR1);
    if (TC1) goto loc_155F1;
    AR3 += 0x5dc;
    AR1 = -0x5dc;
    TC1 = (AR2 < AR1);
    if (TC1) goto loc_155F3;
    goto loc_155F7;
loc_155ED:
    AR3 -= 0x5dc;
loc_155F1:
    if (AR3 >= 0) goto loc_155F7;
loc_155F3:
    goto loc_155F9;
    || AR1 = 0;
loc_155F7:
    AR1 = 1;
loc_155F9:
    word_8FDA = AR1;
    AR2 = AC0;
    AR1 = BFXTR(0x8000, AC0);
    AR1 += AR2;
    AR1 = AR1 >> 1;
    T0 = AR1;
    AR1 = -T0;
    TC1 = (AR1 >= AR3);
    if (TC1) goto loc_15641;
    TC1 = (AR3 >= T0);
    if (TC1) goto loc_1563D;
    AR1 = AC0;
    HI(AC0) = AR1;
    AC1 = AR1;
    AC0 = -0x7777 * AC0;
    AC0 = AC0 >> 16;
    AC0 += AC1;
    AC0 = AC0 >> 3;
    AC1 = AC1 >> 31;
    AC0 -= AC1;
    || T0 += AR3;
    T1 = AC0;
    sub_199E0();
    goto loc_15643;
    || AC0 = T0;
loc_1563D:
    AC0 = 0xf;
    goto loc_15643;
loc_15641:
    AC0 = 0;
loc_15643:
    AC1 = word_8FDA;
    AC1 |= (AC0 << 8);
    word_8FDA = AC1;
    AR1 = word_92E0;
    AR1 = AR1 & 0x20;
    AR1 = AR1 | word_8FDA;
    word_8FDA = AR1;
    AR0 = word_8FC8;
    AR1 = word_92E0;
    AR1 = AR1 & 0x80;
    AR1 = AR1 | word_8FDA;
    word_8FDA = AR1;
    T2 = 1;
loc_1567D:
    AR1 = word_8FDA;
    T1 = 0;
    T0 = 0;
    sub_167A6();
    word_8FC8 += 1;
    AR2 = 0xa;
    AR1 = word_8FC8;
    TC1 = ((uint)AR1 < AR2);
    if (!TC1)  /* next instruction */
    word_8FC8 = 0;
    T0 = T2;
    SP += 5;
    XAR5 = POP();
    T2 = POP();
    return;
}

/* @@ 0x000156AE sub_156AE | 23B | lifted | callers(1): sub_133B3 */
void sub_156AE(void)
{
    BRC0 = 7;
    XAR3 = &word_92E4;
    BLOCK_REPEAT(BRC + 1, loc_156C1)  /* loop through loc_156C1 */
    AC0 = *AR0++;
    AC0 = (ulong)AC0 << 8;
    AC0 = AC0 | *AR0++;
loc_156C1:
    *AR3++ = AC0;
    return;
}

