/* @@ 0x00FFE0FC SubLoader_Entry | 176B | ghidra | callers(0):  */
void SubLoader_Entry(undefined4 param_1)
{
 bool bVar1;
 byte bVar3;
 undefined4 uVar2;
 uint uVar4;
 byte bVar5;
 char cVar6;
 undefined2 uVar7;
 short sVar9;
 undefined4 *puVar8;
 undefined1 local_res0;
 sVar9 = (short)&local_res0;
 uVar7 = (undefined2)((uint)&local_res0 >> 0x10);
 puVar8 = (undefined4 *)CONCAT22(uVar7,sVar9 + -0x112);
 cVar6 = (char)((uint)param_1 >> 8);
 bVar3 = (byte)param_1;
 *(undefined1 *)(puVar8 + 0x44) = 0;
 *(undefined1 *)((int)puVar8 + 0x10e) = 0;
 uVar4 = 1;
 bVar1 = false;
 puVar8[-1] = 0xffe11a;
 sub_FFE53E();
LAB_ram_00ffe11a:
 while( true ) {
  do {
   puVar8[-1] = 0xffe124;
   uVar2 = sub_FFE1AC((undefined1 *)CONCAT22(uVar7,sVar9 + -0x10a));
  } while ((char)uVar2 != '\0');
  bVar3 = *(byte *)(puVar8 + 2) ^ bVar3 + cVar6;
  *(byte *)(puVar8 + 2) = bVar3;
  cVar6 = cVar6 + '\x01';
  if (bVar3 == 0xfe) break;
  if (bVar3 == 0xfd) goto code_r0x00ffe142;
  if (bVar3 == 0xff) {
   bVar1 = true;
  }
  else if (uVar4 < 0x105) {
   bVar5 = bVar3;
   if (bVar1) {
    bVar5 = bVar3 | 0xf0;
    *(byte *)(puVar8 + 2) = bVar5;
   }
   bVar1 = false;
   *(byte *)(uVar4 + CONCAT22(uVar7,sVar9 + -0x108) + -1) = bVar5;
   uVar4 = uVar4 + 1;
  }
  else {
   uVar4 = 1;
  }
 }
 goto LAB_ram_00ffe1a4;
code_r0x00ffe142:
 if (1 < uVar4) {
  *puVar8 = CONCAT22(uVar7,sVar9 + -4);
  puVar8[1] = CONCAT22(uVar7,sVar9 + -2);
  puVar8[-1] = 0xffe16e;
  sub_FFE2A8((byte *)CONCAT22(uVar7,sVar9 + -0x108),uVar4);
LAB_ram_00ffe1a4:
  uVar4 = 1;
  bVar1 = false;
 }
 goto LAB_ram_00ffe11a;
}

/* @@ 0x00FFE1AC sub_FFE1AC | 106B | ghidra | callers(2): SubLoader_Entry, sub_FFE216 */
undefined4 sub_FFE1AC(undefined1 *param_1)
{
 undefined1 uVar1;
 byte bVar2;
 ushort uVar3;
 uint uVar4;
 uVar3 = (ushort)((uint)param_1 >> 0x10);
 uVar4 = CONCAT22(uVar3,0x100);
 bVar2 = DAT_ram_00ffffe0;
 if ((bVar2 >> 1 & 1) == 0) {
  bVar2 = DAT_ram_00ff0001;
  DAT_ram_00ff0001 = bVar2 | 0x40;
  bVar2 = DAT_ram_00ff055a;
  DAT_ram_00ff055a = bVar2 | 0x10;
  bVar2 = DAT_ram_00ffffea;
  DAT_ram_00ffffea = bVar2 & 0xdf;
  do {
   bVar2 = DAT_ram_00ffffe0;
  } while ((bVar2 >> 1 & 1) == 0);
  bVar2 = DAT_ram_00ff055c;
  if ((bVar2 & 0x78) != 0) {
   if ((bVar2 & 0x60) != 0) {
    uVar1 = DAT_ram_00ff055d;
    *param_1 = uVar1;
    uVar4 = (uint)uVar3 << 0x10;
   }
   uVar1 = DAT_ram_00ff055c;
   uVar4 = CONCAT31((int3)(uVar4 >> 8),uVar1) & 0xffffffc7;
   DAT_ram_00ff055c = (char)uVar4;
  }
  bVar2 = DAT_ram_00ffffea;
  DAT_ram_00ffffea = bVar2 | 0x20;
  bVar2 = DAT_ram_00ff055a;
  DAT_ram_00ff055a = bVar2 & 0xef;
  bVar2 = DAT_ram_00ff0001;
  DAT_ram_00ff0001 = bVar2 & 0xbf;
 }
 return CONCAT31((int3)(uVar4 >> 8),(char)(uVar4 >> 8));
}

/* @@ 0x00FFE216 sub_FFE216 | 114B | ghidra | callers(2): sub_FFE288, sub_FFE2A8 */
void sub_FFE216(undefined1 param_1)
{
 byte bVar1;
 char cVar2;
 undefined1 auStack_e [2];
 bVar1 = DAT_ram_00ffffe0;
 if ((bVar1 >> 1 & 1) == 0) {
  return;
 }
 do {
  bVar1 = DAT_ram_00ffffe1;
 } while ((bVar1 >> 6 & 1) == 0);
 do {
  bVar1 = DAT_ram_00ffffe1;
  DAT_ram_00ffffe1 = bVar1 & 0x7f;
  do {
   bVar1 = DAT_ram_00ffffe1;
   if ((bVar1 >> 6 & 1) == 0) {
    bVar1 = DAT_ram_00ff0001;
    DAT_ram_00ff0001 = bVar1 | 0x80;
    bVar1 = DAT_ram_00ff055a;
    DAT_ram_00ff055a = bVar1 | 0x20;
    do {
     cVar2 = DAT_ram_00ff055c;
    } while (-1 < cVar2);
    DAT_ram_00ff055b = param_1;
    bVar1 = DAT_ram_00ff055c;
    DAT_ram_00ff055c = bVar1 & 0x7f;
    do {
     bVar1 = DAT_ram_00ff055c;
    } while ((bVar1 >> 2 & 1) == 0);
    bVar1 = DAT_ram_00ff055a;
    DAT_ram_00ff055a = bVar1 & 0xdf;
    bVar1 = DAT_ram_00ffffe1;
    DAT_ram_00ffffe1 = bVar1 | 0x80;
    bVar1 = DAT_ram_00ff0001;
    DAT_ram_00ff0001 = bVar1 & 0x7f;
    return;
   }
   bVar1 = DAT_ram_00ffffe0;
  } while ((bVar1 >> 1 & 1) != 0);
  bVar1 = DAT_ram_00ffffe1;
  DAT_ram_00ffffe1 = bVar1 | 0x80;
  sub_FFE1AC(auStack_e);
 } while( true );
}

/* @@ 0x00FFE288 sub_FFE288 | 32B | ghidra | callers(1): sub_FFE2A8 */
void sub_FFE288(void)
{
 sub_FFE216(0x45);
 sub_FFE216(0x52);
 sub_FFE216(0x52);
 sub_FFE216(0x4f);
 sub_FFE216(0x52);
 do {
 } while( true );
}

/* @@ 0x00FFE2A8 sub_FFE2A8 | 224B | ghidra | callers(1): SubLoader_Entry */
void sub_FFE2A8(byte *param_1,uint param_2)
{
 byte bVar1;
 undefined4 uVar2;
 byte *pbVar3;
 undefined1 uVar4;
 int iVar5;
 short sVar6;
 undefined4 in_stack_00000004;
 bVar1 = *param_1;
 if (bVar1 == 0) {
  if (param_2 != 0x105) {
   return;
  }
  uVar2 = sub_FFE4AA((int)param_1);
  if ((char)uVar2 != '\0') {
LAB_ram_00ffe2fc:
   sub_FFE216(0xfa);
   sub_FFE288();
   return;
  }
 }
 else if (bVar1 == 1) {
  if (param_2 != 4) {
   return;
  }
  sVar6 = 0;
  iVar5 = 0x18000;
  pbVar3 = (byte *)0x0;
  do {
   sVar6 = sVar6 + (ushort)*pbVar3;
   iVar5 = iVar5 + -1;
   pbVar3 = pbVar3 + 1;
  } while (iVar5 != 0);
  if (*(short *)(param_1 + 1) != sVar6) goto LAB_ram_00ffe2fc;
 }
 else {
  if (bVar1 != 8) {
   if (bVar1 != 0xf) {
    return;
   }
   if (param_2 != 3) {
    return;
   }
   if (param_1[1] == 1) {
    sub_FFE216(0x45);
    sub_FFE216(0x58);
    sub_FFE216(0x49);
    sub_FFE216(0x54);
    uVar4 = 0x20;
   }
   else {
    if (param_1[1] != 0) {
     return;
    }
    sub_FFE216(0x52);
    sub_FFE216(0x45);
    sub_FFE216(0x53);
    sub_FFE216(0x45);
    uVar4 = 0x54;
   }
   goto LAB_ram_00ffe37e;
  }
  if (param_2 != 0x105) {
   return;
  }
  uVar2 = sub_FFE388((int)param_1,in_stack_00000004);
  if ((char)uVar2 != '\0') {
   uVar4 = 0xfa;
   goto LAB_ram_00ffe37e;
  }
 }
 uVar4 = 0xfb;
LAB_ram_00ffe37e:
 sub_FFE216(uVar4);
 return;
}

/* @@ 0x00FFE388 sub_FFE388 | 162B | ghidra | callers(1): sub_FFE2A8 */
undefined4 sub_FFE388(int param_1,undefined4 param_2)
{
 int iVar1;
 undefined *puVar2;
 char cVar3;
 int iVar4;
 int iVar5;
 undefined1 uVar6;
 undefined4 *puVar7;
 undefined1 auStack_94 [128];
 puVar7 = (undefined4 *)
     CONCAT22((short)((uint)(auStack_94 + 0x80) >> 0x10),(short)(auStack_94 + 0x80) + -8);
 *puVar7 = param_2;
 iVar1 = (uint)*(byte *)(param_1 + 1) * 0x10000 + (uint)*(byte *)(param_1 + 2) * 0x100 +
     (uint)*(byte *)(param_1 + 3);
 puVar7[1] = iVar1;
 uVar6 = 0;
 iVar4 = 0;
 iVar5 = 0x100;
 do {
  if (*(char *)(iVar4 + param_1 + 4) != *(char *)(iVar4 + iVar1)) {
   *(undefined1 *)*puVar7 = 1;
   break;
  }
  iVar4 = iVar4 + 1;
  iVar5 = iVar5 + -1;
 } while (iVar5 != 0);
 puVar2 = (undefined *)puVar7[1];
 if (&UNK_ram_00003eff < puVar2) {
  if (*(char *)*puVar7 != '\0') {
   puVar7[-1] = 0xffe40e;
   cVar3 = (*DAT_ram_00ffdf80)();
   if (cVar3 != '\0') {
    do {
    } while( true );
   }
  }
  puVar2 = (undefined *)*puVar7;
  uVar6 = *puVar2;
 }
 return CONCAT31((int3)((uint)puVar2 >> 8),uVar6);
}

/* @@ 0x00FFE42A sub_FFE42A | 46B | ghidra | callers(1): sub_FFE458 */
undefined1 sub_FFE42A(void)
{
 byte bVar1;
 undefined1 uVar2;
 uVar2 = 0;
 bVar1 = DAT_ram_00ff0663;
 if (((bVar1 >> 5 & 1) == 0) || (bVar1 = DAT_ram_00ff0663, (bVar1 >> 3 & 1) == 0)) {
  bVar1 = DAT_ram_00ff0663;
  if ((bVar1 >> 5 & 1) == 0) {
   bVar1 = DAT_ram_00ff0663;
   if ((bVar1 >> 3 & 1) != 0) {
    uVar2 = 3;
   }
  }
  else {
   uVar2 = 2;
  }
 }
 else {
  uVar2 = 1;
 }
 return uVar2;
}

/* @@ 0x00FFE458 sub_FFE458 | 82B | ghidra | callers(1): sub_FFE4AA */
undefined1 sub_FFE458(undefined4 *param_1,undefined2 *param_2)
{
 byte bVar1;
 char cVar2;
 ushort uVar3;
 uVar3 = 0;
 while( true ) {
  sub_FFE588();
  sub_FFE570(param_2,*param_1);
  do {
   bVar1 = DAT_ram_00ff0663;
  } while ((bVar1 & 1) == 0);
  cVar2 = sub_FFE42A();
  if (cVar2 != '\0') break;
  param_2 = param_2 + 2;
  param_1 = param_1 + 1;
  uVar3 = uVar3 + 4;
  if (0xff < uVar3) {
   return 0;
  }
 }
 sub_FFE580(param_2);
 return 1;
}

/* @@ 0x00FFE4AA sub_FFE4AA | 148B | ghidra | callers(1): sub_FFE2A8 */
undefined4 sub_FFE4AA(int param_1)
{
 bool bVar1;
 undefined3 extraout_var;
 char cVar3;
 char *pcVar2;
 ushort uVar4;
 char *pcVar5;
 undefined1 uVar6;
 uVar6 = 1;
 pcVar5 = (char *)((uint)*(byte *)(param_1 + 1) * 0x10000 + (uint)*(byte *)(param_1 + 2) * 0x100 +
         (uint)*(byte *)(param_1 + 3));
 bVar1 = true;
 cVar3 = sub_FFE458((undefined4 *)(param_1 + 4),(undefined2 *)pcVar5);
 pcVar2 = (char *)CONCAT31(extraout_var,cVar3);
 if (cVar3 == '\0') {
  uVar4 = 0;
  do {
   pcVar2 = (char *)((uint)uVar4 + param_1 + 4);
   if (*pcVar5 != *pcVar2) break;
   pcVar5 = pcVar5 + 1;
   uVar4 = uVar4 + 1;
  } while (uVar4 < 0x100);
  if (uVar4 == 0x100) {
   bVar1 = false;
  }
 }
 else {
  bVar1 = true;
  if (cVar3 == '\x02') goto LAB_ram_00ffe530;
 }
 if (!bVar1) {
  uVar6 = 0;
 }
LAB_ram_00ffe530:
 return CONCAT31((int3)((uint)pcVar2 >> 8),uVar6);
}

/* @@ 0x00FFE53E sub_FFE53E | 18B | ghidra | callers(1): SubLoader_Entry */
void sub_FFE53E(void)
{
 byte bVar1;
 bVar1 = DAT_ram_00ff0660;
 DAT_ram_00ff0660 = bVar1 & 0xfd | 4;
 return;
}

/* @@ 0x00FFE550 sub_FFE550 | 18B | ghidra | callers(0):  */
void sub_FFE550(void)
{
 byte bVar1;
 bVar1 = DAT_ram_00ff0660;
 DAT_ram_00ff0660 = bVar1 | 6;
 return;
}

/* @@ 0x00FFE562 sub_FFE562 | 14B | ghidra | callers(0):  */
void sub_FFE562(undefined2 *param_1)
{
 *param_1 = 0x2020;
 *param_1 = 0xd0d0;
 return;
}

/* @@ 0x00FFE570 sub_FFE570 | 16B | ghidra | callers(1): sub_FFE458 */
void sub_FFE570(undefined2 *param_1,undefined4 param_2)
{
 *param_1 = 0x4141;
 *param_1 = (short)((uint)param_2 >> 0x10);
 *param_1 = (short)param_2;
 return;
}

/* @@ 0x00FFE580 sub_FFE580 | 8B | ghidra | callers(1): sub_FFE458 */
void sub_FFE580(undefined4 param_1)
{
 *(undefined2 *)CONCAT22((short)((uint)param_1 >> 0x10),0x5050) = 0x5050;
 return;
}

/* @@ 0x00FFE588 sub_FFE588 | 34B | ghidra | callers(1): sub_FFE458 */
ushort sub_FFE588(void)
{
 undefined1 uVar1;
 undefined1 uVar2;
 ushort uVar3;
 ushort uVar4;
 uVar1 = DAT_ram_00ff0660;
 uVar2 = DAT_ram_00ff0660;
 uVar3 = CONCAT11(uVar2,uVar1) & 0xfff6;
 uVar4 = uVar3 | 0x900;
 DAT_ram_00ff0660 = (char)uVar3;
 DAT_ram_00ff0660 = (char)(uVar4 >> 8);
 return uVar4;
}

