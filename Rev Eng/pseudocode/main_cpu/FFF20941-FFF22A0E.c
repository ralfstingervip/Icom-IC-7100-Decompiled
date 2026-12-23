/* @@ 0xFFF20941 sub_FFF20941 | 56B | ghidra | callers(0):  */
undefined4 sub_FFF20941(void)
{
 byte bVar1;
 undefined4 uVar2;
 sub_FFF3E934();
 sub_FFF3EA12();
 uVar2 = 4;
 bVar1 = sub_FFF0E479(DAT_0000d5c5 & 0xf);
 if ((&DAT_fff9b5a0)[(uint)bVar1 * 2] == '\0') {
  uVar2 = 2;
 }
 else {
  sub_FFF2076D((uint)(byte)(&DAT_fff9b59f)[(uint)bVar1 * 2],'\x01');
 }
 return uVar2;
}

/* @@ 0xFFF20979 sub_FFF20979 | 127B | ghidra | callers(0):  */
undefined4 sub_FFF20979(void)
{
 bool bVar1;
 char cVar2;
 undefined4 uVar3;
 sub_FFF3E934();
 sub_FFF3EA12();
 uVar3 = 2;
 if ((DAT_0000d3be & 0x80) == 0) {
  bVar1 = sub_FFF0E4BE(DAT_0000d5c5 & 0xf);
  if (bVar1) {
   DAT_0000d5c6 = DAT_0000d5c6 ^ 0x80;
   sub_FFF205B6();
   sub_FFF3EED3();
   sub_FFF1EC50(sub_FFF209F8,0,0,2);
   uVar3 = 1;
  }
  if ((DAT_0000c3e8 != '\0') || (cVar2 = sub_FFF3DA9B(), cVar2 != '\0')) {
   sub_FFF3DBA9(0);
   sub_FFF3D0F0();
  }
 }
 else {
  sub_FFF1EC50(sub_FFF1ED0B,0,0,1);
 }
 return uVar3;
}

/* @@ 0xFFF209F8 sub_FFF209F8 | 18B | ghidra | callers(0):  */
undefined4 sub_FFF209F8(void)
{
 if (DAT_0000c0d9 == 3) {
  sub_FFF3BF6F();
 }
 return 0;
}

/* @@ 0xFFF20A0A sub_FFF20A0A | 126B | ghidra | callers(0):  */
undefined4 sub_FFF20A0A(void)
{
 bool bVar2;
 int iVar1;
 undefined4 uVar3;
 sub_FFF36D10();
 uVar3 = 2;
 if (((DAT_0000d5a8 & 0x80) == 0) && (DAT_0000e9df != '\0')) {
  if (((DAT_0000c101 & 0x80) == 0) && ((DAT_0000c103 & 0xc0) == 0)) {
   if (DAT_0000bf33 == '\0') {
    iVar1 = sub_FFF3EF52();
    if (iVar1 == 0) {
     uVar3 = 1;
     sub_FFF3EFFB(DAT_0000bf33 == '\0');
    }
   }
   else {
    bVar2 = sub_FFF5A82B();
    if (bVar2) {
     sub_FFF56CD2();
    }
    else {
     sub_FFF3EFFB('\0');
    }
    uVar3 = 4;
   }
  }
  else {
   sub_FFF3A18B();
   sub_FFF368A8();
  }
 }
 return uVar3;
}

/* @@ 0xFFF20A88 sub_FFF20A88 | 58B | ghidra | callers(0):  */
undefined4 sub_FFF20A88(void)
{
 code *pcVar1;
 code *pcVar2;
 undefined1 uVar3;
 if ((DAT_0000d3be & 0x80) == 0) {
  pcVar2 = sub_FFF20ACB;
  pcVar1 = sub_FFF20AC2;
  if ((DAT_0000d408 & 0x80) != 0) {
   pcVar1 = sub_FFF1ED0B;
  }
  uVar3 = 200;
 }
 else {
  pcVar2 = sub_FFF20AC2;
  pcVar1 = sub_FFF20AC2;
  uVar3 = 0x25;
 }
 sub_FFF1EC50(pcVar1,pcVar2,uVar3,0);
 return 1;
}

/* @@ 0xFFF20AC2 sub_FFF20AC2 | 9B | ghidra | callers(0):  */
undefined4 sub_FFF20AC2(void)
{
 sub_FFF3C0ED(6);
 return 0;
}

/* @@ 0xFFF20ACB sub_FFF20ACB | 26B | ghidra | callers(0):  */
undefined4 sub_FFF20ACB(void)
{
 uint uVar1;
 uVar1 = 0;
 if (DAT_0000d407 >> 6 != 2) {
  uVar1 = 2;
 }
 sub_FFF20E56(uVar1);
 return 4;
}

/* @@ 0xFFF20AE5 sub_FFF20AE5 | 42B | ghidra | callers(0):  */
undefined4 sub_FFF20AE5(void)
{
 undefined4 uVar1;
 uVar1 = 1;
 if ((DAT_0000d3be & 0x80) == 0) {
  sub_FFF1EC50(sub_FFF20B49,sub_FFF20B63,0x7d,0);
 }
 else {
  uVar1 = 2;
 }
 return uVar1;
}

/* @@ 0xFFF20B0F sub_FFF20B0F | 58B | ghidra | callers(0):  */
undefined4 sub_FFF20B0F(void)
{
 undefined4 uVar1;
 uVar1 = 1;
 if ((DAT_0000d3be & 0x80) == 0) {
  sub_FFF1EC50(sub_FFF20B49,sub_FFF20B63,200,0);
 }
 else {
  sub_FFF1EC50(sub_FFF1ED0B,0,0,1);
  uVar1 = 2;
 }
 return uVar1;
}

/* @@ 0xFFF20B49 sub_FFF20B49 | 26B | ghidra | callers(0):  */
undefined4 sub_FFF20B49(void)
{
 sub_FFF20E56((uint)(DAT_0000d407 >> 6 != 1));
 return 0;
}

/* @@ 0xFFF20B63 sub_FFF20B63 | 14B | ghidra | callers(0):  */
undefined4 sub_FFF20B63(void)
{
 sub_FFF20E56(1);
 sub_FFF3C0ED(5);
 return 4;
}

/* @@ 0xFFF20B71 sub_FFF20B71 | 58B | ghidra | callers(0):  */
undefined4 sub_FFF20B71(void)
{
 undefined4 uVar1;
 uVar1 = 1;
 if ((DAT_0000d3be & 0x80) == 0) {
  sub_FFF1EC50(sub_FFF20BAB,sub_FFF20BC2,200,0);
 }
 else {
  sub_FFF1EC50(sub_FFF1ED0B,0,0,1);
  uVar1 = 2;
 }
 return uVar1;
}

/* @@ 0xFFF20BAB sub_FFF20BAB | 23B | ghidra | callers(0):  */
undefined4 sub_FFF20BAB(void)
{
 sub_FFF20E56(0);
 if (DAT_0000c0d9 == 5) {
  sub_FFF3BF6F();
 }
 return 0;
}

/* @@ 0xFFF20BC2 sub_FFF20BC2 | 66B | ghidra | callers(0):  */
undefined4 sub_FFF20BC2(void)
{
 bool bVar1;
 bVar1 = (DAT_0000c0cf & 0x40) != 0;
 if ((!bVar1) && ((DAT_0000d407 & 0xc0) != 0)) {
  sub_FFF20E56(0);
  bVar1 = (DAT_0000c0cf & 0x40) != 0;
 }
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 if (bVar1) {
  DAT_0000c0cf = DAT_0000c0cf & 0xbf;
 }
 else {
  DAT_0000c0cf = DAT_0000c0cf | 0x40;
 }
 return 4;
}

/* @@ 0xFFF20C04 sub_FFF20C04 | 38B | ghidra | callers(0):  */
undefined4 sub_FFF20C04(void)
{
 undefined1 uVar1;
 uVar1 = 200;
 if (DAT_0000ab08 != '0') {
  uVar1 = 0x7d;
 }
 sub_FFF1EC50(sub_FFF20C2A,sub_FFF20C84,uVar1,0);
 return 1;
}

/* @@ 0xFFF20C2A sub_FFF20C2A | 90B | ghidra | callers(0):  */
undefined4 sub_FFF20C2A(void)
{
 byte bVar1;
 sub_FFF3E934();
 sub_FFF3EA12();
 if ((DAT_0000d5c5 & 0xf) != 9) {
  bVar1 = sub_FFF1AC5E(DAT_0000d5c5 >> 4,0,2,1);
  DAT_0000d5c5 = DAT_0000d5c5 & 0xf | bVar1 << 4;
  sub_FFF205B6();
  sub_FFF3EED3();
  sub_FFF24F9B('\x02');
  if (DAT_0000c0d9 == 4) {
   sub_FFF11A3B();
  }
 }
 return 0;
}

/* @@ 0xFFF20C84 sub_FFF20C84 | 25B | ghidra | callers(0):  */
undefined4 sub_FFF20C84(void)
{
 if (DAT_0000c0d9 == 4) {
  sub_FFF3BF6F();
 }
 else {
  sub_FFF3C0ED(4);
 }
 return 4;
}

/* @@ 0xFFF20C9D sub_FFF20C9D | 62B | ghidra | callers(3): sub_FFF20CDB, sub_FFF20DEC, sub_FFF28FBC */
void sub_FFF20C9D(char param_1)
{
 bool bVar1;
 bVar1 = (DAT_0000d5a8 & 8) != 0;
 if (bVar1 != (bool)param_1) {
  if (bVar1) {
   DAT_0000d5a8 = DAT_0000d5a8 & 0xf7;
  }
  else {
   DAT_0000d5a8 = DAT_0000d5a8 | 8;
  }
  if (param_1 == '\0') {
   if (DAT_0000aefa == '\x04') {
    sub_FFF24F2D();
   }
  }
  else {
   sub_FFF24EDF(4,0);
  }
  DAT_0000d5ab = DAT_0000d5ab | 0x50;
 }
 return;
}

/* @@ 0xFFF20CDB sub_FFF20CDB | 143B | ghidra | callers(1): sub_FFF28C7C */
void sub_FFF20CDB(void)
{
 char cVar1;
 if ((DAT_0000d5a8 & 8) != 0) {
  if (((((DAT_0000aafc & 8) == 0) || (cVar1 = sub_FFF1D739(), cVar1 != '\x06')) &&
    ((((DAT_0000c2d8 != '\x0f' || ((DAT_0000aa3f._1_1_ & 0x40) == 0)) &&
     ((DAT_0000c2d9 != '\x0f' || ((DAT_0000aa3f._1_1_ & 0x80) == 0)))) ||
    (cVar1 = sub_FFF1D6DD(), cVar1 != '\x04')))) ||
   (((((DAT_0000d5a8 & 0x80) == 0 || ((DAT_0000da7e & 2) != 0)) || ((DAT_0000da92 & 0x80) != 0))
    || ((DAT_00008912 & 0x80) != 0)))) {
   sub_FFF20C9D('\0');
   return;
  }
  if (DAT_0000aefa == '\0') {
   sub_FFF24EDF(4,0);
   return;
  }
 }
 return;
}

/* @@ 0xFFF20D6A sub_FFF20D6A | 130B | ghidra | callers(0):  */
undefined4 sub_FFF20D6A(char param_1)
{
 char cVar1;
 undefined1 uVar2;
 undefined4 uVar3;
 cVar1 = sub_FFF1D6DD();
 uVar3 = 2;
 if (cVar1 == '\x04') {
  if (((DAT_0000af1c & 4) == 0) || ((DAT_0000d5a8 & 0x80) == 0)) {
   uVar2 = 200;
   if (param_1 == '\0') {
    uVar2 = 0x7d;
   }
   sub_FFF1EC50(sub_FFF20DFF,sub_FFF20E3D,uVar2,0);
   uVar3 = 1;
  }
  else {
   if (((DAT_0000da7e & 2) == 0) && (sub_FFF20C9D('\x01'), param_1 != '\0')) {
    sub_FFF1EC50(sub_FFF1ED0B,0,0,1);
   }
   uVar3 = 0;
  }
 }
 else if ((cVar1 == '\x06') && (param_1 != '\0')) {
  sub_FFF1EC50(sub_FFF1ED0B,0,0,1);
 }
 return uVar3;
}

/* @@ 0xFFF20DEC sub_FFF20DEC | 149B | ghidra | callers(0):  */
void sub_FFF20DEC(void)
{
 sub_FFF20D6A(DAT_0000ab08 == '0');
 return;
}

/* @@ 0xFFF20DFF sub_FFF20DFF | 62B | ghidra | callers(0):  */
undefined4 sub_FFF20DFF(void)
{
 byte bVar1;
 sub_FFF3E934();
 sub_FFF3EA12();
 bVar1 = sub_FFF1AC5E((char)((DAT_0000d5c6 & 0x7f) >> 5),0,3,1);
 DAT_0000d5c6 = DAT_0000d5c6 & 0x9f | (bVar1 & 3) << 5;
 sub_FFF3EEF8();
 return 0;
}

/* @@ 0xFFF20E3D sub_FFF20E3D | 25B | ghidra | callers(0):  */
undefined4 sub_FFF20E3D(void)
{
 if (DAT_0000c0d9 == 0xb) {
  sub_FFF3BF6F();
 }
 else {
  sub_FFF3C0ED(0xb);
 }
 return 4;
}

/* @@ 0xFFF20E56 sub_FFF20E56 | 68B | ghidra | callers(6): sub_FFF0832A, sub_FFF20ACB, sub_FFF20B49, sub_FFF20B63, sub_FFF20BAB */
void sub_FFF20E56(uint param_1)
{
 byte bVar1;
 byte bVar2;
 if ((DAT_0000d407 & 0x20) == 0) {
  bVar1 = DAT_0000d407 & 0x27;
  bVar2 = (byte)((param_1 & 3) << 3);
 }
 else {
  bVar1 = DAT_0000d407 & 0x39;
  bVar2 = (byte)((param_1 & 3) << 1);
 }
 DAT_0000d407 = bVar1 | (byte)((param_1 & 3) << 6) | bVar2;
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 return;
}

/* @@ 0xFFF20E9A sub_FFF20E9A | 46B | ghidra | callers(0):  */
undefined4 sub_FFF20E9A(void)
{
 byte bVar1;
 bVar1 = sub_FFF1D6DD();
 (&DAT_0000c177)[bVar1] = DAT_0000aafb;
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 sub_FFF1EC50(sub_FFF20EC8,0,0,2);
 return 1;
}

/* @@ 0xFFF20EC8 sub_FFF20EC8 | 18B | ghidra | callers(0):  */
undefined4 sub_FFF20EC8(void)
{
 if (DAT_0000c0d9 == 5) {
  sub_FFF3BF6F();
 }
 return 0;
}

/* @@ 0xFFF20EDA sub_FFF20EDA | 49B | ghidra | callers(0):  */
undefined4 sub_FFF20EDA(void)
{
 undefined4 uVar1;
 uVar1 = 2;
 if (DAT_0000d920 == '\x01') {
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
  DAT_0000d920 = '\0';
  uVar1 = 1;
 }
 sub_FFF1EC50(sub_FFF1ED0B,0,0,1);
 return uVar1;
}

/* @@ 0xFFF20F0B sub_FFF20F0B | 48B | ghidra | callers(0):  */
undefined4 sub_FFF20F0B(void)
{
 undefined4 uVar1;
 uVar1 = 2;
 if (DAT_0000d920 == '\0') {
  uVar1 = 1;
  DAT_0000d920 = '\x01';
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
 }
 sub_FFF1EC50(sub_FFF1ED0B,0,0,1);
 return uVar1;
}

/* @@ 0xFFF20F3B sub_FFF20F3B | 60B | ghidra | callers(2): sub_FFF20FC7, sub_FFF21001 */
void sub_FFF20F3B(void)
{
 if (DAT_0000c2cc == '\0') {
  if ((DAT_0000c0cf & 0x10) == 0) {
   DAT_0000aefc = 5;
  }
  else {
   DAT_0000aefc = 4;
  }
 }
 else if ((DAT_0000c0cf & 8) == 0) {
  DAT_0000aefc = 2;
 }
 else {
  DAT_0000aefc = 1;
 }
 sub_FFF24EDF(5,100);
 return;
}

/* @@ 0xFFF20F77 sub_FFF20F77 | 40B | ghidra | callers(2): sub_FFF20FC7, sub_FFF21001 */
void sub_FFF20F77(byte param_1)
{
 if ((param_1 & 1) == 0) {
  DAT_0000c0cf = DAT_0000c0cf & 0xef;
 }
 else {
  DAT_0000c0cf = DAT_0000c0cf | 0x10;
 }
 if ((param_1 != 0) && (DAT_0000c2cc = 0, (DAT_0000c0cf & 8) != 0)) {
  DAT_0000c0cf = DAT_0000c0cf & 0xf7;
 }
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 return;
}

/* @@ 0xFFF20F9F sub_FFF20F9F | 40B | ghidra | callers(2): sub_FFF20FC7, sub_FFF21001 */
void sub_FFF20F9F(byte param_1)
{
 if ((param_1 & 1) == 0) {
  DAT_0000c0cf = DAT_0000c0cf & 0xf7;
 }
 else {
  DAT_0000c0cf = DAT_0000c0cf | 8;
 }
 if ((param_1 != 0) && (DAT_0000c2cc = 1, (DAT_0000c0cf & 0x10) != 0)) {
  DAT_0000c0cf = DAT_0000c0cf & 0xef;
 }
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 return;
}

/* @@ 0xFFF20FC7 sub_FFF20FC7 | 58B | ghidra | callers(0):  */
undefined4 sub_FFF20FC7(void)
{
 if (DAT_0000c2cc == '\0') {
  sub_FFF20F77((DAT_0000c0cf & 0x10) == 0);
 }
 else {
  sub_FFF20F9F((DAT_0000c0cf & 8) == 0);
 }
 sub_FFF20F3B();
 return 0;
}

/* @@ 0xFFF21001 sub_FFF21001 | 58B | ghidra | callers(0):  */
undefined4 sub_FFF21001(void)
{
 if (DAT_0000c2cc == '\0') {
  sub_FFF20F77((DAT_0000c0cf & 0x10) == 0);
 }
 else {
  sub_FFF20F9F((DAT_0000c0cf & 8) == 0);
 }
 sub_FFF20F3B();
 return 4;
}

/* @@ 0xFFF2103B sub_FFF2103B | 43B | ghidra | callers(9): sub_FFF0F487, sub_FFF0FA48, sub_FFF103F4, sub_FFF10487, sub_FFF107BA */
bool sub_FFF2103B(void)
{
 char cVar1;
 bool bVar2;
 bVar2 = (DAT_0000c0cf & 8) != 0;
 if (((0x24 < DAT_0000c0d9) || (cVar1 = sub_FFF36ECD(), cVar1 != '\0')) ||
  (cVar1 = sub_FFF10EC0(), cVar1 != '\0')) {
  bVar2 = false;
 }
 return bVar2;
}

/* @@ 0xFFF21066 sub_FFF21066 | 49B | ghidra | callers(0):  */
undefined4 sub_FFF21066(void)
{
 code *pcVar1;
 code *pcVar2;
 if (DAT_0000c2cb == '\0') {
  pcVar2 = sub_FFF21001;
  pcVar1 = sub_FFF21097;
 }
 else {
  pcVar2 = sub_FFF210C1;
  pcVar1 = sub_FFF20FC7;
 }
 sub_FFF1EC50(pcVar1,pcVar2,0x7d,0);
 return 1;
}

/* @@ 0xFFF21097 sub_FFF21097 | 42B | ghidra | callers(0):  */
undefined4 sub_FFF21097(void)
{
 int iVar1;
 iVar1 = sub_FFF3DA5F();
 if (iVar1 == 0) {
  iVar1 = sub_FFF36DF5();
  if (iVar1 != 0) {
   sub_FFF36D10();
  }
  sub_FFF3D9DE();
  sub_FFF210FB('\x01','\x01');
 }
 else {
  sub_FFF3E934();
  sub_FFF3D9C6();
 }
 return 0;
}

/* @@ 0xFFF210C1 sub_FFF210C1 | 58B | ghidra | callers(0):  */
undefined4 sub_FFF210C1(void)
{
 int iVar1;
 bool bVar2;
 undefined4 uVar3;
 iVar1 = sub_FFF3DA5F();
 uVar3 = 0;
 if (iVar1 == 0) {
  iVar1 = sub_FFF36DF5();
  if (iVar1 != 0) {
   sub_FFF36D10();
  }
  sub_FFF3D9DE();
  sub_FFF210FB('\x01','\x01');
  bVar2 = sub_FFF3DA51();
  if (!bVar2) {
   uVar3 = 2;
  }
 }
 else {
  sub_FFF3E934();
  sub_FFF3D9C6();
 }
 return uVar3;
}

/* @@ 0xFFF210FB sub_FFF210FB | 117B | ghidra | callers(3): sub_FFF08385, sub_FFF21097, sub_FFF210C1 */
void sub_FFF210FB(char param_1,char param_2)
{
 int iVar1;
 iVar1 = sub_FFF36DD6();
 if ((((iVar1 == 0) && ((DAT_0000c101 & 0x80) != 0)) &&
   ((DAT_0000d91d == '\0' || (iVar1 = sub_FFF3AA82(), iVar1 != 0)))) ||
  ((iVar1 = sub_FFF05B32(), iVar1 != 0 || (DAT_0000bf34 != '\0')))) {
  return;
 }
 sub_FFF3DBA9(1);
 if ((param_2 != '\0') && (DAT_0000bf33 != '\0')) {
  sub_FFF3DAA5();
  return;
 }
 if (param_1 == '\0') {
  sub_FFF3D1FB();
  return;
 }
 sub_FFF3D39D();
 return;
}

/* @@ 0xFFF21170 sub_FFF21170 | 49B | ghidra | callers(0):  */
undefined4 sub_FFF21170(void)
{
 code *pcVar1;
 code *pcVar2;
 if (DAT_0000c2cb == '\0') {
  pcVar2 = sub_FFF211C6;
  pcVar1 = sub_FFF21097;
 }
 else {
  pcVar2 = sub_FFF210C1;
  pcVar1 = sub_FFF211A1;
 }
 sub_FFF1EC50(pcVar1,pcVar2,0x7d,0);
 return 1;
}

/* @@ 0xFFF211A1 sub_FFF211A1 | 37B | ghidra | callers(0):  */
undefined4 sub_FFF211A1(void)
{
 DAT_0000c0cf = DAT_0000c0cf ^ 4;
 if ((DAT_0000c0cf & 4) == 0) {
  DAT_0000aefc = 7;
 }
 else {
  DAT_0000aefc = 6;
 }
 sub_FFF24EDF(5,100);
 return 0;
}

/* @@ 0xFFF211C6 sub_FFF211C6 | 37B | ghidra | callers(0):  */
undefined4 sub_FFF211C6(void)
{
 DAT_0000c0cf = DAT_0000c0cf ^ 4;
 if ((DAT_0000c0cf & 4) == 0) {
  DAT_0000aefc = 7;
 }
 else {
  DAT_0000aefc = 6;
 }
 sub_FFF24EDF(5,100);
 return 4;
}

/* @@ 0xFFF211EB sub_FFF211EB | 21B | ghidra | callers(0):  */
undefined4 sub_FFF211EB(void)
{
 DAT_0000aefc = 8;
 sub_FFF24EDF(5,100);
 return 2;
}

/* @@ 0xFFF21200 sub_FFF21200 | 49B | ghidra | callers(0):  */
undefined4 sub_FFF21200(void)
{
 DAT_0000aefc = 3;
 sub_FFF24EDF(5,100);
 if (DAT_0000ab08 == '0') {
  sub_FFF1EC50(sub_FFF1ED0B,0,0,1);
 }
 return 2;
}

/* @@ 0xFFF21231 sub_FFF21231 | 49B | ghidra | callers(0):  */
undefined4 sub_FFF21231(void)
{
 code *pcVar1;
 code *pcVar2;
 if (DAT_0000c2cb == '\0') {
  pcVar2 = sub_FFF1ED0E;
  pcVar1 = sub_FFF21097;
 }
 else {
  pcVar2 = sub_FFF210C1;
  pcVar1 = sub_FFF1ED0B;
 }
 sub_FFF1EC50(pcVar1,pcVar2,0x7d,0);
 return 1;
}

/* @@ 0xFFF21262 sub_FFF21262 | 66B | ghidra | callers(2): sub_FFF213F4, sub_FFF238D4 */
void sub_FFF21262(void)
{
 char cVar1;
 cVar1 = sub_FFF0E487(DAT_0000d5f2 & 0xf,(DAT_0000d5f3 & 0x80) != 0);
 *(undefined2 *)(&DAT_0000c159 + (uint)(DAT_0000d5f2 >> 4) * 2 + cVar1 * 6) = 0;
 sub_FFF1A79B();
 DAT_0000d5ab = DAT_0000d5ab | 0x50;
 return;
}

/* @@ 0xFFF212A4 sub_FFF212A4 | 56B | ghidra | callers(5): sub_FFF107BA, sub_FFF18B18, sub_FFF21368, sub_FFF213F4, sub_FFF216C7 */
undefined1 sub_FFF212A4(void)
{
 char cVar1;
 if ((DAT_0000c0d9 == 0x29) || (cVar1 = sub_FFF435AA(), cVar1 != '\0')) {
  return 0;
 }
 if (DAT_0000bf33 == '\0') {
  return DAT_0000c2b1;
 }
 return DAT_0000c2b2;
}

/* @@ 0xFFF212DC sub_FFF212DC | 25B | ghidra | callers(2): sub_FFF21368, sub_FFF216C7 */
void sub_FFF212DC(undefined1 param_1)
{
 if (DAT_0000bf33 == '\0') {
  DAT_0000c2b1 = param_1;
  return;
 }
 DAT_0000c2b2 = param_1;
 return;
}

/* @@ 0xFFF212F5 sub_FFF212F5 | 62B | ghidra | callers(2): sub_FFF0A5A9, sub_FFF216C7 */
void sub_FFF212F5(void)
{
 if (DAT_0000bf33 == '\0') {
  if (DAT_0000c2b1 != '\x02') {
   return;
  }
  DAT_0000c2b1 = DAT_0000ab0a;
  if (DAT_0000ab0a == -1) {
   DAT_0000c2b1 = '\0';
  }
 }
 else {
  if (DAT_0000c2b2 != '\x02') {
   return;
  }
  DAT_0000c2b2 = '\0';
 }
 DAT_0000d5ab = DAT_0000d5ab | 0x20;
 return;
}

/* @@ 0xFFF21333 sub_FFF21333 | 53B | ghidra | callers(0):  */
undefined4 sub_FFF21333(void)
{
 char cVar1;
 undefined4 uVar2;
 uVar2 = 1;
 if ((DAT_0000bf33 == '\0') || (cVar1 = sub_FFF2165E(), cVar1 != '\0')) {
  sub_FFF1EC50(sub_FFF21368,sub_FFF213F4,0x7d,0);
 }
 else {
  uVar2 = 2;
 }
 return uVar2;
}

/* @@ 0xFFF21368 sub_FFF21368 | 140B | ghidra | callers(0):  */
undefined4 sub_FFF21368(void)
{
 byte bVar1;
 char cVar2;
 bool bVar3;
 bVar1 = sub_FFF212A4();
 if (DAT_0000bf33 != '\0') {
  cVar2 = sub_FFF2165E();
  if ((cVar2 != '\0') && (bVar3 = bVar1 == 0, bVar1 = 0, bVar3)) {
   bVar1 = 2;
  }
  goto LAB_fff213b2;
 }
 cVar2 = sub_FFF2165E();
 bVar1 = bVar1 + 1;
 if (cVar2 == '\0') {
  if (1 < bVar1) goto LAB_fff21392;
 }
 else if (2 < bVar1) {
LAB_fff21392:
  bVar1 = 0;
 }
 DAT_0000ab0a = 0xff;
LAB_fff213b2:
 sub_FFF212DC(bVar1);
 if (bVar1 == 1) {
  sub_FFF24F9B('\x01');
 }
 else if (bVar1 == 2) {
  sub_FFF24EDF(2,0x46);
 }
 else if ((DAT_0000aefa == '\x01') || (DAT_0000aefa == '\x02')) {
  sub_FFF24F2D();
 }
 DAT_0000d5ab = DAT_0000d5ab | 0x30;
 return 0;
}

/* @@ 0xFFF213F4 sub_FFF213F4 | 98B | ghidra | callers(0):  */
undefined4 sub_FFF213F4(void)
{
 char cVar1;
 undefined4 uVar2;
 cVar1 = sub_FFF212A4();
 if (cVar1 == '\x01') {
  uVar2 = 2;
  if ((DAT_0000bf33 == '\0') && ((DAT_0000d5f1 & 0x80) == 0)) {
   if ((DAT_00003462 != '\0') && ((DAT_0000346c != '\0' || (DAT_0000346d != '\0')))) {
    sub_FFF21262();
    uVar2 = 3;
   }
   sub_FFF24F9B('\0');
  }
 }
 else if (cVar1 == '\x02') {
  uVar2 = sub_FFF21795();
  sub_FFF24EDF(2,0x46);
 }
 else {
  uVar2 = 2;
 }
 return uVar2;
}

/* @@ 0xFFF21456 sub_FFF21456 | 54B | ghidra | callers(2): sub_FFF21546, sub_FFF25BF3 */
byte sub_FFF21456(void)
{
 byte bVar1;
 byte bVar2;
 if ((DAT_0000d5f1 & 0x80) == 0) {
  bVar2 = DAT_0000c0d8;
  if (2 < DAT_0000c0d8) {
   bVar2 = 0;
  }
  bVar1 = sub_FFF0E479(DAT_0000d5f2 & 0xf);
  bVar2 = bVar2 & (&LAB_fff9b5be)[bVar1];
 }
 else {
  bVar2 = 0;
 }
 return bVar2;
}

/* @@ 0xFFF2148C sub_FFF2148C | 19B | ghidra | callers(2): sub_FFF087C3, sub_FFF21546 */
void sub_FFF2148C(undefined1 param_1)
{
 DAT_0000c0d8 = param_1;
 DAT_0000d5ab = DAT_0000d5ab | 0x50;
 return;
}

/* @@ 0xFFF2149F sub_FFF2149F | 18B | ghidra | callers(5): sub_FFF09B14, sub_FFF0A900, sub_FFF0FFDE, sub_FFF215E0, sub_FFF27863 */
bool sub_FFF2149F(uint param_1)
{
 return *(char *)((int)&PTR_DAT_fff9b5c5 + (param_1 & 0xff)) != -1;
}

/* @@ 0xFFF214B1 sub_FFF214B1 | 30B | ghidra | callers(2): sub_FFF0B635, sub_FFF215E0 */
undefined1 sub_FFF214B1(uint param_1)
{
 uint uVar1;
 undefined1 uVar2;
 uVar1 = (uint)*(byte *)((int)&PTR_DAT_fff9b5c5 + (param_1 & 0xff));
 uVar2 = 0;
 if (uVar1 < 0xff) {
  uVar2 = (&DAT_0000c19a)[uVar1];
 }
 return uVar2;
}

/* @@ 0xFFF214CF sub_FFF214CF | 36B | ghidra | callers(2): sub_FFF09B14, sub_FFF215E0 */
void sub_FFF214CF(undefined1 param_1,uint param_2)
{
 uint uVar1;
 uVar1 = (uint)*(byte *)((int)&PTR_DAT_fff9b5c5 + (param_2 & 0xff));
 if (uVar1 < 0xff) {
  (&DAT_0000c19a)[uVar1] = param_1;
  DAT_0000d5ab = DAT_0000d5ab | 0x50;
 }
 return;
}

/* @@ 0xFFF214F3 sub_FFF214F3 | 20B | ghidra | callers(4): sub_FFF0AF44, sub_FFF10000, sub_FFF1281D, sub_FFF27863 */
char sub_FFF214F3(char param_1)
{
 char cVar1;
 cVar1 = DAT_0000c19e;
 if ((param_1 != '\0') && (DAT_0000c19e == '\0')) {
  cVar1 = '\x01';
 }
 return cVar1;
}

/* @@ 0xFFF21507 sub_FFF21507 | 63B | ghidra | callers(0):  */
undefined4 sub_FFF21507(void)
{
 byte bVar1;
 undefined4 uVar2;
 uVar2 = 2;
 if (((DAT_0000d5f1 & 0x80) == 0) &&
  (bVar1 = sub_FFF0E479(DAT_0000d5f2 & 0xf), (&LAB_fff9b5be)[bVar1] != '\0')) {
  sub_FFF1EC50(sub_FFF21546,sub_FFF215BA,0x7d,0);
  uVar2 = 1;
 }
 return uVar2;
}

/* @@ 0xFFF21546 sub_FFF21546 | 116B | ghidra | callers(0):  */
undefined4 sub_FFF21546(void)
{
 byte bVar3;
 uint uVar1;
 byte bVar4;
 uint uVar2;
 if ((DAT_0000d5f1 & 0x80) == 0) {
  bVar3 = sub_FFF0E479(DAT_0000d5f2 & 0xf);
  uVar1 = (uint)bVar3;
  bVar3 = (&LAB_fff9b5be)[uVar1];
  if (bVar3 != 0) {
   bVar4 = sub_FFF21456();
   uVar2 = (uint)bVar4;
LAB_fff2157b:
   do {
    uVar2 = uVar2 + 1 & 0xff;
    if (uVar2 < 3) {
     if ((uVar2 != 0) && ((uVar2 & bVar3) == 0)) goto LAB_fff2157b;
    }
    else {
     uVar2 = 0;
    }
    if ((uVar1 != 0) && (uVar1 != 3)) break;
    bVar4 = DAT_0000c2d0;
    if (uVar1 != 0) {
     bVar4 = DAT_0000c2d1;
    }
   } while ((&DAT_fff9b604)[(uint)bVar4 * 3 + uVar2] == '\0');
   sub_FFF2148C((char)uVar2);
  }
 }
 return 0;
}

/* @@ 0xFFF215BA sub_FFF215BA | 38B | ghidra | callers(0):  */
undefined4 sub_FFF215BA(void)
{
 byte bVar2;
 undefined4 uVar1;
 bVar2 = sub_FFF0E479(DAT_0000d5f2 & 0xf);
 uVar1 = 2;
 if (((&LAB_fff9b5be)[bVar2] & 2) != 0) {
  sub_FFF3C0ED(0x1f);
  uVar1 = 4;
 }
 return uVar1;
}

/* @@ 0xFFF215E0 sub_FFF215E0 | 81B | ghidra | callers(0):  */
undefined4 sub_FFF215E0(void)
{
 byte bVar2;
 uint uVar1;
 bool bVar3;
 char cVar4;
 undefined4 uVar5;
 uVar5 = 2;
 bVar2 = sub_FFF0E479(DAT_0000d5f2 & 0xf);
 uVar1 = (uint)bVar2;
 if (((DAT_0000d3be & 0x80) == 0) && (bVar3 = sub_FFF2149F(uVar1), bVar3)) {
  cVar4 = sub_FFF214B1(uVar1);
  bVar2 = sub_FFF1AC5E(cVar4,0,2,1);
  sub_FFF214CF(bVar2,uVar1);
  uVar5 = 1;
 }
 sub_FFF1EC50(sub_FFF1ED0B,0,0,1);
 return uVar5;
}

/* @@ 0xFFF21631 sub_FFF21631 | 45B | ghidra | callers(2): sub_FFF0A5A9, sub_FFF216C7 */
void sub_FFF21631(undefined1 param_1)
{
 if (DAT_0000bf33 == '\0') {
  DAT_0000c112 = param_1;
 }
 else {
  DAT_0000d0f8 = param_1;
 }
 DAT_0000d5ab = DAT_0000d5ab | 0x90;
 return;
}

/* @@ 0xFFF2165E sub_FFF2165E | 46B | ghidra | callers(17): sub_FFF05814, sub_FFF05910, sub_FFF0A529, sub_FFF0A5A9, sub_FFF0B9A2 */
undefined1 sub_FFF2165E(void)
{
 char cVar1;
 cVar1 = sub_FFF435AA();
 if (cVar1 != '\0') {
  return 0;
 }
 if (DAT_0000bf33 == '\0') {
  return DAT_0000c112;
 }
 return DAT_0000d0f8;
}

/* @@ 0xFFF2168C sub_FFF2168C | 59B | ghidra | callers(0):  */
int sub_FFF2168C(void)
{
 char cVar2;
 int iVar1;
 int iVar3;
 cVar2 = sub_FFF2165E();
 iVar3 = 1;
 if ((cVar2 == '\0') || (DAT_0000bf33 != '\0')) {
  iVar1 = sub_FFF216C7();
  if (iVar1 != 0) {
   iVar3 = iVar1;
  }
 }
 else {
  sub_FFF1EC50(sub_FFF216C7,sub_FFF21736,0x7d,0);
 }
 return iVar3;
}

/* @@ 0xFFF216C7 sub_FFF216C7 | 111B | ghidra | callers(1): sub_FFF2168C */
undefined4 sub_FFF216C7(void)
{
 byte bVar2;
 int iVar1;
 undefined4 uVar3;
 bVar2 = sub_FFF2165E();
 uVar3 = 0;
 if (bVar2 == 0) {
  iVar1 = sub_FFF3BD44(DAT_0000c0d9);
  if (iVar1 != 0) {
   sub_FFF3BF6F();
   uVar3 = 4;
  }
  sub_FFF24EDF(2,0x46);
  DAT_0000ab0a = sub_FFF212A4();
  sub_FFF212DC(2);
  DAT_0000d5ab = DAT_0000d5ab | 0x20;
 }
 else {
  if (DAT_0000aefa == '\x02') {
   sub_FFF24F2D();
  }
  sub_FFF212F5();
 }
 sub_FFF21631(bVar2 ^ 1);
 DAT_0000d5ab = DAT_0000d5ab | 0x90;
 return uVar3;
}

/* @@ 0xFFF21736 sub_FFF21736 | 46B | ghidra | callers(0):  */
undefined4 sub_FFF21736(void)
{
 int iVar1;
 char cVar3;
 undefined4 uVar2;
 iVar1 = sub_FFF36DD6();
 if (iVar1 != 0) {
  return 2;
 }
 if (((DAT_0000d3be & 0x80) == 0) &&
  (((DAT_0000d3be & 0x40) == 0 || (cVar3 = sub_FFF2165E(), cVar3 != '\0')))) {
  sub_FFF21764(0);
 }
 sub_FFF24EDF(2,0x46);
 uVar2 = sub_FFF21795();
 return uVar2;
}

/* @@ 0xFFF21764 sub_FFF21764 | 49B | ghidra | callers(1): sub_FFF21736 */
void sub_FFF21764(undefined1 param_1)
{
 int iVar1;
 DAT_0000d5ae = param_1;
 sub_FFF3EA12();
 sub_FFF0E4E0(&DAT_0000d5c1);
 iVar1 = sub_FFF10C0D();
 sub_FFF0E55D(&DAT_0000d5c1,-1 < iVar1,'\0');
 sub_FFF3EEC4();
 return;
}

/* @@ 0xFFF21795 sub_FFF21795 | 19B | ghidra | callers(2): sub_FFF213F4, sub_FFF21736 */
undefined4 sub_FFF21795(void)
{
 sub_FFF10BE0(0);
 DAT_0000d5ab = DAT_0000d5ab | 0x90;
 return 3;
}

/* @@ 0xFFF217A8 sub_FFF217A8 | 146B | ghidra | callers(0):  */
undefined4 sub_FFF217A8(void)
{
 int iVar1;
 code *pcVar2;
 undefined1 uVar3;
 sub_FFF3E934();
 sub_FFF3EA12();
 if ((DAT_0000bf33 != '\0') || (iVar1 = sub_FFF3EB83(), iVar1 != 0)) {
  if (DAT_0000ab08 == '0') {
   sub_FFF1EC50(sub_FFF1ED0B,0,0,1);
   return 2;
  }
  return 2;
 }
 if (((DAT_0000d5c5 & 0xf) == 8) && ((DAT_0000d5a8 & 0x80) != 0)) {
  pcVar2 = sub_FFF1ED0B;
 }
 else {
  pcVar2 = sub_FFF2183A;
 }
 if (DAT_0000ab08 == '0') {
  uVar3 = 200;
 }
 else {
  uVar3 = 0x7d;
 }
 sub_FFF1EC50(pcVar2,sub_FFF21847,uVar3,0);
 return 1;
}

/* @@ 0xFFF2183A sub_FFF2183A | 13B | ghidra | callers(0):  */
undefined4 sub_FFF2183A(void)
{
 int iVar1;
 iVar1 = sub_FFF3EB9F();
 if (iVar1 == 0) {
  return 0;
 }
 return 2;
}

/* @@ 0xFFF21847 sub_FFF21847 | 30B | ghidra | callers(0):  */
undefined4 sub_FFF21847(void)
{
 int iVar1;
 sub_FFF3E934();
 DAT_0000d5ae = DAT_0000d5ae == '\0';
 iVar1 = sub_FFF3EBF0();
 if (iVar1 == 0) {
  return 3;
 }
 return 2;
}

/* @@ 0xFFF21865 sub_FFF21865 | 213B | ghidra | callers(0):  */
undefined4 sub_FFF21865(void)
{
 char cVar1;
 code *pcVar2;
 undefined1 uVar3;
 undefined1 uVar4;
 sub_FFF3E934();
 sub_FFF3EA12();
 if ((((DAT_0000d5c5 & 0xf) == 8) && ((DAT_0000d5a8 & 0x80) != 0)) || (DAT_0000bf33 != '\0')) {
LAB_fff218ad:
  if (DAT_0000ab08 == '0') {
   sub_FFF1EC50(sub_FFF1ED0B,0,0,1);
  }
  return 2;
 }
 if ((DAT_0000d3be & 0x40) == 0) {
  sub_FFF3EC46('\x01');
  if ((DAT_0000d3be & 0x40) == 0) goto LAB_fff218ad;
  if (((DAT_0000c2c1 != '\0') && ((DAT_0000d408 & 0x80) == 0)) &&
   ((cVar1 = sub_FFF05B29(), cVar1 == '\0' && ((DAT_0000c101 & 0x80) == 0)))) {
   pcVar2 = sub_FFF2193A;
   uVar4 = 0;
   uVar3 = 200;
   if (DAT_0000ab08 != '0') {
    uVar3 = 0x7d;
   }
   goto LAB_fff21931;
  }
 }
 else {
  sub_FFF3EC46('\0');
 }
 if (DAT_0000ab08 != '0') {
  return 1;
 }
 pcVar2 = (code *)0x0;
 uVar3 = 0;
 uVar4 = 1;
LAB_fff21931:
 sub_FFF1EC50(sub_FFF1ED0B,pcVar2,uVar3,uVar4);
 return 1;
}

/* @@ 0xFFF2193A sub_FFF2193A | 27B | ghidra | callers(0):  */
undefined4 sub_FFF2193A(void)
{
 DAT_0000d5ae = 1;
 sub_FFF3EBF0();
 sub_FFF229AE(DAT_0000c2c2);
 return 3;
}

/* @@ 0xFFF21955 sub_FFF21955 | 168B | ghidra | callers(0):  */
undefined4 sub_FFF21955(void)
{
 char cVar2;
 code *pcVar1;
 code *pcVar3;
 undefined1 uVar4;
 undefined1 uVar5;
 if (DAT_0000bf33 != '\0') {
  return 2;
 }
 if ((((DAT_0000d3be & 0x80) != 0) || (DAT_0000d5ad != '\0')) ||
  ((cVar2 = sub_FFF1D6DD(), cVar2 == '\x05' && ((DAT_0000d5a8 & 0x80) != 0)))) {
  if (DAT_0000ab08 == '0') {
   sub_FFF1EC50(sub_FFF1ED0B,0,0,1);
   return 2;
  }
  return 2;
 }
 cVar2 = sub_FFF1D6DD();
 if (cVar2 == '\x04') {
  pcVar1 = sub_FFF219FD;
  pcVar3 = sub_FFF21BD0;
  uVar5 = 0;
  uVar4 = 200;
  if (DAT_0000ab08 != '0') {
   uVar4 = 0x7d;
  }
 }
 else {
  sub_FFF219FD();
  if (DAT_0000ab08 != '0') {
   return 1;
  }
  pcVar3 = (code *)0x0;
  uVar4 = 0;
  pcVar1 = sub_FFF1ED0B;
  uVar5 = 1;
 }
 sub_FFF1EC50(pcVar1,pcVar3,uVar4,uVar5);
 return 1;
}

/* @@ 0xFFF219FD sub_FFF219FD | 100B | ghidra | callers(1): sub_FFF21955 */
undefined4 sub_FFF219FD(void)
{
 byte bVar1;
 if (((DAT_0000d3be & 0x40) == 0) || (sub_FFF3EC46('\0'), (DAT_0000d3c4 & 7) >> 1 == 0)) {
  sub_FFF3E934();
  sub_FFF3EA12();
  bVar1 = sub_FFF1AC5E((char)((DAT_0000d5c6 & 7) >> 1),0,2,1);
  DAT_0000d5c6 = DAT_0000d5c6 & 0xf9 | (bVar1 & 3) << 1;
  sub_FFF3EEF8();
  sub_FFF06EFF();
 }
 return 0;
}

/* @@ 0xFFF21A61 sub_FFF21A61 | 15B | ghidra | callers(0):  */
undefined4 sub_FFF21A61(void)
{
 if ((DAT_0000d5a8 & 0x40) == 0) {
  sub_FFF21A70();
 }
 return 0;
}

/* @@ 0xFFF21A70 sub_FFF21A70 | 352B | ghidra | callers(2): sub_FFF21A61, sub_FFF2433E */
void sub_FFF21A70(void)
{
 char cVar2;
 char cVar3;
 int iVar1;
 bool bVar4;
 cVar2 = '\0';
 if (DAT_0000bf33 != '\0') {
  cVar2 = sub_FFF4CB27();
 }
 sub_FFF1EC80('\x01');
 sub_FFF238F8();
 sub_FFF22661();
 sub_FFF226EA();
 sub_FFF423A3();
 sub_FFF3D9D0();
 sub_FFF688F6();
 sub_FFF140A9();
 sub_FFF3743C('\0');
 sub_FFF11097(1);
 sub_FFF3C51B();
 sub_FFF3C566();
 sub_FFF3C582();
 sub_FFF3C5A8();
 sub_FFF05D70();
 sub_FFF43768();
 cVar3 = sub_FFF11D35();
 if (cVar3 == '\x02') {
  sub_FFF11A3B();
 }
 sub_FFF0589B();
 sub_FFF34AA5();
 if (0x24 < DAT_0000c0d9) {
  iVar1 = sub_FFF3BE81(DAT_0000c0d9);
  if (iVar1 == 1) {
   sub_FFF3BF6F();
  }
  else if (iVar1 == 2) {
   sub_FFF373DE();
   sub_FFF1104E();
   sub_FFF3C300(0x83);
  }
 }
 if ((DAT_0000bf33 != '\0') && ((DAT_0000d5a8 & 0x40) == 0)) {
  DAT_0000d619 = cVar2;
  sub_FFF4C9CA('\0');
  sub_FFF4D633();
 }
 DAT_0000d5a8 = DAT_0000d5a8 ^ 0x40;
 sub_FFF3E8D8();
 sub_FFF3E934();
 sub_FFF3EA12();
 sub_FFF3ED2C();
 if ((DAT_0000d5a8 & 0x40) == 0) {
  if ((DAT_0000d3be & 0x40) != 0) goto LAB_fff21b79;
 }
 else {
  if (((DAT_0000c0d9 < 0x25) || (iVar1 = sub_FFF3BE33(DAT_0000c0d9), iVar1 != 0)) &&
   (bVar4 = sub_FFF68CB4(), !bVar4)) {
   sub_FFF3C31E();
  }
LAB_fff21b79:
  sub_FFF1F5D7();
 }
 if (DAT_0000bf33 == '\0') goto LAB_fff21bb5;
 if ((DAT_0000d5a8 & 0x40) == 0) {
  bVar4 = sub_FFF5A82B();
  if (bVar4) {
   cVar3 = '\x01';
  }
  else {
   if ((DAT_0000c101 & 0x80) != 0) goto LAB_fff21bab;
   cVar3 = DAT_0000d619;
   if (cVar2 == DAT_0000d619) goto LAB_fff21bb1;
  }
LAB_fff21bad:
  sub_FFF4CB2B(cVar3);
 }
 else if (cVar2 != '\0') {
LAB_fff21bab:
  cVar3 = '\0';
  goto LAB_fff21bad;
 }
LAB_fff21bb1:
 sub_FFF4D633();
LAB_fff21bb5:
 sub_FFF3F28A('\0');
 sub_FFF3F511();
 DAT_0000d5ab = DAT_0000d5ab | 0xf0;
 return;
}

/* @@ 0xFFF21BD0 sub_FFF21BD0 | 148B | ghidra | callers(0):  */
undefined4 sub_FFF21BD0(void)
{
 uint uVar1;
 byte bVar2;
 uint uVar3;
 uVar1 = (uint)DAT_0000d5c6;
 bVar2 = DAT_0000d3be & 0x40;
 sub_FFF3EC46('\0');
 sub_FFF3E934();
 sub_FFF3EA12();
 uVar3 = 1;
 if (DAT_0000c2c5 != '\0') {
  uVar3 = 2;
 }
 if (((bVar2 == 0) && ((DAT_0000d3c4 & 7) >> 1 == uVar3)) && ((DAT_0000d5c6 & 0x7f) >> 5 == 1)) {
  DAT_0000d5c6 = DAT_0000d5c6 & 0x99;
 }
 else {
  DAT_0000d5c6 = DAT_0000d5c6 & 0x99 | (byte)(uVar3 << 1) | 0x20;
 }
 sub_FFF3EEF8();
 if ((uVar1 & 7) >> 1 != (DAT_0000d5c6 & 7) >> 1) {
  sub_FFF06EFF();
 }
 return 4;
}

/* @@ 0xFFF21C64 sub_FFF21C64 | 201B | ghidra | callers(0):  */
undefined4 sub_FFF21C64(void)
{
 byte bVar2;
 int iVar1;
 byte bVar3;
 sub_FFF3E934();
 sub_FFF3EA12();
 if ((((((DAT_0000d408 & 0x40) == 0) && ((DAT_0000d408 & 0x80) == 0)) ||
   ((DAT_0000d5c5 & 0xf) != 8)) || ((DAT_0000d5a8 & 0x80) == 0)) &&
  (bVar2 = sub_FFF36DC8(), bVar2 == 0)) {
  if ((DAT_0000d408 & 0x80) == 0) {
   bVar2 = sub_FFF2AD77(DAT_0000d409,1);
   sub_FFF2ACDD(bVar2);
  }
  else {
   iVar1 = sub_FFF3F4D5(DAT_0000bb24);
   if (iVar1 == 1) {
    bVar2 = sub_FFF1AD69(DAT_0000bb21,0,1,1);
    if ((int)(char)bVar2 == (uint)DAT_0000bb21) {
     return 0;
    }
    bVar3 = bVar2 + 0x6a;
    DAT_0000bb21 = bVar2;
   }
   else {
    if (iVar1 != 2) {
     return 0;
    }
    bVar2 = sub_FFF1AD69(DAT_0000bb22,0,1,1);
    if ((int)(char)bVar2 == (uint)DAT_0000bb22) {
     return 0;
    }
    bVar3 = bVar2 + 0x6c;
    DAT_0000bb22 = bVar2;
   }
   sub_FFF2AD40(bVar3);
  }
 }
 return 0;
}

/* @@ 0xFFF21C67 sub_FFF21C67 | 198B | ghidra | callers(0):  */
undefined4 sub_FFF21C67(void)
{
 byte bVar2;
 int iVar1;
 byte bVar3;
 sub_FFF3E934();
 sub_FFF3EA12();
 if ((((((DAT_0000d408 & 0x40) == 0) && ((DAT_0000d408 & 0x80) == 0)) ||
   ((DAT_0000d5c5 & 0xf) != 8)) || ((DAT_0000d5a8 & 0x80) == 0)) &&
  (bVar2 = sub_FFF36DC8(), bVar2 == 0)) {
  if ((DAT_0000d408 & 0x80) == 0) {
   bVar2 = sub_FFF2AD77(DAT_0000d409,0);
   sub_FFF2ACDD(bVar2);
  }
  else {
   iVar1 = sub_FFF3F4D5(DAT_0000bb24);
   if (iVar1 == 1) {
    bVar2 = sub_FFF1AD69(DAT_0000bb21,0,1,0);
    if ((int)(char)bVar2 == (uint)DAT_0000bb21) {
     return 0;
    }
    bVar3 = bVar2 + 0x6a;
    DAT_0000bb21 = bVar2;
   }
   else {
    if (iVar1 != 2) {
     return 0;
    }
    bVar2 = sub_FFF1AD69(DAT_0000bb22,0,1,0);
    if ((int)(char)bVar2 == (uint)DAT_0000bb22) {
     return 0;
    }
    bVar3 = bVar2 + 0x6c;
    DAT_0000bb22 = bVar2;
   }
   sub_FFF2AD40(bVar3);
  }
 }
 return 0;
}

/* @@ 0xFFF21D2D sub_FFF21D2D | 48B | ghidra | callers(0):  */
undefined4 sub_FFF21D2D(void)
{
 if (DAT_0000c3f1 == '\0') {
  sub_FFF39EE5();
 }
 else {
  DAT_0000c100 = DAT_0000c100 | 0x10;
  DAT_0000d5c0 = 1;
 }
 return 0;
}

/* @@ 0xFFF21D30 sub_FFF21D30 | 45B | ghidra | callers(0):  */
undefined4 sub_FFF21D30(void)
{
 if (DAT_0000c3f1 == '\0') {
  sub_FFF39EE5();
 }
 else {
  DAT_0000c100 = DAT_0000c100 & 0xef;
  DAT_0000d5c0 = 1;
 }
 return 0;
}

/* @@ 0xFFF21D5D sub_FFF21D5D | 8B | ghidra | callers(0):  */
undefined4 sub_FFF21D5D(void)
{
 sub_FFF21D6D('\x01');
 return 0;
}

/* @@ 0xFFF21D65 sub_FFF21D65 | 8B | ghidra | callers(0):  */
undefined4 sub_FFF21D65(void)
{
 sub_FFF21D6D('\0');
 return 0;
}

/* @@ 0xFFF21D6D sub_FFF21D6D | 106B | ghidra | callers(3): sub_FFF21D5D, sub_FFF21D65, sub_FFF21DD7 */
undefined4 sub_FFF21D6D(char param_1)
{
 byte bVar1;
 undefined4 uVar2;
 sub_FFF3E934();
 sub_FFF3EA12();
 uVar2 = 2;
 if ((((((DAT_0000d408 & 0x40) == 0) && ((DAT_0000d408 & 0x80) == 0)) ||
   ((DAT_0000d5c5 & 0xf) != 8)) || ((DAT_0000d5a8 & 0x80) == 0)) &&
  ((bVar1 = sub_FFF36DC8(), bVar1 == 0 && ((DAT_0000d409 < 100 || (DAT_0000c0d9 == 0x29)))))) {
  bVar1 = sub_FFF2ADDD(DAT_0000d40a,param_1);
  sub_FFF2AD84(bVar1);
  uVar2 = 1;
 }
 return uVar2;
}

/* @@ 0xFFF21DD7 sub_FFF21DD7 | 4B | ghidra | callers(0):  */
void sub_FFF21DD7(void)
{
 sub_FFF21D6D('\x01');
 return;
}

/* @@ 0xFFF21DDB sub_FFF21DDB | 277B | ghidra | callers(0):  */
undefined4 sub_FFF21DDB(char param_1)
{
 char cVar2;
 code *pcVar1;
 code *pcVar3;
 undefined1 uVar4;
 undefined1 uVar5;
 undefined4 uVar6;
 sub_FFF3E934();
 sub_FFF3EA12();
 cVar2 = sub_FFF435AA();
 uVar6 = 1;
 if (cVar2 != '\0') {
  sub_FFF435B5();
LAB_fff21e2a:
  sub_FFF3EFFB('\0');
  sub_FFF2AB96('\0');
  return 1;
 }
 if (((DAT_0000c101 & 0x80) != 0) || ((DAT_0000c103 & 0xc0) != 0)) {
  sub_FFF3A18B();
  sub_FFF368A8();
  return 2;
 }
 if (DAT_0000bf33 != '\0') {
  if ((DAT_0000d5a8 & 0x80) != 0) {
   return 2;
  }
  sub_FFF36D10();
  goto LAB_fff21e2a;
 }
 if ((DAT_0000d408 & 0x80) != 0) {
  if (((DAT_0000d5c5 & 0xf) == 8) && ((DAT_0000d5a8 & 0x80) != 0)) {
   uVar6 = 2;
  }
  else {
   sub_FFF2AB96('\0');
  }
  if (param_1 != '\x01') {
   return uVar6;
  }
  pcVar3 = (code *)0x0;
  uVar4 = 0;
  pcVar1 = sub_FFF1ED0B;
  uVar5 = 1;
  goto LAB_fff21ed7;
 }
 if (((DAT_0000d5c5 & 0xf) == 8) && ((DAT_0000d5a8 & 0x80) != 0)) {
  if (param_1 == '\0') {
   pcVar1 = sub_FFF1ED0B;
LAB_fff21ebb:
   pcVar3 = sub_FFF21F1D;
   uVar5 = 0;
   uVar4 = 0x7d;
   goto LAB_fff21ed7;
  }
  if (param_1 != '\x01') {
   return 2;
  }
  pcVar1 = sub_FFF1ED0B;
 }
 else {
  if (param_1 == '\0') {
   pcVar1 = sub_FFF21EFA;
   goto LAB_fff21ebb;
  }
  if (param_1 != '\x01') {
   sub_FFF21EFA();
   return 1;
  }
  pcVar1 = sub_FFF21EFA;
 }
 pcVar3 = sub_FFF21F1D;
 uVar5 = 0;
 uVar4 = 200;
LAB_fff21ed7:
 sub_FFF1EC50(pcVar1,pcVar3,uVar4,uVar5);
 return uVar6;
}

/* @@ 0xFFF21EF0 sub_FFF21EF0 | 282B | ghidra | callers(2): sub_FFF21EF5, sub_FFF21FF6 */
void sub_FFF21EF0(void)
{
 sub_FFF21DDB('\x01');
 return;
}

/* @@ 0xFFF21EF5 sub_FFF21EF5 | 282B | ghidra | callers(0):  */
void sub_FFF21EF5(void)
{
 sub_FFF21DDB('\0');
 return;
}

/* @@ 0xFFF21EFA sub_FFF21EFA | 35B | ghidra | callers(1): sub_FFF21EF0 */
undefined4 sub_FFF21EFA(void)
{
 sub_FFF368A8();
 sub_FFF2AC55((DAT_0000d408 & 0x40) == 0,(DAT_0000d408 & 0x20) != 0);
 return 0;
}

/* @@ 0xFFF21F1D sub_FFF21F1D | 64B | ghidra | callers(0):  */
undefined4 sub_FFF21F1D(void)
{
 bool bVar1;
 undefined4 uVar2;
 sub_FFF3E934();
 sub_FFF3EA12();
 uVar2 = 2;
 if ((((DAT_0000d408 & 0x40) != 0) || ((DAT_0000d5c5 & 0xf) != 8)) || ((DAT_0000d5a8 & 0x80) == 0))
 {
  sub_FFF22226();
  bVar1 = sub_FFF2A9CC();
  if (!bVar1) {
   uVar2 = 3;
  }
 }
 return uVar2;
}

/* @@ 0xFFF21F5D sub_FFF21F5D | 153B | ghidra | callers(0):  */
undefined4 sub_FFF21F5D(void)
{
 bool bVar1;
 char cVar2;
 sub_FFF3E934();
 sub_FFF3EA12();
 if (((DAT_0000c101 & 0x80) != 0) || ((DAT_0000c103 & 0xc0) != 0)) {
  sub_FFF3A18B();
  sub_FFF368A8();
  return 2;
 }
 if (DAT_0000bf33 == '\0') {
  if (((DAT_0000d5c5 & 0xf) == 8) && ((DAT_0000d5a8 & 0x80) != 0)) {
   return 2;
  }
  cVar2 = sub_FFF435AA();
  if (cVar2 == '\0') {
   sub_FFF2AB96((DAT_0000d408 & 0x80) == 0);
   return 1;
  }
  sub_FFF435B5();
 }
 else {
  if ((DAT_0000d5a8 & 0x80) != 0) {
   return 2;
  }
  bVar1 = sub_FFF5A82B();
  if (bVar1) {
   sub_FFF56CD2();
  }
 }
 sub_FFF3EFFB('\0');
 return 4;
}

/* @@ 0xFFF21FF6 sub_FFF21FF6 | 282B | ghidra | callers(0):  */
void sub_FFF21FF6(void)
{
 sub_FFF21DDB('\x02');
 return;
}

/* @@ 0xFFF21FFB sub_FFF21FFB | 35B | ghidra | callers(0):  */
undefined4 sub_FFF21FFB(undefined1 *param_1)
{
 sub_FFF66250();
 DAT_0000c3e3 = 0;
 sub_FFF11025(0x15,0);
 *param_1 = 4;
 return 4;
}

/* @@ 0xFFF2201E sub_FFF2201E | 48B | ghidra | callers(0):  */
undefined4 sub_FFF2201E(void)
{
 undefined4 uVar1;
 if ((DAT_00011ad4 != '\0') || (uVar1 = 0, DAT_0000c3e3 != '\0')) {
  sub_FFF10F6D(0x23,sub_FFF21FFB,0,0);
  uVar1 = 1;
 }
 return uVar1;
}

/* @@ 0xFFF2204E sub_FFF2204E | 30B | ghidra | callers(0):  */
undefined4 sub_FFF2204E(void)
{
 undefined4 uVar1;
 uVar1 = 2;
 if ((DAT_0000d3be & 0x80) == 0) {
  sub_FFF3C0ED(0x20);
  DAT_0000d5ab = DAT_0000d5ab | 0x20;
  uVar1 = 1;
 }
 return uVar1;
}

/* @@ 0xFFF2206C sub_FFF2206C | 18B | ghidra | callers(0):  */
undefined4 sub_FFF2206C(void)
{
 sub_FFF3C0ED(0x21);
 DAT_0000d5ab = DAT_0000d5ab | 0x20;
 return 1;
}

/* @@ 0xFFF2207E sub_FFF2207E | 77B | ghidra | callers(0):  */
undefined4 sub_FFF2207E(void)
{
 undefined4 uVar1;
 int iVar2;
 undefined1 uVar3;
 uVar1 = sub_FFF22226();
 iVar2 = sub_FFF2A711(uVar1,'\x01');
 if (iVar2 == 0) {
  uVar3 = 0x7d;
  if (DAT_0000ab08 == '0') {
   uVar3 = 200;
  }
  sub_FFF1EC50(sub_FFF1ED0B,sub_FFF220CB,uVar3,0);
  return 1;
 }
 if (DAT_0000ab08 == '0') {
  sub_FFF1EC50(sub_FFF1ED0B,0,0,1);
 }
 return 2;
}

/* @@ 0xFFF220CB sub_FFF220CB | 18B | ghidra | callers(0):  */
undefined4 sub_FFF220CB(void)
{
 undefined4 uVar1;
 int iVar2;
 uVar1 = sub_FFF22226();
 iVar2 = sub_FFF2A711(uVar1,'\0');
 if (iVar2 == 0) {
  return 3;
 }
 return 2;
}

/* @@ 0xFFF220DD sub_FFF220DD | 106B | ghidra | callers(0):  */
undefined4 sub_FFF220DD(void)
{
 uint uVar1;
 uint uVar2;
 byte bVar5;
 undefined4 uVar3;
 int iVar4;
 undefined4 uVar6;
 uVar1 = (uint)DAT_00003420;
 uVar2 = (uint)DAT_00003422;
 uVar6 = 2;
 if ((DAT_0000bf33 == '\0') && (bVar5 = sub_FFF36DC8(), bVar5 == 0)) {
  uVar3 = sub_FFF22189();
  iVar4 = sub_FFF2A98E((char)uVar3,'\x01');
  if ((iVar4 == 0) && ((DAT_0000c0d9 != 0x29 || ((int)uVar1 >> 2 == (int)uVar2 >> 2)))) {
   sub_FFF1EC50(sub_FFF1ED0B,sub_FFF22147,0x7d,0);
   uVar6 = 1;
  }
 }
 return uVar6;
}

/* @@ 0xFFF22147 sub_FFF22147 | 66B | ghidra | callers(0):  */
undefined4 sub_FFF22147(void)
{
 undefined4 uVar1;
 int iVar2;
 undefined4 uVar3;
 sub_FFF3E934();
 sub_FFF3EA12();
 uVar3 = 2;
 if ((((DAT_0000d408 & 0x40) == 0) || ((DAT_0000d5c5 & 0xf) != 8)) || ((DAT_0000d5a8 & 0x80) == 0))
 {
  uVar1 = sub_FFF22189();
  iVar2 = sub_FFF2A98E((char)uVar1,'\0');
  if (iVar2 == 0) {
   uVar3 = 3;
  }
 }
 return uVar3;
}

/* @@ 0xFFF22189 sub_FFF22189 | 24B | ghidra | callers(2): sub_FFF220DD, sub_FFF22147 */
undefined4 sub_FFF22189(void)
{
 undefined4 uVar1;
 uVar1 = 0;
 if (DAT_0000c0d9 == 0x16) {
  return 1;
 }
 if (DAT_0000c0d9 == 0x29) {
  uVar1 = 2;
 }
 return uVar1;
}

/* @@ 0xFFF221A1 sub_FFF221A1 | 67B | ghidra | callers(0):  */
undefined4 sub_FFF221A1(void)
{
 undefined4 uVar1;
 int iVar2;
 byte bVar3;
 uVar1 = sub_FFF22226();
 iVar2 = sub_FFF2A950((char)uVar1,'\x01');
 uVar1 = 2;
 if ((iVar2 == 0) && (bVar3 = sub_FFF36DC8(), bVar3 == 0)) {
  sub_FFF1EC50(sub_FFF1ED0B,sub_FFF221E4,200,0);
  uVar1 = 1;
 }
 else {
  sub_FFF1EC50(sub_FFF1ED0B,0,0,1);
 }
 return uVar1;
}

/* @@ 0xFFF221E4 sub_FFF221E4 | 66B | ghidra | callers(0):  */
undefined4 sub_FFF221E4(void)
{
 undefined4 uVar1;
 int iVar2;
 undefined4 uVar3;
 sub_FFF3E934();
 sub_FFF3EA12();
 uVar3 = 2;
 if ((((DAT_0000d408 & 0x40) == 0) || ((DAT_0000d5c5 & 0xf) != 8)) || ((DAT_0000d5a8 & 0x80) == 0))
 {
  uVar1 = sub_FFF22226();
  iVar2 = sub_FFF2A950((char)uVar1,'\0');
  if (iVar2 == 0) {
   uVar3 = 3;
  }
 }
 return uVar3;
}

/* @@ 0xFFF22226 sub_FFF22226 | 25B | ghidra | callers(13): sub_FFF07EF7, sub_FFF07F4C, sub_FFF07FAC, sub_FFF0818E, sub_FFF1F69A */
undefined4 sub_FFF22226(void)
{
 undefined4 uVar1;
 uVar1 = 0;
 if (((DAT_0000c0d9 == 0x16) || (DAT_0000c0d9 == 0x29)) || (DAT_0000c0d9 == 0xcb)) {
  uVar1 = 1;
 }
 return uVar1;
}

/* @@ 0xFFF2223F sub_FFF2223F | 56B | ghidra | callers(0):  */
undefined4 sub_FFF2223F(void)
{
 int iVar1;
 sub_FFF3E934();
 sub_FFF3EA12();
 iVar1 = sub_FFF222C8();
 if (iVar1 == 0) {
  sub_FFF1EC50(sub_FFF1ED0B,0,0,1);
  return 2;
 }
 sub_FFF1EC50(sub_FFF22277,sub_FFF22294,200,0);
 return 1;
}

/* @@ 0xFFF22277 sub_FFF22277 | 29B | ghidra | callers(0):  */
undefined4 sub_FFF22277(void)
{
 sub_FFF222FA((uint)DAT_0000aafb);
 if (DAT_0000c0d9 == 6) {
  sub_FFF3BF6F();
 }
 return 0;
}

/* @@ 0xFFF22294 sub_FFF22294 | 22B | ghidra | callers(0):  */
undefined4 sub_FFF22294(void)
{
 sub_FFF222FA((uint)DAT_0000aafb);
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 return 4;
}

/* @@ 0xFFF222AA sub_FFF222AA | 22B | ghidra | callers(0):  */
void sub_FFF222AA(void)
{
 uint uVar1;
 uint uVar2;
 uVar1 = (uint)DAT_0000aafb;
 uVar2 = 10;
 if ((uVar1 != 9) && (uVar2 = uVar1, uVar1 == 10)) {
  uVar2 = 9;
 }
 sub_FFF222FA(uVar2);
 return;
}

/* @@ 0xFFF222C0 sub_FFF222C0 | 4B | ghidra | callers(0):  */
void sub_FFF222C0(void)
{
 sub_FFF222FA(0xb);
 return;
}

/* @@ 0xFFF222C4 sub_FFF222C4 | 4B | ghidra | callers(0):  */
void sub_FFF222C4(void)
{
 sub_FFF222FA(0xc);
 return;
}

/* @@ 0xFFF222C8 sub_FFF222C8 | 50B | ghidra | callers(2): sub_FFF2223F, sub_FFF222FA */
undefined4 sub_FFF222C8(void)
{
 int iVar1;
 undefined4 uVar2;
 uVar2 = 1;
 if ((((DAT_0000d5c5 & 0xf) == 8) && ((DAT_0000d5a8 & 0x80) != 0)) ||
  (iVar1 = sub_FFF06B8E(DAT_0000aafb), iVar1 != 0)) {
  uVar2 = 0;
 }
 return uVar2;
}

/* @@ 0xFFF222FA sub_FFF222FA | 81B | ghidra | callers(5): sub_FFF22277, sub_FFF22294, sub_FFF222AA, sub_FFF222C0, sub_FFF222C4 */
undefined4 sub_FFF222FA(uint param_1)
{
 int iVar1;
 sub_FFF3E934();
 sub_FFF3EA12();
 if ((DAT_0000bf33 == '\0') && (iVar1 = sub_FFF222C8(), iVar1 != 0)) {
  sub_FFF06AB2(param_1 & 0xff);
  sub_FFF3EEE5();
  sub_FFF6626B();
  sub_FFF6F173();
  sub_FFF688F6();
  sub_FFF140A9();
  sub_FFF3C566();
  sub_FFF3C582();
  sub_FFF3C5A8();
  return 1;
 }
 return 2;
}

/* @@ 0xFFF2234B sub_FFF2234B | 23B | ghidra | callers(0):  */
undefined4 sub_FFF2234B(void)
{
 sub_FFF1EC50(sub_FFF2237E,sub_FFF22362,0x7d,0);
 return 1;
}

/* @@ 0xFFF22362 sub_FFF22362 | 28B | ghidra | callers(0):  */
undefined4 sub_FFF22362(void)
{
 if ((DAT_0000d3be & 0x80) == 0) {
  sub_FFF3E934();
  sub_FFF3EA12();
  sub_FFF35B54();
  return 3;
 }
 return 2;
}

/* @@ 0xFFF2237E sub_FFF2237E | 110B | ghidra | callers(0):  */
undefined4 sub_FFF2237E(void)
{
 sub_FFF3E934();
 sub_FFF3EA12();
 if (((((DAT_0000d5c5 & 0xf) != 8) || ((DAT_0000d5a8 & 0x80) == 0)) && (DAT_0000bf33 == '\0')) &&
  ((DAT_0000d408 & 0x80) == 0)) {
  sub_FFF35BB5('\x01');
  sub_FFF3EEE5();
  sub_FFF3C51B();
  sub_FFF6626B();
  sub_FFF6F173();
  sub_FFF688F6();
  sub_FFF140A9();
  sub_FFF3C566();
  sub_FFF3C582();
  sub_FFF3C5A8();
 }
 return 0;
}

/* @@ 0xFFF223EC sub_FFF223EC | 538B | ghidra | callers(0):  */
undefined4 sub_FFF223EC(void)
{
 char cVar3;
 int iVar1;
 byte bVar4;
 byte bVar5;
 uint uVar2;
 bool bVar6;
 undefined4 uVar7;
 if ((DAT_0000aafc & 0x40) == 0) {
  DAT_0000aafc = DAT_0000aafc & 0xdf;
 }
 else {
  DAT_0000aafc = DAT_0000aafc | 0x20;
 }
 DAT_0000da2d._1_1_ = 0;
 uVar7 = 2;
 if (DAT_0000bf33 == '\0') {
  cVar3 = sub_FFF435AA();
  if (cVar3 == '\0') {
   if ((DAT_0000d408 & 0x80) == 0) {
    if (((DAT_0000d408 & 0x40) == 0) && (DAT_0000c0d9 != 0x29)) {
     DAT_0000ab09 = 10;
     if (DAT_0000c2cf != '\0') {
      DAT_0000ab09 = 5;
     }
     sub_FFF3E934();
     sub_FFF3EA12();
     cVar3 = sub_FFF0FABC('\x01');
     sub_FFF0FA8C((uint)(byte)(&DAT_fff9b5cc)[cVar3],1,1);
    }
    else {
     DAT_0000ab09 = 100;
     if (DAT_0000c2cf != '\0') {
      DAT_0000ab09 = 0x32;
     }
     sub_FFF3E934();
     sub_FFF3EA12();
     if ((((DAT_0000d408 & 0x40) != 0) && ((DAT_0000d5c5 & 0xf) == 8)) &&
      ((DAT_0000d5a8 & 0x80) != 0)) goto LAB_fff225f6;
     uVar2 = (uint)DAT_0000d409;
     do {
      bVar5 = sub_FFF2AD77((char)uVar2,1);
      uVar2 = (uint)bVar5;
      bVar6 = sub_FFF2AF57(uVar2);
     } while (bVar6);
     sub_FFF2ACDD(bVar5);
    }
   }
   else {
    DAT_0000ab09 = 100;
    if (DAT_0000c2cf != '\0') {
     DAT_0000ab09 = 0x32;
    }
    sub_FFF3E934();
    sub_FFF3EA12();
    if (((DAT_0000d5c5 & 0xf) == 8) && ((DAT_0000d5a8 & 0x80) != 0)) goto LAB_fff225f6;
    iVar1 = sub_FFF3F4D5(DAT_0000bb24);
    if (iVar1 == 1) {
     bVar5 = sub_FFF1AD69(DAT_0000bb21,0,1,1);
     if ((int)(char)bVar5 != (uint)DAT_0000bb21) {
      bVar4 = bVar5 + 0x6a;
      DAT_0000bb21 = bVar5;
LAB_fff2253c:
      sub_FFF2AD40(bVar4);
     }
    }
    else if ((iVar1 == 2) &&
        (bVar5 = sub_FFF1AD69(DAT_0000bb22,0,1,1), (int)(char)bVar5 != (uint)DAT_0000bb22))
    {
     bVar4 = bVar5 + 0x6c;
     DAT_0000bb22 = bVar5;
     goto LAB_fff2253c;
    }
   }
  }
  else {
   DAT_0000ab09 = 100;
   if (DAT_0000c2cf != '\0') {
    DAT_0000ab09 = 0x32;
   }
   sub_FFF3E934();
   sub_FFF3EA12();
   sub_FFF436F6(1);
  }
 }
 else {
  DAT_0000ab09 = 100;
  if (DAT_0000c2cf != '\0') {
   DAT_0000ab09 = 0x32;
  }
  if (DAT_0000c0d9 == 0x24) {
   sub_FFF1F761(1);
  }
  else {
   if (((((DAT_0000d5a8 & 0x80) != 0) || ((DAT_0000d5a8 & 0x40) != 0)) ||
     (cVar3 = sub_FFF57C7C(3), cVar3 != '\0')) || (bVar6 = sub_FFF5A82B(), bVar6))
   goto LAB_fff225f6;
   sub_FFF4CB5E(1);
  }
 }
 uVar7 = 1;
LAB_fff225f6:
 if ((DAT_0000aafc & 0x20) != 0) {
  uVar7 = 0;
 }
 return uVar7;
}

/* @@ 0xFFF223EF sub_FFF223EF | 535B | ghidra | callers(0):  */
undefined4 sub_FFF223EF(void)
{
 char cVar3;
 int iVar1;
 byte bVar4;
 byte bVar5;
 uint uVar2;
 bool bVar6;
 undefined4 uVar7;
 if ((DAT_0000aafc & 0x40) == 0) {
  DAT_0000aafc = DAT_0000aafc & 0xdf;
 }
 else {
  DAT_0000aafc = DAT_0000aafc | 0x20;
 }
 DAT_0000da2d._1_1_ = 0;
 uVar7 = 2;
 if (DAT_0000bf33 == '\0') {
  cVar3 = sub_FFF435AA();
  if (cVar3 == '\0') {
   if ((DAT_0000d408 & 0x80) == 0) {
    if (((DAT_0000d408 & 0x40) == 0) && (DAT_0000c0d9 != 0x29)) {
     DAT_0000ab09 = 10;
     if (DAT_0000c2cf != '\0') {
      DAT_0000ab09 = 5;
     }
     sub_FFF3E934();
     sub_FFF3EA12();
     cVar3 = sub_FFF0FABC('\x01');
     sub_FFF0FA8C((uint)(byte)(&DAT_fff9b5cc)[cVar3],1,0);
    }
    else {
     DAT_0000ab09 = 100;
     if (DAT_0000c2cf != '\0') {
      DAT_0000ab09 = 0x32;
     }
     sub_FFF3E934();
     sub_FFF3EA12();
     if ((((DAT_0000d408 & 0x40) != 0) && ((DAT_0000d5c5 & 0xf) == 8)) &&
      ((DAT_0000d5a8 & 0x80) != 0)) goto LAB_fff225f6;
     uVar2 = (uint)DAT_0000d409;
     do {
      bVar5 = sub_FFF2AD77((char)uVar2,0);
      uVar2 = (uint)bVar5;
      bVar6 = sub_FFF2AF57(uVar2);
     } while (bVar6);
     sub_FFF2ACDD(bVar5);
    }
   }
   else {
    DAT_0000ab09 = 100;
    if (DAT_0000c2cf != '\0') {
     DAT_0000ab09 = 0x32;
    }
    sub_FFF3E934();
    sub_FFF3EA12();
    if (((DAT_0000d5c5 & 0xf) == 8) && ((DAT_0000d5a8 & 0x80) != 0)) goto LAB_fff225f6;
    iVar1 = sub_FFF3F4D5(DAT_0000bb24);
    if (iVar1 == 1) {
     bVar5 = sub_FFF1AD69(DAT_0000bb21,0,1,0);
     if ((int)(char)bVar5 != (uint)DAT_0000bb21) {
      bVar4 = bVar5 + 0x6a;
      DAT_0000bb21 = bVar5;
LAB_fff2253c:
      sub_FFF2AD40(bVar4);
     }
    }
    else if ((iVar1 == 2) &&
        (bVar5 = sub_FFF1AD69(DAT_0000bb22,0,1,0), (int)(char)bVar5 != (uint)DAT_0000bb22))
    {
     bVar4 = bVar5 + 0x6c;
     DAT_0000bb22 = bVar5;
     goto LAB_fff2253c;
    }
   }
  }
  else {
   DAT_0000ab09 = 100;
   if (DAT_0000c2cf != '\0') {
    DAT_0000ab09 = 0x32;
   }
   sub_FFF3E934();
   sub_FFF3EA12();
   sub_FFF436F6(0);
  }
 }
 else {
  DAT_0000ab09 = 100;
  if (DAT_0000c2cf != '\0') {
   DAT_0000ab09 = 0x32;
  }
  if (DAT_0000c0d9 == 0x24) {
   sub_FFF1F761(0);
  }
  else {
   if (((((DAT_0000d5a8 & 0x80) != 0) || ((DAT_0000d5a8 & 0x40) != 0)) ||
     (cVar3 = sub_FFF57C7C(3), cVar3 != '\0')) || (bVar6 = sub_FFF5A82B(), bVar6))
   goto LAB_fff225f6;
   sub_FFF4CB5E(0);
  }
 }
 uVar7 = 1;
LAB_fff225f6:
 if ((DAT_0000aafc & 0x20) != 0) {
  uVar7 = 0;
 }
 return uVar7;
}

/* @@ 0xFFF22606 sub_FFF22606 | 58B | ghidra | callers(0):  */
undefined4 sub_FFF22606(void)
{
 undefined4 uVar1;
 uVar1 = 1;
 if (DAT_0000bf33 == '\0') {
  if (DAT_0000ab08 == '0') {
   sub_FFF1EC50(sub_FFF22640,0,0,1);
  }
  else {
   sub_FFF22640();
  }
 }
 else {
  uVar1 = 2;
 }
 return uVar1;
}

/* @@ 0xFFF22640 sub_FFF22640 | 12B | ghidra | callers(1): sub_FFF22606 */
undefined4 sub_FFF22640(void)
{
 sub_FFF3C0ED(7);
 sub_FFF2264C();
 return 0;
}

/* @@ 0xFFF2264C sub_FFF2264C | 21B | ghidra | callers(1): sub_FFF22640 */
void sub_FFF2264C(void)
{
 DAT_0000d60e = DAT_0000d60e | 0x80;
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 sub_FFF0F3E5();
 return;
}

/* @@ 0xFFF22661 sub_FFF22661 | 36B | ghidra | callers(10): sub_FFF0BDAD, sub_FFF21A70, sub_FFF22685, sub_FFF226B7, sub_FFF22762 */
void sub_FFF22661(void)
{
 if ((DAT_0000d60e & 0x80) == 0) {
  return;
 }
 sub_FFF22B88();
 DAT_0000d60e = DAT_0000d60e & 0x7f;
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 sub_FFF0F3E5();
 return;
}

/* @@ 0xFFF22685 sub_FFF22685 | 44B | ghidra | callers(1): sub_FFF10760 */
undefined4 sub_FFF22685(void)
{
 sub_FFF22661();
 sub_FFF05BD0(2);
 if (DAT_0000ab08 == '0') {
  sub_FFF1EC50(sub_FFF226B1,0,0,2);
 }
 else {
  sub_FFF226EA();
 }
 return 0;
}

/* @@ 0xFFF226B1 sub_FFF226B1 | 6B | ghidra | callers(0):  */
undefined4 sub_FFF226B1(void)
{
 sub_FFF226EA();
 return 0;
}

/* @@ 0xFFF226B7 sub_FFF226B7 | 45B | ghidra | callers(0):  */
undefined4 sub_FFF226B7(void)
{
 sub_FFF22661();
 sub_FFF05BD0(4);
 if (DAT_0000ab08 == '0') {
  sub_FFF1EC50(sub_FFF226E4,sub_FFF226E4,0x25,2);
 }
 else {
  sub_FFF226EA();
 }
 return 0;
}

/* @@ 0xFFF226E4 sub_FFF226E4 | 6B | ghidra | callers(0):  */
undefined4 sub_FFF226E4(void)
{
 sub_FFF226EA();
 return 0;
}

/* @@ 0xFFF226EA sub_FFF226EA | 16B | ghidra | callers(12): sub_FFF0BDAD, sub_FFF21A70, sub_FFF22685, sub_FFF226B1, sub_FFF226B7 */
void sub_FFF226EA(void)
{
 if (DAT_0000c0d9 == 7) {
  sub_FFF3BF6F();
  return;
 }
 return;
}

/* @@ 0xFFF226FA sub_FFF226FA | 70B | ghidra | callers(0):  */
undefined4 sub_FFF226FA(void)
{
 int iVar1;
 undefined4 uVar2;
 sub_FFF3E934();
 sub_FFF3EA12();
 uVar2 = 1;
 iVar1 = sub_FFF22A0E((&DAT_fff9b5da)[DAT_0000aafb]);
 if (iVar1 != 0) {
  uVar2 = 2;
 }
 if (DAT_0000ab08 == '0') {
  sub_FFF1EC50(sub_FFF1ED0B,0,0,1);
 }
 return uVar2;
}

/* @@ 0xFFF22740 sub_FFF22740 | 34B | ghidra | callers(0):  */
undefined4 sub_FFF22740(void)
{
 sub_FFF22B88();
 if (DAT_0000ab08 == '0') {
  sub_FFF1EC50(sub_FFF1ED0B,0,0,1);
 }
 return 1;
}

/* @@ 0xFFF22762 sub_FFF22762 | 211B | ghidra | callers(0):  */
undefined4 sub_FFF22762(void)
{
 int iVar1;
 uint uVar2;
 uint uVar3;
 undefined4 uVar4;
 byte abStack_c [8];
 iVar1 = sub_FFF22AB1();
 if (iVar1 == 0) {
  sub_FFF22ACD();
 }
 if ((DAT_0000d60e & 0x20) != 0) {
  while (DAT_0000d607 == '\x0f') {
   sub_FFF22B0B(0);
  }
 }
 sub_FFF22B57((char *)&DAT_0000d603);
 DAT_0000d603._0_1_ = 0;
 sub_FFF1AA5B((char *)abStack_c,(char *)&DAT_0000d603,5);
 iVar1 = sub_FFF7B5FB((char *)abStack_c,&DAT_fff9b60d,5);
 if (iVar1 < 1) {
  uVar2 = sub_FFF1A9AD(abStack_c);
  uVar3 = sub_FFF0E540(uVar2);
  if (((uVar3 & 0x80) == 0) && (uVar2 = sub_FFF3F446(uVar2), uVar2 != 0)) {
   sub_FFF3E934();
   sub_FFF3EA12();
   DAT_0000d5c1 = uVar2;
   sub_FFF3EEC4();
   sub_FFF22661();
   if (DAT_0000ab08 == '0') {
    sub_FFF1EC50(sub_FFF22835,sub_FFF22835,0x25,2);
   }
   else {
    sub_FFF22835();
   }
   return 4;
  }
 }
 uVar4 = sub_FFF229E6();
 if (DAT_0000ab08 == '0') {
  sub_FFF1EC50(sub_FFF1ED0B,0,0,1);
 }
 return uVar4;
}

/* @@ 0xFFF22835 sub_FFF22835 | 6B | ghidra | callers(1): sub_FFF22762 */
undefined4 sub_FFF22835(void)
{
 sub_FFF226EA();
 return 0;
}

/* @@ 0xFFF2283B sub_FFF2283B | 170B | ghidra | callers(0):  */
undefined4 sub_FFF2283B(void)
{
 char cVar3;
 byte bVar4;
 int iVar1;
 undefined4 uVar2;
 ushort auStack_8 [2];
 if ((((DAT_0000d5a8 & 0x80) == 0) || (cVar3 = sub_FFF1D6DD(), cVar3 != '\x05')) ||
  (((DAT_0000d408 & 0x40) == 0 && ((DAT_0000d408 & 0x80) == 0)))) {
  bVar4 = sub_FFF36DC8();
  if (((bVar4 == 0) && ((DAT_0000d60e & 0x20) == 0)) && (DAT_0000d60d < 4)) {
   sub_FFF22B57(&DAT_0000d607);
   sub_FFF1AA5B((char *)auStack_8,&DAT_0000d608,2);
   iVar1 = sub_FFF1A96B(auStack_8);
   if ((0 < iVar1) && (iVar1 < 0x6e)) {
    sub_FFF3E934();
    sub_FFF3EA12();
    sub_FFF2ACDD((byte)iVar1);
    sub_FFF22661();
    sub_FFF1EC50(sub_FFF228E5,sub_FFF228E5,0x25,2);
    return 4;
   }
  }
 }
 uVar2 = sub_FFF229E6();
 sub_FFF1EC50(sub_FFF1ED0B,0,0,1);
 return uVar2;
}

/* @@ 0xFFF228E5 sub_FFF228E5 | 6B | ghidra | callers(0):  */
undefined4 sub_FFF228E5(void)
{
 sub_FFF226EA();
 return 0;
}

/* @@ 0xFFF228EB sub_FFF228EB | 189B | ghidra | callers(0):  */
undefined4 sub_FFF228EB(void)
{
 int iVar1;
 undefined4 uVar2;
 short sVar3;
 ushort auStack_8 [2];
 if ((DAT_0000d60d != 0) && (DAT_0000d60d < 5)) {
  sub_FFF22B57(&DAT_0000d607);
  sub_FFF1AA5B((char *)auStack_8,&DAT_0000d608,2);
  iVar1 = sub_FFF1A96B(auStack_8);
  sVar3 = (short)iVar1;
  if (sVar3 < 10000) {
   if ((DAT_0000d60e & 0x20) != 0) {
    sVar3 = -sVar3;
   }
   sub_FFF3EC46('\x01');
   if ((DAT_0000d3be & 0x40) != 0) {
    DAT_0000d5ae = 1;
    sub_FFF3EBF0();
    sub_FFF229AE(sVar3);
    sub_FFF22661();
    if (DAT_0000ab08 == '0') {
     sub_FFF1EC50(sub_FFF229A8,sub_FFF229A8,0x25,2);
    }
    else {
     sub_FFF226EA();
    }
    return 4;
   }
  }
 }
 uVar2 = sub_FFF229E6();
 if (DAT_0000ab08 == '0') {
  sub_FFF1EC50(sub_FFF1ED0B,0,0,1);
 }
 return uVar2;
}

/* @@ 0xFFF229A8 sub_FFF229A8 | 6B | ghidra | callers(0):  */
undefined4 sub_FFF229A8(void)
{
 sub_FFF226EA();
 return 0;
}

/* @@ 0xFFF229AE sub_FFF229AE | 56B | ghidra | callers(2): sub_FFF2193A, sub_FFF228EB */
void sub_FFF229AE(short param_1)
{
 DAT_0000d5ae = 1;
 sub_FFF3EA12();
 sub_FFF0E4D1(&DAT_0000d5c1,param_1 * 1000,'\x01');
 sub_FFF0E55D(&DAT_0000d5c1,-1 < param_1,'\0');
 sub_FFF3EEC4();
 return;
}

/* @@ 0xFFF229E6 sub_FFF229E6 | 40B | ghidra | callers(3): sub_FFF22762, sub_FFF2283B, sub_FFF228EB */
undefined4 sub_FFF229E6(void)
{
 sub_FFF22B88();
 if (DAT_0000ab08 == '0') {
  sub_FFF1EC50(sub_FFF1ED0B,0,0,1);
 }
 sub_FFF05BD0(2);
 return 0;
}

/* @@ 0xFFF22A0E sub_FFF22A0E | 163B | ghidra | callers(1): sub_FFF226FA */
undefined4 sub_FFF22A0E(byte param_1)
{
 int iVar1;
 undefined4 uVar2;
 bool bVar3;
 byte abStack_10 [4];
 undefined4 uStack_c;
 DAT_0000ab15 = 8;
 DAT_0000ab16 = 3;
 uVar2 = 0;
 bVar3 = (DAT_0000d60e & 0x40) == 0;
 if (param_1 < 10) {
  if (bVar3) {
   sub_FFF22B64();
  }
  if ((byte)(DAT_0000d60d + 1) <= DAT_0000ab15) {
   DAT_0000d60d = DAT_0000d60d + 1;
  }
  sub_FFF22B0B(param_1);
LAB_fff22aa1:
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
 }
 else {
  if (bVar3) {
   if ((DAT_0000d3be & 0x80) == 0) {
    sub_FFF22B64();
    sub_FFF1A9E2(abStack_10,DAT_0000084c / 1000000);
    sub_FFF1AA71((undefined1 *)&uStack_c,abStack_10,2);
    sub_FFF22AE5(&uStack_c);
    goto LAB_fff22aa1;
   }
  }
  else {
   iVar1 = sub_FFF22AB1();
   if (iVar1 == 0) {
    sub_FFF22ACD();
    goto LAB_fff22aa1;
   }
  }
  uVar2 = 1;
 }
 return uVar2;
}

