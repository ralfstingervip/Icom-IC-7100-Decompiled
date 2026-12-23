/* @@ 0xFFF3F175 sub_FFF3F175 | 179B | ghidra | callers(1): sub_FFF1F737 */
void sub_FFF3F175(undefined1 param_1,char param_2)
{
 bool bVar1;
 undefined1 *puVar2;
 undefined1 *puVar3;
 int iVar4;
 char cVar5;
 bool bVar6;
 bool bVar7;
 undefined4 local_18;
 local_18._0_2_ = (ushort)(DAT_0000bbb5 >> 0x10);
 bVar7 = false;
 bVar6 = (DAT_0000bbb5 & 0x400000) == 0;
 bVar1 = false;
 if ((DAT_0000bbb5 & 0x800000) == 0) {
  if (bVar6) goto LAB_fff3f1d8;
 }
 else {
  iVar4 = sub_FFF3F4D5(DAT_0000bb6d);
  if (iVar4 == 1) {
   cVar5 = DAT_0000bb21 + 'j';
  }
  else if (iVar4 == 2) {
   cVar5 = DAT_0000bb22 + 'l';
  }
  else {
   cVar5 = -1;
  }
  bVar7 = param_2 == cVar5;
  if (!bVar6) {
   bVar1 = true;
  }
LAB_fff3f1d8:
  if (!bVar7) goto LAB_fff3f202;
 }
 puVar3 = &DAT_0000d54d;
 puVar2 = &DAT_0000bb6c;
 for (iVar4 = 0x49; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar2 = *puVar3;
  puVar2 = puVar2 + 1;
  puVar3 = puVar3 + 1;
 }
 local_18._0_2_ = local_18._0_2_ & 0x39ff | 0x6200;
LAB_fff3f202:
 if (bVar1) {
  puVar3 = &DAT_0000d54d;
  puVar2 = &DAT_0000bb23;
  for (iVar4 = 0x49; iVar4 != 0; iVar4 = iVar4 + -1) {
   *puVar2 = *puVar3;
   puVar2 = puVar2 + 1;
   puVar3 = puVar3 + 1;
  }
 }
 local_18._2_2_ = CONCAT11(param_2,param_1);
 DAT_0000bbb5 = local_18;
 return;
}

/* @@ 0xFFF3F228 sub_FFF3F228 | 43B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF3F228(void)
{
 DAT_0000d5e7 = 0;
 DAT_0000d5e8 = 0;
 DAT_0000d5e9 = 0;
 DAT_0000084c = 0;
 DAT_00000848 = 0;
 return;
}

/* @@ 0xFFF3F253 sub_FFF3F253 | 55B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF3F253(void)
{
 DAT_0000d5e5 = sub_FFF3F4A2(14100000);
 DAT_0000d5e6 = DAT_0000d5e5;
 DAT_0000d5e7 = DAT_0000d5e5;
 DAT_0000d5e8 = DAT_0000d5e5;
 DAT_0000d5e9 = DAT_0000d5e5;
 sub_FFF36631();
 return;
}

/* @@ 0xFFF3F28A sub_FFF3F28A | 361B | ghidra | callers(6): sub_FFF04829, sub_FFF1B9B1, sub_FFF21A70, sub_FFF3E674, sub_FFF3EF3B */
void sub_FFF3F28A(char param_1)
{
 uint uVar1;
 byte bVar3;
 int iVar2;
 byte bVar4;
 bool bVar5;
 bool bVar6;
 if ((param_1 != '\0') && ((DAT_0000d3be & 0x80) == 0)) {
  DAT_0000d5e5 = sub_FFF3F4A2(DAT_0000d3bf);
  DAT_0000d5e6 = sub_FFF3F4A2(DAT_0000d3e3);
 }
 bVar5 = (DAT_0000d3be & 0x80) != 0;
 DAT_0000d5af = '\0';
 if (((!bVar5) && ((DAT_0000d3be & 0x40) == 0)) && ((DAT_0000d3c4 & 7) >> 1 != 0)) {
  DAT_00000848 = sub_FFF3F41C();
  uVar1 = sub_FFF0E540(DAT_00000848);
  bVar5 = (DAT_0000d3be & 0x80) != 0;
  if ((uVar1 & 0x80) != 0) {
   DAT_0000d5af = '\x01';
  }
 }
 bVar4 = DAT_0000d5e5;
 if (!bVar5) {
  if ((DAT_0000d3be & 0x40) == 0) {
   bVar3 = DAT_0000d5e5;
   if (((DAT_0000d3c4 & 7) >> 1 != 0) && (DAT_0000d5af == '\0')) {
    bVar3 = sub_FFF3F4A2(DAT_00000848);
   }
  }
  else {
   bVar3 = DAT_0000d5e6;
  }
  bVar5 = (DAT_0000d5a8 & 0x80) != 0;
  bVar6 = (DAT_0000d5a8 & 0x40) != 0;
  DAT_0000d5e9 = bVar4;
  if ((bool)(bVar6 & ~bVar5)) {
   DAT_0000d5e9 = bVar3;
  }
  if (bVar5 || bVar6) {
   bVar4 = bVar3;
  }
  DAT_0000d5e7 = bVar4;
  DAT_0000d5e8 = bVar3;
  bVar5 = sub_FFF3E4C5();
  if (bVar5) {
   DAT_0000d5e7 = DAT_0000d5e8;
   DAT_0000d5e9 = DAT_0000d5e8;
  }
 }
 if (((DAT_0000d3be & 0x80) == 0) && (iVar2 = sub_FFF3F6F6(), iVar2 != DAT_0000084c)) {
  DAT_0000084c = iVar2;
  sub_FFF3D9D0();
  sub_FFF06EED();
 }
 sub_FFF36683();
 sub_FFF04D5B();
 sub_FFF41E6D();
 if (DAT_0000d5b7 == '\0') {
  iVar2 = sub_FFF3F726(DAT_0000d5e7);
  sub_FFF434CD((&DAT_0000c2e1)[iVar2]);
 }
 return;
}

/* @@ 0xFFF3F3F3 sub_FFF3F3F3 | 22B | ghidra | callers(5): sub_FFF0AD6C, sub_FFF0B2CD, sub_FFF329EA, sub_FFF3F41C, sub_FFF3F446 */
undefined4 sub_FFF3F3F3(void)
{
 return (&DAT_0000d3c9)[(uint)DAT_0000d5ad * 9];
}

/* @@ 0xFFF3F409 sub_FFF3F409 | 19B | ghidra | callers(5): sub_FFF0752D, sub_FFF08046, sub_FFF08DD6, sub_FFF2DE06, sub_FFF51680 */
undefined4 sub_FFF3F409(char param_1)
{
 if (param_1 == '\0') {
  return 0x98961c;
 }
 return 0x5f5e09c;
}

/* @@ 0xFFF3F41C sub_FFF3F41C | 42B | ghidra | callers(1): sub_FFF3F28A */
int sub_FFF3F41C(void)
{
 int iVar1;
 int iVar2;
 iVar1 = DAT_0000d3bf;
 iVar2 = sub_FFF3F3F3();
 if ((DAT_0000d3c4 & 7) >> 1 != 2) {
  iVar2 = -iVar2;
 }
 return iVar1 + iVar2;
}

/* @@ 0xFFF3F446 sub_FFF3F446 | 92B | ghidra | callers(2): sub_FFF07847, sub_FFF22762 */
uint sub_FFF3F446(uint param_1)
{
 int iVar1;
 uint uVar2;
 if (((((DAT_0000d5a8 & 0x80) != 0) || ((DAT_0000d5a8 & 0x40) != 0)) &&
   ((DAT_0000d3be & 0x80) == 0)) &&
  (((DAT_0000d3be & 0x40) == 0 && ((DAT_0000d3c4 & 7) >> 1 != 0)))) {
  iVar1 = sub_FFF3F3F3();
  if ((DAT_0000d3c4 & 7) >> 1 == 2) {
   iVar1 = -iVar1;
  }
  param_1 = param_1 + iVar1;
  uVar2 = sub_FFF0E540(param_1);
  if ((uVar2 & 0x80) != 0) {
   param_1 = 0;
  }
 }
 return param_1;
}

/* @@ 0xFFF3F4A2 sub_FFF3F4A2 | 51B | ghidra | callers(9): sub_FFF054C2, sub_FFF0894A, sub_FFF2A711, sub_FFF3E55A, sub_FFF3E6A9 */
char sub_FFF3F4A2(uint param_1)
{
 char cVar1;
 uint *puVar2;
 if (param_1 < 400000000) {
  puVar2 = &DAT_fff873e0;
  cVar1 = '\0';
  if (20899999 < param_1) {
   puVar2 = &DAT_fff874c0;
   cVar1 = '\x0e';
  }
  for (; *puVar2 <= param_1; puVar2 = puVar2 + 4) {
   cVar1 = cVar1 + '\x01';
  }
 }
 else {
  cVar1 = '\x1c';
 }
 return cVar1;
}

/* @@ 0xFFF3F4D5 sub_FFF3F4D5 | 22B | ghidra | callers(21): sub_FFF0BBF7, sub_FFF0E62F, sub_FFF21C64, sub_FFF223EC, sub_FFF22E6C */
undefined4 sub_FFF3F4D5(uint param_1)
{
 char cVar1;
 cVar1 = sub_FFF3F4A2(param_1);
 if (cVar1 < '\x17') {
  return 0;
 }
 if (cVar1 < '\x1c') {
  return 1;
 }
 return 2;
}

/* @@ 0xFFF3F4EB sub_FFF3F4EB | 70B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF3F4EB(void)
{
 undefined1 *puVar1;
 undefined1 *puVar2;
 int iVar3;
 int iVar4;
 int iVar5;
 iVar5 = 3;
 iVar4 = 0;
 do {
  puVar1 = &DAT_0000d5ea + iVar4;
  puVar2 = &DAT_fff9cbba;
  for (iVar3 = 7; iVar3 != 0; iVar3 = iVar3 + -1) {
   *puVar1 = *puVar2;
   puVar1 = puVar1 + 1;
   puVar2 = puVar2 + 1;
  }
  iVar4 = iVar4 + 7;
  iVar5 = iVar5 + -1;
 } while (iVar5 != 0);
 sub_FFF04BC4();
 return;
}

/* @@ 0xFFF3F511 sub_FFF3F511 | 99B | ghidra | callers(7): sub_FFF04829, sub_FFF1B9B1, sub_FFF21A70, sub_FFF3E674, sub_FFF3EF3B */
void sub_FFF3F511(void)
{
 sub_FFF3F546();
 sub_FFF1A6AC();
 sub_FFF04C1A();
 if (DAT_0000d5ba == '\0') {
  sub_FFF4DD8B();
 }
 if (((DAT_0000d5a8 & 4) == 0) && ((DAT_0000d616 & 0x40) == 0)) {
  sub_FFF43463();
 }
 sub_FFF3CECF();
 return;
}

/* @@ 0xFFF3F546 sub_FFF3F546 | 272B | ghidra | callers(1): sub_FFF3F511 */
void sub_FFF3F546(void)
{
 byte bVar1;
 byte bVar2;
 bool bVar4;
 undefined1 *puVar3;
 char cVar5;
 undefined4 *puVar6;
 undefined1 *puVar7;
 int iVar8;
 char *pcVar9;
 int iVar10;
 bVar2 = DAT_0000d3be;
 iVar8 = 0;
 if ((DAT_0000d3be & 0x40) != 0) {
  iVar8 = 3;
 }
 if ((DAT_0000d5a8 & 0x80) == 0) {
  if ((DAT_0000d5a8 & 0x40) != 0) {
   iVar8 = iVar8 + 1;
  }
 }
 else {
  iVar8 = iVar8 + 2;
 }
 bVar1 = DAT_0000d3be & 0x80;
 pcVar9 = &DAT_fff9cbc1 + iVar8 * 3;
 iVar10 = 3;
 iVar8 = 0;
 do {
  puVar6 = &DAT_0000d3bf;
  if (*pcVar9 == '\x01') {
   puVar6 = &DAT_0000d3e3;
  }
  (&DAT_0000d5ea)[iVar8] = bVar2;
  if (bVar1 == 0) {
   *(undefined2 *)(iVar8 + 0xd5ec) = *(undefined2 *)((int)puVar6 + 5);
   (&DAT_0000d5eb)[iVar8] = *(undefined1 *)(puVar6 + 1);
   *(undefined1 *)(iVar8 + 0xd5ee) = *(undefined1 *)((int)puVar6 + 7);
   *(undefined1 *)(iVar8 + 0xd5ef) = *(undefined1 *)(puVar6 + 2);
   *(undefined1 *)(iVar8 + 0xd5f0) = *(undefined1 *)((int)puVar6 + 9);
  }
  iVar8 = iVar8 + 7;
  pcVar9 = pcVar9 + 1;
  iVar10 = iVar10 + -1;
 } while (iVar10 != 0);
 if (((DAT_0000da92 & 0x80) != 0) || ((DAT_00008912 & 0x80) != 0)) {
  if ((DAT_0000d5f8 & 0x80) == 0) {
   DAT_0000d5f9 = DAT_0000d5f9 & 0xf0 | 2;
  }
  if ((DAT_0000d5ea & 0x80) == 0) {
   DAT_0000d5eb = DAT_0000d5eb & 0xf0 | 2;
  }
 }
 bVar4 = sub_FFF3E4C5();
 if ((bVar4) && ((DAT_0000d5f8 & 0x80) == 0)) {
  puVar7 = &DAT_0000d5f8;
  puVar3 = &DAT_0000d5f1;
  for (iVar8 = 7; iVar8 != 0; iVar8 = iVar8 + -1) {
   *puVar3 = *puVar7;
   puVar3 = puVar3 + 1;
   puVar7 = puVar7 + 1;
  }
  puVar7 = &DAT_0000d5f1;
  puVar3 = &DAT_0000d5ea;
  for (iVar8 = 7; iVar8 != 0; iVar8 = iVar8 + -1) {
   *puVar3 = *puVar7;
   puVar3 = puVar3 + 1;
   puVar7 = puVar7 + 1;
  }
  DAT_0000d5f9 = DAT_0000d5f9 & 0xf0 | 4;
  if ((DAT_0000d5a8 & 0x80) != 0) {
   DAT_0000d5eb = DAT_0000d5eb & 0xf0 | 4;
  }
 }
 if (((DAT_0000a8a3 & 0x80) == 0) ||
  (((DAT_0000d5f8 & 0x80) == 0 && (cVar5 = sub_FFF0E479(DAT_0000d5f9 & 0xf), cVar5 == '\x01'))))
 {
  return;
 }
 sub_FFF17D5D();
 return;
}

/* @@ 0xFFF3F656 sub_FFF3F656 | 48B | ghidra | callers(1): sub_FFF26A6F */
undefined1 sub_FFF3F656(uint param_1)
{
 int iVar1;
 iVar1 = 0;
 if ((DAT_0000d3be & 0x40) != 0) {
  iVar1 = 3;
 }
 if ((DAT_0000d5a8 & 0x80) == 0) {
  if ((DAT_0000d5a8 & 0x40) != 0) {
   iVar1 = iVar1 + 1;
  }
 }
 else {
  iVar1 = iVar1 + 2;
 }
 return (&DAT_fff9cbc1)[iVar1 * 3 + (param_1 & 0xff)];
}

/* @@ 0xFFF3F686 sub_FFF3F686 | 14B | ghidra | callers(0):  */
bool sub_FFF3F686(void)
{
 return (DAT_0000d3be & 0x80) != 0;
}

/* @@ 0xFFF3F694 sub_FFF3F694 | 14B | ghidra | callers(6): sub_FFF0E62F, sub_FFF1EF3F, sub_FFF25AA8, sub_FFF4184B, sub_FFF425CF */
bool sub_FFF3F694(void)
{
 return (DAT_0000d3be & 0x80) != 0;
}

/* @@ 0xFFF3F6A2 sub_FFF3F6A2 | 14B | ghidra | callers(6): sub_FFF08408, sub_FFF086A4, sub_FFF0A730, sub_FFF1EFDD, sub_FFF36673 */
bool sub_FFF3F6A2(void)
{
 return (DAT_0000d3be & 0x80) != 0;
}

/* @@ 0xFFF3F6B0 sub_FFF3F6B0 | 70B | ghidra | callers(17): sub_FFF04EFA, sub_FFF05171, sub_FFF0B6D1, sub_FFF0E62F, sub_FFF13F93 */
undefined4 sub_FFF3F6B0(void)
{
 bool bVar2;
 undefined4 uVar1;
 bVar2 = sub_FFF3E4C5();
 if (bVar2) {
  uVar1 = sub_FFF3E4D4();
 }
 else if ((DAT_0000d3be & 0x40) == 0) {
  uVar1 = DAT_0000d3bf;
  if (((DAT_0000d3c4 & 7) >> 1 != 0) && (DAT_0000d5af == '\0')) {
   uVar1 = DAT_00000848;
  }
 }
 else {
  uVar1 = DAT_0000d3e3;
 }
 return uVar1;
}

/* @@ 0xFFF3F6F6 sub_FFF3F6F6 | 48B | ghidra | callers(1): sub_FFF3F28A */
undefined4 sub_FFF3F6F6(void)
{
 bool bVar2;
 undefined4 uVar1;
 bVar2 = sub_FFF3E4C5();
 if (bVar2) {
  uVar1 = sub_FFF3E4D4();
 }
 else {
  if ((DAT_0000d5a8 & 0x80) == 0 && (DAT_0000d5a8 & 0x40) == 0) {
   return DAT_0000d3bf;
  }
  uVar1 = sub_FFF3F6B0();
 }
 return uVar1;
}

/* @@ 0xFFF3F726 sub_FFF3F726 | 44B | ghidra | callers(3): sub_FFF190F0, sub_FFF3F28A, sub_FFF434CD */
undefined4 sub_FFF3F726(byte param_1)
{
 int iVar1;
 if (0x16 < param_1) {
  if (param_1 < 0x1c) {
   return 3;
  }
  return 4;
 }
 if (param_1 < 0x12) {
  return 0;
 }
 if ((param_1 < 0x16) || (iVar1 = sub_FFF29BAE(), iVar1 == 0)) {
  return 1;
 }
 return 2;
}

/* @@ 0xFFF3F752 sub_FFF3F752 | 44B | ghidra | callers(4): sub_FFF0EC95, sub_FFF13F93, sub_FFF1769D, sub_FFF41D0F */
undefined4 sub_FFF3F752(byte param_1)
{
 int iVar1;
 if (0x16 < param_1) {
  if (param_1 < 0x1c) {
   return 3;
  }
  return 4;
 }
 if (param_1 < 0x12) {
  return 0;
 }
 if ((param_1 < 0x16) || (iVar1 = sub_FFF29BAE(), iVar1 == 0)) {
  return 1;
 }
 return 2;
}

/* @@ 0xFFF3F77E sub_FFF3F77E | 9B | ghidra | callers(1): sub_FFF3D28B */
undefined4 sub_FFF3F77E(void)
{
 return DAT_0000084c;
}

/* @@ 0xFFF3F787 sub_FFF3F787 | 9B | ghidra | callers(2): sub_FFF1C530, sub_FFF1C550 */
void sub_FFF3F787(undefined1 param_1)
{
 DAT_0000d9fa = param_1;
 return;
}

/* @@ 0xFFF3F790 sub_FFF3F790 | 297B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF3F790(void)
{
 ushort uVar1;
 undefined1 uVar2;
 char cVar5;
 undefined1 *puVar3;
 uint uVar4;
 undefined1 *puVar6;
 int iVar7;
 if (DAT_0000d9fa != '\0') {
  cVar5 = sub_FFF435AA();
  if (cVar5 != '\0') {
   sub_FFF435B5();
  }
  DAT_0000bf36 = 0;
  sub_FFF368A8();
  sub_FFF3A18B();
  if (DAT_0000bf33 == '\0') {
   sub_FFF3C0ED(0);
  }
  else {
   _DAT_0000c0f5 = 0;
   sub_FFF3EFFB('\0');
  }
  puVar6 = &DAT_fff9cbd3;
  puVar3 = &DAT_0000d3be;
  for (iVar7 = 0x49; iVar7 != 0; iVar7 = iVar7 + -1) {
   *puVar3 = *puVar6;
   puVar3 = puVar3 + 1;
   puVar6 = puVar6 + 1;
  }
  uVar4 = sub_FFF3F4D5(DAT_0000d3bf);
  DAT_0000d3c9 = sub_FFF29C03(uVar4);
  uVar4 = sub_FFF3F4D5(DAT_0000d3e3);
  DAT_0000d3ed = sub_FFF29C03(uVar4);
  sub_FFF2997A(&DAT_0000bda3);
  sub_FFF2997A((undefined1 *)&DAT_0000bdaf);
  uVar2 = DAT_0000d40a;
  uVar1 = (ushort)DAT_0000d409;
  _DAT_0000d407 = CONCAT22(0x200,uVar1 << 8);
  _DAT_0000d407 = CONCAT31(_DAT_0000d407,uVar2);
  puVar6 = &DAT_fff9cbd3;
  puVar3 = &DAT_0000d40b;
  for (iVar7 = 0x49; iVar7 != 0; iVar7 = iVar7 + -1) {
   *puVar3 = *puVar6;
   puVar3 = puVar3 + 1;
   puVar6 = puVar6 + 1;
  }
  uVar4 = sub_FFF3F4D5(DAT_0000d40c);
  DAT_0000d416 = sub_FFF29C03(uVar4);
  uVar4 = sub_FFF3F4D5(DAT_0000d430);
  DAT_0000d43a = sub_FFF29C03(uVar4);
  sub_FFF2997A(&DAT_0000bdbb);
  sub_FFF2997A(&DAT_0000bdc7);
  DAT_0000d5ad = 0;
  sub_FFF3E934();
  sub_FFF3EA12();
  sub_FFF3ED2C();
  sub_FFF3EF3B('\x01');
  DAT_0000c112 = 0;
  DAT_0000c113 = 0;
  DAT_0000c2b1 = 0;
  DAT_0000c2c0 = 0;
  DAT_0000d9fa = '\0';
 }
 return;
}

/* @@ 0xFFF3F8B9 sub_FFF3F8B9 | 35B | ghidra | callers(1): sub_FFF0D498 */
undefined1 sub_FFF3F8B9(int param_1,undefined1 param_2,undefined1 *param_3)
{
 uint uVar1;
 uint *puVar2;
 int iVar3;
 iVar3 = 2;
 puVar2 = (uint *)(param_1 + 1);
 do {
  uVar1 = sub_FFF0E540(*puVar2);
  if ((uVar1 & 0x80) != 0) {
   *param_3 = 1;
  }
  puVar2 = puVar2 + 9;
  iVar3 = iVar3 + -1;
 } while (iVar3 != 0);
 return param_2;
}

/* @@ 0xFFF3F8DC sub_FFF3F8DC | 270B | ghidra | callers(0):  */
undefined1 sub_FFF3F8DC(undefined1 param_1)
{
 undefined1 uVar1;
 bool bVar2;
 char cVar3;
 byte local_14 [4];
 char local_10 [4];
 local_10[0] = '\0';
 sub_FFF175AE(0x1fbe0,local_14,1);
 sub_FFF175AE((uint)(&DAT_0001de80 + (uint)local_14[0] * 0xa0),&DAT_000089c3,0x49);
 uVar1 = sub_FFF3F8B9(0x89c3,param_1,local_10);
 if (local_10[0] == '\0') {
  sub_FFF175AE((uint)(&DAT_0001decd + (uint)local_14[0] * 0xa0),&DAT_000089c3,0x49);
  uVar1 = sub_FFF3F8B9(0x89c3,uVar1,local_10);
  if (local_10[0] == '\0') {
   bVar2 = sub_FFF0D3E6((uint)local_14[0]);
   if (bVar2) {
    sub_FFF175AE(0x1c541,&DAT_000089c3,0x49);
    uVar1 = sub_FFF3F8B9(0x89c3,uVar1,local_10);
    if (local_10[0] != '\0') goto LAB_fff3f9da;
   }
   cVar3 = sub_FFF0D444();
   if (cVar3 != '\0') {
    sub_FFF175AE(0x1c58a,&DAT_000089c3,0x49);
    uVar1 = sub_FFF3F8B9(0x89c3,uVar1,local_10);
    if (local_10[0] != '\0') goto LAB_fff3f9da;
   }
   cVar3 = sub_FFF0D47F();
   if (cVar3 != '\0') {
    sub_FFF175AE(0x1c5d7,&DAT_000089c3,0x49);
    uVar1 = sub_FFF3F8B9(0x89c3,uVar1,local_10);
   }
  }
 }
LAB_fff3f9da:
 if (local_10[0] != '\0') {
  sub_FFF0E46C(1);
 }
 return uVar1;
}

/* @@ 0xFFF3F9EA sub_FFF3F9EA | 279B | ghidra | callers(1): sub_FFF0D49E */
undefined1
sub_FFF3F9EA(byte param_1,byte param_2,undefined1 param_3,uint param_4,undefined1 *param_5)
{
 uint uVar1;
 bool bVar2;
 undefined *puVar3;
 char cVar4;
 int iVar5;
 uint *puVar6;
 int iVar7;
 uint uVar8;
 byte bStack_98;
 uint local_97;
 byte local_93;
 byte local_3c;
 undefined1 *local_38;
 undefined1 *local_34;
 undefined *local_30;
 uint local_2c;
 uint local_28;
 byte *local_24;
 byte local_20;
 uVar1 = (uint)param_2;
 local_34 = &DAT_000089d1;
 local_38 = &DAT_000089c3;
 local_30 = &DAT_000089df;
 local_3c = param_1;
 puVar3 = sub_FFF2B285((uint)param_1,uVar1);
 sub_FFF175AE((uint)puVar3,&bStack_98,0x59);
 local_2c = param_4 & 0xff;
 local_28 = uVar1 - 1;
 local_20 = (byte)(uVar1 - 1);
 local_24 = &bStack_98;
 puVar6 = &local_97;
 iVar7 = 2;
 do {
  bVar2 = false;
  if ((uVar1 == 0x6a) || (uVar1 == 0x6b)) {
   cVar4 = sub_FFF3F4A2(*puVar6);
   if (('\x16' < cVar4) && (cVar4 < '\x1c')) goto LAB_fff3fa68;
LAB_fff3fa73:
   bVar2 = true;
   sub_FFF0E46C(1);
LAB_fff3fa7b:
   if (bVar2) goto LAB_fff3fa7f;
  }
  else {
   if (((uVar1 == 0x6c) || (uVar1 == 0x6d)) &&
    ((cVar4 = sub_FFF3F4A2(*puVar6), cVar4 < '\x1c' || ('\x1c' < cVar4)))) goto LAB_fff3fa73;
LAB_fff3fa68:
   uVar8 = sub_FFF0E540(*puVar6);
   if ((uVar8 & 0x80) == 0) goto LAB_fff3fa7b;
LAB_fff3fa7f:
   if (local_2c == 0) {
    if (uVar1 < 100) {
     sub_FFF2AEF1((uint)local_3c,param_2);
     sub_FFF299C5(&bStack_98);
     iVar5 = 1;
    }
    else {
     if (uVar1 < 0x6a) {
      uVar8 = 0xfff3faab;
      sub_FFF299ED(local_24,uVar1 - 100 & 0xff);
     }
     else {
      uVar8 = 0xfff3fab4;
      sub_FFF29A8D((char *)local_24,uVar1 - 0x6a & 0xff);
     }
     sub_FFF2AE7B((uint)local_3c,param_2,local_24,0,uVar8 & 0xffffff);
     iVar5 = 0;
    }
    param_3 = 1;
    sub_FFF1AAA0((int)local_38,local_28,iVar5);
    sub_FFF1AAA0((int)local_34,local_28,0);
    sub_FFF1B2FB((int)local_30,(uint)local_20,local_93 & 0xf);
    *param_5 = 1;
   }
   else {
    param_3 = 0;
   }
  }
  puVar6 = puVar6 + 9;
  iVar7 = iVar7 + -1;
  if (iVar7 == 0) {
   return param_3;
  }
 } while( true );
}

/* @@ 0xFFF3FB01 sub_FFF3FB01 | 205B | ghidra | callers(0):  */
undefined1 sub_FFF3FB01(undefined1 param_1,byte param_2)
{
 bool bVar1;
 int iVar2;
 int iVar3;
 undefined *puVar4;
 undefined *puVar5;
 undefined *puVar6;
 char local_40 [4];
 byte local_3c;
 byte *local_38;
 byte *local_34;
 int local_30;
 undefined *local_2c;
 undefined *local_28;
 undefined *local_24;
 local_38 = &DAT_000089d1;
 iVar3 = 0;
 local_34 = &DAT_000089df;
 puVar6 = &DAT_0001c42c;
 puVar5 = &DAT_0001c3e6;
 puVar4 = &DAT_0001c3a0;
 local_30 = 5;
 local_3c = param_2;
 do {
  local_40[0] = '\0';
  local_2c = puVar4;
  sub_FFF175AE((uint)puVar4,&DAT_000089c3,0xe);
  local_28 = puVar5;
  sub_FFF175AE((uint)puVar5,local_38,0xe);
  local_24 = puVar6;
  sub_FFF175AE((uint)puVar6,local_34,0x37);
  iVar2 = 1;
  do {
   if (((iVar3 == 0) || (iVar2 < 100)) && (bVar1 = sub_FFF1AA89(0x89c3,iVar2 - 1), !bVar1)) {
    param_1 = sub_FFF3F9EA((byte)iVar3,(byte)iVar2,param_1,(uint)local_3c,local_40);
   }
   iVar2 = iVar2 + 1;
  } while (iVar2 < 0x6e);
  if (local_40[0] != '\0') {
   sub_FFF1754D((uint)local_2c,&DAT_000089c3,0xe);
   sub_FFF1754D((uint)local_28,local_38,0xe);
   sub_FFF1754D((uint)local_24,local_34,0x37);
  }
  iVar3 = iVar3 + 1;
  puVar4 = puVar4 + 0xe;
  puVar5 = puVar5 + 0xe;
  puVar6 = puVar6 + 0x37;
  local_30 = local_30 + -1;
 } while (local_30 != 0);
 return param_1;
}

/* @@ 0xFFF3FBCE sub_FFF3FBCE | 31B | ghidra | callers(1): sub_FFF0D4A6 */
undefined1 sub_FFF3FBCE(uint *param_1,undefined1 param_2,undefined1 *param_3)
{
 uint uVar1;
 uVar1 = sub_FFF0E540(*param_1);
 if ((uVar1 & 0x80) != 0) {
  *param_3 = 1;
  sub_FFF35ACD(param_1);
 }
 return param_2;
}

/* @@ 0xFFF3FBED sub_FFF3FBED | 87B | ghidra | callers(0):  */
undefined1 sub_FFF3FBED(undefined1 param_1)
{
 int iVar1;
 undefined *puVar2;
 int iVar3;
 char local_1c [4];
 undefined *local_18;
 iVar1 = 0;
 local_18 = &DAT_0001c635;
 iVar3 = 0xb;
 do {
  puVar2 = local_18 + iVar1;
  sub_FFF175AE((uint)puVar2,&DAT_000089c3,0x24);
  local_1c[0] = '\0';
  param_1 = sub_FFF3FBCE((uint *)&DAT_000089c3,param_1,local_1c);
  if (local_1c[0] != '\0') {
   sub_FFF1754D((uint)puVar2,&DAT_000089c3,0x24);
   param_1 = 1;
  }
  iVar1 = iVar1 + 0x24;
  iVar3 = iVar3 + -1;
 } while (iVar3 != 0);
 return param_1;
}

/* @@ 0xFFF3FC44 sub_FFF3FC44 | 126B | ghidra | callers(0):  */
char sub_FFF3FC44(char param_1,char param_2)
{
 bool bVar1;
 uint uVar2;
 uint uVar3;
 int iVar4;
 int iVar5;
 uint uVar6;
 int iVar7;
 uint local_40 [9];
 uVar6 = 0;
 iVar7 = 0xd;
 do {
  iVar5 = 0;
  do {
   uVar2 = sub_FFF06BB6(uVar6,(byte)iVar5);
   sub_FFF175AE(uVar2,(undefined1 *)local_40,0x24);
   bVar1 = false;
   uVar3 = sub_FFF06B44(local_40[0]);
   if (uVar6 == uVar3) {
    uVar3 = sub_FFF0E540(local_40[0]);
    if ((uVar3 & 0x80) != 0) {
LAB_fff3fc85:
     bVar1 = true;
    }
    if ((param_1 != '\0') && (bVar1)) {
     sub_FFF06A88((undefined1 *)local_40,uVar6,(byte)iVar5);
     sub_FFF1754D(uVar2,(byte *)local_40,0x24);
     iVar4 = sub_FFF06B8E((char)uVar6);
     if (iVar4 == 0) {
      param_1 = '\x01';
     }
    }
   }
   else {
    if (param_2 == '\0') goto LAB_fff3fc85;
    param_1 = '\0';
   }
   iVar5 = iVar5 + 1;
  } while (iVar5 < 3);
  uVar6 = uVar6 + 1;
  iVar7 = iVar7 + -1;
  if (iVar7 == 0) {
   return param_1;
  }
 } while( true );
}

/* @@ 0xFFF3FCC2 sub_FFF3FCC2 | 79B | ghidra | callers(0):  */
undefined1 sub_FFF3FCC2(undefined1 param_1,char param_2)
{
 char cVar1;
 sub_FFF175AE(0x1cbf1,(undefined1 *)&DAT_0000c1c0,0xf0);
 cVar1 = sub_FFF29570();
 if ((cVar1 != '\0') && (param_1 = 0, param_2 == '\0')) {
  sub_FFF29536('\0');
  sub_FFF1754D(0x1cbf1,(byte *)&DAT_0000c1c0,0xf0);
  param_1 = 1;
 }
 return param_1;
}

/* @@ 0xFFF3FD11 sub_FFF3FD11 | 47B | ghidra | callers(0):  */
undefined1 sub_FFF3FD11(undefined1 param_1)
{
 uint uVar1;
 uint local_8;
 sub_FFF175AE(0x1db0c,(undefined1 *)&local_8,4);
 if ((local_8 != 0) && (uVar1 = sub_FFF0E540(local_8), (uVar1 & 0x80) != 0)) {
  sub_FFF0E46C(1);
 }
 return param_1;
}

/* @@ 0xFFF3FD40 sub_FFF3FD40 | 20B | ghidra | callers(0):  */
undefined1 sub_FFF3FD40(undefined1 param_1,char param_2)
{
 int iVar1;
 iVar1 = sub_FFF52433(param_2);
 if (iVar1 != 0) {
  param_1 = 1;
 }
 return param_1;
}

/* @@ 0xFFF3FD54 sub_FFF3FD54 | 44B | ghidra | callers(2): sub_FFF2A9CC, sub_FFF3EA31 */
void sub_FFF3FD54(uint param_1)
{
 uint uVar1;
 int iVar2;
 uVar1 = param_1 & 0xff;
 iVar2 = sub_FFF3F4D5((&DAT_0000d3bf)[uVar1 * 9]);
 *(undefined4 *)(&DAT_0000bda3 + (uVar1 * 3 + iVar2) * 4) = (&DAT_0000d3c9)[uVar1 * 9];
 return;
}

/* @@ 0xFFF3FD80 sub_FFF3FD80 | 44B | ghidra | callers(1): sub_FFF2A9CC */
void sub_FFF3FD80(uint param_1)
{
 uint uVar1;
 int iVar2;
 uVar1 = param_1 & 0xff;
 iVar2 = sub_FFF3F4D5((&DAT_0000d40c)[uVar1 * 9]);
 *(undefined4 *)(&DAT_0000bdbb + (uVar1 * 3 + iVar2) * 4) = (&DAT_0000d416)[uVar1 * 9];
 return;
}

/* @@ 0xFFF3FDAC sub_FFF3FDAC | 90B | ghidra | callers(2): sub_FFF1B771, sub_FFF1CF3E */
void sub_FFF3FDAC(void)
{
 byte bVar1;
 DAT_0000da78 = 0;
 DAT_0000da79 = 0;
 DAT_00088120 = 10;
 DAT_00088121 = 0;
 DAT_00088122 = 0;
 DAT_00088124 = 0x41;
 DAT_00088126 = 0;
 DAT_00088128 = 0x600;
 bVar1 = DAT_00088101;
 DAT_00088101 = bVar1 & 0xfd;
 bVar1 = DAT_0008706f;
 DAT_0008706f = bVar1 & 0xfe;
 bVar1 = DAT_0008734e;
 DAT_0008734e = bVar1 & 0xf8 | 3;
 bVar1 = DAT_0008720d;
 DAT_0008720d = bVar1 | 0x80;
 bVar1 = DAT_00088100;
 DAT_00088100 = bVar1 | 2;
 return;
}

/* @@ 0xFFF3FE06 isr_vec_111 | 1563B | ghidra | callers(1): ? */
void isr_vec_111(void)
{
 short sVar1;
 byte bVar2;
 undefined2 local_8;
 sVar1 = DAT_00088128;
 DAT_00088128 = sVar1 + 0x600;
 bVar2 = DAT_0008706f;
 DAT_0008706f = bVar2 & 0xfe;
 local_8._0_1_ = (char)((ushort)DAT_0000d9fc >> 8);
 local_8._1_1_ = (char)DAT_0000d9fc;
 local_8 = CONCAT11(local_8._0_1_ + '\x01',(char)local_8 + '\x01');
 DAT_0000d9fc = local_8;
 local_8._0_1_ = (char)((ushort)DAT_0000d9fe >> 8);
 local_8._1_1_ = (char)DAT_0000d9fe;
 local_8 = CONCAT11(local_8._0_1_ + '\x01',(char)local_8 + '\x01');
 DAT_0000d9fe = local_8;
 DAT_0000da00 = DAT_0000da00 + '\x01';
 bVar2 = DAT_0000da78 + 1;
 DAT_0000da78 = bVar2;
 if ((bVar2 & 1) != 0) {
  sub_FFF13E1D();
  return;
 }
 local_8._0_1_ = (char)((ushort)DAT_0000da02 >> 8);
 local_8._1_1_ = (char)DAT_0000da02;
 local_8 = CONCAT11(local_8._0_1_ + '\x01',(char)local_8 + '\x01');
 DAT_0000da02 = local_8;
 local_8._0_1_ = (char)((ushort)DAT_0000da04 >> 8);
 local_8._1_1_ = (char)DAT_0000da04;
 local_8 = CONCAT11(local_8._0_1_ + '\x01',(char)local_8 + '\x01');
 DAT_0000da04 = local_8;
 local_8._0_1_ = (char)((ushort)DAT_0000da06 >> 8);
 local_8._1_1_ = (char)DAT_0000da06;
 local_8 = CONCAT11(local_8._0_1_ + '\x01',(char)local_8 + '\x01');
 DAT_0000da06 = local_8;
 local_8._0_1_ = (char)((ushort)DAT_0000da08 >> 8);
 local_8._1_1_ = (char)DAT_0000da08;
 local_8 = CONCAT11(local_8._0_1_ + '\x01',(char)local_8 + '\x01');
 DAT_0000da08 = local_8;
 local_8._0_1_ = (char)((ushort)DAT_0000da0a >> 8);
 local_8._1_1_ = (char)DAT_0000da0a;
 local_8 = CONCAT11(local_8._0_1_ + '\x01',(char)local_8 + '\x01');
 DAT_0000da0a = local_8;
 local_8._0_1_ = (char)((ushort)DAT_0000da0c >> 8);
 local_8._1_1_ = (char)DAT_0000da0c;
 local_8 = CONCAT11(local_8._0_1_ + '\x01',(char)local_8 + '\x01');
 DAT_0000da0c = local_8;
 local_8._0_1_ = (char)((ushort)DAT_0000da0e >> 8);
 local_8._1_1_ = (char)DAT_0000da0e;
 local_8 = CONCAT11(local_8._0_1_ + '\x01',(char)local_8 + '\x01');
 DAT_0000da0e = local_8;
 DAT_0000da10 = DAT_0000da10 + '\x01';
 if (DAT_0000da12 != '\0') {
  DAT_0000da12 = DAT_0000da12 + -1;
 }
 if (DAT_0000da13 != '\0') {
  DAT_0000da13 = DAT_0000da13 + -1;
 }
 if (DAT_0000da14 != '\0') {
  DAT_0000da14 = DAT_0000da14 + -1;
 }
 if (DAT_0000da15 != '\0') {
  DAT_0000da15 = DAT_0000da15 + -1;
 }
 DAT_000036ea = DAT_000036ea + 1;
 DAT_000036ec = DAT_000036ec + 1;
 DAT_000036ee = DAT_000036ee + 1;
 if (DAT_000036f0 != 0) {
  DAT_000036f0 = DAT_000036f0 + -1;
 }
 DAT_000036f4 = DAT_000036f4 + 1;
 if (DAT_000036f6 != 0) {
  DAT_000036f6 = DAT_000036f6 + -1;
 }
 if ((bVar2 & 2) == 0) {
  local_8._0_1_ = (char)((ushort)DAT_0000da16 >> 8);
  local_8._1_1_ = (char)DAT_0000da16;
  local_8 = CONCAT11(local_8._0_1_ + '\x01',(char)local_8 + '\x01');
  DAT_0000da16 = local_8;
  local_8._0_1_ = (char)((ushort)DAT_0000da18 >> 8);
  local_8._1_1_ = (char)DAT_0000da18;
  local_8 = CONCAT11(local_8._0_1_ + '\x01',(char)local_8 + '\x01');
  DAT_0000da18 = local_8;
  local_8._0_1_ = (char)((ushort)DAT_0000da1a >> 8);
  local_8._1_1_ = (char)DAT_0000da1a;
  local_8 = CONCAT11(local_8._0_1_ + '\x01',(char)local_8 + '\x01');
  DAT_0000da1a = local_8;
  local_8._0_1_ = (char)((ushort)DAT_0000da1c >> 8);
  local_8._1_1_ = (char)DAT_0000da1c;
  local_8 = CONCAT11(local_8._0_1_ + '\x01',(char)local_8 + '\x01');
  DAT_0000da1c = local_8;
  local_8._0_1_ = (char)((ushort)DAT_0000da1e >> 8);
  local_8._1_1_ = (char)DAT_0000da1e;
  local_8 = CONCAT11(local_8._0_1_ + '\x01',(char)local_8 + '\x01');
  DAT_0000da1e = local_8;
  local_8._0_1_ = (char)((ushort)DAT_0000da20 >> 8);
  local_8._1_1_ = (char)DAT_0000da20;
  local_8 = CONCAT11(local_8._0_1_ + '\x01',(char)local_8 + '\x01');
  DAT_0000da20 = local_8;
  DAT_0000da22 = DAT_0000da22 + '\x01';
  if (DAT_0000da24 != -1) {
   DAT_0000da24 = DAT_0000da24 + '\x01';
  }
  if (DAT_0000da25 != -1) {
   DAT_0000da25 = DAT_0000da25 + '\x01';
  }
  if (DAT_0000da26 != -1) {
   DAT_0000da26 = DAT_0000da26 + '\x01';
  }
  if (DAT_0000da28 != '\0') {
   DAT_0000da28 = DAT_0000da28 + -1;
  }
  if (DAT_0000da2a != '\0') {
   DAT_0000da2a = DAT_0000da2a + -1;
  }
  DAT_0000da79 = DAT_0000da79 + '\x01';
  if (DAT_0000da79 == '\x05') {
   local_8._0_1_ = (char)((ushort)DAT_0000da43 >> 8);
   DAT_0000da79 = '\0';
   local_8._1_1_ = (char)DAT_0000da43;
   local_8 = CONCAT11(local_8._0_1_ + '\x01',(char)local_8 + '\x01');
   DAT_0000da43 = local_8;
   local_8._0_1_ = (char)((ushort)DAT_0000da45 >> 8);
   local_8._1_1_ = (char)DAT_0000da45;
   local_8 = CONCAT11(local_8._0_1_ + '\x01',(char)local_8 + '\x01');
   DAT_0000da45 = local_8;
   local_8._0_1_ = (char)((ushort)DAT_0000da47 >> 8);
   local_8._1_1_ = (char)DAT_0000da47;
   local_8 = CONCAT11(local_8._0_1_ + '\x01',(char)local_8 + '\x01');
   DAT_0000da47 = local_8;
   local_8._0_1_ = (char)((ushort)DAT_0000da49 >> 8);
   local_8._1_1_ = (char)DAT_0000da49;
   local_8 = CONCAT11(local_8._0_1_ + '\x01',(char)local_8 + '\x01');
   DAT_0000da49 = local_8;
   local_8._0_1_ = (char)((ushort)DAT_0000da4b >> 8);
   local_8._1_1_ = (char)DAT_0000da4b;
   local_8 = CONCAT11(local_8._0_1_ + '\x01',(char)local_8 + '\x01');
   DAT_0000da4b = local_8;
   local_8._0_1_ = (char)((ushort)DAT_0000da4d >> 8);
   local_8._1_1_ = (char)DAT_0000da4d;
   local_8 = CONCAT11(local_8._0_1_ + '\x01',(char)local_8 + '\x01');
   DAT_0000da4d = local_8;
   local_8._0_1_ = (char)((ushort)DAT_0000da4f >> 8);
   local_8._1_1_ = (char)DAT_0000da4f;
   local_8 = CONCAT11(local_8._0_1_ + '\x01',(char)local_8 + '\x01');
   DAT_0000da4f = local_8;
   local_8._0_1_ = (char)((ushort)DAT_0000da51 >> 8);
   local_8._1_1_ = (char)DAT_0000da51;
   local_8 = CONCAT11(local_8._0_1_ + '\x01',(char)local_8 + '\x01');
   DAT_0000da51 = local_8;
   local_8._0_1_ = (char)((ushort)DAT_0000da53 >> 8);
   local_8._1_1_ = (char)DAT_0000da53;
   local_8 = CONCAT11(local_8._0_1_ + '\x01',(char)local_8 + '\x01');
   DAT_0000da53 = local_8;
   local_8._0_1_ = (char)((ushort)DAT_0000da55 >> 8);
   local_8._1_1_ = (char)DAT_0000da55;
   local_8 = CONCAT11(local_8._0_1_ + '\x01',(char)local_8 + '\x01');
   DAT_0000da55 = local_8;
   local_8._0_1_ = (char)((ushort)DAT_0000da57 >> 8);
   local_8._1_1_ = (char)DAT_0000da57;
   local_8 = CONCAT11(local_8._0_1_ + '\x01',(char)local_8 + '\x01');
   DAT_0000da57 = local_8;
   local_8._0_1_ = (char)((ushort)_DAT_0000da59 >> 8);
   local_8._1_1_ = (char)_DAT_0000da59;
   local_8 = CONCAT11(local_8._0_1_ + '\x01',(char)local_8 + '\x01');
   _DAT_0000da59 = local_8;
   local_8._0_1_ = (char)((ushort)_DAT_0000da5b >> 8);
   local_8._1_1_ = (char)_DAT_0000da5b;
   local_8 = CONCAT11(local_8._0_1_ + '\x01',(char)local_8 + '\x01');
   _DAT_0000da5b = local_8;
   if (DAT_0000da5d != -1) {
    DAT_0000da5d = DAT_0000da5d + '\x01';
   }
   if (DAT_0000da5e != -1) {
    DAT_0000da5e = DAT_0000da5e + '\x01';
   }
   if (DAT_0000da5f != -1) {
    DAT_0000da5f = DAT_0000da5f + '\x01';
   }
   sub_FFF407DE();
   DAT_00003704 = DAT_00003704 + 1;
   DAT_00003706 = DAT_00003706 + 1;
  }
  if ((bVar2 & 4) == 0) {
   local_8._0_1_ = (char)((ushort)_DAT_0000da2b >> 8);
   local_8._1_1_ = (char)_DAT_0000da2b;
   local_8 = CONCAT11(local_8._0_1_ + '\x01',(char)local_8 + '\x01');
   _DAT_0000da2b = local_8;
   local_8._0_1_ = (char)((ushort)DAT_0000da2d >> 8);
   local_8._1_1_ = (char)DAT_0000da2d;
   local_8 = CONCAT11(local_8._0_1_ + '\x01',(char)local_8 + '\x01');
   DAT_0000da2d = local_8;
   local_8._0_1_ = (char)((ushort)DAT_0000da2f >> 8);
   local_8._1_1_ = (char)DAT_0000da2f;
   local_8 = CONCAT11(local_8._0_1_ + '\x01',(char)local_8 + '\x01');
   DAT_0000da2f = local_8;
   local_8._0_1_ = (char)((ushort)DAT_0000da31 >> 8);
   local_8._1_1_ = (char)DAT_0000da31;
   local_8 = CONCAT11(local_8._0_1_ + '\x01',(char)local_8 + '\x01');
   DAT_0000da31 = local_8;
   local_8._0_1_ = (char)((ushort)DAT_0000da33 >> 8);
   local_8._1_1_ = (char)DAT_0000da33;
   local_8 = CONCAT11(local_8._0_1_ + '\x01',(char)local_8 + '\x01');
   DAT_0000da33 = local_8;
   local_8._0_1_ = (char)((ushort)DAT_0000da35 >> 8);
   local_8._1_1_ = (char)DAT_0000da35;
   local_8 = CONCAT11(local_8._0_1_ + '\x01',(char)local_8 + '\x01');
   DAT_0000da35 = local_8;
   local_8._0_1_ = (char)((ushort)DAT_0000da37 >> 8);
   local_8._1_1_ = (char)DAT_0000da37;
   local_8 = CONCAT11(local_8._0_1_ + '\x01',(char)local_8 + '\x01');
   DAT_0000da37 = local_8;
   local_8._0_1_ = (char)((ushort)DAT_0000da39 >> 8);
   local_8._1_1_ = (char)DAT_0000da39;
   local_8 = CONCAT11(local_8._0_1_ + '\x01',(char)local_8 + '\x01');
   DAT_0000da39 = local_8;
   local_8._0_1_ = (char)((ushort)DAT_0000da3b >> 8);
   local_8._1_1_ = (char)DAT_0000da3b;
   local_8 = CONCAT11(local_8._0_1_ + '\x01',(char)local_8 + '\x01');
   DAT_0000da3b = local_8;
   local_8._0_1_ = (char)((ushort)DAT_0000da3d >> 8);
   local_8._1_1_ = (char)DAT_0000da3d;
   local_8 = CONCAT11(local_8._0_1_ + '\x01',(char)local_8 + '\x01');
   DAT_0000da3d = local_8;
   local_8._0_1_ = (char)((ushort)DAT_0000da3f >> 8);
   local_8._1_1_ = (char)DAT_0000da3f;
   local_8 = CONCAT11(local_8._0_1_ + '\x01',(char)local_8 + '\x01');
   DAT_0000da3f = local_8;
   DAT_00011a21 = DAT_00011a21 + '\x01';
   DAT_00011a22 = DAT_00011a22 + '\x01';
   if (DAT_0000da41 != '\0') {
    DAT_0000da41 = DAT_0000da41 + -1;
   }
   if (DAT_0000da42 != '\0') {
    DAT_0000da42 = DAT_0000da42 + -1;
   }
   if (DAT_000036f8 != 0) {
    DAT_000036f8 = DAT_000036f8 + -1;
   }
   if (DAT_000036fa != 0) {
    DAT_000036fa = DAT_000036fa + -1;
   }
   if (DAT_000036fc != 0) {
    DAT_000036fc = DAT_000036fc + -1;
   }
   DAT_000036fe = DAT_000036fe + 1;
   DAT_00003700 = DAT_00003700 + 1;
   DAT_00003702 = DAT_00003702 + 1;
   if (bVar2 == 200) {
    local_8._0_1_ = (char)((ushort)_DAT_0000da61 >> 8);
    local_8._1_1_ = (char)_DAT_0000da61;
    DAT_0000da78 = 0;
    local_8 = CONCAT11(local_8._0_1_ + '\x01',(char)local_8 + '\x01');
    _DAT_0000da61 = local_8;
    local_8._0_1_ = (char)((ushort)DAT_0000da63 >> 8);
    local_8._1_1_ = (char)DAT_0000da63;
    local_8 = CONCAT11(local_8._0_1_ + '\x01',(char)local_8 + '\x01');
    DAT_0000da63 = local_8;
    local_8._0_1_ = (char)((ushort)DAT_0000da65 >> 8);
    local_8._1_1_ = (char)DAT_0000da65;
    local_8 = CONCAT11(local_8._0_1_ + '\x01',(char)local_8 + '\x01');
    DAT_0000da65 = local_8;
    local_8._0_1_ = (char)((ushort)DAT_0000da67 >> 8);
    local_8._1_1_ = (char)DAT_0000da67;
    local_8 = CONCAT11(local_8._0_1_ + '\x01',(char)local_8 + '\x01');
    DAT_0000da67 = local_8;
    local_8._0_1_ = (char)((ushort)DAT_0000da69 >> 8);
    local_8._1_1_ = (char)DAT_0000da69;
    local_8 = CONCAT11(local_8._0_1_ + '\x01',(char)local_8 + '\x01');
    DAT_0000da69 = local_8;
    local_8._0_1_ = (char)((ushort)_DAT_0000da6b >> 8);
    local_8._1_1_ = (char)_DAT_0000da6b;
    local_8 = CONCAT11(local_8._0_1_ + '\x01',(char)local_8 + '\x01');
    _DAT_0000da6b = local_8;
    DAT_0000da6d = DAT_0000da6d + '\x01';
    if (DAT_0000da6f != -1) {
     DAT_0000da6f = DAT_0000da6f + '\x01';
    }
    if (DAT_0000da70 != -1) {
     DAT_0000da70 = DAT_0000da70 + '\x01';
    }
    if (DAT_0000da71 != -1) {
     DAT_0000da71 = DAT_0000da71 + '\x01';
    }
    if (DAT_0000da72 != -1) {
     DAT_0000da72 = DAT_0000da72 + '\x01';
    }
    if (DAT_0000da73 != -1) {
     DAT_0000da73 = DAT_0000da73 + '\x01';
    }
    if (DAT_0000da74 != -1) {
     DAT_0000da74 = DAT_0000da74 + '\x01';
    }
    if (DAT_0000da75 != '\0') {
     DAT_0000da75 = DAT_0000da75 + -1;
    }
    if (DAT_0000da76 != '\0') {
     DAT_0000da76 = DAT_0000da76 + -1;
    }
    if (DAT_0000da77 != '\0') {
     DAT_0000da77 = DAT_0000da77 + -1;
    }
    DAT_00003708 = DAT_00003708 + 1;
    DAT_0000370a = DAT_0000370a + 1;
    DAT_0000370c = DAT_0000370c + 1;
    DAT_0000370e = DAT_0000370e + 1;
    DAT_00003710 = DAT_00003710 + 1;
    DAT_00003712 = DAT_00003712 + 1;
   }
  }
 }
 sub_FFF52675();
 return;
}

/* @@ 0xFFF40421 sub_FFF40421 | 101B | ghidra | callers(2): sub_FFF05F65, sub_FFF1B771 */
void sub_FFF40421(void)
{
 byte bVar1;
 short sVar2;
 sub_FFF404FB();
 DAT_00088140 = 10;
 DAT_00088141 = 0;
 DAT_00088142 = 0;
 DAT_00088143 = 0;
 DAT_00088144 = 0x4f;
 DAT_00088146 = 0;
 sVar2 = DAT_00088146;
 DAT_00088148 = sVar2 + 1;
 sVar2 = DAT_00088146;
 DAT_0008814a = sVar2 + 1;
 sVar2 = DAT_00088146;
 DAT_0008814c = sVar2 + 1;
 sVar2 = DAT_00088146;
 DAT_0008814e = sVar2 + 1;
 bVar1 = DAT_00088101;
 DAT_00088101 = bVar1 & 0xf7;
 bVar1 = DAT_0008707a;
 DAT_0008707a = bVar1 & 0xfe;
 bVar1 = DAT_0008707b;
 DAT_0008707b = bVar1 & 0xfe;
 bVar1 = DAT_0008707c;
 DAT_0008707c = bVar1 & 0xfe;
 bVar1 = DAT_0008707d;
 DAT_0008707d = bVar1 & 0xfe;
 bVar1 = DAT_0008720f;
 DAT_0008720f = bVar1 & 0xfb;
 bVar1 = DAT_0008720f;
 DAT_0008720f = bVar1 & 0xf7;
 bVar1 = DAT_0008720f;
 DAT_0008720f = bVar1 & 0xef;
 bVar1 = DAT_0008720f;
 DAT_0008720f = bVar1 & 0xdf;
 bVar1 = DAT_00088100;
 DAT_00088100 = bVar1 | 8;
 return;
}

/* @@ 0xFFF40486 sub_FFF40486 | 39B | ghidra | callers(7): sub_FFF3DCB1, sub_FFF3DD13, sub_FFF3DDF2, sub_FFF3DE2B, sub_FFF3DEA3 */
int sub_FFF40486(short param_1)
{
 byte bVar1;
 short sVar2;
 sVar2 = DAT_00088146;
 DAT_00088148 = sVar2 + param_1;
 bVar1 = DAT_0008707a;
 DAT_0008707a = bVar1 & 0xfe;
 return (int)param_1;
}

/* @@ 0xFFF404AD sub_FFF404AD | 39B | ghidra | callers(1): sub_FFF4184B */
void sub_FFF404AD(short param_1)
{
 byte bVar1;
 short sVar2;
 sVar2 = DAT_00088146;
 DAT_0008814a = sVar2 + param_1;
 bVar1 = DAT_0008707b;
 DAT_0008707b = bVar1 & 0xfe;
 return;
}

/* @@ 0xFFF404D4 sub_FFF404D4 | 39B | ghidra | callers(0):  */
void sub_FFF404D4(short param_1)
{
 byte bVar1;
 short sVar2;
 sVar2 = DAT_00088146;
 DAT_0008814c = sVar2 + param_1;
 bVar1 = DAT_0008707c;
 DAT_0008707c = bVar1 & 0xfe;
 return;
}

/* @@ 0xFFF404FB sub_FFF404FB | 15B | ghidra | callers(1): sub_FFF40421 */
void sub_FFF404FB(void)
{
 DAT_00003714 = 1;
 DAT_0000371a = 1;
 DAT_00003720 = 1;
 return;
}

/* @@ 0xFFF4050A sub_FFF4050A | 104B | ghidra | callers(2): sub_FFF411F8, sub_FFF4184B */
void sub_FFF4050A(byte param_1,short param_2)
{
 byte bVar1;
 ushort uVar2;
 short sVar3;
 int iVar4;
 uVar2 = DAT_00088146;
 sub_FFF405E0(uVar2);
 bVar1 = DAT_0008707d;
 if ((bVar1 & 1) != 0) {
  DAT_00003714 = 1;
  DAT_0000371a = 1;
  DAT_00003720 = 1;
 }
 sVar3 = DAT_00088146;
 DAT_0008814e = sVar3 + 0x7fff;
 bVar1 = DAT_0008707d;
 DAT_0008707d = bVar1 & 0xfe;
 iVar4 = (uint)param_1 * 6;
 (&DAT_00003714)[iVar4] = 0;
 *(short *)(&DAT_00003716 + iVar4) = sVar3;
 *(short *)(&DAT_00003718 + iVar4) = sVar3 + param_2;
 return;
}

/* @@ 0xFFF40572 sub_FFF40572 | 32B | ghidra | callers(1): sub_FFF411F8 */
undefined1 sub_FFF40572(byte param_1)
{
 ushort uVar1;
 uVar1 = DAT_00088146;
 sub_FFF40592(param_1,uVar1);
 return (&DAT_00003714)[(uint)param_1 * 6];
}

/* @@ 0xFFF40592 sub_FFF40592 | 78B | ghidra | callers(1): sub_FFF40572 */
void sub_FFF40592(byte param_1,ushort param_2)
{
 ushort uVar1;
 ushort uVar2;
 byte bVar3;
 int iVar4;
 bVar3 = DAT_0008707d;
 if ((bVar3 & 1) != 0) {
  (&DAT_00003714)[(uint)param_1 * 6] = 1;
  return;
 }
 iVar4 = (uint)param_1 * 6;
 if ((&DAT_00003714)[iVar4] == '\0') {
  uVar1 = *(ushort *)(&DAT_00003716 + iVar4);
  uVar2 = *(ushort *)(&DAT_00003718 + iVar4);
  if ((((uVar1 < uVar2) && (uVar2 < param_2)) || ((uVar2 < param_2 && (param_2 < uVar1)))) ||
   ((param_2 < uVar1 && (uVar1 < uVar2)))) {
   (&DAT_00003714)[iVar4] = '\x01';
  }
 }
 return;
}

/* @@ 0xFFF405E0 sub_FFF405E0 | 89B | ghidra | callers(1): sub_FFF4050A */
void sub_FFF405E0(ushort param_1)
{
 ushort uVar1;
 ushort uVar2;
 byte bVar3;
 int iVar4;
 uint uVar5;
 int iVar6;
 bVar3 = DAT_0008707d;
 if ((bVar3 & 1) != 0) {
  DAT_00003714 = 1;
  DAT_0000371a = 1;
  DAT_00003720 = 1;
  return;
 }
 iVar4 = 3;
 uVar5 = 0;
 do {
  iVar6 = (uVar5 & 0xff) * 6;
  if ((&DAT_00003714)[iVar6] == '\0') {
   uVar1 = *(ushort *)(&DAT_00003716 + iVar6);
   uVar2 = *(ushort *)(&DAT_00003718 + iVar6);
   if ((((uVar1 < uVar2) && (uVar2 < param_1)) || ((uVar2 < param_1 && (param_1 < uVar1)))) ||
    ((param_1 < uVar1 && (uVar1 < uVar2)))) {
    (&DAT_00003714)[iVar6] = '\x01';
   }
  }
  uVar5 = (uVar5 & 0xff) + 1;
  iVar4 = iVar4 + -1;
 } while (iVar4 != 0);
 return;
}

/* @@ 0xFFF40639 sub_FFF40639 | 86B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF40639(void)
{
 byte bVar1;
 sub_FFF407ED();
 DAT_00088150 = 9;
 DAT_00088151 = 0;
 DAT_00088152 = 0;
 DAT_00088154 = 0x43;
 DAT_00088156 = 0;
 DAT_00088158 = 0xff;
 bVar1 = DAT_00088101;
 DAT_00088101 = bVar1 & 0xef;
 bVar1 = DAT_0008707f;
 DAT_0008707f = bVar1 & 0xfe;
 bVar1 = DAT_00087354;
 DAT_00087354 = bVar1 & 0xf8 | 3;
 bVar1 = DAT_0008720f;
 DAT_0008720f = bVar1 & 0x7f;
 bVar1 = DAT_00087080;
 DAT_00087080 = bVar1 & 0xfe;
 bVar1 = DAT_00087354;
 DAT_00087354 = bVar1 & 0xf8 | 3;
 bVar1 = DAT_00087210;
 DAT_00087210 = bVar1 & 0xfe;
 bVar1 = DAT_00088100;
 DAT_00088100 = bVar1 | 0x10;
 return;
}

/* @@ 0xFFF4068F sub_FFF4068F | 96B | ghidra | callers(3): sub_FFF4070B, sub_FFF4072C, sub_FFF40769 */
void sub_FFF4068F(ushort param_1)
{
 byte bVar1;
 short sVar2;
 uint uVar3;
 double dVar4;
 dVar4 = sub_FFF7BCA1((uint)param_1);
 dVar4 = sub_FFF7B729(491520000.0,dVar4);
 uVar3 = sub_FFF7BCD1(dVar4);
 DAT_00003726 = (short)((int)((uVar3 & 0xffff) + 2) >> 2);
 DAT_00003728 = 0;
 sVar2 = DAT_00088156;
 DAT_00088158 = sVar2 + DAT_00003726;
 bVar1 = DAT_0008707f;
 DAT_0008707f = bVar1 & 0xfe;
 bVar1 = DAT_0008720f;
 DAT_0008720f = bVar1 | 0x80;
 sub_FFF03199(1);
 return;
}

/* @@ 0xFFF406EF sub_FFF406EF | 28B | ghidra | callers(4): sub_FFF4070B, sub_FFF4072C, sub_FFF4075B, sub_FFF40769 */
void sub_FFF406EF(void)
{
 byte bVar1;
 bVar1 = DAT_0008720f;
 DAT_0008720f = bVar1 & 0x7f;
 bVar1 = DAT_0008707f;
 DAT_0008707f = bVar1 & 0xfe;
 sub_FFF031A2();
 return;
}

/* @@ 0xFFF4070B sub_FFF4070B | 33B | ghidra | callers(1): sub_FFF1876A */
void sub_FFF4070B(ushort param_1,char param_2)
{
 int iVar1;
 undefined4 uVar2;
 iVar1 = sub_FFF408B3(param_1,param_2);
 if (iVar1 != 0) {
  sub_FFF406EF();
  uVar2 = sub_FFF408D6(param_1,1);
  sub_FFF4068F((ushort)uVar2);
 }
 return;
}

/* @@ 0xFFF4072C sub_FFF4072C | 47B | ghidra | callers(1): sub_FFF1876A */
void sub_FFF4072C(ushort param_1,char param_2,char param_3)
{
 int iVar1;
 undefined *puVar2;
 iVar1 = sub_FFF4092C(param_1,param_2,'\x17',param_3);
 if (iVar1 != 0) {
  sub_FFF406EF();
  puVar2 = sub_FFF40970(param_1,param_2,'\x17',2);
  sub_FFF4068F((ushort)puVar2);
 }
 return;
}

/* @@ 0xFFF4075B sub_FFF4075B | 14B | ghidra | callers(3): sub_FFF1876A, sub_FFF1CD23, sub_FFF28FBC */
void sub_FFF4075B(void)
{
 char cVar1;
 cVar1 = sub_FFF40A09();
 if (cVar1 == '\0') {
  return;
 }
 sub_FFF409FE();
 sub_FFF406EF();
 return;
}

/* @@ 0xFFF40769 sub_FFF40769 | 21B | ghidra | callers(1): sub_FFF1876A */
void sub_FFF40769(char param_1)
{
 int iVar1;
 undefined *puVar2;
 iVar1 = sub_FFF409C9(param_1);
 if (iVar1 == 0) {
  return;
 }
 sub_FFF406EF();
 puVar2 = sub_FFF409E2();
 sub_FFF4068F((ushort)puVar2);
 return;
}

/* @@ 0xFFF4077E isr_vec_127 | 76B | ghidra | callers(1): ? */
void isr_vec_127(void)
{
 byte bVar1;
 ushort uVar2;
 short sVar3;
 char cVar4;
 sVar3 = DAT_00088158;
 DAT_00088158 = sVar3 + DAT_00003726;
 bVar1 = DAT_0008707f;
 DAT_0008707f = bVar1 & 0xfe;
 sub_FFF03154();
 bVar1 = DAT_00088090;
 DAT_00088090 = bVar1 | 0x20;
 cVar4 = DAT_00003728 + -0x80;
 if (cVar4 == -0x80) {
  cVar4 = -0x7f;
 }
 sub_FFF40B62(cVar4);
 do {
  bVar1 = DAT_00088090;
 } while ((bVar1 & 0x20) != 0);
 uVar2 = DAT_00088080;
 DAT_00003728 = (char)((int)(uint)uVar2 >> 2);
 sub_FFF0314C();
 return;
}

/* @@ 0xFFF407CA sub_FFF407CA | 4B | ghidra | callers(1): sub_FFF28C7C */
void sub_FFF407CA(void)
{
 sub_FFF40A98();
 return;
}

/* @@ 0xFFF407CE sub_FFF407CE | 4B | ghidra | callers(3): sub_FFF18D60, sub_FFF3698E, sub_FFF3A24B */
undefined1 sub_FFF407CE(void)
{
 undefined1 uVar1;
 uVar1 = sub_FFF40A09();
 return uVar1;
}

/* @@ 0xFFF407D2 sub_FFF407D2 | 4B | ghidra | callers(5): sub_FFF18D60, sub_FFF3698E, sub_FFF3A24B, sub_FFF423C3, sub_FFF4394F */
byte sub_FFF407D2(void)
{
 byte bVar1;
 bVar1 = sub_FFF40A13();
 return bVar1;
}

/* @@ 0xFFF407D6 sub_FFF407D6 | 4B | ghidra | callers(3): sub_FFF3698E, sub_FFF3A24B, sub_FFF423C3 */
byte sub_FFF407D6(void)
{
 byte bVar1;
 bVar1 = sub_FFF40A40();
 return bVar1;
}

/* @@ 0xFFF407DA sub_FFF407DA | 4B | ghidra | callers(3): sub_FFF3698E, sub_FFF3A24B, sub_FFF423C3 */
undefined4 sub_FFF407DA(void)
{
 undefined4 uVar1;
 uVar1 = sub_FFF40A5E();
 return uVar1;
}

/* @@ 0xFFF407DE sub_FFF407DE | 15B | ghidra | callers(1): isr_vec_111 */
void sub_FFF407DE(void)
{
 DAT_00000afe = DAT_00000afe + 1;
 return;
}

/* @@ 0xFFF407ED sub_FFF407ED | 11B | ghidra | callers(1): sub_FFF40639 */
void sub_FFF407ED(void)
{
 DAT_00000a89 = 0;
 return;
}

/* @@ 0xFFF407F8 sub_FFF407F8 | 160B | ghidra | callers(2): sub_FFF40970, sub_FFF409E2 */
void sub_FFF407F8(void)
{
 uint uVar1;
 int iVar2;
 undefined2 *puVar3;
 undefined1 *puVar4;
 uint uVar5;
 DAT_00000afc = 0;
 DAT_00000a85 = 0;
 DAT_00000a86 = 0;
 sub_FFF40898();
 if ((DAT_00000a89 != '\x02') && (DAT_00000a89 != '\b')) {
  if (DAT_00000a89 == '\x03') {
   DAT_00003736._0_1_ = 0;
   return;
  }
  return;
 }
 DAT_00003767 = 0;
 _DAT_00003768 = 0;
 iVar2 = 7;
 puVar3 = &DAT_00003736;
 do {
  *puVar3 = 0;
  iVar2 = iVar2 + -1;
  puVar3 = puVar3 + 1;
 } while (iVar2 != 0);
 iVar2 = 0xc;
 puVar4 = &DAT_00003758;
 do {
  *puVar4 = 0;
  iVar2 = iVar2 + -1;
  puVar4 = puVar4 + 1;
 } while (iVar2 != 0);
 uVar1 = 0;
 puVar3 = &DAT_00003744;
 do {
  uVar5 = uVar1 & 1;
  uVar1 = uVar1 + 1;
  puVar3[4] = 0;
  (&DAT_00003754)[uVar5] = 0;
  (&DAT_00003764)[uVar5] = 0;
  *puVar3 = 0;
  puVar3 = puVar3 + 1;
 } while ((int)uVar1 < 4);
 DAT_00000ab8 = 0;
 iVar2 = 0x10;
 puVar3 = &DAT_00000a96;
 do {
  *puVar3 = 0;
  iVar2 = iVar2 + -1;
  puVar3 = puVar3 + 1;
 } while (iVar2 != 0);
 _DAT_00000af8 = 0x1170000;
 DAT_00000af7 = 0;
 DAT_00000aec = 0;
 DAT_00000a93 = 0;
 DAT_00000a94 = 0;
 return;
}

/* @@ 0xFFF40898 sub_FFF40898 | 27B | ghidra | callers(2): sub_FFF407F8, sub_FFF40A98 */
void sub_FFF40898(void)
{
 int iVar1;
 undefined1 *puVar2;
 DAT_00000a34 = 0;
 DAT_00000a38 = 0;
 DAT_00000a3c = 0;
 iVar1 = 0x44;
 puVar2 = &DAT_00000a3e;
 do {
  *puVar2 = 0;
  iVar1 = iVar1 + -1;
  puVar2 = puVar2 + 1;
 } while (iVar1 != 0);
 return;
}

/* @@ 0xFFF408B3 sub_FFF408B3 | 35B | ghidra | callers(1): sub_FFF4070B */
undefined4 sub_FFF408B3(short param_1,char param_2)
{
 undefined4 uVar1;
 uVar1 = 0;
 if ((param_2 != '\0') ||
  (((DAT_00000a89 != '\x01' && (DAT_00000a89 != '\a')) || (param_1 != DAT_00000a36)))) {
  uVar1 = 1;
 }
 return uVar1;
}

/* @@ 0xFFF408D6 sub_FFF408D6 | 86B | ghidra | callers(1): sub_FFF4070B */
undefined4 sub_FFF408D6(ushort param_1,undefined1 param_2)
{
 uint uVar1;
 DAT_00000a82 = 0x241a;
 DAT_00000a88 = 0;
 DAT_00000afe = 8;
 DAT_00000afc = 0;
 DAT_00000a84 = 0;
 DAT_00000a86 = 0;
 uVar1 = param_1 / 1000;
 DAT_0000374d = 0;
 DAT_0000374e = 0;
 DAT_00003750 = 0;
 _DAT_00003736 = 0;
 _DAT_0000373a = 0;
 _DAT_0000373e = 0;
 _DAT_00003742 = 0;
 _DAT_00003746 = 0;
 DAT_0000374a = 0;
 DAT_0000374c = (undefined1)uVar1;
 if (2 < uVar1) {
  DAT_0000374c = 2;
 }
 DAT_00000a36 = param_1;
 DAT_00000a89 = param_2;
 sub_FFF41173((uint)param_1);
 return 0x2b67;
}

/* @@ 0xFFF4092C sub_FFF4092C | 68B | ghidra | callers(1): sub_FFF4072C */
undefined4 sub_FFF4092C(short param_1,char param_2,char param_3,char param_4)
{
 char cVar1;
 undefined4 uVar2;
 cVar1 = param_3 + -0xc;
 if (param_3 < '\f') {
  cVar1 = '\0';
 }
 uVar2 = 0;
 if (((param_4 != '\0') ||
   (((DAT_00000a89 != '\x02' && (DAT_00000a89 != '\b')) || (param_1 != DAT_00000af4)))) ||
  ((param_2 != DAT_00000af2 || (cVar1 != DAT_00000af3)))) {
  uVar2 = 1;
 }
 return uVar2;
}

/* @@ 0xFFF40970 sub_FFF40970 | 86B | ghidra | callers(1): sub_FFF4072C */
undefined * sub_FFF40970(ushort param_1,undefined1 param_2,char param_3,undefined1 param_4)
{
 uint uVar1;
 int iVar2;
 ushort *puVar3;
 DAT_00000af3 = param_3 + -0xc;
 if (param_3 < '\f') {
  DAT_00000af3 = '\0';
 }
 DAT_00000a89 = param_4;
 DAT_00000af2 = param_2;
 DAT_00000af4 = param_1;
 uVar1 = sub_FFF13F05((uint)param_1);
 iVar2 = 0x17;
 puVar3 = &DAT_00000abe;
 do {
  *puVar3 = (ushort)uVar1 & 0xfff;
  uVar1 = (uVar1 & 1) * 0x400000 + (uVar1 >> 1);
  iVar2 = iVar2 + -1;
  puVar3 = puVar3 + 1;
 } while (iVar2 != 0);
 DAT_00000a87 = 2;
 DAT_00000a82 = 0xaa66;
 sub_FFF407F8();
 return &DAT_00005400;
}

/* @@ 0xFFF409C6 sub_FFF409C6 | 3B | ghidra | callers(0):  */
undefined4 sub_FFF409C6(void)
{
 return 1;
}

/* @@ 0xFFF409C9 sub_FFF409C9 | 25B | ghidra | callers(1): sub_FFF40769 */
undefined4 sub_FFF409C9(char param_1)
{
 undefined4 uVar1;
 uVar1 = 0;
 if ((param_1 != '\0') || (DAT_00000a89 != '\x03')) {
  uVar1 = 1;
 }
 return uVar1;
}

/* @@ 0xFFF409E2 sub_FFF409E2 | 28B | ghidra | callers(1): sub_FFF40769 */
undefined * sub_FFF409E2(void)
{
 DAT_00000a89 = 3;
 DAT_00000a87 = 10;
 DAT_00000a82 = 0xe0e;
 sub_FFF407F8();
 return &DAT_0000a410;
}

/* @@ 0xFFF409FE sub_FFF409FE | 11B | ghidra | callers(1): sub_FFF4075B */
void sub_FFF409FE(void)
{
 DAT_00000a89 = 0;
 return;
}

/* @@ 0xFFF40A09 sub_FFF40A09 | 10B | ghidra | callers(2): sub_FFF4075B, sub_FFF407CE */
undefined1 sub_FFF40A09(void)
{
 return DAT_00000a89;
}

/* @@ 0xFFF40A13 sub_FFF40A13 | 45B | ghidra | callers(1): sub_FFF407D2 */
byte sub_FFF40A13(void)
{
 if (DAT_00000a89 == '\a') {
  if (DAT_00000a86 == '\0') {
   return 0;
  }
 }
 else {
  if (DAT_00000a89 != '\b') {
   return DAT_00000afc;
  }
  if (DAT_00000af9 != '\0') {
   return 0;
  }
 }
 return ~DAT_00000afc & 1;
}

/* @@ 0xFFF40A40 sub_FFF40A40 | 30B | ghidra | callers(1): sub_FFF407D6 */
byte sub_FFF40A40(void)
{
 byte bVar1;
 if (((DAT_00000a89 == '\x01') || (bVar1 = DAT_00000a84, DAT_00000a89 == '\a')) &&
  (bVar1 = 0, 0xde < DAT_00000a84)) {
  bVar1 = 9;
 }
 return bVar1;
}

/* @@ 0xFFF40A5E sub_FFF40A5E | 11B | ghidra | callers(1): sub_FFF407DA */
undefined4 sub_FFF40A5E(void)
{
 undefined4 in_R1;
 DAT_00000a84 = 0;
 return in_R1;
}

/* @@ 0xFFF40A69 sub_FFF40A69 | 47B | ghidra | callers(1): sub_FFF40A98 */
undefined4 sub_FFF40A69(uint param_1)
{
 uint uVar1;
 uVar1 = (uint)DAT_00000afb;
 while( true ) {
  uVar1 = uVar1 + 1 & 0xff;
  if (0x16 < uVar1) {
   uVar1 = 0;
  }
  param_1 = (uint)(short)param_1;
  if (param_1 == *(ushort *)(uVar1 * 2 + 0xabe)) break;
  if (uVar1 == DAT_00000afb) {
   return 0;
  }
 }
 DAT_00000afb = (char)uVar1;
 return 1;
}

/* @@ 0xFFF40A98 sub_FFF40A98 | 176B | ghidra | callers(1): sub_FFF407CA */
void sub_FFF40A98(void)
{
 int iVar1;
 uint uVar2;
 sub_FFF40E55();
 if ((DAT_00000a89 == '\x02') || (DAT_00000a89 == '\b')) {
  uVar2 = (uint)DAT_00000a94;
  if (DAT_00000a93 != uVar2) {
   do {
    DAT_00000aec = (DAT_00000aec >> 1) + (uint)*(byte *)(uVar2 + 0xa8b) * 0x400000;
    if (DAT_00000af9 == '\0') {
     DAT_00000af9 = '\0';
    }
    else {
     DAT_00000af9 = DAT_00000af9 + -1;
    }
    uVar2 = uVar2 + 1 & 7;
   } while (DAT_00000a93 != uVar2);
   DAT_00000a94 = (byte)uVar2;
   iVar1 = sub_FFF40A69(DAT_00000aec >> 0xb & 0xfff);
   if (iVar1 == 1) {
    if (DAT_00000afc != '\x01') {
     DAT_00000afa = DAT_00000afa + 1;
     if (DAT_00000afa <= DAT_00000af3) {
      return;
     }
     if (DAT_00000af9 != '\0') {
      return;
     }
     DAT_00000afc = '\x01';
    }
    DAT_00000afe = 0;
    sub_FFF40898();
    return;
   }
   DAT_00000afa = 0;
   if (((iVar1 == 0) && (DAT_00000afc == '\x01')) &&
    ((((char)DAT_00000a34 == '\x01' && (5 < DAT_00000afe)) || (0x4a < DAT_00000afe)))) {
    DAT_00000afc = '\0';
   }
  }
 }
 return;
}

/* @@ 0xFFF40B48 sub_FFF40B48 | 26B | ghidra | callers(1): sub_FFF40C00 */
void sub_FFF40B48(void)
{
 *(undefined1 *)(DAT_00000a93 + 0xa8b) = DAT_00000af1;
 DAT_00000a93 = DAT_00000a93 + 1 & 7;
 return;
}

/* @@ 0xFFF40B62 sub_FFF40B62 | 158B | ghidra | callers(1): isr_vec_127 */
void sub_FFF40B62(char param_1)
{
 int iVar1;
 uint uVar2;
 if ((DAT_00000a89 == '\x01') || (DAT_00000a89 == '\a')) {
  iVar1 = sub_FFF41013(param_1);
  if (DAT_00000a84 < 0xdf) {
   DAT_00000a84 = DAT_00000a84 + 1;
  }
  if ((DAT_00000a89 == '\a') && (DAT_00000a84 == 0xde)) {
   DAT_00000a86 = 1;
  }
  uVar2 = (uint)(byte)DAT_0000374e;
  (&DAT_00003751)[uVar2] = (char)iVar1;
  uVar2 = uVar2 + 1 & 0xff;
  if (0x18 < uVar2) {
   uVar2 = 0;
  }
  if (uVar2 != DAT_00003750) {
   DAT_0000374e._1_1_ = (char)uVar2;
   return;
  }
 }
 else {
  if ((DAT_00000a89 == '\x02') || (DAT_00000a89 == '\b')) {
   DAT_00000a8a = DAT_00000a8a + 1;
   if ((DAT_00000afc == '\x01') && ((DAT_00000a8a & 1) != 0)) {
    iVar1 = sub_FFF40F69(param_1);
    sub_FFF40DBD((char)iVar1);
   }
   iVar1 = sub_FFF40F96(param_1);
   sub_FFF40C00((short)iVar1);
   return;
  }
  if ((DAT_00000a89 == '\x03') || (DAT_00000a89 == '\x04')) {
   iVar1 = sub_FFF40F54(param_1);
   sub_FFF40D28((char)iVar1);
  }
 }
 return;
}

/* @@ 0xFFF40C00 sub_FFF40C00 | 191B | ghidra | callers(1): sub_FFF40B62 */
void sub_FFF40C00(short param_1)
{
 int iVar1;
 int iVar2;
 int iVar3;
 iVar3 = (int)DAT_00000abc;
 iVar1 = (int)param_1;
 if ((DAT_00000a95 & 7) == 0) {
  iVar2 = ((int)(DAT_00000a95 & 0x7f) >> 3) * 2;
  if (iVar1 < 0) {
   param_1 = -param_1;
  }
  DAT_00000ab8 = (DAT_00000ab8 - *(short *)(iVar2 + 0xa96)) + (int)param_1;
  DAT_00000abc = DAT_00000abc +
         (short)(((short)((ushort)(0x7fff < DAT_00000ab8) * 0x7fff +
                 (ushort)(0x7fff >= DAT_00000ab8) * (short)DAT_00000ab8) / 0xc -
             iVar3) / 0x10);
  *(short *)(iVar2 + 0xa96) = param_1;
  iVar3 = (int)DAT_00000abc;
 }
 DAT_00000a95 = DAT_00000a95 + 1;
 if (iVar1 < iVar3) {
  if (iVar1 < -iVar3) {
   DAT_00000af0 = 0;
  }
 }
 else {
  DAT_00000af0 = 1;
 }
 DAT_00000af1 = DAT_00000af0;
 if (DAT_00000af2 != '\0') {
  DAT_00000af1 = ~DAT_00000af0 & 1;
 }
 DAT_00000af8 = DAT_00000af8 + -1;
 if (DAT_00000af7 == '\0') {
  if (DAT_00000af1 != DAT_00000af6) {
   DAT_00000af7 = '\x04';
   DAT_00000af8 = '\x18';
   sub_FFF40B48();
  }
 }
 else {
  DAT_00000af7 = DAT_00000af7 + -1;
 }
 DAT_00000af6 = DAT_00000af1;
 if (DAT_00000af8 == '\0') {
  DAT_00000af8 = '\x10';
  sub_FFF40B48();
 }
 return;
}

/* @@ 0xFFF40CBF sub_FFF40CBF | 105B | ghidra | callers(0):  */
void sub_FFF40CBF(char param_1,byte *param_2,byte param_3)
{
 char cVar1;
 byte bVar2;
 bVar2 = (*param_2 & 7) << 1;
 *param_2 = bVar2;
 if (param_1 < '\0') {
  *param_2 = bVar2 | 1;
 }
 bVar2 = param_2[1];
 param_2[1] = bVar2 + 1;
 if (3 < (byte)(bVar2 + 1)) {
  param_2[1] = 0;
  cVar1 = (&LAB_fff9cc21)[(uint)*param_2 * 2];
  *(short *)(param_2 + 6) =
    *(short *)(param_2 + 6) + (short)(char)(&DAT_fff9cc20)[(uint)*param_2 * 2];
  *(short *)(param_2 + 8) = *(short *)(param_2 + 8) + (short)cVar1;
  bVar2 = param_2[10];
  param_2[10] = bVar2 + 1;
  if (param_3 <= (byte)(bVar2 + 1)) {
   param_2[10] = 0;
   param_2[0xb] = 1;
   *(undefined2 *)(param_2 + 2) = *(undefined2 *)(param_2 + 6);
   *(undefined2 *)(param_2 + 4) = *(undefined2 *)(param_2 + 8);
   param_2[6] = 0;
   param_2[7] = 0;
   param_2[8] = 0;
   param_2[9] = 0;
  }
 }
 return;
}

/* @@ 0xFFF40D28 sub_FFF40D28 | 124B | ghidra | callers(1): sub_FFF40B62 */
void sub_FFF40D28(char param_1)
{
 sub_FFF40CBF(param_1,&DAT_0000372a,DAT_00000a87);
 return;
}

/* @@ 0xFFF40D3B sub_FFF40D3B | 44B | ghidra | callers(1): sub_FFF40D67 */
void sub_FFF40D3B(void)
{
 byte bVar1;
 if (DAT_00000afc == '\0') {
  bVar1 = DAT_00000a82._0_1_;
 }
 else {
  bVar1 = (byte)DAT_00000a82;
 }
 DAT_0000374d = (DAT_0000374d < DAT_00000a88) * DAT_00000a88 +
        (DAT_0000374d >= DAT_00000a88) * DAT_0000374d;
 if (bVar1 < DAT_00000a88) {
  DAT_00000afe = 0;
 }
 return;
}

/* @@ 0xFFF40D67 sub_FFF40D67 | 86B | ghidra | callers(1): sub_FFF40E55 */
void sub_FFF40D67(void)
{
 uint uVar1;
 char *pcVar2;
 uint uVar3;
 uint uVar4;
 uVar4 = (uint)DAT_00003750;
 uVar1 = (uint)(byte)DAT_0000374e;
 while (uVar1 != uVar4) {
  pcVar2 = &DAT_00003751 + uVar4;
  uVar4 = uVar4 + 1 & 0xff;
  if (0x18 < uVar4) {
   uVar4 = 0;
  }
  DAT_00003750 = (byte)uVar4;
  uVar3 = sub_FFF4106F(*pcVar2);
  DAT_00000a88 = (undefined1)uVar3;
 }
 sub_FFF40D3B();
 if (DAT_00000afe < 8) {
  DAT_00000afc = 1;
  return;
 }
 DAT_00000afc = 0;
 DAT_00000afe = 8;
 return;
}

