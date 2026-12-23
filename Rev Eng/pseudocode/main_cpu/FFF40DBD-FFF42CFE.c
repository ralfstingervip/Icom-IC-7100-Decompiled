/* @@ 0xFFF40DBD sub_FFF40DBD | 126B | ghidra | callers(1): sub_FFF40B62 */
void sub_FFF40DBD(char param_1)
{
 char cVar1;
 uint uVar2;
 byte bVar3;
 cVar1 = DAT_00000a87;
 uVar2 = (uint)DAT_00000a38._0_1_;
 if (param_1 < '\0') {
  uVar2 = uVar2 + 4;
 }
 DAT_00000a38._2_2_ = *(short *)(&DAT_fff8cd04 + (uVar2 & 7) * 4) + DAT_00000a38._2_2_;
 DAT_00000a3c = *(short *)(&PTR_DAT_fff8cd06 + (uVar2 & 7)) + DAT_00000a3c;
 if (DAT_00000a87 == '\x02') {
  bVar3 = 7;
 }
 else if (DAT_00000a87 == '\x01') {
  bVar3 = 0x3f;
 }
 else {
  bVar3 = 0x1f;
 }
 DAT_00000a38._0_1_ = DAT_00000a38._0_1_ + 1 & bVar3;
 if (DAT_00000a38._0_1_ == 0) {
  DAT_00000a34._0_1_ = 1;
  *(short *)((uint)DAT_00000a38._1_1_ * 2 + 0xa3e) = DAT_00000a38._2_2_;
  *(short *)((uint)DAT_00000a38._1_1_ * 2 + 0xa60) = DAT_00000a3c;
  bVar3 = 8;
  if (cVar1 == '\x02') {
   bVar3 = 0x11;
  }
  DAT_00000a38._1_1_ = DAT_00000a38._1_1_ + 1;
  if (bVar3 <= DAT_00000a38._1_1_) {
   DAT_00000a38._1_1_ = 0;
  }
  DAT_00000a38._2_2_ = 0;
  DAT_00000a3c = 0;
 }
 return;
}

/* @@ 0xFFF40E3B sub_FFF40E3B | 26B | ghidra | callers(1): sub_FFF40E55 */
void sub_FFF40E3B(byte param_1)
{
 if (param_1 < (byte)DAT_00000a82) {
  DAT_00000a34._1_1_ = 0;
  return;
 }
 if (DAT_00000a82._0_1_ < param_1) {
  DAT_00000a34._1_1_ = 1;
 }
 return;
}

/* @@ 0xFFF40E55 sub_FFF40E55 | 229B | ghidra | callers(1): sub_FFF40A98 */
void sub_FFF40E55(void)
{
 char cVar1;
 short sVar3;
 uint uVar2;
 short sVar5;
 uint uVar4;
 int iVar6;
 int iVar7;
 short *psVar8;
 if ((DAT_00000a89 == '\x03') || (DAT_00000a89 == '\x04')) {
  cVar1 = DAT_00003735;
 }
 else {
  cVar1 = DAT_00000a34._0_1_;
 }
 if (cVar1 != '\0') {
  DAT_00000a84 = DAT_00000a84 + '\x01';
  DAT_00000a34._0_1_ = '\0';
  DAT_00003735 = '\0';
  if ((DAT_00000a89 == '\x03') || (DAT_00000a89 == '\x04')) {
   sVar3 = DAT_0000372c;
   sVar5 = DAT_0000372e;
  }
  else {
   sVar3 = 0;
   sVar5 = 0;
   if (DAT_00000a87 == '\x02') {
    iVar7 = 0x11;
   }
   else {
    iVar7 = 8;
   }
   psVar8 = (short *)&DAT_00000a3e;
   for (iVar6 = 0; iVar6 < iVar7; iVar6 = iVar6 + 1) {
    sVar3 = sVar3 + *psVar8;
    sVar5 = sVar5 + psVar8[0x11];
    psVar8 = psVar8 + 1;
   }
  }
  if (sVar3 < 0) {
   sVar3 = -sVar3;
  }
  if (sVar5 < 0) {
   sVar5 = -sVar5;
  }
  uVar2 = (uint)sVar3;
  uVar4 = (uint)sVar5;
  if ((DAT_00000a89 != '\x03') && (DAT_00000a89 != '\x04')) {
   if (DAT_00000a87 == '\x02') {
    uVar2 = (int)uVar2 >> 3;
    uVar4 = (int)uVar4 >> 3;
   }
   else if (DAT_00000a87 == '\x01') {
    uVar2 = (int)uVar2 >> 5;
    uVar4 = (int)uVar4 >> 5;
   }
   else {
    uVar2 = (int)uVar2 >> 4;
    uVar4 = (int)uVar4 >> 4;
   }
  }
  uVar2 = sub_FFF40F3A(uVar2 & 0xff,uVar4 & 0xff);
  if (((DAT_00000a89 == '\a') && (DAT_00000a86 == '\0')) &&
   (DAT_00000a85 = DAT_00000a85 + 1, 7 < DAT_00000a85)) {
   DAT_00000a86 = '\x01';
  }
  sub_FFF40E3B((byte)uVar2);
 }
 if ((DAT_00000a89 == '\x01') || (DAT_00000a89 == '\a')) {
  sub_FFF40D67();
  return;
 }
 if ((DAT_00000a89 != '\x02') && ((DAT_00000a89 != '\b' && (DAT_00000a89 != '\x04')))) {
  DAT_00000afc = (undefined1)DAT_00000a34;
 }
 return;
}

/* @@ 0xFFF40F3A sub_FFF40F3A | 26B | ghidra | callers(1): sub_FFF40E55 */
uint sub_FFF40F3A(uint param_1,uint param_2)
{
 uint uVar1;
 uVar1 = param_1 - param_2;
 if ((param_1 & 0xff) < (param_2 & 0xff)) {
  uVar1 = -(uVar1 & 0xff);
 }
 return ((int)(uVar1 & 0xff) >> 1) + (param_1 & 0xff) + (param_2 & 0xff) & 0xff;
}

/* @@ 0xFFF40F54 sub_FFF40F54 | 21B | ghidra | callers(1): sub_FFF40B62 */
int sub_FFF40F54(char param_1)
{
 short sVar1;
 sVar1 = (short)DAT_00003736._0_1_;
 DAT_00003736._0_1_ = param_1;
 return (int)(char)((int)sVar1 - (int)param_1 >> 1);
}

/* @@ 0xFFF40F69 sub_FFF40F69 | 45B | ghidra | callers(1): sub_FFF40B62 */
int sub_FFF40F69(char param_1)
{
 char cVar1;
 int iVar2;
 cVar1 = DAT_00003766;
 iVar2 = (int)(short)(char)(&DAT_00003764)[DAT_00003768 & 1] - (int)param_1 >> 1;
 (&DAT_00003764)[DAT_00003768 & 1] = param_1;
 DAT_00003766 = (char)iVar2;
 return (int)(char)((int)(short)cVar1 - (int)(short)iVar2 >> 1);
}

/* @@ 0xFFF40F96 sub_FFF40F96 | 125B | ghidra | callers(1): sub_FFF40B62 */
int sub_FFF40F96(char param_1)
{
 char cVar1;
 uint uVar2;
 short sVar3;
 short sVar4;
 byte bVar5;
 cVar1 = (&DAT_00003758)[DAT_00003769];
 (&DAT_00003758)[DAT_00003769] = param_1;
 uVar2 = (uint)DAT_00003768;
 sVar4 = (&DAT_00003736)[DAT_00003767];
 (&DAT_00003736)[DAT_00003767] = (short)param_1 - (short)cVar1;
 sVar4 = ((short)param_1 - (short)cVar1) + sVar4;
 sVar3 = (&DAT_00003744)[uVar2];
 (&DAT_00003744)[uVar2] = sVar4;
 sVar4 = sVar4 + sVar3;
 sVar3 = *(short *)(&DAT_0000374c + uVar2 * 2);
 *(short *)(&DAT_0000374c + uVar2 * 2) = sVar4;
 sVar4 = sVar4 + sVar3;
 bVar5 = DAT_00003767 + 1;
 sVar3 = (&DAT_00003754)[uVar2 & 1];
 DAT_00003767 = bVar5;
 (&DAT_00003754)[uVar2 & 1] = sVar4;
 if (6 < bVar5) {
  DAT_00003767 = 0;
 }
 DAT_00003768 = DAT_00003768 + 1;
 if (3 < DAT_00003768) {
  DAT_00003768 = 0;
 }
 DAT_00003769 = DAT_00003769 + 1;
 if (0xb < DAT_00003769) {
  DAT_00003769 = 0;
 }
 return (int)(short)(sVar3 + sVar4);
}

/* @@ 0xFFF41013 sub_FFF41013 | 92B | ghidra | callers(1): sub_FFF40B62 */
int sub_FFF41013(char param_1)
{
 int iVar1;
 char cVar2;
 iVar1 = ((param_1 + 0x80) * (uint)DAT_00003736 + (int)DAT_0000373c * (uint)DAT_00003738) * 2 -
     (int)DAT_0000373e * (uint)DAT_0000373a;
 DAT_0000373e = DAT_0000373c;
 DAT_0000373c = (short)((uint)iVar1 >> 0x10);
 iVar1 = (iVar1 >> 0x10) * 0x39;
 DAT_0000374a = (short)((uint)(DAT_0000374a * 0xd651) >> 0x10) + (short)((uint)iVar1 >> 8);
 iVar1 = ((iVar1 >> 8) - (DAT_0000374a * 0x29af >> 0x10)) * 100;
 if (iVar1 < 0) {
  cVar2 = (iVar1 < -0x3c) * -0x3c + (iVar1 >= -0x3c) * (char)iVar1;
 }
 else {
  cVar2 = (0x3c < iVar1) * '<' + (0x3c >= iVar1) * (char)iVar1;
 }
 return (int)cVar2;
}

/* @@ 0xFFF4106F sub_FFF4106F | 57B | ghidra | callers(1): sub_FFF40D67 | strings: o\J@ */
uint sub_FFF4106F(char param_1)
{
 uint uVar1;
 int iVar2;
 uint uVar3;
 iVar2 = (int)DAT_00003748;
 DAT_00003748 = DAT_00003746;
 iVar2 = ((int)param_1 * (uint)_DAT_00003740 + (int)DAT_00003746 * (uint)DAT_00003742 * 2) -
     iVar2 * (uint)DAT_00003744;
 uVar1 = (uint)(byte)(&DAT_fff9cc40)[DAT_0000374c];
 uVar3 = iVar2 >> 0x10;
 DAT_00003746 = (short)((uint)iVar2 >> 0x10);
 if (uVar1 != 0 && (uVar1 != 0x80000000 || uVar3 != 0xffffffff)) {
  uVar3 = (int)uVar3 / (int)uVar1;
 }
 if ((int)uVar3 < 0) {
  uVar3 = -uVar3;
 }
 return uVar3 & 0xff;
}

/* @@ 0xFFF410A8 sub_FFF410A8 | 203B | ghidra | callers(1): sub_FFF41173 */
undefined4 sub_FFF410A8(short *param_1,short *param_2,uint param_3)
{
 short *psVar1;
 short *psVar2;
 uint uVar3;
 short sVar4;
 uint uVar5;
 int iVar6;
 short local_20 [4];
 psVar2 = local_20;
 uVar5 = (param_3 & 0xffff) * 0x1797d;
 iVar6 = 0;
 uVar3 = uVar5 >> 0x13;
 local_20[0] = 0;
 local_20[1] = 0;
 local_20[2] = 0;
 local_20[3] = 0;
 psVar1 = local_20 + 2;
 do {
  uVar3 = uVar3 + iVar6 & 0xffff;
  if (uVar3 < 0x201) {
   *psVar2 = *(short *)(&DAT_fff8cd24 + uVar3 * 2);
   sVar4 = *(short *)(&DAT_fff8d124 + uVar3 * -2);
LAB_fff41121:
   *psVar1 = sVar4;
  }
  else {
   if (uVar3 < 0x400) {
    uVar3 = uVar3 - 0x200 & 0xffff;
    sVar4 = *(short *)(&DAT_fff8cd24 + uVar3 * 2);
    *psVar2 = *(short *)(&DAT_fff8d124 + uVar3 * -2);
    sVar4 = -sVar4;
   }
   else {
    if (uVar3 < 0x601) {
     uVar3 = uVar3 - 0x400 & 0xffff;
     *psVar2 = -*(short *)(&DAT_fff8cd24 + uVar3 * 2);
     sVar4 = -*(short *)(&DAT_fff8d124 + uVar3 * -2);
     goto LAB_fff41121;
    }
    if (0x7ff < uVar3) {
     return 0;
    }
    uVar3 = uVar3 - 0x600 & 0xffff;
    *psVar2 = -*(short *)(&DAT_fff8d124 + uVar3 * -2);
    sVar4 = *(short *)(&DAT_fff8cd24 + uVar3 * 2);
   }
   *psVar1 = sVar4;
  }
  iVar6 = iVar6 + 1;
  psVar2 = psVar2 + 1;
  psVar1 = psVar1 + 1;
  if (1 < iVar6) {
   uVar3 = uVar5 >> 0x10 & 7;
   *param_1 = (short)((int)(((int)local_20[1] - (int)local_20[0]) * uVar3) >> 3) + local_20[0];
   *param_2 = (short)((int)(((int)local_20[3] - (int)local_20[2]) * uVar3) >> 3) + local_20[2];
   return 1;
  }
 } while( true );
}

/* @@ 0xFFF41173 sub_FFF41173 | 133B | ghidra | callers(1): sub_FFF408D6 */
void sub_FFF41173(uint param_1)
{
 int iVar1;
 short local_c [2];
 short local_8 [2];
 local_8[0] = 0;
 local_c[0] = 0;
 iVar1 = sub_FFF410A8(local_8,local_c,param_1 & 0xffff);
 if (iVar1 != 0) {
  DAT_00003736 = (undefined2)((local_8[0] * 0xe4a0) / 0x8000);
  DAT_00003738 = (undefined2)((local_c[0] * 0xe4a0) / 0x8000);
  DAT_0000373a = 0xcc2d;
 }
 iVar1 = sub_FFF410A8(local_8,local_c,param_1 & 0xffff);
 if (iVar1 != 0) {
  _DAT_00003740 =
    (undefined2)(((int)local_8[0] * (int)(&PTR_DAT_fff875a0)[(uint)DAT_0000374c * 2]) / 0x8000)
  ;
  DAT_00003742 = (undefined2)
         (((int)local_c[0] * (int)(&PTR_DAT_fff875a0)[(uint)DAT_0000374c * 2]) / 0x8000);
  DAT_00003744 = (undefined2)*(undefined4 *)(&DAT_fff875a4 + (uint)DAT_0000374c * 8);
 }
 return;
}

/* @@ 0xFFF411F8 sub_FFF411F8 | 321B | ghidra | callers(1): sub_FFF41339 */
uint sub_FFF411F8(char param_1)
{
 byte bVar1;
 char cVar2;
 bool bVar3;
 bool bVar4;
 uint uVar5;
 bool bVar6;
 bool bVar7;
 bool bVar8;
 uVar5 = 0;
 cVar2 = sub_FFF40572(0);
 bVar7 = cVar2 != '\0';
 cVar2 = sub_FFF40572(1);
 bVar8 = cVar2 != '\0';
 if ((bVar7) || (bVar8)) {
  bVar4 = false;
  bVar6 = false;
  if (bVar7) {
   bVar4 = sub_FFF42218(DAT_0000d5e8);
  }
  if (bVar8) {
   bVar1 = DAT_0008c043;
   bVar6 = (bVar1 & 0x80) != 0;
  }
  bVar3 = sub_FFF421AC(DAT_0000d5e8);
  if ((((bVar3) && ((DAT_0000079c & 4) == 0)) ||
    ((!bVar6 && (bVar3 = sub_FFF421AC(DAT_0000d5e8), bVar3)))) ||
   ((bVar4 == false && ((DAT_0000079c & 4) == 0)))) {
   if (bVar8) {
    sub_FFF4311E();
    _DAT_0000078c = _DAT_0000078c | 0x400;
    sub_FFF36573((uint)_DAT_0000078c);
    sub_FFF4050A(2,399);
    do {
     bVar1 = DAT_0008c043;
     bVar6 = (bVar1 & 0x80) != 0;
     if (!bVar6) break;
     cVar2 = sub_FFF40572(2);
    } while (cVar2 == '\0');
   }
   if (bVar7) {
    if ((param_1 != '\0') || (bVar6)) {
     bVar4 = false;
    }
    else {
     sub_FFF4311E();
     sub_FFF421E2(DAT_0000d5e8,0);
     sub_FFF36573((uint)_DAT_0000078c);
     sub_FFF4050A(2,0x133);
     do {
      bVar4 = sub_FFF42218(DAT_0000d5e8);
      if (!bVar4) break;
      cVar2 = sub_FFF40572(2);
     } while (cVar2 == '\0');
    }
   }
  }
  if ((bVar7) && (bVar4 != false)) {
   uVar5 = 1;
  }
  if ((bVar8) && (bVar6)) {
   uVar5 = uVar5 | 2;
  }
 }
 if ((!bVar7) || (!bVar8)) {
  DAT_0000da90 = 0;
 }
 return uVar5;
}

/* @@ 0xFFF41339 sub_FFF41339 | 960B | ghidra | callers(1): sub_FFF28C7C */
void sub_FFF41339(void)
{
 bool bVar1;
 ushort uVar2;
 bool bVar3;
 ushort uVar4;
 int iVar5;
 char cVar8;
 char cVar9;
 bool bVar10;
 int iVar6;
 uint uVar7;
 bool bVar11;
 byte bVar12;
 ushort local_20;
 sub_FFF44643();
 iVar5 = sub_FFF505AE();
 uVar4 = _DAT_0000da8e;
 bVar3 = false;
 bVar1 = false;
 bVar11 = false;
 DAT_0000da90 = 1;
 if (((DAT_00008912 & 0x80) != 0 || (DAT_0000da92 & 0x80) != 0) || (DAT_0000da92 & 0x40) != 0) {
  DAT_0000da90 = 1;
  return;
 }
 cVar8 = sub_FFF0E479(DAT_0000d5f9 & 0xf);
 if ((DAT_0000d5a8 & 0x20) == 0) {
  local_20 = 0;
 }
 else {
  local_20 = 0x8000;
 }
 cVar9 = sub_FFF68827();
 if ((cVar9 != '\0') &&
  (((((cVar8 == '\0' || (cVar8 == '\x03')) || (cVar8 == '\x04')) || (cVar8 == '\x05')) &&
   (((DAT_0000d5fa & 0x80) == 0 && (bVar10 = sub_FFF1860C(), bVar10)))))) {
  local_20 = local_20 | 4;
 }
 if ((((DAT_0000d5f8 & 0x80) == 0) && (DAT_0000c2c0 == '\0')) &&
  (cVar9 = sub_FFF435AA(), cVar9 == '\0')) {
  uVar7 = sub_FFF3F6B0();
  iVar6 = sub_FFF3F4D5(uVar7);
  if (cVar8 == '\x01') {
   if ((DAT_0000c0d5 != '\0') && (iVar6 = sub_FFF36DD6(), iVar6 == 0)) {
    if (((DAT_0000d5a8 & 0x10) == 0) &&
     (((DAT_0000d5a9 & 0x20) == 0 && ((DAT_0000d5aa & 4) == 0)))) {
     if (((DAT_0000c0d5 == '\x02') || ((uVar4 & 0x2000) == 0)) ||
      (DAT_00002ccc <= DAT_000036ea)) goto LAB_fff41534;
    }
    else {
     DAT_000036ea = 0;
    }
    local_20 = local_20 | 0x2000;
   }
  }
  else if (((cVar8 == '\x04') || (cVar8 == '\x05')) && ((DAT_00008d98 & 0x40) != 0)) {
   local_20 = local_20 | 2;
  }
  else if (((cVar8 == '\x02') || (cVar8 == '\x06')) ||
      (((iVar6 == 1 || (iVar6 == 2)) && (cVar8 == '\x03')))) {
   if ((cVar8 == '\x02') && (DAT_00008ce1 != '\0')) {
    local_20 = local_20 | 1;
   }
  }
  else if (((((DAT_0000c0d9 != 0x38) && (DAT_0000c0d9 != 0x3c)) && (DAT_0000c0d9 != 0x36)) &&
      (((bVar10 = sub_FFF68830(), !bVar10 || (cVar9 = sub_FFF68827(), cVar9 == '\0')) &&
       (((DAT_0000d5fa & 0x80) == 0 &&
       ((bVar10 = sub_FFF1860C(), bVar10 && ((DAT_0000c0d0 & 0x80) != 0)))))))) &&
      (iVar6 = sub_FFF36DD6(), iVar6 == 0)) {
   bVar10 = sub_FFF4325D();
   if (bVar10) {
    DAT_0000da43._0_1_ = 0;
LAB_fff4151d:
    local_20 = local_20 | 0x4000;
   }
   else if ((uVar4 & 0x4000) != 0) {
    bVar12 = DAT_0000c41b * '\n' + 2;
    if ((DAT_0000da82._0_1_ & 0x40) != 0) {
     bVar12 = bVar12 + (&DAT_fff9cc4b)[DAT_0000c41e];
    }
    if (DAT_0000da43._0_1_ < bVar12) goto LAB_fff4151d;
   }
  }
 }
LAB_fff41534:
 if (((((DAT_0000d5f8 & 0x80) == 0) && (cVar8 == '\x05')) && (iVar6 = sub_FFF4DD34(), iVar6 != 0))
  && (((uVar4 & 0x20) != 0 ||
    ((((uVar4 & 0x40) == 0 && ((uVar4 & 8) == 0)) &&
     ((iVar6 = sub_FFF4DD08(), iVar6 == 0 || ((DAT_0000da85 & 0x10) == 0)))))))) {
  local_20 = local_20 | 0x20;
 }
 if ((DAT_0000c2c0 == '\0') && (cVar9 = sub_FFF435AA(), cVar9 == '\0')) {
  if (DAT_0000da15 == '\0') {
   if ((DAT_0000b5b9 & 2) != 0) {
    local_20 = local_20 | 0x10;
   }
  }
  else {
   DAT_0000da90 = 0;
  }
 }
 if ((((((local_20 & 4) == 0) && ((local_20 & 2) == 0)) && ((DAT_0000d5f8 & 0x80) == 0)) &&
   (((cVar8 == '\0' || (cVar8 == '\x03')) || (cVar8 == '\x04')))) &&
  ((((DAT_0000d5fa & 0x80) != 0 && (uVar2 = DAT_00088066, uVar2 < 0x137)) &&
   ((DAT_0000c2c0 == '\0' &&
   ((cVar9 = sub_FFF435AA(), cVar9 == '\0' && (iVar6 = sub_FFF36DD6(), iVar6 == 0)))))))) {
  local_20 = local_20 | 0x1000;
 }
 if (((uVar4 != 0) && ((uVar4 & 0x100) == 0)) &&
  (((uVar4 & 0x1000) == 0 || ((DAT_0000aa3a & 0x10) == 0)))) {
  if ((((((DAT_0000d5f8 & 0x80) == 0) && (cVar8 == '\x04')) && ((DAT_0000d5fa & 0x7f) >> 5 == 3))
    && ((DAT_0000da85 & 4) != 0)) && (((uVar4 & 0x200) == 0 || (DAT_0000da1c._0_1_ < 0x5a)))) {
   bVar3 = true;
  }
  if ((((DAT_0000d5f8 & 0x80) == 0) && (cVar8 == '\x05')) &&
   (((uVar4 & 0x40) == 0 && (iVar6 = sub_FFF4DD34(), iVar6 != 0)))) {
   bVar11 = true;
  }
  if ((((DAT_0000d5f8 & 0x80) == 0) && (cVar8 == '\x05')) && (iVar5 == 1)) {
   bVar1 = true;
  }
 }
 if (((local_20 != 0) || ((uVar4 & 0x40) != 0)) ||
  (((((uVar4 & 0x200) != 0 || (((uVar4 & 0x100) != 0 || ((uVar4 & 8) != 0)))) ||
   (DAT_0000c2c0 != '\0')) || (cVar8 = sub_FFF435AA(), cVar8 != '\0')))) goto LAB_fff416a2;
 cVar8 = '\x01';
 if (((!bVar3) && (!bVar1)) && (!bVar11)) {
  cVar8 = '\0';
 }
 uVar7 = sub_FFF411F8(cVar8);
 if ((uVar4 & 0x400) == 0) {
  if ((uVar7 & 1) == 0) {
   if ((uVar7 & 2) == 0) goto LAB_fff416a2;
LAB_fff41699:
   local_20 = 0x400;
   goto LAB_fff416a2;
  }
 }
 else {
  if ((uVar7 & 2) != 0) goto LAB_fff41699;
  if ((uVar7 & 1) == 0) goto LAB_fff416a2;
 }
 local_20 = 0x800;
LAB_fff416a2:
 if (((local_20 == 0) && (bVar3)) && (local_20 = 0x200, (uVar4 & 0x200) == 0)) {
  DAT_0000da1c._0_1_ = 0;
 }
 if (local_20 == 0) {
  if (bVar11) {
   local_20 = 8;
  }
  else if (bVar1) {
   local_20 = 0x40;
  }
 }
 if (((local_20 != uVar4) && (DAT_0000da7a = local_20, local_20 != 0)) &&
  ((uVar4 == 0 && ((bVar11 = sub_FFF3E4C5(), !bVar11 && ((local_20 & 0x20) == 0)))))) {
  sub_FFF429AC();
 }
 return;
}

/* @@ 0xFFF416F9 sub_FFF416F9 | 212B | ghidra | callers(2): sub_FFF28C7C, sub_FFF28ED0 */
void sub_FFF416F9(void)
{
 char cVar2;
 int iVar1;
 cVar2 = sub_FFF0E479(DAT_0000d5f9 & 0xf);
 DAT_0000da7c = sub_FFF41F9C(DAT_0000da7a);
 if (((((DAT_0000da7c == 0) && (_DAT_0000da7e != 0)) && ((_DAT_0000da7e & 0x100) == 0)) &&
   (((((_DAT_0000da7e & 0x1000) == 0 || ((DAT_0000aa3a & 0x10) == 0)) &&
    (((DAT_0000d5f8 & 0x80) == 0 && ((cVar2 == '\x04' && ((DAT_0000d5fa & 0x7f) >> 5 == 3))))))
   && ((DAT_0000da85 & 4) != 0)))) && ((_DAT_0000da7e & 0x200) == 0)) {
  DAT_0000da1c._0_1_ = 0;
  DAT_0000da7c = 0x200;
 }
 if ((((DAT_0000da7c == 0) && (_DAT_0000da7e != 0)) && ((_DAT_0000da7e & 0x100) == 0)) &&
  (((DAT_0000d5f8 & 0x80) == 0 && (cVar2 == '\x05')))) {
  iVar1 = sub_FFF4DD34();
  if ((iVar1 != 0) && ((_DAT_0000da7e & 0x40) == 0)) {
   DAT_0000da7c = DAT_0000da7c | 8;
   return;
  }
  if ((DAT_0000e9de & 1) == 0) {
   DAT_0000da7c = DAT_0000da7c & 0xffbf;
  }
  else {
   DAT_0000da7c = DAT_0000da7c | 0x40;
  }
 }
 return;
}

/* @@ 0xFFF417CD sub_FFF417CD | 126B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF417CD(void)
{
 DAT_0000da7a = 0;
 _DAT_0000da7e = 0;
 DAT_0000da80 = 0;
 DAT_0000da82 = 0;
 DAT_0000da7c = 0;
 _DAT_0000da8e = 0;
 DAT_0000da84 = 0;
 DAT_0000da85 = 0x40;
 sub_FFF41DFC();
 sub_FFF41EC1();
 _DAT_0000da87 = 0;
 DAT_0000d5a9 = DAT_0000d5a9 & 0xfc;
 DAT_0000da8d = 0;
 DAT_0000da15 = 0;
 DAT_0000da91 = 1;
 return;
}

/* @@ 0xFFF4184B sub_FFF4184B | 1385B | ghidra | callers(4): sub_FFF1CD23, sub_FFF28C7C, sub_FFF28ED0, sub_FFF28FBC */
undefined4 sub_FFF4184B(void)
{
 uint uVar1;
 byte bVar2;
 bool bVar7;
 uint uVar3;
 ushort uVar6;
 int iVar4;
 bool bVar8;
 undefined4 uVar5;
 short sVar9;
 byte bVar10;
 byte local_14;
 bVar8 = false;
 if ((DAT_0000da7c != 0) && ((DAT_0000da7c & 0x800) == 0)) {
  bVar8 = true;
 }
 bVar7 = sub_FFF421AC(DAT_0000d5e8);
 if (bVar8 != bVar7) {
  bVar7 = sub_FFF421AC(DAT_0000d5e8);
  sub_FFF421E2(DAT_0000d5e8,(uint)!bVar7);
  sub_FFF36573((uint)_DAT_0000078c);
  if (bVar8 == false) {
   if (((((_DAT_0000da7e & 0x200) != 0) || ((_DAT_0000da7e & 0x100) != 0)) ||
     ((_DAT_0000da7e & 0x40) != 0)) || (sVar9 = 0x133, (_DAT_0000da7e & 8) != 0)) {
    sVar9 = 0x999;
   }
   sub_FFF4050A(0,sVar9);
  }
 }
 bVar8 = false;
 if ((DAT_0000da7c != 0) && ((DAT_0000da7c & 0x400) == 0)) {
  bVar8 = true;
 }
 if (bVar8 != ((DAT_0000079c & 4) == 0)) {
  if ((bool)(~((DAT_0000079c & 4) == 0) & 1)) {
   _DAT_0000078c = _DAT_0000078c & 0xfbff;
  }
  else {
   _DAT_0000078c = _DAT_0000078c | 0x400;
  }
  sub_FFF36573((uint)_DAT_0000078c);
  if (bVar8 == false) {
   if ((((_DAT_0000da7e & 0x200) != 0) || ((_DAT_0000da7e & 0x100) != 0)) ||
    (((_DAT_0000da7e & 0x40) != 0 || (sVar9 = 399, (_DAT_0000da7e & 8) != 0)))) {
    sVar9 = 0x999;
   }
   sub_FFF4050A(1,sVar9);
  }
 }
 bVar8 = false;
 if ((DAT_0000da7c != 0) && ((DAT_0000da7c & 0x10) == 0)) {
  bVar8 = true;
 }
 bVar7 = (DAT_0000b1f2 & 4) == 0;
 if (bVar8 != bVar7) {
  if ((bool)(~bVar7 & 1)) {
   DAT_0000b1f2 = DAT_0000b1f2 & 0xfb;
  }
  else {
   DAT_0000b1f2 = DAT_0000b1f2 | 4;
  }
  DAT_0000b980 = DAT_0000b980 | 0x10;
  if (bVar7) {
   DAT_0000da15 = 0x1e;
  }
 }
 sub_FFF43139();
 if (DAT_0000da7c != _DAT_0000da7e) {
  if (_DAT_0000da7e == 0) {
   DAT_0000da82 = DAT_0000da7c;
  }
  _DAT_0000da7e = DAT_0000da7c;
  if (DAT_0000da7c != 0) {
   DAT_0000da80 = DAT_0000da7c;
  }
  DAT_0000d5ab = DAT_0000d5ab | 0x60;
 }
 if ((DAT_0000da7a & 0x200) == 0 && (DAT_0000da7c & 0x200) == 0) {
  _DAT_0000da8e = DAT_0000da7a & 0xfdff;
 }
 else {
  _DAT_0000da8e = DAT_0000da7a | 0x200;
 }
 if ((_DAT_0000da8e & 0x40) == 0 && (DAT_0000da7c & 0x40) == 0) {
  _DAT_0000da8e = _DAT_0000da8e & 0xffbf;
 }
 else {
  _DAT_0000da8e = _DAT_0000da8e | 0x40;
 }
 uVar1 = (uint)DAT_0000da84;
 if ((_DAT_0000da8e & 8) == 0 && (DAT_0000da7c & 8) == 0) {
  _DAT_0000da8e = _DAT_0000da8e & 0xfff7;
 }
 else {
  _DAT_0000da8e = _DAT_0000da8e | 8;
 }
 uVar3 = (**(code **)(&DAT_fff875b8 + (uVar1 * 2 + (uint)(DAT_0000da7c != 0)) * 4))();
 if (uVar3 != uVar1) {
  DAT_0000da84 = (byte)uVar3;
  DAT_0000d9fc._0_1_ = 0;
 }
 local_14 = (&DAT_fff9cc43)[uVar3];
 bVar2 = DAT_0000d5f9 & 0xf;
 bVar10 = DAT_0000d5f9 & 0xf;
 if (((local_14 & 0x20) != 0) &&
  (((iVar4 = sub_FFF41DD8(), iVar4 != 0 || (DAT_0000b1c9 != '\0')) ||
   (((DAT_0000b1cb & 0x80) != 0 && (((bVar10 == 1 || (bVar2 == 0)) || (bVar10 == 6)))))))) {
  local_14 = local_14 & 0xe9;
 }
 bVar2 = DAT_0000da85;
 if ((3 < (int)uVar3) && ((int)uVar3 < 7)) {
  if ((DAT_0000da85 & 0x10) == 0) {
   local_14 = local_14 & 0xef;
  }
  if ((DAT_0000da85 & 4) == 0) {
   local_14 = local_14 & 0xfb;
  }
 }
 if (local_14 != DAT_0000da85) {
  DAT_0000da85 = local_14;
  if ((uVar3 == 0) && (sub_FFF36740(), DAT_00000788 != DAT_00000798)) {
   sub_FFF3653D(DAT_00000788);
  }
  bVar10 = DAT_0000d5ab | 0x60;
  if (((local_14 & 0x10) != 0) != ((bVar2 & 0x10) != 0)) {
   bVar10 = DAT_0000d5ab | 0x70;
  }
  DAT_0000d5ab = bVar10;
  bVar8 = (local_14 & 0x40) != 0;
  if (bVar8 != ((bVar2 & 0x40) != 0)) {
   if ((bVar8) && (uVar6 = sub_FFF356B7(), 0x79 < uVar6)) {
    DAT_0000d5a9 = DAT_0000d5a9 | 1;
   }
   DAT_0000d5ab = DAT_0000d5ab | 0x10;
  }
  bVar8 = (local_14 & 0x80) != 0;
  if (bVar8 != ((bVar2 & 0x80) != 0)) {
   if (bVar8) {
    DAT_0000d5a8 = DAT_0000d5a8 | 0x80;
    if ((((((DAT_0000da82 & 0x4000) != 0) || ((DAT_0000da82 & 0x1000) != 0)) ||
      ((DAT_0000da82 & 0x800) != 0)) ||
      (((DAT_0000da82 & 0x400) != 0 || ((DAT_0000da82 & 0x10) != 0)))) ||
     ((DAT_0000da82 & 4) != 0)) {
     sub_FFF0A053();
    }
    sub_FFF1EC80('\0');
    sub_FFF238F8();
    sub_FFF1F5D7();
    sub_FFF22661();
    sub_FFF226EA();
    sub_FFF3ACD7();
    sub_FFF3A18B();
    sub_FFF423A3();
    bVar8 = sub_FFF445DE();
    if ((bVar8) && (DAT_0000c33c != '\x02')) {
     DAT_0000da91 = '\0';
    }
    else {
     DAT_0000da91 = '\x01';
     sub_FFF3D9D0();
     sub_FFF3D9DE();
    }
    sub_FFF0589B();
    sub_FFF34AA5();
    if ((DAT_0000c0d9 < 0x25) || (iVar4 = sub_FFF3BE33(DAT_0000c0d9), iVar4 != 0)) {
     bVar8 = sub_FFF68CB4();
     if (bVar8) {
      DAT_0000da8d = '\x01';
     }
     else {
      sub_FFF3C31E();
     }
    }
    sub_FFF3C51B();
    sub_FFF4C9CA('\0');
    sub_FFF4D633();
    sub_FFF6BEEC();
    if ((DAT_0000d5f2 & 0xf) == 8) {
     sub_FFF4F318();
    }
    sub_FFF11A3B();
    sub_FFF05D70();
    sub_FFF43768();
    sub_FFF36D10();
   }
   else {
    DAT_0000d5a8 = DAT_0000d5a8 & 0x7f;
    sub_FFF1EC80('\0');
    sub_FFF238F8();
    sub_FFF22661();
    sub_FFF226EA();
    sub_FFF3743C('\x01');
    if ((0x24 < DAT_0000c0d9) && (iVar4 = sub_FFF3BE6C(DAT_0000c0d9), iVar4 == 1)) {
     sub_FFF3BF6F();
    }
    if (DAT_0000da91 != '\0') {
     sub_FFF3D9D0();
     sub_FFF3D9DE();
    }
    DAT_0000da8d = '\0';
   }
   sub_FFF3E8D8();
   sub_FFF3E934();
   sub_FFF3EA12();
   sub_FFF3ED2C();
   sub_FFF06F2D();
   sub_FFF3F28A('\0');
   sub_FFF3F511();
   DAT_0000d5ab = DAT_0000d5ab | 0xf0;
  }
 }
 if ((DAT_0000da8d == '\x01') && (bVar8 = sub_FFF68CB4(), !bVar8)) {
  DAT_0000da8d = '\0';
  sub_FFF3C31E();
 }
 sub_FFF505CB();
 if ((DAT_0000d5a8 & 0x80) != 0) {
  sub_FFF44688();
 }
 bVar8 = false;
 if ((((DAT_0000da85 & 0x20) != 0) && (DAT_0000c2b3 != '\0')) && (bVar7 = sub_FFF3F694(), !bVar7))
 {
  bVar8 = true;
 }
 if (((DAT_0000d5ac & 4) != 0) != bVar8) {
  if (bVar8 == false) {
   DAT_0000d5ac = DAT_0000d5ac & 0xfb;
  }
  else {
   DAT_0000d5ac = DAT_0000d5ac | 4;
  }
  DAT_0000d5ab = DAT_0000d5ab | 0x40;
 }
 if ((DAT_0000d5a8 & 0x80) != 0) {
  sub_FFF36D10();
 }
 sub_FFF41E05();
 uVar5 = sub_FFF41ED8();
 return uVar5;
}

/* @@ 0xFFF41CF0 sub_FFF41CF0 | 3B | ghidra | callers(0):  */
undefined1 sub_FFF41CF0(undefined1 param_1)
{
 return param_1;
}

/* @@ 0xFFF41CF3 sub_FFF41CF3 | 3B | ghidra | callers(0):  */
undefined4 sub_FFF41CF3(void)
{
 return 1;
}

/* @@ 0xFFF41CF6 sub_FFF41CF6 | 3B | ghidra | callers(0):  */
undefined4 sub_FFF41CF6(void)
{
 return 7;
}

/* @@ 0xFFF41CF9 sub_FFF41CF9 | 19B | ghidra | callers(0):  */
undefined1 sub_FFF41CF9(undefined1 param_1)
{
 if (6 < DAT_0000d9fc._0_1_) {
  param_1 = 2;
 }
 return param_1;
}

/* @@ 0xFFF41D0C sub_FFF41D0C | 3B | ghidra | callers(0):  */
undefined4 sub_FFF41D0C(void)
{
 return 7;
}

/* @@ 0xFFF41D0F sub_FFF41D0F | 57B | ghidra | callers(0):  */
undefined1 sub_FFF41D0F(undefined1 param_1)
{
 int iVar1;
 iVar1 = sub_FFF3F752(DAT_0000d5e8);
 if ((byte)((&DAT_fff9cc4f)[(byte)(&DAT_0000c2ba)[iVar1]] + 7) <= DAT_0000d9fc._0_1_) {
  param_1 = 3;
 }
 return param_1;
}

/* @@ 0xFFF41D48 sub_FFF41D48 | 26B | ghidra | callers(0):  */
undefined4 sub_FFF41D48(void)
{
 int iVar1;
 undefined4 uVar2;
 iVar1 = sub_FFF125FB();
 if (iVar1 == 0) {
  uVar2 = 6;
 }
 else {
  uVar2 = 5;
  if ((DAT_0000042e & 0x80) != 0) {
   return 4;
  }
 }
 return uVar2;
}

/* @@ 0xFFF41D62 sub_FFF41D62 | 3B | ghidra | callers(0):  */
undefined1 sub_FFF41D62(undefined1 param_1)
{
 return param_1;
}

/* @@ 0xFFF41D65 sub_FFF41D65 | 46B | ghidra | callers(0):  */
undefined1 sub_FFF41D65(undefined1 param_1)
{
 int iVar1;
 iVar1 = sub_FFF125FB();
 if (iVar1 == 0) {
  param_1 = 6;
 }
 else if (((DAT_0000042e & 0x80) == 0) || (0x27 < DAT_0000d9fc._0_1_)) {
  param_1 = 5;
 }
 return param_1;
}

/* @@ 0xFFF41D93 sub_FFF41D93 | 3B | ghidra | callers(0):  */
undefined4 sub_FFF41D93(void)
{
 return 3;
}

/* @@ 0xFFF41D96 sub_FFF41D96 | 19B | ghidra | callers(0):  */
undefined1 sub_FFF41D96(undefined1 param_1)
{
 if (3 < DAT_0000d9fc._0_1_) {
  param_1 = 7;
 }
 return param_1;
}

/* @@ 0xFFF41DA9 sub_FFF41DA9 | 3B | ghidra | callers(0):  */
undefined4 sub_FFF41DA9(void)
{
 return 3;
}

/* @@ 0xFFF41DAC sub_FFF41DAC | 19B | ghidra | callers(0):  */
undefined1 sub_FFF41DAC(undefined1 param_1)
{
 if (9 < DAT_0000d9fc._0_1_) {
  param_1 = 7;
 }
 return param_1;
}

/* @@ 0xFFF41DBF sub_FFF41DBF | 3B | ghidra | callers(0):  */
undefined4 sub_FFF41DBF(void)
{
 return 3;
}

/* @@ 0xFFF41DC2 sub_FFF41DC2 | 19B | ghidra | callers(0):  */
undefined1 sub_FFF41DC2(undefined1 param_1)
{
 if (6 < DAT_0000d9fc._0_1_) {
  param_1 = 0;
 }
 return param_1;
}

/* @@ 0xFFF41DD5 sub_FFF41DD5 | 3B | ghidra | callers(0):  */
undefined4 sub_FFF41DD5(void)
{
 return 1;
}

/* @@ 0xFFF41DD8 sub_FFF41DD8 | 36B | ghidra | callers(2): sub_FFF4184B, sub_FFF41E05 */
undefined4 sub_FFF41DD8(void)
{
 undefined4 uVar1;
 uVar1 = 0;
 if ((((DAT_0000079d & 0x40) != 0) && ((DAT_0000aa3a & 0x10) != 0)) && ((DAT_0000042f & 8) != 0)) {
  uVar1 = 1;
 }
 return uVar1;
}

/* @@ 0xFFF41DFC sub_FFF41DFC | 9B | ghidra | callers(1): sub_FFF417CD */
void sub_FFF41DFC(void)
{
 DAT_0000da86 = DAT_0000da86 & 0x7f;
 return;
}

/* @@ 0xFFF41E05 sub_FFF41E05 | 104B | ghidra | callers(1): sub_FFF4184B */
void sub_FFF41E05(void)
{
 int iVar1;
 bool bVar2;
 bool bVar3;
 if (((DAT_0000da85 & 0x20) == 0) || (iVar1 = sub_FFF41DD8(), iVar1 == 0)) {
  DAT_0000da51._1_1_ = 0;
  bVar3 = (DAT_0000da86 & 0x80) != 0;
  bVar2 = false;
 }
 else {
  bVar3 = (DAT_0000da86 & 0x80) != 0;
  bVar2 = bVar3;
  if (0xe < (byte)DAT_0000da51) {
   DAT_0000da51._1_1_ = 0;
   bVar2 = !bVar3;
  }
 }
 if (bVar2 != bVar3) {
  DAT_0000d5ab = DAT_0000d5ab | 0x20;
  if (bVar3 == false) {
   DAT_0000da86 = DAT_0000da86 | 0x80;
  }
  else {
   DAT_0000da86 = DAT_0000da86 & 0x7f;
  }
 }
 return;
}

/* @@ 0xFFF41E6D sub_FFF41E6D | 84B | ghidra | callers(1): sub_FFF3F28A */
void sub_FFF41E6D(void)
{
 if (DAT_0000c30f == '\x01') {
  if (0x1b < DAT_0000d5e8) {
LAB_fff41ea1:
   if ((DAT_0000079c & 1) == 0) {
    DAT_0000078c = DAT_0000078c & 0xfd | 1;
    return;
   }
   return;
  }
 }
 else if ((DAT_0000c30f == '\x02') && (0x16 < DAT_0000d5e8)) goto LAB_fff41ea1;
 if ((DAT_0000079c & 2) == 0) {
  DAT_0000078c = DAT_0000078c & 0xfe | 2;
  return;
 }
 return;
}

/* @@ 0xFFF41EC1 sub_FFF41EC1 | 23B | ghidra | callers(1): sub_FFF417CD */
void sub_FFF41EC1(void)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = &DAT_0000da89;
 for (iVar2 = 3; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0xff;
  puVar1 = puVar1 + 1;
 }
 DAT_0000da8c = 0xff;
 return;
}

/* @@ 0xFFF41ED8 sub_FFF41ED8 | 196B | ghidra | callers(0):  */
undefined1 * sub_FFF41ED8(void)
{
 bool bVar1;
 byte bVar4;
 byte *pbVar2;
 char cVar5;
 undefined1 *puVar3;
 int iVar6;
 char cVar7;
 byte local_14 [4];
 bVar4 = sub_FFF43A28();
 pbVar2 = local_14;
 bVar1 = false;
 bVar4 = (&DAT_fff873d4)[(uint)bVar4 * 0x10];
 for (iVar6 = 3; iVar6 != 0; iVar6 = iVar6 + -1) {
  *pbVar2 = 0;
  pbVar2 = pbVar2 + 1;
 }
 cVar7 = '\0';
 if ((DAT_0000da85 & 0x40) == 0) {
  if ((DAT_0000da85 & 0x10) != 0) {
   cVar7 = '\x01';
  }
 }
 else {
  bVar1 = true;
  local_14[bVar4] = 1;
 }
 iVar6 = sub_FFF7B5FB(&DAT_0000da89,(char *)local_14,3);
 if ((iVar6 == 0) && (cVar7 == DAT_0000da8c)) {
  return (undefined1 *)0;
 }
 if ((local_14[bVar4] == 0) || ((&DAT_0000da89)[bVar4] != '\0')) {
  if ((local_14[bVar4] != 0) || (cVar5 = '\x05', (&DAT_0000da89)[bVar4] == '\0'))
  goto LAB_fff41f52;
 }
 else {
  cVar5 = '\x02';
 }
 sub_FFF19693(cVar5);
 sub_FFF404AD(0x31);
LAB_fff41f52:
 pbVar2 = local_14;
 puVar3 = &DAT_0000da89;
 for (iVar6 = 3; iVar6 != 0; iVar6 = iVar6 + -1) {
  *puVar3 = *pbVar2;
  puVar3 = puVar3 + 1;
  pbVar2 = pbVar2 + 1;
 }
 do {
  bVar4 = DAT_0008707b;
 } while ((bVar4 & 1) == 0);
 if (bVar1) {
  bVar4 = DAT_0008c02c;
  DAT_0008c02c = bVar4 | 4;
 }
 else {
  bVar4 = DAT_0008c02c;
  DAT_0008c02c = bVar4 & 0xfb;
 }
 if ((local_14[0] & 1) == 0) {
  bVar4 = DAT_0008c02c;
  DAT_0008c02c = bVar4 & 0xf7;
 }
 else {
  bVar4 = DAT_0008c02c;
  DAT_0008c02c = bVar4 | 8;
 }
 if ((local_14[1] & 1) == 0) {
  bVar4 = DAT_0008c02c;
  DAT_0008c02c = bVar4 & 0xef;
 }
 else {
  bVar4 = DAT_0008c02c;
  DAT_0008c02c = bVar4 | 0x10;
 }
 if ((local_14[2] & 1) == 0) {
  bVar4 = DAT_0008c02c;
  DAT_0008c02c = bVar4 & 0xdf;
 }
 else {
  bVar4 = DAT_0008c02c;
  DAT_0008c02c = bVar4 | 0x20;
 }
 if (cVar7 == '\0') {
  bVar4 = DAT_0008c031;
  DAT_0008c031 = bVar4 & 0xf7;
 }
 else {
  bVar4 = DAT_0008c031;
  DAT_0008c031 = bVar4 | 8;
 }
 DAT_0000da8c = cVar7;
 return puVar3;
}

/* @@ 0xFFF41F9C sub_FFF41F9C | 527B | ghidra | callers(1): sub_FFF416F9 */
ushort sub_FFF41F9C(ushort param_1)
{
 uint uVar1;
 uint uVar2;
 uVar2 = DAT_0000370c / 10;
 if ((DAT_0000c2bf == 0) ||
  ((((((param_1 & 0xff5f) == 0 && ((DAT_0000da7c._0_1_ & 2) == 0)) &&
    (((byte)DAT_0000da7c & 0x40) == 0)) &&
   (((DAT_0000da7c._0_1_ & 1) == 0 && (DAT_0000da90 != '\0')))) || ((DAT_0000e9e6 & 0x80) != 0))
  )) {
  _DAT_0000da87 = 0;
 }
 else {
  uVar1 = (uint)*(ushort *)(&DAT_fff8d124 + (uint)DAT_0000c2bf * 2);
  if (DAT_0000da87 == '\0') {
   _DAT_0000da87 = 0x1ff;
   DAT_0000370c = 0;
   goto LAB_fff42066;
  }
  if ((DAT_0000da87 != '\x02') && (uVar2 < uVar1)) {
   if (((int)(uVar1 - 10) <= (int)uVar2) && (uVar1 - uVar2 != (uint)DAT_0000da88)) {
    _DAT_0000da87 =
      CONCAT11(DAT_0000da87,
           (char)*(ushort *)(&DAT_fff8d124 + (uint)DAT_0000c2bf * 2) - (char)uVar2);
    sub_FFF05BD0(0x12);
    DAT_0000aefc = DAT_0000da88 + '\f';
    sub_FFF24EDF(5,0x78);
   }
   goto LAB_fff42066;
  }
  _DAT_0000da87 = CONCAT11(2,DAT_0000da88);
 }
 sub_FFF24F45();
LAB_fff42066:
 if (((((DAT_0000d3be & 0x80) == 0) && (((&DAT_0000d3c3)[(uint)DAT_0000d5ae * 0x24] & 0xf) == 8))
   && ((DAT_0000d3c4 & 7) >> 1 != 0)) &&
  (((DAT_0000d3be & 0x40) == 0 && (DAT_0000da87 != '\x02')))) {
  if ((((param_1 & 0xff7f) == 0) && ((DAT_0000da7c._0_1_ & 2) == 0)) &&
   ((((byte)DAT_0000da7c & 0x40) == 0 &&
    (((DAT_0000da7c._0_1_ & 1) == 0 && (DAT_0000da90 != '\0')))))) {
   if (DAT_0000e9c8 != '\x03') {
    sub_FFF50685();
   }
   DAT_0000e9e6 = DAT_0000e9e6 & 0x7f;
  }
  else {
   if ((DAT_0000e9c8 == '\x03') && ((DAT_0000e9e6 & 0x80) == 0)) {
    sub_FFF5062F();
   }
   if (DAT_0000e9c8 == '\0') {
    sub_FFF5062F();
   }
   else if (DAT_00003fc8 == 0) {
    if (DAT_0000e9c8 == '\x01') {
     sub_FFF5065F();
     sub_FFF05BD0(0x19);
    }
    else if (DAT_0000e9c8 == '\x02') {
     sub_FFF50672();
     sub_FFF05BD0(0x1a);
     DAT_0000e9e6 = DAT_0000e9e6 | 0x80;
    }
   }
  }
  if (((DAT_0000e9c8 == '\x03') && ((DAT_0000e9e6 & 0x80) == 0)) && (DAT_00003fc8 == 0)) {
   sub_FFF50685();
  }
 }
 else {
  sub_FFF50685();
  DAT_0000e9e6 = DAT_0000e9e6 & 0x7f;
 }
 if ((DAT_0000da87 == '\x02') || ((DAT_0000e9e6 & 0x80) != 0)) {
  DAT_0000d5a8 = DAT_0000d5a8 & 0xdf;
  param_1 = param_1 & 1000;
  sub_FFF4265D();
  sub_FFF426DA();
 }
 return param_1;
}

/* @@ 0xFFF421AB sub_FFF421AB | 1B | ghidra | callers(1): sub_FFF28ED0 */
void sub_FFF421AB(void)
{
 return;
}

/* @@ 0xFFF421AC sub_FFF421AC | 54B | ghidra | callers(2): sub_FFF411F8, sub_FFF4184B */
bool sub_FFF421AC(byte param_1)
{
 byte bVar1;
 if (DAT_0000c30f == '\x01') {
  if (0x1b < param_1) {
LAB_fff421d0:
   bVar1 = DAT_0000079c & 2;
   goto LAB_fff421db;
  }
 }
 else if ((DAT_0000c30f == '\x02') && (0x16 < param_1)) goto LAB_fff421d0;
 bVar1 = DAT_0000079c & 1;
LAB_fff421db:
 return bVar1 == 0;
}

/* @@ 0xFFF421E2 sub_FFF421E2 | 54B | ghidra | callers(2): sub_FFF411F8, sub_FFF4184B */
void sub_FFF421E2(byte param_1,uint param_2)
{
 if (DAT_0000c30f == '\x01') {
  if (0x1b < param_1) {
LAB_fff4220c:
   if (((param_2 ^ 1) & 1) == 0) {
    DAT_0000078c = DAT_0000078c & 0xfd;
   }
   else {
    DAT_0000078c = DAT_0000078c | 2;
   }
   return;
  }
 }
 else if ((DAT_0000c30f == '\x02') && (0x16 < param_1)) goto LAB_fff4220c;
 if (((param_2 ^ 1) & 1) == 0) {
  DAT_0000078c = DAT_0000078c & 0xfe;
 }
 else {
  DAT_0000078c = DAT_0000078c | 1;
 }
 return;
}

/* @@ 0xFFF42218 sub_FFF42218 | 51B | ghidra | callers(1): sub_FFF411F8 */
bool sub_FFF42218(byte param_1)
{
 byte bVar1;
 if (DAT_0000c30f == '\x01') {
  if (0x1b < param_1) {
LAB_fff4223b:
   bVar1 = DAT_0008c043;
   bVar1 = bVar1 & 0x40;
   goto LAB_fff42248;
  }
 }
 else if ((DAT_0000c30f == '\x02') && (0x16 < param_1)) goto LAB_fff4223b;
 bVar1 = DAT_0008c043;
 bVar1 = bVar1 & 0x20;
LAB_fff42248:
 return bVar1 != 0;
}

/* @@ 0xFFF4224B sub_FFF4224B | 65B | ghidra | callers(0):  */
undefined4 sub_FFF4224B(void)
{
 undefined4 uVar1;
 if ((DAT_0000c101 & 0x80) == 0) {
  sub_FFF42300(DAT_0000d60f);
  if ((DAT_0000c101 & 4) != 0) {
   uVar1 = 1;
   goto LAB_fff42277;
  }
 }
 else {
  sub_FFF3A18B();
 }
 uVar1 = 2;
LAB_fff42277:
 sub_FFF1EC50(sub_FFF1ED0B,0,0,1);
 return uVar1;
}

/* @@ 0xFFF4228C sub_FFF4228C | 22B | ghidra | callers(0):  */
undefined4 sub_FFF4228C(void)
{
 sub_FFF423A3();
 sub_FFF1EC50(sub_FFF1ED0B,0,0,1);
 return 1;
}

/* @@ 0xFFF422A2 sub_FFF422A2 | 30B | ghidra | callers(0):  */
undefined4 sub_FFF422A2(void)
{
 bool bVar1;
 sub_FFF423A3();
 bVar1 = sub_FFF1D8BB();
 if (bVar1) {
  sub_FFF1EC50(sub_FFF1ED0B,0,0,1);
 }
 return 4;
}

/* @@ 0xFFF422C0 sub_FFF422C0 | 36B | ghidra | callers(1): sub_FFF100DD */
undefined4 sub_FFF422C0(void)
{
 bool bVar1;
 sub_FFF423A3();
 bVar1 = sub_FFF1D8BB();
 if (bVar1) {
  sub_FFF1EC50(sub_FFF1ED0B,0,0,1);
 }
 sub_FFF05BD0(2);
 return 0;
}

/* @@ 0xFFF422E4 sub_FFF422E4 | 27B | ghidra | callers(1): sub_FFF1C774 */
void sub_FFF422E4(void)
{
 DAT_0000c102 = 0;
 DAT_0000c101 = DAT_0000c101 & 0xf8;
 DAT_0000c100 = DAT_0000c100 | 8;
 return;
}

/* @@ 0xFFF422FF sub_FFF422FF | 1B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF422FF(void)
{
 return;
}

/* @@ 0xFFF42300 sub_FFF42300 | 163B | ghidra | callers(1): sub_FFF4224B */
void sub_FFF42300(byte param_1)
{
 bool bVar1;
 bool bVar3;
 undefined1 *puVar2;
 bVar1 = false;
 if (((DAT_0000c101 & 4) != 0) && ((DAT_0000c101 & 3) == param_1)) {
  bVar1 = true;
 }
 if (!bVar1) {
  DAT_0000c100 = DAT_0000c100 | 8;
  sub_FFF0F3E5();
  sub_FFF423A3();
  DAT_0000c101 = DAT_0000c101 & 0xfc | param_1 & 3;
  if (((DAT_0000d3be & 0x80) == 0) && ((DAT_0000d3c3 & 0xf) == 7)) {
   bVar1 = true;
   if ((((DAT_0000d5a8 & 0x80) == 0) &&
     ((((DAT_0000da92 & 0x80) == 0 && ((DAT_00008912 & 0x80) == 0)) &&
     ((DAT_0000d5a8 & 0x40) == 0)))) && (bVar3 = sub_FFF3E4C5(), !bVar3)) {
    bVar1 = false;
   }
   if (!bVar1) {
    puVar2 = (undefined1 *)sub_FFF0E61E(0xd3bf,param_1);
    DAT_0000c102 = *puVar2;
    sub_FFF42500();
   }
  }
 }
 return;
}

/* @@ 0xFFF423A3 sub_FFF423A3 | 32B | ghidra | callers(15): sub_FFF07847, sub_FFF07C12, sub_FFF0801F, sub_FFF09D0F, sub_FFF09D8E */
bool sub_FFF423A3(void)
{
 bool bVar1;
 bVar1 = (DAT_0000c101 & 4) != 0;
 if (bVar1) {
  DAT_0000c101 = DAT_0000c101 & 0xfb;
  DAT_0000d5ab = DAT_0000d5ab | 0x70;
 }
 return bVar1;
}

/* @@ 0xFFF423C3 sub_FFF423C3 | 317B | ghidra | callers(1): sub_FFF28C7C */
uint sub_FFF423C3(uint param_1)
{
 uint uVar1;
 char cVar2;
 byte bVar3;
 bool bVar4;
 if ((DAT_0000c101 & 4) == 0) {
  return param_1;
 }
 uVar1 = sub_FFF1ECF1();
 if (uVar1 != 0) {
  return uVar1;
 }
 uVar1 = sub_FFF10EC9();
 if (uVar1 != 0) {
  return uVar1;
 }
 uVar1 = sub_FFF36DD6();
 if (uVar1 != 0) {
  return uVar1;
 }
 cVar2 = sub_FFF4382A('\x01');
 if ((int)cVar2 != 0) {
  return (int)cVar2;
 }
 bVar4 = false;
 if (DAT_0000d91d != '\0') {
  bVar4 = DAT_0000d5c0 != '\0';
  uVar1 = sub_FFF3AA82();
  if (uVar1 == 0) {
   if (DAT_0000d5b0 != '\0') {
    bVar3 = sub_FFF407D2();
    uVar1 = (uint)bVar3;
    if (uVar1 != 0) {
     DAT_0000da6f = 0;
     goto joined_r0xfff424bd;
    }
   }
   uVar1 = sub_FFF3AAAF();
   if (uVar1 == 0) goto joined_r0xfff424bd;
  }
  bVar4 = true;
  goto joined_r0xfff424bd;
 }
 uVar1 = 0;
 if (DAT_0000d5c0 != '\0') {
  uVar1 = sub_FFF42500();
 }
 if (DAT_0000d91e == '\0') {
  if (DAT_0000d5b0 != '\0') {
   DAT_0000d91e = '\x01';
   if ((DAT_0000c101 & 3) == 2) {
    DAT_0000da5d = 0;
   }
   else {
    uVar1 = sub_FFF407DA();
   }
   goto joined_r0xfff424bd;
  }
  if (DAT_0000da25 < 10) goto joined_r0xfff424bd;
 }
 else {
  if ((DAT_0000c101 & 3) == 2) {
LAB_fff42467:
   if (((DAT_0000c101 & 3) != 2) || (DAT_0000da5d < 0x22)) goto joined_r0xfff424bd;
  }
  else {
   bVar3 = sub_FFF407D6();
   uVar1 = (uint)bVar3;
   if (uVar1 < 8) goto LAB_fff42467;
  }
  bVar3 = sub_FFF407D2();
  if (bVar3 != 0) {
   sub_FFF42566();
   uVar1 = sub_FFF05BD0(3);
   if (DAT_0000c3f3 == '\0') {
    bVar4 = sub_FFF423A3();
    return (uint)bVar4;
   }
   DAT_0000da70 = 0;
   DAT_0000da6f = 0;
   DAT_0000d91d = 1;
   return uVar1;
  }
  uVar1 = 0;
 }
 bVar4 = true;
joined_r0xfff424bd:
 if (bVar4) {
  uVar1 = sub_FFF42500();
 }
 return uVar1;
}

/* @@ 0xFFF42500 sub_FFF42500 | 102B | ghidra | callers(2): sub_FFF42300, sub_FFF423C3 */
uint sub_FFF42500(void)
{
 undefined4 uVar1;
 DAT_0000d91d = 0;
 DAT_0000d91e = 0;
 DAT_0000d5c0 = 0;
 DAT_0000da25 = 0;
 uVar1 = sub_FFF0E601(DAT_0000c101 & 3);
 DAT_0000c102 = sub_FFF1AC5E(DAT_0000c102,0,(byte)uVar1,(uint)((DAT_0000c100 & 8) != 0));
 DAT_0000d5ab = DAT_0000d5ab | 0x70;
 DAT_0000c101 = DAT_0000c101 | 4;
 return (uint)DAT_0000c102;
}

/* @@ 0xFFF42566 sub_FFF42566 | 47B | ghidra | callers(1): sub_FFF423C3 */
void sub_FFF42566(void)
{
 undefined1 uVar1;
 undefined1 *puVar2;
 DAT_0000d5ae = 0;
 sub_FFF3EA12();
 uVar1 = DAT_0000c102;
 puVar2 = (undefined1 *)sub_FFF0E61E(0xd5c1,DAT_0000c101 & 3);
 *puVar2 = uVar1;
 sub_FFF3EEF8();
 return;
}

/* @@ 0xFFF42595 sub_FFF42595 | 41B | ghidra | callers(1): sub_FFF1B771 */
void sub_FFF42595(void)
{
 byte bVar1;
 DAT_0000da94 = DAT_0000da94 & 0xbf;
 DAT_0000da93 = DAT_0000da93 & 0x7f;
 if ((DAT_0000d961 & 4) == 0) {
  DAT_0000da94 = DAT_0000da94 | 0x40;
  bVar1 = DAT_0008c045;
  if ((bVar1 & 8) != 0) {
   DAT_0000da93 = DAT_0000da93 | 0x80;
  }
 }
 return;
}

/* @@ 0xFFF425BE sub_FFF425BE | 17B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF425BE(void)
{
 DAT_00008912 = DAT_00008912 & 0x7f;
 DAT_0000da92 = DAT_0000da92 & 0x7f;
 return;
}

/* @@ 0xFFF425CF sub_FFF425CF | 41B | ghidra | callers(9): sub_FFF04CD1, sub_FFF04D5B, sub_FFF0A010, sub_FFF0A918, sub_FFF1EEBE */
undefined4 sub_FFF425CF(void)
{
 bool bVar1;
 undefined4 uVar2;
 bVar1 = sub_FFF3F694();
 uVar2 = 0;
 if (((bVar1) || (0x15 < DAT_0000d5e8)) || ((DAT_0000da94 & 0x40) == 0)) {
  uVar2 = 1;
 }
 return uVar2;
}

/* @@ 0xFFF425F8 sub_FFF425F8 | 28B | ghidra | callers(6): sub_FFF09ECD, sub_FFF09FD2, sub_FFF1EEBE, sub_FFF429AC, sub_FFF42A5B */
undefined4 sub_FFF425F8(void)
{
 int iVar1;
 undefined4 uVar2;
 iVar1 = sub_FFF04E30();
 uVar2 = 0;
 if ((iVar1 == 0) && ((DAT_0000da93 & 0x80) != 0)) {
  uVar2 = 1;
 }
 return uVar2;
}

/* @@ 0xFFF42614 sub_FFF42614 | 21B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF42614(void)
{
 DAT_00008913 = 0;
 DAT_00008912 = DAT_00008912 & 0x7f;
 sub_FFF04E33();
 return;
}

/* @@ 0xFFF42629 sub_FFF42629 | 108B | ghidra | callers(4): sub_FFF09ECD, sub_FFF1EFB1, sub_FFF426A9, sub_FFF429AC */
void sub_FFF42629(void)
{
 byte bVar1;
 sub_FFF05085('\x01');
 bVar1 = DAT_00008912 | 0x40;
 if ((DAT_00008912 & 2) == 0) {
  bVar1 = DAT_00008912 | 0x60;
 }
 DAT_00008912 = bVar1;
 DAT_0000da35._0_1_ = 0;
 DAT_00008912 = DAT_00008912 | 0x90;
 DAT_0000da7a = 0x100;
 sub_FFF4270F();
 return;
}

/* @@ 0xFFF4265D sub_FFF4265D | 36B | ghidra | callers(5): sub_FFF09ECD, sub_FFF1EFD2, sub_FFF28FBC, sub_FFF41F9C, sub_FFF42681 */
void sub_FFF4265D(void)
{
 if ((DAT_00008912 & 0x80) == 0) {
  return;
 }
 sub_FFF053C3();
 sub_FFF4266D();
 return;
}

/* @@ 0xFFF4266D sub_FFF4266D | 20B | ghidra | callers(0):  */
void sub_FFF4266D(void)
{
 DAT_0000da7a = 0;
 DAT_00008912 = DAT_00008912 & 0x7f;
 sub_FFF42747();
 return;
}

/* @@ 0xFFF42681 sub_FFF42681 | 22B | ghidra | callers(2): sub_FFF28C7C, sub_FFF28ED0 */
void sub_FFF42681(void)
{
 sub_FFF04EE7();
 if (((DAT_00008912 & 0x80) == 0) || ((DAT_00008912 & 0x40) != 0)) {
  return;
 }
 sub_FFF4266D();
 return;
}

/* @@ 0xFFF42697 sub_FFF42697 | 18B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF42697(void)
{
 sub_FFF4296E();
 DAT_0000da92 = DAT_0000da92 & 5 | 1;
 return;
}

/* @@ 0xFFF426A9 sub_FFF426A9 | 105B | ghidra | callers(4): sub_FFF09ECD, sub_FFF1EF1E, sub_FFF42830, sub_FFF429AC */
void sub_FFF426A9(void)
{
 if ((DAT_0000da92 & 0x40) == 0) {
  DAT_0000da96 = 0;
 }
 DAT_0000da92 = DAT_0000da92 & 0xdf | 0x80;
 DAT_0000da7a = 0;
 sub_FFF4270F();
 return;
}

/* @@ 0xFFF426BC sub_FFF426BC | 30B | ghidra | callers(0):  */
void sub_FFF426BC(void)
{
 DAT_0000da96 = 2;
 DAT_0000da92 = DAT_0000da92 & 0xdf | 0x80;
 DAT_0000da7a = 0;
 sub_FFF4270F();
 return;
}

/* @@ 0xFFF426DA sub_FFF426DA | 33B | ghidra | callers(4): sub_FFF09ECD, sub_FFF1EFD2, sub_FFF28FBC, sub_FFF41F9C */
void sub_FFF426DA(void)
{
 if ((DAT_0000da92 & 0x80) != 0) {
  DAT_0000da92 = DAT_0000da92 & 0x7f;
  DAT_0000da7a = 0;
  sub_FFF42747();
  DAT_0000da92 = DAT_0000da92 | 0x40;
 }
 return;
}

/* @@ 0xFFF426FB sub_FFF426FB | 20B | ghidra | callers(2): sub_FFF09ECD, sub_FFF1EF17 */
void sub_FFF426FB(void)
{
 DAT_0000da92 = DAT_0000da92 | 0x20;
 DAT_0000da96 = 0;
 sub_FFF42A39();
 return;
}

/* @@ 0xFFF4270F sub_FFF4270F | 56B | ghidra | callers(0):  */
void sub_FFF4270F(void)
{
 sub_FFF1EC80('\x01');
 sub_FFF238F8();
 sub_FFF22661();
 sub_FFF226EA();
 sub_FFF3ACD7();
 sub_FFF3A18B();
 sub_FFF36D10();
 sub_FFF423A3();
 sub_FFF3D9D0();
 sub_FFF688F6();
 sub_FFF140A9();
 sub_FFF1763A(1);
 sub_FFF42A39();
 sub_FFF3F511();
 DAT_0000d5ab = DAT_0000d5ab | 0xf0;
 return;
}

/* @@ 0xFFF42747 sub_FFF42747 | 25B | ghidra | callers(4): sub_FFF42629, sub_FFF4265D, sub_FFF426DA, sub_FFF42830 */
void sub_FFF42747(void)
{
 sub_FFF1763A(0);
 sub_FFF3F511();
 DAT_0000d5ab = DAT_0000d5ab | 0xf0;
 return;
}

/* @@ 0xFFF42760 sub_FFF42760 | 47B | ghidra | callers(0):  */
undefined1 sub_FFF42760(undefined1 param_1)
{
 if ((DAT_0000da92 & 0x40) == 0) {
  if ((DAT_0000da92 & 1) == 0) {
   param_1 = 0xf1;
  }
  else if ((DAT_0000da92 & 8) == 0 && (DAT_0000da92 & 2) == 0) {
   sub_FFF42956();
   param_1 = 1;
  }
 }
 else {
  param_1 = 0xf2;
 }
 return param_1;
}

/* @@ 0xFFF4278F sub_FFF4278F | 23B | ghidra | callers(0):  */
undefined1 sub_FFF4278F(undefined1 param_1)
{
 undefined1 uVar1;
 if ((DAT_0000da92 & 8) == 0) {
  uVar1 = 0xf1;
 }
 else {
  uVar1 = sub_FFF427A6(param_1);
 }
 return uVar1;
}

/* @@ 0xFFF427A6 sub_FFF427A6 | 37B | ghidra | callers(1): sub_FFF4278F */
undefined1 sub_FFF427A6(undefined1 param_1)
{
 if ((DAT_0000da92 & 1) == 0) {
  if ((DAT_0000da92 & 0x40) == 0) {
   DAT_0000da7a = 0x100;
  }
  param_1 = 3;
 }
 return param_1;
}

/* @@ 0xFFF427CB sub_FFF427CB | 16B | ghidra | callers(0):  */
undefined1 sub_FFF427CB(undefined1 param_1)
{
 if ((DAT_0000da92 & 8) == 0) {
  param_1 = 4;
 }
 return param_1;
}

/* @@ 0xFFF427DB sub_FFF427DB | 35B | ghidra | callers(0):  */
undefined1 sub_FFF427DB(undefined1 param_1)
{
 if ((DAT_0000da92 & 1) != 0) {
  DAT_0000da7a = 0;
  param_1 = 5;
  DAT_0000da31._0_1_ = 0;
 }
 return param_1;
}

/* @@ 0xFFF427FE sub_FFF427FE | 29B | ghidra | callers(0):  */
undefined1 sub_FFF427FE(undefined1 param_1)
{
 if ((0xc < DAT_0000da31._0_1_) && (param_1 = 6, (DAT_0000da92 & 1) != 0)) {
  param_1 = 0xf0;
 }
 return param_1;
}

/* @@ 0xFFF4281B sub_FFF4281B | 21B | ghidra | callers(0):  */
undefined1 sub_FFF4281B(undefined1 param_1)
{
 if (0x3e < DAT_0000da31._0_1_) {
  param_1 = 0xf1;
 }
 return param_1;
}

/* @@ 0xFFF42830 sub_FFF42830 | 294B | ghidra | callers(1): sub_FFF28C7C */
void sub_FFF42830(void)
{
 byte bVar1;
 int iVar2;
 byte bVar3;
 bool bVar4;
 if ((DAT_0000da92 & 8) == 0) {
  if (((DAT_0000da92 & 2) != 0) && (199 < (byte)DAT_0000da2f)) {
   DAT_0000da92 = DAT_0000da92 & 0xfd;
  }
 }
 else {
  bVar3 = 0x12;
  if ((DAT_0000da92 & 4) != 0) {
   bVar3 = 0x7d;
  }
  if (bVar3 <= (byte)DAT_0000da2f) {
   sub_FFF4296E();
  }
 }
 bVar4 = (DAT_0000da92 & 1) != 0;
 bVar3 = DAT_0008c045;
 if (((bVar3 & 8) != 0) != bVar4) {
  if (bVar4) {
   DAT_0000da92 = DAT_0000da92 & 0xfe;
  }
  else {
   DAT_0000da92 = DAT_0000da92 | 1;
  }
  if ((DAT_0000da92 & 1) == 0) {
   sub_FFF36D10();
   iVar2 = sub_FFF425CF();
   if ((((((iVar2 == 0) && (iVar2 = sub_FFF04E30(), iVar2 == 0)) && ((DAT_0000da93 & 0x80) != 0))
     && (((DAT_0000da92 & 0x80) == 0 && ((DAT_0000da92 & 0x40) == 0)))) &&
     (((DAT_0000da92 & 0x20) == 0 &&
     (((DAT_0000d5a8 & 0x80) == 0 && (bVar4 = sub_FFF3E4C5(), !bVar4)))))) &&
    (((DAT_0000aafc & 0x80) == 0 &&
     (((DAT_0000aafc & 8) == 0 && (iVar2 = sub_FFF0E697(), iVar2 == 0)))))) {
    sub_FFF426BC();
   }
  }
 }
 if ((DAT_0000da92 & 0x80) != 0 || (DAT_0000da92 & 0x40) != 0) {
  iVar2 = (**(code **)(&DAT_fff875f8 + (uint)DAT_0000da96 * 4))();
  DAT_0000da96 = (byte)iVar2;
  if (0xef < iVar2) {
   if (iVar2 == 0xf0) {
    DAT_0000da92 = DAT_0000da92 | 0x10;
   }
   else if (iVar2 == 0xf1) {
    DAT_0000da92 = DAT_0000da92 & 0xef;
   }
   if ((DAT_0000da92 & 0x40) == 0) {
    DAT_0000da92 = DAT_0000da92 & 0x7f;
    sub_FFF42747();
   }
   else {
    bVar3 = DAT_0000da92 & 0xbf;
    bVar1 = DAT_0000da92 & 0x80;
    DAT_0000da92 = bVar3;
    if (bVar1 != 0) {
     DAT_0000da96 = 0;
    }
   }
  }
 }
 if ((DAT_0000da92 & 0x20) == 0) {
  return;
 }
 if (DAT_0000da96 == 0) {
  if ((DAT_0000da92 & 1) != 0) {
   if ((DAT_0000da92 & 2) == 0) {
    sub_FFF42962();
    DAT_0000da96 = 1;
   }
   goto LAB_fff42947;
  }
 }
 else if ((DAT_0000da92 & 8) != 0) goto LAB_fff42947;
 DAT_0000da96 = 0xff;
LAB_fff42947:
 if (DAT_0000da96 == 0xff) {
  DAT_0000da92 = DAT_0000da92 & 0xcf;
 }
 return;
}

/* @@ 0xFFF42956 sub_FFF42956 | 66B | ghidra | callers(3): sub_FFF42697, sub_FFF42760, sub_FFF42830 */
void sub_FFF42956(void)
{
 byte bVar1;
 DAT_0000da92 = DAT_0000da92 | 0xc;
 bVar1 = DAT_0008c025;
 DAT_0008c025 = bVar1 | 0x10;
 DAT_0000da2f._1_1_ = 0;
 return;
}

/* @@ 0xFFF42962 sub_FFF42962 | 12B | ghidra | callers(0):  */
void sub_FFF42962(void)
{
 byte bVar1;
 DAT_0000da92 = DAT_0000da92 & 0xfb | 8;
 bVar1 = DAT_0008c025;
 DAT_0008c025 = bVar1 | 0x10;
 DAT_0000da2f._1_1_ = 0;
 return;
}

/* @@ 0xFFF4296E sub_FFF4296E | 42B | ghidra | callers(0):  */
void sub_FFF4296E(void)
{
 byte bVar1;
 DAT_0000da92 = DAT_0000da92 & 0xf7 | 2;
 bVar1 = DAT_0008c025;
 DAT_0008c025 = bVar1 & 0xef;
 DAT_0000da2f._1_1_ = 0;
 return;
}

/* @@ 0xFFF42998 sub_FFF42998 | 20B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF42998(void)
{
 DAT_00000b00 = 0xff;
 DAT_00000b08 = 0xff;
 return;
}

/* @@ 0xFFF429AC sub_FFF429AC | 84B | ghidra | callers(1): sub_FFF41339 */
void sub_FFF429AC(void)
{
 int iVar1;
 int iVar2;
 if ((((DAT_0000c2c8 != '\0') && (DAT_0000893a == '\0')) && (iVar1 = sub_FFF425CF(), iVar1 == 0))
  && (((iVar1 = sub_FFF425F8(), iVar1 != 0 || (DAT_00008913 != '\0')) &&
    ((iVar2 = sub_FFF0E697(), iVar2 == 0 && (iVar2 = sub_FFF42A00(), iVar2 != 0)))))) {
  if (iVar1 != 0) {
   sub_FFF426A9();
   return;
  }
  sub_FFF42629();
 }
 return;
}

/* @@ 0xFFF42A00 sub_FFF42A00 | 57B | ghidra | callers(1): sub_FFF429AC */
undefined4 sub_FFF42A00(void)
{
 byte bVar1;
 uint uVar2;
 byte *pbVar3;
 uint uVar4;
 undefined4 uVar5;
 uVar2 = sub_FFF3F6B0();
 pbVar3 = (byte *)sub_FFF42A5B();
 bVar1 = *pbVar3;
 uVar4 = sub_FFF04E30();
 uVar5 = 0;
 if ((bVar1 != uVar4) ||
  ((uVar4 = *(uint *)(pbVar3 + 4), uVar2 != uVar4 &&
   ((uVar4 + uVar4 / 100 < uVar2 || (uVar2 < uVar4 - uVar4 / 100)))))) {
  uVar5 = 1;
 }
 return uVar5;
}

/* @@ 0xFFF42A39 sub_FFF42A39 | 34B | ghidra | callers(2): sub_FFF42629, sub_FFF426FB */
void sub_FFF42A39(void)
{
 undefined1 *puVar1;
 undefined1 uVar3;
 undefined4 uVar2;
 bool bVar4;
 puVar1 = (undefined1 *)sub_FFF42A5B();
 uVar2 = sub_FFF04E30();
 uVar3 = (undefined1)uVar2;
 bVar4 = sub_FFF3F694();
 if (bVar4) {
  uVar3 = 0xff;
 }
 *puVar1 = uVar3;
 uVar2 = sub_FFF3F6B0();
 *(undefined4 *)(puVar1 + 4) = uVar2;
 return;
}

/* @@ 0xFFF42A5B sub_FFF42A5B | 20B | ghidra | callers(2): sub_FFF42A00, sub_FFF42A39 */
undefined4 sub_FFF42A5B(void)
{
 int iVar1;
 iVar1 = sub_FFF425F8();
 if (iVar1 == 0) {
  return 0xb08;
 }
 return 0xb00;
}

/* @@ 0xFFF42A6F sub_FFF42A6F | 213B | ghidra | callers(1): sub_FFF28C7C */
void sub_FFF42A6F(void)
{
 int iVar1;
 byte bVar2;
 undefined1 uVar4;
 uint uVar3;
 byte bVar5;
 bool bVar6;
 uVar3 = 0;
 uVar4 = 0;
 iVar1 = sub_FFF425CF();
 bVar5 = 0;
 if (iVar1 != 0) goto LAB_fff42b13;
 iVar1 = sub_FFF36DD6();
 if (iVar1 == 0) {
  iVar1 = sub_FFF425F8();
  if (iVar1 == 0) {
   if ((DAT_00008912 & 0x80) == 0) {
    uVar3 = (uint)DAT_00008911;
   }
   else {
    uVar3 = 5;
   }
   bVar5 = (&DAT_fff9cc55)[uVar3];
   goto LAB_fff42ac7;
  }
  if ((DAT_0000da92 & 0x80) != 0) {
   bVar5 = 2;
   goto LAB_fff42acd;
  }
  if (((DAT_0000da92 & 0x10) == 0) || (uVar4 = 0, (DAT_0000c101 & 0x80) != 0)) goto LAB_fff42ac7;
LAB_fff42ae2:
  bVar5 = 1;
 }
 else {
LAB_fff42ac7:
  uVar4 = (undefined1)uVar3;
  if (1 < bVar5) {
LAB_fff42acd:
   uVar4 = (undefined1)uVar3;
   iVar1 = sub_FFF425F8();
   if (((iVar1 == 0) && (DAT_0000da95 == '\x01')) && (uVar3 == 3)) goto LAB_fff42ae2;
   bVar2 = 0x3f;
   if (bVar5 == 3) {
    bVar2 = 0x7d;
   }
   if (bVar2 <= DAT_0000da33._0_1_) {
    bVar5 = (DAT_0000da94 & 0x80) == 0;
   }
  }
  if (1 < bVar5) {
   DAT_0000da95 = uVar4;
   return;
  }
 }
LAB_fff42b13:
 DAT_0000da33._0_1_ = 0;
 bVar6 = (DAT_0000da94 & 0x80) != 0;
 if ((bool)bVar5 != bVar6) {
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
  if (bVar6) {
   DAT_0000da94 = DAT_0000da94 & 0x7f;
  }
  else {
   DAT_0000da94 = DAT_0000da94 | 0x80;
  }
 }
 DAT_0000da95 = uVar4;
 return;
}

/* @@ 0xFFF42B44 sub_FFF42B44 | 186B | ghidra | callers(1): sub_FFF1B771 */
void sub_FFF42B44(char param_1)
{
 uint uVar1;
 byte bVar2;
 undefined1 *puVar3;
 int iVar4;
 DAT_0000da97 = DAT_0000da97 & 0x7f;
 DAT_0000dad4 = 0;
 DAT_0000dad5 = 0;
 if (param_1 != '\0') {
  puVar3 = &DAT_0000dad6;
  iVar4 = 10;
  DAT_00088188 = 0x4ff;
  DAT_00088180 = 0x21;
  for (; iVar4 != 0; iVar4 = iVar4 + -1) {
   *puVar3 = 0;
   puVar3 = puVar3 + 1;
  }
  bVar2 = DAT_00082407;
  DAT_00082407 = bVar2 & 0xfe;
  uVar1 = DAT_0008200c;
  DAT_0008200c = uVar1 & 0xfffff8ff;
  uVar1 = DAT_0008200c;
  DAT_0008200c = uVar1 & 0xffff8fff | 0x1000;
  uVar1 = DAT_0008200c;
  DAT_0008200c = uVar1 & 0xfff8ffff;
  uVar1 = DAT_0008200c;
  DAT_0008200c = uVar1 & 0xf0ffffff;
  uVar1 = DAT_00082400;
  DAT_00082400 = uVar1 & 0xffffffc0 | 0x13;
  uVar1 = DAT_00082400;
  DAT_00082400 = uVar1 & 0xfcffffff;
  bVar2 = DAT_00082407;
  DAT_00082407 = bVar2 & 0xfe;
  bVar2 = DAT_00082405;
  DAT_00082405 = bVar2 | 1;
  bVar2 = DAT_0008250b;
  DAT_0008250b = bVar2 | 0x80;
  bVar2 = DAT_000870c6;
  DAT_000870c6 = bVar2 & 0xfe;
  bVar2 = DAT_00087370;
  DAT_00087370 = bVar2 & 0xf8 | 3;
  bVar2 = DAT_00087218;
  DAT_00087218 = bVar2 | 0x40;
 }
 return;
}

/* @@ 0xFFF42BFE sub_FFF42BFE | 183B | ghidra | callers(1): sub_FFF05171 */
void sub_FFF42BFE(uint param_1)
{
 byte bVar1;
 byte *pbVar2;
 byte local_10;
 local_10 = (byte)param_1;
 do {
 } while ((DAT_0000da97 & 0x80) != 0);
 pbVar2 = &DAT_0000dad7;
 DAT_0000dad6 = DAT_0000dad6 | 0x10;
 for (bVar1 = 0; bVar1 < 8; bVar1 = bVar1 + 1) {
  param_1 = (param_1 & 0xff) >> 1;
  if ((local_10 & 1) == 0) {
   *pbVar2 = *pbVar2 | 0x10;
  }
  else {
   *pbVar2 = *pbVar2 & 0xef;
  }
  pbVar2 = pbVar2 + 1;
  local_10 = (byte)param_1;
 }
 *pbVar2 = *pbVar2 & 0xef;
 DAT_0000da97 = DAT_0000da97 | 0x80;
 bVar1 = DAT_00088170;
 DAT_00088170 = bVar1 & 0xfe;
 bVar1 = DAT_00088184;
 DAT_00088184 = bVar1 & 0xfe;
 DAT_00088186 = 0;
 bVar1 = DAT_00082407;
 DAT_00082407 = bVar1 & 0xfe;
 DAT_00082000 = 0xdad6;
 DAT_00082004 = 0x8c025;
 DAT_00082008 = 10;
 bVar1 = DAT_00082517;
 DAT_00082517 = bVar1 | 0x80;
 bVar1 = DAT_00082502;
 DAT_00082502 = bVar1 | 1;
 bVar1 = DAT_00082407;
 DAT_00082407 = bVar1 | 1;
 bVar1 = DAT_0008708a;
 DAT_0008708a = bVar1 & 0xfe;
 bVar1 = DAT_00087358;
 DAT_00087358 = bVar1 & 0xf8 | 3;
 bVar1 = DAT_0008718a;
 DAT_0008718a = bVar1 & 0xfc | 2;
 bVar1 = DAT_00087211;
 DAT_00087211 = bVar1 | 4;
 bVar1 = DAT_00088184;
 DAT_00088184 = bVar1 | 1;
 bVar1 = DAT_00088170;
 DAT_00088170 = bVar1 | 1;
 return;
}

/* @@ 0xFFF42CB5 isr_vec_198 | 24B | ghidra | callers(1): ? */
void isr_vec_198(void)
{
 byte bVar1;
 bVar1 = DAT_000870c6;
 DAT_000870c6 = bVar1 & 0xfe;
 DAT_0000da97 = DAT_0000da97 & 0x7f;
 bVar1 = DAT_00088170;
 DAT_00088170 = bVar1 & 0xfe;
 return;
}

/* @@ 0xFFF42CCD sub_FFF42CCD | 2B | ghidra | callers(1): sub_FFF04EE7 */
void sub_FFF42CCD(void)
{
 sub_FFF42CEB();
 return;
}

/* @@ 0xFFF42CEB sub_FFF42CEB | 47B | ghidra | callers(1): sub_FFF42CCD */
void sub_FFF42CEB(void)
{
 uint uVar1;
 while ((uVar1 = (uint)DAT_0000dad5, uVar1 != DAT_0000dad4 && ((DAT_00008912 & 4) == 0))) {
  DAT_0000dad5 = DAT_0000dad5 + 1;
  sub_FFF42CFE((&DAT_0000da98)[uVar1]);
 }
 return;
}

/* @@ 0xFFF42CFE sub_FFF42CFE | 104B | ghidra | callers(1): sub_FFF42CEB */
void sub_FFF42CFE(byte param_1)
{
 uint uVar1;
 undefined1 *puVar2;
 undefined1 *puVar3;
 int iVar4;
 if ((param_1 < 0xf0) && (0xaf < param_1)) {
  DAT_00008917 = param_1;
  DAT_00008916 = 1;
  return;
 }
 uVar1 = (uint)DAT_00008916;
 if (uVar1 != 0) {
  puVar3 = &DAT_00008917;
  (&DAT_00008917)[uVar1] = param_1;
  if ((param_1 & 0xf0) == 0xa0) {
   DAT_00008912 = DAT_00008912 | 4;
   DAT_00008915 = DAT_00008916;
   puVar2 = &DAT_00008927;
   for (iVar4 = uVar1 + 1; iVar4 != 0; iVar4 = iVar4 + -1) {
    *puVar2 = *puVar3;
    puVar2 = puVar2 + 1;
    puVar3 = puVar3 + 1;
   }
   DAT_00008916 = 0;
   return;
  }
  DAT_00008916 = DAT_00008916 + 1 & 0xf;
 }
 return;
}

