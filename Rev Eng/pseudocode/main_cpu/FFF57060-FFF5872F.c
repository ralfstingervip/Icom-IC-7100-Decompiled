/* @@ 0xFFF57060 sub_FFF57060 | 9B | ghidra | callers(1): sub_FFF1B771 */
void sub_FFF57060(undefined4 param_1)
{
 DAT_00000fc0 = param_1;
 return;
}

/* @@ 0xFFF57069 sub_FFF57069 | 9B | ghidra | callers(0):  */
undefined1 sub_FFF57069(void)
{
 return DAT_0000433c;
}

/* @@ 0xFFF57072 sub_FFF57072 | 9B | ghidra | callers(0):  */
undefined2 sub_FFF57072(void)
{
 return DAT_0000433e;
}

/* @@ 0xFFF5707B sub_FFF5707B | 9B | ghidra | callers(0):  */
undefined2 sub_FFF5707B(void)
{
 return DAT_00004340;
}

/* @@ 0xFFF57084 sub_FFF57084 | 7B | ghidra | callers(0):  */
undefined * sub_FFF57084(void)
{
 return &DAT_00004342;
}

/* @@ 0xFFF5708B sub_FFF5708B | 9B | ghidra | callers(0):  */
void sub_FFF5708B(undefined1 param_1)
{
 DAT_0000433c = param_1;
 return;
}

/* @@ 0xFFF57094 sub_FFF57094 | 104B | ghidra | callers(2): sub_FFF4D838, sub_FFF572B9 */
undefined4
sub_FFF57094(ushort *param_1,ushort *param_2,byte *param_3,uint param_4,undefined4 param_5)
{
 short sVar2;
 bool bVar4;
 uint uVar1;
 ushort uVar3;
 sVar2 = sub_FFF58C53();
 if (sVar2 != 0) {
  do {
   if ((((param_5._1_1_ != '\0') || (bVar4 = sub_FFF58C82((uint)*param_1), bVar4)) &&
     (bVar4 = sub_FFF58D4D((uint)*param_1), bVar4)) &&
    ((uVar1 = sub_FFF58F53(*param_1), param_5._0_1_ == '\0' || (uVar1 == *param_3)))) {
    uVar1 = sub_FFF58F53(*param_1);
    *param_3 = (byte)uVar1;
    return 1;
   }
   uVar3 = sub_FFF1ADA0(*param_1,0,sVar2 - 1,param_4 & 0xff);
   *param_1 = uVar3;
  } while (uVar3 != *param_2);
 }
 return 0;
}

/* @@ 0xFFF570FC sub_FFF570FC | 72B | ghidra | callers(3): sub_FFF4D2AB, sub_FFF4D8B5, sub_FFF4D9CC */
undefined4 sub_FFF570FC(byte *param_1,byte *param_2,char param_3,uint param_4)
{
 byte bVar3;
 int iVar1;
 ushort uVar2;
 bVar3 = sub_FFF5AE91('\0');
 if (bVar3 != 0) {
  do {
   if ((param_3 != '\0') || (iVar1 = sub_FFF5AEE3((uint)*param_1), iVar1 == 0)) {
    return 1;
   }
   uVar2 = sub_FFF1ADA0((ushort)*param_1,0,bVar3 - 1 & 0xff,param_4 & 0xff);
   *param_1 = (byte)uVar2;
  } while ((byte)uVar2 != *param_2);
 }
 return 0;
}

/* @@ 0xFFF57144 sub_FFF57144 | 94B | ghidra | callers(3): sub_FFF4D8DB, sub_FFF4DA2B, sub_FFF576AD */
undefined4
sub_FFF57144(ushort *param_1,ushort *param_2,uint param_3,uint param_4,undefined4 param_5)
{
 short sVar3;
 uint uVar1;
 ushort uVar4;
 bool bVar5;
 uint uVar2;
 ushort uVar6;
 uVar1 = param_3 & 0xff;
 if (param_5._0_1_ == '\0') {
  uVar6 = 0;
  uVar4 = sub_FFF58C53();
  uVar1 = (uint)uVar4;
 }
 else {
  if (0x18 < uVar1) {
   return 0;
  }
  uVar6 = sub_FFF58F84(uVar1);
  sVar3 = sub_FFF58F90(uVar1);
  uVar1 = (uint)sVar3;
 }
 if (uVar1 != 0) {
  uVar2 = (uint)*param_1;
  do {
   bVar5 = sub_FFF58D65(uVar2);
   if (bVar5) {
    return 1;
   }
   uVar4 = sub_FFF1ADA0(*param_1,uVar6,(short)uVar1 - 1,param_4 & 0xff);
   uVar2 = (uint)uVar4;
   *param_1 = uVar4;
  } while (uVar2 != *param_2);
 }
 return 0;
}

/* @@ 0xFFF571A2 sub_FFF571A2 | 13B | ghidra | callers(1): sub_FFF4D377 */
void sub_FFF571A2(undefined1 *param_1)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = &DAT_0000f709;
 for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = *param_1;
  puVar1 = puVar1 + 1;
  param_1 = param_1 + 1;
 }
 return;
}

/* @@ 0xFFF571AF sub_FFF571AF | 11B | ghidra | callers(11): sub_FFF4CB27, sub_FFF4CB2B, sub_FFF4CB7D, sub_FFF4CBF0, sub_FFF4D683 */
undefined1 sub_FFF571AF(void)
{
 return *(undefined1 *)(DAT_00000fc0 + 3);
}

/* @@ 0xFFF571BA sub_FFF571BA | 50B | ghidra | callers(1): sub_FFF4CB2B */
bool sub_FFF571BA(void)
{
 bool bVar1;
 if (*(char *)(DAT_00000fc0 + 3) == '\0') {
  *(undefined1 *)(DAT_00000fc0 + 3) = 1;
 }
 else {
  *(undefined1 *)(DAT_00000fc0 + 3) = 0;
 }
 bVar1 = sub_FFF57845('\0');
 return bVar1;
}

/* @@ 0xFFF571D3 sub_FFF571D3 | 11B | ghidra | callers(1): sub_FFF4D0D3 */
undefined1 sub_FFF571D3(void)
{
 return *(undefined1 *)(DAT_00000fc0 + 4);
}

/* @@ 0xFFF571DE sub_FFF571DE | 11B | ghidra | callers(0):  */
void sub_FFF571DE(undefined1 param_1)
{
 *(undefined1 *)(DAT_00000fc0 + 4) = param_1;
 return;
}

/* @@ 0xFFF571E9 sub_FFF571E9 | 12B | ghidra | callers(6): sub_FFF37FCC, sub_FFF4D0DD, sub_FFF4D812, sub_FFF4D838, sub_FFF4DB72 */
undefined1 sub_FFF571E9(void)
{
 return *(undefined1 *)(DAT_00000fc0 + 0x43);
}

/* @@ 0xFFF571F5 sub_FFF571F5 | 12B | ghidra | callers(2): sub_FFF4D0E1, sub_FFF57360 */
void sub_FFF571F5(undefined1 param_1)
{
 *(undefined1 *)(DAT_00000fc0 + 0x43) = param_1;
 return;
}

/* @@ 0xFFF57201 sub_FFF57201 | 13B | ghidra | callers(9): sub_FFF4D115, sub_FFF4D822, sub_FFF4D838, sub_FFF57275, sub_FFF572B9 */
undefined2 sub_FFF57201(void)
{
 return *(undefined2 *)(DAT_00000fc0 + 5);
}

/* @@ 0xFFF5720E sub_FFF5720E | 13B | ghidra | callers(6): sub_FFF4D119, sub_FFF4D838, sub_FFF4DB72, sub_FFF572B9, sub_FFF57360 */
void sub_FFF5720E(undefined2 param_1)
{
 *(undefined2 *)(DAT_00000fc0 + 5) = param_1;
 return;
}

/* @@ 0xFFF5721B sub_FFF5721B | 20B | ghidra | callers(4): sub_FFF4D1E1, sub_FFF4D838, sub_FFF4DB72, sub_FFF572B9 */
void sub_FFF5721B(void)
{
 sub_FFF58FDE(DAT_00000fc0 + 7);
 return;
}

/* @@ 0xFFF5722F sub_FFF5722F | 22B | ghidra | callers(0):  */
void sub_FFF5722F(undefined1 *param_1,uint param_2)
{
 undefined1 *puVar1;
 uint uVar2;
 uVar2 = param_2 & 0xff;
 if (8 < uVar2) {
  uVar2 = 8;
 }
 puVar1 = (undefined1 *)(DAT_00000fc0 + 0x29);
 for (; uVar2 != 0; uVar2 = uVar2 - 1) {
  *param_1 = *puVar1;
  param_1 = param_1 + 1;
  puVar1 = puVar1 + 1;
 }
 return;
}

/* @@ 0xFFF57245 sub_FFF57245 | 24B | ghidra | callers(0):  */
void sub_FFF57245(undefined1 *param_1,uint param_2)
{
 undefined1 *puVar1;
 uint uVar2;
 uVar2 = param_2 & 0xff;
 if (0x10 < uVar2) {
  uVar2 = 0x10;
 }
 puVar1 = (undefined1 *)(DAT_00000fc0 + 0x11);
 for (; uVar2 != 0; uVar2 = uVar2 - 1) {
  *param_1 = *puVar1;
  param_1 = param_1 + 1;
  puVar1 = puVar1 + 1;
 }
 return;
}

/* @@ 0xFFF5725D sub_FFF5725D | 13B | ghidra | callers(1): sub_FFF4D80A */
undefined4 sub_FFF5725D(void)
{
 return *(undefined4 *)(DAT_00000fc0 + 7);
}

/* @@ 0xFFF5726A sub_FFF5726A | 11B | ghidra | callers(1): sub_FFF4D80E */
undefined1 sub_FFF5726A(void)
{
 return *(undefined1 *)(DAT_00000fc0 + 0x10);
}

/* @@ 0xFFF57275 sub_FFF57275 | 68B | ghidra | callers(3): sub_FFF4CB17, sub_FFF4D2B3, sub_FFF572B9 */
undefined4 sub_FFF57275(void)
{
 ushort uVar3;
 uint uVar1;
 bool bVar4;
 int iVar2;
 undefined4 uVar5;
 char acStack_14 [8];
 uVar3 = sub_FFF57201();
 uVar1 = (uint)uVar3;
 uVar3 = sub_FFF58C53();
 uVar5 = 1;
 if (uVar1 < uVar3) {
  bVar4 = sub_FFF58D4D(uVar1);
  if (bVar4) {
   sub_FFF58EA6(acStack_14,uVar1);
   iVar2 = sub_FFF7B5FB(acStack_14,(char *)(DAT_00000fc0 + 0x29),8);
   if (iVar2 == 0) {
    uVar5 = 0;
   }
  }
 }
 return uVar5;
}

/* @@ 0xFFF572B9 sub_FFF572B9 | 167B | ghidra | callers(1): sub_FFF4C9CA */
bool sub_FFF572B9(void)
{
 int iVar1;
 bool bVar2;
 int iVar3;
 uint uVar4;
 undefined2 uVar5;
 byte local_14 [4];
 ushort local_10 [2];
 ushort local_c [2];
 uVar4 = 0xfff572c2;
 iVar1 = sub_FFF57275();
 iVar3 = 0;
 if (iVar1 == 0) {
  local_c[0] = sub_FFF57201();
  local_14[0] = sub_FFF571E9();
  local_10[0] = local_c[0];
  uVar4 = 0xfff572e4;
  bVar2 = sub_FFF58C82((uint)local_c[0]);
  if (bVar2) goto LAB_fff57309;
  uVar4 = CONCAT22(1,(short)uVar4);
  iVar3 = sub_FFF57094(local_c,local_10,local_14,1,uVar4);
  if (local_10[0] == local_c[0]) goto LAB_fff57309;
  local_c[0] = local_10[0];
 }
 else {
  local_c[0] = 0;
  local_14[0] = 0;
  local_10[0] = 0;
LAB_fff57309:
  uVar5 = (undefined2)uVar4;
  if (iVar3 == 1) {
   iVar1 = 1;
   goto LAB_fff57324;
  }
 }
 uVar4 = uVar4 & 0xffff;
 iVar1 = sub_FFF57094(local_c,local_10,local_14,1,uVar4);
 uVar5 = (undefined2)uVar4;
LAB_fff57324:
 if (iVar1 == 1) {
  iVar1 = 1;
 }
 else {
  local_c[0] = local_10[0];
  iVar1 = sub_FFF57094(local_c,local_10,local_14,1,CONCAT22(1,uVar5));
 }
 if (iVar1 == 1) {
  sub_FFF5720E(local_c[0]);
  sub_FFF5721B();
 }
 else {
  sub_FFF5720E(0xffff);
 }
 return iVar1 != 1;
}

/* @@ 0xFFF57360 sub_FFF57360 | 60B | ghidra | callers(1): sub_FFF59035 */
void sub_FFF57360(uint param_1)
{
 ushort uVar2;
 uint uVar1;
 ushort uVar3;
 uVar2 = sub_FFF57201();
 uVar1 = (uint)uVar2;
 uVar3 = sub_FFF58C53();
 if (((uVar3 == 0) || (uVar3 + 1 <= uVar1)) || (uVar1 == (param_1 & 0xffff))) {
  sub_FFF5720E(0xffff);
  sub_FFF571F5(0);
  return;
 }
 if ((param_1 & 0xffff) < uVar1) {
  uVar2 = uVar2 - 1;
 }
 sub_FFF5720E(uVar2);
 return;
}

/* @@ 0xFFF5739C sub_FFF5739C | 65B | ghidra | callers(2): sub_FFF57EA9, sub_FFF59139 */
void sub_FFF5739C(void)
{
 ushort uVar1;
 ushort uVar2;
 ushort uVar3;
 ushort uVar4;
 uVar2 = DAT_0000433a;
 uVar1 = DAT_00004338;
 uVar3 = sub_FFF57201();
 uVar4 = sub_FFF58C53();
 if (uVar3 < uVar4) {
  uVar4 = uVar2;
  if (uVar1 != uVar3) {
   if ((uVar3 < uVar1) && (uVar2 <= uVar3)) {
    uVar4 = uVar3 + 1;
   }
   else {
    uVar4 = uVar3;
    if ((uVar1 < uVar3) && (uVar3 <= uVar2)) {
     uVar4 = uVar3 - 1;
    }
   }
  }
  sub_FFF5720E(uVar4);
 }
 return;
}

/* @@ 0xFFF573DD sub_FFF573DD | 40B | ghidra | callers(6): sub_FFF4D14F, sub_FFF4D2AB, sub_FFF4D8B5, sub_FFF4D907, sub_FFF4D9CC | strings:          */
undefined4 sub_FFF573DD(void)
{
 int iVar1;
 if ((*(char *)(DAT_00000fc0 + 0x38) == 'G') &&
  (iVar1 = sub_FFF7B5FB((char *)(DAT_00000fc0 + 0x29),"        ",8), iVar1 != 0)) {
  return 1;
 }
 return 0;
}

/* @@ 0xFFF57405 sub_FFF57405 | 12B | ghidra | callers(20): sub_FFF4D1E5, sub_FFF4D2AB, sub_FFF4D2B3, sub_FFF4D69D, sub_FFF4D6DB */
undefined1 sub_FFF57405(void)
{
 return *(undefined1 *)(DAT_00000fc0 + 0x46);
}

/* @@ 0xFFF57411 sub_FFF57411 | 12B | ghidra | callers(6): sub_FFF4D1E9, sub_FFF4D2AB, sub_FFF5763B, sub_FFF57661, sub_FFF576AD */
uint sub_FFF57411(byte param_1)
{
 *(byte *)(DAT_00000fc0 + 0x46) = param_1;
 return (uint)param_1;
}

/* @@ 0xFFF5741D sub_FFF5741D | 12B | ghidra | callers(3): sub_FFF4D1EF, sub_FFF4D7AF, sub_FFF4DBB2 */
undefined1 sub_FFF5741D(void)
{
 return *(undefined1 *)(DAT_00000fc0 + 0x97);
}

/* @@ 0xFFF57429 sub_FFF57429 | 12B | ghidra | callers(2): sub_FFF4D220, sub_FFF57661 */
void sub_FFF57429(undefined1 param_1)
{
 *(undefined1 *)(DAT_00000fc0 + 0x97) = param_1;
 return;
}

/* @@ 0xFFF57435 sub_FFF57435 | 14B | ghidra | callers(6): sub_FFF4D23C, sub_FFF4D7BF, sub_FFF4DA2B, sub_FFF57661, sub_FFF576AD */
undefined2 sub_FFF57435(void)
{
 return *(undefined2 *)(DAT_00000fc0 + 0x49);
}

/* @@ 0xFFF57443 sub_FFF57443 | 14B | ghidra | callers(6): sub_FFF4D26C, sub_FFF4D907, sub_FFF4DA2B, sub_FFF4DBB2, sub_FFF57661 */
uint sub_FFF57443(ushort param_1)
{
 *(ushort *)(DAT_00000fc0 + 0x49) = param_1;
 return (uint)param_1;
}

/* @@ 0xFFF57451 sub_FFF57451 | 12B | ghidra | callers(5): sub_FFF4D23C, sub_FFF4D2AB, sub_FFF4D7BF, sub_FFF4D9CC, sub_FFF5772B */
undefined1 sub_FFF57451(void)
{
 return *(undefined1 *)(DAT_00000fc0 + 0x48);
}

/* @@ 0xFFF5745D sub_FFF5745D | 12B | ghidra | callers(5): sub_FFF4D26C, sub_FFF4D2AB, sub_FFF4D907, sub_FFF4D9CC, sub_FFF5772B */
uint sub_FFF5745D(byte param_1)
{
 *(byte *)(DAT_00000fc0 + 0x48) = param_1;
 return (uint)param_1;
}

/* @@ 0xFFF57469 sub_FFF57469 | 282B | ghidra | callers(6): sub_FFF4D28F, sub_FFF4D2AB, sub_FFF5763B, sub_FFF57661, sub_FFF576AD | strings: CQCQCQ   */
undefined1 * sub_FFF57469(undefined1 *param_1)
{
 char cVar1;
 undefined1 *puVar2;
 bool bVar3;
 undefined1 *puVar4;
 int iVar5;
 cVar1 = *(char *)(DAT_00000fc0 + 0x46);
 if (cVar1 == '\0') {
  puVar4 = &aCqcqcq_0;
  puVar2 = (undefined1 *)(DAT_00000fc0 + 0x7d);
  for (iVar5 = 8; iVar5 != 0; iVar5 = iVar5 + -1) {
   *puVar2 = *puVar4;
   puVar2 = puVar2 + 1;
   puVar4 = puVar4 + 1;
  }
  puVar2 = (undefined1 *)(DAT_00000fc0 + 0x65);
  for (iVar5 = 0x10; iVar5 != 0; iVar5 = iVar5 + -1) {
   *puVar2 = 0x20;
   puVar2 = puVar2 + 1;
  }
  return puVar2;
 }
 if (cVar1 == '\x01') {
  puVar2 = (undefined1 *)sub_FFF58FDE(DAT_00000fc0 + 0x5b);
  return puVar2;
 }
 if (cVar1 == '\x02') {
  sub_FFF5AE35((undefined1 *)(DAT_00000fc0 + 0x7d),(uint)*(byte *)(DAT_00000fc0 + 0x48));
  bVar3 = sub_FFF5AE5E((undefined1 *)(DAT_00000fc0 + 0x65),(uint)*(byte *)(DAT_00000fc0 + 0x48));
  return (undefined1 *)(uint)bVar3;
 }
 if (cVar1 == '\x03') {
  puVar4 = &DAT_0000f709;
  puVar2 = (undefined1 *)(DAT_00000fc0 + 0x7d);
  for (iVar5 = 8; iVar5 != 0; iVar5 = iVar5 + -1) {
   *puVar2 = *puVar4;
   puVar2 = puVar2 + 1;
   puVar4 = puVar4 + 1;
  }
  puVar2 = (undefined1 *)(DAT_00000fc0 + 0x65);
  for (iVar5 = 0x10; iVar5 != 0; iVar5 = iVar5 + -1) {
   *puVar2 = 0x20;
   puVar2 = puVar2 + 1;
  }
  return puVar2;
 }
 if (cVar1 == '\x04') {
  puVar4 = &DAT_0000f709;
  puVar2 = (undefined1 *)(DAT_00000fc0 + 0x7d);
  for (iVar5 = 8; iVar5 != 0; iVar5 = iVar5 + -1) {
   *puVar2 = *puVar4;
   puVar2 = puVar2 + 1;
   puVar4 = puVar4 + 1;
  }
  puVar2 = (undefined1 *)(DAT_00000fc0 + 0x65);
  for (iVar5 = 0x10; iVar5 != 0; iVar5 = iVar5 + -1) {
   *puVar2 = 0x20;
   puVar2 = puVar2 + 1;
  }
  return puVar2;
 }
 if (cVar1 == '\x05') {
  puVar2 = (undefined1 *)(DAT_00000fc0 + 0x7d);
  puVar4 = (undefined1 *)(DAT_00000fc0 + 0x4b);
  for (iVar5 = 8; iVar5 != 0; iVar5 = iVar5 + -1) {
   *puVar2 = *puVar4;
   puVar2 = puVar2 + 1;
   puVar4 = puVar4 + 1;
  }
  puVar2 = (undefined1 *)(DAT_00000fc0 + 0x65);
  for (iVar5 = 0x10; iVar5 != 0; iVar5 = iVar5 + -1) {
   *puVar2 = 0x20;
   puVar2 = puVar2 + 1;
  }
  return puVar2;
 }
 if (cVar1 == '\x06') {
  puVar2 = (undefined1 *)(DAT_00000fc0 + 0x7d);
  puVar4 = (undefined1 *)(DAT_00000fc0 + 0x53);
  for (iVar5 = 8; iVar5 != 0; iVar5 = iVar5 + -1) {
   *puVar2 = *puVar4;
   puVar2 = puVar2 + 1;
   puVar4 = puVar4 + 1;
  }
  param_1 = (undefined1 *)(DAT_00000fc0 + 0x65);
  for (iVar5 = 0x10; iVar5 != 0; iVar5 = iVar5 + -1) {
   *param_1 = 0x20;
   param_1 = param_1 + 1;
  }
 }
 return param_1;
}

/* @@ 0xFFF57583 sub_FFF57583 | 22B | ghidra | callers(4): sub_FFF4D2B3, sub_FFF4D72C, sub_FFF4D907, sub_FFF4DA8B */
void sub_FFF57583(undefined1 *param_1,uint param_2)
{
 undefined1 *puVar1;
 uint uVar2;
 uVar2 = param_2 & 0xff;
 if (8 < uVar2) {
  uVar2 = 8;
 }
 puVar1 = (undefined1 *)(DAT_00000fc0 + 0x7d);
 for (; uVar2 != 0; uVar2 = uVar2 - 1) {
  *param_1 = *puVar1;
  param_1 = param_1 + 1;
  puVar1 = puVar1 + 1;
 }
 return;
}

/* @@ 0xFFF57599 sub_FFF57599 | 24B | ghidra | callers(1): sub_FFF4D765 */
void sub_FFF57599(undefined1 *param_1,uint param_2)
{
 undefined1 *puVar1;
 uint uVar2;
 uVar2 = param_2 & 0xff;
 if (0x10 < uVar2) {
  uVar2 = 0x10;
 }
 puVar1 = (undefined1 *)(DAT_00000fc0 + 0x65);
 for (; uVar2 != 0; uVar2 = uVar2 - 1) {
  *param_1 = *puVar1;
  param_1 = param_1 + 1;
  puVar1 = puVar1 + 1;
 }
 return;
}

/* @@ 0xFFF575B1 sub_FFF575B1 | 120B | ghidra | callers(3): sub_FFF57629, sub_FFF5763B, sub_FFF5785E | strings:          */
char sub_FFF575B1(char param_1)
{
 int iVar1;
 if (*(int *)(DAT_00000fc0 + 7) != 0) {
  if (((*(char *)(DAT_00000fc0 + 0x38) != 'G') ||
    (iVar1 = sub_FFF7B5FB((char *)(DAT_00000fc0 + 0x29),"        ",8), iVar1 == 0)) &&
   (((param_1 == '\x01' || (param_1 == '\x06')) ||
    ((((param_1 == '\x02' || (param_1 == '\x03')) || (param_1 == '\x04')) &&
    (*(char *)(DAT_00000fc0 + 0x7d) == '/')))))) {
   param_1 = '\0';
  }
  if ((param_1 == '\x01') &&
   ((*(char *)(DAT_00000fc0 + 0x8c) != 'G' ||
    (iVar1 = sub_FFF7B5FB((char *)(DAT_00000fc0 + 0x7d),"        ",8), iVar1 == 0)))) {
   param_1 = '\0';
  }
 }
 return param_1;
}

/* @@ 0xFFF57629 sub_FFF57629 | 18B | ghidra | callers(3): sub_FFF4D6DB, sub_FFF4D72C, sub_FFF4D765 */
bool sub_FFF57629(void)
{
 byte bVar1;
 char cVar2;
 bVar1 = sub_FFF57405();
 cVar2 = sub_FFF575B1(bVar1);
 return (int)cVar2 != (uint)bVar1;
}

/* @@ 0xFFF5763B sub_FFF5763B | 38B | ghidra | callers(1): sub_FFF4C9CA */
void sub_FFF5763B(void)
{
 byte bVar2;
 char cVar3;
 undefined1 *puVar1;
 if (*(int *)(DAT_00000fc0 + 7) != 0) {
  bVar2 = sub_FFF57405();
  cVar3 = sub_FFF575B1(bVar2);
  if ((int)cVar3 != (uint)bVar2) {
   puVar1 = (undefined1 *)sub_FFF57411(cVar3);
   sub_FFF57469(puVar1);
  }
 }
 return;
}

/* @@ 0xFFF57661 sub_FFF57661 | 76B | ghidra | callers(1): sub_FFF59035 */
void sub_FFF57661(uint param_1)
{
 ushort uVar3;
 uint uVar1;
 ushort uVar4;
 char cVar5;
 undefined1 *puVar2;
 uVar3 = sub_FFF57435();
 uVar1 = (uint)uVar3;
 uVar4 = sub_FFF58C53();
 if ((((param_1 & 0xffff) == uVar1) || (uVar4 == 0)) || (uVar4 + 1 <= uVar1)) {
  sub_FFF57443(0xffff);
  sub_FFF57429(0);
  cVar5 = sub_FFF57405();
  if (cVar5 == '\x01') {
   puVar2 = (undefined1 *)sub_FFF57411(0);
   sub_FFF57469(puVar2);
   return;
  }
 }
 else if ((param_1 & 0xffff) < uVar1) {
  sub_FFF57443(uVar3 - 1);
 }
 return;
}

/* @@ 0xFFF576AD sub_FFF576AD | 126B | ghidra | callers(2): sub_FFF57EA9, sub_FFF59139 */
void sub_FFF576AD(void)
{
 ushort uVar1;
 ushort uVar2;
 ushort uVar6;
 ushort uVar7;
 uint uVar3;
 int iVar4;
 byte bVar8;
 undefined1 *puVar5;
 uint uVar9;
 ushort local_14 [2];
 ushort local_10 [2];
 uVar2 = DAT_0000433a;
 uVar1 = DAT_00004338;
 uVar6 = sub_FFF57435();
 local_10[0] = uVar6;
 uVar7 = sub_FFF58C53();
 if (uVar6 < uVar7) {
  if (uVar1 == local_10[0]) {
   local_10[0] = uVar2;
   local_14[0] = uVar2;
   uVar9 = 0xfff576dc;
   uVar3 = sub_FFF58F53(uVar2);
   iVar4 = sub_FFF57144(local_10,local_14,uVar3,1,uVar9 & 0xffffff);
   if (iVar4 == 1) {
    puVar5 = (undefined1 *)sub_FFF57443(local_10[0]);
   }
   else {
    bVar8 = sub_FFF57405();
    puVar5 = (undefined1 *)(uint)bVar8;
    if (puVar5 == (undefined1 *)0x1) {
     puVar5 = (undefined1 *)sub_FFF57411(0);
    }
   }
   sub_FFF57469(puVar5);
   return;
  }
  if ((local_10[0] < uVar1) && (uVar2 <= local_10[0])) {
   local_10[0] = local_10[0] + 1;
  }
  else {
   if (local_10[0] <= uVar1) {
    return;
   }
   if (uVar2 < local_10[0]) {
    return;
   }
   local_10[0] = local_10[0] - 1;
  }
  sub_FFF57443(local_10[0]);
 }
 return;
}

/* @@ 0xFFF5772B sub_FFF5772B | 71B | ghidra | callers(1): sub_FFF4D2A5 */
void sub_FFF5772B(uint param_1)
{
 byte bVar3;
 uint uVar1;
 byte bVar4;
 char cVar5;
 undefined1 *puVar2;
 bVar3 = sub_FFF57451();
 uVar1 = (uint)bVar3;
 bVar4 = sub_FFF5AE91('\0');
 if ((((param_1 & 0xff) == uVar1) || (bVar4 == 0)) || (bVar4 + 1 <= uVar1)) {
  sub_FFF5745D(0xff);
  cVar5 = sub_FFF57405();
  if (cVar5 == '\x02') {
   puVar2 = (undefined1 *)sub_FFF57411(0);
   sub_FFF57469(puVar2);
   return;
  }
 }
 else if ((param_1 & 0xff) < uVar1) {
  sub_FFF5745D(bVar3 - 1);
 }
 return;
}

/* @@ 0xFFF57772 sub_FFF57772 | 112B | ghidra | callers(0):  */
void sub_FFF57772(byte param_1,byte param_2)
{
 byte bVar4;
 byte bVar5;
 undefined4 uVar1;
 int iVar2;
 undefined1 *puVar3;
 byte local_14 [4];
 byte local_10 [4];
 bVar4 = sub_FFF57451();
 local_10[0] = bVar4;
 bVar5 = sub_FFF5AE91('\0');
 if (bVar4 < bVar5) {
  if (param_1 == local_10[0]) {
   local_14[0] = param_2;
   local_10[0] = param_2;
   uVar1 = sub_FFF573DD();
   iVar2 = sub_FFF570FC(local_10,local_14,(char)uVar1,1);
   if (iVar2 == 1) {
    puVar3 = (undefined1 *)sub_FFF5745D(local_10[0]);
   }
   else {
    bVar4 = sub_FFF57405();
    puVar3 = (undefined1 *)(uint)bVar4;
    if (puVar3 == (undefined1 *)0x2) {
     puVar3 = (undefined1 *)sub_FFF57411(0);
    }
   }
   sub_FFF57469(puVar3);
   return;
  }
  if ((local_10[0] < param_1) && (param_2 <= local_10[0])) {
   local_10[0] = local_10[0] + 1;
  }
  else {
   if (local_10[0] <= param_1) {
    return;
   }
   if (param_2 < local_10[0]) {
    return;
   }
   local_10[0] = local_10[0] - 1;
  }
  sub_FFF5745D(local_10[0]);
 }
 return;
}

/* @@ 0xFFF577E2 sub_FFF577E2 | 12B | ghidra | callers(1): sub_FFF4D29D */
int sub_FFF577E2(void)
{
 return DAT_00000fc0 + 0x4b;
}

/* @@ 0xFFF577EE sub_FFF577EE | 12B | ghidra | callers(1): sub_FFF4D2A1 */
int sub_FFF577EE(void)
{
 return DAT_00000fc0 + 0x53;
}

/* @@ 0xFFF577FA sub_FFF577FA | 11B | ghidra | callers(1): sub_FFF57811 */
void sub_FFF577FA(undefined1 param_1)
{
 *(undefined1 *)(DAT_00000fc0 + 0x10) = param_1;
 return;
}

/* @@ 0xFFF57805 sub_FFF57805 | 12B | ghidra | callers(1): sub_FFF57811 */
void sub_FFF57805(undefined1 param_1)
{
 *(undefined1 *)(DAT_00000fc0 + 100) = param_1;
 return;
}

/* @@ 0xFFF57811 sub_FFF57811 | 52B | ghidra | callers(2): sub_FFF58C9A, sub_FFF58CD1 */
void sub_FFF57811(ushort param_1,ushort param_2,undefined1 param_3)
{
 ushort uVar1;
 char cVar2;
 uVar1 = sub_FFF57201();
 if ((param_1 <= uVar1) && (uVar1 <= param_2)) {
  sub_FFF577FA(param_3);
 }
 cVar2 = sub_FFF57405();
 if (((cVar2 == '\x01') && (uVar1 = sub_FFF57435(), param_1 <= uVar1)) && (uVar1 <= param_2)) {
  sub_FFF57805(param_3);
 }
 return;
}

/* @@ 0xFFF57845 sub_FFF57845 | 25B | ghidra | callers(0):  */
bool sub_FFF57845(char param_1)
{
 bool bVar1;
 bVar1 = false;
 if ((param_1 == '\0') || (bVar1 = sub_FFF572B9(), !bVar1)) {
  sub_FFF5763B();
 }
 return bVar1;
}

/* @@ 0xFFF5785E sub_FFF5785E | 456B | ghidra | callers(1): sub_FFF4CA6D | strings:         ; CQCQCQ   */
void sub_FFF5785E(int *param_1)
{
 bool bVar1;
 ushort uVar3;
 ushort uVar4;
 char cVar5;
 bool bVar6;
 undefined1 *puVar2;
 undefined1 *puVar7;
 int iVar8;
 uVar3 = sub_FFF57201();
 uVar4 = sub_FFF58C53();
 if ((uVar4 <= uVar3) && (*(int *)(DAT_00000fc0 + 7) == 0)) {
  puVar2 = (undefined1 *)*param_1;
  for (iVar8 = 8; iVar8 != 0; iVar8 = iVar8 + -1) {
   *puVar2 = 0x20;
   puVar2 = puVar2 + 1;
  }
  puVar2 = (undefined1 *)param_1[1];
  for (iVar8 = 8; iVar8 != 0; iVar8 = iVar8 + -1) {
   *puVar2 = 0x20;
   puVar2 = puVar2 + 1;
  }
  puVar2 = (undefined1 *)param_1[2];
  for (iVar8 = 8; iVar8 != 0; iVar8 = iVar8 + -1) {
   *puVar2 = 0x20;
   puVar2 = puVar2 + 1;
  }
  return;
 }
 cVar5 = sub_FFF57405();
 bVar1 = false;
 if ((*(char *)(DAT_00000fc0 + 0x38) == 'G') &&
  (iVar8 = sub_FFF7B5FB((char *)(DAT_00000fc0 + 0x29),"        ",8), iVar8 != 0)) {
  bVar1 = true;
 }
 bVar6 = sub_FFF5A82B();
 if (bVar6) {
  sub_FFF5A820((undefined1 *)*param_1);
 }
 else {
  cVar5 = sub_FFF575B1(cVar5);
  if (cVar5 == '\x02') {
   puVar2 = (undefined1 *)*param_1;
   puVar7 = (undefined1 *)(DAT_00000fc0 + 0x7d);
   for (iVar8 = 8; iVar8 != 0; iVar8 = iVar8 + -1) {
    *puVar2 = *puVar7;
    puVar2 = puVar2 + 1;
    puVar7 = puVar7 + 1;
   }
  }
  else if (cVar5 == '\x01') {
   *(undefined1 *)*param_1 = 0x2f;
   puVar2 = (undefined1 *)*param_1;
   puVar7 = (undefined1 *)(DAT_00000fc0 + 0x7d);
   for (iVar8 = 6; puVar2 = puVar2 + 1, iVar8 != 0; iVar8 = iVar8 + -1) {
    *puVar2 = *puVar7;
    puVar7 = puVar7 + 1;
   }
   *(undefined1 *)(*param_1 + 7) = *(undefined1 *)(DAT_00000fc0 + 0x84);
  }
  else if (cVar5 == '\x03') {
   puVar2 = (undefined1 *)*param_1;
   puVar7 = (undefined1 *)(DAT_00000fc0 + 0x7d);
   for (iVar8 = 8; iVar8 != 0; iVar8 = iVar8 + -1) {
    *puVar2 = *puVar7;
    puVar2 = puVar2 + 1;
    puVar7 = puVar7 + 1;
   }
  }
  else if (cVar5 == '\x04') {
   puVar2 = (undefined1 *)*param_1;
   puVar7 = (undefined1 *)(DAT_00000fc0 + 0x7d);
   for (iVar8 = 8; iVar8 != 0; iVar8 = iVar8 + -1) {
    *puVar2 = *puVar7;
    puVar2 = puVar2 + 1;
    puVar7 = puVar7 + 1;
   }
  }
  else if (cVar5 == '\x06') {
   iVar8 = sub_FFF7B5FB((char *)(DAT_00000fc0 + 0x7d),"CQCQCQ  ",8);
   if (iVar8 == 0) {
    puVar2 = (undefined1 *)*param_1;
    puVar7 = (undefined1 *)(DAT_00000fc0 + 0x7d);
    for (iVar8 = 8; iVar8 != 0; iVar8 = iVar8 + -1) {
     *puVar2 = *puVar7;
     puVar2 = puVar2 + 1;
     puVar7 = puVar7 + 1;
    }
    bVar1 = false;
   }
   else {
    puVar2 = (undefined1 *)*param_1;
    if (*(char *)(DAT_00000fc0 + 0x7d) == '/') {
     puVar7 = (undefined1 *)(DAT_00000fc0 + 0x7d);
     for (iVar8 = 8; iVar8 != 0; iVar8 = iVar8 + -1) {
      *puVar2 = *puVar7;
      puVar2 = puVar2 + 1;
      puVar7 = puVar7 + 1;
     }
    }
    else {
     *puVar2 = 0x2f;
     puVar2 = (undefined1 *)*param_1;
     puVar7 = (undefined1 *)(DAT_00000fc0 + 0x7d);
     for (iVar8 = 6; puVar2 = puVar2 + 1, iVar8 != 0; iVar8 = iVar8 + -1) {
      *puVar2 = *puVar7;
      puVar7 = puVar7 + 1;
     }
     *(undefined1 *)(*param_1 + 7) = *(undefined1 *)(DAT_00000fc0 + 0x84);
    }
   }
  }
  else if (cVar5 == '\x05') {
   iVar8 = sub_FFF7B5FB((char *)(DAT_00000fc0 + 0x7d),"CQCQCQ  ",8);
   if (iVar8 == 0) {
    bVar1 = false;
   }
   puVar2 = (undefined1 *)*param_1;
   puVar7 = (undefined1 *)(DAT_00000fc0 + 0x7d);
   for (iVar8 = 8; iVar8 != 0; iVar8 = iVar8 + -1) {
    *puVar2 = *puVar7;
    puVar2 = puVar2 + 1;
    puVar7 = puVar7 + 1;
   }
  }
  else {
   puVar2 = (undefined1 *)*param_1;
   puVar7 = &aCqcqcq_0;
   bVar1 = false;
   for (iVar8 = 8; iVar8 != 0; iVar8 = iVar8 + -1) {
    *puVar2 = *puVar7;
    puVar2 = puVar2 + 1;
    puVar7 = puVar7 + 1;
   }
  }
 }
 iVar8 = sub_FFF7B5FB((char *)(DAT_00000fc0 + 0x29),"        ",8);
 if (iVar8 == 0) {
  puVar2 = (undefined1 *)param_1[1];
  for (iVar8 = 8; iVar8 != 0; iVar8 = iVar8 + -1) {
   *puVar2 = 0x20;
   puVar2 = puVar2 + 1;
  }
  puVar2 = (undefined1 *)param_1[2];
  for (iVar8 = 8; iVar8 != 0; iVar8 = iVar8 + -1) {
   *puVar2 = 0x20;
   puVar2 = puVar2 + 1;
  }
  return;
 }
 puVar2 = (undefined1 *)param_1[1];
 puVar7 = (undefined1 *)(DAT_00000fc0 + 0x29);
 for (iVar8 = 8; iVar8 != 0; iVar8 = iVar8 + -1) {
  *puVar2 = *puVar7;
  puVar2 = puVar2 + 1;
  puVar7 = puVar7 + 1;
 }
 puVar2 = (undefined1 *)param_1[2];
 if (bVar1) {
  puVar7 = (undefined1 *)(DAT_00000fc0 + 0x31);
  for (iVar8 = 8; iVar8 != 0; iVar8 = iVar8 + -1) {
   *puVar2 = *puVar7;
   puVar2 = puVar2 + 1;
   puVar7 = puVar7 + 1;
  }
  return;
 }
 for (iVar8 = 8; iVar8 != 0; iVar8 = iVar8 + -1) {
  *puVar2 = 0x20;
  puVar2 = puVar2 + 1;
 }
 return;
}

/* @@ 0xFFF57A26 sub_FFF57A26 | 11B | ghidra | callers(2): sub_FFF59139, sub_FFF599DD */
void sub_FFF57A26(undefined2 param_1,undefined2 param_2)
{
 DAT_00004338 = param_1;
 DAT_0000433a = param_2;
 return;
}

/* @@ 0xFFF57A31 sub_FFF57A31 | 39B | ghidra | callers(2): sub_FFF5842A, sub_FFF65B7E */
undefined4 sub_FFF57A31(char *param_1,char *param_2)
{
 int iVar1;
 undefined4 uVar2;
 uVar2 = 0;
 iVar1 = sub_FFF57A58(param_1[7],param_2[7]);
 if ((iVar1 != 0) && (iVar1 = sub_FFF7B5FB(param_1,param_2,7), iVar1 == 0)) {
  uVar2 = 1;
 }
 return uVar2;
}

/* @@ 0xFFF57A58 sub_FFF57A58 | 32B | ghidra | callers(2): sub_FFF4D2B3, sub_FFF57A31 */
undefined4 sub_FFF57A58(char param_1,char param_2)
{
 undefined4 uVar1;
 uVar1 = 0;
 if ((param_1 == param_2) ||
  (((param_1 == 'A' || (param_1 == ' ')) && ((param_2 == 'A' || (param_2 == ' ')))))) {
  uVar1 = 1;
 }
 return uVar1;
}

/* @@ 0xFFF57A78 sub_FFF57A78 | 18B | ghidra | callers(6): sub_FFF110E6, sub_FFF11B43, sub_FFF3DAA5, sub_FFF51DE2, sub_FFF6215A | strings:          */
bool sub_FFF57A78(char *param_1)
{
 int iVar1;
 iVar1 = sub_FFF7B5FB(param_1,"        ",8);
 return iVar1 == 0;
}

/* @@ 0xFFF57A8A sub_FFF57A8A | 18B | ghidra | callers(2): sub_FFF3DAA5, sub_FFF65B7E | strings: CQCQCQ   */
bool sub_FFF57A8A(char *param_1)
{
 int iVar1;
 iVar1 = sub_FFF7B5FB(param_1,"CQCQCQ  ",8);
 return iVar1 == 0;
}

/* @@ 0xFFF57A9C sub_FFF57A9C | 9B | ghidra | callers(1): sub_FFF65B7E */
bool sub_FFF57A9C(int param_1)
{
 return *(char *)(param_1 + 7) == 'G';
}

/* @@ 0xFFF57AA5 sub_FFF57AA5 | 18B | ghidra | callers(2): sub_FFF65B7E, sub_FFF6F2B1 | strings: DIRECT   */
bool sub_FFF57AA5(char *param_1)
{
 int iVar1;
 iVar1 = sub_FFF7B5FB(param_1,"DIRECT  ",8);
 return iVar1 == 0;
}

/* @@ 0xFFF57AB7 sub_FFF57AB7 | 22B | ghidra | callers(4): sub_FFF33682, sub_FFF4B9FF, sub_FFF4C433, sub_FFF53336 */
void sub_FFF57AB7(undefined1 *param_1,undefined1 *param_2)
{
 undefined1 *puVar1;
 undefined1 *puVar2;
 int iVar3;
 puVar1 = param_1;
 puVar2 = param_2;
 for (iVar3 = 6; puVar2 = puVar2 + 1, iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *puVar2;
  puVar1 = puVar1 + 1;
 }
 param_1[6] = 0x20;
 param_1[7] = param_2[7];
 return;
}

/* @@ 0xFFF57ACD sub_FFF57ACD | 42B | ghidra | callers(2): sub_FFF4D2B3, sub_FFF65B7E */
void sub_FFF57ACD(undefined1 *param_1,undefined1 *param_2)
{
 undefined1 *puVar1;
 int iVar2;
 undefined1 *puVar3;
 puVar3 = param_1 + 1;
 iVar2 = 6;
 if ((int)param_2 < (int)puVar3) {
  puVar3 = param_1 + 6;
  puVar1 = param_2 + 5;
  for (; iVar2 != 0; iVar2 = iVar2 + -1) {
   *puVar3 = *puVar1;
   puVar3 = puVar3 + -1;
   puVar1 = puVar1 + -1;
  }
 }
 else {
  puVar1 = param_2;
  for (; iVar2 != 0; iVar2 = iVar2 + -1) {
   *puVar3 = *puVar1;
   puVar3 = puVar3 + 1;
   puVar1 = puVar1 + 1;
  }
 }
 *param_1 = 0x2f;
 param_1[7] = param_2[7];
 return;
}

/* @@ 0xFFF57AF7 sub_FFF57AF7 | 19B | ghidra | callers(2): sub_FFF110E6, sub_FFF11A7B | strings:                      */
bool sub_FFF57AF7(char *param_1)
{
 int iVar1;
 iVar1 = sub_FFF7B5FB(param_1,"                    ",0x14);
 return iVar1 == 0;
}

/* @@ 0xFFF57B0A sub_FFF57B0A | 99B | ghidra | callers(25): sub_FFF07582, sub_FFF341FC, sub_FFF342B3, sub_FFF34336, sub_FFF34425 */
void sub_FFF57B0A(char *param_1,char *param_2)
{
 *param_1 = *param_2 * '\x02' + ((byte)((int)(uint)(byte)param_2[1] >> 6) & 1);
 param_1[1] = param_2[1] * '\x04' + ((byte)((int)(uint)(byte)param_2[2] >> 5) & 3);
 param_1[2] = param_2[2] * '\b' + ((byte)((int)(uint)(byte)param_2[3] >> 4) & 7);
 param_1[3] = param_2[3] * '\x10' + ((byte)((int)(uint)(byte)param_2[4] >> 3) & 0xf);
 param_1[4] = param_2[4] * ' ' + ((byte)((int)(uint)(byte)param_2[5] >> 2) & 0x1f);
 param_1[5] = param_2[5] * '@' + ((byte)((int)(uint)(byte)param_2[6] >> 1) & 0x3f);
 param_1[6] = param_2[6] * -0x80 + (param_2[7] & 0x7fU);
 return;
}

/* @@ 0xFFF57B6D sub_FFF57B6D | 105B | ghidra | callers(34): sub_FFF0A281, sub_FFF0AAE7, sub_FFF0B7D5, sub_FFF2F639, sub_FFF3B40E */
void sub_FFF57B6D(undefined1 *param_1,byte *param_2)
{
 *param_1 = (char)((int)(uint)*param_2 >> 1);
 param_1[1] = (*param_2 & 1) * '@' + (char)((int)(uint)param_2[1] >> 2);
 param_1[2] = (param_2[1] & 3) * ' ' + (char)((int)(uint)param_2[2] >> 3);
 param_1[3] = (param_2[2] & 7) * '\x10' + (char)((int)(uint)param_2[3] >> 4);
 param_1[4] = (param_2[3] & 0xf) * '\b' + (char)((int)(uint)param_2[4] >> 5);
 param_1[5] = (param_2[4] & 0x1f) * '\x04' + (char)((int)(uint)param_2[5] >> 6);
 param_1[6] = (param_2[5] & 0x3f) * '\x02' + (char)((int)(uint)param_2[6] >> 7);
 param_1[7] = param_2[6] & 0x7f;
 return;
}

/* @@ 0xFFF57BD6 sub_FFF57BD6 | 33B | ghidra | callers(2): sub_FFF5C13E, sub_FFF5C73E */
void sub_FFF57BD6(int param_1,uint param_2,char param_3,char param_4)
{
 uint uVar1;
 if (param_4 == 'N') {
  if (param_3 == 'E') {
   uVar1 = 0;
  }
  else {
   uVar1 = 1;
  }
 }
 else if (param_3 == 'E') {
  uVar1 = 2;
 }
 else {
  uVar1 = 3;
 }
 sub_FFF1B32C(param_1,param_2,uVar1);
 return;
}

/* @@ 0xFFF57BF7 sub_FFF57BF7 | 17B | ghidra | callers(3): sub_FFF5BC41, sub_FFF5C0D7, sub_FFF5C7D2 */
undefined4 sub_FFF57BF7(int param_1,uint param_2)
{
 uint uVar1;
 uVar1 = sub_FFF1B31B(param_1,param_2);
 if ((uVar1 == 2) || (uVar1 == 3)) {
  return 0xffffffff;
 }
 return 1;
}

/* @@ 0xFFF57C08 sub_FFF57C08 | 17B | ghidra | callers(3): sub_FFF5BC41, sub_FFF5C10A, sub_FFF5C7D2 */
undefined4 sub_FFF57C08(int param_1,uint param_2)
{
 uint uVar1;
 uVar1 = sub_FFF1B31B(param_1,param_2);
 if ((uVar1 == 1) || (uVar1 == 3)) {
  return 0xffffffff;
 }
 return 1;
}

/* @@ 0xFFF57C19 sub_FFF57C19 | 21B | ghidra | callers(6): sub_FFF582CB, sub_FFF58328, sub_FFF58381, sub_FFF5842A, sub_FFF5850B */
void sub_FFF57C19(uint param_1)
{
 if ((param_1 & 0xff) < 5) {
  (&DAT_0000f71c)[param_1 & 0xff] = (&DAT_0000f71c)[param_1 & 0xff] + '\x01';
 }
 return;
}

/* @@ 0xFFF57C2E sub_FFF57C2E | 42B | ghidra | callers(0):  */
undefined4 sub_FFF57C2E(uint param_1)
{
 undefined4 uVar1;
 uVar1 = 0;
 sub_FFF35CF7();
 if (((param_1 & 0xff) < 5) && ((&DAT_0000f71c)[param_1 & 0xff] == '\0')) {
  (&DAT_0000f71c)[param_1 & 0xff] = '\x01';
  uVar1 = 1;
 }
 sub_FFF35D14();
 return uVar1;
}

/* @@ 0xFFF57C58 sub_FFF57C58 | 36B | ghidra | callers(1): sub_FFF57EA9 */
void sub_FFF57C58(uint param_1)
{
 char cVar1;
 sub_FFF35CF7();
 if ((param_1 & 0xff) < 5) {
  cVar1 = (&DAT_0000f71c)[param_1 & 0xff];
  if (cVar1 != '\0') {
   (&DAT_0000f71c)[param_1 & 0xff] = cVar1 + -1;
  }
 }
 sub_FFF35D14();
 return;
}

/* @@ 0xFFF57C7C sub_FFF57C7C | 18B | ghidra | callers(10): sub_FFF0F487, sub_FFF1E125, sub_FFF223EC, sub_FFF3A224, sub_FFF3A786 */
undefined1 sub_FFF57C7C(uint param_1)
{
 undefined1 uVar1;
 uVar1 = 0;
 if ((param_1 & 0xff) < 5) {
  uVar1 = (&DAT_0000f71c)[param_1 & 0xff];
 }
 return uVar1;
}

/* @@ 0xFFF57C8E sub_FFF57C8E | 11B | ghidra | callers(3): sub_FFF57C99, sub_FFF57D52, sub_FFF584E1 */
byte sub_FFF57C8E(char param_1)
{
 byte bVar1;
 bVar1 = param_1 + 1;
 if (5 < bVar1) {
  bVar1 = 0;
 }
 return bVar1;
}

/* @@ 0xFFF57C99 sub_FFF57C99 | 27B | ghidra | callers(10): sub_FFF582CB, sub_FFF58328, sub_FFF58381, sub_FFF58405, sub_FFF584E1 */
int sub_FFF57C99(void)
{
 byte bVar1;
 bVar1 = sub_FFF57C8E(DAT_0000127c);
 return (uint)bVar1 * 0x74 + 0xfc4;
}

/* @@ 0xFFF57CB4 sub_FFF57CB4 | 20B | ghidra | callers(0):  */
void sub_FFF57CB4(void)
{
 DAT_0000127c = sub_FFF57C8E(DAT_0000127c);
 return;
}

/* @@ 0xFFF57CC8 sub_FFF57CC8 | 138B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF57CC8(void)
{
 int iVar1;
 undefined1 *puVar2;
 iVar1 = 6;
 puVar2 = &DAT_00000fc4;
 do {
  *puVar2 = 0;
  puVar2 = puVar2 + 0x74;
  iVar1 = iVar1 + -1;
 } while (iVar1 != 0);
 _DAT_0000127c = 0;
 DAT_0000127e = 0;
 DAT_0000f711 = 0;
 DAT_0000f712 = 0;
 DAT_0000f713 = 0;
 DAT_0000f714 = 0;
 DAT_0000f715 = 0;
 DAT_0000f716 = 0;
 DAT_0000f717 = 0;
 DAT_0000f718 = 0;
 DAT_0000f719 = 0;
 iVar1 = 5;
 puVar2 = &DAT_0000f71c;
 do {
  *puVar2 = 0;
  iVar1 = iVar1 + -1;
  puVar2 = puVar2 + 1;
 } while (iVar1 != 0);
 DAT_0000f71a = 0;
 DAT_0000f71b = 0;
 return;
}

/* @@ 0xFFF57D52 sub_FFF57D52 | 328B | ghidra | callers(1): sub_FFF4303D */
void sub_FFF57D52(void)
{
 char cVar1;
 byte bVar2;
 int iVar3;
 undefined4 uVar4;
 if (DAT_0000127e == '\0') {
  if (DAT_0000127d != DAT_0000127c) {
   uVar4 = 0xfff57d6d;
   bVar2 = sub_FFF57C8E(DAT_0000127d);
   iVar3 = (uint)bVar2 * 0x74;
   cVar1 = *(char *)(iVar3 + 0xfc4);
   if (cVar1 == '\x01') {
    sub_FFF5A21E((char *)(iVar3 + 0xfca),(uint3)*(byte *)(iVar3 + 0xfc9));
   }
   else if (cVar1 == '\x02') {
    sub_FFF5A396((char *)(iVar3 + 0xfc8),iVar3 + 0xff6);
   }
   else if (cVar1 == '\x03') {
    sub_FFF5A4AD((char *)(iVar3 + 0xfc8),iVar3 + 0xff6);
   }
   else if (cVar1 == '\x04') {
    sub_FFF5AC75((char *)(iVar3 + 0xfc8),*(char *)(iVar3 + 0xfe0),(uint)*(byte *)(iVar3 + 0xfe1)
          );
   }
   else if (cVar1 == '\x05') {
    sub_FFF599DD((undefined1 *)(iVar3 + 0xfca),*(ushort *)(iVar3 + 0xfc8),(&DAT_00001009)[iVar3]
          );
   }
   else if (cVar1 == '\x06') {
    sub_FFF5C4C1((undefined1 *)(iVar3 + 0xfca),(uint)*(byte *)(iVar3 + 0xfc8),
          *(byte *)(iVar3 + 0xfc9),*(char *)(iVar3 + 0xfe9));
   }
   else if (cVar1 == '\n') {
    sub_FFF58960((char *)(iVar3 + 0xfc8),(char *)(iVar3 + 0xfd0),(char *)(iVar3 + 0xfd8));
   }
   else if (cVar1 == '\v') {
    sub_FFF589CC(*(char *)(iVar3 + 0xfc8),(char *)(iVar3 + 0xfc9));
   }
   else if (cVar1 == '\f') {
    sub_FFF58A22((char *)(iVar3 + 0xfc9),(char *)(iVar3 + 0xfd1),(char *)(iVar3 + 0xfd9),
          (char *)(iVar3 + 0xfe1),CONCAT13(*(undefined1 *)(iVar3 + 0xfc8),(int3)uVar4));
   }
   sub_FFF35CF7();
   *(char *)(iVar3 + 0xfc4) = '\0';
   if ((cVar1 == '\x01') || (cVar1 == '\x02')) {
    DAT_0000f715 = 1;
   }
   else if (cVar1 == '\x03') {
    DAT_0000f716 = 1;
   }
   else if (cVar1 == '\x04') {
    DAT_0000f717 = 1;
   }
   else if (cVar1 == '\x05') {
    DAT_0000f714 = 1;
   }
   else if (cVar1 == '\x06') {
    DAT_0000f718 = 1;
   }
   else if (((cVar1 == '\n') || (cVar1 == '\v')) || (cVar1 == '\f')) {
    DAT_0000f719 = 1;
   }
   DAT_0000127d = bVar2;
   sub_FFF35D14();
   return;
  }
 }
 else {
  DAT_0000127d = DAT_0000127c;
 }
 return;
}

/* @@ 0xFFF57E9A sub_FFF57E9A | 15B | ghidra | callers(1): sub_FFF4E661 */
bool sub_FFF57E9A(void)
{
 return DAT_0000127c != DAT_0000127d;
}

/* @@ 0xFFF57EA9 sub_FFF57EA9 | 1005B | ghidra | callers(2): sub_FFF28C7C, sub_FFF4E661 */
void sub_FFF57EA9(void)
{
 uint *puVar1;
 undefined1 *puVar2;
 undefined4 *puVar3;
 int iVar4;
 if (DAT_0000f715 != '\0') {
  if ((DAT_0000127e == '\0') && (iVar4 = sub_FFF4BC2D(), iVar4 != 0)) {
   sub_FFF4B46E();
  }
  DAT_0000f712 = DAT_0000f712 + -1;
  sub_FFF57C58(0);
  DAT_0000f71b = '\0';
  DAT_0000f715 = '\0';
 }
 if (DAT_0000f716 != '\0') {
  if ((DAT_0000127e == '\0') && (iVar4 = sub_FFF4BC2D(), iVar4 != 0)) {
   if (DAT_0000f71b == '\0') {
    sub_FFF4B522();
   }
   else {
    sub_FFF4B46E();
   }
  }
  DAT_0000f712 = DAT_0000f712 + -1;
  sub_FFF57C58(1);
  DAT_0000f71b = '\0';
  DAT_0000f716 = '\0';
 }
 if (DAT_0000f717 != '\0') {
  sub_FFF5AC50();
  DAT_0000f717 = '\0';
  sub_FFF57C58(2);
  DAT_0000f713 = 0;
 }
 if (DAT_0000f714 != '\0') {
  if (DAT_0000127e == '\0') {
   sub_FFF5739C();
   sub_FFF576AD();
   sub_FFF50D15();
  }
  DAT_0000f714 = '\0';
  sub_FFF57C58(3);
 }
 if (DAT_0000f718 != '\0') {
  if (DAT_0000127e == '\0') {
   sub_FFF5573B();
  }
  DAT_0000f718 = '\0';
  sub_FFF57C58(4);
 }
 if (DAT_0000f719 != '\0') {
  DAT_0000f719 = '\0';
  if ((DAT_00003e38 & 0x80) != 0) {
   DAT_00003e34 = DAT_00003e34 & 0x7f;
  }
  if ((DAT_00003e38 & 0x40) != 0) {
   DAT_00003e34 = DAT_00003e34 & 0xbf;
  }
  if ((DAT_00003e38 & 0x20) != 0) {
   DAT_00003e34 = DAT_00003e34 & 0xdf;
  }
  if ((DAT_00003e38 & 0x10) != 0) {
   DAT_00003e34 = DAT_00003e34 & 0xef;
  }
  if ((DAT_00003e38 & 8) != 0) {
   DAT_00003e34 = DAT_00003e34 & 0xf7;
  }
  if ((DAT_00003e38 & 4) != 0) {
   DAT_00003e34 = DAT_00003e34 & 0xfb;
  }
  if ((DAT_00003e38 & 2) != 0) {
   DAT_00003e34 = DAT_00003e34 & 0xfd;
  }
  if ((DAT_00003e38 & 1) != 0) {
   DAT_00003e34 = DAT_00003e34 & 0xfe;
  }
  if ((DAT_00003e39 & 0x80) != 0) {
   DAT_00003e35 = DAT_00003e35 & 0x7f;
  }
  if ((DAT_00003e3a & 0x80) != 0) {
   DAT_00003e36 = DAT_00003e36 & 0x7f;
  }
  if ((DAT_00003e3a & 0x40) != 0) {
   DAT_00003e36 = DAT_00003e36 & 0xbf;
  }
  if ((DAT_00003e3a & 0x20) != 0) {
   DAT_00003e36 = DAT_00003e36 & 0xdf;
  }
  if ((DAT_00003e3a & 0x10) != 0) {
   DAT_00003e36 = DAT_00003e36 & 0xef;
  }
  if ((DAT_00003e34 & 0x80) != 0) {
   DAT_00003e34 = DAT_00003e34 & 0x7f;
   puVar3 = (undefined4 *)sub_FFF58ACF();
   DAT_00003e3c = *puVar3;
  }
  if ((DAT_00003e34 & 0x40) != 0) {
   DAT_00003e34 = DAT_00003e34 & 0xbf;
   puVar3 = (undefined4 *)sub_FFF58ACF();
   DAT_00003e40 = *puVar3;
  }
  if ((DAT_00003e34 & 0x20) != 0) {
   DAT_00003e34 = DAT_00003e34 & 0xdf;
   puVar3 = (undefined4 *)sub_FFF58ACF();
   DAT_00003e44 = *puVar3;
  }
  if ((DAT_00003e34 & 0x10) != 0) {
   DAT_00003e34 = DAT_00003e34 & 0xef;
   puVar3 = (undefined4 *)sub_FFF58ACF();
   *(undefined4 *)(&DAT_00003e48 + (uint)DAT_0000e8f1 * 4) = *puVar3;
  }
  if ((DAT_00003e34 & 8) != 0) {
   DAT_00003e34 = DAT_00003e34 & 0xf7;
   puVar3 = (undefined4 *)sub_FFF58ACF();
   DAT_00003e50 = *puVar3;
  }
  if ((DAT_00003e34 & 4) != 0) {
   DAT_00003e34 = DAT_00003e34 & 0xfb;
   puVar3 = (undefined4 *)sub_FFF58ACF();
   *(undefined4 *)(&DAT_00003e54 + (uint)DAT_0000e8f3 * 4) = *puVar3;
  }
  if ((DAT_00003e34 & 2) != 0) {
   DAT_00003e34 = DAT_00003e34 & 0xfd;
   puVar3 = (undefined4 *)sub_FFF58AD6();
   _DAT_00003f24 = *puVar3;
   puVar3 = (undefined4 *)sub_FFF58ADD();
   _DAT_00003f28 = *puVar3;
   puVar3 = (undefined4 *)sub_FFF58AE4();
   _DAT_00003f2c = *puVar3;
   puVar3 = (undefined4 *)sub_FFF58AEB();
   _DAT_00003f30 = *puVar3;
  }
  if ((DAT_00003e36 & 0x40) != 0) {
   DAT_00003e36 = DAT_00003e36 & 0xbf;
   puVar3 = (undefined4 *)sub_FFF58ACF();
   _DAT_00003f38 = *puVar3;
  }
  if ((DAT_00003e36 & 0x10) != 0) {
   DAT_00003e36 = DAT_00003e36 & 0xef;
   puVar3 = (undefined4 *)sub_FFF58ACF();
   _DAT_00003f48 = *puVar3;
  }
  if ((DAT_00003e36 & 0x80) != 0) {
   DAT_00003e36 = DAT_00003e36 & 0x7f;
   puVar3 = (undefined4 *)sub_FFF58ACF();
   _DAT_00003f34 = *puVar3;
  }
  if ((DAT_00003e36 & 0x20) != 0) {
   DAT_00003e36 = DAT_00003e36 & 0xdf;
   puVar1 = (uint *)sub_FFF58ABA();
   _DAT_00003f3c = *puVar1;
   puVar1 = (uint *)sub_FFF58AC1();
   _DAT_00003f40 = *puVar1;
   puVar1 = (uint *)sub_FFF58AC8();
   _DAT_00003f44 = *puVar1;
   puVar2 = &DAT_0000e8bd;
   for (iVar4 = 0x10; iVar4 != 0; iVar4 = iVar4 + -1) {
    *puVar2 = 0x20;
    puVar2 = puVar2 + 1;
   }
   puVar2 = &DAT_0000e8cd;
   for (iVar4 = 0x12; iVar4 != 0; iVar4 = iVar4 + -1) {
    *puVar2 = 0x20;
    puVar2 = puVar2 + 1;
   }
   puVar2 = &DAT_0000e8df;
   for (iVar4 = 0x12; iVar4 != 0; iVar4 = iVar4 + -1) {
    *puVar2 = 0x20;
    puVar2 = puVar2 + 1;
   }
   if (DAT_00003f3c == '\x01') {
    sub_FFF5AE5E(&DAT_0000e8bd,_DAT_00003f3c & 0xff);
   }
   else if (DAT_00003f3c == '\x02') {
    sub_FFF58E4E(&DAT_0000e8bd,_DAT_00003f3c & 0xffff);
   }
   if (DAT_00003f40 == '\x02') {
    sub_FFF58E4E(&DAT_0000e8cd,_DAT_00003f40 & 0xffff);
    if (DAT_00003f41 != '\0') {
     sub_FFF4E0DF(0xe8cd,0x12);
    }
   }
   if (DAT_00003f44 == '\x02') {
    sub_FFF58E4E(&DAT_0000e8df,_DAT_00003f44 & 0xffff);
    if (DAT_00003f45 != '\0') {
     sub_FFF4E0DF(0xe8df,0x12);
    }
   }
   sub_FFF4C5F2();
   DAT_0000d5ab = DAT_0000d5ab | 0x10;
  }
  if ((DAT_00003e34 & 1) != 0) {
   DAT_00003e34 = DAT_00003e34 & 0xfe;
   puVar3 = (undefined4 *)sub_FFF58ACF();
   *(undefined4 *)(&DAT_00003f4c + (uint)DAT_0000e8f5 * 4) = *puVar3;
  }
  if ((DAT_00003e35 & 0x80) != 0) {
   DAT_00003e35 = DAT_00003e35 & 0x7f;
   puVar3 = (undefined4 *)sub_FFF58ACF();
   *(undefined4 *)(&DAT_00003f74 + (uint)DAT_0000e8f7 * 4) = *puVar3;
  }
  if ((DAT_00003e35 & 0x40) != 0) {
   DAT_00003e35 = DAT_00003e35 & 0xbf;
   puVar3 = (undefined4 *)sub_FFF58ACF();
   _DAT_00003fc4 = *puVar3;
  }
 }
 return;
}

/* @@ 0xFFF58296 sub_FFF58296 | 10B | ghidra | callers(1): sub_FFF1CD23 */
void sub_FFF58296(void)
{
 DAT_0000f711 = 1;
 return;
}

/* @@ 0xFFF582A0 sub_FFF582A0 | 9B | ghidra | callers(1): sub_FFF4303D */
undefined1 sub_FFF582A0(void)
{
 return DAT_0000f711;
}

/* @@ 0xFFF582A9 sub_FFF582A9 | 34B | ghidra | callers(0):  */
void sub_FFF582A9(undefined1 param_1,undefined1 param_2,undefined1 param_3,undefined1 *param_4)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = (undefined1 *)sub_FFF57C99();
 *puVar1 = param_1;
 puVar1[4] = param_2;
 puVar1[5] = param_3;
 puVar1 = puVar1 + 6;
 for (iVar2 = 0x2e; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = *param_4;
  puVar1 = puVar1 + 1;
  param_4 = param_4 + 1;
 }
 sub_FFF57CB4();
 return;
}

/* @@ 0xFFF582CB sub_FFF582CB | 108B | ghidra | callers(1): sub_FFF44368 */
void sub_FFF582CB(void)
{
 if ((DAT_0000d5b7 == '\x01') || (2 < DAT_0000f712)) {
  return;
 }
 DAT_0000f712 = DAT_0000f712 + 1;
 sub_FFF57C19(0);
 sub_FFF582A9(1,0,DAT_0000e9e4,&DAT_0000e9f4);
 return;
}

/* @@ 0xFFF58301 sub_FFF58301 | 39B | ghidra | callers(0):  */
void sub_FFF58301(undefined1 param_1,undefined1 *param_2,undefined1 *param_3)
{
 undefined1 *puVar1;
 undefined1 *puVar2;
 int iVar3;
 puVar1 = (undefined1 *)sub_FFF57C99();
 *puVar1 = param_1;
 puVar2 = puVar1 + 4;
 for (iVar3 = 0x2e; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar2 = *param_2;
  puVar2 = puVar2 + 1;
  param_2 = param_2 + 1;
 }
 puVar1 = puVar1 + 0x32;
 for (iVar3 = 0x14; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *param_3;
  puVar1 = puVar1 + 1;
  param_3 = param_3 + 1;
 }
 sub_FFF57CB4();
 return;
}

/* @@ 0xFFF58328 sub_FFF58328 | 109B | ghidra | callers(1): sub_FFF4655C */
void sub_FFF58328(void)
{
 if ((DAT_0000d5b7 == '\x01') || (2 < DAT_0000f712)) {
  return;
 }
 DAT_0000f712 = DAT_0000f712 + 1;
 sub_FFF57C19(0);
 sub_FFF58301(2,&DAT_0000e9f4,&DAT_0000ea56);
 return;
}

/* @@ 0xFFF5835A sub_FFF5835A | 39B | ghidra | callers(0):  */
void sub_FFF5835A(undefined1 param_1,undefined1 *param_2,undefined1 *param_3)
{
 undefined1 *puVar1;
 undefined1 *puVar2;
 int iVar3;
 puVar1 = (undefined1 *)sub_FFF57C99();
 *puVar1 = param_1;
 puVar2 = puVar1 + 4;
 for (iVar3 = 0x2e; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar2 = *param_2;
  puVar2 = puVar2 + 1;
  param_2 = param_2 + 1;
 }
 puVar1 = puVar1 + 0x32;
 for (iVar3 = 0x42; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *param_3;
  puVar1 = puVar1 + 1;
  param_3 = param_3 + 1;
 }
 sub_FFF57CB4();
 return;
}

/* @@ 0xFFF58381 sub_FFF58381 | 109B | ghidra | callers(3): sub_FFF47B13, sub_FFF499A6, sub_FFF4AF8A */
void sub_FFF58381(void)
{
 if ((DAT_0000d5b7 == '\x01') || (2 < DAT_0000f712)) {
  return;
 }
 DAT_0000f712 = DAT_0000f712 + 1;
 sub_FFF57C19(1);
 sub_FFF5835A(3,&DAT_0000e9f4,&DAT_0000ea6a);
 return;
}

/* @@ 0xFFF583B3 sub_FFF583B3 | 82B | ghidra | callers(1): sub_FFF5842A */
byte sub_FFF583B3(void)
{
 byte bVar1;
 char cVar3;
 uint uVar2;
 bool bVar4;
 byte bVar5;
 byte bVar6;
 byte bVar7;
 char local_10;
 bVar7 = 0xff;
 cVar3 = sub_FFF5A95C();
 bVar6 = 0xff;
 if (cVar3 == '\n') {
  bVar5 = 10;
  do {
   bVar5 = bVar5 - 1;
   uVar2 = sub_FFF4FA8F((uint)bVar5);
   local_10 = (char)(uVar2 >> 0x18);
   bVar1 = bVar7;
   if (local_10 == '\x03') {
    bVar6 = bVar5;
    bVar5 = 0;
   }
   else if (((local_10 == '\x02') && (bVar4 = sub_FFF58D4D(uVar2 & 0xffff), !bVar4)) &&
       (bVar1 = bVar5, bVar7 != 0xff)) {
    bVar1 = bVar7;
   }
   bVar7 = bVar1;
  } while (bVar5 != 0);
  if (bVar6 != 0xff) {
   return bVar6;
  }
 }
 return bVar7;
}

/* @@ 0xFFF58405 sub_FFF58405 | 57B | ghidra | callers(1): sub_FFF5842A */
void sub_FFF58405(undefined1 param_1,undefined1 *param_2,undefined1 param_3,undefined1 param_4)
{
 undefined1 *puVar1;
 undefined1 *puVar2;
 int iVar3;
 puVar1 = (undefined1 *)sub_FFF57C99();
 *puVar1 = param_1;
 puVar2 = puVar1 + 4;
 for (iVar3 = 0x18; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar2 = *param_2;
  puVar2 = puVar2 + 1;
  param_2 = param_2 + 1;
 }
 puVar1[0x1c] = param_3;
 puVar1[0x1d] = param_4;
 sub_FFF57CB4();
 return;
}

/* @@ 0xFFF5842A sub_FFF5842A | 148B | ghidra | callers(1): sub_FFF53559 */
void sub_FFF5842A(void)
{
 byte bVar2;
 bool bVar3;
 int iVar1;
 bool bVar4;
 undefined1 auStack_28 [8];
 char acStack_20 [8];
 undefined1 auStack_18 [8];
 char acStack_10 [8];
 if ((DAT_0000d5b7 != '\x01') && (DAT_0000f713 == '\0')) {
  bVar4 = DAT_0000bf33 != '\0';
  bVar2 = sub_FFF583B3();
  bVar3 = sub_FFF445F8();
  if (bVar3) {
   sub_FFF44611(auStack_28);
   if (bVar4) {
    sub_FFF4E06B(acStack_10);
    iVar1 = sub_FFF57A31(acStack_20,acStack_10);
    if (iVar1 == 0) {
     bVar4 = false;
    }
   }
  }
  else {
   sub_FFF4E033(auStack_28);
   sub_FFF4E06B(acStack_20);
   sub_FFF4E0A5(auStack_18);
  }
  sub_FFF57C19(2);
  DAT_0000f713 = '\x01';
  sub_FFF58405(4,auStack_28,bVar4,bVar2);
 }
 return;
}

/* @@ 0xFFF584BE sub_FFF584BE | 35B | ghidra | callers(0):  */
void sub_FFF584BE(undefined1 *param_1,undefined2 param_2,undefined1 param_3)
{
 undefined1 *puVar1;
 undefined1 *puVar2;
 int iVar3;
 puVar1 = (undefined1 *)sub_FFF57C99();
 *puVar1 = 5;
 *(undefined2 *)(puVar1 + 4) = param_2;
 puVar2 = puVar1 + 6;
 for (iVar3 = 0x3f; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar2 = *param_1;
  puVar2 = puVar2 + 1;
  param_1 = param_1 + 1;
 }
 puVar1[0x45] = param_3;
 sub_FFF57CB4();
 return;
}

/* @@ 0xFFF584E1 sub_FFF584E1 | 62B | ghidra | callers(10): sub_FFF582CB, sub_FFF58328, sub_FFF58381, sub_FFF58405, sub_FFF5850B */
void sub_FFF584E1(undefined1 param_1,undefined1 *param_2,undefined1 param_3,undefined1 param_4,
        undefined4 param_5)
{
 undefined1 *puVar1;
 undefined1 *puVar2;
 int iVar3;
 puVar1 = (undefined1 *)sub_FFF57C99();
 *puVar1 = param_1;
 puVar1[4] = param_3;
 puVar1[5] = param_4;
 puVar2 = puVar1 + 6;
 for (iVar3 = 0x1f; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar2 = *param_2;
  puVar2 = puVar2 + 1;
  param_2 = param_2 + 1;
 }
 puVar1[0x25] = param_5._0_1_;
 sub_FFF57CB4();
 return;
}

/* @@ 0xFFF5850B sub_FFF5850B | 33B | ghidra | callers(1): sub_FFF55DAF */
void sub_FFF5850B(undefined1 *param_1,undefined1 param_2,undefined1 param_3,undefined1 param_4)
{
 undefined4 uVar1;
 uVar1 = 0xfff5851a;
 sub_FFF57C19(4);
 sub_FFF584E1(6,param_1,param_2,param_3,CONCAT13(param_4,(int3)uVar1));
 return;
}

/* @@ 0xFFF5852C sub_FFF5852C | 65B | ghidra | callers(1): sub_FFF4FE07 */
void sub_FFF5852C(undefined1 *param_1)
{
 undefined1 *puVar1;
 undefined1 *puVar2;
 undefined1 *puVar3;
 int iVar4;
 puVar1 = (undefined1 *)sub_FFF57C99();
 *puVar1 = 10;
 puVar2 = puVar1 + 4;
 puVar3 = param_1;
 for (iVar4 = 8; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar2 = *puVar3;
  puVar2 = puVar2 + 1;
  puVar3 = puVar3 + 1;
 }
 puVar3 = puVar1 + 0xc;
 puVar2 = param_1 + 8;
 for (iVar4 = 8; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar3 = *puVar2;
  puVar3 = puVar3 + 1;
  puVar2 = puVar2 + 1;
 }
 puVar1 = puVar1 + 0x14;
 puVar3 = param_1 + 0x10;
 for (iVar4 = 8; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = *puVar3;
  puVar1 = puVar1 + 1;
  puVar3 = puVar3 + 1;
 }
 sub_FFF57CB4();
 return;
}

/* @@ 0xFFF58559 sub_FFF58559 | 47B | ghidra | callers(2): sub_FFF4FB5A, sub_FFF4FE07 */
void sub_FFF58559(undefined1 param_1,undefined1 *param_2)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = (undefined1 *)sub_FFF57C99();
 *puVar1 = 0xb;
 puVar1[4] = param_1;
 puVar1 = puVar1 + 5;
 for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = *param_2;
  puVar1 = puVar1 + 1;
  param_2 = param_2 + 1;
 }
 sub_FFF57CB4();
 return;
}

/* @@ 0xFFF58574 sub_FFF58574 | 90B | ghidra | callers(1): sub_FFF4FE07 */
void sub_FFF58574(void)
{
 undefined1 *puVar1;
 undefined1 *puVar2;
 undefined1 *puVar3;
 int iVar4;
 undefined1 in_stack_00000004;
 puVar1 = (undefined1 *)sub_FFF57C99();
 *puVar1 = 0xc;
 puVar1[4] = in_stack_00000004;
 puVar2 = puVar1 + 5;
 puVar3 = &DAT_000034a6;
 for (iVar4 = 8; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar2 = *puVar3;
  puVar2 = puVar2 + 1;
  puVar3 = puVar3 + 1;
 }
 puVar2 = puVar1 + 0xd;
 puVar3 = &DAT_000034c2;
 for (iVar4 = 8; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar2 = *puVar3;
  puVar2 = puVar2 + 1;
  puVar3 = puVar3 + 1;
 }
 puVar2 = puVar1 + 0x15;
 puVar3 = &DAT_000034b2;
 for (iVar4 = 8; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar2 = *puVar3;
  puVar2 = puVar2 + 1;
  puVar3 = puVar3 + 1;
 }
 puVar1 = puVar1 + 0x1d;
 puVar2 = &DAT_000034ba;
 for (iVar4 = 8; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = *puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = puVar2 + 1;
 }
 sub_FFF57CB4();
 return;
}

/* @@ 0xFFF585BA sub_FFF585BA | 56B | ghidra | callers(0):  */
void sub_FFF585BA(undefined1 param_1,undefined1 *param_2,undefined4 param_3,undefined1 param_4)
{
 undefined1 *puVar1;
 undefined1 *puVar2;
 int iVar3;
 puVar1 = (undefined1 *)sub_FFF57C99();
 *puVar1 = param_1;
 puVar2 = puVar1 + 4;
 for (iVar3 = 8; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar2 = *param_2;
  puVar2 = puVar2 + 1;
  param_2 = param_2 + 1;
 }
 *(undefined4 *)(puVar1 + 0xc) = param_3;
 puVar1[0x10] = param_4;
 sub_FFF57CB4();
 return;
}

/* @@ 0xFFF585DE sub_FFF585DE | 50B | ghidra | callers(1): sub_FFF58C34 */
void sub_FFF585DE(undefined4 param_1,undefined4 param_2)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = &DAT_0000f721;
 for (iVar2 = 7; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0xff;
  puVar1 = puVar1 + 1;
 }
 DAT_0000f728 = 0;
 DAT_0000f72a = 0;
 DAT_00001280 = param_1;
 DAT_00001284 = param_2;
 return;
}

/* @@ 0xFFF58610 sub_FFF58610 | 24B | ghidra | callers(1): sub_FFF58946 */
uint sub_FFF58610(char *param_1,char param_2)
{
 uint uVar1;
 DAT_0000f728._0_1_ = 1;
 uVar1 = sub_FFF58894(param_1,param_2);
 DAT_0000f728._0_1_ = 0;
 return uVar1;
}

/* @@ 0xFFF58628 sub_FFF58628 | 14B | ghidra | callers(0):  */
bool sub_FFF58628(void)
{
 return DAT_0000f728._0_1_ != '\0';
}

/* @@ 0xFFF58636 sub_FFF58636 | 22B | ghidra | callers(1): sub_FFF58904 */
uint sub_FFF58636(char *param_1)
{
 uint uVar1;
 DAT_0000f728._1_1_ = 1;
 uVar1 = sub_FFF58694(param_1);
 DAT_0000f728._1_1_ = 0;
 return uVar1;
}

/* @@ 0xFFF5864C sub_FFF5864C | 14B | ghidra | callers(0):  */
bool sub_FFF5864C(void)
{
 return (char)DAT_0000f728 != '\0';
}

/* @@ 0xFFF5865A sub_FFF5865A | 44B | ghidra | callers(1): sub_FFF58922 */
uint sub_FFF5865A(char *param_1,undefined1 *param_2)
{
 uint uVar1;
 DAT_0000f72a = 1;
 if (param_1[7] == 'G') {
  uVar1 = sub_FFF5872F(param_1);
  *param_2 = 1;
 }
 else {
  uVar1 = sub_FFF587F0(param_1);
  *param_2 = 0;
 }
 DAT_0000f72a = 0;
 return uVar1;
}

/* @@ 0xFFF58686 sub_FFF58686 | 14B | ghidra | callers(0):  */
bool sub_FFF58686(void)
{
 return DAT_0000f72a != '\0';
}

/* @@ 0xFFF58694 sub_FFF58694 | 155B | ghidra | callers(1): sub_FFF58636 */
uint sub_FFF58694(char *param_1)
{
 bool bVar1;
 ushort uVar3;
 char *pcVar2;
 char *pcVar4;
 int iVar5;
 byte bVar6;
 uint uVar7;
 char acStack_28 [5];
 byte local_23;
 byte local_22;
 char acStack_20 [6];
 undefined1 local_1a;
 char local_19;
 uVar3 = sub_FFF58C53();
 uVar7 = 0;
 pcVar2 = acStack_20;
 bVar1 = false;
 pcVar4 = param_1;
 for (iVar5 = 6; pcVar4 = pcVar4 + 1, iVar5 != 0; iVar5 = iVar5 + -1) {
  *pcVar2 = *pcVar4;
  pcVar2 = pcVar2 + 1;
 }
 local_1a = 0x20;
 local_19 = param_1[7];
 sub_FFF57B0A(acStack_28,acStack_20);
 local_22 = local_22 & 0x7f;
 if ((local_22 == 0x41) || (local_22 == 0x20)) {
  bVar1 = true;
 }
 while ((uVar7 = uVar7 & 0xffff, uVar7 < uVar3 &&
    (((pcVar4 = (char *)(DAT_00001280 + (uint)*(ushort *)(&DAT_0000c799 + uVar7 * 2) * 7),
     ((local_23 ^ pcVar4[5]) & 0xc0) != 0 ||
     (iVar5 = sub_FFF7B5FB(acStack_28,pcVar4,5), iVar5 != 0)) ||
     ((bVar6 = pcVar4[6] & 0x7f, local_22 != bVar6 &&
     ((!bVar1 || ((bVar6 != 0x20 && (bVar6 != 0x41))))))))))) {
  uVar7 = uVar7 + 1;
 }
 if (uVar3 <= uVar7) {
  uVar7 = 0xffff;
 }
 return uVar7;
}

/* @@ 0xFFF5872F sub_FFF5872F | 193B | ghidra | callers(1): sub_FFF5865A */
uint sub_FFF5872F(char *param_1)
{
 uint uVar1;
 char cVar2;
 ushort uVar4;
 int iVar3;
 bool bVar5;
 byte bVar6;
 uint uVar7;
 ushort uVar8;
 uint uVar9;
 char acStack_1c [8];
 uVar4 = sub_FFF58C53();
 sub_FFF57B0A(acStack_1c,param_1);
 uVar8 = 0xffff;
 uVar7 = 0;
 do {
  uVar7 = uVar7 & 0xffff;
  uVar9 = 0xffff;
  if (uVar4 <= uVar7) {
LAB_fff5879b:
   if (uVar8 < 900) {
    do {
     uVar7 = uVar7 + 1 & 0xffff;
     if (uVar4 <= uVar7) {
      return uVar9;
     }
     uVar1 = (uint)*(ushort *)(&DAT_0000c799 + uVar7 * 2);
    } while (((*(ushort *)(DAT_00001284 + uVar1 * 2) != uVar8) ||
        (bVar5 = sub_FFF59733(uVar1), !bVar5)) ||
        ((cVar2 = *(char *)(DAT_00001280 + 6 + uVar1 * 7), cVar2 != ' ' && (cVar2 != 'A'))))
    ;
    uVar9 = uVar7;
   }
   return uVar9;
  }
  iVar3 = sub_FFF596E2(uVar7,acStack_1c);
  if (iVar3 == 0) {
   bVar6 = *(byte *)(DAT_00001280 + (uint)*(ushort *)(&DAT_0000c799 + uVar7 * 2) * 7 + 6) & 0x7f;
   if ((bVar6 != 0x41) && (bVar6 != 0x20)) {
    uVar8 = *(ushort *)(DAT_00001284 + (uint)*(ushort *)(&DAT_0000c799 + uVar7 * 2) * 2);
   }
   uVar9 = uVar7;
   goto LAB_fff5879b;
  }
  uVar7 = uVar7 + 1;
 } while( true );
}

