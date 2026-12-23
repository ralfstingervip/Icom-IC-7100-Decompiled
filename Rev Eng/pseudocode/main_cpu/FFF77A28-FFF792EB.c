/* @@ 0xFFF77A28 sub_FFF77A28 | 289B | ghidra | callers(4): sub_FFF72066, sub_FFF730B0, sub_FFF7700C, sub_FFF772ED | strings: GRP_FS: write failed(dev:0x%x blk:0x%x b */
undefined * sub_FFF77A28(int *param_1)
{
 int *piVar1;
 undefined4 *puVar2;
 byte bVar3;
 uint uVar4;
 uint *puVar5;
 undefined *puVar6;
 uint uVar7;
 int iVar8;
 undefined *puVar9;
 piVar1 = (int *)*param_1;
 if ((*piVar1 >> 8 & 0xffU) != 0) {
  return &DAT_ffffb9fa;
 }
 puVar2 = (undefined4 *)piVar1[3];
 uVar4 = (uint)*(byte *)(puVar2 + 0x11);
 if ((*(ushort *)(piVar1 + 2) & 1) == 0) {
  bVar3 = *(byte *)((int)puVar2 + 0x46);
  uVar7 = puVar2[0x13];
 }
 else {
  bVar3 = *(byte *)((int)puVar2 + 0x45);
  uVar7 = puVar2[0x12];
 }
 uVar7 = (piVar1[4] << (bVar3 - uVar4 & 0x1f)) + (uVar7 >> (uVar4 & 0x1f));
 puVar9 = (undefined *)((param_1[2] + (1 << (uVar4 & 0x1f))) - 1U >> (uVar4 & 0x1f));
 if ((puVar2[0xf] == 0) || (uVar7 < (uint)puVar2[0xf])) {
  iVar8 = uVar7 + puVar2[0x10];
  puVar6 = sub_FFF778DB(puVar2,iVar8,puVar9,2);
  puVar5 = DAT_00002bec;
  while (DAT_00002bec = puVar5, puVar6 == (undefined *)0x0) {
   sub_FFF77385(param_1);
   if ((*(ushort *)(piVar1 + 2) & 0x400) == 0) {
    sub_FFF773A0(param_1,0);
LAB_fff77b3c:
    return (undefined *)param_1[2];
   }
   sub_FFF7A54B(*puVar5);
   puVar6 = sub_FFF79DEA(puVar2[0xe],*piVar1,iVar8,(byte *)piVar1[6],puVar9);
   sub_FFF7A535(*puVar5);
   sub_FFF773A0(param_1,0);
   if (puVar6 == puVar9) {
    *(ushort *)(piVar1 + 2) = *(ushort *)(piVar1 + 2) & 0xf3df;
    goto LAB_fff77b3c;
   }
   puVar6 = sub_FFF778DB(puVar2,iVar8,puVar9,0x12);
   puVar5 = DAT_00002bec;
  }
 }
 sub_FFF7A5CA();
 *(byte *)(piVar1 + 2) = *(byte *)(piVar1 + 2) | 8;
 return &DAT_ffffb9ff;
}

/* @@ 0xFFF77B49 sub_FFF77B49 | 259B | ghidra | callers(2): sub_FFF72823, sub_FFF736DD | strings: read; write; GRP_FS: %s failed(dev:0x%x blk:0x%x blk_ */
undefined *
sub_FFF77B49(int *param_1,int param_2,undefined4 param_3,undefined4 param_4,uint param_5,int param_6
      )
{
 byte bVar1;
 uint uVar2;
 uint *puVar3;
 undefined *puVar4;
 uint uVar5;
 code *pcVar6;
 int iVar7;
 puVar3 = DAT_00002bec;
 if ((*param_1 >> 8 & 0xffU) != 0) {
  return &DAT_ffffb9fa;
 }
 uVar2 = (uint)*(byte *)(param_1 + 0x11);
 if (param_6 == 1) {
  uVar5 = (uint)param_1[0x12] >> (uVar2 & 0x1f);
  bVar1 = *(byte *)((int)param_1 + 0x45);
 }
 else {
  uVar5 = (uint)param_1[0x13] >> (uVar2 & 0x1f);
  bVar1 = *(byte *)((int)param_1 + 0x46);
 }
 iVar7 = (param_2 << (bVar1 - uVar2 & 0x1f)) + param_1[0x10] + uVar5;
 puVar4 = sub_FFF778DB(param_1,iVar7,param_4,param_5);
 if (puVar4 == (undefined *)0x0) {
  do {
   sub_FFF7A54B(*puVar3);
   if ((param_5 & 2) == 0) {
    pcVar6 = sub_FFF79DAF;
   }
   else {
    pcVar6 = sub_FFF79DEA;
   }
   puVar4 = (undefined *)(*pcVar6)(param_1[0xe],*param_1,iVar7,param_3,param_4);
   sub_FFF7A535(*puVar3);
   if (-1 < (int)puVar4) {
    return puVar4;
   }
   puVar4 = sub_FFF778DB(param_1,iVar7,param_4,param_5 | 0x10);
  } while (puVar4 == (undefined *)0x0);
 }
 sub_FFF7A5CA();
 return &DAT_ffffb9ff;
}

/* @@ 0xFFF77C4C sub_FFF77C4C | 94B | ghidra | callers(1): sub_FFF77CE9 */
undefined * sub_FFF77C4C(undefined4 *param_1,int param_2,uint param_3)
{
 int *piVar1;
 undefined *puVar2;
 int extraout_R2;
 int extraout_R2_00;
 int iVar3;
 int extraout_R2_01;
 uint uVar4;
 uint extraout_R3;
 uint extraout_R3_00;
 uint uVar5;
 uint extraout_R3_01;
 int *piVar6;
 uVar4 = param_3 & 2;
 iVar3 = param_2;
 uVar5 = uVar4;
LAB_fff77c58:
 piVar6 = (int *)*param_1;
 do {
  if (piVar6 == (int *)0x0) {
   return (undefined *)0x0;
  }
  piVar1 = (int *)piVar6[7];
  if (param_2 == *piVar6) {
   if (0 < piVar6[1]) {
    *(byte *)(piVar6 + 2) = *(byte *)(piVar6 + 2) | 0x80;
    sub_FFF76EA5(piVar6);
    iVar3 = extraout_R2;
    uVar5 = extraout_R3;
    goto LAB_fff77c58;
   }
   if (((*(ushort *)(piVar6 + 2) & 0x400) == 0) ||
    (((*(ushort *)(piVar6 + 2) & 0x800) != 0 && (uVar4 != 0)))) {
    if ((param_3 & 3) == 0) goto LAB_fff77c9c;
   }
   else {
    puVar2 = sub_FFF7700C((int)piVar6);
    iVar3 = extraout_R2_00;
    uVar5 = extraout_R3_00;
    if (puVar2 == (undefined *)0x0) goto LAB_fff77c58;
    if (uVar4 == 0) {
     return &DAT_ffffb9ff;
    }
   }
   sub_FFF7724A(piVar6,iVar3,uVar5);
   iVar3 = extraout_R2_01;
   uVar5 = extraout_R3_01;
  }
LAB_fff77c9c:
  piVar6 = piVar1;
 } while( true );
}

/* @@ 0xFFF77CAA sub_FFF77CAA | 63B | ghidra | callers(3): sub_FFF774B3, sub_FFF7949F, sub_FFF797BA */
undefined * sub_FFF77CAA(undefined4 *param_1,int param_2,uint param_3)
{
 undefined *puVar1;
 int *piVar2;
 piVar2 = (int *)*param_1;
 while( true ) {
  if (piVar2 == (int *)0x0) {
   return (undefined *)0x0;
  }
  if (((-1 < *piVar2) &&
    (((param_2 < 0 || (*piVar2 == param_2)) && ((*(ushort *)(piVar2 + 2) & 0x400) != 0)))) &&
   ((((*(ushort *)(piVar2 + 2) & 0x800) == 0 || ((param_3 & 1) != 0)) &&
    (puVar1 = sub_FFF7700C((int)piVar2), puVar1 != (undefined *)0x0)))) break;
  piVar2 = (int *)piVar2[7];
 }
 return &DAT_ffffb9ff;
}

/* @@ 0xFFF77CE9 sub_FFF77CE9 | 41B | ghidra | callers(2): sub_FFF730B0, sub_FFF78653 */
undefined * sub_FFF77CE9(int param_1,uint param_2)
{
 int iVar1;
 undefined *puVar2;
 iVar1 = DAT_00002bec;
 puVar2 = sub_FFF77C4C((undefined4 *)(DAT_00002bec + 0x24),param_1,param_2);
 if (puVar2 == (undefined *)0x0) {
  puVar2 = sub_FFF77C4C((undefined4 *)(iVar1 + 0x1c),param_1,param_2);
 }
 return puVar2;
}

/* @@ 0xFFF77D12 sub_FFF77D12 | 72B | ghidra | callers(2): sub_FFF76DE7, sub_FFF792EB */
undefined4 sub_FFF77D12(int param_1,undefined4 param_2)
{
 int iVar1;
 int iVar2;
 iVar2 = DAT_00002bec;
 iVar1 = *(int *)(param_1 + 4);
 if (iVar1 != 0) {
  while ((*(ushort *)(iVar1 + 2) & 1) != 0) {
   *(ushort *)(iVar1 + 2) = *(ushort *)(iVar1 + 2) | 0x8000;
   sub_FFF76EA5(iVar1);
  }
  sub_FFF7762D(iVar1,0,param_2);
 }
 *(int *)(*(int *)(param_1 + 0xc) + 0xc) = *(int *)(*(int *)(param_1 + 0xc) + 0xc) + -1;
 *(undefined4 *)(param_1 + 0xc) = 0;
 *(undefined2 *)(param_1 + 2) = 0;
 *(undefined4 *)(param_1 + 4) = *(undefined4 *)(iVar2 + 0x38);
 *(int *)(iVar2 + 0x38) = param_1;
 return 0;
}

/* @@ 0xFFF77D5A sub_FFF77D5A | 64B | ghidra | callers(1): sub_FFF78653 */
void sub_FFF77D5A(int param_1)
{
 int iVar1;
 uint uVar2;
 uint uVar3;
 uVar2 = *(uint *)(DAT_00002bec + 0x34);
 uVar3 = uVar2 + 0x100;
 for (; uVar2 < uVar3; uVar2 = uVar2 + 0x10) {
  if (((*(short *)(uVar2 + 2) != 0) && (iVar1 = *(int *)(uVar2 + 4), iVar1 != 0)) &&
   (param_1 == *(int *)(iVar1 + 0xc))) {
   sub_FFF77628(iVar1,1);
   *(undefined4 *)(uVar2 + 4) = 0;
  }
 }
 return;
}

/* @@ 0xFFF77D9A sub_FFF77D9A | 103B | ghidra | callers(6): sub_FFF61296, sub_FFF78142, sub_FFF781EA, sub_FFF782BC, sub_FFF792EB */
undefined * sub_FFF77D9A(int param_1,uint param_2,int *param_3)
{
 int iVar1;
 int iVar2;
 undefined *puVar3;
 int iVar4;
 iVar4 = DAT_00002bec;
 *param_3 = 0;
 if ((((param_1 < 0) || (0xf < param_1)) ||
   (iVar4 = *(int *)(iVar4 + 0x34) + param_1 * 0x10, *(short *)(iVar4 + 2) == 0)) ||
  ((*(int **)(iVar4 + 0xc) == (int *)0x0 ||
   (iVar1 = **(int **)(iVar4 + 0xc), iVar2 = sub_FFF7A551(), iVar1 != iVar2)))) {
  return &DAT_ffffb9fe;
 }
 if ((*(ushort *)(iVar4 + 2) & param_2) != param_2) {
  return &DAT_ffffb9f9;
 }
 if ((*(int *)(iVar4 + 4) != 0) || (puVar3 = &DAT_ffffb9f1, param_2 == 0)) {
  *param_3 = iVar4;
  puVar3 = (undefined *)0x0;
 }
 return puVar3;
}

/* @@ 0xFFF77E01 sub_FFF77E01 | 165B | ghidra | callers(14): sub_FFF60E76, sub_FFF610AE, sub_FFF76584, sub_FFF76841, sub_FFF78395 */
undefined * sub_FFF77E01(char *param_1)
{
 byte bVar1;
 byte bVar2;
 char cVar3;
 undefined *puVar4;
 char *pcVar5;
 byte *pbVar6;
 byte *pbVar7;
 int iVar8;
 uint uVar9;
 int iVar10;
 undefined **ppuVar11;
 uint uVar12;
 uint uVar13;
 bool bVar14;
 bool bVar15;
 undefined4 uStack_28;
 byte local_24 [16];
 uVar13 = 0;
 uStack_28 = 0xfff77e13;
 puVar4 = sub_FFF7A588((char *)local_24,param_1,0x10);
 uVar12 = 0;
 uVar9 = 0;
 if (puVar4 == (undefined *)0x0) {
  for (ppuVar11 = &PTR_DAT_fff87f20; pcVar5 = *ppuVar11, pcVar5 != (char *)0x0;
    ppuVar11 = ppuVar11 + 2) {
   iVar8 = -1;
   do {
    if (iVar8 == 0) break;
    cVar3 = *pcVar5;
    pcVar5 = pcVar5 + 1;
    iVar8 = iVar8 + -1;
   } while (cVar3 != '\0');
   iVar10 = -iVar8 + -2;
   pbVar6 = *ppuVar11;
   bVar14 = false;
   if (iVar10 == 0) {
    iVar10 = 0;
   }
   else {
    bVar15 = false;
    pbVar7 = local_24;
    while (iVar10 != 0) {
     bVar1 = *pbVar6;
     bVar2 = *pbVar7;
     pbVar6 = pbVar6 + 1;
     pbVar7 = pbVar7 + 1;
     iVar10 = iVar10 + -1;
     bVar14 = bVar2 <= bVar1;
     bVar15 = bVar1 == bVar2;
     if ((bVar1 != bVar2) || (bVar1 == 0)) break;
    }
    iVar10 = (uint)bVar14 - (uint)(!bVar14 || bVar15);
   }
   if (iVar10 == 0) {
    for (pbVar6 = local_24 + -iVar8 + -2;
      (iVar8 = (int)(char)*pbVar6, 0x2f < iVar8 && (iVar8 < 0x3a)); pbVar6 = pbVar6 + 1) {
     uVar12 = (uVar12 * 10 + iVar8) - 0x30;
    }
    if ((iVar8 < 0x61) || (0x6f < iVar8)) {
     if (iVar8 == 0x2a) {
      uVar9 = 0xf;
      goto LAB_fff77e80;
     }
    }
    else {
     uVar9 = (int)(char)*pbVar6 - 0x61;
LAB_fff77e80:
     iVar8 = (int)(char)pbVar6[1];
    }
    if (iVar8 == 0) {
     return (undefined *)((uVar9 & 0xf) << 4 | uVar12 & 0xf | (uVar13 & 0xff) << 8);
    }
   }
   uVar13 = uVar13 + 1;
  }
  puVar4 = &DAT_ffffb9fa;
 }
 return puVar4;
}

/* @@ 0xFFF77EA6 sub_FFF77EA6 | 65B | ghidra | callers(2): sub_FFF78395, sub_FFF79885 */
undefined * sub_FFF77EA6(char *param_1,undefined4 *param_2)
{
 char cVar1;
 char cVar2;
 undefined *puVar3;
 char *pcVar4;
 char *pcVar5;
 int iVar6;
 undefined **ppuVar7;
 bool bVar8;
 char acStack_1c [16];
 *param_2 = 0;
 puVar3 = sub_FFF7A588(acStack_1c,param_1,0x10);
 if (puVar3 == (undefined *)0x0) {
  ppuVar7 = &PTR_DAT_fff87f34;
  while( true ) {
   pcVar5 = *ppuVar7;
   puVar3 = &DAT_ffffb9f8;
   if (pcVar5 == (char *)0x0) break;
   iVar6 = -1;
   bVar8 = false;
   pcVar4 = acStack_1c;
   while (iVar6 != 0) {
    cVar1 = *pcVar4;
    cVar2 = *pcVar5;
    pcVar4 = pcVar4 + 1;
    pcVar5 = pcVar5 + 1;
    iVar6 = iVar6 + -1;
    bVar8 = cVar1 == cVar2;
    if ((cVar1 != cVar2) || (cVar1 == '\0')) break;
   }
   if (bVar8) {
    *param_2 = ppuVar7;
    return (undefined *)0x0;
   }
   ppuVar7 = ppuVar7 + 2;
  }
 }
 return puVar3;
}

/* @@ 0xFFF77EE7 sub_FFF77EE7 | 50B | ghidra | callers(6): sub_FFF60D5A, sub_FFF737F4, sub_FFF738C0, sub_FFF7563D, sub_FFF78801 */
void sub_FFF77EE7(int param_1)
{
 int local_8;
 local_8 = *(int *)(param_1 + 0x20);
 sub_FFF7A5B1(&local_8);
 if (((*(ushort *)(*(int *)(param_1 + 0x34) + 4) & 2) == 0) ||
  (local_8 / 0x15180 != *(int *)(param_1 + 0x20) / 0x15180)) {
  *(byte *)(param_1 + 3) = *(byte *)(param_1 + 3) | 2;
 }
 *(int *)(param_1 + 0x20) = local_8;
 return;
}

/* @@ 0xFFF77F19 sub_FFF77F19 | 144B | ghidra | callers(4): sub_FFF5DD10, sub_FFF639A5, sub_FFF63BCD, sub_FFF78801 */
undefined * sub_FFF77F19(int *param_1,undefined1 *param_2,int param_3)
{
 undefined *puVar1;
 undefined1 *puVar2;
 undefined1 *puVar3;
 int iVar4;
 byte bVar5;
 int iVar6;
 byte *pbVar7;
 for (pbVar7 = (byte *)*param_1;
   ((bVar5 = *pbVar7, bVar5 == 0x2f || (bVar5 == 0x5c)) || (bVar5 == 0x20)); pbVar7 = pbVar7 + 1)
 {
 }
 *param_1 = (int)pbVar7;
 bVar5 = *pbVar7;
 if (bVar5 == 0) {
  return (undefined *)0x0;
 }
 while (((bVar5 != 0 && (bVar5 != 0x2f)) && (bVar5 != 0x5c))) {
  iVar6 = sub_FFF7A5BE(pbVar7);
  if (iVar6 < 1) {
   return &DAT_ffffb9ee;
  }
  pbVar7 = pbVar7 + iVar6;
  bVar5 = *pbVar7;
 }
 puVar3 = (undefined1 *)*param_1;
 iVar6 = (int)pbVar7 - (int)puVar3;
 puVar1 = &DAT_ffffb9f4;
 if (iVar6 <= param_3 + -1) {
  puVar2 = param_2;
  for (iVar4 = iVar6; iVar4 != 0; iVar4 = iVar4 + -1) {
   *puVar2 = *puVar3;
   puVar2 = puVar2 + 1;
   puVar3 = puVar3 + 1;
  }
  param_2[iVar6] = 0;
  for (; ((bVar5 = *pbVar7, bVar5 == 0x2f || (bVar5 == 0x5c)) || (bVar5 == 0x20));
    pbVar7 = pbVar7 + 1) {
  }
  *param_1 = (int)pbVar7;
  puVar1 = (undefined *)0x1;
  if (*pbVar7 != 0) {
   puVar1 = (undefined *)0x2;
  }
 }
 return puVar1;
}

/* @@ 0xFFF77FA9 sub_FFF77FA9 | 39B | ghidra | callers(5): sub_FFF78653, sub_FFF79684, sub_FFF796BD, sub_FFF796FC, sub_FFF797BA */
int * sub_FFF77FA9(int *param_1,int param_2)
{
 int *piVar1;
 while (((piVar1 = (int *)0x0, param_1 != (int *)0x0 && (piVar1 = param_1, param_2 != *param_1)) &&
    (((int *)param_1[6] == (int *)0x0 ||
     (piVar1 = sub_FFF77FA9((int *)param_1[6],param_2), piVar1 == (int *)0x0))))) {
  param_1 = (int *)param_1[7];
 }
 return piVar1;
}

/* @@ 0xFFF77FD0 sub_FFF77FD0 | 125B | ghidra | callers(2): sub_FFF78395, sub_FFF78782 */
int sub_FFF77FD0(int param_1,int *param_2,int *param_3)
{
 int iVar1;
 byte bVar2;
 byte bVar3;
 byte *pbVar4;
 byte *pbVar5;
 int iVar6;
 int iVar7;
 int iVar8;
 byte *pbVar9;
 int iVar10;
 bool bVar11;
 bool bVar12;
 pbVar9 = (byte *)*param_2;
 iVar6 = -1;
 pbVar4 = pbVar9;
 do {
  if (iVar6 == 0) break;
  bVar3 = *pbVar4;
  pbVar4 = pbVar4 + 1;
  iVar6 = iVar6 + -1;
 } while (bVar3 != 0);
 iVar10 = 0;
 do {
  iVar8 = param_1;
  iVar7 = 0;
  if ((iVar8 == 0) || (iVar1 = (int)*(short *)(iVar8 + 6), -2 - iVar6 < iVar1)) goto LAB_fff78041;
  pbVar4 = (byte *)(iVar8 + 0x24);
  bVar11 = true;
  if (iVar1 == 0) {
   iVar7 = 0;
  }
  else {
   bVar12 = false;
   pbVar5 = pbVar9;
   iVar7 = iVar1;
   while (iVar7 != 0) {
    bVar3 = *pbVar4;
    bVar2 = *pbVar5;
    pbVar4 = pbVar4 + 1;
    pbVar5 = pbVar5 + 1;
    iVar7 = iVar7 + -1;
    bVar11 = bVar2 <= bVar3;
    bVar12 = bVar3 == bVar2;
    if ((bVar3 != bVar2) || (bVar3 == 0)) break;
   }
   iVar7 = (uint)bVar11 - (uint)(!bVar11 || bVar12);
  }
  if ((iVar7 == 0) &&
   ((((*(int *)(iVar8 + 0x34) == 0 || (bVar3 = pbVar9[iVar1], bVar3 == 0)) || (bVar3 == 0x2f))
    || (bVar3 == 0x5c)))) {
   for (pbVar9 = pbVar9 + iVar1; (*pbVar9 == 0x2f || (iVar7 = iVar8, *pbVar9 == 0x5c));
     pbVar9 = pbVar9 + 1) {
   }
LAB_fff78041:
   *param_2 = (int)pbVar9;
   if (param_3 != (int *)0x0) {
    *param_3 = iVar10;
   }
   return iVar7;
  }
  param_1 = *(int *)(iVar8 + 0x1c);
  iVar10 = iVar8;
 } while( true );
}

/* @@ 0xFFF7804D sub_FFF7804D | 27B | ghidra | callers(4): sub_FFF78326, sub_FFF789CE, sub_FFF78E48, sub_FFF7945D */
int sub_FFF7804D(int param_1)
{
 int iVar1;
 iVar1 = *(int *)(*(int *)(param_1 + 0x34) + 0x18);
 while( true ) {
  if (iVar1 == 0) {
   return 0;
  }
  if (param_1 == *(int *)(iVar1 + 0x34)) break;
  iVar1 = *(int *)(iVar1 + 0x1c);
 }
 *(int *)(iVar1 + 8) = *(int *)(iVar1 + 8) + 1;
 return iVar1;
}

/* @@ 0xFFF78068 sub_FFF78068 | 49B | ghidra | callers(16): sub_FFF5FEE6, sub_FFF60D5A, sub_FFF78105, sub_FFF78395, sub_FFF78653 */
undefined * sub_FFF78068(int param_1)
{
 uint uVar1;
 int iVar2;
 iVar2 = DAT_00002bec;
 while( true ) {
  uVar1 = *(uint *)(iVar2 + 4);
  if ((uVar1 & 1) == 0) {
   if (param_1 != 0) {
    *(uint *)(iVar2 + 4) = uVar1 | 1;
   }
   return (undefined *)0x0;
  }
  if (param_1 != 0) break;
  *(uint *)(iVar2 + 4) = uVar1 | 0x400;
  sub_FFF76EA5(iVar2);
 }
 return &DAT_ffffb9f5;
}

/* @@ 0xFFF78099 sub_FFF78099 | 25B | ghidra | callers(3): sub_FFF78105, sub_FFF78395, sub_FFF78653 */
void sub_FFF78099(undefined4 param_1)
{
 uint uVar1;
 int iVar2;
 iVar2 = DAT_00002bec;
 uVar1 = *(uint *)(DAT_00002bec + 4);
 *(uint *)(DAT_00002bec + 4) = uVar1 & 0xfffffffe;
 if ((uVar1 & 0x400) == 0) {
  return;
 }
 *(uint *)(iVar2 + 4) = uVar1 & 0xfffffbfe;
 sub_FFF76F15(iVar2);
 return;
}

/* @@ 0xFFF780B2 sub_FFF780B2 | 83B | ghidra | callers(2): sub_FFF78105, sub_FFF78395 */
int sub_FFF780B2(uint *param_1,uint param_2)
{
 uint uVar1;
 int iVar2;
 while( true ) {
  if (param_1 == (uint *)0x0) {
   return 0;
  }
  uVar1 = *param_1;
  if ((uVar1 == param_2) ||
   (((uVar1 & 0xff0f) == (param_2 & 0xff0f) &&
    ((((int)uVar1 >> 4 & 0xfU) == 0xf || (((int)param_2 >> 4 & 0xfU) == 0xf)))))) break;
  if (((uint *)param_1[6] != (uint *)0x0) &&
   (iVar2 = sub_FFF780B2((uint *)param_1[6],param_2), iVar2 != 0)) {
   return iVar2;
  }
  param_1 = (uint *)param_1[7];
 }
 return 1;
}

/* @@ 0xFFF78105 sub_FFF78105 | 61B | ghidra | callers(2): sub_FFF76584, sub_FFF7A315 */
int sub_FFF78105(uint param_1)
{
 uint *puVar1;
 int iVar2;
 undefined *puVar3;
 puVar1 = DAT_00002bec;
 iVar2 = 0;
 if (DAT_00002bec != (uint *)0x0) {
  sub_FFF7A535(*DAT_00002bec);
  puVar3 = sub_FFF78068(1);
  if (puVar3 == (undefined *)0x0) {
   iVar2 = sub_FFF780B2((uint *)puVar1[3],param_1);
   sub_FFF78099(iVar2);
  }
  else {
   iVar2 = 1;
  }
  sub_FFF7A54B(*puVar1);
 }
 return iVar2;
}

/* @@ 0xFFF78142 sub_FFF78142 | 168B | ghidra | callers(2): sub_FFF60DEC, sub_FFF60DFF */
undefined * sub_FFF78142(int param_1,undefined *param_2,int param_3)
{
 int iVar1;
 int iVar2;
 uint uVar3;
 uint uVar4;
 undefined *puVar5;
 undefined *puVar6;
 int local_28;
 uint *local_24;
 local_24 = DAT_00002bec;
 sub_FFF7A535(*DAT_00002bec);
 puVar5 = sub_FFF77D9A(param_1,4,&local_28);
 if (puVar5 != (undefined *)0x0) {
LAB_fff781c0:
  sub_FFF7A54B(*local_24);
  return puVar5;
 }
 puVar6 = (undefined *)0x0;
 iVar1 = *(int *)(local_28 + 4);
 iVar2 = *(int *)(iVar1 + 0x34);
 uVar3 = (uint)*(byte *)(iVar2 + 0x46);
 do {
  if (param_3 <= (int)puVar6) {
LAB_fff781dd:
   sub_FFF7A54B(*local_24);
   return puVar6;
  }
  uVar4 = *(uint *)(local_28 + 8);
  sub_FFF773E7(iVar1);
  puVar5 = (undefined *)
      (**(code **)(*(int *)(iVar2 + 0x10) + 0x14))
           (iVar1,(int)uVar4 >> (uVar3 & 0x1f),uVar4 & (1 << (uVar3 & 0x1f)) - 1U,
            param_2,param_3 - (int)puVar6,*(ushort *)(local_28 + 2) & 0x2000);
  sub_FFF7741B(iVar1);
  if ((int)puVar5 < 1) {
   if (puVar5 != (undefined *)0x0) goto LAB_fff781c0;
   goto LAB_fff781dd;
  }
  param_2 = param_2 + (int)puVar5;
  puVar6 = puVar6 + (int)puVar5;
  *(undefined **)(local_28 + 8) = puVar5 + *(int *)(local_28 + 8);
 } while( true );
}

/* @@ 0xFFF781EA sub_FFF781EA | 210B | ghidra | callers(1): sub_FFF60E50 */
undefined * sub_FFF781EA(int param_1,undefined *param_2,int param_3)
{
 int iVar1;
 undefined4 *puVar2;
 byte bVar3;
 uint uVar4;
 undefined *puVar5;
 undefined *puVar6;
 int local_28;
 uint *local_24;
 local_24 = DAT_00002bec;
 sub_FFF7A535(*DAT_00002bec);
 puVar5 = sub_FFF77D9A(param_1,2,&local_28);
 if (puVar5 == (undefined *)0x0) {
  iVar1 = *(int *)(local_28 + 4);
  puVar2 = *(undefined4 **)(iVar1 + 0x34);
  puVar6 = sub_FFF778DB(puVar2,0,0,4);
  puVar5 = &DAT_ffffb9ff;
  if (puVar6 == (undefined *)0x0) {
   bVar3 = *(byte *)((int)puVar2 + 0x46);
   if ((*(ushort *)(local_28 + 2) & 8) != 0) {
    *(undefined4 *)(local_28 + 8) = *(undefined4 *)(iVar1 + 0x14);
   }
   puVar6 = (undefined *)0x0;
   do {
    if (param_3 <= (int)puVar6) {
LAB_fff782af:
     sub_FFF7A54B(*local_24);
     return puVar6;
    }
    uVar4 = *(uint *)(local_28 + 8);
    sub_FFF773E7(iVar1);
    puVar5 = (undefined *)
        (**(code **)(puVar2[4] + 0x18))
             (iVar1,(int)uVar4 >> (bVar3 & 0x1f),uVar4 & (1 << (bVar3 & 0x1f)) - 1U,
              param_2,param_3 - (int)puVar6,*(ushort *)(local_28 + 2) & 0x2000);
    sub_FFF7741B(iVar1);
    if ((int)puVar5 < 1) {
     if (((puVar5 != &DAT_ffffb9ef) || (puVar6 == (undefined *)0x0)) &&
      (puVar5 != (undefined *)0x0)) break;
     goto LAB_fff782af;
    }
    param_2 = param_2 + (int)puVar5;
    puVar6 = puVar6 + (int)puVar5;
    *(undefined **)(local_28 + 8) = puVar5 + *(int *)(local_28 + 8);
   } while( true );
  }
 }
 sub_FFF7A54B(*local_24);
 return puVar5;
}

/* @@ 0xFFF782BC sub_FFF782BC | 106B | ghidra | callers(2): sub_FFF60DFF, sub_FFF60E63 */
undefined * sub_FFF782BC(int param_1,int param_2,int param_3)
{
 uint *puVar1;
 undefined *puVar2;
 int local_14;
 puVar1 = DAT_00002bec;
 sub_FFF7A535(*DAT_00002bec);
 puVar2 = sub_FFF77D9A(param_1,0,&local_14);
 if (puVar2 == (undefined *)0x0) {
  if (param_3 != 0) {
   if (param_3 == 1) {
    if ((*(ushort *)(local_14 + 2) & 8) != 0) {
     *(undefined4 *)(local_14 + 8) = *(undefined4 *)(*(int *)(local_14 + 4) + 0x14);
    }
    param_2 = param_2 + *(int *)(local_14 + 8);
   }
   else {
    if (param_3 != 2) {
     puVar2 = &DAT_ffffb9ea;
     goto LAB_fff7831b;
    }
    param_2 = param_2 + *(int *)(*(int *)(local_14 + 4) + 0x14);
   }
  }
  puVar2 = (undefined *)((uint)(-1 < param_2) * param_2);
  *(undefined **)(local_14 + 8) = puVar2;
 }
LAB_fff7831b:
 sub_FFF7A54B(*puVar1);
 return puVar2;
}

/* @@ 0xFFF78326 sub_FFF78326 | 111B | ghidra | callers(6): sub_FFF5FEE6, sub_FFF60D5A, sub_FFF78395, sub_FFF78A9E, sub_FFF790A0 */
undefined *
sub_FFF78326(int *param_1,int param_2,undefined4 param_3,undefined4 param_4,undefined4 param_5,
      int *param_6,undefined4 param_7)
{
 int iVar1;
 undefined *puVar2;
 puVar2 = (undefined *)0x0;
 iVar1 = *param_1;
 while ((iVar1 != 0 &&
    (puVar2 = (undefined *)
         (**(code **)(*(int *)(iVar1 + 0x10) + 0xc))
              (iVar1,param_2,param_3,param_4,param_5,param_6,param_7),
    puVar2 == (undefined *)0x2))) {
  *(int *)(iVar1 + 8) = *(int *)(iVar1 + 8) + -1;
  if ((*(ushort *)(*param_6 + 2) & 0x10) == 0) {
   iVar1 = sub_FFF7804D(*param_6);
   param_2 = 0;
  }
  else {
   param_2 = *(int *)(iVar1 + 0x34);
   iVar1 = *(int *)(param_2 + 0x34);
   *(int *)(iVar1 + 8) = *(int *)(iVar1 + 8) + 1;
  }
  sub_FFF77628(*param_6,2);
 }
 if (iVar1 == 0) {
  puVar2 = &DAT_ffffb9fd;
 }
 *param_1 = iVar1;
 return puVar2;
}

/* @@ 0xFFF78395 sub_FFF78395 | 702B | ghidra | callers(3): sub_FFF6104A, sub_FFF79B1D, sub_FFF7A5F7 */
char * sub_FFF78395(char *param_1,char *param_2,char *param_3,uint param_4)
{
 uint uVar1;
 byte *pbVar2;
 uint *puVar3;
 char *pcVar4;
 char *pcVar5;
 char *pcVar6;
 undefined1 *puVar7;
 undefined4 uVar8;
 int iVar9;
 ushort uVar10;
 char cVar12;
 short sVar11;
 undefined4 *puVar13;
 undefined4 *puVar14;
 bool bVar15;
 char *local_84;
 char local_80 [4];
 int local_7c;
 int local_78;
 undefined1 auStack_74 [56];
 undefined1 auStack_3c [20];
 int local_28;
 undefined1 local_24 [3];
 undefined1 uStack_21;
 undefined4 local_20;
 puVar3 = DAT_00002bec;
 puVar13 = (undefined4 *)0x0;
 local_78 = 0;
 local_84 = param_2;
 pcVar4 = sub_FFF7A588(local_80,param_2,4);
 if (pcVar4 != (char *)0x0) {
  return pcVar4;
 }
 local_84 = local_80;
 pcVar4 = sub_FFF77E01(param_1);
 if ((int)pcVar4 < 0) {
  return pcVar4;
 }
 pcVar5 = sub_FFF77EA6(param_3,&local_7c);
 if (pcVar5 != (char *)0x0) {
  return pcVar5;
 }
 sub_FFF7A535(*puVar3);
 pcVar5 = sub_FFF78068(1);
 if (pcVar5 != (char *)0x0) goto LAB_fff78629;
 puVar14 = (undefined4 *)puVar3[2];
 if (puVar14 == (undefined4 *)0x0) {
  pcVar6 = (char *)0x0;
  pcVar5 = &DAT_ffffb9f7;
  puVar14 = puVar13;
 }
 else {
  bVar15 = (param_4 & 1) != 0;
  puVar3[2] = puVar14[7];
  *puVar14 = pcVar4;
  *(ushort *)(puVar14 + 1) = (ushort)bVar15;
  if ((param_4 & 0x10) == 0) {
   if ((param_4 & 0x20) != 0) {
    uVar10 = bVar15 | 0x20;
    goto LAB_fff78421;
   }
   if ((param_4 & 0x40) != 0) {
    uVar10 = bVar15 | 0x40;
    goto LAB_fff78421;
   }
  }
  else {
   uVar10 = bVar15 | 0x10;
LAB_fff78421:
   *(ushort *)(puVar14 + 1) = uVar10;
  }
  if ((param_4 & 4) != 0) {
   *(byte *)((int)puVar14 + 5U) = *(byte *)((int)puVar14 + 5U) | 4;
  }
  if ((param_4 & 8) != 0) {
   *(byte *)((int)puVar14 + 5U) = *(byte *)((int)puVar14 + 5U) | 8;
  }
  if ((param_4 & 0x1000) != 0) {
   *(ushort *)(puVar14 + 1) = *(ushort *)(puVar14 + 1) | 0x1004;
  }
  puVar14[0xd] = 0;
  puVar14[2] = 0;
  puVar14[3] = 0;
  puVar14[5] = local_7c;
  puVar14[4] = *(undefined4 *)(local_7c + 4);
  puVar14[6] = 0;
  pcVar6 = (char *)sub_FFF780B2((uint *)puVar3[3],(uint)pcVar4);
  if (pcVar6 == (char *)0x0) {
   local_28 = 0;
   pcVar6 = (char *)puVar3[3];
   while (*local_84 != '\0') {
    iVar9 = sub_FFF77FD0((int)pcVar6,(int *)&local_84,&local_78);
    if (iVar9 == 0) {
     cVar12 = *local_84;
     pcVar6 = (char *)0x0;
     goto LAB_fff78486;
    }
    pcVar6 = *(char **)(iVar9 + 0x18);
    local_28 = iVar9;
   }
   cVar12 = '\0';
LAB_fff78486:
   if (cVar12 != '\0') {
    iVar9 = -1;
    pcVar6 = local_84;
    do {
     if (iVar9 == 0) break;
     cVar12 = *pcVar6;
     pcVar6 = pcVar6 + 1;
     iVar9 = iVar9 + -1;
    } while (cVar12 != '\0');
    sVar11 = -2 - (short)iVar9;
    *(short *)((int)puVar14 + 6) = sVar11;
    if (sVar11 < 0x10) {
     pcVar6 = (char *)(puVar14 + 9);
     iVar9 = -1;
     pcVar5 = local_84;
     do {
      if (iVar9 == 0) break;
      cVar12 = *pcVar5;
      pcVar5 = pcVar5 + 1;
      *pcVar6 = cVar12;
      pcVar6 = pcVar6 + 1;
      iVar9 = iVar9 + -1;
     } while (cVar12 != '\0');
     if (local_28 == 0) {
      if ((*(short *)((int)puVar14 + 6) < 1) ||
       ((((*local_84 != '/' && (*local_84 != '\\')) || (local_84[1] != '\0')) &&
        (local_84[*(short *)((int)puVar14 + 6) + -1] != ':')))) {
       pcVar5 = &DAT_ffffb9ea;
      }
      else {
LAB_fff78542:
       uVar1 = (int)pcVar4 >> 8 & 0xff;
       pcVar6 = (char *)(**(code **)(&PTR_PTR_fff87f24)[uVar1 * 2])
                    (pcVar4,(param_4 & 1) == 0,puVar14 + 0xe,puVar14 + 0x10,
                     puVar14 + 0xf,local_24);
       pcVar5 = pcVar6;
       if (pcVar6 == (char *)0x0) {
        *(undefined1 *)(puVar14 + 0x11) = uStack_21;
        puVar14[0x1e] = 0;
        pcVar5 = (char *)(**(code **)(puVar14[4] + 4))(puVar14,param_4);
        if (pcVar5 == (char *)0x0) {
         if (puVar14[0xd] != 0) {
          pbVar2 = (byte *)(puVar14[0xd] + 3);
          *pbVar2 = *pbVar2 | 0x20;
         }
         if (local_28 == 0) {
          if (local_78 == 0) {
           puVar14[8] = 0;
           puVar14[7] = puVar3[3];
           puVar3[3] = (uint)puVar14;
           goto LAB_fff785e3;
          }
         }
         else if (local_78 == 0) {
          puVar14[8] = 0;
          puVar14[7] = *(undefined4 *)(local_28 + 0x18);
          *(undefined4 **)(local_28 + 0x18) = puVar14;
          goto LAB_fff785e3;
         }
         puVar14[7] = *(undefined4 *)(local_78 + 0x1c);
         puVar14[8] = local_78;
         *(undefined4 **)(local_78 + 0x1c) = puVar14;
LAB_fff785e3:
         if (puVar14[7] != 0) {
          *(undefined4 **)(puVar14[7] + 0x20) = puVar14;
         }
         if (puVar3[4] == 0) {
          puVar3[4] = (uint)puVar14;
         }
         if (*(int *)((&PTR_PTR_fff87f24)[uVar1 * 2] + 0x10) == 0) {
          uVar8 = 0;
         }
         else {
          local_20 = 0;
          uVar8 = (**(code **)((&PTR_PTR_fff87f24)[uVar1 * 2] + 0x10))
                   (pcVar4,0x40020004,&local_20);
         }
         sub_FFF78099(uVar8);
         sub_FFF7A54B(*puVar3);
         return (char *)0x0;
        }
        pcVar6 = (char *)(**(code **)((&PTR_PTR_fff87f24)[uVar1 * 2] + 4))
                     (puVar14[0xe],pcVar4);
       }
      }
     }
     else {
      puVar7 = auStack_74;
      *(int *)(local_28 + 8) = *(int *)(local_28 + 8) + 1;
      for (iVar9 = 0x38; iVar9 != 0; iVar9 = iVar9 + -1) {
       *puVar7 = 0;
       puVar7 = puVar7 + 1;
      }
      pcVar6 = sub_FFF78326(&local_28,0,&local_84,4,auStack_3c,puVar14 + 0xd,auStack_74);
      if (local_28 != 0) {
       *(int *)(local_28 + 8) = *(int *)(local_28 + 8) + -1;
      }
      pcVar5 = pcVar6;
      if (pcVar6 == (char *)0x0) {
       pcVar6 = (char *)sub_FFF7741B(puVar14[0xd]);
       pcVar5 = &DAT_ffffb9ed;
       if ((*(char *)puVar14[0xd] == '\x02') &&
        (pcVar5 = &DAT_ffffb9f5, *(int *)((char *)puVar14[0xd] + 8) == 1))
       goto LAB_fff78542;
      }
     }
    }
    else {
     pcVar5 = &DAT_ffffb9f4;
    }
    goto LAB_fff78626;
   }
  }
  pcVar5 = &DAT_ffffb9f6;
 }
LAB_fff78626:
 sub_FFF78099(pcVar6);
 puVar13 = puVar14;
LAB_fff78629:
 if (puVar13 != (undefined4 *)0x0) {
  if (puVar13[0xd] != 0) {
   sub_FFF77628(puVar13[0xd],0);
  }
  *(undefined2 *)(puVar13 + 1) = 0;
  puVar13[7] = puVar3[2];
  puVar3[2] = (uint)puVar13;
 }
 sub_FFF7A54B(*puVar3);
 return pcVar5;
}

/* @@ 0xFFF78653 sub_FFF78653 | 303B | ghidra | callers(5): sub_FFF60E76, sub_FFF61071, sub_FFF79B1D, sub_FFF7A63D, sub_FFF7A668 */
int * sub_FFF78653(char *param_1,uint param_2)
{
 byte *pbVar1;
 int iVar2;
 uint *puVar3;
 int *piVar4;
 int *piVar5;
 int *piVar6;
 int *piVar7;
 uint uVar8;
 uint uVar9;
 int iVar10;
 undefined4 local_1c;
 puVar3 = DAT_00002bec;
 piVar4 = (int *)sub_FFF77E01(param_1);
 if ((int)piVar4 < 0) {
  return piVar4;
 }
 sub_FFF7A535(*puVar3);
 piVar5 = (int *)sub_FFF78068(1);
 if (piVar5 != (int *)0x0) goto LAB_fff78772;
 piVar6 = sub_FFF77FA9((int *)puVar3[3],(int)piVar4);
 piVar7 = piVar6;
 if (piVar6 == (int *)0x0) {
  piVar5 = (int *)&DAT_ffffb9fa;
 }
 else if (piVar6[2] < 1) {
  if ((param_2 & 1) != 0) {
   sub_FFF77D5A((int)piVar4);
   sub_FFF76D44((int)piVar4);
  }
  piVar7 = (int *)sub_FFF77686((int)piVar4);
  piVar5 = piVar7;
  if (piVar7 == (int *)0x0) {
   uVar8 = 1;
   if ((param_2 & 1) != 0) {
    uVar8 = 2;
   }
   piVar7 = (int *)sub_FFF77CE9((int)piVar4,uVar8);
   piVar5 = piVar7;
   if ((piVar7 == (int *)0x0) &&
    (piVar5 = (int *)(**(code **)(piVar6[4] + 8))(piVar6,param_2 & 0xffff7fff), piVar7 = piVar5
    , piVar5 == (int *)0x0)) {
    sub_FFF77CE9((int)piVar4,2);
    uVar8 = (int)piVar4 >> 8 & 0xff;
    (**(code **)((&PTR_PTR_fff87f24)[uVar8 * 2] + 4))(piVar6[0xe],piVar4);
    if (piVar6[0xd] == 0) {
     iVar10 = piVar6[8];
     if (piVar6[7] == 0) {
      uVar9 = 0;
     }
     else {
      *(int *)(piVar6[7] + 0x20) = iVar10;
      uVar9 = piVar6[7];
      iVar10 = piVar6[8];
     }
     piVar7 = (int *)0x0;
     if (iVar10 == 0) {
      puVar3[3] = uVar9;
     }
     else {
LAB_fff7873a:
      *(uint *)(iVar10 + 0x1c) = uVar9;
     }
    }
    else {
     pbVar1 = (byte *)(piVar6[0xd] + 3);
     *pbVar1 = *pbVar1 & 0xdf;
     iVar2 = *(int *)(piVar6[0xd] + 0x34);
     piVar7 = (int *)sub_FFF77628(piVar6[0xd],0);
     iVar10 = piVar6[8];
     if (piVar6[7] == 0) {
      uVar9 = 0;
     }
     else {
      *(int *)(piVar6[7] + 0x20) = iVar10;
      uVar9 = piVar6[7];
      iVar10 = piVar6[8];
     }
     if (iVar10 != 0) goto LAB_fff7873a;
     *(uint *)(iVar2 + 0x18) = uVar9;
    }
    piVar6[7] = 0;
    piVar6[8] = 0;
    if (piVar6 == (int *)puVar3[4]) {
     puVar3[4] = 0;
    }
    *(undefined2 *)(piVar6 + 1) = 0;
    piVar6[7] = puVar3[2];
    puVar3[2] = (uint)piVar6;
    if (*(int *)((&PTR_PTR_fff87f24)[uVar8 * 2] + 0x10) != 0) {
     local_1c = 1;
     piVar7 = (int *)(**(code **)((&PTR_PTR_fff87f24)[uVar8 * 2] + 0x10))
                  (piVar4,0x40020004,&local_1c);
    }
   }
  }
 }
 else {
  piVar5 = (int *)&DAT_ffffb9f5;
 }
 sub_FFF78099(piVar7);
LAB_fff78772:
 sub_FFF7A54B(*puVar3);
 return piVar5;
}

/* @@ 0xFFF78782 sub_FFF78782 | 127B | ghidra | callers(7): sub_FFF5FEE6, sub_FFF60D5A, sub_FFF789CE, sub_FFF78A9E, sub_FFF78E48 */
undefined * sub_FFF78782(int *param_1,uint param_2,int *param_3,int *param_4,int *param_5)
{
 int iVar1;
 int iVar2;
 undefined *puVar3;
 int iVar4;
 iVar1 = DAT_00002bec;
 *param_4 = 0;
 *param_5 = 0;
 iVar4 = 0;
 if (*param_1 == 0) {
  return &DAT_ffffb9ea;
 }
 if ((*param_3 != 0) || (puVar3 = sub_FFF76D76(param_3), puVar3 == (undefined *)0x0)) {
  iVar2 = sub_FFF77FD0(*(int *)(iVar1 + 0xc),param_1,(int *)0x0);
  if (iVar2 == 0) {
   iVar4 = *(int *)(*param_3 + 0x10);
   if (iVar4 == -1) {
LAB_fff787e2:
    return &DAT_ffffb9f3;
   }
   if (iVar4 == 0) {
    iVar2 = *(int *)(iVar1 + 0x10);
    if (iVar2 == 0) goto LAB_fff787e2;
    iVar4 = 0;
   }
   else {
    iVar2 = *(int *)(iVar4 + 0x34);
   }
  }
  if (((*(ushort *)(iVar2 + 4) & 1) == 0) || (puVar3 = &DAT_ffffb9f9, (param_2 & 2) == 0)) {
   *param_4 = iVar2;
   *param_5 = iVar4;
   puVar3 = (undefined *)0x0;
  }
 }
 return puVar3;
}

/* @@ 0xFFF78801 sub_FFF78801 | 461B | ghidra | callers(2): sub_FFF751DB, sub_FFF7537F */
undefined *
sub_FFF78801(int param_1,char *param_2,int *param_3,uint param_4,char *param_5,undefined4 *param_6,
      undefined1 *param_7)
{
 char cVar1;
 char cVar2;
 undefined *puVar3;
 char *pcVar4;
 undefined1 *puVar5;
 undefined *puVar6;
 char *pcVar7;
 int iVar8;
 int iVar9;
 code *pcVar10;
 bool bVar11;
 char *local_68;
 char *local_64;
 undefined1 auStack_60 [20];
 undefined4 local_4c;
 undefined4 local_48;
 undefined4 local_44;
 undefined4 local_40;
 undefined4 local_3c;
 undefined4 local_38;
 undefined4 local_34;
 undefined4 local_30;
 undefined4 local_2c;
 uint local_28;
 uint local_24;
 local_64 = (char *)0x0;
 local_68 = param_2;
 local_28 = param_4;
 if (param_2 == (char *)0x0) {
  puVar3 = (undefined *)(*(code *)**(undefined4 **)(param_1 + 0x10))(param_1,&local_68);
  if (puVar3 != (undefined *)0x0) goto LAB_fff789c4;
 }
 else {
  if (*param_2 != '\x02') {
   puVar3 = &DAT_ffffb9ed;
   goto LAB_fff789c4;
  }
  sub_FFF773E7((int)param_2);
  *(int *)(local_68 + 8) = *(int *)(local_68 + 8) + 1;
 }
 local_24 = local_28 & 0x1000;
 local_64 = local_68;
LAB_fff7885f:
 do {
  do {
   iVar9 = *param_3;
   puVar3 = sub_FFF77F19(param_3,param_5,0x14);
   if ((int)puVar3 < 1) goto LAB_fff78939;
   if (local_24 == 0) {
    bVar11 = true;
   }
   else {
    bVar11 = false;
    if (puVar3 == (undefined *)0x1) goto LAB_fff78939;
   }
   iVar8 = -1;
   pcVar7 = ".";
   pcVar4 = param_5;
   while (iVar8 != 0) {
    cVar1 = *pcVar4;
    cVar2 = *pcVar7;
    pcVar4 = pcVar4 + 1;
    pcVar7 = pcVar7 + 1;
    iVar8 = iVar8 + -1;
    bVar11 = cVar1 == cVar2;
    if ((cVar1 != cVar2) || (cVar1 == '\0')) break;
   }
  } while (bVar11);
  iVar8 = -1;
  pcVar7 = "..";
  bVar11 = false;
  pcVar4 = param_5;
  while (iVar8 != 0) {
   cVar1 = *pcVar4;
   cVar2 = *pcVar7;
   pcVar4 = pcVar4 + 1;
   pcVar7 = pcVar7 + 1;
   iVar8 = iVar8 + -1;
   bVar11 = cVar1 == cVar2;
   if ((cVar1 != cVar2) || (cVar1 == '\0')) break;
  }
  if ((!bVar11) || ((*(ushort *)(local_68 + 2) & 0x10) == 0)) {
   sub_FFF77EE7((int)local_68);
   if (puVar3 == (undefined *)0x1) {
    pcVar10 = *(code **)(*(int *)(param_1 + 0x10) + 0x38);
    puVar5 = param_7;
   }
   else {
    puVar5 = auStack_60;
    for (iVar9 = 0x38; iVar9 != 0; iVar9 = iVar9 + -1) {
     *puVar5 = 0;
     puVar5 = puVar5 + 1;
    }
    local_4c = *(undefined4 *)(param_7 + 0x14);
    local_44 = *(undefined4 *)(param_7 + 0x1c);
    local_48 = *(undefined4 *)(param_7 + 0x18);
    local_40 = *(undefined4 *)(param_7 + 0x20);
    local_3c = *(undefined4 *)(param_7 + 0x24);
    local_38 = *(undefined4 *)(param_7 + 0x28);
    local_34 = *(undefined4 *)(param_7 + 0x2c);
    local_30 = *(undefined4 *)(param_7 + 0x30);
    local_2c = *(undefined4 *)(param_7 + 0x34);
    pcVar10 = *(code **)(*(int *)(param_1 + 0x10) + 0x38);
    puVar5 = auStack_60;
   }
   puVar6 = (undefined *)(*pcVar10)(local_68,param_5,0,&local_64,0,0,puVar5);
   if (puVar6 == (undefined *)0x0) {
    if ((*(ushort *)(local_64 + 2) & 0x20) != 0) goto LAB_fff78934;
    if (puVar3 == (undefined *)0x1) goto LAB_fff78939;
    local_68 = local_64;
    puVar3 = &DAT_ffffb9f3;
    if ((*local_64 == '\x02') && (puVar3 = &DAT_ffffb9f9, (*(uint *)(local_64 + 4) & 0x40) != 0)
     ) goto LAB_fff7885f;
   }
   else {
    puVar3 = puVar6;
LAB_fff78939:
    if ((puVar3 == (undefined *)0x0) || (puVar3 == (undefined *)0x1)) {
     if (((((local_28 & 2) == 0) ||
       (((((*(uint *)(local_64 + 4) & 0x80) != 0 && ((*(ushort *)(param_1 + 4) & 1) == 0))
        && ((*local_64 != '\x02' || (local_24 != 0)))) &&
        (((*(ushort *)(local_64 + 2) & 0x40) == 0 || (local_24 != 0)))))) &&
       (((local_28 & 4) == 0 || ((*(uint *)(local_64 + 4) & 0x100) != 0)))) &&
      (((local_28 & 1) == 0 || ((*(uint *)(local_64 + 4) & 0x40) != 0)))) {
      if (puVar3 != (undefined *)0x0) {
       puVar3 = (undefined *)0x0;
       goto LAB_fff789c4;
      }
      if (local_24 == 0) goto LAB_fff789c4;
      puVar3 = &DAT_ffffb9f5;
     }
     else {
      puVar3 = &DAT_ffffb9f9;
     }
     sub_FFF77628((int)local_64,2);
     local_64 = (char *)0x0;
     goto LAB_fff789c4;
    }
    if (-1 < (int)puVar3) goto LAB_fff789c4;
   }
   local_64 = (char *)0x0;
   sub_FFF77628((int)local_68,2);
   goto LAB_fff789c4;
  }
 } while (*(int *)(param_1 + 0x34) == 0);
 *param_3 = iVar9;
LAB_fff78934:
 puVar3 = (undefined *)0x2;
LAB_fff789c4:
 *param_6 = local_64;
 return puVar3;
}

/* @@ 0xFFF789CE sub_FFF789CE | 208B | ghidra | callers(2): sub_FFF78A9E, sub_FFF78C7E */
undefined *
sub_FFF789CE(int param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4,undefined4 param_5
      ,int *param_6,int *param_7,undefined4 param_8)
{
 undefined *puVar1;
 int local_24;
 int local_20;
 int local_1c;
 int local_18;
 local_18 = 0;
 local_24 = param_1;
 puVar1 = sub_FFF78782(&local_24,2,param_6,&local_1c,&local_20);
 if (puVar1 == (undefined *)0x0) {
  *(int *)(local_1c + 8) = *(int *)(local_1c + 8) + 1;
  while ((local_1c != 0 &&
     (puVar1 = (undefined *)
          (**(code **)(*(int *)(local_1c + 0x10) + 0x1c))
               (local_1c,local_20,&local_24,param_2,param_3,param_4,param_5,
                &local_18,param_8), puVar1 == (undefined *)0x2))) {
   *(int *)(local_1c + 8) = *(int *)(local_1c + 8) + -1;
   if ((*(ushort *)(local_18 + 2) & 0x10) == 0) {
    local_1c = sub_FFF7804D(local_18);
    local_20 = 0;
   }
   else {
    local_20 = *(int *)(local_1c + 0x34);
    local_1c = *(int *)(local_20 + 0x34);
    *(int *)(local_1c + 8) = *(int *)(local_1c + 8) + 1;
   }
   sub_FFF77628(local_18,2);
  }
  if (local_1c == 0) {
   puVar1 = &DAT_ffffb9fd;
  }
  else if ((puVar1 == (undefined *)0x0) || ((puVar1 == &DAT_ffffb9f6 && (local_18 != 0)))) {
   if (param_7 == (int *)0x0) {
    sub_FFF77628(local_18,2);
   }
   else {
    *param_7 = local_18;
   }
  }
  if (local_1c != 0) {
   *(int *)(local_1c + 8) = *(int *)(local_1c + 8) + -1;
  }
 }
 return puVar1;
}

/* @@ 0xFFF78A9E sub_FFF78A9E | 480B | ghidra | callers(6): sub_FFF5FC53, sub_FFF5FD3D, sub_FFF5FF2E, sub_FFF60DCD, sub_FFF79FC9 */
undefined * sub_FFF78A9E(char *param_1,uint param_2,uint param_3,undefined1 *param_4)
{
 short *psVar1;
 uint *puVar2;
 undefined *puVar3;
 undefined *puVar4;
 uint uVar5;
 undefined4 uVar6;
 char acStack_80 [56];
 int local_48;
 undefined4 *local_44;
 undefined4 *local_40;
 undefined1 *local_3c;
 char *local_38;
 undefined1 auStack_34 [20];
 puVar2 = DAT_00002bec;
 local_38 = (char *)0x0;
 local_44 = (undefined4 *)0x0;
 local_40 = (undefined4 *)0x0;
 puVar3 = sub_FFF7A588(acStack_80,param_1,0x37);
 if (puVar3 != (undefined *)0x0) {
  return puVar3;
 }
 uVar5 = param_2 & 3;
 if (uVar5 == 0) {
  uVar5 = 4;
 }
 else if (uVar5 == 1) {
  uVar5 = 2;
 }
 else {
  if (uVar5 != 2) {
   return &DAT_ffffb9f2;
  }
  uVar5 = 6;
 }
 if ((param_2 & 8) != 0) {
  uVar5 = uVar5 | 8;
 }
 if ((param_2 & 0x8000) != 0) {
  uVar5 = uVar5 | 0x2000;
 }
 if ((param_2 & 0x400) != 0) {
  uVar5 = uVar5 | 2;
 }
 sub_FFF7A535(*puVar2);
 sub_FFF78068(0);
 psVar1 = (short *)puVar2[0xe];
 puVar3 = &DAT_ffffb9f7;
 if (psVar1 == (short *)0x0) goto LAB_fff78c4f;
 puVar2[0xe] = *(uint *)(psVar1 + 2);
 local_3c = acStack_80;
 puVar3 = sub_FFF78782((int *)&local_3c,uVar5,(int *)&local_40,(int *)&local_44,&local_48);
 if (puVar3 != (undefined *)0x0) goto LAB_fff78c4f;
 local_44[2] = local_44[2] + 1;
 if ((param_2 & 0x200) == 0) {
  puVar3 = sub_FFF78326((int *)&local_44,local_48,&local_3c,uVar5,auStack_34,(int *)&local_38,
             param_4);
LAB_fff78bd8:
  if (puVar3 != (undefined *)0x0) goto LAB_fff78c4f;
LAB_fff78bdc:
  if ((param_2 & 0x400) == 0) {
LAB_fff78c13:
   sub_FFF77EE7((int)local_38);
   sub_FFF7741B((int)local_38);
   *(char **)(psVar1 + 2) = local_38;
   uVar6 = 0;
   if ((param_2 & 8) != 0) {
    uVar6 = *(undefined4 *)(local_38 + 0x14);
   }
   *(undefined4 *)(psVar1 + 4) = uVar6;
   *(undefined4 **)(psVar1 + 6) = local_40;
   psVar1[1] = (short)uVar5;
   local_40[3] = local_40[3] + 1;
   local_44[2] = local_44[2] + -1;
   sub_FFF7A54B(*puVar2);
   return (undefined *)(int)*psVar1;
  }
  local_44 = *(undefined4 **)(local_38 + 0x34);
  puVar4 = sub_FFF778DB(local_44,0,0,4);
  puVar3 = &DAT_ffffb9ff;
  if ((puVar4 == (undefined *)0x0) &&
   (puVar3 = (undefined *)(**(code **)(local_44[4] + 0x30))(local_38,0),
   puVar3 == (undefined *)0x0)) goto LAB_fff78c13;
 }
 else {
  *param_4 = 0;
  puVar3 = sub_FFF789CE((int)acStack_80,1,param_3 & 0x1ff,0,auStack_34,(int *)&local_40,
             (int *)&local_38,param_4);
  if (puVar3 == (undefined *)0x0) {
   param_2 = param_2 & 0xfffffbff;
   goto LAB_fff78bd8;
  }
  if (puVar3 != &DAT_ffffb9f6) goto LAB_fff78bd8;
  if (local_38 == (char *)0x0) goto LAB_fff78c4f;
  if ((((uVar5 & 2) != 0) &&
    (((((*(uint *)(local_38 + 4) & 0x80) == 0 || ((*(ushort *)(local_44 + 1) & 1) != 0)) ||
     (*local_38 == '\x02')) || ((*(ushort *)(local_38 + 2) & 0x40) != 0)))) ||
   (((uVar5 & 4) != 0 && ((*(uint *)(local_38 + 4) & 0x100) == 0)))) {
   sub_FFF77628((int)local_38,2);
   puVar3 = &DAT_ffffb9f9;
   goto LAB_fff78c4f;
  }
  if ((param_2 & 0x800) == 0) goto LAB_fff78bdc;
 }
 sub_FFF77628((int)local_38,2);
LAB_fff78c4f:
 if (local_40 != (undefined4 *)0x0) {
  sub_FFF76E97(local_40);
 }
 if (local_44 != (undefined4 *)0x0) {
  local_44[2] = local_44[2] + -1;
 }
 if (psVar1 != (short *)0x0) {
  *(uint *)(psVar1 + 2) = puVar2[0xe];
  puVar2[0xe] = (uint)psVar1;
 }
 sub_FFF7A54B(*puVar2);
 return puVar3;
}

/* @@ 0xFFF78C7E sub_FFF78C7E | 123B | ghidra | callers(2): sub_FFF5FC38, sub_FFF60D62 */
undefined *
sub_FFF78C7E(char *param_1,uint param_2,uint param_3,undefined4 param_4,undefined4 param_5)
{
 uint *puVar1;
 undefined *puVar2;
 char acStack_64 [56];
 undefined4 *local_2c;
 undefined1 auStack_28 [20];
 puVar1 = DAT_00002bec;
 local_2c = (undefined4 *)0x0;
 puVar2 = sub_FFF7A588(acStack_64,param_1,0x37);
 if (puVar2 == (undefined *)0x0) {
  if ((param_2 == 0) || (4 < param_2)) {
   return &DAT_ffffb9ec;
  }
  sub_FFF7A535(*puVar1);
  sub_FFF78068(0);
  puVar2 = sub_FFF789CE((int)acStack_64,param_2,param_3 & 0x1ff,param_4,auStack_28,
             (int *)&local_2c,(int *)0x0,param_5);
  if (local_2c != (undefined4 *)0x0) {
   sub_FFF76E97(local_2c);
  }
  sub_FFF7A54B(*puVar1);
 }
 return puVar2;
}

/* @@ 0xFFF78CF9 sub_FFF78CF9 | 335B | ghidra | callers(0):  */
undefined * sub_FFF78CF9(char *param_1,undefined4 param_2,undefined4 param_3)
{
 int iVar1;
 uint *puVar2;
 undefined *puVar3;
 char *pcVar4;
 char *local_6c;
 char local_68 [56];
 undefined4 *local_30;
 int local_2c;
 int local_28;
 char *local_24;
 undefined1 auStack_20 [20];
 puVar2 = DAT_00002bec;
 local_28 = 0;
 local_30 = (undefined4 *)0x0;
 if (param_1 == (char *)0x0) {
  local_68[0] = '\0';
 }
 else {
  local_6c = param_1;
  puVar3 = sub_FFF7A588(local_68,param_1,0x37);
  if (puVar3 != (undefined *)0x0) {
   return puVar3;
  }
 }
 local_6c = local_68;
 sub_FFF7A535(*puVar2);
 sub_FFF78068(0);
 if (*local_6c == '\0') {
  puVar3 = sub_FFF76D76((int *)&local_30);
  if (puVar3 == (undefined *)0x0) {
   pcVar4 = (char *)local_30[4];
   if (pcVar4 == (char *)((int)&vec_Reset + 3)) {
    local_30[4] = 0;
    pcVar4 = (char *)local_30[4];
   }
   if (pcVar4 != (char *)0x0) {
    local_28 = *(int *)(pcVar4 + 0x34);
    *(int *)(local_28 + 8) = *(int *)(local_28 + 8) + 1;
    local_24 = pcVar4;
    sub_FFF773E7((int)pcVar4);
    sub_FFF77628((int)local_24,2);
    *(int *)(local_28 + 8) = *(int *)(local_28 + 8) + -1;
    local_30[4] = 0;
   }
   sub_FFF76E97(local_30);
LAB_fff78e3d:
   sub_FFF7A54B(*puVar2);
   return (undefined *)0x0;
  }
 }
 else {
  puVar3 = sub_FFF78782((int *)&local_6c,0,(int *)&local_30,&local_28,&local_2c);
  if (puVar3 == (undefined *)0x0) {
   *(int *)(local_28 + 8) = *(int *)(local_28 + 8) + 1;
   puVar3 = sub_FFF78326(&local_28,local_2c,&local_6c,0,auStack_20,(int *)&local_24,param_2);
   if (puVar3 == (undefined *)0x0) {
    if (*local_24 == '\x02') {
     if ((*(uint *)(local_24 + 4) & 0x40) != 0) {
      sub_FFF77EE7((int)local_24);
      sub_FFF7741B((int)local_24);
      iVar1 = local_30[4];
      if ((iVar1 != 0) && (iVar1 != -1)) {
       sub_FFF773E7(iVar1);
       sub_FFF77628(local_30[4],2);
      }
      local_30[4] = local_24;
      *(int *)(local_28 + 8) = *(int *)(local_28 + 8) + -1;
      goto LAB_fff78e3d;
     }
     puVar3 = &DAT_ffffb9f9;
    }
    else {
     puVar3 = &DAT_ffffb9ed;
    }
    sub_FFF77628((int)local_24,2);
   }
  }
 }
 if (local_30 != (undefined4 *)0x0) {
  sub_FFF76E97(local_30);
 }
 if (local_28 != 0) {
  *(int *)(local_28 + 8) = *(int *)(local_28 + 8) + -1;
 }
 sub_FFF7A54B(*puVar2);
 return puVar3;
}

/* @@ 0xFFF78E48 sub_FFF78E48 | 210B | ghidra | callers(3): sub_FFF5FC53, sub_FFF5FD3D, sub_FFF60D7D */
undefined * sub_FFF78E48(char *param_1,undefined4 param_2)
{
 uint *puVar1;
 undefined *puVar2;
 char *local_70;
 char acStack_6c [56];
 int local_34;
 int local_30;
 undefined4 *local_2c;
 undefined1 auStack_28 [20];
 int local_14;
 puVar1 = DAT_00002bec;
 local_2c = (undefined4 *)0x0;
 local_70 = param_1;
 puVar2 = sub_FFF7A588(acStack_6c,param_1,0x37);
 if (puVar2 == (undefined *)0x0) {
  local_70 = acStack_6c;
  sub_FFF7A535(*puVar1);
  sub_FFF78068(0);
  puVar2 = sub_FFF78782((int *)&local_70,2,(int *)&local_2c,&local_30,&local_34);
  if (puVar2 == (undefined *)0x0) {
   *(int *)(local_30 + 8) = *(int *)(local_30 + 8) + 1;
   while ((local_30 != 0 &&
      (puVar2 = (undefined *)
           (**(code **)(*(int *)(local_30 + 0x10) + 0x20))
                (local_30,local_34,&local_70,auStack_28,&local_14,param_2),
      puVar2 == (undefined *)0x2))) {
    *(int *)(local_30 + 8) = *(int *)(local_30 + 8) + -1;
    if ((*(ushort *)(local_14 + 2) & 0x10) == 0) {
     local_30 = sub_FFF7804D(local_14);
     local_34 = 0;
    }
    else {
     local_34 = *(int *)(local_30 + 0x34);
     local_30 = *(int *)(local_34 + 0x34);
     *(int *)(local_30 + 8) = *(int *)(local_30 + 8) + 1;
    }
    sub_FFF77628(local_14,2);
   }
   if (local_30 == 0) {
    puVar2 = &DAT_ffffb9fd;
   }
   else {
    *(int *)(local_30 + 8) = *(int *)(local_30 + 8) + -1;
   }
  }
  if (local_2c != (undefined4 *)0x0) {
   sub_FFF76E97(local_2c);
  }
  sub_FFF7A54B(*puVar1);
 }
 return puVar2;
}

/* @@ 0xFFF78F1A sub_FFF78F1A | 390B | ghidra | callers(0):  */
undefined * sub_FFF78F1A(char *param_1,char *param_2)
{
 uint *puVar1;
 undefined *puVar2;
 undefined1 *puVar3;
 int iVar4;
 char *local_fc;
 char *local_f8;
 char acStack_f4 [56];
 char acStack_bc [56];
 int local_84;
 int local_80;
 undefined4 *local_7c;
 undefined1 auStack_78 [56];
 int local_40;
 undefined1 auStack_3c [20];
 int local_28;
 int local_24;
 int local_20;
 undefined1 auStack_1c [20];
 puVar1 = DAT_00002bec;
 local_40 = 0;
 local_20 = 0;
 local_80 = 0;
 local_24 = 0;
 local_7c = (undefined4 *)0x0;
 local_fc = param_1;
 local_f8 = param_2;
 puVar2 = sub_FFF7A588(acStack_f4,param_1,0x37);
 if (puVar2 == (undefined *)0x0) {
  local_fc = acStack_f4;
  puVar2 = sub_FFF7A588(acStack_bc,local_f8,0x37);
  if (puVar2 == (undefined *)0x0) {
   local_f8 = acStack_bc;
   sub_FFF7A535(*puVar1);
   sub_FFF78068(0);
   puVar2 = sub_FFF78782((int *)&local_fc,0,(int *)&local_7c,&local_80,&local_84);
   if (puVar2 == (undefined *)0x0) {
    puVar3 = auStack_78;
    *(int *)(local_80 + 8) = *(int *)(local_80 + 8) + 1;
    for (iVar4 = 0x38; iVar4 != 0; iVar4 = iVar4 + -1) {
     *puVar3 = 0;
     puVar3 = puVar3 + 1;
    }
    puVar2 = sub_FFF78326(&local_80,local_84,&local_fc,&DAT_00001002,auStack_3c,&local_40,
               auStack_78);
    if (puVar2 == (undefined *)0x0) {
     sub_FFF7741B(local_40);
     puVar2 = sub_FFF78782((int *)&local_f8,0,(int *)&local_7c,&local_24,&local_28);
     if (puVar2 == (undefined *)0x0) {
      puVar3 = auStack_78;
      *(int *)(local_24 + 8) = *(int *)(local_24 + 8) + 1;
      for (iVar4 = 0x38; iVar4 != 0; iVar4 = iVar4 + -1) {
       *puVar3 = 0;
       puVar3 = puVar3 + 1;
      }
      puVar2 = sub_FFF78326(&local_24,local_28,&local_f8,&DAT_00001002,auStack_1c,&local_20,
                 auStack_78);
      if (puVar2 == (undefined *)0x0) {
       puVar2 = &UNK_ffffb9eb;
       sub_FFF7741B(local_20);
       if (local_80 == local_24) {
        puVar2 = (undefined *)
            (**(code **)(*(int *)(local_80 + 0x10) + 0x24))
                 (local_80,local_40,auStack_3c,local_20,auStack_1c);
       }
      }
     }
    }
   }
   if (local_40 != 0) {
    sub_FFF77628(local_40,0);
   }
   if (local_20 != 0) {
    sub_FFF77628(local_20,0);
   }
   if (local_80 != 0) {
    *(int *)(local_80 + 8) = *(int *)(local_80 + 8) + -1;
   }
   if (local_24 != 0) {
    *(int *)(local_24 + 8) = *(int *)(local_24 + 8) + -1;
   }
   if (local_7c != (undefined4 *)0x0) {
    sub_FFF76E97(local_7c);
   }
   sub_FFF7A54B(*puVar1);
  }
 }
 return puVar2;
}

/* @@ 0xFFF790A0 sub_FFF790A0 | 226B | ghidra | callers(8): sub_FFF5FD3D, sub_FFF5FEEE, sub_FFF60D8D, sub_FFF79A5C, sub_FFF79A7C */
undefined * sub_FFF790A0(char *param_1,undefined1 *param_2)
{
 uint *puVar1;
 undefined *puVar2;
 undefined1 *puVar3;
 int iVar4;
 char *local_d8;
 char acStack_d4 [56];
 int local_9c;
 int local_98;
 undefined4 *local_94;
 undefined1 auStack_90 [56];
 int local_58;
 undefined1 auStack_54 [20];
 undefined1 auStack_40 [8];
 undefined4 local_38;
 undefined2 local_34;
 puVar1 = DAT_00002bec;
 local_94 = (undefined4 *)0x0;
 local_d8 = param_1;
 puVar2 = sub_FFF7A588(acStack_d4,param_1,0x37);
 if (puVar2 == (undefined *)0x0) {
  local_d8 = acStack_d4;
  sub_FFF7A535(*puVar1);
  sub_FFF78068(0);
  puVar2 = sub_FFF78782((int *)&local_d8,0,(int *)&local_94,&local_98,&local_9c);
  if (puVar2 == (undefined *)0x0) {
   puVar3 = auStack_90;
   *(int *)(local_98 + 8) = *(int *)(local_98 + 8) + 1;
   for (iVar4 = 0x38; iVar4 != 0; iVar4 = iVar4 + -1) {
    *puVar3 = 0;
    puVar3 = puVar3 + 1;
   }
   puVar2 = sub_FFF78326(&local_98,local_9c,&local_d8,0,auStack_54,&local_58,auStack_90);
   if (puVar2 == (undefined *)0x0) {
    local_38 = 0;
    local_34 = 0;
    puVar2 = (undefined *)(**(code **)(*(int *)(local_98 + 0x10) + 0x28))(local_58,auStack_40);
    sub_FFF77628(local_58,2);
    if (puVar2 == (undefined *)0x0) {
     iVar4 = sub_FFF7A57D(param_2,auStack_40,0x34);
     puVar2 = (undefined *)0x0;
     if (iVar4 != 0x34) {
      puVar2 = &DAT_ffffb9ea;
     }
    }
   }
  }
  if (local_94 != (undefined4 *)0x0) {
   sub_FFF76E97(local_94);
  }
  if (local_98 != 0) {
   *(int *)(local_98 + 8) = *(int *)(local_98 + 8) + -1;
  }
  sub_FFF7A54B(*puVar1);
 }
 return puVar2;
}

/* @@ 0xFFF79182 sub_FFF79182 | 269B | ghidra | callers(5): sub_FFF5FD3D, sub_FFF5FEEE, sub_FFF60D8D, sub_FFF79A5C, sub_FFF79A7C */
undefined * sub_FFF79182(char *param_1,undefined1 *param_2)
{
 uint *puVar1;
 undefined *puVar2;
 int iVar3;
 undefined1 *puVar4;
 char *local_d8;
 char acStack_d4 [56];
 undefined1 auStack_9c [8];
 undefined4 local_94;
 undefined2 local_90;
 uint local_8c;
 int local_68;
 undefined4 *local_64;
 undefined4 *local_60;
 undefined1 auStack_5c [56];
 int local_24;
 undefined1 auStack_20 [20];
 puVar1 = DAT_00002bec;
 local_60 = (undefined4 *)0x0;
 local_d8 = param_1;
 puVar2 = sub_FFF7A588(acStack_d4,param_1,0x37);
 if (puVar2 == (undefined *)0x0) {
  local_d8 = acStack_d4;
  iVar3 = sub_FFF7A572(auStack_9c,param_2,0x34);
  if (iVar3 != 0x34) {
   return &DAT_ffffb9ea;
  }
  local_8c = local_8c & 0x1ff;
  sub_FFF7A535(*puVar1);
  sub_FFF78068(0);
  puVar2 = sub_FFF78782((int *)&local_d8,0,(int *)&local_60,(int *)&local_64,&local_68);
  if (puVar2 == (undefined *)0x0) {
   puVar4 = auStack_5c;
   local_64[2] = local_64[2] + 1;
   for (iVar3 = 0x38; iVar3 != 0; iVar3 = iVar3 + -1) {
    *puVar4 = 0;
    puVar4 = puVar4 + 1;
   }
   puVar2 = sub_FFF78326((int *)&local_64,local_68,&local_d8,0,auStack_20,&local_24,auStack_5c);
   if (puVar2 == (undefined *)0x0) {
    puVar2 = sub_FFF778DB(local_64,0,0,4);
    if (puVar2 == (undefined *)0x0) {
     if (((*(ushort *)(local_24 + 2) & 0x40) == 0) && ((*(ushort *)(local_64 + 1) & 1) == 0)) {
      local_94 = 0;
      local_90 = 0;
      puVar2 = (undefined *)(**(code **)(local_64[4] + 0x2c))(local_24,auStack_9c);
     }
     else {
      puVar2 = &DAT_ffffb9f9;
     }
    }
    else {
     puVar2 = &DAT_ffffb9ff;
    }
    sub_FFF77628(local_24,2);
   }
  }
  if (local_60 != (undefined4 *)0x0) {
   sub_FFF76E97(local_60);
  }
  if (local_64 != (undefined4 *)0x0) {
   local_64[2] = local_64[2] + -1;
  }
  sub_FFF7A54B(*puVar1);
 }
 return puVar2;
}

/* @@ 0xFFF7928F sub_FFF7928F | 92B | ghidra | callers(0):  */
undefined * sub_FFF7928F(int param_1,uint param_2,undefined4 param_3)
{
 uint uVar1;
 int iVar2;
 int iVar3;
 uint *puVar4;
 undefined *puVar5;
 int local_14;
 puVar4 = DAT_00002bec;
 sub_FFF7A535(*DAT_00002bec);
 puVar5 = sub_FFF77D9A(param_1,2,&local_14);
 if (puVar5 == (undefined *)0x0) {
  iVar2 = *(int *)(local_14 + 4);
  iVar3 = *(int *)(iVar2 + 0x34);
  sub_FFF773E7(iVar2);
  uVar1 = (uint)*(byte *)(iVar3 + 0x46);
  puVar5 = (undefined *)
      (**(code **)(*(int *)(iVar3 + 0x10) + 0x30))
           (iVar2,param_2 >> (uVar1 & 0x1f),(1 << (uVar1 & 0x1f)) - 1U & param_2);
  sub_FFF7741B(iVar2);
 }
 sub_FFF7A54B(*puVar4);
 return puVar5;
}

/* @@ 0xFFF792EB sub_FFF792EB | 55B | ghidra | callers(7): sub_FFF5FC53, sub_FFF5FD3D, sub_FFF5FF45, sub_FFF60DE4, sub_FFF79FC9 */
undefined * sub_FFF792EB(int param_1,undefined4 param_2)
{
 uint *puVar1;
 undefined *puVar2;
 int local_10;
 puVar1 = DAT_00002bec;
 sub_FFF7A535(*DAT_00002bec);
 puVar2 = sub_FFF77D9A(param_1,0,&local_10);
 if (puVar2 == (undefined *)0x0) {
  puVar2 = (undefined *)sub_FFF77D12(local_10,param_2);
 }
 sub_FFF7A54B(*puVar1);
 return puVar2;
}

