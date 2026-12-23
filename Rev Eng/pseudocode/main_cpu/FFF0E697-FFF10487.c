/* @@ 0xFFF0E697 sub_FFF0E697 | 59B | ghidra | callers(10): sub_FFF09ECD, sub_FFF13F93, sub_FFF140C9, sub_FFF1EF1E, sub_FFF1EFB1 */
undefined4 sub_FFF0E697(void)
{
 int iVar1;
 char cVar2;
 undefined4 uVar3;
 iVar1 = sub_FFF0E62F();
 uVar3 = 1;
 if ((((iVar1 == 0) && (DAT_0000c2c0 == '\0')) && (cVar2 = sub_FFF435AA(), cVar2 == '\0')) &&
  ((DAT_0000da87 != '\x02' && ((DAT_0000e9e6 & 0x80) == 0)))) {
  uVar3 = 0;
 }
 return uVar3;
}

/* @@ 0xFFF0E6D2 sub_FFF0E6D2 | 12B | ghidra | callers(1): sub_FFF44643 */
bool sub_FFF0E6D2(void)
{
 return (DAT_0000e9e1 & 0x80) != 0;
}

/* @@ 0xFFF0E6DE sub_FFF0E6DE | 33B | ghidra | callers(1): sub_FFF0E75E */
void sub_FFF0E6DE(undefined1 param_1)
{
 DAT_00000edd = 0;
 DAT_00000ee0 = 0;
 DAT_00000ee4 = 0;
 DAT_00000ee8 = 0;
 DAT_00000edc = param_1;
 sub_FFF52B27('\x02','\x01');
 return;
}

/* @@ 0xFFF0E6FF sub_FFF0E6FF | 85B | ghidra | callers(1): sub_FFF1C774 */
void sub_FFF0E6FF(char param_1)
{
 char *pcVar1;
 int iVar2;
 char *pcVar3;
 int iVar4;
 int iVar5;
 int iVar6;
 DAT_0000c10f = DAT_0000c10f & 0x83 | 4;
 DAT_0000c10e = 8;
 if (param_1 == '\0') {
  iVar5 = 0;
  iVar4 = 0;
  iVar6 = 8;
  do {
   pcVar3 = &DAT_0000d18e + iVar4;
   pcVar1 = pcVar3;
   for (iVar2 = 0x46; iVar2 != 0; iVar2 = iVar2 + -1) {
    *pcVar1 = ' ';
    pcVar1 = pcVar1 + 1;
   }
   iVar4 = iVar4 + 0x46;
   sub_FFF1AB07(pcVar3,*(char **)((int)&PTR_aDeIcomIcomK_fff7ddf4 + iVar5));
   iVar5 = iVar5 + 4;
   iVar6 = iVar6 + -1;
  } while (iVar6 != 0);
 }
 return;
}

/* @@ 0xFFF0E754 sub_FFF0E754 | 10B | ghidra | callers(1): sub_FFF0EA34 */
void sub_FFF0E754(void)
{
 DAT_00008cf7 = DAT_00008cf6;
 return;
}

/* @@ 0xFFF0E75E sub_FFF0E75E | 118B | ghidra | callers(1): sub_FFF0EA34 */
void sub_FFF0E75E(void)
{
 uint uVar1;
 uint uVar2;
 char local_c [4];
 uVar1 = (uint)DAT_00008cf6;
 uVar2 = (uint)DAT_00008cf7;
 if (0xf < uVar1) {
  uVar1 = 0;
 }
 if (0xf < uVar2) {
  uVar2 = 0;
 }
 if (uVar1 != uVar2) {
  do {
   local_c[0] = (&DAT_00008ce6)[uVar2];
   sub_FFF0E82C(0,local_c[0]);
   if ((local_c[0] != '\0') && (sub_FFF0E6DE(local_c[0]), DAT_0000c430 != '\0')) {
    sub_FFF6FF4C();
    sub_FFF6CDD5(local_c,1,1);
   }
   uVar2 = uVar2 + 1 & 0xff;
   if (0xf < uVar2) {
    uVar2 = 0;
   }
  } while (uVar1 != uVar2);
  DAT_00008cf7 = (byte)uVar2;
 }
 return;
}

/* @@ 0xFFF0E7D4 sub_FFF0E7D4 | 88B | ghidra | callers(2): sub_FFF0E9E5, sub_FFF23204 */
void sub_FFF0E7D4(void)
{
 int iVar1;
 undefined1 *puVar2;
 iVar1 = 0xb0;
 puVar2 = &DAT_00008c29;
 do {
  *puVar2 = 0x20;
  iVar1 = iVar1 + -1;
  puVar2 = puVar2 + 1;
 } while (iVar1 != 0);
 DAT_00008d0e = 0;
 DAT_00008d0f = 0;
 DAT_00008cdb = 0;
 DAT_00008cdc = 0;
 DAT_00008cdd = 0;
 DAT_00008cda = DAT_00008cda & 0xbf;
 DAT_00008cde = 0;
 DAT_00008cdf = 0;
 return;
}

/* @@ 0xFFF0E82C sub_FFF0E82C | 350B | ghidra | callers(3): sub_FFF0E75E, sub_FFF0E9BD, sub_FFF0EC95 */
void sub_FFF0E82C(uint param_1,char param_2)
{
 undefined1 *puVar1;
 int iVar2;
 uint uVar3;
 uint uVar4;
 undefined2 auStack_1c [2];
 if ((DAT_00008cda & 0x40) != 0) {
  return;
 }
 if (DAT_0000c405 == '\0') {
  if (param_2 == '\r') {
   param_2 = '\n';
   goto LAB_fff0e86c;
  }
  if ((param_2 == '\n') && (DAT_00008cde != '\0')) goto LAB_fff0e886;
LAB_fff0e888:
  DAT_00008cde = 0;
 }
 else {
  if (param_2 != '\r') {
   if ((param_2 == '\n') && (DAT_00008cde == '\0')) {
LAB_fff0e886:
    param_2 = '\0';
   }
   goto LAB_fff0e888;
  }
  param_2 = '\0';
LAB_fff0e86c:
  DAT_00008cde = 1;
 }
 if (param_2 == '\0') {
  return;
 }
 uVar3 = (uint)DAT_00008cdb;
 uVar4 = (uint)DAT_00008cdc;
 if ((DAT_00008d0e == '\0') && (param_2 == '\n')) {
  if (DAT_00008d0f == '\0') {
   uVar3 = 0x16;
   DAT_00008d0f = '\x01';
  }
 }
 else if ((0x15 < uVar3) || ((DAT_00008d0e != '\0' && (uVar3 != 0)))) {
  uVar4 = uVar4 + 1 & 0xff;
  uVar3 = 0;
  if (uVar4 < 8) {
   if (DAT_00008cdd == '\0') goto LAB_fff0e90f;
  }
  else {
   DAT_00008cdd = '\x01';
   uVar4 = 0;
  }
  puVar1 = &DAT_00008c29 + uVar4 * 0x16;
  for (iVar2 = 0x16; iVar2 != 0; iVar2 = iVar2 + -1) {
   *puVar1 = 0x20;
   puVar1 = puVar1 + 1;
  }
 }
LAB_fff0e90f:
 if (DAT_00008d0e != '\0') {
  auStack_1c[0] = 0x5254;
  (&DAT_00008c29)[uVar4 * 0x16 + uVar3] = 0xff;
  uVar3 = uVar3 + 1 & 0xff;
  (&DAT_00008c29)[uVar4 * 0x16 + uVar3] = *(undefined1 *)((int)auStack_1c + (param_1 & 0xff));
  uVar3 = uVar3 + 1;
  DAT_00008d0f = '\x01';
  DAT_00008d0e = '\0';
 }
 DAT_00008cdb = (byte)uVar3;
 if (param_2 != '\n') {
  (&DAT_00008c29)[uVar4 * 0x16 + (uVar3 & 0xff)] = param_2;
  DAT_00008cdb = DAT_00008cdb + '\x01';
  DAT_00008d0f = '\0';
 }
 DAT_00008cdc = (byte)uVar4;
 iVar2 = sub_FFF0EF02();
 if (iVar2 == 0x12) {
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
 }
 return;
}

/* @@ 0xFFF0E98A sub_FFF0E98A | 51B | ghidra | callers(1): sub_FFF27510 */
uint sub_FFF0E98A(void)
{
 uint uVar1;
 char cVar2;
 if ((DAT_0000c0dd & 0x80) == 0) {
  cVar2 = '\x02';
 }
 else {
  cVar2 = '\b';
 }
 uVar1 = (uint)(char)((DAT_00008cdc - cVar2) + '\x01');
 if (((int)uVar1 < 0) && (uVar1 = uVar1 + 8, DAT_00008cdd == '\0')) {
  uVar1 = 0;
 }
 return uVar1 & 0xff;
}

/* @@ 0xFFF0E9BD sub_FFF0E9BD | 40B | ghidra | callers(1): sub_FFF0E9E5 | strings: * RTTY Encode/Decode *
45bps BAUDOT
Ma */
void sub_FFF0E9BD(void)
{
 char cVar1;
 char cVar2;
 char *pcVar3;
 pcVar3 = "* RTTY Encode/Decode *\r\n45bps BAUDOT\r\nMark/Shift=2125/170\r\n";
 cVar2 = '<';
 do {
  cVar1 = *pcVar3;
  pcVar3 = pcVar3 + 1;
  cVar2 = cVar2 + -1;
  sub_FFF0E82C(0xff,cVar1);
 } while (cVar2 != '\0');
 DAT_00008d0e = 1;
 return;
}

/* @@ 0xFFF0E9E5 sub_FFF0E9E5 | 61B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF0E9E5(void)
{
 sub_FFF0EF25();
 DAT_00008cda = DAT_00008cda & 0xbf;
 sub_FFF0E7D4();
 sub_FFF0E9BD();
 DAT_00008ce4 = 0x10;
 DAT_00008ce5 = 0;
 sub_FFF0F17D();
 DAT_00008ce0 = DAT_00008ce0 & 0x7f;
 DAT_00008ce1 = 0;
 DAT_00008d0c = 0;
 sub_FFF0EC01();
 return;
}

/* @@ 0xFFF0EA22 sub_FFF0EA22 | 9B | ghidra | callers(0):  */
undefined1 sub_FFF0EA22(void)
{
 return DAT_00008cf8;
}

/* @@ 0xFFF0EA2B sub_FFF0EA2B | 9B | ghidra | callers(1): sub_FFF18F4B */
undefined1 sub_FFF0EA2B(void)
{
 return DAT_00008cf9;
}

/* @@ 0xFFF0EA34 sub_FFF0EA34 | 336B | ghidra | callers(1): sub_FFF0EB84 */
void sub_FFF0EA34(void)
{
 byte bVar1;
 int iVar2;
 uint uVar3;
 char cVar4;
 char cVar5;
 bVar1 = DAT_00008d07;
 iVar2 = sub_FFF0EF02();
 cVar5 = '\0';
 if ((((((iVar2 != 0x12) || (DAT_000008f9 != '\0')) || ((DAT_0000da85 & 0x40) == 0)) ||
   ((iVar2 = sub_FFF12613(), iVar2 == 0 || (DAT_0000b1c9 != '\0')))) ||
   ((DAT_00008cf9 != '\0' || (cVar4 = '\x01', (bVar1 & 3) == 0)))) &&
  (((cVar4 = '\0', ((byte)DAT_0000da7a & 1) != 0 && (iVar2 = sub_FFF1262B(), iVar2 != 0)) &&
   ((bVar1 & 5) != 0)))) {
  cVar5 = '\x01';
 }
 if (cVar4 != DAT_00008cf8) {
  DAT_00008cf8 = cVar4;
  if (cVar4 == '\0') {
   sub_FFF0EFF6();
  }
  else {
   sub_FFF0EF8E(2,sub_FFF0F141);
   sub_FFF0E754();
   sub_FFF0F173();
   DAT_00008cde = 0;
   DAT_00008cdf = 0;
  }
 }
 if (cVar5 != DAT_00008cf9) {
  DAT_00008cf9 = cVar5;
  if (cVar5 == '\0') {
   sub_FFF0EFF6();
  }
  else {
   DAT_0000aa3a = DAT_0000aa3a & 0xbf;
   DAT_0000d5ab = DAT_0000d5ab | 0x40;
   sub_FFF0EF8E(4,sub_FFF0F15C);
  }
 }
 if (DAT_00008cf8 == '\0') {
  return;
 }
 sub_FFF0E75E();
 if ((DAT_00008cff & 0x80) == 0) {
  return;
 }
 if ((DAT_00008cff & 0x40) == 0) {
  uVar3 = (uint)DAT_00008cfe;
  if (uVar3 == 0x1f) {
   DAT_00008d00 = 0;
  }
  else {
   if (uVar3 != 0x1b) {
    cVar5 = *(char *)((int)&PTR_DAT_fff983d6 + uVar3 * 2 + (uint)DAT_00008d00);
    if ((cVar5 == ' ') && (DAT_0000c404 != '\0')) {
     DAT_00008d00 = 0;
    }
    goto LAB_fff0eb61;
   }
   DAT_00008d00 = 1;
  }
 }
 cVar5 = '\0';
LAB_fff0eb61:
 if (cVar5 == '\0') {
  DAT_00008cff = DAT_00008cff & 0x7f;
  return;
 }
 uVar3 = (uint)DAT_00008cf6;
 if (0x10 < uVar3) {
  uVar3 = 0;
 }
 DAT_00008cff = DAT_00008cff & 0x7f;
 (&DAT_00008ce6)[uVar3] = cVar5;
 DAT_00008cf6 = (char)uVar3 + 1U & 0xf;
 return;
}

/* @@ 0xFFF0EB84 sub_FFF0EB84 | 112B | ghidra | callers(1): sub_FFF28C7C */
void sub_FFF0EB84(void)
{
 if ((uint)DAT_0000c10e != (uint)DAT_00008ce4) {
  DAT_00008ce4 = DAT_0000c10e;
  sub_FFF39AFE(*(undefined2 *)(&DAT_fff8865c + (uint)DAT_0000c10e * 2));
 }
 if (DAT_00008ce5 != '\0') {
  DAT_0000d5ab = DAT_0000d5ab | 0x40;
  DAT_00008ce5 = '\0';
 }
 sub_FFF0EA34();
 if (DAT_00008d02 != '\0') {
  if (DAT_00008d03 != '\0') {
   DAT_00008cda = DAT_00008cda | 0x20;
   DAT_00008d03 = 0;
   return;
  }
  if ((DAT_00008cda & 0x20) == 0) {
   DAT_00008d01 = DAT_00008cd9;
   DAT_00008d02 = '\0';
  }
 }
 return;
}

/* @@ 0xFFF0EBF4 sub_FFF0EBF4 | 13B | ghidra | callers(2): sub_FFF1CD23, sub_FFF28FBC */
void sub_FFF0EBF4(void)
{
 sub_FFF0EFF6();
 _DAT_00008cf8 = 0;
 return;
}

/* @@ 0xFFF0EC01 sub_FFF0EC01 | 10B | ghidra | callers(2): sub_FFF0E9E5, sub_FFF0EC95 */
void sub_FFF0EC01(void)
{
 DAT_00008d56 = 0;
 return;
}

/* @@ 0xFFF0EC0B sub_FFF0EC0B | 32B | ghidra | callers(2): sub_FFF0F1D8, sub_FFF0F289 */
void sub_FFF0EC0B(undefined1 *param_1,byte param_2)
{
 undefined1 *puVar1;
 uint uVar2;
 puVar1 = &DAT_00008d10;
 for (uVar2 = (uint)param_2; uVar2 != 0; uVar2 = uVar2 - 1) {
  *puVar1 = *param_1;
  puVar1 = puVar1 + 1;
  param_1 = param_1 + 1;
 }
 DAT_00008d56._0_1_ = param_2;
 DAT_00008d56._1_1_ = 0;
 return;
}

/* @@ 0xFFF0EC2B sub_FFF0EC2B | 22B | ghidra | callers(1): sub_FFF0EC95 */
undefined1 sub_FFF0EC2B(void)
{
 uint uVar1;
 uVar1 = (uint)(byte)DAT_00008d56;
 DAT_00008d56._1_1_ = (byte)DAT_00008d56 + 1;
 return (&DAT_00008d10)[uVar1];
}

/* @@ 0xFFF0EC41 sub_FFF0EC41 | 20B | ghidra | callers(2): sub_FFF0F26C, sub_FFF0F289 */
void sub_FFF0EC41(void)
{
 if ((DAT_00008ce1 == 0) || (2 < DAT_00008ce1)) {
  DAT_00008ce0 = DAT_00008ce0 & 0xbf | 0x80;
 }
 return;
}

/* @@ 0xFFF0EC55 sub_FFF0EC55 | 31B | ghidra | callers(1): sub_FFF0EC95 */
void sub_FFF0EC55(undefined1 param_1)
{
 (&DAT_00008d08)[DAT_00008d0c._0_1_] = param_1;
 DAT_00008d0c._0_1_ = DAT_00008d0c._0_1_ + 1;
 if (3 < DAT_00008d0c._0_1_) {
  DAT_00008d0c._0_1_ = 0;
 }
 return;
}

/* @@ 0xFFF0EC74 sub_FFF0EC74 | 33B | ghidra | callers(1): sub_FFF0EC95 */
undefined1 sub_FFF0EC74(void)
{
 uint uVar1;
 uVar1 = (uint)(byte)DAT_00008d0c;
 DAT_00008d0c._1_1_ = (byte)DAT_00008d0c + 1;
 if (3 < (byte)DAT_00008d0c) {
  DAT_00008d0c._1_1_ = 0;
 }
 return (&DAT_00008d08)[uVar1];
}

/* @@ 0xFFF0EC95 sub_FFF0EC95 | 621B | ghidra | callers(1): sub_FFF28C7C */
void sub_FFF0EC95(void)
{
 char cVar1;
 char cVar4;
 byte bVar5;
 undefined1 uVar6;
 uint uVar2;
 byte bVar7;
 int iVar3;
 byte local_20 [4];
 cVar1 = DAT_00008ce1;
 if ((DAT_00008ce1 != '\0') || ((DAT_00008ce0 & 0x80) != 0)) {
  if (((((DAT_0000da92 & 0x80) == 0) &&
    (((DAT_00008912 & 0x80) == 0 && ((DAT_0000d5f8 & 0x80) == 0)))) &&
    (((DAT_0000d5f9 & 0xf) == 4 || ((DAT_0000d5f9 & 0xf) == 5)))) &&
   ((((DAT_0000c2c0 == '\0' && (cVar4 = sub_FFF435AA(), cVar4 == '\0')) &&
    (DAT_0000da87 != '\x02')) && ((DAT_00008ce0 & 0x40) == 0)))) {
   cVar4 = cVar1;
   if (DAT_00008ce1 == '\x01') {
    if (DAT_00002c32 <= DAT_0000da39._0_1_) {
     DAT_00008ce2 = DAT_00008ce2 & 0xff;
     cVar4 = '\x02';
    }
   }
   else if (DAT_00008ce1 == '\x02') {
    if ((DAT_00008cda & 0x20) != 0) {
     if (((char)DAT_00008d0c == DAT_00008d0c._0_1_) &&
      ((byte)DAT_00008d56 < DAT_00008d56._0_1_)) {
      bVar5 = sub_FFF0EC2B();
      uVar2 = (uint)bVar5;
      bVar7 = (&DAT_fff98356)[uVar2];
      if (DAT_0000c430 != '\0') {
       local_20[0] = bVar5;
       sub_FFF6FF4C();
       sub_FFF6CDD5((char *)local_20,1,0);
       if (uVar2 == 0xd) {
        local_20[0] = 10;
        sub_FFF6CDD5((char *)local_20,1,0);
       }
      }
      sub_FFF0E82C(1,bVar5);
      if (uVar2 == 0xd) {
       sub_FFF0E82C(1,'\n');
       sub_FFF0EC55(8);
       sub_FFF0EC55(2);
       uVar2 = 0xffff;
      }
      else if ((bVar7 != 0) &&
          ((DAT_00008ce2._0_1_ != bVar7 ||
          ((((char)DAT_00008ce2 != '\0' && (DAT_0000c406 != '\0')) &&
           ((DAT_00008ce2._0_1_ != 1 || (bVar7 != 1)))))))) {
       uVar6 = 0x1b;
       if (bVar7 == 1) {
        uVar6 = 0x1f;
       }
       sub_FFF0EC55(uVar6);
       DAT_00008ce2 = (ushort)bVar7 << 8;
      }
      DAT_00008ce2 = CONCAT11(DAT_00008ce2._0_1_,uVar2 == 0x20);
      if (uVar2 < 0x100) {
       sub_FFF0EC55("* RTTY Encode/Decode *\r\n45bps BAUDOT\r\nMark/Shift=2125/170\r\n"
             [uVar2 + 0x3c]);
      }
     }
     uVar2 = 0xffff;
     if ((char)DAT_00008d0c == DAT_00008d0c._0_1_) {
      DAT_0000da39._0_1_ = 0;
      cVar4 = '\x04';
     }
     else {
      bVar7 = sub_FFF0EC74();
      uVar2 = (uint)bVar7;
     }
     if (uVar2 < 0x100) {
      DAT_00008cd9 = (undefined1)uVar2;
      DAT_00008cda = DAT_00008cda & 0xdf;
     }
    }
   }
   else if (DAT_00008ce1 == '\x04') {
    if (99 < DAT_0000da39._0_1_) {
     cVar4 = '\0';
    }
   }
   else if ((DAT_00008ce0 & 0x80) != 0) {
    DAT_00008ce0 = DAT_00008ce0 & 0x7f;
    DAT_00008d0c._1_1_ = DAT_00008d0c._0_1_;
    DAT_00008cda = DAT_00008cda & 0xbf;
    DAT_00008ce2 = 0;
    sub_FFF6CF6F('\x01');
    DAT_00008d0e = 1;
    DAT_00002c32 = 100;
    iVar3 = sub_FFF3F752(DAT_0000d5e8);
    DAT_00002c32 = DAT_00002c32 +
           *(byte *)((int)&PTR_DAT_fff98416 + (uint)(byte)(&DAT_0000c2ba)[iVar3]);
    DAT_0000da39._0_1_ = 0;
    DAT_0000d5ab = DAT_0000d5ab | 0x10;
    cVar4 = '\x01';
   }
  }
  else {
   DAT_00008ce0 = DAT_00008ce0 & 0x7f;
   cVar4 = '\0';
  }
  DAT_00008ce1 = cVar4;
  if ((DAT_00008ce1 != cVar1) && (DAT_00008ce1 == '\0')) {
   sub_FFF0EC01();
   sub_FFF6CF6F('\0');
   DAT_00008d0e = 1;
   DAT_0000d5ab = DAT_0000d5ab | 0x10;
  }
 }
 return;
}

/* @@ 0xFFF0EF02 sub_FFF0EF02 | 35B | ghidra | callers(5): sub_FFF0E82C, sub_FFF0EA34, sub_FFF0F33C, sub_FFF1A450, sub_FFF359DB */
undefined4 sub_FFF0EF02(void)
{
 undefined4 uVar1;
 if (((DAT_000036a8 == '\r') || (DAT_0000c0db == 0x12)) || (uVar1 = 0xd1, DAT_0000c0db == 0x14)) {
  uVar1 = 0x12;
 }
 return uVar1;
}

/* @@ 0xFFF0EF25 sub_FFF0EF25 | 105B | ghidra | callers(2): sub_FFF0E9E5, sub_FFF0F17D */
void sub_FFF0EF25(void)
{
 byte bVar1;
 DAT_00008d07 = 1;
 _DAT_00008cf8 = 0;
 DAT_00008cfc = 0;
 DAT_00008cff = DAT_00008cff & 0x7f;
 DAT_00008d02 = 0;
 DAT_00008d03 = 0;
 DAT_00008cda = DAT_00008cda & 0xdf;
 _DAT_00008d05 = 0xff00;
 DAT_000881a0 = 10;
 DAT_000881a1 = 0;
 DAT_000881a2 = 0;
 DAT_000881a4 = 0x41;
 DAT_000881a6 = 0;
 DAT_000881a8 = 0xff;
 bVar1 = DAT_00088171;
 DAT_00088171 = bVar1 & 0xfb;
 bVar1 = DAT_00087097;
 DAT_00087097 = bVar1 & 0xfe;
 bVar1 = DAT_0008735c;
 DAT_0008735c = bVar1 & 0xf8 | 3;
 bVar1 = DAT_00087212;
 DAT_00087212 = bVar1 & 0x7f;
 bVar1 = DAT_00088170;
 DAT_00088170 = bVar1 | 4;
 return;
}

/* @@ 0xFFF0EF8E sub_FFF0EF8E | 104B | ghidra | callers(1): sub_FFF0EA34 */
void sub_FFF0EF8E(undefined1 param_1,undefined4 param_2)
{
 byte bVar1;
 short sVar2;
 DAT_00008cff = DAT_00008cff & 0x7f;
 DAT_00008cfc = 0;
 DAT_00008d02 = 1;
 DAT_00008d03 = 1;
 _DAT_00008d05 = 0xff00;
 DAT_00008cfb = sub_FFF39AF5();
 sVar2 = DAT_000881a6;
 DAT_000881a8 = sVar2 + 0xc00;
 bVar1 = DAT_00087097;
 DAT_00087097 = bVar1 & 0xfe;
 bVar1 = DAT_00087212;
 DAT_00087212 = bVar1 | 0x80;
 DAT_00008d07 = param_1;
 DAT_0000040c = param_2;
 return;
}

/* @@ 0xFFF0EFF6 sub_FFF0EFF6 | 56B | ghidra | callers(2): sub_FFF0EA34, sub_FFF0EBF4 */
void sub_FFF0EFF6(void)
{
 byte bVar1;
 bVar1 = DAT_00087212;
 DAT_00087212 = bVar1 & 0x7f;
 bVar1 = DAT_00087097;
 DAT_00087097 = bVar1 & 0xfe;
 DAT_00008d07 = 1;
 DAT_00008cfc = 0;
 DAT_00008cff = DAT_00008cff & 0x7f;
 DAT_00008d02 = 0;
 DAT_00008d03 = 0;
 return;
}

/* @@ 0xFFF0F02E isr_vec_151 | 31B | ghidra | callers(1): ? */
void isr_vec_151(void)
{
 byte bVar1;
 bVar1 = DAT_00087097;
 DAT_00087097 = bVar1 & 0xfe;
 if (DAT_00008d07 == '\x01') {
  return;
 }
 (*DAT_0000040c)();
 return;
}

/* @@ 0xFFF0F04D sub_FFF0F04D | 99B | ghidra | callers(1): sub_FFF0F141 */
void sub_FFF0F04D(byte param_1)
{
 char cVar1;
 byte local_4;
 cVar1 = DAT_00008cfb;
 DAT_00008cfb = param_1;
 if (DAT_00008cfc == 0) {
  if ((cVar1 != '\0') && (param_1 == 0)) {
   DAT_00008cfa = 0x21;
   DAT_00008cfc = 1;
   return;
  }
 }
 else {
  DAT_00008cfa = DAT_00008cfa + -1;
  if (DAT_00008cfa == '\0') {
   DAT_00008cfa = '\x16';
   if (DAT_00008cfc < 6) {
    if ((param_1 & 1) == 0) {
     local_4 = DAT_00008cfd & 0xdf;
    }
    else {
     local_4 = DAT_00008cfd | 0x20;
    }
    DAT_00008cfd = local_4 >> 1;
    DAT_00008cfc = DAT_00008cfc + 1;
    return;
   }
   if ((param_1 & 1) == 0) {
    DAT_00008cff = DAT_00008cff | 0x40;
   }
   else {
    DAT_00008cff = DAT_00008cff & 0xbf;
   }
   DAT_00008cff = DAT_00008cff | 0x80;
   DAT_00008cfe = DAT_00008cfd;
   DAT_00008cfc = 0;
  }
 }
 return;
}

/* @@ 0xFFF0F0B0 sub_FFF0F0B0 | 145B | ghidra | callers(1): sub_FFF0F15C */
void sub_FFF0F0B0(void)
{
 char cVar1;
 byte bVar2;
 char cVar3;
 cVar1 = DAT_00008d06;
 cVar3 = DAT_00008d06 + '\x01';
 _DAT_00008d05 = CONCAT11(DAT_00008d05,cVar3);
 bVar2 = DAT_00008d05;
 if ((DAT_00008d05 == 7) && (cVar3 = cVar1 + '\x01', cVar3 == '!')) {
  cVar3 = '\0';
  _DAT_00008d05 = 0x800;
  bVar2 = 8;
 }
 if (7 < bVar2) {
  if (DAT_00008d02 == '\0') {
   bVar2 = 0;
   DAT_00008d04 = DAT_00008d01 << 1 | 0x40;
   _DAT_00008d05 = 0x16;
   cVar3 = '\x16';
  }
  else {
   cVar3 = '\0';
   _DAT_00008d05 = _DAT_00008d05 & 0xff00;
  }
 }
 if ((bVar2 < 7) && (cVar3 == '\x16')) {
  if (((DAT_0000da85 & 2) == 0) || ((DAT_00008d04 & 1) != 0)) {
   DAT_0000aa3a = DAT_0000aa3a & 0xbf;
  }
  else {
   DAT_0000aa3a = DAT_0000aa3a | 0x40;
  }
  DAT_00008d04 = DAT_00008d04 >> 1;
  DAT_00008ce5 = 1;
  _DAT_00008d05 = (ushort)(byte)(bVar2 + 1) << 8;
  if ((byte)(bVar2 + 1) == 7) {
   DAT_00008d02 = '\x01';
   DAT_00008d03 = 1;
  }
 }
 return;
}

/* @@ 0xFFF0F141 sub_FFF0F141 | 27B | ghidra | callers(0):  */
void sub_FFF0F141(void)
{
 byte bVar1;
 short sVar2;
 byte bVar3;
 bVar3 = sub_FFF39AF5();
 sVar2 = DAT_000881a8;
 DAT_000881a8 = sVar2 + 0xc00;
 bVar1 = DAT_00087097;
 DAT_00087097 = bVar1 & 0xfe;
 sub_FFF0F04D(bVar3);
 return;
}

/* @@ 0xFFF0F15C sub_FFF0F15C | 23B | ghidra | callers(0):  */
void sub_FFF0F15C(void)
{
 byte bVar1;
 short sVar2;
 sVar2 = DAT_000881a8;
 DAT_000881a8 = sVar2 + 0xc00;
 bVar1 = DAT_00087097;
 DAT_00087097 = bVar1 & 0xfe;
 sub_FFF0F0B0();
 return;
}

/* @@ 0xFFF0F173 sub_FFF0F173 | 10B | ghidra | callers(1): sub_FFF0EA34 */
void sub_FFF0F173(void)
{
 DAT_00008d00 = 0;
 return;
}

/* @@ 0xFFF0F17D sub_FFF0F17D | 12B | ghidra | callers(1): sub_FFF0E9E5 */
void sub_FFF0F17D(void)
{
 DAT_00008cf6 = 0;
 sub_FFF0EF25();
 return;
}

/* @@ 0xFFF0F189 sub_FFF0F189 | 54B | ghidra | callers(3): sub_FFF0F1D8, sub_FFF0F26C, sub_FFF0F289 */
undefined4 sub_FFF0F189(void)
{
 char cVar1;
 undefined4 uVar2;
 uVar2 = 0;
 if ((((DAT_00008ce1 == '\0') && (DAT_0000c2c0 == '\0')) && (cVar1 = sub_FFF435AA(), cVar1 == '\0')
   ) && (DAT_0000da87 != '\x02')) {
  uVar2 = 1;
 }
 return uVar2;
}

/* @@ 0xFFF0F1BF sub_FFF0F1BF | 25B | ghidra | callers(3): sub_FFF0F1D8, sub_FFF0F26C, sub_FFF0F289 */
undefined4 sub_FFF0F1BF(void)
{
 undefined4 uVar1;
 uVar1 = 0;
 if (((DAT_0000d5f8 & 0x80) == 0) && (((DAT_0000d5f9 & 0xf) == 4 || ((DAT_0000d5f9 & 0xf) == 5))))
 {
  uVar1 = 1;
 }
 return uVar1;
}

/* @@ 0xFFF0F1D8 sub_FFF0F1D8 | 148B | ghidra | callers(0):  */
undefined4 sub_FFF0F1D8(void)
{
 uint uVar1;
 int iVar2;
 uint uVar3;
 iVar2 = sub_FFF0F189();
 if (iVar2 != 0) {
  uVar1 = (uint)((DAT_0000c10f & 0x40) != 0) * 4 + (uint)DAT_0000aafb & 0xff;
  uVar3 = sub_FFF1B387((int)(&DAT_0000d18e + uVar1 * 0x46),0x46,'\0');
  if (uVar3 != 0) {
   iVar2 = sub_FFF0F1BF();
   if (iVar2 == 0) {
    sub_FFF1EC50(sub_FFF0F282,sub_FFF0F282,0x25,0);
    return 2;
   }
   sub_FFF0EC0B(&DAT_0000d18e + uVar1 * 0x46,(byte)uVar3);
   sub_FFF1EC50(sub_FFF0F26C,sub_FFF0F26C,0x25,0);
   return 1;
  }
 }
 sub_FFF1EC50(sub_FFF1ED0B,0,0,1);
 return 2;
}

/* @@ 0xFFF0F26C sub_FFF0F26C | 22B | ghidra | callers(0):  */
undefined4 sub_FFF0F26C(void)
{
 int iVar1;
 iVar1 = sub_FFF0F189();
 if ((iVar1 != 0) && (iVar1 = sub_FFF0F1BF(), iVar1 != 0)) {
  sub_FFF0EC41();
 }
 sub_FFF3BF6F();
 return 0;
}

/* @@ 0xFFF0F282 sub_FFF0F282 | 7B | ghidra | callers(0):  */
undefined4 sub_FFF0F282(void)
{
 sub_FFF3BF6F();
 return 0;
}

/* @@ 0xFFF0F289 sub_FFF0F289 | 119B | ghidra | callers(0):  */
undefined4 sub_FFF0F289(void)
{
 uint uVar1;
 int iVar2;
 uint uVar3;
 undefined4 uVar4;
 uVar4 = 2;
 if (DAT_00008ce1 == '\0') {
  iVar2 = sub_FFF0F189();
  if (iVar2 != 0) {
   uVar1 = (uint)DAT_0000aafb;
   uVar3 = sub_FFF1B387((int)(&DAT_0000d18e + uVar1 * 0x46),0x46,'\0');
   if (uVar3 != 0) {
    iVar2 = sub_FFF0F1BF();
    if (iVar2 != 0) {
     sub_FFF0EC0B(&DAT_0000d18e + uVar1 * 0x46,(byte)uVar3);
     sub_FFF0EC41();
     uVar4 = 1;
    }
    if (DAT_0000c0d9 == 0x14) {
     sub_FFF3BF6F();
    }
   }
  }
 }
 else {
  DAT_00008ce0 = DAT_00008ce0 | 0x40;
 }
 return uVar4;
}

/* @@ 0xFFF0F300 sub_FFF0F300 | 11B | ghidra | callers(0):  */
undefined4 sub_FFF0F300(void)
{
 DAT_00008ce0 = DAT_00008ce0 | 0x40;
 return 4;
}

/* @@ 0xFFF0F30B sub_FFF0F30B | 20B | ghidra | callers(0):  */
undefined4 sub_FFF0F30B(void)
{
 sub_FFF1EC50(sub_FFF0F31F,sub_FFF0F31F,0x25,0);
 return 1;
}

/* @@ 0xFFF0F31F sub_FFF0F31F | 29B | ghidra | callers(0):  */
undefined4 sub_FFF0F31F(void)
{
 if ((DAT_0000c10f & 0x40) == 0) {
  DAT_0000c10f = DAT_0000c10f | 0x40;
 }
 else {
  DAT_0000c10f = DAT_0000c10f & 0xbf;
 }
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 return 0;
}

/* @@ 0xFFF0F33C sub_FFF0F33C | 65B | ghidra | callers(1): sub_FFF6FF7F */
undefined4 sub_FFF0F33C(void)
{
 int iVar1;
 undefined4 uVar2;
 iVar1 = sub_FFF0EF02();
 uVar2 = 0;
 if (((iVar1 == 0x12) && ((DAT_0000d3be & 0x80) == 0)) &&
  (((DAT_0000d5f2 & 0xf) == 4 ||
   ((((DAT_0000d5f2 & 0xf) == 5 || ((DAT_0000d5f9 & 0xf) == 4)) || ((DAT_0000d5f9 & 0xf) == 5))))
  )) {
  uVar2 = 1;
 }
 return uVar2;
}

/* @@ 0xFFF0F37D sub_FFF0F37D | 104B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF0F37D(void)
{
 ushort uVar1;
 DAT_00008d58 = DAT_00008d58 & 0x7f;
 uVar1 = sub_FFF1B2D9((undefined2 *)&DAT_0000b5bf);
 sub_FFF1B2D1((undefined1 *)&DAT_0000b1e7,(uint)uVar1);
 DAT_0000b1ea = DAT_0000b5c2;
 DAT_00008d58 = DAT_00008d58 & 0x9f;
 DAT_00008d5f = 0x14;
 DAT_0000b1eb = DAT_0000b5c3;
 DAT_00002c34 = 0;
 DAT_00008d60 = 0;
 return;
}

/* @@ 0xFFF0F3E5 sub_FFF0F3E5 | 10B | ghidra | callers(78): sub_FFF0F487, sub_FFF0F7FF, sub_FFF0FC3C, sub_FFF0FCB8, sub_FFF0FD07 */
void sub_FFF0F3E5(void)
{
 DAT_00008d5b = 0;
 return;
}

/* @@ 0xFFF0F3EF sub_FFF0F3EF | 152B | ghidra | callers(1): sub_FFF0F487 */
undefined1 sub_FFF0F3EF(void)
{
 ushort uVar1;
 ushort uVar2;
 uint uVar3;
 undefined1 local_18;
 local_18 = 0;
 uVar1 = sub_FFF1B2D9((undefined2 *)&DAT_0000b5bf);
 uVar2 = sub_FFF1B2D9(&DAT_0000b1e7);
 if ((uint)uVar1 != (uint)uVar2) {
  sub_FFF1B2D1((undefined1 *)&DAT_0000b1e7,(uint)uVar1);
  if (DAT_0000d602 == '\0') {
   sub_FFF24386();
  }
  uVar3 = (uint)uVar1 - (uint)uVar2;
  if ((short)uVar3 < 0) {
   uVar3 = -(uVar3 & 0xffff);
   DAT_00008d5d = DAT_00008d5d & 0x7f;
  }
  else {
   DAT_00008d5d = DAT_00008d5d | 0x80;
  }
  uVar3 = uVar3 & 0xffff;
  if (0xff < uVar3) {
   uVar3 = 0xff;
  }
  DAT_00008d59 = (undefined1)uVar3;
  local_18 = 1;
  DAT_00008d5a = (1 < DAT_0000b5c1) + (1 >= DAT_0000b5c1) * DAT_0000b5c1;
 }
 return local_18;
}

/* @@ 0xFFF0F487 sub_FFF0F487 | 888B | ghidra | callers(2): sub_FFF28C7C, sub_FFF28ED0 */
void sub_FFF0F487(void)
{
 ushort uVar1;
 char cVar3;
 uint uVar2;
 byte bVar4;
 int iVar5;
 bool bVar6;
 bVar6 = (DAT_00008d58 & 0x80) != 0;
 if (bVar6 != ((DAT_0000b5b9 & 4) != 0)) {
  if (bVar6) {
   DAT_00008d58 = DAT_00008d58 & 0x7f;
  }
  else {
   DAT_00008d58 = DAT_00008d58 | 0x80;
  }
  if ((DAT_00008d58 & 0x80) == 0) {
   DAT_0000b1f3 = DAT_0000b1f3 & 0x7f;
  }
  else {
   DAT_0000b1f3 = DAT_0000b1f3 | 0x80;
  }
  DAT_0000b980 = DAT_0000b980 | 0x10;
  sub_FFF0F3E5();
 }
 cVar3 = sub_FFF0F3EF();
 if (cVar3 == '\0') {
  return;
 }
 bVar6 = sub_FFF2103B();
 if (bVar6) {
  if ((DAT_0000d5a8 & 1) == 0) {
   DAT_0000aefc = 3;
   sub_FFF24EDF(5,100);
  }
 }
 else {
  DAT_00008d60 = '\x01';
 }
 bVar6 = sub_FFF05D26();
 if (((((bVar6) || ((DAT_0000aafc & 0x80) != 0)) || ((DAT_0000aafc & 8) != 0)) ||
   ((((DAT_0000d5a8 & 8) != 0 || ((DAT_0000da92 & 0x80) != 0)) ||
   (((DAT_00008912 & 0x80) != 0 ||
    ((bVar6 = sub_FFF3E4C5(), bVar6 || (iVar5 = sub_FFF4DDEF(), iVar5 != 0)))))))) ||
  (DAT_0000b1f0 == '\x02')) goto LAB_fff0f79e;
 if (DAT_0000d5b7 == '\x01') {
  sub_FFF104E2('\0');
  goto LAB_fff0f79e;
 }
 if (DAT_0000d602 != '\0') {
  bVar4 = sub_FFF10DB6(7);
  sub_FFF10DB9(bVar4);
  uVar2 = sub_FFF10DEE();
  if (uVar2 != 0) {
   sub_FFF24386();
  }
  goto LAB_fff0f79e;
 }
 if ((DAT_0000d5a8 & 1) != 0) {
  sub_FFF0F811();
  goto LAB_fff0f79e;
 }
 bVar6 = sub_FFF2103B();
 if (bVar6) goto LAB_fff0f79e;
 bVar6 = sub_FFF68CB4();
 if (bVar6) goto switchD_fff0f626_default;
 cVar3 = sub_FFF36ECD();
 if (cVar3 != '\0') {
  sub_FFF0FD73();
  goto LAB_fff0f79e;
 }
 cVar3 = sub_FFF10EC0();
 if (cVar3 != '\0') goto switchD_fff0f626_default;
 if (DAT_0000af79 != '\0') {
  sub_FFF0FDA2();
  goto LAB_fff0f79e;
 }
 if (DAT_0000c0d9 < 0x25) {
  if (DAT_000036ac != -1) {
   sub_FFF0FC3C();
   goto LAB_fff0f79e;
  }
  if (DAT_0000c0d9 == 0x13) {
   sub_FFF0FF15();
   goto LAB_fff0f79e;
  }
  if (DAT_0000c0d9 == 0xf) {
   sub_FFF0FFC5();
   goto LAB_fff0f79e;
  }
  if (DAT_0000c0d9 == 0x1f) {
   sub_FFF0FFDE();
   goto LAB_fff0f79e;
  }
  if ((DAT_0000c0d9 == 10) && (iVar5 = sub_FFF36DD6(), iVar5 == 0)) {
   sub_FFF10061();
   goto LAB_fff0f79e;
  }
  if (DAT_0000c0d9 == 0xb) {
   if ((DAT_0000c3f1 == '\0') || ((DAT_0000c101 & 4) == 0)) {
    sub_FFF100DD();
   }
   else {
    sub_FFF0FBFC();
   }
   goto LAB_fff0f79e;
  }
  if (DAT_0000c0d9 == 0xc) {
   if ((DAT_0000d5a8 & 0x80) == 0) {
    sub_FFF1017A();
   }
   goto LAB_fff0f79e;
  }
  if ((DAT_0000c0d9 == 5) && (iVar5 = sub_FFF36DD6(), iVar5 == 0)) {
   sub_FFF101CE();
   goto LAB_fff0f79e;
  }
  if ((DAT_0000c0d9 == 4) && ((DAT_00003462 == '\x01' && ((DAT_0000d5a9 & 0x40) != 0)))) {
   sub_FFF10269();
   goto LAB_fff0f79e;
  }
  if (DAT_0000c0d9 == 0x24) {
   sub_FFF10309();
   goto LAB_fff0f79e;
  }
  if (DAT_0000bf33 != '\0') {
   cVar3 = sub_FFF57C7C(3);
   if (cVar3 == '\0') {
    sub_FFF103F4();
   }
   goto LAB_fff0f79e;
  }
  cVar3 = sub_FFF435AA();
  if (cVar3 != '\0') {
   sub_FFF10487();
   goto LAB_fff0f79e;
  }
  cVar3 = sub_FFF05B29();
  if (cVar3 != '\0') goto LAB_fff0f79e;
  iVar5 = sub_FFF36DD6();
  if (iVar5 == 0) {
   if (((((DAT_0000c0cf & 0x10) == 0) && (DAT_0000c3f1 != '\0')) && ((DAT_0000c101 & 0x80) != 0))
    && (iVar5 = sub_FFF3A1F7(), iVar5 != 0)) {
    sub_FFF0FBD1();
   }
   else {
    sub_FFF0F85A((uint)DAT_0000c2ce);
   }
   goto LAB_fff0f79e;
  }
  goto switchD_fff0f626_default;
 }
 bVar4 = sub_FFF3BD89((uint)DAT_0000c0d9);
 if ((DAT_0000d7c5 & 0x80) != 0) {
  bVar4 = 9;
 }
 iVar5 = sub_FFF4B324();
 if ((iVar5 == 1) && (bVar4 == 6)) {
  bVar4 = 0;
 }
 cVar3 = sub_FFF57C7C(3);
 if ((cVar3 != '\0') || (cVar3 = sub_FFF57C7C(4), cVar3 != '\0')) {
  bVar4 = 0;
 }
 switch(bVar4) {
 case 1:
 case 2:
 case 3:
 case 4:
  sub_FFF0FCB8(bVar4);
  break;
 case 5:
  if (((DAT_000005e8 == '\x02') || (DAT_000005e8 == '\x03')) || (DAT_000005e8 == '\x04')) {
   sub_FFF0FDCF();
   break;
  }
 default:
switchD_fff0f626_default:
  sub_FFF0F7FF();
  break;
 case 6:
 case 7:
  sub_FFF0FE1D(bVar4);
  break;
 case 8:
  sub_FFF0FE5C();
  break;
 case 9:
  sub_FFF10333();
  break;
 case 10:
  sub_FFF0FDFC();
  break;
 case 0xb:
  if (DAT_0000af88 != '\0') {
   sub_FFF0FFB8();
   break;
  }
  goto switchD_fff0f626_default;
 }
LAB_fff0f79e:
 bVar6 = sub_FFF2103B();
 if (!bVar6) {
  if ((DAT_00008d60 == '\x01') && (bVar6 = sub_FFF05D4B(), bVar6)) {
   if ((DAT_00008d5d & 0x80) == 0) {
    uVar1 = -(ushort)DAT_00008d59;
   }
   else {
    uVar1 = (ushort)DAT_00008d59;
   }
   DAT_00002c34 = DAT_00002c34 + uVar1;
   iVar5 = (int)DAT_00002c34;
   bVar4 = sub_FFF10DB6(7);
   if (iVar5 < 0) {
    iVar5 = -iVar5;
   }
   if (iVar5 < (int)(uint)bVar4) {
    return;
   }
   sub_FFF05D70();
  }
  DAT_00002c34 = 0;
 }
 return;
}

/* @@ 0xFFF0F7FF sub_FFF0F7FF | 18B | ghidra | callers(1): sub_FFF0F487 */
void sub_FFF0F7FF(void)
{
 byte bVar2;
 uint uVar1;
 bVar2 = sub_FFF10DB6(0xe);
 sub_FFF10DB9(bVar2);
 uVar1 = sub_FFF10DEE();
 if (uVar1 == 0) {
  return;
 }
 sub_FFF0F3E5();
 return;
}

/* @@ 0xFFF0F811 sub_FFF0F811 | 11B | ghidra | callers(1): sub_FFF0F487 */
void sub_FFF0F811(void)
{
 byte bVar1;
 bVar1 = sub_FFF10DB6(7);
 sub_FFF10DB9(bVar1);
 sub_FFF10DEE();
 return;
}

/* @@ 0xFFF0F81C sub_FFF0F81C | 15B | ghidra | callers(1): sub_FFF05910 */
undefined4 sub_FFF0F81C(uint param_1)
{
 return *(undefined4 *)(&DAT_fff7de14 + (param_1 & 0xff) * 8);
}

/* @@ 0xFFF0F82B sub_FFF0F82B | 47B | ghidra | callers(1): sub_FFF05910 */
bool sub_FFF0F82B(uint *param_1,uint param_2)
{
 uint uVar1;
 uint uVar2;
 uint uVar3;
 uVar1 = *param_1;
 uVar2 = *(uint *)(&DAT_fff7de18 + (param_2 & 0xff) * 8);
 uVar3 = uVar1;
 if (uVar2 != 0) {
  uVar3 = uVar1 / uVar2;
 }
 uVar3 = uVar3 * uVar2;
 if (uVar1 != uVar3) {
  *param_1 = uVar3;
 }
 return uVar1 != uVar3;
}

/* @@ 0xFFF0F85A sub_FFF0F85A | 196B | ghidra | callers(1): sub_FFF0F487 */
void sub_FFF0F85A(uint param_1)
{
 int iVar1;
 bool bVar4;
 char cVar5;
 byte bVar6;
 int iVar2;
 uint uVar3;
 if (((((DAT_0000d408 & 0x80) == 0) && (iVar1 = sub_FFF0FA48(), iVar1 == 0)) &&
   (bVar4 = sub_FFF10760(), !bVar4)) && (iVar1 = sub_FFF1078A(), iVar1 == 0)) {
  if (((DAT_0000c101 & 0x80) == 0) || (iVar1 = sub_FFF3A1F7(), iVar1 == 0)) {
   if ((DAT_0000d3be & 0x80) == 0) {
    sub_FFF3E934();
    sub_FFF3EA12();
    cVar5 = sub_FFF0FABC('\x01');
    iVar1 = cVar5 * 4;
    bVar6 = sub_FFF10DB6((&DAT_fff9841c)[iVar1]);
    if (((cVar5 < 2) && ((DAT_0000c0cf & 0x20) != 0)) &&
     (iVar2 = sub_FFF0F91E(0xd5c1), iVar2 != 0)) {
     bVar6 = bVar6 << 2;
    }
    sub_FFF10DB9(bVar6);
    uVar3 = sub_FFF10DEE();
    if (uVar3 != 0) {
     if (DAT_00008d5a == '\0') {
      uVar3 = 0;
     }
     else {
      uVar3 = param_1 & 0xff;
     }
     sub_FFF0F940((uint)*(byte *)((int)&PTR_DAT_fff9841d + iVar1 + uVar3));
    }
   }
  }
  else {
   bVar6 = sub_FFF10DB6(7);
   sub_FFF10DB9(bVar6);
   uVar3 = sub_FFF10DEE();
   if (uVar3 != 0) {
    sub_FFF39EE5();
    return;
   }
  }
 }
 return;
}

/* @@ 0xFFF0F91E sub_FFF0F91E | 34B | ghidra | callers(2): sub_FFF0F85A, sub_FFF25F88 */
undefined4 sub_FFF0F91E(int param_1)
{
 char cVar1;
 undefined4 uVar2;
 uVar2 = 0;
 cVar1 = sub_FFF0E487(*(byte *)(param_1 + 4) & 0xf,(*(byte *)(param_1 + 5) & 0x80) != 0);
 if (((cVar1 == '\x01') || (cVar1 == '\x02')) || (cVar1 == '\x03')) {
  uVar2 = 1;
 }
 return uVar2;
}

/* @@ 0xFFF0F940 sub_FFF0F940 | 31B | ghidra | callers(2): sub_FFF0F85A, sub_FFF0FA8C */
void sub_FFF0F940(uint param_1)
{
 sub_FFF0FB52('\0');
 sub_FFF0F95F(param_1 & 0xff);
 sub_FFF3EEC4();
 if ((param_1 & 0xff) < 0x17) {
  sub_FFF0FB52('\x01');
 }
 return;
}

/* @@ 0xFFF0F95F sub_FFF0F95F | 233B | ghidra | callers(2): sub_FFF0F940, sub_FFF0FAA4 */
undefined4 sub_FFF0F95F(uint param_1)
{
 int iVar1;
 uint uVar2;
 uint uVar3;
 undefined4 uVar4;
 uint local_14;
 uVar3 = param_1 & 0xff;
 uVar4 = 0;
 if (uVar3 < 0x17) {
  sub_FFF10D96(&DAT_0000d5c1,uVar3);
  iVar1 = sub_FFF10E72(*(int *)(&DAT_fff7de14 + uVar3 * 8));
  sub_FFF0E4D1((int *)&DAT_0000d5c1,iVar1,(DAT_00008d5d & 0x80) != 0);
  uVar4 = sub_FFF0E55D(&DAT_0000d5c1,(DAT_00008d5d & 0x80) != 0,'\x01');
 }
 else {
  local_14 = DAT_0000d5c1;
  iVar1 = sub_FFF10E72(*(int *)(&DAT_fff7de14 + uVar3 * 8));
  sub_FFF0E4D1((int *)&local_14,iVar1,(DAT_00008d5d & 0x80) != 0);
  iVar1 = sub_FFF0E55D(&local_14,(DAT_00008d5d & 0x80) != 0,'\x01');
  if (iVar1 != 0) {
   uVar3 = DAT_0000d5c1 % 1000000;
   do {
    local_14 = (local_14 / 1000000) * 1000000 + uVar3;
    uVar2 = sub_FFF0E540(local_14);
    if ((uVar2 & 0x80) == 0) break;
    sub_FFF0E4D1((int *)&local_14,(int)&DAT_000f4240,(DAT_00008d5d & 0x80) != 0);
    iVar1 = sub_FFF0E55D(&local_14,(DAT_00008d5d & 0x80) != 0,'\x01');
   } while (iVar1 != 0);
  }
  DAT_0000d5c1 = local_14;
 }
 return uVar4;
}

/* @@ 0xFFF0FA48 sub_FFF0FA48 | 68B | ghidra | callers(1): sub_FFF0F85A */
undefined4 sub_FFF0FA48(void)
{
 bool bVar1;
 undefined4 uVar2;
 uVar2 = 1;
 if (((DAT_0000c0cf & 0x10) == 0) && (bVar1 = sub_FFF2103B(), !bVar1)) {
  uVar2 = 0;
 }
 if ((DAT_0000c2c4 != '\0') && ((DAT_0000d3be & 0x40) != 0)) {
  if ((DAT_0000d5a8 & 0x40) == 0) {
   if ((DAT_0000d5a8 & 0x80) != 0) {
    uVar2 = 1;
   }
  }
  else {
   uVar2 = 0;
  }
 }
 return uVar2;
}

/* @@ 0xFFF0FA8C sub_FFF0FA8C | 24B | ghidra | callers(1): sub_FFF223EC */
void sub_FFF0FA8C(uint param_1,undefined1 param_2,uint param_3)
{
 if ((param_3 & 1) == 0) {
  DAT_00008d5d = DAT_00008d5d & 0x7f;
 }
 else {
  DAT_00008d5d = DAT_00008d5d | 0x80;
 }
 DAT_00008d59 = param_2;
 sub_FFF0F940(param_1 & 0xff);
 return;
}

/* @@ 0xFFF0FAA4 sub_FFF0FAA4 | 24B | ghidra | callers(1): sub_FFF3A59C */
undefined4 sub_FFF0FAA4(uint param_1,undefined1 param_2,uint param_3)
{
 undefined4 uVar1;
 if ((param_3 & 1) == 0) {
  DAT_00008d5d = DAT_00008d5d & 0x7f;
 }
 else {
  DAT_00008d5d = DAT_00008d5d | 0x80;
 }
 DAT_00008d59 = param_2;
 uVar1 = sub_FFF0F95F(param_1 & 0xff);
 return uVar1;
}

/* @@ 0xFFF0FABC sub_FFF0FABC | 74B | ghidra | callers(3): sub_FFF0F85A, sub_FFF223EC, sub_FFF3A59C */
char sub_FFF0FABC(char param_1)
{
 byte bVar1;
 char cVar2;
 if ((DAT_0000d407 >> 6 == 1) || (param_1 == '\0')) {
  bVar1 = sub_FFF0E479(DAT_0000d5c5 & 0xf);
  cVar2 = (&DAT_0000c177)[bVar1] + '\x02';
 }
 else {
  cVar2 = '\r';
  if ((DAT_0000d407 & 0xc0) == 0) {
   cVar2 = (DAT_0000c0cf & 0x40) == 0;
  }
 }
 return cVar2;
}

/* @@ 0xFFF0FB06 sub_FFF0FB06 | 49B | ghidra | callers(1): sub_FFF0FB37 | strings:  */
undefined1 sub_FFF0FB06(uint param_1)
{
 uint uVar1;
 byte bVar2;
 uVar1 = param_1 & 0xff;
 bVar2 = sub_FFF29BF3();
 if (uVar1 != 4) {
  if (uVar1 != 5) {
   return (&DAT_fff98454)[uVar1];
  }
  if (bVar2 == 3) {
   return 5;
  }
 }
 return (&DAT_fff9845b)[bVar2];
}

/* @@ 0xFFF0FB37 sub_FFF0FB37 | 27B | ghidra | callers(1): sub_FFF1C774 */
void sub_FFF0FB37(void)
{
 undefined1 uVar1;
 undefined1 *puVar2;
 uint uVar3;
 uVar3 = 0;
 puVar2 = &DAT_0000c177;
 do {
  uVar1 = sub_FFF0FB06(uVar3);
  uVar3 = uVar3 + 1;
  *puVar2 = uVar1;
  puVar2 = puVar2 + 1;
 } while ((int)uVar3 < 7);
 return;
}

/* @@ 0xFFF0FB52 sub_FFF0FB52 | 127B | ghidra | callers(1): sub_FFF0F940 */
void sub_FFF0FB52(char param_1)
{
 uint uVar1;
 byte bVar2;
 if (DAT_0000c2b8 == 0) {
  return;
 }
 if ((((DAT_0000d5a8 & 0x80) == 0) && ((DAT_0000d5a8 & 0x40) == 0)) || (DAT_0000d5af == '\0')) {
  uVar1 = sub_FFF0E548(DAT_0000084c,1 < DAT_0000c2b8);
 }
 else {
  uVar1 = 0x80;
 }
 if (param_1 == '\0') {
  DAT_00008d5e = (char)uVar1;
  return;
 }
 if (((uVar1 ^ DAT_00008d5e) & 0x80) == 0) {
  if ((uVar1 & 0x80) != 0) {
   return;
  }
  if (((uVar1 ^ DAT_00008d5e) & 0x7f) == 0) {
   return;
  }
 }
 else if ((uVar1 & 0x80) != 0) {
  bVar2 = 0x10;
  goto LAB_fff0fbc2;
 }
 bVar2 = 0xf;
LAB_fff0fbc2:
 sub_FFF05BD0(bVar2);
 return;
}

/* @@ 0xFFF0FBD1 sub_FFF0FBD1 | 43B | ghidra | callers(1): sub_FFF0F487 */
void sub_FFF0FBD1(void)
{
 byte bVar2;
 uint uVar1;
 bVar2 = sub_FFF10DB6(7);
 sub_FFF10DB9(bVar2);
 uVar1 = sub_FFF10DEE();
 if (uVar1 != 0) {
  if ((DAT_00008d5d & 0x80) == 0) {
   DAT_0000c100 = DAT_0000c100 & 0xef;
  }
  else {
   DAT_0000c100 = DAT_0000c100 | 0x10;
  }
  DAT_0000d5c0 = 1;
 }
 return;
}

/* @@ 0xFFF0FBFC sub_FFF0FBFC | 64B | ghidra | callers(1): sub_FFF0F487 */
void sub_FFF0FBFC(void)
{
 byte bVar2;
 uint uVar1;
 char cVar3;
 bVar2 = sub_FFF10DB6(7);
 sub_FFF10DB9(bVar2);
 if (((DAT_0000d5a8 & 0x40) == 0) && (uVar1 = sub_FFF10DEE(), uVar1 != 0)) {
  cVar3 = sub_FFF11D35();
  if (cVar3 != '\0') {
   sub_FFF11A3B();
   return;
  }
  if ((DAT_00008d5d & 0x80) == 0) {
   DAT_0000c100 = DAT_0000c100 & 0xf7;
  }
  else {
   DAT_0000c100 = DAT_0000c100 | 8;
  }
  DAT_0000d5c0 = 1;
 }
 return;
}

/* @@ 0xFFF0FC3C sub_FFF0FC3C | 124B | ghidra | callers(1): sub_FFF0F487 */
void sub_FFF0FC3C(void)
{
 uint uVar1;
 byte bVar3;
 uint uVar2;
 char cVar4;
 int iVar5;
 bool bVar6;
 undefined4 uVar7;
 uVar1 = (uint)DAT_0000d928;
 iVar5 = uVar1 * 0x20;
 bVar3 = sub_FFF10DB6((&DAT_fff87285)[iVar5]);
 sub_FFF10DB9(bVar3);
 uVar2 = sub_FFF10DEE();
 if (uVar2 != 0) {
  uVar7 = 0xfff0fc63;
  cVar4 = sub_FFF11D35();
  if (cVar4 != '\0') {
   sub_FFF11A3B();
   return;
  }
  bVar6 = (DAT_00008d5d & 0x80) != 0;
  if ((&DAT_fff87284)[iVar5] == '\x02') {
   bVar6 = sub_FFF0FED0((ushort *)(&PTR_DAT_fff87280)[uVar1 * 8],
             *(ushort *)(&DAT_fff8728c + iVar5),*(ushort *)(&DAT_fff87290 + iVar5),
             (ushort)DAT_00008d59,CONCAT13(bVar6,(int3)uVar7));
  }
  else {
   bVar6 = sub_FFF0FE8B((&PTR_DAT_fff87280)[uVar1 * 8],(&DAT_fff8728c)[iVar5],
             (&DAT_fff87290)[iVar5],DAT_00008d59,CONCAT13(bVar6,(int3)uVar7));
  }
  if (bVar6 != false) {
   sub_FFF3D0BA();
   return;
  }
  sub_FFF0F3E5();
 }
 return;
}

/* @@ 0xFFF0FCB8 sub_FFF0FCB8 | 79B | ghidra | callers(1): sub_FFF0F487 */
void sub_FFF0FCB8(char param_1)
{
 byte bVar2;
 uint uVar1;
 bool bVar3;
 if (param_1 == '\x04') {
  sub_FFF0FD07();
  return;
 }
 bVar2 = sub_FFF10DB6(0xe);
 sub_FFF10DB9(bVar2);
 uVar1 = sub_FFF10DEE();
 if (uVar1 != 0) {
  uVar1 = (uint)((DAT_00008d5d & 0x80) != 0);
  if (param_1 == '\x01') {
   uVar1 = sub_FFF2C025('\0',uVar1,'\0');
  }
  else {
   bVar3 = sub_FFF2BEFF(uVar1,1);
   uVar1 = (uint)bVar3;
  }
  if (uVar1 == 0) {
   sub_FFF0F3E5();
  }
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
 }
 return;
}

/* @@ 0xFFF0FD07 sub_FFF0FD07 | 108B | ghidra | callers(1): sub_FFF0FCB8 */
void sub_FFF0FD07(void)
{
 int iVar1;
 byte bVar3;
 uint uVar2;
 bool bVar4;
 int iVar5;
 uVar2 = (uint)DAT_00003420;
 iVar1 = (uint)DAT_0000341e * 0x20;
 if (uVar2 < (byte)(&DAT_fff81d34)[iVar1]) {
  iVar5 = (DAT_0000341e + uVar2 & 0xffff) * 0x20;
  if (uVar2 == (byte)(&DAT_fff81d35)[iVar5]) {
   iVar1 = iVar5;
  }
  bVar3 = sub_FFF10DB6((&DAT_fff81d22)[iVar1]);
  sub_FFF10DB9(bVar3);
  uVar2 = sub_FFF10DEE();
  if (uVar2 != 0) {
   bVar4 = sub_FFF2C2D2((DAT_00008d5d & 0x80) != 0,DAT_00008d59);
   if (!bVar4) {
    sub_FFF0F3E5();
   }
   DAT_0000d5ab = DAT_0000d5ab | 0x10;
  }
 }
 return;
}

/* @@ 0xFFF0FD73 sub_FFF0FD73 | 47B | ghidra | callers(1): sub_FFF0F487 */
void sub_FFF0FD73(void)
{
 byte bVar3;
 uint uVar1;
 int iVar2;
 bVar3 = sub_FFF10DB6(0xe);
 sub_FFF10DB9(bVar3);
 uVar1 = sub_FFF10DEE();
 if (uVar1 != 0) {
  iVar2 = sub_FFF36FF1((DAT_00008d5d & 0x80) != 0);
  if (iVar2 == 0) {
   sub_FFF0F3E5();
  }
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
 }
 return;
}

/* @@ 0xFFF0FDA2 sub_FFF0FDA2 | 45B | ghidra | callers(1): sub_FFF0F487 */
void sub_FFF0FDA2(void)
{
 byte bVar3;
 uint uVar1;
 int iVar2;
 bVar3 = sub_FFF10DB6(0xe);
 sub_FFF10DB9(bVar3);
 uVar1 = sub_FFF10DEE();
 if (uVar1 != 0) {
  iVar2 = sub_FFF2428F((uint)((DAT_00008d5d & 0x80) != 0));
  if (iVar2 == 0) {
   sub_FFF0F3E5();
  }
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
 }
 return;
}

/* @@ 0xFFF0FDCF sub_FFF0FDCF | 45B | ghidra | callers(1): sub_FFF0F487 */
void sub_FFF0FDCF(void)
{
 byte bVar3;
 uint uVar1;
 int iVar2;
 bVar3 = sub_FFF10DB6(0xe);
 sub_FFF10DB9(bVar3);
 uVar1 = sub_FFF10DEE();
 if (uVar1 != 0) {
  iVar2 = sub_FFF1612A((uint)((DAT_00008d5d & 0x80) != 0));
  if (iVar2 == 0) {
   sub_FFF0F3E5();
  }
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
 }
 return;
}

/* @@ 0xFFF0FDFC sub_FFF0FDFC | 33B | ghidra | callers(1): sub_FFF0F487 */
void sub_FFF0FDFC(void)
{
 byte bVar2;
 uint uVar1;
 bVar2 = sub_FFF10DB6(7);
 sub_FFF10DB9(bVar2);
 uVar1 = sub_FFF10DEE();
 if (uVar1 == 0) {
  return;
 }
 sub_FFF6BDA3((DAT_00008d5d & 0x80) != 0,1);
 return;
}

/* @@ 0xFFF0FE1D sub_FFF0FE1D | 63B | ghidra | callers(1): sub_FFF0F487 */
void sub_FFF0FE1D(char param_1)
{
 byte bVar2;
 uint uVar1;
 bool bVar3;
 bVar2 = sub_FFF10DB6(0xe);
 sub_FFF10DB9(bVar2);
 uVar1 = sub_FFF10DEE();
 if (uVar1 != 0) {
  uVar1 = (uint)((DAT_00008d5d & 0x80) != 0);
  if (param_1 == '\x06') {
   uVar1 = sub_FFF4B361(uVar1);
  }
  else {
   bVar3 = sub_FFF4B3A5(uVar1);
   uVar1 = (uint)bVar3;
  }
  if (uVar1 == 0) {
   sub_FFF0F3E5();
  }
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
 }
 return;
}

/* @@ 0xFFF0FE5C sub_FFF0FE5C | 47B | ghidra | callers(1): sub_FFF0F487 */
void sub_FFF0FE5C(void)
{
 byte bVar2;
 uint uVar1;
 bool bVar3;
 bVar2 = sub_FFF10DB6(0xe);
 sub_FFF10DB9(bVar2);
 uVar1 = sub_FFF10DEE();
 if (uVar1 != 0) {
  bVar3 = sub_FFF2CE24((uint)((DAT_00008d5d & 0x80) != 0));
  if (!bVar3) {
   sub_FFF0F3E5();
  }
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
 }
 return;
}

/* @@ 0xFFF0FE8B sub_FFF0FE8B | 69B | ghidra | callers(12): sub_FFF0FC3C, sub_FFF0FF15, sub_FFF0FF68, sub_FFF10000, sub_FFF10061 */
bool sub_FFF0FE8B(byte *param_1,byte param_2,byte param_3,char param_4,undefined4 param_5)
{
 byte bVar1;
 byte bVar2;
 bVar1 = *param_1;
 if (param_5._0_1_ == '\0') {
  bVar2 = bVar1 - param_4;
  if ((bVar1 < bVar2) || (bVar2 < param_2)) {
   bVar2 = param_2;
  }
 }
 else {
  bVar2 = param_4 + bVar1;
  if ((bVar2 < bVar1) || (param_3 < bVar2)) {
   bVar2 = param_3;
  }
 }
 if (bVar2 != bVar1) {
  *param_1 = bVar2;
 }
 return bVar2 != bVar1;
}

/* @@ 0xFFF0FED0 sub_FFF0FED0 | 69B | ghidra | callers(2): sub_FFF0FC3C, sub_FFF2C2D2 */
bool sub_FFF0FED0(ushort *param_1,ushort param_2,ushort param_3,short param_4,undefined4 param_5)
{
 ushort uVar1;
 ushort uVar2;
 uVar1 = *param_1;
 if (param_5._0_1_ == '\0') {
  uVar2 = uVar1 - param_4;
  if ((uVar1 < uVar2) || (uVar2 < param_2)) {
   uVar2 = param_2;
  }
 }
 else {
  uVar2 = param_4 + uVar1;
  if ((uVar2 < uVar1) || (param_3 < uVar2)) {
   uVar2 = param_3;
  }
 }
 if (uVar2 != uVar1) {
  *param_1 = uVar2;
 }
 return uVar2 != uVar1;
}

/* @@ 0xFFF0FF15 sub_FFF0FF15 | 83B | ghidra | callers(1): sub_FFF0F487 */
void sub_FFF0FF15(void)
{
 byte bVar2;
 uint uVar1;
 char cVar3;
 bool bVar4;
 undefined4 uVar5;
 bVar2 = sub_FFF10DB6(0xe);
 sub_FFF10DB9(bVar2);
 uVar1 = sub_FFF10DEE();
 if (uVar1 == 0) {
  return;
 }
 uVar5 = 0xfff0ff28;
 cVar3 = sub_FFF11D35();
 if (cVar3 != '\0') {
  sub_FFF11A3B();
  return;
 }
 bVar4 = sub_FFF0FE8B(&DAT_0000c10e,0,0xf,DAT_00008d59,
           CONCAT13((DAT_00008d5d & 0x80) != 0,(int3)uVar5));
 if (bVar4) {
  DAT_0000d5ab = DAT_0000d5ab | 0x50;
  return;
 }
 sub_FFF0F3E5();
 return;
}

/* @@ 0xFFF0FF68 sub_FFF0FF68 | 80B | ghidra | callers(2): sub_FFF0FFB8, sub_FFF0FFC5 */
void sub_FFF0FF68(byte *param_1,byte param_2,byte param_3)
{
 byte bVar2;
 uint uVar1;
 bool bVar3;
 undefined4 uVar4;
 bVar2 = sub_FFF10DB6(1);
 sub_FFF10DB9(bVar2);
 uVar4 = 0xfff0ff7b;
 uVar1 = sub_FFF10DEE();
 if (uVar1 != 0) {
  bVar3 = sub_FFF0FE8B(param_1,param_2,param_3,DAT_00008d59,
            CONCAT13((DAT_00008d5d & 0x80) != 0,(int3)uVar4));
  if (bVar3) {
   DAT_0000d5ab = DAT_0000d5ab | 0x50;
   return;
  }
  sub_FFF0F3E5();
 }
 return;
}

/* @@ 0xFFF0FFB8 sub_FFF0FFB8 | 13B | ghidra | callers(1): sub_FFF0F487 */
void sub_FFF0FFB8(void)
{
 sub_FFF0FF68(&DAT_0000c111,0,0xff);
 return;
}

/* @@ 0xFFF0FFC5 sub_FFF0FFC5 | 25B | ghidra | callers(1): sub_FFF0F487 */
void sub_FFF0FFC5(void)
{
 char cVar1;
 cVar1 = sub_FFF11D35();
 if (cVar1 == '\0') {
  sub_FFF0FF68(&DAT_0000c110,0,0xff);
  return;
 }
 sub_FFF11A3B();
 return;
}

/* @@ 0xFFF0FFDE sub_FFF0FFDE | 34B | ghidra | callers(1): sub_FFF0F487 */
void sub_FFF0FFDE(void)
{
 byte bVar2;
 bool bVar3;
 uint uVar1;
 char cVar4;
 undefined4 uVar5;
 bVar2 = sub_FFF0E479(DAT_0000d5f2 & 0xf);
 if (((DAT_0000d3be & 0x80) == 0) && (bVar3 = sub_FFF2149F((uint)bVar2), bVar3)) {
  bVar2 = sub_FFF10DB6(1);
  sub_FFF10DB9(bVar2);
  uVar1 = sub_FFF10DEE();
  if (uVar1 != 0) {
   cVar4 = sub_FFF11D35();
   if (cVar4 != '\0') {
    sub_FFF11A3B();
    return;
   }
   uVar5 = 0xfff1001e;
   DAT_0000c19e = sub_FFF214F3('\x01');
   bVar3 = sub_FFF0FE8B((byte *)&DAT_0000c19e,1,0xff,DAT_00008d59,
             CONCAT13((DAT_00008d5d & 0x80) != 0,(int3)uVar5));
   if (bVar3) {
    DAT_0000d5ab = DAT_0000d5ab | 0x50;
    return;
   }
   sub_FFF0F3E5();
   return;
  }
 }
 return;
}

/* @@ 0xFFF10000 sub_FFF10000 | 97B | ghidra | callers(1): sub_FFF0FFDE */
void sub_FFF10000(undefined1 param_1)
{
 byte bVar2;
 uint uVar1;
 char cVar3;
 bool bVar4;
 undefined4 uVar5;
 bVar2 = sub_FFF10DB6(param_1);
 sub_FFF10DB9(bVar2);
 uVar1 = sub_FFF10DEE();
 if (uVar1 == 0) {
  return;
 }
 cVar3 = sub_FFF11D35();
 if (cVar3 != '\0') {
  sub_FFF11A3B();
  return;
 }
 uVar5 = 0xfff1001e;
 DAT_0000c19e = sub_FFF214F3('\x01');
 bVar4 = sub_FFF0FE8B((byte *)&DAT_0000c19e,1,0xff,DAT_00008d59,
           CONCAT13((DAT_00008d5d & 0x80) != 0,(int3)uVar5));
 if (bVar4) {
  DAT_0000d5ab = DAT_0000d5ab | 0x50;
  return;
 }
 sub_FFF0F3E5();
 return;
}

/* @@ 0xFFF10061 sub_FFF10061 | 124B | ghidra | callers(1): sub_FFF0F487 */
void sub_FFF10061(void)
{
 byte bVar2;
 uint uVar1;
 char cVar3;
 bool bVar4;
 undefined4 uVar5;
 bVar2 = sub_FFF10DB6(0xe);
 sub_FFF10DB9(bVar2);
 uVar1 = sub_FFF10DEE();
 if (uVar1 != 0) {
  cVar3 = sub_FFF11D35();
  if (cVar3 != '\0') {
   sub_FFF11A3B();
   return;
  }
  uVar5 = 0xfff10086;
  bVar2 = sub_FFF0E479(DAT_0000d5f2 & 0xf);
  uVar1 = (uint)bVar2;
  if ((((uVar1 == 4) || (uVar1 == 6)) || (uVar1 == 5)) ||
   (bVar4 = sub_FFF0FE8B(&DAT_0000c17e + uVar1 * 3 + (uint)DAT_0000d5ff,0,0xd,DAT_00008d59,
              CONCAT13((DAT_00008d5d & 0x80) != 0,(int3)uVar5)), !bVar4)) {
   sub_FFF0F3E5();
   return;
  }
  DAT_0000d5ab = DAT_0000d5ab | 0x50;
 }
 return;
}

/* @@ 0xFFF100DD sub_FFF100DD | 157B | ghidra | callers(1): sub_FFF0F487 */
void sub_FFF100DD(void)
{
 byte bVar4;
 uint uVar1;
 char cVar5;
 byte *pbVar2;
 undefined4 uVar3;
 bool bVar6;
 undefined4 uVar7;
 if ((DAT_0000c101 & 4) == 0) {
  bVar4 = sub_FFF10DB6(0xe);
  sub_FFF10DB9(bVar4);
  uVar1 = sub_FFF10DEE();
  if (uVar1 != 0) {
   cVar5 = sub_FFF11D35();
   if (cVar5 != '\0') goto LAB_fff10170;
   sub_FFF3E934();
   sub_FFF3EA12();
   pbVar2 = (byte *)sub_FFF23764(0xd5c1);
   uVar7 = 0xfff10140;
   uVar3 = sub_FFF0E601(DAT_0000d60f);
   bVar6 = sub_FFF0FE8B(pbVar2,0,(byte)uVar3,DAT_00008d59,
             CONCAT13((DAT_00008d5d & 0x80) != 0,(int3)uVar7));
   if (bVar6) {
    sub_FFF3EEF8();
    return;
   }
   sub_FFF0F3E5();
  }
 }
 else {
  bVar4 = sub_FFF10DB6(7);
  sub_FFF10DB9(bVar4);
  uVar1 = sub_FFF10DEE();
  if (uVar1 != 0) {
   cVar5 = sub_FFF11D35();
   if (cVar5 == '\0') {
    sub_FFF422C0();
    return;
   }
LAB_fff10170:
   sub_FFF11A3B();
   return;
  }
 }
 return;
}

/* @@ 0xFFF1017A sub_FFF1017A | 84B | ghidra | callers(1): sub_FFF0F487 */
void sub_FFF1017A(void)
{
 byte bVar2;
 uint uVar1;
 char cVar3;
 bool bVar4;
 undefined4 uVar5;
 bVar2 = sub_FFF10DB6(0xe);
 sub_FFF10DB9(bVar2);
 uVar1 = sub_FFF10DEE();
 if (uVar1 == 0) {
  return;
 }
 cVar3 = sub_FFF11D35();
 if (cVar3 != '\0') {
  sub_FFF11A3B();
  return;
 }
 sub_FFF3E934();
 uVar5 = 0xfff1019c;
 sub_FFF3EA12();
 bVar4 = sub_FFF0FE8B(&DAT_0000d5cf,0,99,DAT_00008d59,
           CONCAT13((DAT_00008d5d & 0x80) != 0,(int3)uVar5));
 if (bVar4) {
  sub_FFF3EEF8();
  return;
 }
 sub_FFF0F3E5();
 return;
}

/* @@ 0xFFF101CE sub_FFF101CE | 155B | ghidra | callers(1): sub_FFF0F487 */
void sub_FFF101CE(void)
{
 byte bVar2;
 uint uVar1;
 char cVar3;
 bool bVar4;
 byte *pbVar5;
 bool bVar6;
 undefined4 uVar7;
 bVar2 = sub_FFF10DB6(0xe);
 sub_FFF10DB9(bVar2);
 uVar1 = sub_FFF10DEE();
 if (uVar1 != 0) {
  cVar3 = sub_FFF11D35();
  if (cVar3 != '\0') {
   sub_FFF11A3B();
   return;
  }
  bVar2 = sub_FFF1D6DD();
  cVar3 = DAT_0000d920;
  pbVar5 = &DAT_0000c177 + bVar2;
  uVar7 = 0xfff10202;
  bVar4 = sub_FFF3AFB1(*pbVar5);
  bVar6 = (DAT_00008d5d & 0x80) != 0;
  if ((bool)cVar3 == bVar4) {
   bVar4 = sub_FFF0FE8B(pbVar5,0,10,DAT_00008d59,CONCAT13(bVar6,(int3)uVar7));
   if (!bVar4) {
    sub_FFF0F3E5();
    return;
   }
  }
  else {
   if (bVar6) {
    bVar2 = 9;
    if (cVar3 == '\0') {
     bVar2 = 0;
    }
   }
   else {
    bVar2 = 10;
    if (cVar3 == '\0') {
     bVar2 = 8;
    }
   }
   *pbVar5 = bVar2;
  }
  DAT_0000d920 = sub_FFF3AFB1(*pbVar5);
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
 }
 return;
}

/* @@ 0xFFF10269 sub_FFF10269 | 160B | ghidra | callers(1): sub_FFF0F487 */
void sub_FFF10269(void)
{
 byte bVar2;
 uint uVar1;
 char cVar3;
 byte bVar4;
 bool bVar5;
 undefined4 uVar6;
 bVar2 = sub_FFF10DB6(7);
 sub_FFF10DB9(bVar2);
 uVar1 = sub_FFF10DEE();
 if (uVar1 != 0) {
  cVar3 = sub_FFF11D35();
  if (cVar3 != '\0') {
   sub_FFF11A3B();
   return;
  }
  cVar3 = sub_FFF0E487(DAT_0000d5f2 & 0xf,(DAT_0000d5f3 & 0x80) != 0);
  bVar2 = DAT_0000d5f2;
  uVar6 = 0xfff102ab;
  bVar4 = sub_FFF1A563((int)cVar3);
  bVar5 = sub_FFF0FE8B(&DAT_0000c142 + cVar3 * 3 + (uint)(bVar2 >> 4),0,bVar4,DAT_00008d59,
            CONCAT13((DAT_00008d5d & 0x80) != 0,(int3)uVar6));
  if (bVar5) {
   if ((DAT_0000aafc & 8) != 0) {
    DAT_0000d5a9 = DAT_0000d5a9 | 8;
   }
   sub_FFF1A6AC();
   DAT_0000d5ab = DAT_0000d5ab | 0x50;
   return;
  }
  sub_FFF0F3E5();
 }
 return;
}

/* @@ 0xFFF10309 sub_FFF10309 | 42B | ghidra | callers(1): sub_FFF0F487 */
void sub_FFF10309(void)
{
 byte bVar2;
 uint uVar1;
 char cVar3;
 bVar2 = sub_FFF10DB6(0xe);
 sub_FFF10DB9(bVar2);
 uVar1 = sub_FFF10DEE();
 if (uVar1 == 0) {
  return;
 }
 cVar3 = sub_FFF11D35();
 if (cVar3 == '\0') {
  sub_FFF1F761((uint)((DAT_00008d5d & 0x80) != 0));
  return;
 }
 sub_FFF11A3B();
 return;
}

/* @@ 0xFFF10333 sub_FFF10333 | 193B | ghidra | callers(1): sub_FFF0F487 */
void sub_FFF10333(void)
{
 uint uVar1;
 byte bVar4;
 uint uVar2;
 uint uVar3;
 int iVar5;
 bool bVar6;
 uVar3 = (uint)DAT_00003422;
 uVar1 = (uint)DAT_00003420;
 bVar4 = sub_FFF10DB6(0xe);
 sub_FFF10DB9(bVar4);
 uVar2 = sub_FFF10DEE();
 if (uVar2 != 0) {
  bVar6 = (DAT_00008d5d & 0x80) != 0;
  if ((int)uVar3 >> 2 == (int)uVar1 >> 2) {
   DAT_0000d666 = (byte)DAT_00003420;
   sub_FFF5677A(bVar6);
   iVar5 = ((int)(uint)DAT_0000d666 >> 2) << 2;
   DAT_00003422 = (ushort)iVar5;
   DAT_00003420 = (ushort)DAT_0000d666;
   if ((iVar5 >> 2 != (int)uVar3 >> 2) && ((int)(DAT_00003426 - 1) < (int)(uint)DAT_00003424)) {
    sub_FFF2B8AD(-1);
   }
  }
  else {
   if (bVar6) {
    uVar3 = (uint)DAT_00003422;
   }
   else {
    uVar1 = (uint)DAT_00003424;
    uVar3 = (uint)(ushort)(DAT_00003422 + 3);
    uVar3 = (uVar3 < uVar1) * uVar3 + (uVar3 >= uVar1) * uVar1;
   }
   DAT_00003420 = (ushort)uVar3;
   DAT_0000d666 = (byte)uVar3;
   sub_FFF56828(uVar3 & 3);
  }
  if ((DAT_0000d7c5 & 0x40) != 0) {
   DAT_0000d7c5 = DAT_0000d7c5 & 0xbf;
  }
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
 }
 return;
}

/* @@ 0xFFF103F4 sub_FFF103F4 | 147B | ghidra | callers(1): sub_FFF0F487 */
void sub_FFF103F4(void)
{
 bool bVar2;
 byte bVar3;
 uint uVar1;
 if (((((DAT_0000d5a8 & 0x80) == 0) && ((DAT_0000d5a8 & 0x40) == 0)) &&
   (bVar2 = sub_FFF5A82B(), !bVar2)) &&
  (((DAT_0000c0cf & 0x10) == 0 && (bVar2 = sub_FFF2103B(), !bVar2)))) {
  if ((DAT_0000c101 & 0x80) == 0) {
   bVar3 = sub_FFF10DB6(0xe);
   sub_FFF10DB9(bVar3);
   uVar1 = sub_FFF10DEE();
   if (uVar1 != 0) {
    sub_FFF4CB5E((uint)((DAT_00008d5d & 0x80) != 0));
    return;
   }
  }
  else {
   bVar3 = sub_FFF10DB6(7);
   sub_FFF10DB9(bVar3);
   uVar1 = sub_FFF10DEE();
   if (uVar1 != 0) {
    if (DAT_0000c3f1 == '\0') {
     sub_FFF39EE5();
     return;
    }
    DAT_0000c106 = (DAT_00008d5d & 0x80) != 0;
    DAT_0000d5c0 = 1;
    return;
   }
  }
 }
 return;
}

/* @@ 0xFFF10487 sub_FFF10487 | 91B | ghidra | callers(1): sub_FFF0F487 */
void sub_FFF10487(void)
{
 bool bVar2;
 byte bVar3;
 uint uVar1;
 if (((DAT_0000c0cf & 0x10) == 0) && (bVar2 = sub_FFF2103B(), !bVar2)) {
  if ((DAT_0000c101 & 0x80) == 0) {
   sub_FFF0F3E5();
  }
  else {
   bVar3 = sub_FFF10DB6(7);
   sub_FFF10DB9(bVar3);
   uVar1 = sub_FFF10DEE();
   if (uVar1 != 0) {
    if (DAT_0000c3f1 == '\0') {
     sub_FFF39EE5();
     return;
    }
    if ((DAT_00008d5d & 0x80) == 0) {
     DAT_0000c100 = DAT_0000c100 & 0xef;
    }
    else {
     DAT_0000c100 = DAT_0000c100 | 0x10;
    }
    DAT_0000d5c0 = 1;
    return;
   }
  }
 }
 return;
}

