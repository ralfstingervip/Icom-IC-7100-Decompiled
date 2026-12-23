/* @@ 0x0000A654 sub_A654 | 139B | lifted | callers(4): sub_12737, sub_12A38, sub_12D5C, sub_14E87 */
void sub_A654(void)
{
    ST0_55 &= 0x1ff;
    ST1_55 |= 0x4140;
    ST1_55 &= 0xf9df;
    ST2_55 &= 0x7a00;
    ST3_55 &= 0xffdd;
    XCDP = XAR1;
    CDP = 0;
    BSAC = AR1;
    BKC = T1;
    XAR4 = XAR3;
    XAR1 = XAR4;
    AR1 = *AR4;
    AR3 = *AR4++;
    BSA01 = AR4;
    BSA23 = AR4;
    ST2_55 |= 0x10a;
    BK03 = T1;
    BK03 += 1;
    AR3--;
    || T0 = T0 >> 1;
    T0 -= 1;
    BRC0 = T0;
    T0 = T1 - 3;
    CSR = T0;
    T1 += 1;
    *AR1 = *AR0++;
    *AR3 = *AR0++;
    || BLOCK_REPEAT(BRC + 1, loc_A6C5)  /* loop through loc_A6C5 */
    AC1 = *AR3++ * *CDP;  /* hidden in IDA */
    || AC0 = *AR1++ * *CDP++;
    || REPEAT(CSR + 1)  /* next instruction */
    AC1 = AC1 + *AR3++ * *CDP;  /* hidden in IDA */
    || AC0 = AC0 + *AR1++ * *CDP++;
    AC1 = rnd(AC1 + *POSTADD(AR3, -T1) * *CDP);  /* hidden in IDA */
    || AC0 = rnd(AC0 + *POSTADD(AR1, -T1) * *CDP++);
    *AR1 = *AR0++;
    *AR3 = *AR0++;
loc_A6C5:
    dbl(*AR2++) = pair(HI(AC0));
    -AR4 = AR1;
    || T0 = 0;
    if (OVF(AC0)) T0 = 1;
    if (OVF(AC1)) T0 = 1;
    FRCT = 0;
    ST2_55 &= 0xfe00;
    ARMS = 1;
    || return;
}

/* @@ 0x0000A6DF sub_A6DF | 107B | lifted | callers(3): sub_12A5F, sub_12B3D, sub_15091 */
void sub_A6DF(void)
{
    ST0_55 &= 0x1ff;
    ST1_55 |= 0x4140;
    ST1_55 &= 0xf9df;
    ST2_55 &= 0x7a00;
    ST3_55 &= 0xffdd;
    BSA01 = AR1;
    AR1 = 0;
    BK03 = T1;
    XAR4 = XAR3;
    AR4 = *AR3++;
    BSA45 = AR3;
    BK47 = T1;
    BK47 += 1;
    ST2_55 |= 0x12;
    T0 -= 1;
    BRC0 = T0;
    T0 = T1 - 3;
    CSR = T0;
    || BLOCK_REPEAT(BRC + 1, loc_A735)  /* loop through loc_A735 */
    *AR4 = *AR0++;
    AC0 = *AR1++ * *AR4++;
    || REPEAT(CSR + 1)  /* next instruction */
    AC0 = AC0 + *AR1++ * *AR4++;
    AC0 = rnd(AC0 + *AR1++ * *POSTADD(AR4, -T1));
loc_A735:
    *AR2++ = HI(AC0);
    *(AR3 + 5) = AR4;
    || T0 = 0;
    if (OVF(AC0)) T0 = 1;
    FRCT = 0;
    ST2_55 &= 0xfe00;
    ARMS = 1;
    || return;
}

/* @@ 0x00010000 sub_10000 | 13B | lifted | callers(1): sub_13970 */
void sub_10000(void)
{
    XAR3 = &word_8E5A;
    REPEAT(5 + 1)  /* next instruction */
    *AR0++ = *AR3++;
    return;
}

/* @@ 0x0001000D sub_1000D | 57B | lifted | callers(1): sub_10046 */
void sub_1000D(void)
{
    AR1 = word_8E5C;
    AR2 = AR1 & 0xf;
    AR1 = 9;
    TC1 = ((uint)AR1 < AR2);
    if (TC1) goto loc_10039;
    AC0 = word_8E5C;
    AR1 = BFXTR(0xfff0, AC0);
    AR3 = 0x5a;
    || HI(AC0) = AR1;
    AC0 = 0xa * AC0;
    AR1 = AC0 & 0xff;
    TC1 = ((uint)AR3 >= AR1);
    if (TC1) goto loc_1003F;
loc_10039:
    T0 = 0xff;
    goto locret_10044;
loc_1003F:
    AR1 += AR2;
    T0 = AR1 & 0xff;
locret_10044:
    return;
}

/* @@ 0x00010046 sub_10046 | 166B | lifted | callers(1): sub_15A70 */
void sub_10046(void)
{
    PUSH(T2);
    T2 = 0xff;
    XAR1 = &word_8B5C;
    AR3 = 0xc2;
    AR2 = *(AR1 + 0x17f);
    TC1 = ((uint)AR2 == AR3);
    if (TC1) goto loc_100C7;
    AR4 = 0x51;
    AR3 = word_8E5A;
    TC1 = ((uint)AR3 < AR4);
    if (TC1) goto loc_100E0;
    AR3 = 0x55;
    TC1 = ((uint)AR3 < AR2);
    if (TC1) goto loc_100E0;
    AR3 = 8;
    AR2 = word_8F38;
    TC1 = ((uint)AR2 < AR3);
    if (!TC1)  /* next instruction */
    word_8F38 = 8;
    T0 = 1;
    if (TC1) T0 = 5;
    AC1 = uns(word_8F38);
    AC0 = AC1 | 0;
    AC0 += (AC1 << 2);
    AC1 = XAR1;
    AC1 += AC0;
    AR1 += 0x180;
    XAR0 = AC1;
    sub_19963();
    word_8F38 += 1;
    TC1 = (word_8F38 == 9);
    if (TC1)  /* next instruction */
    word_8F44 = 3;
    goto loc_100E0;
loc_100C7:
    XAR3 = &word_8B5C;
    AR1 = *(AR3 + 0x181);
    AR2 = *(AR3 + 0x180);
    TC1 = ((uint)AR2 != AR1);
    if (TC1) goto loc_100E0;
    sub_1000D();
    T2 = T0;
loc_100E0:
    word_8F4A = 0;
    T0 = T2;
    T2 = POP();
    return;
}

/* @@ 0x000100EC sub_100EC | 7B | lifted | callers(1): sub_15A70 */
void sub_100EC(void)
{
    T0 = word_8E5A;
    return;
}

/* @@ 0x000100F3 sub_100F3 | 19B | lifted | callers(1): sub_13A3D */
void sub_100F3(void)
{
    XAR3 = &word_8E50;
    REPEAT(0xb + 1)  /* next instruction */
    *AR0++ = *AR3++;
    word_8F4A = 2;
    return;
}

/* @@ 0x00010106 sub_10106 | 8B | lifted | callers(1): sub_157E1 */
void sub_10106(void)
{
    word_8F3A = 0;
    return;
}

/* @@ 0x0001010E sub_1010E | 37B | lifted | callers(2): sub_1017B, sub_10CDC */
void sub_1010E(void)
{
    AC0 = *AR0;
    TC1 = (AC0 >> SP[6]) & 1;
    AR1 = 0;
    if (TC1) AR1 = 1;
    AR2 = BFXTR(8, AC0);
    AR1 ^= AR2;
    AC0 = (ulong)AC0 << 1;
    || AR2 = AR1;
    AR2 += AC0;
    AC0 = AR2 & 0xff;
    *AR0 = AC0;
    AR2 = T0 & 1;
    AR1 ^= AR2;
    T0 = AR1;
    return;
}

/* @@ 0x00010133 sub_10133 | 72B | lifted | callers(1): sub_1017B */
void sub_10133(void)
{
    PUSH(XAR5);
    XAR5 = AR0;
    AC1 = 0x64;
    AC0 = uns(word_8B5A);
    sub_19811();
    AR1 = AC0;
    AC1 = (-0x3333 << 16);
    || HI(AC0) = AR1;
    AC2 = (ulong)AC1 << 0;
    AC1 = AC0 & (0xffff << 16);
    AC1 = AC2 * AC1;
    AC1 = (ulong)AC1 >> 19;
    AC0 = AC1 << 16;
    AC1 = AC0 >> 16;
    AC2 = (ulong)AC1 << 4;
    AC0 = 0xa * AC0;
    AC2 += AR1;
    AC2 -= AC0;
    AC0 = AC2 & 0xff;
    *AR5 = AC0;
    XAR0 = AR5;
    AR0++;
    XAR5 = POP();
    return;
}

/* @@ 0x0001017B sub_1017B | 2371B | lifted | callers(1): sub_157E1 */
void sub_1017B(void)
{
    PUSH(T2);
    PUSH(XAR5);
    SP += -1;
    XAR5 = AR0;
    AR2 = 0xd;
    AR3 = word_8F50;
    AR1 = AR3 - 2;
    TC1 = ((uint)AR2 >= AR1);
    if (!TC1) goto loc_101B3;
    AR1 = AR3 - 2;
    AC0 = (0 << 16);
    || AR1 = (ulong)AR1 << 1;
    AC0 = AC0 | 0x53c8;
    AC1 = AR1 & 0xffff;
    AC0 += AC1;
    XAR3 = AC0;
    AC0 = dbl(*AR3);
    goto (*AC0);
loc_101B3:
    word_8F52 = 0;
    XAR3 = &word_8F50;
    goto loc_10AAD;
    TC1 = (word_8F5A >> 0) & 1;
    if (!TC1) goto loc_10257;
    AC0 = (0 << 16);
    AC1 = uns(word_8E70);
    AC0 = AC0 | 0x459b;
    AC0 += AC1;
    XAR3 = AC0;
    AR1 = *AR3;
    word_8E6C = AR1;
    AC0 = AR1 & 0xffff;
    AR1 = word_8E6E;
    T1 = -AR1;
    XAR0 = &word_8F34;
    AC0 = AC0 << T1;
    T0 = AC0 & 1;
    sub_1010E();
    AR2 = 8;
    AR1 = word_8E6E;
    AR1 += 1;
    TC1 = ((uint)AR1 != AR2);
    if (TC1) goto loc_10250;
    word_8E6E = 0;
    AR1 = word_8E70;
    AR1 += 1;
    word_8E70 = AR1;
    AR2 = 0xc;
    TC1 = ((uint)AR1 != AR2);
    if (TC1) goto loc_1025F;
    word_8E70 = 0;
    AR1 = word_8F3A;
    if (AR1 != 0) goto loc_10248;
    TC1 = (word_8F5A >> 0) & 1;
    if (!TC1)  /* next instruction */
    word_8F50 = 0xc;
    if (!TC1) goto loc_1025F;
loc_10248:
    word_8F5A = 2;
    goto loc_1025F;
loc_10250:
    word_8E6E = AR1;
    goto loc_1025F;
loc_10257:
    word_8F54 = 1;
    T0 = 0;
loc_1025F:
    word_8F52 = T0;
    XAR3 = &word_8F50;
    goto loc_10AAD;
    AR1 = word_8E6E;
    AR1 += 1;
    word_8E6E = AR1;
    AR2 = 2;
    TC1 = ((uint)AR1 != AR2);
    if (!TC1)  /* next instruction */
    word_8F56 = 1;
    if (!TC1)  /* next instruction */
    word_8F50 = 0;
    word_8F52 = 0xf;
    XAR3 = &word_8F50;
    goto loc_10AAD;
    AR1 = word_8E6E;
    T1 = AR1 - 0xf;
    AC0 = 0x135e;
    AC0 = AC0 << T1;
    AR3 = AC0 & 1;
    AR2 = 0xf;
    AR1 += 1;
    TC1 = ((uint)AR2 < AR1);
    if (!TC1)  /* next instruction */
    word_8E6E = AR1;
    if (TC1)  /* next instruction */
    word_8E6E = 0;
    if (TC1)  /* next instruction */
    word_8F50 = 0xe;
    word_8F52 = AR3;
    XAR3 = &word_8F50;
    goto loc_10AAD;
    AR1 = word_8E6E;
    AR1 += 1;
    AR3 = AR1 & 1;
    AR2 = 0x20;
    TC1 = ((uint)AR1 == AR2);
    if (!TC1)  /* next instruction */
    word_8E6E = AR1;
    if (TC1)  /* next instruction */
    word_8E6E = 0;
    if (TC1)  /* next instruction */
    word_8F50 = 0xd;
    word_8F52 = AR3;
    XAR3 = &word_8F50;
    goto loc_10AAD;
    AR1 = word_8E6E;
    AC0 = (-0x554c << 16);
    T1 = AR1 - 0x1f;
    AC0 = AC0 | 0x6800;
    AC0 = (ulong)AC0 << T1;
    AR3 = AC0 & 1;
    AR2 = 0x18;
    AR1 += 1;
    TC1 = ((uint)AR1 == AR2);
    if (!TC1)  /* next instruction */
    word_8E6E = AR1;
    if (!TC1) goto loc_10356;
    word_8F38 = 0;
    word_8E6E = 0;
    word_8E70 = 0;
    word_8F50 = 6;
loc_10356:
    word_8F52 = AR3;
    XAR3 = &word_8F50;
    goto loc_10AAD;
    AC0 = word_8E6C;
    T0 = AC0 & 1;
    AR1 = BFXTR(0x1fe, AC0);
    word_8E6C = AR1;
    XAR0 = &word_8F34;
    sub_1010E();
    AR2 = 8;
    AR1 = word_8E6E;
    AR1 += 1;
    TC1 = ((uint)AR1 != AR2);
    if (TC1) goto loc_1041E;
    word_8E6E = 0;
    AR2 = word_8E74;
    AR1 = word_8E70;
    if (AR2 == 0) AR3 = AR1 + 3;
    AC0 = AR3 & 0xff;
    if (AR2 != 0)  /* next instruction */
    AR1 = word_8E70;
    if (AR2 != 0) AC0 = AR1 & 0xff;
    T1 = word_8F38;
    AC0 = AC0 + T1 * 5;
    AC0 = AC0 & 0xff;
    AR1 += 1;
    word_8E70 = AR1;
    AR3 = 3;
    TC1 = ((uint)AR1 != AR3);
    if (TC1) goto loc_103F0;
    if (AR2 == 0)  /* next instruction */
    word_8E78 = 0;
    AR1 = T1 + 1;
    if (AR2 == 0)  /* next instruction */
    word_8F38 = AR1;
    word_8E70 = 0;
    word_8F50 = 6;
    goto loc_10423;
loc_103F0:
    AR2 = 0x29;
    || AR1 = AC0;
    TC1 = ((uint)AR1 < AR2);
    if (!TC1)  /* next instruction */
    word_8E6C = 0x66;
    if (!TC1) goto loc_10423;
    AC1 = AC0 & 0xffff;
    AC0 = (0 << 16);
    AC0 = AC0 | 0x4572;
    AC0 += AC1;
    XAR3 = AC0;
    AR1 = *AR3;
    word_8E6C = AR1;
    goto loc_10423;
loc_1041E:
    word_8E6E = AR1;
loc_10423:
    word_8F52 = T0;
    XAR3 = &word_8F50;
    goto loc_10AAD;
    word_8E6C = 0x66;
    AR1 = word_8E6E;
    AC0 = 0x66;
    || T1 = -AR1;
    XAR0 = &word_8F34;
    AC0 = AC0 << T1;
    T0 = AC0 & 1;
    sub_1010E();
    AR2 = 8;
    AR1 = word_8E6E;
    AR1 += 1;
    TC1 = ((uint)AR1 != AR2);
    if (TC1) goto loc_10492;
    word_8E6E = 0;
    AR1 = word_8E70;
    AR1 += 1;
    word_8E70 = AR1;
    AR2 = 3;
    TC1 = ((uint)AR1 != AR2);
    if (!TC1)  /* next instruction */
    word_8E70 = 0;
    if (!TC1)  /* next instruction */
    word_8F50 = 6;
    if (TC1)  /* next instruction */
    word_8E6C = 0x66;
    goto loc_10497;
loc_10492:
    word_8E6E = AR1;
loc_10497:
    word_8F52 = T0;
    XAR3 = &word_8F50;
    goto loc_10AAD;
    XAR3 = &word_8AE4;
    AR1 = word_8E70;
    AC0 = XAR3;
    AC1 = AR1 & 0xffff;
    AC0 += AC1;
    XAR2 = AC0;
    AC1 = AR1 & 0xffff;
    AC0 = XAR3;
    AR4 = *(AR2 + 0x2e);
    AC0 += AC1;
    XAR2 = AC0;
    AR1 = *(AR2 + 0x2e);
    word_8E6C = AR1;
    AR1 = word_8E6E;
    XAR0 = &word_8F34;
    T1 = -AR1;
    AC0 = AR4 & 0xffff;
    AC0 = AC0 << T1;
    T0 = AC0 & 1;
    sub_1010E();
    AR2 = 8;
    AR1 = word_8E6E;
    AR1 += 1;
    TC1 = ((uint)AR1 != AR2);
    if (TC1) goto loc_10549;
    word_8E6E = 0;
    AC1 = uns(word_8E70);
    AC0 = XAR3;
    AC0 += AC1;
    XAR3 = AC0;
    *(AR3 + 0x2e) = 0x66;
    AR1 = word_8E70;
    AR1 += 1;
    word_8E70 = AR1;
    AR2 = 3;
    TC1 = ((uint)AR1 == AR2);
    if (TC1) goto loc_1052E;
    AR2 = 6;
    TC1 = ((uint)AR1 != AR2);
    if (TC1) goto loc_1054E;
loc_1052E:
    AR1 = word_8E74;
    if (AR1 == 0)  /* next instruction */
    word_8F5A = 0;
    word_8E70 = 0;
    word_8F50 = 6;
    goto loc_1054E;
loc_10549:
    word_8E6E = AR1;
loc_1054E:
    word_8F52 = T0;
    XAR3 = &word_8F50;
    goto loc_10AAD;
    AC0 = (0 << 16);
    AC1 = uns(word_8E70);
    AC0 = AC0 | 0x45a7;
    AC0 += AC1;
    XAR3 = AC0;
    AR1 = *AR3;
    word_8E6C = AR1;
    AC0 = AR1 & 0xffff;
    AR1 = word_8E6E;
    T1 = -AR1;
    XAR0 = &word_8F34;
    AC0 = AC0 << T1;
    T0 = AC0 & 1;
    sub_1010E();
    AR2 = 8;
    AR1 = word_8E6E;
    AR1 += 1;
    TC1 = ((uint)AR1 != AR2);
    if (TC1) goto loc_105CF;
    word_8E6E = 0;
    AR1 = word_8E70;
    AR1 += 1;
    word_8E70 = AR1;
    AR2 = 3;
    TC1 = ((uint)AR1 == AR2);
    if (TC1) goto loc_105C1;
    AR2 = 6;
    TC1 = ((uint)AR1 != AR2);
    if (TC1) goto loc_105D4;
loc_105C1:
    word_8E70 = 0;
    word_8F50 = 6;
    goto loc_105D4;
loc_105CF:
    word_8E6E = AR1;
loc_105D4:
    word_8F52 = T0;
    XAR3 = &word_8F50;
    goto loc_10AAD;
    TC1 = (word_8F58 == 1);
    if (!TC1) goto loc_1087D;
    XAR3 = &word_8AE4;
    AR4 = word_8E70;
    AC0 = XAR3;
    AC1 = AR4 & 0xffff;
    AC0 += AC1;
    XAR2 = AC0;
    AC1 = AR4 & 0xffff;
    AC0 = XAR3;
    T2 = *(AR2 + 0x29);
    AC0 += AC1;
    XAR2 = AC0;
    AR1 = *(AR2 + 0x29);
    word_8E6C = AR1;
    AR2 = 8;
    AR1 = word_8E6E;
    TC1 = ((uint)AR1 < AR2);
    if (TC1) goto loc_10635;
    T1 = 8;
    T1 -= AR1;
    AC0 = T2 & 0xffff;
    AC0 = AC0 << T1;
    T2 = AC0 & 1;
    goto loc_10644;
loc_10635:
    T1 = -8;
    T1 -= AR1;
    AC0 = T2 & 0xffff;
    AC0 = AC0 << T1;
    T2 = AC0 & 1;
loc_10644:
    AR2 = 0x10;
    AR1 += 1;
    TC1 = ((uint)AR1 == AR2);
    if (TC1) goto loc_1086D;
    AR2 = 8;
    TC1 = ((uint)AR1 != AR2);
    if (TC1) goto loc_10876;
    AR2 = 4;
    TC1 = ((uint)AR4 != AR2);
    if (TC1) goto loc_10866;
    word_8F58 = 0;
    word_8E6E = 0;
    word_8E70 = 0;
    AR1 = word_8E72;
    AR2 = AR1 + 1;
    word_8E72 = AR2;
    AR1 = word_8F3A;
    if (AR1 != 0) goto loc_106B5;
    AR1 = word_8F5A;
    if (AR1 != 0) goto loc_106B5;
    AR1 = word_8E74;
    if (AR1 == 0) goto loc_106AE;
    AR4 = 9;
    TC1 = ((uint)AR1 == AR4);
    if (TC1) goto loc_106AE;
    AR4 = 0xa;
    TC1 = ((uint)AR1 != AR4);
    if (TC1) goto loc_106B5;
loc_106AE:
    word_8E76 += -1;
loc_106B5:
    AR1 = word_8E76;
    if (AR1 == 0) goto loc_1085E;
    AR1 = 0x14;
    TC1 = ((uint)AR1 < AR2);
    if (TC1) goto loc_10850;
    word_8F34 = 0xff;
    AR4 = 8;
    AR1 = word_8E74;
    TC1 = (AR4 < AR1);
    if (TC1) goto loc_106F9;
    AR3 = 8;
    TC1 = (AR1 == AR3);
    if (TC1) goto loc_10827;
    if (AR1 == 0) goto loc_1074C;
    AR2 = 7;
    TC1 = ((uint)AR1 == AR2);
    if (TC1) goto loc_1083C;
    goto loc_10885;
loc_106F9:
    AR2 = 9;
    TC1 = ((uint)AR1 == AR2);
    if (TC1) goto loc_10818;
    AR2 = 0xa;
    TC1 = ((uint)AR1 == AR2);
    if (!TC1) goto loc_10885;
    AR2 = 8;
    AR1 = word_8F38;
    TC1 = ((uint)AR1 < AR2);
    if (!TC1)  /* next instruction */
    word_8E6C = 0x66;
    if (!TC1) goto loc_1073D;
    AC0 = word_8F38 * 5;
    AC0 += 2;
    AC1 = AC0 & 0xffff;
    AC0 = XAR3;
    AC0 += AC1;
    XAR3 = AC0;
    AR1 = *AR3;
    word_8E6C = AR1;
loc_1073D:
    word_8F50 = 0xa;
    word_8E74 = 0;
    goto loc_10885;
loc_1074C:
    AR1 = 1;
    TC1 = ((uint)AR2 != AR1);
    if (TC1) goto loc_10766;
    AR3 = 0x64;
    AR1 = word_8B5A;
    TC1 = ((uint)AR1 < AR3);
    if (TC1) goto loc_107F4;
loc_10766:
    AR1 = word_8E78;
    if (AR1 != 0) goto loc_10791;
    TC1 = (word_8F5A == 1);
    if (!TC1) goto loc_10791;
    AR1 = word_8F38;
    if (AR1 == 0)  /* next instruction */
    word_8F50 = 8;
    if (AR1 == 0)  /* next instruction */
    word_8E74 = 8;
    if (AR1 == 0) goto loc_10885;
loc_10791:
    AR1 = 4;
    TC1 = ((uint)AR1 >= AR2);
    if (TC1) goto loc_107DF;
    AR1 = word_8F38;
    if (AR1 == 0) goto loc_107D0;
    AR2 = 9;
    TC1 = ((uint)AR1 >= AR2);
    if (TC1) goto loc_107D0;
    AR2 = 8;
    TC1 = ((uint)AR1 < AR2);
    if (!TC1)  /* next instruction */
    word_8E6C = 0x51;
    if (TC1)  /* next instruction */
    word_8E6C = 0x55;
    word_8F50 = 0xa;
    word_8E74 = 0xa;
    goto loc_10885;
loc_107D0:
    word_8F50 = 9;
    word_8E74 = 9;
    goto loc_10885;
loc_107DF:
    word_8E6C = 0x55;
    word_8F50 = 0xa;
    word_8E74 = 0xa;
    goto loc_10885;
loc_107F4:
    XAR0 = &word_8AE4;
    *(AR0 + 0x35) = 0xc2;
    AR0 += 0x36;
    sub_10133();
    sub_10133();
    word_8F50 = 7;
    word_8E74 = 7;
    goto loc_10885;
loc_10818:
    word_8F50 = 9;
    word_8E74 = 0;
    goto loc_10885;
loc_10827:
    word_8E70 = 3;
    word_8F50 = 8;
    word_8E74 = 0;
    goto loc_10885;
loc_1083C:
    word_8E70 = 3;
    word_8F50 = 7;
    word_8E74 = 0;
    goto loc_10885;
loc_10850:
    word_8E72 = 0;
    word_8F50 = 0xb;
    goto loc_10885;
loc_1085E:
    word_8F50 = 0xc;
    goto loc_10885;
loc_10866:
    word_8E6E = AR1;
    goto loc_10885;
loc_1086D:
    AR4 += 1;
    word_8E70 = AR4;
    AR1 = 0;
loc_10876:
    word_8E6E = AR1;
    goto loc_10885;
loc_1087D:
    word_8F54 = 1;
    T2 = 0;
loc_10885:
    word_8F52 = T2;
    XAR3 = &word_8F50;
    goto loc_10AAD;
    XAR0 = &word_8E8A;
    AC0 = uns(word_8E70);
    AC1 = XAR0;
    AC2 = uns(word_8E6E);
    AC0 = (0 << 16);
    || AC1 += AC0;
    AC0 = AC0 | 0x52c1;
    AC0 += AC2;
    XAR3 = AC0;
    AR1 = *AR3;
    XAR3 = AC1;
    T0 = 0;
    AR1 = AR1 & *AR3;
    || AR0 += 0x54;
    if (AR1 != 0) T0 = 1;
    sub_1010E();
    AR1 = word_8E70;
    AR1 += 3;
    word_8E70 = AR1;
    AR2 = 0x52;
    TC1 = ((uint)AR1 == AR2);
    if (TC1) goto loc_1093B;
    AR2 = 0x53;
    TC1 = ((uint)AR1 != AR2);
    if (TC1) goto loc_10965;
    word_8E70 = 2;
    AR1 = word_8E6E;
    AR2 = 8;
    AR1 += 1;
    TC1 = ((uint)AR1 != AR2);
    if (TC1) goto loc_10934;
    word_8E6E = 0;
    word_8E70 = 0;
    AR1 = word_8F3C;
    if (AR1 == 0)  /* next instruction */
    word_8E72 = 0x14;
    if (AR1 == 0)  /* next instruction */
    word_8F50 = 6;
    if (AR1 != 0)  /* next instruction */
    word_8F34 = 0xff;
    if (AR1 != 0)  /* next instruction */
    word_8F50 = 0xf;
    goto loc_10965;
loc_10934:
    word_8E6E = AR1;
    goto loc_10965;
loc_1093B:
    word_8E70 = 1;
    AR1 = word_8E6E;
    AR2 = 8;
    AR1 += 1;
    TC1 = ((uint)AR1 == AR2);
    if (!TC1)  /* next instruction */
    word_8E6E = AR1;
    if (TC1)  /* next instruction */
    word_8E70 = 2;
    if (TC1)  /* next instruction */
    word_8E6E = 0;
loc_10965:
    word_8F52 = T0;
    XAR3 = &word_8F50;
    goto loc_10AAD;
    XAR0 = &word_8E8A;
    AC0 = uns(word_8E70);
    AC1 = XAR0;
    AC2 = uns(word_8E6E);
    AC0 = (0 << 16);
    || AC1 += AC0;
    AC0 = AC0 | 0x52c1;
    AC0 += AC2;
    XAR3 = AC0;
    AR1 = *AR3;
    XAR3 = AC1;
    T0 = 0;
    AR1 = AR1 & *AR3;
    || AR0 += 0x54;
    if (AR1 != 0) T0 = 1;
    sub_1010E();
    AR1 = word_8E70;
    AR1 += 3;
    word_8E70 = AR1;
    AR2 = 0x54;
    TC1 = ((uint)AR1 == AR2);
    if (TC1) goto loc_109F4;
    AR2 = 0x55;
    TC1 = ((uint)AR1 != AR2);
    if (TC1) goto loc_10A1E;
    word_8E70 = 1;
    AR1 = word_8E6E;
    AR1 += 1;
    word_8E6E = AR1;
    AR2 = 4;
    TC1 = ((uint)AR1 != AR2);
    if (!TC1)  /* next instruction */
    word_8E70 = 1;
    if (!TC1)  /* next instruction */
    word_8F50 = 5;
    goto loc_10A1E;
loc_109F4:
    word_8E70 = 0;
    AR1 = word_8E6E;
    AR2 = 8;
    AR1 += 1;
    TC1 = ((uint)AR1 == AR2);
    if (!TC1)  /* next instruction */
    word_8E6E = AR1;
    if (TC1)  /* next instruction */
    word_8E70 = 1;
    if (TC1)  /* next instruction */
    word_8E6E = 0;
loc_10A1E:
    word_8F52 = T0;
    XAR3 = &word_8F50;
    goto loc_10AAD;
    AR1 = word_8E6E;
    AC0 = 0;
    T1 = AR1 - 0xf;
    AC0 = AC0 | 0xeca0;
    AC0 = AC0 << T1;
    AR3 = AC0 & 1;
    AR2 = 0xf;
    AR1 += 1;
    TC1 = ((uint)AR1 == AR2);
    if (!TC1)  /* next instruction */
    word_8E6E = AR1;
    if (!TC1) goto loc_10A6B;
    word_8E6E = 0;
    word_8E70 = 0;
    word_8F32 = 0xff;
    word_8F50 = 4;
loc_10A6B:
    word_8F52 = AR3;
    XAR3 = &word_8F50;
    goto loc_10AAD;
    AR1 = word_8E6E;
    AR1 += 1;
    AR3 = AR1 & 1;
    AR2 = word_8F5C;
    TC1 = ((uint)AR1 == AR2);
    if (!TC1)  /* next instruction */
    word_8E6E = AR1;
    if (TC1)  /* next instruction */
    word_8E6E = 0;
    if (TC1)  /* next instruction */
    word_8F50 = 3;
    word_8F52 = AR3;
    XAR3 = &word_8F50;
loc_10AAD:
    AC0 = XAR5;
    if (AC0 == 0) goto loc_10AB6;
    REPEAT(5 + 1)  /* next instruction */
    *AR5++ = *AR3++;
loc_10AB6:
    SP += 1;
    XAR5 = POP();
    T2 = POP();
    return;
}

/* @@ 0x00010ABE sub_10ABE | 19B | lifted | callers(1): sub_157E1 */
void sub_10ABE(void)
{
    word_8F5A = 1;
    XAR3 = &word_8B40;
    REPEAT(5 + 1)  /* next instruction */
    *AR3++ = *AR0++;
    return;
}

/* @@ 0x00010AD1 sub_10AD1 | 189B | lifted | callers(1): sub_10B8E */
void sub_10AD1(void)
{
    PUSH(T2);
    PUSH(T3);
    PUSH(XAR5);
    PUSH(XAR6);
    PUSH(XAR7);
    XAR2 = &word_8AE4;
    XAR3 = &word_8E8A;
    T0 = 0;
    AR1 = 0;
    AR0 = 0;
    T2 = 0;
    T3 = 0;
    AR4 = 0;
    AR6 = 2;
    AR5 = 0x29;
    AR7 = 8;
loc_10AFB:
    if (AR4 == 0) goto loc_10B25;
    T1 = 4;
    TC1 = ((uint)AR4 < T1);
    if (TC1) goto loc_10B33;
    T1 = AR4;
    T1 += 0x7ffc;
    T1 = (ulong)T1 << 1;
    T1 = T1 & 0xff;
    goto loc_10B3B;
loc_10B14:
    *AR3++ = AR1;
    AR1 = 0;
    T1 = 8;
    TC1 = ((uint)AR4 != T1);
    if (TC1) goto loc_10AFB;
    T0 += 1;
    AR4 = 0;
loc_10B25:
    T1 = 0x29;
    TC1 = ((uint)T0 != T1);
    T3 = 0;
    if (TC1) T3 = *AR2++;
loc_10B33:
    AC0 = AR4;
    AC1 = (ulong)AC0 << 1;
    T1 = AC1 & 0xff;
loc_10B3B:
    AC0 = T3 & 1;
    T2 ^= AC0;
    AC2 = T2 & 0xff;
    T2 = T1 + 1;
    AC1 = (ulong)AC2 << T2;
    T2 = AC1 & 0xff;
    AC1 = AR0;
    AC1 ^= AC2;
    AC1 = (ulong)AC1 << T1;
    || T2 += AR1;
    AR1 = AC1 & 0xff;
    AR1 += T2;
    T2 = AR0;
    AR0 = AC0;
    T3 = (ulong)T3 >> 1;
    AR4 += 1;
    T1 = 4;
    TC1 = ((uint)AR4 == T1);
    if (TC1) goto loc_10B14;
    TC1 = ((uint)AR4 == AR7);
    if (TC1) goto loc_10B14;
    TC1 = ((uint)AR4 != AR6);
    if (TC1) goto loc_10AFB;
    TC1 = ((uint)T0 != AR5);
    if (TC1) goto loc_10AFB;
    *AR3 = AR1;
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T3 = POP();
    T2 = POP();
    return;
}

/* @@ 0x00010B8E sub_10B8E | 87B | lifted | callers(1): sub_157BB */
void sub_10B8E(void)
{
    SP += -1;
    word_8F3C = T0;
    AR1 = word_8F50;
    if (AR1 != 0) goto loc_10BE1;
    sub_10AD1();
    XAR3 = &word_8B40;
    REPEAT(5 + 1)  /* next instruction */
    *AR3++ = 0x66;
    word_8F5A = 0;
    word_8F54 = 0;
    word_8F56 = 0;
    word_8F58 = 0;
    word_8E76 = 3;
    word_8F3A = 1;
    word_8E6E = 0;
    word_8E74 = 0;
    word_8F50 = 2;
loc_10BE1:
    SP += 1;
    return;
}

/* @@ 0x00010BE5 sub_10BE5 | 25B | lifted | callers(1): sub_157E1 */
void sub_10BE5(void)
{
    word_8F5A = 3;
    word_8F54 = 0;
    XAR3 = &word_8B36;
    REPEAT(0xb + 1)  /* next instruction */
    *AR3++ = *AR0++;
    return;
}

/* @@ 0x00010BFE sub_10BFE | 31B | lifted | callers(1): sub_157E1 */
void sub_10BFE(void)
{
    XAR0 = &word_8B36;
    XAR1 = AR0;
    || REPEAT(4 + 1)  /* next instruction */
    *AR0++ = 0;
    word_8F58 = 1;
    word_8F54 = 0;
    XAR0 = AR1;
    return;
}

/* @@ 0x00010C1D sub_10C1D | 59B | lifted | callers(1): sub_15A00 */
void sub_10C1D(void)
{
    word_8F3E = 0;
    word_8F42 = 0;
    word_8F44 = 0;
    word_8F4A = 0;
    word_8F4C = 0;
    word_8F4E = 3;
    word_8F46 = 0;
    AC0 = XAR0;
    XAR3 = &word_8F3E;
    if (AC0 == 0) goto locret_10C56;
    REPEAT(8 + 1)  /* next instruction */
    *AR0++ = *AR3++;
locret_10C56:
    return;
}

/* @@ 0x00010C58 sub_10C58 | 18B | lifted | callers(1): sub_10CDC */
void sub_10C58(void)
{
    BRC0 = 0x1f;
    BLOCK_REPEAT(BRC + 1, loc_10C66)  /* loop through loc_10C66 */
    || T0 = 0;
    AR1 = AC0;
    AR1 = AR1 & 1;
    T0 += AR1;
loc_10C66:
    AC0 = (ulong)AC0 >> 1;
    return;
}

/* @@ 0x00010C6A sub_10C6A | 114B | lifted | callers(3): sub_10CDC, sub_11E14, sub_11E4A */
void sub_10C6A(void)
{
    word_8F44 = 0;
    word_8F42 = 0;
    word_8F4C = 0;
    word_8F46 = 0;
    word_8F4A = 0;
    word_8E84 = 0;
    word_8E88 = 0;
    word_8E82 = 0x60;
    word_8F38 = 0;
    word_8E7C = 0;
    word_8E7E = 0;
    word_8F32 = 0xff;
    word_8E80 = 0;
    word_8E7A = 0;
    word_8E4E = 0;
    TC1 = (word_8F40 == 2);
    if (TC1)  /* next instruction */
    word_8E86 = 0x30;
    word_8F3E = 0x13;
    return;
}

/* @@ 0x00010CDC sub_10CDC | 2245B | lifted | callers(1): sub_15A70 */
void sub_10CDC(void)
{
    PUSH(T2);
    PUSH(XAR5);
    SP += -1;
    XAR5 = AR0;
    T0 = T0 & 1;
    AC1 = dbl(dword_8E68);
    AC2 = T0 & 0xffff;
    AC1 = (ulong)AC1 << 1;
    AC2 += AC1;
    dbl(dword_8E68) = AC2;
    word_8F46 = 0;
    AR1 = 0x18;
    AR2 = word_8F3E;
    TC1 = (AR1 < AR2);
    if (TC1) goto loc_10D43;
    TC1 = (AR2 == AR1);
    if (TC1) goto loc_10E2F;
    AR1 = 0x15;
    TC1 = ((uint)AR2 == AR1);
    if (TC1) goto loc_1123D;
    AR1 = 0x16;
    TC1 = ((uint)AR2 == AR1);
    if (TC1) goto loc_1110E;
    AR1 = 0x17;
    TC1 = ((uint)AR2 == AR1);
    if (TC1) goto loc_10F8A;
    goto loc_11338;
loc_10D43:
    AR1 = 0x19;
    TC1 = ((uint)AR2 == AR1);
    if (TC1) goto loc_10DEA;
    AR1 = 0x1a;
    TC1 = ((uint)AR2 == AR1);
    if (!TC1) goto loc_11338;
    XAR0 = &word_8F34;
    sub_1010E();
    AC0 = T0;
    AC1 = word_8E7A;
    AR1 = BFXTR(0xfe, AC1);
    AC0 = (ulong)AC0 << 7;
    AC0 += AR1;
    AR1 = AC0 & 0xff;
    AR2 = word_8E7C;
    AR2 += 1;
    word_8E7C = AR2;
    AR3 = 8;
    TC1 = ((uint)AR2 != AR3);
    if (TC1) goto loc_10DDD;
    word_8E7C = 0;
    AR2 = word_8E7E;
    AC0 = (0 << 16);
    AC1 = AR2 & 0xffff;
    AC0 = AC0 | 0x4728;
    AC0 += AC1;
    XAR3 = AC0;
    *AR3 = AR1;
    AR1 = AR2 + 1;
    word_8E7E = AR1;
    word_8E7A = 0;
    AR2 = 0xc;
    TC1 = ((uint)AR1 == AR2);
    AR2 = word_8F3E;
    if (TC1)  /* next instruction */
    word_8F4A = 3;
    if (TC1)  /* next instruction */
    word_8E7E = 0;
    if (TC1)  /* next instruction */
    AR2 = word_8F3E;
    goto loc_11338;
loc_10DDD:
    AR2 = word_8F3E;
    word_8E7A = AR1;
    goto loc_11338;
loc_10DEA:
    word_8E82 += 1;
    AR1 = word_8E7C;
    AR1 += 1;
    word_8E7C = AR1;
    AR3 = 0x18;
    TC1 = ((uint)AR1 != AR3);
    if (TC1) goto loc_11338;
    word_8E7C = 0;
    word_8E7E = 0;
    word_8E88 += 1;
    word_8F38 = 0;
    AR2 = 0x17;
    word_8F3E = 0x17;
    goto loc_113B9;
loc_10E2F:
    XAR0 = &word_8F34;
    sub_1010E();
    AC0 = T0;
    AC1 = word_8E7A;
    AR1 = BFXTR(0xfe, AC1);
    AC0 = (ulong)AC0 << 7;
    AC0 += AR1;
    AR1 = AC0 & 0xff;
    AR2 = AR1;
    word_8E82 += 1;
    AR3 = word_8E7C;
    AR3 += 1;
    word_8E7C = AR3;
    AR4 = 8;
    TC1 = ((uint)AR3 != AR4);
    if (TC1) goto loc_10F7D;
    word_8E7C = 0;
    T1 = word_8E80;
    TC1 = (T1 >> SP[0]) & 1;
    if (!TC1)  /* next instruction */
    AR4 = word_8E7E;
    AR2 = AR4 + 3;
    if (TC1)  /* next instruction */
    AR4 = word_8E7E;
    if (TC1) AR2 = AR4;
    XAR3 = &word_8B5C;
    AC0 = XAR3;
    AC1 = AR2;
    AC1 += 0x17f;
    AC0 += AC1;
    XAR2 = AC0;
    *AR2 = AR1;
    AR4 += 1;
    word_8E7E = AR4;
    word_8E7A = 0;
    AR1 = 3;
    TC1 = ((uint)AR4 != AR1);
    if (TC1) goto loc_10F75;
    TC1 = (T1 >> SP[0]) & 1;
    if (TC1) goto loc_10F15;
    AR3 += 0x181;
    BRC0 = 2;
    XAR2 = &0x805321;
    BLOCK_REPEAT(BRC + 1, loc_10EDE)  /* loop through loc_10EDE */
    AR4 = *(AR2 += 1);
    AR1 = *(AR3 += 1);
    TC1 = (AR1 != AR4);
    if (TC1) goto loc_10F0C;
loc_10EDE:
    TC1 = (AR1 != AR4);
    if (TC1) goto loc_10F0C;
    TC1 = (word_8F4C == 2);
    if (!TC1) goto loc_10F0C;
    word_8F4C = 1;
    XAR3 = &word_8B5C;
    *(AR3 + 0x182) = 0x80;
    *(AR3 + 0x183) = 0;
    *(AR3 + 0x184) = 0;
loc_10F0C:
    word_8F4A = 1;
    goto loc_10F62;
loc_10F15:
    AR3 += 0x17e;
    BRC0 = 2;
    XAR2 = &0x805321;
    BLOCK_REPEAT(BRC + 1, loc_10F34)  /* loop through loc_10F34 */
    AR4 = *(AR2 += 1);
    AR1 = *(AR3 += 1);
    TC1 = (AR1 != AR4);
    if (TC1) goto loc_10F62;
loc_10F34:
    TC1 = (AR1 != AR4);
    if (TC1) goto loc_10F62;
    TC1 = (word_8F4C == 2);
    if (!TC1) goto loc_10F62;
    word_8F4C = 1;
    XAR3 = &word_8B5C;
    *(AR3 + 0x17f) = 0x31;
    *(AR3 + 0x180) = 0x80;
    *(AR3 + 0x181) = 0;
loc_10F62:
    word_8E7E = 0;
    AR2 = 0x17;
    word_8F3E = 0x17;
    goto loc_113B9;
loc_10F75:
    AR2 = word_8F3E;
    goto loc_11338;
loc_10F7D:
    word_8E7A = AR2;
    AR2 = word_8F3E;
    goto loc_11338;
loc_10F8A:
    AC0 = T0;
    word_8F46 = 1;
    AR1 = 8;
    AR3 = word_8E7C;
    TC1 = ((uint)AR3 < AR1);
    if (TC1) goto loc_10FD0;
    AR4 = word_8E7E;
    AC1 = AR4;
    AC1 = (ulong)AC1 << 4;
    AC1 -= AR3;
    AR1 = AC1 + 0x17;
    word_8F48 = AR1;
    AC1 = word_8E7A;
    AR1 = BFXTR(0xfe, AC1);
    AC0 = (ulong)AC0 << 7;
    AC0 += AR1;
    T1 = AC0 & 0xff;
    AR1 = AC1 & 0xff00;
    T1 |= AR1;
    AR1 = T1;
    goto loc_10FFC;
loc_10FD0:
    AR4 = word_8E7E;
    AC1 = AR4;
    AC1 = (ulong)AC1 << 4;
    AC1 -= AR3;
    AC1 += 7;
    word_8F48 = AC1;
    AC1 = word_8E7A;
    AR1 = BFXTR(0xfffe, AC1);
    AC0 = (ulong)AC0 << 15;
    AC0 += AR1;
    T1 = AC0 & 0xff00;
    AR1 = AC1 & 0xff;
    T1 |= AR1;
    AR1 = T1;
loc_10FFC:
    word_8E82 += 1;
    AR3 += 1;
    word_8E7C = AR3;
    T2 = 0x10;
    TC1 = ((uint)AR3 == T2);
    if (TC1) goto loc_110E3;
    T2 = 8;
    TC1 = ((uint)AR3 != T2);
    if (TC1) goto loc_11106;
    AR3 = AR4;
    || T2 = 4;
    TC1 = ((uint)AR3 == T2);
    if (!TC1)  /* next instruction */
    word_8E7A = T1;
    if (!TC1) goto loc_11338;
    XAR3 = &word_8B5C;
    AC0 = AR1 & 0xff00;
    XAR2 = AR3;
    AR2 += 0x17e;
    *AR2 = AC0;
    word_8E7A = 0;
    XAR2 = &word_A5C2;
    AR3 += 0x17a;
    T2 = 0;
    BRC0 = 4;
    BLOCK_REPEAT(BRC + 1, loc_11071)  /* loop through loc_11071 */
    || AR1 = -4;
    T1 = *AR3;
    || AR4 = *AR2;  /* hidden in IDA */
    TC1 = ((uint)T1 != AR4);
    if (TC1) goto loc_1107C;
    if (AR1 == 0) T2 = 2;
    AR2++;
loc_11071:
    AR3++;
    || AR1 += 1;
    word_8F4C = T2;
    goto loc_11081;
loc_1107C:
    word_8F4C = T2;
loc_11081:
    word_8F46 = 3;
    word_8E7C = 0;
    word_8E7E = 0;
    word_8F40 = 2;
    AR1 = word_8E80;
    AR2 = 0x15;
    AR1 += 1;
    TC1 = ((uint)AR1 == AR2);
    if (TC1) goto loc_110CA;
    word_8E80 = AR1;
    word_8F34 = 0xff;
    word_8E7E = 0;
    AR2 = 0x18;
    word_8F3E = 0x18;
    goto loc_113AD;
loc_110CA:
    word_8E80 = 0;
    word_8E82 = 0;
    AR2 = 0x19;
    word_8F3E = 0x19;
    goto loc_113A1;
loc_110E3:
    word_8E7C = 0;
    AR3 = AR4;
    AC0 = (0 << 16);
    AC1 = AR3 & 0xffff;
    AC0 = AC0 | 0x4728;
    AC0 += AC1;
    XAR3 = AC0;
    *AR3 = AR1;
    AR4 += 1;
    word_8E7E = AR4;
    T1 = 0;
loc_11106:
    word_8E7A = T1;
    goto loc_11338;
loc_1110E:
    XAR3 = &word_8E8A;
    XAR0 = AR3;
    AR0 += 0x54;
    sub_1010E();
    if (T0 != 0) goto loc_11152;
    AR4 = word_8E7E;
    AC0 = XAR3;
    AR1 = word_8E7C;
    AC1 = AR4 & 0xffff;
    AC0 += AC1;
    XAR3 = AC0;
    AC1 = AR1 & 0xffff;
    AC0 = (0 << 16);
    AC0 = AC0 | 0x52c1;
    AC0 += AC1;
    XAR2 = AC0;
    AR2 = *AR2;
    AR2 = ~AR2;
    AR2 = AR2 & *AR3;
    AC0 = AR2 & 0xff;
    *AR3 = AC0;
    goto loc_1117D;
loc_11152:
    AR4 = word_8E7E;
    AC0 = XAR3;
    AR1 = word_8E7C;
    AC1 = AR4 & 0xffff;
    AC0 += AC1;
    XAR3 = AC0;
    AC1 = AR1 & 0xffff;
    AC0 = (0 << 16);
    AC0 = AC0 | 0x52c1;
    AC0 += AC1;
    XAR2 = AC0;
    AR2 = *AR2;
    AR2 = AR2 | *AR3;
    *AR3 = AR2;
loc_1117D:
    AR4 += 3;
    word_8E7E = AR4;
    AR2 = 0x52;
    TC1 = ((uint)AR4 == AR2);
    if (TC1) goto loc_1120B;
    AR2 = 0x53;
    TC1 = ((uint)AR4 != AR2);
    if (TC1) goto loc_11203;
    word_8E7E = 2;
    AR1 += 1;
    word_8E7C = AR1;
    AR2 = 8;
    TC1 = ((uint)AR1 != AR2);
    if (TC1) goto loc_111FB;
    word_8E7C = 0;
    word_8E7E = 0;
    word_8F42 = 3;
    word_8F44 = 1;
    AR1 = word_8F3C;
    if (AR1 == 0)  /* next instruction */
    word_8E80 = 0x14;
    if (AR1 == 0) AR2 = 0x17;
    if (AR1 == 0)  /* next instruction */
    word_8F3E = 0x17;
    if (AR1 == 0) goto loc_113B9;
    word_8F34 = 0xff;
    AR2 = 0x1a;
    word_8F3E = 0x1a;
    goto loc_11365;
loc_111FB:
    AR2 = word_8F3E;
    goto loc_11338;
loc_11203:
    AR2 = word_8F3E;
    goto loc_11338;
loc_1120B:
    word_8E7E = 1;
    AR1 += 1;
    word_8E7C = AR1;
    AR2 = 8;
    TC1 = ((uint)AR1 == AR2);
    AR2 = word_8F3E;
    if (TC1)  /* next instruction */
    word_8E7E = 2;
    if (TC1)  /* next instruction */
    word_8E7C = 0;
    if (TC1)  /* next instruction */
    AR2 = word_8F3E;
    goto loc_11338;
loc_1123D:
    XAR3 = &word_8E8A;
    XAR0 = AR3;
    AR0 += 0x54;
    sub_1010E();
    if (T0 != 0) goto loc_11281;
    AR4 = word_8E7E;
    AC0 = XAR3;
    AR1 = word_8E7C;
    AC1 = AR4 & 0xffff;
    AC0 += AC1;
    XAR3 = AC0;
    AC1 = AR1 & 0xffff;
    AC0 = (0 << 16);
    AC0 = AC0 | 0x52c1;
    AC0 += AC1;
    XAR2 = AC0;
    AR2 = *AR2;
    AR2 = ~AR2;
    AR2 = AR2 & *AR3;
    AC0 = AR2 & 0xff;
    *AR3 = AC0;
    goto loc_112AC;
loc_11281:
    AR4 = word_8E7E;
    AC0 = XAR3;
    AR1 = word_8E7C;
    AC1 = AR4 & 0xffff;
    AC0 += AC1;
    XAR3 = AC0;
    AC1 = AR1 & 0xffff;
    AC0 = (0 << 16);
    AC0 = AC0 | 0x52c1;
    AC0 += AC1;
    XAR2 = AC0;
    AR2 = *AR2;
    AR2 = AR2 | *AR3;
    *AR3 = AR2;
loc_112AC:
    AR4 += 3;
    word_8E7E = AR4;
    AR2 = 0x54;
    TC1 = ((uint)AR4 == AR2);
    if (TC1) goto loc_11309;
    AR2 = 0x55;
    TC1 = ((uint)AR4 != AR2);
    if (TC1) goto loc_11302;
    word_8E7E = 1;
    AR1 += 1;
    word_8E7C = AR1;
    AR2 = 4;
    TC1 = ((uint)AR1 != AR2);
    if (TC1) goto loc_112FB;
    word_8E7E = 1;
    AR2 = 0x16;
    word_8F3E = 0x16;
    AR1 = word_8E86;
    if (AR1 != 0) goto loc_114FD;
    goto loc_11504;
loc_112FB:
    AR2 = word_8F3E;
    goto loc_11338;
loc_11302:
    AR2 = word_8F3E;
    goto loc_11338;
loc_11309:
    word_8E7E = 0;
    AR1 += 1;
    word_8E7C = AR1;
    AR2 = 8;
    TC1 = ((uint)AR1 == AR2);
    AR2 = word_8F3E;
    if (TC1)  /* next instruction */
    word_8E7E = 1;
    if (TC1)  /* next instruction */
    word_8E7C = 0;
    if (TC1)  /* next instruction */
    AR2 = word_8F3E;
loc_11338:
    AR1 = 0x17;
    TC1 = ((uint)AR2 == AR1);
    if (TC1) goto loc_113B9;
    AR1 = 0x18;
    TC1 = ((uint)AR2 == AR1);
    if (TC1) goto loc_113AD;
    AR1 = 0x19;
    TC1 = ((uint)AR2 == AR1);
    if (TC1) goto loc_113A1;
    AR1 = 0x1a;
    TC1 = ((uint)AR2 != AR1);
    if (TC1) goto loc_114F6;
loc_11365:
    AC0 = (0x5555 << 16);
    AC1 = dbl(dword_8E68);
    AC0 = AC0 | 0x9af;
    AC0 ^= AC1;
    sub_10C58();
    AR1 = word_8F64;
    TC1 = ((uint)AR1 < T0);
    if (TC1) goto loc_114F6;
    word_8F3E = 0x11;
    word_8F40 = 3;
    AR1 = word_8E86;
    AR2 = 0x11;
    if (AR1 != 0) goto loc_114FD;
    goto loc_11504;
loc_113A1:
    AR1 = word_8E82;
    AR3 = word_8E88;
    goto loc_113C3;
loc_113AD:
    AR1 = word_8E82;
    AR3 = word_8E88;
    goto loc_113C3;
loc_113B9:
    AR1 = word_8E82;
    AR3 = word_8E88;
loc_113C3:
    AR4 = 0x15;
    TC1 = ((uint)AR4 >= AR1);
    if (TC1) goto loc_114A8;
    AR4 = 0x1b;
    TC1 = ((uint)AR1 < AR4);
    if (TC1) goto loc_1140B;
    TC1 = ((uint)AR1 != AR4);
    if (TC1) goto loc_114A8;
    AR1 = word_8E84;
    if (AR1 != 0) goto loc_114A8;
    word_8F40 = 4;
    AR1 = word_8F62;
    TC1 = ((uint)AR1 < AR3);
    if (TC1) goto loc_114B4;
    word_8F3E = 0x11;
    AR2 = 0x11;
    goto loc_114C4;
loc_1140B:
    AR1 = *(dword_8E68+2);
    AR1 = AR1 ^ 0xb468;
    AC0 = AR1 & 0xffff;
    sub_10C58();
    AR1 = word_8E84;
    if (AR1 != 0) goto loc_11470;
    AR1 = word_8F5E;
    TC1 = ((uint)AR1 < T0);
    if (TC1) goto loc_114A8;
    word_8E84 = 1;
    word_8E7C = 0;
    word_8E7E = 0;
    word_8E88 = 0;
    word_8F38 = 0;
    word_8F3E = 0x17;
    sub_13392();
    AR1 = word_8F62;
    AR2 = word_8E88;
    TC1 = ((uint)AR1 < AR2);
    if (TC1) goto loc_114B4;
    AR2 = word_8F3E;
    goto loc_114C4;
loc_11470:
    AR1 = word_8F60;
    TC1 = ((uint)T0 >= AR1);
    if (TC1) goto loc_114A8;
    word_8E7C = 0;
    word_8E7E = 0;
    word_8E88 = 0;
    word_8F38 = 0;
    word_8F3E = 0x17;
    sub_13392();
    AR3 = word_8E88;
    AR2 = word_8F3E;
loc_114A8:
    AR1 = word_8F62;
    TC1 = ((uint)AR1 >= AR3);
    if (TC1) goto loc_114C4;
loc_114B4:
    word_8F3E = 0x11;
    word_8F40 = 3;
    AR2 = 0x11;
loc_114C4:
    AC0 = (0x5555 << 16);
    AC1 = dbl(dword_8E68);
    AC0 = AC0 | 0x9af;
    AC0 ^= AC1;
    sub_10C58();
    AR1 = word_8F64;
    TC1 = ((uint)AR1 < T0);
    if (!TC1)  /* next instruction */
    word_8F3E = 0x11;
    if (!TC1)  /* next instruction */
    word_8F40 = 3;
    if (!TC1) AR2 = 0x11;
loc_114F6:
    AR1 = word_8E86;
    if (AR1 == 0) goto loc_11504;
loc_114FD:
    AR1 -= 1;
    word_8E86 = AR1;
loc_11504:
    AR3 = 0x11;
    TC1 = ((uint)AR2 != AR3);
    if (TC1) goto loc_1151B;
    sub_10C6A();
    AR2 = word_8F3E;
    AR1 = word_8E86;
loc_1151B:
    if (AR2 == 0) goto loc_11573;
    TC1 = ((uint)AR2 == AR3);
    if (TC1) goto loc_11573;
    AR3 = 0x12;
    TC1 = ((uint)AR2 == AR3);
    if (TC1) goto loc_11573;
    AR3 = 0x13;
    TC1 = ((uint)AR2 == AR3);
    if (TC1) goto loc_11573;
    AR3 = 0x14;
    TC1 = ((uint)AR2 == AR3);
    if (TC1) goto loc_11562;
    AR3 = 0x15;
    TC1 = ((uint)AR2 == AR3);
    if (TC1) goto loc_11562;
    AR3 = 0x16;
    TC1 = ((uint)AR2 == AR3);
    if (TC1) goto loc_11562;
    if (AR1 != 0) goto loc_11575;
    goto loc_11585;
    || AR1 = 0;
loc_11562:
    if (AR1 != 0) goto loc_11575;
    word_8F4E = 2;
    XAR3 = &word_8F3E;
    goto loc_11590;
loc_11573:
    if (AR1 == 0) goto loc_11583;
loc_11575:
    word_8F4E = 3;
    XAR3 = &word_8F3E;
    goto loc_11590;
loc_11583:
    AR1 = 1;
loc_11585:
    word_8F4E = AR1;
    XAR3 = &word_8F3E;
loc_11590:
    AC0 = XAR5;
    if (AC0 == 0) goto loc_11599;
    REPEAT(8 + 1)  /* next instruction */
    *AR5++ = *AR3++;
loc_11599:
    SP += 1;
    XAR5 = POP();
    T2 = POP();
    return;
}

/* @@ 0x000115A1 sub_115A1 | 57B | lifted | callers(1): sub_15A36 */
void sub_115A1(void)
{
    word_8F3C = T0;
    word_8E86 = 0x30;
    AC0 = 0;
    dbl(dword_8E68) = AC0;
    word_8F40 = 0;
    word_8F44 = 0;
    word_8F42 = 0;
    word_8F4C = 0;
    word_8F46 = 0;
    word_8F4A = 0;
    return;
}

/* @@ 0x000115DA sub_115DA | 7B | lifted | callers(0):  */
void sub_115DA(void)
{
    word_8E4E = T0;
    return;
}

/* @@ 0x000115E1 sub_115E1 | 7B | lifted | callers(0):  */
void sub_115E1(void)
{
    T0 = word_8E4E;
    return;
}

/* @@ 0x000115E8 sub_115E8 | 8B | lifted | callers(1): sub_15A70 */
void sub_115E8(void)
{
    word_8E4E = 0;
    return;
}

/* @@ 0x000115F0 sub_115F0 | 85B | lifted | callers(2): sub_11713, sub_11808 */
void sub_115F0(void)
{
    PUSH(T2);
    PUSH(T3);
    PUSH(XAR5);
    AR4 = 0;
    T3 = 2;
    || BRC0 = 2;
    BRC1 = 7;
    BLOCK_REPEAT(BRC + 1, loc_1162F)  /* loop through loc_1162F */
    || AR5 = 2;
    XAR2 = AR0;
    XAR3 = AR1;
    AR3 += AR4;
    BLOCK_REPEAT(BRC + 1, loc_11627)  /* loop through loc_11627 */
    || T0 = 0;
    T2 = *AR2;
    || T1 = *AR3;  /* hidden in IDA */
    TC1 = ((uint)T2 == T1);
    if (TC1) goto loc_11625;
    T0 += 1;
    TC1 = (T0 >= T3);
    if (TC1) goto loc_11629;
loc_11625:
    AR3++;
loc_11627:
    AR2++;
loc_11629:
    TC1 = (T0 < AR5);
    if (TC1) goto loc_11635;
loc_1162F:
    AR4 += 0x29;
    goto loc_1163D;
loc_11635:
    AR1 += AR4;
    || REPEAT(7 + 1)  /* next instruction */
    *AR0++ = *AR1++;
loc_1163D:
    XAR5 = POP();
    T3 = POP();
    T2 = POP();
    return;
}

/* @@ 0x00011645 sub_11645 | 85B | lifted | callers(2): sub_11713, sub_11808 */
void sub_11645(void)
{
    PUSH(T2);
    PUSH(T3);
    PUSH(XAR5);
    AR4 = 0;
    T3 = 2;
    || BRC0 = 2;
    BRC1 = 0xb;
    BLOCK_REPEAT(BRC + 1, loc_11684)  /* loop through loc_11684 */
    || AR5 = 2;
    XAR2 = AR0;
    XAR3 = AR1;
    AR3 += AR4;
    BLOCK_REPEAT(BRC + 1, loc_1167C)  /* loop through loc_1167C */
    || T0 = 0;
    T2 = *AR2;
    || T1 = *AR3;  /* hidden in IDA */
    TC1 = ((uint)T2 == T1);
    if (TC1) goto loc_1167A;
    T0 += 1;
    TC1 = (T0 >= T3);
    if (TC1) goto loc_1167E;
loc_1167A:
    AR3++;
loc_1167C:
    AR2++;
loc_1167E:
    TC1 = (T0 < AR5);
    if (TC1) goto loc_1168A;
loc_11684:
    AR4 += 0x29;
    goto loc_11692;
loc_1168A:
    AR1 += AR4;
    || REPEAT(0xb + 1)  /* next instruction */
    *AR0++ = *AR1++;
loc_11692:
    XAR5 = POP();
    T3 = POP();
    T2 = POP();
    return;
}

/* @@ 0x0001169A sub_1169A | 36B | lifted | callers(1): sub_116BE */
void sub_1169A(void)
{
    AC2 = word_8F36;
    AC0 = (0 << 16);
    || T0 ^= AC2;
    AC0 = AC0 | 0x4e4a;
    AC1 = T0 & 0xff;
    AC0 += AC1;
    XAR3 = AC0;
    AR1 = BFXTR(0xff00, AC2);
    AR1 = AR1 ^ *AR3;
    word_8F36 = AR1;
    return;
}

/* @@ 0x000116BE sub_116BE | 46B | lifted | callers(2): sub_116EC, sub_11E9A */
void sub_116BE(void)
{
    SP += -1;
    AC1 = XAR0;
    XAR2 = AC1;
    AC0 = XAR1;
    AR2--;
    word_8F36 = -1;
    AC0 -= AC1;
    AC0 += 1;
    AR4 = AC0;
    if (AR4 == 0) goto loc_116E3;
loc_116D7:
    T0 = *(AR2 += 1);
    sub_1169A();
    AR4 -= 1;
    if (AR4 != 0) goto loc_116D7;
loc_116E3:
    T0 = word_8F36;
    SP += 1;
    return;
}

/* @@ 0x000116EC sub_116EC | 39B | lifted | callers(5): sub_11713, sub_11808, sub_119B9, sub_11A12, sub_11D2F */
void sub_116EC(void)
{
    SP += -1;
    XAR1 = AR0;
    AR1 += 0x26;
    sub_116BE();
    T0 = ~T0;
    AC0 = *(AR0 + 0x28);
    AC0 = (ulong)AC0 << 8;
    AR1 = AC0 + *(AR0 + 0x27);
    TC1 = ((uint)AR1 != T0);
    T0 = 0;
    if (TC1) T0 = 1;
    SP += 1;
    return;
}

/* @@ 0x00011713 sub_11713 | 119B | lifted | callers(0):  */
void sub_11713(void)
{
    PUSH(XAR5);
    PUSH(XAR6);
    SP += -1;
    XAR5 = &word_8B5C;
    XAR1 = AR5;
    XAR0 = AR5;
    AR1 += 0x109;
    AR0 += 0x65;
    sub_115F0();
    XAR1 = AR5;
    XAR0 = AR5;
    AR1 += 0x111;
    AR0 += 0x6d;
    sub_11645();
    AR5 += 0x29;
    XAR0 = AR5;
    XAR3 = AR5;
    AR3 += 0x29;
    AR0 += 0x29;
    XAR6 = AR3;
    sub_116EC();
    AR1 = 1;
    TC1 = (T0 == AR1);
    if (TC1) goto loc_11777;
    XAR2 = AR5;
    XAR3 = AR6;
    || REPEAT(0x28 + 1)  /* next instruction */
    *AR2++ = *AR3++;
    word_8E4E = 0x64;
    word_8E84 = 1;
    goto loc_1177D;
loc_11777:
    word_8E4E = 0x68;
loc_1177D:
    T0 = word_8E4E;
    SP += 1;
    XAR6 = POP();
    XAR5 = POP();
    return;
}

/* @@ 0x0001178A sub_1178A | 63B | lifted | callers(1): sub_11808 */
void sub_1178A(void)
{
    PUSH(T2);
    XAR2 = AR0;
    XAR3 = &word_A5A2;
    XAR4 = AR3;
    T0 = 0;
    || BRC0 = 7;
    BLOCK_REPEAT(BRC + 1, loc_117B6)  /* loop through loc_117B6 */
    || T2 = 2;
    T1 = *AR2;
    || AR1 = *AR4;  /* hidden in IDA */
    TC1 = ((uint)T1 == AR1);
    if (TC1) goto loc_117B4;
    T0 += 1;
    TC1 = (T0 >= T2);
    if (TC1) goto loc_117B8;
loc_117B4:
    AR4++;
loc_117B6:
    AR2++;
loc_117B8:
    AR1 = 2;
    TC1 = (T0 >= AR1);
    if (TC1) goto loc_117C5;
    REPEAT(7 + 1)  /* next instruction */
    *AR0++ = *AR3++;
loc_117C5:
    T2 = POP();
    return;
}

/* @@ 0x000117C9 sub_117C9 | 63B | lifted | callers(1): sub_11808 */
void sub_117C9(void)
{
    PUSH(T2);
    XAR2 = AR0;
    XAR3 = &word_A592;
    XAR4 = AR3;
    T0 = 0;
    || BRC0 = 7;
    BLOCK_REPEAT(BRC + 1, loc_117F5)  /* loop through loc_117F5 */
    || T2 = 2;
    T1 = *AR2;
    || AR1 = *AR4;  /* hidden in IDA */
    TC1 = ((uint)T1 == AR1);
    if (TC1) goto loc_117F3;
    T0 += 1;
    TC1 = (T0 >= T2);
    if (TC1) goto loc_117F7;
loc_117F3:
    AR4++;
loc_117F5:
    AR2++;
loc_117F7:
    AR1 = 2;
    TC1 = (T0 >= AR1);
    if (TC1) goto loc_11804;
    REPEAT(7 + 1)  /* next instruction */
    *AR0++ = *AR3++;
loc_11804:
    T2 = POP();
    return;
}

/* @@ 0x00011808 sub_11808 | 261B | lifted | callers(0):  */
void sub_11808(void)
{
    PUSH(XAR5);
    PUSH(XAR6);
    PUSH(XAR7);
    XAR5 = &word_8B5C;
    AR1 = *(AR5 + 0x52);
    XAR7 = AR5;
    AR7 += 0x52;
    || AC0 = AR1 & 0x28;
    *AR7 = AC0;
    *(AR5 + 0x53) = 0;
    *(AR5 + 0x54) = 0;
    XAR3 = AR5;
    AR3 += 0x55;
    XAR6 = AR3;
    XAR0 = AR6;
    sub_1178A();
    AR1 = 2;
    TC1 = (T0 < AR1);
    if (TC1) goto loc_1188A;
    XAR1 = AR5;
    XAR0 = AR6;
    AR1 += 0x7e;
    sub_115F0();
    XAR3 = AR5;
    AR3 += 0x5d;
    AC0 = XAR3;
    XAR0 = AC0;
    sub_1178A();
    AR1 = 2;
    TC1 = (T0 < AR1);
    if (TC1) goto loc_11875;
    XAR1 = AR5;
    XAR0 = AC0;
    AR1 += 0x86;
    sub_115F0();
    goto loc_118A1;
loc_11875:
    XAR7 = AR5;
    AR7 += 0x52;
    *AR7 = 0;
    XAR3 = AC0;
    XAR2 = AR6;
    || REPEAT(7 + 1)  /* next instruction */
    *AR2++ = *AR3++;
    goto loc_118A1;
loc_1188A:
    XAR7 = AR5;
    AR7 += 0x52;
    *AR7 = 0;
    XAR2 = AR5;
    AR2 += 0x5d;
    XAR3 = AR6;
    || REPEAT(7 + 1)  /* next instruction */
    *AR2++ = *AR3++;
loc_118A1:
    XAR3 = AR5;
    AR3 += 0x65;
    XAR6 = AR3;
    XAR0 = AR6;
    sub_117C9();
    AR1 = 2;
    TC1 = (T0 < AR1);
    if (TC1) goto loc_118C5;
    XAR1 = AR5;
    XAR0 = AR6;
    AR1 += 0x8e;
    sub_115F0();
loc_118C5:
    XAR1 = AR5;
    XAR0 = AR5;
    AR1 += 0x96;
    AR0 += 0x6d;
    sub_11645();
    XAR0 = AR7;
    sub_116EC();
    AR1 = 1;
    TC1 = (T0 == AR1);
    if (TC1) goto loc_118FA;
    AR5 += 0x29;
    REPEAT(0x28 + 1)  /* next instruction */
    *AR5++ = *AR7++;
    word_8E4E = 0x64;
    word_8E84 = 1;
    goto loc_11900;
loc_118FA:
    word_8E4E = 0x68;
loc_11900:
    T0 = word_8E4E;
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    return;
}

/* @@ 0x0001190D sub_1190D | 7B | lifted | callers(0):  */
void sub_1190D(void)
{
    T0 = word_8E4E;
    return;
}

/* @@ 0x00011914 sub_11914 | 108B | lifted | callers(1): sub_11980 */
void sub_11914(void)
{
    PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR6);
    XAR1 = &word_8B5C;
    XAR3 = AR1;
    AR3 += 0x52;
    AR1 += 0x7b;
    XAR4 = AR1;
    XAR6 = AR3;
    || BRC0 = 2;
    AR4 += 3;
    AR3 += 3;
    BRC1 = 0x23;
    XAR5 = AR3;
    || BLOCK_REPEAT(BRC + 1, loc_11973)  /* loop through loc_11973 */
    XAR2 = AR5;
    AR2--;
    XAR3 = AR4;
    AR3--;
    || BLOCK_REPEAT(BRC + 1, loc_1195D)  /* loop through loc_1195D */
    T1 = *(AR3 += 1);
    T2 = *(AR2 += 1);
    TC1 = (T2 != T1);
    if (TC1) goto loc_11970;
loc_1195D:
    TC1 = (T2 != T1);
    if (TC1) goto loc_11970;
    XAR3 = AR6;
    || REPEAT(0x28 + 1)  /* next instruction */
    *AR3++ = *AR1++;
    goto loc_11978;
    || T0 = 0;
loc_11970:
    AR4 += 0x29;
loc_11973:
    AR1 += 0x29;
    T0 = 1;
loc_11978:
    XAR6 = POP();
    XAR5 = POP();
    T2 = POP();
    return;
}

/* @@ 0x00011980 sub_11980 | 57B | lifted | callers(0):  */
void sub_11980(void)
{
    SP += -1;
    sub_11914();
    if (T0 != 0) goto loc_119AA;
    XAR2 = &word_8B5C;
    XAR3 = AR2;
    AR3 += 0x52;
    AR2 += 0x29;
    REPEAT(0x28 + 1)  /* next instruction */
    *AR2++ = *AR3++;
    word_8E4E = 0x64;
    word_8E84 = 1;
    goto loc_119B0;
loc_119AA:
    word_8E4E = 0x68;
loc_119B0:
    T0 = word_8E4E;
    SP += 1;
    return;
}

/* @@ 0x000119B9 sub_119B9 | 89B | lifted | callers(1): sub_11A4D */
void sub_119B9(void)
{
    PUSH(T2);
    PUSH(XAR5);
    SP += -1;
    XAR0 = &word_8B5C;
    AC1 = T0;
    AC0 = XAR0;
    AC1 += 0x52;
    AC0 += AC1;
    XAR5 = AC0;
    AR0 += 0x52;
    T1 = 0x41;
    T2 = 0x5b;
loc_119DC:
    *AR5 = T1;
    sub_116EC();
    if (T0 == 0) goto loc_11A0A;
    T1 += 1;
    TC1 = (T1 < T2);
    if (TC1) goto loc_119DC;
    AR1 = 1;
    TC1 = (T0 != AR1);
    if (TC1) goto loc_11A0A;
    *AR5 = 0x20;
    sub_116EC();
    AR1 = 1;
    TC1 = (T0 != AR1);
    if (TC1) goto loc_11A0A;
    *AR5 = 0x2f;
    sub_116EC();
loc_11A0A:
    SP += 1;
    XAR5 = POP();
    T2 = POP();
    return;
}

/* @@ 0x00011A12 sub_11A12 | 59B | lifted | callers(1): sub_11A4D */
void sub_11A12(void)
{
    PUSH(T2);
    PUSH(XAR5);
    SP += -1;
    XAR0 = &word_8B5C;
    AC1 = T0;
    AC0 = XAR0;
    AC1 += 0x52;
    AC0 += AC1;
    XAR5 = AC0;
    AR0 += 0x52;
    T1 = 0x30;
    T2 = 0x3a;
loc_11A35:
    *AR5 = T1;
    sub_116EC();
    if (T0 == 0) goto loc_11A45;
    T1 += 1;
    TC1 = (T1 < T2);
    if (TC1) goto loc_11A35;
loc_11A45:
    SP += 1;
    XAR5 = POP();
    T2 = POP();
    return;
}

/* @@ 0x00011A4D sub_11A4D | 220B | lifted | callers(0):  */
void sub_11A4D(void)
{
    PUSH(T2);
    PUSH(T3);
    PUSH(XAR5);
    PUSH(XAR6);
    PUSH(XAR7);
    XAR5 = &word_8B5C;
    XAR7 = AR5;
    AR7 += 0x55;
    T2 = 0;
    AR3 = 0;
    T1 = 0x27;
    AR0 = 0x41;
    T0 = 0x2f;
    AR2 = 3;
    T3 = 0x5a;
    AR6 = 0x20;
loc_11A7F:
    AR4 = 0x30;
    AR1 = *AR7;
    TC1 = ((uint)AR1 < AR4);
    if (TC1) goto loc_11A9D;
    AR4 = 0x39;
    TC1 = ((uint)AR4 >= AR1);
    if (TC1) goto loc_11AB8;
    TC1 = ((uint)AR1 >= AR0);
    if (TC1) goto loc_11AAC;
loc_11A9D:
    TC1 = ((uint)AR1 == AR6);
    if (TC1) goto loc_11AB8;
    TC1 = ((uint)AR1 != T0);
    if (TC1) goto loc_11AB2;
    goto loc_11AB8;
loc_11AAC:
    TC1 = ((uint)T3 >= AR1);
    if (TC1) goto loc_11AB8;
loc_11AB2:
    if (AR3 == 0) T2 = AR2;
    AR3 += 1;
loc_11AB8:
    AR2 += 1;
    TC1 = (AR2 < T1);
    AR7++;
    if (TC1) goto loc_11A7F;
    AR1 = 1;
    TC1 = (AR3 != AR1);
    if (TC1) goto loc_11B0E;
    AC0 = T2;
    AC1 = AC0 + 0x52;
    AC0 = XAR5;
    AC0 += AC1;
    XAR3 = AC0;
    T3 = *AR3;
    T0 = T2;
    sub_119B9();
    if (T0 == 0) goto loc_11AF2;
    T0 = T2;
    sub_11A12();
    if (T0 == 0) goto loc_11AF2;
    AR1 = 1;
    TC1 = (T0 == AR1);
    if (TC1) goto loc_11B10;
loc_11AF2:
    XAR3 = AR5;
    AR5 += 0x29;
    AR3 += 0x52;
    REPEAT(0x28 + 1)  /* next instruction */
    *AR5++ = *AR3++;
    word_8E4E = 0x64;
    word_8E84 = 1;
    goto loc_11B18;
loc_11B0E:
    T3 = 0;
loc_11B10:
    *AR7 = T3;
    word_8E4E = 0x68;
loc_11B18:
    T0 = word_8E4E;
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T3 = POP();
    T2 = POP();
    return;
}

/* @@ 0x00011B29 sub_11B29 | 257B | lifted | callers(0):  */
void sub_11B29(void)
{
    PUSH(T2);
    PUSH(T3);
    PUSH(XAR5);
    PUSH(XAR6);
    PUSH(XAR7);
    TC1 = (word_8E4E == 100);
    if (TC1) goto loc_11B5C;
    XAR3 = &word_8B5C;
    XAR2 = AR3;
    AR2 += 0xf6;
    AC1 = XAR2;
    XAR4 = AR3;
    AR4 += 0x174;
    XAR1 = AR3;
    AR1 += 0x178;
    goto loc_11B78;
loc_11B5C:
    XAR3 = &word_8B5C;
    XAR2 = AR3;
    AR2 += 0x7b;
    AC1 = XAR2;
    XAR4 = AR3;
    AR4 += 0x171;
    XAR1 = AR3;
    AR1 += 0x177;
loc_11B78:
    AR3 += 0x52;
    XAR6 = AC1;
    AR0 = -1;
    T1 = 0;
    AR2 = 3;
    T0 = 0;
loc_11B85:
    XAR5 = AR6;
    AR5--;
    XAR7 = AR3;
    || BRC0 = 0x28;
    AR7--;
    || BLOCK_REPEAT(BRC + 1, loc_11BA4)  /* loop through loc_11BA4 */
    T3 = *(AR7 += 1);
    T2 = *(AR5 += 1);
    TC1 = (T2 != T3);
    if (TC1) goto loc_11BC2;
loc_11BA4:
    TC1 = (T2 != T3);
    if (TC1) goto loc_11BC2;
    AR2 = *AR1;
    TC1 = (AR2 == T0);
    if (!TC1) T1 = *(AR4 + T0);
    if (!TC1) AR0 = 0;
    *AR1 = T0;
    if (AR0 == 0) goto loc_11BFB;
    goto loc_11C18;
loc_11BC2:
    T0 += 1;
    TC1 = (T0 < AR2);
    AR6 += 0x29;
    if (TC1) goto loc_11B85;
    XAR5 = AR4;
    BRC0 = 2;
    BLOCK_REPEAT(BRC + 1, loc_11BDD)  /* loop through loc_11BDD */
    || T2 = 0;
    AR2 = *AR5;
    if (AR2 == 0) goto loc_11BE6;
loc_11BDD:
    AR5++;
    || T2 += 1;
    if (AR0 == 0) goto loc_11BFB;
    goto loc_11C18;
loc_11BE6:
    XAR2 = AC1;
    HI(AC0) = T2;
    AC0 = 0x29 * AC0;
    T1 = AC0;
    AR2 += T1;
    || REPEAT(0x28 + 1)  /* next instruction */
    *AR2++ = *AR3++;
    *AR1 = T2;
    T1 = 0;
loc_11BFB:
    BRC0 = 2;
    XAR3 = AR4;
    || BLOCK_REPEAT(BRC + 1, loc_11C11)  /* loop through loc_11C11 */
    AR2 = *AR3;
    TC1 = (T1 >= AR2);
    if (TC1) goto loc_11C11;
    if (AR2 == 0) goto loc_11C11;
    AR2 -= 1;
    *AR3 = AR2;
loc_11C11:
    AR3++;
    T0 = *AR1;
    *(AR4 + T0) = 2;
loc_11C18:
    word_8E4E = 0;
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T3 = POP();
    T2 = POP();
    return;
}

/* @@ 0x00011C2A sub_11C2A | 13B | lifted | callers(1): sub_139DA */
void sub_11C2A(void)
{
    XAR3 = &word_8BAE;
    REPEAT(0x28 + 1)  /* next instruction */
    *AR0++ = *AR3++;
    return;
}

/* @@ 0x00011C37 sub_11C37 | 25B | lifted | callers(3): sub_11D2F, sub_11E14, sub_11E4A */
void sub_11C37(void)
{
    XAR3 = &word_A328;
    XAR2 = &word_8B5C;
    REPEAT(0x28 + 1)  /* next instruction */
    *AR2++ = *AR3++;
    word_8F44 = 0;
    return;
}

/* @@ 0x00011C50 sub_11C50 | 223B | lifted | callers(1): sub_11D2F */
void sub_11C50(void)
{
    PUSH(T2);
    PUSH(T3);
    PUSH(XAR5);
    PUSH(XAR6);
    PUSH(XAR7);
    XAR3 = &word_8E8A;
    XAR2 = &word_8B5C;
    AR6 = 0;
    AR4 = 0;
    T1 = 0;
    AR1 = 0;
    AC1 = 0;
    T0 = 2;
    AC3 = 0;
    T3 = 3;
    AR5 = 1;
    || BRC0 = 0x14b;
    BLOCK_REPEAT(BRC + 1, loc_11D1F)  /* loop through loc_11D1F */
    || T2 = 8;
    AR7 = AR6 & 0xfffb;
    if (AR7 == 0) AC1 = *AR3++;
    if (AR7 == 0) AC3 = *AR3;
    if (AR1 == 0) goto loc_11CE0;
    TC1 = ((uint)AR1 == AR5);
    if (TC1) goto loc_11CCC;
    TC1 = ((uint)AR1 == T0);
    if (TC1) goto loc_11CB8;
    TC1 = ((uint)AR1 == T3);
    if (!TC1) goto loc_11CF2;
    AC0 = (0 << 16);
    AC2 = AC1 & 0xffff;
    AC0 = AC0 | 0x4d4a;
    AC0 += AC2;
    XAR4 = AC0;
    AR4 = *AR4;
    goto loc_11CF2;
loc_11CB8:
    AC0 = (0 << 16);
    AC2 = AC1 & 0xffff;
    AC0 = AC0 | 0x4c4a;
    AC0 += AC2;
    XAR4 = AC0;
    AR4 = *AR4;
    goto loc_11CF2;
loc_11CCC:
    AC0 = (0 << 16);
    AC2 = AC1 & 0xffff;
    AC0 = AC0 | 0x4b4a;
    AC0 += AC2;
    XAR4 = AC0;
    AR4 = *AR4;
    goto loc_11CF2;
loc_11CE0:
    AC0 = (0 << 16);
    AC2 = AC1 & 0xffff;
    AC0 = AC0 | 0x4a4a;
    AC0 += AC2;
    XAR4 = AC0;
    AR4 = *AR4;
loc_11CF2:
    AR1 = AR4 & 3;
    AC0 = T1;
    T1 = BFXTR(0xfffe, AC0);
    AC0 = AR4 & 0x1ff0;
    AC0 = (ulong)AC0 << 3;
    AC0 += T1;
    T1 = AC0 & 0xff;
    AR6 += 1;
    TC1 = ((uint)AR6 != T2);
    if (!TC1) *AR2++ = T1;
    if (!TC1) AR6 = 0;
    AC1 = BFXTR(0xfffc, AC1);
    AC0 = AC3 & 3;
    AC1 |= (AC0 << 6);
loc_11D1F:
    AC3 = BFXTR(0xfffc, AC3);
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T3 = POP();
    T2 = POP();
    return;
}

