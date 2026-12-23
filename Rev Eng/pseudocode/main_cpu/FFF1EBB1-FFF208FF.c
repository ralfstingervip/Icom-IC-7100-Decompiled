/* @@ 0xFFF1EBB1 sub_FFF1EBB1 | 89B | ghidra | callers(1): sub_FFF1DECF */
void sub_FFF1EBB1(void)
{
 bool bVar1;
 byte bVar2;
 code *pcVar3;
 if ((DAT_0000aafc & 0x80) != 0) {
  pcVar3 = (code *)0x0;
  bVar1 = sub_FFF1EC0A((uint)DAT_0000065c);
  if ((bVar1) && (DAT_00000669 != '\0')) {
   if ((DAT_00000664 != (code *)0x0) && (DAT_0000065d <= DAT_0000da2d._0_1_)) {
    pcVar3 = DAT_00000664;
   }
  }
  else {
   pcVar3 = DAT_00000660;
  }
  if (pcVar3 != (code *)0x0) {
   DAT_0000aafc = DAT_0000aafc & 0x7f;
   if (DAT_0000065c == 0xff) {
    sub_FFF1D881();
   }
   bVar2 = (*pcVar3)();
   sub_FFF05BD0(bVar2);
  }
 }
 return;
}

/* @@ 0xFFF1EC0A sub_FFF1EC0A | 70B | ghidra | callers(1): sub_FFF1EBB1 */
bool sub_FFF1EC0A(uint param_1)
{
 undefined1 *puVar1;
 bool bVar2;
 undefined1 *puVar3;
 int iVar4;
 undefined1 auStack_10 [5];
 undefined1 local_b;
 undefined4 local_a;
 puVar1 = auStack_10;
 puVar3 = &DAT_0000b5b6;
 for (iVar4 = 5; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = *puVar3;
  puVar1 = puVar1 + 1;
  puVar3 = puVar3 + 1;
 }
 local_b = DAT_0000ab04;
 local_a = DAT_0000aa3f;
 if ((param_1 & 0xff) == 0xff) {
  bVar2 = (DAT_0000aafc & 8) != 0;
 }
 else {
  bVar2 = sub_FFF1AA89((int)auStack_10,param_1 & 0xff);
 }
 return bVar2;
}

/* @@ 0xFFF1EC50 sub_FFF1EC50 | 48B | ghidra | callers(169): sub_FFF0352E, sub_FFF03592, sub_FFF035C6, sub_FFF035FA, sub_FFF03691 */
void sub_FFF1EC50(undefined4 param_1,undefined4 param_2,undefined1 param_3,undefined1 param_4)
{
 DAT_0000065d = param_3;
 DAT_0000065c = DAT_0000ab07;
 DAT_0000aafc = DAT_0000aafc | 0x80;
 DAT_00000660 = param_1;
 DAT_00000664 = param_2;
 _DAT_00000668 = 1;
 DAT_0000066a = param_4;
 DAT_0000da2d._0_1_ = 0;
 return;
}

/* @@ 0xFFF1EC80 sub_FFF1EC80 | 113B | ghidra | callers(5): sub_FFF0BBF7, sub_FFF21A70, sub_FFF4184B, sub_FFF42629, sub_FFF4394F */
void sub_FFF1EC80(char param_1)
{
 int iVar1;
 if ((DAT_0000aafc & 0x80) == 0) {
  return;
 }
 if ((param_1 == '\0') && (DAT_00000668 != '\0')) {
  iVar1 = 1;
  goto LAB_fff1eccf;
 }
 if (DAT_0000066a == '\0') {
LAB_fff1ecc2:
  iVar1 = 2;
 }
 else {
  if (DAT_0000066a != '\x02') {
   iVar1 = 0;
   if (param_1 != '\x02') goto LAB_fff1eccf;
   goto LAB_fff1ecc2;
  }
  iVar1 = 4;
  if (DAT_00000664 == (code *)0x0) {
   iVar1 = 3;
  }
 }
 DAT_0000aafc = DAT_0000aafc & 0x7f;
 if (DAT_0000065c == -1) {
  sub_FFF1D881();
 }
LAB_fff1eccf:
 if (iVar1 == 1) {
  DAT_00000669 = 0;
  return;
 }
 if (iVar1 == 3) {
  (*DAT_00000660)();
  return;
 }
 if (iVar1 == 4) {
  (*DAT_00000664)();
 }
 return;
}

/* @@ 0xFFF1ECF1 sub_FFF1ECF1 | 26B | ghidra | callers(3): sub_FFF3698E, sub_FFF3A24B, sub_FFF423C3 */
undefined4 sub_FFF1ECF1(void)
{
 undefined4 uVar1;
 uVar1 = 0;
 if (((DAT_0000aafc & 0x80) != 0) && (DAT_0000066a != '\x01')) {
  uVar1 = 1;
 }
 return uVar1;
}

/* @@ 0xFFF1ED0B sub_FFF1ED0B | 3B | ghidra | callers(0):  */
undefined4 sub_FFF1ED0B(void)
{
 return 0;
}

/* @@ 0xFFF1ED0E sub_FFF1ED0E | 31B | ghidra | callers(0):  */
undefined4 sub_FFF1ED0E(void)
{
 if (DAT_0000ab08 == '0') {
  sub_FFF1EC50(sub_FFF1ED0B,0,0,1);
 }
 return 2;
}

/* @@ 0xFFF1ED2D sub_FFF1ED2D | 1B | ghidra | callers(0):  */
void sub_FFF1ED2D(void)
{
 return;
}

/* @@ 0xFFF1ED2E sub_FFF1ED2E | 48B | ghidra | callers(1): sub_FFF1EDB0 */
void sub_FFF1ED2E(byte param_1)
{
 if (DAT_0000bf33 == '\0') {
  if ((param_1 & 1) == 0) {
   DAT_0000c0cf = DAT_0000c0cf & 0xfe;
  }
  else {
   DAT_0000c0cf = DAT_0000c0cf | 1;
  }
 }
 else {
  DAT_0000d0f6 = param_1;
 }
 DAT_0000d5ab = DAT_0000d5ab | 0x50;
 return;
}

/* @@ 0xFFF1ED5E sub_FFF1ED5E | 40B | ghidra | callers(4): sub_FFF0B045, sub_FFF1268F, sub_FFF1EDB0, sub_FFF25D0C */
undefined1 sub_FFF1ED5E(void)
{
 undefined1 uVar1;
 if (DAT_0000bf33 == '\0') {
  uVar1 = (DAT_0000c0cf & 1) != 0;
 }
 else {
  uVar1 = DAT_0000d0f6;
 }
 return uVar1;
}

/* @@ 0xFFF1ED86 sub_FFF1ED86 | 42B | ghidra | callers(0):  */
undefined4 sub_FFF1ED86(void)
{
 undefined4 uVar1;
 uVar1 = 1;
 if ((DAT_0000d3be & 0x80) == 0) {
  sub_FFF1EC50(sub_FFF1EDB0,sub_FFF1EDBE,0x7d,0);
 }
 else {
  uVar1 = 2;
 }
 return uVar1;
}

/* @@ 0xFFF1EDB0 sub_FFF1EDB0 | 14B | ghidra | callers(0):  */
undefined4 sub_FFF1EDB0(void)
{
 char cVar1;
 cVar1 = sub_FFF1ED5E();
 sub_FFF1ED2E(cVar1 == '\0');
 return 0;
}

/* @@ 0xFFF1EDBE sub_FFF1EDBE | 42B | ghidra | callers(0):  */
undefined4 sub_FFF1EDBE(void)
{
 int iVar1;
 ushort uVar2;
 undefined4 uVar3;
 iVar1 = sub_FFF24565();
 uVar3 = 4;
 if (iVar1 == 0) {
  uVar2 = 0x1e;
  if (DAT_0000bf33 == '\0') {
   uVar2 = 0x1d;
  }
  sub_FFF3C0ED(uVar2);
 }
 else {
  uVar3 = 2;
 }
 return uVar3;
}

/* @@ 0xFFF1EDE8 sub_FFF1EDE8 | 22B | ghidra | callers(1): sub_FFF1EE4A */
void sub_FFF1EDE8(uint param_1)
{
 if ((param_1 & 1) == 0) {
  DAT_0000c0cf = DAT_0000c0cf & 0xfd;
 }
 else {
  DAT_0000c0cf = DAT_0000c0cf | 2;
 }
 DAT_0000d5ab = DAT_0000d5ab | 0x50;
 return;
}

/* @@ 0xFFF1EDFE sub_FFF1EDFE | 76B | ghidra | callers(0):  */
undefined4 sub_FFF1EDFE(void)
{
 char cVar1;
 cVar1 = sub_FFF0E479(DAT_0000d5eb & 0xf);
 if (((((DAT_0000d3be & 0x80) == 0) && (cVar1 != '\x04')) && (cVar1 != '\x05')) &&
  ((cVar1 != '\x06' && (DAT_0000bf33 == '\0')))) {
  sub_FFF1EC50(sub_FFF1EE4A,sub_FFF1EE5B,0x7d,0);
  return 1;
 }
 return 2;
}

/* @@ 0xFFF1EE4A sub_FFF1EE4A | 17B | ghidra | callers(0):  */
undefined4 sub_FFF1EE4A(void)
{
 sub_FFF1EDE8((uint)((DAT_0000c0cf & 2) == 0));
 return 0;
}

/* @@ 0xFFF1EE5B sub_FFF1EE5B | 25B | ghidra | callers(0):  */
undefined4 sub_FFF1EE5B(void)
{
 int iVar1;
 undefined4 uVar2;
 iVar1 = sub_FFF24565();
 uVar2 = 4;
 if (iVar1 == 0) {
  sub_FFF3C0ED(0x1c);
 }
 else {
  uVar2 = 2;
 }
 return uVar2;
}

/* @@ 0xFFF1EE74 sub_FFF1EE74 | 38B | ghidra | callers(0):  */
undefined4 sub_FFF1EE74(void)
{
 undefined1 uVar1;
 uVar1 = 200;
 if (DAT_0000ab08 != '0') {
  uVar1 = 0x7d;
 }
 sub_FFF1EC50(sub_FFF1EE9A,sub_FFF1EEB5,uVar1,0);
 return 1;
}

/* @@ 0xFFF1EE9A sub_FFF1EE9A | 27B | ghidra | callers(0):  */
undefined4 sub_FFF1EE9A(void)
{
 byte bVar1;
 bVar1 = sub_FFF1AC5E(DAT_0000c2b0,0,3,1);
 sub_FFF359A8(bVar1);
 return 0;
}

/* @@ 0xFFF1EEB5 sub_FFF1EEB5 | 9B | ghidra | callers(0):  */
undefined4 sub_FFF1EEB5(void)
{
 sub_FFF3C0ED(8);
 return 4;
}

/* @@ 0xFFF1EEBE sub_FFF1EEBE | 33B | ghidra | callers(0):  */
undefined4 sub_FFF1EEBE(void)
{
 int iVar1;
 undefined4 uVar2;
 iVar1 = sub_FFF425CF();
 uVar2 = 2;
 if (iVar1 == 0) {
  iVar1 = sub_FFF425F8();
  if (iVar1 == 0) {
   uVar2 = sub_FFF1EF3F();
  }
  else {
   uVar2 = sub_FFF1EEDF();
  }
 }
 return uVar2;
}

/* @@ 0xFFF1EEDF sub_FFF1EEDF | 56B | ghidra | callers(1): sub_FFF1EEBE */
undefined4 sub_FFF1EEDF(void)
{
 int iVar1;
 undefined4 uVar2;
 uVar2 = 1;
 if ((((DAT_0000da92 & 0x10) == 0) || ((DAT_0000da92 & 0x20) != 0)) || ((DAT_0000da92 & 0x40) != 0)
  ) {
  iVar1 = sub_FFF1EF1E();
  if (iVar1 == 2) {
   uVar2 = 2;
  }
 }
 else {
  sub_FFF1EC50(sub_FFF1EF17,sub_FFF1EF1E,0x7d,0);
 }
 return uVar2;
}

/* @@ 0xFFF1EF17 sub_FFF1EF17 | 7B | ghidra | callers(0):  */
undefined4 sub_FFF1EF17(void)
{
 sub_FFF426FB();
 return 0;
}

/* @@ 0xFFF1EF1E sub_FFF1EF1E | 33B | ghidra | callers(1): sub_FFF1EEDF */
undefined4 sub_FFF1EF1E(void)
{
 int iVar1;
 char cVar2;
 iVar1 = sub_FFF0E697();
 if ((iVar1 == 0) && ((cVar2 = sub_FFF1D6DD(), cVar2 != '\x05' || ((DAT_0000d5a8 & 0x80) == 0)))) {
  sub_FFF426A9();
  return 0;
 }
 return 2;
}

/* @@ 0xFFF1EF3F sub_FFF1EF3F | 105B | ghidra | callers(1): sub_FFF1EEBE */
undefined4 sub_FFF1EF3F(void)
{
 bool bVar3;
 undefined4 uVar1;
 code *pcVar2;
 bVar3 = sub_FFF3F694();
 if ((bVar3) || (((DAT_00008912 & 2) == 0 && ((DAT_0000c0d0 & 8) != 0)))) {
  return 2;
 }
 uVar1 = 0;
 if (DAT_0000893a == '\0') {
  pcVar2 = sub_FFF1EFA8;
  if (DAT_00008913 == '\0') {
   sub_FFF05085('\x01');
   pcVar2 = sub_FFF1ED0B;
  }
  sub_FFF1EC50(pcVar2,sub_FFF1EFB1,0x7d,0);
  uVar1 = 1;
 }
 return uVar1;
}

/* @@ 0xFFF1EFA8 sub_FFF1EFA8 | 9B | ghidra | callers(0):  */
undefined4 sub_FFF1EFA8(void)
{
 sub_FFF05085('\0');
 return 0;
}

/* @@ 0xFFF1EFB1 sub_FFF1EFB1 | 33B | ghidra | callers(0):  */
undefined4 sub_FFF1EFB1(void)
{
 int iVar1;
 char cVar2;
 iVar1 = sub_FFF0E697();
 if ((iVar1 == 0) && ((cVar2 = sub_FFF1D6DD(), cVar2 != '\x05' || ((DAT_0000d5a8 & 0x80) == 0)))) {
  sub_FFF42629();
  return 0;
 }
 return 2;
}

/* @@ 0xFFF1EFD2 sub_FFF1EFD2 | 11B | ghidra | callers(0):  */
undefined4 sub_FFF1EFD2(void)
{
 sub_FFF426DA();
 sub_FFF4265D();
 return 1;
}

/* @@ 0xFFF1EFDD sub_FFF1EFDD | 48B | ghidra | callers(0):  */
undefined4 sub_FFF1EFDD(void)
{
 bool bVar1;
 bVar1 = sub_FFF3F6A2();
 if (bVar1) {
  return 2;
 }
 if ((DAT_0000d600 & 0x20) == 0) {
  sub_FFF1EC50(sub_FFF1F00D,sub_FFF1F036,0x7d,0);
 }
 else {
  sub_FFF1F036();
 }
 return 1;
}

/* @@ 0xFFF1F00D sub_FFF1F00D | 41B | ghidra | callers(0):  */
undefined4 sub_FFF1F00D(void)
{
 undefined4 uVar1;
 byte bVar2;
 uVar1 = sub_FFF366FC(DAT_0000d5e9);
 bVar2 = sub_FFF1AC5E(DAT_0000d600 >> 6,0,(byte)uVar1,1);
 sub_FFF366B6(bVar2);
 return 0;
}

/* @@ 0xFFF1F036 sub_FFF1F036 | 24B | ghidra | callers(1): sub_FFF1EFDD */
undefined4 sub_FFF1F036(void)
{
 sub_FFF366E3((DAT_0000d600 & 0x20) != 0 ^ 1);
 return 4;
}

/* @@ 0xFFF1F04E sub_FFF1F04E | 77B | ghidra | callers(0):  */
undefined4 sub_FFF1F04E(void)
{
 undefined1 uVar1;
 if ((DAT_0000d5f1 & 0x80) != 0) {
  if (DAT_0000ab08 == '0') {
   sub_FFF1EC50(sub_FFF1ED0B,0,0,1);
  }
  return 2;
 }
 if (DAT_0000ab08 == '0') {
  uVar1 = 200;
 }
 else {
  uVar1 = 0x7d;
 }
 sub_FFF1EC50(sub_FFF1F09B,sub_FFF1F0CD,uVar1,0);
 return 1;
}

/* @@ 0xFFF1F09B sub_FFF1F09B | 50B | ghidra | callers(0):  */
undefined4 sub_FFF1F09B(void)
{
 char cVar1;
 byte bVar2;
 cVar1 = sub_FFF0E479(DAT_0000d5f2 & 0xf);
 if (((cVar1 != '\x04') && (cVar1 != '\x06')) && (cVar1 != '\x05')) {
  bVar2 = sub_FFF1AC5E(DAT_0000d5ff,0,2,1);
  sub_FFF1F0E6(bVar2);
 }
 return 0;
}

/* @@ 0xFFF1F0CD sub_FFF1F0CD | 25B | ghidra | callers(0):  */
undefined4 sub_FFF1F0CD(void)
{
 if (DAT_0000c0d9 == 10) {
  sub_FFF3BF6F();
 }
 else {
  sub_FFF3C0ED(10);
 }
 return 4;
}

/* @@ 0xFFF1F0E6 sub_FFF1F0E6 | 23B | ghidra | callers(3): sub_FFF086D5, sub_FFF1F09B, sub_FFF235A6 */
void sub_FFF1F0E6(undefined1 param_1)
{
 DAT_0000d5ff = param_1;
 sub_FFF04BFE();
 DAT_0000d5ab = DAT_0000d5ab | 0x50;
 return;
}

/* @@ 0xFFF1F0FD sub_FFF1F0FD | 23B | ghidra | callers(1): sub_FFF1F161 */
void sub_FFF1F0FD(uint param_1)
{
 if ((param_1 & 1) == 0) {
  DAT_0000c0d0 = DAT_0000c0d0 & 0x7f;
 }
 else {
  DAT_0000c0d0 = DAT_0000c0d0 | 0x80;
 }
 DAT_0000d5ab = DAT_0000d5ab | 0x50;
 return;
}

/* @@ 0xFFF1F114 sub_FFF1F114 | 17B | ghidra | callers(2): sub_FFF08865, sub_FFF1F1B1 */
void sub_FFF1F114(undefined1 param_1)
{
 DAT_0000c0d5 = param_1;
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 return;
}

/* @@ 0xFFF1F125 sub_FFF1F125 | 60B | ghidra | callers(0):  */
undefined4 sub_FFF1F125(void)
{
 if ((DAT_0000d5f1 & 0x80) == 0) {
  sub_FFF1EC50(sub_FFF1F161,sub_FFF1F179,200,0);
  DAT_00000668 = 1;
  return 1;
 }
 sub_FFF1EC50(sub_FFF1ED0B,0,0,1);
 return 2;
}

/* @@ 0xFFF1F161 sub_FFF1F161 | 24B | ghidra | callers(0):  */
undefined4 sub_FFF1F161(void)
{
 sub_FFF1F0FD((DAT_0000c0d0 & 0x80) != 0 ^ 1);
 return 0;
}

/* @@ 0xFFF1F179 sub_FFF1F179 | 25B | ghidra | callers(0):  */
undefined4 sub_FFF1F179(void)
{
 int iVar1;
 undefined4 uVar2;
 iVar1 = sub_FFF24565();
 uVar2 = 4;
 if (iVar1 == 0) {
  sub_FFF3C0ED(0x1a);
 }
 else {
  uVar2 = 2;
 }
 return uVar2;
}

/* @@ 0xFFF1F192 sub_FFF1F192 | 31B | ghidra | callers(0):  */
void sub_FFF1F192(void)
{
 sub_FFF1EC50(sub_FFF1F1B1,sub_FFF1F1C9,200,0);
 DAT_00000668 = 1;
 return;
}

/* @@ 0xFFF1F1B1 sub_FFF1F1B1 | 24B | ghidra | callers(0):  */
undefined4 sub_FFF1F1B1(void)
{
 byte bVar1;
 bVar1 = sub_FFF1AC5E(DAT_0000c0d5,0,2,1);
 sub_FFF1F114(bVar1);
 return 0;
}

/* @@ 0xFFF1F1C9 sub_FFF1F1C9 | 25B | ghidra | callers(0):  */
undefined4 sub_FFF1F1C9(void)
{
 int iVar1;
 undefined4 uVar2;
 iVar1 = sub_FFF24565();
 uVar2 = 4;
 if (iVar1 == 0) {
  sub_FFF3C0ED(0x1b);
 }
 else {
  uVar2 = 2;
 }
 return uVar2;
}

/* @@ 0xFFF1F1E2 sub_FFF1F1E2 | 23B | ghidra | callers(1): sub_FFF1F256 */
void sub_FFF1F1E2(uint param_1)
{
 if ((param_1 & 1) == 0) {
  DAT_0000c0d0 = DAT_0000c0d0 & 0xbf;
 }
 else {
  DAT_0000c0d0 = DAT_0000c0d0 | 0x40;
 }
 DAT_0000d5ab = DAT_0000d5ab | 0x50;
 return;
}

/* @@ 0xFFF1F1F9 sub_FFF1F1F9 | 93B | ghidra | callers(0):  */
undefined4 sub_FFF1F1F9(void)
{
 int iVar1;
 undefined1 uVar2;
 undefined4 uVar3;
 iVar1 = sub_FFF1D708();
 uVar3 = 2;
 if ((DAT_0000d3be & 0x80) == 0) {
  if (iVar1 == 0) {
   uVar2 = 200;
   if (DAT_0000ab08 != '0') {
    uVar2 = 0x7d;
   }
   sub_FFF1EC50(sub_FFF1F256,sub_FFF1F26E,uVar2,0);
   uVar3 = 1;
  }
 }
 else if (DAT_0000ab08 == '0') {
  sub_FFF1EC50(sub_FFF1ED0B,0,0,1);
 }
 return uVar3;
}

/* @@ 0xFFF1F256 sub_FFF1F256 | 24B | ghidra | callers(0):  */
undefined4 sub_FFF1F256(void)
{
 sub_FFF1F1E2((DAT_0000c0d0 & 0x40) != 0 ^ 1);
 return 0;
}

/* @@ 0xFFF1F26E sub_FFF1F26E | 27B | ghidra | callers(0):  */
undefined4 sub_FFF1F26E(void)
{
 if (DAT_0000c0d9 == 0x15) {
  sub_FFF3BF6F();
 }
 else {
  sub_FFF3C0ED(0x15);
 }
 return 4;
}

/* @@ 0xFFF1F289 sub_FFF1F289 | 32B | ghidra | callers(2): sub_FFF09A9C, sub_FFF1F2E7 */
void sub_FFF1F289(undefined1 param_1)
{
 *(undefined1 *)((int)&DAT_0000c0d6 + (uint)((DAT_0000c0d0 & 0x40) != 0)) = param_1;
 DAT_0000d5ab = DAT_0000d5ab | 0x50;
 return;
}

/* @@ 0xFFF1F2A9 sub_FFF1F2A9 | 62B | ghidra | callers(0):  */
undefined4 sub_FFF1F2A9(void)
{
 char cVar1;
 undefined1 uVar2;
 undefined4 uVar3;
 cVar1 = sub_FFF1D6DD();
 uVar3 = 2;
 if (cVar1 == '\0') {
  uVar2 = 200;
  if (DAT_0000ab08 != '0') {
   uVar2 = 0x7d;
  }
  sub_FFF1EC50(sub_FFF1ED0B,sub_FFF1F2E7,uVar2,0);
  sub_FFF24EDF(3,100);
  uVar3 = 1;
 }
 return uVar3;
}

/* @@ 0xFFF1F2E7 sub_FFF1F2E7 | 46B | ghidra | callers(0):  */
undefined4 sub_FFF1F2E7(void)
{
 byte bVar1;
 bVar1 = sub_FFF1AC5E(*(char *)((int)&DAT_0000c0d6 + (uint)((DAT_0000c0d0 & 0x40) != 0)),0,2,1);
 sub_FFF1F289(bVar1);
 sub_FFF24EDF(3,0x46);
 return 4;
}

/* @@ 0xFFF1F315 sub_FFF1F315 | 42B | ghidra | callers(0):  */
undefined4 sub_FFF1F315(void)
{
 if ((DAT_0000c0cf & 0x20) == 0) {
  DAT_0000c0cf = DAT_0000c0cf | 0x20;
 }
 else {
  DAT_0000c0cf = DAT_0000c0cf & 0xdf;
 }
 sub_FFF1EC50(sub_FFF1ED0B,0,0,1);
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 return 1;
}

/* @@ 0xFFF1F33F sub_FFF1F33F | 53B | ghidra | callers(2): sub_FFF25C17, sub_FFF37A08 */
undefined4 sub_FFF1F33F(void)
{
 byte bVar1;
 undefined4 uVar2;
 uVar2 = 0;
 if ((((DAT_0000d5f1 & 0x80) == 0) &&
   (bVar1 = sub_FFF0E479(DAT_0000d5f2 & 0xf), (&DAT_fff9b55d)[bVar1] != '\0')) &&
  ((DAT_0000d5f3 & 0x80) == 0)) {
  uVar2 = 1;
 }
 return uVar2;
}

/* @@ 0xFFF1F374 sub_FFF1F374 | 23B | ghidra | callers(1): sub_FFF37DCC */
void sub_FFF1F374(uint param_1)
{
 if ((param_1 & 1) == 0) {
  DAT_0000c0d0 = DAT_0000c0d0 & 0xef;
 }
 else {
  DAT_0000c0d0 = DAT_0000c0d0 | 0x10;
 }
 DAT_0000d5ab = DAT_0000d5ab | 0x50;
 return;
}

/* @@ 0xFFF1F38B sub_FFF1F38B | 30B | ghidra | callers(3): sub_FFF1268F, sub_FFF25C17, sub_FFF37DE7 */
bool sub_FFF1F38B(void)
{
 byte bVar1;
 char cVar2;
 bVar1 = DAT_0000c0d0 & 0x10;
 cVar2 = sub_FFF435AA();
 return cVar2 == '\0' && bVar1 != 0;
}

/* @@ 0xFFF1F3A9 sub_FFF1F3A9 | 53B | ghidra | callers(0):  */
undefined4 sub_FFF1F3A9(void)
{
 char cVar1;
 undefined1 uVar2;
 undefined4 uVar3;
 cVar1 = sub_FFF1D6DD();
 uVar3 = 2;
 if (cVar1 == '\x05') {
  uVar2 = 200;
  if (DAT_0000ab08 != '0') {
   uVar2 = 0x7d;
  }
  sub_FFF1EC50(sub_FFF1F3DE,sub_FFF1F426,uVar2,0);
  uVar3 = 1;
 }
 return uVar3;
}

/* @@ 0xFFF1F3DE sub_FFF1F3DE | 72B | ghidra | callers(0):  */
undefined4 sub_FFF1F3DE(void)
{
 byte bVar1;
 if ((DAT_0000d5a8 & 0x80) == 0) {
  sub_FFF3E934();
  sub_FFF3EA12();
  bVar1 = sub_FFF1AC5E((char)((DAT_0000d5c6 & 0x1f) >> 3),0,2,1);
  DAT_0000d5c6 = DAT_0000d5c6 & 0xe7 | (bVar1 & 3) << 3;
  sub_FFF3EEF8();
 }
 return 0;
}

/* @@ 0xFFF1F426 sub_FFF1F426 | 25B | ghidra | callers(0):  */
undefined4 sub_FFF1F426(void)
{
 if (DAT_0000c0d9 == 0xc) {
  sub_FFF3BF6F();
 }
 else {
  sub_FFF3C0ED(0xc);
 }
 return 4;
}

/* @@ 0xFFF1F43F sub_FFF1F43F | 19B | ghidra | callers(0):  */
undefined4 sub_FFF1F43F(void)
{
 sub_FFF1EC50(sub_FFF1F452,sub_FFF1F452,0x25,0);
 return 1;
}

/* @@ 0xFFF1F452 sub_FFF1F452 | 10B | ghidra | callers(0):  */
undefined4 sub_FFF1F452(void)
{
 sub_FFF3C0ED(0x83);
 return 0;
}

/* @@ 0xFFF1F45C sub_FFF1F45C | 19B | ghidra | callers(0):  */
undefined4 sub_FFF1F45C(void)
{
 sub_FFF1EC50(sub_FFF1F46F,sub_FFF1F46F,0x25,0);
 return 1;
}

/* @@ 0xFFF1F46F sub_FFF1F46F | 10B | ghidra | callers(0):  */
undefined4 sub_FFF1F46F(void)
{
 sub_FFF3C0ED(0x8b);
 return 0;
}

/* @@ 0xFFF1F479 sub_FFF1F479 | 71B | ghidra | callers(0):  */
undefined4 sub_FFF1F479(void)
{
 int iVar1;
 if ((((DAT_0000d3be & 0x80) == 0) && ((DAT_0000d5a8 & 0x80) == 0)) &&
  (iVar1 = sub_FFF565B0(0), iVar1 == 0)) {
  sub_FFF3C0ED(0x8d);
  DAT_0000da37._0_1_ = 0;
  DAT_0000d666 = 0;
  DAT_0000d7c5 = DAT_0000d7c5 | 0xc0;
  return 1;
 }
 return 2;
}

/* @@ 0xFFF1F4C0 sub_FFF1F4C0 | 7B | ghidra | callers(0):  */
undefined4 sub_FFF1F4C0(void)
{
 sub_FFF3BF6F();
 return 4;
}

/* @@ 0xFFF1F4C7 sub_FFF1F4C7 | 272B | ghidra | callers(1): sub_FFF28C7C */
void sub_FFF1F4C7(void)
{
 byte bVar2;
 uint uVar1;
 bool bVar3;
 if ((DAT_0000d7c5 & 0x80) == 0) {
  DAT_0000d7c5 = DAT_0000d7c5 & 0x3f;
  return;
 }
 if (((DAT_0000d7c5 & 0x40) != 0) && (0xf9 < DAT_0000da37._0_1_)) {
  if (DAT_0000bf33 == '\0') {
   uVar1 = sub_FFF56BCE();
  }
  else {
   bVar3 = sub_FFF56BD9();
   uVar1 = (uint)bVar3;
  }
  if (uVar1 == 0) {
   if ((DAT_0000d5a8 & 0x40) == 0) {
    sub_FFF4CB2B('\x01');
   }
   sub_FFF4D82A();
   bVar2 = 3;
  }
  else {
   bVar2 = 2;
  }
  sub_FFF05BD0(bVar2);
  sub_FFF3BF6F();
  DAT_0000d7c5 = DAT_0000d7c5 & 0x3f;
 }
 if ((((DAT_0000b1e0 & 2) != 0) ||
   (((bVar3 = (DAT_0000c0cf & 4) == 0, bVar3 && (DAT_0000c2d8 == '\a')) &&
   ((DAT_0000aa3f._1_1_ & 0x40) != 0)))) ||
  (((bVar3 && (DAT_0000c2d9 == '\a')) && ((DAT_0000aa3f._1_1_ & 0x80) != 0)))) {
  if (((DAT_0000d3be & 0x80) == 0) && ((DAT_0000d5a8 & 0x80) == 0)) {
   return;
  }
 }
 else if ((DAT_0000d7c5 & 0x40) == 0) {
  if (DAT_0000bf33 == '\0') {
   uVar1 = sub_FFF56BCE();
  }
  else {
   bVar3 = sub_FFF56BD9();
   uVar1 = (uint)bVar3;
  }
  if (uVar1 == 0) {
   if ((DAT_0000d5a8 & 0x40) == 0) {
    sub_FFF4CB2B('\x01');
   }
   sub_FFF4D82A();
   bVar2 = 3;
  }
  else {
   bVar2 = 2;
  }
  sub_FFF05BD0(bVar2);
  sub_FFF3BF6F();
 }
 DAT_0000d7c5 = DAT_0000d7c5 & 0x3f;
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 return;
}

/* @@ 0xFFF1F5D7 sub_FFF1F5D7 | 23B | ghidra | callers(3): sub_FFF21A70, sub_FFF4184B, sub_FFF4361A */
void sub_FFF1F5D7(void)
{
 if ((DAT_0000d7c5 & 0x80) != 0) {
  DAT_0000d7c5 = DAT_0000d7c5 & 0x3f;
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
 }
 return;
}

/* @@ 0xFFF1F5EE sub_FFF1F5EE | 28B | ghidra | callers(0):  */
undefined4 sub_FFF1F5EE(void)
{
 undefined4 uVar1;
 sub_FFF56FA5();
 uVar1 = 2;
 if ((DAT_0000d5a8 & 0x80) == 0) {
  sub_FFF56CD2();
  uVar1 = 4;
 }
 return uVar1;
}

/* @@ 0xFFF1F60A sub_FFF1F60A | 93B | ghidra | callers(0):  */
undefined4 sub_FFF1F60A(void)
{
 uint uVar1;
 ushort uVar2;
 char cVar3;
 bool bVar4;
 undefined4 uVar5;
 uVar2 = DAT_0000d061;
 uVar1 = (uint)DAT_0000d061;
 uVar5 = 2;
 if ((((DAT_0000c101 & 0x80) == 0) && (cVar3 = sub_FFF4CB27(), cVar3 != '\x01')) &&
  (bVar4 = sub_FFF58D4D(uVar1), bVar4)) {
  bVar4 = sub_FFF58C82(uVar1);
  sub_FFF58C9A(!bVar4,uVar2);
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
  uVar5 = 1;
 }
 sub_FFF1EC50(sub_FFF1ED0B,0,0,1);
 return uVar5;
}

/* @@ 0xFFF1F667 sub_FFF1F667 | 23B | ghidra | callers(0):  */
undefined4 sub_FFF1F667(void)
{
 sub_FFF1EC50(sub_FFF1ED0B,sub_FFF1F67E,200,0);
 return 1;
}

/* @@ 0xFFF1F67E sub_FFF1F67E | 28B | ghidra | callers(0):  */
undefined4 sub_FFF1F67E(void)
{
 sub_FFF3E934();
 sub_FFF3EA12();
 DAT_0000d5cf = 0;
 sub_FFF3EEF8();
 sub_FFF0F3E5();
 return 3;
}

/* @@ 0xFFF1F69A sub_FFF1F69A | 147B | ghidra | callers(0):  */
undefined4 sub_FFF1F69A(void)
{
 bool bVar1;
 undefined4 uVar2;
 int iVar3;
 undefined1 uVar4;
 bool bVar5;
 bVar5 = DAT_0000ab08 == '0';
 bVar1 = false;
 if (DAT_0000c0d9 == 0x24) {
  uVar2 = sub_FFF22226();
  iVar3 = sub_FFF2A711(uVar2,'\x01');
  if (iVar3 == 0) {
   uVar4 = 0x7d;
   if (bVar5) {
    uVar4 = 200;
   }
   sub_FFF1EC50(sub_FFF1ED0B,sub_FFF1F737,uVar4,0);
  }
  else {
   bVar1 = true;
  }
  sub_FFF14568(1);
 }
 else {
  iVar3 = sub_FFF24565();
  if (iVar3 != 0) goto LAB_fff1f713;
  if (bVar5) {
   sub_FFF1EC50(sub_FFF1F72D,sub_FFF1F72D,0x25,0);
  }
  else {
   sub_FFF1F72D();
  }
 }
 if (!bVar1) {
  return 1;
 }
LAB_fff1f713:
 if (bVar5) {
  sub_FFF1EC50(sub_FFF1ED0B,0,0,1);
 }
 return 2;
}

/* @@ 0xFFF1F72D sub_FFF1F72D | 10B | ghidra | callers(1): sub_FFF1F69A */
undefined4 sub_FFF1F72D(void)
{
 sub_FFF3C0ED(0x24);
 return 0;
}

/* @@ 0xFFF1F737 sub_FFF1F737 | 42B | ghidra | callers(0):  */
undefined4 sub_FFF1F737(void)
{
 undefined4 uVar1;
 int iVar2;
 uVar1 = sub_FFF22226();
 iVar2 = sub_FFF2A711(uVar1,'\0');
 uVar1 = 2;
 if (iVar2 == 0) {
  uVar1 = 3;
  sub_FFF3F175(DAT_0000086b,DAT_0000086a);
 }
 sub_FFF3BF6F();
 return uVar1;
}

/* @@ 0xFFF1F761 sub_FFF1F761 | 68B | ghidra | callers(4): sub_FFF10309, sub_FFF1F7A5, sub_FFF1F7A9, sub_FFF223EC */
undefined4 sub_FFF1F761(uint param_1)
{
 bool bVar1;
 DAT_0000086a = sub_FFF1AC5E(DAT_0000086a,1,0x6d,param_1 & 0xff);
 bVar1 = sub_FFF2AF36((uint)DAT_0000086b,(uint)DAT_0000086a);
 if (!bVar1) {
  sub_FFF2B0FD((uint)DAT_0000086b,(uint)DAT_0000086a);
  sub_FFF28759('\x01');
 }
 sub_FFF14568(1);
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 return 0;
}

/* @@ 0xFFF1F7A5 sub_FFF1F7A5 | 4B | ghidra | callers(0):  */
void sub_FFF1F7A5(void)
{
 sub_FFF1F761(1);
 return;
}

/* @@ 0xFFF1F7A9 sub_FFF1F7A9 | 4B | ghidra | callers(0):  */
void sub_FFF1F7A9(void)
{
 sub_FFF1F761(0);
 return;
}

/* @@ 0xFFF1F7AD sub_FFF1F7AD | 72B | ghidra | callers(0):  */
undefined4 sub_FFF1F7AD(uint param_1)
{
 bool bVar1;
 if (DAT_0000086a < 100) {
  DAT_0000086b = sub_FFF1AC5E(DAT_0000086b,0,4,param_1 & 0xff);
  bVar1 = sub_FFF2AF36((uint)DAT_0000086b,(uint)DAT_0000086a);
  if (!bVar1) {
   sub_FFF2B0FD((uint)DAT_0000086b,(uint)DAT_0000086a);
   sub_FFF28759('\x01');
  }
  sub_FFF14568(1);
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
 }
 return 0;
}

/* @@ 0xFFF1F7F5 sub_FFF1F7F5 | 76B | ghidra | callers(1): sub_FFF1F7F9 */
void sub_FFF1F7F5(void)
{
 sub_FFF1F7AD(1);
 return;
}

/* @@ 0xFFF1F7F9 sub_FFF1F7F9 | 76B | ghidra | callers(0):  */
void sub_FFF1F7F9(void)
{
 sub_FFF1F7AD(0);
 return;
}

/* @@ 0xFFF1F7FD sub_FFF1F7FD | 7B | ghidra | callers(0):  */
undefined4 sub_FFF1F7FD(void)
{
 sub_FFF3BF6F();
 return 2;
}

/* @@ 0xFFF1F804 sub_FFF1F804 | 7B | ghidra | callers(0):  */
undefined4 sub_FFF1F804(void)
{
 sub_FFF11A3B();
 return 4;
}

/* @@ 0xFFF1F80B sub_FFF1F80B | 30B | ghidra | callers(0):  */
undefined4 sub_FFF1F80B(void)
{
 if (DAT_0000c0d9 < 0x25) {
  sub_FFF3C0ED(0x25);
  return 1;
 }
 sub_FFF3C2D6();
 return 4;
}

/* @@ 0xFFF1F829 sub_FFF1F829 | 35B | ghidra | callers(1): sub_FFF1F914 */
undefined4 sub_FFF1F829(short param_1)
{
 short sVar1;
 undefined4 uVar2;
 sVar1 = DAT_00003420;
 if (param_1 != -1) {
  DAT_00003420 = param_1;
 }
 uVar2 = sub_FFF37277();
 DAT_00003420 = sVar1;
 return uVar2;
}

/* @@ 0xFFF1F84C sub_FFF1F84C | 200B | ghidra | callers(0):  */
undefined4 sub_FFF1F84C(char param_1,char param_2)
{
 uint uVar1;
 uint uVar2;
 ushort uVar3;
 uint uVar4;
 int iVar5;
 char cVar6;
 ushort uVar7;
 undefined4 uVar8;
 uVar1 = (uint)DAT_00003420;
 uVar2 = (uint)DAT_00003422;
 uVar4 = sub_FFF3BE25((uint)DAT_0000c0d9);
 uVar3 = DAT_00003420;
 uVar8 = 2;
 if (((param_1 == '\0') || (uVar4 == 0)) ||
  (DAT_00003420 = uVar3, (int)uVar1 >> 2 == (int)uVar2 >> 2)) {
  if ((param_1 == '\0') && (param_2 != '\x02')) {
   if (DAT_000036ad == -1) {
    DAT_00003420 = DAT_00003422 + DAT_0000aafb;
   }
   else {
    sub_FFF2C1DF((ushort)DAT_0000aafb);
   }
  }
  iVar5 = sub_FFF37194();
  if (iVar5 == 0) {
   uVar8 = 2;
  }
  else if (iVar5 == 0xff) {
   uVar8 = 0;
  }
  else {
   uVar7 = 0xffff;
   if (param_2 == '\x01') {
    uVar7 = uVar3;
   }
   sub_FFF372A8((byte)iVar5,uVar7);
   cVar6 = sub_FFF36ECD();
   if ((cVar6 != '\0') && (uVar8 = 4, param_1 != '\0')) {
    uVar8 = 1;
   }
  }
  cVar6 = sub_FFF36ECD();
  if (((cVar6 == '\0') && (uVar4 != 0)) && (DAT_00003420 = uVar3, DAT_000036ad != -1)) {
   sub_FFF2B808();
  }
 }
 return uVar8;
}

/* @@ 0xFFF1F914 sub_FFF1F914 | 42B | ghidra | callers(8): sub_FFF1F93E, sub_FFF1FA91, sub_FFF1FB73, sub_FFF1FC46, sub_FFF1FD54 */
int sub_FFF1F914(undefined4 param_1,undefined4 param_2,short param_3)
{
 int iVar1;
 undefined1 uVar2;
 iVar1 = sub_FFF1F829(param_3);
 if (iVar1 == 0) {
  param_2 = 0;
  uVar2 = 0;
 }
 else {
  uVar2 = 200;
 }
 sub_FFF1EC50(param_1,param_2,uVar2,0);
 return iVar1;
}

/* @@ 0xFFF1F93E sub_FFF1F93E | 90B | ghidra | callers(0):  */
char sub_FFF1F93E(void)
{
 uint uVar1;
 byte bVar2;
 bool bVar5;
 int iVar3;
 code *pcVar4;
 char local_8 [4];
 bVar2 = DAT_0000aafb;
 uVar1 = (uint)DAT_0000aafb;
 bVar5 = sub_FFF2C0D2(uVar1);
 if (bVar5) {
  iVar3 = sub_FFF2C0EB(uVar1,local_8);
  if (iVar3 == 0) {
   pcVar4 = sub_FFF1F998;
  }
  else {
   pcVar4 = sub_FFF1ED0B;
  }
  iVar3 = sub_FFF1F914(pcVar4,sub_FFF1F9A7,DAT_00003422 + (ushort)bVar2);
  if ((iVar3 != 0) && (local_8[0] == '\x02')) {
   local_8[0] = '\x01';
  }
 }
 else {
  sub_FFF1D881();
  local_8[0] = '\0';
 }
 return local_8[0];
}

/* @@ 0xFFF1F998 sub_FFF1F998 | 15B | ghidra | callers(0):  */
undefined4 sub_FFF1F998(void)
{
 sub_FFF2C161((ushort)DAT_0000aafb);
 return 0;
}

/* @@ 0xFFF1F9A7 sub_FFF1F9A7 | 207B | ghidra | callers(0):  */
void sub_FFF1F9A7(void)
{
 sub_FFF1F84C('\0','\0');
 return;
}

/* @@ 0xFFF1F9AE sub_FFF1F9AE | 23B | ghidra | callers(0):  */
undefined4 sub_FFF1F9AE(void)
{
 sub_FFF1EC50(sub_FFF1ED0B,sub_FFF1F9C5,200,0);
 return 1;
}

/* @@ 0xFFF1F9C5 sub_FFF1F9C5 | 207B | ghidra | callers(0):  */
void sub_FFF1F9C5(void)
{
 sub_FFF1F84C('\0','\0');
 return;
}

/* @@ 0xFFF1F9CC sub_FFF1F9CC | 73B | ghidra | callers(0):  */
undefined4 sub_FFF1F9CC(void)
{
 bool bVar2;
 int iVar1;
 undefined4 uVar3;
 bVar2 = sub_FFF2C0D2((uint)DAT_0000aafb);
 if (bVar2) {
  iVar1 = sub_FFF2CDF0((uint)(byte)((char)DAT_00003422 + DAT_0000aafb));
  uVar3 = 1;
  if (iVar1 != 0) {
   uVar3 = 2;
  }
  sub_FFF1EC50(sub_FFF1ED0B,0,0,1);
 }
 else {
  sub_FFF1D881();
  uVar3 = 0;
 }
 return uVar3;
}

/* @@ 0xFFF1FA15 sub_FFF1FA15 | 40B | ghidra | callers(0):  */
undefined4 sub_FFF1FA15(void)
{
 int iVar1;
 iVar1 = sub_FFF2C025('\x01',0,(DAT_0000aafc & 0x40) != 0);
 if ((DAT_0000aafc & 0x40) != 0) {
  return 0;
 }
 if (iVar1 == 0) {
  return 2;
 }
 return 1;
}

/* @@ 0xFFF1FA3D sub_FFF1FA3D | 40B | ghidra | callers(0):  */
undefined4 sub_FFF1FA3D(void)
{
 int iVar1;
 iVar1 = sub_FFF2C025('\x01',1,(DAT_0000aafc & 0x40) != 0);
 if ((DAT_0000aafc & 0x40) != 0) {
  return 0;
 }
 if (iVar1 == 0) {
  return 2;
 }
 return 1;
}

/* @@ 0xFFF1FA65 sub_FFF1FA65 | 23B | ghidra | callers(0):  */
undefined4 sub_FFF1FA65(void)
{
 sub_FFF1EC50(sub_FFF1ED0B,sub_FFF1FA7C,200,0);
 return 1;
}

/* @@ 0xFFF1FA7C sub_FFF1FA7C | 207B | ghidra | callers(0):  */
void sub_FFF1FA7C(void)
{
 sub_FFF1F84C('\0','\0');
 return;
}

/* @@ 0xFFF1FA83 sub_FFF1FA83 | 14B | ghidra | callers(0):  */
undefined4 sub_FFF1FA83(void)
{
 undefined4 uVar1;
 uVar1 = 2;
 if ((DAT_0000aafc & 0x40) != 0) {
  uVar1 = 0;
 }
 return uVar1;
}

/* @@ 0xFFF1FA91 sub_FFF1FA91 | 140B | ghidra | callers(0):  */
undefined4 sub_FFF1FA91(void)
{
 uint uVar1;
 bool bVar3;
 int iVar2;
 uVar1 = (uint)DAT_0000aafb;
 bVar3 = sub_FFF2C0D2(uVar1);
 if (!bVar3) {
  sub_FFF1D881();
  return 0;
 }
 if ((((DAT_0000341e == 0xa8) || (DAT_0000341e == 0xa9)) || (DAT_0000341e == 0xaa)) ||
  (DAT_0000341e == 0xab)) {
  sub_FFF2C9FF(DAT_00003422 + uVar1 & 0xff);
 }
 iVar2 = sub_FFF2C26A((char)DAT_0000341e);
 if (iVar2 == 0) {
  sub_FFF1F914(sub_FFF1FB1D,sub_FFF1FB2C,-1);
 }
 else {
  iVar2 = sub_FFF1F914(sub_FFF1ED0B,sub_FFF1FB2C,-1);
  if (iVar2 == 0) {
   return 2;
  }
 }
 return 1;
}

/* @@ 0xFFF1FB1D sub_FFF1FB1D | 15B | ghidra | callers(0):  */
undefined4 sub_FFF1FB1D(void)
{
 sub_FFF2C291(DAT_0000aafb);
 return 0;
}

/* @@ 0xFFF1FB2C sub_FFF1FB2C | 207B | ghidra | callers(0):  */
void sub_FFF1FB2C(void)
{
 sub_FFF1F84C('\0','\x01');
 return;
}

/* @@ 0xFFF1FB33 sub_FFF1FB33 | 32B | ghidra | callers(0):  */
bool sub_FFF1FB33(void)
{
 sub_FFF2C3FB((ushort)DAT_0000aafb);
 sub_FFF2C2D2(1,1);
 return (DAT_0000aafc & 0x40) == 0;
}

/* @@ 0xFFF1FB53 sub_FFF1FB53 | 32B | ghidra | callers(0):  */
bool sub_FFF1FB53(void)
{
 sub_FFF2C3FB((ushort)DAT_0000aafb);
 sub_FFF2C2D2(0,1);
 return (DAT_0000aafc & 0x40) == 0;
}

/* @@ 0xFFF1FB73 sub_FFF1FB73 | 23B | ghidra | callers(0):  */
undefined4 sub_FFF1FB73(void)
{
 sub_FFF1F914(sub_FFF1FB8A,sub_FFF1FB99,-1);
 return 1;
}

/* @@ 0xFFF1FB8A sub_FFF1FB8A | 15B | ghidra | callers(0):  */
undefined4 sub_FFF1FB8A(void)
{
 sub_FFF2C3FB((ushort)DAT_0000aafb);
 return 0;
}

/* @@ 0xFFF1FB99 sub_FFF1FB99 | 207B | ghidra | callers(0):  */
void sub_FFF1FB99(void)
{
 sub_FFF1F84C('\0','\0');
 return;
}

/* @@ 0xFFF1FBA0 sub_FFF1FBA0 | 43B | ghidra | callers(0):  */
undefined4 sub_FFF1FBA0(void)
{
 int iVar1;
 undefined4 uVar2;
 uVar2 = 0;
 iVar1 = sub_FFF2C42E(DAT_0000341e);
 if (iVar1 != 0) {
  sub_FFF1EC50(sub_FFF1FBCB,sub_FFF1FBCB,0x25,0);
  uVar2 = 3;
 }
 return uVar2;
}

/* @@ 0xFFF1FBCB sub_FFF1FBCB | 7B | ghidra | callers(0):  */
undefined4 sub_FFF1FBCB(void)
{
 sub_FFF2C44B();
 return 0;
}

/* @@ 0xFFF1FBD2 sub_FFF1FBD2 | 30B | ghidra | callers(0):  */
undefined4 sub_FFF1FBD2(void)
{
 int iVar1;
 undefined4 uVar2;
 uVar2 = 4;
 iVar1 = sub_FFF3BDDB(DAT_0000c0d9);
 if (iVar1 != 0) {
  uVar2 = sub_FFF2CA1E();
 }
 return uVar2;
}

/* @@ 0xFFF1FBF0 sub_FFF1FBF0 | 19B | ghidra | callers(0):  */
undefined4 sub_FFF1FBF0(void)
{
 sub_FFF1EC50(sub_FFF1FC03,sub_FFF1FC03,0x25,0);
 return 4;
}

/* @@ 0xFFF1FC03 sub_FFF1FC03 | 22B | ghidra | callers(0):  */
undefined4 sub_FFF1FC03(void)
{
 int iVar1;
 iVar1 = sub_FFF3BDDB(DAT_0000c0d9);
 if (iVar1 != 0) {
  sub_FFF2CA1E();
 }
 return 0;
}

/* @@ 0xFFF1FC19 sub_FFF1FC19 | 23B | ghidra | callers(0):  */
undefined4 sub_FFF1FC19(void)
{
 sub_FFF1EC50(sub_FFF1FC30,sub_FFF1FC3F,200,0);
 return 1;
}

/* @@ 0xFFF1FC30 sub_FFF1FC30 | 15B | ghidra | callers(0):  */
undefined4 sub_FFF1FC30(void)
{
 sub_FFF2C813((uint)DAT_0000aafb);
 return 0;
}

/* @@ 0xFFF1FC3F sub_FFF1FC3F | 207B | ghidra | callers(0):  */
void sub_FFF1FC3F(void)
{
 sub_FFF1F84C('\0','\x02');
 return;
}

/* @@ 0xFFF1FC46 sub_FFF1FC46 | 23B | ghidra | callers(0):  */
undefined4 sub_FFF1FC46(void)
{
 sub_FFF1F914(sub_FFF1ED0B,sub_FFF1FC5D,-1);
 return 1;
}

/* @@ 0xFFF1FC5D sub_FFF1FC5D | 207B | ghidra | callers(0):  */
void sub_FFF1FC5D(void)
{
 sub_FFF1F84C('\0','\0');
 return;
}

/* @@ 0xFFF1FC64 sub_FFF1FC64 | 38B | ghidra | callers(0):  */
bool sub_FFF1FC64(void)
{
 if (((DAT_00011ad8 & 0x80) != 0) && ((DAT_00011ad8 & 0x40) == 0)) {
  sub_FFF28801(0,'\0');
  sub_FFF6BD78();
 }
 return (DAT_0000aafc & 0x40) == 0;
}

/* @@ 0xFFF1FC8A sub_FFF1FC8A | 38B | ghidra | callers(0):  */
bool sub_FFF1FC8A(void)
{
 if (((DAT_00011ad8 & 0x80) != 0) && ((DAT_00011ad8 & 0x40) == 0)) {
  sub_FFF6BCEC();
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
 }
 return (DAT_0000aafc & 0x40) == 0;
}

/* @@ 0xFFF1FCB0 sub_FFF1FCB0 | 88B | ghidra | callers(0):  */
undefined4 sub_FFF1FCB0(void)
{
 undefined4 uVar1;
 uVar1 = 0;
 if ((DAT_00011ad8 & 0x40) != 0) goto LAB_fff1fcf4;
 if (DAT_00001ab9 == '\x01') {
LAB_fff1fce9:
  sub_FFF6BCCA();
 }
 else {
  if (DAT_00001ab9 != '\x03') {
   if ((DAT_00001ab9 != '\x04') || ((DAT_00001ad0 & 8) == 0)) goto LAB_fff1fcee;
   goto LAB_fff1fce9;
  }
  if ((DAT_00001ad0 & 8) != 0) goto LAB_fff1fce9;
LAB_fff1fcee:
  sub_FFF6BCC6();
 }
 uVar1 = 1;
LAB_fff1fcf4:
 sub_FFF1EC50(sub_FFF1ED0B,0,0,1);
 return uVar1;
}

/* @@ 0xFFF1FD08 sub_FFF1FD08 | 38B | ghidra | callers(0):  */
bool sub_FFF1FD08(void)
{
 if (((DAT_00011ad8 & 0x80) != 0) && ((DAT_00011ad8 & 0x40) == 0)) {
  sub_FFF6BD3E();
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
 }
 return (DAT_0000aafc & 0x40) == 0;
}

/* @@ 0xFFF1FD2E sub_FFF1FD2E | 38B | ghidra | callers(0):  */
bool sub_FFF1FD2E(void)
{
 if (((DAT_00011ad8 & 0x80) != 0) && ((DAT_00011ad8 & 0x40) == 0)) {
  sub_FFF28801(0,'\0');
  sub_FFF6BD59();
 }
 return (DAT_0000aafc & 0x40) == 0;
}

/* @@ 0xFFF1FD54 sub_FFF1FD54 | 23B | ghidra | callers(0):  */
undefined4 sub_FFF1FD54(void)
{
 sub_FFF1F914(sub_FFF1ED0B,sub_FFF1FD6B,-1);
 return 1;
}

/* @@ 0xFFF1FD6B sub_FFF1FD6B | 207B | ghidra | callers(0):  */
void sub_FFF1FD6B(void)
{
 sub_FFF1F84C('\0','\0');
 return;
}

/* @@ 0xFFF1FD72 sub_FFF1FD72 | 118B | ghidra | callers(0):  */
undefined4 sub_FFF1FD72(void)
{
 int iVar1;
 char cVar2;
 undefined4 uVar3;
 iVar1 = sub_FFF6BE93();
 uVar3 = 2;
 if (iVar1 == 0) {
  uVar3 = 0;
 }
 else {
  cVar2 = sub_FFF659E5();
  if (cVar2 == '\0') {
   if ((((DAT_00011a24 == '\x03') || (DAT_00011a24 == '\x04')) && (DAT_00011ad7 == '\0')) &&
    (((DAT_00011ad6 == '\0' && (iVar1 = sub_FFF63129(), iVar1 < 1)) && (DAT_00001ab8 == '\0')))
    ) {
    sub_FFF1EC50(sub_FFF1FDE8,sub_FFF1FDE8,0x25,0);
    uVar3 = 1;
   }
  }
  else {
   sub_FFF10FAE(0x3e,'\x01',0);
  }
 }
 return uVar3;
}

/* @@ 0xFFF1FDE8 sub_FFF1FDE8 | 11B | ghidra | callers(0):  */
undefined4 sub_FFF1FDE8(void)
{
 sub_FFF6BF5C();
 sub_FFF65F8D();
 return 0;
}

/* @@ 0xFFF1FDF3 sub_FFF1FDF3 | 67B | ghidra | callers(0):  */
undefined4 sub_FFF1FDF3(void)
{
 int iVar1;
 iVar1 = sub_FFF6BE93();
 if (iVar1 == 0) {
  sub_FFF1EC50(sub_FFF1ED0B,0,0,1);
  return 0;
 }
 if (iVar1 == 1) {
  sub_FFF1EC50(sub_FFF1FE36,sub_FFF1FE36,0x25,0);
  return 1;
 }
 sub_FFF1EC50(sub_FFF1ED0B,0,0,1);
 return 2;
}

/* @@ 0xFFF1FE36 sub_FFF1FE36 | 88B | ghidra | callers(0):  | strings: C:\IC-7100\VoiceTx\voicetx1.wav */
undefined4 sub_FFF1FE36(void)
{
 int iVar1;
 char *pcVar2;
 undefined *puVar3;
 uint in_stack_fffffff8;
 iVar1 = sub_FFF6BEAA();
 if (iVar1 == 0) {
  if (DAT_0000c0d9 == 0x38) {
   pcVar2 = "C:\\IC-7100\\VoiceTx\\voicetx1.wav" + (uint)DAT_00011c46 * 0x20;
   puVar3 = &DAT_00015f90;
  }
  else {
   pcVar2 = "C:\\IC-7100\\Reply\\reply.wav";
   puVar3 = &DAT_00002710;
  }
  sub_FFF65FF8(pcVar2,0,0,1,in_stack_fffffff8 & 0xffffff,puVar3);
 }
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 return 0;
}

/* @@ 0xFFF1FE8E sub_FFF1FE8E | 23B | ghidra | callers(0):  */
undefined4 sub_FFF1FE8E(void)
{
 sub_FFF6BEEC();
 sub_FFF1EC50(sub_FFF1FEA5,sub_FFF1FEA5,0x25,1);
 return 1;
}

/* @@ 0xFFF1FEA5 sub_FFF1FEA5 | 3B | ghidra | callers(0):  */
undefined4 sub_FFF1FEA5(void)
{
 return 0;
}

/* @@ 0xFFF1FEA8 sub_FFF1FEA8 | 19B | ghidra | callers(0):  */
undefined4 sub_FFF1FEA8(void)
{
 sub_FFF1EC50(sub_FFF1FEBB,sub_FFF1FEBB,0x25,0);
 return 4;
}

/* @@ 0xFFF1FEBB sub_FFF1FEBB | 7B | ghidra | callers(0):  */
undefined4 sub_FFF1FEBB(void)
{
 sub_FFF3BF6F();
 return 0;
}

/* @@ 0xFFF1FEC2 sub_FFF1FEC2 | 45B | ghidra | callers(0):  */
undefined4 sub_FFF1FEC2(void)
{
 code *pcVar1;
 undefined4 uVar2;
 if (DAT_0000af88 == '\0') {
  uVar2 = 1;
  pcVar1 = sub_FFF1FF03;
 }
 else {
  uVar2 = 4;
  pcVar1 = sub_FFF1FEEF;
 }
 sub_FFF1EC50(pcVar1,pcVar1,0x25,0);
 return uVar2;
}

/* @@ 0xFFF1FEEF sub_FFF1FEEF | 20B | ghidra | callers(0):  */
undefined4 sub_FFF1FEEF(void)
{
 DAT_0000af88 = 0;
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 return 0;
}

/* @@ 0xFFF1FF03 sub_FFF1FF03 | 20B | ghidra | callers(0):  */
undefined4 sub_FFF1FF03(void)
{
 DAT_0000af88 = 1;
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 return 0;
}

/* @@ 0xFFF1FF17 sub_FFF1FF17 | 15B | ghidra | callers(0):  */
bool sub_FFF1FF17(void)
{
 sub_FFF1FF26();
 return (DAT_0000aafc & 0x40) == 0;
}

/* @@ 0xFFF1FF26 sub_FFF1FF26 | 30B | ghidra | callers(1): sub_FFF1FF17 */
undefined4 sub_FFF1FF26(void)
{
 if (DAT_0000c111 != -1) {
  DAT_0000c111 = DAT_0000c111 + '\x01';
  DAT_0000d5ab = DAT_0000d5ab | 0x50;
 }
 return 0;
}

/* @@ 0xFFF1FF44 sub_FFF1FF44 | 15B | ghidra | callers(0):  */
bool sub_FFF1FF44(void)
{
 sub_FFF1FF53();
 return (DAT_0000aafc & 0x40) == 0;
}

/* @@ 0xFFF1FF53 sub_FFF1FF53 | 29B | ghidra | callers(1): sub_FFF1FF44 */
undefined4 sub_FFF1FF53(void)
{
 if (DAT_0000c111 != '\0') {
  DAT_0000c111 = DAT_0000c111 + -1;
  DAT_0000d5ab = DAT_0000d5ab | 0x50;
 }
 return 0;
}

/* @@ 0xFFF1FF70 sub_FFF1FF70 | 3B | ghidra | callers(0):  */
undefined4 sub_FFF1FF70(void)
{
 return 0;
}

/* @@ 0xFFF1FF73 sub_FFF1FF73 | 19B | ghidra | callers(0):  */
undefined4 sub_FFF1FF73(void)
{
 sub_FFF1EC50(sub_FFF1FF86,sub_FFF1FF86,0x25,0);
 return 4;
}

/* @@ 0xFFF1FF86 sub_FFF1FF86 | 11B | ghidra | callers(0):  */
void sub_FFF1FF86(void)
{
 DAT_0000af88 = 0;
 return;
}

/* @@ 0xFFF1FF91 sub_FFF1FF91 | 34B | ghidra | callers(0):  */
undefined4 sub_FFF1FF91(void)
{
 int iVar1;
 undefined4 uVar2;
 iVar1 = sub_FFF1F914(sub_FFF1FFB3,sub_FFF1FFC4,-1);
 uVar2 = 1;
 if (iVar1 == 0) {
  uVar2 = 2;
 }
 return uVar2;
}

/* @@ 0xFFF1FFB3 sub_FFF1FFB3 | 17B | ghidra | callers(0):  */
undefined4 sub_FFF1FFB3(void)
{
 char cVar1;
 cVar1 = sub_FFF59FB1();
 if (cVar1 != '\0') {
  sub_FFF3C0ED(0x8c);
 }
 return 0;
}

/* @@ 0xFFF1FFC4 sub_FFF1FFC4 | 207B | ghidra | callers(0):  */
void sub_FFF1FFC4(void)
{
 sub_FFF1F84C('\0','\0');
 return;
}

/* @@ 0xFFF1FFCB sub_FFF1FFCB | 38B | ghidra | callers(0):  */
undefined4 sub_FFF1FFCB(void)
{
 int iVar1;
 iVar1 = sub_FFF4B361(1);
 if ((DAT_0000aafc & 0x40) != 0) {
  return 0;
 }
 if (iVar1 == 0) {
  return 2;
 }
 return 1;
}

/* @@ 0xFFF1FFF1 sub_FFF1FFF1 | 38B | ghidra | callers(0):  */
undefined4 sub_FFF1FFF1(void)
{
 int iVar1;
 iVar1 = sub_FFF4B361(0);
 if ((DAT_0000aafc & 0x40) != 0) {
  return 0;
 }
 if (iVar1 == 0) {
  return 2;
 }
 return 1;
}

/* @@ 0xFFF20017 sub_FFF20017 | 47B | ghidra | callers(0):  */
undefined4 sub_FFF20017(void)
{
 int iVar1;
 undefined4 uVar2;
 iVar1 = sub_FFF4B45C();
 sub_FFF1EC50(sub_FFF20046,sub_FFF20066,200,0);
 uVar2 = 1;
 if (iVar1 - 1U == (uint)DAT_0000d61c) {
  uVar2 = 4;
 }
 return uVar2;
}

/* @@ 0xFFF20046 sub_FFF20046 | 32B | ghidra | callers(0):  */
undefined4 sub_FFF20046(void)
{
 int iVar1;
 iVar1 = sub_FFF4B45C();
 if (iVar1 - 1U == (uint)DAT_0000d61c) {
  sub_FFF3BF6F();
 }
 else {
  sub_FFF4B3A5(1);
 }
 return 0;
}

/* @@ 0xFFF20066 sub_FFF20066 | 207B | ghidra | callers(0):  */
void sub_FFF20066(void)
{
 sub_FFF1F84C('\0','\0');
 return;
}

/* @@ 0xFFF2006D sub_FFF2006D | 38B | ghidra | callers(0):  */
undefined4 sub_FFF2006D(void)
{
 bool bVar1;
 bVar1 = sub_FFF4B3A5(1);
 if ((DAT_0000aafc & 0x40) != 0) {
  return 0;
 }
 if (bVar1) {
  return 1;
 }
 return 2;
}

/* @@ 0xFFF20093 sub_FFF20093 | 38B | ghidra | callers(0):  */
undefined4 sub_FFF20093(void)
{
 bool bVar1;
 bVar1 = sub_FFF4B3A5(0);
 if ((DAT_0000aafc & 0x40) != 0) {
  return 0;
 }
 if (bVar1) {
  return 1;
 }
 return 2;
}

/* @@ 0xFFF200B9 sub_FFF200B9 | 36B | ghidra | callers(0):  */
undefined4 sub_FFF200B9(void)
{
 if (DAT_0000ab08 == '0') {
  sub_FFF1EC50(sub_FFF200DD,sub_FFF200DD,0x25,0);
 }
 else {
  sub_FFF200DD();
 }
 return 1;
}

/* @@ 0xFFF200DD sub_FFF200DD | 19B | ghidra | callers(1): sub_FFF200B9 */
undefined4 sub_FFF200DD(void)
{
 sub_FFF10F6D(0xb,sub_FFF200F0,0,0);
 return 0;
}

/* @@ 0xFFF200F0 sub_FFF200F0 | 17B | ghidra | callers(0):  */
undefined4 sub_FFF200F0(undefined1 *param_1)
{
 *param_1 = 4;
 sub_FFF3C300(0xa9);
 sub_FFF3BF6F();
 return 2;
}

/* @@ 0xFFF20101 sub_FFF20101 | 36B | ghidra | callers(0):  */
undefined4 sub_FFF20101(void)
{
 if (DAT_0000ab08 == '0') {
  sub_FFF1EC50(sub_FFF20125,sub_FFF20125,0x25,0);
 }
 else {
  sub_FFF20125();
 }
 return 1;
}

/* @@ 0xFFF20125 sub_FFF20125 | 19B | ghidra | callers(1): sub_FFF20101 */
undefined4 sub_FFF20125(void)
{
 sub_FFF10F6D(0xb,sub_FFF20138,0,0);
 return 0;
}

/* @@ 0xFFF20138 sub_FFF20138 | 10B | ghidra | callers(0):  */
undefined4 sub_FFF20138(undefined1 *param_1)
{
 *param_1 = 4;
 sub_FFF3BF6F();
 return 2;
}

/* @@ 0xFFF20142 sub_FFF20142 | 36B | ghidra | callers(0):  */
undefined4 sub_FFF20142(void)
{
 if (DAT_0000ab08 == '0') {
  sub_FFF1EC50(sub_FFF20166,sub_FFF20166,0x25,0);
 }
 else {
  sub_FFF20166();
 }
 return 1;
}

/* @@ 0xFFF20166 sub_FFF20166 | 19B | ghidra | callers(1): sub_FFF20142 */
undefined4 sub_FFF20166(void)
{
 sub_FFF10F6D(0xb,sub_FFF5572C,0,0);
 return 0;
}

/* @@ 0xFFF20179 sub_FFF20179 | 92B | ghidra | callers(0):  */
undefined4 sub_FFF20179(void)
{
 bool bVar1;
 if ((((DAT_0000d5a8 & 0x80) == 0) && ((DAT_0000d5a8 & 0x40) == 0)) &&
  (bVar1 = sub_FFF5A82B(), !bVar1)) {
  if ((DAT_0000c101 & 0x80) == 0) {
   sub_FFF4CB5E(1);
  }
  else if (DAT_0000c3f1 == '\0') {
   sub_FFF39EE5();
  }
  else {
   DAT_0000c106 = 1;
   DAT_0000d5c0 = 1;
  }
 }
 return 0;
}

/* @@ 0xFFF2017C sub_FFF2017C | 89B | ghidra | callers(0):  */
undefined4 sub_FFF2017C(void)
{
 bool bVar1;
 if ((((DAT_0000d5a8 & 0x80) == 0) && ((DAT_0000d5a8 & 0x40) == 0)) &&
  (bVar1 = sub_FFF5A82B(), !bVar1)) {
  if ((DAT_0000c101 & 0x80) == 0) {
   sub_FFF4CB5E(0);
  }
  else if (DAT_0000c3f1 == '\0') {
   sub_FFF39EE5();
  }
  else {
   DAT_0000c106 = 0;
   DAT_0000d5c0 = 1;
  }
 }
 return 0;
}

/* @@ 0xFFF201D5 sub_FFF201D5 | 92B | ghidra | callers(0):  */
undefined4 sub_FFF201D5(void)
{
 bool bVar1;
 if ((((DAT_0000d5a8 & 0x80) == 0) && ((DAT_0000d5a8 & 0x40) == 0)) &&
  (bVar1 = sub_FFF5A82B(), !bVar1)) {
  if ((DAT_0000c101 & 0x80) == 0) {
   sub_FFF4CBF0(1);
  }
  else if (DAT_0000c3f1 == '\0') {
   sub_FFF39EE5();
  }
  else {
   DAT_0000c106 = 1;
   DAT_0000d5c0 = 1;
  }
 }
 return 0;
}

/* @@ 0xFFF201D8 sub_FFF201D8 | 89B | ghidra | callers(0):  */
undefined4 sub_FFF201D8(void)
{
 bool bVar1;
 if ((((DAT_0000d5a8 & 0x80) == 0) && ((DAT_0000d5a8 & 0x40) == 0)) &&
  (bVar1 = sub_FFF5A82B(), !bVar1)) {
  if ((DAT_0000c101 & 0x80) == 0) {
   sub_FFF4CBF0(0);
  }
  else if (DAT_0000c3f1 == '\0') {
   sub_FFF39EE5();
  }
  else {
   DAT_0000c106 = 0;
   DAT_0000d5c0 = 1;
  }
 }
 return 0;
}

/* @@ 0xFFF20231 sub_FFF20231 | 60B | ghidra | callers(1): sub_FFF203EA */
undefined4 sub_FFF20231(void)
{
 bool bVar1;
 undefined4 uVar2;
 bVar1 = sub_FFF5A82B();
 uVar2 = 1;
 if ((DAT_0000d5a8 & 0x40) == 0) {
  if ((DAT_0000d5a8 & 0x80) == 0) {
   if (bVar1) {
    sub_FFF56CD2();
    return 4;
   }
  }
  else if (bVar1) goto LAB_fff20256;
  sub_FFF4CB2B('\x01');
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
 }
 else {
LAB_fff20256:
  uVar2 = 2;
 }
 return uVar2;
}

/* @@ 0xFFF2026D sub_FFF2026D | 60B | ghidra | callers(1): sub_FFF203EA */
undefined4 sub_FFF2026D(void)
{
 bool bVar1;
 undefined4 uVar2;
 bVar1 = sub_FFF5A82B();
 uVar2 = 1;
 if ((DAT_0000d5a8 & 0x40) == 0) {
  if ((DAT_0000d5a8 & 0x80) == 0) {
   if (bVar1) {
    sub_FFF56CD2();
    return 4;
   }
  }
  else if (bVar1) goto LAB_fff20292;
  sub_FFF4CB2B('\0');
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
 }
 else {
LAB_fff20292:
  uVar2 = 2;
 }
 return uVar2;
}

/* @@ 0xFFF202A9 sub_FFF202A9 | 125B | ghidra | callers(0):  */
undefined4 sub_FFF202A9(void)
{
 bool bVar1;
 bool bVar2;
 bool bVar4;
 char cVar5;
 code *pcVar3;
 undefined4 uVar6;
 bVar2 = false;
 uVar6 = 1;
 bVar1 = false;
 if (((DAT_0000d5a8 & 0x40) == 0) &&
  ((((DAT_0000d5a8 & 0x80) == 0 || (bVar4 = sub_FFF5A82B(), !bVar4)) &&
   (bVar2 = true, (DAT_0000d5a8 & 0x80) == 0)))) {
  bVar1 = true;
 }
 cVar5 = sub_FFF4CB27();
 if (cVar5 == '\x01') {
  if (bVar2) {
   sub_FFF4CB2B('\x01');
   DAT_0000d5ab = DAT_0000d5ab | 0x10;
  }
  pcVar3 = sub_FFF1ED0B;
  if (bVar1) {
   pcVar3 = sub_FFF20326;
  }
  sub_FFF1EC50(pcVar3,sub_FFF20330,200,0);
 }
 else if (bVar2) {
  sub_FFF4CB2B('\x01');
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
 }
 else {
  uVar6 = 2;
 }
 return uVar6;
}

/* @@ 0xFFF20326 sub_FFF20326 | 10B | ghidra | callers(0):  */
undefined4 sub_FFF20326(void)
{
 sub_FFF3C0ED(0x97);
 return 0;
}

/* @@ 0xFFF20330 sub_FFF20330 | 207B | ghidra | callers(0):  */
void sub_FFF20330(void)
{
 sub_FFF1F84C('\0','\0');
 return;
}

/* @@ 0xFFF20337 sub_FFF20337 | 162B | ghidra | callers(0):  */
undefined4 sub_FFF20337(void)
{
 bool bVar1;
 bool bVar2;
 bool bVar3;
 bool bVar5;
 char cVar6;
 code *pcVar4;
 bVar3 = false;
 bVar5 = sub_FFF5A82B();
 bVar2 = false;
 bVar1 = false;
 if (((DAT_0000d5a8 & 0x40) == 0) &&
  ((((DAT_0000d5a8 & 0x80) == 0 || (!bVar5)) && (bVar3 = true, (DAT_0000d5a8 & 0x80) == 0)))) {
  bVar2 = true;
  bVar1 = true;
 }
 if (bVar5) {
  if (bVar1) {
   sub_FFF56CD2();
   return 4;
  }
  cVar6 = sub_FFF4CB27();
  if (cVar6 == '\0') {
   pcVar4 = sub_FFF1ED0B;
   goto LAB_fff203b5;
  }
 }
 else {
  cVar6 = sub_FFF4CB27();
  if (cVar6 == '\0') {
   if (bVar3) {
    sub_FFF4CB2B('\0');
    DAT_0000d5ab = DAT_0000d5ab | 0x10;
   }
   pcVar4 = sub_FFF1ED0B;
   if (bVar2) {
    pcVar4 = sub_FFF203D9;
   }
LAB_fff203b5:
   sub_FFF1EC50(pcVar4,sub_FFF203E3,200,0);
   return 1;
  }
  if (bVar3) {
   sub_FFF4CB2B('\0');
   DAT_0000d5ab = DAT_0000d5ab | 0x10;
   return 1;
  }
 }
 return 2;
}

/* @@ 0xFFF203D9 sub_FFF203D9 | 10B | ghidra | callers(0):  */
undefined4 sub_FFF203D9(void)
{
 sub_FFF3C0ED(0x9c);
 return 0;
}

/* @@ 0xFFF203E3 sub_FFF203E3 | 207B | ghidra | callers(0):  */
void sub_FFF203E3(void)
{
 sub_FFF1F84C('\0','\0');
 return;
}

/* @@ 0xFFF203EA sub_FFF203EA | 35B | ghidra | callers(0):  */
undefined4 sub_FFF203EA(void)
{
 char cVar1;
 undefined4 uVar2;
 uVar2 = 2;
 if (DAT_0000bf33 != '\0') {
  cVar1 = sub_FFF4CB27();
  if (cVar1 == '\x01') {
   uVar2 = sub_FFF2026D();
  }
  else {
   uVar2 = sub_FFF20231();
  }
 }
 return uVar2;
}

/* @@ 0xFFF2040D sub_FFF2040D | 36B | ghidra | callers(0):  */
undefined4 sub_FFF2040D(void)
{
 if (DAT_0000ab08 == '0') {
  sub_FFF1EC50(sub_FFF20431,sub_FFF20431,0x25,0);
 }
 else {
  sub_FFF20431();
 }
 return 1;
}

/* @@ 0xFFF20431 sub_FFF20431 | 19B | ghidra | callers(1): sub_FFF2040D */
undefined4 sub_FFF20431(void)
{
 sub_FFF10F6D(0xb,sub_FFF20444,0,0);
 return 0;
}

/* @@ 0xFFF20444 sub_FFF20444 | 13B | ghidra | callers(0):  */
undefined4 sub_FFF20444(undefined1 *param_1)
{
 *param_1 = 4;
 sub_FFF3C300(0xaa);
 return 2;
}

/* @@ 0xFFF20451 sub_FFF20451 | 50B | ghidra | callers(0):  */
undefined4 sub_FFF20451(void)
{
 int iVar1;
 undefined4 uVar2;
 uVar2 = 1;
 if (DAT_0000c0d9 == 0x78) {
  uVar2 = 0;
 }
 else {
  iVar1 = sub_FFF1F914(sub_FFF1ED0B,sub_FFF20483,-1);
  if (iVar1 == 0) {
   uVar2 = 2;
  }
 }
 return uVar2;
}

/* @@ 0xFFF20483 sub_FFF20483 | 207B | ghidra | callers(0):  */
void sub_FFF20483(void)
{
 sub_FFF1F84C('\0','\0');
 return;
}

/* @@ 0xFFF2048A sub_FFF2048A | 62B | ghidra | callers(0):  */
undefined4 sub_FFF2048A(void)
{
 bool bVar1;
 undefined4 uVar2;
 uVar2 = 2;
 if ((DAT_0000c0d9 != 0x78) && (bVar1 = sub_FFF2CE24(0), bVar1)) {
  uVar2 = 1;
 }
 if ((DAT_0000aafc & 0x40) != 0) {
  uVar2 = 0;
 }
 return uVar2;
}

/* @@ 0xFFF2048D sub_FFF2048D | 59B | ghidra | callers(0):  */
undefined4 sub_FFF2048D(void)
{
 bool bVar1;
 undefined4 uVar2;
 uVar2 = 2;
 if ((DAT_0000c0d9 != 0x78) && (bVar1 = sub_FFF2CE24(1), bVar1)) {
  uVar2 = 1;
 }
 if ((DAT_0000aafc & 0x40) != 0) {
  uVar2 = 0;
 }
 return uVar2;
}

/* @@ 0xFFF204C8 sub_FFF204C8 | 18B | ghidra | callers(1): sub_FFF1C774 */
void sub_FFF204C8(void)
{
 undefined1 *puVar1;
 undefined1 *puVar2;
 int iVar3;
 puVar2 = &DAT_fff9b564;
 puVar1 = &DAT_0000c115;
 for (iVar3 = 0x2d; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = puVar2 + 1;
 }
 return;
}

/* @@ 0xFFF204DA sub_FFF204DA | 41B | ghidra | callers(2): sub_FFF20503, sub_FFF205B8 */
undefined1 sub_FFF204DA(char param_1)
{
 undefined1 uVar1;
 if (param_1 == '\x01') {
  uVar1 = DAT_0000d5e5;
 }
 else if (param_1 == '\x02') {
  uVar1 = DAT_0000d5e6;
 }
 else {
  uVar1 = DAT_0000d5e7;
 }
 return uVar1;
}

/* @@ 0xFFF20503 sub_FFF20503 | 47B | ghidra | callers(1): sub_FFF07938 */
undefined1 sub_FFF20503(uint param_1,char param_2,char param_3)
{
 byte bVar1;
 char cVar2;
 bVar1 = sub_FFF204DA(param_3);
 bVar1 = (&DAT_fff873d4)[(uint)bVar1 * 0x10];
 cVar2 = sub_FFF0E487(param_1 & 0xff,param_2);
 return (&DAT_fff9b564)[(int)cVar2 + (uint)bVar1 * 8];
}

/* @@ 0xFFF20532 sub_FFF20532 | 53B | ghidra | callers(2): sub_FFF099E7, sub_FFF2076D */
char sub_FFF20532(uint param_1,char param_2)
{
 byte bVar1;
 char cVar2;
 bVar1 = (&DAT_fff873d4)[(uint)DAT_0000d5e7 * 0x10];
 cVar2 = sub_FFF0E487(param_1 & 0xff,param_2);
 bVar1 = (&DAT_0000c115)[(uint)bVar1 * 8 + (int)cVar2];
 return (2 < bVar1) * '\x02' + (2 >= bVar1) * bVar1;
}

/* @@ 0xFFF20567 sub_FFF20567 | 51B | ghidra | callers(1): sub_FFF2076D */
undefined1 sub_FFF20567(uint param_1)
{
 uint uVar1;
 undefined1 uVar2;
 uVar1 = (uint)*(byte *)((int)&PTR_DAT_fff9b5b4 + (param_1 & 0xff));
 uVar2 = 0;
 if (uVar1 != 0xff) {
  uVar2 = (&DAT_0000c136)[(uint)(byte)(&DAT_fff873d4)[(uint)DAT_0000d5e7 * 0x10] * 4 + uVar1];
 }
 return uVar2;
}

/* @@ 0xFFF2059A sub_FFF2059A | 19B | ghidra | callers(0):  */
undefined4 sub_FFF2059A(void)
{
 sub_FFF1EC50(sub_FFF205AD,sub_FFF205AD,0x25,0);
 return 1;
}

/* @@ 0xFFF205AD sub_FFF205AD | 9B | ghidra | callers(0):  */
undefined4 sub_FFF205AD(void)
{
 sub_FFF3C0ED(3);
 return 0;
}

/* @@ 0xFFF205B6 sub_FFF205B6 | 2B | ghidra | callers(4): sub_FFF099E7, sub_FFF2076D, sub_FFF20979, sub_FFF20C2A */
void sub_FFF205B6(void)
{
 uint uVar1;
 byte bVar4;
 uint uVar2;
 byte bVar5;
 uint uVar3;
 char cVar6;
 if ((DAT_0000d3be & 0x80) == 0) {
  bVar4 = sub_FFF204DA('\0');
  uVar1 = (uint)(byte)(&DAT_fff873d4)[(uint)bVar4 * 0x10];
  uVar2 = DAT_0000d5c5 & 0xf;
  bVar5 = sub_FFF0E479(uVar2);
  bVar4 = DAT_0000d5c5;
  uVar3 = (uint)bVar5;
  cVar6 = sub_FFF0E487(uVar2,(DAT_0000d5c6 & 0x80) != 0);
  (&DAT_0000c115)[uVar1 * 8 + (int)cVar6] = bVar4 >> 4;
  if (DAT_0000bf33 != '\0') {
   DAT_0000d0fb = DAT_0000d5c5 >> 4;
  }
  if ((uVar3 == 1) || (uVar3 == 2)) {
   *(bool *)(uVar1 * 2 + uVar3 + 0xc12c) = uVar2 != (byte)(&LAB_fff9b5ad)[uVar3];
  }
  if (*(byte *)((int)&PTR_DAT_fff9b5b4 + uVar2) != 0xff) {
   (&DAT_0000c136)[uVar1 * 4 + (uint)*(byte *)((int)&PTR_DAT_fff9b5b4 + uVar2)] =
     (DAT_0000d5c6 & 0x80) != 0;
  }
 }
 return;
}

/* @@ 0xFFF205B8 sub_FFF205B8 | 181B | ghidra | callers(1): sub_FFF07938 */
void sub_FFF205B8(char param_1)
{
 uint uVar1;
 byte bVar4;
 uint uVar2;
 byte bVar5;
 uint uVar3;
 char cVar6;
 if ((DAT_0000d3be & 0x80) == 0) {
  bVar4 = sub_FFF204DA(param_1);
  uVar1 = (uint)(byte)(&DAT_fff873d4)[(uint)bVar4 * 0x10];
  uVar2 = DAT_0000d5c5 & 0xf;
  bVar5 = sub_FFF0E479(uVar2);
  bVar4 = DAT_0000d5c5;
  uVar3 = (uint)bVar5;
  cVar6 = sub_FFF0E487(uVar2,(DAT_0000d5c6 & 0x80) != 0);
  (&DAT_0000c115)[uVar1 * 8 + (int)cVar6] = bVar4 >> 4;
  if (DAT_0000bf33 != '\0') {
   DAT_0000d0fb = DAT_0000d5c5 >> 4;
  }
  if ((uVar3 == 1) || (uVar3 == 2)) {
   *(bool *)(uVar1 * 2 + uVar3 + 0xc12c) = uVar2 != (byte)(&LAB_fff9b5ad)[uVar3];
  }
  if (*(byte *)((int)&PTR_DAT_fff9b5b4 + uVar2) != 0xff) {
   (&DAT_0000c136)[uVar1 * 4 + (uint)*(byte *)((int)&PTR_DAT_fff9b5b4 + uVar2)] =
     (DAT_0000d5c6 & 0x80) != 0;
  }
 }
 return;
}

/* @@ 0xFFF2066D sub_FFF2066D | 139B | ghidra | callers(0):  */
undefined4 sub_FFF2066D(void)
{
 byte bVar1;
 undefined4 uVar2;
 bVar1 = *(byte *)((int)&PTR_DAT_fff9b591 + (uint)DAT_0000aafb);
 sub_FFF3E934();
 sub_FFF3EA12();
 if ((((DAT_0000d3be & 0x80) == 0) &&
   ((((DAT_0000d5c5 & 0xf) != 8 || ((DAT_0000d5a8 & 0x80) == 0)) && (DAT_0000bf33 == '\0')))) &&
  ((bVar1 != 6 || (DAT_0000e9df != '\0')))) {
  sub_FFF2076D((uint)bVar1,'\0');
  sub_FFF1EC50(sub_FFF206F8,0,0,2);
  uVar2 = 1;
 }
 else {
  sub_FFF1EC50(sub_FFF1ED0B,0,0,1);
  uVar2 = 2;
 }
 return uVar2;
}

/* @@ 0xFFF206F8 sub_FFF206F8 | 18B | ghidra | callers(0):  */
undefined4 sub_FFF206F8(void)
{
 if (DAT_0000c0d9 == 3) {
  sub_FFF3BF6F();
 }
 return 0;
}

/* @@ 0xFFF2070A sub_FFF2070A | 99B | ghidra | callers(1): sub_FFF2076D */
undefined4 sub_FFF2070A(uint param_1)
{
 uint uVar1;
 byte bVar2;
 uVar1 = param_1 & 0xff;
 if ((&DAT_0000c2da)[uVar1] == '\0') {
  bVar2 = sub_FFF2B194();
  if ((DAT_0000d408 & 0x80) == 0) {
   if ((DAT_0000d408 & 0x40) == 0) {
    return 0;
   }
   if ((DAT_0000d3be & 0x80) != 0) {
    return 0;
   }
  }
  sub_FFF2B0F0(bVar2);
  bVar2 = sub_FFF0E479(DAT_0000d552 & 0xf);
  if (uVar1 != bVar2) {
   if ((DAT_0000d3be & 0x40) == 0) {
    return 0;
   }
   bVar2 = sub_FFF0E479(DAT_0000d576 & 0xf);
   if (uVar1 != bVar2) {
    return 0;
   }
  }
 }
 return 1;
}

/* @@ 0xFFF2076D sub_FFF2076D | 320B | ghidra | callers(3): sub_FFF2066D, sub_FFF208FF, sub_FFF20941 */
void sub_FFF2076D(uint param_1,char param_2)
{
 uint uVar1;
 byte bVar2;
 byte bVar3;
 char cVar4;
 uint uVar5;
 uint uVar6;
 int iVar7;
 uVar6 = param_1 & 0xff;
 bVar3 = (&DAT_fff873d4)[(uint)DAT_0000d5e7 * 0x10];
 sub_FFF3E934();
 sub_FFF3EA12();
 sub_FFF205B6();
 uVar1 = DAT_0000d5c5 & 0xf;
 bVar2 = sub_FFF0E479(uVar1);
 uVar5 = (uint)*(byte *)((int)&PTR_DAT_fff9b598 + uVar6);
 iVar7 = 1;
 if (bVar2 == uVar5) {
  if (param_2 != '\0') {
   iVar7 = sub_FFF2070A(uVar5);
  }
  if ((((uVar6 == 0) || (uVar6 == 1)) || (uVar6 == 2)) && (iVar7 != 0)) {
   if (uVar1 == (byte)(&LAB_fff9b5ad)[*(byte *)((int)&PTR_DAT_fff9b598 + uVar6)]) {
    uVar1 = uVar1 + 1;
   }
   else {
    uVar1 = (uint)(byte)(&LAB_fff9b5ad)[*(byte *)((int)&PTR_DAT_fff9b598 + uVar6)];
   }
  }
 }
 else {
  cVar4 = '\x01';
  if (param_2 != '\0') {
   cVar4 = '\a';
  }
  do {
   if (uVar6 == 0) {
    uVar5 = (uint)(9999999 < DAT_0000d5c1);
   }
   else {
    uVar5 = (uint)(byte)(&LAB_fff9b5ad)[*(byte *)((int)&PTR_DAT_fff9b598 + uVar6)];
    if (((uVar6 == 1) || (uVar6 == 2)) && (*(char *)((uint)bVar3 * 2 + uVar6 + 0xc12c) != '\0'))
    {
     uVar5 = uVar5 + 1;
    }
   }
   if (param_2 != '\0') {
    bVar2 = sub_FFF0E479(uVar5 & 0xff);
    iVar7 = sub_FFF2070A((uint)bVar2);
   }
   if (iVar7 != 0) {
    uVar1 = uVar5;
    break;
   }
   cVar4 = cVar4 + -1;
   uVar6 = (uVar6 + 1) % 7;
  } while (cVar4 != '\0');
 }
 bVar3 = sub_FFF20567(uVar1 & 0xff);
 cVar4 = sub_FFF20532(uVar1 & 0xff,bVar3);
 DAT_0000d5c5 = (byte)uVar1 & 0xf | cVar4 << 4;
 if ((bVar3 & 1) == 0) {
  DAT_0000d5c6 = DAT_0000d5c6 & 0x7f;
 }
 else {
  DAT_0000d5c6 = DAT_0000d5c6 | 0x80;
 }
 sub_FFF205B6();
 sub_FFF3EED3();
 if ((DAT_0000c3e8 != '\0') || (cVar4 = sub_FFF3DA9B(), cVar4 != '\0')) {
  sub_FFF3DBA9(0);
  sub_FFF3D0F0();
 }
 return;
}

/* @@ 0xFFF208AD sub_FFF208AD | 82B | ghidra | callers(0):  */
undefined4 sub_FFF208AD(void)
{
 sub_FFF3E934();
 sub_FFF3EA12();
 if (((DAT_0000d3be & 0x80) == 0) &&
  ((((DAT_0000d5c5 & 0xf) != 8 || ((DAT_0000d5a8 & 0x80) == 0)) && (DAT_0000bf33 == '\0')))) {
  sub_FFF1EC50(sub_FFF208FF,sub_FFF20941,0x7d,0);
  return 1;
 }
 return 2;
}

/* @@ 0xFFF208FF sub_FFF208FF | 66B | ghidra | callers(0):  */
undefined4 sub_FFF208FF(void)
{
 byte bVar1;
 byte bVar2;
 sub_FFF3E934();
 sub_FFF3EA12();
 bVar1 = sub_FFF0E479(DAT_0000d5c5 & 0xf);
 bVar2 = 6;
 if (DAT_0000e9df == '\0') {
  bVar2 = 5;
 }
 bVar1 = sub_FFF1AC5E((&DAT_fff9b59f)[(uint)bVar1 * 2],0,bVar2,1);
 sub_FFF2076D((uint)bVar1,'\x01');
 return 0;
}

