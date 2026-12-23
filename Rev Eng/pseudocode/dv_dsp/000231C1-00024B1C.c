/* @@ 0x000231C1 sub_231C1 | 479B | lifted | callers(2): sub_23560, sub_265EF */
void sub_231C1(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR6);
    || AR5 = AR1;
    PUSH(XAR7);
    || AR1 = T0;
    SP += -0xe;
    SP[0x9] = T0;
    || HI(AC0) = AR1;
    dbl(SP[0xa]) = AC0;
    SP[0x4] = AR3;
    dbl(ST0) = XAR2;
    SP[0x8] = T1;
    XAR7 = AR0;
    AC0 = dbl(SP[0xa]);
    || T0 = T1;
    sub_24134();
    AR1 = SP[0x8];
    T1 = AR1 - 0xf;
    AC0 = dbl(SP[0xa]);
    || AR6 = HI(AC0);
    AC1 = AC0 << T1;
    HI(AC0) = AR6;
    AC0 -= AC1;
    AC0 = AC0 << 15;
    HI(AC0) = AR5;
    || T2 = HI(AC0);
    AC1 = AC0 | 0;
    T3 = EXP(AC1);
    || AR0 = -4;
    XAR1 = SP[0x3];
    || T0 = 1;
    AR0 -= T3;
    || AC0 = AC0 << T3;
    AC0 = (0x4000 << 16);
    || T1 = HI(AC0);
    sub_24152();
    T1 = SP[0x8];
    AR1 = SP[0x3];
    T0 = SP[0x9];
    || AR0 = T0;
    XAR2 = SP[0x2];
    sub_241D2();
    HI(AC0) = T0;
    dbl(SP[0xa]) = AC0;
    T0 = SP[0x2];
    AC0 = dbl(SP[0xa]);
    sub_24126();
    AR1 = HI(AC0);
    AR1 = HI(AC0);
    || HI(AC2) = AR1;
    T1 = SP[0x2];
    AR1 = 0xa6;
    || AC0 = AR1;
    T1 -= 0xf;
    AC1 = dbl(SP[0xa]);
    || AC0 = min(AR1, AC0);
    AR3 = 0x96;
    || AC1 = AC1 << T1;
    AC1 -= AC2;
    || AR1 = AC0;
    TC1 = (AR3 < AR1);
    || AC1 = AC1 << 15;
    SP[0x8] = AC0;
    || AR2 = HI(AC1);
    if (TC1) goto loc_23270;
    AR1 += 0x10;
    SP[0x9] = AR1;
    if (AR1 > 0) goto loc_23276;
    goto loc_23392;
loc_23270:
    AR1 = 0xa6;
    SP[0x9] = AR1;
loc_23276:
    HI(AC0) = T2;
    XAR3 = &0xf0000;
    AC1 = AC0 >> 15;
    HI(AC0) = AR2;
    AC2 = AC0 >> 15;
    AC0 = XAR3;
    AC0 += AC2;
    dbl(SP[0xa]) = AC0;
    || AC0 = AR5;
    AC0 = AC0 << 9;
    AC0 = AC0 << 7;
    SP[0xc] = HI(AC0);
    T1 = SP[0xc];
    HI(AC0) = T1;
    || FRCT = 1;
    AC0 = T2 * AC0;
    || T3 = AR6;
    AC0 = AC0 >> 11;
    if (T3 >= 0) goto loc_232E6;
    AR1 = -T3;
    HI(AC2) = AR1;
    AR1 = -0x10;
    || AC2 = T1 * AC2;
    AC2 = AC2 << 4;
    AC0 += AC2;
    || TC1 = (T3 < AR1);
    if (!TC1) HI(AC2) = T3;
    if (!TC1) AC1 -= AC2;
    if (!TC1) goto loc_232CD;
    XAR3 = &0x100000;
    AC2 = XAR3;
    AC1 += AC2;
loc_232CD:
    AR1 = SP[0x8];
    if (AR1 >= 0) goto loc_232E4;
    XAR3 = &sub_20000;
    HI(AC3) = AR1;
    AC2 = XAR3;
    AC3 += dbl(SP[0xa]);
    AC2 += AC3;
    dbl(SP[0xa]) = AC2;
loc_232E4:
    T3 = 0;
loc_232E6:
    AR1 = SP[0x4];
    T0 = AR1 - 0x10;
    || AC3 = T3;
    AC2 = XAR7;
    || AR1 = AR6;
    AR1 -= T3;
    || AC3 = (ulong)AC3 << 1;
    T2 = T0;
    || AC2 += AC3;
    AR5 = AR1 + 0x10;
    XAR7 = AC2;
    if (AR5 <= 0) goto loc_23322;
    XAR1 = dbl(ST0);
    FRCT = 0;
    T3 = AR6 + 0x10;
    AR2 = SP[0xc];
    || AR3 = 1;
    XAR0 = AR7;
    || T1 = AR5;
    sub_23159();
    AC1 = AR5;
    AC2 = XAR7;
    AC1 = (ulong)AC1 << 1;
    AC1 += AC2;
    XAR7 = AC1;
loc_23322:
    AR1 = SP[0x8];
    AR1 -= T3;
    AR1 += 1;
    SP[0x4] = AR1;
    if (AR1 <= 0) goto loc_23373;
    AR1 = SP[0x8];
    AR6 = SP[0x4];
    dbl(SP[0x0]) = AC0;
    T3 = AR1 + 1;
    XAR5 = AR7;
    AR1 = SP[0xc];
    SP[0x8] = AR1;
loc_2333F:
    XAR1 = dbl(ST0);
    T0 = SP[0x8];
    || FRCT = 0;
    XAR0 = SP[0x0];
    || SATD = 0;
    sub_26577();
    AC0 = AC0 << T2;
    AC0 = AC0 << 0;
    || SATD = 1;
    AC0 += dbl(*AR5);
    || AR6 -= 1;
    dbl(*AR5++) = AC0;
    if (AR6 != 0) goto loc_2333F;
    AR1 = SP[0x4];
    AC2 = XAR7;
    AC1 = AR1;
    AC1 = (ulong)AC1 << 1;
    || SATD = 0;
    AC0 = dbl(SP[0x0]);
    || AC1 += AC2;
    XAR7 = AC1;
loc_23373:
    AR1 = SP[0x9];
    AR1 -= T3;
    T1 = AR1 + 1;
    if (T1 <= 0) goto loc_23392;
    XAR1 = dbl(ST0);
    AR2 = SP[0xc];
    || FRCT = 0;
    AC1 = dbl(SP[0xa]);
    || AR3 = -1;
    XAR0 = AR7;
    || T0 = T2;
    sub_23159();
loc_23392:
    SP += 0xe;
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    FRCT = 0;
    return;
}

/* @@ 0x000233A0 sub_233A0 | 212B | lifted | callers(1): sub_23560 */
void sub_233A0(void)
{
    PUSH(T3); PUSH(T2);
    SP += -1;
    *AR2 = 0;
    *AR1 = 0;
    *AR0 = T0;
    || *AR3 = 0;
    T3 = SP[0x4];
    T2 = SP[0x5];
    if (AR4 != 0) goto loc_233CD;
    if (T3 == 0) AR1 = 0;
    if (T3 == 0) AC0 = 0;
    if (T3 == 0) goto loc_23466;
    FRCT = 1;
    *AR0 = T1;
    || HI(AC1) = T2;
    goto loc_23455;
    || AC1 = T1 * AC1;
loc_233CD:
    if (T3 == 0) goto loc_2344F;
    HI(AC1) = T0;
    AC2 = T0;
    AC3 = 0x6aaa * AC1;
    AC1 = AC2 << 13;
    AC1 += (AC2 << 15);
    AC2 = (-0x6668 << 16);
    AC2 = (ulong)AC2 << 0;
    AC2 = T1 * AC2;
    AR4 = HI(AC2);
    TC1 = (T0 >= AR4);
    if (TC1) goto loc_23406;
    HI(AC2) = T1;
    AC2 = 0x6666 * AC2;
    AR4 = HI(AC2);
    TC1 = (AR4 >= T0);
    if (TC1) goto loc_23406;
    AR4 = 0x4000;
    TC1 = (T0 < AR4);
    if (TC1) goto loc_23429;
loc_23406:
    AR2 = HI(AC3);
    TC1 = (AR2 >= T1);
    if (TC1) goto loc_23433;
    AR2 = HI(AC1);
    TC1 = (T1 >= AR2);
    if (TC1) goto loc_23433;
    AR2 = 0x4000;
    TC1 = (T1 >= AR2);
    if (TC1) goto loc_23433;
    HI(AC1) = T1;
    *AR3 = 1;
    || AC1 = AC1 << 1;
    goto loc_23431;
loc_23429:
    *AR2 = 1;
    || HI(AC1) = T1;
    AC1 = AC1 >> 1;
loc_23431:
    T1 = HI(AC1);
loc_23433:
    HI(AC3) = T1;
    HI(AC1) = T0;
    AC2 = AC3 | 0;
    AC2 -= AC1;
    AC1 = AC1 >> 1;
    *AR1 = HI(AC2);
    || AC2 = AC3 >> 1;
    AC1 += AC2;
    AC1 = AC1 << 0;
    || FRCT = 1;
    goto loc_23455;
    || AC1 = T2 * AC1;
loc_2344F:
    HI(AC1) = T2;
    || FRCT = 1;
    AC1 = T0 * AC1;
loc_23455:
    AC1 = AC1 >> 4;
    AC1 += AC0;
    AC0 = AC1 << 0;
    T1 = EXP(AC0);
    AR1 = 0xf;
    AC0 = AC1 << T1;
    || AR1 -= T1;
loc_23466:
    SP += 1;
    T1 = AR1 - 0xf;
    T3 = POP(); T2 = POP();
    AC0 = AC0 << T1;
    FRCT = 0;
    return;
}

/* @@ 0x00023474 sub_23474 | 51B | lifted | callers(1): sub_23560 */
void sub_23474(void)
{
    AC0 = dbl(*(AR4 + 0xa8));
    AC2 = (*AR3 << 16);
    AC1 = dbl(*AR1) - AC0;
    AC2 = AC2 >> 1;
    AC0 = AC0 >> 1;
    dbl(*(AR4 + 0xa8)) = AC0;
    *AR3 = HI(AC2);
    || AC1 = AC1 >> 1;
    AC0 = dbl(*(AR4 + 0xa8));
    AC1 += dbl(*(AR4 + 0xa8));
    AC2 = (*AR2 << 16);
    || dbl(*AR0) = AC0;
    dbl(*AR1) = AC1;
    || AC2 = AC2 >> 1;
    *AR2 = HI(AC2);
    return;
}

/* @@ 0x000234A7 sub_234A7 | 185B | lifted | callers(1): sub_23560 */
void sub_234A7(void)
{
    PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR6);
    PUSH(XAR7);
    XAR5 = AR4;
    SP += -9;
    XAR7 = AR1;
    AC0 = dbl(*(AR5 + 0xa8));
    AC1 = dbl(*AR7) - AC0;
    XAR6 = AR2;
    || AC0 = AC0 << 1;
    dbl(ST0) = AC0;
    dbl(SP[0x0]) = XAR3;
    dbl(SP[0x2]) = XAR0;
    AR1 = ST0;
    dbl(SP[0x4]) = AC1;
    if (AR1 <= 0) goto loc_2351C;
    HI(AC1) = T0;
    XAR3 = &sub_20000;
    AC0 = AC1 | 0;
    AC2 = XAR3;
    AC0 = dbl(ST0);
    || T2 = EXP(AC0);
    XAR1 = AR5;
    || AC0 -= AC2;
    dbl(ST0) = AC0;
    AC0 = dbl(ST0);
    || SATD = 1;
    AR1 += 0xab;
    SATD = 0;
    || AC0 = -AC0;
    AC0 = AC0 >> 1;
    AC2 = AC0 | 0;
    T1 = EXP(AC2);
    || T0 = 0xf;
    T0 -= T1;
    || AR0 = -4;
    AR0 -= T2;
    || AC1 = AC1 << T2;
    T1 = HI(AC1);
    || AC0 = AC0 << T1;
    sub_24152();
    *(AR5 + 0xaa) = T0;
loc_2351C:
    XAR3 = dbl(SP[0x2]);
    AC0 = dbl(ST0);
    dbl(*(AR5 + 0xa8)) = AC0;
    AC0 = dbl(ST0);
    dbl(*AR3) = AC0;
    XAR3 = dbl(SP[0x0]);
    AC0 = (*AR3 << 16);
    SATD = 1;
    || AC0 = AC0 << 1;
    AC0 = (*AR6 << 16);
    || *AR3 = HI(AC0);
    AC0 = AC0 << 1;
    *AR6 = HI(AC0);
    AC0 = dbl(SP[0x4]);
    || SATD = 0;
    AC0 = AC0 << 1;
    AC0 += dbl(*(AR5 + 0xa8));
    dbl(SP[0x4]) = AC0;
    AC0 = dbl(SP[0x4]);
    dbl(*AR7) = AC0;
    SP += 9;
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T2 = POP();
    return;
}

/* @@ 0x00023560 sub_23560 | 896B | lifted | callers(1): sub_253D6 */
void sub_23560(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR7);
    PUSH(XAR6);
    SP += -0x178;
    AC0 = (0x5555 << 16);
    XAR7 = AR1;
    AC0 = AC0 | 0x5555;
    AR1 = *(AR7 + 0xaa);
    SP[0x9] = AR1;
    AC1 = dbl(+AR3);
    AR1 = *(AR7 + 0xab);
    XAR5 = AR2;
    || AC0 &= AC1;
    SP[0x8] = AR1;
    || AR1 = 0;
    if (AC0 != 0) AR1 = 1;
    XAR6 = SP[0x0];
    AC0 = (0x5555 << 16);
    AC1 = dbl(+AR5);
    AC0 = AC0 | 0x5555;
    || T3 = T0;
    *(AR6 + 0x166) = AR1;
    AR1 = 0;
    || AC0 &= AC1;
    if (AC0 != 0) AR1 = 1;
    HI(AC0) = T3;
    *(AR6 + 0x160) = T1;
    AC1 = AC0 | 0;
    *(AR6 + 0x167) = AR1;
    dbl(*(AR6 + 0x164)) = XAR0;
    AR1 = 0xf;
    || T1 = EXP(AC1);
    dbl(*(AR6 + 0x168)) = AC0;
    AR1 -= T1;
    AC0 = dbl(*(AR6 + 0x168));
    ST1 = AR1;
    || AR0 = AR1;
    *(AR6 + 0x16b) = AR1;
    AC0 = AC0 << T1;
    dbl(*(AR6 + 0x162)) = XAR3;
    *(AR6 + 0x16a) = HI(AC0);
    XAR1 = ST1;
    || T0 = 1;
    T1 = *(AR6 + 0x16a);
    AC0 = (0x4000 << 16);
    sub_24152();
    AC0 = dbl(*(AR7 + 0xa8));
    XAR3 = dbl(*(AR6 + 0x162));
    AR1 = *(AR6 + 0x167);
    dbl(SP[0xa]) = AC0;
    *(AR6 + 0x16c) = T0;
    SP[0x0] = AR1;
    T0 = *(AR3 + 6);
    SP[0x1] = T3;
    XAR2 = ST0;
    AR4 = *(AR6 + 0x166);
    T1 = *(AR5 + 6);
    XAR0 = SP[0xd];
    XAR1 = SP[0xc];
    XAR3 = SP[0x5];
    AC0 = dbl(SP[0xa]);
    sub_233A0();
    dbl(T3) = AC0;
    AC0 = dbl(T3);
    XAR0 = AR0;
    *(AR6 + 0x16d) = HI(AC0);
    T0 = 0xa8;
    XAR1 = AR7;
    sub_2B5D4();
    XAR0 = SP[0x0];
    || T0 = 0;
    T1 = 0xa8;
    AR0 += 0xb8;
    sub_2B5C0();
    AR1 = *(AR6 + 0x166);
    if (AR1 == 0) goto loc_2368F;
    AR1 = *(AR6 + 0x16d);
    if (AR1 <= 0) goto loc_2368F;
    AR1 = SP[0xd];
    XAR3 = dbl(*(AR6 + 0x162));
    SP[0x0] = AR1;
    T1 = *(AR7 + 0xe5);
    XAR0 = AR0;
    AR1 = *(AR6 + 0x16d);
    SP[0x1] = T3;
    XAR2 = SP[0x8];
    SP[0x2] = AR1;
    T0 = *(AR3 + 6);
    AC0 = dbl(SP[0xa]);
    XAR3 = AR7;
    AR4 = SP[0xc];
    XAR1 = SP[0x9];
    AR3 += 0xe6;
    sub_265EF();
loc_2368F:
    XAR0 = dbl(*(AR6 + 0x164));
    T0 = *(AR6 + 0x16c);
    T1 = ST1;
    XAR1 = AR0;
    || AR2 = T3;
    sub_26543();
    T1 = 0x150;
    XAR0 = AR0;
    || T0 = 0;
    sub_2B5C0();
    AR1 = *(AR5 + 6);
    AC0 = AR1;
    AC0 = AC0 << 5;
    AC0 = AC0 << 0;
    || SATD = 1;
    SATD = 0;
    || AC0 = -AC0;
    AC0 = AC0 << 11;
    HI(AC1) = AR1;
    *(AR6 + 0x16e) = HI(AC0);
    AC0 = AC1 | 0;
    AR1 = *(AR6 + 0x160);
    T2 = EXP(AC0);
    HI(AC0) = AR1;
    AC2 = AC0 | 0;
    T0 = -4;
    AR0 = -4;
    || T1 = EXP(AC2);
    T0 -= T1;
    || AC1 = AC1 << T2;
    T1 = HI(AC1);
    || AC0 = AC0 << T1;
    XAR1 = SP[0x4];
    || AR0 -= T2;
    sub_24152();
    XAR3 = AR5;
    AR3 += 8;
    dbl(*(AR6 + 0x170)) = XAR3;
    XAR3 = AR7;
    AR3 += 0xad;
    dbl(*(AR6 + 0x172)) = XAR3;
    AR1 = *(AR5 + 2);
    XAR3 = AR7;
    SP[0x0] = AR1;
    AR3 += 0xe5;
    T1 = SP[0x4];
    dbl(*(AR6 + 0x174)) = XAR3;
    T1 -= 0xf;
    HI(AC0) = T0;
    AC0 = AC0 << T1;
    XAR3 = AR7;
    || AC0 = AC0 << 0;
    AR3 += 0xe6;
    SP[0x1] = rnd(HI(AC0));
    XAR0 = AR7;
    dbl(*(AR6 + 0x176)) = XAR3;
    T0 = *(AR6 + 0x16e);
    XAR4 = dbl(*(AR6 + 0x170));
    T1 = *(AR5 + 0x42);
    XAR2 = dbl(*(AR6 + 0x172));
    XAR1 = dbl(*(AR6 + 0x174));
    SP[0x2] = 2;
    XAR3 = dbl(*(AR5 + 0x40));
    AR0 += 0xe6;
    sub_26282();
    if (T0 == 0) goto loc_23791;
    XAR3 = &0x100000;
    AC0 = (*(AR5 + 7) << 16);
    AC1 = XAR3;
    AC0 = AC0 >> 8;
    XAR2 = dbl(*(AR6 + 0x176));
    AC0 += dbl(*(AR6 + 0x168));
    AC0 -= AC1;
    AC1 = AC0 << 0;
    || T1 = 0xf;
    XAR0 = AR0;
    || T2 = EXP(AC1);
    AR3 = *(AR7 + 0xe5);
    T1 -= T2;
    || AC0 = AC0 << T2;
    AR1 = *(AR5 + 6);
    || T0 = HI(AC0);
    sub_231C1();
loc_23791:
    AR1 = *(AR6 + 0x167);
    if (AR1 == 0) goto loc_2385E;
    AR1 = ST0;
    if (AR1 != 0) goto loc_237B7;
    AR1 = SP[0x5];
    if (AR1 == 0) goto loc_237D0;
    XAR0 = SP[0xa];
    XAR1 = T3;
    XAR2 = SP[0xd];
    XAR3 = SP[0xc];
    XAR4 = AR7;
    sub_23474();
    goto loc_237D0;
loc_237B7:
    XAR3 = dbl(*(AR6 + 0x162));
    XAR0 = SP[0xa];
    XAR1 = T3;
    XAR2 = SP[0xd];
    XAR4 = AR7;
    T0 = *(AR3 + 6);
    XAR3 = SP[0xc];
    sub_234A7();
loc_237D0:
    AC0 = dbl(T3);
    AR1 = *(AR5 + 2);
    XAR3 = dbl(*(AR5 + 0x40));
    T1 = *(AR5 + 0x42);
    *(AR6 + 0x16d) = HI(AC0);
    XAR0 = dbl(*(AR6 + 0x176));
    XAR2 = dbl(*(AR6 + 0x172));
    XAR4 = dbl(*(AR6 + 0x170));
    AC0 = *(AR5 + 6);
    SP[0x0] = AR1;
    || AC0 = AC0 << 5;
    AC0 = AC0 << 0;
    || SATD = 1;
    XAR1 = dbl(*(AR6 + 0x174));
    SATD = 0;
    || AC0 = -AC0;
    SP[0x1] = 0;
    || AC0 = AC0 << 11;
    SP[0x2] = 1;
    || T0 = HI(AC0);
    sub_26282();
    T0 = *(AR7 + 0xaa);
    T1 = *(AR7 + 0xab);
    AR1 = *(AR5 + 6);
    AR3 = *(AR7 + 0xe5);
    XAR2 = dbl(*(AR6 + 0x176));
    XAR0 = AR0;
    sub_231C1();
    AR1 = *(AR6 + 0x16d);
    if (AR1 <= 0) goto loc_2385E;
    AR1 = SP[0xd];
    T0 = *(AR5 + 6);
    T1 = *(AR7 + 0xe5);
    SP[0x0] = AR1;
    XAR0 = AR0;
    XAR2 = SP[0x8];
    AR1 = *(AR6 + 0x16d);
    SP[0x1] = T3;
    SP[0x2] = AR1;
    XAR3 = dbl(*(AR6 + 0x176));
    AC0 = dbl(SP[0xa]);
    AR4 = SP[0xc];
    XAR1 = SP[0x9];
    sub_265EF();
loc_2385E:
    AR1 = *(AR6 + 0x16d);
    XAR0 = dbl(*(AR6 + 0x164));
    T0 = *(AR6 + 0x16c);
    T1 = ST1;
    || HI(AC0) = AR1;
    AC0 = dbl(T3) - AC0;
    dbl(*(AR7 + 0xa8)) = AC0;
    dbl(T3) = AC0;
    XAR1 = AR0;
    || AR2 = T3;
    sub_2650F();
    XAR3 = AR0;
    || AC1 = T3;
    AC0 = XAR3;
    T0 = 0xa8;
    || AC1 = (ulong)AC1 << 1;
    XAR0 = AR7;
    || AC0 += AC1;
    XAR1 = AC0;
    sub_2B5D4();
    AR1 = *(AR6 + 0x167);
    AR1 = AR1 | *(AR6 + 0x166);
    if (AR1 == 0)  /* next instruction; address phase always runs */
    *(AR7 + 0xab) = 0;
    if (AR1 == 0)  /* next instruction; address phase always runs */
    *(AR7 + 0xaa) = 0;
    if (AR1 == 0) goto loc_238D1;
    XAR2 = AR7;
    T0 = *(AR6 + 0x16a);
    T1 = *(AR6 + 0x16b);
    AR0 = SP[0x9];
    AR1 = SP[0x8];
    AR2 += 0xab;
    sub_23F6F();
    *(AR7 + 0xaa) = T0;
loc_238D1:
    SP += 0x178;
    XAR6 = POP();
    XAR7 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x000238E0 sub_238E0 | 331B | lifted | callers(1): sub_23A2B */
void sub_238E0(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR6);
    PUSH(XAR7);
    AC1 = XAR2;
    XAR5 = AR1;
    XCDP = AC1;
    XAR7 = AR3;
    SP += -0xe;
    XAR2 = AR5;
    XAR3 = AR0;
    XAR1 = AR7;
    SP[0x1] = T1;
    dbl(SP[0x4]) = XAR4;
    || BRC0 = 2;
    SP[0x2] = T0;
    || FRCT = 1;
    XAR6 = dbl(AR4);
    T3 = AR6;
    || BLOCK_REPEAT(BRC + 1, loc_23920)  /* loop through loc_23920 */
    T2 = *CDP++;
    T1 = *AR3++;
    TC1 = (T1 < T2);
    if (!TC1) T1 = T2;
    *AR2++ = T1;
    AC0 = *AR1++ * T3;
loc_23920:
    *AR4++ = HI(AC0);
    XAR3 = dbl(SP[0x4]);
    XAR2 = AC1;
    AR0 += 3;
    || AR1 = 5;
    AR5 += 0x3;  /* hidden in IDA */
    || SP[0xc] = AR1;
    AR7 += 0x3;  /* hidden in IDA */
    || dbl(ST0) = XAR0;
    AR3 += 0x3;  /* hidden in IDA */
    || dbl(SP[0xa]) = XAR3;
    AR2 += 0x3;  /* hidden in IDA */
    || dbl(SP[0x8]) = XAR2;
    AR6 += 3;
loc_23946:
    AC1 = (*AR6 << 16);
    AC0 = AC1 | 0;
    AC0 = (*AR7 << 16);
    || T2 = EXP(AC0);
    AC2 = AC0 | 0;
    AR1 = SP[0x1];
    || T0 = EXP(AC2);
    T1 = SP[0x2];
    || AR1 -= T2;
    T1 -= T0;
    AC2 = AR1;
    AC2 = max(T1, AC2);
    AR0 = AC2 + 1;
    T1 -= AR0;
    || AC0 = AC0 << T0;
    XAR3 = dbl(SP[0x8]);
    T1 = AR1;
    || AC2 = AC0 << T1;
    T1 -= AR0;
    AC0 = AC1 << T2;
    AC0 = AC0 << T1;
    AC0 += AC2;
    AC1 = AC0 << 0;
    T1 = EXP(AC1);
    AC1 = *AR3++ * *AR6++;
    dbl(SP[0x8]) = XAR3;
    XAR3 = dbl(ST0);
    AR0 -= T1;
    || AC0 = AC0 << T1;
    AC0 = AC1 | 0;
    || AR2 = HI(AC0);
    T1 = EXP(AC0);
    AC0 = *AR3++ * *AR7;
    AR1 = SP[0x1];
    || AC2 = AC0 | 0;
    dbl(ST0) = XAR3;
    || T2 = EXP(AC2);
    AR3 = SP[0x2];
    || AR1 -= T1;
    AC0 = AC0 << T2;
    || AR3 -= T2;
    AC2 = AR1;
    T2 = AR3;
    || AC2 = max(AR3, AC2);
    T0 = AC2 + 1;
    T2 -= T0;
    T2 = AR1;
    || AC2 = AC0 << T2;
    T2 -= T0;
    AC0 = AC1 << T1;
    AC0 = AC0 << T2;
    AC0 += AC2;
    AC1 = AC0 << 0;
    T2 = EXP(AC1);
    if (AR2 == 0) *AR5 = 0x7fff;
    AC0 = AC0 << T2;
    || T0 -= T2;
    if (AR2 == 0) goto loc_239EE;
    FRCT = 0;
    XAR1 = SP[0x0];
    || T1 = AR2;
    sub_24152();
    T1 = SP[0x0];
    HI(AC0) = T0;
    || SATD = 1;
    AC0 = AC0 << T1;
    *AR5 = HI(AC0);
loc_239EE:
    XAR3 = dbl(SP[0xa]);
    FRCT = 1;
    SATD = 0;
    AC0 = *AR7++ * T3;
    AR5++;
    *AR3++ = HI(AC0);
    SP[0xc] += -1;
    AR1 = SP[0xc];
    dbl(SP[0xa]) = XAR3;
    if (AR1 != 0) goto loc_23946;
    XAR3 = dbl(SP[0x4]);
    REPEAT(7 + 1)  /* next instruction */
    || AR1 = 0;
    AR1 = AR1 | *AR3++;
    if (AR1 != 0) goto loc_23A1D;
    XAR3 = dbl(SP[0x4]);
    REPEAT(7 + 1)  /* next instruction */
    *AR3++ = 1;
loc_23A1D:
    SP += 0xe;
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    FRCT = 0;
    return;
}

/* @@ 0x00023A2B sub_23A2B | 375B | lifted | callers(1): sub_24BF4 */
void sub_23A2B(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR7);
    PUSH(XAR6);
    SP += -0x110;
    T3 = T0;
    XAR6 = SP[0x0];
    || T2 = 2;
    dbl(*(AR6 + 0x10c)) = XAR0;
    XAR3 = dbl(*(AR6 + 0x10c));
    XAR7 = dbl(*(AR6 + 0x10c));
    XAR5 = dbl(*(AR6 + 0x10c));
    dbl(*(AR6 + 0x10a)) = XAR1;
    dbl(*(AR6 + 0x108)) = XAR2;
    AR3 += 0x102;
    AR7 += 0x204;
    AR5 += 0x307;
    dbl(*(AR6 + 0x10e)) = XAR3;
loc_23A6E:
    XAR1 = dbl(*(AR6 + 0x10e));
    XAR0 = AR7;
    T0 = 0x102;
    sub_2B5D4();
    XAR3 = dbl(*(AR6 + 0x10e));
    AR1 = *AR5;
    AR7 += -0x102;
    *(AR5 + 1) = AR1;
    AR3 += -0x102;
    AR5--;
    || T2 -= 1;
    dbl(*(AR6 + 0x10e)) = XAR3;
    if (T2 != 0) goto loc_23A6E;
    SP[0x0] = 8;
    XAR1 = dbl(*(AR6 + 0x10a));
    XAR0 = dbl(*(AR6 + 0x10c));
    XAR2 = &word_191B4;
    AR3 = 0;
    T1 = 0x91;
    XAR4 = ST0;
    || T0 = -7;
    AR1 += 0x37;  /* hidden in IDA */
    || SP[0x1] = 1;
    sub_2A24D();
    XAR3 = dbl(*(AR6 + 0x10c));
    *(AR3 + 0x306) = T0;
    XAR3 = dbl(*(AR6 + 0x108));
    BRC0 = 1;
    AR3 += 0xc2;
    BLOCK_REPEAT(BRC + 1, loc_23ADC)  /* loop through loc_23ADC */
    AR1 = *(AR3 + 1);
loc_23ADC:
    *AR3++ = AR1;
    XAR1 = dbl(*(AR6 + 0x108));
    XAR0 = dbl(*(AR6 + 0x108));
    T0 = 0x40;
    AR1 += 0x82;
    AR0 += 0x62;
    sub_2B5D4();
    XAR3 = dbl(*(AR6 + 0x10c));
    XAR0 = dbl(*(AR6 + 0x108));
    T0 = *(AR3 + 0x306);
    AR0 += 0xa2;
    XAR1 = ST0;
    || T0 = T0 >> 1;
    sub_245B8();
    XAR3 = dbl(*(AR6 + 0x108));
    *(AR3 + 0xc4) = T0;
    if (T3 <= 0) goto loc_23B93;
    XAR1 = dbl(*(AR6 + 0x10c));
    AR1 += 0x311;
    XAR0 = AR1;
    AR0 += 5;
    sub_24B1C();
    XAR3 = dbl(*(AR6 + 0x10c));
    XAR0 = dbl(*(AR6 + 0x10c));
    XAR2 = SP[0x4];
    XAR1 = dbl(*(AR6 + 0x10c));
    T0 = *(AR3 + 0x307);
    T1 = *(AR3 + 0x306);
    AR0 += 0x102;
    sub_249EC();
    XAR0 = dbl(*(AR6 + 0x10c));
    AR1 = T0;
    AR0 += 0x31b;
    T0 = *(AR0 + 0x50);
    XAR3 = AR0;
    AR2 = T0 + SP[0x4];
    AR3 += 0x38;  /* hidden in IDA */
    || dbl(SP[0x0]) = XAR3;
    *(AR0 + 0x51) = AR2;
    SP[0x2] = AR1;
    XAR4 = AR0;
    XAR3 = AR0;
    XAR2 = AR0;
    XAR1 = AR0;
    T1 = *(AR0 + 0x52);
    AR4 += 0x30;
    AR3 += 0x28;
    AR2 += 0x10;
    AR1 += 8;
    sub_238E0();
loc_23B93:
    SP += 0x110;
    XAR6 = POP();
    XAR7 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x00023BA2 sub_23BA2 | 333B | lifted | callers(1): sub_23EEB */
void sub_23BA2(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR7);
    PUSH(XAR6);
    SP += -0x264;
    T0 = 0x17f;
    || T3 = T0;
    XAR6 = SP[0x0];
    XAR5 = AR4;
    dbl(*(AR6 + 0x25a)) = XAR2;
    dbl(*(AR6 + 0x258)) = XAR3;
    XAR2 = dbl(*(AR6 + 0x26a));
    dbl(*(AR6 + 0x25c)) = XAR1;
    XAR3 = dbl(*(AR6 + 0x26c));
    XAR4 = ST0;
    dbl(*(AR6 + 0x25e)) = XAR0;
    dbl(*(AR6 + 0x260)) = XAR2;
    XAR7 = dbl(*(AR6 + 0x26e));
    dbl(SP[0x0]) = XAR3;
    XAR1 = ST1;
    XAR2 = SP[0x0];
    XAR0 = AR5;
    XAR3 = dbl(*(AR6 + 0x258));
    AR2 += 0xb7;
    sub_27D85();
    T2 = T0;
    XAR2 = SP[0x0];
    || AC0 = T2;
    XAR1 = AR5;
    || AC0 = AC0 << 1;
    XAR0 = dbl(*(AR6 + 0x260));
    T1 = *(AR5 + 0x316);
    AR2 += 0xb7;
    AR1 += 0x36e;
    T0 = AC0;
    AR0 += 0x370;
    sub_223F0();
    AR1 = *(AR5 + 0x316);
    AR1 = (ulong)AR1 << 1;
    T0 = AR1 + 7;
    T1 = ST0;
    XAR1 = dbl(*(AR6 + 0x258));
    XAR0 = AR7;
    sub_20B31();
    if (T3 <= 0) goto loc_23C73;
    XAR3 = AR5;
    AR3 += 0x310;
    dbl(SP[0x0]) = XAR3;
    XAR0 = dbl(*(AR6 + 0x25e));
    XAR1 = dbl(*(AR6 + 0x25c));
    XAR3 = AR5;
    AR3 += 0x317;
    dbl(SP[0x2]) = XAR3;
    XAR2 = dbl(*(AR6 + 0x25a));
    XAR4 = ST1;
    dbl(SP[0x4]) = XAR7;
    XAR3 = AR5;
    || T0 = T2;
    sub_24804();
loc_23C73:
    XAR3 = AR5;
    XAR7 = AR5;
    AR1 = 0x31;
    AR7 -= T2;
    || AR3 += T2;
    dbl(*(AR6 + 0x25e)) = XAR3;
    T3 = 0x10;
    || AR1 -= T2;
    *(AR6 + 0x262) = AR1;
    AR7 += 0x31;
    XAR3 = ST1;
    dbl(*(AR6 + 0x25c)) = XAR3;
loc_23C9D:
    XAR1 = dbl(*(AR6 + 0x25e));
    T0 = *(AR6 + 0x262);
    XAR0 = AR5;
    sub_2B5D4();
    XAR1 = dbl(*(AR6 + 0x25c));
    XAR0 = AR7;
    || T0 = T2;
    sub_2B5D4();
    XAR3 = dbl(*(AR6 + 0x25e));
    AR3 += 0x31;
    dbl(*(AR6 + 0x25e)) = XAR3;
    XAR3 = dbl(*(AR6 + 0x25c));
    AR5 += 0x31;
    AR7 += 0x31;
    AR3 += 0xb;
    || T3 -= 1;
    dbl(*(AR6 + 0x25c)) = XAR3;
    if (T3 != 0) goto loc_23C9D;
    SP += 0x264;
    XAR6 = POP();
    XAR7 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x00023CEF sub_23CEF | 508B | lifted | callers(1): sub_23EEB */
void sub_23CEF(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR6);
    T1 = 0xff;
    || PUSH(XAR7);
    SP += -8;
    XAR5 = AR1;
    dbl(SP[0x2]) = XAR4;
    dbl(SP[0x4]) = XAR3;
    dbl(ST0) = XAR2;
    XAR1 = dbl(T3);
    XAR6 = dbl(AR0);
    XAR7 = AR0;
    || T0 = -7;
    SP[0x0] = 8;
    XAR2 = &word_190B4;
    SP[0x1] = 0;
    XAR4 = AR7;
    || AR3 = 0;
    sub_2A24D();
    XAR1 = AR5;
    XAR0 = AR5;
    || T2 = T0;
    XAR2 = dbl(ST0);
    T0 = *(AR5 + 0x3ad);
    AR1 += 0x311;
    XAR3 = AR7;
    AR0 += 0x30a;
    sub_21FE4();
    AR1 = *(AR5 + 0x3ae);
    *(AR5 + 0x3af) = AR1;
    AR1 = *(AR5 + 0x3ad);
    *(AR5 + 0x3ae) = AR1;
    XAR2 = dbl(SP[0x2]);
    XAR1 = dbl(SP[0x4]);
    XAR0 = AR5;
    || T3 = T0;
    AR0 += 0x31b;
    sub_258FD();
    AR1 = 0x2000;
    TC1 = (AR1 >= T3);
    *(AR5 + 0x3ad) = T0;
    if (TC1) goto loc_23D88;
    XAR0 = AR5;
    XAR1 = AR7;
    || T0 = T3;
    AR0 += 0x31b;
    sub_2577F();
loc_23D88:
    AC0 = *(AR5 + 0x3ad);
    T0 = 8;
    sub_2B624();
    AC0 = *(AR5 + 0x3af);
    T0 = 8;
    || T3 = T0;
    sub_2B624();
    AC0 = *(AR6 + 0x22);
    AR2 = 0x2000;
    AR1 = *(AR5 + 0x316);
    T0 += T3;
    || AC0 = AC0 >> 2;
    TC1 = (AR2 >= AR1);
    || AC0 = AC0 & 7;
    if (AC0 == 0) T0 = 0;
    if (TC1) goto loc_23DC5;
    AR1 = *(AR5 + 0x318);
    TC1 = (AR2 < AR1);
    if (TC1) goto loc_23E3D;
loc_23DC5:
    AR1 = 4;
    TC1 = (T0 < AR1);
    if (TC1) goto loc_23E3D;
    AC0 = (*(AR6 + 0x24) << 16);
    AC1 = (0xb00 << 16);
    AR0 = *(AR6 + 0x29);
    AR1 = *(AR6 + 0x39);
    AC0 = 0x550a * AC0;
    AC0 -= AC1;
    T0 = HI(AC0);
    || T1 = 7;
    sub_24585();
    if (T0 == 0) goto loc_23ED9;
    T0 = *(AR6 + 0x2b);
    T1 = *(AR6 + 0x3b);
    AR0 = *(AR6 + 0x29);
    AR1 = *(AR6 + 0x39);
    sub_24585();
    if (T0 == 0) goto loc_23ED9;
    XAR3 = AR5;
    AR2 = 0x199a;
    AR3 += 0x31c;
    AR1 = *AR3;
    TC1 = (AR1 >= AR2);
    if (TC1) goto loc_23ED9;
    T1 = *(AR5 + 0x31b);
    FRCT = 1;
    AC0 = *AR3 * T1;
    AR1 = HI(AC0);
    AC0 = AR1;
    AC1 = AC0 << 13;
    AC1 += (AC0 << 15);
    AC0 = AC1 << 0;
    || SATD = 1;
    AC0 = AC0 << 3;
    *(AR5 + 0x31b) = HI(AC0);
    goto loc_23ED9;
loc_23E3D:
    XAR3 = AR6;
    XAR2 = AR6;
    XAR1 = AR6;
    XAR0 = AR5;
    AR3 += 0x39;
    AR2 += 0x29;
    AR1 += 0x91;
    AR0 += 0x31b;
    sub_24AA4();
    AC0 = (*(AR6 + 0x24) << 16);
    AC1 = (0xd00 << 16);
    AC0 = 0x550a * AC0;
    AR0 = *(AR6 + 0x29);
    AC0 -= AC1;
    AR1 = *(AR6 + 0x39);
    T0 = HI(AC0);
    || T1 = 7;
    sub_24585();
    if (T0 == 0) goto loc_23ED9;
    AR2 = 0x1c00;
    AR1 = *(AR6 + 0x7d);
    TC1 = (AR1 >= AR2);
    if (TC1) goto loc_23ED9;
    T0 = *(AR6 + 0x2b);
    T1 = *(AR6 + 0x3b);
    AR0 = *(AR6 + 0x29);
    AR1 = *(AR6 + 0x39);
    sub_24585();
    if (T0 == 0) goto loc_23ED9;
    TC1 = (*(AR5 + 0x3ad) & 0x7f) != 0;
    if (TC1) goto loc_23ED9;
    TC1 = (*(AR5 + 0x3af) & 0x7f) != 0;
    if (TC1) goto loc_23ED9;
    AR1 = *(AR6 + 0x9d);
    AR2 = 0x1600;
    AR1 = *(AR6 + 0x24) - AR1;
    TC1 = (AR2 >= AR1);
    if (TC1) goto loc_23ED9;
    AR2 = 0x1c29;
    AR1 = *(AR5 + 0x31b);
    TC1 = (AR1 >= AR2);
    if (!TC1)  /* next instruction; address phase always runs */
    *(AR5 + 0x31b) = 0x1c29;
loc_23ED9:
    SP += 8;
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    || T0 = T2;
    T3 = POP(); T2 = POP();
    FRCT = 0;
    SATD = 0;
    return;
}

/* @@ 0x00023EEB sub_23EEB | 132B | lifted | callers(1): sub_24BF4 */
void sub_23EEB(void)
{
    PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR7);
    PUSH(XAR6);
    SP += -0x133;
    XAR7 = AR4;
    XAR6 = SP[0x0];
    XAR4 = AR0;
    XAR5 = AR3;
    dbl(*(AR6 + 0x130)) = XAR1;
    dbl(*(AR6 + 0x12e)) = XAR2;
    XAR0 = SP[0x0];
    XAR1 = dbl(*(AR6 + 0x12e));
    AR0 += 0x106;
    dbl(SP[0x0]) = XAR1;
    XAR3 = AR0;
    XAR2 = SP[0x0];
    dbl(SP[0x2]) = XAR5;
    XAR1 = ST0;
    dbl(SP[0x4]) = XAR7;
    || T2 = T0;
    AR2 += 0x126;
    sub_23BA2();
    if (T2 <= 0) T0 = 0;
    if (T2 <= 0) goto loc_23F60;
    dbl(SP[0x0]) = XAR5;
    XAR4 = SP[0x0];
    XAR2 = SP[0x0];
    XAR0 = dbl(*(AR6 + 0x130));
    XAR1 = dbl(*(AR6 + 0x12e));
    XAR3 = ST0;
    dbl(SP[0x2]) = XAR7;
    AR4 += 0x126;
    AR2 += 0x106;
    sub_23CEF();
loc_23F60:
    SP += 0x133;
    XAR6 = POP();
    XAR7 = POP();
    XAR5 = POP();
    T2 = POP();
    return;
}

/* @@ 0x00023F6F sub_23F6F | 113B | lifted | callers(5): sub_20144, sub_202B2, sub_2036D, sub_23560, sub_24241 */
void sub_23F6F(void)
{
    PUSH(T2);
    T2 = T1;
    AC2 = 0;
    || T1 = AR1;
    AR3 = 0x20;
    || AR1 -= T2;
    TC2 = (T0 == AC2);
    TC1 = (AR1 >= AR3);
    if (TC1 || TC2) goto loc_23FCB;
    || AR1 = -AR1;
    TC2 = (AR0 == AC2);
    TC1 = (AR1 >= AR3);
    if (!TC1 && !TC2) goto loc_23F9B;
    || TC1 = (T1 < T2);
    *AR2 = T2;
    T0 = -T0;
    T2 = POP();
    return;
loc_23F9B:
    AR1 = T1 + 1;
    if (TC1) AR1 = T2 + 1;
    T2 -= AR1;
    HI(AC0) = T0;
    AC1 = AC0 << T2;
    || T1 -= AR1;
    HI(AC0) = AR0;
    AC0 = AC0 << T1;
    AC0 -= AC1;
    || T1 = 0;
    T1 = -EXP(AC0);
    if (AC0 != 0) AC0 = MANT(AC0);
    AR1 += T1;
    *AR2 = 0;
    || AR3 = HI(AC0);
    if (AR3 != 0) *AR2 = AR1;
    T0 = HI(AC0);
    T2 = POP();
    return;
loc_23FCB:
    if (AR0 != 0) *AR2 = T1;
    if (AR0 != 0) T0 = AR0;
    if (AR0 == 0) *AR2 = 0;
    if (AR0 == 0) T0 = 0;
    T2 = POP();
    return;
}

/* @@ 0x00023FE0 sub_23FE0 | 46B | lifted | callers(0):  */
void sub_23FE0(void)
{
    PUSH(T2);
    FRCT = 1;
    T2 = AR0;
    SMUL = 1;
    || HI(AC0) = T0;
    AC0 = T2 * AC0;
    || AR1 += T1;
    if (AC0 == 0) T2 = 0;
    SMUL = 0;
    FRCT = 0;
    T2 = -EXP(AC0);
    if (AC0 != 0) AC0 = MANT(AC0);
    AR1 += T2;
    AR3 = HI(AC0);
    T0 = HI(AC0);
    if (AR3 == 0) *AR2 = 0;
    if (AR3 != 0) *AR2 = AR1;
    T2 = POP();
    return;
}

/* @@ 0x0002400E sub_2400E | 38B | lifted | callers(3): sub_28383, sub_29413, sub_29D9B */
void sub_2400E(void)
{
    SP += -1;
    AC2 = T0;
    AC1 = AC0;
    AC1 ^= AC2;
    AC2 = abs(AC2);
    AC0 = abs(AC0);
    SP[0x0] = AC2;
    || TC1 = (AC0 < AC2);
    if (TC1) goto loc_2402E;
    REPEAT(0xf + 1)  /* next instruction */
    AC0 = SUBC(AC0, SP[0x0]);  /* divide step */
    if (AC1 < 0) AC0 = -AC0;
    SP += 1;
    return;
loc_2402E:
    AC0 = 0;
    SP += 1;
    return;
}

/* @@ 0x00024034 sub_24034 | 37B | lifted | callers(0):  */
void sub_24034(void)
{
    T1 = T0 - 0xf;
    AC0 = AC0 << T1;
    if (AC0 >= 0) goto loc_24051;
    AC0 = dbl(AC0H);
    AC0 = (-1 << 16);
    || AC1 = -AC0;
    AC0 &= AC1;
    AC0 = dbl(AC0H);
    AC0 = -AC0;
    goto locret_24057;
loc_24051:
    AC1 = (-1 << 16);
    AC0 &= AC1;
locret_24057:
    return;
}

/* @@ 0x00024059 sub_24059 | 51B | lifted | callers(5): sub_2408C, sub_26048, sub_2613C, sub_263DC, sub_28FF2 */
void sub_24059(void)
{
    if (AC0 == 0) return;
    || T1 = 0;
    XAR3 = &word_18C9C;
    FRCT = 1;
    T1 = -EXP(AC0);
    if (AC0 != 0) AC0 = MANT(AC0);
    AC1 = rnd(*AR3++ * AC0);
    AR1 = T1 + *AR0;
    || AC1 += (*AR3++ << 16);
    AC1 = (*AR3++ << 16);
    || T1 = HI(AC1);
    TC1 = (AR1 >> SP[0]) & 1;
    AC0 = rnd(AC1 + AC0 * T1);
    || AR1 += 1;
    if (TC1) AC0 = rnd(*AR3 * AC0);
    AR1 = AR1 >> 1;
    FRCT = 0;
    *AR0 = AR1;
    || return;
}

/* @@ 0x0002408C sub_2408C | 29B | lifted | callers(0):  */
void sub_2408C(void)
{
    SP += -1;
    XAR0 = SP[0x0];
    SP[0x0] = T0;
    sub_24059();
    || AR4 = T1;
    T1 = SP[0x0] - AR4;
    AC0 = AC0 << T1;
    AC0 = dbl(AC0H);
    AC0 = rnd(AC0);
    T0 = HI(AC0);
    SP += 1;
    return;
}

/* @@ 0x000240A9 sub_240A9 | 15B | lifted | callers(1): sub_28CF4 */
void sub_240A9(void)
{
    T1 = 0xad;
    AC0 = *AR0 * T1;
    T0 = AC0 + 0x3619;
    *AR0 = T0;
    return;
}

/* @@ 0x000240B8 sub_240B8 | 24B | lifted | callers(0):  */
void sub_240B8(void)
{
    T1 = T0 - 0xf;
    AC1 = AC0 << T1;
    AR1 = HI(AC1);
    HI(AC2) = AR1;
    || T1 = -T1;
    if (AC2 < 0) AC2 += (1 << 16);
    AC0 -= (AC2 << T1);
    AC0 = AC0 << T0;
    return;
}

/* @@ 0x000240D0 sub_240D0 | 63B | lifted | callers(6): sub_20000, sub_20500, sub_2410F, sub_271C8, sub_28B1C */
void sub_240D0(void)
{
    HI(AC0) = T0;
    || SMUL = 1;
    T0 = -EXP(AC0);
    AC0 = MANT(AC0);
    XAR3 = &word_18C84;
    T0 += T1;
    AC0 -= (*AR3++ << 16);
    || FRCT = 1;
    AC1 = rnd(*AR3++ * AC0);
    || T1 = HI(AC0);
    AC1 += (*AR3++ << 16);
    AC1 = rnd(T1 * AC1);
    AC1 += (*AR3++ << 16);
    AC1 = rnd(T1 * AC1);
    AC1 = AC1 >> 1;
    AC1 += (*AR3++ << 16);
    AC1 = rnd(T1 * AC1);
    AC1 = AC1 << 2;
    AC1 += (*AR3++ << 16);
    AC0 = AC1 >> 15;
    || SMUL = 0;
    AC1 = T0;
    || FRCT = 0;
    AC0 += (AC1 << 16);
    return;
}

/* @@ 0x0002410F sub_2410F | 23B | lifted | callers(8): sub_20D15, sub_2106A, sub_2739A, sub_27B5D, sub_27F89 */
void sub_2410F(void)
{
    SP += -1;
    sub_240D0();
    T1 = 0xf;
    T1 -= AR0;
    SATD = 1;
    AC0 = AC0 << T1;
    AC0 = rnd(AC0);
    SATD = 0;
    T0 = HI(AC0);
    SP += 1;
    return;
}

/* @@ 0x00024126 sub_24126 | 14B | lifted | callers(1): sub_231C1 */
void sub_24126(void)
{
    T1 = T0 - 0xf;
    AC1 = AC0 << T1;
    AC0 = (-1 << 16);
    AC0 &= AC1;
    return;
}

/* @@ 0x00024134 sub_24134 | 30B | lifted | callers(1): sub_231C1 */
void sub_24134(void)
{
    T1 = T0 - 0xf;
    SATD = 1;
    AC0 = AC0 << T1;
    AC1 = dbl(AC0H);
    AC0 = 0;
    AC0 = AC0 | 0xffff;
    AC1 += AC0;
    SATD = 0;
    AC0 = (-1 << 16);
    AC0 &= AC1;
    return;
}

/* @@ 0x00024152 sub_24152 | 79B | lifted | callers(24): sub_20000, sub_2036D, sub_20500, sub_21995, sub_219F2 */
void sub_24152(void)
{
    SP += -1;
    AC2 = T1;
    AC1 = AC0 >> 16;
    || SATD = 1;
    AC1 ^= AC2;
    AC2 = abs(AC2);
    AC0 = abs(AC0);
    SP[0x0] = AC2;
    || AC2 = AC2 << 16;
    TC1 = (AC0 < AC2);
    if (!TC1) AC0 = AC0 >> 1;
    if (!TC1) T0 += 1;
    AC0 = AC0 >> 1;
    || SXMD = 0;
    REPEAT(0xf + 1)  /* next instruction */
    AC0 = SUBC(AC0, SP[0x0]);  /* divide step */
    SXMD = 1;
    if (AC1 < 0) AC0 = -AC0;
    SP[0x0] = AC0;
    || T1 = 0;
    AC0 = (SP[0x0] << 16);
    T1 = -EXP(AC0);
    if (AC0 != 0) AC0 = MANT(AC0);
    AC1 = T0;
    AC1 -= AR0;
    AC1 += T1;
    || T0 = HI(AC0);
    *AR1 = AC1;
    || SATD = 0;
    if (T0 == 0) *AR1 = T0;
    SP += 1;
    return;
}

/* @@ 0x000241A1 sub_241A1 | 49B | lifted | callers(4): sub_210AF, sub_24241, sub_24734, sub_25824 */
void sub_241A1(void)
{
    AR1 -= T1;
    || AC2 = 0;
    T1 = AR1;
    || HI(AC0) = T0;
    AR1 = -0x20;
    || HI(AC1) = AR0;
    TC2 = (AC2 >= T1);
    TC1 = (T1 >= AR1);
    if (!TC2) T1 = -T1;
    if (!TC1) T1 = -0x20;
    if (!TC2) AC0 = AC0 << T1;
    if (TC2) AC1 = AC1 << T1;
    TC1 = (AC1 >= AC0);
    || T0 = 0;
    if (!TC1) T0 = 1;
    return;
}

/* @@ 0x000241D2 sub_241D2 | 111B | lifted | callers(11): sub_20144, sub_201FE, sub_202B2, sub_2036D, sub_20500 */
void sub_241D2(void)
{
    PUSH(T2);
    T2 = T1;
    AC0 = 0;
    || T1 = AR1;
    AR3 = 0x20;
    || AR1 -= T2;
    TC2 = (T0 == AC0);
    TC1 = (AR1 >= AR3);
    if (TC1 || TC2) goto loc_2422C;
    || AR1 = -AR1;
    TC2 = (AR0 == AC0);
    TC1 = (AR1 >= AR3);
    if (!TC1 && !TC2) goto loc_241FC;
    || TC1 = (T1 < T2);
    *AR2 = T2;
    T2 = POP();
    return;
loc_241FC:
    AR1 = T1 + 1;
    if (TC1) AR1 = T2 + 1;
    T2 -= AR1;
    HI(AC0) = T0;
    AC1 = AC0 << T2;
    || T1 -= AR1;
    HI(AC0) = AR0;
    AC0 = AC0 << T1;
    AC0 += AC1;
    || T1 = 0;
    T1 = -EXP(AC0);
    if (AC0 != 0) AC0 = MANT(AC0);
    AR1 += T1;
    *AR2 = 0;
    || AR3 = HI(AC0);
    if (AR3 != 0) *AR2 = AR1;
    T0 = HI(AC0);
    T2 = POP();
    return;
loc_2422C:
    if (AR0 != 0) *AR2 = T1;
    if (AR0 != 0) T0 = AR0;
    if (AR0 == 0) *AR2 = 0;
    if (AR0 == 0) T0 = 0;
    T2 = POP();
    return;
}

/* @@ 0x00024241 sub_24241 | 375B | lifted | callers(1): sub_243B8 */
void sub_24241(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR7);
    SP += -3;
    T2 = T0;
    if (T2 >= 0) AR5 = 1;
    SP[0x2] = T1;
    XAR7 = AR0;
    if (T2 >= 0) goto loc_24260;
    HI(AC0) = T2;
    || SATD = 1;
    AC0 = -AC0;
    T2 = HI(AC0);
    AR5 = -1;
loc_24260:
    T1 = SP[0x2];
    || SATD = 0;
    AR0 = 0x4d41;
    T0 = T2;
    || AR1 = 2;
    sub_241A1();
    if (T0 != 0) goto loc_242E2;
    T1 = SP[0x2];
    AR0 = 0x6a0a;
    T0 = T2;
    || AR1 = -1;
    sub_241A1();
    if (T0 == 0) goto loc_242DC;
    XAR2 = XSP;
    AR2 += 0;
    AR1 = SP[0x2];
    || T1 = 1;
    T0 = 0x4000;
    || AR0 = T2;
    sub_241D2();
    XAR2 = SP[0x1];
    AR1 = SP[0x2];
    || T1 = 1;
    T0 = 0x4000;
    || T3 = T0;
    AR0 = T2;
    sub_23F6F();
    HI(AC0) = T0;
    if (AC0 < 0) goto loc_242BC;
    XAR1 = SP[0x2];
    AR0 = SP[0x0];
    T0 = SP[0x1];
    || T1 = T3;
    sub_24152();
    goto loc_242D8;
    || T2 = T0;
loc_242BC:
    XAR1 = SP[0x2];
    AR0 = SP[0x0];
    || SATD = 1;
    T0 = SP[0x1];
    || T1 = T3;
    SATD = 0;
    || AC0 = -AC0;
    sub_24152();
    T2 = T0;
    HI(AC0) = T2;
    || SATD = 1;
    AC0 = -AC0;
    T2 = HI(AC0);
loc_242D8:
    goto loc_242FE;
    || AR2 = -1;
loc_242DC:
    AR3 = 0;
    goto loc_24302;
    || AR2 = -1;
loc_242E2:
    XAR1 = SP[0x2];
    AR0 = SP[0x2];
    || T0 = 1;
    AC0 = (0x4000 << 16);
    || T1 = T2;
    sub_24152();
    T2 = T0;
    HI(AC0) = T2;
    || SATD = 1;
    AC0 = -AC0;
    T2 = HI(AC0);
    AR2 = 0;
loc_242FE:
    AR3 = 0x6488;
loc_24302:
    SATD = 0;
    FRCT = 1;
    || HI(AC0) = T2;
    AR1 = SP[0x2];
    || AC0 = T2 * AC0;
    AR1 = (ulong)AR1 << 1;
    || T3 = 0;
    T3 = -EXP(AC0);
    if (AC0 != 0) AC0 = MANT(AC0);
    AR1 += T3;
    AC1 = -0x4925;
    || T0 = HI(AC0);
    T3 = AR1 - 1;
    || HI(AC0) = T0;
    AC0 = 0x71c7 * AC0;
    AC0 = AC0 << T3;
    AC0 += (AC1 << 16);
    || T1 = 0;
    T1 = -EXP(AC0);
    if (AC0 != 0) AC0 = MANT(AC0);
    AC0 = T0 * AC0;
    || T3 = AR1;
    AC1 = 0x6666;
    || T3 += T1;
    AC0 = AC0 << T3;
    AC0 += (AC1 << 16);
    || T1 = 0;
    T1 = -EXP(AC0);
    if (AC0 != 0) AC0 = MANT(AC0);
    AC1 = -0x5555;
    || T3 = AR1;
    T3 += T1;
    T3 -= 1;
    || AC0 = T0 * AC0;
    AC0 = AC0 << T3;
    AC0 += (AC1 << 16);
    || T3 = 0;
    T3 = -EXP(AC0);
    if (AC0 != 0) AC0 = MANT(AC0);
    AC0 = T0 * AC0;
    || T0 = 0;
    T1 = AR1;
    T0 = -EXP(AC0);
    if (AC0 != 0) AC0 = MANT(AC0);
    T1 += T3;
    T1 += T0;
    T1 -= 1;
    AC0 = T2 * AC0;
    AC1 = AC0 << T1;
    T1 = SP[0x2];
    || AC0 = T2;
    T1 -= 1;
    AC1 += (AC0 << 16);
    T1 = AR2;
    || AC0 = AC1 << T1;
    HI(AC1) = AR3;
    AC0 += (AC1 << T1);
    || T1 = 0;
    T1 = -EXP(AC0);
    if (AC0 != 0) AC0 = MANT(AC0);
    AR1 = 1;
    || AR2 = HI(AC0);
    AR1 += T1;
    T0 = HI(AC0);
    if (AR2 == 0) goto loc_243A6;
    if (AR5 >= 0) goto loc_243A8;
    T0 = HI(AC0);
    HI(AC0) = T0;
    || SATD = 1;
    AC0 = -AC0;
    goto loc_243A8;
    || T0 = HI(AC0);
loc_243A6:
    AR1 = 0;
loc_243A8:
    FRCT = 0;
    *AR7 = AR1;
    || SATD = 0;
    SP += 3;
    XAR7 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x000243B8 sub_243B8 | 208B | lifted | callers(0):  */
void sub_243B8(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR6);
    SP += -1;
    XAR5 = AR2;
    if (AR0 >= 0) AR2 = 0;
    if (AR0 < 0) AR2 = 2;
    if (T0 < 0) AR2 |= 1 << SP[0];
    if (AR0 != 0) goto loc_243F3;
    TC1 = (AR2 >> SP[0]) & 1;
    if (TC1) goto loc_243E9;
    if (T0 != 0) goto loc_243E3;
    SP[0x0] = 0;
    goto loc_2447A;
    || T0 = 0;
loc_243E3:
    T0 = 0x6488;
    goto loc_243ED;
loc_243E9:
    T0 = -0x6488;
loc_243ED:
    SP[0x0] = 1;
    goto loc_2447A;
loc_243F3:
    if (T0 != 0) goto loc_24410;
    TC1 = (AR2 >> SP[1]) & 1;
    if (!TC1) T0 = 0;
    if (!TC1) SP[0x0] = 0;
    if (TC1) T0 = 0x6488;
    if (TC1) SP[0x0] = 2;
    goto loc_2447A;
loc_24410:
    AR2 = 2;
    || AR3 = AR2;
    TC1 = (AR3 == AR2);
    if (TC1) goto loc_24433;
    AR2 = 3;
    TC1 = (AR3 == AR2);
    if (!TC1) T3 = 0;
    if (!TC1) AR6 = 0;
    if (TC1) T3 = 2;
    if (TC1) AR6 = -0x6488;
    goto loc_24439;
loc_24433:
    T3 = 2;
    AR6 = 0x6488;
loc_24439:
    HI(AC0) = AR0;
    T2 = -EXP(AC0);
    AC0 = MANT(AC0);
    HI(AC0) = T0;
    || AR0 = HI(AC0);
    AR1 += T2;
    T2 = -EXP(AC0);
    AC0 = MANT(AC0);
    T1 += T2;
    T0 = T1;
    T1 = AR0;
    AR0 = AR1;
    XAR1 = SP[0x0];
    sub_24152();
    XAR0 = SP[0x0];
    T1 = SP[0x0];
    sub_24241();
    T1 = SP[0x0] - T3;
    T1 -= 1;
    HI(AC0) = T0;
    AC1 = AC0 << T1;
    HI(AC0) = AR6;
    AC0 = AC0 >> 1;
    AC0 += AC1;
    T1 = -EXP(AC0);
    AC0 = MANT(AC0);
    AR1 = T3;
    AR1 += T1;
    AR1 += 1;
    SP[0x0] = AR1;
    T0 = HI(AC0);
loc_2447A:
    AR1 = SP[0x0];
    *AR5 = AR1;
    SP += 1;
    XAR6 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x00024488 sub_24488 | 79B | lifted | callers(3): sub_244D7, sub_24778, sub_2A0EB */
void sub_24488(void)
{
    AR1 = HI(AC0);
    AC2 = AR1;
    AC2 = AC2 << 16;
    AC0 -= AC2;
    XAR3 = &word_18C90;
    AC0 = AC0 >> 1;
    || FRCT = 1;
    T1 = AC0;
    AC1 = rnd(*AR3++ * T1);
    AC1 = AC1 >> 3;
    AC1 += (*AR3++ << 16);
    AC1 = rnd(T1 * AC1);
    AC1 = AC1 >> 3;
    AC2 = (*AR3++ << 16);
    AC2 = AC2 >> 1;
    AC1 += AC2;
    AC1 = rnd(T1 * AC1);
    AC1 = AC1 >> 2;
    AC2 = (*AR3++ << 16);
    AC2 = AC2 >> 1;
    AC1 += AC2;
    AC1 = rnd(T1 * AC1);
    AC1 = AC1 >> 1;
    AC1 += (*AR3++ << 16);
    AC1 = rnd(T1 * AC1);
    AC1 = AC1 >> 1;
    AC0 = AC1 + (*AR3++ << 16);
    AR1 += 1;
    *AR0 = AR1;
    || FRCT = 0;
    return;
}

/* @@ 0x000244D7 sub_244D7 | 35B | lifted | callers(4): sub_20B31, sub_24A3C, sub_29519, sub_29717 */
void sub_244D7(void)
{
    SP += -1;
    AR4 = AR0;
    T1 -= 0xf;
    XAR0 = SP[0x0];
    HI(AC0) = T0;
    AC0 = AC0 << T1;
    AR0 += 0;
    sub_24488();
    T1 = SP[0x0] - AR4;
    AC0 = AC0 << T1;
    AC0 = dbl(AC0H);
    AC0 = rnd(AC0);
    T0 = HI(AC0);
    SP += 1;
    return;
}

/* @@ 0x000244FA sub_244FA | 62B | lifted | callers(1): sub_218BF */
void sub_244FA(void)
{
    SP += -1;
    AC2 = T0;
    AC1 = AC0;
    AC1 ^= AC2;
    AC2 = abs(AC2);
    AC0 = abs(AC0);
    SP[0x0] = AC2;
    || TC1 = (AC0 < AC2);
    if (TC1) goto loc_24526;
    T0 = HI(AC0);
    TC1 = (T0 >= AC2);
    if (TC1) goto loc_2452C;
    AC0 = AC0 >> 1;
    REPEAT(0xf + 1)  /* next instruction */
    AC0 = SUBC(AC0, SP[0x0]);  /* divide step */
    if (AC1 < 0) AC0 = -AC0;
    SP += 1;
    return;
loc_24526:
    AC0 = 0;
    SP += 1;
    return;
loc_2452C:
    AC0 = 0x7fff;
    if (AC1 < 0) AC0 = -AC0;
    SP += 1;
    return;
}

/* @@ 0x00024538 sub_24538 | 38B | lifted | callers(11): sub_20087, sub_25F78, sub_2682F, sub_26CEB, sub_276E2 */
void sub_24538(void)
{
    SP += -1;
    AC2 = T0;
    AC1 = AC0;
    AC1 ^= AC2;
    AC2 = abs(AC2);
    AC0 = abs(AC0);
    SP[0x0] = AC2;
    || TC1 = (AC0 < AC2);
    AC0 = AC0 >> 1;
    REPEAT_WHILE(0xf + 1, !TC1)  /* next instruction */
    AC0 = SUBC(AC0, SP[0x0]);  /* divide step */
    if (TC1) AC0 = 0;
    if (AC1 < 0) AC0 = -AC0;
    SP += 1;
    return;
}

/* @@ 0x0002455E sub_2455E | 39B | lifted | callers(0):  */
void sub_2455E(void)
{
    HI(AC0) = T0;
    AC0 = AC0 >> 6;
    AC0 = abs(AC0);
    T0 = HI(AC0);
    XAR3 = &word_18CB4;
    AR1 = T0 + 1;
    T1 = *(AR3 + T0);
    || AC1 = (ulong)AC0 << 16;
    T0 = AR1 & 0x1ff;
    || HI(AC0) = T1;
    AC0 = AC0 + *(AR3 + T0) * AC1;
    AC0 = AC0 - T1 * AC1;
    T0 = HI(AC0);
    return;
}

/* @@ 0x00024585 sub_24585 | 49B | lifted | callers(5): sub_20144, sub_201FE, sub_20500, sub_23CEF, sub_24778 */
void sub_24585(void)
{
    AR1 -= T1;
    || AC2 = 0;
    T1 = AR1;
    || HI(AC0) = T0;
    AR1 = -0x20;
    || HI(AC1) = AR0;
    TC2 = (AC2 >= T1);
    TC1 = (T1 >= AR1);
    if (!TC2) T1 = -T1;
    if (!TC1) T1 = -0x20;
    if (!TC2) AC0 = AC0 << T1;
    if (TC2) AC1 = AC1 << T1;
    TC1 = (AC0 >= AC1);
    || T0 = 0;
    if (!TC1) T0 = 1;
    return;
}

/* @@ 0x000245B8 sub_245B8 | 96B | lifted | callers(1): sub_23A2B */
void sub_245B8(void)
{
    SP += -0x43;
    SP[0x0] = T0;
    || BRC0 = 0x1f;
    SATD = 1;
    XAR3 = SP[0x2];
    || BLOCK_REPEAT(BRC + 1, loc_245FB)  /* loop through loc_245FB */
    AC3 = *AR1++;
    || AC1 = 0;
    AC0 = abs(AC3);
    AC3 = *AR1++;
    || AC1 += AC0;
    AC0 = abs(AC3);
    AC3 = *AR1++;
    || AC1 += AC0;
    AC0 = abs(AC3);
    AC3 = *AR1++;
    || AC1 += AC0;
    AC0 = abs(AC3);
    AC3 = *AR1++;
    || AC1 += AC0;
    AC0 = abs(AC3);
    AC3 = *AR1++;
    || AC1 += AC0;
    AC0 = abs(AC3);
    AC3 = *AR1++;
    || AC1 += AC0;
    AC0 = abs(AC3);
    AC3 = *AR1++;
    || AC1 += AC0;
    AC0 = abs(AC3);
    AC1 += AC0;
    AC1 = AC1 << 13;
loc_245FB:
    dbl(*AR3++) = AC1;
    SATD = 0;
    XAR1 = SP[0x2];
    XAR2 = SP[0x0];
    T0 = 0x20;
    sub_282AA();
    AR1 = SP[0x0];
    T0 = AR1 - 3;
    SP += 0x43;
    return;
}

/* @@ 0x00024618 sub_24618 | 41B | lifted | callers(1): sub_24804 */
void sub_24618(void)
{
    SP += -1;
    if (AR3 <= 0) goto loc_24639;
    SP[0x0] = T1;
    || AR3 -= 1;
    BRC0 = AR3;
    XAR4 = SP[0x0];
    AR1++;
    BLOCK_REPEAT(BRC + 1, loc_24634)  /* loop through loc_24634 */
    || FRCT = 1;
    AC0 = *AR4 * uns(*AR1--);
    (AC0 >> 16) = (AC0 >> 16) + *AR4 * *AR1++;
loc_24634:
    dbl(*AR0++) = AC0;
    || AR1 += 2;
loc_24639:
    FRCT = 0;
    T0 += AR2;
    SP += 1;
    return;
}

/* @@ 0x00024641 sub_24641 | 51B | lifted | callers(1): sub_24804 */
void sub_24641(void)
{
    PUSH(T2);
    T2 = T1;
    T1 = T0;
    AR4 = T2;
    AR4 = max(T1, AR4);
    T0 = AR4;
    if (AR3 <= 0) goto loc_2466E;
    AR3 -= 1;
    BRC0 = AR3;
    T1 -= T0;
    T2 -= T0;
    AC0 = dbl(*AR2++);
    BLOCK_REPEAT(BRC + 1, loc_24668)  /* loop through loc_24668 */
    || SATD = 1;
    AC1 = dbl(*AR1++);
    || AC0 = AC0 << T2;
    AC1 = AC1 << T1;
    AC0 += AC1;
loc_24668:
    AC0 = dbl(*AR2++);
    || dbl(*AR0++) = AC0;
loc_2466E:
    SATD = 0;
    T2 = POP();
    return;
}

/* @@ 0x00024674 sub_24674 | 190B | lifted | callers(1): sub_24804 */
void sub_24674(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR6);
    PUSH(XAR7);
    SP += -0xa;
    T3 = T0;
    dbl(SP[0x4]) = XAR0;
    XAR6 = dbl(AR0);
    T0 = 0x39;
    XAR5 = AR2;
    || T2 = T1;
    AR1 += T3;  /* hidden in IDA */
    || dbl(SP[0x8]) = XAR4;
    AR1 -= 0x9;  /* hidden in IDA */
    || dbl(ST0) = XAR3;
    XAR3 = AR6;
    || T0 -= T3;
    if (T0 < 0) goto loc_246A9;
    CSR = T0;
    REPEAT(CSR + 1)  /* next instruction */
    *AR3++ = *AR1++;
loc_246A9:
    if (T3 <= 0) goto loc_246B9;
    AR2 = T3 - 1;
    CSR = AR2;
    XAR1 = AR5;
    || REPEAT(CSR + 1)  /* next instruction */
    *AR3++ = *AR1++;
loc_246B9:
    XAR5 = dbl(ST0);
    XAR7 = dbl(SP[0x8]);
    BRC0 = 5;
    BLOCK_REPEAT(BRC + 1, loc_246E7)  /* loop through loc_246E7 */
    AR2 = *AR5++;
    T1 = *AR7++ - T2;
    || XAR0 = AR6;
    T0 = *AR5 - AR2;
    || AR0 += AR2;
    if (T0 <= 0) goto loc_246E7;
    AR2 = T0 - 1;
    XAR1 = AR0;
    || CSR = AR2;
    AC1 = (*AR1++ << 16);
    || REPEAT(CSR + 1)  /* next instruction */
    AC1 = (*AR1++ << 16);
    || *AR0++ = HI((AC1 << T1));
loc_246E7:
    AR2 = *AR5;
    XAR0 = AR6;
    T0 = 0x3a;
    AR0 += AR2;
    XAR1 = AR0;
    || T0 -= AR2;
    T1 = *AR7;
    || AR2 = T2;
    sub_28311();
    dbl(SP[0x0]) = XAR6;
    AR4 = 0x1d;
    AR3 = 0x3a;
    SP[0x2] = 6;
    || T0 = T2;
    XAR2 = &word_195E0;
    XAR1 = AR6;
    || T1 = 0;
    XAR0 = dbl(SP[0x4]);
    SP[0x3] = 0;
    sub_2A1F8();
    SP += 0xa;
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x00024734 sub_24734 | 68B | lifted | callers(1): sub_24804 */
void sub_24734(void)
{
    PUSH(XAR5);
    AR1 = -0x1e00;
    XAR5 = AR0;
    AR2 = *(AR5 + 0x28);
    TC1 = (AR1 < AR2);
    if (TC1) goto loc_2476E;
    T0 = *(AR5 + 0x29);
    T1 = *(AR5 + 0x39);
    AR1 = 5;
    AR0 = -0x5000;
    sub_241A1();
    if (T0 != 0) goto loc_2476E;
    AC0 = *(AR5 + 0x28);
    AC1 = 0xf00;
    AC0 = *(AR5 + 0x24) - AC0;
    TC1 = (AC0 >= AC1);
    if (TC1) goto loc_24772;
loc_2476E:
    T0 = 1;
    goto loc_24774;
loc_24772:
    T0 = 0;
loc_24774:
    XAR5 = POP();
    return;
}

/* @@ 0x00024778 sub_24778 | 138B | lifted | callers(1): sub_24804 */
void sub_24778(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    SP += -2;
    AC0 = *(AR1 + 0x9a);
    AC0 += *(AR1 + 0x9b);
    AC1 = AC0 << 15;
    XAR5 = AR0;
    || AC0 = AC1 | 0;
    if (T0 <= 0) goto loc_247A3;
    AC0 = (*(AR1 + 0x89) << 16);
    AC1 = AC1 >> 1;
    AC0 += (*(AR1 + 0x91) << 16);
    AC0 -= AC1;
    AC0 = AC0 << 1;
loc_247A3:
    AC1 = (0x1200 << 16);
    AC0 -= AC1;
    if (AC0 >= 0) goto loc_247F0;
    AC1 = (-0x5540 << 16);
    AC0 = AC0 << 16;
    || T1 = HI(AC0);
    AC1 = (ulong)AC1 << 0;
    AC0 = (ulong)AC0 << 0;
    AC0 = 0x2ab * AC0;
    AC0 = AC0 >> 10;
    AC0 = AC0 + AC1 * T1;
    XAR0 = SP[0x0];
    || AC0 = AC0 >> 9;
    sub_24488();
    T1 = -EXP(AC0);
    AC0 = MANT(AC0);
    T2 = T1 + SP[0x0];
    T0 = HI(AC0);
    T1 = T2;
    || AR1 = -6;
    AR0 = 0x51eb;
    || T3 = HI(AC0);
    sub_24585();
    if (T0 != 0) T2 = -6;
    if (T0 != 0) T3 = 0x51eb;
    goto loc_247F6;
loc_247F0:
    T2 = 1;
    T3 = 0x4000;
loc_247F6:
    *AR5 = T3;
    T0 = T2;
    SP += 2;
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x00024804 sub_24804 | 487B | lifted | callers(1): sub_23BA2 */
void sub_24804(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR7);
    PUSH(XAR6);
    SP += -0x96;
    XAR6 = XSP;
    XAR7 = AR2;
    dbl(*(AR6 + 0x82)) = XAR3;
    XAR5 = AR1;
    XAR2 = dbl(*(AR6 + 0xa0));
    dbl(*(AR6 + 0x84)) = XAR4;
    XAR3 = SP[0x2];
    dbl(*(AR6 + 0x86)) = XAR2;
    dbl(*(AR6 + 0x88)) = XAR0;
    *(AR6 + 0x90) = T0;
    *(AR6 + 0x92) = -0x1e;
    REPEAT(0x1f + 1)  /* next instruction */
    || AC0 = 0;
    dbl(*AR3++) = AC0;
    XAR0 = dbl(*(AR6 + 0x9c));
    T0 = 7;
    sub_28272();
    XAR3 = dbl(*(AR6 + 0x9c));
    AR1 = T0;
    XAR0 = dbl(*(AR6 + 0x86));
    *(AR6 + 0x91) = AR1;
    sub_24734();
    dbl(*(AR6 + 0x8c)) = XAR7;
    dbl(*(AR6 + 0x8a)) = XAR5;
    *(AR6 + 0x93) = T0;
    T2 = 0;
loc_24873:
    XAR3 = SP[0x42];
    XAR5 = dbl(*(AR6 + 0x8a));
    XAR1 = dbl(*(AR6 + 0x82));
    XAR2 = dbl(*(AR6 + 0x84));
    T0 = *(AR6 + 0x90);
    XAR4 = dbl(*(AR6 + 0x9c));
    T1 = *(AR6 + 0x91);
    dbl(SP[0x0]) = XAR3;
    dbl(*(AR6 + 0x8e)) = XAR5;
    XAR0 = AR5;
    XAR3 = dbl(*(AR6 + 0x9e));
    sub_24674();
    XAR7 = SP[0x42];
    T3 = T0;
    if (T2 != 0) goto loc_248DA;
    AR1 = *(AR6 + 0x93);
    if (AR1 == 0) goto loc_248DA;
    XAR1 = dbl(*(AR6 + 0x86));
    T0 = 0;
    XAR0 = (AR6 + 0x94);
    sub_24778();
    AR3 = 0x20;
    T1 = *(AR6 + 0x94);
    XAR0 = AR5;
    || AR2 = T0;
    XAR1 = AR5;
    || T0 = T3;
    sub_24618();
    T3 = T0;
loc_248DA:
    XAR3 = SP[0x42];
    dbl(SP[0x0]) = XAR3;
    *(AR6 + 0x83) += 0x31;
    *(AR6 + 0x85) += 0xb;
    T0 = *(AR6 + 0x90);
    XAR4 = dbl(*(AR6 + 0x9c));
    T1 = *(AR6 + 0x91);
    XAR0 = AR7;
    XAR1 = dbl(*(AR6 + 0x82));
    XAR2 = dbl(*(AR6 + 0x84));
    XAR3 = dbl(*(AR6 + 0x9e));
    sub_24674();
    *(AR6 + 0x95) = T0;
    if (T2 != 0) goto loc_24946;
    AR1 = *(AR6 + 0x93);
    if (AR1 == 0) goto loc_24946;
    XAR1 = dbl(*(AR6 + 0x86));
    T0 = 1;
    XAR0 = (AR6 + 0x94);
    sub_24778();
    AR3 = 0x20;
    T1 = *(AR6 + 0x94);
    XAR1 = AR7;
    XAR0 = AR7;
    || AR2 = T0;
    T0 = *(AR6 + 0x95);
    sub_24618();
    *(AR6 + 0x95) = T0;
loc_24946:
    AC0 = 0;
    XAR0 = dbl(*(AR6 + 0x8e));
    *(AR6 + 0x83) += 0x31;
    dbl(*(AR5 + 2)) = AC0;
    dbl(*(AR7 + 2)) = AC0;
    T1 = *(AR6 + 0x95);
    XAR2 = AR7;
    XAR1 = AR5;
    || dbl(*AR5) = AC0;
    dbl(*AR7) = AC0;
    *(AR6 + 0x85) += 0xb;
    AR3 = 0x20;
    || T0 = T3;
    sub_24641();
    XAR1 = SP[0x2];
    XAR0 = SP[0x2];
    XAR3 = dbl(*(AR6 + 0x8c));
    XAR2 = dbl(*(AR6 + 0x8e));
    T1 = T0;
    T0 = *(AR6 + 0x92);
    *AR3 = T1;
    AR3 = 0x20;
    sub_24641();
    *(AR6 + 0x92) = T0;
    XAR0 = AR5;
    XAR1 = dbl(*(AR6 + 0x8e));
    XAR2 = dbl(*(AR6 + 0x8c));
    T0 = 0x20;
    sub_282AA();
    *(AR6 + 0x8b) += 0x20;
    T2 += 1;
    AR1 = 8;
    TC1 = (T2 < AR1);
    *(AR6 + 0x8d) += 1;
    if (TC1) goto loc_24873;
    XAR2 = (AR6 + 0x92);
    XAR1 = SP[0x2];
    XAR0 = dbl(*(AR6 + 0x88));
    T0 = 0x20;
    sub_282AA();
    SP += 0x96;
    XAR6 = POP();
    XAR7 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x000249EC sub_249EC | 77B | lifted | callers(1): sub_23A2B */
void sub_249EC(void)
{
    PUSH(T3); PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR6);
    PUSH(XAR7);
    AC0 = 0;
    XAR5 = AR0;
    || AR0 = T1;
    XAR7 = AR2;
    || M40 = 1;
    AR6 = T0;
    || REPEAT(0x7f + 1)  /* next instruction */
    AC0 += dbl(*AR1++);
    T0 = -EXP(AC0);
    AC0 = MANT(AC0);
    AR0 += T0;
    T1 = HI(AC0);
    if (T1 != 0) goto loc_24A16;
    AR0 = -0xd;
    T1 = 0x68db;
loc_24A16:
    AC0 = 0;
    || REPEAT(0x7f + 1)  /* next instruction */
    AC0 += dbl(*AR5++);
    T0 = -EXP(AC0);
    AC0 = MANT(AC0);
    AR5 = T0;
    T0 = AR6;
    T0 += AR5;
    XAR1 = AR7;
    || M40 = 0;
    sub_24152();
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T3 = POP(); T2 = POP();
    return;
}

/* @@ 0x00024A3C sub_24A3C | 103B | lifted | callers(1): sub_24AA4 */
void sub_24A3C(void)
{
    PUSH(T2);
    PUSH(XAR5);
    SP += -1;
    HI(AC0) = T1;
    T1 = AR1 - 5;
    AC0 = AC0 << T1;
    AR1 = HI(AC0);
    XAR5 = AR0;
    || TC1 = (AR3 >= AR1);
    AR4 = SP[0x4];
    || T2 = AR4;
    if (TC1) goto loc_24A99;
    AC0 = AR2;
    AC0 -= T0;
    AC0 -= AR4;
    AC0 = AC0 << 16;
    if (AC0 <= 0) goto loc_24A99;
    AR1 = 0x200;
    || AR2 = HI(AC0);
    TC1 = (AR1 >= AR2);
    if (!TC1) AR2 = 0x200;
    HI(AC0) = AR2;
    || FRCT = 1;
    AC0 = T2 * AC0;
    T2 = -EXP(AC0);
    AC0 = MANT(AC0);
    FRCT = 0;
    T1 = T2 + 8;
    T0 = HI(AC0);
    || AR0 = 3;
    sub_244D7();
    FRCT = 1;
    AC0 = *AR5 * T0;
    || SATD = 1;
    AC0 = AC0 << 3;
    *AR5 = HI(AC0);
    || SATD = 0;
loc_24A99:
    FRCT = 0;
    SP += 1;
    XAR5 = POP();
    T2 = POP();
    return;
}

/* @@ 0x00024AA4 sub_24AA4 | 120B | lifted | callers(1): sub_23CEF */
void sub_24AA4(void)
{
    PUSH(T2);
    PUSH(XAR5);
    PUSH(XAR6);
    PUSH(XAR7);
    SP += -5;
    AR4 = 0x42b8;
    XAR5 = AR3;
    XAR6 = AR2;
    AR3 = -0x4800;
    AR2 = 0x480;
    XAR7 = AR1;
    || HI(AC0) = T0;
    dbl(SP[0x2]) = XAR0;
    || AC0 = AC0 << 8;
    T1 = *AR6;
    || T2 = HI(AC0);
    SP[0x0] = T2;
    T0 = *AR7;
    || AR1 = *AR5;  /* hidden in IDA */
    XAR0 = dbl(SP[0x2]);
    sub_24A3C();
    XAR0 = dbl(SP[0x2]);
    AR0++;
    AR4 = 0x32b8;
    AR3 = -0x5000;
    AR2 = 0x400;
    AR1 = *(AR5 + 2);
    T1 = *(AR6 + 2);
    T0 = *(AR7 + 1);
    sub_24A3C();
    AR4 = 0x22b8;
    XAR0 = dbl(SP[0x2]);
    AR3 = -0x5400;
    AR2 = 0x380;
    AR1 = +AR5;
    T1 = +AR6;
    T0 = *(AR7 + 2);
    || AR0 += 2;
    sub_24A3C();
    SP += 5;
    XAR7 = POP();
    XAR6 = POP();
    XAR5 = POP();
    T2 = POP();
    return;
}

/* @@ 0x00024B1C sub_24B1C | 216B | lifted | callers(1): sub_23A2B */
void sub_24B1C(void)
{
    SP += -3;
    AR2 = 0x3334;
    AR4 = *AR0;
    TC1 = (AR4 < AR2);
    if (TC1) goto loc_24B3D;
    T1 = *(AR0 + 2);
    AR2 = 0x3333;
    XAR3 = AR0;
    || TC1 = (T1 < AR2);
    AR3 += 2;
    if (TC1) goto loc_24BE8;
loc_24B3D:
    T1 = 0x199a;
    XAR3 = AR0;
    || TC1 = (AR4 < T1);
    AR2 = *(AR0 + 2);
    || AR3 += 2;
    if (TC1) goto loc_24B59;
    T1 = AR4;
    T1 = T1 >> 1;
    TC1 = (AR2 < T1);
    if (TC1) goto loc_24BE8;
loc_24B59:
    T1 = 0x3334;
    TC1 = (AR2 < T1);
    if (TC1) goto loc_24B6C;
    T1 = 0x3333;
    TC1 = (AR4 < T1);
    if (TC1) goto loc_24BE0;
loc_24B6C:
    T1 = 0x199a;
    TC1 = (AR2 < T1);
    if (TC1) goto loc_24B7D;
    AR2 = AR2 >> 1;
    TC1 = (AR4 < AR2);
    if (TC1) goto loc_24BE0;
loc_24B7D:
    AC1 = (*AR0 << 15);
    AC0 = (*AR3 << 15);
    AC0 += AC1;
    *(AR0 + 1) = HI(AC0);
    AC3 = (*(AR1 + 2) << 16);
    AR2 = *AR1;
    AC2 = AC3 >> 1;
    dbl(SP[0x0]) = AC2;
    || HI(AC1) = AR2;
    AC2 = dbl(SP[0x0]);
    || AC0 = AC1 >> 1;
    AR4 = 0xccc;
    || AC2 += AC0;
    *(AR1 + 1) = HI(AC2);
    AR3 = *AR0;
    TC1 = (AR3 >= AR4);
    if (TC1) goto loc_24BF0;
    AC1 -= dbl(SP[0x0]);
    T1 = 0x3332;
    || HI(AC2) = AR2;
    AC1 = abs(AC1);
    AC1 = AC1 - T1 * AC2;
    if (AC1 < 0) goto loc_24BD4;
    AC1 = AC3 | 0;
    HI(AC2) = AR2;
    T1 = 0x1998;
    || AC1 -= AC0;
    AC1 = abs(AC1);
    AC1 = AC1 - T1 * AC2;
    if (AC1 < 0) AC0 += AC3;
    if (AC1 < 0) *(AR1 + 1) = HI(AC0);
    goto loc_24BF0;
loc_24BD4:
    AC1 = dbl(SP[0x0]);
    AC1 = AC1 >> 1;
    AC1 += AC0;
    *(AR1 + 1) = HI(AC1);
    goto loc_24BF0;
loc_24BE0:
    AR2 = *AR1;
    *(AR1 + 1) = AR2;
    AR1 = *AR0;
    goto loc_24BEE;
loc_24BE8:
    AR2 = *(AR1 + 2);
    *(AR1 + 1) = AR2;
    AR1 = *AR3;
loc_24BEE:
    *(AR0 + 1) = AR1;
loc_24BF0:
    SP += 3;
    return;
}

