/* @@ 0x00011D2F sub_11D2F | 229B | lifted | callers(1): sub_15A70 */
void sub_11D2F(void)
{
    PUSH(XAR5);
    PUSH(XAR6);
    SP += -1;
    AR2 = word_8F42;
    TC1 = (AR2 >> SP[1]) & 1;
    if (!TC1) goto loc_11E07;
    AR1 = word_8F44;
    TC1 = (AR1 >> SP[0]) & 1;
    if (TC1) goto loc_11D70;
    TC1 = (AR2 >> SP[0]) & 1;
    if (!TC1) goto loc_11E00;
    sub_11C37();
    XAR3 = &word_A328;
    XAR2 = &word_8BAE;
    REPEAT(0x28 + 1)  /* next instruction */
    *AR2++ = *AR3++;
    word_8E4E = 0x68;
    goto loc_11E00;
loc_11D70:
    AR1 &= ~(1 << SP[0]);
    word_8F44 = AR1;
    TC1 = (AR1 >> SP[1]) & 1;
    if (TC1) goto loc_11D80;
    sub_11C50();
loc_11D80:
    XAR2 = &word_8B5C;
    XAR3 = AR2;
    AR3 += 0x29;
    XAR4 = AR2;
    || REPEAT(0x28 + 1)  /* next instruction */
    *AR3++ = *AR4++;
    AR2 += 0x52;
    XAR5 = AR2;
    XAR3 = AR5;
    XAR0 = AR5;
    AR3 -= 0x29;
    AR0 -= 0x29;
    XAR6 = AR3;
    sub_116EC();
    AR1 = 1;
    TC1 = (T0 == AR1);
    if (TC1) goto loc_11DDE;
    XAR2 = AR5;
    XAR3 = AR6;
    || REPEAT(0x28 + 1)  /* next instruction */
    *AR2++ = *AR3++;
    word_8E84 = 1;
    TC1 = (word_8F44 >> 1) & 1;
    if (!TC1)  /* next instruction */
    word_8E4E = 0x64;
    if (TC1)  /* next instruction */
    word_8E4E = 0x65;
    goto loc_11E00;
loc_11DDE:
    TC1 = (word_8F44 >> 1) & 1;
    if (TC1) goto loc_11DFA;
    XAR2 = AR5;
    XAR3 = AR6;
    || REPEAT(0x28 + 1)  /* next instruction */
    *AR2++ = *AR3++;
    word_8E4E = 0x67;
    goto loc_11E00;
loc_11DFA:
    word_8E4E = 0;
loc_11E00:
    word_8F42 &= 0xfffe;
loc_11E07:
    T0 = word_8E4E;
    SP += 1;
    XAR6 = POP();
    XAR5 = POP();
    return;
}

/* @@ 0x00011E14 sub_11E14 | 18B | lifted | callers(2): sub_11E26, sub_11E35 */
void sub_11E14(void)
{
    SP += -1;
    sub_11C37();
    sub_10C6A();
    word_8F40 = 1;
    SP += 1;
    return;
}

/* @@ 0x00011E26 sub_11E26 | 15B | lifted | callers(1): sub_15A70 */
void sub_11E26(void)
{
    SP += -1;
    sub_11E14();
    word_8F3E = 0x15;
    SP += 1;
    return;
}

/* @@ 0x00011E35 sub_11E35 | 21B | lifted | callers(1): sub_15A70 */
void sub_11E35(void)
{
    SP += -1;
    sub_11E14();
    word_8F42 = 3;
    word_8F3E = 0x17;
    SP += 1;
    return;
}

/* @@ 0x00011E4A sub_11E4A | 80B | lifted | callers(1): sub_15CF2 */
void sub_11E4A(void)
{
    SP += -1;
    XAR3 = &word_8E6C;
    REPEAT(6 + 1)  /* next instruction */
    *AR3++ = 0;
    XAR3 = &word_8E7A;
    REPEAT(7 + 1)  /* next instruction */
    *AR3++ = 0;
    XAR3 = &word_8F3E;
    REPEAT(8 + 1)  /* next instruction */
    *AR3++ = 0;
    XAR3 = &word_8F50;
    REPEAT(5 + 1)  /* next instruction */
    *AR3++ = 0;
    sub_11C37();
    sub_10C6A();
    word_8F5A = 0;
    word_8F3A = 0;
    word_8F50 = 0;
    word_8F3E = 0;
    SP += 1;
    return;
}

/* @@ 0x00011E9A sub_11E9A | 54B | lifted | callers(2): sub_11ED0, sub_133B3 */
void sub_11E9A(void)
{
    PUSH(XAR5);
    XAR5 = &word_8AE4;
    XAR3 = AR5;
    || REPEAT(0x26 + 1)  /* next instruction */
    *AR3++ = *AR0++;
    XAR1 = AR5;
    XAR0 = AR5;
    AR1 += 0x26;
    sub_116BE();
    AC0 = T0;
    AC0 = ~AC0;
    AC1 = AC0 & 0xff;
    *(AR5 + 0x27) = AC1;
    AR1 = BFXTR(0xff00, AC0);
    *(AR5 + 0x28) = AR1;
    XAR5 = POP();
    return;
}

/* @@ 0x00011ED0 sub_11ED0 | 87B | lifted | callers(1): sub_1638A */
void sub_11ED0(void)
{
    SP += -1;
    word_8F5C = 0x278;
    word_8F5E = 1;
    word_8F60 = 3;
    word_8F62 = 5;
    word_8F64 = 2;
    XAR3 = &word_8AE4;
    REPEAT(0x3b + 1)  /* next instruction */
    *AR3++ = 0;
    XAR0 = &word_A37A;
    sub_11E9A();
    word_8B5A = 0xff;
    XAR3 = &word_8B5C;
    REPEAT(0x187 + 1)  /* next instruction */
    *AR3++ = 0;
    XAR3 = &word_8E8A;
    REPEAT(0x59 + 1)  /* next instruction */
    *AR3++ = 0;
    SP += 1;
    return;
}

/* @@ 0x00011F27 sub_11F27 | 7B | lifted | callers(1): sub_133B3 */
void sub_11F27(void)
{
    word_8E78 = T0;
    return;
}

/* @@ 0x00011F2E sub_11F2E | 7B | lifted | callers(1): sub_133B3 */
void sub_11F2E(void)
{
    word_8B5A = T0;
    return;
}

/* @@ 0x00011F35 sub_11F35 | 23B | lifted | callers(1): sub_133B3 */
void sub_11F35(void)
{
    BRC0 = 4;
    XAR3 = &word_8F5C;
    BLOCK_REPEAT(BRC + 1, loc_11F48)  /* loop through loc_11F48 */
    AC0 = *AR0++;
    AC0 = (ulong)AC0 << 8;
    AC0 = AC0 | *AR0++;
loc_11F48:
    *AR3++ = AC0;
    return;
}

/* @@ 0x00011F4C sub_11F4C | 322B | lifted | callers(7): sub_1208E, sub_1219D, sub_122C5, sub_12737, sub_12A5F */
void sub_11F4C(void)
{
    SP += -1;
    AC0 = T0;
    AR3 = T1 & 0xff;
    AR2 = 8;
    AR1 = AR3 - 1;
    TC1 = ((uint)AR2 >= AR1);
    if (TC1) goto loc_11F70;
    AR2 = 7;
    AR1 = AR3 - 0xf8;
    TC1 = ((uint)AR2 >= AR1);
    if (TC1) goto loc_11F89;
    goto loc_1207C;
loc_11F70:
    AR1 = AR3 - 1;
    AC1 = (0 << 16);
    || AR1 = (ulong)AR1 << 1;
    AC1 = AC1 | 0x53a6;
    AC2 = AR1;
    AC1 += AC2;
    XAR3 = AC1;
    AC1 = dbl(*AR3);
    goto (*AC1);
loc_11F89:
    AR1 = AR3 - 0xf8;
    AC1 = (0 << 16);
    || AR1 = (ulong)AR1 << 1;
    AC1 = AC1 | 0x53b8;
    AC2 = AR1;
    AC1 += AC2;
    XAR3 = AC1;
    AC1 = dbl(*AR3);
    goto (*AC1);
    AC1 = T0;
    AC0 = AC1 | 0;
    AC1 = 5;
    || AC0 += (AC1 << 1);
    sub_1991B();
    goto loc_1207C;
    AC0 = AC0 >> 1;
    goto loc_1207C;
    AC1 = AC0L;
    AC0 = AC1 | 0;
    AC1 = 0xe;
    || AC0 += (AC1 << 2);
    sub_1991B();
    goto loc_1207C;
    AC0 = AC0 >> 2;
    goto loc_1207C;
    AC1 = 0xb;
    || AC0 = AC0 << 1;
    sub_1991B();
    goto loc_1207C;
    AC0 = AC0 >> 4;
    goto loc_1207C;
    AC1 = 0xb;
    sub_1991B();
    goto loc_1207C;
    AC1 = 5;
    || AC0 = AC0 << 2;
    sub_1991B();
    goto loc_1207C;
    AC0 = AC0 << 2;
    goto loc_1207C;
    AC1 = AC0L;
    AC0 = AC1 | 0;
    AC0 += (AC1 << 3);
    AC1 = AC0 >> 1;
    AC1 = (ulong)AC1 >> 30;
    AC1 += AC0;
    AC0 = AC1 >> 2;
    goto loc_1207C;
    AC1 = AC0L;
    AC0 = AC1 | 0;
    AC1 = 5;
    || AC0 += (AC1 << 3);
    sub_1991B();
    goto loc_1207C;
    AC1 = AC0L;
    AC0 = AC1 | 0;
    AC0 += (AC1 << 2);
    AC1 = AC0 >> 1;
    AC1 = (ulong)AC1 >> 30;
    AC1 += AC0;
    AC0 = AC1 >> 2;
    goto loc_1207C;
    AC0 = AC0L;
    AC1 = AC0 << 3;
    AC1 -= AC0;
    AC0 = (ulong)AC1 >> 31;
    AC0 += AC1;
    AC0 = AC0 >> 1;
    goto loc_1207C;
    AC1 = 5;
    || AC0 = AC0 << 4;
    sub_1991B();
    goto loc_1207C;
    AC0 = AC0L;
    AC1 = AC0 | 0;
    AC1 += (AC0 << 2);
    AC0 = (ulong)AC1 >> 31;
    AC0 += AC1;
    AC0 = AC0 >> 1;
    goto loc_1207C;
    AC0 = (ulong)AC0 << 1;
    goto loc_1207C;
    AC1 = AC0L;
    AC0 = AC1 << 3;
    AC1 = 5;
    || AC0 -= AC1;
    sub_1991B();
loc_1207C:
    AC1 = -0x8000;
    AC0 = max(AC1, AC0);
    AC1 = 0x7fff;
    AC1 = min(AC0, AC1);
    T0 = AC1;
    SP += 1;
    return;
}

/* @@ 0x0001208E sub_1208E | 14B | lifted | callers(1): sub_14515 */
void sub_1208E(void)
{
    SP += -1;
    T1 = word_941A;
    sub_11F4C();
    SP += 1;
    return;
}

/* @@ 0x0001209C sub_1209C | 12B | lifted | callers(1): sub_133B3 */
void sub_1209C(void)
{
    word_9418 = T0;
    word_941A = T1;
    return;
}

/* @@ 0x000120A8 sub_120A8 | 169B | lifted | callers(1): sub_133B3 */
void sub_120A8(void)
{
    AC3 = T0;
    AC1 = T1;
    AC0 = (0 << 16);
    AC2 = AC3 & 3;
    AC0 = AC0 | 0x49f4;
    AC2 = (ulong)AC2 << 1;
    AC0 += AC2;
    XAR3 = AC0;
    XAR3 = dbl(*AR3);
    dbl(dword_9420) = XAR3;
    AR1 = BFXTR(0xfffc, AC3);
    AC0 = (0 << 16);
    AC2 = AR1 & 3;
    AC0 = AC0 | 0x49fa;
    AC2 = (ulong)AC2 << 1;
    AC0 += AC2;
    XAR3 = AC0;
    XAR3 = dbl(*AR3);
    dbl(dword_9424) = XAR3;
    AC0 = (0 << 16);
    AC2 = AC1 & 3;
    AC0 = AC0 | 0x4a00;
    AC2 = (ulong)AC2 << 1;
    AC0 += AC2;
    XAR3 = AC0;
    XAR3 = dbl(*AR3);
    dbl(dword_9428) = XAR3;
    AC0 = (0 << 16);
    AR1 = BFXTR(0xfffc, AC1);
    AC0 = AC0 | 0x4a06;
    AC2 = AR1 & 3;
    AC2 = (ulong)AC2 << 1;
    AC0 += AC2;
    XAR3 = AC0;
    XAR3 = dbl(*AR3);
    dbl(dword_942C) = XAR3;
    AR1 = BFXTR(0x10, AC1);
    word_9430 = AR1;
    AR1 = BFXTR(0x20, AC1);
    word_9432 = AR1;
    AC0 = (0 << 16);
    AC1 = AC1 & 0x1f;
    AC0 = AC0 | 0x51e4;
    AC0 += AC1;
    XAR3 = AC0;
    AR1 = *AR3;
    word_9434 = AR1;
    XAR3 = &word_303B0;
    REPEAT(0xb + 1)  /* next instruction */
    *AR3++ = 0;
    return;
}

/* @@ 0x00012151 sub_12151 | 12B | lifted | callers(1): sub_133B3 */
void sub_12151(void)
{
    word_941C = T0;
    word_941E = T1;
    return;
}

/* @@ 0x0001215D sub_1215D | 64B | lifted | callers(1): sub_14B17 */
void sub_1215D(void)
{
    SP += -1;
    word_30714 += 1;
    AR2 = 0x50;
    AR1 = word_30714;
    TC1 = ((uint)AR1 < AR2);
    if (TC1) goto loc_12199;
    word_30714 = 0;
    XAR0 = &word_305C4;
    word_30710 = 0;
    XAR3 = AR0;
    || REPEAT(0x9f + 1)  /* next instruction */
    *AR3++ = 0;
    T0 = word_30710;
    sub_13B17();
loc_12199:
    SP += 1;
    return;
}

/* @@ 0x0001219D sub_1219D | 185B | lifted | callers(3): sub_12737, sub_12A5F, sub_12B3D */
void sub_1219D(void)
{
    PUSH(T2);
    TC1 = (word_944E == 1);
    if (TC1) T0 = 0;
    AR1 = 0xa0;
    T2 = word_30712;
    TC1 = ((uint)T2 < AR1);
    if (!TC1) T2 = 0;
    T1 = word_9418;
    sub_11F4C();
    AR2 = word_30710;
    AR1 = abs(T0);
    TC1 = (AR2 >= AR1);
    if (!TC1)  /* next instruction */
    word_30710 = AR1;
    XAR0 = &word_30000;
    AC1 = T2 & 0xffff;
    AC0 = XAR0;
    AC0 += AC1;
    XAR3 = AC0;
    AC1 = T0 & 0xff;
    *(AR3 + 0x2e2) = AC1;
    T2 += 1;
    AC0 = XAR0;
    AC1 = T2 & 0xffff;
    AC0 += AC1;
    XAR3 = AC0;
    AC1 = T0;
    AC1 = AC1 >> 8;
    AC1 = AC1 & 0xff;
    *(AR3 + 0x2e2) = AC1;
    AR1 = 0xa0;
    T2 += 1;
    TC1 = ((uint)T2 < AR1);
    if (TC1) goto loc_12247;
    XAR3 = &word_A448;
    AR2 = word_30710;
    T2 = 0;
    BRC0 = 0x1b;
    BLOCK_REPEAT(BRC + 1, loc_1222E)  /* loop through loc_1222E */
    || AR4 = 0;
    AR1 = *AR3;
    TC1 = (AR2 < AR1);
    if (TC1) goto loc_12232;
loc_1222E:
    AR3++;
    || AR4 += 1;
loc_12232:
    word_30710 = AR4;
    AR0 += 0x2e2;
    T0 = AR4;
    sub_13B17();
    word_30710 = 0;
loc_12247:
    word_30712 = T2;
    word_30714 = 0;
    T2 = POP();
    return;
}

/* @@ 0x00012256 sub_12256 | 25B | lifted | callers(1): sub_133B3 */
void sub_12256(void)
{
    SP += -1;
    XAR3 = &word_305C4;
    REPEAT(0xab + 1)  /* next instruction */
    *AR3++ = 0;
    sub_1463B();
    sub_14B09();
    SP += 1;
    return;
}

/* @@ 0x0001226F sub_1226F | 28B | lifted | callers(1): sub_133B3 */
void sub_1226F(void)
{
    SP += -1;
    AR1 = word_9458;
    if (AR1 != 0) goto loc_12287;
    AR1 = word_943E;
    if (AR1 == 0) goto loc_12287;
    sub_14401();
    sub_1463B();
loc_12287:
    SP += 1;
    return;
}

/* @@ 0x0001228B sub_1228B | 45B | lifted | callers(1): sub_133B3 */
void sub_1228B(void)
{
    SP += -1;
    AR1 = word_9458;
    if (AR1 != 0) goto loc_122B4;
    AR1 = word_943E;
    if (AR1 == 0) goto loc_122B4;
    XAR3 = &word_305C4;
    REPEAT(0xab + 1)  /* next instruction */
    *AR3++ = 0;
    sub_1432E();
    sub_1463B();
    sub_14B09();
loc_122B4:
    SP += 1;
    return;
}

/* @@ 0x000122B8 sub_122B8 | 13B | lifted | callers(1): sub_1638A */
void sub_122B8(void)
{
    XAR3 = &word_9418;
    REPEAT(3 + 1)  /* next instruction */
    *AR3++ = 0;
    return;
}

/* @@ 0x000122C5 sub_122C5 | 201B | lifted | callers(1): sub_133B3 */
void sub_122C5(void)
{
    PUSH(T2);
    PUSH(T3);
    PUSH(XAR5);
    PUSH(XAR6);
    PUSH(XAR7);
    XAR5 = AR0;
    AR1 = 0x19;
    T2 = word_316BE;
    TC1 = ((uint)T2 < AR1);
    if (!TC1) T2 = 0;
    AC0 = T2 & 0xffff;
    AC1 = AC0 << 4;
    AR6 = word_941A;
    AC1 += (AC0 << 6);
    AC0 = (1 << 16);
    AC0 = AC0 | 0x838e;
    T3 = 0x50;
    || AC0 += AC1;
    XAR7 = AC0;
loc_12303:
    T0 = uns(low_byte(*AR5++));
    AC0 = *AR5++;
    AC0 = (ulong)AC0 << 8;
    T0 |= AC0;
    T1 = AR6;
    sub_11F4C();
    *AR7++ = T0;
    T3 -= 1;
    if (T3 != 0) goto loc_12303;
    AR1 = 0x19;
    T2 += 1;
    TC1 = ((uint)T2 < AR1);
    if (!TC1) T2 = 0;
    AR2 = word_316C0;
    TC1 = ((uint)AR2 < T2);
    if (TC1) goto loc_1234C;
    TC1 = ((uint)T2 >= AR2);
    if (TC1) goto loc_1237D;
    AR1 = T2;
    AR2 = 0xf;
    || AR1 -= AR2;
    AR1 += 0x19;
    TC1 = ((uint)AR2 >= AR1);
    if (TC1) goto loc_12359;
    goto loc_12369;
loc_1234C:
    AR1 = T2;
    AR2 = 0xf;
    || AR1 -= AR2;
    TC1 = ((uint)AR2 < AR1);
    if (TC1) goto loc_12369;
loc_12359:
    AR2 = 0xa;
    TC1 = ((uint)AR1 < AR2);
    if (!TC1)  /* next instruction */
    word_316BC = 1;
    goto loc_1237D;
loc_12369:
    INTM = 1;
    AR1 = IOPORT[0x1c0a];
    AR1 &= ~(1 << SP[0xc]);
    IOPORT[0x1c0a] = AR1;
    INTM = 0;
loc_1237D:
    word_316BE = T2;
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T3 = POP();
    T2 = POP();
    return;
}

/* @@ 0x0001238E sub_1238E | 105B | lifted | callers(1): sub_12737 */
void sub_1238E(void)
{
    AR2 = word_316C6;
    AR1 = word_316C2;
    AR3 = 0x50;
    TC1 = ((uint)AR2 < AR3);
    if (!TC1) AR2 = 0;
    AR3 = 0x19;
    TC1 = ((uint)AR1 < AR3);
    if (!TC1) AR1 = 0;
    AC0 = AR1 & 0xffff;
    AC1 = AC0 << 4;
    AC1 += (AC0 << 6);
    AC0 = AR2 & 0xffff;
    AC0 = (1 << 16);
    || AC1 += AC0;
    AC0 = AC0 | 0x838e;
    AC0 += AC1;
    XAR3 = AC0;
    T0 = *AR3;
    AR3 = 0x50;
    AR2 += 1;
    TC1 = ((uint)AR2 < AR3);
    if (TC1) goto loc_123EB;
    AR2 = 0;
    AR3 = 0x19;
    AR1 += 1;
    TC1 = ((uint)AR1 < AR3);
    if (!TC1) AR1 = 0;
loc_123EB:
    word_316C6 = AR2;
    word_316C2 = AR1;
    return;
}

/* @@ 0x000123F7 sub_123F7 | 105B | lifted | callers(1): sub_14CF8 */
void sub_123F7(void)
{
    AR2 = word_316C0;
    AR1 = word_316C4;
    AR3 = 0x19;
    TC1 = ((uint)AR2 < AR3);
    if (!TC1) AR2 = 0;
    AR3 = 0x50;
    TC1 = ((uint)AR1 < AR3);
    if (!TC1) AR1 = 0;
    AC0 = AR2 & 0xffff;
    AC1 = AC0 << 4;
    AC1 += (AC0 << 6);
    AC0 = AR1 & 0xffff;
    AC0 = (1 << 16);
    || AC1 += AC0;
    AC0 = AC0 | 0x838e;
    AC0 += AC1;
    XAR3 = AC0;
    T0 = *AR3;
    AR3 = 0x50;
    AR1 += 1;
    TC1 = ((uint)AR1 < AR3);
    if (TC1) goto loc_12459;
    AR1 = 0x19;
    AR2 += 1;
    TC1 = ((uint)AR2 < AR1);
    if (!TC1) AR2 = 0;
    word_316C0 = AR2;
    AR1 = 0;
loc_12459:
    word_316C4 = AR1;
    return;
}

/* @@ 0x00012460 sub_12460 | 34B | lifted | callers(1): sub_133B3 */
void sub_12460(void)
{
    XAR3 = &word_3071C;
    REPEAT(0x7d8 + 1)  /* next instruction */
    *AR3++ = 0;
    INTM = 1;
    AR1 = IOPORT[0x1c0a];
    AR1 |= 1 << SP[0xc];
    IOPORT[0x1c0a] = AR1;
    INTM = 0;
    return;
}

/* @@ 0x00012482 sub_12482 | 89B | lifted | callers(1): sub_14CF8 */
void sub_12482(void)
{
    AR1 = word_316BC;
    if (AR1 == 0) goto locret_124D9;
    AR1 = word_316BE;
    AR2 = word_316C0;
    TC1 = ((uint)AR2 < AR1);
    if (TC1) goto loc_124B2;
    TC1 = ((uint)AR1 >= AR2);
    if (TC1) goto loc_124BF;
    AR2 = 0xa;
    || AR1 -= AR2;
    AR1 += 0x19;
    TC1 = ((uint)AR1 < AR2);
    if (TC1) goto loc_124BD;
    goto locret_124D9;
loc_124B2:
    AR1 -= AR2;
    AR2 = 0xa;
    TC1 = ((uint)AR1 >= AR2);
    if (TC1) goto locret_124D9;
loc_124BD:
    if (AR1 != 0) goto loc_124C5;
loc_124BF:
    word_316BC = 0;
loc_124C5:
    INTM = 1;
    AR1 = IOPORT[0x1c0a];
    AR1 |= 1 << SP[0xc];
    IOPORT[0x1c0a] = AR1;
    INTM = 0;
locret_124D9:
    return;
}

/* @@ 0x000124DB sub_124DB | 30B | lifted | callers(1): sub_12737 */
void sub_124DB(void)
{
    T0 = 0;
    AR1 = word_316BC;
    if (AR1 == 0) goto locret_124F7;
    AR1 = word_316C2;
    AR2 = word_316BE;
    TC1 = ((uint)AR2 == AR1);
    if (!TC1) T0 = 1;
locret_124F7:
    return;
}

/* @@ 0x000124F9 sub_124F9 | 30B | lifted | callers(1): sub_14CF8 */
void sub_124F9(void)
{
    T0 = 0;
    AR1 = word_316BC;
    if (AR1 == 0) goto locret_12515;
    AR1 = word_316C0;
    AR2 = word_316BE;
    TC1 = ((uint)AR2 == AR1);
    if (!TC1) T0 = 1;
locret_12515:
    return;
}

/* @@ 0x00012517 sub_12517 | 49B | lifted | callers(1): sub_133B3 */
void sub_12517(void)
{
    SP += -1;
    INTM = 1;
    AR1 = IOPORT[0x1c0a];
    AR1 &= ~(1 << SP[0xc]);
    IOPORT[0x1c0a] = AR1;
    INTM = 0;
    AR1 = word_9458;
    if (AR1 != 0) goto loc_12538;
    sub_14466();
loc_12538:
    XAR3 = &word_3071C;
    REPEAT(0x7d8 + 1)  /* next instruction */
    *AR3++ = 0;
    SP += 1;
    return;
}

/* @@ 0x00012548 sub_12548 | 152B | lifted | callers(1): sub_133B3 */
void sub_12548(void)
{
    INTM = 1;
    AR1 = IOPORT[0x1c0a];
    AR1 &= ~(1 << SP[0xc]);
    IOPORT[0x1c0a] = AR1;
    INTM = 0;
    AR2 = 0xd4;
    AR1 = word_316CA;
    TC1 = ((uint)AR1 < AR2);
    if (!TC1) AR1 = 0;
    AC0 = AR1 & 0xffff;
    AC1 = AC0 | 0;
    AC1 += (AC0 << 1);
    AC0 = (1 << 16);
    AC0 = AC0 | 0x838e;
    AC0 += AC1;
    || BRC0 = 2;
    XAR3 = AC0;
    || BLOCK_REPEAT(BRC + 1, loc_12592)  /* loop through loc_12592 */
    AC0 = *AR0++;
    AC0 = (ulong)AC0 << 8;
    AR2 = uns(low_byte(*AR0++));
    AR2 |= AC0;
loc_12592:
    *AR3++ = AR2;
    AR2 = 0xd4;
    AR1 += 1;
    TC1 = ((uint)AR1 < AR2);
    if (!TC1) AR1 = 0;
    AR2 = word_316CC;
    TC1 = ((uint)AR2 < AR1);
    if (TC1) goto loc_125C7;
    TC1 = ((uint)AR1 >= AR2);
    if (TC1) goto loc_125D9;
    AR3 = AR1;
    AR3 -= AR2;
    AR2 = AR3 + 0xd4;
    AR3 = 2;
    TC1 = ((uint)AR2 >= AR3);
    if (TC1) goto loc_125D3;
    goto loc_125D9;
loc_125C7:
    AR3 = AR1;
    AR2 = 2;
    || AR3 -= AR2;
    TC1 = ((uint)AR3 < AR2);
    if (TC1) goto loc_125D9;
loc_125D3:
    word_316C8 = 1;
loc_125D9:
    word_316CA = AR1;
    return;
}

/* @@ 0x000125E0 sub_125E0 | 56B | lifted | callers(1): sub_156C5 */
void sub_125E0(void)
{
    AR2 = 0xd4;
    AR1 = word_316CC;
    TC1 = ((uint)AR1 < AR2);
    if (!TC1) AR1 = 0;
    AC0 = AR1 & 0xffff;
    AC1 = AC0 | 0;
    AC1 += (AC0 << 1);
    AC0 = (1 << 16);
    AC0 = AC0 | 0x838e;
    AC0 += AC1;
    XAR0 = AC0;
    AR1 += 1;
    TC1 = ((uint)AR1 < AR2);
    if (!TC1) AR1 = 0;
    word_316CC = AR1;
    return;
}

/* @@ 0x00012618 sub_12618 | 46B | lifted | callers(1): sub_133B3 */
void sub_12618(void)
{
    SP += -1;
    XAR3 = &word_3071C;
    REPEAT(0x7d8 + 1)  /* next instruction */
    *AR3++ = 0;
    sub_14E58();
    sub_14425();
    INTM = 1;
    AR1 = IOPORT[0x1c0a];
    AR1 |= 1 << SP[0xc];
    IOPORT[0x1c0a] = AR1;
    INTM = 0;
    SP += 1;
    return;
}

/* @@ 0x00012646 sub_12646 | 111B | lifted | callers(1): sub_156C5 */
void sub_12646(void)
{
    AR1 = word_316C8;
    if (AR1 == 0) goto loc_1269F;
    AR1 = word_316CA;
    AR2 = word_316CC;
    TC1 = ((uint)AR2 < AR1);
    if (TC1) goto loc_12676;
    TC1 = ((uint)AR1 >= AR2);
    if (TC1) goto loc_12683;
    AR2 = 2;
    || AR1 -= AR2;
    AR1 += 0xd4;
    TC1 = ((uint)AR2 >= AR1);
    if (TC1) goto loc_12681;
    goto locret_126B3;
loc_12676:
    AR1 -= AR2;
    AR2 = 2;
    TC1 = ((uint)AR2 < AR1);
    if (TC1) goto locret_126B3;
loc_12681:
    if (AR1 != 0) goto loc_12689;
loc_12683:
    word_316C8 = 0;
loc_12689:
    INTM = 1;
    AR1 = IOPORT[0x1c0a];
    AR1 |= 1 << SP[0xc];
    IOPORT[0x1c0a] = AR1;
    INTM = 0;
    goto locret_126B3;
loc_1269F:
    INTM = 1;
    AR1 = IOPORT[0x1c0a];
    AR1 |= 1 << SP[0xc];
    IOPORT[0x1c0a] = AR1;
    INTM = 0;
locret_126B3:
    return;
}

/* @@ 0x000126B5 sub_126B5 | 30B | lifted | callers(1): sub_156C5 */
void sub_126B5(void)
{
    T0 = 0;
    AR1 = word_316C8;
    if (AR1 == 0) goto locret_126D1;
    AR1 = word_316CC;
    AR2 = word_316CA;
    TC1 = ((uint)AR2 == AR1);
    if (!TC1) T0 = 1;
locret_126D1:
    return;
}

/* @@ 0x000126D3 sub_126D3 | 100B | lifted | callers(4): sub_12737, sub_12A5F, sub_12B3D, sub_12D5C */
void sub_126D3(void)
{
    SP += -1;
    AC0 = T0;
    AC2 = AC0 << 14;
    if (T1 == 0) goto loc_1272E;
    AR3 = T1 - 1;
    BRC0 = AR3;
    BLOCK_REPEAT(BRC + 1, loc_1272C)  /* loop through loc_1272C */
    AC0 = *AR0++;
    AC1 = dbl(*AR2++);
    sub_19A50();
    AC2 -= AC0;
    AC0 = *AR0++;
    AC1 = dbl(*AR2--);
    sub_19A50();
    AC2 -= AC0;
    AC3 = AC2 >> 14;
    AC0 = *AR0++;
    AC1 = dbl(*AR2++);
    sub_19A50();
    AC2 = AC0 | 0;
    AC0 = dbl(*AR2);
    dbl(*(AR2 + -2)) = AC0;
    AC0 = *AR0++;
    AC1 = dbl(*AR2++);
    sub_19A50();
    AC2 += AC0;
    dbl(*(AR2 + -2)) = AC3;
    AC0 = *AR0++;
    || AC1 = AC3 | 0;
    sub_19A50();
loc_1272C:
    AC2 += AC0;
loc_1272E:
    AC0 = AC2 >> 14;
    *AR1 = AC0;
    SP += 1;
    return;
}

/* @@ 0x00012737 sub_12737 | 551B | lifted | callers(1): sub_149C0 */
void sub_12737(void)
{
    PUSH(T2);
    PUSH(T3);
    PUSH(XAR5);
    SP += -8;
    XAR2 = XSP;
    XAR1 = &word_A064;
    T1 = 0x5b;
    XAR5 = &word_30000;
    XAR3 = AR5;
    AR3 += 0x172;
    AR2++;
    || T0 = 6;
    sub_A654();
    T1 = word_941E;
    T0 = SP[0x1];
    sub_11F4C();
    T3 = T0;
    AR1 = word_3195E;
    if (AR1 == 0)  /* next instruction */
    word_3195E = 0x64;
    T2 = word_3195E;
    HI(AC0) = T3;
    AC1 = 0x64;
    || AC0 = T2 * AC0;
    sub_1991B();
    T0 = AC0;
    AR2 = 0x1b7a;
    || AR1 = abs(T0);
    TC1 = (AR1 >= AR2);
    if (TC1) goto loc_127EA;
    AR1 = word_3195A;
    if (AR1 == 0) goto loc_127FD;
    AR1 = 0x1b79;
    || AR2 = abs(T3);
    TC1 = (AR2 >= AR1);
    if (TC1) goto loc_127FD;
    AR2 = 0xf0;
    AR1 = word_3195C;
    TC1 = ((uint)AR1 < AR2);
    if (TC1) goto loc_127E1;
    AR1 = T2 + 1;
    word_3195E = AR1;
    AR2 = 0x64;
    TC1 = (AR1 < AR2);
    if (!TC1)  /* next instruction */
    word_3195E = 0;
    if (!TC1)  /* next instruction */
    word_3195A = 0;
    goto loc_127FD;
loc_127E1:
    word_3195C += 1;
    goto loc_127FD;
loc_127EA:
    word_3195A = 1;
    word_3195C = 0;
    word_3195E += -2;
loc_127FD:
    T1 = 4;
    sub_11F4C();
    T2 = T0;
    AC0 = T2;
    AR1 = BFXTR(0x8000, AC0);
    AR1 += T2;
    AR1 = AR1 >> 1;
    AC0 = AR1;
    AR1 = word_9458;
    if (AR1 == 0) goto loc_12836;
    AR1 = word_9442;
    if (AR1 == 0) goto loc_12836;
    AR1 = word_9444;
    if (AR1 == 0) goto loc_12836;
    sub_124DB();
    if (T0 == 0) goto loc_12836;
    sub_1238E();
    AC0 = T0;
    AC1 = AC0 << 1;
    T2 = AC1;
loc_12836:
    AR1 = word_9440;
    if (AR1 == 0) goto loc_12851;
    AR1 = word_9444;
    if (AR1 == 0) goto loc_12851;
    AR1 = word_943E;
    if (AR1 == 0) goto loc_12851;
    T0 = AC0;
    sub_1219D();
loc_12851:
    AR1 = word_9458;
    AR2 = word_943C;
    if (AR2 != 0) goto loc_128A6;
    if (AR1 == 0) goto loc_12954;
    AR2 = 0x140;
    AR1 = word_3194E;
    TC1 = ((uint)AR1 < AR2);
    if (!TC1) AR1 = 0;
    AC0 = XAR5;
    AC1 = AR1 & 0xffff;
    AC0 += AC1;
    XAR3 = AC0;
    *(AR3 + 0xb67) = T2;
    AR1 += 1;
    TC1 = ((uint)AR1 >= AR2);
    if (TC1) goto loc_1289C;
    AR2 = 0xa0;
    TC1 = ((uint)AR1 < AR2);
    if (!TC1)  /* next instruction */
    word_31952 = 1;
    goto loc_1289E;
loc_1289C:
    AR1 = 0;
loc_1289E:
    word_3194E = AR1;
    goto loc_12954;
loc_128A6:
    SP[0x0] = T2;
    if (AR1 != 0) goto loc_128C6;
    AR1 = word_9440;
    if (AR1 == 0) goto loc_12954;
    AR1 = word_9444;
    if (AR1 != 0) goto loc_12954;
    AR1 = word_943E;
    if (AR1 == 0) goto loc_12954;
loc_128C6:
    TC1 = (word_9450 == 1);
    if (TC1) SP[0x0] = 0;
    AC0 = SP[0x0];
    AC0 = AC0 >> 2;
    SP[0x0] = AC0;
    XAR2 = AR5;
    XAR1 = XSP;
    XAR0 = dbl(dword_9424);
    T0 = AC0;
    || T1 = 1;
    AR2 += 0x1e4;
    sub_126D3();
    AC0 = (SP[0x0] << 2);
    SP[0x0] = AC0;
    XAR3 = &word_A61C;
    AC0 = XAR3;
    XAR3 = dbl(dword_9424);
    AC1 = XAR3;
    TC1 = ((uint)AC1 == AC0);
    if (TC1) goto loc_12913;
    T0 = SP[0x0];
    || T1 = 6;
    sub_11F4C();
    SP[0x0] = T0;
loc_12913:
    XAR3 = dbl(dword_9420);
    AC0 = XAR3;
    AC2 = AC0 | 0;
    XAR3 = &word_A56E;
    AC1 = XAR3;
    TC1 = ((uint)AC2 == AC1);
    T1 = 3;
    if (TC1) T1 = 2;
    AC1 = SP[0x0];
    AC1 = AC1 >> 3;
    SP[0x0] = AC1;
    XAR1 = XSP;
    AR5 += 0x1d8;
    XAR2 = AR5;
    || T0 = AC1;
    XAR0 = AC0;
    sub_126D3();
    AC0 = (SP[0x0] << 3);
    SP[0x0] = AC0;
    T0 = AC0;
    sub_143A1();
loc_12954:
    SP += 8;
    XAR5 = POP();
    T3 = POP();
    T2 = POP();
    return;
}

/* @@ 0x0001295E sub_1295E | 53B | lifted | callers(1): sub_1619A */
void sub_1295E(void)
{
    XAR3 = &word_30000;
    XAR2 = AR3;
    AR2 += 0x172;
    REPEAT(0x5c + 1)  /* next instruction */
    *AR2++ = 0;
    XAR2 = AR3;
    AR2 += 0xcad;
    REPEAT(2 + 1)  /* next instruction */
    *AR2++ = 0;
    XAR2 = AR3;
    AR2 += 0x1d8;
    REPEAT(0xb + 1)  /* next instruction */
    *AR2++ = 0;
    AR3 += 0x1e4;
    REPEAT(3 + 1)  /* next instruction */
    *AR3++ = 0;
    return;
}

/* @@ 0x00012993 sub_12993 | 7B | lifted | callers(1): isr_PROG0_I2S0_TX */
void sub_12993(void)
{
    T0 = word_31954;
    return;
}

/* @@ 0x0001299A sub_1299A | 8B | lifted | callers(1): sub_1623F */
void sub_1299A(void)
{
    word_31954 = 1;
    return;
}

/* @@ 0x000129A2 sub_129A2 | 26B | lifted | callers(1): sub_1469B */
void sub_129A2(void)
{
    XAR3 = &word_30000;
    XAR2 = AR3;
    AR2 += 0xb67;
    REPEAT(0x144 + 1)  /* next instruction */
    *AR2++ = 0;
    REPEAT(0x85 + 1)  /* next instruction */
    *AR3++ = 0;
    return;
}

/* @@ 0x000129BC sub_129BC | 38B | lifted | callers(1): sub_1473C */
void sub_129BC(void)
{
    T0 = 0;
    AR1 = word_31952;
    if (AR1 == 0) goto locret_129E0;
    AR1 = word_31954;
    if (AR1 != 0) goto locret_129E0;
    AR1 = word_31950;
    AR2 = word_3194E;
    TC1 = ((uint)AR2 == AR1);
    if (!TC1) T0 = 1;
locret_129E0:
    return;
}

/* @@ 0x000129E2 sub_129E2 | 34B | lifted | callers(1): sub_14AE7 */
void sub_129E2(void)
{
    XAR3 = &word_30000;
    *(AR3 + 0xcac) = 0;
    XAR2 = AR3;
    AR2 += 0x86;
    REPEAT(0x65 + 1)  /* next instruction */
    *AR2++ = 0;
    AR3 += 0x1d0;
    REPEAT(7 + 1)  /* next instruction */
    *AR3++ = 0;
    return;
}

/* @@ 0x00012A04 sub_12A04 | 52B | lifted | callers(1): sub_1473C */
void sub_12A04(void)
{
    AR2 = 0x140;
    AR1 = word_31950;
    TC1 = ((uint)AR1 < AR2);
    if (!TC1) AR1 = 0;
    AC0 = (1 << 16);
    AC0 = AC0 | 0x8b67;
    AC1 = AR1 & 0xffff;
    AC0 += AC1;
    XAR3 = AC0;
    T0 = *AR3;
    AR1 += 1;
    TC1 = ((uint)AR1 < AR2);
    if (!TC1) AR1 = 0;
    word_31950 = AR1;
    return;
}

/* @@ 0x00012A38 sub_12A38 | 39B | lifted | callers(1): sub_1473C */
void sub_12A38(void)
{
    SP += -7;
    XAR3 = XSP;
    XAR2 = AR0;
    || REPEAT(5 + 1)  /* next instruction */
    *AR3++ = T0;
    XAR0 = XSP;
    XAR3 = &word_30000;
    XAR1 = &word_9E94;
    T1 = 0x84;
    T0 = 6;
    sub_A654();
    SP += 7;
    return;
}

/* @@ 0x00012A5F sub_12A5F | 139B | lifted | callers(1): sub_14B17 */
void sub_12A5F(void)
{
    PUSH(XAR5);
    SP += -2;
    SP[0x0] = T0;
    XAR2 = XSP;
    XAR0 = XSP;
    XAR1 = &word_9F9C;
    T1 = 0x64;
    XAR5 = &word_30000;
    XAR3 = AR5;
    AR3 += 0x86;
    AR2++;
    || T0 = 1;
    sub_A6DF();
    AR1 = word_31958;
    if (AR1 != 0) goto loc_12ADD;
    word_31958 = 6;
    AC0 = SP[0x1];
    AC0 = AC0 >> 3;
    SP[0x1] = AC0;
    XAR1 = XSP;
    XAR0 = &word_A55A;
    XAR2 = AR5;
    || T1 = 2;
    AR2 += 0x1d0;
    AR1++;
    || T0 = AC0;
    sub_126D3();
    AC0 = (SP[0x1] << 2);
    T0 = AC0;
    || T1 = 1;
    sub_11F4C();
    SP[0x1] = T0;
    AR1 = word_9440;
    if (AR1 == 0) goto loc_12ADD;
    AR1 = word_9444;
    if (AR1 == 0) goto loc_12ADD;
    AR1 = word_943E;
    if (AR1 != 0) goto loc_12ADD;
    T0 = SP[0x1];
    sub_1219D();
loc_12ADD:
    word_31958 += -1;
    SP += 2;
    XAR5 = POP();
    return;
}

/* @@ 0x00012AEA sub_12AEA | 83B | lifted | callers(1): sub_1638A */
void sub_12AEA(void)
{
    XAR3 = &dword_9420;
    REPEAT(0xb + 1)  /* next instruction */
    *AR3++ = 0;
    XAR3 = dbl(dword_93E8);
    dbl(dword_9420) = XAR3;
    XAR3 = dbl(dword_93F4);
    dbl(dword_9424) = XAR3;
    XAR3 = dbl(dword_9400);
    dbl(dword_9428) = XAR3;
    XAR3 = dbl(dword_940C);
    dbl(dword_942C) = XAR3;
    word_9430 = 0;
    AR1 = word_A3C8;
    word_9434 = AR1;
    word_9432 = 0;
    return;
}

/* @@ 0x00012B3D sub_12B3D | 543B | lifted | callers(1): sub_14CF8 */
void sub_12B3D(void)
{
    PUSH(T2);
    PUSH(T3);
    PUSH(XAR5);
    PUSH(XAR6);
    SP += -3;
    T3 = T0;
    SP[0x0] = T3;
    AR1 = word_9448;
    if (AR1 != 0) goto loc_12CBD;
    AR1 = word_9430;
    if (AR1 == 0) goto loc_12CBD;
    AR1 = SP[0x0];
    SP[0x1] = AR1;
    XAR5 = &word_30000;
    T1 = 0xf8;
    XAR3 = AR5;
    AR3 += 0x2e0;
    T0 = *AR3;
    sub_11F4C();
    AR5 += 0x298;
    BRC0 = 0x47;
    BLOCK_REPEAT(BRC + 1, loc_12B84)  /* loop through loc_12B84 */
    || T2 = T0;
    AR1 = *AR5++;
loc_12B84:
    *AR5 = AR1;
    AR1 = SP[0x1];
    XAR5 = &word_30000;
    *(AR5 + 0x298) = AR1;
    XAR2 = XSP;
    XAR0 = XSP;
    XAR3 = AR5;
    T1 = 0x43;
    AR3 += 0x200;
    XAR1 = &word_A24C;
    AR2++;
    AR0++;
    || T0 = 1;
    sub_A6DF();
    AR1 = SP[0x1];
    AR1 = abs(AR1);
    AR1 -= 0x16d0;
    AC0 = AR1;
    AC0 = AC0 >> 7;
    SP[0x1] = AC0;
    XAR1 = XSP;
    XAR2 = AR5;
    || T1 = 2;
    XAR0 = &word_A546;
    AR2 += 0x1f8;
    AR1++;
    || T0 = AC0;
    sub_126D3();
    AC0 = (SP[0x1] << 7);
    T0 = AC0;
    sub_11F4C();
    SP[0x1] = T0;
    XAR1 = &word_A11A;
    XAR2 = XSP;
    XAR0 = XSP;
    T1 = 0x51;
    XAR3 = AR5;
    AR3 += 0x245;
    AR2++;
    AR0++;
    || T0 = 1;
    sub_A6DF();
    AR6 = T2 + SP[0x1];
    AR1 = word_31964;
    if (AR1 == 0)  /* next instruction */
    word_31964 = 0x64;
    T2 = word_31964;
    HI(AC0) = AR6;
    AC1 = 0x64;
    || AC0 = T2 * AC0;
    sub_1991B();
    AR1 = AC0;
    AR3 = 0x2d86;
    || AR2 = abs(AR1);
    TC1 = (AR3 < AR2);
    if (TC1) goto loc_12C83;
    AR2 = word_31960;
    if (AR2 == 0) goto loc_12C96;
    AR2 = 0x2d86;
    || AR3 = abs(AR6);
    TC1 = (AR3 >= AR2);
    if (TC1) goto loc_12C96;
    AR3 = 0xf0;
    AR2 = word_31962;
    TC1 = ((uint)AR2 < AR3);
    if (TC1) goto loc_12C7A;
    AR2 = T2 + 1;
    word_31964 = AR2;
    AR3 = 0x64;
    TC1 = (AR2 < AR3);
    if (!TC1)  /* next instruction */
    word_31964 = 0;
    if (!TC1)  /* next instruction */
    word_31960 = 0;
    goto loc_12C96;
loc_12C7A:
    word_31962 += 1;
    goto loc_12C96;
loc_12C83:
    word_31960 = 1;
    word_31962 = 0;
    word_31964 += -2;
loc_12C96:
    AC0 = AC0 >> 3;
    SP[0x1] = AC0;
    XAR1 = XSP;
    XAR0 = &word_A5CC;
    XAR2 = AR5;
    || T1 = 1;
    AR2 += 0x1f4;
    AR1++;
    || T0 = AC0;
    sub_126D3();
    AC0 = (SP[0x1] << 3);
    SP[0x1] = AC0;
    AR1 = AC0;
    SP[0x0] = AR1;
loc_12CBD:
    AC0 = SP[0x0];
    AC0 = AC0 >> 3;
    SP[0x0] = AC0;
    XAR4 = &word_30000;
    XAR0 = dbl(dword_9428);
    XAR1 = XSP;
    T1 = 1;
    XAR2 = AR4;
    || T0 = AC0;
    AR2 += 0x1e8;
    sub_126D3();
    AC0 = (SP[0x0] << 19);
    AC0 = AC0 >> 18;
    SP[0x0] = AC0;
    XAR1 = XSP;
    XAR0 = dbl(dword_942C);
    XAR2 = AR4;
    || T0 = AC0;
    AR2 += 0x1ec;
    sub_126D3();
    T1 = word_9434;
    AC0 = (SP[0x0] << 2);
    T0 = AC0;
    sub_11F4C();
    SP[0x0] = T0;
    AR1 = word_9448;
    if (AR1 != 0) SP[0x0] = T3;
    AR2 = word_9438;
    if (AR2 != 0) goto loc_12D4E;
    AR2 = word_9440;
    if (AR2 == 0) goto loc_12D4E;
    AR2 = word_9444;
    if (AR2 == 0) goto loc_12D4E;
    AR2 = word_943E;
    if (AR2 != 0) goto loc_12D4E;
    AR2 = word_9432;
    if (AR2 == 0) T3 = SP[0x0];
    AR1 = AR1 | word_943A;
    if (AR1 != 0) T3 = 0;
    T0 = T3;
    sub_1219D();
loc_12D4E:
    T0 = SP[0x0];
    SP += 3;
    XAR6 = POP();
    XAR5 = POP();
    T3 = POP();
    T2 = POP();
    return;
}

/* @@ 0x00012D5C sub_12D5C | 112B | lifted | callers(1): sub_14CF8 */
void sub_12D5C(void)
{
    PUSH(XAR5);
    PUSH(XAR7);
    SP += -7;
    AC0 = T0;
    XAR7 = AR0;
    || AC0 = AC0 >> 3;
    SP[0x0] = AC0;
    XAR1 = XSP;
    T1 = 1;
    XAR5 = &word_30000;
    XAR0 = &word_A5F4;
    XAR2 = AR5;
    || T0 = AC0;
    AR2 += 0x1f0;
    sub_126D3();
    T1 = word_941C;
    AC0 = (SP[0x0] << 3);
    T0 = AC0;
    sub_11F4C();
    XAR3 = XSP;
    SP[0x0] = T0;
    || BRC0 = 5;
    AR3++;
    || BLOCK_REPEAT(BRC + 1, loc_12DA4)  /* loop through loc_12DA4 */
    AR1 = SP[0x0];
loc_12DA4:
    *AR3++ = AR1;
    XAR3 = AR5;
    XAR0 = XSP;
    XAR2 = AR7;
    XAR1 = &word_9E94;
    T1 = 0x84;
    AR3 += 0xec;
    AR0++;
    || T0 = 6;
    sub_A654();
    SP += 7;
    XAR7 = POP();
    XAR5 = POP();
    return;
}

/* @@ 0x00012DCC sub_12DCC | 150B | lifted | callers(1): sub_1619A */
void sub_12DCC(void)
{
    XAR3 = &word_30000;
    XAR2 = AR3;
    AR2 += 0x1f4;
    REPEAT(3 + 1)  /* next instruction */
    *AR2++ = 0;
    XAR2 = AR3;
    AR2 += 0x200;
    REPEAT(0x44 + 1)  /* next instruction */
    *AR2++ = 0;
    XAR2 = AR3;
    AR2 += 0x1f8;
    REPEAT(7 + 1)  /* next instruction */
    *AR2++ = 0;
    XAR2 = AR3;
    AR2 += 0x245;
    REPEAT(0x52 + 1)  /* next instruction */
    *AR2++ = 0;
    XAR2 = AR3;
    AR2 += 0x298;
    REPEAT(0x48 + 1)  /* next instruction */
    *AR2++ = 0;
    XAR2 = AR3;
    AR2 += 0xcb0;
    REPEAT(2 + 1)  /* next instruction */
    *AR2++ = 0;
    XAR2 = AR3;
    AR2 += 0xec;
    REPEAT(0x85 + 1)  /* next instruction */
    *AR2++ = 0;
    XAR2 = AR3;
    AR2 += 0x1e8;
    REPEAT(3 + 1)  /* next instruction */
    *AR2++ = 0;
    XAR2 = AR3;
    AR2 += 0x1ec;
    REPEAT(3 + 1)  /* next instruction */
    *AR2++ = 0;
    XAR2 = AR3;
    AR2 += 0x1f0;
    REPEAT(3 + 1)  /* next instruction */
    *AR2++ = 0;
    XAR2 = AR3;
    AR2 += 0xb67;
    REPEAT(0x144 + 1)  /* next instruction */
    *AR2++ = 0;
    AR3 += 0x2e2;
    REPEAT(0xab + 1)  /* next instruction */
    *AR3++ = 0;
    return;
}

/* @@ 0x00012E62 sub_12E62 | 10B | lifted | callers(1): sub_16932 */
void sub_12E62(void)
{
    SP += -1;
    sub_16539();
    SP += 1;
    return;
}

/* @@ 0x00012E6C sub_12E6C | 24B | lifted | callers(2): sub_12E84, sub_15A36 */
void sub_12E6C(void)
{
    XAR3 = &word_7E04;
    *(AR3 + 7) = 0xff;
    *(AR3 + 8) = 0xff;
    *(AR3 + 9) = 0xff;
    return;
}

/* @@ 0x00012E84 sub_12E84 | 21B | lifted | callers(2): sub_138F1, sub_1619A */
void sub_12E84(void)
{
    SP += -1;
    XAR3 = &word_7E04;
    REPEAT(0x66f + 1)  /* next instruction */
    *AR3++ = 0;
    sub_12E6C();
    SP += 1;
    return;
}

/* @@ 0x00012E99 sub_12E99 | 35B | lifted | callers(1): sub_12EBC */
void sub_12E99(void)
{
    SP += -1;
    AC0 = (0 << 16);
    AC1 = T0 & 0xffff;
    AC0 = AC0 | 0x5276;
    AC0 += AC1;
    XAR3 = AC0;
    AC0 = *AR3;
    T1 = AC0 & 0xff;
    T0 = BFXTR(0xff00, AC0);
    sub_16437();
    SP += 1;
    return;
}

/* @@ 0x00012EBC sub_12EBC | 1177B | lifted | callers(1): sub_138CF | strings: 1.00-0000; 2.00-0000 */
void sub_12EBC(void)
{
    PUSH(T2);
    PUSH(T3);
    PUSH(XAR5);
    sub_16499();
    if (T0 != 0) goto loc_1334D;
    AR1 = word_8AE0;
    if (AR1 == 0) goto loc_1334D;
    T2 = word_8AD8;
    if (T2 != 0) goto loc_12EE1;
    T2 = word_8AD6;
    goto loc_12EE1;
loc_12EE1:
    AC0 = T2;
    AR1 = AC0;
    || AR2 = 0xa;
    TC1 = ((uint)AR2 >= AR1);
    if (!TC1) goto loc_13316;
    AC0 = (ulong)AC0 << 1;
    AC1 = AC0 & 0xffff;
    AC0 = (0 << 16);
    AC0 = AC0 | 0x53e4;
    AC0 += AC1;
    XAR3 = AC0;
    AC0 = dbl(*AR3);
    goto (*AC0);
    TC1 = (word_8AE0 >> 9) & 1;
    if (!TC1) AR1 = 0;
    if (!TC1) goto loc_13318;
    XAR0 = &word_7E04;
    AR1 = *(AR0 + 0x66e);
    AR1 &= ~(1 << SP[9]);
    *(AR0 + 0x66e) = AR1;
    AR0 += 0x58;
    || T0 = T2;
    sub_12E99();
    AR1 = 1;
    goto loc_13318;
    TC1 = (word_8AE0 >> 8) & 1;
    if (!TC1) goto loc_12F9B;
    XAR3 = &word_7E04;
    AR1 = *(AR3 + 0x66e);
    AR1 &= ~(1 << SP[8]);
    *(AR3 + 0x66e) = AR1;
    XAR0 = AR3;
    AR1 = word_805C;
    XAR2 = AR3;
    AR0 += 0x40;
    AR2 += 0x4c;
    AR4 = 3;
    TC1 = ((uint)AR1 < AR4);
    if (!TC1) AR1 = 0;
    AC0 = AR1 & 0xffff;
    AC1 = AC0 << 2;
    AC1 += (AC0 << 3);
    AC0 = XAR3;
    AC0 += AC1;
    XAR3 = AC0;
    AR3 += 0x107;
    REPEAT(0xb + 1)  /* next instruction */
    *AR2++ = *AR3++;
    AR2 = 3;
    AR1 += 1;
    TC1 = ((uint)AR1 < AR2);
    if (!TC1) AR1 = 0;
    word_805C = AR1;
    T0 = T2;
    sub_12E99();
    goto loc_13318;
    || AR1 = 1;
loc_12F9B:
    AR1 = 0;
    goto loc_13318;
    TC1 = (word_8AE0 >> 7) & 1;
    if (!TC1) AR1 = 0;
    if (!TC1) goto loc_13318;
    XAR0 = &word_7E04;
    AR1 = *(AR0 + 0x66e);
    AR1 &= ~(1 << SP[7]);
    *(AR0 + 0x66e) = AR1;
    AR0 += 0x46;
    || T0 = T2;
    sub_12E99();
    AR1 = 1;
    goto loc_13318;
    T0 = T2;
    XAR3 = &word_7E04;
    TC1 = (*(AR3 + 0x66e) >> 6) & 1;
    if (!TC1) goto loc_1302D;
    AR1 = 8;
    T3 = word_8A70;
    TC1 = ((uint)T3 < AR1);
    if (!TC1) T3 = 0;
    HI(AC0) = T3;
    AC0 = (ulong)AC0 << 0;
    AC1 = 0xa1 * AC0;
    AC0 = XAR3;
    AC0 += AC1;
    XAR3 = AC0;
    AR3 += 0x12d;
    AC0 = XAR3;
    XAR0 = AC0;
    sub_12E99();
    AR1 = 8;
    T3 += 1;
    TC1 = ((uint)T3 < AR1);
    if (!TC1) T3 = 0;
    AR1 = word_8A6E;
    TC1 = ((uint)AR1 != T3);
    if (!TC1)  /* next instruction */
    word_8AE0 &= 0xffbf;
    word_8A70 = T3;
    goto loc_13318;
    || AR1 = 1;
loc_1302D:
    AR1 = 0;
    goto loc_13318;
    TC1 = (word_8AE0 >> 0xe) & 1;
    if (!TC1) AR1 = 0;
    if (!TC1) goto loc_13318;
    XAR0 = &word_7E04;
    AR1 = *(AR0 + 0x66e);
    AR1 &= ~(1 << SP[0xe]);
    *(AR0 + 0x66e) = AR1;
    AR0 += 0x60;
    || T0 = T2;
    sub_12E99();
    AR1 = 1;
    goto loc_13318;
    T0 = T2;
    TC1 = (word_8AE0 >> 5) & 1;
    if (!TC1) AR1 = 0;
    if (!TC1) goto loc_13318;
    XAR2 = &word_7E04;
    AR1 = *(AR2 + 0x66e);
    AR1 &= ~(1 << SP[5]);
    *(AR2 + 0x66e) = AR1;
    XAR3 = AR2;
    AR3 += 8;
    XAR5 = AR3;
    XAR3 = AR2;
    AR3 += 7;
    XAR0 = AR2;
    || BRC0 = 1;
    AR0 += 3;
    AR2 += 2;
    || BLOCK_REPEAT(BRC + 1, loc_130AB)  /* loop through loc_130AB */
    AR4 = *(AR2 += 1);
    AR1 = *(AR3 += 1);
    TC1 = (AR1 != AR4);
    if (TC1) goto loc_130B2;
loc_130AB:
    TC1 = (AR1 != AR4);
    if (!TC1) goto loc_130C0;
loc_130B2:
    XAR2 = AR0;
    XAR3 = AR5;
    || REPEAT(1 + 1)  /* next instruction */
    *AR3++ = *AR2++;
    sub_12E99();
loc_130C0:
    AR1 = 1;
    goto loc_13318;
    T0 = T2;
    TC1 = (word_8AE0 >> 4) & 1;
    if (!TC1) goto loc_13121;
    XAR3 = &word_7E04;
    AR1 = *(AR3 + 0x66e);
    AR1 &= ~(1 << SP[4]);
    *(AR3 + 0x66e) = AR1;
    T3 = word_805C;
    AR1 = 3;
    TC1 = ((uint)T3 < AR1);
    if (!TC1) T3 = 0;
    AC0 = T3 & 0xffff;
    AC1 = AC0 << 2;
    AC1 += (AC0 << 3);
    AC0 = XAR3;
    AC0 += AC1;
    XAR3 = AC0;
    AR3 += 0x107;
    AC0 = XAR3;
    XAR0 = AC0;
    sub_12E99();
    AR1 = 3;
    T3 += 1;
    TC1 = ((uint)T3 < AR1);
    if (!TC1) T3 = 0;
    word_805C = T3;
    goto loc_13318;
    || AR1 = 1;
loc_13121:
    AR1 = 0;
    goto loc_13318;
    TC1 = (word_8AE0 >> 3) & 1;
    if (!TC1) goto loc_13167;
    XAR3 = &word_7E04;
    AR1 = *(AR3 + 0x66e);
    AR1 &= ~(1 << SP[3]);
    word_8AE0 = AR1;
    AR2 = *(AR3 + 7);
    AR1 = *(AR3 + 2);
    TC1 = (AR2 == AR1);
    if (TC1) goto loc_13162;
    XAR0 = AR3;
    AR3 += 7;
    AR0 += 2;
    XAR2 = AR0;
    || REPEAT(0 + 1)  /* next instruction */
    *AR3++ = *AR2++;
    T0 = T2;
    sub_12E99();
loc_13162:
    goto loc_13318;
    || AR1 = 1;
loc_13167:
    AR1 = 0;
    goto loc_13318;
    TC1 = (word_8AE0 >> 2) & 1;
    if (!TC1) AR1 = 0;
    if (!TC1) goto loc_13318;
    XAR0 = &word_7E04;
    AR1 = *(AR0 + 0x66e);
    AR1 &= ~(1 << SP[2]);
    *(AR0 + 0x66e) = AR1;
    AR0 += 0x16;
    || T0 = T2;
    sub_12E99();
    AR1 = 1;
    goto loc_13318;
    T0 = T2;
    TC1 = (word_8AE0 >> 1) & 1;
    if (!TC1) goto loc_1322C;
    XAR3 = &word_7E04;
    TC1 = (*(AR3 + 0x66f) >> 0) & 1;
    if (TC1) goto loc_1320C;
    AR1 = *(AR3 + 0x66e);
    AR1 &= ~(1 << SP[1]);
    *(AR3 + 0x66e) = AR1;
    XAR4 = AR3;
    XAR2 = AR3;
    AR4 += 4;
    AR2 += 5;
    XAR1 = AR3;
    || BRC0 = 1;
    AR1--;
    || BLOCK_REPEAT(BRC + 1, loc_131E2)  /* loop through loc_131E2 */
    T3 = *(AR1 += 1);
    T1 = *(AR4 += 1);
    TC1 = (T1 != T3);
    if (TC1) goto loc_131F1;
loc_131E2:
    TC1 = (T1 != T3);
    if (TC1) goto loc_131F1;
    TC1 = (*(AR3 + 0x66f) >> 1) & 1;
    if (!TC1) goto loc_13227;
loc_131F1:
    REPEAT(1 + 1)  /* next instruction */
    *AR2++ = *AR3++;
    XAR0 = &word_7E04;
    AR1 = *(AR0 + 0x66f);
    AR1 &= ~(1 << SP[1]);
    *(AR0 + 0x66f) = AR1;
    sub_12E99();
    goto loc_13227;
loc_1320C:
    XAR0 = &word_7E04;
    AR1 = *(AR0 + 0x66f);
    AR1 &= ~(1 << SP[0]);
    *(AR0 + 0x66f) = AR1;
    sub_12E99();
    word_7E04 &= 0xfffb;
loc_13227:
    goto loc_13318;
    || AR1 = 1;
loc_1322C:
    AR1 = 0;
    goto loc_13318;
    TC1 = (word_8AE0 >> 0) & 1;
    if (!TC1) AR1 = 0;
    if (!TC1) goto loc_13318;
    XAR5 = &word_7E04;
    AR1 = *(AR5 + 0x66e);
    AR1 &= ~(1 << SP[0]);
    word_8AE0 = AR1;
    XAR3 = &g_dv_dsp_ver_1;
    AR1 = *AR3;
    AC0 = AR1 & 0xf;
    *(AR5 + 0xa) = AC0;
    AR1 = *(AR3 + 3);
    AC0 = *(AR3 + 2);
    AC0 = (ulong)AC0 << 12;
    || AR1 = AR1 & 0xf;
    AR2 = BFXTR(0xff00, AC0);
    AR2 += AR1;
    *(AR5 + 0xb) = AR2;
    AR1 = *(AR3 + 6);
    AC0 = -AR3;
    AC0 = (ulong)AC0 << 12;
    || AR1 = AR1 & 0xf;
    AR2 = BFXTR(0xff00, AC0);
    AR2 += AR1;
    *(AR5 + 0xc) = AR2;
    AR1 = *(AR3 + 8);
    AC0 = *(AR3 + 7);
    AC0 = (ulong)AC0 << 12;
    || AR1 = AR1 & 0xf;
    AR2 = BFXTR(0xff00, AC0);
    AR2 += AR1;
    *(AR5 + 0xd) = AR2;
    XAR3 = &g_dv_dsp_ver_2;
    AR1 = *AR3;
    AC0 = AR1 & 0xf;
    *(AR5 + 0xe) = AC0;
    AR1 = *(AR3 + 3);
    AC0 = *(AR3 + 2);
    AC0 = (ulong)AC0 << 12;
    || AR1 = AR1 & 0xf;
    AR2 = BFXTR(0xff00, AC0);
    AR2 += AR1;
    *(AR5 + 0xf) = AR2;
    AR1 = *(AR3 + 6);
    AC0 = -AR3;
    AC0 = (ulong)AC0 << 12;
    || AR1 = AR1 & 0xf;
    AR2 = BFXTR(0xff00, AC0);
    AR2 += AR1;
    *(AR5 + 0x10) = AR2;
    AR1 = *(AR3 + 8);
    AC0 = *(AR3 + 7);
    AC0 = (ulong)AC0 << 12;
    || AR1 = AR1 & 0xf;
    AR2 = BFXTR(0xff00, AC0);
    AR2 += AR1;
    *(AR5 + 0x11) = AR2;
    sub_16A52();
    AR1 = *AR0++;
    *(AR5 + 0x12) = AR1;
    AR1 = *AR0++;
    *(AR5 + 0x13) = AR1;
    AR1 = *AR0++;
    *(AR5 + 0x14) = AR1;
    AR1 = *AR0;
    *(AR5 + 0x15) = AR1;
    XAR0 = AR5;
    AR0 += 0xa;
    || T0 = T2;
    sub_12E99();
    AR1 = 1;
    goto loc_13318;
loc_13316:
    AR1 = 0;
loc_13318:
    AR2 = 0xf;
    T2 += 1;
    TC1 = ((uint)T2 < AR2);
    if (!TC1) T2 = 0;
    AR2 = 1;
    TC1 = ((uint)AR1 == AR2);
    if (TC1) goto loc_13339;
    AR1 = word_8AD6;
    TC1 = ((uint)T2 != AR1);
    if (TC1) goto loc_12EE1;
loc_13339:
    AR1 = word_8AD8;
    if (AR1 == 0)  /* next instruction */
    word_8AD6 = T2;
    if (AR1 != 0)  /* next instruction */
    word_8AD8 = 0;
loc_1334D:
    XAR5 = POP();
    T3 = POP();
    T2 = POP();
    return;
}

/* @@ 0x00013355 sub_13355 | 24B | lifted | callers(1): sub_133B3 */
void sub_13355(void)
{
    XAR3 = &word_7E04;
    *AR3 |= 0x40;
    AR1 = *(AR3 + 0x66e);
    AR1 |= 1 << SP[1];
    word_8AE0 = AR1;
    return;
}

/* @@ 0x0001336D sub_1336D | 37B | lifted | callers(1): sub_133B3 */
void sub_1336D(void)
{
    AC0 = T0;
    XAR3 = &word_7E04;
    AR1 = BFXTR(0xff00, AC0);
    *(AR3 + 0x60) = AR1;
    AC0 = AC0 & 0xff;
    *(AR3 + 0x61) = AC0;
    AR1 = *(AR3 + 0x66e);
    AR1 |= 1 << SP[0xe];
    word_8AE0 = AR1;
    return;
}

/* @@ 0x00013392 sub_13392 | 9B | lifted | callers(2): sub_10CDC, sub_133B3 */
void sub_13392(void)
{
    word_8AE2 &= 0xfffb;
    return;
}

/* @@ 0x0001339B sub_1339B | 24B | lifted | callers(2): sub_133B3, sub_14CF8 */
void sub_1339B(void)
{
    XAR3 = &word_7E04;
    *AR3 &= 0xffbf;
    AR1 = *(AR3 + 0x66e);
    AR1 |= 1 << SP[1];
    word_8AE0 = AR1;
    return;
}

/* @@ 0x000133B3 sub_133B3 | 1180B | lifted | callers(1): sub_1384F */
void sub_133B3(void)
{
    PUSH(XAR5);
    AR1 = word_8ADA;
    XAR5 = &word_7E04;
    AC1 = AR1 & 0xffff;
    AC0 = XAR5;
    AC0 += AC1;
    XAR3 = AC0;
    AR1 = *(AR5 + 0x62) - AR1;
    AR3 += 0x62;
    T0 = AR1 + 1;
    AC0 = XAR3;
    XAR0 = AC0;
    sub_164AF();
    AR1 = T0 + word_8ADA;
    XAR0 = AR5;
    AR2 = *(AR0 + 0x62);
    TC1 = ((uint)AR2 >= AR1);
    if (TC1) goto loc_13846;
    word_8ADA = 0;
    XAR3 = AR0;
    AC0 = XAR0;
    AR3 += 0x62;
    AC1 = uns(*AR3);
    AC0 += AC1;
    XAR2 = AC0;
    TC1 = (*(AR2 + 0x62) == 255);
    if (!TC1) goto loc_1383E;
    AC0 = *AR3;
    AC0 = (ulong)AC0 << 8;
    AR1 = AC0 | *(AR0 + 0x63);
    T0 = AR1;
    AR2 = word_8ADE;
    if (AR2 != 0) goto loc_13449;
    AR1 = 0x300;
    TC1 = ((uint)T0 != AR1);
    if (TC1) goto loc_1384B;
    TC1 = (*(AR0 + 0x66e) >> 0) & 1;
    if (TC1) goto loc_1343F;
    sub_1619A();
loc_1343F:
    word_8AE0 |= 1;
    goto loc_1384B;
loc_13449:
    AR2 = 0x440;
    TC1 = (AR2 < T0);
    if (TC1) goto loc_134C9;
    TC1 = (T0 == AR2);
    if (TC1) goto loc_137DB;
    AR2 = 0x40a;
    TC1 = (AR2 < T0);
    if (TC1) goto loc_134A2;
    TC1 = (T0 == AR2);
    if (TC1) goto loc_13571;
    AR1 = -0x5df0;
    TC1 = ((uint)T0 == AR1);
    if (TC1) goto loc_1379F;
    AR1 = 0x300;
    TC1 = ((uint)T0 == AR1);
    if (TC1) goto loc_13789;
    AR1 = 0x305;
    TC1 = ((uint)T0 == AR1);
    if (TC1) goto loc_13833;
    AR1 = 0x401;
    TC1 = ((uint)T0 == AR1);
    if (TC1) goto loc_1358B;
    goto loc_1384B;
loc_134A2:
    AR1 = 0x414;
    TC1 = ((uint)T0 == AR1);
    if (TC1) goto loc_1381F;
    AR1 = 0x415;
    TC1 = ((uint)T0 == AR1);
    if (TC1) goto loc_1380B;
    AR1 = 0x416;
    TC1 = ((uint)T0 == AR1);
    if (TC1) goto loc_137F6;
    goto loc_1384B;
loc_134C9:
    AR1 = 0xc31;
    TC1 = (AR1 < T0);
    if (TC1) goto loc_13501;
    TC1 = (T0 == AR1);
    if (TC1) goto loc_137C7;
    AR1 = 0x4c1;
    TC1 = ((uint)T0 == AR1);
    if (TC1) goto loc_1353E;
    AR1 = 0x807;
    TC1 = ((uint)T0 == AR1);
    if (TC1) goto loc_137D1;
    AR1 = 0x812;
    TC1 = ((uint)T0 == AR1);
    if (TC1) goto loc_13528;
    goto loc_1384B;
loc_13501:
    AR1 = 0xe22;
    TC1 = ((uint)T0 == AR1);
    if (TC1) goto loc_137BD;
    AR1 = 0x1230;
    TC1 = ((uint)T0 == AR1);
    if (TC1) goto loc_137B3;
    AR1 = 0x2903;
    TC1 = ((uint)T0 == AR1);
    if (TC1) goto loc_137A9;
    goto loc_1384B;
loc_13528:
    AR1 = word_9448;
    if (AR1 == 0) goto loc_1384B;
    AR0 += 0x64;
    sub_12548();
    sub_13355();
    goto loc_1384B;
loc_1353E:
    XAR2 = &word_A650;
    XAR3 = &word_7E04;
    AR1 = *AR2;
    AR4 = *(AR3 + 0x64);
    TC1 = ((uint)AR4 != AR1);
    if (TC1) goto loc_1384B;
    AR1 = *(AR2 + 1);
    AR2 = *(AR3 + 0x65);
    TC1 = ((uint)AR2 != AR1);
    if (TC1) goto loc_1384B;
    AC0 = dbl(dword_FF00);
    (*AC0)();
    goto loc_1384B;
loc_13571:
    if (AR1 == 0) goto loc_13581;
    AR2 = -1;
    TC1 = ((uint)AR1 == AR2);
    if (TC1) goto loc_13581;
    sub_16BD0();
loc_13581:
    sub_16BDE();
    sub_1336D();
    goto loc_1384B;
loc_1358B:
    AR1 = word_7ECE;
    AR2 = word_943C;
    AR1 = AR1 & 1;
    TC1 = ((uint)AR2 == AR1);
    if (TC1) goto loc_135C8;
    word_943C = AR1;
    AR1 = word_9458;
    if (AR1 != 0) goto loc_135C8;
    sub_14AD4();
    sub_14AE7();
    sub_13392();
    AR1 = word_943C;
    if (AR1 != 0) goto loc_135C4;
    sub_15A00();
    goto loc_135C8;
loc_135C4:
    sub_15A36();
loc_135C8:
    AR1 = word_7ECC;
    AR1 = AR1 & 1;
    AR2 = word_945A;
    TC1 = ((uint)AR2 == AR1);
    if (TC1) goto loc_135DE;
    sub_13392();
loc_135DE:
    word_945A = AR1;
    XAR5 = &word_7ECC;
    AC0 = *AR5;
    T0 = BFXTR(2, AC0);
    AR2 = word_9456;
    AR1 = BFXTR(2, AC0);
    TC1 = ((uint)AR2 == AR1);
    if (TC1) goto loc_13609;
    word_9456 = AR1;
    sub_11F27();
    AC0 = *AR5;
loc_13609:
    TC1 = (AC0 >> SP[2]) & 1;
    if (!TC1) goto loc_13629;
    AR1 = word_9458;
    if (AR1 != 0) goto loc_13629;
    sub_14AE7();
    AR1 = word_943C;
    if (AR1 == 0) goto loc_13629;
    sub_15A36();
    sub_13392();
loc_13629:
    TC1 = (word_7ECC >> 3) & 1;
    if (TC1) goto loc_13646;
    word_9454 = 0;
    AR1 = word_9452;
    if (AR1 == 0) goto loc_13652;
    sub_145EF();
    goto loc_13652;
loc_13646:
    word_9454 = 1;
    word_9452 = 1;
loc_13652:
    XAR3 = &word_7E04;
    AC0 = *(AR3 + 0x64);
    AR1 = BFXTR(0x10, AC0);
    word_9450 = AR1;
    AR1 = BFXTR(0x20, AC0);
    word_944E = AR1;
    AR1 = BFXTR(0x40, AC0);
    word_944C = AR1;
    AC0 = *(AR3 + 0x65);
    AR1 = BFXTR(0x80, AC0);
    word_944A = AR1;
    AR1 = BFXTR(0x40, AC0);
    AR2 = word_9448;
    TC1 = ((uint)AR2 == AR1);
    if (TC1) goto loc_136C2;
    word_9448 = AR1;
    if (AR1 != 0) goto loc_136B4;
    sub_12517();
    word_943A = 1;
    TC1 = (word_7E04 >> 6) & 1;
    if (!TC1) goto loc_136C2;
    sub_1339B();
    goto loc_136C2;
loc_136B4:
    word_943A = 0;
    sub_12618();
    sub_14E72();
loc_136C2:
    XAR5 = &word_7E04;
    AC0 = *(AR5 + 0x65);
    AR1 = BFXTR(0x20, AC0);
    word_9446 = AR1;
    AR2 = BFXTR(0x10, AC0);
    word_9444 = AR2;
    AR3 = word_9442;
    AR5 += 0x65;
    AC0 = *AR5;
    AR1 = BFXTR(8, AC0);
    TC1 = ((uint)AR3 == AR1);
    if (TC1) goto loc_1372D;
    word_9442 = AR1;
    if (AR1 != 0) goto loc_1371D;
    if (AR2 != 0) goto loc_13705;
    sub_12517();
    AC0 = *AR5;
    goto loc_1372D;
loc_13705:
    INTM = 1;
    AR1 = IOPORT[0x1c0a];
    AR1 &= ~(1 << SP[0xc]);
    IOPORT[0x1c0a] = AR1;
    INTM = 0;
    AC0 = *AR5;
    goto loc_1372D;
loc_1371D:
    if (AR2 != 0) goto loc_13727;
    sub_12618();
    AC0 = *AR5;
    goto loc_1372D;
loc_13727:
    sub_12460();
    AC0 = *AR5;
loc_1372D:
    AR1 = BFXTR(2, AC0);
    AR2 = word_943E;
    TC1 = ((uint)AR2 == AR1);
    if (TC1) goto loc_13747;
    word_943E = AR1;
    sub_1463B();
    AC0 = *AR5;
loc_13747:
    AR1 = BFXTR(4, AC0);
    AR2 = word_9440;
    TC1 = ((uint)AR2 == AR1);
    if (TC1) goto loc_13778;
    word_9440 = AR1;
    AR2 = word_9444;
    if (AR1 != 0) goto loc_1376C;
    if (AR2 != 0) goto loc_13778;
    sub_1226F();
    goto loc_13778;
loc_1376C:
    if (AR2 != 0) goto loc_13774;
    sub_1228B();
    goto loc_13778;
loc_13774:
    sub_12256();
loc_13778:
    AC0 = word_7ECC;
    AR1 = BFXTR(0x80, AC0);
    word_9438 = AR1;
    goto loc_1384B;
loc_13789:
    TC1 = (word_8AE0 >> 0) & 1;
    if (TC1) goto loc_13795;
    sub_1619A();
loc_13795:
    word_8AE0 |= 1;
    goto loc_1384B;
loc_1379F:
    AR0 += 0x64;
    sub_122C5();
    goto loc_1384B;
loc_137A9:
    AR0 += 0x64;
    sub_11E9A();
    goto loc_1384B;
loc_137B3:
    AR0 += 0x64;
    sub_156AE();
    goto loc_1384B;
loc_137BD:
    AR0 += 0x64;
    sub_15752();
    goto loc_1384B;
loc_137C7:
    AR0 += 0x64;
    sub_11F35();
    goto loc_1384B;
loc_137D1:
    AR0 += 0x64;
    sub_15705();
    goto loc_1384B;
loc_137DB:
    XAR3 = &word_7E04;
    AR1 = *(AR3 + 0x64);
    word_945C = AR1;
    AR1 = *(AR3 + 0x65);
    word_945E = AR1;
    goto loc_1384B;
loc_137F6:
    XAR3 = &word_7E04;
    T0 = *(AR3 + 0x64);
    T1 = *(AR3 + 0x65);
    sub_120A8();
    goto loc_1384B;
loc_1380B:
    XAR3 = &word_7E04;
    T0 = *(AR3 + 0x64);
    T1 = *(AR3 + 0x65);
    sub_12151();
    goto loc_1384B;
loc_1381F:
    XAR3 = &word_7E04;
    T0 = *(AR3 + 0x64);
    T1 = *(AR3 + 0x65);
    sub_1209C();
    goto loc_1384B;
loc_13833:
    T0 = word_7ECC;
    sub_11F2E();
    goto loc_1384B;
loc_1383E:
    word_8ADC = 1;
    goto loc_1384B;
loc_13846:
    word_8ADA = AR1;
loc_1384B:
    XAR5 = POP();
    return;
}

/* @@ 0x0001384F sub_1384F | 128B | lifted | callers(1): sub_138CF */
void sub_1384F(void)
{
    SP += -1;
    sub_16523();
    if (T0 == 0) goto loc_138CB;
    AR1 = word_8ADA;
    if (AR1 != 0) goto loc_138C8;
    SP[0x0] = 0xff;
    XAR0 = XSP;
    T0 = 1;
    sub_164AF();
    AR1 = word_8ADC;
    if (AR1 != 0) goto loc_138BA;
    TC1 = (SP[0x0] == 255);
    if (TC1) goto loc_138CB;
    AR2 = 0xa5;
    AR1 = SP[0x0];
    TC1 = ((uint)AR2 < AR1);
    if (TC1) goto loc_138AC;
    AR1 = SP[0x0];
    || AR2 = 3;
    TC1 = ((uint)AR1 < AR2);
    if (TC1) goto loc_138AC;
    AR1 = SP[0x0];
    word_7EC8 = AR1;
    word_8ADA = 1;
    sub_16523();
    if (T0 == 0) goto loc_138CB;
    sub_133B3();
    goto loc_138CB;
loc_138AC:
    word_8ADA = 0;
    word_8ADC = 1;
    goto loc_138CB;
loc_138BA:
    TC1 = (SP[0x0] == 255);
    if (TC1)  /* next instruction */
    word_8ADC = 0;
    goto loc_138CB;
loc_138C8:
    sub_133B3();
loc_138CB:
    SP += 1;
    return;
}

/* @@ 0x000138CF sub_138CF | 34B | lifted | callers(1): sub_1638A */
void sub_138CF(void)
{
    SP += -1;
    AR1 = word_8ADE;
    if (AR1 == 0) goto loc_138E4;
    TC1 = (IOPORT[0x1c09] >> 0) & 1;
    if (TC1) goto loc_138EA;
    sub_12EBC();
    goto loc_138EA;
loc_138E4:
    word_8AE0 = 0;
loc_138EA:
    sub_1384F();
    SP += 1;
    return;
}

/* @@ 0x000138F1 sub_138F1 | 13B | lifted | callers(1): sub_1638A */
void sub_138F1(void)
{
    SP += -1;
    sub_12E84();
    sub_16539();
    SP += 1;
    return;
}

/* @@ 0x000138FE sub_138FE | 8B | lifted | callers(2): sub_1619A, sub_1638A */
void sub_138FE(void)
{
    word_8ADE = 1;
    return;
}

/* @@ 0x00013906 sub_13906 | 33B | lifted | callers(2): sub_13DE1, sub_144ED */
void sub_13906(void)
{
    AC0 = T0;
    XAR3 = &word_7E04;
    AR1 = BFXTR(0xff00, AC0);
    *(AR3 + 3) = AR1;
    AC0 = AC0 & 0xff;
    +AR3 = AC0;
    AR1 = *(AR3 + 0x66e);
    AR1 |= 1 << SP[5];
    word_8AE0 = AR1;
    return;
}

/* @@ 0x00013927 sub_13927 | 20B | lifted | callers(0):  */
void sub_13927(void)
{
    XAR3 = &word_7E04;
    *(AR3 + 8) = 0xff;
    *(AR3 + 9) = 0xff;
    return;
}

/* @@ 0x0001393B sub_1393B | 44B | lifted | callers(1): sub_1623F */
void sub_1393B(void)
{
    XAR3 = &word_7E04;
    AR1 = *AR3;
    || AR2 = T0 & 1;
    AR1 &= ~(1 << SP[0]);
    AR2 |= AR1;
    *AR3 = AR2;
    AR1 = *(AR3 + 0x66e);
    AR1 |= 1 << SP[1];
    word_8AE0 = AR1;
    AR1 = *(AR3 + 0x66f);
    AR1 |= 1 << SP[1];
    word_8AE2 = AR1;
    return;
}

/* @@ 0x00013967 sub_13967 | 9B | lifted | callers(2): sub_15A00, sub_15A36 */
void sub_13967(void)
{
    word_8AE2 |= 2;
    return;
}

/* @@ 0x00013970 sub_13970 | 71B | lifted | callers(1): sub_15A70 */
void sub_13970(void)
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
    sub_10000();
    AR1 = 3;
    T2 += 1;
    TC1 = ((uint)T2 < AR1);
    if (!TC1) T2 = 0;
    word_805A = T2;
    word_8AE0 |= 0x10;
    T2 = POP();
    return;
}

/* @@ 0x000139B7 sub_139B7 | 35B | lifted | callers(1): sub_15A70 */
void sub_139B7(void)
{
    XAR3 = &word_7E04;
    AR1 = *AR3;
    AR1 &= ~(1 << SP[5]);
    || AC0 = T0 & 1;
    AC0 = AC0 << 5;
    AC0 |= AR1;
    *AR3 = AC0;
    AR1 = *(AR3 + 0x66e);
    AR1 |= 1 << SP[1];
    word_8AE0 = AR1;
    return;
}

