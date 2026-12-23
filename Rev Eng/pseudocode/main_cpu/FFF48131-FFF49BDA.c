/* @@ 0xFFF48131 sub_FFF48131 | 307B | ghidra | callers(3): sub_FFF47E18, sub_FFF47EA3, sub_FFF47F2A */
int sub_FFF48131(int param_1,char param_2)
{
 byte bVar1;
 uint uVar2;
 int iVar3;
 uint uVar4;
 byte *pbVar5;
 uVar2 = sub_FFF48627(param_1,param_2);
 if (uVar2 == 0xff) {
  return 1;
 }
 pbVar5 = (byte *)(param_1 + uVar2 + 1);
 uVar2 = sub_FFF4864B((int)pbVar5,'.',',');
 iVar3 = sub_FFF483D9(pbVar5,uVar2,0);
 if (iVar3 == 0) {
  if (uVar2 == 3) {
   DAT_0000e2a2 = 0x20;
   DAT_0000e2a3 = *pbVar5;
   DAT_0000e2a4 = pbVar5[1];
   DAT_0000e2a5 = pbVar5[2];
  }
  else if (uVar2 == 4) {
   DAT_0000e2a2 = *pbVar5;
   if (DAT_0000e2a2 == 0x30) {
    DAT_0000e2a2 = 0x20;
   }
   DAT_0000e2a3 = pbVar5[1];
   DAT_0000e2a4 = pbVar5[2];
   DAT_0000e2a5 = pbVar5[3];
  }
  else {
   iVar3 = 1;
  }
 }
 if (iVar3 != 0) {
  return iVar3;
 }
 pbVar5 = pbVar5 + uVar2;
 DAT_0000e2a6 = 0x2e;
 uVar2 = sub_FFF4864B((int)pbVar5,',','\r');
 if ((int)uVar2 < 2) {
  DAT_0000e2a7 = 0x30;
  DAT_0000e2a8 = 0x3030;
  iVar3 = 0;
  goto LAB_fff4820a;
 }
 uVar4 = uVar2 - 1;
 iVar3 = sub_FFF483D9(pbVar5 + 1,uVar4 & 0xff,0);
 if (iVar3 != 0) goto LAB_fff4820a;
 if (uVar4 == 2) {
LAB_fff481eb:
  DAT_0000e2a8 = CONCAT11(pbVar5[2],(char)DAT_0000e2a8);
 }
 else if (uVar4 != 1) {
  DAT_0000e2a8 = (ushort)pbVar5[3];
  goto LAB_fff481eb;
 }
 DAT_0000e2a7 = pbVar5[1];
 if ((char)DAT_0000e2a8 == ' ') {
  DAT_0000e2a8 = CONCAT11(DAT_0000e2a8._0_1_,0x30);
  if (DAT_0000e2a8._0_1_ == ' ') {
   DAT_0000e2a8 = 0x3030;
  }
 }
LAB_fff4820a:
 if ((0x35 < DAT_0000e2a4) ||
  ((DAT_0000e2a2 == 0x39 &&
   ((0x30 < DAT_0000e2a3 ||
   ((DAT_0000e2a3 == 0x30 &&
    ((((DAT_0000e2a4 != 0x30 || (DAT_0000e2a5 != 0x30)) || (DAT_0000e2a7 != 0x30)) ||
    ((DAT_0000e2a8._0_1_ != '0' || ((char)DAT_0000e2a8 != '0')))))))))))) {
  iVar3 = 1;
 }
 bVar1 = pbVar5[uVar2 + 1];
 if ((bVar1 == 0x4e) || (bVar1 == 0x53)) {
  DAT_0000e2aa = bVar1;
 }
 else {
  iVar3 = 1;
 }
 return iVar3;
}

/* @@ 0xFFF48264 sub_FFF48264 | 373B | ghidra | callers(3): sub_FFF47E18, sub_FFF47EA3, sub_FFF47F2A */
int sub_FFF48264(int param_1,char param_2)
{
 byte bVar1;
 uint uVar2;
 int iVar3;
 uint uVar4;
 byte *pbVar5;
 uVar2 = sub_FFF48627(param_1,param_2);
 if (uVar2 == 0xff) {
  return 1;
 }
 pbVar5 = (byte *)(param_1 + uVar2 + 1);
 uVar2 = sub_FFF4864B((int)pbVar5,'.',',');
 iVar3 = sub_FFF483D9(pbVar5,uVar2,0);
 if (iVar3 == 0) {
  if (uVar2 == 3) {
   DAT_0000e2ab = 0x30;
   DAT_0000e2ac = 0x30;
   DAT_0000e2ad = *pbVar5;
   DAT_0000e2ae = pbVar5[1];
   DAT_0000e2af = pbVar5[2];
  }
  else if (uVar2 == 4) {
   DAT_0000e2ab = 0x30;
   DAT_0000e2ac = *pbVar5;
   DAT_0000e2ad = pbVar5[1];
   DAT_0000e2ae = pbVar5[2];
   DAT_0000e2af = pbVar5[3];
  }
  else if (uVar2 == 5) {
   DAT_0000e2ab = *pbVar5;
   DAT_0000e2ac = pbVar5[1];
   DAT_0000e2ad = pbVar5[2];
   DAT_0000e2ae = pbVar5[3];
   DAT_0000e2af = pbVar5[4];
  }
  else {
   iVar3 = 1;
  }
 }
 if (iVar3 != 0) {
  return iVar3;
 }
 DAT_0000e2b0 = 0x2e;
 if ((DAT_0000e2ab == 0x30) && (DAT_0000e2ab = 0x20, DAT_0000e2ac == 0x30)) {
  DAT_0000e2ac = 0x20;
 }
 pbVar5 = pbVar5 + uVar2;
 uVar2 = sub_FFF4864B((int)pbVar5,',','\r');
 if ((int)uVar2 < 2) {
  DAT_0000e2b1 = 0x30;
  DAT_0000e2b2 = 0x3030;
  iVar3 = 0;
  goto LAB_fff48371;
 }
 uVar4 = uVar2 - 1;
 iVar3 = sub_FFF483D9(pbVar5 + 1,uVar4 & 0xff,0);
 if (iVar3 != 0) goto LAB_fff48371;
 if (uVar4 == 2) {
LAB_fff48352:
  DAT_0000e2b2 = CONCAT11(pbVar5[2],(char)DAT_0000e2b2);
 }
 else if (uVar4 != 1) {
  DAT_0000e2b2 = (ushort)pbVar5[3];
  goto LAB_fff48352;
 }
 DAT_0000e2b1 = pbVar5[1];
 if ((char)DAT_0000e2b2 == ' ') {
  DAT_0000e2b2 = CONCAT11(DAT_0000e2b2._0_1_,0x30);
  if (DAT_0000e2b2._0_1_ == ' ') {
   DAT_0000e2b2 = 0x3030;
  }
 }
LAB_fff48371:
 if (((0x35 < DAT_0000e2ae) || (0x31 < DAT_0000e2ab)) ||
  ((DAT_0000e2ab == 0x31 &&
   ((0x38 < DAT_0000e2ac ||
   ((DAT_0000e2ac == 0x38 &&
    (((((DAT_0000e2ad != 0x30 || (DAT_0000e2ae != 0x30)) || (DAT_0000e2af != 0x30)) ||
     ((DAT_0000e2b1 != 0x30 || (DAT_0000e2b2._0_1_ != '0')))) || ((char)DAT_0000e2b2 != '0'))))
   )))))) {
  iVar3 = 1;
 }
 bVar1 = pbVar5[uVar2 + 1];
 if ((bVar1 == 0x45) || (bVar1 == 0x57)) {
  DAT_0000e2b4 = bVar1;
 }
 else {
  iVar3 = 1;
 }
 return iVar3;
}

/* @@ 0xFFF483D9 sub_FFF483D9 | 50B | ghidra | callers(13): sub_FFF48131, sub_FFF48264, sub_FFF4840B, sub_FFF4846B, sub_FFF484EA */
undefined4 sub_FFF483D9(byte *param_1,uint param_2,byte param_3)
{
 byte bVar1;
 int iVar2;
 iVar2 = 0;
 while( true ) {
  if ((int)(param_2 & 0xff) <= iVar2) {
   return 0;
  }
  bVar1 = *param_1;
  param_1 = param_1 + 1;
  if ((((bVar1 < 0x30) || (0x39 < bVar1)) && ((param_3 == 0 || (bVar1 != 0x2e)))) &&
   ((param_3 < 2 || (bVar1 != 0x2d)))) break;
  iVar2 = iVar2 + 1;
 }
 return 1;
}

/* @@ 0xFFF4840B sub_FFF4840B | 96B | ghidra | callers(3): sub_FFF4846B, sub_FFF48EA2, sub_FFF48EDC */
int sub_FFF4840B(byte *param_1)
{
 int iVar1;
 iVar1 = sub_FFF483D9(param_1,6,0);
 if (iVar1 == 0) {
  if (0x17 < (byte)((*param_1 - 0x30) * '\n' + (param_1[1] - 0x30))) {
   iVar1 = 1;
  }
  if (0x3b < (byte)((param_1[2] - 0x30) * '\n' + (param_1[3] - 0x30))) {
   iVar1 = 1;
  }
  if (0x3b < (byte)((param_1[4] - 0x30) * '\n' + (param_1[5] - 0x30))) {
   iVar1 = 1;
  }
 }
 return iVar1;
}

/* @@ 0xFFF4846B sub_FFF4846B | 127B | ghidra | callers(2): sub_FFF48F53, sub_FFF49014 */
int sub_FFF4846B(int param_1,char param_2,byte *param_3)
{
 uint uVar1;
 byte *pbVar2;
 byte *pbVar3;
 byte *pbVar4;
 int iVar5;
 uint uVar6;
 int iVar7;
 byte *pbVar8;
 uVar1 = sub_FFF48627(param_1,param_2);
 iVar7 = 1;
 if (uVar1 != 0xff) {
  pbVar2 = param_3;
  for (iVar5 = 9; iVar5 != 0; iVar5 = iVar5 + -1) {
   *pbVar2 = 0x30;
   pbVar2 = pbVar2 + 1;
  }
  pbVar2 = (byte *)(param_1 + uVar1 + 1);
  uVar1 = sub_FFF4864B((int)pbVar2,'.',',');
  if ((int)uVar1 < 7) {
   pbVar8 = param_3 + 6;
   pbVar3 = pbVar8 + -uVar1;
   pbVar4 = pbVar2;
   for (uVar6 = uVar1; uVar6 != 0; uVar6 = uVar6 - 1) {
    *pbVar3 = *pbVar4;
    pbVar3 = pbVar3 + 1;
    pbVar4 = pbVar4 + 1;
   }
   iVar7 = sub_FFF4840B(param_3);
   if (iVar7 == 0) {
    uVar6 = sub_FFF4864B((int)(pbVar2 + uVar1),',','\r');
    if (1 < (int)uVar6) {
     pbVar2 = pbVar2 + uVar1 + 1;
     uVar1 = uVar6 - 1 & 0xff;
     iVar7 = sub_FFF483D9(pbVar2,uVar1,0);
     if (iVar7 == 0) {
      for (uVar1 = (uint)(3 < uVar1) * 3 + (3 >= uVar1) * uVar1 & 0xff; uVar1 != 0;
        uVar1 = uVar1 - 1) {
       *pbVar8 = *pbVar2;
       pbVar8 = pbVar8 + 1;
       pbVar2 = pbVar2 + 1;
      }
     }
    }
   }
  }
 }
 return iVar7;
}

/* @@ 0xFFF484EA sub_FFF484EA | 103B | ghidra | callers(1): sub_FFF48F53 */
int sub_FFF484EA(byte *param_1)
{
 byte *pbVar1;
 undefined1 *puVar2;
 int iVar3;
 byte bVar4;
 byte bVar5;
 byte abStack_10 [12];
 pbVar1 = abStack_10;
 puVar2 = &DAT_fff9ee86;
 for (iVar3 = 0xc; iVar3 != 0; iVar3 = iVar3 + -1) {
  *pbVar1 = *puVar2;
  pbVar1 = pbVar1 + 1;
  puVar2 = puVar2 + 1;
 }
 iVar3 = sub_FFF483D9(param_1,6,0);
 if (iVar3 == 0) {
  bVar4 = (param_1[3] - 0x30) + (param_1[2] - 0x30) * '\n';
  if ((bVar4 != 0) && (bVar4 < 0xd)) {
   bVar5 = (param_1[1] - 0x30) + (*param_1 - 0x30) * '\n';
   if ((bVar5 != 0) && (bVar5 <= abStack_10[(byte)(bVar4 - 1)])) {
    return 0;
   }
  }
  iVar3 = 1;
 }
 return iVar3;
}

/* @@ 0xFFF48551 sub_FFF48551 | 214B | ghidra | callers(1): sub_FFF49014 */
undefined4 sub_FFF48551(byte *param_1,byte *param_2,byte *param_3)
{
 uint uVar1;
 byte *pbVar2;
 undefined1 *puVar3;
 int iVar4;
 uint uVar5;
 byte bVar6;
 byte bVar7;
 byte abStack_1c [12];
 pbVar2 = abStack_1c;
 puVar3 = &DAT_fff9ee92;
 for (iVar4 = 0xc; iVar4 != 0; iVar4 = iVar4 + -1) {
  *pbVar2 = *puVar3;
  pbVar2 = pbVar2 + 1;
  puVar3 = puVar3 + 1;
 }
 iVar4 = sub_FFF483D9(param_1,4,0);
 if ((((iVar4 == 0) && (iVar4 = sub_FFF483D9(param_2,2,0), iVar4 == 0)) &&
   (iVar4 = sub_FFF483D9(param_3,2,0), iVar4 == 0)) &&
  ((bVar7 = (param_2[1] - 0x30) + (*param_2 - 0x30) * '\n', bVar7 != 0 && (bVar7 < 0xd)))) {
  uVar5 = (*param_1 - 0x30) * 1000 + (param_1[1] - 0x30) * 100 + (param_1[2] - 0x30) * 10 +
      (param_1[3] - 0x30);
  uVar1 = uVar5 & 0xffff;
  if ((((uVar5 & 3) == 0) && (uVar1 != (uVar1 / 100) * 100)) || (uVar1 == (uVar1 / 400) * 400)) {
   abStack_1c[1] = abStack_1c[1] + '\x01';
  }
  bVar6 = (*param_3 - 0x30) * '\n' + (param_3[1] - 0x30);
  if ((bVar6 != 0) && (bVar6 <= abStack_1c[(byte)(bVar7 - 1)])) {
   return 0;
  }
 }
 return 1;
}

/* @@ 0xFFF48627 sub_FFF48627 | 36B | ghidra | callers(13): sub_FFF48109, sub_FFF48131, sub_FFF48264, sub_FFF4846B, sub_FFF48A3E */
uint sub_FFF48627(int param_1,char param_2)
{
 char cVar1;
 uint uVar2;
 uVar2 = 0;
 while( true ) {
  uVar2 = uVar2 & 0xff;
  cVar1 = *(char *)(param_1 + uVar2);
  if (cVar1 == '\r') {
   return 0xff;
  }
  if (((cVar1 == ',') || (cVar1 == '*')) && (param_2 = param_2 + -1, param_2 == '\0')) break;
  uVar2 = uVar2 + 1;
 }
 return uVar2;
}

/* @@ 0xFFF4864B sub_FFF4864B | 32B | ghidra | callers(3): sub_FFF48131, sub_FFF48264, sub_FFF4846B */
uint sub_FFF4864B(int param_1,char param_2,char param_3)
{
 char cVar1;
 uint uVar2;
 uVar2 = 0;
 while( true ) {
  uVar2 = uVar2 & 0xff;
  cVar1 = *(char *)(param_1 + uVar2);
  if ((param_2 == cVar1) || (param_3 == cVar1)) break;
  uVar2 = uVar2 + 1;
  if (cVar1 == '\r') {
   return 0xff;
  }
 }
 return uVar2;
}

/* @@ 0xFFF4866B sub_FFF4866B | 47B | ghidra | callers(1): sub_FFF48A73 */
uint sub_FFF4866B(int param_1,char param_2,char param_3,char param_4)
{
 char cVar1;
 uint uVar2;
 uVar2 = 0;
 while( true ) {
  uVar2 = uVar2 & 0xff;
  cVar1 = *(char *)(param_1 + uVar2);
  if (((param_2 == cVar1) || (param_3 == cVar1)) || (param_4 == cVar1)) {
   return uVar2;
  }
  if (((cVar1 == '\n') || (cVar1 == '\r')) || (uVar2 == 0xff)) break;
  uVar2 = uVar2 + 1;
 }
 return 0xff;
}

/* @@ 0xFFF4869A sub_FFF4869A | 11B | ghidra | callers(0):  */
void sub_FFF4869A(undefined1 *param_1)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = &DAT_00000b34;
 for (iVar2 = 9; iVar2 != 0; iVar2 = iVar2 + -1) {
  *param_1 = *puVar1;
  param_1 = param_1 + 1;
  puVar1 = puVar1 + 1;
 }
 return;
}

/* @@ 0xFFF486A5 sub_FFF486A5 | 11B | ghidra | callers(0):  */
void sub_FFF486A5(undefined1 *param_1)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = &DAT_00000b3d;
 for (iVar2 = 10; iVar2 != 0; iVar2 = iVar2 + -1) {
  *param_1 = *puVar1;
  param_1 = param_1 + 1;
  puVar1 = puVar1 + 1;
 }
 return;
}

/* @@ 0xFFF486B0 sub_FFF486B0 | 11B | ghidra | callers(1): sub_FFF55F6A */
void sub_FFF486B0(undefined1 *param_1)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = &DAT_00000b1a;
 for (iVar2 = 6; iVar2 != 0; iVar2 = iVar2 + -1) {
  *param_1 = *puVar1;
  param_1 = param_1 + 1;
  puVar1 = puVar1 + 1;
 }
 return;
}

/* @@ 0xFFF486BB sub_FFF486BB | 151B | ghidra | callers(1): sub_FFF46159 */
void sub_FFF486BB(void)
{
 int iVar1;
 int iVar2;
 bool bVar3;
 iVar2 = DAT_00000b24;
 iVar1 = DAT_00000b20;
 if ((DAT_00000b28 == 0x7fffffff) || (DAT_00000b13 != '3')) {
  DAT_00000b20 = 0x7fffffff;
 }
 else {
  DAT_00000c20 = DAT_00000b28;
  DAT_00000b20 = DAT_00000b28;
  DAT_00000b24 = DAT_00000b28;
 }
 bVar3 = sub_FFF48918();
 if (!bVar3) {
  DAT_00000b28 = 0x7fffffff;
  DAT_00000b20 = 0x7fffffff;
  DAT_00000b24 = 0x7fffffff;
 }
 if (DAT_00003fd2 == 0) {
  if (DAT_00000c20 != 0x7fffffff) {
   DAT_00000c20 = 0x7fffffff;
   sub_FFF4A2BD();
  }
  DAT_00000b28 = 0x7fffffff;
  DAT_00000b20 = 0x7fffffff;
  DAT_00000b24 = 0x7fffffff;
 }
 if (iVar2 != DAT_00000b24) {
  DAT_00000b11 = 1;
 }
 if (iVar1 != DAT_00000b20) {
  DAT_00000b12 = 1;
 }
 return;
}

/* @@ 0xFFF48752 sub_FFF48752 | 9B | ghidra | callers(1): sub_FFF315A4 */
undefined4 sub_FFF48752(void)
{
 return DAT_00000b20;
}

/* @@ 0xFFF4875B sub_FFF4875B | 9B | ghidra | callers(2): sub_FFF2C74E, sub_FFF54E2B */
undefined4 sub_FFF4875B(void)
{
 return DAT_00000b24;
}

/* @@ 0xFFF48764 sub_FFF48764 | 23B | ghidra | callers(1): sub_FFF544D3 */
void sub_FFF48764(void)
{
 DAT_0000dd27 = 0;
 DAT_0000dd28 = 0;
 DAT_0000dd2a = 0;
 DAT_0000dd29 = 0;
 return;
}

/* @@ 0xFFF4877B sub_FFF4877B | 68B | ghidra | callers(1): sub_FFF4EBC0 */
void sub_FFF4877B(void)
{
 if (DAT_0000dd27 != DAT_0000dd29) {
  DAT_0000dd29 = DAT_0000dd27;
  if (DAT_0000dd27 == '\x01') {
   sub_FFF260C0();
  }
  sub_FFF4DE08();
 }
 if (DAT_0000dd28 == DAT_0000dd2a) {
  return;
 }
 DAT_0000dd2a = DAT_0000dd28;
 if (DAT_0000dd28 == '\0') {
  sub_FFF260C0();
 }
 sub_FFF4DE08();
 return;
}

/* @@ 0xFFF487BF sub_FFF487BF | 52B | ghidra | callers(1): sub_FFF46DA1 */
void sub_FFF487BF(char param_1)
{
 if (DAT_0000dd27 != '\x01') {
  DAT_0000e1a4 = 1;
  DAT_00003fce = 2000;
 }
 DAT_0000e9d8 = 0;
 DAT_0000dd28 = param_1 == '\x02';
 DAT_0000dd27 = 1;
 return;
}

/* @@ 0xFFF487F3 sub_FFF487F3 | 39B | ghidra | callers(1): sub_FFF46159 */
void sub_FFF487F3(void)
{
 if ((DAT_0000dd27 == '\x01') && (0xe < DAT_0000e9d8)) {
  DAT_0000dd28 = 0;
  DAT_0000e9d5 = 0;
  DAT_0000dd27 = '\0';
 }
 return;
}

/* @@ 0xFFF4881A sub_FFF4881A | 228B | ghidra | callers(2): sub_FFF544D3, sub_FFF54525 */
void sub_FFF4881A(void)
{
 undefined1 *puVar1;
 int iVar2;
 sub_FFF35CF7();
 DAT_0000dd00 = 0;
 DAT_00000b13 = 0x31;
 puVar1 = &DAT_0000dd01;
 for (iVar2 = 0x13; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_0000dd14;
 for (iVar2 = 0x13; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_0000e23a;
 for (iVar2 = 9; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_0000e243;
 for (iVar2 = 10; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 _DAT_00000b2c = 0xffffffff;
 _DAT_00000b30 = 0xffffffff;
 DAT_00000b20 = 0x7fffffff;
 DAT_00000b24 = 0x7fffffff;
 DAT_00000b28 = 0x7fffffff;
 DAT_00000c20 = 0x7fffffff;
 puVar1 = &DAT_00000b14;
 for (iVar2 = 6; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_00000b1a;
 for (iVar2 = 6; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_0000e20f;
 for (iVar2 = 0xc; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_000038d4;
 for (iVar2 = 0xd8; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 DAT_0000e20e = 1;
 DAT_00000ba0 = 0;
 _DAT_00000b10 = 0;
 DAT_00000b12 = 0;
 DAT_0000e1a5 = DAT_0000e1a5 & 0x5a;
 DAT_0000e437 = 0;
 DAT_000039c0 = DAT_000039c0 & 0x87;
 sub_FFF35D14();
 return;
}

/* @@ 0xFFF488FE sub_FFF488FE | 26B | ghidra | callers(1): sub_FFF315A4 */
undefined4 sub_FFF488FE(void)
{
 if (DAT_00000b13 == '2') {
  return 2;
 }
 if (DAT_00000b13 == '3') {
  return 3;
 }
 return 1;
}

/* @@ 0xFFF48918 sub_FFF48918 | 14B | ghidra | callers(2): sub_FFF486BB, sub_FFF54DC9 */
bool sub_FFF48918(void)
{
 return (DAT_0000e1a5 & 0x20) != 0;
}

/* @@ 0xFFF48926 sub_FFF48926 | 18B | ghidra | callers(2): sub_FFF48F53, sub_FFF49014 */
void sub_FFF48926(void)
{
 DAT_0000e9d3 = 0x78;
 DAT_0000e1a5 = DAT_0000e1a5 | 4;
 return;
}

/* @@ 0xFFF48938 sub_FFF48938 | 129B | ghidra | callers(2): sub_FFF48F53, sub_FFF49014 */
void sub_FFF48938(byte *param_1,byte *param_2,undefined1 param_3,uint param_4)
{
 byte bVar1;
 int iVar2;
 byte *pbVar3;
 sub_FFF1AF11(&DAT_000039ae,param_1 + 4,2);
 sub_FFF1AF11(&DAT_000039af,param_1 + 2,2);
 sub_FFF1AF11(&DAT_000039b0,param_1,2);
 sub_FFF1AF11(&DAT_000039b1,param_2,2);
 sub_FFF1AF11(&DAT_000039b2,param_2 + 2,2);
 pbVar3 = param_2 + 4;
 iVar2 = 5;
 DAT_000039b4 = 0;
 do {
  bVar1 = *pbVar3;
  pbVar3 = pbVar3 + 1;
  DAT_000039b4 = (bVar1 - 0x30) + DAT_000039b4 * 10;
  iVar2 = iVar2 + -1;
 } while (iVar2 != 0);
 if ((param_4 & 1) == 0) {
  DAT_000039c0 = DAT_000039c0 & 0x7f;
 }
 else {
  DAT_000039c0 = DAT_000039c0 | 0x80;
 }
 DAT_000039c0 = DAT_000039c0 | 0x20;
 DAT_000039b6 = param_3;
 return;
}

/* @@ 0xFFF489B9 sub_FFF489B9 | 26B | ghidra | callers(1): sub_FFF54CE6 */
undefined1 sub_FFF489B9(void)
{
 undefined1 uVar1;
 sub_FFF35CF7();
 uVar1 = DAT_00000b10;
 DAT_00000b10 = 0;
 sub_FFF35D14();
 return uVar1;
}

/* @@ 0xFFF489D3 sub_FFF489D3 | 12B | ghidra | callers(1): sub_FFF24E6D */
undefined1 sub_FFF489D3(void)
{
 undefined1 uVar1;
 uVar1 = DAT_00000b11;
 DAT_00000b11 = 0;
 return uVar1;
}

/* @@ 0xFFF489DF sub_FFF489DF | 12B | ghidra | callers(1): sub_FFF24E6D */
undefined1 sub_FFF489DF(void)
{
 undefined1 uVar1;
 uVar1 = DAT_00000b12;
 DAT_00000b12 = 0;
 return uVar1;
}

/* @@ 0xFFF489EB sub_FFF489EB | 11B | ghidra | callers(2): sub_FFF4A675, sub_FFF54641 */
void sub_FFF489EB(undefined1 *param_1)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = &DAT_00000baa;
 for (iVar2 = 9; iVar2 != 0; iVar2 = iVar2 + -1) {
  *param_1 = *puVar1;
  param_1 = param_1 + 1;
  puVar1 = puVar1 + 1;
 }
 return;
}

/* @@ 0xFFF489F6 sub_FFF489F6 | 11B | ghidra | callers(2): sub_FFF4A675, sub_FFF54641 */
void sub_FFF489F6(undefined1 *param_1)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = &DAT_00000bb3;
 for (iVar2 = 10; iVar2 != 0; iVar2 = iVar2 + -1) {
  *param_1 = *puVar1;
  param_1 = param_1 + 1;
  puVar1 = puVar1 + 1;
 }
 return;
}

/* @@ 0xFFF48A01 sub_FFF48A01 | 14B | ghidra | callers(4): sub_FFF30BDD, sub_FFF312EB, sub_FFF48A0F, sub_FFF54BD1 */
bool sub_FFF48A01(void)
{
 return (DAT_0000e1a5 & 8) != 0;
}

/* @@ 0xFFF48A0F sub_FFF48A0F | 38B | ghidra | callers(3): sub_FFF2CE54, sub_FFF30BDD, sub_FFF54641 */
undefined4 sub_FFF48A0F(void)
{
 bool bVar1;
 bVar1 = sub_FFF48A01();
 if (((bVar1) && (DAT_00000baa != ' ')) && (DAT_00000bb3 != ' ')) {
  return 1;
 }
 return 0;
}

/* @@ 0xFFF48A35 sub_FFF48A35 | 9B | ghidra | callers(1): sub_FFF54BD1 */
undefined1 sub_FFF48A35(void)
{
 return DAT_00000ba0;
}

/* @@ 0xFFF48A3E sub_FFF48A3E | 53B | ghidra | callers(1): sub_FFF48D34 */
undefined4 sub_FFF48A3E(byte *param_1,int param_2,char param_3,byte param_4,undefined4 param_5)
{
 uint uVar1;
 byte bVar2;
 undefined4 uVar3;
 uVar1 = sub_FFF48627(param_2,param_3);
 uVar3 = 1;
 if (((uVar1 != 0xff) && (bVar2 = *(char *)(param_2 + uVar1 + 1) - 0x30, param_4 <= bVar2)) &&
  (bVar2 <= param_5._0_1_)) {
  *param_1 = bVar2;
  uVar3 = 0;
 }
 return uVar3;
}

/* @@ 0xFFF48A73 sub_FFF48A73 | 112B | ghidra | callers(2): sub_FFF48C22, sub_FFF48C65 */
uint sub_FFF48A73(ushort *param_1,undefined1 *param_2,ushort param_3)
{
 byte *pbVar1;
 uint uVar2;
 int iVar3;
 ushort uVar4;
 byte abStack_18 [4];
 byte local_14;
 byte local_13;
 pbVar1 = abStack_18;
 for (iVar3 = 4; iVar3 != 0; iVar3 = iVar3 + -1) {
  *pbVar1 = 0x30;
  pbVar1 = pbVar1 + 1;
 }
 uVar2 = sub_FFF4866B((int)param_2,',','*','\r');
 if (uVar2 == 3) {
  abStack_18[1] = *param_2;
  param_2 = param_2 + 1;
LAB_fff48aac:
  abStack_18[2] = *param_2;
  param_2 = param_2 + 1;
LAB_fff48ab1:
  abStack_18[3] = *param_2;
LAB_fff48ab4:
  iVar3 = sub_FFF1AF11((char *)&local_14,abStack_18,4);
  if (iVar3 == 0) {
   uVar4 = (ushort)local_13 + (ushort)local_14 * 100;
   *param_1 = uVar4;
   uVar2 = uVar2 + 1;
   if (uVar4 <= param_3) goto LAB_fff48ade;
  }
 }
 else {
  if (uVar2 == 2) goto LAB_fff48aac;
  if (uVar2 == 1) goto LAB_fff48ab1;
  if (uVar2 == 0) goto LAB_fff48ab4;
 }
 uVar2 = 0xffff;
LAB_fff48ade:
 return uVar2 & 0xffff;
}

/* @@ 0xFFF48AE3 sub_FFF48AE3 | 77B | ghidra | callers(4): sub_FFF48B30, sub_FFF48BC9, sub_FFF48E07, sub_FFF49014 */
uint sub_FFF48AE3(undefined1 *param_1,int param_2,char param_3,uint param_4)
{
 uint uVar1;
 uint uVar2;
 undefined1 *puVar3;
 uint uVar4;
 *param_1 = 0;
 uVar1 = sub_FFF48627(param_2,param_3);
 uVar4 = 0xff;
 uVar2 = sub_FFF48627(param_2,param_3 + '\x01');
 if ((uVar1 != 0xff) && (uVar2 != 0xff)) {
  uVar2 = uVar2 - (uVar1 + 1) & 0xff;
  if (uVar2 != 0) {
   uVar4 = param_4 & 0xff;
   puVar3 = (undefined1 *)((uVar1 + 1 & 0xff) + param_2);
   uVar4 = (uVar4 < uVar2) * uVar4 + (uVar4 >= uVar2) * uVar2 & 0xff;
   for (uVar1 = uVar4; uVar1 != 0; uVar1 = uVar1 - 1) {
    *param_1 = *puVar3;
    param_1 = param_1 + 1;
    puVar3 = puVar3 + 1;
   }
  }
 }
 return uVar4;
}

/* @@ 0xFFF48B30 sub_FFF48B30 | 153B | ghidra | callers(1): sub_FFF47C26 */
void sub_FFF48B30(undefined1 *param_1,uint param_2,int param_3,char param_4)
{
 uint uVar1;
 uint uVar2;
 uint uVar3;
 undefined1 *puVar4;
 char *pcVar5;
 char *pcVar6;
 int iVar7;
 uint uVar8;
 uint uVar9;
 char local_30 [12];
 int local_24;
 uVar1 = param_2 & 0xff;
 local_24 = param_3;
 uVar3 = sub_FFF48AE3(local_30,param_3,param_4,10);
 pcVar6 = local_30;
 pcVar5 = local_30;
 uVar9 = 0;
 if (uVar3 != 0xff) {
  iVar7 = 0;
  while( true ) {
   if (((int)uVar3 <= iVar7) || (*pcVar6 == '.')) goto LAB_fff48b73;
   uVar9 = uVar9 + 1 & 0xff;
   if (uVar1 < uVar9) break;
   iVar7 = iVar7 + 1;
   pcVar6 = pcVar6 + 1;
  }
  uVar9 = uVar1;
LAB_fff48b73:
  uVar2 = uVar1 - uVar9 & 0xff;
  puVar4 = param_1;
  for (uVar8 = uVar2; uVar8 != 0; uVar8 = uVar8 - 1) {
   *puVar4 = 0x30;
   puVar4 = puVar4 + 1;
  }
  puVar4 = param_1 + uVar2;
  for (uVar8 = uVar9; uVar8 != 0; uVar8 = uVar8 - 1) {
   *puVar4 = *pcVar5;
   puVar4 = puVar4 + 1;
   pcVar5 = pcVar5 + 1;
  }
  puVar4 = param_1 + uVar1;
  for (iVar7 = 4; iVar7 != 0; iVar7 = iVar7 + -1) {
   *puVar4 = 0x30;
   puVar4 = puVar4 + 1;
  }
  if ((int)(uVar1 + 1) < (int)uVar3) {
   uVar3 = ((uVar3 - uVar9) - uVar2) - 1 & 0xff;
   if (4 < uVar3) {
    uVar3 = 4;
   }
   pcVar5 = param_1 + uVar2 + uVar9;
   pcVar6 = local_30 + uVar9 + 1;
   for (; uVar3 != 0; uVar3 = uVar3 - 1) {
    *pcVar5 = *pcVar6;
    pcVar5 = pcVar5 + 1;
    pcVar6 = pcVar6 + 1;
   }
  }
  sub_FFF48AE3(param_1 + uVar1 + 4,local_24,param_4 + '\x01',1);
 }
 return;
}

/* @@ 0xFFF48BC9 sub_FFF48BC9 | 89B | ghidra | callers(3): sub_FFF48EA2, sub_FFF48EDC, sub_FFF48F53 */
void sub_FFF48BC9(undefined1 *param_1,uint param_2,int param_3,char param_4,undefined4 param_5)
{
 uint uVar1;
 undefined1 *puVar2;
 char *pcVar3;
 int iVar4;
 uint uVar5;
 char *pcVar6;
 uint uVar7;
 char local_1c [12];
 uVar1 = sub_FFF48AE3(local_1c,param_3,param_4,10);
 pcVar6 = local_1c;
 pcVar3 = local_1c;
 uVar7 = 0;
 if (uVar1 != 0xff) {
  iVar4 = 0;
  uVar5 = param_2 & 0xff;
  while( true ) {
   if (((int)uVar1 <= iVar4) || (param_5._0_1_ == *pcVar6)) goto LAB_fff48c09;
   uVar7 = uVar7 + 1 & 0xff;
   if (uVar5 < uVar7) break;
   iVar4 = iVar4 + 1;
   pcVar6 = pcVar6 + 1;
  }
  uVar7 = uVar5;
LAB_fff48c09:
  uVar1 = uVar5 - uVar7 & 0xff;
  puVar2 = param_1;
  for (uVar5 = uVar1; uVar5 != 0; uVar5 = uVar5 - 1) {
   *puVar2 = 0x30;
   puVar2 = puVar2 + 1;
  }
  puVar2 = param_1 + uVar1;
  for (; uVar7 != 0; uVar7 = uVar7 - 1) {
   *puVar2 = *pcVar3;
   puVar2 = puVar2 + 1;
   pcVar3 = pcVar3 + 1;
  }
 }
 return;
}

/* @@ 0xFFF48C22 sub_FFF48C22 | 67B | ghidra | callers(1): sub_FFF48E07 */
void sub_FFF48C22(undefined1 *param_1,int param_2,char param_3)
{
 uint uVar1;
 char *pcVar2;
 int iVar3;
 ushort local_10 [2];
 uVar1 = sub_FFF48627(param_2,param_3);
 if (uVar1 != 0xff) {
  pcVar2 = (char *)(param_2 + uVar1 + 1);
  iVar3 = 0xc;
  do {
   if (*pcVar2 == ',') {
    pcVar2 = pcVar2 + 1;
   }
   else {
    uVar1 = sub_FFF48A73(local_10,pcVar2,99);
    if (uVar1 == 0xffff) {
     return;
    }
    pcVar2 = pcVar2 + uVar1;
    *param_1 = (char)local_10[0];
    param_1 = param_1 + 1;
   }
   iVar3 = iVar3 + -1;
  } while (iVar3 != 0);
 }
 return;
}

/* @@ 0xFFF48C65 sub_FFF48C65 | 207B | ghidra | callers(1): sub_FFF48D34 */
void sub_FFF48C65(int param_1,int param_2)
{
 bool bVar1;
 uint uVar2;
 undefined1 *puVar3;
 undefined1 *puVar4;
 int iVar5;
 char *pcVar6;
 int iVar7;
 int iVar8;
 ushort local_20 [2];
 undefined1 local_1c [4];
 ushort local_18;
 uVar2 = sub_FFF48627(param_2,'\x04');
 if (uVar2 != 0xff) {
  pcVar6 = (char *)(param_2 + uVar2 + 1);
  iVar8 = 4;
  iVar7 = 0;
  do {
   bVar1 = true;
   if (*pcVar6 == ',') {
    bVar1 = false;
    pcVar6 = pcVar6 + 1;
   }
   else {
    uVar2 = sub_FFF48A73(local_20,pcVar6,99);
    if (uVar2 == 0xffff) {
     return;
    }
    pcVar6 = pcVar6 + uVar2;
    local_1c[0] = (char)local_20[0];
   }
   if (*pcVar6 == ',') {
    bVar1 = false;
    pcVar6 = pcVar6 + 1;
   }
   else {
    uVar2 = sub_FFF48A73(local_20,pcVar6,0x5a);
    if (uVar2 == 0xffff) {
     return;
    }
    pcVar6 = pcVar6 + uVar2;
    local_1c[3] = (char)local_20[0];
   }
   if (*pcVar6 == ',') {
    bVar1 = false;
    pcVar6 = pcVar6 + 1;
   }
   else {
    uVar2 = sub_FFF48A73(local_20,pcVar6,0x168);
    if (uVar2 == 0xffff) {
     return;
    }
    if (local_20[0] == 0x168) {
     local_20[0] = 0;
    }
    local_18 = local_20[0];
    pcVar6 = pcVar6 + uVar2;
   }
   if (*pcVar6 == ',') {
    local_1c[2] = 0;
    pcVar6 = pcVar6 + 1;
   }
   else {
    uVar2 = sub_FFF48A73(local_20,pcVar6,99);
    if (uVar2 == 0xffff) {
     return;
    }
    pcVar6 = pcVar6 + uVar2;
    local_1c[2] = (char)local_20[0];
   }
   if (bVar1) {
    puVar3 = (undefined1 *)(param_1 + iVar7);
    puVar4 = local_1c;
    for (iVar5 = 6; iVar5 != 0; iVar5 = iVar5 + -1) {
     *puVar3 = *puVar4;
     puVar3 = puVar3 + 1;
     puVar4 = puVar4 + 1;
    }
   }
   iVar7 = iVar7 + 6;
   iVar8 = iVar8 + -1;
  } while (iVar8 != 0);
 }
 return;
}

/* @@ 0xFFF48D34 sub_FFF48D34 | 211B | ghidra | callers(1): sub_FFF46DA1 */
undefined4 sub_FFF48D34(byte *param_1,uint param_2)
{
 int iVar1;
 undefined1 *puVar2;
 undefined *puVar3;
 int iVar4;
 undefined4 uVar5;
 undefined1 *puVar6;
 undefined4 uVar7;
 undefined1 auStack_28 [6];
 undefined1 auStack_22 [6];
 undefined1 auStack_1c [6];
 undefined1 auStack_16 [6];
 byte local_10 [4];
 byte local_c [4];
 uVar7 = 0xfff48d40;
 iVar1 = sub_FFF480C4(param_1,param_2 & 0xff);
 puVar2 = auStack_28;
 uVar5 = 1;
 if (iVar1 != 1) {
  for (iVar1 = 0x18; iVar1 != 0; iVar1 = iVar1 + -1) {
   *puVar2 = 0;
   puVar2 = puVar2 + 1;
  }
  uVar7 = CONCAT13(9,(int3)uVar7);
  iVar1 = sub_FFF48A3E(local_10,(int)param_1,'\x01',1,uVar7);
  if (iVar1 == 0) {
   iVar1 = sub_FFF48A3E(local_c,(int)param_1,'\x02',1,CONCAT13(9,(int3)uVar7));
   if ((iVar1 == 0) && (local_c[0] <= local_10[0])) {
    sub_FFF48C65((int)auStack_28,(int)param_1);
    puVar2 = auStack_28;
    if (local_c[0] == 1) {
     puVar6 = &DAT_000038d4;
     for (iVar1 = 0xd8; iVar1 != 0; iVar1 = iVar1 + -1) {
      *puVar6 = 0;
      puVar6 = puVar6 + 1;
     }
     DAT_0000e20e = 0;
    }
    iVar4 = ((uint)local_c[0] * 4 + -4) * 6;
    puVar6 = &DAT_000038d4 + iVar4;
    for (iVar1 = 6; iVar1 != 0; iVar1 = iVar1 + -1) {
     *puVar6 = *puVar2;
     puVar6 = puVar6 + 1;
     puVar2 = puVar2 + 1;
    }
    puVar2 = auStack_22;
    puVar3 = &DAT_000038da + iVar4;
    for (iVar1 = 6; iVar1 != 0; iVar1 = iVar1 + -1) {
     *puVar3 = *puVar2;
     puVar3 = puVar3 + 1;
     puVar2 = puVar2 + 1;
    }
    puVar2 = auStack_1c;
    puVar3 = &DAT_000038e0 + iVar4;
    for (iVar1 = 6; iVar1 != 0; iVar1 = iVar1 + -1) {
     *puVar3 = *puVar2;
     puVar3 = puVar3 + 1;
     puVar2 = puVar2 + 1;
    }
    puVar2 = auStack_16;
    puVar3 = &DAT_000038e6 + iVar4;
    for (iVar1 = 6; iVar1 != 0; iVar1 = iVar1 + -1) {
     *puVar3 = *puVar2;
     puVar3 = puVar3 + 1;
     puVar2 = puVar2 + 1;
    }
    if ((uint)local_c[0] == (uint)local_10[0]) {
     DAT_0000e20e = 1;
     DAT_0000e1a5 = DAT_0000e1a5 | 0x80;
    }
    DAT_0000e9d5 = 0x78;
    uVar5 = 0;
   }
  }
 }
 return uVar5;
}

/* @@ 0xFFF48E07 sub_FFF48E07 | 84B | ghidra | callers(1): sub_FFF46DA1 */
undefined4 sub_FFF48E07(byte *param_1,uint param_2)
{
 int iVar1;
 undefined1 *puVar2;
 uint uVar3;
 undefined4 uVar4;
 byte local_c [4];
 iVar1 = sub_FFF480C4(param_1,param_2 & 0xff);
 uVar4 = 1;
 if (iVar1 != 1) {
  puVar2 = &DAT_0000e20f;
  for (iVar1 = 0xc; iVar1 != 0; iVar1 = iVar1 + -1) {
   *puVar2 = 0;
   puVar2 = puVar2 + 1;
  }
  uVar3 = sub_FFF48AE3(local_c,(int)param_1,'\x02',2);
  if (uVar3 == 1) {
   if (local_c[0] < 0x31) {
    return 1;
   }
   if (0x33 < local_c[0]) {
    return 1;
   }
   DAT_00000b13 = local_c[0];
  }
  sub_FFF48C22(&DAT_0000e20f,(int)param_1,'\x03');
  uVar4 = 0;
 }
 return uVar4;
}

/* @@ 0xFFF48E5B sub_FFF48E5B | 71B | ghidra | callers(1): sub_FFF46DA1 */
undefined4 sub_FFF48E5B(byte *param_1,uint param_2)
{
 int iVar1;
 iVar1 = sub_FFF47FB5(param_1,param_2 & 0xff);
 if (iVar1 == 0) {
  sub_FFF4A7D6(&DAT_00000b30,(int)param_1,'\x01');
  sub_FFF4A6F7((short *)&DAT_00000b32,(int)param_1,'\x05');
  if ((DAT_00000b30 < 0x169) && (DAT_00000b32 < 10000)) {
   return 1;
  }
 }
 return 0;
}

/* @@ 0xFFF48EA2 sub_FFF48EA2 | 58B | ghidra | callers(1): sub_FFF47FE7 */
int sub_FFF48EA2(int param_1)
{
 int iVar1;
 undefined1 *puVar2;
 undefined4 *puVar3;
 int iVar4;
 undefined3 in_stack_fffffff1;
 undefined4 local_c [2];
 sub_FFF48BC9((undefined1 *)local_c,6,param_1,'\x05',CONCAT13(0x2e,in_stack_fffffff1));
 iVar1 = sub_FFF4840B((byte *)local_c);
 puVar3 = local_c;
 if (iVar1 == 0) {
  puVar2 = &DAT_00000bfc;
  for (iVar4 = 6; iVar4 != 0; iVar4 = iVar4 + -1) {
   *puVar2 = *(undefined1 *)puVar3;
   puVar2 = puVar2 + 1;
   puVar3 = (undefined4 *)((int)puVar3 + 1);
  }
  DAT_00000c04 = local_c[0];
 }
 return iVar1;
}

/* @@ 0xFFF48EDC sub_FFF48EDC | 119B | ghidra | callers(1): sub_FFF4801B */
int sub_FFF48EDC(int param_1)
{
 int iVar1;
 undefined1 *puVar2;
 undefined4 *puVar3;
 int iVar4;
 undefined3 in_stack_ffffffe9;
 undefined4 local_14 [2];
 uint local_c;
 sub_FFF48BC9((undefined1 *)local_14,6,param_1,'\x01',CONCAT13(0x2e,in_stack_ffffffe9));
 iVar1 = sub_FFF4840B((byte *)local_14);
 if (iVar1 == 0) {
  DAT_00000b28 = (undefined *)0x7fffffff;
  sub_FFF4A938((int *)&local_c,param_1,'\t');
  if ((local_c != 0x7fffffff) && (DAT_00000b28 = sub_FFF4A921(local_c), DAT_00000b13 == '3')) {
   DAT_00003fd2 = 0x78;
  }
  puVar3 = local_14;
  puVar2 = &DAT_00000bfc;
  for (iVar4 = 6; iVar4 != 0; iVar4 = iVar4 + -1) {
   *puVar2 = *(undefined1 *)puVar3;
   puVar2 = puVar2 + 1;
   puVar3 = (undefined4 *)((int)puVar3 + 1);
  }
  DAT_00000c04 = local_14[0];
 }
 return iVar1;
}

/* @@ 0xFFF48F53 sub_FFF48F53 | 193B | ghidra | callers(1): sub_FFF4804F */
undefined4 sub_FFF48F53(int param_1,undefined1 param_2)
{
 int iVar1;
 undefined1 *puVar2;
 undefined4 *puVar3;
 undefined2 *puVar4;
 undefined4 *puVar5;
 undefined4 uVar6;
 undefined4 uVar7;
 undefined4 local_24 [3];
 undefined2 local_18 [4];
 uVar6 = 1;
 uVar7 = 0xfff48f65;
 iVar1 = sub_FFF4846B(param_1,'\x01',(byte *)local_24);
 sub_FFF48BC9((undefined1 *)local_18,6,param_1,'\t',CONCAT13(0x2e,(int3)uVar7));
 if ((iVar1 == 0) && (iVar1 = sub_FFF484EA((byte *)local_18), iVar1 == 0)) {
  sub_FFF4A7D6(&DAT_00000b30,param_1,'\b');
  sub_FFF4A6F7((short *)&DAT_00000b32,param_1,'\a');
  puVar3 = local_24;
  puVar5 = local_24;
  if ((DAT_00000b30 < 0x169) && (DAT_00000b32 < 10000)) {
   puVar2 = &DAT_00000bfc;
   uVar6 = 0;
   for (iVar1 = 6; iVar1 != 0; iVar1 = iVar1 + -1) {
    *puVar2 = *(undefined1 *)puVar3;
    puVar2 = puVar2 + 1;
    puVar3 = (undefined4 *)((int)puVar3 + 1);
   }
   DAT_00000c04 = local_24[0];
   _DAT_00000c02 = local_18[0];
   if (DAT_0000e437 < 2) {
    DAT_0000e437 = DAT_0000e437 + 1;
   }
   else {
    puVar2 = &DAT_00000b14;
    puVar4 = local_18;
    for (iVar1 = 6; iVar1 != 0; iVar1 = iVar1 + -1) {
     *puVar2 = *(undefined1 *)puVar4;
     puVar2 = puVar2 + 1;
     puVar4 = (undefined2 *)((int)puVar4 + 1);
    }
    puVar2 = &DAT_00000b1a;
    for (iVar1 = 6; iVar1 != 0; iVar1 = iVar1 + -1) {
     *puVar2 = *(undefined1 *)puVar5;
     puVar2 = puVar2 + 1;
     puVar5 = (undefined4 *)((int)puVar5 + 1);
    }
    sub_FFF48938((byte *)local_18,(byte *)local_24,param_2,1);
    sub_FFF48926();
   }
  }
 }
 return uVar6;
}

/* @@ 0xFFF49014 sub_FFF49014 | 185B | ghidra | callers(1): sub_FFF46DA1 */
undefined4 sub_FFF49014(byte *param_1,byte param_2)
{
 int iVar1;
 byte *pbVar2;
 byte *pbVar3;
 undefined4 uVar4;
 byte local_24;
 undefined1 local_23;
 byte local_20;
 undefined1 local_1f;
 byte abStack_1c [2];
 undefined1 local_1a;
 undefined1 local_19;
 byte abStack_18 [12];
 iVar1 = sub_FFF480C4(param_1,(uint)param_2);
 uVar4 = 1;
 if (iVar1 != 1) {
  sub_FFF48AE3(&local_24,(int)param_1,'\x02',2);
  sub_FFF48AE3(&local_20,(int)param_1,'\x03',2);
  sub_FFF48AE3(abStack_1c,(int)param_1,'\x04',4);
  iVar1 = sub_FFF4846B((int)param_1,'\x01',abStack_18);
  if ((iVar1 == 0) && (iVar1 = sub_FFF48551(abStack_1c,&local_20,&local_24), iVar1 == 0)) {
   DAT_00000b14 = local_24;
   DAT_00000b15 = local_23;
   DAT_00000b16 = local_20;
   DAT_00000b17 = local_1f;
   DAT_00000b18 = local_1a;
   DAT_00000b19 = local_19;
   pbVar2 = &DAT_00000b1a;
   pbVar3 = abStack_18;
   for (iVar1 = 6; iVar1 != 0; iVar1 = iVar1 + -1) {
    *pbVar2 = *pbVar3;
    pbVar2 = pbVar2 + 1;
    pbVar3 = pbVar3 + 1;
   }
   sub_FFF48938(&DAT_00000b14,abStack_18,param_2,0);
   sub_FFF48926();
   DAT_0000e437 = 0;
   if ((DAT_000039c0 & 0x1f) >> 3 == 2) {
    DAT_000039c0 = DAT_000039c0 & 0xe7;
   }
   uVar4 = 0;
  }
 }
 return uVar4;
}

/* @@ 0xFFF490CD sub_FFF490CD | 30B | ghidra | callers(1): sub_FFF46DA1 */
void sub_FFF490CD(int param_1,char param_2)
{
 uint uVar1;
 char *pcVar2;
 uVar1 = 0;
 while( true ) {
  if (param_2 == '\0') {
   return;
  }
  pcVar2 = (char *)(param_1 + (uVar1 & 0xff));
  if (*pcVar2 != ' ') break;
  *pcVar2 = '0';
  uVar1 = (uVar1 & 0xff) + 1;
  param_2 = param_2 + -1;
 }
 return;
}

/* @@ 0xFFF490EB sub_FFF490EB | 747B | ghidra | callers(0):  */
void sub_FFF490EB(byte *param_1,byte param_2)
{
 uint uVar1;
 undefined *puVar2;
 bool bVar3;
 int iVar4;
 undefined1 *puVar5;
 undefined1 *puVar6;
 int iVar7;
 byte *pbVar8;
 char local_18 [4];
 iVar7 = 0;
 pbVar8 = param_1 + 3;
 uVar1 = (uint)param_2;
 local_18[0] = '\0';
 iVar4 = sub_FFF7B5FB((char *)pbVar8,"ZDA,GSV,          ",4);
 if (iVar4 == 0) {
  iVar4 = sub_FFF49014(param_1,param_2);
  if (iVar4 == 0) {
   iVar7 = 1;
  }
LAB_fff491eb:
  DAT_0000e1a5 = DAT_0000e1a5 | 1;
 }
 else {
  iVar4 = sub_FFF7B5FB((char *)pbVar8,"GLL,GGA,RMC,GSA,VTG,ZDA,GSV,          ",4);
  if (iVar4 == 0) {
   iVar7 = sub_FFF47FE7(param_1,uVar1,&DAT_0000dd01,local_18);
   goto LAB_fff491eb;
  }
  iVar4 = sub_FFF7B5FB((char *)pbVar8,"GSA,VTG,ZDA,GSV,          ",4);
  if (iVar4 == 0) {
   iVar4 = sub_FFF48E07(param_1,uVar1);
   if (iVar4 == 0) {
    iVar7 = 1;
LAB_fff491e2:
    DAT_00000b12 = 1;
   }
   goto LAB_fff491eb;
  }
  iVar4 = sub_FFF7B5FB((char *)pbVar8,"VTG,ZDA,GSV,          ",4);
  if (iVar4 == 0) {
   iVar7 = sub_FFF48E5B(param_1,uVar1);
   goto LAB_fff491eb;
  }
  iVar4 = sub_FFF7B5FB((char *)pbVar8,"GGA,RMC,GSA,VTG,ZDA,GSV,          ",4);
  if (iVar4 == 0) {
   iVar7 = sub_FFF4801B(param_1,uVar1,&DAT_0000dd01,local_18);
   goto LAB_fff491eb;
  }
  iVar4 = sub_FFF7B5FB((char *)pbVar8,"RMC,GSA,VTG,ZDA,GSV,          ",4);
  if (iVar4 == 0) {
   iVar7 = sub_FFF4804F(param_1,param_2,&DAT_0000dd01,local_18);
   goto LAB_fff491eb;
  }
  iVar4 = sub_FFF7B5FB((char *)pbVar8,"GSV,          ",4);
  if (iVar4 == 0) {
   iVar4 = sub_FFF48D34(param_1,uVar1);
   if (iVar4 == 0) goto LAB_fff491e2;
   goto LAB_fff491eb;
  }
 }
 if (iVar7 != 0) {
  DAT_00000b11 = 1;
 }
 if (local_18[0] == '\0') {
  return;
 }
 sub_FFF487BF(local_18[0]);
 if (local_18[0] != '\x02') {
  DAT_00000c24 = 0x30;
  DAT_000039c0 = DAT_000039c0 & 0xbf;
  return;
 }
 sub_FFF35CF7();
 _DAT_00000b34 = _DAT_0000dd01;
 puVar5 = &DAT_00000b38;
 puVar6 = &DAT_0000dd06;
 bVar3 = false;
 for (iVar4 = 3; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar5 = *puVar6;
  puVar5 = puVar5 + 1;
  puVar6 = puVar6 + 1;
 }
 DAT_00000b3b = 0x30;
 DAT_00000b3c = DAT_0000dd09;
 sub_FFF490CD(0xb34,'\t');
 puVar5 = &DAT_00000c08;
 puVar6 = &DAT_0000dd01;
 for (iVar4 = 7; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar5 = *puVar6;
  puVar5 = puVar5 + 1;
  puVar6 = puVar6 + 1;
 }
 DAT_00000c0f = DAT_0000dd09;
 sub_FFF490CD(0xc08,'\b');
 puVar5 = &DAT_00000b3d;
 puVar6 = &DAT_0000dd0a;
 for (iVar4 = 5; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar5 = *puVar6;
  puVar5 = puVar5 + 1;
  puVar6 = puVar6 + 1;
 }
 puVar5 = &DAT_00000b42;
 puVar6 = &DAT_0000dd10;
 for (iVar4 = 3; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar5 = *puVar6;
  puVar5 = puVar5 + 1;
  puVar6 = puVar6 + 1;
 }
 DAT_00000b45 = 0x30;
 DAT_00000b46 = DAT_0000dd13;
 sub_FFF490CD(0xb3d,'\n');
 puVar5 = &DAT_00000c10;
 puVar6 = &DAT_0000dd0a;
 for (iVar4 = 8; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar5 = *puVar6;
  puVar5 = puVar5 + 1;
  puVar6 = puVar6 + 1;
 }
 DAT_00000c18 = DAT_0000dd13;
 sub_FFF490CD(0xc10,'\t');
 sub_FFF35D14();
 uVar1 = (uint)DAT_00000b30;
 puVar2 = (undefined *)(uint)DAT_00000b32;
 DAT_00000b2c = DAT_00000b30;
 DAT_00000b2e = DAT_00000b32;
 if ((uVar1 < 0x169) && (puVar2 < &DAT_00002710)) {
  DAT_00000c19 = (char)(uVar1 / 100) + (char)((uVar1 / 100) / 10) * -10 + '0';
  DAT_00000c1a = (char)(uVar1 / 10) + (char)((uVar1 / 10) / 10) * -10 + '0';
  DAT_00000c1b = (char)DAT_00000b30 + (char)(uVar1 / 10) * -10 + '0';
  DAT_00000c1c = (char)((uint)puVar2 / 1000) + (char)(((uint)puVar2 / 1000) / 10) * -10 + '0';
  DAT_00000c1d = (char)((uint)puVar2 / 100) + (char)(((uint)puVar2 / 100) / 10) * -10 + '0';
  DAT_00000c1e = (char)((uint)puVar2 / 10) + (char)(((uint)puVar2 / 10) / 10) * -10 + '0';
 }
 iVar4 = sub_FFF7B5FB(&DAT_0000e23a,&DAT_00000b34,9);
 if (iVar4 != 0) {
  puVar5 = &DAT_0000e23a;
  puVar6 = &DAT_00000b34;
  for (iVar4 = 9; iVar4 != 0; iVar4 = iVar4 + -1) {
   *puVar5 = *puVar6;
   puVar5 = puVar5 + 1;
   puVar6 = puVar6 + 1;
  }
  bVar3 = true;
 }
 iVar4 = sub_FFF7B5FB(&DAT_0000e243,&DAT_00000b3d,10);
 if (iVar4 == 0) {
  if (!bVar3) goto LAB_fff4938e;
 }
 else {
  puVar5 = &DAT_0000e243;
  puVar6 = &DAT_00000b3d;
  for (iVar4 = 10; iVar4 != 0; iVar4 = iVar4 + -1) {
   *puVar5 = *puVar6;
   puVar5 = puVar5 + 1;
   puVar6 = puVar6 + 1;
  }
 }
 DAT_00000b12 = 1;
 DAT_00000b10 = 1;
 sub_FFF5C64A(&DAT_00000b34,&DAT_00000b3d);
LAB_fff4938e:
 DAT_00000c24 = 0x31;
 DAT_0000e9d2 = 0x78;
 DAT_0000e1a5 = DAT_0000e1a5 | 0x20;
 DAT_000039c0 = DAT_000039c0 | 0x40;
 DAT_0000e1a6 = DAT_0000e1a6 & 0x1f;
 return;
}

/* @@ 0xFFF493D6 sub_FFF493D6 | 22B | ghidra | callers(1): sub_FFF4947C */
int sub_FFF493D6(int param_1)
{
 return (uint)*(ushort *)(param_1 + 6) + (uint)*(byte *)(param_1 + 4) * 60000 +
    (uint)*(byte *)(param_1 + 3) * 3600000;
}

/* @@ 0xFFF493EC sub_FFF493EC | 58B | ghidra | callers(2): sub_FFF4947C, sub_FFF494F2 */
int sub_FFF493EC(byte *param_1)
{
 int iVar1;
 uint uVar2;
 int iVar3;
 iVar3 = 0;
 uVar2 = 0;
 while( true ) {
  uVar2 = uVar2 & 0xff;
  if (*param_1 <= uVar2) break;
  iVar1 = sub_FFF5CD2A(uVar2 + 2000,0xc,0x1f);
  iVar3 = iVar3 + iVar1;
  uVar2 = uVar2 + 1;
 }
 iVar1 = sub_FFF5CD2A(*param_1 + 2000,param_1[1],(uint)param_1[2]);
 return iVar1 + iVar3;
}

/* @@ 0xFFF49426 sub_FFF49426 | 86B | ghidra | callers(1): sub_FFF494F2 */
void sub_FFF49426(undefined1 *param_1,uint param_2)
{
 int iVar1;
 short sVar2;
 uint uVar3;
 uint uVar4;
 uint uVar5;
 uint uVar6;
 uVar5 = 0;
 uVar6 = 0;
 do {
  uVar3 = uVar5 + 2000;
  iVar1 = sub_FFF5CD2A(uVar3,0xc,0x1f);
  uVar4 = uVar6 + iVar1;
  if (param_2 < uVar4) break;
  uVar5 = uVar5 + 1 & 0xff;
  uVar3 = uVar5 + 2000;
  uVar6 = uVar4;
 } while (uVar5 < 99);
 sVar2 = sub_FFF5CD8B(uVar3,(short)param_2 - (short)uVar6);
 *param_1 = (char)uVar5;
 param_1[1] = (char)((int)sVar2 / 100);
 param_1[2] = (char)sVar2 + (char)((int)sVar2 / 100) * -100;
 return;
}

/* @@ 0xFFF4947C sub_FFF4947C | 118B | ghidra | callers(1): sub_FFF4957B */
undefined4 sub_FFF4947C(byte *param_1,byte *param_2,uint param_3,uint param_4)
{
 uint uVar1;
 uint uVar2;
 uint local_24;
 uint local_20;
 uVar1 = sub_FFF493EC(param_1);
 uVar2 = sub_FFF493EC(param_2);
 local_24 = sub_FFF493D6((int)param_1);
 local_20 = sub_FFF493D6((int)param_2);
 if (uVar2 < uVar1) {
  if (1 < uVar1 - uVar2) {
   return 1;
  }
  local_20 = local_20 + 86400000;
 }
 else if (uVar1 < uVar2) {
  if (1 < uVar2 - uVar1) {
   return 1;
  }
  local_24 = local_24 + 86400000;
 }
 if (local_20 < local_24) {
  if (param_3 <= local_24 - local_20) {
   return 1;
  }
 }
 else if ((local_24 < local_20) && (param_4 <= local_20 - local_24)) {
  return 1;
 }
 return 0;
}

/* @@ 0xFFF494F2 sub_FFF494F2 | 104B | ghidra | callers(2): sub_FFF4955A, sub_FFF4957B */
void sub_FFF494F2(byte *param_1,int param_2)
{
 int iVar1;
 uint uVar2;
 uint uVar3;
 if (param_2 == 0) {
  uVar3 = 0;
 }
 else {
  uVar2 = param_2 + (uint)*(ushort *)(param_1 + 6);
  uVar3 = uVar2 / 60000;
  *(short *)(param_1 + 6) = (short)uVar2 + (short)(uVar2 / 60000) * 0x15a0;
 }
 if (uVar3 == 0) {
  uVar2 = 0;
 }
 else {
  uVar3 = uVar3 + param_1[4];
  uVar2 = uVar3 / 0x3c;
  param_1[4] = (char)uVar3 + (char)(uVar3 / 0x3c) * -0x3c;
 }
 if (uVar2 == 0) {
  uVar3 = 0;
 }
 else {
  uVar2 = uVar2 + param_1[3];
  uVar3 = uVar2 / 0x18;
  param_1[3] = (char)uVar2 + (char)(uVar2 / 0x18) * -0x18;
 }
 if (uVar3 != 0) {
  iVar1 = sub_FFF493EC(param_1);
  sub_FFF49426(param_1,iVar1 + uVar3);
 }
 return;
}

/* @@ 0xFFF4955A sub_FFF4955A | 33B | ghidra | callers(1): sub_FFF4957B */
void sub_FFF4955A(byte *param_1,char param_2)
{
 uint uVar1;
 undefined *puVar2;
 uVar1 = (uint)DAT_000039b6 * 10000;
 puVar2 = &DAT_00002580;
 if (param_2 == '\0') {
  puVar2 = &DAT_000012c0;
 }
 if (puVar2 != (undefined *)0x0 && (puVar2 != (undefined *)0x80000000 || uVar1 != 0xffffffff)) {
  uVar1 = uVar1 / (uint)puVar2;
 }
 sub_FFF494F2(param_1,uVar1);
 return;
}

/* @@ 0xFFF4957B sub_FFF4957B | 617B | ghidra | callers(1): sub_FFF46159 */
void sub_FFF4957B(void)
{
 byte bVar1;
 uint uVar2;
 char cVar6;
 int iVar3;
 undefined1 *puVar4;
 uint uVar5;
 undefined1 *puVar7;
 bool bVar8;
 bool bVar9;
 undefined2 uVar10;
 byte local_30;
 byte local_2f;
 byte local_2e;
 byte local_2c;
 byte local_2b;
 byte local_2a;
 byte local_28;
 byte local_27;
 byte local_26;
 undefined1 local_25;
 byte local_24;
 byte local_23;
 byte local_22;
 bVar1 = DAT_000039c0;
 if (((((DAT_000039c0 & 0x20) == 0) || (bVar1 = DAT_000039c0 & 0xdf, DAT_0000c337 == '\0')) ||
   ((DAT_000039c0 & 0x18) != 0)) || ((DAT_000039c0 & 0x40) == 0)) goto LAB_fff4976a;
 bVar8 = false;
 bVar9 = false;
 DAT_000039c0 = bVar1;
 sub_FFF4955A(&DAT_000039ae,DAT_0000c34b != '\0');
 uVar5 = (uint)DAT_000039b4 % 1000;
 uVar2 = sub_FFF1A9C9((uint)DAT_000039ae);
 local_2e = (byte)uVar2;
 uVar2 = sub_FFF1A9C9((uint)DAT_000039af);
 local_2f = (byte)uVar2;
 uVar2 = sub_FFF1A9C9((uint)DAT_000039b0);
 local_30 = (byte)uVar2;
 uVar2 = sub_FFF1A9C9((uint)DAT_000039b1);
 local_2c = (byte)uVar2;
 uVar2 = sub_FFF1A9C9((uint)DAT_000039b2);
 local_2b = (byte)uVar2;
 uVar10 = 0x9613;
 uVar2 = sub_FFF1A9C9(DAT_000039b4 / 1000);
 local_2a = (byte)uVar2;
 sub_FFF5CBFC(&local_30,&local_2c,&local_30,&local_2c,CONCAT22(DAT_0000c338 * 5,uVar10));
 uVar2 = sub_FFF1A958((uint)local_2e);
 DAT_000039ae = (byte)uVar2;
 uVar2 = sub_FFF1A958((uint)local_2f);
 DAT_000039af = (byte)uVar2;
 uVar2 = sub_FFF1A958((uint)local_30);
 DAT_000039b0 = (byte)uVar2;
 uVar2 = sub_FFF1A958((uint)local_2c);
 DAT_000039b1 = (byte)uVar2;
 uVar2 = sub_FFF1A958((uint)local_2b);
 DAT_000039b2 = (byte)uVar2;
 uVar2 = sub_FFF1A958((uint)local_2a);
 DAT_000039b4 = (short)uVar2 * 1000 + (short)uVar5;
 sub_FFF395DA(&local_28);
 uVar2 = sub_FFF1A958((uint)local_28);
 DAT_000039b8 = (byte)uVar2;
 uVar2 = sub_FFF1A958((uint)local_27);
 DAT_000039b9 = (byte)uVar2;
 uVar2 = sub_FFF1A958((uint)local_26);
 DAT_000039ba = (byte)uVar2;
 uVar2 = sub_FFF1A958((uint)local_24);
 DAT_000039bb = (byte)uVar2;
 uVar2 = sub_FFF1A958((uint)local_23);
 DAT_000039bc = (byte)uVar2;
 uVar2 = sub_FFF1A958((uint)local_22);
 DAT_000039be = (short)uVar2 * 1000;
 sub_FFF494F2(&DAT_000039b8,(uint)DAT_000036f4);
 cVar6 = sub_FFF395B7();
 if (cVar6 == '\x03') {
  iVar3 = sub_FFF4947C(&DAT_000039ae,&DAT_000039b8,0x5dc,0x5dc);
  bVar8 = iVar3 != 0;
  iVar3 = sub_FFF4947C(&DAT_000039ae,&DAT_000039b8,2000,3000);
  if (iVar3 != 0) {
LAB_fff49713:
   bVar9 = true;
  }
 }
 else if (cVar6 == '\x02') {
  iVar3 = sub_FFF4947C(&DAT_000039ae,&DAT_000039b8,2000,3000);
  bVar9 = iVar3 != 0;
  bVar8 = true;
 }
 else if (cVar6 == '\x01') {
  bVar8 = true;
  goto LAB_fff49713;
 }
 if (uVar5 == 0) {
  uVar5 = 0;
 }
 else {
  uVar5 = 1000 - uVar5;
 }
 sub_FFF494F2(&DAT_000039ae,uVar5 & 0xffff);
 puVar7 = &DAT_000039ae;
 puVar4 = &DAT_000039b8;
 for (iVar3 = 8; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar4 = *puVar7;
  puVar4 = puVar4 + 1;
  puVar7 = puVar7 + 1;
 }
 if ((bVar8) && ((DAT_000039c0 & 0x80) == 0)) {
  DAT_000036f6 = (short)uVar5;
  bVar1 = DAT_000039c0 & 0xe7 | 8;
 }
 else {
  bVar1 = DAT_000039c0;
  if ((bVar9) && ((DAT_000039c0 & 0x80) != 0)) {
   DAT_000036f6 = (short)uVar5;
   bVar1 = DAT_000039c0 & 0xe7 | 0x10;
  }
 }
LAB_fff4976a:
 DAT_000039c0 = bVar1;
 if (((DAT_000039c0 & 0x18) != 0) && (DAT_000036f6 == 0)) {
  DAT_000039c0 = DAT_000039c0 & 0xe7;
  uVar5 = sub_FFF1A9C9((uint)DAT_000039b8);
  local_28 = (byte)uVar5;
  uVar5 = sub_FFF1A9C9((uint)DAT_000039b9);
  local_27 = (byte)uVar5;
  uVar5 = sub_FFF1A9C9((uint)DAT_000039ba);
  local_26 = (byte)uVar5;
  local_25 = 0;
  uVar5 = sub_FFF1A9C9((uint)DAT_000039bb);
  local_24 = (byte)uVar5;
  uVar5 = sub_FFF1A9C9((uint)DAT_000039bc);
  local_23 = (byte)uVar5;
  uVar5 = sub_FFF1A9C9(DAT_000039be / 1000);
  local_22 = (byte)uVar5;
  sub_FFF39626(&local_28,(DAT_000039c0 & 0x80) != 0);
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
 }
 return;
}

/* @@ 0xFFF497E4 sub_FFF497E4 | 203B | ghidra | callers(1): sub_FFF46159 */
void sub_FFF497E4(void)
{
 undefined1 *puVar1;
 undefined1 *puVar2;
 int iVar3;
 if (((DAT_0000e1a5 & 0x20) != 0) && (DAT_0000e9d2 == '\0')) {
  puVar1 = &DAT_0000dd01;
  puVar2 = &DAT_fff9cc91;
  for (iVar3 = 0x13; iVar3 != 0; iVar3 = iVar3 + -1) {
   *puVar1 = *puVar2;
   puVar1 = puVar1 + 1;
   puVar2 = puVar2 + 1;
  }
  puVar1 = &DAT_0000e23a;
  for (iVar3 = 9; iVar3 != 0; iVar3 = iVar3 + -1) {
   *puVar1 = 0x20;
   puVar1 = puVar1 + 1;
  }
  puVar1 = &DAT_0000e243;
  for (iVar3 = 10; iVar3 != 0; iVar3 = iVar3 + -1) {
   *puVar1 = 0x20;
   puVar1 = puVar1 + 1;
  }
  _DAT_00000b2c = 0xffffffff;
  _DAT_00000b30 = 0xffffffff;
  _DAT_00000b10 = 1;
  DAT_000039c0 = DAT_000039c0 & 0xbf;
  DAT_0000e1a5 = DAT_0000e1a5 & 0xdf;
 }
 if (((DAT_0000e1a5 & 4) != 0) && (DAT_0000e9d3 == '\0')) {
  puVar1 = &DAT_00000b14;
  for (iVar3 = 6; iVar3 != 0; iVar3 = iVar3 + -1) {
   *puVar1 = 0x20;
   puVar1 = puVar1 + 1;
  }
  puVar1 = &DAT_00000b1a;
  for (iVar3 = 6; iVar3 != 0; iVar3 = iVar3 + -1) {
   *puVar1 = 0x20;
   puVar1 = puVar1 + 1;
  }
  _DAT_00000b10 = CONCAT11(DAT_00000b10,1);
  DAT_0000e1a5 = DAT_0000e1a5 & 0xfb;
 }
 if (((DAT_0000e1a5 & 0x80) != 0) && (DAT_0000e9d5 == '\0')) {
  puVar1 = &DAT_0000e20f;
  for (iVar3 = 0xc; iVar3 != 0; iVar3 = iVar3 + -1) {
   *puVar1 = 0;
   puVar1 = puVar1 + 1;
  }
  puVar1 = &DAT_000038d4;
  for (iVar3 = 0xd8; iVar3 != 0; iVar3 = iVar3 + -1) {
   *puVar1 = 0;
   puVar1 = puVar1 + 1;
  }
  DAT_0000e20e = 1;
  DAT_0000e1a5 = DAT_0000e1a5 & 0x7f;
 }
 return;
}

/* @@ 0xFFF498AF sub_FFF498AF | 129B | ghidra | callers(1): sub_FFF46159 */
void sub_FFF498AF(void)
{
 byte bVar1;
 undefined1 *puVar2;
 byte *pbVar3;
 undefined1 *puVar4;
 int iVar5;
 int iVar6;
 byte *pbVar7;
 byte bVar8;
 if (DAT_0000e20e == '\0') {
  return;
 }
 DAT_0000e20e = 0;
 puVar2 = &DAT_000037fa;
 puVar4 = &DAT_000038d4;
 for (iVar5 = 0xd8; iVar5 != 0; iVar5 = iVar5 + -1) {
  *puVar2 = *puVar4;
  puVar2 = puVar2 + 1;
  puVar4 = puVar4 + 1;
 }
 iVar5 = 0x24;
 pbVar7 = &DAT_000037fa;
 do {
  bVar8 = 0;
  if (*pbVar7 != 0) {
   iVar6 = 0xc;
   pbVar3 = &DAT_0000e20f;
   bVar8 = 0;
   do {
    bVar1 = *pbVar3;
    if (((bVar1 != 0) && (bVar1 < 100)) && (*pbVar7 == bVar1)) {
     bVar8 = 2;
     if (0x25 < pbVar7[2]) {
      bVar8 = 3;
     }
     break;
    }
    if ((pbVar7[3] != 0) || (*(short *)(pbVar7 + 4) != 0)) {
     bVar8 = 1;
    }
    pbVar3 = pbVar3 + 1;
    iVar6 = iVar6 + -1;
   } while (iVar6 != 0);
  }
  pbVar7[1] = bVar8;
  pbVar7 = pbVar7 + 6;
  iVar5 = iVar5 + -1;
  if (iVar5 == 0) {
   DAT_00000b12 = 1;
   return;
  }
 } while( true );
}

/* @@ 0xFFF49930 sub_FFF49930 | 32B | ghidra | callers(1): sub_FFF315A4 */
char sub_FFF49930(void)
{
 char cVar1;
 int iVar2;
 byte *pbVar3;
 cVar1 = '\0';
 iVar2 = 0xc;
 pbVar3 = &DAT_0000e20f;
 do {
  if ((*pbVar3 != 0) && (*pbVar3 < 100)) {
   cVar1 = cVar1 + '\x01';
  }
  pbVar3 = pbVar3 + 1;
  iVar2 = iVar2 + -1;
 } while (iVar2 != 0);
 return cVar1;
}

/* @@ 0xFFF49950 sub_FFF49950 | 15B | ghidra | callers(1): sub_FFF315A4 */
bool sub_FFF49950(void)
{
 return (DAT_000039c0 & 0x40) != 0;
}

/* @@ 0xFFF4995F sub_FFF4995F | 71B | ghidra | callers(1): sub_FFF480C4 */
undefined4 sub_FFF4995F(byte *param_1,byte *param_2,uint param_3)
{
 byte bVar1;
 uint uVar2;
 uVar2 = 0;
 do {
  if ((int)((param_3 & 0xff) * 2) <= (int)uVar2) {
   return 0;
  }
  bVar1 = *param_1;
  param_1 = param_1 + 1;
  if ((bVar1 < 0x30) || (0x39 < bVar1)) {
   if ((bVar1 < 0x41) || (0x46 < bVar1)) {
    return 1;
   }
   bVar1 = bVar1 - 0x37;
  }
  else {
   bVar1 = bVar1 - 0x30;
  }
  if ((uVar2 & 1) == 0) {
   *param_2 = bVar1 << 4;
  }
  else {
   *param_2 = *param_2 | bVar1;
   param_2 = param_2 + 1;
  }
  uVar2 = uVar2 + 1;
 } while( true );
}

/* @@ 0xFFF499A6 sub_FFF499A6 | 564B | ghidra | callers(1): sub_FFF47A83 */
uint sub_FFF499A6(void)
{
 bool bVar1;
 uint uVar2;
 ushort uVar5;
 bool bVar6;
 byte bVar7;
 int iVar3;
 undefined1 *puVar4;
 char cVar8;
 undefined1 *puVar9;
 char *pcVar10;
 byte *pbVar11;
 byte *pbVar12;
 undefined1 uVar13;
 uint uVar14;
 uint uVar15;
 undefined4 uVar16;
 ushort local_20 [2];
 pbVar12 = &DAT_0000e2b5;
 uVar15 = 0;
 uVar2 = sub_FFF1AEBA((byte *)local_20,&DAT_0000e2ba,4);
 uVar14 = 0;
 uVar13 = 0;
 bVar1 = true;
 if (uVar2 == 0) {
  sub_FFF44A63();
  for (uVar2 = 10; uVar2 = uVar2 & 0xffff, uVar2 < DAT_000039ac; uVar2 = uVar2 + 1) {
   sub_FFF44A42((uint)(byte)(&DAT_0000e2b5)[uVar2]);
  }
  uVar5 = sub_FFF44A6E();
  uVar2 = (uint)(uVar5 ^ 0xffff);
  if (local_20[0] == uVar2) {
   bVar6 = sub_FFF4F482();
   if (bVar6) {
    sub_FFF4F393(&DAT_0000e2bf,DAT_000039ac - 10 & 0xffff);
   }
   uVar2 = sub_FFF49BDA(&DAT_0000e2bf,&DAT_00000c88,(byte *)&DAT_00000c91);
   if (uVar2 == 0xff) {
    uVar2 = 0xff;
   }
   else {
    pcVar10 = &DAT_0000e2bf + uVar2;
    cVar8 = sub_FFF49CAD(pcVar10);
    if (cVar8 == 0xff) {
     uVar2 = 0xff;
    }
    else {
     pcVar10 = pcVar10 + cVar8;
     iVar3 = sub_FFF49CD3(pcVar10,(byte *)&DAT_00000c9e);
     if (iVar3 == 0xff) {
      uVar2 = 0xff;
     }
     else {
      pbVar11 = (byte *)(pcVar10 + iVar3);
      iVar3 = sub_FFF49D8A(pbVar11,&DAT_0000e2a2);
      if (iVar3 == 0xff) {
       uVar2 = 0xff;
      }
      else {
       pbVar11 = pbVar11 + iVar3;
       bVar7 = *pbVar11;
       pbVar11 = pbVar11 + 1;
       iVar3 = sub_FFF49E23(pbVar11,&DAT_0000e2ab);
       if (iVar3 == 0xff) {
        uVar2 = 0xff;
       }
       else {
        pbVar11 = pbVar11 + iVar3;
        uVar2 = sub_FFF49ECD(bVar7,*pbVar11,&DAT_00000c98);
        if (uVar2 == 0) {
         pbVar11 = pbVar11 + 1;
         iVar3 = sub_FFF49F0F((char *)pbVar11,&DAT_00000c9a,&DAT_00000c9c);
         if (iVar3 == 0xff) {
          uVar2 = 0xff;
         }
         else {
          pbVar11 = pbVar11 + iVar3;
          cVar8 = sub_FFF49FA9(pbVar11,&DAT_00000c94);
          uVar14 = (uint)cVar8;
          uVar13 = 9;
          if (uVar14 == 0) {
           uVar13 = 8;
          }
          else if (uVar14 == 0xff) {
           uVar13 = 0;
          }
          else {
           uVar14 = uVar14 - 1;
          }
          bVar7 = sub_FFF4A051((char *)(pbVar11 + 1));
          uVar2 = (uint)bVar7;
          if (uVar2 != 0xff) {
           bVar1 = false;
           pbVar12 = pbVar11 + 1;
           uVar15 = uVar2;
          }
         }
        }
       }
      }
     }
    }
   }
   if (!bVar1) {
    iVar3 = sub_FFF7B5FB(&DAT_0000e2a2,&DAT_0000dd14,0x13);
    if (iVar3 != 0) {
     puVar4 = &DAT_0000dd14;
     puVar9 = &DAT_0000e2a2;
     for (iVar3 = 0x13; iVar3 != 0; iVar3 = iVar3 + -1) {
      *puVar4 = *puVar9;
      puVar4 = puVar4 + 1;
      puVar9 = puVar9 + 1;
     }
    }
    sub_FFF35CF7();
    sub_FFF4A09D(&DAT_00000b51,&DAT_0000dd14);
    sub_FFF4A0BF(&DAT_00000b5a,&DAT_0000dd1d);
    uVar16 = 0xfff49b1b;
    sub_FFF35D14();
    puVar4 = &DAT_00000b48;
    puVar9 = &DAT_00000c88;
    for (iVar3 = 9; iVar3 != 0; iVar3 = iVar3 + -1) {
     *puVar4 = *puVar9;
     puVar4 = puVar4 + 1;
     puVar9 = puVar9 + 1;
    }
    _DAT_00000b64 = DAT_00000c91;
    _DAT_00000b66 = DAT_00000c98;
    DAT_00000b68._0_2_ = DAT_00000c9a;
    DAT_00000b68._2_2_ = DAT_00000c9c;
    DAT_00000b6c = DAT_00000c94;
    _DAT_00000b9b = DAT_00000c9e;
    puVar4 = &DAT_00000b70;
    for (iVar3 = 0x2b; iVar3 != 0; iVar3 = iVar3 + -1) {
     *puVar4 = 0x20;
     puVar4 = puVar4 + 1;
    }
    sub_FFF4A071(&DAT_00000b70,pbVar12,uVar15,uVar14 & 0xff,CONCAT13(uVar13,(int3)uVar16));
    DAT_0000e1a5 = DAT_0000e1a5 | 8;
    DAT_00003fd4 = 0xe10;
    sub_FFF46A7B();
    DAT_0000e6d4 = 1;
    uVar2 = sub_FFF4DE08();
    if (DAT_0000e9d4 == '\0') {
     DAT_0000e9d4 = 0x1e;
     sub_FFF4A675();
     DAT_0000e6d4 = 0;
     sub_FFF58381();
     cVar8 = sub_FFF4B6C2();
     return (int)cVar8;
    }
   }
  }
 }
 return uVar2;
}

/* @@ 0xFFF49BDA sub_FFF49BDA | 211B | ghidra | callers(1): sub_FFF499A6 */
uint sub_FFF49BDA(char *param_1,char *param_2,byte *param_3)
{
 byte bVar1;
 byte bVar2;
 char *pcVar3;
 byte *pbVar4;
 int iVar5;
 uint uVar6;
 uint uVar7;
 uVar6 = 0xff;
 pcVar3 = param_2;
 for (iVar5 = 9; iVar5 != 0; iVar5 = iVar5 + -1) {
  *pcVar3 = ' ';
  pcVar3 = pcVar3 + 1;
 }
 pbVar4 = param_3;
 for (iVar5 = 2; iVar5 != 0; iVar5 = iVar5 + -1) {
  *pbVar4 = 0xff;
  pbVar4 = pbVar4 + 1;
 }
 uVar7 = 0;
 pcVar3 = param_1;
 do {
  if (*pcVar3 == '>') break;
  uVar7 = uVar7 + 1 & 0xff;
  pcVar3 = pcVar3 + 1;
 } while (uVar7 < 10);
 if ((uVar7 == 0) || (9 < uVar7)) goto LAB_fff49ca8;
 if ((uVar7 != 1) || (*param_1 != '-')) {
  pcVar3 = param_1;
  uVar6 = uVar7;
  if (uVar7 < 3) {
   for (; uVar6 != 0; uVar6 = uVar6 - 1) {
    *param_2 = *param_1;
    param_2 = param_2 + 1;
    param_1 = param_1 + 1;
   }
  }
  else {
   for (; uVar6 != 0; uVar6 = uVar6 - 1) {
    *param_2 = *pcVar3;
    param_2 = param_2 + 1;
    pcVar3 = pcVar3 + 1;
   }
   for (uVar6 = 0; (uVar6 = uVar6 & 0xff, uVar6 < uVar7 && (param_1[uVar6] != '-'));
     uVar6 = uVar6 + 1) {
   }
   if (uVar7 != uVar6) {
    if (param_1[uVar7 - 2] == 0x2d) {
     *param_3 = param_1[uVar7 - 1];
    }
    else if (param_1[uVar7 - 3] == '-') {
     *param_3 = param_1[uVar7 - 2];
     param_3[1] = param_1[uVar7 - 1];
    }
    goto LAB_fff49c70;
   }
  }
  *param_3 = 0x30;
 }
LAB_fff49c70:
 bVar2 = param_3[1];
 bVar1 = *param_3;
 if (((bVar2 != 0xff) || (((bVar1 < 0x30 || (0x39 < bVar1)) && ((bVar1 < 0x41 || (0x5a < bVar1)))))
   ) && (((bVar1 != 0x31 || (bVar2 < 0x30)) || (0x35 < bVar2)))) {
  for (iVar5 = 2; iVar5 != 0; iVar5 = iVar5 + -1) {
   *param_3 = 0xff;
   param_3 = param_3 + 1;
  }
 }
 uVar6 = uVar7 + 1;
LAB_fff49ca8:
 return uVar6 & 0xff;
}

