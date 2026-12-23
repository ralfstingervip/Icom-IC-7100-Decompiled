/* @@ 0xFFF65FF8 sub_FFF65FF8 | 209B | ghidra | callers(4): sub_FFF1FE36, sub_FFF68738, sub_FFF68949, sub_FFF6BC85 */
undefined4
sub_FFF65FF8(char *param_1,undefined2 param_2,byte param_3,uint param_4,uint param_5,
      undefined4 param_6)
{
 char cVar1;
 undefined4 uVar2;
 char *pcVar3;
 undefined1 *puVar4;
 int iVar5;
 uVar2 = 1;
 if ((((DAT_00011a24 == '\x03') || (DAT_00011a24 == '\x04')) && (DAT_00001ab9 == '\0')) &&
  (DAT_00001ab8 == '\0')) {
  sub_FFF3DA0B();
  sub_FFF4F318();
  pcVar3 = &DAT_00011baf;
  iVar5 = -1;
  do {
   if (iVar5 == 0) break;
   cVar1 = *param_1;
   param_1 = param_1 + 1;
   *pcVar3 = cVar1;
   pcVar3 = pcVar3 + 1;
   iVar5 = iVar5 + -1;
  } while (cVar1 != '\0');
  DAT_00011ad8 = DAT_00011ad8 & 0x7f | 0x40;
  puVar4 = &DAT_00001b0c;
  for (iVar5 = 0x87; iVar5 != 0; iVar5 = iVar5 + -1) {
   *puVar4 = 0x20;
   puVar4 = puVar4 + 1;
  }
  DAT_00001aee = 0xffff;
  puVar4 = &DAT_00011ad9;
  for (iVar5 = 0x10; iVar5 != 0; iVar5 = iVar5 + -1) {
   *puVar4 = 0x20;
   puVar4 = puVar4 + 1;
  }
  if ((param_3 & 1) == 0) {
   DAT_00001ad0 = DAT_00001ad0 & 0xbf;
  }
  else {
   DAT_00001ad0 = DAT_00001ad0 | 0x40;
  }
  if ((param_4 & 1) == 0) {
   DAT_00001ad0 = DAT_00001ad0 & 0xdf;
  }
  else {
   DAT_00001ad0 = DAT_00001ad0 | 0x20;
  }
  if ((param_5 & 0x1000000) == 0) {
   DAT_00001ad0 = DAT_00001ad0 & 0xef;
  }
  else {
   DAT_00001ad0 = DAT_00001ad0 | 0x10;
  }
  DAT_00001ad0 = DAT_00001ad0 & 0x7f;
  DAT_00001acc = param_6;
  DAT_00001ad4 = 0;
  DAT_00001aba = 0xffff;
  if (param_3 != 0) {
   DAT_00001aba = param_2;
  }
  DAT_00001ac8 = 0;
  DAT_00001ba8 = 0;
  DAT_00001ba5 = 0;
  DAT_0000d5ab = DAT_0000d5ab | 0x50;
  _DAT_00001ab8 = 1;
  uVar2 = 0;
  DAT_00001abc = DAT_00001aba;
 }
 return uVar2;
}

/* @@ 0xFFF660C9 sub_FFF660C9 | 20B | ghidra | callers(3): sub_FFF680B6, sub_FFF6BCCA, sub_FFF6BEEC */
void sub_FFF660C9(void)
{
 DAT_0000d5ab = DAT_0000d5ab | 0x50;
 DAT_00001ab9 = 2;
 return;
}

/* @@ 0xFFF660DD sub_FFF660DD | 26B | ghidra | callers(1): sub_FFF6BCC6 */
void sub_FFF660DD(void)
{
 if (DAT_00001ab9 != '\x01') {
  DAT_0000d5ab = DAT_0000d5ab | 0x50;
  DAT_00001ab9 = '\x01';
 }
 return;
}

/* @@ 0xFFF660F7 sub_FFF660F7 | 97B | ghidra | callers(3): sub_FFF6BCEC, sub_FFF6BD59, sub_FFF6BD78 */
void sub_FFF660F7(uint param_1,int param_2)
{
 int iVar1;
 if ((((DAT_00011ad8 & 0x40) == 0) && (DAT_00001ab9 != '\x03')) && (DAT_00001ab9 != '\x04')) {
  if ((param_1 & 1) == 0) {
   DAT_00001ad0 = DAT_00001ad0 & 0xfb;
  }
  else {
   DAT_00001ad0 = DAT_00001ad0 | 4;
  }
  if (DAT_00001ab9 == '\x01') {
   DAT_00001ad0 = DAT_00001ad0 | 8;
  }
  else {
   DAT_00001ad0 = DAT_00001ad0 & 0xf7;
  }
  if ((param_2 == -0x7fffffff) || (param_2 == 0x7fffffff)) {
   DAT_00001ad4 = param_2;
  }
  else {
   iVar1 = param_2 + -9;
   if (-1 < param_2) {
    iVar1 = param_2 + 9;
   }
   DAT_00001ad4 = iVar1 / 10;
  }
  DAT_0000d5ab = DAT_0000d5ab | 0x50;
  DAT_00001ab9 = '\x04';
 }
 return;
}

/* @@ 0xFFF66158 sub_FFF66158 | 93B | ghidra | callers(4): sub_FFF6BCEC, sub_FFF6BD3E, sub_FFF6BD4F, sub_FFF6BDA3 */
void sub_FFF66158(int param_1)
{
 int iVar1;
 if ((DAT_00001ab9 == '\x01') || (DAT_00001ab9 == '\x02')) {
  if ((param_1 == -0x7fffffff) || (param_1 == 0x7fffffff)) {
   DAT_00001ad4 = param_1;
  }
  else {
   iVar1 = param_1 + -9;
   if (-1 < param_1) {
    iVar1 = param_1 + 9;
   }
   DAT_00001ad4 = iVar1 / 10;
  }
  if ((DAT_00001ad4 == 0) && (DAT_00001ad4 = -1, -1 < param_1)) {
   DAT_00001ad4 = 1;
  }
  if (DAT_00001ab9 == '\x01') {
   DAT_00001ad0 = DAT_00001ad0 | 8;
  }
  else {
   DAT_00001ad0 = DAT_00001ad0 & 0xf7;
  }
  DAT_0000d5ab = DAT_0000d5ab | 0x50;
  DAT_00001ab9 = '\x03';
 }
 return;
}

/* @@ 0xFFF661B5 sub_FFF661B5 | 26B | ghidra | callers(10): sub_FFF1CC36, sub_FFF29139, sub_FFF64B25, sub_FFF680B6, sub_FFF6846E */
void sub_FFF661B5(void)
{
 if (DAT_00001ab9 != '\0') {
  DAT_0000d5ab = DAT_0000d5ab | 0x50;
  DAT_00001ab9 = '\0';
 }
 return;
}

/* @@ 0xFFF661CF sub_FFF661CF | 75B | ghidra | callers(4): sub_FFF0C94B, sub_FFF1CC36, sub_FFF29139, sub_FFF69CA2 */
undefined4 sub_FFF661CF(void)
{
 int iVar1;
 undefined4 uVar2;
 uVar2 = 0;
 if ((((DAT_00011ad0 == '\0') && (iVar1 = sub_FFF63129(), iVar1 < 1)) && (DAT_00011ad7 == '\0')) &&
  (((DAT_00001ab8 == '\0' && (DAT_00011be1 == '\0')) && (iVar1 = sub_FFF645EF(), iVar1 < 1)))) {
  uVar2 = 1;
 }
 return uVar2;
}

/* @@ 0xFFF6621A sub_FFF6621A | 54B | ghidra | callers(0):  */
undefined4 sub_FFF6621A(void)
{
 int iVar1;
 undefined4 uVar2;
 uVar2 = 0;
 if ((((DAT_00001ab8 == '\0') && (DAT_00011be1 == '\0')) && (iVar1 = sub_FFF645EF(), iVar1 < 1)) &&
  (DAT_00011c1a == '\0')) {
  uVar2 = 1;
 }
 return uVar2;
}

/* @@ 0xFFF66250 sub_FFF66250 | 27B | ghidra | callers(6): sub_FFF21FFB, sub_FFF6626B, sub_FFF66283, sub_FFF6637D, sub_FFF6A95A */
void sub_FFF66250(void)
{
 DAT_00011ad4 = 0;
 DAT_00011ad5 = 0;
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 return;
}

/* @@ 0xFFF6626B sub_FFF6626B | 24B | ghidra | callers(18): sub_FFF222FA, sub_FFF2237E, sub_FFF2A90F, sub_FFF2A9CC, sub_FFF2AB96 */
void sub_FFF6626B(void)
{
 if ((DAT_00011ad5 == '\0') || ((DAT_0000da85 & 0x10) != 0)) {
  return;
 }
 sub_FFF66250();
 return;
}

/* @@ 0xFFF66283 sub_FFF66283 | 52B | ghidra | callers(9): sub_FFF0C1C0, sub_FFF0C2E8, sub_FFF0C3B9, sub_FFF0D799, sub_FFF0D83B */
void sub_FFF66283(char param_1,char param_2)
{
 sub_FFF66250();
 DAT_00011ad6 = 0;
 if (param_2 != '\0') {
  DAT_00001e80 = 1;
 }
 if (param_1 != '\0') {
  DAT_0000c3e3 = 0;
 }
 return;
}

/* @@ 0xFFF662B7 sub_FFF662B7 | 40B | ghidra | callers(1): sub_FFF6BE08 */
void sub_FFF662B7(char *param_1,undefined1 *param_2)
{
 char cVar1;
 char *pcVar2;
 int iVar3;
 DAT_00001ad0 = DAT_00001ad0 | 2;
 pcVar2 = &DAT_00011be2;
 iVar3 = -1;
 do {
  if (iVar3 == 0) break;
  cVar1 = *param_1;
  param_1 = param_1 + 1;
  *pcVar2 = cVar1;
  pcVar2 = pcVar2 + 1;
  iVar3 = iVar3 + -1;
 } while (cVar1 != '\0');
 DAT_00001e7c = param_2;
 *param_2 = 0;
 return;
}

/* @@ 0xFFF662DF sub_FFF662DF | 63B | ghidra | callers(3): sub_FFF6637D, sub_FFF6846E, sub_FFF6AFB8 */
void sub_FFF662DF(void)
{
 DAT_00011ad4 = 1;
 DAT_00011c35 = 0xff;
 DAT_00011c34 = 0xff;
 DAT_00011c38 = 0;
 DAT_00011c14 = 0xff;
 DAT_00011c15 = 0xff;
 DAT_00011c1b = 0;
 return;
}

/* @@ 0xFFF6631E sub_FFF6631E | 65B | ghidra | callers(3): sub_FFF3D58B, sub_FFF6637D, sub_FFF6ED05 */
undefined4 sub_FFF6631E(void)
{
 bool bVar1;
 undefined4 uVar2;
 uVar2 = 0;
 if ((((((((DAT_0000da7e & 0x80) != 0) || ((DAT_0000da7e & 0x40) != 0)) ||
    ((DAT_0000da7e & 0x20) != 0)) ||
    (((DAT_0000da7e & 0x10) != 0 || ((DAT_0000da7e & 8) != 0)))) ||
   (((DAT_0000da7e & 4) != 0 || (((DAT_0000da7f & 0x10) != 0 || ((DAT_0000da7f & 4) != 0))))))
   || (((DAT_0000da7f & 2) != 0 || ((DAT_0000da7f & 1) != 0)))) &&
  (bVar1 = sub_FFF3E4C5(), !bVar1)) {
  uVar2 = 1;
 }
 return uVar2;
}

/* @@ 0xFFF6635F sub_FFF6635F | 30B | ghidra | callers(2): sub_FFF67535, sub_FFF68590 */
undefined4 sub_FFF6635F(void)
{
 undefined4 uVar1;
 if ((DAT_0000c3e3 == '\x01') || (uVar1 = 0, DAT_00011ad4 == '\x01')) {
  uVar1 = 1;
 }
 return uVar1;
}

/* @@ 0xFFF6637D sub_FFF6637D | 557B | ghidra | callers(1): sub_FFF64DFE */
void sub_FFF6637D(void)
{
 bool bVar2;
 bool bVar3;
 int iVar1;
 char cVar4;
 byte bVar5;
 undefined *puVar6;
 if ((DAT_0000c3e2 != '\x01') || (DAT_0000dae6 != '\0')) {
  if (DAT_00011ad5 == '\0') {
   return;
  }
  goto LAB_fff665a4;
 }
 if ((((((DAT_00011ad4 != '\0') || (DAT_00011ad5 == '\x02')) || ((DAT_0000da85 & 0x10) == 0)) ||
   ((iVar1 = sub_FFF6631E(), iVar1 != 1 || (DAT_00011c1e != '\0')))) ||
   ((cVar4 = sub_FFF659B1(1), cVar4 != '\0' ||
   ((cVar4 = sub_FFF659B1(5), cVar4 != '\0' || (cVar4 = sub_FFF659B1(9), cVar4 != '\0')))))) ||
  ((bVar2 = sub_FFF68CB4(), bVar2 ||
   ((iVar1 = sub_FFF3C35B(0x72), iVar1 != 0 || (iVar1 = sub_FFF3C35B(0x73), iVar1 != 0)))))) {
  if (DAT_00011ad5 == '\x02') goto LAB_fff6643c;
 }
 else {
  DAT_0000da77 = 'd';
  DAT_0000370e = 0;
  DAT_00011c31 = '\x01';
  DAT_00011c36 = -1;
  DAT_00011ad5 = '\x02';
LAB_fff6643c:
  bVar2 = sub_FFF6B3C0(0xe);
  if (!bVar2) {
   DAT_00002108 = DAT_0000d3bf;
   DAT_00011c37 = DAT_0000d5f2 & 0xf;
   sub_FFF662DF();
   DAT_00011ad5 = '\x01';
  }
 }
 if (DAT_00011ad5 == '\0') {
  return;
 }
 if (((DAT_0000da85 & 0x10) != 0) &&
  ((DAT_00011c31 != '\0' || (iVar1 = sub_FFF6631E(), iVar1 == 1)))) {
  DAT_0000da77 = 100;
  DAT_00002108 = DAT_0000d3bf;
  DAT_00011c37 = DAT_0000d5f2 & 0xf;
  DAT_0000370e = 0;
  DAT_00011c31 = 1;
  return;
 }
 bVar3 = sub_FFF1391E();
 iVar1 = sub_FFF36DD6();
 bVar2 = false;
 puVar6 = (undefined *)(DAT_00002108 - DAT_0000d3bf);
 if (DAT_00002108 <= DAT_0000d3bf) {
  puVar6 = (undefined *)-(int)puVar6;
 }
 if (((DAT_00011c36 != -1) && (((DAT_00011c36 == '\0' || (iVar1 != 0)) && (bVar3)))) &&
  (iVar1 == 0)) {
  bVar2 = true;
 }
 DAT_00011c36 = (char)iVar1;
 DAT_00011c31 = '\0';
 if (((puVar6 < &DAT_00001388) || (iVar1 != 0)) &&
  ((((uint)DAT_00011c37 == (DAT_0000d5f2 & 0xf) ||
   ((cVar4 = sub_FFF0E479((uint)DAT_00011c37), cVar4 == '\x01' &&
    (cVar4 = sub_FFF0E479(DAT_0000d5f2 & 0xf), cVar4 == '\x01')))) || (iVar1 != 0)))) {
  if (bVar2) {
   bVar5 = sub_FFF0E479(DAT_0000d5f2 & 0xf);
   if (bVar5 < 4) {
    if ((DAT_0000d5a8 & 0x40) != 0) {
     DAT_0000370e = 0;
    }
    if (5999 < DAT_0000370e) {
     sub_FFF66250();
    }
   }
   DAT_0000da77 = 100;
   return;
  }
  if (DAT_0000da77 != '\0') {
   return;
  }
 }
LAB_fff665a4:
 sub_FFF66250();
 return;
}

/* @@ 0xFFF665AA sub_FFF665AA | 60B | ghidra | callers(18): sub_FFF5D853, sub_FFF5DB98, sub_FFF5F01A, sub_FFF5F3E3, sub_FFF5FFF0 */
void sub_FFF665AA(undefined1 *param_1)
{
 *param_1 = DAT_00011c39;
 param_1[1] = DAT_00011c3a;
 param_1[2] = DAT_00011c3b;
 param_1[3] = DAT_00011c3c;
 param_1[4] = DAT_00011c3d;
 param_1[5] = DAT_00011c3e;
 param_1[6] = DAT_00011c3f;
 return;
}

/* @@ 0xFFF665E6 sub_FFF665E6 | 450B | ghidra | callers(1): sub_FFF6760A */
void sub_FFF665E6(char param_1)
{
 uint uVar1;
 uint uVar2;
 uint uVar3;
 uint uVar4;
 uint uVar5;
 char cVar7;
 int iVar6;
 uint uVar8;
 undefined *puVar9;
 sub_FFF395DA(&DAT_00011c39);
 if ((DAT_0000dae6 != '\0') && (DAT_00011ad7 == '\0')) {
  return;
 }
 uVar8 = 0;
 if ((param_1 == '\0') && (DAT_00011a27 == '\0')) {
  uVar1 = (uint)DAT_00011c39;
  uVar2 = (uint)DAT_00011c3a;
  uVar3 = (uint)DAT_00011c3b;
  puVar9 = (undefined *)0x0;
  if (DAT_00011ad7 != '\0') {
   puVar9 = sub_FFF66A1D();
  }
  if ((puVar9 != (undefined *)0x0) && (puVar9[1] == '\0')) {
   uVar8 = sub_FFF1A9C9((uint)(byte)puVar9[3]);
   uVar4 = sub_FFF1A9C9((uint)(byte)puVar9[4]);
   uVar5 = sub_FFF1A9C9((uint)(byte)puVar9[5]);
   uVar8 = uVar8 * 0x1000000 + uVar4 * 0x10000 + uVar5 * 0x100;
  }
  if ((puVar9 == (undefined *)0x0) || (puVar9[1] != '\0')) {
   uVar8 = uVar1 * 0x1000000 + uVar2 * 0x10000 + uVar3 * 0x100;
  }
  if ((DAT_00011a25 == '\0') && (iVar6 = sub_FFF63129(), iVar6 < 1)) {
   DAT_00011c32 = '\0';
  }
  else if (DAT_00011c32 != '\0') goto LAB_fff6671b;
  if (((DAT_00011af0 == '\0') && (DAT_00011ad6 == '\0')) && (DAT_00001810 != 0xffffffff)) {
   if (uVar8 == (DAT_00001810 & 0xffffff00)) {
    if ((DAT_00001810 & 0xff) == (uint)DAT_000116a7) goto LAB_fff6671b;
    if ((DAT_00011a25 == '\0') && (DAT_00011ad0 == '\0')) {
     DAT_00011a25 = '\x02';
    }
   }
   else if ((DAT_00011a25 == '\0') && (DAT_00011ad0 == '\0')) {
    DAT_00011a25 = '\x01';
   }
   DAT_00011c32 = '\x01';
  }
 }
LAB_fff6671b:
 cVar7 = sub_FFF3942F();
 if (((cVar7 != '\0') &&
   (((DAT_00011ad7 == '\0' || (DAT_00011ad0 != '\x01')) && (DAT_0000c0d9 != 0x36)))) &&
  ((DAT_0000c0d9 != 0x34 && (DAT_0000c0d9 != 0x35)))) {
  if ((param_1 == '\0') && ((DAT_000116a8 != '\0' && (iVar6 = sub_FFF63129(), iVar6 < 1)))) {
   sub_FFF630CD(DAT_00011c33,uVar8);
   return;
  }
  if (((param_1 == '\0') && (iVar6 = sub_FFF63129(), iVar6 < 1)) && (DAT_00011a25 != '\0')) {
   DAT_00011c33 = DAT_00011a25;
   sub_FFF630CD(DAT_00011a25,uVar8);
   DAT_00011a25 = '\0';
  }
 }
 return;
}

/* @@ 0xFFF667A8 sub_FFF667A8 | 14B | ghidra | callers(2): sub_FFF659E9, sub_FFF67380 */
void sub_FFF667A8(void)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = &DAT_000020f0;
 for (iVar2 = 10; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0xff;
  puVar1 = puVar1 + 1;
 }
 return;
}

/* @@ 0xFFF667B6 sub_FFF667B6 | 342B | ghidra | callers(2): sub_FFF66CAF, sub_FFF66E0D */
void sub_FFF667B6(undefined1 param_1,char param_2)
{
 uint uVar1;
 int iVar2;
 byte *pbVar3;
 char *pcVar4;
 byte *pbVar5;
 uint uVar6;
 uint uVar7;
 byte bVar8;
 int iVar9;
 byte *pbVar10;
 char *pcVar11;
 undefined2 uVar12;
 byte local_24;
 byte local_23;
 byte local_22;
 byte local_20;
 byte local_1f;
 byte local_1e;
 byte local_1c [4];
 byte local_18;
 undefined1 local_17;
 undefined1 local_16;
 uVar1 = (uint)DAT_000020f9;
 if (uVar1 == 0xff) {
  uVar7 = 0;
  uVar1 = 0;
  uVar6 = 0;
  do {
   while ((byte)(&DAT_000020f0)[uVar7] == uVar6) {
    uVar1 = uVar1 + 1 & 0xff;
    uVar6 = uVar1;
    uVar7 = 0;
   }
   uVar7 = uVar7 + 1 & 0xff;
  } while (uVar7 < 10);
  bVar8 = 0;
  uVar7 = 0;
  pcVar11 = &DAT_000020f0;
  do {
   if (*pcVar11 == -1) break;
   bVar8 = bVar8 + 1;
   uVar7 = uVar7 + 1;
   pcVar11 = pcVar11 + 1;
  } while (bVar8 < 10);
  (&DAT_000020f0)[uVar7 & 0xff] = (char)uVar1;
 }
 iVar9 = uVar1 * 0x3c;
 sub_FFF665AA(&local_24);
 uVar1 = sub_FFF1A958((uint)local_24);
 (&DAT_00001e9b)[iVar9] = (char)uVar1;
 uVar1 = sub_FFF1A958((uint)local_23);
 (&DAT_00001e9c)[iVar9] = (char)uVar1;
 uVar1 = sub_FFF1A958((uint)local_22);
 (&DAT_00001e9d)[iVar9] = (char)uVar1;
 uVar1 = sub_FFF1A958((uint)local_20);
 (&DAT_00001e9e)[iVar9] = (char)uVar1;
 uVar1 = sub_FFF1A958((uint)local_1f);
 (&DAT_00001e9f)[iVar9] = (char)uVar1;
 uVar1 = sub_FFF1A958((uint)local_1e);
 (&DAT_00001ea0)[iVar9] = (char)uVar1;
 if (param_2 != '\0') goto LAB_fff668ef;
 pcVar11 = &DAT_00001e9b + iVar9;
 uVar12 = 0x6866;
 iVar2 = sub_FFF7B5FB(pcVar11,&DAT_000020fa,6);
 if (iVar2 == 0) {
  pbVar10 = &DAT_00001e9e + iVar9;
  pbVar3 = local_1c;
  pbVar5 = pbVar10;
  for (iVar2 = 3; iVar2 != 0; iVar2 = iVar2 + -1) {
   *pbVar3 = *pbVar5;
   pbVar3 = pbVar3 + 1;
   pbVar5 = pbVar5 + 1;
  }
  local_1c[2] = local_1c[2] + 1;
  if (0x3b < local_1c[2]) {
   local_1c[2] = 0;
   local_1c[1] = local_1c[1] + 1;
   if (0x3b < local_1c[1]) {
    local_1c[1] = 0;
    local_1c[0] = local_1c[0] + 1;
    if (0x17 < local_1c[0]) {
     local_18 = (&DAT_00001e9d)[iVar9];
     local_17 = (&DAT_00001e9c)[iVar9];
     local_16 = (&DAT_00001e9b)[iVar9];
     pbVar5 = pbVar10;
     for (iVar2 = 3; iVar2 != 0; iVar2 = iVar2 + -1) {
      *pbVar5 = 0;
      pbVar5 = pbVar5 + 1;
     }
     sub_FFF5CB18(&local_18,pbVar10,&local_18,pbVar10,CONCAT22(0x5a0,uVar12));
     (&DAT_00001e9d)[iVar9] = local_18;
     (&DAT_00001e9c)[iVar9] = local_17;
     (&DAT_00001e9b)[iVar9] = local_16;
     goto LAB_fff668e3;
    }
   }
  }
  pbVar5 = local_1c;
  for (iVar2 = 3; iVar2 != 0; iVar2 = iVar2 + -1) {
   *pbVar10 = *pbVar5;
   pbVar10 = pbVar10 + 1;
   pbVar5 = pbVar5 + 1;
  }
 }
LAB_fff668e3:
 pcVar4 = &DAT_000020fa;
 for (iVar2 = 6; iVar2 != 0; iVar2 = iVar2 + -1) {
  *pcVar4 = *pcVar11;
  pcVar4 = pcVar4 + 1;
  pcVar11 = pcVar11 + 1;
 }
LAB_fff668ef:
 (&DAT_00001e98)[iVar9] = param_1;
 (&DAT_00001e99)[iVar9] = param_2;
 (&DAT_00001e9a)[iVar9] = 1;
 if (param_2 == '\0') {
  sub_FFF65D26((char *)(iVar9 + 0x1ea4));
 }
 DAT_0000da3f._1_1_ = 0;
 return;
}

/* @@ 0xFFF6690C sub_FFF6690C | 73B | ghidra | callers(4): sub_FFF66E20, sub_FFF66F6B, sub_FFF670A6, sub_FFF67337 */
void sub_FFF6690C(char param_1)
{
 uint uVar1;
 uint uVar2;
 uVar1 = 0;
 do {
  if ((byte)(&DAT_000020f0)[uVar1] == 0xff) {
   return;
  }
  if ((&DAT_00001e98)[(uint)(byte)(&DAT_000020f0)[uVar1] * 0x3c] == param_1) {
   for (uVar2 = uVar1; uVar2 = uVar2 & 0xff, uVar2 < 9; uVar2 = uVar2 + 1) {
    (&DAT_000020f0)[uVar2] = (&DAT_000020f1)[uVar2];
   }
   DAT_000020f9 = 0xff;
  }
  uVar1 = uVar1 + 1;
 } while ((int)uVar1 < 10);
 return;
}

/* @@ 0xFFF66955 sub_FFF66955 | 99B | ghidra | callers(1): sub_FFF66F6B */
void sub_FFF66955(char param_1)
{
 undefined1 *puVar1;
 int iVar2;
 undefined1 *puVar3;
 uint uVar4;
 int iVar5;
 byte *pbVar6;
 int iVar7;
 int iVar8;
 iVar5 = 0;
 iVar8 = 10;
 pbVar6 = &DAT_000020f0;
 iVar7 = 0;
 uVar4 = 10;
 puVar3 = &DAT_000020fa;
 do {
  if (*pbVar6 == 0xff) {
   return;
  }
  if ((&DAT_00001e98)[(uint)*pbVar6 * 0x3c] == param_1) {
   if (iVar5 == 0) {
    return;
   }
   puVar1 = &DAT_000020f0;
   for (iVar2 = 0; iVar2 < (int)(uVar4 & 0xff); iVar2 = iVar2 + 1) {
    *puVar1 = puVar1[iVar5];
    puVar1 = puVar1 + 1;
   }
   puVar1 = puVar3;
   for (iVar2 = iVar7; iVar2 != 0; iVar2 = iVar2 + -1) {
    *puVar1 = 0xff;
    puVar1 = puVar1 + 1;
   }
  }
  iVar5 = iVar5 + 1;
  uVar4 = uVar4 - 1;
  pbVar6 = pbVar6 + 1;
  puVar3 = puVar3 + -1;
  iVar7 = iVar7 + 1;
  iVar8 = iVar8 + -1;
 } while (iVar8 != 0);
 return;
}

/* @@ 0xFFF669B8 sub_FFF669B8 | 51B | ghidra | callers(1): sub_FFF66F6B */
undefined4 sub_FFF669B8(char param_1)
{
 int iVar1;
 byte *pbVar2;
 undefined4 uVar3;
 iVar1 = 10;
 uVar3 = 0;
 pbVar2 = &DAT_000020f0;
 do {
  if (*pbVar2 == 0xff) {
   return uVar3;
  }
  if ((&DAT_00001e98)[(uint)*pbVar2 * 0x3c] == param_1) {
   uVar3 = 1;
  }
  pbVar2 = pbVar2 + 1;
  iVar1 = iVar1 + -1;
 } while (iVar1 != 0);
 return uVar3;
}

/* @@ 0xFFF669EB sub_FFF669EB | 50B | ghidra | callers(6): sub_FFF66AF0, sub_FFF66CAF, sub_FFF66E20, sub_FFF66F6B, sub_FFF67337 */
char * sub_FFF669EB(char param_1)
{
 int iVar1;
 byte *pbVar2;
 char *pcVar3;
 iVar1 = 10;
 pcVar3 = (char *)0x0;
 pbVar2 = &DAT_000020f0;
 do {
  if (*pbVar2 == 0xff) {
   return pcVar3;
  }
  if (param_1 == (&DAT_00001e98)[(uint)*pbVar2 * 0x3c]) {
   pcVar3 = &DAT_00001e98 + (uint)*pbVar2 * 0x3c;
  }
  pbVar2 = pbVar2 + 1;
  iVar1 = iVar1 + -1;
 } while (iVar1 != 0);
 return pcVar3;
}

/* @@ 0xFFF66A1D sub_FFF66A1D | 31B | ghidra | callers(1): sub_FFF665E6 */
undefined * sub_FFF66A1D(void)
{
 undefined *puVar1;
 puVar1 = (undefined *)0x0;
 if (DAT_000020f0 != 0xff) {
  puVar1 = &DAT_00001e98 + (uint)DAT_000020f0 * 0x3c;
 }
 return puVar1;
}

/* @@ 0xFFF66A3C sub_FFF66A3C | 24B | ghidra | callers(2): sub_FFF66F6B, sub_FFF67380 */
undefined4 sub_FFF66A3C(void)
{
 uint uVar1;
 uVar1 = 10;
 do {
  if ((&DAT_000020ef)[uVar1] != -1) {
   return uVar1;
  }
  uVar1 = uVar1 - 1 & 0xff;
 } while (uVar1 != 0);
 return 0;
}

/* @@ 0xFFF66A54 sub_FFF66A54 | 64B | ghidra | callers(1): sub_FFF66F6B */
void sub_FFF66A54(char param_1,uint param_2)
{
 uint uVar1;
 uVar1 = (uint)_DAT_0703ee26;
 while ((uVar1 != (param_2 & 0xffff) && (*(char *)(uVar1 * 0xa4 + 0x701ebbb) == param_1))) {
  uVar1 = uVar1 + 1 & 0xffff;
  if (uVar1 == 0x323) {
   uVar1 = 0;
  }
 }
 _DAT_0703ee26 = (short)uVar1;
 return;
}

/* @@ 0xFFF66A94 sub_FFF66A94 | 57B | ghidra | callers(2): sub_FFF66AC4, sub_FFF67380 */
void sub_FFF66A94(ushort param_1)
{
 undefined1 uVar1;
 ushort uVar2;
 uVar2 = param_1 - _DAT_0703ee26;
 if (param_1 < _DAT_0703ee26) {
  uVar2 = uVar2 + 0x323;
 }
 if (uVar2 < 0x300) {
  uVar1 = 1;
 }
 else {
  if (uVar2 < 0x31d) {
   return;
  }
  uVar1 = 0;
 }
 sub_FFF13EFC(uVar1);
 return;
}

/* @@ 0xFFF66AC4 sub_FFF66AC4 | 53B | ghidra | callers(2): sub_FFF66F6B, sub_FFF670A6 */
void sub_FFF66AC4(ushort param_1)
{
 ushort uVar1;
 uVar1 = param_1 - _DAT_0703ee26;
 if (param_1 < _DAT_0703ee26) {
  uVar1 = uVar1 + 0x323;
 }
 if ((uVar1 < 0x1a) && (0x2ff < uVar1)) {
  sub_FFF13EFC(1);
  return;
 }
 return;
}

/* @@ 0xFFF66AF0 sub_FFF66AF0 | 405B | ghidra | callers(1): sub_FFF66CAF */
char sub_FFF66AF0(char param_1,char *param_2,char param_3,char param_4)
{
 char cVar2;
 bool bVar3;
 char *pcVar1;
 cVar2 = sub_FFF65155();
 *param_2 = cVar2;
 bVar3 = sub_FFF68513();
 param_2[2] = bVar3;
 cVar2 = *param_2;
 if ((DAT_00011c14 != cVar2) || (DAT_00011c14 == -1)) {
  if (((param_1 != '\0') || (DAT_00011c14 == -1)) && ((param_3 != '\0' || (DAT_00011c14 == -1))))
  {
   param_1 = '\0';
   DAT_00011ad1 = DAT_00011ad1 + '\x01';
   cVar2 = *param_2;
  }
  if (cVar2 == '\0') {
   DAT_000036f8 = 0;
   DAT_0000da13 = -0x1a;
  }
 }
 if (((((bool)DAT_00011c15 != bVar3) || (DAT_00011c15 == -1)) && (DAT_000036f8 == 0)) && (bVar3)) {
  DAT_0000da13 = -0x1a;
 }
 if (*param_2 == '\0') {
  param_2[3] = bVar3;
  if (param_2[2] == '\0') {
   if (((param_4 == '\0') || (param_3 == '\0')) || (DAT_0000da13 == '\0')) {
    DAT_0000da13 = '\0';
   }
   else {
    if (param_1 != '\0') {
     DAT_00011ad1 = DAT_00011ad1 + '\x01';
    }
    param_1 = '\0';
    DAT_0000da13 = '\0';
    DAT_000036f8 = 0;
   }
  }
  else {
   DAT_000036f8 = 500;
  }
  if (param_4 == '\0') {
   DAT_0000da13 = '\0';
   param_2[3] = '\x01';
  }
  if ((param_1 != '\0') && (DAT_0000da13 == '\0')) {
   pcVar1 = sub_FFF669EB(DAT_00011ad1);
   pcVar1[2] = '\x01';
  }
  if (DAT_000036f8 != 0) {
   param_2[3] = '\x01';
  }
  if (((param_2[3] == '\0') && (param_1 != '\0')) && (param_3 != '\0')) {
   param_1 = '\0';
   DAT_00011ad1 = DAT_00011ad1 + '\x01';
  }
 }
 else if ((DAT_0000da85 & 0x10) != 0) {
  param_2[1] = '\x01';
 }
 if (DAT_00011c1d != '\0') {
  bVar3 = false;
  if (((param_4 != '\0') && (param_3 == '\0')) &&
   (pcVar1 = sub_FFF669EB(DAT_00011ad1), pcVar1 != (char *)0x0)) {
   bVar3 = true;
  }
  if ((param_1 != '\0') || (bVar3)) {
   DAT_00011ad1 = DAT_00011ad1 + '\x01';
  }
  param_1 = '\0';
  DAT_00011c1d = '\0';
 }
 return param_1;
}

/* @@ 0xFFF66C85 sub_FFF66C85 | 42B | ghidra | callers(1): sub_FFF66CAF */
undefined4 sub_FFF66C85(char *param_1,char param_2)
{
 if (*param_1 == '\0') {
  if (param_1[3] == '\0') {
   return 0;
  }
  if (param_1[2] != '\0') {
   return 1;
  }
 }
 else {
  if (param_2 != '\0') {
   return 0;
  }
  if (param_1[1] != '\0') {
   return 2;
  }
 }
 return 3;
}

/* @@ 0xFFF66CAF sub_FFF66CAF | 218B | ghidra | callers(1): sub_FFF66E20 */
int sub_FFF66CAF(void)
{
 char cVar1;
 char cVar2;
 char cVar3;
 char cVar6;
 int iVar4;
 char *pcVar5;
 char local_14 [4];
 cVar3 = DAT_0000c3e1;
 cVar2 = DAT_0000c3e0;
 cVar1 = DAT_0000c3df;
 local_14[0] = '\0';
 local_14[1] = '\0';
 local_14[2] = '\0';
 local_14[3] = '\0';
 cVar6 = sub_FFF66AF0(DAT_00011c1b,local_14,DAT_0000c3e1,DAT_0000c3e0);
 iVar4 = sub_FFF66C85(local_14,cVar1);
 if (iVar4 != 0) {
  if (cVar6 == '\0') {
   if ((cVar3 == '\0') && (pcVar5 = sub_FFF669EB(DAT_00011ad1), pcVar5 != (char *)0x0)) {
    pcVar5[2] = '\x01';
   }
   else {
    sub_FFF34FD5('\x01');
    sub_FFF667B6(DAT_00011ad1,'\0');
    if (((local_14[0] == '\0') && (cVar3 != '\0')) && (cVar2 != '\0')) {
     pcVar5 = sub_FFF669EB(DAT_00011ad1);
     pcVar5[2] = '\0';
    }
    sub_FFF4A55E('\x01');
   }
  }
  else {
   pcVar5 = sub_FFF669EB(DAT_00011ad1);
   if (pcVar5 != (char *)0x0) {
    pcVar5 = pcVar5 + 0xc;
    sub_FFF65EB8(pcVar5,local_14[2]);
    sub_FFF65EFC(pcVar5);
    sub_FFF65F18(pcVar5);
   }
   if (local_14[1] != '\0') {
    sub_FFF3508A();
   }
  }
 }
 DAT_00011c14 = local_14[0];
 DAT_00011c1b = iVar4 != 0;
 DAT_00011c15 = local_14[2];
 return iVar4;
}

/* @@ 0xFFF66D89 sub_FFF66D89 | 132B | ghidra | callers(0):  */
undefined4 sub_FFF66D89(char param_1)
{
 char cVar1;
 cVar1 = DAT_00011c1b;
 if (DAT_00011c40 == '\0') {
  DAT_00001e84 = 0;
  DAT_00001e88 = 0;
  DAT_00001e8c = 0xffff;
  sub_FFF13E82();
  DAT_00011ad1 = DAT_00011ad1 + '\x01';
  DAT_00011c40 = DAT_00011c40 + '\x01';
 }
 if (DAT_00011c1d == '\0') {
  if (cVar1 != '\0') {
   DAT_00011c1b = 1;
   return 2;
  }
 }
 else {
  if (cVar1 != '\0') {
   DAT_00011ad1 = DAT_00011ad1 + '\x01';
  }
  DAT_00011c1d = '\0';
 }
 sub_FFF667B6(DAT_00011ad1,param_1);
 DAT_00011c1b = 1;
 return 2;
}

/* @@ 0xFFF66E0D sub_FFF66E0D | 151B | ghidra | callers(1): sub_FFF66E20 */
undefined4 sub_FFF66E0D(void)
{
 char cVar2;
 undefined4 uVar1;
 cVar2 = '\x02';
 if (DAT_0000c0d9 == 0x3c) {
  cVar2 = '\x01';
 }
 uVar1 = sub_FFF66D89(cVar2);
 return uVar1;
}

/* @@ 0xFFF66E20 sub_FFF66E20 | 331B | ghidra | callers(1): sub_FFF6760A */
void sub_FFF66E20(char param_1)
{
 uint uVar1;
 bool bVar2;
 char cVar3;
 char *pcVar4;
 ushort uVar6;
 uint uVar5;
 int iVar7;
 uint uVar8;
 cVar3 = DAT_00011ad1;
 uVar8 = 0;
 bVar2 = false;
 if ((param_1 == '\0') && (DAT_0000dae6 == '\0')) {
  if (DAT_00011ad4 == '\0') {
   if (DAT_00011ad6 == '\0') {
    if ((DAT_0000c0d9 == 0x38) || (DAT_0000c0d9 == 0x3c)) {
     uVar8 = 2;
    }
    goto LAB_fff66ead;
   }
   uVar8 = sub_FFF66E0D();
  }
  else {
   uVar8 = sub_FFF66CAF();
  }
  if ((DAT_00011c1b != '\0') && (DAT_00011ad7 = 1, DAT_00011ad4 == '\0')) {
   bVar2 = true;
  }
 }
 else {
LAB_fff66ead:
  DAT_00011c1b = '\0';
 }
 if ((((cVar3 != DAT_00011ad1) || (DAT_00011c1b == '\0')) &&
   (pcVar4 = sub_FFF669EB(cVar3), pcVar4 != (char *)0x0)) && (pcVar4[2] == '\0')) {
  sub_FFF6690C(cVar3);
 }
 if (bVar2) {
  uVar6 = sub_FFF13EC8();
  uVar5 = (uint)uVar6;
  uVar1 = (uint)DAT_00001e8c;
  if (uVar5 != uVar1) {
   iVar7 = -uVar1;
   if (uVar5 <= uVar1) {
    iVar7 = 0x10000 - uVar1;
   }
   DAT_00001e84 = DAT_00001e84 + uVar5 + iVar7;
   if (uVar5 + iVar7 != 0) {
    DAT_0000d5ab = DAT_0000d5ab | 0x10;
   }
   DAT_00001e8c = uVar6;
   if (DAT_00011ad6 != '\0') {
    if (DAT_0000c0d9 == 0x3c) {
     iVar7 = 1;
    }
    else {
     iVar7 = 2;
    }
    if (iVar7 == 1) {
     if (DAT_00001e84 < 0x3e9) goto LAB_fff66f4b;
    }
    else if (DAT_00001e84 < 0x2329) goto LAB_fff66f4b;
    sub_FFF65FB6();
    uVar8 = 0;
    DAT_00011c1b = '\0';
   }
  }
 }
LAB_fff66f4b:
 sub_FFF65F59((byte)uVar8);
 if (uVar8 != DAT_00011af1) {
  DAT_0000d5ab = DAT_0000d5ab | 0x40;
  DAT_00011af1 = (byte)uVar8;
 }
 return;
}

/* @@ 0xFFF66F6B sub_FFF66F6B | 315B | ghidra | callers(1): sub_FFF67380 */
void sub_FFF66F6B(ushort param_1)
{
 char cVar1;
 int iVar2;
 char *pcVar3;
 byte *pbVar4;
 uint uVar5;
 undefined1 *puVar6;
 char *pcVar7;
 undefined4 uVar8;
 byte abStack_40 [4];
 byte abStack_3c [20];
 char *local_28;
 char acStack_24 [15];
 undefined1 local_15;
 iVar2 = sub_FFF63129();
 if (0 < iVar2) {
  return;
 }
 cVar1 = *(char *)((uint)_DAT_0703ee26 * 0xa4 + 0x701ebbb);
 if ((*(byte *)((uint)_DAT_0703ee26 * 0xa4 + 0x701ebba) & 2) == 0) {
  iVar2 = sub_FFF669B8(cVar1);
  if (iVar2 != 0) {
   pcVar3 = sub_FFF669EB(cVar1);
   pbVar4 = abStack_40;
   if (pcVar3[2] == '\0') {
    if (DAT_0000dae6 == '\0') {
     return;
    }
    sub_FFF66A54(cVar1,(uint)param_1);
    sub_FFF6690C(cVar1);
    return;
   }
   puVar6 = &DAT_fff9f249;
   for (iVar2 = 0x18; iVar2 != 0; iVar2 = iVar2 + -1) {
    *pbVar4 = *puVar6;
    pbVar4 = pbVar4 + 1;
    puVar6 = puVar6 + 1;
   }
   local_28 = (char *)0x0;
   sub_FFF66955(cVar1);
   sub_FFF65DE6(&DAT_00011af4,(int)pcVar3);
   iVar2 = (uint)(byte)pcVar3[1] * 8;
   uVar8 = 0xfff67027;
   uVar5 = sub_FFF65E99((int *)&local_28,0x11af4,pcVar3[1]);
   sub_FFF62FAB(&DAT_00011af4,*(char **)(abStack_3c + iVar2 + -4),local_28,uVar5,
         CONCAT13(abStack_3c[iVar2 + 1],(int3)uVar8));
   DAT_00011ad0 = 1;
   DAT_00011c1e = 0;
   DAT_00001e90 = 0;
   DAT_00001e94 = 1;
   if (pcVar3[1] != '\0') {
    DAT_00001e90 = 0;
    DAT_00001e94 = 1;
    DAT_00011ad0 = 1;
    DAT_00011ad3 = cVar1;
    DAT_00011c1e = 0;
    return;
   }
   pcVar3 = acStack_24;
   pcVar7 = (char *)(abStack_3c[iVar2] + uVar5 + 0x11af6);
   for (iVar2 = 0xf; iVar2 != 0; iVar2 = iVar2 + -1) {
    *pcVar3 = *pcVar7;
    pcVar3 = pcVar3 + 1;
    pcVar7 = pcVar7 + 1;
   }
   local_15 = 0;
   DAT_00011ad3 = cVar1;
   sub_FFF6B9D2(local_28,acStack_24);
   return;
  }
  iVar2 = sub_FFF66A3C();
  if (iVar2 == 0) {
   _DAT_0703ee26 = param_1;
   return;
  }
  sub_FFF66A54(cVar1,(uint)param_1);
 }
 else {
  _DAT_0703ee26 = _DAT_0703ee26 + 1;
  if (_DAT_0703ee26 == 0x323) {
   _DAT_0703ee26 = 0;
  }
 }
 sub_FFF66AC4(param_1);
 return;
}

/* @@ 0xFFF670A6 sub_FFF670A6 | 657B | ghidra | callers(1): sub_FFF67380 */
undefined4 sub_FFF670A6(ushort param_1)
{
 bool bVar1;
 bool bVar2;
 int iVar3;
 undefined1 *puVar4;
 undefined1 *puVar5;
 undefined *puVar6;
 uint uVar7;
 int iVar8;
 undefined *puVar9;
 int iVar10;
 uint uVar11;
 undefined1 *puVar12;
 undefined4 uVar13;
 uint uVar14;
 uVar13 = 0;
 if (DAT_00011bad == '\x01') {
  DAT_00011bad = 0;
  if (DAT_00011ad3 == DAT_00011ad1) {
   sub_FFF6690C(DAT_00011ad3);
   DAT_00011c1d = 1;
  }
  return 1;
 }
 if ((DAT_00011c43 != '\0') && (DAT_00011c41 == '\0')) {
  return 0;
 }
 iVar3 = sub_FFF63129();
 if (0 < iVar3) {
  return 0;
 }
 uVar14 = (uint)_DAT_0703ee26;
 uVar11 = 0;
 bVar2 = false;
 puVar6 = (undefined *)0x1000;
 if (DAT_00001e94 != '\0') {
  puVar6 = (undefined *)0xfd4;
 }
 puVar9 = (undefined *)0x0;
 iVar3 = 0;
 do {
  uVar11 = uVar11 & 0xffff;
  if (uVar14 == param_1) goto LAB_fff671ce;
  bVar1 = false;
  if (DAT_00011ad3 != *(char *)(uVar14 * 0xa4 + 0x701ebbb)) {
   uVar13 = 1;
LAB_fff671ad:
   bVar2 = true;
   goto LAB_fff671ce;
  }
  if (((*(byte *)(uVar14 * 0xa4 + 0x701ebba) & 2) != 0) && (puVar9 + 0xa0 <= puVar6)) {
   uVar13 = 1;
   bVar1 = true;
   bVar2 = true;
  }
  if ((uVar11 == 0) && (DAT_00001e90 != 0)) {
   puVar9 = puVar9 + DAT_00001e90;
  }
  else {
   puVar9 = puVar9 + 0xa0;
  }
  if (puVar6 < puVar9) {
   if ((DAT_00011ad6 != '\0') || (DAT_00011af0 != '\0')) {
    puVar9 = puVar9 + -0xa0;
    goto LAB_fff671ad;
   }
   bVar2 = true;
   iVar3 = (int)puVar9 - (int)puVar6;
   bVar1 = true;
   puVar9 = puVar6;
  }
  else if (puVar9 == puVar6) {
   bVar1 = true;
   bVar2 = true;
  }
  uVar14 = uVar14 + 1 & 0xffff;
  uVar11 = uVar11 + 1;
  if (uVar14 == 0x323) {
   uVar14 = 0;
  }
 } while (!bVar1);
 uVar11 = uVar11 & 0xffff;
LAB_fff671ce:
 if ((uVar11 == 0) || (DAT_00011ad6 == '\0')) goto LAB_fff67223;
 puVar6 = (undefined *)(uVar11 + DAT_00001e88);
 if (DAT_0000c0d9 == 0x3c) {
  iVar10 = 1;
 }
 else {
  iVar10 = 2;
 }
 if (iVar10 == 1) {
  if ((undefined *)0x3e8 < puVar6) {
   puVar9 = (undefined *)0x3e8;
   goto LAB_fff67219;
  }
 }
 else if (&DAT_00002328 < puVar6) {
  puVar9 = &DAT_00002328;
LAB_fff67219:
  uVar13 = 1;
  uVar11 = (int)puVar9 - DAT_00001e88 & 0xff;
 }
 puVar9 = (undefined *)(uVar11 * 0xa0);
LAB_fff67223:
 if ((((bVar2) || (DAT_00011c1b == '\0')) || (DAT_0000dae6 != '\0')) &&
  (puVar9 != (undefined *)0x0)) {
  puVar12 = &DAT_0703ee2b;
  uVar14 = 0;
  while ((int)uVar14 < (int)uVar11) {
   iVar10 = 0xa0;
   uVar7 = 0;
   bVar2 = true;
   if ((uVar14 == 0) && (DAT_00001e90 != 0)) {
    uVar7 = 0xa0 - DAT_00001e90;
    iVar10 = DAT_00001e90;
   }
   else if ((uVar14 + 1 == uVar11) && (iVar3 != 0)) {
    bVar2 = false;
    iVar10 = 0xa0 - iVar3;
   }
   puVar5 = (undefined1 *)((uVar7 & 0xff) + (uint)_DAT_0703ee26 * 0xa4 + 0x701ebbe);
   puVar4 = puVar12;
   for (iVar8 = iVar10; iVar8 != 0; iVar8 = iVar8 + -1) {
    *puVar4 = *puVar5;
    puVar4 = puVar4 + 1;
    puVar5 = puVar5 + 1;
   }
   puVar12 = puVar12 + iVar10;
   if ((DAT_00011ad6 != '\0') || (DAT_00011af0 != '\0')) {
    DAT_00001e88 = DAT_00001e88 + 1;
   }
   if ((bVar2) && (_DAT_0703ee26 = _DAT_0703ee26 + 1, _DAT_0703ee26 == 0x323)) {
    _DAT_0703ee26 = 0;
   }
   puVar6 = (undefined *)0x0;
   uVar14 = uVar14 + 1;
  }
  sub_FFF6306C(&DAT_0703ee2b,puVar9,puVar6);
  DAT_00001e94 = '\0';
  if (((DAT_00011c42 != '\0') && (DAT_00011c42 = DAT_00011c42 + -1, DAT_00011c42 == '\0')) &&
   (DAT_00011c43 != '\0')) {
   DAT_00011c41 = '\0';
  }
  DAT_00001e90 = iVar3;
  sub_FFF66AC4(param_1);
 }
 return uVar13;
}

/* @@ 0xFFF67337 sub_FFF67337 | 73B | ghidra | callers(1): sub_FFF67380 */
undefined1 sub_FFF67337(undefined1 param_1)
{
 int iVar1;
 char *pcVar2;
 if (DAT_00011ad0 != '\0') {
  iVar1 = sub_FFF63129();
  if (0 < iVar1) {
   return param_1;
  }
  pcVar2 = sub_FFF669EB(DAT_00011ad3);
  if ((pcVar2 != (char *)0x0) && (sub_FFF65E6F(0x11af4,(int)pcVar2), pcVar2[1] == '\x02')) {
   sub_FFF68BD5();
  }
  sub_FFF63047();
  DAT_00011ad0 = '\0';
  sub_FFF6690C(DAT_00011ad3);
 }
 return 0;
}

/* @@ 0xFFF67380 sub_FFF67380 | 437B | ghidra | callers(1): sub_FFF6760A */
void sub_FFF67380(char param_1)
{
 ushort uVar1;
 undefined4 uVar2;
 int iVar3;
 uVar1 = _DAT_0703ee28;
 if (((DAT_00011ad7 == '\0') && (DAT_00011c1c == '\0')) && (DAT_00001e80 == '\0')) {
  _DAT_0703ee26 = _DAT_0703ee28;
  return;
 }
 if (param_1 != '\0') {
  _DAT_0703ee26 = _DAT_0703ee28;
 }
 if (DAT_00001e80 != '\0') {
  _DAT_0703ee26 = _DAT_0703ee28;
  if (DAT_00011ad0 == '\x01') {
   DAT_00011c1c = '\x01';
  }
  else {
   DAT_00001e80 = '\0';
   sub_FFF667A8();
   DAT_00011ad7 = '\0';
  }
 }
 if (param_1 == '\0') {
  if (uVar1 != _DAT_0703ee26) {
   if (DAT_00011ad0 == '\0') {
    if (((DAT_00011a25 == '\0') && (DAT_00011c32 == '\0')) && (DAT_00011a27 == '\0')) {
     sub_FFF66F6B(uVar1);
    }
   }
   else if (DAT_00011c1c == '\0') {
    uVar2 = sub_FFF670A6(uVar1);
    DAT_00011c1c = (char)uVar2;
   }
   DAT_0000da3f._1_1_ = 0;
   goto LAB_fff67504;
  }
  if (DAT_00011c1b != '\0') goto LAB_fff67504;
  iVar3 = sub_FFF66A3C();
  if ((iVar3 != 0) && (DAT_0000dae6 == '\0')) {
   if (DAT_0000c3e1 == '\0') {
    if (DAT_00011ad4 == '\0') {
     if (2 < (byte)DAT_0000da3f) {
      DAT_0000da3f._1_1_ = 0x19;
     }
    }
    else {
     DAT_0000da3f._1_1_ = 0;
    }
   }
   if (0x18 < (byte)DAT_0000da3f) {
    if (DAT_00011ad0 != '\0') goto LAB_fff674f8;
    sub_FFF667A8();
   }
   goto LAB_fff67504;
  }
  DAT_00011ad7 = '\0';
  if (DAT_00011ad0 == '\0') goto LAB_fff67504;
LAB_fff674f8:
  DAT_00011c1c = '\x01';
 }
 else {
LAB_fff67504:
  if (DAT_00011c1c == '\0') goto LAB_fff6752d;
 }
 DAT_00011c1c = sub_FFF67337(DAT_00011c1c);
 if ((DAT_00011c1c == '\0') && (DAT_00001e80 != '\0')) {
  DAT_00001e80 = '\0';
  sub_FFF667A8();
  DAT_00011ad7 = '\0';
 }
LAB_fff6752d:
 sub_FFF66A94(uVar1);
 return;
}

/* @@ 0xFFF67535 sub_FFF67535 | 213B | ghidra | callers(1): sub_FFF6760A */
void sub_FFF67535(char param_1)
{
 int iVar1;
 if (DAT_00011c1e == '\0') {
  if (DAT_00011ad7 != '\0') {
   iVar1 = sub_FFF63129();
   if ((DAT_00011bad == '\x02') || (iVar1 == -7)) {
    sub_FFF66283('\x01','\x01');
    DAT_00011c1e = '\x01';
   }
   else if (iVar1 == -0xc) {
    sub_FFF66283('\x01','\x01');
    DAT_00011c1e = '\x02';
   }
   else if (iVar1 == -0xb) {
    sub_FFF66283('\x01','\x01');
    DAT_00011c1e = '\x03';
   }
   else if (iVar1 == -8) {
    sub_FFF66283('\x01','\x01');
    DAT_00011c1e = '\x05';
   }
   else if ((iVar1 == -0x13) || (param_1 != '\0')) {
    if (DAT_00011ad4 != '\0') {
     DAT_00011c1e = '\x04';
    }
    sub_FFF66283('\x01','\x01');
   }
   if (DAT_00011a27 != '\0') {
    sub_FFF66283('\x01','\x01');
    DAT_00011c1e = '\x04';
   }
   DAT_00011bad = 0;
   return;
  }
  if (((param_1 != '\0') && (DAT_00011ad4 != '\0')) && (iVar1 = sub_FFF6635F(), iVar1 != 0)) {
   DAT_00011c1e = '\x04';
   sub_FFF66283('\x01','\x01');
  }
 }
 return;
}

/* @@ 0xFFF6760A sub_FFF6760A | 328B | ghidra | callers(1): sub_FFF64DFE */
void sub_FFF6760A(void)
{
 bool bVar1;
 uint uVar2;
 uint uVar3;
 int iVar4;
 char cVar5;
 byte bVar6;
 if ((DAT_00011a24 == '\x04') || (DAT_00011a24 == '\x03')) {
  cVar5 = '\0';
 }
 else {
  cVar5 = '\x01';
 }
 uVar2 = sub_FFF677BA();
 uVar3 = sub_FFF67782();
 if ((((DAT_00011ad7 == '\0') || (DAT_00011be1 != '\x05')) ||
   ((DAT_00011c1b == '\0' && (uVar2 < 4)))) || (iVar4 = sub_FFF63129(), iVar4 == 6)) {
  _DAT_00011c41 = _DAT_00011c41 & 0xff00;
  DAT_00011c43 = '\0';
 }
 else if ((DAT_00011c42 == '\0') && (DAT_00011c43 == '\0')) {
  if ((uVar3 < 2) && (DAT_00011c16 == '\0')) {
   _DAT_00011c41 = 1;
   DAT_00011c43 = '\x05';
  }
  else if (3 < uVar2) {
   _DAT_00011c41 = 0x102;
   DAT_00011c43 = '\x01';
  }
 }
 if (DAT_00011c1e != '\0') {
  bVar1 = false;
  bVar6 = 0;
  if (DAT_00011c1e == '\x01') {
   uVar2 = 5;
   goto LAB_fff676db;
  }
  if (DAT_00011c1e == '\x02') {
   bVar6 = 0x3c;
  }
  else if (DAT_00011c1e == '\x03') {
   bVar6 = 0x3d;
  }
  else {
   if (DAT_00011c1e == '\x05') {
    uVar2 = 9;
   }
   else {
    if (DAT_00011c1e != '\x04') goto LAB_fff676df;
    uVar2 = 1;
   }
LAB_fff676db:
   bVar1 = true;
   sub_FFF6593C(uVar2);
  }
LAB_fff676df:
  if (!bVar1) {
   iVar4 = sub_FFF36ED6();
   if ((iVar4 != 0) || ((DAT_0000da85 & 0x10) != 0)) goto LAB_fff6770f;
   sub_FFF10FAE(bVar6,'\0',0);
   sub_FFF05BD0(0x10);
  }
 }
 DAT_00011c1e = '\0';
LAB_fff6770f:
 sub_FFF35924();
 sub_FFF68590();
 sub_FFF665E6(cVar5);
 if ((DAT_00011c1f == '\x01') && (iVar4 = sub_FFF63129(), iVar4 < 1)) {
  sub_FFF630F5(DAT_00011c20,&DAT_00011c21);
  DAT_00011c1f = '\0';
 }
 sub_FFF67535(cVar5);
 sub_FFF66E20(cVar5);
 sub_FFF67380(cVar5);
 sub_FFF68590();
 return;
}

/* @@ 0xFFF67752 sub_FFF67752 | 17B | ghidra | callers(2): sub_FFF67B96, sub_FFF68448 */
void sub_FFF67752(ushort *param_1,ushort param_2)
{
 ushort uVar1;
 uVar1 = *param_1 + 1;
 if (param_2 <= uVar1) {
  uVar1 = 0;
 }
 *param_1 = uVar1;
 return;
}

/* @@ 0xFFF67763 sub_FFF67763 | 31B | ghidra | callers(3): sub_FFF67782, sub_FFF677BA, sub_FFF67B96 */
short sub_FFF67763(ushort param_1,ushort param_2,short param_3)
{
 short sVar1;
 if (param_1 == param_2) {
  sVar1 = param_3 + -1;
 }
 else if (param_2 < param_1) {
  sVar1 = param_3 + (param_2 - param_1) + -1;
 }
 else {
  sVar1 = (param_2 - param_1) + -1;
 }
 return sVar1;
}

/* @@ 0xFFF67782 sub_FFF67782 | 56B | ghidra | callers(1): sub_FFF6760A */
uint sub_FFF67782(void)
{
 short sVar1;
 uint uVar2;
 sVar1 = sub_FFF67763(_DAT_0701cbb8,_DAT_0701cbb6,0x15e);
 for (uVar2 = 0; uVar2 = uVar2 & 0xff, (ushort)(&DAT_fff8d3aa)[uVar2] < (ushort)(0x15dU - sVar1);
   uVar2 = uVar2 + 1) {
 }
 return uVar2;
}

/* @@ 0xFFF677BA sub_FFF677BA | 62B | ghidra | callers(1): sub_FFF6760A */
uint sub_FFF677BA(void)
{
 short sVar1;
 uint uVar2;
 sVar1 = sub_FFF67763(_DAT_0703ee28,_DAT_0703ee26,0x323);
 for (uVar2 = 0; uVar2 = uVar2 & 0xff, (ushort)(&DAT_fff8d3b8)[uVar2] < (ushort)(0x322U - sVar1);
   uVar2 = uVar2 + 1) {
 }
 return uVar2;
}

/* @@ 0xFFF677F8 sub_FFF677F8 | 31B | ghidra | callers(1): sub_FFF68757 */
undefined4 sub_FFF677F8(void)
{
 undefined4 uVar1;
 uVar1 = 0;
 if ((DAT_00001ab8 == '\x01') && ((DAT_00011be1 == '\x05' || (DAT_00011be1 == '\0')))) {
  uVar1 = 1;
 }
 return uVar1;
}

/* @@ 0xFFF67817 sub_FFF67817 | 24B | ghidra | callers(4): sub_FFF33A74, sub_FFF33C9F, sub_FFF6BCEC, sub_FFF6BDA3 */
void sub_FFF67817(undefined4 *param_1,int *param_2)
{
 *param_1 = DAT_00001b08;
 *param_2 = DAT_00001ba8 * 0xa0;
 return;
}

/* @@ 0xFFF6782F sub_FFF6782F | 233B | ghidra | callers(1): sub_FFF67AF3 */
void sub_FFF6782F(void)
{
 bool bVar2;
 int iVar1;
 uint uVar3;
 if (DAT_00001ad4 != 0) {
  DAT_00001ab8 = 0;
  _DAT_0701cbb6 = 0;
  DAT_00001b94 = DAT_00001b96;
  DAT_00001ba5 = 1;
  if (DAT_00001ad4 < 0) {
   if ((uint)-DAT_00001ad4 < DAT_00001ba8 || -DAT_00001ba8 == DAT_00001ad4) {
    DAT_00001ba8 = DAT_00001ba8 + DAT_00001ad4;
   }
   else {
    DAT_00001ba8 = 0;
   }
  }
  else {
   DAT_00001ba8 = DAT_00001ba8 + DAT_00001ad4;
   uVar3 = DAT_00001b08 / 10 >> 4;
   if ((uVar3 < DAT_00001ba8) && (DAT_00001ba8 = uVar3, (DAT_00001ad0 & 8) != 0)) {
    DAT_00001ab9 = 4;
    DAT_00001ad0 = DAT_00001ad0 | 4;
   }
  }
  DAT_00001aba = DAT_00001aee;
  DAT_00001ad4 = 0;
  DAT_00001ac8 = DAT_00001ba8;
  sub_FFF13E6E();
  sub_FFF13E78();
  DAT_00011c18 = 1;
  DAT_0000d5ab = DAT_0000d5ab | 0x50;
  return;
 }
 if ((((DAT_00001ab8 == '\0') && (bVar2 = sub_FFF13E5E(), !bVar2)) && (DAT_00011c18 == '\0')) &&
  (iVar1 = sub_FFF645EF(), iVar1 < 1)) {
  if ((DAT_00001ad0 & 8) == 0) {
   DAT_00001ab9 = 2;
  }
  else {
   DAT_00001ab9 = 1;
  }
  DAT_0000d5ab = DAT_0000d5ab | 0x50;
 }
 sub_FFF13E6E();
 sub_FFF13E78();
 return;
}

/* @@ 0xFFF67918 sub_FFF67918 | 238B | ghidra | callers(1): sub_FFF67AF3 */
void sub_FFF67918(void)
{
 bool bVar2;
 int iVar1;
 if (DAT_00001ab8 == '\x01') {
  _DAT_0701cbb6 = 0;
  DAT_00001ab8 = '\0';
  DAT_00001aba = DAT_00001aee;
  DAT_00011c18 = '\x01';
  DAT_0000d5ab = DAT_0000d5ab | 0x40;
 }
 if ((((((DAT_00011ad8 & 0x40) == 0) && (DAT_00011be1 == '\0')) && (DAT_00001ab8 == '\0')) &&
   ((bVar2 = sub_FFF13E5E(), !bVar2 && (DAT_00011c18 == '\0')))) &&
  (iVar1 = sub_FFF645EF(), iVar1 < 1)) {
  DAT_00001ac8 = DAT_00001ad4;
  DAT_00001ad4 = 0;
  DAT_00001ba8 = 0;
  bVar2 = (DAT_00001ad0 & 4) != 0;
  DAT_00001b94 = DAT_00001b96;
  DAT_00001ba5 = 1;
  if ((bVar2) && (DAT_00002110 <= (int)(DAT_00001aee + 1))) {
   DAT_0000d5ab = DAT_0000d5ab | 0x50;
   DAT_00001ab9 = 2;
  }
  else {
   if (bVar2) {
    DAT_00001aee = DAT_00001aee + 1;
   }
   else {
    DAT_00001aee = DAT_00001aee - 1;
   }
   DAT_00001abc = DAT_00001aba;
   DAT_00011ad8 = DAT_00011ad8 | 0x40;
   DAT_00011be1 = '\a';
   DAT_00001aba = DAT_00001aee;
  }
  sub_FFF13E6E();
  sub_FFF13E78();
 }
 return;
}

/* @@ 0xFFF67A06 sub_FFF67A06 | 132B | ghidra | callers(1): sub_FFF67AF3 */
void sub_FFF67A06(void)
{
 if (DAT_00001ab8 == '\0') {
  _DAT_0701cbb6 = 0;
  DAT_00001b94 = DAT_00001b96;
  DAT_00001b98 = 0xff;
  DAT_00001ba6 = 0;
  DAT_00011c16 = 1;
  DAT_00001ab8 = '\x01';
  if (DAT_00011be1 == '\0') {
   if ((DAT_00001ad0 & 0x40) == 0) {
    DAT_00011be1 = '\x03';
   }
   else {
    DAT_00011be1 = '\x01';
    if ((DAT_00011ad8 & 0x80) != 0) {
     DAT_00001aba = DAT_00001aee;
     DAT_00001abc = DAT_00001aee;
    }
   }
  }
  DAT_00001ac0 = 0;
  DAT_00001ac4 = 0;
  DAT_00011c17 = 1;
  sub_FFF13E6E();
  sub_FFF13E78();
  DAT_0000d5ab = DAT_0000d5ab | 0x40;
 }
 return;
}

/* @@ 0xFFF67A8A sub_FFF67A8A | 81B | ghidra | callers(2): sub_FFF67AF3, sub_FFF680B6 */
void sub_FFF67A8A(void)
{
 if (DAT_00001ab8 == '\x01') {
  DAT_00011c18 = 1;
  DAT_00011be1 = 0;
  DAT_00001aba = DAT_00001aee;
  DAT_00001ba5 = 1;
  DAT_00001ac8 = DAT_00001ba8;
  _DAT_0701cbb6 = 0;
  DAT_0000d5ab = DAT_0000d5ab | 0x40;
  DAT_00001ab8 = '\0';
 }
 sub_FFF13E6E();
 sub_FFF13E78();
 return;
}

/* @@ 0xFFF67ADB sub_FFF67ADB | 24B | ghidra | callers(1): sub_FFF67AF3 */
void sub_FFF67ADB(void)
{
 if (DAT_00001ab8 != '\0') {
  DAT_0000d5ab = DAT_0000d5ab | 0x40;
  DAT_00001ab8 = '\0';
 }
 return;
}

/* @@ 0xFFF67AF3 sub_FFF67AF3 | 163B | ghidra | callers(1): sub_FFF68448 */
void sub_FFF67AF3(void)
{
 if (DAT_00001ab9 == '\x03') {
  sub_FFF6782F();
  DAT_00011c17 = 0;
  DAT_00011c16 = 0;
 }
 if (DAT_00001ab9 == '\x04') {
  sub_FFF67918();
  DAT_00011c17 = 0;
  DAT_00011c16 = 0;
 }
 if (DAT_00001ab9 != '\x01') {
  if (DAT_00001ab9 != '\x02') {
   if (DAT_00001ab9 == '\0') {
    sub_FFF67ADB();
    DAT_00011c16 = 1;
    DAT_00011c17 = 0;
    return;
   }
   return;
  }
  if ((DAT_00011ad8 & 0x80) != 0) {
   sub_FFF67A8A();
   DAT_00011c17 = 0;
   DAT_00011c16 = 0;
   return;
  }
 }
 if (DAT_00011c18 == '\0') {
  sub_FFF67A06();
  DAT_00011c18 = 0;
  return;
 }
 return;
}

/* @@ 0xFFF67B96 sub_FFF67B96 | 1312B | ghidra | callers(1): sub_FFF680B6 */
void sub_FFF67B96(void)
{
 bool bVar1;
 ushort uVar2;
 char cVar3;
 undefined2 uVar6;
 short sVar7;
 uint uVar4;
 undefined1 *puVar5;
 undefined1 *puVar8;
 uint extraout_R3;
 uint extraout_R3_00;
 uint uVar9;
 uint extraout_R3_01;
 uint uVar10;
 int iVar11;
 int iVar12;
 undefined1 *puVar13;
 ushort local_28 [2];
 uint local_24;
 char local_20;
 cVar3 = DAT_00011c18;
 uVar2 = DAT_00001b94;
 if (DAT_00011be1 == '\x01') {
  DAT_00001abe = DAT_00001aba;
  uVar6 = sub_FFF6B488();
  sub_FFF64437(&DAT_00011baf,uVar6,&DAT_00001abe,'\x01');
  DAT_00011be1 = DAT_00011be1 + '\x01';
  DAT_00011c1a = 1;
  return;
 }
 if (DAT_00011be1 == '\x02') {
  DAT_00001aba = DAT_00001abe;
  if (DAT_00001abe == 0xffff) {
   if ((DAT_00011ad8 & 0x80) == 0) {
    if (DAT_00001abc != -1) {
     DAT_00001aba = DAT_00001abc;
     DAT_00001abc = 0xffff;
     DAT_00001ad0 = DAT_00001ad0 & 0xf3;
     DAT_00011be1 = 7;
     DAT_00011c18 = 0;
     DAT_00011ad8 = DAT_00011ad8 | 0x40;
     return;
    }
    DAT_00001ad0 = DAT_00001ad0 | 0x80;
   }
   else if ((DAT_00011ad8 & 0x40) != 0) {
    if (DAT_00001ab9 == '\x01') {
     if ((DAT_00001ad0 & 4) == 0) {
      DAT_00011be1 = '\x01';
      DAT_00001ac8 = 0;
      DAT_00001ad0 = DAT_00001ad0 | 4;
     }
     else {
      DAT_0000d5ab = DAT_0000d5ab | 0x50;
      DAT_00011c18 = '\x01';
      DAT_00001ab9 = '\x02';
     }
    }
    else {
     DAT_00011c18 = '\x01';
    }
    DAT_00011ad8 = DAT_00011ad8 & 0xbf;
    DAT_00001aba = DAT_00001abc;
    DAT_00001aee = DAT_00001abc;
    sub_FFF4DE08();
    return;
   }
   DAT_00011c18 = 1;
   return;
  }
  local_28[0] = DAT_00001b94;
  sub_FFF67752(local_28,3);
  if (local_28[0] == DAT_00001b96) {
   DAT_00011c16 = 0;
   return;
  }
  DAT_00011be1 = DAT_00011be1 + '\x01';
 }
 else if (DAT_00011be1 != '\x03') {
  if (DAT_00011be1 == '\x04') {
   iVar12 = (uint)DAT_00001b94 * 0xc0;
   if ((&DAT_00001bdc)[iVar12] == '\0') {
    DAT_00001ba8 = 0;
    DAT_00001ac8 = 0;
    DAT_00001ad0 = DAT_00001ad0 | 0x80;
    DAT_00011c18 = 1;
    return;
   }
   (&DAT_00001bac)[iVar12] = DAT_00001b98._0_1_;
   if (cVar3 == '\0') {
    if ((DAT_00001ac8 < 0) || (DAT_00001ab9 != '\x01')) {
     DAT_00001b96 = uVar2;
     sub_FFF685EB(&DAT_00001ad8,&DAT_00001bb0 + iVar12);
     sub_FFF4DE08();
     DAT_00011ad8 = DAT_00011ad8 & 0xbf | 0x80;
     if (DAT_00001ac8 < 0) {
      DAT_00001ba8 = (DAT_00001b08 / 10 >> 4) + DAT_00001ac8;
     }
     sub_FFF13E6E();
     sub_FFF13E78();
     DAT_00001ba5 = 1;
    }
    DAT_00001ba8 = (uint)(-1 < DAT_00001ba8) * DAT_00001ba8;
    DAT_00001ac8 = 0;
    sub_FFF67752(&DAT_00001b94,3);
   }
  }
  else if (DAT_00011be1 != '\x05') {
   if (DAT_00011be1 != '\x06') {
    if (DAT_00011be1 != '\a') {
     return;
    }
    DAT_00001abe = DAT_00001aba;
    uVar6 = sub_FFF6B488();
    sub_FFF64437(&DAT_00011baf,uVar6,&DAT_00001abe,(DAT_00001ad0 & 4) != 0);
    DAT_00011be1 = 2;
    DAT_00011c1a = 1;
    if ((DAT_00001ad0 & 8) == 0) {
     DAT_00001ab9 = 2;
    }
    else {
     DAT_00001ab9 = 1;
    }
    DAT_0000d5ab = DAT_0000d5ab | 0x50;
    return;
   }
   iVar12 = sub_FFF645EF();
   if (iVar12 < 1) {
    sub_FFF64542(iVar12);
    DAT_00001abc = DAT_00001aba;
    DAT_00001aba = DAT_00001aba + 1;
    DAT_00011be1 = 1;
    return;
   }
   return;
  }
  if (DAT_00001ab8 != '\x01') {
   DAT_00011c18 = 1;
   return;
  }
  iVar12 = sub_FFF645F8();
  bVar1 = false;
  local_20 = (char)iVar12;
  uVar10 = extraout_R3;
  if (DAT_00011be1 == '\x04') {
   DAT_00011be1 = '\x05';
   DAT_00001b9c = 0;
   DAT_00001ba0 = 0;
   DAT_00001ba4 = 0;
   bVar1 = true;
LAB_fff67f9f:
   if ((DAT_00001b9c == 0) && ((DAT_00011c42 == '\0' || (DAT_00011c41 == '\0')))) {
    DAT_00001b9c = 0x2000;
    if (bVar1) {
     iVar12 = sub_FFF64697(&local_24);
     if (iVar12 != 0) {
      local_24 = local_24 + iVar12;
     }
     uVar10 = 0x2000 - (local_24 & 0x1fff);
     DAT_00001b9c = uVar10;
    }
    DAT_00001ba0 = 0;
    sub_FFF64551(0x701cbba,&DAT_00001b9c,uVar10);
    if (DAT_00011c43 != '\0') {
     DAT_00011c43 = DAT_00011c43 + -1;
     if ((DAT_00011c43 == '\0') && (DAT_00011c42 != '\0')) {
      DAT_00011c41 = 1;
      return;
     }
    }
   }
   return;
  }
  if (DAT_00001b9c != 0) {
   sVar7 = sub_FFF67763(_DAT_0701cbb8,_DAT_0701cbb6,0x15e);
   cVar3 = local_20;
   uVar4 = (uint)sVar7;
   puVar13 = (undefined1 *)(DAT_00001ba0 + 0x701cbba);
   uVar10 = extraout_R3_00;
   if (uVar4 != 0) {
LAB_fff67e7e:
    iVar12 = (uint)_DAT_0701cbb8 * 0xa3;
    uVar10 = DAT_00001b9c;
    if (0x9f < DAT_00001b9c) {
     uVar10 = 0xa0;
    }
    uVar9 = (uint)DAT_00001ba4;
    if (uVar9 == 0) {
     iVar11 = DAT_00001ac0 + 1;
     *(char *)(iVar12 + 0x700ecdc) = DAT_00001b98._0_1_;
     *(char *)(iVar12 + 0x700ecdd) = (char)((uint)iVar11 >> 8);
     *(char *)(iVar12 + 0x700ecde) = (char)iVar11;
    }
    else {
     uVar10 = uVar10 & 0xff;
     if (0xa0 < uVar9 + uVar10) {
      uVar10 = 0xa0 - uVar9;
     }
    }
    puVar5 = (undefined1 *)((uint)DAT_00001ba4 + iVar12 + 0x700ecdf);
    uVar10 = uVar10 & 0xff;
    puVar8 = puVar13;
    for (uVar9 = uVar10; uVar9 != 0; uVar9 = uVar9 - 1) {
     *puVar5 = *puVar8;
     puVar5 = puVar5 + 1;
     puVar8 = puVar8 + 1;
    }
    DAT_00001b9c = DAT_00001b9c - uVar10;
    DAT_00001ba0 = DAT_00001ba0 + uVar10;
    uVar9 = DAT_00001ba4 + uVar10 & 0xff;
    DAT_00001ba4 = (byte)(DAT_00001ba4 + uVar10);
    puVar13 = puVar13 + uVar10;
    if (uVar9 == 0xa0) {
LAB_fff67f2f:
     DAT_00001ba4 = 0;
     sub_FFF67752((ushort *)&DAT_0701cbb8,0x15e);
     DAT_00001ac0 = DAT_00001ac0 + 1;
     DAT_00001ac4 = DAT_00001ac4 + 1;
     uVar10 = extraout_R3_01;
     if ((DAT_00001b9c == 0) || (uVar4 = uVar4 - 1 & 0xffff, uVar4 == 0)) goto LAB_fff67f62;
     goto LAB_fff67e7e;
    }
    if (cVar3 == '\x02') {
     puVar8 = (undefined1 *)(iVar12 + 0x700ecdf + uVar9);
     for (iVar12 = 0xa0 - uVar9; iVar12 != 0; iVar12 = iVar12 + -1) {
      *puVar8 = 0;
      puVar8 = puVar8 + 1;
     }
     DAT_00001b9c = 0;
     goto LAB_fff67f2f;
    }
    uVar10 = 0;
LAB_fff67f62:
    DAT_00011ad8 = DAT_00011ad8 & 0xbf | 0x80;
   }
  }
  if ((DAT_00001b9c != 0) || (local_20 != '\x02')) goto LAB_fff67f9f;
  if ((DAT_00001ad0 & 0x40) == 0) {
   DAT_00011c18 = 1;
   return;
  }
  DAT_00001b98._0_1_ = DAT_00001b98._0_1_ + '\x01';
  goto LAB_fff67f90;
 }
 sub_FFF64495(&DAT_00011baf,(uint)DAT_00001aba,&DAT_00001bb0 + (uint)DAT_00001b94 * 0xc0,
       DAT_00001ac8 * 0xa0,DAT_00001acc << 4);
 DAT_00001ac0 = 0;
LAB_fff67f90:
 DAT_00011be1 = DAT_00011be1 + '\x01';
 return;
}

/* @@ 0xFFF680B6 sub_FFF680B6 | 374B | ghidra | callers(1): sub_FFF68448 */
void sub_FFF680B6(char param_1)
{
 int iVar1;
 bool bVar2;
 uint uVar3;
 if ((DAT_00001ab8 == '\x01') || (DAT_00001ab9 != '\0')) {
  iVar1 = sub_FFF645EF();
  if (0 < iVar1) goto LAB_fff6812f;
  if ((param_1 == '\0') &&
   (((iVar1 = sub_FFF645EF(), iVar1 == 0 || (DAT_00011be1 == '\x01')) ||
    (DAT_00011be1 == '\x03')))) {
   sub_FFF67B96();
   goto LAB_fff6812f;
  }
LAB_fff6813b:
  DAT_0000d5ab = DAT_0000d5ab | 0x50;
  DAT_00011c19 = '\0';
  DAT_00011c18 = '\x01';
  _DAT_00001ab8 = 0;
 }
 else {
  if (DAT_00011be1 != '\0') {
   DAT_00011c18 = '\x01';
  }
  if ((DAT_00011c1a != '\0') && (iVar1 = sub_FFF645EF(), iVar1 < 1)) {
   sub_FFF64428(iVar1);
   DAT_00011c1a = '\0';
  }
LAB_fff6812f:
  if (DAT_00011c19 != '\0') goto LAB_fff6813b;
  if (DAT_00011c18 == '\0') goto LAB_fff6818e;
 }
 iVar1 = sub_FFF645EF();
 if (iVar1 < 1) {
  sub_FFF64542(iVar1);
  DAT_00011be1 = '\0';
  DAT_00011c18 = '\0';
  DAT_00011c16 = '\0';
 }
LAB_fff6818e:
 if (((DAT_00011c17 != '\0') && (DAT_00011be1 == '\0')) &&
  ((_DAT_0701cbb6 == _DAT_0701cbb8 &&
   ((bVar2 = sub_FFF13E5E(), !bVar2 && (DAT_00011c16 == '\0')))))) {
  DAT_00011c17 = '\0';
  if ((DAT_00001ad0 & 0x20) != 0) {
   sub_FFF661B5();
   return;
  }
  sub_FFF660C9();
  DAT_00001ba8 = 0;
  sub_FFF67A8A();
  if (DAT_00001aee != DAT_00001abc) {
   uVar3 = DAT_00001b94 - 1 & 0xffff;
   if (2 < uVar3) {
    uVar3 = 2;
   }
   sub_FFF685EB(&DAT_00001ad8,&DAT_00001bb0 + uVar3 * 0xc0);
  }
 }
 return;
}

/* @@ 0xFFF6822C sub_FFF6822C | 241B | ghidra | callers(1): sub_FFF68448 */
void sub_FFF6822C(void)
{
 bool bVar1;
 uint uVar2;
 sub_FFF13E5E();
 if (DAT_00001ab8 == '\x01') {
  if (_DAT_0701cbb6 == _DAT_0701cbb8) {
   if (((DAT_00011c16 == '\0') && (DAT_00011be1 == '\x05')) && (bVar1 = sub_FFF13E5E(), !bVar1))
   {
    DAT_00011c16 = '\x01';
    DAT_00001ac4 = 0;
   }
  }
  else {
   if (DAT_00011c16 != '\0') {
    uVar2 = 0x1e;
    if ((DAT_00001ad0 & 0x10) != 0) {
     uVar2 = 0x96;
    }
    if ((((DAT_00001ad0 & 0x10) == 0) || ((DAT_0000da85 & 0x10) != 0)) && (DAT_00011c17 != '\0')
     ) {
     if (uVar2 < DAT_00001ac4) {
      DAT_00011c16 = '\0';
     }
     if (DAT_00011be1 == '\0') {
      DAT_00011c16 = '\0';
     }
    }
   }
   if (((DAT_00011af2 == '\0') && (DAT_00011af3 == '\0')) && (DAT_00011c16 == '\0')) {
    DAT_00011af2 = '\x01';
   }
  }
 }
 sub_FFF13ED1(DAT_00011c17);
 return;
}

/* @@ 0xFFF682F2 sub_FFF682F2 | 342B | ghidra | callers(0):  */
void sub_FFF682F2(char param_1)
{
 uint uVar1;
 byte bVar2;
 byte bVar3;
 undefined1 *puVar4;
 char cVar7;
 ushort uVar6;
 uint uVar5;
 undefined1 *puVar8;
 int iVar9;
 if (((DAT_00001ad0 & 1) != 0) &&
  (((DAT_00001dec == '\x01' || (iVar9 = sub_FFF645EF(), iVar9 < 1)) &&
   (bVar2 = DAT_00001ad0 & 0xfe, bVar3 = DAT_00001ad0 & 2, DAT_00001ad0 = bVar2, bVar3 == 0)))) {
  puVar8 = &DAT_00001dec;
  puVar4 = DAT_00001e7c;
  for (iVar9 = 0x90; iVar9 != 0; iVar9 = iVar9 + -1) {
   *puVar4 = *puVar8;
   puVar4 = puVar4 + 1;
   puVar8 = puVar8 + 1;
  }
  sub_FFF4DE08();
 }
 if ((((DAT_00001ad0 & 2) != 0) && ((DAT_00001ad0 & 1) == 0)) &&
  (iVar9 = sub_FFF645EF(), iVar9 < 1)) {
  DAT_00001ad0 = DAT_00001ad0 & 0xfd;
  puVar4 = &DAT_00001dec;
  for (iVar9 = 0x90; iVar9 != 0; iVar9 = iVar9 + -1) {
   *puVar4 = 0;
   puVar4 = puVar4 + 1;
  }
  if (param_1 == '\0') {
   DAT_00001ad0 = DAT_00001ad0 | 1;
   sub_FFF64601(&DAT_00011be2,&DAT_00001dec);
  }
  else {
   *DAT_00001e7c = 1;
   DAT_00001e7c[1] = 0;
  }
 }
 if (((DAT_00011c17 != '\0') && (DAT_00001ab9 == '\x01')) &&
  (((DAT_00011ad8 & 0x80) != 0 && (((DAT_00011ad8 & 0x40) == 0 && ((DAT_00001ad0 & 0x10) == 0))))
  )) {
  cVar7 = sub_FFF13E8C();
  uVar6 = sub_FFF13E95();
  uVar5 = (uint)uVar6;
  if (cVar7 != (char)DAT_00001b98) {
   do {
    if (DAT_00001b96 == DAT_00001b94) goto LAB_fff68419;
    uVar1 = (uint)DAT_00001b96;
    sub_FFF67752(&DAT_00001b96,3);
   } while (cVar7 != (&DAT_00001bac)[uVar1 * 0xc0]);
   sub_FFF685EB(&DAT_00001ad8,&DAT_00001bb0 + uVar1 * 0xc0);
   if (DAT_00001ba5 == '\0') {
    DAT_00001ba8 = 0;
   }
   DAT_00001ba5 = '\0';
   DAT_00001ba6 = 0;
   DAT_00001b98._1_1_ = cVar7;
   sub_FFF4DE08();
  }
LAB_fff68419:
  uVar1 = (uint)DAT_00001ba6;
  if (uVar5 != uVar1) {
   iVar9 = -uVar1;
   if (uVar5 <= uVar1) {
    iVar9 = 0x10000 - uVar1;
   }
   DAT_00001ba8 = DAT_00001ba8 + uVar5 + iVar9;
   DAT_00001ba6 = uVar6;
   if (uVar5 + iVar9 != 0) {
    sub_FFF4DE08();
   }
  }
 }
 sub_FFF6864E();
 return;
}

/* @@ 0xFFF68448 sub_FFF68448 | 466B | ghidra | callers(1): sub_FFF64DFE */
void sub_FFF68448(void)
{
 char cVar1;
 if ((DAT_00011a24 == '\x04') || (cVar1 = '\x01', DAT_00011a24 == '\x03')) {
  cVar1 = '\0';
 }
 sub_FFF67AF3();
 sub_FFF680B6(cVar1);
 sub_FFF6822C();
 sub_FFF682F2(cVar1);
 return;
}

/* @@ 0xFFF6846E sub_FFF6846E | 165B | ghidra | callers(1): sub_FFF64DFE */
void sub_FFF6846E(void)
{
 int iVar1;
 if ((((DAT_0000dae6 == '\0') && (iVar1 = sub_FFF63129(), iVar1 < 1)) && (DAT_00011a25 == '\0')) &&
  (((DAT_00011c32 == '\0' && (DAT_00011ad4 == '\0')) && (DAT_0000c3e3 == '\x01')))) {
  iVar1 = sub_FFF6B387();
  if (iVar1 == 2) {
   sub_FFF662DF();
  }
  else {
   if ((iVar1 == 0) || (iVar1 == 3)) {
    DAT_00011c1e = 4;
   }
   else {
    if (iVar1 != 4) goto LAB_fff684e6;
    DAT_00011c1e = 5;
   }
   DAT_0000c3e3 = '\0';
  }
 }
LAB_fff684e6:
 if (DAT_0000dae6 != '\0') {
  sub_FFF661B5();
 }
 if (((DAT_00011a24 == '\x03') || (DAT_00011a24 == '\x04')) || (DAT_00001ab8 != '\x01')) {
  return;
 }
 sub_FFF661B5();
 return;
}

