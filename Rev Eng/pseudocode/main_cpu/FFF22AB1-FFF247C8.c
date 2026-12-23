/* @@ 0xFFF22AB1 sub_FFF22AB1 | 28B | ghidra | callers(2): sub_FFF22762, sub_FFF22A0E */
undefined4 sub_FFF22AB1(void)
{
 undefined4 uVar1;
 uVar1 = 0;
 if (((DAT_0000d60e & 0x20) != 0) || (DAT_0000ab16 < DAT_0000d60d)) {
  uVar1 = 1;
 }
 return uVar1;
}

/* @@ 0xFFF22ACD sub_FFF22ACD | 24B | ghidra | callers(2): sub_FFF22762, sub_FFF22A0E */
void sub_FFF22ACD(void)
{
 undefined1 *puVar1;
 int iVar2;
 DAT_0000d603 = *(undefined4 *)((int)&DAT_0000d603 + ((uint)DAT_0000ab15 - (uint)DAT_0000ab16));
 sub_FFF22B57((char *)&DAT_0000d603);
 puVar1 = &DAT_0000d607;
 for (iVar2 = 6; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0xf;
  puVar1 = puVar1 + 1;
 }
 DAT_0000d60e = DAT_0000d60e | 0x20;
 DAT_0000d60d = 0;
 return;
}

/* @@ 0xFFF22AE5 sub_FFF22AE5 | 38B | ghidra | callers(1): sub_FFF22A0E */
void sub_FFF22AE5(undefined4 *param_1)
{
 undefined1 *puVar1;
 int iVar2;
 DAT_0000d603 = *param_1;
 sub_FFF22B57((char *)&DAT_0000d603);
 puVar1 = &DAT_0000d607;
 for (iVar2 = 6; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0xf;
  puVar1 = puVar1 + 1;
 }
 DAT_0000d60e = DAT_0000d60e | 0x20;
 DAT_0000d60d = 0;
 return;
}

/* @@ 0xFFF22B0B sub_FFF22B0B | 76B | ghidra | callers(2): sub_FFF22762, sub_FFF22A0E */
undefined1 sub_FFF22B0B(undefined1 param_1)
{
 undefined4 *puVar1;
 undefined1 uVar2;
 int iVar3;
 puVar1 = &DAT_0000d603;
 iVar3 = 10;
 if ((DAT_0000d60e & 0x20) != 0) {
  puVar1 = (undefined4 *)&DAT_0000d607;
  iVar3 = 6;
 }
 if ((uint)DAT_0000ab15 - (uint)DAT_0000ab16 == 6) {
  uVar2 = sub_FFF1ABFD((int)puVar1,0,iVar3);
  DAT_0000d60c = param_1;
  return uVar2;
 }
 DAT_0000d60c = param_1;
 uVar2 = sub_FFF1ABFD((int)puVar1,0,iVar3);
 return uVar2;
}

/* @@ 0xFFF22B57 sub_FFF22B57 | 13B | ghidra | callers(4): sub_FFF22762, sub_FFF2283B, sub_FFF228EB, sub_FFF22AE5 */
void sub_FFF22B57(char *param_1)
{
 for (; *param_1 == '\x0f'; param_1 = param_1 + 1) {
  *param_1 = '\0';
 }
 return;
}

/* @@ 0xFFF22B64 sub_FFF22B64 | 36B | ghidra | callers(1): sub_FFF22A0E */
void sub_FFF22B64(void)
{
 undefined4 *puVar1;
 int iVar2;
 DAT_0000d60e = DAT_0000d60e & 0xdf | 0x40;
 DAT_0000d60d = 0;
 puVar1 = &DAT_0000d603;
 for (iVar2 = 10; iVar2 != 0; iVar2 = iVar2 + -1) {
  *(undefined1 *)puVar1 = 0xf;
  puVar1 = (undefined4 *)((int)puVar1 + 1);
 }
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 return;
}

/* @@ 0xFFF22B88 sub_FFF22B88 | 23B | ghidra | callers(3): sub_FFF22661, sub_FFF22740, sub_FFF229E6 */
void sub_FFF22B88(void)
{
 if ((DAT_0000d60e & 0x40) != 0) {
  DAT_0000d60e = DAT_0000d60e & 0xbf;
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
 }
 return;
}

/* @@ 0xFFF22B9F sub_FFF22B9F | 62B | ghidra | callers(0):  */
undefined4 sub_FFF22B9F(void)
{
 ushort uVar1;
 if (DAT_0000bf33 == '\0') {
  uVar1 = sub_FFF1ADA0(DAT_0000c0d9,0,2,1);
 }
 else {
  uVar1 = 0x22;
  if (DAT_0000c0d9 == 0x22) {
   uVar1 = 0x23;
  }
 }
 sub_FFF3C0ED(uVar1);
 return 1;
}

/* @@ 0xFFF22BDD sub_FFF22BDD | 19B | ghidra | callers(0):  */
undefined4 sub_FFF22BDD(void)
{
 sub_FFF1EC50(sub_FFF22BF0,sub_FFF22BF0,0x25,0);
 return 1;
}

/* @@ 0xFFF22BF0 sub_FFF22BF0 | 27B | ghidra | callers(0):  */
void sub_FFF22BF0(void)
{
 DAT_0000d921 = 1;
 sub_FFF3C0ED(0x17);
 DAT_0000d921 = 0;
 return;
}

/* @@ 0xFFF22C0B sub_FFF22C0B | 19B | ghidra | callers(0):  */
undefined4 sub_FFF22C0B(void)
{
 sub_FFF1EC50(sub_FFF22C1E,sub_FFF22C1E,0x25,0);
 return 1;
}

/* @@ 0xFFF22C1E sub_FFF22C1E | 25B | ghidra | callers(0):  */
undefined4 sub_FFF22C1E(void)
{
 ushort uVar1;
 uVar1 = 0x10;
 if (DAT_0000c2d5 != '\0') {
  uVar1 = 0x11;
 }
 sub_FFF3C0ED(uVar1);
 return 0;
}

/* @@ 0xFFF22C37 sub_FFF22C37 | 19B | ghidra | callers(0):  */
undefined4 sub_FFF22C37(void)
{
 sub_FFF1EC50(sub_FFF22C4A,sub_FFF22C4A,0x25,0);
 return 1;
}

/* @@ 0xFFF22C4A sub_FFF22C4A | 10B | ghidra | callers(0):  */
undefined4 sub_FFF22C4A(void)
{
 sub_FFF3C0ED(0x11);
 return 0;
}

/* @@ 0xFFF22C54 sub_FFF22C54 | 19B | ghidra | callers(0):  */
undefined4 sub_FFF22C54(void)
{
 sub_FFF1EC50(sub_FFF22C67,sub_FFF22C67,0x25,0);
 return 1;
}

/* @@ 0xFFF22C67 sub_FFF22C67 | 10B | ghidra | callers(0):  */
undefined4 sub_FFF22C67(void)
{
 sub_FFF3C0ED(0x2a);
 return 0;
}

/* @@ 0xFFF22C71 sub_FFF22C71 | 19B | ghidra | callers(0):  */
undefined4 sub_FFF22C71(void)
{
 sub_FFF1EC50(sub_FFF22C84,sub_FFF22C84,0x25,0);
 return 1;
}

/* @@ 0xFFF22C84 sub_FFF22C84 | 10B | ghidra | callers(0):  */
undefined4 sub_FFF22C84(void)
{
 sub_FFF3C0ED(0x2c);
 return 0;
}

/* @@ 0xFFF22C8E sub_FFF22C8E | 19B | ghidra | callers(0):  */
undefined4 sub_FFF22C8E(void)
{
 sub_FFF1EC50(sub_FFF22CA1,sub_FFF22CA1,0x25,0);
 return 1;
}

/* @@ 0xFFF22CA1 sub_FFF22CA1 | 10B | ghidra | callers(0):  */
undefined4 sub_FFF22CA1(void)
{
 sub_FFF3C0ED(0x2d);
 return 0;
}

/* @@ 0xFFF22CAB sub_FFF22CAB | 63B | ghidra | callers(0):  */
undefined4 sub_FFF22CAB(void)
{
 bool bVar1;
 code *pcVar2;
 undefined4 uVar3;
 if (DAT_0000c2d4 == '\0') {
  pcVar2 = sub_FFF22CF3;
 }
 else {
  bVar1 = sub_FFF6B3C0(0xe);
  pcVar2 = sub_FFF22CEA;
  if (bVar1) {
   pcVar2 = sub_FFF22CFC;
   uVar3 = 2;
   goto LAB_fff22cdb;
  }
 }
 uVar3 = 1;
LAB_fff22cdb:
 sub_FFF1EC50(pcVar2,pcVar2,0x25,0);
 return uVar3;
}

/* @@ 0xFFF22CEA sub_FFF22CEA | 9B | ghidra | callers(0):  */
undefined4 sub_FFF22CEA(void)
{
 sub_FFF3C0ED(0xe);
 return 0;
}

/* @@ 0xFFF22CF3 sub_FFF22CF3 | 9B | ghidra | callers(0):  */
undefined4 sub_FFF22CF3(void)
{
 sub_FFF3C0ED(0xd);
 return 0;
}

/* @@ 0xFFF22CFC sub_FFF22CFC | 7B | ghidra | callers(0):  */
undefined4 sub_FFF22CFC(void)
{
 sub_FFF6B3F3();
 return 0;
}

/* @@ 0xFFF22D03 sub_FFF22D03 | 43B | ghidra | callers(0):  */
undefined4 sub_FFF22D03(void)
{
 bool bVar1;
 code *pcVar2;
 undefined4 uVar3;
 bVar1 = sub_FFF6B3C0(0xe);
 if (bVar1) {
  pcVar2 = sub_FFF22D37;
  uVar3 = 2;
 }
 else {
  pcVar2 = sub_FFF22D2E;
  uVar3 = 1;
 }
 sub_FFF1EC50(pcVar2,pcVar2,0x25,0);
 return uVar3;
}

/* @@ 0xFFF22D2E sub_FFF22D2E | 9B | ghidra | callers(0):  */
undefined4 sub_FFF22D2E(void)
{
 sub_FFF3C0ED(0xe);
 return 0;
}

/* @@ 0xFFF22D37 sub_FFF22D37 | 7B | ghidra | callers(0):  */
undefined4 sub_FFF22D37(void)
{
 sub_FFF6B3F3();
 return 0;
}

/* @@ 0xFFF22D3E sub_FFF22D3E | 43B | ghidra | callers(0):  */
undefined4 sub_FFF22D3E(void)
{
 bool bVar1;
 code *pcVar2;
 undefined4 uVar3;
 bVar1 = sub_FFF6B3C0(0xe);
 if (bVar1) {
  pcVar2 = sub_FFF22D73;
  uVar3 = 2;
 }
 else {
  pcVar2 = sub_FFF22D69;
  uVar3 = 1;
 }
 sub_FFF1EC50(pcVar2,pcVar2,0x25,0);
 return uVar3;
}

/* @@ 0xFFF22D69 sub_FFF22D69 | 10B | ghidra | callers(0):  */
undefined4 sub_FFF22D69(void)
{
 sub_FFF3C0ED(0x37);
 return 0;
}

/* @@ 0xFFF22D73 sub_FFF22D73 | 7B | ghidra | callers(0):  */
undefined4 sub_FFF22D73(void)
{
 sub_FFF6B3F3();
 return 0;
}

/* @@ 0xFFF22D7A sub_FFF22D7A | 19B | ghidra | callers(0):  */
undefined4 sub_FFF22D7A(void)
{
 sub_FFF1EC50(sub_FFF22D8D,sub_FFF22D8D,0x25,0);
 return 1;
}

/* @@ 0xFFF22D8D sub_FFF22D8D | 10B | ghidra | callers(0):  */
undefined4 sub_FFF22D8D(void)
{
 sub_FFF3C0ED(0x28);
 return 0;
}

/* @@ 0xFFF22D97 sub_FFF22D97 | 213B | ghidra | callers(0):  */
undefined4 sub_FFF22D97(char param_1)
{
 bool bVar4;
 char cVar5;
 uint uVar1;
 bool bVar6;
 int iVar2;
 code *pcVar3;
 code *pcVar7;
 undefined1 uVar8;
 bVar4 = sub_FFF6B3C0(0xe);
 cVar5 = sub_FFF0E479(DAT_0000d5f9 & 0xf);
 uVar1 = sub_FFF3F6B0();
 sub_FFF3F4D5(uVar1);
 uVar1 = 0;
 if (param_1 != '\0') {
  uVar1 = (uint)DAT_0000aafb;
 }
 bVar6 = sub_FFF3BD76((uint)DAT_0000c0d9);
 if ((((((bVar6) || (bVar4)) || (bVar6 = sub_FFF68C74(uVar1), bVar6)) ||
   ((iVar2 = sub_FFF0E697(), iVar2 == 1 || (cVar5 == '\x01')))) ||
   ((cVar5 == '\x02' || ((cVar5 == '\x06' || ((DAT_0000d5fa & 0x80) != 0)))))) ||
  (bVar6 = sub_FFF1860C(), !bVar6)) {
  if ((bVar4) && ((DAT_0000d5a8 & 0x80) == 0)) {
   sub_FFF6B3F3();
  }
  if (param_1 == '\x01') {
   sub_FFF1EC50(sub_FFF1ED0B,0,0,1);
  }
  return 2;
 }
 if (param_1 == '\0') {
  pcVar7 = sub_FFF22EAE;
  pcVar3 = sub_FFF22E93;
 }
 else {
  pcVar3 = sub_FFF22E84;
  pcVar7 = sub_FFF22E9C;
  if (param_1 != '\x02') {
   uVar8 = 200;
   goto LAB_fff22e3b;
  }
 }
 uVar8 = 0x7d;
LAB_fff22e3b:
 sub_FFF1EC50(pcVar3,pcVar7,uVar8,0);
 return 1;
}

/* @@ 0xFFF22E6C sub_FFF22E6C | 232B | ghidra | callers(1): sub_FFF22E7F */
void sub_FFF22E6C(void)
{
 char cVar1;
 cVar1 = '\x01';
 if (DAT_0000ab08 != '0') {
  cVar1 = '\x02';
 }
 sub_FFF22D97(cVar1);
 return;
}

/* @@ 0xFFF22E7F sub_FFF22E7F | 218B | ghidra | callers(0):  */
void sub_FFF22E7F(void)
{
 sub_FFF22D97('\0');
 return;
}

/* @@ 0xFFF22E84 sub_FFF22E84 | 15B | ghidra | callers(0):  */
undefined4 sub_FFF22E84(void)
{
 sub_FFF68862(DAT_0000aafb);
 return 0;
}

/* @@ 0xFFF22E93 sub_FFF22E93 | 9B | ghidra | callers(0):  */
undefined4 sub_FFF22E93(void)
{
 sub_FFF68862(0);
 return 0;
}

/* @@ 0xFFF22E9C sub_FFF22E9C | 18B | ghidra | callers(0):  */
int sub_FFF22E9C(void)
{
 int iVar1;
 iVar1 = sub_FFF68875(DAT_0000aafb);
 if (iVar1 == 1) {
  iVar1 = 4;
 }
 return iVar1;
}

/* @@ 0xFFF22EAE sub_FFF22EAE | 12B | ghidra | callers(0):  */
int sub_FFF22EAE(void)
{
 int iVar1;
 iVar1 = sub_FFF68875(0);
 if (iVar1 == 1) {
  iVar1 = 4;
 }
 return iVar1;
}

/* @@ 0xFFF22EBA sub_FFF22EBA | 19B | ghidra | callers(0):  */
undefined4 sub_FFF22EBA(void)
{
 sub_FFF1EC50(sub_FFF22ECD,sub_FFF22ECD,0x25,0);
 return 1;
}

/* @@ 0xFFF22ECD sub_FFF22ECD | 9B | ghidra | callers(0):  */
undefined4 sub_FFF22ECD(void)
{
 sub_FFF3C0ED(0xf);
 return 0;
}

/* @@ 0xFFF22ED6 sub_FFF22ED6 | 23B | ghidra | callers(0):  */
undefined4 sub_FFF22ED6(void)
{
 sub_FFF1EC50(sub_FFF1ED0B,sub_FFF22EED,200,0);
 return 1;
}

/* @@ 0xFFF22EED sub_FFF22EED | 27B | ghidra | callers(0):  */
undefined4 sub_FFF22EED(void)
{
 DAT_0000d5ab = DAT_0000d5ab | 0x50;
 DAT_0000c110 = 0x80;
 sub_FFF0F3E5();
 return 3;
}

/* @@ 0xFFF22F08 sub_FFF22F08 | 35B | ghidra | callers(0):  */
undefined4 sub_FFF22F08(void)
{
 sub_FFF688F6();
 if (DAT_0000ab08 == '0') {
  sub_FFF1EC50(sub_FFF1ED0B,0,0,1);
 }
 return 4;
}

/* @@ 0xFFF22F2B sub_FFF22F2B | 19B | ghidra | callers(0):  */
undefined4 sub_FFF22F2B(void)
{
 sub_FFF1EC50(sub_FFF22F3E,sub_FFF22F3E,0x25,0);
 return 1;
}

/* @@ 0xFFF22F3E sub_FFF22F3E | 10B | ghidra | callers(0):  */
undefined4 sub_FFF22F3E(void)
{
 sub_FFF3C0ED(0x19);
 return 0;
}

/* @@ 0xFFF22F48 sub_FFF22F48 | 19B | ghidra | callers(0):  */
undefined4 sub_FFF22F48(void)
{
 sub_FFF1EC50(&LAB_fff22f5b,&LAB_fff22f5b,0x25,0);
 return 1;
}

/* @@ 0xFFF22F69 sub_FFF22F69 | 19B | ghidra | callers(0):  */
undefined4 sub_FFF22F69(void)
{
 sub_FFF1EC50(sub_FFF22F7C,sub_FFF22F7C,0x25,0);
 return 1;
}

/* @@ 0xFFF22F7C sub_FFF22F7C | 10B | ghidra | callers(0):  */
undefined4 sub_FFF22F7C(void)
{
 sub_FFF3C0ED(0x67);
 return 0;
}

/* @@ 0xFFF22F86 sub_FFF22F86 | 19B | ghidra | callers(0):  */
undefined4 sub_FFF22F86(void)
{
 sub_FFF1EC50(sub_FFF22F99,sub_FFF22F99,0x25,0);
 return 1;
}

/* @@ 0xFFF22F99 sub_FFF22F99 | 10B | ghidra | callers(0):  */
undefined4 sub_FFF22F99(void)
{
 sub_FFF3C0ED(0x68);
 return 0;
}

/* @@ 0xFFF22FA3 sub_FFF22FA3 | 35B | ghidra | callers(0):  */
undefined4 sub_FFF22FA3(void)
{
 sub_FFF140A9();
 if (DAT_0000ab08 == '0') {
  sub_FFF1EC50(sub_FFF1ED0B,0,0,1);
 }
 return 4;
}

/* @@ 0xFFF22FC6 sub_FFF22FC6 | 19B | ghidra | callers(0):  */
undefined4 sub_FFF22FC6(void)
{
 sub_FFF1EC50(sub_FFF22FD9,sub_FFF22FD9,0x25,0);
 return 1;
}

/* @@ 0xFFF22FD9 sub_FFF22FD9 | 19B | ghidra | callers(0):  */
undefined4 sub_FFF22FD9(void)
{
 DAT_0000c0fe = DAT_0000c0fe & 0x7f;
 sub_FFF3C0ED(0x12);
 return 0;
}

/* @@ 0xFFF22FEC sub_FFF22FEC | 19B | ghidra | callers(0):  */
undefined4 sub_FFF22FEC(void)
{
 sub_FFF1EC50(sub_FFF22FFF,sub_FFF22FFF,0x25,0);
 return 1;
}

/* @@ 0xFFF22FFF sub_FFF22FFF | 10B | ghidra | callers(0):  */
undefined4 sub_FFF22FFF(void)
{
 sub_FFF3C0ED(0x13);
 return 0;
}

/* @@ 0xFFF23009 sub_FFF23009 | 19B | ghidra | callers(0):  */
undefined4 sub_FFF23009(void)
{
 sub_FFF1EC50(sub_FFF2301C,sub_FFF2301C,0x25,0);
 return 1;
}

/* @@ 0xFFF2301C sub_FFF2301C | 10B | ghidra | callers(0):  */
undefined4 sub_FFF2301C(void)
{
 sub_FFF3C0ED(0x30);
 return 0;
}

/* @@ 0xFFF23026 sub_FFF23026 | 56B | ghidra | callers(0):  */
undefined4 sub_FFF23026(void)
{
 undefined4 uVar1;
 uVar1 = 2;
 if (DAT_00008ce1 == '\0') {
  sub_FFF1EC50(sub_FFF2305E,sub_FFF2305E,0x25,0);
  uVar1 = 1;
 }
 else {
  sub_FFF1EC50(sub_FFF1ED0B,0,0,1);
 }
 return uVar1;
}

/* @@ 0xFFF2305E sub_FFF2305E | 10B | ghidra | callers(0):  */
undefined4 sub_FFF2305E(void)
{
 sub_FFF3C0ED(0x31);
 return 0;
}

/* @@ 0xFFF23068 sub_FFF23068 | 19B | ghidra | callers(0):  */
undefined4 sub_FFF23068(void)
{
 sub_FFF1EC50(sub_FFF2307B,sub_FFF2307B,0x25,0);
 return 1;
}

/* @@ 0xFFF2307B sub_FFF2307B | 21B | ghidra | callers(0):  */
undefined4 sub_FFF2307B(void)
{
 DAT_0000c0fe = DAT_0000c0fe ^ 0x80;
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 return 0;
}

/* @@ 0xFFF23090 sub_FFF23090 | 64B | ghidra | callers(0):  */
undefined4 sub_FFF23090(void)
{
 undefined4 uVar1;
 uVar1 = 2;
 if (DAT_00008ce1 == '\0') {
  sub_FFF1EC50(sub_FFF230D0,sub_FFF230D0,0x25,0);
  uVar1 = 1;
 }
 else {
  DAT_00008ce0 = DAT_00008ce0 | 0x40;
  sub_FFF1EC50(sub_FFF1ED0B,0,0,1);
 }
 return uVar1;
}

/* @@ 0xFFF230D0 sub_FFF230D0 | 19B | ghidra | callers(0):  */
undefined4 sub_FFF230D0(void)
{
 DAT_0000c10f = DAT_0000c10f & 0xbf;
 sub_FFF3C0ED(0x14);
 return 0;
}

/* @@ 0xFFF230E3 sub_FFF230E3 | 36B | ghidra | callers(0):  */
undefined4 sub_FFF230E3(void)
{
 DAT_0000c0dd = DAT_0000c0dd ^ 0x80;
 sub_FFF1EC50(sub_FFF1ED0B,0,0,1);
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 return 1;
}

/* @@ 0xFFF23107 sub_FFF23107 | 56B | ghidra | callers(0):  */
undefined4 sub_FFF23107(void)
{
 undefined4 uVar1;
 uVar1 = 2;
 if (DAT_00008ce1 == '\0') {
  sub_FFF1EC50(sub_FFF2313F,sub_FFF2313F,0x25,0);
  uVar1 = 1;
 }
 else {
  sub_FFF1EC50(sub_FFF1ED0B,0,0,1);
 }
 return uVar1;
}

/* @@ 0xFFF2313F sub_FFF2313F | 10B | ghidra | callers(0):  */
undefined4 sub_FFF2313F(void)
{
 sub_FFF3C0ED(0x2e);
 return 0;
}

/* @@ 0xFFF23149 sub_FFF23149 | 10B | ghidra | callers(0):  */
undefined4 sub_FFF23149(void)
{
 sub_FFF3C0ED(0x6a);
 return 0;
}

/* @@ 0xFFF23153 sub_FFF23153 | 53B | ghidra | callers(0):  */
undefined4 sub_FFF23153(void)
{
 code *pcVar1;
 code *pcVar2;
 undefined1 uVar3;
 undefined4 uVar4;
 uVar4 = 2;
 if (DAT_00008ce1 == '\0') {
  pcVar2 = sub_FFF23149;
  pcVar1 = sub_FFF23149;
  uVar4 = 1;
  uVar3 = 0x25;
 }
 else {
  pcVar2 = (code *)0x0;
  uVar3 = 0;
  pcVar1 = sub_FFF1ED0B;
 }
 sub_FFF1EC50(pcVar1,pcVar2,uVar3,DAT_00008ce1 != '\0');
 return uVar4;
}

/* @@ 0xFFF23188 sub_FFF23188 | 71B | ghidra | callers(0):  */
undefined4 sub_FFF23188(void)
{
 undefined4 uVar1;
 uVar1 = 2;
 if (DAT_00008ce1 == '\0') {
  DAT_00008cda = DAT_00008cda ^ 0x40;
  DAT_00008cde = 0;
  sub_FFF1EC50(sub_FFF1ED0B,0,0,1);
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
  uVar1 = 1;
 }
 else {
  sub_FFF1EC50(sub_FFF1ED0B,0,0,1);
 }
 return uVar1;
}

/* @@ 0xFFF231CF sub_FFF231CF | 53B | ghidra | callers(0):  */
undefined4 sub_FFF231CF(void)
{
 undefined4 uVar1;
 uVar1 = 2;
 if (DAT_00008ce1 == '\0') {
  sub_FFF1EC50(sub_FFF1ED0B,sub_FFF23204,200,0);
  uVar1 = 1;
 }
 else {
  sub_FFF1EC50(sub_FFF1ED0B,0,0,1);
 }
 return uVar1;
}

/* @@ 0xFFF23204 sub_FFF23204 | 15B | ghidra | callers(0):  */
undefined4 sub_FFF23204(void)
{
 sub_FFF0E7D4();
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 return 3;
}

/* @@ 0xFFF23213 sub_FFF23213 | 19B | ghidra | callers(0):  */
undefined4 sub_FFF23213(void)
{
 sub_FFF1EC50(sub_FFF23226,sub_FFF23226,0x25,0);
 return 1;
}

/* @@ 0xFFF23226 sub_FFF23226 | 10B | ghidra | callers(0):  */
undefined4 sub_FFF23226(void)
{
 sub_FFF3C0ED(0x16);
 return 0;
}

/* @@ 0xFFF23230 sub_FFF23230 | 48B | ghidra | callers(0):  */
undefined4 sub_FFF23230(void)
{
 if ((DAT_0000d408 & 0x80) == 0) {
  sub_FFF1EC50(sub_FFF23260,sub_FFF23260,0x25,0);
  return 1;
 }
 sub_FFF1EC50(sub_FFF1ED0B,0,0,1);
 return 2;
}

/* @@ 0xFFF23260 sub_FFF23260 | 18B | ghidra | callers(0):  */
undefined4 sub_FFF23260(void)
{
 sub_FFF3C0ED(0x29);
 DAT_0000d5ab = DAT_0000d5ab | 0x20;
 return 0;
}

/* @@ 0xFFF23272 sub_FFF23272 | 110B | ghidra | callers(0):  */
undefined4 sub_FFF23272(void)
{
 char cVar2;
 code *pcVar1;
 code *pcVar3;
 undefined1 uVar4;
 cVar2 = sub_FFF435AA();
 if (cVar2 == '\0') {
  if (DAT_0000bf33 == '\0') {
   pcVar3 = sub_FFF232E0;
   pcVar1 = sub_FFF232E0;
   uVar4 = 0x25;
   goto LAB_fff232da;
  }
  if ((((DAT_0000d5a8 & 0x80) == 0) && ((DAT_0000da92 & 0x80) == 0)) &&
   ((DAT_00008912 & 0x80) == 0)) {
   pcVar1 = sub_FFF232E9;
  }
  else {
   pcVar1 = sub_FFF1ED0B;
  }
 }
 else {
  pcVar1 = sub_FFF232FD;
 }
 pcVar3 = sub_FFF232F3;
 uVar4 = 200;
LAB_fff232da:
 sub_FFF1EC50(pcVar1,pcVar3,uVar4,0);
 return 1;
}

/* @@ 0xFFF232E0 sub_FFF232E0 | 9B | ghidra | callers(0):  */
undefined4 sub_FFF232E0(void)
{
 sub_FFF3C0ED(9);
 return 0;
}

/* @@ 0xFFF232E9 sub_FFF232E9 | 10B | ghidra | callers(0):  */
void sub_FFF232E9(void)
{
 sub_FFF39D98();
 return;
}

/* @@ 0xFFF232F3 sub_FFF232F3 | 10B | ghidra | callers(0):  */
undefined4 sub_FFF232F3(void)
{
 sub_FFF3C0ED(0x27);
 return 4;
}

/* @@ 0xFFF232FD sub_FFF232FD | 10B | ghidra | callers(0):  */
int sub_FFF232FD(void)
{
 int iVar1;
 iVar1 = sub_FFF39D9B();
 if (iVar1 == 1) {
  iVar1 = 0;
 }
 return iVar1;
}

/* @@ 0xFFF23307 sub_FFF23307 | 175B | ghidra | callers(1): sub_FFF2332F */
undefined4 sub_FFF23307(void)
{
 undefined4 uVar1;
 uVar1 = sub_FFF39B2E(DAT_0000ab08 == '0');
 return uVar1;
}

/* @@ 0xFFF2331B sub_FFF2331B | 175B | ghidra | callers(1): sub_FFF2332F */
undefined4 sub_FFF2331B(void)
{
 undefined4 uVar1;
 uVar1 = sub_FFF39C18(DAT_0000ab08 == '0');
 return uVar1;
}

/* @@ 0xFFF2332F sub_FFF2332F | 92B | ghidra | callers(0):  */
undefined4 sub_FFF2332F(void)
{
 char cVar2;
 undefined4 uVar1;
 cVar2 = sub_FFF435AA();
 if (cVar2 == '\0') {
  if (DAT_0000bf33 == '\0') {
   if (((DAT_0000d408 & 0x80) == 0) && ((DAT_0000d408 & 0x40) != 0)) {
    uVar1 = sub_FFF2331B();
   }
   else {
    uVar1 = sub_FFF23307();
   }
  }
  else {
   if ((((DAT_0000d5a8 & 0x80) != 0) || ((DAT_0000da92 & 0x80) != 0)) ||
    ((DAT_00008912 & 0x80) != 0)) {
    return 2;
   }
   uVar1 = sub_FFF39D98();
  }
 }
 else {
  uVar1 = sub_FFF39D9B();
 }
 return uVar1;
}

/* @@ 0xFFF2338B sub_FFF2338B | 31B | ghidra | callers(0):  */
undefined1 sub_FFF2338B(void)
{
 undefined1 local_4 [4];
 if ((DAT_0000d408 & 0x40) == 0) {
  sub_FFF391E0(local_4);
 }
 else {
  sub_FFF3920F(local_4);
 }
 sub_FFF373DE();
 return local_4[0];
}

/* @@ 0xFFF233AA sub_FFF233AA | 19B | ghidra | callers(0):  */
undefined4 sub_FFF233AA(void)
{
 sub_FFF1EC50(sub_FFF233BD,sub_FFF233BD,0x25,0);
 return 1;
}

/* @@ 0xFFF233BD sub_FFF233BD | 10B | ghidra | callers(0):  */
undefined4 sub_FFF233BD(void)
{
 sub_FFF3C0ED(0x27);
 return 0;
}

/* @@ 0xFFF233C7 sub_FFF233C7 | 19B | ghidra | callers(0):  */
undefined4 sub_FFF233C7(void)
{
 sub_FFF1EC50(sub_FFF233DA,sub_FFF233DA,0x25,0);
 return 1;
}

/* @@ 0xFFF233DA sub_FFF233DA | 10B | ghidra | callers(0):  */
undefined4 sub_FFF233DA(void)
{
 sub_FFF3C0ED(0x18);
 return 0;
}

/* @@ 0xFFF233E4 sub_FFF233E4 | 19B | ghidra | callers(0):  */
undefined4 sub_FFF233E4(void)
{
 char cVar1;
 cVar1 = sub_FFF11D35();
 if (cVar1 == '\0') {
  sub_FFF3BF6F();
 }
 else {
  sub_FFF11A3B();
 }
 return 4;
}

/* @@ 0xFFF233F7 sub_FFF233F7 | 19B | ghidra | callers(0):  */
undefined4 sub_FFF233F7(void)
{
 sub_FFF1EC50(sub_FFF2340A,sub_FFF2340A,0x25,0);
 return 4;
}

/* @@ 0xFFF2340A sub_FFF2340A | 7B | ghidra | callers(0):  */
undefined4 sub_FFF2340A(void)
{
 sub_FFF3BF6F();
 return 0;
}

/* @@ 0xFFF23411 sub_FFF23411 | 56B | ghidra | callers(0):  */
undefined4 sub_FFF23411(void)
{
 undefined4 uVar1;
 int iVar2;
 uVar1 = sub_FFF22226();
 iVar2 = sub_FFF2AAC9((char)uVar1,2,'\x01');
 if (iVar2 == 0) {
  sub_FFF1EC50(sub_FFF23449,sub_FFF23457,200,0);
  return 1;
 }
 sub_FFF1EC50(sub_FFF1ED0B,0,0,1);
 return 2;
}

/* @@ 0xFFF23449 sub_FFF23449 | 14B | ghidra | callers(0):  */
undefined4 sub_FFF23449(void)
{
 undefined4 uVar1;
 uVar1 = sub_FFF22226();
 sub_FFF2AAC9((char)uVar1,2,'\0');
 return 0;
}

/* @@ 0xFFF23457 sub_FFF23457 | 66B | ghidra | callers(0):  */
undefined4 sub_FFF23457(void)
{
 undefined4 uVar1;
 if (((DAT_0000c101 & 0x80) != 0) && (((DAT_0000c101 & 0x7f) >> 3 & 3) == 2)) {
  sub_FFF3A18B();
 }
 if ((DAT_0000c0d9 == 0x16) || (uVar1 = 0, DAT_0000c0d9 == 9)) {
  sub_FFF10F6D(0x4b,sub_FFF2B05E,0,0);
  uVar1 = 4;
 }
 return uVar1;
}

/* @@ 0xFFF23499 sub_FFF23499 | 92B | ghidra | callers(0):  */
undefined4 sub_FFF23499(void)
{
 int iVar1;
 undefined1 uVar2;
 DAT_0000a85b = DAT_0000aafb + '\x01';
 iVar1 = sub_FFF17B95('\x01');
 if (iVar1 == 1) {
  uVar2 = 0x7d;
  if (DAT_0000ab08 == '0') {
   uVar2 = 200;
  }
  sub_FFF1EC50(sub_FFF234F5,sub_FFF234FA,uVar2,0);
  return 1;
 }
 if (DAT_0000ab08 == '0') {
  sub_FFF1EC50(sub_FFF1ED0B,0,0,1);
 }
 return 2;
}

/* @@ 0xFFF234F5 sub_FFF234F5 | 40B | ghidra | callers(0):  */
undefined4 sub_FFF234F5(void)
{
 int iVar1;
 undefined4 uVar2;
 DAT_0000a85e = DAT_0000a85e & 0xdf;
 uVar2 = 0;
 iVar1 = sub_FFF17B95('\0');
 if (iVar1 == 0) {
  uVar2 = 2;
 }
 return uVar2;
}

/* @@ 0xFFF234FA sub_FFF234FA | 35B | ghidra | callers(0):  */
undefined4 sub_FFF234FA(void)
{
 int iVar1;
 undefined4 uVar2;
 DAT_0000a85e = DAT_0000a85e | 0x20;
 uVar2 = 4;
 iVar1 = sub_FFF17B95('\0');
 if (iVar1 == 0) {
  uVar2 = 2;
 }
 return uVar2;
}

/* @@ 0xFFF2351D sub_FFF2351D | 54B | ghidra | callers(0):  */
undefined4 sub_FFF2351D(void)
{
 undefined4 uVar1;
 uVar1 = 2;
 if (DAT_0000a859 != '\0') {
  sub_FFF17B3D();
  sub_FFF17B50();
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
  uVar1 = 1;
 }
 sub_FFF1EC50(sub_FFF1ED0B,0,0,1);
 return uVar1;
}

/* @@ 0xFFF23553 sub_FFF23553 | 35B | ghidra | callers(0):  */
undefined4 sub_FFF23553(void)
{
 sub_FFF17D3C();
 if (DAT_0000ab08 == '0') {
  sub_FFF1EC50(sub_FFF1ED0B,0,0,1);
 }
 return 4;
}

/* @@ 0xFFF23576 sub_FFF23576 | 23B | ghidra | callers(0):  */
undefined4 sub_FFF23576(void)
{
 sub_FFF1EC50(sub_FFF1ED0B,sub_FFF2358D,200,0);
 return 1;
}

/* @@ 0xFFF2358D sub_FFF2358D | 25B | ghidra | callers(0):  */
undefined4 sub_FFF2358D(void)
{
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 DAT_0000c10e = 8;
 sub_FFF0F3E5();
 return 3;
}

/* @@ 0xFFF235A6 sub_FFF235A6 | 81B | ghidra | callers(0):  */
undefined4 sub_FFF235A6(void)
{
 char cVar1;
 undefined4 uVar2;
 cVar1 = sub_FFF0E479(DAT_0000d5f2 & 0xf);
 if (((cVar1 == '\x04') || (cVar1 == '\x05')) || (cVar1 == '\x06')) {
  uVar2 = 2;
 }
 else {
  if ((char)(DAT_0000aafb + -1) != DAT_0000d5ff) {
   sub_FFF1F0E6(DAT_0000aafb + -1);
   sub_FFF0F3E5();
  }
  uVar2 = 1;
 }
 sub_FFF1EC50(sub_FFF1ED0B,0,0,1);
 return uVar2;
}

/* @@ 0xFFF235F7 sub_FFF235F7 | 63B | ghidra | callers(0):  */
undefined4 sub_FFF235F7(void)
{
 char cVar1;
 cVar1 = sub_FFF0E479(DAT_0000d5f2 & 0xf);
 if (((cVar1 == '\x04') || (cVar1 == '\x05')) || (cVar1 == '\x06')) {
  sub_FFF1EC50(sub_FFF1ED0B,0,0,1);
  return 2;
 }
 sub_FFF1EC50(sub_FFF1ED0B,sub_FFF23636,200,0);
 return 1;
}

/* @@ 0xFFF23636 sub_FFF23636 | 61B | ghidra | callers(0):  */
undefined4 sub_FFF23636(void)
{
 byte bVar1;
 int iVar2;
 bVar1 = sub_FFF0E479(DAT_0000d5f2 & 0xf);
 iVar2 = (uint)DAT_0000d5ff + (uint)bVar1 * 3;
 (&DAT_0000c17e)[iVar2] = (&DAT_fff97425)[iVar2];
 DAT_0000d5ab = DAT_0000d5ab | 0x50;
 sub_FFF0F3E5();
 return 3;
}

/* @@ 0xFFF23673 sub_FFF23673 | 19B | ghidra | callers(0):  */
undefined4 sub_FFF23673(void)
{
 sub_FFF1EC50(sub_FFF23686,sub_FFF23686,0x25,0);
 return 1;
}

/* @@ 0xFFF23686 sub_FFF23686 | 41B | ghidra | callers(0):  */
undefined4 sub_FFF23686(void)
{
 DAT_0000d60f = sub_FFF1AC5E(DAT_0000d60f,0,2,1);
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 sub_FFF0F3E5();
 return 0;
}

/* @@ 0xFFF236AF sub_FFF236AF | 90B | ghidra | callers(0):  */
undefined4 sub_FFF236AF(void)
{
 byte bVar1;
 byte local_4;
 sub_FFF3E934();
 sub_FFF3EA12();
 if ((DAT_0000d5c7 & 0x80) == 0) {
  local_4 = 0;
 }
 else {
  local_4 = 2;
 }
 if ((DAT_0000d5c6 & 1) != 0) {
  local_4 = local_4 | 1;
 }
 bVar1 = sub_FFF1AC5E(local_4,0,3,1);
 if ((bVar1 & 2) == 0) {
  DAT_0000d5c7 = DAT_0000d5c7 & 0x7f;
 }
 else {
  DAT_0000d5c7 = DAT_0000d5c7 | 0x80;
 }
 if ((bVar1 & 1) == 0) {
  DAT_0000d5c6 = DAT_0000d5c6 & 0xfe;
 }
 else {
  DAT_0000d5c6 = DAT_0000d5c6 | 1;
 }
 sub_FFF3EEF8();
 sub_FFF0F3E5();
 sub_FFF1EC50(sub_FFF1ED0B,0,0,1);
 return 1;
}

/* @@ 0xFFF23709 sub_FFF23709 | 23B | ghidra | callers(0):  */
undefined4 sub_FFF23709(void)
{
 sub_FFF1EC50(sub_FFF1ED0B,sub_FFF23720,200,0);
 return 1;
}

/* @@ 0xFFF23720 sub_FFF23720 | 68B | ghidra | callers(0):  */
undefined4 sub_FFF23720(void)
{
 undefined1 *puVar1;
 undefined4 uVar2;
 sub_FFF3E934();
 sub_FFF3EA12();
 puVar1 = (undefined1 *)sub_FFF23764(0xd5c1);
 if (DAT_0000d60f == '\x02') {
  *puVar1 = 0;
  DAT_0000d5c6 = DAT_0000d5c6 & 0xfe;
  DAT_0000d5c7 = DAT_0000d5c7 & 0x7f;
 }
 else {
  uVar2 = sub_FFF29C00();
  *puVar1 = (char)uVar2;
 }
 sub_FFF3EEF8();
 sub_FFF0F3E5();
 return 3;
}

/* @@ 0xFFF23764 sub_FFF23764 | 12B | ghidra | callers(3): sub_FFF100DD, sub_FFF23720, sub_FFF27D6B */
int sub_FFF23764(int param_1)
{
 int iVar1;
 iVar1 = sub_FFF0E61E(param_1,DAT_0000d60f);
 return iVar1;
}

/* @@ 0xFFF23770 sub_FFF23770 | 33B | ghidra | callers(0):  */
undefined4 sub_FFF23770(void)
{
 if ((DAT_0000d5a9 & 0x40) == 0) {
  sub_FFF238D4();
 }
 else {
  DAT_0000d5a9 = DAT_0000d5a9 | 8;
 }
 sub_FFF1EC50(sub_FFF1ED0B,0,0,1);
 return 1;
}

/* @@ 0xFFF23791 sub_FFF23791 | 47B | ghidra | callers(0):  */
undefined4 sub_FFF23791(void)
{
 if (DAT_00003462 == '\x01') {
  sub_FFF1EC50(sub_FFF1ED0B,sub_FFF237C0,200,0);
  return 1;
 }
 sub_FFF1EC50(sub_FFF1ED0B,0,0,1);
 return 2;
}

/* @@ 0xFFF237C0 sub_FFF237C0 | 90B | ghidra | callers(0):  */
undefined4 sub_FFF237C0(void)
{
 byte bVar1;
 undefined1 uVar2;
 uint uVar3;
 bVar1 = sub_FFF0E487(DAT_0000d5f2 & 0xf,(DAT_0000d5f3 & 0x80) != 0);
 uVar3 = (uint)(DAT_0000d5f2 >> 4);
 uVar2 = sub_FFF1A56F((int)(char)bVar1,uVar3);
 (&DAT_0000c142)[(char)bVar1 * 3 + uVar3] = uVar2;
 sub_FFF1A68E(bVar1,uVar3);
 sub_FFF1A6AC();
 DAT_0000d5ab = DAT_0000d5ab | 0x50;
 sub_FFF0F3E5();
 return 3;
}

/* @@ 0xFFF2381A sub_FFF2381A | 103B | ghidra | callers(0):  */
bool sub_FFF2381A(void)
{
 byte bVar1;
 char cVar2;
 char cVar3;
 cVar2 = sub_FFF0E487(DAT_0000d5f2 & 0xf,(DAT_0000d5f3 & 0x80) != 0);
 bVar1 = DAT_0000d5f2 >> 4;
 cVar3 = sub_FFF1A920(DAT_0000d5e9,(int)cVar2,(uint)bVar1);
 if (cVar3 != -1) {
  sub_FFF1A938(DAT_0000d5e9,(int)cVar2,(uint)bVar1,cVar3 == '\0');
 }
 sub_FFF1EC50(sub_FFF1ED0B,0,0,1);
 return cVar3 != -1;
}

/* @@ 0xFFF23881 sub_FFF23881 | 34B | ghidra | callers(0):  */
undefined4 sub_FFF23881(void)
{
 sub_FFF238F8();
 if (DAT_0000ab08 == '0') {
  sub_FFF1EC50(sub_FFF1ED0B,0,0,1);
 }
 return 2;
}

/* @@ 0xFFF238A3 sub_FFF238A3 | 49B | ghidra | callers(1): sub_FFF28C7C */
void sub_FFF238A3(void)
{
 if (((DAT_0000d5a9 & 0x40) == 0) ||
  (((DAT_0000c0d9 == 4 && (DAT_00003462 == '\x01')) &&
   (((DAT_0000aafc & 8) != 0 || ((DAT_0000d5a9 & 8) == 0)))))) {
  return;
 }
 sub_FFF238F8();
 return;
}

/* @@ 0xFFF238D4 sub_FFF238D4 | 36B | ghidra | callers(1): sub_FFF23770 */
void sub_FFF238D4(void)
{
 if ((DAT_0000d5a9 & 0x40) == 0) {
  DAT_0000d5a9 = DAT_0000d5a9 & 0xf7 | 0x40;
  sub_FFF14568(0);
  sub_FFF21262();
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
  sub_FFF0F3E5();
  return;
 }
 return;
}

/* @@ 0xFFF238F8 sub_FFF238F8 | 27B | ghidra | callers(9): sub_FFF0BDAD, sub_FFF21A70, sub_FFF23881, sub_FFF238A3, sub_FFF28FBC */
void sub_FFF238F8(void)
{
 if ((DAT_0000d5a9 & 0x40) == 0) {
  return;
 }
 DAT_0000d5a9 = DAT_0000d5a9 & 0xb7;
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 sub_FFF0F3E5();
 return;
}

/* @@ 0xFFF23913 sub_FFF23913 | 124B | ghidra | callers(0):  */
undefined4 sub_FFF23913(void)
{
 bool bVar3;
 uint uVar1;
 int iVar2;
 undefined4 uVar4;
 bVar3 = sub_FFF3E4C5();
 if (bVar3) {
  sub_FFF3E53F();
  uVar4 = 4;
 }
 else {
  uVar1 = sub_FFF3F6B0();
  iVar2 = sub_FFF3F4D5(uVar1);
  sub_FFF3E934();
  sub_FFF3EA12();
  uVar4 = 2;
  if (((((DAT_0000d5c5 & 0xf) != 8) || ((DAT_0000d5a8 & 0x80) == 0)) &&
    (((iVar2 != 1 && (iVar2 != 2)) || ((DAT_0000d5f9 & 0xf) != 6)))) &&
   (((DAT_0000d5f9 & 0xf) != 9 && (iVar2 = sub_FFF3E4DD(), iVar2 == 0)))) {
   uVar4 = 1;
  }
 }
 sub_FFF1EC50(sub_FFF1ED0B,0,0,1);
 return uVar4;
}

/* @@ 0xFFF2398F sub_FFF2398F | 19B | ghidra | callers(0):  */
undefined4 sub_FFF2398F(void)
{
 sub_FFF1EC50(sub_FFF239A2,sub_FFF239A2,0x25,0);
 return 1;
}

/* @@ 0xFFF239A2 sub_FFF239A2 | 10B | ghidra | callers(0):  */
undefined4 sub_FFF239A2(void)
{
 sub_FFF3C0ED(0x69);
 return 0;
}

/* @@ 0xFFF239AC sub_FFF239AC | 258B | ghidra | callers(14): sub_FFF1F9A7, sub_FFF1F9C5, sub_FFF1FA7C, sub_FFF1FB2C, sub_FFF1FB99 */
undefined4 sub_FFF239AC(void)
{
 int iVar1;
 undefined4 uVar2;
 if ((((DAT_0000c0d9 == 0x91) || (DAT_0000c0d9 == 0x92)) || (DAT_0000c0d9 == 0x93)) ||
  (DAT_0000c0d9 == 0x94)) {
  sub_FFF3BF6F();
  return 4;
 }
 if ((DAT_0000c0d9 < 0x25) && (iVar1 = sub_FFF36DF5(), iVar1 != 0)) {
  sub_FFF36D10();
 }
 uVar2 = sub_FFF1F84C('\x01','\0');
 return uVar2;
}

/* @@ 0xFFF239E6 sub_FFF239E6 | 38B | ghidra | callers(0):  */
undefined4 sub_FFF239E6(void)
{
 int iVar1;
 iVar1 = sub_FFF3711F(0);
 if ((DAT_0000aafc & 0x40) != 0) {
  return 0;
 }
 if (iVar1 == 0) {
  return 2;
 }
 return 1;
}

/* @@ 0xFFF23A0C sub_FFF23A0C | 38B | ghidra | callers(0):  */
undefined4 sub_FFF23A0C(void)
{
 int iVar1;
 iVar1 = sub_FFF3711F(1);
 if ((DAT_0000aafc & 0x40) != 0) {
  return 0;
 }
 if (iVar1 == 0) {
  return 2;
 }
 return 1;
}

/* @@ 0xFFF23A32 sub_FFF23A32 | 83B | ghidra | callers(0):  */
undefined4 sub_FFF23A32(void)
{
 bool bVar2;
 undefined4 uVar1;
 undefined1 uVar3;
 code *pcVar4;
 undefined1 uVar5;
 bVar2 = sub_FFF370FC(DAT_0000aafb);
 if (bVar2) {
  bVar2 = sub_FFF3747D(DAT_0000aafb);
  uVar1 = sub_FFF374C2(DAT_0000aafb);
  uVar3 = sub_FFF37518(DAT_0000aafb);
  if (bVar2) {
   pcVar4 = (code *)0x0;
   uVar5 = 0;
  }
  else {
   uVar5 = 0x25;
   pcVar4 = sub_FFF23A85;
  }
  sub_FFF1EC50(sub_FFF23A85,pcVar4,uVar5,uVar3);
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
 }
 else {
  sub_FFF1D881();
  uVar1 = 0;
 }
 return uVar1;
}

/* @@ 0xFFF23A85 sub_FFF23A85 | 7B | ghidra | callers(0):  */
undefined4 sub_FFF23A85(void)
{
 sub_FFF37566();
 return 0;
}

/* @@ 0xFFF23A8C sub_FFF23A8C | 7B | ghidra | callers(0):  */
undefined4 sub_FFF23A8C(void)
{
 sub_FFF373DE();
 return 4;
}

/* @@ 0xFFF23A93 sub_FFF23A93 | 19B | ghidra | callers(0):  */
undefined4 sub_FFF23A93(void)
{
 sub_FFF1EC50(sub_FFF23AA6,sub_FFF23AA6,0x25,0);
 return 4;
}

/* @@ 0xFFF23AA6 sub_FFF23AA6 | 7B | ghidra | callers(0):  */
undefined4 sub_FFF23AA6(void)
{
 sub_FFF373DE();
 return 0;
}

/* @@ 0xFFF23AAD sub_FFF23AAD | 7B | ghidra | callers(1): sub_FFF23B0D */
undefined4 sub_FFF23AAD(void)
{
 sub_FFF111E5();
 return 4;
}

/* @@ 0xFFF23AB4 sub_FFF23AB4 | 77B | ghidra | callers(0):  */
undefined1 sub_FFF23AB4(char param_1)
{
 undefined1 uVar1;
 code *pcVar2;
 undefined1 uVar3;
 char local_8 [4];
 uVar1 = sub_FFF1111F(param_1,local_8);
 if (local_8[0] == '\x02') {
  pcVar2 = sub_FFF1117C;
 }
 else if (local_8[0] == '\x04') {
  pcVar2 = sub_FFF1118A;
 }
 else {
  if (local_8[0] != '\x05') {
   if (local_8[0] == '\x03') {
    return uVar1;
   }
   pcVar2 = sub_FFF1ED0B;
   uVar3 = 1;
   goto LAB_fff23af4;
  }
  pcVar2 = sub_FFF111CA;
 }
 uVar3 = 2;
LAB_fff23af4:
 sub_FFF1EC50(pcVar2,pcVar2,0x25,uVar3);
 return uVar1;
}

/* @@ 0xFFF23B01 sub_FFF23B01 | 81B | ghidra | callers(2): sub_FFF23B05, sub_FFF23B09 */
undefined1 sub_FFF23B01(void)
{
 undefined1 uVar1;
 uVar1 = sub_FFF23AB4('\0');
 return uVar1;
}

/* @@ 0xFFF23B05 sub_FFF23B05 | 81B | ghidra | callers(0):  */
undefined1 sub_FFF23B05(void)
{
 undefined1 uVar1;
 uVar1 = sub_FFF23AB4('\x01');
 return uVar1;
}

/* @@ 0xFFF23B09 sub_FFF23B09 | 81B | ghidra | callers(0):  */
undefined1 sub_FFF23B09(void)
{
 undefined1 uVar1;
 uVar1 = sub_FFF23AB4('\x02');
 return uVar1;
}

/* @@ 0xFFF23B0D sub_FFF23B0D | 6B | ghidra | callers(0):  */
undefined4 sub_FFF23B0D(void)
{
 sub_FFF23AAD();
 return 4;
}

/* @@ 0xFFF23B13 sub_FFF23B13 | 61B | ghidra | callers(0):  */
undefined4 sub_FFF23B13(void)
{
 if ((DAT_0000c101 & 0x80) == 0) {
  sub_FFF436F6(1);
 }
 else if (DAT_0000c3f1 == '\0') {
  sub_FFF39EE5();
 }
 else {
  DAT_0000d5c0 = 1;
  DAT_0000c100 = DAT_0000c100 | 0x10;
 }
 return 0;
}

/* @@ 0xFFF23B16 sub_FFF23B16 | 58B | ghidra | callers(0):  */
undefined4 sub_FFF23B16(void)
{
 if ((DAT_0000c101 & 0x80) == 0) {
  sub_FFF436F6(0);
 }
 else if (DAT_0000c3f1 == '\0') {
  sub_FFF39EE5();
 }
 else {
  DAT_0000d5c0 = 1;
  DAT_0000c100 = DAT_0000c100 & 0xef;
 }
 return 0;
}

/* @@ 0xFFF23B50 sub_FFF23B50 | 42B | ghidra | callers(0):  */
undefined4 sub_FFF23B50(void)
{
 int iVar1;
 undefined4 uVar2;
 iVar1 = sub_FFF3EF52();
 uVar2 = 2;
 if (iVar1 == 0) {
  sub_FFF435B5();
  if (DAT_0000bf33 == '\0') {
   sub_FFF3EFFB('\x01');
  }
  uVar2 = 1;
 }
 return uVar2;
}

/* @@ 0xFFF23B7A sub_FFF23B7A | 55B | ghidra | callers(1): sub_FFF23BB1 */
undefined4 sub_FFF23B7A(void)
{
 bool bVar1;
 if (((DAT_00000542 == '\0') && (bVar1 = sub_FFF158B3(), !bVar1)) || (DAT_00000542 == '\x01')) {
  sub_FFF156DF();
 }
 else {
  sub_FFF10F6D(0xb,sub_FFF146A7,0,0);
 }
 return 0;
}

/* @@ 0xFFF23BB1 sub_FFF23BB1 | 82B | ghidra | callers(0):  */
undefined4 sub_FFF23BB1(void)
{
 bool bVar1;
 undefined4 uVar2;
 uVar2 = 1;
 if (DAT_000005f9 == '\0') {
  if ((((DAT_000005e8 == '\x05') || (DAT_000005e8 == '\x02')) || (DAT_000005e8 == '\x03')) ||
   (DAT_000005e8 == '\x04')) {
   DAT_000005e8 = '\0';
  }
  else {
   if (((DAT_00000542 == '\0') && (bVar1 = sub_FFF158B3(), !bVar1)) || (DAT_00000542 == '\x01'))
   {
    uVar2 = 4;
   }
   sub_FFF23B7A();
  }
 }
 else {
  sub_FFF2416A();
 }
 return uVar2;
}

/* @@ 0xFFF23C03 sub_FFF23C03 | 169B | ghidra | callers(0):  */
undefined4 sub_FFF23C03(void)
{
 uint uVar1;
 char cVar3;
 int iVar2;
 undefined4 uVar4;
 sub_FFF1EC50(sub_FFF1ED0B,0,0,1);
 if (DAT_00000542 == '\0') {
  if (DAT_00000540 == '\x12') {
   iVar2 = sub_FFF15742((uint)DAT_0000aafb);
  }
  else if (DAT_00000540 == '\a') {
   iVar2 = sub_FFF156E3((uint)DAT_0000aafb);
  }
  else {
   iVar2 = sub_FFF158E9((uint)DAT_0000aafb);
  }
  if ((DAT_000005e6 == '\0') || (DAT_000005f3 == '\v')) {
   cVar3 = '\x01';
  }
  else {
   cVar3 = '\0';
  }
  sub_FFF14587(cVar3);
 }
 else {
  uVar1 = (uint)DAT_0000aafb;
  if (uVar1 == 9) {
   iVar2 = sub_FFF16F90();
  }
  else if (uVar1 == 0xb) {
   iVar2 = sub_FFF17286();
  }
  else {
   iVar2 = sub_FFF16B2A(uVar1);
  }
 }
 if (iVar2 == 2) {
  uVar4 = 2;
 }
 else if (iVar2 == 4) {
  sub_FFF1D881();
  uVar4 = 0;
 }
 else {
  uVar4 = 1;
 }
 sub_FFF4DE08();
 return uVar4;
}

/* @@ 0xFFF23CAC sub_FFF23CAC | 32B | ghidra | callers(0):  */
undefined4 sub_FFF23CAC(void)
{
 undefined4 uVar1;
 uVar1 = sub_FFF23CCC();
 sub_FFF1F914(sub_FFF1ED0B,sub_FFF23D43,-1);
 return uVar1;
}

/* @@ 0xFFF23CCC sub_FFF23CCC | 119B | ghidra | callers(1): sub_FFF23CAC */
undefined4 sub_FFF23CCC(void)
{
 int iVar1;
 undefined4 uVar2;
 undefined1 auStack_8 [4];
 uVar2 = 1;
 if (DAT_00000542 == '\0') {
  sub_FFF15E38((uint)DAT_0000aafb);
  goto LAB_fff23d38;
 }
 if (DAT_00000651 == '\x01') {
  if (DAT_00000650 == '\0') {
   if (0xb < DAT_0000aafb) {
LAB_fff23d0e:
    iVar1 = sub_FFF16B6C('\0',auStack_8);
    if (iVar1 == 2) {
     uVar2 = 2;
    }
    goto LAB_fff23d38;
   }
  }
  else if ((DAT_00000650 == '\x01') && (DAT_0000aafb < 0xb)) goto LAB_fff23d0e;
 }
 sub_FFF16D86((uint)DAT_0000aafb);
LAB_fff23d38:
 sub_FFF145AE('\x01');
 return uVar2;
}

/* @@ 0xFFF23D43 sub_FFF23D43 | 207B | ghidra | callers(0):  */
void sub_FFF23D43(void)
{
 sub_FFF1F84C('\0','\0');
 return;
}

/* @@ 0xFFF23D4A sub_FFF23D4A | 15B | ghidra | callers(0):  */
bool sub_FFF23D4A(void)
{
 sub_FFF23D59();
 return (DAT_0000aafc & 0x40) == 0;
}

/* @@ 0xFFF23D59 sub_FFF23D59 | 30B | ghidra | callers(1): sub_FFF23D4A */
void sub_FFF23D59(void)
{
 if (DAT_00000542 == '\0') {
  sub_FFF15DD7();
 }
 else {
  sub_FFF16F66();
 }
 sub_FFF14587('\x01');
 sub_FFF4DE08();
 return;
}

/* @@ 0xFFF23D77 sub_FFF23D77 | 15B | ghidra | callers(0):  */
bool sub_FFF23D77(void)
{
 sub_FFF23D86();
 return (DAT_0000aafc & 0x40) == 0;
}

/* @@ 0xFFF23D86 sub_FFF23D86 | 34B | ghidra | callers(1): sub_FFF23D77 */
void sub_FFF23D86(void)
{
 if (DAT_00000542 == '\0') {
  sub_FFF15D58('\x01');
 }
 else {
  sub_FFF16EA9('\0');
 }
 sub_FFF14587('\x01');
 sub_FFF4DE08();
 return;
}

/* @@ 0xFFF23DA8 sub_FFF23DA8 | 167B | ghidra | callers(0):  */
uint sub_FFF23DA8(void)
{
 int iVar1;
 uint uVar2;
 bool bVar3;
 undefined1 auStack_8 [4];
 uVar2 = 1;
 if (DAT_00000542 == '\0') {
  sub_FFF23FCF();
 }
 else {
  if (DAT_00000651 == 1) {
   bVar3 = (DAT_0000aafc & 0x40) != 0;
   if (!bVar3) {
    iVar1 = sub_FFF16B6C('\0',auStack_8);
    bVar3 = (DAT_0000aafc & 0x40) != 0;
    if (iVar1 != 1) {
     uVar2 = 2;
    }
   }
   goto LAB_fff23e41;
  }
  if ((DAT_00000651 < 6) && (DAT_00000540 != '\"')) {
   DAT_0000aafc = DAT_0000aafc | 0x40;
   sub_FFF1D881();
   uVar2 = 0;
  }
  else {
   if ((DAT_0000aafc & 0x40) != 0) {
    bVar3 = true;
    goto LAB_fff23e41;
   }
   uVar2 = sub_FFF16AB2();
  }
 }
 bVar3 = (DAT_0000aafc & 0x40) != 0;
LAB_fff23e41:
 if (bVar3) {
  uVar2 = 0;
 }
 return uVar2 & 0xff;
}

/* @@ 0xFFF23E4F sub_FFF23E4F | 256B | ghidra | callers(0):  */
undefined4 sub_FFF23E4F(void)
{
 int iVar1;
 code *pcVar2;
 code *pcVar3;
 code *pcVar4;
 undefined1 uVar5;
 if (DAT_00000540 == '\x0f') {
  sub_FFF10F6D(0x53,sub_FFF1469E,0,0);
  return 1;
 }
 if (DAT_00000540 == '\a') {
  sub_FFF156A1();
  pcVar2 = sub_FFF1ED0B;
  uVar5 = 1;
 }
 else {
  if (DAT_00000542 != '\0') {
   sub_FFF1D881();
   return 0;
  }
  if ((DAT_000005e7 != 5) && (DAT_000005e7 != 4)) {
   if (2 < DAT_000005e7) {
    return 0;
   }
   if (DAT_000005e6 != '\0') {
    if (DAT_000005f1 == '\0') {
     iVar1 = sub_FFF15BB9();
     if (iVar1 == 0) {
      sub_FFF1EC50(sub_FFF1ED0B,0,0,1);
      return 2;
     }
     sub_FFF1EC50(sub_FFF1632A,0,0,0);
     sub_FFF14587('\0');
     if (DAT_000005e8 == '\x02') {
      return 1;
     }
     iVar1 = sub_FFF15877();
     if (iVar1 == 0) {
      return 1;
     }
     sub_FFF14587('\x01');
     return 1;
    }
    sub_FFF15D58('\x01');
   }
   pcVar3 = sub_FFF164E3;
   pcVar2 = sub_FFF164E3;
   uVar5 = 0;
   pcVar4 = (code *)0x25;
   goto LAB_fff23f32;
  }
  if (DAT_000005e6 != '\0') {
   sub_FFF15D58('\x01');
  }
  iVar1 = sub_FFF164FB('\x10');
  if (iVar1 == 1) {
   return 2;
  }
  uVar5 = 0;
  pcVar2 = sub_FFF1653F;
 }
 pcVar3 = (code *)0x0;
 pcVar4 = pcVar3;
LAB_fff23f32:
 sub_FFF1EC50(pcVar2,pcVar3,(char)pcVar4,uVar5);
 return 1;
}

/* @@ 0xFFF23F4F sub_FFF23F4F | 4B | ghidra | callers(1): sub_FFF23F53 */
undefined1 sub_FFF23F4F(void)
{
 undefined1 uVar1;
 uVar1 = sub_FFF156B8();
 return uVar1;
}

/* @@ 0xFFF23F53 sub_FFF23F53 | 8B | ghidra | callers(0):  */
undefined1 sub_FFF23F53(void)
{
 undefined1 uVar1;
 sub_FFF15D58('\x01');
 uVar1 = sub_FFF23F4F();
 return uVar1;
}

/* @@ 0xFFF23F5B sub_FFF23F5B | 59B | ghidra | callers(0):  */
undefined4 sub_FFF23F5B(void)
{
 code *pcVar1;
 pcVar1 = sub_FFF16962;
 if ((DAT_00000542 == '\0') && (pcVar1 = sub_FFF23F4F, DAT_000005e6 != '\0')) {
  pcVar1 = sub_FFF23F53;
 }
 sub_FFF1EC50(pcVar1,pcVar1,0x25,0);
 sub_FFF4DE08();
 return 0;
}

/* @@ 0xFFF23F96 sub_FFF23F96 | 57B | ghidra | callers(0):  */
undefined4 sub_FFF23F96(void)
{
 bool bVar1;
 undefined4 uVar2;
 if (((DAT_00000542 == '\0') && (bVar1 = sub_FFF158B3(), !bVar1)) ||
  (uVar2 = 1, DAT_00000542 == '\x01')) {
  uVar2 = 4;
 }
 sub_FFF1EC50(sub_FFF23B7A,sub_FFF23B7A,0x25,0);
 return uVar2;
}

/* @@ 0xFFF23FCF sub_FFF23FCF | 46B | ghidra | callers(1): sub_FFF23DA8 */
undefined4 sub_FFF23FCF(void)
{
 undefined4 uVar1;
 if (DAT_00000540 == '\x12') {
  sub_FFF1578B();
 }
 else {
  if (DAT_00000540 != '\a') {
   uVar1 = sub_FFF15FF2();
   goto LAB_fff23ff2;
  }
  sub_FFF15713();
 }
 uVar1 = 1;
LAB_fff23ff2:
 sub_FFF14587('\x01');
 return uVar1;
}

/* @@ 0xFFF23FFD sub_FFF23FFD | 21B | ghidra | callers(0):  */
undefined4 sub_FFF23FFD(void)
{
 int iVar1;
 iVar1 = sub_FFF15BE8();
 if (iVar1 == 0) {
  sub_FFF14587('\x01');
  sub_FFF4DE08();
 }
 return 0;
}

/* @@ 0xFFF24012 sub_FFF24012 | 31B | ghidra | callers(0):  */
undefined4 sub_FFF24012(void)
{
 char cVar1;
 cVar1 = sub_FFF15BD4();
 if (cVar1 == '\0') {
  sub_FFF1D881();
  return 0;
 }
 sub_FFF1EC50(sub_FFF23FFD,0,0,0);
 return 1;
}

/* @@ 0xFFF24031 sub_FFF24031 | 44B | ghidra | callers(0):  */
undefined4 sub_FFF24031(void)
{
 int iVar1;
 undefined4 uVar2;
 iVar1 = sub_FFF161C6(0,(DAT_0000aafc & 0x40) != 0);
 uVar2 = 2;
 if (iVar1 != 0) {
  uVar2 = 1;
 }
 if ((DAT_0000aafc & 0x40) != 0) {
  uVar2 = 0;
 }
 return uVar2;
}

/* @@ 0xFFF2405D sub_FFF2405D | 44B | ghidra | callers(0):  */
undefined4 sub_FFF2405D(void)
{
 int iVar1;
 undefined4 uVar2;
 iVar1 = sub_FFF161C6(1,(DAT_0000aafc & 0x40) != 0);
 uVar2 = 2;
 if (iVar1 != 0) {
  uVar2 = 1;
 }
 if ((DAT_0000aafc & 0x40) != 0) {
  uVar2 = 0;
 }
 return uVar2;
}

/* @@ 0xFFF24089 sub_FFF24089 | 22B | ghidra | callers(0):  */
undefined4 sub_FFF24089(void)
{
 DAT_000005e8 = 0;
 sub_FFF14587('\0');
 sub_FFF4DE08();
 return 0;
}

/* @@ 0xFFF2409F sub_FFF2409F | 19B | ghidra | callers(0):  */
undefined4 sub_FFF2409F(void)
{
 sub_FFF1EC50(sub_FFF24089,sub_FFF24089,0x25,0);
 return 1;
}

/* @@ 0xFFF240B2 sub_FFF240B2 | 13B | ghidra | callers(0):  */
undefined4 sub_FFF240B2(void)
{
 DAT_000005f9 = 1;
 return 0;
}

/* @@ 0xFFF240BF sub_FFF240BF | 69B | ghidra | callers(0):  */
undefined4 sub_FFF240BF(void)
{
 int iVar1;
 DAT_000005f7 = (&LAB_fff9ace9)[(uint)DAT_000005e7 * 0xe + (uint)DAT_0000aafb];
 iVar1 = sub_FFF16573();
 if (iVar1 == 0) {
  if (DAT_000005e8 == '\x05') {
   sub_FFF145AE('\x01');
  }
  else {
   sub_FFF14587('\x01');
  }
  sub_FFF4DE08();
 }
 return 0;
}

/* @@ 0xFFF24104 sub_FFF24104 | 102B | ghidra | callers(0):  */
undefined4 sub_FFF24104(void)
{
 char cVar1;
 int iVar2;
 cVar1 = (&LAB_fff9ace9)[(uint)DAT_000005e7 * 0xe + (uint)DAT_0000aafb];
 if (cVar1 == -1) {
  sub_FFF1D881();
  return 0;
 }
 DAT_000005f9 = 2;
 sub_FFF4DE08();
 iVar2 = sub_FFF164FB(cVar1);
 if (iVar2 == 1) {
  sub_FFF1EC50(sub_FFF240B2,0,0,1);
  return 2;
 }
 sub_FFF1EC50(sub_FFF240BF,sub_FFF240BF,0x25,0);
 return 1;
}

/* @@ 0xFFF2416A sub_FFF2416A | 17B | ghidra | callers(1): sub_FFF23BB1 */
undefined4 sub_FFF2416A(void)
{
 sub_FFF16628();
 sub_FFF14587('\x01');
 sub_FFF4DE08();
 return 0;
}

/* @@ 0xFFF2417B sub_FFF2417B | 19B | ghidra | callers(0):  */
undefined4 sub_FFF2417B(void)
{
 sub_FFF1EC50(sub_FFF2416A,sub_FFF2416A,0x25,0);
 return 1;
}

/* @@ 0xFFF2418E sub_FFF2418E | 40B | ghidra | callers(0):  */
undefined4 sub_FFF2418E(void)
{
 sub_FFF1EC50(sub_FFF1ED0B,0,0,1);
 sub_FFF16738((uint)DAT_0000aafb);
 sub_FFF14587('\0');
 sub_FFF4DE08();
 return 1;
}

/* @@ 0xFFF241B6 sub_FFF241B6 | 37B | ghidra | callers(0):  */
undefined4 sub_FFF241B6(void)
{
 undefined4 uVar1;
 uVar1 = 2;
 if (DAT_0000aafb < 4) {
  sub_FFF167A1((uint)DAT_0000aafb);
  sub_FFF145AE('\x01');
  sub_FFF4DE08();
  uVar1 = 1;
 }
 return uVar1;
}

/* @@ 0xFFF241DB sub_FFF241DB | 26B | ghidra | callers(0):  */
bool sub_FFF241DB(void)
{
 sub_FFF167FC();
 sub_FFF145AE('\x01');
 sub_FFF4DE08();
 return (DAT_0000aafc & 0x40) == 0;
}

/* @@ 0xFFF241F5 sub_FFF241F5 | 26B | ghidra | callers(0):  */
bool sub_FFF241F5(void)
{
 sub_FFF167D7();
 sub_FFF145AE('\x01');
 sub_FFF4DE08();
 return (DAT_0000aafc & 0x40) == 0;
}

/* @@ 0xFFF2420F sub_FFF2420F | 26B | ghidra | callers(0):  */
bool sub_FFF2420F(void)
{
 sub_FFF16847();
 sub_FFF145AE('\x01');
 sub_FFF4DE08();
 return (DAT_0000aafc & 0x40) == 0;
}

/* @@ 0xFFF24229 sub_FFF24229 | 21B | ghidra | callers(0):  */
undefined4 sub_FFF24229(void)
{
 int iVar1;
 iVar1 = sub_FFF166C2();
 if (iVar1 == 0) {
  sub_FFF14587('\x01');
  sub_FFF4DE08();
 }
 return 0;
}

/* @@ 0xFFF2423E sub_FFF2423E | 45B | ghidra | callers(0):  */
undefined4 sub_FFF2423E(void)
{
 int iVar1;
 iVar1 = sub_FFF1681D();
 if (iVar1 == 0) {
  sub_FFF1EC50(sub_FFF24229,sub_FFF24229,0x25,0);
  return 1;
 }
 sub_FFF1EC50(sub_FFF1ED0B,0,0,1);
 return 2;
}

/* @@ 0xFFF2426B sub_FFF2426B | 17B | ghidra | callers(0):  */
undefined4 sub_FFF2426B(void)
{
 sub_FFF16812();
 sub_FFF14587('\x01');
 sub_FFF4DE08();
 return 0;
}

/* @@ 0xFFF2427C sub_FFF2427C | 19B | ghidra | callers(0):  */
undefined4 sub_FFF2427C(void)
{
 sub_FFF1EC50(sub_FFF2426B,sub_FFF2426B,0x25,0);
 return 1;
}

/* @@ 0xFFF2428F sub_FFF2428F | 65B | ghidra | callers(3): sub_FFF0FDA2, sub_FFF242D0, sub_FFF242F0 */
undefined4 sub_FFF2428F(uint param_1)
{
 uint uVar1;
 byte bVar2;
 undefined4 uVar3;
 uVar3 = 0;
 if ((DAT_0000af7b != 0) &&
  (uVar1 = (uint)DAT_0000af7a, bVar2 = sub_FFF1AD69(DAT_0000af7a,0,DAT_0000af7b,param_1 & 0xff),
  (int)(char)bVar2 != uVar1)) {
  DAT_0000af7a = bVar2;
  sub_FFF28759('\x02');
  sub_FFF4DE08();
  uVar3 = 1;
 }
 return uVar3;
}

/* @@ 0xFFF242D0 sub_FFF242D0 | 32B | ghidra | callers(0):  */
undefined4 sub_FFF242D0(void)
{
 int iVar1;
 undefined4 uVar2;
 iVar1 = sub_FFF2428F(0);
 uVar2 = 2;
 if (iVar1 != 0) {
  uVar2 = 1;
 }
 if ((DAT_0000aafc & 0x40) != 0) {
  uVar2 = 0;
 }
 return uVar2;
}

/* @@ 0xFFF242F0 sub_FFF242F0 | 32B | ghidra | callers(0):  */
undefined4 sub_FFF242F0(void)
{
 int iVar1;
 undefined4 uVar2;
 iVar1 = sub_FFF2428F(1);
 uVar2 = 2;
 if (iVar1 != 0) {
  uVar2 = 1;
 }
 if ((DAT_0000aafc & 0x40) != 0) {
  uVar2 = 0;
 }
 return uVar2;
}

/* @@ 0xFFF24310 sub_FFF24310 | 20B | ghidra | callers(0):  */
undefined4 sub_FFF24310(void)
{
 DAT_0000af79 = 0;
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 return 0;
}

/* @@ 0xFFF24324 sub_FFF24324 | 19B | ghidra | callers(0):  */
undefined4 sub_FFF24324(void)
{
 sub_FFF1EC50(sub_FFF24310,sub_FFF24310,0x25,0);
 return 4;
}

/* @@ 0xFFF24337 sub_FFF24337 | 7B | ghidra | callers(0):  */
undefined4 sub_FFF24337(void)
{
 sub_FFF34AA5();
 return 4;
}

/* @@ 0xFFF2433E sub_FFF2433E | 72B | ghidra | callers(1): sub_FFF28C7C */
void sub_FFF2433E(void)
{
 bool bVar1;
 bool bVar2;
 if (((DAT_0000c0cf & 4) != 0) || ((DAT_0000aa3f._0_1_ & 0x20) == 0)) {
  bVar1 = sub_FFF2103B();
  bVar2 = (DAT_0000d5a8 & 1) != 0;
  if (!bVar1) {
   bVar2 = (DAT_0000b5b6 & 0x40) != 0 || bVar2;
  }
  if (bVar2 != ((DAT_0000d5a8 & 0x40) != 0)) {
   sub_FFF21A70();
   return;
  }
 }
 return;
}

/* @@ 0xFFF24386 sub_FFF24386 | 36B | ghidra | callers(11): sub_FFF0BD6A, sub_FFF0BDC3, sub_FFF0F3EF, sub_FFF0F487, sub_FFF107BA */
undefined4 sub_FFF24386(void)
{
 undefined4 in_R1;
 DAT_0000ab02 = DAT_0000ab02 | 0x80;
 if ((DAT_0000d602 != '\0') && (DAT_0000d602 != '\x01')) {
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
  DAT_0000d602 = '\0';
 }
 return in_R1;
}

/* @@ 0xFFF243AA sub_FFF243AA | 236B | ghidra | callers(1): sub_FFF28C7C */
void sub_FFF243AA(void)
{
 bool bVar1;
 if (((DAT_0000ab02 & 0x80) == 0) && ((DAT_0000d5a8 & 0x80) == 0)) {
  if (DAT_0000c33b != 0) {
   if (9 < DAT_0000da6d) {
    DAT_0000da6d = DAT_0000da6d - 10;
    DAT_00003416 = DAT_00003416 + 1;
    if ((uint)DAT_00003416 < (uint)*(ushort *)(&DAT_fff8c9d0 + (uint)DAT_0000c33b * 2)) {
     if ((int)((uint)*(ushort *)(&DAT_fff8c9d0 + (uint)DAT_0000c33b * 2) - (uint)DAT_00003416)
       < 0xb) {
      DAT_0000aefc = '\0';
      sub_FFF24EDF(5,0);
      sub_FFF05BD0(0x13);
     }
    }
    else {
     DAT_0000ab01 = '\x01';
    }
   }
   if ((DAT_0000ab01 != '\0') && (bVar1 = sub_FFF68CCA(), !bVar1)) {
    sub_FFF1CF3E('\0');
    return;
   }
  }
 }
 else {
  DAT_0000ab02 = DAT_0000ab02 & 0x7f;
  DAT_0000da6d = 0;
  DAT_0000ab01 = '\0';
  DAT_00003416 = 0;
  if ((DAT_0000aefa == '\x05') && (DAT_0000aefc == '\0')) {
   sub_FFF24F2D();
   return;
  }
 }
 return;
}

/* @@ 0xFFF24496 sub_FFF24496 | 20B | ghidra | callers(4): sub_FFF067C5, sub_FFF1B771, sub_FFF1B9B1, sub_FFF244AA */
void sub_FFF24496(void)
{
 DAT_0000ab17 = DAT_0000ab17 & 0x3f;
 DAT_0000da45._0_1_ = 0;
 return;
}

/* @@ 0xFFF244AA sub_FFF244AA | 152B | ghidra | callers(6): sub_FFF067C5, sub_FFF1C24C, sub_FFF1C280, sub_FFF28C7C, sub_FFF28ED0 */
void sub_FFF244AA(char param_1)
{
 byte bVar1;
 int iVar2;
 bool bVar3;
 iVar2 = 0;
 if ((DAT_0000ab19 != '\0') && (bVar3 = sub_FFF68CCA(), !bVar3)) {
  sub_FFF1CF3E('\0');
 }
 bVar3 = (DAT_0000ab17 & 0x80) == 0;
 bVar1 = DAT_0008c041;
 if ((bVar1 & 1) != 0) {
  if (bVar3) {
   if (2 < DAT_0000da45._0_1_) {
    DAT_0000ab17 = DAT_0000ab17 | 0x80;
   }
  }
  else if ((DAT_0000ab17 & 0x40) != 0) {
   if (param_1 != '\0') {
    sub_FFF24564();
   }
   sub_FFF24386();
   iVar2 = 1;
  }
  goto LAB_fff24539;
 }
 DAT_0000d5a8 = DAT_0000d5a8 & 0xdf;
 if (!bVar3) {
  if ((DAT_0000ab17 & 0x40) != 0) {
   iVar2 = sub_FFF24545();
   goto LAB_fff24539;
  }
  iVar2 = sub_FFF24542();
  if (iVar2 != 0) goto LAB_fff24539;
  DAT_0000ab17 = DAT_0000ab17 | 0x40;
 }
 DAT_0000da45._0_1_ = 0;
LAB_fff24539:
 if (iVar2 != 0) {
  sub_FFF24496();
 }
 return;
}

/* @@ 0xFFF24542 sub_FFF24542 | 3B | ghidra | callers(1): sub_FFF244AA */
undefined4 sub_FFF24542(void)
{
 return 0;
}

/* @@ 0xFFF24545 sub_FFF24545 | 31B | ghidra | callers(1): sub_FFF244AA */
undefined4 sub_FFF24545(void)
{
 undefined4 uVar1;
 bool bVar2;
 uVar1 = 0;
 if (0x31 < DAT_0000da45._0_1_) {
  bVar2 = sub_FFF68CCA();
  if (!bVar2) {
   sub_FFF1CF3E('\x01');
  }
  uVar1 = 1;
 }
 return uVar1;
}

/* @@ 0xFFF24564 sub_FFF24564 | 1B | ghidra | callers(1): sub_FFF244AA */
void sub_FFF24564(void)
{
 return;
}

/* @@ 0xFFF24565 sub_FFF24565 | 3B | ghidra | callers(5): sub_FFF1EDBE, sub_FFF1EE5B, sub_FFF1F179, sub_FFF1F1C9, sub_FFF1F69A */
undefined4 sub_FFF24565(void)
{
 return 0;
}

/* @@ 0xFFF24568 sub_FFF24568 | 15B | ghidra | callers(5): sub_FFF0352E, sub_FFF03592, sub_FFF035C6, sub_FFF035FA, sub_FFF03691 */
bool sub_FFF24568(void)
{
 return DAT_0000ab08 == '0';
}

/* @@ 0xFFF24577 sub_FFF24577 | 262B | ghidra | callers(1): sub_FFF1CB43 */
void sub_FFF24577(void)
{
 byte bVar1;
 DAT_0000b980 = 0;
 DAT_0000aef5 = 0;
 DAT_0000aef7 = 0;
 DAT_0000aef8 = 1;
 DAT_0000ab19 = 0;
 DAT_0008824a = 0;
 sub_FFF05B8D(1,5,'\x01');
 bVar1 = DAT_0008824c;
 if ((bVar1 & 0x38) != 0) {
  bVar1 = DAT_0008824c;
  DAT_0008824c = bVar1 & 199;
  do {
   bVar1 = DAT_0008824c;
  } while ((bVar1 & 0x38) != 0);
 }
 DAT_0008824e = 0xf2;
 DAT_0008824f = 0x10;
 bVar1 = DAT_0008c062;
 DAT_0008c062 = bVar1 | 0x20;
 DAT_0008824a = 0x30;
 bVar1 = DAT_00087381;
 DAT_00087381 = bVar1 & 0xf8 | 3;
 bVar1 = DAT_00087381;
 DAT_00087381 = bVar1 & 0xf8 | 3;
 bVar1 = DAT_00087381;
 DAT_00087381 = bVar1 & 0xf8 | 3;
 bVar1 = DAT_0008824c;
 if ((bVar1 & 0x38) != 0) {
  bVar1 = DAT_0008824c;
  DAT_0008824c = bVar1 & 199;
  do {
   bVar1 = DAT_0008824c;
  } while ((bVar1 & 0x38) != 0);
 }
 bVar1 = DAT_000870db;
 DAT_000870db = bVar1 & 0xfe;
 bVar1 = DAT_0008721b;
 DAT_0008721b = bVar1 | 8;
 bVar1 = DAT_000870da;
 DAT_000870da = bVar1 & 0xfe;
 bVar1 = DAT_0008721b;
 DAT_0008721b = bVar1 | 4;
 bVar1 = DAT_0008824a;
 DAT_0008824a = bVar1 | 0x40;
 return;
}

/* @@ 0xFFF2467D sub_FFF2467D | 126B | ghidra | callers(1): sub_FFF1CB43 */
void sub_FFF2467D(void)
{
 DAT_0000b980 = DAT_0000b980 | 0xa0;
 DAT_0000da2c = 0;
 DAT_0000da16._1_1_ = 5;
 DAT_0000ab18 = 1;
 DAT_0000aef8 = 1;
 DAT_0000da3f._0_1_ = 0;
 DAT_0000c431 = 0;
 do {
  sub_FFF246FB();
  if ((DAT_0000b980 & 0x80) == 0) goto LAB_fff246d7;
 } while (DAT_0000da2c < 0x4b);
 DAT_0000ab18 = 0;
 DAT_0000b980 = DAT_0000b980 & 0x7f;
LAB_fff246d7:
 DAT_0000b980 = DAT_0000b980 & 0xfb;
 DAT_0000da2c = 0;
 while (((sub_FFF246FB(), (DAT_0000b980 & 0x20) != 0 || ((DAT_0000b980 & 2) != 0)) ||
    ((DAT_0000b980 & 4) == 0))) {
  if (0xb < DAT_0000da2c) {
   return;
  }
 }
 return;
}

/* @@ 0xFFF246FB sub_FFF246FB | 169B | ghidra | callers(12): sub_FFF18C26, sub_FFF18C60, sub_FFF1B9B1, sub_FFF1C175, sub_FFF1C24C */
void sub_FFF246FB(void)
{
 if ((DAT_0000b980 & 2) == 0) {
  if ((DAT_0000b980 & 0x40) == 0) {
   if ((DAT_0000b980 & 0x80) == 0) {
    if ((DAT_0000b980 & 0x20) == 0) {
     if (((DAT_0000b980 & 0x10) == 0) && ((DAT_0000d5ab & 1) == 0)) {
      if ((DAT_0000b980 & 8) != 0) {
       sub_FFF24930();
      }
     }
     else {
      sub_FFF24804();
     }
    }
    else {
     sub_FFF247C8();
    }
   }
   else {
    sub_FFF247B2();
   }
  }
  else {
   sub_FFF247A4();
  }
 }
 if (DAT_0000aef8 != '\0') {
  DAT_0000aef8 = 0;
  DAT_0000ab19 = 0;
  DAT_0000da3f._0_1_ = 0;
  return;
 }
 if ((DAT_0000c431 == '\0') || (DAT_0000b5a8 == '\x03')) {
  DAT_0000da3f._0_1_ = 0;
  DAT_0000ab19 = 0;
 }
 else if (0x36 < DAT_0000da3f._0_1_) {
  DAT_0000ab19 = 1;
  return;
 }
 return;
}

/* @@ 0xFFF247A4 sub_FFF247A4 | 33B | ghidra | callers(2): sub_FFF246FB, sub_FFF247B2 */
void sub_FFF247A4(void)
{
 DAT_0000b980 = DAT_0000b980 & 0xbf;
 sub_FFF24955(0xf1);
 return;
}

/* @@ 0xFFF247B2 sub_FFF247B2 | 41B | ghidra | callers(1): sub_FFF246FB */
void sub_FFF247B2(void)
{
 if ((byte)DAT_0000da16 < 5) {
  return;
 }
 DAT_0000da16._1_1_ = 0;
 sub_FFF24955(0xf0);
 return;
}

/* @@ 0xFFF247C8 sub_FFF247C8 | 60B | ghidra | callers(1): sub_FFF246FB */
void sub_FFF247C8(void)
{
 undefined1 *puVar1;
 undefined1 *puVar2;
 int iVar3;
 DAT_0000b980 = DAT_0000b980 & 0xcf;
 DAT_0000d5ab = DAT_0000d5ab & 0xfe;
 DAT_0000aef7 = 0;
 puVar1 = &DAT_0000b5c8;
 puVar2 = &DAT_0000b1f0;
 for (iVar3 = 0x3b8; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = puVar2 + 1;
 }
 sub_FFF24968(0,&DAT_0000b5c8,0x3b8);
 return;
}

