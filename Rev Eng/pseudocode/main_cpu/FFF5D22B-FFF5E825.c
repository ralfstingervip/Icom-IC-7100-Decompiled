/* @@ 0xFFF5D22B sub_FFF5D22B | 596B | ghidra | callers(1): sub_FFF5E825 */
undefined4 sub_FFF5D22B(undefined4 param_1,uint param_2)
{
 uint uVar1;
 bool bVar3;
 undefined4 uVar2;
 char *pcVar4;
 undefined1 *puVar5;
 int iVar6;
 undefined1 *puVar7;
 uint uVar8;
 undefined *puVar9;
 uint uVar10;
 undefined1 auStack_118 [12];
 undefined4 local_10c;
 char local_e0 [20];
 undefined1 auStack_cc [20];
 undefined1 auStack_b8 [20];
 byte local_a4;
 undefined1 auStack_88 [8];
 char *local_80;
 undefined2 local_7c;
 char local_7a;
 undefined4 local_5c;
 undefined4 local_58;
 undefined1 auStack_54 [8];
 undefined1 *local_4c;
 undefined2 local_48;
 char local_46;
 undefined4 local_28;
 sub_FFF5CDFA(auStack_118);
 puVar9 = (undefined *)0x0;
 uVar10 = 0;
 local_10c = DAT_00001510;
 if (DAT_000014a0 == -1) {
  uVar8 = sub_FFF613DD(param_1,&DAT_000014a0,auStack_118);
  puVar9 = (undefined *)sub_FFF5CF0D(uVar8);
  if (puVar9 != (undefined *)0x0) goto LAB_fff5d474;
  uVar8 = sub_FFF6149E(param_1,auStack_118);
  puVar9 = (undefined *)sub_FFF5CF0D(uVar8);
  if (puVar9 != (undefined *)0x0) goto LAB_fff5d474;
 }
 iVar6 = 4;
 puVar7 = &DAT_00001360;
 do {
  *puVar7 = 0;
  puVar7 = puVar7 + 0x30;
  iVar6 = iVar6 + -1;
 } while (iVar6 != 0);
 local_80 = local_e0;
 if ((DAT_00006938 == 0) ||
  (DAT_00001494 = (uint)DAT_00011686 + (uint)DAT_00011687 * (DAT_00006938 - 1),
  DAT_0000142c <= DAT_00001494)) {
  DAT_00001494 = 0;
 }
 local_4c = auStack_cc;
 uVar8 = 0;
 do {
  if (DAT_0000142c <= DAT_00001494) goto LAB_fff5d474;
  if (DAT_00011625 == '\x02') {
   local_5c = *(undefined4 *)(DAT_00001494 * 0x14 + 0x7003520);
  }
  else {
   local_5c = *(undefined4 *)(DAT_00001494 * 8 + 0x7000fa0);
  }
  local_7c = 0x14;
  uVar1 = sub_FFF61476(DAT_000014a0,auStack_88);
  puVar9 = (undefined *)sub_FFF5CF0D(uVar1);
  if (puVar9 != (undefined *)0x0) {
   if (puVar9 != &DAT_ffffb97e) goto LAB_fff5d474;
   break;
  }
  if (*local_80 == '\0') goto LAB_fff5d45b;
  if (local_7a == '\x01') {
   sub_FFF5D03E(auStack_b8,(int)auStack_88);
   if (DAT_00011625 == '\x01') {
    pcVar4 = "WAV";
LAB_fff5d39c:
    bVar3 = sub_FFF5D1D9((int)auStack_b8,pcVar4,(uint)local_a4);
   }
   else {
    if (DAT_00011625 == '\x02') {
     pcVar4 = "ICF";
     goto LAB_fff5d39c;
    }
    if (DAT_00011625 == '\x03') {
     pcVar4 = "LOG";
     goto LAB_fff5d39c;
    }
    if ((DAT_00011625 == '\x05') || (DAT_00011625 == '\x06')) {
     pcVar4 = "CSV";
     goto LAB_fff5d39c;
    }
    bVar3 = true;
   }
   if (bVar3 != false) {
    puVar7 = &DAT_00001360 + uVar10 * 0x30;
    puVar5 = auStack_b8;
    for (iVar6 = 0x30; iVar6 != 0; iVar6 = iVar6 + -1) {
     *puVar7 = *puVar5;
     puVar7 = puVar7 + 1;
     puVar5 = puVar5 + 1;
    }
LAB_fff5d455:
    uVar8 = uVar10 + 1 & 0xff;
    uVar10 = uVar8;
   }
  }
  else if (local_7a == '\x03') {
   local_28 = local_58;
   local_48 = 0x14;
   uVar1 = sub_FFF61476(DAT_000014a0,auStack_54);
   puVar9 = (undefined *)sub_FFF5CF0D(uVar1);
   if ((puVar9 == (undefined *)0x0) && (local_46 == '\x01')) {
    sub_FFF5D03E(auStack_b8,(int)auStack_54);
    if (DAT_00011625 == '\x01') {
     pcVar4 = "WAV";
LAB_fff5d426:
     bVar3 = sub_FFF5D1D9((int)auStack_b8,pcVar4,(uint)local_a4);
    }
    else {
     if (DAT_00011625 == '\x02') {
      pcVar4 = "ICF";
      goto LAB_fff5d426;
     }
     if (DAT_00011625 == '\x03') {
      pcVar4 = "LOG";
      goto LAB_fff5d426;
     }
     if ((DAT_00011625 == '\x05') || (DAT_00011625 == '\x06')) {
      pcVar4 = "CSV";
      goto LAB_fff5d426;
     }
     bVar3 = true;
    }
    if (bVar3 == false) goto LAB_fff5d45b;
    puVar5 = auStack_b8;
    puVar7 = &DAT_00001360 + uVar10 * 0x30;
    for (iVar6 = 0x30; iVar6 != 0; iVar6 = iVar6 + -1) {
     *puVar7 = *puVar5;
     puVar7 = puVar7 + 1;
     puVar5 = puVar5 + 1;
    }
    sub_FFF5D0D0(&DAT_00001360 + uVar10 * 0x30,(int)auStack_88);
    goto LAB_fff5d455;
   }
  }
LAB_fff5d45b:
  DAT_00001494 = DAT_00001494 + 1;
 } while (uVar8 != (param_2 & 0xff));
 puVar9 = (undefined *)0x0;
LAB_fff5d474:
 uVar2 = sub_FFF5CE63(puVar9,'D');
 return uVar2;
}

/* @@ 0xFFF5D47F sub_FFF5D47F | 343B | ghidra | callers(1): sub_FFF5E8ED */
undefined4 sub_FFF5D47F(undefined4 param_1)
{
 char cVar1;
 char cVar2;
 uint uVar3;
 char *pcVar4;
 undefined4 uVar5;
 char *pcVar6;
 int iVar7;
 undefined1 *puVar8;
 uint uVar9;
 undefined *puVar10;
 uint uVar11;
 bool bVar12;
 undefined1 auStack_e4 [12];
 undefined4 local_d8;
 char local_ac [20];
 undefined1 auStack_98 [20];
 undefined1 auStack_84 [8];
 char *local_7c;
 undefined2 local_78;
 char local_76;
 undefined4 local_58;
 undefined4 local_54;
 undefined1 auStack_50 [8];
 undefined1 *local_48;
 undefined2 local_44;
 char local_42;
 undefined4 local_24;
 sub_FFF5CDFA(auStack_e4);
 puVar10 = (undefined *)0x0;
 local_d8 = DAT_00001510;
 if (DAT_000014a0 == -1) {
  uVar11 = sub_FFF613DD(param_1,&DAT_000014a0,auStack_e4);
  puVar10 = (undefined *)sub_FFF5CF0D(uVar11);
  if (puVar10 != (undefined *)0x0) goto LAB_fff5d5cb;
 }
 puVar8 = &DAT_0001153a;
 iVar7 = 4;
 do {
  *puVar8 = 0;
  puVar8 = puVar8 + 0x1e;
  iVar7 = iVar7 + -1;
 } while (iVar7 != 0);
 local_7c = local_ac;
 uVar11 = 0;
 if ((DAT_00006938 == 0) || (DAT_00001494 = (uint)DAT_00006938 * 4, DAT_00001428 <= DAT_00001494))
 {
  DAT_00001494 = 0;
 }
 local_48 = auStack_98;
 uVar9 = 0;
 do {
  if (DAT_00001428 <= DAT_00001494) goto LAB_fff5d5cb;
  local_58 = *(undefined4 *)(DAT_00001494 * 8 + 0x7000000);
  local_78 = 0x14;
  uVar3 = sub_FFF61476(DAT_000014a0,auStack_84);
  puVar10 = (undefined *)sub_FFF5CF0D(uVar3);
  if (puVar10 != (undefined *)0x0) {
   if (puVar10 != &DAT_ffffb97e) goto LAB_fff5d5cb;
   break;
  }
  if (*local_7c != '\0') {
   if (local_76 == '\x02') {
    pcVar6 = ".";
    iVar7 = -1;
    bVar12 = true;
    pcVar4 = local_7c;
    while (iVar7 != 0) {
     cVar1 = *pcVar4;
     cVar2 = *pcVar6;
     pcVar4 = pcVar4 + 1;
     pcVar6 = pcVar6 + 1;
     iVar7 = iVar7 + -1;
     bVar12 = cVar1 == cVar2;
     if ((cVar1 != cVar2) || (cVar1 == '\0')) break;
    }
    if (!bVar12) {
     pcVar6 = "..";
     iVar7 = -1;
     pcVar4 = local_7c;
     while (iVar7 != 0) {
      cVar1 = *pcVar4;
      cVar2 = *pcVar6;
      pcVar4 = pcVar4 + 1;
      pcVar6 = pcVar6 + 1;
      iVar7 = iVar7 + -1;
      bVar12 = cVar1 == cVar2;
      if ((cVar1 != cVar2) || (cVar1 == '\0')) break;
     }
     if (!bVar12) {
      sub_FFF5CFEE(&DAT_0001153a + uVar11 * 0x1e,(int)auStack_84);
LAB_fff5d5b2:
      uVar9 = uVar11 + 1 & 0xff;
      uVar11 = uVar9;
     }
    }
   }
   else if (local_76 == '\x03') {
    local_24 = local_54;
    local_44 = 0x14;
    uVar3 = sub_FFF61476(DAT_000014a0,auStack_50);
    puVar10 = (undefined *)sub_FFF5CF0D(uVar3);
    if ((puVar10 == (undefined *)0x0) && (local_42 == '\x02')) {
     sub_FFF5CFEE(&DAT_0001153a + uVar11 * 0x1e,(int)auStack_50);
     sub_FFF5D0E4(&DAT_0001153a + uVar11 * 0x1e,(int)auStack_84);
     goto LAB_fff5d5b2;
    }
   }
  }
  DAT_00001494 = DAT_00001494 + 1;
 } while (uVar9 != 4);
 puVar10 = (undefined *)0x0;
LAB_fff5d5cb:
 uVar5 = sub_FFF5CE63(puVar10,'D');
 return uVar5;
}

/* @@ 0xFFF5D5D6 sub_FFF5D5D6 | 61B | ghidra | callers(1): sub_FFF5F6C0 | strings: C:\IC-7100 */
int sub_FFF5D5D6(undefined4 param_1)
{
 uint uVar1;
 int iVar2;
 uVar1 = sub_FFF61405(DAT_000014a0);
 iVar2 = sub_FFF5CF5E(uVar1,'D');
 if (iVar2 == 0) {
  sub_FFF5CDFA(&DAT_0000151c);
  uVar1 = sub_FFF6149E("C:\\IC-7100",&DAT_0000151c);
  iVar2 = sub_FFF5CF5E(uVar1,'D');
 }
 DAT_000014a0 = 0xffffffff;
 return iVar2;
}

/* @@ 0xFFF5D613 sub_FFF5D613 | 28B | ghidra | callers(1): sub_FFF112FF */
uint sub_FFF5D613(void)
{
 uint uVar1;
 if (DAT_00011624 == '\0') {
  uVar1 = (uint)(byte)DAT_00001450;
 }
 else {
  uVar1 = sub_FFF5FAB7(DAT_00011624);
 }
 return uVar1;
}

/* @@ 0xFFF5D62F sub_FFF5D62F | 19B | ghidra | callers(1): sub_FFF6A929 */
void sub_FFF5D62F(void)
{
 DAT_00001450 = 0;
 DAT_00002bdc = 0;
 return;
}

/* @@ 0xFFF5D642 sub_FFF5D642 | 256B | ghidra | callers(2): sub_FFF5F525, sub_FFF5F54E */
int sub_FFF5D642(byte *param_1,undefined1 *param_2)
{
 byte bVar1;
 byte bVar2;
 byte *pbVar3;
 undefined1 *puVar4;
 byte *pbVar5;
 int iVar6;
 int iVar7;
 uint uVar8;
 bool bVar9;
 undefined1 auStack_100 [56];
 byte abStack_c8 [84];
 undefined1 auStack_74 [4];
 byte abStack_70 [20];
 undefined1 auStack_5c [4];
 undefined4 local_58;
 byte abStack_54 [20];
 undefined1 auStack_40 [8];
 byte *local_38;
 undefined2 local_34;
 char local_32;
 undefined4 local_14;
 undefined4 local_10;
 sub_FFF5CDFA(auStack_100);
 pbVar3 = abStack_c8;
 iVar6 = 0x54;
 pbVar5 = param_1;
 do {
  if (iVar6 == 0) break;
  bVar2 = *pbVar5;
  pbVar5 = pbVar5 + 1;
  *pbVar3 = bVar2;
  pbVar3 = pbVar3 + 1;
  iVar6 = iVar6 + -1;
 } while (bVar2 != 0);
 puVar4 = auStack_74 + -iVar6;
 for (; iVar6 != 0; iVar6 = iVar6 + -1) {
  *puVar4 = 0;
  puVar4 = puVar4 + 1;
 }
 pbVar5 = abStack_c8;
 iVar6 = -1;
 do {
  if (iVar6 == 0) break;
  bVar2 = *pbVar5;
  pbVar5 = pbVar5 + 1;
  iVar6 = iVar6 + -1;
 } while (bVar2 != 0);
 uVar8 = -iVar6 - 2;
 do {
  uVar8 = uVar8 - 1 & 0xffff;
  if (uVar8 == 0) break;
 } while (abStack_c8[uVar8] != 0x5c);
 pbVar3 = param_1 + uVar8;
 abStack_c8[uVar8] = 0;
 pbVar5 = abStack_70;
 iVar6 = 0x14;
 do {
  pbVar3 = pbVar3 + 1;
  if (iVar6 == 0) break;
  bVar2 = *pbVar3;
  *pbVar5 = bVar2;
  pbVar5 = pbVar5 + 1;
  iVar6 = iVar6 + -1;
 } while (bVar2 != 0);
 puVar4 = auStack_5c + -iVar6;
 for (; iVar6 != 0; iVar6 = iVar6 + -1) {
  *puVar4 = 0;
  puVar4 = puVar4 + 1;
 }
 uVar8 = sub_FFF613DD(abStack_c8,&local_58,auStack_100);
 iVar6 = sub_FFF5CF0D(uVar8);
 if (iVar6 == 0) {
  local_38 = abStack_54;
  local_10 = 0;
  do {
   do {
    local_14 = local_10;
    local_34 = 0x14;
    uVar8 = sub_FFF61476(local_58,auStack_40);
    iVar6 = sub_FFF5CF0D(uVar8);
    if (iVar6 != 0) goto LAB_fff5d724;
    if (local_32 == '\x01') {
     pbVar5 = abStack_70;
     pbVar3 = abStack_54;
     bVar9 = pbVar3 == (byte *)0x0;
     iVar7 = -1;
     while (iVar7 != 0) {
      bVar2 = *pbVar5;
      bVar1 = *pbVar3;
      pbVar5 = pbVar5 + 1;
      pbVar3 = pbVar3 + 1;
      iVar7 = iVar7 + -1;
      bVar9 = bVar2 == bVar1;
      if ((bVar2 != bVar1) || (bVar2 == 0)) break;
     }
     if (bVar9) goto LAB_fff5d724;
    }
   } while (local_32 != '\x03');
   pbVar5 = abStack_70;
   pbVar3 = abStack_54;
   bVar9 = pbVar3 == (byte *)0x0;
   iVar6 = -1;
   while (iVar6 != 0) {
    bVar2 = *pbVar5;
    bVar1 = *pbVar3;
    pbVar5 = pbVar5 + 1;
    pbVar3 = pbVar3 + 1;
    iVar6 = iVar6 + -1;
    bVar9 = bVar2 == bVar1;
    if ((bVar2 != bVar1) || (bVar2 == 0)) break;
   }
  } while (!bVar9);
  local_14 = local_10;
  local_34 = 0x14;
  uVar8 = sub_FFF61476(local_58,auStack_40);
  iVar6 = sub_FFF5CF0D(uVar8);
LAB_fff5d724:
  uVar8 = sub_FFF61405(local_58);
  iVar7 = sub_FFF5CF0D(uVar8);
  if (iVar6 == 0) {
   iVar6 = iVar7;
  }
 }
 puVar4 = auStack_40;
 for (iVar7 = 0x34; iVar7 != 0; iVar7 = iVar7 + -1) {
  *param_2 = *puVar4;
  param_2 = param_2 + 1;
  puVar4 = puVar4 + 1;
 }
 return iVar6;
}

/* @@ 0xFFF5D742 sub_FFF5D742 | 254B | ghidra | callers(1): sub_FFF5E95A */
undefined4 sub_FFF5D742(byte *param_1,int param_2)
{
 byte bVar1;
 byte bVar2;
 byte *pbVar3;
 undefined1 *puVar4;
 undefined *puVar5;
 undefined *puVar6;
 undefined4 uVar7;
 byte *pbVar8;
 int iVar9;
 uint uVar10;
 bool bVar11;
 undefined1 auStack_d0 [56];
 byte abStack_98 [84];
 undefined1 auStack_44 [4];
 byte abStack_40 [20];
 undefined1 auStack_2c [4];
 undefined4 local_28;
 undefined1 auStack_24 [24];
 sub_FFF5CDFA(auStack_d0);
 pbVar3 = abStack_98;
 iVar9 = 0x54;
 pbVar8 = param_1;
 do {
  if (iVar9 == 0) break;
  bVar2 = *pbVar8;
  pbVar8 = pbVar8 + 1;
  *pbVar3 = bVar2;
  pbVar3 = pbVar3 + 1;
  iVar9 = iVar9 + -1;
 } while (bVar2 != 0);
 puVar4 = auStack_44 + -iVar9;
 for (; iVar9 != 0; iVar9 = iVar9 + -1) {
  *puVar4 = 0;
  puVar4 = puVar4 + 1;
 }
 pbVar8 = abStack_98;
 iVar9 = -1;
 do {
  if (iVar9 == 0) break;
  bVar2 = *pbVar8;
  pbVar8 = pbVar8 + 1;
  iVar9 = iVar9 + -1;
 } while (bVar2 != 0);
 uVar10 = -iVar9 - 2;
 do {
  uVar10 = uVar10 - 1 & 0xffff;
  if (uVar10 == 0) break;
 } while (abStack_98[uVar10] != 0x5c);
 pbVar3 = param_1 + uVar10;
 abStack_98[uVar10] = 0;
 pbVar8 = abStack_40;
 iVar9 = 0x14;
 do {
  pbVar3 = pbVar3 + 1;
  if (iVar9 == 0) break;
  bVar2 = *pbVar3;
  *pbVar8 = bVar2;
  pbVar8 = pbVar8 + 1;
  iVar9 = iVar9 + -1;
 } while (bVar2 != 0);
 puVar4 = auStack_2c + -iVar9;
 for (; iVar9 != 0; iVar9 = iVar9 + -1) {
  *puVar4 = 0;
  puVar4 = puVar4 + 1;
 }
 uVar10 = sub_FFF613DD(abStack_98,&local_28,auStack_d0);
 puVar5 = (undefined *)sub_FFF5CF0D(uVar10);
 if (puVar5 == (undefined *)0x0) {
  *(undefined1 **)(param_2 + 8) = auStack_24;
  *(undefined4 *)(param_2 + 0x30) = 0;
  do {
   do {
    do {
     *(undefined4 *)(param_2 + 0x2c) = *(undefined4 *)(param_2 + 0x30);
     *(undefined2 *)(param_2 + 0xc) = 0x14;
     uVar10 = sub_FFF61476(local_28,param_2);
     puVar5 = (undefined *)sub_FFF5CF0D(uVar10);
     if (puVar5 != (undefined *)0x0) goto LAB_fff5d827;
     if (*(char *)(param_2 + 0xe) == '\x02') {
      pbVar8 = *(byte **)(param_2 + 8);
      iVar9 = -1;
      pbVar3 = abStack_40;
      bVar11 = pbVar3 == (byte *)0x0;
      while (iVar9 != 0) {
       bVar2 = *pbVar3;
       bVar1 = *pbVar8;
       pbVar3 = pbVar3 + 1;
       pbVar8 = pbVar8 + 1;
       iVar9 = iVar9 + -1;
       bVar11 = bVar2 == bVar1;
       if ((bVar2 != bVar1) || (bVar2 == 0)) break;
      }
      if (bVar11) goto LAB_fff5d827;
     }
    } while (*(char *)(param_2 + 0xe) != '\x03');
    pbVar8 = *(byte **)(param_2 + 8);
    iVar9 = -1;
    pbVar3 = abStack_40;
    bVar11 = pbVar3 == (byte *)0x0;
    while (iVar9 != 0) {
     bVar2 = *pbVar3;
     bVar1 = *pbVar8;
     pbVar3 = pbVar3 + 1;
     pbVar8 = pbVar8 + 1;
     iVar9 = iVar9 + -1;
     bVar11 = bVar2 == bVar1;
     if ((bVar2 != bVar1) || (bVar2 == 0)) break;
    }
   } while (!bVar11);
   *(undefined4 *)(param_2 + 0x2c) = *(undefined4 *)(param_2 + 0x30);
   *(undefined2 *)(param_2 + 0xc) = 0x14;
   uVar10 = sub_FFF61476(local_28,param_2);
   iVar9 = sub_FFF5CF0D(uVar10);
  } while ((iVar9 != 0) || (puVar5 = (undefined *)0x0, *(char *)(param_2 + 0xe) != '\x02'));
LAB_fff5d827:
  uVar10 = sub_FFF61405(local_28);
  puVar6 = (undefined *)sub_FFF5CF0D(uVar10);
  if (puVar5 == (undefined *)0x0) {
   puVar5 = puVar6;
  }
 }
 uVar7 = sub_FFF5CE63(puVar5,'D');
 return uVar7;
}

/* @@ 0xFFF5D840 sub_FFF5D840 | 19B | ghidra | callers(1): sub_FFF5F6C0 */
undefined4 sub_FFF5D840(void)
{
 sub_FFF652BD(DAT_00001558,2,(char *)0x0);
 return 0;
}

/* @@ 0xFFF5D853 sub_FFF5D853 | 762B | ghidra | callers(1): sub_FFF5F6C0 | strings: C:\IC-7100\Gps */
int sub_FFF5D853(void)
{
 uint uVar1;
 short sVar2;
 undefined4 uVar3;
 uint uVar4;
 undefined1 *puVar5;
 undefined *puVar6;
 int iVar7;
 bool bVar9;
 uint *puVar8;
 byte bVar11;
 undefined4 *puVar10;
 byte bVar12;
 undefined4 *puVar13;
 int iVar14;
 undefined4 *puVar15;
 int iVar16;
 undefined1 auStack_ac [56];
 byte local_74;
 byte local_73;
 byte local_72;
 byte local_70;
 byte local_6f;
 byte local_6e;
 byte local_6c;
 char local_6b;
 char local_6a;
 char local_69;
 char local_68 [2];
 short local_66;
 byte abStack_64 [4];
 byte abStack_60 [2];
 byte abStack_5e [3];
 byte abStack_5b [2];
 byte abStack_59 [2];
 byte abStack_57 [43];
 byte abStack_2c [20];
 byte local_18;
 byte local_17;
 sub_FFF5CDFA(auStack_ac);
 iVar16 = -1;
 if (DAT_0001168a == '\0') {
  uVar4 = sub_FFF61405(*DAT_000014cc);
  iVar16 = sub_FFF5CF5E(uVar4,'D');
  *DAT_000014cc = -1;
 }
 else if (DAT_0001168a == '\x01') {
  if (*DAT_000014cc == -1) {
   uVar4 = sub_FFF613DD("C:\\IC-7100\\Gps",DAT_000014cc,auStack_ac);
   iVar16 = sub_FFF5CF5E(uVar4,'D');
   if (iVar16 == 0) {
    sub_FFF665AA(&local_74);
    uVar4 = sub_FFF1A958((uint)local_74);
    local_66 = (short)uVar4 + 2000;
    uVar4 = sub_FFF1A958((uint)local_73);
    local_68[0] = (char)uVar4;
    uVar4 = sub_FFF1A958((uint)local_72);
    local_69 = (char)uVar4;
    uVar4 = sub_FFF1A958((uint)local_70);
    local_6a = (char)uVar4;
    uVar4 = sub_FFF1A958((uint)local_6f);
    local_6b = (char)uVar4;
    uVar4 = sub_FFF1A958((uint)local_6e);
    local_6c = (byte)uVar4;
    DAT_000014d0 = sub_FFF7AA96(&local_6c);
    DAT_00001500 = 0;
    _DAT_07003cf4 = 0xffffffff;
    puVar5 = &DAT_07003cf8;
    for (iVar7 = 0x40; iVar7 != 0; iVar7 = iVar7 + -1) {
     *puVar5 = 0xff;
     puVar5 = puVar5 + 1;
    }
   }
  }
  else {
   DAT_000014dc = abStack_64;
   DAT_000014e0 = 0x37;
   uVar4 = sub_FFF61476(*DAT_000014cc,&DAT_000014d4);
   puVar6 = (undefined *)sub_FFF5CF0D(uVar4);
   uVar3 = DAT_00001500;
   sVar2 = DAT_000014e0;
   if (puVar6 == (undefined *)0x0) {
    iVar16 = 0;
    if (DAT_000014e2 == '\x03') {
     DAT_00001500 = DAT_00001504;
     DAT_000014dc = abStack_2c;
     DAT_000014e0 = 0x14;
     uVar4 = sub_FFF61476(*DAT_000014cc,&DAT_000014d4);
     iVar7 = sub_FFF5CF0D(uVar4);
     if (((iVar7 == 0) && (sVar2 < 0x14)) && (DAT_000014e2 == '\x01')) {
      bVar9 = sub_FFF5D1D9((int)DAT_000014dc,"LOG",(uint)(byte)DAT_000014e0);
      if (((bVar9) && (0x12 < sVar2)) &&
       ((iVar7 = sub_FFF1AE70(abStack_5b,6), iVar7 != 0 &&
        (iVar7 = sub_FFF1AE70(abStack_64,8), iVar7 != 0)))) {
       sub_FFF1AF11((char *)&local_18,abStack_64,4);
       local_66 = (ushort)local_18 * 100 + (ushort)local_17;
       sub_FFF1AF11(local_68,abStack_60,2);
       sub_FFF1AF11(&local_69,abStack_5e,2);
       sub_FFF1AF11(&local_6a,abStack_5b,2);
       sub_FFF1AF11(&local_6b,abStack_59,2);
       sub_FFF1AF11((char *)&local_6c,abStack_57,2);
       uVar4 = sub_FFF7AA96(&local_6c);
       if (uVar4 != 0xffffffff) {
        if (DAT_000014d0 <= uVar4) {
         puVar8 = (uint *)&DAT_07003cfc;
         bVar11 = 0;
LAB_fff5da64:
         bVar12 = bVar11 + 1;
         if (*puVar8 <= uVar4) goto LAB_fff5daa0;
         iVar14 = (uint)bVar11 * 8;
         puVar15 = (undefined4 *)(&DAT_07003cf8 + iVar14);
         puVar13 = (undefined4 *)(&DAT_07003cf8 + (bVar11 + 1) * 8);
         uVar1 = (uint)(byte)(8 - bVar12);
         iVar7 = uVar1 * 8;
         if (puVar15 < puVar13) {
          puVar13 = puVar13 + uVar1 * 2;
          puVar10 = puVar15 + uVar1 * 2;
          while( true ) {
           puVar10 = (undefined4 *)((int)puVar10 + -1);
           puVar13 = (undefined4 *)((int)puVar13 + -1);
           if (iVar7 == 0) break;
           *(undefined1 *)puVar13 = *(undefined1 *)puVar10;
           iVar7 = iVar7 + -1;
          }
         }
         else {
          puVar10 = puVar15;
          for (; iVar7 != 0; iVar7 = iVar7 + -1) {
           *(undefined1 *)puVar13 = *(undefined1 *)puVar10;
           puVar13 = (undefined4 *)((int)puVar13 + 1);
           puVar10 = (undefined4 *)((int)puVar10 + 1);
          }
         }
         *puVar15 = uVar3;
         *(uint *)(&DAT_07003cfc + iVar14) = uVar4;
         goto LAB_fff5daaa;
        }
        if ((_DAT_07003cf4 == 0xffffffff) || (_DAT_07003cf4 < uVar4)) {
         _DAT_07003cf0 = uVar3;
         _DAT_07003cf4 = uVar4;
        }
       }
      }
     }
    }
LAB_fff5daaa:
    DAT_00001500 = DAT_00001504;
   }
   else if (puVar6 == &DAT_ffffb97e) {
    uVar4 = sub_FFF61405(*DAT_000014cc);
    iVar16 = sub_FFF5CF5E(uVar4,'D');
    *DAT_000014cc = -1;
   }
  }
 }
 else if (DAT_0001168a == '\x02') {
  sub_FFF665AA(&local_74);
  uVar4 = sub_FFF1A958((uint)local_74);
  local_66 = (short)uVar4 + 2000;
  uVar4 = sub_FFF1A958((uint)local_73);
  local_68[0] = (char)uVar4;
  uVar4 = sub_FFF1A958((uint)local_72);
  local_69 = (char)uVar4;
  uVar4 = sub_FFF1A958((uint)local_70);
  local_6a = (char)uVar4;
  uVar4 = sub_FFF1A958((uint)local_6f);
  local_6b = (char)uVar4;
  uVar4 = sub_FFF1A958((uint)local_6e);
  local_6c = (byte)uVar4;
  DAT_000014d0 = sub_FFF7AA96(&local_6c);
  DAT_00001500 = 0;
  _DAT_07003cf4 = 0xffffffff;
  puVar5 = &DAT_07003cf8;
  for (iVar16 = 0x40; iVar16 != 0; iVar16 = iVar16 + -1) {
   *puVar5 = 0xff;
   puVar5 = puVar5 + 1;
  }
  iVar16 = 0;
 }
 return iVar16;
LAB_fff5daa0:
 puVar8 = puVar8 + 2;
 bVar11 = bVar12;
 if (7 < bVar12) goto LAB_fff5daaa;
 goto LAB_fff5da64;
}

/* @@ 0xFFF5DB4D sub_FFF5DB4D | 25B | ghidra | callers(1): sub_FFF5F6C0 */
undefined4 sub_FFF5DB4D(undefined4 param_1)
{
 uint uVar1;
 undefined4 uVar2;
 uVar1 = sub_FFF6171E(DAT_000014ac,DAT_00001518);
 uVar2 = sub_FFF5CF5E(uVar1,'F');
 return uVar2;
}

/* @@ 0xFFF5DB66 sub_FFF5DB66 | 5B | ghidra | callers(3): sub_FFF5E772, sub_FFF63CF6, sub_FFF6DDEA */
int sub_FFF5DB66(int param_1,uint param_2)
{
 return param_1 * (param_2 >> 9);
}

/* @@ 0xFFF5DB6B sub_FFF5DB6B | 6B | ghidra | callers(31): sub_FFF5DC0C, sub_FFF5DC2F, sub_FFF5DC62, sub_FFF5DC84, sub_FFF5DD10 */
undefined4 sub_FFF5DB6B(undefined4 param_1)
{
 undefined4 uVar1;
 uVar1 = sub_FFF00650(6);
 return uVar1;
}

/* @@ 0xFFF5DB71 sub_FFF5DB71 | 6B | ghidra | callers(1): sub_FFF5E91A */
void sub_FFF5DB71(undefined4 param_1)
{
 sub_FFF0068C(7);
 return;
}

/* @@ 0xFFF5DB77 sub_FFF5DB77 | 6B | ghidra | callers(1): sub_FFF5E91A */
void sub_FFF5DB77(undefined4 param_1)
{
 sub_FFF00650(7);
 return;
}

/* @@ 0xFFF5DB7D sub_FFF5DB7D | 27B | ghidra | callers(2): sub_FFF5E825, sub_FFF5E8ED */
void sub_FFF5DB7D(int param_1,uint param_2)
{
 while ((param_2 = param_2 - 1 & 0xff, param_2 != 0 && (*(char *)(param_1 + param_2) == ' '))) {
  *(char *)(param_1 + param_2) = '\0';
 }
 return;
}

/* @@ 0xFFF5DB98 sub_FFF5DB98 | 91B | ghidra | callers(3): sub_FFF5DC0C, sub_FFF5DC62, sub_FFF5E064 */
uint sub_FFF5DB98(undefined1 *param_1)
{
 uint uVar1;
 byte local_c;
 byte local_b;
 byte local_a;
 undefined1 local_9;
 byte local_8;
 byte local_7;
 byte local_6;
 sub_FFF665AA(&local_c);
 uVar1 = sub_FFF1A958((uint)local_c);
 local_c = (byte)uVar1;
 uVar1 = sub_FFF1A958((uint)local_b);
 local_b = (byte)uVar1;
 uVar1 = sub_FFF1A958((uint)local_a);
 local_a = (byte)uVar1;
 uVar1 = sub_FFF1A958((uint)local_8);
 local_8 = (byte)uVar1;
 uVar1 = sub_FFF1A958((uint)local_7);
 local_7 = (byte)uVar1;
 uVar1 = sub_FFF1A958((uint)local_6);
 *param_1 = (char)uVar1;
 param_1[1] = local_7;
 param_1[2] = local_8;
 param_1[3] = local_9;
 param_1[4] = local_a;
 param_1[5] = local_b;
 param_1[6] = local_c;
 param_1[7] = 0x14;
 return uVar1;
}

/* @@ 0xFFF5DBF3 sub_FFF5DBF3 | 25B | ghidra | callers(0):  */
uint sub_FFF5DBF3(void)
{
 uint uVar1;
 uint uVar2;
 uVar2 = (uint)DAT_00006934 * 0xff;
 uVar1 = (uint)DAT_00006936;
 if (uVar1 != 0 && (uVar1 != 0x80000000 || uVar2 != 0xffffffff)) {
  uVar2 = uVar2 / uVar1;
 }
 return uVar2 & 0xff;
}

/* @@ 0xFFF5DC0C sub_FFF5DC0C | 35B | ghidra | callers(4): sub_FFF0C94B, sub_FFF691DF, sub_FFF697B6, sub_FFF6A016 */
void sub_FFF5DC0C(undefined1 param_1)
{
 undefined4 uVar1;
 uVar1 = sub_FFF5DB98(&DAT_00001478);
 DAT_00011621 = 1;
 DAT_00011623 = param_1;
 sub_FFF5DB6B(uVar1);
 return;
}

/* @@ 0xFFF5DC2F sub_FFF5DC2F | 51B | ghidra | callers(2): sub_FFF697B6, sub_FFF69D19 */
void sub_FFF5DC2F(char *param_1,undefined2 param_2,undefined4 param_3)
{
 char cVar1;
 char *pcVar2;
 int iVar3;
 pcVar2 = &DAT_0001163b;
 iVar3 = -1;
 do {
  if (iVar3 == 0) break;
  cVar1 = *param_1;
  param_1 = param_1 + 1;
  *pcVar2 = cVar1;
  pcVar2 = pcVar2 + 1;
  iVar3 = iVar3 + -1;
 } while (cVar1 != '\0');
 DAT_00011621 = 2;
 DAT_00001510 = param_3;
 DAT_00006938 = param_2;
 sub_FFF5DB6B(pcVar2);
 return;
}

/* @@ 0xFFF5DC62 sub_FFF5DC62 | 34B | ghidra | callers(0):  */
void sub_FFF5DC62(char *param_1)
{
 char cVar1;
 char *pcVar2;
 undefined4 uVar3;
 int iVar4;
 pcVar2 = &DAT_0001163b;
 iVar4 = -1;
 do {
  if (iVar4 == 0) break;
  cVar1 = *param_1;
  param_1 = param_1 + 1;
  *pcVar2 = cVar1;
  pcVar2 = pcVar2 + 1;
  iVar4 = iVar4 + -1;
 } while (cVar1 != '\0');
 uVar3 = sub_FFF5DB98(&DAT_00001478);
 DAT_00011621 = 3;
 sub_FFF5DB6B(uVar3);
 return;
}

/* @@ 0xFFF5DC84 sub_FFF5DC84 | 39B | ghidra | callers(1): sub_FFF65480 */
void sub_FFF5DC84(char *param_1,undefined4 param_2)
{
 char cVar1;
 char *pcVar2;
 int iVar3;
 pcVar2 = &DAT_0001163b;
 iVar3 = -1;
 do {
  if (iVar3 == 0) break;
  cVar1 = *param_1;
  param_1 = param_1 + 1;
  *pcVar2 = cVar1;
  pcVar2 = pcVar2 + 1;
  iVar3 = iVar3 + -1;
 } while (cVar1 != '\0');
 DAT_00011621 = 4;
 DAT_00001510 = param_2;
 sub_FFF5DB6B(pcVar2);
 return;
}

/* @@ 0xFFF5DCAB sub_FFF5DCAB | 42B | ghidra | callers(2): sub_FFF5F01A, sub_FFF634B1 */
void sub_FFF5DCAB(char *param_1)
{
 char cVar1;
 char *pcVar2;
 int iVar3;
 if (param_1 == (char *)0x0) {
  DAT_00011627 = 0;
 }
 else {
  pcVar2 = &DAT_00011627;
  iVar3 = -1;
  do {
   if (iVar3 == 0) break;
   cVar1 = *param_1;
   param_1 = param_1 + 1;
   *pcVar2 = cVar1;
   pcVar2 = pcVar2 + 1;
   iVar3 = iVar3 + -1;
  } while (cVar1 != '\0');
 }
 DAT_00001498 = &DAT_0000693c;
 return;
}

/* @@ 0xFFF5DCD5 sub_FFF5DCD5 | 42B | ghidra | callers(2): sub_FFF5F01A, sub_FFF63319 */
void sub_FFF5DCD5(char *param_1)
{
 char cVar1;
 char *pcVar2;
 int iVar3;
 if (param_1 == (char *)0x0) {
  DAT_00011627 = 0;
 }
 else {
  pcVar2 = &DAT_00011627;
  iVar3 = -1;
  do {
   if (iVar3 == 0) break;
   cVar1 = *param_1;
   param_1 = param_1 + 1;
   *pcVar2 = cVar1;
   pcVar2 = pcVar2 + 1;
   iVar3 = iVar3 + -1;
  } while (cVar1 != '\0');
 }
 DAT_00001498 = &DAT_0000693a;
 return;
}

/* @@ 0xFFF5DCFF sub_FFF5DCFF | 17B | ghidra | callers(2): sub_FFF63319, sub_FFF634B1 */
void sub_FFF5DCFF(undefined4 param_1,undefined4 param_2)
{
 DAT_000014bc = param_1;
 DAT_000014c0 = param_2;
 return;
}

/* @@ 0xFFF5DD10 sub_FFF5DD10 | 349B | ghidra | callers(4): sub_FFF691DF, sub_FFF69424, sub_FFF697B6, sub_FFF6A2BA | strings: C:\IC-7100\Voice */
void sub_FFF5DD10(char *param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4,
        undefined4 param_5,char *param_6,undefined4 param_7,undefined4 param_8)
{
 uint uVar1;
 char cVar2;
 char cVar3;
 byte bVar4;
 char *pcVar5;
 undefined *puVar6;
 byte *pbVar7;
 char *pcVar8;
 byte *pbVar9;
 int iVar10;
 bool bVar11;
 char *local_34;
 byte local_30 [8];
 byte local_28;
 pcVar5 = &DAT_0001163b;
 iVar10 = -1;
 pcVar8 = param_1;
 do {
  if (iVar10 == 0) break;
  cVar3 = *pcVar8;
  pcVar8 = pcVar8 + 1;
  *pcVar5 = cVar3;
  pcVar5 = pcVar5 + 1;
  iVar10 = iVar10 + -1;
 } while (cVar3 != '\0');
 DAT_00011625 = param_5._0_1_;
 DAT_00011626 = param_5._1_1_;
 DAT_00001484 = param_2;
 DAT_00001488 = param_3;
 DAT_0000148c = param_4;
 if (param_6 == (char *)0x0) {
  DAT_00011627 = 0;
 }
 else {
  pcVar8 = &DAT_00011627;
  iVar10 = -1;
  do {
   if (iVar10 == 0) break;
   cVar3 = *param_6;
   param_6 = param_6 + 1;
   *pcVar8 = cVar3;
   pcVar8 = pcVar8 + 1;
   iVar10 = iVar10 + -1;
  } while (cVar3 != '\0');
 }
 DAT_00001498 = param_7;
 DAT_00001510 = param_8;
 local_34 = param_1;
 do {
  puVar6 = sub_FFF77F19((int *)&local_34,local_30,0x14);
 } while (1 < (int)puVar6);
 DAT_00011672 = 0;
 if (puVar6 == &DAT_ffffb9ee) {
  local_30[0] = 0;
 }
 else {
  pcVar5 = "C:\\IC-7100\\Voice";
  iVar10 = 0x10;
  bVar11 = false;
  pcVar8 = param_1;
  while (iVar10 != 0) {
   cVar3 = *pcVar8;
   cVar2 = *pcVar5;
   pcVar8 = pcVar8 + 1;
   pcVar5 = pcVar5 + 1;
   iVar10 = iVar10 + -1;
   bVar11 = cVar3 == cVar2;
   if ((cVar3 != cVar2) || (cVar3 == '\0')) break;
  }
  if (bVar11) {
   iVar10 = -1;
   do {
    if (iVar10 == 0) break;
    cVar3 = *param_1;
    param_1 = param_1 + 1;
    iVar10 = iVar10 + -1;
   } while (cVar3 != '\0');
   if (0x10 < -iVar10 - 2U) {
    pbVar7 = &DAT_00011672;
    pbVar9 = local_30;
    iVar10 = -1;
    do {
     if (iVar10 == 0) break;
     bVar4 = *pbVar9;
     pbVar9 = pbVar9 + 1;
     *pbVar7 = bVar4;
     pbVar7 = pbVar7 + 1;
     iVar10 = iVar10 + -1;
    } while (bVar4 != 0);
   }
  }
 }
 pbVar7 = local_30;
 iVar10 = -1;
 do {
  if (iVar10 == 0) break;
  bVar4 = *pbVar7;
  pbVar7 = pbVar7 + 1;
  iVar10 = iVar10 + -1;
 } while (bVar4 != 0);
 uVar1 = -iVar10 - 2U & 0xff;
 if (uVar1 == 9) {
  local_28 = sub_FFF1AF4C(local_28);
  pbVar7 = (byte *)(uint)local_28;
 }
 if (((((param_5._0_1_ == '\x01') || (param_5._0_1_ == '\x04')) && ((uVar1 == 8 || (uVar1 == 9))))
   && (((pbVar7 = (byte *)sub_FFF1AE70(local_30,8), pbVar7 != (byte *)0x0 &&
     (local_30[0] == 0x32)) && (local_30[1] == '0')))) &&
  ((uVar1 == 8 || ((0x40 < local_28 && (local_28 < 0x5b)))))) {
  DAT_0000150c = 0;
  pbVar7 = (byte *)sub_FFF1AEBA((byte *)&DAT_0000150c,local_30 + 2,6);
  if (uVar1 == 9) {
   DAT_0000150c = (uint)local_28 + DAT_0000150c + -0x40;
  }
 }
 else {
  DAT_0000150c = -1;
 }
 DAT_00011621 = 0x1b;
 sub_FFF5DB6B(pbVar7);
 return;
}

/* @@ 0xFFF5DE6D sub_FFF5DE6D | 80B | ghidra | callers(2): sub_FFF691DF, sub_FFF69D19 */
void sub_FFF5DE6D(char *param_1,undefined1 param_2,undefined1 param_3,undefined2 param_4,
        undefined4 param_5)
{
 char cVar1;
 char *pcVar2;
 int iVar3;
 pcVar2 = &DAT_0001163b;
 iVar3 = -1;
 do {
  if (iVar3 == 0) break;
  cVar1 = *param_1;
  param_1 = param_1 + 1;
  *pcVar2 = cVar1;
  pcVar2 = pcVar2 + 1;
  iVar3 = iVar3 + -1;
 } while (cVar1 != '\0');
 DAT_00011621 = 6;
 DAT_00011687 = 4;
 DAT_00001510 = param_5;
 DAT_00006938 = param_4;
 DAT_00011625 = param_2;
 DAT_00011686 = param_3;
 sub_FFF5DB6B(pcVar2);
 return;
}

/* @@ 0xFFF5DEBD sub_FFF5DEBD | 49B | ghidra | callers(1): sub_FFF68CE0 */
undefined4 sub_FFF5DEBD(char *param_1,undefined4 param_2,undefined4 param_3)
{
 char cVar1;
 char *pcVar2;
 undefined4 uVar3;
 int iVar4;
 pcVar2 = &DAT_0001163b;
 iVar4 = -1;
 do {
  if (iVar4 == 0) break;
  cVar1 = *param_1;
  param_1 = param_1 + 1;
  *pcVar2 = cVar1;
  pcVar2 = pcVar2 + 1;
  iVar4 = iVar4 + -1;
 } while (cVar1 != '\0');
 DAT_00011621 = 0x22;
 DAT_00001510 = param_3;
 DAT_00001514 = param_2;
 uVar3 = sub_FFF5DB6B(pcVar2);
 return uVar3;
}

/* @@ 0xFFF5DEEE sub_FFF5DEEE | 78B | ghidra | callers(2): sub_FFF69424, sub_FFF69D19 */
void sub_FFF5DEEE(char *param_1,undefined2 param_2,undefined4 param_3)
{
 char cVar1;
 char *pcVar2;
 int iVar3;
 pcVar2 = &DAT_0001163b;
 iVar3 = -1;
 do {
  if (iVar3 == 0) break;
  cVar1 = *param_1;
  param_1 = param_1 + 1;
  *pcVar2 = cVar1;
  pcVar2 = pcVar2 + 1;
  iVar3 = iVar3 + -1;
 } while (cVar1 != '\0');
 DAT_00011621 = 6;
 DAT_00011625 = 1;
 DAT_00011686 = 4;
 DAT_00011687 = 4;
 DAT_00001510 = param_3;
 DAT_00006938 = param_2;
 sub_FFF5DB6B(pcVar2);
 return;
}

/* @@ 0xFFF5DF3C sub_FFF5DF3C | 12B | ghidra | callers(3): sub_FFF68CE0, sub_FFF69424, sub_FFF6A2BA */
undefined4 sub_FFF5DF3C(undefined4 param_1)
{
 undefined4 uVar1;
 DAT_00011621 = 0x1c;
 uVar1 = sub_FFF5DB6B(param_1);
 return uVar1;
}

/* @@ 0xFFF5DF48 sub_FFF5DF48 | 49B | ghidra | callers(4): sub_FFF0C94B, sub_FFF654BE, sub_FFF699BB, sub_FFF6A016 */
void sub_FFF5DF48(char *param_1,undefined4 param_2,undefined1 param_3)
{
 char cVar1;
 char *pcVar2;
 int iVar3;
 pcVar2 = &DAT_0001163b;
 iVar3 = -1;
 do {
  if (iVar3 == 0) break;
  cVar1 = *param_1;
  param_1 = param_1 + 1;
  *pcVar2 = cVar1;
  pcVar2 = pcVar2 + 1;
  iVar3 = iVar3 + -1;
 } while (cVar1 != '\0');
 DAT_00011621 = 0xf;
 DAT_00001510 = param_2;
 DAT_00011688 = param_3;
 sub_FFF5DB6B(pcVar2);
 return;
}

/* @@ 0xFFF5DF79 sub_FFF5DF79 | 49B | ghidra | callers(1): sub_FFF654BE */
void sub_FFF5DF79(char *param_1,undefined4 param_2,undefined4 param_3)
{
 char cVar1;
 char *pcVar2;
 int iVar3;
 pcVar2 = &DAT_0001163b;
 iVar3 = -1;
 do {
  if (iVar3 == 0) break;
  cVar1 = *param_1;
  param_1 = param_1 + 1;
  *pcVar2 = cVar1;
  pcVar2 = pcVar2 + 1;
  iVar3 = iVar3 + -1;
 } while (cVar1 != '\0');
 DAT_00011621 = 0x2b;
 DAT_000014a8 = param_2;
 DAT_00001510 = param_3;
 sub_FFF5DB6B(pcVar2);
 return;
}

/* @@ 0xFFF5DFAA sub_FFF5DFAA | 66B | ghidra | callers(1): sub_FFF5F6C0 */
undefined4 sub_FFF5DFAA(void)
{
 uint uVar1;
 undefined4 uVar2;
 sub_FFF5CDFA(&DAT_0000151c);
 DAT_00001528 = DAT_00001510;
 uVar1 = sub_FFF613DD(&DAT_0001163b,DAT_000014a8,&DAT_0000151c);
 sub_FFF5CF5E(uVar1,'D');
 uVar1 = sub_FFF6149E(&DAT_0001163b,&DAT_0000151c);
 uVar2 = sub_FFF5CF5E(uVar1,'D');
 return uVar2;
}

/* @@ 0xFFF5DFEC sub_FFF5DFEC | 28B | ghidra | callers(1): sub_FFF654BE */
void sub_FFF5DFEC(undefined4 param_1,undefined4 param_2)
{
 DAT_00011621 = 0x2c;
 DAT_000014ac = param_1;
 DAT_00001508 = param_2;
 sub_FFF5DB6B(param_1);
 return;
}

/* @@ 0xFFF5E008 sub_FFF5E008 | 25B | ghidra | callers(1): sub_FFF5F6C0 */
undefined4 sub_FFF5E008(undefined4 param_1)
{
 uint uVar1;
 undefined4 uVar2;
 uVar1 = sub_FFF61476(DAT_000014ac,DAT_00001508);
 uVar2 = sub_FFF5CF5E(uVar1,'D');
 return uVar2;
}

/* @@ 0xFFF5E021 sub_FFF5E021 | 20B | ghidra | callers(1): sub_FFF654BE */
void sub_FFF5E021(undefined4 param_1)
{
 DAT_00011621 = 0x2d;
 DAT_000014ac = param_1;
 sub_FFF5DB6B(param_1);
 return;
}

/* @@ 0xFFF5E035 sub_FFF5E035 | 47B | ghidra | callers(1): sub_FFF5F6C0 | strings: C:\IC-7100 */
undefined4 sub_FFF5E035(undefined4 param_1)
{
 uint uVar1;
 undefined4 uVar2;
 uVar1 = sub_FFF61405(DAT_000014ac);
 sub_FFF5CF5E(uVar1,'D');
 sub_FFF5CDFA(&DAT_0000151c);
 uVar1 = sub_FFF6149E("C:\\IC-7100",&DAT_0000151c);
 uVar2 = sub_FFF5CF5E(uVar1,'D');
 return uVar2;
}

/* @@ 0xFFF5E064 sub_FFF5E064 | 21B | ghidra | callers(1): sub_FFF6A2BA */
void sub_FFF5E064(void)
{
 undefined4 uVar1;
 uVar1 = sub_FFF5DB98(&DAT_00001478);
 DAT_00011621 = 0x11;
 sub_FFF5DB6B(uVar1);
 return;
}

/* @@ 0xFFF5E079 sub_FFF5E079 | 12B | ghidra | callers(3): sub_FFF1CC36, sub_FFF29139, sub_FFF6A2BA */
void sub_FFF5E079(undefined4 param_1)
{
 DAT_00011621 = 0x16;
 sub_FFF5DB6B(param_1);
 return;
}

/* @@ 0xFFF5E085 sub_FFF5E085 | 12B | ghidra | callers(3): sub_FFF69080, sub_FFF69EFF, sub_FFF6BAF9 */
void sub_FFF5E085(undefined4 param_1)
{
 DAT_00011621 = 0x12;
 sub_FFF5DB6B(param_1);
 return;
}

/* @@ 0xFFF5E091 sub_FFF5E091 | 20B | ghidra | callers(1): sub_FFF69EFF */
void sub_FFF5E091(undefined4 param_1)
{
 DAT_00011621 = 0x1d;
 DAT_00001490 = param_1;
 sub_FFF5DB6B(param_1);
 return;
}

/* @@ 0xFFF5E0A5 sub_FFF5E0A5 | 25B | ghidra | callers(1): sub_FFF69080 */
void sub_FFF5E0A5(char *param_1)
{
 char cVar1;
 char *pcVar2;
 int iVar3;
 DAT_00011621 = 0x1e;
 pcVar2 = &DAT_0001163b;
 iVar3 = -1;
 do {
  if (iVar3 == 0) break;
  cVar1 = *param_1;
  param_1 = param_1 + 1;
  *pcVar2 = cVar1;
  pcVar2 = pcVar2 + 1;
  iVar3 = iVar3 + -1;
 } while (cVar1 != '\0');
 sub_FFF5DB6B(pcVar2);
 return;
}

/* @@ 0xFFF5E0BE sub_FFF5E0BE | 25B | ghidra | callers(0):  */
void sub_FFF5E0BE(char *param_1)
{
 char cVar1;
 char *pcVar2;
 int iVar3;
 DAT_00011621 = 0x30;
 pcVar2 = &DAT_0001163b;
 iVar3 = -1;
 do {
  if (iVar3 == 0) break;
  cVar1 = *param_1;
  param_1 = param_1 + 1;
  *pcVar2 = cVar1;
  pcVar2 = pcVar2 + 1;
  iVar3 = iVar3 + -1;
 } while (cVar1 != '\0');
 sub_FFF5DB6B(pcVar2);
 return;
}

/* @@ 0xFFF5E0D7 sub_FFF5E0D7 | 25B | ghidra | callers(1): sub_FFF0C94B */
void sub_FFF5E0D7(char *param_1)
{
 char cVar1;
 char *pcVar2;
 int iVar3;
 DAT_00011621 = 0x1f;
 pcVar2 = &DAT_0001163b;
 iVar3 = -1;
 do {
  if (iVar3 == 0) break;
  cVar1 = *param_1;
  param_1 = param_1 + 1;
  *pcVar2 = cVar1;
  pcVar2 = pcVar2 + 1;
  iVar3 = iVar3 + -1;
 } while (cVar1 != '\0');
 sub_FFF5DB6B(pcVar2);
 return;
}

/* @@ 0xFFF5E0F0 sub_FFF5E0F0 | 39B | ghidra | callers(0):  */
void sub_FFF5E0F0(char *param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)
{
 char cVar1;
 char *pcVar2;
 int iVar3;
 DAT_00011621 = 0x2f;
 pcVar2 = &DAT_0001163b;
 iVar3 = -1;
 do {
  if (iVar3 == 0) break;
  cVar1 = *param_1;
  param_1 = param_1 + 1;
  *pcVar2 = cVar1;
  pcVar2 = pcVar2 + 1;
  iVar3 = iVar3 + -1;
 } while (cVar1 != '\0');
 DAT_000014b8 = param_2;
 sub_FFF5DB6B(pcVar2);
 return;
}

/* @@ 0xFFF5E117 sub_FFF5E117 | 35B | ghidra | callers(1): sub_FFF0C94B */
void sub_FFF5E117(char *param_1,undefined4 param_2)
{
 char cVar1;
 char *pcVar2;
 int iVar3;
 DAT_00011621 = 7;
 pcVar2 = &DAT_0001163b;
 iVar3 = -1;
 DAT_00001554 = param_2;
 do {
  if (iVar3 == 0) break;
  cVar1 = *param_1;
  param_1 = param_1 + 1;
  *pcVar2 = cVar1;
  pcVar2 = pcVar2 + 1;
  iVar3 = iVar3 + -1;
 } while (cVar1 != '\0');
 sub_FFF5DB6B(pcVar2);
 return;
}

/* @@ 0xFFF5E13A sub_FFF5E13A | 59B | ghidra | callers(1): sub_FFF0C94B */
void sub_FFF5E13A(char *param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)
{
 char cVar1;
 char *pcVar2;
 int iVar3;
 DAT_00011621 = 0x23;
 pcVar2 = &DAT_0001163b;
 iVar3 = -1;
 do {
  if (iVar3 == 0) break;
  cVar1 = *param_1;
  param_1 = param_1 + 1;
  *pcVar2 = cVar1;
  pcVar2 = pcVar2 + 1;
  iVar3 = iVar3 + -1;
 } while (cVar1 != '\0');
 DAT_000014a4 = param_2;
 DAT_000014a8 = param_3;
 DAT_00001554 = param_4;
 sub_FFF5DB6B(pcVar2);
 return;
}

/* @@ 0xFFF5E175 sub_FFF5E175 | 44B | ghidra | callers(1): sub_FFF0C94B */
void sub_FFF5E175(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)
{
 DAT_00011621 = 0x24;
 DAT_000014ac = param_1;
 DAT_000014b0 = param_2;
 DAT_000014b4 = param_3;
 DAT_000014b8 = param_4;
 sub_FFF5DB6B(param_1);
 return;
}

/* @@ 0xFFF5E1A1 sub_FFF5E1A1 | 44B | ghidra | callers(0):  */
void sub_FFF5E1A1(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)
{
 DAT_00011621 = 0x25;
 DAT_000014ac = param_1;
 DAT_000014b0 = param_2;
 DAT_000014b4 = param_3;
 DAT_000014b8 = param_4;
 sub_FFF5DB6B(param_1);
 return;
}

/* @@ 0xFFF5E1CD sub_FFF5E1CD | 20B | ghidra | callers(1): sub_FFF0C94B */
void sub_FFF5E1CD(undefined4 param_1)
{
 DAT_00011621 = 0x26;
 DAT_000014ac = param_1;
 sub_FFF5DB6B(param_1);
 return;
}

/* @@ 0xFFF5E1E1 sub_FFF5E1E1 | 44B | ghidra | callers(1): sub_FFF0C94B */
void sub_FFF5E1E1(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)
{
 DAT_00011621 = 0x27;
 DAT_000014ac = param_1;
 DAT_000014b0 = param_2;
 DAT_000014b4 = param_3;
 DAT_000014b8 = param_4;
 sub_FFF5DB6B(param_1);
 return;
}

/* @@ 0xFFF5E20D sub_FFF5E20D | 36B | ghidra | callers(1): sub_FFF0C94B */
void sub_FFF5E20D(undefined4 param_1,undefined4 param_2,undefined4 param_3)
{
 DAT_00011621 = 0x28;
 DAT_000014ac = param_1;
 DAT_000014b4 = param_2;
 DAT_000014b8 = param_3;
 sub_FFF5DB6B(param_1);
 return;
}

/* @@ 0xFFF5E231 sub_FFF5E231 | 20B | ghidra | callers(0):  */
void sub_FFF5E231(undefined4 param_1,undefined4 param_2,undefined4 param_3)
{
 DAT_00011621 = 0x29;
 DAT_00001558 = param_1;
 sub_FFF5DB6B(param_1);
 return;
}

/* @@ 0xFFF5E245 sub_FFF5E245 | 28B | ghidra | callers(0):  */
void sub_FFF5E245(undefined4 param_1,undefined4 param_2,undefined4 param_3)
{
 DAT_00011621 = 0x2a;
 DAT_000014cc = param_1;
 DAT_0001168a = (undefined1)param_2;
 sub_FFF5DB6B(param_1);
 return;
}

/* @@ 0xFFF5E261 sub_FFF5E261 | 28B | ghidra | callers(0):  */
void sub_FFF5E261(undefined4 param_1,undefined4 param_2,undefined4 param_3)
{
 DAT_00011621 = 0x2e;
 DAT_000014ac = param_1;
 DAT_00001518 = param_2;
 sub_FFF5DB6B(param_1);
 return;
}

/* @@ 0xFFF5E27D sub_FFF5E27D | 36B | ghidra | callers(15): sub_FFF0C94B, sub_FFF1CC36, sub_FFF29139, sub_FFF654BE, sub_FFF68E05 */
int sub_FFF5E27D(undefined1 *param_1)
{
 int iVar1;
 iVar1 = (int)DAT_00011621;
 *param_1 = 0;
 if ((DAT_00011621 != '\0') && (DAT_00011621 == -1)) {
  *param_1 = DAT_00011622;
  DAT_00011621 = '\0';
 }
 return iVar1;
}

/* @@ 0xFFF5E2A1 sub_FFF5E2A1 | 17B | ghidra | callers(1): sub_FFF64B25 */
byte sub_FFF5E2A1(void)
{
 return DAT_00011606 | DAT_00011607;
}

/* @@ 0xFFF5E2B2 sub_FFF5E2B2 | 10B | ghidra | callers(1): sub_FFF64B25 */
void sub_FFF5E2B2(void)
{
 DAT_00011607 = 0;
 return;
}

/* @@ 0xFFF5E2BC sub_FFF5E2BC | 13B | ghidra | callers(3): sub_FFF5E2CC, sub_FFF5E522, sub_FFF5E93F */
undefined4 sub_FFF5E2BC(undefined4 param_1,undefined4 param_2)
{
 uint uVar1;
 undefined4 uVar2;
 uVar1 = sub_FFF61315(param_1,0,param_2);
 uVar2 = sub_FFF5CF5E(uVar1,'D');
 return uVar2;
}

/* @@ 0xFFF5E2C9 sub_FFF5E2C9 | 3B | ghidra | callers(2): sub_FFF62DB2, sub_FFF641EA */
undefined4 sub_FFF5E2C9(byte *param_1)
{
 undefined4 uVar1;
 uVar1 = sub_FFF5F525(param_1);
 return uVar1;
}

/* @@ 0xFFF5E2CC sub_FFF5E2CC | 349B | ghidra | callers(1): sub_FFF5E4A0 | strings: C:\IC-7100 */
int sub_FFF5E2CC(uint param_1,char *param_2,char *param_3,char *param_4,int param_5,
        undefined1 *param_6)
{
 uint uVar1;
 char cVar2;
 char *pcVar3;
 undefined *puVar4;
 int *piVar5;
 uint uVar6;
 char *pcVar7;
 int iVar8;
 int iVar9;
 undefined2 uVar10;
 uint local_1c;
 pcVar7 = "C:\\IC-7100";
 iVar8 = 0xb;
 pcVar3 = param_2;
 do {
  if (iVar8 == 0) break;
  cVar2 = *pcVar7;
  pcVar7 = pcVar7 + 1;
  *pcVar3 = cVar2;
  pcVar3 = pcVar3 + 1;
  iVar8 = iVar8 + -1;
 } while (cVar2 != '\0');
 iVar8 = -1;
 pcVar3 = param_2;
 do {
  if (iVar8 == 0) break;
  cVar2 = *pcVar3;
  pcVar3 = pcVar3 + 1;
  iVar8 = iVar8 + -1;
 } while (cVar2 != '\0');
 pcVar7 = "\\";
 pcVar3 = pcVar3 + -1;
 do {
  if (iVar8 == 0) break;
  cVar2 = *pcVar7;
  pcVar7 = pcVar7 + 1;
  *pcVar3 = cVar2;
  pcVar3 = pcVar3 + 1;
  iVar8 = iVar8 + -1;
 } while (cVar2 != '\0');
 iVar8 = -1;
 pcVar3 = param_2;
 do {
  if (iVar8 == 0) break;
  cVar2 = *pcVar3;
  pcVar3 = pcVar3 + 1;
  iVar8 = iVar8 + -1;
 } while (cVar2 != '\0');
 pcVar3 = pcVar3 + -1;
 do {
  if (iVar8 == 0) break;
  cVar2 = *param_4;
  param_4 = param_4 + 1;
  *pcVar3 = cVar2;
  pcVar3 = pcVar3 + 1;
  iVar8 = iVar8 + -1;
 } while (cVar2 != '\0');
 iVar8 = -1;
 pcVar3 = param_2;
 do {
  if (iVar8 == 0) break;
  cVar2 = *pcVar3;
  pcVar3 = pcVar3 + 1;
  iVar8 = iVar8 + -1;
 } while (cVar2 != '\0');
 pcVar7 = "\\";
 pcVar3 = pcVar3 + -1;
 do {
  if (iVar8 == 0) break;
  cVar2 = *pcVar7;
  pcVar7 = pcVar7 + 1;
  *pcVar3 = cVar2;
  pcVar3 = pcVar3 + 1;
  iVar8 = iVar8 + -1;
 } while (cVar2 != '\0');
 uVar1 = param_1 & 0xff;
 if (*(int *)(&PTR_DAT_fff8772c)[uVar1 * 0x12] == (&DAT_fff8775c)[uVar1 * 0x12]) {
  cVar2 = *(&PTR_DAT_fff87720)[uVar1 * 0x12];
  if (cVar2 == '\x1a') {
   return -0xb;
  }
  *(&PTR_DAT_fff87720)[uVar1 * 0x12] = cVar2 + '\x01';
  param_3[8] = *(&PTR_DAT_fff87720)[uVar1 * 0x12] + '@';
  param_3[9] = '\0';
  if (param_5 != 0) {
   *(char *)(param_5 + 8) = *(&PTR_DAT_fff87720)[uVar1 * 0x12] + '@';
   *(undefined1 *)(param_5 + 9) = 0;
  }
 }
 iVar8 = -1;
 pcVar3 = param_2;
 do {
  if (iVar8 == 0) break;
  cVar2 = *pcVar3;
  pcVar3 = pcVar3 + 1;
  iVar8 = iVar8 + -1;
 } while (cVar2 != '\0');
 pcVar3 = pcVar3 + -1;
 pcVar7 = param_3;
 do {
  if (iVar8 == 0) break;
  cVar2 = *pcVar7;
  pcVar7 = pcVar7 + 1;
  *pcVar3 = cVar2;
  pcVar3 = pcVar3 + 1;
  iVar8 = iVar8 + -1;
 } while (cVar2 != '\0');
 if (*(int *)(&PTR_DAT_fff87730)[uVar1 * 0x12] < *(int *)(&DAT_fff87760 + uVar1 * 0x48)) {
  *param_6 = 1;
  iVar8 = sub_FFF5E2BC(param_2,param_6);
  if (iVar8 == 0) {
   cVar2 = *(&PTR_DAT_fff87720)[uVar1 * 0x12];
   if (cVar2 == '\0') {
    puVar4 = sub_FFF64B10();
   }
   else {
    puVar4 = sub_FFF64B10();
   }
   sub_FFF6522B((int)puVar4,cVar2 != '\0');
   piVar5 = sub_FFF64B1E();
   *(undefined4 *)(&PTR_DAT_fff8772c)[uVar1 * 0x12] = 0;
   *(undefined4 *)(&PTR_DAT_fff87734)[uVar1 * 0x12] = *(undefined4 *)(param_6 + 0x10);
   *(&PTR_DAT_fff87728)[uVar1 * 0x12] = 1;
   sub_FFF64AAD((&DAT_fff8771c)[uVar1 * 0x48]);
   if (*(&PTR_DAT_fff87720)[uVar1 * 0x12] != '\0') {
    *piVar5 = *piVar5 + 1;
   }
   pcVar3 = (&PTR_DAT_fff87750)[uVar1 * 0x12];
   iVar9 = -1;
   do {
    if (iVar9 == 0) break;
    cVar2 = *param_3;
    param_3 = param_3 + 1;
    *pcVar3 = cVar2;
    pcVar3 = pcVar3 + 1;
    iVar9 = iVar9 + -1;
   } while (cVar2 != '\0');
   local_1c = 0;
   uVar10 = 0xe3eb;
   sub_FFF1AEBA((byte *)&local_1c,(byte *)(param_5 + 2),6);
   local_1c = local_1c + (byte)*(&PTR_DAT_fff87720)[uVar1 * 0x12];
   uVar6 = sub_FFF63147((&DAT_fff87754)[uVar1 * 0x12],*(int *)(&PTR_DAT_fff87730)[uVar1 * 0x12],
             *(undefined4 *)(&PTR_DAT_fff87734)[uVar1 * 0x12],local_1c,
             CONCAT22(500,uVar10));
   *(int *)(&PTR_DAT_fff87730)[uVar1 * 0x12] = *(int *)(&PTR_DAT_fff87730)[uVar1 * 0x12] + 1;
   sub_FFF5EAF7(*(undefined4 *)(&PTR_DAT_fff87730)[uVar1 * 0x12],(short)uVar6);
  }
 }
 else {
  iVar8 = -0xc;
 }
 return iVar8;
}

/* @@ 0xFFF5E429 sub_FFF5E429 | 119B | ghidra | callers(1): sub_FFF5E4A0 */
void sub_FFF5E429(uint param_1,int param_2)
{
 int iVar1;
 uint uVar2;
 uint uVar3;
 int iVar4;
 int iVar5;
 ushort uVar6;
 uint uVar7;
 int local_c;
 local_c = 0;
 sub_FFF1AEBA((byte *)&local_c,(byte *)(param_2 + 2),6);
 uVar2 = param_1 & 0xff;
 uVar7 = local_c + (uint)(byte)*(&PTR_DAT_fff87720)[uVar2 * 0x12];
 if (uVar7 != *(uint *)((uint)*(ushort *)(&PTR_DAT_fff8773c)[uVar2 * 0x12] * 8 +
            (&DAT_fff87754)[uVar2 * 0x12] + 4)) {
  iVar5 = 0;
  if (*(int *)(&PTR_DAT_fff87730)[uVar2 * 0x12] != 0) {
   iVar4 = *(int *)(&PTR_DAT_fff87730)[uVar2 * 0x12] + -1;
   while( true ) {
    uVar6 = (ushort)iVar5;
    iVar5 = (int)(short)uVar6;
    iVar4 = (int)(short)iVar4;
    if (iVar4 < iVar5) break;
    uVar6 = (ushort)((iVar5 + iVar4) / 2);
    iVar1 = (int)(short)uVar6;
    uVar3 = *(uint *)(iVar1 * 8 + (&DAT_fff87754)[uVar2 * 0x12] + 4);
    if (uVar3 == uVar7) break;
    if (uVar3 < uVar7) {
     iVar5 = iVar1 + 1;
    }
    else {
     iVar4 = iVar1 + -1;
    }
   }
   *(ushort *)(&PTR_DAT_fff8773c)[uVar2 * 0x12] = uVar6;
  }
 }
 return;
}

/* @@ 0xFFF5E4A0 sub_FFF5E4A0 | 130B | ghidra | callers(1): sub_FFF63E27 */
int sub_FFF5E4A0(char *param_1,char *param_2,uint param_3,undefined1 *param_4)
{
 char cVar1;
 char *pcVar2;
 int iVar3;
 char *pcVar4;
 char acStack_80 [20];
 char acStack_6c [88];
 undefined1 auStack_14 [4];
 pcVar2 = acStack_80;
 if (param_2 != (char *)0x0) {
  iVar3 = -1;
  pcVar4 = param_2;
  do {
   if (iVar3 == 0) break;
   cVar1 = *pcVar4;
   pcVar4 = pcVar4 + 1;
   *pcVar2 = cVar1;
   pcVar2 = pcVar2 + 1;
   iVar3 = iVar3 + -1;
  } while (cVar1 != '\0');
 }
 iVar3 = sub_FFF5E522(auStack_14,(uint)(byte)(&DAT_fff9ce07)[param_3 & 0xff],0);
 if ((iVar3 == 0) &&
  (((param_2 == (char *)0x0 ||
   (((DAT_000116a4 != '\0' && (DAT_0000180c != 0x4b0)) ||
    (iVar3 = sub_FFF5E2CC(0,acStack_6c,acStack_80,param_1,(int)param_2,param_4), iVar3 == 0))))
   && ((param_2 != (char *)0x0 && (DAT_000116a4 != '\0')))))) {
  sub_FFF5E429(0,(int)acStack_80);
 }
 return iVar3;
}

/* @@ 0xFFF5E522 sub_FFF5E522 | 592B | ghidra | callers(7): sub_FFF5E4A0, sub_FFF5E91A, sub_FFF5EF90, sub_FFF6D3AB, sub_FFF6E71A | strings: C:\IC-7100; C:\IC-7100\Setting; C:\IC-7100\Voice; C:\IC-7100\Reply; C:\IC-7100\VoiceTx; C:\IC-7100\QsoLog; C:\IC-7100\RxLog; C:\IC-7100\Decode */
int sub_FFF5E522(undefined1 *param_1,uint param_2,uint param_3)
{
 char cVar1;
 undefined1 *puVar2;
 char *pcVar3;
 char *pcVar4;
 int iVar5;
 undefined1 *puVar6;
 undefined1 *extraout_R4;
 undefined4 *puVar7;
 undefined4 *extraout_R4_00;
 undefined4 *extraout_R4_01;
 undefined4 *extraout_R4_02;
 undefined4 *extraout_R4_03;
 undefined4 *extraout_R4_04;
 undefined4 *extraout_R4_05;
 undefined1 auStack_a0 [16];
 undefined4 local_90;
 char acStack_68 [88];
 sub_FFF0068C(0xb);
 puVar2 = auStack_a0;
 if ((param_3 & 0xff) == 0) {
  sub_FFF5CDFA(auStack_a0);
  puVar6 = extraout_R4;
 }
 else {
  DAT_0001161d = 0;
  DAT_0001161e = 0;
  DAT_0001161f = 0;
  DAT_00011620 = 0;
  DAT_00011689 = 1;
  DAT_000116a7 = 0;
  puVar6 = &DAT_000116a8;
  DAT_000116a8 = 0;
  for (iVar5 = 0x38; iVar5 != 0; iVar5 = iVar5 + -1) {
   *puVar2 = 0;
   puVar2 = puVar2 + 1;
  }
 }
 *param_1 = 0xff;
 pcVar3 = acStack_68;
 pcVar4 = "C:\\IC-7100";
 iVar5 = 0xb;
 do {
  if (iVar5 == 0) break;
  cVar1 = *pcVar4;
  pcVar4 = pcVar4 + 1;
  *pcVar3 = cVar1;
  pcVar3 = pcVar3 + 1;
  iVar5 = iVar5 + -1;
 } while (cVar1 != '\0');
 iVar5 = sub_FFF5D0F8(acStack_68,auStack_a0,iVar5,puVar6);
 if (iVar5 == 0) {
  iVar5 = 0;
 }
 else {
  iVar5 = sub_FFF5E2BC(acStack_68,auStack_a0);
  if (iVar5 != 0) goto LAB_fff5e767;
  *param_1 = 0;
 }
 puVar7 = &DAT_00001430;
 DAT_00001430 = local_90;
 if ((param_2 & 1) != 0) {
  pcVar3 = acStack_68;
  pcVar4 = "C:\\IC-7100\\Setting";
  iVar5 = 0x13;
  do {
   if (iVar5 == 0) break;
   cVar1 = *pcVar4;
   pcVar4 = pcVar4 + 1;
   *pcVar3 = cVar1;
   pcVar3 = pcVar3 + 1;
   iVar5 = iVar5 + -1;
  } while (cVar1 != '\0');
  iVar5 = sub_FFF5D0F8(acStack_68,auStack_a0,iVar5,&DAT_00001430);
  if (iVar5 == 0) {
   iVar5 = 0;
   puVar7 = extraout_R4_00;
  }
  else {
   iVar5 = sub_FFF5E2BC(acStack_68,auStack_a0);
   puVar7 = extraout_R4_01;
   if (iVar5 != 0) goto LAB_fff5e767;
  }
 }
 if ((param_2 & 2) != 0) {
  pcVar3 = acStack_68;
  pcVar4 = "C:\\IC-7100\\Voice";
  iVar5 = 0x11;
  do {
   if (iVar5 == 0) break;
   cVar1 = *pcVar4;
   pcVar4 = pcVar4 + 1;
   *pcVar3 = cVar1;
   pcVar3 = pcVar3 + 1;
   iVar5 = iVar5 + -1;
  } while (cVar1 != '\0');
  iVar5 = sub_FFF5D0F8(acStack_68,auStack_a0,iVar5,puVar7);
  if (iVar5 == 0) {
   iVar5 = 0;
  }
  else {
   iVar5 = sub_FFF5E2BC(acStack_68,auStack_a0);
   if (iVar5 != 0) goto LAB_fff5e767;
   if ((param_3 & 0xff) == 0) {
    DAT_00001808 = 0;
   }
   sub_FFF64ADB('\0');
  }
  puVar7 = &DAT_00001438;
  DAT_00001438 = local_90;
 }
 if ((param_2 & 4) != 0) {
  pcVar3 = acStack_68;
  pcVar4 = "C:\\IC-7100\\Reply";
  iVar5 = 0x11;
  do {
   if (iVar5 == 0) break;
   cVar1 = *pcVar4;
   pcVar4 = pcVar4 + 1;
   *pcVar3 = cVar1;
   pcVar3 = pcVar3 + 1;
   iVar5 = iVar5 + -1;
  } while (cVar1 != '\0');
  iVar5 = sub_FFF5D0F8(acStack_68,auStack_a0,iVar5,puVar7);
  if (iVar5 == 0) {
   iVar5 = 0;
   puVar7 = extraout_R4_02;
  }
  else {
   iVar5 = sub_FFF5E2BC(acStack_68,auStack_a0);
   puVar7 = extraout_R4_03;
   if (iVar5 != 0) goto LAB_fff5e767;
  }
 }
 if ((param_2 & 0x10) != 0) {
  pcVar3 = acStack_68;
  pcVar4 = "C:\\IC-7100\\VoiceTx";
  iVar5 = 0x13;
  do {
   if (iVar5 == 0) break;
   cVar1 = *pcVar4;
   pcVar4 = pcVar4 + 1;
   *pcVar3 = cVar1;
   pcVar3 = pcVar3 + 1;
   iVar5 = iVar5 + -1;
  } while (cVar1 != '\0');
  iVar5 = sub_FFF5D0F8(acStack_68,auStack_a0,iVar5,puVar7);
  if (iVar5 == 0) {
   iVar5 = 0;
   puVar7 = extraout_R4_04;
  }
  else {
   iVar5 = sub_FFF5E2BC(acStack_68,auStack_a0);
   puVar7 = extraout_R4_05;
   if (iVar5 != 0) goto LAB_fff5e767;
  }
 }
 if ((param_2 & 0x40) != 0) {
  pcVar3 = acStack_68;
  pcVar4 = "C:\\IC-7100\\QsoLog";
  iVar5 = 0x12;
  do {
   if (iVar5 == 0) break;
   cVar1 = *pcVar4;
   pcVar4 = pcVar4 + 1;
   *pcVar3 = cVar1;
   pcVar3 = pcVar3 + 1;
   iVar5 = iVar5 + -1;
  } while (cVar1 != '\0');
  iVar5 = sub_FFF5D0F8(acStack_68,auStack_a0,iVar5,puVar7);
  if (iVar5 == 0) {
   iVar5 = 0;
  }
  else {
   iVar5 = sub_FFF5E2BC(acStack_68,auStack_a0);
   if (iVar5 != 0) goto LAB_fff5e767;
  }
  puVar7 = &DAT_00001444;
  DAT_00001444 = local_90;
 }
 if ((param_2 & 0x80) != 0) {
  pcVar3 = acStack_68;
  pcVar4 = "C:\\IC-7100\\RxLog";
  iVar5 = 0x11;
  do {
   if (iVar5 == 0) break;
   cVar1 = *pcVar4;
   pcVar4 = pcVar4 + 1;
   *pcVar3 = cVar1;
   pcVar3 = pcVar3 + 1;
   iVar5 = iVar5 + -1;
  } while (cVar1 != '\0');
  iVar5 = sub_FFF5D0F8(acStack_68,auStack_a0,iVar5,puVar7);
  if (iVar5 == 0) {
   iVar5 = 0;
  }
  else {
   iVar5 = sub_FFF5E2BC(acStack_68,auStack_a0);
   if (iVar5 != 0) goto LAB_fff5e767;
  }
  puVar7 = &DAT_00001440;
  DAT_00001440 = local_90;
 }
 if ((param_2 & 8) != 0) {
  pcVar3 = acStack_68;
  pcVar4 = "C:\\IC-7100\\Decode";
  iVar5 = 0x12;
  do {
   if (iVar5 == 0) break;
   cVar1 = *pcVar4;
   pcVar4 = pcVar4 + 1;
   *pcVar3 = cVar1;
   pcVar3 = pcVar3 + 1;
   iVar5 = iVar5 + -1;
  } while (cVar1 != '\0');
  iVar5 = sub_FFF5D0F8(acStack_68,auStack_a0,iVar5,puVar7);
  if ((iVar5 == 0) || (iVar5 = sub_FFF5E2BC(acStack_68,auStack_a0), iVar5 == 0)) {
   DAT_00001448 = local_90;
   pcVar3 = acStack_68;
   pcVar4 = "C:\\IC-7100\\Decode\\Rtty";
   iVar5 = 0x17;
   do {
    if (iVar5 == 0) break;
    cVar1 = *pcVar4;
    pcVar4 = pcVar4 + 1;
    *pcVar3 = cVar1;
    pcVar3 = pcVar3 + 1;
    iVar5 = iVar5 + -1;
   } while (cVar1 != '\0');
   iVar5 = sub_FFF5D0F8(acStack_68,auStack_a0,iVar5,&DAT_00001448);
   if (iVar5 == 0) {
    iVar5 = 0;
   }
   else {
    iVar5 = sub_FFF5E2BC(acStack_68,auStack_a0);
    if (iVar5 != 0) goto LAB_fff5e767;
   }
   DAT_0000144c = local_90;
  }
 }
LAB_fff5e767:
 sub_FFF00650(0xb);
 return iVar5;
}

/* @@ 0xFFF5E772 sub_FFF5E772 | 105B | ghidra | callers(5): sub_FFF5E93F, sub_FFF5E95A, sub_FFF5EED2, sub_FFF5F2D9, sub_FFF5F6C0 | strings: sd0a */
int sub_FFF5E772(void)
{
 char cVar1;
 char cVar2;
 char *pcVar3;
 uint uVar4;
 char *pcVar5;
 undefined1 *puVar6;
 int iVar7;
 int iVar8;
 bool bVar9;
 char acStack_94 [8];
 undefined1 auStack_8c [4];
 undefined1 auStack_88 [12];
 char acStack_7c [72];
 uint local_34;
 int local_30;
 int local_28;
 pcVar3 = acStack_94;
 puVar6 = &aSd0a_0;
 for (iVar7 = 5; iVar7 != 0; iVar7 = iVar7 + -1) {
  *pcVar3 = *puVar6;
  pcVar3 = pcVar3 + 1;
  puVar6 = puVar6 + 1;
 }
 uVar4 = sub_FFF616A6(1,auStack_88,auStack_8c);
 iVar7 = sub_FFF5CF5E(uVar4,'D');
 pcVar3 = acStack_94;
 if (iVar7 == 0) {
  pcVar5 = acStack_7c;
  bVar9 = pcVar5 == (char *)0x0;
  iVar8 = -1;
  while (iVar8 != 0) {
   cVar1 = *pcVar5;
   cVar2 = *pcVar3;
   pcVar5 = pcVar5 + 1;
   pcVar3 = pcVar3 + 1;
   iVar8 = iVar8 + -1;
   bVar9 = cVar1 == cVar2;
   if ((cVar1 != cVar2) || (cVar1 == '\0')) break;
  }
  if (bVar9) {
   iVar7 = sub_FFF5DB66(local_30,local_34);
   DAT_00001420 = sub_FFF5DB66(local_28,local_34);
   if (iVar7 == 0) {
    return 0;
   }
   DAT_00001424 = iVar7;
   return 0;
  }
 }
 DAT_00001424 = 1;
 DAT_00001420 = 0;
 return iVar7;
}

/* @@ 0xFFF5E7DB sub_FFF5E7DB | 74B | ghidra | callers(1): sub_FFF5F6C0 */
int sub_FFF5E7DB(void)
{
 uint uVar1;
 int iVar2;
 char cVar3;
 undefined1 auStack_3c [12];
 undefined4 local_30;
 undefined4 local_4;
 sub_FFF5CDFA(auStack_3c);
 local_30 = DAT_00001510;
 uVar1 = sub_FFF61566(&DAT_0001163b,0,&local_4,auStack_3c);
 iVar2 = sub_FFF5CF0D(uVar1);
 cVar3 = (char)iVar2;
 if (cVar3 == '\0') {
  sub_FFF61CBE(local_4,DAT_00001514,0);
  uVar1 = sub_FFF6158E(local_4,0);
  iVar2 = sub_FFF5CF0D(uVar1);
  cVar3 = (char)iVar2;
 }
 return (int)cVar3;
}

/* @@ 0xFFF5E825 sub_FFF5E825 | 148B | ghidra | callers(1): sub_FFF5F6C0 */
int sub_FFF5E825(void)
{
 byte bVar1;
 int iVar2;
 undefined1 *puVar3;
 undefined1 *puVar4;
 undefined1 *puVar5;
 int iVar6;
 int iVar7;
 int iVar8;
 int iVar9;
 if (DAT_00006938 == 0) {
  bVar1 = DAT_00011686;
 }
 else {
  bVar1 = DAT_00011687;
 }
 iVar2 = sub_FFF5D22B(&DAT_0001163b,(uint)bVar1);
 if (iVar2 == 0) {
  iVar8 = 4;
  iVar7 = 0;
  do {
   sub_FFF5DB7D((int)(&DAT_00001360 + iVar7),0xf);
   iVar7 = iVar7 + 0x30;
   iVar8 = iVar8 + -1;
  } while (iVar8 != 0);
  iVar7 = 0;
  iVar8 = 0;
  sub_FFF35CF7();
  iVar9 = 4;
  puVar4 = &DAT_000115c6;
  do {
   puVar3 = &DAT_000115b2 + iVar8;
   puVar5 = &DAT_00001360 + iVar7;
   for (iVar6 = 0x14; iVar6 != 0; iVar6 = iVar6 + -1) {
    *puVar3 = *puVar5;
    puVar3 = puVar3 + 1;
    puVar5 = puVar5 + 1;
   }
   iVar8 = iVar8 + 0x15;
   puVar3 = &DAT_00001374 + iVar7;
   iVar7 = iVar7 + 0x30;
   *puVar4 = *puVar3;
   puVar4 = puVar4 + 0x15;
   iVar9 = iVar9 + -1;
  } while (iVar9 != 0);
  sub_FFF35D14();
 }
 else {
  puVar4 = &DAT_000115b2;
  for (iVar7 = 0x54; iVar7 != 0; iVar7 = iVar7 + -1) {
   *puVar4 = 0;
   puVar4 = puVar4 + 1;
  }
 }
 return iVar2;
}

