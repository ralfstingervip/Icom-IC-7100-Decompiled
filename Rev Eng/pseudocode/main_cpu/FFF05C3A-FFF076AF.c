/* @@ 0xFFF05C3A sub_FFF05C3A | 167B | ghidra | callers(0):  */
undefined4 sub_FFF05C3A(void)
{
 ushort uVar1;
 ushort *puVar2;
 undefined4 in_R1;
 undefined4 uVar3;
 uint uVar4;
 byte local_4;
 byte bStack_3;
 puVar2 = DAT_0000029c;
 DAT_0000da16._0_1_ = 0;
 DAT_0000029c = DAT_0000029c + 1;
 uVar1 = *puVar2;
 if (uVar1 == 0) {
  uVar3 = sub_FFF05C0F();
  return uVar3;
 }
 bStack_3 = (byte)uVar1;
 DAT_000002a0 = bStack_3 >> 2;
 if (DAT_000002a2 != '\0') {
  local_4 = (byte)(uVar1 >> 8);
  if ((uVar1 & 0x8000) != 0) {
   uVar4 = (local_4 & 0x7f) >> 5;
   if (uVar4 == 1) {
    uVar4 = 1000;
   }
   else if (uVar4 == 2) {
    uVar4 = 0x6e0;
   }
   else if (uVar4 == 3) {
    uVar4 = 0x82d;
   }
   else if (uVar4 == 4) {
    uVar4 = 0x9c4;
   }
   else if (uVar4 == 5) {
    uVar4 = 0x76c;
   }
   else {
    uVar4 = 500;
   }
   DAT_000089bf = (char)(uVar4 / 10);
   DAT_000089c2 = DAT_000089c2 | 0x20;
   DAT_000002a1 = 1;
   DAT_0000d5ab = DAT_0000d5ab | 0x40;
   return in_R1;
  }
  if (DAT_000002a1 != '\0') {
   uVar3 = sub_FFF05CE1();
   return uVar3;
  }
 }
 return in_R1;
}

/* @@ 0xFFF05CE1 sub_FFF05CE1 | 26B | ghidra | callers(0):  */
undefined4 sub_FFF05CE1(void)
{
 undefined4 in_R1;
 DAT_000089c2 = DAT_000089c2 & 0xdf;
 DAT_000002a1 = 0;
 DAT_0000d5ab = DAT_0000d5ab | 0x40;
 return in_R1;
}

/* @@ 0xFFF05CFB sub_FFF05CFB | 9B | ghidra | callers(1): sub_FFF1B771 */
void sub_FFF05CFB(void)
{
 DAT_000089c2 = DAT_000089c2 & 0xbf;
 return;
}

/* @@ 0xFFF05D04 sub_FFF05D04 | 17B | ghidra | callers(2): sub_FFF18F4B, sub_FFF43507 */
void sub_FFF05D04(void)
{
 DAT_000089c2 = DAT_000089c2 | 0x40;
 DAT_0000d5ab = DAT_0000d5ab | 0x40;
 return;
}

/* @@ 0xFFF05D15 sub_FFF05D15 | 17B | ghidra | callers(1): sub_FFF18F4B */
void sub_FFF05D15(void)
{
 DAT_000089c2 = DAT_000089c2 & 0xbf;
 DAT_0000d5ab = DAT_0000d5ab | 0x40;
 return;
}

/* @@ 0xFFF05D26 sub_FFF05D26 | 37B | ghidra | callers(3): sub_FFF0F487, sub_FFF107BA, sub_FFF1DECF */
bool sub_FFF05D26(void)
{
 bool bVar1;
 bVar1 = false;
 if ((DAT_000089c2 & 0x80) != 0) {
  bVar1 = ((&DAT_fff97584)[DAT_000002a3] & 0x80) != 0;
 }
 return bVar1;
}

/* @@ 0xFFF05D4B sub_FFF05D4B | 37B | ghidra | callers(1): sub_FFF0F487 */
bool sub_FFF05D4B(void)
{
 bool bVar1;
 bVar1 = false;
 if ((DAT_000089c2 & 0x80) != 0) {
  bVar1 = ((&DAT_fff97584)[DAT_000002a3] & 0x40) != 0;
 }
 return bVar1;
}

/* @@ 0xFFF05D70 sub_FFF05D70 | 38B | ghidra | callers(7): sub_FFF0F487, sub_FFF107BA, sub_FFF10DEE, sub_FFF17882, sub_FFF1DECF */
void sub_FFF05D70(void)
{
 if (((DAT_000089c2 & 0x80) != 0) &&
  ((((&DAT_fff97584)[DAT_000002a3] & 0x40) != 0 || (((&DAT_fff97584)[DAT_000002a3] & 0x20) != 0))
  )) {
  sub_FFF05C0F();
 }
 sub_FFF24E94();
 return;
}

/* @@ 0xFFF05D96 sub_FFF05D96 | 70B | ghidra | callers(1): sub_FFF067C5 */
void sub_FFF05D96(void)
{
 sub_FFFFC82E(0xfe);
 sub_FFFFC82E(0);
 sub_FFFFC82E(4);
 sub_FFFFC82E(0x80);
 sub_FFFFC82E(0x80);
 sub_FFFFC82E(0x80);
 sub_FFFFC82E(0xfd);
 return;
}

/* @@ 0xFFF05DDC sub_FFF05DDC | 341B | ghidra | callers(1): sub_FFF1B9B1 | strings:  CPU M ; 1.11;   C ;   DSP I ;      S ;               D  */
void sub_FFF05DDC(void)
{
 undefined1 uVar1;
 char cVar2;
 char *pcVar3;
 char *pcVar4;
 undefined1 *puVar5;
 byte *pbVar6;
 undefined1 *puVar7;
 int iVar8;
 int iVar9;
 char local_54 [7];
 undefined4 local_4d;
 undefined4 local_49;
 char local_45;
 undefined1 local_44;
 char local_43;
 char local_42;
 char acStack_41 [8];
 undefined1 local_39;
 undefined1 local_38;
 undefined1 local_37;
 undefined1 local_36;
 char local_30 [7];
 undefined1 local_29;
 undefined1 local_28;
 undefined1 local_27;
 undefined1 local_26;
 undefined1 auStack_25 [16];
 char local_15;
 char local_14;
 pcVar3 = local_54;
 pcVar4 = local_54;
 for (iVar8 = 0x21; iVar8 != 0; iVar8 = iVar8 + -1) {
  *pcVar3 = 0x20;
  pcVar3 = pcVar3 + 1;
 }
 pcVar3 = local_30;
 for (iVar8 = 0x21; iVar8 != 0; iVar8 = iVar8 + -1) {
  *pcVar3 = ' ';
  pcVar3 = pcVar3 + 1;
 }
 pcVar3 = " CPU M ";
 for (iVar8 = 7; iVar8 != 0; iVar8 = iVar8 + -1) {
  *pcVar4 = *pcVar3;
  pcVar4 = pcVar4 + 1;
  pcVar3 = pcVar3 + 1;
 }
 local_4d = 0x312e3131;
 local_49 = 0x20204320;
 local_45 = DAT_0000b1d2 + '0';
 local_44 = 0x2e;
 local_43 = DAT_0000b1d3 + '0';
 pcVar3 = acStack_41;
 local_42 = DAT_0000b1d4 + '0';
 pcVar4 = "  DSP I ";
 for (iVar8 = 8; iVar8 != 0; iVar8 = iVar8 + -1) {
  *pcVar3 = *pcVar4;
  pcVar3 = pcVar3 + 1;
  pcVar4 = pcVar4 + 1;
 }
 local_39 = DAT_00000470._1_1_;
 local_38 = 0x2e;
 local_37 = DAT_00000470._2_1_;
 local_36 = (undefined1)DAT_00000470;
 sub_FFF28053(local_54,'!','0','\x0f');
 pcVar3 = local_30;
 pcVar4 = "     S ";
 for (iVar8 = 7; iVar8 != 0; iVar8 = iVar8 + -1) {
  *pcVar3 = *pcVar4;
  pcVar3 = pcVar3 + 1;
  pcVar4 = pcVar4 + 1;
 }
 local_29 = DAT_0000d94b;
 local_28 = 0x2e;
 local_27 = DAT_0000d94c;
 local_26 = DAT_0000d94d;
 puVar5 = auStack_25;
 puVar7 = &aD_3;
 for (iVar8 = 0x10; iVar8 != 0; iVar8 = iVar8 + -1) {
  *puVar5 = *puVar7;
  puVar5 = puVar5 + 1;
  puVar7 = puVar7 + 1;
 }
 pbVar6 = sub_FFF45411();
 sub_FFF1ACD2(&local_15,pbVar6,2);
 local_15 = local_14;
 local_14 = 0x2e;
 sub_FFF28053(local_30,'!','0','\x0f');
 sub_FFFFC82E(0xfe);
 sub_FFFFC82E(0);
 sub_FFFFC82E(7);
 sub_FFFFC82E(2);
 sub_FFFFC82E(0xfd);
 sub_FFFFC82E(0xfe);
 sub_FFFFC82E(0);
 sub_FFFFC82E(9);
 pcVar3 = local_54;
 iVar8 = 0x21;
 iVar9 = 0x21;
 do {
  uVar1 = *pcVar3;
  pcVar3 = pcVar3 + 1;
  sub_FFFFC82E(uVar1);
  iVar9 = iVar9 + -1;
 } while (iVar9 != 0);
 pcVar3 = local_30;
 do {
  cVar2 = *pcVar3;
  pcVar3 = pcVar3 + 1;
  sub_FFFFC82E(cVar2);
  iVar8 = iVar8 + -1;
 } while (iVar8 != 0);
 sub_FFFFC82E(0xfd);
 return;
}

/* @@ 0xFFF05F31 sub_FFF05F31 | 52B | ghidra | callers(1): sub_FFF06096 */
bool sub_FFF05F31(undefined1 *param_1)
{
 byte bVar1;
 undefined1 uVar2;
 bool bVar3;
 bVar1 = DAT_0008824c;
 bVar3 = true;
 if ((bVar1 & 0x78) != 0) {
  bVar3 = (bVar1 & 0x60) != 0;
  if (bVar3) {
   uVar2 = DAT_0008824d;
   *param_1 = uVar2;
  }
  bVar3 = !bVar3;
  bVar1 = DAT_0008824c;
  if ((bVar1 & 0x38) != 0) {
   bVar1 = DAT_0008824c;
   DAT_0008824c = bVar1 & 199;
   do {
    bVar1 = DAT_0008824c;
   } while ((bVar1 & 0x38) != 0);
  }
 }
 return bVar3;
}

/* @@ 0xFFF05F65 sub_FFF05F65 | 276B | ghidra | callers(1): sub_FFF067C5 | strings: RESETEXIT ERROR */
undefined1 sub_FFF05F65(void)
{
 byte bVar1;
 char *pcVar2;
 bool bVar3;
 undefined1 *puVar4;
 char *pcVar5;
 int iVar6;
 uint uVar7;
 char local_40 [8];
 char acStack_38 [8];
 char acStack_30 [8];
 char acStack_28 [8];
 byte local_20 [4];
 undefined1 local_1c;
 char *local_18;
 char *local_14;
 char *local_10;
 char *local_c;
 byte *local_8;
 undefined1 local_4;
 pcVar2 = local_40;
 puVar4 = &DAT_fff9dc69;
 local_1c = 0;
 for (iVar6 = 5; iVar6 != 0; iVar6 = iVar6 + -1) {
  *pcVar2 = *puVar4;
  pcVar2 = pcVar2 + 1;
  puVar4 = puVar4 + 1;
 }
 pcVar5 = "RESETEXIT ERROR";
 pcVar2 = acStack_38;
 for (iVar6 = 5; iVar6 != 0; iVar6 = iVar6 + -1) {
  *pcVar2 = *pcVar5;
  pcVar2 = pcVar2 + 1;
  pcVar5 = pcVar5 + 1;
 }
 pcVar5 = "EXIT ERROR";
 pcVar2 = acStack_30;
 for (iVar6 = 5; iVar6 != 0; iVar6 = iVar6 + -1) {
  *pcVar2 = *pcVar5;
  pcVar2 = pcVar2 + 1;
  pcVar5 = pcVar5 + 1;
 }
 pcVar5 = "ERROR";
 pcVar2 = acStack_28;
 for (iVar6 = 5; iVar6 != 0; iVar6 = iVar6 + -1) {
  *pcVar2 = *pcVar5;
  pcVar2 = pcVar2 + 1;
  pcVar5 = pcVar5 + 1;
 }
 sub_FFFFC83B(0);
 sub_FFF42F41();
 sub_FFF3DC7E();
 local_18 = local_40;
 local_14 = acStack_38;
 local_10 = acStack_30;
 local_c = acStack_28;
 local_8 = (byte *)(local_40 + 4);
 do {
  do {
   sub_FFF42F64();
   bVar3 = sub_FFFFC226(local_20);
   if (!bVar3) {
    sub_FFF3DC89((uint)local_20[0]);
   }
   iVar6 = sub_FFF3DCB1(local_20);
  } while (iVar6 != 0);
  sub_FFFFC280(local_20[0]);
  uVar7 = 0;
  local_4 = 0;
  pcVar2 = local_40;
  while( true ) {
   pcVar5 = local_18;
   pcVar2 = pcVar2 + 1;
   uVar7 = uVar7 & 0xff;
   if (3 < uVar7) break;
   local_40[uVar7] = *pcVar2;
   uVar7 = uVar7 + 1;
   local_4 = (char)uVar7;
  }
  *local_8 = local_20[0];
  iVar6 = sub_FFF7B5FB(pcVar5,local_14,5);
  if (iVar6 == 0) {
   boot_delay_ms(2000);
   WDT_TCSR_WINA = 0xa5ff;
   WDT_TCSR_WINA = 0x5afe;
   WDT_RSTCSR_WINA = 0x5a5f;
   do {
          /* WARNING: Do nothing block with infinite loop */
   } while( true );
  }
  iVar6 = sub_FFF7B5FB(local_18,local_10,5);
  if (iVar6 == 0) {
   bVar1 = DAT_0008c011;
   DAT_0008c011 = bVar1 | 0x80;
   boot_delay_ms(0xd2);
   bVar1 = DAT_0008c011;
   DAT_0008c011 = bVar1 & 0x7f;
   sub_FFF024A2(200);
   sub_FFF40421();
   sub_FFF3DC73();
   sub_FFF3DBFB();
   sub_FFF3DDF2();
   return local_1c;
  }
  iVar6 = sub_FFF7B5FB(local_18,local_c,5);
 } while (iVar6 != 0);
 return 1;
}

/* @@ 0xFFF06025 sub_FFF06025 | 29B | ghidra | callers(0):  */
void sub_FFF06025(void)
{
 WDT_TCSR_WINA = 0xa5ff;
 WDT_TCSR_WINA = 0x5afe;
 WDT_RSTCSR_WINA = 0x5a5f;
 do {
          /* WARNING: Do nothing block with infinite loop */
 } while( true );
}

/* @@ 0xFFF06096 sub_FFF06096 | 341B | ghidra | callers(1): sub_FFF067C5 | strings: RESETEXIT ERROR */
undefined1 sub_FFF06096(void)
{
 byte bVar1;
 char *pcVar2;
 bool bVar3;
 char *pcVar4;
 int iVar5;
 uint uVar6;
 char local_48 [8];
 char acStack_40 [8];
 char acStack_38 [8];
 char acStack_30 [8];
 char local_28 [4];
 undefined1 local_24;
 undefined4 local_20;
 undefined4 local_1c;
 char *local_18;
 char *local_14;
 char *local_10;
 char *local_c;
 char *local_8;
 undefined1 local_4;
 pcVar2 = local_48;
 pcVar4 = "";
 local_24 = 0;
 for (iVar5 = 5; iVar5 != 0; iVar5 = iVar5 + -1) {
  *pcVar2 = *pcVar4;
  pcVar2 = pcVar2 + 1;
  pcVar4 = pcVar4 + 1;
 }
 pcVar4 = "RESETEXIT ERROR";
 pcVar2 = acStack_40;
 for (iVar5 = 5; iVar5 != 0; iVar5 = iVar5 + -1) {
  *pcVar2 = *pcVar4;
  pcVar2 = pcVar2 + 1;
  pcVar4 = pcVar4 + 1;
 }
 pcVar4 = "EXIT ERROR";
 pcVar2 = acStack_38;
 for (iVar5 = 5; iVar5 != 0; iVar5 = iVar5 + -1) {
  *pcVar2 = *pcVar4;
  pcVar2 = pcVar2 + 1;
  pcVar4 = pcVar4 + 1;
 }
 pcVar4 = "ERROR";
 pcVar2 = acStack_30;
 for (iVar5 = 5; iVar5 != 0; iVar5 = iVar5 + -1) {
  *pcVar2 = *pcVar4;
  pcVar2 = pcVar2 + 1;
  pcVar4 = pcVar4 + 1;
 }
 sub_FFFFC83B(0);
 sub_FFF42F41();
 sub_FFFFC82E(0xfe);
 local_1c = 0;
 local_20 = 0;
 sub_FFFFC82E(0);
 local_18 = local_48;
 sub_FFFFC82E((undefined1)local_1c);
 sub_FFFFC82E(1);
 sub_FFFFC82E(0xfd);
 local_14 = acStack_40;
 local_10 = acStack_38;
 local_c = acStack_30;
 local_8 = local_48 + 4;
 do {
  sub_FFF42F64();
  bVar3 = sub_FFFFC226(local_28);
  if (!bVar3) {
   sub_FFFFC82E(local_28[0]);
  }
  bVar3 = sub_FFF05F31(local_28);
  if (!bVar3) {
   sub_FFFFC280(local_28[0]);
   uVar6 = 0;
   local_4 = 0;
   pcVar2 = local_48;
   while( true ) {
    pcVar4 = local_18;
    pcVar2 = pcVar2 + 1;
    uVar6 = uVar6 & 0xff;
    if (3 < uVar6) break;
    local_48[uVar6] = *pcVar2;
    uVar6 = uVar6 + 1;
    local_4 = (char)uVar6;
   }
   *local_8 = local_28[0];
   iVar5 = sub_FFF7B5FB(pcVar4,local_14,5);
   if (iVar5 == 0) {
    boot_delay_ms(2000);
    WDT_TCSR_WINA = 0xa5ff;
    WDT_TCSR_WINA = 0x5afe;
    WDT_RSTCSR_WINA = 0x5a5f;
    do {
          /* WARNING: Do nothing block with infinite loop */
    } while( true );
   }
   iVar5 = sub_FFF7B5FB(local_18,local_10,5);
   if (iVar5 == 0) {
    return local_24;
   }
   iVar5 = sub_FFF7B5FB(local_18,local_c,5);
   if (iVar5 == 0) {
    return 1;
   }
  }
  bVar1 = DAT_0008c043;
  if ((bVar1 & 0x10) == 0) {
   WDT_TCSR_WINA = 0xa5ff;
   WDT_TCSR_WINA = 0x5afe;
   WDT_RSTCSR_WINA = 0x5a5f;
   do {
          /* WARNING: Do nothing block with infinite loop */
   } while( true );
  }
 } while( true );
}

/* @@ 0xFFF061EB sub_FFF061EB | 86B | ghidra | callers(1): sub_FFF0661A | strings: ICOM3393D; ICOM3393I */
undefined4 sub_FFF061EB(char *param_1)
{
 bool bVar1;
 int iVar2;
 char *pcVar3;
 undefined4 uVar4;
 char local_c [4];
 bVar1 = sub_FFFFC226(local_c);
 uVar4 = 0;
 if (!bVar1) {
  iVar2 = 8;
  pcVar3 = param_1;
  do {
   *pcVar3 = pcVar3[1];
   iVar2 = iVar2 + -1;
   pcVar3 = pcVar3 + 1;
  } while (iVar2 != 0);
  param_1[8] = local_c[0];
  iVar2 = sub_FFFFC163(param_1,"ICOM3393D",9);
  if (iVar2 == 0) {
   uVar4 = 1;
  }
  else {
   iVar2 = sub_FFFFC163(param_1,"ICOM3393I",9);
   if (iVar2 != 0) {
    return 0;
   }
   uVar4 = 2;
  }
  sub_FFFFC280(0x55);
 }
 return uVar4;
}

/* @@ 0xFFF06241 sub_FFF06241 | 117B | ghidra | callers(1): sub_FFF0661A */
undefined4 sub_FFF06241(byte *param_1,undefined1 *param_2)
{
 char cVar1;
 byte bVar2;
 byte bVar3;
 undefined4 uVar4;
 byte bVar5;
 byte local_1c [4];
 byte local_18;
 bVar3 = 0;
 bVar2 = 0;
 uVar4 = 1;
 do {
  cVar1 = sub_FFFFC1AF(local_1c);
  if (cVar1 != '\0') {
   return uVar4;
  }
  if (bVar2 == 0) {
   if (local_1c[0] == 0) {
    bVar5 = 0;
    goto LAB_fff06290;
   }
  }
  else {
   if (bVar2 == 1) {
    *param_1 = local_1c[0];
    bVar5 = ~local_1c[0];
LAB_fff06290:
    sub_FFFFC280(bVar5);
   }
   else {
    if (bVar2 == 2) {
     local_18 = local_1c[0];
     bVar5 = 0xaa;
     *param_1 = *param_1 ^ local_1c[0];
     *param_2 = 0x5d;
     goto LAB_fff06290;
    }
    if ((bVar2 != 3) || (bVar3 = bVar3 + 1, bVar3 < 8)) goto LAB_fff062ad;
    sub_FFFFC280(0xaa);
    uVar4 = 0;
   }
   bVar2 = bVar2 + 1;
  }
LAB_fff062ad:
  if (3 < bVar2) {
   return uVar4;
  }
 } while( true );
}

/* @@ 0xFFF062B6 sub_FFF062B6 | 234B | ghidra | callers(1): sub_FFF063A0 */
bool sub_FFF062B6(char *param_1,short param_2,short *param_3,short *param_4,char *param_5)
{
 char cVar1;
 int iVar2;
 byte *pbVar3;
 bool bVar4;
 cVar1 = *param_1;
 bVar4 = false;
 if (cVar1 == '\0') {
  if (param_2 == 0x105) {
   for (pbVar3 = (byte *)(param_1 + 4); pbVar3 < param_1 + 0x104; pbVar3 = pbVar3 + 1) {
    *param_3 = *param_3 + (ushort)*pbVar3;
   }
   if (*param_5 != '\0') {
    bVar4 = *param_3 != *param_4;
    if (bVar4) {
     sub_FFFFC280(0xfa);
    }
    else {
     sub_FFFFC280(0xfb);
    }
    builtin_strncpy(param_1 + 0x100,"ICOM",4);
   }
   if (!bVar4) {
    iVar2 = sub_FFF45F85((int)param_1);
    if (iVar2 == 0) {
     sub_FFFFC280(0xfb);
     bVar4 = false;
    }
    else {
     sub_FFFFC280(0xfa);
     bVar4 = true;
    }
   }
  }
 }
 else if (cVar1 == '\x01') {
  if (param_2 == 4) {
   *param_4 = *(short *)(param_1 + 1);
   *param_5 = '\x01';
   sub_FFFFC280(0xfb);
  }
 }
 else if ((cVar1 == '\x0f') && (param_2 == 3)) {
  if (param_1[1] != '\0') {
   DAT_0008c289 = 0;
  }
  boot_delay_ms(2000);
  WDT_TCSR_WINA = 0xa5ff;
  WDT_TCSR_WINA = 0x5afe;
  WDT_RSTCSR_WINA = 0x5a5f;
  do {
          /* WARNING: Do nothing block with infinite loop */
  } while( true );
 }
 return bVar4;
}

/* @@ 0xFFF063A0 sub_FFF063A0 | 171B | ghidra | callers(1): sub_FFF0661A */
void sub_FFF063A0(byte *param_1,char *param_2)
{
 bool bVar1;
 uint uVar2;
 int iVar3;
 bool bVar4;
 uint uVar5;
 short local_2c [2];
 short local_28 [2];
 char local_24 [4];
 byte local_20 [4];
 bVar1 = false;
 local_2c[0] = 0;
 local_28[0] = 0;
 local_24[0] = '\0';
 iVar3 = sub_FFF45F56();
 if (iVar3 != 0) {
  sub_FFFFC280(0xff);
  return;
 }
 sub_FFFFC280(0xaa);
 uVar2 = 0;
 do {
  do {
   while( true ) {
    while( true ) {
     do {
      uVar5 = uVar2;
      bVar4 = sub_FFFFC226(local_20);
      uVar2 = uVar5;
     } while (bVar4);
     local_20[0] = sub_FFFFC3B9(local_20[0],param_1,param_2);
     if (local_20[0] != 0xfe) break;
     bVar1 = false;
     uVar2 = 1;
    }
    if (local_20[0] == 0xfd) break;
    if (local_20[0] == 0xff) {
     bVar1 = true;
    }
    else {
     uVar5 = uVar5 & 0xffff;
     if (uVar5 < 0x105) {
      if (bVar1) {
       local_20[0] = local_20[0] | 0xf0;
      }
      (&DAT_0000d6c0)[uVar5] = local_20[0];
      bVar1 = false;
      uVar2 = uVar5 + 1;
     }
     else {
      uVar2 = 1;
     }
    }
   }
   uVar2 = uVar5 & 0xffff;
  } while ((uVar5 & 0xffff) < 2);
  bVar4 = sub_FFF062B6(&DAT_0000d6c1,(short)uVar5,local_2c,local_28,local_24);
  bVar1 = false;
  uVar2 = 1;
 } while (!bVar4);
 return;
}

/* @@ 0xFFF0644B sub_FFF0644B | 284B | ghidra | callers(1): sub_FFF06567 */
undefined4 sub_FFF0644B(char *param_1,short param_2,short *param_3,short *param_4,byte *param_5)
{
 char cVar1;
 int iVar2;
 byte bVar3;
 byte *pbVar4;
 undefined4 uVar5;
 cVar1 = *param_1;
 uVar5 = 0;
 if (cVar1 == '\0') {
  if (param_2 == 0x105) {
   for (pbVar4 = (byte *)(param_1 + 4); pbVar4 < param_1 + 0x104; pbVar4 = pbVar4 + 1) {
    *param_3 = *param_3 + (ushort)*pbVar4;
   }
   if (*param_5 == 0) {
    bVar3 = 0;
   }
   else {
    if (*param_3 != *param_4) {
     sub_FFFFC280(0xfa);
     return 3;
    }
    sub_FFFFC280(0xfb);
    bVar3 = *param_5;
   }
   iVar2 = sub_FFF1272E((int)param_1,bVar3);
   if (iVar2 == 0) {
    sub_FFFFC280(0xfb);
    uVar5 = 0;
   }
   else {
    sub_FFFFC280(0xfa);
    uVar5 = 2;
   }
  }
 }
 else if (cVar1 == '\x01') {
  if (param_2 == 4) {
   *param_4 = *(short *)(param_1 + 1);
   *param_5 = 1;
   sub_FFFFC280(0xfb);
  }
 }
 else if ((cVar1 == '\x0f') && (param_2 == 3)) {
  if (param_1[1] == '\0') {
   boot_delay_ms(2000);
   WDT_TCSR_WINA = 0xa5ff;
   WDT_TCSR_WINA = 0x5afe;
   WDT_RSTCSR_WINA = 0x5a5f;
   do {
          /* WARNING: Do nothing block with infinite loop */
   } while( true );
  }
  DAT_0000da2b = 0;
  do {
   bVar3 = DAT_0000da2b;
  } while (bVar3 < 0x19);
  bVar3 = DAT_0008c029;
  DAT_0008c029 = bVar3 & 0xfb;
  DAT_0000da2b = 0;
  do {
   bVar3 = DAT_0000da2b;
  } while (bVar3 < 0x41);
  bVar3 = DAT_0008c029;
  DAT_0008c029 = bVar3 | 4;
  sub_FFF024A2(1);
  sub_FFF1B5F8();
  sub_FFF1244D();
  sub_FFF1374C();
  sub_FFF137C6();
  uVar5 = 1;
 }
 return uVar5;
}

/* @@ 0xFFF06567 sub_FFF06567 | 179B | ghidra | callers(1): sub_FFF0661A */
int sub_FFF06567(byte *param_1,char *param_2)
{
 bool bVar1;
 uint uVar2;
 int iVar3;
 bool bVar4;
 uint uVar5;
 short local_30 [2];
 short local_2c [2];
 byte local_28 [4];
 byte local_24 [4];
 bVar1 = false;
 local_30[0] = 0;
 local_2c[0] = 0;
 local_28[0] = 0;
 iVar3 = sub_FFF126F2();
 if (iVar3 == 0) {
  sub_FFFFC280(0xaa);
  uVar2 = 0;
  do {
   do {
    while( true ) {
     while( true ) {
      do {
       uVar5 = uVar2;
       bVar4 = sub_FFFFC226(local_24);
       uVar2 = uVar5;
      } while (bVar4);
      local_24[0] = sub_FFFFC3B9(local_24[0],param_1,param_2);
      if (local_24[0] != 0xfe) break;
      bVar1 = false;
      uVar2 = 1;
     }
     if (local_24[0] == 0xfd) break;
     if (local_24[0] == 0xff) {
      bVar1 = true;
     }
     else {
      uVar5 = uVar5 & 0xffff;
      if (uVar5 < 0x105) {
       if (bVar1) {
        local_24[0] = local_24[0] | 0xf0;
       }
       (&DAT_0000d6c0)[uVar5] = local_24[0];
       bVar1 = false;
       uVar2 = uVar5 + 1;
      }
      else {
       uVar2 = 1;
      }
     }
    }
    uVar2 = uVar5 & 0xffff;
   } while ((uVar5 & 0xffff) < 2);
   iVar3 = sub_FFF0644B(&DAT_0000d6c1,(short)uVar5,local_30,local_2c,local_28);
   bVar1 = false;
   uVar2 = 1;
  } while (iVar3 == 0);
 }
 else {
  sub_FFFFC280(0xff);
  iVar3 = 2;
 }
 return iVar3;
}

/* @@ 0xFFF0661A sub_FFF0661A | 96B | ghidra | callers(1): sub_FFF067C5 */
int sub_FFF0661A(void)
{
 byte bVar1;
 char *pcVar2;
 int iVar3;
 int iVar4;
 char *pcVar5;
 int iVar6;
 char acStack_1c [12];
 char local_10 [4];
 byte local_c [4];
 pcVar2 = acStack_1c;
 pcVar5 = "";
 for (iVar6 = 9; iVar6 != 0; iVar6 = iVar6 + -1) {
  *pcVar2 = *pcVar5;
  pcVar2 = pcVar2 + 1;
  pcVar5 = pcVar5 + 1;
 }
 iVar6 = 0;
 local_c[0] = 0;
 local_10[0] = '\0';
 do {
  sub_FFF42F64();
  iVar3 = sub_FFF061EB(acStack_1c);
 } while (iVar3 == 0);
 iVar4 = sub_FFF06241(local_c,local_10);
 if (iVar4 == 0) {
  if (iVar3 == 1) {
   sub_FFF063A0(local_c,local_10);
  }
  else if (iVar3 == 2) {
   iVar6 = sub_FFF06567(local_c,local_10);
   bVar1 = DAT_0008c029;
   DAT_0008c029 = bVar1 & 0x7f;
  }
 }
 else {
  iVar6 = 2;
 }
 return iVar6;
}

/* @@ 0xFFF0667A sub_FFF0667A | 331B | ghidra | callers(1): sub_FFF067C5 | strings: 1.11-E00; X.XX-XXX; 0123456789ABCDEF */
void sub_FFF0667A(void)
{
 undefined1 uVar1;
 char cVar3;
 byte *pbVar2;
 undefined1 *puVar4;
 int iVar5;
 char local_10;
 undefined1 local_f;
 undefined1 local_e;
 undefined1 local_d;
 undefined1 local_c;
 undefined1 local_b;
 undefined1 local_a;
 undefined1 local_9;
 iVar5 = 8;
 puVar4 = &str_fw_version;
 do {
  uVar1 = *puVar4;
  puVar4 = puVar4 + 1;
  sub_FFFFC280(uVar1);
  iVar5 = iVar5 + -1;
 } while (iVar5 != 0);
 cVar3 = sub_FFF3DC6A();
 if (cVar3 == '\0') {
  iVar5 = 8;
  puVar4 = &aXXxXxx_0;
  do {
   uVar1 = *puVar4;
   puVar4 = puVar4 + 1;
   sub_FFFFC280(uVar1);
   iVar5 = iVar5 + -1;
  } while (iVar5 != 0);
 }
 else {
  sub_FFFFC280(DAT_0000d94b);
  sub_FFFFC280(0x2e);
  sub_FFFFC280(DAT_0000d94c);
  sub_FFFFC280(DAT_0000d94d);
  sub_FFFFC280(0x2d);
  sub_FFFFC280(DAT_0000d94e);
  sub_FFFFC280(DAT_0000d94f);
  sub_FFFFC280(DAT_0000d950);
 }
 if (DAT_0000b5a8 == '\x03') {
  iVar5 = 8;
  puVar4 = &aXXxXxx_0;
  do {
   uVar1 = *puVar4;
   puVar4 = puVar4 + 1;
   sub_FFFFC280(uVar1);
   iVar5 = iVar5 + -1;
  } while (iVar5 != 0);
 }
 else {
  sub_FFFFC280(DAT_0000b1d2 + '0');
  sub_FFFFC280(0x2e);
  sub_FFFFC280(DAT_0000b1d3 + '0');
  sub_FFFFC280(DAT_0000b1d4 + '0');
  sub_FFFFC280(0x2d);
  sub_FFFFC280(DAT_0000b1d5 + '0');
  sub_FFFFC280(DAT_0000b1d6 + '0');
  sub_FFFFC280(DAT_0000b1d7 + '0');
 }
 sub_FFFFC280(DAT_00000470._1_1_);
 sub_FFFFC280(DAT_00000470._2_1_);
 sub_FFFFC280((undefined1)DAT_00000470);
 sub_FFFFC280("0123456789ABCDEF"[DAT_00000470._0_1_ & 0xf]);
 pbVar2 = sub_FFF45411();
 sub_FFF1ACD2(&local_10,pbVar2,4);
 sub_FFFFC280(local_10);
 sub_FFFFC280(local_f);
 sub_FFFFC280(local_e);
 sub_FFFFC280(local_d);
 sub_FFFFC280(local_c);
 sub_FFFFC280(local_b);
 sub_FFFFC280(local_a);
 sub_FFFFC280(local_9);
 return;
}

/* @@ 0xFFF067C5 sub_FFF067C5 | 454B | ghidra | callers(1): sub_FFF1B9B1 */
undefined1 sub_FFF067C5(void)
{
 uint uVar1;
 byte bVar2;
 bool bVar4;
 char cVar5;
 int iVar3;
 uint in_PSW;
 char local_20 [4];
 char local_1c;
 undefined1 local_18;
 short local_14;
 byte local_10;
 undefined1 local_c;
 undefined1 local_8;
 local_20[0] = '\0';
 local_1c = '\0';
 local_18 = 0;
 local_14 = 0;
 local_10 = 0;
 sub_FFF05D96();
 sub_FFF24496();
 sub_FFF42F41();
 uVar1 = SYSTEM_MSTPCRB;
 SYSTEM_MSTPCRB = uVar1 & 0xdfffffff;
 DAT_00088252 = 0;
 bVar2 = DAT_0008c061;
 DAT_0008c061 = bVar2 | 4;
 DAT_00088252 = 0;
 local_c = DAT_00088255;
 local_8 = (in_PSW & 0x10000) != 0;
 bVar2 = DAT_00088254;
 if ((bVar2 & 0x38) != 0) {
  bVar2 = DAT_00088254;
  DAT_00088254 = bVar2 & 199;
  do {
   bVar2 = DAT_00088254;
  } while ((bVar2 & 0x38) != 0);
 }
 SCI2_BASE = 0;
 DAT_00088256 = 0xf2;
 DAT_00088257 = 0x10;
 DAT_00088251 = 0x4f;
 boot_delay_ms(1);
 DAT_00088252 = 0x30;
 bVar2 = DAT_0008721b;
 DAT_0008721b = bVar2 & 0x7f;
 bVar2 = DAT_0008721b;
 DAT_0008721b = bVar2 & 0xbf;
 bVar2 = DAT_0008721c;
 DAT_0008721c = bVar2 & 0xfe;
 bVar2 = DAT_0008721c;
 DAT_0008721c = bVar2 & 0xfd;
 do {
  sub_FFF244AA('\0');
  if (DAT_0000d5b9 != '\0') {
   return 2;
  }
  sub_FFF42F64();
  if (local_1c == '\0') {
   bVar4 = sub_FFFFC226(local_20);
   if (!bVar4) {
    if (local_20[0] == '\x05') {
     sub_FFF0667A();
    }
    else if (local_20[0] == '\0') {
     sub_FFFFC280(0xaa);
     sub_FFFFC7EC();
LAB_fff06923:
     local_1c = '\x01';
    }
    else if (local_20[0] == '\x01') {
     sub_FFFFC280(0xaa);
     cVar5 = sub_FFF05F65();
     if (cVar5 != '\0') goto LAB_fff06923;
LAB_fff0691b:
     local_18 = 1;
     local_20[0] = '\x06';
    }
    else {
     if (local_20[0] != '\x02') {
      if (local_20[0] == '\x04') {
       sub_FFFFC280(0xaa);
       sub_FFF0661A();
      }
      else {
       if (local_20[0] != '\x03') {
        if (local_20[0] == '\x06') {
         sub_FFFFC280(0xaa);
         boot_delay_ms(2000);
         WDT_TCSR_WINA = 0xa5ff;
         WDT_TCSR_WINA = 0x5afe;
         WDT_RSTCSR_WINA = 0x5a5f;
         do {
          /* WARNING: Do nothing block with infinite loop */
         } while( true );
        }
        goto LAB_fff06959;
       }
       sub_FFFFC280(0xaa);
       iVar3 = sub_FFF0661A();
       if (iVar3 == 1) goto LAB_fff0691b;
      }
      goto LAB_fff06923;
     }
     sub_FFFFC280(0xaa);
     cVar5 = sub_FFF06096();
     if (cVar5 == '\0') {
      local_18 = 1;
      local_20[0] = '\x06';
     }
     else {
      local_1c = '\x01';
     }
    }
   }
LAB_fff06959:
   sub_FFFFC14C(100);
   local_14 = local_14 + 1;
   if (local_14 == 0x2904) {
    local_14 = 0;
    local_10 = ~local_10 & 0x80;
    sub_FFFFC83B(local_10);
   }
  }
  if (local_20[0] == '\x06') {
   return local_18;
  }
 } while( true );
}

/* @@ 0xFFF0698B sub_FFF0698B | 184B | ghidra | callers(1): sub_FFF1C774 */
void sub_FFF0698B(void)
{
 byte bVar1;
 byte *pbVar2;
 char cVar4;
 byte *pbVar3;
 undefined1 *puVar5;
 int iVar6;
 uint uVar7;
 undefined1 *puVar8;
 uint uVar9;
 int iVar10;
 byte abStack_44 [10];
 undefined *local_3a;
 iVar10 = 0;
 uVar7 = 0x20;
 puVar8 = &DAT_fff976d0;
 do {
  pbVar2 = abStack_44;
  puVar5 = puVar8;
  for (iVar6 = 0x24; iVar6 != 0; iVar6 = iVar6 + -1) {
   *pbVar2 = *puVar5;
   pbVar2 = pbVar2 + 1;
   puVar5 = puVar5 + 1;
  }
  iVar6 = iVar10 / 3;
  iVar10 = iVar10 + 1;
  local_3a = sub_FFF29C03((uint)(byte)(&DAT_fff98084)[iVar6]);
  sub_FFF1754D(uVar7,abStack_44,0x24);
  puVar8 = puVar8 + 0x24;
  uVar7 = uVar7 + 0x24;
 } while (iVar10 < 0x27);
 uVar7 = 0;
 pbVar2 = &DAT_fff7d378;
 do {
  cVar4 = sub_FFF29B50(uVar7);
  if (cVar4 != '\0') {
   puVar8 = (undefined1 *)(*(int *)(pbVar2 + 4) + (uint)(byte)(cVar4 - 1) * 0x6c);
   uVar9 = (uint)*pbVar2 * 0x6c + 0x20;
   bVar1 = (&DAT_fff98084)[*pbVar2];
   iVar10 = 3;
   do {
    pbVar3 = abStack_44;
    puVar5 = puVar8;
    for (iVar6 = 0x24; iVar6 != 0; iVar6 = iVar6 + -1) {
     *pbVar3 = *puVar5;
     pbVar3 = pbVar3 + 1;
     puVar5 = puVar5 + 1;
    }
    local_3a = sub_FFF29C03((uint)bVar1);
    sub_FFF1754D(uVar9,abStack_44,0x24);
    puVar8 = puVar8 + 0x24;
    uVar9 = uVar9 + 0x24;
    iVar10 = iVar10 + -1;
   } while (iVar10 != 0);
  }
  uVar7 = uVar7 + 1;
  pbVar2 = pbVar2 + 8;
 } while ((int)uVar7 < 6);
 puVar8 = &DAT_0000bc07;
 for (iVar10 = 0xd; iVar10 != 0; iVar10 = iVar10 + -1) {
  *puVar8 = 0;
  puVar8 = puVar8 + 1;
 }
 return;
}

/* @@ 0xFFF06A43 sub_FFF06A43 | 69B | ghidra | callers(1): sub_FFF06A88 */
undefined1 * sub_FFF06A43(uint param_1,byte param_2)
{
 char cVar1;
 undefined1 *puVar2;
 byte *pbVar3;
 uint uVar4;
 puVar2 = &DAT_fff976d0 + ((uint)param_2 + (param_1 & 0xff) * 3) * 0x24;
 uVar4 = 0;
 pbVar3 = &DAT_fff7d378;
 do {
  if (((param_1 & 0xff) == (uint)*pbVar3) && (cVar1 = sub_FFF29B50(uVar4), cVar1 != '\0')) {
   puVar2 = (undefined1 *)(*(int *)(pbVar3 + 4) + (uint)(byte)(cVar1 - 1) * 0x6c);
  }
  uVar4 = uVar4 + 1;
  pbVar3 = pbVar3 + 8;
 } while ((int)uVar4 < 6);
 return puVar2;
}

/* @@ 0xFFF06A88 sub_FFF06A88 | 42B | ghidra | callers(1): sub_FFF0D4AC */
void sub_FFF06A88(undefined1 *param_1,uint param_2,byte param_3)
{
 undefined1 *puVar1;
 undefined1 *puVar2;
 undefined *puVar3;
 int iVar4;
 puVar1 = sub_FFF06A43(param_2 & 0xff,param_3);
 puVar2 = param_1;
 for (iVar4 = 0x24; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar2 = *puVar1;
  puVar2 = puVar2 + 1;
  puVar1 = puVar1 + 1;
 }
 puVar3 = sub_FFF29C03((uint)(byte)(&DAT_fff98084)[param_2 & 0xff]);
 *(undefined **)(param_1 + 10) = puVar3;
 return;
}

/* @@ 0xFFF06AB2 sub_FFF06AB2 | 146B | ghidra | callers(1): sub_FFF222FA */
bool sub_FFF06AB2(uint param_1)
{
 uint uVar1;
 byte *pbVar2;
 char cVar4;
 uint uVar3;
 bool bVar5;
 undefined4 *puVar6;
 int iVar7;
 uint uVar8;
 int iVar9;
 byte abStack_34 [36];
 uVar1 = param_1 & 0xff;
 uVar8 = 0xff;
 iVar9 = 0;
 if ((DAT_0000d3be & 0x80) == 0) {
  uVar8 = sub_FFF06B44(DAT_0000d5c1);
  cVar4 = sub_FFF06B54(uVar8);
  iVar9 = (int)cVar4;
  pbVar2 = abStack_34;
  puVar6 = &DAT_0000d5c1;
  for (iVar7 = 0x24; iVar7 != 0; iVar7 = iVar7 + -1) {
   *pbVar2 = *(undefined1 *)puVar6;
   pbVar2 = pbVar2 + 1;
   puVar6 = (undefined4 *)((int)puVar6 + 1);
  }
 }
 cVar4 = sub_FFF06B54(uVar1);
 uVar3 = (uint)cVar4;
 if (uVar8 == uVar1) {
  uVar3 = uVar3 + 1 & 0xff;
  if (2 < uVar3) {
   uVar3 = 0;
  }
  (&DAT_0000bc07)[uVar1] = (char)uVar3;
 }
 bVar5 = sub_FFF175AE(uVar1 * 0x6c + uVar3 * 0x24 + 0x20,(undefined1 *)&DAT_0000d5c1,0x24);
 if (uVar8 != 0xff) {
  bVar5 = sub_FFF1754D(uVar8 * 0x6c + iVar9 * 0x24 + 0x20,abStack_34,0x24);
 }
 return bVar5;
}

/* @@ 0xFFF06B44 sub_FFF06B44 | 16B | ghidra | callers(3): sub_FFF06AB2, sub_FFF08AAF, sub_FFF0D4AC */
uint sub_FFF06B44(uint param_1)
{
 char cVar2;
 uint uVar1;
 cVar2 = sub_FFF0E4F2(param_1,(uint *)&DAT_fff85080);
 uVar1 = (uint)cVar2;
 if ((uVar1 & 0x80) != 0) {
  uVar1 = 0xc;
 }
 return uVar1;
}

/* @@ 0xFFF06B54 sub_FFF06B54 | 58B | ghidra | callers(2): sub_FFF06AB2, sub_FFF06BB6 */
char sub_FFF06B54(uint param_1)
{
 byte bVar1;
 char cVar2;
 cVar2 = sub_FFF0C17D();
 if (cVar2 == '\0') {
  bVar1 = (&DAT_0000bc07)[param_1 & 0xff];
 }
 else {
  sub_FFF175AE(0x1c625,&DAT_000089c3,0xd);
  bVar1 = (&DAT_000089c3)[param_1 & 0xff];
 }
 return (2 < bVar1) * '\x02' + (2 >= bVar1) * bVar1;
}

/* @@ 0xFFF06B8E sub_FFF06B8E | 40B | ghidra | callers(3): sub_FFF075B0, sub_FFF0D4AC, sub_FFF222C8 */
undefined4 sub_FFF06B8E(char param_1)
{
 char cVar1;
 if (param_1 == '\t') {
  if ((DAT_0000af1a & 0x80) != 0) {
   return 0;
  }
 }
 else {
  if (param_1 != '\f') {
   return 0;
  }
  cVar1 = sub_FFF29B28();
  if (cVar1 == '\0') {
   return 0;
  }
 }
 return 1;
}

/* @@ 0xFFF06BB6 sub_FFF06BB6 | 43B | ghidra | callers(3): sub_FFF08AAF, sub_FFF0B1DC, sub_FFF0D4AC */
int sub_FFF06BB6(uint param_1,char param_2)
{
 char cVar1;
 byte bVar2;
 cVar1 = sub_FFF06B54(param_1 & 0xff);
 bVar2 = cVar1 + param_2;
 if (2 < bVar2) {
  bVar2 = bVar2 - 3;
 }
 return (param_1 & 0xff) * 0x6c + (uint)bVar2 * 0x24 + 0x20;
}

/* @@ 0xFFF06BE1 sub_FFF06BE1 | 102B | ghidra | callers(2): sub_FFF0C2E0, sub_FFF3CB54 */
void sub_FFF06BE1(char param_1)
{
 byte bVar1;
 sub_FFF06C47(param_1);
 bVar1 = DAT_0008721b;
 DAT_0008721b = bVar1 | 0x80;
 bVar1 = DAT_0008721b;
 DAT_0008721b = bVar1 | 0x40;
 bVar1 = DAT_00087208;
 DAT_00087208 = bVar1 & 0xfb;
 bVar1 = DAT_0008c302;
 DAT_0008c302 = bVar1 & 0xfe;
 bVar1 = DAT_00087322;
 DAT_00087322 = bVar1 & 0xf8 | 3;
 bVar1 = DAT_0008c322;
 DAT_0008c322 = bVar1 & 0xf3;
 bVar1 = DAT_0008c061;
 DAT_0008c061 = bVar1 | 4;
 do {
  bVar1 = DAT_0008c061;
 } while ((bVar1 & 4) == 0);
 bVar1 = DAT_00087042;
 DAT_00087042 = bVar1 & 0xfe;
 bVar1 = DAT_0008c302;
 DAT_0008c302 = bVar1 | 1;
 bVar1 = DAT_00087208;
 DAT_00087208 = bVar1 & 0xfb;
 return;
}

/* @@ 0xFFF06C47 sub_FFF06C47 | 92B | ghidra | callers(2): sub_FFF06BE1, sub_FFF1CF3E */
void sub_FFF06C47(char param_1)
{
 DAT_00008a3d = 0;
 DAT_00008a3e = 0;
 DAT_00008a3f = 0;
 DAT_00008a40 = 0;
 DAT_00008abf = DAT_00008abf & 0x7f;
 if (param_1 == '\x05') {
  DAT_00008a3b = 0;
  param_1 = '\x03';
 }
 else {
  if (param_1 == '\x06') {
   param_1 = '\x05';
  }
  DAT_00008a3b = 0x80;
 }
 DAT_00008a38 = param_1;
 sub_FFF06DD6();
 return;
}

/* @@ 0xFFF06CA3 sub_FFF06CA3 | 307B | ghidra | callers(1): sub_FFF1B612 */
undefined4 sub_FFF06CA3(void)
{
 byte bVar1;
 undefined4 uVar2;
 DAT_00008a3d = 0;
 DAT_00008a3e = 0;
 DAT_00008a3f = 0;
 DAT_00008a40 = 0;
 DAT_00008a3c = 0;
 DAT_00008a43 = 0;
 DAT_0000d618 = DAT_0000d618 & 0xbf | 0x83;
 DAT_00008a39 = 0;
 DAT_00008a3a = 0;
 if (DAT_00008a38 == 5) {
  DAT_00008a3b = 0;
  DAT_00008a38 = 3;
 }
 else {
  DAT_00008a3b = 0x80;
 }
 bVar1 = DAT_00087382;
 DAT_00087382 = bVar1 & 0xf8 | 3;
 bVar1 = DAT_00087382;
 DAT_00087382 = bVar1 & 0xf8 | 3;
 bVar1 = DAT_00087382;
 DAT_00087382 = bVar1 & 0xf8 | 3;
 bVar1 = DAT_00087382;
 DAT_00087382 = bVar1 & 0xf8 | 3;
 bVar1 = DAT_00087350;
 DAT_00087350 = bVar1 & 0xf8 | 3;
 bVar1 = DAT_00087322;
 DAT_00087322 = bVar1 & 0xf8 | 3;
 DAT_00088252 = 0;
 uVar2 = sub_FFF05B8D(2,(uint)DAT_00008a38,'\x01');
 DAT_00088256 = 0xf2;
 DAT_00088257 = 0x10;
 bVar1 = DAT_0008c061;
 DAT_0008c061 = bVar1 | 4;
 DAT_00088130 = 10;
 DAT_00088131 = 0;
 DAT_00088132 = 0;
 DAT_00088134 = 0x41;
 bVar1 = DAT_00088100;
 DAT_00088100 = bVar1 | 4;
 bVar1 = DAT_0008c109;
 DAT_0008c109 = bVar1 | 4;
 bVar1 = DAT_0008c322;
 DAT_0008c322 = bVar1 & 0xf3;
 bVar1 = DAT_0008c061;
 DAT_0008c061 = bVar1 | 4;
 return uVar2;
}

/* @@ 0xFFF06DD6 sub_FFF06DD6 | 89B | ghidra | callers(3): isr_vec_117, sub_FFF06C47, sub_FFF070F8 */
void sub_FFF06DD6(void)
{
 byte bVar1;
 DAT_00088252 = 0;
 sub_FFF05B8D(2,(uint)DAT_00008a38,'\x01');
 DAT_00088252 = 0x30;
 bVar1 = DAT_00088254;
 if ((bVar1 & 0x38) != 0) {
  bVar1 = DAT_00088254;
  DAT_00088254 = bVar1 & 199;
  do {
   bVar1 = DAT_00088254;
  } while ((bVar1 & 0x38) != 0);
 }
 bVar1 = DAT_00088252;
 DAT_00088252 = bVar1 | 0x40;
 return;
}

/* @@ 0xFFF06E2F sub_FFF06E2F | 42B | ghidra | callers(1): sub_FFF1CF3E */
void sub_FFF06E2F(void)
{
 byte bVar1;
 DAT_00088252 = 0;
 bVar1 = DAT_0008721b;
 DAT_0008721b = bVar1 & 0x7f;
 bVar1 = DAT_0008721b;
 DAT_0008721b = bVar1 & 0xbf;
 bVar1 = DAT_0008721c;
 DAT_0008721c = bVar1 & 0xfe;
 bVar1 = DAT_00087208;
 DAT_00087208 = bVar1 & 0xfb;
 bVar1 = DAT_0008720e;
 DAT_0008720e = bVar1 & 0xdf;
 return;
}

/* @@ 0xFFF06E59 sub_FFF06E59 | 101B | ghidra | callers(1): sub_FFF1B612 */
bool sub_FFF06E59(void)
{
 bool bVar1;
 sub_FFF175AE(0x1cd69,&DAT_00008a38,1);
 sub_FFF175AE(0x1cd69,&DAT_0000c31c,1);
 sub_FFF175AE(0x1cd6a,&DAT_0000c31d,1);
 sub_FFF175AE(0x1cd6b,&DAT_0000c31e,1);
 bVar1 = sub_FFF175AE(0x1ce7f,&DAT_0000c432,1);
 return bVar1;
}

/* @@ 0xFFF06EBE sub_FFF06EBE | 12B | ghidra | callers(2): sub_FFF36C36, sub_FFF36D10 */
void sub_FFF06EBE(uint param_1)
{
 if ((param_1 & 1) == 0) {
  DAT_00008abf = DAT_00008abf & 0x7f;
 }
 else {
  DAT_00008abf = DAT_00008abf | 0x80;
 }
 return;
}

/* @@ 0xFFF06ECA sub_FFF06ECA | 35B | ghidra | callers(6): sub_FFF0589D, sub_FFF3E674, sub_FFF3EBF0, sub_FFF3EEC4, sub_FFF3EEE5 */
void sub_FFF06ECA(void)
{
 bool bVar1;
 bVar1 = sub_FFF3E945();
 if (bVar1) {
  sub_FFF06EED();
 }
 if ((bool)DAT_0000d5ae == ((DAT_0000d3be & 0x40) != 0)) {
  sub_FFF06EFF();
  return;
 }
 return;
}

/* @@ 0xFFF06EED sub_FFF06EED | 18B | ghidra | callers(9): sub_FFF06ECA, sub_FFF368D7, sub_FFF36D10, sub_FFF3A1B3, sub_FFF3E8D8 */
undefined4 sub_FFF06EED(void)
{
 undefined4 in_R1;
 if ((DAT_00008abf & 0x80) == 0) {
  DAT_00008a3d = DAT_00008a3d | 0x40;
 }
 return in_R1;
}

/* @@ 0xFFF06EFF sub_FFF06EFF | 18B | ghidra | callers(10): sub_FFF06ECA, sub_FFF08244, sub_FFF219FD, sub_FFF21BD0, sub_FFF3A1B3 */
undefined4 sub_FFF06EFF(void)
{
 undefined4 in_R1;
 if ((DAT_00008abf & 0x80) == 0) {
  DAT_00008a3d = DAT_00008a3d | 0x10;
 }
 return in_R1;
}

/* @@ 0xFFF06F11 sub_FFF06F11 | 10B | ghidra | callers(5): sub_FFF3EBF0, sub_FFF3EDF6, sub_FFF3EED3, sub_FFF3EEE5, sub_FFF3EFC1 */
void sub_FFF06F11(void)
{
 bool bVar1;
 bVar1 = sub_FFF3E945();
 if (bVar1) {
  sub_FFF06F1B();
  return;
 }
 return;
}

/* @@ 0xFFF06F1B sub_FFF06F1B | 18B | ghidra | callers(8): sub_FFF06F11, sub_FFF368D7, sub_FFF36D10, sub_FFF3A1B3, sub_FFF3E8D8 */
void sub_FFF06F1B(void)
{
 if ((DAT_00008abf & 0x80) == 0) {
  DAT_00008a3d = DAT_00008a3d | 0x80;
 }
 return;
}

/* @@ 0xFFF06F2D sub_FFF06F2D | 22B | ghidra | callers(1): sub_FFF4184B */
void sub_FFF06F2D(void)
{
 if (DAT_0000c432 != '\0') {
  DAT_00008a3d = DAT_00008a3d | 0x20;
 }
 return;
}

/* @@ 0xFFF06F43 sub_FFF06F43 | 18B | ghidra | callers(1): sub_FFF44368 */
void sub_FFF06F43(void)
{
 if ((DAT_00008a3c & 0x80) != 0) {
  DAT_00008a3e = DAT_00008a3e | 0x80;
 }
 return;
}

/* @@ 0xFFF06F55 sub_FFF06F55 | 18B | ghidra | callers(1): sub_FFF4655C */
void sub_FFF06F55(void)
{
 if ((DAT_00008a3c & 0x40) != 0) {
  DAT_00008a3e = DAT_00008a3e | 0x40;
 }
 return;
}

/* @@ 0xFFF06F67 sub_FFF06F67 | 32B | ghidra | callers(1): sub_FFF28C7C */
void sub_FFF06F67(void)
{
 byte bVar1;
 if (((DAT_00008a3c & 0x20) != 0) && (bVar1 = sub_FFF4E3C5(), bVar1 != DAT_0000d617)) {
  DAT_00008a3e = DAT_00008a3e | 0x20;
 }
 return;
}

/* @@ 0xFFF06F87 sub_FFF06F87 | 272B | ghidra | callers(4): sub_FFF1CD23, sub_FFF1CF3E, sub_FFF28C7C, sub_FFF28ED0 */
void sub_FFF06F87(void)
{
 byte bVar1;
 byte bVar2;
 bVar1 = DAT_0008721b;
 DAT_0008721b = bVar1 & 0x7f;
 bVar1 = DAT_0008721b;
 DAT_0008721b = bVar1 & 0xbf;
 if ((DAT_00008a3b & 0x40) == 0) {
  if ((DAT_00008a3b & 0x20) == 0) {
   if ((DAT_00008a3f != '\0') && (0x31 < DAT_0000da61)) {
    DAT_00008a3f = '\0';
   }
   if (DAT_00008a3f == '\0') {
    if (((((DAT_00008a3e & 0xe0) != 0) || ((DAT_00008a3d & 0x20) != 0)) &&
      ((DAT_00008a3b & 0x10) == 0)) && ((DAT_00008a3b & 8) == 0)) {
     DAT_00008a3b = DAT_00008a3b | 4;
     if (DAT_00008a38 == '\0') {
      DAT_00008a41 = 0x14;
     }
     else {
      DAT_00008a41 = 5;
     }
    }
    bVar1 = DAT_00087042;
    if (((DAT_00008abe & 0x80) == 0 && (bVar1 & 1) == 0) &&
     (((DAT_00008a3b & 1) != 0 || ((DAT_00008a3b & 2) != 0)))) {
     if (((DAT_00008a3b & 1) == 0) &&
      ((DAT_00008a41 <= (byte)DAT_0000da1a &&
       (bVar1 = DAT_00008a3b & 0xfd | 1, bVar2 = DAT_00008a3b & 0x80, DAT_00008a3b = bVar1,
       bVar2 == 0)))) {
      bVar1 = DAT_00087042;
      DAT_00087042 = bVar1 & 0xfe;
      bVar1 = DAT_00087208;
      DAT_00087208 = bVar1 | 4;
     }
     if ((DAT_00008a3b & 1) != 0) {
      sub_FFF070F8();
     }
    }
    else {
     sub_FFF07097();
    }
   }
  }
 }
 else {
  DAT_00008a3b = DAT_00008a3b & 0xbf;
  sub_FFF0BA9F();
 }
 bVar1 = DAT_0008721b;
 DAT_0008721b = bVar1 | 0x80;
 bVar1 = DAT_0008721b;
 DAT_0008721b = bVar1 | 0x40;
 return;
}

/* @@ 0xFFF07097 sub_FFF07097 | 97B | ghidra | callers(1): sub_FFF06F87 */
void sub_FFF07097(void)
{
 char cVar1;
 byte bVar2;
 undefined2 uVar3;
 byte bVar4;
 bVar4 = DAT_00008a3b;
 DAT_00008a3b = DAT_00008a3b & 0xfe | 2;
 DAT_0000da1a._1_1_ = 0;
 bVar2 = DAT_00087042;
 DAT_00087042 = bVar2 & 0xfe;
 DAT_00008abe = DAT_00008abe & 0x7f;
 if ((bVar4 & 4) == 0) {
  uVar3 = DAT_00088136;
  cVar1 = (char)((uint)(byte)uVar3 * 0xc >> 8);
  if (DAT_00008a38 == '\0') {
   DAT_00008a41 = cVar1 + '$';
  }
  else {
   DAT_00008a41 = cVar1 + '\t';
  }
 }
 else {
  DAT_00008a41 = '\x05';
  if (DAT_00008a38 == '\0') {
   DAT_00008a41 = '\x14';
  }
 }
 return;
}

/* @@ 0xFFF070F8 sub_FFF070F8 | 507B | ghidra | callers(1): sub_FFF06F87 */
void sub_FFF070F8(void)
{
 bool bVar1;
 bool bVar2;
 int iVar3;
 char cVar4;
 char local_28;
 bVar1 = false;
 local_28 = '\0';
 if ((DAT_00008a3d & 0x40) == 0) {
  DAT_00008a3c = DAT_00008a3c & 0xf7;
 }
 if ((DAT_00008a3b & 0x10) != 0) {
  DAT_00008a3b = DAT_00008a3b & 0xef;
  local_28 = -4;
  goto LAB_fff07299;
 }
 if ((DAT_00008a3b & 8) == 0) {
  if ((DAT_00008a3c & 0x80) == 0) {
   DAT_00008a3e = DAT_00008a3e & 0x7f;
  }
  else if ((DAT_00008a3e & 0x80) != 0) {
   DAT_00008a3e = DAT_00008a3e & 0x7f;
   sub_FFF0AC5C();
   bVar1 = true;
   DAT_00008a3c = DAT_00008a3c | 0x10;
   local_28 = '\x01';
  }
  if ((DAT_00008a3c & 0x40) == 0) {
   DAT_00008a3e = DAT_00008a3e & 0xbf;
  }
  else if ((!bVar1) && ((DAT_00008a3e & 0x40) != 0)) {
   DAT_00008a3e = DAT_00008a3e & 0xbf;
   sub_FFF0AC7A();
   bVar1 = true;
   DAT_00008a3c = DAT_00008a3c | 0x10;
   local_28 = '\x01';
  }
  if ((DAT_00008a3c & 0x20) == 0) {
   DAT_00008a3e = DAT_00008a3e & 0xdf;
  }
  else if ((!bVar1) && ((DAT_00008a3e & 0x20) != 0)) {
   DAT_00008a3e = DAT_00008a3e & 0xdf;
   sub_FFF0AC98();
   DAT_00008a3c = DAT_00008a3c | 0x10;
   goto LAB_fff07296;
  }
  if (bVar1) goto LAB_fff07299;
  bVar1 = true;
  bVar2 = true;
  if (DAT_0000c31e == '\0') {
   DAT_00008a3d = DAT_00008a3d & 0x3f;
   DAT_00008a3c = DAT_00008a3c & 0xf7;
  }
  if (DAT_0000c432 == '\0') {
   DAT_00008a3d = DAT_00008a3d & 0xcf;
  }
  iVar3 = sub_FFF36E17();
  if (((((iVar3 == 0) && ((DAT_0000c101 & 0x80) != 0)) && (DAT_0000d91d == '\0')) ||
    (((DAT_0000d3be & 0x80) != 0 || (cVar4 = sub_FFF05B29(), cVar4 != '\0')))) ||
   (iVar3 = sub_FFF36DF5(), iVar3 != 0)) {
   bVar1 = false;
   DAT_00008a3c = DAT_00008a3c & 0xf7;
  }
  if (((((DAT_0000c101 & 0x80) != 0) &&
    (iVar3 = sub_FFF3A8FA((DAT_0000d3be & 0x40) != 0), iVar3 != 0)) && (DAT_0000d91d == '\0'))
   || (((((DAT_0000d3be & 0x40) == 0 && (cVar4 = sub_FFF05B29(), cVar4 != '\0')) ||
      ((DAT_0000d3be & 0x80) != 0)) ||
     ((cVar4 = sub_FFF435AA(), cVar4 != '\0' || (iVar3 = sub_FFF36DD6(), iVar3 != 0)))))) {
   bVar2 = false;
  }
  if ((DAT_00008a3d & 0x20) == 0) {
   if (((DAT_00008a3d & 0x80) == 0) || (!bVar1)) {
    if ((((DAT_00008a3d & 0x10) == 0) || (!bVar2)) || ((DAT_00008a3c & 8) != 0)) {
     if (((DAT_00008a3d & 0x40) == 0) || (!bVar1)) goto LAB_fff07299;
     DAT_00008a3d = DAT_00008a3d & 0xbf;
     sub_FFF0ABEF();
     DAT_00008a3c = DAT_00008a3c & 0xf7 | 0x10;
    }
    else {
     DAT_00008a3d = DAT_00008a3d & 0xef;
     sub_FFF0AC49();
     DAT_00008a3c = DAT_00008a3c | 0x18;
    }
    goto LAB_fff07296;
   }
   DAT_00008a3d = DAT_00008a3d & 0x7f;
   sub_FFF3E934();
   sub_FFF3EA12();
   sub_FFF0AC11();
  }
  else {
   DAT_00008a3d = DAT_00008a3d & 0xdf;
   sub_FFF0AC37();
  }
  DAT_00008a3c = DAT_00008a3c | 0x10;
 }
 else {
  DAT_00008a3c = DAT_00008a3c & 0xef;
  DAT_00008a3b = DAT_00008a3b & 0xf7;
 }
LAB_fff07296:
 local_28 = '\x01';
LAB_fff07299:
 if (local_28 != '\0') {
  if (local_28 != -4) {
   local_28 = DAT_00008a44;
  }
  if (((DAT_00008a3b & 0x80) == 0) && (DAT_00008a38 != '\x03')) {
   DAT_00008a38 = '\x03';
   sub_FFF06DD6();
  }
  DAT_00088253 = local_28;
  DAT_00008abd = local_28;
  DAT_00008a3f = 1;
  DAT_00008a3b = DAT_00008a3b & 0xfe | 0x20;
 }
 return;
}

/* @@ 0xFFF072F3 sub_FFF072F3 | 24B | ghidra | callers(1): sub_FFF0855F */
uint sub_FFF072F3(uint param_1,uint param_2,uint param_3)
{
 uint uVar1;
 uVar1 = ((param_3 & 0xff) + 1) - (param_2 & 0xff);
 return ((param_1 & 0xff) * uVar1 + (uVar1 >> 1) >> 8) + (param_2 & 0xff) & 0xff;
}

/* @@ 0xFFF0730B sub_FFF0730B | 25B | ghidra | callers(3): sub_FFF0AEE4, sub_FFF0AEFC, sub_FFF0AF57 */
uint sub_FFF0730B(uint param_1,uint param_2,uint param_3)
{
 uint uVar1;
 uint uVar2;
 uVar1 = ((param_1 & 0xff) - (param_2 & 0xff)) * 0x100 + 0x80;
 uVar2 = ((param_3 & 0xff) + 1) - (param_2 & 0xff);
 if (uVar2 != 0) {
  uVar1 = uVar1 / uVar2;
 }
 return uVar1 & 0xff;
}

/* @@ 0xFFF07324 sub_FFF07324 | 56B | ghidra | callers(3): sub_FFF076D6, sub_FFF07847, sub_FFF0A0F0 */
uint sub_FFF07324(byte *param_1)
{
 int iVar1;
 uint uVar2;
 uint uVar3;
 iVar1 = sub_FFF1AAD3(param_1,5);
 uVar3 = 0;
 if ((iVar1 != 0) && (iVar1 = sub_FFF7B5FB((char *)param_1,&DAT_fff98223,5), iVar1 < 1)) {
  uVar3 = sub_FFF1A9AD(param_1);
  uVar2 = sub_FFF0E540(uVar3);
  if ((uVar2 & 0x80) != 0) {
   uVar3 = 0;
  }
 }
 return uVar3;
}

/* @@ 0xFFF0735C sub_FFF0735C | 18B | ghidra | callers(10): sub_FFF0736E, sub_FFF07CB4, sub_FFF07E0E, sub_FFF08499, sub_FFF084DF */
void sub_FFF0735C(undefined1 *param_1,undefined1 *param_2,char param_3)
{
 *param_1 = *param_2;
 param_1[1] = param_2[1];
 if (param_3 == '\x01') {
  param_1[1] = *param_1;
  *param_1 = 0;
 }
 return;
}

/* @@ 0xFFF0736E sub_FFF0736E | 32B | ghidra | callers(3): sub_FFF09CC7, sub_FFF09D0F, sub_FFF09D8E */
void sub_FFF0736E(undefined1 *param_1,undefined1 *param_2,byte param_3)
{
 param_1[2] = param_2[2];
 sub_FFF0735C(param_1,param_2,param_3);
 if (param_3 < 3) {
  param_1[2] = param_1[1];
  param_1[1] = *param_1;
  *param_1 = 0;
 }
 return;
}

/* @@ 0xFFF0738E sub_FFF0738E | 38B | ghidra | callers(4): sub_FFF07CB4, sub_FFF0894A, sub_FFF0A78D, sub_FFF0B146 */
uint sub_FFF0738E(ushort *param_1)
{
 int iVar1;
 uint uVar2;
 uint uVar3;
 iVar1 = sub_FFF1AAD3((byte *)param_1,2);
 uVar3 = 0;
 if (((iVar1 != 0) && (uVar2 = sub_FFF1A96B(param_1), 0 < (int)uVar2)) && ((int)uVar2 < 0x6e)) {
  uVar3 = uVar2;
 }
 return uVar3 & 0xff;
}

/* @@ 0xFFF073B4 sub_FFF073B4 | 37B | ghidra | callers(1): sub_FFF07E0E */
uint sub_FFF073B4(ushort *param_1)
{
 int iVar1;
 uint uVar2;
 uint uVar3;
 iVar1 = sub_FFF1AAD3((byte *)param_1,2);
 uVar3 = 0;
 if (((iVar1 != 0) && (uVar2 = sub_FFF1A96B(param_1), 0 < (int)uVar2)) && ((int)uVar2 < 6)) {
  uVar3 = uVar2;
 }
 return uVar3 & 0xff;
}

/* @@ 0xFFF073D9 sub_FFF073D9 | 17B | ghidra | callers(3): sub_FFF0894A, sub_FFF0A78D, sub_FFF0B146 */
byte sub_FFF073D9(byte *param_1)
{
 byte bVar1;
 byte bVar2;
 bVar1 = *param_1;
 bVar2 = 0;
 if ((bVar1 != 0) && (bVar2 = bVar1, 5 < bVar1)) {
  bVar2 = 0;
 }
 return bVar2;
}

/* @@ 0xFFF073EA sub_FFF073EA | 42B | ghidra | callers(7): sub_FFF08499, sub_FFF084DF, sub_FFF0855F, sub_FFF0860D, sub_FFF08D70 */
void sub_FFF073EA(ushort *param_1)
{
 int iVar1;
 ushort *in_R15;
 ushort local_c;
 local_c = CONCAT11(1,(undefined1)local_c);
 iVar1 = sub_FFF1AAD3((byte *)param_1,2);
 if ((iVar1 != 0) && (iVar1 = sub_FFF1A96B(param_1), iVar1 < 0x100)) {
  local_c = (ushort)(byte)iVar1;
 }
 *in_R15 = local_c;
 return;
}

/* @@ 0xFFF07414 sub_FFF07414 | 56B | ghidra | callers(1): sub_FFF09CC7 */
uint sub_FFF07414(byte *param_1)
{
 int iVar1;
 uint uVar2;
 undefined1 local_c;
 byte local_b;
 byte local_a;
 byte local_9;
 undefined4 local_8;
 iVar1 = sub_FFF1AAD3(param_1,3);
 local_8 = CONCAT13(1,local_8._1_3_);
 if (iVar1 != 0) {
  local_c = 0;
  local_b = *param_1;
  local_a = param_1[1];
  local_9 = param_1[2];
  uVar2 = sub_FFF1A995((ushort *)&local_c);
  if (uVar2 < 0x10000) {
   local_8 = CONCAT22(local_8._0_2_,(short)uVar2);
   local_8 = local_8 & 0xffffff;
  }
 }
 return local_8;
}

/* @@ 0xFFF0744C sub_FFF0744C | 78B | ghidra | callers(2): sub_FFF076D6, sub_FFF09D0F */
void sub_FFF0744C(byte *param_1)
{
 ushort uVar1;
 int iVar2;
 uint uVar3;
 uint uVar4;
 ushort *puVar5;
 ushort *in_R15;
 ushort local_10;
 local_10 = CONCAT11(1,(undefined1)local_10);
 iVar2 = sub_FFF1AAD3(param_1,3);
 if ((iVar2 != 0) && (*param_1 == 0)) {
  uVar3 = sub_FFF1A96B((ushort *)(param_1 + 1));
  iVar2 = sub_FFF0E601('\0');
  uVar4 = 0;
  puVar5 = &DAT_fff885f6;
  do {
   uVar1 = *puVar5;
   puVar5 = puVar5 + 1;
   if (uVar3 == uVar1) break;
   uVar4 = uVar4 + 1 & 0xff;
  } while ((int)uVar4 <= iVar2);
  if ((int)uVar4 <= iVar2) {
   local_10 = (ushort)(byte)uVar4;
  }
 }
 *in_R15 = local_10;
 return;
}

/* @@ 0xFFF0749A sub_FFF0749A | 106B | ghidra | callers(2): sub_FFF076D6, sub_FFF09D8E */
uint sub_FFF0749A(byte *param_1)
{
 byte bVar1;
 ushort uVar2;
 undefined3 uVar3;
 int iVar4;
 uint uVar5;
 uint uVar6;
 ushort *puVar7;
 uint uVar8;
 undefined4 local_14;
 uVar3 = local_14._1_3_;
 local_14 = CONCAT13(1,local_14._1_3_);
 if ((uint)((int)(uint)*param_1 >> 4) < 2) {
  local_14._2_2_ = CONCAT11((char)((int)(uint)*param_1 >> 4),(char)uVar3);
  if ((*param_1 & 0xf) < 2) {
   bVar1 = param_1[1];
   local_14 = CONCAT31(local_14._0_3_,*param_1) & 0xffffff0f;
   uVar5 = (int)(uint)param_1[2] >> 4;
   uVar8 = param_1[2] & 0xf;
   if (((bVar1 < 8) && (uVar5 < 8)) && (uVar8 < 8)) {
    iVar4 = sub_FFF0E601('\x02');
    uVar6 = 0;
    puVar7 = &DAT_fff8867c;
    do {
     uVar2 = *puVar7;
     puVar7 = puVar7 + 1;
     if ((uint)bVar1 * 0x40 + uVar5 * 8 + uVar8 == (uint)uVar2) break;
     uVar6 = uVar6 + 1 & 0xff;
    } while ((int)uVar6 <= iVar4);
    if ((int)uVar6 <= iVar4) {
     local_14._1_3_ = CONCAT12((char)uVar6,local_14._2_2_);
     local_14 = (uint)local_14._1_3_;
    }
   }
  }
 }
 return local_14;
}

/* @@ 0xFFF07504 sub_FFF07504 | 41B | ghidra | callers(1): sub_FFF076D6 */
void sub_FFF07504(byte *param_1)
{
 int iVar1;
 uint uVar2;
 ushort *in_R15;
 ushort local_c;
 local_c = CONCAT11(1,(undefined1)local_c);
 iVar1 = sub_FFF1AAD3(param_1,1);
 if ((iVar1 != 0) && (uVar2 = sub_FFF1A958((uint)*param_1), (int)uVar2 < 100)) {
  local_c = (ushort)(byte)uVar2;
 }
 *in_R15 = local_c;
 return;
}

/* @@ 0xFFF0752D sub_FFF0752D | 85B | ghidra | callers(1): sub_FFF076D6 */
uint sub_FFF0752D(undefined1 *param_1)
{
 int iVar1;
 uint uVar2;
 uint uVar3;
 byte local_14 [3];
 undefined1 uStack_11;
 undefined1 local_10;
 uint local_c;
 sub_FFF1ABEE(&uStack_11,param_1,3);
 local_14[0] = 0;
 local_10 = 0;
 iVar1 = sub_FFF1AAD3(local_14,5);
 local_c = CONCAT13(1,local_c._1_3_);
 if (iVar1 != 0) {
  iVar1 = sub_FFF7B5FB((char *)local_14,&DAT_fff98228,5);
  if (iVar1 < 1) {
   uVar2 = sub_FFF1A9AD(local_14);
   uVar3 = sub_FFF3F409('\0');
   if (uVar2 <= uVar3) {
    local_c = local_c & 0xffffff;
   }
  }
 }
 return local_c;
}

/* @@ 0xFFF07582 sub_FFF07582 | 46B | ghidra | callers(1): sub_FFF076D6 */
uint sub_FFF07582(byte *param_1)
{
 int iVar1;
 undefined4 local_c;
 local_c = CONCAT13(1,local_c._1_3_);
 iVar1 = sub_FFF1AAED(-0x67f4f,param_1,7);
 if (iVar1 != 0) {
  sub_FFF57B0A((char *)((int)&local_c + 1),(char *)param_1);
  local_c = local_c & 0xffffff;
 }
 return local_c;
}

/* @@ 0xFFF075B0 sub_FFF075B0 | 79B | ghidra | callers(3): sub_FFF08AAF, sub_FFF0A7B1, sub_FFF0B1DC */
void sub_FFF075B0(byte *param_1)
{
 byte bVar1;
 int iVar2;
 uint uVar3;
 char cVar4;
 char *pcVar5;
 undefined1 *in_R15;
 char local_10 [4];
 local_10[0] = '\x01';
 iVar2 = sub_FFF1AAD3(param_1,2);
 if (iVar2 != 0) {
  uVar3 = sub_FFF1A958((uint)*param_1);
  if ((0 < (int)uVar3) && ((int)uVar3 < 0xe)) {
   cVar4 = (char)uVar3 + -1;
   iVar2 = sub_FFF06B8E(cVar4);
   if (iVar2 == 0) {
    local_10[1] = cVar4;
    bVar1 = param_1[1];
    if ((bVar1 != 0) && (bVar1 < 4)) {
     local_10[2] = bVar1 - 1;
     local_10[0] = '\0';
    }
   }
  }
 }
 pcVar5 = local_10;
 for (iVar2 = 3; iVar2 != 0; iVar2 = iVar2 + -1) {
  *in_R15 = *pcVar5;
  in_R15 = in_R15 + 1;
  pcVar5 = pcVar5 + 1;
 }
 return;
}

/* @@ 0xFFF075FF sub_FFF075FF | 114B | ghidra | callers(1): sub_FFF076D6 */
void sub_FFF075FF(byte *param_1)
{
 byte bVar1;
 byte bVar2;
 int iVar3;
 uint uVar4;
 ushort *in_R15;
 ushort local_10;
 bVar2 = *param_1;
 local_10 = CONCAT11(1,(undefined1)local_10);
 iVar3 = sub_FFF1AABF(bVar2);
 if ((((iVar3 != 0) && (uVar4 = sub_FFF1A958((uint)bVar2), uVar4 < 0x12)) &&
   ((bVar2 = *(byte *)((int)&PTR_DAT_fff98151 + uVar4), DAT_0000e9df != '\0' || (bVar2 != 8))))
  && (bVar2 != 0xff)) {
  bVar1 = param_1[1];
  if (bVar2 == 9) {
   if (bVar1 != 1) goto LAB_fff0766c;
  }
  else if ((bVar1 == 0) || (3 < bVar1)) goto LAB_fff0766c;
  local_10 = (ushort)(byte)(bVar2 & 0xf | (bVar1 - 1) * '\x10');
 }
LAB_fff0766c:
 *in_R15 = local_10;
 return;
}

/* @@ 0xFFF07671 sub_FFF07671 | 62B | ghidra | callers(1): sub_FFF076D6 */
void sub_FFF07671(byte *param_1)
{
 byte *pbVar1;
 int iVar2;
 uint uVar3;
 undefined1 *in_R15;
 byte local_8 [4];
 undefined1 local_4;
 pbVar1 = local_8;
 local_8[0] = 1;
 if (*param_1 < 2) {
  local_8[1] = *param_1;
  uVar3 = (int)(uint)param_1[1] >> 4;
  if (uVar3 < 3) {
   local_8[2] = (char)uVar3;
   local_8[3] = param_1[1] & 0xf;
   if (local_8[3] < 4) {
    if ((uint)((int)(uint)param_1[2] >> 4) < 3) {
     local_4 = (char)((int)(uint)param_1[2] >> 4);
     local_8[0] = 0;
    }
   }
  }
 }
 for (iVar2 = 5; iVar2 != 0; iVar2 = iVar2 + -1) {
  *in_R15 = *pbVar1;
  in_R15 = in_R15 + 1;
  pbVar1 = pbVar1 + 1;
 }
 return;
}

/* @@ 0xFFF076AF sub_FFF076AF | 39B | ghidra | callers(1): sub_FFF0894A */
void sub_FFF076AF(byte param_1)
{
 byte *pbVar1;
 int iVar2;
 undefined1 *in_R15;
 byte local_4 [4];
 pbVar1 = local_4;
 local_4[0] = 1;
 if (param_1 >> 4 < 2) {
  local_4[1] = param_1 >> 4;
  if ((param_1 & 0xf) < 2) {
   local_4[2] = param_1 & 0xf;
   local_4[0] = 0;
  }
 }
 for (iVar2 = 3; iVar2 != 0; iVar2 = iVar2 + -1) {
  *in_R15 = *pbVar1;
  in_R15 = in_R15 + 1;
  pbVar1 = pbVar1 + 1;
 }
 return;
}

