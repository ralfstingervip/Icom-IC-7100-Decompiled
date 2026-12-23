/* @@ 0xFFF64495 sub_FFF64495 | 173B | ghidra | callers(1): sub_FFF67B96 */
void sub_FFF64495(char *param_1,uint param_2,undefined1 *param_3,undefined4 param_4,
        undefined4 param_5)
{
 char cVar1;
 char *pcVar2;
 undefined1 *puVar3;
 char *pcVar4;
 undefined1 *puVar5;
 int iVar6;
 DAT_00001920 = param_2 & 0xffff;
 DAT_000116aa = 1;
 DAT_000118be = 1;
 DAT_00001940 = param_5;
 DAT_000018dc = param_3;
 DAT_00001938 = param_4;
 if (DAT_00001920 == 0xffff) {
  puVar3 = &DAT_0000181c;
  for (iVar6 = 0xbc; iVar6 != 0; iVar6 = iVar6 + -1) {
   *puVar3 = 0;
   puVar3 = puVar3 + 1;
  }
  pcVar2 = &DAT_00011822;
  iVar6 = -1;
  do {
   if (iVar6 == 0) break;
   cVar1 = *param_1;
   param_1 = param_1 + 1;
   *pcVar2 = cVar1;
   pcVar2 = pcVar2 + 1;
   iVar6 = iVar6 + -1;
  } while (cVar1 != '\0');
  DAT_00001920 = 0xffffffff;
 }
 else {
  pcVar2 = &DAT_00011854;
  iVar6 = -1;
  do {
   if (iVar6 == 0) break;
   cVar1 = *param_1;
   param_1 = param_1 + 1;
   *pcVar2 = cVar1;
   pcVar2 = pcVar2 + 1;
   iVar6 = iVar6 + -1;
  } while (cVar1 != '\0');
  pcVar2 = &DAT_0000181c;
  pcVar4 = &DAT_000118a9;
  iVar6 = -1;
  do {
   if (iVar6 == 0) break;
   cVar1 = *pcVar4;
   pcVar4 = pcVar4 + 1;
   *pcVar2 = cVar1;
   pcVar2 = pcVar2 + 1;
   iVar6 = iVar6 + -1;
  } while (cVar1 != '\0');
 }
 DAT_00001832 = (undefined2)DAT_00001920;
 puVar5 = &DAT_0000181c;
 puVar3 = DAT_000018dc;
 for (iVar6 = 0xbc; iVar6 != 0; iVar6 = iVar6 + -1) {
  *puVar3 = *puVar5;
  puVar3 = puVar3 + 1;
  puVar5 = puVar5 + 1;
 }
 sub_FFF00650(0xc);
 return;
}

/* @@ 0xFFF64542 sub_FFF64542 | 15B | ghidra | callers(2): sub_FFF67B96, sub_FFF680B6 */
void sub_FFF64542(undefined4 param_1)
{
 DAT_000116aa = 4;
 sub_FFF00650(0xc);
 return;
}

/* @@ 0xFFF64551 sub_FFF64551 | 44B | ghidra | callers(1): sub_FFF67B96 */
void sub_FFF64551(undefined4 param_1,undefined4 param_2,undefined4 param_3)
{
 if (DAT_000118be == '\0') {
  DAT_000116aa = 6;
  DAT_000018e0 = param_1;
  DAT_000018e4 = param_2;
  sub_FFF00650(0xc);
  return;
 }
 return;
}

/* @@ 0xFFF6457D sub_FFF6457D | 57B | ghidra | callers(2): sub_FFF645B6, sub_FFF647EA */
int sub_FFF6457D(int param_1)
{
 uint uVar1;
 int iVar2;
 uVar1 = DAT_0000193c + param_1;
 if ((DAT_0000184c == 0) || ((int)uVar1 < 0)) {
  iVar2 = DAT_00001934;
 }
 else if (uVar1 < DAT_0000184c) {
  iVar2 = uVar1 + DAT_00001934;
 }
 else {
  iVar2 = DAT_00001934 + DAT_0000184c;
 }
 return iVar2;
}

/* @@ 0xFFF645B6 sub_FFF645B6 | 26B | ghidra | callers(0):  */
void sub_FFF645B6(int param_1)
{
 DAT_00001938 = sub_FFF6457D(param_1);
 DAT_000116aa = 5;
 sub_FFF00650(0xc);
 return;
}

/* @@ 0xFFF645D0 sub_FFF645D0 | 31B | ghidra | callers(0):  */
void sub_FFF645D0(undefined4 param_1,undefined4 param_2,undefined4 param_3)
{
 DAT_00001938 = DAT_00001934;
 DAT_000116aa = 5;
 sub_FFF00650(0xc);
 return;
}

/* @@ 0xFFF645EF sub_FFF645EF | 9B | ghidra | callers(9): sub_FFF29139, sub_FFF661CF, sub_FFF6621A, sub_FFF6782F, sub_FFF67918 */
int sub_FFF645EF(void)
{
 return (int)DAT_000116aa;
}

/* @@ 0xFFF645F8 sub_FFF645F8 | 9B | ghidra | callers(1): sub_FFF67B96 */
int sub_FFF645F8(void)
{
 return (int)DAT_000118be;
}

/* @@ 0xFFF64601 sub_FFF64601 | 42B | ghidra | callers(1): sub_FFF68448 */
void sub_FFF64601(char *param_1,undefined4 param_2)
{
 char cVar1;
 char *pcVar2;
 int iVar3;
 pcVar2 = &DAT_00011854;
 iVar3 = -1;
 do {
  if (iVar3 == 0) break;
  cVar1 = *param_1;
  param_1 = param_1 + 1;
  *pcVar2 = cVar1;
  pcVar2 = pcVar2 + 1;
  iVar3 = iVar3 + -1;
 } while (cVar1 != '\0');
 DAT_000116aa = 7;
 DAT_000018d8 = param_2;
 sub_FFF00650(0xc);
 return;
}

/* @@ 0xFFF6462B sub_FFF6462B | 89B | ghidra | callers(5): sub_FFF61CBE, sub_FFF628F9, sub_FFF62B00, sub_FFF636E1, sub_FFF63BCD */
uint sub_FFF6462B(undefined4 param_1,undefined1 *param_2,uint param_3)
{
 bool bVar1;
 uint uVar2;
 int local_14;
 int local_10;
 uVar2 = 0;
 bVar1 = sub_FFF6276A(&local_14,'\0',param_1,param_3);
 if (bVar1) {
  if (0xee < local_10 + 4U) {
   local_10 = 0xea;
  }
  sub_FFF0068C(10);
  uVar2 = sub_FFF643E3(param_1,&DAT_0001191d,local_14,local_10 + 4);
  if (uVar2 == 0) {
   bVar1 = sub_FFF62688(param_2,&DAT_0001191d);
   uVar2 = (uint)bVar1;
  }
  sub_FFF00650(10);
 }
 return uVar2 & 0xff;
}

/* @@ 0xFFF64684 sub_FFF64684 | 19B | ghidra | callers(3): sub_FFF61CBE, sub_FFF636E1, sub_FFF63BCD */
bool sub_FFF64684(undefined4 param_1,int *param_2,uint param_3)
{
 bool bVar1;
 bVar1 = sub_FFF6276A(param_2,'\x01',param_1,param_3);
 return bVar1;
}

/* @@ 0xFFF64697 sub_FFF64697 | 17B | ghidra | callers(1): sub_FFF67B96 */
undefined4 sub_FFF64697(undefined4 *param_1)
{
 *param_1 = DAT_00001934;
 return DAT_0000193c;
}

/* @@ 0xFFF646A8 sub_FFF646A8 | 171B | ghidra | callers(1): sub_FFF43096 */
undefined4 sub_FFF646A8(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)
{
 int local_1c;
 char acStack_18 [4];
 char local_14 [4];
 undefined1 local_10 [4];
 uint auStack_c [3];
 auStack_c[1] = 0;
 auStack_c[2] = 0;
 local_1c = -1;
 do {
  sub_FFF0068C(0xc);
  local_14[0] = '\0';
  local_10[0] = 0;
  if (DAT_000116aa == '\t') {
   sub_FFF64753(auStack_c + 2);
  }
  else if (DAT_000116aa == '\b') {
   sub_FFF64771(auStack_c + 2,local_14);
  }
  else if (DAT_000116aa == '\x01') {
   sub_FFF647EA(&local_1c,acStack_18,local_14,local_10);
  }
  else if (DAT_000116aa == '\x04') {
   sub_FFF64871(&local_1c,local_14,local_10);
  }
  else if (DAT_000116aa == '\x05') {
   sub_FFF648A2(local_1c,local_14,local_10);
  }
  else if (DAT_000116aa == '\x06') {
   sub_FFF648E4(&local_1c,auStack_c,local_14,local_10,(int *)(auStack_c + 1));
  }
  else if (DAT_000116aa == '\a') {
   sub_FFF64968(&local_1c,local_14);
  }
  sub_FFF649B2(&local_1c,auStack_c[2],local_14,(int)local_10);
 } while( true );
}

/* @@ 0xFFF64753 sub_FFF64753 | 30B | ghidra | callers(1): sub_FFF646A8 */
void sub_FFF64753(undefined4 *param_1)
{
 if (DAT_00011886 != '\0') {
  DAT_00011886 = '\0';
  sub_FFF628A3(*param_1);
  *param_1 = 0;
 }
 return;
}

/* @@ 0xFFF64771 sub_FFF64771 | 121B | ghidra | callers(1): sub_FFF646A8 */
void sub_FFF64771(undefined4 *param_1,undefined1 *param_2)
{
 int iVar1;
 undefined2 local_c [2];
 local_c[0] = 0xffff;
 if (DAT_00011886 == '\0') {
  iVar1 = sub_FFF62879(&DAT_00011854,param_1,*(undefined4 *)((uint)DAT_0000887e * 8 + 0x7000000));
  *param_2 = (char)iVar1;
  if (iVar1 != 0) {
   return;
  }
  DAT_00011886 = '\x01';
 }
 if (DAT_00011887 == '\x01') {
  sub_FFF62B00(*param_1,local_c,(char *)0x0);
 }
 else {
  sub_FFF628F9(*param_1,local_c);
 }
 *DAT_000018e8 = local_c[0];
 DAT_000118be = 0;
 *param_2 = 0;
 return;
}

/* @@ 0xFFF647EA sub_FFF647EA | 135B | ghidra | callers(1): sub_FFF646A8 */
void sub_FFF647EA(undefined4 *param_1,char *param_2,undefined1 *param_3,undefined1 *param_4)
{
 int iVar1;
 bool bVar2;
 bVar2 = DAT_00001920 == -1;
 *param_2 = '\x01';
 iVar1 = sub_FFF63BCD(param_1,DAT_00001940,bVar2,param_2);
 *param_3 = (char)iVar1;
 if (iVar1 == 0) {
  DAT_0000193c = 0;
  if (DAT_00001938 < 0) {
   DAT_00001938 = DAT_00001938 + DAT_0000184c;
  }
  DAT_00001938 = sub_FFF6457D(DAT_00001938);
  iVar1 = sub_FFF643D1(*param_1,DAT_00001938);
  *param_3 = (char)iVar1;
  if (iVar1 != 0) {
   *param_4 = 1;
   return;
  }
  DAT_0000193c = DAT_00001938 - DAT_00001934;
  DAT_000118be = 0;
 }
 return;
}

/* @@ 0xFFF64871 sub_FFF64871 | 49B | ghidra | callers(1): sub_FFF646A8 */
void sub_FFF64871(int *param_1,char *param_2,undefined1 *param_3)
{
 undefined4 uVar1;
 if (*param_1 != -1) {
  uVar1 = sub_FFF62870(*param_1,0);
  *param_2 = (char)uVar1;
  *param_1 = -1;
  if (*param_2 != '\0') {
   *param_3 = 1;
   return;
  }
 }
 DAT_000118be = 2;
 return;
}

/* @@ 0xFFF648A2 sub_FFF648A2 | 66B | ghidra | callers(1): sub_FFF646A8 */
void sub_FFF648A2(undefined4 param_1,undefined1 *param_2,undefined1 *param_3)
{
 int iVar1;
 iVar1 = sub_FFF643D1(param_1,DAT_00001938);
 *param_2 = (char)iVar1;
 if (iVar1 == 0) {
  DAT_0000193c = DAT_00001938 - DAT_00001934;
  DAT_000118be = 0;
  return;
 }
 *param_3 = 1;
 return;
}

/* @@ 0xFFF648E4 sub_FFF648E4 | 132B | ghidra | callers(1): sub_FFF646A8 */
void sub_FFF648E4(undefined4 *param_1,uint *param_2,undefined1 *param_3,undefined1 *param_4,
        int *param_5)
{
 uint uVar1;
 int iVar2;
 uint uVar3;
 uint uVar4;
 uVar1 = *DAT_000018e4;
 uVar3 = 0;
 if (DAT_000118be == '\0') {
  *param_2 = uVar1;
  iVar2 = sub_FFF643B8(*param_1,DAT_000018e0,param_2);
  *param_3 = (char)iVar2;
  if (iVar2 != 0) {
   *param_4 = 1;
   *DAT_000018e4 = 0;
   return;
  }
  uVar3 = *param_2;
  uVar4 = DAT_0000193c + uVar3;
  if (DAT_0000184c < uVar4) {
   uVar3 = DAT_0000184c - DAT_0000193c;
   *param_2 = uVar3;
   uVar4 = DAT_0000193c + uVar3;
  }
  if ((*param_2 < uVar1 - *param_5) || (DAT_0000184c <= uVar4)) {
   DAT_000118be = '\x02';
  }
  DAT_0000193c = uVar4;
  *param_5 = 0;
 }
 *DAT_000018e4 = uVar3;
 return;
}

/* @@ 0xFFF64968 sub_FFF64968 | 74B | ghidra | callers(1): sub_FFF646A8 */
void sub_FFF64968(undefined4 *param_1,undefined1 *param_2)
{
 int iVar1;
 undefined4 uVar2;
 iVar1 = sub_FFF6438C(&DAT_00011854,param_1,0);
 *param_2 = (char)iVar1;
 if (iVar1 == 0) {
  sub_FFF61CBE(*param_1,DAT_000018d8,0);
  uVar2 = sub_FFF62870(*param_1,0);
  *param_2 = (char)uVar2;
  *param_1 = 0xffffffff;
  return;
 }
 *DAT_000018d8 = 1;
 DAT_000018d8[1] = 0;
 return;
}

/* @@ 0xFFF649B2 sub_FFF649B2 | 83B | ghidra | callers(1): sub_FFF646A8 */
void sub_FFF649B2(int *param_1,undefined4 param_2,char *param_3,int param_4)
{
 if (*param_3 == '\0') {
  DAT_000116aa = 0;
  return;
 }
 if (param_4 != 0) {
  if (*param_1 != -1) {
   sub_FFF62870(*param_1,0);
   *param_1 = -1;
  }
  if (DAT_00011886 != '\0') {
   DAT_00011886 = '\0';
   sub_FFF628A3(param_2);
  }
 }
 DAT_000118be = 2;
 DAT_000116aa = *param_3;
 return;
}

/* @@ 0xFFF64A05 sub_FFF64A05 | 168B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF64A05(void)
{
 int iVar1;
 undefined1 *puVar2;
 DAT_000116a9 = 0;
 DAT_000116aa = 0;
 DAT_00011a0b = 0;
 DAT_00011a0c = 0;
 _DAT_0701cbb6 = 0;
 _DAT_0703ee26 = 0;
 DAT_0703ee2a = 0;
 DAT_00001808 = 0xffffffff;
 DAT_0000180c = 0xffffffff;
 DAT_00001930 = 0;
 sub_FFF64ADB('\0');
 sub_FFF64AAD('\0');
 sub_FFF64ADB('\x03');
 sub_FFF64AAD('\x03');
 DAT_00001810 = 0;
 DAT_0000192c = 0;
 DAT_00011a0d = 0;
 DAT_000116a7 = 0;
 DAT_000116a8 = 0;
 DAT_00011886 = 0;
 puVar2 = &DAT_000017a8;
 iVar1 = 4;
 do {
  *puVar2 = 0;
  puVar2 = puVar2 + 0x18;
  iVar1 = iVar1 + -1;
 } while (iVar1 != 0);
 return;
}

/* @@ 0xFFF64AAD sub_FFF64AAD | 46B | ghidra | callers(3): sub_FFF5E2CC, sub_FFF5F2D9, sub_FFF64A05 */
void sub_FFF64AAD(char param_1)
{
 if (param_1 == '\0') {
  DAT_00001950 = 1;
  DAT_00001978 = 0;
  DAT_0000197c = 0x40;
  DAT_00001980 = 0;
  DAT_00001984 = 3;
  DAT_00001988 = 0xffffffff;
  DAT_0000198c = 0;
  DAT_00001990 = 0x6060;
 }
 return;
}

/* @@ 0xFFF64ADB sub_FFF64ADB | 46B | ghidra | callers(3): sub_FFF5E522, sub_FFF5F2D9, sub_FFF64A05 */
void sub_FFF64ADB(char param_1)
{
 if (param_1 == '\0') {
  DAT_00001954 = 1;
  DAT_000019b4 = 0;
  DAT_000019b8 = 0x40;
  DAT_000019bc = 0;
  DAT_000019c0 = 3;
  DAT_000019c4 = 0xffffffff;
  DAT_000019c8 = 0;
  DAT_000019cc = 0x2040;
 }
 return;
}

/* @@ 0xFFF64B09 sub_FFF64B09 | 7B | ghidra | callers(2): sub_FFF5EC97, sub_FFF5F01A */
undefined * sub_FFF64B09(void)
{
 return &DAT_00001958;
}

/* @@ 0xFFF64B10 sub_FFF64B10 | 7B | ghidra | callers(3): sub_FFF5E2CC, sub_FFF5EC97, sub_FFF5F01A */
undefined * sub_FFF64B10(void)
{
 return &DAT_00001994;
}

/* @@ 0xFFF64B17 sub_FFF64B17 | 7B | ghidra | callers(2): sub_FFF5EC97, sub_FFF5F01A */
undefined4 * sub_FFF64B17(void)
{
 return &DAT_00001950;
}

/* @@ 0xFFF64B1E sub_FFF64B1E | 7B | ghidra | callers(3): sub_FFF5E2CC, sub_FFF5EC97, sub_FFF5F01A */
undefined4 * sub_FFF64B1E(void)
{
 return &DAT_00001954;
}

/* @@ 0xFFF64B25 sub_FFF64B25 | 531B | ghidra | callers(3): sub_FFF1CC36, sub_FFF29139, sub_FFF64DFE */
uint sub_FFF64B25(void)
{
 uint uVar1;
 byte bVar2;
 byte bVar3;
 int iVar4;
 byte bVar5;
 byte bVar6;
 byte bVar7;
 char cVar8;
 bool bVar9;
 iVar4 = DAT_000017a4;
 bVar5 = sub_FFF62D95();
 bVar6 = sub_FFF5E2A1();
 bVar7 = sub_FFF6E45F();
 bVar2 = DAT_00011a23 >> 6;
 if ((bVar5 == 0 && bVar6 == 0) && bVar7 == 0) {
  if (((DAT_00011a23 & 0x10) != 0) && (0x4b < DAT_00011a22)) {
   DAT_00011a23 = DAT_00011a23 & 0xef;
  }
 }
 else {
  DAT_00011a23 = DAT_00011a23 | 0x10;
  DAT_00011a22 = 0;
  sub_FFF62DA8();
  sub_FFF5E2B2();
  sub_FFF6E472();
 }
 bVar3 = DAT_0008c045;
 bVar9 = (bVar3 & 0x20) != 0;
 cVar8 = sub_FFF79CED();
 if ((cVar8 == '\0') || (DAT_0000dae7 != '\0')) {
  if (DAT_00011a24 != '\0') {
   sub_FFF6B9AB('\0');
  }
  sub_FFF661B5();
  DAT_00011a20 = 0;
  DAT_00011a24 = '\0';
  DAT_00001808 = 0xffffffff;
  DAT_0000180c = 0xffffffff;
  DAT_00011a26 = 1;
  DAT_00011a27 = 0;
  DAT_00011a23 = DAT_00011a23 & 0xf7;
 }
 else if ((iVar4 == 0) || ((DAT_00011c58 == '3' || (DAT_00011c58 == '\x1b')))) {
  DAT_00011a20 = 1;
  DAT_00011a24 = '\x01';
  if (((DAT_00011ace == '\x01') && (!bVar9)) || ((DAT_00011ace == '\0' && (bVar9)))) {
   sub_FFF79CE3();
  }
 }
 else if (iVar4 < 1) {
  DAT_00011a20 = 2;
  DAT_00011a24 = '\x02';
 }
 else {
  if ((bVar5 == 0 && bVar6 == 0) && bVar7 == 0) {
   DAT_00011a24 = '\x04';
  }
  else {
   DAT_00011a24 = '\x03';
  }
  if ((DAT_00011a23 & 0x10) == 0) {
   DAT_00011a20 = 4;
  }
  else {
   DAT_00011a20 = 3;
  }
 }
 uVar1 = (uint)DAT_00011a20;
 DAT_00011ace = bVar9;
 if ((uVar1 == 0) || ((DAT_00011a23 & 8) != 0)) {
  DAT_00011a23 = DAT_00011a23 & 0x1f;
 }
 if ((DAT_00011a23 & 0x20) == 0) {
  if (DAT_00011a24 == '\x02') {
   bVar5 = DAT_00011a23 & 0x3f;
  }
  else {
   if (((DAT_00011a28 != '\0') || (uVar1 == 0)) &&
    ((DAT_00011a28 != '\x04' || ((uVar1 == 4 || (uVar1 == 0)))))) {
    if (uVar1 == 4) {
     DAT_00011a23 = DAT_00011a23 & 0x3f | 0x40;
    }
    goto LAB_fff64cde;
   }
   bVar5 = DAT_00011a23 & 0x3f | 0x80;
  }
  DAT_00011a23 = bVar5 | 0x20;
  DAT_00011a21 = 0;
 }
LAB_fff64cde:
 bVar5 = 0x52;
 if (DAT_00011a24 == '\x02') {
  bVar5 = 0xbb;
 }
 bVar6 = DAT_00011a23;
 if ((bVar5 < DAT_00011a21) && (DAT_00011a21 = 0, (DAT_00011a23 & 0x20) != 0)) {
  if (DAT_00011a23 >> 6 == 1) {
   bVar6 = DAT_00011a23 & 0x3f;
   if (DAT_00011a24 != '\x02') {
    bVar6 = bVar6 | 0x80;
   }
  }
  else {
   bVar6 = DAT_00011a23 & 0x3f | 0x40;
   if (uVar1 == 4) {
    bVar6 = DAT_00011a23 & 0x1f | 0x40;
   }
  }
 }
 DAT_00011a23 = bVar6;
 DAT_00011a28 = DAT_00011a20;
 if (bVar2 != DAT_00011a23 >> 6) {
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
 }
 return uVar1;
}

/* @@ 0xFFF64D38 sub_FFF64D38 | 198B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF64D38(char param_1)
{
 DAT_00011a24 = 0;
 _DAT_00011a20 = 0;
 DAT_00011a28 = 0;
 DAT_00011abc = 0;
 DAT_00011abd = 0;
 DAT_00011ace = 0;
 DAT_00011a22 = 0;
 DAT_00011acf = 0;
 DAT_00011a23 = DAT_00011a23 & 7;
 DAT_000036f0 = 0;
 if (param_1 == '\0') {
  _DAT_00011abe = 0;
  DAT_00011ac2 = 0;
  DAT_00011acb = 0;
 }
 DAT_00011ac3 = 0;
 DAT_00011ac4 = 0;
 DAT_00011ac6 = 0;
 DAT_00011aca = 0;
 DAT_00011acc = 0;
 sub_FFF659E9();
 sub_FFF686F4();
 sub_FFF6EC8C();
 sub_FFF6E47C();
 sub_FFF6D91D();
 sub_FFF6D10D();
 sub_FFF6C9D8();
 sub_FFF6FF11();
 sub_FFF6F51B();
 DAT_00011a25 = 0;
 DAT_00011a27 = 0;
 DAT_00011a26 = 1;
 DAT_00011a29 = 0;
 return;
}

/* @@ 0xFFF64DFE sub_FFF64DFE | 87B | ghidra | callers(6): sub_FFF1CC36, sub_FFF28C7C, sub_FFF28FBC, sub_FFF29139, sub_FFF65480 */
void sub_FFF64DFE(void)
{
 sub_FFF64B25();
 sub_FFF65922('\x01');
 sub_FFF68B7F();
 sub_FFF68976();
 sub_FFF68757();
 sub_FFF6515E();
 sub_FFF6637D();
 sub_FFF6760A();
 sub_FFF68448();
 sub_FFF6846E();
 sub_FFF6DA93();
 sub_FFF6EF1D();
 sub_FFF70000();
 sub_FFF65462();
 return;
}

/* @@ 0xFFF64E34 sub_FFF64E34 | 47B | ghidra | callers(0):  */
void sub_FFF64E34(undefined1 *param_1)
{
 byte abStack_c [4];
 byte abStack_8 [4];
 sub_FFF665AA(abStack_c);
 *param_1 = 0x5c;
 sub_FFF1ACD2(param_1 + 1,abStack_c,3);
 sub_FFF1ACD2(param_1 + 7,abStack_8,3);
 param_1[0xd] = 0;
 return;
}

/* @@ 0xFFF64E63 sub_FFF64E63 | 51B | ghidra | callers(5): sub_FFF5F01A, sub_FFF631D0, sub_FFF633C6, sub_FFF650D7, sub_FFF6A2BA */
void sub_FFF64E63(undefined1 *param_1,byte *param_2,char param_3)
{
 char *pcVar1;
 *param_1 = 0x5c;
 param_1[1] = 0x32;
 param_1[2] = 0x30;
 sub_FFF1ACD2(param_1 + 3,param_2,3);
 pcVar1 = param_1 + 9;
 if (param_3 != '\0') {
  *pcVar1 = param_3 + '@';
  pcVar1 = param_1 + 10;
 }
 *pcVar1 = '\0';
 return;
}

/* @@ 0xFFF64E96 sub_FFF64E96 | 65B | ghidra | callers(0):  */
void sub_FFF64E96(undefined1 *param_1)
{
 byte abStack_c [4];
 byte abStack_8 [4];
 sub_FFF665AA(abStack_c);
 *param_1 = 0x5c;
 param_1[1] = 0x32;
 param_1[2] = 0x30;
 sub_FFF1ACD2(param_1 + 3,abStack_c,3);
 param_1[9] = 0x5f;
 sub_FFF1ACD2(param_1 + 10,abStack_8,3);
 param_1[0x10] = 0;
 return;
}

/* @@ 0xFFF64ED7 sub_FFF64ED7 | 119B | ghidra | callers(3): sub_FFF6D3AB, sub_FFF6E71A, sub_FFF6F81B */
void sub_FFF64ED7(undefined1 *param_1,undefined1 *param_2)
{
 uint uVar1;
 byte local_10;
 byte local_f;
 byte local_e;
 byte local_c;
 byte local_b;
 byte local_a;
 sub_FFF665AA(&local_10);
 *param_1 = 0x5c;
 param_1[1] = 0x32;
 param_1[2] = 0x30;
 sub_FFF1ACD2(param_1 + 3,&local_10,3);
 param_1[9] = 0x5f;
 sub_FFF1ACD2(param_1 + 10,&local_c,3);
 param_1[0x10] = 0;
 uVar1 = sub_FFF1A958((uint)local_10);
 *(short *)(param_2 + 6) = (short)uVar1 + 2000;
 uVar1 = sub_FFF1A958((uint)local_f);
 param_2[4] = (char)uVar1;
 uVar1 = sub_FFF1A958((uint)local_e);
 param_2[3] = (char)uVar1;
 uVar1 = sub_FFF1A958((uint)local_c);
 param_2[2] = (char)uVar1;
 uVar1 = sub_FFF1A958((uint)local_b);
 param_2[1] = (char)uVar1;
 uVar1 = sub_FFF1A958((uint)local_a);
 *param_2 = (char)uVar1;
 return;
}

/* @@ 0xFFF64F4E sub_FFF64F4E | 225B | ghidra | callers(1): sub_FFF65B4A */
void sub_FFF64F4E(undefined1 *param_1,undefined4 param_2,byte *param_3)
{
 char *pcVar1;
 int iVar2;
 char *pcVar3;
 char *pcVar4;
 pcVar3 = param_1 + 1;
 *param_1 = 0x5c;
 *pcVar3 = '2';
 param_1[2] = 0x30;
 param_1[3] = *param_3 / 10 + 0x30;
 param_1[4] = *param_3 % 10 + 0x30;
 param_1[5] = param_3[1] / 10 + 0x30;
 param_1[6] = param_3[1] % 10 + 0x30;
 param_1[7] = param_3[2] / 10 + 0x30;
 pcVar4 = param_1 + 9;
 param_1[8] = param_3[2] % 10 + 0x30;
 if (DAT_000116a7 != '\0') {
  *pcVar4 = DAT_000116a7 + '@';
  pcVar4 = param_1 + 10;
 }
 *pcVar4 = '\\';
 pcVar1 = pcVar4;
 for (iVar2 = 8; pcVar1 = pcVar1 + 1, iVar2 != 0; iVar2 = iVar2 + -1) {
  *pcVar1 = *pcVar3;
  pcVar3 = pcVar3 + 1;
 }
 pcVar4[9] = '_';
 pcVar4[10] = param_3[3] / 10 + 0x30;
 pcVar4[0xb] = param_3[3] % 10 + 0x30;
 pcVar4[0xc] = param_3[4] / 10 + 0x30;
 pcVar4[0xd] = param_3[4] % 10 + 0x30;
 pcVar4[0xe] = param_3[5] / 10 + 0x30;
 pcVar4[0xf] = param_3[5] % 10 + 0x30;
 pcVar4[0x10] = '\0';
 return;
}

/* @@ 0xFFF6502F sub_FFF6502F | 47B | ghidra | callers(0):  */
undefined4 sub_FFF6502F(byte *param_1)
{
 int iVar1;
 undefined4 uVar2;
 iVar1 = sub_FFF1AE70(param_1,8);
 uVar2 = 0;
 if (((iVar1 != 0) && (param_1[8] == 0x5f)) && (iVar1 = sub_FFF1AE70(param_1 + 9,6), iVar1 != 0)) {
  uVar2 = 1;
 }
 return uVar2;
}

/* @@ 0xFFF6505E sub_FFF6505E | 121B | ghidra | callers(1): sub_FFF34ACC */
int sub_FFF6505E(byte *param_1)
{
 byte bVar1;
 int iVar2;
 int iVar3;
 uint uVar4;
 uint uStack_10;
 iVar3 = 0;
 uVar4 = 0;
 while( true ) {
  while( true ) {
   if (*param_1 == 0) {
    return iVar3;
   }
   if (0xe < uVar4) {
    return iVar3;
   }
   iVar2 = sub_FFF71B73(param_1,&uStack_10);
   if (iVar2 != 2) break;
   param_1 = param_1 + 2;
   uVar4 = uVar4 + 2;
   iVar3 = 1;
  }
  if (iVar2 != 1) {
   if (iVar2 == 0) {
    return iVar3;
   }
   return 0;
  }
  bVar1 = *param_1;
  if (bVar1 == 0x5c) {
   return 0;
  }
  if (bVar1 == 0x2f) {
   return 0;
  }
  if (bVar1 == 0x3a) {
   return 0;
  }
  if (bVar1 == 0x3b) {
   return 0;
  }
  if (bVar1 == 0x2a) break;
  if (bVar1 == 0x3f) {
   return 0;
  }
  if (bVar1 == 0x22) {
   return 0;
  }
  if (bVar1 == 0x3c) {
   return 0;
  }
  if (bVar1 == 0x3e) {
   return 0;
  }
  if (bVar1 == 0x7c) {
   return 0;
  }
  if ((iVar3 == 0) && (bVar1 != 0x20)) {
   iVar3 = 1;
  }
  param_1 = param_1 + 1;
  uVar4 = uVar4 + 1;
 }
 return 0;
}

/* @@ 0xFFF650D7 sub_FFF650D7 | 126B | ghidra | callers(3): sub_FFF5E95A, sub_FFF69424, sub_FFF69FD6 | strings: C:\IC-7100\Voice */
undefined4 sub_FFF650D7(char *param_1)
{
 char cVar1;
 char *pcVar2;
 char *pcVar3;
 char *pcVar4;
 int iVar5;
 int iVar6;
 undefined4 uVar7;
 char acStack_6c [64];
 byte abStack_2c [8];
 char acStack_24 [20];
 pcVar2 = acStack_6c;
 pcVar3 = "C:\\IC-7100\\Voice";
 iVar5 = 0x11;
 uVar7 = 0;
 do {
  if (iVar5 == 0) break;
  cVar1 = *pcVar3;
  pcVar3 = pcVar3 + 1;
  *pcVar2 = cVar1;
  pcVar2 = pcVar2 + 1;
  iVar5 = iVar5 + -1;
 } while (cVar1 != '\0');
 sub_FFF665AA(abStack_2c);
 sub_FFF64E63(acStack_24,abStack_2c,DAT_000116a7);
 pcVar2 = acStack_6c;
 pcVar3 = acStack_6c;
 iVar5 = -1;
 do {
  if (iVar5 == 0) break;
  cVar1 = *pcVar2;
  pcVar2 = pcVar2 + 1;
  iVar5 = iVar5 + -1;
 } while (cVar1 != '\0');
 pcVar4 = acStack_24;
 pcVar2 = pcVar2 + -1;
 do {
  if (iVar5 == 0) break;
  cVar1 = *pcVar4;
  pcVar4 = pcVar4 + 1;
  *pcVar2 = cVar1;
  pcVar2 = pcVar2 + 1;
  iVar5 = iVar5 + -1;
 } while (cVar1 != '\0');
 iVar5 = -1;
 pcVar2 = param_1;
 do {
  if (iVar5 == 0) break;
  cVar1 = *pcVar2;
  pcVar2 = pcVar2 + 1;
  iVar5 = iVar5 + -1;
 } while (cVar1 != '\0');
 iVar6 = -1;
 do {
  if (iVar6 == 0) break;
  cVar1 = *pcVar3;
  pcVar3 = pcVar3 + 1;
  iVar6 = iVar6 + -1;
 } while (cVar1 != '\0');
 if (-2 - iVar5 == -2 - iVar6) {
  iVar5 = -1;
  pcVar2 = param_1;
  do {
   if (iVar5 == 0) break;
   cVar1 = *pcVar2;
   pcVar2 = pcVar2 + 1;
   iVar5 = iVar5 + -1;
  } while (cVar1 != '\0');
  iVar5 = sub_FFF7B5FB(param_1,acStack_6c,-iVar5 - 2);
  if (iVar5 == 0) {
   uVar7 = 1;
  }
 }
 return uVar7;
}

/* @@ 0xFFF65155 sub_FFF65155 | 9B | ghidra | callers(2): sub_FFF66AF0, sub_FFF6ED05 */
undefined1 sub_FFF65155(void)
{
 return DAT_00011acf;
}

/* @@ 0xFFF6515E sub_FFF6515E | 128B | ghidra | callers(1): sub_FFF64DFE */
void sub_FFF6515E(void)
{
 DAT_00011acf = (DAT_0000da85 & 0x10) != 0;
 if (DAT_00011acf) {
  if ((DAT_0000da7e & 0x20) != 0) {
   if (DAT_0000c0d5 == '\x01') {
    if (DAT_00002ccc < 0x118) {
     DAT_000036f0 = 0x118 - DAT_00002ccc;
    }
    else {
     DAT_000036f0 = 0;
    }
   }
   else if (DAT_0000c0d5 == '\x02') {
    DAT_000036f0 = (ushort)(DAT_00002ccc < 0x118) * 0x118 +
           (DAT_00002ccc >= 0x118) * DAT_00002ccc;
   }
  }
 }
 else if (DAT_000036f0 != 0) {
  DAT_00011acf = true;
 }
 return;
}

/* @@ 0xFFF651DE sub_FFF651DE | 77B | ghidra | callers(5): sub_FFF62DB2, sub_FFF63E27, sub_FFF6D3AB, sub_FFF6E71A, sub_FFF6F81B */
undefined4 sub_FFF651DE(int param_1,char param_2)
{
 byte bVar1;
 uint uVar2;
 uVar2 = (uint)*(byte *)(param_1 + 0x21);
 if (param_2 == '\0') {
  bVar1 = *(byte *)(param_1 + 0x38);
 }
 else {
  bVar1 = *(byte *)(param_1 + 0x39);
 }
 if (*(byte *)(param_1 + 0x20) != uVar2) {
  do {
   if ((uint)bVar1 <= *(uint *)(param_1 + 4 + uVar2 * 8)) {
    return *(undefined4 *)(param_1 + uVar2 * 8);
   }
   uVar2 = (uVar2 + 1 & 0xff) % 4;
  } while (*(byte *)(param_1 + 0x20) != uVar2);
 }
 return *(undefined4 *)(param_1 + 0x24);
}

/* @@ 0xFFF6522B sub_FFF6522B | 146B | ghidra | callers(5): sub_FFF5E2CC, sub_FFF62DB2, sub_FFF6D3AB, sub_FFF6E71A, sub_FFF6F81B */
void sub_FFF6522B(int param_1,char param_2)
{
 byte bVar1;
 int *piVar2;
 uint uVar3;
 uint uVar4;
 int iVar5;
 if (param_2 == '\0') {
  bVar1 = *(byte *)(param_1 + 0x38);
 }
 else {
  bVar1 = *(byte *)(param_1 + 0x39);
 }
 uVar4 = (uint)bVar1;
 uVar3 = (uint)*(byte *)(param_1 + 0x21);
 if (*(byte *)(param_1 + 0x20) == uVar3) {
  *(uint *)(param_1 + 0x24) = *(int *)(param_1 + 0x24) + uVar4;
  return;
 }
 iVar5 = param_1 + 4;
 do {
  if (uVar4 <= *(uint *)(iVar5 + uVar3 * 8)) {
   piVar2 = (int *)(param_1 + uVar3 * 8);
   piVar2[1] = piVar2[1] - uVar4;
   *piVar2 = *piVar2 + uVar4;
   goto LAB_fff65293;
  }
  uVar3 = (uVar3 + 1 & 0xff) % 4;
 } while (*(byte *)(param_1 + 0x20) != uVar3);
 *(uint *)(param_1 + 0x24) = *(int *)(param_1 + 0x24) + uVar4;
LAB_fff65293:
 uVar3 = (uint)*(byte *)(param_1 + 0x21);
 if (*(uint *)(iVar5 + uVar3 * 8) < (uint)*(byte *)(param_1 + 0x38)) {
  do {
   uVar3 = uVar3 + 1 & 3;
   *(char *)(param_1 + 0x21) = (char)uVar3;
   if (uVar3 == *(byte *)(param_1 + 0x20)) {
    return;
   }
  } while (*(uint *)(uVar3 * 8 + iVar5) < (uint)*(byte *)(param_1 + 0x38));
 }
 return;
}

/* @@ 0xFFF652BD sub_FFF652BD | 421B | ghidra | callers(7): sub_FFF5D840, sub_FFF63FA0, sub_FFF6408C, sub_FFF64167, sub_FFF6E3A3 | strings: C:\IC-7100\Gps; C:\IC-7100\QsoLog; C:\IC-7100\RxLog; C:\IC-7100\Voice; C:\IC-7100\Decode\Rtty */
void sub_FFF652BD(int param_1,uint param_2,char *param_3)
{
 char cVar1;
 undefined1 *puVar2;
 char *pcVar3;
 uint uVar4;
 int iVar5;
 char *pcVar6;
 int iVar7;
 uint uVar8;
 undefined1 auStack_80 [12];
 undefined4 local_74;
 undefined1 auStack_48 [56];
 cVar1 = *(char *)(param_1 + 0x2c);
 if (cVar1 == '\0') {
  if (*(uint *)(param_1 + 0x28) < *(uint *)(param_1 + 0x24)) {
   puVar2 = &DAT_00001a84;
   for (iVar7 = 0x1e; iVar7 != 0; iVar7 = iVar7 + -1) {
    *puVar2 = 0;
    puVar2 = puVar2 + 1;
   }
   uVar4 = param_2 & 0xff;
   if (uVar4 == 2) {
    pcVar3 = &DAT_00001a84;
    pcVar6 = "C:\\IC-7100\\Gps";
    iVar7 = 0xf;
    do {
     if (iVar7 == 0) break;
     cVar1 = *pcVar6;
     pcVar6 = pcVar6 + 1;
     *pcVar3 = cVar1;
     pcVar3 = pcVar3 + 1;
     iVar7 = iVar7 + -1;
    } while (cVar1 != '\0');
   }
   else if (uVar4 == 5) {
    pcVar3 = &DAT_00001a84;
    pcVar6 = "C:\\IC-7100\\QsoLog";
    iVar7 = 0x12;
    do {
     if (iVar7 == 0) break;
     cVar1 = *pcVar6;
     pcVar6 = pcVar6 + 1;
     *pcVar3 = cVar1;
     pcVar3 = pcVar3 + 1;
     iVar7 = iVar7 + -1;
    } while (cVar1 != '\0');
   }
   else if (uVar4 == 6) {
    pcVar3 = &DAT_00001a84;
    pcVar6 = "C:\\IC-7100\\RxLog";
    iVar7 = 0x11;
    do {
     if (iVar7 == 0) break;
     cVar1 = *pcVar6;
     pcVar6 = pcVar6 + 1;
     *pcVar3 = cVar1;
     pcVar3 = pcVar3 + 1;
     iVar7 = iVar7 + -1;
    } while (cVar1 != '\0');
   }
   else if (uVar4 == 0) {
    pcVar3 = &DAT_00001a84;
    pcVar6 = "C:\\IC-7100\\Voice";
    iVar7 = 0x11;
    do {
     if (iVar7 == 0) break;
     cVar1 = *pcVar6;
     pcVar6 = pcVar6 + 1;
     *pcVar3 = cVar1;
     pcVar3 = pcVar3 + 1;
     iVar7 = iVar7 + -1;
    } while (cVar1 != '\0');
   }
   else if (uVar4 == 1) {
    pcVar3 = &DAT_00001a84;
    pcVar6 = "C:\\IC-7100\\Voice";
    iVar7 = 0x11;
    do {
     if (iVar7 == 0) break;
     cVar1 = *pcVar6;
     pcVar6 = pcVar6 + 1;
     *pcVar3 = cVar1;
     pcVar3 = pcVar3 + 1;
     iVar7 = iVar7 + -1;
    } while (cVar1 != '\0');
    pcVar3 = &DAT_00001a84;
    iVar7 = -1;
    do {
     if (iVar7 == 0) break;
     cVar1 = *pcVar3;
     pcVar3 = pcVar3 + 1;
     iVar7 = iVar7 + -1;
    } while (cVar1 != '\0');
    pcVar6 = "\\";
    pcVar3 = pcVar3 + -1;
    do {
     if (iVar7 == 0) break;
     cVar1 = *pcVar6;
     pcVar6 = pcVar6 + 1;
     *pcVar3 = cVar1;
     pcVar3 = pcVar3 + 1;
     iVar7 = iVar7 + -1;
    } while (cVar1 != '\0');
    pcVar3 = &DAT_00001a84;
    iVar7 = -1;
    do {
     if (iVar7 == 0) break;
     cVar1 = *pcVar3;
     pcVar3 = pcVar3 + 1;
     iVar7 = iVar7 + -1;
    } while (cVar1 != '\0');
    pcVar3 = pcVar3 + -1;
    do {
     if (iVar7 == 0) break;
     cVar1 = *param_3;
     param_3 = param_3 + 1;
     *pcVar3 = cVar1;
     pcVar3 = pcVar3 + 1;
     iVar7 = iVar7 + -1;
    } while (cVar1 != '\0');
   }
   else if (uVar4 == 7) {
    pcVar3 = &DAT_00001a84;
    pcVar6 = "C:\\IC-7100\\Decode\\Rtty";
    iVar7 = 0x17;
    do {
     if (iVar7 == 0) break;
     cVar1 = *pcVar6;
     pcVar6 = pcVar6 + 1;
     *pcVar3 = cVar1;
     pcVar3 = pcVar3 + 1;
     iVar7 = iVar7 + -1;
    } while (cVar1 != '\0');
   }
   sub_FFF5CDFA(auStack_80);
   local_74 = *(undefined4 *)(param_1 + 0x34);
   uVar4 = sub_FFF613DD(&DAT_00001a84,param_1 + 0x30,auStack_80);
   iVar7 = sub_FFF5CF5E(uVar4,'D');
   if (iVar7 == 0) {
    *(undefined1 *)(param_1 + 0x2c) = 1;
    return;
   }
  }
 }
 else {
  if (cVar1 != '\x01') {
   if (cVar1 == '\x02') {
    uVar4 = sub_FFF61405(*(undefined4 *)(param_1 + 0x30));
    sub_FFF5CF5E(uVar4,'D');
    *(undefined4 *)(param_1 + 0x30) = 0xffffffff;
    *(undefined1 *)(param_1 + 0x2c) = 3;
   }
   return;
  }
  DAT_00001a8c = auStack_48;
  DAT_00001a90 = 0x37;
  DAT_00001ab0 = *(int *)(param_1 + 0x28);
  uVar4 = sub_FFF61476(*(undefined4 *)(param_1 + 0x30),&DAT_00001a84);
  iVar5 = sub_FFF5CF5E(uVar4,'D');
  iVar7 = DAT_00001ab0;
  if (iVar5 == 0) {
   if (DAT_00001a92 == '\x03') {
    DAT_00001a90 = 0x37;
    DAT_00001ab0 = DAT_00001ab4;
    uVar4 = sub_FFF61476(*(undefined4 *)(param_1 + 0x30),&DAT_00001a84);
    iVar5 = sub_FFF5CF5E(uVar4,'D');
    if (iVar5 != 0) {
     *(undefined1 *)(param_1 + 0x2c) = 2;
    }
   }
   if (*(char *)(param_1 + 0x2c) == '\x02') {
    return;
   }
   uVar4 = (*(byte *)(param_1 + 0x20) + 1 & 0xff) % 4;
   if (uVar4 != *(byte *)(param_1 + 0x21)) {
    uVar8 = iVar7 - *(int *)(param_1 + 0x28);
    if (*(byte *)(param_1 + 0x38) <= uVar8) {
     *(int *)((uint)*(byte *)(param_1 + 0x20) * 8 + param_1) = *(int *)(param_1 + 0x28);
     *(uint *)(param_1 + 4 + (uint)*(byte *)(param_1 + 0x20) * 8) = uVar8;
     *(char *)(param_1 + 0x20) = (char)uVar4;
    }
    *(int *)(param_1 + 0x28) = DAT_00001ab4;
    return;
   }
  }
 }
 *(undefined1 *)(param_1 + 0x2c) = 2;
 return;
}

/* @@ 0xFFF65462 sub_FFF65462 | 582B | ghidra | callers(0):  */
void sub_FFF65462(void)
{
 char cVar1;
 char cVar2;
 char *pcVar3;
 bool bVar5;
 int iVar4;
 char *pcVar6;
 char local_c [4];
 switch(DAT_00011a29) {
 case 1:
  if ((DAT_00011ab8 != '\0') && (DAT_00011a2a == '\0')) {
   DAT_00011a29 = 3;
   return;
  }
  bVar5 = sub_FFF5CFC9();
  if (bVar5) {
   sub_FFF5DC84(&DAT_00011a68,DAT_00001a44);
   DAT_00011a29 = 2;
   return;
  }
  break;
 case 2:
  iVar4 = sub_FFF5E27D(local_c);
  if (iVar4 != 0) {
   if (iVar4 != -1) {
    return;
   }
   if (local_c[0] == -0x14) {
    DAT_00011a29 = 3;
    goto LAB_fff65779;
   }
   goto LAB_fff65719;
  }
  if (DAT_00011a2a == '\0') goto LAB_fff65776;
  if (DAT_00011abc != '\0') goto LAB_fff656ea;
  pcVar3 = &DAT_00011a68;
  pcVar6 = &DAT_00011a2c;
  iVar4 = -1;
  do {
   if (iVar4 == 0) break;
   cVar1 = *pcVar6;
   pcVar6 = pcVar6 + 1;
   *pcVar3 = cVar1;
   pcVar3 = pcVar3 + 1;
   iVar4 = iVar4 + -1;
  } while (cVar1 != '\0');
  DAT_00001a44 = DAT_00001a40;
  DAT_00011a2a = '\0';
LAB_fff65763:
  DAT_00011a29 = 1;
  goto LAB_fff65779;
 case 3:
  bVar5 = sub_FFF5CFC9();
  if (bVar5) {
   sub_FFF5DF79(&DAT_00011a68,&DAT_00001a48,DAT_00001a44);
   DAT_00011a29 = 4;
   return;
  }
  break;
 case 4:
  iVar4 = sub_FFF5E27D(local_c);
  if (iVar4 != 0) goto LAB_fff65714;
  DAT_00001a54 = &DAT_00011aa4;
  DAT_00001a78 = 0;
LAB_fff6570f:
  DAT_00001a58 = 0x14;
  DAT_00011a29 = 5;
  goto LAB_fff65779;
 case 5:
  bVar5 = sub_FFF5CFC9();
  if (bVar5) {
   sub_FFF5DFEC(DAT_00001a48,&DAT_00001a4c);
   DAT_00011a29 = 6;
   return;
  }
  break;
 case 6:
  iVar4 = sub_FFF5E27D(local_c);
  if (iVar4 == 0) {
   if (DAT_00001a5a == '\x01') {
    if (((DAT_00011ab9 != '\0') || (DAT_00011ab8 == '\0')) || (DAT_00011a2a != '\0')) {
     DAT_00011a29 = 7;
     goto LAB_fff65779;
    }
   }
   else if (DAT_00001a5a == '\x02') {
    if (DAT_00011ab9 == '\0') {
     pcVar6 = ".";
     iVar4 = -1;
     bVar5 = true;
     pcVar3 = DAT_00001a54;
     while (iVar4 != 0) {
      cVar1 = *pcVar3;
      cVar2 = *pcVar6;
      pcVar3 = pcVar3 + 1;
      pcVar6 = pcVar6 + 1;
      iVar4 = iVar4 + -1;
      bVar5 = cVar1 == cVar2;
      if ((cVar1 != cVar2) || (cVar1 == '\0')) break;
     }
     if (!bVar5) {
      pcVar6 = "..";
      iVar4 = -1;
      pcVar3 = DAT_00001a54;
      while (iVar4 != 0) {
       cVar1 = *pcVar3;
       cVar2 = *pcVar6;
       pcVar3 = pcVar3 + 1;
       pcVar6 = pcVar6 + 1;
       iVar4 = iVar4 + -1;
       bVar5 = cVar1 == cVar2;
       if ((cVar1 != cVar2) || (cVar1 == '\0')) break;
      }
      if (!bVar5) {
       DAT_00011a2a = '\x01';
       pcVar3 = &DAT_00011a68;
       iVar4 = -1;
       do {
        if (iVar4 == 0) break;
        cVar1 = *pcVar3;
        pcVar3 = pcVar3 + 1;
        iVar4 = iVar4 + -1;
       } while (cVar1 != '\0');
       pcVar6 = "\\";
       pcVar3 = pcVar3 + -1;
       do {
        if (iVar4 == 0) break;
        cVar1 = *pcVar6;
        pcVar6 = pcVar6 + 1;
        *pcVar3 = cVar1;
        pcVar3 = pcVar3 + 1;
        iVar4 = iVar4 + -1;
       } while (cVar1 != '\0');
       pcVar3 = &DAT_00011a68;
       iVar4 = -1;
       do {
        if (iVar4 == 0) break;
        cVar1 = *pcVar3;
        pcVar3 = pcVar3 + 1;
        iVar4 = iVar4 + -1;
       } while (cVar1 != '\0');
       pcVar3 = pcVar3 + -1;
       pcVar6 = DAT_00001a54;
       do {
        if (iVar4 == 0) break;
        cVar1 = *pcVar6;
        pcVar6 = pcVar6 + 1;
        *pcVar3 = cVar1;
        pcVar3 = pcVar3 + 1;
        iVar4 = iVar4 + -1;
       } while (cVar1 != '\0');
       if (DAT_00001a80 == 0) {
        DAT_00001a44 = DAT_00001a78;
       }
       else {
        DAT_00001a44 = DAT_00001a80;
        DAT_00001a80 = 0;
       }
       goto LAB_fff65722;
      }
     }
    }
   }
   else if (DAT_00001a5a == '\x03') {
    DAT_00001a80 = DAT_00001a78;
    goto LAB_fff65702;
   }
   DAT_00001a80 = 0;
LAB_fff65702:
   DAT_00001a78 = DAT_00001a7c;
   goto LAB_fff6570f;
  }
  if (iVar4 != -1) {
   return;
  }
  if (local_c[0] != -0x15) goto LAB_fff65719;
  if ((DAT_00011ab8 != '\0') && (DAT_00011a2a == '\0')) goto LAB_fff656f7;
  goto LAB_fff65722;
 case 7:
  bVar5 = sub_FFF5CFC9();
  iVar4 = DAT_00001a80;
  if (bVar5) {
   if (DAT_00001a80 == 0) {
    iVar4 = DAT_00001a78;
   }
   else {
    DAT_00001a80 = 0;
   }
   sub_FFF5DF48(DAT_00001a54,iVar4,DAT_00011aba);
   DAT_00011a29 = 8;
   return;
  }
  break;
 case 8:
  iVar4 = sub_FFF5E27D(local_c);
  if (iVar4 == 0) {
   if (DAT_00011abc != '\0') {
LAB_fff656ea:
    if (DAT_00011abd != '\0') {
LAB_fff656f7:
     DAT_00011abb = '\x01';
     goto LAB_fff65722;
    }
    goto LAB_fff65779;
   }
   goto LAB_fff65702;
  }
LAB_fff65714:
  if (iVar4 != -1) {
   return;
  }
LAB_fff65719:
  DAT_00011a2b = '\x01';
LAB_fff65722:
  DAT_00011a29 = 9;
  goto LAB_fff65779;
 case 9:
  bVar5 = sub_FFF5CFC9();
  if (bVar5) {
   sub_FFF5E021(DAT_00001a48);
   DAT_00011a29 = 10;
   return;
  }
  break;
 case 10:
  iVar4 = sub_FFF5E27D(local_c);
  if (iVar4 == 0) {
   if ((DAT_00011abb == '\0') && (DAT_00011a2b == '\0')) goto LAB_fff65763;
  }
  else {
   if (iVar4 != -1) {
    return;
   }
   DAT_00011a2b = '\x01';
  }
LAB_fff65776:
  DAT_00011a29 = 0;
LAB_fff65779:
  sub_FFF5CFDB();
 }
 return;
}

/* @@ 0xFFF65480 sub_FFF65480 | 65B | ghidra | callers(0):  */
void sub_FFF65480(void)
{
 bool bVar1;
 undefined1 *unaff_R7;
 if ((DAT_00011ab8 != '\0') && (DAT_00011a2a == '\0')) {
  *unaff_R7 = 3;
  return;
 }
 bVar1 = sub_FFF5CFC9();
 if (bVar1) {
  sub_FFF5DC84(&DAT_00011a68,DAT_00001a44);
  *unaff_R7 = 2;
  return;
 }
 return;
}

/* @@ 0xFFF654BE sub_FFF654BE | 706B | ghidra | callers(0):  */
void sub_FFF654BE(void)
{
 char cVar1;
 int iVar2;
 char *pcVar3;
 char *pcVar4;
 undefined1 *unaff_R7;
 undefined1 local_res0;
 iVar2 = sub_FFF5E27D(&local_res0);
 if (iVar2 == 0) {
  if (DAT_00011a2a == '\0') {
   *unaff_R7 = 0;
   goto LAB_fff65779;
  }
  if (DAT_00011abc == '\0') {
   pcVar3 = &DAT_00011a68;
   pcVar4 = &DAT_00011a2c;
   iVar2 = -1;
   do {
    if (iVar2 == 0) break;
    cVar1 = *pcVar4;
    pcVar4 = pcVar4 + 1;
    *pcVar3 = cVar1;
    pcVar3 = pcVar3 + 1;
    iVar2 = iVar2 + -1;
   } while (cVar1 != '\0');
   DAT_00001a44 = DAT_00001a40;
   DAT_00011a2a = '\0';
   *unaff_R7 = 1;
   goto LAB_fff65779;
  }
  if (DAT_00011abd == '\0') goto LAB_fff65779;
  DAT_00011abb = 1;
 }
 else {
  if (iVar2 != -1) {
   return;
  }
  if (local_res0 == -0x14) {
   *unaff_R7 = 3;
   goto LAB_fff65779;
  }
  DAT_00011a2b = 1;
 }
 *unaff_R7 = 9;
LAB_fff65779:
 sub_FFF5CFDB();
 return;
}

/* @@ 0xFFF65780 sub_FFF65780 | 155B | ghidra | callers(2): sub_FFF699BB, sub_FFF6A2BA */
void sub_FFF65780(char *param_1,undefined4 param_2,char param_3,char param_4,undefined4 param_5)
{
 char cVar1;
 char *pcVar2;
 char *pcVar3;
 int iVar4;
 pcVar2 = &DAT_00011a2c;
 iVar4 = -1;
 pcVar3 = param_1;
 do {
  if (iVar4 == 0) break;
  cVar1 = *pcVar3;
  pcVar3 = pcVar3 + 1;
  *pcVar2 = cVar1;
  pcVar2 = pcVar2 + 1;
  iVar4 = iVar4 + -1;
 } while (cVar1 != '\0');
 pcVar3 = &DAT_00011a68;
 iVar4 = -1;
 do {
  if (iVar4 == 0) break;
  cVar1 = *param_1;
  param_1 = param_1 + 1;
  *pcVar3 = cVar1;
  pcVar3 = pcVar3 + 1;
  iVar4 = iVar4 + -1;
 } while (cVar1 != '\0');
 DAT_00001a44 = param_2;
 DAT_00011ab8 = param_3;
 DAT_00011ab9 = param_4;
 DAT_00001a40 = param_2;
 if (param_4 == '\0') {
  DAT_00011aba = 0;
 }
 else {
  DAT_00011aba = param_5._0_1_;
 }
 DAT_00011a2a = 0;
 DAT_00011abb = 0;
 DAT_00011a2b = 0;
 DAT_00001a80 = 0;
 if ((param_3 == '\0') && (param_4 == '\0')) {
  DAT_00011a29 = 1;
  return;
 }
 DAT_00011a29 = 3;
 return;
}

/* @@ 0xFFF6581B sub_FFF6581B | 33B | ghidra | callers(2): sub_FFF699BB, sub_FFF6A2BA */
int sub_FFF6581B(void)
{
 char cVar1;
 if (DAT_00011a29 == '\0') {
  cVar1 = -(DAT_00011a2b == '\x01');
 }
 else {
  cVar1 = '\x01';
 }
 return (int)cVar1;
}

/* @@ 0xFFF6583C sub_FFF6583C | 21B | ghidra | callers(1): sub_FFF29139 */
void sub_FFF6583C(void)
{
 if (DAT_00011a29 != '\0') {
  DAT_00011abc = 1;
 }
 return;
}

/* @@ 0xFFF65851 sub_FFF65851 | 25B | ghidra | callers(0):  */
void sub_FFF65851(void)
{
 if (DAT_00011abc != '\0') {
  DAT_00011abc = '\0';
  DAT_00011abd = 0;
 }
 return;
}

/* @@ 0xFFF6586A sub_FFF6586A | 21B | ghidra | callers(2): sub_FFF1CC36, sub_FFF29139 */
void sub_FFF6586A(void)
{
 if (DAT_00011abc != '\0') {
  DAT_00011abd = 1;
 }
 return;
}

/* @@ 0xFFF6587F sub_FFF6587F | 25B | ghidra | callers(0):  */
undefined4 sub_FFF6587F(undefined1 *param_1)
{
 char cVar2;
 int iVar1;
 cVar2 = sub_FFF10EC0();
 sub_FFF6596A(cVar2);
 iVar1 = sub_FFF659C9();
 if (iVar1 != 0) {
  *param_1 = 0x10;
 }
 return 2;
}

/* @@ 0xFFF65898 sub_FFF65898 | 138B | ghidra | callers(1): sub_FFF65922 */
void sub_FFF65898(char param_1)
{
 int iVar1;
 byte bVar2;
 undefined **ppuVar3;
 uint uVar4;
 iVar1 = sub_FFF36ED6();
 if (((iVar1 == 0) && ((DAT_0000da85 & 0x10) == 0)) && (DAT_0000d602 == '\0')) {
  ppuVar3 = &PTR_DAT_fff878e4;
  uVar4 = 0;
  do {
   if (**ppuVar3 != '\0') {
    bVar2 = (&DAT_fff878e8)[uVar4 * 8];
    if (bVar2 == 0x33) {
     if (DAT_0000c0d9 == 0x3c) {
      bVar2 = 0x34;
     }
     else if (DAT_0000c0d9 == 0x38) {
      bVar2 = 0x35;
     }
    }
    sub_FFF10FAE(bVar2,'\0',sub_FFF6587F);
    if (param_1 != '\0') {
     sub_FFF05BD0(0x10);
    }
    DAT_0000d5ab = DAT_0000d5ab | 0x10;
    return;
   }
   uVar4 = uVar4 + 1 & 0xff;
   ppuVar3 = ppuVar3 + 2;
  } while (uVar4 < 0x10);
 }
 return;
}

/* @@ 0xFFF65922 sub_FFF65922 | 26B | ghidra | callers(2): sub_FFF0C94B, sub_FFF64DFE */
void sub_FFF65922(char param_1)
{
 char cVar1;
 cVar1 = sub_FFF0C17D();
 if ((cVar1 == '\0') || (cVar1 = sub_FFF0E445(), cVar1 != '\0')) {
  sub_FFF65898(param_1);
 }
 return;
}

/* @@ 0xFFF6593C sub_FFF6593C | 23B | ghidra | callers(7): sub_FFF0C94B, sub_FFF6760A, sub_FFF68976, sub_FFF6A105, sub_FFF6DA93 */
void sub_FFF6593C(uint param_1)
{
 if ((param_1 & 0xff) < 0x10) {
  *(&PTR_DAT_fff878e4)[(param_1 & 0xff) * 2] = 1;
 }
 return;
}

/* @@ 0xFFF65953 sub_FFF65953 | 23B | ghidra | callers(1): sub_FFF6AFB8 */
void sub_FFF65953(uint param_1)
{
 if ((param_1 & 0xff) < 0x10) {
  *(&PTR_DAT_fff878e4)[(param_1 & 0xff) * 2] = 0;
 }
 return;
}

/* @@ 0xFFF6596A sub_FFF6596A | 50B | ghidra | callers(1): sub_FFF6587F */
void sub_FFF6596A(char param_1)
{
 char *pcVar1;
 uint uVar2;
 if ((param_1 == '4') || (param_1 == '5')) {
  param_1 = '3';
 }
 pcVar1 = "2";
 uVar2 = 0;
 do {
  if (param_1 == *pcVar1) {
   *(&PTR_DAT_fff878e4)[uVar2 * 2] = 0;
   return;
  }
  uVar2 = uVar2 + 1 & 0xff;
  pcVar1 = pcVar1 + 8;
 } while (uVar2 < 0x10);
 return;
}

/* @@ 0xFFF6599C sub_FFF6599C | 21B | ghidra | callers(0):  */
void sub_FFF6599C(void)
{
 undefined1 *puVar1;
 int iVar2;
 undefined **ppuVar3;
 iVar2 = 0x10;
 ppuVar3 = &PTR_DAT_fff878e4;
 do {
  puVar1 = *ppuVar3;
  ppuVar3 = ppuVar3 + 2;
  *puVar1 = 0;
  iVar2 = iVar2 + -1;
 } while (iVar2 != 0);
 return;
}

/* @@ 0xFFF659B1 sub_FFF659B1 | 24B | ghidra | callers(1): sub_FFF6637D */
undefined1 sub_FFF659B1(uint param_1)
{
 undefined1 uVar1;
 uVar1 = 0;
 if ((param_1 & 0xff) < 0x10) {
  uVar1 = *(&PTR_DAT_fff878e4)[(param_1 & 0xff) * 2];
 }
 return uVar1;
}

/* @@ 0xFFF659C9 sub_FFF659C9 | 28B | ghidra | callers(1): sub_FFF6587F */
undefined4 sub_FFF659C9(void)
{
 int iVar1;
 undefined **ppuVar2;
 iVar1 = 0x10;
 ppuVar2 = &PTR_DAT_fff878e4;
 do {
  if (**ppuVar2 != '\0') {
   return 1;
  }
  ppuVar2 = ppuVar2 + 2;
  iVar1 = iVar1 + -1;
 } while (iVar1 != 0);
 return 0;
}

/* @@ 0xFFF659E5 sub_FFF659E5 | 4B | ghidra | callers(14): sub_FFF1FD72, sub_FFF38F8E, sub_FFF38FFA, sub_FFF39032, sub_FFF39056 */
undefined1 sub_FFF659E5(void)
{
 undefined1 uVar1;
 uVar1 = sub_FFF79E25();
 return uVar1;
}

/* @@ 0xFFF659E9 sub_FFF659E9 | 353B | ghidra | callers(1): sub_FFF64D38 */
void sub_FFF659E9(void)
{
 undefined1 *puVar1;
 int iVar2;
 _DAT_00001ab8 = 0;
 DAT_00001ad4 = 0;
 DAT_00001acc = 0;
 DAT_00001ad0 = DAT_00001ad0 & 0xcc;
 DAT_00011a22 = 0;
 DAT_00011c1e = 0;
 DAT_00011ad4 = 0;
 DAT_00011ad5 = 0;
 DAT_00011ad6 = 0;
 DAT_00011af0 = 0;
 _DAT_00011ad0 = 0xff;
 DAT_00011ad7 = 0;
 puVar1 = &DAT_00011af4;
 for (iVar2 = 0xbb; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_00001e80;
 for (iVar2 = 0x288; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_00001ad8;
 for (iVar2 = 0xbc; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_00011ad9;
 for (iVar2 = 0x10; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_00011ae9;
 for (iVar2 = 7; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 DAT_00011c38 = 0;
 sub_FFF667A8();
 DAT_00011c14 = 0xff;
 DAT_00011c15 = 0xff;
 DAT_00011c1b = 0;
 DAT_00011c1c = 0;
 DAT_00011c1d = 0;
 DAT_00011c16 = 0;
 DAT_00011c17 = 0;
 DAT_00011c18 = 0;
 DAT_00011c19 = 0;
 DAT_00011c1a = 0;
 _DAT_00001b94 = 0;
 DAT_00001b98 = 0;
 DAT_00001ba6 = 0;
 DAT_00001ba8 = 0;
 DAT_00011be1 = 0;
 DAT_00011c32 = 0;
 DAT_00011c40 = 0;
 _DAT_00011c41 = 0x100;
 DAT_00011c43 = 0;
 DAT_00011af1 = 0;
 DAT_00011af2 = 0;
 DAT_00011af3 = 0;
 DAT_00011c1f = 0;
 DAT_00002108 = 0;
 DAT_00011c37 = 0;
 return;
}

/* @@ 0xFFF65B4A sub_FFF65B4A | 52B | ghidra | callers(1): sub_FFF65DE6 | strings: .wav */
void sub_FFF65B4A(char *param_1,uint param_2,byte *param_3)
{
 char cVar1;
 char *pcVar2;
 char *pcVar3;
 int iVar4;
 char acStack_24 [32];
 sub_FFF64F4E(acStack_24,param_2 & 0xff,param_3);
 pcVar3 = acStack_24;
 iVar4 = -1;
 pcVar2 = param_1;
 do {
  if (iVar4 == 0) break;
  cVar1 = *pcVar2;
  pcVar2 = pcVar2 + 1;
  iVar4 = iVar4 + -1;
 } while (cVar1 != '\0');
 pcVar2 = pcVar2 + -1;
 do {
  if (iVar4 == 0) break;
  cVar1 = *pcVar3;
  pcVar3 = pcVar3 + 1;
  *pcVar2 = cVar1;
  pcVar2 = pcVar2 + 1;
  iVar4 = iVar4 + -1;
 } while (cVar1 != '\0');
 iVar4 = -1;
 do {
  if (iVar4 == 0) break;
  cVar1 = *param_1;
  param_1 = param_1 + 1;
  iVar4 = iVar4 + -1;
 } while (cVar1 != '\0');
 pcVar3 = ".wav";
 pcVar2 = param_1 + -1;
 do {
  if (iVar4 == 0) {
   return;
  }
  cVar1 = *pcVar3;
  pcVar3 = pcVar3 + 1;
  *pcVar2 = cVar1;
  pcVar2 = pcVar2 + 1;
  iVar4 = iVar4 + -1;
 } while (cVar1 != '\0');
 return;
}

/* @@ 0xFFF65B7E sub_FFF65B7E | 424B | ghidra | callers(2): sub_FFF65D26, sub_FFF65EB8 */
void sub_FFF65B7E(char *param_1,undefined1 *param_2)
{
 bool bVar1;
 char cVar2;
 char *pcVar3;
 undefined1 *puVar4;
 char *pcVar5;
 int iVar6;
 char acStack_28 [8];
 char acStack_20 [8];
 char acStack_18 [8];
 char acStack_10 [8];
 pcVar5 = acStack_28;
 if ((DAT_0000d5c5 & 0xf) != 8) {
  for (iVar6 = 8; iVar6 != 0; iVar6 = iVar6 + -1) {
   *param_1 = ' ';
   param_1 = param_1 + 1;
  }
  for (iVar6 = 8; iVar6 != 0; iVar6 = iVar6 + -1) {
   *param_2 = 0x20;
   param_2 = param_2 + 1;
  }
  return;
 }
 if ((DAT_0000da85 & 0x10) != 0) {
  puVar4 = &DAT_0001168c;
  for (iVar6 = 8; iVar6 != 0; iVar6 = iVar6 + -1) {
   *pcVar5 = *puVar4;
   pcVar5 = pcVar5 + 1;
   puVar4 = puVar4 + 1;
  }
  pcVar5 = acStack_20;
  pcVar3 = &DAT_00011694;
  for (iVar6 = 8; iVar6 != 0; iVar6 = iVar6 + -1) {
   *pcVar5 = *pcVar3;
   pcVar5 = pcVar5 + 1;
   pcVar3 = pcVar3 + 1;
  }
  pcVar5 = acStack_18;
  pcVar3 = &DAT_0001169c;
  for (iVar6 = 8; iVar6 != 0; iVar6 = iVar6 + -1) {
   *pcVar5 = *pcVar3;
   pcVar5 = pcVar5 + 1;
   pcVar3 = pcVar3 + 1;
  }
  bVar1 = sub_FFF57AA5(acStack_20);
  if ((bVar1) || (bVar1 = sub_FFF57A78(acStack_20), bVar1)) {
   pcVar5 = acStack_20;
   for (iVar6 = 8; iVar6 != 0; iVar6 = iVar6 + -1) {
    *pcVar5 = ' ';
    pcVar5 = pcVar5 + 1;
   }
  }
  bVar1 = sub_FFF57AA5(acStack_18);
  if ((bVar1) || (bVar1 = sub_FFF57A78(acStack_18), bVar1)) {
   pcVar5 = acStack_18;
   for (iVar6 = 8; iVar6 != 0; iVar6 = iVar6 + -1) {
    *pcVar5 = ' ';
    pcVar5 = pcVar5 + 1;
   }
  }
  pcVar5 = acStack_20;
  for (iVar6 = 8; iVar6 != 0; iVar6 = iVar6 + -1) {
   *param_1 = *pcVar5;
   param_1 = param_1 + 1;
   pcVar5 = pcVar5 + 1;
  }
  bVar1 = sub_FFF57A8A(acStack_28);
  pcVar5 = acStack_28;
  if (bVar1) {
   iVar6 = sub_FFF57A31(acStack_20,acStack_18);
   if (((iVar6 == 0) && (bVar1 = sub_FFF57A9C((int)acStack_18), !bVar1)) &&
    (bVar1 = sub_FFF57A78(acStack_18), !bVar1)) {
    sub_FFF57ACD(param_2,acStack_18);
    return;
   }
   pcVar5 = acStack_28;
   for (iVar6 = 8; iVar6 != 0; iVar6 = iVar6 + -1) {
    *param_2 = *pcVar5;
    param_2 = param_2 + 1;
    pcVar5 = pcVar5 + 1;
   }
   return;
  }
  for (iVar6 = 8; iVar6 != 0; iVar6 = iVar6 + -1) {
   *param_2 = *pcVar5;
   param_2 = param_2 + 1;
   pcVar5 = pcVar5 + 1;
  }
  return;
 }
 if ((((DAT_0000e9e3 & 1) != 0) && (cVar2 = sub_FFF45FCC(), cVar2 != '\0')) &&
  (iVar6 = sub_FFF59E54(&DAT_0000e9f4), iVar6 == 0)) {
  if ((DAT_0000e9e4 & 0x40) == 0) {
   pcVar5 = &DAT_0000ea08;
   for (iVar6 = 8; iVar6 != 0; iVar6 = iVar6 + -1) {
    *param_1 = *pcVar5;
    param_1 = param_1 + 1;
    pcVar5 = pcVar5 + 1;
   }
  }
  else {
   pcVar5 = &DAT_0000ea00;
   for (iVar6 = 8; iVar6 != 0; iVar6 = iVar6 + -1) {
    *param_1 = *pcVar5;
    param_1 = param_1 + 1;
    pcVar5 = pcVar5 + 1;
   }
  }
  puVar4 = &DAT_0000e9f4;
  for (iVar6 = 8; iVar6 != 0; iVar6 = iVar6 + -1) {
   *param_2 = *puVar4;
   param_2 = param_2 + 1;
   puVar4 = puVar4 + 1;
  }
  return;
 }
 if (DAT_0000bf33 == '\0') {
  for (iVar6 = 8; iVar6 != 0; iVar6 = iVar6 + -1) {
   *param_1 = ' ';
   param_1 = param_1 + 1;
  }
  for (iVar6 = 8; iVar6 != 0; iVar6 = iVar6 + -1) {
   *param_2 = 0x20;
   param_2 = param_2 + 1;
  }
  return;
 }
 sub_FFF57B6D(acStack_10,&DAT_0000d5d7);
 if ((DAT_0000d5c6 & 6) == 0) {
  for (iVar6 = 8; iVar6 != 0; iVar6 = iVar6 + -1) {
   *param_1 = ' ';
   param_1 = param_1 + 1;
  }
 }
 else {
  pcVar5 = acStack_10;
  for (iVar6 = 8; iVar6 != 0; iVar6 = iVar6 + -1) {
   *param_1 = *pcVar5;
   param_1 = param_1 + 1;
   pcVar5 = pcVar5 + 1;
  }
 }
 for (iVar6 = 8; iVar6 != 0; iVar6 = iVar6 + -1) {
  *param_2 = 0x20;
  param_2 = param_2 + 1;
 }
 return;
}

/* @@ 0xFFF65D26 sub_FFF65D26 | 192B | ghidra | callers(1): sub_FFF667B6 */
void sub_FFF65D26(char *param_1)
{
 bool bVar3;
 undefined4 uVar1;
 char *pcVar2;
 int iVar4;
 sub_FFF3E934();
 sub_FFF3EA12();
 *param_1 = (DAT_0000da85 & 0x10) != 0;
 param_1[2] = DAT_0000d5c5 & 0xf;
 param_1[3] = (DAT_0000d5c6 & 0x80) != 0;
 if ((DAT_0000d3be & 0x80) == 0) {
  *(undefined4 *)(param_1 + 4) = DAT_0000d5c1;
 }
 else {
  param_1[4] = '\0';
  param_1[5] = '\0';
  param_1[6] = '\0';
  param_1[7] = '\0';
 }
 if (*param_1 == '\0') {
  param_1[1] = '\0';
 }
 else {
  param_1[1] = DAT_0000d5bc;
 }
 bVar3 = sub_FFF54DC9();
 if (bVar3) {
  bVar3 = sub_FFF54E36();
  sub_FFF54DF9(param_1 + 8,bVar3);
  sub_FFF54E12(param_1 + 0xc,bVar3);
  uVar1 = sub_FFF54E2B(bVar3);
  *(undefined4 *)(param_1 + 0x10) = uVar1;
 }
 else {
  pcVar2 = param_1 + 8;
  for (iVar4 = 4; iVar4 != 0; iVar4 = iVar4 + -1) {
   *pcVar2 = -1;
   pcVar2 = pcVar2 + 1;
  }
  pcVar2 = param_1 + 0xc;
  for (iVar4 = 4; iVar4 != 0; iVar4 = iVar4 + -1) {
   *pcVar2 = -1;
   pcVar2 = pcVar2 + 1;
  }
  param_1[0x10] = '\x7f';
  param_1[0x11] = -1;
  param_1[0x12] = -1;
  param_1[0x13] = -1;
 }
 sub_FFF65B7E(param_1 + 0x14,param_1 + 0x1c);
 pcVar2 = param_1 + 0x24;
 for (iVar4 = 4; iVar4 != 0; iVar4 = iVar4 + -1) {
  *pcVar2 = -1;
  pcVar2 = pcVar2 + 1;
 }
 pcVar2 = param_1 + 0x28;
 for (iVar4 = 4; iVar4 != 0; iVar4 = iVar4 + -1) {
  *pcVar2 = -1;
  pcVar2 = pcVar2 + 1;
 }
 param_1[0x2c] = '\x7f';
 param_1[0x2d] = -1;
 param_1[0x2e] = -1;
 param_1[0x2f] = -1;
 return;
}

/* @@ 0xFFF65DE6 sub_FFF65DE6 | 137B | ghidra | callers(1): sub_FFF66F6B | strings: C:\IC-7100\VoiceTx\voicetx1.wav */
void sub_FFF65DE6(char *param_1,int param_2)
{
 char cVar1;
 char **ppcVar2;
 char *pcVar3;
 char *pcVar4;
 undefined **ppuVar5;
 int iVar6;
 char *apcStack_18 [3];
 ppcVar2 = apcStack_18;
 ppuVar5 = &PTR_aCIc7100Voice_3_fff9f23d;
 for (iVar6 = 0xc; iVar6 != 0; iVar6 = iVar6 + -1) {
  *(undefined1 *)ppcVar2 = *(undefined1 *)ppuVar5;
  ppcVar2 = (char **)((int)ppcVar2 + 1);
  ppuVar5 = (undefined **)((int)ppuVar5 + 1);
 }
 apcStack_18[1] = "C:\\IC-7100\\Reply\\reply.wav";
 pcVar3 = param_1;
 for (iVar6 = 0xbb; iVar6 != 0; iVar6 = iVar6 + -1) {
  *pcVar3 = '\0';
  pcVar3 = pcVar3 + 1;
 }
 iVar6 = -1;
 pcVar3 = apcStack_18[*(byte *)(param_2 + 1)];
 pcVar4 = param_1;
 do {
  if (iVar6 == 0) break;
  cVar1 = *pcVar3;
  pcVar3 = pcVar3 + 1;
  *pcVar4 = cVar1;
  pcVar4 = pcVar4 + 1;
  iVar6 = iVar6 + -1;
 } while (cVar1 != '\0');
 if (*(char *)(param_2 + 1) == '\0') {
  sub_FFF65B4A(param_1,0,(byte *)(param_2 + 3));
  sub_FFF62277(param_1 + 0x32,(char *)0x0,(char *)(param_2 + 0xc),(byte *)(param_2 + 3));
 }
 else {
  if (*(char *)(param_2 + 1) == '\x02') {
   pcVar4 = "C:\\IC-7100\\VoiceTx\\voicetx1.wav" + (uint)DAT_00011c46 * 0x20;
   iVar6 = -1;
   pcVar3 = param_1;
   do {
    if (iVar6 == 0) break;
    cVar1 = *pcVar4;
    pcVar4 = pcVar4 + 1;
    *pcVar3 = cVar1;
    pcVar3 = pcVar3 + 1;
    iVar6 = iVar6 + -1;
   } while (cVar1 != '\0');
  }
  sub_FFF621A7((int)(param_1 + 0x32),(byte *)(param_2 + 3));
 }
 param_1[0xb9] = '\0';
 param_1[0xba] = '\0';
 return;
}

/* @@ 0xFFF65E6F sub_FFF65E6F | 82B | ghidra | callers(1): sub_FFF67337 */
void sub_FFF65E6F(int param_1,int param_2)
{
 int iVar1;
 char *pcVar2;
 pcVar2 = (char *)(param_2 + 0xc);
 iVar1 = param_1 + 0x32;
 sub_FFF621B1(iVar1,(int)pcVar2);
 sub_FFF6220F(iVar1,pcVar2);
 sub_FFF62244(iVar1,(int)pcVar2);
 sub_FFF62270(iVar1,(int)pcVar2);
 return;
}

/* @@ 0xFFF65E99 sub_FFF65E99 | 31B | ghidra | callers(1): sub_FFF66F6B */
undefined4 sub_FFF65E99(int *param_1,int param_2,char param_3)
{
 undefined4 uVar1;
 uVar1 = 0;
 if (param_3 == '\0') {
  *param_1 = param_2 + 0x11;
  uVar1 = 8;
  if (DAT_000116a7 != '\0') {
   uVar1 = 9;
  }
 }
 return uVar1;
}

/* @@ 0xFFF65EB8 sub_FFF65EB8 | 68B | ghidra | callers(1): sub_FFF66CAF */
void sub_FFF65EB8(char *param_1,char param_2)
{
 if ((((*param_1 == '\0') && (param_1[2] == '\b')) && ((DAT_0000d5f2 & 0xf) == 8)) &&
  ((param_2 != '\0' && (DAT_0000da13 != '\0')))) {
  sub_FFF3E934();
  sub_FFF3EA12();
  sub_FFF65B7E(param_1 + 0x14,param_1 + 0x1c);
 }
 return;
}

/* @@ 0xFFF65EFC sub_FFF65EFC | 28B | ghidra | callers(1): sub_FFF66CAF */
void sub_FFF65EFC(char *param_1)
{
 char cVar1;
 if (((DAT_0000da85 & 0x10) == 0) && (*param_1 == '\0')) {
  cVar1 = sub_FFF35081();
  param_1[1] = cVar1;
 }
 return;
}

/* @@ 0xFFF65F18 sub_FFF65F18 | 65B | ghidra | callers(1): sub_FFF66CAF */
void sub_FFF65F18(char *param_1)
{
 char cVar3;
 undefined4 *puVar1;
 undefined4 uVar2;
 if ((((*param_1 == '\0') && (param_1[2] == '\b')) && ((DAT_0000d5f2 & 0xf) == 8)) &&
  (cVar3 = sub_FFF4A573(), cVar3 != '\0')) {
  puVar1 = (undefined4 *)sub_FFF4A586();
  *(undefined4 *)(param_1 + 0x24) = *puVar1;
  puVar1 = (undefined4 *)sub_FFF4A58D();
  *(undefined4 *)(param_1 + 0x28) = *puVar1;
  uVar2 = sub_FFF4A594();
  *(undefined4 *)(param_1 + 0x2c) = uVar2;
  sub_FFF4A57C();
 }
 return;
}

/* @@ 0xFFF65F59 sub_FFF65F59 | 76B | ghidra | callers(1): sub_FFF66E20 */
void sub_FFF65F59(char param_1)
{
 if (((param_1 == '\x01') || (param_1 == '\x02')) || (param_1 == '\x03')) {
  DAT_00011ad2 = DAT_00011ad1;
 }
 sub_FFF13E9E(DAT_00011ad2);
 return;
}

/* @@ 0xFFF65F7B sub_FFF65F7B | 9B | ghidra | callers(1): isr_vec_200 */
undefined1 sub_FFF65F7B(void)
{
 return DAT_00011c1b;
}

/* @@ 0xFFF65F84 sub_FFF65F84 | 9B | ghidra | callers(4): sub_FFF6386A, sub_FFF691DF, sub_FFF697B6, sub_FFF6A2BA */
undefined1 sub_FFF65F84(void)
{
 return DAT_00011ad7;
}

/* @@ 0xFFF65F8D sub_FFF65F8D | 41B | ghidra | callers(1): sub_FFF1FDE8 */
void sub_FFF65F8D(void)
{
 DAT_00011ad6 = 1;
 DAT_00011c40 = 0;
 DAT_00011c1b = 0;
 sub_FFF3587F();
 DAT_00001e84 = 0;
 return;
}

/* @@ 0xFFF65FB6 sub_FFF65FB6 | 19B | ghidra | callers(2): sub_FFF66E20, sub_FFF6BEEC */
void sub_FFF65FB6(void)
{
 DAT_00011ad6 = 0;
 DAT_00011af0 = 0;
 return;
}

/* @@ 0xFFF65FC9 sub_FFF65FC9 | 28B | ghidra | callers(2): sub_FFF33C9F, sub_FFF6A2BA */
undefined4 sub_FFF65FC9(void)
{
 undefined4 uVar1;
 if ((DAT_00011ad6 != '\0') || (uVar1 = 0, DAT_00011af0 != '\0')) {
  uVar1 = 1;
 }
 return uVar1;
}

/* @@ 0xFFF65FE5 sub_FFF65FE5 | 19B | ghidra | callers(1): sub_FFF33C9F */
void sub_FFF65FE5(int *param_1,int *param_2,int param_3)
{
 *param_1 = param_3 << 4;
 *param_2 = DAT_00001e84 * 0xa0;
 return;
}

