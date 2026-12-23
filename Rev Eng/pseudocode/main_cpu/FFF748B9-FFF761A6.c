/* @@ 0xFFF748B9 sub_FFF748B9 | 295B | ghidra | callers(2): sub_FFF74BA4, sub_FFF75337 */
undefined *
sub_FFF748B9(int param_1,uint param_2,int param_3,int param_4,undefined *param_5,undefined4 *param_6
      ,int *param_7)
{
 int *piVar1;
 int iVar2;
 undefined *puVar3;
 int iVar4;
 uint uVar5;
 int iVar6;
 undefined *puVar7;
 uint local_40 [4];
 undefined4 local_30;
 int local_2c;
 uint *local_28;
 int *local_24;
 piVar1 = *(int **)(param_1 + 0x34);
 iVar2 = piVar1[0x1e];
 local_2c = param_4;
 sub_FFF7A5B1((int *)(param_1 + 0x1c));
 local_28 = local_40;
 *(undefined4 *)(param_1 + 0x20) = *(undefined4 *)(param_1 + 0x1c);
 puVar7 = (undefined *)0x0;
 *(ushort *)(param_1 + 2) = *(ushort *)(param_1 + 2) | 6;
 local_40[1] = 0;
 local_24 = (int *)(param_1 + 0x1c);
 while( true ) {
  if (local_2c <= (int)puVar7) {
   *param_7 = (int)puVar7;
   return puVar7;
  }
  uVar5 = param_2 >> (*(uint *)(iVar2 + 0x78) & 0x1f);
  puVar3 = sub_FFF72771(param_1,uVar5,local_28);
  if ((int)puVar3 < 0) goto LAB_fff749ce;
  if (local_40[0] == 0xffffffff) {
   puVar3 = sub_FFF74874(param_1,uVar5,(int *)(local_40 + 1),(int *)local_28);
  }
  else {
   puVar3 = sub_FFF77924(piVar1,local_40[0],2,*(int *)(iVar2 + 0x88),(int *)(local_40 + 1));
  }
  if ((int)puVar3 < 1) break;
  uVar5 = *(int *)(iVar2 + 0x88) - 1U & param_2;
  iVar4 = (int)puVar3 - uVar5;
  if (iVar4 < 1) {
   puVar3 = &DAT_ffffb9fd;
   goto LAB_fff74988;
  }
  iVar6 = local_2c - (int)puVar7;
  iVar6 = (uint)(iVar4 < iVar6) * iVar4 + (uint)(iVar4 >= iVar6) * iVar6;
  sub_FFF77385((int *)(local_40 + 1));
  iVar4 = (*(code *)param_5)(local_40[2] + uVar5,param_3,iVar6);
  sub_FFF773A0((int *)(local_40 + 1),0x400);
  if (iVar4 != iVar6) {
   puVar3 = &DAT_ffffb9ff;
   goto LAB_fff74988;
  }
  param_2 = param_2 + iVar6;
  sub_FFF7A5B1(local_24);
  *(undefined4 *)(param_1 + 0x20) = *(undefined4 *)(param_1 + 0x1c);
  *(ushort *)(param_1 + 2) = *(ushort *)(param_1 + 2) | 6;
  *param_6 = local_30;
  sub_FFF7736E(local_40 + 1,0);
  puVar3 = sub_FFF72066((int *)(local_40 + 1));
  puVar7 = puVar7 + iVar6;
  param_3 = param_3 + iVar6;
  if ((int)puVar3 < 0) {
LAB_fff749ce:
   *param_7 = (int)puVar7;
   return puVar3;
  }
 }
 if (puVar3 == (undefined *)0x0) {
  puVar3 = &DAT_ffffb9ef;
 }
LAB_fff74988:
 sub_FFF7736E(local_40 + 1,1);
 sub_FFF72066((int *)(local_40 + 1));
 goto LAB_fff749ce;
}

/* @@ 0xFFF749E0 sub_FFF749E0 | 11B | ghidra | callers(0):  */
int sub_FFF749E0(undefined1 *param_1,undefined1 *param_2,int param_3)
{
 int iVar1;
 for (iVar1 = param_3; iVar1 != 0; iVar1 = iVar1 + -1) {
  *param_1 = *param_2;
  param_1 = param_1 + 1;
  param_2 = param_2 + 1;
 }
 return param_3;
}

/* @@ 0xFFF749EB sub_FFF749EB | 177B | ghidra | callers(2): sub_FFF74A9C, sub_FFF74BA4 */
void sub_FFF749EB(byte *param_1,byte *param_2,undefined4 param_3,byte param_4,int param_5,
        int param_6,int param_7,undefined4 param_8,int param_9)
{
 byte bVar1;
 byte *pbVar2;
 int iVar3;
 param_1[0x1a] = (byte)param_3;
 param_1[0x1b] = (byte)((uint)param_3 >> 8);
 param_1[0x14] = (byte)((uint)param_3 >> 0x10);
 param_1[0x15] = (byte)((uint)param_3 >> 0x18);
 param_1[0x1c] = (byte)param_8;
 param_1[0x1d] = (byte)((uint)param_8 >> 8);
 param_1[0x1e] = (byte)((uint)param_8 >> 0x10);
 param_1[0x1f] = (byte)((uint)param_8 >> 0x18);
 pbVar2 = param_1;
 for (iVar3 = 0xb; iVar3 != 0; iVar3 = iVar3 + -1) {
  *pbVar2 = 0x20;
  pbVar2 = pbVar2 + 1;
 }
 if (*param_2 == 0x2e) {
  iVar3 = -1;
  pbVar2 = param_2;
  do {
   if (iVar3 == 0) break;
   bVar1 = *pbVar2;
   pbVar2 = pbVar2 + 1;
   iVar3 = iVar3 + -1;
  } while (bVar1 != 0);
  pbVar2 = param_1;
  for (iVar3 = -2 - iVar3; iVar3 != 0; iVar3 = iVar3 + -1) {
   *pbVar2 = *param_2;
   pbVar2 = pbVar2 + 1;
   param_2 = param_2 + 1;
  }
 }
 else {
  iVar3 = sub_FFF73D6D(param_1,param_2,8,0x2e);
  if (param_2[iVar3] == 0x2e) {
   sub_FFF73D6D(param_1 + 8,param_2 + iVar3 + 1,3,0);
  }
 }
 sub_FFF71FD9(param_1 + 0x10,param_1 + 0xe,(char *)(param_1 + 0xd),param_5,param_9);
 sub_FFF71FD9(param_1 + 0x18,param_1 + 0x16,(char *)0x0,param_6,0);
 sub_FFF71FD9(param_1 + 0x12,(byte *)0x0,(char *)0x0,param_7,param_9);
 param_1[0xb] = param_4;
 param_1[0xc] = 0;
 return;
}

/* @@ 0xFFF74A9C sub_FFF74A9C | 141B | ghidra | callers(1): sub_FFF74BA4 */
undefined * sub_FFF74A9C(int param_1,int param_2,int param_3,byte param_4)
{
 int *piVar1;
 undefined *puVar2;
 undefined4 uVar3;
 int iStack_2c;
 int iStack_28;
 byte *local_24;
 piVar1 = *(int **)(param_1 + 0x34);
 puVar2 = sub_FFF747FB(piVar1,param_2,&iStack_28,&iStack_2c);
 if (-1 < (int)puVar2) {
  sub_FFF77385(&iStack_28);
  sub_FFF749EB(local_24,&DAT_fff9f7db,param_2,param_4,param_3,param_3,param_3,0,(int)piVar1);
  if ((*(ushort *)(param_1 + 2) & 0x10) == 0) {
   uVar3 = *(undefined4 *)(param_1 + 0x10);
  }
  else {
   uVar3 = 0;
  }
  sub_FFF749EB(local_24 + 0x20,&DAT_fff9f7d8,uVar3,(byte)*(undefined4 *)(param_1 + 0x24),param_3,
        param_3,param_3,0,(int)piVar1);
  sub_FFF773A0(&iStack_28,0x400);
  sub_FFF7736E(&iStack_28,0);
  puVar2 = sub_FFF72066(&iStack_28);
 }
 return puVar2;
}

/* @@ 0xFFF74B29 sub_FFF74B29 | 123B | ghidra | callers(1): sub_FFF74BA4 */
undefined * sub_FFF74B29(int *param_1,int param_2,undefined4 param_3)
{
 char cVar1;
 char cVar2;
 undefined *puVar3;
 char *pcVar4;
 int iVar5;
 char *pcVar6;
 char cVar7;
 int local_18;
 int local_14;
 local_18 = 0;
 puVar3 = sub_FFF720B5(param_1,(param_2 + -2 << (*(uint *)(param_1[0x1e] + 0x80) & 0x1f)) +
                *(int *)(param_1[0x1e] + 0x90),2,&local_18);
 if (puVar3 == (undefined *)0x0) {
  pcVar6 = (char *)(local_14 + 0x20);
  cVar7 = pcVar6 == (char *)0x0;
  sub_FFF77385(&local_18);
  pcVar4 = "..";
  iVar5 = 2;
  while (iVar5 != 0) {
   cVar1 = *pcVar6;
   cVar2 = *pcVar4;
   pcVar6 = pcVar6 + 1;
   pcVar4 = pcVar4 + 1;
   iVar5 = iVar5 + -1;
   cVar7 = cVar1 == cVar2;
   if ((cVar1 != cVar2) || (cVar1 == '\0')) break;
  }
  if ((cVar7 == '\0') || (*(char *)(local_14 + 0x22) != ' ')) {
   sub_FFF773A0(&local_18,0);
   sub_FFF72066(&local_18);
   return &DAT_ffffb9fd;
  }
  *(char *)(local_14 + 0x3a) = (char)param_3;
  *(char *)(local_14 + 0x3b) = (char)((uint)param_3 >> 8);
  *(char *)(local_14 + 0x34) = (char)((uint)param_3 >> 0x10);
  *(char *)(local_14 + 0x35) = (char)((uint)param_3 >> 0x18);
  sub_FFF773A0(&local_18,0x400);
  puVar3 = sub_FFF72066(&local_18);
 }
 return puVar3;
}

/* @@ 0xFFF74BA4 sub_FFF74BA4 | 784B | ghidra | callers(1): sub_FFF74EB4 */
undefined *
sub_FFF74BA4(int param_1,uint param_2,undefined *param_3,uint param_4,int param_5,uint param_6,
      uint param_7,byte *param_8,byte *param_9,int *param_10)
{
 char *pcVar1;
 undefined *puVar2;
 int iVar3;
 byte *pbVar4;
 undefined *puVar5;
 byte *pbVar6;
 byte *pbVar7;
 uint uVar8;
 int iVar9;
 undefined4 *puVar10;
 undefined4 uVar11;
 int iVar12;
 byte *pbVar13;
 int iVar14;
 byte bVar15;
 int local_1d0;
 byte abStack_1cc [352];
 byte abStack_6c [22];
 undefined4 local_56;
 int local_50;
 undefined4 local_4c;
 uint local_48;
 int local_44;
 undefined *local_40;
 uint local_3c;
 int *local_38;
 int local_34;
 int local_30;
 byte *local_2c;
 uint local_28;
 undefined4 local_24;
 bVar15 = 0;
 local_38 = *(int **)(param_1 + 0x34);
 local_50 = 0;
 iVar9 = *param_10;
 *param_10 = 0;
 local_44 = param_1;
 local_40 = param_3;
 local_3c = param_4;
 if (iVar9 == 0) {
  sub_FFF7A5B1(&local_1d0);
  local_30 = local_1d0;
  local_34 = local_1d0;
  uVar11 = 0;
  if ((param_5 == 2) &&
   (puVar5 = (undefined *)sub_FFF74A9C(local_44,local_3c,local_1d0,(byte)param_7),
   (int)puVar5 < 0)) goto LAB_fff74e65;
 }
 else {
  local_1d0 = *(int *)(iVar9 + 0x18);
  local_34 = *(int *)(iVar9 + 0x1c);
  local_30 = *(int *)(iVar9 + 0x20);
  uVar11 = *(undefined4 *)(iVar9 + 0x14);
 }
 pbVar6 = abStack_1cc + (((uint)local_40 >> 5) - 1) * 0x20;
 local_28 = local_3c & 0x80000000;
 if (local_28 == 0) {
  uVar8 = local_3c;
 }
 else {
  uVar8 = 0;
 }
 local_2c = pbVar6;
 sub_FFF749EB(pbVar6,param_8,uVar8,(byte)param_7,local_1d0,local_34,local_30,uVar11,(int)local_38);
 local_24 = sub_FFF73E6E(pbVar6);
 while (puVar2 = local_40, pbVar13 = pbVar6 + -0x20, abStack_1cc <= pbVar13) {
  pbVar4 = abStack_6c;
  iVar12 = 0;
  iVar14 = 0xd;
  do {
   iVar3 = sub_FFF7A5C2(param_9,&local_48);
   if (iVar3 < 1) break;
   param_9 = param_9 + iVar3;
   pbVar7 = pbVar4 + 1;
   *pbVar4 = (byte)local_48;
   iVar12 = iVar12 + 1;
   pbVar4 = pbVar4 + 2;
   *pbVar7 = (byte)(local_48 >> 8);
   iVar14 = iVar14 + -1;
  } while (iVar14 != 0);
  iVar14 = iVar12 + 1;
  if (iVar12 < 0xd) {
   pbVar7 = pbVar4 + 1;
   *pbVar4 = 0;
   pbVar4 = pbVar4 + 2;
   *pbVar7 = 0;
  }
  for (; iVar14 < 0xd; iVar14 = iVar14 + 1) {
   pbVar7 = pbVar4 + 1;
   *pbVar4 = 0xff;
   pbVar4 = pbVar4 + 2;
   *pbVar7 = 0xff;
  }
  pbVar7 = abStack_6c;
  pbVar4 = pbVar13;
  for (iVar12 = 10; pbVar4 = pbVar4 + 1, iVar12 != 0; iVar12 = iVar12 + -1) {
   *pbVar4 = *pbVar7;
   pbVar7 = pbVar7 + 1;
  }
  pbVar7 = abStack_6c + 10;
  pbVar4 = pbVar6 + -0x12;
  for (iVar12 = 0xc; iVar12 != 0; iVar12 = iVar12 + -1) {
   *pbVar4 = *pbVar7;
   pbVar4 = pbVar4 + 1;
   pbVar7 = pbVar7 + 1;
  }
  bVar15 = bVar15 + 1;
  *(undefined4 *)(pbVar6 + -4) = local_56;
  pbVar6[-0x15] = 0xf;
  pbVar6[-0x13] = (byte)local_24;
  *pbVar13 = bVar15;
  if (pbVar13 == abStack_1cc) {
   *pbVar13 = bVar15 | 0x40;
  }
  pbVar6[-0x14] = 0;
  pbVar6[-0xffffffff00000006] = 0;
  pbVar6[-0xffffffff00000005] = 0;
  pbVar6 = pbVar13;
 }
 puVar5 = sub_FFF748B9(local_44,param_2,(int)abStack_1cc,(int)local_40,sub_FFF749E0,&local_4c,
            &local_50);
 if (puVar5 == puVar2) {
  if (iVar9 != 0) {
   *param_10 = iVar9;
   iVar9 = *(int *)(iVar9 + 0x38);
   iVar12 = *(int *)(iVar9 + 8);
   *(undefined4 *)(iVar9 + 8) = *(undefined4 *)(local_44 + 0x10);
   *(undefined4 *)(iVar9 + 0xc) = local_4c;
   *(uint *)(iVar9 + 0x10) = param_2;
   *(undefined **)(iVar9 + 0x14) = local_40 + param_2;
   if (param_5 != 2) {
    return (undefined *)0x0;
   }
   if (iVar12 == *(int *)(local_44 + 0x10)) {
    return (undefined *)0x0;
   }
   puVar5 = sub_FFF74B29(local_38,local_3c,*(int *)(local_44 + 0x10));
   if (puVar5 == (undefined *)0x0) {
    return (undefined *)0x0;
   }
   sub_FFF75337(local_44,iVar9);
   return puVar5;
  }
  iVar9 = sub_FFF77733(local_38,local_3c,1,param_10);
  pcVar1 = (char *)*param_10;
  if ((iVar9 == 0) || (puVar5 = &DAT_ffffb9f7, pcVar1 != (char *)0x0)) {
   puVar10 = *(undefined4 **)(pcVar1 + 0x38);
   if (puVar10 == (undefined4 *)0x0) {
    if (local_28 == 0) {
     puVar10 = sub_FFF7248E(*(undefined4 *)(local_44 + 0xc));
     if (puVar10 == (undefined4 *)0x0) {
      *param_10 = 0;
      pcVar1[2] = pcVar1[2] | 1;
      sub_FFF77628((int)pcVar1,3);
      return &DAT_ffffb9f7;
     }
    }
    else {
     puVar10 = (undefined4 *)(*DAT_00002bd8 + (local_3c & 0x7fffffff) * 0x30);
    }
   }
   pcVar1[0x14] = '\0';
   pcVar1[0x15] = '\0';
   pcVar1[0x16] = '\0';
   pcVar1[0x17] = '\0';
   *(int *)(pcVar1 + 0x18) = local_1d0;
   *(int *)(pcVar1 + 0x1c) = local_34;
   *(int *)(pcVar1 + 0x20) = local_30;
   *(uint *)(pcVar1 + 0x24) = param_7;
   *pcVar1 = (char)param_5;
   *(uint *)(pcVar1 + 4) = param_6;
   if ((*pcVar1 == '\x01') &&
    (((((bVar15 = local_2c[8], bVar15 == 0x45 && (local_2c[9] == 0x58)) &&
      (local_2c[10] == 0x45)) ||
     ((((bVar15 == 0x43 && (local_2c[9] == 0x4f)) && (local_2c[10] == 0x4d)) ||
      (((bVar15 == 0x44 && (local_2c[9] == 0x4c)) && (local_2c[10] == 0x4c)))))) ||
     (((bVar15 == 0x42 && (local_2c[9] == 0x41)) && (local_2c[10] == 0x54)))))) {
    if ((param_7 & 2) == 0) {
     uVar8 = param_6 | 0x49;
    }
    else {
     uVar8 = param_6 | 0x40;
    }
    *(uint *)(pcVar1 + 4) = uVar8;
   }
   *(undefined4 **)(pcVar1 + 0x30) = puVar10 + 6;
   *(undefined4 **)(pcVar1 + 0x38) = puVar10;
   puVar10[2] = *(undefined4 *)(local_44 + 0x10);
   puVar10[3] = local_4c;
   puVar10[4] = param_2;
   puVar10[5] = local_40 + param_2;
   return (undefined *)0x0;
  }
 }
 else if (-1 < (int)puVar5) {
  puVar5 = &DAT_ffffb9fd;
 }
LAB_fff74e65:
 if (local_50 != 0) {
  pbVar6 = abStack_1cc;
  for (iVar9 = local_50; iVar9 != 0; iVar9 = iVar9 + -1) {
   *pbVar6 = 0;
   pbVar6 = pbVar6 + 1;
  }
  sub_FFF748B9(local_44,param_2,(int)abStack_1cc,local_50,sub_FFF749E0,&local_4c,&local_50);
 }
 return puVar5;
}

/* @@ 0xFFF74EB4 sub_FFF74EB4 | 807B | ghidra | callers(2): sub_FFF751DB, sub_FFF754AE */
undefined *
sub_FFF74EB4(int *param_1,int param_2,byte *param_3,int param_4,uint param_5,uint param_6,
      int param_7,int param_8,int *param_9,char *param_10)
{
 byte bVar1;
 byte bVar2;
 undefined *puVar3;
 byte *pbVar4;
 uint uVar5;
 char *pcVar6;
 byte *pbVar7;
 byte *extraout_R2;
 char *pcVar8;
 int iVar9;
 int extraout_R3;
 int iVar10;
 undefined *puVar11;
 bool bVar12;
 bool bVar13;
 byte abStack_90 [16];
 byte abStack_80 [16];
 char acStack_70 [12];
 undefined4 local_64;
 uint local_38;
 int local_34;
 uint local_30;
 undefined4 *local_2c;
 int *local_28;
 int local_24;
 bVar13 = false;
 local_34 = 0;
 local_30 = 0x7fffffff;
 local_2c = (undefined4 *)0x0;
 local_28 = param_1;
 local_24 = param_4;
 if (DAT_00002bd4 == 0) {
  sub_FFF71DA8();
 }
 puVar3 = sub_FFF778DB(local_28,0,0,4);
 bVar12 = puVar3 == (undefined *)0x0;
 if (!bVar12) {
  puVar3 = &DAT_ffffb9ff;
  goto LAB_fff75176;
 }
 pbVar7 = &DAT_fff9f7db;
 iVar9 = -1;
 pbVar4 = param_3;
 while (iVar9 != 0) {
  bVar1 = *pbVar4;
  bVar2 = *pbVar7;
  pbVar4 = pbVar4 + 1;
  pbVar7 = pbVar7 + 1;
  iVar9 = iVar9 + -1;
  bVar12 = bVar1 == bVar2;
  if ((bVar1 != bVar2) || (bVar1 == 0)) break;
 }
 if (!bVar12) {
  pbVar7 = &DAT_fff9f7d8;
  iVar9 = -1;
  pbVar4 = param_3;
  while (iVar9 != 0) {
   bVar1 = *pbVar4;
   bVar2 = *pbVar7;
   pbVar4 = pbVar4 + 1;
   pbVar7 = pbVar7 + 1;
   iVar9 = iVar9 + -1;
   bVar12 = bVar1 == bVar2;
   if ((bVar1 != bVar2) || (bVar1 == 0)) break;
  }
  if (!bVar12) {
   puVar3 = sub_FFF73D10(param_3);
   if ((int)puVar3 < 0) goto LAB_fff75176;
   if (0x80 < (int)puVar3) {
    puVar3 = &DAT_ffffb9f4;
    goto LAB_fff75176;
   }
   uVar5 = sub_FFF73C46(param_3,abStack_90);
   pbVar4 = abStack_90;
   pbVar7 = abStack_80;
   iVar9 = -1;
   do {
    if (iVar9 == 0) break;
    bVar1 = *pbVar4;
    pbVar4 = pbVar4 + 1;
    *pbVar7 = bVar1;
    pbVar7 = pbVar7 + 1;
    iVar9 = iVar9 + -1;
   } while (bVar1 != 0);
   if (*(int *)(param_10 + 4) != 0) {
    pbVar4 = abStack_80;
    bVar13 = pbVar4 == (byte *)0x0;
    iVar9 = -1;
    pbVar7 = param_3;
    while (iVar9 != 0) {
     bVar1 = *pbVar7;
     bVar2 = *pbVar4;
     pbVar7 = pbVar7 + 1;
     pbVar4 = pbVar4 + 1;
     iVar9 = iVar9 + -1;
     bVar13 = bVar1 == bVar2;
     if ((bVar1 != bVar2) || (bVar1 == 0)) break;
    }
    if (!bVar13) {
     sub_FFF7476F(abStack_80,abStack_90,*(int *)(param_10 + 4));
     pbVar4 = extraout_R2;
     iVar9 = extraout_R3;
    }
   }
   puVar11 = (undefined *)(((int)(puVar3 + 0xc) / 0xd + 1) * 0x20);
   if (uVar5 == 0) {
    puVar11 = (undefined *)0x20;
   }
   sub_FFF77479(param_2,pbVar4,iVar9);
   *(int *)(param_2 + 8) = *(int *)(param_2 + 8) + 1;
   pcVar6 = acStack_70;
   bVar13 = true;
   pcVar8 = param_10;
   for (iVar9 = 0x38; iVar9 != 0; iVar9 = iVar9 + -1) {
    *pcVar6 = *pcVar8;
    pcVar6 = pcVar6 + 1;
    pcVar8 = pcVar8 + 1;
   }
   local_64 = 0;
   puVar3 = sub_FFF7420A(param_2,param_3,0,&local_34,(int)puVar11,(int *)&local_38,acStack_70);
   if (*(uint *)(param_10 + 8) != 0) {
    local_38 = *(uint *)(param_10 + 8);
   }
   if (puVar3 == (undefined *)0x0) {
    bVar13 = false;
    sub_FFF774A0(param_2);
    sub_FFF77628(param_2,0);
    puVar3 = &DAT_ffffb9f6;
    if (param_7 == 0) {
     *param_9 = local_34;
     return &DAT_ffffb9f6;
    }
    param_2 = 0;
    goto LAB_fff75176;
   }
   *(int *)(param_2 + 8) = *(int *)(param_2 + 8) + -1;
   if (puVar3 != &DAT_ffffb9f3) goto LAB_fff75176;
   if ((uVar5 & 2) != 0) {
    if (*(int *)(param_10 + 4) == 0) {
     iVar9 = 1;
     while( true ) {
      pcVar8 = acStack_70;
      *(int *)(param_2 + 8) = *(int *)(param_2 + 8) + 1;
      for (iVar10 = 0x38; iVar10 != 0; iVar10 = iVar10 + -1) {
       *pcVar8 = '\0';
       pcVar8 = pcVar8 + 1;
      }
      puVar3 = sub_FFF7420A(param_2,abStack_80,0,&local_34,(int)puVar11,(int *)&local_38,
                 acStack_70);
      if (puVar3 != (undefined *)0x0) break;
      sub_FFF77628(local_34,2);
      sub_FFF7476F(abStack_80,abStack_90,iVar9);
      sub_FFF773E7(param_2);
      iVar9 = iVar9 + 1;
     }
    }
    *(int *)(param_2 + 8) = *(int *)(param_2 + 8) + -1;
    local_34 = 0;
    if (puVar3 != &DAT_ffffb9f3) goto LAB_fff75176;
   }
   *(uint *)(param_10 + 0x10) = local_38;
   if (param_7 == 0) {
    if (local_24 == 2) {
     puVar3 = sub_FFF72CBC(*(int **)(param_2 + 0x34),0,0,1,&local_30);
     if ((int)puVar3 < 0) goto LAB_fff75176;
    }
    else {
     local_30 = sub_FFF724C0(*(int *)(param_2 + 0xc),*(int *)(param_2 + 0x10),
                 (int)(puVar11 + local_38),&local_2c);
     if (local_30 == 0x7fffffff) {
      puVar3 = &DAT_ffffb9f7;
      goto LAB_fff75176;
     }
     if (local_2c == (undefined4 *)0x0) goto LAB_fff7516d;
    }
LAB_fff7510f:
    puVar3 = sub_FFF74BA4(param_2,local_38,puVar11,local_30,local_24,param_5,param_6,abStack_80,
               param_3,&local_34);
    if (puVar3 == (undefined *)0x0) {
     sub_FFF774A0(param_2);
     sub_FFF77628(param_2,2);
     *param_9 = local_34;
     return (undefined *)0x0;
    }
    if (param_7 == 0) goto LAB_fff75176;
    sub_FFF7741B(param_7);
   }
   else {
    if (param_2 == param_7) {
LAB_fff7516d:
     puVar3 = &DAT_ffffb9f5;
     goto LAB_fff75176;
    }
    if (param_2 != param_8) {
     if ((*(uint *)(param_8 + 0x10) == *(uint *)(*(int *)(param_2 + 0x38) + 8)) ||
      (iVar9 = param_8, *(uint *)(param_8 + 0x10) < *(uint *)(param_2 + 0x10))) {
      sub_FFF7741B(param_2);
      sub_FFF773E7(param_8);
      iVar9 = param_2;
     }
     sub_FFF773E7(iVar9);
    }
    sub_FFF773E7(param_7);
    if (*(int *)(param_7 + 8) == 1) {
     local_30 = *(uint *)(param_7 + 0x10);
     local_34 = param_7;
     goto LAB_fff7510f;
    }
    puVar3 = &DAT_ffffb9f5;
    sub_FFF7741B(param_7);
   }
   if (param_2 != param_8) {
    sub_FFF7741B(param_8);
   }
   goto LAB_fff75176;
  }
 }
 puVar3 = &DAT_ffffb9f6;
LAB_fff75176:
 *param_9 = 0;
 if ((local_30 != 0x7fffffff) && (param_7 == 0)) {
  if ((local_30 & 0x80000000) == 0) {
   sub_FFF72E94(local_28,(int *)0x0,local_30,&local_30);
  }
  else if (local_2c != (undefined4 *)0x0) {
   sub_FFF72526((int)local_2c);
   sub_FFF724AE(local_2c);
  }
 }
 if (bVar13) {
  sub_FFF774A0(param_2);
 }
 if (local_34 != 0) {
  sub_FFF77628(local_34,2);
 }
 if (param_2 != 0) {
  sub_FFF77628(param_2,2);
 }
 return puVar3;
}

/* @@ 0xFFF751DB sub_FFF751DB | 214B | ghidra | callers(0):  */
undefined *
sub_FFF751DB(int *param_1,char *param_2,int *param_3,int param_4,uint param_5,uint param_6,
      byte *param_7,int *param_8,char *param_9)
{
 undefined1 *puVar1;
 undefined *puVar2;
 int iVar3;
 uint uVar4;
 uint uVar5;
 undefined1 auStack_54 [20];
 undefined4 local_40;
 undefined4 local_3c;
 undefined4 local_38;
 undefined4 local_34;
 undefined4 local_30;
 undefined4 local_2c;
 undefined4 local_28;
 undefined4 local_24;
 undefined4 local_20;
 int local_1c;
 puVar1 = auStack_54;
 local_1c = 0;
 if ((param_4 != 1) && (param_4 != 2)) {
  return &DAT_ffffb9ec;
 }
 uVar4 = param_6 & 0x26;
 if ((param_5 & 0x80) == 0) {
  uVar4 = uVar4 | 1;
  uVar5 = param_5 & 0xffffff6d | 0x124;
 }
 else {
  uVar5 = param_5 | 0x1b6;
 }
 if (param_4 == 2) {
  uVar4 = uVar4 | 0x10;
  param_5 = uVar5 | 0x49;
 }
 else {
  param_5 = uVar5 & 0xffffffb6;
 }
 if ((uVar4 & 2) != 0) {
  param_5 = param_5 & 0xffffffc0;
 }
 for (iVar3 = 0x38; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 local_40 = *(undefined4 *)(param_9 + 0x14);
 local_38 = *(undefined4 *)(param_9 + 0x1c);
 local_3c = *(undefined4 *)(param_9 + 0x18);
 local_34 = *(undefined4 *)(param_9 + 0x20);
 local_30 = *(undefined4 *)(param_9 + 0x24);
 local_2c = *(undefined4 *)(param_9 + 0x28);
 local_28 = *(undefined4 *)(param_9 + 0x2c);
 local_24 = *(undefined4 *)(param_9 + 0x30);
 local_20 = *(undefined4 *)(param_9 + 0x34);
 puVar2 = sub_FFF78801((int)param_1,param_2,param_3,0x1002,(char *)param_7,&local_1c,auStack_54);
 if (puVar2 == (undefined *)0x0) {
  puVar2 = sub_FFF74EB4(param_1,local_1c,param_7,param_4,param_5,uVar4,0,0,param_8,param_9);
  return puVar2;
 }
 *param_8 = local_1c;
 return puVar2;
}

/* @@ 0xFFF752B1 sub_FFF752B1 | 105B | ghidra | callers(1): sub_FFF7537F */
undefined * sub_FFF752B1(int param_1)
{
 char cVar1;
 char cVar2;
 char *pcVar3;
 undefined *puVar4;
 char *pcVar5;
 int iVar6;
 bool bVar7;
 char acStack_60 [20];
 int local_4c [2];
 undefined4 local_44;
 undefined4 auStack_3c [2];
 char *local_34;
 undefined2 local_30;
 char local_2e;
 undefined4 local_10;
 undefined4 local_c;
 local_34 = acStack_60;
 local_c = 0;
 local_4c[0] = 0;
 local_44 = 0;
 do {
  do {
   do {
    local_30 = 0x14;
    local_10 = local_c;
    puVar4 = sub_FFF73FA3(param_1,local_4c,auStack_3c);
    if ((int)puVar4 < 1) goto LAB_fff7530a;
   } while (local_2e == '\x03');
   pcVar5 = ".";
   iVar6 = -1;
   bVar7 = false;
   pcVar3 = local_34;
   while (iVar6 != 0) {
    cVar1 = *pcVar3;
    cVar2 = *pcVar5;
    pcVar3 = pcVar3 + 1;
    pcVar5 = pcVar5 + 1;
    iVar6 = iVar6 + -1;
    bVar7 = cVar1 == cVar2;
    if ((cVar1 != cVar2) || (cVar1 == '\0')) break;
   }
  } while (bVar7);
  pcVar5 = "..";
  iVar6 = -1;
  bVar7 = false;
  pcVar3 = local_34;
  while (iVar6 != 0) {
   cVar1 = *pcVar3;
   cVar2 = *pcVar5;
   pcVar3 = pcVar3 + 1;
   pcVar5 = pcVar5 + 1;
   iVar6 = iVar6 + -1;
   bVar7 = cVar1 == cVar2;
   if ((cVar1 != cVar2) || (cVar1 == '\0')) break;
  }
 } while (bVar7);
 puVar4 = &DAT_ffffb9f5;
LAB_fff7530a:
 sub_FFF72066(local_4c);
 if (puVar4 == (undefined *)0x0) {
  puVar4 = (undefined *)0x0;
 }
 return puVar4;
}

/* @@ 0xFFF7531A sub_FFF7531A | 29B | ghidra | callers(0):  */
undefined * sub_FFF7531A(undefined1 *param_1,undefined4 param_2,undefined *param_3)
{
 undefined1 *puVar1;
 if (((uint)param_3 & 0x1f) != 0) {
  return &DAT_ffffb9ff;
 }
 puVar1 = param_1 + (int)param_3;
 for (; param_1 < puVar1; param_1 = param_1 + 0x20) {
  *param_1 = 0xe5;
 }
 return param_3;
}

/* @@ 0xFFF75337 sub_FFF75337 | 72B | ghidra | callers(3): sub_FFF74BA4, sub_FFF7537F, sub_FFF754AE | strings: FAT: free dir entry 0x%x(0x%x-0x%x) fail */
void sub_FFF75337(int param_1,int param_2)
{
 undefined *puVar1;
 undefined *puVar2;
 int iStack_14;
 undefined4 uStack_10;
 puVar2 = (undefined *)(*(int *)(param_2 + 0x14) - *(uint *)(param_2 + 0x10));
 puVar1 = sub_FFF748B9(param_1,*(uint *)(param_2 + 0x10),0,(int)puVar2,sub_FFF7531A,&uStack_10,
            &iStack_14);
 if (puVar1 != puVar2) {
  sub_FFF7A5CA();
 }
 return;
}

/* @@ 0xFFF7537F sub_FFF7537F | 303B | ghidra | callers(0):  */
undefined *
sub_FFF7537F(undefined4 *param_1,char *param_2,int *param_3,byte *param_4,int *param_5,char *param_6
      )
{
 byte bVar1;
 byte bVar2;
 undefined1 *puVar3;
 undefined *puVar4;
 undefined *puVar5;
 byte *pbVar6;
 byte *pbVar7;
 uint uVar8;
 int iVar9;
 bool bVar10;
 undefined1 auStack_50 [56];
 int local_18;
 char *local_14;
 puVar3 = auStack_50;
 local_18 = 0;
 for (iVar9 = 0x38; iVar9 != 0; iVar9 = iVar9 + -1) {
  *puVar3 = 0;
  puVar3 = puVar3 + 1;
 }
 puVar4 = sub_FFF78801((int)param_1,param_2,param_3,0x1002,(char *)param_4,&local_18,auStack_50);
 if (puVar4 != (undefined *)0x0) {
  *param_5 = local_18;
  return puVar4;
 }
 *(int *)(local_18 + 8) = *(int *)(local_18 + 8) + 1;
 puVar4 = sub_FFF7420A(local_18,param_4,1,(int *)&local_14,0,(int *)0x0,param_6);
 if (puVar4 != (undefined *)0x0) {
  uVar8 = 2;
  *(int *)(local_18 + 8) = *(int *)(local_18 + 8) + -1;
  goto LAB_fff7548e;
 }
 puVar5 = sub_FFF778DB(param_1,0,0,4);
 bVar10 = puVar5 == (undefined *)0x0;
 if (bVar10) {
  pbVar7 = &DAT_fff9f7db;
  iVar9 = -1;
  pbVar6 = param_4;
  while (iVar9 != 0) {
   bVar1 = *pbVar6;
   bVar2 = *pbVar7;
   pbVar6 = pbVar6 + 1;
   pbVar7 = pbVar7 + 1;
   iVar9 = iVar9 + -1;
   bVar10 = bVar1 == bVar2;
   if ((bVar1 != bVar2) || (bVar1 == 0)) break;
  }
  if (!bVar10) {
   pbVar6 = &DAT_fff9f7d8;
   iVar9 = -1;
   while (iVar9 != 0) {
    bVar1 = *param_4;
    bVar2 = *pbVar6;
    param_4 = param_4 + 1;
    pbVar6 = pbVar6 + 1;
    iVar9 = iVar9 + -1;
    bVar10 = bVar1 == bVar2;
    if ((bVar1 != bVar2) || (bVar1 == 0)) break;
   }
   if ((!bVar10) && (*(int *)(local_14 + 0x10) != *(int *)(local_18 + 0x10))) {
    if (*local_14 == '\x02') {
     puVar4 = sub_FFF752B1((int)local_14);
    }
    if (puVar4 == (undefined *)0x0) {
     sub_FFF7741B((int)local_14);
     sub_FFF773E7(local_18);
     sub_FFF773E7((int)local_14);
     if (*(int *)(local_14 + 8) != 1) {
      sub_FFF77628((int)local_14,2);
      sub_FFF77628(local_18,2);
      return &DAT_ffffb9f5;
     }
     sub_FFF75337(local_18,*(int *)(local_14 + 0x38));
     if ((*(uint *)(local_14 + 0x10) & 0x80000000) == 0) {
      sub_FFF7302B((int)local_14,*(uint *)(local_14 + 0x10),0,0);
     }
     sub_FFF77628((int)local_14,3);
     sub_FFF77628(local_18,2);
     return (undefined *)0x0;
    }
    goto LAB_fff75484;
   }
  }
  puVar4 = &DAT_ffffb9f5;
 }
 else {
  puVar4 = &DAT_ffffb9ff;
 }
LAB_fff75484:
 sub_FFF77628((int)local_14,2);
 uVar8 = 0;
LAB_fff7548e:
 sub_FFF77628(local_18,uVar8);
 return puVar4;
}

/* @@ 0xFFF754AE sub_FFF754AE | 250B | ghidra | callers(0):  */
undefined * sub_FFF754AE(int *param_1,byte *param_2,byte *param_3,int param_4,byte *param_5)
{
 byte bVar1;
 byte bVar2;
 char *pcVar3;
 undefined *puVar4;
 byte *pbVar5;
 undefined1 *puVar6;
 byte *pbVar7;
 undefined1 *puVar8;
 uint uVar9;
 int iVar10;
 bool bVar11;
 char acStack_84 [56];
 byte *local_4c;
 undefined1 auStack_48 [48];
 int local_18;
 sub_FFF773E7((int)param_2);
 pcVar3 = acStack_84;
 *(int *)(param_2 + 8) = *(int *)(param_2 + 8) + 1;
 for (iVar10 = 0x38; iVar10 != 0; iVar10 = iVar10 + -1) {
  *pcVar3 = 0;
  pcVar3 = pcVar3 + 1;
 }
 puVar4 = sub_FFF7420A((int)param_2,param_3,1,(int *)&local_4c,0,(int *)0x0,acStack_84);
 if (puVar4 != (undefined *)0x0) {
  uVar9 = 2;
  local_4c = param_2;
LAB_fff75575:
  sub_FFF77628((int)local_4c,uVar9);
  return puVar4;
 }
 pbVar7 = &DAT_fff9f7db;
 iVar10 = -1;
 bVar11 = true;
 pbVar5 = param_3;
 while (iVar10 != 0) {
  bVar1 = *pbVar5;
  bVar2 = *pbVar7;
  pbVar5 = pbVar5 + 1;
  pbVar7 = pbVar7 + 1;
  iVar10 = iVar10 + -1;
  bVar11 = bVar1 == bVar2;
  if ((bVar1 != bVar2) || (bVar1 == 0)) break;
 }
 if (!bVar11) {
  pbVar5 = &DAT_fff9f7d8;
  iVar10 = -1;
  while (iVar10 != 0) {
   bVar1 = *param_3;
   bVar2 = *pbVar5;
   param_3 = param_3 + 1;
   pbVar5 = pbVar5 + 1;
   iVar10 = iVar10 + -1;
   bVar11 = bVar1 == bVar2;
   if ((bVar1 != bVar2) || (bVar1 == 0)) break;
  }
  if ((!bVar11) &&
   ((*(int *)(local_4c + 0x10) != *(int *)(param_2 + 0x10) && (*(int *)(local_4c + 8) == 1)))) {
   sub_FFF7741B((int)local_4c);
   puVar6 = auStack_48;
   puVar8 = *(undefined1 **)(local_4c + 0x38);
   for (iVar10 = 0x30; iVar10 != 0; iVar10 = iVar10 + -1) {
    *puVar6 = *puVar8;
    puVar6 = puVar6 + 1;
    puVar8 = puVar8 + 1;
   }
   sub_FFF773E7(param_4);
   pcVar3 = acStack_84;
   *(int *)(param_4 + 8) = *(int *)(param_4 + 8) + 1;
   for (iVar10 = 0x38; iVar10 != 0; iVar10 = iVar10 + -1) {
    *pcVar3 = 0;
    pcVar3 = pcVar3 + 1;
   }
   puVar4 = sub_FFF74EB4(param_1,param_4,param_5,(uint)*local_4c,*(uint *)(local_4c + 4),
              *(uint *)(local_4c + 0x24),(int)local_4c,(int)param_2,&local_18,
              acStack_84);
   if (puVar4 == (undefined *)0x0) {
    sub_FFF77628(local_18,2);
    sub_FFF75337((int)param_2,(int)auStack_48);
    sub_FFF7741B((int)param_2);
    return (undefined *)0x0;
   }
   uVar9 = 0;
   goto LAB_fff75575;
  }
 }
 sub_FFF77628((int)local_4c,2);
 return &DAT_ffffb9f5;
}

/* @@ 0xFFF755A8 sub_FFF755A8 | 82B | ghidra | callers(0):  */
undefined * sub_FFF755A8(char *param_1,undefined4 *param_2)
{
 int iVar1;
 undefined *puVar2;
 uint uVar3;
 *param_2 = *(undefined4 *)(param_1 + 0xc);
 uVar3 = *(uint *)(param_1 + 0x10);
 puVar2 = (undefined *)0x0;
 if ((uVar3 & 0x80000000) != 0) {
  uVar3 = 0;
 }
 param_2[1] = uVar3;
 *(char *)((int)param_2 + 0xe) = *param_1;
 param_2[4] = *(undefined4 *)(param_1 + 4);
 if (*param_1 == '\x02') {
  puVar2 = sub_FFF727D7((int)param_1,param_2 + 5);
 }
 else {
  param_2[5] = *(undefined4 *)(param_1 + 0x14);
 }
 param_2[6] = *(undefined4 *)(param_1 + 0x18);
 param_2[7] = *(undefined4 *)(param_1 + 0x1c);
 param_2[8] = *(undefined4 *)(param_1 + 0x20);
 param_2[9] = *(undefined4 *)(param_1 + 0x24);
 param_2[10] = 0;
 iVar1 = *(int *)(param_1 + 0x38);
 param_2[0xb] = *(undefined4 *)(iVar1 + 0x10);
 param_2[0xc] = *(undefined4 *)(iVar1 + 0x14);
 return puVar2;
}

/* @@ 0xFFF755FA sub_FFF755FA | 67B | ghidra | callers(0):  */
undefined4 sub_FFF755FA(char *param_1,int param_2)
{
 uint uVar1;
 uint uVar2;
 uVar2 = *(uint *)(param_2 + 0x24) & 0x26;
 uVar1 = 0x124;
 if ((*(uint *)(param_2 + 0x10) & 0x80) == 0) {
  uVar2 = uVar2 | 1;
 }
 else {
  uVar1 = 0x1b6;
 }
 if ((*(uint *)(param_1 + 4) & 0x40) != 0) {
  uVar1 = uVar1 | 0x49;
 }
 if ((uVar2 & 2) != 0) {
  uVar1 = uVar1 & 0xffffffc0;
 }
 *(uint *)(param_1 + 4) = uVar1;
 if (*param_1 == '\x02') {
  uVar2 = uVar2 | 0x10;
 }
 *(uint *)(param_1 + 0x24) = uVar2;
 *(undefined4 *)(param_1 + 0x18) = *(undefined4 *)(param_2 + 0x18);
 *(undefined4 *)(param_1 + 0x1c) = *(undefined4 *)(param_2 + 0x1c);
 *(undefined4 *)(param_1 + 0x20) = *(undefined4 *)(param_2 + 0x20);
 *(ushort *)(param_1 + 2) = *(ushort *)(param_1 + 2) | 0xe;
 return 0;
}

/* @@ 0xFFF7563D sub_FFF7563D | 240B | ghidra | callers(0):  */
undefined * sub_FFF7563D(char *param_1,uint param_2,uint param_3)
{
 uint uVar1;
 int iVar2;
 uint uVar3;
 undefined *puVar4;
 uint uVar5;
 uint uVar6;
 uint local_28;
 int local_24;
 local_24 = *(int *)(param_1 + 0x34);
 iVar2 = *(int *)(local_24 + 0x78);
 puVar4 = (undefined *)0x0;
 if ((*param_1 == '\x02') || ((*(ushort *)(local_24 + 4) & 1) != 0)) {
  return &DAT_ffffb9f9;
 }
 sub_FFF77479((int)param_1,param_2,param_3);
 sub_FFF77EE7((int)param_1);
 uVar1 = *(uint *)(param_1 + 0x14);
 uVar6 = (int)uVar1 >> (*(uint *)(iVar2 + 0x78) & 0x1f);
 uVar5 = *(int *)(iVar2 + 0x88) - 1U & uVar1;
 if ((uVar6 < param_2) || ((uVar6 == param_2 && (uVar5 < param_3)))) {
  puVar4 = &UNK_ffffb9f0;
 }
 else {
  uVar3 = param_2 >> (*(uint *)(iVar2 + 0x80) & 0x1f);
  if ((param_3 != 0) || (((1 << (*(uint *)(iVar2 + 0x80) & 0x1f)) - 1U & param_2) != 0)) {
   uVar3 = uVar3 + 1;
  }
  uVar1 = (*(int *)(iVar2 + 0x84) + uVar1) - 1 >> (*(uint *)(iVar2 + 0x74) & 0x1f);
  if (uVar3 != uVar1) {
   puVar4 = sub_FFF7271A((int)param_1,uVar3,&local_28);
   if (((int)puVar4 < 0) || (puVar4 = &DAT_ffffb9fd, local_28 == 0x7fffffff)) goto LAB_fff7571b;
   puVar4 = sub_FFF7302B((int)param_1,local_28,uVar1 - uVar3,uVar3);
  }
  if ((uVar6 != param_2) || (param_3 != uVar5)) {
   iVar2 = (param_2 << (*(byte *)(local_24 + 0x46) & 0x1f)) + param_3;
   *(int *)(param_1 + 0x14) = iVar2;
   if (iVar2 == 0) {
    sub_FFF725A8((int)param_1);
   }
   else {
    sub_FFF7A5B1((int *)(param_1 + 0x1c));
    *(undefined4 *)(param_1 + 0x20) = *(undefined4 *)(param_1 + 0x1c);
    *(ushort *)(param_1 + 2) = *(ushort *)(param_1 + 2) | 0xe;
   }
  }
 }
LAB_fff7571b:
 sub_FFF774A0((int)param_1);
 return puVar4;
}

/* @@ 0xFFF7572D sub_FFF7572D | 393B | ghidra | callers(0):  */
undefined * sub_FFF7572D(char *param_1,undefined4 *param_2)
{
 int iVar1;
 uint uVar2;
 undefined4 uVar3;
 undefined4 uVar4;
 char cVar5;
 char cVar6;
 undefined *puVar7;
 char *pcVar8;
 undefined4 *puVar9;
 undefined *puVar10;
 char *pcVar11;
 uint uVar12;
 int iVar13;
 bool bVar14;
 int local_30 [2];
 undefined4 local_28;
 char *local_20;
 iVar1 = *(int *)(*(int *)(param_1 + 0x34) + 0x78);
 iVar13 = 0;
 if (*param_1 != '\x02') {
  return &DAT_ffffb9ed;
 }
 if ((param_2[0xb] & 0x1f) != 0) {
  return &DAT_ffffb9ea;
 }
 local_30[0] = 0;
 local_28 = 0;
 puVar7 = sub_FFF73FA3((int)param_1,local_30,param_2);
 if ((int)puVar7 < 1) goto LAB_fff758a7;
 cVar5 = *(char *)((int)param_2 + 0xe);
 if ((cVar5 == '\x01') || (cVar5 == '\x02')) {
  uVar12 = param_2[1];
  if (uVar12 == *(uint *)(param_1 + 0x10)) {
   bVar14 = cVar5 == '\x02';
   if (!bVar14) goto LAB_fff75788;
   local_20 = param_1;
  }
  else {
   bVar14 = false;
LAB_fff75788:
   pcVar8 = (char *)param_2[2];
   pcVar11 = "..";
   iVar13 = -1;
   while (iVar13 != 0) {
    cVar5 = *pcVar8;
    cVar6 = *pcVar11;
    pcVar8 = pcVar8 + 1;
    pcVar11 = pcVar11 + 1;
    iVar13 = iVar13 + -1;
    bVar14 = cVar5 == cVar6;
    if ((cVar5 != cVar6) || (cVar5 == '\0')) break;
   }
   if (uVar12 == 0) {
    if ((bVar14) || (*(char *)((int)param_2 + 0xe) != '\x01')) {
     uVar2 = *(uint *)(iVar1 + 0x2c);
     if (uVar2 != 0) {
      uVar12 = uVar2;
     }
    }
    else {
     uVar12 = sub_FFF724C0(*(int *)(param_1 + 0xc),*(int *)(param_1 + 0x10),param_2[0xc],
                (undefined4 *)0x0);
     if (uVar12 == 0x7fffffff) goto LAB_fff758a7;
    }
   }
   if (bVar14) {
    sub_FFF7741B((int)param_1);
   }
   iVar13 = sub_FFF77733(*(int **)(param_1 + 0x34),uVar12,
              (uint)(*(char *)((int)param_2 + 0xe) == '\x02'),&local_20);
   if (bVar14) {
    sub_FFF773E7((int)param_1);
   }
   if ((iVar13 != 0) && (local_20 != (char *)0x0)) {
    *local_20 = '\x02';
    puVar9 = sub_FFF7248E(*(undefined4 *)(param_1 + 0xc));
    if (puVar9 == (undefined4 *)0x0) {
     local_20[2] = local_20[2] | 1;
     puVar7 = &DAT_ffffb9f7;
     sub_FFF77628((int)local_20,3);
     goto LAB_fff7581a;
    }
    *(undefined4 **)(local_20 + 0x38) = puVar9;
    *(undefined4 **)(local_20 + 0x30) = puVar9 + 6;
   }
  }
 }
 else {
LAB_fff7581a:
  local_20 = (char *)0x0;
 }
 if (local_20 != (char *)0x0) {
  if ((*(ushort *)(local_20 + 2) & 0x20) == 0) {
   if (*local_20 == '\x02') {
    puVar10 = sub_FFF727D7((int)local_20,param_2 + 5);
    if (puVar10 != (undefined *)0x0) {
     puVar7 = puVar10;
    }
   }
   else {
    param_2[5] = *(undefined4 *)(local_20 + 0x14);
   }
   if (iVar13 == 0) {
    param_2[4] = *(undefined4 *)(local_20 + 4);
    param_2[6] = *(undefined4 *)(local_20 + 0x18);
    param_2[7] = *(undefined4 *)(local_20 + 0x1c);
    param_2[8] = *(undefined4 *)(local_20 + 0x20);
    param_2[9] = *(undefined4 *)(local_20 + 0x24);
    if (local_20 == param_1) goto LAB_fff758a7;
    uVar12 = 2;
   }
   else {
    uVar12 = 3;
    local_20[2] = local_20[2] | 1;
   }
   sub_FFF77628((int)local_20,uVar12);
  }
  else {
   uVar3 = param_2[0xb];
   uVar4 = param_2[0xc];
   puVar10 = sub_FFF7945D((int)local_20,param_2);
   sub_FFF77628((int)local_20,2);
   if (puVar10 != (undefined *)0x0) {
    puVar7 = puVar10;
   }
   param_2[0xb] = uVar3;
   param_2[0xc] = uVar4;
  }
 }
LAB_fff758a7:
 if (local_30[0] != 0) {
  sub_FFF72066(local_30);
 }
 return puVar7;
}

/* @@ 0xFFF758B6 sub_FFF758B6 | 252B | ghidra | callers(0):  */
undefined * sub_FFF758B6(int param_1,int param_2,undefined1 *param_3,undefined4 *param_4)
{
 byte *pbVar1;
 undefined *puVar2;
 byte *pbVar3;
 byte *pbVar4;
 int iVar5;
 uint uVar6;
 undefined *puVar7;
 byte *pbVar8;
 uint local_22c;
 undefined4 uStack_228;
 int local_224;
 uint local_220;
 byte abStack_21c [512];
 if ((param_1 >> 8 & 0xffU) != 0) {
  return &DAT_ffffb9fa;
 }
 if (param_2 == 0) {
  puVar2 = sub_FFF79CFD(param_1,0,&local_220,&local_224,&uStack_228,&local_22c);
  if ((int)puVar2 < 0) {
   return puVar2;
  }
 }
 else {
  local_220 = *(uint *)(param_2 + 0x38);
  local_224 = *(int *)(param_2 + 0x40);
  local_22c = (uint)*(byte *)(param_2 + 0x44);
 }
 uVar6 = 1 << (local_22c & 0x1f);
 if (uVar6 < 0x201) {
  pbVar1 = abStack_21c;
  uVar6 = 0x200;
 }
 else {
  pbVar1 = (byte *)sub_FFF7A894();
  if (pbVar1 == (byte *)0x0) {
   puVar2 = &DAT_ffffb9fc;
   goto LAB_fff7599a;
  }
 }
 puVar7 = (undefined *)((int)uVar6 >> (local_22c & 0x1f));
 puVar2 = sub_FFF79DAF(local_220,param_1,local_224,pbVar1,puVar7);
 if (puVar2 == puVar7) {
  if ((pbVar1[0x16] == 0) && (pbVar1[0x17] == 0)) {
   pbVar4 = pbVar1 + 0x47;
   pbVar8 = pbVar1 + 0x43;
  }
  else {
   pbVar4 = pbVar1 + 0x2b;
   pbVar8 = pbVar1 + 0x27;
  }
  pbVar3 = param_3;
  for (iVar5 = 0xb; iVar5 != 0; iVar5 = iVar5 + -1) {
   *pbVar3 = *pbVar4;
   pbVar3 = pbVar3 + 1;
   pbVar4 = pbVar4 + 1;
  }
  param_3[0xb] = 0;
  *param_4 = *(undefined4 *)pbVar8;
  puVar2 = (undefined *)0xb;
 }
 else {
  puVar2 = &DAT_ffffb9ff;
 }
 if (pbVar1 != abStack_21c) {
  sub_FFF7A897();
 }
LAB_fff7599a:
 if (param_2 == 0) {
  sub_FFF79DAC();
 }
 return puVar2;
}

/* @@ 0xFFF759B2 sub_FFF759B2 | 60B | ghidra | callers(1): sub_FFF7644F */
int sub_FFF759B2(uint param_1,int param_2)
{
 uint uVar1;
 uint *puVar2;
 uVar1 = param_1 << (param_2 - 9U & 0x1f);
 if ((9 < param_2) && (uVar1 >> (param_2 - 9U & 0x1f) < param_1)) {
  uVar1 = 0xffffffff;
 }
 for (puVar2 = &DAT_fff87e24 + param_2; ((param_2 < 0xf && (*puVar2 != 0)) && (*puVar2 <= uVar1));
   puVar2 = puVar2 + 1) {
  param_2 = param_2 + 1;
 }
 return param_2;
}

/* @@ 0xFFF759EE sub_FFF759EE | 848B | ghidra | callers(1): sub_FFF7644F | strings: GR-FILE  */
undefined1 sub_FFF759EE(uint param_1,uint param_2,int param_3,undefined1 *param_4)
{
 uint uVar1;
 uint uVar2;
 uint uVar3;
 uint uVar4;
 int iVar5;
 int iVar6;
 int iVar7;
 *param_4 = 0;
 *(undefined4 *)(param_4 + 0x20) = 0;
 *(undefined4 *)(param_4 + 0x24) = 0;
 *(undefined4 *)(param_4 + 0xc) = *(undefined4 *)(param_3 + 0xc);
 if (*(int *)(param_3 + 0xc) == 0) {
  *(undefined4 *)(param_4 + 0xc) = 1;
 }
 else {
  *(int *)(param_4 + 0xc) = *(int *)(param_3 + 0xc);
 }
 iVar7 = *(int *)(param_3 + 0x10);
 if (iVar7 == 0) {
  iVar7 = 0x100;
 }
 *(int *)(param_4 + 0x10) = iVar7;
 iVar7 = *(int *)(param_3 + 0x14);
 if (iVar7 == 0) {
  iVar7 = 1;
 }
 *(int *)(param_4 + 0x14) = iVar7;
 iVar6 = 1 << (param_2 & 0x1f);
 uVar1 = (*(int *)(param_4 + 0x10) * 0x20 + iVar6) - 1U >> (param_2 & 0x1f);
 if (param_1 <= (iVar6 + 2 >> (param_2 & 0x1f)) * 2 + uVar1 + iVar7) {
  return 0;
 }
 iVar5 = *(int *)(param_4 + 0xc);
 iVar7 = iVar7 + uVar1;
 if (param_1 <= iVar5 * 0xfe5 + (iVar6 + 0x17daU >> (param_2 & 0x1f)) * 2 + iVar7) {
  uVar3 = (iVar5 * 2 + param_1) - iVar7;
  uVar4 = iVar6 * 2 * iVar5 + 6;
  uVar1 = uVar3;
  if (uVar4 != 0) {
   uVar1 = uVar3 / uVar4;
  }
  uVar2 = uVar4 / 3;
  uVar4 = ((uVar3 - uVar4 * uVar1) + uVar2) - 1;
  if (uVar2 != 0) {
   uVar4 = uVar4 / uVar2;
  }
  if (3 < uVar4) {
   uVar4 = 3;
  }
  iVar7 = uVar1 * 3 + uVar4;
  *(int *)(param_4 + 0x24) = iVar7;
  uVar3 = uVar3 + iVar7 * -2;
  if (*(uint *)(param_4 + 0xc) != 0) {
   uVar3 = uVar3 / *(uint *)(param_4 + 0xc);
  }
  *(uint *)(param_4 + 0x20) = uVar3;
  if (((uVar3 * 3 + 1 >> 1) + iVar6) - 1 >> (param_2 & 0x1f) < *(uint *)(param_4 + 0x24)) {
   iVar7 = *(uint *)(param_4 + 0x24) - 1;
   *(int *)(param_4 + 0x24) = iVar7;
   *(uint *)(param_4 + 0x20) = (uint)(iVar6 * iVar7 * 2) / 3;
  }
  *param_4 = 1;
  return 1;
 }
 if (*(int *)(param_3 + 0xc) == 0) {
  *(undefined4 *)(param_4 + 0xc) = 1;
 }
 else {
  *(int *)(param_4 + 0xc) = *(int *)(param_3 + 0xc);
 }
 iVar7 = *(int *)(param_3 + 0x10);
 if (iVar7 == 0) {
  iVar7 = 0x200;
 }
 *(int *)(param_4 + 0x10) = iVar7;
 iVar7 = *(int *)(param_3 + 0x14);
 if (iVar7 == 0) {
  iVar7 = 1;
 }
 *(int *)(param_4 + 0x14) = iVar7;
 iVar7 = ((*(int *)(param_4 + 0x10) * 0x20 + iVar6) - 1U >> (param_2 & 0x1f)) + iVar7;
 iVar5 = *(int *)(param_4 + 0xc);
 if (param_1 < iVar5 * 0x1005 + (iVar6 + 0x200dU >> (param_2 & 0x1f)) * 2 + iVar7) {
  if (*(int *)(param_3 + 0xc) == 0) {
   *(undefined4 *)(param_4 + 0xc) = 1;
  }
  else {
   *(int *)(param_4 + 0xc) = *(int *)(param_3 + 0xc);
  }
  iVar7 = *(int *)(param_3 + 0x10);
  if (iVar7 == 0) {
   iVar7 = 0x100;
  }
  *(int *)(param_4 + 0x10) = iVar7;
  iVar7 = *(int *)(param_3 + 0x14);
  if (iVar7 == 0) {
   iVar7 = 1;
  }
  *(int *)(param_4 + 0x14) = iVar7;
  *(uint *)(param_4 + 0x24) = iVar6 + 0x17daU >> (param_2 & 0x1f);
  *(undefined4 *)(param_4 + 0x20) = 0xfe7;
  *param_4 = 1;
  return 1;
 }
 if (iVar5 * 0xffe5 + (iVar6 + 0x1ffcdU >> (param_2 & 0x1f)) * 2 + iVar7 < param_1) {
  if (*(int *)(param_3 + 0xc) == 0) {
   *(undefined4 *)(param_4 + 0xc) = 1;
  }
  else {
   *(int *)(param_4 + 0xc) = *(int *)(param_3 + 0xc);
  }
  iVar7 = *(int *)(param_3 + 0x10);
  if (iVar7 == 0) {
   iVar7 = 0x200;
  }
  *(int *)(param_4 + 0x10) = iVar7;
  iVar7 = *(int *)(param_3 + 0x14);
  if (iVar7 == 0) {
   iVar7 = 0x20;
  }
  *(int *)(param_4 + 0x14) = iVar7;
  iVar5 = 1 << (param_2 & 0x1f);
  iVar6 = *(int *)(param_4 + 0xc);
  if (iVar6 * 0x10005 + (iVar5 + 0x4001bU >> (param_2 & 0x1f)) * 2 + iVar7 <= param_1) {
   iVar7 = (iVar6 * 2 + param_1) - iVar7;
   uVar1 = (iVar5 / 4) * iVar6 + 2;
   uVar4 = (iVar7 + uVar1) - 1;
   if (uVar1 != 0) {
    uVar4 = uVar4 / uVar1;
   }
   *(uint *)(param_4 + 0x24) = uVar4;
   uVar1 = iVar7 + uVar4 * -2;
   if (*(uint *)(param_4 + 0xc) != 0) {
    uVar1 = uVar1 / *(uint *)(param_4 + 0xc);
   }
   *(uint *)(param_4 + 0x20) = uVar1;
   if ((uVar1 * 4 + iVar5) - 1 >> (param_2 & 0x1f) < *(uint *)(param_4 + 0x24)) {
    iVar7 = *(uint *)(param_4 + 0x24) - 1;
    uVar1 = (uint)(iVar5 * iVar7) >> 2;
    *(int *)(param_4 + 0x24) = iVar7;
    *(uint *)(param_4 + 0x20) = uVar1;
   }
   if (0xffffff7 < uVar1) {
    *(int *)(param_4 + 0x24) = iVar5 + 0x3fffffdb >> (param_2 & 0x1f);
    *(undefined4 *)(param_4 + 0x20) = 0xffffff7;
   }
   if (*(uint *)(param_4 + 0x14) < 7) {
    return 0;
   }
   *param_4 = 3;
   goto LAB_fff75d35;
  }
  if (*(int *)(param_3 + 0xc) == 0) {
   *(undefined4 *)(param_4 + 0xc) = 1;
  }
  else {
   *(int *)(param_4 + 0xc) = *(int *)(param_3 + 0xc);
  }
  iVar7 = *(int *)(param_3 + 0x10);
  if (iVar7 == 0) {
   iVar7 = 0x200;
  }
  *(int *)(param_4 + 0x10) = iVar7;
  iVar7 = *(int *)(param_3 + 0x14);
  if (iVar7 == 0) {
   iVar7 = 1;
  }
  *(int *)(param_4 + 0x14) = iVar7;
  *(uint *)(param_4 + 0x24) = iVar5 + 0x1ffcdU >> (param_2 & 0x1f);
  *(undefined **)(param_4 + 0x20) = &DAT_0000ffe7;
 }
 else {
  iVar7 = (iVar5 * 2 + param_1) - iVar7;
  uVar1 = (iVar6 / 2) * iVar5 + 2;
  uVar4 = (iVar7 + uVar1) - 1;
  if (uVar1 != 0) {
   uVar4 = uVar4 / uVar1;
  }
  *(uint *)(param_4 + 0x24) = uVar4;
  uVar1 = iVar7 + uVar4 * -2;
  if (*(uint *)(param_4 + 0xc) != 0) {
   uVar1 = uVar1 / *(uint *)(param_4 + 0xc);
  }
  *(uint *)(param_4 + 0x20) = uVar1;
  if ((uVar1 * 2 + iVar6) - 1 >> (param_2 & 0x1f) < *(uint *)(param_4 + 0x24)) {
   iVar7 = *(uint *)(param_4 + 0x24) - 1;
   *(int *)(param_4 + 0x24) = iVar7;
   *(uint *)(param_4 + 0x20) = (uint)(iVar6 * iVar7) >> 1;
  }
 }
 *param_4 = 2;
LAB_fff75d35:
 return *param_4;
}

/* @@ 0xFFF75D3E sub_FFF75D3E | 174B | ghidra | callers(1): sub_FFF7644F */
undefined * sub_FFF75D3E(char *param_1,int param_2,int param_3,uint param_4)
{
 uint uVar1;
 int iVar2;
 uint uVar3;
 uint uVar4;
 uint uVar5;
 uVar3 = *(int *)(param_1 + 0x14) + *(int *)(param_1 + 0x24) * 2;
 uVar1 = *(uint *)(param_1 + 0xc);
 if ((*param_1 == '\x01') || (*param_1 == '\x02')) {
  uVar3 = uVar3 + ((*(int *)(param_1 + 0x10) * 0x20 + (1 << (param_4 & 0x1f))) - 1U >>
          (param_4 & 0x1f));
 }
 *(uint *)(param_1 + 0x2c) = param_2 - ((*(int *)(param_1 + 0x20) + -2) * uVar1 + uVar3);
 uVar5 = *(uint *)(param_1 + 0x18);
 if (uVar5 == 0) {
  uVar5 = uVar1;
 }
 if ((*(uint *)(param_1 + 0x1c) & 2) != 0) {
  uVar3 = uVar3 + param_3;
 }
 uVar4 = uVar3;
 if (uVar5 != 0) {
  uVar4 = uVar3 / uVar5;
 }
 iVar2 = uVar3 - uVar4 * uVar5;
 if (iVar2 == 0) {
  param_1[0x30] = '\0';
  param_1[0x31] = '\0';
  param_1[0x32] = '\0';
  param_1[0x33] = '\0';
 }
 else {
  uVar5 = uVar5 - iVar2;
  *(uint *)(param_1 + 0x30) = uVar5;
  if (*(uint *)(param_1 + 0x2c) < uVar5) {
   uVar3 = ((uVar5 - *(uint *)(param_1 + 0x2c)) + uVar1) - 1;
   if (uVar1 != 0) {
    uVar3 = uVar3 / uVar1;
   }
   if (*(uint *)(param_1 + 0x20) < uVar3) {
    return &DAT_ffffb9ea;
   }
   *(uint *)(param_1 + 0x20) = *(uint *)(param_1 + 0x20) - uVar3;
   *(uint *)(param_1 + 0x2c) = *(int *)(param_1 + 0x2c) + uVar3 * uVar1;
  }
  if ((*(uint *)(param_1 + 0x1c) & 2) == 0) {
   *(uint *)(param_1 + 0x2c) = *(int *)(param_1 + 0x2c) - uVar5;
   *(uint *)(param_1 + 0x14) = *(int *)(param_1 + 0x14) + uVar5;
  }
 }
 return (undefined *)0x0;
}

/* @@ 0xFFF75DEC sub_FFF75DEC | 98B | ghidra | callers(1): sub_FFF763C8 */
undefined *
sub_FFF75DEC(undefined4 param_1,int param_2,undefined4 param_3,uint param_4,int param_5,
      undefined4 *param_6)
{
 uint uVar1;
 undefined1 *puVar2;
 uVar1 = *(uint *)(param_5 + 0xc);
 if ((param_4 - 1 & param_4) != 0) {
  return &DAT_ffffb9ea;
 }
 if ((int)param_4 < 1 << (uVar1 & 0x1f)) {
  return &DAT_ffffb9fc;
 }
 param_6[1] = param_4;
 param_6[2] = (int)param_4 >> (uVar1 & 0x1f);
 param_6[3] = param_3;
 param_6[5] = param_2;
 param_6[4] = param_1;
 param_6[6] = (&PTR_PTR_fff87f24)[(param_2 >> 8 & 0xffU) * 2];
 puVar2 = (undefined1 *)param_6[3];
 for (; param_4 != 0; param_4 = param_4 - 1) {
  *puVar2 = 0;
  puVar2 = puVar2 + 1;
 }
 *param_6 = 0;
 param_6[7] = param_5;
 return (undefined *)0x0;
}

/* @@ 0xFFF75E4E sub_FFF75E4E | 277B | ghidra | callers(3): sub_FFF761A6, sub_FFF762B6, sub_FFF763C8 */
undefined * sub_FFF75E4E(uint *param_1,uint param_2,int param_3,int *param_4)
{
 int *piVar1;
 uint uVar2;
 uint uVar3;
 undefined1 *puVar4;
 uint uVar5;
 uint uVar6;
 piVar1 = (int *)param_1[7];
 uVar5 = *param_1;
 uVar2 = piVar1[3];
 uVar3 = param_1[2];
 if ((uVar5 <= param_2) && (param_2 < uVar5 + uVar3)) {
LAB_fff75f4c:
  *param_4 = param_1[3] + (param_2 - uVar5 << (uVar2 & 0x1f));
  return (undefined *)0x0;
 }
 if (DAT_00002be0 == 0) {
  uVar5 = (**(code **)(param_1[6] + 0xc))(param_1[4],param_1[5],*piVar1 + uVar5,param_1[3],uVar3);
  DAT_00002be8 = DAT_00002be8 + uVar3;
  DAT_00002bdc = DAT_00002be8 * 0xff;
  if (DAT_00002be4 != 0) {
   DAT_00002bdc = DAT_00002bdc / DAT_00002be4;
  }
 }
 else {
  DAT_00002be4 = DAT_00002be4 + uVar3;
  uVar5 = uVar3;
 }
 if (uVar5 == uVar3) {
  puVar4 = (undefined1 *)param_1[3];
  for (uVar5 = param_1[1]; uVar5 != 0; uVar5 = uVar5 - 1) {
   *puVar4 = 0;
   puVar4 = puVar4 + 1;
  }
  uVar5 = param_2;
  if (uVar3 != 0) {
   uVar5 = param_2 / uVar3;
  }
  uVar5 = uVar5 * uVar3;
  if (param_3 == 0) {
LAB_fff75f4a:
   *param_1 = uVar5;
   goto LAB_fff75f4c;
  }
  do {
   uVar6 = *param_1 + uVar3;
   *param_1 = uVar6;
   if (uVar5 <= uVar6) goto LAB_fff75f4a;
   if (DAT_00002be0 == 0) {
    uVar6 = (**(code **)(param_1[6] + 0xc))
             (param_1[4],param_1[5],*piVar1 + uVar6,param_1[3],uVar3);
    DAT_00002be8 = DAT_00002be8 + uVar3;
    DAT_00002bdc = DAT_00002be8 * 0xff;
    if (DAT_00002be4 != 0) {
     DAT_00002bdc = DAT_00002bdc / DAT_00002be4;
    }
   }
   else {
    DAT_00002be4 = DAT_00002be4 + uVar3;
    uVar6 = uVar3;
   }
  } while (uVar6 == uVar3);
 }
 return &DAT_ffffb9ff;
}

/* @@ 0xFFF75F63 sub_FFF75F63 | 148B | ghidra | callers(1): sub_FFF762B6 */
undefined * sub_FFF75F63(int *param_1,int param_2)
{
 int *piVar1;
 undefined *puVar2;
 int iVar3;
 int iVar4;
 iVar3 = param_2 - param_1[3];
 puVar2 = (undefined *)0x0;
 if (0 < iVar3) {
  iVar4 = param_1[2];
  piVar1 = (int *)param_1[7];
  if ((uint)piVar1[1] < (uint)(*param_1 + iVar4)) {
   iVar4 = iVar3 + (1 << (piVar1[3] & 0x1fU)) + -1 >> (piVar1[3] & 0x1fU);
  }
  if (DAT_00002be0 == 0) {
   iVar3 = (**(code **)(param_1[6] + 0xc))
            (param_1[4],param_1[5],*piVar1 + *param_1,param_1[3],iVar4);
   DAT_00002be8 = DAT_00002be8 + iVar4;
   DAT_00002bdc = DAT_00002be8 * 0xff;
   if (DAT_00002be4 != 0) {
    DAT_00002bdc = DAT_00002bdc / DAT_00002be4;
   }
  }
  else {
   DAT_00002be4 = DAT_00002be4 + iVar4;
   iVar3 = iVar4;
  }
  if (iVar3 == iVar4) {
   return (undefined *)0x0;
  }
  puVar2 = &DAT_ffffb9ff;
 }
 return puVar2;
}

/* @@ 0xFFF75FF7 sub_FFF75FF7 | 306B | ghidra | callers(1): sub_FFF763C8 | strings: GR-FILE ; FAT12   ; FAT32   ; FAT16    */
void sub_FFF75FF7(undefined1 *param_1,char *param_2,undefined4 *param_3)
{
 undefined4 uVar1;
 char cVar2;
 undefined2 uVar3;
 char *pcVar4;
 char *pcVar5;
 int iVar6;
 uint uVar7;
 undefined1 uVar8;
 undefined1 *puVar9;
 cVar2 = *param_2;
 *param_1 = 0xeb;
 if (*param_2 == '\x03') {
  uVar8 = 0x58;
 }
 else {
  uVar8 = 0x3c;
 }
 param_1[1] = uVar8;
 param_1[2] = 0x90;
 pcVar4 = param_1 + 3;
 pcVar5 = "GR-FILE ";
 for (iVar6 = 8; iVar6 != 0; iVar6 = iVar6 + -1) {
  *pcVar4 = *pcVar5;
  pcVar4 = pcVar4 + 1;
  pcVar5 = pcVar5 + 1;
 }
 iVar6 = 1 << (param_3[3] & 0x1f);
 param_1[0xb] = (char)iVar6;
 param_1[0xc] = (char)((uint)iVar6 >> 8);
 param_1[0xd] = (char)*(undefined4 *)(param_2 + 0xc);
 uVar1 = *(undefined4 *)(param_2 + 0x14);
 param_1[0xe] = (char)uVar1;
 param_1[0xf] = (char)((uint)uVar1 >> 8);
 param_1[0x10] = 2;
 if (cVar2 != '\x03') {
  uVar1 = *(undefined4 *)(param_2 + 0x10);
  param_1[0x11] = (char)uVar1;
  param_1[0x12] = (char)((uint)uVar1 >> 8);
  uVar1 = *(undefined4 *)(param_2 + 0x24);
  param_1[0x16] = (char)uVar1;
  param_1[0x17] = (char)((uint)uVar1 >> 8);
 }
 uVar7 = param_3[1] - *(int *)(param_2 + 0x2c);
 uVar8 = (undefined1)(uVar7 >> 8);
 if (uVar7 < 0x10000) {
  param_1[0x13] = (char)uVar7;
  param_1[0x14] = uVar8;
 }
 else {
  param_1[0x20] = (char)uVar7;
  param_1[0x21] = uVar8;
  param_1[0x22] = (char)(uVar7 >> 0x10);
  param_1[0x23] = (char)(uVar7 >> 0x18);
 }
 param_1[0x15] = *(undefined1 *)(param_3 + 4);
 uVar3 = *(undefined2 *)(param_3 + 2);
 puVar9 = param_1 + 0x24;
 param_1[0x18] = (char)uVar3;
 param_1[0x19] = (char)((ushort)uVar3 >> 8);
 uVar3 = *(undefined2 *)((int)param_3 + 10);
 param_1[0x1a] = (char)uVar3;
 param_1[0x1b] = (char)((ushort)uVar3 >> 8);
 uVar1 = *param_3;
 param_1[0x1c] = (char)uVar1;
 param_1[0x1d] = (char)((uint)uVar1 >> 8);
 param_1[0x1e] = (char)((uint)uVar1 >> 0x10);
 param_1[0x1f] = (char)((uint)uVar1 >> 0x18);
 if (cVar2 == '\x03') {
  uVar1 = *(undefined4 *)(param_2 + 0x24);
  *puVar9 = (char)uVar1;
  param_1[0x25] = (char)((uint)uVar1 >> 8);
  param_1[0x26] = (char)((uint)uVar1 >> 0x10);
  param_1[0x27] = (char)((uint)uVar1 >> 0x18);
  *(undefined4 *)(param_1 + 0x2c) = 0x2000000;
  *(undefined4 *)(param_1 + 0x30) = 0x1000600;
  puVar9 = param_1 + 0x40;
 }
 if ((param_3[3] == 9) && ((param_3[1] == 0xb40 || (param_3[1] == 0x5a0)))) {
  uVar8 = 0;
 }
 else {
  uVar8 = 0x80;
 }
 *puVar9 = uVar8;
 puVar9[2] = 0x29;
 pcVar5 = puVar9 + 7;
 pcVar4 = param_2;
 for (iVar6 = 0xb; pcVar4 = pcVar4 + 1, iVar6 != 0; iVar6 = iVar6 + -1) {
  *pcVar5 = *pcVar4;
  pcVar5 = pcVar5 + 1;
 }
 *(undefined4 *)(puVar9 + 3) = *(undefined4 *)(param_2 + 0x28);
 pcVar4 = "FAT12   ";
 if ((cVar2 != '\x01') && (pcVar4 = "FAT32   ", cVar2 == '\x02')) {
  pcVar4 = "FAT16   ";
 }
 pcVar5 = puVar9 + 0x12;
 for (iVar6 = 8; iVar6 != 0; iVar6 = iVar6 + -1) {
  *pcVar5 = *pcVar4;
  pcVar5 = pcVar5 + 1;
  pcVar4 = pcVar4 + 1;
 }
 *(undefined2 *)(param_1 + 0x1fe) = 0x55aa;
 return;
}

/* @@ 0xFFF76129 sub_FFF76129 | 36B | ghidra | callers(3): sub_FFF7614D, sub_FFF761A6, sub_FFF762B6 */
uint sub_FFF76129(int param_1,int param_2)
{
 uint uVar1;
 for (uVar1 = 0; *(int *)(param_1 + 0xc) != 1 << (uVar1 & 0x1f); uVar1 = uVar1 + 1) {
 }
 return (*(int *)(param_1 + 0x10) * 0x20 + (1 << (uVar1 + param_2 & 0x1f))) - 1U >>
    (uVar1 + param_2 & 0x1f);
}

/* @@ 0xFFF7614D sub_FFF7614D | 89B | ghidra | callers(1): sub_FFF763C8 */
void sub_FFF7614D(undefined4 *param_1,int param_2,int param_3)
{
 uint uVar1;
 int iVar2;
 int iVar3;
 uVar1 = sub_FFF76129(param_2,param_3);
 iVar2 = uVar1 + 2;
 iVar3 = *(int *)(param_2 + 0x20) - iVar2;
 *(char *)(param_1 + 0x7a) = (char)iVar3;
 *(char *)((int)param_1 + 0x1e9) = (char)((uint)iVar3 >> 8);
 *(char *)((int)param_1 + 0x1ea) = (char)((uint)iVar3 >> 0x10);
 *(char *)((int)param_1 + 0x1eb) = (char)((uint)iVar3 >> 0x18);
 *(char *)(param_1 + 0x7b) = (char)iVar2;
 *(char *)((int)param_1 + 0x1ed) = (char)((uint)iVar2 >> 8);
 *(char *)((int)param_1 + 0x1ee) = (char)((uint)iVar2 >> 0x10);
 *(char *)((int)param_1 + 0x1ef) = (char)((uint)iVar2 >> 0x18);
 *param_1 = 0x52526141;
 param_1[0x79] = 0x72724161;
 param_1[0x7f] = &DAT_000055aa;
 return;
}

/* @@ 0xFFF761A6 sub_FFF761A6 | 272B | ghidra | callers(1): sub_FFF763C8 */
undefined * sub_FFF761A6(uint *param_1,uint param_2,char *param_3,int param_4)
{
 undefined *puVar1;
 uint uVar2;
 undefined1 *puVar3;
 undefined1 *puVar4;
 uint uVar5;
 uint uVar6;
 uint uVar7;
 undefined1 *local_1c;
 puVar1 = sub_FFF75E4E(param_1,param_2,1,(int *)&local_1c);
 if ((int)puVar1 < 0) {
  return puVar1;
 }
 puVar3 = local_1c + 1;
 *local_1c = *(undefined1 *)(param_4 + 0x10);
 puVar4 = local_1c + 2;
 if (*param_3 != '\x01') {
  if (*param_3 != '\x02') {
   *puVar3 = 0xff;
   *puVar4 = 0xff;
   local_1c[3] = 0xff;
   local_1c[4] = 0xff;
   local_1c[5] = 0xff;
   puVar3 = local_1c + 7;
   local_1c[6] = 0xff;
   local_1c = local_1c + 8;
   *puVar3 = 0xf;
   uVar7 = *(uint *)(param_4 + 0xc);
   uVar2 = sub_FFF76129((int)param_3,uVar7);
   uVar6 = (1 << (uVar7 & 0x1f)) / 4;
   uVar5 = 2;
   uVar7 = uVar6;
   while( true ) {
    do {
     uVar2 = uVar2 - 1;
     if (uVar2 == 0) {
      *local_1c = 0xff;
      local_1c[1] = 0xff;
      local_1c[2] = 0xff;
      local_1c[3] = 0xf;
      return (undefined *)0x0;
     }
     uVar5 = uVar5 + 1;
     *local_1c = (char)uVar5;
     local_1c[1] = (char)(uVar5 >> 8);
     local_1c[2] = (char)(uVar5 >> 0x10);
     local_1c[3] = (char)(uVar5 >> 0x18);
     local_1c = local_1c + 4;
    } while (uVar5 < uVar7);
    param_2 = param_2 + 1;
    puVar1 = sub_FFF75E4E(param_1,param_2,1,(int *)&local_1c);
    if ((int)puVar1 < 0) break;
    uVar7 = uVar7 + uVar6;
   }
   return puVar1;
  }
  *puVar3 = 0xff;
  puVar3 = puVar4;
  puVar4 = local_1c + 3;
 }
 *puVar3 = 0xff;
 *puVar4 = 0xff;
 return (undefined *)0x0;
}

