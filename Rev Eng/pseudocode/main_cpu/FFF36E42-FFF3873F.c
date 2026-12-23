/* @@ 0xFFF36E42 sub_FFF36E42 | 45B | ghidra | callers(1): sub_FFF3698E */
undefined4 sub_FFF36E42(void)
{
 undefined4 uVar1;
 uVar1 = 0;
 if ((*(ushort *)(&DAT_fff8cc72 + (uint)DAT_0000c3f4 * 2) != 0xffff) &&
  ((*(ushort *)(&DAT_fff8cc72 + (uint)DAT_0000c3f4 * 2) & 0xff) <= (ushort)DAT_0000da73)) {
  uVar1 = 1;
 }
 return uVar1;
}

/* @@ 0xFFF36E6F sub_FFF36E6F | 45B | ghidra | callers(1): sub_FFF3698E */
undefined4 sub_FFF36E6F(void)
{
 undefined4 uVar1;
 uVar1 = 0;
 if ((*(ushort *)(&DAT_fff8cc88 + (uint)DAT_0000c3f5 * 2) != 0xffff) &&
  ((*(ushort *)(&DAT_fff8cc88 + (uint)DAT_0000c3f5 * 2) & 0xff) <= (ushort)DAT_0000da72)) {
  uVar1 = 1;
 }
 return uVar1;
}

/* @@ 0xFFF36E9C sub_FFF36E9C | 49B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF36E9C(void)
{
 undefined1 *puVar1;
 int iVar2;
 DAT_00000838 = DAT_00000838 & 0x7f;
 _DAT_000007ac = 0;
 puVar1 = &DAT_00000839;
 for (iVar2 = 2; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 DAT_0000083c = 0;
 DAT_00000842 = 0xffff;
 DAT_0000af79 = 0;
 return;
}

/* @@ 0xFFF36ECD sub_FFF36ECD | 9B | ghidra | callers(9): sub_FFF0F487, sub_FFF107BA, sub_FFF1E125, sub_FFF2103B, sub_FFF239AC */
undefined1 sub_FFF36ECD(void)
{
 return DAT_000007ac;
}

/* @@ 0xFFF36ED6 sub_FFF36ED6 | 24B | ghidra | callers(2): sub_FFF65898, sub_FFF6760A */
undefined4 sub_FFF36ED6(void)
{
 char cVar1;
 undefined4 uVar2;
 cVar1 = sub_FFF36ECD();
 uVar2 = 1;
 if ((cVar1 == '\0') && (cVar1 = sub_FFF10EC0(), cVar1 == '\0')) {
  uVar2 = 0;
 }
 return uVar2;
}

/* @@ 0xFFF36EEE sub_FFF36EEE | 12B | ghidra | callers(3): sub_FFF372A8, sub_FFF373DE, sub_FFF38D31 */
void sub_FFF36EEE(void)
{
 DAT_00000842 = 0xffff;
 return;
}

/* @@ 0xFFF36EFA sub_FFF36EFA | 53B | ghidra | callers(3): sub_FFF36F2F, sub_FFF36FF1, sub_FFF37575 */
byte sub_FFF36EFA(byte param_1)
{
 int iVar1;
 byte bVar2;
 byte bVar3;
 bVar3 = param_1;
 for (bVar2 = 0; bVar2 <= param_1; bVar2 = bVar2 + 1) {
  iVar1 = (**(code **)(&DAT_fff7fe18 + (uint)DAT_000007ac * 0x30))(bVar2);
  if (iVar1 != 0) {
   bVar3 = bVar3 - 1;
  }
 }
 return bVar3;
}

/* @@ 0xFFF36F2F sub_FFF36F2F | 75B | ghidra | callers(3): sub_FFF36FF1, sub_FFF3711F, sub_FFF372A8 */
uint sub_FFF36F2F(byte param_1)
{
 byte bVar2;
 int iVar1;
 byte bVar3;
 uint uVar4;
 uint uVar5;
 bVar2 = sub_FFF36EFA(param_1);
 uVar4 = (uint)param_1;
 uVar5 = uVar4;
 for (; -1 < (int)uVar4; uVar4 = uVar4 - 1) {
  iVar1 = (**(code **)(&DAT_fff7fe18 + (uint)DAT_000007ac * 0x30))(uVar4 & 0xff);
  if (iVar1 == 0) {
   bVar3 = sub_FFF36EFA((byte)uVar4);
   if (bVar2 / 4 != bVar3 / 4) break;
   uVar5 = uVar4;
  }
 }
 return uVar5 & 0xff;
}

/* @@ 0xFFF36F7A sub_FFF36F7A | 66B | ghidra | callers(4): sub_FFF370FC, sub_FFF3747D, sub_FFF374C2, sub_FFF37518 */
byte sub_FFF36F7A(byte param_1,char param_2)
{
 uint uVar1;
 int iVar2;
 uVar1 = (uint)DAT_000007ac;
 do {
  if ((byte)(&DAT_fff7fe05)[uVar1 * 0x30] < param_1) {
   return 0xff;
  }
  iVar2 = (**(code **)(&DAT_fff7fe18 + uVar1 * 0x30))(param_1);
  if (iVar2 == 0) {
   if (param_2 == '\0') {
    return param_1;
   }
   param_2 = param_2 + -1;
  }
  param_1 = param_1 + 1;
 } while( true );
}

/* @@ 0xFFF36FBC sub_FFF36FBC | 53B | ghidra | callers(4): sub_FFF37827, sub_FFF37B72, sub_FFF37C90, sub_FFF383DE */
uint sub_FFF36FBC(uint param_1,uint param_2)
{
 uint uVar1;
 int iVar2;
 iVar2 = (param_1 & 0xff) * 0x30;
 if (*(int *)(&DAT_fff7fe30 + iVar2) != 0) {
  for (uVar1 = 0; uVar1 = uVar1 & 0xff, uVar1 <= (byte)(&DAT_fff7fe05)[iVar2]; uVar1 = uVar1 + 1)
  {
   if (param_2 == *(byte *)(uVar1 + *(int *)(&DAT_fff7fe30 + iVar2))) {
    return uVar1;
   }
  }
 }
 return 0;
}

/* @@ 0xFFF36FF1 sub_FFF36FF1 | 267B | ghidra | callers(2): sub_FFF0FD73, sub_FFF372A8 */
undefined4 sub_FFF36FF1(char param_1)
{
 byte bVar3;
 uint uVar1;
 int iVar2;
 byte bVar4;
 int iVar5;
 byte *pbVar6;
 undefined4 uVar7;
 uint uVar8;
 byte local_20 [4];
 iVar5 = (uint)DAT_000007ac * 0x30;
 pbVar6 = &DAT_fff7fe04 + iVar5;
 uVar7 = 0;
 if (*(byte **)(&DAT_fff7fe24 + iVar5) != (byte *)0x0) {
  bVar4 = **(byte **)(&DAT_fff7fe24 + iVar5);
  local_20[0] = bVar4;
  bVar3 = sub_FFF36EFA(DAT_000007ae);
  uVar1 = bVar3 / 4;
  uVar8 = 0xfff37031;
  bVar3 = sub_FFF36EFA(local_20[0]);
  if (uVar1 == bVar3 / 4) {
   param_1 = sub_FFF1B47B(local_20,*pbVar6,(&DAT_fff7fe05)[iVar5],param_1,uVar8 & 0xffffff);
  }
  else {
   local_20[0] = DAT_000007ae;
   if (param_1 == '\0') {
    bVar3 = (&DAT_fff7fe05)[iVar5];
    do {
     param_1 = sub_FFF1B47B(local_20,*pbVar6,bVar3,'\x01',uVar8 & 0xffffff);
     uVar8 = 0xfff3705f;
     bVar3 = sub_FFF36EFA(local_20[0]);
     if (uVar1 != bVar3 / 4) {
      local_20[0] = local_20[0] - 1;
      break;
     }
     bVar3 = (&DAT_fff7fe05)[iVar5];
    } while (bVar3 != local_20[0]);
   }
  }
  while( true ) {
   uVar8 = 0xfff370b1;
   iVar2 = (**(code **)(&DAT_fff7fe18 + iVar5))(local_20[0]);
   if (iVar2 == 0) break;
   param_1 = sub_FFF1B47B(local_20,*pbVar6,(&DAT_fff7fe05)[iVar5],param_1,uVar8 & 0xffffff);
  }
  if (local_20[0] != bVar4) {
   **(byte **)(&DAT_fff7fe24 + iVar5) = local_20[0];
   if (*(undefined1 **)(&DAT_fff7fe28 + iVar5) != (undefined1 *)0x0) {
    **(undefined1 **)(&DAT_fff7fe28 + iVar5) = **(undefined1 **)(&DAT_fff7fe24 + iVar5);
   }
   bVar4 = sub_FFF36EFA(local_20[0]);
   if (uVar1 != bVar4 / 4) {
    uVar1 = sub_FFF36F2F(local_20[0]);
    DAT_000007ae = (byte)uVar1;
    sub_FFF28759('\x02');
   }
   uVar7 = 1;
   (**(code **)(&DAT_fff7fe14 + iVar5))();
   DAT_0000d5ab = DAT_0000d5ab | 0x10;
  }
 }
 return uVar7;
}

/* @@ 0xFFF370FC sub_FFF370FC | 35B | ghidra | callers(1): sub_FFF23A32 */
bool sub_FFF370FC(char param_1)
{
 byte bVar1;
 bVar1 = sub_FFF36F7A(DAT_000007ae,param_1);
 return bVar1 != 0xff;
}

/* @@ 0xFFF3711F sub_FFF3711F | 117B | ghidra | callers(2): sub_FFF239E6, sub_FFF23A0C */
undefined4 sub_FFF3711F(uint param_1)
{
 uint uVar1;
 uint uVar2;
 ushort uVar5;
 int iVar3;
 uint uVar4;
 int iVar6;
 uint uVar7;
 iVar6 = (uint)DAT_000007ac * 0x30;
 uVar2 = (uint)DAT_000007ae;
 uVar1 = param_1 & 0xff;
 uVar7 = uVar2;
 while( true ) {
  do {
   uVar5 = sub_FFF1ADA0((short)uVar7,(ushort)(byte)(&DAT_fff7fe04)[iVar6],
             (ushort)(byte)(&DAT_fff7fe05)[iVar6],uVar1);
   uVar7 = (uint)(byte)uVar5;
   iVar3 = (**(code **)(&DAT_fff7fe18 + iVar6))(uVar7);
  } while (iVar3 != 0);
  uVar4 = sub_FFF36F2F((byte)uVar5);
  if (uVar7 == uVar2) break;
  if ((((int)uVar2 < (int)uVar4) && (uVar1 != 0)) || (((int)uVar4 < (int)uVar2 && (uVar1 == 0))))
  {
   DAT_000007ae = (byte)uVar4;
   (**(code **)(&DAT_fff7fe14 + iVar6))();
   sub_FFF28759('\x02');
   DAT_0000d5ab = DAT_0000d5ab | 0x10;
   return 1;
  }
  if (uVar4 != uVar2) {
   return 0;
  }
 }
 return 0;
}

/* @@ 0xFFF37194 sub_FFF37194 | 180B | ghidra | callers(2): sub_FFF239AC, sub_FFF37277 */
int sub_FFF37194(void)
{
 int iVar1;
 iVar1 = 0;
 if (DAT_0000c0d9 < 0x25) {
  if (DAT_0000bf33 == '\0') {
   return 1;
  }
  return 2;
 }
 switch(DAT_000036a8) {
 case 0x1d:
  return 0xc;
 case 0x22:
  return 0xd;
 case 0x23:
  return 0xe;
 case 0x24:
  if (DAT_0000c0d9 != 0x9e) {
   return 0;
  }
  sub_FFF4C753(DAT_00003420);
  iVar1 = sub_FFF4C682();
  break;
 case 0x25:
  sub_FFF4C605();
  iVar1 = sub_FFF4BFFE();
  break;
 case 0x26:
  iVar1 = sub_FFF4B548();
  break;
 case 0x28:
  sub_FFF56FB6();
  iVar1 = sub_FFF566B6();
  break;
 case 0x29:
  iVar1 = sub_FFF5308B();
  if (iVar1 == 0) {
   return 0;
  }
  sub_FFF5358B();
  return iVar1;
 case 0x2c:
  sub_FFF540EE();
  iVar1 = sub_FFF53B67();
  break;
 case 0x2d:
  sub_FFF52546();
  iVar1 = sub_FFF510FC();
  break;
 case 0x2e:
  sub_FFF55871();
  iVar1 = sub_FFF5585A();
 }
 return iVar1;
}

/* @@ 0xFFF37248 sub_FFF37248 | 47B | ghidra | callers(3): sub_FFF37277, sub_FFF37293, sub_FFF372A8 */
char sub_FFF37248(uint param_1)
{
 int iVar1;
 int iVar2;
 byte bVar3;
 char cVar4;
 iVar2 = (param_1 & 0xff) * 0x30;
 cVar4 = '\0';
 for (bVar3 = 0; bVar3 <= (byte)(&DAT_fff7fe05)[iVar2]; bVar3 = bVar3 + 1) {
  iVar1 = (**(code **)(&DAT_fff7fe18 + iVar2))(bVar3);
  if (iVar1 == 0) {
   cVar4 = cVar4 + '\x01';
  }
 }
 return cVar4;
}

/* @@ 0xFFF37277 sub_FFF37277 | 28B | ghidra | callers(1): sub_FFF1F829 */
undefined4 sub_FFF37277(void)
{
 uint uVar1;
 char cVar2;
 undefined4 uVar3;
 uVar1 = sub_FFF37194();
 uVar3 = 0;
 if ((uVar1 != 0) && ((uVar1 == 0xff || (cVar2 = sub_FFF37248(uVar1), cVar2 != '\0')))) {
  uVar3 = 1;
 }
 return uVar3;
}

/* @@ 0xFFF37293 sub_FFF37293 | 21B | ghidra | callers(0):  */
void sub_FFF37293(void)
{
 char cVar1;
 if ((DAT_000007ac == 0) || (cVar1 = sub_FFF37248((uint)DAT_000007ac), cVar1 != '\0')) {
  return;
 }
 sub_FFF373DE();
 return;
}

/* @@ 0xFFF372A8 sub_FFF372A8 | 203B | ghidra | callers(4): sub_FFF239AC, sub_FFF3739C, sub_FFF39BFF, sub_FFF39CF7 */
undefined4 sub_FFF372A8(byte param_1,undefined2 param_2)
{
 byte bVar1;
 undefined1 *puVar2;
 undefined1 uVar4;
 char cVar5;
 byte bVar6;
 uint uVar3;
 int iVar7;
 int iVar8;
 undefined4 uVar9;
 sub_FFF6891B();
 iVar8 = (uint)param_1 * 0x30;
 puVar2 = &DAT_000007b0;
 uVar9 = 0;
 DAT_000007ac = param_1;
 DAT_00000842 = param_2;
 for (iVar7 = 4; iVar7 != 0; iVar7 = iVar7 + -1) {
  *puVar2 = 0xff;
  puVar2 = puVar2 + 1;
 }
 uVar4 = 0;
 DAT_00000838 = DAT_00000838 & 0x7f;
 if (*(undefined1 **)(&DAT_fff7fe28 + iVar8) != (undefined1 *)0x0) {
  uVar4 = **(undefined1 **)(&DAT_fff7fe28 + iVar8);
 }
 if (*(undefined1 **)(&DAT_fff7fe24 + iVar8) != (undefined1 *)0x0) {
  **(undefined1 **)(&DAT_fff7fe24 + iVar8) = uVar4;
  if (*(code **)(&DAT_fff7fe08 + iVar8) != (code *)0x0) {
   uVar4 = (**(code **)(&DAT_fff7fe08 + iVar8))();
   **(undefined1 **)(&DAT_fff7fe24 + iVar8) = uVar4;
  }
  bVar1 = (&DAT_fff7fe05)[iVar8];
  bVar6 = **(byte **)(&DAT_fff7fe24 + iVar8);
  **(byte **)(&DAT_fff7fe24 + iVar8) = (bVar6 < bVar1) * bVar6 + (bVar6 >= bVar1) * bVar1;
  uVar3 = sub_FFF36F2F(**(byte **)(&DAT_fff7fe24 + iVar8));
  DAT_000007ae = (undefined1)uVar3;
 }
 cVar5 = sub_FFF37248((uint)DAT_000007ac);
 if (cVar5 == '\0') {
  DAT_000007ac = 0;
  sub_FFF36EEE();
  uVar9 = 1;
 }
 else {
  bVar6 = sub_FFF1104E();
  uVar3 = (uint)bVar6;
  if (*(undefined1 **)(&DAT_fff7fe24 + iVar8) != (undefined1 *)0x0) {
   iVar7 = (**(code **)(&DAT_fff7fe18 + iVar8))(**(undefined1 **)(&DAT_fff7fe24 + iVar8));
   if (iVar7 == 0) {
    uVar3 = 0;
   }
   else {
    sub_FFF36FF1('\x01');
    uVar3 = sub_FFF36F2F(**(byte **)(&DAT_fff7fe24 + iVar8));
    DAT_000007ae = (undefined1)uVar3;
   }
  }
  (**(code **)(&DAT_fff7fe14 + iVar8))(uVar3);
  sub_FFF28759('\x02');
 }
 if (DAT_000007ac < 0x11) {
  DAT_00000844 = (&DAT_fff7fe2e)[(uint)DAT_000007ac * 0x18];
 }
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 return uVar9;
}

/* @@ 0xFFF37373 sub_FFF37373 | 41B | ghidra | callers(0):  */
undefined1 sub_FFF37373(uint param_1)
{
 undefined1 local_4 [4];
 DAT_0000083c = 0;
 local_4[0] = 2;
 if (*(code **)(&DAT_fff7fe0c + (param_1 & 0xff) * 0x30) != (code *)0x0) {
  (**(code **)(&DAT_fff7fe0c + (param_1 & 0xff) * 0x30))(local_4);
 }
 return local_4[0];
}

/* @@ 0xFFF3739C sub_FFF3739C | 13B | ghidra | callers(0):  */
void sub_FFF3739C(void)
{
 sub_FFF372A8(DAT_00000840,DAT_00000842);
 return;
}

/* @@ 0xFFF373A9 sub_FFF373A9 | 53B | ghidra | callers(1): sub_FFF378AF */
undefined4 sub_FFF373A9(undefined1 param_1)
{
 if (*(code **)(&DAT_fff7fe1c + (uint)DAT_000007ac * 0x30) != (code *)0x0) {
  (**(code **)(&DAT_fff7fe1c + (uint)DAT_000007ac * 0x30))();
 }
 DAT_00000840 = param_1;
 sub_FFF3755C(sub_FFF3739C);
 return 1;
}

/* @@ 0xFFF373DE sub_FFF373DE | 92B | ghidra | callers(83): sub_FFF0BBF7, sub_FFF0BDAD, sub_FFF0C94B, sub_FFF0D3B1, sub_FFF10F43 */
undefined4 sub_FFF373DE(void)
{
 int iVar1;
 undefined4 uVar2;
 uVar2 = 0;
 if (DAT_000007ac != 0) {
  iVar1 = (uint)DAT_000007ac * 0x30;
  uVar2 = 4;
  if (*(undefined1 **)(&DAT_fff7fe28 + iVar1) != (undefined1 *)0x0) {
   **(undefined1 **)(&DAT_fff7fe28 + iVar1) = **(undefined1 **)(&DAT_fff7fe24 + iVar1);
  }
  if (*(code **)(&DAT_fff7fe1c + iVar1) != (code *)0x0) {
   uVar2 = (**(code **)(&DAT_fff7fe1c + iVar1))();
  }
  DAT_000007ac = 0;
  if (DAT_00000842 != -1) {
   DAT_00003420 = DAT_00000842;
   sub_FFF36EEE();
  }
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
 }
 return uVar2;
}

/* @@ 0xFFF3743A sub_FFF3743A | 2B | ghidra | callers(0):  */
undefined4 sub_FFF3743A(void)
{
 undefined4 uVar1;
 uVar1 = sub_FFF373DE();
 return uVar1;
}

/* @@ 0xFFF3743C sub_FFF3743C | 65B | ghidra | callers(2): sub_FFF21A70, sub_FFF4184B */
void sub_FFF3743C(char param_1)
{
 char cVar1;
 if (((DAT_000007ac == '\0') ||
   ((cVar1 = DAT_00000844._0_1_, param_1 != '\0' &&
   (cVar1 = (char)DAT_00000844, param_1 != '\x01')))) ||
  ((cVar1 != '\x01' && ((cVar1 != '\x02' || ((DAT_0000d3be & 0x40) == 0)))))) {
  return;
 }
 sub_FFF373DE();
 return;
}

/* @@ 0xFFF3747D sub_FFF3747D | 69B | ghidra | callers(1): sub_FFF23A32 */
bool sub_FFF3747D(char param_1)
{
 uint uVar1;
 byte bVar2;
 bool bVar3;
 uVar1 = (uint)DAT_000007ac;
 bVar3 = false;
 if (*(int *)(&DAT_fff7fe30 + uVar1 * 0x30) != 0) {
  bVar2 = sub_FFF36F7A(DAT_000007ae,param_1);
  if (bVar2 != 0xff) {
   bVar3 = ((&DAT_fff7fe20)
       [(uint)*(byte *)(*(int *)(&DAT_fff7fe30 + uVar1 * 0x30) + (uint)bVar2) * 0x30] & 0x80
       ) != 0;
  }
 }
 return bVar3;
}

/* @@ 0xFFF374C2 sub_FFF374C2 | 86B | ghidra | callers(1): sub_FFF23A32 */
undefined4 sub_FFF374C2(char param_1)
{
 byte bVar1;
 byte bVar2;
 int iVar3;
 undefined4 uVar4;
 iVar3 = (uint)DAT_000007ac * 0x30;
 uVar4 = 2;
 bVar2 = sub_FFF36F7A(DAT_000007ae,param_1);
 if (bVar2 != 0xff) {
  bVar1 = **(byte **)(&DAT_fff7fe24 + iVar3);
  **(byte **)(&DAT_fff7fe24 + iVar3) = bVar2;
  DAT_0000083c = 0;
  DAT_00000841 = '\0';
  if (*(undefined1 **)(&DAT_fff7fe28 + iVar3) != (undefined1 *)0x0) {
   **(undefined1 **)(&DAT_fff7fe28 + iVar3) = **(undefined1 **)(&DAT_fff7fe24 + iVar3);
  }
  if ((*(code **)(&DAT_fff7fe10 + iVar3) != (code *)0x0) &&
   (uVar4 = (**(code **)(&DAT_fff7fe10 + iVar3))(), DAT_00000841 != '\0')) {
   **(byte **)(&DAT_fff7fe24 + iVar3) = bVar1;
  }
 }
 return uVar4;
}

/* @@ 0xFFF37518 sub_FFF37518 | 68B | ghidra | callers(1): sub_FFF23A32 */
undefined1 sub_FFF37518(char param_1)
{
 byte bVar1;
 int iVar2;
 undefined1 uVar3;
 iVar2 = (uint)DAT_000007ac * 0x30;
 uVar3 = 0;
 bVar1 = sub_FFF36F7A(DAT_000007ae,param_1);
 if (bVar1 != 0xff) {
  if (((&DAT_fff7fe20)[iVar2] & 0x80) == 0) {
   uVar3 = (&DAT_fff7fe2d)[(uint)*(byte *)(*(int *)(&DAT_fff7fe30 + iVar2) + (uint)bVar1) * 0x30]
   ;
  }
  else {
   uVar3 = (&DAT_fff7fe2d)[iVar2];
  }
 }
 return uVar3;
}

/* @@ 0xFFF3755C sub_FFF3755C | 10B | ghidra | callers(92): sub_FFF373A9, sub_FFF37C69, sub_FFF37DCC, sub_FFF37DEB, sub_FFF37E22 */
void sub_FFF3755C(undefined4 param_1)
{
 DAT_0000083c = param_1;
 return;
}

/* @@ 0xFFF37566 sub_FFF37566 | 15B | ghidra | callers(1): sub_FFF23A85 */
void sub_FFF37566(void)
{
 if (DAT_0000083c == (code *)0x0) {
  return;
 }
 (*DAT_0000083c)();
 return;
}

/* @@ 0xFFF37575 sub_FFF37575 | 511B | ghidra | callers(1): sub_FFF268D9 | strings: P :          -           */
void sub_FFF37575(void)
{
 char *pcVar1;
 byte bVar2;
 char cVar3;
 char *pcVar4;
 int iVar5;
 char cVar6;
 uint uVar7;
 uint uVar8;
 undefined1 *puVar9;
 ushort uVar11;
 short sVar12;
 undefined1 *puVar10;
 char *pcVar13;
 char *pcVar14;
 undefined1 *puVar15;
 uint *puVar16;
 int iVar17;
 undefined4 in_stack_ffffffa8;
 undefined4 uVar18;
 char acStack_54 [28];
 char *local_38;
 undefined1 *local_34;
 undefined *local_30;
 int local_2c;
 int local_28;
 undefined1 *local_24;
 uVar11 = 0;
 local_30 = &DAT_fff7fe04 + (uint)DAT_000007ac * 0x30;
 uVar8 = 0;
 uVar7 = 0;
 if (*(byte **)(&DAT_fff7fe24 + (uint)DAT_000007ac * 0x30) != (byte *)0x0) {
  bVar2 = sub_FFF36EFA(**(byte **)(&DAT_fff7fe24 + (uint)DAT_000007ac * 0x30));
  uVar11 = (ushort)bVar2;
  bVar2 = sub_FFF36EFA(DAT_000007ae);
  uVar8 = (uint)bVar2;
  in_stack_ffffffa8 = 0xfff375ba;
  bVar2 = sub_FFF36EFA(local_30[1]);
  uVar7 = (uint)bVar2;
 }
 sVar12 = uVar11 - (short)uVar8;
 DAT_0000b440 = (char)((int)uVar8 >> 2) + '\x01';
 DAT_0000b441 = (char)((int)uVar7 >> 2) + '\x01';
 DAT_0000b43f = DAT_000007ac;
 if ((sVar12 < 0) || (3 < sVar12)) {
  DAT_0000b50a = '\0';
 }
 else {
  DAT_0000b50a = (char)sVar12 + '\x01';
 }
 puVar15 = &DAT_0000b442;
 local_24 = &DAT_0000b443;
 local_34 = &DAT_0000b45b;
 local_38 = &DAT_0000b442;
 local_2c = 0;
 local_28 = 4;
 puVar10 = &DAT_000007b0;
 iVar17 = 0;
 puVar9 = &DAT_00000834;
 pcVar13 = &DAT_000007b4;
 puVar16 = &DAT_00000814;
 do {
  *puVar15 = *puVar10;
  pcVar14 = local_24 + iVar17;
  pcVar1 = pcVar14;
  pcVar4 = pcVar13;
  for (iVar5 = 0x18; iVar5 != 0; iVar5 = iVar5 + -1) {
   *pcVar1 = *pcVar4;
   pcVar1 = pcVar1 + 1;
   pcVar4 = pcVar4 + 1;
  }
  cVar6 = local_30[0x28];
  if (cVar6 == '\x01') {
   if (local_2c < 3) {
    pcVar4 = "P :          -          ";
    pcVar1 = acStack_54;
    for (iVar5 = 0x19; iVar5 != 0; iVar5 = iVar5 + -1) {
     *pcVar1 = *pcVar4;
     pcVar1 = pcVar1 + 1;
     pcVar4 = pcVar4 + 1;
    }
    pcVar14 = &DAT_0000b45b + iVar17;
    pcVar1 = pcVar14;
    pcVar4 = acStack_54;
    for (iVar5 = 0x18; iVar5 != 0; iVar5 = iVar5 + -1) {
     *pcVar1 = *pcVar4;
     pcVar1 = pcVar1 + 1;
     pcVar4 = pcVar4 + 1;
    }
    puVar15[0x1a] = (char)local_2c + '1';
    uVar18 = CONCAT13(1,(int3)in_stack_ffffffa8);
    sub_FFF2509E(puVar15 + 0x1c,*puVar16,'\0','\x01',uVar18);
    sub_FFF2509E(puVar15 + 0x27,puVar16[1],'\0','\x01',CONCAT13(1,(int3)uVar18));
    cVar3 = '\t';
    cVar6 = '.';
LAB_fff376a6:
    in_stack_ffffffa8 = 0xfff376ad;
    sub_FFF28053(pcVar14,'\x18',cVar6,cVar3);
   }
  }
  else {
   if (cVar6 == '\x02') {
    cVar3 = '\x0f';
    cVar6 = '0';
    goto LAB_fff376a6;
   }
   if (cVar6 == '\x05') {
    puVar15[0x31] = *puVar9;
   }
  }
  puVar9 = puVar9 + 1;
  local_2c = local_2c + 1;
  iVar17 = iVar17 + 0x32;
  puVar15 = puVar15 + 0x32;
  puVar16 = puVar16 + 2;
  puVar10 = puVar10 + 1;
  pcVar13 = pcVar13 + 0x18;
  local_28 = local_28 + -1;
 } while (local_28 != 0);
 if ((DAT_000007ac == 1) || (DAT_000007ac == 2)) {
  iVar17 = 4;
  pcVar13 = local_38;
  do {
   cVar6 = *pcVar13;
   if (cVar6 == '&') {
    if ((DAT_00011ad4 == '\x01') || (DAT_0000c3e3 == '\x01')) {
     cVar6 = '(';
    }
    else {
     cVar6 = '\'';
    }
LAB_fff37734:
    *pcVar13 = cVar6;
   }
   else {
    if (cVar6 == ' ') {
     bVar2 = sub_FFF36DC8();
     cVar6 = '!';
     if (bVar2 != 0) {
      cVar6 = '\"';
     }
     goto LAB_fff37734;
    }
    if (cVar6 == '#') {
     cVar3 = sub_FFF435AA();
     cVar6 = '$';
     if (cVar3 != '\0') {
      cVar6 = '%';
     }
     goto LAB_fff37734;
    }
   }
   pcVar13 = pcVar13 + 0x32;
   iVar17 = iVar17 + -1;
  } while (iVar17 != 0);
 }
 sub_FFF2501F(2,&DAT_0000b50b);
 if ((((DAT_0000b50b == 'e') || (DAT_0000b50b == 'f')) || (DAT_0000b50b == 'g')) ||
  (DAT_0000b50b == 'h')) {
  DAT_0000b50a = 0;
  return;
 }
 return;
}

/* @@ 0xFFF37774 sub_FFF37774 | 101B | ghidra | callers(1): sub_FFF3A24B */
void sub_FFF37774(void)
{
 (**(code **)(&DAT_fff7fe14 + (uint)DAT_000007ac * 0x30))();
 return;
}

/* @@ 0xFFF3778B sub_FFF3778B | 78B | ghidra | callers(0):  */
undefined4 sub_FFF3778B(void)
{
 undefined4 uVar1;
 uVar1 = 0;
 if (((((DAT_000007ac == '\x01') || (DAT_000007ac == '\x11')) || (DAT_000007ac == '\x12')) ||
   ((((DAT_000007ac == '\x1d' || (DAT_000007ac == ' ')) ||
    ((DAT_000007ac == '#' || ((DAT_000007ac == '\x13' || (DAT_000007ac == '\x14')))))) ||
   (DAT_000007ac == '\x15')))) ||
  ((((DAT_000007ac == '\x1e' || (DAT_000007ac == '\x1f')) || (DAT_000007ac == '&')) ||
   ((DAT_000007ac == '\x0f' || (DAT_000007ac == '\x10')))))) {
  uVar1 = 1;
 }
 return uVar1;
}

/* @@ 0xFFF377D9 sub_FFF377D9 | 71B | ghidra | callers(1): sub_FFF368DF */
undefined4 sub_FFF377D9(void)
{
 undefined4 uVar1;
 uVar1 = 0;
 if (((((DAT_000007ac == '\x01') || (DAT_000007ac == '\x02')) || (DAT_000007ac == '\x11')) ||
   (((DAT_000007ac == '\x12' || (DAT_000007ac == '\x13')) ||
   ((DAT_000007ac == '\x14' || ((DAT_000007ac == '\x15' || (DAT_000007ac == '\x16')))))))) ||
  ((DAT_000007ac == '\x17' ||
   ((((DAT_000007ac == '\x18' || (DAT_000007ac == '\v')) || (DAT_000007ac == '\x0f')) ||
   (DAT_000007ac == '\x10')))))) {
  uVar1 = 1;
 }
 return uVar1;
}

/* @@ 0xFFF37820 sub_FFF37820 | 3B | ghidra | callers(0):  */
undefined4 sub_FFF37820(void)
{
 return 0;
}

/* @@ 0xFFF37823 sub_FFF37823 | 1B | ghidra | callers(0):  */
void sub_FFF37823(void)
{
 return;
}

/* @@ 0xFFF37824 sub_FFF37824 | 3B | ghidra | callers(0):  */
undefined4 sub_FFF37824(void)
{
 return 0;
}

/* @@ 0xFFF37827 sub_FFF37827 | 136B | ghidra | callers(0):  */
uint sub_FFF37827(void)
{
 char cVar1;
 uint uVar2;
 uVar2 = (uint)**(byte **)(&DAT_fff7fe24 + (uint)DAT_000007ac * 0x30);
 cVar1 = *(char *)(*(int *)(&DAT_fff7fe30 + (uint)DAT_000007ac * 0x30) + uVar2);
 if ((cVar1 == '\x14') || (cVar1 == '\x15')) {
  cVar1 = sub_FFF2BE21();
  uVar2 = 0x15;
  if (cVar1 == '\x01') {
   uVar2 = 0x14;
  }
 }
 else if (cVar1 == '\x16') {
  cVar1 = sub_FFF4CB27();
  if (cVar1 == '\0') {
   return uVar2;
  }
  uVar2 = 0x17;
 }
 else if (cVar1 == '\x17') {
  cVar1 = sub_FFF4CB27();
  if (cVar1 == '\x01') {
   return uVar2;
  }
  uVar2 = 0x16;
 }
 else {
  if ((cVar1 != '\x12') && (cVar1 != '\x1d')) {
   return uVar2;
  }
  uVar2 = 0x1d;
  if (DAT_0000c0d9 != 8) {
   uVar2 = 0x12;
  }
 }
 uVar2 = sub_FFF36FBC((uint)DAT_000007ac,uVar2);
 return uVar2;
}

/* @@ 0xFFF378AF sub_FFF378AF | 136B | ghidra | callers(1): sub_FFF3799A */
undefined1 sub_FFF378AF(void)
{
 byte bVar1;
 uint uVar2;
 int iVar3;
 undefined4 uVar4;
 undefined1 local_c [4];
 local_c[0] = 2;
 iVar3 = 0;
 bVar1 = *(byte *)(*(int *)(&DAT_fff7fe30 + (uint)DAT_000007ac * 0x30) +
         (uint)**(byte **)(&DAT_fff7fe24 + (uint)DAT_000007ac * 0x30));
 uVar2 = (uint)bVar1;
 if ((((((uVar2 == 0x23) || (uVar2 == 0x16)) || (uVar2 == 0x17)) ||
   ((uVar2 == 0x2c || (uVar2 == 0x2d)))) ||
   ((uVar2 == 0x2e || ((uVar2 == 0x2f || (uVar2 == 0x1a)))))) &&
  (((DAT_0000d5a8 & 0x80) != 0 || ((DAT_0000d5a8 & 0x40) != 0)))) {
  DAT_00000841 = 1;
 }
 else {
  if (*(code **)(&DAT_fff7fe0c + uVar2 * 0x30) != (code *)0x0) {
   iVar3 = (**(code **)(&DAT_fff7fe0c + uVar2 * 0x30))(local_c);
  }
  if ((iVar3 == 0) && (((&DAT_fff7fe20)[uVar2 * 0x30] & 0x80) != 0)) {
   uVar4 = sub_FFF373A9(bVar1);
   local_c[0] = (undefined1)uVar4;
  }
 }
 return local_c[0];
}

/* @@ 0xFFF37937 sub_FFF37937 | 99B | ghidra | callers(0):  */
void sub_FFF37937(void)
{
 uint uVar1;
 int iVar2;
 int iVar3;
 uint uVar4;
 uint uVar5;
 uint uVar6;
 iVar3 = (uint)DAT_000007ac * 0x30;
 uVar1 = (uint)DAT_000007ae;
 uVar5 = 0;
 do {
  uVar4 = 0;
  uVar6 = 0;
  do {
   uVar5 = uVar5 & 0xff;
   if ((byte)(&DAT_fff7fe05)[iVar3] < uVar5) {
    *(undefined1 *)(uVar4 + 0x7b0) = 0xff;
LAB_fff37985:
    uVar4 = uVar4 + 1 & 0xff;
    uVar6 = uVar4;
   }
   else {
    iVar2 = (**(code **)(&DAT_fff7fe18 + iVar3))(uVar5);
    if (iVar2 == 0) {
     *(undefined1 *)(uVar4 + 0x7b0) = *(undefined1 *)(*(int *)(&DAT_fff7fe30 + iVar3) + uVar5);
     goto LAB_fff37985;
    }
   }
   uVar5 = uVar5 + 1;
  } while (uVar6 < 4);
  uVar5 = uVar5 & 0xff;
  if (uVar1 < uVar5) {
   return;
  }
 } while( true );
}

/* @@ 0xFFF3799A sub_FFF3799A | 3B | ghidra | callers(0):  */
undefined1 sub_FFF3799A(void)
{
 undefined1 uVar1;
 uVar1 = sub_FFF378AF();
 return uVar1;
}

/* @@ 0xFFF3799D sub_FFF3799D | 107B | ghidra | callers(2): sub_FFF37A08, sub_FFF37A7E */
undefined4 sub_FFF3799D(char param_1)
{
 byte bVar1;
 char cVar2;
 bool bVar3;
 if (param_1 == '\x12') {
  if (DAT_0000c0d9 != 8) {
   return 0;
  }
 }
 else if (param_1 == '\x1d') {
  if (DAT_0000c0d9 == 8) {
   return 0;
  }
 }
 else if (param_1 == ' ') {
  if (((((DAT_0000d408 & 0x40) == 0) || ((DAT_0000d3be & 0x80) == 0)) &&
    (((DAT_0000d408 & 0x80) == 0 || (bVar1 = sub_FFF36DC8(), bVar1 != 0)))) &&
   (cVar2 = sub_FFF435AA(), cVar2 == '\0')) {
   return 0;
  }
 }
 else {
  if ((param_1 != '\x13') && (param_1 != '#')) {
   return 0;
  }
  bVar3 = sub_FFF29B8A();
  if (bVar3) {
   return 0;
  }
 }
 return 1;
}

/* @@ 0xFFF37A08 sub_FFF37A08 | 118B | ghidra | callers(0):  */
undefined4 sub_FFF37A08(uint param_1)
{
 int iVar1;
 char cVar3;
 undefined4 uVar2;
 cVar3 = (&DAT_fff9b612)[param_1 & 0xff];
 if (cVar3 == '\x11') {
  iVar1 = sub_FFF1F33F();
  if ((iVar1 == 0) || (cVar3 = sub_FFF435AA(), cVar3 != '\0')) {
   return 1;
  }
  return 0;
 }
 if (cVar3 == '\x14') {
  if (((DAT_0000d408 & 0x80) == 0) && ((DAT_0000d408 & 0x40) == 0)) {
   return 1;
  }
  cVar3 = sub_FFF2BE21();
  if (cVar3 == '\0') {
   return 1;
  }
 }
 else {
  if (cVar3 != '\x15') {
   uVar2 = sub_FFF3799D(cVar3);
   return uVar2;
  }
  if (((DAT_0000d408 & 0x80) == 0) && ((DAT_0000d408 & 0x40) == 0)) {
   return 1;
  }
  cVar3 = sub_FFF2BE21();
  if (cVar3 == '\x01') {
   return 1;
  }
 }
 return 0;
}

/* @@ 0xFFF37A7E sub_FFF37A7E | 66B | ghidra | callers(0):  */
uint sub_FFF37A7E(uint param_1)
{
 char cVar1;
 bool bVar3;
 uint uVar2;
 cVar1 = (&DAT_fff9b61d)[param_1 & 0xff];
 if (cVar1 == '\x16') {
  bVar3 = sub_FFF4DADD();
  uVar2 = (uint)bVar3;
 }
 else if (cVar1 == '\x17') {
  uVar2 = sub_FFF4DAE7();
 }
 else if (cVar1 == ')') {
  uVar2 = sub_FFF4DB15();
 }
 else if (cVar1 == '*') {
  bVar3 = sub_FFF4DB38();
  uVar2 = (uint)bVar3;
 }
 else {
  if (cVar1 == '\x18') {
   return 0;
  }
  uVar2 = sub_FFF3799D(cVar1);
 }
 return uVar2;
}

/* @@ 0xFFF37AC0 sub_FFF37AC0 | 26B | ghidra | callers(0):  */
void sub_FFF37AC0(uint param_1)
{
 sub_FFF4C693((&DAT_fff9b62a)[param_1 & 0xff]);
 return;
}

/* @@ 0xFFF37ACF sub_FFF37ACF | 184B | ghidra | callers(0):  */
void sub_FFF37ACF(uint param_1)
{
 sub_FFF4C016((&DAT_fff9b62b)[param_1 & 0xff]);
 return;
}

/* @@ 0xFFF37ADE sub_FFF37ADE | 273B | ghidra | callers(0):  */
bool sub_FFF37ADE(uint param_1)
{
 bool bVar1;
 bVar1 = sub_FFF4B5C0((&DAT_fff9b62f)[param_1 & 0xff]);
 return bVar1;
}

/* @@ 0xFFF37AED sub_FFF37AED | 1098B | ghidra | callers(0):  */
bool sub_FFF37AED(uint param_1)
{
 bool bVar1;
 bVar1 = sub_FFF2DF83((&DAT_fff9b66b)[param_1 & 0xff]);
 return bVar1;
}

/* @@ 0xFFF37AFC sub_FFF37AFC | 43B | ghidra | callers(2): sub_FFF38880, sub_FFF388ED */
undefined4 sub_FFF37AFC(void)
{
 int iVar1;
 char cVar3;
 ushort uVar2;
 byte bVar4;
 iVar1 = sub_FFF2B2D0();
 if ((iVar1 != 0) && (cVar3 = sub_FFF4D1E5(), cVar3 == '\x02')) {
  uVar2 = sub_FFF4D23C('\x02');
  bVar4 = sub_FFF53EA4();
  if (uVar2 == bVar4) {
   return 0;
  }
 }
 return 1;
}

/* @@ 0xFFF37B27 sub_FFF37B27 | 152B | ghidra | callers(0):  */
bool sub_FFF37B27(uint param_1)
{
 bool bVar1;
 bVar1 = sub_FFF53ACE((&DAT_fff9b642)[param_1 & 0xff]);
 return bVar1;
}

/* @@ 0xFFF37B36 sub_FFF37B36 | 390B | ghidra | callers(0):  */
bool sub_FFF37B36(uint param_1)
{
 bool bVar1;
 bVar1 = sub_FFF50F74((&DAT_fff9b648)[param_1 & 0xff]);
 return bVar1;
}

/* @@ 0xFFF37B45 sub_FFF37B45 | 15B | ghidra | callers(0):  */
void sub_FFF37B45(uint param_1)
{
 sub_FFF566CA((&DAT_fff9b654)[param_1 & 0xff]);
 return;
}

/* @@ 0xFFF37B54 sub_FFF37B54 | 123B | ghidra | callers(0):  */
bool sub_FFF37B54(uint param_1)
{
 bool bVar1;
 bVar1 = sub_FFF5309A((&DAT_fff9b655)[param_1 & 0xff]);
 return bVar1;
}

/* @@ 0xFFF37B63 sub_FFF37B63 | 101B | ghidra | callers(1): sub_FFF557AE */
bool sub_FFF37B63(uint param_1)
{
 bool bVar1;
 bVar1 = sub_FFF5575D((&DAT_fff9b638)[param_1 & 0xff]);
 return bVar1;
}

/* @@ 0xFFF37B72 sub_FFF37B72 | 17B | ghidra | callers(0):  */
void sub_FFF37B72(void)
{
 byte bVar1;
 bVar1 = sub_FFF3A970();
 sub_FFF36FBC((uint)DAT_000007ac,(uint)bVar1);
 return;
}

/* @@ 0xFFF37B83 sub_FFF37B83 | 208B | ghidra | callers(0):  */
void sub_FFF37B83(void)
{
 int iVar1;
 uint *puVar2;
 uint *puVar3;
 int iVar4;
 int iVar5;
 uint uVar6;
 uint uVar7;
 uint uVar8;
 uint uVar9;
 char cVar10;
 iVar4 = (uint)DAT_000007ac * 0x30;
 uVar9 = (uint)DAT_000007ae;
 uVar7 = 0;
 do {
  uVar6 = 0;
  uVar8 = 0;
  do {
   uVar7 = uVar7 & 0xff;
   if ((byte)(&DAT_fff7fe05)[iVar4] < uVar7) {
    *(undefined1 *)(uVar6 + 0x7b0) = 0xff;
LAB_fff37bd1:
    uVar6 = uVar6 + 1 & 0xff;
    uVar8 = uVar6;
   }
   else {
    iVar1 = (**(code **)(&DAT_fff7fe18 + iVar4))(uVar7);
    if (iVar1 == 0) {
     *(undefined1 *)(uVar6 + 0x7b0) = *(undefined1 *)(*(int *)(&DAT_fff7fe30 + iVar4) + uVar7);
     goto LAB_fff37bd1;
    }
   }
   uVar7 = uVar7 + 1;
  } while (uVar8 < 4);
  uVar7 = uVar7 & 0xff;
  if (uVar9 < uVar7) {
   if (DAT_000007ac == 0xf) {
    uVar9 = 0;
    uVar7 = 0;
    cVar10 = '\0';
    iVar4 = 0;
    iVar1 = 6;
    do {
     sub_FFF2B0F0(cVar10 + 100);
     iVar5 = iVar4 + uVar7;
     uVar7 = uVar7 + 1 & 0xff;
     *(undefined4 *)(iVar5 * 4 + 0x814) = DAT_0000d54e;
     if (uVar7 == 2) {
      puVar3 = (uint *)(uVar9 * 8 + 0x814);
      uVar6 = *puVar3;
      puVar2 = (uint *)(uVar9 * 8 + 0x818);
      uVar7 = 0;
      if (*puVar2 < uVar6) {
       uVar8 = *(uint *)(uVar9 * 8 + 0x818);
       *puVar2 = uVar6;
       *puVar3 = uVar8;
      }
      uVar9 = uVar9 + 1 & 0xff;
      iVar4 = uVar9 << 1;
     }
     cVar10 = cVar10 + '\x01';
     iVar1 = iVar1 + -1;
    } while (iVar1 != 0);
   }
   return;
  }
 } while( true );
}

/* @@ 0xFFF37C53 sub_FFF37C53 | 77B | ghidra | callers(0):  */
bool sub_FFF37C53(uint param_1)
{
 bool bVar1;
 bVar1 = sub_FFF3A9BD((&DAT_fff9b68b)[param_1 & 0xff]);
 return bVar1;
}

/* @@ 0xFFF37C62 sub_FFF37C62 | 7B | ghidra | callers(0):  */
void sub_FFF37C62(void)
{
 sub_FFF373DE();
 sub_FFF6AFB8();
 return;
}

/* @@ 0xFFF37C69 sub_FFF37C69 | 24B | ghidra | callers(0):  */
undefined4 sub_FFF37C69(undefined1 *param_1)
{
 sub_FFF3755C(sub_FFF37C62);
 sub_FFF6AB71(param_1);
 return 1;
}

/* @@ 0xFFF37C81 sub_FFF37C81 | 32B | ghidra | callers(0):  */
void sub_FFF37C81(uint param_1)
{
 sub_FFF6BDEE((&DAT_fff9b688)[param_1 & 0xff]);
 return;
}

/* @@ 0xFFF37C90 sub_FFF37C90 | 17B | ghidra | callers(0):  */
void sub_FFF37C90(void)
{
 char cVar1;
 cVar1 = sub_FFF14226();
 sub_FFF36FBC((uint)DAT_000007ac,(int)cVar1);
 return;
}

/* @@ 0xFFF37CA1 sub_FFF37CA1 | 192B | ghidra | callers(0):  | strings: Direct Input */
void sub_FFF37CA1(void)
{
 uint uVar1;
 byte bVar2;
 int iVar3;
 char *pcVar4;
 char cVar5;
 char *pcVar6;
 int iVar7;
 uint uVar8;
 byte bVar9;
 uint uVar10;
 char *pcVar11;
 byte *pbVar12;
 bVar2 = DAT_000007ae;
 uVar1 = (uint)DAT_000007ac;
 pbVar12 = &DAT_000007b0;
 bVar9 = 0;
 do {
  uVar8 = 0;
  uVar10 = 0;
  do {
   if ((byte)(&DAT_fff7fe05)[uVar1 * 0x30] < bVar9) {
    *(undefined1 *)(uVar8 + 0x7b0) = 0xff;
LAB_fff37ce1:
    uVar8 = uVar8 + 1 & 0xff;
    uVar10 = uVar8;
   }
   else {
    iVar3 = (**(code **)(&DAT_fff7fe18 + uVar1 * 0x30))(bVar9);
    if (iVar3 == 0) {
     *(byte *)(uVar8 + 0x7b0) = bVar9;
     goto LAB_fff37ce1;
    }
   }
   bVar9 = bVar9 + 1;
  } while (uVar10 < 4);
  if (bVar2 < bVar9) {
   iVar3 = 4;
   pcVar11 = &DAT_000007b4;
   do {
    pcVar4 = pcVar11;
    for (iVar7 = 0x18; iVar7 != 0; iVar7 = iVar7 + -1) {
     *pcVar4 = ' ';
     pcVar4 = pcVar4 + 1;
    }
    uVar1 = (uint)*pbVar12;
    if (uVar1 != 0xff) {
     *pbVar12 = (&DAT_fff9b65a)[uVar1] + 0xaa;
     if (uVar1 == 0) {
      cVar5 = sub_FFF2BE7B();
      if (cVar5 == '\x01') {
       pcVar4 = &DAT_fff9ed34;
      }
      else {
       pcVar4 = "Direct Input";
      }
      sub_FFF1AB07(pcVar11,pcVar4);
     }
     else {
      pcVar6 = &DAT_0000bf37 + (uVar1 - 1) * 0x18;
      pcVar4 = pcVar11;
      for (iVar7 = 0x18; iVar7 != 0; iVar7 = iVar7 + -1) {
       *pcVar4 = *pcVar6;
       pcVar4 = pcVar4 + 1;
       pcVar6 = pcVar6 + 1;
      }
     }
    }
    pcVar11 = pcVar11 + 0x18;
    pbVar12 = pbVar12 + 1;
    iVar3 = iVar3 + -1;
   } while (iVar3 != 0);
   return;
  }
 } while( true );
}

/* @@ 0xFFF37D61 sub_FFF37D61 | 48B | ghidra | callers(1): sub_FFF14278 */
void sub_FFF37D61(uint param_1)
{
 sub_FFF1425C((&DAT_fff9b65a)[param_1 & 0xff]);
 return;
}

/* @@ 0xFFF37D70 sub_FFF37D70 | 92B | ghidra | callers(0):  */
void sub_FFF37D70(void)
{
 uint uVar1;
 byte bVar2;
 int iVar3;
 uint uVar4;
 byte bVar5;
 uint uVar6;
 bVar2 = DAT_000007ae;
 uVar1 = (uint)DAT_000007ac;
 bVar5 = 0;
 do {
  uVar4 = 0;
  uVar6 = 0;
  do {
   if ((byte)(&DAT_fff7fe05)[uVar1 * 0x30] < bVar5) {
    *(undefined1 *)(uVar4 + 0x7b0) = 0xff;
LAB_fff37db7:
    uVar4 = uVar4 + 1 & 0xff;
    uVar6 = uVar4;
   }
   else {
    iVar3 = (**(code **)(&DAT_fff7fe18 + uVar1 * 0x30))(bVar5);
    if (iVar3 == 0) {
     *(byte *)(uVar4 + 0x7b0) = bVar5;
     goto LAB_fff37db7;
    }
   }
   bVar5 = bVar5 + 1;
  } while (uVar6 < 4);
  if (bVar2 < bVar5) {
   return;
  }
 } while( true );
}

/* @@ 0xFFF37DCC sub_FFF37DCC | 24B | ghidra | callers(0):  */
undefined4 sub_FFF37DCC(void)
{
 sub_FFF1F374((uint)DAT_000007af);
 sub_FFF3755C(sub_FFF3743A);
 return 4;
}

/* @@ 0xFFF37DE4 sub_FFF37DE4 | 3B | ghidra | callers(0):  */
undefined4 sub_FFF37DE4(void)
{
 return 0;
}

/* @@ 0xFFF37DE7 sub_FFF37DE7 | 4B | ghidra | callers(0):  */
bool sub_FFF37DE7(void)
{
 bool bVar1;
 bVar1 = sub_FFF1F38B();
 return bVar1;
}

/* @@ 0xFFF37DEB sub_FFF37DEB | 41B | ghidra | callers(0):  */
undefined4 sub_FFF37DEB(void)
{
 if (DAT_000007af < 4) {
  DAT_0000c2b0 = DAT_000007af;
 }
 else {
  sub_FFF3C0ED(8);
 }
 sub_FFF3755C(sub_FFF3743A);
 return 4;
}

/* @@ 0xFFF37E14 sub_FFF37E14 | 3B | ghidra | callers(0):  */
undefined4 sub_FFF37E14(void)
{
 return 0;
}

/* @@ 0xFFF37E17 sub_FFF37E17 | 11B | ghidra | callers(0):  */
undefined1 sub_FFF37E17(void)
{
 return DAT_0000c2b0;
}

/* @@ 0xFFF37E22 sub_FFF37E22 | 34B | ghidra | callers(0):  */
undefined4 sub_FFF37E22(void)
{
 DAT_0000bf36 = DAT_000007af;
 sub_FFF437C5();
 sub_FFF3755C(sub_FFF3743A);
 return 4;
}

/* @@ 0xFFF37E44 sub_FFF37E44 | 3B | ghidra | callers(0):  */
undefined4 sub_FFF37E44(void)
{
 return 0;
}

/* @@ 0xFFF37E47 sub_FFF37E47 | 11B | ghidra | callers(0):  */
undefined1 sub_FFF37E47(void)
{
 return DAT_0000bf36;
}

/* @@ 0xFFF37E52 sub_FFF37E52 | 8B | ghidra | callers(0):  */
bool sub_FFF37E52(char param_1)
{
 return param_1 == '\x03';
}

/* @@ 0xFFF37E5A sub_FFF37E5A | 45B | ghidra | callers(0):  */
undefined4 sub_FFF37E5A(char param_1)
{
 undefined4 uVar1;
 uVar1 = 0;
 if (param_1 != '\0') {
  if (param_1 == '\x01') {
   if ((DAT_00000838 & 0x80) == 0) {
    return 0;
   }
  }
  else if ((param_1 == '\x02') && ((DAT_00000838 & 0x80) != 0)) {
   return 0;
  }
  uVar1 = 1;
 }
 return uVar1;
}

/* @@ 0xFFF37E87 sub_FFF37E87 | 3B | ghidra | callers(0):  */
undefined4 sub_FFF37E87(void)
{
 undefined4 uVar1;
 uVar1 = sub_FFF373DE();
 return uVar1;
}

/* @@ 0xFFF37E8A sub_FFF37E8A | 30B | ghidra | callers(0):  */
undefined4 sub_FFF37E8A(void)
{
 DAT_0000c410 = DAT_000007af;
 sub_FFF3755C(sub_FFF37E87);
 return 4;
}

/* @@ 0xFFF37EA8 sub_FFF37EA8 | 11B | ghidra | callers(0):  */
undefined1 sub_FFF37EA8(void)
{
 return DAT_0000c410;
}

/* @@ 0xFFF37EB3 sub_FFF37EB3 | 36B | ghidra | callers(0):  */
char sub_FFF37EB3(void)
{
 if (DAT_0000c410 == '\x02') {
  DAT_00000838 = DAT_00000838 | 0x80;
 }
 else {
  DAT_00000838 = DAT_00000838 & 0x7f;
 }
 return DAT_0000c410;
}

/* @@ 0xFFF37ED7 sub_FFF37ED7 | 145B | ghidra | callers(0):  */
undefined1 * sub_FFF37ED7(void)
{
 byte bVar1;
 uint uVar2;
 int iVar3;
 undefined1 *puVar4;
 bool bVar5;
 int iVar6;
 uint uVar7;
 undefined1 *puVar8;
 byte bVar9;
 uint uVar10;
 int iVar11;
 bVar1 = DAT_000007ae;
 uVar2 = (uint)DAT_000007ac;
 bVar9 = 0;
 do {
  uVar7 = 0;
  uVar10 = 0;
  do {
   if ((byte)(&DAT_fff7fe05)[uVar2 * 0x30] < bVar9) {
    *(undefined1 *)(uVar7 + 0x7b0) = 0xff;
LAB_fff37f1e:
    uVar7 = uVar7 + 1 & 0xff;
    uVar10 = uVar7;
   }
   else {
    iVar3 = (**(code **)(&DAT_fff7fe18 + uVar2 * 0x30))(bVar9);
    if (iVar3 == 0) {
     *(byte *)(uVar7 + 0x7b0) = bVar9;
     goto LAB_fff37f1e;
    }
   }
   bVar9 = bVar9 + 1;
  } while (uVar10 < 4);
  if (bVar1 < bVar9) {
   iVar11 = 4;
   iVar3 = 0;
   puVar8 = &DAT_000007b4;
   do {
    bVar1 = *(byte *)(iVar3 + 0x7b0);
    puVar4 = puVar8;
    for (iVar6 = 0x18; iVar6 != 0; iVar6 = iVar6 + -1) {
     *puVar4 = 0x20;
     puVar4 = puVar4 + 1;
    }
    if (bVar1 < 0x19) {
     bVar5 = sub_FFF50945(puVar8,(uint)bVar1);
     puVar4 = (undefined1 *)(uint)bVar5;
    }
    puVar8 = puVar8 + 0x18;
    iVar3 = iVar3 + 1;
    iVar11 = iVar11 + -1;
   } while (iVar11 != 0);
   return puVar4;
  }
 } while( true );
}

/* @@ 0xFFF37F68 sub_FFF37F68 | 50B | ghidra | callers(0):  */
undefined4 sub_FFF37F68(void)
{
 int iVar1;
 undefined4 uVar2;
 uVar2 = 2;
 iVar1 = sub_FFF4DB72((uint)**(byte **)(&DAT_fff7fe24 + (uint)DAT_000007ac * 0x30));
 if (iVar1 == 0) {
  uVar2 = 4;
 }
 sub_FFF3755C(sub_FFF3743A);
 return uVar2;
}

/* @@ 0xFFF37F9A sub_FFF37F9A | 50B | ghidra | callers(0):  */
undefined4 sub_FFF37F9A(void)
{
 int iVar1;
 undefined4 uVar2;
 uVar2 = 2;
 iVar1 = sub_FFF4DBB2((uint)**(byte **)(&DAT_fff7fe24 + (uint)DAT_000007ac * 0x30));
 if (iVar1 == 0) {
  uVar2 = 4;
 }
 sub_FFF3755C(sub_FFF3743A);
 return uVar2;
}

/* @@ 0xFFF37FCC sub_FFF37FCC | 40B | ghidra | callers(0):  */
void sub_FFF37FCC(uint param_1)
{
 sub_FFF4DB42(param_1 & 0xff);
 return;
}

/* @@ 0xFFF37FD2 sub_FFF37FD2 | 4B | ghidra | callers(0):  */
undefined1 sub_FFF37FD2(void)
{
 undefined1 uVar1;
 uVar1 = sub_FFF4D0DD();
 return uVar1;
}

/* @@ 0xFFF37FD6 sub_FFF37FD6 | 20B | ghidra | callers(0):  */
bool sub_FFF37FD6(uint param_1)
{
 bool bVar1;
 bVar1 = sub_FFF4DB64(param_1 & 0xff);
 return bVar1;
}

/* @@ 0xFFF37FDC sub_FFF37FDC | 6B | ghidra | callers(0):  */
void sub_FFF37FDC(void)
{
 sub_FFF4D1EF('\x01');
 return;
}

/* @@ 0xFFF37FE2 sub_FFF37FE2 | 8B | ghidra | callers(0):  */
bool sub_FFF37FE2(char param_1)
{
 return param_1 == '\x02';
}

/* @@ 0xFFF37FEA sub_FFF37FEA | 15B | ghidra | callers(0):  */
void sub_FFF37FEA(void)
{
 sub_FFF287BA(DAT_0000c0d9);
 sub_FFF373DE();
 return;
}

/* @@ 0xFFF37FF9 sub_FFF37FF9 | 30B | ghidra | callers(0):  */
undefined4 sub_FFF37FF9(void)
{
 DAT_0000c411 = DAT_000007af;
 sub_FFF3755C(sub_FFF37FEA);
 return 4;
}

/* @@ 0xFFF38017 sub_FFF38017 | 11B | ghidra | callers(0):  */
undefined1 sub_FFF38017(void)
{
 return DAT_0000c411;
}

/* @@ 0xFFF38022 sub_FFF38022 | 30B | ghidra | callers(0):  */
undefined4 sub_FFF38022(void)
{
 DAT_0000c412 = DAT_000007af;
 sub_FFF3755C(sub_FFF3743A);
 return 4;
}

/* @@ 0xFFF38040 sub_FFF38040 | 11B | ghidra | callers(0):  */
undefined1 sub_FFF38040(void)
{
 return DAT_0000c412;
}

/* @@ 0xFFF3804B sub_FFF3804B | 170B | ghidra | callers(0):  */
void sub_FFF3804B(void)
{
 uint uVar1;
 byte bVar2;
 undefined1 *puVar3;
 int iVar4;
 undefined1 *puVar5;
 undefined1 *puVar6;
 int iVar7;
 uint uVar8;
 byte bVar10;
 undefined1 *puVar9;
 uint uVar11;
 undefined1 *puVar12;
 char *pcVar13;
 uVar1 = (uint)DAT_000007ac;
 puVar3 = sub_FFF4B780();
 bVar2 = DAT_000007ae;
 pcVar13 = &DAT_000007b0;
 bVar10 = 0;
 do {
  uVar8 = 0;
  uVar11 = 0;
  do {
   if ((byte)(&DAT_fff7fe05)[uVar1 * 0x30] < bVar10) {
    *(undefined1 *)(uVar8 + 0x7b0) = 0xff;
LAB_fff38097:
    uVar8 = uVar8 + 1 & 0xff;
    uVar11 = uVar8;
   }
   else {
    iVar4 = (**(code **)(&DAT_fff7fe18 + uVar1 * 0x30))(bVar10);
    if (iVar4 == 0) {
     *(byte *)(uVar8 + 0x7b0) = bVar10;
     goto LAB_fff38097;
    }
   }
   bVar10 = bVar10 + 1;
  } while (uVar11 < 4);
  if (bVar2 < bVar10) {
   iVar4 = 4;
   puVar12 = &DAT_00000834;
   puVar9 = &DAT_000007b4;
   do {
    puVar5 = puVar9;
    for (iVar7 = 0x18; iVar7 != 0; iVar7 = iVar7 + -1) {
     *puVar5 = 0x20;
     puVar5 = puVar5 + 1;
    }
    *puVar12 = 0;
    if (*pcVar13 == '\0') {
     puVar5 = puVar9;
     puVar6 = puVar3;
     for (iVar7 = 8; iVar7 != 0; iVar7 = iVar7 + -1) {
      *puVar5 = *puVar6;
      puVar5 = puVar5 + 1;
      puVar6 = puVar6 + 1;
     }
    }
    else if (*pcVar13 == '\x01') {
     puVar5 = puVar9;
     puVar6 = puVar3 + 0x1c;
     for (iVar7 = 8; iVar7 != 0; iVar7 = iVar7 + -1) {
      *puVar5 = *puVar6;
      puVar5 = puVar5 + 1;
      puVar6 = puVar6 + 1;
     }
     *puVar12 = 1;
    }
    puVar9 = puVar9 + 0x18;
    puVar12 = puVar12 + 1;
    pcVar13 = pcVar13 + 1;
    iVar4 = iVar4 + -1;
   } while (iVar4 != 0);
   return;
  }
 } while( true );
}

/* @@ 0xFFF380F5 sub_FFF380F5 | 6B | ghidra | callers(1): sub_FFF38113 */
undefined4 sub_FFF380F5(char param_1)
{
 undefined4 uVar1;
 uVar1 = sub_FFF4B787(param_1);
 return uVar1;
}

/* @@ 0xFFF380FB sub_FFF380FB | 167B | ghidra | callers(0):  */
void sub_FFF380FB(void)
{
 sub_FFF4B825(DAT_000007af);
 return;
}

/* @@ 0xFFF38107 sub_FFF38107 | 12B | ghidra | callers(0):  */
undefined4 sub_FFF38107(void)
{
 sub_FFF3755C(sub_FFF380FB);
 return 3;
}

/* @@ 0xFFF38113 sub_FFF38113 | 11B | ghidra | callers(0):  */
bool sub_FFF38113(void)
{
 int iVar1;
 iVar1 = sub_FFF380F5('\0');
 return iVar1 == 1;
}

/* @@ 0xFFF3811E sub_FFF3811E | 197B | ghidra | callers(0):  */
void sub_FFF3811E(void)
{
 char cVar1;
 uint uVar2;
 byte bVar3;
 int iVar4;
 undefined1 *puVar5;
 undefined1 *puVar6;
 int iVar7;
 uint uVar8;
 undefined1 *puVar9;
 byte bVar11;
 undefined1 *puVar10;
 uint uVar12;
 char *pcVar13;
 bVar3 = DAT_000007ae;
 uVar2 = (uint)DAT_000007ac;
 pcVar13 = &DAT_000007b0;
 bVar11 = 0;
 do {
  uVar8 = 0;
  uVar12 = 0;
  do {
   if ((byte)(&DAT_fff7fe05)[uVar2 * 0x30] < bVar11) {
    *(undefined1 *)(uVar8 + 0x7b0) = 0xff;
LAB_fff3815e:
    uVar8 = uVar8 + 1 & 0xff;
    uVar12 = uVar8;
   }
   else {
    iVar4 = (**(code **)(&DAT_fff7fe18 + uVar2 * 0x30))(bVar11);
    if (iVar4 == 0) {
     *(byte *)(uVar8 + 0x7b0) = bVar11;
     goto LAB_fff3815e;
    }
   }
   bVar11 = bVar11 + 1;
  } while (uVar12 < 4);
  if (bVar3 < bVar11) {
   iVar4 = 4;
   puVar10 = &DAT_00000834;
   puVar9 = &DAT_000007b4;
   do {
    puVar5 = puVar9;
    for (iVar7 = 0x18; iVar7 != 0; iVar7 = iVar7 + -1) {
     *puVar5 = 0x20;
     puVar5 = puVar5 + 1;
    }
    *puVar10 = 0;
    cVar1 = *pcVar13;
    if (cVar1 == '\0') {
     puVar6 = &DAT_000034a6;
     puVar5 = puVar9;
     for (iVar7 = 8; iVar7 != 0; iVar7 = iVar7 + -1) {
      *puVar5 = *puVar6;
      puVar5 = puVar5 + 1;
      puVar6 = puVar6 + 1;
     }
    }
    else if (cVar1 == '\x01') {
     puVar6 = &DAT_000034c2;
     puVar5 = puVar9;
     for (iVar7 = 8; iVar7 != 0; iVar7 = iVar7 + -1) {
      *puVar5 = *puVar6;
      puVar5 = puVar5 + 1;
      puVar6 = puVar6 + 1;
     }
    }
    else if (cVar1 == '\x02') {
     puVar6 = &DAT_000034b2;
     puVar5 = puVar9;
     for (iVar7 = 8; iVar7 != 0; iVar7 = iVar7 + -1) {
      *puVar5 = *puVar6;
      puVar5 = puVar5 + 1;
      puVar6 = puVar6 + 1;
     }
    }
    else if (cVar1 == '\x03') {
     puVar6 = &DAT_000034ba;
     puVar5 = puVar9;
     for (iVar7 = 8; iVar7 != 0; iVar7 = iVar7 + -1) {
      *puVar5 = *puVar6;
      puVar5 = puVar5 + 1;
      puVar6 = puVar6 + 1;
     }
    }
    puVar9 = puVar9 + 0x18;
    puVar10 = puVar10 + 1;
    pcVar13 = pcVar13 + 1;
    iVar4 = iVar4 + -1;
   } while (iVar4 != 0);
   return;
  }
 } while( true );
}

/* @@ 0xFFF381E3 sub_FFF381E3 | 6B | ghidra | callers(1): sub_FFF38221 */
undefined4 sub_FFF381E3(char param_1)
{
 undefined4 uVar1;
 uVar1 = sub_FFF4B9CE(param_1);
 return uVar1;
}

/* @@ 0xFFF381E9 sub_FFF381E9 | 14B | ghidra | callers(0):  */
void sub_FFF381E9(void)
{
 sub_FFF4B9FF(DAT_000007af,'\x01');
 return;
}

/* @@ 0xFFF381F7 sub_FFF381F7 | 42B | ghidra | callers(0):  */
undefined4 sub_FFF381F7(void)
{
 bool bVar1;
 undefined4 uVar2;
 bVar1 = sub_FFF4BC1B();
 uVar2 = 0;
 if (!bVar1) {
  uVar2 = sub_FFF4B9FF(DAT_000007af,'\0');
  sub_FFF3755C(sub_FFF381E9);
 }
 return uVar2;
}

/* @@ 0xFFF38221 sub_FFF38221 | 11B | ghidra | callers(0):  */
bool sub_FFF38221(void)
{
 int iVar1;
 iVar1 = sub_FFF381E3('\0');
 return iVar1 == 1;
}

/* @@ 0xFFF3822C sub_FFF3822C | 160B | ghidra | callers(0):  */
void sub_FFF3822C(void)
{
 uint uVar1;
 byte bVar2;
 int iVar3;
 undefined1 *puVar4;
 undefined1 *puVar5;
 int iVar6;
 uint uVar7;
 undefined1 *puVar8;
 byte bVar10;
 undefined1 *puVar9;
 uint uVar11;
 char *pcVar12;
 bVar2 = DAT_000007ae;
 uVar1 = (uint)DAT_000007ac;
 pcVar12 = &DAT_000007b0;
 bVar10 = 0;
 do {
  uVar7 = 0;
  uVar11 = 0;
  do {
   if ((byte)(&DAT_fff7fe05)[uVar1 * 0x30] < bVar10) {
    *(undefined1 *)(uVar7 + 0x7b0) = 0xff;
LAB_fff3826c:
    uVar7 = uVar7 + 1 & 0xff;
    uVar11 = uVar7;
   }
   else {
    iVar3 = (**(code **)(&DAT_fff7fe18 + uVar1 * 0x30))(bVar10);
    if (iVar3 == 0) {
     *(byte *)(uVar7 + 0x7b0) = bVar10;
     goto LAB_fff3826c;
    }
   }
   bVar10 = bVar10 + 1;
  } while (uVar11 < 4);
  if (bVar2 < bVar10) {
   iVar3 = 4;
   puVar9 = &DAT_00000834;
   puVar8 = &DAT_000007b4;
   do {
    puVar4 = puVar8;
    for (iVar6 = 0x18; iVar6 != 0; iVar6 = iVar6 + -1) {
     *puVar4 = 0x20;
     puVar4 = puVar4 + 1;
    }
    *puVar9 = 0;
    if (*pcVar12 == '\0') {
     puVar5 = &DAT_000034a6;
     puVar4 = puVar8;
     for (iVar6 = 8; iVar6 != 0; iVar6 = iVar6 + -1) {
      *puVar4 = *puVar5;
      puVar4 = puVar4 + 1;
      puVar5 = puVar5 + 1;
     }
    }
    else if (*pcVar12 == '\x01') {
     puVar5 = &DAT_000034c2;
     puVar4 = puVar8;
     for (iVar6 = 8; iVar6 != 0; iVar6 = iVar6 + -1) {
      *puVar4 = *puVar5;
      puVar4 = puVar4 + 1;
      puVar5 = puVar5 + 1;
     }
    }
    puVar8 = puVar8 + 0x18;
    puVar9 = puVar9 + 1;
    pcVar12 = pcVar12 + 1;
    iVar3 = iVar3 + -1;
   } while (iVar3 != 0);
   return;
  }
 } while( true );
}

/* @@ 0xFFF382CC sub_FFF382CC | 6B | ghidra | callers(1): sub_FFF3830A */
undefined4 sub_FFF382CC(char param_1)
{
 undefined4 uVar1;
 uVar1 = sub_FFF4B9F6(param_1);
 return uVar1;
}

/* @@ 0xFFF382D2 sub_FFF382D2 | 14B | ghidra | callers(0):  */
void sub_FFF382D2(void)
{
 sub_FFF4BB9C(DAT_000007af,'\x01');
 return;
}

/* @@ 0xFFF382E0 sub_FFF382E0 | 42B | ghidra | callers(0):  */
undefined4 sub_FFF382E0(void)
{
 bool bVar1;
 undefined4 uVar2;
 bVar1 = sub_FFF4BC1B();
 uVar2 = 0;
 if (!bVar1) {
  uVar2 = sub_FFF4BB9C(DAT_000007af,'\0');
  sub_FFF3755C(sub_FFF382D2);
 }
 return uVar2;
}

/* @@ 0xFFF3830A sub_FFF3830A | 11B | ghidra | callers(0):  */
bool sub_FFF3830A(void)
{
 int iVar1;
 iVar1 = sub_FFF382CC('\0');
 return iVar1 == 1;
}

/* @@ 0xFFF38315 sub_FFF38315 | 18B | ghidra | callers(0):  */
void sub_FFF38315(void)
{
 if (DAT_0000c0d9 == 8) {
  sub_FFF3BF6F();
 }
 sub_FFF373DE();
 return;
}

/* @@ 0xFFF38327 sub_FFF38327 | 21B | ghidra | callers(0):  */
undefined4 sub_FFF38327(undefined1 *param_1)
{
 sub_FFF3755C(sub_FFF38315);
 *param_1 = 4;
 return 1;
}

/* @@ 0xFFF3833C sub_FFF3833C | 10B | ghidra | callers(0):  */
void sub_FFF3833C(void)
{
 sub_FFF3C0ED(0x77);
 sub_FFF373DE();
 return;
}

/* @@ 0xFFF38346 sub_FFF38346 | 21B | ghidra | callers(0):  */
undefined4 sub_FFF38346(undefined1 *param_1)
{
 sub_FFF3755C(sub_FFF3833C);
 *param_1 = 1;
 return 1;
}

/* @@ 0xFFF3835B sub_FFF3835B | 10B | ghidra | callers(0):  */
void sub_FFF3835B(void)
{
 sub_FFF3C0ED(0x79);
 sub_FFF373DE();
 return;
}

/* @@ 0xFFF38365 sub_FFF38365 | 21B | ghidra | callers(0):  */
undefined4 sub_FFF38365(undefined1 *param_1)
{
 sub_FFF3755C(sub_FFF3835B);
 *param_1 = 1;
 return 1;
}

/* @@ 0xFFF3837A sub_FFF3837A | 46B | ghidra | callers(0):  */
void sub_FFF3837A(void)
{
 byte bVar1;
 bVar1 = sub_FFF36DC8();
 if (bVar1 == 0) {
  if (((DAT_0000c101 & 0x80) == 0) || ((DAT_0000d408 & 0x40) == 0)) {
   sub_FFF36857();
  }
  else {
   sub_FFF3A18B();
  }
 }
 else {
  sub_FFF368A8();
 }
 sub_FFF373DE();
 return;
}

/* @@ 0xFFF383A8 sub_FFF383A8 | 54B | ghidra | callers(0):  */
undefined4 sub_FFF383A8(undefined1 *param_1)
{
 byte bVar1;
 sub_FFF3755C(sub_FFF3837A);
 bVar1 = sub_FFF36DC8();
 if (((bVar1 == 0) && ((DAT_0000c101 & 0x80) != 0)) && ((DAT_0000d408 & 0x40) != 0)) {
  *param_1 = 2;
 }
 else {
  *param_1 = 1;
 }
 return 1;
}

/* @@ 0xFFF383DE sub_FFF383DE | 44B | ghidra | callers(0):  */
void sub_FFF383DE(void)
{
 char cVar2;
 uint uVar1;
 cVar2 = sub_FFF435AA();
 if (cVar2 == '\0') {
  sub_FFF4361A();
 }
 else {
  sub_FFF435B5();
 }
 sub_FFF373DE();
 cVar2 = sub_FFF435AA();
 if (cVar2 != '\0') {
  uVar1 = sub_FFF36FBC(1,0x23);
  DAT_00000839 = (undefined1)uVar1;
 }
 return;
}

/* @@ 0xFFF3840A sub_FFF3840A | 21B | ghidra | callers(0):  */
undefined4 sub_FFF3840A(undefined1 *param_1)
{
 sub_FFF3755C(sub_FFF383DE);
 *param_1 = 1;
 return 1;
}

/* @@ 0xFFF3841F sub_FFF3841F | 21B | ghidra | callers(0):  */
void sub_FFF3841F(void)
{
 char cVar2;
 ushort uVar1;
 cVar2 = sub_FFF4CB27();
 if (cVar2 == '\0') {
  uVar1 = 0x90;
 }
 else {
  uVar1 = 0x8f;
 }
 sub_FFF3C0ED(uVar1);
 sub_FFF373DE();
 return;
}

/* @@ 0xFFF38434 sub_FFF38434 | 21B | ghidra | callers(0):  */
undefined4 sub_FFF38434(undefined1 *param_1)
{
 sub_FFF3755C(sub_FFF3841F);
 *param_1 = 1;
 return 1;
}

/* @@ 0xFFF38449 sub_FFF38449 | 7B | ghidra | callers(0):  */
void sub_FFF38449(void)
{
 sub_FFF4CC5A();
 sub_FFF373DE();
 return;
}

/* @@ 0xFFF38450 sub_FFF38450 | 46B | ghidra | callers(0):  */
undefined4 sub_FFF38450(undefined1 *param_1)
{
 if ((DAT_0000c101 & 0x80) == 0) {
  sub_FFF3755C(sub_FFF38449);
  *param_1 = 1;
 }
 else {
  sub_FFF3755C(sub_FFF3743A);
  *param_1 = 2;
 }
 return 1;
}

/* @@ 0xFFF3847E sub_FFF3847E | 53B | ghidra | callers(0):  */
void sub_FFF3847E(void)
{
 ushort uVar1;
 char cVar2;
 if (DAT_000007ac == '\x03') {
  uVar1 = 0x91;
 }
 else if (DAT_000007ac == '\b') {
  cVar2 = sub_FFF4CB27();
  if (cVar2 == '\0') {
   uVar1 = 0x93;
  }
  else {
   uVar1 = 0x92;
  }
 }
 else {
  if (DAT_000007ac != '\n') {
   return;
  }
  uVar1 = 0x94;
 }
 sub_FFF3C0ED(uVar1);
 sub_FFF373DE();
 return;
}

/* @@ 0xFFF384B3 sub_FFF384B3 | 21B | ghidra | callers(0):  */
undefined4 sub_FFF384B3(undefined1 *param_1)
{
 sub_FFF3755C(sub_FFF3847E);
 *param_1 = 1;
 return 1;
}

/* @@ 0xFFF384C8 sub_FFF384C8 | 7B | ghidra | callers(0):  */
void sub_FFF384C8(void)
{
 sub_FFF4C15B();
 sub_FFF373DE();
 return;
}

/* @@ 0xFFF384CF sub_FFF384CF | 21B | ghidra | callers(0):  */
undefined4 sub_FFF384CF(undefined1 *param_1)
{
 sub_FFF3755C(sub_FFF384C8);
 *param_1 = 1;
 return 1;
}

/* @@ 0xFFF384E4 sub_FFF384E4 | 16B | ghidra | callers(0):  */
undefined4 sub_FFF384E4(undefined1 *param_1)
{
 sub_FFF4C0BF();
 *param_1 = 3;
 return 2;
}

/* @@ 0xFFF384F4 sub_FFF384F4 | 19B | ghidra | callers(0):  */
void sub_FFF384F4(void)
{
 sub_FFF373DE();
 sub_FFF10F6D(1,sub_FFF384E4,0,0);
 return;
}

/* @@ 0xFFF38507 sub_FFF38507 | 21B | ghidra | callers(0):  */
undefined4 sub_FFF38507(undefined1 *param_1)
{
 sub_FFF3755C(sub_FFF384F4);
 *param_1 = 1;
 return 1;
}

/* @@ 0xFFF3851C sub_FFF3851C | 6B | ghidra | callers(0):  */
void sub_FFF3851C(void)
{
 sub_FFF4C433('\x01');
 return;
}

/* @@ 0xFFF38522 sub_FFF38522 | 38B | ghidra | callers(0):  */
undefined4 sub_FFF38522(undefined1 *param_1)
{
 bool bVar2;
 undefined4 uVar1;
 bVar2 = sub_FFF4C401();
 if (bVar2) {
  *param_1 = 0;
 }
 else {
  uVar1 = sub_FFF4C433('\0');
  *param_1 = (char)uVar1;
  sub_FFF3755C(sub_FFF3851C);
 }
 return 1;
}

/* @@ 0xFFF38548 sub_FFF38548 | 6B | ghidra | callers(0):  */
void sub_FFF38548(void)
{
 sub_FFF4C53A('\x01');
 return;
}

/* @@ 0xFFF3854E sub_FFF3854E | 38B | ghidra | callers(0):  */
undefined4 sub_FFF3854E(undefined1 *param_1)
{
 bool bVar2;
 undefined4 uVar1;
 bVar2 = sub_FFF4C401();
 if (bVar2) {
  *param_1 = 0;
 }
 else {
  uVar1 = sub_FFF4C53A('\0');
  *param_1 = (char)uVar1;
  sub_FFF3755C(sub_FFF38548);
 }
 return 1;
}

/* @@ 0xFFF38574 sub_FFF38574 | 40B | ghidra | callers(0):  */
undefined4 sub_FFF38574(undefined1 *param_1)
{
 DAT_0000d61a._1_1_ = 1;
 sub_FFF4B46E();
 sub_FFF28759('\0');
 sub_FFF3755C(sub_FFF3743A);
 *param_1 = 4;
 return 1;
}

/* @@ 0xFFF3859C sub_FFF3859C | 40B | ghidra | callers(0):  */
undefined4 sub_FFF3859C(undefined1 *param_1)
{
 DAT_0000d61a._1_1_ = 0;
 sub_FFF4B46E();
 sub_FFF28759('\0');
 sub_FFF3755C(sub_FFF3743A);
 *param_1 = 4;
 return 1;
}

/* @@ 0xFFF385C4 sub_FFF385C4 | 9B | ghidra | callers(0):  */
void sub_FFF385C4(void)
{
 sub_FFF373DE();
 sub_FFF4B706('\x01');
 return;
}

/* @@ 0xFFF385CD sub_FFF385CD | 34B | ghidra | callers(0):  */
undefined4 sub_FFF385CD(undefined1 *param_1)
{
 int iVar1;
 sub_FFF3755C(sub_FFF385C4);
 iVar1 = sub_FFF4B706('\0');
 if (iVar1 == 0) {
  *param_1 = 1;
 }
 else {
  *param_1 = 2;
 }
 return 1;
}

/* @@ 0xFFF385EF sub_FFF385EF | 30B | ghidra | callers(0):  */
undefined4 sub_FFF385EF(undefined1 *param_1)
{
 int iVar1;
 undefined4 uVar2;
 *param_1 = 0;
 iVar1 = sub_FFF4B324();
 uVar2 = 0;
 if (iVar1 == 0) {
  sub_FFF4B6D7();
  *param_1 = 3;
  uVar2 = 2;
 }
 return uVar2;
}

/* @@ 0xFFF3860D sub_FFF3860D | 19B | ghidra | callers(0):  */
void sub_FFF3860D(void)
{
 sub_FFF373DE();
 sub_FFF10F6D(4,sub_FFF385EF,0,0);
 return;
}

/* @@ 0xFFF38620 sub_FFF38620 | 46B | ghidra | callers(0):  */
undefined4 sub_FFF38620(undefined1 *param_1)
{
 *param_1 = 2;
 if (DAT_0000e6d5 == '\0') {
  sub_FFF3755C(sub_FFF3743A);
 }
 else {
  sub_FFF3755C(sub_FFF3860D);
  *param_1 = 1;
 }
 return 1;
}

/* @@ 0xFFF3864E sub_FFF3864E | 30B | ghidra | callers(0):  */
undefined4 sub_FFF3864E(undefined1 *param_1)
{
 int iVar1;
 undefined4 uVar2;
 *param_1 = 0;
 iVar1 = sub_FFF4B324();
 uVar2 = 0;
 if (iVar1 == 0) {
  sub_FFF4B6F6();
  *param_1 = 3;
  uVar2 = 2;
 }
 return uVar2;
}

/* @@ 0xFFF3866C sub_FFF3866C | 19B | ghidra | callers(0):  */
void sub_FFF3866C(void)
{
 sub_FFF373DE();
 sub_FFF10F6D(7,sub_FFF3864E,0,0);
 return;
}

/* @@ 0xFFF3867F sub_FFF3867F | 21B | ghidra | callers(0):  */
undefined4 sub_FFF3867F(undefined1 *param_1)
{
 sub_FFF3755C(sub_FFF3866C);
 *param_1 = 1;
 return 1;
}

/* @@ 0xFFF38694 sub_FFF38694 | 10B | ghidra | callers(0):  */
void sub_FFF38694(void)
{
 sub_FFF3C0ED(0x78);
 sub_FFF373DE();
 return;
}

/* @@ 0xFFF3869E sub_FFF3869E | 21B | ghidra | callers(0):  */
undefined4 sub_FFF3869E(undefined1 *param_1)
{
 sub_FFF3755C(sub_FFF38694);
 *param_1 = 1;
 return 1;
}

/* @@ 0xFFF386B3 sub_FFF386B3 | 21B | ghidra | callers(0):  */
void sub_FFF386B3(void)
{
 int iVar1;
 iVar1 = sub_FFF550BC('\x01');
 if (iVar1 == 0) {
  sub_FFF373DE();
  sub_FFF3C0ED(0x7d);
  return;
 }
 return;
}

/* @@ 0xFFF386C8 sub_FFF386C8 | 34B | ghidra | callers(0):  */
undefined4 sub_FFF386C8(undefined1 *param_1)
{
 int iVar1;
 iVar1 = sub_FFF550BC('\0');
 if (iVar1 == 0) {
  *param_1 = 1;
 }
 else {
  *param_1 = 2;
 }
 sub_FFF3755C(sub_FFF386B3);
 return 1;
}

/* @@ 0xFFF386EA sub_FFF386EA | 7B | ghidra | callers(0):  */
void sub_FFF386EA(void)
{
 sub_FFF5521C();
 sub_FFF373DE();
 return;
}

/* @@ 0xFFF386F1 sub_FFF386F1 | 21B | ghidra | callers(0):  */
undefined4 sub_FFF386F1(undefined1 *param_1)
{
 sub_FFF3755C(sub_FFF386EA);
 *param_1 = 1;
 return 1;
}

/* @@ 0xFFF38706 sub_FFF38706 | 10B | ghidra | callers(0):  */
void sub_FFF38706(void)
{
 sub_FFF3C0ED(0xb6);
 sub_FFF373DE();
 return;
}

/* @@ 0xFFF38710 sub_FFF38710 | 21B | ghidra | callers(0):  */
undefined4 sub_FFF38710(undefined1 *param_1)
{
 sub_FFF3755C(sub_FFF38706);
 *param_1 = 1;
 return 1;
}

/* @@ 0xFFF38725 sub_FFF38725 | 26B | ghidra | callers(0):  */
void sub_FFF38725(void)
{
 if (DAT_0000c0d9 == 0x7c) {
  sub_FFF3BF6F();
 }
 sub_FFF3C0ED(0x7e);
 sub_FFF373DE();
 return;
}

/* @@ 0xFFF3873F sub_FFF3873F | 21B | ghidra | callers(0):  */
undefined4 sub_FFF3873F(undefined1 *param_1)
{
 sub_FFF3755C(sub_FFF38725);
 *param_1 = 1;
 return 1;
}

