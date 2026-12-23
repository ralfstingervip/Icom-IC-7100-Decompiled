/* @@ 0xFFF51CB3 sub_FFF51CB3 | 150B | ghidra | callers(4): sub_FFF509BE, sub_FFF50D34, sub_FFF50E1C, sub_FFF50ED5 */
void sub_FFF51CB3(char param_1)
{
 ushort uVar1;
 char cVar2;
 uint uVar3;
 bool bVar5;
 undefined4 *puVar4;
 undefined1 *puVar6;
 uint uVar7;
 ushort *puVar8;
 undefined1 *puVar9;
 char *pcVar10;
 ushort *puVar11;
 int iVar12;
 DAT_00000cc8 = sub_FFF58F84((uint)DAT_00000cc4);
 DAT_00000cca = sub_FFF58F90((uint)DAT_00000cc4);
 uVar3 = (uint)(short)DAT_00000cca;
 if (param_1 != '\0') {
  uVar7 = sub_FFF51B28((uint)DAT_00000cc8);
  uVar3 = (uint)DAT_00000cca;
  DAT_00000cc6 = (ushort)uVar7;
  if ((int)uVar3 <= (int)uVar7) {
   DAT_00000cc6 = 0;
  }
 }
 DAT_00000cd2 = 0;
 if (DAT_00000db0 == '\x01') {
  for (uVar7 = 0; uVar7 = uVar7 & 0xffff, (int)uVar7 < (int)uVar3; uVar7 = uVar7 + 1) {
   iVar12 = sub_FFF4D11F(DAT_00000cc8 + uVar7 & 0xffff,'\0');
   uVar3 = (uint)DAT_00000cca;
   if (iVar12 != 0) {
    DAT_00000cd2 = DAT_00000cd2 + 1;
   }
  }
 }
 else if ((DAT_00000db0 == '\x02') || (DAT_00000db0 == '\x03')) {
  for (uVar7 = 0; uVar7 = uVar7 & 0xffff, (int)uVar7 < (int)uVar3; uVar7 = uVar7 + 1) {
   bVar5 = sub_FFF4D283(DAT_00000cc8 + uVar7 & 0xffff);
   uVar3 = (uint)DAT_00000cca;
   if (bVar5) {
    DAT_00000cd2 = DAT_00000cd2 + 1;
   }
  }
 }
 else {
  DAT_00000cd2 = (short)uVar3;
 }
 sub_FFF51BA8(0xd68,DAT_00000cc6);
 sub_FFF51ABD();
 iVar12 = 4;
 puVar9 = &DAT_00000974;
 puVar8 = &DAT_000008fc;
 puVar11 = &DAT_00000d68;
 pcVar10 = (char *)0xd44;
 do {
  cVar2 = DAT_00000db0;
  uVar1 = *puVar11;
  *puVar8 = uVar1;
  *puVar9 = 1;
  if (((cVar2 != '\x02') && (cVar2 != '\x03')) &&
   ((*pcVar10 == '\0' || (bVar5 = sub_FFF58D4D((uint)uVar1), !bVar5)))) {
   *puVar9 = 0;
  }
  pcVar10 = pcVar10 + 1;
  puVar11 = puVar11 + 1;
  puVar8 = puVar8 + 1;
  puVar9 = puVar9 + 1;
  iVar12 = iVar12 + -1;
 } while (iVar12 != 0);
 puVar9 = &DAT_00000904;
 puVar6 = &DAT_00000cd4;
 for (iVar12 = 0x40; iVar12 != 0; iVar12 = iVar12 + -1) {
  *puVar9 = *puVar6;
  puVar9 = puVar9 + 1;
  puVar6 = puVar6 + 1;
 }
 puVar9 = &DAT_00000944;
 puVar6 = &DAT_00000d14;
 for (iVar12 = 0x20; iVar12 != 0; iVar12 = iVar12 + -1) {
  *puVar9 = *puVar6;
  puVar9 = puVar9 + 1;
  puVar6 = puVar6 + 1;
 }
 puVar4 = &DAT_00000964;
 puVar9 = &DAT_00000d34;
 for (iVar12 = 0x10; iVar12 != 0; iVar12 = iVar12 + -1) {
  *(undefined1 *)puVar4 = *puVar9;
  puVar4 = (undefined4 *)((int)puVar4 + 1);
  puVar9 = puVar9 + 1;
 }
 puVar9 = &DAT_00000978;
 puVar6 = &DAT_00000d48;
 for (iVar12 = 0x20; iVar12 != 0; iVar12 = iVar12 + -1) {
  *puVar9 = *puVar6;
  puVar9 = puVar9 + 1;
  puVar6 = puVar6 + 1;
 }
 return;
}

/* @@ 0xFFF51D49 sub_FFF51D49 | 153B | ghidra | callers(4): sub_FFF509CB, sub_FFF50F09, sub_FFF50F43, sub_FFF512F7 */
void sub_FFF51D49(void)
{
 ushort uVar1;
 char cVar2;
 bool bVar4;
 undefined4 *puVar3;
 undefined1 *puVar5;
 ushort *puVar6;
 undefined1 *puVar7;
 char *pcVar8;
 ushort *puVar9;
 int iVar10;
 sub_FFF51ABD();
 iVar10 = 4;
 puVar7 = &DAT_00000974;
 puVar6 = &DAT_000008fc;
 puVar9 = &DAT_00000d68;
 pcVar8 = (char *)0xd44;
 do {
  cVar2 = DAT_00000db0;
  uVar1 = *puVar9;
  *puVar6 = uVar1;
  *puVar7 = 1;
  if (((cVar2 != '\x02') && (cVar2 != '\x03')) &&
   ((*pcVar8 == '\0' || (bVar4 = sub_FFF58D4D((uint)uVar1), !bVar4)))) {
   *puVar7 = 0;
  }
  pcVar8 = pcVar8 + 1;
  puVar9 = puVar9 + 1;
  puVar6 = puVar6 + 1;
  puVar7 = puVar7 + 1;
  iVar10 = iVar10 + -1;
 } while (iVar10 != 0);
 puVar7 = &DAT_00000904;
 puVar5 = &DAT_00000cd4;
 for (iVar10 = 0x40; iVar10 != 0; iVar10 = iVar10 + -1) {
  *puVar7 = *puVar5;
  puVar7 = puVar7 + 1;
  puVar5 = puVar5 + 1;
 }
 puVar7 = &DAT_00000944;
 puVar5 = &DAT_00000d14;
 for (iVar10 = 0x20; iVar10 != 0; iVar10 = iVar10 + -1) {
  *puVar7 = *puVar5;
  puVar7 = puVar7 + 1;
  puVar5 = puVar5 + 1;
 }
 puVar3 = &DAT_00000964;
 puVar7 = &DAT_00000d34;
 for (iVar10 = 0x10; iVar10 != 0; iVar10 = iVar10 + -1) {
  *(undefined1 *)puVar3 = *puVar7;
  puVar3 = (undefined4 *)((int)puVar3 + 1);
  puVar7 = puVar7 + 1;
 }
 puVar7 = &DAT_00000978;
 puVar5 = &DAT_00000d48;
 for (iVar10 = 0x20; iVar10 != 0; iVar10 = iVar10 + -1) {
  *puVar7 = *puVar5;
  puVar7 = puVar7 + 1;
  puVar5 = puVar5 + 1;
 }
 return;
}

/* @@ 0xFFF51DE2 sub_FFF51DE2 | 152B | ghidra | callers(1): sub_FFF3B9AE */
void sub_FFF51DE2(void)
{
 bool bVar1;
 if (DAT_00000db0 == '\x04') {
  sub_FFF4D816((undefined1 *)&DAT_00000d70);
 }
 else if (DAT_00000db0 == '\x05') {
  sub_FFF4D7B3((undefined1 *)&DAT_00000d70);
 }
 else if (DAT_00000db0 == '\x06') {
  sub_FFF4C909(0xd70);
 }
 else if (DAT_00000db0 == '\n') {
  sub_FFF53209(0xd70);
 }
 else {
  sub_FFF521EF();
 }
 if (DAT_00000db0 == '\x06') {
  sub_FFF54920();
  return;
 }
 if (((DAT_00000d78 & 0xc) == 0) || (bVar1 = sub_FFF57A78(&DAT_00000d92), bVar1)) {
  sub_FFF54920();
 }
 else {
  sub_FFF548F6(&DAT_00000da2,&DAT_00000da6);
  sub_FFF54CBF(1);
 }
 sub_FFF5498B();
 return;
}

/* @@ 0xFFF51E7A sub_FFF51E7A | 362B | ghidra | callers(1): sub_FFF306E7 */
void sub_FFF51E7A(void)
{
 byte bVar1;
 undefined1 *puVar2;
 undefined2 *puVar3;
 undefined1 uVar6;
 undefined4 uVar4;
 short sVar5;
 undefined1 *puVar7;
 int iVar8;
 undefined3 in_stack_ffffffd1;
 undefined2 uVar9;
 uint local_2c;
 char local_28 [4];
 byte local_24 [2];
 byte local_22;
 byte abStack_20 [4];
 byte abStack_1c [3];
 byte abStack_19 [5];
 byte abStack_14 [3];
 byte local_11;
 undefined1 local_10;
 puVar2 = &DAT_00000904;
 puVar7 = &DAT_00000d7a;
 for (iVar8 = 0x10; iVar8 != 0; iVar8 = iVar8 + -1) {
  *puVar2 = *puVar7;
  puVar2 = puVar2 + 1;
  puVar7 = puVar7 + 1;
 }
 puVar3 = &DAT_00000914;
 puVar2 = &DAT_00000d8a;
 for (iVar8 = 8; iVar8 != 0; iVar8 = iVar8 + -1) {
  *(undefined1 *)puVar3 = *puVar2;
  puVar3 = (undefined2 *)((int)puVar3 + 1);
  puVar2 = puVar2 + 1;
 }
 puVar2 = &DAT_0000091c;
 puVar7 = &DAT_00000d92;
 for (iVar8 = 8; iVar8 != 0; iVar8 = iVar8 + -1) {
  *puVar2 = *puVar7;
  puVar2 = puVar2 + 1;
  puVar7 = puVar7 + 1;
 }
 DAT_00000924 = DAT_00000dac;
 if (DAT_00000d70 == 0) {
  puVar2 = &DAT_00000925;
  for (iVar8 = 0xb; iVar8 != 0; iVar8 = iVar8 + -1) {
   *puVar2 = 0x20;
   puVar2 = puVar2 + 1;
  }
  DAT_00000930 = 0;
 }
 else {
  sub_FFF2513C(&DAT_00000925,DAT_00000d70,'\0','\x01',CONCAT13(1,in_stack_ffffffd1));
  DAT_00000930 = DAT_00000d78 >> 6;
 }
 if (DAT_00000db0 == '\x06') {
  uVar6 = 1;
  sub_FFF4C92A((int *)&local_2c,local_28);
 }
 else {
  uVar4 = sub_FFF54932(&local_2c,local_28);
  uVar6 = (undefined1)uVar4;
 }
 if (local_2c == 0) {
  DAT_00000931 = 2;
  if (local_28[0] == -1) {
   local_28[0] = '\0';
  }
 }
 else if (((DAT_00000d78 & 0xf) >> 2 == 1) && (local_2c / 100 < 500)) {
  DAT_00000931 = 2;
 }
 else {
  DAT_00000931 = local_2c != 0xffffffff;
 }
 DAT_00000933 = uVar6;
 DAT_00000934 = local_2c;
 DAT_00000932 = local_28[0];
 if ((DAT_00000daa == 0x7fff) && ((DAT_00000d78 & 0xc) == 0)) {
  DAT_00000938 = 0x9999;
  return;
 }
 uVar9 = 0x1f84;
 sub_FFF395DA(local_24);
 bVar1 = local_22;
 local_22 = local_24[0];
 local_24[0] = bVar1;
 uVar4 = CONCAT22(DAT_0000c338 * -5,uVar9);
 sub_FFF5CBFC(abStack_1c,abStack_19,local_24,abStack_20,uVar4);
 uVar9 = (undefined2)uVar4;
 sVar5 = DAT_00000daa;
 if (DAT_00000daa == 0x7fff) {
  uVar9 = 0x1fbe;
  iVar8 = sub_FFF51FE4((byte *)&DAT_00000da6);
  sVar5 = (short)iVar8;
 }
 sub_FFF5CBFC(abStack_14,&local_11,abStack_1c,abStack_19,CONCAT22(sVar5,uVar9));
 DAT_00000938 = CONCAT11(local_11,local_10);
 return;
}

/* @@ 0xFFF51FE4 sub_FFF51FE4 | 78B | ghidra | callers(1): sub_FFF51E7A */
int sub_FFF51FE4(byte *param_1)
{
 uint uVar1;
 short sVar2;
 uVar1 = 0;
 do {
  if (((uint)*(ushort *)(param_1 + 1) * 100) / 60000 + (uint)*param_1 * 100 <
    uVar1 * 0x5dc + 0x2ee) break;
  uVar1 = uVar1 + 1 & 0xff;
 } while (uVar1 < 0xd);
 if (param_1[3] == 0x57) {
  sVar2 = -1;
 }
 else {
  sVar2 = 1;
 }
 return (int)(short)((short)uVar1 * 0x3c * sVar2);
}

/* @@ 0xFFF52032 sub_FFF52032 | 445B | ghidra | callers(2): sub_FFF306CB, sub_FFF306D2 | strings:    .   .    ;  --:-- */
void sub_FFF52032(void)
{
 undefined1 *puVar1;
 undefined2 *puVar2;
 byte *pbVar3;
 uint uVar4;
 char *pcVar5;
 undefined1 *puVar6;
 char *pcVar7;
 int iVar8;
 short sVar9;
 undefined4 uVar10;
 undefined1 uVar11;
 undefined1 local_10;
 undefined1 local_f;
 puVar1 = &DAT_00000904;
 puVar6 = &DAT_00000d7a;
 for (iVar8 = 0x10; iVar8 != 0; iVar8 = iVar8 + -1) {
  *puVar1 = *puVar6;
  puVar1 = puVar1 + 1;
  puVar6 = puVar6 + 1;
 }
 puVar2 = &DAT_00000914;
 for (iVar8 = 0x10; iVar8 != 0; iVar8 = iVar8 + -1) {
  *(undefined1 *)puVar2 = 0x20;
  puVar2 = (undefined2 *)((int)puVar2 + 1);
 }
 puVar2 = &DAT_00000914;
 puVar1 = &DAT_00000d8a;
 for (iVar8 = 8; iVar8 != 0; iVar8 = iVar8 + -1) {
  *(undefined1 *)puVar2 = *puVar1;
  puVar2 = (undefined2 *)((int)puVar2 + 1);
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_00000954;
 puVar6 = &DAT_00000d92;
 for (iVar8 = 8; iVar8 != 0; iVar8 = iVar8 + -1) {
  *puVar1 = *puVar6;
  puVar1 = puVar1 + 1;
  puVar6 = puVar6 + 1;
 }
 puVar1 = &DAT_0000095c;
 puVar6 = &DAT_00000d9a;
 for (iVar8 = 8; iVar8 != 0; iVar8 = iVar8 + -1) {
  *puVar1 = *puVar6;
  puVar1 = puVar1 + 1;
  puVar6 = puVar6 + 1;
 }
 DAT_00000964._0_1_ = DAT_0000d92b;
 uVar10 = 0xfff5209d;
 sub_FFF50945((undefined1 *)((int)&DAT_00000964 + 1),(uint)DAT_0000d92b);
 if (DAT_00000d70 == 0) {
  pcVar5 = &DAT_0000098d;
  pcVar7 = "   .   .    ";
  for (iVar8 = 0xc; iVar8 != 0; iVar8 = iVar8 + -1) {
   *pcVar5 = *pcVar7;
   pcVar5 = pcVar5 + 1;
   pcVar7 = pcVar7 + 1;
  }
 }
 else {
  puVar1 = &DAT_0000098d;
  for (iVar8 = 0xc; iVar8 != 0; iVar8 = iVar8 + -1) {
   *puVar1 = 0x20;
   puVar1 = puVar1 + 1;
  }
  uVar10 = CONCAT13(1,(int3)uVar10);
  sub_FFF251DA(&DAT_0000098d,DAT_00000d70,'\x01','\x01',uVar10);
 }
 puVar1 = &DAT_00000975;
 for (iVar8 = 0xc; iVar8 != 0; iVar8 = iVar8 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 sub_FFF251F8(&DAT_00000975,DAT_00000d74,'\0','\x01',CONCAT13(1,(int3)uVar10));
 DAT_0000097d = 4;
 if (DAT_0000d92c == '\0') {
  DAT_000009c6 = 4;
  sub_FFF2F9C5(&DAT_000009c7,(byte *)&DAT_00000da2,DAT_0000c34d);
  pbVar3 = &DAT_000009a5;
 }
 else {
  DAT_000009bb = 4;
  sub_FFF2F9C5(&DAT_000009bc,(byte *)&DAT_00000da2,DAT_0000c34d);
  pbVar3 = &DAT_000009c6;
 }
 sub_FFF2FA3C(pbVar3,(byte *)&DAT_00000da6,DAT_0000c34d);
 puVar1 = &DAT_000009d9;
 for (iVar8 = 6; iVar8 != 0; iVar8 = iVar8 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 if (DAT_000036b0 == 0x7fff) {
  pcVar5 = &DAT_000009d9;
  pcVar7 = " --:--";
  for (iVar8 = 6; iVar8 != 0; iVar8 = iVar8 + -1) {
   *pcVar5 = *pcVar7;
   pcVar5 = pcVar5 + 1;
   pcVar7 = pcVar7 + 1;
  }
  return;
 }
 sVar9 = DAT_000036b0;
 if (DAT_000036b0 == 0) {
  DAT_000009d9 = 0x12;
 }
 else if (DAT_000036b0 < 1) {
  DAT_000009d9 = 0x2d;
  sVar9 = -DAT_000036b0;
 }
 else {
  DAT_000009d9 = 0x2b;
 }
 uVar4 = sub_FFF1A9C9((int)(short)(sVar9 * 5) / 0x3c & 0xff);
 local_10 = (undefined1)uVar4;
 uVar11 = 0xbf;
 uVar4 = sub_FFF1A9C9((int)(short)(sVar9 * 5) % 0x3c & 0xff);
 local_f = (undefined1)uVar4;
 sub_FFF25044(&local_10,&DAT_000009da,1,'\x02',CONCAT22(0x201,CONCAT11(6,uVar11)));
 DAT_000009dc = 0x3a;
 return;
}

/* @@ 0xFFF521EF sub_FFF521EF | 51B | ghidra | callers(3): sub_FFF509DE, sub_FFF512AF, sub_FFF51DE2 */
void sub_FFF521EF(void)
{
 bool bVar1;
 sub_FFF58FDE(0xd70);
 sub_FFF50945(&DAT_00000d04,(uint)DAT_00000cc4);
 bVar1 = sub_FFF512D3('\x01');
 DAT_00000daf = !bVar1;
 return;
}

/* @@ 0xFFF52222 sub_FFF52222 | 25B | ghidra | callers(0):  */
undefined4 sub_FFF52222(undefined1 *param_1,undefined1 *param_2)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = &DAT_00000d7a;
 for (iVar2 = 0x10; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = *param_1;
  puVar1 = puVar1 + 1;
  param_1 = param_1 + 1;
 }
 *param_2 = 4;
 return 1;
}

/* @@ 0xFFF5223B sub_FFF5223B | 24B | ghidra | callers(0):  */
undefined4 sub_FFF5223B(undefined1 *param_1,undefined1 *param_2)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = &DAT_00000d8a;
 for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = *param_1;
  puVar1 = puVar1 + 1;
  param_1 = param_1 + 1;
 }
 *param_2 = 4;
 return 1;
}

/* @@ 0xFFF52253 sub_FFF52253 | 71B | ghidra | callers(0):  */
undefined4 sub_FFF52253(undefined1 *param_1,undefined1 *param_2)
{
 undefined1 *puVar1;
 bool bVar2;
 undefined1 *puVar3;
 int iVar4;
 puVar1 = &DAT_00000d92;
 for (iVar4 = 8; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = *param_1;
  puVar1 = puVar1 + 1;
  param_1 = param_1 + 1;
 }
 if ((DAT_00000daf == '\0') && (bVar2 = sub_FFF512D3('\0'), !bVar2)) {
  puVar1 = &DAT_00000d9a;
  puVar3 = &DAT_00000d92;
  for (iVar4 = 7; iVar4 != 0; iVar4 = iVar4 + -1) {
   *puVar1 = *puVar3;
   puVar1 = puVar1 + 1;
   puVar3 = puVar3 + 1;
  }
  DAT_00000da1 = 0x47;
 }
 *param_2 = 4;
 return 1;
}

/* @@ 0xFFF5229A sub_FFF5229A | 56B | ghidra | callers(0):  */
undefined4 sub_FFF5229A(undefined1 *param_1,undefined1 *param_2)
{
 undefined1 *puVar1;
 bool bVar2;
 int iVar3;
 puVar1 = &DAT_00000d9a;
 for (iVar3 = 8; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *param_1;
  puVar1 = puVar1 + 1;
  param_1 = param_1 + 1;
 }
 if ((DAT_00000daf == '\0') && (bVar2 = sub_FFF512D3('\x01'), !bVar2)) {
  DAT_00000daf = '\x01';
 }
 *param_2 = 4;
 return 1;
}

/* @@ 0xFFF522D2 sub_FFF522D2 | 12B | ghidra | callers(5): sub_FFF4B9FF, sub_FFF4C433, sub_FFF50BFB, sub_FFF511AB, sub_FFF53336 */
bool sub_FFF522D2(void)
{
 ushort uVar1;
 uVar1 = sub_FFF58C53();
 return uVar1 < 900;
}

/* @@ 0xFFF522DE sub_FFF522DE | 59B | ghidra | callers(2): sub_FFF389CC, sub_FFF38A6F */
bool sub_FFF522DE(void)
{
 int iVar1;
 ushort uVar2;
 char cVar3;
 ushort uVar4;
 bool bVar5;
 bVar5 = false;
 uVar4 = DAT_00000cc6 + DAT_00000cc8;
 iVar1 = sub_FFF2B2D0();
 if (iVar1 != 0) {
  uVar2 = sub_FFF4D115();
  bVar5 = uVar4 == uVar2;
  cVar3 = sub_FFF4D1E5();
  if ((cVar3 == '\x01') && (uVar2 = sub_FFF4D23C('\x01'), uVar4 == uVar2)) {
   bVar5 = true;
  }
 }
 return bVar5;
}

/* @@ 0xFFF52319 sub_FFF52319 | 42B | ghidra | callers(1): sub_FFF0D4F9 */
void sub_FFF52319(void)
{
 undefined1 *puVar1;
 undefined2 *puVar2;
 undefined1 *puVar3;
 int iVar4;
 puVar1 = &DAT_0000eaed;
 puVar3 = &DAT_0000ced3;
 for (iVar4 = 0x71; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = *puVar3;
  puVar1 = puVar1 + 1;
  puVar3 = puVar3 + 1;
 }
 puVar2 = sub_FFF59A68();
 puVar1 = &DAT_0000c799;
 DAT_00000db4 = puVar2;
 for (iVar4 = 0x708; iVar4 != 0; iVar4 = iVar4 + -1) {
  *(undefined1 *)puVar2 = *puVar1;
  puVar2 = (undefined2 *)((int)puVar2 + 1);
  puVar1 = puVar1 + 1;
 }
 return;
}

/* @@ 0xFFF52343 sub_FFF52343 | 111B | ghidra | callers(1): sub_FFF52433 */
void sub_FFF52343(undefined4 param_1,uint param_2)
{
 uint uVar1;
 undefined *puVar2;
 undefined1 *puVar3;
 bool bVar5;
 int iVar4;
 ushort *puVar6;
 int iVar7;
 undefined4 local_1c;
 local_1c = param_1;
 puVar2 = sub_FFF59A61();
 puVar3 = sub_FFF59A6F();
 iVar7 = 900;
 puVar6 = DAT_00000db4;
 while( true ) {
  uVar1 = (uint)*puVar6;
  if (899 < uVar1) {
   return;
  }
  bVar5 = sub_FFF1AA89((int)puVar3,uVar1);
  if ((!bVar5) && (iVar4 = sub_FFF7B5FB(puVar2 + uVar1 * 7 + 1,(char *)&local_1c,4), iVar4 == 0))
  break;
  puVar6 = puVar6 + 1;
  iVar7 = iVar7 + -1;
  if (iVar7 == 0) {
   return;
  }
 }
 bVar5 = sub_FFF1AA89(0xeaed,uVar1);
 sub_FFF1AAA0(0xced3,param_2 & 0xffff,(uint)bVar5);
 return;
}

/* @@ 0xFFF523B2 sub_FFF523B2 | 129B | ghidra | callers(1): sub_FFF52433 */
void sub_FFF523B2(char *param_1,ushort param_2)
{
 uint uVar1;
 undefined *puVar2;
 undefined1 *puVar3;
 bool bVar5;
 int iVar4;
 ushort *puVar6;
 int iVar7;
 puVar2 = sub_FFF59A61();
 puVar3 = sub_FFF59A6F();
 iVar7 = 900;
 puVar6 = DAT_00000db4;
 do {
  uVar1 = (uint)*puVar6;
  if (899 < uVar1) {
   return;
  }
  bVar5 = sub_FFF1AA89((int)puVar3,uVar1);
  if (!bVar5) {
   iVar4 = sub_FFF7B5FB(puVar2 + uVar1 * 7 + 3,param_1 + 3,4);
   if ((iVar4 == 0) && (iVar4 = sub_FFF7B5FB(puVar2 + uVar1 * 7,param_1,3), iVar4 == 0)) {
    bVar5 = sub_FFF1AA89(0xeaed,uVar1);
    sub_FFF1AAA0(0xced3,(uint)param_2,(uint)bVar5);
    return;
   }
  }
  puVar6 = puVar6 + 1;
  iVar7 = iVar7 + -1;
  if (iVar7 == 0) {
   return;
  }
 } while( true );
}

/* @@ 0xFFF52433 sub_FFF52433 | 275B | ghidra | callers(1): sub_FFF0D4C2 | strings:          */
undefined4 sub_FFF52433(char param_1)
{
 ushort uVar1;
 uint uVar2;
 uint uVar3;
 int iVar4;
 bool bVar5;
 uint uVar6;
 uint uVar7;
 undefined4 uVar8;
 undefined *puVar9;
 bool bVar10;
 undefined *local_98 [2];
 byte local_90;
 char acStack_76 [30];
 byte abStack_58 [11];
 char acStack_4d [41];
 char local_24;
 undefined *local_20;
 local_24 = param_1;
 uVar3 = sub_FFF58C5C();
 uVar8 = 0;
 if (local_24 != '\0') {
  sub_FFF175AE(0x1d97c,&DAT_0000ced3,0x71);
 }
 uVar6 = 0;
 local_20 = &DAT_0000b6cb;
 do {
  uVar7 = uVar6 & 0xffff;
  if ((int)uVar3 <= (int)uVar7) {
   if (local_24 != '\0') {
    sub_FFF1754D(0x1d97c,&DAT_0000ced3,0x71);
   }
   return uVar8;
  }
  uVar1 = *(ushort *)(&DAT_0000c799 + uVar7 * 2);
  uVar2 = (uint)uVar1;
  if (uVar2 < 900) {
   puVar9 = local_20 + uVar2 * 0x34;
   sub_FFF175AE((uint)puVar9,abStack_58,0x34);
   sub_FFF5071A(local_98,(undefined4 *)abStack_58);
   iVar4 = sub_FFF7B5FB(acStack_76,"        ",8);
   bVar10 = iVar4 == 0;
   if ((local_98[0] == (undefined *)0x0) || (bVar5 = sub_FFF591FD(local_98[0]), bVar5)) {
LAB_fff524e2:
    if ((!bVar10) || ((local_90 & 0xc0) == 0)) {
     if (local_24 != '\0') {
      if (bVar10) {
       sub_FFF52343(local_98[0],uVar2);
      }
      else {
       sub_FFF523B2(acStack_4d,uVar1);
      }
     }
     goto LAB_fff52519;
    }
   }
   else if (!bVar10) {
    local_98[0] = (undefined *)0x0;
    sub_FFF506CC((undefined4 *)abStack_58,local_98);
    sub_FFF1754D((uint)puVar9,abStack_58,0x34);
    uVar8 = 1;
    goto LAB_fff524e2;
   }
   sub_FFF595AA((ushort)uVar6);
   uVar7 = uVar7 - 1;
   uVar3 = uVar3 - 1 & 0xffff;
   uVar8 = 1;
  }
LAB_fff52519:
  uVar6 = uVar7 + 1;
 } while( true );
}

/* @@ 0xFFF52546 sub_FFF52546 | 76B | ghidra | callers(1): sub_FFF37194 */
void sub_FFF52546(void)
{
 if ((((DAT_0000c0d9 == 0x87) || (DAT_0000c0d9 == 0x98)) || (DAT_0000c0d9 == 0x9d)) ||
  (DAT_0000c0d9 == 0xa6)) {
  DAT_00000cc4 = (char)*(undefined2 *)((DAT_00003420 & 3) * 2 + 0xd68);
  return;
 }
 if (DAT_0000c0d9 == 0x8e) {
  sub_FFF51487(DAT_00003420 & 3);
  return;
 }
 return;
}

/* @@ 0xFFF52592 sub_FFF52592 | 227B | ghidra | callers(1): sub_FFF1B771 */
void sub_FFF52592(void)
{
 DAT_0000e9c9 = 0;
 DAT_00003fc8 = 0;
 DAT_0000e9ca = 0;
 DAT_00003fca = 0;
 DAT_0000e9cb = 0;
 DAT_00003fcc = 0;
 DAT_0000e9cc = 0;
 DAT_00003fce = 0;
 DAT_0000e9cd = 0;
 DAT_00003fd0 = 0;
 DAT_0000e9ce = 0;
 DAT_0000e9cf = 0;
 DAT_0000e9d0 = 0;
 DAT_0000e9d1 = 0;
 DAT_0000e9d2 = 0;
 DAT_0000e9d3 = 0;
 DAT_0000e9d4 = 0;
 DAT_0000e9d5 = 0;
 DAT_00003fd2 = 0;
 DAT_00003fd4 = 0;
 DAT_0000e9d6 = 0;
 DAT_0000e9d7 = 0;
 DAT_0000e9d8 = 0;
 DAT_0000e9d9 = 0;
 DAT_0000e9da = 0;
 DAT_00003fd6 = 0;
 DAT_0000e9db = 0;
 DAT_0000e9dc = 0;
 return;
}

/* @@ 0xFFF52675 sub_FFF52675 | 486B | ghidra | callers(1): isr_vec_111 */
void sub_FFF52675(void)
{
 if (DAT_0000e9cb != '\0') {
  DAT_0000e9cb = DAT_0000e9cb + -1;
 }
 if (DAT_00003fcc != 0) {
  DAT_00003fcc = DAT_00003fcc + -1;
 }
 if (DAT_0000e9cc != '\0') {
  DAT_0000e9cc = DAT_0000e9cc + -1;
 }
 if (DAT_00003fce != 0) {
  DAT_00003fce = DAT_00003fce + -1;
 }
 if (DAT_0000e9cd != '\0') {
  DAT_0000e9cd = DAT_0000e9cd + -1;
 }
 if (DAT_00003fd6 != 0) {
  DAT_00003fd6 = DAT_00003fd6 + -1;
 }
 DAT_0000e9db = DAT_0000e9db + 1;
 if ((DAT_0000e9db & 3) == 0) {
  if (DAT_0000e9d7 != '\0') {
   DAT_0000e9d7 = DAT_0000e9d7 + -1;
  }
  DAT_0000e9d9 = DAT_0000e9d9 + '\x01';
  if (DAT_0000e9da != '\0') {
   DAT_0000e9da = DAT_0000e9da + -1;
  }
  if (DAT_00003fca != 0) {
   DAT_00003fca = DAT_00003fca + -1;
  }
  if (199 < DAT_0000e9db) {
   if (DAT_0000e9c9 != '\0') {
    DAT_0000e9c9 = DAT_0000e9c9 + -1;
   }
   if (DAT_0000e9d6 != '\0') {
    DAT_0000e9d6 = DAT_0000e9d6 + -1;
   }
   DAT_0000e9ca = DAT_0000e9ca + '\x01';
   DAT_0000e9d8 = DAT_0000e9d8 + '\x01';
   DAT_0000e9db = 0;
   DAT_0000e9dc = DAT_0000e9dc + 1;
   if (4 < DAT_0000e9dc) {
    DAT_0000e9dc = 0;
    if (DAT_00003fd0 != 0) {
     DAT_00003fd0 = DAT_00003fd0 + -1;
    }
    if (DAT_0000e9ce != '\0') {
     DAT_0000e9ce = DAT_0000e9ce + -1;
    }
    if (DAT_0000e9cf != '\0') {
     DAT_0000e9cf = DAT_0000e9cf + -1;
    }
    if (DAT_0000e9d0 != '\0') {
     DAT_0000e9d0 = DAT_0000e9d0 + -1;
    }
    if (DAT_0000e9d1 != '\0') {
     DAT_0000e9d1 = DAT_0000e9d1 + -1;
    }
    if (DAT_0000e9d2 != '\0') {
     DAT_0000e9d2 = DAT_0000e9d2 + -1;
    }
    if (DAT_0000e9d3 != '\0') {
     DAT_0000e9d3 = DAT_0000e9d3 + -1;
    }
    if (DAT_00003fd4 != 0) {
     DAT_00003fd4 = DAT_00003fd4 + -1;
    }
    if (DAT_00003fd2 != 0) {
     DAT_00003fd2 = DAT_00003fd2 + -1;
    }
    if (DAT_0000e9d4 != '\0') {
     DAT_0000e9d4 = DAT_0000e9d4 + -1;
    }
    if (DAT_0000e9d5 != '\0') {
     DAT_0000e9d5 = DAT_0000e9d5 + -1;
    }
    if (DAT_00003fc8 != 0) {
     DAT_00003fc8 = DAT_00003fc8 + -1;
    }
   }
  }
 }
 return;
}

/* @@ 0xFFF5285B sub_FFF5285B | 217B | ghidra | callers(1): sub_FFF50320 */
void sub_FFF5285B(void)
{
 byte bVar1;
 undefined1 *puVar2;
 undefined1 *puVar3;
 int iVar4;
 DAT_00000f6c = 0;
 DAT_00000ef8 = 0;
 _DAT_00000eec = 0xf70;
 DAT_00000ef0 = 0xf6c;
 DAT_00000ef4 = 2;
 DAT_00000f05 = 0;
 DAT_00000efc = 0;
 DAT_00000f00 = 0;
 DAT_00000f04 = 0;
 DAT_00000f08 = 3;
 DAT_0000eb5e = 0;
 DAT_00088272 = 0;
 sub_FFF05B8D(6,3,'\x01');
 bVar1 = DAT_00088274;
 if ((bVar1 & 0x38) != 0) {
  bVar1 = DAT_00088274;
  DAT_00088274 = bVar1 & 199;
  do {
   bVar1 = DAT_00088274;
  } while ((bVar1 & 0x38) != 0);
 }
 DAT_00088276 = 0xf2;
 DAT_00088277 = 0x10;
 bVar1 = DAT_0008c060;
 DAT_0008c060 = bVar1 | 2;
 DAT_00088272 = 0x30;
 bVar1 = DAT_00087386;
 DAT_00087386 = bVar1 & 0xf8 | 3;
 bVar1 = DAT_00087386;
 puVar2 = &DAT_00000f2c;
 DAT_00087386 = bVar1 & 0xf8 | 3;
 bVar1 = DAT_00087386;
 DAT_00087386 = bVar1 & 0xf8 | 3;
 puVar3 = &DAT_00000eec;
 for (iVar4 = 0x20; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar2 = *puVar3;
  puVar2 = puVar2 + 1;
  puVar3 = puVar3 + 1;
 }
 return;
}

/* @@ 0xFFF52934 sub_FFF52934 | 101B | ghidra | callers(2): sub_FFF52B27, sub_FFF52C3D */
void sub_FFF52934(char param_1)
{
 byte bVar1;
 undefined1 *puVar2;
 puVar2 = DAT_00000efc;
 if ((param_1 == '\0') || (DAT_00000f05 == '\0')) {
  *DAT_00000f00 = 0;
  bVar1 = DAT_00088272;
  DAT_00088272 = bVar1 & 0x7f;
  bVar1 = DAT_000870f0;
  DAT_000870f0 = bVar1 & 0xfe;
  bVar1 = DAT_0008721e;
  DAT_0008721e = bVar1 & 0xfe;
 }
 else {
  *DAT_00000f00 = 1;
  bVar1 = DAT_000870f0;
  DAT_000870f0 = bVar1 & 0xfe;
  bVar1 = DAT_00088272;
  DAT_00088272 = bVar1 | 0x80;
  bVar1 = DAT_0008721e;
  DAT_0008721e = bVar1 | 1;
  DAT_00088273 = *puVar2;
 }
 return;
}

/* @@ 0xFFF52999 sub_FFF52999 | 297B | ghidra | callers(1): sub_FFF50320 */
void sub_FFF52999(void)
{
 byte bVar1;
 undefined1 *puVar2;
 undefined1 *puVar3;
 int iVar4;
 DAT_00000f74 = 0;
 DAT_00000f18 = 0;
 _DAT_00000f0c = 0xf78;
 DAT_00000f10 = 0xf74;
 DAT_00000f14 = 2;
 DAT_00000f25 = 0;
 DAT_00000f1c = 0;
 DAT_00000f20 = 0;
 DAT_00000f24 = 0;
 DAT_00000f28 = 3;
 DAT_0000eb60 = 0;
 DAT_0008826a = 0;
 sub_FFF05B8D(5,3,'\x01');
 bVar1 = DAT_0008826c;
 if ((bVar1 & 0x38) != 0) {
  bVar1 = DAT_0008826c;
  DAT_0008826c = bVar1 & 199;
  do {
   bVar1 = DAT_0008826c;
  } while ((bVar1 & 0x38) != 0);
 }
 DAT_0008826e = 0xf2;
 DAT_0008826f = 0x10;
 bVar1 = DAT_0008c06c;
 DAT_0008c06c = bVar1 | 0x40;
 DAT_0008826a = 0x30;
 bVar1 = DAT_00087385;
 DAT_00087385 = bVar1 & 0xf8 | 3;
 bVar1 = DAT_00087385;
 DAT_00087385 = bVar1 & 0xf8 | 3;
 bVar1 = DAT_00087385;
 DAT_00087385 = bVar1 & 0xf8 | 3;
 bVar1 = DAT_0008826c;
 if ((bVar1 & 0x38) != 0) {
  bVar1 = DAT_0008826c;
  DAT_0008826c = bVar1 & 199;
  do {
   bVar1 = DAT_0008826c;
  } while ((bVar1 & 0x38) != 0);
 }
 bVar1 = DAT_000870eb;
 DAT_000870eb = bVar1 & 0xfe;
 bVar1 = DAT_0008721d;
 DAT_0008721d = bVar1 | 8;
 bVar1 = DAT_000870ea;
 DAT_000870ea = bVar1 & 0xfe;
 bVar1 = DAT_0008721d;
 DAT_0008721d = bVar1 | 4;
 bVar1 = DAT_0008826a;
 DAT_0008826a = bVar1 | 0x40;
 puVar3 = &DAT_00000f0c;
 puVar2 = &DAT_00000f4c;
 for (iVar4 = 0x20; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar2 = *puVar3;
  puVar2 = puVar2 + 1;
  puVar3 = puVar3 + 1;
 }
 return;
}

/* @@ 0xFFF52AC2 sub_FFF52AC2 | 101B | ghidra | callers(2): sub_FFF52B27, sub_FFF52CFE */
void sub_FFF52AC2(char param_1)
{
 byte bVar1;
 undefined1 *puVar2;
 puVar2 = DAT_00000f1c;
 if ((param_1 == '\0') || (DAT_00000f25 == '\0')) {
  *DAT_00000f20 = 0;
  bVar1 = DAT_0008826a;
  DAT_0008826a = bVar1 & 0x7f;
  bVar1 = DAT_000870ec;
  DAT_000870ec = bVar1 & 0xfe;
  bVar1 = DAT_0008721d;
  DAT_0008721d = bVar1 & 0xef;
 }
 else {
  *DAT_00000f20 = 1;
  bVar1 = DAT_000870ec;
  DAT_000870ec = bVar1 & 0xfe;
  bVar1 = DAT_0008826a;
  DAT_0008826a = bVar1 | 0x80;
  bVar1 = DAT_0008721d;
  DAT_0008721d = bVar1 | 0x10;
  DAT_0008826b = *puVar2;
 }
 return;
}

/* @@ 0xFFF52B27 sub_FFF52B27 | 40B | ghidra | callers(4): sub_FFF0E6DE, sub_FFF50063, sub_FFF50505, sub_FFF54EA6 */
void sub_FFF52B27(char param_1,char param_2)
{
 if (param_1 == DAT_00000f05) {
  sub_FFF52934(param_2);
 }
 if (param_1 == DAT_00000f25) {
  sub_FFF52AC2(param_2);
 }
 return;
}

/* @@ 0xFFF52B4F sub_FFF52B4F | 238B | ghidra | callers(2): sub_FFF52C3D, sub_FFF52CFE */
void sub_FFF52B4F(undefined1 *param_1,uint3 param_2,uint3 param_3,undefined3 param_4)
{
 undefined4 *puVar1;
 char cVar3;
 int iVar2;
 undefined4 local_30;
 undefined4 local_2c;
 undefined4 local_28;
 undefined1 local_24;
 undefined1 *local_20;
 undefined4 local_1c;
 undefined1 local_18;
 undefined1 local_17;
 undefined1 local_14;
 undefined1 *local_10;
 undefined1 local_c;
 uint3 uStack_b;
 char local_8;
 uint3 uStack_7;
 undefined1 local_4;
 undefined3 uStack_3;
 local_10 = param_1;
 _local_c = CONCAT13((char)param_2,param_2);
 cVar3 = (char)param_3;
 _local_8 = CONCAT13(cVar3,param_3);
 uStack_3 = param_4;
 local_4 = (char)param_4;
 if ((param_2 & 0xff) == 1) {
  local_24 = 1;
  local_28 = 200;
  local_30 = 0xdc0;
  local_2c = 0xdbc;
 }
 else if ((param_2 & 0xff) == 2) {
  local_24 = 2;
  local_28 = 0x46;
  local_30 = 0xe94;
  local_2c = 0xe90;
 }
 else {
  local_24 = 0;
  if (param_1 == &DAT_00000eec) {
   local_30 = 0xf70;
   local_2c = 0xf6c;
  }
  else {
   local_30 = 0xf78;
   local_2c = 0xf74;
  }
  local_28 = 2;
 }
 if (cVar3 == '\x01') {
  local_17 = 1;
  local_20 = sub_FFF50546();
  local_18 = DAT_00000e88;
  local_1c = 0xdb8;
 }
 else if (cVar3 == '\x02') {
  local_17 = 2;
  local_20 = (undefined1 *)0xedc;
  if (param_1 == &DAT_00000eec) {
   local_1c = 0xee0;
  }
  else {
   local_1c = 0xee4;
  }
  local_18 = DAT_00000ee8;
 }
 else {
  local_17 = 0;
  local_18 = 0;
  local_20 = (undefined1 *)0x0;
  local_1c = 0;
 }
 puVar1 = &local_30;
 local_14 = local_4;
 for (iVar2 = 0x20; iVar2 != 0; iVar2 = iVar2 + -1) {
  *local_10 = *(undefined1 *)puVar1;
  local_10 = local_10 + 1;
  puVar1 = (undefined4 *)((int)puVar1 + 1);
 }
 return;
}

/* @@ 0xFFF52C3D sub_FFF52C3D | 193B | ghidra | callers(1): sub_FFF4FF8F */
void sub_FFF52C3D(uint3 param_1,byte param_2,uint3 param_3)
{
 byte bVar1;
 byte bVar2;
 undefined1 *puVar3;
 undefined1 *puVar4;
 int iVar5;
 if (param_2 == 0) {
  sub_FFF52934('\0');
 }
 sub_FFF52B4F(&DAT_00000eec,param_1 & 0xff,(uint3)param_2,param_3 & 0xff);
 if (DAT_00000f48 != DAT_00000f08) {
  bVar1 = DAT_00088272;
  DAT_00088272 = 0;
  sub_FFF05B8D(6,(uint)DAT_00000f08,'\x01');
  DAT_00088272 = 0x30;
  bVar2 = DAT_00088274;
  if ((bVar2 & 0x38) != 0) {
   bVar2 = DAT_00088274;
   DAT_00088274 = bVar2 & 199;
   do {
    bVar2 = DAT_00088274;
   } while ((bVar2 & 0x38) != 0);
  }
  DAT_00088272 = bVar1 & 0xf7;
  DAT_0000dd2b = 0;
 }
 puVar4 = &DAT_00000eec;
 puVar3 = &DAT_00000f2c;
 for (iVar5 = 0x20; iVar5 != 0; iVar5 = iVar5 + -1) {
  *puVar3 = *puVar4;
  puVar3 = puVar3 + 1;
  puVar4 = puVar4 + 1;
 }
 return;
}

/* @@ 0xFFF52CFE sub_FFF52CFE | 184B | ghidra | callers(1): sub_FFF4FF8F */
void sub_FFF52CFE(uint3 param_1,byte param_2,uint3 param_3)
{
 byte bVar1;
 byte bVar2;
 undefined1 *puVar3;
 undefined1 *puVar4;
 int iVar5;
 if (param_2 == 0) {
  sub_FFF52AC2('\0');
 }
 sub_FFF52B4F(&DAT_00000f0c,param_1 & 0xff,(uint3)param_2,param_3 & 0xff);
 if (DAT_00000f68 != DAT_00000f28) {
  bVar1 = DAT_0008826a;
  DAT_0008826a = 0;
  sub_FFF05B8D(5,(uint)DAT_00000f28,'\x01');
  DAT_0008826a = 0x30;
  bVar2 = DAT_0008826c;
  if ((bVar2 & 0x38) != 0) {
   bVar2 = DAT_0008826c;
   DAT_0008826c = bVar2 & 199;
   do {
    bVar2 = DAT_0008826c;
   } while ((bVar2 & 0x38) != 0);
  }
  DAT_0008826a = bVar1 & 0xf7;
 }
 puVar4 = &DAT_00000f0c;
 puVar3 = &DAT_00000f4c;
 for (iVar5 = 0x20; iVar5 != 0; iVar5 = iVar5 + -1) {
  *puVar3 = *puVar4;
  puVar3 = puVar3 + 1;
  puVar4 = puVar4 + 1;
 }
 return;
}

/* @@ 0xFFF52DB6 sub_FFF52DB6 | 80B | ghidra | callers(1): sub_FFF503AE */
void sub_FFF52DB6(char param_1)
{
 byte bVar1;
 int iVar2;
 undefined1 uVar3;
 iVar2 = sub_FFF52E6D();
 if (iVar2 == 0) {
  bVar1 = DAT_00088272;
  DAT_00088272 = bVar1 & 0x7f;
  bVar1 = DAT_000870f0;
  DAT_000870f0 = bVar1 & 0xfe;
  bVar1 = DAT_0008721e;
  DAT_0008721e = bVar1 & 0xfe;
  uVar3 = 0x11;
  if (param_1 == '\0') {
   uVar3 = 0x13;
  }
  DAT_00088273 = uVar3;
 }
 else if (param_1 == '\0') {
  DAT_0000eb5e._1_1_ = 1;
 }
 else {
  DAT_0000eb5e._0_1_ = 1;
 }
 return;
}

/* @@ 0xFFF52E06 sub_FFF52E06 | 80B | ghidra | callers(1): sub_FFF503AE */
void sub_FFF52E06(char param_1)
{
 byte bVar1;
 int iVar2;
 undefined1 uVar3;
 iVar2 = sub_FFF52E75();
 if (iVar2 == 0) {
  bVar1 = DAT_0008826a;
  DAT_0008826a = bVar1 & 0x7f;
  bVar1 = DAT_000870ec;
  DAT_000870ec = bVar1 & 0xfe;
  bVar1 = DAT_0008721d;
  DAT_0008721d = bVar1 & 0xef;
  uVar3 = 0x11;
  if (param_1 == '\0') {
   uVar3 = 0x13;
  }
  DAT_0008826b = uVar3;
 }
 else if (param_1 == '\0') {
  DAT_0000eb60._1_1_ = 1;
 }
 else {
  DAT_0000eb60._0_1_ = 1;
 }
 return;
}

/* @@ 0xFFF52E56 sub_FFF52E56 | 23B | ghidra | callers(0):  */
undefined4 sub_FFF52E56(int param_1)
{
 undefined4 uVar1;
 uVar1 = 0;
 if (((*(char *)(param_1 + 0x19) != '\0') && (*(int **)(param_1 + 0x14) != (int *)0x0)) &&
  (**(int **)(param_1 + 0x14) != 0)) {
  uVar1 = 1;
 }
 return uVar1;
}

/* @@ 0xFFF52E6D sub_FFF52E6D | 31B | ghidra | callers(3): sub_FFF50063, sub_FFF52DB6, sub_FFF52E75 */
undefined4 sub_FFF52E6D(void)
{
 undefined4 uVar1;
 uVar1 = sub_FFF52E56(0xeec);
 return uVar1;
}

/* @@ 0xFFF52E75 sub_FFF52E75 | 31B | ghidra | callers(2): sub_FFF50063, sub_FFF52E06 */
undefined4 sub_FFF52E75(void)
{
 undefined4 uVar1;
 uVar1 = sub_FFF52E56(0xf0c);
 return uVar1;
}

/* @@ 0xFFF52E7D sub_FFF52E7D | 130B | ghidra | callers(0):  */
void sub_FFF52E7D(undefined *param_1)
{
 byte bVar1;
 if (param_1 == &SCI5_BASE) {
  bVar1 = DAT_0008826c;
  if ((bVar1 & 0x38) != 0) {
   bVar1 = DAT_0008826c;
   DAT_0008826c = bVar1 & 199;
   do {
    bVar1 = DAT_0008826c;
   } while ((bVar1 & 0x38) != 0);
  }
 }
 else {
  bVar1 = DAT_00088274;
  if ((bVar1 & 0x38) != 0) {
   bVar1 = DAT_00088274;
   DAT_00088274 = bVar1 & 199;
   do {
    bVar1 = DAT_00088274;
   } while ((bVar1 & 0x38) != 0);
  }
 }
 return;
}

/* @@ 0xFFF52EFF sub_FFF52EFF | 28B | ghidra | callers(0):  */
void sub_FFF52EFF(int param_1,int param_2,int *param_3,uint param_4)
{
 *(undefined1 *)(param_2 + *param_3) = *(undefined1 *)(param_1 + 5);
 *param_3 = *param_3 + 1;
 if ((int)(param_4 & 0xff) <= *param_3) {
  *param_3 = 0;
 }
 return;
}

/* @@ 0xFFF52F1B sub_FFF52F1B | 144B | ghidra | callers(2): isr_vec_236, isr_vec_240 */
void sub_FFF52F1B(undefined *param_1,int param_2,int *param_3,char param_4,char *param_5,
        char *param_6)
{
 bool bVar1;
 byte bVar2;
 if (*param_5 != '\0') {
  *param_5 = '\0';
  param_1[3] = 0x11;
  return;
 }
 if (*param_6 != '\0') {
  *param_6 = '\0';
  param_1[3] = 0x13;
  return;
 }
 bVar1 = false;
 if (*param_3 == 0) {
  bVar1 = true;
 }
 else if (((param_4 == -3) && (*(char *)(param_2 + -1 + *param_3) == -3)) ||
     ((param_4 == '\0' && (*(char *)(param_2 + *param_3) == '\0')))) {
  bVar1 = true;
  *param_3 = 0;
 }
 else {
  param_1[3] = *(undefined1 *)(param_2 + *param_3);
  *param_3 = *param_3 + 1;
 }
 if (bVar1) {
  param_1[2] = param_1[2] & 0x7f;
  if (param_1 == &SCI5_BASE) {
   bVar2 = DAT_000870ec;
   DAT_000870ec = bVar2 & 0xfe;
   bVar2 = DAT_0008721d;
   DAT_0008721d = bVar2 & 0xef;
   return;
  }
  bVar2 = DAT_000870f0;
  DAT_000870f0 = bVar2 & 0xfe;
  bVar2 = DAT_0008721e;
  DAT_0008721e = bVar2 & 0xfe;
 }
 return;
}

/* @@ 0xFFF52FAB isr_vec_238 | 138B | ghidra | callers(2): ?, isr_vec_234 */
void isr_vec_238(void)
{
 sub_FFF52E7D(&SCI6_BASE);
 return;
}

/* @@ 0xFFF52FB3 isr_vec_239 | 50B | ghidra | callers(2): ?, isr_vec_235 */
void isr_vec_239(void)
{
 sub_FFF52EFF(0x88270,_DAT_00000eec,DAT_00000ef0,DAT_00000ef4 & 0xff);
 return;
}

/* @@ 0xFFF52FC9 isr_vec_240 | 38B | ghidra | callers(1): ? */
void isr_vec_240(void)
{
 sub_FFF52F1B(&SCI6_BASE,DAT_00000efc,DAT_00000f00,DAT_00000f04,(char *)&DAT_0000eb5e,
       (char *)((int)&DAT_0000eb5e + 1));
 return;
}

/* @@ 0xFFF52FEF isr_vec_234 | 138B | ghidra | callers(1): ? */
void isr_vec_234(void)
{
 sub_FFF52E7D(&SCI5_BASE);
 return;
}

/* @@ 0xFFF52FF7 isr_vec_235 | 50B | ghidra | callers(1): ? */
void isr_vec_235(void)
{
 sub_FFF52EFF(0x88268,_DAT_00000f0c,DAT_00000f10,DAT_00000f14 & 0xff);
 return;
}

/* @@ 0xFFF5300D isr_vec_236 | 38B | ghidra | callers(1): ? */
void isr_vec_236(void)
{
 sub_FFF52F1B(&SCI5_BASE,DAT_00000f1c,DAT_00000f20,DAT_00000f24,(char *)&DAT_0000eb60,
       (char *)((int)&DAT_0000eb60 + 1));
 return;
}

/* @@ 0xFFF53033 sub_FFF53033 | 19B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF53033(void)
{
 DAT_0000ebe7 = 0;
 DAT_0000ebea = DAT_0000ebea & 0x7f;
 return;
}

/* @@ 0xFFF53046 sub_FFF53046 | 50B | ghidra | callers(3): sub_FFF3C7F9, sub_FFF3C8E0, sub_FFF3C9A1 */
void sub_FFF53046(byte param_1,byte param_2,undefined1 param_3)
{
 DAT_0000eb62 = param_3;
 DAT_0000ebe7._0_1_ = param_1;
 DAT_0000ebe7._1_1_ = param_2;
 sub_FFF53500((uint)param_2);
 sub_FFF53473(0xeb63,DAT_0000ebe7._0_1_);
 sub_FFF533BF();
 DAT_0000ebea = DAT_0000ebea & 0x7f;
 return;
}

/* @@ 0xFFF53078 sub_FFF53078 | 19B | ghidra | callers(1): sub_FFF2B8AD */
void sub_FFF53078(short param_1)
{
 uint uVar1;
 uVar1 = sub_FFF534D8(param_1);
 sub_FFF53473(0xeb63,(byte)uVar1);
 sub_FFF533BF();
 return;
}

/* @@ 0xFFF5308B sub_FFF5308B | 15B | ghidra | callers(1): sub_FFF37194 */
undefined4 sub_FFF5308B(void)
{
 undefined4 uVar1;
 uVar1 = 0;
 if ((DAT_0000ebea & 0x80) == 0) {
  uVar1 = 10;
 }
 return uVar1;
}

/* @@ 0xFFF5309A sub_FFF5309A | 108B | ghidra | callers(0):  */
bool sub_FFF5309A(char param_1)
{
 char cVar1;
 bool bVar2;
 char local_18 [8];
 char local_10 [8];
 cVar1 = sub_FFF53198();
 if (param_1 == '+') {
  bVar2 = sub_FFF53106();
 }
 else {
  if (param_1 == 'R') {
   if ((cVar1 != '\0') && (sub_FFF4D508(local_18,(uint)DAT_0000ebe7._0_1_), local_18[0] != '/'))
   {
    return false;
   }
  }
  else if (param_1 == 'S') {
   if ((cVar1 != '\0') && (sub_FFF4D508(local_10,(uint)DAT_0000ebe7._0_1_), local_10[0] == '/'))
   {
    return false;
   }
  }
  else if ((param_1 == 'T') || (param_1 == 'U')) {
   return false;
  }
  bVar2 = true;
 }
 return bVar2;
}

/* @@ 0xFFF53106 sub_FFF53106 | 9B | ghidra | callers(1): sub_FFF37B54 */
bool sub_FFF53106(void)
{
 char cVar1;
 cVar1 = sub_FFF53198();
 return cVar1 != '\0';
}

/* @@ 0xFFF5310F sub_FFF5310F | 113B | ghidra | callers(1): sub_FFF38B74 */
void sub_FFF5310F(void)
{
 char cVar2;
 uint uVar1;
 cVar2 = sub_FFF531A1();
 if (cVar2 < 2) {
  uVar1 = 0xff;
 }
 else if ((int)(uint)DAT_00003420 < cVar2 + -1) {
  uVar1 = sub_FFF534D8(DAT_00003420 + 1);
  uVar1 = uVar1 - 1;
 }
 else {
  uVar1 = sub_FFF534D8(DAT_00003420 - 1);
 }
 if (DAT_0000eb62 == '\0') {
  sub_FFF4D466((uint)DAT_0000ebe7._0_1_);
  DAT_0000ebe7._1_1_ = sub_FFF4D3BE();
 }
 else {
  sub_FFF4D5AA((uint)DAT_0000ebe7._0_1_);
  DAT_0000ebe7._1_1_ = sub_FFF4D4AC();
 }
 if ((uVar1 & 0xff) == 0xff) {
  sub_FFF3BF6F();
 }
 else {
  DAT_0000ebe7._0_1_ = (byte)uVar1;
 }
 DAT_0000ebea = DAT_0000ebea | 0x80;
 return;
}

/* @@ 0xFFF53180 sub_FFF53180 | 24B | ghidra | callers(1): sub_FFF38BA6 */
void sub_FFF53180(void)
{
 if (DAT_0000eb62 == '\0') {
  sub_FFF4D470();
 }
 else {
  sub_FFF4D5B4();
 }
 sub_FFF3BF6F();
 return;
}

/* @@ 0xFFF53198 sub_FFF53198 | 9B | ghidra | callers(4): sub_FFF34425, sub_FFF344AC, sub_FFF37B54, sub_FFF53106 */
undefined1 sub_FFF53198(void)
{
 return DAT_0000eb62;
}

/* @@ 0xFFF531A1 sub_FFF531A1 | 14B | ghidra | callers(2): sub_FFF3B604, sub_FFF5310F */
char sub_FFF531A1(void)
{
 return (char)DAT_0000ebe7 - DAT_0000ebe9;
}

/* @@ 0xFFF531AF sub_FFF531AF | 10B | ghidra | callers(1): sub_FFF3B604 */
undefined1 sub_FFF531AF(void)
{
 return DAT_0000ebe7._0_1_;
}

/* @@ 0xFFF531B9 sub_FFF531B9 | 80B | ghidra | callers(1): sub_FFF31812 */
void sub_FFF531B9(void)
{
 undefined1 *puVar1;
 undefined1 *puVar2;
 int iVar3;
 undefined4 *puVar4;
 puVar1 = &DAT_00000904;
 puVar2 = &DAT_0000eb67;
 for (iVar3 = 0x40; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = puVar2 + 1;
 }
 puVar1 = &DAT_00000944;
 puVar2 = &DAT_0000eba7;
 for (iVar3 = 0x20; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = puVar2 + 1;
 }
 puVar1 = &DAT_00000978;
 puVar2 = &DAT_0000ebc7;
 for (iVar3 = 0x20; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = puVar2 + 1;
 }
 iVar3 = 4;
 puVar1 = &DAT_00000974;
 puVar4 = &DAT_00000964;
 do {
  *puVar4 = 0;
  *puVar1 = 1;
  iVar3 = iVar3 + -1;
  puVar1 = puVar1 + 1;
  puVar4 = puVar4 + 1;
 } while (iVar3 != 0);
 return;
}

/* @@ 0xFFF53209 sub_FFF53209 | 34B | ghidra | callers(1): sub_FFF51DE2 */
void sub_FFF53209(int param_1)
{
 uint uVar1;
 uVar1 = sub_FFF4D3C2((uint)DAT_0000ebe7._0_1_);
 if (uVar1 < 900) {
  sub_FFF58FDE(param_1);
 }
 return;
}

/* @@ 0xFFF5322B sub_FFF5322B | 13B | ghidra | callers(4): sub_FFF10F2B, sub_FFF344AC, sub_FFF38B74, sub_FFF38B8F */
bool sub_FFF5322B(void)
{
 return (DAT_0000ebea & 0x80) != 0;
}

/* @@ 0xFFF53238 sub_FFF53238 | 98B | ghidra | callers(1): sub_FFF28C7C */
void sub_FFF53238(void)
{
 int iVar1;
 char cVar2;
 if (((DAT_0000ebea & 0x80) != 0) && (iVar1 = sub_FFF53466(DAT_0000eb62), iVar1 == 0)) {
  cVar2 = sub_FFF10EC0();
  if (cVar2 == '\x05') {
   sub_FFF1104E();
  }
  DAT_0000ebea = DAT_0000ebea & 0x7f;
  if (DAT_000036a8 == ')') {
   sub_FFF3B604();
  }
  sub_FFF53500((uint)(byte)DAT_0000ebe7);
  sub_FFF53473(0xeb63,DAT_0000ebe7._0_1_);
  sub_FFF533BF();
  sub_FFF28759('\0');
  sub_FFF4DE08();
 }
 return;
}

/* @@ 0xFFF5329A sub_FFF5329A | 19B | ghidra | callers(2): sub_FFF38B22, sub_FFF38B4E */
bool sub_FFF5329A(void)
{
 int iVar1;
 iVar1 = sub_FFF4D48E((uint)DAT_0000ebe7._0_1_);
 return iVar1 == 0;
}

/* @@ 0xFFF532AD sub_FFF532AD | 137B | ghidra | callers(2): sub_FFF38B1C, sub_FFF38B22 */
undefined4 sub_FFF532AD(char param_1)
{
 bool bVar2;
 int iVar1;
 byte bVar3;
 undefined1 auStack_14 [7];
 char local_d;
 undefined1 auStack_c [7];
 char local_5;
 bVar2 = sub_FFF53F50();
 if (!bVar2) {
  if (param_1 != '\0') {
   sub_FFF10FAE(3,'\x01',0);
  }
  return 2;
 }
 sub_FFF4D508(auStack_14,(uint)DAT_0000ebe7._0_1_);
 iVar1 = sub_FFF4D4E8((uint)DAT_0000ebe7._0_1_);
 if (iVar1 == 2) {
  bVar3 = sub_FFF4D4CD((uint)DAT_0000ebe7._0_1_);
  if ((bVar3 < 200) && (sub_FFF5AE35(auStack_c,(uint)bVar3), local_d == local_5)) {
   if (param_1 == '\0') {
    return 2;
   }
   sub_FFF10FAE(2,'\x01',0);
   return 2;
  }
 }
 if (param_1 != '\0') {
  sub_FFF53BCF(auStack_14,6);
  sub_FFF373DE();
 }
 return 1;
}

/* @@ 0xFFF53336 sub_FFF53336 | 127B | ghidra | callers(2): sub_FFF38B48, sub_FFF38B4E */
undefined4 sub_FFF53336(char param_1)
{
 bool bVar3;
 int iVar1;
 byte bVar4;
 undefined1 *puVar2;
 undefined1 *puVar5;
 undefined1 auStack_1c [8];
 undefined1 auStack_14 [8];
 undefined1 auStack_c [7];
 undefined1 local_5;
 bVar3 = sub_FFF522D2();
 if (bVar3) {
  iVar1 = sub_FFF4D4E8((uint)DAT_0000ebe7._0_1_);
  if (iVar1 != 1) {
   if (param_1 != '\0') {
    sub_FFF4D508(auStack_1c,(uint)DAT_0000ebe7._0_1_);
    sub_FFF57AB7(auStack_14,auStack_1c);
    puVar2 = auStack_c;
    puVar5 = auStack_14;
    for (iVar1 = 8; iVar1 != 0; iVar1 = iVar1 + -1) {
     *puVar2 = *puVar5;
     puVar2 = puVar2 + 1;
     puVar5 = puVar5 + 1;
    }
    local_5 = 0x47;
    sub_FFF51217(auStack_14,auStack_c,(undefined *)0x0,9);
    sub_FFF373DE();
   }
   return 1;
  }
  if (param_1 == '\0') {
   return 2;
  }
  bVar4 = 2;
 }
 else {
  if (param_1 == '\0') {
   return 2;
  }
  bVar4 = 3;
 }
 sub_FFF10FAE(bVar4,'\x01',0);
 return 2;
}

/* @@ 0xFFF533B5 sub_FFF533B5 | 10B | ghidra | callers(2): sub_FFF50D34, sub_FFF537EE */
void sub_FFF533B5(void)
{
 DAT_0000ebea = DAT_0000ebea | 0x80;
 return;
}

/* @@ 0xFFF533BF sub_FFF533BF | 167B | ghidra | callers(3): sub_FFF53046, sub_FFF53078, sub_FFF53238 */
void sub_FFF533BF(void)
{
 byte bVar1;
 ushort *puVar2;
 undefined1 *puVar3;
 undefined1 *puVar4;
 undefined1 *puVar5;
 byte *pbVar6;
 int iVar7;
 pbVar6 = &DAT_0000eb63;
 iVar7 = 4;
 if (DAT_0000eb62 == '\0') {
  puVar4 = &DAT_0000eb67;
  puVar5 = &DAT_0000ebc7;
  puVar3 = &DAT_0000eba7;
  do {
   if (*pbVar6 == 0xff) break;
   sub_FFF4D43C(puVar3,(uint)*pbVar6);
   sub_FFF4D3E5(puVar4,(uint)*pbVar6);
   bVar1 = *pbVar6;
   pbVar6 = pbVar6 + 1;
   sub_FFF4D411(puVar5,(uint)bVar1);
   puVar3 = puVar3 + 8;
   puVar5 = puVar5 + 8;
   puVar4 = puVar4 + 0x10;
   iVar7 = iVar7 + -1;
  } while (iVar7 != 0);
 }
 else {
  puVar5 = &DAT_0000eb67;
  puVar3 = &DAT_0000ebc7;
  puVar4 = &DAT_0000eba7;
  do {
   if (*pbVar6 == 0xff) break;
   sub_FFF4D576(puVar4,(uint)*pbVar6);
   sub_FFF4D50E(puVar5,(uint)*pbVar6);
   bVar1 = *pbVar6;
   pbVar6 = pbVar6 + 1;
   sub_FFF4D54B(puVar3,(uint)bVar1);
   puVar4 = puVar4 + 8;
   puVar3 = puVar3 + 8;
   puVar5 = puVar5 + 0x10;
   iVar7 = iVar7 + -1;
  } while (iVar7 != 0);
 }
 iVar7 = 4;
 pbVar6 = &DAT_0000eb63;
 puVar2 = &DAT_000008fc;
 do {
  bVar1 = *pbVar6;
  pbVar6 = pbVar6 + 1;
  *puVar2 = (ushort)bVar1;
  iVar7 = iVar7 + -1;
  puVar2 = puVar2 + 1;
 } while (iVar7 != 0);
 return;
}

/* @@ 0xFFF53466 sub_FFF53466 | 13B | ghidra | callers(1): sub_FFF53238 */
undefined4 sub_FFF53466(char param_1)
{
 undefined4 uVar1;
 if (param_1 == '\0') {
  uVar1 = sub_FFF4D381();
  return uVar1;
 }
 uVar1 = sub_FFF4D474();
 return uVar1;
}

/* @@ 0xFFF53473 sub_FFF53473 | 65B | ghidra | callers(3): sub_FFF53046, sub_FFF53078, sub_FFF53238 */
void sub_FFF53473(int param_1,byte param_2)
{
 uint uVar1;
 uint uVar2;
 uint uVar3;
 uint uVar4;
 uVar3 = 0;
 do {
  uVar2 = 0;
  uVar4 = 0;
  do {
   uVar1 = uVar3 & 0xffff;
   if (uVar1 < (byte)DAT_0000ebe7) {
    uVar3 = sub_FFF53526(uVar3 & 0xff);
    if (uVar3 != 0) {
     *(char *)(param_1 + uVar2) = (char)uVar1;
     goto LAB_fff5349f;
    }
   }
   else {
    *(undefined1 *)(param_1 + uVar2) = 0xff;
LAB_fff5349f:
    uVar2 = uVar2 + 1 & 0xff;
    uVar4 = uVar2;
   }
   uVar3 = uVar1 + 1;
  } while (uVar4 < 4);
  uVar3 = uVar3 & 0xffff;
  if (param_2 < uVar3) {
   return;
  }
 } while( true );
}

/* @@ 0xFFF534B4 sub_FFF534B4 | 36B | ghidra | callers(1): sub_FFF3B604 */
short sub_FFF534B4(byte param_1)
{
 uint uVar1;
 short sVar2;
 bool bVar3;
 sVar2 = 0;
 do {
  uVar1 = sub_FFF53526((uint)param_1);
  if (uVar1 != 0) {
   sVar2 = sVar2 + 1;
  }
  bVar3 = param_1 != 0;
  param_1 = param_1 - 1;
 } while (bVar3);
 if (sVar2 == 0) {
  sVar2 = 0;
 }
 else {
  sVar2 = sVar2 + -1;
 }
 return sVar2;
}

/* @@ 0xFFF534D8 sub_FFF534D8 | 40B | ghidra | callers(2): sub_FFF53078, sub_FFF5310F */
uint sub_FFF534D8(short param_1)
{
 uint uVar1;
 short sVar2;
 uint uVar3;
 uVar3 = 0;
 sVar2 = param_1 + 1;
 do {
  uVar1 = sub_FFF53526(uVar3);
  if (uVar1 != 0) {
   sVar2 = sVar2 + -1;
  }
  uVar3 = uVar3 + 1 & 0xff;
 } while ((sVar2 != 0) && (uVar3 != 0));
 if (uVar3 == 0) {
  uVar3 = 0;
 }
 else {
  uVar3 = uVar3 - 1;
 }
 return uVar3 & 0xff;
}

/* @@ 0xFFF53500 sub_FFF53500 | 38B | ghidra | callers(2): sub_FFF53046, sub_FFF53238 */
void sub_FFF53500(uint param_1)
{
 uint uVar1;
 char cVar2;
 uint uVar3;
 cVar2 = '\0';
 for (uVar3 = 0; (int)uVar3 < (int)(param_1 & 0xff); uVar3 = uVar3 + 1) {
  uVar1 = sub_FFF53526(uVar3);
  if (uVar1 == 0) {
   cVar2 = cVar2 + '\x01';
  }
 }
 DAT_0000ebe9 = cVar2;
 return;
}

/* @@ 0xFFF53526 sub_FFF53526 | 31B | ghidra | callers(4): sub_FFF53473, sub_FFF534B4, sub_FFF534D8, sub_FFF53500 */
uint sub_FFF53526(uint param_1)
{
 uint uVar1;
 if (DAT_0000eb62 == '\0') {
  uVar1 = sub_FFF4D399(param_1 & 0xff);
 }
 else {
  uVar1 = (uint)((param_1 & 0xff) < (uint)(byte)DAT_0000ebe7);
 }
 return uVar1;
}

/* @@ 0xFFF53545 sub_FFF53545 | 10B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF53545(void)
{
 DAT_0000ebeb = 0;
 return;
}

/* @@ 0xFFF5354F sub_FFF5354F | 10B | ghidra | callers(1): sub_FFF4E93D */
void sub_FFF5354F(void)
{
 DAT_0000ebeb = 1;
 return;
}

/* @@ 0xFFF53559 sub_FFF53559 | 50B | ghidra | callers(1): sub_FFF28C7C */
void sub_FFF53559(void)
{
 char cVar2;
 int iVar1;
 if (((DAT_0000ebeb != '\0') && (cVar2 = sub_FFF57C7C(3), cVar2 == '\0')) &&
  (iVar1 = sub_FFF4D381(), iVar1 == 0)) {
  sub_FFF5842A();
  sub_FFF445EC(0);
  DAT_0000ebeb = '\0';
 }
 return;
}

/* @@ 0xFFF5358B sub_FFF5358B | 50B | ghidra | callers(1): sub_FFF37194 */
void sub_FFF5358B(void)
{
 if (((DAT_0000c0d9 == 0x8a) || (DAT_0000c0d9 == 0x9b)) || (DAT_0000c0d9 == 0x9f)) {
  DAT_0000ebe7._0_1_ = (&DAT_0000eb63)[DAT_00003420 & 3];
 }
 return;
}

/* @@ 0xFFF535BD sub_FFF535BD | 4B | ghidra | callers(1): sub_FFF1C774 */
void sub_FFF535BD(void)
{
 sub_FFF5ACDF();
 return;
}

/* @@ 0xFFF535C1 sub_FFF535C1 | 14B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF535C1(void)
{
 sub_FFF5ACEE();
 DAT_0000f1e5 = 0;
 return;
}

/* @@ 0xFFF535CF sub_FFF535CF | 78B | ghidra | callers(3): sub_FFF3B566, sub_FFF3B75A, sub_FFF3B8FC */
void sub_FFF535CF(uint param_1,char param_2,undefined1 param_3)
{
 int iVar1;
 uint uVar2;
 uVar2 = param_1 & 0xff;
 if (DAT_0000ebec <= uVar2) {
  uVar2 = 0;
 }
 DAT_0000f1e0 = param_3;
 if (param_2 != '\0') {
  while (iVar1 = sub_FFF5AEE3(uVar2), iVar1 != 0) {
   uVar2 = uVar2 + 1 & 0xff;
   if (DAT_0000ebec <= uVar2) {
    uVar2 = 0;
   }
  }
 }
 DAT_0000f17f = (byte)uVar2;
 DAT_0000f1e1 = param_2;
 sub_FFF5AF1B();
 sub_FFF54024(0xf1c0,DAT_0000f17f);
 sub_FFF53FC6();
 return;
}

/* @@ 0xFFF5361D sub_FFF5361D | 19B | ghidra | callers(1): sub_FFF2B8AD */
void sub_FFF5361D(char param_1)
{
 uint uVar1;
 uVar1 = sub_FFF5409D(param_1);
 sub_FFF54024(0xf1c0,(byte)uVar1);
 sub_FFF53FC6();
 return;
}

/* @@ 0xFFF53630 sub_FFF53630 | 10B | ghidra | callers(2): sub_FFF3BF6F, sub_FFF537EE */
void sub_FFF53630(void)
{
 DAT_0000f1e5 = 0;
 return;
}

/* @@ 0xFFF5363A sub_FFF5363A | 30B | ghidra | callers(0):  */
undefined4 sub_FFF5363A(undefined1 *param_1)
{
 bool bVar1;
 bVar1 = sub_FFF53CC9();
 if (bVar1) {
  *param_1 = 2;
 }
 else {
  sub_FFF537EE();
  *param_1 = 3;
  sub_FFF3BF6F();
 }
 return 2;
}

/* @@ 0xFFF53658 sub_FFF53658 | 30B | ghidra | callers(0):  */
undefined4 sub_FFF53658(undefined1 *param_1)
{
 bool bVar1;
 bVar1 = sub_FFF53CC9();
 if (bVar1) {
  *param_1 = 2;
 }
 else {
  sub_FFF53710();
  *param_1 = 3;
  sub_FFF3BF6F();
 }
 return 2;
}

/* @@ 0xFFF53676 sub_FFF53676 | 57B | ghidra | callers(2): sub_FFF345A5, sub_FFF3893F */
bool sub_FFF53676(void)
{
 bool bVar1;
 bVar1 = sub_FFF53CC9();
 if (bVar1) {
  DAT_00008d61 = 0xd;
 }
 else {
  sub_FFF4F744(&DAT_0000f1c6);
  DAT_0000f1e5 = 2;
  DAT_00008d61 = 0;
 }
 return bVar1;
}

/* @@ 0xFFF536AF sub_FFF536AF | 97B | ghidra | callers(1): sub_FFF53DB9 */
void sub_FFF536AF(char *param_1)
{
 char cVar1;
 byte bVar2;
 cVar1 = *param_1;
 if (DAT_00008d61 == '^') {
  if ((cVar1 != '\x03') &&
   ((cVar1 != '\x01' || (*(ushort *)(param_1 + 2) != (ushort)DAT_0000f17f)))) {
   sub_FFF10FAE(2,'\x01',0);
   goto LAB_fff53704;
  }
  sub_FFF10F6D(10,sub_FFF53658,0,0);
 }
 else {
  if ((cVar1 != '\x03') &&
   ((cVar1 != '\x01' || (*(ushort *)(param_1 + 2) != (ushort)DAT_0000f17f)))) {
   DAT_00008d61 = '\x02';
LAB_fff53704:
   bVar2 = 2;
   goto LAB_fff5370c;
  }
  DAT_00008d61 = '\n';
 }
 bVar2 = 1;
LAB_fff5370c:
 sub_FFF05BD0(bVar2);
 return;
}

/* @@ 0xFFF53710 sub_FFF53710 | 82B | ghidra | callers(1): sub_FFF53658 */
undefined4 sub_FFF53710(void)
{
 int iVar1;
 sub_FFF53F5F();
 sub_FFF5AF5B();
 sub_FFF5AF1B();
 sub_FFF54024(0xf1c0,DAT_0000f17f);
 sub_FFF53FC6();
 sub_FFF4D2AB(DAT_0000f17f,DAT_0000f17f);
 sub_FFF4D2B3(&DAT_0000f1c6,(ushort)DAT_0000f17f,'\x02');
 iVar1 = sub_FFF5AEB1((uint)(byte)(&DAT_0000cf44)[DAT_0000f17f]);
 if (iVar1 == 0) {
  sub_FFF3BF6F();
 }
 return 2;
}

/* @@ 0xFFF53762 sub_FFF53762 | 75B | ghidra | callers(2): sub_FFF34566, sub_FFF3891B */
undefined4 sub_FFF53762(void)
{
 bool bVar1;
 bVar1 = sub_FFF53F50();
 if (bVar1) {
  bVar1 = sub_FFF53CC9();
  if (!bVar1) {
   sub_FFF4F744(&DAT_0000f1c6);
   DAT_00008d61 = 0;
   DAT_0000f1e5 = 1;
   return 0;
  }
  DAT_00008d61 = 0xd;
 }
 else {
  DAT_00008d61 = 3;
 }
 return 1;
}

/* @@ 0xFFF537AD sub_FFF537AD | 65B | ghidra | callers(1): sub_FFF53DB9 */
void sub_FFF537AD(char *param_1)
{
 byte bVar1;
 if (DAT_00008d61 == '^') {
  if (*param_1 == '\x03') {
   sub_FFF10F6D(9,sub_FFF5363A,0,0);
   goto LAB_fff537e2;
  }
  sub_FFF10FAE(2,'\x01',0);
 }
 else {
  if (*param_1 == '\x03') {
   DAT_00008d61 = '\t';
LAB_fff537e2:
   bVar1 = 1;
   goto LAB_fff537ea;
  }
  DAT_00008d61 = '\x02';
 }
 bVar1 = 2;
LAB_fff537ea:
 sub_FFF05BD0(bVar1);
 return;
}

/* @@ 0xFFF537EE sub_FFF537EE | 350B | ghidra | callers(1): sub_FFF5363A */
undefined4 sub_FFF537EE(void)
{
 uint uVar1;
 bool bVar3;
 int iVar2;
 undefined1 *puVar4;
 undefined1 *puVar5;
 char *pcVar6;
 byte bVar7;
 uint uVar8;
 char cVar9;
 pcVar6 = &DAT_0000f165;
 uVar8 = 0;
 if (DAT_0000ebec != '\0') {
  DAT_0000f17f = DAT_0000f17f + 1;
 }
 uVar1 = (uint)DAT_0000f17f;
 if (uVar1 + 1 < 200) {
  puVar4 = &DAT_0000cf44 + uVar1;
  puVar5 = &DAT_0000cf45 + uVar1;
  iVar2 = 200 - (uVar1 + 1);
  if (puVar4 < puVar5) {
   puVar5 = puVar5 + iVar2;
   puVar4 = puVar4 + iVar2;
   while( true ) {
    puVar4 = puVar4 + -1;
    puVar5 = puVar5 + -1;
    if (iVar2 == 0) break;
    *puVar5 = *puVar4;
    iVar2 = iVar2 + -1;
   }
  }
  else {
   for (; iVar2 != 0; iVar2 = iVar2 + -1) {
    *puVar5 = *puVar4;
    puVar5 = puVar5 + 1;
    puVar4 = puVar4 + 1;
   }
  }
 }
 bVar7 = 0;
 do {
  if (*pcVar6 != '\0') {
   uVar8 = 0;
   do {
    cVar9 = (char)uVar8;
    bVar3 = sub_FFF1AA89((int)pcVar6,uVar8);
    if (bVar3) goto LAB_fff53870;
    uVar8 = uVar8 + 1 & 0xff;
   } while (uVar8 < 8);
  }
  cVar9 = (char)uVar8;
  bVar7 = bVar7 + 1;
  pcVar6 = pcVar6 + 1;
 } while (bVar7 < 0x19);
LAB_fff53870:
 (&DAT_0000cf44)[DAT_0000f17f] = bVar7 * '\b' + cVar9;
 sub_FFF53F5F();
 sub_FFF1AAA0(0xf165,(uint)(byte)(&DAT_0000cf44)[DAT_0000f17f],0);
 sub_FFF5AF5B();
 sub_FFF5AF1B();
 sub_FFF54024(0xf1c0,DAT_0000f17f);
 sub_FFF53FC6();
 sub_FFF4D2AB(0xff,DAT_0000f17f);
 sub_FFF4D2B3(&DAT_0000f1c6,(ushort)DAT_0000f17f,'\x02');
 if (DAT_0000f1e0 == '\x03') {
  sub_FFF53630();
  sub_FFF4F836();
  DAT_0000d665 = DAT_0000d665 | 0xf0;
  DAT_0000d61d = 0xff;
  DAT_0000d62f = 0xff;
  DAT_0000d641 = 0xff;
  DAT_0000d653 = 0xff;
 }
 else if (DAT_0000f1e0 == '\x04') {
  sub_FFF53630();
 }
 else if (DAT_0000f1e0 == '\x05') {
  sub_FFF53630();
  sub_FFF4F7D5();
  sub_FFF5683D();
 }
 else if (DAT_0000f1e0 == '\x06') {
  sub_FFF53630();
  sub_FFF4F916();
  sub_FFF533B5();
 }
 else {
  iVar2 = sub_FFF5AEB1((uint)(byte)(&DAT_0000cf44)[DAT_0000f17f]);
  if (iVar2 == 0) {
   sub_FFF3BF6F();
  }
 }
 return 3;
}

/* @@ 0xFFF5394C sub_FFF5394C | 12B | ghidra | callers(3): sub_FFF53958, sub_FFF53A1D, sub_FFF53F5F */
void sub_FFF5394C(void)
{
 sub_FFF4F916();
 sub_FFF4F8EB();
 sub_FFF4F869();
 return;
}

/* @@ 0xFFF53958 sub_FFF53958 | 197B | ghidra | callers(1): sub_FFF388C9 */
void sub_FFF53958(void)
{
 uint uVar1;
 undefined1 *puVar2;
 int iVar3;
 undefined1 *puVar4;
 uint uVar5;
 char cVar6;
 uVar1 = (uint)DAT_0000f17f;
 sub_FFF1AAA0(0xf165,(uint)(byte)(&DAT_0000cf44)[DAT_0000f17f],1);
 uVar5 = (uint)DAT_0000f17f;
 if (uVar5 + 1 < 200) {
  puVar4 = &DAT_0000cf44 + uVar5;
  puVar2 = &DAT_0000cf45 + uVar5;
  iVar3 = 200 - (uVar5 + 1);
  if (puVar2 < puVar4) {
   puVar4 = puVar4 + iVar3;
   puVar2 = puVar2 + iVar3;
   while( true ) {
    puVar2 = puVar2 + -1;
    puVar4 = puVar4 + -1;
    if (iVar3 == 0) break;
    *puVar4 = *puVar2;
    iVar3 = iVar3 + -1;
   }
  }
  else {
   for (; iVar3 != 0; iVar3 = iVar3 + -1) {
    *puVar4 = *puVar2;
    puVar4 = puVar4 + 1;
    puVar2 = puVar2 + 1;
   }
  }
 }
 uVar5 = 199;
 for (cVar6 = '\x01'; cVar6 != '\0'; cVar6 = cVar6 + -1) {
  (&DAT_0000cf44)[uVar5 & 0xff] = 0xff;
  uVar5 = (uVar5 & 0xff) - 1;
 }
 uVar5 = (uint)DAT_0000f17f;
 if ((&DAT_0000cf44)[uVar5] == -1) {
  uVar5 = uVar5 - 1;
  DAT_0000f17f = (byte)uVar5;
 }
 if (199 < (uVar5 & 0xff)) {
  DAT_0000f17f = 0;
 }
 if (DAT_0000c0d9 == 0x96) {
  sub_FFF3BF6F();
 }
 sub_FFF5AF5B();
 sub_FFF5AF1B();
 sub_FFF3B912();
 sub_FFF54024(0xf1c0,DAT_0000f17f);
 sub_FFF53FC6();
 sub_FFF5394C();
 sub_FFF4D2A5(uVar1);
 return;
}

/* @@ 0xFFF53A1D sub_FFF53A1D | 139B | ghidra | callers(1): sub_FFF53AA8 */
uint sub_FFF53A1D(byte param_1,byte param_2)
{
 undefined1 uVar1;
 undefined1 *puVar2;
 undefined1 *puVar3;
 int iVar4;
 undefined1 *puVar5;
 uint uVar6;
 uint uVar7;
 uVar7 = (uint)param_1;
 uVar6 = (uint)(byte)((DAT_0000ebec < param_2) * DAT_0000ebec + (DAT_0000ebec >= param_2) * param_2
           );
 uVar1 = (&DAT_0000cf44)[uVar7];
 if (uVar7 != uVar6) {
  if (uVar6 < uVar7) {
   puVar5 = &DAT_0000cf44 + uVar6;
   puVar2 = &DAT_0000cf45 + uVar6;
   iVar4 = uVar7 - uVar6;
   if (puVar5 < puVar2) {
    puVar2 = puVar2 + iVar4;
    puVar3 = puVar5 + iVar4;
    while( true ) {
     puVar3 = puVar3 + -1;
     puVar2 = puVar2 + -1;
     if (iVar4 == 0) break;
     *puVar2 = *puVar3;
     iVar4 = iVar4 + -1;
    }
   }
   else {
    puVar3 = puVar5;
    for (; iVar4 != 0; iVar4 = iVar4 + -1) {
     *puVar2 = *puVar3;
     puVar2 = puVar2 + 1;
     puVar3 = puVar3 + 1;
    }
   }
   *puVar5 = uVar1;
  }
  else {
   puVar2 = &DAT_0000cf44 + uVar7;
   puVar5 = &DAT_0000cf45 + uVar7;
   iVar4 = (uVar6 - uVar7) + -1;
   if (puVar5 < puVar2) {
    puVar2 = puVar2 + iVar4;
    puVar5 = puVar5 + iVar4;
    while( true ) {
     puVar5 = puVar5 + -1;
     puVar2 = puVar2 + -1;
     if (iVar4 == 0) break;
     *puVar2 = *puVar5;
     iVar4 = iVar4 + -1;
    }
   }
   else {
    for (; iVar4 != 0; iVar4 = iVar4 + -1) {
     *puVar2 = *puVar5;
     puVar2 = puVar2 + 1;
     puVar5 = puVar5 + 1;
    }
   }
   uVar6 = uVar6 - 1 & 0xff;
   (&DAT_0000cf44)[uVar6] = uVar1;
  }
  sub_FFF5394C();
  sub_FFF4D2AB(param_1,(byte)uVar6);
  uVar7 = uVar6;
 }
 return uVar7;
}

