/* @@ 0xFFF2D4F9 sub_FFF2D4F9 | 83B | ghidra | callers(3): sub_FFF2D6C1, sub_FFF2D725, sub_FFF2D758 */
void sub_FFF2D4F9(short *param_1,char *param_2,char *param_3,char param_4)
{
 int iVar1;
 short sVar2;
 uint uVar3;
 ushort auStack_10 [2];
 if (param_4 == '\0') {
  uVar3 = (uint)*param_1;
  *param_3 = '\0';
  if ((int)uVar3 < 0) {
   uVar3 = -uVar3;
   *param_3 = '\x01';
  }
  sub_FFF1A9E2((undefined1 *)auStack_10,uVar3 & 0xffff);
  sub_FFF1AA71(param_2,(byte *)auStack_10,2);
  return;
 }
 sub_FFF1AA5B((char *)auStack_10,param_2,2);
 iVar1 = sub_FFF1A96B(auStack_10);
 sVar2 = (short)iVar1;
 if (*param_3 == '\x01') {
  sVar2 = -sVar2;
 }
 *param_1 = sVar2;
 return;
}

/* @@ 0xFFF2D54C sub_FFF2D54C | 203B | ghidra | callers(3): sub_FFF2D862, sub_FFF2D8AE, sub_FFF2D8EB | strings: ----- */
/* WARNING: Type propagation algorithm not settling */
void sub_FFF2D54C(int *param_1,char *param_2,char *param_3,char param_4)
{
 int iVar1;
 char *pcVar2;
 char cVar3;
 undefined *puVar4;
 undefined2 local_18;
 char local_14;
 char acStack_13 [7];
 if (param_4 != '\0') {
  iVar1 = sub_FFF7B5FB(param_2,"-----",5);
  if (iVar1 == 0) {
   puVar4 = (undefined *)0x7fffffff;
  }
  else {
   local_14 = '\0';
   pcVar2 = acStack_13;
   for (iVar1 = 5; iVar1 != 0; iVar1 = iVar1 + -1) {
    *pcVar2 = *param_2;
    pcVar2 = pcVar2 + 1;
    param_2 = param_2 + 1;
   }
   local_18._0_1_ = 0;
   sub_FFF1AA5B((char *)((int)&local_18 + 1),&local_14,3);
   iVar1 = sub_FFF1A995(&local_18);
   puVar4 = (undefined *)(iVar1 * 10);
   cVar3 = sub_FFF15698();
   if (cVar3 == '\0') {
    puVar4 = sub_FFF4A8A1((uint)puVar4);
   }
   if (*param_3 == '\x01') {
    puVar4 = (undefined *)-(int)puVar4;
   }
  }
  *param_1 = (int)puVar4;
  return;
 }
 puVar4 = (undefined *)*param_1;
 if (puVar4 == (undefined *)0x7fffffff) {
  for (iVar1 = 5; iVar1 != 0; iVar1 = iVar1 + -1) {
   *param_2 = '-';
   param_2 = param_2 + 1;
  }
  return;
 }
 *param_3 = '\0';
 if ((int)puVar4 < 0) {
  puVar4 = (undefined *)-(int)puVar4;
  *param_3 = '\x01';
 }
 if (DAT_0000c34e == '\0') {
  puVar4 = sub_FFF4A8FB((uint)puVar4);
 }
 sub_FFF1AA0A((int)&local_18,(int)(puVar4 + 5) / 10,4);
 sub_FFF1AA71(&local_14,(byte *)((int)&local_18 + 1),3);
 pcVar2 = acStack_13;
 for (iVar1 = 5; iVar1 != 0; iVar1 = iVar1 + -1) {
  *param_2 = *pcVar2;
  param_2 = param_2 + 1;
  pcVar2 = pcVar2 + 1;
 }
 return;
}

/* @@ 0xFFF2D617 sub_FFF2D617 | 53B | ghidra | callers(2): sub_FFF2D64C, sub_FFF38DB3 */
void sub_FFF2D617(void)
{
 uint uVar1;
 uint local_8;
 uVar1 = (uint)DAT_0000b152;
 sub_FFF3E934();
 sub_FFF3EA12();
 local_8 = DAT_0000d5cb;
 sub_FFF2DBDA(&local_8,*(char **)(&DAT_fff85b60 + uVar1 * 0x24),'\0');
 return;
}

/* @@ 0xFFF2D64C sub_FFF2D64C | 66B | ghidra | callers(0):  */
void sub_FFF2D64C(void)
{
 int iVar1;
 undefined2 in_stack_ffffffee;
 uint uVar2;
 iVar1 = (uint)DAT_0000b152 * 0x24;
 uVar2 = 0xfff2d664;
 sub_FFF2D617();
 sub_FFF1565A((&DAT_fff85b64)[iVar1],DAT_0000b153,*(undefined1 **)(&DAT_fff85b60 + iVar1),
       (undefined1 *)0x0,CONCAT13(5,CONCAT12((&DAT_fff85b65)[iVar1],in_stack_ffffffee)),
       *(undefined4 *)(&DAT_fff85b70 + iVar1),*(undefined4 *)(&DAT_fff85b74 + iVar1),
       uVar2 & 0xffffff);
 return;
}

/* @@ 0xFFF2D68E sub_FFF2D68E | 51B | ghidra | callers(0):  */
undefined4 sub_FFF2D68E(char *param_1)
{
 uint local_8;
 sub_FFF3E934();
 sub_FFF3EA12();
 sub_FFF2DBDA(&local_8,param_1,'\x01');
 if (DAT_0000d5cb != local_8) {
  DAT_0000d5cb = local_8;
  sub_FFF2D037();
 }
 return 1;
}

/* @@ 0xFFF2D6C1 sub_FFF2D6C1 | 30B | ghidra | callers(2): sub_FFF2D6DF, sub_FFF38DB3 */
void sub_FFF2D6C1(char *param_1)
{
 sub_FFF2D4F9(*(short **)(&DAT_fff85b58 + (uint)DAT_0000b152 * 0x24),
       *(char **)(&DAT_fff85b60 + (uint)DAT_0000b152 * 0x24),param_1,'\0');
 return;
}

/* @@ 0xFFF2D6DF sub_FFF2D6DF | 70B | ghidra | callers(0):  */
void sub_FFF2D6DF(void)
{
 int iVar1;
 undefined2 in_stack_ffffffea;
 undefined4 uVar2;
 char local_8 [4];
 iVar1 = (uint)DAT_0000b152 * 0x24;
 uVar2 = 0xfff2d6fb;
 sub_FFF2D6C1(local_8);
 sub_FFF1565A((&DAT_fff85b64)[iVar1],DAT_0000b153,*(undefined1 **)(&DAT_fff85b60 + iVar1),
       (undefined1 *)0x0,CONCAT13(4,CONCAT12((&DAT_fff85b65)[iVar1],in_stack_ffffffea)),
       *(undefined4 *)(&DAT_fff85b70 + iVar1),*(undefined4 *)(&DAT_fff85b74 + iVar1),
       CONCAT13(local_8[0],(int3)uVar2));
 return;
}

/* @@ 0xFFF2D725 sub_FFF2D725 | 51B | ghidra | callers(0):  */
undefined4 sub_FFF2D725(char *param_1,undefined4 param_2,undefined3 param_3,undefined1 *param_4)
{
 undefined4 uVar1;
 char local_10;
 undefined3 uStack_f;
 short local_c [2];
 _local_10 = CONCAT13((char)param_3,param_3);
 *param_4 = 4;
 sub_FFF2D4F9(local_c,param_1,&local_10,'\x01');
 uVar1 = 0;
 if ((local_c[0] < -9999) || (9999 < local_c[0])) {
  uVar1 = 1;
  *param_4 = 2;
 }
 return uVar1;
}

/* @@ 0xFFF2D758 sub_FFF2D758 | 57B | ghidra | callers(0):  */
undefined4 sub_FFF2D758(char *param_1,undefined4 param_2,undefined3 param_3)
{
 uint uVar1;
 char local_c;
 undefined3 uStack_b;
 short local_8 [2];
 uVar1 = (uint)DAT_0000b152;
 _local_c = CONCAT13((char)param_3,param_3);
 sub_FFF2D4F9(local_8,param_1,&local_c,'\x01');
 if (local_8[0] != **(short **)(&DAT_fff85b58 + uVar1 * 0x24)) {
  **(short **)(&DAT_fff85b58 + uVar1 * 0x24) = local_8[0];
  sub_FFF2D037();
 }
 return 1;
}

/* @@ 0xFFF2D791 sub_FFF2D791 | 92B | ghidra | callers(0):  */
void sub_FFF2D791(char param_1)
{
 int iVar1;
 undefined1 uVar2;
 undefined2 in_stack_ffffffe6;
 uint3 in_stack_fffffff1;
 uint uVar3;
 char local_c [4];
 iVar1 = (uint)DAT_0000b152 * 0x24;
 uVar3 = (uint)in_stack_fffffff1;
 sub_FFF2DAAE(param_1,*(ushort **)(&DAT_fff85b58 + iVar1),*(byte **)(&DAT_fff85b60 + iVar1),local_c
       ,uVar3);
 uVar2 = 7;
 if (param_1 == '\0') {
  uVar2 = 6;
 }
 sub_FFF1565A((&DAT_fff85b64)[iVar1],DAT_0000c34d,*(undefined1 **)(&DAT_fff85b60 + iVar1),
       (undefined1 *)0x0,CONCAT13(uVar2,CONCAT12((&DAT_fff85b65)[iVar1],in_stack_ffffffe6)),
       *(undefined4 *)(&DAT_fff85b70 + iVar1),*(undefined4 *)(&DAT_fff85b74 + iVar1),
       CONCAT13(local_c[0],(int3)uVar3));
 return;
}

/* @@ 0xFFF2D7ED sub_FFF2D7ED | 79B | ghidra | callers(0):  */
undefined4 sub_FFF2D7ED(char param_1,byte *param_2,undefined4 param_3,undefined3 param_4)
{
 int iVar1;
 undefined1 *puVar2;
 ushort *puVar3;
 uint uVar4;
 int iVar5;
 undefined3 in_stack_fffffff1;
 char local_c;
 undefined3 uStack_b;
 ushort auStack_8 [2];
 iVar5 = (uint)DAT_0000b152 * 0x24;
 _local_c = CONCAT13((char)param_4,param_4);
 sub_FFF2DAAE(param_1,auStack_8,param_2,&local_c,CONCAT13(1,in_stack_fffffff1));
 iVar1 = sub_FFF7B5FB((char *)auStack_8,*(char **)(&DAT_fff85b58 + iVar5),
           (uint)(byte)(&DAT_fff85b5c)[iVar5]);
 if (iVar1 != 0) {
  puVar2 = *(undefined1 **)(&DAT_fff85b58 + iVar5);
  puVar3 = auStack_8;
  for (uVar4 = (uint)(byte)(&DAT_fff85b5c)[iVar5]; uVar4 != 0; uVar4 = uVar4 - 1) {
   *puVar2 = *(undefined1 *)puVar3;
   puVar2 = puVar2 + 1;
   puVar3 = (ushort *)((int)puVar3 + 1);
  }
  sub_FFF2D037();
 }
 return 1;
}

/* @@ 0xFFF2D83C sub_FFF2D83C | 97B | ghidra | callers(1): sub_FFF2D84F */
void sub_FFF2D83C(void)
{
 sub_FFF2D791('\0');
 return;
}

/* @@ 0xFFF2D841 sub_FFF2D841 | 93B | ghidra | callers(1): sub_FFF2D854 */
void sub_FFF2D841(byte *param_1,undefined4 param_2,uint3 param_3)
{
 sub_FFF2D7ED('\0',param_1,param_2,param_3 & 0xff);
 return;
}

/* @@ 0xFFF2D84F sub_FFF2D84F | 97B | ghidra | callers(0):  */
void sub_FFF2D84F(void)
{
 sub_FFF2D791('\x01');
 return;
}

/* @@ 0xFFF2D854 sub_FFF2D854 | 93B | ghidra | callers(0):  */
void sub_FFF2D854(byte *param_1,undefined4 param_2,uint3 param_3)
{
 sub_FFF2D7ED('\x01',param_1,param_2,param_3 & 0xff);
 return;
}

/* @@ 0xFFF2D862 sub_FFF2D862 | 76B | ghidra | callers(0):  */
void sub_FFF2D862(void)
{
 int iVar1;
 undefined2 in_stack_ffffffea;
 undefined4 uVar2;
 char local_8 [4];
 iVar1 = (uint)DAT_0000b152 * 0x24;
 uVar2 = 0xfff2d884;
 sub_FFF2D54C(*(int **)(&DAT_fff85b58 + iVar1),*(char **)(&DAT_fff85b60 + iVar1),local_8,'\0');
 sub_FFF1565A((&DAT_fff85b64)[iVar1],DAT_0000c34e,*(undefined1 **)(&DAT_fff85b60 + iVar1),
       (undefined1 *)0x0,CONCAT13(5,CONCAT12((&DAT_fff85b65)[iVar1],in_stack_ffffffea)),
       *(undefined4 *)(&DAT_fff85b70 + iVar1),*(undefined4 *)(&DAT_fff85b74 + iVar1),
       CONCAT13(local_8[0],(int3)uVar2));
 return;
}

/* @@ 0xFFF2D8AE sub_FFF2D8AE | 61B | ghidra | callers(0):  */
undefined4 sub_FFF2D8AE(char *param_1,undefined4 param_2,undefined3 param_3,undefined1 *param_4)
{
 undefined4 uVar1;
 char local_10;
 undefined3 uStack_f;
 int local_c;
 _local_10 = CONCAT13((char)param_3,param_3);
 *param_4 = 4;
 sub_FFF2D54C(&local_c,param_1,&local_10,'\x01');
 uVar1 = 0;
 if ((local_c != 0x7fffffff) && ((local_c < -0x50194 || (0x50194 < local_c)))) {
  uVar1 = 1;
  *param_4 = 2;
 }
 return uVar1;
}

/* @@ 0xFFF2D8EB sub_FFF2D8EB | 57B | ghidra | callers(0):  */
undefined4 sub_FFF2D8EB(char *param_1,undefined4 param_2,undefined3 param_3)
{
 uint uVar1;
 char local_c;
 undefined3 uStack_b;
 int local_8;
 uVar1 = (uint)DAT_0000b152;
 _local_c = CONCAT13((char)param_3,param_3);
 sub_FFF2D54C(&local_8,param_1,&local_c,'\x01');
 if (local_8 != **(int **)(&DAT_fff85b58 + uVar1 * 0x24)) {
  **(int **)(&DAT_fff85b58 + uVar1 * 0x24) = local_8;
  sub_FFF2D037();
 }
 return 1;
}

/* @@ 0xFFF2D924 sub_FFF2D924 | 24B | ghidra | callers(1): sub_FFF1E125 */
bool sub_FFF2D924(void)
{
 int iVar1;
 iVar1 = sub_FFF7B5FB(&DAT_0000d17b,&DAT_0000af7c,0xc);
 return iVar1 != 0;
}

/* @@ 0xFFF2D93C sub_FFF2D93C | 121B | ghidra | callers(0):  */
void sub_FFF2D93C(void)
{
 int iVar1;
 undefined2 in_stack_ffffffde;
 uint uVar2;
 uint local_14;
 uVar2 = (uint)DAT_0000b153;
 iVar1 = (uint)DAT_0000b152 * 0x24;
 local_14 = (&DAT_0000c1c0)[uVar2 * 2];
 sub_FFF2DC9D(&local_14,(char *)((int)&DAT_0000b154 + 1),'\0');
 local_14 = (&DAT_0000c1c4)[uVar2 * 2];
 uVar2 = 0xfff2d98d;
 sub_FFF2DC9D(&local_14,&DAT_0000b15e,'\0');
 sub_FFF1565A((&DAT_fff85b64)[iVar1],DAT_0000b153,(undefined1 *)((int)&DAT_0000b154 + 1),
       &DAT_0000b15e,CONCAT13(9,CONCAT12((&DAT_fff85b65)[iVar1],in_stack_ffffffde)),
       *(undefined4 *)(&DAT_fff85b70 + iVar1),*(undefined4 *)(&DAT_fff85b74 + iVar1),
       uVar2 & 0xffffff);
 return;
}

/* @@ 0xFFF2D9B5 sub_FFF2D9B5 | 165B | ghidra | callers(0):  */
undefined4 sub_FFF2D9B5(char *param_1,char *param_2,uint param_3,undefined1 *param_4)
{
 uint uVar1;
 uint uVar2;
 int iVar3;
 uint uVar4;
 undefined4 uVar5;
 uint local_28 [2];
 byte local_20 [4];
 uint local_1c;
 uint local_18;
 uVar1 = param_3 & 0xff;
 uVar5 = 2;
 if (uVar1 != 0) {
  uVar5 = 1;
 }
 *param_4 = 2;
 uVar2 = (uint)DAT_0000b153;
 sub_FFF2DC9D(local_28,param_1,'\x01');
 sub_FFF2DC9D(local_28 + 1,param_2,'\x01');
 iVar3 = sub_FFF0E548(local_28[0],'\0');
 local_20[0] = (byte)iVar3;
 uVar4 = sub_FFF0E548(local_28[1],'\0');
 local_20[1] = (char)uVar4;
 if (((local_20[uVar1] & 0x80) == 0) &&
  ((uVar1 == 0 || ((uVar4 == local_20[0] && (local_28[0] <= local_28[1])))))) {
  sub_FFF295CD((int *)&local_18,(int *)&local_1c,uVar2);
  if (((local_18 == 0) || (local_18 < local_28[uVar1])) &&
   ((local_1c == 0 || (local_28[uVar1] < local_1c)))) {
   uVar5 = 0;
   *param_4 = 4;
   if ((uVar1 == 0) && ((uVar4 != local_20[0] || (local_28[1] < local_28[0])))) {
    uVar5 = 1;
   }
  }
 }
 return uVar5;
}

/* @@ 0xFFF2DA5A sub_FFF2DA5A | 84B | ghidra | callers(0):  */
undefined4 sub_FFF2DA5A(char *param_1,char *param_2)
{
 uint uVar1;
 uint local_10;
 uint local_c;
 uVar1 = (uint)DAT_0000b153;
 sub_FFF2DC9D(&local_10,param_1,'\x01');
 sub_FFF2DC9D(&local_c,param_2,'\x01');
 if ((local_10 != (&DAT_0000c1c0)[uVar1 * 2]) || ((&DAT_0000c1c4)[uVar1 * 2] != local_c)) {
  (&DAT_0000c1c0)[uVar1 * 2] = local_10;
  (&DAT_0000c1c4)[uVar1 * 2] = local_c;
  sub_FFF2D037();
  sub_FFF2C54B((uint)DAT_0000b152);
 }
 return 1;
}

/* @@ 0xFFF2DAAE sub_FFF2DAAE | 300B | ghidra | callers(10): sub_FFF2D83C, sub_FFF2D841, sub_FFF51715, sub_FFF5173F, sub_FFF51787 */
void sub_FFF2DAAE(char param_1,ushort *param_2,byte *param_3,char *param_4,undefined4 param_5)
{
 char cVar2;
 uint uVar1;
 char cVar3;
 bool bVar4;
 byte local_20;
 byte local_1f;
 byte local_1e;
 char local_1d;
 byte local_1c;
 byte local_1b;
 if (param_5._0_1_ != '\0') {
  cVar2 = sub_FFF15698();
  cVar3 = '\x03';
  if (cVar2 == '\0') {
   cVar3 = '\x01';
  }
  bVar4 = param_1 != '\0';
  if (bVar4) {
   local_20 = *param_3 * 'd';
  }
  else {
   local_20 = 0;
  }
  local_20 = local_20 + param_3[bVar4] * '\n' + param_3[bVar4 + 1];
  sub_FFF1AA5B((char *)&local_1c,(char *)(param_3 + bVar4 + 2),2);
  uVar1 = sub_FFF1A958((uint)local_1c);
  local_1f = (byte)uVar1;
  uVar1 = sub_FFF1A958((uint)local_1b);
  local_1e = (byte)uVar1;
  cVar2 = *param_4;
  if (cVar2 == '\x03') {
   local_1d = 0x53;
  }
  else if (cVar2 == '\x04') {
   local_1d = 0x45;
  }
  else if (cVar2 == '\x05') {
   local_1d = 0x57;
  }
  else {
   local_1d = 0x4e;
  }
  sub_FFF5640D((byte *)param_2,&local_20,cVar3);
  return;
 }
 cVar2 = '\x03';
 if (DAT_0000c34d == '\0') {
  cVar2 = '\x01';
 }
 sub_FFF56456(&local_20,param_2,cVar2);
 bVar4 = param_1 != '\0';
 if (bVar4) {
  *param_3 = local_20 / 100;
 }
 param_3[bVar4] = (byte)(((uint)local_20 % 100) / 10);
 param_3[bVar4 + 1] = local_20 % 10;
 uVar1 = sub_FFF1A9C9((uint)local_1f);
 local_1c = (byte)uVar1;
 uVar1 = sub_FFF1A9C9((uint)local_1e);
 local_1b = (byte)uVar1;
 sub_FFF1AA71(param_3 + bVar4 + 2,&local_1c,2);
 if (local_1d == 'S') {
  *param_4 = '\x03';
  return;
 }
 if (local_1d == 'E') {
  *param_4 = '\x04';
  return;
 }
 if (local_1d == 'W') {
  *param_4 = '\x05';
  return;
 }
 *param_4 = '\x02';
 return;
}

/* @@ 0xFFF2DBDA sub_FFF2DBDA | 92B | ghidra | callers(3): sub_FFF2D617, sub_FFF2D68E, sub_FFF2DE06 */
/* WARNING: Type propagation algorithm not settling */
void sub_FFF2DBDA(uint *param_1,char *param_2,char param_3)
{
 char *pcVar1;
 int iVar2;
 undefined2 local_14;
 char acStack_10 [5];
 undefined1 local_b;
 if (param_3 == '\0') {
  sub_FFF1AA0A((int)&local_14,*param_1 / 10,4);
  sub_FFF1AA71(acStack_10,(byte *)((int)&local_14 + 1),3);
  pcVar1 = acStack_10;
  for (iVar2 = 5; iVar2 != 0; iVar2 = iVar2 + -1) {
   *param_2 = *pcVar1;
   param_2 = param_2 + 1;
   pcVar1 = pcVar1 + 1;
  }
  return;
 }
 pcVar1 = acStack_10;
 for (iVar2 = 5; iVar2 != 0; iVar2 = iVar2 + -1) {
  *pcVar1 = *param_2;
  pcVar1 = pcVar1 + 1;
  param_2 = param_2 + 1;
 }
 local_b = 0;
 local_14._0_1_ = 0;
 sub_FFF1AA5B((char *)((int)&local_14 + 1),acStack_10,3);
 iVar2 = sub_FFF1A995(&local_14);
 *param_1 = iVar2 * 10;
 return;
}

/* @@ 0xFFF2DC36 sub_FFF2DC36 | 103B | ghidra | callers(3): sub_FFF51680, sub_FFF516BA, sub_FFF516D3 */
void sub_FFF2DC36(uint *param_1,char *param_2,char param_3)
{
 char *pcVar1;
 int iVar2;
 ushort auStack_14 [2];
 char local_10;
 char acStack_f [6];
 undefined1 local_9;
 if (param_3 == '\0') {
  sub_FFF1AA0A((int)auStack_14,*param_1 / 10,4);
  sub_FFF1AA71(&local_10,(byte *)auStack_14,4);
  pcVar1 = acStack_f;
  for (iVar2 = 6; iVar2 != 0; iVar2 = iVar2 + -1) {
   *param_2 = *pcVar1;
   param_2 = param_2 + 1;
   pcVar1 = pcVar1 + 1;
  }
  return;
 }
 sub_FFF28053(param_2,'\x06',' ','\0');
 pcVar1 = acStack_f;
 for (iVar2 = 6; iVar2 != 0; iVar2 = iVar2 + -1) {
  *pcVar1 = *param_2;
  pcVar1 = pcVar1 + 1;
  param_2 = param_2 + 1;
 }
 local_9 = 0;
 local_10 = '\0';
 sub_FFF1AA5B((char *)auStack_14,&local_10,4);
 iVar2 = sub_FFF1A995(auStack_14);
 *param_1 = iVar2 * 10;
 return;
}

/* @@ 0xFFF2DC9D sub_FFF2DC9D | 95B | ghidra | callers(3): sub_FFF2D93C, sub_FFF2D9B5, sub_FFF2DA5A */
void sub_FFF2DC9D(uint *param_1,char *param_2,char param_3)
{
 uint uVar1;
 char *pcVar2;
 int iVar3;
 byte abStack_1c [8];
 char local_14;
 char acStack_13 [11];
 if (param_3 == '\0') {
  sub_FFF1AA0A((int)abStack_1c,*param_1,5);
  sub_FFF1AA71(&local_14,abStack_1c,5);
  pcVar2 = acStack_13;
  for (iVar3 = 9; iVar3 != 0; iVar3 = iVar3 + -1) {
   *param_2 = *pcVar2;
   param_2 = param_2 + 1;
   pcVar2 = pcVar2 + 1;
  }
  return;
 }
 sub_FFF28053(param_2,'\t',' ','\0');
 pcVar2 = acStack_13;
 for (iVar3 = 9; iVar3 != 0; iVar3 = iVar3 + -1) {
  *pcVar2 = *param_2;
  pcVar2 = pcVar2 + 1;
  param_2 = param_2 + 1;
 }
 local_14 = '\0';
 sub_FFF1AA5B((char *)abStack_1c,&local_14,5);
 uVar1 = sub_FFF1A9AD(abStack_1c);
 *param_1 = uVar1;
 return;
}

/* @@ 0xFFF2DCFC sub_FFF2DCFC | 92B | ghidra | callers(3): sub_FFF5154E, sub_FFF51590, sub_FFF51614 */
void sub_FFF2DCFC(uint *param_1,char *param_2,char param_3)
{
 uint uVar1;
 char *pcVar2;
 int iVar3;
 byte abStack_1c [8];
 char acStack_14 [12];
 if (param_3 == '\0') {
  sub_FFF1AA0A((int)abStack_1c,*param_1,5);
  sub_FFF1AA71(acStack_14,abStack_1c,5);
  pcVar2 = acStack_14;
  for (iVar3 = 10; iVar3 != 0; iVar3 = iVar3 + -1) {
   *param_2 = *pcVar2;
   param_2 = param_2 + 1;
   pcVar2 = pcVar2 + 1;
  }
  return;
 }
 sub_FFF28053(param_2,'\n',' ','\0');
 pcVar2 = acStack_14;
 for (iVar3 = 10; iVar3 != 0; iVar3 = iVar3 + -1) {
  *pcVar2 = *param_2;
  pcVar2 = pcVar2 + 1;
  param_2 = param_2 + 1;
 }
 sub_FFF1AA5B((char *)abStack_1c,acStack_14,5);
 uVar1 = sub_FFF1A9AD(abStack_1c);
 *param_1 = uVar1;
 return;
}

/* @@ 0xFFF2DD58 sub_FFF2DD58 | 82B | ghidra | callers(0):  */
undefined4 sub_FFF2DD58(char *param_1,undefined4 param_2,undefined4 param_3,undefined1 *param_4)
{
 char cVar1;
 undefined4 uVar2;
 *param_4 = 4;
 uVar2 = 0;
 if ((5 < (byte)param_1[2]) ||
  ((*param_1 == '\t' &&
   ((((param_1[1] != '\0' || (param_1[2] != 0)) || (param_1[3] != '\0')) ||
   ((param_1[4] != '\0' || (param_1[5] != '\0')))))))) {
  uVar2 = 1;
  *param_4 = 2;
 }
 cVar1 = sub_FFF15698();
 if ((cVar1 == '\x01') && (5 < (byte)param_1[4])) {
  uVar2 = 1;
  *param_4 = 2;
 }
 return uVar2;
}

/* @@ 0xFFF2DDAA sub_FFF2DDAA | 92B | ghidra | callers(0):  */
undefined4 sub_FFF2DDAA(byte *param_1,undefined4 param_2,undefined4 param_3,undefined1 *param_4)
{
 char cVar1;
 undefined4 uVar2;
 *param_4 = 4;
 uVar2 = 0;
 if (((5 < param_1[3]) || (1 < *param_1)) ||
  ((*param_1 == 1 &&
   ((8 < param_1[1] ||
   ((param_1[1] == 8 &&
    ((((param_1[2] != 0 || (param_1[3] != 0)) || (param_1[4] != 0)) ||
    ((param_1[5] != 0 || (param_1[6] != 0)))))))))))) {
  uVar2 = 1;
  *param_4 = 2;
 }
 cVar1 = sub_FFF15698();
 if ((cVar1 == '\x01') && (5 < param_1[5])) {
  uVar2 = 1;
  *param_4 = 2;
 }
 return uVar2;
}

/* @@ 0xFFF2DE06 sub_FFF2DE06 | 41B | ghidra | callers(0):  */
bool sub_FFF2DE06(char *param_1,undefined4 param_2,undefined4 param_3,undefined1 *param_4)
{
 uint uVar1;
 uint local_c;
 *param_4 = 4;
 sub_FFF2DBDA(&local_c,param_1,'\x01');
 uVar1 = sub_FFF3F409('\0');
 if (uVar1 < local_c) {
  *param_4 = 2;
 }
 return uVar1 < local_c;
}

/* @@ 0xFFF2DE2F sub_FFF2DE2F | 179B | ghidra | callers(3): sub_FFF2DF2D, sub_FFF37AED, sub_FFF38DB3 */
char * sub_FFF2DE2F(undefined2 *param_1,ushort *param_2,undefined2 *param_3)
{
 char cVar1;
 uint uVar2;
 ushort uVar4;
 int iVar3;
 undefined2 uVar5;
 ushort uVar7;
 ushort uVar6;
 char *pcVar8;
 undefined2 uVar9;
 uVar2 = sub_FFF3BE25((uint)DAT_0000c0d9);
 pcVar8 = (char *)0x0;
 uVar5 = 0x104;
 uVar7 = 0xad;
 uVar6 = 0xad;
 uVar9 = 0x42;
 if (uVar2 == 2) {
  uVar4 = DAT_00003420 & 3;
 }
 else {
  uVar4 = DAT_00003420;
 }
 if (DAT_0000c0d9 == 0x6d) {
  uVar5 = 0xa7;
 }
 else if ((DAT_0000c0d9 == 0xaa) || (DAT_0000c0d9 == 0x5b)) {
  uVar6 = DAT_0000c0d9;
 }
 else {
  uVar6 = uVar7;
  if (DAT_000036ad == -1) {
   if (DAT_0000c0d9 == 0x26) {
    uVar5 = DAT_0000341e;
   }
   else {
    uVar6 = DAT_0000c0d9;
   }
  }
  else {
   iVar3 = (uint)uVar4 * 3;
   pcVar8 = &DAT_0000af8a + iVar3;
   cVar1 = *pcVar8;
   if (cVar1 == '\x02') {
    uVar5 = *(undefined2 *)((int)&DAT_0000af8b + iVar3);
   }
   else if (cVar1 == '\x01') {
    uVar6 = *(ushort *)((int)&DAT_0000af8b + iVar3);
   }
   else if (cVar1 == '\x03') {
    uVar9 = *(undefined2 *)((int)&DAT_0000af8b + iVar3);
   }
  }
 }
 if (param_1 != (undefined2 *)0x0) {
  *param_1 = uVar5;
 }
 if (param_2 != (ushort *)0x0) {
  *param_2 = uVar6;
 }
 if (param_3 != (undefined2 *)0x0) {
  *param_3 = uVar9;
 }
 return pcVar8;
}

/* @@ 0xFFF2DEE2 sub_FFF2DEE2 | 75B | ghidra | callers(3): sub_FFF2DF2D, sub_FFF2E41D, sub_FFF38DB3 */
uint sub_FFF2DEE2(short param_1,undefined2 *param_2,undefined1 *param_3)
{
 uint uVar1;
 uint uVar2;
 undefined1 uVar3;
 undefined2 uVar4;
 uVar2 = 0;
 uVar4 = 0xd2;
 uVar3 = 0x11;
 uVar1 = (uint)(ushort)param_1;
 while ((uVar1 != (ushort)(&DAT_fff8c9da)[uVar2 * 3] &&
    (uVar1 != (ushort)(&DAT_fff8c9dc)[uVar2 * 3]))) {
  uVar2 = uVar2 + 1 & 0xff;
  if (0x11 < uVar2) {
LAB_fff2df1d:
   if (param_2 != (undefined2 *)0x0) {
    *param_2 = uVar4;
   }
   if (param_3 == (undefined1 *)0x0) {
    return uVar1;
   }
   *param_3 = uVar3;
   return uVar1;
  }
 }
 uVar4 = (&DAT_fff8c9dc)[uVar2 * 3];
 uVar3 = (&DAT_fff8c9de)[uVar2 * 6];
 goto LAB_fff2df1d;
}

/* @@ 0xFFF2DF2D sub_FFF2DF2D | 43B | ghidra | callers(2): sub_FFF2E3BE, sub_FFF2E41D */
undefined2 sub_FFF2DF2D(void)
{
 short local_c [2];
 ushort local_8 [2];
 undefined2 local_4 [2];
 sub_FFF2DE2F((undefined2 *)0x0,local_8,local_c);
 if (local_c[0] != 0x42) {
  local_8[0] = DAT_0000c0d9;
 }
 sub_FFF2DEE2(local_8[0],local_4,(undefined1 *)0x0);
 return local_4[0];
}

/* @@ 0xFFF2DF58 sub_FFF2DF58 | 43B | ghidra | callers(1): sub_FFF08DD6 */
undefined4 sub_FFF2DF58(char param_1)
{
 int iVar1;
 undefined2 *puVar2;
 puVar2 = &DAT_fff8c9da;
 iVar1 = 0x12;
 do {
  if (param_1 == *(char *)(puVar2 + 2)) {
   if (puVar2[1] == DAT_0000c0d9) {
    return 1;
   }
   return 0;
  }
  puVar2 = puVar2 + 3;
  iVar1 = iVar1 + -1;
 } while (iVar1 != 0);
 return 0;
}

/* @@ 0xFFF2DF83 sub_FFF2DF83 | 1083B | ghidra | callers(0):  */
bool sub_FFF2DF83(char param_1)
{
 byte bVar1;
 ushort uVar2;
 char *pcVar3;
 char cVar6;
 int iVar4;
 bool bVar7;
 short sVar5;
 byte *pbVar8;
 ushort local_1c [2];
 ushort local_18 [2];
 ushort local_14 [2];
 local_14[0] = 0x104;
 local_18[0] = 0xad;
 local_1c[0] = 0x42;
 pcVar3 = sub_FFF2DE2F(local_14,local_18,local_1c);
 pbVar8 = (byte *)0x0;
 if (local_14[0] == 0x104) {
  if (local_18[0] == 0xad) {
   if (local_1c[0] != 0x42) {
    pbVar8 = &DAT_fff7faf5 + (uint)local_1c[0] * 0xc;
   }
  }
  else {
   pbVar8 = sub_FFF3BF39((uint)local_18[0],pcVar3 != (char *)0x0);
  }
 }
 else {
  pbVar8 = &DAT_fff81d39 + (uint)local_14[0] * 0x20;
 }
 if (pbVar8 == (byte *)0x0) {
  return true;
 }
 if (param_1 == 'g') {
  bVar1 = *pbVar8 & 0x20;
LAB_fff2dffc:
  return bVar1 != 0;
 }
 if (param_1 == 'n') {
  bVar1 = *pbVar8 & 0x40;
  goto LAB_fff2dffc;
 }
 if (param_1 == 'p') {
  bVar7 = (*pbVar8 & 0x80) != 0;
  if ((local_18[0] == 0xc5) &&
   ((((DAT_0000d3be & 0x80) != 0 || (DAT_0000bf33 != '\0')) ||
    (cVar6 = sub_FFF435AA(), cVar6 != '\0')))) {
   bVar7 = true;
  }
  if (local_14[0] == 0x104) {
   return bVar7;
  }
  iVar4 = sub_FFF2C26A((char)local_14[0]);
  if (iVar4 == 0) {
   return bVar7;
  }
  return true;
 }
 if (((param_1 == 'h') || (param_1 == 'i')) || ((param_1 == 'j' || (param_1 == 'k')))) {
  if (DAT_0000c0d9 != 0x29) {
   return true;
  }
  bVar7 = sub_FFF2AF57((uint)(byte)((char)DAT_00003420 + 1));
  if (param_1 == 'h') {
   return bVar7;
  }
  if (param_1 == 'j') {
   return false;
  }
  return bVar7 || 99 < DAT_00003420 + 1;
 }
 if (param_1 == 'o') {
  if (DAT_0000c0d9 == 0xca) {
   return false;
  }
  return true;
 }
 if (param_1 == 'l') {
  if (DAT_0000c0d9 == 0x6d) {
   return false;
  }
  return true;
 }
 if (param_1 == 'm') {
  if (pcVar3 != (char *)0x0) {
   return true;
  }
  if (local_14[0] == 0xa8) {
   return false;
  }
  if (local_14[0] == 0xa9) {
   return false;
  }
  uVar2 = local_14[0];
  if (local_14[0] == 0xaa) {
   return false;
  }
joined_r0xfff2e0eb:
  if (uVar2 == 0xab) {
   return false;
  }
  return true;
 }
 if ((param_1 == 'q') || (param_1 == 'r')) {
  if (DAT_0000c0d9 == 0xaa) {
   return false;
  }
  return true;
 }
 uVar2 = DAT_0000c0d9;
 if (param_1 == 's') goto joined_r0xfff2e0eb;
 if (((param_1 == 't') || (param_1 == 'u')) || (param_1 == 'v')) {
  if (DAT_0000c0d9 == 0x6c) {
   return false;
  }
  return true;
 }
 if (param_1 == 'N') {
  if (DAT_0000c0d9 != 0x26) {
   return true;
  }
  if (local_14[0] == 0xf4) {
   return false;
  }
  return true;
 }
 if (param_1 == 'w') {
LAB_fff2e250:
  iVar4 = DAT_0000210c;
  if (DAT_0000c0d9 != 0x34) {
   return true;
  }
  goto joined_r0xfff2e268;
 }
 if (param_1 == 'x') {
  if ((DAT_0000c0d9 == 0x35) && ((DAT_0000d5a8 & 0x80) != 0)) {
   return true;
  }
  if ((DAT_0000c0d9 == 0x35) && (0 < DAT_00002110)) {
   return false;
  }
  if ((DAT_0000c0d9 == 0x72) && (1 < DAT_00002110)) {
   sVar5 = sub_FFF6B630();
joined_r0xfff2e24b:
   if (sVar5 != 0) {
    return false;
   }
  }
 }
 else if (param_1 == 'y') {
  if ((DAT_0000c0d9 == 0x35) && ((DAT_0000d5a8 & 0x80) != 0)) {
   return true;
  }
  if ((DAT_0000c0d9 == 0x34) && (0 < DAT_0000210c)) {
   return false;
  }
  if ((DAT_0000c0d9 == 0x35) && (0 < DAT_00002110)) {
   return false;
  }
  if ((DAT_0000c0d9 == 0x72) && (1 < DAT_00002110)) {
   sVar5 = sub_FFF6B630();
   goto joined_r0xfff2e24b;
  }
 }
 else {
  if (param_1 == 'z') goto LAB_fff2e250;
  if (param_1 != '{') {
   if (param_1 == '|') {
    if (DAT_0000c0d9 != 0x37) {
     return true;
    }
    if ((&DAT_000017a8)[(uint)DAT_00003420 * 0x18] != '\x01') {
     return true;
    }
   }
   else {
    if (param_1 != '}') {
     if (param_1 == '~') {
      if (DAT_0000c0d9 != 0x77) {
       return true;
      }
      if (DAT_0000c0fd == '\x02') {
       return false;
      }
      return true;
     }
     if (param_1 != '\x7f') {
      if (param_1 == '\x19') {
       if (DAT_0000c0d9 == 0x77) {
        return false;
       }
       return true;
      }
      if (param_1 == -0x80) {
       if (DAT_0000c0d9 != 0x77) {
        return true;
       }
       if (DAT_0000c0fd == '\0') {
        if ((DAT_0000c34a != '\0') && (DAT_0000c34a != '\x02')) {
         return false;
        }
       }
       else if ((DAT_0000c0fd != '\x02') && (DAT_0000c0fd != '\x03')) {
        return false;
       }
      }
      else if (param_1 == -0x7f) {
       if (DAT_0000c0d9 != 0x77) {
        return true;
       }
       if (DAT_0000c0fd == '\x02') {
        return true;
       }
       if (DAT_0000c0fd == '\x03') {
        return true;
       }
       return false;
      }
      return true;
     }
     if (DAT_0000c0d9 != 0x77) {
      return true;
     }
     if (DAT_0000c0fd == '\x03') {
      return false;
     }
     return true;
    }
    if (DAT_0000c0d9 != 0x37) {
     return true;
    }
   }
   if (DAT_00011ad4 != '\0') {
    return true;
   }
   if (DAT_0000c3e3 != '\0') {
    return true;
   }
   if ((DAT_0000d5a8 & 0x80) == 0) {
    return false;
   }
   return true;
  }
  if ((DAT_0000c0d9 == 0x35) && ((DAT_0000d5a8 & 0x80) != 0)) {
   return true;
  }
  if ((DAT_0000c0d9 == 0x35) && (0 < DAT_00002110)) {
   return false;
  }
  if ((DAT_0000c0d9 == 0x72) && (1 < DAT_00002110)) {
   return false;
  }
 }
 iVar4 = DAT_00002110;
 if (DAT_0000c0d9 != 0x73) {
  return true;
 }
joined_r0xfff2e268:
 if (iVar4 < 1) {
  return true;
 }
 return false;
}

/* @@ 0xFFF2E3BE sub_FFF2E3BE | 95B | ghidra | callers(1): sub_FFF38C14 */
void sub_FFF2E3BE(void)
{
 ushort uVar1;
 uVar1 = sub_FFF2DF2D();
 if (DAT_0000c0d9 == 0x2a) {
  DAT_0000c10b = (char)DAT_00003420 + '\x01';
 }
 else if (DAT_0000c0d9 == 0x2e) {
  DAT_0000c10f = DAT_0000c10f & 0xc3 | (byte)((DAT_00003420 + 1 & 0xf) << 2);
 }
 else if (DAT_0000c0d9 == 0xce) {
  DAT_0000c10d = (char)DAT_00003420;
 }
 if (uVar1 == 0xd2) {
  return;
 }
 sub_FFF3C0ED(uVar1);
 return;
}

/* @@ 0xFFF2E41D sub_FFF2E41D | 211B | ghidra | callers(1): sub_FFF38D5A */
uint sub_FFF2E41D(void)
{
 ushort uVar3;
 bool bVar4;
 uint uVar1;
 undefined1 *puVar2;
 byte bVar6;
 int iVar5;
 byte local_4 [4];
 uVar3 = sub_FFF2DF2D();
 uVar1 = (uint)uVar3;
 bVar6 = (byte)DAT_00003420;
 if (uVar1 == 0xc1) {
  bVar4 = sub_FFF4DF92((uint)bVar6);
  return (uint)bVar4;
 }
 if (uVar1 == 0xcc) {
  if (DAT_0000c0d9 == 0x2a) {
   DAT_0000c10b = bVar6 + 1;
  }
  sub_FFF17D3C();
  uVar1 = sub_FFF2D26F();
  return uVar1;
 }
 if (uVar1 == 0xcd) {
  if (DAT_0000c0d9 == 0x2e) {
   DAT_0000c10f = DAT_0000c10f & 0xc3 | (byte)((DAT_00003420 + 1 & 0xf) << 2);
  }
  uVar1 = sub_FFF2D2CA();
  return uVar1;
 }
 if (uVar1 == 0xce) {
  if (DAT_0000c0d9 == 0x67) {
   DAT_0000c10d = bVar6;
  }
  uVar1 = sub_FFF2D4DC();
  return uVar1;
 }
 if (((uVar1 == 0xc2) || (uVar1 == 0xc3)) || (uVar1 == 0xc4)) {
  uVar1 = sub_FFF2DEE2(uVar3,(undefined2 *)0x0,local_4);
  if (local_4[0] != 0x11) {
   iVar5 = (uint)local_4[0] * 0x24;
   puVar2 = *(undefined1 **)(&DAT_fff85b58 + iVar5);
   for (uVar1 = (uint)(byte)(&DAT_fff85b5c)[iVar5]; uVar1 != 0; uVar1 = uVar1 - 1) {
    *puVar2 = 0x20;
    puVar2 = puVar2 + 1;
   }
   uVar1 = sub_FFF2D01A(local_4[0]);
  }
 }
 return uVar1;
}

/* @@ 0xFFF2E4F0 sub_FFF2E4F0 | 14B | ghidra | callers(1): sub_FFF38D92 */
void sub_FFF2E4F0(short param_1)
{
 if (param_1 == 0xca) {
  sub_FFF16D5A();
  return;
 }
 return;
}

/* @@ 0xFFF2E4FA sub_FFF2E4FA | 330B | ghidra | callers(0):  */
void sub_FFF2E4FA(void)
{
 uint uVar1;
 byte bVar2;
 undefined1 *puVar3;
 uint uVar4;
 int iVar5;
 uint uVar6;
 undefined2 local_24 [2];
 ushort local_20 [2];
 ushort local_1c [2];
 byte local_18 [4];
 char local_14 [4];
 local_1c[0] = 0x104;
 local_20[0] = 0xad;
 local_24[0] = 0x42;
 sub_FFF2DE2F(local_1c,local_20,local_24);
 uVar4 = (uint)local_1c[0];
 if (uVar4 == 0x104) {
  if (local_20[0] != 0xad) {
   sub_FFF2DEE2(local_20[0],(undefined2 *)0x0,local_18);
   if (local_18[0] == 0x11) {
    if (local_20[0] == 0x5b) {
     sub_FFF55CF4();
     if (DAT_0000c0d9 == 0x5b) {
      sub_FFF3BA87();
     }
     else {
      sub_FFF316AD();
     }
    }
   }
   else {
    sub_FFF2CF83((uint)local_18[0]);
    sub_FFF2D01A(local_18[0]);
    if (DAT_0000c0d9 == 0xc5) {
     sub_FFF2D617();
     local_14[0] = '\0';
     puVar3 = *(undefined1 **)(&DAT_fff85b60 + (uint)DAT_0000b152 * 0x24);
    }
    else {
     if (DAT_0000c0d9 != 0xc6) goto LAB_fff2e5eb;
     sub_FFF2D6C1(local_14);
     puVar3 = *(undefined1 **)(&DAT_fff85b60 + (uint)DAT_0000b152 * 0x24);
    }
    sub_FFF168A2(puVar3,(undefined1 *)0x0,local_14[0]);
   }
  }
 }
 else {
  iVar5 = uVar4 * 0x20;
  bVar2 = (&DAT_fff81d34)[iVar5];
  for (uVar6 = 0; (int)uVar6 < (int)(uint)bVar2; uVar6 = uVar6 + 1) {
   if (uVar6 == (byte)(&DAT_fff81d35)[iVar5]) {
    sub_FFF2B301(uVar4,'\0');
    uVar1 = uVar4 + 1 & 0xffff;
    sub_FFF2BE08(uVar4);
    iVar5 = uVar1 << 5;
    uVar4 = uVar1;
   }
  }
 }
LAB_fff2e5eb:
 if (DAT_0000c0d9 == 0x26) {
  sub_FFF2BC7E('\0','\0');
  uVar4 = (uint)local_1c[0];
  if ((0xa7 < uVar4) && (uVar4 < 0xac)) {
   DAT_0000b154 = *(undefined2 *)(&DAT_0000c3ab + (uVar4 - 0xa8 & 0xff) * 2);
   return;
  }
 }
 else {
  uVar4 = sub_FFF3BE25((uint)DAT_0000c0d9);
  if ((uVar4 == 1) && (iVar5 = sub_FFF2B7B5((uint)DAT_000036ad), iVar5 != 0)) {
   sub_FFF2B8AD('\0');
  }
 }
 return;
}

/* @@ 0xFFF2E648 sub_FFF2E648 | 15B | ghidra | callers(0):  */
undefined4 sub_FFF2E648(undefined1 *param_1)
{
 sub_FFF2E657();
 *param_1 = 3;
 return 2;
}

/* @@ 0xFFF2E657 sub_FFF2E657 | 16B | ghidra | callers(1): sub_FFF2E648 */
void sub_FFF2E657(void)
{
 if (DAT_0000c0d9 == 0xab) {
  sub_FFF2C73D();
  return;
 }
 return;
}

/* @@ 0xFFF2E667 sub_FFF2E667 | 80B | ghidra | callers(4): sub_FFF2E6C3, sub_FFF2F4CF, sub_FFF31CBC, sub_FFF31D7E */
void sub_FFF2E667(undefined1 *param_1,undefined1 *param_2,char *param_3)
{
 short sVar1;
 char cVar2;
 sub_FFF2E6B7(param_1,(short)((int)(uint)DAT_00003422 >> 2) + 1);
 sub_FFF2E6B7(param_2,(short)((int)(uint)DAT_00003424 >> 2) + 1);
 sVar1 = DAT_00003420 - DAT_00003422;
 if ((sVar1 < 0) || (3 < sVar1)) {
  cVar2 = '\0';
 }
 else {
  cVar2 = (char)sVar1 + '\x01';
 }
 *param_3 = cVar2;
 return;
}

/* @@ 0xFFF2E6B7 sub_FFF2E6B7 | 12B | ghidra | callers(27): sub_FFF14BFD, sub_FFF26956, sub_FFF2E667, sub_FFF2E6C3, sub_FFF2F4CF */
void sub_FFF2E6B7(undefined1 *param_1,undefined2 param_2)
{
 undefined1 local_4;
 undefined1 uStack_3;
 local_4 = (undefined1)((ushort)param_2 >> 8);
 param_1[1] = local_4;
 uStack_3 = (undefined1)param_2;
 *param_1 = uStack_3;
 return;
}

