/* @@ 0xFFF600ED sub_FFF600ED | 189B | ghidra | callers(1): sub_FFF60775 */
void sub_FFF600ED(int param_1,char param_2,int param_3,int param_4,int param_5,int *param_6,
        int *param_7,int *param_8,char *param_9,byte *param_10)
{
 byte bVar1;
 byte bVar2;
 bool bVar5;
 byte *pbVar3;
 int iVar4;
 byte *pbVar6;
 uint uVar7;
 bool bVar8;
 bVar5 = sub_FFF5D1D9(param_4,"WAV",(uint)*(byte *)(param_3 + 0xd));
 if ((bVar5) && (iVar4 = *param_7, iVar4 < param_1)) {
  if (*param_9 == param_2) {
   *(undefined4 *)(iVar4 * 8 + param_5) = *(undefined4 *)(param_3 + 0x2c);
   *(undefined4 *)(param_5 + 4 + *param_7 * 8) = 0xffffffff;
   if ((*DAT_00001498 == -1) &&
    (uVar7 = (uint)*param_10, uVar7 + 4 == (int)*(short *)(param_3 + 0xc))) {
    pbVar3 = &DAT_00011627;
    pbVar6 = *(byte **)(param_3 + 8);
    bVar5 = true;
    if (uVar7 == 0) {
     iVar4 = 0;
    }
    else {
     bVar8 = false;
     while (uVar7 != 0) {
      bVar1 = *pbVar3;
      bVar2 = *pbVar6;
      pbVar3 = pbVar3 + 1;
      pbVar6 = pbVar6 + 1;
      uVar7 = uVar7 - 1;
      bVar5 = bVar2 <= bVar1;
      bVar8 = bVar1 == bVar2;
      if ((bVar1 != bVar2) || (bVar1 == 0)) break;
     }
     iVar4 = (uint)bVar5 - (uint)(!bVar5 || bVar8);
    }
    if (iVar4 == 0) {
     *DAT_00001498 = (short)*param_7;
     DAT_0000149c = *(undefined4 *)(param_3 + 0x2c);
    }
   }
   iVar4 = sub_FFF5D1E4(*(byte **)(param_3 + 8),(char)*(undefined2 *)(param_3 + 0xc) - 4,*param_8
             );
   *param_8 = iVar4;
   iVar4 = *param_7;
  }
  *param_7 = iVar4 + 1;
  *param_6 = *param_6 + *(int *)(param_3 + 0x14);
 }
 return;
}

/* @@ 0xFFF601AA sub_FFF601AA | 92B | ghidra | callers(1): sub_FFF60775 */
void sub_FFF601AA(int param_1,int param_2,int param_3,int *param_4,int *param_5,char *param_6)
{
 char cVar1;
 bool bVar3;
 char *pcVar2;
 char *pcVar4;
 int iVar5;
 bVar3 = sub_FFF5D1D9(param_2,"ICF",(uint)*(byte *)(param_1 + 0xd));
 if ((bVar3) && (iVar5 = *param_5, iVar5 < 100)) {
  if (*param_6 == '\x02') {
   *(undefined4 *)(iVar5 * 0x14 + param_3) = *(undefined4 *)(param_1 + 0x2c);
   pcVar4 = *(char **)(param_1 + 8);
   pcVar2 = (char *)(param_3 + 4 + *param_5 * 0x14);
   iVar5 = -1;
   do {
    if (iVar5 == 0) break;
    cVar1 = *pcVar4;
    pcVar4 = pcVar4 + 1;
    *pcVar2 = cVar1;
    pcVar2 = pcVar2 + 1;
    iVar5 = iVar5 + -1;
   } while (cVar1 != '\0');
   iVar5 = *param_5;
  }
  *param_5 = iVar5 + 1;
  *param_4 = *param_4 + *(int *)(param_1 + 0x14);
 }
 return;
}

/* @@ 0xFFF60206 sub_FFF60206 | 83B | ghidra | callers(1): sub_FFF60775 */
void sub_FFF60206(char *param_1,int param_2,char param_3,int param_4,int param_5,int *param_6,
        int *param_7,int *param_8,char *param_9)
{
 bool bVar2;
 int iVar1;
 bVar2 = sub_FFF5D1D9(param_5,param_1,(uint)*(byte *)(param_4 + 0xd));
 if ((bVar2) && (iVar1 = *param_7, iVar1 < param_2)) {
  if (*param_9 == param_3) {
   iVar1 = sub_FFF5D1E4(*(byte **)(param_4 + 8),(char)*(undefined2 *)(param_4 + 0xc) - 4,*param_8
             );
   *param_8 = iVar1;
   iVar1 = *param_7;
  }
  *param_7 = iVar1 + 1;
  *param_6 = *param_6 + *(int *)(param_4 + 0x14);
 }
 return;
}

/* @@ 0xFFF60259 sub_FFF60259 | 213B | ghidra | callers(1): sub_FFF60775 */
void sub_FFF60259(int param_1,char param_2,int param_3,int param_4,int *param_5,int *param_6,
        char *param_7)
{
 char cVar1;
 char cVar2;
 char *pcVar3;
 char *pcVar4;
 int iVar5;
 bool bVar6;
 undefined1 uStack00000000;
 undefined4 local_18;
 bVar6 = &uStack00000000 == (undefined1 *)0x18;
 pcVar4 = *(char **)(param_3 + 8);
 pcVar3 = ".";
 iVar5 = -1;
 while (iVar5 != 0) {
  cVar1 = *pcVar3;
  cVar2 = *pcVar4;
  pcVar3 = pcVar3 + 1;
  pcVar4 = pcVar4 + 1;
  iVar5 = iVar5 + -1;
  bVar6 = cVar1 == cVar2;
  if ((cVar1 != cVar2) || (cVar1 == '\0')) break;
 }
 if (bVar6) {
  return;
 }
 pcVar4 = *(char **)(param_3 + 8);
 pcVar3 = "..";
 iVar5 = -1;
 bVar6 = false;
 while (iVar5 != 0) {
  cVar1 = *pcVar3;
  cVar2 = *pcVar4;
  pcVar3 = pcVar3 + 1;
  pcVar4 = pcVar4 + 1;
  iVar5 = iVar5 + -1;
  bVar6 = cVar1 == cVar2;
  if ((cVar1 != cVar2) || (cVar1 == '\0')) break;
 }
 if (bVar6) {
  return;
 }
 iVar5 = *param_5;
 if (param_1 <= iVar5) {
  return;
 }
 if (*param_7 != param_2) goto LAB_fff60327;
 *(undefined4 *)(iVar5 * 8 + param_4) = *(undefined4 *)(param_3 + 0x2c);
 if (*(short *)(param_3 + 0xc) == 8) {
  iVar5 = sub_FFF1AE70(*(byte **)(param_3 + 8),8);
  if (((iVar5 == 0) || (pcVar4 = *(char **)(param_3 + 8), *pcVar4 != '2')) || (pcVar4[1] != '0'))
  goto LAB_fff602d4;
  local_18 = 0;
  sub_FFF1AEBA((byte *)&local_18,(byte *)(pcVar4 + 2),6);
 }
 else {
LAB_fff602d4:
  local_18 = 0xffffffff;
 }
 *(undefined4 *)(param_4 + 4 + *param_5 * 8) = local_18;
 pcVar4 = *(char **)(param_3 + 8);
 if (*DAT_00001498 == -1) {
  pcVar3 = &DAT_00011627;
  iVar5 = -1;
  bVar6 = true;
  while (iVar5 != 0) {
   cVar1 = *pcVar3;
   cVar2 = *pcVar4;
   pcVar3 = pcVar3 + 1;
   pcVar4 = pcVar4 + 1;
   iVar5 = iVar5 + -1;
   bVar6 = cVar1 == cVar2;
   if ((cVar1 != cVar2) || (cVar1 == '\0')) break;
  }
  if (bVar6) {
   *DAT_00001498 = (short)*param_5;
   DAT_0000149c = *(undefined4 *)(param_3 + 0x2c);
  }
 }
 iVar5 = sub_FFF5D1E4(*(byte **)(param_3 + 8),*(byte *)(param_3 + 0xd),*param_6);
 *param_6 = iVar5;
 iVar5 = *param_5;
LAB_fff60327:
 *param_5 = iVar5 + 1;
 return;
}

/* @@ 0xFFF6032E sub_FFF6032E | 296B | ghidra | callers(1): sub_FFF60775 */
void sub_FFF6032E(int param_1,char param_2,int param_3,int param_4,int param_5,undefined4 *param_6,
        int *param_7,int *param_8,int *param_9,int *param_10,int *param_11,char *param_12,
        byte *param_13,byte *param_14)
{
 byte bVar1;
 byte bVar2;
 bool bVar5;
 byte *pbVar3;
 int iVar4;
 uint uVar6;
 bool bVar7;
 int local_18;
 uint local_14;
 bVar5 = sub_FFF5D1D9(param_4,"WAV",(uint)*(byte *)(param_3 + 0xd));
 if ((bVar5) && (iVar4 = *param_9, iVar4 < param_1)) {
  if (*param_12 == param_2) {
   *(undefined4 *)(param_5 + iVar4 * 8) = *param_6;
   local_14 = 0xffffffff;
   if (0x12 < *param_11) {
    iVar4 = sub_FFF1AE70(param_14 + 9,6);
    if (iVar4 != 0) {
     iVar4 = sub_FFF1AE70(param_14,8);
     if (((iVar4 != 0) && (*param_14 == 0x32)) && (param_14[1] == 0x30)) {
      local_18 = 0;
      sub_FFF1AEBA((byte *)&local_18,param_14 + 2,6);
      if (*param_7 == local_18) {
       sub_FFF1AEBA((byte *)&local_14,param_14 + 9,6);
       local_14 = local_14 >> 8;
      }
     }
    }
   }
   *(uint *)(param_5 + 4 + *param_9 * 8) = local_14;
   if ((*DAT_00001498 == -1) && (uVar6 = (uint)*param_13, uVar6 + 4 == *param_11)) {
    pbVar3 = &DAT_00011627;
    bVar5 = true;
    if (uVar6 == 0) {
     iVar4 = 0;
    }
    else {
     bVar7 = false;
     while (uVar6 != 0) {
      bVar1 = *pbVar3;
      bVar2 = *param_14;
      pbVar3 = pbVar3 + 1;
      param_14 = param_14 + 1;
      uVar6 = uVar6 - 1;
      bVar5 = bVar2 <= bVar1;
      bVar7 = bVar1 == bVar2;
      if ((bVar1 != bVar2) || (bVar1 == 0)) break;
     }
     iVar4 = (uint)bVar5 - (uint)(!bVar5 || bVar7);
    }
    if (iVar4 == 0) {
     *DAT_00001498 = (short)*param_9;
     DAT_0000149c = *param_6;
    }
   }
   iVar4 = sub_FFF5D1E4(*(byte **)(param_3 + 8),(char)*(undefined2 *)(param_3 + 0xc) - 4,
             *param_10);
   *param_10 = iVar4;
   iVar4 = *param_9;
  }
  *param_9 = iVar4 + 1;
  *param_8 = *param_8 + *(int *)(param_3 + 0x14);
 }
 return;
}

/* @@ 0xFFF60456 sub_FFF60456 | 120B | ghidra | callers(1): sub_FFF60775 */
void sub_FFF60456(int param_1,int param_2,int param_3,int *param_4,undefined4 *param_5,int *param_6,
        byte *param_7,char *param_8)
{
 byte bVar1;
 bool bVar4;
 byte *pbVar2;
 byte *pbVar3;
 int iVar5;
 bVar4 = sub_FFF5D1D9(param_2,"ICF",(uint)*(byte *)(param_1 + 0xd));
 if ((bVar4) && (iVar5 = *param_6, iVar5 < 100)) {
  if (*param_8 == '\x02') {
   *(undefined4 *)(param_3 + iVar5 * 0x14) = *param_5;
   sub_FFF5FF4D(param_7,param_7);
   pbVar2 = (byte *)(param_3 + 4 + *param_6 * 0x14);
   iVar5 = 0xf;
   pbVar3 = pbVar2;
   do {
    if (iVar5 == 0) break;
    bVar1 = *param_7;
    param_7 = param_7 + 1;
    *pbVar3 = bVar1;
    pbVar3 = pbVar3 + 1;
    iVar5 = iVar5 + -1;
   } while (bVar1 != 0);
   pbVar2 = pbVar2 + (0xf - iVar5);
   for (; iVar5 != 0; iVar5 = iVar5 + -1) {
    *pbVar2 = 0;
    pbVar2 = pbVar2 + 1;
   }
   *(undefined1 *)(param_3 + 0x13 + *param_6 * 0x14) = 0;
   iVar5 = *param_6;
  }
  *param_6 = iVar5 + 1;
  *param_4 = *param_4 + *(int *)(param_1 + 0x14);
 }
 return;
}

/* @@ 0xFFF604CE sub_FFF604CE | 312B | ghidra | callers(1): sub_FFF60775 */
void sub_FFF604CE(char *param_1,int param_2,int param_3,undefined4 *param_4,int param_5,
        uint *param_6,int *param_7,undefined4 *param_8,int *param_9,int *param_10,
        int *param_11,byte *param_12)
{
 bool bVar3;
 int iVar1;
 uint uVar2;
 uint *puVar4;
 undefined4 *puVar5;
 byte bVar6;
 byte bVar7;
 undefined4 *puVar8;
 undefined1 *puVar9;
 byte local_1c;
 byte local_1b;
 byte bStack_18;
 char cStack_17;
 char cStack_16;
 char cStack_15;
 char acStack_14 [2];
 short local_12;
 bVar3 = sub_FFF5D1D9(param_3,param_1,(uint)*(byte *)(param_2 + 0xd));
 if (!bVar3) {
  return;
 }
 *param_9 = *param_9 + 1;
 *param_7 = *param_7 + *(int *)(param_2 + 0x14);
 if (0x12 < *param_11) {
  iVar1 = sub_FFF1AE70(param_12 + 9,6);
  if (iVar1 != 0) {
   iVar1 = sub_FFF1AE70(param_12,8);
   if (iVar1 != 0) {
    sub_FFF1AF11((char *)&local_1c,param_12,4);
    local_12 = (ushort)local_1c * 100 + (ushort)local_1b;
    sub_FFF1AF11(acStack_14,param_12 + 4,2);
    sub_FFF1AF11(&cStack_15,param_12 + 6,2);
    sub_FFF1AF11(&cStack_16,param_12 + 9,2);
    sub_FFF1AF11(&cStack_17,param_12 + 0xb,2);
    sub_FFF1AF11((char *)&bStack_18,param_12 + 0xd,2);
    uVar2 = sub_FFF7AA96(&bStack_18);
    if (uVar2 != 0xffffffff) {
     if (uVar2 < *param_6) {
      if ((param_4[1] == 0xffffffff) || ((uint)param_4[1] < uVar2)) {
       *param_4 = *param_8;
       param_4[1] = uVar2;
      }
     }
     else {
      puVar4 = (uint *)(param_5 + 4);
      bVar6 = 0;
      do {
       bVar7 = bVar6 + 1;
       if (uVar2 < *puVar4) {
        puVar8 = (undefined4 *)((uint)bVar6 * 8 + param_5);
        puVar9 = (undefined1 *)(param_5 + (bVar6 + 1) * 8);
        iVar1 = (uint)(byte)(8 - bVar7) * 8;
        if ((int)puVar8 < (int)puVar9) {
         puVar9 = puVar9 + iVar1;
         puVar5 = puVar8 + (uint)(byte)(8 - bVar7) * 2;
         while( true ) {
          puVar5 = (undefined4 *)((int)puVar5 + -1);
          puVar9 = puVar9 + -1;
          if (iVar1 == 0) break;
          *puVar9 = *(undefined1 *)puVar5;
          iVar1 = iVar1 + -1;
         }
        }
        else {
         puVar5 = puVar8;
         for (; iVar1 != 0; iVar1 = iVar1 + -1) {
          *puVar9 = *(undefined1 *)puVar5;
          puVar9 = puVar9 + 1;
          puVar5 = (undefined4 *)((int)puVar5 + 1);
         }
        }
        *puVar8 = *param_8;
        puVar8[1] = uVar2;
        break;
       }
       puVar4 = puVar4 + 2;
       bVar6 = bVar7;
      } while (bVar7 < 8);
     }
    }
   }
  }
 }
 iVar1 = sub_FFF5D1E4(*(byte **)(param_2 + 8),(char)*(undefined2 *)(param_2 + 0xc) - 4,*param_10);
 *param_10 = iVar1;
 return;
}

/* @@ 0xFFF60606 sub_FFF60606 | 291B | ghidra | callers(1): sub_FFF60775 */
void sub_FFF60606(int param_1,char param_2,int param_3,int param_4,int *param_5,undefined4 *param_6,
        int *param_7,int *param_8,int *param_9,char *param_10,byte *param_11,byte *param_12
        )
{
 char cVar1;
 char cVar2;
 byte bVar3;
 char *pcVar4;
 byte bVar6;
 byte *pbVar5;
 char *pcVar7;
 int iVar8;
 bool bVar9;
 undefined1 uStack00000000;
 int local_18;
 bVar9 = &uStack00000000 == (undefined1 *)0x18;
 pcVar7 = *(char **)(param_3 + 8);
 pcVar4 = ".";
 iVar8 = -1;
 while (iVar8 != 0) {
  cVar1 = *pcVar4;
  cVar2 = *pcVar7;
  pcVar4 = pcVar4 + 1;
  pcVar7 = pcVar7 + 1;
  iVar8 = iVar8 + -1;
  bVar9 = cVar1 == cVar2;
  if ((cVar1 != cVar2) || (cVar1 == '\0')) break;
 }
 if (bVar9) {
  return;
 }
 pcVar7 = *(char **)(param_3 + 8);
 pcVar4 = "..";
 iVar8 = -1;
 bVar9 = false;
 while (iVar8 != 0) {
  cVar1 = *pcVar4;
  cVar2 = *pcVar7;
  pcVar4 = pcVar4 + 1;
  pcVar7 = pcVar7 + 1;
  iVar8 = iVar8 + -1;
  bVar9 = cVar1 == cVar2;
  if ((cVar1 != cVar2) || (cVar1 == '\0')) break;
 }
 if (bVar9) {
  return;
 }
 iVar8 = *param_9;
 if (param_1 <= iVar8) {
  return;
 }
 if (*param_10 != param_2) goto LAB_fff60722;
 *(undefined4 *)(iVar8 * 8 + param_4) = *param_6;
 iVar8 = *param_8;
 if ((iVar8 == 8) || (iVar8 == 9)) {
  bVar6 = 0;
  if (iVar8 == 9) {
   bVar6 = sub_FFF1AF4C(param_11[8]);
  }
  iVar8 = sub_FFF1AE70(param_11,8);
  if ((((iVar8 == 0) || (*param_11 != 0x32)) || (param_11[1] != 0x30)) ||
   ((*param_8 == 9 && ((bVar6 < 0x41 || (0x5a < bVar6)))))) goto LAB_fff606c9;
  sub_FFF1AEBA((byte *)&local_18,param_11,8);
  if (bVar6 == 0) {
   bVar6 = 0;
  }
  else {
   bVar6 = bVar6 - 0x40;
  }
  if (*param_5 == local_18) {
   bVar3 = *param_12;
   *param_12 = (bVar3 < bVar6) * bVar6 + (bVar3 >= bVar6) * bVar3;
  }
  local_18 = local_18 * 0x100 + (uint)bVar6;
 }
 else {
LAB_fff606c9:
  local_18 = -1;
 }
 *(int *)(param_4 + 4 + *param_9 * 8) = local_18;
 if (*DAT_00001498 == -1) {
  pbVar5 = &DAT_00011627;
  iVar8 = -1;
  bVar9 = true;
  while (iVar8 != 0) {
   bVar6 = *pbVar5;
   bVar3 = *param_11;
   pbVar5 = pbVar5 + 1;
   param_11 = param_11 + 1;
   iVar8 = iVar8 + -1;
   bVar9 = bVar6 == bVar3;
   if ((bVar6 != bVar3) || (bVar6 == 0)) break;
  }
  if (bVar9) {
   *DAT_00001498 = (short)*param_9;
   DAT_0000149c = *param_6;
  }
 }
 iVar8 = sub_FFF5D1E4(*(byte **)(param_3 + 8),*(byte *)(param_3 + 0xd),*param_7);
 *param_7 = iVar8;
 iVar8 = *param_9;
LAB_fff60722:
 *param_9 = iVar8 + 1;
 return;
}

/* @@ 0xFFF60729 sub_FFF60729 | 76B | ghidra | callers(1): sub_FFF60775 */
void sub_FFF60729(int param_1,char *param_2,char *param_3,char *param_4,undefined1 *param_5)
{
 char cVar1;
 cVar1 = *param_2;
 if (((((cVar1 == '\x04') || (cVar1 == '\x01')) || (cVar1 == '\x03')) ||
   ((cVar1 == '\x05' || (cVar1 == '\x06')))) || ((cVar1 == '\b' || (cVar1 == '\a')))) {
  if (*param_4 == '\0') {
   *(undefined4 *)(param_1 + 0x28) = *(undefined4 *)(param_1 + 0x24);
  }
  *(undefined1 *)(param_1 + 0x2c) = 0;
  if (*(uint *)(param_1 + 0x24) < 0x40) {
   *(undefined4 *)(param_1 + 0x24) = 0x40;
  }
  if ((*param_2 == '\x01') && (*param_3 == '\x01')) {
   DAT_000116a7 = *param_5;
  }
 }
 return;
}

/* @@ 0xFFF60775 sub_FFF60775 | 1486B | ghidra | callers(0):  */
char * sub_FFF60775(void)
{
 char cVar1;
 char *pcVar2;
 byte *pbVar3;
 byte *pbVar4;
 int iVar5;
 uint extraout_R3;
 int iVar6;
 int iVar7;
 uint uVar8;
 undefined4 *puVar9;
 uint uVar10;
 int in_stack_0000000c;
 int *in_stack_00000010;
 int *in_stack_00000014;
 char in_stack_0000001b;
 int *in_stack_0000001c;
 int in_stack_00000024;
 int *in_stack_00000028;
 int in_stack_0000002c;
 uint in_stack_00000030;
 undefined1 *puVar11;
 char local_150 [4];
 char local_14c [4];
 int local_148 [2];
 byte abStack_140 [56];
 undefined1 auStack_108 [8];
 byte *local_100;
 short local_fc;
 char local_fa;
 int local_dc;
 int local_d8;
 undefined1 auStack_d4 [48];
 byte local_a4 [4];
 int local_a0;
 uint local_9c;
 int local_98;
 byte abStack_94 [24];
 byte local_7c [4];
 char local_78 [4];
 int local_74;
 undefined1 *local_70;
 undefined4 *local_6c;
 undefined1 *local_68;
 undefined4 *local_64;
 undefined1 *local_60;
 undefined4 *local_5c;
 undefined1 *local_58;
 undefined4 *local_54;
 undefined1 *local_50;
 char *local_4c;
 undefined4 *local_48;
 undefined1 *local_44;
 undefined4 *local_40;
 undefined1 *local_3c;
 undefined4 *local_38;
 undefined1 *local_34;
 undefined4 *local_30;
 undefined1 *local_2c;
 undefined4 *local_28;
 undefined1 *local_24;
 local_78[0] = '\0';
 local_148[1] = 0;
 local_148[0] = 0;
 pcVar2 = &DAT_00011627;
 local_14c[0] = in_stack_0000001b;
 iVar5 = -1;
 do {
  if (iVar5 == 0) break;
  cVar1 = *pcVar2;
  pcVar2 = pcVar2 + 1;
  iVar5 = iVar5 + -1;
 } while (cVar1 != '\0');
 local_a4[0] = -(char)iVar5 - 2;
 *in_stack_00000010 = 0;
 *in_stack_00000014 = 0;
 *in_stack_0000001c = 0;
 if (((in_stack_0000001b == '\x04') || (in_stack_0000001b == '\x01')) &&
  (DAT_00001498 != (undefined2 *)0x0)) {
  *DAT_00001498 = 0xffff;
 }
 *in_stack_00000028 = 1;
 local_74 = 0;
 local_7c[0] = 0;
 local_9c = in_stack_00000030 & 0xffffff00;
 if ((((in_stack_0000001b == '\x04') || (in_stack_0000001b == '\x01')) ||
   ((in_stack_0000001b == '\x03' ||
   ((in_stack_0000001b == '\x05' || (in_stack_0000001b == '\x06')))))) ||
  ((in_stack_0000001b == '\b' || (in_stack_0000001b == '\a')))) {
  *(undefined1 *)(in_stack_0000002c + 0x21) = *(undefined1 *)(in_stack_0000002c + 0x20);
 }
 local_70 = &DAT_00003e18 + in_stack_00000024;
 local_6c = (undefined4 *)(&DAT_00003e10 + in_stack_00000024);
 local_68 = &DAT_00003dd0 + in_stack_00000024;
 local_64 = (undefined4 *)(&DAT_00003dc8 + in_stack_00000024);
 local_60 = &DAT_00003d88 + in_stack_00000024;
 local_5c = (undefined4 *)(&DAT_00003d80 + in_stack_00000024);
 local_58 = &DAT_00003d40 + in_stack_00000024;
 local_54 = (undefined4 *)(&DAT_00003d38 + in_stack_00000024);
 local_50 = &DAT_00003cf8 + in_stack_00000024;
 sub_FFF5FFF0((int)(&DAT_00003cf0 + in_stack_00000024),local_50,(int)local_54,local_58,
       (int)local_5c,local_60,(int)local_64,local_68,(int)local_6c,local_70,local_148 + 1,
       local_148,local_14c,local_150);
 local_4c = local_150;
 local_100 = abStack_140;
 local_dc = 0;
 local_44 = local_50;
 local_40 = local_54;
 local_3c = local_58;
 local_38 = local_5c;
 local_34 = local_60;
 local_30 = local_64;
 local_2c = local_68;
 local_28 = local_6c;
 local_24 = local_70;
 uVar8 = extraout_R3;
 local_48 = (undefined4 *)(&DAT_00003cf0 + in_stack_00000024);
 do {
  local_fc = 0x37;
  pcVar2 = sub_FFF79322(in_stack_0000000c,auStack_108,uVar8);
  iVar5 = local_dc;
  if ((int)pcVar2 < 1) goto LAB_fff60d26;
  if (DAT_000116a8 == '\x01') break;
  if (local_fa == '\x01') {
   sub_FFF5D03E(auStack_d4,(int)auStack_108);
   if (local_14c[0] == '\x01') {
    sub_FFF600ED(0x4b0,'\x02',(int)auStack_108,(int)auStack_d4,in_stack_00000024 + 4000,
          in_stack_0000001c,in_stack_00000014,in_stack_00000028,local_4c,local_a4);
   }
   else if (local_14c[0] == '\x02') {
    sub_FFF601AA((int)auStack_108,(int)auStack_d4,(int)(&DAT_00003520 + in_stack_00000024),
          in_stack_0000001c,in_stack_00000014,local_4c);
   }
   else {
    if (local_14c[0] == '\x03') {
     pcVar2 = "LOG";
    }
    else if ((local_14c[0] == '\x05') || (local_14c[0] == '\x06')) {
     pcVar2 = "CSV";
    }
    else if (local_14c[0] == '\b') {
     pcVar2 = "HTM";
    }
    else {
     if (local_14c[0] != '\a') goto LAB_fff60c9d;
     pcVar2 = "TXT";
    }
    sub_FFF60206(pcVar2,0x4b0,'\x02',(int)auStack_108,(int)auStack_d4,in_stack_0000001c,
          in_stack_00000014,in_stack_00000028,local_4c);
   }
  }
  else if (local_fa == '\x02') {
   if (local_14c[0] == '\x01') {
    sub_FFF60259(500,'\x01',(int)auStack_108,in_stack_00000024,in_stack_00000010,
          in_stack_00000028,local_4c);
   }
  }
  else if (local_fa == '\x03') {
   local_a0 = local_dc;
   pbVar4 = abStack_94;
   for (iVar7 = 0x15; iVar7 != 0; iVar7 = iVar7 + -1) {
    *pbVar4 = 0;
    pbVar4 = pbVar4 + 1;
   }
   pbVar3 = abStack_94;
   pbVar4 = local_100;
   for (iVar7 = 0x14; iVar7 != 0; iVar7 = iVar7 + -1) {
    *pbVar3 = *pbVar4;
    pbVar3 = pbVar3 + 1;
    pbVar4 = pbVar4 + 1;
   }
   iVar7 = (int)local_fc;
   pbVar4 = local_100;
   for (iVar6 = 0x37; iVar6 != 0; iVar6 = iVar6 + -1) {
    *pbVar4 = 0;
    pbVar4 = pbVar4 + 1;
   }
   local_fc = 0x37;
   local_dc = local_d8;
   local_98 = iVar7;
   if (((DAT_0000dae6 == '\0') &&
     (pcVar2 = sub_FFF79322(in_stack_0000000c,auStack_108,0), 0 < (int)pcVar2)) &&
    (local_98 < 0x14)) {
    if (local_fa == '\x01') {
     sub_FFF5D03E(auStack_d4,(int)auStack_108);
     if (local_14c[0] == '\x01') {
      sub_FFF6032E(0x4b0,'\x02',(int)auStack_108,(int)auStack_d4,in_stack_00000024 + 4000,
            &local_a0,(int *)&local_9c,in_stack_0000001c,in_stack_00000014,
            in_stack_00000028,&local_98,local_4c,local_a4,abStack_94);
     }
     else if (local_14c[0] == '\x02') {
      sub_FFF60456((int)auStack_108,(int)auStack_d4,(int)(&DAT_00003520 + in_stack_00000024),
            in_stack_0000001c,&local_a0,in_stack_00000014,abStack_94,local_4c);
     }
     else {
      if (local_14c[0] == '\x03') {
       pcVar2 = "LOG";
       puVar9 = local_48;
       puVar11 = local_44;
      }
      else if (local_14c[0] == '\x05') {
       pcVar2 = "CSV";
       puVar9 = local_40;
       puVar11 = local_3c;
      }
      else if (local_14c[0] == '\x06') {
       pcVar2 = "CSV";
       puVar9 = local_38;
       puVar11 = local_34;
      }
      else if (local_14c[0] == '\b') {
       pcVar2 = "HTM";
       puVar9 = local_30;
       puVar11 = local_2c;
      }
      else {
       if (local_14c[0] != '\a') goto LAB_fff60c9d;
       pcVar2 = "TXT";
       puVar9 = local_28;
       puVar11 = local_24;
      }
      sub_FFF604CE(pcVar2,(int)auStack_108,(int)auStack_d4,puVar9,(int)puVar11,
            (uint *)(local_148 + 1),in_stack_0000001c,&local_a0,in_stack_00000014,
            in_stack_00000028,&local_98,abStack_94);
     }
    }
    else if ((local_fa == '\x02') && (local_14c[0] == '\x01')) {
     sub_FFF60606(500,'\x01',(int)auStack_108,in_stack_00000024,local_148,&local_a0,
           in_stack_00000028,&local_98,in_stack_00000010,local_4c,abStack_94,local_7c);
    }
   }
  }
LAB_fff60c9d:
  pbVar4 = local_100;
  for (iVar7 = 0x37; iVar7 != 0; iVar7 = iVar7 + -1) {
   *pbVar4 = 0;
   pbVar4 = pbVar4 + 1;
  }
  local_dc = local_d8;
  uVar8 = 0;
  if (((((local_14c[0] == '\x04') || (local_14c[0] == '\x01')) || (local_14c[0] == '\x03')) ||
    ((local_14c[0] == '\x05' || (local_14c[0] == '\x06')))) ||
   ((local_14c[0] == '\b' || (local_14c[0] == '\a')))) {
   uVar10 = (*(byte *)(in_stack_0000002c + 0x20) + 1 & 0xff) % 4;
   if (uVar10 != *(byte *)(in_stack_0000002c + 0x21)) {
    uVar8 = iVar5 - local_74;
    if (*(byte *)(in_stack_0000002c + 0x38) <= uVar8) {
     *(int *)((uint)*(byte *)(in_stack_0000002c + 0x20) * 8 + in_stack_0000002c) = local_74;
     *(uint *)(in_stack_0000002c + 4 + (uint)*(byte *)(in_stack_0000002c + 0x20) * 8) = uVar8;
     *(char *)(in_stack_0000002c + 0x20) = (char)uVar10;
     local_78[0] = '\x01';
    }
    *(int *)(in_stack_0000002c + 0x28) = local_d8;
   }
   *(int *)(in_stack_0000002c + 0x24) = local_d8;
   local_74 = local_d8;
  }
  local_fc = 0x37;
 } while (DAT_0000dae6 == '\0');
 pcVar2 = (char *)0x0;
LAB_fff60d26:
 sub_FFF60729(in_stack_0000002c,local_14c,local_150,local_78,local_7c);
 return pcVar2;
}

/* @@ 0xFFF60D43 sub_FFF60D43 | 23B | ghidra | callers(0):  */
char * sub_FFF60D43(undefined4 param_1,undefined4 param_2,undefined4 param_3)
{
 char *pcVar1;
 int in_stack_0000000c;
 undefined1 *in_stack_00000010;
 pcVar1 = sub_FFF79322(in_stack_0000000c,in_stack_00000010,param_3);
 if (0 < (int)pcVar1) {
  return (char *)0x0;
 }
 if (pcVar1 == (char *)0x0) {
  pcVar1 = &DAT_ffffb97e;
 }
 return pcVar1;
}

/* @@ 0xFFF60D5A sub_FFF60D5A | 343B | ghidra | callers(0):  */
void sub_FFF60D5A(undefined4 param_1,undefined4 param_2,undefined4 param_3)
{
 char *in_stack_0000000c;
 undefined4 in_stack_00000010;
 sub_FFF78CF9(in_stack_0000000c,in_stack_00000010,param_3);
 return;
}

/* @@ 0xFFF60D62 sub_FFF60D62 | 27B | ghidra | callers(0):  */
void sub_FFF60D62(void)
{
 uint uVar1;
 char *in_stack_0000000c;
 uint in_stack_00000010;
 undefined4 in_stack_00000014;
 uVar1 = 0x180;
 if ((in_stack_00000010 & 1) != 0) {
  uVar1 = 0x100;
 }
 sub_FFF78C7E(in_stack_0000000c,1,uVar1,in_stack_00000010,in_stack_00000014);
 return;
}

/* @@ 0xFFF60D7D sub_FFF60D7D | 8B | ghidra | callers(0):  */
void sub_FFF60D7D(void)
{
 char *in_stack_0000000c;
 undefined4 in_stack_00000010;
 sub_FFF78E48(in_stack_0000000c,in_stack_00000010);
 return;
}

/* @@ 0xFFF60D85 sub_FFF60D85 | 398B | ghidra | callers(0):  */
void sub_FFF60D85(void)
{
 char *in_stack_0000000c;
 char *in_stack_00000010;
 sub_FFF78F1A(in_stack_0000000c,in_stack_00000010);
 return;
}

/* @@ 0xFFF60D8D sub_FFF60D8D | 64B | ghidra | callers(0):  */
void sub_FFF60D8D(void)
{
 char *in_stack_0000000c;
 undefined1 *in_stack_00000010;
 undefined1 auStack_34 [24];
 undefined4 local_1c;
 undefined4 local_18;
 undefined4 local_14;
 sub_FFF790A0(in_stack_0000000c,auStack_34);
 if ((*(uint *)(in_stack_00000010 + 0x24) & 1) == 0) {
  *(undefined4 *)(in_stack_00000010 + 0x10) = 0x180;
 }
 else {
  *(undefined4 *)(in_stack_00000010 + 0x10) = 0x100;
 }
 if (*(int *)(in_stack_00000010 + 0x18) == 0) {
  *(undefined4 *)(in_stack_00000010 + 0x18) = local_1c;
 }
 if (*(int *)(in_stack_00000010 + 0x1c) == 0) {
  *(undefined4 *)(in_stack_00000010 + 0x1c) = local_18;
 }
 if (*(int *)(in_stack_00000010 + 0x20) == 0) {
  *(undefined4 *)(in_stack_00000010 + 0x20) = local_14;
 }
 sub_FFF79182(in_stack_0000000c,in_stack_00000010);
 return;
}

/* @@ 0xFFF60DCD sub_FFF60DCD | 23B | ghidra | callers(0):  */
int sub_FFF60DCD(void)
{
 undefined *puVar1;
 char *in_stack_0000000c;
 uint in_stack_00000010;
 undefined4 *in_stack_00000014;
 undefined1 *in_stack_00000018;
 puVar1 = sub_FFF78A9E(in_stack_0000000c,in_stack_00000010,0x180,in_stack_00000018);
 *in_stack_00000014 = puVar1;
 return (uint)((int)puVar1 < 1) * (int)puVar1;
}

/* @@ 0xFFF60DE4 sub_FFF60DE4 | 8B | ghidra | callers(0):  */
void sub_FFF60DE4(undefined4 param_1,undefined4 param_2,undefined4 param_3)
{
 int in_stack_0000000c;
 undefined4 in_stack_00000010;
 sub_FFF792EB(in_stack_0000000c,in_stack_00000010);
 return;
}

/* @@ 0xFFF60DEC sub_FFF60DEC | 19B | ghidra | callers(0):  */
int sub_FFF60DEC(void)
{
 undefined *puVar1;
 int in_stack_0000000c;
 undefined *in_stack_00000010;
 int in_stack_00000014;
 undefined4 *in_stack_00000018;
 puVar1 = sub_FFF78142(in_stack_0000000c,in_stack_00000010,in_stack_00000014);
 *in_stack_00000018 = puVar1;
 return (uint)((int)puVar1 < 1) * (int)puVar1;
}

/* @@ 0xFFF60DFF sub_FFF60DFF | 81B | ghidra | callers(0):  */
undefined * sub_FFF60DFF(void)
{
 undefined *puVar1;
 int iVar2;
 undefined *puVar3;
 int in_stack_0000000c;
 char *in_stack_00000010;
 int in_stack_00000014;
 int *in_stack_00000018;
 *in_stack_00000018 = 0;
 puVar3 = (undefined *)0x0;
 puVar1 = sub_FFF78142(in_stack_0000000c,in_stack_00000010,in_stack_00000014);
 iVar2 = 0;
 if ((int)puVar1 < 1) {
  if (puVar1 == (undefined *)0x0) {
   *in_stack_00000010 = '\0';
  }
  else {
   puVar3 = puVar1;
  }
 }
 else {
  while (iVar2 < (int)puVar1) {
   iVar2 = iVar2 + 1;
   if (*in_stack_00000010 == '\n') {
    *in_stack_00000010 = '\0';
    break;
   }
   in_stack_00000010 = in_stack_00000010 + 1;
   *in_stack_00000018 = *in_stack_00000018 + 1;
  }
  sub_FFF782BC(in_stack_0000000c,iVar2 - (int)puVar1,1);
 }
 return puVar3;
}

/* @@ 0xFFF60E50 sub_FFF60E50 | 19B | ghidra | callers(0):  */
int sub_FFF60E50(void)
{
 undefined *puVar1;
 int in_stack_0000000c;
 undefined *in_stack_00000010;
 int in_stack_00000014;
 undefined4 *in_stack_00000018;
 puVar1 = sub_FFF781EA(in_stack_0000000c,in_stack_00000010,in_stack_00000014);
 *in_stack_00000018 = puVar1;
 return (uint)((int)puVar1 < 1) * (int)puVar1;
}

/* @@ 0xFFF60E63 sub_FFF60E63 | 19B | ghidra | callers(0):  */
int sub_FFF60E63(void)
{
 undefined *puVar1;
 int in_stack_0000000c;
 int in_stack_00000010;
 int in_stack_00000014;
 undefined4 *in_stack_00000018;
 puVar1 = sub_FFF782BC(in_stack_0000000c,in_stack_00000010,in_stack_00000014);
 *in_stack_00000018 = puVar1;
 return (uint)((int)puVar1 < 1) * (int)puVar1;
}

/* @@ 0xFFF60E76 sub_FFF60E76 | 468B | ghidra | callers(0):  | strings: sd0* */
int * sub_FFF60E76(void)
{
 bool bVar1;
 char *pcVar2;
 undefined *puVar3;
 int *piVar4;
 byte *pbVar5;
 int *piVar6;
 char cVar7;
 undefined1 *puVar8;
 int iVar9;
 char *in_stack_0000000c;
 byte *in_stack_00000014;
 uint uVar10;
 char acStack_330 [8];
 undefined1 auStack_328 [128];
 char acStack_2a8 [16];
 undefined *local_298;
 byte local_258 [12];
 uint local_24c;
 uint local_240;
 byte abStack_224 [512];
 undefined1 auStack_24 [8];
 ushort local_1c;
 ushort local_1a;
 pcVar2 = acStack_330;
 puVar8 = &aSd0_1;
 for (iVar9 = 5; iVar9 != 0; iVar9 = iVar9 + -1) {
  *pcVar2 = *puVar8;
  pcVar2 = pcVar2 + 1;
  puVar8 = puVar8 + 1;
 }
 bVar1 = false;
 puVar3 = sub_FFF77E01(in_stack_0000000c);
 uVar10 = 0xfff60e9e;
 piVar4 = (int *)sub_FFF796BD(in_stack_0000000c,auStack_328);
 if (piVar4 == (int *)0x0) {
  bVar1 = true;
  uVar10 = 0xfff60ead;
  piVar4 = sub_FFF78653(in_stack_0000000c,1);
 }
 else if (piVar4 == (int *)&DAT_ffffb9fa) {
  pcVar2 = acStack_2a8;
  acStack_330[2] = acStack_330[2] + (char)puVar3;
  for (iVar9 = 0x50; iVar9 != 0; iVar9 = iVar9 + -1) {
   *pcVar2 = '\0';
   pcVar2 = pcVar2 + 1;
  }
  uVar10 = 0xfff60ed0;
  piVar4 = (int *)sub_FFF7A265(acStack_330,acStack_2a8);
  if (piVar4 == (int *)0x0) {
   iVar9 = 4;
   pcVar2 = acStack_2a8 + 1;
   do {
    cVar7 = *pcVar2;
    if ((((((cVar7 != '\x01') && (cVar7 != '\x04')) && (cVar7 != '\x06')) &&
      ((cVar7 != '\f' && (cVar7 != '\v')))) &&
      ((cVar7 != '\x0e' && ((cVar7 != '\x1b' && (cVar7 != '\x1c')))))) && (cVar7 != '\x1e')) {
     piVar4 = (int *)&UNK_ffffb97b;
    }
    pcVar2 = pcVar2 + 0x14;
    iVar9 = iVar9 + -1;
   } while (iVar9 != 0);
  }
  else if (piVar4 == (int *)&DAT_ffffb9fd) goto LAB_fff60f2d;
  if (piVar4 == (int *)&UNK_ffffb97b) {
   uVar10 = 0xfff60f26;
   piVar4 = (int *)sub_FFF7A315(acStack_330,1,acStack_2a8);
  }
 }
 if (piVar4 != (int *)0x0) {
  return piVar4;
 }
LAB_fff60f2d:
 pbVar5 = local_258;
 for (iVar9 = 0x34; iVar9 != 0; iVar9 = iVar9 + -1) {
  *pbVar5 = 0;
  pbVar5 = pbVar5 + 1;
 }
 sub_FFF71742('\0',0,1,abStack_224,uVar10 & 0xffffff);
 sub_FFF7A1B8((char *)abStack_224,acStack_2a8);
 if (local_298 < (undefined *)0x400000) {
  piVar4 = (int *)0x2;
  local_258[0] = 2;
  pbVar5 = local_258;
  for (iVar9 = 0xb; pbVar5 = pbVar5 + 1, iVar9 != 0; iVar9 = iVar9 + -1) {
   *pbVar5 = *in_stack_00000014;
   in_stack_00000014 = in_stack_00000014 + 1;
  }
  puVar8 = auStack_24;
  for (iVar9 = 0x14; iVar9 != 0; iVar9 = iVar9 + -1) {
   *puVar8 = 0;
   puVar8 = puVar8 + 1;
  }
  piVar6 = (int *)sub_FFF76841(in_stack_0000000c,(byte *)0x0,(undefined *)0x0,local_258,auStack_24
                );
 }
 else {
  piVar4 = (int *)0x3;
  local_258[0] = 3;
  uVar10 = 0;
  while( true ) {
   uVar10 = uVar10 & 0xff;
   if (((&PTR_DAT_fff877ac)[uVar10 * 2] == (undefined *)0x0) ||
    (local_298 <= (&PTR_DAT_fff877ac)[uVar10 * 2])) break;
   uVar10 = uVar10 + 1;
  }
  local_24c = (uint)(byte)(&DAT_fff877b0)[uVar10 * 8];
  pbVar5 = local_258;
  local_240 = (uint)(byte)(&DAT_fff877b1)[uVar10 * 8];
  for (iVar9 = 0xb; pbVar5 = pbVar5 + 1, iVar9 != 0; iVar9 = iVar9 + -1) {
   *pbVar5 = *in_stack_00000014;
   in_stack_00000014 = in_stack_00000014 + 1;
  }
  puVar8 = auStack_24;
  for (iVar9 = 0x14; iVar9 != 0; iVar9 = iVar9 + -1) {
   *puVar8 = 0;
   puVar8 = puVar8 + 1;
  }
  uVar10 = 0;
  while( true ) {
   uVar10 = uVar10 & 0xff;
   if (((&PTR_DAT_fff877d4)[uVar10 * 2] == (undefined *)0x0) ||
    (local_298 <= (&PTR_DAT_fff877d4)[uVar10 * 2])) break;
   uVar10 = uVar10 + 1;
  }
  local_1c = (ushort)(byte)(&DAT_fff877d9)[uVar10 * 8];
  local_1a = (ushort)(byte)(&DAT_fff877d8)[uVar10 * 8];
  piVar6 = (int *)sub_FFF76584(in_stack_0000000c,local_258,auStack_24);
 }
 if ((piVar6 == piVar4) &&
  (piVar6 = (int *)sub_FFF7A680(in_stack_0000000c,0), piVar6 == (int *)0x0)) {
  if (!bVar1) {
   DAT_000017a4 = 1;
  }
 }
 else {
  cVar7 = sub_FFF79CED();
  DAT_000017a4 = -(uint)(cVar7 != '\0');
 }
 return piVar6;
}

/* @@ 0xFFF6104A sub_FFF6104A | 39B | ghidra | callers(0):  */
void sub_FFF6104A(void)
{
 char *pcVar1;
 char *in_stack_0000000c;
 char *in_stack_00000010;
 uint in_stack_00000014;
 char local_4 [4];
 builtin_strncpy(local_4,"fat",4);
 pcVar1 = sub_FFF78395(in_stack_0000000c,in_stack_00000010,local_4,in_stack_00000014 | 0x24);
 if (pcVar1 == (char *)0x0) {
  DAT_000017a4 = 1;
 }
 return;
}

/* @@ 0xFFF61071 sub_FFF61071 | 44B | ghidra | callers(0):  */
int * sub_FFF61071(void)
{
 int *piVar1;
 char *in_stack_0000000c;
 uint in_stack_00000010;
 if (DAT_000017a4 == 1) {
  piVar1 = sub_FFF78653(in_stack_0000000c,in_stack_00000010);
  if (piVar1 != (int *)0x0) {
   return piVar1;
  }
 }
 else if (DAT_000017a4 != -1) {
  return (int *)0x0;
 }
 DAT_000017a4 = 0;
 return (int *)0x0;
}

/* @@ 0xFFF6109D sub_FFF6109D | 17B | ghidra | callers(0):  */
int sub_FFF6109D(undefined4 param_1,undefined4 param_2,undefined4 param_3)
{
 undefined *puVar1;
 int in_stack_0000000c;
 undefined1 *in_stack_00000010;
 undefined4 *in_stack_00000014;
 puVar1 = sub_FFF79655(in_stack_0000000c,in_stack_00000010,param_3);
 *in_stack_00000014 = puVar1;
 return (uint)((int)puVar1 < 1) * (int)puVar1;
}

/* @@ 0xFFF610AE sub_FFF610AE | 488B | ghidra | callers(0):  | strings: usb0* */
undefined * sub_FFF610AE(void)
{
 undefined4 *puVar1;
 char cVar2;
 char *pcVar3;
 char *pcVar4;
 char *pcVar5;
 char *pcVar6;
 char *pcVar7;
 undefined *puVar8;
 undefined *puVar9;
 byte *pbVar10;
 char *pcVar11;
 byte *pbVar12;
 int iVar13;
 char *in_stack_0000000c;
 undefined4 *in_stack_00000010;
 undefined4 *in_stack_00000014;
 undefined4 *in_stack_00000018;
 char acStack_e0 [8];
 char acStack_d8 [80];
 uint local_88;
 uint local_84;
 int local_80;
 undefined4 local_7c;
 byte local_78 [52];
 byte abStack_44 [52];
 pcVar3 = acStack_e0;
 pcVar4 = acStack_e0;
 pcVar5 = acStack_e0;
 pcVar6 = acStack_e0;
 pcVar7 = acStack_e0;
 pcVar11 = "usb0*";
 for (iVar13 = 6; iVar13 != 0; iVar13 = iVar13 + -1) {
  *pcVar3 = *pcVar11;
  pcVar3 = pcVar3 + 1;
  pcVar11 = pcVar11 + 1;
 }
 *in_stack_00000010 = 0xffffffff;
 *in_stack_00000014 = 0xffffffff;
 *in_stack_00000018 = 0xffffffff;
 iVar13 = -1;
 pcVar3 = in_stack_0000000c;
 do {
  if (iVar13 == 0) break;
  cVar2 = *pcVar3;
  pcVar3 = pcVar3 + 1;
  *pcVar4 = cVar2;
  pcVar4 = pcVar4 + 1;
  iVar13 = iVar13 + -1;
 } while (cVar2 != '\0');
 iVar13 = -1;
 do {
  if (iVar13 == 0) break;
  cVar2 = *pcVar5;
  pcVar5 = pcVar5 + 1;
  iVar13 = iVar13 + -1;
 } while (cVar2 != '\0');
 cVar2 = acStack_e0[-3 - iVar13];
 if (cVar2 < 'a') {
  if (cVar2 == '*') goto LAB_fff6112d;
 }
 else if (cVar2 < 'p') {
  iVar13 = -1;
  do {
   if (iVar13 == 0) break;
   cVar2 = *pcVar6;
   pcVar6 = pcVar6 + 1;
   iVar13 = iVar13 + -1;
  } while (cVar2 != '\0');
  acStack_e0[-3 - iVar13] = '*';
  goto LAB_fff6112d;
 }
 iVar13 = -1;
 do {
  if (iVar13 == 0) break;
  cVar2 = *pcVar7;
  pcVar7 = pcVar7 + 1;
  iVar13 = iVar13 + -1;
 } while (cVar2 != '\0');
 pcVar3 = "*";
 pcVar7 = pcVar7 + -1;
 do {
  if (iVar13 == 0) break;
  cVar2 = *pcVar3;
  pcVar3 = pcVar3 + 1;
  *pcVar7 = cVar2;
  pcVar7 = pcVar7 + 1;
  iVar13 = iVar13 + -1;
 } while (cVar2 != '\0');
LAB_fff6112d:
 pcVar3 = acStack_d8;
 for (iVar13 = 0x50; iVar13 != 0; iVar13 = iVar13 + -1) {
  *pcVar3 = '\0';
  pcVar3 = pcVar3 + 1;
 }
 puVar8 = sub_FFF7A265(acStack_e0,acStack_d8);
 if (((((puVar8 == (undefined *)0x0) && (acStack_d8[1] != '\x01')) && (acStack_d8[1] != '\x04')) &&
   ((((acStack_d8[1] != '\x06' && (acStack_d8[1] != '\f')) &&
    ((acStack_d8[1] != '\v' && ((acStack_d8[1] != '\x0e' && (acStack_d8[1] != '\x1b')))))) &&
   (acStack_d8[1] != '\x1c')))) && (acStack_d8[1] != '\x1e')) {
  return &DAT_ffffb9e7;
 }
 puVar8 = sub_FFF77E01(in_stack_0000000c);
 if ((int)puVar8 < 0) {
  return puVar8;
 }
 puVar1 = (undefined4 *)(&PTR_PTR_fff87f24)[((int)puVar8 >> 8 & 0xffU) * 2];
 puVar9 = (undefined *)(*(code *)*puVar1)(puVar8,1,&local_7c,&local_80,&local_84,&local_88);
 if (puVar9 != (undefined *)0x0) {
  return puVar9;
 }
 (*(code *)puVar1[1])(local_7c,puVar8);
 if ((((int)local_88 < 9) || (0xf < (int)local_88)) || (local_84 == 0)) {
  return &DAT_ffffb9ea;
 }
 pbVar10 = local_78;
 for (iVar13 = 0x34; iVar13 != 0; iVar13 = iVar13 + -1) {
  *pbVar10 = 0;
  pbVar10 = pbVar10 + 1;
 }
 local_78[0] = 1;
 pbVar12 = local_78;
 pbVar10 = abStack_44;
 for (iVar13 = 0x34; iVar13 != 0; iVar13 = iVar13 + -1) {
  *pbVar10 = *pbVar12;
  pbVar10 = pbVar10 + 1;
  pbVar12 = pbVar12 + 1;
 }
 puVar8 = sub_FFF7644F(local_84,local_80,local_88,local_78,abStack_44);
 if (puVar8 == (undefined *)0x0) {
  *in_stack_00000010 = 1;
 }
 else {
  *in_stack_00000010 = 0;
 }
 pbVar10 = local_78;
 for (iVar13 = 0x34; iVar13 != 0; iVar13 = iVar13 + -1) {
  *pbVar10 = 0;
  pbVar10 = pbVar10 + 1;
 }
 local_78[0] = 2;
 pbVar12 = local_78;
 pbVar10 = abStack_44;
 for (iVar13 = 0x34; iVar13 != 0; iVar13 = iVar13 + -1) {
  *pbVar10 = *pbVar12;
  pbVar10 = pbVar10 + 1;
  pbVar12 = pbVar12 + 1;
 }
 puVar8 = sub_FFF7644F(local_84,local_80,local_88,local_78,abStack_44);
 if (puVar8 == (undefined *)0x0) {
  *in_stack_00000014 = 1;
 }
 else {
  *in_stack_00000014 = 0;
 }
 pbVar10 = local_78;
 for (iVar13 = 0x34; iVar13 != 0; iVar13 = iVar13 + -1) {
  *pbVar10 = 0;
  pbVar10 = pbVar10 + 1;
 }
 local_78[0] = 3;
 pbVar12 = local_78;
 pbVar10 = abStack_44;
 for (iVar13 = 0x34; iVar13 != 0; iVar13 = iVar13 + -1) {
  *pbVar10 = *pbVar12;
  pbVar10 = pbVar10 + 1;
  pbVar12 = pbVar12 + 1;
 }
 puVar8 = sub_FFF7644F(local_84,local_80,local_88,local_78,abStack_44);
 if (puVar8 == (undefined *)0x0) {
  *in_stack_00000018 = 1;
 }
 else {
  *in_stack_00000018 = 0;
 }
 return (undefined *)0x0;
}

/* @@ 0xFFF61296 sub_FFF61296 | 100B | ghidra | callers(0):  */
void sub_FFF61296(undefined4 param_1,undefined4 param_2,undefined4 param_3)
{
 int in_stack_0000000c;
 uint in_stack_00000010;
 sub_FFF7928F(in_stack_0000000c,in_stack_00000010,param_3);
 return;
}

/* @@ 0xFFF6129E sub_FFF6129E | 119B | ghidra | callers(26): sub_FFF61315, sub_FFF6133D, sub_FFF61365, sub_FFF6138D, sub_FFF613B5 */
uint sub_FFF6129E(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4,
        uint param_5)
{
 uint uVar1;
 uint uVar2;
 int iVar3;
 uint uVar4;
 uint *puVar5;
 uint uStack00000008;
 uVar1 = param_5;
 iVar3 = DAT_000017a0 + 0x100;
 uVar2 = DAT_000017a0 | param_5;
 DAT_000017a0 = iVar3;
 if (0x7fffff00 < iVar3) {
  DAT_000017a0 = 0x100;
 }
 uStack00000008 = uVar2;
 sub_FFF0068C(4);
 uVar4 = 0;
 puVar5 = &param_5;
 do {
  iVar3 = sub_FFF5F8CD(*(undefined1 *)puVar5);
  if (iVar3 == 0) {
   sub_FFF00650(4);
   return 2;
  }
  uVar4 = uVar4 + 1;
  puVar5 = (uint *)((int)puVar5 + 1);
 } while (uVar4 < 0x30);
 sub_FFF0065F(1,uVar1);
 sub_FFF00650(4);
 return uVar2;
}

/* @@ 0xFFF61315 sub_FFF61315 | 40B | ghidra | callers(1): sub_FFF5E2BC */
uint sub_FFF61315(undefined4 param_1,undefined4 param_2,undefined4 param_3)
{
 undefined1 *puVar1;
 uint uVar2;
 undefined4 *puVar3;
 int iVar4;
 undefined4 in_R4;
 undefined1 auStackY_e0 [128];
 uint in_stack_ffffffa0;
 undefined4 local_30;
 undefined4 local_2c;
 undefined4 local_28;
 undefined4 local_24;
 undefined4 local_20;
 undefined4 local_1c;
 undefined4 local_18;
 undefined4 local_14;
 local_30 = 1;
 local_2c = 0;
 local_28 = param_1;
 local_24 = param_2;
 local_20 = param_3;
 local_1c = 0;
 local_18 = 0;
 local_14 = 0;
 puVar1 = auStackY_e0 + 0x80;
 puVar3 = &local_30;
 for (iVar4 = 0x30; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = *(undefined1 *)puVar3;
  puVar1 = puVar1 + 1;
  puVar3 = (undefined4 *)((int)puVar3 + 1);
 }
 uVar2 = sub_FFF6129E(puVar1,puVar3,0,in_R4,in_stack_ffffffa0);
 return uVar2;
}

/* @@ 0xFFF6133D sub_FFF6133D | 40B | ghidra | callers(1): sub_FFF5E95A */
uint sub_FFF6133D(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)
{
 undefined1 *puVar1;
 uint uVar2;
 undefined4 *puVar3;
 int iVar4;
 undefined1 auStackY_e0 [128];
 uint in_stack_ffffffa0;
 undefined4 local_30;
 undefined4 local_2c;
 undefined4 local_28;
 undefined4 local_24;
 undefined4 local_20;
 undefined4 local_1c;
 undefined4 local_18;
 undefined4 local_14;
 local_30 = 2;
 local_2c = 0;
 local_28 = param_1;
 local_24 = param_2;
 local_20 = 0;
 local_1c = 0;
 local_18 = 0;
 local_14 = 0;
 puVar1 = auStackY_e0 + 0x80;
 puVar3 = &local_30;
 for (iVar4 = 0x30; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = *(undefined1 *)puVar3;
  puVar1 = puVar1 + 1;
  puVar3 = (undefined4 *)((int)puVar3 + 1);
 }
 uVar2 = sub_FFF6129E(puVar1,puVar3,0,param_4,in_stack_ffffffa0);
 return uVar2;
}

/* @@ 0xFFF61365 sub_FFF61365 | 40B | ghidra | callers(0):  */
void sub_FFF61365(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)
{
 undefined1 *puVar1;
 undefined4 *puVar2;
 int iVar3;
 undefined1 auStackY_e0 [128];
 uint in_stack_ffffffa0;
 undefined4 local_30;
 undefined4 local_2c;
 undefined4 local_28;
 undefined4 local_24;
 undefined4 local_20;
 undefined4 local_1c;
 undefined4 local_18;
 undefined4 local_14;
 local_30 = 3;
 local_2c = 0;
 local_28 = param_1;
 local_24 = param_2;
 local_20 = 0;
 local_1c = 0;
 local_18 = 0;
 local_14 = 0;
 puVar1 = auStackY_e0 + 0x80;
 puVar2 = &local_30;
 for (iVar3 = 0x30; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *(undefined1 *)puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = (undefined4 *)((int)puVar2 + 1);
 }
 sub_FFF6129E(puVar1,puVar2,0,param_4,in_stack_ffffffa0);
 return;
}

/* @@ 0xFFF6138D sub_FFF6138D | 40B | ghidra | callers(0):  */
void sub_FFF6138D(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)
{
 undefined1 *puVar1;
 undefined4 *puVar2;
 int iVar3;
 undefined1 auStackY_e0 [128];
 uint in_stack_ffffffa0;
 undefined4 local_30;
 undefined4 local_2c;
 undefined4 local_28;
 undefined4 local_24;
 undefined4 local_20;
 undefined4 local_1c;
 undefined4 local_18;
 undefined4 local_14;
 local_30 = 4;
 local_2c = 0;
 local_28 = param_1;
 local_24 = param_2;
 local_20 = 0;
 local_1c = 0;
 local_18 = 0;
 local_14 = 0;
 puVar1 = auStackY_e0 + 0x80;
 puVar2 = &local_30;
 for (iVar3 = 0x30; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *(undefined1 *)puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = (undefined4 *)((int)puVar2 + 1);
 }
 sub_FFF6129E(puVar1,puVar2,0,param_4,in_stack_ffffffa0);
 return;
}

/* @@ 0xFFF613B5 sub_FFF613B5 | 40B | ghidra | callers(1): sub_FFF5E95A */
uint sub_FFF613B5(undefined4 param_1,undefined4 param_2)
{
 undefined1 *puVar1;
 uint uVar2;
 undefined4 *puVar3;
 int iVar4;
 undefined4 in_R4;
 undefined1 auStackY_e0 [128];
 uint in_stack_ffffffa0;
 undefined4 local_30;
 undefined4 local_2c;
 undefined4 local_28;
 undefined4 local_24;
 undefined4 local_20;
 undefined4 local_1c;
 undefined4 local_18;
 undefined4 local_14;
 local_30 = 5;
 local_2c = 0;
 local_28 = param_1;
 local_24 = param_2;
 local_20 = 0;
 local_1c = 0;
 local_18 = 0;
 local_14 = 0;
 puVar1 = auStackY_e0 + 0x80;
 puVar3 = &local_30;
 for (iVar4 = 0x30; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = *(undefined1 *)puVar3;
  puVar1 = puVar1 + 1;
  puVar3 = (undefined4 *)((int)puVar3 + 1);
 }
 uVar2 = sub_FFF6129E(puVar1,puVar3,0,in_R4,in_stack_ffffffa0);
 return uVar2;
}

/* @@ 0xFFF613DD sub_FFF613DD | 40B | ghidra | callers(16): sub_FFF5D0F8, sub_FFF5D22B, sub_FFF5D47F, sub_FFF5D642, sub_FFF5D742 */
uint sub_FFF613DD(undefined4 param_1,undefined4 param_2,undefined4 param_3)
{
 undefined1 *puVar1;
 uint uVar2;
 undefined4 *puVar3;
 int iVar4;
 undefined4 in_R4;
 undefined1 auStackY_e0 [128];
 uint in_stack_ffffffa0;
 undefined4 local_30;
 undefined4 local_2c;
 undefined4 local_28;
 undefined4 local_24;
 undefined4 local_20;
 undefined4 local_1c;
 undefined4 local_18;
 undefined4 local_14;
 local_30 = 6;
 local_2c = 0;
 local_28 = param_1;
 local_24 = param_2;
 local_20 = param_3;
 local_1c = 0;
 local_18 = 0;
 local_14 = 0;
 puVar1 = auStackY_e0 + 0x80;
 puVar3 = &local_30;
 for (iVar4 = 0x30; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = *(undefined1 *)puVar3;
  puVar1 = puVar1 + 1;
  puVar3 = (undefined4 *)((int)puVar3 + 1);
 }
 uVar2 = sub_FFF6129E(puVar1,puVar3,0,in_R4,in_stack_ffffffa0);
 return uVar2;
}

/* @@ 0xFFF61405 sub_FFF61405 | 40B | ghidra | callers(15): sub_FFF5D0F8, sub_FFF5D5D6, sub_FFF5D642, sub_FFF5D742, sub_FFF5D853 */
uint sub_FFF61405(undefined4 param_1)
{
 undefined1 *puVar1;
 uint uVar2;
 undefined4 *puVar3;
 int iVar4;
 undefined4 in_R4;
 undefined1 auStackY_e0 [128];
 uint in_stack_ffffffa0;
 undefined4 local_30;
 undefined4 local_2c;
 undefined4 local_28;
 undefined4 local_24;
 undefined4 local_20;
 undefined4 local_1c;
 undefined4 local_18;
 undefined4 local_14;
 local_30 = 7;
 local_2c = 0;
 local_28 = param_1;
 local_24 = 0;
 local_20 = 0;
 local_1c = 0;
 local_18 = 0;
 local_14 = 0;
 puVar1 = auStackY_e0 + 0x80;
 puVar3 = &local_30;
 for (iVar4 = 0x30; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = *(undefined1 *)puVar3;
  puVar1 = puVar1 + 1;
  puVar3 = (undefined4 *)((int)puVar3 + 1);
 }
 uVar2 = sub_FFF6129E(puVar1,puVar3,0,in_R4,in_stack_ffffffa0);
 return uVar2;
}

/* @@ 0xFFF6142D sub_FFF6142D | 73B | ghidra | callers(6): sub_FFF5EC97, sub_FFF5F01A, sub_FFF5F1C9, sub_FFF63319, sub_FFF634B1 */
uint sub_FFF6142D(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4,
        uint param_5,undefined4 param_6,undefined4 param_7,undefined4 param_8)
{
 undefined1 *puVar1;
 uint uVar2;
 undefined4 *puVar3;
 int iVar4;
 undefined1 auStackY_e0 [128];
 uint in_stack_ffffffa0;
 undefined4 local_30;
 undefined4 local_2c;
 undefined4 local_28;
 undefined4 local_24;
 undefined4 local_20;
 uint local_1c;
 undefined4 local_18;
 char local_14;
 undefined4 local_10;
 undefined4 local_c;
 undefined4 local_8;
 undefined4 local_4;
 local_30 = 8;
 local_2c = 0;
 local_28 = param_1;
 local_24 = param_2;
 local_20 = param_3;
 local_1c = param_5 >> 0x18;
 local_18 = param_4;
 local_14 = param_5._1_1_;
 local_10 = 0;
 if (param_5._1_1_ != '\0') {
  local_10 = 0x7000000;
 }
 local_c = param_6;
 local_8 = param_7;
 local_4 = param_8;
 puVar1 = auStackY_e0 + 0x80;
 puVar3 = &local_30;
 for (iVar4 = 0x30; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = *(undefined1 *)puVar3;
  puVar1 = puVar1 + 1;
  puVar3 = (undefined4 *)((int)puVar3 + 1);
 }
 uVar2 = sub_FFF6129E(puVar1,puVar3,0,param_4,in_stack_ffffffa0);
 return uVar2;
}

/* @@ 0xFFF61476 sub_FFF61476 | 40B | ghidra | callers(10): sub_FFF5D22B, sub_FFF5D47F, sub_FFF5D642, sub_FFF5D742, sub_FFF5D853 */
uint sub_FFF61476(undefined4 param_1,undefined4 param_2)
{
 undefined1 *puVar1;
 uint uVar2;
 undefined4 *puVar3;
 int iVar4;
 undefined4 in_R4;
 undefined1 auStackY_e0 [128];
 uint in_stack_ffffffa0;
 undefined4 local_30;
 undefined4 local_2c;
 undefined4 local_28;
 undefined4 local_24;
 undefined4 local_20;
 undefined4 local_1c;
 undefined4 local_18;
 undefined4 local_14;
 local_30 = 9;
 local_2c = 0;
 local_28 = param_1;
 local_24 = param_2;
 local_20 = 0;
 local_1c = 0;
 local_18 = 0;
 local_14 = 0;
 puVar1 = auStackY_e0 + 0x80;
 puVar3 = &local_30;
 for (iVar4 = 0x30; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = *(undefined1 *)puVar3;
  puVar1 = puVar1 + 1;
  puVar3 = (undefined4 *)((int)puVar3 + 1);
 }
 uVar2 = sub_FFF6129E(puVar1,puVar3,0,in_R4,in_stack_ffffffa0);
 return uVar2;
}

/* @@ 0xFFF6149E sub_FFF6149E | 40B | ghidra | callers(4): sub_FFF5D22B, sub_FFF5D5D6, sub_FFF5DFAA, sub_FFF5E035 */
uint sub_FFF6149E(undefined4 param_1,undefined4 param_2)
{
 undefined1 *puVar1;
 uint uVar2;
 undefined4 *puVar3;
 int iVar4;
 undefined4 in_R4;
 undefined1 auStackY_e0 [128];
 uint in_stack_ffffffa0;
 undefined4 local_30;
 undefined4 local_2c;
 undefined4 local_28;
 undefined4 local_24;
 undefined4 local_20;
 undefined4 local_1c;
 undefined4 local_18;
 undefined4 local_14;
 local_30 = 10;
 local_2c = 0;
 local_28 = param_1;
 local_24 = param_2;
 local_20 = 0;
 local_1c = 0;
 local_18 = 0;
 local_14 = 0;
 puVar1 = auStackY_e0 + 0x80;
 puVar3 = &local_30;
 for (iVar4 = 0x30; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = *(undefined1 *)puVar3;
  puVar1 = puVar1 + 1;
  puVar3 = (undefined4 *)((int)puVar3 + 1);
 }
 uVar2 = sub_FFF6129E(puVar1,puVar3,0,in_R4,in_stack_ffffffa0);
 return uVar2;
}

/* @@ 0xFFF614C6 sub_FFF614C6 | 40B | ghidra | callers(3): sub_FFF5F562, sub_FFF62DB2, sub_FFF6DE3F */
uint sub_FFF614C6(undefined4 param_1,undefined4 param_2,undefined4 param_3)
{
 undefined1 *puVar1;
 uint uVar2;
 undefined4 *puVar3;
 int iVar4;
 undefined4 in_R4;
 undefined1 auStackY_e0 [128];
 uint in_stack_ffffffa0;
 undefined4 local_30;
 undefined4 local_2c;
 undefined4 local_28;
 undefined4 local_24;
 undefined4 local_20;
 undefined4 local_1c;
 undefined4 local_18;
 undefined4 local_14;
 local_30 = 0xb;
 local_2c = 0;
 local_28 = param_1;
 local_24 = param_2;
 local_20 = param_3;
 local_1c = 0;
 local_18 = 0;
 local_14 = 0;
 puVar1 = auStackY_e0 + 0x80;
 puVar3 = &local_30;
 for (iVar4 = 0x30; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = *(undefined1 *)puVar3;
  puVar1 = puVar1 + 1;
  puVar3 = (undefined4 *)((int)puVar3 + 1);
 }
 uVar2 = sub_FFF6129E(puVar1,puVar3,0,in_R4,in_stack_ffffffa0);
 return uVar2;
}

/* @@ 0xFFF614EE sub_FFF614EE | 40B | ghidra | callers(1): sub_FFF5EED2 */
uint sub_FFF614EE(undefined4 param_1,undefined4 param_2)
{
 undefined1 *puVar1;
 uint uVar2;
 undefined4 *puVar3;
 int iVar4;
 undefined4 in_R4;
 undefined1 auStackY_e0 [128];
 uint in_stack_ffffffa0;
 undefined4 local_30;
 undefined4 local_2c;
 undefined4 local_28;
 undefined4 local_24;
 undefined4 local_20;
 undefined4 local_1c;
 undefined4 local_18;
 undefined4 local_14;
 local_30 = 0xc;
 local_2c = 0;
 local_28 = param_1;
 local_24 = param_2;
 local_20 = 0;
 local_1c = 0;
 local_18 = 0;
 local_14 = 0;
 puVar1 = auStackY_e0 + 0x80;
 puVar3 = &local_30;
 for (iVar4 = 0x30; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = *(undefined1 *)puVar3;
  puVar1 = puVar1 + 1;
  puVar3 = (undefined4 *)((int)puVar3 + 1);
 }
 uVar2 = sub_FFF6129E(puVar1,puVar3,0,in_R4,in_stack_ffffffa0);
 return uVar2;
}

/* @@ 0xFFF61516 sub_FFF61516 | 40B | ghidra | callers(0):  */
void sub_FFF61516(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)
{
 undefined1 *puVar1;
 undefined4 *puVar2;
 int iVar3;
 undefined1 auStackY_e0 [128];
 uint in_stack_ffffffa0;
 undefined4 local_30;
 undefined4 local_2c;
 undefined4 local_28;
 undefined4 local_24;
 undefined4 local_20;
 undefined4 local_1c;
 undefined4 local_18;
 undefined4 local_14;
 local_30 = 0xd;
 local_2c = 0;
 local_28 = param_1;
 local_24 = param_2;
 local_20 = 0;
 local_1c = 0;
 local_18 = 0;
 local_14 = 0;
 puVar1 = auStackY_e0 + 0x80;
 puVar2 = &local_30;
 for (iVar3 = 0x30; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *(undefined1 *)puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = (undefined4 *)((int)puVar2 + 1);
 }
 sub_FFF6129E(puVar1,puVar2,0,param_4,in_stack_ffffffa0);
 return;
}

/* @@ 0xFFF6153E sub_FFF6153E | 40B | ghidra | callers(1): sub_FFF5F525 */
uint sub_FFF6153E(undefined4 param_1,undefined4 param_2)
{
 undefined1 *puVar1;
 uint uVar2;
 undefined4 *puVar3;
 int iVar4;
 undefined4 in_R4;
 undefined1 auStackY_e0 [128];
 uint in_stack_ffffffa0;
 undefined4 local_30;
 undefined4 local_2c;
 undefined4 local_28;
 undefined4 local_24;
 undefined4 local_20;
 undefined4 local_1c;
 undefined4 local_18;
 undefined4 local_14;
 local_30 = 0xe;
 local_2c = 0;
 local_28 = param_1;
 local_24 = param_2;
 local_20 = 0;
 local_1c = 0;
 local_18 = 0;
 local_14 = 0;
 puVar1 = auStackY_e0 + 0x80;
 puVar3 = &local_30;
 for (iVar4 = 0x30; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = *(undefined1 *)puVar3;
  puVar1 = puVar1 + 1;
  puVar3 = (undefined4 *)((int)puVar3 + 1);
 }
 uVar2 = sub_FFF6129E(puVar1,puVar3,0,in_R4,in_stack_ffffffa0);
 return uVar2;
}

/* @@ 0xFFF61566 sub_FFF61566 | 40B | ghidra | callers(9): sub_FFF5D118, sub_FFF5D14A, sub_FFF5E7DB, sub_FFF5F58E, sub_FFF62DB2 */
uint sub_FFF61566(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)
{
 undefined1 *puVar1;
 uint uVar2;
 undefined4 *puVar3;
 int iVar4;
 undefined1 auStackY_e0 [128];
 uint in_stack_ffffffa0;
 undefined4 local_30;
 undefined4 local_2c;
 undefined4 local_28;
 undefined4 local_24;
 undefined4 local_20;
 undefined4 local_1c;
 undefined4 local_18;
 undefined4 local_14;
 local_30 = 0xf;
 local_2c = 0;
 local_28 = param_1;
 local_24 = param_2;
 local_20 = param_3;
 local_1c = param_4;
 local_18 = 0;
 local_14 = 0;
 puVar1 = auStackY_e0 + 0x80;
 puVar3 = &local_30;
 for (iVar4 = 0x30; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = *(undefined1 *)puVar3;
  puVar1 = puVar1 + 1;
  puVar3 = (undefined4 *)((int)puVar3 + 1);
 }
 uVar2 = sub_FFF6129E(puVar1,puVar3,0,param_4,in_stack_ffffffa0);
 return uVar2;
}

/* @@ 0xFFF6158E sub_FFF6158E | 40B | ghidra | callers(7): sub_FFF5D118, sub_FFF5D14A, sub_FFF5E7DB, sub_FFF5F61A, sub_FFF62870 */
uint sub_FFF6158E(undefined4 param_1,undefined4 param_2)
{
 undefined1 *puVar1;
 uint uVar2;
 undefined4 *puVar3;
 int iVar4;
 undefined4 in_R4;
 undefined1 auStackY_e0 [128];
 uint in_stack_ffffffa0;
 undefined4 local_30;
 undefined4 local_2c;
 undefined4 local_28;
 undefined4 local_24;
 undefined4 local_20;
 undefined4 local_1c;
 undefined4 local_18;
 undefined4 local_14;
 local_30 = 0x10;
 local_2c = 0;
 local_28 = param_1;
 local_24 = param_2;
 local_20 = 0;
 local_1c = 0;
 local_18 = 0;
 local_14 = 0;
 puVar1 = auStackY_e0 + 0x80;
 puVar3 = &local_30;
 for (iVar4 = 0x30; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = *(undefined1 *)puVar3;
  puVar1 = puVar1 + 1;
  puVar3 = (undefined4 *)((int)puVar3 + 1);
 }
 uVar2 = sub_FFF6129E(puVar1,puVar3,0,in_R4,in_stack_ffffffa0);
 return uVar2;
}

/* @@ 0xFFF615B6 sub_FFF615B6 | 40B | ghidra | callers(3): sub_FFF5F5F1, sub_FFF643B8, sub_FFF643E3 */
uint sub_FFF615B6(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)
{
 undefined1 *puVar1;
 uint uVar2;
 undefined4 *puVar3;
 int iVar4;
 undefined1 auStackY_e0 [128];
 uint in_stack_ffffffa0;
 undefined4 local_30;
 undefined4 local_2c;
 undefined4 local_28;
 undefined4 local_24;
 undefined4 local_20;
 undefined4 local_1c;
 undefined4 local_18;
 undefined4 local_14;
 local_30 = 0x11;
 local_2c = 0;
 local_28 = param_1;
 local_24 = param_2;
 local_20 = param_3;
 local_1c = param_4;
 local_18 = 0;
 local_14 = 0;
 puVar1 = auStackY_e0 + 0x80;
 puVar3 = &local_30;
 for (iVar4 = 0x30; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = *(undefined1 *)puVar3;
  puVar1 = puVar1 + 1;
  puVar3 = (undefined4 *)((int)puVar3 + 1);
 }
 uVar2 = sub_FFF6129E(puVar1,puVar3,0,param_4,in_stack_ffffffa0);
 return uVar2;
}

/* @@ 0xFFF615DE sub_FFF615DE | 40B | ghidra | callers(5): sub_FFF5F5C8, sub_FFF62F32, sub_FFF62F42, sub_FFF62F5B, sub_FFF6DE67 */
uint sub_FFF615DE(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)
{
 undefined1 *puVar1;
 uint uVar2;
 undefined4 *puVar3;
 int iVar4;
 undefined1 auStackY_e0 [128];
 uint in_stack_ffffffa0;
 undefined4 local_30;
 undefined4 local_2c;
 undefined4 local_28;
 undefined4 local_24;
 undefined4 local_20;
 undefined4 local_1c;
 undefined4 local_18;
 undefined4 local_14;
 local_30 = 0x12;
 local_2c = 0;
 local_28 = param_1;
 local_24 = param_2;
 local_20 = param_3;
 local_1c = param_4;
 local_18 = 0;
 local_14 = 0;
 puVar1 = auStackY_e0 + 0x80;
 puVar3 = &local_30;
 for (iVar4 = 0x30; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = *(undefined1 *)puVar3;
  puVar1 = puVar1 + 1;
  puVar3 = (undefined4 *)((int)puVar3 + 1);
 }
 uVar2 = sub_FFF6129E(puVar1,puVar3,0,param_4,in_stack_ffffffa0);
 return uVar2;
}

