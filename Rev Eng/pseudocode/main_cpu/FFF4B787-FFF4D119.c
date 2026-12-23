/* @@ 0xFFF4B787 sub_FFF4B787 | 158B | ghidra | callers(2): sub_FFF37ADE, sub_FFF380F5 | strings: CQCQCQ   */
undefined4 sub_FFF4B787(char param_1)
{
 int iVar1;
 if (param_1 == '\0') {
  iVar1 = sub_FFF7B5FB(&DAT_000039c9,"CQCQCQ  ",8);
  if (iVar1 == 0) {
   return 1;
  }
  iVar1 = sub_FFF7B5FB(&DAT_000039c9,"        ",8);
  if (iVar1 == 0) {
   return 1;
  }
  if (DAT_000039c9 == '/') {
   return 1;
  }
  if ((DAT_000039c8 & 7) == 1) {
   return 1;
  }
  if ((DAT_000039c8 & 7) == 2) {
   return 1;
  }
 }
 else {
  if (param_1 != '\x01') {
   return 1;
  }
  iVar1 = sub_FFF7B5FB(&DAT_000039e5,"CQCQCQ  ",8);
  if (iVar1 == 0) {
   return 1;
  }
  iVar1 = sub_FFF7B5FB(&DAT_000039e5,"        ",8);
  if (iVar1 == 0) {
   return 1;
  }
  if (DAT_000039e5 == '/') {
   return 1;
  }
  iVar1 = sub_FFF7B5FB(&DAT_000039e5,&DAT_0000ea22,7);
  if (iVar1 == 0) {
   return 1;
  }
 }
 return 0;
}

/* @@ 0xFFF4B825 sub_FFF4B825 | 155B | ghidra | callers(0):  */
undefined4 sub_FFF4B825(char param_1)
{
 int iVar1;
 undefined1 uVar2;
 undefined1 *puVar3;
 if (param_1 == '\x01') {
  puVar3 = &DAT_000039e5;
 }
 else {
  puVar3 = &DAT_000039c9;
 }
 sub_FFF3A18B();
 iVar1 = sub_FFF36DD6();
 if (iVar1 != 0) {
  sub_FFF36D10();
 }
 if (DAT_0000bf33 == '\0') {
  uVar2 = 0;
  if (((DAT_000039c8 & 7) == 1) || ((DAT_000039c8 & 7) == 2)) {
   uVar2 = 1;
  }
  sub_FFF56CE8(puVar3,&DAT_000039d5,&DAT_000039dd,DAT_000039f8,
        (uint)CONCAT12(param_1 == '\x01',CONCAT11((DAT_000039c8 & 0x40) != 0,uVar2)) << 8);
 }
 else {
  if ((DAT_0000d5a8 & 0x40) == 0) {
   sub_FFF4CB2B('\x01');
  }
  sub_FFF56CAC(puVar3,'\0');
 }
 sub_FFF373DE();
 sub_FFF3C2D6();
 return 3;
}

/* @@ 0xFFF4B8C0 sub_FFF4B8C0 | 270B | ghidra | callers(2): sub_FFF4B9CE, sub_FFF4B9F6 | strings: CQCQCQ   */
undefined4 sub_FFF4B8C0(char param_1,char param_2)
{
 byte bVar1;
 int iVar2;
 bVar1 = DAT_000034a2;
 if (param_2 == '\0') {
  iVar2 = sub_FFF7B5FB(&DAT_000034a6,"CQCQCQ  ",8);
  if (iVar2 == 0) {
   return 1;
  }
  iVar2 = sub_FFF7B5FB(&DAT_000034a6,"        ",8);
  if (iVar2 == 0) {
   return 1;
  }
  if (DAT_000034ad == 'G') {
   return 1;
  }
  if (DAT_000034a6 == '/') {
   return 1;
  }
  if (((bVar1 & 7) != 1) && ((bVar1 & 7) != 2)) {
LAB_fff4b965:
   if (param_1 == '\0') {
    return 1;
   }
   return 0;
  }
 }
 else if (param_2 == '\x01') {
  iVar2 = sub_FFF7B5FB(&DAT_000034c2,"CQCQCQ  ",8);
  if (iVar2 == 0) {
   return 1;
  }
  iVar2 = sub_FFF7B5FB(&DAT_000034c2,"        ",8);
  if (iVar2 == 0) {
   return 1;
  }
  if (DAT_000034c2 != '/') goto LAB_fff4b965;
 }
 else if (param_2 == '\x02') {
  iVar2 = sub_FFF7B5FB(&DAT_000034b2,"        ",8);
  if (iVar2 == 0) {
   return 1;
  }
  if (DAT_000034b9 == 'G') {
   return 1;
  }
  iVar2 = sub_FFF7B5FB(&DAT_000034b2,&DAT_000034ba,8);
  if (iVar2 == 0) {
   return 1;
  }
 }
 else {
  if (param_2 != '\x03') {
   return 1;
  }
  iVar2 = sub_FFF7B5FB(&DAT_000034ba,"        ",8);
  if (iVar2 == 0) {
   return 1;
  }
  if (DAT_000034c1 == 'G') {
   return 1;
  }
 }
 if (param_1 == '\0') {
  return 0;
 }
 return 1;
}

/* @@ 0xFFF4B9CE sub_FFF4B9CE | 40B | ghidra | callers(2): sub_FFF37ADE, sub_FFF381E3 */
undefined4 sub_FFF4B9CE(char param_1)
{
 undefined4 uVar1;
 if (DAT_0000d61c == '\0') {
  if ((param_1 != '\0') && (param_1 != '\x01')) {
   return 1;
  }
 }
 else if ((param_1 != '\x02') && (param_1 != '\x03')) {
  return 1;
 }
 uVar1 = sub_FFF4B8C0('\0',param_1);
 return uVar1;
}

/* @@ 0xFFF4B9F6 sub_FFF4B9F6 | 9B | ghidra | callers(2): sub_FFF37ADE, sub_FFF382CC */
undefined4 sub_FFF4B9F6(char param_1)
{
 undefined4 uVar1;
 uVar1 = sub_FFF4B8C0('\x01',param_1);
 return uVar1;
}

/* @@ 0xFFF4B9FF sub_FFF4B9FF | 413B | ghidra | callers(2): sub_FFF381E9, sub_FFF381F7 */
undefined4 sub_FFF4B9FF(char param_1,char param_2)
{
 char cVar1;
 undefined4 uVar2;
 bool bVar4;
 byte bVar5;
 undefined1 *puVar3;
 undefined1 *puVar6;
 int iVar7;
 undefined *puVar8;
 undefined1 auStack_20 [8];
 undefined1 auStack_18 [7];
 undefined1 local_11;
 byte local_10;
 if (param_1 == '\x01') {
  uVar2 = sub_FFF4F9C0();
  cVar1 = (char)((uint)uVar2 >> 0x18);
 }
 else if (param_1 == '\x02') {
  uVar2 = sub_FFF4F9C9();
  cVar1 = (char)((uint)uVar2 >> 0x18);
 }
 else if (param_1 == '\x03') {
  uVar2 = sub_FFF4F9D2();
  cVar1 = (char)((uint)uVar2 >> 0x18);
 }
 else {
  uVar2 = sub_FFF4F9B7();
  cVar1 = (char)((uint)uVar2 >> 0x18);
 }
 bVar4 = sub_FFF522D2();
 if (!bVar4) {
  if (param_2 == '\0') {
   return 2;
  }
  bVar5 = 3;
LAB_fff4ba54:
  sub_FFF10FAE(bVar5,'\x01',0);
  return 2;
 }
 if (cVar1 == '\x02') {
  if (param_2 == '\0') {
   return 2;
  }
  bVar5 = 2;
  goto LAB_fff4ba54;
 }
 if (param_2 == '\0') {
  return 1;
 }
 local_10 = DAT_000034a2;
 if (param_1 == '\x01') {
  sub_FFF57AB7(auStack_20,&DAT_000034c2);
  puVar3 = auStack_18;
  puVar6 = auStack_20;
  for (iVar7 = 8; iVar7 != 0; iVar7 = iVar7 + -1) {
   *puVar3 = *puVar6;
   puVar3 = puVar3 + 1;
   puVar6 = puVar6 + 1;
  }
LAB_fff4bb59:
  local_11 = 0x47;
 }
 else {
  if (param_1 != '\x02') {
   puVar3 = auStack_20;
   if (param_1 == '\x03') {
    puVar6 = &DAT_000034ba;
    for (iVar7 = 8; iVar7 != 0; iVar7 = iVar7 + -1) {
     *puVar3 = *puVar6;
     puVar3 = puVar3 + 1;
     puVar6 = puVar6 + 1;
    }
    bVar4 = (local_10 & 0x40) != 0;
    if ((bVar4) || (puVar3 = &DAT_000034b2, DAT_000034b9 != 'G')) {
     puVar3 = auStack_18;
     puVar6 = auStack_20;
     for (iVar7 = 8; iVar7 != 0; iVar7 = iVar7 + -1) {
      *puVar3 = *puVar6;
      puVar3 = puVar3 + 1;
      puVar6 = puVar6 + 1;
     }
     local_11 = 0x47;
    }
    else {
     puVar6 = auStack_18;
     for (iVar7 = 8; iVar7 != 0; iVar7 = iVar7 + -1) {
      *puVar6 = *puVar3;
      puVar6 = puVar6 + 1;
      puVar3 = puVar3 + 1;
     }
    }
    if (bVar4) goto LAB_fff4bb5c;
   }
   else {
    puVar6 = &DAT_000034a6;
    for (iVar7 = 8; iVar7 != 0; iVar7 = iVar7 + -1) {
     *puVar3 = *puVar6;
     puVar3 = puVar3 + 1;
     puVar6 = puVar6 + 1;
    }
    iVar7 = sub_FFF7B5FB(&DAT_000034a6,&DAT_000034ba,8);
    if ((iVar7 != 0) &&
     (((iVar7 = sub_FFF7B5FB(&DAT_000034a6,&DAT_000034ba,7), iVar7 != 0 ||
      ((DAT_000034ad != 'A' && (DAT_000034ad != ' ')))) ||
      ((DAT_000034c1 != 'A' && (DAT_000034c1 != ' ')))))) {
     puVar3 = auStack_18;
     puVar6 = auStack_20;
     for (iVar7 = 8; iVar7 != 0; iVar7 = iVar7 + -1) {
      *puVar3 = *puVar6;
      puVar3 = puVar3 + 1;
      puVar6 = puVar6 + 1;
     }
     goto LAB_fff4bb59;
    }
    puVar6 = &DAT_000034b2;
    puVar3 = auStack_18;
    if (DAT_000034b9 == 'G') {
     for (iVar7 = 8; iVar7 != 0; iVar7 = iVar7 + -1) {
      *puVar3 = *puVar6;
      puVar3 = puVar3 + 1;
      puVar6 = puVar6 + 1;
     }
    }
    else {
     puVar6 = auStack_20;
     for (iVar7 = 8; iVar7 != 0; iVar7 = iVar7 + -1) {
      *puVar3 = *puVar6;
      puVar3 = puVar3 + 1;
      puVar6 = puVar6 + 1;
     }
     local_11 = 0x47;
    }
   }
   puVar8 = DAT_000034ca;
   goto LAB_fff4bb87;
  }
  puVar3 = auStack_20;
  puVar6 = &DAT_000034b2;
  for (iVar7 = 8; iVar7 != 0; iVar7 = iVar7 + -1) {
   *puVar3 = *puVar6;
   puVar3 = puVar3 + 1;
   puVar6 = puVar6 + 1;
  }
  if (((local_10 & 0x40) == 0) || (puVar3 = &DAT_000034ba, DAT_000034c1 != 'G')) {
   puVar3 = auStack_18;
   puVar6 = auStack_20;
   for (iVar7 = 8; iVar7 != 0; iVar7 = iVar7 + -1) {
    *puVar3 = *puVar6;
    puVar3 = puVar3 + 1;
    puVar6 = puVar6 + 1;
   }
   goto LAB_fff4bb59;
  }
  puVar6 = auStack_18;
  for (iVar7 = 8; iVar7 != 0; iVar7 = iVar7 + -1) {
   *puVar6 = *puVar3;
   puVar6 = puVar6 + 1;
   puVar3 = puVar3 + 1;
  }
 }
LAB_fff4bb5c:
 puVar8 = (undefined *)0x0;
LAB_fff4bb87:
 sub_FFF51217(auStack_20,auStack_18,puVar8,7);
 sub_FFF373DE();
 return 1;
}

/* @@ 0xFFF4BB9C sub_FFF4BB9C | 127B | ghidra | callers(2): sub_FFF382D2, sub_FFF382E0 */
undefined4 sub_FFF4BB9C(char param_1,char param_2)
{
 bool bVar1;
 byte bVar2;
 undefined1 *puVar3;
 uint local_1c;
 undefined1 auStack_18 [7];
 char local_11;
 if (param_1 == '\x01') {
  local_1c = sub_FFF4F9C0();
  puVar3 = &DAT_000034c2;
 }
 else {
  local_1c = sub_FFF4F9B7();
  puVar3 = &DAT_000034a6;
 }
 if (local_1c._0_1_ == '\x01') {
  sub_FFF5AE35(auStack_18,local_1c & 0xff);
 }
 bVar1 = sub_FFF53F50();
 if (bVar1) {
  if ((local_1c._0_1_ != '\x01') || (puVar3[7] != local_11)) {
   if (param_2 == '\0') {
    return 1;
   }
   sub_FFF53BCF(puVar3,3);
   sub_FFF373DE();
   return 1;
  }
  if (param_2 == '\0') {
   return 2;
  }
  bVar2 = 2;
 }
 else {
  if (param_2 == '\0') {
   return 2;
  }
  bVar2 = 3;
 }
 sub_FFF10FAE(bVar2,'\x01',0);
 return 2;
}

/* @@ 0xFFF4BC1B sub_FFF4BC1B | 18B | ghidra | callers(3): sub_FFF381F7, sub_FFF382E0, sub_FFF4B548 */
bool sub_FFF4BC1B(void)
{
 return (DAT_0000d665 & 0xf0) != 0;
}

/* @@ 0xFFF4BC2D sub_FFF4BC2D | 21B | ghidra | callers(1): sub_FFF57EA9 */
undefined4 sub_FFF4BC2D(void)
{
 undefined4 uVar1;
 uVar1 = 0;
 if ((DAT_0000c0d9 == 0x8b) || (DAT_0000c0d9 == 0x8c)) {
  uVar1 = 1;
 }
 return uVar1;
}

/* @@ 0xFFF4BC42 sub_FFF4BC42 | 6B | ghidra | callers(1): sub_FFF3B3EA */
bool sub_FFF4BC42(void)
{
 bool bVar1;
 bVar1 = sub_FFF4C9CA('\0');
 return bVar1;
}

/* @@ 0xFFF4BC48 sub_FFF4BC48 | 238B | ghidra | callers(1): sub_FFF3B4A0 | strings:                     @ */
void sub_FFF4BC48(char *param_1,char *param_2)
{
 bool bVar4;
 short sVar2;
 int iVar1;
 short sVar3;
 short sVar5;
 char acStack_1c [7];
 char local_15;
 DAT_00003a90 = DAT_00003a90 & 0x8f;
 DAT_00003a8e = -1;
 sVar5 = 1;
 if (*param_1 == '\x03') {
  DAT_00003a90 = DAT_00003a90 | 0x10;
  sub_FFF57B6D(acStack_1c,&DAT_0000d5d7);
  iVar1 = sub_FFF7B5FB(acStack_1c,&DAT_fff9cd0c,8);
  if (iVar1 != 0) {
   DAT_00003a90 = DAT_00003a90 | 0x40;
   sVar5 = 2;
  }
 }
 else {
  DAT_00003a8e = sub_FFF58E39((uint)*(ushort *)(param_1 + 2));
  if (DAT_00003a8e != -1) {
   bVar4 = sub_FFF58D65((uint)*(ushort *)(param_1 + 2));
   sVar5 = 1;
   if (bVar4) {
    DAT_00003a90 = DAT_00003a90 | 0x40;
    sVar5 = 2;
   }
   sVar2 = sub_FFF4BD9F();
   if (1 < sVar2) {
    DAT_00003a90 = DAT_00003a90 | 0x20;
    sVar5 = sVar5 + sVar2;
   }
  }
 }
 DAT_00003a88 = 0;
 sub_FFF57B6D(acStack_1c,&DAT_0000d5de);
 iVar1 = sub_FFF7B5FB(acStack_1c,&DAT_fff9cd0c,8);
 sVar2 = DAT_00003a8e;
 if ((iVar1 != 0) && ((DAT_00003a90 & 0x40) != 0)) {
  DAT_00003a88 = 1;
 }
 if ((((local_15 != 'G') && (*param_2 != '\x03')) && (DAT_00003a8e != -1)) &&
  (sVar3 = sub_FFF58E39((uint)*(ushort *)(param_2 + 2)), sVar2 == sVar3)) {
  sVar2 = *(short *)(param_2 + 2);
  iVar1 = sub_FFF4BD5F(sVar2 + 2U);
  if (iVar1 == 0) {
   DAT_00003a88 = sVar2 + 2U;
  }
  else {
   DAT_00003a88 = 0;
  }
 }
 DAT_00003a8a = sVar5;
 sub_FFF4BDD6(0x39fe,(uint)DAT_00003a88);
 sub_FFF4BE64();
 return;
}

/* @@ 0xFFF4BD36 sub_FFF4BD36 | 19B | ghidra | callers(1): sub_FFF2B8AD */
void sub_FFF4BD36(short param_1)
{
 short sVar1;
 sVar1 = sub_FFF4BE3F(param_1);
 sub_FFF4BDD6(0x39fe,(int)sVar1);
 sub_FFF4BE64();
 return;
}

/* @@ 0xFFF4BD49 sub_FFF4BD49 | 70B | ghidra | callers(2): sub_FFF3B4ED, sub_FFF4BD5A */
void sub_FFF4BD49(void)
{
 sub_FFF4BF8A(((int)(uint)DAT_0000c798 >> 2) << 2);
 return;
}

/* @@ 0xFFF4BD5A sub_FFF4BD5A | 58B | ghidra | callers(3): sub_FFF2B8AD, sub_FFF4C0BF, sub_FFF4C291 */
void sub_FFF4BD5A(uint param_1)
{
 sub_FFF4BF8A(param_1 & 0xffff);
 return;
}

/* @@ 0xFFF4BD5F sub_FFF4BD5F | 64B | ghidra | callers(4): sub_FFF4BC48, sub_FFF4BDD6, sub_FFF4BE1B, sub_FFF4BE3F */
undefined4 sub_FFF4BD5F(short param_1)
{
 short sVar1;
 short sVar2;
 bool bVar3;
 sVar1 = DAT_00003a8e;
 if (param_1 != 0) {
  if (param_1 == 1) {
   if ((DAT_00003a90 & 0x40) == 0) {
    return 1;
   }
  }
  else {
   if ((DAT_00003a90 & 0x20) == 0) {
    return 1;
   }
   sVar2 = sub_FFF58E39((uint)(ushort)(param_1 - 2));
   if (sVar1 != sVar2) {
    return 1;
   }
   bVar3 = sub_FFF58D7D((uint)(ushort)(param_1 - 2));
   if (bVar3) {
    return 1;
   }
  }
 }
 return 0;
}

/* @@ 0xFFF4BD9F sub_FFF4BD9F | 55B | ghidra | callers(1): sub_FFF4BC48 */
short sub_FFF4BD9F(void)
{
 short sVar1;
 ushort uVar2;
 short sVar3;
 bool bVar4;
 short sVar5;
 uint uVar6;
 uVar2 = sub_FFF58C53();
 sVar5 = 0;
 for (uVar6 = 0; sVar1 = DAT_00003a8e, (int)uVar6 < (int)(uint)uVar2; uVar6 = uVar6 + 1) {
  sVar3 = sub_FFF58E39(uVar6);
  if ((sVar1 == sVar3) && (bVar4 = sub_FFF58D7D(uVar6), !bVar4)) {
   sVar5 = sVar5 + 1;
  }
 }
 return sVar5;
}

/* @@ 0xFFF4BDD6 sub_FFF4BDD6 | 69B | ghidra | callers(2): sub_FFF4BC48, sub_FFF4BD36 */
void sub_FFF4BDD6(int param_1,uint param_2)
{
 ushort uVar2;
 int iVar1;
 uint uVar3;
 uint uVar4;
 uint uVar5;
 uVar2 = sub_FFF58C53();
 uVar4 = 0;
 do {
  uVar3 = 0;
  uVar5 = 0;
  do {
   if (uVar2 + 2 < (uVar4 & 0xffff)) {
    *(undefined2 *)(param_1 + uVar3 * 2) = 0xffff;
LAB_fff4be06:
    uVar3 = uVar3 + 1 & 0xffff;
    uVar5 = uVar3;
   }
   else {
    iVar1 = sub_FFF4BD5F((short)uVar4);
    if (iVar1 == 0) {
     *(short *)(param_1 + uVar3 * 2) = (short)uVar4;
     goto LAB_fff4be06;
    }
   }
   uVar4 = (uVar4 & 0xffff) + 1;
  } while (uVar5 < 4);
  uVar4 = uVar4 & 0xffff;
  if ((param_2 & 0xffff) < uVar4) {
   return;
  }
 } while( true );
}

/* @@ 0xFFF4BE1B sub_FFF4BE1B | 36B | ghidra | callers(1): sub_FFF3B4A0 */
short sub_FFF4BE1B(short param_1)
{
 int iVar1;
 short sVar2;
 bool bVar3;
 sVar2 = 0;
 do {
  iVar1 = sub_FFF4BD5F(param_1);
  if (iVar1 == 0) {
   sVar2 = sVar2 + 1;
  }
  bVar3 = param_1 != 0;
  param_1 = param_1 + -1;
 } while (bVar3);
 if (sVar2 == 0) {
  sVar2 = 0;
 }
 else {
  sVar2 = sVar2 + -1;
 }
 return sVar2;
}

/* @@ 0xFFF4BE3F sub_FFF4BE3F | 37B | ghidra | callers(1): sub_FFF4BD36 */
short sub_FFF4BE3F(short param_1)
{
 int iVar1;
 short sVar2;
 short sVar3;
 short sVar4;
 sVar2 = param_1 + 1;
 sVar4 = 0;
 do {
  sVar3 = sVar4;
  iVar1 = sub_FFF4BD5F(sVar3);
  if (iVar1 == 0) {
   sVar2 = sVar2 + -1;
  }
  sVar4 = sVar3 + 1;
 } while (sVar2 != 0);
 if (sVar4 != 0) {
  sVar4 = sVar3;
 }
 return sVar4;
}

/* @@ 0xFFF4BE64 sub_FFF4BE64 | 214B | ghidra | callers(2): sub_FFF4BC48, sub_FFF4BD36 | strings: GW               */
void sub_FFF4BE64(void)
{
 char *pcVar1;
 undefined1 *puVar2;
 char *pcVar3;
 int iVar4;
 ushort uVar5;
 ushort *puVar6;
 char *pcVar7;
 char *pcVar8;
 ushort *puVar9;
 undefined1 *puVar10;
 int iVar11;
 sub_FFF3E934();
 sub_FFF3EA12();
 iVar11 = 4;
 puVar9 = &DAT_000039fe;
 pcVar7 = &DAT_00003a06;
 pcVar8 = &DAT_00003a46;
 puVar10 = &DAT_00003a66;
 puVar6 = &DAT_000008fc;
 do {
  uVar5 = *puVar9;
  if (uVar5 == 0xffff) {
   uVar5 = 0xffff;
  }
  else {
   if (uVar5 == 0) {
    pcVar1 = pcVar7;
    for (iVar4 = 0x10; iVar4 != 0; iVar4 = iVar4 + -1) {
     *pcVar1 = ' ';
     pcVar1 = pcVar1 + 1;
    }
    pcVar1 = pcVar8;
    for (iVar4 = 8; iVar4 != 0; iVar4 = iVar4 + -1) {
     *pcVar1 = ' ';
     pcVar1 = pcVar1 + 1;
    }
    puVar2 = puVar10;
    for (iVar4 = 8; iVar4 != 0; iVar4 = iVar4 + -1) {
     *puVar2 = 0x20;
     puVar2 = puVar2 + 1;
    }
   }
   else if (uVar5 == 1) {
    pcVar3 = "GW              ";
    pcVar1 = pcVar7;
    for (iVar4 = 0x10; iVar4 != 0; iVar4 = iVar4 + -1) {
     *pcVar1 = *pcVar3;
     pcVar1 = pcVar1 + 1;
     pcVar3 = pcVar3 + 1;
    }
    puVar2 = puVar10;
    for (iVar4 = 8; iVar4 != 0; iVar4 = iVar4 + -1) {
     *puVar2 = 0x20;
     puVar2 = puVar2 + 1;
    }
    if ((DAT_00003a90 & 0x10) == 0) {
     sub_FFF59742(pcVar8,DAT_00003a8e);
    }
    else {
     sub_FFF57B6D(pcVar8,&DAT_0000d5d7);
     pcVar8[7] = 'G';
    }
   }
   else {
    sub_FFF58E4E(pcVar7,(uint)(ushort)(uVar5 - 2));
    sub_FFF58EA6(pcVar8,*puVar9 - 2 & 0xffff);
    sub_FFF58E7A(puVar10,*puVar9 - 2);
   }
   uVar5 = *puVar9;
  }
  *puVar6 = uVar5;
  puVar10 = puVar10 + 8;
  pcVar8 = pcVar8 + 8;
  pcVar7 = pcVar7 + 0x10;
  puVar9 = puVar9 + 1;
  iVar11 = iVar11 + -1;
  puVar6 = puVar6 + 1;
 } while (iVar11 != 0);
 return;
}

/* @@ 0xFFF4BF3A sub_FFF4BF3A | 80B | ghidra | callers(1): sub_FFF2F770 */
void sub_FFF4BF3A(void)
{
 undefined1 *puVar1;
 undefined1 *puVar2;
 int iVar3;
 undefined4 *puVar4;
 puVar1 = &DAT_00000904;
 puVar2 = &DAT_00003a06;
 for (iVar3 = 0x40; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = puVar2 + 1;
 }
 puVar1 = &DAT_00000944;
 puVar2 = &DAT_00003a46;
 for (iVar3 = 0x20; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = puVar2 + 1;
 }
 puVar1 = &DAT_00000978;
 puVar2 = &DAT_00003a66;
 for (iVar3 = 0x20; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = puVar2 + 1;
 }
 iVar3 = 4;
 puVar1 = &DAT_00000974;
 puVar4 = &DAT_00000964;
 do {
  *puVar4 = 0;
  *puVar1 = 1;
  iVar3 = iVar3 + -1;
  puVar1 = puVar1 + 1;
  puVar4 = puVar4 + 1;
 } while (iVar3 != 0);
 return;
}

/* @@ 0xFFF4BF8A sub_FFF4BF8A | 53B | ghidra | callers(0):  */
uint sub_FFF4BF8A(uint param_1)
{
 bool bVar1;
 undefined1 *puVar2;
 undefined2 *puVar3;
 uint uVar4;
 int iVar5;
 iVar5 = 4;
 puVar3 = &DAT_000008fc;
 puVar2 = &DAT_00000904;
 uVar4 = param_1;
 do {
  if ((uVar4 & 0xffff) < 6) {
   *puVar3 = (short)uVar4;
   bVar1 = sub_FFF4E488(puVar2,uVar4 & 0xff);
   param_1 = (uint)bVar1;
  }
  else {
   *puVar3 = 0xffff;
  }
  uVar4 = (uVar4 & 0xffff) + 1;
  puVar3 = puVar3 + 1;
  puVar2 = puVar2 + 0xc;
  iVar5 = iVar5 + -1;
 } while (iVar5 != 0);
 return param_1;
}

/* @@ 0xFFF4BFBF sub_FFF4BFBF | 63B | ghidra | callers(1): sub_FFF4BFFE */
void sub_FFF4BFBF(void)
{
 if (DAT_0000c0d9 == 0x83) {
  DAT_00003a91 = (char)DAT_00003420;
  return;
 }
 if ((DAT_0000c0d9 == 0x86) || (DAT_0000c0d9 == 0xa1)) {
  DAT_00003a91 = 5;
  return;
 }
 DAT_00003a91 = 4;
 return;
}

/* @@ 0xFFF4BFFE sub_FFF4BFFE | 24B | ghidra | callers(1): sub_FFF37194 */
undefined4 sub_FFF4BFFE(void)
{
 undefined4 uVar1;
 uVar1 = 0;
 if ((DAT_0000c0d9 != 0x85) && (DAT_0000c0d9 != 0x84)) {
  sub_FFF4BFBF();
  uVar1 = 4;
 }
 return uVar1;
}

/* @@ 0xFFF4C016 sub_FFF4C016 | 169B | ghidra | callers(0):  */
uint sub_FFF4C016(char param_1)
{
 byte bVar1;
 char cVar2;
 byte *pbVar3;
 uint uVar4;
 pbVar3 = (byte *)((int)&PTR_DAT_fff8d34e + (uint)DAT_00003a91 * 2);
 if (param_1 == ',') {
  bVar1 = *pbVar3 & 0x80;
LAB_fff4c04e:
  uVar4 = (uint)(bVar1 != 0);
  if ((DAT_00003a91 == 5) || (DAT_0000bf33 == '\0')) goto LAB_fff4c089;
 }
 else {
  if (param_1 == '-') {
   bVar1 = *pbVar3 & 0x40;
   goto LAB_fff4c04e;
  }
  if (param_1 == '.') {
   uVar4 = 1;
   if ((*pbVar3 & 0x20) != 0) goto LAB_fff4c089;
   cVar2 = '\0';
LAB_fff4c07e:
   uVar4 = sub_FFF4C36D(cVar2,DAT_00003a91);
   goto LAB_fff4c089;
  }
  if (param_1 == '/') {
   uVar4 = 1;
   if ((*pbVar3 & 0x10) != 0) goto LAB_fff4c089;
   cVar2 = '\x01';
   goto LAB_fff4c07e;
  }
 }
 uVar4 = 1;
LAB_fff4c089:
 sub_FFF3E934();
 sub_FFF3EA12();
 if ((((DAT_0000d3be & 0x40) != 0) || ((DAT_0000d5c6 & 6) == 0)) &&
  ((DAT_00003a91 == 1 || (DAT_00003a91 == 2)))) {
  uVar4 = 1;
 }
 return uVar4 & 0xff;
}

/* @@ 0xFFF4C0BF sub_FFF4C0BF | 156B | ghidra | callers(1): sub_FFF384E4 */
void sub_FFF4C0BF(void)
{
 char *pcVar1;
 byte *pbVar2;
 int iVar3;
 char acStack_14 [8];
 byte abStack_c [12];
 pcVar1 = acStack_14;
 for (iVar3 = 8; iVar3 != 0; iVar3 = iVar3 + -1) {
  *pcVar1 = 0x20;
  pcVar1 = pcVar1 + 1;
 }
 sub_FFF3E934();
 sub_FFF3EA12();
 if (DAT_00003a91 == '\0') {
  pcVar1 = &DAT_0000d5d0;
 }
 else if (DAT_00003a91 == '\x01') {
  pcVar1 = &DAT_0000d5d7;
 }
 else {
  if (DAT_00003a91 != '\x02') {
   if (DAT_00003a91 == '\x05') {
    pbVar2 = abStack_c;
    for (iVar3 = 0xc; iVar3 != 0; iVar3 = iVar3 + -1) {
     *pbVar2 = 0x20;
     pbVar2 = pbVar2 + 1;
    }
    sub_FFF4EECD(abStack_c,(uint)(byte)DAT_00003420);
    if (DAT_00003420 == DAT_0000c798) {
     sub_FFF4E555(DAT_0000c798,abStack_c);
    }
    sub_FFF4BD5A((uint)DAT_00003422);
   }
   goto LAB_fff4c14f;
  }
  pcVar1 = &DAT_0000d5de;
 }
 sub_FFF57B0A(pcVar1,acStack_14);
LAB_fff4c14f:
 sub_FFF28759('\0');
 sub_FFF3EEFF();
 return;
}

/* @@ 0xFFF4C15B sub_FFF4C15B | 61B | ghidra | callers(1): sub_FFF384C8 */
void sub_FFF4C15B(void)
{
 ushort uVar1;
 if (DAT_00003a91 == '\0') {
  uVar1 = 0xbb;
 }
 else if (DAT_00003a91 == '\x01') {
  uVar1 = 0xbc;
 }
 else if (DAT_00003a91 == '\x02') {
  uVar1 = 0xbd;
 }
 else {
  if (DAT_00003a91 != '\x05') {
   return;
  }
  uVar1 = 0xba;
  DAT_00003aaa = (undefined1)DAT_00003420;
 }
 sub_FFF3C0ED(uVar1);
 return;
}

/* @@ 0xFFF4C198 sub_FFF4C198 | 249B | ghidra | callers(1): sub_FFF3BA4F */
void sub_FFF4C198(void)
{
 undefined1 *puVar1;
 undefined1 uVar2;
 undefined1 *puVar3;
 byte bVar4;
 int iVar5;
 char *pcVar6;
 byte bVar7;
 undefined4 in_stack_fffffff0;
 undefined4 uVar8;
 undefined1 auStack_8 [8];
 sub_FFF3E934();
 sub_FFF3EA12();
 if (DAT_00003a91 == '\0') {
  sub_FFF57B6D(auStack_8,&DAT_0000d5d0);
  puVar3 = auStack_8;
  puVar1 = &DAT_00003a92;
  for (iVar5 = 8; iVar5 != 0; iVar5 = iVar5 + -1) {
   *puVar1 = *puVar3;
   puVar1 = puVar1 + 1;
   puVar3 = puVar3 + 1;
  }
  uVar8 = CONCAT13(3,(int3)in_stack_fffffff0);
  pcVar6 = &DAT_00003a92;
  bVar7 = 8;
  uVar2 = 0xf;
  bVar4 = 0;
 }
 else if (DAT_00003a91 == '\x01') {
  sub_FFF57B6D(auStack_8,&DAT_0000d5d7);
  puVar3 = auStack_8;
  puVar1 = &DAT_00003a9a;
  for (iVar5 = 8; iVar5 != 0; iVar5 = iVar5 + -1) {
   *puVar1 = *puVar3;
   puVar1 = puVar1 + 1;
   puVar3 = puVar3 + 1;
  }
  uVar8 = CONCAT13(3,(int3)in_stack_fffffff0);
  pcVar6 = &DAT_00003a9a;
  bVar7 = 8;
  uVar2 = 0x10;
  bVar4 = 0;
 }
 else if (DAT_00003a91 == '\x02') {
  sub_FFF57B6D(auStack_8,&DAT_0000d5de);
  puVar3 = auStack_8;
  puVar1 = &DAT_00003aa2;
  for (iVar5 = 8; iVar5 != 0; iVar5 = iVar5 + -1) {
   *puVar1 = *puVar3;
   puVar1 = puVar1 + 1;
   puVar3 = puVar3 + 1;
  }
  uVar8 = CONCAT13(3,(int3)in_stack_fffffff0);
  pcVar6 = &DAT_00003aa2;
  bVar7 = 8;
  uVar2 = 0x11;
  bVar4 = 0;
 }
 else {
  if (DAT_00003a91 != '\x05') {
   return;
  }
  sub_FFF4EEB5(&DAT_00003aab,(uint)DAT_00003aaa);
  uVar2 = 0x12;
  uVar8 = CONCAT13(3,(int3)in_stack_fffffff0);
  pcVar6 = &DAT_00003aab;
  bVar7 = 0xc;
  bVar4 = DAT_00003aaa;
 }
 sub_FFF15617(uVar2,bVar4,pcVar6,bVar7,uVar8,sub_FFF4C291);
 return;
}

/* @@ 0xFFF4C291 sub_FFF4C291 | 163B | ghidra | callers(0):  */
undefined4 sub_FFF4C291(byte *param_1,undefined1 *param_2)
{
 sub_FFF3E934();
 sub_FFF3EA12();
 if (DAT_00003a91 == '\0') {
  sub_FFF57B0A(&DAT_0000d5d0,(char *)param_1);
 }
 else {
  if (DAT_00003a91 == '\x01') {
   sub_FFF57B0A(&DAT_0000d5d7,(char *)param_1);
  }
  else {
   if (DAT_00003a91 != '\x02') {
    if (DAT_00003a91 == '\x05') {
     sub_FFF4EECD(param_1,(uint)DAT_00003aaa);
     if (DAT_00003aaa == DAT_0000c798) {
      sub_FFF4E555(DAT_00003aaa,param_1);
     }
     sub_FFF4BD5A((uint)DAT_00003422);
    }
    goto LAB_fff4c328;
   }
   sub_FFF57B0A(&DAT_0000d5de,(char *)param_1);
  }
  sub_FFF4C334(0xd5d7,&DAT_0000d5de);
 }
LAB_fff4c328:
 sub_FFF3EEFF();
 *param_2 = 4;
 return 1;
}

/* @@ 0xFFF4C334 sub_FFF4C334 | 57B | ghidra | callers(2): sub_FFF3469E, sub_FFF4C291 */
void sub_FFF4C334(int param_1,char *param_2)
{
 char *pcVar1;
 undefined1 *puVar2;
 int iVar3;
 char acStack_10 [8];
 pcVar1 = acStack_10;
 puVar2 = &DAT_fff9eeb5;
 for (iVar3 = 7; iVar3 != 0; iVar3 = iVar3 + -1) {
  *pcVar1 = *puVar2;
  pcVar1 = pcVar1 + 1;
  puVar2 = puVar2 + 1;
 }
 if (((*(byte *)(param_1 + 6) & 0x7f) == 0x47) &&
  (iVar3 = sub_FFF7B5FB(param_2,acStack_10,7), iVar3 != 0)) {
  *(byte *)(param_1 + 6) = *(byte *)(param_1 + 6) & 0x80 | 0x20;
 }
 return;
}

/* @@ 0xFFF4C36D sub_FFF4C36D | 148B | ghidra | callers(1): sub_FFF37ACF | strings: CQCQCQ  ;                     @ */
undefined4 sub_FFF4C36D(char param_1,char param_2)
{
 int iVar1;
 byte *pbVar2;
 char local_14 [7];
 char local_d;
 sub_FFF3E934();
 sub_FFF3EA12();
 if (param_2 == '\0') {
  sub_FFF57B6D(local_14,&DAT_0000d5d0);
  iVar1 = sub_FFF7B5FB(local_14,"CQCQCQ  ",8);
  if (iVar1 == 0) {
   return 1;
  }
  iVar1 = sub_FFF7B5FB(local_14,&DAT_fff9cd0c,8);
  if (iVar1 == 0) {
   return 1;
  }
  if (local_14[0] != '/') {
   if (param_1 == '\0') {
    return 1;
   }
   return 0;
  }
 }
 else {
  if (param_2 == '\x01') {
   pbVar2 = &DAT_0000d5d7;
  }
  else {
   if (param_2 != '\x02') {
    return 1;
   }
   pbVar2 = &DAT_0000d5de;
  }
  sub_FFF57B6D(local_14,pbVar2);
  iVar1 = sub_FFF7B5FB(local_14,&DAT_fff9cd0c,8);
  if (iVar1 == 0) {
   return 1;
  }
  if (local_d == 'G') {
   return 1;
  }
 }
 if (param_1 == '\0') {
  return 0;
 }
 return 1;
}

/* @@ 0xFFF4C401 sub_FFF4C401 | 50B | ghidra | callers(2): sub_FFF38522, sub_FFF3854E */
bool sub_FFF4C401(void)
{
 undefined4 uVar1;
 bool bVar2;
 bool bVar3;
 char local_8;
 uVar1 = sub_FFF4F9DB();
 local_8 = (char)((uint)uVar1 >> 0x18);
 bVar2 = local_8 == '\0';
 uVar1 = sub_FFF4FA11();
 local_8 = (char)((uint)uVar1 >> 0x18);
 bVar3 = local_8 == '\0';
 uVar1 = sub_FFF4FA47();
 local_8 = (char)((uint)uVar1 >> 0x18);
 return local_8 == '\0' || (bVar3 || bVar2);
}

/* @@ 0xFFF4C433 sub_FFF4C433 | 263B | ghidra | callers(2): sub_FFF3851C, sub_FFF38522 */
undefined4 sub_FFF4C433(char param_1)
{
 char cVar1;
 undefined4 uVar2;
 bool bVar4;
 byte bVar5;
 undefined1 *puVar3;
 undefined1 *puVar6;
 int iVar7;
 undefined1 auStack_30 [8];
 undefined1 auStack_28 [8];
 undefined1 auStack_20 [7];
 char local_19;
 undefined1 auStack_18 [8];
 undefined1 auStack_10 [7];
 undefined1 local_9;
 if (DAT_00003a91 == '\x01') {
  uVar2 = sub_FFF4FA11();
  cVar1 = (char)((uint)uVar2 >> 0x18);
 }
 else if (DAT_00003a91 == '\x02') {
  uVar2 = sub_FFF4FA47();
  cVar1 = (char)((uint)uVar2 >> 0x18);
 }
 else {
  uVar2 = sub_FFF4F9DB();
  cVar1 = (char)((uint)uVar2 >> 0x18);
 }
 bVar4 = sub_FFF522D2();
 if (!bVar4) {
  if (param_1 == '\0') {
   return 2;
  }
  bVar5 = 3;
LAB_fff4c481:
  sub_FFF10FAE(bVar5,'\x01',0);
  return 2;
 }
 if (cVar1 == '\x02') {
  if (param_1 == '\0') {
   return 2;
  }
  bVar5 = 2;
  goto LAB_fff4c481;
 }
 if (param_1 == '\0') {
  return 1;
 }
 sub_FFF3E934();
 sub_FFF3EA12();
 sub_FFF57B6D(auStack_30,&DAT_0000d5d0);
 sub_FFF57B6D(auStack_28,&DAT_0000d5d7);
 sub_FFF57B6D(auStack_20,&DAT_0000d5de);
 if (DAT_00003a91 == '\x01') {
  puVar3 = auStack_18;
  puVar6 = auStack_28;
  for (iVar7 = 8; iVar7 != 0; iVar7 = iVar7 + -1) {
   *puVar3 = *puVar6;
   puVar3 = puVar3 + 1;
   puVar6 = puVar6 + 1;
  }
  puVar3 = auStack_10;
  if (local_19 == 'G') {
   puVar6 = auStack_20;
   for (iVar7 = 8; iVar7 != 0; iVar7 = iVar7 + -1) {
    *puVar3 = *puVar6;
    puVar3 = puVar3 + 1;
    puVar6 = puVar6 + 1;
   }
   goto LAB_fff4c523;
  }
  puVar6 = auStack_18;
  for (iVar7 = 8; iVar7 != 0; iVar7 = iVar7 + -1) {
   *puVar3 = *puVar6;
   puVar3 = puVar3 + 1;
   puVar6 = puVar6 + 1;
  }
 }
 else if (DAT_00003a91 == '\x02') {
  puVar3 = auStack_18;
  puVar6 = auStack_20;
  for (iVar7 = 8; iVar7 != 0; iVar7 = iVar7 + -1) {
   *puVar3 = *puVar6;
   puVar3 = puVar3 + 1;
   puVar6 = puVar6 + 1;
  }
  puVar3 = auStack_10;
  puVar6 = auStack_18;
  for (iVar7 = 8; iVar7 != 0; iVar7 = iVar7 + -1) {
   *puVar3 = *puVar6;
   puVar3 = puVar3 + 1;
   puVar6 = puVar6 + 1;
  }
 }
 else {
  sub_FFF57AB7(auStack_18,auStack_30);
  puVar3 = auStack_10;
  puVar6 = auStack_18;
  for (iVar7 = 8; iVar7 != 0; iVar7 = iVar7 + -1) {
   *puVar3 = *puVar6;
   puVar3 = puVar3 + 1;
   puVar6 = puVar6 + 1;
  }
 }
 local_9 = 0x47;
LAB_fff4c523:
 sub_FFF51217(auStack_18,auStack_10,(undefined *)0x0,8);
 sub_FFF373DE();
 return 1;
}

/* @@ 0xFFF4C53A sub_FFF4C53A | 132B | ghidra | callers(2): sub_FFF38548, sub_FFF3854E */
undefined4 sub_FFF4C53A(char param_1)
{
 char cVar1;
 undefined1 *puVar2;
 uint uVar3;
 byte bVar4;
 int iVar5;
 bool bVar6;
 undefined1 auStack_20 [7];
 char local_19;
 undefined1 auStack_18 [7];
 char local_11;
 uint local_10;
 sub_FFF3E934();
 sub_FFF3EA12();
 sub_FFF57B6D(auStack_20,&DAT_0000d5d0);
 puVar2 = auStack_18;
 for (iVar5 = 8; iVar5 != 0; iVar5 = iVar5 + -1) {
  *puVar2 = 0x20;
  puVar2 = puVar2 + 1;
 }
 uVar3 = sub_FFF4F9DB();
 local_10._0_1_ = (char)(uVar3 >> 0x18);
 cVar1 = local_10._0_1_;
 bVar6 = local_10._0_1_ == '\x01';
 local_10 = uVar3;
 if (bVar6) {
  sub_FFF5AE35(auStack_18,uVar3 & 0xff);
 }
 bVar6 = sub_FFF53F50();
 if (bVar6) {
  if ((cVar1 != '\x01') || (local_19 != local_11)) {
   if (param_1 == '\0') {
    return 1;
   }
   sub_FFF53BCF(auStack_20,4);
   sub_FFF373DE();
   return 1;
  }
  if (param_1 == '\0') {
   return 2;
  }
  bVar4 = 2;
 }
 else {
  if (param_1 == '\0') {
   return 2;
  }
  bVar4 = 3;
 }
 sub_FFF10FAE(bVar4,'\x01',0);
 return 2;
}

/* @@ 0xFFF4C5BE sub_FFF4C5BE | 10B | ghidra | callers(1): sub_FFF3B4A0 */
undefined2 sub_FFF4C5BE(void)
{
 return DAT_00003a88;
}

/* @@ 0xFFF4C5C8 sub_FFF4C5C8 | 10B | ghidra | callers(1): sub_FFF3B4A0 */
undefined2 sub_FFF4C5C8(void)
{
 return DAT_00003a8a;
}

/* @@ 0xFFF4C5D2 sub_FFF4C5D2 | 15B | ghidra | callers(2): sub_FFF2B535, sub_FFF2B8AD */
bool sub_FFF4C5D2(void)
{
 return (DAT_00003a90 & 0x40) != 0;
}

/* @@ 0xFFF4C5E1 sub_FFF4C5E1 | 17B | ghidra | callers(1): sub_FFF3469E */
void sub_FFF4C5E1(undefined1 *param_1,uint param_2)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = &DAT_00003a46 + (param_2 & 0xff) * 8;
 for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
  *param_1 = *puVar1;
  param_1 = param_1 + 1;
  puVar1 = puVar1 + 1;
 }
 return;
}

/* @@ 0xFFF4C5F2 sub_FFF4C5F2 | 19B | ghidra | callers(1): sub_FFF57EA9 */
void sub_FFF4C5F2(void)
{
 if (DAT_0000c0d9 == 0x83) {
  sub_FFF28759('\0');
  return;
 }
 return;
}

/* @@ 0xFFF4C605 sub_FFF4C605 | 42B | ghidra | callers(1): sub_FFF37194 */
void sub_FFF4C605(void)
{
 if (DAT_0000c0d9 == 0x83) {
  DAT_00003a91 = (undefined1)(&DAT_000039fe)[DAT_00003420 & 3];
 }
 return;
}

/* @@ 0xFFF4C62F sub_FFF4C62F | 22B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF4C62F(void)
{
 DAT_00003ab8 = 0;
 DAT_00003b21 = 0;
 DAT_00003b22 = 0;
 _DAT_00003b24 = 0;
 DAT_00003b28 = 0;
 return;
}

/* @@ 0xFFF4C645 sub_FFF4C645 | 9B | ghidra | callers(0):  */
undefined1 sub_FFF4C645(void)
{
 return DAT_00003ab8;
}

/* @@ 0xFFF4C64E sub_FFF4C64E | 13B | ghidra | callers(1): sub_FFF3B80F */
void sub_FFF4C64E(void)
{
 DAT_00003b28 = 1;
 _DAT_00003b24 = 0;
 return;
}

/* @@ 0xFFF4C65B sub_FFF4C65B | 5B | ghidra | callers(1): sub_FFF2B8AD */
void sub_FFF4C65B(uint param_1)
{
 sub_FFF4C771(param_1 & 0xffff);
 return;
}

/* @@ 0xFFF4C660 sub_FFF4C660 | 21B | ghidra | callers(3): sub_FFF3BF6F, sub_FFF4CD1B, sub_FFF4CDCD */
undefined4 sub_FFF4C660(void)
{
 DAT_00003b28 = 0;
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 return 4;
}

/* @@ 0xFFF4C675 sub_FFF4C675 | 11B | ghidra | callers(1): sub_FFF3BF6F */
void sub_FFF4C675(void)
{
 DAT_00003b28 = 0;
 return;
}

/* @@ 0xFFF4C680 sub_FFF4C680 | 2B | ghidra | callers(1): sub_FFF4C682 */
undefined4 sub_FFF4C680(void)
{
 undefined4 uVar1;
 uVar1 = sub_FFF4C69E();
 return uVar1;
}

/* @@ 0xFFF4C682 sub_FFF4C682 | 17B | ghidra | callers(1): sub_FFF37194 */
undefined4 sub_FFF4C682(void)
{
 int iVar1;
 undefined4 uVar2;
 iVar1 = sub_FFF4C680();
 uVar2 = 0;
 if (iVar1 == 0) {
  uVar2 = 3;
 }
 return uVar2;
}

/* @@ 0xFFF4C693 sub_FFF4C693 | 11B | ghidra | callers(0):  */
undefined4 sub_FFF4C693(char param_1)
{
 undefined4 uVar1;
 if (param_1 == '+') {
  uVar1 = sub_FFF4C69E();
  return uVar1;
 }
 return 0;
}

/* @@ 0xFFF4C69E sub_FFF4C69E | 21B | ghidra | callers(2): sub_FFF37AC0, sub_FFF4C680 */
undefined4 sub_FFF4C69E(void)
{
 undefined4 uVar1;
 uVar1 = 1;
 if ((DAT_00003b28 == '\0') && (_DAT_00003b26 != 0)) {
  uVar1 = 0;
 }
 return uVar1;
}

/* @@ 0xFFF4C6B3 sub_FFF4C6B3 | 150B | ghidra | callers(1): sub_FFF28C7C */
void sub_FFF4C6B3(void)
{
 char cVar2;
 bool bVar3;
 undefined4 uVar1;
 if (DAT_00003b28 != '\0') {
  if (((DAT_0000c0d9 == 0x9e) && (cVar2 = sub_FFF10EC0(), cVar2 == '\0')) &&
   (DAT_0000aefa == '\0')) {
   DAT_0000aefc = '\t';
   sub_FFF24EDF(5,0);
  }
  bVar3 = sub_FFF4D15F();
  if (bVar3) {
   DAT_00003b28 = '\0';
   uVar1 = sub_FFF4D16E();
   _DAT_00003b26 = (undefined2)uVar1;
   sub_FFF4C771((uint)DAT_00003b24);
   sub_FFF3B83D();
   DAT_0000d5ab = DAT_0000d5ab | 0x10;
  }
  if (DAT_00003b28 != '\0') {
   return;
  }
 }
 if (((DAT_0000c0d9 == 0x9e) && (DAT_0000aefa == '\x05')) && (DAT_0000aefc == '\t')) {
  sub_FFF24F2D();
  return;
 }
 return;
}

/* @@ 0xFFF4C749 sub_FFF4C749 | 10B | ghidra | callers(1): sub_FFF317E5 */
undefined1 sub_FFF4C749(void)
{
 return DAT_00003b28;
}

/* @@ 0xFFF4C753 sub_FFF4C753 | 10B | ghidra | callers(1): sub_FFF37194 */
void sub_FFF4C753(undefined2 param_1)
{
 DAT_00003b24 = param_1;
 return;
}

/* @@ 0xFFF4C75D sub_FFF4C75D | 10B | ghidra | callers(1): sub_FFF3B80F */
undefined2 sub_FFF4C75D(void)
{
 return DAT_00003b24;
}

/* @@ 0xFFF4C767 sub_FFF4C767 | 10B | ghidra | callers(3): sub_FFF2B535, sub_FFF2B8AD, sub_FFF3B80F */
undefined2 sub_FFF4C767(void)
{
 return _DAT_00003b26;
}

/* @@ 0xFFF4C771 sub_FFF4C771 | 166B | ghidra | callers(2): sub_FFF4C65B, sub_FFF4C6B3 */
void sub_FFF4C771(uint param_1)
{
 uint uVar1;
 ushort uVar4;
 undefined4 uVar2;
 undefined1 *puVar3;
 int iVar5;
 undefined *puVar6;
 undefined1 *puVar7;
 undefined1 *puVar8;
 undefined1 *puVar9;
 uint uVar10;
 int iVar11;
 if (_DAT_00003b26 == 0) {
  puVar7 = &DAT_00003abd;
  for (iVar11 = 0x40; iVar11 != 0; iVar11 = iVar11 + -1) {
   *puVar7 = 0x20;
   puVar7 = puVar7 + 1;
  }
  puVar7 = &DAT_00003afd;
  for (iVar11 = 0x20; iVar11 != 0; iVar11 = iVar11 + -1) {
   *puVar7 = 0x20;
   puVar7 = puVar7 + 1;
  }
  return;
 }
 uVar10 = param_1 - (param_1 & 3);
 iVar11 = 4;
 puVar6 = &DAT_00003b1d;
 puVar8 = &DAT_00003ab9;
 puVar9 = &DAT_00003afd;
 puVar7 = &DAT_00003abd;
 do {
  uVar1 = uVar10 & 0xff;
  if (uVar1 < _DAT_00003b26) {
   uVar4 = sub_FFF4D196(uVar1);
   *puVar8 = (char)uVar10;
   sub_FFF4D1C9(puVar7,uVar4);
   sub_FFF4D1CF(puVar9,(uint)uVar4);
   uVar2 = sub_FFF4D1D5(uVar4);
   *puVar6 = (char)uVar2;
  }
  else {
   *puVar8 = 0xff;
   puVar3 = puVar7;
   for (iVar5 = 0x10; iVar5 != 0; iVar5 = iVar5 + -1) {
    *puVar3 = 0x20;
    puVar3 = puVar3 + 1;
   }
   puVar3 = puVar9;
   for (iVar5 = 8; iVar5 != 0; iVar5 = iVar5 + -1) {
    *puVar3 = 0x20;
    puVar3 = puVar3 + 1;
   }
  }
  uVar10 = uVar1 + 1;
  puVar7 = puVar7 + 0x10;
  puVar9 = puVar9 + 8;
  puVar8 = puVar8 + 1;
  puVar6 = puVar6 + 1;
  iVar11 = iVar11 + -1;
 } while (iVar11 != 0);
 return;
}

/* @@ 0xFFF4C817 sub_FFF4C817 | 32B | ghidra | callers(1): sub_FFF3BA57 */
void sub_FFF4C817(void)
{
 char *pcVar1;
 undefined4 in_stack_fffffff8;
 pcVar1 = (char *)sub_FFF4D29D();
 sub_FFF15617(0x13,0,pcVar1,8,CONCAT13(3,(int3)in_stack_fffffff8),sub_FFF4CD1B);
 return;
}

/* @@ 0xFFF4C837 sub_FFF4C837 | 32B | ghidra | callers(1): sub_FFF3BA5B */
void sub_FFF4C837(void)
{
 char *pcVar1;
 undefined4 in_stack_fffffff8;
 pcVar1 = (char *)sub_FFF4D2A1();
 sub_FFF15617(0x14,0,pcVar1,8,CONCAT13(3,(int3)in_stack_fffffff8),sub_FFF4CDCD);
 return;
}

/* @@ 0xFFF4C857 sub_FFF4C857 | 178B | ghidra | callers(1): sub_FFF317E5 */
void sub_FFF4C857(void)
{
 undefined1 *puVar1;
 undefined *puVar2;
 char cVar3;
 bool bVar4;
 undefined1 *puVar5;
 char *pcVar6;
 int iVar7;
 int iVar8;
 byte *pbVar9;
 undefined4 *puVar10;
 char *pcVar11;
 char *pcVar12;
 undefined2 uVar13;
 char acStack_28 [8];
 puVar1 = &DAT_00000904;
 puVar5 = &DAT_00003abd;
 for (iVar7 = 0x40; iVar7 != 0; iVar7 = iVar7 + -1) {
  *puVar1 = *puVar5;
  puVar1 = puVar1 + 1;
  puVar5 = puVar5 + 1;
 }
 puVar1 = &DAT_00000944;
 puVar5 = &DAT_00003afd;
 for (iVar7 = 0x20; iVar7 != 0; iVar7 = iVar7 + -1) {
  *puVar1 = *puVar5;
  puVar1 = puVar1 + 1;
  puVar5 = puVar5 + 1;
 }
 iVar7 = 4;
 pbVar9 = &DAT_00003ab9;
 pcVar12 = (char *)&DAT_00000968;
 pcVar11 = &DAT_00003b1d;
 puVar10 = &DAT_00000964;
 puVar1 = &DAT_0000096c;
 do {
  if (*pbVar9 != 0xff) {
   puVar2 = (undefined *)sub_FFF4D1A2((uint)*pbVar9);
   uVar13 = 0xc8b2;
   cVar3 = sub_FFF4D1B1((uint)*pbVar9);
   if (cVar3 == -1) {
    cVar3 = '\0';
   }
   *pcVar12 = cVar3;
   if (puVar2 == (undefined *)0x0) {
LAB_fff4c8d2:
    *(undefined1 *)puVar10 = 2;
   }
   else {
    if (*pcVar11 == '\x01') {
     uVar13 = 0xc8cb;
     bVar4 = sub_FFF4D1BD((uint)puVar2);
     if (bVar4) goto LAB_fff4c8d2;
    }
    *(undefined1 *)puVar10 = 1;
   }
   sub_FFF2FB0D(acStack_28,puVar2,'\x01',DAT_0000c34e,CONCAT22(0x200,uVar13));
   puVar5 = puVar1;
   pcVar6 = acStack_28;
   for (iVar8 = 5; iVar8 != 0; iVar8 = iVar8 + -1) {
    *puVar5 = *pcVar6;
    puVar5 = puVar5 + 1;
    pcVar6 = pcVar6 + 1;
   }
  }
  puVar1 = puVar1 + 5;
  puVar10 = (undefined4 *)((int)puVar10 + 1);
  pcVar11 = pcVar11 + 1;
  pcVar12 = pcVar12 + 1;
  pbVar9 = pbVar9 + 1;
  iVar7 = iVar7 + -1;
  if (iVar7 == 0) {
   return;
  }
 } while( true );
}

/* @@ 0xFFF4C909 sub_FFF4C909 | 33B | ghidra | callers(1): sub_FFF51DE2 */
void sub_FFF4C909(int param_1)
{
 short sVar1;
 sVar1 = sub_FFF4D196((uint)(byte)DAT_00003b24);
 sub_FFF4D1DB(sVar1);
 sub_FFF58FDE(param_1);
 return;
}

/* @@ 0xFFF4C92A sub_FFF4C92A | 41B | ghidra | callers(1): sub_FFF51E7A */
void sub_FFF4C92A(int *param_1,undefined1 *param_2)
{
 int iVar1;
 undefined1 uVar2;
 iVar1 = sub_FFF4D1A2((uint)(byte)DAT_00003b24);
 *param_1 = iVar1;
 uVar2 = sub_FFF4D1B1((uint)(byte)DAT_00003b24);
 *param_2 = uVar2;
 return;
}

/* @@ 0xFFF4C953 sub_FFF4C953 | 35B | ghidra | callers(3): sub_FFF1B9B1, sub_FFF3B6FA, sub_FFF3B7AF */
void sub_FFF4C953(void)
{
 undefined1 *puVar1;
 int iVar2;
 DAT_0000e6d8 = DAT_0000e6d8 & 0x3f;
 puVar1 = &DAT_0000e6d9;
 for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 DAT_0000e6e1 = DAT_0000e6e1 & 0x7f;
 return;
}

/* @@ 0xFFF4C976 sub_FFF4C976 | 15B | ghidra | callers(2): sub_FFF4CD1B, sub_FFF4CDCD */
bool sub_FFF4C976(void)
{
 return (DAT_0000e6d8 & 0x80) != 0;
}

/* @@ 0xFFF4C985 sub_FFF4C985 | 51B | ghidra | callers(1): sub_FFF28C7C */
void sub_FFF4C985(void)
{
 undefined4 uVar1;
 char local_4;
 sub_FFF4CEA3();
 if ((DAT_0000e6e1 & 0x80) != 0) {
  uVar1 = sub_FFF4F9DB();
  local_4 = (char)((uint)uVar1 >> 0x18);
  if (local_4 != '\0') {
   sub_FFF287BA(DAT_0000c0d9);
   DAT_0000e6e1 = DAT_0000e6e1 & 0x7f;
  }
 }
 return;
}

/* @@ 0xFFF4C9B8 sub_FFF4C9B8 | 10B | ghidra | callers(1): sub_FFF56CAC */
void sub_FFF4C9B8(void)
{
 DAT_0000e6e1 = DAT_0000e6e1 | 0x80;
 return;
}

/* @@ 0xFFF4C9C2 sub_FFF4C9C2 | 8B | ghidra | callers(1): sub_FFF56FD5 */
void sub_FFF4C9C2(undefined2 *param_1)
{
 *param_1 = 0x200;
 *(undefined1 *)(param_1 + 1) = 0;
 return;
}

/* @@ 0xFFF4C9CA sub_FFF4C9CA | 49B | ghidra | callers(9): sub_FFF21A70, sub_FFF2A711, sub_FFF35B54, sub_FFF4184B, sub_FFF4BC42 */
bool sub_FFF4C9CA(char param_1)
{
 bool bVar1;
 if (DAT_0000bf33 == '\0') {
  return false;
 }
 bVar1 = sub_FFF57845(param_1);
 return bVar1;
}

/* @@ 0xFFF4C9E2 sub_FFF4C9E2 | 31B | ghidra | callers(3): sub_FFF3EF52, sub_FFF435B5, sub_FFF4CAF6 */
bool sub_FFF4C9E2(void)
{
 bool bVar1;
 bVar1 = sub_FFF57845('\x01');
 return bVar1;
}

/* @@ 0xFFF4C9E8 sub_FFF4C9E8 | 133B | ghidra | callers(1): sub_FFF3EFC1 */
void sub_FFF4C9E8(void)
{
 char acStack_24 [8];
 char acStack_1c [8];
 char acStack_14 [8];
 undefined1 *puStack_c;
 char *pcStack_8;
 char *pcStack_4;
 DAT_0000d5c1 = DAT_0000d063;
 DAT_0000d5c6 = (DAT_0000d05d & 3) << 3 | (DAT_0000d06b >> 6) << 1;
 DAT_0000d5cb = DAT_0000d067;
 DAT_0000d5c5 = DAT_0000d05c << 4 | 8;
 DAT_0000d5c8 = 8;
 DAT_0000d5cf = DAT_0000d05e;
 DAT_0000d5c7 = DAT_0000d5c7 & 0x7f;
 _DAT_0000d5c9 = 0x800;
 puStack_c = acStack_24;
 pcStack_8 = acStack_1c;
 pcStack_4 = acStack_14;
 sub_FFF5785E((int *)&puStack_c);
 sub_FFF57B0A(&DAT_0000d5d0,acStack_24);
 sub_FFF57B0A(&DAT_0000d5d7,acStack_1c);
 sub_FFF57B0A(&DAT_0000d5de,acStack_14);
 return;
}

/* @@ 0xFFF4CA6D sub_FFF4CA6D | 62B | ghidra | callers(1): sub_FFF3EFEA */
void sub_FFF4CA6D(void)
{
 char acStack_24 [8];
 char acStack_1c [8];
 char acStack_14 [8];
 undefined1 *local_c;
 char *local_8;
 char *local_4;
 local_c = acStack_24;
 local_8 = acStack_1c;
 local_4 = acStack_14;
 sub_FFF5785E((int *)&local_c);
 sub_FFF57B0A(&DAT_0000d5d0,acStack_24);
 sub_FFF57B0A(&DAT_0000d5d7,acStack_1c);
 sub_FFF57B0A(&DAT_0000d5de,acStack_14);
 return;
}

/* @@ 0xFFF4CAAB sub_FFF4CAAB | 75B | ghidra | callers(1): sub_FFF3EFF7 */
void sub_FFF4CAAB(void)
{
 DAT_0000d063 = DAT_0000d5c1;
 DAT_0000d05c = DAT_0000d5c5 >> 4;
 DAT_0000d05d = (char)((DAT_0000d5c6 & 0x1f) >> 3);
 DAT_0000d06b = DAT_0000d06b & 0x3f | (byte)(((DAT_0000d5c6 & 7) >> 1) << 6);
 DAT_0000d067 = DAT_0000d5cb;
 DAT_0000d05e = DAT_0000d5cf;
 return;
}

/* @@ 0xFFF4CAF6 sub_FFF4CAF6 | 33B | ghidra | callers(1): sub_FFF3EF7E */
bool sub_FFF4CAF6(void)
{
 bool bVar1;
 bVar1 = sub_FFF4C9E2();
 if ((!bVar1) && (DAT_0000bf33 != '\0')) {
  sub_FFF3EFC1();
 }
 return bVar1;
}

/* @@ 0xFFF4CB17 sub_FFF4CB17 | 4B | ghidra | callers(1): sub_FFF3EF7E */
undefined4 sub_FFF4CB17(void)
{
 undefined4 uVar1;
 uVar1 = sub_FFF57275();
 return uVar1;
}

/* @@ 0xFFF4CB1B sub_FFF4CB1B | 12B | ghidra | callers(1): sub_FFF1C924 */
void sub_FFF4CB1B(void)
{
 sub_FFF56FD5('\0');
 sub_FFF3EFFB('\0');
 return;
}

/* @@ 0xFFF4CB27 sub_FFF4CB27 | 4B | ghidra | callers(10): sub_FFF1F60A, sub_FFF202A9, sub_FFF20337, sub_FFF203EA, sub_FFF21A70 */
undefined1 sub_FFF4CB27(void)
{
 undefined1 uVar1;
 uVar1 = sub_FFF571AF();
 return uVar1;
}

/* @@ 0xFFF4CB2B sub_FFF4CB2B | 51B | ghidra | callers(9): sub_FFF1F4C7, sub_FFF20231, sub_FFF2026D, sub_FFF202A9, sub_FFF20337 */
void sub_FFF4CB2B(char param_1)
{
 char cVar1;
 cVar1 = sub_FFF571AF();
 if (cVar1 != param_1) {
  sub_FFF571BA();
  sub_FFF3D9D0();
 }
 sub_FFF287BA(DAT_0000c0d9);
 sub_FFF4DAC9(1,0);
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 return;
}

/* @@ 0xFFF4CB5E sub_FFF4CB5E | 31B | ghidra | callers(3): sub_FFF103F4, sub_FFF20179, sub_FFF223EC */
void sub_FFF4CB5E(uint param_1)
{
 short sVar1;
 bool bVar2;
 sVar1 = sub_FFF58C80();
 if ((sVar1 != 0) && (bVar2 = sub_FFF5A82B(), !bVar2)) {
  sub_FFF4CB7D('\0',param_1 & 0xff,'\x01');
 }
 return;
}

/* @@ 0xFFF4CB7D sub_FFF4CB7D | 115B | ghidra | callers(2): sub_FFF3A786, sub_FFF4CB5E */
int sub_FFF4CB7D(char param_1,uint param_2,char param_3)
{
 char cVar2;
 int iVar1;
 bool bVar3;
 cVar2 = sub_FFF571AF();
 if (cVar2 == '\0') {
  iVar1 = sub_FFF4D838(param_2 & 0xff,param_3);
 }
 else {
  iVar1 = sub_FFF4D907(param_2 & 0xff,param_3);
 }
 if (iVar1 == 0) {
  if (param_1 != '\0') {
   sub_FFF3A18B();
  }
 }
 else if (cVar2 == '\0') {
  sub_FFF3EFC1();
  sub_FFF6626B();
  sub_FFF6F173();
 }
 else {
  sub_FFF3EFEA();
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
 }
 sub_FFF287BA(DAT_0000c0d9);
 if ((param_1 == '\0') && (bVar3 = sub_FFF5A82B(), !bVar3)) {
  sub_FFF4DAC9(1,1);
 }
 sub_FFF261CE();
 return iVar1;
}

/* @@ 0xFFF4CBF0 sub_FFF4CBF0 | 106B | ghidra | callers(1): sub_FFF201D5 */
void sub_FFF4CBF0(uint param_1)
{
 int iVar1;
 char cVar3;
 undefined1 uVar4;
 byte bVar5;
 ushort uVar2;
 code *pcVar6;
 iVar1 = sub_FFF4DA8B();
 if (iVar1 == 0) {
  cVar3 = sub_FFF571AF();
  if (cVar3 == '\0') {
   uVar4 = 1;
   pcVar6 = sub_FFF4DB72;
  }
  else {
   uVar4 = 2;
   pcVar6 = sub_FFF4DBB2;
  }
  sub_FFF50991(uVar4);
  bVar5 = sub_FFF5146C();
  uVar2 = (ushort)bVar5;
  do {
   uVar2 = sub_FFF1ADA0(uVar2,0,0x18,param_1 & 0xff);
   iVar1 = (*pcVar6)(uVar2 & 0xff);
   if (iVar1 == 0) {
    DAT_0000d5ab = DAT_0000d5ab | 0x10;
    break;
   }
  } while (uVar2 != bVar5);
 }
 else {
  sub_FFF4DAC9(1,0);
 }
 sub_FFF287BA(DAT_0000c0d9);
 return;
}

/* @@ 0xFFF4CC5A sub_FFF4CC5A | 29B | ghidra | callers(1): sub_FFF38449 */
void sub_FFF4CC5A(void)
{
 char cVar2;
 ushort uVar1;
 cVar2 = sub_FFF4D80E();
 uVar1 = sub_FFF4D822();
 sub_FFF58C9A(cVar2 == '\0',uVar1);
 sub_FFF4DE08();
 return;
}

/* @@ 0xFFF4CC77 sub_FFF4CC77 | 15B | ghidra | callers(3): sub_FFF341EE, sub_FFF4CD86, sub_FFF4CE38 */
void sub_FFF4CC77(void)
{
 sub_FFF4D1E9(0);
 sub_FFF4D28F();
 sub_FFF4D82A();
 sub_FFF3EFEA();
 return;
}

/* @@ 0xFFF4CC86 sub_FFF4CC86 | 35B | ghidra | callers(3): sub_FFF341FC, sub_FFF4CEA3, sub_FFF4CF29 */
void sub_FFF4CC86(undefined1 param_1,undefined2 param_2)
{
 sub_FFF4D1E9(1);
 sub_FFF4D220(param_1);
 sub_FFF4D26C(param_2,'\x01');
 sub_FFF4D28F();
 sub_FFF4D82A();
 sub_FFF3EFEA();
 return;
}

/* @@ 0xFFF4CCA9 sub_FFF4CCA9 | 28B | ghidra | callers(4): sub_FFF342B3, sub_FFF4CCC5, sub_FFF4CF29, sub_FFF4CFF7 */
void sub_FFF4CCA9(ushort param_1)
{
 sub_FFF4D1E9(2);
 sub_FFF4D26C(param_1 & 0xff,'\x02');
 sub_FFF4D28F();
 sub_FFF4D82A();
 sub_FFF3EFEA();
 return;
}

/* @@ 0xFFF4CCC5 sub_FFF4CCC5 | 59B | ghidra | callers(1): sub_FFF4CEA3 */
void sub_FFF4CCC5(undefined1 *param_1,uint param_2)
{
 uint uVar1;
 undefined1 *puVar2;
 undefined1 *puVar3;
 int iVar4;
 undefined1 auStack_10 [7];
 char local_9;
 uVar1 = param_2 & 0xff;
 puVar2 = (undefined1 *)sub_FFF4D29D();
 puVar3 = param_1;
 for (iVar4 = 8; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar2 = *puVar3;
  puVar2 = puVar2 + 1;
  puVar3 = puVar3 + 1;
 }
 if ((uVar1 == 0xff) || (sub_FFF5AE35(auStack_10,uVar1), local_9 != param_1[7])) {
  sub_FFF4D1E9(5);
  sub_FFF4D28F();
  sub_FFF3EFEA();
  return;
 }
 sub_FFF4CCA9((ushort)uVar1);
 return;
}

/* @@ 0xFFF4CD00 sub_FFF4CD00 | 27B | ghidra | callers(1): sub_FFF4CEA3 */
void sub_FFF4CD00(undefined1 *param_1)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = (undefined1 *)sub_FFF4D2A1();
 for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = *param_1;
  puVar1 = puVar1 + 1;
  param_1 = param_1 + 1;
 }
 sub_FFF4D1E9(6);
 sub_FFF4D28F();
 sub_FFF3EFEA();
 return;
}

/* @@ 0xFFF4CD1B sub_FFF4CD1B | 107B | ghidra | callers(0):  | strings:          */
undefined4 sub_FFF4CD1B(undefined1 *param_1,undefined1 *param_2)
{
 undefined1 *puVar1;
 bool bVar2;
 int iVar3;
 undefined4 uVar4;
 puVar1 = &DAT_0000e6d9;
 for (iVar3 = 8; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *param_1;
  puVar1 = puVar1 + 1;
  param_1 = param_1 + 1;
 }
 iVar3 = sub_FFF7B5FB(&DAT_0000e6d9,"        ",8);
 if (iVar3 == 0) {
  sub_FFF10FAE(0xd,'\x01',0);
  *param_2 = 2;
  uVar4 = 0;
 }
 else {
  iVar3 = sub_FFF4CD86(&DAT_0000e6d9);
  if (iVar3 == 0) {
   bVar2 = sub_FFF4C976();
   if (bVar2) {
    *param_2 = 0;
   }
   else {
    *param_2 = 4;
   }
  }
  else {
   *param_2 = 2;
  }
  sub_FFF4C660();
  sub_FFF4D82A();
  uVar4 = 2;
 }
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 return uVar4;
}

/* @@ 0xFFF4CD86 sub_FFF4CD86 | 71B | ghidra | callers(1): sub_FFF4CD1B | strings: CQCQCQ   */
undefined4 sub_FFF4CD86(char *param_1)
{
 byte bVar1;
 int iVar2;
 undefined4 uVar3;
 iVar2 = sub_FFF7B5FB(param_1,"CQCQCQ  ",8);
 uVar3 = 0;
 if (iVar2 == 0) {
  sub_FFF4CC77();
  bVar1 = DAT_0000e6d8;
 }
 else if ((*param_1 == '/') && (iVar2 = sub_FFF4D14F(), iVar2 == 0)) {
  uVar3 = 1;
  bVar1 = DAT_0000e6d8;
 }
 else {
  sub_FFF4D5B8(param_1);
  bVar1 = DAT_0000e6d8 | 0x80;
  if (*param_1 == '/') {
   bVar1 = DAT_0000e6d8 | 0xc0;
  }
 }
 DAT_0000e6d8 = bVar1;
 return uVar3;
}

/* @@ 0xFFF4CDCD sub_FFF4CDCD | 107B | ghidra | callers(0):  | strings:          */
undefined4 sub_FFF4CDCD(undefined1 *param_1,undefined1 *param_2)
{
 undefined1 *puVar1;
 bool bVar2;
 int iVar3;
 undefined4 uVar4;
 puVar1 = &DAT_0000e6d9;
 for (iVar3 = 8; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *param_1;
  puVar1 = puVar1 + 1;
  param_1 = param_1 + 1;
 }
 iVar3 = sub_FFF7B5FB(&DAT_0000e6d9,"        ",8);
 if (iVar3 == 0) {
  sub_FFF10FAE(0xd,'\x01',0);
  *param_2 = 2;
  uVar4 = 0;
 }
 else {
  iVar3 = sub_FFF4CE38(&DAT_0000e6d9);
  if (iVar3 == 0) {
   bVar2 = sub_FFF4C976();
   if (bVar2) {
    *param_2 = 0;
   }
   else {
    *param_2 = 4;
   }
  }
  else {
   *param_2 = 2;
  }
  sub_FFF4C660();
  sub_FFF4D82A();
  uVar4 = 2;
 }
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 return uVar4;
}

/* @@ 0xFFF4CE38 sub_FFF4CE38 | 107B | ghidra | callers(1): sub_FFF4CDCD | strings: CQCQCQ   */
undefined4 sub_FFF4CE38(char *param_1)
{
 int iVar1;
 char *pcVar2;
 undefined1 *puVar3;
 char *pcVar4;
 undefined1 *puVar5;
 undefined4 uVar6;
 char local_10 [5];
 undefined1 auStack_b [3];
 iVar1 = sub_FFF7B5FB(param_1,"CQCQCQ  ",8);
 uVar6 = 0;
 if (iVar1 == 0) {
  sub_FFF4CC77();
 }
 else {
  iVar1 = sub_FFF4D14F();
  pcVar2 = local_10;
  pcVar4 = local_10;
  if (iVar1 == 0) {
   uVar6 = 1;
  }
  else {
   for (iVar1 = 8; iVar1 != 0; iVar1 = iVar1 + -1) {
    *pcVar2 = *param_1;
    pcVar2 = pcVar2 + 1;
    param_1 = param_1 + 1;
   }
   if (local_10[0] != '/') {
    pcVar2 = local_10 + 1;
    iVar1 = 6;
    if ((int)local_10 < (int)pcVar2) {
     puVar3 = auStack_b + 1;
     puVar5 = auStack_b;
     for (; iVar1 != 0; iVar1 = iVar1 + -1) {
      *puVar3 = *puVar5;
      puVar3 = puVar3 + -1;
      puVar5 = puVar5 + -1;
     }
    }
    else {
     for (; iVar1 != 0; iVar1 = iVar1 + -1) {
      *pcVar2 = *pcVar4;
      pcVar2 = pcVar2 + 1;
      pcVar4 = pcVar4 + 1;
     }
    }
    local_10[0] = '/';
   }
   sub_FFF4D5B8(local_10);
   DAT_0000e6d8 = DAT_0000e6d8 | 0xc0;
  }
 }
 return uVar6;
}

/* @@ 0xFFF4CEA3 sub_FFF4CEA3 | 134B | ghidra | callers(1): sub_FFF4C985 */
void sub_FFF4CEA3(void)
{
 bool bVar4;
 int iVar1;
 undefined1 *puVar2;
 uint uVar3;
 undefined1 *puVar5;
 uint uVar6;
 byte bVar7;
 if ((DAT_0000e6d8 & 0x80) == 0) {
  return;
 }
 bVar4 = sub_FFF4D5BC();
 if (bVar4) {
  return;
 }
 DAT_0000e6d8 = DAT_0000e6d8 & 0x7f;
 bVar4 = sub_FFF4D5CD();
 if (bVar4) {
  iVar1 = sub_FFF4D5EF();
  bVar7 = 2;
  if (iVar1 == 0) goto LAB_fff4cf15;
  uVar6 = sub_FFF4D617();
  puVar2 = (undefined1 *)sub_FFF4D2A1();
  puVar5 = &DAT_0000e6d9;
  for (iVar1 = 8; iVar1 != 0; iVar1 = iVar1 + -1) {
   *puVar2 = *puVar5;
   puVar2 = puVar2 + 1;
   puVar5 = puVar5 + 1;
  }
  uVar3 = sub_FFF58F53((ushort)uVar6);
  sub_FFF4CC86((char)uVar3,(ushort)uVar6);
 }
 else {
  bVar4 = sub_FFF4D5DE();
  if (bVar4) {
   uVar6 = sub_FFF4D617();
   uVar6 = uVar6 & 0xff;
  }
  else {
   if ((DAT_0000e6d8 & 0x40) != 0) {
    sub_FFF4CD00(&DAT_0000e6d9);
    goto LAB_fff4cf13;
   }
   uVar6 = 0xff;
  }
  sub_FFF4CCC5(&DAT_0000e6d9,uVar6);
 }
LAB_fff4cf13:
 bVar7 = 4;
LAB_fff4cf15:
 sub_FFF4D82A();
 sub_FFF05BD0(bVar7);
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 return;
}

/* @@ 0xFFF4CF29 sub_FFF4CF29 | 206B | ghidra | callers(2): sub_FFF34425, sub_FFF344AC */
int sub_FFF4CF29(uint param_1,char param_2)
{
 int iVar1;
 int iVar2;
 bool bVar5;
 byte bVar6;
 ushort uVar4;
 uint uVar3;
 uint uVar7;
 int iVar8;
 undefined1 auStack_24 [7];
 char local_1d;
 char local_1c [7];
 char local_15;
 uVar3 = param_1 & 0xff;
 iVar1 = sub_FFF4D4E8(uVar3);
 iVar8 = 0;
 uVar7 = 0xffff;
 if (iVar1 == 1) {
  iVar2 = sub_FFF4D14F();
  if (((iVar2 != 0) && (uVar7 = sub_FFF4D4B0(uVar3), uVar7 < 900)) &&
   (bVar5 = sub_FFF4D283(uVar7), bVar5)) goto LAB_fff4cfb5;
 }
 else if (iVar1 == 2) {
  bVar6 = sub_FFF4D4CD(uVar3);
  uVar7 = (uint)bVar6;
  if (uVar7 < 200) {
   sub_FFF5AE35(auStack_24,uVar7);
   sub_FFF4D508(local_1c,uVar3);
   iVar2 = sub_FFF4D14F();
   if ((iVar2 != 0) || (local_1c[0] != '/')) {
    if (local_1d != local_15) {
     uVar7 = 0xffff;
    }
    goto LAB_fff4cfb5;
   }
  }
 }
 else {
  sub_FFF4D508(local_1c,uVar3);
  iVar2 = sub_FFF4D14F();
  if ((iVar2 != 0) || (local_1c[0] != '/')) goto LAB_fff4cfb5;
 }
 iVar8 = 1;
LAB_fff4cfb5:
 if ((param_2 == '\0') && (iVar8 == 0)) {
  if (uVar7 == 0xffff) {
   sub_FFF4D377(local_1c);
   sub_FFF4D1E9(4);
   sub_FFF4D28F();
   sub_FFF3EFEA();
  }
  else {
   uVar4 = (ushort)uVar7;
   if (iVar1 == 1) {
    uVar3 = sub_FFF58F53(uVar4);
    sub_FFF4CC86((char)uVar3,uVar4);
   }
   else {
    sub_FFF4CCA9(uVar4 & 0xff);
   }
  }
  sub_FFF4D82A();
 }
 return iVar8;
}

/* @@ 0xFFF4CFF7 sub_FFF4CFF7 | 73B | ghidra | callers(1): sub_FFF34336 */
void sub_FFF4CFF7(undefined1 *param_1,char param_2)
{
 byte in_R3;
 undefined1 auStack_10 [7];
 char local_9;
 if (param_2 == '\x01') {
  sub_FFF5AE35(auStack_10,(uint)in_R3);
  if (local_9 == param_1[7]) {
   sub_FFF4CCA9((ushort)in_R3);
   return;
  }
 }
 else if (param_2 != '\x03') {
  return;
 }
 sub_FFF4D377(param_1);
 sub_FFF4D1E9(3);
 sub_FFF4D28F();
 sub_FFF4D82A();
 sub_FFF3EFEA();
 DAT_0000e6e1 = DAT_0000e6e1 | 0x80;
 return;
}

/* @@ 0xFFF4D040 sub_FFF4D040 | 41B | ghidra | callers(1): sub_FFF341FC */
void sub_FFF4D040(undefined1 param_1,undefined2 param_2)
{
 sub_FFF4D0D7(0);
 sub_FFF4D0E1(param_1);
 sub_FFF4D119(param_2);
 sub_FFF4D1E1();
 sub_FFF4D82A();
 sub_FFF3EFC1();
 sub_FFF6626B();
 sub_FFF6F173();
 return;
}

/* @@ 0xFFF4D069 sub_FFF4D069 | 55B | ghidra | callers(1): sub_FFF34425 */
void sub_FFF4D069(uint param_1)
{
 uint uVar1;
 uint uVar2;
 uVar1 = sub_FFF4D3C2(param_1 & 0xff);
 if (uVar1 < 900) {
  sub_FFF4D0D7(2);
  uVar2 = sub_FFF58F53((ushort)uVar1);
  sub_FFF4D0E1((char)uVar2);
  sub_FFF4D119((ushort)uVar1);
  sub_FFF4D1E1();
  sub_FFF4D82A();
  sub_FFF3EFC1();
  sub_FFF6626B();
  sub_FFF6F173();
 }
 return;
}

/* @@ 0xFFF4D0A0 sub_FFF4D0A0 | 51B | ghidra | callers(1): sub_FFF34799 */
void sub_FFF4D0A0(uint param_1)
{
 short sVar3;
 undefined4 uVar1;
 uint uVar2;
 sVar3 = sub_FFF4D196(param_1 & 0xff);
 uVar1 = sub_FFF4D1DB(sVar3);
 sub_FFF4D0D7(1);
 uVar2 = sub_FFF58F53((ushort)uVar1);
 sub_FFF4D0E1((char)uVar2);
 sub_FFF4D119((ushort)uVar1);
 sub_FFF4D1E1();
 sub_FFF4D82A();
 sub_FFF3EFC1();
 sub_FFF6626B();
 sub_FFF6F173();
 return;
}

/* @@ 0xFFF4D0D3 sub_FFF4D0D3 | 4B | ghidra | callers(1): sub_FFF3B7AF */
undefined1 sub_FFF4D0D3(void)
{
 undefined1 uVar1;
 uVar1 = sub_FFF571D3();
 return uVar1;
}

/* @@ 0xFFF4D0D7 sub_FFF4D0D7 | 17B | ghidra | callers(3): sub_FFF4D040, sub_FFF4D069, sub_FFF4D0A0 */
void sub_FFF4D0D7(undefined1 param_1)
{
 sub_FFF571DE(param_1);
 return;
}

/* @@ 0xFFF4D0DD sub_FFF4D0DD | 4B | ghidra | callers(3): sub_FFF37FD2, sub_FFF518BD, sub_FFF51B28 */
undefined1 sub_FFF4D0DD(void)
{
 undefined1 uVar1;
 uVar1 = sub_FFF571E9();
 return uVar1;
}

/* @@ 0xFFF4D0E1 sub_FFF4D0E1 | 6B | ghidra | callers(3): sub_FFF4D040, sub_FFF4D069, sub_FFF4D0A0 */
void sub_FFF4D0E1(undefined1 param_1)
{
 sub_FFF571F5(param_1);
 return;
}

/* @@ 0xFFF4D0E7 sub_FFF4D0E7 | 144B | ghidra | callers(3): sub_FFF3C954, sub_FFF4D226, sub_FFF51A23 */
int sub_FFF4D0E7(char param_1)
{
 char cVar1;
 if (param_1 == '\0') {
  cVar1 = '\x01';
 }
 else {
  cVar1 = '\x02';
 }
 cVar1 = sub_FFF59865(cVar1);
 return (int)cVar1;
}

/* @@ 0xFFF4D0F5 sub_FFF4D0F5 | 137B | ghidra | callers(8): sub_FFF37FCC, sub_FFF4D22C, sub_FFF4DB72, sub_FFF5185C, sub_FFF5192B */
uint sub_FFF4D0F5(uint param_1,char param_2)
{
 uint uVar1;
 char cVar2;
 if (param_2 == '\0') {
  cVar2 = '\x01';
 }
 else {
  cVar2 = '\x02';
 }
 uVar1 = sub_FFF598E7(param_1 & 0xff,cVar2);
 return uVar1;
}

/* @@ 0xFFF4D105 sub_FFF4D105 | 16B | ghidra | callers(0):  */
void sub_FFF4D105(uint param_1,char param_2)
{
 char cVar1;
 if (param_2 == '\0') {
  cVar1 = '\x01';
 }
 else {
  cVar1 = '\x02';
 }
 sub_FFF59960(param_1 & 0xff,cVar1);
 return;
}

/* @@ 0xFFF4D115 sub_FFF4D115 | 4B | ghidra | callers(2): sub_FFF51B28, sub_FFF522DE */
undefined2 sub_FFF4D115(void)
{
 undefined2 uVar1;
 uVar1 = sub_FFF57201();
 return uVar1;
}

/* @@ 0xFFF4D119 sub_FFF4D119 | 6B | ghidra | callers(3): sub_FFF4D040, sub_FFF4D069, sub_FFF4D0A0 */
void sub_FFF4D119(undefined2 param_1)
{
 sub_FFF5720E(param_1);
 return;
}

