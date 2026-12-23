/* @@ 0xFFF194A2 sub_FFF194A2 | 342B | ghidra | callers(3): sub_FFF28C7C, sub_FFF28ED0, sub_FFF28FBC */
void sub_FFF194A2(void)
{
 ushort uVar1;
 uint uVar2;
 int iVar3;
 ushort *puVar4;
 char cVar5;
 uint uVar6;
 bool bVar7;
 bool bVar8;
 uVar6 = 0;
 bVar7 = (DAT_0000da85 & 0x10) != 0;
 if (((byte)DAT_0000da63 < 10) && (bVar7 == (bool)DAT_0000aa36)) {
  return;
 }
 DAT_0000aa36 = bVar7;
 DAT_0000da63._1_1_ = 0;
 uVar1 = DAT_00088044;
 iVar3 = (uint)(0x16 < DAT_0000d5e8) * 0x18;
 puVar4 = (ushort *)(&DAT_fff88b28 + iVar3);
 uVar2 = 0;
 do {
  if (uVar1 < *puVar4) break;
  uVar2 = uVar2 + 1 & 0xff;
  puVar4 = puVar4 + 2;
 } while (uVar2 < 5);
 if ((uVar2 < DAT_0000aa33) && (*(ushort *)(&DAT_fff88b2a + iVar3 + uVar2 * 4) < uVar1)) {
  uVar2 = uVar2 + 1 & 0xff;
 }
 DAT_0000aa33 = (char)uVar2;
 if (uVar2 != 0) {
  uVar6 = uVar2;
 }
 if (bVar7) {
  DAT_0000aa37 = '\x01';
  DAT_0000da65._0_1_ = 0;
LAB_fff1954d:
  uVar6 = (uint)(byte)(&DAT_fff9aeb1)[uVar6];
 }
 else if (DAT_0000aa37 != '\0') {
  if (DAT_0000da65._0_1_ < 0x14) goto LAB_fff1954d;
  DAT_0000aa37 = '\0';
 }
 cVar5 = (&DAT_fff9aea5)[uVar6 * 2];
 if (cVar5 == '\0') {
  cVar5 = '\0';
  DAT_0000aa34 = '\0';
 }
 else {
  if (DAT_0000aa34 == '\0') {
   DAT_0000aa34 = '\x01';
   DAT_0000aa35 = -0x53;
   DAT_0000da65._1_1_ = 0;
  }
  else if ((DAT_0000aa34 == '\x01') && (9 < (byte)DAT_0000da65)) {
   DAT_0000aa34 = '\x04';
   goto LAB_fff1959a;
  }
  if (DAT_0000aa34 != '\x04') goto LAB_fff1959d;
 }
LAB_fff1959a:
 DAT_0000aa35 = cVar5;
LAB_fff1959d:
 bVar8 = (DAT_0000d5aa & 0x80) != 0;
 if (bVar8 != 3 < uVar6) {
  if (bVar8) {
   DAT_0000d5aa = DAT_0000d5aa & 0x7f;
  }
  else {
   DAT_0000d5aa = DAT_0000d5aa | 0x80;
  }
  DAT_0000d5ab = DAT_0000d5ab | 0x32;
 }
 bVar8 = (DAT_0000d5aa & 0x20) != 0;
 if (bVar8 == 4 < uVar6) {
  DAT_0000da63._1_1_ = 0;
  return;
 }
 if (bVar8) {
  DAT_0000d5aa = DAT_0000d5aa & 0xdf;
 }
 else {
  DAT_0000d5aa = DAT_0000d5aa | 0x20;
 }
 DAT_0000d5ab = DAT_0000d5ab | 0x90;
 return;
}

/* @@ 0xFFF195F8 sub_FFF195F8 | 10B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF195F8(void)
{
 DAT_0000d5b4 = 0;
 return;
}

/* @@ 0xFFF19602 sub_FFF19602 | 52B | ghidra | callers(6): sub_FFF1B9B1, sub_FFF36C71, sub_FFF3A7FA, sub_FFF3AE1C, sub_FFF43730 */
void sub_FFF19602(undefined1 param_1)
{
 DAT_0000d5b4 = 1;
 DAT_0000d5b5 = 1;
 DAT_0000d5b6 = 1;
 DAT_0000da04._1_1_ = 0;
 DAT_0000aa3d = param_1;
 DAT_0000d5ab = DAT_0000d5ab | 0x40;
 return;
}

/* @@ 0xFFF19636 sub_FFF19636 | 71B | ghidra | callers(4): sub_FFF1CD23, sub_FFF28C7C, sub_FFF28ED0, sub_FFF28FBC */
void sub_FFF19636(void)
{
 if (DAT_0000d5b4 != '\0') {
  if (DAT_0000d5b5 == '\0') {
   if (0x27 < (byte)DAT_0000da04) {
    DAT_0000d5b4 = '\0';
   }
  }
  else if (DAT_0000aa3d <= (byte)DAT_0000da04) {
   DAT_0000d5ab = DAT_0000d5ab | 0x40;
   DAT_0000d5b5 = 0;
   return;
  }
 }
 return;
}

/* @@ 0xFFF1967D sub_FFF1967D | 10B | ghidra | callers(0):  */
void sub_FFF1967D(void)
{
 DAT_0000d5b6 = 0;
 return;
}

/* @@ 0xFFF19687 sub_FFF19687 | 53B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF19687(void)
{
 DAT_0000d5a9 = DAT_0000d5a9 & 0x7f;
 sub_FFF138C8();
 return;
}

/* @@ 0xFFF19693 sub_FFF19693 | 97B | ghidra | callers(7): sub_FFF04EFA, sub_FFF13422, sub_FFF19687, sub_FFF196CB, sub_FFF35F84 */
void sub_FFF19693(char param_1)
{
 byte bVar1;
 if (((DAT_0000da85 & 0x40) == 0) ||
  ((bVar1 = param_1 * -2 + 0x1e, (DAT_0000d5a9 & 0x80) != 0 && (DAT_0000d9fe._0_1_ <= bVar1)))) {
  return;
 }
 DAT_0000d5a9 = DAT_0000d5a9 | 0x80;
 DAT_0000d9fe._0_1_ = bVar1;
 sub_FFF138C8();
 return;
}

/* @@ 0xFFF196CB sub_FFF196CB | 81B | ghidra | callers(4): sub_FFF1CD23, sub_FFF28C7C, sub_FFF28ED0, sub_FFF28FBC */
void sub_FFF196CB(void)
{
 if (((DAT_0000d5a9 & 0x80) == 0) || (((DAT_0000da85 & 0x40) != 0 && (DAT_0000d9fe._0_1_ < 0x1e))))
 {
  return;
 }
 DAT_0000d5a9 = DAT_0000d5a9 & 0x7f;
 sub_FFF138C8();
 return;
}

/* @@ 0xFFF196F3 sub_FFF196F3 | 114B | ghidra | callers(1): sub_FFF1832D */
void sub_FFF196F3(void)
{
 bool bVar1;
 bool bVar2;
 if (DAT_0000c2d6 == '\0') {
  DAT_0000078d = DAT_0000078d & 0xfd;
LAB_fff19732:
  bVar2 = false;
 }
 else {
  if (((DAT_0000d5ac & 0x80) == 0) && ((DAT_0000d5ac & 0x20) == 0)) {
   DAT_0000078d = DAT_0000078d & 0xfd;
   bVar2 = false;
   bVar1 = true;
   goto LAB_fff19736;
  }
  if (((DAT_0000d5ac & 0x80) != 0) && ((DAT_0000d5ac & 0x20) == 0)) {
   DAT_0000078d = DAT_0000078d | 2;
   goto LAB_fff19732;
  }
  DAT_0000078d = DAT_0000078d & 0xfd;
  bVar2 = true;
 }
 bVar1 = false;
LAB_fff19736:
 if ((bVar2 != ((DAT_0000b1f2 & 0x80) != 0)) || (bVar1 != ((DAT_0000b1f2 & 0x40) != 0))) {
  if (bVar2 == false) {
   DAT_0000b1f2 = DAT_0000b1f2 & 0x7f;
  }
  else {
   DAT_0000b1f2 = DAT_0000b1f2 | 0x80;
  }
  if (bVar1 == false) {
   DAT_0000b1f2 = DAT_0000b1f2 & 0xbf;
  }
  else {
   DAT_0000b1f2 = DAT_0000b1f2 | 0x40;
  }
  DAT_0000b980 = DAT_0000b980 | 0x10;
 }
 return;
}

/* @@ 0xFFF19765 sub_FFF19765 | 53B | ghidra | callers(4): sub_FFF1CD23, sub_FFF28C7C, sub_FFF28ED0, sub_FFF28FBC */
void sub_FFF19765(void)
{
 bool bVar1;
 bool bVar2;
 bVar1 = sub_FFF12671();
 bVar2 = false;
 if ((!bVar1) && (bVar1 = sub_FFF12680(), bVar1)) {
  bVar2 = true;
 }
 if (bVar2 != ((DAT_0000b1f2 & 2) != 0)) {
  DAT_0000b980 = DAT_0000b980 | 0x10;
  if (bVar2 == false) {
   DAT_0000b1f2 = DAT_0000b1f2 & 0xfd;
  }
  else {
   DAT_0000b1f2 = DAT_0000b1f2 | 2;
  }
 }
 return;
}

/* @@ 0xFFF1979A sub_FFF1979A | 23B | ghidra | callers(0):  */
uint sub_FFF1979A(uint param_1)
{
 uint uVar1;
 uVar1 = sub_FFF1AB9A(param_1 & 0xff,(ushort *)&DAT_fff88b58,(ushort *)&DAT_fff88b5e,3);
 return uVar1 & 0xff;
}

/* @@ 0xFFF197B1 sub_FFF197B1 | 34B | ghidra | callers(2): sub_FFF18461, sub_FFF197BC */
uint sub_FFF197B1(void)
{
 uint uVar1;
 uVar1 = sub_FFF1979A((uint)DAT_0000c317);
 return uVar1;
}

/* @@ 0xFFF197BC sub_FFF197BC | 34B | ghidra | callers(1): sub_FFF18461 */
uint sub_FFF197BC(void)
{
 uint uVar1;
 uVar1 = sub_FFF1979A((uint)DAT_0000c318);
 return uVar1;
}

/* @@ 0xFFF197C7 sub_FFF197C7 | 23B | ghidra | callers(0):  */
uint sub_FFF197C7(uint param_1)
{
 uint uVar1;
 uVar1 = sub_FFF1AB9A(param_1 & 0xff,(ushort *)&DAT_fff88b64,(ushort *)&DAT_fff88b6a,3);
 return uVar1 & 0xff;
}

/* @@ 0xFFF197DE sub_FFF197DE | 34B | ghidra | callers(1): sub_FFF18461 */
uint sub_FFF197DE(void)
{
 uint uVar1;
 uVar1 = sub_FFF197C7((uint)DAT_0000c319);
 return uVar1;
}

/* @@ 0xFFF197E9 sub_FFF197E9 | 45B | ghidra | callers(3): sub_FFF03DED, sub_FFF1830A, sub_FFF3DE64 */
void sub_FFF197E9(void)
{
 DAT_0000aa3b = (&DAT_0000d4b4)[(byte)(&DAT_fff873df)[(uint)DAT_0000d5e8 * 0x10]];
 DAT_0000d5ab = DAT_0000d5ab | 2;
 return;
}

/* @@ 0xFFF19816 sub_FFF19816 | 26B | ghidra | callers(1): sub_FFF1832D */
void sub_FFF19816(void)
{
 if (DAT_0000d520 == DAT_00003456) {
  return;
 }
 sub_FFF365A3(6,DAT_0000d520);
 return;
}

/* @@ 0xFFF19830 sub_FFF19830 | 49B | ghidra | callers(1): sub_FFF1832D */
void sub_FFF19830(void)
{
 byte bVar1;
 bVar1 = DAT_0000d540;
 if (DAT_0000d53f != DAT_0000345a) {
  sub_FFF365A3(10,DAT_0000d53f);
 }
 if (bVar1 != DAT_0000345b) {
  sub_FFF365A3(0xb,bVar1);
 }
 return;
}

/* @@ 0xFFF19861 sub_FFF19861 | 25B | ghidra | callers(7): sub_FFF18D60, sub_FFF3D4AC, sub_FFF43863, sub_FFF4394F, sub_FFF43DFA */
undefined4 sub_FFF19861(void)
{
 undefined4 uVar1;
 uVar1 = 0;
 if (((DAT_0000c0d9 == 0x36) || (DAT_0000c0d9 == 0x38)) || (DAT_0000c0d9 == 0x3c)) {
  uVar1 = 1;
 }
 return uVar1;
}

/* @@ 0xFFF1987A sub_FFF1987A | 76B | ghidra | callers(4): sub_FFF1CD23, sub_FFF28C7C, sub_FFF28ED0, sub_FFF28FBC */
void sub_FFF1987A(void)
{
 bool bVar1;
 ushort uVar2;
 bool bVar3;
 bVar1 = false;
 if ((DAT_0000da85 & 0x40) != 0) {
  bVar3 = (DAT_0000d5a9 & 1) != 0;
  if ((bVar3) && (99 < DAT_0000d9fc._0_1_)) {
   DAT_0000d5a9 = DAT_0000d5a9 & 0xfe;
   bVar3 = false;
  }
  if ((!bVar3) && (uVar2 = sub_FFF356B7(), 0xd8 < uVar2)) {
   bVar1 = true;
  }
 }
 if (bVar1) {
  DAT_0000d5a9 = DAT_0000d5a9 | 2;
 }
 else {
  DAT_0000d5a9 = DAT_0000d5a9 & 0xfd;
 }
 return;
}

/* @@ 0xFFF198C6 sub_FFF198C6 | 110B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF198C6(void)
{
 byte bVar1;
 int iVar2;
 undefined4 *puVar3;
 iVar2 = 4;
 puVar3 = &DAT_0000aa3f;
 do {
  *(undefined1 *)puVar3 = 0;
  iVar2 = iVar2 + -1;
  puVar3 = (undefined4 *)((int)puVar3 + 1);
 } while (iVar2 != 0);
 DAT_0000aa47 = 0;
 DAT_0000aa43 = 0;
 DAT_0000aa44 = 0;
 DAT_00088110 = 0x29;
 DAT_00088111 = 0;
 DAT_00088112 = 8;
 bVar1 = DAT_00088101;
 DAT_00088101 = bVar1 & 0xfe;
 sub_FFF199C4();
 DAT_0000aa45 = DAT_0000aa45 & 0xdf | 0xc0;
 DAT_0000aa46 = 0;
 bVar1 = DAT_00087068;
 DAT_00087068 = bVar1 & 0xfe;
 bVar1 = DAT_0008734c;
 DAT_0008734c = bVar1 & 0xf8 | 3;
 bVar1 = DAT_0008720d;
 DAT_0008720d = bVar1 & 0xfe;
 return;
}

/* @@ 0xFFF19934 sub_FFF19934 | 422B | ghidra | callers(3): sub_FFF1B9B1, sub_FFF28C7C, sub_FFF28ED0 */
void sub_FFF19934(void)
{
 bool bVar1;
 sub_FFF18AF5();
 bVar1 = (DAT_0000d961 & 2) != 0;
 if (((DAT_0000aa45 & 0x80) != 0) != bVar1) {
  DAT_0000d5ab = DAT_0000d5ab | 0x20;
  if (bVar1) {
   sub_FFF199C4();
   sub_FFF199F0();
   DAT_0000aa45 = DAT_0000aa45 | 0x80;
  }
  else {
   sub_FFF19982();
   DAT_0000aa45 = DAT_0000aa45 & 0x7f;
  }
 }
 if (!bVar1) {
  sub_FFF19A04();
 }
 sub_FFF19A8E();
 return;
}

/* @@ 0xFFF19982 sub_FFF19982 | 66B | ghidra | callers(1): sub_FFF19934 */
void sub_FFF19982(void)
{
 byte bVar1;
 DAT_0000aa4b = 0;
 DAT_0000b981 = DAT_0000b981 & 0xfc;
 DAT_00088114 = 0x41;
 bVar1 = DAT_0008706c;
 DAT_0008706c = bVar1 & 0xfe;
 bVar1 = DAT_00087068;
 DAT_00087068 = bVar1 & 0xfe;
 bVar1 = DAT_0008720d;
 DAT_0008720d = bVar1 | 1;
 bVar1 = DAT_0008c063;
 DAT_0008c063 = bVar1 | 1;
 bVar1 = DAT_00088100;
 DAT_00088100 = bVar1 | 1;
 return;
}

/* @@ 0xFFF199C4 sub_FFF199C4 | 44B | ghidra | callers(3): sub_FFF198C6, sub_FFF19934, sub_FFF1CD23 */
void sub_FFF199C4(void)
{
 byte bVar1;
 DAT_00088114 = 0x40;
 bVar1 = DAT_00087068;
 DAT_00087068 = bVar1 & 0xfe;
 bVar1 = DAT_0008720d;
 DAT_0008720d = bVar1 & 0xfe;
 bVar1 = DAT_0008c063;
 DAT_0008c063 = bVar1 & 0xfe;
 bVar1 = DAT_00088100;
 DAT_00088100 = bVar1 & 0xfe;
 return;
}

/* @@ 0xFFF199F0 sub_FFF199F0 | 20B | ghidra | callers(1): sub_FFF19934 */
void sub_FFF199F0(void)
{
 if ((DAT_0000aa47._0_1_ != '\0') || ((char)DAT_0000aa47 != '\0')) {
  DAT_0000aa47 = 0;
 }
 return;
}

/* @@ 0xFFF19A04 sub_FFF19A04 | 138B | ghidra | callers(1): sub_FFF19934 */
void sub_FFF19A04(void)
{
 ushort uVar1;
 bool bVar2;
 ushort *puVar3;
 int iVar4;
 char *pcVar5;
 if (9 < DAT_0000da55._0_1_) {
  DAT_0000aa47 = DAT_0000aa47 & 0x8080;
  DAT_0000aa49 = DAT_0000aa49 & 0x80;
  DAT_0000aa4a = DAT_0000aa4a & 0x80;
 }
 bVar2 = false;
 if ((DAT_0000b981 & 2) != 0) {
  DAT_0000da55._0_1_ = 0;
  iVar4 = 4;
  puVar3 = &DAT_00002d64;
  pcVar5 = (char *)&DAT_0000aa47;
  do {
   if ((*puVar3 & 0x21) != 0) {
    bVar2 = true;
   }
   uVar1 = *puVar3 >> 1;
   *pcVar5 = ((byte)((int)(uint)uVar1 >> 1) & 0xf0) + ((byte)uVar1 & 0xf);
   puVar3 = puVar3 + 1;
   iVar4 = iVar4 + -1;
   pcVar5 = pcVar5 + 1;
  } while (iVar4 != 0);
  DAT_0000b981 = DAT_0000b981 & 0xfd;
  if ((DAT_0000aa47._0_1_ != DAT_0000aa49) || ((byte)DAT_0000aa47 != DAT_0000aa4a)) {
   bVar2 = true;
  }
  if (bVar2) {
   DAT_0000aa47 = 0;
   return;
  }
 }
 return;
}

/* @@ 0xFFF19A8E sub_FFF19A8E | 344B | ghidra | callers(0):  */
void sub_FFF19A8E(void)
{
 uint uVar1;
 char cVar2;
 uint uVar3;
 char cVar4;
 int iVar5;
 undefined4 *puVar6;
 uint uVar7;
 uint uVar8;
 byte bVar9;
 uint uVar10;
 bool bVar11;
 cVar2 = DAT_0000b5c6;
 uVar1 = (uint)DAT_0000aa47._0_1_;
 bVar11 = (DAT_0000b5b9 & 8) != 0;
 uVar3 = (int)(uint)DAT_0000b5c7 >> 4 & 7;
 uVar8 = DAT_0000b5c7 & 0xf;
 uVar10 = (int)(uint)(byte)DAT_0000aa47 >> 4 & 7;
 bVar9 = (byte)DAT_0000aa47 & 0xf;
 uVar7 = (byte)DAT_0000aa47 & 0xf;
 if (bVar11 != (bool)DAT_0000aa46) {
  DAT_0000d5ab = DAT_0000d5ab | 0x20;
  DAT_0000aa46 = bVar11;
 }
 iVar5 = 4;
 puVar6 = &DAT_0000aa3f;
 do {
  *(undefined1 *)puVar6 = 0;
  iVar5 = iVar5 + -1;
  puVar6 = (undefined4 *)((int)puVar6 + 1);
 } while (iVar5 != 0);
 if (bVar9 != 0) {
  if (uVar10 == 7) {
   bVar9 = (byte)(uVar7 << 4);
  }
  else {
   bVar9 = (byte)uVar7;
   if (uVar10 != 6) {
    if (uVar10 == 5) {
     bVar9 = (byte)(uVar7 << 4);
    }
    else if (uVar10 != 4) {
     if (uVar10 == 3) {
      DAT_0000aa3f._0_1_ = (byte)(uVar7 << 4);
     }
     else if (uVar10 == 1) {
      DAT_0000aa3f._0_1_ = (byte)(uVar7 << 1);
     }
     else if (uVar10 == 0) {
      DAT_0000aa3f._1_1_ = (byte)(uVar7 << 4);
     }
     goto LAB_fff19b37;
    }
    DAT_0000aa3f._3_1_ = bVar9;
    goto LAB_fff19b37;
   }
  }
  DAT_0000aa3f._2_1_ = bVar9;
 }
LAB_fff19b37:
 if (bVar11) {
  if (uVar3 == 7) {
   DAT_0000aa3f._2_1_ = (byte)(uVar8 << 4) | DAT_0000aa3f._2_1_;
  }
  else if (uVar3 == 6) {
   DAT_0000aa3f._2_1_ = DAT_0000aa3f._2_1_ | (byte)uVar8;
  }
  else if (uVar3 == 5) {
   DAT_0000aa3f._3_1_ = (byte)(uVar8 << 4) | (byte)DAT_0000aa3f;
  }
  else if (uVar3 == 4) {
   DAT_0000aa3f._3_1_ = (byte)DAT_0000aa3f | (byte)uVar8;
  }
  else {
   if (uVar3 == 3) {
    bVar9 = (byte)(uVar8 << 4);
   }
   else {
    if (uVar3 != 1) {
     if (uVar3 == 0) {
      DAT_0000aa3f._1_1_ = (byte)(uVar8 << 4) | DAT_0000aa3f._1_1_;
     }
     goto LAB_fff19b8c;
    }
    bVar9 = (byte)(uVar8 << 1);
   }
   DAT_0000aa3f._0_1_ = bVar9 | DAT_0000aa3f._0_1_;
  }
 }
LAB_fff19b8c:
 if ((DAT_0000c2c0 == '\0') && (cVar4 = sub_FFF435AA(), cVar4 == '\0')) {
  if ((int)uVar1 >> 7 == 0) {
   DAT_0000aa43 = DAT_0000aa43 & 0x7f;
  }
  else {
   DAT_0000aa43 = DAT_0000aa43 | 0x80;
  }
 }
 else {
  DAT_0000aa43 = DAT_0000aa43 & 0x7f;
 }
 if (((bVar11) && (DAT_0000c2c0 == '\0')) && (cVar4 = sub_FFF435AA(), cVar4 == '\0')) {
  if (cVar2 < '\0') {
   DAT_0000aa44 = DAT_0000aa44 | 0x80;
  }
  else {
   DAT_0000aa44 = DAT_0000aa44 & 0x7f;
  }
  return;
 }
 DAT_0000aa44 = 0;
 return;
}

/* @@ 0xFFF19BE6 isr_vec_104 | 363B | ghidra | callers(1): ? */
void isr_vec_104(void)
{
 uint uVar1;
 byte bVar2;
 int iVar3;
 ushort uVar4;
 double a2;
 DAT_00002d6c = DAT_00088118;
 bVar2 = DAT_0008706c;
 if ((bVar2 & 1) != 0) {
  bVar2 = DAT_0008706c;
  DAT_0008706c = bVar2 & 0xfe;
  goto LAB_fff19d4b;
 }
 if ((DAT_0000b981 & 2) != 0) {
  return;
 }
 a2 = sub_FFF7BCA1((uint)DAT_00002d6c);
 iVar3 = sub_FFF7BB78(3686.4,a2);
 if (iVar3 == 0) {
LAB_fff19c44:
  iVar3 = sub_FFF7BB78(6144.0,a2);
  if (iVar3 != 0) {
   iVar3 = sub_FFF7BB78(a2,8602.6);
   uVar4 = 1;
   if (iVar3 != 0) goto LAB_fff19ca6;
  }
  iVar3 = sub_FFF7BB78(11059.2,a2);
  if ((iVar3 == 0) || (iVar3 = sub_FFF7BB78(a2,13517.8), iVar3 == 0)) goto LAB_fff19d4b;
  uVar4 = 2;
 }
 else {
  iVar3 = sub_FFF7BB78(a2,6145.0);
  uVar4 = 0;
  if (iVar3 == 0) goto LAB_fff19c44;
 }
LAB_fff19ca6:
 bVar2 = DAT_0000aa4d;
 DAT_0000aa4e = (undefined1)uVar4;
 if ((DAT_0000b981 & 1) == 0) {
  if (uVar4 == 0) {
   DAT_0000aa4b = DAT_0000aa4b + 1;
   return;
  }
  if (((uVar4 == 2) && (2 < DAT_0000aa4b)) && (DAT_0000aa4b < 9)) {
   DAT_0000aa4d = 0;
   DAT_0000aa4c = 0;
   DAT_0000b981 = DAT_0000b981 | 1;
   return;
  }
 }
 else if ((uVar4 == 0) || (uVar4 == 1)) {
  uVar1 = (uint)DAT_0000aa4d;
  (&DAT_00002d64)[uVar1] = (&DAT_00002d64)[uVar1] << 1 | uVar4;
  DAT_0000aa4c = DAT_0000aa4c + '\x01';
  if ((uVar1 == 3) && (DAT_0000aa4c == '\t')) {
   DAT_00002d6a = DAT_00002d6a << 1;
   DAT_0000b981 = DAT_0000b981 & 0xfe | 2;
   return;
  }
  if (DAT_0000aa4c == '\n') {
   DAT_0000aa4d = bVar2 + 1;
   DAT_0000aa4c = 0;
   return;
  }
  return;
 }
LAB_fff19d4b:
 sub_FFF19D51();
 return;
}

/* @@ 0xFFF19D51 sub_FFF19D51 | 26B | ghidra | callers(1): isr_vec_104 */
void sub_FFF19D51(void)
{
 DAT_00088116 = 0;
 DAT_0000b981 = DAT_0000b981 & 0xfe;
 DAT_0000aa4b = 0;
 return;
}

/* @@ 0xFFF19D6B sub_FFF19D6B | 652B | ghidra | callers(1): sub_FFF19FF7 */
undefined4 sub_FFF19D6B(int param_1)
{
 undefined4 uVar1;
 if (param_1 < 0x65f54) {
  if (param_1 < 0x62b) {
   uVar1 = 0;
  }
  else if (param_1 < 0x7b5) {
   uVar1 = 5;
  }
  else if (param_1 < 0x9a2) {
   uVar1 = 10;
  }
  else if (param_1 < 0xc0a) {
   uVar1 = 0xf;
  }
  else if (param_1 < 0xf0d) {
   uVar1 = 0x14;
  }
  else if (param_1 < 0x12d0) {
   uVar1 = 0x19;
  }
  else if (param_1 < 0x1784) {
   uVar1 = 0x1e;
  }
  else if (param_1 < 0x1d64) {
   uVar1 = 0x23;
  }
  else if (param_1 < 0x24bd) {
   uVar1 = 0x28;
  }
  else if (param_1 < 0x2dec) {
   uVar1 = 0x2d;
  }
  else if (param_1 < 0x3967) {
   uVar1 = 0x32;
  }
  else if (param_1 < 0x47c0) {
   uVar1 = 0x37;
  }
  else if (param_1 < 0x59b0) {
   uVar1 = 0x3c;
  }
  else if (param_1 < 0x701c) {
   uVar1 = 0x41;
  }
  else if (param_1 < 0x8c22) {
   uVar1 = 0x47;
  }
  else if (param_1 < 0xaf2b) {
   uVar1 = 0x4c;
  }
  else if (param_1 < 0xdaf5) {
   uVar1 = 0x51;
  }
  else if (param_1 < 0x111b2) {
   uVar1 = 0x56;
  }
  else if (param_1 < 0x1561e) {
   uVar1 = 0x5b;
  }
  else if (param_1 < 0x1aba5) {
   uVar1 = 0x60;
  }
  else if (param_1 < 0x2168f) {
   uVar1 = 0x65;
  }
  else if (param_1 < 0x29c32) {
   uVar1 = 0x6a;
  }
  else if (param_1 < 0x3433e) {
   uVar1 = 0x6f;
  }
  else if (param_1 < 0x4140d) {
   uVar1 = 0x74;
  }
  else if (param_1 < 0x51911) {
   uVar1 = 0x79;
  }
  else {
   uVar1 = 0x7e;
  }
 }
 else if (param_1 < 0x7f729) {
  uVar1 = 0x83;
 }
 else if (param_1 < 0x9f4f3) {
  uVar1 = 0x88;
 }
 else if (param_1 < 0xc7230) {
  uVar1 = 0x8d;
 }
 else if (param_1 < 0xf8ebc) {
  uVar1 = 0x92;
 }
 else if (param_1 < 0x13726b) {
  uVar1 = 0x97;
 }
 else if (param_1 < 0x184f05) {
  uVar1 = 0x9c;
 }
 else if (param_1 < 0x1e62c6) {
  uVar1 = 0xa1;
 }
 else if (param_1 < 0x25fb77) {
  uVar1 = 0xa6;
 }
 else if (param_1 < 0x2f7a55) {
  uVar1 = 0xab;
 }
 else if (param_1 < 0x3b58ea) {
  uVar1 = 0xb0;
 }
 else if (param_1 < 0x4a2f24) {
  uVar1 = 0xb5;
 }
 else if (param_1 < 0x5cbaec) {
  uVar1 = 0xba;
 }
 else if (param_1 < 0x73e9a7) {
  uVar1 = 0xc0;
 }
 else if (param_1 < 0x90e411) {
  uVar1 = 0xc5;
 }
 else if (param_1 < 0xb51d15) {
  uVar1 = 0xca;
 }
 else if (param_1 < 0xe2645a) {
  uVar1 = 0xcf;
 }
 else if (param_1 < 0x11afd70) {
  uVar1 = 0xd4;
 }
 else if (param_1 < 0x161bccb) {
  uVar1 = 0xd9;
 }
 else if (param_1 < 0x1ba2bfe) {
  uVar1 = 0xde;
 }
 else if (param_1 < 0x228b6fd) {
  uVar1 = 0xe3;
 }
 else if (param_1 < 0x2b2e4bc) {
  uVar1 = 0xe8;
 }
 else if (param_1 < 0x35f9deb) {
  uVar1 = 0xed;
 }
 else if (param_1 < 0x4378566) {
  uVar1 = 0xf2;
 }
 else if (param_1 < 0x54566bf) {
  uVar1 = 0xf7;
 }
 else if (param_1 < 0x696c06f) {
  uVar1 = 0xfc;
 }
 else {
  uVar1 = 0xff;
 }
 return uVar1;
}

/* @@ 0xFFF19FF7 sub_FFF19FF7 | 517B | ghidra | callers(1): sub_FFF1A1FC */
void sub_FFF19FF7(char *param_1,char param_2)
{
 uint uVar1;
 undefined2 uVar2;
 short sVar3;
 int iVar4;
 char cVar5;
 short sVar6;
 byte bVar7;
 uint uVar8;
 undefined2 *puVar9;
 undefined4 uVar10;
 int iVar11;
 uint uVar12;
 short *psVar13;
 byte *pbVar14;
 uint uVar15;
 short sVar16;
 int iVar17;
 short *psVar18;
 uint uVar19;
 char *pcVar20;
 byte local_30;
 short *local_24;
 uVar8 = 0x200;
 iVar17 = 0x100;
 pbVar14 = &DAT_fff9aeb7;
 puVar9 = &DAT_00003016;
 pcVar20 = param_1;
 do {
  bVar7 = *pbVar14;
  pbVar14 = pbVar14 + 1;
  cVar5 = *pcVar20;
  pcVar20 = pcVar20 + 1;
  uVar15 = uVar8 - 1 & 0xffff;
  *puVar9 = (short)((int)cVar5 * (uint)bVar7 >> 8);
  (&DAT_00003016)[uVar15] = (short)((int)param_1[uVar15] * (uint)bVar7 >> 8);
  uVar8 = (uVar8 & 0xffff) - 1;
  iVar17 = iVar17 + -1;
  puVar9 = puVar9 + 1;
 } while (iVar17 != 0);
 uVar8 = 0;
 iVar17 = 1;
 puVar9 = &DAT_00003018;
 do {
  for (uVar15 = 0x100; uVar8 = uVar8 ^ uVar15, uVar8 < uVar15; uVar15 = uVar15 >> 1) {
  }
  if (iVar17 < (int)uVar8) {
   uVar2 = *puVar9;
   *puVar9 = (&DAT_00003016)[uVar8];
   (&DAT_00003016)[uVar8] = uVar2;
  }
  iVar17 = iVar17 + 1;
  puVar9 = puVar9 + 1;
 } while (iVar17 < 0x1ff);
 local_30 = 0;
 uVar8 = 1;
 while (uVar15 = uVar8 << 1, (uVar15 & 0xffff) < 0x201) {
  local_30 = local_30 + 1;
  uVar12 = 0;
  do {
   sVar6 = (&DAT_00003016)[uVar12 + uVar8 & 0xffff];
   (&DAT_00003016)[uVar12 + uVar8 & 0xffff] = (&DAT_00003016)[uVar12] - sVar6;
   (&DAT_00003016)[uVar12] = (&DAT_00003016)[uVar12] + sVar6;
   uVar12 = uVar12 + (uVar15 & 0xffff) & 0xffff;
  } while (uVar12 < 0x200);
  iVar17 = (local_30 - 1) * 2;
  local_24 = (short *)((int)&PTR_DAT_fff89d70 + iVar17);
  psVar18 = (short *)(&DAT_fff88b70 + iVar17);
  for (iVar17 = 1; iVar17 < (int)(uVar8 >> 1); iVar17 = iVar17 + 1) {
   sVar6 = *psVar18;
   sVar3 = *local_24;
   uVar12 = 0;
   do {
    uVar1 = uVar12 + iVar17 & 0xffff;
    uVar19 = (uVar15 & 0xffff) + uVar12;
    iVar11 = (int)(short)(&DAT_00003016)[uVar8 + uVar1 & 0xffff];
    iVar4 = (int)(short)(&DAT_00003016)[uVar19 - iVar17 & 0xffff];
    psVar13 = &DAT_00003016 + ((uVar12 + uVar8) - iVar17 & 0xffff);
    sVar16 = (short)(sVar6 * iVar4 - sVar3 * iVar11 >> 0xe);
    (&DAT_00003016)[uVar8 + uVar1 & 0xffff] = sVar16 - *psVar13;
    (&DAT_00003016)[uVar19 - iVar17 & 0xffff] = *psVar13 + sVar16;
    sVar16 = (short)(sVar6 * iVar11 + sVar3 * iVar4 >> 0xe);
    *psVar13 = (&DAT_00003016)[uVar1] - sVar16;
    (&DAT_00003016)[uVar1] = (&DAT_00003016)[uVar1] + sVar16;
    uVar12 = uVar19 & 0xffff;
   } while (uVar12 < 0x200);
   local_24 = local_24 + 9;
   psVar18 = psVar18 + 9;
  }
  uVar8 = uVar15 & 0xffff;
 }
 uVar8 = 0x162;
 psVar18 = &DAT_00003152;
 iVar17 = 0x35;
 pbVar14 = &DAT_0000aa84;
 if (param_2 == '\0') {
  do {
   sVar6 = *psVar18;
   psVar18 = psVar18 + 1;
   uVar10 = sub_FFF19D6B((int)sVar6 * (int)sVar6 +
              (int)(short)(&DAT_00003016)[uVar8 - 1 & 0xffff] *
              (int)(short)(&DAT_00003016)[uVar8 - 1 & 0xffff]);
   *pbVar14 = (byte)uVar10;
   uVar8 = (uVar8 & 0xffff) - 1;
   iVar17 = iVar17 + -1;
   pbVar14 = pbVar14 + 1;
  } while (iVar17 != 0);
 }
 else {
  do {
   sVar6 = *psVar18;
   psVar18 = psVar18 + 1;
   iVar11 = sub_FFF19D6B((int)sVar6 * (int)sVar6 +
              (int)(short)(&DAT_00003016)[uVar8 - 1 & 0xffff] *
              (int)(short)(&DAT_00003016)[uVar8 - 1 & 0xffff]);
   *pbVar14 = (byte)(iVar11 + (uint)*pbVar14 >> 1);
   uVar8 = (uVar8 & 0xffff) - 1;
   iVar17 = iVar17 + -1;
   pbVar14 = pbVar14 + 1;
  } while (iVar17 != 0);
 }
 return;
}

/* @@ 0xFFF1A1FC sub_FFF1A1FC | 60B | ghidra | callers(1): sub_FFF4309C */
void sub_FFF1A1FC(void)
{
 sub_FFF19FF7(&DAT_00002e11,DAT_00003014 != '\0');
 sub_FFF1A4C1('\x04');
 DAT_00003014 = DAT_00003014 + '\x01';
 return;
}

/* @@ 0xFFF1A238 sub_FFF1A238 | 58B | ghidra | callers(1): sub_FFF1A42C */
void sub_FFF1A238(void)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = &DAT_00002d6e;
 for (iVar2 = 0x35; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 DAT_00002da3 = 0;
 puVar1 = &DAT_00002da4;
 for (iVar2 = 0x6a; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 DAT_00002e0e = 0;
 puVar1 = &DAT_0000aa4f;
 for (iVar2 = 0x35; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 return;
}

/* @@ 0xFFF1A272 sub_FFF1A272 | 182B | ghidra | callers(0):  */
void sub_FFF1A272(byte *param_1)
{
 byte bVar1;
 int iVar2;
 undefined1 *puVar3;
 byte *pbVar4;
 short *psVar5;
 byte *pbVar6;
 int iVar7;
 byte *pbVar8;
 uint uVar9;
 iVar2 = sub_FFF0EF02();
 if (DAT_00002e0e != '\x01') {
  puVar3 = &DAT_00002d6e;
  for (iVar7 = 0x35; iVar7 != 0; iVar7 = iVar7 + -1) {
   *puVar3 = 0;
   puVar3 = puVar3 + 1;
  }
  DAT_00002da3 = 0;
  puVar3 = &DAT_00002da4;
  for (iVar7 = 0x6a; iVar7 != 0; iVar7 = iVar7 + -1) {
   *puVar3 = 0;
   puVar3 = puVar3 + 1;
  }
  DAT_00002e0e = '\x01';
 }
 if (iVar2 == 0x12) {
  pbVar8 = &DAT_00002d6e + (uint)DAT_00002da3 * 0x35;
  iVar7 = 0x35;
  psVar5 = (short *)&DAT_00002da4;
  pbVar4 = pbVar8;
  do {
   bVar1 = *pbVar4;
   pbVar4 = pbVar4 + 1;
   *psVar5 = *psVar5 - (ushort)bVar1;
   iVar7 = iVar7 + -1;
   psVar5 = psVar5 + 1;
  } while (iVar7 != 0);
  pbVar4 = pbVar8;
  pbVar6 = param_1;
  for (iVar7 = 0x35; iVar7 != 0; iVar7 = iVar7 + -1) {
   *pbVar4 = *pbVar6;
   pbVar4 = pbVar4 + 1;
   pbVar6 = pbVar6 + 1;
  }
  iVar7 = 0x35;
  psVar5 = (short *)&DAT_00002da4;
  do {
   bVar1 = *pbVar8;
   pbVar8 = pbVar8 + 1;
   *psVar5 = *psVar5 + (ushort)bVar1;
   iVar7 = iVar7 + -1;
   psVar5 = psVar5 + 1;
  } while (iVar7 != 0);
 }
 uVar9 = DAT_00002da3 + 1;
 DAT_00002da3 = (byte)uVar9;
 if ((uVar9 & 0xff) != 0) {
  DAT_00002da3 = 0;
 }
 pbVar4 = &DAT_0000aa4f;
 for (iVar7 = 0x35; iVar7 != 0; iVar7 = iVar7 + -1) {
  *pbVar4 = *param_1;
  pbVar4 = pbVar4 + 1;
  param_1 = param_1 + 1;
 }
 if (iVar2 == 0x12) {
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
  return;
 }
 return;
}

/* @@ 0xFFF1A328 sub_FFF1A328 | 142B | ghidra | callers(1): sub_FFF1A3B6 */
undefined1 sub_FFF1A328(void)
{
 char cVar2;
 undefined1 *puVar1;
 undefined1 *puVar3;
 int iVar4;
 undefined1 local_4;
 local_4 = 0;
 if (DAT_0000aaef == '\0') {
  if ((DAT_0000d5a8 & 0x80) == 0) {
   puVar1 = &DAT_0000aab9;
   for (iVar4 = 0x35; iVar4 != 0; iVar4 = iVar4 + -1) {
    *puVar1 = 0;
    puVar1 = puVar1 + 1;
   }
   DAT_0000aaee = DAT_0000aaee + '\x01';
  }
 }
 else if ((((DAT_0000dae4 & 0x40) == 0) && (cVar2 = sub_FFF1A4ED(), cVar2 == '\x04')) &&
     (1 < DAT_00003014)) {
  puVar1 = &DAT_0000aab9;
  puVar3 = &DAT_0000aa84;
  for (iVar4 = 0x35; iVar4 != 0; iVar4 = iVar4 + -1) {
   *puVar1 = *puVar3;
   puVar1 = puVar1 + 1;
   puVar3 = puVar3 + 1;
  }
  DAT_0000aaee = DAT_0000aaee + '\x01';
  sub_FFF1A4C1('\0');
 }
 else {
  local_4 = 1;
 }
 return local_4;
}

/* @@ 0xFFF1A3B6 sub_FFF1A3B6 | 80B | ghidra | callers(1): sub_FFF1A450 */
void sub_FFF1A3B6(void)
{
 char cVar1;
 if ((((DAT_0000aaef != '\0') && ((DAT_0000dae4 & 0x40) == 0)) &&
   (cVar1 = sub_FFF1A4ED(), cVar1 == '\x04')) && (DAT_00003014 < 2)) {
  sub_FFF1A4C1('\x01');
 }
 if ((0x6f < (byte)DAT_0000da20) && (cVar1 = sub_FFF1A328(), cVar1 == '\0')) {
  DAT_0000da20._1_1_ = 0;
 }
 return;
}

/* @@ 0xFFF1A406 sub_FFF1A406 | 38B | ghidra | callers(0):  */
void sub_FFF1A406(void)
{
 if ((DAT_0000aaf0 == '\0') || (DAT_0000aaee == DAT_0000aaf1)) {
  return;
 }
 DAT_0000aaf1 = DAT_0000aaee;
 sub_FFF1A272(&DAT_0000aab9);
 return;
}

/* @@ 0xFFF1A42C sub_FFF1A42C | 36B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF1A42C(void)
{
 sub_FFF1A238();
 DAT_0000aaef = 0;
 DAT_0000aaf0 = 0;
 DAT_00002e10 = 1;
 DAT_00003012 = 0;
 return;
}

/* @@ 0xFFF1A450 sub_FFF1A450 | 333B | ghidra | callers(1): sub_FFF28C7C */
void sub_FFF1A450(void)
{
 int iVar1;
 char cVar2;
 bool bVar3;
 iVar1 = sub_FFF0EF02();
 bVar3 = iVar1 == 0x12;
 cVar2 = sub_FFF03190();
 DAT_0000aaef = cVar2 == '\x02';
 cVar2 = sub_FFF1A4ED();
 if ((cVar2 == '\x02') && ((DAT_0000dae4 & 0x40) == 0)) {
  sub_FFF1A4C1('\x03');
  sub_FFF005CF(10);
 }
 if ((bVar3 != (bool)DAT_0000aaf0) && (DAT_0000aaf0 = bVar3, bVar3)) {
  DAT_0000da20._1_1_ = 0;
  DAT_0000aaf1 = DAT_0000aaee;
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
 }
 sub_FFF1A3B6();
 sub_FFF1A406();
 return;
}

/* @@ 0xFFF1A4C1 sub_FFF1A4C1 | 44B | ghidra | callers(7): sub_FFF18866, sub_FFF1A1FC, sub_FFF1A328, sub_FFF1A3B6, sub_FFF1A450 */
void sub_FFF1A4C1(char param_1)
{
 if (param_1 == '\0') {
  DAT_00003014 = 0;
 }
 else if (param_1 != '\x01') {
  DAT_00002e10 = param_1;
  return;
 }
 DAT_00003012 = 0;
 DAT_00002e10 = 1;
 return;
}

/* @@ 0xFFF1A4ED sub_FFF1A4ED | 9B | ghidra | callers(4): sub_FFF1A328, sub_FFF1A3B6, sub_FFF1A450, sub_FFF1A4F6 */
undefined1 sub_FFF1A4ED(void)
{
 return DAT_00002e10;
}

/* @@ 0xFFF1A4F6 sub_FFF1A4F6 | 58B | ghidra | callers(1): isr_vec_128 */
void sub_FFF1A4F6(undefined1 param_1)
{
 char cVar1;
 cVar1 = sub_FFF1A4ED();
 if (cVar1 == '\x01') {
  (&DAT_00002e11)[DAT_00003012] = param_1;
  DAT_00003012 = DAT_00003012 + 1;
  if (0x1ff < DAT_00003012) {
   sub_FFF1A4C1('\x02');
  }
 }
 return;
}

/* @@ 0xFFF1A530 sub_FFF1A530 | 33B | ghidra | callers(1): sub_FFF1C774 */
void sub_FFF1A530(void)
{
 undefined1 *puVar1;
 undefined1 *puVar2;
 int iVar3;
 puVar1 = &DAT_0000c142;
 puVar2 = &DAT_fff9afb7;
 for (iVar3 = 0xf; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = puVar2 + 1;
 }
 puVar1 = &DAT_0000c151;
 puVar2 = &DAT_fff9afc6;
 for (iVar3 = 8; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = puVar2 + 1;
 }
 return;
}

/* @@ 0xFFF1A551 sub_FFF1A551 | 18B | ghidra | callers(1): sub_FFF1C774 */
void sub_FFF1A551(void)
{
 undefined1 *puVar1;
 undefined1 *puVar2;
 int iVar3;
 puVar2 = &DAT_fff9afce;
 puVar1 = &DAT_0000c159;
 for (iVar3 = 0x1e; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = puVar2 + 1;
 }
 return;
}

/* @@ 0xFFF1A563 sub_FFF1A563 | 12B | ghidra | callers(2): sub_FFF08BBB, sub_FFF10269 */
undefined1 sub_FFF1A563(uint param_1)
{
 return (&DAT_fff9afec)[param_1 & 0xff];
}

/* @@ 0xFFF1A56F sub_FFF1A56F | 18B | ghidra | callers(1): sub_FFF237C0 */
undefined1 sub_FFF1A56F(uint param_1,uint param_2)
{
 return (&DAT_fff9afb7)[(param_1 & 0xff) * 3 + (param_2 & 0xff)];
}

/* @@ 0xFFF1A581 sub_FFF1A581 | 12B | ghidra | callers(2): sub_FFF1A6AC, sub_FFF1A8D3 */
undefined1 sub_FFF1A581(uint param_1)
{
 return (&DAT_fff9aff4)[param_1 & 0xff];
}

/* @@ 0xFFF1A58D sub_FFF1A58D | 55B | ghidra | callers(2): sub_FFF1A6AC, sub_FFF1A8D3 */
int sub_FFF1A58D(uint param_1,uint param_2)
{
 byte bVar1;
 int iVar2;
 bVar1 = (&DAT_0000c142)[(param_1 & 0xff) * 3 + (param_2 & 0xff)];
 if ((param_1 & 0xff) == 4) {
  iVar2 = (uint)(byte)(bVar1 + 1) * 200;
 }
 else if (bVar1 < 10) {
  iVar2 = (uint)(byte)(bVar1 + 1) * 0x32;
 }
 else {
  iVar2 = (uint)(byte)(bVar1 - 4) * 100;
 }
 return iVar2;
}

/* @@ 0xFFF1A5C4 sub_FFF1A5C4 | 12B | ghidra | callers(1): sub_FFF1A6AC */
undefined2 sub_FFF1A5C4(uint param_1)
{
 return *(undefined2 *)(&DAT_fff8af70 + (param_1 & 0xff) * 2);
}

/* @@ 0xFFF1A5D0 sub_FFF1A5D0 | 94B | ghidra | callers(0):  */
uint sub_FFF1A5D0(char param_1,ushort param_2)
{
 uint uVar1;
 if (param_1 == '\x02') {
  if (param_2 < 0x1f5) {
   uVar1 = (uint)DAT_0000c0d3;
   goto LAB_fff1a62b;
  }
  uVar1 = (uint)DAT_0000c0d3;
 }
 else {
  if (param_1 != '\x03') {
   if (param_1 == '\x04') {
    uVar1 = 0;
   }
   else {
    uVar1 = 0x5dc;
   }
   goto LAB_fff1a62b;
  }
  uVar1 = (uint)*(ushort *)(&DAT_fff8af76 + ((uint)DAT_0000c40c * 3 + (uint)DAT_0000c40d) * 2);
  if (param_2 < 0x1f5) goto LAB_fff1a62b;
 }
 uVar1 = ((uVar1 + 0xc) / 0x19) * 0x19;
LAB_fff1a62b:
 return uVar1 & 0xffff;
}

/* @@ 0xFFF1A62E sub_FFF1A62E | 108B | ghidra | callers(1): sub_FFF1A79B */
uint sub_FFF1A62E(char param_1,char param_2,ushort param_3)
{
 uint uVar1;
 if (param_1 == '\x01') {
  uVar1 = sub_FFF1A5D0(param_2,param_3);
  return uVar1;
 }
 return 0;
}

/* @@ 0xFFF1A63C sub_FFF1A63C | 60B | ghidra | callers(3): sub_FFF0AFC2, sub_FFF10C32, sub_FFF1A678 */
undefined1 * sub_FFF1A63C(uint param_1)
{
 char cVar1;
 cVar1 = sub_FFF0E487(DAT_0000d5f2 & 0xf,(DAT_0000d5f3 & 0x80) != 0);
 return &DAT_0000c159 + cVar1 * 6 + (uint)(DAT_0000d5f2 >> 4) * 2 + (param_1 & 0xff);
}

/* @@ 0xFFF1A678 sub_FFF1A678 | 22B | ghidra | callers(1): sub_FFF0860D */
void sub_FFF1A678(undefined1 param_1,byte param_2)
{
 undefined1 *puVar1;
 puVar1 = sub_FFF1A63C((uint)param_2);
 *puVar1 = param_1;
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 return;
}

/* @@ 0xFFF1A68E sub_FFF1A68E | 30B | ghidra | callers(2): sub_FFF08BBB, sub_FFF237C0 */
void sub_FFF1A68E(byte param_1,uint param_2)
{
 *(undefined2 *)(&DAT_0000c159 + (param_2 & 0xff) * 2 + (uint)param_1 * 6) = 0;
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 return;
}

/* @@ 0xFFF1A6AC sub_FFF1A6AC | 136B | ghidra | callers(5): sub_FFF08BBB, sub_FFF10269, sub_FFF1A89B, sub_FFF237C0, sub_FFF3F511 */
void sub_FFF1A6AC(void)
{
 byte bVar1;
 char cVar5;
 uint uVar2;
 ushort uVar4;
 uint uVar3;
 int iVar6;
 cVar5 = sub_FFF0E487(DAT_0000d5f2 & 0xf,(DAT_0000d5f3 & 0x80) != 0);
 uVar2 = (uint)cVar5;
 bVar1 = DAT_0000d5f2 >> 4;
 DAT_00003462 = sub_FFF1A581(uVar2);
 if (DAT_00003462 == '\0') {
  uVar4 = sub_FFF1A5C4((uint)bVar1);
  uVar3 = (uint)uVar4;
  iVar6 = 0;
  DAT_00003467 = 0;
  DAT_00003468 = 0;
 }
 else {
  uVar3 = sub_FFF1A58D(uVar2,(uint)bVar1);
  DAT_00003468 = 0;
  iVar6 = 200;
  if (((uVar2 != 4) && (iVar6 = 0x32, uVar2 == 2)) && (599 < (int)uVar3)) {
   DAT_00003468 = (undefined1)((int)(uVar3 - 600) / 100);
  }
  uVar2 = uVar3;
  if (iVar6 != 0 && (iVar6 != -0x80000000 || uVar3 != 0xffffffff)) {
   uVar2 = (int)uVar3 / iVar6;
  }
  DAT_00003467 = (undefined1)((int)uVar2 / 2);
 }
 DAT_00003464 = (undefined2)uVar3;
 DAT_00003466 = (undefined1)iVar6;
 sub_FFF1A79B();
 return;
}

/* @@ 0xFFF1A734 sub_FFF1A734 | 103B | ghidra | callers(1): sub_FFF1A79B */
void sub_FFF1A734(int param_1,uint param_2,uint param_3,char param_4,undefined4 param_5)
{
 short sVar1;
 int iVar2;
 int iVar3;
 int iVar4;
 int iVar5;
 int iVar6;
 int iVar7;
 iVar4 = ((int)param_4 + (int)DAT_00003468) * (uint)DAT_00003466;
 iVar6 = ((int)param_5._0_1_ + (int)DAT_00003468) * (uint)DAT_00003466;
 iVar7 = (param_3 & 0xffff) + iVar4;
 iVar5 = (param_3 & 0xffff) + iVar6;
 iVar2 = (int)(param_2 & 0xffff) >> 1;
 if (iVar7 < iVar5) {
  iVar3 = iVar5 - iVar2;
 }
 else {
  iVar3 = iVar7 - iVar2;
  iVar7 = iVar5;
 }
 *(short *)(param_1 + 2) = (short)iVar4;
 *(short *)(param_1 + 4) = (short)iVar6;
 *(short *)(param_1 + 6) = (short)iVar3;
 sVar1 = (short)(iVar7 + iVar2);
 *(short *)(param_1 + 8) = sVar1;
 *(short *)(param_1 + 10) = sVar1 - (short)iVar3;
 *(short *)(param_1 + 0xc) = (short)((iVar3 + iVar7 + iVar2) / 2);
 *(short *)(param_1 + 0xe) = (short)((iVar4 + iVar6) / 2);
 return;
}

/* @@ 0xFFF1A79B sub_FFF1A79B | 256B | ghidra | callers(7): sub_FFF0860D, sub_FFF10C32, sub_FFF1A6AC, sub_FFF21262, sub_FFF3AD03 */
void sub_FFF1A79B(void)
{
 char cVar1;
 byte bVar2;
 char cVar5;
 int iVar3;
 uint uVar4;
 int iVar6;
 undefined1 uVar7;
 char cVar8;
 undefined1 uVar9;
 uint uVar10;
 undefined4 uVar11;
 cVar5 = sub_FFF0E487(DAT_0000d5f2 & 0xf,(DAT_0000d5f3 & 0x80) != 0);
 bVar2 = DAT_0000d5f2;
 cVar1 = DAT_00003462;
 iVar3 = (int)cVar5;
 uVar11 = 0xfff1a7ca;
 uVar4 = sub_FFF1A62E(DAT_00003462,cVar5,DAT_00003464);
 if (cVar1 == '\x01') {
  iVar6 = (uint)(bVar2 >> 4) * 2 + iVar3 * 6;
  DAT_0000346d = (&DAT_0000c15a)[iVar6];
  DAT_0000346c = (&DAT_0000c159)[iVar6];
 }
 else {
  DAT_0000346d = 0;
  DAT_0000346c = '\0';
 }
 DAT_0000346a = (undefined2)uVar4;
 uVar10 = (uint)DAT_00003464;
 uVar9 = 0;
 if (((((iVar3 == 0) || (iVar3 == 1)) || (iVar3 == 2)) || (iVar3 == 3)) && (uVar10 < 0x1f5)) {
  uVar9 = 1;
 }
 if (((DAT_0000d5f1 & 0x80) != 0) ||
  (cVar8 = DAT_0000346c, uVar7 = DAT_0000346d,
  (bool)((DAT_0000d5a8 & 0x40) != 0 & ~((DAT_0000d5a8 & 0x80) != 0)))) {
  cVar8 = '\0';
  uVar7 = 0;
 }
 uVar11 = CONCAT13(uVar7,(int3)uVar11);
 DAT_0000346e = uVar9;
 sub_FFF1A734(0x346e,uVar10,uVar4,cVar8,uVar11);
 if (DAT_000008f9 != '\0') {
  if (cVar1 == '\x01') {
   uVar10 = (uint)(uVar10 < 500) * 500 + (uVar10 >= 500) * uVar10;
  }
  uVar11 = 0xfff1a874;
  uVar4 = sub_FFF1A62E(cVar1,cVar5,(ushort)uVar10);
  uVar7 = 0;
  cVar8 = '\0';
  uVar9 = 0;
 }
 DAT_0000347e = uVar9;
 sub_FFF1A734(0x347e,uVar10 & 0xffff,uVar4,cVar8,CONCAT13(uVar7,(int3)uVar11));
 return;
}

/* @@ 0xFFF1A89B sub_FFF1A89B | 56B | ghidra | callers(3): sub_FFF3B01E, sub_FFF3CCA3, sub_FFF3CCBF */
void sub_FFF1A89B(char param_1)
{
 bool bVar1;
 bVar1 = (DAT_0000c0d0 & 0x20) != 0;
 if (bVar1 != (bool)param_1) {
  if (bVar1) {
   DAT_0000c0d0 = DAT_0000c0d0 & 0xdf;
  }
  else {
   DAT_0000c0d0 = DAT_0000c0d0 | 0x20;
  }
  if (param_1 != '\0') {
   _DAT_0000c40c = 0x200;
  }
  sub_FFF1A6AC();
  DAT_0000d5ab = DAT_0000d5ab | 0xd0;
 }
 return;
}

/* @@ 0xFFF1A8D3 sub_FFF1A8D3 | 77B | ghidra | callers(2): sub_FFF1A920, sub_FFF1A938 */
undefined1 * sub_FFF1A8D3(byte param_1,uint param_2,uint param_3)
{
 uint uVar1;
 char cVar4;
 int iVar2;
 undefined1 *puVar3;
 uint uVar5;
 uVar1 = param_2 & 0xff;
 cVar4 = sub_FFF1A581(uVar1);
 uVar5 = 0xff;
 if (cVar4 == '\x01') {
  iVar2 = sub_FFF1A58D(uVar1,param_3 & 0xff);
  uVar5 = (uint)(byte)(&DAT_fff9affc)[uVar1 * 2 + (uint)(599 < iVar2)];
 }
 puVar3 = (undefined1 *)0x0;
 if (uVar5 != 0xff) {
  puVar3 = &DAT_0000c151 + (uint)(0x11 < param_1) * 4 + uVar5;
 }
 return puVar3;
}

/* @@ 0xFFF1A920 sub_FFF1A920 | 24B | ghidra | callers(8): sub_FFF09AB3, sub_FFF0A89F, sub_FFF0B5FB, sub_FFF1268F, sub_FFF1E125 */
undefined1 sub_FFF1A920(byte param_1,uint param_2,uint param_3)
{
 undefined1 *puVar1;
 undefined1 uVar2;
 puVar1 = sub_FFF1A8D3(param_1,param_2 & 0xff,param_3 & 0xff);
 uVar2 = 0xff;
 if (puVar1 != (undefined1 *)0x0) {
  uVar2 = *puVar1;
 }
 return uVar2;
}

/* @@ 0xFFF1A938 sub_FFF1A938 | 32B | ghidra | callers(2): sub_FFF09AB3, sub_FFF2381A */
void sub_FFF1A938(byte param_1,uint param_2,uint param_3,undefined1 param_4)
{
 undefined1 *puVar1;
 puVar1 = sub_FFF1A8D3(param_1,param_2 & 0xff,param_3 & 0xff);
 if (puVar1 != (undefined1 *)0x0) {
  *puVar1 = param_4;
  DAT_0000d5ab = DAT_0000d5ab | 0x50;
 }
 return;
}

/* @@ 0xFFF1A958 sub_FFF1A958 | 19B | ghidra | callers(33): sub_FFF07504, sub_FFF075B0, sub_FFF075FF, sub_FFF07938, sub_FFF082E7 */
uint sub_FFF1A958(uint param_1)
{
 return (param_1 & 0xf) + ((param_1 & 0xf0) >> 1) + ((param_1 & 0xf0) >> 3) & 0xff;
}

/* @@ 0xFFF1A96B sub_FFF1A96B | 42B | ghidra | callers(12): sub_FFF0738E, sub_FFF073B4, sub_FFF073EA, sub_FFF0744C, sub_FFF08304 */
int sub_FFF1A96B(ushort *param_1)
{
 uint uVar1;
 uVar1 = *param_1 & 0xf0f0;
 uVar1 = (*param_1 & 0xf0f) + (uVar1 >> 1) + (uVar1 >> 3);
 return ((int)uVar1 >> 8 & 0xffU) * 100 + (uVar1 & 0xff);
}

/* @@ 0xFFF1A995 sub_FFF1A995 | 24B | ghidra | callers(7): sub_FFF07414, sub_FFF08DD6, sub_FFF0911D, sub_FFF1A9AD, sub_FFF2D54C */
int sub_FFF1A995(ushort *param_1)
{
 int iVar1;
 int iVar2;
 iVar1 = sub_FFF1A96B(param_1);
 iVar2 = sub_FFF1A96B(param_1 + 1);
 return iVar2 + iVar1 * 10000;
}

/* @@ 0xFFF1A9AD sub_FFF1A9AD | 28B | ghidra | callers(7): sub_FFF07324, sub_FFF0752D, sub_FFF08046, sub_FFF08DD6, sub_FFF22762 */
int sub_FFF1A9AD(byte *param_1)
{
 uint uVar1;
 int iVar2;
 uVar1 = sub_FFF1A958((uint)*param_1);
 iVar2 = sub_FFF1A995((ushort *)(param_1 + 1));
 return iVar2 + uVar1 * 100000000;
}

/* @@ 0xFFF1A9C9 sub_FFF1A9C9 | 25B | ghidra | callers(41): sub_FFF0AAB4, sub_FFF0ABCD, sub_FFF0ADF0, sub_FFF0B2CD, sub_FFF0B3EB */
uint sub_FFF1A9C9(uint param_1)
{
 return ((param_1 & 0xff) / 10) * 0x10 + (param_1 & 0xff) % 10 & 0xff;
}

/* @@ 0xFFF1A9E2 sub_FFF1A9E2 | 40B | ghidra | callers(33): sub_FFF05171, sub_FFF0AA62, sub_FFF0ABDF, sub_FFF0B2CD, sub_FFF0B3EB */
void sub_FFF1A9E2(undefined1 *param_1,uint param_2)
{
 uint uVar1;
 uVar1 = sub_FFF1A9C9((param_2 & 0xffff) / 100 & 0xff);
 *param_1 = (char)uVar1;
 uVar1 = sub_FFF1A9C9((param_2 & 0xffff) % 100);
 param_1[1] = (char)uVar1;
 return;
}

/* @@ 0xFFF1AA0A sub_FFF1AA0A | 81B | ghidra | callers(38): sub_FFF07847, sub_FFF08046, sub_FFF08DD6, sub_FFF0A529, sub_FFF0A9AF */
void sub_FFF1AA0A(int param_1,uint param_2,int param_3)
{
 uint uVar1;
 undefined1 *puVar2;
 puVar2 = (undefined1 *)(param_1 + param_3 + -2);
 sub_FFF1A9E2(puVar2,param_2 % 10000);
 if (param_3 != 3) {
  param_2 = param_2 / 10000;
  puVar2 = (undefined1 *)(param_1 + param_3 + -4);
  sub_FFF1A9E2(puVar2,param_2 % 10000);
  if (param_3 == 4) {
   return;
  }
 }
 uVar1 = sub_FFF1A9C9(param_2 / 10000 & 0xff);
 puVar2[-1] = (char)uVar1;
 return;
}

/* @@ 0xFFF1AA5B sub_FFF1AA5B | 22B | ghidra | callers(10): sub_FFF22762, sub_FFF2283B, sub_FFF228EB, sub_FFF2D4F9, sub_FFF2D54C */
void sub_FFF1AA5B(char *param_1,char *param_2,int param_3)
{
 char cVar1;
 char *pcVar2;
 for (; param_3 != 0; param_3 = param_3 + -1) {
  cVar1 = *param_2;
  pcVar2 = param_2 + 1;
  param_2 = param_2 + 2;
  *param_1 = cVar1 * '\x10' + *pcVar2;
  param_1 = param_1 + 1;
 }
 return;
}

/* @@ 0xFFF1AA71 sub_FFF1AA71 | 24B | ghidra | callers(10): sub_FFF22A0E, sub_FFF2D4F9, sub_FFF2D54C, sub_FFF2DAAE, sub_FFF2DBDA */
void sub_FFF1AA71(undefined1 *param_1,byte *param_2,int param_3)
{
 byte bVar1;
 byte *pbVar2;
 for (; param_3 != 0; param_3 = param_3 + -1) {
  pbVar2 = param_1 + 1;
  *param_1 = (char)((int)(uint)*param_2 >> 4);
  bVar1 = *param_2;
  param_2 = param_2 + 1;
  param_1 = param_1 + 2;
  *pbVar2 = bVar1 & 0xf;
 }
 return;
}

/* @@ 0xFFF1AA89 sub_FFF1AA89 | 23B | ghidra | callers(25): sub_FFF0D49E, sub_FFF1AAE9, sub_FFF1EC0A, sub_FFF2AF36, sub_FFF2AF64 */
bool sub_FFF1AA89(int param_1,uint param_2)
{
 return (*(byte *)(param_1 + ((int)param_2 >> 3)) & (&DAT_fff9b00c)[param_2 & 7]) != 0;
}

/* @@ 0xFFF1AAA0 sub_FFF1AAA0 | 31B | ghidra | callers(24): sub_FFF2A5A1, sub_FFF2AFBF, sub_FFF2AFF0, sub_FFF3F9EA, sub_FFF50768 */
void sub_FFF1AAA0(int param_1,uint param_2,int param_3)
{
 byte *pbVar1;
 byte bVar2;
 pbVar1 = (byte *)(param_1 + ((int)param_2 >> 3));
 bVar2 = *pbVar1;
 if (param_3 == 0) {
  bVar2 = bVar2 & ~(&DAT_fff9b00c)[param_2 & 7];
 }
 else {
  bVar2 = bVar2 | (&DAT_fff9b00c)[param_2 & 7];
 }
 *pbVar1 = bVar2;
 return;
}

/* @@ 0xFFF1AABF sub_FFF1AABF | 20B | ghidra | callers(5): sub_FFF04EFA, sub_FFF075FF, sub_FFF07938, sub_FFF082E7, sub_FFF1AAD3 */
undefined4 sub_FFF1AABF(byte param_1)
{
 undefined4 uVar1;
 uVar1 = 1;
 if ((0x9f < param_1) || (9 < (param_1 & 0xf))) {
  uVar1 = 0;
 }
 return uVar1;
}

/* @@ 0xFFF1AAD3 sub_FFF1AAD3 | 22B | ghidra | callers(15): sub_FFF07324, sub_FFF0738E, sub_FFF073B4, sub_FFF073EA, sub_FFF07414 */
int sub_FFF1AAD3(byte *param_1,int param_2)
{
 byte bVar1;
 int iVar2;
 do {
  bVar1 = *param_1;
  param_1 = param_1 + 1;
  iVar2 = sub_FFF1AABF(bVar1);
  if (iVar2 == 0) {
   return 0;
  }
  param_2 = param_2 + -1;
 } while (param_2 != 0);
 return iVar2;
}

/* @@ 0xFFF1AAE9 sub_FFF1AAE9 | 4B | ghidra | callers(2): sub_FFF1AAED, sub_FFF28862 */
bool sub_FFF1AAE9(int param_1,uint param_2)
{
 bool bVar1;
 bVar1 = sub_FFF1AA89(param_1,param_2 & 0xff);
 return bVar1;
}

/* @@ 0xFFF1AAED sub_FFF1AAED | 26B | ghidra | callers(7): sub_FFF07582, sub_FFF08AFC, sub_FFF08DD6, sub_FFF0911D, sub_FFF0A1FA */
uint sub_FFF1AAED(int param_1,byte *param_2,int param_3)
{
 byte bVar1;
 bool bVar3;
 uint uVar2;
 do {
  bVar1 = *param_2;
  param_2 = param_2 + 1;
  bVar3 = sub_FFF1AAE9(param_1,(uint)bVar1);
  uVar2 = (uint)bVar3;
  if (bVar3 == 0) {
   return uVar2;
  }
  param_3 = param_3 + -1;
 } while (param_3 != 0);
 return uVar2;
}

/* @@ 0xFFF1AB07 sub_FFF1AB07 | 12B | ghidra | callers(32): sub_FFF0E6FF, sub_FFF17A50, sub_FFF26956, sub_FFF27052, sub_FFF27237 */
char * sub_FFF1AB07(char *param_1,char *param_2)
{
 char cVar1;
 while( true ) {
  cVar1 = *param_2;
  param_2 = param_2 + 1;
  if (cVar1 == '\0') break;
  *param_1 = cVar1;
  param_1 = param_1 + 1;
 }
 return param_1;
}

/* @@ 0xFFF1AB13 sub_FFF1AB13 | 135B | ghidra | callers(6): sub_FFF19352, sub_FFF193E0, sub_FFF351D8, sub_FFF357BA, sub_FFF35D6D */
uint sub_FFF1AB13(uint param_1,ushort *param_2,ushort *param_3,int param_4,int param_5,int param_6)
{
 uint uVar1;
 uint uVar2;
 int iVar3;
 uint uVar4;
 uint uVar5;
 uint uVar6;
 uVar5 = param_1 & 0xffff;
 iVar3 = param_4;
 do {
  if (uVar5 < *param_2) break;
  param_2 = param_2 + 1;
  param_3 = param_3 + 1;
  iVar3 = iVar3 + -1;
 } while (iVar3 != 0);
 if (iVar3 == 0) {
  param_2 = param_2 + -1;
  param_3 = param_3 + -1;
  if (param_6 == 0) goto LAB_fff1ab37;
 }
 else {
LAB_fff1ab37:
  if ((iVar3 != param_4) || (param_5 == 0)) {
   if (iVar3 == param_4) {
    param_2 = param_2 + 1;
    param_3 = param_3 + 1;
   }
   uVar2 = (uint)param_2[-1];
   uVar1 = *param_2 - uVar2 & 0xffff;
   uVar6 = (uint)param_3[-1];
   uVar4 = *param_3 - uVar6;
   for (; (int)uVar5 < (int)uVar2; uVar2 = uVar2 - uVar1) {
    uVar6 = uVar6 + -uVar4;
   }
   uVar5 = uVar5 - uVar2 & 0xffff;
   if ((int)uVar4 < 0) {
    uVar5 = (-uVar4 & 0xffff) * uVar5;
    if (uVar1 != 0) {
     uVar5 = uVar5 / uVar1;
    }
    uVar5 = -uVar5;
   }
   else {
    uVar5 = (uVar4 & 0xffff) * uVar5;
    if (uVar1 != 0) {
     uVar5 = uVar5 / uVar1;
    }
   }
   iVar3 = (uint)(-1 < (int)(uVar6 + uVar5)) * (uVar6 + uVar5);
   uVar5 = (uint)(0xffff < iVar3) * 0xffff + (uint)(0xffff >= iVar3) * iVar3;
   goto LAB_fff1ab95;
  }
 }
 uVar5 = (uint)*param_3;
LAB_fff1ab95:
 return uVar5 & 0xffff;
}

/* @@ 0xFFF1AB9A sub_FFF1AB9A | 65B | ghidra | callers(19): sub_FFF18384, sub_FFF18420, sub_FFF185E6, sub_FFF190F0, sub_FFF197B1 */
uint sub_FFF1AB9A(uint param_1,ushort *param_2,ushort *param_3,int param_4)
{
 uint uVar1;
 uint uVar2;
 uVar2 = param_4 - 1U;
 do {
  if ((param_1 & 0xffff) < (uint)*param_2) break;
  param_2 = param_2 + 1;
  param_3 = param_3 + 1;
  uVar2 = uVar2 - 1;
 } while (uVar2 != 0);
 uVar1 = (uint)*param_3;
 if (uVar2 != (param_4 - 1U & 0xff)) {
  uVar1 = (uVar1 - param_3[-1]) * ((param_1 & 0xffff) - (uint)param_2[-1]);
  uVar2 = (uint)*param_2 - (uint)param_2[-1];
  if (uVar2 != 0) {
   uVar1 = uVar1 / uVar2;
  }
  uVar1 = uVar1 + param_3[-1];
 }
 return uVar1 & 0xffff;
}

/* @@ 0xFFF1ABDB sub_FFF1ABDB | 19B | ghidra | callers(2): sub_FFF3A0B5, sub_FFF3EB0E */
void sub_FFF1ABDB(undefined1 *param_1,undefined1 *param_2,int param_3)
{
 undefined1 uVar1;
 for (; param_3 != 0; param_3 = param_3 + -1) {
  uVar1 = *param_1;
  *param_1 = *param_2;
  *param_2 = uVar1;
  param_1 = param_1 + 1;
  param_2 = param_2 + 1;
 }
 return;
}

/* @@ 0xFFF1ABEE sub_FFF1ABEE | 15B | ghidra | callers(7): sub_FFF0752D, sub_FFF076D6, sub_FFF07847, sub_FFF08046, sub_FFF08DD6 */
void sub_FFF1ABEE(undefined1 *param_1,undefined1 *param_2,int param_3)
{
 undefined1 uVar1;
 for (; param_3 != 0; param_3 = param_3 + -1) {
  uVar1 = *param_2;
  param_2 = param_2 + 1;
  *param_1 = uVar1;
  param_1 = param_1 + -1;
 }
 return;
}

/* @@ 0xFFF1ABFD sub_FFF1ABFD | 23B | ghidra | callers(1): sub_FFF22B0B */
undefined1 sub_FFF1ABFD(int param_1,undefined1 param_2,int param_3)
{
 undefined1 uVar1;
 undefined1 *puVar2;
 puVar2 = (undefined1 *)(param_1 + param_3);
 for (; puVar2 = puVar2 + -1, param_3 != 0; param_3 = param_3 + -1) {
  uVar1 = *puVar2;
  *puVar2 = param_2;
  param_2 = uVar1;
 }
 return param_2;
}

/* @@ 0xFFF1AC14 sub_FFF1AC14 | 74B | ghidra | callers(5): sub_FFF04A69, sub_FFF14477, sub_FFF1811E, sub_FFF24804, sub_FFF3DFF7 */
int sub_FFF1AC14(undefined4 *param_1,undefined4 *param_2,int param_3)
{
 char cVar1;
 char cVar2;
 char *pcVar3;
 char *pcVar4;
 char *pcVar5;
 int iVar6;
 pcVar4 = (char *)*param_2;
 pcVar3 = (char *)*param_1;
 for (; param_3 != 0; param_3 = param_3 + -1) {
  cVar1 = *pcVar3;
  pcVar3 = pcVar3 + 1;
  cVar2 = *pcVar4;
  pcVar4 = pcVar4 + 1;
  if (cVar1 != cVar2) break;
 }
 if (param_3 != 0) {
  *param_1 = pcVar3 + -1;
  *param_2 = pcVar4 + -1;
  if (1 < param_3) {
   iVar6 = param_3 + -1;
   pcVar5 = pcVar4 + -1 + iVar6;
   for (pcVar4 = pcVar3 + -1 + iVar6; (iVar6 != 0 && (*pcVar4 == *pcVar5)); pcVar4 = pcVar4 + -1)
   {
    pcVar5 = pcVar5 + -1;
    iVar6 = iVar6 + -1;
   }
   param_3 = iVar6 + 1;
  }
 }
 return param_3;
}

/* @@ 0xFFF1AC5E sub_FFF1AC5E | 47B | ghidra | callers(20): sub_FFF1EE9A, sub_FFF1F00D, sub_FFF1F09B, sub_FFF1F1B1, sub_FFF1F2E7 */
byte sub_FFF1AC5E(char param_1,byte param_2,byte param_3,int param_4)
{
 byte bVar1;
 if (param_4 == 0) {
  bVar1 = param_1 - 1;
  if ((bVar1 < param_2) || (param_3 < bVar1)) {
   bVar1 = param_3;
  }
 }
 else {
  bVar1 = param_1 + 1;
  if ((param_3 < bVar1) || (bVar1 < param_2)) {
   bVar1 = param_2;
  }
 }
 return bVar1;
}

/* @@ 0xFFF1AC8D sub_FFF1AC8D | 21B | ghidra | callers(2): sub_FFF3CF18, sub_FFF3CF8C */
char sub_FFF1AC8D(char param_1,char param_2,char *param_3)
{
 char cVar1;
 char cVar2;
 cVar2 = param_1 + param_2;
 for (; param_1 != '\0'; param_1 = param_1 + -1) {
  cVar1 = *param_3;
  param_3 = param_3 + 1;
  cVar2 = cVar2 + cVar1;
 }
 return cVar2;
}

/* @@ 0xFFF1ACA2 sub_FFF1ACA2 | 48B | ghidra | callers(0):  */
undefined4 sub_FFF1ACA2(byte param_1,byte *param_2,byte param_3,byte *param_4,byte *param_5)
{
 byte bVar1;
 byte bVar2;
 bVar2 = 0;
 do {
  bVar1 = *param_2;
  param_2 = param_2 + 1;
  if (param_1 <= bVar1) {
   *param_4 = bVar2;
   *param_5 = param_1;
   return 0;
  }
  bVar2 = bVar2 + 1;
  param_1 = param_1 - (bVar1 + 1);
 } while (bVar2 <= param_3);
 return 1;
}

/* @@ 0xFFF1ACD2 sub_FFF1ACD2 | 46B | ghidra | callers(40): sub_FFF05DDC, sub_FFF0667A, sub_FFF0C94B, sub_FFF0D0C7, sub_FFF0D1AF */
void sub_FFF1ACD2(char *param_1,byte *param_2,int param_3)
{
 uint uVar1;
 uint uVar2;
 char cVar3;
 for (uVar1 = 0; (int)uVar1 < param_3 * 2; uVar1 = uVar1 + 1) {
  if ((uVar1 & 1) == 0) {
   uVar2 = (int)(*param_2 & 0xf0) >> 4;
  }
  else {
   uVar2 = *param_2 & 0xf;
   param_2 = param_2 + 1;
  }
  cVar3 = (char)uVar2 + '7';
  if (uVar2 < 10) {
   cVar3 = (char)uVar2 + '0';
  }
  *param_1 = cVar3;
  param_1 = param_1 + 1;
 }
 return;
}

/* @@ 0xFFF1AD00 sub_FFF1AD00 | 58B | ghidra | callers(7): sub_FFF283D4, sub_FFF315A4, sub_FFF33F63, sub_FFF5F3E3, sub_FFF61E86 */
undefined4 sub_FFF1AD00(char *param_1,byte *param_2,int param_3)
{
 byte bVar1;
 char *pcVar2;
 while( true ) {
  if (param_3 == 0) {
   return 0;
  }
  bVar1 = *param_2;
  if (99 < bVar1) break;
  pcVar2 = param_1 + 1;
  *param_1 = bVar1 / 10 + 0x30;
  param_1 = param_1 + 2;
  *pcVar2 = bVar1 % 10 + 0x30;
  param_2 = param_2 + 1;
  param_3 = param_3 + -1;
 }
 return 1;
}

/* @@ 0xFFF1AD3A sub_FFF1AD3A | 47B | ghidra | callers(2): sub_FFF16C84, sub_FFF4D9CC */
byte sub_FFF1AD3A(char param_1,byte param_2,byte param_3,int param_4)
{
 byte bVar1;
 if (param_4 == 0) {
  bVar1 = param_1 - 1;
  if ((bVar1 < param_2) || (param_3 < bVar1)) {
   bVar1 = param_3;
  }
 }
 else {
  bVar1 = param_1 + 1;
  if ((param_3 < bVar1) || (bVar1 < param_2)) {
   bVar1 = param_2;
  }
 }
 return bVar1;
}

/* @@ 0xFFF1AD69 sub_FFF1AD69 | 55B | ghidra | callers(14): sub_FFF21C64, sub_FFF223EC, sub_FFF2428F, sub_FFF2CA39, sub_FFF2CACF */
char sub_FFF1AD69(byte param_1,byte param_2,byte param_3,int param_4)
{
 byte bVar1;
 char cVar2;
 if (param_4 == 0) {
  bVar1 = param_1 - 1;
  if ((param_1 < bVar1) || (bVar1 < param_2)) {
   bVar1 = param_2;
  }
  cVar2 = (param_3 < bVar1) * param_3 + (param_3 >= bVar1) * bVar1;
 }
 else {
  bVar1 = param_1 + 1;
  if ((bVar1 < param_1) || (param_3 < bVar1)) {
   bVar1 = param_3;
  }
  cVar2 = (bVar1 < param_2) * param_2 + (bVar1 >= param_2) * bVar1;
 }
 return cVar2;
}

/* @@ 0xFFF1ADA0 sub_FFF1ADA0 | 47B | ghidra | callers(12): sub_FFF1610E, sub_FFF1612A, sub_FFF161C6, sub_FFF22B9F, sub_FFF2C025 */
ushort sub_FFF1ADA0(short param_1,ushort param_2,ushort param_3,int param_4)
{
 ushort uVar1;
 if (param_4 == 0) {
  uVar1 = param_1 - 1;
  if ((uVar1 < param_2) || (param_3 < uVar1)) {
   uVar1 = param_3;
  }
 }
 else {
  uVar1 = param_1 + 1;
  if ((param_3 < uVar1) || (uVar1 < param_2)) {
   uVar1 = param_2;
  }
 }
 return uVar1;
}

/* @@ 0xFFF1ADCF sub_FFF1ADCF | 60B | ghidra | callers(0):  */
uint sub_FFF1ADCF(uint param_1,uint param_2,uint param_3,ushort param_4,int param_5)
{
 int iVar1;
 uint uVar2;
 uint uVar3;
 uint uVar4;
 uint uVar5;
 uVar5 = param_1 & 0xff;
 uVar2 = param_2 & 0xff;
 uVar3 = param_3 & 0xff;
 if (param_5 == 0) {
  uVar4 = (uint)(short)((short)uVar5 - (param_4 & 0xff));
  if (((int)uVar5 < (int)uVar4) || ((int)uVar4 < (int)uVar2)) {
   uVar4 = uVar2;
  }
  iVar1 = (int)(short)uVar4;
  uVar5 = ((int)uVar3 < iVar1) * uVar3 + (uint)((int)uVar3 >= iVar1) * iVar1;
 }
 else {
  uVar4 = (uint)(short)((short)uVar5 + (param_4 & 0xff));
  if ((uVar4 < uVar5) || (uVar3 < uVar4)) {
   uVar4 = uVar3;
  }
  uVar5 = (uint)(short)uVar4;
  uVar5 = (uVar5 < uVar2) * uVar2 + (uVar5 >= uVar2) * uVar5;
 }
 return uVar5 & 0xff;
}

/* @@ 0xFFF1AE0B sub_FFF1AE0B | 49B | ghidra | callers(1): sub_FFF2BEFF */
uint sub_FFF1AE0B(uint param_1,uint param_2,uint param_3,uint param_4,int param_5)
{
 uint uVar1;
 uint uVar2;
 int iVar3;
 uint uVar4;
 uVar4 = param_2 & 0xffff;
 uVar1 = param_3 & 0xffff;
 if (param_5 == 0) {
  iVar3 = (param_1 & 0xffff) - (param_4 & 0xffff);
  if (iVar3 < (int)uVar4) {
   iVar3 = iVar3 + uVar1 + uVar4 + 1;
  }
  uVar4 = ((int)uVar1 < iVar3) * uVar1 + (uint)((int)uVar1 >= iVar3) * iVar3;
 }
 else {
  uVar2 = (param_1 & 0xffff) + (param_4 & 0xffff);
  if (uVar1 < uVar2) {
   uVar2 = ((uVar2 + uVar4) - uVar1) - 1;
  }
  uVar4 = ((int)uVar2 < (int)uVar4) * uVar4 + ((int)uVar2 >= (int)uVar4) * uVar2;
 }
 return uVar4 & 0xffff;
}

/* @@ 0xFFF1AE3C sub_FFF1AE3C | 52B | ghidra | callers(1): sub_FFF2BEFF */
uint sub_FFF1AE3C(uint param_1,uint param_2,uint param_3,uint param_4,int param_5)
{
 uint uVar1;
 uint uVar2;
 uint uVar3;
 uint uVar4;
 uVar4 = param_1 & 0xffff;
 uVar1 = param_2 & 0xffff;
 uVar2 = param_3 & 0xffff;
 if (param_5 == 0) {
  uVar3 = uVar4 - (param_4 & 0xffff);
  if (((int)uVar4 < (int)uVar3) || ((int)uVar3 < (int)uVar1)) {
   uVar3 = uVar1;
  }
  uVar4 = ((int)uVar2 < (int)uVar3) * uVar2 + ((int)uVar2 >= (int)uVar3) * uVar3;
 }
 else {
  uVar3 = uVar4 + (param_4 & 0xffff);
  if ((uVar3 < uVar4) || (uVar2 < uVar3)) {
   uVar3 = uVar2;
  }
  uVar4 = (uVar3 < uVar1) * uVar1 + (uVar3 >= uVar1) * uVar3;
 }
 return uVar4 & 0xffff;
}

/* @@ 0xFFF1AE70 sub_FFF1AE70 | 27B | ghidra | callers(14): sub_FFF0C94B, sub_FFF2CE54, sub_FFF30996, sub_FFF5D853, sub_FFF5DD10 */
undefined4 sub_FFF1AE70(byte *param_1,int param_2)
{
 byte bVar1;
 while( true ) {
  if (param_2 < 1) {
   return 1;
  }
  bVar1 = *param_1;
  param_1 = param_1 + 1;
  if ((bVar1 < 0x30) || (0x39 < bVar1)) break;
  param_2 = param_2 + -1;
 }
 return 0;
}

/* @@ 0xFFF1AE8B sub_FFF1AE8B | 19B | ghidra | callers(1): sub_FFF1AE9E */
char sub_FFF1AE8B(char *param_1,int param_2)
{
 char cVar1;
 char cVar2;
 cVar2 = '\0';
 for (; 0 < param_2; param_2 = param_2 + -1) {
  cVar1 = *param_1;
  param_1 = param_1 + 1;
  cVar2 = cVar2 + cVar1;
 }
 return cVar2;
}

/* @@ 0xFFF1AE9E sub_FFF1AE9E | 8B | ghidra | callers(2): sub_FFF0C816, sub_FFF0D0C7 */
char sub_FFF1AE9E(char *param_1,int param_2)
{
 char cVar1;
 cVar1 = sub_FFF1AE8B(param_1,param_2);
 return -cVar1;
}

/* @@ 0xFFF1AEA6 sub_FFF1AEA6 | 20B | ghidra | callers(1): sub_FFF4AF54 */
byte sub_FFF1AEA6(byte *param_1,int param_2)
{
 byte bVar1;
 byte bVar2;
 bVar2 = 0;
 for (; 0 < param_2; param_2 = param_2 + -1) {
  bVar1 = *param_1;
  param_1 = param_1 + 1;
  bVar2 = bVar2 ^ bVar1;
 }
 return bVar2;
}

/* @@ 0xFFF1AEBA sub_FFF1AEBA | 87B | ghidra | callers(17): sub_FFF0C488, sub_FFF0C816, sub_FFF0C94B, sub_FFF2CE54, sub_FFF30996 */
undefined4 sub_FFF1AEBA(byte *param_1,byte *param_2,uint param_3)
{
 byte *pbVar1;
 uint uVar2;
 byte bVar3;
 uVar2 = 0;
 do {
  if ((uVar2 & 0xff) == param_3) {
   return 0;
  }
  bVar3 = *param_2;
  param_2 = param_2 + 1;
  if (bVar3 < 0x30) {
LAB_fff1aee9:
   if ((bVar3 < 0x61) || (0x66 < bVar3)) {
    return 0xffffffff;
   }
   bVar3 = bVar3 + 0xa9;
  }
  else if (bVar3 < 0x3a) {
   bVar3 = bVar3 - 0x30;
  }
  else {
   if ((bVar3 < 0x41) || (0x46 < bVar3)) goto LAB_fff1aee9;
   bVar3 = bVar3 - 0x37;
  }
  if ((uVar2 & 1) == 0) {
   *param_1 = bVar3 << 4;
   pbVar1 = param_1;
  }
  else {
   pbVar1 = param_1 + 1;
   *param_1 = *param_1 | bVar3;
  }
  uVar2 = (uVar2 & 0xff) + 1;
  param_1 = pbVar1;
 } while( true );
}

