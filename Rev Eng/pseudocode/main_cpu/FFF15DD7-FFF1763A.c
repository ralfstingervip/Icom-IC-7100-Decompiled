/* @@ 0xFFF15DD7 sub_FFF15DD7 | 97B | ghidra | callers(2): sub_FFF160A6, sub_FFF23D59 */
undefined4 sub_FFF15DD7(void)
{
 undefined4 uVar1;
 int iVar2;
 int iVar3;
 byte *pbVar4;
 byte *pbVar5;
 uVar1 = 1;
 pbVar5 = DAT_000005e0 + DAT_000005e5;
 iVar3 = 0;
 pbVar4 = DAT_000005e0;
 if (DAT_000005e5 != 0) {
  while (iVar2 = sub_FFF1B3E2(pbVar4), pbVar4 != pbVar5) {
   iVar3 = iVar2;
   if (iVar2 == 1) {
    pbVar4 = pbVar4 + 2;
   }
   else {
    pbVar4 = pbVar4 + 1;
   }
  }
  if (iVar3 == 1) {
   DAT_000005e5 = DAT_000005e5 - 2;
  }
  else {
   DAT_000005e5 = DAT_000005e5 - 1;
  }
  uVar1 = 0;
 }
 if (DAT_000005e6 == '\x01') {
  sub_FFF14587('\0');
  uVar1 = 0;
  DAT_000005e6 = '\0';
  DAT_000005e8 = 0;
  DAT_000005f6 = 0;
  DAT_000005f5 = 0;
 }
 return uVar1;
}

/* @@ 0xFFF15E38 sub_FFF15E38 | 289B | ghidra | callers(1): sub_FFF23CCC */
undefined4 sub_FFF15E38(uint param_1)
{
 bool bVar1;
 bool bVar2;
 int iVar3;
 uint uVar4;
 int iVar5;
 uint uVar6;
 char cVar8;
 byte *pbVar7;
 uint uVar9;
 byte *pbVar10;
 undefined4 uVar11;
 bVar2 = false;
 uVar11 = 2;
 bVar1 = false;
 if ((param_1 & 0x80) != 0) {
  iVar3 = sub_FFF16635();
  bVar1 = true;
  if (iVar3 == 0) {
   param_1 = 0;
  }
  else {
   param_1 = param_1 & 0xffffff7f;
  }
 }
 uVar9 = param_1 & 0xff;
 if ((DAT_00000540 == '\x12') || (DAT_00000540 == '\x01')) {
  if (DAT_000005e4 + 1 <= uVar9) {
   uVar9 = (uint)DAT_000005e4;
  }
 }
 else if (DAT_000005e4 <= uVar9) {
  uVar9 = DAT_000005e4 - 1;
 }
 uVar4 = (uint)DAT_000005e4;
 pbVar7 = DAT_000005e0;
 if (DAT_00000540 == '\x12') {
  uVar9 = uVar9 & 0xff;
  uVar4 = 8;
  if (8 < uVar9) {
   uVar4 = 4;
   uVar9 = uVar9 - 1;
   bVar2 = true;
   pbVar7 = DAT_000005e0 + 8;
  }
 }
 else if (DAT_00000540 == '\a') {
  uVar9 = uVar9 & 0xff;
  if (uVar9 == 7) {
   uVar9 = 6;
  }
  uVar4 = uVar4 - 1;
 }
 else if (DAT_00000540 == '\x01') {
  uVar6 = 0x2b;
  uVar9 = uVar9 & 0xff;
  if (DAT_0000c3a7 != '\0') {
   uVar6 = 0x24;
  }
  if (DAT_0000c3a9 != '\0') {
   uVar6 = uVar6 - 8;
  }
  if ((uVar6 & 0xff) <= uVar9) {
   uVar9 = uVar9 - 1;
  }
 }
 if (!bVar1) {
  cVar8 = sub_FFF2BE21();
  uVar4 = sub_FFF1B387((int)pbVar7,uVar4 & 0xff,cVar8);
  if ((DAT_00000540 == '\x12') && (bVar2)) {
   uVar4 = uVar4 + 8;
  }
  uVar9 = uVar9 & 0xff;
  uVar4 = uVar4 & 0xff;
  uVar9 = (uVar4 < uVar9) * uVar4 + (uVar4 >= uVar9) * uVar9;
 }
 pbVar10 = DAT_000005e0 + (uVar9 & 0xff);
 iVar3 = 0;
 pbVar7 = DAT_000005e0;
 if ((uVar9 & 0xff) != 0xff) {
  while (iVar5 = sub_FFF1B3E2(pbVar7), pbVar7 <= pbVar10) {
   iVar3 = iVar5;
   if (iVar5 == 1) {
    pbVar7 = pbVar7 + 2;
   }
   else {
    pbVar7 = pbVar7 + 1;
   }
  }
  if (iVar3 == 1) {
   cVar8 = (char)pbVar7 + -2;
  }
  else {
   cVar8 = (char)pbVar7 + -1;
  }
  DAT_000005e5 = cVar8 - (char)DAT_000005e0;
  uVar11 = 1;
 }
 if (DAT_000005e6 == '\x01') {
  sub_FFF14587('\0');
  DAT_000005e6 = '\0';
  DAT_000005e8 = 0;
  DAT_000005f6 = 0;
  DAT_000005f5 = 0;
 }
 return uVar11;
}

/* @@ 0xFFF15F59 sub_FFF15F59 | 125B | ghidra | callers(5): sub_FFF15BE8, sub_FFF15C65, sub_FFF160AD, sub_FFF1647D, sub_FFF166C2 */
undefined4 sub_FFF15F59(byte *param_1,char param_2)
{
 int iVar1;
 char cVar2;
 uint uVar3;
 int iVar4;
 byte *pbVar5;
 byte *pbVar6;
 iVar4 = DAT_000005e0 + (uint)DAT_000005e4;
 iVar1 = sub_FFF1B3E2(param_1);
 pbVar5 = (byte *)(iVar4 + -1);
 if (iVar1 == 0) {
  if (*pbVar5 != 0x20) {
   return 1;
  }
  cVar2 = '\x01';
 }
 else {
  if (*pbVar5 != 0x20) {
   return 1;
  }
  if (*(char *)(iVar4 + -2) != ' ') {
   return 1;
  }
  cVar2 = '\x02';
 }
 for (; cVar2 != '\0'; cVar2 = cVar2 + -1) {
  uVar3 = (DAT_000005e4 - 1) - (uint)DAT_000005e5;
  pbVar6 = (byte *)(DAT_000005e0 + (uint)DAT_000005e4);
  while( true ) {
   pbVar5 = pbVar6 + -1;
   if ((uVar3 & 0xff) == 0) break;
   *pbVar5 = pbVar6[-2];
   uVar3 = (uVar3 & 0xff) - 1;
   pbVar6 = pbVar5;
  }
 }
 iVar1 = 1;
 if (param_2 != '\0') {
  iVar1 = 2;
 }
 for (; iVar1 != 0; iVar1 = iVar1 + -1) {
  *pbVar5 = *param_1;
  pbVar5 = pbVar5 + 1;
  param_1 = param_1 + 1;
 }
 return 0;
}

/* @@ 0xFFF15FD6 sub_FFF15FD6 | 28B | ghidra | callers(4): sub_FFF15BE8, sub_FFF15C65, sub_FFF16403, sub_FFF1647D */
void sub_FFF15FD6(undefined1 *param_1,char param_2)
{
 undefined1 *puVar1;
 int iVar2;
 iVar2 = 1;
 if (param_2 != '\0') {
  iVar2 = 2;
 }
 puVar1 = (undefined1 *)(DAT_000005e0 + (uint)DAT_000005e5);
 for (; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = *param_1;
  puVar1 = puVar1 + 1;
  param_1 = param_1 + 1;
 }
 return;
}

/* @@ 0xFFF15FF2 sub_FFF15FF2 | 91B | ghidra | callers(3): sub_FFF15713, sub_FFF1578B, sub_FFF23FCF */
undefined4 sub_FFF15FF2(void)
{
 uint uVar1;
 int iVar2;
 uint uVar3;
 byte *pbVar4;
 uVar3 = (uint)DAT_000005e5;
 uVar1 = (uint)DAT_000005e4;
 pbVar4 = (byte *)(DAT_000005e0 + uVar3);
 iVar2 = sub_FFF1B3E2(pbVar4);
 uVar3 = sub_FFF1B36A((int)pbVar4,uVar1 - uVar3 & 0xff);
 if ((((uVar3 == 0) && (DAT_000005e6 != '\x01')) && (iVar2 != 1)) &&
  ((iVar2 != 0 || (*pbVar4 == 0x20)))) {
  if (DAT_000005e5 != 0) {
   sub_FFF160A6();
  }
 }
 else {
  sub_FFF1604D('\x01');
 }
 sub_FFF4DE08();
 return 0;
}

/* @@ 0xFFF1604D sub_FFF1604D | 89B | ghidra | callers(4): sub_FFF15FF2, sub_FFF160A6, sub_FFF160AD, sub_FFF1647D */
void sub_FFF1604D(char param_1)
{
 int iVar1;
 char cVar2;
 undefined1 *puVar3;
 uint uVar4;
 iVar1 = sub_FFF1B3E2((byte *)(DAT_000005e0 + (uint)DAT_000005e5));
 if (iVar1 == 0) {
  cVar2 = '\x01';
 }
 else {
  cVar2 = '\x02';
 }
 do {
  puVar3 = (undefined1 *)(DAT_000005e0 + (uint)DAT_000005e5);
  for (uVar4 = (DAT_000005e4 - 1) - (uint)DAT_000005e5; (uVar4 & 0xff) != 0;
    uVar4 = (uVar4 & 0xff) - 1) {
   *puVar3 = puVar3[1];
   puVar3 = puVar3 + 1;
  }
  *puVar3 = 0x20;
  cVar2 = cVar2 + -1;
 } while (cVar2 != '\0');
 if (param_1 == '\x01') {
  sub_FFF14587('\0');
  DAT_000005e6 = 0;
  DAT_000005e8 = 0;
  DAT_000005f6 = 0;
  DAT_000005f5 = 0;
 }
 return;
}

/* @@ 0xFFF160A6 sub_FFF160A6 | 7B | ghidra | callers(1): sub_FFF15FF2 */
void sub_FFF160A6(void)
{
 sub_FFF15DD7();
 sub_FFF1604D('\x01');
 return;
}

/* @@ 0xFFF160AD sub_FFF160AD | 97B | ghidra | callers(1): sub_FFF158E9 */
undefined4 sub_FFF160AD(void)
{
 byte local_8 [4];
 if (DAT_000005e8 == '\0') {
  if (*(char *)((uint)DAT_000005e5 + DAT_000005e0) != -0x7f) {
   return 1;
  }
  if (((char *)((uint)DAT_000005e5 + DAT_000005e0))[1] != '@') {
   return 1;
  }
  sub_FFF1604D('\0');
  local_8[0] = 0x20;
  sub_FFF15F59(local_8,'\0');
  DAT_000005e8 = 1;
 }
 else {
  if (DAT_000005e8 != '\x01') {
   return 1;
  }
  if (*(char *)(DAT_000005e0 + (uint)DAT_000005e4 + -1) != ' ') {
   return 1;
  }
  sub_FFF1604D('\0');
  local_8[0] = 0x81;
  local_8[1] = 0x40;
  sub_FFF15F59(local_8,'\x01');
  DAT_000005e8 = 0;
 }
 return 0;
}

/* @@ 0xFFF1610E sub_FFF1610E | 28B | ghidra | callers(1): sub_FFF1612A */
ushort sub_FFF1610E(byte param_1,short param_2,uint param_3)
{
 ushort uVar1;
 if (param_1 < 100) {
  uVar1 = sub_FFF1ADA0(param_2,0,0x13,param_3 & 0xff);
  return uVar1;
 }
 return 0xffff;
}

/* @@ 0xFFF1612A sub_FFF1612A | 156B | ghidra | callers(1): sub_FFF0FDCF */
undefined4 sub_FFF1612A(uint param_1)
{
 uint uVar1;
 uint uVar2;
 ushort uVar3;
 int iVar4;
 uint uVar5;
 uVar1 = param_1 & 0xff;
 uVar5 = (uint)_DAT_000005ea;
 do {
  if (DAT_000005ec._0_1_ == DAT_000005f0) {
   uVar3 = sub_FFF1610E(DAT_000005e9,(short)uVar5,uVar1);
   uVar2 = (uint)uVar3;
  }
  else {
   DAT_000005f0 = DAT_000005ec._0_1_;
   uVar5 = 0x13;
   if (uVar1 != 0) {
    uVar5 = 0;
   }
   uVar2 = uVar5;
  }
  if (uVar2 == 0xffff) {
   return 0;
  }
  if ((uVar1 == 0) || (uVar5 <= uVar2)) {
   if ((uVar1 == 0) && (uVar5 < uVar2)) {
    iVar4 = 0;
    goto LAB_fff16199;
   }
  }
  else {
   iVar4 = 1;
LAB_fff16199:
   uVar3 = sub_FFF1ADA0((ushort)DAT_000005f0,0,(ushort)DAT_000005ec._1_1_,iVar4);
   DAT_000005f0 = (byte)uVar3;
  }
  if (DAT_000005f0 != DAT_000005ec._0_1_) {
   DAT_000005ec._0_1_ = DAT_000005f0;
   sub_FFF14717();
  }
  uVar5 = uVar2;
  if ((&DAT_0000a81f)[uVar2 * 3] != '\0') {
   _DAT_000005ea = (ushort)uVar2;
   sub_FFF4DE08();
   return 1;
  }
 } while( true );
}

/* @@ 0xFFF161C6 sub_FFF161C6 | 65B | ghidra | callers(2): sub_FFF24031, sub_FFF2405D */
undefined4 sub_FFF161C6(uint param_1,char param_2)
{
 uint uVar1;
 short sVar3;
 uint uVar2;
 ushort uVar4;
 undefined4 uVar5;
 uVar5 = 0;
 if (DAT_000005ec._1_1_ != 0) {
  uVar1 = (uint)DAT_000005ec._0_1_;
  if (param_2 == '\0') {
   uVar4 = sub_FFF1ADA0((ushort)DAT_000005ec._0_1_,0,(ushort)DAT_000005ec._1_1_,param_1 & 0xff);
   uVar2 = (uint)uVar4;
  }
  else {
   sVar3 = sub_FFF1B444((ushort)DAT_000005ec._0_1_,0,(ushort)DAT_000005ec._1_1_,param_1 & 0xff);
   uVar2 = (uint)sVar3;
  }
  if (uVar2 != uVar1) {
   DAT_000005ec._0_1_ = (byte)uVar2;
   sub_FFF14717();
   sub_FFF4DE08();
   uVar5 = 1;
  }
 }
 return uVar5;
}

/* @@ 0xFFF16207 sub_FFF16207 | 52B | ghidra | callers(2): sub_FFF1623B, sub_FFF1632A */
char sub_FFF16207(void)
{
 char cVar1;
 int iVar2;
 int iVar3;
 cVar1 = '\0';
 if (DAT_000005f1 < 0xb) {
  iVar3 = (uint)DAT_000005f1 * 0x60;
  for (iVar2 = 0; iVar2 < (int)(uint)DAT_000005f3; iVar2 = iVar2 + 1) {
   cVar1 = cVar1 + (&DAT_fff7eafd)[iVar3];
   iVar3 = iVar3 + 8;
  }
  cVar1 = cVar1 + DAT_000005f6;
 }
 return cVar1;
}

/* @@ 0xFFF1623B sub_FFF1623B | 190B | ghidra | callers(1): sub_FFF158E9 */
undefined4 sub_FFF1623B(void)
{
 char cVar2;
 int iVar1;
 uint uVar3;
 char *pcVar4;
 undefined1 *puVar5;
 char acStack_10 [4];
 puVar5 = (undefined1 *)(DAT_000005e0 + (uint)DAT_000005e5);
 if (DAT_000005f1 == '\0') {
  cVar2 = sub_FFF16207();
  if ((byte)(&DAT_fff7e80c)[((int)cVar2 >> 1) * 0x10] < 2) {
   return 1;
  }
  if (DAT_000005e8 == '\0') {
   _DAT_000005ea = 0;
  }
  _DAT_000005ea = _DAT_000005ea + 1;
  uVar3 = (uint)_DAT_000005ea;
  if ((int)((byte)(&DAT_fff7e80c)[((int)cVar2 >> 1) * 0x10] - 1) < (int)uVar3) {
   uVar3 = 0;
   _DAT_000005ea = 0;
  }
  iVar1 = sub_FFF1746F(((int)cVar2 >> 1) + 0x2fU & 0xff,uVar3,acStack_10);
  pcVar4 = acStack_10;
  for (; iVar1 != 0; iVar1 = iVar1 + -1) {
   *puVar5 = *pcVar4;
   puVar5 = puVar5 + 1;
   pcVar4 = pcVar4 + 1;
  }
 }
 else {
  if (DAT_000005f1 != '\x01') {
   return 1;
  }
  cVar2 = sub_FFF16207();
  if ((byte)(&DAT_fff7e51c)[((int)cVar2 >> 1) * 0x10] < 2) {
   return 1;
  }
  if (DAT_000005e8 == '\0') {
   _DAT_000005ea = 0;
  }
  _DAT_000005ea = _DAT_000005ea + 1;
  uVar3 = (uint)_DAT_000005ea;
  if ((int)((byte)(&DAT_fff7e51c)[((int)cVar2 >> 1) * 0x10] - 1) < (int)uVar3) {
   uVar3 = 0;
   _DAT_000005ea = 0;
  }
  iVar1 = sub_FFF1746F((int)cVar2 >> 1 & 0xff,uVar3,acStack_10);
  pcVar4 = acStack_10;
  for (; iVar1 != 0; iVar1 = iVar1 + -1) {
   *puVar5 = *pcVar4;
   puVar5 = puVar5 + 1;
   pcVar4 = pcVar4 + 1;
  }
 }
 DAT_000005e8 = _DAT_000005ea != 0;
 return 0;
}

/* @@ 0xFFF162F9 sub_FFF162F9 | 49B | ghidra | callers(1): sub_FFF158E9 */
undefined4 sub_FFF162F9(void)
{
 int iVar1;
 undefined4 uVar2;
 uVar2 = 2;
 if (DAT_000005f1 == '\b') {
  if (DAT_000005e8 == '\0') {
   iVar1 = sub_FFF16403();
   if (iVar1 != 0) {
    return 2;
   }
   DAT_000005e8 = '\x01';
  }
  else {
   iVar1 = sub_FFF1647D();
   if (iVar1 != 0) {
    return 2;
   }
   DAT_000005e8 = '\0';
  }
  uVar2 = 1;
 }
 return uVar2;
}

/* @@ 0xFFF1632A sub_FFF1632A | 217B | ghidra | callers(0):  */
undefined4 sub_FFF1632A(void)
{
 char cVar3;
 short sVar2;
 int iVar1;
 uint uVar4;
 char *pcVar5;
 uint uVar6;
 undefined1 *puVar7;
 char acStack_10 [4];
 puVar7 = (undefined1 *)(DAT_000005e0 + (uint)DAT_000005e5);
 if (DAT_000005f1 == '\0') {
  cVar3 = sub_FFF16207();
  sVar2 = sub_FFF17430(((int)cVar3 >> 1) + 0x2fU & 0xff);
  if (1 < sVar2) {
   DAT_000005e9 = (char)((int)cVar3 >> 1) + '/';
   _DAT_000005ea = 1;
   DAT_000005e8 = '\x02';
   DAT_000005f0 = 0;
   DAT_000005ec._0_1_ = 0;
   sub_FFF146B0();
   sub_FFF14717();
   uVar6 = (uint)_DAT_000005ea;
   while ((&DAT_0000a81f)[(uVar6 & 0xffff) * 3] == '\0') {
    uVar6 = (uVar6 & 0xffff) + 1;
   }
   _DAT_000005ea = (ushort)uVar6;
   sub_FFF4DE08();
  }
 }
 else if (DAT_000005f1 == '\x01') {
  cVar3 = sub_FFF16207();
  uVar6 = (int)cVar3 >> 1 & 0xff;
  sVar2 = sub_FFF17430(uVar6);
  if (1 < sVar2) {
   if (DAT_000005e8 == '\0') {
    _DAT_000005ea = 0;
   }
   _DAT_000005ea = _DAT_000005ea + 1;
   uVar4 = (uint)_DAT_000005ea;
   if (sVar2 + -1 < (int)uVar4) {
    uVar4 = 0;
    _DAT_000005ea = 0;
   }
   iVar1 = sub_FFF1746F(uVar6,uVar4,acStack_10);
   pcVar5 = acStack_10;
   for (; iVar1 != 0; iVar1 = iVar1 + -1) {
    *puVar7 = *pcVar5;
    puVar7 = puVar7 + 1;
    pcVar5 = pcVar5 + 1;
   }
   DAT_000005e8 = _DAT_000005ea != 0;
  }
 }
 else if (DAT_000005e8 == '\0') {
  iVar1 = sub_FFF16403();
  if (iVar1 == 0) {
   DAT_000005e8 = '\x01';
  }
 }
 else {
  iVar1 = sub_FFF1647D();
  if (iVar1 == 0) {
   DAT_000005e8 = '\0';
  }
 }
 return 0;
}

/* @@ 0xFFF16403 sub_FFF16403 | 122B | ghidra | callers(3): sub_FFF158E9, sub_FFF162F9, sub_FFF1632A */
undefined4 sub_FFF16403(void)
{
 char cVar1;
 uint uVar2;
 byte bVar3;
 char *pcVar4;
 undefined1 *puVar5;
 undefined *puVar6;
 char *pcVar7;
 int iVar8;
 undefined4 uVar9;
 char local_10 [4];
 pcVar4 = local_10;
 uVar2 = (uint)DAT_000005f1;
 uVar9 = 1;
 if ((((uVar2 == 2) || (uVar2 == 3)) || (uVar2 == 5)) || (uVar2 == 6)) {
  puVar6 = &DAT_fff7eafc;
 }
 else {
  if (uVar2 != 8) {
   return 1;
  }
  puVar6 = &DAT_fff7f0fc;
 }
 pcVar7 = puVar6 + (uint)(byte)(&LAB_fff9acdd)[uVar2] * 0x60 + (uint)DAT_000005f3 * 8;
 cVar1 = *pcVar7;
 bVar3 = pcVar7[1];
 iVar8 = 1;
 if (cVar1 != '\0') {
  iVar8 = 2;
 }
 puVar5 = (undefined1 *)(*(int *)(pcVar7 + 4) + (uint)DAT_000005f6);
 for (; iVar8 != 0; iVar8 = iVar8 + -1) {
  *pcVar4 = *puVar5;
  pcVar4 = pcVar4 + 1;
  puVar5 = puVar5 + 1;
 }
 if ((bVar3 != DAT_000005f6) && (local_10[0] != ' ')) {
  sub_FFF15FD6(local_10,cVar1);
  uVar9 = 0;
 }
 return uVar9;
}

/* @@ 0xFFF1647D sub_FFF1647D | 102B | ghidra | callers(3): sub_FFF158E9, sub_FFF162F9, sub_FFF1632A */
undefined4 sub_FFF1647D(void)
{
 char cVar1;
 byte *pbVar2;
 undefined1 *puVar3;
 int iVar4;
 byte local_8 [4];
 pbVar2 = local_8;
 if ((*(char *)(DAT_000005e0 + (uint)DAT_000005e5) == -0x7f) &&
  (((char *)(DAT_000005e0 + (uint)DAT_000005e5))[1] == '@')) {
  sub_FFF1604D('\x01');
  local_8[0] = 0x20;
  sub_FFF15F59(local_8,'\0');
 }
 else {
  iVar4 = (uint)DAT_000005f1 * 0x60 + (uint)DAT_000005f3 * 8;
  cVar1 = (&DAT_fff7eafc)[iVar4];
  if ((uint)DAT_000005f6 == (uint)(byte)(&DAT_fff7eafd)[iVar4]) {
   return 1;
  }
  iVar4 = 1;
  if (cVar1 != '\0') {
   iVar4 = 2;
  }
  puVar3 = (&PTR_LAB_fff7eb00)[(uint)DAT_000005f3 * 2 + (uint)DAT_000005f1 * 0x18] + DAT_000005f6;
  for (; iVar4 != 0; iVar4 = iVar4 + -1) {
   *pbVar2 = *puVar3;
   pbVar2 = pbVar2 + 1;
   puVar3 = puVar3 + 1;
  }
  sub_FFF15FD6(local_8,cVar1);
 }
 return 0;
}

/* @@ 0xFFF164E3 sub_FFF164E3 | 24B | ghidra | callers(0):  */
undefined4 sub_FFF164E3(void)
{
 if (DAT_000005e7 < 3) {
  DAT_000005f9 = 1;
  DAT_000005f8 = DAT_000005f7;
 }
 return 0;
}

/* @@ 0xFFF164FB sub_FFF164FB | 68B | ghidra | callers(2): sub_FFF23E4F, sub_FFF24104 */
undefined4 sub_FFF164FB(char param_1)
{
 int iVar1;
 char *pcVar2;
 iVar1 = DAT_000005e0 + (uint)DAT_000005e4;
 pcVar2 = (char *)(iVar1 + -1);
 if (param_1 == '\x11') {
  if (*pcVar2 != ' ') {
   return 1;
  }
  if (*(char *)(iVar1 + -2) != ' ') {
   return 1;
  }
  if (DAT_000005e4 - 1 == (uint)DAT_000005e5) {
   return 1;
  }
 }
 else {
  if (param_1 != '\x10') {
   return 2;
  }
  if (*pcVar2 != ' ') {
   return 1;
  }
 }
 return 0;
}

/* @@ 0xFFF1653F sub_FFF1653F | 52B | ghidra | callers(0):  */
undefined4 sub_FFF1653F(void)
{
 DAT_000005e8 = 4;
 if (DAT_000005e7 == '\x04') {
  DAT_000005e9 = 0x62;
 }
 else {
  DAT_000005e9 = 0x61;
 }
 _DAT_000005ea = 0;
 DAT_000005f0 = 0;
 DAT_000005f9 = 0;
 DAT_000005ec._0_1_ = 0;
 sub_FFF146B0();
 sub_FFF14717();
 sub_FFF4DE08();
 return 0;
}

/* @@ 0xFFF16573 sub_FFF16573 | 181B | ghidra | callers(1): sub_FFF240BF */
undefined4 sub_FFF16573(void)
{
 uint uVar1;
 int iVar2;
 uVar1 = (uint)DAT_000005e4;
 iVar2 = DAT_000005e0 + uVar1;
 if (DAT_000005f7 != '\x10') {
  if (DAT_000005f7 != '\x11') {
   DAT_000005f1 = DAT_000005f7;
   DAT_000005f8 = DAT_000005f7;
   DAT_000005f9 = 0;
   return 0;
  }
  if (*(char *)(iVar2 + -1) != ' ') {
   return 1;
  }
  if (*(char *)(iVar2 + -2) != ' ') {
   return 1;
  }
  if (uVar1 - 1 == (uint)DAT_000005e5) {
   return 1;
  }
  sub_FFF1671C();
  DAT_000005e8 = 5;
  DAT_000005f8 = DAT_000005f7;
  DAT_000005f9 = 0;
  return 0;
 }
 if (*(char *)(iVar2 + -1) != ' ') {
  return 1;
 }
 DAT_000005e8 = 3;
 if (DAT_000005e7 == '\0') {
  if ((*(char *)(iVar2 + -2) == ' ') && (uVar1 - 1 != (uint)DAT_000005e5)) {
   DAT_000005e9 = 0x5f;
   goto LAB_fff165c8;
  }
 }
 else if (DAT_000005e7 != '\x01') {
  if (DAT_000005e7 != '\x02') {
   DAT_000005e8 = 3;
   return 1;
  }
  DAT_000005e9 = 0x60;
  goto LAB_fff165c8;
 }
 DAT_000005e9 = 0x5e;
LAB_fff165c8:
 _DAT_000005ea = 0;
 DAT_000005f0 = 0;
 DAT_000005f9 = 0;
 DAT_000005f8 = DAT_000005f7;
 DAT_000005ec._0_1_ = 0;
 sub_FFF146B0();
 sub_FFF14717();
 sub_FFF4DE08();
 return 0;
}

/* @@ 0xFFF16628 sub_FFF16628 | 13B | ghidra | callers(2): sub_FFF1CD23, sub_FFF2416A */
void sub_FFF16628(void)
{
 DAT_000005f9 = 0;
 DAT_000005ec._0_2_ = 0;
 return;
}

/* @@ 0xFFF16635 sub_FFF16635 | 20B | ghidra | callers(1): sub_FFF15E38 */
uint sub_FFF16635(void)
{
 char cVar2;
 uint uVar1;
 cVar2 = sub_FFF2BE21();
 uVar1 = sub_FFF1B387(DAT_000005e0,(uint)DAT_000005e4,cVar2);
 return uVar1;
}

/* @@ 0xFFF16649 sub_FFF16649 | 121B | ghidra | callers(3): sub_FFF14A1F, sub_FFF166C2, sub_FFF16738 */
bool sub_FFF16649(ushort *param_1)
{
 short sVar1;
 byte bVar2;
 char cVar3;
 bVar2 = *(byte *)param_1;
 if (bVar2 == 0) {
  return true;
 }
 if (0x5e < bVar2) {
  return true;
 }
 if ((byte)*param_1 == 0) {
  return true;
 }
 if (0x5e < (byte)*param_1) {
  return true;
 }
 *(byte *)param_1 = bVar2 + 0x20;
 cVar3 = (char)*param_1;
 *(char *)((int)param_1 + 1) = cVar3 + ' ';
 if ((uint)*(byte *)param_1 == (*(byte *)param_1 / 2) * 2) {
  cVar3 = cVar3 + -0x62;
 }
 else {
  *(byte *)((int)param_1 + 1) = cVar3 + 0x40U;
  if (0x7f < (byte)(cVar3 + 0x40U)) goto LAB_fff16691;
  cVar3 = cVar3 + '?';
 }
 *(char *)((int)param_1 + 1) = cVar3;
LAB_fff16691:
 bVar2 = *(byte *)param_1;
 if ((bVar2 & 1) != 0) {
  bVar2 = bVar2 + 1;
  *(byte *)param_1 = bVar2;
 }
 cVar3 = (char)((int)(uint)bVar2 >> 1);
 bVar2 = cVar3 + 0x70;
 *(byte *)param_1 = bVar2;
 if (0x9f < bVar2) {
  *(char *)param_1 = cVar3 + -0x50;
 }
 sVar1 = sub_FFF173E9(param_1);
 return sVar1 == 0xffff;
}

/* @@ 0xFFF166C2 sub_FFF166C2 | 90B | ghidra | callers(1): sub_FFF24229 */
int sub_FFF166C2(void)
{
 bool bVar1;
 int iVar2;
 undefined2 local_c;
 iVar2 = 1;
 if (*(char *)(DAT_000005fe + 0x5fa) != ' ') {
  if (DAT_000005fe == 3) {
   local_c._0_1_ = DAT_000005fa * '\n' + DAT_000005fb;
   local_c._1_1_ = DAT_000005fc * '\n' + DAT_000005fd;
   bVar1 = sub_FFF16649(&local_c);
   if (!bVar1) {
    DAT_000005ff = 1;
    iVar2 = sub_FFF15F59((byte *)&local_c,'\x01');
    if (iVar2 == 0) {
     DAT_000005e8 = 0;
     sub_FFF15D58('\0');
    }
   }
  }
  else {
   sub_FFF167D7();
   iVar2 = 0;
  }
 }
 return iVar2;
}

/* @@ 0xFFF1671C sub_FFF1671C | 28B | ghidra | callers(1): sub_FFF16573 */
void sub_FFF1671C(void)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = &DAT_000005fa;
 for (iVar2 = 4; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 _DAT_000005fe = 0;
 sub_FFF145AE('\x01');
 return;
}

/* @@ 0xFFF16738 sub_FFF16738 | 105B | ghidra | callers(1): sub_FFF2418E */
void sub_FFF16738(uint param_1)
{
 uint uVar1;
 byte bVar2;
 bool bVar3;
 int iVar4;
 byte *pbVar5;
 char local_8;
 char local_7;
 bVar2 = DAT_000005fe;
 uVar1 = (uint)DAT_000005fe;
 *(undefined *)(uVar1 + 0x5fa) = (&DAT_fff9ad2e)[param_1 & 0xff];
 if (uVar1 < 3) {
  DAT_000005fe = bVar2 + 1;
 }
 iVar4 = 4;
 pbVar5 = (byte *)&DAT_000005fa;
 do {
  if (9 < *pbVar5) goto LAB_fff16791;
  pbVar5 = pbVar5 + 1;
  iVar4 = iVar4 + -1;
 } while (iVar4 != 0);
 local_8 = DAT_000005fa * '\n' + DAT_000005fb;
 local_7 = DAT_000005fc * '\n' + DAT_000005fd;
 bVar3 = sub_FFF16649((ushort *)&local_8);
 if (bVar3) {
LAB_fff16791:
  DAT_000005ff = 0;
 }
 else {
  DAT_000005ff = 1;
 }
 sub_FFF14587('\0');
 sub_FFF4DE08();
 return;
}

/* @@ 0xFFF167A1 sub_FFF167A1 | 54B | ghidra | callers(1): sub_FFF241B6 */
undefined4 sub_FFF167A1(uint param_1)
{
 uint uVar1;
 undefined4 uVar2;
 uVar1 = param_1 & 0xff;
 uVar2 = 1;
 if (uVar1 < 4) {
  for (; (uVar1 != 0 && (*(char *)(uVar1 + 0x5f9) == ' ')); uVar1 = uVar1 - 1 & 0xff) {
  }
  DAT_000005fe = (undefined1)uVar1;
  uVar2 = 0;
 }
 sub_FFF145AE('\x01');
 return uVar2;
}

/* @@ 0xFFF167D7 sub_FFF167D7 | 37B | ghidra | callers(2): sub_FFF166C2, sub_FFF241F5 */
undefined4 sub_FFF167D7(void)
{
 undefined4 uVar1;
 uVar1 = 1;
 if ((*(char *)(DAT_000005fe + 0x5fa) != ' ') && (DAT_000005fe < 3)) {
  DAT_000005fe = DAT_000005fe + 1;
  uVar1 = 0;
 }
 return uVar1;
}

/* @@ 0xFFF167FC sub_FFF167FC | 22B | ghidra | callers(2): sub_FFF16847, sub_FFF241DB */
bool sub_FFF167FC(void)
{
 bool bVar1;
 bVar1 = DAT_000005fe != '\0';
 if (bVar1) {
  DAT_000005fe = DAT_000005fe + -1;
 }
 return !bVar1;
}

/* @@ 0xFFF16812 sub_FFF16812 | 11B | ghidra | callers(1): sub_FFF2426B */
void sub_FFF16812(void)
{
 DAT_000005e8 = 0;
 return;
}

/* @@ 0xFFF1681D sub_FFF1681D | 42B | ghidra | callers(1): sub_FFF2423E */
undefined4 sub_FFF1681D(void)
{
 undefined4 uVar1;
 uVar1 = 1;
 if ((DAT_000005ff != '\0') || (DAT_000005fe < 3)) {
  uVar1 = 0;
 }
 if (*(char *)(DAT_000005fe + 0x5fa) == ' ') {
  uVar1 = 1;
 }
 return uVar1;
}

/* @@ 0xFFF16847 sub_FFF16847 | 50B | ghidra | callers(1): sub_FFF2420F */
undefined4 sub_FFF16847(void)
{
 char cVar1;
 cVar1 = *(char *)(DAT_000005fe + 0x5fa);
 if (DAT_000005fe == 0) {
  if (cVar1 == ' ') {
   return 0;
  }
 }
 else if (cVar1 == ' ') {
  sub_FFF167FC();
 }
 DAT_000005ff = 0;
 sub_FFF16879();
 return 0;
}

/* @@ 0xFFF16879 sub_FFF16879 | 41B | ghidra | callers(1): sub_FFF16847 */
void sub_FFF16879(void)
{
 uint uVar1;
 uint uVar2;
 uVar2 = (uint)DAT_000005fe;
 for (uVar1 = 4 - uVar2; (uVar1 & 0xff) != 0; uVar1 = (uVar1 & 0xff) - 1) {
  *(undefined1 *)((uVar2 & 0xff) + 0x5fa) = 0x20;
  uVar2 = (uVar2 & 0xff) + 1;
 }
 return;
}

/* @@ 0xFFF168A2 sub_FFF168A2 | 139B | ghidra | callers(2): sub_FFF1692D, sub_FFF38DB3 */
void sub_FFF168A2(undefined1 *param_1,undefined1 *param_2,undefined1 param_3)
{
 undefined1 *puVar1;
 undefined1 *puVar2;
 uint uVar3;
 int iVar4;
 puVar1 = &DAT_0000060c;
 DAT_00000604 = param_1;
 for (uVar3 = (uint)DAT_0000064c; uVar3 != 0; uVar3 = uVar3 - 1) {
  *puVar1 = *param_1;
  puVar1 = puVar1 + 1;
  param_1 = param_1 + 1;
 }
 sub_FFF1733D(&DAT_0000060c);
 puVar1 = &DAT_00000616;
 puVar2 = &DAT_0000060c;
 for (iVar4 = 10; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = *puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = puVar2 + 1;
 }
 DAT_0000064d = 0;
 DAT_0000064e = 0;
 DAT_00000648 = 0x60c;
 if (DAT_00000651 == '\b') {
  DAT_0000064f = DAT_0000060c != '-';
 }
 else if (DAT_00000651 == '\x01') {
  DAT_00000650 = 0;
  puVar1 = &DAT_00000620;
  puVar2 = &DAT_0000060c;
  for (iVar4 = 10; iVar4 != 0; iVar4 = iVar4 + -1) {
   *puVar1 = *puVar2;
   puVar1 = puVar1 + 1;
   puVar2 = puVar2 + 1;
  }
  puVar1 = &DAT_0000062a;
  DAT_00000608 = param_2;
  for (uVar3 = (uint)DAT_0000064c; uVar3 != 0; uVar3 = uVar3 - 1) {
   *puVar1 = *param_2;
   puVar1 = puVar1 + 1;
   param_2 = param_2 + 1;
  }
  sub_FFF1733D(&DAT_0000062a);
  puVar1 = &DAT_00000634;
  puVar2 = &DAT_0000062a;
  for (iVar4 = 10; iVar4 != 0; iVar4 = iVar4 + -1) {
   *puVar1 = *puVar2;
   puVar1 = puVar1 + 1;
   puVar2 = puVar2 + 1;
  }
 }
 DAT_00000652 = param_3;
 DAT_00000653 = param_3;
 return;
}

/* @@ 0xFFF1692D sub_FFF1692D | 53B | ghidra | callers(1): sub_FFF1565A */
void sub_FFF1692D(undefined1 *param_1,undefined1 *param_2,undefined1 param_3,undefined1 param_4,
        undefined4 param_5)
{
 DAT_0000064c = param_3;
 DAT_00000651 = param_4;
 sub_FFF168A2(param_1,param_2,param_5._0_1_);
 _DAT_000005e8 = 0;
 DAT_000005f0 = 0;
 DAT_000005f9 = 0;
 DAT_000005ec = 0;
 DAT_000005f5 = 0;
 DAT_000005e5 = 0;
 DAT_000005e6 = 0;
 DAT_000005f6 = 0;
 return;
}

/* @@ 0xFFF16962 sub_FFF16962 | 227B | ghidra | callers(0):  */
undefined1 sub_FFF16962(void)
{
 undefined1 *puVar1;
 undefined1 *puVar2;
 int iVar3;
 undefined1 local_8 [4];
 iVar3 = 0;
 local_8[0] = 0;
 if (DAT_0000064e == '\0') {
  sub_FFF1727B();
  sub_FFF3BF6F();
  return 4;
 }
 if (DAT_00000651 == 1) {
  iVar3 = sub_FFF16B6C('\x01',local_8);
 }
 else {
  if (DAT_00000651 < 6) {
   sub_FFF16A45();
  }
  else if ((DAT_00000651 != 6) && (DAT_00000651 != 7)) {
   if (DAT_00000651 != 8) goto LAB_fff169d1;
   if (DAT_0000064f != '\0') {
    sub_FFF17212();
   }
  }
  iVar3 = (*DAT_0000054c)(0x60c,0x62a,DAT_00000652,local_8);
 }
LAB_fff169d1:
 if (iVar3 == 0) {
  iVar3 = (*DAT_00000548)(0x60c,0x62a,DAT_00000652);
  if (iVar3 == 1) {
   sub_FFF3BF6F();
  }
  else if (iVar3 == 2) {
   sub_FFF3C2D6();
  }
 }
 else if (DAT_00000651 != 1) {
  puVar1 = &DAT_0000060c;
  puVar2 = &DAT_00000616;
  for (iVar3 = 10; iVar3 != 0; iVar3 = iVar3 + -1) {
   *puVar1 = *puVar2;
   puVar1 = puVar1 + 1;
   puVar2 = puVar2 + 1;
  }
  DAT_0000064d = 0;
  DAT_0000064e = '\0';
  if (DAT_00000651 == 8) {
   DAT_0000064f = DAT_0000060c != '-';
  }
  DAT_00000652 = DAT_00000653;
 }
 return local_8[0];
}

/* @@ 0xFFF16A45 sub_FFF16A45 | 109B | ghidra | callers(2): sub_FFF16962, sub_FFF16B6C */
void sub_FFF16A45(void)
{
 int iVar1;
 uint uVar2;
 iVar1 = DAT_00000648;
 if (DAT_0000064e != '\0') {
  if (DAT_00000651 < 3) {
   if (DAT_0000064d < 3) {
    sub_FFF1705B('\x02');
   }
   uVar2 = 2;
  }
  else if (DAT_00000651 == 3) {
   if (DAT_0000064d < 4) {
    sub_FFF1705B('\x02');
   }
   uVar2 = 3;
  }
  else if (DAT_00000651 == 5) {
   if (DAT_0000064d < 2) {
    sub_FFF1705B('\x02');
   }
   uVar2 = 1;
  }
  else {
   uVar2 = 0;
  }
  for (; uVar2 = uVar2 & 0xff, uVar2 < DAT_0000064c; uVar2 = uVar2 + 1) {
   if (*(char *)(iVar1 + uVar2) == ' ') {
    *(undefined1 *)(uVar2 + iVar1) = 0;
   }
  }
 }
 return;
}

/* @@ 0xFFF16AB2 sub_FFF16AB2 | 120B | ghidra | callers(1): sub_FFF23DA8 */
undefined4 sub_FFF16AB2(void)
{
 undefined4 uVar1;
 uVar1 = 1;
 if (DAT_0000064e == '\0') {
  DAT_0000064e = '\x01';
 }
 if ((DAT_00000651 == '\x04') || ((DAT_00000651 == '\b' && (DAT_0000064f != '\0')))) {
  DAT_00000652 = DAT_00000652 == '\0';
 }
 if ((DAT_00000651 == '\b') && (DAT_0000064f == '\0')) {
  uVar1 = 2;
 }
 else if (DAT_00000651 == '\x06') {
  if (DAT_00000652 == '\x02') {
   DAT_00000652 = '\x03';
  }
  else {
   DAT_00000652 = '\x02';
  }
 }
 else if (DAT_00000651 == '\a') {
  if (DAT_00000652 == '\x04') {
   DAT_00000652 = '\x05';
  }
  else {
   DAT_00000652 = '\x04';
  }
 }
 sub_FFF4DE08();
 return uVar1;
}

/* @@ 0xFFF16B2A sub_FFF16B2A | 66B | ghidra | callers(1): sub_FFF23C03 */
undefined4 sub_FFF16B2A(uint param_1)
{
 if (DAT_0000064e == '\0') {
  DAT_0000064e = '\x01';
 }
 if ((DAT_00000651 == '\b') && (DAT_0000064f == '\0')) {
  DAT_0000064f = '\x01';
  DAT_0000064d = 0;
 }
 *(undefined *)(DAT_00000648 + (uint)DAT_0000064d) = (&DAT_fff9ad38)[param_1 & 0xff];
 sub_FFF16EA9('\x01');
 sub_FFF14587('\0');
 sub_FFF4DE08();
 return 1;
}

/* @@ 0xFFF16B6C sub_FFF16B6C | 280B | ghidra | callers(3): sub_FFF16962, sub_FFF23CCC, sub_FFF23DA8 */
undefined4 sub_FFF16B6C(char param_1,undefined4 param_2)
{
 int iVar1;
 undefined1 *puVar2;
 undefined1 *puVar3;
 if (DAT_00000650 == '\0') {
  sub_FFF16A45();
  iVar1 = (*DAT_0000054c)(0x60c,0x62a,DAT_00000650,param_2);
  sub_FFF1733D(&DAT_0000060c);
  sub_FFF1733D(&DAT_0000062a);
  if (iVar1 == 0) {
   DAT_00000650 = 1;
   DAT_00000648 = 0x62a;
   DAT_0000064d = 0;
   puVar2 = &DAT_00000620;
   puVar3 = &DAT_0000060c;
   for (iVar1 = 10; iVar1 != 0; iVar1 = iVar1 + -1) {
    *puVar2 = *puVar3;
    puVar2 = puVar2 + 1;
    puVar3 = puVar3 + 1;
   }
   puVar2 = &DAT_0000063e;
   puVar3 = &DAT_0000062a;
   for (iVar1 = 10; iVar1 != 0; iVar1 = iVar1 + -1) {
    *puVar2 = *puVar3;
    puVar2 = puVar2 + 1;
    puVar3 = puVar3 + 1;
   }
   return 1;
  }
  if (iVar1 != 1) {
   DAT_0000064d = 0;
   puVar2 = &DAT_0000060c;
   puVar3 = &DAT_00000620;
   for (iVar1 = 10; iVar1 != 0; iVar1 = iVar1 + -1) {
    *puVar2 = *puVar3;
    puVar2 = puVar2 + 1;
    puVar3 = puVar3 + 1;
   }
   return 2;
  }
  puVar2 = &DAT_0000062a;
  puVar3 = &DAT_0000060c;
  for (iVar1 = 10; iVar1 != 0; iVar1 = iVar1 + -1) {
   *puVar2 = *puVar3;
   puVar2 = puVar2 + 1;
   puVar3 = puVar3 + 1;
  }
  puVar2 = &DAT_00000620;
  puVar3 = &DAT_0000060c;
  for (iVar1 = 10; iVar1 != 0; iVar1 = iVar1 + -1) {
   *puVar2 = *puVar3;
   puVar2 = puVar2 + 1;
   puVar3 = puVar3 + 1;
  }
  puVar2 = &DAT_0000063e;
  puVar3 = &DAT_0000060c;
  for (iVar1 = 10; iVar1 != 0; iVar1 = iVar1 + -1) {
   *puVar2 = *puVar3;
   puVar2 = puVar2 + 1;
   puVar3 = puVar3 + 1;
  }
  DAT_00000650 = 1;
  DAT_00000648 = 0x62a;
 }
 else {
  sub_FFF16A45();
  iVar1 = (*DAT_0000054c)(0x60c,0x62a,DAT_00000650,param_2);
  sub_FFF1733D(&DAT_0000060c);
  sub_FFF1733D(&DAT_0000062a);
  if (iVar1 != 0) {
   puVar2 = &DAT_0000062a;
   puVar3 = &DAT_0000063e;
   for (iVar1 = 10; iVar1 != 0; iVar1 = iVar1 + -1) {
    *puVar2 = *puVar3;
    puVar2 = puVar2 + 1;
    puVar3 = puVar3 + 1;
   }
   DAT_0000064d = 0;
   return 2;
  }
  if (param_1 != '\0') {
   puVar2 = &DAT_0000063e;
   puVar3 = &DAT_0000062a;
   for (iVar1 = 10; iVar1 != 0; iVar1 = iVar1 + -1) {
    *puVar2 = *puVar3;
    puVar2 = puVar2 + 1;
    puVar3 = puVar3 + 1;
   }
   return 0;
  }
  DAT_00000650 = 0;
  DAT_00000648 = 0x60c;
 }
 DAT_0000064d = 0;
 return 1;
}

/* @@ 0xFFF16C84 sub_FFF16C84 | 108B | ghidra | callers(0):  */
void sub_FFF16C84(uint param_1)
{
 uint uVar1;
 byte bVar2;
 int iVar3;
 undefined1 *puVar4;
 byte *pbVar5;
 if (DAT_0000064e == '\0') {
  DAT_0000064e = '\x01';
 }
 if ((DAT_00000651 == '\b') && (DAT_0000064f == '\0')) {
  uVar1 = (uint)DAT_000005e4;
  puVar4 = &DAT_00000554;
  for (iVar3 = 0; iVar3 < (int)uVar1; iVar3 = iVar3 + 1) {
   *puVar4 = 0;
   puVar4 = puVar4 + 1;
  }
  DAT_0000064f = '\x01';
  DAT_0000064d = 0;
 }
 pbVar5 = (byte *)(DAT_00000648 + (uint)DAT_0000064d);
 if (*pbVar5 == 0x20) {
  if ((param_1 & 0xff) == 1) {
   *pbVar5 = 1;
  }
  else {
   *pbVar5 = 0;
  }
 }
 else {
  bVar2 = sub_FFF1AD3A(*pbVar5,0,9,param_1 & 0xff);
  *pbVar5 = bVar2;
 }
 sub_FFF4DE08();
 return;
}

/* @@ 0xFFF16CF0 sub_FFF16CF0 | 106B | ghidra | callers(0):  */
void sub_FFF16CF0(char param_1)
{
 undefined1 *puVar1;
 uint uVar2;
 if (DAT_00000651 < 6) {
  uVar2 = (uint)DAT_0000064c;
  if (DAT_0000064e == '\0') {
   DAT_0000064e = '\x01';
  }
  if (param_1 == '\0') {
   puVar1 = &DAT_0000060c;
   for (; uVar2 != 0; uVar2 = uVar2 - 1) {
    *puVar1 = 0;
    puVar1 = puVar1 + 1;
   }
   puVar1 = &DAT_0000062a;
   for (uVar2 = (uint)DAT_0000064c; uVar2 != 0; uVar2 = uVar2 - 1) {
    *puVar1 = 0;
    puVar1 = puVar1 + 1;
   }
   sub_FFF1733D(&DAT_0000060c);
   sub_FFF1733D(&DAT_0000062a);
  }
  else {
   puVar1 = &DAT_0000060c;
   for (; uVar2 != 0; uVar2 = uVar2 - 1) {
    *puVar1 = 0x20;
    puVar1 = puVar1 + 1;
   }
   puVar1 = &DAT_0000062a;
   for (uVar2 = (uint)DAT_0000064c; uVar2 != 0; uVar2 = uVar2 - 1) {
    *puVar1 = 0x20;
    puVar1 = puVar1 + 1;
   }
  }
  DAT_0000064d = 0;
 }
 return;
}

/* @@ 0xFFF16D5A sub_FFF16D5A | 44B | ghidra | callers(2): sub_FFF17286, sub_FFF2E4F0 */
void sub_FFF16D5A(void)
{
 uint uVar1;
 int iVar2;
 undefined1 *puVar3;
 if (DAT_00000651 == '\b') {
  DAT_0000064f = 0;
  uVar1 = (uint)DAT_0000064c;
  puVar3 = &DAT_0000060c;
  for (iVar2 = 0; iVar2 < (int)uVar1; iVar2 = iVar2 + 1) {
   *puVar3 = 0x2d;
   puVar3 = puVar3 + 1;
  }
  DAT_0000064d = 0;
 }
 DAT_0000064e = 1;
 return;
}

/* @@ 0xFFF16D86 sub_FFF16D86 | 291B | ghidra | callers(1): sub_FFF23CCC */
void sub_FFF16D86(uint param_1)
{
 uint uVar1;
 int iVar2;
 uVar1 = param_1 & 0xff;
 iVar2 = 0;
 if (DAT_00000651 < 6) {
  if ((DAT_00000651 == 1) && (DAT_00000650 != '\0')) {
   uVar1 = uVar1 - 0xd;
  }
  if (DAT_00000651 < 3) {
   uVar1 = uVar1 & 0xff;
   uVar1 = (uint)(10 < uVar1) * 10 + (10 >= uVar1) * uVar1 & 0xff;
   if (uVar1 < 3) goto LAB_fff16e98;
   if (uVar1 < 8) {
    if (uVar1 < 4) goto LAB_fff16e33;
LAB_fff16e2b:
    uVar1 = uVar1 - 1;
   }
   else {
LAB_fff16dfa:
    uVar1 = uVar1 - 2;
   }
  }
  else if (DAT_00000651 == 3) {
   uVar1 = uVar1 & 0xff;
   uVar1 = (uint)(0xb < uVar1) * 0xb + (0xb >= uVar1) * uVar1 & 0xff;
   if (uVar1 < 4) goto LAB_fff16e98;
   if (8 < uVar1) goto LAB_fff16dfa;
joined_r0xfff16dd9:
   if (4 < uVar1) goto LAB_fff16e2b;
  }
  else if (DAT_00000651 == 5) {
   uVar1 = uVar1 & 0xff;
   uVar1 = (uint)(7 < uVar1) * 7 + (7 >= uVar1) * uVar1 & 0xff;
   if (uVar1 < 2) goto LAB_fff16e98;
   if (6 < uVar1) goto LAB_fff16dfa;
   if (2 < uVar1) goto LAB_fff16e2b;
  }
  else if (DAT_00000651 == 4) {
   uVar1 = uVar1 & 0xff;
   uVar1 = (uint)(5 < uVar1) * 5 + (5 >= uVar1) * uVar1;
   if (DAT_00000540 == '\"') {
    if ((uVar1 & 0xff) == 0) {
     uVar1 = 0;
    }
    else {
     uVar1 = (uVar1 & 0xff) - 1;
    }
   }
   if ((uVar1 & 0xff) == 0) {
    uVar1 = 0;
   }
   else {
    uVar1 = (uVar1 & 0xff) - 1;
   }
   uVar1 = uVar1 & 0xff;
   if (DAT_00000540 == '\t') goto joined_r0xfff16dd9;
  }
LAB_fff16e33:
  for (; (uVar1 = uVar1 & 0xff, uVar1 != 0 && (*(char *)(uVar1 + 0x60b) == ' '));
    uVar1 = uVar1 - 1) {
  }
 }
 else {
  if (DAT_00000651 == 8) {
   if (DAT_0000064f == '\0') goto LAB_fff16e9a;
   uVar1 = (uint)(5 < uVar1) * 5 + (5 >= uVar1) * uVar1 & 0xff;
   if (uVar1 == 0) goto LAB_fff16e8e;
LAB_fff16e8b:
   iVar2 = 1;
  }
  else if (DAT_00000651 == 7) {
   uVar1 = (uint)(9 < uVar1) * 9 + (9 >= uVar1) * uVar1 & 0xff;
   if (uVar1 == 9) {
LAB_fff16e94:
    iVar2 = 3;
   }
   else if (uVar1 < 7) {
    if (3 < uVar1) goto LAB_fff16e8b;
LAB_fff16e8e:
    iVar2 = 0;
   }
   else {
LAB_fff16e91:
    iVar2 = 2;
   }
  }
  else if (DAT_00000651 == 6) {
   uVar1 = (uint)(8 < uVar1) * 8 + (8 >= uVar1) * uVar1 & 0xff;
   if (uVar1 != 8) {
    if (5 < uVar1) goto LAB_fff16e91;
    if (2 < uVar1) goto LAB_fff16e8b;
    goto LAB_fff16e8e;
   }
   goto LAB_fff16e94;
  }
  uVar1 = uVar1 - iVar2;
 }
LAB_fff16e98:
 DAT_0000064d = (byte)uVar1;
LAB_fff16e9a:
 if (DAT_0000064c <= DAT_0000064d) {
  DAT_0000064d = DAT_0000064c - 1;
 }
 sub_FFF4DE08();
 return;
}

/* @@ 0xFFF16EA9 sub_FFF16EA9 | 189B | ghidra | callers(3): sub_FFF16B2A, sub_FFF16F90, sub_FFF23D86 */
undefined4 sub_FFF16EA9(char param_1)
{
 uint uVar1;
 int iVar2;
 char *pcVar3;
 undefined4 uVar4;
 char *pcVar5;
 bool bVar6;
 uVar4 = 4;
 bVar6 = true;
 if (DAT_0000064e == '\0') {
  DAT_0000064e = '\x01';
 }
 uVar1 = (uint)DAT_0000064d;
 pcVar3 = (char *)(DAT_00000648 + uVar1);
 pcVar5 = (char *)((uint)DAT_0000064c + DAT_00000648);
 if ((((DAT_00000651 < 3) && (uVar1 == 2)) || ((DAT_00000651 == 3 && (uVar1 == 3)))) ||
  ((DAT_00000651 == 5 && (uVar1 == 1)))) {
  iVar2 = sub_FFF1705B(param_1);
  bVar6 = iVar2 != 0;
 }
 if ((((DAT_00000651 != 8) || (DAT_0000064f != '\0')) && (bVar6)) &&
  (((((DAT_00000651 < 3 && (DAT_0000064d < 3)) || ((DAT_00000651 == 3 && (DAT_0000064d < 4)))) ||
   (((DAT_00000651 == 5 && (DAT_0000064d < 2)) || ((DAT_00000651 == 8 || (*pcVar3 != ' '))))))
   && ((int)(uint)DAT_0000064d < (int)(DAT_0000064c - 1))))) {
  DAT_0000064d = DAT_0000064d + 1;
  uVar4 = 3;
  if (((DAT_00000651 < 6) || (DAT_00000651 == 8)) && (param_1 != '\0')) {
   while (pcVar3 = pcVar3 + 1, pcVar3 < pcVar5) {
    *pcVar3 = ' ';
   }
  }
 }
 sub_FFF4DE08();
 return uVar4;
}

/* @@ 0xFFF16F66 sub_FFF16F66 | 42B | ghidra | callers(1): sub_FFF23D59 */
bool sub_FFF16F66(void)
{
 bool bVar1;
 if (DAT_0000064e == '\0') {
  DAT_0000064e = '\x01';
 }
 bVar1 = DAT_0000064d != '\0';
 if (bVar1) {
  DAT_0000064d = DAT_0000064d + -1;
 }
 sub_FFF4DE08();
 return !bVar1;
}

/* @@ 0xFFF16F90 sub_FFF16F90 | 126B | ghidra | callers(1): sub_FFF23C03 */
undefined4 sub_FFF16F90(void)
{
 int iVar1;
 undefined4 uVar2;
 uVar2 = 2;
 if (DAT_00000651 < 6) {
  iVar1 = sub_FFF1700E();
  if (iVar1 != 0) {
   if (DAT_0000064e == '\0') {
    DAT_0000064e = '\x01';
   }
   if (DAT_00000651 < 3) {
    if (DAT_0000064d != '\x02') {
     DAT_0000064d = '\x02';
    }
   }
   else if (DAT_00000651 == 3) {
    if (DAT_0000064d != '\x03') {
     DAT_0000064d = '\x03';
    }
   }
   else if (DAT_00000651 == 5) {
    if (DAT_0000064d != '\x01') {
     DAT_0000064d = '\x01';
    }
   }
   else {
    if (DAT_00000651 != 4) {
     return 2;
    }
    if (DAT_0000064d != '\0') {
     DAT_0000064d = '\0';
    }
   }
   uVar2 = sub_FFF16EA9('\x01');
  }
 }
 else {
  uVar2 = 4;
 }
 return uVar2;
}

/* @@ 0xFFF1700E sub_FFF1700E | 77B | ghidra | callers(2): sub_FFF16F90, sub_FFF1705B */
undefined4 sub_FFF1700E(void)
{
 int iVar1;
 char *pcVar2;
 if (DAT_00000651 == 3) {
  iVar1 = 4;
  pcVar2 = DAT_00000648;
  do {
   if (*pcVar2 != ' ') {
    return 1;
   }
   pcVar2 = pcVar2 + 1;
   iVar1 = iVar1 + -1;
  } while (iVar1 != 0);
 }
 else if (DAT_00000651 < 3) {
  iVar1 = 3;
  pcVar2 = DAT_00000648;
  do {
   if (*pcVar2 != ' ') {
    return 1;
   }
   pcVar2 = pcVar2 + 1;
   iVar1 = iVar1 + -1;
  } while (iVar1 != 0);
 }
 else {
  iVar1 = 2;
  pcVar2 = DAT_00000648;
  do {
   if (*pcVar2 != ' ') {
    return 1;
   }
   pcVar2 = pcVar2 + 1;
   iVar1 = iVar1 + -1;
  } while (iVar1 != 0);
 }
 return 0;
}

/* @@ 0xFFF1705B sub_FFF1705B | 439B | ghidra | callers(2): sub_FFF16A45, sub_FFF16EA9 */
undefined4 sub_FFF1705B(char param_1)
{
 char cVar1;
 uint uVar2;
 int iVar3;
 undefined4 *puVar4;
 uint *puVar5;
 uint *puVar6;
 undefined4 *puVar7;
 int iVar8;
 char *pcVar9;
 uint uVar10;
 char *pcVar11;
 char *pcVar12;
 undefined4 local_14;
 puVar5 = DAT_00000648;
 iVar3 = sub_FFF1700E();
 pcVar9 = (char *)&local_14;
 puVar4 = &local_14;
 pcVar11 = (char *)&local_14;
 puVar7 = &local_14;
 pcVar12 = (char *)&local_14;
 if ((param_1 == '\0') && (iVar3 == 0)) {
  return 0;
 }
 if (DAT_00000651 == 3) {
  local_14 = *puVar5;
  if (iVar3 == 0) {
   local_14 = *puVar5 & 0xffffff00;
  }
  for (uVar10 = 3;
    (uVar10 = uVar10 & 0xff, *(char *)((int)&local_14 + uVar10) == ' ' && (uVar10 != 0));
    uVar10 = uVar10 - 1) {
  }
  cVar1 = local_14._0_1_;
  if (uVar10 == 3) {
   if ((local_14._0_1_ == ' ') || (local_14._0_1_ == '\0')) goto LAB_fff170d1;
   if (local_14._0_1_ == ' ') goto LAB_fff1711f;
   uVar10 = local_14;
   if (local_14._1_1_ == ' ') {
    local_14._1_3_ = (uint3)local_14._2_2_;
    uVar10 = local_14;
   }
LAB_fff170e2:
   local_14 = uVar10;
   if (local_14._2_1_ == ' ') {
    local_14._2_2_ = (ushort)(byte)local_14;
   }
  }
  else {
   if (uVar10 == 2) {
    local_14 = local_14 >> 8;
LAB_fff170d1:
    uVar2 = local_14;
    local_14 = CONCAT13(0x20,local_14._1_3_);
    uVar10 = local_14;
    local_14._1_1_ = SUB41(uVar2,2);
    if ((local_14._1_1_ != ' ') && (local_14._1_1_ != '\0')) goto LAB_fff170e2;
    local_14._2_2_ = (ushort)uVar2;
    local_14._1_3_ = CONCAT12(0x20,local_14._2_2_);
    local_14 = CONCAT13(0x20,local_14._1_3_);
   }
   else {
    if (uVar10 != 1) {
     if (uVar10 == 0) {
      local_14._2_2_ = CONCAT11(0x20,cVar1);
      local_14 = CONCAT22(0x2020,local_14._2_2_);
     }
     goto LAB_fff1711f;
    }
    local_14 = CONCAT22(0x2020,local_14._0_2_);
   }
   if (local_14._2_1_ == '\0') {
    local_14._2_2_ = CONCAT11(0x20,(byte)local_14);
   }
  }
  if ((byte)local_14 == ' ') {
   local_14 = local_14 & 0xffffff00;
  }
LAB_fff1711f:
  if (param_1 == '\x02') {
   iVar3 = 4;
   do {
    if (*pcVar9 == ' ') {
     *pcVar9 = '\0';
    }
    pcVar9 = pcVar9 + 1;
    iVar3 = iVar3 + -1;
   } while (iVar3 != 0);
  }
  *puVar5 = local_14;
  return 1;
 }
 if (2 < DAT_00000651) {
  local_14 = CONCAT22(*(undefined2 *)puVar5,local_14._2_2_);
  if (iVar3 == 0) {
   local_14._0_1_ = (char)((ushort)*(undefined2 *)puVar5 >> 8);
   local_14._1_3_ = (uint3)local_14._2_2_;
  }
  for (uVar10 = 1;
    (uVar10 = uVar10 & 0xff, *(char *)((int)&local_14 + uVar10) == ' ' && (uVar10 != 0));
    uVar10 = uVar10 - 1) {
  }
  if (uVar10 == 1) {
   if (local_14._0_1_ != '\0') goto LAB_fff171f4;
  }
  else {
   if (uVar10 != 0) goto LAB_fff171f4;
   local_14._1_3_ = CONCAT12(local_14._0_1_,local_14._2_2_);
   local_14 = (uint)local_14._1_3_;
  }
  local_14 = CONCAT13(0x20,local_14._1_3_);
LAB_fff171f4:
  if (param_1 == '\x02') {
   iVar3 = 2;
   do {
    if (*pcVar12 == ' ') {
     *pcVar12 = '\0';
    }
    pcVar12 = pcVar12 + 1;
    iVar3 = iVar3 + -1;
   } while (iVar3 != 0);
  }
  *(undefined2 *)puVar5 = local_14._0_2_;
  return 1;
 }
 puVar6 = puVar5;
 for (iVar8 = 3; iVar8 != 0; iVar8 = iVar8 + -1) {
  *(undefined1 *)puVar4 = *(undefined1 *)puVar6;
  puVar4 = (undefined4 *)((int)puVar4 + 1);
  puVar6 = (uint *)((int)puVar6 + 1);
 }
 if (iVar3 == 0) {
  local_14._2_2_ = (ushort)(byte)local_14;
 }
 for (uVar10 = 2;
   (uVar10 = uVar10 & 0xff, *(char *)((int)&local_14 + uVar10) == ' ' && (uVar10 != 0));
   uVar10 = uVar10 - 1) {
 }
 if (uVar10 == 2) {
  if (local_14._0_1_ == '\0') goto LAB_fff1718e;
  if (local_14._0_1_ != ' ') {
   if ((local_14._0_1_ != ' ') && (local_14._1_1_ == ' ')) {
    local_14._1_3_ = (uint3)local_14._2_2_;
   }
   goto LAB_fff171a6;
  }
 }
 else {
  if (uVar10 != 1) {
   if (uVar10 == 0) {
    local_14._2_2_ = CONCAT11(local_14._0_1_,(byte)local_14);
    local_14 = CONCAT22(0x2020,local_14._2_2_);
   }
   goto LAB_fff171a6;
  }
  local_14._2_2_ = CONCAT11(local_14._1_1_,(byte)local_14);
  local_14._1_3_ = CONCAT12(local_14._0_1_,local_14._2_2_);
  local_14 = (uint)local_14._1_3_;
LAB_fff1718e:
  local_14 = CONCAT13(0x20,local_14._1_3_);
 }
 if (local_14._1_1_ == '\0') {
  local_14._1_3_ = CONCAT12(0x20,local_14._2_2_);
 }
LAB_fff171a6:
 if (param_1 == '\x02') {
  iVar3 = 3;
  do {
   if (*pcVar11 == ' ') {
    *pcVar11 = '\0';
   }
   pcVar11 = pcVar11 + 1;
   iVar3 = iVar3 + -1;
  } while (iVar3 != 0);
 }
 for (iVar3 = 3; iVar3 != 0; iVar3 = iVar3 + -1) {
  *(undefined1 *)puVar5 = *(undefined1 *)puVar7;
  puVar5 = (uint *)((int)puVar5 + 1);
  puVar7 = (undefined4 *)((int)puVar7 + 1);
 }
 return 1;
}

/* @@ 0xFFF17212 sub_FFF17212 | 105B | ghidra | callers(1): sub_FFF16962 */
void sub_FFF17212(void)
{
 uint uVar1;
 uint uVar2;
 undefined1 *puVar3;
 uint uVar4;
 int iVar5;
 char *pcVar6;
 undefined1 *puVar7;
 uVar2 = (uint)DAT_0000064c;
 iVar5 = 0;
 for (pcVar6 = &DAT_0000060c; (uVar1 = uVar2, iVar5 < (int)uVar2 && (*pcVar6 == ' '));
   pcVar6 = pcVar6 + 1) {
  *pcVar6 = '\0';
  iVar5 = iVar5 + 1;
 }
 do {
  uVar1 = uVar1 - 1 & 0xff;
  uVar4 = 0;
  if (uVar1 == 0xff) goto LAB_fff17254;
 } while (9 < *(byte *)(uVar1 + 0x60c));
 uVar4 = uVar1;
LAB_fff17254:
 puVar7 = (undefined1 *)(uVar2 + 0x60b);
 for (iVar5 = 0; iVar5 < (int)uVar2; iVar5 = iVar5 + 1) {
  if (uVar4 < uVar2) {
   puVar3 = (undefined1 *)(uVar4 + 0x60c);
   uVar4 = uVar4 - 1 & 0xff;
   *puVar7 = *puVar3;
  }
  else {
   *puVar7 = 0;
  }
  puVar7 = puVar7 + -1;
 }
 return;
}

/* @@ 0xFFF1727B sub_FFF1727B | 11B | ghidra | callers(1): sub_FFF16962 */
void sub_FFF1727B(void)
{
 DAT_0000064e = 0;
 return;
}

/* @@ 0xFFF17286 sub_FFF17286 | 151B | ghidra | callers(1): sub_FFF23C03 */
undefined4 sub_FFF17286(void)
{
 undefined1 *puVar1;
 undefined1 *puVar2;
 int iVar3;
 uint uVar4;
 puVar1 = &DAT_0000060c;
 puVar2 = &DAT_00000616;
 for (iVar3 = 10; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = puVar2 + 1;
 }
 DAT_0000064d = 0;
 DAT_0000064e = 0;
 if (DAT_00000651 == '\b') {
  if (DAT_00000616 == '-') {
   DAT_0000064f = 0;
   sub_FFF16D5A();
   DAT_0000064e = 0;
  }
  else {
   DAT_0000064f = 1;
   DAT_0000060c = DAT_00000616;
  }
 }
 else {
  uVar4 = (uint)DAT_0000064c;
  if (DAT_00000651 == '\x01') {
   DAT_00000650 = 0;
   puVar1 = &DAT_0000060c;
   puVar2 = &DAT_00000616;
   for (; uVar4 != 0; uVar4 = uVar4 - 1) {
    *puVar1 = *puVar2;
    puVar1 = puVar1 + 1;
    puVar2 = puVar2 + 1;
   }
   puVar1 = &DAT_0000062a;
   puVar2 = &DAT_00000634;
   for (uVar4 = (uint)DAT_0000064c; uVar4 != 0; uVar4 = uVar4 - 1) {
    *puVar1 = *puVar2;
    puVar1 = puVar1 + 1;
    puVar2 = puVar2 + 1;
   }
   puVar1 = &DAT_00000620;
   puVar2 = &DAT_00000616;
   for (iVar3 = 10; iVar3 != 0; iVar3 = iVar3 + -1) {
    *puVar1 = *puVar2;
    puVar1 = puVar1 + 1;
    puVar2 = puVar2 + 1;
   }
   puVar1 = &DAT_0000063e;
   puVar2 = &DAT_00000634;
   for (iVar3 = 10; iVar3 != 0; iVar3 = iVar3 + -1) {
    *puVar1 = *puVar2;
    puVar1 = puVar1 + 1;
    puVar2 = puVar2 + 1;
   }
   DAT_00000648 = 0x60c;
  }
  else {
   puVar1 = &DAT_0000060c;
   puVar2 = &DAT_00000616;
   for (; uVar4 != 0; uVar4 = uVar4 - 1) {
    *puVar1 = *puVar2;
    puVar1 = puVar1 + 1;
    puVar2 = puVar2 + 1;
   }
  }
 }
 DAT_00000652 = DAT_00000653;
 return 3;
}

/* @@ 0xFFF1731D sub_FFF1731D | 32B | ghidra | callers(1): sub_FFF157F5 */
void sub_FFF1731D(int param_1,char *param_2,uint param_3)
{
 int iVar1;
 for (iVar1 = 0; iVar1 < (int)(param_3 & 0xff); iVar1 = iVar1 + 1) {
  if (*param_2 == -1) {
   *(char *)(param_1 + iVar1) = ' ';
  }
  else {
   *(char *)(param_1 + iVar1) = *param_2;
  }
  param_2 = param_2 + 1;
 }
 return;
}

/* @@ 0xFFF1733D sub_FFF1733D | 172B | ghidra | callers(3): sub_FFF168A2, sub_FFF16B6C, sub_FFF5133B */
void sub_FFF1733D(char *param_1)
{
 byte bVar1;
 char *pcVar2;
 int iVar3;
 uint uVar4;
 uint uVar5;
 char acStack_14 [12];
 pcVar2 = acStack_14;
 if (DAT_00000651 < 4) {
  for (uVar5 = (uint)DAT_0000064c; uVar5 != 0; uVar5 = uVar5 - 1) {
   *pcVar2 = 0;
   pcVar2 = pcVar2 + 1;
  }
  iVar3 = sub_FFF7B5FB(param_1,acStack_14,(uint)DAT_0000064c);
  if ((iVar3 == 0) && (DAT_00000651 == 1)) {
   for (uVar5 = (uint)DAT_0000064c; uVar5 != 0; uVar5 = uVar5 - 1) {
    *param_1 = ' ';
    param_1 = param_1 + 1;
   }
   return;
  }
  if ((*param_1 == ' ') || (*param_1 == '\0')) {
   *param_1 = ' ';
   if ((((param_1[1] == ' ') && (DAT_00000651 == 3)) || (param_1[1] == '\0')) &&
    ((param_1[1] = ' ', param_1[2] == '\0' && (DAT_00000651 == 3)))) {
    param_1[2] = ' ';
    return;
   }
  }
 }
 else if (DAT_00000651 == 5) {
  if (*param_1 == '\0') {
   *param_1 = ' ';
   return;
  }
 }
 else if (DAT_00000651 == 8) {
  uVar4 = (uint)DAT_0000064c;
  for (uVar5 = 0; uVar5 = uVar5 & 0xff, uVar5 < uVar4; uVar5 = uVar5 + 1) {
   bVar1 = param_1[uVar5];
   if (bVar1 < 10) {
    if (bVar1 != 0) break;
    param_1[uVar5] = 0x20;
    uVar4 = (uint)DAT_0000064c;
   }
  }
  if (uVar5 == uVar4) {
   param_1[uVar5 - 1] = '\0';
  }
 }
 return;
}

/* @@ 0xFFF173E9 sub_FFF173E9 | 71B | ghidra | callers(1): sub_FFF16649 */
short sub_FFF173E9(ushort *param_1)
{
 ushort uVar1;
 int iVar2;
 ushort *puVar3;
 puVar3 = (ushort *)&DAT_fff88754;
 uVar1 = *param_1;
 iVar2 = 0x67;
 do {
  if (uVar1 <= puVar3[1]) {
   if (uVar1 < *puVar3) {
    return -1;
   }
   return (uVar1 - *puVar3) + puVar3[2];
  }
  puVar3 = puVar3 + 3;
  iVar2 = iVar2 + -1;
 } while (iVar2 != 0);
 return -1;
}

/* @@ 0xFFF17430 sub_FFF17430 | 63B | ghidra | callers(1): sub_FFF1632A */
short sub_FFF17430(uint param_1)
{
 uint uVar1;
 short sVar2;
 uVar1 = param_1 & 0xff;
 sVar2 = -1;
 if (uVar1 < 100) {
  if (uVar1 < 0x5e) {
   sVar2 = *(short *)(&DAT_fff7e524 + uVar1 * 0x10) + (ushort)(byte)(&DAT_fff7e51c)[uVar1 * 0x10]
   ;
  }
  else {
   sVar2 = 0x1a3;
   if (((uVar1 != 0x5f) && (sVar2 = 0x29, uVar1 != 0x5e)) && (sVar2 = 0x20, uVar1 == 0x60)) {
    sVar2 = 0x21;
   }
  }
 }
 return sVar2;
}

/* @@ 0xFFF1746F sub_FFF1746F | 203B | ghidra | callers(2): sub_FFF1623B, sub_FFF1632A | strings: !"#$%&'()*+,-./:;<=>?@[\]^_`{|}~;  !"#$%&'()*+,-./:;<=>?@[\]^_`{|}~;  !"#$%&'()*+,-./:;<=>?@[\]^_`{|}~ */
undefined4 sub_FFF1746F(uint param_1,uint param_2,char *param_3)
{
 uint uVar1;
 uint uVar2;
 char cVar4;
 int iVar3;
 undefined4 uVar5;
 uVar1 = param_1 & 0xff;
 uVar2 = param_2 & 0xffff;
 if (99 < uVar1) {
  return 0;
 }
 if (uVar1 < 0x5e) {
  if (uVar2 < (byte)(&DAT_fff7e51c)[uVar1 * 0x10]) {
   *param_3 = (&PTR_LAB_fff7e520)[uVar1 * 4][uVar2 * 2];
   param_3[1] = (&PTR_LAB_fff7e520)[uVar1 * 4][uVar2 * 2 + 1];
  }
  else {
   uVar2 = uVar2 - (byte)(&DAT_fff7e51c)[uVar1 * 0x10] & 0xffff;
   if (*(ushort *)(&DAT_fff7e524 + uVar1 * 0x10) <= uVar2) {
    return 0;
   }
   iVar3 = uVar2 * 2;
   *param_3 = (&PTR_DAT_fff7e528)[uVar1 * 4][iVar3];
   param_3[1] = (&PTR_DAT_fff7e528)[uVar1 * 4][iVar3 + 1];
  }
LAB_fff17533:
  uVar5 = 2;
 }
 else {
  if (uVar1 == 0x5f) {
   if (0x28 < uVar2) {
    uVar1 = uVar2 - 0x29 & 0xffff;
    if (0x179 < uVar1) {
     return 0;
    }
    *param_3 = *(char *)(&DAT_fff986f7 + uVar1);
    param_3[1] = *(char *)((int)&DAT_fff986f7 + uVar1 * 2 + 1);
    goto LAB_fff17533;
   }
LAB_fff174e4:
   cVar4 = (&DAT_fff98672)[uVar2];
  }
  else {
   if (uVar1 == 0x5e) {
    if (0x28 < uVar2) {
     return 0;
    }
    goto LAB_fff174e4;
   }
   if (uVar1 == 0x60) {
    if (0x20 < uVar2) {
     return 0;
    }
    cVar4 = " !\"#$%&\'()*+,-./:;<=>?@[\\]^_`{|}~"[uVar2];
   }
   else {
    if (0x1f < uVar2) {
     return 0;
    }
    cVar4 = "!\"#$%&\'()*+,-./:;<=>?@[\\]^_`{|}~"[uVar2];
   }
  }
  *param_3 = cVar4;
  uVar5 = 1;
 }
 return uVar5;
}

/* @@ 0xFFF1753A sub_FFF1753A | 19B | ghidra | callers(1): sub_FFF1B612 */
void sub_FFF1753A(void)
{
 sub_FFF020A0();
 sub_FFF022D5(0xff);
 sub_FFF020A0();
 sub_FFF0213E();
 return;
}

/* @@ 0xFFF1754D sub_FFF1754D | 97B | ghidra | callers(39): sub_FFF04A69, sub_FFF05483, sub_FFF0698B, sub_FFF06AB2, sub_FFF08AAF */
bool sub_FFF1754D(uint param_1,byte *param_2,int param_3)
{
 byte bVar1;
 uint uVar2;
 bool bVar3;
 while( true ) {
  do {
   sub_FFF020A0();
   uVar2 = 0xa0;
   if (param_1 >> 0x10 != 0) {
    uVar2 = 0xa2;
   }
   bVar3 = sub_FFF022D5(uVar2);
  } while (bVar3);
  bVar3 = sub_FFF1760E((short)param_1);
  if (bVar3) break;
  while( true ) {
   bVar1 = *param_2;
   param_2 = param_2 + 1;
   bVar3 = sub_FFF022D5((uint)bVar1);
   if (bVar3) break;
   param_1 = param_1 + 1;
   param_3 = param_3 + -1;
   if ((param_3 == 0) || ((param_1 & 0xff) == 0)) break;
  }
  if ((bVar3) || (param_3 == 0)) goto LAB_fff1759c;
  sub_FFF0213E();
 }
 bVar3 = true;
LAB_fff1759c:
 sub_FFF0213E();
 DAT_0000da28 = 5;
 return bVar3;
}

/* @@ 0xFFF175AE sub_FFF175AE | 96B | ghidra | callers(48): sub_FFF04A25, sub_FFF04A69, sub_FFF0546D, sub_FFF06AB2, sub_FFF06B54 */
bool sub_FFF175AE(uint param_1,undefined1 *param_2,int param_3)
{
 uint uVar1;
 bool bVar2;
 do {
  sub_FFF020A0();
  uVar1 = 0xa0;
  if (param_1 >> 0x10 != 0) {
   uVar1 = 0xa2;
  }
  bVar2 = sub_FFF022D5(uVar1);
 } while (bVar2);
 bVar2 = sub_FFF1760E((short)param_1);
 if (!bVar2) {
  sub_FFF020A0();
  uVar1 = 0xa1;
  if (param_1 >> 0x10 != 0) {
   uVar1 = 0xa3;
  }
  bVar2 = sub_FFF022D5(uVar1);
  uVar1 = 0;
  if (!bVar2) {
   while( true ) {
    uVar1 = sub_FFF02407(uVar1);
    *param_2 = (char)uVar1;
    param_3 = param_3 + -1;
    if (param_3 == 0) break;
    uVar1 = sub_FFF021B9();
    param_2 = param_2 + 1;
   }
   sub_FFF0224B();
  }
 }
 sub_FFF0213E();
 return bVar2;
}

/* @@ 0xFFF1760E sub_FFF1760E | 24B | ghidra | callers(2): sub_FFF1754D, sub_FFF175AE */
bool sub_FFF1760E(undefined2 param_1)
{
 bool bVar1;
 byte local_4;
 byte bStack_3;
 local_4 = (byte)((ushort)param_1 >> 8);
 bVar1 = sub_FFF022D5((uint)local_4);
 if (bVar1) {
  return true;
 }
 bStack_3 = (byte)param_1;
 bVar1 = sub_FFF022D5((uint)bStack_3);
 return bVar1;
}

/* @@ 0xFFF17626 sub_FFF17626 | 12B | ghidra | callers(3): sub_FFF1CD23, sub_FFF28FBC, sub_FFF29139 */
void sub_FFF17626(void)
{
 undefined1 *puVar1;
 sub_FFF4E661();
 puVar1 = (undefined1 *)sub_FFF1443A();
 sub_FFF182B7(puVar1);
 return;
}

/* @@ 0xFFF17632 sub_FFF17632 | 8B | ghidra | callers(1): sub_FFF28FBC */
void sub_FFF17632(void)
{
 sub_FFF182DB();
 sub_FFF1453E();
 return;
}

/* @@ 0xFFF1763A sub_FFF1763A | 99B | ghidra | callers(5): sub_FFF1B9B1, sub_FFF1CD23, sub_FFF28FBC, sub_FFF42629, sub_FFF42747 */
void sub_FFF1763A(uint param_1)
{
 undefined1 *puVar1;
 int iVar2;
 if ((param_1 & 1) == 0) {
  DAT_0000d5a8 = DAT_0000d5a8 & 0xef;
 }
 else {
  DAT_0000d5a8 = DAT_0000d5a8 | 0x10;
 }
 if ((param_1 & 1) == 0) {
  DAT_0000d5a9 = DAT_0000d5a9 & 0xdf;
 }
 else {
  DAT_0000d5a9 = DAT_0000d5a9 | 0x20;
 }
 DAT_0000d5a9 = DAT_0000d5a9 & 0xef;
 if ((param_1 & 1) == 0) {
  DAT_0000d5aa = DAT_0000d5aa & 0xf7;
 }
 else {
  DAT_0000d5aa = DAT_0000d5aa | 8;
 }
 if ((param_1 & 1) == 0) {
  DAT_0000d5aa = DAT_0000d5aa & 0xfb;
 }
 else {
  DAT_0000d5aa = DAT_0000d5aa | 4;
 }
 DAT_0000d5aa = DAT_0000d5aa & 0xfd;
 puVar1 = &DAT_0000a8a4;
 for (iVar2 = 0xc; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 DAT_0000a8b0 = 0;
 DAT_0000a8b1 = 0;
 DAT_0000a8b2 = 0;
 DAT_0000d9fe._1_1_ = 0;
 DAT_0000a8b3 = 0;
 return;
}

