/* @@ 0xFFF5E8B9 sub_FFF5E8B9 | 33B | ghidra | callers(2): sub_FFF691DF, sub_FFF69424 */
void sub_FFF5E8B9(void)
{
 int iVar1;
 undefined1 *puVar2;
 undefined1 *puVar3;
 iVar1 = 4;
 puVar2 = &DAT_00001360;
 puVar3 = &DAT_000115b2;
 do {
  *puVar3 = 0;
  *puVar2 = 0;
  puVar2[0x14] = 0;
  puVar3 = puVar3 + 0x15;
  puVar2 = puVar2 + 0x30;
  iVar1 = iVar1 + -1;
 } while (iVar1 != 0);
 return;
}

/* @@ 0xFFF5E8DA sub_FFF5E8DA | 19B | ghidra | callers(1): sub_FFF697B6 */
void sub_FFF5E8DA(void)
{
 int iVar1;
 undefined1 *puVar2;
 iVar1 = 4;
 puVar2 = &DAT_0001153a;
 do {
  *puVar2 = 0;
  puVar2 = puVar2 + 0x1e;
  iVar1 = iVar1 + -1;
 } while (iVar1 != 0);
 return;
}

/* @@ 0xFFF5E8ED sub_FFF5E8ED | 45B | ghidra | callers(1): sub_FFF5F6C0 */
int sub_FFF5E8ED(void)
{
 int iVar1;
 int iVar2;
 int iVar3;
 iVar1 = sub_FFF5D47F(&DAT_0001163b);
 if (iVar1 == 0) {
  iVar3 = 4;
  iVar2 = 0;
  do {
   sub_FFF5DB7D((int)(&DAT_0001153a + iVar2),0xf);
   iVar2 = iVar2 + 0x1e;
   iVar3 = iVar3 + -1;
  } while (iVar3 != 0);
 }
 return iVar1;
}

/* @@ 0xFFF5E91A sub_FFF5E91A | 37B | ghidra | callers(1): sub_FFF5F6C0 */
int sub_FFF5E91A(uint param_1)
{
 int iVar1;
 undefined1 auStack_8 [4];
 sub_FFF5DB71(param_1);
 iVar1 = sub_FFF5E522(auStack_8,(uint)(byte)(&DAT_fff9ce07)[param_1 & 0xff],0);
 sub_FFF5DB77(iVar1);
 return iVar1;
}

/* @@ 0xFFF5E93F sub_FFF5E93F | 27B | ghidra | callers(1): sub_FFF5F6C0 */
int sub_FFF5E93F(void)
{
 int iVar1;
 undefined1 auStack_38 [56];
 sub_FFF5CDFA(auStack_38);
 iVar1 = sub_FFF5E2BC(&DAT_0001163b,auStack_38);
 if (iVar1 == 0) {
  iVar1 = sub_FFF5E772();
 }
 return iVar1;
}

/* @@ 0xFFF5E95A sub_FFF5E95A | 161B | ghidra | callers(1): sub_FFF5F6C0 */
int sub_FFF5E95A(void)
{
 int iVar1;
 uint uVar2;
 undefined4 extraout_R3;
 undefined4 extraout_R3_00;
 undefined4 uVar3;
 undefined4 extraout_R4;
 undefined4 extraout_R4_00;
 undefined4 uVar4;
 undefined1 auStack_70 [12];
 undefined4 local_64;
 undefined1 auStack_38 [36];
 uint local_14;
 sub_FFF5CDFA(auStack_70);
 local_64 = DAT_00001510;
 iVar1 = sub_FFF5D742(&DAT_0001163b,(int)auStack_38);
 if (iVar1 == 0) {
  uVar3 = extraout_R3;
  uVar4 = extraout_R4;
  if ((local_14 & 1) != 0) {
   local_14 = local_14 & 0xfffffffe;
   uVar2 = sub_FFF613B5(&DAT_0001163b,auStack_38);
   iVar1 = sub_FFF5CF5E(uVar2,'D');
   uVar3 = extraout_R3_00;
   uVar4 = extraout_R4_00;
   if (iVar1 != 0) {
    return iVar1;
   }
  }
  uVar2 = sub_FFF6133D(&DAT_0001163b,auStack_70,uVar3,uVar4);
  iVar1 = sub_FFF5CF5E(uVar2,'D');
  if (iVar1 == 0) {
   iVar1 = sub_FFF650D7(&DAT_0001163b);
   if (iVar1 == 1) {
    DAT_0000143c = 0;
    DAT_000116a4 = 0;
   }
   DAT_00011608 = 1;
   iVar1 = sub_FFF5E772();
   DAT_0001161d = 1;
   DAT_0001161e = 1;
   DAT_0001161f = 1;
   DAT_00011620 = 1;
  }
 }
 return iVar1;
}

/* @@ 0xFFF5E9FB sub_FFF5E9FB | 145B | ghidra | callers(3): sub_FFF5ED70, sub_FFF63319, sub_FFF634B1 */
void sub_FFF5E9FB(int param_1,int param_2)
{
 undefined1 *puVar1;
 int *piVar2;
 int *piVar3;
 int iVar4;
 uint *puVar5;
 int iVar6;
 int iVar7;
 int iVar8;
 int *piVar9;
 int *piVar10;
 undefined1 auStack_38 [8];
 int local_30;
 uint *local_2c;
 int local_28;
 int local_24;
 local_28 = param_1 + 4;
 local_30 = 0;
 iVar7 = 0;
 while (iVar7 < param_2) {
  piVar10 = (int *)(local_30 + param_1);
  puVar5 = (uint *)(local_28 + local_30);
  iVar6 = iVar7 + 1;
  local_24 = iVar6;
  iVar8 = iVar6 * 8;
  local_2c = puVar5;
  for (; iVar6 < param_2; iVar6 = iVar6 + 1) {
   if (*(uint *)(local_28 + iVar8) < *puVar5) {
    piVar9 = (int *)(param_1 + iVar8);
    if ((DAT_00001498 != (short *)0x0) && (*DAT_00001498 != -1)) {
     if (DAT_0000149c == *piVar9) {
      *DAT_00001498 = (short)iVar7;
     }
     else if (DAT_0000149c == *piVar10) {
      *DAT_00001498 = (short)iVar6;
     }
    }
    puVar1 = auStack_38;
    piVar2 = piVar10;
    for (iVar4 = 8; iVar4 != 0; iVar4 = iVar4 + -1) {
     *puVar1 = *(undefined1 *)piVar2;
     puVar1 = puVar1 + 1;
     piVar2 = (int *)((int)piVar2 + 1);
    }
    piVar2 = piVar10;
    piVar3 = piVar9;
    for (iVar4 = 8; iVar4 != 0; iVar4 = iVar4 + -1) {
     *(undefined1 *)piVar2 = *(undefined1 *)piVar3;
     piVar2 = (int *)((int)piVar2 + 1);
     piVar3 = (int *)((int)piVar3 + 1);
    }
    puVar1 = auStack_38;
    for (iVar4 = 8; iVar4 != 0; iVar4 = iVar4 + -1) {
     *(undefined1 *)piVar9 = *puVar1;
     piVar9 = (int *)((int)piVar9 + 1);
     puVar1 = puVar1 + 1;
    }
   }
   iVar8 = iVar8 + 8;
  }
  local_30 = local_30 + 8;
  iVar7 = local_24;
 }
 return;
}

/* @@ 0xFFF5EA8C sub_FFF5EA8C | 107B | ghidra | callers(1): sub_FFF5ED70 */
void sub_FFF5EA8C(int param_1,int param_2)
{
 int iVar1;
 undefined1 *puVar2;
 undefined1 *puVar3;
 int iVar4;
 int iVar5;
 undefined1 *puVar6;
 int iVar7;
 int iVar8;
 undefined1 auStack_3c [20];
 int local_28;
 char *local_24;
 iVar4 = 0;
 local_28 = param_1 + 4;
 iVar8 = 0;
 while (iVar4 < param_2) {
  iVar4 = iVar4 + 1;
  local_24 = (char *)(local_28 + iVar8);
  iVar5 = iVar4 * 0x14;
  for (iVar7 = iVar4; iVar7 < param_2; iVar7 = iVar7 + 1) {
   iVar1 = sub_FFF7B5FB(local_24,(char *)(local_28 + iVar5),0xf);
   if (0 < iVar1) {
    puVar2 = auStack_3c;
    puVar3 = (undefined1 *)(iVar8 + param_1);
    for (iVar1 = 0x14; iVar1 != 0; iVar1 = iVar1 + -1) {
     *puVar2 = *puVar3;
     puVar2 = puVar2 + 1;
     puVar3 = puVar3 + 1;
    }
    puVar6 = (undefined1 *)(param_1 + iVar5);
    puVar2 = (undefined1 *)(iVar8 + param_1);
    puVar3 = puVar6;
    for (iVar1 = 0x14; iVar1 != 0; iVar1 = iVar1 + -1) {
     *puVar2 = *puVar3;
     puVar2 = puVar2 + 1;
     puVar3 = puVar3 + 1;
    }
    puVar2 = auStack_3c;
    for (iVar1 = 0x14; iVar1 != 0; iVar1 = iVar1 + -1) {
     *puVar6 = *puVar2;
     puVar6 = puVar6 + 1;
     puVar2 = puVar2 + 1;
    }
   }
   iVar5 = iVar5 + 0x14;
  }
  iVar8 = iVar8 + 0x14;
 }
 return;
}

/* @@ 0xFFF5EAF7 sub_FFF5EAF7 | 26B | ghidra | callers(1): sub_FFF5E2CC */
void sub_FFF5EAF7(undefined4 param_1,undefined2 param_2)
{
 DAT_00001428 = param_1;
 DAT_0000693a = param_2;
 DAT_00011608 = 0;
 return;
}

/* @@ 0xFFF5EB11 sub_FFF5EB11 | 9B | ghidra | callers(1): sub_FFF63319 */
void sub_FFF5EB11(undefined4 param_1)
{
 DAT_00001428 = param_1;
 return;
}

/* @@ 0xFFF5EB1A sub_FFF5EB1A | 13B | ghidra | callers(1): sub_FFF63AAA */
void sub_FFF5EB1A(int param_1)
{
 DAT_000014bc = DAT_000014bc + param_1;
 return;
}

/* @@ 0xFFF5EB27 sub_FFF5EB27 | 25B | ghidra | callers(1): sub_FFF62DB2 */
void sub_FFF5EB27(undefined2 param_1,undefined4 param_2)
{
 DAT_0000693c = param_1;
 DAT_000014c0 = param_2;
 DAT_0000142c = param_2;
 return;
}

/* @@ 0xFFF5EB40 sub_FFF5EB40 | 17B | ghidra | callers(4): sub_FFF69424, sub_FFF6B639, sub_FFF6B68D, sub_FFF6BC85 */
void sub_FFF5EB40(undefined2 param_1,undefined2 param_2)
{
 DAT_0000693a = param_1;
 DAT_0000693c = param_2;
 return;
}

/* @@ 0xFFF5EB51 sub_FFF5EB51 | 326B | ghidra | callers(1): sub_FFF5EE5C */
undefined4 sub_FFF5EB51(void)
{
 char cVar1;
 char cVar2;
 char *pcVar3;
 char *pcVar4;
 int iVar5;
 bool bVar6;
 if ((DAT_00011626 == '\x01') && (DAT_00011608 == '\0')) {
  if (DAT_00001484 != (undefined4 *)0x0) {
   *DAT_00001484 = DAT_00001428;
  }
  if (DAT_0000148c != (undefined4 *)0x0) {
   *DAT_0000148c = DAT_000014bc;
  }
  if (DAT_00001488 != (undefined4 *)0x0) {
   *DAT_00001488 = DAT_000014c0;
  }
  if (DAT_00001498 != (undefined2 *)0x0) {
   *DAT_00001498 = DAT_0000693a;
  }
 }
 else {
  if (DAT_00011626 != '\x02') {
   return 1;
  }
  if (DAT_00011625 == '\x01') {
   pcVar3 = &DAT_00011672;
   bVar6 = DAT_00011672 == '\0';
   if (!bVar6) {
    pcVar4 = &DAT_00011609;
    iVar5 = -1;
    while (iVar5 != 0) {
     cVar1 = *pcVar3;
     cVar2 = *pcVar4;
     pcVar3 = pcVar3 + 1;
     pcVar4 = pcVar4 + 1;
     iVar5 = iVar5 + -1;
     bVar6 = cVar1 == cVar2;
     if ((cVar1 != cVar2) || (cVar1 == '\0')) break;
    }
    if (bVar6) {
     if (DAT_00001484 != (undefined4 *)0x0) {
      *DAT_00001484 = DAT_00001428;
     }
     if (DAT_0000148c != (undefined4 *)0x0) {
      *DAT_0000148c = DAT_000014bc;
     }
     if (DAT_00001488 != (undefined4 *)0x0) {
      *DAT_00001488 = DAT_000014c0;
     }
     if (DAT_00001498 != (undefined2 *)0x0) {
      *DAT_00001498 = DAT_0000693c;
     }
     DAT_0000142c = DAT_000014c0;
     return 0;
    }
   }
  }
  if (DAT_00011625 != '\x02') {
   return 1;
  }
  if (DAT_00011689 != '\0') {
   return 1;
  }
  if (DAT_0000148c != (undefined4 *)0x0) {
   *DAT_0000148c = DAT_000014c4;
  }
  if (DAT_00001488 != (undefined4 *)0x0) {
   *DAT_00001488 = DAT_000014c8;
  }
  DAT_0000142c = DAT_000014c8;
 }
 return 0;
}

/* @@ 0xFFF5EC97 sub_FFF5EC97 | 217B | ghidra | callers(1): sub_FFF5EE5C */
undefined4 sub_FFF5EC97(undefined4 param_1)
{
 undefined4 *puVar1;
 uint uVar2;
 undefined4 uVar3;
 undefined *puVar4;
 undefined2 in_stack_ffffffe6;
 undefined4 uStack_c;
 puVar1 = &uStack_c;
 puVar4 = (undefined *)0x0;
 if (DAT_00011625 == '\x01') {
  if ((DAT_00011626 == '\x02') || (DAT_00011626 == '\0')) {
   puVar4 = sub_FFF64B09();
   puVar1 = sub_FFF64B17();
  }
  else {
   puVar4 = sub_FFF64B10();
   puVar1 = sub_FFF64B1E();
  }
 }
 else if (DAT_00011625 == '\x06') {
  puVar4 = sub_FFF6D89D();
  puVar1 = sub_FFF6D896();
 }
 else if (DAT_00011625 == '\x05') {
  puVar4 = sub_FFF6EC0C();
  puVar1 = sub_FFF6EC05();
 }
 else if (DAT_00011625 == '\a') {
  puVar4 = sub_FFF6FE38();
  puVar1 = sub_FFF6FE31();
 }
 else if (DAT_00011625 == '\b') {
  puVar4 = sub_FFF6FE38();
  puVar1 = sub_FFF6FE2A();
 }
 uVar2 = sub_FFF6142D(param_1,DAT_00001484,DAT_00001488,DAT_0000148c,
           CONCAT13(DAT_00011625,CONCAT12(DAT_00011626,in_stack_ffffffe6)),puVar1,puVar4
           ,DAT_0000150c);
 sub_FFF5CF5E(uVar2,'D');
 uVar2 = sub_FFF61405(param_1);
 uVar3 = sub_FFF5CF5E(uVar2,'D');
 return uVar3;
}

/* @@ 0xFFF5ED70 sub_FFF5ED70 | 236B | ghidra | callers(1): sub_FFF5EE5C */
void sub_FFF5ED70(void)
{
 char cVar1;
 char *pcVar2;
 char *pcVar3;
 int iVar4;
 if (DAT_00011626 == '\x01') {
  sub_FFF5E9FB(0x7000000,*DAT_00001484);
  DAT_00001428 = *DAT_00001484;
  DAT_000014bc = *DAT_0000148c;
  DAT_0000693a = *DAT_00001498;
  return;
 }
 if (DAT_00011626 != '\x02') {
  return;
 }
 iVar4 = *DAT_00001488;
 if (DAT_00011625 == '\x01') {
  sub_FFF5E9FB(0x7000fa0,iVar4);
  pcVar2 = &DAT_00011609;
  pcVar3 = &DAT_00011672;
  iVar4 = -1;
  do {
   if (iVar4 == 0) break;
   cVar1 = *pcVar3;
   pcVar3 = pcVar3 + 1;
   *pcVar2 = cVar1;
   pcVar2 = pcVar2 + 1;
   iVar4 = iVar4 + -1;
  } while (cVar1 != '\0');
  DAT_0000693c = *DAT_00001498;
  DAT_000014c0 = *DAT_00001488;
 }
 else {
  if (DAT_00011625 != '\x02') {
   DAT_0000142c = iVar4;
   return;
  }
  sub_FFF5EA8C(0x7003520,iVar4);
  DAT_00011689 = 0;
  DAT_000014c4 = *DAT_0000148c;
  DAT_000014c8 = *DAT_00001488;
 }
 DAT_0000142c = *DAT_00001488;
 return;
}

/* @@ 0xFFF5EE5C sub_FFF5EE5C | 118B | ghidra | callers(1): sub_FFF5F6C0 */
int sub_FFF5EE5C(void)
{
 int iVar1;
 uint uVar2;
 undefined1 auStack_40 [12];
 undefined4 local_34;
 undefined4 local_8;
 iVar1 = sub_FFF5EB51();
 if (iVar1 == 0) {
  iVar1 = 0;
 }
 else {
  if ((DAT_00011626 == '\x01') || ((DAT_00011626 == '\x02' && (DAT_00011625 == '\x01')))) {
   DAT_00011608 = 0;
  }
  sub_FFF5CDFA(auStack_40);
  local_34 = DAT_00001510;
  uVar2 = sub_FFF613DD(&DAT_0001163b,&local_8,auStack_40);
  iVar1 = sub_FFF5CF5E(uVar2,'D');
  if (iVar1 == 0) {
   iVar1 = sub_FFF5EC97(local_8);
   if (DAT_000116a8 == '\x01') {
    iVar1 = 0;
   }
   else {
    sub_FFF5ED70();
   }
  }
 }
 return iVar1;
}

/* @@ 0xFFF5EED2 sub_FFF5EED2 | 190B | ghidra | callers(1): sub_FFF5F6C0 | strings: C:\IC-7100\VoiceTx\voicetx1.wav */
int sub_FFF5EED2(void)
{
 uint uVar1;
 int iVar2;
 undefined1 *puVar3;
 int iVar4;
 undefined1 auStack_40 [12];
 undefined4 local_34;
 sub_FFF5CDFA(auStack_40);
 local_34 = DAT_00001510;
 uVar1 = sub_FFF614EE(&DAT_0001163b,auStack_40);
 iVar2 = sub_FFF5CF5E(uVar1,'F');
 if (iVar2 != 0) {
  return iVar2;
 }
 if (DAT_00011688 == '\x01') {
  DAT_00011609 = 0;
 }
 else if (DAT_00011688 == '\x02') {
  DAT_00011689 = 1;
 }
 else {
  uVar1 = 0;
  do {
   iVar2 = sub_FFF7B5FB("C:\\IC-7100\\VoiceTx\\voicetx1.wav" + uVar1 * 0x20,&DAT_0001163b,0x20);
   if (iVar2 == 0) {
    iVar4 = uVar1 * 0x18;
    (&DAT_000017a8)[iVar4] = 0;
    puVar3 = &DAT_000017a9 + iVar4;
    for (iVar2 = 0x10; iVar2 != 0; iVar2 = iVar2 + -1) {
     *puVar3 = 0x20;
     puVar3 = puVar3 + 1;
    }
    (&DAT_000017ba)[iVar4] = 0;
    break;
   }
   uVar1 = uVar1 + 1 & 0xff;
  } while (uVar1 < 4);
 }
 iVar2 = sub_FFF5E772();
 DAT_0001161d = 1;
 DAT_0001161e = 1;
 DAT_0001161f = 1;
 DAT_00011620 = 1;
 return iVar2;
}

/* @@ 0xFFF5EF90 sub_FFF5EF90 | 138B | ghidra | callers(1): sub_FFF5F2D9 */
int sub_FFF5EF90(void)
{
 uint uVar1;
 int iVar2;
 undefined4 *puVar3;
 undefined4 *extraout_R4;
 undefined1 local_1c [4];
 undefined4 local_18 [2];
 int local_10;
 undefined1 auStack_c [4];
 undefined1 auStack_8 [4];
 undefined1 auStack_4 [4];
 local_1c[0] = 0;
 local_18[0] = 0x73643000;
 puVar3 = &DAT_000017a4;
 if (0 < DAT_000017a4) {
  uVar1 = sub_FFF616CE(local_18,auStack_8,auStack_c,&local_10);
  iVar2 = sub_FFF5CF5E(uVar1,'D');
  puVar3 = extraout_R4;
  if ((iVar2 == 0) && (local_10 == 0)) {
   return -0x12;
  }
 }
 uVar1 = sub_FFF6162E(local_18,3,local_1c,puVar3);
 DAT_00011624 = (undefined1)uVar1;
 iVar2 = sub_FFF5CF5E(uVar1,'D');
 DAT_00001450 = 0xff;
 DAT_00011624 = 0;
 if (iVar2 == 0) {
  iVar2 = sub_FFF5E522(auStack_4,0xff,1);
 }
 return iVar2;
}

/* @@ 0xFFF5F01A sub_FFF5F01A | 431B | ghidra | callers(1): sub_FFF5F2D9 | strings: C:\IC-7100\Voice */
int sub_FFF5F01A(uint param_1)
{
 uint uVar1;
 char cVar2;
 char *pcVar3;
 uint uVar4;
 undefined4 *puVar5;
 undefined *puVar6;
 undefined *puVar7;
 char *pcVar8;
 int iVar9;
 undefined2 in_stack_ffffff36;
 uint uVar10;
 undefined2 uVar11;
 byte abStack_bc [8];
 char acStack_b4 [20];
 char acStack_a0 [64];
 undefined1 auStack_60 [56];
 undefined4 local_28;
 undefined4 local_24;
 undefined4 local_20;
 undefined4 local_1c;
 undefined1 auStack_18 [4];
 sub_FFF665AA(abStack_bc);
 uVar1 = param_1 & 0xff;
 sub_FFF64E63(acStack_b4,abStack_bc,*(&PTR_DAT_fff87720)[uVar1 * 0x12]);
 pcVar3 = acStack_a0;
 iVar9 = -1;
 do {
  if (iVar9 == 0) break;
  cVar2 = *pcVar3;
  pcVar3 = pcVar3 + 1;
  iVar9 = iVar9 + -1;
 } while (cVar2 != '\0');
 pcVar8 = acStack_b4;
 pcVar3 = pcVar3 + -1;
 do {
  if (iVar9 == 0) break;
  cVar2 = *pcVar8;
  pcVar8 = pcVar8 + 1;
  *pcVar3 = cVar2;
  pcVar3 = pcVar3 + 1;
  iVar9 = iVar9 + -1;
 } while (cVar2 != '\0');
 sub_FFF5CDFA(auStack_60);
 uVar4 = sub_FFF613DD("C:\\IC-7100\\Voice",&local_28,auStack_60);
 iVar9 = sub_FFF5CF5E(uVar4,'D');
 if (iVar9 == -5) {
  *(undefined4 *)(&PTR_DAT_fff87730)[uVar1 * 0x12] = 0;
  *(undefined4 *)(&PTR_DAT_fff8772c)[uVar1 * 0x12] = 0;
 }
 else if (iVar9 == 0) {
  sub_FFF5DCD5((char *)0x0);
  puVar7 = (&PTR_DAT_fff87730)[uVar1 * 0x12];
  puVar5 = sub_FFF64B1E();
  puVar6 = sub_FFF64B10();
  uVar10 = CONCAT22(0x101,in_stack_ffffff36);
  uVar4 = sub_FFF6142D(local_28,puVar7,&local_20,&local_24,uVar10,puVar5,puVar6,0);
  uVar11 = (undefined2)uVar10;
  iVar9 = sub_FFF5CF5E(uVar4,'D');
  uVar4 = sub_FFF61405(local_28);
  sub_FFF5CF5E(uVar4,'D');
  if (iVar9 == 0) {
   pcVar3 = acStack_a0;
   *(undefined4 *)(&PTR_DAT_fff87748)[uVar1 * 0x12] =
     *(undefined4 *)(&PTR_DAT_fff87730)[uVar1 * 0x12];
   pcVar8 = "C:\\IC-7100\\Voice";
   *(undefined4 *)(&PTR_DAT_fff87744)[uVar1 * 0x12] = local_20;
   iVar9 = -1;
   *(undefined4 *)(&PTR_DAT_fff87738)[uVar1 * 0x12] = local_24;
   *(&PTR_DAT_fff8774c)[uVar1 * 0x12] = 0;
   *(undefined2 *)(&PTR_DAT_fff8773c)[uVar1 * 0x12] = 0xffff;
   do {
    if (iVar9 == 0) break;
    cVar2 = *pcVar8;
    pcVar8 = pcVar8 + 1;
    *pcVar3 = cVar2;
    pcVar3 = pcVar3 + 1;
    iVar9 = iVar9 + -1;
   } while (cVar2 != '\0');
   local_1c = 0;
   sub_FFF1AEBA((byte *)&local_1c,(byte *)(acStack_b4 + 3),6);
   pcVar3 = acStack_a0;
   *(undefined4 *)(&PTR_DAT_fff87724)[uVar1 * 0x12] = local_1c;
   iVar9 = -1;
   do {
    if (iVar9 == 0) break;
    cVar2 = *pcVar3;
    pcVar3 = pcVar3 + 1;
    iVar9 = iVar9 + -1;
   } while (cVar2 != '\0');
   pcVar8 = acStack_b4;
   pcVar3 = pcVar3 + -1;
   do {
    if (iVar9 == 0) break;
    cVar2 = *pcVar8;
    pcVar8 = pcVar8 + 1;
    *pcVar3 = cVar2;
    pcVar3 = pcVar3 + 1;
    iVar9 = iVar9 + -1;
   } while (cVar2 != '\0');
   sub_FFF5CDFA(auStack_60);
   uVar4 = sub_FFF613DD(acStack_a0,&local_28,auStack_60);
   iVar9 = sub_FFF5CF5E(uVar4,'D');
   if (iVar9 == -5) {
    *(undefined4 *)(&PTR_DAT_fff8772c)[uVar1 * 0x12] = 0;
    *(&PTR_DAT_fff87728)[uVar1 * 0x12] = 0;
   }
   else if (iVar9 == 0) {
    *(&PTR_DAT_fff87728)[uVar1 * 0x12] = 1;
    sub_FFF5DCAB((char *)0x0);
    puVar5 = sub_FFF64B17();
    puVar7 = sub_FFF64B09();
    uVar4 = sub_FFF6142D(local_28,auStack_18,&PTR_DAT_fff8772c + uVar1 * 0x12,&local_24,
              CONCAT22(0x102,uVar11),puVar5,puVar7,local_1c);
    iVar9 = sub_FFF5CF5E(uVar4,'D');
    uVar4 = sub_FFF61405(local_28);
    sub_FFF5CF5E(uVar4,'D');
    if (iVar9 == 0) {
     *(&PTR_DAT_fff87750)[uVar1 * 0x12] = 0;
    }
    *(undefined2 *)(&PTR_DAT_fff87740)[uVar1 * 0x12] = 0xffff;
   }
  }
 }
 return iVar9;
}

/* @@ 0xFFF5F1C9 sub_FFF5F1C9 | 272B | ghidra | callers(1): sub_FFF5F2D9 | strings: C:\IC-7100\RxLog; C:\IC-7100\QsoLog; C:\IC-7100\Decode\Rtty */
int sub_FFF5F1C9(char param_1)
{
 char cVar1;
 char *pcVar2;
 char *pcVar3;
 uint uVar4;
 undefined4 *puVar5;
 undefined *puVar6;
 char *pcVar7;
 int iVar8;
 undefined2 in_stack_ffffff56;
 uint uVar9;
 undefined2 uVar10;
 char acStack_9c [64];
 undefined1 auStack_5c [4];
 undefined1 auStack_58 [4];
 undefined1 auStack_54 [4];
 undefined1 auStack_50 [56];
 undefined4 local_18;
 pcVar7 = acStack_9c;
 pcVar2 = acStack_9c;
 pcVar3 = acStack_9c;
 if (param_1 == '\0') {
  pcVar2 = "C:\\IC-7100\\RxLog";
  iVar8 = 0x11;
  do {
   if (iVar8 == 0) break;
   cVar1 = *pcVar2;
   pcVar2 = pcVar2 + 1;
   *pcVar7 = cVar1;
   pcVar7 = pcVar7 + 1;
   iVar8 = iVar8 + -1;
  } while (cVar1 != '\0');
 }
 else if (param_1 == '\x01') {
  pcVar7 = "C:\\IC-7100\\QsoLog";
  iVar8 = 0x12;
  do {
   if (iVar8 == 0) break;
   cVar1 = *pcVar7;
   pcVar7 = pcVar7 + 1;
   *pcVar2 = cVar1;
   pcVar2 = pcVar2 + 1;
   iVar8 = iVar8 + -1;
  } while (cVar1 != '\0');
 }
 else {
  pcVar7 = "C:\\IC-7100\\Decode\\Rtty";
  iVar8 = 0x17;
  do {
   if (iVar8 == 0) break;
   cVar1 = *pcVar7;
   pcVar7 = pcVar7 + 1;
   *pcVar3 = cVar1;
   pcVar3 = pcVar3 + 1;
   iVar8 = iVar8 + -1;
  } while (cVar1 != '\0');
 }
 sub_FFF5CDFA(auStack_50);
 uVar4 = sub_FFF613DD(acStack_9c,&local_18,auStack_50);
 iVar8 = sub_FFF5CF5E(uVar4,'D');
 if ((iVar8 != -5) && (iVar8 == 0)) {
  if (param_1 == '\0') {
   puVar5 = sub_FFF6D896();
   puVar6 = sub_FFF6D89D();
   uVar4 = CONCAT22(0x602,in_stack_ffffff56);
  }
  else if (param_1 == '\x01') {
   puVar5 = sub_FFF6EC05();
   puVar6 = sub_FFF6EC0C();
   uVar4 = CONCAT22(0x502,in_stack_ffffff56);
  }
  else {
   puVar5 = sub_FFF6FE31();
   puVar6 = sub_FFF6FE38();
   uVar9 = CONCAT22(0x702,in_stack_ffffff56);
   uVar4 = sub_FFF6142D(local_18,auStack_5c,auStack_58,auStack_54,uVar9,puVar5,puVar6,0);
   uVar10 = (undefined2)uVar9;
   sub_FFF5CF5E(uVar4,'D');
   puVar5 = sub_FFF6FE2A();
   puVar6 = sub_FFF6FE38();
   uVar4 = CONCAT22(0x802,uVar10);
  }
  uVar4 = sub_FFF6142D(local_18,auStack_5c,auStack_58,auStack_54,uVar4,puVar5,puVar6,0);
  iVar8 = sub_FFF5CF5E(uVar4,'D');
  uVar4 = sub_FFF61405(local_18);
  sub_FFF5CF5E(uVar4,'D');
 }
 return iVar8;
}

/* @@ 0xFFF5F2D9 sub_FFF5F2D9 | 224B | ghidra | callers(1): sub_FFF5F6C0 */
undefined4 sub_FFF5F2D9(void)
{
 int iVar1;
 undefined1 *puVar2;
 int iVar3;
 undefined4 uVar4;
 undefined1 *puVar5;
 int iVar6;
 iVar1 = sub_FFF5EF90();
 if (iVar1 == 0) {
  DAT_00011a27 = 0;
  sub_FFF5E772();
  DAT_0001161d = 1;
  DAT_0001161e = 1;
  DAT_0001161f = 1;
  DAT_00011620 = 1;
  DAT_000120bd = 0;
  DAT_00012783 = 0;
  DAT_00012b9d = 0;
  sub_FFF64ADB('\0');
  sub_FFF64AAD('\0');
  DAT_000116a7 = 0;
  sub_FFF6D8A4();
  sub_FFF6EC13();
  sub_FFF6FE3F();
  iVar1 = 0;
  puVar5 = &DAT_000017a8;
  iVar6 = 4;
  do {
   *puVar5 = 0;
   puVar2 = &DAT_000017a9 + iVar1;
   for (iVar3 = 0x10; iVar3 != 0; iVar3 = iVar3 + -1) {
    *puVar2 = 0x20;
    puVar2 = puVar2 + 1;
   }
   puVar5[0x11] = 0;
   puVar5[0x12] = 0;
   iVar1 = iVar1 + 0x18;
   puVar5 = puVar5 + 0x18;
   iVar6 = iVar6 + -1;
  } while (iVar6 != 0);
  sub_FFF5F01A(0);
  DAT_00011689 = 1;
  DAT_000014c4 = 0;
  DAT_000014c8 = 0;
  sub_FFF5F1C9('\0');
  sub_FFF5F1C9('\x01');
  iVar1 = sub_FFF5F1C9('\x02');
  if (iVar1 == -5) {
   return 0;
  }
 }
 if (iVar1 == 0) {
  uVar4 = 0;
 }
 else {
  uVar4 = 0xffffffee;
 }
 return uVar4;
}

/* @@ 0xFFF5F3B9 sub_FFF5F3B9 | 42B | ghidra | callers(1): sub_FFF5F6C0 */
undefined4 sub_FFF5F3B9(void)
{
 uint uVar1;
 int iVar2;
 undefined4 uVar3;
 undefined4 local_8 [2];
 local_8[0] = 0x73643000;
 uVar1 = sub_FFF6167E(local_8,0);
 iVar2 = sub_FFF5CF5E(uVar1,'D');
 if (iVar2 == 0) {
  uVar3 = 0;
 }
 else {
  uVar1 = sub_FFF6167E(local_8,1);
  uVar3 = sub_FFF5CF5E(uVar1,'D');
 }
 return uVar3;
}

/* @@ 0xFFF5F3E3 sub_FFF5F3E3 | 322B | ghidra | callers(1): sub_FFF5F6C0 */
undefined4 sub_FFF5F3E3(void)
{
 char *pcVar1;
 short sVar2;
 char *pcVar3;
 uint uVar4;
 undefined *puVar5;
 byte *pbVar6;
 bool bVar7;
 byte bVar8;
 char *pcVar9;
 byte *pbVar10;
 int iVar11;
 undefined4 uVar12;
 byte abStack_b8 [8];
 byte abStack_b0 [20];
 undefined1 auStack_9c [20];
 byte local_88;
 byte local_6c [12];
 byte abStack_60 [8];
 byte local_58 [4];
 undefined1 auStack_54 [8];
 byte *local_4c;
 short local_48;
 char local_46;
 undefined4 local_28;
 undefined4 local_24;
 byte local_20 [4];
 uVar12 = 0;
 local_20[0] = 0;
 pcVar3 = DAT_00001490;
 for (iVar11 = 0xf; pcVar1 = DAT_00001490, iVar11 != 0; iVar11 = iVar11 + -1) {
  *pcVar3 = ' ';
  pcVar3 = pcVar3 + 1;
 }
 sub_FFF665AA(abStack_b8);
 pcVar9 = "SET";
 pcVar3 = pcVar1;
 for (iVar11 = 3; iVar11 != 0; iVar11 = iVar11 + -1) {
  *pcVar3 = *pcVar9;
  pcVar3 = pcVar3 + 1;
  pcVar9 = pcVar9 + 1;
 }
 pcVar1[3] = '2';
 pcVar1[4] = '0';
 sub_FFF1ACD2(pcVar1 + 5,abStack_b8,3);
 local_4c = abStack_b0;
 local_24 = 0;
 while( true ) {
  local_28 = local_24;
  local_48 = 0x14;
  uVar4 = sub_FFF61476(DAT_000014a0,auStack_54);
  puVar5 = (undefined *)sub_FFF5CF0D(uVar4);
  if (puVar5 != (undefined *)0x0) break;
  if (local_46 == '\x03') {
   pbVar6 = local_6c;
   pbVar10 = abStack_b0;
   for (iVar11 = 0x14; sVar2 = local_48, iVar11 != 0; iVar11 = iVar11 + -1) {
    *pbVar6 = *pbVar10;
    pbVar6 = pbVar6 + 1;
    pbVar10 = pbVar10 + 1;
   }
   local_28 = local_24;
   local_48 = 0x14;
   uVar4 = sub_FFF61476(DAT_000014a0,auStack_54);
   iVar11 = sub_FFF5CF0D(uVar4);
   if (((iVar11 == 0) && (sVar2 == 0x12)) && (local_46 == '\x01')) {
    sub_FFF5D03E(auStack_9c,(int)auStack_54);
    bVar7 = sub_FFF5D1D9((int)auStack_9c,"ICF",(uint)local_88);
    if (bVar7) {
     iVar11 = 0xb;
     pbVar6 = local_6c;
     do {
      bVar8 = sub_FFF1AF4C(*pbVar6);
      *pbVar6 = bVar8;
      iVar11 = iVar11 + -1;
      pbVar6 = pbVar6 + 1;
     } while (iVar11 != 0);
     iVar11 = sub_FFF7B5FB(DAT_00001490,(char *)local_6c,0xb);
     if ((iVar11 == 0) && (iVar11 = sub_FFF1AF11((char *)local_58,abStack_60,2), iVar11 == 0))
     {
      local_20[0] = (local_20[0] < local_58[0]) * local_58[0] +
             (local_20[0] >= local_58[0]) * local_20[0];
     }
    }
   }
  }
 }
 if (puVar5 == &DAT_ffffb97e) {
  pcVar9 = "Set";
  pcVar3 = DAT_00001490;
  for (iVar11 = 3; iVar11 != 0; iVar11 = iVar11 + -1) {
   *pcVar3 = *pcVar9;
   pcVar3 = pcVar3 + 1;
   pcVar9 = pcVar9 + 1;
  }
  if (local_20[0] != 99) {
   local_20[0] = local_20[0] + 1;
  }
  pcVar1[0xb] = '_';
  sub_FFF1AD00(pcVar1 + 0xc,local_20,1);
 }
 else {
  uVar12 = 0xffffffed;
 }
 return uVar12;
}

/* @@ 0xFFF5F525 sub_FFF5F525 | 41B | ghidra | callers(2): sub_FFF5E2C9, sub_FFF5F6C0 */
int sub_FFF5F525(byte *param_1)
{
 uint uVar1;
 int iVar2;
 undefined1 auStack_38 [36];
 undefined4 local_14;
 sub_FFF5D642(param_1,auStack_38);
 local_14 = 0;
 uVar1 = sub_FFF6153E(param_1,auStack_38);
 iVar2 = sub_FFF5CF5E(uVar1,'F');
 if ((iVar2 != 0) && (iVar2 == -5)) {
  iVar2 = -8;
 }
 return iVar2;
}

/* @@ 0xFFF5F54E sub_FFF5F54E | 20B | ghidra | callers(2): sub_FFF5F6C0, sub_FFF6DE63 */
int sub_FFF5F54E(byte *param_1,undefined4 *param_2)
{
 int iVar1;
 undefined1 auStack_38 [20];
 undefined4 local_24;
 iVar1 = sub_FFF5D642(param_1,auStack_38);
 *param_2 = local_24;
 return (int)(char)iVar1;
}

/* @@ 0xFFF5F562 sub_FFF5F562 | 44B | ghidra | callers(1): sub_FFF5F6C0 */
undefined4 sub_FFF5F562(void)
{
 uint uVar1;
 undefined4 uVar2;
 undefined *puVar3;
 puVar3 = DAT_00001554;
 if (DAT_00001554 == (undefined *)0x0) {
  sub_FFF5CDFA(&DAT_0000151c);
  puVar3 = &DAT_0000151c;
 }
 uVar1 = sub_FFF614C6(&DAT_0001163b,0,puVar3);
 uVar2 = sub_FFF5CF5E(uVar1,'F');
 return uVar2;
}

/* @@ 0xFFF5F58E sub_FFF5F58E | 58B | ghidra | callers(1): sub_FFF5F6C0 */
undefined4 sub_FFF5F58E(void)
{
 uint uVar1;
 undefined4 uVar2;
 undefined *puVar3;
 puVar3 = DAT_00001554;
 if (DAT_00001554 == (undefined *)0x0) {
  sub_FFF5CDFA(&DAT_0000151c);
  puVar3 = &DAT_0000151c;
 }
 uVar1 = sub_FFF61566(&DAT_0001163b,DAT_000014a4,DAT_000014a8,puVar3);
 uVar2 = sub_FFF5CF5E(uVar1,'F');
 return uVar2;
}

/* @@ 0xFFF5F5C8 sub_FFF5F5C8 | 41B | ghidra | callers(1): sub_FFF5F6C0 */
undefined4 sub_FFF5F5C8(void)
{
 uint uVar1;
 undefined4 uVar2;
 uVar1 = sub_FFF615DE(DAT_000014ac,DAT_000014b0,DAT_000014b4,DAT_000014b8);
 uVar2 = sub_FFF5CF5E(uVar1,'F');
 return uVar2;
}

/* @@ 0xFFF5F5F1 sub_FFF5F5F1 | 41B | ghidra | callers(1): sub_FFF5F6C0 */
undefined4 sub_FFF5F5F1(void)
{
 uint uVar1;
 undefined4 uVar2;
 uVar1 = sub_FFF615B6(DAT_000014ac,DAT_000014b0,DAT_000014b4,DAT_000014b8);
 uVar2 = sub_FFF5CF5E(uVar1,'F');
 return uVar2;
}

/* @@ 0xFFF5F61A sub_FFF5F61A | 19B | ghidra | callers(1): sub_FFF5F6C0 */
undefined4 sub_FFF5F61A(undefined4 param_1)
{
 uint uVar1;
 undefined4 uVar2;
 uVar1 = sub_FFF6158E(DAT_000014ac,0);
 uVar2 = sub_FFF5CF5E(uVar1,'F');
 return uVar2;
}

/* @@ 0xFFF5F62D sub_FFF5F62D | 41B | ghidra | callers(1): sub_FFF5F6C0 */
undefined4 sub_FFF5F62D(void)
{
 uint uVar1;
 undefined4 uVar2;
 uVar1 = sub_FFF616F6(DAT_000014ac,DAT_000014b0,DAT_000014b4,DAT_000014b8);
 uVar2 = sub_FFF5CF5E(uVar1,'F');
 return uVar2;
}

/* @@ 0xFFF5F656 sub_FFF5F656 | 35B | ghidra | callers(1): sub_FFF5F6C0 */
undefined4 sub_FFF5F656(void)
{
 uint uVar1;
 undefined4 uVar2;
 uVar1 = sub_FFF61606(DAT_000014ac,DAT_000014b4,0,DAT_000014b8);
 uVar2 = sub_FFF5CF5E(uVar1,'F');
 return uVar2;
}

/* @@ 0xFFF5F679 sub_FFF5F679 | 71B | ghidra | callers(2): sub_FFF4308A, sub_FFF5F6C0 */
undefined4 sub_FFF5F679(undefined4 param_1,undefined4 param_2,undefined4 param_3)
{
 undefined4 uVar1;
 int iVar2;
 DAT_0001153a = 0;
 DAT_00001360 = 0;
 DAT_00001374 = 0;
 DAT_00001420 = 0;
def_FFF5F6BE:
 DAT_00011621 = 0;
 do {
  uVar1 = sub_FFF0068C(6);
  switch(DAT_00011621) {
  case 1:
   iVar2 = sub_FFF5E91A((uint)DAT_00011623);
   break;
  case 2:
   iVar2 = sub_FFF5E8ED();
   break;
  case 3:
   iVar2 = sub_FFF5E93F();
   break;
  case 4:
   iVar2 = sub_FFF5E95A();
   break;
  default:
   goto def_FFF5F6BE;
  case 6:
   iVar2 = sub_FFF5E825();
   break;
  case 7:
   iVar2 = sub_FFF5F562();
   break;
  case 0xf:
   iVar2 = sub_FFF5EED2();
   break;
  case 0x11:
   iVar2 = sub_FFF5F2D9();
   break;
  case 0x12:
   sub_FFF5E772();
   goto def_FFF5F6BE;
  case 0x16:
   iVar2 = sub_FFF5F3B9();
   break;
  case 0x1b:
   iVar2 = sub_FFF5EE5C();
   break;
  case 0x1c:
   iVar2 = sub_FFF5D5D6(uVar1);
   break;
  case 0x1d:
   iVar2 = sub_FFF5F3E3();
   break;
  case 0x1e:
   iVar2 = sub_FFF5D118(&DAT_0001163b);
   break;
  case 0x1f:
   iVar2 = sub_FFF5F525(&DAT_0001163b);
   break;
  case 0x22:
   iVar2 = sub_FFF5E7DB();
   break;
  case 0x23:
   iVar2 = sub_FFF5F58E();
   break;
  case 0x24:
   iVar2 = sub_FFF5F5C8();
   break;
  case 0x25:
   iVar2 = sub_FFF5F5F1();
   break;
  case 0x26:
   iVar2 = sub_FFF5F61A(uVar1);
   break;
  case 0x27:
   iVar2 = sub_FFF5F62D();
   break;
  case 0x28:
   iVar2 = sub_FFF5F656();
   break;
  case 0x29:
   iVar2 = sub_FFF5D840();
   break;
  case 0x2a:
   iVar2 = sub_FFF5D853();
   break;
  case 0x2b:
   iVar2 = sub_FFF5DFAA();
   break;
  case 0x2c:
   iVar2 = sub_FFF5E008(uVar1);
   break;
  case 0x2d:
   iVar2 = sub_FFF5E035(uVar1);
   break;
  case 0x2e:
   iVar2 = sub_FFF5DB4D(uVar1);
   break;
  case 0x2f:
   iVar2 = sub_FFF5F54E(&DAT_0001163b,DAT_000014b8);
   break;
  case 0x30:
   iVar2 = sub_FFF5D14A(&DAT_0001163b);
  }
  if ((iVar2 == 0) || (iVar2 == 1)) goto def_FFF5F6BE;
  DAT_00011622 = (undefined1)iVar2;
  DAT_00011621 = 0xff;
 } while( true );
}

/* @@ 0xFFF5F6C0 sub_FFF5F6C0 | 204B | ghidra | callers(0):  */
void sub_FFF5F6C0(void)
{
 undefined4 uVar1;
 int iVar2;
 byte *unaff_R6;
 undefined1 *unaff_R7;
code_r0xfff5f6c0:
 iVar2 = sub_FFF5F54E(unaff_R6,DAT_000014b8);
LAB_fff5f774:
 if ((iVar2 != 0) && (iVar2 != 1)) {
  DAT_00011622 = (undefined1)iVar2;
  *unaff_R7 = 0xff;
  goto LAB_fff5f6a6;
 }
 do {
  *unaff_R7 = 0;
LAB_fff5f6a6:
  uVar1 = sub_FFF0068C(6);
  switch(*unaff_R7) {
  case 1:
   goto switchD_fff5f6be_caseD_1;
  case 2:
   iVar2 = sub_FFF5E8ED();
   goto LAB_fff5f774;
  case 3:
   iVar2 = sub_FFF5E93F();
   goto LAB_fff5f774;
  case 4:
   iVar2 = sub_FFF5E95A();
   goto LAB_fff5f774;
  case 6:
   iVar2 = sub_FFF5E825();
   goto LAB_fff5f774;
  case 7:
   iVar2 = sub_FFF5F562();
   goto LAB_fff5f774;
  case 0xf:
   iVar2 = sub_FFF5EED2();
   goto LAB_fff5f774;
  case 0x11:
   iVar2 = sub_FFF5F2D9();
   goto LAB_fff5f774;
  case 0x12:
   sub_FFF5E772();
   break;
  case 0x16:
   iVar2 = sub_FFF5F3B9();
   goto LAB_fff5f774;
  case 0x1b:
   iVar2 = sub_FFF5EE5C();
   goto LAB_fff5f774;
  case 0x1c:
   iVar2 = sub_FFF5D5D6(uVar1);
   goto LAB_fff5f774;
  case 0x1d:
   iVar2 = sub_FFF5F3E3();
   goto LAB_fff5f774;
  case 0x1e:
   iVar2 = sub_FFF5D118(unaff_R6);
   goto LAB_fff5f774;
  case 0x1f:
   iVar2 = sub_FFF5F525(unaff_R6);
   goto LAB_fff5f774;
  case 0x22:
   iVar2 = sub_FFF5E7DB();
   goto LAB_fff5f774;
  case 0x23:
   iVar2 = sub_FFF5F58E();
   goto LAB_fff5f774;
  case 0x24:
   iVar2 = sub_FFF5F5C8();
   goto LAB_fff5f774;
  case 0x25:
   iVar2 = sub_FFF5F5F1();
   goto LAB_fff5f774;
  case 0x26:
   iVar2 = sub_FFF5F61A(uVar1);
   goto LAB_fff5f774;
  case 0x27:
   iVar2 = sub_FFF5F62D();
   goto LAB_fff5f774;
  case 0x28:
   iVar2 = sub_FFF5F656();
   goto LAB_fff5f774;
  case 0x29:
   iVar2 = sub_FFF5D840();
   goto LAB_fff5f774;
  case 0x2a:
   iVar2 = sub_FFF5D853();
   goto LAB_fff5f774;
  case 0x2b:
   iVar2 = sub_FFF5DFAA();
   goto LAB_fff5f774;
  case 0x2c:
   iVar2 = sub_FFF5E008(uVar1);
   goto LAB_fff5f774;
  case 0x2d:
   iVar2 = sub_FFF5E035(uVar1);
   goto LAB_fff5f774;
  case 0x2e:
   iVar2 = sub_FFF5DB4D(uVar1);
   goto LAB_fff5f774;
  case 0x2f:
   goto code_r0xfff5f6c0;
  case 0x30:
   iVar2 = sub_FFF5D14A(unaff_R6);
   goto LAB_fff5f774;
  }
 } while( true );
switchD_fff5f6be_caseD_1:
 iVar2 = sub_FFF5E91A((uint)DAT_00011623);
 goto LAB_fff5f774;
}

/* @@ 0xFFF5F78C sub_FFF5F78C | 287B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF5F78C(void)
{
 DAT_00011606 = 0;
 DAT_00011607 = 0;
 DAT_00011624 = 0;
 DAT_00011621 = 0;
 DAT_00001420 = 0;
 DAT_00001424 = 0;
 DAT_000014a0 = 0xffffffff;
 DAT_0001168b = 0;
 DAT_00001430 = 0;
 DAT_00001434 = 0;
 DAT_00001438 = 0;
 DAT_0000143c = 0;
 _DAT_07003cf8 = 0xffffffff;
 DAT_000014bc = 0;
 DAT_0000693a = 0xffff;
 DAT_0000693c = 0xffff;
 DAT_00011688 = 0;
 DAT_00011689 = 1;
 DAT_000014c4 = 0;
 DAT_000014c8 = 0;
 DAT_00011608 = 0;
 DAT_00011609 = 0;
 DAT_0001161d = 0;
 DAT_0001161e = 0;
 DAT_0001161f = 0;
 DAT_00011620 = 0;
 DAT_000014c0 = 0;
 _DAT_07003d40 = 0xffffffff;
 _DAT_07003d88 = 0xffffffff;
 _DAT_07003dd0 = 0xffffffff;
 _DAT_07003cf0 = 0xffffffff;
 _DAT_07003d38 = 0xffffffff;
 _DAT_07003d80 = 0xffffffff;
 _DAT_07003dc8 = 0xffffffff;
 _DAT_07003e10 = 0xffffffff;
 _DAT_07003e18 = 0xffffffff;
 return;
}

/* @@ 0xFFF5F8AB sub_FFF5F8AB | 34B | ghidra | callers(1): sub_FFF5FA59 */
void sub_FFF5F8AB(void)
{
 uint uVar1;
 uVar1 = 0;
 DAT_0000155c = 0;
 DAT_00001560 = 0;
 DAT_00001564 = 0;
 do {
  (&DAT_00001568)[uVar1] = 0;
  uVar1 = uVar1 + 1;
 } while (uVar1 < 0x1e0);
 return;
}

/* @@ 0xFFF5F8CD sub_FFF5F8CD | 65B | ghidra | callers(1): sub_FFF6129E */
undefined4 sub_FFF5F8CD(undefined1 param_1)
{
 if ((DAT_00001564 == DAT_00001560) && (DAT_0000155c != 0)) {
  return 0;
 }
 (&DAT_00001568)[DAT_00001564] = param_1;
 DAT_0000155c = DAT_0000155c + 1;
 DAT_00001564 = (DAT_00001564 + 1) % 0x1e0;
 return 1;
}

/* @@ 0xFFF5F90E sub_FFF5F90E | 67B | ghidra | callers(1): sub_FFF5FB2F */
undefined4 sub_FFF5F90E(undefined1 *param_1)
{
 if ((DAT_00001560 == DAT_00001564) && (DAT_0000155c == 0)) {
  return 0;
 }
 *param_1 = (&DAT_00001568)[DAT_00001560];
 DAT_0000155c = DAT_0000155c + -1;
 DAT_00001560 = (DAT_00001560 + 1) % 0x1e0;
 return 1;
}

/* @@ 0xFFF5F951 sub_FFF5F951 | 35B | ghidra | callers(1): sub_FFF5FA59 */
void sub_FFF5F951(void)
{
 int iVar1;
 int iVar2;
 DAT_00001748 = 0;
 iVar2 = 0;
 iVar1 = 10;
 do {
  *(undefined4 *)((int)&DAT_0000174c + iVar2) = 0;
  *(undefined4 *)((int)&DAT_00001750 + iVar2) = 0;
  iVar2 = iVar2 + 8;
  iVar1 = iVar1 + -1;
 } while (iVar1 != 0);
 return;
}

/* @@ 0xFFF5F974 sub_FFF5F974 | 113B | ghidra | callers(1): sub_FFF5FB2F */
undefined4 sub_FFF5F974(undefined4 param_1,undefined4 param_2)
{
 int iVar1;
 uint uVar2;
 if (DAT_00001748 == 10) {
  if (DAT_0000179c != 0x20002) {
   return 0;
  }
  DAT_00001748 = 9;
  iVar1 = 0;
  for (uVar2 = 0; uVar2 < DAT_00001748; uVar2 = uVar2 + 1) {
   *(undefined4 *)((int)&DAT_0000174c + iVar1) = *(undefined4 *)((int)&DAT_00001754 + iVar1);
   *(undefined4 *)((int)&DAT_00001750 + iVar1) = *(undefined4 *)((int)&DAT_00001758 + iVar1);
   iVar1 = iVar1 + 8;
  }
 }
 (&DAT_0000174c)[DAT_00001748 * 2] = param_1;
 (&DAT_00001750)[DAT_00001748 * 2] = param_2;
 DAT_00001748 = DAT_00001748 + 1;
 return 1;
}

/* @@ 0xFFF5F9E5 sub_FFF5F9E5 | 116B | ghidra | callers(1): sub_FFF5FAC8 */
undefined4 sub_FFF5F9E5(int *param_1)
{
 int iVar1;
 uint uVar2;
 if (DAT_00001748 != 0) {
  iVar1 = 0;
  for (uVar2 = 0; uVar2 < DAT_00001748; uVar2 = uVar2 + 1) {
   if (*param_1 == *(int *)((int)&DAT_0000174c + iVar1)) {
    iVar1 = uVar2 * 8;
    param_1[1] = (&DAT_00001750)[uVar2 * 2];
    DAT_00001748 = DAT_00001748 - 1;
    for (; uVar2 < DAT_00001748; uVar2 = uVar2 + 1) {
     *(undefined4 *)((int)&DAT_0000174c + iVar1) = *(undefined4 *)((int)&DAT_00001754 + iVar1);
     *(undefined4 *)((int)&DAT_00001750 + iVar1) = *(undefined4 *)((int)&DAT_00001758 + iVar1);
     iVar1 = iVar1 + 8;
    }
    (&DAT_0000174c)[DAT_00001748 * 2] = 0;
    (&DAT_00001750)[DAT_00001748 * 2] = 0;
    return 1;
   }
   iVar1 = iVar1 + 8;
  }
 }
 return 0;
}

/* @@ 0xFFF5FA59 sub_FFF5FA59 | 39B | ghidra | callers(1): sub_FFF1B9B1 */
undefined4 sub_FFF5FA59(void)
{
 DAT_0000179c = 0x20001;
 DAT_000017a4 = 0;
 DAT_000017a0 = 0x100;
 sub_FFF5F8AB();
 sub_FFF5F951();
 return 0;
}

/* @@ 0xFFF5FA80 sub_FFF5FA80 | 55B | ghidra | callers(0):  */
undefined4 sub_FFF5FA80(int param_1,uint param_2)
{
 if ((param_1 == 0x20000) && ((param_2 & 0x20000) != 0)) {
  if ((param_2 == 0x20001) || (param_2 == 0x20002)) {
   DAT_0000179c = param_2;
   return 0;
  }
  if (param_2 == 0x20000) {
   return DAT_0000179c;
  }
 }
 return 0xffffffff;
}

/* @@ 0xFFF5FAB7 sub_FFF5FAB7 | 17B | ghidra | callers(1): sub_FFF5D613 */
undefined4 sub_FFF5FAB7(char param_1)
{
 undefined4 uVar1;
 uVar1 = 0;
 if (param_1 == '\x14') {
  uVar1 = DAT_00002bdc;
 }
 return uVar1;
}

/* @@ 0xFFF5FAC8 sub_FFF5FAC8 | 103B | ghidra | callers(5): sub_FFF5CF0D, sub_FFF5CF5E, sub_FFF62817, sub_FFF6E3C4, sub_FFF6E406 */
undefined4 sub_FFF5FAC8(uint param_1,int param_2,undefined4 param_3,undefined4 *param_4)
{
 bool bVar1;
 int iVar2;
 undefined4 uVar3;
 int iVar4;
 uint local_1c;
 undefined4 local_18;
 bVar1 = true;
 iVar4 = 1;
 uVar3 = 2;
 local_1c = param_1;
 do {
  iVar2 = sub_FFF0068C(5);
  if (iVar2 == 0) {
   iVar2 = sub_FFF5F9E5((int *)&local_1c);
   sub_FFF00650(5);
   if (iVar2 == 1) {
    bVar1 = false;
    if ((param_1 & 0xff) != 0x14) {
     return local_18;
    }
    DAT_00002bdc = 0;
    uVar3 = local_18;
   }
   else {
    if (iVar4 == 0) {
     return 1;
    }
    sub_FFF0067D(1,1);
    sub_FFF0069B('\x01',0xfffe);
    uVar3 = 1;
   }
  }
  else if (param_2 == 0) {
   iVar4 = iVar4 + -1;
  }
 } while (bVar1);
 return uVar3;
}

/* @@ 0xFFF5FB2F sub_FFF5FB2F | 262B | ghidra | callers(1): sub_FFF43084 */
void sub_FFF5FB2F(void)
{
 code *pcVar1;
 int *piVar2;
 int iVar3;
 undefined1 *puVar4;
 int iVar5;
 undefined4 in_R4;
 undefined4 extraout_R4;
 undefined4 extraout_R4_00;
 uint uVar6;
 undefined1 auStack_70 [44];
 undefined4 uStack_44;
 int local_40;
 undefined4 local_3c;
 undefined4 local_10;
 undefined4 local_c;
 int local_8;
 undefined1 local_4 [4];
 do {
  do {
   piVar2 = &local_8;
   for (iVar5 = 4; iVar5 != 0; iVar5 = iVar5 + -1) {
    *(undefined1 *)piVar2 = 0;
    piVar2 = (int *)((int)piVar2 + 1);
   }
   uStack_44 = 0xfff5fb44;
   iVar3 = sub_FFF00614(1,&local_8,0,in_R4);
   iVar5 = local_8;
   in_R4 = extraout_R4;
  } while ((iVar3 != 0) ||
      (((((((((local_8 != 1 && (local_8 != 2)) && (local_8 != 3)) &&
         ((local_8 != 4 && (local_8 != 5)))) && (local_8 != 6)) &&
        (((local_8 != 7 && (local_8 != 8)) &&
        ((local_8 != 9 && (((local_8 != 10 && (local_8 != 0xb)) && (local_8 != 0xc))))))))
       && ((local_8 != 0xd && (local_8 != 0xe)))) &&
       (((local_8 != 0xf &&
        (((local_8 != 0x10 && (local_8 != 0x11)) &&
        ((local_8 != 0x12 &&
         (((local_8 != 0x13 && (local_8 != 0x19)) && (local_8 != 0x14)))))))) &&
       (((local_8 != 0x15 && (local_8 != 0x16)) && (local_8 != 0x17)))))) &&
      ((local_8 != 0x18 && (local_8 != 0x1a))))));
  uStack_44 = 0xfff5fbc5;
  sub_FFF0068C(4);
  do {
   uVar6 = 0;
   piVar2 = &local_40;
   do {
    uStack_44 = 0xfff5fbcf;
    iVar3 = sub_FFF5F90E(local_4);
    if (iVar3 == 0) {
     uStack_44 = 0xfff5fbd8;
     sub_FFF00650(4);
    }
    else {
     *(undefined1 *)piVar2 = local_4[0];
    }
    uVar6 = uVar6 + 1;
    piVar2 = (int *)((int)piVar2 + 1);
   } while (uVar6 < 0x30);
  } while (iVar5 != local_40);
  uStack_44 = 0xfff5fbf0;
  sub_FFF00650(4);
  pcVar1 = *(code **)(&DAT_fff876b0 + iVar5 * 4);
  puVar4 = auStack_70;
  piVar2 = &local_40;
  for (iVar5 = 0x30; iVar5 != 0; iVar5 = iVar5 + -1) {
   *puVar4 = *(undefined1 *)piVar2;
   puVar4 = puVar4 + 1;
   piVar2 = (int *)((int)piVar2 + 1);
  }
  local_c = (*pcVar1)();
  local_10 = local_3c;
  do {
   uStack_44 = 0xfff5fc17;
   sub_FFF0068C(5);
   uStack_44 = 0xfff5fc1e;
   iVar5 = sub_FFF5F974(local_10,local_c);
   uStack_44 = 0xfff5fc26;
   sub_FFF00650(5);
  } while (iVar5 != 1);
  uStack_44 = 0xfff5fc32;
  sub_FFF00641(1,1);
  in_R4 = extraout_R4_00;
 } while( true );
}

/* @@ 0xFFF5FC35 sub_FFF5FC35 | 3B | ghidra | callers(0):  */
undefined4 sub_FFF5FC35(void)
{
 return 0;
}

/* @@ 0xFFF5FC38 sub_FFF5FC38 | 27B | ghidra | callers(0):  */
void sub_FFF5FC38(void)
{
 uint uVar1;
 char *in_stack_0000000c;
 uint in_stack_00000010;
 undefined4 in_stack_00000014;
 uVar1 = 0x180;
 if ((in_stack_00000010 & 1) != 0) {
  uVar1 = 0x100;
 }
 sub_FFF78C7E(in_stack_0000000c,2,uVar1,in_stack_00000010,in_stack_00000014);
 return;
}

/* @@ 0xFFF5FC53 sub_FFF5FC53 | 183B | ghidra | callers(0):  */
undefined * sub_FFF5FC53(void)
{
 char cVar1;
 char cVar2;
 char *pcVar3;
 undefined *puVar4;
 undefined *puVar5;
 char *pcVar6;
 int iVar7;
 undefined4 extraout_R3;
 undefined4 uVar8;
 bool bVar9;
 undefined1 uStack00000000;
 char *in_stack_0000000c;
 undefined1 *in_stack_00000010;
 char acStack_78 [56];
 undefined1 auStack_40 [8];
 char *local_38;
 undefined2 local_34;
 char local_32;
 undefined4 local_14;
 undefined4 local_10;
 bVar9 = &uStack00000000 == (undefined1 *)0x78;
 pcVar6 = ".";
 iVar7 = -1;
 pcVar3 = in_stack_0000000c;
 while (iVar7 != 0) {
  cVar1 = *pcVar3;
  cVar2 = *pcVar6;
  pcVar3 = pcVar3 + 1;
  pcVar6 = pcVar6 + 1;
  iVar7 = iVar7 + -1;
  bVar9 = cVar1 == cVar2;
  if ((cVar1 != cVar2) || (cVar1 == '\0')) break;
 }
 if (!bVar9) {
  pcVar6 = "..";
  iVar7 = -1;
  pcVar3 = in_stack_0000000c;
  while (iVar7 != 0) {
   cVar1 = *pcVar3;
   cVar2 = *pcVar6;
   pcVar3 = pcVar3 + 1;
   pcVar6 = pcVar6 + 1;
   iVar7 = iVar7 + -1;
   bVar9 = cVar1 == cVar2;
   if ((cVar1 != cVar2) || (cVar1 == '\0')) break;
  }
  if (!bVar9) {
   puVar4 = sub_FFF78E48(in_stack_0000000c,in_stack_00000010);
   if (puVar4 == &DAT_ffffb9f5) {
    puVar5 = sub_FFF78A9E(in_stack_0000000c,0,0x100,in_stack_00000010);
    local_38 = acStack_78;
    local_14 = 0;
    uVar8 = extraout_R3;
    while ((local_34 = 0x37, puVar4 != &UNK_ffffb97d &&
       (pcVar3 = sub_FFF79322((int)puVar5,auStack_40,uVar8), 0 < (int)pcVar3))) {
     if (local_32 == '\x01') {
LAB_fff5fcdb:
      puVar4 = &UNK_ffffb97d;
     }
     else if (local_32 == '\x02') {
      pcVar6 = ".";
      iVar7 = -1;
      bVar9 = true;
      pcVar3 = local_38;
      while (iVar7 != 0) {
       cVar1 = *pcVar6;
       cVar2 = *pcVar3;
       pcVar6 = pcVar6 + 1;
       pcVar3 = pcVar3 + 1;
       iVar7 = iVar7 + -1;
       bVar9 = cVar1 == cVar2;
       if ((cVar1 != cVar2) || (cVar1 == '\0')) break;
      }
      if (!bVar9) {
       pcVar6 = "..";
       iVar7 = -1;
       pcVar3 = local_38;
       while (iVar7 != 0) {
        cVar1 = *pcVar6;
        cVar2 = *pcVar3;
        pcVar6 = pcVar6 + 1;
        pcVar3 = pcVar3 + 1;
        iVar7 = iVar7 + -1;
        bVar9 = cVar1 == cVar2;
        if ((cVar1 != cVar2) || (cVar1 == '\0')) break;
       }
       if (!bVar9) goto LAB_fff5fcdb;
      }
     }
     pcVar3 = local_38;
     for (iVar7 = 0x37; iVar7 != 0; iVar7 = iVar7 + -1) {
      *pcVar3 = '\0';
      pcVar3 = pcVar3 + 1;
     }
     local_14 = local_10;
     uVar8 = 0;
    }
    sub_FFF792EB((int)puVar5,0);
   }
   return puVar4;
  }
 }
 return &DAT_ffffb97c;
}

/* @@ 0xFFF5FD0A sub_FFF5FD0A | 51B | ghidra | callers(0):  */
undefined * sub_FFF5FD0A(void)
{
 char cVar1;
 char cVar2;
 char *pcVar3;
 undefined *puVar4;
 char *pcVar5;
 int iVar6;
 undefined1 in_ZF;
 char *in_stack_0000000c;
 undefined1 *in_stack_00000010;
 pcVar5 = ".";
 iVar6 = -1;
 pcVar3 = in_stack_0000000c;
 while (iVar6 != 0) {
  cVar1 = *pcVar3;
  cVar2 = *pcVar5;
  pcVar3 = pcVar3 + 1;
  pcVar5 = pcVar5 + 1;
  iVar6 = iVar6 + -1;
  in_ZF = cVar1 == cVar2;
  if ((cVar1 != cVar2) || (cVar1 == '\0')) break;
 }
 if (!(bool)in_ZF) {
  pcVar5 = "..";
  iVar6 = -1;
  pcVar3 = in_stack_0000000c;
  while (iVar6 != 0) {
   cVar1 = *pcVar3;
   cVar2 = *pcVar5;
   pcVar3 = pcVar3 + 1;
   pcVar5 = pcVar5 + 1;
   iVar6 = iVar6 + -1;
   in_ZF = cVar1 == cVar2;
   if ((cVar1 != cVar2) || (cVar1 == '\0')) break;
  }
  if (!(bool)in_ZF) {
   puVar4 = sub_FFF5FD3D(in_stack_0000000c,in_stack_00000010);
   return puVar4;
  }
 }
 return &DAT_ffffb97c;
}

/* @@ 0xFFF5FD3D sub_FFF5FD3D | 425B | ghidra | callers(1): sub_FFF5FD0A */
undefined * sub_FFF5FD3D(char *param_1,undefined1 *param_2)
{
 char cVar1;
 char cVar2;
 undefined1 *puVar3;
 undefined *puVar4;
 undefined *puVar5;
 char *pcVar6;
 char *pcVar7;
 int iVar8;
 bool bVar9;
 undefined1 auStack_158 [12];
 undefined4 local_14c;
 char acStack_120 [56];
 undefined1 auStack_e8 [8];
 char *local_e0;
 undefined2 local_dc;
 char local_da;
 undefined4 local_bc;
 undefined4 local_b8;
 char acStack_b4 [56];
 undefined1 auStack_7c [52];
 undefined1 auStack_48 [36];
 undefined4 local_24;
 puVar3 = auStack_158;
 for (iVar8 = 0x38; iVar8 != 0; iVar8 = iVar8 + -1) {
  *puVar3 = 0;
  puVar3 = puVar3 + 1;
 }
 puVar4 = sub_FFF78E48(param_1,param_2);
 if (puVar4 == &DAT_ffffb9f5) {
  puVar4 = (undefined *)0x0;
  local_24 = 0;
  puVar5 = sub_FFF78A9E(param_1,0,0x100,param_2);
  pcVar6 = acStack_120;
  local_dc = 0x37;
  local_bc = 0;
  local_e0 = pcVar6;
  for (iVar8 = 0x37; iVar8 != 0; iVar8 = iVar8 + -1) {
   *pcVar6 = '\0';
   pcVar6 = pcVar6 + 1;
  }
  while (pcVar6 = sub_FFF79322((int)puVar5,auStack_e8,0), 0 < (int)pcVar6) {
   if (local_da == '\x01') {
    iVar8 = -1;
    pcVar6 = acStack_b4;
    pcVar7 = param_1;
    do {
     if (iVar8 == 0) break;
     cVar2 = *pcVar7;
     pcVar7 = pcVar7 + 1;
     *pcVar6 = cVar2;
     pcVar6 = pcVar6 + 1;
     iVar8 = iVar8 + -1;
    } while (cVar2 != '\0');
    pcVar6 = acStack_b4;
    iVar8 = -1;
    do {
     if (iVar8 == 0) break;
     cVar2 = *pcVar6;
     pcVar6 = pcVar6 + 1;
     iVar8 = iVar8 + -1;
    } while (cVar2 != '\0');
    pcVar7 = "\\";
    pcVar6 = pcVar6 + -1;
    do {
     if (iVar8 == 0) break;
     cVar2 = *pcVar7;
     pcVar7 = pcVar7 + 1;
     *pcVar6 = cVar2;
     pcVar6 = pcVar6 + 1;
     iVar8 = iVar8 + -1;
    } while (cVar2 != '\0');
    pcVar6 = acStack_b4;
    iVar8 = -1;
    do {
     if (iVar8 == 0) break;
     cVar2 = *pcVar6;
     pcVar6 = pcVar6 + 1;
     iVar8 = iVar8 + -1;
    } while (cVar2 != '\0');
    pcVar6 = pcVar6 + -1;
    pcVar7 = local_e0;
    do {
     if (iVar8 == 0) break;
     cVar2 = *pcVar7;
     pcVar7 = pcVar7 + 1;
     *pcVar6 = cVar2;
     pcVar6 = pcVar6 + 1;
     iVar8 = iVar8 + -1;
    } while (cVar2 != '\0');
    sub_FFF5CDFA(auStack_158);
    local_14c = local_bc;
    puVar4 = sub_FFF78E48(acStack_b4,auStack_158);
    if (puVar4 == (undefined *)0x0) {
     puVar4 = (undefined *)0x0;
    }
    else {
     sub_FFF790A0(acStack_b4,auStack_7c);
     sub_FFF79182(acStack_b4,auStack_48);
     puVar4 = sub_FFF78E48(acStack_b4,auStack_158);
     if (puVar4 != (undefined *)0x0) {
      sub_FFF79182(acStack_b4,auStack_7c);
     }
    }
   }
   else if (local_da == '\x02') {
    pcVar7 = ".";
    iVar8 = -1;
    bVar9 = true;
    pcVar6 = local_e0;
    while (iVar8 != 0) {
     cVar2 = *pcVar6;
     cVar1 = *pcVar7;
     pcVar6 = pcVar6 + 1;
     pcVar7 = pcVar7 + 1;
     iVar8 = iVar8 + -1;
     bVar9 = cVar2 == cVar1;
     if ((cVar2 != cVar1) || (cVar2 == '\0')) break;
    }
    if (!bVar9) {
     pcVar7 = "..";
     iVar8 = -1;
     pcVar6 = local_e0;
     while (iVar8 != 0) {
      cVar2 = *pcVar6;
      cVar1 = *pcVar7;
      pcVar6 = pcVar6 + 1;
      pcVar7 = pcVar7 + 1;
      iVar8 = iVar8 + -1;
      bVar9 = cVar2 == cVar1;
      if ((cVar2 != cVar1) || (cVar2 == '\0')) break;
     }
     if (!bVar9) {
      iVar8 = -1;
      pcVar6 = acStack_b4;
      pcVar7 = param_1;
      do {
       if (iVar8 == 0) break;
       cVar2 = *pcVar7;
       pcVar7 = pcVar7 + 1;
       *pcVar6 = cVar2;
       pcVar6 = pcVar6 + 1;
       iVar8 = iVar8 + -1;
      } while (cVar2 != '\0');
      pcVar6 = acStack_b4;
      iVar8 = -1;
      do {
       if (iVar8 == 0) break;
       cVar2 = *pcVar6;
       pcVar6 = pcVar6 + 1;
       iVar8 = iVar8 + -1;
      } while (cVar2 != '\0');
      pcVar7 = "\\";
      pcVar6 = pcVar6 + -1;
      do {
       if (iVar8 == 0) break;
       cVar2 = *pcVar7;
       pcVar7 = pcVar7 + 1;
       *pcVar6 = cVar2;
       pcVar6 = pcVar6 + 1;
       iVar8 = iVar8 + -1;
      } while (cVar2 != '\0');
      pcVar6 = acStack_b4;
      iVar8 = -1;
      do {
       if (iVar8 == 0) break;
       cVar2 = *pcVar6;
       pcVar6 = pcVar6 + 1;
       iVar8 = iVar8 + -1;
      } while (cVar2 != '\0');
      pcVar6 = pcVar6 + -1;
      pcVar7 = local_e0;
      do {
       if (iVar8 == 0) break;
       cVar2 = *pcVar7;
       pcVar7 = pcVar7 + 1;
       *pcVar6 = cVar2;
       pcVar6 = pcVar6 + 1;
       iVar8 = iVar8 + -1;
      } while (cVar2 != '\0');
      sub_FFF5CDFA(auStack_158);
      local_14c = local_bc;
      puVar4 = sub_FFF5FD3D(acStack_b4,auStack_158);
     }
    }
   }
   if (puVar4 != (undefined *)0x0) {
    sub_FFF792EB((int)puVar5,0);
    return puVar4;
   }
   pcVar6 = local_e0;
   for (iVar8 = 0x37; iVar8 != 0; iVar8 = iVar8 + -1) {
    *pcVar6 = '\0';
    pcVar6 = pcVar6 + 1;
   }
   local_dc = 0x37;
   local_bc = local_b8;
  }
  sub_FFF792EB((int)puVar5,0);
  if (puVar4 == (undefined *)0x0) {
   puVar4 = sub_FFF78E48(param_1,param_2);
   if (puVar4 == (undefined *)0x0) {
    puVar4 = (undefined *)0x0;
   }
   else {
    sub_FFF790A0(param_1,auStack_7c);
    sub_FFF79182(param_1,auStack_48);
    puVar4 = sub_FFF78E48(param_1,param_2);
    if (puVar4 != (undefined *)0x0) {
     sub_FFF79182(param_1,auStack_7c);
    }
   }
  }
 }
 return puVar4;
}

/* @@ 0xFFF5FEE6 sub_FFF5FEE6 | 398B | ghidra | callers(1): sub_FFF60D85 */
void sub_FFF5FEE6(void)
{
 char *in_stack_0000000c;
 char *in_stack_00000010;
 sub_FFF78F1A(in_stack_0000000c,in_stack_00000010);
 return;
}

/* @@ 0xFFF5FEEE sub_FFF5FEEE | 64B | ghidra | callers(0):  */
void sub_FFF5FEEE(void)
{
 char *in_stack_0000000c;
 undefined1 *in_stack_00000010;
 undefined1 auStack_34 [24];
 undefined4 local_1c;
 undefined4 local_18;
 undefined4 local_14;
 sub_FFF790A0(in_stack_0000000c,auStack_34);
 if ((*(uint *)(in_stack_00000010 + 0x24) & 1) == 0) {
  *(undefined4 *)(in_stack_00000010 + 0x10) = 0x180;
 }
 else {
  *(undefined4 *)(in_stack_00000010 + 0x10) = 0x100;
 }
 if (*(int *)(in_stack_00000010 + 0x18) == 0) {
  *(undefined4 *)(in_stack_00000010 + 0x18) = local_1c;
 }
 if (*(int *)(in_stack_00000010 + 0x1c) == 0) {
  *(undefined4 *)(in_stack_00000010 + 0x1c) = local_18;
 }
 if (*(int *)(in_stack_00000010 + 0x20) == 0) {
  *(undefined4 *)(in_stack_00000010 + 0x20) = local_14;
 }
 sub_FFF79182(in_stack_0000000c,in_stack_00000010);
 return;
}

/* @@ 0xFFF5FF2E sub_FFF5FF2E | 23B | ghidra | callers(0):  */
int sub_FFF5FF2E(void)
{
 undefined *puVar1;
 char *in_stack_0000000c;
 undefined4 *in_stack_00000010;
 undefined1 *in_stack_00000014;
 puVar1 = sub_FFF78A9E(in_stack_0000000c,0,0x100,in_stack_00000014);
 *in_stack_00000010 = puVar1;
 return (uint)((int)puVar1 < 1) * (int)puVar1;
}

/* @@ 0xFFF5FF45 sub_FFF5FF45 | 8B | ghidra | callers(0):  */
void sub_FFF5FF45(undefined4 param_1,undefined4 param_2,undefined4 param_3)
{
 int in_stack_0000000c;
 sub_FFF792EB(in_stack_0000000c,0);
 return;
}

/* @@ 0xFFF5FF4D sub_FFF5FF4D | 163B | ghidra | callers(1): sub_FFF60456 */
void sub_FFF5FF4D(byte *param_1,byte *param_2)
{
 int iVar1;
 byte *pbVar2;
 byte *pbVar3;
 byte bVar5;
 int iVar4;
 do {
  if (*param_2 == 0) {
   *param_1 = 0;
   return;
  }
  iVar1 = sub_FFF7A5BE(param_2);
  bVar5 = *param_2;
  if (iVar1 == 1) {
   bVar5 = sub_FFF1AF4C(bVar5);
   *param_1 = bVar5;
LAB_fff5ffdd:
   iVar4 = 1;
  }
  else {
   if (iVar1 != 2) {
    *param_1 = bVar5;
    iVar1 = 1;
    goto LAB_fff5ffdd;
   }
   if (bVar5 == 0x82) {
    bVar5 = param_2[1];
    if (((bVar5 < 0x4f) || (0x58 < bVar5)) && ((bVar5 < 0x60 || (0x79 < bVar5)))) {
     if ((bVar5 < 0x81) || (0x9a < bVar5)) {
      iVar4 = 2;
      if ((int)param_2 < (int)param_1) {
       pbVar2 = param_1 + 1;
       pbVar3 = param_2 + 1;
       for (; iVar4 != 0; iVar4 = iVar4 + -1) {
        *pbVar2 = *pbVar3;
        pbVar2 = pbVar2 + -1;
        pbVar3 = pbVar3 + -1;
       }
      }
      else {
       pbVar2 = param_1;
       pbVar3 = param_2;
       for (; iVar4 != 0; iVar4 = iVar4 + -1) {
        *pbVar2 = *pbVar3;
        pbVar2 = pbVar2 + 1;
        pbVar3 = pbVar3 + 1;
       }
      }
      goto LAB_fff5ffd6;
     }
     bVar5 = bVar5 - 0x40;
    }
    else {
     bVar5 = bVar5 - 0x1f;
    }
    *param_1 = bVar5;
    goto LAB_fff5ffdd;
   }
   iVar4 = 2;
   if ((int)param_2 < (int)param_1) {
    pbVar2 = param_1 + 1;
    pbVar3 = param_2 + 1;
    for (; iVar4 != 0; iVar4 = iVar4 + -1) {
     *pbVar2 = *pbVar3;
     pbVar2 = pbVar2 + -1;
     pbVar3 = pbVar3 + -1;
    }
   }
   else {
    pbVar2 = param_1;
    pbVar3 = param_2;
    for (; iVar4 != 0; iVar4 = iVar4 + -1) {
     *pbVar2 = *pbVar3;
     pbVar2 = pbVar2 + 1;
     pbVar3 = pbVar3 + 1;
    }
   }
LAB_fff5ffd6:
   iVar4 = 2;
  }
  param_1 = param_1 + iVar4;
  param_2 = param_2 + iVar1;
 } while( true );
}

/* @@ 0xFFF5FFF0 sub_FFF5FFF0 | 253B | ghidra | callers(1): sub_FFF60775 */
void sub_FFF5FFF0(int param_1,undefined1 *param_2,int param_3,undefined1 *param_4,int param_5,
        undefined1 *param_6,int param_7,undefined1 *param_8,int param_9,
        undefined1 *param_10,int *param_11,int *param_12,char *param_13,char *param_14)
{
 uint uVar1;
 int iVar2;
 char cVar3;
 byte local_20;
 byte local_1f;
 byte local_1e;
 byte local_1c;
 byte local_1b;
 byte local_1a;
 byte local_18;
 undefined1 local_17;
 undefined1 local_16;
 undefined1 local_15;
 undefined1 local_14;
 short local_12;
 sub_FFF665AA(&local_20);
 cVar3 = *param_13;
 if ((((cVar3 == '\x03') || (cVar3 == '\x05')) || (cVar3 == '\x06')) ||
  ((cVar3 == '\a' || (cVar3 == '\b')))) {
  uVar1 = sub_FFF1A958((uint)local_20);
  local_12 = (short)uVar1 + 2000;
  uVar1 = sub_FFF1A958((uint)local_1f);
  local_14 = (undefined1)uVar1;
  uVar1 = sub_FFF1A958((uint)local_1e);
  local_15 = (undefined1)uVar1;
  uVar1 = sub_FFF1A958((uint)local_1c);
  local_16 = (undefined1)uVar1;
  uVar1 = sub_FFF1A958((uint)local_1b);
  local_17 = (undefined1)uVar1;
  uVar1 = sub_FFF1A958((uint)local_1a);
  local_18 = (byte)uVar1;
  iVar2 = sub_FFF7AA96(&local_18);
  *param_11 = iVar2;
 }
 else {
  if ((cVar3 != '\x01') || (*param_14 != '\x01')) goto LAB_fff60083;
  *param_12 = (uint)local_20 * 0x10000 + (uint)local_1f * 0x100 + 0x20000000 + (uint)local_1e;
 }
 cVar3 = *param_13;
LAB_fff60083:
 if (cVar3 == '\x03') {
  *(undefined4 *)(param_1 + 4) = 0xffffffff;
  for (iVar2 = 4; iVar2 != 0; iVar2 = iVar2 + -1) {
   *param_2 = 0xff;
   param_2 = param_2 + 1;
  }
  return;
 }
 if (cVar3 == '\x05') {
  *(undefined4 *)(param_5 + 4) = 0xffffffff;
  for (iVar2 = 4; iVar2 != 0; iVar2 = iVar2 + -1) {
   *param_6 = 0xff;
   param_6 = param_6 + 1;
  }
  return;
 }
 if (cVar3 == '\x06') {
  *(undefined4 *)(param_3 + 4) = 0xffffffff;
  for (iVar2 = 4; iVar2 != 0; iVar2 = iVar2 + -1) {
   *param_4 = 0xff;
   param_4 = param_4 + 1;
  }
  return;
 }
 if (cVar3 == '\b') {
  *(undefined4 *)(param_7 + 4) = 0xffffffff;
  for (iVar2 = 4; iVar2 != 0; iVar2 = iVar2 + -1) {
   *param_8 = 0xff;
   param_8 = param_8 + 1;
  }
  return;
 }
 if (cVar3 == '\a') {
  *(undefined4 *)(param_9 + 4) = 0xffffffff;
  for (iVar2 = 4; iVar2 != 0; iVar2 = iVar2 + -1) {
   *param_10 = 0xff;
   param_10 = param_10 + 1;
  }
 }
 return;
}

