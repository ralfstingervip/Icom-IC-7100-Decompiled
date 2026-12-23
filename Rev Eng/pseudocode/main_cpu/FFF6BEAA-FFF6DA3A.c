/* @@ 0xFFF6BEAA sub_FFF6BEAA | 33B | ghidra | callers(4): sub_FFF1E125, sub_FFF1FE36, sub_FFF33C9F, sub_FFF6BEEC */
undefined4 sub_FFF6BEAA(void)
{
 undefined4 uVar1;
 uVar1 = 0;
 if ((DAT_00001ab9 == '\x01') && ((DAT_0000c0d9 == 0x38 || (DAT_0000c0d9 == 0x3c)))) {
  uVar1 = 1;
 }
 return uVar1;
}

/* @@ 0xFFF6BECB sub_FFF6BECB | 33B | ghidra | callers(2): sub_FFF1E125, sub_FFF6BEEC */
undefined4 sub_FFF6BECB(void)
{
 undefined4 uVar1;
 uVar1 = 0;
 if (((DAT_0000c0d9 == 0x38) || (DAT_0000c0d9 == 0x3c)) && (DAT_00011cb6 != '\0')) {
  uVar1 = 1;
 }
 return uVar1;
}

/* @@ 0xFFF6BEEC sub_FFF6BEEC | 37B | ghidra | callers(3): sub_FFF1FE8E, sub_FFF4184B, sub_FFF6B1BC */
void sub_FFF6BEEC(void)
{
 int iVar1;
 if (DAT_0000c0d9 == 0x36) {
  sub_FFF660C9();
  return;
 }
 iVar1 = sub_FFF6BEAA();
 if (iVar1 != 0) {
  sub_FFF661B5();
  return;
 }
 iVar1 = sub_FFF6BECB();
 if (iVar1 == 0) {
  return;
 }
 sub_FFF65FB6();
 return;
}

/* @@ 0xFFF6BF11 sub_FFF6BF11 | 32B | ghidra | callers(1): sub_FFF33C9F */
void sub_FFF6BF11(int *param_1,undefined4 *param_2,uint param_3)
{
 uint uVar1;
 uVar1 = DAT_000021a4;
 if (param_3 / 1000 < DAT_000021a4) {
  uVar1 = param_3 / 1000;
 }
 *param_1 = uVar1 * 16000;
 *param_2 = 0;
 return;
}

/* @@ 0xFFF6BF31 sub_FFF6BF31 | 24B | ghidra | callers(2): sub_FFF33A74, sub_FFF33C9F */
void sub_FFF6BF31(undefined4 *param_1,uint *param_2)
{
 undefined *puVar1;
 uint uVar2;
 puVar1 = (undefined *)*param_1;
 if (puVar1 < &DAT_00003e80) {
  uVar2 = *param_2;
  *param_1 = &DAT_00003e80;
  uVar2 = uVar2 * 16000;
  if (puVar1 != (undefined *)0x0) {
   uVar2 = uVar2 / (uint)puVar1;
  }
  *param_2 = uVar2;
 }
 return;
}

/* @@ 0xFFF6BF49 sub_FFF6BF49 | 10B | ghidra | callers(0):  */
void sub_FFF6BF49(void)
{
 DAT_00011cb7 = 0;
 return;
}

/* @@ 0xFFF6BF53 sub_FFF6BF53 | 9B | ghidra | callers(0):  */
undefined1 sub_FFF6BF53(void)
{
 return DAT_00011cb7;
}

/* @@ 0xFFF6BF5C sub_FFF6BF5C | 23B | ghidra | callers(1): sub_FFF1FDE8 */
void sub_FFF6BF5C(void)
{
 sub_FFF661B5();
 DAT_00011cb6 = 1;
 DAT_00011cb7 = 1;
 return;
}

/* @@ 0xFFF6BF73 sub_FFF6BF73 | 7B | ghidra | callers(1): sub_FFF63319 */
undefined1 * sub_FFF6BF73(void)
{
 return &DAT_000022cc;
}

/* @@ 0xFFF6BF7A sub_FFF6BF7A | 7B | ghidra | callers(1): sub_FFF634B1 */
undefined1 * sub_FFF6BF7A(void)
{
 return &DAT_000022e1;
}

/* @@ 0xFFF6BF81 sub_FFF6BF81 | 55B | ghidra | callers(4): sub_FFF6D10D, sub_FFF6D3AB, sub_FFF6E47C, sub_FFF6E71A | strings: ,.;.;, */
void sub_FFF6BF81(undefined1 *param_1,uint param_2,byte param_3)
{
 undefined1 *puVar1;
 undefined1 *puVar2;
 int iVar3;
 uint uVar4;
 undefined1 auStack_14 [8];
 puVar1 = auStack_14;
 puVar2 = &DAT_fff9f527;
 for (iVar3 = 6; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = puVar2 + 1;
 }
 uVar4 = param_2 & 0xff;
 if (2 < uVar4) {
  uVar4 = 2;
 }
 if (2 < param_3) {
  param_3 = 2;
 }
 *param_1 = auStack_14[uVar4 * 2];
 param_1[1] = auStack_14[uVar4 * 2 + 1];
 param_1[2] = param_3;
 return;
}

/* @@ 0xFFF6BFB8 sub_FFF6BFB8 | 54B | ghidra | callers(8): sub_FFF6C14A, sub_FFF6C1AA, sub_FFF6C1B5, sub_FFF6C42E, sub_FFF6C43E */
uint sub_FFF6BFB8(undefined1 *param_1,char param_2,int param_3)
{
 char cVar1;
 undefined1 *puVar2;
 uint uVar3;
 uint uVar4;
 int iVar5;
 undefined4 *puVar6;
 uVar3 = 0;
 while( true ) {
  iVar5 = (uVar3 & 0xff) * 8;
  cVar1 = *(char *)(param_3 + 5 + iVar5);
  if (param_2 == cVar1) {
   puVar6 = (undefined4 *)(param_3 + iVar5);
   puVar2 = (undefined1 *)*puVar6;
   uVar3 = (uint)*(byte *)(puVar6 + 1);
   for (uVar4 = uVar3; uVar4 != 0; uVar4 = uVar4 - 1) {
    *param_1 = *puVar2;
    param_1 = param_1 + 1;
    puVar2 = puVar2 + 1;
   }
   return uVar3;
  }
  if (cVar1 == -1) break;
  uVar3 = (uVar3 & 0xff) + 1;
 }
 return 0;
}

/* @@ 0xFFF6BFEE sub_FFF6BFEE | 82B | ghidra | callers(4): sub_FFF6C040, sub_FFF6C08A, sub_FFF6C663, sub_FFF6C83B */
uint sub_FFF6BFEE(char *param_1,uint param_2,char param_3,char param_4)
{
 uint uVar1;
 char *pcVar2;
 char *pcVar3;
 uint uVar4;
 int iVar5;
 char local_18 [4];
 char acStack_14 [8];
 uVar1 = 0;
 if ((param_2 != 0) || (param_4 == '\x01')) {
  sub_FFF1B4B4(local_18,param_2);
  uVar1 = 0;
  do {
   pcVar3 = local_18 + uVar1;
   if (*pcVar3 != ' ') break;
   uVar1 = uVar1 + 1 & 0xff;
   pcVar3 = local_18 + uVar1;
  } while (uVar1 < 3);
  uVar1 = 4 - uVar1 & 0xff;
  pcVar2 = param_1;
  for (uVar4 = uVar1; uVar4 != 0; uVar4 = uVar4 - 1) {
   *pcVar2 = *pcVar3;
   pcVar2 = pcVar2 + 1;
   pcVar3 = pcVar3 + 1;
  }
  pcVar3 = param_1 + uVar1;
  *pcVar3 = param_3;
  pcVar2 = acStack_14;
  for (iVar5 = 6; pcVar3 = pcVar3 + 1, iVar5 != 0; iVar5 = iVar5 + -1) {
   *pcVar3 = *pcVar2;
   pcVar2 = pcVar2 + 1;
  }
  uVar1 = uVar1 + 7;
 }
 return uVar1 & 0xff;
}

/* @@ 0xFFF6C040 sub_FFF6C040 | 74B | ghidra | callers(2): sub_FFF6C663, sub_FFF6C83B */
uint sub_FFF6C040(char *param_1,byte *param_2,char param_3)
{
 byte bVar1;
 uint uVar2;
 uint uVar3;
 uVar2 = (uint)*param_2;
 uVar3 = 0;
 if (uVar2 != 0xff) {
  bVar1 = param_2[3];
  if (bVar1 == 0x53) {
   *param_1 = '-';
   uVar2 = (uint)*param_2;
   param_1 = param_1 + 1;
  }
  uVar3 = sub_FFF6BFEE(param_1,(((uint)*(ushort *)(param_2 + 1) * 1000) / 6 + 5) / 10 +
                uVar2 * 1000000,param_3,'\x01');
  uVar3 = (bVar1 == 0x53) + uVar3;
 }
 return uVar3 & 0xff;
}

/* @@ 0xFFF6C08A sub_FFF6C08A | 74B | ghidra | callers(2): sub_FFF6C663, sub_FFF6C83B */
uint sub_FFF6C08A(char *param_1,byte *param_2,char param_3)
{
 byte bVar1;
 uint uVar2;
 uint uVar3;
 uVar2 = (uint)*param_2;
 uVar3 = 0;
 if (uVar2 != 0xff) {
  bVar1 = param_2[3];
  if (bVar1 == 0x57) {
   *param_1 = '-';
   uVar2 = (uint)*param_2;
   param_1 = param_1 + 1;
  }
  uVar3 = sub_FFF6BFEE(param_1,(((uint)*(ushort *)(param_2 + 1) * 1000) / 6 + 5) / 10 +
                uVar2 * 1000000,param_3,'\x01');
  uVar3 = (bVar1 == 0x57) + uVar3;
 }
 return uVar3 & 0xff;
}

/* @@ 0xFFF6C0D4 sub_FFF6C0D4 | 118B | ghidra | callers(2): sub_FFF6C663, sub_FFF6C83B */
uint sub_FFF6C0D4(char *param_1,uint param_2,char param_3)
{
 undefined *puVar1;
 char *pcVar2;
 char *pcVar3;
 uint uVar4;
 uint uVar5;
 bool bVar6;
 byte abStack_20 [4];
 char local_1c [7];
 char local_15;
 uVar5 = 0;
 if (param_2 != 0x7fffffff) {
  bVar6 = (int)param_2 < 0;
  if (bVar6) {
   *param_1 = '-';
   param_2 = -param_2;
   param_1 = param_1 + 1;
  }
  puVar1 = sub_FFF4A8FB(param_2);
  sub_FFF1AA0A((int)abStack_20,(uint)puVar1,4);
  sub_FFF1ACD2(local_1c,abStack_20,4);
  uVar5 = 0;
  pcVar2 = local_1c;
  do {
   if (*pcVar2 != '0') break;
   uVar5 = uVar5 + 1 & 0xff;
   pcVar2 = pcVar2 + 1;
  } while (uVar5 < 6);
  pcVar3 = local_1c + uVar5;
  pcVar2 = param_1;
  for (uVar4 = 7 - uVar5; uVar4 != 0; uVar4 = uVar4 - 1) {
   *pcVar2 = *pcVar3;
   pcVar2 = pcVar2 + 1;
   pcVar3 = pcVar3 + 1;
  }
  param_1[7 - uVar5 & 0xff] = param_3;
  (param_1 + (7 - uVar5 & 0xff))[1] = local_15;
  uVar5 = (bVar6 - uVar5) + 9;
 }
 return uVar5 & 0xff;
}

/* @@ 0xFFF6C14A sub_FFF6C14A | 11B | ghidra | callers(1): sub_FFF6C83B */
uint sub_FFF6C14A(undefined1 *param_1,char param_2)
{
 uint uVar1;
 uVar1 = sub_FFF6BFB8(param_1,param_2,-0x78688);
 return uVar1;
}

/* @@ 0xFFF6C155 sub_FFF6C155 | 85B | ghidra | callers(1): sub_FFF6C83B */
char sub_FFF6C155(char *param_1,byte param_2)
{
 uint uVar1;
 char cVar2;
 uVar1 = (uint)param_2;
 cVar2 = '\0';
 if (uVar1 < 0x65) {
  cVar2 = uVar1 / 100 != 0;
  if ((bool)cVar2) {
   *param_1 = (char)(uVar1 / 100) + '0';
   param_1 = param_1 + 1;
  }
  if (uVar1 / 10 != 0) {
   *param_1 = (char)((uVar1 % 100) / 10) + '0';
   cVar2 = cVar2 + '\x01';
   param_1 = param_1 + 1;
  }
  *param_1 = param_2 % 10 + 0x30;
  param_1[1] = '%';
  cVar2 = cVar2 + '\x02';
 }
 return cVar2;
}

/* @@ 0xFFF6C1AA sub_FFF6C1AA | 11B | ghidra | callers(1): sub_FFF6C83B */
uint sub_FFF6C1AA(undefined1 *param_1,char param_2)
{
 uint uVar1;
 uVar1 = sub_FFF6BFB8(param_1,param_2,-0x78610);
 return uVar1;
}

/* @@ 0xFFF6C1B5 sub_FFF6C1B5 | 11B | ghidra | callers(1): sub_FFF6C663 */
uint sub_FFF6C1B5(undefined1 *param_1,char param_2)
{
 uint uVar1;
 uVar1 = sub_FFF6BFB8(param_1,param_2,-0x78588);
 return uVar1;
}

/* @@ 0xFFF6C1C0 sub_FFF6C1C0 | 69B | ghidra | callers(3): sub_FFF6C232, sub_FFF6C663, sub_FFF6C83B */
uint sub_FFF6C1C0(char *param_1,char *param_2,uint param_3)
{
 char cVar1;
 char *pcVar2;
 int iVar3;
 uint uVar4;
 uVar4 = param_3 & 0xff;
 for (pcVar2 = param_2 + (uVar4 - 1);
   (uVar4 = uVar4 & 0xff, uVar4 != 0 &&
   (((cVar1 = *pcVar2, cVar1 == ' ' || (cVar1 == ',')) || (cVar1 == ';')))); pcVar2 = pcVar2 + -1
   ) {
  uVar4 = uVar4 - 1;
 }
 for (iVar3 = 0; iVar3 < (int)uVar4; iVar3 = iVar3 + 1) {
  cVar1 = *param_2;
  if ((cVar1 == ',') || (cVar1 == ';')) {
   *param_1 = ' ';
  }
  else {
   *param_1 = cVar1;
  }
  param_1 = param_1 + 1;
  param_2 = param_2 + 1;
 }
 return uVar4;
}

/* @@ 0xFFF6C205 sub_FFF6C205 | 45B | ghidra | callers(1): sub_FFF6C232 */
void sub_FFF6C205(byte *param_1,byte *param_2,uint param_3)
{
 byte bVar1;
 int iVar2;
 for (iVar2 = 0; iVar2 < (int)(param_3 & 0xff); iVar2 = iVar2 + 1) {
  bVar1 = *param_2;
  if ((bVar1 < 0x20) || ((0x7e < bVar1 && ((bVar1 < 0xa1 || (0xdf < bVar1)))))) {
   *param_1 = 0x5f;
  }
  else {
   *param_1 = bVar1;
  }
  param_1 = param_1 + 1;
  param_2 = param_2 + 1;
 }
 return;
}

/* @@ 0xFFF6C232 sub_FFF6C232 | 25B | ghidra | callers(1): sub_FFF6C663 */
uint sub_FFF6C232(byte *param_1,char *param_2,uint param_3)
{
 uint uVar1;
 uVar1 = sub_FFF6C1C0((char *)param_1,param_2,param_3 & 0xff);
 sub_FFF6C205(param_1,param_1,uVar1);
 return uVar1;
}

/* @@ 0xFFF6C24B sub_FFF6C24B | 126B | ghidra | callers(1): sub_FFF6C319 */
undefined4 sub_FFF6C24B(int param_1,byte *param_2,byte param_3)
{
 byte bVar1;
 undefined4 uVar2;
 byte *pbVar3;
 undefined1 *puVar4;
 int iVar5;
 byte abStack_20 [16];
 pbVar3 = abStack_20;
 uVar2 = 0;
 if (((*param_2 < 0x32) && (param_2[1] < 0x13)) && (param_2[2] < 0x9a)) {
  puVar4 = &DAT_fff9f52d;
  for (iVar5 = 0xf; iVar5 != 0; iVar5 = iVar5 + -1) {
   *pbVar3 = *puVar4;
   pbVar3 = pbVar3 + 1;
   puVar4 = puVar4 + 1;
  }
  iVar5 = (uint)(byte)((2 < param_3) * '\x02' + (2 >= param_3) * param_3) * 5;
  bVar1 = abStack_20[iVar5 + 2];
  *(undefined2 *)((uint)bVar1 + param_1) = 0x3230;
  sub_FFF1ACD2((char *)((undefined2 *)((uint)bVar1 + param_1) + 1),param_2 + 2,1);
  sub_FFF1ACD2((char *)(param_1 + (uint)abStack_20[iVar5 + 1]),param_2 + 1,1);
  sub_FFF1ACD2((char *)(param_1 + (uint)abStack_20[iVar5]),param_2,1);
  *(undefined1 *)(param_1 + (uint)abStack_20[iVar5 + 3]) = 0x2f;
  uVar2 = 10;
  *(undefined1 *)(param_1 + (uint)abStack_20[iVar5 + 4]) = 0x2f;
 }
 return uVar2;
}

/* @@ 0xFFF6C2C9 sub_FFF6C2C9 | 80B | ghidra | callers(2): sub_FFF6C319, sub_FFF6C3CA */
undefined4 sub_FFF6C2C9(int param_1,byte *param_2)
{
 bool bVar1;
 undefined4 uVar2;
 int iVar3;
 byte *pbVar4;
 uint uVar5;
 int iVar6;
 uVar2 = 0;
 bVar1 = false;
 iVar3 = 3;
 pbVar4 = param_2;
 do {
  if (*pbVar4 == 0x99) {
   bVar1 = true;
  }
  pbVar4 = pbVar4 + 1;
  iVar3 = iVar3 + -1;
 } while (iVar3 != 0);
 if (!bVar1) {
  uVar5 = 0;
  iVar3 = 0;
  iVar6 = 3;
  do {
   sub_FFF1ACD2((char *)(param_1 + (uVar5 & 0xff)),param_2,1);
   uVar5 = (uVar5 & 0xff) + 2;
   if (iVar3 != 2) {
    *(undefined1 *)(param_1 + (uVar5 & 0xff)) = 0x3a;
    uVar5 = (uVar5 & 0xff) + 1;
   }
   iVar3 = iVar3 + 1;
   param_2 = param_2 + 1;
   uVar2 = 8;
   iVar6 = iVar6 + -1;
  } while (iVar6 != 0);
 }
 return uVar2;
}

/* @@ 0xFFF6C319 sub_FFF6C319 | 177B | ghidra | callers(2): sub_FFF6C663, sub_FFF6C83B */
uint sub_FFF6C319(undefined1 *param_1,byte *param_2,byte *param_3,undefined2 param_4,
        undefined4 param_5)
{
 byte *pbVar1;
 int iVar2;
 undefined1 *puVar3;
 byte *pbVar4;
 undefined1 *puVar5;
 int iVar6;
 int iVar7;
 uint uVar8;
 undefined2 in_stack_ffffffc6;
 byte local_38 [4];
 byte abStack_34 [4];
 byte abStack_30 [4];
 undefined1 auStack_2c [12];
 undefined1 auStack_20 [8];
 pbVar1 = local_38;
 uVar8 = 0;
 if (((*param_2 < 0x32) && (param_2[1] < 0x13)) && (param_2[2] < 0x9a)) {
  pbVar4 = param_2;
  for (iVar6 = 3; iVar6 != 0; iVar6 = iVar6 + -1) {
   *pbVar1 = *pbVar4;
   pbVar1 = pbVar1 + 1;
   pbVar4 = pbVar4 + 1;
  }
 }
 else {
  local_38[0] = 1;
  local_38[1] = 2;
  local_38[2] = 0;
 }
 sub_FFF5CBFC(abStack_30,abStack_34,local_38,param_3,CONCAT22(param_4,in_stack_ffffffc6));
 if (((0x31 < *param_2) || (0x12 < param_2[1])) || (0x99 < param_2[2])) {
  pbVar1 = abStack_30;
  for (iVar6 = 3; iVar6 != 0; iVar6 = iVar6 + -1) {
   *pbVar1 = *param_2;
   pbVar1 = pbVar1 + 1;
   param_2 = param_2 + 1;
  }
 }
 iVar6 = sub_FFF6C24B((int)auStack_2c,abStack_30,param_5._0_1_);
 iVar2 = sub_FFF6C2C9((int)auStack_20,abStack_34);
 if (iVar2 != 0) {
  puVar5 = auStack_2c;
  puVar3 = param_1;
  for (iVar7 = iVar6; iVar7 != 0; iVar7 = iVar7 + -1) {
   *puVar3 = *puVar5;
   puVar3 = puVar3 + 1;
   puVar5 = puVar5 + 1;
  }
  if (iVar6 != 0) {
   param_1[iVar6] = 0x20;
   param_1 = param_1 + iVar6 + 1;
  }
  puVar3 = auStack_20;
  for (iVar7 = iVar2; iVar7 != 0; iVar7 = iVar7 + -1) {
   *param_1 = *puVar3;
   param_1 = param_1 + 1;
   puVar3 = puVar3 + 1;
  }
  uVar8 = (uint)(iVar6 != 0) + iVar6 + iVar2;
 }
 return uVar8 & 0xff;
}

/* @@ 0xFFF6C3CA sub_FFF6C3CA | 100B | ghidra | callers(1): sub_FFF6C663 */
undefined4 sub_FFF6C3CA(int param_1,int param_2,undefined2 param_3)
{
 undefined4 uVar1;
 undefined2 in_stack_ffffffea;
 byte local_14 [4];
 byte local_10;
 undefined1 local_f;
 byte local_e;
 byte abStack_c [4];
 byte abStack_8 [4];
 uVar1 = 0;
 if ((*(char *)(param_2 + 1) != -1) && (*(char *)(param_2 + 2) != -1)) {
  local_14[0] = 1;
  local_14[1] = 2;
  local_14[2] = 0;
  local_10 = *(byte *)(param_2 + 1);
  local_f = *(undefined1 *)(param_2 + 2);
  local_e = *(byte *)(param_2 + 3);
  if ((9 < (local_e & 0xf)) || (5 < (uint)((int)(uint)local_e >> 4))) {
   local_e = 0;
  }
  sub_FFF5CBFC(abStack_8,abStack_c,local_14,&local_10,CONCAT22(param_3,in_stack_ffffffea));
  uVar1 = sub_FFF6C2C9(param_1,abStack_c);
 }
 return uVar1;
}

/* @@ 0xFFF6C42E sub_FFF6C42E | 16B | ghidra | callers(1): sub_FFF6C83B */
uint sub_FFF6C42E(undefined1 *param_1,char param_2)
{
 uint uVar1;
 uVar1 = sub_FFF6BFB8(param_1,param_2 != '\0',-0x78570);
 return uVar1;
}

/* @@ 0xFFF6C43E sub_FFF6C43E | 33B | ghidra | callers(1): sub_FFF6C663 */
uint sub_FFF6C43E(undefined1 *param_1)
{
 uint uVar1;
 byte bVar2;
 byte bVar3;
 byte in_stack_00000004;
 bVar2 = 0;
 if ((in_stack_00000004 & 0x40) == 0) {
  bVar3 = in_stack_00000004 & 7;
  if ((bVar3 == 1) || (bVar3 == 2)) {
   bVar2 = bVar3;
  }
 }
 else {
  bVar2 = 3;
 }
 uVar1 = sub_FFF6BFB8(param_1,bVar2,-0x78558);
 return uVar1;
}

/* @@ 0xFFF6C45F sub_FFF6C45F | 15B | ghidra | callers(1): sub_FFF6C663 */
bool sub_FFF6C45F(undefined1 *param_1,char param_2)
{
 if (param_2 == '\x01') {
  *param_1 = 0x2a;
 }
 return param_2 == '\x01';
}

/* @@ 0xFFF6C46E sub_FFF6C46E | 15B | ghidra | callers(1): sub_FFF6C663 */
bool sub_FFF6C46E(undefined1 *param_1,char param_2)
{
 if (param_2 == '\x01') {
  *param_1 = 0x2a;
 }
 return param_2 == '\x01';
}

/* @@ 0xFFF6C47D sub_FFF6C47D | 77B | ghidra | callers(1): sub_FFF6C663 */
uint sub_FFF6C47D(char *param_1,uint param_2)
{
 uint uVar1;
 char *pcVar2;
 int iVar3;
 byte abStack_10 [4];
 char acStack_c [4];
 uVar1 = 0;
 if ((param_2 & 0xffff) < 0x168) {
  sub_FFF1A9E2(abStack_10,param_2 & 0xffff);
  sub_FFF1ACD2(acStack_c,abStack_10,2);
  pcVar2 = acStack_c;
  uVar1 = 1;
  do {
   pcVar2 = pcVar2 + 1;
   if (*pcVar2 != '0') break;
   uVar1 = uVar1 + 1 & 0xff;
  } while (uVar1 < 3);
  pcVar2 = acStack_c + uVar1;
  for (iVar3 = 4 - uVar1; iVar3 != 0; iVar3 = iVar3 + -1) {
   *param_1 = *pcVar2;
   param_1 = param_1 + 1;
   pcVar2 = pcVar2 + 1;
  }
  uVar1 = 4 - uVar1;
 }
 return uVar1 & 0xff;
}

/* @@ 0xFFF6C4CA sub_FFF6C4CA | 105B | ghidra | callers(1): sub_FFF6C663 */
uint sub_FFF6C4CA(char *param_1,uint param_2,char param_3)
{
 uint uVar1;
 char *pcVar2;
 char *pcVar3;
 uint uVar4;
 byte abStack_18 [4];
 char local_14 [5];
 char local_f;
 uVar4 = 0;
 if ((undefined *)(param_2 & 0xffff) < &DAT_00002710) {
  uVar4 = sub_FFF1B592(param_2 & 0xffff,0xffff,'\x01','\0');
  sub_FFF1AA0A((int)abStack_18,uVar4,3);
  sub_FFF1ACD2(local_14,abStack_18,3);
  uVar4 = 0;
  pcVar2 = local_14;
  do {
   if (*pcVar2 != '0') break;
   uVar4 = uVar4 + 1 & 0xff;
   pcVar2 = pcVar2 + 1;
  } while (uVar4 < 4);
  pcVar3 = local_14 + uVar4;
  uVar1 = 5 - uVar4 & 0xff;
  pcVar2 = param_1;
  for (uVar4 = uVar1; uVar4 != 0; uVar4 = uVar4 - 1) {
   *pcVar2 = *pcVar3;
   pcVar2 = pcVar2 + 1;
   pcVar3 = pcVar3 + 1;
  }
  param_1[uVar1] = param_3;
  uVar4 = uVar1 + 2;
  (param_1 + uVar1)[1] = local_f;
 }
 return uVar4 & 0xff;
}

/* @@ 0xFFF6C533 sub_FFF6C533 | 46B | ghidra | callers(1): sub_FFF6C561 */
undefined * sub_FFF6C533(char *param_1)
{
 uint uVar1;
 undefined *puVar2;
 uVar1 = (uint)(byte)param_1[1];
 puVar2 = (undefined *)0x0;
 if ((0x20 < uVar1) && (uVar1 < 0x7f)) {
  puVar2 = (&PTR_aSheriff_fff83da0)[(uVar1 - 0x21) * 3 + (uint)(*param_1 != '/') * 0x11a];
 }
 return puVar2;
}

/* @@ 0xFFF6C561 sub_FFF6C561 | 109B | ghidra | callers(1): sub_FFF6C663 */
uint sub_FFF6C561(char *param_1,char *param_2)
{
 char cVar1;
 char *pcVar2;
 char *pcVar3;
 int iVar4;
 uint uVar5;
 uint uVar6;
 uVar6 = 0;
 if (((*param_2 != -1) && (param_2[1] != -1)) &&
  (pcVar2 = sub_FFF6C533(param_2), pcVar2 != (char *)0x0)) {
  iVar4 = -1;
  pcVar3 = pcVar2;
  do {
   if (iVar4 == 0) break;
   cVar1 = *pcVar3;
   pcVar3 = pcVar3 + 1;
   iVar4 = iVar4 + -1;
  } while (cVar1 != '\0');
  uVar6 = -iVar4 - 2U & 0xff;
  if (uVar6 == 0) {
   *param_1 = *param_2;
   param_1[1] = param_2[1];
   uVar6 = 2;
  }
  else {
   pcVar3 = param_1;
   for (uVar5 = uVar6; uVar5 != 0; uVar5 = uVar5 - 1) {
    *pcVar3 = *pcVar2;
    pcVar3 = pcVar3 + 1;
    pcVar2 = pcVar2 + 1;
   }
   if ((*param_2 != '\\') && (*param_2 != '/')) {
    pcVar2 = param_1 + uVar6;
    *pcVar2 = ' ';
    pcVar2[1] = '(';
    pcVar2[2] = *param_2;
    pcVar2[3] = ')';
    uVar6 = uVar6 + 4;
   }
  }
 }
 return uVar6 & 0xff;
}

/* @@ 0xFFF6C5CE sub_FFF6C5CE | 11B | ghidra | callers(1): sub_FFF6C663 */
uint sub_FFF6C5CE(undefined1 *param_1,char param_2)
{
 uint uVar1;
 uVar1 = sub_FFF6BFB8(param_1,param_2,-0x78538);
 return uVar1;
}

/* @@ 0xFFF6C5D9 sub_FFF6C5D9 | 70B | ghidra | callers(2): sub_FFF6D3AB, sub_FFF6D59D */
uint sub_FFF6C5D9(undefined1 *param_1,undefined1 param_2)
{
 uint uVar1;
 undefined1 *puVar2;
 int iVar3;
 int iVar4;
 iVar3 = 0;
 iVar4 = 0;
 do {
  uVar1 = sub_FFF6BFB8(param_1,(char)iVar4,-0x783e0);
  puVar2 = param_1 + uVar1;
  iVar4 = iVar4 + 1;
  param_1 = puVar2 + 1;
  *puVar2 = param_2;
  iVar3 = iVar3 + uVar1 + 1;
 } while (iVar4 < 0x14);
 uVar1 = sub_FFF6BFB8(param_1,'\x14',-0x783e0);
 *(undefined2 *)(param_1 + uVar1) = 0xd0a;
 return iVar3 + uVar1 + 2 & 0xff;
}

/* @@ 0xFFF6C61F sub_FFF6C61F | 68B | ghidra | callers(2): sub_FFF6E71A, sub_FFF6E90C */
uint sub_FFF6C61F(undefined1 *param_1,undefined1 param_2)
{
 uint uVar1;
 undefined1 *puVar2;
 int iVar3;
 int iVar4;
 iVar3 = 0;
 iVar4 = 0;
 do {
  uVar1 = sub_FFF6BFB8(param_1,(char)iVar4,-0x78330);
  puVar2 = param_1 + uVar1;
  iVar4 = iVar4 + 1;
  param_1 = puVar2 + 1;
  *puVar2 = param_2;
  iVar3 = iVar3 + uVar1 + 1;
 } while (iVar4 < 0xe);
 uVar1 = sub_FFF6BFB8(param_1,'\x0e',-0x78330);
 *(undefined2 *)(param_1 + uVar1) = 0xd0a;
 return iVar3 + uVar1 + 2 & 0xff;
}

/* @@ 0xFFF6C663 sub_FFF6C663 | 472B | ghidra | callers(1): sub_FFF6D59D */
uint sub_FFF6C663(char *param_1,byte *param_2,byte *param_3)
{
 uint uVar1;
 int iVar2;
 uint uVar3;
 uint uVar4;
 uint uVar5;
 uint uVar6;
 uint uVar7;
 uint uVar8;
 int iVar9;
 bool bVar19;
 bool bVar20;
 uint uVar10;
 uint uVar11;
 uint uVar12;
 int iVar13;
 uint uVar14;
 uint uVar15;
 uint uVar16;
 int iVar17;
 uint uVar18;
 byte *pbVar21;
 byte *pbVar22;
 uint uVar23;
 uVar1 = sub_FFF6BFEE(param_1,*(uint *)(param_2 + 0x25),param_3[1],'\0');
 pbVar21 = (byte *)(param_1 + uVar1);
 pbVar22 = pbVar21 + 1;
 *pbVar21 = *param_3;
 iVar2 = sub_FFF6C1B5(pbVar22,(*param_2 & 0x80) != 0);
 pbVar22 = pbVar22 + iVar2;
 pbVar21 = pbVar22 + 1;
 *pbVar22 = *param_3;
 uVar3 = sub_FFF6C1C0((char *)pbVar21,(char *)(param_2 + 1),8);
 pbVar21 = pbVar21 + uVar3;
 pbVar22 = pbVar21 + 1;
 *pbVar21 = *param_3;
 uVar4 = sub_FFF6C1C0((char *)pbVar22,(char *)(param_2 + 9),4);
 pbVar22 = pbVar22 + uVar4;
 pbVar21 = pbVar22 + 1;
 *pbVar22 = *param_3;
 uVar5 = sub_FFF6C1C0((char *)pbVar21,(char *)(param_2 + 0x1d),8);
 pbVar21 = pbVar21 + uVar5;
 pbVar22 = pbVar21 + 1;
 *pbVar21 = *param_3;
 uVar6 = sub_FFF6C1C0((char *)pbVar22,(char *)(param_2 + 0xd),8);
 pbVar22 = pbVar22 + uVar6;
 pbVar21 = pbVar22 + 1;
 *pbVar22 = *param_3;
 uVar7 = sub_FFF6C1C0((char *)pbVar21,(char *)(param_2 + 0x15),8);
 pbVar21 = pbVar21 + uVar7;
 pbVar22 = pbVar21 + 1;
 *pbVar21 = *param_3;
 uVar23 = 0xfff6c707;
 uVar8 = sub_FFF6C232(pbVar22,(char *)(param_2 + 0x2f),0x14);
 pbVar22 = pbVar22 + uVar8;
 pbVar21 = pbVar22 + 1;
 *pbVar22 = *param_3;
 uVar23 = uVar23 & 0xffffff;
 iVar9 = sub_FFF6C43E(pbVar21);
 pbVar21 = pbVar21 + iVar9;
 pbVar22 = pbVar21 + 1;
 *pbVar21 = *param_3;
 uVar23 = sub_FFF6C319(pbVar22,param_2 + 0x29,param_2 + 0x2c,*(undefined2 *)(param_3 + 4),
            CONCAT13(param_3[2],(int3)uVar23));
 pbVar22 = pbVar22 + uVar23;
 pbVar21 = pbVar22 + 1;
 *pbVar22 = *param_3;
 bVar19 = sub_FFF6C45F(pbVar21,(*param_2 & 0x20) != 0);
 pbVar21 = pbVar21 + bVar19;
 pbVar22 = pbVar21 + 1;
 *pbVar21 = *param_3;
 bVar20 = sub_FFF6C46E(pbVar22,(*param_2 & 8) != 0);
 pbVar22 = pbVar22 + bVar20;
 pbVar21 = pbVar22 + 1;
 *pbVar22 = *param_3;
 uVar10 = sub_FFF6C040((char *)pbVar21,param_2 + 0x43,param_3[1]);
 pbVar21 = pbVar21 + uVar10;
 pbVar22 = pbVar21 + 1;
 *pbVar21 = *param_3;
 uVar11 = sub_FFF6C08A((char *)pbVar22,param_2 + 0x47,param_3[1]);
 pbVar22 = pbVar22 + uVar11;
 pbVar21 = pbVar22 + 1;
 *pbVar22 = *param_3;
 uVar12 = sub_FFF6C0D4((char *)pbVar21,*(uint *)(param_2 + 0x4b),param_3[1]);
 pbVar21 = pbVar21 + uVar12;
 pbVar22 = pbVar21 + 1;
 *pbVar21 = *param_3;
 iVar13 = sub_FFF6C5CE(pbVar22,param_2[0x55]);
 pbVar22 = pbVar22 + iVar13;
 pbVar21 = pbVar22 + 1;
 *pbVar22 = *param_3;
 uVar14 = sub_FFF6C561((char *)pbVar21,(char *)(param_2 + 0x53));
 pbVar21 = pbVar21 + uVar14;
 pbVar22 = pbVar21 + 1;
 *pbVar21 = *param_3;
 uVar15 = sub_FFF6C47D((char *)pbVar22,(uint)*(ushort *)(param_2 + 0x4f));
 pbVar22 = pbVar22 + uVar15;
 pbVar21 = pbVar22 + 1;
 *pbVar22 = *param_3;
 uVar16 = sub_FFF6C4CA((char *)pbVar21,(uint)*(ushort *)(param_2 + 0x51),param_3[1]);
 pbVar21 = pbVar21 + uVar16;
 pbVar22 = pbVar21 + 1;
 *pbVar21 = *param_3;
 iVar17 = sub_FFF6C3CA((int)pbVar22,(int)(param_2 + 0x56),*(undefined2 *)(param_3 + 4));
 pbVar22 = pbVar22 + iVar17;
 pbVar21 = pbVar22 + 1;
 *pbVar22 = *param_3;
 uVar18 = sub_FFF6C232(pbVar21,(char *)(param_2 + 0x5a),0x2b);
 (pbVar21 + uVar18)[0] = 0xd;
 (pbVar21 + uVar18)[1] = 10;
 return uVar1 + iVar2 + uVar3 + uVar4 + uVar5 + uVar6 + uVar7 + uVar8 + iVar9 + uVar23 +
    (uint)bVar19 + (uint)bVar20 + uVar10 + uVar11 + uVar12 + iVar13 + uVar14 + uVar15 + uVar16
    + iVar17 + 0x16 + uVar18 & 0xff;
}

/* @@ 0xFFF6C83B sub_FFF6C83B | 337B | ghidra | callers(1): sub_FFF6E90C */
uint sub_FFF6C83B(undefined1 *param_1,char *param_2,char *param_3)
{
 int iVar1;
 uint uVar2;
 uint uVar3;
 int iVar4;
 uint uVar5;
 uint uVar6;
 uint uVar7;
 char cVar15;
 int iVar8;
 uint uVar9;
 uint uVar10;
 uint uVar11;
 uint uVar12;
 uint uVar13;
 uint uVar14;
 char *pcVar16;
 char *pcVar17;
 undefined4 uVar18;
 uVar18 = 0xfff6c848;
 iVar1 = sub_FFF6C42E(param_1,*param_2);
 pcVar16 = param_1 + iVar1;
 pcVar17 = pcVar16 + 1;
 *pcVar16 = *param_3;
 uVar2 = sub_FFF6C319(pcVar17,(byte *)(param_2 + 1),(byte *)(param_2 + 4),0,
           CONCAT13(param_3[2],(int3)uVar18));
 pcVar17 = pcVar17 + uVar2;
 pcVar16 = pcVar17 + 1;
 *pcVar17 = *param_3;
 uVar3 = sub_FFF6BFEE(pcVar16,*(uint *)(param_2 + 8),param_3[1],'\0');
 pcVar16 = pcVar16 + uVar3;
 pcVar17 = pcVar16 + 1;
 *pcVar16 = *param_3;
 iVar4 = sub_FFF6C14A(pcVar17,param_2[7]);
 pcVar17 = pcVar17 + iVar4;
 pcVar16 = pcVar17 + 1;
 *pcVar17 = *param_3;
 uVar5 = sub_FFF6C040(pcVar16,(byte *)(param_2 + 0xe),param_3[1]);
 pcVar16 = pcVar16 + uVar5;
 pcVar17 = pcVar16 + 1;
 *pcVar16 = *param_3;
 uVar6 = sub_FFF6C08A(pcVar17,(byte *)(param_2 + 0x12),param_3[1]);
 pcVar17 = pcVar17 + uVar6;
 pcVar16 = pcVar17 + 1;
 *pcVar17 = *param_3;
 uVar7 = sub_FFF6C0D4(pcVar16,*(uint *)(param_2 + 0x18),param_3[1]);
 pcVar16 = pcVar16 + uVar7;
 pcVar17 = pcVar16 + 1;
 *pcVar16 = *param_3;
 cVar15 = sub_FFF6C155(pcVar17,param_2[0xc]);
 pcVar17 = pcVar17 + cVar15;
 pcVar16 = pcVar17 + 1;
 *pcVar17 = *param_3;
 iVar8 = sub_FFF6C1AA(pcVar16,param_2[0xd]);
 pcVar16 = pcVar16 + iVar8;
 pcVar17 = pcVar16 + 1;
 *pcVar16 = *param_3;
 uVar9 = sub_FFF6C1C0(pcVar17,param_2 + 0x1c,8);
 pcVar17 = pcVar17 + uVar9;
 pcVar16 = pcVar17 + 1;
 *pcVar17 = *param_3;
 uVar10 = sub_FFF6C1C0(pcVar16,param_2 + 0x24,8);
 pcVar16 = pcVar16 + uVar10;
 pcVar17 = pcVar16 + 1;
 *pcVar16 = *param_3;
 uVar11 = sub_FFF6C1C0(pcVar17,param_2 + 0x2c,8);
 pcVar17 = pcVar17 + uVar11;
 pcVar16 = pcVar17 + 1;
 *pcVar17 = *param_3;
 uVar12 = sub_FFF6C040(pcVar16,(byte *)(param_2 + 0x34),param_3[1]);
 pcVar16 = pcVar16 + uVar12;
 pcVar17 = pcVar16 + 1;
 *pcVar16 = *param_3;
 uVar13 = sub_FFF6C08A(pcVar17,(byte *)(param_2 + 0x38),param_3[1]);
 pcVar17 = pcVar17 + uVar13;
 pcVar16 = pcVar17 + 1;
 *pcVar17 = *param_3;
 uVar14 = sub_FFF6C0D4(pcVar16,*(uint *)(param_2 + 0x3c),param_3[1]);
 (pcVar16 + uVar14)[0] = '\r';
 (pcVar16 + uVar14)[1] = '\n';
 return iVar1 + uVar2 + uVar3 + iVar4 + uVar5 + uVar6 + uVar7 + (int)cVar15 + iVar8 + uVar9 +
    uVar10 + uVar11 + uVar12 + uVar13 + uVar14 + 0x10 & 0xff;
}

/* @@ 0xFFF6C98C sub_FFF6C98C | 76B | ghidra | callers(2): sub_FFF6C9E2, sub_FFF6CA56 */
void sub_FFF6C98C(char *param_1,byte *param_2)
{
 *param_1 = (char)((int)(uint)*param_2 >> 4) + '0';
 param_1[1] = *param_2 % 0x10 + 0x30;
 param_1[3] = (char)((int)(uint)param_2[1] >> 4) + '0';
 param_1[4] = param_2[1] % 0x10 + 0x30;
 param_1[6] = (char)((int)(uint)param_2[2] >> 4) + '0';
 param_1[7] = param_2[2] % 0x10 + 0x30;
 return;
}

/* @@ 0xFFF6C9D8 sub_FFF6C9D8 | 10B | ghidra | callers(1): sub_FFF64D38 */
void sub_FFF6C9D8(void)
{
 DAT_00011cef = 1;
 return;
}

/* @@ 0xFFF6C9E2 sub_FFF6C9E2 | 116B | ghidra | callers(2): sub_FFF6F81B, sub_FFF6F9FF | strings: <html>
<head>
<title>
IC-7100 RTTY De; IC-7100 RTTY Decode 20YY/MM/DD; <br>
; ------------------------------ */
undefined4 sub_FFF6C9E2(char *param_1)
{
 char *pcVar1;
 char *pcVar2;
 int iVar3;
 byte abStack_c [8];
 sub_FFF395DA(abStack_c);
 pcVar2 = 
 "<html>\r\n<head>\r\n<title>\r\nIC-7100 RTTY Decode 20YY/MM/DD\r\n</title>\r\n</head>\r\n<body bgcolor = \"#000000\">\r\n<font color = \"#FFFFFF\">\r\n"
 ;
 pcVar1 = param_1;
 for (iVar3 = 0x82; iVar3 != 0; iVar3 = iVar3 + -1) {
  *pcVar1 = *pcVar2;
  pcVar1 = pcVar1 + 1;
  pcVar2 = pcVar2 + 1;
 }
 pcVar1 = param_1 + 0x82;
 sub_FFF6C98C(param_1 + 0x2f,abStack_c);
 pcVar2 = "IC-7100 RTTY Decode 20YY/MM/DD";
 for (iVar3 = 0x1e; iVar3 != 0; iVar3 = iVar3 + -1) {
  *pcVar1 = *pcVar2;
  pcVar1 = pcVar1 + 1;
  pcVar2 = pcVar2 + 1;
 }
 pcVar1 = param_1 + 0xa0;
 sub_FFF6C98C(param_1 + 0x98,abStack_c);
 pcVar2 = "<br>\r\n";
 for (iVar3 = 6; iVar3 != 0; iVar3 = iVar3 + -1) {
  *pcVar1 = *pcVar2;
  pcVar1 = pcVar1 + 1;
  pcVar2 = pcVar2 + 1;
 }
 pcVar1 = param_1 + 0xa6;
 pcVar2 = "------------------------------";
 for (iVar3 = 0x1e; iVar3 != 0; iVar3 = iVar3 + -1) {
  *pcVar1 = *pcVar2;
  pcVar1 = pcVar1 + 1;
  pcVar2 = pcVar2 + 1;
 }
 pcVar1 = param_1 + 0xc4;
 pcVar2 = "<br>\r\n";
 for (iVar3 = 6; iVar3 != 0; iVar3 = iVar3 + -1) {
  *pcVar1 = *pcVar2;
  pcVar1 = pcVar1 + 1;
  pcVar2 = pcVar2 + 1;
 }
 DAT_00011cef = 0xff;
 return 0xca;
}

/* @@ 0xFFF6CA56 sub_FFF6CA56 | 70B | ghidra | callers(2): sub_FFF6F81B, sub_FFF6F9FF | strings: IC-7100 RTTY Decode 20YY/MM/DD; ------------------------------ */
undefined4 sub_FFF6CA56(char *param_1)
{
 char *pcVar1;
 char *pcVar2;
 int iVar3;
 byte abStack_c [8];
 sub_FFF395DA(abStack_c);
 pcVar2 = "IC-7100 RTTY Decode 20YY/MM/DD";
 pcVar1 = param_1;
 for (iVar3 = 0x1e; iVar3 != 0; iVar3 = iVar3 + -1) {
  *pcVar1 = *pcVar2;
  pcVar1 = pcVar1 + 1;
  pcVar2 = pcVar2 + 1;
 }
 sub_FFF6C98C(param_1 + 0x16,abStack_c);
 param_1[0x1e] = '\r';
 pcVar1 = param_1 + 0x20;
 param_1[0x1f] = '\n';
 pcVar2 = "------------------------------";
 for (iVar3 = 0x1e; iVar3 != 0; iVar3 = iVar3 + -1) {
  *pcVar1 = *pcVar2;
  pcVar1 = pcVar1 + 1;
  pcVar2 = pcVar2 + 1;
 }
 param_1[0x3e] = '\r';
 param_1[0x3f] = '\n';
 return 0x40;
}

/* @@ 0xFFF6CA9C sub_FFF6CA9C | 162B | ghidra | callers(1): sub_FFF6F9FF */
ushort sub_FFF6CA9C(char *param_1)
{
 char cVar1;
 byte bVar2;
 byte bVar3;
 char *pcVar4;
 ushort uVar5;
 byte local_14;
 byte local_10;
 ushort local_c;
 bVar3 = DAT_000120b1;
 bVar2 = DAT_000120b0;
 local_14 = DAT_000120b3;
 local_10 = DAT_000120b2;
 local_c = 0;
LAB_fff6cac9:
 if ((((uint)local_14 == (uint)bVar3) && (bVar2 == local_10)) || (0xf8 < local_c)) {
  DAT_000120b3 = local_14;
  DAT_000120b2 = local_10;
  return local_c;
 }
 cVar1 = (&DAT_00011cf0)[(uint)local_10 * 0x30 + (uint)local_14];
 uVar5 = local_c + 1;
 pcVar4 = param_1 + 1;
 *param_1 = cVar1;
 if (cVar1 != '\r') goto LAB_fff6cb06;
 local_c = local_c + 2;
 param_1 = param_1 + 2;
 *pcVar4 = '\n';
 goto LAB_fff6cb12;
LAB_fff6cb06:
 local_14 = local_14 + 1;
 param_1 = pcVar4;
 local_c = uVar5;
 if (local_14 == 0x30) {
LAB_fff6cb12:
  local_10 = local_10 + 1;
  local_14 = 0;
  if (local_10 == 10) {
   local_10 = 0;
  }
 }
 goto LAB_fff6cac9;
}

/* @@ 0xFFF6CB3E sub_FFF6CB3E | 330B | ghidra | callers(1): sub_FFF6F9FF | strings: </font>
; <font color = "#FF6A6A">
; <br>
; &amp;; &lt;; &gt; */
ushort sub_FFF6CB3E(char *param_1)
{
 char cVar1;
 byte bVar2;
 byte bVar3;
 byte bVar4;
 char *pcVar5;
 char *pcVar6;
 int iVar7;
 undefined4 *puVar8;
 byte local_2c;
 byte local_28;
 ushort local_24;
 bVar4 = DAT_000120b1;
 bVar3 = DAT_000120b0;
 local_2c = DAT_000120b3;
 local_28 = DAT_000120b2;
 local_24 = 0;
LAB_fff6cb72:
 do {
  do {
   if ((((uint)local_2c == (uint)bVar4) && (bVar3 == local_28)) || (0xd1 < local_24)) {
    DAT_000120b3 = local_2c;
    DAT_000120b2 = local_28;
    return local_24;
   }
   iVar7 = (uint)local_2c + (uint)local_28 * 0x30;
   cVar1 = (&DAT_00011cf0)[iVar7];
   bVar2 = (&DAT_00011ed0)[iVar7];
   if ((uint)bVar2 != (uint)DAT_00011cef) {
    pcVar6 = "</font>\r\n";
    pcVar5 = param_1;
    for (iVar7 = 9; iVar7 != 0; iVar7 = iVar7 + -1) {
     *pcVar5 = *pcVar6;
     pcVar5 = pcVar5 + 1;
     pcVar6 = pcVar6 + 1;
    }
    pcVar5 = param_1 + 9;
    pcVar6 = "<font color = \"#FF6A6A\">\r\n" + (uint)bVar2 * 0x1b;
    for (iVar7 = 0x1a; iVar7 != 0; iVar7 = iVar7 + -1) {
     *pcVar5 = *pcVar6;
     pcVar5 = pcVar5 + 1;
     pcVar6 = pcVar6 + 1;
    }
    param_1 = param_1 + 0x23;
    local_24 = local_24 + 0x23;
   }
   *param_1 = cVar1;
   cVar1 = *param_1;
   DAT_00011cef = bVar2;
   if (cVar1 == '\r') goto code_r0xfff6cbe3;
   if (cVar1 == '&') {
    pcVar6 = "&amp;";
    pcVar5 = param_1;
    for (iVar7 = 5; iVar7 != 0; iVar7 = iVar7 + -1) {
     *pcVar5 = *pcVar6;
     pcVar5 = pcVar5 + 1;
     pcVar6 = pcVar6 + 1;
    }
    local_24 = local_24 + 5;
    param_1 = param_1 + 5;
   }
   else {
    if (cVar1 == '<') {
     puVar8 = &aLt;
    }
    else {
     if (cVar1 != '>') {
      local_24 = local_24 + 1;
      param_1 = param_1 + 1;
      goto LAB_fff6cc49;
     }
     puVar8 = &aGt;
    }
    local_24 = local_24 + 4;
    *(undefined4 *)param_1 = *puVar8;
    param_1 = param_1 + 4;
   }
LAB_fff6cc49:
   local_2c = local_2c + 1;
  } while (local_2c != 0x30);
  local_28 = local_28 + 1;
  local_2c = 0;
 } while (local_28 != 10);
 goto LAB_fff6cc68;
code_r0xfff6cbe3:
 pcVar6 = "<br>\r\n";
 pcVar5 = param_1;
 for (iVar7 = 6; iVar7 != 0; iVar7 = iVar7 + -1) {
  *pcVar5 = *pcVar6;
  pcVar5 = pcVar5 + 1;
  pcVar6 = pcVar6 + 1;
 }
 local_28 = local_28 + 1;
 local_24 = local_24 + 6;
 param_1 = param_1 + 6;
 local_2c = 0;
 if (local_28 == 10) {
LAB_fff6cc68:
  local_2c = 0;
  local_28 = 0;
 }
 goto LAB_fff6cb72;
}

/* @@ 0xFFF6CC88 sub_FFF6CC88 | 15B | ghidra | callers(1): sub_FFF6FB92 | strings: </font>
</body>
</html>
 */
undefined4 sub_FFF6CC88(char *param_1)
{
 char *pcVar1;
 int iVar2;
 pcVar1 = "</font>\r\n</body>\r\n</html>\r\n";
 for (iVar2 = 0x1b; iVar2 != 0; iVar2 = iVar2 + -1) {
  *param_1 = *pcVar1;
  param_1 = param_1 + 1;
  pcVar1 = pcVar1 + 1;
 }
 return 0x1b;
}

/* @@ 0xFFF6CC97 sub_FFF6CC97 | 10B | ghidra | callers(2): sub_FFF6FF7F, sub_FFF70000 */
void sub_FFF6CC97(void)
{
 _DAT_000120b0 = 0;
 return;
}

/* @@ 0xFFF6CCA1 sub_FFF6CCA1 | 14B | ghidra | callers(1): sub_FFF6FF4C */
void sub_FFF6CCA1(void)
{
 DAT_000120b3 = DAT_000120b1;
 DAT_000120b2 = DAT_000120b0;
 return;
}

/* @@ 0xFFF6CCAF sub_FFF6CCAF | 47B | ghidra | callers(1): sub_FFF6CF6F */
undefined4 sub_FFF6CCAF(void)
{
 undefined4 uVar1;
 uVar1 = 0;
 if ((DAT_000120b1 == '\0') && ((&DAT_00011d1f)[((DAT_000120b0 + 9) % 10) * 0x30] == '\0')) {
  uVar1 = 1;
 }
 return uVar1;
}

/* @@ 0xFFF6CCDE sub_FFF6CCDE | 247B | ghidra | callers(1): sub_FFF6CF6F */
undefined1 * sub_FFF6CCDE(undefined1 *param_1)
{
 byte bVar1;
 byte *pbVar2;
 uint uVar3;
 byte *pbVar4;
 int iVar5;
 char *pcVar6;
 undefined1 *puVar7;
 undefined2 uVar8;
 byte local_1c [4];
 byte abStack_18 [4];
 byte local_14 [4];
 byte bStack_10;
 byte bStack_f;
 byte abStack_e [2];
 uVar8 = 0xcceb;
 sub_FFF395DA(local_1c);
 bVar1 = local_1c[0];
 pbVar4 = local_1c;
 local_1c[0] = local_1c[2];
 local_1c[2] = bVar1;
 if (DAT_0000c408 == '\0') {
  pbVar2 = local_14;
  for (iVar5 = 7; iVar5 != 0; iVar5 = iVar5 + -1) {
   *pbVar2 = *pbVar4;
   pbVar2 = pbVar2 + 1;
   pbVar4 = pbVar4 + 1;
  }
 }
 else {
  sub_FFF5CBFC(local_14,&bStack_10,local_1c,abStack_18,CONCAT22(DAT_0000c338 * -5,uVar8));
 }
 iVar5 = 7;
 pbVar4 = local_14;
 do {
  uVar3 = sub_FFF1A958((uint)*pbVar4);
  *pbVar4 = (byte)uVar3;
  iVar5 = iVar5 + -1;
  pbVar4 = pbVar4 + 1;
 } while (iVar5 != 0);
 *param_1 = 0x32;
 param_1[1] = 0x30;
 sub_FFF1AD00(param_1 + 2,local_14 + 2,1);
 sub_FFF1AD00(param_1 + 4,local_14 + 1,1);
 sub_FFF1AD00(param_1 + 6,local_14,1);
 pcVar6 = param_1 + 9;
 param_1[8] = 0x20;
 sub_FFF1AD00(pcVar6,&bStack_10,1);
 if (*pcVar6 == '0') {
  *pcVar6 = ' ';
 }
 param_1[0xb] = 0x3a;
 sub_FFF1AD00(param_1 + 0xc,&bStack_f,1);
 param_1[0xe] = 0x3a;
 sub_FFF1AD00(param_1 + 0xf,abStack_e,1);
 puVar7 = param_1 + 0x11;
 if (DAT_0000c408 != '\0') {
  *puVar7 = 0x20;
  param_1[0x12] = 0x55;
  param_1[0x13] = 0x54;
  puVar7 = param_1 + 0x15;
  param_1[0x14] = 0x43;
 }
 return puVar7;
}

/* @@ 0xFFF6CDD5 sub_FFF6CDD5 | 410B | ghidra | callers(3): sub_FFF0E75E, sub_FFF0EC95, sub_FFF6CF6F */
void sub_FFF6CDD5(char *param_1,int param_2,undefined1 param_3)
{
 bool bVar1;
 char cVar2;
 char *pcVar3;
 int iVar4;
 char *pcVar5;
 char *pcVar6;
 undefined *puVar7;
 char *pcVar8;
 uint uVar9;
 uint uVar10;
 byte local_38;
 byte local_34;
 local_38 = DAT_000120b1;
 local_34 = DAT_000120b0;
 uVar9 = (uint)DAT_000120b1;
 iVar4 = uVar9 + (uint)DAT_000120b0 * 0x30;
 pcVar5 = &DAT_00011cf0 + iVar4;
 puVar7 = &DAT_00011ed0 + iVar4;
 pcVar3 = param_1;
 do {
  if (param_1 + param_2 <= pcVar3) {
   DAT_000120b1 = local_38;
   DAT_000120b0 = local_34;
   return;
  }
  cVar2 = *pcVar3;
  bVar1 = false;
  pcVar8 = pcVar3 + 1;
  if ((cVar2 == '\r') || (cVar2 == '\n')) {
   if (DAT_0000c405 == '\0') {
    if (cVar2 == '\r') {
     pcVar6 = pcVar5 + 1;
     *pcVar5 = '\r';
     *puVar7 = param_3;
     puVar7 = puVar7 + 1;
     bVar1 = true;
     pcVar3 = pcVar6;
     for (iVar4 = 0x2f - uVar9; pcVar5 = pcVar6, iVar4 != 0; iVar4 = iVar4 + -1) {
      *pcVar3 = '\0';
      pcVar3 = pcVar3 + 1;
     }
     goto LAB_fff6cf0b;
    }
    if (DAT_00008cdf != '\0') goto LAB_fff6cf01;
    pcVar6 = pcVar5 + 1;
    *pcVar5 = '\r';
    *puVar7 = param_3;
    puVar7 = puVar7 + 1;
    bVar1 = true;
    pcVar3 = pcVar6;
    for (iVar4 = 0x2f - uVar9; pcVar5 = pcVar6, iVar4 != 0; iVar4 = iVar4 + -1) {
     *pcVar3 = '\0';
     pcVar3 = pcVar3 + 1;
    }
   }
   else if (cVar2 == '\r') {
LAB_fff6cf0b:
    DAT_00008cdf = '\x01';
   }
   else {
    if (DAT_00008cdf == '\x01') {
     pcVar6 = pcVar5 + 1;
     *pcVar5 = '\r';
     *puVar7 = param_3;
     puVar7 = puVar7 + 1;
     bVar1 = true;
     pcVar3 = pcVar6;
     for (iVar4 = 0x2f - uVar9; pcVar5 = pcVar6, iVar4 != 0; iVar4 = iVar4 + -1) {
      *pcVar3 = '\0';
      pcVar3 = pcVar3 + 1;
     }
    }
LAB_fff6cf01:
    DAT_00008cdf = '\0';
   }
  }
  else {
   local_38 = (char)uVar9 + 1;
   *pcVar5 = *pcVar3;
   uVar9 = (uint)local_38;
   *puVar7 = param_3;
   bVar1 = 0x2f < uVar9;
   DAT_00008cdf = '\0';
   pcVar5 = pcVar5 + 1;
   puVar7 = puVar7 + 1;
  }
  pcVar3 = pcVar8;
  if (bVar1) {
   uVar9 = 0;
   local_34 = local_34 + 1;
   uVar10 = (uint)local_34;
   local_38 = 0;
   if (9 < uVar10) {
    uVar10 = 0;
    local_34 = 0;
   }
   pcVar5 = &DAT_00011cf0 + uVar10 * 0x30;
   puVar7 = &DAT_00011ed0 + uVar10 * 0x30;
   pcVar8 = pcVar5;
   for (iVar4 = 0x30; iVar4 != 0; iVar4 = iVar4 + -1) {
    *pcVar8 = '\0';
    pcVar8 = pcVar8 + 1;
   }
  }
 } while( true );
}

/* @@ 0xFFF6CF6F sub_FFF6CF6F | 414B | ghidra | callers(2): sub_FFF0EC95, sub_FFF6FF4C | strings: ---.---.--- */
void sub_FFF6CF6F(char param_1)
{
 int iVar1;
 undefined1 *puVar2;
 char *pcVar3;
 uint uVar4;
 char *pcVar5;
 undefined1 *puVar6;
 char local_3c [48];
 if ((DAT_0000c430 != '\0') && (DAT_0000c407 != '\0')) {
  iVar1 = sub_FFF6CCAF();
  pcVar5 = local_3c;
  if (iVar1 == 0) {
   local_3c[0] = '\r';
   local_3c[1] = 10;
   pcVar5 = local_3c + 2;
  }
  *pcVar5 = '<';
  pcVar3 = "RX";
  if (param_1 != '\0') {
   pcVar3 = "TX";
  }
  puVar2 = (undefined1 *)sub_FFF1AB07(pcVar5 + 1,pcVar3);
  *puVar2 = 0x20;
  pcVar5 = puVar2 + 1;
  if (DAT_0000c409 != '\0') {
   if (param_1 == '\0') {
    uVar4 = DAT_0000d3bf;
   }
   else {
    uVar4 = sub_FFF3F6B0();
   }
   if ((DAT_0000d3be & 0x80) == 0) {
    if (uVar4 < 100000000) {
     *pcVar5 = ' ';
    }
    else {
     *pcVar5 = (char)(uVar4 / 100000000) + '0';
     uVar4 = uVar4 % 100000000;
    }
    if (uVar4 < 10000000) {
     puVar2[2] = ' ';
    }
    else {
     puVar2[2] = (char)(uVar4 / 10000000) + '0';
     uVar4 = uVar4 % 10000000;
    }
    puVar2[3] = (char)(uVar4 / 1000000) + '0';
    puVar2[4] = 0x2e;
    puVar2[5] = (char)((uVar4 % 1000000) / 100000) + '0';
    uVar4 = (uVar4 % 1000000) % 100000;
    puVar2[6] = (char)(uVar4 / 10000) + '0';
    uVar4 = uVar4 % 10000;
    puVar2[7] = (char)(uVar4 / 1000) + '0';
    uVar4 = uVar4 % 1000;
    puVar2[8] = 0x2e;
    puVar2[9] = (char)(uVar4 / 100) + '0';
    uVar4 = uVar4 % 100;
    puVar2[10] = (char)(uVar4 / 10) + '0';
    puVar6 = puVar2 + 0xc;
    puVar2[0xb] = (char)uVar4 + (char)(uVar4 / 10) * -10 + '0';
   }
   else {
    puVar6 = (undefined1 *)sub_FFF1AB07(pcVar5,"---.---.---");
   }
   *puVar6 = 0x20;
   pcVar5 = puVar6 + 2;
   puVar6[1] = 0x20;
  }
  puVar2 = sub_FFF6CCDE(pcVar5);
  *puVar2 = 0x3e;
  puVar2[1] = 0xd;
  puVar2[2] = 10;
  sub_FFF6CDD5(local_3c,(int)(puVar2 + (3 - (int)local_3c)),2);
 }
 return;
}

/* @@ 0xFFF6D10D sub_FFF6D10D | 103B | ghidra | callers(1): sub_FFF64D38 */
void sub_FFF6D10D(void)
{
 DAT_000120b4 = 0;
 DAT_000120b6 = 0;
 DAT_000120b5 = 0;
 sub_FFF6BF81(&DAT_000088c0,0,0);
 DAT_000088c4 = 0;
 DAT_000120b9 = 0;
 DAT_0000265c = 0xffffffff;
 DAT_00002660 = 0;
 DAT_000120b7 = 0;
 DAT_000120b8 = 0;
 DAT_00002568 = DAT_00002568 & 0x1f;
 return;
}

/* @@ 0xFFF6D174 sub_FFF6D174 | 185B | ghidra | callers(1): sub_FFF430BC */
char sub_FFF6D174(void)
{
 int iVar1;
 byte bVar2;
 char local_c [4];
 iVar1 = sub_FFF6DDD7();
 if (DAT_000120b8 != '\0') {
  return DAT_000120b8;
 }
 if ((((iVar1 == 0) && ((DAT_00002568 & 0x80) == 0)) && (DAT_000120b4 < '\x01')) &&
  (DAT_000120b7 == '\0')) {
  return '\0';
 }
 iVar1 = 0;
 local_c[0] = '\0';
 sub_FFF6D22D();
 if (DAT_000120b4 < '\x01') goto LAB_fff6d20e;
 if (DAT_000120b4 == '\x01') {
  if (DAT_000120b6 < 2) {
   iVar1 = sub_FFF6D3AB();
  }
  if (iVar1 == 0) {
   iVar1 = sub_FFF6D59D(local_c);
   goto LAB_fff6d201;
  }
 }
 else {
  if (DAT_000120b4 == '\x02') {
   bVar2 = 0;
   if (DAT_000120ba == '\0') {
    bVar2 = DAT_000120b6;
   }
   iVar1 = sub_FFF6D6CF(bVar2);
  }
LAB_fff6d201:
  if ((iVar1 == 0) && (local_c[0] != '\0')) goto LAB_fff6d20e;
 }
 sub_FFF6D77F((char)iVar1);
LAB_fff6d20e:
 sub_FFF6D38E();
 if (DAT_000120b7 != '\0') {
  DAT_000120b7 = '\0';
  DAT_000120b8 = '\x01';
  sub_FFF6D6CF(0);
 }
 return DAT_000120b8;
}

/* @@ 0xFFF6D22D sub_FFF6D22D | 353B | ghidra | callers(1): sub_FFF6D174 */
void sub_FFF6D22D(void)
{
 uint uVar1;
 uint uVar2;
 uint extraout_R2;
 uint extraout_R2_00;
 uint uVar3;
 uint extraout_R3;
 byte local_24;
 byte local_23;
 byte local_22;
 byte local_20;
 byte local_1f;
 byte local_1e;
 byte local_1c;
 undefined1 local_1b;
 undefined1 local_1a;
 undefined1 local_19;
 undefined1 local_18;
 short local_16;
 sub_FFF665AA(&local_24);
 uVar1 = sub_FFF1A958((uint)local_24);
 local_16 = (short)uVar1 + 2000;
 uVar1 = sub_FFF1A958((uint)local_23);
 local_18 = (undefined1)uVar1;
 uVar1 = sub_FFF1A958((uint)local_22);
 local_19 = (undefined1)uVar1;
 uVar1 = sub_FFF1A958((uint)local_20);
 local_1a = (undefined1)uVar1;
 uVar1 = sub_FFF1A958((uint)local_1f);
 local_1b = (undefined1)uVar1;
 uVar1 = sub_FFF1A958((uint)local_1e);
 local_1c = (byte)uVar1;
 uVar2 = sub_FFF7AA96(&local_1c);
 uVar1 = extraout_R2;
 uVar3 = DAT_0000259c;
 if (((DAT_0000259c == 0xffffffff) && (DAT_000025a4 == 0xffffffff)) || (DAT_000120b9 != '\0')) {
LAB_fff6d306:
  if (DAT_000120b9 != '\x01') goto LAB_fff6d32d;
 }
 else {
  if ((DAT_0000259c == 0xffffffff) || (DAT_0000259c <= uVar2)) {
   uVar1 = 0;
   while( true ) {
    uVar1 = uVar1 & 0xff;
    if (((&DAT_000025a4)[uVar1 * 2] == 0xffffffff) || (7 < uVar1)) break;
    if (((&DAT_000025a4)[uVar1 * 2] < uVar2) && (DAT_00002660 = uVar2, uVar1 != 0)) {
     DAT_00002660 = (&DAT_000025a4)[(uVar1 - 1) * 2];
    }
    uVar1 = uVar1 + 1;
   }
   uVar3 = DAT_00002660;
   if (((uVar1 != 8) || (uVar2 <= DAT_000025a4)) ||
    ((uVar2 <= DAT_000025dc && (0xe0f < DAT_000025dc - uVar2)))) goto LAB_fff6d306;
  }
  else {
   DAT_00002660 = 0;
   uVar3 = DAT_0000259c;
  }
  DAT_000120b9 = '\x01';
 }
 if ((uVar2 < DAT_00002660) && (1 < DAT_000120b6)) {
  sub_FFF6E387(&DAT_0000265c,'\x02');
  uVar1 = extraout_R2_00;
  uVar3 = extraout_R3;
 }
LAB_fff6d32d:
 if ((DAT_000120b6 == 2) && (10 < DAT_0000da0e._0_1_)) {
  DAT_0000da0e._0_1_ = 0;
  if (DAT_000120b9 == '\x01') {
   sub_FFF6E387(&DAT_0000265c,'\x01');
   if (DAT_0000265c == -1) {
    DAT_000120b9 = 0;
    sub_FFF6D8F9();
    return;
   }
  }
  else if ((DAT_0000260c != '\x02') && (DAT_0000260c != '\x03')) {
   sub_FFF6E3A3(0x25e0,uVar1,uVar3,&DAT_000025e0);
  }
 }
 return;
}

/* @@ 0xFFF6D38E sub_FFF6D38E | 29B | ghidra | callers(1): sub_FFF6D174 */
void sub_FFF6D38E(void)
{
 int iVar1;
 if (((DAT_00002568 & 0x80) == 0) || (iVar1 = sub_FFF6DDD7(), iVar1 != 0)) {
  return;
 }
 sub_FFF6D6CF(0);
 sub_FFF6D77F('\x01');
 return;
}

/* @@ 0xFFF6D3AB sub_FFF6D3AB | 498B | ghidra | callers(1): sub_FFF6D174 | strings: C:\IC-7100\RxLog; .csv */
int sub_FFF6D3AB(void)
{
 char cVar1;
 int iVar2;
 char *pcVar3;
 uint uVar4;
 undefined *puVar5;
 char *pcVar6;
 int iVar7;
 int iVar8;
 undefined4 uVar9;
 undefined1 auStack_30 [4];
 int local_2c;
 byte local_28 [4];
 int local_24;
 iVar8 = 0;
 local_2c = 0;
 DAT_000120b6 = 0;
 sub_FFF6BF81(&DAT_000088c0,(uint)DAT_000120bb,DAT_000120bc);
 DAT_000088c4 = DAT_000088ce;
 iVar2 = sub_FFF5E522(auStack_30,0x80,0);
 if (iVar2 == 0) {
  DAT_000120b6 = 1;
  iVar2 = sub_FFF6DDEA(&local_2c);
  if (local_2c == 0) {
   iVar2 = -7;
   goto LAB_fff6d58e;
  }
  if (iVar2 == 0) {
   pcVar3 = &DAT_00002569;
   pcVar6 = "C:\\IC-7100\\RxLog";
   for (iVar7 = 0x10; iVar7 != 0; iVar7 = iVar7 + -1) {
    *pcVar3 = *pcVar6;
    pcVar3 = pcVar3 + 1;
    pcVar6 = pcVar6 + 1;
   }
   sub_FFF64ED7(&DAT_00002579,&DAT_000088c6);
   pcVar3 = &DAT_00002569;
   iVar7 = -1;
   do {
    if (iVar7 == 0) break;
    cVar1 = *pcVar3;
    pcVar3 = pcVar3 + 1;
    iVar7 = iVar7 + -1;
   } while (cVar1 != '\0');
   pcVar6 = ".csv";
   pcVar3 = pcVar3 + -1;
   do {
    if (iVar7 == 0) break;
    cVar1 = *pcVar6;
    pcVar6 = pcVar6 + 1;
    *pcVar3 = cVar1;
    pcVar3 = pcVar3 + 1;
    iVar7 = iVar7 + -1;
   } while (cVar1 != '\0');
   local_28[0] = 0;
   uVar9 = 0xfff6d457;
   uVar4 = sub_FFF7AA96(&DAT_000088c6);
   iVar7 = sub_FFF6DD47(local_28,0x2598,0x25a0,uVar4,CONCAT13(8,(int3)uVar9));
   if (iVar7 == 1) {
    DAT_00002658 = *(undefined4 *)(&DAT_000025a0 + (uint)local_28[0] * 8);
LAB_fff6d4e7:
    if (iVar7 == 1) {
LAB_fff6d4eb:
     iVar2 = sub_FFF6DE63(&DAT_00002569,&DAT_00002594);
     DAT_00002568 = DAT_00002568 & 0x9f;
     if (DAT_00002594 < 0x200) {
      puVar5 = sub_FFF6DD9D();
      uVar4 = sub_FFF6C5D9(puVar5,DAT_000088c0);
      if (DAT_00002594 < uVar4) {
       DAT_00002568 = DAT_00002568 | 0x60;
      }
     }
    }
    else {
     DAT_0000259c = sub_FFF7AA96(&DAT_000088c6);
     _DAT_00002598 = DAT_00002630;
     local_24 = DAT_0000259c;
     sub_FFF6522B(0x25e0,'\0');
     DAT_00002614 = DAT_00001440;
     DAT_0000261c = DAT_0000261c + 1;
     DAT_00002658 = DAT_00002630;
     DAT_00002594 = 0;
     DAT_00002568 = DAT_00002568 & 0xdf | 0x40;
    }
    DAT_000120b6 = 2;
   }
   else if (((int)DAT_0000261c < 0) || (&DAT_000f4240 <= DAT_0000261c)) {
    iVar8 = 3;
   }
   else {
    sub_FFF5CDFA(&DAT_00002620);
    DAT_00002624 = DAT_0000261c;
    DAT_00002628 = sub_FFF651DE(0x25e0,'\0');
    iVar2 = sub_FFF6DE3F(&DAT_00002569,&DAT_00002620);
    DAT_00002658 = 0;
    if (iVar2 == -6) {
     DAT_00002658 = DAT_00002630;
     goto LAB_fff6d4eb;
    }
    if (iVar2 == 0) goto LAB_fff6d4e7;
   }
  }
 }
 if (iVar2 == 0) {
  return iVar8;
 }
LAB_fff6d58e:
 if (iVar8 == 0) {
  iVar8 = sub_FFF6D753((char)iVar2);
 }
 return iVar8;
}

/* @@ 0xFFF6D59D sub_FFF6D59D | 306B | ghidra | callers(1): sub_FFF6D174 */
undefined4 sub_FFF6D59D(undefined1 *param_1)
{
 byte *pbVar1;
 char *pcVar2;
 uint uVar3;
 int iVar4;
 undefined4 uVar5;
 char cVar6;
 int iStack_1c;
 pbVar1 = DAT_00002664;
 DAT_000120b6 = 2;
 DAT_000088c4 = DAT_000088ce;
 if ((DAT_00002568 & 0x80) == 0) {
  sub_FFF5CDFA(&DAT_00002620);
  DAT_0000262c = DAT_00002658;
  iVar4 = sub_FFF6DE4D(&DAT_00002569,9,&DAT_00002590,&DAT_00002620);
  if (iVar4 != 0) goto LAB_fff6d6c3;
  DAT_0000da0e._0_1_ = 0;
  DAT_00002568 = DAT_00002568 | 0x80;
  if (DAT_00002608 < DAT_00002604) {
   DAT_0000260c = 0;
  }
 }
 pcVar2 = sub_FFF6DD9D();
 if ((DAT_00002568 & 0x20) != 0) {
  DAT_00002568 = DAT_00002568 & 0xdf;
  DAT_00002594 = 0;
  iVar4 = sub_FFF6DE71(DAT_00002590,0);
  if (iVar4 != 0) goto LAB_fff6d6c3;
 }
 if ((DAT_00002568 & 0x40) != 0) {
  uVar3 = sub_FFF6C5D9(pcVar2,DAT_000088c0);
  iVar4 = sub_FFF6DDA4(DAT_00002590,pcVar2,(int *)&DAT_00002594,uVar3,&iStack_1c);
  if (iVar4 != 0) goto LAB_fff6d6c3;
  DAT_00002568 = DAT_00002568 & 0xbf;
 }
 uVar3 = sub_FFF6C663(pcVar2,pbVar1,&DAT_000088c0);
 if ((uVar3 + DAT_00002594 < 0x80000000) && (DAT_00002594 <= uVar3 + DAT_00002594)) {
  iVar4 = sub_FFF6DDA4(DAT_00002590,pcVar2,(int *)&DAT_00002594,uVar3,&iStack_1c);
  cVar6 = (char)iVar4;
 }
 else {
  uVar5 = sub_FFF6D6CF(0);
  cVar6 = (char)uVar5;
  if (cVar6 == '\0') {
   *param_1 = 1;
  }
 }
 iVar4 = (int)cVar6;
 if (iVar4 == 0) {
  return 0;
 }
LAB_fff6d6c3:
 uVar5 = sub_FFF6D753((char)iVar4);
 return uVar5;
}

/* @@ 0xFFF6D6CF sub_FFF6D6CF | 132B | ghidra | callers(4): sub_FFF6D174, sub_FFF6D38E, sub_FFF6D59D, sub_FFF6D77F */
undefined4 sub_FFF6D6CF(undefined1 param_1)
{
 int iVar1;
 undefined4 in_R2;
 undefined4 extraout_R2;
 undefined4 extraout_R2_00;
 undefined4 in_R3;
 undefined4 extraout_R3;
 undefined4 extraout_R3_00;
 undefined4 uVar2;
 uVar2 = 0;
 if (DAT_0000265c != -1) {
  sub_FFF6E387(&DAT_0000265c,'\0');
  in_R2 = extraout_R2;
  in_R3 = extraout_R3;
 }
 if (-1 < DAT_00002610) {
  DAT_0000260c = 2;
  sub_FFF6E3A3(0x25e0,in_R2,in_R3,&DAT_000025e0);
  in_R2 = extraout_R2_00;
  in_R3 = extraout_R3_00;
 }
 if ((DAT_00002568 & 0x80) != 0) {
  DAT_00002568 = DAT_00002568 & 0x7f;
  iVar1 = sub_FFF6DE57(DAT_00002590,in_R2,in_R3,&DAT_00002568);
  DAT_00002590 = 0xffffffff;
  if (iVar1 != 0) {
   DAT_000120b6 = param_1;
   uVar2 = sub_FFF6D753((char)iVar1);
   return uVar2;
  }
  iVar1 = sub_FFF6DDD7();
  if (iVar1 == 0) {
   uVar2 = 1;
  }
 }
 DAT_000120b6 = param_1;
 return uVar2;
}

/* @@ 0xFFF6D753 sub_FFF6D753 | 44B | ghidra | callers(3): sub_FFF6D3AB, sub_FFF6D59D, sub_FFF6D6CF */
undefined4 sub_FFF6D753(char param_1)
{
 int iVar1;
 int local_4;
 if (param_1 != -7) {
  if (param_1 == -8) {
   return 4;
  }
  local_4 = 0;
  iVar1 = sub_FFF6DDEA(&local_4);
  if ((local_4 != 0) || (iVar1 != 0)) {
   return 1;
  }
 }
 return 2;
}

/* @@ 0xFFF6D77F sub_FFF6D77F | 74B | ghidra | callers(2): sub_FFF6D174, sub_FFF6D38E */
void sub_FFF6D77F(char param_1)
{
 undefined1 uVar1;
 if (param_1 == '\0') {
  sub_FFF35CF7();
  DAT_000120b4 = 0;
 }
 else {
  uVar1 = 0;
  if (param_1 == '\x02') {
   uVar1 = DAT_000120b6;
  }
  sub_FFF6D6CF(uVar1);
  sub_FFF35CF7();
  DAT_000120b4 = 0xff;
 }
 DAT_000120b5 = param_1;
 sub_FFF35D14();
 return;
}

/* @@ 0xFFF6D7C9 sub_FFF6D7C9 | 52B | ghidra | callers(1): sub_FFF6DA93 */
int sub_FFF6D7C9(undefined1 *param_1)
{
 int iVar1;
 undefined1 uVar2;
 sub_FFF35CF7();
 uVar2 = DAT_000120b5;
 iVar1 = (int)DAT_000120b4;
 sub_FFF35D14();
 *param_1 = 0;
 if (iVar1 == -1) {
  *param_1 = uVar2;
  DAT_000120b4 = '\0';
 }
 return iVar1;
}

/* @@ 0xFFF6D7FD sub_FFF6D7FD | 74B | ghidra | callers(1): sub_FFF6DA93 */
bool sub_FFF6D7FD(undefined4 param_1,undefined2 param_2,undefined1 param_3,undefined1 param_4)
{
 bool bVar1;
 sub_FFF35CF7();
 bVar1 = DAT_000120b4 == '\0';
 if (bVar1) {
  DAT_000120b4 = '\x01';
  DAT_00002664 = param_1;
  DAT_000088ce = param_2;
  DAT_000120bb = param_3;
  DAT_000120bc = param_4;
 }
 sub_FFF35D14();
 return !bVar1;
}

/* @@ 0xFFF6D847 sub_FFF6D847 | 44B | ghidra | callers(1): sub_FFF6DA93 */
bool sub_FFF6D847(undefined1 param_1)
{
 bool bVar1;
 sub_FFF35CF7();
 bVar1 = DAT_000120b4 == '\0';
 if (bVar1) {
  DAT_000120b4 = '\x02';
  DAT_000120ba = param_1;
 }
 sub_FFF35D14();
 return !bVar1;
}

/* @@ 0xFFF6D873 sub_FFF6D873 | 14B | ghidra | callers(1): sub_FFF6D9D8 */
bool sub_FFF6D873(void)
{
 return (DAT_00002568 & 0x80) != 0;
}

/* @@ 0xFFF6D881 sub_FFF6D881 | 10B | ghidra | callers(1): sub_FFF6DA93 */
void sub_FFF6D881(void)
{
 DAT_000120b7 = 1;
 return;
}

/* @@ 0xFFF6D88B sub_FFF6D88B | 11B | ghidra | callers(1): sub_FFF6357E */
void sub_FFF6D88B(void)
{
 DAT_0000261c = 1;
 sub_FFF6D8A4();
 return;
}

/* @@ 0xFFF6D896 sub_FFF6D896 | 7B | ghidra | callers(3): sub_FFF5EC97, sub_FFF5F1C9, sub_FFF6357E */
undefined4 * sub_FFF6D896(void)
{
 return &DAT_0000261c;
}

/* @@ 0xFFF6D89D sub_FFF6D89D | 7B | ghidra | callers(3): sub_FFF5EC97, sub_FFF5F1C9, sub_FFF6357E */
undefined * sub_FFF6D89D(void)
{
 return &DAT_000025e0;
}

/* @@ 0xFFF6D8A4 sub_FFF6D8A4 | 85B | ghidra | callers(2): sub_FFF5F2D9, sub_FFF6D88B */
void sub_FFF6D8A4(void)
{
 undefined1 *puVar1;
 int iVar2;
 DAT_0000261c = 1;
 DAT_00002600 = 0;
 DAT_00002604 = 0x40;
 DAT_00002608 = 0;
 DAT_0000260c = 3;
 DAT_00002610 = 0xffffffff;
 DAT_00002614 = 0;
 DAT_00002618 = 0x6060;
 DAT_000120b9 = 0;
 DAT_0000265c = 0xffffffff;
 puVar1 = &DAT_00002598;
 for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0xff;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_000025a0;
 for (iVar2 = 0x40; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0xff;
  puVar1 = puVar1 + 1;
 }
 return;
}

/* @@ 0xFFF6D8F9 sub_FFF6D8F9 | 36B | ghidra | callers(2): sub_FFF6357E, sub_FFF6D22D */
void sub_FFF6D8F9(void)
{
 undefined1 *puVar1;
 undefined1 *puVar2;
 int iVar3;
 _DAT_00002598 = _DAT_07003d38;
 DAT_0000259c = _DAT_07003d3c;
 puVar1 = &DAT_000025a0;
 puVar2 = &DAT_07003d40;
 for (iVar3 = 0x40; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = puVar2 + 1;
 }
 return;
}

/* @@ 0xFFF6D91D sub_FFF6D91D | 89B | ghidra | callers(1): sub_FFF64D38 */
void sub_FFF6D91D(void)
{
 DAT_00012143 = 2;
 DAT_0001267c = 0;
 DAT_0001267d = 0;
 sub_FFF6DA05();
 DAT_00012145 = 0;
 DAT_00012146 = 0;
 DAT_00012147 = 0;
 DAT_00012148 = 0;
 DAT_00012149 = 0;
 DAT_000120bd = 0;
 DAT_00012144 = 0;
 return;
}

/* @@ 0xFFF6D976 sub_FFF6D976 | 13B | ghidra | callers(1): sub_FFF44368 */
void sub_FFF6D976(void)
{
 sub_FFF6DA05();
 DAT_00012143 = 0;
 return;
}

/* @@ 0xFFF6D983 sub_FFF6D983 | 61B | ghidra | callers(1): sub_FFF43DFA */
void sub_FFF6D983(void)
{
 bool bVar1;
 if ((DAT_00012143 == '\0') && (bVar1 = sub_FFF4498E(), !bVar1)) {
  if ((DAT_0000c3ee != '\0') && ((DAT_00011a24 == '\x04' || (DAT_00011a24 == '\x03')))) {
   sub_FFF6DCEC();
  }
  DAT_00012143 = '\x02';
 }
 return;
}

/* @@ 0xFFF6D9C0 sub_FFF6D9C0 | 24B | ghidra | callers(9): sub_FFF0C1C0, sub_FFF0C2E8, sub_FFF0C3B9, sub_FFF0D799, sub_FFF0D83B */
void sub_FFF6D9C0(char param_1)
{
 if (param_1 != '\0') {
  DAT_00012147 = 2;
  return;
 }
 if (DAT_00012147 == '\0') {
  DAT_00012147 = '\x01';
 }
 return;
}

/* @@ 0xFFF6D9D8 sub_FFF6D9D8 | 35B | ghidra | callers(2): sub_FFF0C94B, sub_FFF6A2BA */
undefined4 sub_FFF6D9D8(void)
{
 bool bVar1;
 undefined4 uVar2;
 uVar2 = 0;
 if ((DAT_0001267c != DAT_0001267d) || (bVar1 = sub_FFF6D873(), bVar1)) {
  uVar2 = 1;
 }
 return uVar2;
}

/* @@ 0xFFF6D9FB sub_FFF6D9FB | 10B | ghidra | callers(2): sub_FFF1CC36, sub_FFF29139 */
void sub_FFF6D9FB(void)
{
 DAT_00012148 = 1;
 return;
}

/* @@ 0xFFF6DA05 sub_FFF6DA05 | 18B | ghidra | callers(2): sub_FFF6D91D, sub_FFF6D976 */
void sub_FFF6DA05(void)
{
 undefined1 *puVar1;
 undefined1 *puVar2;
 int iVar3;
 puVar2 = &DAT_fff9d0ef;
 puVar1 = &DAT_000120be;
 for (iVar3 = 0x85; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = puVar2 + 1;
 }
 return;
}

/* @@ 0xFFF6DA17 sub_FFF6DA17 | 9B | ghidra | callers(1): sub_FFF44368 */
void sub_FFF6DA17(undefined1 param_1)
{
 DAT_000120be = param_1;
 return;
}

/* @@ 0xFFF6DA20 sub_FFF6DA20 | 13B | ghidra | callers(1): sub_FFF44368 */
void sub_FFF6DA20(undefined1 *param_1)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = &DAT_000120bf;
 for (iVar2 = 0xc; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = *param_1;
  puVar1 = puVar1 + 1;
  param_1 = param_1 + 1;
 }
 return;
}

/* @@ 0xFFF6DA2D sub_FFF6DA2D | 13B | ghidra | callers(1): sub_FFF44368 */
void sub_FFF6DA2D(undefined1 *param_1)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = &DAT_000120cb;
 for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = *param_1;
  puVar1 = puVar1 + 1;
  param_1 = param_1 + 1;
 }
 return;
}

/* @@ 0xFFF6DA3A sub_FFF6DA3A | 13B | ghidra | callers(1): sub_FFF44368 */
void sub_FFF6DA3A(undefined1 *param_1)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = &DAT_000120d3;
 for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = *param_1;
  puVar1 = puVar1 + 1;
  param_1 = param_1 + 1;
 }
 return;
}

