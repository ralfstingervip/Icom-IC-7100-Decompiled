/* @@ 0x000156C5 sub_156C5 | 64B | lifted | callers(1): sub_16355 */
void sub_156C5(void)
{
    SP += -1;
    AR1 = word_9442;
    if (AR1 == 0) goto loc_156D5;
    AR1 = word_9444;
    if (AR1 == 0) goto loc_156DD;
loc_156D5:
    AR1 = word_9448;
    if (AR1 == 0) goto loc_15701;
loc_156DD:
    sub_126B5();
    if (T0 == 0) goto loc_156FD;
    sub_145A7();
    if (T0 == 0) goto loc_156FD;
    sub_125E0();
    sub_140B2();
    XAR0 = &word_93DC;
    sub_13EEE();
loc_156FD:
    sub_12646();
loc_15701:
    SP += 1;
    return;
}

/* @@ 0x00015705 sub_15705 | 77B | lifted | callers(1): sub_133B3 */
void sub_15705(void)
{
    INTM = 1;
    AR1 = IOPORT[0x1c0b];
    AR1 &= ~(1 << SP[1]);
    IOPORT[0x1c0b] = AR1;
    INTM = 0;
    AC0 = uns(word_93B4);
    AC1 = AC0 << 2;
    AC1 += (AC0 << 3);
    AC0 = (0 << 16);
    AC0 = AC0 | 0x497a;
    AC0 += AC1;
    XAR3 = AC0;
    REPEAT(5 + 1)  /* next instruction */
    *AR3++ = *AR0++;
    word_93B4 += 1;
    AR2 = 8;
    AR1 = word_93B4;
    TC1 = ((uint)AR1 < AR2);
    if (!TC1)  /* next instruction */
    word_93B4 = 0;
    return;
}

/* @@ 0x00015752 sub_15752 | 77B | lifted | callers(1): sub_133B3 */
void sub_15752(void)
{
    INTM = 1;
    AR1 = IOPORT[0x1c0b];
    AR1 &= ~(1 << SP[1]);
    IOPORT[0x1c0b] = AR1;
    INTM = 0;
    AC0 = uns(word_93B4);
    AC1 = AC0 << 2;
    AC1 += (AC0 << 3);
    AC0 = (0 << 16);
    AC0 = AC0 | 0x497a;
    AC0 += AC1;
    XAR3 = AC0;
    REPEAT(0xb + 1)  /* next instruction */
    *AR3++ = *AR0++;
    word_93B4 += 1;
    AR2 = 8;
    AR1 = word_93B4;
    TC1 = ((uint)AR1 < AR2);
    if (!TC1)  /* next instruction */
    word_93B4 = 0;
    return;
}

/* @@ 0x0001579F sub_1579F | 28B | lifted | callers(1): sub_1623F */
void sub_1579F(void)
{
    word_93B8 = 1;
    INTM = 1;
    AR1 = IOPORT[0x1c0b];
    AR1 &= ~(1 << SP[1]);
    IOPORT[0x1c0b] = AR1;
    INTM = 0;
    return;
}

/* @@ 0x000157BB sub_157BB | 38B | lifted | callers(1): sub_1623F */
void sub_157BB(void)
{
    SP += -1;
    XAR3 = &word_92F4;
    REPEAT(0x62 + 1)  /* next instruction */
    *AR3++ = 0;
    XAR3 = &word_93D0;
    REPEAT(5 + 1)  /* next instruction */
    *AR3++ = 0;
    T0 = 0;
    sub_10B8E();
    sub_1432E();
    SP += 1;
    return;
}

/* @@ 0x000157E1 sub_157E1 | 507B | lifted | callers(1): sub_1486F */
void sub_157E1(void)
{
    SP += -1;
    TC1 = (word_93B8 == 1);
    if (!TC1) goto loc_15801;
    AR1 = word_93B6;
    AR2 = word_93B4;
    TC1 = ((uint)AR2 != AR1);
    if (TC1) goto loc_15801;
    sub_10106();
loc_15801:
    XAR0 = &word_93D0;
    sub_1017B();
    AR2 = 5;
    AR1 = word_93D0;
    TC1 = ((uint)AR1 == AR2);
    if (TC1) goto loc_15963;
    AR2 = 6;
    TC1 = ((uint)AR1 == AR2);
    if (TC1) goto loc_158B7;
    AR2 = 0xc;
    TC1 = ((uint)AR1 == AR2);
    if (TC1) goto loc_15957;
    AR2 = 0xf;
    TC1 = ((uint)AR1 == AR2);
    if (!TC1) goto loc_15969;
    TC1 = (word_93DA >> 0) & 1;
    if (TC1) goto loc_15969;
    AR1 = word_93B6;
    AR2 = word_93B4;
    TC1 = ((uint)AR2 == AR1);
    if (TC1) goto loc_15969;
    AC0 = uns(word_93B6);
    AC1 = AC0 << 2;
    AC1 += (AC0 << 3);
    AC0 = (0 << 16);
    AC0 = AC0 | 0x497a;
    AC0 += AC1;
    XAR0 = AC0;
    AR1 += 1;
    word_93B6 = AR1;
    AR2 = 8;
    TC1 = ((uint)AR1 < AR2);
    if (!TC1)  /* next instruction */
    word_93B6 = 0;
    if (!TC1)  /* next instruction */
    AR1 = word_93B6;
    AR2 = word_93B4;
    TC1 = ((uint)AR2 != AR1);
    if (TC1) goto loc_158B0;
    AR1 = word_93B8;
    if (AR1 != 0) goto loc_158B0;
    INTM = 1;
    AR1 = IOPORT[0x1c0b];
    AR1 |= 1 << SP[1];
    IOPORT[0x1c0b] = AR1;
    INTM = 0;
loc_158B0:
    sub_10BE5();
    goto loc_15969;
loc_158B7:
    TC1 = (word_93DA >> 0) & 1;
    if (TC1) goto loc_15969;
    AR1 = word_93B6;
    AR2 = word_93B4;
    TC1 = ((uint)AR2 != AR1);
    if (TC1) goto loc_158F2;
    AR1 = word_93B8;
    if (AR1 != 0) goto loc_15969;
    INTM = 1;
    AR1 = IOPORT[0x1c0b];
    AR1 |= 1 << SP[1];
    IOPORT[0x1c0b] = AR1;
    INTM = 0;
    goto loc_15969;
loc_158F2:
    AR1 = word_93B6;
    AC0 = AR1 & 0xffff;
    AC1 = AC0 << 2;
    AC1 += (AC0 << 3);
    AC0 = (0 << 16);
    AC0 = AC0 | 0x497a;
    AC0 += AC1;
    XAR0 = AC0;
    AR1 += 1;
    word_93B6 = AR1;
    AR2 = 8;
    TC1 = ((uint)AR1 < AR2);
    if (!TC1)  /* next instruction */
    word_93B6 = 0;
    if (!TC1)  /* next instruction */
    AR1 = word_93B6;
    AR2 = word_93B4;
    TC1 = ((uint)AR2 != AR1);
    if (TC1) goto loc_15951;
    AR1 = word_93B8;
    if (AR1 != 0) goto loc_15951;
    INTM = 1;
    AR1 = IOPORT[0x1c0b];
    AR1 |= 1 << SP[1];
    IOPORT[0x1c0b] = AR1;
    INTM = 0;
loc_15951:
    sub_10ABE();
    goto loc_15969;
loc_15957:
    T0 = 0;
    sub_14CEA();
    sub_14401();
    goto loc_15969;
loc_15963:
    T0 = 1;
    sub_14CEA();
loc_15969:
    AR1 = word_9458;
    if (AR1 != 0) goto loc_1599E;
    AR1 = word_9440;
    if (AR1 == 0) goto loc_159D3;
    AR1 = word_9444;
    if (AR1 != 0) goto loc_159D3;
    AR1 = word_943E;
    if (AR1 == 0) goto loc_159D3;
    sub_142CA();
    if (T0 == 0) goto loc_159D3;
    sub_14198();
    sub_13B7A();
    sub_1411E();
    goto loc_159D3;
loc_1599E:
    AR1 = word_93D8;
    if (AR1 != 0) goto loc_159D3;
    sub_142CA();
    if (T0 == 0) goto loc_159D3;
    AR1 = word_9440;
    if (AR1 == 0) goto loc_159CB;
    AR1 = word_9444;
    if (AR1 != 0) goto loc_159CB;
    AR1 = word_943E;
    if (AR1 == 0) goto loc_159CB;
    sub_14198();
    sub_13B7A();
loc_159CB:
    sub_10BFE();
    sub_14201();
loc_159D3:
    T0 = word_93D2;
    SP += 1;
    return;
}

/* @@ 0x000159DC sub_159DC | 15B | lifted | callers(0):  */
void sub_159DC(void)
{
    TC1 = (word_93C0 == 2);
    T0 = 0;
    if (TC1) T0 = 1;
    return;
}

/* @@ 0x000159EB sub_159EB | 7B | lifted | callers(1): sub_1486F */
void sub_159EB(void)
{
    T0 = word_93D4;
    return;
}

/* @@ 0x000159F2 sub_159F2 | 7B | lifted | callers(2): isr_PROG0_I2S0_TX, sub_1486F */
void sub_159F2(void)
{
    T0 = word_93D6;
    return;
}

/* @@ 0x000159F9 sub_159F9 | 7B | lifted | callers(0):  */
void sub_159F9(void)
{
    T0 = word_93BA;
    return;
}

/* @@ 0x00015A00 sub_15A00 | 54B | lifted | callers(2): sub_133B3, sub_1623F */
void sub_15A00(void)
{
    SP += -1;
    XAR3 = &word_93BA;
    REPEAT(1 + 1)  /* next instruction */
    *AR3++ = 0;
    XAR0 = &0;
    sub_10C1D();
    XAR3 = &word_93BE;
    REPEAT(8 + 1)  /* next instruction */
    *AR3++ = 0;
    word_93BC = 0;
    T0 = 0;
    sub_13ACC();
    sub_13967();
    SP += 1;
    return;
}

/* @@ 0x00015A36 sub_15A36 | 58B | lifted | callers(4): sub_133B3, sub_15A70, sub_1619A, sub_1623F */
void sub_15A36(void)
{
    SP += -1;
    XAR3 = &word_93BA;
    REPEAT(1 + 1)  /* next instruction */
    *AR3++ = 0;
    T0 = 0;
    sub_115A1();
    sub_12E6C();
    XAR3 = &word_93BE;
    REPEAT(8 + 1)  /* next instruction */
    *AR3++ = 0;
    word_93BC = 0;
    T0 = 0;
    sub_13ACC();
    sub_13967();
    sub_144ED();
    SP += 1;
    return;
}

/* @@ 0x00015A70 sub_15A70 | 635B | lifted | callers(1): sub_14B17 */
void sub_15A70(void)
{
    PUSH(T2);
    T2 = T0;
    AR1 = word_93BA;
    if (AR1 != 0) goto loc_15AB8;
    TC1 = (T2 >> SP[5]) & 1;
    if (TC1) goto loc_15AA1;
    TC1 = (T2 >> SP[7]) & 1;
    if (!TC1) goto loc_15AB4;
    word_93BA = 1;
    sub_11E35();
    sub_144B0();
    AR1 = word_93BA;
    if (AR1 != 0) goto loc_15AB8;
    goto loc_15CE7;
loc_15AA1:
    word_93BA = 1;
    sub_11E26();
    sub_144B0();
    AR1 = word_93BA;
loc_15AB4:
    if (AR1 == 0) goto loc_15CE7;
loc_15AB8:
    XAR0 = &word_93BE;
    T0 = T2;
    sub_10CDC();
    TC1 = (word_93C6 >> 0) & 1;
    if (!TC1) goto loc_15B2A;
    T1 = word_93C8;
    T0 = T2;
    sub_14409();
    TC1 = (word_93C6 >> 1) & 1;
    if (!TC1) goto loc_15B2A;
    AR1 = word_9442;
    if (AR1 == 0) goto loc_15AF0;
    AR1 = word_9444;
    if (AR1 == 0) goto loc_15B09;
loc_15AF0:
    AR1 = word_9448;
    if (AR1 != 0) goto loc_15B09;
    AR1 = word_943A;
    if (AR1 != 0) goto loc_15B09;
    XAR0 = &word_93DC;
    sub_13EEE();
loc_15B09:
    AR1 = word_9440;
    if (AR1 == 0) goto loc_15B2A;
    AR1 = word_9444;
    if (AR1 != 0) goto loc_15B2A;
    AR1 = word_943E;
    if (AR1 != 0) goto loc_15B2A;
    XAR0 = &word_93DC;
    sub_13B7A();
loc_15B2A:
    AR1 = word_93CA;
    TC1 = (AR1 >> SP[0]) & 1;
    if (!TC1) goto loc_15B9D;
    TC1 = (AR1 >> SP[1]) & 1;
    if (TC1) goto loc_15B99;
    sub_100EC();
    T2 = T0;
    sub_10046();
    AR1 = 0xc2;
    TC1 = ((uint)T2 == AR1);
    if (TC1) goto loc_15B6B;
    AR1 = 0x51;
    TC1 = ((uint)T2 < AR1);
    if (TC1) goto loc_15B65;
    AR1 = 0x55;
    TC1 = ((uint)AR1 >= T2);
    if (TC1) goto loc_15B79;
loc_15B65:
    sub_13970();
    goto loc_15B79;
loc_15B6B:
    AR1 = 0xff;
    TC1 = ((uint)T0 == AR1);
    if (TC1) goto loc_15B79;
    sub_13B01();
loc_15B79:
    AR1 = word_93CC;
    T0 = AR1 & 1;
    sub_139B7();
    AR1 = word_93C2;
    AR1 = AR1 | word_93C4;
    TC1 = (AR1 >> SP[0]) & 1;
    if (TC1) goto loc_15BAE;
    goto loc_15C1F;
loc_15B99:
    sub_13A3D();
loc_15B9D:
    AR1 = word_93C2;
    AR1 = AR1 | word_93C4;
    TC1 = (AR1 >> SP[0]) & 1;
    if (!TC1) goto loc_15C1F;
loc_15BAE:
    sub_11D2F();
    T2 = T0;
    AR1 = word_9454;
    if (AR1 != 0) goto loc_15BE8;
    TC1 = (word_93C4 >> 1) & 1;
    if (TC1) goto loc_15C1F;
    sub_115E8();
    word_93BA = 0;
    sub_14AE7();
    sub_15A36();
    AR2 = 3;
    AR1 = word_93C0;
    TC1 = ((uint)AR1 != AR2);
    if (TC1) goto loc_15C8D;
    goto loc_15CAF;
loc_15BE8:
    AR1 = 0x64;
    TC1 = (T2 == AR1);
    if (TC1) goto loc_15C6D;
    AR1 = 0x65;
    TC1 = (T2 == AR1);
    if (TC1) goto loc_15C77;
    AR1 = 0x66;
    TC1 = (T2 == AR1);
    if (TC1) goto loc_15C6D;
    AR1 = 0x67;
    TC1 = (T2 == AR1);
    if (TC1) goto loc_15C4B;
    AR1 = 0x68;
    TC1 = (T2 == AR1);
    if (TC1) goto loc_15C30;
loc_15C1F:
    AR2 = 3;
    AR1 = word_93C0;
    TC1 = ((uint)AR1 != AR2);
    if (TC1) goto loc_15C8D;
    goto loc_15CAF;
loc_15C30:
    T1 = 0x64;
    T0 = 1;
    sub_139DA();
    AR2 = 3;
    AR1 = word_93C0;
    TC1 = ((uint)AR1 != AR2);
    if (TC1) goto loc_15C8D;
    goto loc_15CAF;
loc_15C4B:
    sub_115E8();
    word_93BA = 0;
    sub_14AE7();
    sub_15A36();
    AR2 = 3;
    AR1 = word_93C0;
    TC1 = ((uint)AR1 != AR2);
    if (TC1) goto loc_15C8D;
    goto loc_15CAF;
loc_15C6D:
    sub_13B60();
    word_93BC = 0;
loc_15C77:
    T0 = 0;
    || T1 = T2;
    sub_139DA();
    AR2 = 3;
    AR1 = word_93C0;
    TC1 = ((uint)AR1 == AR2);
    if (TC1) goto loc_15CAF;
loc_15C8D:
    if (AR1 == 0) goto loc_15CB5;
    AR2 = 4;
    TC1 = ((uint)AR1 == AR2);
    if (TC1) goto loc_15CAF;
    AR2 = 2;
    TC1 = ((uint)AR1 != AR2);
    || T0 = 0;
    if (!TC1) T0 = 1;
    if (T0 == 0) goto loc_15CD3;
    AR2 = word_9452;
    if (AR2 != 0) goto loc_15CD3;
loc_15CAF:
    T0 = AR1;
    sub_13A84();
loc_15CB5:
    sub_144ED();
    word_93BA = 0;
    sub_14AE7();
    sub_15A36();
    T0 = 0;
    TC1 = (word_93C0 == 2);
    if (TC1) T0 = 1;
loc_15CD3:
    AR1 = word_93BC;
    TC1 = ((uint)AR1 == T0);
    if (TC1) goto loc_15CE7;
    word_93BC = T0;
    sub_13ACC();
loc_15CE7:
    T2 = POP();
    return;
}

/* @@ 0x00015CEB sub_15CEB | 7B | lifted | callers(1): sub_14466 */
void sub_15CEB(void)
{
    T0 = word_93C0;
    return;
}

/* @@ 0x00015CF2 sub_15CF2 | 54B | lifted | callers(1): sub_1619A */
void sub_15CF2(void)
{
    SP += -1;
    XAR3 = &word_92F4;
    REPEAT(0x62 + 1)  /* next instruction */
    *AR3++ = 0;
    XAR3 = &word_93BA;
    REPEAT(1 + 1)  /* next instruction */
    *AR3++ = 0;
    XAR3 = &word_93D0;
    REPEAT(5 + 1)  /* next instruction */
    *AR3++ = 0;
    XAR3 = &word_93BE;
    REPEAT(8 + 1)  /* next instruction */
    *AR3++ = 0;
    sub_11E4A();
    SP += 1;
    return;
}

/* @@ 0x00015D28 isr_PROG0_I2S0_TX | 645B | lifted | callers(0):  */
void isr_PROG0_I2S0_TX(void)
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
    RDM = 0;
    PUSH(ST3_55);
    PUSH(dbl(AC0));
    PUSH(AC0G);
    PUSH(dbl(AC1));
    PUSH(AC1G);
    PUSH(dbl(AC2));
    PUSH(AC2G);
    PUSH(dbl(AC3));
    PUSH(AC3H);
    PUSH(T0);
    PUSH(T1);
    PUSH(T2);
    PUSH(XAR0);
    PUSH(XAR1);
    PUSH(XAR2);
    PUSH(XAR3);
    PUSH(XAR4);
    PUSH(BKC);
    PUSH(BK03);
    PUSH(BK47);
    PUSH(BRC0);
    PUSH(RSA0L);
    PUSH(RSA0H);
    PUSH(REA0L);
    PUSH(REA0H);
    PUSH(BRS1);
    PUSH(BRC1);
    PUSH(RSA1L);
    PUSH(RSA1H);
    PUSH(REA1L);
    PUSH(REA1H);
    PUSH(CSR);
    PUSH(RPTC);
    PUSH(XCDP);
    PUSH(TRN0);
    PUSH(TRN1);
    PUSH(BSA01);
    PUSH(BSA23);
    PUSH(BSA45);
    PUSH(BSA67);
    PUSH(BSAC);
    AR1 = SP;
    SP &= 0xfffe;
    PUSH(AR1);
    SP += -1;
    AR1 = word_3238;
    IOPORT[0x2809] = AR1;
    IOPORT[0x2808] = 0;
    AR1 = word_3236;
    IOPORT[0x280d] = AR1;
    IOPORT[0x280c] = 0;
    SATA = 0;
    AR1 = word_3228;
    AR1 += 1;
    word_3228 = AR1;
    TC1 = (AR1 >> SP[0]) & 1;
    if (!TC1) goto loc_15F32;
    AR1 = word_9458;
    if (AR1 == 0) goto loc_15EC7;
    AR1 = word_320E;
    if (AR1 == 0) goto loc_15ED1;
    T2 = word_322A;
    AR1 = word_943C;
    if (AR1 != 0) goto loc_15E66;
    AR2 = word_3200;
    AR1 = word_3202;
    TC1 = ((uint)AR1 != AR2);
    if (TC1) goto loc_15E2F;
    SMUL = 1;
    sub_12993();
    if (T0 != 0) goto loc_15E5D;
    AR1 = word_3202;
loc_15E2F:
    AC0 = (0 << 16);
    AC1 = AR1 & 0xffff;
    AC0 = AC0 | 0x100;
    AC0 += AC1;
    XAR3 = AC0;
    T2 = *AR3;
    AR2 = 0x400;
    AR1 += 1;
    TC1 = ((uint)AR1 >= AR2);
    if (!TC1)  /* next instruction */
    word_3202 = AR1;
    if (TC1)  /* next instruction */
    word_3202 = 0;
    goto loc_15EB7;
loc_15E5D:
    word_320A = 1;
    goto loc_15EB7;
loc_15E66:
    AR2 = word_3200;
    AR1 = word_3202;
    TC1 = ((uint)AR1 != AR2);
    if (TC1) goto loc_15E84;
    SMUL = 1;
    sub_159F2();
    if (T0 != 0) goto loc_15EB1;
    AR1 = word_3202;
loc_15E84:
    AC0 = (0 << 16);
    AC1 = AR1 & 0xffff;
    AC0 = AC0 | 0x100;
    AC0 += AC1;
    XAR3 = AC0;
    T2 = *AR3;
    AR2 = 0x400;
    AR1 += 1;
    TC1 = ((uint)AR1 >= AR2);
    if (!TC1)  /* next instruction */
    word_3202 = AR1;
    if (TC1)  /* next instruction */
    word_3202 = 0;
    goto loc_15EB7;
loc_15EB1:
    word_320A = 1;
loc_15EB7:
    word_3238 = T2;
    AR1 = word_3224;
    if (AR1 != 0) goto loc_15ED9;
    goto loc_15F25;
loc_15EC7:
    AR1 = word_322A;
    word_3238 = AR1;
loc_15ED1:
    AR1 = word_3224;
    if (AR1 == 0) goto loc_15F25;
loc_15ED9:
    AR1 = word_3220;
    AR2 = word_3222;
    AC0 = (0 << 16);
    AC1 = AR2 & 0xffff;
    AC0 = AC0 | 0x1100;
    AC0 += AC1;
    XAR3 = AC0;
    AR3 = *AR3;
    || AR2 += 1;
    word_3236 = AR3;
    AR3 = 0x800;
    TC1 = ((uint)AR2 < AR3);
    if (!TC1) AR2 = 0;
    TC1 = ((uint)AR2 == AR1);
    if (!TC1)  /* next instruction */
    word_3222 = AR2;
    if (TC1)  /* next instruction */
    word_3224 = 0;
    if (TC1)  /* next instruction */
    word_3226 = 1;
    goto loc_15F32;
loc_15F25:
    word_3236 = 0;
    word_3218 += 1;
loc_15F32:
    SP += 1;
    SP = POP();
    BSAC = POP();
    BSA67 = POP();
    BSA45 = POP();
    BSA23 = POP();
    BSA01 = POP();
    TRN1 = POP();
    TRN0 = POP();
    XCDP = POP();
    RPTC = POP();
    CSR = POP();
    REA1H = POP();
    REA1L = POP();
    RSA1H = POP();
    RSA1L = POP();
    BRC1 = POP();
    BRS1 = POP();
    REA0H = POP();
    REA0L = POP();
    RSA0H = POP();
    RSA0L = POP();
    BRC0 = POP();
    BK47 = POP();
    BK03 = POP();
    BKC = POP();
    XAR4 = POP();
    XAR3 = POP();
    XAR2 = POP();
    XAR1 = POP();
    XAR0 = POP();
    T2 = POP();
    T1 = POP();
    T0 = POP();
    AC3H = POP();
    dbl(AC3) = POP();
    AC2G = POP();
    dbl(AC2) = POP();
    AC1G = POP();
    dbl(AC1) = POP();
    AC0G = POP();
    dbl(AC0) = POP();
    ST3_55 = POP();
    return;  /* from interrupt */
}

/* @@ 0x00015FAD isr_PROG1_I2S0_RX | 452B | lifted | callers(0):  */
void isr_PROG1_I2S0_RX(void)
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
    RDM = 0;
    PUSH(ST3_55);
    PUSH(dbl(AC0));
    PUSH(AC0G);
    PUSH(dbl(AC1));
    PUSH(AC1G);
    PUSH(dbl(AC2));
    PUSH(AC2G);
    PUSH(dbl(AC3));
    PUSH(AC3H);
    PUSH(T0);
    PUSH(T1);
    PUSH(T2);
    PUSH(XAR0);
    PUSH(XAR1);
    PUSH(XAR2);
    PUSH(XAR3);
    PUSH(XAR4);
    PUSH(BKC);
    PUSH(BK03);
    PUSH(BK47);
    PUSH(BRC0);
    PUSH(RSA0L);
    PUSH(RSA0H);
    PUSH(REA0L);
    PUSH(REA0H);
    PUSH(BRS1);
    PUSH(BRC1);
    PUSH(RSA1L);
    PUSH(RSA1H);
    PUSH(REA1L);
    PUSH(REA1H);
    PUSH(CSR);
    PUSH(RPTC);
    PUSH(XCDP);
    PUSH(TRN0);
    PUSH(TRN1);
    PUSH(BSA01);
    PUSH(BSA23);
    PUSH(BSA45);
    PUSH(BSA67);
    PUSH(BSAC);
    AR1 = SP;
    SP &= 0xfffe;
    PUSH(AR1);
    SP += -1;
    T2 = IOPORT[0x282d];
    AR1 = IOPORT[0x282c];
    SP[0x0] = AR1;
    AR1 = IOPORT[0x2829];
    AR2 = IOPORT[0x2828];
    SP[0x0] = AR2;
    TC1 = (word_3228 >> 0) & 1;
    if (!TC1) goto loc_160F6;
    AR2 = word_3232;
    if (AR2 == 0) goto loc_160AE;
    AR3 = 0x400;
    AR2 = word_3210;
    TC1 = ((uint)AR2 < AR3);
    if (!TC1) AR2 = 0;
    AC0 = (0 << 16);
    AC0 = AC0 | 0x500;
    AC1 = AR2 & 0xffff;
    AC0 += AC1;
    XAR3 = AC0;
    AC1 = AR1 & 0xffc0;
    *AR3 = AC1;
    SATA = 0;
    AR1 = 0x400;
    AR2 += 1;
    TC1 = ((uint)AR2 < AR1);
    if (!TC1) AR2 = 0;
    word_3210 = AR2;
    SMUL = 1;
    sub_16807();
loc_160AE:
    AR1 = word_3230;
    if (AR1 == 0) goto loc_160E8;
    AR1 = word_321C;
    AC0 = (0 << 16);
    AC1 = AR1 & 0xffff;
    AC0 = AC0 | 0xd00;
    AC0 += AC1;
    XAR3 = AC0;
    *AR3 = T2;
    SATA = 0;
    AR2 = 0x400;
    AR1 += 1;
    TC1 = ((uint)AR1 >= AR2);
    if (!TC1)  /* next instruction */
    word_321C = AR1;
    if (TC1)  /* next instruction */
    word_321C = 0;
loc_160E8:
    word_323C += 1;
    word_323E += 1;
loc_160F6:
    SP += 1;
    SP = POP();
    BSAC = POP();
    BSA67 = POP();
    BSA45 = POP();
    BSA23 = POP();
    BSA01 = POP();
    TRN1 = POP();
    TRN0 = POP();
    XCDP = POP();
    RPTC = POP();
    CSR = POP();
    REA1H = POP();
    REA1L = POP();
    RSA1H = POP();
    RSA1L = POP();
    BRC1 = POP();
    BRS1 = POP();
    REA0H = POP();
    REA0L = POP();
    RSA0H = POP();
    RSA0L = POP();
    BRC0 = POP();
    BK47 = POP();
    BK03 = POP();
    BKC = POP();
    XAR4 = POP();
    XAR3 = POP();
    XAR2 = POP();
    XAR1 = POP();
    XAR0 = POP();
    T2 = POP();
    T1 = POP();
    T0 = POP();
    AC3H = POP();
    dbl(AC3) = POP();
    AC2G = POP();
    dbl(AC2) = POP();
    AC1G = POP();
    dbl(AC1) = POP();
    AC0G = POP();
    dbl(AC0) = POP();
    ST3_55 = POP();
    return;  /* from interrupt */
}

/* @@ 0x00016171 sub_16171 | 28B | lifted | callers(1): sub_16932 */
void sub_16171(void)
{
    *(IFR0) = -1;
    *(IFR1) = -1;
    *(0) = 0;
    *(IER1) = 0;
    return;
}

/* @@ 0x0001618D sub_1618D | 13B | lifted | callers(3): sub_1619A, sub_1638A, sub_16932 */
void sub_1618D(void)
{
    word_9460 = T0;
    word_9462 = 0;
    return;
}

/* @@ 0x0001619A sub_1619A | 98B | lifted | callers(3): sub_133B3, sub_1638A, sub_16932 */
void sub_1619A(void)
{
    SP += -1;
    sub_1689E();
    sub_14AC5();
    sub_146EF();
    sub_15CF2();
    TC1 = (word_9460 == 3);
    if (!TC1) goto loc_161D4;
    word_945A = 0;
    word_9458 = 0;
    sub_14AE7();
    AR1 = word_943C;
    if (AR1 == 0) goto loc_161E7;
    sub_15A36();
    goto loc_161E7;
loc_161D4:
    XAR3 = &word_9438;
    REPEAT(0x11 + 1)  /* next instruction */
    *AR3++ = 0;
    sub_12E84();
    sub_138FE();
loc_161E7:
    sub_1295E();
    sub_12DCC();
    sub_16B1D();
    T0 = 1;
    sub_1618D();
    SP += 1;
    return;
}

/* @@ 0x000161FC sub_161FC | 67B | lifted | callers(1): sub_1638A */
void sub_161FC(void)
{
    *(IFR0) = -1;
    *(IFR1) = -1;
    *(0) = 0;
    *(IER1) = 0;
    TC1 = (*(IVPD) == 255);
    if (!TC1) goto loc_1622F;
    TC1 = (*(IVPH) == 255);
    if (TC1) T0 = 1;
    if (TC1) goto loc_16231;
loc_1622F:
    T0 = 0;
loc_16231:
    *(IVPD) = 1;
    *(IVPH) = 1;
    return;
}

/* @@ 0x0001623F sub_1623F | 278B | lifted | callers(1): sub_1638A */
void sub_1623F(void)
{
    SP += -1;
    AR1 = word_9462;
    if (AR1 == 0) goto loc_162EB;
    AR2 = 1;
    TC1 = (AR1 == AR2);
    if (TC1) goto loc_1628D;
    AR2 = 2;
    TC1 = (AR1 == AR2);
    if (!TC1) goto loc_16351;
    sub_14615();
    if (T0 == 0) goto loc_16351;
    word_9458 = 0;
    T0 = 0;
    sub_1393B();
    sub_14686();
    sub_14AE7();
    AR1 = word_943C;
    if (AR1 == 0) goto loc_16284;
    sub_15A36();
loc_16284:
    word_9462 = 0;
    goto loc_16351;
loc_1628D:
    AR1 = word_945A;
    if (AR1 != 0) goto loc_16351;
    AR1 = word_943C;
    AR2 = word_9464;
    TC1 = (AR2 != AR1);
    if (TC1) goto loc_162C3;
    if (AR1 != 0) goto loc_162B6;
    sub_1299A();
    word_9462 = 2;
    goto loc_16351;
loc_162B6:
    sub_1579F();
    word_9462 = 2;
    goto loc_16351;
loc_162C3:
    word_9458 = 0;
    T0 = 0;
    sub_1393B();
    sub_14686();
    sub_14AE7();
    AR1 = word_943C;
    if (AR1 == 0) goto loc_162E2;
    sub_15A36();
loc_162E2:
    word_9462 = 0;
    goto loc_16351;
loc_162EB:
    AR1 = word_943C;
    if (AR1 != 0) goto loc_1631F;
    AR2 = word_945A;
    if (AR2 == 0) goto loc_16351;
    word_9464 = AR1;
    sub_14AD4();
    word_9458 = 1;
    sub_1469B();
    T0 = word_9458;
    sub_1393B();
    word_9462 = 1;
    goto loc_16351;
loc_1631F:
    AR2 = word_945A;
    if (AR2 == 0) goto loc_16351;
    word_9464 = AR1;
    sub_14AD4();
    sub_15A00();
    word_9458 = 1;
    sub_1469B();
    sub_157BB();
    T0 = word_9458;
    sub_1393B();
    word_9462 = 1;
loc_16351:
    SP += 1;
    return;
}

/* @@ 0x00016355 sub_16355 | 53B | lifted | callers(1): sub_1638A */
void sub_16355(void)
{
    SP += -1;
    sub_149C0();
    sub_156C5();
    AR1 = word_9458;
    if (AR1 == 0) goto loc_1637E;
    AR1 = word_943C;
    if (AR1 != 0) goto loc_16374;
    sub_1473C();
    goto loc_16382;
loc_16374:
    sub_1486F();
    sub_13D0B();
    goto loc_16382;
loc_1637E:
    sub_14B17();
loc_16382:
    sub_14CF8();
    SP += 1;
    return;
}

/* @@ 0x0001638A sub_1638A | 137B | lifted | callers(1): sub_198D0 */
void sub_1638A(void)
{
    SP += -1;
    INTM = 1;
    sub_161FC();
    if (T0 != 0) goto loc_1639F;
    T0 = 2;
    sub_1618D();
    goto loc_163A4;
loc_1639F:
    T0 = 0;
    sub_1618D();
loc_163A4:
    sub_16C1E();
    sub_16C3E();
    sub_16995();
    sub_14EE6();
    sub_11ED0();
    sub_122B8();
    sub_12AEA();
    sub_140ED();
    sub_138F1();
    word_945C = 0;
    word_945E = 0;
    TC1 = (word_9460 == 2);
    if (!TC1) goto loc_163EA;
    word_943C = 1;
    sub_1619A();
    sub_138FE();
loc_163EA:
    INTM = 0;
    TC1 = (word_9460 == 1);
    if (!TC1) goto loc_163FB;
loc_163F5:
    sub_1623F();
    sub_16355();
loc_163FB:
    sub_138CF();
    sub_1695C();
    sub_14A30();
    TC1 = (word_9460 == 1);
    if (!TC1) goto loc_163FB;
    goto loc_163F5;
}

/* @@ 0x00016413 sub_16413 | 36B | lifted | callers(1): sub_16437 */
void sub_16413(void)
{
    AR1 = uns(low_byte(word_5BFA));
    AC0 = (0 << 16);
    AC1 = AR1 & 0xffff;
    AC0 = AC0 | 0x3dff;
    AC0 += AC1;
    XAR3 = AC0;
    AR1 += 1;
    AR1 = AR1 & 0xff;
    *AR3 = T0;
    word_5BFA = AR1;
    return;
}

/* @@ 0x00016437 sub_16437 | 98B | lifted | callers(1): sub_12E99 */
void sub_16437(void)
{
    SP += -1;
    AR4 = T0;
    sub_16413();
    T0 = T1;
    sub_16413();
    AR1 = 2;
    TC1 = ((uint)AR4 == AR1);
    if (TC1) goto loc_16468;
    AR1 = AR4 - 3;
    BRC0 = AR1;
    AR2 = 0;
    BLOCK_REPEAT(BRC + 1, loc_16466)  /* loop through loc_16466 */
    AC1 = AR2 & 0xffff;
    AC0 = XAR0;
    AC0 += AC1;
    XAR3 = AC0;
    T0 = *AR3;
    sub_16413();
loc_16466:
    AR2 += 1;
loc_16468:
    T0 = 0xff;
    sub_16413();
    INTM = 1;
    AR1 = IOPORT[0x1c0a];
    AR1 |= 1 << SP[0xf];
    IOPORT[0x1c0a] = AR1;
    INTM = 0;
    word_7E00 = 4;
    word_7DFE = 1;
    word_7E02 = 1;
    SP += 1;
    return;
}

/* @@ 0x00016499 sub_16499 | 22B | lifted | callers(2): sub_12EBC, sub_1695C */
void sub_16499(void)
{
    AR1 = word_5BFC;
    AR2 = word_5BFA;
    T0 = 0;
    TC1 = ((uint)AR2 == AR1);
    if (!TC1) T0 = 1;
    return;
}

/* @@ 0x000164AF sub_164AF | 116B | lifted | callers(2): sub_133B3, sub_1384F */
void sub_164AF(void)
{
    AR3 = T0;
    AR1 = word_5BF6;
    AR2 = AR1 & 0xfff;
    AR1 = word_5BF8;
    AR1 = AR1 & 0xfff;
    TC1 = ((uint)AR1 < AR2);
    if (TC1) goto loc_164E4;
    TC1 = ((uint)AR2 < AR1);
    if (!TC1) T0 = 0;
    if (!TC1) goto locret_16521;
    AR2 -= AR1;
    T0 = AR2 + 0x1000;
    TC1 = ((uint)AR3 < T0);
    if (TC1) goto loc_164F5;
    goto loc_164F7;
loc_164E4:
    T0 = AR2;
    T0 -= AR1;
    TC1 = ((uint)AR2 == AR1);
    if (TC1) goto locret_16521;
    TC1 = ((uint)AR3 >= T0);
    if (TC1) goto loc_164F7;
loc_164F5:
    T0 = AR3;
loc_164F7:
    if (T0 == 0) goto loc_1651C;
    AR2 = T0 - 1;
    BRC0 = AR2;
    XAR3 = &word_5BF6;
    BLOCK_REPEAT(BRC + 1, loc_1651A)  /* loop through loc_1651A */
    AC1 = AR1 & 0xffff;
    AC0 = XAR3;
    AC0 += AC1;
    XAR2 = AC0;
    AR1 += 1;
    AR1 = AR1 & 0xfff;
    AR2 = *(AR2 + 4);
loc_1651A:
    *AR0++ = AR2;
loc_1651C:
    word_5BF8 = AR1;
locret_16521:
    return;
}

/* @@ 0x00016523 sub_16523 | 22B | lifted | callers(2): sub_1384F, sub_1695C */
void sub_16523(void)
{
    AR1 = word_5BF8;
    AR2 = word_5BF6;
    T0 = 0;
    TC1 = ((uint)AR2 == AR1);
    if (!TC1) T0 = 1;
    return;
}

/* @@ 0x00016539 sub_16539 | 33B | lifted | callers(2): sub_12E62, sub_138F1 */
void sub_16539(void)
{
    SP += -1;
    XAR3 = &word_5BF6;
    REPEAT(0x1106 + 1)  /* next instruction */
    *AR3++ = 0;
    sub_16A9A();
    AR1 = IOPORT[0x1c0a];
    AR1 &= ~(1 << SP[0xf]);
    IOPORT[0x1c0a] = AR1;
    SP += 1;
    return;
}

/* @@ 0x0001655A sub_1655A | 58B | lifted | callers(0):  */
void sub_1655A(void)
{
    AC0 = XAR0;
    AC2 = T0;
    AC3 = T1;
    AR1 = BFXTR(0xfff8, AC2);
    AC1 = AR1 & 0xffff;
    AC0 += AC1;
    || AR1 = ~AC2;
    XAR3 = AC0;
    AC0 = (0 << 16);
    AC1 = AR1 & 7;
    AC0 = AC0 | 0x52d9;
    AC0 += AC1;
    XAR2 = AC0;
    AC0 = (ulong)AC2 << 1;
    AR1 = *AR2;
    || AR2 = ~AC0;
    T1 = AR2 & 0xe;
    AC0 = (ulong)AC3 << T1;
    || AR1 = ~AR1;
    AR1 = AR1 & *AR3;
    AR1 |= AC0;
    *AR3 = AR1;
    return;
}

/* @@ 0x00016594 sub_16594 | 58B | lifted | callers(0):  */
void sub_16594(void)
{
    AC1 = XAR0;
    AC3 = T0;
    AR1 = ~AC3;
    AC0 = (0 << 16);
    AC2 = AR1 & 7;
    AC0 = AC0 | 0x52d9;
    AR1 = BFXTR(0xfff8, AC3);
    AC0 += AC2;
    AC2 = AR1 & 0xffff;
    AC1 += AC2;
    XAR3 = AC1;
    AR1 = *AR3;
    XAR3 = AC0;
    AR1 = AR1 & *AR3;
    AC1 = (ulong)AC3 << 1;
    AC0 = AR1 & 0xffff;
    || AR1 = ~AC1;
    AR1 = AR1 & 0xe;
    T1 = -AR1;
    AC0 = AC0 << T1;
    T0 = AC0;
    return;
}

/* @@ 0x000165CE sub_165CE | 48B | lifted | callers(2): sub_13D96, sub_14198 */
void sub_165CE(void)
{
    AC0 = XAR0;
    AC1 = T0;
    AR1 = BFXTR(0xfff8, AC1);
    AC2 = AR1 & 0xffff;
    AC0 += AC2;
    XAR3 = AC0;
    AC0 = (0 << 16);
    || AR1 = ~AC1;
    AC0 = AC0 | 0x5266;
    AC1 = AR1 & 7;
    AC0 += AC1;
    XAR2 = AC0;
    AR2 = *AR2;
    AR1 = AR2 | *AR3;
    AR2 = ~AR2;
    if (T1 == 0) AR1 &= AR2;
    *AR3 = AR1;
    return;
}

/* @@ 0x000165FE sub_165FE | 48B | lifted | callers(1): sub_14201 */
void sub_165FE(void)
{
    AC0 = XAR0;
    AC1 = T0;
    AR1 = BFXTR(0xfff0, AC1);
    AC2 = AR1 & 0xffff;
    AC0 += AC2;
    XAR3 = AC0;
    AC0 = (0 << 16);
    || AR1 = ~AC1;
    AC0 = AC0 | 0x5266;
    AC1 = AR1 & 0xf;
    AC0 += AC1;
    XAR2 = AC0;
    AR2 = *AR2;
    AR1 = AR2 | *AR3;
    AR2 = ~AR2;
    if (T1 == 0) AR1 &= AR2;
    *AR3 = AR1;
    return;
}

/* @@ 0x0001662E sub_1662E | 46B | lifted | callers(0):  */
void sub_1662E(void)
{
    AC1 = XAR0;
    AC3 = T0;
    AR1 = ~AC3;
    AC0 = (0 << 16);
    AC2 = AR1 & 7;
    AC0 = AC0 | 0x5266;
    AR1 = BFXTR(0xfff8, AC3);
    AC0 += AC2;
    AC2 = AR1 & 0xffff;
    AC1 += AC2;
    XAR3 = AC1;
    AR1 = *AR3;
    XAR3 = AC0;
    AR1 = AR1 & *AR3;
    T0 = 0;
    if (AR1 != 0) T0 = 1;
    return;
}

/* @@ 0x0001665C sub_1665C | 46B | lifted | callers(3): sub_13EEE, sub_14201, sub_1483C */
void sub_1665C(void)
{
    AC1 = XAR0;
    AC3 = T0;
    AR1 = ~AC3;
    AC0 = (0 << 16);
    AC2 = AR1 & 0xf;
    AC0 = AC0 | 0x5266;
    AR1 = BFXTR(0xfff0, AC3);
    AC0 += AC2;
    AC2 = AR1 & 0xffff;
    AC1 += AC2;
    XAR3 = AC1;
    AR1 = *AR3;
    XAR3 = AC0;
    AR1 = AR1 & *AR3;
    T0 = 0;
    if (AR1 != 0) T0 = 1;
    return;
}

/* @@ 0x0001668A isr_PROG2_3_I2S1 | 284B | lifted | callers(0):  */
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
    if (!TC1) goto loc_16730;
    AR1 = IOPORT[0x353c];
    AR4 = AR1 & 0xff;
    AR1 = word_5BF6;
    AR1 = AR1 & 0xfff;
    AC0 = (0 << 16);
    AC1 = AR1 & 0xffff;
    AC0 = AC0 | 0x2dff;
    AC0 += AC1;
    XAR3 = AC0;
    SATA = 0;
    AR1 += 1;
    AR1 = AR1 & 0xfff;
    *AR3 = AR4;
    word_5BF6 = AR1;
    TC1 = (word_7DFE == 1);
    if (!TC1) goto loc_16730;
    word_7E00 += -1;
    AR1 = word_7E00;
    if (AR1 != 0) goto loc_16730;
    word_7DFE = 0;
    AR1 = IOPORT[0x1c0a];
    AR1 &= ~(1 << SP[0xf]);
    IOPORT[0x1c0a] = AR1;
loc_16730:
    TC1 = (AR2 >> SP[0]) & 1;
    if (!TC1) goto loc_16789;
    TC1 = (word_7E02 == 1);
    if (!TC1) goto loc_16781;
    AR2 = uns(low_byte(word_5BFC));
    AR1 = uns(low_byte(word_5BFA));
    TC1 = ((uint)AR1 != AR2);
    if (!TC1)  /* next instruction */
    word_7E02 = 0;
    if (!TC1) AR1 = 0xff;
    if (!TC1) goto loc_16785;
    AC0 = (0 << 16);
    AC1 = AR2 & 0xffff;
    AC0 = AC0 | 0x3dff;
    AC0 += AC1;
    XAR3 = AC0;
    SATA = 0;
    AR2 += 1;
    AR1 = *AR3;
    || AR2 = AR2 & 0xff;
    word_5BFC = AR2;
    goto loc_16785;
loc_16781:
    AR1 = 0xff;
loc_16785:
    IOPORT[0x3538] = AR1;
loc_16789:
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

/* @@ 0x000167A6 sub_167A6 | 97B | lifted | callers(1): sub_15091 */
void sub_167A6(void)
{
    AC2 = AR0;
    XAR3 = &word_2B638;
    AC1 = uns(word_2CE38);
    AC0 = XAR3;
    AC0 += AC1;
    XAR2 = AC0;
    *AR2 = T0;
    AC1 = uns(word_2CE38);
    AC0 = XAR3;
    AC0 += AC1;
    XAR2 = AC0;
    *(AR2 + 0x400) = T1;
    AR2 = word_2CE38;
    AC0 = XAR3;
    AC1 = AR2 & 0xffff;
    AC0 += AC1;
    XAR3 = AC0;
    AR4 = AR2 + 1;
    word_2CE38 = AR4;
    AC1 = (ulong)AC2 << 8;
    || AR1 = AR1 & 0xff;
    AR1 += AC1;
    *(AR3 + 0x800) = AR1;
    AR2 = 0x400;
    AR1 = word_2CE38;
    TC1 = ((uint)AR1 < AR2);
    if (!TC1)  /* next instruction */
    word_2CE38 = 0;
    return;
}

/* @@ 0x00016807 sub_16807 | 151B | lifted | callers(1): isr_PROG1_I2S0_RX */
void sub_16807(void)
{
    AR1 = word_945E;
    if (AR1 == 0) goto locret_1689C;
    AR1 = word_2CE3C;
    if (AR1 != 0) goto loc_16830;
    AR2 = 0x100;
    AR1 = word_2CE38;
    TC1 = ((uint)AR2 >= AR1);
    if (!TC1)  /* next instruction */
    word_2CE3C = 1;
    goto locret_1689C;
loc_16830:
    AC0 = (1 << 16);
    AC1 = uns(word_2CE3A);
    AC0 = AC0 | 0x631c;
    AC0 += AC1;
    XAR3 = AC0;
    AC0 = *AR3;
    AR3 = AC0 & 1;
    AR2 = 5;
    AR1 = BFXTR(0xff00, AC0);
    TC1 = ((uint)AR2 >= AR1);
    if (!TC1)  /* next instruction */
    AR1 = IOPORT[0x1c0a];
    AR1 |= 1 << SP[0xe];
    if (!TC1)  /* next instruction */
    IOPORT[0x1c0a] = AR1;
    if (TC1)  /* next instruction */
    AR1 = IOPORT[0x1c0a];
    AR1 &= ~(1 << SP[0xe]);
    if (TC1)  /* next instruction */
    IOPORT[0x1c0a] = AR1;
    AC1 = AR3 & 1;
    AC0 = IOPORT[0x1c0a];
    AC0 &= ~(1 << SP[0xd]);
    AC0 |= (AC1 << 13);
    IOPORT[0x1c0a] = AC0;
    word_2CE3A += 1;
    AR2 = 0x400;
    AR1 = word_2CE3A;
    TC1 = ((uint)AR1 < AR2);
    if (!TC1)  /* next instruction */
    word_2CE3A = 0;
locret_1689C:
    return;
}

/* @@ 0x0001689E sub_1689E | 14B | lifted | callers(1): sub_1619A */
void sub_1689E(void)
{
    XAR3 = &word_2B638;
    REPEAT(0xc04 + 1)  /* next instruction */
    *AR3++ = 0;
    return;
}

/* @@ 0x000168AC sub_168AC | 102B | lifted | callers(1): sub_1695C */
void sub_168AC(void)
{
    SP += -1;
    IOPORT[0x1c3a] = 0x50;
    IOPORT[0x1c3b] = 9;
loc_168B8:
    TC1 = (IOPORT[0x1c3a] >> 7) & 1;
    if (!TC1) goto loc_168B8;
loc_168C0:
    TC1 = (IOPORT[0x1c3b] & 6) != 0;
    if (!TC1) goto loc_168C0;
    sub_16BE5();
    *(0) = 0;
    *(IER1) = 0;
    *(IFR0) = -1;
    *(IFR1) = -1;
    *(0) |= 4;
    INTM = 0;
    TC1 = (IOPORT[0x1c09] >> 0) & 1;
    if (!TC1) goto loc_1690E;
    IOPORT[0x1c02] = -1;
    IOPORT[0x1c03] = 0xff;
    REPEAT(6 + 1)  /* next instruction */
    INTM = 1;
loc_1690E:
    SP += 1;
    return;
}

/* @@ 0x00016912 sub_16912 | 32B | lifted | callers(2): sub_16932, sub_16995 */
void sub_16912(void)
{
    IOPORT[0x1c02] = 0x3cf9;
    IOPORT[0x1c03] = 0x3d;
    IOPORT[0x1c3a] = 0;
    IOPORT[0x1c3b] = 0;
    IOPORT[SAMPLE] = 0xe;
    IDLE();
    return;
}

/* @@ 0x00016932 sub_16932 | 42B | lifted | callers(1): sub_1695C */
void sub_16932(void)
{
    SP += -1;
    INTM = 1;
    sub_16912();
    sub_16B6E();
    sub_16171();
    T0 = 3;
    sub_1618D();
    sub_16C3E();
    sub_12E62();
    sub_1619A();
    SP += 1;
    return;
}

/* @@ 0x0001695C sub_1695C | 57B | lifted | callers(1): sub_1638A */
void sub_1695C(void)
{
    SP += -1;
    TC1 = (IOPORT[0x1c09] >> 0) & 1;
    if (!TC1) goto loc_16991;
    AR1 = word_9490;
    if (AR1 == 0) goto loc_16991;
    sub_16523();
    if (T0 != 0) goto loc_16991;
    sub_16499();
    if (T0 != 0) goto loc_16991;
    INTM = 1;
    word_9492 = 0;
    sub_168AC();
    sub_16932();
    INTM = 0;
loc_16991:
    SP += 1;
    return;
}

/* @@ 0x00016995 sub_16995 | 21B | lifted | callers(1): sub_1638A */
void sub_16995(void)
{
    SP += -1;
    sub_16912();
    word_9490 = 1;
    word_9492 = 1;
    SP += 1;
    return;
}

/* @@ 0x000169AA sub_169AA | 118B | lifted | callers(1): sub_16A5A */
void sub_169AA(void)
{
    AR1 = T0;
    AC0 = AR1 & 7;
    AC1 = (ulong)AC0 << 12;
loc_169B2:
    AR2 = IOPORT[0x7012];
    AR2 &= ~(1 << SP[0xb]);
    IOPORT[0x7012] = AR2;
    AR2 = IOPORT[0x7012];
    AR2 |= 1 << SP[0xa];
    IOPORT[0x7012] = AR2;
    AR2 = IOPORT[0x7012];
    AR2 = AR2 & 0x8fff;
    AR2 |= AC1;
    IOPORT[0x7012] = AR2;
    AR2 = IOPORT[0x7012];
    AR2 |= 1 << SP[0xf];
    IOPORT[0x7012] = AR2;
loc_169E1:
    TC1 = (IOPORT[0x7014] >> 0xf) & 1;
    if (!TC1) goto loc_169E1;
    TC1 = (IOPORT[0x7014] >> 0xf) & 1;
    if (!TC1) goto loc_169F8;
loc_169F0:
    TC1 = (IOPORT[0x7014] >> 0xf) & 1;
    if (TC1) goto loc_169F0;
loc_169F8:
    AR2 = IOPORT[0x7014];
    T0 = AR2 & 0x3ff;
    AC0 = IOPORT[0x7012];
    AR2 = BFXTR(0x7000, AC0);
    TC1 = ((uint)AR2 != AR1);
    if (TC1) goto loc_169B2;
    AR1 = IOPORT[0x7012];
    AR1 &= ~(1 << SP[0xc]);
    AR1 = AR1 | 0x6000;
    IOPORT[0x7012] = AR1;
    return;
}

/* @@ 0x00016A20 sub_16A20 | 50B | lifted | callers(1): sub_16C1E */
void sub_16A20(void)
{
    AR1 = IOPORT[0x7016];
    AR1 = AR1 & 0x8000;
    AR1 = AR1 | 0x67;
    IOPORT[0x7016] = AR1;
    IOPORT[0x7018] = 0x3104;
    IOPORT[0x701a] = 0;
    XAR3 = &word_9466;
    REPEAT(3 + 1)  /* next instruction */
    *AR3++ = 0;
    XAR3 = &word_946E;
    REPEAT(3 + 1)  /* next instruction */
    *AR3++ = 0;
    return;
}

/* @@ 0x00016A52 sub_16A52 | 8B | lifted | callers(2): sub_12EBC, sub_16C1E */
void sub_16A52(void)
{
    XAR0 = &word_946E;
    return;
}

/* @@ 0x00016A5A sub_16A5A | 64B | lifted | callers(1): sub_16C1E */
void sub_16A5A(void)
{
    PUSH(T2);
    PUSH(T3);
    SP += -1;
    XAR4 = &word_9466;
    XAR3 = &word_946E;
    T1 = 0;
    T2 = 4;
    T3 = 0x13a;
loc_16A74:
    T0 = T1 + 2;
    sub_169AA();
    *AR4++ = T0;
    TC1 = (T3 < T0);
    AR1 = 0;
    if (TC1) AR1 = 1;
    *AR3++ = AR1;
    T1 += 1;
    TC1 = (T1 < T2);
    if (TC1) goto loc_16A74;
    SP += 1;
    T3 = POP();
    T2 = POP();
    return;
}

/* @@ 0x00016A9A sub_16A9A | 118B | lifted | callers(1): sub_16539 */
void sub_16A9A(void)
{
    TC1 = (IOPORT[0x1c05] >> 5) & 1;
    if (!TC1) goto loc_16AA9;
loc_16AA1:
    TC1 = (IOPORT[0x1c05] >> 5) & 1;
    if (TC1) goto loc_16AA1;
loc_16AA9:
    IOPORT[0x3510] = 0x17;
loc_16AAE:
    TC1 = (IOPORT[0x3514] >> 0) & 1;
    if (!TC1) goto loc_16AAE;
    IOPORT[0x3520] = 1;
    IOPORT[0x3528] = 4;
    IOPORT[0x352d] = 1;
    IOPORT[0x352c] = 0x3c3;
    IOPORT[0x3518] = 5;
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

/* @@ 0x00016B10 sub_16B10 | 13B | lifted | callers(0):  */
void sub_16B10(void)
{
    AR1 = IOPORT[0x3534];
    AR1 &= ~(1 << SP[0]);
    IOPORT[0x3534] = AR1;
    return;
}

/* @@ 0x00016B1D sub_16B1D | 42B | lifted | callers(1): sub_1619A */
void sub_16B1D(void)
{
    IOPORT[0x2800] = 0x60;
    IOPORT[0x2804] = 0x1c;
    IOPORT[0x2814] = 0x28;
    AR1 = IOPORT[0x2800];
    AR1 |= 1 << SP[0xf];
    IOPORT[0x2800] = AR1;
    *(0) |= 0x80;
    *(0) |= 0x20;
    return;
}

/* @@ 0x00016B47 nullsub_3 | 2B | lifted | callers(0):  */
void nullsub_3(void)
{
    return;
}

/* @@ 0x00016B49 sub_16B49 | 37B | lifted | callers(0):  */
void sub_16B49(void)
{
    *(0) &= 0xff7f;
    AR1 = IOPORT[0x4009];
    AR1 &= ~(1 << SP[0]);
    IOPORT[0x4009] = AR1;
    AR1 = IOPORT[0x4008];
    AR1 &= ~(1 << SP[0]);
    IOPORT[0x4008] = AR1;
    IOPORT[0x4024] = 0x405;
    return;
}

/* @@ 0x00016B6E sub_16B6E | 98B | lifted | callers(3): sub_16932, sub_16BD0, sub_16BF5 */
void sub_16B6E(void)
{
    SP += -1;
    IOPORT[0x1c1f] = 0;
    REPEAT(4 + 1)  /* next instruction */
    IOPORT[0x1c22] = 0x4000;
    AC0 = word_947C;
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
    sub_19A50();
    dbl(dword_9478) = AC0;
    IOPORT[0x1c1f] = 1;
    ST3_55 |= 4;
    IOPORT[0x1c24] = -0x8000;
    SP += 1;
    return;
}

/* @@ 0x00016BD0 sub_16BD0 | 14B | lifted | callers(1): sub_133B3 */
void sub_16BD0(void)
{
    SP += -1;
    word_947C = T0;
    sub_16B6E();
    SP += 1;
    return;
}

/* @@ 0x00016BDE sub_16BDE | 7B | lifted | callers(1): sub_133B3 */
void sub_16BDE(void)
{
    T0 = word_947C;
    return;
}

/* @@ 0x00016BE5 sub_16BE5 | 16B | lifted | callers(1): sub_168AC */
void sub_16BE5(void)
{
    IOPORT[0x1c1f] = 0;
    REPEAT(4 + 1)  /* next instruction */
    IOPORT[0x1c22] = 0x2000;
    return;
}

/* @@ 0x00016BF5 sub_16BF5 | 33B | lifted | callers(1): sub_16C1E */
void sub_16BF5(void)
{
    SP += -1;
    XAR3 = &dword_9478;
    REPEAT(3 + 1)  /* next instruction */
    *AR3++ = 0;
    XAR3 = &word_A64A;
    AR1 = *(AR3 + T0);
    word_947C = AR1;
    sub_16B6E();
    SP += 1;
    return;
}

/* @@ 0x00016C16 sub_16C16 | 8B | lifted | callers(0):  */
void sub_16C16(void)
{
    AC0 = dbl(dword_9478);
    return;
}

/* @@ 0x00016C1E sub_16C1E | 32B | lifted | callers(1): sub_1638A */
void sub_16C1E(void)
{
    SP += -1;
    sub_16A20();
    sub_16A5A();
    sub_16A52();
    AR0++;
    AC0 = *AR0++;
    AC1 = *AR0;
    AC0 |= (AC1 << 1);
    T0 = AC0;
    sub_16BF5();
    SP += 1;
    return;
}

/* @@ 0x00016C3E sub_16C3E | 129B | lifted | callers(2): sub_1638A, sub_16932 */
void sub_16C3E(void)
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

/* @@ 0x00016CBF sub_16CBF | 17B | lifted | callers(1): sub_13D0B */
void sub_16CBF(void)
{
    T0 = T1;
    SP += -1;
    T1 = AR3;
    XAR3 = dbl(SP[0x2]);
    sub_24CE8();
    SP += 1;
    return;
}

/* @@ 0x00016CD0 sub_16CD0 | 17B | lifted | callers(1): sub_13EEE */
void sub_16CD0(void)
{
    T1 = AR2;
    AR2 = AR3;
    SP += -1;
    XAR3 = AR4;
    sub_28C0C();
    SP += 1;
    return;
}

/* @@ 0x00016CE1 sub_16CE1 | 10B | lifted | callers(1): sub_1414E */
void sub_16CE1(void)
{
    SP += -1;
    sub_24D41();
    SP += 1;
    return;
}

/* @@ 0x00016CEB sub_16CEB | 10B | lifted | callers(0):  */
void sub_16CEB(void)
{
    SP += -1;
    sub_28C83();
    SP += 1;
    return;
}

/* @@ 0x00016CF5 sub_16CF5 | 10B | lifted | callers(1): sub_13EEE */
void sub_16CF5(void)
{
    SP += -1;
    sub_28CBA();
    SP += 1;
    return;
}

/* @@ 0x00016CFF nullsub_4 | 2B | lifted | callers(0):  */
void nullsub_4(void)
{
    return;
}

/* @@ 0x00016D01 nullsub_5 | 2B | lifted | callers(0):  */
void nullsub_5(void)
{
    return;
}

/* @@ 0x00016D03 sub_16D03 | 10B | lifted | callers(1): sub_1432E */
void sub_16D03(void)
{
    SP += -1;
    sub_24D78();
    SP += 1;
    return;
}

/* @@ 0x00016D0D sub_16D0D | 10B | lifted | callers(3): sub_14425, sub_14466, sub_144B0 */
void sub_16D0D(void)
{
    SP += -1;
    sub_28CF4();
    SP += 1;
    return;
}

/* @@ 0x00016D17 nullsub_6 | 2B | lifted | callers(0):  */
void nullsub_6(void)
{
    return;
}

/* @@ 0x00016D19 sub_16D19 | 10B | lifted | callers(1): sub_13EEE */
void sub_16D19(void)
{
    SP += -1;
    sub_28DF5();
    SP += 1;
    return;
}

/* @@ 0x00016D23 sub_16D23 | 10B | lifted | callers(1): sub_13D0B */
void sub_16D23(void)
{
    SP += -1;
    sub_250C6();
    SP += 1;
    return;
}

/* @@ 0x00016D2D sub_16D2D | 4B | lifted | callers(0):  */
void sub_16D2D(void)
{
    T0 = 0;
    return;
}

/* @@ 0x00016D31 sub_16D31 | 4B | lifted | callers(0):  */
void sub_16D31(void)
{
    T0 = 0;
    return;
}

/* @@ 0x00016D35 sub_16D35 | 4B | lifted | callers(0):  */
void sub_16D35(void)
{
    T0 = 0;
    return;
}

/* @@ 0x00016D39 sub_16D39 | 4B | lifted | callers(0):  */
void sub_16D39(void)
{
    T0 = 0;
    return;
}

/* @@ 0x00016D3D sub_16D3D | 38B | lifted | callers(0):  */
void sub_16D3D(void)
{
    if (T0 == 0) goto locret_16D61;
    AR2 = T0 - 1;
    BRC0 = AR2;
    BLOCK_REPEAT(BRC + 1, loc_16D5F)  /* loop through loc_16D5F */
    || AR3 = 0;
    TC1 = (AR3 >> SP[0]) & 1;
    if (!TC1) AR2 = uns(high_byte(*AR1));
    if (!TC1) *AR0++ = AR2;
    if (TC1) AR2 = uns(low_byte(*AR1++));
    if (TC1) *AR0++ = AR2;
loc_16D5F:
    AR3 += 1;
locret_16D61:
    return;
}

/* @@ 0x00016D63 sub_16D63 | 45B | lifted | callers(0):  */
void sub_16D63(void)
{
    if (T0 == 0) goto locret_16D8E;
    AR2 = T0 - 1;
    BRC0 = AR2;
    BLOCK_REPEAT(BRC + 1, loc_16D8C)  /* loop through loc_16D8C */
    || AR3 = 0;
    TC1 = (AR3 >> SP[0]) & 1;
    if (!TC1) AC0 = *AR1++;
    AC0 = (ulong)AC0 << 8;
    if (!TC1) *AR0 = AC0;
    if (TC1) AR2 = uns(low_byte(*AR1++));
    if (TC1) AR2 = AR2 | *AR0;
    if (TC1) *AR0++ = AR2;
loc_16D8C:
    AR3 += 1;
locret_16D8E:
    return;
}

/* @@ 0x00016D90 sub_16D90 | 4B | lifted | callers(0):  */
void sub_16D90(void)
{
    T0 = 0;
    return;
}

/* @@ 0x00016D94 sub_16D94 | 10B | lifted | callers(4): sub_1432E, sub_14425, sub_14466, sub_144B0 */
void sub_16D94(void)
{
    SP += -1;
    sub_26A16();
    SP += 1;
    return;
}

/* @@ 0x00016D9E sub_16D9E | 10B | lifted | callers(1): sub_13EEE */
void sub_16D9E(void)
{
    SP += -1;
    sub_26664();
    SP += 1;
    return;
}

/* @@ 0x00016DA8 sub_16DA8 | 4B | lifted | callers(0):  */
void sub_16DA8(void)
{
    T0 = 0;
    return;
}

/* @@ 0x00016DAC sub_16DAC | 4B | lifted | callers(0):  */
void sub_16DAC(void)
{
    T0 = 0;
    return;
}

/* @@ 0x00016DB0 sub_16DB0 | 10B | lifted | callers(1): sub_14201 */
void sub_16DB0(void)
{
    SP += -1;
    sub_2B1B9();
    SP += 1;
    return;
}

/* @@ 0x00016DBA sub_16DBA | 17B | lifted | callers(1): sub_13EEE */
void sub_16DBA(void)
{
    T0 = T1;
    T1 = AR2;
    SP += -1;
    XAR2 = AR3;
    sub_269B9();
    SP += 1;
    return;
}

/* @@ 0x00016DCB isr_INT0 | 50B | lifted | callers(0):  */
void isr_INT0(void)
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
    word_9492 = 1;
    ST3_55 = POP();
    return;  /* from interrupt */
}

/* @@ 0x00016DFD sub_16DFD | 31B | lifted | callers(0):  */
void sub_16DFD(void)
{
    AR2 = T0 - 1;
    BRC0 = AR2;
    BRC1 = 0xf;
    BLOCK_REPEAT(BRC + 1, loc_16E16)  /* loop through loc_16E16 */
    || AR1 = 0;
    AR2 = *AR0;
    || BLOCK_REPEAT(BRC + 1, loc_16E14)  /* loop through loc_16E14 */
    AR3 = AR2 & 1;
    AR1 += AR3;
loc_16E14:
    AR2 = (ulong)AR2 >> 1;
loc_16E16:
    AR0++;
    T0 = AR1;
    return;
}

/* @@ 0x00016E1C isr_unhandled | 2B | lifted | callers(0):  */
void isr_unhandled(void)
{
    return;
}

/* @@ 0x00019770 sub_19770 | 161B | lifted | callers(1): sub_1991B */
void sub_19770(void)
{
    TC1 = ((uint)AC0 >= AC1);
    AC2 = (ulong)AC0 << 0;
    if (!TC1) AC3 = 0;
    T2 = EXP(AC2);
    || PUSH(T2);
    AC2 = (ulong)AC1 << 0;
    T1 = EXP(AC2);
    T1 -= T2;
    if (!TC1) goto loc_1980A;
    if (AC0 == 0) AC3 = 0;
    if (AC0 == 0) goto loc_1980A;
    if (AC1 == 0) AC3 = (-1 << 16);
    if (AC1 == 0) AC3 = AC3 | 0xffff;
    if (AC1 == 0) goto loc_1980A;
    AR1 = -1;
    || AC2 = (ulong)AC1 << T1;
    TC1 = (T2 != AR1);
    || AC1 = 0;
    if (!TC1) AC1 = 1;
    TC1 = ((uint)AC0 >= AC2);
    AC3 = (ulong)AC1 << T1;
    if (!TC1) AC3 = (ulong)AC3 >> 1;
    if (AC1 == 0) goto loc_197CF;
    TC1 = ((uint)AC0 < AC2);
    if (!TC1) AC0 -= AC2;
    if (!TC1) AC2 = (ulong)AC2 >> 1;
    if (TC1) AC2 = (ulong)AC2 >> 1;
    if (TC1) AC0 -= AC2;
    goto loc_197D1;
loc_197CF:
    T1 += 1;
loc_197D1:
    if (T1 <= 0) goto loc_197F4;
    AR1 = T1 - 1;
    BRC0 = AR1;
    BLOCK_REPEAT(BRC + 1, loc_197F1)  /* loop through loc_197F1 */
    TC1 = ((uint)AC0 < AC2);
    || AR1 = 0;
    if (!TC1) AR1 = 1;
    TC1 = ((uint)AC0 < AC2);
    AC1 = AR1;
    if (!TC1) AC0 -= AC2;
    AC1 |= (AC0 << 1);
loc_197F1:
    AC0 = AC1 | 0;
loc_197F4:
    if (T1 == 0) goto loc_1980A;
    AR1 = 0x20;
    AR1 -= T1;
    T1 = AR1;
    AC0 = (ulong)AC0 << T1;
    T1 = -T1;
    AC0 = (ulong)AC0 << T1;
    AC0 |= AC3;
    AC3 = AC0 | 0;
loc_1980A:
    T2 = POP();
    AC0 = AC3 | 0;
    return;
}

/* @@ 0x00019811 sub_19811 | 114B | lifted | callers(1): sub_10133 */
void sub_19811(void)
{
    AC2 = (ulong)AC0 << 0;
    TC1 = ((uint)AC0 >= AC1);
    T2 = EXP(AC2);
    || PUSH(T2);
    AC2 = (ulong)AC1 << 0;
    T1 = EXP(AC2);
    T1 -= T2;
    if (!TC1) goto loc_1987F;
    if (AC0 != 0) goto loc_1982F;
    AC0 = 0;
    goto loc_1987F;
loc_1982F:
    if (AC1 == 0) AC0 = 0;
    if (AC1 == 0) goto loc_1987F;
    AR1 = -1;
    TC1 = (T2 != AR1);
    AC1 = (ulong)AC1 << T1;
    if (TC1) goto loc_19856;
    TC1 = ((uint)AC0 < AC1);
    if (!TC1) AC0 -= AC1;
    if (!TC1) AC1 = (ulong)AC1 >> 1;
    if (TC1) AC1 = (ulong)AC1 >> 1;
    if (TC1) AC0 -= AC1;
    goto loc_19858;
loc_19856:
    T1 += 1;
loc_19858:
    if (T1 <= 0) goto loc_1987B;
    AR1 = T1 - 1;
    BRC0 = AR1;
    BLOCK_REPEAT(BRC + 1, loc_19878)  /* loop through loc_19878 */
    TC1 = ((uint)AC0 < AC1);
    || AR1 = 0;
    if (!TC1) AR1 = 1;
    TC1 = ((uint)AC0 < AC1);
    AC2 = AR1;
    if (!TC1) AC0 -= AC1;
    AC2 |= (AC0 << 1);
loc_19878:
    AC0 = AC2 | 0;
loc_1987B:
    T1 = -T1;
    AC0 = (ulong)AC0 << T1;
loc_1987F:
    T2 = POP();
    return;
}

/* @@ 0x00019883 _auto_init | 76B | lifted | callers(1): _c_int00 */
void _auto_init(void)
{
    SP += -1;
    XAR0 = &_cinit_table;
    AR7 = ~AR0;
    if (AR7 == 0) goto loc_198B9;
loc_19890:
    AR2 = *AR0++;
    if (AR2 == 0) goto loc_198B9;
    AC0 = (uns(*AR0++) << 8);
    || AR2 -= 1;
    AC1 = uns(*AR0++);
    || CSR = AR2;
    AC0 |= (AC1 >> 8);
    AC1 = AC1 & 0xff;
    XAR6 = AC0;
    if (AC1 != 0) goto loc_198B1;
    REPEAT(CSR + 1)  /* next instruction */
    *AR6++ = *AR0++;
    goto loc_19890;
loc_198B1:
    REPEAT(CSR + 1)  /* next instruction */
    *AR6++ = *AR0++;
    goto loc_19890;
loc_198B9:
    XAR6 = &0x7fffff;
    AR7 = ~AR6;
    if (AR7 == 0) goto loc_198CC;
loc_198C3:
    AC0 = dbl(*AR6++);
    if (AC0 == 0) goto loc_198CC;
    (*AC0)();
    goto loc_198C3;
loc_198CC:
    SP += 1;
    return;
}

/* @@ 0x000198D0 sub_198D0 | 75B | lifted | callers(1): _c_int00 */
void sub_198D0(void)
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
    if (!TC1) goto loc_19913;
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
loc_19913:
    sub_1638A();
    SP += 1;
    return;
}

/* @@ 0x0001991B sub_1991B | 72B | lifted | callers(3): sub_11F4C, sub_12737, sub_12B3D */
void sub_1991B(void)
{
    AC2 = AC1 | 0;
    || PUSH(T2);
    AC2 ^= AC0;
    || T2 = 0;
    if (AC1 == 0) AC0 = (0x7fff << 16);
    if (AC2 < 0) T2 = 1;
    if (AC1 == 0) AC0 = AC0 | 0xffff;
    if (AC1 == 0) goto loc_1995F;
    AC2 = (-0x8000 << 16);
    TC1 = (AC0 == AC2);
    AC0 = abs(AC0);
    if (TC1) AC0 = (-0x8000 << 16);
    TC1 = (AC1 == AC2);
    AC1 = abs(AC1);
    if (TC1) AC1 = (-0x8000 << 16);
    sub_19770();
    AC1 = AC0 | 0;
    AC0 = -AC0;
    if (T2 == 0) AC0 = AC1 | 0;
loc_1995F:
    T2 = POP();
    return;
}

/* @@ 0x00019963 sub_19963 | 63B | lifted | callers(1): sub_10046 */
void sub_19963(void)
{
    AC0 = uns(T0);
    XAR2 = AR0;
    if ((uint)AC0 < 0x18) goto loc_19992;
    AR3 = AR0;
    AR3 |= AR1;
    AR3 = AR3 & 1;
    if (AR3 != 0) goto loc_19992;
    AC0 = (ulong)AC0 >> 1;
    || T1 = AC0 & 1;
    AC0 -= 1;
    if (AC0 < 0) goto loc_1998A;
    CSR = AC0L;
    REPEAT(CSR + 1)  /* next instruction */
    dbl(*AR2++) = dbl(*AR1++);
loc_1998A:
    if (T1 == 0) return;
    *AR2 = *AR1;
    return;
loc_19992:
    if (AC0 == 0) return;
    || AC0 -= 1;
    CSR = AC0L;
    REPEAT(CSR + 1)  /* next instruction */
    *AR2++ = *AR1++;
    return;
}

/* @@ 0x000199A2 sub_199A2 | 62B | lifted | callers(1): _c_int00 */
void sub_199A2(void)
{
    PUSH(T2);
    AC0 = dbl(dword_9480);
    T2 = T0;
    (*AC0)();
    AC0 = dbl(dword_948C);
    if (AC0 == 0) goto loc_199C0;
    AC0 = dbl(dword_948C);
    T0 = T2;
    (*AC0)();
loc_199C0:
    AC0 = dbl(dword_9488);
    if (AC0 == 0) goto loc_199D0;
    AC0 = dbl(dword_9488);
    (*AC0)();
loc_199D0:
    AC0 = dbl(dword_9484);
    (*AC0)();
    byte_19A75();
    T2 = POP();
    return;
}

/* @@ 0x000199E0 sub_199E0 | 31B | lifted | callers(1): sub_15091 */
void sub_199E0(void)
{
    SP += -1;
    AR4 = T1;
    || AC1 = abs(T1);
    SP[0x0] = AC1;
    || AC0 = abs(T0);
    SXMD = 0;
    || REPEAT(0xf + 1)  /* next instruction */
    AC0 = SUBC(AC0, SP[0x0]);  /* divide step */
    SXMD = 1;
    AR4 ^= T0;
    T0 = AC0;
    if (AR4 < 0) T0 = -T0;
    SP += 1;
    return;
}

/* @@ 0x000199FF sub_199FF | 29B | lifted | callers(0):  */
void sub_199FF(void)
{
    SP += -1;
    || AC1 = abs(T1);
    SP[0x0] = AC1;
    || AC0 = abs(T0);
    SXMD = 0;
    || REPEAT(0xf + 1)  /* next instruction */
    AC0 = SUBC(AC0, SP[0x0]);  /* divide step */
    SXMD = 1;
    T1 = T0;
    T0 = HI(AC0);
    if (T1 >= 0) goto loc_19A18;
    T0 = -T0;
loc_19A18:
    SP += 1;
    return;
}

/* @@ 0x00019A1C _c_int00 | 52B | lifted | callers(0):  */
void _c_int00(void)
{
    XSP = &word_C600;
    XSSP = &word_E000;
    ST1_55 &= 0xf91f;
    ST1_55 |= 0x4100;
    ST2_55 &= 0xfa00;
    ST2_55 |= 0x8000;
    SATA = 0;
    SMUL = 1;
    SST = 0;
    _auto_init();
    sub_198D0();
    AR1 = 1;
    sub_199A2();
}

/* @@ 0x00019A50 sub_19A50 | 19B | lifted | callers(3): sub_126D3, sub_16B6E, sub_20A10 */
void sub_19A50(void)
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

/* @@ 0x00019A63 sub_19A63 | 8B | lifted | callers(0):  */
void sub_19A63(void)
{
    dbl(dword_9484) = AC0;
    return;
}

/* @@ 0x00019A6B sub_19A6B | 8B | lifted | callers(0):  */
void sub_19A6B(void)
{
    dbl(dword_9480) = AC0;
    return;
}

/* @@ 0x00019A73 __TI_stub_ret | 2B | lifted | callers(0):  */
void __TI_stub_ret(void)
{
    return;
}

/* @@ 0x00019A7A C$$EXIT_loop | 2B | lifted | callers(0):  */
void C__EXIT_loop(void)
{
    goto C$$EXIT_loop;
}

