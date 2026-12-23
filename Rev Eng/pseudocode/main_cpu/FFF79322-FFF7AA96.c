/* @@ 0xFFF79322 sub_FFF79322 | 315B | ghidra | callers(6): sub_FFF5FC53, sub_FFF5FD3D, sub_FFF60775, sub_FFF60D43, sub_FFF79FC9 */
char * sub_FFF79322(int param_1,undefined1 *param_2,undefined4 param_3)
{
 uint *puVar1;
 undefined1 *puVar2;
 short sVar3;
 char *pcVar4;
 uint uVar5;
 uint uVar6;
 int local_90;
 char *local_8c;
 int local_88;
 undefined1 auStack_84 [8];
 undefined1 *local_7c;
 short local_78;
 int local_58;
 int local_54;
 undefined1 auStack_50 [56];
 puVar1 = DAT_00002bec;
 uVar5 = 0;
 local_90 = 0;
 local_8c = (char *)0x0;
 sub_FFF7A535(*DAT_00002bec);
 uVar6 = uVar5;
 if (param_1 != -1) {
  pcVar4 = sub_FFF77D9A(param_1,4,&local_88);
  if (pcVar4 != (char *)0x0) goto LAB_fff7943c;
  local_8c = *(char **)(local_88 + 4);
  goto LAB_fff79398;
 }
 pcVar4 = sub_FFF76D76(&local_90);
 if (pcVar4 != (char *)0x0) goto LAB_fff7943c;
 pcVar4 = *(char **)(local_90 + 0x10);
 if (pcVar4 != (char *)((int)&vec_Reset + 3)) {
  if (pcVar4 == (char *)0x0) {
   uVar6 = puVar1[4];
   if (uVar6 == 0) goto LAB_fff79438;
   pcVar4 = (char *)(*(code *)**(undefined4 **)(uVar6 + 0x10))(uVar6,&local_8c);
   uVar5 = uVar6;
   if (pcVar4 != (char *)0x0) goto LAB_fff7943c;
   sub_FFF7741B((int)local_8c);
  }
  else {
   local_8c = pcVar4;
  }
LAB_fff79398:
  uVar5 = uVar6;
  if (*local_8c == '\x02') {
   pcVar4 = (char *)sub_FFF7A572(auStack_84,param_2,0x34);
   sVar3 = local_78;
   puVar2 = local_7c;
   if (pcVar4 == (char *)0x34) {
    local_7c = auStack_50;
    local_78 = 0x37;
    sub_FFF773E7((int)local_8c);
    pcVar4 = (char *)(**(code **)(*(int *)(*(int *)(local_8c + 0x34) + 0x10) + 0x34))
                 (local_8c,auStack_84);
    if (uVar6 == 0) {
     sub_FFF7741B((int)local_8c);
    }
    else {
     sub_FFF77628((int)local_8c,2);
     local_8c = (char *)0x0;
    }
    if (-1 < (int)pcVar4) {
     if (0 < (int)pcVar4) {
      if (sVar3 <= local_78) {
       local_78 = sVar3 + -1;
      }
      pcVar4 = (char *)sub_FFF7A57D(puVar2,auStack_50,local_78 + 1);
      if ((pcVar4 != (char *)(local_78 + 1)) ||
       (local_7c = puVar2, pcVar4 = (char *)sub_FFF7A57D(param_2,auStack_84,0x34),
       pcVar4 != (char *)0x34)) goto LAB_fff7943c;
      pcVar4 = (char *)(local_54 - local_58);
     }
     sub_FFF7A54B(*puVar1);
     return pcVar4;
    }
   }
   goto LAB_fff7943c;
  }
 }
LAB_fff79438:
 pcVar4 = &DAT_ffffb9ed;
LAB_fff7943c:
 if ((uVar5 != 0) && (local_8c != (char *)0x0)) {
  sub_FFF77628((int)local_8c,0);
 }
 sub_FFF7A54B(*puVar1);
 if (-1 < (int)pcVar4) {
  pcVar4 = &DAT_ffffb9ea;
 }
 return pcVar4;
}

/* @@ 0xFFF7945D sub_FFF7945D | 66B | ghidra | callers(1): sub_FFF7572D */
undefined * sub_FFF7945D(int param_1,undefined4 param_2)
{
 int iVar1;
 undefined *puVar2;
 int local_10;
 iVar1 = sub_FFF7804D(param_1);
 if (iVar1 == 0) {
  return &DAT_ffffb9fd;
 }
 puVar2 = (undefined *)(*(code *)**(undefined4 **)(iVar1 + 0x10))(iVar1,&local_10);
 if (puVar2 == (undefined *)0x0) {
  puVar2 = (undefined *)(**(code **)(*(int *)(iVar1 + 0x10) + 0x28))(local_10,param_2);
  sub_FFF77628(local_10,2);
 }
 *(int *)(iVar1 + 8) = *(int *)(iVar1 + 8) + -1;
 return puVar2;
}

/* @@ 0xFFF7949F sub_FFF7949F | 80B | ghidra | callers(0):  */
undefined * sub_FFF7949F(uint param_1,undefined4 param_2,undefined4 param_3)
{
 uint *puVar1;
 undefined *puVar2;
 undefined *puVar3;
 puVar1 = DAT_00002bec;
 sub_FFF7A535(*DAT_00002bec);
 puVar2 = (undefined *)sub_FFF77630();
 puVar3 = sub_FFF77CAA(puVar1 + 9,-1,param_1);
 if (puVar2 == (undefined *)0x0) {
  puVar2 = sub_FFF77CAA(puVar1 + 7,-1,param_1);
  if (puVar3 == (undefined *)0x0) {
   puVar3 = puVar2;
  }
 }
 else {
  sub_FFF77CAA(puVar1 + 7,-1,param_1);
  puVar3 = puVar2;
 }
 sub_FFF7A54B(*puVar1);
 return puVar3;
}

/* @@ 0xFFF794EF sub_FFF794EF | 282B | ghidra | callers(3): sub_FFF79609, sub_FFF79684, sub_FFF796BD */
undefined * sub_FFF794EF(int *param_1,undefined1 *param_2)
{
 ushort uVar1;
 char cVar2;
 char *pcVar3;
 undefined1 *puVar4;
 char *pcVar5;
 int *piVar6;
 int iVar7;
 uint uVar8;
 bool bVar9;
 int local_90;
 undefined4 local_8c;
 uint local_88;
 char acStack_84 [4];
 undefined1 local_80;
 char acStack_74 [16];
 char acStack_64 [16];
 undefined2 local_54;
 undefined2 local_52;
 undefined1 auStack_50 [16];
 int local_40;
 int local_3c;
 int local_38;
 int local_34;
 int local_30;
 int local_2c;
 int local_28;
 int local_24;
 int local_20;
 int local_1c;
 int local_18;
 int local_14;
 local_90 = *param_1;
 local_8c = 0xffffffff;
 if (param_1[0xd] != 0) {
  local_8c = *(undefined4 *)(param_1[0xd] + 0xc);
 }
 pcVar5 = (&PTR_DAT_fff87f20)[(*param_1 >> 8 & 0xffU) * 2];
 pcVar3 = acStack_84;
 iVar7 = -1;
 uVar8 = *param_1 >> 4 & 0xf;
 do {
  if (iVar7 == 0) break;
  cVar2 = *pcVar5;
  pcVar5 = pcVar5 + 1;
  *pcVar3 = cVar2;
  pcVar3 = pcVar3 + 1;
  iVar7 = iVar7 + -1;
 } while (cVar2 != '\0');
 acStack_84[2] = ((byte)*param_1 & 0xf) + 0x30;
 acStack_84[3] = (char)uVar8 + 'a';
 if (uVar8 == 0xf) {
  acStack_84[3] = '*';
 }
 local_80 = 0;
 pcVar3 = acStack_64;
 pcVar5 = *(char **)param_1[5];
 iVar7 = -1;
 do {
  if (iVar7 == 0) break;
  cVar2 = *pcVar5;
  pcVar5 = pcVar5 + 1;
  *pcVar3 = cVar2;
  pcVar3 = pcVar3 + 1;
  iVar7 = iVar7 + -1;
 } while (cVar2 != '\0');
 pcVar5 = acStack_74;
 piVar6 = param_1 + 9;
 iVar7 = -1;
 do {
  if (iVar7 == 0) break;
  cVar2 = *(char *)piVar6;
  piVar6 = (int *)((int)piVar6 + 1);
  *pcVar5 = cVar2;
  pcVar5 = pcVar5 + 1;
  iVar7 = iVar7 + -1;
 } while (cVar2 != '\0');
 uVar1 = *(ushort *)(param_1 + 1);
 bVar9 = (uVar1 & 1) != 0;
 if (bVar9) {
  uVar1 = *(ushort *)(param_1 + 1);
 }
 local_88 = (uint)bVar9;
 if ((uVar1 & 2) != 0) {
  local_88 = bVar9 | 2;
  uVar1 = *(ushort *)(param_1 + 1);
 }
 if ((uVar1 & 0x400) != 0) {
  local_88 = local_88 | 4;
  uVar1 = *(ushort *)(param_1 + 1);
 }
 if ((uVar1 & 0x10) != 0) {
  local_88 = local_88 | 0x10;
  uVar1 = *(ushort *)(param_1 + 1);
 }
 if ((uVar1 & 0x20) != 0) {
  local_88 = local_88 | 0x20;
  uVar1 = *(ushort *)(param_1 + 1);
 }
 if ((uVar1 & 0x40) != 0) {
  local_88 = local_88 | 0x40;
 }
 local_52 = *(undefined2 *)(param_1 + 0x1d);
 puVar4 = auStack_50;
 piVar6 = param_1 + 0x19;
 for (iVar7 = 0x10; iVar7 != 0; iVar7 = iVar7 + -1) {
  *puVar4 = *(undefined1 *)piVar6;
  puVar4 = puVar4 + 1;
  piVar6 = (int *)((int)piVar6 + 1);
 }
 local_40 = param_1[0x18];
 local_3c = 1 << (*(byte *)((int)param_1 + 0x47) & 0x1f);
 local_38 = param_1[0x16];
 local_34 = param_1[0x17];
 local_30 = param_1[0x14];
 local_2c = param_1[0x15];
 local_28 = 1 << (*(byte *)((int)param_1 + 0x45) & 0x1f);
 local_24 = 1 << (*(byte *)((int)param_1 + 0x46) & 0x1f);
 local_20 = 1 << (*(byte *)((int)param_1 + 0x47) & 0x1f);
 local_1c = param_1[0x12];
 local_18 = param_1[0x13];
 local_14 = param_1[0x10] << (*(byte *)(param_1 + 0x11) & 0x1f);
 local_54 = *(undefined2 *)((int)param_1 + 0x76);
 iVar7 = sub_FFF7A57D(param_2,(undefined1 *)&local_90,0x80);
 if (iVar7 == 0x80) {
  return (undefined *)0x0;
 }
 return &DAT_ffffb9ea;
}

/* @@ 0xFFF79609 sub_FFF79609 | 76B | ghidra | callers(1): sub_FFF79655 */
undefined * sub_FFF79609(int *param_1,int param_2,undefined1 *param_3)
{
 undefined *puVar1;
 undefined *puVar2;
 puVar2 = (undefined *)0x0;
 while ((param_1 != (int *)0x0 && ((int)puVar2 < param_2))) {
  puVar1 = sub_FFF794EF(param_1,param_3);
  param_3 = param_3 + 0x80;
  if (puVar1 != (undefined *)0x0) {
   return &DAT_ffffb9ea;
  }
  puVar2 = puVar2 + 1;
  if ((int *)param_1[6] != (int *)0x0) {
   puVar1 = sub_FFF79609((int *)param_1[6],param_2 - (int)puVar2,param_3);
   if ((int)puVar1 < 0) {
    return puVar1;
   }
   puVar2 = puVar2 + (int)puVar1;
   param_3 = param_3 + (int)puVar1 * 0x80;
  }
  param_1 = (int *)param_1[7];
 }
 return puVar2;
}

/* @@ 0xFFF79655 sub_FFF79655 | 47B | ghidra | callers(1): sub_FFF6109D */
undefined * sub_FFF79655(int param_1,undefined1 *param_2,undefined4 param_3)
{
 uint *puVar1;
 undefined *puVar2;
 puVar1 = DAT_00002bec;
 sub_FFF7A535(*DAT_00002bec);
 sub_FFF78068(0);
 puVar2 = sub_FFF79609((int *)puVar1[3],param_1,param_2);
 sub_FFF7A54B(*puVar1);
 return puVar2;
}

/* @@ 0xFFF79684 sub_FFF79684 | 57B | ghidra | callers(3): sub_FFF79B1D, sub_FFF79FC9, sub_FFF7A680 */
undefined * sub_FFF79684(int param_1,undefined1 *param_2)
{
 uint *puVar1;
 int *piVar2;
 undefined *puVar3;
 puVar1 = DAT_00002bec;
 sub_FFF7A535(*DAT_00002bec);
 sub_FFF78068(0);
 piVar2 = sub_FFF77FA9((int *)puVar1[3],param_1);
 puVar3 = &DAT_ffffb9fa;
 if (piVar2 != (int *)0x0) {
  puVar3 = sub_FFF794EF(piVar2,param_2);
 }
 sub_FFF7A54B(*puVar1);
 return puVar3;
}

/* @@ 0xFFF796BD sub_FFF796BD | 63B | ghidra | callers(1): sub_FFF60E76 */
undefined * sub_FFF796BD(char *param_1,undefined1 *param_2)
{
 uint *puVar1;
 undefined *puVar2;
 int *piVar3;
 puVar1 = DAT_00002bec;
 puVar2 = sub_FFF77E01(param_1);
 if (-1 < (int)puVar2) {
  sub_FFF7A535(*puVar1);
  sub_FFF78068(0);
  piVar3 = sub_FFF77FA9((int *)puVar1[3],(int)puVar2);
  puVar2 = &DAT_ffffb9fa;
  if (piVar3 != (int *)0x0) {
   puVar2 = sub_FFF794EF(piVar3,param_2);
  }
  sub_FFF7A54B(*puVar1);
 }
 return puVar2;
}

/* @@ 0xFFF796FC sub_FFF796FC | 66B | ghidra | callers(1): sub_FFF7A65F */
undefined * sub_FFF796FC(char *param_1)
{
 uint *puVar1;
 undefined *puVar2;
 int *piVar3;
 undefined *puVar4;
 puVar1 = DAT_00002bec;
 puVar2 = sub_FFF77E01(param_1);
 puVar4 = (undefined *)0x0;
 if ((int)puVar2 < 0) {
  return puVar2;
 }
 sub_FFF7A535(*puVar1);
 sub_FFF78068(0);
 piVar3 = sub_FFF77FA9((int *)puVar1[3],(int)puVar2);
 if (piVar3 == (int *)0x0) {
  puVar4 = &DAT_ffffb9fa;
 }
 else {
  *(byte *)(piVar3 + 1) = *(byte *)(piVar3 + 1) | 4;
 }
 sub_FFF7A54B(*puVar1);
 return puVar4;
}

/* @@ 0xFFF7973E sub_FFF7973E | 124B | ghidra | callers(2): sub_FFF797BA, sub_FFF79885 */
undefined *
sub_FFF7973E(undefined1 *param_1,undefined *param_2,undefined4 param_3,undefined1 *param_4,
      undefined1 *param_5,undefined1 *param_6)
{
 undefined *puVar1;
 int iVar2;
 undefined *puVar3;
 undefined *local_18;
 undefined4 local_14;
 int local_10;
 local_18 = param_2;
 if (-1 < (int)param_2) {
  local_14 = param_3;
  if ((param_4 != (undefined1 *)0x0) && (param_5 != (undefined1 *)0x0)) {
   iVar2 = sub_FFF7A572((undefined1 *)&local_10,param_5,4);
   if (iVar2 != 4) goto LAB_fff797ae;
   if (((int)local_18 < 0x10) && ((int)local_18 < local_10)) {
    puVar3 = local_18 + 1;
   }
   else {
    puVar3 = local_18;
   }
   if (local_10 < (int)puVar3) goto LAB_fff797ae;
   puVar1 = (undefined *)sub_FFF7A57D(param_4,param_1,(int)puVar3);
   if ((puVar1 != puVar3) ||
    (iVar2 = sub_FFF7A57D(param_5,(undefined1 *)&local_18,4), iVar2 != 4)) goto LAB_fff797ae;
  }
  if ((param_6 != (undefined1 *)0x0) &&
   (iVar2 = sub_FFF7A57D(param_6,(undefined1 *)&local_14,4), iVar2 != 4)) {
LAB_fff797ae:
   return &DAT_ffffb9ea;
  }
 }
 return local_18;
}

/* @@ 0xFFF797BA sub_FFF797BA | 203B | ghidra | callers(0):  */
undefined * sub_FFF797BA(char *param_1,undefined1 *param_2,undefined1 *param_3,undefined1 *param_4)
{
 byte bVar1;
 byte bVar2;
 uint *puVar3;
 undefined *puVar4;
 int *piVar5;
 byte *pbVar6;
 byte *pbVar7;
 undefined *puVar8;
 int iVar9;
 bool bVar10;
 bool bVar11;
 int local_2c;
 byte abStack_28 [16];
 puVar3 = DAT_00002bec;
 puVar4 = sub_FFF77E01(param_1);
 if ((int)puVar4 < 0) {
  return puVar4;
 }
 sub_FFF7A535(*puVar3);
 sub_FFF78068(0);
 piVar5 = sub_FFF77FA9((int *)puVar3[3],(int)puVar4);
 if (piVar5 == (int *)0x0) {
  puVar4 = &DAT_ffffb9fa;
  goto LAB_fff79876;
 }
 piVar5[2] = piVar5[2] + 1;
 puVar4 = (undefined *)(**(code **)(piVar5[4] + 0x3c))(puVar4,piVar5,abStack_28,&local_2c);
 puVar4 = sub_FFF7973E(abStack_28,puVar4,local_2c,param_2,param_3,param_4);
 if ((int)puVar4 < 0) {
  *(byte *)(piVar5 + 1) = *(byte *)(piVar5 + 1) | 4;
 }
 else {
  if (puVar4 == (undefined *)(uint)*(ushort *)(piVar5 + 0x1d)) {
   pbVar6 = (byte *)(piVar5 + 0x19);
   pbVar7 = abStack_28;
   bVar10 = true;
   if (puVar4 == (undefined *)0x0) {
    iVar9 = 0;
   }
   else {
    bVar11 = false;
    puVar8 = puVar4;
    while (puVar8 != (undefined *)0x0) {
     bVar1 = *pbVar6;
     bVar2 = *pbVar7;
     pbVar6 = pbVar6 + 1;
     pbVar7 = pbVar7 + 1;
     puVar8 = puVar8 + -1;
     bVar10 = bVar2 <= bVar1;
     bVar11 = bVar1 == bVar2;
     if ((bVar1 != bVar2) || (bVar1 == 0)) break;
    }
    iVar9 = (uint)bVar10 - (uint)(!bVar10 || bVar11);
   }
   if ((iVar9 == 0) && (piVar5[0x18] == local_2c)) {
    *(byte *)(piVar5 + 1) = *(byte *)(piVar5 + 1) & 0xfb;
    sub_FFF77CAA(puVar3 + 9,*piVar5,1);
    sub_FFF77CAA(puVar3 + 7,*piVar5,1);
    goto LAB_fff79870;
   }
  }
  *(byte *)(piVar5 + 1) = *(byte *)(piVar5 + 1) | 4;
  puVar4 = &DAT_ffffb9fb;
 }
LAB_fff79870:
 piVar5[2] = piVar5[2] + -1;
LAB_fff79876:
 sub_FFF7A54B(*puVar3);
 return (undefined *)((uint)((int)puVar4 < 1) * (int)puVar4);
}

/* @@ 0xFFF79885 sub_FFF79885 | 110B | ghidra | callers(0):  */
undefined *
sub_FFF79885(char *param_1,char *param_2,undefined1 *param_3,undefined1 *param_4,undefined1 *param_5
      )
{
 uint *puVar1;
 undefined *puVar2;
 undefined *puVar3;
 int local_2c;
 undefined4 local_28;
 undefined1 auStack_24 [16];
 puVar1 = DAT_00002bec;
 puVar2 = sub_FFF77E01(param_1);
 if ((int)puVar2 < 0) {
  return puVar2;
 }
 puVar3 = sub_FFF77EA6(param_2,&local_2c);
 if (puVar3 == (undefined *)0x0) {
  sub_FFF7A535(*puVar1);
  sub_FFF78068(0);
  puVar2 = (undefined *)
      (**(code **)(*(int *)(local_2c + 4) + 0x3c))(puVar2,0,auStack_24,&local_28);
  puVar3 = sub_FFF7973E(auStack_24,puVar2,local_28,param_3,param_4,param_5);
  puVar3 = (undefined *)((uint)((int)puVar3 < 1) * (int)puVar3);
  sub_FFF7A54B(*puVar1);
 }
 return puVar3;
}

/* @@ 0xFFF798F3 sub_FFF798F3 | 220B | ghidra | callers(1): sub_FFF799CF */
uint sub_FFF798F3(undefined4 *param_1,uint param_2,int param_3,int param_4,undefined1 *param_5,
        uint param_6,int *param_7)
{
 int iVar1;
 int iVar2;
 undefined4 extraout_R2;
 undefined4 extraout_R2_00;
 undefined4 uVar3;
 undefined4 extraout_R3;
 undefined4 extraout_R3_00;
 undefined4 uVar4;
 int *piVar5;
 int iVar6;
 uint uVar7;
 uint uVar8;
 int local_40;
 int local_3c;
 undefined1 local_38;
 undefined1 local_37;
 undefined4 local_34;
 int local_30;
 int local_2c;
 uint local_28;
 int *local_24;
 local_28 = param_2 & 4;
 uVar7 = 0;
 piVar5 = (int *)*param_1;
 local_2c = param_4;
 while (piVar5 != (int *)0x0) {
  local_24 = (int *)piVar5[7];
  if ((((piVar5[1] == 0) &&
    (((*(ushort *)(piVar5 + 2) & 0x800) != 0 ||
     ((local_28 != 0 && ((*(ushort *)(piVar5 + 2) & 0x400) != 0)))))) &&
    ((param_3 < 0 || (param_3 == *piVar5)))) && ((local_2c == -1 || (local_2c == piVar5[4])))) {
   iVar6 = 0x14;
   if ((param_2 & 1) != 0) {
    iVar6 = piVar5[5] + 0x14;
   }
   uVar8 = uVar7 + iVar6;
   if (uVar8 <= param_6) {
    local_40 = *piVar5;
    local_3c = piVar5[4];
    local_30 = piVar5[5];
    if ((*(ushort *)(piVar5 + 2) & 1) == 0) {
     local_38 = 2;
     local_37 = *(undefined1 *)(piVar5[3] + 0x46);
     local_34 = *(undefined4 *)(piVar5[3] + 0x4c);
    }
    else {
     local_38 = 1;
     local_37 = *(undefined1 *)(piVar5[3] + 0x45);
     local_34 = *(undefined4 *)(piVar5[3] + 0x48);
    }
    iVar1 = sub_FFF7A57D(param_5,(undefined1 *)&local_40,0x14);
    uVar3 = extraout_R2;
    uVar4 = extraout_R3;
    if ((param_2 & 1) != 0) {
     iVar2 = sub_FFF7A57D(param_5 + 0x14,(undefined1 *)piVar5[6],piVar5[5]);
     iVar1 = iVar1 + iVar2;
     uVar3 = extraout_R2_00;
     uVar4 = extraout_R3_00;
    }
    if ((iVar1 == iVar6) && (param_5 = param_5 + iVar6, uVar7 = uVar8, (param_2 & 2) != 0)) {
     sub_FFF7724A(piVar5,uVar3,uVar4);
    }
   }
   *param_7 = *param_7 + iVar6;
  }
  piVar5 = local_24;
 }
 return uVar7;
}

/* @@ 0xFFF799CF sub_FFF799CF | 136B | ghidra | callers(0):  */
undefined *
sub_FFF799CF(uint param_1,int param_2,int param_3,undefined1 *param_4,uint param_5,
      undefined1 *param_6)
{
 uint *puVar1;
 uint uVar2;
 int iVar3;
 undefined *puVar4;
 int local_1c;
 puVar1 = DAT_00002bec;
 puVar4 = (undefined *)0x0;
 local_1c = 0;
 if ((param_1 & 0x30) != 0) {
  if ((param_1 & 2) != 0) {
   param_1 = param_1 | 1;
  }
  sub_FFF7A535(*DAT_00002bec);
  if ((param_1 & 0x10) != 0) {
   puVar4 = (undefined *)
       sub_FFF798F3(puVar1 + 9,param_1,param_2,param_3,param_4,param_5,&local_1c);
   param_4 = param_4 + (int)puVar4;
   param_5 = param_5 - (int)puVar4;
  }
  if ((param_1 & 0x20) != 0) {
   uVar2 = sub_FFF798F3(puVar1 + 7,param_1,param_2,param_3,param_4,param_5,&local_1c);
   puVar4 = puVar4 + uVar2;
  }
  sub_FFF7A54B(*puVar1);
  iVar3 = sub_FFF7A57D(param_6,(undefined1 *)&local_1c,4);
  if (iVar3 == 4) {
   return puVar4;
  }
 }
 return &DAT_ffffb9ea;
}

/* @@ 0xFFF79A57 sub_FFF79A57 | 5B | ghidra | callers(0):  */
undefined * sub_FFF79A57(void)
{
 return &DAT_ffffb9e7;
}

/* @@ 0xFFF79A5C sub_FFF79A5C | 32B | ghidra | callers(0):  */
void sub_FFF79A5C(char *param_1,undefined4 param_2)
{
 undefined *puVar1;
 undefined1 auStack_3c [16];
 undefined4 local_2c;
 puVar1 = sub_FFF790A0(param_1,auStack_3c);
 if (puVar1 == (undefined *)0x0) {
  local_2c = param_2;
  sub_FFF79182(param_1,auStack_3c);
 }
 return;
}

/* @@ 0xFFF79A7C sub_FFF79A7C | 37B | ghidra | callers(0):  */
void sub_FFF79A7C(char *param_1,undefined4 *param_2)
{
 undefined *puVar1;
 undefined1 auStack_3c [28];
 undefined4 local_20;
 undefined4 local_1c;
 puVar1 = sub_FFF790A0(param_1,auStack_3c);
 if (puVar1 == (undefined *)0x0) {
  local_1c = *param_2;
  local_20 = param_2[2];
  sub_FFF79182(param_1,auStack_3c);
 }
 return;
}

/* @@ 0xFFF79AA1 sub_FFF79AA1 | 86B | ghidra | callers(0):  */
undefined * sub_FFF79AA1(char *param_1,undefined4 *param_2)
{
 undefined *puVar1;
 undefined4 local_38;
 undefined4 local_34;
 char local_2a;
 uint local_28;
 undefined4 local_24;
 undefined4 local_20;
 undefined4 local_1c;
 undefined4 local_18;
 puVar1 = sub_FFF790A0(param_1,(undefined1 *)&local_38);
 if (puVar1 != (undefined *)0x0) {
  return puVar1;
 }
 *param_2 = local_38;
 param_2[6] = local_38;
 param_2[1] = local_34;
 param_2[2] = local_28;
 if (local_2a == '\x01') {
  local_28 = local_28 | 0x8000;
 }
 else if (local_2a == '\x02') {
  local_28 = local_28 | 0x4000;
 }
 else {
  if (local_2a != '\x03') goto LAB_fff79ad9;
  local_28 = local_28 | 0xa000;
 }
 param_2[2] = local_28;
LAB_fff79ad9:
 param_2[3] = 1;
 param_2[4] = 0;
 param_2[5] = 0;
 param_2[7] = local_18;
 param_2[8] = local_1c;
 param_2[9] = local_20;
 param_2[10] = local_24;
 return (undefined *)0x0;
}

/* @@ 0xFFF79AF7 sub_FFF79AF7 | 38B | ghidra | callers(2): sub_FFF79B1D, sub_FFF79CFD */
undefined4 sub_FFF79AF7(void)
{
 int iVar1;
 undefined4 uVar2;
 uVar2 = 0;
 iVar1 = sub_FFF716AC('\0');
 if ((iVar1 < 0) || (iVar1 = sub_FFF71A8D('\0',&DAT_00002bf4), iVar1 < 0)) {
  uVar2 = 0xffffffff;
 }
 return uVar2;
}

/* @@ 0xFFF79B1D sub_FFF79B1D | 260B | ghidra | callers(1): sub_FFF79C3D */
int * sub_FFF79B1D(char *param_1,int param_2)
{
 undefined *puVar1;
 int *piVar2;
 int iVar3;
 undefined1 *puVar4;
 uint uVar5;
 undefined1 auStack_90 [128];
 undefined1 auStack_10 [4];
 puVar1 = sub_FFF77E01(param_1);
 piVar2 = (int *)sub_FFF79684((uint)puVar1 & 0xff,auStack_90);
 if (param_2 != 0) {
  if (param_2 != 1) {
   return piVar2;
  }
  piVar2 = sub_FFF78653(param_1,0);
  if (piVar2 == (int *)0x0) {
   piVar2 = (int *)0x0;
  }
  else {
   piVar2 = sub_FFF78653(param_1,1);
  }
  puVar4 = &DAT_00002bf4;
  for (iVar3 = 0xc; iVar3 != 0; iVar3 = iVar3 + -1) {
   *puVar4 = 0;
   puVar4 = puVar4 + 1;
  }
  DAT_000017a4 = 0;
  return piVar2;
 }
 if (piVar2 == (int *)0x0) {
  piVar2 = sub_FFF78653(param_1,1);
  if (piVar2 != (int *)0x0) {
   DAT_000017a4 = 0xffffffff;
   return piVar2;
  }
 }
 else if (piVar2 != (int *)&DAT_ffffb9fa) {
  DAT_000017a4 = 0xffffffff;
  return piVar2;
 }
 iVar3 = sub_FFF79AF7();
 if (iVar3 == 0) {
  piVar2 = (int *)0x0;
 }
 else {
  piVar2 = (int *)sub_FFF79AF7();
 }
 if (piVar2 == (int *)0x0) {
  uVar5 = 0x24;
  if (DAT_00002bf5 != '\0') {
   uVar5 = 0x25;
  }
  piVar2 = (int *)sub_FFF78395(param_1,"C:","fat",uVar5);
  if (piVar2 == (int *)&DAT_ffffb9fb) {
   piVar2 = (int *)sub_FFF78395(param_1,"C:","fat",uVar5 | 2);
  }
  if (piVar2 == (int *)0x0) {
   DAT_00011a25 = 3;
   DAT_00011608 = 1;
   sub_FFF5E522(auStack_10,0xff,1);
   DAT_000017a4 = 1;
   return (int *)0x0;
  }
 }
 DAT_000017a4 = 0xffffffff;
 return piVar2;
}

/* @@ 0xFFF79C21 sub_FFF79C21 | 28B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF79C21(void)
{
 DAT_000088ee = 0;
 DAT_000088ec = 4;
 DAT_0001327b = 0;
 return;
}

/* @@ 0xFFF79C3D sub_FFF79C3D | 166B | ghidra | callers(1): sub_FFF4306A */
int * sub_FFF79C3D(void)
{
 int *piVar1;
 char local_8 [8];
 builtin_strncpy(local_8,"sd0",4);
 piVar1 = (int *)sub_FFF71A5E('\0',(int)(local_8 + 4));
 if (-1 < (int)piVar1) {
  sub_FFF35CF7();
  if (DAT_0001327b != '\0') {
   if (((DAT_000088ee == 1) && (local_8[4] == 1)) && (DAT_000017a4 != 1)) {
    DAT_000088ee = 0;
   }
   DAT_0001327b = '\0';
  }
  piVar1 = (int *)sub_FFF35D14();
  if ((byte)local_8[4] != DAT_000088ee) {
   if ((byte)local_8[4] != 1) {
    DAT_000088ec = 4;
    DAT_000088ee = (ushort)(byte)local_8[4];
LAB_fff79cd2:
    sub_FFF7170F('\0');
    piVar1 = sub_FFF79B1D(local_8,1);
    return piVar1;
   }
   DAT_000088ec = DAT_000088ec + -1;
   if (DAT_000088ec == 0) {
    DAT_000088ec = 4;
    DAT_000088ee = (ushort)(byte)local_8[4];
    piVar1 = sub_FFF79B1D(local_8,0);
    if (piVar1 == (int *)&DAT_ffffb9ff) {
     DAT_000088ee = 0;
     goto LAB_fff79cd2;
    }
   }
  }
 }
 return piVar1;
}

/* @@ 0xFFF79CE3 sub_FFF79CE3 | 10B | ghidra | callers(1): sub_FFF64B25 */
void sub_FFF79CE3(void)
{
 DAT_0001327b = 1;
 return;
}

/* @@ 0xFFF79CED sub_FFF79CED | 16B | ghidra | callers(2): sub_FFF60E76, sub_FFF64B25 */
undefined1 sub_FFF79CED(void)
{
 undefined1 local_4 [4];
 local_4[0] = 0;
 sub_FFF71A5E('\0',(int)local_4);
 return local_4[0];
}

/* @@ 0xFFF79CFD sub_FFF79CFD | 175B | ghidra | callers(0):  */
undefined *
sub_FFF79CFD(uint param_1,undefined4 param_2,uint *param_3,undefined4 *param_4,undefined4 *param_5,
      undefined4 *param_6)
{
 int iVar1;
 uint uVar2;
 byte abStack_25c [512];
 char cStack_5c;
 char local_5b;
 undefined4 local_50;
 undefined4 local_4c;
 uVar2 = 0xfff79d0c;
 iVar1 = sub_FFF79AF7();
 if ((iVar1 == 0) && (*param_3 = param_1 & 0xf, (param_1 & 0xf) == 0)) {
  *param_6 = 9;
  if (((int)param_1 >> 4 & 0xfU) == 0xf) {
LAB_fff79d8a:
   *param_4 = 0;
   *param_5 = DAT_00002bfc;
   return (undefined *)0x0;
  }
  iVar1 = sub_FFF71742('\0',0,1,abStack_25c,uVar2 & 0xffffff);
  if (iVar1 < 0) {
   return &DAT_ffffb9ff;
  }
  iVar1 = sub_FFF7A1B8((char *)abStack_25c,&cStack_5c);
  if (iVar1 == 0) {
   if ((((((local_5b == '\x01') || (local_5b == '\x04')) || (local_5b == '\x06')) ||
     ((local_5b == '\f' || (local_5b == '\v')))) ||
     ((local_5b == '\x0e' || ((local_5b == '\x1b' || (local_5b == '\x1c')))))) ||
    (local_5b == '\x1e')) {
    *param_4 = local_50;
    *param_5 = local_4c;
    return (undefined *)0x0;
   }
  }
  else if (iVar1 == 1) goto LAB_fff79d8a;
 }
 return &DAT_ffffb9fd;
}

/* @@ 0xFFF79DAC sub_FFF79DAC | 3B | ghidra | callers(0):  */
undefined4 sub_FFF79DAC(void)
{
 return 0;
}

/* @@ 0xFFF79DAF sub_FFF79DAF | 59B | ghidra | callers(0):  */
undefined *
sub_FFF79DAF(undefined4 param_1,undefined4 param_2,int param_3,byte *param_4,undefined *param_5)
{
 int iVar1;
 uint uVar2;
 char local_c [4];
 uVar2 = 0xfff79dbf;
 sub_FFF71A5E('\0',(int)local_c);
 if ((local_c[0] == '\x01') &&
  (iVar1 = sub_FFF71742('\0',param_3,(uint)param_5 & 0xffff,param_4,uVar2 & 0xffffff), -1 < iVar1
  )) {
  return param_5;
 }
 return &DAT_ffffb9ff;
}

/* @@ 0xFFF79DEA sub_FFF79DEA | 59B | ghidra | callers(0):  */
undefined *
sub_FFF79DEA(undefined4 param_1,undefined4 param_2,int param_3,byte *param_4,undefined *param_5)
{
 int iVar1;
 uint uVar2;
 char local_c [4];
 uVar2 = 0xfff79dfa;
 sub_FFF71A5E('\0',(int)local_c);
 if ((local_c[0] == '\x01') &&
  (iVar1 = sub_FFF718BC('\0',param_3,(uint)param_5 & 0xffff,param_4,uVar2 & 0xffffff), -1 < iVar1
  )) {
  return param_5;
 }
 return &DAT_ffffb9ff;
}

/* @@ 0xFFF79E25 sub_FFF79E25 | 9B | ghidra | callers(1): sub_FFF659E5 */
undefined1 sub_FFF79E25(void)
{
 return DAT_00002bf5;
}

/* @@ 0xFFF79E2E sub_FFF79E2E | 35B | ghidra | callers(5): sub_FFF79E51, sub_FFF79EA8, sub_FFF79ECF, sub_FFF79F05, sub_FFF79F3B */
undefined ** sub_FFF79E2E(int param_1)
{
 if ((param_1 >> 8 & 0xffU) == 0) {
  return &PTR_sub_FFF79CFD_fff87f44;
 }
 return (undefined **)0x0;
}

/* @@ 0xFFF79E51 sub_FFF79E51 | 87B | ghidra | callers(1): sub_FFF76841 */
undefined * sub_FFF79E51(int param_1,undefined4 param_2,undefined1 *param_3)
{
 undefined **ppuVar1;
 undefined *puVar2;
 int iVar3;
 undefined1 auStack_1c [4];
 undefined1 auStack_18 [4];
 undefined1 auStack_14 [4];
 undefined1 auStack_10 [4];
 ppuVar1 = sub_FFF79E2E(param_1);
 if (ppuVar1 == (undefined **)0x0) {
  return &DAT_ffffb9fa;
 }
 puVar2 = &DAT_ffffb9e7;
 if ((code *)*ppuVar1 != (code *)0x0) {
  puVar2 = (undefined *)
      (*(code *)*ppuVar1)(param_1,param_2,auStack_1c,auStack_18,auStack_14,auStack_10);
  if ((puVar2 == (undefined *)0x0) &&
   (iVar3 = sub_FFF7A57D(param_3,auStack_1c,0x10), iVar3 != 0x10)) {
   puVar2 = &DAT_ffffb9ea;
  }
 }
 return puVar2;
}

/* @@ 0xFFF79EA8 sub_FFF79EA8 | 39B | ghidra | callers(1): sub_FFF76841 */
undefined * sub_FFF79EA8(undefined4 param_1,int param_2)
{
 undefined **ppuVar1;
 undefined *puVar2;
 ppuVar1 = sub_FFF79E2E(param_2);
 if (ppuVar1 == (undefined **)0x0) {
  return &DAT_ffffb9fa;
 }
 puVar2 = &DAT_ffffb9e7;
 if ((code *)ppuVar1[1] != (code *)0x0) {
  puVar2 = (undefined *)(*(code *)ppuVar1[1])(param_1,param_2);
 }
 return puVar2;
}

/* @@ 0xFFF79ECF sub_FFF79ECF | 54B | ghidra | callers(0):  */
undefined *
sub_FFF79ECF(undefined4 param_1,int param_2,undefined4 param_3,undefined4 param_4,undefined4 param_5
      )
{
 undefined **ppuVar1;
 undefined *puVar2;
 ppuVar1 = sub_FFF79E2E(param_2);
 if (ppuVar1 == (undefined **)0x0) {
  return &DAT_ffffb9fa;
 }
 puVar2 = &DAT_ffffb9e7;
 if ((code *)ppuVar1[2] != (code *)0x0) {
  puVar2 = (undefined *)(*(code *)ppuVar1[2])(param_1,param_2,param_3,param_4,param_5);
 }
 return puVar2;
}

/* @@ 0xFFF79F05 sub_FFF79F05 | 54B | ghidra | callers(0):  */
undefined *
sub_FFF79F05(undefined4 param_1,int param_2,undefined4 param_3,undefined4 param_4,undefined4 param_5
      )
{
 undefined **ppuVar1;
 undefined *puVar2;
 ppuVar1 = sub_FFF79E2E(param_2);
 if (ppuVar1 == (undefined **)0x0) {
  return &DAT_ffffb9fa;
 }
 puVar2 = &DAT_ffffb9e7;
 if ((code *)ppuVar1[3] != (code *)0x0) {
  puVar2 = (undefined *)(*(code *)ppuVar1[3])(param_1,param_2,param_3,param_4,param_5);
 }
 return puVar2;
}

/* @@ 0xFFF79F3B sub_FFF79F3B | 142B | ghidra | callers(0):  */
undefined * sub_FFF79F3B(int param_1,uint param_2,undefined1 *param_3)
{
 uint uVar1;
 undefined **ppuVar2;
 undefined1 *puVar3;
 undefined *puVar4;
 uint uVar5;
 undefined1 auStack_98 [128];
 ppuVar2 = sub_FFF79E2E(param_1);
 puVar3 = auStack_98;
 if (ppuVar2 == (undefined **)0x0) {
  return &DAT_ffffb9fa;
 }
 if (ppuVar2[4] == (undefined *)0x0) {
  return &DAT_ffffb9e7;
 }
 uVar1 = param_2 & 0xffff;
 if ((0x80 < uVar1) && (puVar3 = (undefined1 *)sub_FFF7A894(), puVar3 == (undefined1 *)0x0)) {
  return &DAT_ffffb9fc;
 }
 if ((((uVar1 != 0) && ((param_2 & 0x40000000) != 0)) &&
   (uVar5 = sub_FFF7A572(puVar3,param_3,uVar1), uVar5 != uVar1)) ||
  (((puVar4 = (undefined *)(*(code *)ppuVar2[4])(param_1,param_2,puVar3),
   puVar4 == (undefined *)0x0 && (uVar1 != 0)) &&
   (((param_2 & 0x80000000) != 0 && (uVar5 = sub_FFF7A57D(param_3,puVar3,uVar1), uVar5 != uVar1))
   )))) {
  puVar4 = &DAT_ffffb9ea;
 }
 if (0x80 < uVar1) {
  sub_FFF7A897();
 }
 return puVar4;
}

/* @@ 0xFFF79FC9 sub_FFF79FC9 | 472B | ghidra | callers(0):  */
char * sub_FFF79FC9(char *param_1,int param_2,undefined4 param_3)
{
 char cVar1;
 char *pcVar2;
 undefined1 *puVar3;
 char *pcVar4;
 char *pcVar5;
 char *pcVar6;
 int iVar7;
 int iVar8;
 int extraout_R3;
 int iVar9;
 int extraout_R3_00;
 int iVar10;
 int local_160;
 int local_15c;
 char *local_158;
 undefined2 local_154;
 char local_152;
 undefined4 local_134;
 undefined4 local_130;
 char acStack_12c [2];
 undefined4 local_12a [3];
 undefined1 auStack_11c [56];
 char acStack_e4 [20];
 char acStack_d0 [20];
 undefined1 auStack_bc [28];
 char acStack_a0 [100];
 char *local_3c;
 int local_38;
 undefined4 local_34;
 undefined1 *local_30;
 int local_2c;
 int local_28;
 int local_24;
 *param_1 = '\0';
 local_3c = param_1;
 local_38 = param_2;
 local_34 = param_3;
 pcVar2 = sub_FFF790A0(".",(undefined1 *)&local_160);
 local_30 = (undefined1 *)&local_160;
 if ((int)pcVar2 < 0) {
  return pcVar2;
 }
 pcVar2 = acStack_12c;
 pcVar6 = "..";
 iVar7 = 3;
 do {
  if (iVar7 == 0) break;
  cVar1 = *pcVar6;
  pcVar6 = pcVar6 + 1;
  *pcVar2 = cVar1;
  pcVar2 = pcVar2 + 1;
  iVar7 = iVar7 + -1;
 } while (cVar1 != '\0');
 iVar10 = 0;
 local_2c = 4;
 iVar7 = local_160;
 iVar9 = local_15c;
LAB_fff7a00c:
 pcVar2 = sub_FFF790A0(acStack_12c,local_30);
 if ((int)pcVar2 < 0) {
  return pcVar2;
 }
 local_28 = local_15c;
 local_24 = local_160;
 if ((local_15c != iVar9) || (iVar7 != local_160)) {
  puVar3 = auStack_11c;
  for (iVar8 = 0x38; iVar8 != 0; iVar8 = iVar8 + -1) {
   *puVar3 = 0;
   puVar3 = puVar3 + 1;
  }
  pcVar2 = sub_FFF78A9E(acStack_12c,0,0,auStack_11c);
  if ((int)pcVar2 < 0) {
   return pcVar2;
  }
  pcVar6 = acStack_d0;
  local_130 = 0;
  iVar8 = extraout_R3;
  local_158 = pcVar6;
  while( true ) {
   local_154 = 0x14;
   local_134 = local_130;
   pcVar5 = sub_FFF79322((int)pcVar2,(undefined1 *)&local_160,iVar8);
   if ((int)pcVar5 < 1) break;
   if (local_152 == '\x03') {
    if (local_15c != 0) goto LAB_fff7a0c6;
    pcVar6 = acStack_e4;
    pcVar5 = acStack_d0;
    iVar8 = -1;
    do {
     if (iVar8 == 0) break;
     cVar1 = *pcVar5;
     pcVar5 = pcVar5 + 1;
     *pcVar6 = cVar1;
     pcVar6 = pcVar6 + 1;
     iVar8 = iVar8 + -1;
    } while (cVar1 != '\0');
    pcVar6 = acStack_e4;
   }
   else {
    if (((local_152 == '\x02') && (iVar9 == local_15c)) && (iVar7 == local_160)) {
     iVar7 = -1;
     pcVar4 = pcVar6;
     goto code_r0xfff7a07e;
    }
LAB_fff7a0c6:
    pcVar6 = acStack_d0;
    iVar8 = extraout_R3_00;
   }
  }
  goto LAB_fff7a0de;
 }
 goto LAB_fff7a116;
 while( true ) {
  cVar1 = *pcVar4;
  pcVar4 = pcVar4 + 1;
  iVar7 = iVar7 + -1;
  if (cVar1 == '\0') break;
code_r0xfff7a07e:
  if (iVar7 == 0) break;
 }
 param_2 = (param_2 - (-2 - iVar7)) + -1;
 if (param_2 < 0) {
  sub_FFF792EB((int)pcVar2,0);
  goto LAB_fff7a189;
 }
 pcVar4 = local_3c + param_2;
 iVar9 = -1;
 do {
  if (iVar9 == 0) break;
  cVar1 = *pcVar6;
  pcVar6 = pcVar6 + 1;
  *pcVar4 = cVar1;
  pcVar4 = pcVar4 + 1;
  iVar9 = iVar9 + -1;
 } while (cVar1 != '\0');
 local_3c[param_2 + (-2 - iVar7)] = (char)local_34;
LAB_fff7a0de:
 sub_FFF792EB((int)pcVar2,0);
 if ((int)pcVar5 < 0) {
  return pcVar5;
 }
 if (pcVar5 == (char *)0x0) goto LAB_fff7a190;
 *(undefined4 *)((int)local_12a + iVar10 * 3) = 0x2f2e2e00;
 iVar10 = iVar10 + 1;
 local_2c = local_2c + -1;
 iVar7 = local_24;
 iVar9 = local_28;
 if (local_2c == 0) goto LAB_fff7a116;
 goto LAB_fff7a00c;
LAB_fff7a116:
 if (3 < iVar10) {
LAB_fff7a190:
  return &DAT_ffffb9f3;
 }
 pcVar2 = sub_FFF79684(iVar7,auStack_bc);
 if ((int)pcVar2 < 0) {
  return pcVar2;
 }
 pcVar2 = acStack_a0;
 iVar7 = -1;
 do {
  if (iVar7 == 0) break;
  cVar1 = *pcVar2;
  pcVar2 = pcVar2 + 1;
  iVar7 = iVar7 + -1;
 } while (cVar1 != '\0');
 iVar7 = -2 - iVar7;
 if (param_2 == local_38) {
  param_2 = param_2 + -1;
 }
 iVar9 = param_2 - iVar7;
 if (-1 < iVar9) {
  iVar10 = local_38 - param_2;
  pcVar2 = local_3c + iVar7;
  pcVar6 = local_3c + param_2;
  if ((int)pcVar6 < (int)pcVar2) {
   pcVar2 = pcVar2 + iVar10;
   pcVar6 = pcVar6 + iVar10;
   while( true ) {
    pcVar6 = pcVar6 + -1;
    pcVar2 = pcVar2 + -1;
    if (iVar10 == 0) break;
    *pcVar2 = *pcVar6;
    iVar10 = iVar10 + -1;
   }
  }
  else {
   for (; iVar10 != 0; iVar10 = iVar10 + -1) {
    *pcVar2 = *pcVar6;
    pcVar2 = pcVar2 + 1;
    pcVar6 = pcVar6 + 1;
   }
  }
  pcVar6 = acStack_a0;
  pcVar2 = local_3c;
  for (; iVar7 != 0; iVar7 = iVar7 + -1) {
   *pcVar2 = *pcVar6;
   pcVar2 = pcVar2 + 1;
   pcVar6 = pcVar6 + 1;
  }
  local_3c[(local_38 - iVar9) + -1] = '\0';
  return (char *)0x0;
 }
LAB_fff7a189:
 return &DAT_ffffb9f4;
}

/* @@ 0xFFF7A1A1 sub_FFF7A1A1 | 23B | ghidra | callers(1): sub_FFF7A1B8 */
void sub_FFF7A1A1(undefined1 *param_1,undefined1 *param_2)
{
 *param_1 = *param_2;
 param_1[1] = param_2[1] & 0x3f;
 *(ushort *)(param_1 + 2) = ((byte)param_2[1] & 0xc0) << 2 | (ushort)(byte)param_2[2];
 return;
}

/* @@ 0xFFF7A1B8 sub_FFF7A1B8 | 173B | ghidra | callers(3): sub_FFF60E76, sub_FFF79CFD, sub_FFF7A265 */
undefined4 sub_FFF7A1B8(char *param_1,char *param_2)
{
 char *pcVar1;
 int iVar2;
 pcVar1 = param_1 + 0x1be;
 if ((param_1[0x1fe] != 'U') || (param_1[0x1ff] != -0x56)) {
  return 0xffffffff;
 }
 if (((*param_1 == -0x15) || (*param_1 == -0x17)) &&
  (((param_1[0x16] != '\0' ||
   (((param_1[0x17] != '\0' || (param_1[0x24] != '\0')) || (param_1[0x25] != '\0')))) ||
   ((param_1[0x26] != '\0' || (param_1[0x27] != '\0')))))) {
  return 1;
 }
 iVar2 = 4;
 do {
  *param_2 = *pcVar1;
  param_2[1] = pcVar1[4];
  sub_FFF7A1A1(param_2 + 2,pcVar1 + 1);
  sub_FFF7A1A1(param_2 + 6,pcVar1 + 5);
  *(uint *)(param_2 + 0xc) =
    (uint)(byte)pcVar1[0xb] << 0x18 | (uint)(byte)pcVar1[10] << 0x10 |
    (uint)(byte)pcVar1[9] << 8 | (uint)(byte)pcVar1[8];
  *(uint *)(param_2 + 0x10) =
    (uint)(byte)pcVar1[0xf] << 0x18 | (uint)(byte)pcVar1[0xe] << 0x10 |
    (uint)(byte)pcVar1[0xd] << 8 | (uint)(byte)pcVar1[0xc];
  pcVar1 = pcVar1 + 0x10;
  param_2 = param_2 + 0x14;
  iVar2 = iVar2 + -1;
 } while (iVar2 != 0);
 return 0;
}

/* @@ 0xFFF7A265 sub_FFF7A265 | 176B | ghidra | callers(2): sub_FFF60E76, sub_FFF610AE */
undefined * sub_FFF7A265(char *param_1,char *param_2)
{
 undefined4 *puVar1;
 undefined *puVar2;
 undefined *puVar3;
 int iVar4;
 undefined1 auStack_24 [4];
 undefined1 auStack_20 [4];
 undefined4 local_1c;
 undefined4 local_18;
 puVar2 = sub_FFF77E01(param_1);
 if ((int)puVar2 < 0) {
  return puVar2;
 }
 if (((int)puVar2 >> 4 & 0xfU) != 0xf) {
  return &DAT_ffffb9fa;
 }
 puVar1 = (undefined4 *)(&PTR_PTR_fff87f24)[((int)puVar2 >> 8 & 0xffU) * 2];
 puVar3 = (undefined *)(*(code *)*puVar1)(puVar2,0,&local_18,&local_1c,auStack_20,auStack_24);
 if (puVar3 == (undefined *)0x0) {
  iVar4 = (*(code *)puVar1[2])(local_18,puVar2,local_1c,&DAT_0001327c,1);
  if (iVar4 == 1) {
   iVar4 = sub_FFF7A1B8(&DAT_0001327c,param_2);
   puVar3 = (undefined *)0x0;
   if ((iVar4 != 0) && (puVar3 = &DAT_ffffb9f3, iVar4 == 1)) {
    puVar3 = &DAT_ffffb9fd;
   }
  }
  else {
   puVar3 = &DAT_ffffb9ff;
  }
  sub_FFF7A897();
  (*(code *)puVar1[1])(local_18,puVar2);
 }
 return puVar3;
}

/* @@ 0xFFF7A315 sub_FFF7A315 | 509B | ghidra | callers(2): sub_FFF60E76, sub_FFF76841 */
undefined * sub_FFF7A315(char *param_1,int param_2,char *param_3)
{
 undefined4 *puVar1;
 undefined *puVar2;
 int iVar3;
 undefined4 *puVar4;
 undefined *puVar5;
 char *pcVar6;
 byte *pbVar7;
 undefined1 *puVar8;
 uint uVar9;
 uint uVar10;
 uint uVar11;
 char cVar12;
 undefined4 local_98;
 uint local_94;
 undefined4 local_90;
 uint local_8c [2];
 undefined4 local_84;
 byte abStack_80 [52];
 byte local_4c [52];
 puVar2 = sub_FFF77E01(param_1);
 if ((int)puVar2 < 0) {
  return puVar2;
 }
 if (((int)puVar2 >> 4 & 0xfU) != 0xf) {
  return &DAT_ffffb9fa;
 }
 iVar3 = sub_FFF78105((uint)puVar2);
 puVar4 = &local_98;
 if (iVar3 != 0) {
  return &DAT_ffffb9f5;
 }
 puVar1 = (undefined4 *)(&PTR_PTR_fff87f24)[((int)puVar2 >> 8 & 0xffU) * 2];
 for (iVar3 = 0x14; iVar3 != 0; iVar3 = iVar3 + -1) {
  *(undefined1 *)puVar4 = 0;
  puVar4 = (undefined4 *)((int)puVar4 + 1);
 }
 puVar5 = (undefined *)(*(code *)*puVar1)(puVar2,1,&local_84,&local_98,&local_94,local_8c);
 if (puVar5 != (undefined *)0x0) {
  return puVar5;
 }
 if (param_2 == 0) {
LAB_fff7a4b2:
  puVar8 = &DAT_0001327c;
  for (iVar3 = 1 << (local_8c[0] & 0x1f); iVar3 != 0; iVar3 = iVar3 + -1) {
   *puVar8 = 0;
   puVar8 = puVar8 + 1;
  }
  puVar5 = sub_FFF7A7C5(0x1327c,param_3);
  if (puVar5 == (undefined *)0x0) {
   iVar3 = (*(code *)puVar1[3])(local_84,puVar2,local_98,&DAT_0001327c,1);
   puVar5 = &DAT_ffffb9ff;
   if (iVar3 == 1) {
    puVar5 = (undefined *)0x0;
   }
  }
 }
 else {
  if ((((code *)puVar1[4] != (code *)0x0) &&
    (puVar5 = (undefined *)(*(code *)puVar1[4])(puVar2,0x80010014,&local_98), (int)puVar5 < 0))
   && (puVar5 != &DAT_ffffb9e7)) goto LAB_fff7a4ea;
  if (local_94 != 0) {
   if (local_90._0_2_ == 0) {
    local_90 = 0x200080;
   }
   pcVar6 = param_3;
   for (iVar3 = 0x50; iVar3 != 0; iVar3 = iVar3 + -1) {
    *pcVar6 = '\0';
    pcVar6 = pcVar6 + 1;
   }
   if (local_90._0_2_ < local_94) {
    *param_3 = -0x80;
    *(uint *)(param_3 + 0xc) = (uint)local_90._0_2_;
    *(uint *)(param_3 + 0x10) = local_94 - local_90._0_2_;
    param_3[3] = '\x01';
    if (local_90._2_2_ < 2) {
     param_3[2] = '\0';
     param_3[4] = '\0';
     param_3[5] = '\x01';
    }
    else {
     param_3[2] = '\x01';
     param_3[4] = '\0';
     param_3[5] = '\0';
    }
    uVar9 = local_94 - 1;
    uVar11 = (uint)local_90._0_2_ * (local_90 & 0xffff);
    uVar10 = uVar9;
    if (uVar11 != 0) {
     uVar10 = uVar9 / uVar11;
    }
    uVar11 = uVar10;
    if (0x3ff < uVar10) {
     uVar11 = 0x3ff;
    }
    *(short *)(param_3 + 8) = (short)uVar11;
    uVar11 = (uint)local_90._0_2_;
    uVar9 = uVar9 - uVar10 * uVar11 * (local_90 & 0xffff);
    uVar10 = uVar9;
    if (uVar11 != 0) {
     uVar10 = uVar9 / uVar11;
    }
    if (0xff < uVar10) {
     uVar10 = 0xff;
    }
    param_3[6] = (char)uVar10;
    uVar10 = (uVar9 - (uVar10 & 0xff) * (uint)local_90._0_2_) + 1;
    if (0x3f < uVar10) {
     uVar10 = 0x3f;
    }
    param_3[7] = (char)uVar10;
    pbVar7 = abStack_80;
    for (iVar3 = 0x34; iVar3 != 0; iVar3 = iVar3 + -1) {
     *pbVar7 = 0;
     pbVar7 = pbVar7 + 1;
    }
    puVar5 = sub_FFF7644F(local_94,0,local_8c[0],abStack_80,local_4c);
    if ((int)puVar5 < 0) goto LAB_fff7a4ea;
    if (local_4c[0] == 1) {
     param_3[1] = '\x01';
    }
    else if (local_4c[0] == 2) {
     if (local_94 << (local_8c[0] & 0x1f) < 0x2000000) {
      cVar12 = '\x04';
     }
     else {
      cVar12 = '\x06';
     }
     param_3[1] = cVar12;
    }
    else if (local_4c[0] == 3) {
     param_3[1] = '\f';
    }
    goto LAB_fff7a4b2;
   }
  }
  puVar5 = &DAT_ffffb9ea;
 }
LAB_fff7a4ea:
 sub_FFF7A897();
 (*(code *)puVar1[1])(local_84,puVar2);
 return puVar5;
}

/* @@ 0xFFF7A512 sub_FFF7A512 | 35B | ghidra | callers(1): sub_FFF76A90 | strings: FS_TK */
undefined4 sub_FFF7A512(int *param_1,char *param_2,int param_3)
{
 char cVar1;
 char cVar2;
 char *pcVar3;
 int iVar4;
 char in_ZF;
 pcVar3 = "FS_TK";
 iVar4 = -1;
 while (iVar4 != 0) {
  cVar1 = *param_2;
  cVar2 = *pcVar3;
  param_2 = param_2 + 1;
  pcVar3 = pcVar3 + 1;
  iVar4 = iVar4 + -1;
  in_ZF = cVar1 == cVar2;
  if ((cVar1 != cVar2) || (cVar1 == '\0')) break;
 }
 if (in_ZF == '\0') {
  *param_1 = 3;
 }
 else {
  *param_1 = param_3 + 1;
 }
 return 0;
}

/* @@ 0xFFF7A535 sub_FFF7A535 | 22B | ghidra | callers(31): sub_FFF5FEE6, sub_FFF60D5A, sub_FFF61296, sub_FFF76EA5, sub_FFF76F3C */
undefined * sub_FFF7A535(uint param_1)
{
 int iVar1;
 undefined *puVar2;
 iVar1 = sub_FFF0068C(param_1 & 0xff);
 puVar2 = (undefined *)0x0;
 if (iVar1 != 0) {
  puVar2 = &DAT_ffffb9e8;
 }
 return puVar2;
}

/* @@ 0xFFF7A54B sub_FFF7A54B | 6B | ghidra | callers(32): sub_FFF5FEE6, sub_FFF60D5A, sub_FFF61296, sub_FFF76EA5, sub_FFF76F15 */
undefined4 sub_FFF7A54B(uint param_1)
{
 undefined4 uVar1;
 uVar1 = sub_FFF00650(param_1 & 0xff);
 return uVar1;
}

/* @@ 0xFFF7A551 sub_FFF7A551 | 33B | ghidra | callers(4): sub_FFF76D3E, sub_FFF76D76, sub_FFF76EA5, sub_FFF77D9A */
int sub_FFF7A551(void)
{
 char *pcVar1;
 uint uVar2;
 uVar2 = 0;
 pcVar1 = &DAT_000135b1;
 do {
  if (*pcVar1 == '\0') {
   return uVar2 + 1;
  }
  uVar2 = uVar2 + 1 & 0xff;
  pcVar1 = pcVar1 + 1;
 } while (uVar2 < 0xf);
 return 0;
}

/* @@ 0xFFF7A572 sub_FFF7A572 | 11B | ghidra | callers(5): sub_FFF738C0, sub_FFF79182, sub_FFF79322, sub_FFF7973E, sub_FFF79F3B */
int sub_FFF7A572(undefined1 *param_1,undefined1 *param_2,int param_3)
{
 int iVar1;
 for (iVar1 = param_3; iVar1 != 0; iVar1 = iVar1 + -1) {
  *param_1 = *param_2;
  param_1 = param_1 + 1;
  param_2 = param_2 + 1;
 }
 return param_3;
}

/* @@ 0xFFF7A57D sub_FFF7A57D | 11B | ghidra | callers(9): sub_FFF737F4, sub_FFF790A0, sub_FFF79322, sub_FFF794EF, sub_FFF7973E */
int sub_FFF7A57D(undefined1 *param_1,undefined1 *param_2,int param_3)
{
 int iVar1;
 for (iVar1 = param_3; iVar1 != 0; iVar1 = iVar1 + -1) {
  *param_1 = *param_2;
  param_1 = param_1 + 1;
  param_2 = param_2 + 1;
 }
 return param_3;
}

/* @@ 0xFFF7A588 sub_FFF7A588 | 41B | ghidra | callers(10): sub_FFF5FEE6, sub_FFF60D5A, sub_FFF77E01, sub_FFF77EA6, sub_FFF78395 */
undefined * sub_FFF7A588(char *param_1,char *param_2,int param_3)
{
 char cVar1;
 undefined *puVar2;
 char *pcVar3;
 int iVar4;
 puVar2 = &DAT_ffffb9ea;
 if (param_2 != (char *)0x0) {
  pcVar3 = param_1;
  iVar4 = param_3 + -1;
  do {
   if (iVar4 == 0) break;
   cVar1 = *param_2;
   param_2 = param_2 + 1;
   *pcVar3 = cVar1;
   pcVar3 = pcVar3 + 1;
   iVar4 = iVar4 + -1;
  } while (cVar1 != '\0');
  pcVar3 = param_1 + ((param_3 + -1) - iVar4);
  for (; iVar4 != 0; iVar4 = iVar4 + -1) {
   *pcVar3 = '\0';
   pcVar3 = pcVar3 + 1;
  }
  puVar2 = (undefined *)0x0;
  param_1[param_3 + -1] = '\0';
 }
 return puVar2;
}

/* @@ 0xFFF7A5B1 sub_FFF7A5B1 | 13B | ghidra | callers(10): sub_FFF7254A, sub_FFF725A8, sub_FFF736DD, sub_FFF738C0, sub_FFF748B9 */
int sub_FFF7A5B1(int *param_1)
{
 int iVar1;
 iVar1 = sub_FFF7A898(param_1);
 return -(uint)(iVar1 == -1);
}

/* @@ 0xFFF7A5BE sub_FFF7A5BE | 4B | ghidra | callers(8): sub_FFF5FF4D, sub_FFF73AF6, sub_FFF73B60, sub_FFF73C46, sub_FFF73D10 */
undefined4 sub_FFF7A5BE(byte *param_1)
{
 undefined4 uVar1;
 uVar1 = sub_FFF71B6A(param_1);
 return uVar1;
}

/* @@ 0xFFF7A5C2 sub_FFF7A5C2 | 4B | ghidra | callers(1): sub_FFF74BA4 */
undefined4 sub_FFF7A5C2(byte *param_1,uint *param_2)
{
 undefined4 uVar1;
 uVar1 = sub_FFF71B73(param_1,param_2);
 return uVar1;
}

/* @@ 0xFFF7A5C6 sub_FFF7A5C6 | 4B | ghidra | callers(1): sub_FFF73DAD */
undefined4 sub_FFF7A5C6(char *param_1,undefined *param_2)
{
 undefined4 uVar1;
 uVar1 = sub_FFF71CE0(param_1,param_2);
 return uVar1;
}

/* @@ 0xFFF7A5CA sub_FFF7A5CA | 3B | ghidra | callers(10): sub_FFF72066, sub_FFF72BE0, sub_FFF72E94, sub_FFF72F1A, sub_FFF75337 */
undefined4 sub_FFF7A5CA(void)
{
 return 0;
}

/* @@ 0xFFF7A5CD sub_FFF7A5CD | 39B | ghidra | callers(1): sub_FFF7A5F7 */
undefined ** sub_FFF7A5CD(char *param_1)
{
 char cVar1;
 char cVar2;
 char *pcVar3;
 char *pcVar4;
 int iVar5;
 undefined **ppuVar6;
 bool bVar7;
 ppuVar6 = &PTR_aUda0_fff87f58;
 do {
  pcVar3 = *ppuVar6;
  if (pcVar3 == (char *)0x0) {
   return (undefined **)0x0;
  }
  iVar5 = -1;
  bVar7 = false;
  pcVar4 = param_1;
  while (iVar5 != 0) {
   cVar1 = *pcVar3;
   cVar2 = *pcVar4;
   pcVar3 = pcVar3 + 1;
   pcVar4 = pcVar4 + 1;
   iVar5 = iVar5 + -1;
   bVar7 = cVar1 == cVar2;
   if ((cVar1 != cVar2) || (cVar1 == '\0')) break;
  }
  if (bVar7) {
   return ppuVar6;
  }
  ppuVar6 = ppuVar6 + 3;
 } while( true );
}

/* @@ 0xFFF7A5F4 sub_FFF7A5F4 | 3B | ghidra | callers(1): sub_FFF7A5F7 */
undefined4 sub_FFF7A5F4(void)
{
 return 0;
}

/* @@ 0xFFF7A5F7 sub_FFF7A5F7 | 70B | ghidra | callers(2): sub_FFF7A63D, sub_FFF7A680 */
char * sub_FFF7A5F7(char *param_1)
{
 char *pcVar1;
 undefined **ppuVar2;
 pcVar1 = (char *)sub_FFF7A5F4();
 if (pcVar1 == (char *)0x0) {
  ppuVar2 = sub_FFF7A5CD(param_1);
  if (ppuVar2 == (undefined **)0x0) {
   return &DAT_ffffb9fa;
  }
  pcVar1 = sub_FFF78395(param_1,ppuVar2[1],"fat",(uint)ppuVar2[2]);
  if (pcVar1 == &DAT_ffffb9fb) {
   pcVar1 = sub_FFF78395(param_1,ppuVar2[1],"fat",(uint)ppuVar2[2] | 2);
  }
 }
 return pcVar1;
}

/* @@ 0xFFF7A63D sub_FFF7A63D | 24B | ghidra | callers(1): sub_FFF7A655 */
int * sub_FFF7A63D(int param_1)
{
 int *piVar1;
 piVar1 = sub_FFF78653((char *)(param_1 + 0xc),1);
 if (piVar1 == (int *)0x0) {
  piVar1 = (int *)sub_FFF7A5F7((char *)(param_1 + 0xc));
 }
 return piVar1;
}

/* @@ 0xFFF7A655 sub_FFF7A655 | 10B | ghidra | callers(1): sub_FFF7A680 */
undefined4 sub_FFF7A655(int param_1)
{
 undefined4 uVar1;
 uVar1 = sub_FFF7A63D(param_1);
 return uVar1;
}

/* @@ 0xFFF7A65F sub_FFF7A65F | 9B | ghidra | callers(1): sub_FFF7A680 */
undefined4 sub_FFF7A65F(int param_1)
{
 sub_FFF796FC((char *)(param_1 + 0xc));
 return 0;
}

/* @@ 0xFFF7A668 sub_FFF7A668 | 24B | ghidra | callers(1): sub_FFF7A680 */
int * sub_FFF7A668(char *param_1)
{
 int *piVar1;
 piVar1 = sub_FFF78653(param_1,0);
 if (piVar1 == (int *)0x0) {
  piVar1 = (int *)0x0;
 }
 else {
  piVar1 = sub_FFF78653(param_1,1);
 }
 return piVar1;
}

/* @@ 0xFFF7A680 sub_FFF7A680 | 99B | ghidra | callers(1): sub_FFF60E76 */
char * sub_FFF7A680(char *param_1,int param_2)
{
 char *pcVar1;
 undefined1 auStack_88 [8];
 uint local_80;
 pcVar1 = sub_FFF77E01(param_1);
 if (-1 < (int)pcVar1) {
  pcVar1 = sub_FFF79684((int)pcVar1,auStack_88);
  if (param_2 == 0) {
   if (pcVar1 == &DAT_ffffb9fa) {
    pcVar1 = sub_FFF7A5F7(param_1);
    return pcVar1;
   }
   if (pcVar1 == (char *)0x0) {
    pcVar1 = (char *)sub_FFF7A655((int)auStack_88);
    return pcVar1;
   }
  }
  else {
   if (param_2 == 1) {
    if ((pcVar1 == (char *)0x0) && ((local_80 & 4) == 0)) {
     pcVar1 = (char *)sub_FFF7A65F((int)auStack_88);
     return pcVar1;
    }
    return (char *)0x0;
   }
   if (param_2 == 2) {
    pcVar1 = (char *)sub_FFF7A668(param_1);
    return pcVar1;
   }
   pcVar1 = &DAT_ffffb9ea;
  }
 }
 return pcVar1;
}

/* @@ 0xFFF7A6E3 sub_FFF7A6E3 | 89B | ghidra | callers(0):  */
undefined4 * sub_FFF7A6E3(char *param_1)
{
 undefined *puVar1;
 undefined1 *puVar2;
 undefined4 *puVar3;
 int iVar4;
 undefined1 auStack_70 [14];
 char local_62;
 undefined1 auStack_3c [56];
 puVar1 = sub_FFF790A0(param_1,auStack_70);
 if ((puVar1 == (undefined *)0x0) && (local_62 == '\x02')) {
  puVar2 = auStack_3c;
  for (iVar4 = 0x38; iVar4 != 0; iVar4 = iVar4 + -1) {
   *puVar2 = 0;
   puVar2 = puVar2 + 1;
  }
  puVar1 = sub_FFF78A9E(param_1,0,0,auStack_3c);
  if (-1 < (int)puVar1) {
   puVar3 = (undefined4 *)sub_FFF7A894();
   if (puVar3 != (undefined4 *)0x0) {
    puVar3[0x20] = 0;
    puVar3[0x1f] = 0;
    *puVar3 = puVar1;
    return puVar3;
   }
   sub_FFF792EB((int)puVar1,0);
  }
 }
 return (undefined4 *)0x0;
}

/* @@ 0xFFF7A73C sub_FFF7A73C | 25B | ghidra | callers(0):  */
undefined * sub_FFF7A73C(int *param_1,undefined4 param_2,undefined4 param_3)
{
 undefined *puVar1;
 puVar1 = sub_FFF792EB(*param_1,0);
 sub_FFF7A897();
 return puVar1;
}

/* @@ 0xFFF7A755 sub_FFF7A755 | 88B | ghidra | callers(0):  */
int * sub_FFF7A755(int *param_1,undefined4 param_2,undefined4 param_3)
{
 char cVar1;
 char *pcVar2;
 param_1[0x1f] = param_1[0x20];
 param_1[0x16] = (int)(param_1 + 6);
 *(undefined2 *)(param_1 + 0x17) = 0x37;
 pcVar2 = sub_FFF79322(*param_1,(undefined1 *)(param_1 + 0x14),param_3);
 if ((int)pcVar2 < 1) {
  return (int *)0x0;
 }
 param_1[5] = (int)*(short *)(param_1 + 0x17);
 param_1[3] = param_1[0x15];
 param_1[1] = param_1[0x14];
 param_1[4] = param_1[0x19];
 cVar1 = *(char *)((int)param_1 + 0x5e);
 if (cVar1 == '\x01') {
  param_1[2] = 1;
 }
 else if (cVar1 == '\x02') {
  param_1[2] = 2;
 }
 else if (cVar1 == '\x03') {
  param_1[2] = 3;
 }
 else {
  param_1[2] = 0;
 }
 return param_1 + 1;
}

/* @@ 0xFFF7A7AD sub_FFF7A7AD | 24B | ghidra | callers(1): sub_FFF7A7C5 */
void sub_FFF7A7AD(undefined1 *param_1,undefined1 *param_2)
{
 *param_1 = *param_2;
 param_1[1] = (byte)((int)(*(ushort *)(param_2 + 2) & 0x300) >> 2) | param_2[1] & 0x3f;
 param_1[2] = (char)*(undefined2 *)(param_2 + 2);
 return;
}

/* @@ 0xFFF7A7C5 sub_FFF7A7C5 | 207B | ghidra | callers(1): sub_FFF7A315 */
undefined * sub_FFF7A7C5(int param_1,char *param_2)
{
 bool bVar1;
 undefined4 uVar2;
 int iVar3;
 int iVar4;
 char *pcVar5;
 iVar3 = 0;
 iVar4 = 4;
 pcVar5 = param_2;
 while (((*pcVar5 == '\0' || (bVar1 = iVar3 < 1, iVar3 = iVar3 + 1, bVar1)) &&
    ((pcVar5[1] == '\0' ||
     (((((pcVar5[3] & 0xc0U) == 0 && ((pcVar5[7] & 0xc0U) == 0)) &&
      ((*(ushort *)(pcVar5 + 4) & 0xfc00) == 0)) &&
     (((*(ushort *)(pcVar5 + 8) & 0xfc00) == 0 &&
      (((uint)(byte)pcVar5[3] | (uint)(byte)pcVar5[2] << 6 |
      (uint)*(ushort *)(pcVar5 + 4) << 0xe) <=
      ((uint)(byte)pcVar5[7] | (uint)(byte)pcVar5[6] << 6 |
      (uint)*(ushort *)(pcVar5 + 8) << 0xe)))))))))) {
  pcVar5 = pcVar5 + 0x14;
  iVar4 = iVar4 + -1;
  if (iVar4 == 0) {
   pcVar5 = (char *)(param_1 + 0x1be);
   iVar3 = 4;
   do {
    *pcVar5 = *param_2;
    pcVar5[4] = param_2[1];
    sub_FFF7A7AD(pcVar5 + 1,param_2 + 2);
    sub_FFF7A7AD(pcVar5 + 5,param_2 + 6);
    uVar2 = *(undefined4 *)(param_2 + 0xc);
    pcVar5[8] = (char)uVar2;
    pcVar5[9] = (char)((uint)uVar2 >> 8);
    pcVar5[10] = (char)((uint)uVar2 >> 0x10);
    pcVar5[0xb] = (char)((uint)uVar2 >> 0x18);
    uVar2 = *(undefined4 *)(param_2 + 0x10);
    param_2 = param_2 + 0x14;
    pcVar5[0xc] = (char)uVar2;
    pcVar5[0xd] = (char)((uint)uVar2 >> 8);
    pcVar5[0xe] = (char)((uint)uVar2 >> 0x10);
    pcVar5[0xf] = (char)((uint)uVar2 >> 0x18);
    pcVar5 = pcVar5 + 0x10;
    iVar3 = iVar3 + -1;
   } while (iVar3 != 0);
   *(undefined2 *)(param_1 + 0x1fe) = 0x55aa;
   return (undefined *)0x0;
  }
 }
 return &DAT_ffffb9ea;
}

/* @@ 0xFFF7A894 sub_FFF7A894 | 3B | ghidra | callers(3): sub_FFF758B6, sub_FFF79F3B, sub_FFF7A6E3 */
undefined4 sub_FFF7A894(void)
{
 return 0;
}

/* @@ 0xFFF7A897 sub_FFF7A897 | 1B | ghidra | callers(9): sub_FFF72823, sub_FFF73486, sub_FFF758B6, sub_FFF76584, sub_FFF76A90 */
void sub_FFF7A897(void)
{
 return;
}

/* @@ 0xFFF7A898 sub_FFF7A898 | 113B | ghidra | callers(1): sub_FFF7A5B1 */
int sub_FFF7A898(int *param_1)
{
 uint uVar1;
 int iVar2;
 ushort uVar3;
 byte local_14;
 byte local_13;
 byte local_12;
 byte local_10;
 byte local_f;
 byte local_e;
 byte local_c;
 undefined1 local_b;
 undefined1 local_a;
 undefined1 local_9;
 undefined1 local_8;
 short local_6;
 sub_FFF665AA(&local_14);
 uVar1 = sub_FFF1A958((uint)local_14);
 local_14 = (byte)uVar1;
 uVar1 = sub_FFF1A958((uint)local_13);
 local_13 = (byte)uVar1;
 uVar1 = sub_FFF1A958((uint)local_12);
 local_12 = (byte)uVar1;
 uVar1 = sub_FFF1A958((uint)local_10);
 local_10 = (byte)uVar1;
 uVar1 = sub_FFF1A958((uint)local_f);
 local_f = (byte)uVar1;
 uVar1 = sub_FFF1A958((uint)local_e);
 local_e = (byte)uVar1;
 uVar3 = (ushort)local_14;
 local_6 = uVar3 + 2000;
 if (0x45 < uVar3) {
  local_6 = uVar3 + 0x76c;
 }
 local_8 = local_13;
 local_9 = local_12;
 local_a = local_10;
 local_b = local_f;
 local_c = local_e;
 iVar2 = sub_FFF7A9FF(&local_c);
 if (param_1 != (int *)0x0) {
  *param_1 = iVar2;
 }
 return iVar2;
}

/* @@ 0xFFF7A909 sub_FFF7A909 | 3B | ghidra | callers(0):  */
undefined4 sub_FFF7A909(void)
{
 return 0;
}

/* @@ 0xFFF7A90C sub_FFF7A90C | 160B | ghidra | callers(4): sub_FFF7A9AC, sub_FFF7A9FF, sub_FFF7AA96, sub_FFF7AB17 */
int sub_FFF7A90C(uint param_1,uint param_2,int param_3)
{
 bool bVar1;
 int iVar2;
 uint uVar3;
 if (((param_2 != 0) && (param_2 < 0xd)) && (param_3 != 0)) {
  bVar1 = false;
  if (((param_1 & 3) == 0) &&
   ((param_1 != ((int)param_1 / 100) * 100 || (param_1 == ((int)param_1 / 400) * 400)))) {
   bVar1 = true;
  }
  if (param_2 == 2) {
   uVar3 = 0x1c;
   if (bVar1) {
    uVar3 = 0x1d;
   }
  }
  else {
   uVar3 = (uint)(byte)(&DAT_fff9d539)[param_2];
  }
  if (param_3 <= (int)uVar3) {
   iVar2 = param_3 + -1 +
       ((param_1 * 0x16d + (int)(param_1 + 3) / 4) - (int)(param_1 + 99) / 100) +
       (int)(param_1 + 399) / 400 + (int)(short)(&DAT_fff96fdc)[param_2];
   if ((bVar1) && (2 < param_2)) {
    iVar2 = iVar2 + 1;
   }
   return iVar2;
  }
 }
 return -1;
}

/* @@ 0xFFF7A9AC sub_FFF7A9AC | 24B | ghidra | callers(4): sub_FFF7A9C4, sub_FFF7A9FF, sub_FFF7AA96, sub_FFF7AB17 */
void sub_FFF7A9AC(void)
{
 DAT_00002c04 = sub_FFF7A90C(DAT_00002c00,1,1);
 return;
}

/* @@ 0xFFF7A9C4 sub_FFF7A9C4 | 19B | ghidra | callers(0):  */
void sub_FFF7A9C4(undefined4 param_1)
{
 DAT_00002c04 = 0xffffffff;
 DAT_00002c00 = param_1;
 sub_FFF7A9AC();
 return;
}

/* @@ 0xFFF7A9D7 sub_FFF7A9D7 | 23B | ghidra | callers(0):  */
void sub_FFF7A9D7(int param_1)
{
 DAT_00002c08 = param_1 % 0x15180;
 return;
}

/* @@ 0xFFF7A9EE sub_FFF7A9EE | 17B | ghidra | callers(0):  */
void sub_FFF7A9EE(undefined4 *param_1,undefined4 *param_2)
{
 *param_1 = DAT_00002c00;
 *param_2 = DAT_00002c08;
 return;
}

/* @@ 0xFFF7A9FF sub_FFF7A9FF | 151B | ghidra | callers(2): sub_FFF71F74, sub_FFF7A898 */
int sub_FFF7A9FF(byte *param_1)
{
 uint uVar1;
 int iVar2;
 if (DAT_00002c04 < 0) {
  sub_FFF7A9AC();
 }
 uVar1 = (uint)*(short *)(param_1 + 6);
 if (((((DAT_00002c00 + -0x46 <= (int)uVar1) && ((int)uVar1 <= DAT_00002c00 + 0x46)) &&
   (*param_1 < 0x3c)) && ((param_1[1] < 0x3c && (param_1[2] < 0x18)))) &&
  (iVar2 = sub_FFF7A90C(uVar1,(uint)param_1[4],(uint)param_1[3]), iVar2 != -1)) {
  iVar2 = ((iVar2 - DAT_00002c04) * 0x15180 + (uint)param_1[2] * 0xe10 + (uint)param_1[1] * 0x3c +
      (uint)*param_1) - DAT_00002c08;
  if ((*(short *)(param_1 + 6) < DAT_00002c00) || (-DAT_00002c08 <= iVar2)) {
   if (DAT_00002c00 <= *(short *)(param_1 + 6)) {
    return iVar2;
   }
   if (iVar2 < -DAT_00002c08) {
    return iVar2;
   }
  }
 }
 return -1;
}

/* @@ 0xFFF7AA96 sub_FFF7AA96 | 129B | ghidra | callers(10): sub_FFF5D853, sub_FFF5FFF0, sub_FFF604CE, sub_FFF6D22D, sub_FFF6D3AB */
int sub_FFF7AA96(byte *param_1)
{
 uint uVar1;
 int iVar2;
 if (DAT_00002c04 < 0) {
  sub_FFF7A9AC();
 }
 uVar1 = (uint)*(short *)(param_1 + 6);
 if (((((int)uVar1 < DAT_00002c00 + -0x46) || (DAT_00002c00 + 0x46 < (int)uVar1)) ||
   (0x3b < *param_1)) ||
  (((0x3b < param_1[1] || (0x17 < param_1[2])) ||
   (iVar2 = sub_FFF7A90C(uVar1,(uint)param_1[4],(uint)param_1[3]), iVar2 == -1)))) {
  return -1;
 }
 return ((iVar2 - DAT_00002c04) * 0x15180 + (uint)param_1[2] * 0xe10 + (uint)param_1[1] * 0x3c +
    (uint)*param_1) - DAT_00002c08;
}

