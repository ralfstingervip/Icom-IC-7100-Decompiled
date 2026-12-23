/* @@ 0xFFF53AA8 sub_FFF53AA8 | 38B | ghidra | callers(2): sub_FFF347FE, sub_FFF34818 */
void sub_FFF53AA8(void)
{
 uint uVar1;
 uVar1 = sub_FFF53A1D(DAT_0000f1c4,DAT_0000f17f);
 DAT_0000f17f = (byte)uVar1;
 sub_FFF5AF1B();
 sub_FFF54024(0xf1c0,DAT_0000f17f);
 sub_FFF53FC6();
 return;
}

/* @@ 0xFFF53ACE sub_FFF53ACE | 137B | ghidra | callers(0):  */
bool sub_FFF53ACE(undefined1 param_1)
{
 byte bVar1;
 byte bVar2;
 int iVar3;
 byte *pbVar4;
 iVar3 = sub_FFF53E4D();
 pbVar4 = &DAT_fff8d382 + iVar3 * 2;
 switch(param_1) {
 case 0x3f:
  bVar1 = *pbVar4 & 0x80;
  goto LAB_fff53b4d;
 case 0x40:
  bVar1 = *pbVar4 & 0x40;
  break;
 case 0x41:
  bVar1 = *pbVar4 & 0x20;
  bVar2 = DAT_0000f1e0;
  if (DAT_0000ebec == '\0') {
   return true;
  }
  goto joined_r0xfff53b44;
 case 0x42:
  bVar1 = *pbVar4 & 0x10;
  break;
 case 0x43:
  bVar1 = *pbVar4 & 8;
  bVar2 = DAT_0000f1df & 0x80;
joined_r0xfff53b44:
  if (bVar2 == 0) {
   return bVar1 != 0;
  }
  return true;
 case 0x44:
  bVar1 = *pbVar4 & 4;
LAB_fff53b4d:
  return bVar1 != 0;
 default:
  goto LAB_fff53b52;
 }
 if (DAT_0000ebec != '\0') {
  return bVar1 != 0;
 }
LAB_fff53b52:
 return true;
}

/* @@ 0xFFF53B57 sub_FFF53B57 | 16B | ghidra | callers(1): sub_FFF53B67 */
byte sub_FFF53B57(uint param_1)
{
 return (&DAT_fff8d382)[(param_1 & 0xff) * 2] | 3;
}

/* @@ 0xFFF53B67 sub_FFF53B67 | 21B | ghidra | callers(1): sub_FFF37194 */
undefined4 sub_FFF53B67(void)
{
 uint uVar1;
 byte bVar2;
 undefined4 uVar3;
 uVar1 = sub_FFF53E4D();
 bVar2 = sub_FFF53B57(uVar1);
 uVar3 = 0;
 if (bVar2 != 0xff) {
  uVar3 = 7;
 }
 return uVar3;
}

/* @@ 0xFFF53B7C sub_FFF53B7C | 83B | ghidra | callers(2): sub_FFF3883B, sub_FFF38850 */
undefined4 sub_FFF53B7C(char param_1)
{
 bool bVar2;
 undefined1 *puVar1;
 int iVar3;
 bVar2 = sub_FFF53F50();
 if (!bVar2) {
  if (param_1 != '\0') {
   sub_FFF10FAE(3,'\x01',0);
  }
  return 1;
 }
 if (param_1 != '\0') {
  puVar1 = &DAT_0000f1c6;
  for (iVar3 = 8; iVar3 != 0; iVar3 = iVar3 + -1) {
   *puVar1 = 0x20;
   puVar1 = puVar1 + 1;
  }
  puVar1 = &DAT_0000f1ce;
  for (iVar3 = 0x10; iVar3 != 0; iVar3 = iVar3 + -1) {
   *puVar1 = 0x20;
   puVar1 = puVar1 + 1;
  }
  DAT_0000f1df = DAT_0000f1df | 0x80;
  DAT_0000f1de = 0;
 }
 return 0;
}

/* @@ 0xFFF53BCF sub_FFF53BCF | 77B | ghidra | callers(4): sub_FFF4BB9C, sub_FFF4C53A, sub_FFF532AD, sub_FFF569C3 */
void sub_FFF53BCF(undefined1 *param_1,undefined1 param_2)
{
 undefined1 *puVar1;
 int iVar2;
 if (DAT_0000ebec == '\0') {
  DAT_0000f17f = '\0';
 }
 else {
  DAT_0000f17f = DAT_0000ebec + -1;
 }
 puVar1 = &DAT_0000f1c6;
 DAT_0000f1e0 = param_2;
 for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = *param_1;
  puVar1 = puVar1 + 1;
  param_1 = param_1 + 1;
 }
 puVar1 = &DAT_0000f1ce;
 for (iVar2 = 0x10; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 DAT_0000f1df = DAT_0000f1df | 0x80;
 DAT_0000f1de = 1;
 sub_FFF3C0ED(0xa8);
 return;
}

/* @@ 0xFFF53C1C sub_FFF53C1C | 94B | ghidra | callers(1): sub_FFF3886E */
bool sub_FFF53C1C(void)
{
 bool bVar1;
 sub_FFF57B6D(&DAT_0000f1c6,&DAT_0000ebed + (uint)(byte)(&DAT_0000cf44)[DAT_0000f17f] * 7);
 bVar1 = sub_FFF175AE((uint)(&DAT_00018e4f + (uint)(byte)(&DAT_0000cf44)[DAT_0000f17f] * 0x10),
           &DAT_0000f1ce,0x10);
 DAT_0000f1df = DAT_0000f1df & 0x7f;
 DAT_0000f1de = 0;
 return bVar1;
}

/* @@ 0xFFF53C7A sub_FFF53C7A | 79B | ghidra | callers(1): sub_FFF3B965 */
bool sub_FFF53C7A(void)
{
 bool bVar1;
 sub_FFF57B6D(&DAT_0000f1c6,&DAT_0000ebed + (uint)(byte)(&DAT_0000cf44)[DAT_0000f17f] * 7);
 bVar1 = sub_FFF175AE((uint)(&DAT_00018e4f + (uint)(byte)(&DAT_0000cf44)[DAT_0000f17f] * 0x10),
           &DAT_0000f1ce,0x10);
 return bVar1;
}

/* @@ 0xFFF53CC9 sub_FFF53CC9 | 24B | ghidra | callers(4): sub_FFF5363A, sub_FFF53658, sub_FFF53676, sub_FFF53762 | strings:          */
bool sub_FFF53CC9(void)
{
 int iVar1;
 iVar1 = sub_FFF7B5FB(&DAT_0000f1c6,"        ",8);
 return iVar1 == 0;
}

/* @@ 0xFFF53CE1 sub_FFF53CE1 | 24B | ghidra | callers(1): sub_FFF3B86F */
bool sub_FFF53CE1(void)
{
 bool bVar1;
 DAT_0000f1c4 = DAT_0000f17f;
 sub_FFF53FC6();
 sub_FFF14587('\x01');
 bVar1 = sub_FFF4C9CA('\0');
 return bVar1;
}

/* @@ 0xFFF53CF9 sub_FFF53CF9 | 168B | ghidra | callers(1): sub_FFF1E125 | strings:         ;                  */
undefined4 sub_FFF53CF9(void)
{
 uint uVar1;
 int iVar2;
 char acStack_10 [8];
 uVar1 = (uint)DAT_0000f17f;
 if ((DAT_0000f1df & 0x80) == 0) {
  sub_FFF57B6D(acStack_10,&DAT_0000ebed + (uint)(byte)(&DAT_0000cf44)[DAT_0000f17f] * 7);
  iVar2 = sub_FFF7B5FB(&DAT_0000f1c6,acStack_10,8);
  if (iVar2 != 0) {
   return 1;
  }
  iVar2 = sub_FFF7B5FB(&DAT_0000f1ce,&DAT_0000f180 + (uVar1 % 4) * 0x10,0x10);
 }
 else {
  iVar2 = sub_FFF7B5FB(&DAT_0000f1c6,"        ",8);
  if (iVar2 != 0) {
   return 1;
  }
  iVar2 = sub_FFF7B5FB(&DAT_0000f1ce,"                ",0x10);
 }
 if (iVar2 == 0) {
  return 0;
 }
 return 1;
}

/* @@ 0xFFF53DA1 sub_FFF53DA1 | 14B | ghidra | callers(1): sub_FFF4DDEF */
bool sub_FFF53DA1(void)
{
 return DAT_0000f1e5 != '\0';
}

/* @@ 0xFFF53DAF sub_FFF53DAF | 10B | ghidra | callers(2): sub_FFF3887C, sub_FFF388E9 */
void sub_FFF53DAF(void)
{
 sub_FFF10FAE(0xe,'\x01',0);
 return;
}

/* @@ 0xFFF53DB9 sub_FFF53DB9 | 61B | ghidra | callers(1): sub_FFF28C7C */
void sub_FFF53DB9(void)
{
 undefined4 uVar1;
 undefined4 local_8;
 if ((DAT_0000c0d9 == 0xa8) && (DAT_0000f1e5 != '\0')) {
  uVar1 = sub_FFF4F975();
  local_8._0_1_ = (char)((uint)uVar1 >> 0x18);
  if (local_8._0_1_ != '\0') {
   local_8 = uVar1;
   if (DAT_0000f1e5 == '\x01') {
    sub_FFF537AD((char *)&local_8);
   }
   else {
    sub_FFF536AF((char *)&local_8);
   }
   DAT_0000f1e5 = '\0';
  }
 }
 return;
}

/* @@ 0xFFF53DF6 sub_FFF53DF6 | 87B | ghidra | callers(1): sub_FFF31819 */
void sub_FFF53DF6(void)
{
 undefined1 *puVar1;
 undefined1 *puVar2;
 int iVar3;
 int iVar4;
 byte *pbVar5;
 puVar1 = &DAT_00000904;
 puVar2 = &DAT_0000f180;
 for (iVar3 = 0x40; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = puVar2 + 1;
 }
 iVar3 = 4;
 pbVar5 = &DAT_0000f1c0;
 puVar1 = &DAT_00000944;
 do {
  if (*pbVar5 == 0xff) {
   puVar2 = puVar1;
   for (iVar4 = 8; iVar4 != 0; iVar4 = iVar4 + -1) {
    *puVar2 = 0x20;
    puVar2 = puVar2 + 1;
   }
  }
  else {
   sub_FFF57B6D(puVar1,&DAT_0000ebed + (uint)(byte)(&DAT_0000cf44)[*pbVar5] * 7);
  }
  puVar1 = puVar1 + 8;
  pbVar5 = pbVar5 + 1;
  iVar3 = iVar3 + -1;
 } while (iVar3 != 0);
 return;
}

/* @@ 0xFFF53E4D sub_FFF53E4D | 8B | ghidra | callers(2): sub_FFF37B27, sub_FFF53B67 */
undefined4 sub_FFF53E4D(void)
{
 undefined4 uVar1;
 if (((DAT_0000c0d9 == 0x88) || (DAT_0000c0d9 == 0x99)) || (DAT_0000c0d9 == 0xa7)) {
  uVar1 = 1;
 }
 else if (DAT_0000c0d9 == 0xa3) {
  uVar1 = 2;
 }
 else if (DAT_0000c0d9 == 0x96) {
  uVar1 = 3;
 }
 else if (DAT_0000c0d9 == 0xa8) {
  uVar1 = 4;
 }
 else if (DAT_0000c0d9 == 0xac) {
  uVar1 = 5;
 }
 else if (DAT_0000c0d9 == 0xad) {
  uVar1 = 6;
 }
 else {
  uVar1 = 0;
 }
 return uVar1;
}

/* @@ 0xFFF53E55 sub_FFF53E55 | 68B | ghidra | callers(1): sub_FFF3BF6F */
undefined4 sub_FFF53E55(short param_1)
{
 undefined4 uVar1;
 if (((param_1 == 0x88) || (param_1 == 0x99)) || (param_1 == 0xa7)) {
  uVar1 = 1;
 }
 else if (param_1 == 0xa3) {
  uVar1 = 2;
 }
 else if (param_1 == 0x96) {
  uVar1 = 3;
 }
 else if (param_1 == 0xa8) {
  uVar1 = 4;
 }
 else if (param_1 == 0xac) {
  uVar1 = 5;
 }
 else if (param_1 == 0xad) {
  uVar1 = 6;
 }
 else {
  uVar1 = 0;
 }
 return uVar1;
}

/* @@ 0xFFF53E99 sub_FFF53E99 | 11B | ghidra | callers(2): sub_FFF342B3, sub_FFF3B93D */
undefined1 sub_FFF53E99(void)
{
 return DAT_0000f1e0;
}

/* @@ 0xFFF53EA4 sub_FFF53EA4 | 11B | ghidra | callers(5): sub_FFF37AFC, sub_FFF3B566, sub_FFF3B75A, sub_FFF3B86F, sub_FFF3B8FC */
undefined1 sub_FFF53EA4(void)
{
 return DAT_0000f17f;
}

/* @@ 0xFFF53EAF sub_FFF53EAF | 22B | ghidra | callers(4): sub_FFF342B3, sub_FFF347FE, sub_FFF34818, sub_FFF540EE */
void sub_FFF53EAF(uint param_1)
{
 DAT_0000f17f = (&DAT_0000f1c0)[param_1 & 0xff];
 return;
}

/* @@ 0xFFF53EC5 sub_FFF53EC5 | 11B | ghidra | callers(5): sub_FFF2B535, sub_FFF2B8AD, sub_FFF3B566, sub_FFF3B75A, sub_FFF3B8FC */
undefined1 sub_FFF53EC5(void)
{
 return DAT_0000f1c5;
}

/* @@ 0xFFF53ED0 sub_FFF53ED0 | 16B | ghidra | callers(1): sub_FFF2B535 */
bool sub_FFF53ED0(void)
{
 return (DAT_0000f1df & 0x80) != 0;
}

/* @@ 0xFFF53EE0 sub_FFF53EE0 | 32B | ghidra | callers(1): sub_FFF3B9D2 */
void sub_FFF53EE0(void)
{
 uint3 in_stack_fffffff9;
 sub_FFF15617(0xd,0,&DAT_0000f1ce,0x10,(uint)in_stack_fffffff9,sub_FFF53F1F);
 return;
}

/* @@ 0xFFF53F00 sub_FFF53F00 | 31B | ghidra | callers(1): sub_FFF3B9D6 */
void sub_FFF53F00(void)
{
 undefined3 in_stack_fffffff9;
 sub_FFF15617(0xe,0,&DAT_0000f1c6,8,CONCAT13(3,in_stack_fffffff9),sub_FFF53F38);
 return;
}

/* @@ 0xFFF53F1F sub_FFF53F1F | 25B | ghidra | callers(0):  */
undefined4 sub_FFF53F1F(undefined1 *param_1,undefined1 *param_2)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = &DAT_0000f1ce;
 for (iVar2 = 0x10; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = *param_1;
  puVar1 = puVar1 + 1;
  param_1 = param_1 + 1;
 }
 *param_2 = 4;
 return 1;
}

/* @@ 0xFFF53F38 sub_FFF53F38 | 24B | ghidra | callers(0):  */
undefined4 sub_FFF53F38(undefined1 *param_1,undefined1 *param_2)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = &DAT_0000f1c6;
 for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = *param_1;
  puVar1 = puVar1 + 1;
  param_1 = param_1 + 1;
 }
 *param_2 = 4;
 return 1;
}

/* @@ 0xFFF53F50 sub_FFF53F50 | 15B | ghidra | callers(6): sub_FFF4BB9C, sub_FFF4C53A, sub_FFF532AD, sub_FFF53762, sub_FFF53B7C */
bool sub_FFF53F50(void)
{
 return DAT_0000ebec < 200;
}

/* @@ 0xFFF53F5F sub_FFF53F5F | 103B | ghidra | callers(2): sub_FFF53710, sub_FFF537EE */
void sub_FFF53F5F(void)
{
 uint uVar1;
 uVar1 = (uint)(byte)(&DAT_0000cf44)[DAT_0000f17f];
 sub_FFF57B0A(&DAT_0000ebed + uVar1 * 7,&DAT_0000f1c6);
 sub_FFF1754D((uint)(&DAT_0001880f + uVar1 * 8),&DAT_0000f1c6,8);
 sub_FFF1754D((uint)(&DAT_00018e4f + uVar1 * 0x10),&DAT_0000f1ce,0x10);
 sub_FFF5394C();
 return;
}

/* @@ 0xFFF53FC6 sub_FFF53FC6 | 94B | ghidra | callers(7): sub_FFF535CF, sub_FFF5361D, sub_FFF53710, sub_FFF537EE, sub_FFF53958 */
undefined1 * sub_FFF53FC6(void)
{
 byte bVar1;
 undefined1 *puVar2;
 bool bVar3;
 int iVar4;
 undefined1 *puVar5;
 ushort *puVar6;
 byte *pbVar7;
 int iVar8;
 iVar8 = 4;
 pbVar7 = &DAT_0000f1c0;
 puVar5 = &DAT_0000f180;
 puVar6 = &DAT_000008fc;
 do {
  if (*pbVar7 == 0xff) {
   puVar2 = puVar5;
   for (iVar4 = 0x10; iVar4 != 0; iVar4 = iVar4 + -1) {
    *puVar2 = 0x20;
    puVar2 = puVar2 + 1;
   }
  }
  else {
   bVar3 = sub_FFF175AE((uint)(&DAT_00018e4f + (uint)(byte)(&DAT_0000cf44)[*pbVar7] * 0x10),
             puVar5,0x10);
   puVar2 = (undefined1 *)(uint)bVar3;
  }
  bVar1 = *pbVar7;
  pbVar7 = pbVar7 + 1;
  puVar5 = puVar5 + 0x10;
  *puVar6 = (ushort)bVar1;
  iVar8 = iVar8 + -1;
  puVar6 = puVar6 + 1;
 } while (iVar8 != 0);
 return puVar2;
}

/* @@ 0xFFF54024 sub_FFF54024 | 75B | ghidra | callers(6): sub_FFF535CF, sub_FFF5361D, sub_FFF53710, sub_FFF537EE, sub_FFF53958 */
void sub_FFF54024(int param_1,byte param_2)
{
 uint uVar1;
 int iVar2;
 uint uVar3;
 uint uVar4;
 uint uVar5;
 uVar4 = 0;
 do {
  uVar3 = 0;
  uVar5 = 0;
  do {
   uVar1 = uVar4 & 0xff;
   if (DAT_0000ebec < uVar1) {
    *(undefined1 *)(param_1 + uVar3) = 0xff;
LAB_fff5405a:
    uVar3 = uVar3 + 1 & 0xff;
    uVar5 = uVar3;
   }
   else {
    iVar2 = sub_FFF5AEB1((uint)(byte)(&DAT_0000cf44)[uVar1]);
    if (iVar2 != 0) {
     *(char *)(param_1 + uVar3) = (char)uVar4;
     goto LAB_fff5405a;
    }
   }
   uVar4 = uVar1 + 1;
  } while (uVar5 < 4);
  uVar4 = uVar4 & 0xff;
  if (param_2 < uVar4) {
   return;
  }
 } while( true );
}

/* @@ 0xFFF5406F sub_FFF5406F | 46B | ghidra | callers(4): sub_FFF3B566, sub_FFF3B75A, sub_FFF3B86F, sub_FFF3B8FC */
char sub_FFF5406F(uint param_1)
{
 uint uVar1;
 int iVar2;
 char cVar3;
 cVar3 = '\0';
 do {
  uVar1 = param_1 & 0xff;
  iVar2 = sub_FFF5AEB1((uint)(byte)(&DAT_0000cf44)[uVar1]);
  if (iVar2 != 0) {
   cVar3 = cVar3 + '\x01';
  }
  param_1 = uVar1 - 1;
 } while (uVar1 != 0);
 if (cVar3 == '\0') {
  cVar3 = '\0';
 }
 else {
  cVar3 = cVar3 + -1;
 }
 return cVar3;
}

/* @@ 0xFFF5409D sub_FFF5409D | 47B | ghidra | callers(1): sub_FFF5361D */
uint sub_FFF5409D(char param_1)
{
 int iVar1;
 char cVar2;
 uint uVar3;
 uVar3 = 0;
 cVar2 = param_1 + '\x01';
 do {
  iVar1 = sub_FFF5AEB1((uint)(byte)(&DAT_0000cf44)[uVar3 & 0xff]);
  if (iVar1 != 0) {
   cVar2 = cVar2 + -1;
  }
  uVar3 = (uVar3 & 0xff) + 1;
 } while (cVar2 != '\0');
 if ((uVar3 & 0xff) == 0) {
  uVar3 = 0;
 }
 else {
  uVar3 = (uVar3 & 0xff) - 1;
 }
 return uVar3 & 0xff;
}

/* @@ 0xFFF540CC sub_FFF540CC | 34B | ghidra | callers(2): sub_FFF317C2, sub_FFF317D7 */
void sub_FFF540CC(void)
{
 undefined1 *puVar1;
 undefined1 *puVar2;
 int iVar3;
 puVar1 = &DAT_00000904;
 puVar2 = &DAT_0000f1ce;
 for (iVar3 = 0x10; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = puVar2 + 1;
 }
 puVar1 = &DAT_0000094c;
 puVar2 = &DAT_0000f1c6;
 for (iVar3 = 8; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = puVar2 + 1;
 }
 return;
}

/* @@ 0xFFF540EE sub_FFF540EE | 35B | ghidra | callers(1): sub_FFF37194 */
void sub_FFF540EE(void)
{
 if (((DAT_0000c0d9 == 0x88) || (DAT_0000c0d9 == 0x99)) || (DAT_0000c0d9 == 0xa7)) {
  sub_FFF53EAF(DAT_00003420 & 3);
  return;
 }
 return;
}

/* @@ 0xFFF54111 sub_FFF54111 | 962B | ghidra | callers(2): sub_FFF5B1A0, sub_FFF5C7D2 */
void sub_FFF54111(double *param_1,double *param_2,double *param_3,int param_4)
{
 int iVar1;
 uint uVar2;
 double dVar3;
 double dVar4;
 double dVar5;
 double dVar6;
 double dVar7;
 double dVar8;
 double a2;
 double a2_00;
 double a2_01;
 double a2_02;
 undefined4 local_ac;
 undefined4 local_a8;
 undefined4 local_a4;
 undefined4 local_a0;
 undefined4 local_9c;
 undefined4 local_98;
 double local_94;
 undefined4 local_4c;
 undefined4 local_48;
 dVar8 = *param_2;
 dVar7 = *param_3;
 dVar5 = param_2[1];
 dVar3 = param_2[1];
 dVar6 = param_3[1];
 dVar4 = param_3[1];
 iVar1 = sub_FFF7BAA9(*param_2,*param_3);
 if ((iVar1 != 0) && (iVar1 = sub_FFF7BAA9(dVar3,dVar4), iVar1 != 0)) {
  *(undefined4 *)param_1 = 0;
  *(undefined4 *)((int)param_1 + 4) = 0;
  *(undefined4 *)(param_1 + 1) = 0xbff00000;
  *(undefined4 *)((int)param_1 + 0xc) = 0;
  return;
 }
 if (param_4 == 2) {
  local_ac = 0x40aef667;
  local_a8 = 0x6c8b4396;
  local_a4 = 0x40aedbd3;
  local_a0 = 0xf7ced917;
  local_9c = 0x40aee91e;
  local_98 = 0x353f7cee;
 }
 else if (param_4 == 1) {
  local_ac = 0x40aae7d7;
  local_a8 = 0xa3d70a4;
  local_a4 = 0x40aad0be;
  local_a0 = 0xf9db22d1;
  local_9c = 0x40aadc4b;
  local_98 = 0x43958106;
 }
 else {
  local_ac = 0x40b8ea23;
  local_a8 = 0xd70a3d71;
  local_a4 = 0x40b8d4c1;
  local_a0 = 0x47ae147b;
  local_9c = 0x40b8df72;
  local_98 = 0xb020c49c;
 }
 local_94 = sub_FFF7B834(dVar5,dVar6);
 iVar1 = sub_FFF7BBF0(10800.0,local_94);
 if (iVar1 != 0) {
  local_94 = sub_FFF7B83B(local_94,-21600.0);
 }
 iVar1 = sub_FFF7BBF0(local_94,-10800.0);
 if (iVar1 != 0) {
  local_94 = sub_FFF7B83B(local_94,21600.0);
 }
 dVar3 = sub_FFF7BD59(dVar7,3.141592654);
 dVar3 = sub_FFF7B729(dVar3,10800.0);
 dVar4 = sub_FFF7BD59(dVar8,3.141592654);
 dVar4 = sub_FFF7B729(dVar4,10800.0);
 dVar5 = sub_FFF7BD59(local_94,3.141592654);
 dVar6 = sub_FFF7B729(dVar5,10800.0);
 dVar7 = sub_FFF7B389(dVar3);
 dVar8 = sub_FFF7B4D3(dVar3);
 a2 = sub_FFF7B389(dVar4);
 a2_00 = sub_FFF7B4D3(dVar4);
 a2_01 = sub_FFF7B389(dVar6);
 dVar3 = sub_FFF7BD59(dVar8,a2_00);
 dVar4 = sub_FFF7BD59(dVar7,a2);
 dVar4 = sub_FFF7BD59(dVar4,a2_01);
 dVar3 = sub_FFF7B83B(dVar3,dVar4);
 a2_02 = sub_FFF7ADB7(dVar3);
 dVar5 = *param_3;
 dVar4 = *param_3;
 dVar3 = *param_3;
 iVar1 = sub_FFF7BBF0(-1350.0,*param_3);
 if ((iVar1 == 0) || (iVar1 = sub_FFF7BBF0(dVar3,1350.0), iVar1 == 0)) {
  iVar1 = sub_FFF7BBF0(dVar4,-4050.0);
  if ((iVar1 == 0) && (iVar1 = sub_FFF7BBF0(4050.0,dVar5), iVar1 == 0)) {
   local_4c = local_9c;
   local_48 = local_98;
  }
  else {
   local_4c = local_a4;
   local_48 = local_a0;
  }
 }
 else {
  local_4c = local_ac;
  local_48 = local_a8;
 }
 dVar3 = sub_FFF7BD59((double)CONCAT44(local_4c,local_48),a2_02);
 *param_1 = dVar3;
 dVar3 = sub_FFF7B4D3(dVar6);
 dVar3 = sub_FFF7BD59(a2,dVar3);
 dVar4 = sub_FFF7BD59(dVar7,a2_00);
 dVar5 = sub_FFF7BD59(dVar8,a2);
 dVar5 = sub_FFF7BD59(dVar5,a2_01);
 dVar4 = sub_FFF7B834(dVar4,dVar5);
 iVar1 = sub_FFF7BAA9(0.0,dVar4);
 if (iVar1 == 0) {
  dVar5 = sub_FFF7B729(dVar3,dVar4);
  dVar5 = sub_FFF7AFB4(dVar5);
  dVar5 = sub_FFF7BD59(dVar5,180.0);
  dVar5 = sub_FFF7B729(dVar5,3.141592654);
  param_1[1] = dVar5;
 }
 else {
  iVar1 = sub_FFF7BBF0(dVar3,0.0);
  if (iVar1 == 0) {
   *(undefined4 *)(param_1 + 1) = 0x40568000;
  }
  else {
   *(undefined4 *)(param_1 + 1) = 0xc0568000;
  }
  *(undefined4 *)((int)param_1 + 0xc) = 0;
 }
 dVar6 = param_1[1];
 dVar5 = param_1[1];
 iVar1 = sub_FFF7BBF0(dVar4,0.0);
 if (iVar1 == 0) {
  iVar1 = sub_FFF7BBF0(dVar3,0.0);
  if (iVar1 == 0) {
   iVar1 = sub_FFF7BB78(359.95,dVar6);
   if (iVar1 != 0) {
    *(undefined4 *)(param_1 + 1) = 0;
    *(undefined4 *)((int)param_1 + 0xc) = 0;
   }
   return;
  }
  uVar2 = 0x40768000;
 }
 else {
  uVar2 = 0x40668000;
 }
 dVar3 = sub_FFF7B83B(dVar5,(double)((ulonglong)uVar2 << 0x20));
 param_1[1] = dVar3;
 return;
}

/* @@ 0xFFF544D3 sub_FFF544D3 | 34B | ghidra | callers(2): sub_FFF3CD48, sub_FFF54525 */
void sub_FFF544D3(void)
{
 bool bVar1;
 sub_FFF54D1B();
 bVar1 = sub_FFF54E36();
 if (bVar1) {
  sub_FFF4A2BD();
  sub_FFF4AC54();
 }
 DAT_0000e6e6 = 1;
 sub_FFF48764();
 sub_FFF4881A();
 return;
}

/* @@ 0xFFF544F5 sub_FFF544F5 | 21B | ghidra | callers(1): sub_FFF1C774 */
void sub_FFF544F5(char param_1)
{
 if (param_1 == '\0') {
  sub_FFF54F6F();
  sub_FFF5450E();
 }
 sub_FFF56582(0xff,0xff);
 return;
}

/* @@ 0xFFF5450A sub_FFF5450A | 4B | ghidra | callers(1): sub_FFF1C774 */
void sub_FFF5450A(void)
{
 sub_FFF55CF4();
 return;
}

/* @@ 0xFFF5450E sub_FFF5450E | 23B | ghidra | callers(2): sub_FFF38DF2, sub_FFF544F5 */
void sub_FFF5450E(void)
{
 undefined4 local_c;
 undefined4 local_8;
 undefined4 local_4;
 local_c = 0x4e;
 local_8 = 0x45;
 local_4 = 0x7fffffff;
 sub_FFF2C70E((undefined1 *)&local_c);
 return;
}

/* @@ 0xFFF54525 sub_FFF54525 | 28B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF54525(void)
{
 bool bVar1;
 sub_FFF544D3();
 sub_FFF54D69();
 sub_FFF4881A();
 bVar1 = sub_FFF54E36();
 if (bVar1) {
  sub_FFF54D1B();
  return;
 }
 DAT_00000f7c = DAT_00000f7c & 0xfd;
 return;
}

/* @@ 0xFFF54541 sub_FFF54541 | 132B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF54541(void)
{
 int iVar1;
 undefined4 *puVar2;
 DAT_00000f7c = DAT_00000f7c & 3;
 sub_FFF5B185();
 sub_FFF5B197(DAT_0000c350);
 puVar2 = &DAT_00000f88;
 iVar1 = 3;
 do {
  *puVar2 = 0xffffffff;
  *(undefined1 *)(puVar2 + 1) = 0xff;
  puVar2 = puVar2 + 2;
  iVar1 = iVar1 + -1;
 } while (iVar1 != 0);
 puVar2 = &DAT_00000fa4;
 DAT_00000fa0 = 0xffff;
 DAT_00000fa2 = 0;
 for (iVar1 = 4; iVar1 != 0; iVar1 = iVar1 + -1) {
  *(undefined1 *)puVar2 = 0xff;
  puVar2 = (undefined4 *)((int)puVar2 + 1);
 }
 puVar2 = &DAT_00000fa8;
 for (iVar1 = 4; iVar1 != 0; iVar1 = iVar1 + -1) {
  *(undefined1 *)puVar2 = 0xff;
  puVar2 = (undefined4 *)((int)puVar2 + 1);
 }
 DAT_00000fa3 = 0;
 DAT_0000f1e9 = 0;
 DAT_0000f1ea = 0;
 DAT_00000fac = 0xffffffff;
 DAT_00000fb0 = 0xff;
 return;
}

/* @@ 0xFFF545C5 sub_FFF545C5 | 124B | ghidra | callers(1): sub_FFF42FFB */
void sub_FFF545C5(void)
{
 bool bVar1;
 bool bVar2;
 byte local_10;
 bVar2 = false;
 do {
  sub_FFF35CF7();
  if ((DAT_00000f7c & 0x80) == 0) {
   local_10 = local_10 & 0x7f;
  }
  else {
   local_10 = local_10 | 0x80;
  }
  if ((DAT_00000f7c & 0x40) == 0) {
   local_10 = local_10 & 0xbf;
  }
  else {
   local_10 = local_10 | 0x40;
  }
  if ((DAT_00000f7c & 0x20) == 0) {
   local_10 = local_10 & 0xdf;
  }
  else {
   local_10 = local_10 | 0x20;
  }
  if ((DAT_00000f7c & 4) == 0) {
   local_10 = local_10 & 0xef;
  }
  else {
   local_10 = local_10 | 0x10;
  }
  DAT_00000f7c = DAT_00000f7c & 0x1b;
  bVar1 = sub_FFF54E36();
  sub_FFF35D14();
  if ((local_10 & 0x80) != 0) {
   local_10 = local_10 & 0x7f;
   if ((DAT_00000f7c & 8) != 0) {
    DAT_00000f7c = DAT_00000f7c & 0xf7;
   }
   bVar2 = sub_FFF54641(bVar1);
  }
  if ((local_10 & 0x40) != 0) {
   local_10 = local_10 & 0xbf;
   if ((DAT_00000f7c & 8) != 0) {
    DAT_00000f7c = DAT_00000f7c & 0xf7;
   }
   bVar2 = sub_FFF54755(bVar1);
  }
  if ((local_10 & 0x20) != 0) {
   sub_FFF54998(bVar1);
   DAT_00000f7c = DAT_00000f7c & 0xef;
   local_10 = local_10 & 0xdf;
  }
  if ((local_10 & 0x10) != 0) {
   sub_FFF5484A(bVar1);
   local_10 = local_10 & 0xef;
  }
 } while (bVar2 != false);
 return;
}

/* @@ 0xFFF54641 sub_FFF54641 | 276B | ghidra | callers(1): sub_FFF545C5 */
bool sub_FFF54641(char param_1)
{
 int iVar1;
 uint uVar2;
 char local_38 [4];
 byte abStack_34 [12];
 byte abStack_28 [12];
 byte abStack_1c [12];
 byte abStack_10 [12];
 sub_FFF56523(local_38,(undefined1 *)0x0,(undefined1 *)0x0);
 sub_FFF35CF7();
 sub_FFF54DE3((char *)abStack_34,param_1);
 sub_FFF54DEE((char *)abStack_28,param_1);
 iVar1 = sub_FFF48A0F();
 if (iVar1 != 0) {
  sub_FFF489EB(abStack_1c);
  sub_FFF489F6(abStack_10);
 }
 uVar2 = 0xfff54682;
 sub_FFF35D14();
 if (iVar1 == 0) {
  DAT_00000f80 = 0xffffffff;
  DAT_00000f86 = 0xff;
  DAT_00000f84 = 0xffff;
 }
 else {
  uVar2 = uVar2 & 0xffffff;
  sub_FFF5AFB2(abStack_1c,abStack_10,abStack_34,abStack_28,&DAT_00000f80,&DAT_00000f86,
        &DAT_00000f84,uVar2);
  if (local_38[0] != '\x01') {
   DAT_00000f88 = DAT_00000f80;
   DAT_00000f8c = DAT_00000f86;
   goto LAB_fff54745;
  }
  sub_FFF5AFB2(abStack_1c,abStack_10,abStack_34,abStack_28,&DAT_00000f80,&DAT_00000f86,
        &DAT_00000f84,CONCAT13(1,(int3)uVar2));
 }
 DAT_00000f88 = DAT_00000f80;
 DAT_00000f8c = DAT_00000f86;
 if (local_38[0] == '\x01') {
  sub_FFF35CF7();
  if ((DAT_00000f7c & 8) == 0) {
   DAT_00000fa0 = DAT_00000f84;
  }
  else {
   DAT_00000fa0 = 0xffff;
   DAT_00000f7c = DAT_00000f7c | 0x80;
  }
  sub_FFF35D14();
 }
LAB_fff54745:
 return (DAT_00000f7c & 0x80) != 0;
}

/* @@ 0xFFF54755 sub_FFF54755 | 245B | ghidra | callers(1): sub_FFF545C5 */
bool sub_FFF54755(char param_1)
{
 uint uVar1;
 char local_38 [4];
 byte abStack_34 [12];
 byte abStack_28 [12];
 byte abStack_1c [12];
 byte abStack_10 [12];
 sub_FFF56523(local_38,(undefined1 *)0x0,(undefined1 *)0x0);
 sub_FFF35CF7();
 sub_FFF54DE3((char *)abStack_34,param_1);
 sub_FFF54DEE((char *)abStack_28,param_1);
 sub_FFF35D14();
 if (local_38[0] == '\x03') {
  uVar1 = 0xfff547aa;
  sub_FFF5BCB1(abStack_10,abStack_1c);
  uVar1 = uVar1 & 0xffffff;
  sub_FFF5AFE0(abStack_10,abStack_1c,abStack_34,abStack_28,&DAT_00000f80,&DAT_00000f86,
        &DAT_00000f84,uVar1);
  sub_FFF5AFE0(abStack_10,abStack_1c,abStack_34,abStack_28,&DAT_00000f80,&DAT_00000f86,
        &DAT_00000f84,CONCAT13(1,(int3)uVar1));
  DAT_00000f90 = DAT_00000f80;
  DAT_00000f94 = DAT_00000f86;
  if (local_38[0] == '\x03') {
   sub_FFF35CF7();
   if ((DAT_00000f7c & 8) == 0) {
    DAT_00000fa0 = DAT_00000f84;
   }
   else {
    DAT_00000fa0 = 0xffff;
    DAT_00000f7c = DAT_00000f7c | 0x40;
   }
   sub_FFF35D14();
  }
 }
 else {
  DAT_00000f90 = 0xffffffff;
  DAT_00000f94 = 0xff;
  DAT_00000f80 = 0xffffffff;
  DAT_00000f86 = 0xff;
 }
 return (DAT_00000f7c & 0x40) != 0;
}

/* @@ 0xFFF5484A sub_FFF5484A | 172B | ghidra | callers(1): sub_FFF545C5 */
void sub_FFF5484A(char param_1)
{
 bool bVar1;
 uint uVar2;
 byte abStack_3c [12];
 byte abStack_30 [12];
 byte abStack_24 [12];
 byte abStack_18 [12];
 sub_FFF4311E();
 bVar1 = DAT_00000fa3 == '\x02';
 if (bVar1) {
  DAT_00000fa3 = '\x03';
  sub_FFF54DE3((char *)abStack_3c,param_1);
  sub_FFF54DEE((char *)abStack_30,param_1);
  sub_FFF5C2E7((char *)abStack_24,(byte *)&DAT_00000fa4);
  sub_FFF5C34E((char *)abStack_18,(byte *)&DAT_00000fa8);
 }
 uVar2 = 0xfff54898;
 sub_FFF43139();
 if (bVar1) {
  sub_FFF5AFE0(abStack_24,abStack_18,abStack_3c,abStack_30,&DAT_00000f80,&DAT_00000f86,
        &DAT_00000f84,uVar2 & 0xffffff);
 }
 else {
  DAT_00000f80 = 0xffffffff;
  DAT_00000f86 = 0xff;
 }
 sub_FFF4311E();
 DAT_00000f98 = DAT_00000f80;
 DAT_00000f9c = DAT_00000f86;
 if (DAT_00000fa3 == '\x03') {
  DAT_00000fa3 = '\x04';
 }
 sub_FFF43139();
 return;
}

/* @@ 0xFFF548F6 sub_FFF548F6 | 42B | ghidra | callers(5): sub_FFF1178D, sub_FFF30DE9, sub_FFF30F0D, sub_FFF3B63F, sub_FFF51DE2 */
void sub_FFF548F6(undefined4 *param_1,undefined4 *param_2)
{
 sub_FFF4311E();
 DAT_00000fa3 = 1;
 DAT_00000fa4 = *param_1;
 DAT_00000fa8 = *param_2;
 sub_FFF43139();
 return;
}

/* @@ 0xFFF54920 sub_FFF54920 | 18B | ghidra | callers(4): sub_FFF30DE9, sub_FFF3B63F, sub_FFF51DE2, sub_FFF54BD1 */
void sub_FFF54920(void)
{
 sub_FFF4311E();
 DAT_00000fa3 = 0;
 sub_FFF43139();
 return;
}

/* @@ 0xFFF54932 sub_FFF54932 | 89B | ghidra | callers(4): sub_FFF11420, sub_FFF30325, sub_FFF31101, sub_FFF51E7A */
undefined4 sub_FFF54932(undefined4 *param_1,undefined1 *param_2)
{
 undefined4 *puVar1;
 undefined4 *puVar2;
 int iVar3;
 undefined4 uVar4;
 sub_FFF4311E();
 if (DAT_00000fa3 == '\x04') {
  *param_1 = DAT_00000f98;
  *param_2 = DAT_00000f9c;
  puVar2 = &DAT_00000f98;
  puVar1 = &DAT_00000fac;
  uVar4 = 1;
  for (iVar3 = 8; iVar3 != 0; iVar3 = iVar3 + -1) {
   *(undefined1 *)puVar1 = *(undefined1 *)puVar2;
   puVar1 = (undefined4 *)((int)puVar1 + 1);
   puVar2 = (undefined4 *)((int)puVar2 + 1);
  }
 }
 else if (DAT_00000fa3 == '\0') {
  *param_1 = 0xffffffff;
  *param_2 = 0xff;
  uVar4 = 0;
 }
 else {
  *param_1 = DAT_00000fac;
  *param_2 = DAT_00000fb0;
  uVar4 = 1;
 }
 sub_FFF43139();
 return uVar4;
}

/* @@ 0xFFF5498B sub_FFF5498B | 13B | ghidra | callers(6): sub_FFF1178D, sub_FFF30DE9, sub_FFF30F0D, sub_FFF3B63F, sub_FFF51DE2 */
void sub_FFF5498B(void)
{
 DAT_00000fac = 0xffffffff;
 DAT_00000fb0 = 0xff;
 return;
}

/* @@ 0xFFF54998 sub_FFF54998 | 60B | ghidra | callers(1): sub_FFF545C5 */
void sub_FFF54998(char param_1)
{
 char local_24 [4];
 char local_20 [4];
 byte abStack_1c [12];
 byte abStack_10 [12];
 sub_FFF56523(local_20,local_24,(undefined1 *)0x0);
 sub_FFF54DE3((char *)abStack_1c,param_1);
 sub_FFF54DEE((char *)abStack_10,param_1);
 DAT_00000fa2 = sub_FFF5B00E(local_20[0],local_24[0],abStack_1c,abStack_10);
 return;
}

/* @@ 0xFFF549D4 sub_FFF549D4 | 509B | ghidra | callers(1): sub_FFF28C7C */
void sub_FFF549D4(void)
{
 ushort uVar1;
 bool bVar2;
 byte bVar3;
 char cVar4;
 bool bVar5;
 char local_c [4];
 sub_FFF56523(local_c,(undefined1 *)0x0,(undefined1 *)0x0);
 uVar1 = DAT_00000fa0;
 if (local_c[0] == '\0') {
  if (DAT_0000f1e6 != 0) {
   DAT_0000f1e6 = 0;
LAB_fff54a5a:
   DAT_0000d5ab = DAT_0000d5ab | 0x10;
  }
 }
 else if (local_c[0] == '\x02') {
  if (((DAT_0000f1e8 == '\0') || ((DAT_00000f7c & 0x10) != 0)) || (DAT_00000fa2 == '\0')) {
   if (((DAT_0000e9d6 == '\0') && ((DAT_00000f7c & 0x10) == 0)) &&
    ((DAT_00000fa2 == '\0' || ((DAT_0000e9d2 < 0x5b && (bVar2 = sub_FFF54E36(), !bVar2)))))) {
    DAT_0000f1e7 = '\0';
    if (DAT_0000f1e6 != 0) {
     DAT_0000d5ab = DAT_0000d5ab | 0x10;
     DAT_0000f1e6 = 0;
    }
    sub_FFF24E94();
   }
   goto LAB_fff54b90;
  }
  DAT_0000e9d6 = -0x6a;
  if (DAT_0000f1e7 == '\0') {
   sub_FFF05BD0(0x15);
   sub_FFF24E64(1);
   DAT_0000f1e7 = '\x01';
   DAT_0000f1e6 = 2;
   goto LAB_fff54a5a;
  }
 }
 else {
  bVar2 = false;
  DAT_0000f1e7 = '\0';
  if (DAT_0000c352 == '\0') {
   bVar5 = true;
LAB_fff54af2:
   if (DAT_00000fa0 < 0x1f5) {
    if (DAT_0000f1e6 < 2) {
     sub_FFF05BD0(0x15);
     sub_FFF24E64(1);
    }
    DAT_0000f1e6 = 2;
    goto LAB_fff54b87;
   }
  }
  else {
   bVar5 = DAT_0000c352 != '\x01';
   bVar2 = true;
   if (bVar5) goto LAB_fff54af2;
  }
  if ((bVar2) && (DAT_00000fa0 < 0x3e9)) {
   if (DAT_0000f1e6 == 0) {
    if (bVar5) {
     bVar3 = 0x16;
    }
    else {
     bVar3 = 0x15;
    }
    sub_FFF05BD0(bVar3);
    sub_FFF24E64(1);
   }
   if ((DAT_0000f1e6 != 2) || (600 < uVar1)) {
    DAT_0000f1e6 = 1;
   }
  }
  else {
   if (DAT_00000fa0 < 0x44d) {
    if (((!bVar2) && (bVar5)) && (600 < DAT_00000fa0)) goto LAB_fff54b72;
   }
   else if (DAT_0000f1e6 != 0) {
LAB_fff54b72:
    DAT_0000f1e6 = 0;
    DAT_0000d5ab = DAT_0000d5ab | 0x10;
   }
   sub_FFF24E94();
  }
 }
LAB_fff54b87:
 DAT_0000f1e8 = '\0';
LAB_fff54b90:
 cVar4 = sub_FFF24E5B();
 if (DAT_0000aefa == '\0') {
  if (cVar4 != '\0') {
   DAT_0000aefc = 0xc;
   sub_FFF24EDF(5,0);
   return;
  }
 }
 else if (((DAT_0000aefa == '\x05') && (DAT_0000aefc == '\f')) && (cVar4 == '\0')) {
  sub_FFF24F2D();
 }
 return;
}

/* @@ 0xFFF54BD1 sub_FFF54BD1 | 238B | ghidra | callers(1): sub_FFF28C7C */
void sub_FFF54BD1(void)
{
 bool bVar1;
 bool bVar2;
 byte bVar3;
 bool bVar4;
 char cVar5;
 char local_18 [4];
 if ((DAT_0000dae5 & 0x80) != 0) {
  return;
 }
 bVar1 = sub_FFF54E36();
 bVar2 = sub_FFF54DC9();
 bVar3 = sub_FFF54CE6(bVar1);
 bVar4 = sub_FFF48A01();
 cVar5 = sub_FFF48A35();
 bVar1 = false;
 sub_FFF56523(local_18,(undefined1 *)0x0,(undefined1 *)0x0);
 if (!bVar2) {
  sub_FFF54D69();
  sub_FFF54D93();
  if (DAT_00000fa3 != '\0') {
   sub_FFF54920();
   sub_FFF5498B();
   DAT_0000d5ab = DAT_0000d5ab | 0x10;
  }
  goto LAB_fff54cb3;
 }
 if (bVar3 != 0) {
  DAT_0000f1e8 = 0;
  if (local_18[0] == '\x03') {
   DAT_00000f7c = DAT_00000f7c | 0x40;
LAB_fff54c40:
   bVar1 = true;
  }
  else if (local_18[0] == '\x02') {
   DAT_00000f7c = DAT_00000f7c | 0x30;
   DAT_0000f1e8 = 1;
   goto LAB_fff54c40;
  }
  if (DAT_0000f1ea != '\0') {
   DAT_00000fa3 = '\x01';
  }
 }
 if ((bVar4) && ((bVar3 != 0 || (cVar5 != '\0')))) {
  DAT_00000f7c = DAT_00000f7c | 0x80;
  bVar1 = true;
 }
 sub_FFF35CF7();
 if (DAT_00000fa3 == '\x01') {
  DAT_00000f7c = DAT_00000f7c | 4;
  DAT_00000fa3 = '\x02';
  bVar1 = true;
 }
 sub_FFF35D14();
LAB_fff54cb3:
 if (bVar1) {
  sub_FFF35CCF(2);
 }
 return;
}

/* @@ 0xFFF54CBF sub_FFF54CBF | 9B | ghidra | callers(7): sub_FFF1178D, sub_FFF118F2, sub_FFF30DE9, sub_FFF30F0D, sub_FFF3B63F */
void sub_FFF54CBF(undefined1 param_1)
{
 DAT_0000f1ea = param_1;
 return;
}

/* @@ 0xFFF54CC8 sub_FFF54CC8 | 30B | ghidra | callers(1): sub_FFF28C7C */
void sub_FFF54CC8(void)
{
 if (DAT_00000fa3 != DAT_0000f1e9) {
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
  DAT_0000f1e9 = DAT_00000fa3;
 }
 return;
}

/* @@ 0xFFF54CE6 sub_FFF54CE6 | 53B | ghidra | callers(1): sub_FFF54BD1 */
byte sub_FFF54CE6(char param_1)
{
 byte bVar1;
 bVar1 = sub_FFF489B9();
 sub_FFF35CF7();
 if (param_1 == '\0') {
  bVar1 = bVar1 | (DAT_00000f7c & 2) != 0;
 }
 else {
  bVar1 = (DAT_00000f7c & 2) != 0;
 }
 DAT_00000f7c = DAT_00000f7c & 0xfd;
 sub_FFF35D14();
 return bVar1;
}

/* @@ 0xFFF54D1B sub_FFF54D1B | 16B | ghidra | callers(12): sub_FFF2C70E, sub_FFF34866, sub_FFF3CD22, sub_FFF3CD32, sub_FFF544D3 */
void sub_FFF54D1B(void)
{
 sub_FFF35CF7();
 DAT_00000f7c = DAT_00000f7c | 2;
 sub_FFF35D14();
 return;
}

/* @@ 0xFFF54D2B sub_FFF54D2B | 53B | ghidra | callers(3): sub_FFF5B624, sub_FFF5B74F, sub_FFF5C4C1 */
void sub_FFF54D2B(char param_1)
{
 char local_c [4];
 char local_8 [4];
 sub_FFF56523(local_8,local_c,(undefined1 *)0x0);
 if (((local_8[0] == '\x02') && ((local_c[0] == '\0' || (local_c[0] == param_1)))) ||
  (param_1 == -1)) {
  sub_FFF54D1B();
  DAT_0000e9d6 = 0;
  return;
 }
 return;
}

/* @@ 0xFFF54D60 sub_FFF54D60 | 9B | ghidra | callers(2): sub_FFF24D59, sub_FFF260D3 */
undefined1 sub_FFF54D60(void)
{
 return DAT_0000f1e6;
}

/* @@ 0xFFF54D69 sub_FFF54D69 | 42B | ghidra | callers(5): sub_FFF34866, sub_FFF54525, sub_FFF54BD1, sub_FFF5C180, sub_FFF5C1D3 */
void sub_FFF54D69(void)
{
 DAT_0000f1e8 = 0;
 DAT_0000f1e7 = 0;
 if (DAT_0000f1e6 != '\0') {
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
  DAT_0000f1e6 = '\0';
 }
 return;
}

/* @@ 0xFFF54D93 sub_FFF54D93 | 25B | ghidra | callers(4): sub_FFF34866, sub_FFF54BD1, sub_FFF5C180, sub_FFF5C1D3 */
void sub_FFF54D93(void)
{
 DAT_00000f7c = DAT_00000f7c | 8;
 DAT_00000fa0 = 0xffff;
 return;
}

/* @@ 0xFFF54DAC sub_FFF54DAC | 15B | ghidra | callers(2): sub_FFF30BDD, sub_FFF312EB */
undefined4 sub_FFF54DAC(uint param_1)
{
 return *(undefined4 *)((param_1 & 0xff) * 8 + 0xf88);
}

/* @@ 0xFFF54DBB sub_FFF54DBB | 14B | ghidra | callers(2): sub_FFF30BDD, sub_FFF312EB */
undefined1 sub_FFF54DBB(uint param_1)
{
 return *(undefined1 *)((param_1 & 0xff) * 8 + 0xf8c);
}

/* @@ 0xFFF54DC9 sub_FFF54DC9 | 26B | ghidra | callers(11): sub_FFF11420, sub_FFF2C74E, sub_FFF2CE54, sub_FFF30996, sub_FFF30BDD */
bool sub_FFF54DC9(void)
{
 bool bVar1;
 if (DAT_0000c34a == '\0') {
  return false;
 }
 if (DAT_0000c34a == '\x02') {
  return true;
 }
 bVar1 = sub_FFF48918();
 return bVar1;
}

/* @@ 0xFFF54DE3 sub_FFF54DE3 | 22B | ghidra | callers(5): sub_FFF54641, sub_FFF54755, sub_FFF5484A, sub_FFF54998, sub_FFF5C7D2 */
void sub_FFF54DE3(char *param_1,char param_2)
{
 if (param_2 == '\0') {
  sub_FFF4869A(param_1);
  return;
 }
 sub_FFF54E45(param_1);
 return;
}

/* @@ 0xFFF54DEE sub_FFF54DEE | 22B | ghidra | callers(5): sub_FFF54641, sub_FFF54755, sub_FFF5484A, sub_FFF54998, sub_FFF5C7D2 */
void sub_FFF54DEE(char *param_1,char param_2)
{
 if (param_2 == '\0') {
  sub_FFF486A5(param_1);
  return;
 }
 sub_FFF54E4F(param_1);
 return;
}

/* @@ 0xFFF54DF9 sub_FFF54DF9 | 25B | ghidra | callers(5): sub_FFF2C74E, sub_FFF30996, sub_FFF315A4, sub_FFF65D26, sub_FFF6F374 */
void sub_FFF54DF9(char *param_1,char param_2)
{
 if (param_2 == '\0') {
  sub_FFF4A428(param_1,&DAT_00000b34);
  return;
 }
 *(undefined4 *)param_1 = _DAT_0000d17b;
 return;
}

/* @@ 0xFFF54E12 sub_FFF54E12 | 25B | ghidra | callers(5): sub_FFF2C74E, sub_FFF30996, sub_FFF315A4, sub_FFF65D26, sub_FFF6F374 */
void sub_FFF54E12(char *param_1,char param_2)
{
 if (param_2 == '\0') {
  sub_FFF4A49F(param_1,&DAT_00000b3d);
  return;
 }
 *(undefined4 *)param_1 = _DAT_0000d17f;
 return;
}

/* @@ 0xFFF54E2B sub_FFF54E2B | 11B | ghidra | callers(4): sub_FFF30996, sub_FFF4AE0A, sub_FFF65D26, sub_FFF6F374 */
undefined4 sub_FFF54E2B(char param_1)
{
 undefined4 uVar1;
 if (param_1 == '\0') {
  uVar1 = sub_FFF4875B();
  return uVar1;
 }
 uVar1 = sub_FFF54E59();
 return uVar1;
}

/* @@ 0xFFF54E36 sub_FFF54E36 | 15B | ghidra | callers(21): sub_FFF2C70E, sub_FFF2C74E, sub_FFF30996, sub_FFF315A4, sub_FFF3467C */
bool sub_FFF54E36(void)
{
 return DAT_0000c34a == '\x02';
}

/* @@ 0xFFF54E45 sub_FFF54E45 | 10B | ghidra | callers(3): sub_FFF4AD74, sub_FFF4F527, sub_FFF54DE3 */
void sub_FFF54E45(char *param_1)
{
 sub_FFF5C2E7(param_1,&DAT_0000d17b);
 return;
}

/* @@ 0xFFF54E4F sub_FFF54E4F | 10B | ghidra | callers(3): sub_FFF4ADB8, sub_FFF4F55D, sub_FFF54DEE */
void sub_FFF54E4F(char *param_1)
{
 sub_FFF5C34E(param_1,&DAT_0000d17f);
 return;
}

/* @@ 0xFFF54E59 sub_FFF54E59 | 11B | ghidra | callers(2): sub_FFF4B2A8, sub_FFF54E2B */
undefined4 sub_FFF54E59(void)
{
 return DAT_0000d183;
}

/* @@ 0xFFF54E64 sub_FFF54E64 | 66B | ghidra | callers(1): sub_FFF54F27 */
void sub_FFF54E64(void)
{
 int iVar1;
 undefined1 local_8 [4];
 iVar1 = DAT_00000e90;
 while (iVar1 != DAT_00000e8c) {
  local_8[0] = *(undefined1 *)(DAT_00000e8c + 0xe94);
  sub_FFF4F46F(local_8,1);
  DAT_00000e8c = DAT_00000e8c + 1;
  if (0x45 < DAT_00000e8c) {
   DAT_00000e8c = 0;
  }
 }
 return;
}

/* @@ 0xFFF54EA6 sub_FFF54EA6 | 129B | ghidra | callers(1): sub_FFF54F27 */
void sub_FFF54EA6(void)
{
 int iVar1;
 undefined1 *puVar2;
 undefined1 *puVar3;
 byte bVar4;
 iVar1 = sub_FFF54F43();
 if ((iVar1 != 0) && (DAT_00000db8 == 0)) {
  bVar4 = 0;
  puVar2 = sub_FFF50546();
  do {
   if ((uint)_DAT_000042bc == (uint)DAT_000042ba) break;
   puVar3 = puVar2 + 1;
   *puVar2 = (&DAT_00003fd8)[_DAT_000042bc];
   _DAT_000042bc = _DAT_000042bc + 1;
   if (0x2e1 < _DAT_000042bc) {
    _DAT_000042bc = 0;
   }
   bVar4 = bVar4 + 1;
   puVar2 = puVar3;
  } while (bVar4 < 0x4b);
  if (bVar4 != 0) {
   *puVar2 = 0;
   DAT_00000e88 = 0;
   DAT_00000db8 = 1;
   sub_FFF52B27('\x01','\x01');
  }
 }
 return;
}

/* @@ 0xFFF54F27 sub_FFF54F27 | 28B | ghidra | callers(1): sub_FFF28C7C */
void sub_FFF54F27(void)
{
 char cVar1;
 cVar1 = sub_FFF4FF40('\x03');
 if ((cVar1 == '\0') || (DAT_0000d5b7 != '\0')) {
  return;
 }
 sub_FFF54E64();
 sub_FFF54EA6();
 return;
}

/* @@ 0xFFF54F43 sub_FFF54F43 | 44B | ghidra | callers(5): sub_FFF4B029, sub_FFF4F3B3, sub_FFF50063, sub_FFF50320, sub_FFF54EA6 */
undefined4 sub_FFF54F43(void)
{
 undefined4 uVar1;
 uVar1 = 0;
 if ((DAT_0000c322 == '\x01') &&
  (((DAT_0000e910 == '\x02' || (DAT_0000e910 == '\0')) && (DAT_0000e914 == '\x03')))) {
  uVar1 = 1;
 }
 return uVar1;
}

/* @@ 0xFFF54F6F sub_FFF54F6F | 30B | ghidra | callers(1): sub_FFF544F5 | strings:                  */
void sub_FFF54F6F(void)
{
 int iVar1;
 int iVar2;
 sub_FFF5B712();
 iVar1 = 1;
 do {
  iVar2 = iVar1 + 1;
  sub_FFF5B49D((char)iVar1,"                ");
  iVar1 = iVar2;
 } while (iVar2 < 0x1b);
 return;
}

/* @@ 0xFFF54F8D sub_FFF54F8D | 13B | ghidra | callers(1): sub_FFF55CF1 */
void sub_FFF54F8D(void)
{
 DAT_0000f281 = DAT_0000f281 & 0x3f;
 return;
}

/* @@ 0xFFF54F9A sub_FFF54F9A | 92B | ghidra | callers(5): sub_FFF3B27E, sub_FFF3B395, sub_FFF3B3A9, sub_FFF3B3BD, sub_FFF3B3D1 */
void sub_FFF54F9A(char param_1)
{
 byte bVar1;
 bVar1 = 0;
 DAT_0000f21b = bVar1;
 if ((param_1 == '\x01') || (param_1 == '\x02')) {
  if (((DAT_0000d189 == '\x02') || (DAT_0000d189 == '\x03')) && (DAT_0000d18a < 0x1c)) {
   if (param_1 == '\x01') {
    if (DAT_0000d189 != '\x02') goto LAB_fff54fef;
   }
   else if ((param_1 != '\x02') || (DAT_0000d189 != '\x03')) goto LAB_fff54fef;
   DAT_0000f21b = DAT_0000d18a;
  }
 }
 else if ((param_1 == '\x04') && (DAT_0000f21b = DAT_0000d187, 0x1a < DAT_0000d187)) {
  DAT_0000f21b = bVar1;
 }
LAB_fff54fef:
 DAT_0000f21a = param_1;
 sub_FFF55093();
 return;
}

/* @@ 0xFFF54FF6 sub_FFF54FF6 | 91B | ghidra | callers(1): sub_FFF3B2CC */
void sub_FFF54FF6(void)
{
 byte bVar1;
 byte bVar2;
 DAT_0000f21e = sub_FFF5BB70((uint)DAT_0000f21b);
 bVar1 = 0;
 bVar2 = 0;
 if (DAT_0000f21a == '\x04') {
  bVar1 = DAT_0000d187;
  bVar2 = DAT_0000d188;
 }
 else if (DAT_0000f21a == '\x02') {
  bVar1 = DAT_0000d18a;
  bVar2 = DAT_0000d18b;
 }
 DAT_0000f21c = 0;
 if ((bVar1 == DAT_0000f21b) && (DAT_0000f21c = bVar2, 99 < bVar2)) {
  DAT_0000f21c = 0;
 }
 sub_FFF55CC7(&DAT_0000f27c,DAT_0000f21c);
 return;
}

/* @@ 0xFFF55051 sub_FFF55051 | 24B | ghidra | callers(2): sub_FFF3BF6F, sub_FFF55713 */
void sub_FFF55051(void)
{
 int iVar1;
 iVar1 = sub_FFF5589B();
 if (iVar1 == 0) {
  return;
 }
 DAT_0000f281 = DAT_0000f281 & 0x3f;
 sub_FFF4DE08();
 return;
}

/* @@ 0xFFF55069 sub_FFF55069 | 42B | ghidra | callers(7): sub_FFF0911D, sub_FFF5509B, sub_FFF550AD, sub_FFF55657, sub_FFF5566A */
void sub_FFF55069(void)
{
 int iVar1;
 iVar1 = sub_FFF5589B();
 if ((((iVar1 == 1) || (iVar1 == 2)) || (iVar1 == 3)) ||
  (((iVar1 == 4 || (iVar1 == 5)) || (iVar1 == 6)))) {
  (**(code **)(&DAT_fff87678 + (iVar1 + -1) * 4))();
  return;
 }
 return;
}

/* @@ 0xFFF55093 sub_FFF55093 | 8B | ghidra | callers(3): sub_FFF3B3D1, sub_FFF54F9A, sub_FFF556B8 */
void sub_FFF55093(void)
{
 byte bVar1;
 bVar1 = sub_FFF55C27(DAT_0000f21b);
 sub_FFF55C5C(&DAT_0000f27c,(uint)bVar1);
 sub_FFF55069();
 return;
}

/* @@ 0xFFF5509B sub_FFF5509B | 18B | ghidra | callers(1): sub_FFF2B8AD */
void sub_FFF5509B(byte param_1)
{
 byte bVar1;
 bVar1 = sub_FFF55C27(param_1);
 sub_FFF55C5C(&DAT_0000f27c,(uint)bVar1);
 sub_FFF55069();
 return;
}

/* @@ 0xFFF550AD sub_FFF550AD | 15B | ghidra | callers(1): sub_FFF2B8AD */
void sub_FFF550AD(byte param_1)
{
 sub_FFF55CC7(&DAT_0000f27c,param_1);
 sub_FFF55069();
 return;
}

/* @@ 0xFFF550BC sub_FFF550BC | 148B | ghidra | callers(2): sub_FFF386B3, sub_FFF386C8 */
undefined4 sub_FFF550BC(char param_1)
{
 bool bVar2;
 undefined1 *puVar1;
 undefined1 *puVar3;
 int iVar4;
 undefined4 uVar5;
 undefined1 local_10;
 undefined1 local_f;
 undefined1 local_e;
 undefined1 local_c;
 undefined1 local_b;
 undefined1 local_a;
 bVar2 = sub_FFF55D2C();
 uVar5 = 1;
 if (bVar2) {
  if (param_1 != '\0') {
   sub_FFF55D71(&DAT_0000f1eb);
   DAT_0000f209 = DAT_0000f21b;
   if (DAT_0000f21b != '\0') {
    sub_FFF5BBBF(&DAT_0000f20a,DAT_0000f21b);
   }
   sub_FFF395DA(&local_10);
   DAT_0000f1f3 = local_e;
   DAT_0000f1f4 = local_f;
   DAT_0000f1f5 = local_10;
   DAT_0000f1f6 = local_c;
   DAT_0000f1f7 = local_b;
   DAT_0000f1f8 = local_a;
   puVar1 = &DAT_0000f282;
   puVar3 = &DAT_0000f1eb;
   for (iVar4 = 0x1f; iVar4 != 0; iVar4 = iVar4 + -1) {
    *puVar1 = *puVar3;
    puVar1 = puVar1 + 1;
    puVar3 = puVar3 + 1;
   }
   DAT_0000f280 = DAT_0000f280 | 0x80;
  }
  uVar5 = 0;
 }
 else if (param_1 != '\0') {
  sub_FFF10FAE(3,'\x01',0);
 }
 return uVar5;
}

/* @@ 0xFFF55150 sub_FFF55150 | 204B | ghidra | callers(2): sub_FFF2CE54, sub_FFF4B706 */
undefined4
sub_FFF55150(char param_1,undefined1 *param_2,byte *param_3,byte *param_4,undefined1 *param_5,
      undefined1 *param_6,undefined4 param_7)
{
 bool bVar2;
 undefined1 *puVar1;
 char cVar3;
 int iVar4;
 undefined4 uVar5;
 bVar2 = sub_FFF55D2C();
 uVar5 = 1;
 if (bVar2) {
  uVar5 = 0;
  if (param_1 != '\0') {
   DAT_0000f21a = 5;
   if (param_7._0_1_ == '\0') {
    _DAT_0000f1eb = *(undefined4 *)param_3;
    DAT_0000f1ef = *(undefined4 *)param_4;
   }
   else {
    sub_FFF4A428(&DAT_0000f1eb,param_3);
    sub_FFF4A49F((char *)&DAT_0000f1ef,param_4);
   }
   puVar1 = &DAT_0000f1f3;
   for (iVar4 = 3; iVar4 != 0; iVar4 = iVar4 + -1) {
    *puVar1 = *param_5;
    puVar1 = puVar1 + 1;
    param_5 = param_5 + 1;
   }
   puVar1 = &DAT_0000f1f6;
   for (iVar4 = 3; iVar4 != 0; iVar4 = iVar4 + -1) {
    *puVar1 = *param_6;
    puVar1 = puVar1 + 1;
    param_6 = param_6 + 1;
   }
   puVar1 = &DAT_0000f1f9;
   for (iVar4 = 0x10; iVar4 != 0; iVar4 = iVar4 + -1) {
    *puVar1 = *param_2;
    puVar1 = puVar1 + 1;
    param_2 = param_2 + 1;
   }
   DAT_0000f209 = 0;
   puVar1 = &DAT_0000f20a;
   for (iVar4 = 0x10; iVar4 != 0; iVar4 = iVar4 + -1) {
    *puVar1 = 0x20;
    puVar1 = puVar1 + 1;
   }
   sub_FFF55D71(&DAT_0000f282);
   DAT_0000f21b = 0;
   cVar3 = sub_FFF5BB70(0);
   DAT_0000f280 = DAT_0000f280 | 0x80;
   DAT_0000f21c = cVar3 + -1;
   sub_FFF3C0ED(0x7d);
  }
 }
 else if (param_1 != '\0') {
  sub_FFF10FAE(3,'\x01',0);
 }
 return uVar5;
}

/* @@ 0xFFF5521C sub_FFF5521C | 42B | ghidra | callers(1): sub_FFF386EA */
void sub_FFF5521C(void)
{
 int iVar1;
 undefined1 *puVar2;
 undefined1 *puVar3;
 DAT_0000f280 = DAT_0000f280 & 0x7f;
 iVar1 = sub_FFF5589B();
 if (iVar1 != 4) {
  sub_FFF55D02();
 }
 puVar2 = &DAT_0000f282;
 puVar3 = &DAT_0000f1eb;
 for (iVar1 = 0x1f; iVar1 != 0; iVar1 = iVar1 + -1) {
  *puVar2 = *puVar3;
  puVar2 = puVar2 + 1;
  puVar3 = puVar3 + 1;
 }
 sub_FFF3C0ED(0x7d);
 return;
}

/* @@ 0xFFF55246 sub_FFF55246 | 95B | ghidra | callers(1): sub_FFF3461A */
void sub_FFF55246(void)
{
 char cVar1;
 sub_FFF55DAF(&DAT_0000f1eb,DAT_0000f21b,DAT_0000f21c + '\x01',1);
 if (DAT_0000f21a == '\x05') {
  sub_FFF3BF6F();
 }
 else {
  DAT_0000f281 = DAT_0000f281 | 0x80;
 }
 if ((uint)DAT_0000f21b == (uint)DAT_0000f209) {
  cVar1 = sub_FFF5BB70((uint)DAT_0000f21b);
  if (cVar1 == '\0') {
   DAT_0000f21c = '\0';
  }
  else {
   DAT_0000f21c = DAT_0000f21c + '\x01';
  }
 }
 else {
  DAT_0000f21c = sub_FFF5BB70((uint)DAT_0000f209);
 }
 DAT_0000f21b = DAT_0000f209;
 return;
}

/* @@ 0xFFF552A5 sub_FFF552A5 | 27B | ghidra | callers(1): sub_FFF5573B */
void sub_FFF552A5(void)
{
 DAT_0000f21e = sub_FFF5BB70((uint)DAT_0000f21b);
 sub_FFF3C300(0x7b);
 return;
}

/* @@ 0xFFF552C0 sub_FFF552C0 | 44B | ghidra | callers(1): sub_FFF34640 */
void sub_FFF552C0(void)
{
 sub_FFF55DAF(&DAT_0000f1eb,DAT_0000f21b,(&DAT_0000f27c)[DAT_0000f21c & 3],0);
 DAT_0000f281 = DAT_0000f281 | 0x40;
 return;
}

/* @@ 0xFFF552EC sub_FFF552EC | 61B | ghidra | callers(1): sub_FFF5573B */
void sub_FFF552EC(void)
{
 char cVar1;
 uint uVar2;
 uVar2 = (uint)DAT_0000f209;
 if (uVar2 != DAT_0000f21b) {
  cVar1 = sub_FFF5BB70(uVar2);
  uVar2 = (uint)DAT_0000f209;
  DAT_0000f21c = cVar1 + -1;
 }
 DAT_0000f21b = (byte)uVar2;
 DAT_0000f21e = sub_FFF5BB70(uVar2);
 sub_FFF3C300(0x7b);
 return;
}

/* @@ 0xFFF55329 sub_FFF55329 | 38B | ghidra | callers(2): sub_FFF5534F, sub_FFF5537F */
byte sub_FFF55329(void)
{
 byte bVar1;
 char *pcVar2;
 bVar1 = 0;
 pcVar2 = &DAT_0000f27c;
 do {
  if (DAT_0000f21b == *pcVar2) {
   return bVar1;
  }
  bVar1 = bVar1 + 1;
  pcVar2 = pcVar2 + 1;
 } while (bVar1 < 4);
 return 0;
}

/* @@ 0xFFF5534F sub_FFF5534F | 48B | ghidra | callers(0):  */
undefined4 sub_FFF5534F(undefined1 *param_1,undefined1 *param_2)
{
 byte bVar2;
 undefined *puVar1;
 undefined1 *puVar3;
 int iVar4;
 bVar2 = sub_FFF55329();
 puVar1 = &DAT_0000f220 + (uint)bVar2 * 0x10;
 puVar3 = param_1;
 for (iVar4 = 0x10; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = *puVar3;
  puVar1 = puVar1 + 1;
  puVar3 = puVar3 + 1;
 }
 sub_FFF5B49D(DAT_0000f21b,param_1);
 *param_2 = 4;
 return 1;
}

/* @@ 0xFFF5537F sub_FFF5537F | 40B | ghidra | callers(1): sub_FFF3BA03 */
void sub_FFF5537F(void)
{
 byte bVar1;
 uint in_stack_fffffff8;
 bVar1 = sub_FFF55329();
 sub_FFF15617(0x16,0,&DAT_0000f220 + (uint)bVar1 * 0x10,0x10,in_stack_fffffff8 & 0xffffff,
       sub_FFF5534F);
 return;
}

/* @@ 0xFFF553A7 sub_FFF553A7 | 25B | ghidra | callers(0):  */
undefined4 sub_FFF553A7(undefined1 *param_1,undefined1 *param_2)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = &DAT_0000f1f9;
 for (iVar2 = 0x10; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = *param_1;
  puVar1 = puVar1 + 1;
  param_1 = param_1 + 1;
 }
 *param_2 = 4;
 return 1;
}

/* @@ 0xFFF553C0 sub_FFF553C0 | 33B | ghidra | callers(1): sub_FFF3BA07 */
void sub_FFF553C0(void)
{
 uint3 in_stack_fffffff9;
 sub_FFF15617(0x15,0,&DAT_0000f1f9,0x10,(uint)in_stack_fffffff9,sub_FFF553A7);
 return;
}

/* @@ 0xFFF553E1 sub_FFF553E1 | 42B | ghidra | callers(0):  */
undefined4 sub_FFF553E1(byte *param_1,undefined4 param_2,undefined3 param_3)
{
 undefined3 in_stack_fffffff5;
 char local_8;
 undefined3 uStack_7;
 undefined4 local_4;
 _local_8 = CONCAT13((char)param_3,param_3);
 sub_FFF2DAAE('\0',(ushort *)&local_4,param_1,&local_8,CONCAT13(1,in_stack_fffffff5));
 _DAT_0000f1eb = local_4;
 return 1;
}

/* @@ 0xFFF5540B sub_FFF5540B | 73B | ghidra | callers(1): sub_FFF3BA0B */
void sub_FFF5540B(void)
{
 undefined2 in_stack_ffffffe6;
 uint3 in_stack_fffffff1;
 uint uVar1;
 char local_c [4];
 byte abStack_8 [8];
 uVar1 = (uint)in_stack_fffffff1;
 sub_FFF2DAAE('\0',(ushort *)&DAT_0000f1eb,abStack_8,local_c,uVar1);
 sub_FFF1565A(0x17,DAT_0000c34d,abStack_8,(undefined1 *)0x0,CONCAT22(0x606,in_stack_ffffffe6),
       sub_FFF2DD58,sub_FFF553E1,CONCAT13(local_c[0],(int3)uVar1));
 return;
}

/* @@ 0xFFF55454 sub_FFF55454 | 42B | ghidra | callers(0):  */
undefined4 sub_FFF55454(byte *param_1,undefined4 param_2,undefined3 param_3)
{
 undefined3 in_stack_fffffff5;
 char local_8;
 undefined3 uStack_7;
 undefined4 local_4;
 _local_8 = CONCAT13((char)param_3,param_3);
 sub_FFF2DAAE('\x01',(ushort *)&local_4,param_1,&local_8,CONCAT13(1,in_stack_fffffff5));
 DAT_0000f1ef = local_4;
 return 1;
}

/* @@ 0xFFF5547E sub_FFF5547E | 73B | ghidra | callers(1): sub_FFF3BA0F */
void sub_FFF5547E(void)
{
 undefined2 in_stack_ffffffe6;
 uint3 in_stack_fffffff1;
 uint uVar1;
 char local_c [4];
 byte abStack_8 [8];
 uVar1 = (uint)in_stack_fffffff1;
 sub_FFF2DAAE('\x01',(ushort *)&DAT_0000f1ef,abStack_8,local_c,uVar1);
 sub_FFF1565A(0x18,DAT_0000c34d,abStack_8,(undefined1 *)0x0,CONCAT22(0x707,in_stack_ffffffe6),
       sub_FFF2DDAA,sub_FFF55454,CONCAT13(local_c[0],(int3)uVar1));
 return;
}

/* @@ 0xFFF554C7 sub_FFF554C7 | 236B | ghidra | callers(1): sub_FFF2C2D2 */
bool sub_FFF554C7(char param_1,uint param_2,char param_3)
{
 uint uVar1;
 bool bVar2;
 byte *pbVar3;
 int iVar4;
 byte local_28;
 char local_27;
 char local_26;
 char local_24;
 char local_23;
 char local_22;
 byte local_20 [4];
 sub_FFF395DA(&local_28);
 if (((DAT_0000f1f5 == 0x99) && (DAT_0000f1f4 == -0x67)) && (DAT_0000f1f3 == -0x67)) {
  DAT_0000f1f5 = local_28;
  DAT_0000f1f4 = local_27;
  DAT_0000f1f3 = local_26;
  bVar2 = true;
  goto LAB_fff5558c;
 }
 local_20[0] = DAT_0000f1f5;
 local_20[1] = DAT_0000f1f4;
 local_20[2] = DAT_0000f1f3;
 local_20[3] = 0;
 iVar4 = 4;
 pbVar3 = local_20;
 do {
  uVar1 = sub_FFF1A958((uint)*pbVar3);
  *pbVar3 = (byte)uVar1;
  iVar4 = iVar4 + -1;
  pbVar3 = pbVar3 + 1;
 } while (iVar4 != 0);
 bVar2 = sub_FFF2CCBC(local_20,param_3,param_2 & 0xff,param_1);
 if (((local_20[0] == 0) && (local_20[1] == '\x01')) && (local_20[2] == '\x01')) {
  uVar1 = 1;
LAB_fff5556b:
  sub_FFF2CCBC(local_20,'\x01',uVar1,'\x02');
 }
 else if (((local_20[0] == 99) && (local_20[1] == '\f')) && (local_20[2] == '\x1f')) {
  uVar1 = 0;
  goto LAB_fff5556b;
 }
 iVar4 = 4;
 pbVar3 = local_20;
 do {
  uVar1 = sub_FFF1A9C9((uint)*pbVar3);
  *pbVar3 = (byte)uVar1;
  iVar4 = iVar4 + -1;
  pbVar3 = pbVar3 + 1;
 } while (iVar4 != 0);
 DAT_0000f1f5 = local_20[0];
 DAT_0000f1f4 = local_20[1];
 DAT_0000f1f3 = local_20[2];
LAB_fff5558c:
 if (((DAT_0000f1f6 == -0x67) && (DAT_0000f1f7 == -0x67)) && (DAT_0000f1f8 == -0x67)) {
  DAT_0000f1f6 = local_24;
  DAT_0000f1f7 = local_23;
  DAT_0000f1f8 = local_22;
 }
 return bVar2;
}

/* @@ 0xFFF555B3 sub_FFF555B3 | 164B | ghidra | callers(1): sub_FFF2C2D2 */
bool sub_FFF555B3(char param_1,uint param_2,char param_3)
{
 byte bVar1;
 uint uVar2;
 bool bVar3;
 byte *pbVar4;
 byte *pbVar5;
 undefined1 *puVar6;
 int iVar7;
 undefined4 uVar8;
 char local_2c;
 char local_2b;
 char local_2a;
 char local_28;
 char local_27;
 char local_26;
 byte local_24 [4];
 sub_FFF395DA(&local_2c);
 if (((DAT_0000f1f6 == -0x67) && (DAT_0000f1f7 == -0x67)) && (DAT_0000f1f8 == -0x67)) {
  DAT_0000f1f6 = local_28;
  DAT_0000f1f7 = local_27;
  DAT_0000f1f8 = local_26;
  bVar3 = true;
 }
 else {
  iVar7 = 3;
  pbVar4 = (byte *)&DAT_0000f1f6;
  pbVar5 = local_24;
  do {
   bVar1 = *pbVar4;
   pbVar4 = pbVar4 + 1;
   uVar8 = 0xfff55601;
   uVar2 = sub_FFF1A958((uint)bVar1);
   *pbVar5 = (byte)uVar2;
   iVar7 = iVar7 + -1;
   pbVar5 = pbVar5 + 1;
  } while (iVar7 != 0);
  bVar3 = sub_FFF2CD5F(local_24,param_3,param_2 & 0xff,param_1,CONCAT13(1,(int3)uVar8));
  iVar7 = 3;
  pbVar5 = local_24;
  puVar6 = &DAT_0000f1f6;
  do {
   bVar1 = *pbVar5;
   pbVar5 = pbVar5 + 1;
   uVar2 = sub_FFF1A9C9((uint)bVar1);
   *puVar6 = (char)uVar2;
   iVar7 = iVar7 + -1;
   puVar6 = puVar6 + 1;
  } while (iVar7 != 0);
 }
 if (((DAT_0000f1f5 == -0x67) && (DAT_0000f1f4 == -0x67)) && (DAT_0000f1f3 == -0x67)) {
  DAT_0000f1f5 = local_2c;
  DAT_0000f1f4 = local_2b;
  DAT_0000f1f3 = local_2a;
 }
 return bVar3;
}

/* @@ 0xFFF55657 sub_FFF55657 | 19B | ghidra | callers(1): sub_FFF3B383 */
void sub_FFF55657(void)
{
 DAT_0000f21d = DAT_0000f21c;
 sub_FFF55069();
 sub_FFF14587('\x01');
 return;
}

/* @@ 0xFFF5566A sub_FFF5566A | 78B | ghidra | callers(1): sub_FFF38754 */
void sub_FFF5566A(void)
{
 sub_FFF5B624(DAT_0000f21b,(&DAT_0000f27c)[DAT_0000f21c & 3]);
 sub_FFF3C300(0x7b);
 DAT_0000f21e = sub_FFF5BB70((uint)DAT_0000f21b);
 if (((int)DAT_0000f21e <= (int)(uint)DAT_0000f21c) &&
  (DAT_0000f21c = DAT_0000f21e - 1, DAT_0000f21e == 0)) {
  DAT_0000f21c = 0;
 }
 sub_FFF55CC7(&DAT_0000f27c,DAT_0000f21c);
 sub_FFF55069();
 sub_FFF3B2DB();
 return;
}

/* @@ 0xFFF556B8 sub_FFF556B8 | 91B | ghidra | callers(1): sub_FFF3878C */
void sub_FFF556B8(void)
{
 int iVar1;
 byte bVar2;
 iVar1 = sub_FFF5589B();
 sub_FFF5B651(DAT_0000f21b);
 DAT_0000f21c = 0;
 if (iVar1 != 6) {
  if (iVar1 == 2) {
   DAT_0000f21e = sub_FFF5BB70((uint)DAT_0000f21b);
   sub_FFF55CC7(&DAT_0000f27c,DAT_0000f21c);
   sub_FFF55069();
   sub_FFF3B2DB();
  }
  return;
 }
 bVar2 = DAT_0000f21b;
 while (iVar1 = sub_FFF55CB0((uint)bVar2), iVar1 != 0) {
  bVar2 = bVar2 - 1;
 }
 DAT_0000f21b = bVar2;
 sub_FFF55093();
 sub_FFF3B28F();
 return;
}

/* @@ 0xFFF55713 sub_FFF55713 | 25B | ghidra | callers(1): sub_FFF5572C */
void sub_FFF55713(void)
{
 if (DAT_0000f21a == '\x05') {
  sub_FFF55051();
 }
 sub_FFF3C300(0x7d);
 sub_FFF3BF6F();
 return;
}

/* @@ 0xFFF5572C sub_FFF5572C | 15B | ghidra | callers(0):  */
undefined4 sub_FFF5572C(undefined1 *param_1)
{
 sub_FFF55713();
 *param_1 = 4;
 return 2;
}

/* @@ 0xFFF5573B sub_FFF5573B | 31B | ghidra | callers(1): sub_FFF57EA9 */
void sub_FFF5573B(void)
{
 if ((DAT_0000f281 & 0x80) != 0) {
  sub_FFF552A5();
  DAT_0000f281 = DAT_0000f281 & 0x7f;
 }
 if ((DAT_0000f281 & 0x40) != 0) {
  sub_FFF552EC();
  DAT_0000f281 = DAT_0000f281 & 0xbf;
 }
 return;
}

/* @@ 0xFFF5575A sub_FFF5575A | 3B | ghidra | callers(1): sub_FFF3B325 */
void sub_FFF5575A(void)
{
 sub_FFF55D02();
 return;
}

/* @@ 0xFFF5575D sub_FFF5575D | 191B | ghidra | callers(0):  */
bool sub_FFF5575D(undefined1 param_1)
{
 byte bVar1;
 int iVar2;
 bool bVar3;
 undefined2 local_14;
 iVar2 = sub_FFF5589B();
 bVar3 = true;
 if ((DAT_0000f21a == '\x01') || (DAT_0000f21a == '\x02')) {
  local_14 = *(ushort *)(&DAT_fff8d390 + iVar2 * 2) | 0xffbf;
 }
 else {
  local_14 = *(ushort *)(&DAT_fff8d390 + iVar2 * 2) | 0x40;
 }
 bVar1 = DAT_0000f21e;
 switch(param_1) {
 case 0x35:
  bVar3 = (local_14 & 0x8000) != 0;
  if (DAT_0000f21a == '\x04') goto joined_r0xfff55821;
  break;
 case 0x36:
  local_14._1_1_ = local_14._0_1_;
  goto LAB_fff55841;
 case 0x37:
  bVar3 = (local_14 & 0x2000) != 0;
  goto joined_r0xfff55821;
 case 0x38:
  if ((DAT_0000f21b != 0) && (DAT_0000f21b < 0x1b)) {
   return (local_14 & 0x1000) != 0;
  }
  break;
 case 0x39:
  bVar3 = (local_14 & 0x800) != 0;
  goto joined_r0xfff55821;
 case 0x3a:
  bVar3 = (local_14 & 0x400) != 0;
  goto joined_r0xfff55821;
 case 0x3b:
  bVar3 = (local_14 & 0x200) != 0;
  if (DAT_0000f21b < 0x1b) {
   iVar2 = sub_FFF5589B();
   bVar1 = DAT_0000f21e;
   if (iVar2 != 2) {
    return bVar3;
   }
   goto joined_r0xfff55821;
  }
  break;
 case 0x3c:
  bVar3 = (local_14 & 0x100) != 0;
  bVar1 = DAT_0000f280 & 0x80;
joined_r0xfff55821:
  if (bVar1 != 0) {
   return bVar3;
  }
  break;
 case 0x3d:
  if ((DAT_0000f280 & 0x80) == 0) {
   return (local_14 & 0x80) != 0;
  }
  break;
 case 0x3e:
LAB_fff55841:
  bVar3 = ((byte)local_14 & 0x40) != 0;
 default:
  goto switchD_fff557ac_default;
 }
 bVar3 = true;
switchD_fff557ac_default:
 return bVar3;
}

/* @@ 0xFFF557AE sub_FFF557AE | 146B | ghidra | callers(0):  */
bool sub_FFF557AE(void)
{
 int in_R4;
 bool bVar1;
 byte unaff_retaddr;
 bVar1 = (unaff_retaddr & 0x80) != 0;
 if ((in_R4 != 4) || (DAT_0000f21e == '\0')) {
  bVar1 = true;
 }
 return bVar1;
}

/* @@ 0xFFF5583B sub_FFF5583B | 8B | ghidra | callers(1): sub_FFF557AE */
bool sub_FFF5583B(void)
{
 byte unaff_retaddr;
 return (unaff_retaddr & 0x40) != 0;
}

/* @@ 0xFFF55848 sub_FFF55848 | 18B | ghidra | callers(1): sub_FFF5585A */
ushort sub_FFF55848(uint param_1)
{
 return *(ushort *)(&DAT_fff8d390 + (param_1 & 0xff) * 2) | 0x3f;
}

/* @@ 0xFFF5585A sub_FFF5585A | 23B | ghidra | callers(1): sub_FFF37194 */
undefined4 sub_FFF5585A(void)
{
 uint uVar1;
 ushort uVar2;
 undefined4 uVar3;
 uVar1 = sub_FFF5589B();
 uVar2 = sub_FFF55848(uVar1);
 uVar3 = 0;
 if (uVar2 != 0xffff) {
  uVar3 = 6;
 }
 return uVar3;
}

