/* @@ 0xFFF31FF9 sub_FFF31FF9 | 74B | ghidra | callers(2): sub_FFF32043, sub_FFF3205F */
void sub_FFF31FF9(char *param_1,uint param_2,undefined1 *param_3,uint param_4,uint param_5)
{
 char *pcVar1;
 uint uVar2;
 undefined4 uVar3;
 pcVar1 = param_1;
 for (uVar2 = param_2 & 0xff; uVar2 != 0; uVar2 = uVar2 - 1) {
  *pcVar1 = ' ';
  pcVar1 = pcVar1 + 1;
 }
 sub_FFF26BD2((int)param_1,param_5 >> 0x18);
 uVar2 = sub_FFF1B36A((int)param_1,param_2 & 0xff);
 uVar3 = 0xfff32030;
 sub_FFF28053(param_1,(char)uVar2,' ','\x04');
 sub_FFF26BB9(param_3,param_4 & 0xff,param_5 >> 0x18,param_5 >> 0x10 & 0xff,
       CONCAT13(param_5._2_1_,(int3)uVar3));
 return;
}

/* @@ 0xFFF32043 sub_FFF32043 | 28B | ghidra | callers(1): sub_FFF2F3DC */
void sub_FFF32043(undefined1 *param_1,undefined4 *param_2)
{
 undefined1 in_stack_ffffffff;
 sub_FFF31FF9(param_1 + 1,4,param_1,0x3c,
       CONCAT13(*(undefined1 *)*param_2,
            CONCAT12(*(undefined1 *)(param_2 + 3),
                CONCAT11(*(undefined1 *)(param_2 + 4),in_stack_ffffffff))));
 return;
}

/* @@ 0xFFF3205F sub_FFF3205F | 29B | ghidra | callers(1): sub_FFF31C77 */
void sub_FFF3205F(int param_1,undefined4 *param_2)
{
 undefined1 in_stack_ffffffff;
 sub_FFF31FF9((char *)(param_1 + 3),4,(undefined1 *)(param_1 + 2),100,
       CONCAT13(*(undefined1 *)*param_2,
            CONCAT12(*(undefined1 *)(param_2 + 3),
                CONCAT11(*(undefined1 *)(param_2 + 4),in_stack_ffffffff))));
 return;
}

/* @@ 0xFFF3207C sub_FFF3207C | 139B | ghidra | callers(2): sub_FFF32107, sub_FFF32117 */
void sub_FFF3207C(char param_1,char *param_2,uint param_3,undefined1 *param_4,undefined4 *param_5)
{
 char *pcVar1;
 uint uVar2;
 uint uVar3;
 char cVar4;
 undefined2 in_stack_ffffffe6;
 undefined4 uVar5;
 char local_18 [4];
 uVar3 = 100;
 if (param_1 == '\0') {
  uVar3 = 0x3c;
 }
 cVar4 = ' ';
 local_18[0] = *(char *)*param_5 + -5;
 if (local_18[0] < '\x01') {
  if (local_18[0] < '\0') {
   local_18[0] = -local_18[0];
   cVar4 = '\x14';
  }
 }
 else {
  cVar4 = '+';
 }
 pcVar1 = param_2;
 for (uVar2 = param_3 & 0xff; uVar2 != 0; uVar2 = uVar2 - 1) {
  *pcVar1 = ' ';
  pcVar1 = pcVar1 + 1;
 }
 *param_2 = cVar4;
 sub_FFF2507E(local_18,param_2 + 1,0,'\x01',CONCAT22(0x106,in_stack_ffffffe6));
 uVar2 = sub_FFF1B36A((int)param_2,param_3 & 0xff);
 uVar5 = 0xfff320ed;
 sub_FFF28053(param_2,(char)uVar2,' ','\x04');
 sub_FFF26BB9(param_4,uVar3,(uint)*(byte *)*param_5,(uint)*(byte *)(param_5 + 3),
       CONCAT13(*(undefined1 *)(param_5 + 4),(int3)uVar5));
 return;
}

/* @@ 0xFFF32107 sub_FFF32107 | 16B | ghidra | callers(1): sub_FFF2F3DC */
void sub_FFF32107(undefined1 *param_1,undefined4 *param_2)
{
 sub_FFF3207C('\0',param_1 + 1,4,param_1,param_2);
 return;
}

/* @@ 0xFFF32117 sub_FFF32117 | 17B | ghidra | callers(1): sub_FFF31C77 */
void sub_FFF32117(int param_1,undefined4 *param_2)
{
 sub_FFF3207C('\x01',(char *)(param_1 + 3),4,(undefined1 *)(param_1 + 2),param_2);
 return;
}

/* @@ 0xFFF32128 sub_FFF32128 | 171B | ghidra | callers(2): sub_FFF2F3DC, sub_FFF321D3 */
void sub_FFF32128(char *param_1,uint param_2,undefined4 *param_3)
{
 char *pcVar1;
 char *pcVar2;
 uint uVar3;
 int iVar4;
 undefined1 uVar5;
 undefined2 local_18;
 char acStack_14 [5];
 undefined1 local_f;
 char local_c;
 char local_b;
 char local_a;
 char local_9;
 local_18._0_1_ = (char)((ushort)*(undefined2 *)*param_3 >> 8);
 local_18._1_1_ = (char)*(undefined2 *)*param_3;
 sub_FFF56332(acStack_14,&local_18);
 uVar5 = 0x59;
 sub_FFF56322((undefined4 *)&local_c,acStack_14,DAT_0000c34d,'\0');
 local_18._0_1_ = local_c * '\x10' + local_b + -0x30;
 local_18._1_1_ = local_a * '\x10' + local_9 + -0x30;
 sub_FFF25044(&local_18,acStack_14,1,'\x02',CONCAT22(0x201,CONCAT11(6,uVar5)));
 if (DAT_0000c34d == '\0') {
  acStack_14[2] = 0x2e;
  local_f = 0x27;
 }
 else {
  acStack_14[2] = 0x27;
  local_f = 0x22;
 }
 pcVar1 = param_1;
 for (uVar3 = param_2 & 0xff; uVar3 != 0; uVar3 = uVar3 - 1) {
  *pcVar1 = ' ';
  pcVar1 = pcVar1 + 1;
 }
 pcVar2 = acStack_14;
 pcVar1 = param_1;
 for (iVar4 = 6; iVar4 != 0; iVar4 = iVar4 + -1) {
  *pcVar1 = *pcVar2;
  pcVar1 = pcVar1 + 1;
  pcVar2 = pcVar2 + 1;
 }
 uVar3 = sub_FFF1B36A((int)param_1,param_2 & 0xff);
 sub_FFF28053(param_1,(char)uVar3,' ','\x04');
 return;
}

/* @@ 0xFFF321D3 sub_FFF321D3 | 79B | ghidra | callers(1): sub_FFF31B98 */
void sub_FFF321D3(int param_1,undefined4 *param_2)
{
 undefined2 *puVar1;
 undefined1 *puVar2;
 int iVar3;
 undefined2 local_1c;
 undefined1 local_1a;
 undefined2 local_19;
 undefined1 local_17;
 sub_FFF32128((char *)&local_1c,6,param_2);
 puVar1 = (undefined2 *)(param_1 + 3);
 for (iVar3 = 4; iVar3 != 0; iVar3 = iVar3 + -1) {
  *(undefined1 *)puVar1 = 0x20;
  puVar1 = (undefined2 *)((int)puVar1 + 1);
 }
 puVar1 = (undefined2 *)(param_1 + 7);
 for (iVar3 = 4; iVar3 != 0; iVar3 = iVar3 + -1) {
  *(undefined1 *)puVar1 = 0x20;
  puVar1 = (undefined2 *)((int)puVar1 + 1);
 }
 puVar2 = (undefined1 *)(param_1 + 0xb);
 for (iVar3 = 2; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar2 = 0x20;
  puVar2 = puVar2 + 1;
 }
 puVar2 = (undefined1 *)(param_1 + 0xd);
 for (iVar3 = 2; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar2 = 0x20;
  puVar2 = puVar2 + 1;
 }
 *(undefined2 *)(param_1 + 3) = local_1c;
 *(undefined1 *)(param_1 + 0xb) = local_1a;
 *(undefined2 *)(param_1 + 7) = local_19;
 *(undefined1 *)(param_1 + 0xd) = local_17;
 return;
}

/* @@ 0xFFF32222 sub_FFF32222 | 143B | ghidra | callers(2): sub_FFF2F3DC, sub_FFF322B1 */
void sub_FFF32222(char *param_1,uint param_2,undefined4 *param_3)
{
 char *pcVar1;
 uint uVar2;
 char *pcVar3;
 int iVar4;
 uint uVar5;
 char acStack_1c [5];
 undefined1 local_17;
 char acStack_15 [5];
 pcVar1 = acStack_1c;
 uVar2 = param_2 & 0xff;
 for (iVar4 = 0xb; iVar4 != 0; iVar4 = iVar4 + -1) {
  *pcVar1 = 0x20;
  pcVar1 = pcVar1 + 1;
 }
 sub_FFF1AB07(acStack_1c,"----/--/-- --:------" + (uint)*(byte *)*param_3 * 5 + 0x10);
 local_17 = 0x2d;
 sub_FFF1AB07(acStack_15,"----/--/-- --:------" + (uint)*(byte *)param_3[8] * 5 + 0x10);
 pcVar3 = acStack_1c;
 pcVar1 = param_1;
 for (uVar5 = uVar2; uVar5 != 0; uVar5 = uVar5 - 1) {
  *pcVar1 = ' ';
  pcVar1 = pcVar1 + 1;
 }
 pcVar1 = param_1;
 for (iVar4 = 0xb; iVar4 != 0; iVar4 = iVar4 + -1) {
  *pcVar1 = *pcVar3;
  pcVar1 = pcVar1 + 1;
  pcVar3 = pcVar3 + 1;
 }
 uVar5 = sub_FFF1B36A((int)param_1,uVar2);
 sub_FFF28053(param_1,(char)uVar5,'0','\x0f');
 uVar5 = sub_FFF1B36A((int)param_1,uVar2);
 sub_FFF28053(param_1,(char)uVar5,' ','\x04');
 uVar2 = sub_FFF1B36A((int)param_1,uVar2);
 sub_FFF28053(param_1,(char)uVar2,'-','\x14');
 return;
}

/* @@ 0xFFF322B1 sub_FFF322B1 | 74B | ghidra | callers(1): sub_FFF31B98 */
void sub_FFF322B1(int param_1,undefined4 *param_2)
{
 undefined4 *puVar1;
 undefined1 *puVar2;
 int iVar3;
 undefined4 local_1c;
 undefined1 local_17;
 undefined4 local_15;
 sub_FFF32222((char *)&local_1c,0xb,param_2);
 puVar1 = (undefined4 *)(param_1 + 3);
 for (iVar3 = 4; iVar3 != 0; iVar3 = iVar3 + -1) {
  *(undefined1 *)puVar1 = 0x20;
  puVar1 = (undefined4 *)((int)puVar1 + 1);
 }
 puVar1 = (undefined4 *)(param_1 + 7);
 for (iVar3 = 4; iVar3 != 0; iVar3 = iVar3 + -1) {
  *(undefined1 *)puVar1 = 0x20;
  puVar1 = (undefined4 *)((int)puVar1 + 1);
 }
 puVar2 = (undefined1 *)(param_1 + 0xb);
 for (iVar3 = 2; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar2 = 0x20;
  puVar2 = puVar2 + 1;
 }
 puVar2 = (undefined1 *)(param_1 + 0xd);
 for (iVar3 = 2; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar2 = 0x20;
  puVar2 = puVar2 + 1;
 }
 *(undefined4 *)(param_1 + 3) = local_1c;
 *(undefined1 *)(param_1 + 0xb) = local_17;
 *(undefined4 *)(param_1 + 7) = local_15;
 return;
}

/* @@ 0xFFF322FB sub_FFF322FB | 125B | ghidra | callers(2): sub_FFF2F3DC, sub_FFF32378 | strings:  100; 2500 */
void sub_FFF322FB(char *param_1,uint param_2,undefined4 *param_3)
{
 char *pcVar1;
 uint uVar2;
 char *pcVar3;
 int iVar4;
 uint uVar5;
 char acStack_18 [5];
 undefined1 local_13;
 char acStack_11 [5];
 pcVar1 = acStack_18;
 uVar2 = param_2 & 0xff;
 for (iVar4 = 0xb; iVar4 != 0; iVar4 = iVar4 + -1) {
  *pcVar1 = 0x20;
  pcVar1 = pcVar1 + 1;
 }
 sub_FFF1AB07(acStack_18,&a100 + (uint)*(byte *)*param_3 * 5);
 local_13 = 0x14;
 sub_FFF1AB07(acStack_11,&a2500 + (uint)*(byte *)param_3[8] * 5);
 pcVar3 = acStack_18;
 pcVar1 = param_1;
 for (uVar5 = uVar2; uVar5 != 0; uVar5 = uVar5 - 1) {
  *pcVar1 = ' ';
  pcVar1 = pcVar1 + 1;
 }
 pcVar1 = param_1;
 for (iVar4 = 0xb; iVar4 != 0; iVar4 = iVar4 + -1) {
  *pcVar1 = *pcVar3;
  pcVar1 = pcVar1 + 1;
  pcVar3 = pcVar3 + 1;
 }
 uVar5 = sub_FFF1B36A((int)param_1,uVar2);
 sub_FFF28053(param_1,(char)uVar5,'0','\x0f');
 uVar2 = sub_FFF1B36A((int)param_1,uVar2);
 sub_FFF28053(param_1,(char)uVar2,' ','\x04');
 return;
}

/* @@ 0xFFF32378 sub_FFF32378 | 74B | ghidra | callers(1): sub_FFF31B98 */
void sub_FFF32378(int param_1,undefined4 *param_2)
{
 undefined4 *puVar1;
 undefined1 *puVar2;
 int iVar3;
 undefined4 local_1c;
 undefined1 local_17;
 undefined4 local_15;
 sub_FFF322FB((char *)&local_1c,0xb,param_2);
 puVar1 = (undefined4 *)(param_1 + 3);
 for (iVar3 = 4; iVar3 != 0; iVar3 = iVar3 + -1) {
  *(undefined1 *)puVar1 = 0x20;
  puVar1 = (undefined4 *)((int)puVar1 + 1);
 }
 puVar1 = (undefined4 *)(param_1 + 7);
 for (iVar3 = 4; iVar3 != 0; iVar3 = iVar3 + -1) {
  *(undefined1 *)puVar1 = 0x20;
  puVar1 = (undefined4 *)((int)puVar1 + 1);
 }
 puVar2 = (undefined1 *)(param_1 + 0xb);
 for (iVar3 = 2; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar2 = 0x20;
  puVar2 = puVar2 + 1;
 }
 puVar2 = (undefined1 *)(param_1 + 0xd);
 for (iVar3 = 2; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar2 = 0x20;
  puVar2 = puVar2 + 1;
 }
 *(undefined4 *)(param_1 + 3) = local_1c;
 *(undefined1 *)(param_1 + 0xb) = local_17;
 *(undefined4 *)(param_1 + 7) = local_15;
 return;
}

/* @@ 0xFFF323C2 sub_FFF323C2 | 65B | ghidra | callers(5): sub_FFF32491, sub_FFF32554, sub_FFF3269A, sub_FFF326D1, sub_FFF559E7 */
void sub_FFF323C2(undefined1 *param_1,undefined1 *param_2,byte *param_3)
{
 uint uVar1;
 uint uVar2;
 uint uVar3;
 int iVar4;
 byte *pbVar5;
 *param_1 = param_2[2];
 param_1[1] = param_2[1];
 param_1[2] = *param_2;
 uVar1 = sub_FFF1A958((uint)param_3[2]);
 uVar2 = sub_FFF1A958((uint)param_3[1]);
 uVar3 = sub_FFF1A958((uint)*param_3);
 iVar4 = sub_FFF1B4E3(uVar1 + 2000,uVar2,uVar3);
 param_1[3] = (char)iVar4;
 pbVar5 = param_1 + 4;
 for (iVar4 = 3; iVar4 != 0; iVar4 = iVar4 + -1) {
  *pbVar5 = *param_3;
  pbVar5 = pbVar5 + 1;
  param_3 = param_3 + 1;
 }
 return;
}

/* @@ 0xFFF32403 sub_FFF32403 | 142B | ghidra | callers(4): sub_FFF32491, sub_FFF324C6, sub_FFF32554, sub_FFF559E7 */
void sub_FFF32403(char *param_1,uint param_2,int param_3,char param_4)
{
 char *pcVar1;
 char *pcVar2;
 int iVar3;
 uint uVar4;
 int iVar5;
 undefined1 in_stack_ffffffe3;
 undefined4 uVar6;
 char acStack_1c [5];
 undefined1 local_17;
 undefined1 auStack_16 [2];
 pcVar2 = acStack_1c;
 iVar5 = 5;
 if (((*(char *)(param_3 + 4) == -0x67) && (*(char *)(param_3 + 5) == -0x67)) &&
  (*(char *)(param_3 + 6) == -0x67)) {
  for (iVar3 = 8; iVar3 != 0; iVar3 = iVar3 + -1) {
   *pcVar2 = 0x14;
   pcVar2 = pcVar2 + 1;
  }
 }
 else {
  uVar6 = CONCAT22(0x201,CONCAT11(6,in_stack_ffffffe3));
  sub_FFF25044(param_3 + 4,acStack_1c,1,'\x02',uVar6);
  sub_FFF2507E(param_3 + 6,auStack_16,1,'\x02',CONCAT22(6,(short)uVar6));
 }
 pcVar2 = acStack_1c;
 acStack_1c[2] = 0x3a;
 if (param_4 != '\0') {
  local_17 = 0x3a;
  iVar5 = 8;
 }
 pcVar1 = param_1;
 for (uVar4 = param_2 & 0xff; uVar4 != 0; uVar4 = uVar4 - 1) {
  *pcVar1 = ' ';
  pcVar1 = pcVar1 + 1;
 }
 pcVar1 = param_1;
 for (; iVar5 != 0; iVar5 = iVar5 + -1) {
  *pcVar1 = *pcVar2;
  pcVar1 = pcVar1 + 1;
  pcVar2 = pcVar2 + 1;
 }
 uVar4 = sub_FFF1B36A((int)param_1,param_2 & 0xff);
 sub_FFF28053(param_1,(char)uVar4,' ','\x04');
 return;
}

/* @@ 0xFFF32491 sub_FFF32491 | 53B | ghidra | callers(1): sub_FFF2F3DC */
void sub_FFF32491(char *param_1,uint param_2,short param_3)
{
 undefined1 auStack_10 [8];
 if (param_3 == 0x7e) {
  sub_FFF395DA(auStack_10);
 }
 else {
  sub_FFF323C2(auStack_10,&DAT_0000f1f3,&DAT_0000f1f6);
 }
 sub_FFF32403(param_1,param_2 & 0xff,(int)auStack_10,'\x01');
 return;
}

/* @@ 0xFFF324C6 sub_FFF324C6 | 142B | ghidra | callers(1): sub_FFF31B98 */
void sub_FFF324C6(int param_1,short param_2)
{
 byte bVar1;
 char *pcVar2;
 undefined2 *puVar3;
 undefined1 *puVar4;
 byte *pbVar5;
 int iVar6;
 char cVar7;
 char acStack_20 [8];
 undefined2 local_18;
 undefined1 local_16;
 undefined2 local_15;
 pcVar2 = acStack_20;
 if (param_2 == 0x7e) {
  iVar6 = 7;
  pbVar5 = &DAT_0000b152;
  pcVar2 = acStack_20;
  do {
   bVar1 = *pbVar5;
   pbVar5 = pbVar5 + 1;
   cVar7 = (bVar1 / 10) * '\x10' + bVar1 % 10;
   *pcVar2 = cVar7;
   iVar6 = iVar6 + -1;
   pcVar2 = pcVar2 + 1;
  } while (iVar6 != 0);
  local_18 = CONCAT11(cVar7,(undefined1)local_18);
 }
 else {
  for (iVar6 = 7; iVar6 != 0; iVar6 = iVar6 + -1) {
   *pcVar2 = 0x99;
   pcVar2 = pcVar2 + 1;
  }
 }
 sub_FFF32403((char *)&local_18,8,(int)acStack_20,'\0');
 puVar3 = (undefined2 *)(param_1 + 3);
 for (iVar6 = 4; iVar6 != 0; iVar6 = iVar6 + -1) {
  *(undefined1 *)puVar3 = 0x20;
  puVar3 = (undefined2 *)((int)puVar3 + 1);
 }
 puVar3 = (undefined2 *)(param_1 + 7);
 for (iVar6 = 4; iVar6 != 0; iVar6 = iVar6 + -1) {
  *(undefined1 *)puVar3 = 0x20;
  puVar3 = (undefined2 *)((int)puVar3 + 1);
 }
 puVar4 = (undefined1 *)(param_1 + 0xb);
 for (iVar6 = 2; iVar6 != 0; iVar6 = iVar6 + -1) {
  *puVar4 = 0x20;
  puVar4 = puVar4 + 1;
 }
 puVar4 = (undefined1 *)(param_1 + 0xd);
 for (iVar6 = 2; iVar6 != 0; iVar6 = iVar6 + -1) {
  *puVar4 = 0x20;
  puVar4 = puVar4 + 1;
 }
 *(undefined2 *)(param_1 + 3) = local_18;
 *(undefined1 *)(param_1 + 0xb) = local_16;
 *(undefined2 *)(param_1 + 7) = local_15;
 *(undefined1 *)(param_1 + 2) = 1;
 return;
}

/* @@ 0xFFF32554 sub_FFF32554 | 147B | ghidra | callers(1): sub_FFF31C17 */
void sub_FFF32554(int param_1,short param_2)
{
 undefined1 *puVar1;
 undefined2 *puVar2;
 undefined4 uVar3;
 int iVar4;
 undefined1 auStack_28 [8];
 undefined2 local_20;
 undefined1 local_1e;
 undefined2 local_1d;
 undefined1 local_1b;
 undefined2 local_1a;
 puVar1 = auStack_28;
 if (param_2 == 0xfc) {
  sub_FFF323C2(auStack_28,&DAT_0000f1f3,&DAT_0000f1f6);
 }
 else {
  for (iVar4 = 7; iVar4 != 0; iVar4 = iVar4 + -1) {
   *puVar1 = 0x99;
   puVar1 = puVar1 + 1;
  }
 }
 sub_FFF32403((char *)&local_20,8,(int)auStack_28,'\x01');
 puVar2 = (undefined2 *)(param_1 + 4);
 for (iVar4 = 4; iVar4 != 0; iVar4 = iVar4 + -1) {
  *(undefined1 *)puVar2 = 0x20;
  puVar2 = (undefined2 *)((int)puVar2 + 1);
 }
 puVar2 = (undefined2 *)(param_1 + 8);
 for (iVar4 = 2; iVar4 != 0; iVar4 = iVar4 + -1) {
  *(undefined1 *)puVar2 = 0x20;
  puVar2 = (undefined2 *)((int)puVar2 + 1);
 }
 puVar2 = (undefined2 *)(param_1 + 10);
 for (iVar4 = 2; iVar4 != 0; iVar4 = iVar4 + -1) {
  *(undefined1 *)puVar2 = 0x20;
  puVar2 = (undefined2 *)((int)puVar2 + 1);
 }
 puVar1 = (undefined1 *)(param_1 + 0xc);
 for (iVar4 = 2; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 puVar1 = (undefined1 *)(param_1 + 0xe);
 for (iVar4 = 2; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 *(undefined2 *)(param_1 + 4) = local_20;
 *(undefined1 *)(param_1 + 0xc) = local_1e;
 *(undefined2 *)(param_1 + 8) = local_1d;
 *(undefined1 *)(param_1 + 0xe) = local_1b;
 *(undefined2 *)(param_1 + 10) = local_1a;
 uVar3 = sub_FFF2C42E(DAT_0000341e);
 *(char *)(param_1 + 3) = (char)uVar3;
 return;
}

/* @@ 0xFFF325E7 sub_FFF325E7 | 179B | ghidra | callers(3): sub_FFF3269A, sub_FFF326D1, sub_FFF559E7 */
void sub_FFF325E7(undefined1 *param_1,uint param_2,undefined1 *param_3,byte *param_4)
{
 undefined1 *puVar1;
 uint uVar2;
 uint uVar3;
 uint uVar4;
 undefined1 *puVar5;
 undefined1 *puVar6;
 int iVar7;
 undefined2 in_stack_ffffffda;
 undefined4 uVar8;
 undefined1 auStack_24 [4];
 undefined1 local_20;
 undefined1 auStack_1f [2];
 undefined1 local_1d;
 undefined1 auStack_1c [4];
 puVar1 = auStack_24;
 puVar6 = auStack_24;
 puVar5 = &DAT_fff9ed21;
 for (iVar7 = 10; iVar7 != 0; iVar7 = iVar7 + -1) {
  *puVar1 = *puVar5;
  puVar1 = puVar1 + 1;
  puVar5 = puVar5 + 1;
 }
 if (((*param_4 == 0x99) && (param_4[1] == 0x99)) && (param_4[2] == 0x99)) {
  for (iVar7 = 10; iVar7 != 0; iVar7 = iVar7 + -1) {
   *puVar6 = 0x14;
   puVar6 = puVar6 + 1;
  }
  *param_3 = 0;
 }
 else {
  uVar8 = CONCAT22(6,in_stack_ffffffda);
  sub_FFF2507E(param_4,auStack_24 + 2,1,'\x02',uVar8);
  uVar8 = CONCAT22(6,(short)uVar8);
  sub_FFF2507E(param_4 + 1,auStack_1f,1,'\x02',uVar8);
  sub_FFF2507E(param_4 + 2,auStack_1c,1,'\x02',CONCAT22(6,(short)uVar8));
  uVar2 = sub_FFF1A958((uint)*param_4);
  uVar3 = sub_FFF1A958((uint)param_4[1]);
  uVar4 = sub_FFF1A958((uint)param_4[2]);
  iVar7 = sub_FFF1B4E3(uVar2 + 2000,uVar3,uVar4);
  *param_3 = (char)iVar7;
 }
 puVar6 = auStack_24;
 local_1d = 0x2f;
 local_20 = 0x2f;
 puVar1 = param_1;
 for (uVar2 = param_2 & 0xff; uVar2 != 0; uVar2 = uVar2 - 1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 for (iVar7 = 10; iVar7 != 0; iVar7 = iVar7 + -1) {
  *param_1 = *puVar6;
  param_1 = param_1 + 1;
  puVar6 = puVar6 + 1;
 }
 return;
}

/* @@ 0xFFF3269A sub_FFF3269A | 55B | ghidra | callers(1): sub_FFF2F3DC */
void sub_FFF3269A(undefined1 *param_1,uint param_2,undefined1 *param_3,short param_4)
{
 byte abStack_14 [8];
 if (param_4 == 0x7b) {
  sub_FFF395DA(abStack_14);
 }
 else {
  sub_FFF323C2(abStack_14,&DAT_0000f1f3,&DAT_0000f1f6);
 }
 sub_FFF325E7(param_1,param_2 & 0xff,param_3,abStack_14);
 return;
}

/* @@ 0xFFF326D1 sub_FFF326D1 | 186B | ghidra | callers(1): sub_FFF31C17 */
void sub_FFF326D1(int param_1,short param_2)
{
 byte bVar1;
 byte *pbVar2;
 undefined4 *puVar3;
 undefined2 *puVar4;
 undefined1 *puVar5;
 undefined4 uVar6;
 byte *pbVar7;
 int iVar8;
 char cVar9;
 byte abStack_2c [8];
 undefined4 local_24;
 undefined1 local_20;
 undefined2 local_1f;
 undefined1 local_1d;
 undefined2 local_1c;
 if (param_2 == 0x7b) {
  iVar8 = 7;
  pbVar7 = &DAT_0000b152;
  pbVar2 = abStack_2c;
  do {
   bVar1 = *pbVar7;
   pbVar7 = pbVar7 + 1;
   cVar9 = (bVar1 / 10) * '\x10' + bVar1 % 10;
   *pbVar2 = cVar9;
   iVar8 = iVar8 + -1;
   pbVar2 = pbVar2 + 1;
  } while (iVar8 != 0);
  local_24 = CONCAT13(cVar9,local_24._1_3_);
 }
 else {
  sub_FFF323C2(abStack_2c,&DAT_0000f1f3,&DAT_0000f1f6);
 }
 sub_FFF325E7((undefined1 *)&local_24,10,(undefined1 *)(param_1 + 0x10),abStack_2c);
 puVar3 = (undefined4 *)(param_1 + 4);
 for (iVar8 = 4; iVar8 != 0; iVar8 = iVar8 + -1) {
  *(undefined1 *)puVar3 = 0x20;
  puVar3 = (undefined4 *)((int)puVar3 + 1);
 }
 puVar4 = (undefined2 *)(param_1 + 8);
 for (iVar8 = 2; iVar8 != 0; iVar8 = iVar8 + -1) {
  *(undefined1 *)puVar4 = 0x20;
  puVar4 = (undefined2 *)((int)puVar4 + 1);
 }
 puVar4 = (undefined2 *)(param_1 + 10);
 for (iVar8 = 2; iVar8 != 0; iVar8 = iVar8 + -1) {
  *(undefined1 *)puVar4 = 0x20;
  puVar4 = (undefined2 *)((int)puVar4 + 1);
 }
 puVar5 = (undefined1 *)(param_1 + 0xc);
 for (iVar8 = 2; iVar8 != 0; iVar8 = iVar8 + -1) {
  *puVar5 = 0x20;
  puVar5 = puVar5 + 1;
 }
 puVar5 = (undefined1 *)(param_1 + 0xe);
 for (iVar8 = 2; iVar8 != 0; iVar8 = iVar8 + -1) {
  *puVar5 = 0x20;
  puVar5 = puVar5 + 1;
 }
 *(undefined4 *)(param_1 + 4) = local_24;
 *(undefined1 *)(param_1 + 0xc) = local_20;
 *(undefined2 *)(param_1 + 8) = local_1f;
 *(undefined1 *)(param_1 + 0xe) = local_1d;
 *(undefined2 *)(param_1 + 10) = local_1c;
 uVar6 = sub_FFF2C42E(DAT_0000341e);
 *(char *)(param_1 + 3) = (char)uVar6;
 *(undefined1 *)(param_1 + 2) = 1;
 return;
}

/* @@ 0xFFF3278B sub_FFF3278B | 80B | ghidra | callers(2): sub_FFF327DB, sub_FFF328B1 */
void sub_FFF3278B(int param_1,int param_2,byte *param_3,uint param_4)
{
 char cVar1;
 char *pcVar2;
 undefined1 *puVar3;
 undefined1 *puVar4;
 int iVar5;
 uint uVar6;
 uint uVar7;
 uint uVar8;
 int iVar9;
 uVar7 = 0;
 iVar9 = 0;
 do {
  if ((int)(param_4 & 0xff) <= iVar9) {
   return;
  }
  if (*(char *)(param_2 + (uint)*param_3) != '\0') {
   uVar7 = uVar7 & 0xff;
   if (uVar7 == 0) {
    uVar8 = 0;
   }
   else {
    *(undefined1 *)(param_1 + uVar7) = 0x2c;
    uVar8 = uVar7 + 1;
   }
   pcVar2 = *(char **)(param_3 + 4);
   iVar5 = -1;
   do {
    if (iVar5 == 0) break;
    cVar1 = *pcVar2;
    pcVar2 = pcVar2 + 1;
    iVar5 = iVar5 + -1;
   } while (cVar1 != '\0');
   puVar4 = *(undefined1 **)(param_3 + 4);
   puVar3 = (undefined1 *)(param_1 + (uVar8 & 0xff));
   uVar7 = -iVar5 - 2U & 0xff;
   for (uVar6 = uVar7; uVar6 != 0; uVar6 = uVar6 - 1) {
    *puVar3 = *puVar4;
    puVar3 = puVar3 + 1;
    puVar4 = puVar4 + 1;
   }
   uVar7 = (uVar8 & 0xff) + uVar7;
  }
  iVar9 = iVar9 + 1;
  param_3 = param_3 + 8;
 } while( true );
}

/* @@ 0xFFF327DB sub_FFF327DB | 128B | ghidra | callers(1): sub_FFF2F3DC */
void sub_FFF327DB(undefined1 *param_1,uint param_2,undefined1 *param_3)
{
 char cVar1;
 undefined1 *puVar2;
 byte bVar3;
 uint uVar4;
 int iVar5;
 char *pcVar6;
 char cVar7;
 cVar7 = '\0';
 puVar2 = param_1;
 for (uVar4 = param_2 & 0xff; uVar4 != 0; uVar4 = uVar4 - 1) {
  *puVar2 = 0x20;
  puVar2 = puVar2 + 1;
 }
 *param_3 = 1;
 pcVar6 = &DAT_0000c2da;
 iVar5 = 7;
 do {
  if (*pcVar6 != '\0') {
   cVar7 = cVar7 + '\x01';
  }
  pcVar6 = pcVar6 + 1;
  iVar5 = iVar5 + -1;
 } while (iVar5 != 0);
 if ((cVar7 != '\0') && (cVar7 != '\a')) {
  sub_FFF3278B((int)param_1,0xc2da,&DAT_fff85ae0,7);
  return;
 }
 bVar3 = sub_FFF2BE7B();
 pcVar6 = *(char **)(&DAT_fff85dbc + ((uint)(cVar7 != '\0') * 2 + (uint)bVar3) * 4);
 iVar5 = -1;
 do {
  if (iVar5 == 0) break;
  cVar1 = *pcVar6;
  pcVar6 = pcVar6 + 1;
  iVar5 = iVar5 + -1;
 } while (cVar1 != '\0');
 puVar2 = *(undefined1 **)(&DAT_fff85dbc + ((uint)(cVar7 != '\0') * 2 + (uint)bVar3) * 4);
 for (uVar4 = -iVar5 - 2U & 0xff; uVar4 != 0; uVar4 = uVar4 - 1) {
  *param_1 = *puVar2;
  param_1 = param_1 + 1;
  puVar2 = puVar2 + 1;
 }
 if (bVar3 == 1) {
  *param_3 = 0;
  return;
 }
 return;
}

/* @@ 0xFFF3285B sub_FFF3285B | 86B | ghidra | callers(1): sub_FFF2F4CF */
void sub_FFF3285B(void)
{
 sub_FFF2E6B7(&DAT_0000b217,DAT_0000341e);
 if ((DAT_0000c2da & 1) == 0) {
  DAT_0000b219 = DAT_0000b219 & 0x7f;
 }
 else {
  DAT_0000b219 = DAT_0000b219 | 0x80;
 }
 if ((DAT_0000c2db & 1) == 0) {
  DAT_0000b219 = DAT_0000b219 & 0xbf;
 }
 else {
  DAT_0000b219 = DAT_0000b219 | 0x40;
 }
 if ((DAT_0000c2dc & 1) == 0) {
  DAT_0000b219 = DAT_0000b219 & 0xdf;
 }
 else {
  DAT_0000b219 = DAT_0000b219 | 0x20;
 }
 if ((DAT_0000c2dd & 1) == 0) {
  DAT_0000b219 = DAT_0000b219 & 0xef;
 }
 else {
  DAT_0000b219 = DAT_0000b219 | 0x10;
 }
 if ((DAT_0000c2de & 1) == 0) {
  DAT_0000b219 = DAT_0000b219 & 0xf7;
 }
 else {
  DAT_0000b219 = DAT_0000b219 | 8;
 }
 if ((DAT_0000c2e0 & 1) == 0) {
  DAT_0000b219 = DAT_0000b219 & 0xfb;
 }
 else {
  DAT_0000b219 = DAT_0000b219 | 4;
 }
 if ((DAT_0000c2df & 1) == 0) {
  DAT_0000b219 = DAT_0000b219 & 0xfd;
 }
 else {
  DAT_0000b219 = DAT_0000b219 | 2;
 }
 sub_FFF2501F(0,&DAT_0000b21a);
 return;
}

/* @@ 0xFFF328B1 sub_FFF328B1 | 32B | ghidra | callers(1): sub_FFF2F3DC */
void sub_FFF328B1(undefined1 *param_1,uint param_2)
{
 undefined1 *puVar1;
 uint uVar2;
 puVar1 = param_1;
 for (uVar2 = param_2 & 0xff; uVar2 != 0; uVar2 = uVar2 - 1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 sub_FFF3278B((int)param_1,0xc355,&DAT_fff85b18,6);
 return;
}

/* @@ 0xFFF328D1 sub_FFF328D1 | 79B | ghidra | callers(1): sub_FFF2F4CF */
void sub_FFF328D1(void)
{
 sub_FFF2E6B7(&DAT_0000b217,DAT_0000341e);
 if ((DAT_0000c355 & 1) == 0) {
  DAT_0000b219 = DAT_0000b219 & 0x7f;
 }
 else {
  DAT_0000b219 = DAT_0000b219 | 0x80;
 }
 if ((DAT_0000c356 & 1) == 0) {
  DAT_0000b219 = DAT_0000b219 & 0xbf;
 }
 else {
  DAT_0000b219 = DAT_0000b219 | 0x40;
 }
 if ((DAT_0000c357 & 1) == 0) {
  DAT_0000b219 = DAT_0000b219 & 0xdf;
 }
 else {
  DAT_0000b219 = DAT_0000b219 | 0x20;
 }
 if ((DAT_0000c359 & 1) == 0) {
  DAT_0000b219 = DAT_0000b219 & 0xef;
 }
 else {
  DAT_0000b219 = DAT_0000b219 | 0x10;
 }
 if ((DAT_0000c358 & 1) == 0) {
  DAT_0000b219 = DAT_0000b219 & 0xf7;
 }
 else {
  DAT_0000b219 = DAT_0000b219 | 8;
 }
 if ((DAT_0000c35a & 1) == 0) {
  DAT_0000b219 = DAT_0000b219 & 0xfb;
 }
 else {
  DAT_0000b219 = DAT_0000b219 | 4;
 }
 sub_FFF2501F(0,&DAT_0000b21a);
 return;
}

/* @@ 0xFFF32920 sub_FFF32920 | 70B | ghidra | callers(1): sub_FFF2F4CF */
void sub_FFF32920(void)
{
 sub_FFF2E6B7(&DAT_0000b217,DAT_0000341e);
 DAT_0000b219 = DAT_0000b156;
 DAT_0000b21a = DAT_0000b157;
 DAT_0000b21b = (char)DAT_00003420 + '\x01';
 sub_FFF2501F(0,&DAT_0000b21c);
 if ((DAT_0000b21c == '\x05') || (DAT_0000b21c == '\x06')) {
  DAT_0000b21b = '\0';
 }
 return;
}

/* @@ 0xFFF32966 sub_FFF32966 | 132B | ghidra | callers(0):  */
void sub_FFF32966(void)
{
 undefined4 *puVar1;
 undefined1 *puVar2;
 undefined1 *puVar3;
 int iVar4;
 DAT_0000b1fa = 0x15;
 puVar1 = &DAT_0000b1fb;
 for (iVar4 = 0x14; iVar4 != 0; iVar4 = iVar4 + -1) {
  *(undefined1 *)puVar1 = 0x20;
  puVar1 = (undefined4 *)((int)puVar1 + 1);
 }
 DAT_0000b1fb._2_1_ = DAT_0000c10b + 0x30;
 DAT_0000b1fb._0_2_ = 0x284d;
 DAT_0000b1fb._3_1_ = 0x29;
 sub_FFF2E6B7(&DAT_0000b217,DAT_0000c0d9 + -0x25);
 DAT_0000b219 = 1;
 DAT_0000b21a = 1;
 puVar2 = &DAT_0000b21b;
 puVar3 = &DAT_0000be1b + (DAT_0000c10b - 1) * 0x46;
 for (iVar4 = 0x46; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar2 = *puVar3;
  puVar2 = puVar2 + 1;
  puVar3 = puVar3 + 1;
 }
 sub_FFF26F21(&DAT_0000b261);
 sub_FFF2501F(0,&DAT_0000b265);
 return;
}

/* @@ 0xFFF329EA sub_FFF329EA | 421B | ghidra | callers(2): sub_FFF2E6C3, sub_FFF32C52 | strings: (RT ); (d ) */
void sub_FFF329EA(char *param_1,uint param_2,undefined1 *param_3,short param_4)
{
 uint uVar1;
 bool bVar2;
 char cVar4;
 char *pcVar3;
 char *pcVar5;
 uint uVar6;
 int iVar7;
 int iVar8;
 byte bVar9;
 bVar2 = false;
 uVar6 = param_2 & 0xff;
 bVar9 = 0;
 if (param_4 == 0x6e) {
  bVar9 = 0xe;
 }
 else if (param_4 == 0x6f) {
  bVar9 = 0xf;
 }
 else if (param_4 == 0x70) {
  bVar9 = 0x10;
 }
 else if (param_4 == 0x2f) {
  bVar9 = 6;
 }
 else if (param_4 == 0xc5) {
  bVar2 = true;
  bVar9 = 2;
 }
 else if (param_4 == 0xc6) {
  bVar2 = true;
  bVar9 = 3;
 }
 if (bVar2) {
  sub_FFF32C12(param_1,uVar6,param_3,bVar9);
  return;
 }
 uVar1 = (uint)bVar9;
 cVar4 = sub_FFF2BE21();
 *param_3 = cVar4 == '\0';
 pcVar3 = param_1;
 for (; uVar6 != 0; uVar6 = uVar6 - 1) {
  *pcVar3 = ' ';
  pcVar3 = pcVar3 + 1;
 }
 pcVar3 = *(char **)(&DAT_fff85b58 + uVar1 * 0x24);
 if (pcVar3 != (char *)0x0) {
  if (uVar1 == 0x10) {
   uVar6 = sub_FFF1B36A((int)pcVar3,0x2b);
   cVar4 = sub_FFF14ACF();
   iVar8 = (int)cVar4;
   pcVar3 = &DAT_0000c3b4;
   if ((int)uVar6 <= iVar8) {
    for (; uVar6 != 0; uVar6 = uVar6 - 1) {
     *param_1 = *pcVar3;
     param_1 = param_1 + 1;
     pcVar3 = pcVar3 + 1;
    }
    return;
   }
   pcVar5 = param_1;
   for (iVar7 = iVar8; iVar7 != 0; iVar7 = iVar7 + -1) {
    *pcVar5 = *pcVar3;
    pcVar5 = pcVar5 + 1;
    pcVar3 = pcVar3 + 1;
   }
   pcVar3 = param_1 + iVar8;
   *pcVar3 = '\x15';
   pcVar5 = &DAT_0000c3b4 + iVar8;
   for (iVar8 = uVar6 - iVar8; pcVar3 = pcVar3 + 1, iVar8 != 0; iVar8 = iVar8 + -1) {
    *pcVar3 = *pcVar5;
    pcVar5 = pcVar5 + 1;
   }
   return;
  }
  if (uVar1 == 6) {
   *param_3 = 1;
   pcVar3 = (char *)&DAT_0000b1fb;
   pcVar5 = "(RT )";
   for (iVar8 = 5; iVar8 != 0; iVar8 = iVar8 + -1) {
    *pcVar3 = *pcVar5;
    pcVar3 = pcVar3 + 1;
    pcVar5 = pcVar5 + 1;
   }
   uVar6 = (DAT_0000c10f & 0x3f) >> 2;
   DAT_0000b1fb = CONCAT31(DAT_0000b1fb._0_3_,(char)uVar6 + '0');
   pcVar3 = &DAT_0000d18e + (uVar6 - 1) * 0x46;
   for (iVar8 = 0x46; iVar8 != 0; iVar8 = iVar8 + -1) {
    *param_1 = *pcVar3;
    param_1 = param_1 + 1;
    pcVar3 = pcVar3 + 1;
   }
   return;
  }
  if (uVar1 == 8) {
   DAT_0000b1fb = CONCAT22(0x2864,CONCAT11(DAT_0000c10d,0x29));
   sub_FFF14194((char *)((int)&DAT_0000b1fb + 2),(byte *)((int)&DAT_0000b1fb + 2),1);
   sub_FFF28053((char *)&DAT_0000b1fb,'\x14','0','\x0f');
   pcVar3 = &DAT_0000bf37 + (uint)DAT_0000c10d * 0x18;
   for (iVar8 = 0x18; iVar8 != 0; iVar8 = iVar8 + -1) {
    *param_1 = *pcVar3;
    param_1 = param_1 + 1;
    pcVar3 = pcVar3 + 1;
   }
   return;
  }
  for (uVar6 = (uint)(byte)(&DAT_fff85b5c)[uVar1 * 0x24]; uVar6 != 0; uVar6 = uVar6 - 1) {
   *param_1 = *pcVar3;
   param_1 = param_1 + 1;
   pcVar3 = pcVar3 + 1;
  }
 }
 return;
}

/* @@ 0xFFF32B4F sub_FFF32B4F | 79B | ghidra | callers(1): sub_FFF329EA | strings:  MHz */
void sub_FFF32B4F(undefined1 *param_1,short param_2)
{
 uint uVar1;
 undefined1 uVar2;
 undefined1 auStack_8 [4];
 uVar1 = (uint)param_2;
 uVar2 = 0x20;
 if ((int)uVar1 < 1) {
  if ((int)uVar1 < 0) {
   uVar1 = -uVar1;
   uVar2 = 0x14;
  }
 }
 else {
  uVar2 = 0x2b;
 }
 *param_1 = uVar2;
 uVar2 = 0x75;
 sub_FFF1A9E2(auStack_8,uVar1 & 0xffff);
 sub_FFF25044(auStack_8,param_1 + 1,1,'\x01',CONCAT22(0x301,CONCAT11(6,uVar2)));
 sub_FFF1AB07(param_1 + 6," MHz");
 return;
}

/* @@ 0xFFF32B9E sub_FFF32B9E | 116B | ghidra | callers(1): sub_FFF329EA | strings:  MHz; -.---- MHz */
void sub_FFF32B9E(char *param_1,uint param_2)
{
 char cVar2;
 char *pcVar1;
 char *pcVar3;
 int iVar4;
 undefined1 uVar5;
 undefined1 uStack_18;
 undefined1 auStack_17 [7];
 char acStack_10 [8];
 if ((DAT_0000d3be & 0x80) == 0) {
  cVar2 = sub_FFF435AA();
  if (cVar2 == '\0') {
   uVar5 = 0xc3;
   sub_FFF1AA0A((int)&uStack_18,param_2,5);
   sub_FFF25044(auStack_17,acStack_10,0,'\x01',CONCAT22(0x401,CONCAT11(6,uVar5)));
   pcVar3 = acStack_10;
   pcVar1 = param_1;
   for (iVar4 = 6; iVar4 != 0; iVar4 = iVar4 + -1) {
    *pcVar1 = *pcVar3;
    pcVar1 = pcVar1 + 1;
    pcVar3 = pcVar3 + 1;
   }
   sub_FFF1AB07(param_1 + 6," MHz");
   return;
  }
 }
 sub_FFF1AB07(param_1,"-.---- MHz");
 sub_FFF28053(param_1,'\v','-','\x14');
 return;
}

/* @@ 0xFFF32C12 sub_FFF32C12 | 64B | ghidra | callers(0):  */
void sub_FFF32C12(char *param_1,uint param_2,undefined1 *param_3,char param_4)
{
 char *pcVar1;
 uint uVar2;
 *param_3 = 1;
 pcVar1 = param_1;
 for (uVar2 = param_2 & 0xff; uVar2 != 0; uVar2 = uVar2 - 1) {
  *pcVar1 = ' ';
  pcVar1 = pcVar1 + 1;
 }
 if (param_4 == '\x02') {
  uVar2 = sub_FFF3F3F3();
  sub_FFF32B9E(param_1,uVar2);
  return;
 }
 if (param_4 == '\x03') {
  sub_FFF32B4F(param_1,DAT_0000c2c2);
 }
 return;
}

/* @@ 0xFFF32C52 sub_FFF32C52 | 64B | ghidra | callers(0):  */
void sub_FFF32C52(void)
{
 sub_FFF2E6B7(&DAT_0000b217,DAT_0000c0d9 + -0x25);
 _DAT_0000b219 = 0x101;
 sub_FFF329EA(&DAT_0000b21c,0x46,&DAT_0000b21b,DAT_0000c0d9);
 sub_FFF2501F(0,&DAT_0000b262);
 return;
}

/* @@ 0xFFF32C92 sub_FFF32C92 | 374B | ghidra | callers(0):  | strings: 1.11;        CPU M  ;            S  ;            C  ;        DSP I  ;            D   */
void sub_FFF32C92(void)
{
 undefined1 uVar1;
 undefined1 *puVar2;
 undefined4 *puVar3;
 char *pcVar4;
 byte *pbVar5;
 char *pcVar6;
 int iVar7;
 undefined1 *puVar8;
 int iVar9;
 undefined4 local_10;
 sub_FFF2E6B7(&DAT_0000b302,DAT_0000c0d9 + -0x25);
 puVar3 = &local_10;
 DAT_0000b304 = 0x101;
 DAT_0000b306 = 0;
 puVar8 = &DAT_0000b307;
 iVar9 = 7;
 do {
  puVar2 = puVar8;
  for (iVar7 = 0x1a; iVar7 != 0; iVar7 = iVar7 + -1) {
   *puVar2 = 0x20;
   puVar2 = puVar2 + 1;
  }
  puVar8 = puVar8 + 0x1a;
  iVar9 = iVar9 + -1;
 } while (iVar9 != 0);
 for (iVar9 = 4; iVar9 != 0; iVar9 = iVar9 + -1) {
  *(undefined1 *)puVar3 = 0x20;
  puVar3 = (undefined4 *)((int)puVar3 + 1);
 }
 local_10 = 0x312e3131;
 sub_FFF28053((char *)&local_10,'\x04','0','\x0f');
 puVar3 = &local_10;
 pcVar4 = &DAT_0000b321;
 pcVar6 = "       CPU M  ";
 for (iVar9 = 0xe; iVar9 != 0; iVar9 = iVar9 + -1) {
  *pcVar4 = *pcVar6;
  pcVar4 = pcVar4 + 1;
  pcVar6 = pcVar6 + 1;
 }
 DAT_0000b32f = local_10;
 for (iVar9 = 4; iVar9 != 0; iVar9 = iVar9 + -1) {
  *(undefined1 *)puVar3 = 0x20;
  puVar3 = (undefined4 *)((int)puVar3 + 1);
 }
 local_10 = CONCAT13(DAT_0000d94b,0x2e0000);
 local_10 = CONCAT31(CONCAT21(local_10._0_2_,DAT_0000d94c),DAT_0000d94d);
 sub_FFF28053((char *)&local_10,'\x04','0','\x0f');
 puVar3 = &local_10;
 pcVar4 = &DAT_0000b33b;
 pcVar6 = "           S  ";
 for (iVar9 = 0xe; iVar9 != 0; iVar9 = iVar9 + -1) {
  *pcVar4 = *pcVar6;
  pcVar4 = pcVar4 + 1;
  pcVar6 = pcVar6 + 1;
 }
 DAT_0000b349 = local_10;
 for (iVar9 = 4; iVar9 != 0; iVar9 = iVar9 + -1) {
  *(undefined1 *)puVar3 = 0x20;
  puVar3 = (undefined4 *)((int)puVar3 + 1);
 }
 local_10 = CONCAT13(DAT_0000b1d2 + '0',0x2e0000);
 local_10 = CONCAT31(CONCAT21(local_10._0_2_,DAT_0000b1d3 + '0'),DAT_0000b1d4 + '0');
 sub_FFF28053((char *)&local_10,'\x04','0','\x0f');
 puVar3 = &local_10;
 pcVar4 = &DAT_0000b355;
 pcVar6 = "           C  ";
 for (iVar9 = 0xe; iVar9 != 0; iVar9 = iVar9 + -1) {
  *pcVar4 = *pcVar6;
  pcVar4 = pcVar4 + 1;
  pcVar6 = pcVar6 + 1;
 }
 DAT_0000b363 = local_10;
 for (iVar9 = 4; iVar9 != 0; iVar9 = iVar9 + -1) {
  *(undefined1 *)puVar3 = 0x20;
  puVar3 = (undefined4 *)((int)puVar3 + 1);
 }
 local_10 = CONCAT13(DAT_00000470._1_1_,0x2e0000);
 local_10 = CONCAT31(CONCAT21(local_10._0_2_,DAT_00000470._2_1_),(undefined1)DAT_00000470);
 sub_FFF28053((char *)&local_10,'\x04','0','\x0f');
 puVar3 = &local_10;
 pcVar4 = &DAT_0000b36f;
 pcVar6 = "       DSP I  ";
 for (iVar9 = 0xe; iVar9 != 0; iVar9 = iVar9 + -1) {
  *pcVar4 = *pcVar6;
  pcVar4 = pcVar4 + 1;
  pcVar6 = pcVar6 + 1;
 }
 DAT_0000b37d = local_10;
 for (iVar9 = 4; iVar9 != 0; iVar9 = iVar9 + -1) {
  *(undefined1 *)puVar3 = 0x20;
  puVar3 = (undefined4 *)((int)puVar3 + 1);
 }
 pbVar5 = sub_FFF45411();
 sub_FFF1ACD2((char *)&local_10,pbVar5,4);
 uVar1 = local_10._1_1_;
 local_10 = CONCAT13(uVar1,CONCAT12(0x2e,local_10._2_2_));
 sub_FFF28053((char *)&local_10,'\x04','0','\x0f');
 pcVar4 = &DAT_0000b389;
 pcVar6 = "           D  ";
 for (iVar9 = 0xe; iVar9 != 0; iVar9 = iVar9 + -1) {
  *pcVar4 = *pcVar6;
  pcVar4 = pcVar4 + 1;
  pcVar6 = pcVar6 + 1;
 }
 DAT_0000b397 = local_10;
 sub_FFF2501F(0,&DAT_0000b3bd);
 return;
}

/* @@ 0xFFF32E08 sub_FFF32E08 | 22B | ghidra | callers(0):  */
void sub_FFF32E08(void)
{
 int iVar1;
 sub_FFF2E6C3();
 iVar1 = sub_FFF6B59B();
 if (iVar1 == 0) {
  DAT_0000b284 = 0;
 }
 return;
}

/* @@ 0xFFF32E1E sub_FFF32E1E | 79B | ghidra | callers(0):  */
void sub_FFF32E1E(void)
{
 char *pcVar1;
 undefined4 *puVar2;
 int iVar3;
 char acStack_14 [20];
 pcVar1 = acStack_14;
 for (iVar3 = 0x14; iVar3 != 0; iVar3 = iVar3 + -1) {
  *pcVar1 = 0x20;
  pcVar1 = pcVar1 + 1;
 }
 sub_FFF6B4A0(acStack_14,0x14);
 puVar2 = &DAT_0000b1fb;
 for (iVar3 = 0x14; iVar3 != 0; iVar3 = iVar3 + -1) {
  *(undefined1 *)puVar2 = 0x20;
  puVar2 = (undefined4 *)((int)puVar2 + 1);
 }
 DAT_0000b1fb._0_1_ = 0x16;
 sub_FFF33178((char *)((int)&DAT_0000b1fb + 1),acStack_14,0x13);
 sub_FFF2E6C3();
 iVar3 = sub_FFF6B7AA();
 if (iVar3 == 0) {
  DAT_0000b284 = 0;
 }
 return;
}

/* @@ 0xFFF32E6D sub_FFF32E6D | 221B | ghidra | callers(3): sub_FFF2E6C3, sub_FFF33A74, sub_FFF33C9F */
void sub_FFF32E6D(char *param_1,uint param_2,byte param_3)
{
 uint uVar1;
 char *pcVar2;
 uint uVar3;
 uint uVar4;
 uint uVar5;
 uVar5 = param_2 % 0x3c;
 uVar3 = (param_2 / 0x3c) / 0x3c;
 uVar1 = uVar3 & 0xff;
 uVar4 = (param_2 / 0x3c) % 0x3c;
 pcVar2 = param_1;
 if (uVar1 < 10) {
  if (uVar1 != 0) {
   if (param_3 < 8) goto LAB_fff32f0a;
   *param_1 = ' ';
   goto LAB_fff32eb8;
  }
  if (9 < uVar4) {
   if (param_3 < 8) goto LAB_fff32f0a;
   *param_1 = ' ';
   param_1[1] = ' ';
   param_1[2] = ' ';
   goto LAB_fff32ee3;
  }
  if (param_3 < 8) goto LAB_fff32f0a;
  builtin_strncpy(param_1,"    ",4);
 }
 else {
  if (param_3 < 8) goto LAB_fff32f0a;
  *param_1 = (char)(uVar1 / 10) + '0';
LAB_fff32eb8:
  param_1[1] = (char)uVar3 + (char)(uVar1 / 10) * -10 + '0';
  param_1[2] = ':';
LAB_fff32ee3:
  param_1[3] = (char)(uVar4 / 10) + '0';
 }
 pcVar2 = param_1 + 4;
LAB_fff32f0a:
 *pcVar2 = (char)uVar4 + (char)(uVar4 / 10) * -10 + '0';
 pcVar2[1] = ':';
 pcVar2[2] = (char)(uVar5 / 10) + '0';
 pcVar2[3] = (char)uVar5 + (char)(uVar5 / 10) * -10 + '0';
 sub_FFF28053(param_1,param_3,'0','\x0f');
 return;
}

/* @@ 0xFFF32F4A sub_FFF32F4A | 375B | ghidra | callers(1): sub_FFF2E6C3 | strings: .wav */
int sub_FFF32F4A(byte *param_1,char *param_2,char *param_3)
{
 byte *pbVar1;
 int iVar2;
 byte bVar3;
 int iVar4;
 iVar4 = 0;
 iVar2 = -1;
 pbVar1 = param_1;
 do {
  if (iVar2 == 0) break;
  bVar3 = *pbVar1;
  pbVar1 = pbVar1 + 1;
  iVar2 = iVar2 + -1;
 } while (bVar3 != 0);
 if (iVar2 == -0x15) {
  iVar4 = 1;
  iVar2 = 4;
  pbVar1 = param_1;
  do {
   bVar3 = *pbVar1;
   if ((bVar3 < 0x30) || (0x39 < bVar3)) {
    iVar4 = 0;
    goto LAB_fff32f83;
   }
   pbVar1 = pbVar1 + 1;
   iVar2 = iVar2 + -1;
  } while (iVar2 != 0);
  bVar3 = *pbVar1;
LAB_fff32f83:
  if (((((((bVar3 < 0x30) || (0x31 < bVar3)) || (pbVar1[1] < 0x30)) ||
     (((0x39 < pbVar1[1] || (pbVar1[2] < 0x30)) ||
     ((0x33 < pbVar1[2] || ((pbVar1[3] < 0x30 || (0x39 < pbVar1[3])))))))) ||
    ((pbVar1[4] != 0x5f || (((pbVar1[5] < 0x30 || (0x32 < pbVar1[5])) || (pbVar1[6] < 0x30)))))
    ) || (((0x39 < pbVar1[6] || (pbVar1[7] < 0x30)) ||
       (((0x35 < pbVar1[7] || ((pbVar1[8] < 0x30 || (0x39 < pbVar1[8])))) ||
        (pbVar1[9] < 0x30)))))) ||
   ((((0x35 < pbVar1[9] || (pbVar1[10] < 0x30)) || (0x39 < pbVar1[10])) ||
    (iVar2 = sub_FFF7B5FB((char *)(pbVar1 + 0xb),".wav",4), iVar2 != 0)))) {
   iVar4 = 0;
  }
  else if (iVar4 != 0) {
   sub_FFF33178(param_2,(char *)param_1,4);
   param_2[4] = '/';
   sub_FFF33178(param_2 + 5,(char *)(param_1 + 4),2);
   param_2[7] = '/';
   sub_FFF33178(param_2 + 8,(char *)(param_1 + 6),2);
   sub_FFF33178(param_3,(char *)(param_1 + 9),2);
   if (*param_3 == '\x0f') {
    *param_3 = '\x04';
   }
   param_3[2] = ':';
   sub_FFF33178(param_3 + 3,(char *)(param_1 + 0xb),2);
   param_3[5] = ':';
   sub_FFF33178(param_3 + 6,(char *)(param_1 + 0xd),2);
  }
 }
 return iVar4;
}

/* @@ 0xFFF330C1 sub_FFF330C1 | 137B | ghidra | callers(1): sub_FFF33682 */
char sub_FFF330C1(char *param_1,uint param_2)
{
 bool bVar1;
 uint uVar2;
 uint uVar3;
 char cVar4;
 bool bVar5;
 bVar5 = param_2 / 1000 != 0;
 if (bVar5) {
  *param_1 = (char)(param_2 / 1000) + '0';
  param_1 = param_1 + 1;
 }
 uVar2 = (param_2 % 1000) / 100;
 if ((uVar2 != 0) || (bVar5)) {
  if (uVar2 == 0) {
   *param_1 = '\x0f';
  }
  else {
   *param_1 = (char)uVar2 + '0';
  }
  param_1 = param_1 + 1;
  bVar1 = true;
  cVar4 = bVar5 + '\x02';
 }
 else {
  bVar1 = false;
  cVar4 = '\x01';
 }
 uVar3 = (param_2 % 1000) % 100;
 uVar2 = uVar3 / 10;
 if ((uVar2 != 0) || (bVar1)) {
  if (uVar2 == 0) {
   *param_1 = '\x0f';
  }
  else {
   *param_1 = (char)uVar2 + '0';
  }
  param_1 = param_1 + 1;
  cVar4 = cVar4 + '\x01';
 }
 *param_1 = (char)uVar3 + (char)(uVar3 / 10) * -10 + '0';
 return cVar4;
}

/* @@ 0xFFF3314A sub_FFF3314A | 46B | ghidra | callers(2): sub_FFF3324E, sub_FFF33682 */
void sub_FFF3314A(int param_1,uint param_2,uint param_3)
{
 char *pcVar1;
 int iVar2;
 uint uVar3;
 pcVar1 = (char *)(param_1 + (param_3 & 0xff));
 for (iVar2 = 0; pcVar1 = pcVar1 + -1, iVar2 < (int)(param_3 & 0xff); iVar2 = iVar2 + 1) {
  uVar3 = (param_2 & 0xff) % 10;
  if (uVar3 == 0) {
   *pcVar1 = '\x0f';
  }
  else {
   *pcVar1 = (char)uVar3 + '0';
  }
  param_2 = (param_2 & 0xff) / 10;
 }
 return;
}

/* @@ 0xFFF33178 sub_FFF33178 | 29B | ghidra | callers(6): sub_FFF2E6C3, sub_FFF32E1E, sub_FFF32F4A, sub_FFF3324E, sub_FFF33682 */
void sub_FFF33178(char *param_1,char *param_2,uint param_3)
{
 int iVar1;
 for (iVar1 = 0; iVar1 < (int)(param_3 & 0xff); iVar1 = iVar1 + 1) {
  if (*param_2 == '0') {
   *param_1 = '\x0f';
  }
  else {
   *param_1 = *param_2;
  }
  param_1 = param_1 + 1;
  param_2 = param_2 + 1;
 }
 return;
}

/* @@ 0xFFF33195 sub_FFF33195 | 2B | ghidra | callers(2): sub_FFF331AB, sub_FFF3324E */
void sub_FFF33195(char *param_1,char param_2)
{
 sub_FFF331A4(param_1,param_2);
 return;
}

/* @@ 0xFFF331A4 sub_FFF331A4 | 20B | ghidra | callers(1): sub_FFF33195 */
void sub_FFF331A4(char *param_1,char param_2)
{
 for (; param_2 != '\0'; param_2 = param_2 + -1) {
  if (*param_1 == '0') {
   *param_1 = '\x0f';
  }
  param_1 = param_1 + 1;
 }
 return;
}

/* @@ 0xFFF331AB sub_FFF331AB | 163B | ghidra | callers(1): sub_FFF3324E */
uint sub_FFF331AB(char *param_1,uint param_2,uint param_3,uint param_4,undefined4 param_5)
{
 uint uVar1;
 char cVar2;
 char *pcVar3;
 int iVar4;
 uint uVar5;
 uint uVar6;
 uint uVar7;
 byte abStack_20 [4];
 char acStack_1c [5];
 char local_17;
 uVar7 = param_3 & 0xff;
 uVar1 = param_4 & 0xff;
 uVar6 = 0;
 if (2 < uVar7) {
  uVar7 = 2;
 }
 sub_FFF1AA0A((int)abStack_20,param_2,3);
 sub_FFF1ACD2(acStack_1c,abStack_20,3);
 for (uVar5 = 2 - uVar1; (uVar5 = uVar5 & 0xff, uVar5 < 5 - uVar1 && (acStack_1c[uVar5] == '0'));
   uVar5 = uVar5 + 1) {
 }
 while( true ) {
  uVar6 = uVar6 & 0xff;
  if (5 - uVar1 < uVar5) break;
  param_1[uVar6] = acStack_1c[uVar5];
  uVar5 = uVar5 + 1 & 0xff;
  uVar6 = uVar6 + 1;
 }
 if (uVar1 == 1) {
  param_1[uVar6] = '.';
  uVar6 = uVar6 + 1 & 0xff;
  param_1[uVar6] = local_17;
  uVar6 = uVar6 + 1;
 }
 if (param_5._0_1_ == '\0') {
  sub_FFF33195(param_1,(char)uVar6);
 }
 sub_FFF1AB07(param_1 + (uVar6 & 0xff),*(char **)(&DAT_fff85dcc + uVar7 * 4));
 pcVar3 = *(char **)(&DAT_fff85dcc + uVar7 * 4);
 iVar4 = -1;
 do {
  if (iVar4 == 0) break;
  cVar2 = *pcVar3;
  pcVar3 = pcVar3 + 1;
  iVar4 = iVar4 + -1;
 } while (cVar2 != '\0');
 return (-2 - iVar4) + (uVar6 & 0xff) & 0xff;
}

/* @@ 0xFFF3324E sub_FFF3324E | 451B | ghidra | callers(1): sub_FFF268D9 */
void sub_FFF3324E(void)
{
 char cVar1;
 undefined1 *puVar2;
 char *pcVar3;
 ushort uVar4;
 uint uVar5;
 int iVar6;
 uint uVar7;
 uint uVar8;
 uint uVar9;
 uint uVar10;
 char local_3c [12];
 byte abStack_30 [4];
 char local_2c [4];
 undefined1 *local_28;
 undefined1 *local_24;
 pcVar3 = local_3c;
 DAT_0000b43f = DAT_0000af7a + '\x01';
 DAT_0000b440 = DAT_0000af7b + '\x01';
 DAT_0000b441 = 4;
 puVar2 = &DAT_0000b442;
 uVar10 = 0;
 for (iVar6 = 0x13; iVar6 != 0; iVar6 = iVar6 + -1) {
  *puVar2 = 0x20;
  puVar2 = puVar2 + 1;
 }
 puVar2 = (undefined1 *)((int)&DAT_0000b454 + 1);
 local_28 = (undefined1 *)((int)&DAT_0000b454 + 1);
 for (iVar6 = 0xc; iVar6 != 0; iVar6 = iVar6 + -1) {
  *puVar2 = 0x20;
  puVar2 = puVar2 + 1;
 }
 puVar2 = &DAT_0000b461;
 for (iVar6 = 10; iVar6 != 0; iVar6 = iVar6 + -1) {
  *puVar2 = 0x20;
  puVar2 = puVar2 + 1;
 }
 puVar2 = &DAT_0000b46b;
 local_24 = &DAT_0000b46b;
 for (iVar6 = 8; iVar6 != 0; iVar6 = iVar6 + -1) {
  *puVar2 = 0x20;
  puVar2 = puVar2 + 1;
 }
 for (iVar6 = 0xc; iVar6 != 0; iVar6 = iVar6 + -1) {
  *pcVar3 = 0x20;
  pcVar3 = pcVar3 + 1;
 }
 uVar4 = sub_FFF6B488();
 pcVar3 = &DAT_00011c59;
 iVar6 = -1;
 do {
  if (iVar6 == 0) break;
  cVar1 = *pcVar3;
  pcVar3 = pcVar3 + 1;
  iVar6 = iVar6 + -1;
 } while (cVar1 != '\0');
 uVar8 = -iVar6 - 2U & 0xff;
 sub_FFF33178(&DAT_0000b442,&DAT_00011c59,
       (uint)(0x13 < uVar8) * 0x13 + (0x13 >= uVar8) * uVar8 & 0xff);
 uVar9 = 0;
 uVar8 = DAT_00002114 >> 10;
 if (0x3ff < uVar8) {
  uVar8 = DAT_00002114 >> 0x14;
  uVar9 = 1;
  if (0x3ff < uVar8) {
   uVar8 = DAT_00002114 >> 0x1e;
   uVar9 = 2;
  }
 }
 if (uVar8 == 0) {
  if (DAT_00002110 != 0) {
   uVar8 = 1;
   goto LAB_fff33319;
  }
 }
 else {
LAB_fff33319:
  if (DAT_00002110 == 0xffff) goto LAB_fff33393;
 }
 sub_FFF1A9E2(abStack_30,DAT_00002110 & 0xffff);
 sub_FFF1ACD2(local_2c,abStack_30,2);
 uVar5 = 0;
 do {
  if (local_2c[uVar10] != '0') break;
  uVar10 = uVar10 + 1 & 0xff;
 } while (uVar10 < 3);
 while( true ) {
  uVar7 = (uVar5 & 0xff) + 1;
  if (3 < uVar10) break;
  local_3c[uVar5 & 0xff] = local_2c[uVar10];
  uVar10 = uVar10 + 1 & 0xff;
  uVar5 = uVar7;
 }
 uVar10 = 0xfff3336f;
 sub_FFF33195(local_3c,(char)uVar5);
 local_3c[uVar5 & 0xff] = '(';
 uVar7 = uVar7 & 0xff;
 uVar10 = sub_FFF331AB(local_3c + uVar7,uVar8,uVar9,0,uVar10 & 0xffffff);
 local_3c[uVar7 + uVar10 & 0xff] = ')';
LAB_fff33393:
 pcVar3 = local_3c;
 puVar2 = local_28;
 for (iVar6 = 0xc; iVar6 != 0; iVar6 = iVar6 + -1) {
  *puVar2 = *pcVar3;
  puVar2 = puVar2 + 1;
  pcVar3 = pcVar3 + 1;
 }
 _DAT_0000b461 = 0x320f;
 iVar6 = ((uint)uVar4 % 4) * 0x1e;
 sub_FFF3314A(0xb463,(uint)(byte)(&DAT_00011556)[iVar6],2);
 DAT_0000b465 = 0x2f;
 sub_FFF3314A(0xb466,(uint)(byte)(&DAT_00011555)[iVar6],2);
 DAT_0000b468 = 0x2f;
 sub_FFF3314A(0xb469,(uint)(byte)(&DAT_00011554)[iVar6],2);
 sub_FFF3314A((int)local_24,(uint)(byte)(&DAT_00011552)[iVar6],2);
 if (DAT_0000b46b == '\x0f') {
  DAT_0000b46b = '\x04';
 }
 DAT_0000b46d = 0x3a;
 sub_FFF3314A(0xb46e,(uint)(byte)(&DAT_00011551)[iVar6],2);
 DAT_0000b470 = 0x3a;
 sub_FFF3314A(0xb471,(uint)(byte)(&DAT_00011550)[iVar6],2);
 sub_FFF2501F(2,&DAT_0000b483);
 return;
}

/* @@ 0xFFF33411 sub_FFF33411 | 508B | ghidra | callers(1): sub_FFF33682 */
void sub_FFF33411(int param_1,char *param_2,byte *param_3)
{
 bool bVar1;
 bool bVar2;
 undefined2 *puVar3;
 char *pcVar4;
 uint uVar5;
 undefined *puVar6;
 char *pcVar7;
 int iVar8;
 char *pcVar9;
 undefined1 *puVar10;
 undefined2 local_34;
 undefined1 auStack_32 [2];
 char acStack_30 [8];
 byte abStack_28 [4];
 byte abStack_24 [4];
 puVar3 = &local_34;
 bVar1 = false;
 bVar2 = false;
 for (iVar8 = 0xb; iVar8 != 0; iVar8 = iVar8 + -1) {
  *(undefined1 *)puVar3 = 0x20;
  puVar3 = (undefined2 *)((int)puVar3 + 1);
 }
 if (*param_2 == '-') {
  puVar10 = (undefined1 *)(param_1 + 4);
  for (iVar8 = 10; iVar8 != 0; iVar8 = iVar8 + -1) {
   *puVar10 = 0x2d;
   puVar10 = puVar10 + 1;
  }
  bVar1 = true;
 }
 else {
  local_34 = *(undefined2 *)param_2;
  _auStack_32 = CONCAT21(*(undefined2 *)(param_2 + 3),acStack_30[0]);
  pcVar4 = acStack_30;
  pcVar7 = param_2 + 6;
  for (iVar8 = 3; iVar8 != 0; iVar8 = iVar8 + -1) {
   *pcVar4 = *pcVar7;
   pcVar4 = pcVar4 + 1;
   pcVar7 = pcVar7 + 1;
  }
  acStack_30[3] = 0x30;
  acStack_30[4] = param_2[10];
  sub_FFF5B899((char *)abStack_28,(char *)&local_34);
  sub_FFF560FE((char *)(param_1 + 4),(char *)&local_34,DAT_0000c34d,'\0');
 }
 puVar3 = &local_34;
 pcVar4 = (char *)&local_34;
 if (DAT_0000c34d == '\0') {
  *(undefined1 *)(param_1 + 6) = 0x13;
  *(undefined1 *)(param_1 + 9) = 0x2e;
  *(undefined1 *)(param_1 + 0xc) = 0x27;
 }
 else {
  *(undefined1 *)(param_1 + 6) = 0x13;
  *(undefined1 *)(param_1 + 9) = 0x27;
  *(undefined1 *)(param_1 + 0xc) = 0x22;
 }
 for (iVar8 = 0xb; iVar8 != 0; iVar8 = iVar8 + -1) {
  *(undefined1 *)puVar3 = 0x20;
  puVar3 = (undefined2 *)((int)puVar3 + 1);
 }
 if (param_2[0xc] == '-') {
  puVar10 = (undefined1 *)(param_1 + 0xe);
  for (iVar8 = 0xb; iVar8 != 0; iVar8 = iVar8 + -1) {
   *puVar10 = 0x2d;
   puVar10 = puVar10 + 1;
  }
  bVar2 = true;
 }
 else {
  pcVar7 = param_2 + 0xc;
  for (iVar8 = 3; iVar8 != 0; iVar8 = iVar8 + -1) {
   *pcVar4 = *pcVar7;
   pcVar4 = pcVar4 + 1;
   pcVar7 = pcVar7 + 1;
  }
  _auStack_32 = CONCAT12(auStack_32[0],*(undefined2 *)(param_2 + 0x10));
  pcVar4 = acStack_30;
  pcVar7 = param_2 + 0x13;
  for (iVar8 = 3; pcVar4 = pcVar4 + 1, iVar8 != 0; iVar8 = iVar8 + -1) {
   *pcVar4 = *pcVar7;
   pcVar7 = pcVar7 + 1;
  }
  acStack_30[4] = '0';
  acStack_30[5] = param_2[0x17];
  sub_FFF5B846((char *)abStack_24,(char *)&local_34);
  sub_FFF56285((byte *)(param_1 + 0xe),(byte *)&local_34,DAT_0000c34d,'\0');
 }
 if (DAT_0000c34d == '\0') {
  *(undefined1 *)(param_1 + 0x11) = 0x13;
  *(undefined1 *)(param_1 + 0x14) = 0x2e;
  *(undefined1 *)(param_1 + 0x17) = 0x27;
 }
 else {
  *(undefined1 *)(param_1 + 0x11) = 0x13;
  *(undefined1 *)(param_1 + 0x14) = 0x27;
  *(undefined1 *)(param_1 + 0x17) = 0x22;
 }
 if ((bVar1) || (bVar2)) {
  puVar10 = (undefined1 *)(param_1 + 0x19);
  for (iVar8 = 6; iVar8 != 0; iVar8 = iVar8 + -1) {
   *puVar10 = 0x14;
   puVar10 = puVar10 + 1;
  }
 }
 else {
  sub_FFF2FAB3((char *)(param_1 + 0x19),abStack_28,abStack_24);
 }
 puVar3 = &local_34;
 for (iVar8 = 0xb; iVar8 != 0; iVar8 = iVar8 + -1) {
  *(undefined1 *)puVar3 = 0x20;
  puVar3 = (undefined2 *)((int)puVar3 + 1);
 }
 uVar5 = (uint)param_3[5];
 if ((uVar5 == 0x2d) || (uVar5 == 0x2a)) {
  puVar6 = (undefined *)0x7fffffff;
 }
 else {
  iVar8 = (uint)param_3[3] * 1000 + (uint)param_3[4] * 100 +
      (param_3[7] - 0x516120) + uVar5 * 10 +
      (uint)param_3[1] * 100000 + (uint)param_3[2] * 10000;
  if (*param_3 == 0x2d) {
   puVar6 = sub_FFF4A8A1(iVar8 - 0x30);
   puVar6 = (undefined *)-(int)puVar6;
  }
  else {
   puVar6 = sub_FFF4A8A1((uint)*param_3 * 1000000 + iVar8 + 0xfd2393d0);
  }
 }
 pcVar9 = (char *)(param_1 + 0x1f);
 sub_FFF2FE66((char *)&local_34,puVar6,DAT_0000c34e,'\x01');
 pcVar7 = (char *)&local_34;
 pcVar4 = pcVar9;
 for (iVar8 = 8; iVar8 != 0; iVar8 = iVar8 + -1) {
  *pcVar4 = *pcVar7;
  pcVar4 = pcVar4 + 1;
  pcVar7 = pcVar7 + 1;
 }
 uVar5 = sub_FFF1B36A(param_1 + 4,10);
 sub_FFF28053((char *)(param_1 + 4),(char)uVar5,'0','\x0f');
 uVar5 = sub_FFF1B36A(param_1 + 0xe,0xb);
 sub_FFF28053((char *)(param_1 + 0xe),(char)uVar5,'0','\x0f');
 uVar5 = sub_FFF1B36A(param_1 + 0x19,6);
 sub_FFF28053((char *)(param_1 + 0x19),(char)uVar5,'0','\x0f');
 uVar5 = sub_FFF1B36A((int)pcVar9,8);
 sub_FFF28053(pcVar9,(char)uVar5,'0','\x0f');
 return;
}

/* @@ 0xFFF3360D sub_FFF3360D | 117B | ghidra | callers(1): sub_FFF33682 | strings: DV     */
char sub_FFF3360D(void)
{
 int iVar1;
 int iVar2;
 char cVar3;
 iVar1 = sub_FFF7B5FB(&DAT_000021b3,"DV    ",6);
 iVar2 = sub_FFF7B5FB((char *)&DAT_000021ba,"RX",2);
 cVar3 = (&LAB_fff9c96e)[(uint)(iVar1 != 0) * 2 + (uint)(iVar2 != 0)];
 if (cVar3 == '\x03') {
  iVar1 = sub_FFF61DA0(0x21a8);
  iVar2 = sub_FFF61DD3(0x21a8);
  cVar3 = (&DAT_fff9c972)[(uint)(iVar1 != 0) * 2 + (uint)(iVar2 != 0)];
 }
 return cVar3;
}

