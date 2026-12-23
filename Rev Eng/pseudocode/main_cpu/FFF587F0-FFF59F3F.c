/* @@ 0xFFF587F0 sub_FFF587F0 | 164B | ghidra | callers(1): sub_FFF5865A */
uint sub_FFF587F0(char *param_1)
{
 byte bVar1;
 ushort uVar4;
 uint uVar2;
 int iVar3;
 char *pcVar5;
 byte bVar6;
 uint uVar7;
 char acStack_1c [6];
 byte local_16;
 uVar4 = sub_FFF58C53();
 uVar2 = (uint)uVar4;
 sub_FFF57B0A(acStack_1c,param_1);
 uVar7 = 0;
 if (((local_16 & 0x7f) == 0x41) || ((local_16 & 0x7f) == 0x20)) {
  for (; uVar7 = uVar7 & 0xffff, uVar7 < uVar2; uVar7 = uVar7 + 1) {
   pcVar5 = (char *)(DAT_00001280 + (uint)*(ushort *)(&DAT_0000c799 + uVar7 * 2) * 7);
   bVar1 = pcVar5[6];
   bVar6 = bVar1 & 0x7f;
   if ((((local_16 ^ bVar1) & 0x80) == 0) &&
    (((bVar6 == 0x20 || (bVar6 == 0x41)) &&
     (iVar3 = sub_FFF7B5FB(acStack_1c,pcVar5,6), iVar3 == 0)))) break;
  }
 }
 else {
  while ((uVar7 = uVar7 & 0xffff, uVar7 < uVar2 &&
     (iVar3 = sub_FFF7B5FB(acStack_1c,
                (char *)(DAT_00001280 +
                    (uint)*(ushort *)(&DAT_0000c799 + uVar7 * 2) * 7),7),
     iVar3 != 0))) {
   uVar7 = uVar7 + 1;
  }
 }
 if (uVar2 <= uVar7) {
  uVar7 = 0xffff;
 }
 return uVar7;
}

/* @@ 0xFFF58894 sub_FFF58894 | 112B | ghidra | callers(1): sub_FFF58610 */
uint sub_FFF58894(char *param_1,char param_2)
{
 char cVar1;
 byte bVar3;
 int iVar2;
 uint uVar4;
 uint uVar5;
 uint uVar6;
 char acStack_24 [5];
 char local_1f;
 char local_1d;
 cVar1 = param_1[5];
 uVar6 = 0xff;
 bVar3 = sub_FFF5AE91('\0');
 uVar5 = 0xff;
 if (bVar3 != 0) {
  for (uVar4 = 0; uVar4 = uVar4 & 0xff, uVar4 < bVar3; uVar4 = uVar4 + 1) {
   sub_FFF5AE35(acStack_24,uVar4);
   if ((cVar1 == local_1f) && (iVar2 = sub_FFF7B5FB(param_1,acStack_24,7), iVar2 == 0)) {
    if (param_1[7] == local_1d) {
     uVar5 = uVar4;
     break;
    }
    if (((param_2 == '\0') && (param_1[7] != ' ')) && (local_1d == ' ')) {
     uVar6 = uVar4;
    }
   }
  }
  if ((uVar5 == 0xff) && (uVar6 != 0xff)) {
   uVar5 = uVar6;
  }
 }
 return uVar5;
}

/* @@ 0xFFF58904 sub_FFF58904 | 30B | ghidra | callers(3): sub_FFF58960, sub_FFF589CC, sub_FFF58A22 */
void sub_FFF58904(undefined1 *param_1,char *param_2)
{
 int iVar1;
 ushort uVar2;
 iVar1 = sub_FFF58636(param_2);
 uVar2 = sub_FFF58C53();
 if (iVar1 < (int)(uint)uVar2) {
  param_1[1] = 0;
  *(short *)(param_1 + 2) = (short)iVar1;
  *param_1 = 2;
 }
 return;
}

/* @@ 0xFFF58922 sub_FFF58922 | 36B | ghidra | callers(3): sub_FFF58960, sub_FFF589CC, sub_FFF58A22 */
void sub_FFF58922(undefined1 *param_1,char *param_2)
{
 int iVar1;
 ushort uVar2;
 undefined1 local_c [4];
 iVar1 = sub_FFF5865A(param_2,local_c);
 uVar2 = sub_FFF58C53();
 if (iVar1 < (int)(uint)uVar2) {
  param_1[1] = local_c[0];
  *(short *)(param_1 + 2) = (short)iVar1;
  *param_1 = 2;
 }
 return;
}

/* @@ 0xFFF58946 sub_FFF58946 | 26B | ghidra | callers(3): sub_FFF58960, sub_FFF589CC, sub_FFF58A22 */
void sub_FFF58946(undefined1 *param_1,char *param_2,char param_3)
{
 int iVar1;
 iVar1 = sub_FFF58610(param_2,param_3);
 if (iVar1 != 0xff) {
  param_1[1] = 0;
  *(short *)(param_1 + 2) = (short)iVar1;
  *param_1 = 1;
 }
 return;
}

/* @@ 0xFFF58960 sub_FFF58960 | 108B | ghidra | callers(1): sub_FFF57D52 */
void sub_FFF58960(char *param_1,char *param_2,char *param_3)
{
 DAT_0000434a = '\0';
 DAT_0000434e = '\0';
 DAT_00004352 = '\0';
 if (*param_1 == '/') {
  sub_FFF58904(&DAT_0000434a,param_1);
 }
 else {
  sub_FFF58946(&DAT_0000434a,param_1,'\0');
 }
 sub_FFF58922(&DAT_0000434e,param_2);
 sub_FFF58922(&DAT_00004352,param_3);
 if (DAT_0000434a == '\0') {
  DAT_0000434a = '\x03';
 }
 if (DAT_0000434e == '\0') {
  DAT_0000434e = '\x03';
 }
 if (DAT_00004352 == '\0') {
  DAT_00004352 = '\x03';
 }
 return;
}

/* @@ 0xFFF589CC sub_FFF589CC | 86B | ghidra | callers(1): sub_FFF57D52 */
void sub_FFF589CC(char param_1,char *param_2)
{
 char cVar1;
 DAT_00004356 = '\0';
 if (param_1 == '\0') {
  cVar1 = '\0';
 }
 else {
  if (param_1 == '\x01') {
   sub_FFF58922(&DAT_00004356,param_2);
   goto LAB_fff58a13;
  }
  if (param_1 != '\x02') {
   if (param_1 == '\x03') {
    sub_FFF58904(&DAT_00004356,param_2);
   }
   goto LAB_fff58a13;
  }
  cVar1 = '\x01';
 }
 sub_FFF58946(&DAT_00004356,param_2,cVar1);
LAB_fff58a13:
 if (DAT_00004356 == '\0') {
  DAT_00004356 = '\x03';
 }
 return;
}

/* @@ 0xFFF58A22 sub_FFF58A22 | 152B | ghidra | callers(1): sub_FFF57D52 */
void sub_FFF58A22(char *param_1,char *param_2,char *param_3,char *param_4,undefined4 param_5)
{
 DAT_0000435a = '\0';
 DAT_0000435e = '\0';
 DAT_00004362 = '\0';
 DAT_00004366 = '\0';
 if (((param_5._0_1_ & 7) == 1) || ((param_5._0_1_ & 7) == 2)) {
  sub_FFF58922(&DAT_0000435a,param_1);
 }
 else {
  sub_FFF58946(&DAT_0000435a,param_1,'\0');
 }
 if (*param_2 == '/') {
  sub_FFF58904(&DAT_0000435e,param_2);
 }
 else {
  sub_FFF58946(&DAT_0000435e,param_2,'\0');
 }
 sub_FFF58922(&DAT_00004362,param_3);
 sub_FFF58922(&DAT_00004366,param_4);
 if (DAT_0000435a == '\0') {
  DAT_0000435a = '\x03';
 }
 if (DAT_0000435e == '\0') {
  DAT_0000435e = '\x03';
 }
 if (DAT_00004362 == '\0') {
  DAT_00004362 = '\x03';
 }
 if (DAT_00004366 == '\0') {
  DAT_00004366 = '\x03';
 }
 return;
}

/* @@ 0xFFF58ABA sub_FFF58ABA | 7B | ghidra | callers(1): sub_FFF57EA9 */
undefined1 * sub_FFF58ABA(void)
{
 return &DAT_0000434a;
}

/* @@ 0xFFF58AC1 sub_FFF58AC1 | 7B | ghidra | callers(1): sub_FFF57EA9 */
undefined1 * sub_FFF58AC1(void)
{
 return &DAT_0000434e;
}

/* @@ 0xFFF58AC8 sub_FFF58AC8 | 7B | ghidra | callers(1): sub_FFF57EA9 */
undefined1 * sub_FFF58AC8(void)
{
 return &DAT_00004352;
}

/* @@ 0xFFF58ACF sub_FFF58ACF | 7B | ghidra | callers(1): sub_FFF57EA9 */
undefined1 * sub_FFF58ACF(void)
{
 return &DAT_00004356;
}

/* @@ 0xFFF58AD6 sub_FFF58AD6 | 7B | ghidra | callers(1): sub_FFF57EA9 */
undefined1 * sub_FFF58AD6(void)
{
 return &DAT_0000435a;
}

/* @@ 0xFFF58ADD sub_FFF58ADD | 7B | ghidra | callers(1): sub_FFF57EA9 */
undefined1 * sub_FFF58ADD(void)
{
 return &DAT_0000435e;
}

/* @@ 0xFFF58AE4 sub_FFF58AE4 | 7B | ghidra | callers(1): sub_FFF57EA9 */
undefined1 * sub_FFF58AE4(void)
{
 return &DAT_00004362;
}

/* @@ 0xFFF58AEB sub_FFF58AEB | 7B | ghidra | callers(1): sub_FFF57EA9 */
undefined1 * sub_FFF58AEB(void)
{
 return &DAT_00004366;
}

/* @@ 0xFFF58AF2 sub_FFF58AF2 | 322B | ghidra | callers(1): sub_FFF58C34 */
void sub_FFF58AF2(void)
{
 uint uVar1;
 ushort uVar2;
 char *pcVar3;
 undefined2 *puVar4;
 undefined1 *puVar5;
 int iVar6;
 int iVar7;
 ushort uVar8;
 char acStack_a0 [8];
 char local_98 [4];
 undefined1 local_94;
 undefined1 *local_8c;
 undefined2 local_88;
 undefined4 auStack_84 [15];
 ushort local_47;
 char local_44 [4];
 undefined1 local_40;
 ushort local_3c;
 undefined4 *local_38;
 char local_30 [4];
 undefined1 local_2c;
 ushort local_28;
 undefined1 *local_24;
 undefined2 local_20;
 pcVar3 = acStack_a0;
 uVar8 = 0xffff;
 for (iVar6 = 8; iVar6 != 0; iVar6 = iVar6 + -1) {
  *pcVar3 = 0x20;
  pcVar3 = pcVar3 + 1;
 }
 DAT_0000436c = 0;
 DAT_0000436a = 0;
 puVar4 = &DAT_0000436e;
 for (iVar6 = 0x708; iVar6 != 0; iVar6 = iVar6 + -1) {
  *(undefined1 *)puVar4 = 0xff;
  puVar4 = (undefined2 *)((int)puVar4 + 1);
 }
 puVar5 = &DAT_00006312;
 for (iVar6 = 0x71; iVar6 != 0; iVar6 = iVar6 + -1) {
  *puVar5 = 0xff;
  puVar5 = puVar5 + 1;
 }
 puVar5 = &DAT_00006383;
 for (iVar6 = 0x71; iVar6 != 0; iVar6 = iVar6 + -1) {
  *puVar5 = 0;
  puVar5 = puVar5 + 1;
 }
 puVar5 = &DAT_000063f4;
 for (iVar6 = 0x71; iVar6 != 0; iVar6 = iVar6 + -1) {
  *puVar5 = 0;
  puVar5 = puVar5 + 1;
 }
 puVar5 = &DAT_00006465;
 for (iVar6 = 0x71; iVar6 != 0; iVar6 = iVar6 + -1) {
  *puVar5 = 0;
  puVar5 = puVar5 + 1;
 }
 puVar5 = &DAT_000064d6;
 for (iVar6 = 0x71; iVar6 != 0; iVar6 = iVar6 + -1) {
  *puVar5 = 0xff;
  puVar5 = puVar5 + 1;
 }
 puVar5 = &DAT_00006547;
 for (iVar6 = 900; iVar6 != 0; iVar6 = iVar6 + -1) {
  *puVar5 = 0xff;
  puVar5 = puVar5 + 1;
 }
 iVar6 = 0;
 sub_FFF5C6E0();
 local_98[0] = '\0';
 local_98[1] = '\0';
 local_98[2] = 0;
 local_8c = &DAT_0000c799;
 local_88 = 0x708;
 local_94 = 5;
 sub_FFF50768(local_98);
 iVar7 = 900;
 do {
  if (899 < *(ushort *)(&DAT_0000c799 + iVar6 * 2)) {
   return;
  }
  local_3c = *(ushort *)(&DAT_0000c799 + iVar6 * 2);
  uVar1 = (uint)local_3c;
  local_44[0] = '\0';
  local_44[1] = '\0';
  local_44[2] = 0;
  local_40 = 0;
  local_38 = auStack_84;
  sub_FFF50768(local_44);
  uVar2 = local_47;
  if ((local_47 < 900) && (uVar8 != local_47)) {
   local_30[0] = '\0';
   local_30[1] = '\0';
   local_30[2] = 0;
   local_2c = 3;
   local_28 = local_47;
   local_20 = 8;
   local_24 = acStack_a0;
   sub_FFF50768(local_30);
   sub_FFF1AAA0(0x64d6,(uint)local_47,0);
   uVar8 = uVar2;
  }
  sub_FFF5934D(auStack_84,acStack_a0,uVar1);
  iVar6 = iVar6 + 1;
  DAT_0000436c = DAT_0000436c + 1;
  DAT_0000436a = DAT_0000436a + 1;
  iVar7 = iVar7 + -1;
 } while (iVar7 != 0);
 return;
}

/* @@ 0xFFF58C34 sub_FFF58C34 | 31B | ghidra | callers(1): sub_FFF506C5 */
undefined4 sub_FFF58C34(void)
{
 sub_FFF58AF2();
 sub_FFF585DE(&DAT_00004a76,&DAT_0000436e);
 _DAT_0000f72b = 0;
 return 1;
}

/* @@ 0xFFF58C53 sub_FFF58C53 | 9B | ghidra | callers(23): sub_FFF4BD9F, sub_FFF4BDD6, sub_FFF4D23C, sub_FFF4D7DF, sub_FFF4D826 */
undefined2 sub_FFF58C53(void)
{
 return DAT_0000436c;
}

/* @@ 0xFFF58C5C sub_FFF58C5C | 36B | ghidra | callers(1): sub_FFF52433 */
uint sub_FFF58C5C(void)
{
 uint uVar1;
 uVar1 = 0;
 do {
  if (899 < *(ushort *)(&DAT_0000c799 + uVar1 * 2)) break;
  uVar1 = uVar1 + 1 & 0xffff;
 } while (uVar1 < 900);
 DAT_0000436c = (short)uVar1;
 return uVar1;
}

/* @@ 0xFFF58C80 sub_FFF58C80 | 2B | ghidra | callers(2): sub_FFF3A786, sub_FFF4CB5E */
undefined2 sub_FFF58C80(void)
{
 undefined2 uVar1;
 uVar1 = sub_FFF58C53();
 return uVar1;
}

/* @@ 0xFFF58C82 sub_FFF58C82 | 24B | ghidra | callers(10): sub_FFF1F60A, sub_FFF261D8, sub_FFF4D0E7, sub_FFF4D0F5, sub_FFF4D11F */
bool sub_FFF58C82(uint param_1)
{
 bool bVar1;
 bVar1 = sub_FFF1AA89(0xced3,(uint)*(ushort *)(&DAT_0000c799 + (param_1 & 0xffff) * 2));
 return bVar1;
}

/* @@ 0xFFF58C9A sub_FFF58C9A | 55B | ghidra | callers(3): sub_FFF1F60A, sub_FFF4CC5A, sub_FFF50F09 */
void sub_FFF58C9A(byte param_1,ushort param_2)
{
 if ((uint)param_2 < (uint)DAT_0000436c) {
  sub_FFF1AAA0(0xced3,(uint)*(ushort *)(&DAT_0000c799 + (uint)param_2 * 2),(uint)param_1);
  sub_FFF57811(param_2,param_2,param_1);
 }
 return;
}

/* @@ 0xFFF58CD1 sub_FFF58CD1 | 124B | ghidra | callers(1): sub_FFF50F43 */
undefined4 sub_FFF58CD1(byte param_1,uint param_2)
{
 ushort uVar1;
 ushort uVar2;
 short sVar4;
 uint uVar3;
 bool bVar5;
 uint uVar6;
 undefined4 uVar7;
 uVar1 = (&DAT_0000cea1)[param_2 & 0xff];
 uVar6 = (uint)uVar1;
 uVar7 = 1;
 if (uVar6 < DAT_0000436c) {
  sVar4 = sub_FFF58F90(param_2 & 0xff);
  uVar3 = (int)sVar4 + uVar6;
  for (; uVar6 = uVar6 & 0xffff, uVar6 < (uVar3 & 0xffff); uVar6 = uVar6 + 1) {
   uVar2 = *(ushort *)(&DAT_0000c799 + uVar6 * 2);
   bVar5 = sub_FFF58D4D(uVar6);
   if ((bVar5) || (param_1 == 0)) {
    sub_FFF1AAA0(0xced3,(uint)uVar2,(uint)param_1);
    uVar7 = 0;
   }
  }
  sub_FFF57811(uVar1,(short)uVar3 - 1,param_1);
 }
 return uVar7;
}

/* @@ 0xFFF58D4D sub_FFF58D4D | 24B | ghidra | callers(11): sub_FFF1F60A, sub_FFF4D0E7, sub_FFF4D0F5, sub_FFF4D11F, sub_FFF50F09 */
bool sub_FFF58D4D(uint param_1)
{
 bool bVar1;
 bVar1 = sub_FFF1AA89(0x6383,(uint)*(ushort *)(&DAT_0000c799 + (param_1 & 0xffff) * 2));
 return bVar1;
}

/* @@ 0xFFF58D65 sub_FFF58D65 | 24B | ghidra | callers(9): sub_FFF3B40E, sub_FFF4BC48, sub_FFF4D0E7, sub_FFF4D0F5, sub_FFF4D283 */
bool sub_FFF58D65(uint param_1)
{
 bool bVar1;
 bVar1 = sub_FFF1AA89(0x63f4,(uint)*(ushort *)(&DAT_0000c799 + (param_1 & 0xffff) * 2));
 return bVar1;
}

/* @@ 0xFFF58D7D sub_FFF58D7D | 29B | ghidra | callers(2): sub_FFF4BD5F, sub_FFF4BD9F */
bool sub_FFF58D7D(uint param_1)
{
 return (&DAT_00004a76)[(uint)*(ushort *)(&DAT_0000c799 + (param_1 & 0xffff) * 2) * 7] == '*';
}

/* @@ 0xFFF58D9A sub_FFF58D9A | 27B | ghidra | callers(1): sub_FFF58DB5 */
undefined4 sub_FFF58D9A(undefined2 param_1)
{
 undefined4 local_18;
 char local_14 [4];
 undefined1 local_10;
 undefined2 local_c;
 undefined1 *local_8;
 local_8 = (undefined1 *)&local_18;
 local_14[0] = '\0';
 local_14[1] = '\0';
 local_14[2] = 0;
 local_10 = 8;
 local_c = param_1;
 sub_FFF50768(local_14);
 return local_18;
}

/* @@ 0xFFF58DB5 sub_FFF58DB5 | 31B | ghidra | callers(0):  */
undefined4 sub_FFF58DB5(uint param_1)
{
 undefined4 uVar1;
 uVar1 = 0xffffffff;
 if (*(ushort *)(&DAT_0000c799 + (param_1 & 0xffff) * 2) < 900) {
  uVar1 = sub_FFF58D9A(*(ushort *)(&DAT_0000c799 + (param_1 & 0xffff) * 2));
 }
 return uVar1;
}

/* @@ 0xFFF58DD4 sub_FFF58DD4 | 51B | ghidra | callers(1): sub_FFF51ABD */
undefined4 sub_FFF58DD4(uint param_1)
{
 int iVar1;
 undefined4 local_4;
 local_4 = 0;
 if ((*(ushort *)(&DAT_0000c799 + (param_1 & 0xffff) * 2) < 900) &&
  (iVar1 = (uint)*(ushort *)(&DAT_0000c799 + (param_1 & 0xffff) * 2) * 7,
  (&DAT_00004a76)[iVar1] == '*')) {
  local_4 = *(undefined4 *)(&DAT_00004a77 + iVar1);
 }
 return local_4;
}

/* @@ 0xFFF58E07 sub_FFF58E07 | 27B | ghidra | callers(1): sub_FFF58E22 */
int sub_FFF58E07(undefined2 param_1,undefined4 param_2)
{
 char cVar1;
 undefined4 local_18;
 char local_14 [4];
 undefined1 local_10;
 undefined2 local_c;
 undefined1 *local_8;
 local_8 = (undefined1 *)&local_18;
 local_14[0] = '\0';
 local_14[1] = '\0';
 local_14[2] = 1;
 local_10 = 8;
 local_18 = param_2;
 local_c = param_1;
 cVar1 = sub_FFF50768(local_14);
 return (int)cVar1;
}

/* @@ 0xFFF58E22 sub_FFF58E22 | 23B | ghidra | callers(0):  */
void sub_FFF58E22(uint param_1,undefined4 param_2)
{
 if (*(ushort *)(&DAT_0000c799 + (param_1 & 0xffff) * 2) < 900) {
  sub_FFF58E07(*(ushort *)(&DAT_0000c799 + (param_1 & 0xffff) * 2),param_2);
  return;
 }
 return;
}

/* @@ 0xFFF58E39 sub_FFF58E39 | 21B | ghidra | callers(3): sub_FFF4BC48, sub_FFF4BD5F, sub_FFF4BD9F */
undefined2 sub_FFF58E39(uint param_1)
{
 return (&DAT_0000436e)[*(ushort *)(&DAT_0000c799 + (param_1 & 0xffff) * 2)];
}

/* @@ 0xFFF58E4E sub_FFF58E4E | 44B | ghidra | callers(8): sub_FFF4BE64, sub_FFF4D1C9, sub_FFF4D361, sub_FFF4D3E5, sub_FFF4D50E */
int sub_FFF58E4E(undefined4 param_1,uint param_2)
{
 char cVar1;
 char acStack_14 [4];
 undefined1 uStack_10;
 undefined2 uStack_c;
 undefined4 uStack_8;
 uStack_c = *(undefined2 *)(&DAT_0000c799 + (param_2 & 0xffff) * 2);
 acStack_14[0] = '\0';
 acStack_14[1] = 0;
 acStack_14[2] = 0;
 uStack_10 = 1;
 uStack_8 = param_1;
 cVar1 = sub_FFF50768(acStack_14);
 return (int)cVar1;
}

/* @@ 0xFFF58E5C sub_FFF58E5C | 30B | ghidra | callers(0):  */
int sub_FFF58E5C(undefined4 param_1,undefined2 param_2)
{
 char cVar1;
 char local_14 [4];
 undefined1 local_10;
 undefined2 local_c;
 undefined4 local_8;
 local_14[0] = '\0';
 local_14[1] = 0;
 local_14[2] = 0;
 local_10 = 1;
 local_c = param_2;
 local_8 = param_1;
 cVar1 = sub_FFF50768(local_14);
 return (int)cVar1;
}

/* @@ 0xFFF58E7A sub_FFF58E7A | 44B | ghidra | callers(5): sub_FFF4BE64, sub_FFF4D367, sub_FFF4D411, sub_FFF4D54B, sub_FFF51ABD */
int sub_FFF58E7A(undefined4 param_1,ushort param_2)
{
 char cVar1;
 char local_14 [4];
 undefined1 local_10;
 undefined2 uStack_c;
 undefined4 local_8;
 local_14[1] = 0;
 local_14[2] = 0;
 uStack_c = *(undefined2 *)(&DAT_0000c799 + (uint)param_2 * 2);
 local_14[0] = '\0';
 local_10 = 6;
 local_8 = param_1;
 cVar1 = sub_FFF50768(local_14);
 return (int)cVar1;
}

/* @@ 0xFFF58EA6 sub_FFF58EA6 | 41B | ghidra | callers(5): sub_FFF4BE64, sub_FFF4D36D, sub_FFF514A8, sub_FFF51ABD, sub_FFF57275 */
void sub_FFF58EA6(undefined1 *param_1,uint param_2)
{
 int iVar1;
 if ((&DAT_00004a76)[(uint)*(ushort *)(&DAT_0000c799 + (param_2 & 0xffff) * 2) * 7] != 0x2a) {
  sub_FFF57B6D(param_1,&DAT_00004a76 +
            (uint)*(ushort *)(&DAT_0000c799 + (param_2 & 0xffff) * 2) * 7);
  return;
 }
 for (iVar1 = 8; iVar1 != 0; iVar1 = iVar1 + -1) {
  *param_1 = 0x20;
  param_1 = param_1 + 1;
 }
 return;
}

/* @@ 0xFFF58ECF sub_FFF58ECF | 32B | ghidra | callers(0):  */
void sub_FFF58ECF(undefined1 *param_1,uint param_2)
{
 int iVar1;
 if ((&DAT_00004a76)[(param_2 & 0xffff) * 7] != 0x2a) {
  sub_FFF57B6D(param_1,&DAT_00004a76 + (param_2 & 0xffff) * 7);
  return;
 }
 for (iVar1 = 8; iVar1 != 0; iVar1 = iVar1 + -1) {
  *param_1 = 0x20;
  param_1 = param_1 + 1;
 }
 return;
}

/* @@ 0xFFF58EEF sub_FFF58EEF | 23B | ghidra | callers(1): sub_FFF5A60F */
void sub_FFF58EEF(char *param_1,uint param_2)
{
 sub_FFF59742(param_1,(&DAT_0000436e)[*(ushort *)(&DAT_0000c799 + (param_2 & 0xffff) * 2)]);
 return;
}

/* @@ 0xFFF58F06 sub_FFF58F06 | 33B | ghidra | callers(0):  */
uint sub_FFF58F06(undefined2 param_1)
{
 byte local_18 [4];
 char local_14 [4];
 undefined1 local_10;
 undefined2 local_c;
 undefined1 *local_8;
 local_8 = local_18;
 local_14[0] = '\0';
 local_14[1] = '\0';
 local_14[2] = 0;
 local_10 = 7;
 local_c = param_1;
 sub_FFF50768(local_14);
 return (local_18[0] & 0xf) >> 2;
}

/* @@ 0xFFF58F27 sub_FFF58F27 | 44B | ghidra | callers(0):  */
uint sub_FFF58F27(short param_1)
{
 uint uVar1;
 uVar1 = 0;
 do {
  if (*(short *)(&DAT_0000c799 + uVar1 * 2) == param_1) break;
  uVar1 = uVar1 + 1 & 0xffff;
 } while (uVar1 < DAT_0000436c);
 if (DAT_0000436c < uVar1) {
  uVar1 = 0xffff;
 }
 return uVar1;
}

/* @@ 0xFFF58F53 sub_FFF58F53 | 49B | ghidra | callers(12): sub_FFF4CEA3, sub_FFF4CF29, sub_FFF4D069, sub_FFF4D0A0, sub_FFF518BD */
uint sub_FFF58F53(ushort param_1)
{
 uint uVar1;
 uint uVar2;
 uVar1 = 0x19;
 uVar2 = uVar1;
 if (param_1 < DAT_0000436c) {
  do {
   if ((*(ushort *)(&DAT_0000ce9f + uVar2 * 2) != 0xffff) &&
    (*(ushort *)(&DAT_0000ce9f + uVar2 * 2) <= param_1)) {
    uVar1 = uVar2 - 1;
    break;
   }
   uVar2 = uVar2 - 1 & 0xff;
   uVar1 = 0;
  } while (uVar2 != 0);
 }
 return uVar1 & 0xff;
}

/* @@ 0xFFF58F84 sub_FFF58F84 | 12B | ghidra | callers(2): sub_FFF51CB3, sub_FFF57144 */
undefined2 sub_FFF58F84(uint param_1)
{
 return (&DAT_0000cea1)[param_1 & 0xff];
}

/* @@ 0xFFF58F90 sub_FFF58F90 | 78B | ghidra | callers(10): sub_FFF37B36, sub_FFF4D0E7, sub_FFF4D0F5, sub_FFF50BD4, sub_FFF50CD1 */
short sub_FFF58F90(uint param_1)
{
 short *psVar1;
 uint uVar2;
 short sVar3;
 uVar2 = param_1 & 0xff;
 sVar3 = 0;
 if ((DAT_0000436c != 0) && ((ushort)(&DAT_0000cea1)[uVar2] < 900)) {
  psVar1 = &DAT_0000cea1 + uVar2;
  do {
   if (0x17 < uVar2) goto LAB_fff58fd3;
   uVar2 = uVar2 + 1 & 0xff;
  } while (899 < (ushort)(&DAT_0000cea1)[uVar2]);
  sVar3 = (&DAT_0000cea1)[uVar2] - *psVar1;
LAB_fff58fd3:
  if (sVar3 == 0) {
   sVar3 = DAT_0000436c - *psVar1;
  }
 }
 return sVar3;
}

/* @@ 0xFFF58FDE sub_FFF58FDE | 62B | ghidra | callers(6): sub_FFF4C909, sub_FFF521EF, sub_FFF53209, sub_FFF5721B, sub_FFF57469 */
uint sub_FFF58FDE(int param_1)
{
 uint uVar1;
 ushort in_R2;
 char local_1c [4];
 undefined1 local_18;
 undefined2 uStack_14;
 int local_10;
 local_1c[0] = '\0';
 local_1c[1] = '\0';
 local_1c[2] = 0;
 local_18 = 0;
 uStack_14 = *(undefined2 *)(&DAT_0000c799 + (uint)in_R2 * 2);
 local_10 = param_1;
 sub_FFF50768(local_1c);
 sub_FFF59742((char *)(param_1 + 0x2a),*(ushort *)(param_1 + 0x3d));
 uVar1 = sub_FFF58F53(in_R2);
 *(char *)(param_1 + 0x3c) = (char)uVar1;
 return uVar1;
}

/* @@ 0xFFF5901C sub_FFF5901C | 88B | ghidra | callers(2): sub_FFF50BAB, sub_FFF50CA6 */
void sub_FFF5901C(undefined1 *param_1,undefined2 param_2,undefined1 param_3)
{
 sub_FFF57C19(3);
 sub_FFF597FB(param_1,param_2,param_3);
 return;
}

/* @@ 0xFFF59035 sub_FFF59035 | 58B | ghidra | callers(1): sub_FFF50E1C */
void sub_FFF59035(ushort param_1)
{
 uint uVar1;
 ushort uVar2;
 uVar1 = (uint)param_1;
 uVar2 = *(ushort *)(&DAT_0000c799 + uVar1 * 2);
 sub_FFF595AA(param_1);
 sub_FFF5945E((uint)uVar2);
 sub_FFF57360(uVar1);
 sub_FFF57661(uVar1);
 DAT_0000436a = DAT_0000436c;
 return;
}

/* @@ 0xFFF5906F sub_FFF5906F | 117B | ghidra | callers(4): sub_FFF511AB, sub_FFF51217, sub_FFF56FD5, sub_FFF590E4 */
void sub_FFF5906F(undefined4 *param_1)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = (undefined1 *)((int)param_1 + 10);
 for (iVar2 = 0x10; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 puVar1 = (undefined1 *)((int)param_1 + 0x1a);
 for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 puVar1 = (undefined1 *)((int)param_1 + 0x22);
 for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 puVar1 = (undefined1 *)((int)param_1 + 0x2a);
 for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 *(undefined1 *)(param_1 + 0xf) = 0;
 *(undefined1 *)((int)param_1 + 9) = 0;
 *param_1 = 0;
 param_1[1] = 0;
 puVar1 = (undefined1 *)((int)param_1 + 0x32);
 *(byte *)(param_1 + 2) = *(byte *)(param_1 + 2) & 0x3f;
 *(byte *)(param_1 + 2) = *(byte *)(param_1 + 2) & 0xdf;
 *(byte *)(param_1 + 2) = *(byte *)(param_1 + 2) & 0xef;
 *(byte *)(param_1 + 2) = *(byte *)(param_1 + 2) & 0xf3;
 for (iVar2 = 3; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 *(undefined1 *)((int)param_1 + 0x35) = 0x4e;
 puVar1 = (undefined1 *)((int)param_1 + 0x36);
 for (iVar2 = 3; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 *(undefined1 *)((int)param_1 + 0x39) = 0x45;
 *(undefined2 *)((int)param_1 + 0x3a) = 0x7fff;
 *(undefined2 *)((int)param_1 + 0x3d) = 0xffff;
 return;
}

/* @@ 0xFFF590E4 sub_FFF590E4 | 38B | ghidra | callers(0):  */
void sub_FFF590E4(undefined4 *param_1,ushort param_2)
{
 if (((uint)param_2 < (uint)DAT_0000436c) && (*(ushort *)(&DAT_0000c799 + (uint)param_2 * 2) < 900)
  ) {
  sub_FFF58FDE((int)param_1);
  return;
 }
 sub_FFF5906F(param_1);
 return;
}

/* @@ 0xFFF5910A sub_FFF5910A | 47B | ghidra | callers(1): sub_FFF506A8 */
void sub_FFF5910A(void)
{
 undefined1 *puVar1;
 undefined2 *puVar2;
 int iVar3;
 puVar1 = &DAT_0000c799;
 for (iVar3 = 0x708; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = 0xff;
  puVar1 = puVar1 + 1;
 }
 puVar2 = &DAT_0000cea1;
 for (iVar3 = 0x32; iVar3 != 0; iVar3 = iVar3 + -1) {
  *(undefined1 *)puVar2 = 0xff;
  puVar2 = (undefined2 *)((int)puVar2 + 1);
 }
 puVar1 = &DAT_0000ced3;
 for (iVar3 = 0x71; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 sub_FFF59771('\0');
 return;
}

/* @@ 0xFFF59139 sub_FFF59139 | 156B | ghidra | callers(1): sub_FFF50ED5 */
uint sub_FFF59139(ushort param_1,ushort param_2)
{
 uint uVar1;
 undefined2 uVar2;
 undefined2 *puVar3;
 undefined2 *puVar4;
 undefined2 *puVar5;
 int iVar6;
 int iVar7;
 uint uVar8;
 uVar8 = (uint)param_1;
 uVar2 = *(undefined2 *)(&DAT_0000c799 + uVar8 * 2);
 uVar1 = (uint)(ushort)((DAT_0000436c < param_2) * DAT_0000436c +
            (DAT_0000436c >= param_2) * param_2);
 if (uVar8 != uVar1) {
  if (uVar1 < uVar8) {
   puVar5 = (undefined2 *)(&DAT_0000c799 + uVar1 * 2);
   puVar3 = &DAT_0000c79b + uVar1;
   iVar6 = uVar8 - uVar1;
   iVar7 = iVar6 * 2;
   if (puVar5 < puVar3) {
    puVar3 = puVar3 + iVar6;
    puVar4 = puVar5 + iVar6;
    while( true ) {
     puVar4 = (undefined2 *)((int)puVar4 + -1);
     puVar3 = (undefined2 *)((int)puVar3 + -1);
     if (iVar7 == 0) break;
     *(undefined1 *)puVar3 = *(undefined1 *)puVar4;
     iVar7 = iVar7 + -1;
    }
   }
   else {
    puVar4 = puVar5;
    for (; iVar7 != 0; iVar7 = iVar7 + -1) {
     *(undefined1 *)puVar3 = *(undefined1 *)puVar4;
     puVar3 = (undefined2 *)((int)puVar3 + 1);
     puVar4 = (undefined2 *)((int)puVar4 + 1);
    }
   }
   *puVar5 = uVar2;
   uVar8 = uVar1;
  }
  else {
   puVar3 = (undefined2 *)(&DAT_0000c799 + uVar8 * 2);
   puVar5 = &DAT_0000c79b + uVar8;
   iVar6 = (uVar1 - uVar8) + -1;
   iVar7 = iVar6 * 2;
   if (puVar5 < puVar3) {
    puVar3 = puVar3 + iVar6;
    puVar5 = puVar5 + iVar6;
    while( true ) {
     puVar5 = (undefined2 *)((int)puVar5 + -1);
     puVar3 = (undefined2 *)((int)puVar3 + -1);
     if (iVar7 == 0) break;
     *(undefined1 *)puVar3 = *(undefined1 *)puVar5;
     iVar7 = iVar7 + -1;
    }
   }
   else {
    for (; iVar7 != 0; iVar7 = iVar7 + -1) {
     *(undefined1 *)puVar3 = *(undefined1 *)puVar5;
     puVar3 = (undefined2 *)((int)puVar3 + 1);
     puVar5 = (undefined2 *)((int)puVar5 + 1);
    }
   }
   uVar8 = uVar1 - 1 & 0xffff;
   *(undefined2 *)(&DAT_0000c799 + uVar8 * 2) = uVar2;
  }
 }
 sub_FFF57A26(param_1,(short)uVar8);
 sub_FFF5739C();
 sub_FFF576AD();
 return uVar8;
}

/* @@ 0xFFF591D5 sub_FFF591D5 | 40B | ghidra | callers(4): sub_FFF51217, sub_FFF51590, sub_FFF51680, sub_FFF591FD */
byte sub_FFF591D5(undefined *param_1)
{
 byte bVar1;
 undefined **ppuVar2;
 bVar1 = 0;
 ppuVar2 = &PTR_DAT_fff87690;
 while ((param_1 < *ppuVar2 || (ppuVar2[1] <= param_1))) {
  bVar1 = bVar1 + 1;
  ppuVar2 = ppuVar2 + 2;
  if (3 < bVar1) {
   return 5;
  }
 }
 return bVar1;
}

/* @@ 0xFFF591FD sub_FFF591FD | 9B | ghidra | callers(3): sub_FFF50928, sub_FFF5154E, sub_FFF52433 */
bool sub_FFF591FD(undefined *param_1)
{
 byte bVar1;
 bVar1 = sub_FFF591D5(param_1);
 return bVar1 != 5;
}

/* @@ 0xFFF59206 sub_FFF59206 | 75B | ghidra | callers(2): sub_FFF59251, sub_FFF5926D */
int sub_FFF59206(char *param_1)
{
 bool bVar1;
 char *pcVar2;
 uint uVar3;
 uint uVar4;
 uint uVar5;
 uVar4 = 0;
 uVar5 = 0;
 uVar3 = 8;
 pcVar2 = param_1;
 do {
  if (*pcVar2 != '\0') break;
  uVar4 = uVar4 + 1 & 0xff;
  pcVar2 = pcVar2 + 1;
 } while (uVar4 < 0x71);
 if (0x6f < uVar4) {
  uVar3 = 4;
 }
 do {
  bVar1 = sub_FFF1AA89((int)(param_1 + uVar4),uVar5);
  if (bVar1) {
   return uVar4 * 8 + uVar5;
  }
  uVar5 = uVar5 + 1 & 0xff;
 } while (uVar5 < uVar3);
 return 0xffff;
}

/* @@ 0xFFF59251 sub_FFF59251 | 28B | ghidra | callers(1): sub_FFF599DD */
int sub_FFF59251(void)
{
 int iVar1;
 if (DAT_0000436c < 900) {
  iVar1 = sub_FFF59206(&DAT_00006312);
  return iVar1;
 }
 return 0xffff;
}

/* @@ 0xFFF5926D sub_FFF5926D | 8B | ghidra | callers(1): sub_FFF597C0 */
int sub_FFF5926D(void)
{
 int iVar1;
 iVar1 = sub_FFF59206(&DAT_000064d6);
 return iVar1;
}

/* @@ 0xFFF59275 sub_FFF59275 | 57B | ghidra | callers(1): sub_FFF5945E */
uint sub_FFF59275(short param_1,uint param_2)
{
 uint uVar1;
 uVar1 = 0;
LAB_fff59281:
 do {
  if ((&DAT_0000436e)[uVar1] != param_1) {
   uVar1 = uVar1 + 1 & 0xffff;
   if (uVar1 < 900) goto LAB_fff59281;
  }
  if (((param_2 & 0xffff) != uVar1) || (uVar1 = uVar1 + 1 & 0xffff, 899 < uVar1)) {
   if (899 < uVar1) {
    uVar1 = 0xffff;
   }
   return uVar1;
  }
 } while( true );
}

/* @@ 0xFFF592AE sub_FFF592AE | 159B | ghidra | callers(1): sub_FFF599DD | strings:          */
uint sub_FFF592AE(char *param_1,char param_2)
{
 uint uVar1;
 char cVar2;
 int iVar3;
 bool bVar4;
 char *pcVar5;
 char cVar6;
 uint uVar7;
 char local_3c [8];
 char local_34 [4];
 undefined1 local_30;
 undefined2 local_2c;
 char *local_28;
 undefined2 local_24;
 char acStack_20 [8];
 iVar3 = sub_FFF7B5FB(param_1,"        ",8);
 if (iVar3 != 0) {
  sub_FFF57B0A(local_3c,param_1);
  pcVar5 = local_3c;
  iVar3 = 7;
  cVar6 = '\0';
  do {
   cVar2 = *pcVar5;
   pcVar5 = pcVar5 + 1;
   cVar6 = cVar6 + cVar2;
   iVar3 = iVar3 + -1;
  } while (iVar3 != 0);
  uVar7 = 0;
  while (uVar1 = uVar7 & 0xffff, uVar1 < DAT_0000436c) {
   bVar4 = sub_FFF1AA89(0x64d6,uVar1);
   if ((!bVar4) && (cVar6 == (&DAT_00006547)[uVar1])) {
    local_28 = acStack_20;
    local_34[1] = 0;
    local_34[2] = 0;
    local_30 = 3;
    local_2c = (undefined2)uVar7;
    local_24 = 8;
    local_34[0] = param_2;
    sub_FFF50768(local_34);
    iVar3 = sub_FFF7B5FB(acStack_20,param_1,8);
    if (iVar3 == 0) {
     return uVar1;
    }
   }
   uVar7 = uVar1 + 1;
  }
 }
 return 0xffff;
}

/* @@ 0xFFF5934D sub_FFF5934D | 273B | ghidra | callers(2): sub_FFF58AF2, sub_FFF59803 | strings:          */
void sub_FFF5934D(undefined4 *param_1,char *param_2,uint param_3)
{
 uint uVar1;
 char cVar2;
 int iVar3;
 char *pcVar4;
 char cVar5;
 int iVar6;
 char *pcVar7;
 bool bVar8;
 char local_24 [8];
 pcVar7 = (char *)((int)param_1 + 0x22);
 uVar1 = param_3 & 0xffff;
 cVar5 = '\0';
 iVar3 = sub_FFF7B5FB(pcVar7,"        ",8);
 iVar6 = 0;
 bVar8 = iVar3 == 0;
 sub_FFF1AAA0(0x6312,uVar1,0);
 iVar3 = sub_FFF50928((undefined *)*param_1);
 if (iVar3 == 0) {
  if (((*(byte *)(param_1 + 2) >> 6 == 0) && (!bVar8)) || (iVar6 = 1, bVar8)) {
   cVar5 = '\0';
  }
  else {
   cVar5 = '\x01';
  }
 }
 sub_FFF5C73E(uVar1,(int)param_1,cVar5);
 sub_FFF1AAA0(0x6383,uVar1,iVar6);
 iVar3 = 0;
 if (*(ushort *)((int)param_1 + 0x3d) < 900) {
  if ((param_2[7] == 'G') && (!bVar8)) {
   iVar3 = 1;
  }
  sub_FFF57B0A(local_24,param_2);
  pcVar4 = local_24;
  iVar6 = 7;
  cVar5 = '\0';
  do {
   cVar2 = *pcVar4;
   pcVar4 = pcVar4 + 1;
   cVar5 = cVar5 + cVar2;
   iVar6 = iVar6 + -1;
  } while (iVar6 != 0);
  (&DAT_00006547)[*(ushort *)((int)param_1 + 0x3d)] = cVar5;
 }
 sub_FFF1AAA0(0x63f4,uVar1,iVar3);
 if ((iVar3 != 0) && (iVar6 = sub_FFF7B5FB(pcVar7,param_2,7), iVar6 != 0)) {
  iVar3 = 0;
 }
 sub_FFF1AAA0(0x6465,uVar1,iVar3);
 (&DAT_0000436e)[uVar1] = *(undefined2 *)((int)param_1 + 0x3d);
 sub_FFF57B0A(&DAT_00004a76 + uVar1 * 7,pcVar7);
 if (!bVar8) {
  return;
 }
 (&DAT_00004a76)[uVar1 * 7] = '*';
 *(undefined4 *)(&DAT_00004a77 + uVar1 * 7) = *param_1;
 return;
}

/* @@ 0xFFF5945E sub_FFF5945E | 131B | ghidra | callers(2): sub_FFF59035, sub_FFF599DD */
void sub_FFF5945E(uint param_1)
{
 uint uVar1;
 ushort *puVar2;
 uVar1 = param_1 & 0xffff;
 sub_FFF1AAA0(0x6312,uVar1,1);
 sub_FFF5C70C(uVar1);
 sub_FFF1AAA0(0x6383,uVar1,0);
 sub_FFF1AAA0(0x6465,uVar1,0);
 sub_FFF1AAA0(0x63f4,uVar1,0);
 sub_FFF1AAA0(0xced3,uVar1,0);
 puVar2 = &DAT_0000436e + uVar1;
 if ((*puVar2 < 900) && (uVar1 = sub_FFF59275(*puVar2,uVar1), 899 < uVar1)) {
  sub_FFF1AAA0(0x64d6,(uint)*puVar2,1);
 }
 *puVar2 = 0xffff;
 return;
}

/* @@ 0xFFF594E1 sub_FFF594E1 | 201B | ghidra | callers(2): sub_FFF595AA, sub_FFF596B1 */
int sub_FFF594E1(ushort param_1,uint param_2,char param_3)
{
 uint uVar1;
 uint uVar2;
 short sVar3;
 uint uVar4;
 undefined2 *puVar5;
 char cVar6;
 undefined2 *puVar7;
 int iVar8;
 uint uVar9;
 uint uVar10;
 undefined2 *puVar11;
 char local_34 [4];
 undefined1 local_30;
 ushort local_2c;
 undefined2 *local_28;
 short local_24;
 undefined1 *local_20;
 uVar1 = (uint)param_1;
 uVar9 = param_2 & 0xff;
 uVar10 = (DAT_0000436c - uVar1) - 1;
 uVar2 = uVar10 & 0xffff;
 local_20 = &DAT_0000c799;
 puVar11 = (undefined2 *)(&DAT_0000c799 + uVar1 * 2);
 if (uVar1 == (ushort)(&DAT_0000cea1)[uVar9]) {
  if (uVar9 == 0x18) {
   if ((uVar1 + 1 & 0xffff) != (uint)DAT_0000436c) goto LAB_fff59531;
  }
  else {
   uVar4 = sub_FFF58F53((ushort)(uVar1 + 1));
   if (uVar4 == uVar9) goto LAB_fff59531;
  }
  (&DAT_0000cea1)[uVar9] = 0xffff;
 }
LAB_fff59531:
 while( true ) {
  uVar9 = uVar9 + 1 & 0xff;
  if (0x18 < uVar9) break;
  sVar3 = (&DAT_0000cea1)[uVar9];
  if (sVar3 != -1) {
   (&DAT_0000cea1)[uVar9] = sVar3 + -1;
  }
 }
 if (uVar2 != 0) {
  puVar7 = &DAT_0000c79b + uVar1;
  iVar8 = uVar2 * 2;
  if (puVar7 < puVar11) {
   puVar5 = puVar11 + uVar2;
   puVar7 = puVar7 + uVar2;
   while( true ) {
    puVar7 = (undefined2 *)((int)puVar7 + -1);
    puVar5 = (undefined2 *)((int)puVar5 + -1);
    if (iVar8 == 0) break;
    *(undefined1 *)puVar5 = *(undefined1 *)puVar7;
    iVar8 = iVar8 + -1;
   }
  }
  else {
   puVar5 = puVar11;
   for (; iVar8 != 0; iVar8 = iVar8 + -1) {
    *(undefined1 *)puVar5 = *(undefined1 *)puVar7;
    puVar5 = (undefined2 *)((int)puVar5 + 1);
    puVar7 = (undefined2 *)((int)puVar7 + 1);
   }
  }
 }
 DAT_0000436c = DAT_0000436c - 1;
 local_24 = (short)uVar10 * 2 + 2;
 *(undefined2 *)(local_20 + (uint)DAT_0000436c * 2) = 0xffff;
 local_34[1] = 0;
 local_34[2] = 1;
 local_30 = 4;
 local_34[0] = param_3;
 local_2c = param_1;
 local_28 = puVar11;
 cVar6 = sub_FFF50768(local_34);
 return (int)cVar6;
}

/* @@ 0xFFF595AA sub_FFF595AA | 32B | ghidra | callers(2): sub_FFF52433, sub_FFF59035 */
void sub_FFF595AA(ushort param_1)
{
 uint uVar1;
 if (param_1 < DAT_0000436c) {
  uVar1 = sub_FFF58F53(param_1);
  sub_FFF594E1(param_1,uVar1,'\0');
 }
 return;
}

/* @@ 0xFFF595CA sub_FFF595CA | 231B | ghidra | callers(2): sub_FFF596B1, sub_FFF599DD */
uint sub_FFF595CA(uint param_1,undefined2 param_2,uint param_3,char param_4)
{
 ushort uVar1;
 uint uVar2;
 undefined2 *puVar3;
 undefined2 *puVar4;
 uint uVar5;
 int iVar6;
 uint uVar7;
 ushort *puVar8;
 char local_34 [4];
 undefined1 local_30;
 ushort local_2c;
 undefined2 *local_28;
 undefined2 local_24;
 undefined2 *local_20;
 puVar8 = &DAT_0000cea1 + (param_3 & 0xff);
 uVar7 = param_1 & 0xffff;
 local_20 = &DAT_0000cea1;
 if (uVar7 < *puVar8) {
  uVar7 = 0xffff;
 }
 uVar5 = (uint)DAT_0000436c;
 do {
  param_3 = param_3 + 1 & 0xff;
  if (0x18 < param_3) goto LAB_fff59610;
  uVar2 = (uint)(ushort)(&DAT_0000cea1)[param_3];
 } while (uVar5 <= uVar2);
 uVar7 = (uVar2 < uVar7) * uVar2 + (uVar2 >= uVar7) * uVar7;
LAB_fff59610:
 uVar7 = uVar7 & 0xffff;
 if (uVar7 < uVar5) {
  uVar2 = uVar5 - uVar7 & 0xffff;
  local_28 = (undefined2 *)(&DAT_0000c799 + uVar7 * 2);
  if (uVar2 != 0) {
   puVar3 = &DAT_0000c79b + uVar7;
   iVar6 = uVar2 * 2;
   if (local_28 < puVar3) {
    puVar3 = puVar3 + uVar2;
    puVar4 = local_28 + uVar2;
    while( true ) {
     puVar4 = (undefined2 *)((int)puVar4 + -1);
     puVar3 = (undefined2 *)((int)puVar3 + -1);
     if (iVar6 == 0) break;
     *(undefined1 *)puVar3 = *(undefined1 *)puVar4;
     iVar6 = iVar6 + -1;
    }
   }
   else {
    puVar4 = local_28;
    for (; iVar6 != 0; iVar6 = iVar6 + -1) {
     *(undefined1 *)puVar3 = *(undefined1 *)puVar4;
     puVar3 = (undefined2 *)((int)puVar3 + 1);
     puVar4 = (undefined2 *)((int)puVar4 + 1);
    }
   }
   uVar5 = (uint)DAT_0000436c;
  }
  iVar6 = uVar2 + 1;
 }
 else {
  local_28 = (undefined2 *)(&DAT_0000c799 + uVar5 * 2);
  iVar6 = 1;
  uVar7 = uVar5;
 }
 *local_28 = param_2;
 for (; param_3 < 0x19; param_3 = param_3 + 1 & 0xff) {
  uVar1 = (&DAT_0000cea1)[param_3];
  if (uVar1 < uVar5) {
   (&DAT_0000cea1)[param_3] = uVar1 + 1;
  }
 }
 local_2c = (ushort)uVar7;
 if (uVar5 <= *puVar8) {
  *puVar8 = local_2c;
 }
 DAT_0000436c = (short)uVar5 + 1;
 local_34[1] = 0;
 local_34[2] = 1;
 local_30 = 4;
 local_24 = (undefined2)(iVar6 << 1);
 local_34[0] = param_4;
 sub_FFF50768(local_34);
 return uVar7;
}

/* @@ 0xFFF596B1 sub_FFF596B1 | 49B | ghidra | callers(1): sub_FFF599DD */
uint sub_FFF596B1(ushort param_1,undefined2 param_2,uint param_3,char param_4)
{
 uint uVar1;
 uint uVar2;
 uVar2 = (uint)param_1;
 uVar1 = sub_FFF58F53(param_1);
 if (uVar1 != (param_3 & 0xff)) {
  sub_FFF594E1(param_1,uVar1,param_4);
  uVar2 = sub_FFF595CA(0xffff,param_2,param_3 & 0xff,param_4);
 }
 return uVar2;
}

/* @@ 0xFFF596E2 sub_FFF596E2 | 81B | ghidra | callers(1): sub_FFF5872F */
undefined4 sub_FFF596E2(uint param_1,char *param_2)
{
 ushort uVar1;
 bool bVar2;
 int iVar3;
 undefined4 uVar4;
 uVar1 = *(ushort *)(&DAT_0000c799 + (param_1 & 0xffff) * 2);
 bVar2 = sub_FFF1AA89(0x6465,(uint)uVar1);
 uVar4 = 1;
 if (((bVar2) && (iVar3 = (uint)uVar1 * 7, ((param_2[6] ^ (&DAT_00004a7c)[iVar3]) & 0x80U) == 0))
  && (iVar3 = sub_FFF7B5FB(param_2,&DAT_00004a76 + iVar3,6), iVar3 == 0)) {
  uVar4 = 0;
 }
 return uVar4;
}

/* @@ 0xFFF59733 sub_FFF59733 | 15B | ghidra | callers(1): sub_FFF5872F */
bool sub_FFF59733(uint param_1)
{
 bool bVar1;
 bVar1 = sub_FFF1AA89(0x6465,param_1 & 0xffff);
 return bVar1;
}

/* @@ 0xFFF59742 sub_FFF59742 | 47B | ghidra | callers(3): sub_FFF4BE64, sub_FFF58EEF, sub_FFF58FDE | strings:          */
char * sub_FFF59742(char *param_1,ushort param_2)
{
 char cVar1;
 char *pcVar2;
 int iVar3;
 char local_14 [4];
 undefined1 local_10;
 ushort local_c;
 char *local_8;
 undefined2 local_4;
 if (param_2 < 900) {
  local_14[0] = '\0';
  local_14[1] = '\0';
  local_14[2] = 0;
  local_10 = 3;
  local_4 = 8;
  local_c = param_2;
  local_8 = param_1;
  cVar1 = sub_FFF50768(local_14);
  return (char *)(int)cVar1;
 }
 pcVar2 = "        ";
 for (iVar3 = 8; iVar3 != 0; iVar3 = iVar3 + -1) {
  *param_1 = *pcVar2;
  param_1 = param_1 + 1;
  pcVar2 = pcVar2 + 1;
 }
 return param_1;
}

/* @@ 0xFFF59771 sub_FFF59771 | 34B | ghidra | callers(1): sub_FFF5910A */
int sub_FFF59771(char param_1)
{
 char cVar1;
 char local_14 [4];
 undefined1 local_10;
 undefined1 *local_8;
 undefined2 local_4;
 local_14[1] = 0;
 local_14[2] = 1;
 local_8 = &DAT_0000c799;
 local_4 = 0x708;
 local_10 = 5;
 local_14[0] = param_1;
 cVar1 = sub_FFF50768(local_14);
 return (int)cVar1;
}

/* @@ 0xFFF59793 sub_FFF59793 | 45B | ghidra | callers(1): sub_FFF597C0 */
void sub_FFF59793(undefined4 param_1)
{
 ushort in_R2;
 char local_18 [4];
 undefined1 local_14;
 undefined4 local_c;
 local_18[1] = 0;
 local_18[2] = 1;
 local_14 = 3;
 local_c = param_1;
 sub_FFF50768(local_18);
 sub_FFF1AAA0(0x64d6,(uint)in_R2,0);
 return;
}

/* @@ 0xFFF597C0 sub_FFF597C0 | 33B | ghidra | callers(1): sub_FFF59803 */
uint sub_FFF597C0(undefined4 param_1,uint param_2,char param_3)
{
 uint uVar1;
 uVar1 = param_2 & 0xffff;
 if (899 < uVar1) {
  uVar1 = sub_FFF5926D();
  sub_FFF59793(param_1);
 }
 return uVar1;
}

/* @@ 0xFFF597E1 sub_FFF597E1 | 26B | ghidra | callers(1): sub_FFF59803 */
int sub_FFF597E1(undefined4 param_1,undefined2 param_2,char param_3)
{
 char cVar1;
 char local_14 [4];
 undefined1 local_10;
 undefined2 local_c;
 undefined4 local_8;
 local_14[1] = 0;
 local_14[2] = 1;
 local_10 = 0;
 local_14[0] = param_3;
 local_c = param_2;
 local_8 = param_1;
 cVar1 = sub_FFF50768(local_14);
 return (int)cVar1;
}

/* @@ 0xFFF597FB sub_FFF597FB | 8B | ghidra | callers(0):  */
void sub_FFF597FB(undefined1 *param_1,undefined2 param_2,undefined1 param_3)
{
 sub_FFF584BE(param_1,param_2,param_3);
 return;
}

/* @@ 0xFFF59803 sub_FFF59803 | 84B | ghidra | callers(1): sub_FFF599DD | strings:          */
void sub_FFF59803(undefined1 *param_1,ushort param_2,uint param_3)
{
 undefined4 *puVar1;
 uint uVar2;
 undefined1 *puVar3;
 int iVar4;
 char *pcVar5;
 undefined4 auStack_50 [15];
 undefined2 local_13;
 puVar1 = auStack_50;
 puVar3 = param_1;
 for (iVar4 = 0x3f; iVar4 != 0; iVar4 = iVar4 + -1) {
  *(undefined1 *)puVar1 = *puVar3;
  puVar1 = (undefined4 *)((int)puVar1 + 1);
  puVar3 = puVar3 + 1;
 }
 pcVar5 = param_1 + 0x2a;
 iVar4 = sub_FFF7B5FB(pcVar5,"        ",8);
 if (iVar4 == 0) {
  local_13 = 0xffff;
 }
 else {
  uVar2 = sub_FFF597C0(pcVar5,param_3 & 0xffff,'\b');
  local_13 = (undefined2)uVar2;
 }
 sub_FFF597E1(auStack_50,param_2,'\b');
 sub_FFF5934D(auStack_50,pcVar5,(uint)param_2);
 return;
}

/* @@ 0xFFF59857 sub_FFF59857 | 14B | ghidra | callers(0):  */
bool sub_FFF59857(void)
{
 return DAT_0000f72b != '\0';
}

/* @@ 0xFFF59865 sub_FFF59865 | 130B | ghidra | callers(0):  */
char sub_FFF59865(char param_1)
{
 uint uVar1;
 short sVar2;
 bool bVar3;
 uint uVar4;
 char cVar5;
 ushort *puVar6;
 uint uVar7;
 int iVar8;
 cVar5 = '\0';
 uVar7 = 0;
 iVar8 = 0x19;
 puVar6 = &DAT_0000cea1;
 do {
  uVar4 = (uint)*puVar6;
  if (uVar4 < DAT_0000436c) {
   if (param_1 == '\0') {
LAB_fff598d8:
    cVar5 = cVar5 + '\x01';
   }
   else {
    sVar2 = sub_FFF58F90(uVar7 & 0xff);
    uVar1 = (int)sVar2 + uVar4 & 0xffff;
    if (param_1 == '\x01') {
     for (; uVar4 = uVar4 & 0xffff, uVar4 < uVar1; uVar4 = uVar4 + 1) {
      bVar3 = sub_FFF58D4D(uVar4);
      if (bVar3) goto LAB_fff598d8;
     }
    }
    else if (param_1 == '\x02') {
     for (; uVar4 = uVar4 & 0xffff, uVar4 < uVar1; uVar4 = uVar4 + 1) {
      bVar3 = sub_FFF58C82(uVar4);
      if ((bVar3) && (bVar3 = sub_FFF58D4D(uVar4), bVar3)) goto LAB_fff598d8;
     }
    }
    else {
     for (; uVar4 = uVar4 & 0xffff, uVar4 < uVar1; uVar4 = uVar4 + 1) {
      bVar3 = sub_FFF58D65(uVar4);
      if (bVar3) goto LAB_fff598d8;
     }
    }
   }
  }
  uVar7 = uVar7 + 1;
  puVar6 = puVar6 + 1;
  iVar8 = iVar8 + -1;
  if (iVar8 == 0) {
   return cVar5;
  }
 } while( true );
}

/* @@ 0xFFF598E7 sub_FFF598E7 | 121B | ghidra | callers(0):  */
uint sub_FFF598E7(uint param_1,char param_2)
{
 uint uVar1;
 short sVar2;
 bool bVar3;
 uint uVar4;
 uint uVar5;
 uVar4 = (uint)(ushort)(&DAT_0000cea1)[param_1 & 0xff];
 uVar5 = 0xffff;
 if (uVar4 < DAT_0000436c) {
  if (param_2 == '\0') {
LAB_fff59959:
   uVar5 = uVar4;
  }
  else {
   sVar2 = sub_FFF58F90(param_1 & 0xff);
   uVar1 = (int)sVar2 + uVar4 & 0xffff;
   if (param_2 == '\x01') {
    for (; uVar4 = uVar4 & 0xffff, uVar4 < uVar1; uVar4 = uVar4 + 1) {
     bVar3 = sub_FFF58D4D(uVar4);
     if (bVar3) goto LAB_fff59959;
    }
   }
   else if (param_2 == '\x02') {
    for (; uVar4 = uVar4 & 0xffff, uVar4 < uVar1; uVar4 = uVar4 + 1) {
     bVar3 = sub_FFF58C82(uVar4);
     if ((bVar3) && (bVar3 = sub_FFF58D4D(uVar4), bVar3)) goto LAB_fff59959;
    }
   }
   else {
    for (; uVar4 = uVar4 & 0xffff, uVar4 < uVar1; uVar4 = uVar4 + 1) {
     bVar3 = sub_FFF58D65(uVar4);
     if (bVar3) goto LAB_fff59959;
    }
   }
  }
 }
 return uVar5;
}

/* @@ 0xFFF59960 sub_FFF59960 | 125B | ghidra | callers(2): sub_FFF4D105, sub_FFF4D234 */
uint sub_FFF59960(uint param_1,char param_2)
{
 uint uVar1;
 short sVar2;
 bool bVar3;
 uint uVar4;
 uVar1 = (uint)(ushort)(&DAT_0000cea1)[param_1 & 0xff];
 if (uVar1 < DAT_0000436c) {
  sVar2 = sub_FFF58F90(param_1 & 0xff);
  uVar4 = ((int)sVar2 + uVar1) - 1;
  if (param_2 != '\0') {
   if (param_2 == '\x01') {
    for (; uVar4 = uVar4 & 0xffff, uVar1 <= uVar4; uVar4 = uVar4 - 1) {
     bVar3 = sub_FFF58D4D(uVar4);
     if (bVar3) {
      return uVar4;
     }
    }
   }
   else if (param_2 == '\x02') {
    for (; uVar4 = uVar4 & 0xffff, uVar1 <= uVar4; uVar4 = uVar4 - 1) {
     bVar3 = sub_FFF58C82(uVar4);
     if ((bVar3) && (bVar3 = sub_FFF58D4D(uVar4), bVar3)) {
      return uVar4;
     }
    }
   }
   else {
    for (; uVar4 = uVar4 & 0xffff, uVar1 <= uVar4; uVar4 = uVar4 - 1) {
     bVar3 = sub_FFF58D65(uVar4);
     if (bVar3) {
      return uVar4;
     }
    }
   }
  }
 }
 return 0xffff;
}

/* @@ 0xFFF599DD sub_FFF599DD | 132B | ghidra | callers(1): sub_FFF57D52 */
void sub_FFF599DD(undefined1 *param_1,ushort param_2,char param_3)
{
 ushort uVar1;
 uint uVar2;
 uint uVar3;
 undefined2 uVar5;
 uint uVar4;
 uVar4 = (uint)param_2;
 if ((uVar4 < DAT_0000436c) && (param_3 == '\0')) {
  uVar1 = *(ushort *)(&DAT_0000c799 + uVar4 * 2);
  if (899 < uVar1) {
   return;
  }
  sub_FFF5945E((uint)uVar1);
  uVar4 = sub_FFF592AE(param_1 + 0x2a,'\b');
  sub_FFF59803(param_1,uVar1,uVar4);
  uVar4 = sub_FFF596B1(param_2,uVar1,(uint)(byte)param_1[0x3c],'\b');
  uVar5 = (undefined2)uVar4;
 }
 else {
  uVar2 = sub_FFF59251();
  if (899 < uVar2) {
   return;
  }
  uVar3 = sub_FFF592AE(param_1 + 0x2a,'\b');
  sub_FFF59803(param_1,(ushort)uVar2,uVar3);
  uVar4 = sub_FFF595CA(uVar4,(ushort)uVar2,(uint)(byte)param_1[0x3c],'\b');
  uVar5 = (undefined2)uVar4;
  param_2 = 0xffff;
 }
 sub_FFF57A26(param_2,uVar5);
 return;
}

/* @@ 0xFFF59A61 sub_FFF59A61 | 7B | ghidra | callers(2): sub_FFF52343, sub_FFF523B2 */
undefined * sub_FFF59A61(void)
{
 return &DAT_00004a76;
}

/* @@ 0xFFF59A68 sub_FFF59A68 | 7B | ghidra | callers(1): sub_FFF52319 */
undefined2 * sub_FFF59A68(void)
{
 return &DAT_0000436e;
}

/* @@ 0xFFF59A6F sub_FFF59A6F | 7B | ghidra | callers(2): sub_FFF52343, sub_FFF523B2 */
undefined1 * sub_FFF59A6F(void)
{
 return &DAT_00006312;
}

/* @@ 0xFFF59A76 sub_FFF59A76 | 40B | ghidra | callers(1): sub_FFF4B6D7 */
void sub_FFF59A76(byte param_1)
{
 byte bVar1;
 bVar1 = sub_FFF59D8B(param_1);
 if (bVar1 < 0x32) {
  sub_FFF59DEB(bVar1);
  if (param_1 < 2) {
   sub_FFF59C15('\0');
  }
  sub_FFF5A09C(&DAT_0000d00c,'\0');
 }
 return;
}

/* @@ 0xFFF59A9E sub_FFF59A9E | 26B | ghidra | callers(2): sub_FFF4B6F6, sub_FFF4DBF6 */
void sub_FFF59A9E(void)
{
 int iVar1;
 undefined1 *puVar2;
 iVar1 = 0x32;
 puVar2 = &DAT_0000d00c;
 do {
  *puVar2 = 0xff;
  iVar1 = iVar1 + -1;
  puVar2 = puVar2 + 1;
 } while (iVar1 != 0);
 sub_FFF5A09C(&DAT_0000d00c,'\0');
 return;
}

/* @@ 0xFFF59AB8 sub_FFF59AB8 | 231B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF59AB8(void)
{
 undefined1 *puVar1;
 char *pcVar2;
 byte bVar3;
 undefined1 *puVar4;
 int iVar5;
 byte *pbVar6;
 char *pcVar7;
 char *pcVar8;
 byte bVar9;
 char acStack_24 [8];
 pbVar6 = &DAT_0000d00c;
 sub_FFF5A085(&DAT_0000d00c,'\0');
 pcVar2 = acStack_24;
 puVar1 = &DAT_0000f72d;
 for (iVar5 = 7; iVar5 != 0; iVar5 = iVar5 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_0000f734;
 for (iVar5 = 7; iVar5 != 0; iVar5 = iVar5 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 for (iVar5 = 8; iVar5 != 0; iVar5 = iVar5 + -1) {
  *pcVar2 = 0x20;
  pcVar2 = pcVar2 + 1;
 }
 sub_FFF57B0A(&DAT_0000f899,acStack_24);
 puVar4 = &DAT_0000f899;
 puVar1 = &DAT_0000f8a0;
 for (iVar5 = 7; iVar5 != 0; iVar5 = iVar5 + -1) {
  *puVar1 = *puVar4;
  puVar1 = puVar1 + 1;
  puVar4 = puVar4 + 1;
 }
 iVar5 = 0x32;
 bVar9 = 1;
 pcVar2 = &DAT_0000fa05;
 pcVar8 = &DAT_0000f73b;
 pcVar7 = &DAT_0000f8a7;
 do {
  if (*pbVar6 != 0xff) {
   bVar3 = sub_FFF5A0B5(bVar9,'\0');
   sub_FFF59D52(bVar3,(uint)bVar9);
   sub_FFF5A149(acStack_24,bVar9,1,'\0');
   sub_FFF57B0A(pcVar8,acStack_24);
   if (*pbVar6 < 2) {
    sub_FFF5A149(acStack_24,bVar9,4,'\0');
    sub_FFF57B0A(&DAT_0000f899 + (uint)*pbVar6 * 7,acStack_24);
   }
   sub_FFF5A149(acStack_24,bVar9,2,'\0');
   sub_FFF57B0A(pcVar7,acStack_24);
   sub_FFF5A149(acStack_24,bVar9,3,'\0');
   sub_FFF57B0A(pcVar2,acStack_24);
  }
  bVar9 = bVar9 + 1;
  pcVar7 = pcVar7 + 7;
  pcVar8 = pcVar8 + 7;
  pcVar2 = pcVar2 + 7;
  pbVar6 = pbVar6 + 1;
  iVar5 = iVar5 + -1;
 } while (iVar5 != 0);
 sub_FFF5A058();
 return;
}

/* @@ 0xFFF59B9F sub_FFF59B9F | 118B | ghidra | callers(2): sub_FFF59EF6, sub_FFF5A21E */
void sub_FFF59B9F(uint param_1,char *param_2)
{
 char cVar2;
 char *pcVar1;
 int iVar3;
 int iVar4;
 char acStack_10 [8];
 iVar4 = (param_1 & 0xff) * 7;
 sub_FFF57B0A(&DAT_0000f73b + iVar4,param_2);
 sub_FFF57B0A(&DAT_0000f899,param_2 + 0x1c);
 cVar2 = sub_FFF59D35(&DAT_0000d00c,'2','\x01');
 pcVar1 = acStack_10;
 if (cVar2 == '\0') {
  for (iVar3 = 8; iVar3 != 0; iVar3 = iVar3 + -1) {
   *pcVar1 = 0x20;
   pcVar1 = pcVar1 + 1;
  }
 }
 else {
  sub_FFF5A149(acStack_10,cVar2,4,'\a');
 }
 sub_FFF57B0A(&DAT_0000f8a0,acStack_10);
 sub_FFF57B0A(&DAT_0000f8a7 + iVar4,param_2 + 0xc);
 sub_FFF57B0A(&DAT_0000fa05 + iVar4,param_2 + 0x14);
 return;
}

/* @@ 0xFFF59C15 sub_FFF59C15 | 73B | ghidra | callers(1): sub_FFF59A76 */
void sub_FFF59C15(char param_1)
{
 char cVar2;
 char *pcVar1;
 int iVar3;
 char *pcVar4;
 int iVar5;
 char acStack_18 [8];
 iVar5 = 0;
 pcVar4 = &DAT_0000f899;
 do {
  cVar2 = sub_FFF59D35(&DAT_0000d00c,'2',(char)iVar5);
  if (cVar2 == '\0') {
   pcVar1 = acStack_18;
   for (iVar3 = 8; iVar3 != 0; iVar3 = iVar3 + -1) {
    *pcVar1 = 0x20;
    pcVar1 = pcVar1 + 1;
   }
  }
  else {
   sub_FFF5A149(acStack_18,cVar2,4,param_1);
  }
  iVar5 = iVar5 + 1;
  sub_FFF57B0A(pcVar4,acStack_18);
  pcVar4 = pcVar4 + 7;
 } while (iVar5 < 2);
 return;
}

/* @@ 0xFFF59C5E sub_FFF59C5E | 100B | ghidra | callers(1): sub_FFF56E9A */
void sub_FFF59C5E(undefined1 *param_1,undefined1 *param_2,undefined1 *param_3,undefined1 *param_4,
        undefined1 *param_5,undefined1 *param_6,undefined1 *param_7)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = &DAT_0000f73b;
 for (iVar2 = 0x15e; iVar2 != 0; iVar2 = iVar2 + -1) {
  *param_1 = *puVar1;
  param_1 = param_1 + 1;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_0000f899;
 for (iVar2 = 0xe; iVar2 != 0; iVar2 = iVar2 + -1) {
  *param_2 = *puVar1;
  param_2 = param_2 + 1;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_0000f8a7;
 for (iVar2 = 0x15e; iVar2 != 0; iVar2 = iVar2 + -1) {
  *param_3 = *puVar1;
  param_3 = param_3 + 1;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_0000fa05;
 for (iVar2 = 0x15e; iVar2 != 0; iVar2 = iVar2 + -1) {
  *param_4 = *puVar1;
  param_4 = param_4 + 1;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_0000d00c;
 for (iVar2 = 0x32; iVar2 != 0; iVar2 = iVar2 + -1) {
  *param_5 = *puVar1;
  param_5 = param_5 + 1;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_0000f72d;
 for (iVar2 = 7; iVar2 != 0; iVar2 = iVar2 + -1) {
  *param_6 = *puVar1;
  param_6 = param_6 + 1;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_0000f734;
 for (iVar2 = 7; iVar2 != 0; iVar2 = iVar2 + -1) {
  *param_7 = *puVar1;
  param_7 = param_7 + 1;
  puVar1 = puVar1 + 1;
 }
 return;
}

/* @@ 0xFFF59CC2 sub_FFF59CC2 | 9B | ghidra | callers(2): sub_FFF1B9B1, sub_FFF3CD15 */
void sub_FFF59CC2(undefined1 param_1)
{
 DAT_0000fb63 = param_1;
 return;
}

/* @@ 0xFFF59CCB sub_FFF59CCB | 106B | ghidra | callers(0):  */
void sub_FFF59CCB(void)
{
 byte bVar1;
 DAT_0000fb97 = DAT_0000fb97 + 1;
 if (0x1d < DAT_0000fb97) {
  DAT_0000fb97 = 0;
  DAT_00006930 = DAT_00006930 + 1;
  for (bVar1 = 0; bVar1 < 0x32; bVar1 = bVar1 + 1) {
   if (((&DAT_0000fb64)[bVar1] == '\x01') &&
    (0xe0ff < (uint)DAT_00006930 - (uint)*(ushort *)(&DAT_000068cc + (uint)bVar1 * 2))) {
    (&DAT_0000fb64)[bVar1] = '\x02';
   }
  }
 }
 return;
}

/* @@ 0xFFF59D35 sub_FFF59D35 | 29B | ghidra | callers(5): sub_FFF59B9F, sub_FFF59C15, sub_FFF59D8B, sub_FFF59DA0, sub_FFF59DB4 */
char sub_FFF59D35(char *param_1,char param_2,char param_3)
{
 char cVar1;
 char cVar2;
 cVar2 = '\x01';
 do {
  cVar1 = *param_1;
  param_1 = param_1 + 1;
  if (cVar1 == param_3) {
   return cVar2;
  }
  param_2 = param_2 + -1;
  cVar2 = cVar2 + '\x01';
 } while (param_2 != '\0');
 return '\0';
}

/* @@ 0xFFF59D52 sub_FFF59D52 | 57B | ghidra | callers(2): sub_FFF4EEE5, sub_FFF59AB8 */
void sub_FFF59D52(byte param_1,uint param_2)
{
 int iVar1;
 uint uVar2;
 iVar1 = 0;
 if (((param_1 & 7) == 1) || ((param_1 & 7) == 2)) {
  iVar1 = 1;
 }
 uVar2 = (param_2 & 0xff) - 1;
 sub_FFF1AAA0(0xf72d,uVar2,iVar1);
 sub_FFF1AAA0(0xf734,uVar2,(uint)((param_1 & 0x40) != 0));
 return;
}

/* @@ 0xFFF59D8B sub_FFF59D8B | 21B | ghidra | callers(8): sub_FFF59A76, sub_FFF59E12, sub_FFF59E33, sub_FFF59FCD, sub_FFF5A1D4 */
char sub_FFF59D8B(char param_1)
{
 char cVar1;
 cVar1 = sub_FFF59D35(&DAT_0000d00c,'2',param_1);
 return cVar1 + -1;
}

/* @@ 0xFFF59DA0 sub_FFF59DA0 | 20B | ghidra | callers(1): sub_FFF59EF6 */
char sub_FFF59DA0(void)
{
 char cVar1;
 cVar1 = sub_FFF59D35(&DAT_0000d00c,'2','1');
 return cVar1 + -1;
}

/* @@ 0xFFF59DB4 sub_FFF59DB4 | 20B | ghidra | callers(1): sub_FFF59EF6 */
char sub_FFF59DB4(void)
{
 char cVar1;
 cVar1 = sub_FFF59D35(&DAT_0000d00c,'2',-1);
 return cVar1 + -1;
}

/* @@ 0xFFF59DC8 sub_FFF59DC8 | 35B | ghidra | callers(2): sub_FFF59EF6, sub_FFF5A21E */
void sub_FFF59DC8(uint param_1)
{
 int iVar1;
 char *pcVar2;
 pcVar2 = &DAT_0000d00c;
 iVar1 = 0x32;
 do {
  if (*pcVar2 != -1) {
   *pcVar2 = *pcVar2 + '\x01';
  }
  pcVar2 = pcVar2 + 1;
  iVar1 = iVar1 + -1;
 } while (iVar1 != 0);
 (&DAT_0000d00c)[param_1 & 0xff] = 0;
 return;
}

/* @@ 0xFFF59DEB sub_FFF59DEB | 39B | ghidra | callers(2): sub_FFF59A76, sub_FFF5A21E */
void sub_FFF59DEB(byte param_1)
{
 byte bVar1;
 byte bVar2;
 int iVar3;
 byte *pbVar4;
 pbVar4 = &DAT_0000d00c;
 bVar1 = (&DAT_0000d00c)[param_1];
 iVar3 = 0x32;
 do {
  bVar2 = *pbVar4;
  if ((bVar2 != 0xff) && (bVar1 < bVar2)) {
   *pbVar4 = bVar2 - 1;
  }
  pbVar4 = pbVar4 + 1;
  iVar3 = iVar3 + -1;
 } while (iVar3 != 0);
 (&DAT_0000d00c)[param_1] = 0xff;
 return;
}

/* @@ 0xFFF59E12 sub_FFF59E12 | 33B | ghidra | callers(2): sub_FFF4D37B, sub_FFF5A21E */
bool sub_FFF59E12(char param_1)
{
 char cVar1;
 bool bVar2;
 cVar1 = sub_FFF59D8B(param_1);
 bVar2 = false;
 if ((int)cVar1 != 0xff) {
  bVar2 = sub_FFF1AA89(0xf72d,(int)cVar1);
 }
 return bVar2;
}

/* @@ 0xFFF59E33 sub_FFF59E33 | 33B | ghidra | callers(0):  */
bool sub_FFF59E33(char param_1)
{
 char cVar1;
 bool bVar2;
 cVar1 = sub_FFF59D8B(param_1);
 bVar2 = false;
 if ((int)cVar1 != 0xff) {
  bVar2 = sub_FFF1AA89(0xf734,(int)cVar1);
 }
 return bVar2;
}

/* @@ 0xFFF59E54 sub_FFF59E54 | 75B | ghidra | callers(3): sub_FFF3006C, sub_FFF30325, sub_FFF65B7E | strings:              */
undefined4 sub_FFF59E54(char *param_1)
{
 int iVar1;
 undefined4 uVar2;
 iVar1 = sub_FFF7B5FB(param_1,"            ",0xc);
 uVar2 = 0;
 if ((((iVar1 == 0) && (iVar1 = sub_FFF7B5FB(param_1 + 0xc,"            ",8), iVar1 == 0)) &&
   (iVar1 = sub_FFF7B5FB(param_1 + 0x14,"            ",8), iVar1 == 0)) &&
  (iVar1 = sub_FFF7B5FB(param_1 + 0x1c,"            ",8), iVar1 == 0)) {
  uVar2 = 1;
 }
 return uVar2;
}

/* @@ 0xFFF59E9F sub_FFF59E9F | 71B | ghidra | callers(4): sub_FFF59EE6, sub_FFF5A21E, sub_FFF5A396, sub_FFF5A4AD */
undefined4 sub_FFF59E9F(char *param_1,char *param_2,char *param_3,char *param_4,char *param_5)
{
 int iVar1;
 undefined4 uVar2;
 iVar1 = sub_FFF7B5FB(param_1,param_2,0xc);
 uVar2 = 0;
 if ((((iVar1 == 0) && (iVar1 = sub_FFF7B5FB(param_1 + 0xc,param_3,8), iVar1 == 0)) &&
   (iVar1 = sub_FFF7B5FB(param_1 + 0x14,param_4,8), iVar1 == 0)) &&
  (iVar1 = sub_FFF7B5FB(param_1 + 0x1c,param_5,8), iVar1 == 0)) {
  uVar2 = 1;
 }
 return uVar2;
}

/* @@ 0xFFF59EE6 sub_FFF59EE6 | 16B | ghidra | callers(3): sub_FFF5A21E, sub_FFF5A396, sub_FFF5A4AD */
undefined4 sub_FFF59EE6(char *param_1,char *param_2)
{
 undefined4 uVar1;
 uVar1 = sub_FFF59E9F(param_1,param_2,param_2 + 0xc,param_2 + 0x14,param_2 + 0x1c);
 return uVar1;
}

/* @@ 0xFFF59EF6 sub_FFF59EF6 | 73B | ghidra | callers(3): sub_FFF5A21E, sub_FFF5A396, sub_FFF5A4AD */
uint sub_FFF59EF6(char *param_1,uint3 param_2)
{
 char cVar2;
 uint uVar1;
 undefined1 uVar3;
 cVar2 = sub_FFF59DB4();
 uVar1 = (uint)cVar2;
 if (uVar1 == 0xff) {
  cVar2 = sub_FFF59DA0();
  uVar1 = (uint)cVar2;
 }
 sub_FFF59DC8(uVar1);
 sub_FFF5A09C(&DAT_0000d00c,'\a');
 sub_FFF59B9F(uVar1,param_1);
 uVar3 = (undefined1)(uVar1 + 1);
 sub_FFF5A161(param_1,uVar3,0xff,'\a');
 sub_FFF5A0CF(param_2 & 0xff,uVar3,'\a');
 return uVar1 + 1 & 0xff;
}

/* @@ 0xFFF59F3F sub_FFF59F3F | 114B | ghidra | callers(1): sub_FFF59FCD */
void sub_FFF59F3F(undefined1 *param_1,undefined1 *param_2,undefined1 *param_3,undefined1 *param_4)
{
 undefined1 *puVar1;
 int iVar2;
 if (param_2 != (undefined1 *)0x0) {
  *param_2 = 0;
 }
 if (param_1 != (undefined1 *)0x0) {
  puVar1 = param_1;
  for (iVar2 = 0xc; iVar2 != 0; iVar2 = iVar2 + -1) {
   *puVar1 = 0x20;
   puVar1 = puVar1 + 1;
  }
  puVar1 = param_1 + 0x1c;
  for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
   *puVar1 = 0x20;
   puVar1 = puVar1 + 1;
  }
  puVar1 = param_1 + 0xc;
  for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
   *puVar1 = 0x20;
   puVar1 = puVar1 + 1;
  }
  puVar1 = param_1 + 0x14;
  for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
   *puVar1 = 0x20;
   puVar1 = puVar1 + 1;
  }
  puVar1 = param_1 + 0x28;
  for (iVar2 = 3; iVar2 != 0; iVar2 = iVar2 + -1) {
   *puVar1 = 0x99;
   puVar1 = puVar1 + 1;
  }
  puVar1 = param_1 + 0x2b;
  for (iVar2 = 3; iVar2 != 0; iVar2 = iVar2 + -1) {
   *puVar1 = 0x99;
   puVar1 = puVar1 + 1;
  }
  *(undefined4 *)(param_1 + 0x24) = 0;
 }
 if (param_3 != (undefined1 *)0x0) {
  for (iVar2 = 0x14; iVar2 != 0; iVar2 = iVar2 + -1) {
   *param_3 = 0x20;
   param_3 = param_3 + 1;
  }
 }
 if (param_4 != (undefined1 *)0x0) {
  puVar1 = &DAT_fff9cd92;
  for (iVar2 = 0x42; iVar2 != 0; iVar2 = iVar2 + -1) {
   *param_4 = *puVar1;
   param_4 = param_4 + 1;
   puVar1 = puVar1 + 1;
  }
 }
 return;
}

