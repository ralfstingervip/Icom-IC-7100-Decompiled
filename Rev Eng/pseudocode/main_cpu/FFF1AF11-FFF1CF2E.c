/* @@ 0xFFF1AF11 sub_FFF1AF11 | 59B | ghidra | callers(10): sub_FFF48938, sub_FFF48A73, sub_FFF49CD3, sub_FFF49F0F, sub_FFF4AA7D */
undefined4 sub_FFF1AF11(char *param_1,byte *param_2,uint param_3)
{
 byte bVar1;
 uint uVar2;
 uVar2 = 0;
 while( true ) {
  if ((uVar2 & 0xff) == param_3) {
   return 0;
  }
  bVar1 = *param_2;
  param_2 = param_2 + 1;
  if ((bVar1 < 0x30) || (0x39 < bVar1)) break;
  if ((uVar2 & 1) == 0) {
   *param_1 = (bVar1 - 0x30) * '\n';
  }
  else {
   *param_1 = *param_1 + (bVar1 - 0x30);
   param_1 = param_1 + 1;
  }
  uVar2 = (uVar2 & 0xff) + 1;
 }
 return 0xffffffff;
}

/* @@ 0xFFF1AF4C sub_FFF1AF4C | 18B | ghidra | callers(7): sub_FFF5D17C, sub_FFF5DD10, sub_FFF5F3E3, sub_FFF5FF4D, sub_FFF60606 */
byte sub_FFF1AF4C(byte param_1)
{
 if ((0x60 < param_1) && (param_1 < 0x7b)) {
  param_1 = param_1 - 0x20;
 }
 return param_1;
}

/* @@ 0xFFF1AF5E sub_FFF1AF5E | 763B | ghidra | callers(0):  */
void sub_FFF1AF5E(double *param_1,double *param_2,double *param_3,int param_4)
{
 int iVar1;
 double dVar2;
 double dVar3;
 double dVar4;
 double a1;
 double a1_00;
 double a2;
 double a2_00;
 double a2_01;
 double a2_02;
 double a2_03;
 undefined4 local_7c;
 undefined4 local_78;
 undefined4 local_74;
 undefined4 local_70;
 undefined4 local_6c;
 undefined4 local_68;
 undefined8 local_64;
 if (param_4 == 2) {
  local_7c = 0x40aef667;
  local_78 = 0x6c8b4396;
  local_74 = 0x40aedbd3;
  local_70 = 0xf7ced917;
  local_6c = 0x40aee91e;
  local_68 = 0x353f7cee;
 }
 else if (param_4 == 1) {
  local_7c = 0x40aae7d7;
  local_78 = 0xa3d70a4;
  local_74 = 0x40aad0be;
  local_70 = 0xf9db22d1;
  local_6c = 0x40aadc4b;
  local_68 = 0x43958106;
 }
 else {
  local_7c = 0x40b8ea23;
  local_78 = 0xd70a3d71;
  local_74 = 0x40b8d4c1;
  local_70 = 0x47ae147b;
  local_6c = 0x40b8df72;
  local_68 = 0xb020c49c;
 }
 local_64 = sub_FFF7B834(param_2[1],param_3[1]);
 iVar1 = sub_FFF7BBF0(10800.0,local_64);
 if (iVar1 != 0) {
  local_64 = sub_FFF7B834(21600.0,local_64);
 }
 iVar1 = sub_FFF7BBF0(local_64,-10800.0);
 if (iVar1 != 0) {
  local_64 = sub_FFF7B834(-21600.0,local_64);
 }
 dVar2 = sub_FFF7BD59(*param_3,3.141592654);
 dVar2 = sub_FFF7B729(dVar2,10800.0);
 dVar3 = sub_FFF7BD59(*param_2,3.141592654);
 dVar3 = sub_FFF7B729(dVar3,10800.0);
 dVar4 = sub_FFF7BD59(local_64,3.141592654);
 dVar4 = sub_FFF7B729(dVar4,10800.0);
 a1 = sub_FFF7B389(dVar2);
 a1_00 = sub_FFF7B4D3(dVar2);
 a2 = sub_FFF7B389(dVar3);
 a2_00 = sub_FFF7B4D3(dVar3);
 a2_01 = sub_FFF7B389(dVar4);
 a2_02 = sub_FFF7B4D3(dVar4);
 dVar2 = sub_FFF7BD59(a1_00,a2_00);
 dVar3 = sub_FFF7BD59(a1,a2);
 dVar3 = sub_FFF7BD59(dVar3,a2_01);
 dVar2 = sub_FFF7B83B(dVar2,dVar3);
 a2_03 = sub_FFF7ADB7(dVar2);
 dVar4 = *param_3;
 dVar3 = *param_3;
 dVar2 = *param_3;
 iVar1 = sub_FFF7BBF0(-1350000.0,*param_3);
 if ((iVar1 == 0) || (iVar1 = sub_FFF7BBF0(dVar2,1350000.0), iVar1 == 0)) {
  iVar1 = sub_FFF7BBF0(dVar3,-4050000.0);
  if ((iVar1 == 0) && (iVar1 = sub_FFF7BBF0(4050000.0,dVar4), iVar1 == 0)) {
   local_64 = (double)CONCAT44(local_6c,local_68);
  }
  else {
   local_64 = (double)CONCAT44(local_74,local_70);
  }
 }
 else {
  local_64 = (double)CONCAT44(local_7c,local_78);
 }
 dVar2 = sub_FFF7BD59(local_64,a2_03);
 *param_1 = dVar2;
 dVar2 = sub_FFF7BD59(a2,a2_02);
 dVar3 = sub_FFF7BD59(a1,a2_00);
 dVar4 = sub_FFF7BD59(a1_00,a2);
 dVar4 = sub_FFF7BD59(dVar4,a2_01);
 dVar3 = sub_FFF7B834(dVar3,dVar4);
 dVar2 = sub_FFF7B729(dVar2,dVar3);
 dVar2 = sub_FFF7AFB4(dVar2);
 dVar2 = sub_FFF7BD59(dVar2,180.0);
 dVar2 = sub_FFF7B729(dVar2,3.141592654);
 param_1[1] = dVar2;
 iVar1 = sub_FFF7BBF0(dVar2,0.0);
 if (iVar1 != 0) {
  dVar2 = sub_FFF7B83B(dVar2,360.0);
  param_1[1] = dVar2;
 }
 return;
}

/* @@ 0xFFF1B259 sub_FFF1B259 | 29B | ghidra | callers(7): sub_FFF08AFC, sub_FFF17B1A, sub_FFF56ED0, sub_FFF56F0B, sub_FFF56F36 */
char sub_FFF1B259(char *param_1,char param_2,char param_3)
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

/* @@ 0xFFF1B276 sub_FFF1B276 | 91B | ghidra | callers(2): sub_FFF25044, sub_FFF2507E | strings: 0123456789ABCDEF O123456789ABCDEF 012345 */
void sub_FFF1B276(undefined4 *param_1,char param_2)
{
 byte bVar1;
 byte bVar2;
 byte bVar3;
 byte *pbVar4;
 uint uVar5;
 char cVar6;
 char *pcVar7;
 char *pcVar8;
 bVar1 = *(byte *)((int)param_1 + 10);
 bVar3 = *(byte *)(param_1 + 2);
 pbVar4 = (byte *)*param_1;
 cVar6 = *(char *)((int)param_1 + 9);
 pcVar7 = (char *)param_1[1];
 do {
  if (bVar3 == 0) {
   bVar2 = *pbVar4;
   pbVar4 = pbVar4 + 1;
   uVar5 = bVar2 & 0xf;
  }
  else {
   uVar5 = (int)(uint)*pbVar4 >> 4;
  }
  if (((uVar5 == 0) && (cVar6 == '\0')) && (param_2 != '\x01')) {
   uVar5 = 0x10;
  }
  else {
   cVar6 = '\x01';
  }
  param_2 = param_2 + -1;
  pcVar8 = pcVar7 + 1;
  *pcVar7 = "0123456789ABCDEF O123456789ABCDEF 0123456789       O123456789       "
       [uVar5 + (uint)bVar1 * 0x11];
  bVar3 = bVar3 ^ 1;
  pcVar7 = pcVar8;
 } while (param_2 != '\0');
 *param_1 = pbVar4;
 param_1[1] = pcVar8;
 *(byte *)(param_1 + 2) = bVar3;
 *(char *)((int)param_1 + 9) = cVar6;
 return;
}

/* @@ 0xFFF1B2D1 sub_FFF1B2D1 | 8B | ghidra | callers(2): sub_FFF0F37D, sub_FFF0F3EF */
void sub_FFF1B2D1(undefined1 *param_1,undefined4 param_2)
{
 *param_1 = (char)((uint)param_2 >> 8);
 param_1[1] = (char)param_2;
 return;
}

/* @@ 0xFFF1B2D9 sub_FFF1B2D9 | 12B | ghidra | callers(2): sub_FFF0F37D, sub_FFF0F3EF */
undefined2 sub_FFF1B2D9(undefined2 *param_1)
{
 return *param_1;
}

/* @@ 0xFFF1B2E5 sub_FFF1B2E5 | 22B | ghidra | callers(0):  */
uint sub_FFF1B2E5(int param_1,uint param_2)
{
 uint uVar1;
 uVar1 = (uint)*(byte *)(param_1 + ((int)(param_2 & 0xff) >> 1));
 if ((param_2 & 1) == 0) {
  uVar1 = (int)uVar1 >> 4;
 }
 else {
  uVar1 = uVar1 & 0xf;
 }
 return uVar1;
}

/* @@ 0xFFF1B2FB sub_FFF1B2FB | 32B | ghidra | callers(2): sub_FFF2B021, sub_FFF3F9EA */
void sub_FFF1B2FB(int param_1,uint param_2,byte param_3)
{
 byte *pbVar1;
 byte bVar2;
 byte bVar3;
 pbVar1 = (byte *)(param_1 + ((int)(param_2 & 0xff) >> 1));
 bVar2 = *pbVar1;
 if ((param_2 & 1) == 0) {
  bVar2 = bVar2 & 0xf;
  bVar3 = param_3 << 4;
 }
 else {
  bVar2 = bVar2 & 0xf0;
  bVar3 = param_3 & 0xf;
 }
 *pbVar1 = bVar2 | bVar3;
 return;
}

/* @@ 0xFFF1B31B sub_FFF1B31B | 17B | ghidra | callers(2): sub_FFF57BF7, sub_FFF57C08 */
uint sub_FFF1B31B(int param_1,uint param_2)
{
 return (int)(uint)*(byte *)(param_1 + ((int)param_2 >> 2)) >> ((param_2 & 3) << 1) & 3;
}

/* @@ 0xFFF1B32C sub_FFF1B32C | 35B | ghidra | callers(1): sub_FFF57BD6 */
void sub_FFF1B32C(int param_1,uint param_2,uint param_3)
{
 byte *pbVar1;
 pbVar1 = (byte *)(param_1 + ((int)param_2 >> 2));
 *pbVar1 = *pbVar1 & (&DAT_fff9b08b)[param_2 & 3] |
      (byte)((param_3 & 0xff) << ((param_2 & 3) << 1));
 return;
}

/* @@ 0xFFF1B34F sub_FFF1B34F | 27B | ghidra | callers(0):  */
uint sub_FFF1B34F(char *param_1,uint param_2)
{
 char cVar1;
 uint uVar2;
 if (param_1 == (char *)0x0) {
  return 0;
 }
 for (uVar2 = 0; (cVar1 = *param_1, param_1 = param_1 + 1, cVar1 != '\0' && (uVar2 < param_2));
   uVar2 = uVar2 + 1) {
 }
 return uVar2;
}

/* @@ 0xFFF1B36A sub_FFF1B36A | 29B | ghidra | callers(21): sub_FFF11B43, sub_FFF11BCD, sub_FFF11C20, sub_FFF11C5D, sub_FFF15FF2 */
uint sub_FFF1B36A(int param_1,uint param_2)
{
 char *pcVar1;
 uint uVar2;
 uVar2 = param_2 & 0xff;
 for (pcVar1 = (char *)(param_1 + (uVar2 - 1));
   (uVar2 = uVar2 & 0xff, uVar2 != 0 && (*pcVar1 == ' ')); pcVar1 = pcVar1 + -1) {
  uVar2 = uVar2 - 1;
 }
 return uVar2;
}

/* @@ 0xFFF1B387 sub_FFF1B387 | 91B | ghidra | callers(24): sub_FFF0F1D8, sub_FFF0F289, sub_FFF11420, sub_FFF11C5D, sub_FFF1208F */
uint sub_FFF1B387(int param_1,uint param_2,char param_3)
{
 uint uVar1;
 uint uVar2;
 int iVar3;
 uint uVar4;
 uint uVar5;
 byte *pbVar6;
 uVar1 = param_2 & 0xff;
 uVar5 = 0;
 uVar4 = 0;
 while (uVar2 = uVar4 & 0xff, uVar2 < uVar1) {
  pbVar6 = (byte *)(param_1 + uVar2);
  iVar3 = sub_FFF1B3E2(pbVar6);
  uVar4 = uVar2 + 1;
  if (iVar3 == 0) {
   if (*pbVar6 != 0x20) {
    uVar5 = uVar4;
   }
  }
  else {
   if ((param_3 != '\x01') || (iVar3 = sub_FFF7B5FB((char *)pbVar6,&DAT_fff9e2f8,2), iVar3 != 0))
   {
    uVar5 = uVar2 + 2;
   }
   uVar4 = uVar2 + 2;
  }
 }
 uVar5 = uVar5 & 0xff;
 return (uVar5 < uVar1) * uVar5 + (uVar5 >= uVar1) * uVar1 & 0xff;
}

/* @@ 0xFFF1B3E2 sub_FFF1B3E2 | 29B | ghidra | callers(8): sub_FFF15D58, sub_FFF15DD7, sub_FFF15E38, sub_FFF15F59, sub_FFF15FF2 */
undefined4 sub_FFF1B3E2(byte *param_1)
{
 byte bVar1;
 undefined4 uVar2;
 bVar1 = *param_1;
 uVar2 = 0;
 if ((0x80 < bVar1) && ((bVar1 < 0xa0 || ((0xdf < bVar1 && (bVar1 < 0xf0)))))) {
  uVar2 = 1;
 }
 return uVar2;
}

/* @@ 0xFFF1B3FF sub_FFF1B3FF | 48B | ghidra | callers(1): sub_FFF03751 */
undefined4 sub_FFF1B3FF(ushort param_1,ushort *param_2,byte param_3,byte *param_4,ushort *param_5)
{
 ushort uVar1;
 byte bVar2;
 bVar2 = 0;
 do {
  uVar1 = *param_2;
  param_2 = param_2 + 1;
  if (param_1 <= uVar1) {
   *param_4 = bVar2;
   *param_5 = param_1;
   return 0;
  }
  bVar2 = bVar2 + 1;
  param_1 = param_1 - (uVar1 + 1);
 } while (bVar2 <= param_3);
 return 1;
}

/* @@ 0xFFF1B42F sub_FFF1B42F | 21B | ghidra | callers(1): sub_FFF039D9 */
short sub_FFF1B42F(short param_1,short param_2,short *param_3)
{
 short sVar1;
 short sVar2;
 sVar2 = param_1 + param_2;
 for (; param_1 != 0; param_1 = param_1 + -1) {
  sVar1 = *param_3;
  param_3 = param_3 + 1;
  sVar2 = sVar2 + sVar1;
 }
 return sVar2;
}

/* @@ 0xFFF1B444 sub_FFF1B444 | 55B | ghidra | callers(2): sub_FFF161C6, sub_FFF2C025 */
short sub_FFF1B444(ushort param_1,ushort param_2,ushort param_3,int param_4)
{
 ushort uVar1;
 short sVar2;
 if (param_4 == 0) {
  uVar1 = param_1 - 1;
  if ((param_1 < uVar1) || (uVar1 < param_2)) {
   uVar1 = param_2;
  }
  sVar2 = (param_3 < uVar1) * param_3 + (param_3 >= uVar1) * uVar1;
 }
 else {
  uVar1 = param_1 + 1;
  if ((uVar1 < param_1) || (param_3 < uVar1)) {
   uVar1 = param_3;
  }
  sVar2 = (uVar1 < param_2) * param_2 + (uVar1 >= param_2) * uVar1;
 }
 return sVar2;
}

/* @@ 0xFFF1B47B sub_FFF1B47B | 57B | ghidra | callers(1): sub_FFF36FF1 */
char sub_FFF1B47B(byte *param_1,byte param_2,byte param_3,char param_4,undefined4 param_5)
{
 byte bVar1;
 bVar1 = *param_1;
 if (param_4 == '\0') {
  if (bVar1 <= param_2) {
   if (param_5._0_1_ == '\0') {
    return '\x01';
   }
   *param_1 = param_3;
   return '\0';
  }
  bVar1 = bVar1 - 1;
 }
 else {
  if (param_3 <= bVar1) {
   if (param_5._0_1_ == '\0') {
    return '\0';
   }
   *param_1 = param_2;
   return param_4;
  }
  bVar1 = bVar1 + 1;
 }
 *param_1 = bVar1;
 return param_4;
}

/* @@ 0xFFF1B4B4 sub_FFF1B4B4 | 47B | ghidra | callers(1): sub_FFF6BFEE */
void sub_FFF1B4B4(char *param_1,uint param_2)
{
 int iVar1;
 byte abStack_c [8];
 sub_FFF1AA0A((int)abStack_c,param_2,5);
 sub_FFF1ACD2(param_1,abStack_c,5);
 iVar1 = 3;
 do {
  if (*param_1 != '0') {
   return;
  }
  *param_1 = ' ';
  iVar1 = iVar1 + -1;
  param_1 = param_1 + 1;
 } while (iVar1 != 0);
 return;
}

/* @@ 0xFFF1B4E3 sub_FFF1B4E3 | 175B | ghidra | callers(6): sub_FFF0911D, sub_FFF2CC47, sub_FFF2CCBC, sub_FFF30325, sub_FFF323C2 */
int sub_FFF1B4E3(uint param_1,uint param_2,uint param_3)
{
 undefined1 *puVar1;
 undefined1 *puVar2;
 int iVar3;
 uint uVar4;
 uint uStack_40;
 undefined1 auStack_3c [4];
 int local_38;
 puVar1 = auStack_3c;
 puVar2 = &DAT_fff9e2fb;
 for (iVar3 = 0x30; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = puVar2 + 1;
 }
 if (((0x76c < param_1) && (param_2 != 0)) && (param_2 < 0xd)) {
  if (param_2 == 2) {
   iVar3 = 1;
   if ((((param_1 & 3) != 0) || (param_1 == (param_1 / 100) * 100)) &&
    (param_1 != (param_1 / 400) * 400)) {
    iVar3 = 0;
   }
   uVar4 = local_38 + iVar3;
  }
  else {
   uVar4 = *(uint *)(auStack_3c + param_2 * 4 + -4);
  }
  if ((param_3 != 0) && (param_3 <= uVar4)) {
   if ((param_2 == 1) || (param_2 == 2)) {
    param_1 = param_1 - 1;
    param_2 = param_2 + 0xc;
   }
   return ((((param_1 >> 2) + param_1) - param_1 / 100) + param_1 / 400 + (param_2 * 0xd + 8) / 5
      + param_3) % 7 + 1;
  }
 }
 return 0;
}

/* @@ 0xFFF1B592 sub_FFF1B592 | 102B | ghidra | callers(3): sub_FFF2FB0D, sub_FFF2FD51, sub_FFF6C4CA */
uint sub_FFF1B592(uint param_1,uint param_2,char param_3,char param_4)
{
 uint uVar1;
 uVar1 = 0;
 if (((param_1 != 0) && (param_1 != param_2)) && (param_3 != param_4)) {
  if (param_3 == '\0') {
   uVar1 = param_1 * 1000;
  }
  else if (param_3 == '\x01') {
   uVar1 = param_1 * 0x73c;
  }
  else if (param_3 == '\x02') {
   uVar1 = param_1 * 0x649;
  }
  else {
   param_4 = ' ';
  }
  if (param_4 == '\0') {
   param_1 = uVar1 / 1000;
  }
  else if (param_4 == '\x01') {
   param_1 = uVar1 / 0x73c;
  }
  else if (param_4 == '\x02') {
   param_1 = uVar1 / 0x649;
  }
  else {
   param_1 = param_2;
  }
 }
 return param_1;
}

/* @@ 0xFFF1B5F8 sub_FFF1B5F8 | 26B | ghidra | callers(2): sub_FFF0644B, sub_FFF1B771 */
void sub_FFF1B5F8(void)
{
 byte bVar1;
 DAT_0000370a = 0;
 do {
  bVar1 = DAT_0008c048;
 } while ((bVar1 & 0x40) == 0);
 return;
}

/* @@ 0xFFF1B612 sub_FFF1B612 | 351B | ghidra | callers(1): sub_FFF42FC7 */
void sub_FFF1B612(void)
{
 bool bVar1;
 bool bVar2;
 bool bVar3;
 byte bVar4;
 char cVar5;
 int iVar6;
 uint uVar7;
 bool bVar8;
 bool bVar9;
 sub_FFF1C947();
 sub_FFF1C961(DAT_0000d613 == '\0');
 sub_FFF1C9EF();
 sub_FFF024A2(100);
 sub_FFF1753A();
 sub_FFF1D455();
 bVar3 = false;
 DAT_0000aaf8 = 0;
 iVar6 = sub_FFF1D575();
 bVar1 = false;
 bVar2 = false;
 if (((((iVar6 != 0) || (uVar7 = sub_FFF1D5ED(), uVar7 == 0)) ||
   (iVar6 = sub_FFF1D620(), iVar6 == 0)) ||
   ((uVar7 = sub_FFF1D541(), uVar7 != 0 || (bVar9 = sub_FFF0D6E7(), bVar9)))) ||
  (bVar9 = sub_FFF1D658(-1), bVar9)) {
  bVar2 = true;
 }
 bVar9 = true;
 if (DAT_0000d613 != '\x01') {
  bVar4 = WDT_RSTCSR_WINA._1_1_;
  if ((bVar4 & 0x80) == 0) {
   bVar9 = false;
   if (!bVar2) {
    bVar9 = (DAT_0000d610 & 0x80) != 0;
   }
  }
  else {
   cVar5 = DAT_0008c289;
   if (cVar5 == '\0') {
    bVar9 = true;
   }
   else {
    cVar5 = DAT_0008c289;
    bVar8 = (DAT_0000d610 & 0x80) != 0;
    bVar9 = cVar5 != '\x03' && bVar8;
    bVar3 = true;
    if (cVar5 == '\x03' || !bVar8) goto LAB_fff1b6cf;
   }
   bVar1 = true;
  }
 }
LAB_fff1b6cf:
 bVar8 = false;
 DAT_0000d612 = '\0';
 if ((bVar9) && (bVar4 = DAT_0008c043, (bVar4 & 0x10) == 0)) {
  bVar8 = true;
  DAT_0000d612 = '\x01';
 }
 if ((bVar1) && (!bVar8)) {
  sub_FFF024A2(0xfa);
  sub_FFF024A2(0xfa);
  sub_FFF024A2(0xfa);
  sub_FFF024A2(0xfa);
 }
 if (bVar2) {
  DAT_0000c31c = 5;
  DAT_0000c31d = 0x88;
  DAT_0000c31e = 1;
  DAT_00008a38 = 5;
 }
 else {
  sub_FFF06E59();
 }
 uVar7 = sub_FFF06CA3();
 if ((bVar3) || (DAT_0000d612 != '\0')) {
  WDT_RSTCSR_WINA = 0x5a1f;
  WDT_RSTCSR_WINA = 0xa500;
  DAT_0008c289 = 2;
 }
 if ((bVar9) && (DAT_0000d612 == '\0')) {
  sub_FFF1C0A5();
  return;
 }
 sub_FFF1CF43(uVar7);
 return;
}

/* @@ 0xFFF1B771 sub_FFF1B771 | 576B | ghidra | callers(1): sub_FFF1C0A5 */
void sub_FFF1B771(void)
{
 byte bVar1;
 uint uVar2;
 char cVar5;
 int iVar3;
 bool bVar6;
 undefined4 uVar4;
 DAT_0000aaf9 = 1;
 uVar2 = sub_FFF1D385();
 bVar1 = DAT_0000d610;
 DAT_0000d610 = bVar1 | 0x80;
 sub_FFF1D47D(uVar2);
 sub_FFFFE037();
 sub_FFF188B6();
 sub_FFF024A2(200);
 sub_FFF024A2(100);
 sub_FFF40421();
 sub_FFF3DC73();
 sub_FFF3DBFB();
 sub_FFF34B41();
 sub_FFF1392D();
 sub_FFF52592();
 sub_FFF3FDAC();
 sub_FFF42F80();
 sub_FFF392A5();
 sub_FFF44BE2();
 sub_FFF4553F();
 bVar1 = DAT_0008c027;
 DAT_0008c027 = bVar1 & 0xef;
 DAT_0000da2b = 0;
 do {
  bVar1 = DAT_0000da2b;
 } while (bVar1 < 0x4b);
 sub_FFF362FF();
 sub_FFF36356();
 DAT_0000aaf6 = 0;
 sub_FFF3DCE6();
 sub_FFF024A2(100);
 bVar1 = DAT_0008c029;
 DAT_0008c029 = bVar1 & 0xfd;
 bVar1 = DAT_0008c029;
 DAT_0008c029 = bVar1 | 4;
 sub_FFF024A2(1);
 sub_FFF35FF2();
 sub_FFF1B5F8();
 sub_FFF1244D();
 sub_FFF1374C();
 sub_FFF137C6();
 sub_FFF13AA0();
 sub_FFF4555A();
 sub_FFF44D6E(1);
 sub_FFF458BE();
 sub_FFF292D1();
 uVar2 = sub_FFF1D541();
 if (uVar2 != 0) {
  sub_FFF1D4EB();
  sub_FFF29342();
  sub_FFF04AF0();
  sub_FFF04A69('\x01');
  sub_FFF1D4A7();
 }
 sub_FFF04A25();
 sub_FFF1CB43();
 DAT_0000da2b = 0;
 while ((cVar5 = sub_FFF45D6D(), cVar5 == '\0' && (bVar1 = DAT_0000da2b, bVar1 < 0xfa))) {
  sub_FFF458BE();
  sub_FFF4577C();
 }
 sub_FFF4E675();
 sub_FFF05BBC();
 sub_FFF05CFB();
 sub_FFF3D96E();
 sub_FFF24496();
 sub_FFF57060(&DAT_0000d05c);
 sub_FFF5A5EE();
 bVar1 = DAT_00008912;
 DAT_00008912 = bVar1 & 0xfd;
 sub_FFF0546D();
 sub_FFF143A6();
 sub_FFF180A2();
 DAT_0000aaf2 = 0;
 DAT_0000aaf3 = 0;
 iVar3 = sub_FFF2927C();
 if (iVar3 == 0) {
  iVar3 = sub_FFF1C2DF();
  DAT_0000aaf2 = (char)iVar3;
  if ((((iVar3 == 0) && (iVar3 = sub_FFF1D575(), iVar3 == 0)) && (bVar6 = sub_FFF0D6E7(), !bVar6))
   && (bVar6 = sub_FFF1D658(-1), !bVar6)) {
   iVar3 = sub_FFF1C302();
   DAT_0000aaf3 = (char)iVar3;
   if ((iVar3 == 0) && (uVar2 = sub_FFF1D5ED(), uVar2 != 0)) {
    iVar3 = sub_FFF1D620();
    if (iVar3 == 0) {
     sub_FFF1C74E();
    }
   }
   else {
    sub_FFF18C26();
    sub_FFF1C739();
   }
   goto LAB_fff1b923;
  }
 }
 sub_FFF18C26();
 sub_FFF1C721();
LAB_fff1b923:
 sub_FFF2B080();
 uVar4 = sub_FFF1C305();
 DAT_0000aaf4 = (char)uVar4;
 sub_FFF42595();
 cVar5 = '\0';
 bVar1 = DAT_0000da94;
 if (((bVar1 & 0x40) != 0) && (bVar1 = DAT_0000da93, (bVar1 & 0x80) == 0)) {
  cVar5 = '\x01';
 }
 sub_FFF42B44(cVar5);
 sub_FFF1C550();
 sub_FFF1C589();
 sub_FFF0C249();
 sub_FFF4DC97();
 sub_FFF1C24C();
 DAT_0000d5b7 = 0;
 cVar5 = DAT_0000d5b9;
 if (cVar5 == '\0') {
  sub_FFF1C350();
  sub_FFF1C383();
  sub_FFF1C5D5();
  sub_FFF1C626();
  sub_FFF1C6B9();
  sub_FFF1C3DE();
  sub_FFF1C280();
  cVar5 = DAT_0000d5b9;
  if (cVar5 == '\0') {
   sub_FFF1C4F3();
   bVar1 = DAT_0000d906;
   DAT_0000d906 = bVar1 & 0x7f;
   DAT_0000d5b8 = 0;
   bVar1 = DAT_0000d906;
   DAT_0000d906 = bVar1 & 0xbf;
  }
 }
 return;
}

/* @@ 0xFFF1B9B1 sub_FFF1B9B1 | 1780B | ghidra | callers(1): sub_FFF1C0A5 */
void sub_FFF1B9B1(void)
{
 byte bVar1;
 bool bVar2;
 undefined1 uVar3;
 char cVar4;
 bool bVar5;
 DAT_0000d5ba = 1;
 bVar2 = false;
 sub_FFF44B1E();
 if (DAT_0000d5b8 == '\x01') {
  DAT_0000d5b7 = '\x01';
 }
 else if (DAT_0000d5b8 == '\x02') {
  DAT_0000d5b7 = '\0';
  sub_FFF04A25();
  sub_FFF143A6();
  sub_FFF180A2();
 }
 else if (DAT_0000d5b8 == '\x03') {
  sub_FFF24ECC(3);
  sub_FFF28586(1,1);
  DAT_0000d5ab = DAT_0000d5ab | 1;
  sub_FFF18C26();
  DAT_0000d5b7 = '\0';
  sub_FFF04A25();
  DAT_0000aaf2 = '\x01';
  sub_FFF1C721();
  sub_FFF2B080();
  DAT_0000d5b8 = '\0';
  bVar2 = true;
 }
 else if (DAT_0000d5b8 == '\b') {
  sub_FFF24ECC(4);
  sub_FFF28586(1,1);
  DAT_0000d5ab = DAT_0000d5ab | 1;
  sub_FFF18C26();
  DAT_0000d5b7 = '\0';
  sub_FFF04A25();
  DAT_0000aaf2 = '\0';
  DAT_0000aaf3 = '\x01';
  sub_FFF1C739();
  sub_FFF2B080();
  DAT_0000d5b8 = '\0';
  bVar2 = true;
 }
 else if (DAT_0000d5b8 == '\x04') {
  DAT_0000d5b7 = '\0';
  sub_FFF04A25();
  DAT_0000aaf2 = '\0';
  sub_FFF1C530('\x01');
  DAT_0000d5b8 = '\0';
 }
 else if (DAT_0000d5b8 == '\x05') {
  DAT_0000d5b7 = '\0';
  sub_FFF04A25();
  DAT_0000aaf2 = '\0';
  sub_FFF1C530('\0');
  DAT_0000d5b8 = '\0';
 }
 else if (DAT_0000d5b8 == '\x06') {
  DAT_0000aaf7 = '\x01';
  sub_FFF1CB43();
 }
 else if (DAT_0000d5b8 == '\a') {
  DAT_0000d5b8 = '\0';
 }
 if ((DAT_0000aaf7 == '\0') && (DAT_0000d5b7 != '\x01')) {
  sub_FFF18C60();
 }
 else {
  sub_FFF18C26();
 }
 bVar5 = DAT_0000b5a9 == '\x02';
 DAT_0000d5a8 = DAT_0000d5a8 & 0x3e;
 DAT_0000d5ad = 0;
 DAT_000008ac = 0;
 DAT_000008f9 = 0;
 sub_FFF3E307();
 sub_FFF3F228();
 sub_FFF425BE();
 sub_FFF3D0DB();
 sub_FFF3D0EF();
 sub_FFF3CE51();
 sub_FFF35B28();
 sub_FFF2A632();
 sub_FFF04B7D();
 sub_FFF295C1();
 sub_FFF24ED5();
 sub_FFF11A2B();
 sub_FFF4D633();
 sub_FFF4C953();
 sub_FFF506C5();
 sub_FFF535C1();
 sub_FFF59AB8();
 sub_FFF5A8AD();
 sub_FFF53545();
 sub_FFF5658D();
 sub_FFF53033();
 sub_FFF4C62F();
 sub_FFF3EF7E();
 sub_FFF24E64(0);
 sub_FFF5BCDC();
 sub_FFF43580();
 if (DAT_0000d5b7 == '\x01') {
  sub_FFF1C774('\0','\0');
  DAT_0000c193 = 0;
  DAT_0000d5bd = 0xff;
  DAT_0000c17e = 1;
  DAT_0000c2b5 = 0xff00;
  DAT_0000c31e = 0;
  DAT_0000d5be = 0;
 }
 DAT_0000d60e = DAT_0000d60e & 0x3f;
 DAT_0000d5a9 = DAT_0000d5a9 & 0xb7;
 sub_FFF3F790();
 if ((DAT_0000d906 & 0x40) == 0) {
  sub_FFF10E8E();
 }
 DAT_0000ab02 = DAT_0000ab02 | 0x80;
 sub_FFF28BA7();
 sub_FFF1DE4F();
 sub_FFF4326B();
 sub_FFF198C6();
 sub_FFF356FF();
 DAT_0000d616 = DAT_0000d616 & 0x3f;
 DAT_0000d5a8 = DAT_0000d5a8 & 0xfb;
 DAT_0000d5bb = 1;
 sub_FFF185E6((uint)DAT_0000c0d1);
 sub_FFF34DAA();
 sub_FFF351B0();
 sub_FFF359D1();
 sub_FFF34FB0();
 sub_FFF43158();
 sub_FFF18043();
 sub_FFF18062();
 sub_FFF18082();
 sub_FFF18362();
 sub_FFF183BD();
 sub_FFF183D3();
 DAT_0000d5b0 = 0;
 DAT_0000d5b1 = 0;
 DAT_0000d5b2 = 0;
 DAT_0000d5b3 = 0;
 DAT_0000d5ac = DAT_0000d5ac & 0xfb;
 DAT_0000d5a8 = DAT_0000d5a8 & 0xdf;
 DAT_0000da2a = 0;
 sub_FFF1763A(0);
 DAT_0000d5a8 = DAT_0000d5a8 & 0xf7;
 sub_FFF417CD();
 sub_FFF39F4C();
 sub_FFF367FC();
 sub_FFF422FF();
 sub_FFF057C0();
 DAT_0000d5aa = DAT_0000d5aa & 0x5f;
 DAT_0000d929 = 0;
 sub_FFF3E934();
 sub_FFF3EA12();
 sub_FFF3ED2C();
 sub_FFF1830A();
 sub_FFF190A8();
 sub_FFF1922B();
 sub_FFF193BA();
 sub_FFF17878();
 sub_FFF17935();
 sub_FFF17A88();
 sub_FFF17A96();
 sub_FFF13F60();
 sub_FFF40639();
 sub_FFF396AC();
 sub_FFF0E9E5();
 sub_FFF03186();
 sub_FFF1A42C();
 sub_FFF42697();
 sub_FFF42614();
 sub_FFF42998();
 DAT_0000da94 = DAT_0000da94 & 0x7f;
 sub_FFF3E31A();
 sub_FFF3AC4C();
 sub_FFF195F8();
 sub_FFF19687();
 sub_FFF42F41();
 sub_FFF1948C();
 sub_FFF04C88();
 sub_FFF3F253();
 sub_FFF3F4EB();
 sub_FFF3F28A('\x01');
 sub_FFF3F511();
 sub_FFF04A0A(0);
 sub_FFF04A1C(0);
 DAT_000088f4 = 0xff;
 DAT_000088f6 = 1;
 DAT_000088f7 = 0;
 DAT_000088f8 = 0;
 DAT_00002c10 = 0;
 DAT_00002c14 = 0;
 if (((DAT_0000b1cb & 0x80) != 0) && (DAT_0000d5b7 != '\0')) {
  do {
  } while (DAT_0000da59 < 0x50);
  DAT_0000b1cb = DAT_0000b1cb & 0x7f;
 }
 DAT_0000d5ab = DAT_0000d5ab | 0xe6;
 sub_FFF19934();
 sub_FFF35D6D();
 sub_FFF1268F();
 sub_FFF1832D();
 sub_FFF363A5('\x01');
 sub_FFF3DEA3();
 sub_FFF024A2(100);
 DAT_0000d5ab = DAT_0000d5ab | 0x20;
 do {
  do {
   sub_FFF246FB();
  } while ((DAT_0000b980 & 0x10) != 0);
 } while ((DAT_0000d5ab & 1) != 0);
 sub_FFF190F0();
 sub_FFF193E0();
 sub_FFF18A74();
 DAT_0000dae6 = 0;
 DAT_0000dae7 = 0;
 DAT_0000dae8 = 0;
 bVar1 = DAT_0008c029;
 DAT_0008c029 = bVar1 | 0x40;
 sub_FFF79C21();
 sub_FFF7167D();
 sub_FFF76A90();
 sub_FFF5FA59();
 sub_FFF5F78C();
 sub_FFF64A05();
 sub_FFF6E44C();
 sub_FFF64D38((DAT_0000d906 & 0x40) != 0);
 sub_FFF68C85();
 sub_FFF687D8();
 sub_FFF4DC4D();
 sub_FFF24EA9();
 if ((((DAT_0000d5b8 == '\0') && ((DAT_0000d906 & 0x80) == 0)) && ((DAT_0000d906 & 0x40) == 0)) &&
  ((DAT_0000aaf7 == '\0' && (bVar5)))) {
  if (DAT_0000d5b7 == '\x01') {
   uVar3 = 1;
  }
  else {
   if (DAT_0000d5b7 != '\0') {
LAB_fff1bf8f:
    do {
          /* WARNING: Do nothing block with infinite loop */
    } while( true );
   }
   if (DAT_0000aaf2 == '\0') {
    if (DAT_0000aaf3 == '\0') {
     if ((DAT_0000c0d0 & 8) == 0) {
      if (DAT_0000aaf4 == '\0') {
       if (DAT_0000aaf5 == '\0') {
        if ((DAT_0000e9e0 & 2) == 0) {
         if ((DAT_0000e9e0 & 4) == 0) {
          if ((DAT_0000e9e0 & 8) == 0) {
           if (DAT_0000aaf6 == '\0') {
            if (DAT_0000c333 == '\0') goto LAB_fff1bf8f;
            uVar3 = 2;
           }
           else {
            uVar3 = 9;
           }
          }
          else {
           uVar3 = 10;
          }
         }
         else {
          uVar3 = 0xb;
         }
        }
        else {
         uVar3 = 0xc;
        }
       }
       else {
        uVar3 = 0xd;
       }
      }
      else {
       uVar3 = 7;
      }
     }
     else {
      uVar3 = 6;
     }
    }
    else {
     if (bVar2) goto LAB_fff1bf8f;
     uVar3 = 4;
    }
   }
   else {
    if (bVar2) goto LAB_fff1bf8f;
    uVar3 = 3;
   }
  }
  sub_FFF1C175(uVar3);
 }
 sub_FFF4E5A6();
 sub_FFF57CC8();
 sub_FFF2B455();
 sub_FFF54525();
 sub_FFF55CF1();
 sub_FFF54541();
 sub_FFF50320();
 sub_FFF4F617();
 sub_FFF5C6CB();
 sub_FFF59CC2(DAT_0000c343);
 DAT_0000d614 = DAT_0000d5f2 & 0xf;
 DAT_0000d615 = (DAT_0000d5f1 & 0x80) != 0;
 sub_FFF4E58B();
 sub_FFF3C09E((DAT_0000d906 & 0x40) != 0);
 sub_FFF3C13B((uint)DAT_0000c0d9,0);
 sub_FFF2874B();
 sub_FFF287BA(DAT_0000c0d9);
 if ((DAT_0000d906 & 0x40) == 0) {
  sub_FFF3C492();
  sub_FFF36E9C();
 }
 sub_FFF03484();
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 sub_FFF24FE3();
 sub_FFF19602(10);
 sub_FFF24496();
 sub_FFF1C75C();
 sub_FFF030DD();
 sub_FFF34B4B();
 sub_FFF0F37D();
 sub_FFF0F3E5();
 if ((DAT_0000aaf7 != '\0') || (!bVar5)) {
  sub_FFF05DDC();
  cVar4 = sub_FFF067C5();
  if (cVar4 == '\x01') {
   DAT_0000d5b8 = '\x06';
  }
  else if (cVar4 == '\0') {
   DAT_0000d5b8 = '\a';
  }
  else {
   DAT_0000d5b9 = 1;
  }
 }
 DAT_0000af89 = 0;
 DAT_0000d5ba = 0;
 DAT_0000aaf9 = 0;
 if ((DAT_0000d5b8 != '\x06') && (DAT_0000d5b8 != '\a')) {
  DAT_0000d5b8 = '\0';
 }
 DAT_0000da5b = 0;
 return;
}

/* @@ 0xFFF1C0A5 sub_FFF1C0A5 | 208B | ghidra | callers(1): sub_FFF1B612 */
void sub_FFF1C0A5(void)
{
 char cVar1;
 DAT_0000aaf8 = 1;
 sub_FFF1B771();
 if (DAT_0000d5b9 == '\0') {
  while (sub_FFF1B9B1(), DAT_0000d5b9 == '\0') {
   if (DAT_0000d5b8 == '\0') {
    sub_FFF005CF(4);
    sub_FFF43139();
    sub_FFF00632(7);
    sub_FFF00632(5);
    sub_FFF00632(6);
    sub_FFF00632(8);
    sub_FFF00632(9);
    sub_FFF00632(0xb);
    sub_FFF005CF(7);
    sub_FFF005CF(5);
    sub_FFF005CF(6);
    sub_FFF005CF(8);
    sub_FFF005CF(9);
    sub_FFF005CF(0xb);
    if (DAT_0000d5b7 == '\x01') {
     sub_FFF039D9();
     sub_FFF28ED0();
    }
    else {
     cVar1 = sub_FFF0C17D();
     if (cVar1 == '\0') {
      sub_FFF28C7C();
     }
    }
    cVar1 = sub_FFF0C17D();
    if (((cVar1 == '\x01') || (cVar1 == '\x02')) || (cVar1 == '\x03')) {
     sub_FFF28FBC();
    }
    if (DAT_0000d5b9 != '\0') {
     return;
    }
   }
   sub_FFF1CD23('\0');
   DAT_0000aaf7 = 0;
  }
 }
 return;
}

/* @@ 0xFFF1C175 sub_FFF1C175 | 215B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF1C175(undefined1 param_1)
{
 byte bVar1;
 do {
  do {
   sub_FFF246FB();
   bVar1 = DAT_0000b980;
  } while ((bVar1 & 0x10) != 0);
  bVar1 = DAT_0000d5ab;
 } while ((bVar1 & 1) != 0);
 sub_FFF24ECC(param_1);
 DAT_0000b1f7 = 1;
 bVar1 = DAT_0000c336;
 if ((bVar1 & 1) == 0) {
  bVar1 = DAT_0000b1f9;
  DAT_0000b1f9 = bVar1 & 0x7f;
 }
 else {
  bVar1 = DAT_0000b1f9;
  DAT_0000b1f9 = bVar1 | 0x80;
 }
 bVar1 = sub_FFF2BE69();
 if ((bVar1 & 1) == 0) {
  bVar1 = DAT_0000b1f9;
  DAT_0000b1f9 = bVar1 & 0xbf;
 }
 else {
  bVar1 = DAT_0000b1f9;
  DAT_0000b1f9 = bVar1 | 0x40;
 }
 sub_FFF28586(0,0);
 bVar1 = DAT_0000d5ab;
 DAT_0000d5ab = bVar1 | 1;
 do {
  do {
   sub_FFF246FB();
   bVar1 = DAT_0000b980;
  } while ((bVar1 & 0x10) != 0);
  bVar1 = DAT_0000d5ab;
 } while ((bVar1 & 1) != 0);
 DAT_0000da51._0_1_ = 0;
 do {
  bVar1 = DAT_0000da51._0_1_;
 } while (bVar1 < 5);
 sub_FFF28586(1,0);
 bVar1 = DAT_0000d5ab;
 DAT_0000d5ab = bVar1 | 1;
 do {
  do {
   sub_FFF246FB();
   bVar1 = DAT_0000b980;
  } while ((bVar1 & 0x10) != 0);
  bVar1 = DAT_0000d5ab;
 } while ((bVar1 & 1) != 0);
 DAT_0000da51._0_1_ = 0;
 do {
  bVar1 = DAT_0000da51._0_1_;
 } while (bVar1 < 0x50);
 sub_FFF28586(1,1);
 bVar1 = DAT_0000d5ab;
 DAT_0000d5ab = bVar1 | 1;
 do {
  do {
   sub_FFF246FB();
   bVar1 = DAT_0000b980;
  } while ((bVar1 & 0x10) != 0);
  bVar1 = DAT_0000d5ab;
 } while ((bVar1 & 1) != 0);
 DAT_0000da51._0_1_ = 0;
 do {
  bVar1 = DAT_0000da51._0_1_;
 } while (bVar1 < 0x96);
 sub_FFF28586(0,0);
 bVar1 = DAT_0000d5ab;
 DAT_0000d5ab = bVar1 | 1;
 do {
  do {
   sub_FFF246FB();
   bVar1 = DAT_0000b980;
  } while ((bVar1 & 0x10) != 0);
  bVar1 = DAT_0000d5ab;
 } while ((bVar1 & 1) != 0);
 DAT_0000da51._0_1_ = 0;
 do {
  bVar1 = DAT_0000da51._0_1_;
 } while (bVar1 < 5);
 return;
}

/* @@ 0xFFF1C24C sub_FFF1C24C | 52B | ghidra | callers(1): sub_FFF1B771 */
void sub_FFF1C24C(void)
{
 while ((DAT_0000b5a8 != '\0' && (DAT_0000b5a8 != '\x03'))) {
  DAT_0000d5b7 = 3;
  sub_FFF244AA('\0');
  if (DAT_0000d5b9 != '\0') {
   return;
  }
  sub_FFF246FB();
 }
 return;
}

/* @@ 0xFFF1C280 sub_FFF1C280 | 95B | ghidra | callers(1): sub_FFF1B771 */
void sub_FFF1C280(void)
{
 if (DAT_0000d5b7 == '\x04') {
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
  sub_FFF24FE3();
  sub_FFF18C06();
  while( true ) {
   if (0x31 < (byte)DAT_0000da43) {
    DAT_0000da43._1_1_ = 0;
    DAT_0000b980 = DAT_0000b980 | 8;
   }
   sub_FFF244AA('\0');
   if (DAT_0000d5b9 != '\0') break;
   do {
    do {
     sub_FFF246FB();
    } while ((DAT_0000b980 & 0x10) != 0);
   } while ((DAT_0000d5ab & 1) != 0);
  }
 }
 return;
}

/* @@ 0xFFF1C2DF sub_FFF1C2DF | 35B | ghidra | callers(1): sub_FFF1B771 */
undefined4 sub_FFF1C2DF(void)
{
 undefined4 uVar1;
 uVar1 = 0;
 if ((((DAT_0000d613 == '\x01') && ((DAT_0000b5b6 & 0x20) != 0)) && ((DAT_0000b5b6 & 0x80) != 0))
  && ((DAT_0000b5b8 & 8) != 0)) {
  uVar1 = 1;
 }
 return uVar1;
}

/* @@ 0xFFF1C302 sub_FFF1C302 | 3B | ghidra | callers(1): sub_FFF1B771 */
undefined4 sub_FFF1C302(void)
{
 return 0;
}

/* @@ 0xFFF1C305 sub_FFF1C305 | 75B | ghidra | callers(1): sub_FFF1B771 */
undefined4 sub_FFF1C305(void)
{
 bool bVar1;
 undefined4 uVar2;
 uVar2 = 0;
 if (((((DAT_0000af1c & 1) != 0) && (DAT_0000d613 == '\x01')) && ((DAT_0000b5b6 & 0x20) != 0)) &&
  (((DAT_0000b5b7 & 1) != 0 && (((DAT_0000c0cf & 0x10) != 0 || (bVar1 = sub_FFF2103B(), bVar1))))
  )) {
  sub_FFF055B9();
  sub_FFF05483();
  uVar2 = 1;
 }
 return uVar2;
}

/* @@ 0xFFF1C350 sub_FFF1C350 | 51B | ghidra | callers(1): sub_FFF1B771 */
void sub_FFF1C350(void)
{
 byte bVar1;
 if ((((DAT_0000d5b7 == '\0') && (DAT_0000d613 == '\x01')) && ((DAT_0000b5b7 & 2) != 0)) &&
  (((DAT_0000b5b7 & 0x10) != 0 && (bVar1 = DAT_0008c041, (bVar1 & 4) == 0)))) {
  DAT_0000d5b7 = '\x01';
 }
 return;
}

/* @@ 0xFFF1C383 sub_FFF1C383 | 91B | ghidra | callers(1): sub_FFF1B771 */
void sub_FFF1C383(void)
{
 byte bVar1;
 char cVar2;
 DAT_0000aaf5 = 0;
 if ((((DAT_0000e9df != '\0') && (DAT_0000d5b7 == '\0')) && (cVar2 = sub_FFF0C17D(), cVar2 == '\0')
   ) && (((DAT_0000d613 == '\x01' && ((DAT_0000b5b7 & 0x10) != 0)) &&
      (((DAT_0000b5b8 & 0x20) != 0 && (bVar1 = DAT_0008c041, (bVar1 & 4) == 0)))))) {
  DAT_0000aaf5 = 1;
 }
 return;
}

/* @@ 0xFFF1C3DE sub_FFF1C3DE | 277B | ghidra | callers(1): sub_FFF1B771 | strings:    THGIRYPOC */
void sub_FFF1C3DE(void)
{
 char cVar2;
 int iVar1;
 char acStack_18 [24];
 if (DAT_0000d5b7 == '\0') {
  cVar2 = sub_FFF0C17D();
  if ((cVar2 == '\0') && (DAT_0000d613 == '\x01')) {
   sub_FFF4EEB5(acStack_18,0);
   iVar1 = sub_FFF7B5FB(acStack_18,"   THGIRYPOC",0xc);
   if ((iVar1 == 0) &&
    ((bool)(~((DAT_0000b5b8 & 1) != 0) &
        (DAT_0000b5b6 & 0x80) != 0 & ~((DAT_0000b5b6 & 0x40) != 0) &
        ~((DAT_0000b5b6 & 0x20) != 0) & ~((DAT_0000b5b7 & 0x80) != 0) &
        ~((DAT_0000b5b7 & 0x40) != 0) & ~((DAT_0000b5b7 & 0x20) != 0) &
        (DAT_0000b5b7 & 0x10) != 0 & ~((DAT_0000b5b7 & 8) != 0) & ~((DAT_0000b5b7 & 4) != 0)
        & ~((DAT_0000b5b7 & 2) != 0) & (DAT_0000b5b7 & 1) != 0 &
        ~((DAT_0000b5b8 & 0x80) != 0) & ~((DAT_0000b5b8 & 0x40) != 0) &
        ~((DAT_0000b5b8 & 0x20) != 0) & ~((DAT_0000b5b8 & 0x10) != 0) &
        ~((DAT_0000b5b8 & 8) != 0) & (DAT_0000b5b8 & 4) != 0 & ~((DAT_0000b5b8 & 2) != 0))))
   {
    DAT_0000d5b7 = '\x04';
   }
  }
 }
 return;
}

/* @@ 0xFFF1C4F3 sub_FFF1C4F3 | 61B | ghidra | callers(1): sub_FFF1B771 */
void sub_FFF1C4F3(void)
{
 char cVar1;
 undefined1 uVar2;
 uVar2 = 0;
 if ((((DAT_0000d5b7 == '\0') && (cVar1 = sub_FFF0C17D(), cVar1 == '\0')) &&
   (DAT_0000d613 == '\x01')) && (((DAT_0000b5b8 & 0x20) != 0 && ((DAT_0000b5b8 & 4) != 0)))) {
  uVar2 = 1;
 }
 DAT_0000aaf6 = uVar2;
 return;
}

/* @@ 0xFFF1C530 sub_FFF1C530 | 32B | ghidra | callers(2): sub_FFF1B9B1, sub_FFF1C550 */
void sub_FFF1C530(char param_1)
{
 if (param_1 == '\0') {
  DAT_0000c0d0 = DAT_0000c0d0 & 0xf7;
  return;
 }
 sub_FFF3F787(1);
 DAT_0000c0d0 = DAT_0000c0d0 | 8;
 return;
}

/* @@ 0xFFF1C550 sub_FFF1C550 | 57B | ghidra | callers(1): sub_FFF1B771 */
void sub_FFF1C550(void)
{
 char cVar1;
 sub_FFF3F787(0);
 if ((DAT_0000af1c & 0x10) != 0) {
  if ((DAT_0000d613 != '\x01') || ((DAT_0000b5b7 & 0x20) == 0)) {
   return;
  }
  if ((DAT_0000c0d0 & 8) == 0) {
   cVar1 = '\x01';
   goto LAB_fff1c586;
  }
 }
 cVar1 = '\0';
LAB_fff1c586:
 sub_FFF1C530(cVar1);
 return;
}

/* @@ 0xFFF1C589 sub_FFF1C589 | 76B | ghidra | callers(1): sub_FFF1B771 */
void sub_FFF1C589(void)
{
 byte bVar1;
 char cVar2;
 DAT_0000aaf7 = 0;
 if (((((DAT_0000b5b8 & 2) != 0) && ((DAT_0000b5b8 & 0x20) != 0)) && ((DAT_0000b5b6 & 0x40) != 0))
  || (((bVar1 = WDT_RSTCSR_WINA._1_1_, (bVar1 & 0x80) != 0 &&
     (cVar2 = DAT_0008c289, cVar2 == '\0')) || (DAT_0000b5a8 == '\x03')))) {
  WDT_RSTCSR_WINA = 0x5a1f;
  WDT_RSTCSR_WINA = 0xa500;
  DAT_0008c289 = 2;
  DAT_0000aaf7 = 1;
 }
 return;
}

/* @@ 0xFFF1C5D5 sub_FFF1C5D5 | 81B | ghidra | callers(1): sub_FFF1B771 */
void sub_FFF1C5D5(void)
{
 char cVar1;
 DAT_0000e9e0 = DAT_0000e9e0 & 0xf7;
 if ((((DAT_0000e9df != '\0') && (DAT_0000d5b7 == '\0')) && (cVar1 = sub_FFF0C17D(), cVar1 == '\0')
   ) && (((DAT_0000d613 == '\x01' && ((DAT_0000b5b8 & 0x40) != 0)) &&
      (((DAT_0000b5b6 & 0x80) != 0 && ((DAT_0000b5b6 & 0x40) != 0)))))) {
  DAT_0000e9e0 = DAT_0000e9e0 | 8;
 }
 return;
}

/* @@ 0xFFF1C626 sub_FFF1C626 | 180B | ghidra | callers(1): sub_FFF1B771 */
void sub_FFF1C626(void)
{
 char cVar1;
 DAT_0000e9e0 = DAT_0000e9e0 & 0xfb;
 if (DAT_0000e9df == '\0') {
  DAT_0000c0d0 = DAT_0000c0d0 & 0xfc;
 }
 else if (DAT_0000d5b7 == '\0') {
  cVar1 = sub_FFF0C17D();
  if ((((cVar1 == '\0') && (DAT_0000d613 == '\x01')) && ((DAT_0000b5b6 & 0x20) != 0)) &&
   (((DAT_0000b5b7 & 0x10) != 0 && ((DAT_0000b5b6 & 0x40) != 0)))) {
   if ((DAT_0000c0d0 & 1) == 0) {
    DAT_0000c0d0 = DAT_0000c0d0 | 1;
   }
   else {
    DAT_0000c0d0 = DAT_0000c0d0 & 0xfe;
   }
   if ((DAT_0000c0d0 & 1) == 0) {
    DAT_0000c0d0 = DAT_0000c0d0 & 0xfd;
   }
   else {
    DAT_0000c0d0 = DAT_0000c0d0 | 2;
    DAT_0000e9e0 = DAT_0000e9e0 | 4;
   }
  }
 }
 sub_FFF44E80((DAT_0000c0d0 & 1) != 0);
 return;
}

/* @@ 0xFFF1C6B9 sub_FFF1C6B9 | 104B | ghidra | callers(1): sub_FFF1B771 */
void sub_FFF1C6B9(void)
{
 char cVar2;
 byte bVar3;
 uint3 uVar1;
 uVar1 = 0;
 DAT_0000e9e0 = DAT_0000e9e0 & 0xfd;
 if (((DAT_0000e9df != '\0') && (DAT_0000d5b7 == '\0')) && (cVar2 = sub_FFF0C17D(), cVar2 == '\0'))
 {
  bVar3 = sub_FFF4499C();
  uVar1 = (uint3)bVar3;
  if (((DAT_0000d613 == '\x01') && ((DAT_0000b5b8 & 8) != 0)) && ((DAT_0000b5b8 & 0x20) != 0)) {
   uVar1 = uVar1 & 1 ^ 1;
   sub_FFF449B5(uVar1);
   DAT_0000e9e0 = DAT_0000e9e0 | 2;
  }
 }
 sub_FFF449D0((char)uVar1);
 return;
}

/* @@ 0xFFF1C721 sub_FFF1C721 | 24B | ghidra | callers(2): sub_FFF1B771, sub_FFF1B9B1 */
bool sub_FFF1C721(void)
{
 undefined1 *puVar1;
 bool bVar2;
 sub_FFF1D4EB();
 sub_FFF1C774('\x01','\0');
 puVar1 = (undefined1 *)sub_FFF1443A();
 sub_FFF182B7(puVar1);
 sub_FFF1D4D3();
 bVar2 = sub_FFF1D4BD();
 return bVar2;
}

/* @@ 0xFFF1C739 sub_FFF1C739 | 21B | ghidra | callers(2): sub_FFF1B771, sub_FFF1B9B1 */
bool sub_FFF1C739(void)
{
 undefined1 *puVar1;
 bool bVar2;
 sub_FFF1D501();
 sub_FFF1C774('\x01','\x01');
 puVar1 = (undefined1 *)sub_FFF1443A();
 sub_FFF182B7(puVar1);
 bVar2 = sub_FFF1D4BD();
 return bVar2;
}

/* @@ 0xFFF1C74E sub_FFF1C74E | 14B | ghidra | callers(1): sub_FFF1B771 */
bool sub_FFF1C74E(void)
{
 undefined1 *puVar1;
 bool bVar2;
 sub_FFF1C924();
 puVar1 = (undefined1 *)sub_FFF1443A();
 sub_FFF182B7(puVar1);
 bVar2 = sub_FFF1D4BD();
 return bVar2;
}

/* @@ 0xFFF1C75C sub_FFF1C75C | 24B | ghidra | callers(3): sub_FFF0C1E9, sub_FFF0C1FC, sub_FFF1B9B1 */
void sub_FFF1C75C(void)
{
 char cVar1;
 cVar1 = sub_FFF0C17D();
 if (cVar1 == '\0') {
  cVar1 = DAT_0000c31c;
 }
 else {
  cVar1 = '\x03';
 }
 sub_FFF0C2E0(cVar1);
 return;
}

/* @@ 0xFFF1C774 sub_FFF1C774 | 432B | ghidra | callers(3): sub_FFF1B9B1, sub_FFF1C721, sub_FFF1C739 */
void sub_FFF1C774(char param_1,char param_2)
{
 undefined1 *puVar1;
 int iVar2;
 if (param_1 != '\0') {
  if (param_2 == '\0') {
   sub_FFF2A5A1();
   sub_FFF05499();
   sub_FFF05483();
   sub_FFF506A8();
   sub_FFF535BD();
   sub_FFF0D778();
   sub_FFF5C62F();
  }
  sub_FFF4DBF6(param_2);
  sub_FFF544F5(param_2);
  sub_FFF0698B();
  sub_FFF3E2CF();
  sub_FFF0D705();
 }
 if (param_2 == '\0') {
  sub_FFF17A50();
 }
 sub_FFF29536(param_2);
 sub_FFF3CE13();
 sub_FFF3CE6C();
 sub_FFF2B412(param_2);
 sub_FFF2B438();
 DAT_0000c410 = 1;
 DAT_0000c411 = 0;
 DAT_0000c3e3 = 0;
 DAT_0000c42e = 0;
 DAT_0000c42f = 0;
 sub_FFF35B28();
 sub_FFF35AED();
 _DAT_0000bb21 = 0;
 sub_FFF17A7D();
 if (param_2 == '\0') {
  sub_FFF13F29();
 }
 sub_FFF13F48(param_2);
 sub_FFF0E6FF(param_2);
 DAT_0000c110 = 0x80;
 DAT_0000c111 = 0x80;
 sub_FFF3E959();
 sub_FFF3E9C7();
 sub_FFF43573();
 DAT_0000c113 = 0;
 DAT_0000d0f9 = 0;
 DAT_0000c2b0 = 0;
 DAT_0000c0d5 = 0;
 _DAT_0000c0d1 = 0x80550258;
 DAT_0000c0d6 = 0;
 DAT_0000c0d8 = 0;
 iVar2 = 4;
 puVar1 = &DAT_0000c19a;
 do {
  *puVar1 = 1;
  iVar2 = iVar2 + -1;
  puVar1 = puVar1 + 1;
 } while (iVar2 != 0);
 DAT_0000c19e = 0x80;
 _DAT_0000c417 = 0x404;
 sub_FFF204C8();
 sub_FFF1A530();
 sub_FFF1A551();
 sub_FFF0FB37();
 sub_FFF04B4A();
 sub_FFF3661F();
 sub_FFF04C5B();
 DAT_0000c0d9 = 0;
 puVar1 = &DAT_0000c0dd;
 for (iVar2 = 1; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_0000c0fe;
 for (iVar2 = 1; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 DAT_0000c0f4 = 0;
 sub_FFF3AC26();
 sub_FFF39F0D();
 sub_FFF367D2();
 sub_FFF422E4();
 if (param_2 == '\0') {
  sub_FFF4DC43();
 }
 sub_FFF5450A();
 sub_FFF56FD5('\x01');
 DAT_0000c0fd = 0;
 _DAT_0000c2b1 = 0;
 DAT_0000c2b3 = 0;
 DAT_0000c112 = 0;
 DAT_0000d0f8 = 0;
 DAT_0000d0f6 = 0;
 DAT_0000d0fb = 2;
 DAT_0000c0d0 = DAT_0000c0d0 & 4;
 DAT_0000c0cf = DAT_0000c0cf & 0x80;
 iVar2 = 5;
 puVar1 = &DAT_0000c2e1;
 do {
  *puVar1 = 0xff;
  iVar2 = iVar2 + -1;
  puVar1 = puVar1 + 1;
 } while (iVar2 != 0);
 return;
}

/* @@ 0xFFF1C924 sub_FFF1C924 | 35B | ghidra | callers(1): sub_FFF1C74E */
void sub_FFF1C924(void)
{
 char cVar1;
 sub_FFF368A8();
 sub_FFF3A18B();
 sub_FFF423A3();
 cVar1 = sub_FFF435AA();
 if (cVar1 != '\0') {
  sub_FFF435B5();
 }
 sub_FFF4CB1B();
 sub_FFF3E959();
 sub_FFF3E9C7();
 return;
}

/* @@ 0xFFF1C947 sub_FFF1C947 | 26B | ghidra | callers(1): sub_FFF1B612 */
void sub_FFF1C947(void)
{
 SYSTEM_MSTPCRA = 0x6f07cfff;
 SYSTEM_MSTPCRB = 0x19cfffff;
 SYSTEM_MSTPCRC = 0xffff0000;
 return;
}

/* @@ 0xFFF1C961 sub_FFF1C961 | 142B | ghidra | callers(2): sub_FFF1B612, sub_FFF1CF3E */
void sub_FFF1C961(char param_1)
{
 byte bVar1;
 undefined1 uVar2;
 DAT_0008c020 = 0;
 PORT0_DDR = 0;
 DAT_0008c021 = 0;
 DAT_0008c001 = 0;
 DAT_0008c022 = 0;
 DAT_0008c002 = 0;
 DAT_0008c082 = 0;
 DAT_0008c023 = 0;
 DAT_0008c003 = 0;
 DAT_0008c024 = 0;
 DAT_0008c004 = 0;
 DAT_0008c025 = 0;
 DAT_0008c005 = 0;
 uVar2 = 0;
 if ((param_1 == '\0') && (bVar1 = DAT_0008c041, (bVar1 & 2) != 0)) {
  uVar2 = 4;
 }
 DAT_0008c026 = uVar2;
 DAT_0008c006 = 5;
 DAT_0008c027 = 0;
 DAT_0008c007 = 0;
 DAT_0008c028 = 0;
 DAT_0008c008 = 0;
 DAT_0008c029 = 0;
 DAT_0008c009 = 0xc;
 DAT_0008c02a = 0;
 DAT_0008c0ca = 0;
 DAT_0008c02b = 0;
 DAT_0008c00b = 0;
 DAT_0008c0cb = 0;
 DAT_0008c02c = 0;
 DAT_0008c00c = 0;
 DAT_0008c08c = 0;
 DAT_0008c0cc = 0;
 DAT_0008c02d = 0;
 DAT_0008c00d = 0;
 DAT_0008c0cd = 0;
 DAT_0008c02e = 0;
 DAT_0008c00e = 0;
 DAT_0008c0ce = 0;
 DAT_0008c02f = 0;
 DAT_0008c00f = 0x3f;
 DAT_0008c030 = 0x40;
 DAT_0008c010 = 0x7f;
 DAT_0008c031 = 0x25;
 DAT_0008c011 = 0xad;
 return;
}

/* @@ 0xFFF1C9EF sub_FFF1C9EF | 300B | ghidra | callers(1): sub_FFF1B612 */
void sub_FFF1C9EF(void)
{
 ushort uVar1;
 uint uVar2;
 byte bVar3;
 uVar1 = DAT_0008381a;
 DAT_0008381a = uVar1 & 0xf0ff;
 uVar1 = DAT_0008381a;
 DAT_0008381a = uVar1 & 0xfff0;
 uVar1 = DAT_00083012;
 DAT_00083012 = uVar1 | 0x8000;
 uVar1 = DAT_00083012;
 DAT_00083012 = uVar1 | 0x200;
 uVar1 = DAT_00083012;
 DAT_00083012 = uVar1 | 0x100;
 uVar1 = DAT_00083012;
 DAT_00083012 = uVar1 & 0xfff7;
 uVar1 = DAT_00083012;
 DAT_00083012 = uVar1 | 1;
 uVar2 = DAT_00083014;
 DAT_00083014 = uVar2 & 0xe0ffffff | 0x2000000;
 uVar2 = DAT_00083014;
 DAT_00083014 = uVar2 & 0xffe0ffff | 0x20000;
 uVar2 = DAT_00083014;
 DAT_00083014 = uVar2 & 0xfffff8ff | 0x200;
 uVar2 = DAT_00083014;
 DAT_00083014 = uVar2 & 0xfffffff8 | 2;
 uVar2 = DAT_00083018;
 DAT_00083018 = uVar2 & 0x8fffffff;
 uVar2 = DAT_00083018;
 DAT_00083018 = uVar2 & 0xf8ffffff | 0x1000000;
 uVar2 = DAT_00083018;
 DAT_00083018 = uVar2 & 0xff8fffff | 0x100000;
 uVar2 = DAT_00083018;
 DAT_00083018 = uVar2 & 0xfff8ffff | 0x10000;
 uVar2 = DAT_00083018;
 DAT_00083018 = uVar2 & 0xfffff8ff | 0x100;
 uVar2 = DAT_00083018;
 DAT_00083018 = uVar2 & 0xffffff8f | 0x10;
 uVar2 = DAT_00083018;
 DAT_00083018 = uVar2 & 0xfffffff8;
 uVar1 = DAT_00083812;
 DAT_00083812 = uVar1 & 0xfeff;
 uVar1 = DAT_00083812;
 DAT_00083812 = uVar1 & 0xffcf;
 uVar1 = DAT_00083812;
 DAT_00083812 = uVar1 | 1;
 bVar3 = DAT_0008c100;
 DAT_0008c100 = bVar3 | 2;
 DAT_0008c103 = 3;
 DAT_0008c104 = 0xff;
 bVar3 = DAT_0008c105;
 DAT_0008c105 = bVar3 | 0x10;
 bVar3 = DAT_0008c105;
 DAT_0008c105 = bVar3 | 0x40;
 DAT_0008c00a = 0xff;
 DAT_00080006 = 0x5a03;
 return;
}

/* @@ 0xFFF1CB1B sub_FFF1CB1B | 20B | ghidra | callers(1): sub_FFF1CB2F */
undefined4 sub_FFF1CB1B(void)
{
 undefined4 uVar1;
 uVar1 = 1;
 if ((((DAT_0000b980 & 2) == 0) && ((DAT_0000b980 & 0x20) == 0)) && ((DAT_0000b980 & 0x10) == 0)) {
  uVar1 = 0;
 }
 return uVar1;
}

/* @@ 0xFFF1CB2F sub_FFF1CB2F | 20B | ghidra | callers(0):  */
void sub_FFF1CB2F(void)
{
 int iVar1;
 DAT_0000b980 = DAT_0000b980 | 0x20;
 do {
  sub_FFF246FB();
  iVar1 = sub_FFF1CB1B();
 } while (iVar1 != 0);
 return;
}

/* @@ 0xFFF1CB43 sub_FFF1CB43 | 112B | ghidra | callers(2): sub_FFF1B771, sub_FFF1B9B1 */
void sub_FFF1CB43(void)
{
 undefined1 *puVar1;
 undefined1 *puVar2;
 int iVar3;
 sub_FFF1CBB3();
 sub_FFF1CBF9();
 sub_FFF24577();
 sub_FFF2467D();
 if (DAT_0000ab19 != '\0') {
  DAT_0008c289 = 3;
  WDT_TCSR_WINA = 0xa5ff;
  WDT_TCSR_WINA = 0x5afe;
  WDT_RSTCSR_WINA = 0x5a5f;
  do {
          /* WARNING: Do nothing block with infinite loop */
  } while( true );
 }
 DAT_0000b1d1 = DAT_0000b5a9;
 puVar1 = &DAT_0000b1d2;
 puVar2 = &DAT_0000b5aa;
 for (iVar3 = 6; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = puVar2 + 1;
 }
 puVar1 = &DAT_0000b1d8;
 puVar2 = &DAT_0000b5b0;
 for (iVar3 = 6; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = puVar2 + 1;
 }
 return;
}

/* @@ 0xFFF1CBB3 sub_FFF1CBB3 | 18B | ghidra | callers(1): sub_FFF1CB43 */
void sub_FFF1CBB3(void)
{
 undefined1 *puVar1;
 undefined1 *puVar2;
 int iVar3;
 puVar2 = &DAT_fff9b08f;
 puVar1 = &DAT_0000b5a8;
 for (iVar3 = 0x20; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = puVar2 + 1;
 }
 return;
}

/* @@ 0xFFF1CBC5 sub_FFF1CBC5 | 52B | ghidra | callers(1): isr_vec_218 */
void sub_FFF1CBC5(void)
{
 DAT_0000b5c2 = 0;
 DAT_0000b5c3 = 0;
 DAT_0000b5bf = 0;
 DAT_0000b5c0 = 0;
 _DAT_0000b1ea = 0;
 DAT_0000b1e7 = 0;
 DAT_0000b59d = 1;
 return;
}

/* @@ 0xFFF1CBF9 sub_FFF1CBF9 | 33B | ghidra | callers(1): sub_FFF1CB43 */
void sub_FFF1CBF9(void)
{
 undefined1 *puVar1;
 undefined **ppuVar2;
 int iVar3;
 puVar1 = &DAT_0000b1f0;
 for (iVar3 = 0x3b8; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 ppuVar2 = &PTR_DAT_fff9b0af;
 puVar1 = &DAT_0000b1f0;
 for (iVar3 = 0x3b8; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *(undefined1 *)ppuVar2;
  puVar1 = puVar1 + 1;
  ppuVar2 = (undefined **)((int)ppuVar2 + 1);
 }
 return;
}

/* @@ 0xFFF1CC1A sub_FFF1CC1A | 28B | ghidra | callers(2): sub_FFF24930, sub_FFF2872F */
void sub_FFF1CC1A(byte *param_1)
{
 byte bVar1;
 byte *pbVar2;
 char cVar3;
 pbVar2 = &DAT_fff9b467;
 cVar3 = '\x11';
 do {
  bVar1 = *pbVar2;
  pbVar2 = pbVar2 + 1;
  cVar3 = cVar3 + -1;
  *param_1 = bVar1 ^ 0x55;
  param_1 = param_1 + 1;
 } while (cVar3 != '\0');
 return;
}

/* @@ 0xFFF1CC36 sub_FFF1CC36 | 237B | ghidra | callers(1): sub_FFF1CD23 */
void sub_FFF1CC36(void)
{
 int iVar1;
 bool bVar3;
 undefined4 uVar2;
 undefined1 auStack_8 [4];
 DAT_0000dae7 = '\0';
 DAT_0000dae6 = 1;
 sub_FFF6586A();
 sub_FFF66283('\0','\0');
 sub_FFF6BC1D();
 sub_FFF661B5();
 sub_FFF6F249();
 sub_FFF6F253('\0');
 sub_FFF6D9C0('\0');
 sub_FFF6F28E();
 sub_FFF6D9FB();
 sub_FFF6FE0C();
 do {
  iVar1 = sub_FFF661CF();
  if ((iVar1 != 0) && ((DAT_00011c58 == '\0' || (DAT_00011c58 == '\x0f')))) {
   bVar3 = sub_FFF35CBE(0xb);
   if (bVar3) {
    while (iVar1 = sub_FFF6B387(), iVar1 == 1) {
     uVar2 = sub_FFF64B25();
     sub_FFF35CF3(uVar2);
    }
    if ((DAT_000017a4 == 1) && (DAT_0000dae7 == '\0')) {
     do {
      iVar1 = sub_FFF5E27D(auStack_8);
     } while (iVar1 != 0);
     sub_FFF5E079(0);
     while (iVar1 = sub_FFF5E27D(auStack_8), iVar1 == 0x16) {
      sub_FFF430F9();
     }
    }
    DAT_0000dae6 = 0;
    DAT_0000dae7 = 0;
    DAT_0000dae8 = 1;
    while (bVar3 = sub_FFF35CBE(5), !bVar3) {
     sub_FFF430F9();
    }
    DAT_0000dae8 = 0;
    return;
   }
   iVar1 = 0;
  }
  sub_FFF35CF3(iVar1);
  sub_FFF64DFE();
  uVar2 = sub_FFF6A2BA();
  sub_FFF0C94B(uVar2);
 } while( true );
}

/* @@ 0xFFF1CD23 sub_FFF1CD23 | 523B | ghidra | callers(2): sub_FFF1C0A5, sub_FFF1CF3E */
undefined4 sub_FFF1CD23(char param_1)
{
 bool bVar3;
 int iVar1;
 undefined4 uVar2;
 byte bVar4;
 if (DAT_0000aaf9 == '\0') {
  DAT_0000da53._1_1_ = 0;
  if (DAT_0000893a == '\0') {
   bVar4 = 0;
  }
  else if (DAT_0000893a == '\x01') {
   bVar4 = 6;
  }
  else if (DAT_0000893a == '\x02') {
   bVar4 = 0x26;
  }
  else {
   bVar4 = 0x96;
  }
  DAT_0000370a = 0;
  if (param_1 == '\0') {
   sub_FFF24F2D();
   sub_FFF11A3B();
   DAT_0000af79 = 0;
   bVar3 = sub_FFF3BE02((uint)DAT_0000c0d9);
   if (bVar3) {
    if (DAT_000005f9 == '\0') {
     if ((((DAT_000005e8 == '\x05') || (DAT_000005e8 == '\x02')) || (DAT_000005e8 == '\x03'))
      || (DAT_000005e8 == '\x04')) {
      DAT_000005e8 = '\0';
     }
    }
    else {
     sub_FFF16628();
    }
   }
   DAT_0000d5ab = DAT_0000d5ab | 0x10;
  }
  else {
   DAT_0000aefc = 0xb;
   sub_FFF24EDF(5,0);
   DAT_0000da5f = 0;
  }
  sub_FFF1763A(0);
  sub_FFF688F6();
  sub_FFF140A9();
  DAT_0000da7a = 0;
  DAT_0000da7c = 0;
  sub_FFF3ACD7();
  sub_FFF0EBF4();
  sub_FFF3DA0B();
  sub_FFF199C4();
  do {
   sub_FFF362DD();
   sub_FFF4184B();
   sub_FFF18F4B();
   sub_FFF05C1A();
   sub_FFF3D6F5();
   sub_FFF06F87();
   sub_FFF19636();
   sub_FFF1987A();
   sub_FFF35D6D();
   sub_FFF1268F();
   sub_FFF19765();
   sub_FFF1832D();
   sub_FFF363A5('\0');
   sub_FFF190F0();
   sub_FFF193E0();
   sub_FFF196CB();
   sub_FFF1366C();
   if (DAT_0000aaf7 == '\0') {
    sub_FFF24FE3();
    sub_FFF246FB();
   }
  } while (((DAT_0000da84 != '\0') || ((byte)DAT_0000da53 < bVar4)) ||
      ((bVar3 = sub_FFF0C168(), bVar3 ||
      ((iVar1 = sub_FFF3DA5F(), iVar1 != 0 && (DAT_0000370a < 0x1e))))));
  if (DAT_0000aaf7 == '\0') {
   do {
    do {
     sub_FFF246FB();
    } while ((DAT_0000b980 & 0x10) != 0);
   } while (((DAT_0000d5ab & 1) != 0) || ((DAT_0000b980 & 2) != 0));
  }
  sub_FFF4075B();
  sub_FFF03154();
 }
 do {
  sub_FFF05C1A();
  sub_FFF1268F();
 } while ((DAT_000089c2 & 0x80) != 0);
 sub_FFF1CC36();
 if (DAT_0000d5b7 == '\0') {
  sub_FFF17626();
 }
 if (param_1 != '\0') {
  do {
  } while (DAT_0000da5f < 0x46);
  sub_FFF24F2D();
 }
 sub_FFF58296();
 while (((((DAT_0000dae5 & 0x80) != 0 || ((DAT_0000dae4 & 1) != 0)) || ((DAT_0000dae4 & 2) != 0))
    || ((DAT_0000dae4 & 0x40) != 0))) {
  sub_FFF43139();
 }
 uVar2 = sub_FFF4311E();
 return uVar2;
}

/* @@ 0xFFF1CF2E sub_FFF1CF2E | 37B | ghidra | callers(7): sub_FFF03742, sub_FFF09BBD, sub_FFF09BC6, sub_FFF09C4D, sub_FFF09C73 */
void sub_FFF1CF2E(undefined1 param_1)
{
 DAT_0000d5b8 = param_1;
 sub_FFF34AA5();
 sub_FFF6599C();
 return;
}

