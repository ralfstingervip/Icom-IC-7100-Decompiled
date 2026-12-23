/* @@ 0xFFF55871 sub_FFF55871 | 42B | ghidra | callers(1): sub_FFF37194 */
void sub_FFF55871(void)
{
 int iVar1;
 iVar1 = sub_FFF5589B();
 if ((iVar1 == 1) || (iVar1 == 6)) {
  sub_FFF55965(DAT_00003420 & 3);
  return;
 }
 if (iVar1 == 2) {
  sub_FFF559B2(DAT_00003420 & 3);
  return;
 }
 return;
}

/* @@ 0xFFF5589B sub_FFF5589B | 144B | ghidra | callers(16): sub_FFF34916, sub_FFF34970, sub_FFF37B63, sub_FFF3B2CC, sub_FFF55051 */
undefined4 sub_FFF5589B(void)
{
 undefined4 uVar1;
 uVar1 = 0;
 if (((DAT_0000c0d9 == 0x7a) || (DAT_0000c0d9 == 0x7f)) || (DAT_0000c0d9 == 0x81)) {
  uVar1 = 1;
 }
 else if ((DAT_0000c0d9 == 0x80) || (DAT_0000c0d9 == 0x82)) {
  uVar1 = 6;
 }
 else if (DAT_0000c0d9 == 0x7b) {
  uVar1 = 2;
 }
 else if (DAT_0000c0d9 == 0x7c) {
  uVar1 = 4;
 }
 else if (DAT_0000c0d9 == 0x7e) {
  uVar1 = 3;
 }
 else if (DAT_0000c0d9 == 0x7d) {
  uVar1 = 5;
 }
 else if (DAT_0000c0d9 == 0xb7) {
  uVar1 = 7;
 }
 else if (DAT_0000c0d9 == 0xb8) {
  uVar1 = 10;
 }
 else if (DAT_0000c0d9 == 0xb9) {
  uVar1 = 0xb;
 }
 else if (DAT_0000c0d9 == 0x26) {
  if (DAT_0000341e == 0xf9) {
   uVar1 = 8;
  }
  else if (DAT_0000341e == 0xfc) {
   uVar1 = 9;
  }
  else if (DAT_0000341e == 0xff) {
   uVar1 = 0xc;
  }
 }
 return uVar1;
}

/* @@ 0xFFF5592B sub_FFF5592B | 40B | ghidra | callers(1): sub_FFF1E125 */
undefined4 sub_FFF5592B(void)
{
 int iVar1;
 undefined4 uVar2;
 iVar1 = sub_FFF5589B();
 uVar2 = 0;
 if ((4 < iVar1) && (iVar1 = sub_FFF7B5FB(&DAT_0000f282,&DAT_0000f1eb,0x1f), iVar1 != 0)) {
  uVar2 = 1;
 }
 return uVar2;
}

/* @@ 0xFFF55953 sub_FFF55953 | 9B | ghidra | callers(7): sub_FFF318D0, sub_FFF348C8, sub_FFF348E3, sub_FFF34916, sub_FFF3B27E */
undefined1 sub_FFF55953(void)
{
 return DAT_0000f21a;
}

/* @@ 0xFFF5595C sub_FFF5595C | 9B | ghidra | callers(6): sub_FFF30F0D, sub_FFF31101, sub_FFF318D0, sub_FFF34866, sub_FFF34916 */
undefined1 sub_FFF5595C(void)
{
 return DAT_0000f21b;
}

/* @@ 0xFFF55965 sub_FFF55965 | 20B | ghidra | callers(2): sub_FFF348E3, sub_FFF55871 */
void sub_FFF55965(uint param_1)
{
 DAT_0000f21b = (&DAT_0000f27c)[param_1 & 0xff];
 return;
}

/* @@ 0xFFF55979 sub_FFF55979 | 30B | ghidra | callers(2): sub_FFF348C8, sub_FFF348E3 */
void sub_FFF55979(char param_1,uint param_2)
{
 DAT_0000f21b = '\0';
 if (param_1 == '\0') {
  DAT_0000f21b = (&DAT_0000f27c)[param_2 & 0xff] + '\x01';
 }
 return;
}

/* @@ 0xFFF55997 sub_FFF55997 | 9B | ghidra | callers(1): sub_FFF3B27E */
undefined1 sub_FFF55997(void)
{
 return DAT_0000f21f;
}

/* @@ 0xFFF559A0 sub_FFF559A0 | 9B | ghidra | callers(3): sub_FFF2B535, sub_FFF2B8AD, sub_FFF3B2CC */
undefined1 sub_FFF559A0(void)
{
 return DAT_0000f21e;
}

/* @@ 0xFFF559A9 sub_FFF559A9 | 9B | ghidra | callers(5): sub_FFF30F0D, sub_FFF31101, sub_FFF34866, sub_FFF34916, sub_FFF3B2CC */
undefined1 sub_FFF559A9(void)
{
 return DAT_0000f21c;
}

/* @@ 0xFFF559B2 sub_FFF559B2 | 20B | ghidra | callers(2): sub_FFF34916, sub_FFF55871 */
void sub_FFF559B2(uint param_1)
{
 DAT_0000f21c = (&DAT_0000f27c)[param_1 & 0xff];
 return;
}

/* @@ 0xFFF559C6 sub_FFF559C6 | 15B | ghidra | callers(1): sub_FFF2B535 */
bool sub_FFF559C6(void)
{
 return (DAT_0000f280 & 0x80) != 0;
}

/* @@ 0xFFF559D5 sub_FFF559D5 | 18B | ghidra | callers(1): sub_FFF31CBC */
void sub_FFF559D5(undefined1 *param_1,uint param_2)
{
 undefined *puVar1;
 int iVar2;
 puVar1 = &DAT_0000f220 + (param_2 & 0xff) * 0x10;
 for (iVar2 = 0x10; iVar2 != 0; iVar2 = iVar2 + -1) {
  *param_1 = *puVar1;
  param_1 = param_1 + 1;
  puVar1 = puVar1 + 1;
 }
 return;
}

/* @@ 0xFFF559E7 sub_FFF559E7 | 44B | ghidra | callers(2): sub_FFF316AD, sub_FFF55B61 */
void sub_FFF559E7(undefined1 *param_1,undefined1 *param_2,byte *param_3)
{
 byte abStack_10 [8];
 undefined1 auStack_8 [4];
 sub_FFF323C2(abStack_10,param_2,param_3);
 sub_FFF325E7(param_1,10,auStack_8,abStack_10);
 param_1[10] = 0x20;
 sub_FFF32403(param_1 + 0xb,8,(int)abStack_10,'\x01');
 return;
}

/* @@ 0xFFF55A13 sub_FFF55A13 | 115B | ghidra | callers(1): sub_FFF55A86 */
void sub_FFF55A13(void)
{
 char cVar1;
 int iVar2;
 undefined *puVar3;
 int iVar4;
 uint uVar5;
 undefined1 *puVar6;
 undefined *puVar7;
 int iVar8;
 DAT_0000f21f = '\0';
 iVar2 = sub_FFF5589B();
 if (iVar2 == 1) {
  DAT_0000f21f = '\x1b';
 }
 else {
  uVar5 = 0;
  do {
   iVar2 = sub_FFF55CB0(uVar5);
   if (iVar2 == 0) {
    DAT_0000f21f = DAT_0000f21f + '\x01';
   }
   uVar5 = uVar5 + 1;
  } while ((int)uVar5 < 0x1b);
 }
 iVar8 = 4;
 iVar2 = 0;
 puVar7 = &DAT_0000f220;
 puVar6 = &DAT_0000f278;
 do {
  cVar1 = (&DAT_0000f27c)[iVar2];
  if (cVar1 != -1) {
   if (cVar1 == '\0') {
    puVar3 = puVar7;
    for (iVar4 = 0x10; iVar4 != 0; iVar4 = iVar4 + -1) {
     *puVar3 = 0x20;
     puVar3 = puVar3 + 1;
    }
   }
   else {
    sub_FFF5BBBF(puVar7,cVar1);
   }
  }
  *puVar6 = 0;
  iVar2 = iVar2 + 1;
  puVar7 = puVar7 + 0x10;
  iVar8 = iVar8 + -1;
  puVar6 = puVar6 + 1;
 } while (iVar8 != 0);
 return;
}

/* @@ 0xFFF55A86 sub_FFF55A86 | 113B | ghidra | callers(0):  */
void sub_FFF55A86(void)
{
 byte bVar1;
 undefined1 *puVar2;
 undefined *puVar3;
 int iVar4;
 byte *pbVar5;
 undefined *puVar6;
 char *pcVar7;
 ushort *puVar8;
 undefined1 *puVar9;
 undefined1 *puVar10;
 int iVar11;
 sub_FFF55A13();
 iVar11 = 4;
 pbVar5 = &DAT_0000f27c;
 puVar9 = &DAT_00000904;
 puVar8 = &DAT_000008fc;
 pcVar7 = (char *)&DAT_00000908;
 puVar6 = &DAT_0000f220;
 puVar10 = &DAT_00000910;
 do {
  puVar2 = puVar10;
  for (iVar4 = 0x13; iVar4 != 0; iVar4 = iVar4 + -1) {
   *puVar2 = 0x20;
   puVar2 = puVar2 + 1;
  }
  bVar1 = *pbVar5;
  if (bVar1 == 0xff) {
   *puVar8 = 0xffff;
  }
  else {
   *puVar8 = (ushort)bVar1;
   *puVar9 = 0;
   if (bVar1 != 0) {
    *pcVar7 = bVar1 + 0x40;
    pcVar7[1] = ':';
   }
   puVar2 = puVar10;
   puVar3 = puVar6;
   for (iVar4 = 0x10; iVar4 != 0; iVar4 = iVar4 + -1) {
    *puVar2 = *puVar3;
    puVar2 = puVar2 + 1;
    puVar3 = puVar3 + 1;
   }
  }
  puVar10 = puVar10 + 0x13;
  puVar6 = puVar6 + 0x10;
  pcVar7 = pcVar7 + 2;
  puVar8 = puVar8 + 1;
  puVar9 = puVar9 + 1;
  pbVar5 = pbVar5 + 1;
  iVar11 = iVar11 + -1;
 } while (iVar11 != 0);
 return;
}

/* @@ 0xFFF55AF7 sub_FFF55AF7 | 106B | ghidra | callers(1): sub_FFF55B61 */
void sub_FFF55AF7(void)
{
 undefined *puVar1;
 undefined1 *puVar2;
 int iVar3;
 undefined *puVar4;
 undefined *puVar5;
 byte *pbVar6;
 undefined1 *puVar7;
 undefined *puVar8;
 int iVar9;
 undefined1 auStack_38 [8];
 undefined1 auStack_30 [24];
 iVar9 = 4;
 puVar7 = &DAT_0000f278;
 pbVar6 = &DAT_0000f27c;
 puVar8 = &DAT_0000f26c;
 puVar4 = &DAT_0000f260;
 puVar5 = &DAT_0000f220;
 do {
  if (*pbVar6 != 0xff) {
   sub_FFF55E08(auStack_38,DAT_0000f21b,(uint)*pbVar6);
   puVar2 = auStack_30 + 6;
   puVar1 = puVar5;
   for (iVar3 = 0x10; iVar3 != 0; iVar3 = iVar3 + -1) {
    *puVar1 = *puVar2;
    puVar1 = puVar1 + 1;
    puVar2 = puVar2 + 1;
   }
   puVar2 = auStack_30;
   puVar1 = puVar4;
   for (iVar3 = 3; iVar3 != 0; iVar3 = iVar3 + -1) {
    *puVar1 = *puVar2;
    puVar1 = puVar1 + 1;
    puVar2 = puVar2 + 1;
   }
   puVar2 = auStack_30 + 3;
   puVar1 = puVar8;
   for (iVar3 = 3; iVar3 != 0; iVar3 = iVar3 + -1) {
    *puVar1 = *puVar2;
    puVar1 = puVar1 + 1;
    puVar2 = puVar2 + 1;
   }
   *puVar7 = 0;
  }
  pbVar6 = pbVar6 + 1;
  puVar5 = puVar5 + 0x10;
  puVar4 = puVar4 + 3;
  puVar8 = puVar8 + 3;
  puVar7 = puVar7 + 1;
  iVar9 = iVar9 + -1;
 } while (iVar9 != 0);
 return;
}

/* @@ 0xFFF55B61 sub_FFF55B61 | 142B | ghidra | callers(1): sub_FFF55BEF */
void sub_FFF55B61(void)
{
 byte bVar1;
 undefined1 *puVar2;
 bool bVar3;
 undefined *puVar4;
 int iVar5;
 byte *pbVar6;
 ushort *puVar7;
 undefined *puVar8;
 undefined1 *puVar9;
 byte *pbVar10;
 undefined1 *puVar11;
 undefined1 *puVar12;
 int local_24;
 sub_FFF55AF7();
 local_24 = 4;
 pbVar10 = &DAT_0000f27c;
 puVar7 = &DAT_000008fc;
 puVar9 = &DAT_00000904;
 puVar8 = &DAT_0000f220;
 pbVar6 = &DAT_0000f26c;
 puVar12 = &DAT_0000f260;
 puVar11 = &DAT_00000910;
 do {
  bVar1 = *pbVar10;
  puVar2 = puVar11;
  for (iVar5 = 0x13; iVar5 != 0; iVar5 = iVar5 + -1) {
   *puVar2 = 0x20;
   puVar2 = puVar2 + 1;
  }
  if (bVar1 == 0xff) {
   *puVar7 = 0xffff;
  }
  else {
   *puVar7 = (ushort)bVar1;
   bVar3 = sub_FFF26150((int)puVar8,0x10);
   if (bVar3) {
    *puVar9 = 1;
    sub_FFF559E7(puVar11,puVar12,pbVar6);
   }
   else {
    *puVar9 = 2;
    puVar2 = puVar11;
    puVar4 = puVar8;
    for (iVar5 = 0x10; iVar5 != 0; iVar5 = iVar5 + -1) {
     *puVar2 = *puVar4;
     puVar2 = puVar2 + 1;
     puVar4 = puVar4 + 1;
    }
   }
  }
  puVar11 = puVar11 + 0x13;
  puVar12 = puVar12 + 3;
  pbVar6 = pbVar6 + 3;
  puVar9 = puVar9 + 1;
  puVar8 = puVar8 + 0x10;
  puVar7 = puVar7 + 1;
  pbVar10 = pbVar10 + 1;
  local_24 = local_24 + -1;
 } while (local_24 != 0);
 return;
}

/* @@ 0xFFF55BEF sub_FFF55BEF | 3B | ghidra | callers(0):  */
void sub_FFF55BEF(void)
{
 sub_FFF55B61();
 return;
}

/* @@ 0xFFF55BF2 sub_FFF55BF2 | 1B | ghidra | callers(0):  */
void sub_FFF55BF2(void)
{
 return;
}

/* @@ 0xFFF55BF3 sub_FFF55BF3 | 1B | ghidra | callers(0):  */
void sub_FFF55BF3(void)
{
 return;
}

/* @@ 0xFFF55BF4 sub_FFF55BF4 | 51B | ghidra | callers(1): sub_FFF3B27E */
byte sub_FFF55BF4(byte param_1)
{
 int iVar1;
 byte bVar2;
 byte bVar3;
 bool bVar4;
 iVar1 = sub_FFF5589B();
 bVar2 = 0;
 if ((iVar1 != 1) && (bVar3 = param_1, param_1 = bVar2, iVar1 == 6)) {
  do {
   iVar1 = sub_FFF55CB0((uint)bVar3);
   if (iVar1 == 0) {
    bVar2 = bVar2 + 1;
   }
   bVar4 = bVar3 != 0;
   bVar3 = bVar3 - 1;
  } while (bVar4);
  if (bVar2 == 0) {
   param_1 = 0;
  }
  else {
   param_1 = bVar2 - 1;
  }
 }
 return param_1;
}

/* @@ 0xFFF55C27 sub_FFF55C27 | 53B | ghidra | callers(1): sub_FFF5509B */
byte sub_FFF55C27(byte param_1)
{
 byte bVar1;
 int iVar2;
 byte bVar3;
 char cVar4;
 iVar2 = sub_FFF5589B();
 bVar3 = 0;
 if (iVar2 == 1) {
  bVar3 = param_1;
 }
 else if (iVar2 == 6) {
  cVar4 = param_1 + 1;
  bVar1 = bVar3;
  do {
   bVar3 = bVar1;
   iVar2 = sub_FFF55CB0((uint)bVar3);
   if (iVar2 == 0) {
    cVar4 = cVar4 + -1;
   }
   bVar1 = bVar3 + 1;
  } while (cVar4 != '\0');
  if ((byte)(bVar3 + 1) == 0) {
   bVar3 = 0;
  }
 }
 return bVar3;
}

/* @@ 0xFFF55C5C sub_FFF55C5C | 84B | ghidra | callers(1): sub_FFF5509B */
void sub_FFF55C5C(undefined1 *param_1,uint param_2)
{
 int iVar1;
 int iVar2;
 uint uVar3;
 uint uVar4;
 bool bVar5;
 iVar1 = sub_FFF5589B();
 bVar5 = DAT_0000f21a == '\x01';
 if (bVar5) {
  *param_1 = 0;
 }
 uVar3 = (uint)bVar5;
 uVar4 = 0;
 do {
  if ((iVar1 == 6) && (iVar2 = sub_FFF55CB0(uVar4), iVar2 != 0)) goto LAB_fff55c90;
  param_1[uVar3] = (char)uVar4;
  while( true ) {
   uVar3 = uVar3 + 1;
LAB_fff55c90:
   uVar3 = uVar3 & 0xff;
   uVar4 = uVar4 + 1 & 0xff;
   if ((3 < uVar3) && (uVar3 = 0, (param_2 & 0xff) < uVar4)) {
    return;
   }
   if (uVar4 < 0x1b) break;
   param_1[uVar3] = 0xff;
  }
 } while( true );
}

/* @@ 0xFFF55CB0 sub_FFF55CB0 | 23B | ghidra | callers(5): sub_FFF556B8, sub_FFF55A13, sub_FFF55BF4, sub_FFF55C27, sub_FFF55C5C */
undefined4 sub_FFF55CB0(uint param_1)
{
 char cVar1;
 undefined4 uVar2;
 uVar2 = 1;
 if (((param_1 & 0xff) == 0) || (cVar1 = sub_FFF5BB70(param_1 & 0xff), cVar1 != '\0')) {
  uVar2 = 0;
 }
 return uVar2;
}

/* @@ 0xFFF55CC7 sub_FFF55CC7 | 42B | ghidra | callers(5): sub_FFF54FF6, sub_FFF550AD, sub_FFF5566A, sub_FFF556B8, sub_FFF55E6A */
void sub_FFF55CC7(byte *param_1,byte param_2)
{
 byte bVar1;
 byte *pbVar2;
 byte bVar3;
 bVar1 = 0;
 do {
  bVar3 = 0;
  pbVar2 = param_1;
  do {
   if (bVar1 < 100) {
    *pbVar2 = bVar1;
   }
   else {
    *pbVar2 = 0xff;
   }
   bVar3 = bVar3 + 1;
   pbVar2 = pbVar2 + 1;
   bVar1 = bVar1 + 1;
  } while (bVar3 < 4);
 } while (bVar1 <= param_2);
 return;
}

/* @@ 0xFFF55CF1 sub_FFF55CF1 | 3B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF55CF1(void)
{
 sub_FFF54F8D();
 return;
}

/* @@ 0xFFF55CF4 sub_FFF55CF4 | 14B | ghidra | callers(3): sub_FFF38814, sub_FFF38DB3, sub_FFF5450A */
void sub_FFF55CF4(void)
{
 sub_FFF5BFA4('\0',0,0);
 sub_FFF54D1B();
 return;
}

/* @@ 0xFFF55D02 sub_FFF55D02 | 42B | ghidra | callers(2): sub_FFF5521C, sub_FFF5575A */
void sub_FFF55D02(void)
{
 sub_FFF55E08(&DAT_0000f1eb,DAT_0000f21b,(uint)DAT_0000f21c);
 if (DAT_0000f209 == '\0') {
  return;
 }
 sub_FFF5BBBF(&DAT_0000f20a,DAT_0000f209);
 return;
}

/* @@ 0xFFF55D2C sub_FFF55D2C | 11B | ghidra | callers(2): sub_FFF550BC, sub_FFF55150 */
bool sub_FFF55D2C(void)
{
 byte bVar1;
 bVar1 = sub_FFF5BBC8();
 return bVar1 < 100;
}

/* @@ 0xFFF55D37 sub_FFF55D37 | 58B | ghidra | callers(2): sub_FFF2BC7E, sub_FFF2BEC1 */
uint sub_FFF55D37(uint param_1)
{
 uint uVar1;
 undefined *puVar2;
 uint uVar3;
 int iVar4;
 uVar3 = param_1 & 0xff;
 uVar1 = 4;
 if (0x1a < uVar3 + 4) {
  uVar1 = 0x1b - uVar3;
 }
 puVar2 = &DAT_0000f220;
 for (iVar4 = 0; iVar4 < (int)(uVar1 & 0xff); iVar4 = iVar4 + 1) {
  if ((uVar3 & 0xff) != 0) {
   param_1 = sub_FFF5BBBF(puVar2,(char)uVar3);
  }
  uVar3 = (uVar3 & 0xff) + 1;
  puVar2 = puVar2 + 0x10;
 }
 return param_1;
}

/* @@ 0xFFF55D71 sub_FFF55D71 | 62B | ghidra | callers(2): sub_FFF550BC, sub_FFF55150 */
void sub_FFF55D71(undefined1 *param_1)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = param_1;
 for (iVar2 = 3; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 param_1[3] = 0x4e;
 puVar1 = param_1 + 4;
 for (iVar2 = 3; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 param_1[7] = 0x45;
 puVar1 = param_1 + 8;
 for (iVar2 = 3; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0x99;
  puVar1 = puVar1 + 1;
 }
 puVar1 = param_1 + 0xb;
 for (iVar2 = 3; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0x99;
  puVar1 = puVar1 + 1;
 }
 puVar1 = param_1 + 0xe;
 for (iVar2 = 0x10; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 param_1[0x1e] = 0;
 return;
}

/* @@ 0xFFF55DAF sub_FFF55DAF | 89B | ghidra | callers(2): sub_FFF55246, sub_FFF552C0 */
void sub_FFF55DAF(undefined1 *param_1,undefined1 param_2,undefined1 param_3,undefined1 param_4)
{
 undefined1 *puVar1;
 byte *pbVar2;
 byte *pbVar3;
 int iVar4;
 undefined2 in_stack_ffffffca;
 undefined1 auStack_34 [8];
 byte abStack_2c [24];
 byte abStack_14 [8];
 puVar1 = auStack_34;
 for (iVar4 = 0x1f; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = *param_1;
  puVar1 = puVar1 + 1;
  param_1 = param_1 + 1;
 }
 pbVar2 = abStack_14;
 pbVar3 = abStack_2c;
 for (iVar4 = 3; iVar4 != 0; iVar4 = iVar4 + -1) {
  *pbVar2 = *pbVar3;
  pbVar2 = pbVar2 + 1;
  pbVar3 = pbVar3 + 1;
 }
 pbVar2 = abStack_14 + 3;
 pbVar3 = abStack_2c + 3;
 for (iVar4 = 3; iVar4 != 0; iVar4 = iVar4 + -1) {
  *pbVar2 = *pbVar3;
  pbVar2 = pbVar2 + 1;
  pbVar3 = pbVar3 + 1;
 }
 sub_FFF5CBFC(abStack_2c,abStack_2c + 3,abStack_14,abStack_14 + 3,
       CONCAT22(DAT_0000c338 * -5,in_stack_ffffffca));
 sub_FFF5850B(auStack_34,param_2,param_3,param_4);
 return;
}

/* @@ 0xFFF55E08 sub_FFF55E08 | 98B | ghidra | callers(3): sub_FFF316AD, sub_FFF55AF7, sub_FFF55D02 */
void sub_FFF55E08(undefined1 *param_1,byte param_2,uint param_3)
{
 byte *pbVar1;
 byte *pbVar2;
 undefined1 *puVar3;
 int iVar4;
 undefined2 uVar5;
 undefined1 auStack_2c [8];
 byte abStack_24 [24];
 byte abStack_c [8];
 uVar5 = 0x5e19;
 sub_FFF5BBD1((int)auStack_2c,param_2,param_3 & 0xff);
 pbVar1 = abStack_c;
 pbVar2 = abStack_24;
 for (iVar4 = 3; iVar4 != 0; iVar4 = iVar4 + -1) {
  *pbVar1 = *pbVar2;
  pbVar1 = pbVar1 + 1;
  pbVar2 = pbVar2 + 1;
 }
 pbVar1 = abStack_c + 3;
 pbVar2 = abStack_24 + 3;
 for (iVar4 = 3; iVar4 != 0; iVar4 = iVar4 + -1) {
  *pbVar1 = *pbVar2;
  pbVar1 = pbVar1 + 1;
  pbVar2 = pbVar2 + 1;
 }
 sub_FFF5CBFC(abStack_24,abStack_24 + 3,abStack_c,abStack_c + 3,CONCAT22(DAT_0000c338 * 5,uVar5));
 puVar3 = auStack_2c;
 if (abStack_24[3] == -0x67) {
  pbVar1 = abStack_24;
  for (iVar4 = 3; iVar4 != 0; iVar4 = iVar4 + -1) {
   *pbVar1 = 0x99;
   pbVar1 = pbVar1 + 1;
  }
 }
 for (iVar4 = 0x1f; iVar4 != 0; iVar4 = iVar4 + -1) {
  *param_1 = *puVar3;
  param_1 = param_1 + 1;
  puVar3 = puVar3 + 1;
 }
 return;
}

/* @@ 0xFFF55E6A sub_FFF55E6A | 42B | ghidra | callers(1): sub_FFF34916 */
void sub_FFF55E6A(void)
{
 uint uVar1;
 uVar1 = sub_FFF5B74F(DAT_0000f21b,(uint)DAT_0000f21d,(uint)DAT_0000f21c);
 DAT_0000f21c = (byte)uVar1;
 sub_FFF55CC7(&DAT_0000f27c,DAT_0000f21c);
 sub_FFF55069();
 sub_FFF4DE08();
 return;
}

/* @@ 0xFFF55E94 sub_FFF55E94 | 108B | ghidra | callers(3): sub_FFF560FE, sub_FFF56285, sub_FFF56295 */
undefined4 sub_FFF55E94(char *param_1,byte *param_2)
{
 uint uVar1;
 undefined4 uVar2;
 uVar2 = 0;
 if (*param_2 == 0) {
  param_1[0] = '0';
  param_1[1] = '0';
 }
 else {
  uVar1 = (((param_2[3] - 0x30) +
       (*param_2 - 0x30) * 1000 + (param_2[1] - 0x30) * 100 + (param_2[2] - 0x30) * 10 &
      0xffff) * 0x3c) / 5000;
  uVar1 = ((uVar1 & 0xff) >> 1) + (uVar1 & 1);
  if (uVar1 < 0x3c) {
   uVar1 = sub_FFF1A9C9(uVar1);
   *param_1 = (char)(uVar1 >> 4) + '0';
   param_1[1] = ((byte)uVar1 & 0xf) + 0x30;
  }
  else {
   param_1[0] = '0';
   param_1[1] = '0';
   uVar2 = 1;
  }
 }
 return uVar2;
}

/* @@ 0xFFF55F00 sub_FFF55F00 | 106B | ghidra | callers(1): sub_FFF55F6A */
void sub_FFF55F00(char *param_1,short param_2)
{
 uint uVar1;
 uint uVar2;
 uint uVar3;
 uVar2 = (uint)(short)(param_2 + DAT_0000c338 * 5);
 if ((int)uVar2 < 0) {
  uVar2 = uVar2 + 0x5a0;
 }
 uVar3 = (uVar2 & 0xffff) / 0x3c & 0xff;
 if (0x17 < uVar3) {
  uVar3 = uVar3 - 0x18;
 }
 uVar1 = sub_FFF1A9C9(uVar3 & 0xff);
 uVar2 = sub_FFF1A9C9((uVar2 & 0xffff) + uVar3 * -0x3c & 0xff);
 *param_1 = (char)(uVar1 >> 4) + '0';
 param_1[1] = ((byte)uVar1 & 0xf) + 0x30;
 param_1[2] = (char)(uVar2 >> 4) + '0';
 param_1[3] = ((byte)uVar2 & 0xf) + 0x30;
 return;
}

/* @@ 0xFFF55F6A sub_FFF55F6A | 106B | ghidra | callers(0):  */
void sub_FFF55F6A(undefined2 *param_1)
{
 byte local_c;
 byte local_b;
 byte local_a;
 byte local_9;
 undefined1 local_8;
 undefined1 local_7;
 if (DAT_0000c338 == 0) {
  *param_1 = 0x5554;
  *(undefined1 *)(param_1 + 1) = 0x43;
  sub_FFF486B0((undefined1 *)((int)param_1 + 3));
  return;
 }
 sub_FFF486B0(&local_c);
 if (local_c != 0) {
  sub_FFF55F00((char *)((int)param_1 + 3),
        (ushort)local_a * 10 + ((local_c - 0x30) * 10 + (local_b - 0x30) & 0xff) * 0x3c +
        (ushort)local_9 + -0x210);
 }
 *param_1 = 0x2020;
 *(undefined1 *)(param_1 + 1) = 0x20;
 *(undefined1 *)((int)param_1 + 7) = local_8;
 *(undefined1 *)(param_1 + 4) = local_7;
 return;
}

/* @@ 0xFFF55FD4 sub_FFF55FD4 | 209B | ghidra | callers(0):  */
void sub_FFF55FD4(char *param_1,char *param_2,char param_3)
{
 bool bVar1;
 int iVar2;
 uint uVar3;
 undefined4 local_14;
 char local_10 [4];
 if (param_3 != '\0') {
  param_1[0] = '-';
  param_1[1] = '-';
  param_1[2] = -0x20;
  param_1[3] = '-';
  param_1[4] = '-';
  param_1[5] = -0x1f;
  param_1[6] = '-';
  param_1[7] = '-';
  param_1[8] = -0x1e;
  param_1[9] = '-';
  return;
 }
 param_1[9] = param_2[8];
 iVar2 = sub_FFF55E94(local_10,(byte *)(param_2 + 4));
 if (iVar2 == 0) {
  local_14 = *(undefined4 *)param_2;
 }
 else {
  uVar3 = (uint)(byte)(((param_2[2] + -0x30) * '\n' + param_2[3]) - 0x2f);
  bVar1 = 0x3b < uVar3;
  if (bVar1) {
   uVar3 = 0;
  }
  uVar3 = sub_FFF1A9C9(uVar3);
  local_14._2_2_ = CONCAT11((char)(uVar3 >> 4) + '0',((byte)uVar3 & 0xf) + 0x30);
  if (bVar1) {
   uVar3 = (uint)(byte)(((*param_2 + -0x30) * '\n' + param_2[1]) - 0x2f);
   if (0x59 < uVar3) {
    local_14._2_2_ = 0x3030;
    local_10[0] = '0';
    local_10[1] = '0';
    uVar3 = 0x5a;
   }
   uVar3 = sub_FFF1A9C9(uVar3);
   local_14 = CONCAT13((char)(uVar3 >> 4) + '0',
             CONCAT12(((byte)uVar3 & 0xf) + 0x30,local_14._2_2_));
  }
  else {
   local_14 = CONCAT22(*(undefined2 *)param_2,local_14._2_2_);
  }
 }
 *param_1 = local_14._0_1_;
 if (local_14._0_1_ == '0') {
  *param_1 = ' ';
 }
 param_1[1] = local_14._1_1_;
 param_1[2] = -0x20;
 param_1[3] = local_14._2_1_;
 param_1[4] = (char)local_14;
 param_1[5] = -0x1f;
 param_1[6] = local_10[0];
 param_1[7] = local_10[1];
 param_1[8] = -0x1e;
 return;
}

/* @@ 0xFFF560A5 sub_FFF560A5 | 89B | ghidra | callers(0):  */
void sub_FFF560A5(char *param_1,undefined1 *param_2,char param_3)
{
 char *pcVar1;
 int iVar2;
 char local_c [4];
 char local_8;
 char local_7;
 pcVar1 = local_c;
 if (param_3 != '\0') {
  param_1[0] = '-';
  param_1[1] = '-';
  param_1[2] = -0x20;
  param_1[3] = '-';
  param_1[4] = '-';
  param_1[5] = '.';
  param_1[6] = '-';
  param_1[7] = '-';
  param_1[8] = -0x1f;
  param_1[9] = '-';
  return;
 }
 param_1[9] = param_2[8];
 for (iVar2 = 6; iVar2 != 0; iVar2 = iVar2 + -1) {
  *pcVar1 = *param_2;
  pcVar1 = pcVar1 + 1;
  param_2 = param_2 + 1;
 }
 *param_1 = local_c[0];
 if (local_c[0] == '0') {
  *param_1 = ' ';
 }
 param_1[1] = local_c[1];
 param_1[2] = -0x20;
 param_1[3] = local_c[2];
 param_1[4] = local_c[3];
 param_1[5] = '.';
 param_1[6] = local_8;
 param_1[7] = local_7;
 param_1[8] = -0x1f;
 return;
}

/* @@ 0xFFF560FE sub_FFF560FE | 314B | ghidra | callers(2): sub_FFF2F9C5, sub_FFF33411 */
void sub_FFF560FE(char *param_1,char *param_2,char param_3,char param_4)
{
 if (param_3 == '\0') {
  sub_FFF560A5(param_1,param_2,param_4);
  return;
 }
 sub_FFF55FD4(param_1,param_2,param_4);
 return;
}

/* @@ 0xFFF5610E sub_FFF5610E | 271B | ghidra | callers(0):  */
void sub_FFF5610E(byte *param_1,byte *param_2,char param_3)
{
 bool bVar1;
 int iVar2;
 uint uVar3;
 byte *pbVar4;
 byte local_18 [8];
 byte local_10;
 byte local_f;
 if (param_3 != '\0') {
  param_1[0] = 0x2d;
  param_1[1] = 0x2d;
  param_1[2] = 0x2d;
  param_1[3] = 0xe0;
  param_1[4] = 0x2d;
  param_1[5] = 0x2d;
  param_1[6] = 0xe1;
  param_1[7] = 0x2d;
  param_1[8] = 0x2d;
  param_1[9] = 0xe2;
  param_1[10] = 0x2d;
  return;
 }
 param_1[10] = param_2[9];
 iVar2 = sub_FFF55E94((char *)(local_18 + 5),param_2 + 5);
 pbVar4 = local_18;
 if (iVar2 == 0) {
  for (iVar2 = 5; iVar2 != 0; iVar2 = iVar2 + -1) {
   *pbVar4 = *param_2;
   pbVar4 = pbVar4 + 1;
   param_2 = param_2 + 1;
  }
 }
 else {
  uVar3 = (uint)(byte)(((param_2[3] - 0x30) * '\n' + param_2[4]) - 0x2f);
  bVar1 = 0x3b < uVar3;
  if (bVar1) {
   uVar3 = 0;
  }
  uVar3 = sub_FFF1A9C9(uVar3);
  pbVar4 = local_18;
  local_18[3] = (char)(uVar3 >> 4) + 0x30;
  local_18[4] = ((byte)uVar3 & 0xf) + 0x30;
  if (bVar1) {
   uVar3 = ((*param_2 - 0x30) * 100 + (param_2[1] - 0x30) * 10 + (uint)param_2[2]) - 0x2f &
       0xffff;
   if (0xb3 < uVar3) {
    local_18[3] = 0x30;
    local_18[4] = 0x30;
    local_18[5] = 0x30;
    local_18[6] = 0x30;
    uVar3 = 0xb4;
   }
   sub_FFF1A9E2(&local_10,uVar3);
   local_18[0] = (local_10 & 0xf) + 0x30;
   local_18[1] = (local_f >> 4) + 0x30;
   local_18[2] = (local_f & 0xf) + 0x30;
  }
  else {
   for (iVar2 = 3; iVar2 != 0; iVar2 = iVar2 + -1) {
    *pbVar4 = *param_2;
    pbVar4 = pbVar4 + 1;
    param_2 = param_2 + 1;
   }
  }
 }
 *param_1 = local_18[0];
 param_1[1] = local_18[1];
 param_1[2] = local_18[2];
 iVar2 = 2;
 pbVar4 = param_1;
 do {
  if (*pbVar4 != 0x30) break;
  *pbVar4 = 0x20;
  iVar2 = iVar2 + -1;
  pbVar4 = pbVar4 + 1;
 } while (iVar2 != 0);
 param_1[3] = 0xe0;
 param_1[4] = local_18[3];
 param_1[5] = local_18[4];
 param_1[6] = 0xe1;
 param_1[7] = local_18[5];
 param_1[8] = local_18[6];
 param_1[9] = 0xe2;
 return;
}

/* @@ 0xFFF5621D sub_FFF5621D | 104B | ghidra | callers(0):  */
void sub_FFF5621D(char *param_1,undefined1 *param_2,char param_3)
{
 char *pcVar1;
 int iVar2;
 char local_c [4];
 char local_8;
 char local_7;
 char local_6;
 pcVar1 = local_c;
 if (param_3 != '\0') {
  param_1[0] = '-';
  param_1[1] = '-';
  param_1[2] = '-';
  param_1[3] = -0x20;
  param_1[4] = '-';
  param_1[5] = '-';
  param_1[6] = '.';
  param_1[7] = '-';
  param_1[8] = '-';
  param_1[9] = -0x1f;
  param_1[10] = '-';
  return;
 }
 param_1[10] = param_2[9];
 for (iVar2 = 7; iVar2 != 0; iVar2 = iVar2 + -1) {
  *pcVar1 = *param_2;
  pcVar1 = pcVar1 + 1;
  param_2 = param_2 + 1;
 }
 iVar2 = 2;
 *param_1 = local_c[0];
 param_1[1] = local_c[1];
 param_1[2] = local_c[2];
 pcVar1 = param_1;
 do {
  if (*pcVar1 != '0') break;
  *pcVar1 = ' ';
  iVar2 = iVar2 + -1;
  pcVar1 = pcVar1 + 1;
 } while (iVar2 != 0);
 param_1[3] = -0x20;
 param_1[4] = local_c[3];
 param_1[5] = local_8;
 param_1[6] = '.';
 param_1[7] = local_7;
 param_1[8] = local_6;
 param_1[9] = -0x1f;
 return;
}

/* @@ 0xFFF56285 sub_FFF56285 | 391B | ghidra | callers(2): sub_FFF2FA3C, sub_FFF33411 */
void sub_FFF56285(byte *param_1,byte *param_2,char param_3,char param_4)
{
 if (param_3 == '\0') {
  sub_FFF5621D((char *)param_1,param_2,param_4);
  return;
 }
 sub_FFF5610E(param_1,param_2,param_4);
 return;
}

/* @@ 0xFFF56295 sub_FFF56295 | 108B | ghidra | callers(1): sub_FFF56322 */
void sub_FFF56295(undefined4 *param_1,char *param_2,char param_3)
{
 int iVar1;
 uint uVar2;
 undefined2 local_c;
 char local_a [2];
 if (param_3 != '\0') {
  *param_1 = 0x2d2d2d2d;
  return;
 }
 iVar1 = sub_FFF55E94(local_a,(byte *)(param_2 + 2));
 if (iVar1 == 0) {
  local_c = *(undefined2 *)param_2;
 }
 else {
  uVar2 = (uint)(byte)(((*param_2 + -0x30) * '\n' + param_2[1]) - 0x2f);
  if (0x3b < uVar2) {
   uVar2 = 0x3b;
   local_a[0] = '5';
   local_a[1] = '9';
  }
  uVar2 = sub_FFF1A9C9(uVar2);
  local_c = CONCAT11((char)(uVar2 >> 4) + '0',((byte)uVar2 & 0xf) + 0x30);
 }
 *(undefined1 *)param_1 = local_c._0_1_;
 *(undefined1 *)((int)param_1 + 1) = (undefined1)local_c;
 *(char *)((int)param_1 + 2) = local_a[0];
 *(char *)((int)param_1 + 3) = local_a[1];
 return;
}

/* @@ 0xFFF56301 sub_FFF56301 | 33B | ghidra | callers(1): sub_FFF56322 */
void sub_FFF56301(undefined4 *param_1,undefined4 *param_2,char param_3)
{
 undefined4 uVar1;
 undefined1 local_4;
 undefined1 uStack_3;
 undefined1 uStack_2;
 undefined1 uStack_1;
 if (param_3 == '\0') {
  uVar1 = *param_2;
  local_4 = (undefined1)((uint)uVar1 >> 0x18);
  *(undefined1 *)param_1 = local_4;
  uStack_3 = (undefined1)((uint)uVar1 >> 0x10);
  *(undefined1 *)((int)param_1 + 1) = uStack_3;
  uStack_2 = (undefined1)((uint)uVar1 >> 8);
  *(undefined1 *)((int)param_1 + 2) = uStack_2;
  uStack_1 = (undefined1)uVar1;
  *(undefined1 *)((int)param_1 + 3) = uStack_1;
  return;
 }
 *param_1 = 0x2d2d2d2d;
 return;
}

/* @@ 0xFFF56322 sub_FFF56322 | 16B | ghidra | callers(1): sub_FFF32128 */
void sub_FFF56322(undefined4 *param_1,char *param_2,char param_3,char param_4)
{
 if (param_3 == '\0') {
  sub_FFF56301(param_1,(undefined4 *)param_2,param_4);
  return;
 }
 sub_FFF56295(param_1,param_2,param_4);
 return;
}

/* @@ 0xFFF56332 sub_FFF56332 | 73B | ghidra | callers(1): sub_FFF32128 */
void sub_FFF56332(char *param_1,ushort *param_2)
{
 byte local_8;
 byte local_7;
 byte local_6;
 sub_FFF1AA0A((int)&local_8,(uint)*param_2,3);
 *param_1 = (local_8 & 0xf) + 0x30;
 param_1[1] = (char)((int)(uint)local_7 >> 4) + '0';
 param_1[2] = (local_7 & 0xf) + 0x30;
 param_1[3] = (char)((int)(uint)local_6 >> 4) + '0';
 param_1[4] = (local_6 & 0xf) + 0x30;
 param_1[5] = '0';
 return;
}

/* @@ 0xFFF5637B sub_FFF5637B | 58B | ghidra | callers(1): sub_FFF5640D */
void sub_FFF5637B(undefined1 *param_1,byte *param_2,char param_3)
{
 short sVar1;
 if (param_3 == '\0') {
  sVar1 = (ushort)*param_2 * 1000 + (ushort)param_2[1] * 10;
 }
 else {
  if (param_3 != '\x01') {
   return;
  }
  sVar1 = (ushort)*param_2 * 1000 + (short)((((uint)param_2[1] * 500) / 3 + 5) / 10);
 }
 *param_1 = (char)((ushort)sVar1 >> 8);
 param_1[1] = (char)sVar1;
 return;
}

/* @@ 0xFFF563B5 sub_FFF563B5 | 88B | ghidra | callers(1): sub_FFF56456 */
void sub_FFF563B5(undefined1 *param_1,ushort *param_2,char param_3)
{
 ushort uVar1;
 uint uVar2;
 if (param_3 == '\0') {
  uVar2 = *param_2 / 10;
  *param_1 = (char)(uVar2 / 100);
  param_1[1] = (char)uVar2 + (char)(uVar2 / 100) * -100;
  return;
 }
 if (param_3 == '\x01') {
  uVar1 = *param_2;
  *param_1 = (char)(uVar1 / 1000);
  param_1[1] = (char)((((uint)uVar1 % 1000) * 0x3c + 500) / 1000);
 }
 return;
}

/* @@ 0xFFF5640D sub_FFF5640D | 73B | ghidra | callers(2): sub_FFF2CACF, sub_FFF2DAAE */
void sub_FFF5640D(byte *param_1,byte *param_2,char param_3)
{
 char cVar1;
 if (param_3 == '\0') {
  cVar1 = '\0';
 }
 else {
  if (param_3 != '\x02') {
   if (param_3 == '\x01') {
    *param_1 = *param_2;
    cVar1 = '\0';
   }
   else {
    if (param_3 != '\x03') {
     return;
    }
    *param_1 = *param_2;
    cVar1 = '\x01';
   }
   sub_FFF5637B(param_1 + 1,param_2 + 1,cVar1);
   param_1[3] = param_2[3];
   return;
  }
  cVar1 = '\x01';
 }
 sub_FFF5637B(param_1,param_2,cVar1);
 return;
}

/* @@ 0xFFF56456 sub_FFF56456 | 73B | ghidra | callers(2): sub_FFF2CACF, sub_FFF2DAAE */
void sub_FFF56456(undefined1 *param_1,ushort *param_2,char param_3)
{
 char cVar1;
 if (param_3 == '\0') {
  cVar1 = '\0';
 }
 else {
  if (param_3 != '\x02') {
   if (param_3 == '\x01') {
    *param_1 = *(undefined1 *)param_2;
    cVar1 = '\0';
   }
   else {
    if (param_3 != '\x03') {
     return;
    }
    *param_1 = *(undefined1 *)param_2;
    cVar1 = '\x01';
   }
   sub_FFF563B5(param_1 + 1,(ushort *)((int)param_2 + 1),cVar1);
   param_1[3] = *(undefined1 *)((int)param_2 + 3);
   return;
  }
  cVar1 = '\x01';
 }
 sub_FFF563B5(param_1,param_2,cVar1);
 return;
}

/* @@ 0xFFF5649F sub_FFF5649F | 132B | ghidra | callers(6): sub_FFF5B49D, sub_FFF5BBBF, sub_FFF5C02F, sub_FFF5C048, sub_FFF5C062 */
char sub_FFF5649F(char *param_1)
{
 char cVar1;
 undefined *puVar2;
 undefined4 uVar3;
 undefined4 uVar4;
 code *pcVar5;
 bool bVar6;
 bVar6 = *param_1 == '\0';
 cVar1 = param_1[4];
 if (param_1[2] == '\0') {
  if (cVar1 == '\0') {
   pcVar5 = (code *)(&PTR_sub_FFF4E5B0_fff87670)[bVar6];
   goto LAB_fff564eb;
  }
  if (cVar1 != '\x03') goto LAB_fff5651e;
  pcVar5 = (code *)(&PTR_sub_FFF4E5B0_fff87670)[bVar6];
LAB_fff5650c:
  puVar2 = &DAT_0001c1d5 + (uint)(byte)param_1[8] * 0x10;
  uVar4 = 0x10;
  uVar3 = *(undefined4 *)(param_1 + 0xc);
 }
 else {
  if (cVar1 != '\0') {
   if (cVar1 != '\x03') goto LAB_fff5651e;
   pcVar5 = (code *)(&PTR_sub_FFF4E5D2_fff87668)[bVar6];
   goto LAB_fff5650c;
  }
  pcVar5 = (code *)(&PTR_sub_FFF4E5D2_fff87668)[bVar6];
LAB_fff564eb:
  puVar2 = &DAT_0001b61d + (uint)(byte)param_1[8] * 0x1e;
  uVar4 = 0x1e;
  uVar3 = *(undefined4 *)(param_1 + 0xc);
 }
 (*pcVar5)(puVar2,uVar3,uVar4);
LAB_fff5651e:
 return param_1[1];
}

/* @@ 0xFFF56523 sub_FFF56523 | 53B | ghidra | callers(12): sub_FFF34866, sub_FFF54641, sub_FFF54755, sub_FFF54998, sub_FFF549D4 */
void sub_FFF56523(undefined1 *param_1,undefined1 *param_2,undefined1 *param_3)
{
 sub_FFF35CF7();
 if (param_1 != (undefined1 *)0x0) {
  *param_1 = DAT_0000d189;
 }
 if (param_2 != (undefined1 *)0x0) {
  *param_2 = DAT_0000d18a;
 }
 if (param_3 != (undefined1 *)0x0) {
  *param_3 = DAT_0000d18b;
 }
 sub_FFF35D14();
 return;
}

/* @@ 0xFFF56558 sub_FFF56558 | 30B | ghidra | callers(1): sub_FFF5BFA4 */
void sub_FFF56558(undefined1 param_1,undefined1 param_2,undefined1 param_3)
{
 sub_FFF35CF7();
 DAT_0000d189 = param_1;
 DAT_0000d18a = param_2;
 DAT_0000d18b = param_3;
 sub_FFF35D14();
 return;
}

/* @@ 0xFFF56576 sub_FFF56576 | 12B | ghidra | callers(5): sub_FFF30DE9, sub_FFF5B74F, sub_FFF5C212, sub_FFF5C24B, sub_FFF5C4C1 */
void sub_FFF56576(undefined1 *param_1,undefined1 *param_2)
{
 *param_1 = DAT_0000d187;
 *param_2 = DAT_0000d188;
 return;
}

/* @@ 0xFFF56582 sub_FFF56582 | 11B | ghidra | callers(7): sub_FFF30DE9, sub_FFF34916, sub_FFF544F5, sub_FFF5B74F, sub_FFF5C212 */
void sub_FFF56582(undefined1 param_1,undefined1 param_2)
{
 DAT_0000d187 = param_1;
 DAT_0000d188 = param_2;
 return;
}

/* @@ 0xFFF5658D sub_FFF5658D | 35B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF5658D(void)
{
 undefined1 *puVar1;
 int iVar2;
 DAT_00004331 = 0;
 DAT_00004332 = 0;
 puVar1 = &DAT_000042c9;
 for (iVar2 = 4; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 DAT_00004335 = 0;
 return;
}

/* @@ 0xFFF565B0 sub_FFF565B0 | 171B | ghidra | callers(4): sub_FFF1F479, sub_FFF3C7D0, sub_FFF3C8B7, sub_FFF56755 */
undefined4 sub_FFF565B0(undefined1 param_1)
{
 int iVar1;
 char cVar2;
 undefined1 auStack_10 [8];
 DAT_000042c4 = param_1;
 DAT_00004332 = sub_FFF4D373();
 sub_FFF56E9A();
 if (1 < DAT_00004332) {
  DAT_00004332 = DAT_00004332 + 1;
 }
 DAT_00004331 = 0;
 while ((DAT_00004331 <= DAT_00004332 && (iVar1 = sub_FFF56AAE(DAT_00004331), iVar1 != 0))) {
  DAT_00004331 = DAT_00004331 + 1;
 }
 if ((DAT_00004332 == 0) || (DAT_00004332 < DAT_00004331)) {
  return 1;
 }
 sub_FFF56E5D(DAT_00004331,DAT_00004332);
 iVar1 = sub_FFF56AAE(1);
 if (iVar1 == 0) {
  cVar2 = '\0';
 }
 else {
  iVar1 = sub_FFF56AAE(3);
  if (iVar1 != 0) {
   DAT_00004335 = 0;
   goto LAB_fff56633;
  }
  cVar2 = '\x01';
 }
 DAT_00004335 = 1;
 sub_FFF56F36(auStack_10,cVar2);
 sub_FFF4F71E(auStack_10);
LAB_fff56633:
 DAT_00004336 = 0xffff;
 sub_FFF4F7D5();
 sub_FFF56DD3(0x42c5,DAT_00004331);
 sub_FFF5683D();
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 return 0;
}

/* @@ 0xFFF5665B sub_FFF5665B | 19B | ghidra | callers(1): sub_FFF2B8AD */
void sub_FFF5665B(short param_1)
{
 byte bVar1;
 bVar1 = sub_FFF56E38(param_1);
 sub_FFF56DD3(0x42c5,bVar1);
 sub_FFF5683D();
 return;
}

/* @@ 0xFFF5666E sub_FFF5666E | 23B | ghidra | callers(1): sub_FFF3BF6F */
void sub_FFF5666E(void)
{
 sub_FFF4F801();
 DAT_00004335 = 0;
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 return;
}

/* @@ 0xFFF56685 sub_FFF56685 | 49B | ghidra | callers(1): sub_FFF28C7C */
void sub_FFF56685(void)
{
 undefined4 uVar1;
 char local_8;
 undefined2 uStack_6;
 if (DAT_00004335 != '\0') {
  uVar1 = sub_FFF4F96C();
  local_8 = (char)((uint)uVar1 >> 0x18);
  if (local_8 != '\0') {
   if (local_8 == '\x02') {
    uStack_6 = (undefined2)uVar1;
    DAT_00004336 = uStack_6;
   }
   else {
    DAT_00004336 = 0xffff;
   }
   DAT_00004335 = '\0';
  }
 }
 return;
}

/* @@ 0xFFF566B6 sub_FFF566B6 | 20B | ghidra | callers(1): sub_FFF37194 */
undefined4 sub_FFF566B6(void)
{
 int iVar1;
 undefined4 uVar2;
 iVar1 = sub_FFF566CA('Q');
 uVar2 = 0;
 if (iVar1 == 0) {
  uVar2 = 9;
 }
 return uVar2;
}

/* @@ 0xFFF566CA sub_FFF566CA | 26B | ghidra | callers(2): sub_FFF37B45, sub_FFF566B6 */
undefined4 sub_FFF566CA(char param_1)
{
 undefined4 uVar1;
 uVar1 = 1;
 if ((param_1 == 'Q') && ((DAT_000042c4 == '\x01' || (DAT_000042c4 == '\x02')))) {
  uVar1 = 0;
 }
 return uVar1;
}

/* @@ 0xFFF566E4 sub_FFF566E4 | 9B | ghidra | callers(2): sub_FFF34336, sub_FFF343B0 */
undefined1 sub_FFF566E4(void)
{
 return DAT_000042c4;
}

/* @@ 0xFFF566ED sub_FFF566ED | 14B | ghidra | callers(2): sub_FFF3B5DE, sub_FFF3B68B */
char sub_FFF566ED(void)
{
 return DAT_00004332 - DAT_00004334;
}

/* @@ 0xFFF566FB sub_FFF566FB | 10B | ghidra | callers(1): sub_FFF3B5DE */
undefined1 sub_FFF566FB(void)
{
 return DAT_00004331;
}

/* @@ 0xFFF56705 sub_FFF56705 | 14B | ghidra | callers(1): sub_FFF3475A */
void sub_FFF56705(undefined1 *param_1,uint param_2)
{
 sub_FFF56BA0(param_1,(uint)(byte)(&DAT_000042c5)[param_2 & 0xff]);
 return;
}

/* @@ 0xFFF56713 sub_FFF56713 | 17B | ghidra | callers(1): sub_FFF34336 */
void sub_FFF56713(undefined1 *param_1,uint param_2)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = &DAT_00004311 + (param_2 & 0xff) * 8;
 for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
  *param_1 = *puVar1;
  param_1 = param_1 + 1;
  puVar1 = puVar1 + 1;
 }
 return;
}

/* @@ 0xFFF56724 sub_FFF56724 | 49B | ghidra | callers(1): sub_FFF317DE */
void sub_FFF56724(void)
{
 undefined1 *puVar1;
 undefined1 *puVar2;
 int iVar3;
 puVar1 = &DAT_00000944;
 puVar2 = &DAT_00004311;
 for (iVar3 = 0x20; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = puVar2 + 1;
 }
 puVar1 = &DAT_00000904;
 puVar2 = &DAT_000042d1;
 for (iVar3 = 0x40; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = puVar2 + 1;
 }
 DAT_00000964 = _DAT_000042cd;
 return;
}

/* @@ 0xFFF56755 sub_FFF56755 | 37B | ghidra | callers(0):  */
void sub_FFF56755(char param_1)
{
 char cVar1;
 sub_FFF565B0(DAT_000042c4);
 for (; param_1 != '\0'; param_1 = param_1 + -1) {
  do {
   cVar1 = sub_FFF5677A(1);
  } while (cVar1 == '\0');
 }
 return;
}

/* @@ 0xFFF5677A sub_FFF5677A | 174B | ghidra | callers(2): sub_FFF10333, sub_FFF56755 */
undefined1 sub_FFF5677A(byte param_1)
{
 uint uVar1;
 byte bVar2;
 byte bVar5;
 uint uVar3;
 int iVar4;
 char cVar6;
 uint uVar7;
 undefined1 local_1c;
 bVar2 = DAT_00004332;
 uVar1 = (uint)DAT_00004332;
 local_1c = 0;
 if (uVar1 != 0) {
  uVar3 = (uint)DAT_00004331;
  cVar6 = '\x02';
  uVar7 = (uint)param_1;
  do {
   bVar5 = sub_FFF1AD69((byte)uVar3,0,bVar2,uVar7);
   uVar3 = (uint)(char)bVar5;
   if ((uVar3 == 0) || (uVar3 == uVar1)) {
    cVar6 = cVar6 + -1;
    uVar7 = uVar7 ^ 1;
   }
   iVar4 = sub_FFF56AAE(bVar5);
  } while ((iVar4 != 0) && (cVar6 != '\0'));
  if (uVar3 != DAT_00004331) {
   if (param_1 == 0) {
    DAT_0000d666 = DAT_0000d666 + -1;
   }
   else {
    DAT_0000d666 = DAT_0000d666 + '\x01';
   }
   DAT_00004331 = bVar5;
   sub_FFF56E5D(bVar5,DAT_00004332);
   if ((((uVar3 != DAT_000042c5) && (uVar3 != DAT_000042c6)) && (uVar3 != DAT_000042c7)) &&
    (uVar3 != DAT_000042c8)) {
    local_1c = 1;
    sub_FFF56DD3(0x42c5,DAT_00004331);
    sub_FFF5683D();
   }
   DAT_0000d5ab = DAT_0000d5ab | 0x10;
  }
 }
 return local_1c;
}

/* @@ 0xFFF56828 sub_FFF56828 | 21B | ghidra | callers(2): sub_FFF10333, sub_FFF56FB6 */
void sub_FFF56828(uint param_1)
{
 DAT_00004331 = (&DAT_000042c5)[param_1 & 0xff];
 return;
}

/* @@ 0xFFF5683D sub_FFF5683D | 246B | ghidra | callers(4): sub_FFF537EE, sub_FFF565B0, sub_FFF5665B, sub_FFF5677A | strings:          */
void sub_FFF5683D(void)
{
 byte bVar1;
 undefined4 uVar2;
 undefined1 *puVar3;
 char *pcVar4;
 char cVar7;
 uint uVar5;
 char *pcVar6;
 int iVar8;
 undefined1 *puVar9;
 undefined1 *puVar10;
 undefined1 *puVar11;
 ushort *puVar12;
 byte *pbVar13;
 char *pcVar14;
 char *pcVar15;
 char local_28;
 int local_24;
 local_24 = 4;
 puVar9 = &DAT_000042c9;
 pbVar13 = &DAT_000042c5;
 puVar10 = &DAT_000042cd;
 puVar11 = &DAT_000042d1;
 pcVar14 = &DAT_00004311;
 pcVar15 = &DAT_00000944;
 puVar12 = &DAT_000008fc;
 do {
  bVar1 = *pbVar13;
  if (bVar1 == 0) {
   cVar7 = '\0';
LAB_fff568b1:
   sub_FFF56ED0(pcVar14,cVar7);
LAB_fff568be:
   *puVar10 = 0;
  }
  else {
   if (bVar1 != 1) {
    if (bVar1 == 2) {
     cVar7 = '\x01';
     goto LAB_fff568b1;
    }
    if (bVar1 == 3) {
     uVar5 = 1;
     goto LAB_fff5689e;
    }
    if (bVar1 != 0xff) {
     cVar7 = bVar1 - 2;
     goto LAB_fff568b1;
    }
    pcVar4 = pcVar14;
    for (iVar8 = 8; iVar8 != 0; iVar8 = iVar8 + -1) {
     *pcVar4 = ' ';
     pcVar4 = pcVar4 + 1;
    }
    goto LAB_fff568be;
   }
   uVar5 = 0;
LAB_fff5689e:
   sub_FFF56EFB(pcVar14,uVar5);
   *puVar10 = 1;
  }
  if (*pbVar13 == 0xff) {
   *puVar9 = 0;
   puVar3 = puVar11;
   for (iVar8 = 0x10; iVar8 != 0; iVar8 = iVar8 + -1) {
    *puVar3 = 0x20;
    puVar3 = puVar3 + 1;
   }
  }
  else {
   iVar8 = sub_FFF7B5FB(pcVar14,"        ",8);
   if (iVar8 == 0) {
    pcVar4 = pcVar14;
    for (iVar8 = 8; iVar8 != 0; iVar8 = iVar8 + -1) {
     *pcVar4 = '-';
     pcVar4 = pcVar4 + 1;
    }
   }
   uVar2 = sub_FFF56E91((uint)*pbVar13);
   local_28 = (char)((uint)uVar2 >> 0x18);
   if (local_28 == '\0') {
    *puVar9 = 1;
    *puVar11 = 0xff;
   }
   else {
    *puVar9 = 0;
    sub_FFF4FAB6(puVar11);
   }
  }
  bVar1 = *pbVar13;
  pbVar13 = pbVar13 + 1;
  *puVar12 = (ushort)bVar1;
  pcVar4 = pcVar15;
  pcVar6 = pcVar14;
  for (iVar8 = 8; iVar8 != 0; iVar8 = iVar8 + -1) {
   *pcVar4 = *pcVar6;
   pcVar4 = pcVar4 + 1;
   pcVar6 = pcVar6 + 1;
  }
  pcVar15 = pcVar15 + 8;
  pcVar14 = pcVar14 + 8;
  puVar10 = puVar10 + 1;
  puVar11 = puVar11 + 0x10;
  puVar9 = puVar9 + 1;
  local_24 = local_24 + -1;
  puVar12 = puVar12 + 1;
  if (local_24 == 0) {
   return;
  }
 } while( true );
}

/* @@ 0xFFF56933 sub_FFF56933 | 119B | ghidra | callers(1): sub_FFF24B9F */
void sub_FFF56933(void)
{
 bool bVar1;
 undefined4 uVar2;
 undefined1 *puVar3;
 byte *pbVar4;
 char *pcVar5;
 int iVar6;
 char local_18;
 bVar1 = false;
 if (((DAT_0000c0d9 == 0x89) || (DAT_0000c0d9 == 0x9a)) || (DAT_0000c0d9 == 0x8d)) {
  iVar6 = 4;
  pcVar5 = &DAT_000042c9;
  pbVar4 = &DAT_000042c5;
  puVar3 = &DAT_000042d1;
  do {
   if (((*pbVar4 != 0xff) && (uVar2 = sub_FFF56E91((uint)*pbVar4), *pcVar5 != '\0')) &&
    (local_18 = (char)((uint)uVar2 >> 0x18), local_18 != '\0')) {
    *pcVar5 = '\0';
    sub_FFF4FAB6(puVar3);
    bVar1 = true;
   }
   pbVar4 = pbVar4 + 1;
   puVar3 = puVar3 + 0x10;
   pcVar5 = pcVar5 + 1;
   iVar6 = iVar6 + -1;
  } while (iVar6 != 0);
  if (bVar1) {
   sub_FFF28759('\0');
   DAT_0000d5ab = DAT_0000d5ab | 0x10;
   return;
  }
 }
 return;
}

/* @@ 0xFFF569AA sub_FFF569AA | 25B | ghidra | callers(1): sub_FFF38AF6 */
bool sub_FFF569AA(void)
{
 undefined4 uVar1;
 char local_4;
 uVar1 = sub_FFF56E91((uint)DAT_00004331);
 local_4 = (char)((uint)uVar1 >> 0x18);
 return local_4 == '\0';
}

/* @@ 0xFFF569C3 sub_FFF569C3 | 171B | ghidra | callers(2): sub_FFF38AF0, sub_FFF38AF6 */
undefined4 sub_FFF569C3(char param_1)
{
 undefined1 *puVar1;
 byte bVar2;
 uint uVar3;
 char cVar4;
 int iVar5;
 bool bVar6;
 undefined1 auStack_20 [7];
 char local_19;
 undefined1 auStack_18 [7];
 char local_11;
 uint local_10;
 if (DAT_00004331 == 1) {
  uVar3 = 0;
 }
 else {
  if (DAT_00004331 != 3) {
   if (DAT_00004331 == 0) {
    cVar4 = '\0';
   }
   else if (DAT_00004331 == 2) {
    cVar4 = '\x01';
   }
   else {
    cVar4 = DAT_00004331 - 2;
   }
   sub_FFF56ED0(auStack_20,cVar4);
   goto LAB_fff569ff;
  }
  uVar3 = 1;
 }
 sub_FFF56EFB(auStack_20,uVar3);
LAB_fff569ff:
 puVar1 = auStack_18;
 for (iVar5 = 8; iVar5 != 0; iVar5 = iVar5 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 uVar3 = sub_FFF56E91((uint)DAT_00004331);
 local_10._0_1_ = (char)(uVar3 >> 0x18);
 cVar4 = local_10._0_1_;
 bVar6 = local_10._0_1_ == '\x01';
 local_10 = uVar3;
 if (bVar6) {
  sub_FFF5AE35(auStack_18,uVar3 & 0xff);
 }
 bVar6 = sub_FFF53F50();
 if (bVar6) {
  if ((cVar4 != '\x01') || (local_19 != local_11)) {
   if (param_1 == '\0') {
    return 1;
   }
   sub_FFF53BCF(auStack_20,5);
   sub_FFF373DE();
   return 1;
  }
  if (param_1 == '\0') {
   return 2;
  }
  bVar2 = 2;
 }
 else {
  if (param_1 == '\0') {
   return 2;
  }
  bVar2 = 3;
 }
 sub_FFF10FAE(bVar2,'\x01',0);
 return 2;
}

/* @@ 0xFFF56A6E sub_FFF56A6E | 48B | ghidra | callers(0):  */
bool sub_FFF56A6E(char param_1,byte param_2)
{
 int iVar1;
 char acStack_c [8];
 if (param_1 == '\0') {
  sub_FFF56ED0(acStack_c,param_2);
 }
 else {
  sub_FFF56EFB(acStack_c,(uint)param_2);
 }
 iVar1 = sub_FFF7B5FB(acStack_c,"        ",8);
 return iVar1 == 0;
}

/* @@ 0xFFF56A9E sub_FFF56A9E | 56B | ghidra | callers(2): sub_FFF56AA6, sub_FFF56AAE | strings:          */
bool sub_FFF56A9E(byte param_1)
{
 bool bVar1;
 bVar1 = sub_FFF56A6E('\0',param_1);
 return bVar1;
}

/* @@ 0xFFF56AA6 sub_FFF56AA6 | 56B | ghidra | callers(1): sub_FFF56AAE */
bool sub_FFF56AA6(byte param_1)
{
 bool bVar1;
 bVar1 = sub_FFF56A6E('\x01',param_1);
 return bVar1;
}

/* @@ 0xFFF56AAE sub_FFF56AAE | 242B | ghidra | callers(6): sub_FFF565B0, sub_FFF5677A, sub_FFF56DD3, sub_FFF56E14, sub_FFF56E38 | strings:         ; CQCQCQ   */
undefined4 sub_FFF56AAE(byte param_1)
{
 char *pcVar1;
 bool bVar2;
 char cVar3;
 int iVar4;
 undefined4 uVar5;
 char local_18 [8];
 char acStack_10 [8];
 pcVar1 = local_18;
 uVar5 = 0;
 for (iVar4 = 8; iVar4 != 0; iVar4 = iVar4 + -1) {
  *pcVar1 = 0;
  pcVar1 = pcVar1 + 1;
 }
 if (param_1 == 1) {
  sub_FFF56EFB(local_18,0);
  bVar2 = sub_FFF56AA6(0);
  uVar5 = 1;
  if (bVar2) goto LAB_fff56b81;
  cVar3 = '\x01';
 }
 else {
  if (param_1 != 3) {
   if (param_1 <= DAT_00004332) {
    if (param_1 == 0) {
     cVar3 = '\0';
    }
    else if (param_1 == 2) {
     cVar3 = '\x01';
    }
    else {
     cVar3 = param_1 - 2;
    }
    bVar2 = sub_FFF56F61(cVar3);
    if (!bVar2) {
     sub_FFF56ED0(local_18,cVar3);
     iVar4 = sub_FFF7B5FB(local_18,"        ",8);
     if ((iVar4 != 0) || ((DAT_000042c4 == '\0' && (cVar3 == '\0')))) goto LAB_fff56b81;
    }
    uVar5 = 1;
   }
   goto LAB_fff56b81;
  }
  uVar5 = 1;
  sub_FFF56EFB(local_18,1);
  bVar2 = sub_FFF56AA6(1);
  if (((bVar2) || (bVar2 = sub_FFF56AA6(0), !bVar2)) || (bVar2 = sub_FFF56A9E(0), !bVar2))
  goto LAB_fff56b81;
  cVar3 = '\x02';
 }
 uVar5 = 1;
 sub_FFF56ED0(acStack_10,cVar3);
 iVar4 = sub_FFF7B5FB(local_18,acStack_10,8);
 if ((iVar4 != 0) && (iVar4 = sub_FFF7B5FB(local_18,&DAT_0000ea22,7), iVar4 != 0)) {
  uVar5 = 0;
 }
LAB_fff56b81:
 if ((local_18[0] == '/') || (iVar4 = sub_FFF7B5FB(local_18,"CQCQCQ  ",8), iVar4 == 0)) {
  uVar5 = 1;
 }
 return uVar5;
}

/* @@ 0xFFF56BA0 sub_FFF56BA0 | 46B | ghidra | callers(2): sub_FFF56705, sub_FFF56BF2 */
undefined4 sub_FFF56BA0(undefined1 *param_1,uint param_2)
{
 uint uVar1;
 uint uVar2;
 undefined4 uVar3;
 uVar1 = param_2 & 0xff;
 uVar2 = sub_FFF56DBE(uVar1);
 uVar3 = 0;
 if ((uVar1 == 1) || (uVar1 == 3)) {
  sub_FFF56EFB(param_1,uVar2);
  uVar3 = 1;
 }
 else {
  sub_FFF56ED0(param_1,(char)uVar2 + -2);
 }
 return uVar3;
}

/* @@ 0xFFF56BCE sub_FFF56BCE | 11B | ghidra | callers(1): sub_FFF1F4C7 */
undefined4 sub_FFF56BCE(void)
{
 undefined4 uVar1;
 uVar1 = sub_FFF56BFF((uint)DAT_00004331);
 return uVar1;
}

/* @@ 0xFFF56BD9 sub_FFF56BD9 | 12B | ghidra | callers(1): sub_FFF1F4C7 */
bool sub_FFF56BD9(void)
{
 bool bVar1;
 bVar1 = sub_FFF56C77((uint)DAT_00004331);
 return bVar1;
}

/* @@ 0xFFF56BE5 sub_FFF56BE5 | 13B | ghidra | callers(1): sub_FFF3470C */
undefined4 sub_FFF56BE5(uint param_1)
{
 undefined4 uVar1;
 uVar1 = sub_FFF56BFF((uint)(byte)(&DAT_000042c5)[param_1 & 0xff]);
 return uVar1;
}

/* @@ 0xFFF56BF2 sub_FFF56BF2 | 186B | ghidra | callers(4): sub_FFF3470C, sub_FFF56BCE, sub_FFF56BD9, sub_FFF56BE5 | strings:          */
bool sub_FFF56BF2(uint param_1)
{
 bool bVar1;
 bVar1 = sub_FFF56C77((uint)(byte)(&DAT_000042c5)[param_1 & 0xff]);
 return bVar1;
}

/* @@ 0xFFF56BFF sub_FFF56BFF | 120B | ghidra | callers(0):  */
undefined4 sub_FFF56BFF(uint param_1)
{
 int iVar1;
 int iVar2;
 uint uVar3;
 bool bVar4;
 bool bVar5;
 undefined4 uVar6;
 char cVar7;
 char acStack_28 [8];
 char acStack_20 [8];
 char acStack_18 [8];
 iVar1 = sub_FFF56BA0(acStack_28,param_1 & 0xff);
 iVar2 = sub_FFF7B5FB(acStack_28,"        ",8);
 uVar6 = 1;
 if (iVar2 != 0) {
  uVar3 = sub_FFF56DBE(param_1 & 0xff);
  cVar7 = (char)uVar3;
  if (iVar1 == 0) {
   cVar7 = cVar7 + -2;
  }
  bVar4 = sub_FFF56F61(cVar7);
  bVar5 = sub_FFF56F83(cVar7);
  sub_FFF56F0B(acStack_20,cVar7);
  sub_FFF56F36(acStack_18,cVar7);
  sub_FFF56CE8(acStack_28,acStack_20,acStack_18,DAT_00004336,
        CONCAT13((char)iVar1,CONCAT12(bVar5,CONCAT11(bVar4,1))));
  uVar6 = 0;
 }
 return uVar6;
}

/* @@ 0xFFF56C77 sub_FFF56C77 | 53B | ghidra | callers(0):  */
bool sub_FFF56C77(uint param_1)
{
 int iVar1;
 char acStack_c [8];
 sub_FFF56BA0(acStack_c,param_1 & 0xff);
 iVar1 = sub_FFF7B5FB(acStack_c,"        ",8);
 if (iVar1 != 0) {
  sub_FFF56CAC(acStack_c,'\x01');
  sub_FFF14568(0);
 }
 return iVar1 == 0;
}

/* @@ 0xFFF56CAC sub_FFF56CAC | 38B | ghidra | callers(2): sub_FFF380FB, sub_FFF56BF2 */
void sub_FFF56CAC(undefined1 *param_1,char param_2)
{
 sub_FFF5A5F7(param_1);
 sub_FFF3EFEA();
 sub_FFF4C9B8();
 sub_FFF14587('\x01');
 if (param_2 != '\0') {
  sub_FFF3D55A(param_1);
 }
 return;
}

/* @@ 0xFFF56CD2 sub_FFF56CD2 | 22B | ghidra | callers(6): sub_FFF1F5EE, sub_FFF20231, sub_FFF2026D, sub_FFF20337, sub_FFF20A0A */
void sub_FFF56CD2(void)
{
 sub_FFF5A839('\0');
 sub_FFF3EFEA();
 sub_FFF287BA(DAT_0000c0d9);
 return;
}

/* @@ 0xFFF56CE8 sub_FFF56CE8 | 214B | ghidra | callers(2): sub_FFF380FB, sub_FFF56BF2 */
void sub_FFF56CE8(undefined1 *param_1,char *param_2,char *param_3,undefined2 param_4,
        undefined4 param_5)
{
 byte bVar1;
 undefined4 uVar2;
 undefined4 uVar3;
 bool bVar4;
 undefined1 in_stack_ffffffab;
 undefined4 local_40;
 undefined4 local_3c;
 char acStack_38 [8];
 char acStack_30 [8];
 char acStack_28 [8];
 uVar2 = sub_FFF4FA11();
 uVar3 = sub_FFF4FA47();
 local_40._0_1_ = (char)((uint)uVar2 >> 0x18);
 bVar4 = local_40._0_1_ != '\x02';
 local_40 = uVar2;
 if (bVar4) {
  local_40 = 0xffff;
 }
 local_3c._0_1_ = (char)((uint)uVar3 >> 0x18);
 bVar4 = local_3c._0_1_ != '\x02';
 local_3c = uVar3;
 if (bVar4) {
  local_3c = 0xffff;
 }
 bVar1 = (&DAT_0000d3c4)[(uint)DAT_0000d5ad * 0x24];
 sub_FFF4E033(acStack_38);
 sub_FFF4E06B(acStack_30);
 uVar2 = 0xfff56d55;
 sub_FFF4E0A5(acStack_28);
 sub_FFF5A6CE(acStack_38,acStack_30,acStack_28,local_40._2_2_,
       CONCAT22(local_3c._2_2_,CONCAT11((bVar1 & 7) >> 1 != 0,in_stack_ffffffab)),param_1,
       param_2,param_3,CONCAT22(param_4,(short)((uint)param_5 >> 0x10)),
       CONCAT13(param_5._2_1_,(int3)uVar2));
 sub_FFF3E934();
 sub_FFF3EA12();
 sub_FFF4E05E(0xd5c1,acStack_38);
 sub_FFF4E096(0xd5c1,acStack_30);
 sub_FFF4E0D0(0xd5c1,acStack_28);
 sub_FFF3EEFF();
 if ((char)param_5 != '\0') {
  sub_FFF3D55A(param_1);
 }
 return;
}

/* @@ 0xFFF56DBE sub_FFF56DBE | 21B | ghidra | callers(3): sub_FFF56BA0, sub_FFF56BF2, sub_FFF56E91 */
uint sub_FFF56DBE(uint param_1)
{
 uint uVar1;
 byte local_4 [4];
 uVar1 = param_1 & 0xff;
 if (uVar1 < 4) {
  local_4[0] = 2;
  local_4[1] = 0;
  local_4[2] = 3;
  local_4[3] = 1;
  uVar1 = (uint)local_4[uVar1];
 }
 return uVar1;
}

/* @@ 0xFFF56DD3 sub_FFF56DD3 | 65B | ghidra | callers(3): sub_FFF565B0, sub_FFF5665B, sub_FFF5677A */
void sub_FFF56DD3(int param_1,byte param_2)
{
 int iVar1;
 uint uVar2;
 byte bVar3;
 uint uVar4;
 bVar3 = 0;
 do {
  uVar2 = 0;
  uVar4 = 0;
  do {
   if (DAT_00004332 < bVar3) {
    *(undefined1 *)(param_1 + uVar2) = 0xff;
LAB_fff56dff:
    uVar2 = uVar2 + 1 & 0xff;
    uVar4 = uVar2;
   }
   else {
    iVar1 = sub_FFF56AAE(bVar3);
    if (iVar1 == 0) {
     *(byte *)(param_1 + uVar2) = bVar3;
     goto LAB_fff56dff;
    }
   }
   bVar3 = bVar3 + 1;
  } while (uVar4 < 4);
  if (param_2 < bVar3) {
   return;
  }
 } while( true );
}

/* @@ 0xFFF56E14 sub_FFF56E14 | 36B | ghidra | callers(1): sub_FFF3B5DE */
short sub_FFF56E14(byte param_1)
{
 int iVar1;
 short sVar2;
 bool bVar3;
 sVar2 = 0;
 do {
  iVar1 = sub_FFF56AAE(param_1);
  if (iVar1 == 0) {
   sVar2 = sVar2 + 1;
  }
  bVar3 = param_1 != 0;
  param_1 = param_1 - 1;
 } while (bVar3);
 if (sVar2 == 0) {
  sVar2 = 0;
 }
 else {
  sVar2 = sVar2 + -1;
 }
 return sVar2;
}

/* @@ 0xFFF56E38 sub_FFF56E38 | 37B | ghidra | callers(1): sub_FFF5665B */
byte sub_FFF56E38(short param_1)
{
 int iVar1;
 short sVar2;
 byte bVar3;
 byte bVar4;
 sVar2 = param_1 + 1;
 bVar4 = 0;
 do {
  bVar3 = bVar4;
  iVar1 = sub_FFF56AAE(bVar3);
  if (iVar1 == 0) {
   sVar2 = sVar2 + -1;
  }
  bVar4 = bVar3 + 1;
 } while (sVar2 != 0);
 if (bVar4 != 0) {
  bVar4 = bVar3;
 }
 return bVar4;
}

/* @@ 0xFFF56E5D sub_FFF56E5D | 52B | ghidra | callers(2): sub_FFF565B0, sub_FFF5677A */
void sub_FFF56E5D(byte param_1,byte param_2)
{
 char cVar1;
 int iVar2;
 byte bVar3;
 char cVar4;
 char cVar5;
 cVar4 = '\0';
 cVar5 = '\0';
 for (bVar3 = 0; bVar3 <= param_2; bVar3 = bVar3 + 1) {
  iVar2 = sub_FFF56AAE(bVar3);
  if (iVar2 != 0) {
   cVar4 = cVar4 + '\x01';
  }
  cVar1 = cVar4;
  if (bVar3 != param_1) {
   cVar1 = cVar5;
  }
  cVar5 = cVar1;
 }
 DAT_00004333 = cVar5;
 DAT_00004334 = cVar4;
 return;
}

/* @@ 0xFFF56E91 sub_FFF56E91 | 24B | ghidra | callers(6): sub_FFF34336, sub_FFF343B0, sub_FFF5683D, sub_FFF56933, sub_FFF569AA */
undefined4 sub_FFF56E91(uint param_1)
{
 uint uVar1;
 undefined4 uVar2;
 uVar1 = sub_FFF56DBE(param_1 & 0xff);
 uVar2 = sub_FFF4F99F(uVar1);
 return uVar2;
}

/* @@ 0xFFF56E9A sub_FFF56E9A | 54B | ghidra | callers(1): sub_FFF565B0 */
void sub_FFF56E9A(void)
{
 sub_FFF59C5E(&DAT_0000f2a1,&DAT_0000f3ff,&DAT_0000f40d,&DAT_0000f56b,&DAT_0000f6c9,&DAT_0000f6fb,
       &DAT_0000f702);
 return;
}

/* @@ 0xFFF56ED0 sub_FFF56ED0 | 43B | ghidra | callers(6): sub_FFF4FE07, sub_FFF5683D, sub_FFF569C3, sub_FFF56A9E, sub_FFF56AAE */
void sub_FFF56ED0(undefined1 *param_1,char param_2)
{
 char cVar1;
 cVar1 = sub_FFF1B259(&DAT_0000f6c9,'2',param_2);
 sub_FFF57B6D(param_1,&DAT_0000f2a1 + ((int)cVar1 - 1U & 0xff) * 7);
 return;
}

/* @@ 0xFFF56EFB sub_FFF56EFB | 16B | ghidra | callers(6): sub_FFF4FE07, sub_FFF5683D, sub_FFF569C3, sub_FFF56A9E, sub_FFF56AAE */
void sub_FFF56EFB(undefined1 *param_1,uint param_2)
{
 sub_FFF57B6D(param_1,&DAT_0000f3ff + (param_2 & 0xff) * 7);
 return;
}

/* @@ 0xFFF56F0B sub_FFF56F0B | 43B | ghidra | callers(1): sub_FFF56BF2 */
void sub_FFF56F0B(undefined1 *param_1,char param_2)
{
 char cVar1;
 cVar1 = sub_FFF1B259(&DAT_0000f6c9,'2',param_2);
 sub_FFF57B6D(param_1,&DAT_0000f40d + ((int)cVar1 - 1U & 0xff) * 7);
 return;
}

/* @@ 0xFFF56F36 sub_FFF56F36 | 43B | ghidra | callers(2): sub_FFF565B0, sub_FFF56BF2 */
void sub_FFF56F36(undefined1 *param_1,char param_2)
{
 char cVar1;
 cVar1 = sub_FFF1B259(&DAT_0000f6c9,'2',param_2);
 sub_FFF57B6D(param_1,&DAT_0000f56b + ((int)cVar1 - 1U & 0xff) * 7);
 return;
}

/* @@ 0xFFF56F61 sub_FFF56F61 | 34B | ghidra | callers(2): sub_FFF56AAE, sub_FFF56BF2 */
bool sub_FFF56F61(char param_1)
{
 char cVar1;
 bool bVar2;
 cVar1 = sub_FFF1B259(&DAT_0000f6c9,'2',param_1);
 bVar2 = sub_FFF1AA89(0xf6fb,(int)cVar1 - 1U & 0xff);
 return bVar2;
}

/* @@ 0xFFF56F83 sub_FFF56F83 | 34B | ghidra | callers(1): sub_FFF56BF2 */
bool sub_FFF56F83(char param_1)
{
 char cVar1;
 bool bVar2;
 cVar1 = sub_FFF1B259(&DAT_0000f6c9,'2',param_1);
 bVar2 = sub_FFF1AA89(0xf702,(int)cVar1 - 1U & 0xff);
 return bVar2;
}

/* @@ 0xFFF56FA5 sub_FFF56FA5 | 17B | ghidra | callers(1): sub_FFF1F5EE */
void sub_FFF56FA5(void)
{
 if (DAT_0000c0d9 == 0x8d) {
  sub_FFF3BF6F();
  return;
 }
 return;
}

/* @@ 0xFFF56FB6 sub_FFF56FB6 | 31B | ghidra | callers(1): sub_FFF37194 */
void sub_FFF56FB6(void)
{
 if ((DAT_0000c0d9 == 0x89) || (DAT_0000c0d9 == 0x9a)) {
  sub_FFF56828(DAT_00003420 & 3);
  return;
 }
 return;
}

/* @@ 0xFFF56FD5 sub_FFF56FD5 | 126B | ghidra | callers(3): sub_FFF1C774, sub_FFF3EF7E, sub_FFF4CB1B | strings: CQCQCQ   */
void sub_FFF56FD5(char param_1)
{
 undefined1 *puVar1;
 undefined1 *puVar2;
 int iVar3;
 sub_FFF4C9C2(DAT_00000fc0);
 *(undefined1 *)((int)DAT_00000fc0 + 3) = 0;
 *(undefined1 *)(DAT_00000fc0 + 2) = 0;
 *(undefined2 *)((int)DAT_00000fc0 + 5) = 0xffff;
 *(undefined1 *)(DAT_00000fc0 + 0x23) = 0;
 *(undefined1 *)((int)DAT_00000fc0 + 0x47) = 0xff;
 *(undefined1 *)(DAT_00000fc0 + 0x24) = 0xff;
 *(undefined2 *)((int)DAT_00000fc0 + 0x49) = 0xffff;
 if (param_1 != '\0') {
  puVar1 = (undefined1 *)((int)DAT_00000fc0 + 0x4b);
  for (iVar3 = 8; iVar3 != 0; iVar3 = iVar3 + -1) {
   *puVar1 = 0x20;
   puVar1 = puVar1 + 1;
  }
  puVar1 = (undefined1 *)((int)DAT_00000fc0 + 0x53);
  for (iVar3 = 8; iVar3 != 0; iVar3 = iVar3 + -1) {
   *puVar1 = 0x20;
   puVar1 = puVar1 + 1;
  }
 }
 sub_FFF5906F((undefined4 *)((int)DAT_00000fc0 + 7));
 sub_FFF5906F((undefined4 *)((int)DAT_00000fc0 + 0x5b));
 puVar2 = &aCqcqcq_0;
 puVar1 = (undefined1 *)((int)DAT_00000fc0 + 0x7d);
 for (iVar3 = 8; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = puVar2 + 1;
 }
 return;
}

/* @@ 0xFFF57053 sub_FFF57053 | 13B | ghidra | callers(0):  */
void sub_FFF57053(undefined4 param_1,undefined4 param_2,undefined4 param_3)
{
 DAT_00000fb4 = param_1;
 DAT_00000fb8 = param_2;
 DAT_00000fbc = param_3;
 return;
}

