/* @@ 0xFFF12292 sub_FFF12292 | 56B | ghidra | callers(2): sub_FFF122E3, sub_FFF123AE */
char sub_FFF12292(void)
{
 char cVar1;
 char cVar2;
 if ((char)DAT_00002c38 == '\x03') {
  cVar1 = DAT_00002c9b;
 }
 else if ((char)DAT_00002c38 == '\x06') {
  cVar1 = DAT_00002c70 + DAT_00002c85;
 }
 else {
  if (((char)DAT_00002c38 == '\x04') || ((char)DAT_00002c38 == '\x05')) {
   cVar1 = DAT_00002cbe;
   cVar2 = DAT_00002ca9;
  }
  else {
   cVar1 = DAT_00002c61;
   cVar2 = DAT_00002c4c;
  }
  cVar1 = cVar2 + cVar1;
 }
 return cVar1 + '\x01';
}

/* @@ 0xFFF122CA sub_FFF122CA | 25B | ghidra | callers(1): sub_FFF11A2B */
void sub_FFF122CA(void)
{
 DAT_00008d74 = DAT_00008d74 & 0x3f;
 DAT_00008d75 = 0;
 DAT_00008d76 = 0;
 DAT_00008d78 = 0;
 return;
}

/* @@ 0xFFF122E3 sub_FFF122E3 | 64B | ghidra | callers(4): sub_FFF110E6, sub_FFF1178D, sub_FFF11F21, sub_FFF12419 */
void sub_FFF122E3(void)
{
 char cVar2;
 uint uVar1;
 DAT_00008d74 = DAT_00008d74 & 0xbf | 0x80;
 DAT_00008d75 = 0;
 cVar2 = sub_FFF10EC0();
 if (cVar2 == ']') {
  uVar1 = sub_FFF113ED();
  DAT_00008d76._0_1_ = (char)uVar1;
 }
 else {
  DAT_00008d76._0_1_ = sub_FFF12292();
 }
 if (DAT_0000c330 == '\0') {
  DAT_00008d76._1_1_ = 100;
 }
 else {
  DAT_00008d76._1_1_ = 0x32;
 }
 DAT_0000da55._1_1_ = 0;
 return;
}

/* @@ 0xFFF12323 sub_FFF12323 | 9B | ghidra | callers(3): sub_FFF110E6, sub_FFF1208F, sub_FFF121E0 */
void sub_FFF12323(void)
{
 DAT_00008d74 = DAT_00008d74 | 0x80;
 return;
}

/* @@ 0xFFF1232C sub_FFF1232C | 67B | ghidra | callers(2): sub_FFF110E6, sub_FFF11D3E */
void sub_FFF1232C(void)
{
 if (DAT_00008d75 < DAT_00008d76._0_1_) {
  if ((byte)DAT_00008d76 < (byte)DAT_0000da55) {
   DAT_0000da55._1_1_ = 0;
   DAT_00008d75 = DAT_00008d75 + 1;
   DAT_0000d5ab = DAT_0000d5ab | 0x10;
   return;
  }
 }
 else if ((DAT_00008d75 == DAT_00008d76._0_1_) && ((byte)DAT_00008d76 < (byte)DAT_0000da55)) {
  DAT_00008d74 = DAT_00008d74 | 0x40;
 }
 return;
}

/* @@ 0xFFF1236F sub_FFF1236F | 14B | ghidra | callers(3): sub_FFF110E6, sub_FFF11D3E, sub_FFF123AE */
bool sub_FFF1236F(void)
{
 return (DAT_00008d74 & 0x40) != 0;
}

/* @@ 0xFFF1237D sub_FFF1237D | 35B | ghidra | callers(1): sub_FFF11D3E */
void sub_FFF1237D(void)
{
 if (((DAT_00008d74 & 0x40) == 0) && (DAT_00008d75 != '\0')) {
  DAT_0000da55._1_1_ = 0;
  DAT_00008d75 = '\0';
 }
 return;
}

/* @@ 0xFFF123A0 sub_FFF123A0 | 12B | ghidra | callers(1): sub_FFF123AC */
undefined4 sub_FFF123A0(void)
{
 undefined4 in_R1;
 DAT_00008d74 = DAT_00008d74 | 0x40;
 DAT_00008d75 = 0xff;
 return in_R1;
}

/* @@ 0xFFF123AC sub_FFF123AC | 2B | ghidra | callers(3): sub_FFF110E6, sub_FFF11F21, sub_FFF12419 */
undefined4 sub_FFF123AC(void)
{
 undefined4 uVar1;
 uVar1 = sub_FFF123A0();
 return uVar1;
}

/* @@ 0xFFF123AE sub_FFF123AE | 83B | ghidra | callers(3): sub_FFF11420, sub_FFF26811, sub_FFF268CD */
char sub_FFF123AE(void)
{
 uint uVar1;
 bool bVar2;
 char cVar3;
 char cVar4;
 if ((DAT_00008d74 & 0x80) != 0) {
  DAT_00008d74 = DAT_00008d74 & 0x7f;
  DAT_00008d75 = '\0';
  cVar4 = sub_FFF10EC0();
  if (cVar4 == ']') {
   uVar1 = sub_FFF113ED();
   DAT_00008d76._0_1_ = (char)uVar1;
  }
  else {
   DAT_00008d76._0_1_ = sub_FFF12292();
  }
 }
 if (DAT_00008d75 == '\0') {
  cVar4 = '\0';
 }
 else {
  cVar4 = DAT_00008d75 + -1;
 }
 bVar2 = sub_FFF1236F();
 if ((bVar2) &&
  ((cVar3 = sub_FFF10EC0(), cVar3 == ']' || (cVar3 = sub_FFF11D35(), cVar3 == '\x01')))) {
  cVar4 = '\0';
 }
 return cVar4;
}

/* @@ 0xFFF12401 sub_FFF12401 | 24B | ghidra | callers(0):  */
void sub_FFF12401(void)
{
 DAT_00008d78 = 1;
 DAT_00008d79 = _DAT_00008d74;
 return;
}

/* @@ 0xFFF12419 sub_FFF12419 | 42B | ghidra | callers(0):  */
void sub_FFF12419(void)
{
 if (DAT_00008d78 == '\0') {
  sub_FFF123AC();
  return;
 }
 sub_FFF122E3();
 _DAT_00008d74 = DAT_00008d79 | 0x80000000;
 DAT_00008d78 = 0;
 return;
}

/* @@ 0xFFF12443 sub_FFF12443 | 10B | ghidra | callers(0):  */
void sub_FFF12443(void)
{
 DAT_00008d78 = 0;
 return;
}

/* @@ 0xFFF1244D sub_FFF1244D | 381B | ghidra | callers(2): sub_FFF0644B, sub_FFF1B771 */
void sub_FFF1244D(void)
{
 undefined4 *puVar1;
 undefined1 *puVar2;
 int iVar3;
 DAT_00008d86 = 0;
 DAT_00002cc2 = 0xffff;
 DAT_00008d7d = 0;
 DAT_00008d7e = 0;
 DAT_00008d7f = 0;
 DAT_00008d80 = 0;
 DAT_00008d81 = 0;
 DAT_00008d82 = 0;
 DAT_00008d83 = 0;
 DAT_00008d84 = 0;
 DAT_00008d85 = 0;
 DAT_00008d87 = 0;
 DAT_00008d88 = 0;
 DAT_00008d89 = 0;
 DAT_00008d8e = 2;
 puVar1 = &DAT_000004d0;
 for (iVar3 = 0x5c; iVar3 != 0; iVar3 = iVar3 + -1) {
  *(undefined1 *)puVar1 = 0xff;
  puVar1 = (undefined4 *)((int)puVar1 + 1);
 }
 DAT_00000474 = 0x106;
 DAT_00000478 = 0x1000000;
 DAT_0000047c = 0x2002986c;
 DAT_00000480 = 0x22000003;
 DAT_00000484 = 0x2300ff08;
 DAT_00000488 = 0x24000000;
 DAT_0000048c = 0x25000000;
 DAT_00000490 = 0x27008080;
 DAT_00000494 = 0x40005555;
 DAT_00000498 = 0x41000000;
 DAT_0000049c = 0x42000000;
 DAT_000004a0 = 0x43000000;
 DAT_000004a4 = 0x48000000;
 DAT_000004a8 = 0x49ff0600;
 DAT_000004ac = 0x4a000000;
 DAT_000004b0 = 0x4b000000;
 DAT_000004b4 = 0x4c000000;
 DAT_000004b8 = 0x4d000000;
 DAT_000004bc = 0x4e000000;
 DAT_000004c0 = 0x4f000000;
 DAT_000004c4 = 0x61000000;
 DAT_000004c8 = 0x62000000;
 DAT_000004cc = 0x6b000000;
 DAT_00008d8f = 0;
 sub_FFF13422();
 DAT_00008d8f = 1;
 puVar2 = &DAT_0000042c;
 for (iVar3 = 0x40; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar2 = 0;
  puVar2 = puVar2 + 1;
 }
 DAT_00008d91 = 0;
 DAT_00002cc6 = 0;
 DAT_00008d90 = 0;
 DAT_00002cc4 = 0;
 DAT_00008d92 = 0;
 return;
}

/* @@ 0xFFF125CA sub_FFF125CA | 15B | ghidra | callers(1): sub_FFF18C80 */
bool sub_FFF125CA(void)
{
 return ((byte)DAT_000004d4 & 4) != 0;
}

/* @@ 0xFFF125D9 sub_FFF125D9 | 34B | ghidra | callers(1): sub_FFF356D7 */
undefined4 sub_FFF125D9(void)
{
 undefined4 uVar1;
 uVar1 = 0;
 if (((DAT_000004d0._1_1_ & 0x80) != 0) &&
  (((DAT_000004dc._1_1_ == '\0' || (DAT_000004dc._1_1_ == '\x01')) &&
   (DAT_000004f0._1_1_ != '\0')))) {
  uVar1 = 1;
 }
 return uVar1;
}

/* @@ 0xFFF125FB sub_FFF125FB | 24B | ghidra | callers(2): sub_FFF41D48, sub_FFF41D65 */
undefined4 sub_FFF125FB(void)
{
 undefined4 uVar1;
 uVar1 = 0;
 if (((DAT_000004d0._1_1_ & 0x40) == 0) &&
  ((DAT_000004dc._1_1_ == '\x02' || (DAT_000004dc._1_1_ == '\x03')))) {
  uVar1 = 1;
 }
 return uVar1;
}

/* @@ 0xFFF12613 sub_FFF12613 | 24B | ghidra | callers(2): sub_FFF0EA34, sub_FFF359DB */
undefined4 sub_FFF12613(void)
{
 undefined4 uVar1;
 uVar1 = 0;
 if (((DAT_000004d0._1_1_ & 0x40) != 0) &&
  ((DAT_000004dc._2_1_ == '\x04' || (DAT_000004dc._2_1_ == '\x05')))) {
  uVar1 = 1;
 }
 return uVar1;
}

/* @@ 0xFFF1262B sub_FFF1262B | 24B | ghidra | callers(1): sub_FFF0EA34 */
undefined4 sub_FFF1262B(void)
{
 undefined4 uVar1;
 uVar1 = 0;
 if (((DAT_000004d0._1_1_ & 0x40) == 0) &&
  ((DAT_000004dc._1_1_ == '\x04' || (DAT_000004dc._1_1_ == '\x05')))) {
  uVar1 = 1;
 }
 return uVar1;
}

/* @@ 0xFFF12643 sub_FFF12643 | 32B | ghidra | callers(1): sub_FFF34BE3 */
undefined4 sub_FFF12643(void)
{
 undefined4 uVar1;
 uVar1 = 0;
 if (((DAT_000004d0._1_1_ & 0x40) != 0) &&
  ((((DAT_000004dc._2_1_ == '\f' || (DAT_000004dc._2_1_ == '\v')) || (DAT_000004dc._2_1_ == '\r')
   ) || (DAT_000004dc._2_1_ == '\x10')))) {
  uVar1 = 1;
 }
 return uVar1;
}

/* @@ 0xFFF12663 sub_FFF12663 | 14B | ghidra | callers(1): sub_FFF34C79 */
bool sub_FFF12663(void)
{
 return DAT_000004dc._2_1_ == '\r';
}

/* @@ 0xFFF12671 sub_FFF12671 | 15B | ghidra | callers(1): sub_FFF19765 */
bool sub_FFF12671(void)
{
 return ((byte)DAT_000004d0 & 4) != 0;
}

/* @@ 0xFFF12680 sub_FFF12680 | 15B | ghidra | callers(1): sub_FFF19765 */
bool sub_FFF12680(void)
{
 return (char)DAT_00000514 != '\0';
}

/* @@ 0xFFF1268F sub_FFF1268F | 2962B | ghidra | callers(5): sub_FFF1B9B1, sub_FFF1CD23, sub_FFF28C7C, sub_FFF28ED0, sub_FFF28FBC */
void sub_FFF1268F(void)
{
 if ((DAT_0000d5ab & 0x40) == 0) {
  return;
 }
 DAT_0000d5ab = DAT_0000d5ab & 0xbf;
 sub_FFF18437();
 sub_FFF18461();
 sub_FFF18649();
 DAT_00008d8a = (DAT_0000da85 & 0x10) != 0;
 DAT_00008d8b = (DAT_0000da85 & 0x40) != 0;
 DAT_00008d8c = (DAT_0000d5a8 & 0x40) == 0;
 if ((((DAT_0000d5a8 & 0x80) == 0) && ((DAT_0000d5f2 & 0xf) == 8)) && ((DAT_0000d5ac & 8) != 0)) {
  DAT_00008d8d = 1;
 }
 else {
  DAT_00008d8d = 0;
 }
 sub_FFF128B2();
 return;
}

/* @@ 0xFFF126F2 sub_FFF126F2 | 60B | ghidra | callers(1): sub_FFF06567 */
undefined4 sub_FFF126F2(void)
{
 byte bVar1;
 bVar1 = DAT_0008c029;
 DAT_0008c029 = bVar1 | 0x80;
 sub_FFF13837(0xe1000000);
 sub_FFF024A2(1);
 DAT_0000370a = 0;
 do {
  bVar1 = DAT_0008c048;
 } while ((bVar1 & 0x40) == 0);
 return 0;
}

/* @@ 0xFFF1272E sub_FFF1272E | 129B | ghidra | callers(1): sub_FFF0644B */
undefined4 sub_FFF1272E(int param_1,byte param_2)
{
 undefined1 uVar1;
 byte bVar2;
 undefined1 *puVar3;
 ushort uVar4;
 int iVar5;
 undefined4 local_18;
 uVar4 = *(ushort *)(param_1 + 1);
 puVar3 = (undefined1 *)(param_1 + 4);
 iVar5 = 0;
 do {
  if ((param_2 & 1) == 0) {
   local_18._0_2_ = 0xa000;
  }
  else {
   local_18._0_2_ = 0xa800;
  }
  uVar1 = *puVar3;
  puVar3 = puVar3 + 1;
  local_18 = CONCAT31(CONCAT21(local_18._0_2_ | uVar4 & 0x7ff,(char)iVar5),uVar1);
  iVar5 = iVar5 + 1;
  sub_FFF13837(local_18);
 } while (iVar5 < 0x100);
 DAT_0000370a = 0;
 uVar4 = 10;
 if (param_2 != 0) {
  uVar4 = 200;
 }
 sub_FFF024A2(1);
 do {
  bVar2 = DAT_0008c048;
  if ((bVar2 & 0x40) != 0) {
   return 0;
  }
 } while (DAT_0000370a < uVar4);
 return 1;
}

/* @@ 0xFFF127AF sub_FFF127AF | 20B | ghidra | callers(1): sub_FFF1268F */
byte sub_FFF127AF(byte param_1)
{
 if (param_1 == 0x32) {
  param_1 = 0x18;
 }
 else if (0x17 < param_1) {
  param_1 = param_1 + 1;
 }
 return param_1;
}

/* @@ 0xFFF127C3 sub_FFF127C3 | 90B | ghidra | callers(1): sub_FFF1268F */
undefined1 sub_FFF127C3(uint param_1,char param_2,char param_3)
{
 uint uVar1;
 undefined1 uVar2;
 uVar1 = param_1 & 0xff;
 uVar2 = (&DAT_fff98628)[uVar1];
 if ((param_3 == '\0') || (uVar1 != 9)) {
  if (uVar1 == 7) {
   if (param_2 != '\0') {
    uVar2 = 0xb;
   }
   if (DAT_0000c325 != '\0') {
    if (param_3 == '\0') {
     if ((DAT_0000d5f3 & 0x80) == 0) {
      return uVar2;
     }
     if (DAT_00008d8d != '\0') {
      return uVar2;
     }
    }
    else if ((DAT_0000aa3a & 0x10) == 0) {
     return uVar2;
    }
    uVar2 = 0xd;
   }
  }
 }
 else {
  uVar2 = 0;
 }
 return uVar2;
}

/* @@ 0xFFF1281D sub_FFF1281D | 149B | ghidra | callers(1): sub_FFF1268F */
uint sub_FFF1281D(uint param_1,char param_2)
{
 uint uVar1;
 char cVar2;
 int iVar3;
 char cVar4;
 uint uVar5;
 bool bVar6;
 undefined4 local_14;
 uVar1 = param_1 & 0xff;
 uVar5 = 4;
 cVar4 = '\x04';
 if ((uVar1 == 0) || (uVar1 == 2)) {
  uVar5 = 300;
 }
 else {
  if (uVar1 != 1) {
   if (uVar1 == 3) {
    cVar4 = '\b';
   }
   goto LAB_fff12855;
  }
  uVar5 = DAT_0000c0d3 / 5;
 }
 cVar4 = '\x04';
LAB_fff12855:
 if (param_2 != '\0') {
  cVar4 = -cVar4;
 }
 cVar2 = sub_FFF214F3('\x01');
 iVar3 = uVar5 + (int)cVar4 * (int)(char)(cVar2 + -0x80);
 bVar6 = iVar3 < 0;
 if (bVar6) {
  iVar3 = -iVar3;
 }
 if (param_2 != '\0') {
  bVar6 = !bVar6;
 }
 if (bVar6) {
  local_14._1_1_ = 0x80;
 }
 else {
  local_14._1_1_ = 0;
 }
 local_14 = CONCAT12(local_14._1_1_ | 2 - (&DAT_0000c19a)[uVar1] & 3,(short)iVar3) & 0xffff03ff;
 return local_14;
}

/* @@ 0xFFF128B2 sub_FFF128B2 | 2863B | ghidra | callers(0):  */
void sub_FFF128B2(void)
{
 uint uVar1;
 bool bVar2;
 bool bVar3;
 uint3 uVar4;
 undefined4 uVar5;
 undefined4 uVar6;
 byte bVar8;
 char cVar9;
 char cVar10;
 byte bVar11;
 byte bVar12;
 byte bVar13;
 uint uVar7;
 bool bVar14;
 uint uVar15;
 int iVar16;
 int iVar17;
 short sVar18;
 undefined1 uVar19;
 bool bVar20;
 bool bVar21;
 bool bVar22;
 bool bVar23;
 undefined4 local_44;
 ushort local_40;
 byte local_34;
 bVar8 = sub_FFF43A56();
 local_34 = sub_FFF0E49F(bVar8);
 uVar15 = (uint)(char)local_34;
 if (DAT_00008d8d != '\0') {
  uVar15 = 7;
  local_34 = 7;
 }
 cVar9 = sub_FFF0E49F(DAT_0000d5f9 & 0xf);
 bVar8 = sub_FFF0E479(uVar15);
 cVar10 = sub_FFF0E479((int)cVar9);
 bVar11 = sub_FFF127C3((int)cVar9,DAT_0000d5f9 >> 4,'\x01');
 local_44._1_3_ = (uint3)bVar11 << 0x10;
 local_44 = CONCAT13(0x22,local_44._1_3_);
 bVar12 = sub_FFF43A88();
 cVar9 = sub_FFF127C3(uVar15,bVar12,'\0');
 bVar22 = cVar9 != '\r';
 bVar12 = (DAT_0000c400 & 3) << 4;
 local_44 = CONCAT31(CONCAT21(local_44._0_2_,cVar9),bVar12);
 if (((DAT_0000d5a8 & 0x80) == 0) || ((DAT_0000d5fa & 0x80) == 0)) {
  iVar16 = (uint)*(byte *)((int)&DAT_0000c0d6 + (uint)((DAT_0000c0d0 & 0x40) != 0)) * 2;
  local_44 = CONCAT31(CONCAT21(local_44._0_2_,cVar9),
            bVar12 | ((&DAT_0000c309)[iVar16] & 3) << 2 | (&DAT_0000c30a)[iVar16] & 3);
 }
 else {
  local_44 = local_44 | 9;
 }
 DAT_00000480 = local_44;
 uVar7 = (uint)bVar8;
 bVar12 = (&LAB_fff985f2)[uVar7];
 if ((((uVar7 == 0) || (uVar7 == 1)) || (uVar7 == 2)) && (DAT_0000347e != '\0')) {
  bVar12 = bVar12 + 1;
 }
 local_40 = *(ushort *)(&LAB_fff985fa + (uint)bVar12 * 3);
 if (DAT_00008d8c == '\0') {
  local_40 = local_40 & 0xf1ff;
 }
 local_44 = 0;
 bVar20 = (local_40 & 0x800) != 0;
 if (DAT_00008d8a != '\0') {
  local_44 = 0x800000;
 }
 if ((DAT_0000da85 & 4) != 0) {
  local_44 = CONCAT31(local_44._0_3_,0x10);
 }
 if (DAT_00008d8b != '\0') {
  local_44 = local_44 | 0x400000;
 }
 if ((DAT_000089c2 & 0x40) != 0) {
  local_44 = local_44 | 0x200000;
 }
 if ((local_40 & 0x1000) != 0) {
  if ((DAT_0000c0cf & 2) == 0) {
   local_44._2_2_ = (ushort)(byte)local_44;
  }
  else {
   local_44._2_2_ = CONCAT11(0x40,(byte)local_44);
  }
 }
 if (bVar22) {
  if ((bVar20) && (bVar13 = sub_FFF1ED5E(), (bVar13 & 1) != 0)) {
   local_44 = local_44 | 0x2000;
  }
  if ((((local_40 & 0x400) != 0) && (DAT_0000c0d8 == '\x01')) && (DAT_00008d8d == '\0')) {
   local_44 = local_44 | 0x1000;
  }
 }
 if (((local_40 & 0x200) != 0) && (DAT_0000c0d8 == '\x02')) {
  local_44 = local_44 | 0x40;
 }
 if ((DAT_0000aa3a & 0x80) != 0) {
  local_44 = local_44 | 0x10000;
 }
 if ((DAT_0000aa3a & 0x40) != 0) {
  local_44 = local_44 | 0x8000;
 }
 if ((DAT_0000aa3a & 0x20) != 0) {
  local_44 = local_44 | 8;
 }
 if (DAT_000008f9 != '\0') {
  local_44 = local_44 | 0x20;
 }
 if (uVar7 == 2) {
  local_44 = local_44 | 0x800;
 }
 if ((DAT_000004d0._2_1_ & 4) != 0) {
  local_44 = local_44 | 0x400;
 }
 if (DAT_00008d80 != '\0') {
  local_44 = local_44 | 4;
 }
 if (DAT_00008d81 != '\0') {
  local_44 = local_44 | 2;
 }
 if (DAT_00008d84 != '\0') {
  local_44 = local_44 | 1;
 }
 DAT_00000474 = local_44;
 uVar7 = DAT_00000478 & 1;
 if (DAT_0000c314 == '\0') {
  local_44 = 0x1000000;
 }
 else {
  local_44 = 0x1000010;
 }
 if (((((local_40 & 0x80) != 0) && (bVar21 = sub_FFF1F38B(), bVar21)) &&
   ((DAT_0000d5f3 & 0x80) == 0)) && (DAT_00008d8d == '\0')) {
  local_44 = local_44 | 4;
 }
 uVar1 = (uint)(byte)(&DAT_fff98268)[uVar15 * 3];
 if (((&DAT_fff98269)[uVar15 * 3] != -1) &&
  ((uVar1 == 0xff || (((&DAT_0000c2f5)[uVar1] == '\x05' && ((&DAT_0000c2fa)[uVar1] == '\x05')))))
  ) {
  local_44 = local_44 | 8;
 }
 bVar21 = (local_40 & 0x100) != 0;
 if ((bVar21) && (cVar9 = sub_FFF05B29(), cVar9 != '\0')) {
  local_44 = local_44 | 2;
 }
 if (uVar7 != 0) {
  local_44 = local_44 | 1;
 }
 DAT_00000478 = local_44;
 cVar9 = sub_FFF0E487(uVar15,'\0');
 bVar13 = sub_FFF1A920(DAT_0000d5e9,(int)cVar9,(uint)(DAT_0000d5f2 >> 4));
 bVar23 = uVar15 == (byte)(&DAT_fff985f9)[(uint)bVar12 * 3];
 if (1 < bVar13) {
  bVar13 = 0;
 }
 cVar9 = sub_FFF4382A('\0');
 if (cVar9 == '\0') {
  if ((local_40 & 0x8000) != 0) {
   iVar16 = (int)DAT_00003484;
   if ((bVar13 & 1) == 0) {
    local_44._0_2_ = 0x2000;
   }
   else {
    local_44._0_2_ = 0x2080;
   }
   if (bVar23) {
    local_44._0_2_ = local_44._0_2_ | 0x40;
   }
   iVar17 = ((int)(&DAT_00001f40 +
          (uint)(iVar16 < -8000) * -8000 + (uint)(iVar16 >= -8000) * iVar16) / 0x19 &
       0x1ffU) << 9;
   local_44._0_2_ = local_44._0_2_ | (ushort)((uint)iVar17 >> 0x10);
   iVar16 = (int)DAT_00003486;
   local_44._2_2_ = (ushort)iVar17;
   local_44 = CONCAT22(local_44._0_2_,
             local_44._2_2_ |
             (ushort)((int)((uint)(8000 < iVar16) * 8000 +
                    (uint)(8000 >= iVar16) * iVar16) / 0x19) & 0x1ff);
   goto LAB_fff12c91;
  }
  if ((local_40 & 0x4000) != 0) {
   if ((bVar13 & 1) == 0) {
    uVar4 = 0x210000;
   }
   else {
    uVar4 = 0x210004;
   }
   if (bVar23) {
    uVar4 = uVar4 | 2;
   }
   cVar9 = (char)(DAT_00003488 / 0x32);
LAB_fff12c6c:
   local_44 = CONCAT31(uVar4,cVar9) & 0xffffff3f;
   local_44 = local_44 | ((int)DAT_0000348a / 5 & 0x1fffU) << 0xb;
   goto LAB_fff12c91;
  }
  if ((local_40 & 0x2000) != 0) {
   uVar4 = 0x210000;
   cVar9 = (char)((int)(DAT_00003488 - 500) / 500) + '\n';
   goto LAB_fff12c6c;
  }
 }
 else {
  local_44 = 0x21000027;
LAB_fff12c91:
  DAT_0000047c = local_44;
 }
 cVar9 = sub_FFF4382A('\0');
 bVar13 = 0xff;
 if (cVar9 == '\0') {
  bVar13 = DAT_0000d5bd;
 }
 local_44._2_2_ = (ushort)bVar13 << 8;
 local_44 = CONCAT22(0x2300,local_44._2_2_);
 cVar9 = sub_FFF05B29();
 if (cVar9 == '\0') {
  cVar9 = sub_FFF04C49((uint)bVar8,
            (uint)(byte)(&DAT_0000c17e)[(uint)bVar8 * 3 + (uint)DAT_0000d5ff]);
 }
 else {
  cVar9 = '\x04';
 }
 if ((DAT_0000d5b6 & DAT_0000d5b4) != 0) {
  DAT_00000474 = DAT_00000474 | 0x200;
 }
 if (cVar9 != '\0') {
  local_44 = CONCAT31(local_44._0_3_,cVar9 + -1) & 0xffffff0f;
  DAT_00000474 = DAT_00000474 | 0x100;
 }
 if ((((((DAT_0000c101 & 0x80) != 0) && ((DAT_0000d91f & 0x80) != 0)) ||
   ((bVar13 = sub_FFF36DC8(), bVar13 != 0 && ((DAT_0000d91f & 0x80) != 0)))) ||
   (cVar9 = sub_FFF4382A('\x01'), cVar9 != '\0')) ||
  ((DAT_0000d5b7 == '\x01' && (iVar16 = sub_FFF04B02(), iVar16 != 0)))) {
  DAT_00000474 = DAT_00000474 | 0x80;
 }
 DAT_00000484 = local_44;
 local_44._2_2_ = (ushort)DAT_0000c416 << 8;
 local_44 = CONCAT22(0x2400,local_44._2_2_);
 local_44 = CONCAT31(local_44._0_3_,DAT_0000c414);
 local_44 = CONCAT13(0x24,CONCAT12(DAT_0000c415,local_44._2_2_)) & 0xff0fffff;
 DAT_00000488 = local_44;
 if ((DAT_00000474 & 0x40) != 0) {
  uVar7 = sub_FFF1281D((uint)bVar8,uVar15 == (byte)(&DAT_fff985f9)[(uint)bVar12 * 3]);
  DAT_0000048c = uVar7 | 0x25000000;
 }
 bVar12 = sub_FFF43A28();
 if (bVar12 < 0x17) {
  if ((DAT_0000d600 & 0xc0) == 0) {
   bVar12 = DAT_0000d50a;
  }
  else {
   bVar12 = DAT_0000d50b;
  }
 }
 else if (bVar12 < 0x1c) {
  bVar12 = DAT_0000d50c;
 }
 else {
  bVar12 = DAT_0000d50d;
 }
 local_44._2_2_ = (ushort)bVar12 << 8;
 local_44 = CONCAT22(0x2700,local_44._2_2_);
 local_44 = CONCAT31(local_44._0_3_,
           (&DAT_0000d461)[(byte)(&DAT_fff873dd)[(uint)DAT_0000d5e8 * 0x10]]);
 DAT_00000490 = local_44;
 local_44 = 0x40005555;
 if (((DAT_0000d5a8 & 0x80) == 0) || ((DAT_0000d5fa & 0x80) == 0)) {
  if ((DAT_0000c0d0 & 0x40) != 0) {
   local_44._1_3_ = CONCAT12(DAT_0000c413,0x5555);
   local_44 = CONCAT13(0x40,local_44._1_3_);
  }
  uVar7 = (uint)(byte)(&DAT_fff98268)[(DAT_0000d5f9 & 0xf) * 3];
  if ((uVar7 != 0xff) && (uVar7 != 3)) {
   local_44._2_2_ =
     CONCAT11((&DAT_0000c304)[uVar7] << 4 | (&DAT_0000c2ff)[uVar7] & 0xf,(byte)local_44);
  }
 }
 uVar15 = (uint)(byte)(&DAT_fff98268)[uVar15 * 3];
 if ((uVar15 != 0xff) && ((DAT_00000478 & 8) == 0)) {
  local_44 = CONCAT31(local_44._0_3_,(&DAT_0000c2fa)[uVar15] << 4 | (&DAT_0000c2f5)[uVar15] & 0xf)
  ;
 }
 DAT_00000494 = local_44;
 if ((DAT_0000c40b & 1) == 0) {
  local_44 = 0x41000000;
 }
 else {
  local_44 = 0x41000080;
 }
 local_44 = CONCAT31(CONCAT21(local_44._0_2_,(char)((int)(DAT_0000c0d3 - 300) / 5)),
           (DAT_0000c40c & 3) << 2 | (byte)local_44 | DAT_0000c40d & 3) & 0xffff7fff;
 DAT_00000498 = local_44;
 local_44._1_3_ = (uint3)DAT_000089c0 << 0x10;
 local_44 = CONCAT13(0x42,local_44._1_3_);
 local_44 = CONCAT31(CONCAT21(local_44._0_2_,DAT_000089c1),DAT_0000d5bb);
 DAT_0000049c = local_44;
 local_44 = 0x43000000;
 if ((DAT_000089c2 & 0x20) != 0) {
  local_44._1_3_ = (uint3)DAT_000089bf << 0x10;
  local_44 = CONCAT13(0x43,local_44._1_3_);
 }
 DAT_000004a0 = local_44;
 if (DAT_000036e0 == '\0') {
  local_44._0_2_ = 0x4880;
 }
 else {
  local_44._0_2_ = 0x4800;
 }
 if ((DAT_000036e2 & 1) != 0) {
  local_44._0_2_ = local_44._0_2_ | 0x40;
 }
 local_44 = (uint)local_44._0_2_ << 0x10;
 uVar15 = local_44 | (uint)DAT_000036dd << 8;
 if (0xfc < DAT_000036dd) {
  uVar15 = local_44;
 }
 local_44 = uVar15;
 local_44 = CONCAT31(local_44._0_3_,DAT_0000c3ec);
 DAT_000004a4 = local_44;
 local_44._1_3_ = (uint3)(byte)DAT_0000376a << 0x10;
 local_44 = CONCAT13(0x49,local_44._1_3_);
 local_44 = (uint)CONCAT21(local_44._0_2_,(char)DAT_0000376c) << 8;
 DAT_000004a8 = local_44;
 local_44._1_3_ = (uint3)DAT_00008d7d << 0x10;
 local_44 = CONCAT13(0x4a,local_44._1_3_);
 local_44 = CONCAT31(CONCAT21(local_44._0_2_,DAT_00008d7e),DAT_00008d7f);
 bVar23 = false;
 DAT_000004ac = local_44;
 uVar19 = 0;
 bVar2 = false;
 bVar3 = false;
 if (DAT_00011af1 == '\x02') {
  bVar2 = true;
 }
 else if (DAT_00011af1 == '\x01') {
  bVar3 = true;
 }
 bVar14 = sub_FFF68830();
 if ((bVar14) || ((cVar9 = sub_FFF6872F(), cVar9 != '\0' && (bVar14 = sub_FFF445DE(), bVar14)))) {
  bVar23 = true;
 }
 bVar14 = sub_FFF68830();
 if (bVar14) {
  uVar19 = DAT_0000c110;
 }
 else if (((DAT_00001ab8 == '\x01') && (DAT_00001ab9 == '\x01')) ||
     ((cVar9 = sub_FFF6872F(), cVar9 != '\0' && (bVar14 = sub_FFF445DE(), bVar14)))) {
  uVar19 = 0x80;
 }
 if (bVar23) {
  local_44._0_2_ = 0x4b80;
 }
 else {
  local_44._0_2_ = 0x4b00;
 }
 if (bVar2) {
  local_44._0_2_ = local_44._0_2_ | 0x40;
 }
 if (bVar3) {
  local_44._0_2_ = local_44._0_2_ | 0x20;
 }
 local_44 = (uint)CONCAT21(local_44._0_2_,uVar19) << 8;
 DAT_000004b0 = local_44;
 if ((bVar20) && (cVar9 = sub_FFF1ED5E(), cVar9 != '\0')) {
  bVar12 = sub_FFF10D4C();
  local_44 = CONCAT31(0x4c0000,bVar12 & 0xf);
  DAT_000004b4 = local_44;
 }
 uVar19 = 0;
 if ((((((DAT_0000da85 & 0x10) != 0) && ((DAT_0000d5ea & 0x80) == 0)) && (cVar10 != '\x01')) &&
   (cVar10 != '\x06')) &&
  (((((DAT_0000d5a8 & 8) == 0 && ((DAT_00008d98 & 0x40) == 0)) && (DAT_0000c2b3 != '\0')) ||
   ((((DAT_0000aa3a & 0x20) != 0 || ((DAT_00008d98 & 0x40) != 0)) ||
   ((((DAT_0000da7f & 4) != 0 && (DAT_0000c3f7 != '\0')) ||
    ((cVar9 = sub_FFF6872F(), cVar9 != '\0' && (bVar20 = sub_FFF445DE(), bVar20)))))))))) {
  uVar19 = DAT_0000c2b4;
 }
 uVar5 = DAT_000004c4;
 local_44 = CONCAT31(0x4d0000,uVar19);
 DAT_000004b8 = local_44;
 if ((bVar21) && ((DAT_00000478 & 2) != 0)) {
  local_44 = CONCAT31(0x4e0000,(byte)((int)(DAT_0000c0d3 - 300) / 5) & 0x7f);
  DAT_000004bc = local_44;
 }
 local_44 = 0x4f000000;
 if ((DAT_00000478 & 8) != 0) {
  sVar18 = ((byte)(&DAT_0000c2e7)[(byte)(&DAT_fff98269)[(uint)local_34 * 3]] & 0x1f) << 5;
  bVar12 = (&DAT_0000c2ee)[(byte)(&DAT_fff98269)[(uint)local_34 * 3]];
  local_44 = CONCAT22(0x4f00,sVar18);
  uVar6 = local_44;
  if (bVar12 == 0x19) {
   bVar12 = 0;
  }
  local_44._3_1_ = (byte)sVar18;
  local_44._0_3_ = SUB43(uVar6,1);
  local_44 = CONCAT31(local_44._0_3_,(byte)local_44 | bVar12 & 0x1f);
 }
 DAT_000004c0 = local_44;
 cVar9 = sub_FFF4382A('\0');
 local_44._1_3_ = (int3)uVar5;
 local_44 = CONCAT13(0x61,local_44._1_3_);
 uVar6 = local_44;
 local_44._2_2_ = (ushort)uVar5;
 if ((cVar9 != '\0') || ((DAT_0000bf34 != '\0' && (DAT_0000bf36 != '\0')))) {
  local_44._1_3_ = CONCAT12(0x34,local_44._2_2_);
  local_44 = CONCAT13(0x61,local_44._1_3_);
  uVar6 = local_44;
  goto LAB_fff1335d;
 }
 uVar4 = (uint3)((uint)uVar6 >> 8);
 if ((DAT_0000d5a8 & 0x80) == 0) {
  if (bVar8 != 4) goto LAB_fff1335d;
  bVar8 = 0xff;
  uVar15 = 0xff;
  bVar20 = false;
  if (DAT_000008f9 != '\0') goto LAB_fff1335d;
  if (DAT_00008d8d == '\0') {
   if ((DAT_0000d5f1 & 0x80) == 0) {
    if ((DAT_0000c101 & 4) == 0) {
     if ((DAT_0000d5f3 & 0x7f) >> 5 == 2) {
      bVar8 = DAT_0000d5f6;
     }
     else if ((DAT_0000d5f3 & 0x7f) >> 5 == 3) {
      uVar15 = (uint)DAT_0000d5f7;
      bVar20 = (DAT_0000d5f3 & 1) != 0;
     }
    }
    else if ((DAT_0000c101 & 3) == 2) {
     uVar15 = (uint)DAT_0000c102;
    }
    else {
     bVar8 = DAT_0000c102;
    }
   }
LAB_fff1330d:
   if (bVar8 == 0xff) {
    if (uVar15 != 0xff) {
     if ((bVar22) && (DAT_00008d8d == '\0')) {
      DAT_00000474 = DAT_00000474 | 0x20000;
     }
     if (bVar20) {
      uVar4 = uVar4 | 2;
     }
     else {
      uVar4 = uVar4 & 0xfffffd;
     }
     local_44._0_2_ = (ushort)(uVar4 >> 8);
     local_44 = CONCAT22(local_44._0_2_,
               ((ushort)uVar4 & 0xfe) << 8 | (&DAT_fff8867c)[uVar15] & 0x1ff);
     uVar6 = local_44;
    }
    goto LAB_fff1335d;
   }
  }
  else {
   if ((DAT_0000d5f3 & 0x7f) >> 5 != 2) {
    if ((DAT_0000d5f3 & 0x7f) >> 5 == 3) {
     uVar15 = 0;
     bVar20 = false;
    }
    goto LAB_fff1330d;
   }
   bVar8 = 8;
  }
  bVar8 = sub_FFF127AF(bVar8);
  if ((bVar22) && (DAT_00008d8d == '\0')) {
   DAT_00000474 = DAT_00000474 | 0x40000;
  }
 }
 else {
  if (cVar10 != '\x04') goto LAB_fff1335d;
  bVar12 = 0xff;
  bVar8 = 0xff;
  bVar22 = false;
  if ((DAT_0000d5f8 & 0x80) != 0) goto LAB_fff1335d;
  uVar15 = (uint)DAT_0000d5fa;
  if ((uVar15 & 0x7f) >> 5 == 1) {
   bVar12 = DAT_0000d5fc;
  }
  else if ((uVar15 & 0x7f) >> 5 == 2) {
   bVar12 = DAT_0000d5fd;
  }
  else if ((uVar15 & 0x7f) >> 5 == 3) {
   bVar22 = (DAT_0000d5fb & 0x80) != 0;
   bVar8 = DAT_0000d5fe;
  }
  if (bVar12 == 0xff) {
   if ((bVar8 != 0xff) && (DAT_00008d84 == '\0')) {
    if (bVar11 != 0xd) {
     DAT_00000474 = DAT_00000474 | 0x80000;
    }
    if (bVar22) {
     uVar4 = uVar4 | 2;
    }
    else {
     uVar4 = uVar4 & 0xfffffd;
    }
    local_44._0_2_ = (ushort)(uVar4 >> 8);
    local_44 = CONCAT22(local_44._0_2_,
              ((ushort)uVar4 & 0xfe) << 8 | (&DAT_fff8867c)[bVar8] & 0x1ff);
    uVar6 = local_44;
   }
   goto LAB_fff1335d;
  }
  bVar8 = sub_FFF127AF(bVar12);
  if (bVar11 != 0xd) {
   DAT_00000474 = DAT_00000474 | 0x100000;
  }
 }
 local_44._1_3_ = CONCAT12(bVar8,local_44._2_2_);
 local_44 = CONCAT13(0x61,local_44._1_3_);
 uVar6 = local_44;
LAB_fff1335d:
 local_44 = uVar6;
 DAT_000004c4 = local_44;
 local_44 = 0x62000000;
 if ((((DAT_0000d5f8 & 0x80) == 0) &&
   (((cVar10 == '\x04' || (cVar10 == '\x05')) && ((DAT_00008d98 & 0x40) != 0)))) &&
  ((DAT_00008d98 & 0x20) != 0)) {
  bVar8 = 0;
  bVar22 = true;
  if ((DAT_00008d97 < 0x30) || (0x39 < DAT_00008d97)) {
   if ((DAT_00008d97 < 0x41) || (0x44 < DAT_00008d97)) {
    if (DAT_00008d97 == 0x2a) {
     bVar8 = 0xe;
    }
    else if (DAT_00008d97 == 0x23) {
     bVar8 = 0xf;
    }
    else {
     bVar22 = false;
    }
   }
   else {
    bVar8 = DAT_00008d97 - 0x37;
   }
  }
  else {
   bVar8 = DAT_00008d97 - 0x30;
  }
  local_44 = CONCAT31(0x620000,bVar8 & 0xf);
  if (bVar22) {
   local_44 = CONCAT31(0x620000,bVar8 & 0xf) | 0x10;
  }
 }
 DAT_000004c8 = local_44;
 sub_FFF13422();
 return;
}

/* @@ 0xFFF133E1 sub_FFF133E1 | 75B | ghidra | callers(2): sub_FFF13422, sub_FFF138AF */
void sub_FFF133E1(void)
{
 if (DAT_00000474 != DAT_000004d0) {
  if (((DAT_00000474 ^ DAT_000004d0) & 0xc00000) != 0) {
   DAT_00008d8e = 2;
  }
  DAT_000004d0 = DAT_00000474;
  sub_FFF13837(DAT_00000474);
  if ((DAT_000004d0 & 0x200) != 0) {
   DAT_000004d0 = DAT_000004d0 & 0xfffffdff;
   sub_FFF1967D();
   return;
  }
 }
 return;
}

/* @@ 0xFFF13422 sub_FFF13422 | 583B | ghidra | callers(3): sub_FFF1244D, sub_FFF1268F, sub_FFF3DA0B */
void sub_FFF13422(void)
{
 uint uVar1;
 uint uVar2;
 char cVar3;
 char cVar4;
 undefined4 local_c;
 sub_FFF133E1();
 if (DAT_00000478 != DAT_000004d4) {
  DAT_000004d4 = DAT_00000478;
  sub_FFF13837(DAT_00000478);
 }
 if (DAT_0000047c != DAT_000004d8) {
  DAT_000004d8 = DAT_0000047c;
  sub_FFF13837(DAT_0000047c);
 }
 if ((DAT_00000480 != DAT_000004dc) || (DAT_00008d85 != '\0')) {
  DAT_00008d85 = '\0';
  if ((DAT_00008d8b == '\0') && (DAT_00008d8f != '\0')) {
   if (DAT_00000480._1_1_ != DAT_000004dc._1_1_) {
    DAT_00008d8e = 2;
   }
  }
  if ((DAT_00008d8a == '\0') && (DAT_00008d8f != '\0')) {
   uVar1 = DAT_00000480 >> 8 & 0xff;
   uVar2 = DAT_000004dc >> 8 & 0xff;
   if (uVar1 != uVar2) {
    if (((uVar1 != 0xf) && (uVar2 != 0xf)) && ((&DAT_fff98617)[uVar1] != (&DAT_fff98617)[uVar2])
     ) {
     sub_FFF19693('\x05');
    }
    DAT_00008d8e = 2;
   }
  }
  DAT_000004dc = DAT_00000480;
  sub_FFF13837(DAT_00000480);
 }
 if (DAT_00000484 != DAT_000004e0) {
  DAT_000004e0 = DAT_00000484;
  sub_FFF13837(DAT_00000484);
 }
 if (DAT_00000488 != DAT_000004e4) {
  DAT_000004e4 = DAT_00000488;
  sub_FFF13837(DAT_00000488);
 }
 if (DAT_0000048c != DAT_000004e8) {
  DAT_000004e8 = DAT_0000048c;
  sub_FFF13837(DAT_0000048c);
 }
 if (DAT_00000490 != DAT_000004ec) {
  DAT_000004ec = DAT_00000490;
  sub_FFF13837(DAT_00000490);
 }
 if (DAT_00000494 != DAT_000004f0) {
  DAT_000004f0 = DAT_00000494;
  sub_FFF13837(DAT_00000494);
 }
 if (DAT_00000498 != DAT_000004f4) {
  DAT_000004f4 = DAT_00000498;
  sub_FFF13837(DAT_00000498);
 }
 if (DAT_0000049c != DAT_000004f8) {
  DAT_000004f8 = DAT_0000049c;
  sub_FFF13837(DAT_0000049c);
 }
 if (DAT_000004a0 != DAT_000004fc) {
  DAT_000004fc = DAT_000004a0;
  sub_FFF13837(DAT_000004a0);
 }
 if (DAT_000036e8 != '\0') {
  DAT_00000500 = DAT_000004a4;
  sub_FFF13837(DAT_000004a4);
  DAT_000036e8 = '\0';
 }
 if (DAT_000004a8 != DAT_00000504) {
  DAT_00000504 = DAT_000004a8;
  sub_FFF13837(DAT_000004a8);
 }
 if (DAT_000004ac != DAT_00000508) {
  DAT_00000508 = DAT_000004ac;
  sub_FFF13837(DAT_000004ac);
 }
 if (DAT_000004b0 != DAT_0000050c) {
  DAT_0000050c = DAT_000004b0;
  sub_FFF13837(DAT_000004b0);
 }
 if (DAT_000004b4 != DAT_00000510) {
  DAT_00000510 = DAT_000004b4;
  sub_FFF13837(DAT_000004b4);
 }
 if (DAT_000004b8 != DAT_00000514) {
  DAT_00000514 = DAT_000004b8;
  sub_FFF13837(DAT_000004b8);
 }
 if (DAT_000004bc != DAT_00000518) {
  DAT_00000518 = DAT_000004bc;
  sub_FFF13837(DAT_000004bc);
 }
 if (DAT_000004c0 != DAT_0000051c) {
  DAT_0000051c = DAT_000004c0;
  sub_FFF13837(DAT_000004c0);
 }
 if (DAT_000004c4 != DAT_00000520) {
  DAT_00000520 = DAT_000004c4;
  sub_FFF13837(DAT_000004c4);
 }
 if (DAT_000004c8 != DAT_00000524) {
  DAT_00000524 = DAT_000004c8;
  sub_FFF13837(DAT_000004c8);
 }
 if (DAT_0000d5b7 == '\x01') {
  if (((DAT_00002c14 == 0x56) || (DAT_00002c14 == 0x57)) ||
   ((DAT_00002c14 == 0x61 || (cVar3 = '\0', DAT_00002c14 == 0x67)))) {
   cVar3 = '\x01';
  }
  if ((DAT_000088f8 != 0) || (cVar3 != DAT_000088f7)) {
   DAT_00008d88 = 0;
   if ((DAT_00002c14 == 0x56) || (cVar4 = '\v', DAT_00002c14 == 0x57)) {
    cVar4 = '\x1f';
   }
   local_c = CONCAT31(0x6b0000,cVar4 << 2);
   if ((DAT_000088f8 & 1) != 0) {
    local_c = CONCAT31(0x6b0000,cVar4 << 2) | 2;
   }
   DAT_000088f8 = 0;
   DAT_000088f7 = cVar3;
   sub_FFF13837(local_c);
  }
 }
 return;
}

/* @@ 0xFFF13669 sub_FFF13669 | 3B | ghidra | callers(3): sub_FFF1366C, sub_FFF1374C, sub_FFF137C6 */
undefined4 sub_FFF13669(void)
{
 undefined4 uVar1;
 uVar1 = sub_FFF13887();
 return uVar1;
}

/* @@ 0xFFF1366C sub_FFF1366C | 224B | ghidra | callers(4): sub_FFF1CD23, sub_FFF28C7C, sub_FFF28ED0, sub_FFF28FBC */
void sub_FFF1366C(void)
{
 bool bVar1;
 uint uVar2;
 uint uVar3;
 ushort uVar4;
 char cVar5;
 byte bStack_e;
 undefined1 uStack_d;
 bVar1 = false;
 cVar5 = '\a';
 do {
  uVar3 = sub_FFF13669();
  uVar2 = uVar3 >> 0x1c;
  if (uVar2 < 0x10) {
   *(uint *)(uVar2 * 4 + 0x42c) = uVar3;
  }
  uStack_d = (undefined1)uVar3;
  bStack_e = (byte)(uVar3 >> 8);
  if (uVar2 == 1) {
   if (bStack_e != DAT_00002cc2) {
    uVar4 = 1;
    if (DAT_00002cc2 < 0x100) {
     uVar4 = bStack_e - DAT_00002cc2 & 0xff;
     uVar4 = (ushort)(9 < uVar4) * 9 + (9 >= uVar4) * uVar4;
    }
    DAT_00002cc2 = (ushort)bStack_e;
    do {
     uVar4 = uVar4 - 1 & 0xff;
     sub_FFF34B9F(uStack_d);
    } while (uVar4 != 0);
   }
LAB_fff13701:
   bVar1 = true;
  }
  else {
   if (uVar2 == 2) goto LAB_fff13701;
   if (uVar2 == 8) {
    if (DAT_0000d5b7 == '\x01') {
     DAT_00008d87 = uStack_d;
     DAT_00008d88 = (uVar3 & 0x100) != 0;
     DAT_00008d89 = (uVar3 & 0x200) != 0;
    }
    goto LAB_fff13701;
   }
  }
  if (DAT_00008d8e != '\0') {
   DAT_00008d8e = DAT_00008d8e + -1;
   cVar5 = cVar5 + '\x01';
   bVar1 = false;
  }
  cVar5 = cVar5 + -1;
  if ((cVar5 == '\0') || (bVar1)) {
   if ((DAT_000004d0._1_1_ & 0x40) == 0) {
    DAT_00000430 = DAT_00000430 & 0xfc00;
   }
   if ((DAT_000004d0._1_1_ & 0x80) == 0) {
    DAT_00000435 = 0;
   }
   return;
  }
 } while( true );
}

/* @@ 0xFFF1374C sub_FFF1374C | 122B | ghidra | callers(2): sub_FFF0644B, sub_FFF1B771 */
void sub_FFF1374C(void)
{
 uint uVar1;
 uint uVar2;
 int iVar3;
 char cVar4;
 DAT_0000046c = CONCAT13(DAT_0000046c._0_1_ & 0xf0,0x300000);
 DAT_0000046c = CONCAT22(DAT_0000046c._0_2_,0x3030);
 sub_FFF13837(0xe0000000);
 DAT_00008d86 = 1;
 iVar3 = 2;
 do {
  sub_FFF13669();
  iVar3 = iVar3 + -1;
 } while (iVar3 != 0);
 cVar4 = '\x12';
 while( true ) {
  uVar2 = sub_FFF13669();
  uVar1 = uVar2 >> 0x1c;
  if (uVar1 < 0x10) {
   *(uint *)(uVar1 * 4 + 0x42c) = uVar2;
  }
  if (uVar1 == 0xf) break;
  cVar4 = cVar4 + -1;
  if (cVar4 == '\0') {
   return;
  }
 }
 DAT_00008d86 = 2;
 DAT_0000046c = uVar2;
 return;
}

/* @@ 0xFFF137C6 sub_FFF137C6 | 113B | ghidra | callers(2): sub_FFF0644B, sub_FFF1B771 */
void sub_FFF137C6(void)
{
 uint uVar1;
 uint uVar2;
 int iVar3;
 char cVar4;
 DAT_00000470 = CONCAT13(DAT_00000470._0_1_ & 0xf0,0x300000);
 DAT_00000470 = CONCAT22(DAT_00000470._0_2_,0x3030);
 sub_FFF13837(0xe0000001);
 DAT_00008d86 = 1;
 iVar3 = 2;
 do {
  sub_FFF13669();
  iVar3 = iVar3 + -1;
 } while (iVar3 != 0);
 cVar4 = '\x12';
 while( true ) {
  uVar2 = sub_FFF13669();
  uVar1 = uVar2 >> 0x1c;
  if (uVar1 < 0x10) {
   *(uint *)(uVar1 * 4 + 0x42c) = uVar2;
  }
  if (uVar1 == 0xf) break;
  cVar4 = cVar4 + -1;
  if (cVar4 == '\0') {
   return;
  }
 }
 DAT_00000470 = uVar2;
 return;
}

/* @@ 0xFFF13837 sub_FFF13837 | 119B | ghidra | callers(7): sub_FFF126F2, sub_FFF1272E, sub_FFF133E1, sub_FFF13422, sub_FFF1374C */
void sub_FFF13837(uint param_1)
{
 byte bVar1;
 do {
  bVar1 = DAT_0008707c;
 } while ((bVar1 & 1) == 0);
 sub_FFF01F6E(3);
 bVar1 = DAT_0008c028;
 DAT_0008c028 = bVar1 & 0xfe;
 bVar1 = DAT_0008c028;
 DAT_0008c028 = bVar1 | 8;
 bVar1 = DAT_0008c028;
 DAT_0008c028 = bVar1 | 1;
 bVar1 = DAT_0008c028;
 DAT_0008c028 = bVar1 & 0xfe;
 bVar1 = DAT_0008c028;
 DAT_0008c028 = bVar1 & 0xf7;
 sub_FFF017D1(param_1);
 sub_FFF024BF(3);
 sub_FFF01F6E(1);
 sub_FFF404D4(0x3d);
 return;
}

/* @@ 0xFFF13887 sub_FFF13887 | 40B | ghidra | callers(1): sub_FFF13669 */
uint sub_FFF13887(void)
{
 byte bVar1;
 uint uVar2;
 sub_FFF01F6E(3);
 bVar1 = DAT_0008c028;
 DAT_0008c028 = bVar1 & 0xfe;
 bVar1 = DAT_0008c028;
 DAT_0008c028 = bVar1 | 0x10;
 bVar1 = DAT_0008c028;
 DAT_0008c028 = bVar1 | 1;
 bVar1 = DAT_0008c028;
 DAT_0008c028 = bVar1 & 0xfe;
 bVar1 = DAT_0008c028;
 DAT_0008c028 = bVar1 & 0xef;
 uVar2 = sub_FFF01BDD();
 return uVar2;
}

/* @@ 0xFFF138AF sub_FFF138AF | 25B | ghidra | callers(2): sub_FFF18D60, sub_FFF28FBC */
void sub_FFF138AF(uint param_1)
{
 if ((param_1 & 1) == 0) {
  DAT_00000474 = DAT_000004d0 & 0xfffffbff;
 }
 else {
  DAT_00000474 = DAT_000004d0 | 0x400;
 }
 sub_FFF133E1();
 return;
}

/* @@ 0xFFF138C8 sub_FFF138C8 | 41B | ghidra | callers(0):  */
void sub_FFF138C8(void)
{
 if ((DAT_0000d5a9 & 0x80) == 0) {
  DAT_00000478 = DAT_000004d4 & 0xfffffffe;
 }
 else {
  DAT_00000478 = DAT_000004d4 | 1;
 }
 if (DAT_00000478 == DAT_000004d4) {
  return;
 }
 DAT_000004d4 = DAT_00000478;
 sub_FFF13837(DAT_00000478);
 return;
}

/* @@ 0xFFF138F1 sub_FFF138F1 | 45B | ghidra | callers(0):  */
void sub_FFF138F1(void)
{
 DAT_000036e8 = 1;
 DAT_000036de = 1;
 DAT_0000da37._1_1_ = 0;
 DAT_000004a4 = DAT_00000500 & 0xffc000ff;
 sub_FFF13422();
 return;
}

/* @@ 0xFFF1391E sub_FFF1391E | 15B | ghidra | callers(2): sub_FFF6637D, sub_FFF68513 */
bool sub_FFF1391E(void)
{
 return (DAT_000004d0._2_1_ & 4) != 0;
}

/* @@ 0xFFF1392D sub_FFF1392D | 371B | ghidra | callers(1): sub_FFF1B771 */
void sub_FFF1392D(void)
{
 uint uVar1;
 byte bVar2;
 undefined1 *puVar3;
 int iVar4;
 bVar2 = DAT_0008240f;
 DAT_0008240f = bVar2 & 0xfe;
 uVar1 = DAT_0008201c;
 DAT_0008201c = uVar1 & 0xfffff8ff;
 uVar1 = DAT_0008201c;
 DAT_0008201c = uVar1 & 0xffff8fff | 0x1000;
 uVar1 = DAT_0008201c;
 DAT_0008201c = uVar1 & 0xfff8ffff;
 uVar1 = DAT_0008201c;
 DAT_0008201c = uVar1 & 0xf0ffffff;
 uVar1 = DAT_00082408;
 DAT_00082408 = uVar1 & 0xffffffc0 | 0x2a;
 uVar1 = DAT_00082408;
 DAT_00082408 = uVar1 & 0xfcffffff;
 bVar2 = DAT_0008240f;
 DAT_0008240f = bVar2 & 0xfe;
 bVar2 = DAT_0008240d;
 DAT_0008240d = bVar2 | 1;
 bVar2 = DAT_0008250b;
 DAT_0008250b = bVar2 | 0x40;
 bVar2 = DAT_000870c7;
 DAT_000870c7 = bVar2 & 0xfe;
 bVar2 = DAT_00087371;
 DAT_00087371 = bVar2 & 0xf8 | 3;
 bVar2 = DAT_00087218;
 DAT_00087218 = bVar2 | 0x80;
 bVar2 = DAT_00082417;
 DAT_00082417 = bVar2 & 0xfe;
 uVar1 = DAT_0008202c;
 DAT_0008202c = uVar1 & 0xfffff8ff | 0x100;
 uVar1 = DAT_0008202c;
 DAT_0008202c = uVar1 & 0xffff8fff;
 uVar1 = DAT_0008202c;
 DAT_0008202c = uVar1 & 0xfff8ffff;
 uVar1 = DAT_0008202c;
 DAT_0008202c = uVar1 & 0xf0ffffff;
 uVar1 = DAT_00082410;
 DAT_00082410 = uVar1 & 0xffffffc0 | 0x27;
 uVar1 = DAT_00082410;
 DAT_00082410 = uVar1 & 0xfcffffff;
 bVar2 = DAT_00082417;
 DAT_00082417 = bVar2 & 0xfe;
 bVar2 = DAT_00082415;
 DAT_00082415 = bVar2 | 1;
 bVar2 = DAT_0008250b;
 DAT_0008250b = bVar2 | 0x20;
 bVar2 = DAT_000870c8;
 DAT_000870c8 = bVar2 & 0xfe;
 bVar2 = DAT_00087372;
 DAT_00087372 = bVar2 & 0xf8 | 3;
 bVar2 = DAT_00087219;
 DAT_00087219 = bVar2 | 1;
 bVar2 = DAT_00088320;
 DAT_00088320 = bVar2 & 0x7f;
 bVar2 = DAT_00088320;
 DAT_00088320 = bVar2 | 0x40;
 bVar2 = DAT_00088320;
 DAT_00088320 = bVar2 & 0xbf;
 bVar2 = DAT_0008832b;
 DAT_0008832b = bVar2 & 0xfe;
 DAT_0008832a = 0xaa;
 DAT_00088326 = 9;
 bVar2 = DAT_00088322;
 DAT_00088322 = bVar2 & 0x8f | 0x20;
 bVar2 = DAT_00088330;
 DAT_00088330 = bVar2 & 0xe0 | 0x10;
 bVar2 = DAT_00088331;
 DAT_00088331 = bVar2 & 0xe0 | 7;
 bVar2 = DAT_0008c061;
 DAT_0008c061 = bVar2 | 0x10;
 bVar2 = DAT_0008c061;
 DAT_0008c061 = bVar2 | 0x20;
 DAT_00088327 = 0xe0;
 bVar2 = DAT_00088320;
 DAT_00088320 = bVar2 | 0x80;
 bVar2 = DAT_00088300;
 DAT_00088300 = bVar2 & 0x7f;
 bVar2 = DAT_00088300;
 DAT_00088300 = bVar2 | 0x40;
 bVar2 = DAT_00088300;
 DAT_00088300 = bVar2 & 0xbf;
 bVar2 = DAT_0008830b;
 DAT_0008830b = bVar2 & 0xfe;
 DAT_0008830a = 0xaa;
 DAT_00088306 = 9;
 bVar2 = DAT_00088302;
 DAT_00088302 = bVar2 & 0x8f | 0x20;
 bVar2 = DAT_00088310;
 DAT_00088310 = bVar2 & 0xe0 | 0x10;
 bVar2 = DAT_00088311;
 DAT_00088311 = bVar2 & 0xe0 | 7;
 bVar2 = DAT_00088304;
 DAT_00088304 = bVar2 | 0x10;
 bVar2 = DAT_0008c061;
 DAT_0008c061 = bVar2 | 0x40;
 bVar2 = DAT_0008c061;
 DAT_0008c061 = bVar2 | 0x80;
 DAT_00088307 = 0xe0;
 bVar2 = DAT_00088300;
 DAT_00088300 = bVar2 | 0x80;
 puVar3 = &DAT_0000d7c6;
 for (iVar4 = 0xa0; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar3 = 0;
  puVar3 = puVar3 + 1;
 }
 puVar3 = &DAT_0000d866;
 for (iVar4 = 0xa0; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar3 = 0;
  puVar3 = puVar3 + 1;
 }
 DAT_00008d93 = 0;
 return;
}

/* @@ 0xFFF13AA0 sub_FFF13AA0 | 19B | ghidra | callers(1): sub_FFF1B771 */
void sub_FFF13AA0(void)
{
 DAT_00008d94 = 0xff;
 DAT_00008d93 = 1;
 return;
}

/* @@ 0xFFF13AB3 sub_FFF13AB3 | 261B | ghidra | callers(1): sub_FFF13E1D */
void sub_FFF13AB3(void)
{
 byte bVar1;
 undefined1 *puVar2;
 undefined1 *puVar3;
 int iVar4;
 uint uVar5;
 bool bVar6;
 char local_c;
 if (DAT_00011af2 != '\0') {
  if ((uint)_DAT_0701cbb6 != (uint)_DAT_0701cbb8) {
   DAT_00011af3 = 1;
   puVar2 = &DAT_0000d7c6;
   puVar3 = (undefined1 *)((uint)_DAT_0701cbb6 * 0xa3 + 0x700ecdf);
   for (iVar4 = 0xa0; iVar4 != 0; iVar4 = iVar4 + -1) {
    *puVar2 = *puVar3;
    puVar2 = puVar2 + 1;
    puVar3 = puVar3 + 1;
   }
   iVar4 = (uint)_DAT_0701cbb6 * 0xa3;
   DAT_00008d91 = *(undefined1 *)(iVar4 + 0x700ecdc);
   DAT_00002cc6 = *(undefined2 *)(iVar4 + 0x700ecdd);
   uVar5 = _DAT_0701cbb6 + 1;
   _DAT_0701cbb6 = (ushort)uVar5;
   if ((uVar5 & 0xffff) == 0x15e) {
    _DAT_0701cbb6 = 0;
   }
   bVar1 = DAT_000870fc;
   DAT_000870fc = bVar1 & 0xfe;
   bVar1 = DAT_0008738e;
   DAT_0008738e = bVar1 & 0xf8 | 3;
   bVar1 = DAT_000871fc;
   DAT_000871fc = bVar1 & 0xfc | 2;
   bVar1 = DAT_0008721f;
   DAT_0008721f = bVar1 | 0x10;
   bVar1 = DAT_0008240f;
   DAT_0008240f = bVar1 & 0xfe;
   bVar1 = DAT_0008240e;
   DAT_0008240e = bVar1 & 0xfe;
   DAT_00082010 = 0xd7c6;
   DAT_00082014 = 0x88332;
   DAT_00082018 = 0xa0;
   bVar1 = DAT_00082517;
   DAT_00082517 = bVar1 | 0x40;
   local_c = -1;
   do {
    bVar1 = DAT_00088321;
    if ((bVar1 & 0x80) == 0) break;
    bVar6 = local_c != '\0';
    local_c = local_c + -1;
   } while (bVar6);
   bVar1 = DAT_00088321;
   DAT_00088321 = bVar1 | 2;
   local_c = -1;
   do {
    bVar1 = DAT_00088329;
    if ((bVar1 & 0x80) != 0) break;
    bVar6 = local_c != '\0';
    local_c = local_c + -1;
   } while (bVar6);
   DAT_00088332 = 0xaa;
   bVar1 = DAT_00082502;
   DAT_00082502 = bVar1 | 1;
   bVar1 = DAT_0008240f;
   DAT_0008240f = bVar1 | 1;
  }
  DAT_00011af2 = '\0';
 }
 return;
}

/* @@ 0xFFF13BB8 isr_vec_199 | 83B | ghidra | callers(1): ? */
void isr_vec_199(void)
{
 byte bVar1;
 bool bVar2;
 char local_4;
 bVar1 = DAT_000870c7;
 DAT_000870c7 = bVar1 & 0xfe;
 bVar1 = DAT_0008721f;
 DAT_0008721f = bVar1 & 0xf7;
 local_4 = -1;
 do {
  bVar1 = DAT_00088329;
  if ((bVar1 & 0x40) != 0) break;
  bVar2 = local_4 != '\0';
  local_4 = local_4 + -1;
 } while (bVar2);
 bVar1 = DAT_00088329;
 DAT_00088329 = bVar1 & 0xf7;
 bVar1 = DAT_00088321;
 DAT_00088321 = bVar1 | 8;
 local_4 = -1;
 do {
  bVar1 = DAT_00088329;
  if ((bVar1 & 8) != 0) break;
  bVar2 = local_4 != '\0';
  local_4 = local_4 + -1;
 } while (bVar2);
 bVar1 = DAT_00088329;
 DAT_00088329 = bVar1 & 0xef;
 bVar1 = DAT_00088329;
 DAT_00088329 = bVar1 & 0xf7;
 DAT_00011af3 = 0;
 return;
}

/* @@ 0xFFF13C0B sub_FFF13C0B | 184B | ghidra | callers(1): sub_FFF13E1D */
void sub_FFF13C0B(void)
{
 byte bVar1;
 undefined1 uVar2;
 bool bVar3;
 char local_c;
 if (DAT_00011af1 != '\0') {
  bVar1 = DAT_0008721e;
  DAT_0008721e = bVar1 & 0x7f;
  bVar1 = DAT_00082417;
  DAT_00082417 = bVar1 & 0xfe;
  bVar1 = DAT_00082416;
  DAT_00082416 = bVar1 & 0xfe;
  DAT_00082020 = 0x88313;
  DAT_00082024 = 0xd866;
  DAT_00082028 = 0x9d;
  bVar1 = DAT_00082517;
  DAT_00082517 = bVar1 | 0x20;
  local_c = -1;
  do {
   bVar1 = DAT_00088301;
   if ((bVar1 & 0x80) == 0) break;
   bVar3 = local_c != '\0';
   local_c = local_c + -1;
  } while (bVar3);
  bVar1 = DAT_00088301;
  DAT_00088301 = bVar1 | 2;
  local_c = -1;
  do {
   bVar1 = DAT_00088309;
   if ((bVar1 & 0x80) != 0) break;
   bVar3 = local_c != '\0';
   local_c = local_c + -1;
  } while (bVar3);
  DAT_00088312 = 0xab;
  local_c = -1;
  do {
   bVar1 = DAT_00088309;
   if ((bVar1 & 0x20) != 0) break;
   bVar3 = local_c != '\0';
   local_c = local_c + -1;
  } while (bVar3);
  uVar2 = DAT_00088313;
  bVar1 = DAT_000870c8;
  DAT_000870c8 = bVar1 & 0xfe;
  bVar1 = DAT_000870f7;
  DAT_000870f7 = bVar1 & 0xfe;
  bVar1 = DAT_00087389;
  DAT_00087389 = bVar1 & 0xf8 | 3;
  bVar1 = DAT_000871f7;
  DAT_000871f7 = bVar1 & 0xfc | 2;
  bVar1 = DAT_0008721e;
  DAT_0008721e = bVar1 | 0x80;
  bVar1 = DAT_00082502;
  DAT_00082502 = bVar1 | 1;
  bVar1 = DAT_00082417;
  DAT_00082417 = bVar1 | 1;
 }
 return;
}

/* @@ 0xFFF13CC3 isr_vec_200 | 346B | ghidra | callers(1): ? */
void isr_vec_200(void)
{
 byte bVar1;
 undefined1 uVar2;
 short sVar3;
 char cVar5;
 int iVar4;
 undefined1 *puVar6;
 undefined1 *puVar7;
 undefined2 *puVar8;
 bool bVar9;
 char local_10;
 bVar1 = DAT_000870c8;
 DAT_000870c8 = bVar1 & 0xfe;
 bVar1 = DAT_0008721e;
 DAT_0008721e = bVar1 & 0x7f;
 local_10 = -1;
 do {
  bVar1 = DAT_00088309;
  if ((bVar1 & 0x20) != 0) break;
  bVar9 = local_10 != '\0';
  local_10 = local_10 + -1;
 } while (bVar9);
 uVar2 = DAT_00088313;
 bVar1 = DAT_00088304;
 DAT_00088304 = bVar1 | 0x40;
 DAT_0000d903 = DAT_00088313;
 local_10 = -1;
 do {
  bVar1 = DAT_00088309;
  if ((bVar1 & 0x20) != 0) break;
  bVar9 = local_10 != '\0';
  local_10 = local_10 + -1;
 } while (bVar9);
 bVar1 = DAT_00088304;
 DAT_00088304 = bVar1 | 0x20;
 bVar1 = DAT_00088304;
 DAT_00088304 = bVar1 | 8;
 DAT_0000d904 = DAT_00088313;
 local_10 = -1;
 do {
  bVar1 = DAT_00088309;
  if ((bVar1 & 0x20) != 0) break;
  bVar9 = local_10 != '\0';
  local_10 = local_10 + -1;
 } while (bVar9);
 bVar1 = DAT_00088309;
 DAT_00088309 = bVar1 & 0xf7;
 bVar1 = DAT_00088301;
 DAT_00088301 = bVar1 | 8;
 DAT_0000d905 = DAT_00088313;
 bVar1 = DAT_00088304;
 DAT_00088304 = bVar1 | 8;
 bVar1 = DAT_00088304;
 DAT_00088304 = bVar1 & 0xbf;
 local_10 = -1;
 do {
  bVar1 = DAT_00088309;
  if ((bVar1 & 8) != 0) break;
  bVar9 = local_10 != '\0';
  local_10 = local_10 + -1;
 } while (bVar9);
 cVar5 = sub_FFF65F7B();
 if (cVar5 != '\0') {
  if ((DAT_00008d92 != '\0') && (DAT_0703ee2a == '\0')) {
   iVar4 = (uint)_DAT_0703ee28 * 0xa4;
   *(undefined1 *)(iVar4 + 0x701ebba) = 0;
   *(undefined1 *)(iVar4 + 0x701ebbb) = DAT_00008d90;
   sVar3 = DAT_00002cc4;
   puVar6 = &DAT_0000d866;
   *(char *)(iVar4 + 0x701ebbc) = (char)((ushort)DAT_00002cc4 >> 8);
   *(char *)(iVar4 + 0x701ebbd) = (char)sVar3;
   puVar7 = (undefined1 *)(iVar4 + 0x701ebbe);
   for (iVar4 = 0xa0; iVar4 != 0; iVar4 = iVar4 + -1) {
    *puVar7 = *puVar6;
    puVar7 = puVar7 + 1;
    puVar6 = puVar6 + 1;
   }
   _DAT_0703ee28 = _DAT_0703ee28 + 1;
   if (_DAT_0703ee28 == 0x323) {
    _DAT_0703ee28 = 0;
   }
   if (_DAT_0703ee28 == _DAT_0703ee26) {
    DAT_0703ee2a = '\x01';
   }
  }
  DAT_00002cc4 = DAT_00002cc4 + 1;
 }
 iVar4 = 0x50;
 puVar7 = &DAT_0000d866;
 puVar8 = (undefined2 *)(&DAT_0000693e + (uint)DAT_000116a6 * 0xa0);
 do {
  *puVar8 = CONCAT11(puVar7[1],*puVar7);
  puVar7 = puVar7 + 2;
  iVar4 = iVar4 + -1;
  puVar8 = puVar8 + 1;
 } while (iVar4 != 0);
 DAT_000116a6 = DAT_000116a6 + 1;
 if (0x31 < DAT_000116a6) {
  DAT_000116a6 = 0;
 }
 bVar1 = DAT_00088304;
 DAT_00088304 = bVar1 & 0xdf;
 bVar1 = DAT_00088304;
 DAT_00088304 = bVar1 & 0xf7;
 bVar1 = DAT_00088309;
 DAT_00088309 = bVar1 & 0xef;
 bVar1 = DAT_00088309;
 DAT_00088309 = bVar1 & 0xf7;
 return;
}

/* @@ 0xFFF13E1D sub_FFF13E1D | 65B | ghidra | callers(1): isr_vec_111 */
void sub_FFF13E1D(void)
{
 byte bVar1;
 bool bVar2;
 if ((DAT_00008d93 != '\0') && (DAT_0000dae6 == '\0')) {
  bVar1 = DAT_0008c048;
  bVar2 = (bVar1 & 0x40) != 0;
  if (bVar2 != (bool)DAT_00008d94) {
   sub_FFF13AB3();
   sub_FFF13C0B();
   DAT_00008d94 = bVar2;
  }
 }
 return;
}

/* @@ 0xFFF13E5E sub_FFF13E5E | 16B | ghidra | callers(4): sub_FFF6782F, sub_FFF67918, sub_FFF680B6, sub_FFF6822C */
bool sub_FFF13E5E(void)
{
 return _DAT_0701cbb6 != _DAT_0701cbb8;
}

/* @@ 0xFFF13E6E sub_FFF13E6E | 10B | ghidra | callers(5): sub_FFF6782F, sub_FFF67918, sub_FFF67A06, sub_FFF67A8A, sub_FFF67B96 */
void sub_FFF13E6E(void)
{
 DAT_00008d91 = 0;
 return;
}

/* @@ 0xFFF13E78 sub_FFF13E78 | 10B | ghidra | callers(5): sub_FFF6782F, sub_FFF67918, sub_FFF67A06, sub_FFF67A8A, sub_FFF67B96 */
void sub_FFF13E78(void)
{
 DAT_00002cc6 = 0;
 return;
}

/* @@ 0xFFF13E82 sub_FFF13E82 | 10B | ghidra | callers(1): sub_FFF66E0D */
void sub_FFF13E82(void)
{
 DAT_00002cc4 = 0;
 return;
}

/* @@ 0xFFF13E8C sub_FFF13E8C | 9B | ghidra | callers(1): sub_FFF68448 */
undefined1 sub_FFF13E8C(void)
{
 return DAT_00008d91;
}

/* @@ 0xFFF13E95 sub_FFF13E95 | 9B | ghidra | callers(1): sub_FFF68448 */
undefined2 sub_FFF13E95(void)
{
 return DAT_00002cc6;
}

/* @@ 0xFFF13E9E sub_FFF13E9E | 42B | ghidra | callers(0):  */
void sub_FFF13E9E(char param_1)
{
 if (param_1 != DAT_00008d90) {
  DAT_00002cc4 = 0;
  DAT_00008d90 = param_1;
 }
 return;
}

/* @@ 0xFFF13EC8 sub_FFF13EC8 | 9B | ghidra | callers(1): sub_FFF66E20 */
undefined2 sub_FFF13EC8(void)
{
 return DAT_00002cc4;
}

/* @@ 0xFFF13ED1 sub_FFF13ED1 | 43B | ghidra | callers(0):  */
void sub_FFF13ED1(char param_1)
{
 if (param_1 == '\0') {
  _DAT_0701cbb6 = 0;
  DAT_00011af2 = 0;
 }
 return;
}

/* @@ 0xFFF13EFC sub_FFF13EFC | 9B | ghidra | callers(0):  */
void sub_FFF13EFC(undefined1 param_1)
{
 DAT_00008d92 = param_1;
 return;
}

/* @@ 0xFFF13F05 sub_FFF13F05 | 36B | ghidra | callers(1): sub_FFF40970 */
uint sub_FFF13F05(uint param_1)
{
 uint uVar1;
 int iVar2;
 uint uVar3;
 uVar1 = (param_1 & 0x1ff) + 0x800;
 iVar2 = 0xc;
 uVar3 = uVar1;
 do {
  if ((uVar3 & 0x800) != 0) {
   uVar3 = uVar3 ^ 0xc75;
  }
  uVar3 = uVar3 << 1;
  iVar2 = iVar2 + -1;
 } while (iVar2 != 0);
 return (uVar3 & 0xfff) << 0xb | uVar1;
}

/* @@ 0xFFF13F29 sub_FFF13F29 | 31B | ghidra | callers(1): sub_FFF1C774 */
void sub_FFF13F29(void)
{
 undefined1 *puVar1;
 int iVar2;
 undefined1 *puVar3;
 int iVar4;
 iVar4 = 0x11;
 puVar3 = &DAT_0000bf37;
 do {
  puVar1 = puVar3;
  for (iVar2 = 0x18; iVar2 != 0; iVar2 = iVar2 + -1) {
   *puVar1 = 0xff;
   puVar1 = puVar1 + 1;
  }
  puVar3 = puVar3 + 0x18;
  iVar4 = iVar4 + -1;
 } while (iVar4 != 0);
 return;
}

/* @@ 0xFFF13F48 sub_FFF13F48 | 24B | ghidra | callers(1): sub_FFF1C774 */
void sub_FFF13F48(char param_1)
{
 if (param_1 == '\0') {
  DAT_0000c10c = 0;
 }
 DAT_0000c10d = 0;
 return;
}

/* @@ 0xFFF13F60 sub_FFF13F60 | 35B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF13F60(void)
{
 undefined1 *puVar1;
 undefined1 *puVar2;
 int iVar3;
 DAT_00008d98 = 0;
 DAT_00008d97 = 0x30;
 puVar2 = &DAT_0000d5f8;
 puVar1 = &DAT_00008db1;
 for (iVar3 = 7; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = puVar2 + 1;
 }
 return;
}

/* @@ 0xFFF13F83 sub_FFF13F83 | 16B | ghidra | callers(1): sub_FFF14059 */
undefined1 * sub_FFF13F83(uint param_1)
{
 return &DAT_0000bf37 + ((param_1 & 0xff) - 1) * 0x18;
}

/* @@ 0xFFF13F93 sub_FFF13F93 | 198B | ghidra | callers(3): sub_FFF14302, sub_FFF14307, sub_FFF2D46A */
bool sub_FFF13F93(char param_1)
{
 char cVar3;
 int iVar1;
 bool bVar4;
 undefined1 *puVar2;
 undefined1 *puVar5;
 sub_FFF3F6B0();
 cVar3 = sub_FFF0E479(DAT_0000d5f9 & 0xf);
 if (((cVar3 == '\x04') || (cVar3 == '\x05')) && (iVar1 = sub_FFF0E697(), iVar1 != 1)) {
  bVar4 = sub_FFF14059(param_1);
  if ((bVar4) && (param_1 == '\0')) {
   DAT_0000052c = &DAT_00008d99;
   DAT_00008d95 = 0;
   DAT_00008d97 = DAT_00008d99;
   puVar5 = &DAT_0000d5f8;
   puVar2 = &DAT_00008db1;
   for (iVar1 = 7; iVar1 != 0; iVar1 = iVar1 + -1) {
    *puVar2 = *puVar5;
    puVar2 = puVar2 + 1;
    puVar5 = puVar5 + 1;
   }
   DAT_00008d98 = DAT_00008d98 & 0xdf | 0xc0;
   DAT_00002cc8 = 100;
   iVar1 = sub_FFF3F752(DAT_0000d5e8);
   DAT_00002cc8 = DAT_00002cc8 +
          (ushort)*(byte *)((int)&PTR_DAT_fff98654 + (uint)(byte)(&DAT_0000c2ba)[iVar1]);
   DAT_0000da3d._0_1_ = 0;
   DAT_0000d5ab = DAT_0000d5ab | 0x50;
  }
 }
 else {
  bVar4 = false;
 }
 return bVar4;
}

/* @@ 0xFFF14059 sub_FFF14059 | 80B | ghidra | callers(1): sub_FFF13F93 */
bool sub_FFF14059(char param_1)
{
 undefined1 *puVar1;
 char *pcVar2;
 undefined1 *puVar3;
 uint uVar4;
 uint uVar5;
 uVar5 = 0x18;
 puVar1 = sub_FFF13F83((uint)DAT_0000c10c);
 pcVar2 = puVar1 + 0x17;
 do {
  if (*pcVar2 != -1) break;
  uVar5 = uVar5 - 1 & 0xff;
  pcVar2 = pcVar2 + -1;
 } while (uVar5 != 0);
 if ((uVar5 != 0) && (param_1 == '\0')) {
  puVar3 = &DAT_00008d99;
  for (uVar4 = uVar5; uVar4 != 0; uVar4 = uVar4 - 1) {
   *puVar3 = *puVar1;
   puVar3 = puVar3 + 1;
   puVar1 = puVar1 + 1;
  }
  DAT_00008d96 = (undefined1)uVar5;
 }
 return uVar5 != 0;
}

/* @@ 0xFFF140A9 sub_FFF140A9 | 32B | ghidra | callers(17): sub_FFF140C9, sub_FFF1CD23, sub_FFF21A70, sub_FFF222FA, sub_FFF2237E */
void sub_FFF140A9(void)
{
 if ((DAT_00008d98 & 0x80) != 0) {
  DAT_00008d98 = DAT_00008d98 & 0x3f;
  DAT_0000d5ab = DAT_0000d5ab | 0x50;
 }
 return;
}

/* @@ 0xFFF140C9 sub_FFF140C9 | 203B | ghidra | callers(1): sub_FFF28C7C */
void sub_FFF140C9(void)
{
 int iVar1;
 if (((DAT_00008d98 & 0x80) == 0) || ((DAT_00008d98 & 0x40) == 0)) {
  return;
 }
 iVar1 = sub_FFF0E697();
 if ((iVar1 == 1) ||
  (((DAT_00008db2 & 0xf) != (DAT_0000d5f9 & 0xf) ||
   (((DAT_00008db3 & 0x80) != 0) != ((DAT_0000d5fa & 0x80) != 0))))) {
LAB_fff14190:
  sub_FFF140A9();
  return;
 }
 if (DAT_0000da3d._0_1_ < DAT_00002cc8) {
  return;
 }
 DAT_00008d98 = DAT_00008d98 ^ 0x20;
 DAT_0000da3d._0_1_ = 0;
 if ((DAT_00008d98 & 0x20) == 0) {
  DAT_00008d95 = DAT_00008d95 + '\x01';
  DAT_0000052c = DAT_0000052c + 1;
  if (DAT_00008d95 != DAT_00008d96) {
   DAT_00008d97 = *DAT_0000052c;
  }
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
 }
 else if (DAT_00008d96 == DAT_00008d95) {
  DAT_0000d5ab = DAT_0000d5ab | 0x40;
  goto LAB_fff14190;
 }
 DAT_0000d5ab = DAT_0000d5ab | 0x40;
 DAT_00002cc8 = *(undefined2 *)(&DAT_fff8874c + (uint)DAT_0000c40f * 2);
 return;
}

/* @@ 0xFFF14194 sub_FFF14194 | 56B | ghidra | callers(3): sub_FFF14BFD, sub_FFF2E6C3, sub_FFF329EA */
void sub_FFF14194(char *param_1,byte *param_2,uint param_3)
{
 byte bVar1;
 char cVar2;
 int iVar3;
 iVar3 = 0;
 do {
  if ((int)(param_3 & 0xff) <= iVar3) {
   return;
  }
  bVar1 = *param_2;
  if (bVar1 < 10) {
   cVar2 = bVar1 + 0x30;
LAB_fff141ab:
   *param_1 = cVar2;
  }
  else {
   if (bVar1 < 0xe) {
    cVar2 = bVar1 + 0x37;
    goto LAB_fff141ab;
   }
   if (bVar1 == 0xe) {
    *param_1 = '*';
   }
   else if (bVar1 == 0xf) {
    *param_1 = '#';
   }
   else {
    *param_1 = ' ';
   }
  }
  iVar3 = iVar3 + 1;
  param_1 = param_1 + 1;
  param_2 = param_2 + 1;
 } while( true );
}

/* @@ 0xFFF141CC sub_FFF141CC | 71B | ghidra | callers(0):  */
void sub_FFF141CC(char *param_1,byte *param_2,uint param_3)
{
 byte bVar1;
 char cVar2;
 int iVar3;
 iVar3 = 0;
 do {
  if ((int)(param_3 & 0xff) <= iVar3) {
   return;
  }
  bVar1 = *param_2;
  if ((bVar1 < 0x30) || (0x39 < bVar1)) {
   if ((0x40 < bVar1) && (bVar1 < 0x45)) {
    cVar2 = bVar1 - 0x37;
    goto LAB_fff141f0;
   }
   if (bVar1 == 0x2a) {
    *param_1 = '\x0e';
   }
   else if (bVar1 == 0x23) {
    *param_1 = '\x0f';
   }
   else {
    *param_1 = -1;
   }
  }
  else {
   cVar2 = bVar1 - 0x30;
LAB_fff141f0:
   *param_1 = cVar2;
  }
  iVar3 = iVar3 + 1;
  param_1 = param_1 + 1;
  param_2 = param_2 + 1;
 } while( true );
}

/* @@ 0xFFF14213 sub_FFF14213 | 19B | ghidra | callers(2): sub_FFF14226, sub_FFF14278 */
bool sub_FFF14213(char *param_1)
{
 int iVar1;
 iVar1 = sub_FFF7B5FB(param_1,&DAT_fff9865a,0x18);
 return iVar1 == 0;
}

/* @@ 0xFFF14226 sub_FFF14226 | 54B | ghidra | callers(1): sub_FFF37C90 */
char sub_FFF14226(void)
{
 bool bVar1;
 char cVar2;
 cVar2 = 'f';
 if ((DAT_0000c10c != 0) &&
  (bVar1 = sub_FFF14213(&DAT_0000bf37 + (DAT_0000c10c - 1) * 0x18), !bVar1)) {
  cVar2 = DAT_0000c10c + 0x55;
 }
 return cVar2;
}

