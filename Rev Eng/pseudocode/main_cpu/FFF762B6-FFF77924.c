/* @@ 0xFFF762B6 sub_FFF762B6 | 274B | ghidra | callers(1): sub_FFF763C8 | strings: NO NAME     */
undefined * sub_FFF762B6(uint *param_1,uint param_2,char *param_3,int param_4)
{
 uint uVar1;
 byte bVar2;
 char *pcVar3;
 undefined *puVar4;
 int iVar5;
 char *pcVar6;
 uint uVar7;
 char *pcVar8;
 char *local_28;
 int local_24;
 byte local_20;
 byte local_1f;
 byte local_1e;
 byte local_1d;
 byte local_1c;
 short local_1a;
 puVar4 = sub_FFF75E4E(param_1,param_2,1,(int *)&local_28);
 if (-1 < (int)puVar4) {
  pcVar8 = param_3 + 1;
  iVar5 = sub_FFF7B5FB(pcVar8,"NO NAME    ",0xb);
  pcVar3 = local_28;
  if (iVar5 != 0) {
   pcVar6 = local_28;
   for (iVar5 = 0xb; iVar5 != 0; iVar5 = iVar5 + -1) {
    *pcVar6 = *pcVar8;
    pcVar6 = pcVar6 + 1;
    pcVar8 = pcVar8 + 1;
   }
   local_28[0xb] = '\b';
   sub_FFF7A5B1(&local_24);
   sub_FFF7AB17(local_24,(char *)&local_20);
   iVar5 = (local_1c & 0xf) << 5;
   pcVar3[0x18] = (byte)iVar5 | local_1d & 0x1f;
   pcVar3[0x19] = (byte)((uint)iVar5 >> 8) | (byte)((uint)((local_1a + -0x7bc) * 0x200) >> 8);
   iVar5 = (local_1f & 0x3f) << 5;
   bVar2 = (byte)((int)(uint)local_20 >> 1);
   pcVar3[0x16] = (byte)iVar5 | bVar2 & 0x1f;
   pcVar3[0x17] = (byte)(((local_1e & 0x1f) << 0xb) >> 8) | (byte)((uint)iVar5 >> 8);
   if ((*(uint *)(param_3 + 0x1c) & 1) == 0) {
    pcVar3[0x10] = pcVar3[0x18];
    pcVar3[0x11] = pcVar3[0x19];
    pcVar3[0xe] = pcVar3[0x16];
    pcVar3[0xf] = pcVar3[0x17];
    pcVar3[0xd] = (bVar2 & 1) * 'd';
    pcVar3[0x12] = pcVar3[0x18];
    pcVar3[0x13] = pcVar3[0x19];
   }
  }
  uVar1 = *(uint *)(param_4 + 0xc);
  if (*param_3 == '\x03') {
   uVar7 = sub_FFF76129((int)param_3,uVar1);
   uVar7 = uVar7 * *(int *)(param_3 + 0xc);
  }
  else {
   uVar7 = (*(int *)(param_3 + 0x10) * 0x20 + (1 << (uVar1 & 0x1f))) - 1U >> (uVar1 & 0x1f);
  }
  do {
   uVar7 = uVar7 - 1;
   if (uVar7 == 0) {
    puVar4 = sub_FFF75F63((int *)param_1,(int)(local_28 + (1 << (uVar1 & 0x1f))));
    return puVar4;
   }
   param_2 = param_2 + 1;
   puVar4 = sub_FFF75E4E(param_1,param_2,1,(int *)&local_28);
  } while (-1 < (int)puVar4);
 }
 return puVar4;
}

/* @@ 0xFFF763C8 sub_FFF763C8 | 135B | ghidra | callers(1): sub_FFF76584 */
undefined *
sub_FFF763C8(undefined4 param_1,int param_2,undefined4 param_3,uint param_4,char *param_5,
      undefined4 *param_6)
{
 undefined *puVar1;
 undefined4 uVar2;
 uint uVar3;
 int iVar4;
 uint auStack_34 [3];
 undefined1 *local_28;
 undefined4 *local_14;
 puVar1 = sub_FFF75DEC(param_1,param_2,param_3,param_4,(int)param_6,auStack_34);
 if ((int)puVar1 < 0) {
  return puVar1;
 }
 sub_FFF75FF7(local_28,param_5,param_6);
 if (*param_5 == '\x03') {
  puVar1 = sub_FFF75E4E(auStack_34,1,1,(int *)&local_14);
  if ((int)puVar1 < 0) {
   return puVar1;
  }
  sub_FFF7614D(local_14,(int)param_5,param_6[3]);
  puVar1 = sub_FFF75E4E(auStack_34,6,1,(int *)&local_14);
  if ((int)puVar1 < 0) {
   return puVar1;
  }
  sub_FFF75FF7((undefined1 *)local_14,param_5,param_6);
 }
 uVar3 = *(uint *)(param_5 + 0x14);
 iVar4 = 2;
 do {
  puVar1 = sub_FFF761A6(auStack_34,uVar3,param_5,(int)param_6);
  if ((int)puVar1 < 0) {
   return puVar1;
  }
  uVar3 = uVar3 + *(int *)(param_5 + 0x24);
  iVar4 = iVar4 + -1;
 } while (iVar4 != 0);
 uVar2 = sub_FFF762B6(auStack_34,uVar3,param_5,(int)param_6);
 return (undefined *)uVar2;
}

/* @@ 0xFFF7644F sub_FFF7644F | 223B | ghidra | callers(4): sub_FFF610AE, sub_FFF76584, sub_FFF76841, sub_FFF7A315 */
undefined * sub_FFF7644F(uint param_1,int param_2,uint param_3,byte *param_4,byte *param_5)
{
 byte bVar1;
 byte bVar2;
 byte *pbVar3;
 undefined *puVar4;
 byte *pbVar5;
 int iVar6;
 uint uVar7;
 uint uVar8;
 uVar8 = 0;
 pbVar3 = param_5;
 pbVar5 = param_4;
 for (iVar6 = 0x34; iVar6 != 0; iVar6 = iVar6 + -1) {
  *pbVar3 = *pbVar5;
  pbVar3 = pbVar3 + 1;
  pbVar5 = pbVar5 + 1;
 }
 if ((8 < (int)param_3) && ((int)param_3 < 0x10)) {
  uVar7 = *(uint *)(param_4 + 0xc);
  if (uVar7 == 0) {
   iVar6 = sub_FFF759B2(param_1,param_3);
   param_4[0xc] = 0;
   param_4[0xd] = 0;
   param_4[0xe] = 0;
   param_4[0xf] = 1;
   for (uVar7 = param_3; (int)uVar7 < 0x10; uVar7 = uVar7 + 1) {
    sub_FFF759EE(param_1,param_3,(int)param_4,param_5);
    bVar1 = *param_5;
    if (bVar1 != 0) {
     bVar2 = *param_4;
     if ((bVar2 != 0) && (bVar1 < bVar2)) break;
     if (((bVar2 == 0) || (bVar2 == bVar1)) && (((int)uVar7 <= iVar6 || (uVar8 == 0)))) {
      uVar8 = uVar7;
     }
    }
    *(int *)(param_4 + 0xc) = *(int *)(param_4 + 0xc) << 1;
   }
   if (uVar8 != 0) {
    *(int *)(param_4 + 0xc) = 1 << (uVar8 - param_3 & 0x1f);
    sub_FFF759EE(param_1,param_3,(int)param_4,param_5);
LAB_fff76511:
    *(undefined4 *)(param_5 + 0x18) = *(undefined4 *)(param_4 + 0x18);
    *(undefined4 *)(param_5 + 0x1c) = *(undefined4 *)(param_4 + 0x1c);
    puVar4 = sub_FFF75D3E((char *)param_5,param_1,param_2,param_3);
    return puVar4;
   }
  }
  else if (((uVar7 - 1 & uVar7) == 0) &&
      ((undefined *)(uVar7 << (param_3 & 0x1f)) < &DAT_00008001)) {
   sub_FFF759EE(param_1,param_3,(int)param_4,param_5);
   if ((*param_5 != 0) && ((*param_4 == 0 || (*param_4 == *param_5)))) goto LAB_fff76511;
  }
 }
 return &DAT_ffffb9ea;
}

/* @@ 0xFFF7652E sub_FFF7652E | 86B | ghidra | callers(1): sub_FFF76584 | strings:  .$%'-_@~`!(){}^#& */
undefined * sub_FFF7652E(byte *param_1,int param_2)
{
 char *pcVar1;
 uint uVar2;
 byte *pbVar3;
 pbVar3 = param_1 + param_2;
 do {
  if (pbVar3 <= param_1) {
   return (undefined *)0x0;
  }
  uVar2 = (uint)*param_1;
  if (((uVar2 < 0x80) && ((uVar2 < 0x30 || (0x39 < uVar2)))) && ((uVar2 < 0x41 || (0x5a < uVar2)))
   ) {
   if ((uVar2 < 0x61) || (0x7a < uVar2)) {
    for (pcVar1 = " .$%\'-_@~`!(){}^#&";
      ((int)*pcVar1 != 0 && (uVar2 = (uint)(char)uVar2, (int)*pcVar1 != uVar2));
      pcVar1 = pcVar1 + 1) {
    }
    if (pcVar1 == (char *)0x0) {
     return &DAT_ffffb9ea;
    }
   }
   else {
    *param_1 = *param_1 - 0x20;
   }
  }
  param_1 = param_1 + 1;
 } while( true );
}

/* @@ 0xFFF76584 sub_FFF76584 | 617B | ghidra | callers(2): sub_FFF60E76, sub_FFF76841 | strings: GR-FILE ; NO NAME     */
undefined * sub_FFF76584(char *param_1,byte *param_2,undefined1 *param_3)
{
 undefined4 *puVar1;
 int *piVar2;
 byte *pbVar3;
 undefined *puVar4;
 byte *pbVar5;
 char *pcVar6;
 int iVar7;
 undefined *puVar8;
 uint uVar9;
 undefined *puVar10;
 int local_a0;
 uint local_9c;
 short local_98;
 undefined2 local_96;
 uint local_94;
 char local_90;
 byte local_8c [40];
 undefined1 local_64;
 undefined1 local_63;
 undefined1 local_62;
 undefined1 local_61;
 undefined4 local_58;
 byte abStack_54 [52];
 int local_20;
 piVar2 = &local_a0;
 puVar10 = (undefined *)0x0;
 for (iVar7 = 0x14; iVar7 != 0; iVar7 = iVar7 + -1) {
  *(undefined1 *)piVar2 = 0;
  piVar2 = (int *)((int)piVar2 + 1);
 }
 pbVar3 = local_8c;
 for (iVar7 = 0x34; iVar7 != 0; iVar7 = iVar7 + -1) {
  *pbVar3 = 0;
  pbVar3 = pbVar3 + 1;
 }
 puVar4 = sub_FFF77E01(param_1);
 puVar8 = puVar4;
 if ((int)puVar4 < 0) goto LAB_fff767c9;
 puVar1 = (undefined4 *)(&PTR_PTR_fff87f24)[((int)puVar4 >> 8 & 0xffU) * 2];
 iVar7 = sub_FFF78105((uint)puVar4);
 puVar8 = &DAT_ffffb9f5;
 if (iVar7 != 0) goto LAB_fff767c9;
 puVar8 = (undefined *)(*(code *)*puVar1)(puVar4,1,&local_58,&local_a0,&local_9c,&local_94);
 if (puVar8 != (undefined *)0x0) goto LAB_fff767c9;
 if ((((code *)puVar1[4] == (code *)0x0) ||
   (puVar8 = (undefined *)(*(code *)puVar1[4])(puVar4,0x80010014,&local_a0), -1 < (int)puVar8))
  || (puVar8 == &DAT_ffffb9e7)) {
  if (param_3 == (undefined1 *)0x0) {
LAB_fff76649:
   if (((8 < (int)local_94) && ((int)local_94 < 0x10)) && (local_9c != 0)) {
    iVar7 = 1 << (local_94 & 0x1f);
    puVar10 = &DAT_0001307b;
    uVar9 = (uint)(iVar7 < 0x200) * 0x200 + (uint)(iVar7 >= 0x200) * iVar7;
    if (param_2 == (byte *)0x0) {
     pbVar3 = abStack_54;
     for (iVar7 = 0x34; iVar7 != 0; iVar7 = iVar7 + -1) {
      *pbVar3 = 0;
      pbVar3 = pbVar3 + 1;
     }
    }
    else {
     pbVar5 = abStack_54;
     pbVar3 = param_2;
     for (iVar7 = 0x34; iVar7 != 0; iVar7 = iVar7 + -1) {
      *pbVar5 = *pbVar3;
      pbVar5 = pbVar5 + 1;
      pbVar3 = pbVar3 + 1;
     }
    }
    puVar8 = sub_FFF7644F(local_9c,local_a0,local_94,abStack_54,local_8c);
    if (-1 < (int)puVar8) {
     pcVar6 = "NO NAME    ";
     if (abStack_54[1] != '\0') {
      pcVar6 = (char *)(abStack_54 + 1);
     }
     pbVar3 = local_8c;
     for (iVar7 = 0xb; pbVar3 = pbVar3 + 1, iVar7 != 0; iVar7 = iVar7 + -1) {
      *pbVar3 = *pcVar6;
      pcVar6 = pcVar6 + 1;
     }
     puVar8 = sub_FFF7652E(local_8c + 1,0xb);
     if (-1 < (int)puVar8) {
      sub_FFF7A5B1(&local_20);
      local_64 = (undefined1)local_20;
      local_63 = (undefined1)((uint)local_20 >> 8);
      iVar7 = (local_8c[0] - 1) * 0xc;
      local_62 = (undefined1)((uint)local_20 >> 0x10);
      local_61 = (undefined1)((uint)local_20 >> 0x18);
      if ((local_8c[0] == 1) && (local_94 == 9)) {
       if (local_9c == 0xb40) {
        if (local_90 == '\0') {
         local_90 = -0x10;
        }
        if (local_98 == 0) {
         local_98 = 0x12;
LAB_fff76746:
         local_96 = 2;
        }
       }
       else if (local_9c == 0x5a0) {
        if (local_90 == '\0') {
         local_90 = -7;
        }
        if (local_98 == 0) {
         local_98 = 9;
         goto LAB_fff76746;
        }
       }
      }
      if (local_98 == 0) {
       local_98 = *(short *)(&DAT_fff87e2c + iVar7);
       local_96 = *(undefined2 *)(&LAB_fff87e2e + iVar7);
      }
      if (local_90 == '\0') {
       local_90 = -8;
      }
      DAT_00002be4 = 0;
      DAT_00002be8 = 0;
      DAT_00002bdc = 0;
      DAT_00002be0 = 1;
      sub_FFF763C8(local_58,(int)puVar4,&DAT_0001307b,uVar9,(char *)local_8c,&local_a0);
      DAT_00002be0 = 0;
      puVar8 = (undefined *)
          sub_FFF763C8(local_58,(int)puVar4,&DAT_0001307b,uVar9,(char *)local_8c,
                 &local_a0);
     }
    }
    goto LAB_fff767b7;
   }
  }
  else {
   uVar9 = *(uint *)(param_3 + 4);
   if (uVar9 == 0) {
LAB_fff7662d:
    if (*(short *)(param_3 + 8) != 0) {
     local_96 = *(undefined2 *)(param_3 + 10);
     local_98 = *(short *)(param_3 + 8);
    }
    if (*(uint *)(param_3 + 0xc) != 0) {
     local_94 = *(uint *)(param_3 + 0xc);
    }
    if (param_3[0x10] != '\0') {
     local_90 = param_3[0x10];
    }
    goto LAB_fff76649;
   }
   if ((local_9c == 0) || (uVar9 <= local_9c)) {
    local_9c = uVar9;
    goto LAB_fff7662d;
   }
  }
  puVar8 = &DAT_ffffb9ea;
 }
LAB_fff767b7:
 (*(code *)puVar1[1])(local_58,puVar4);
 if (puVar10 != (undefined *)0x0) {
  sub_FFF7A897();
 }
LAB_fff767c9:
 piVar2 = &local_a0;
 if (param_3 != (undefined1 *)0x0) {
  for (iVar7 = 0x14; iVar7 != 0; iVar7 = iVar7 + -1) {
   *param_3 = *(undefined1 *)piVar2;
   param_3 = param_3 + 1;
   piVar2 = (int *)((int)piVar2 + 1);
  }
 }
 if (param_2 != (byte *)0x0) {
  pbVar3 = local_8c;
  for (iVar7 = 0x34; iVar7 != 0; iVar7 = iVar7 + -1) {
   *param_2 = *pbVar3;
   param_2 = param_2 + 1;
   pbVar3 = pbVar3 + 1;
  }
 }
 if (puVar8 == (undefined *)0x0) {
  puVar8 = (undefined *)(uint)local_8c[0];
 }
 return puVar8;
}

/* @@ 0xFFF767ED sub_FFF767ED | 18B | ghidra | callers(1): sub_FFF76841 */
uint * sub_FFF767ED(uint *param_1,uint param_2)
{
 for (; (*param_1 != 0 && (*param_1 < param_2)); param_1 = param_1 + 2) {
 }
 return param_1;
}

/* @@ 0xFFF767FF sub_FFF767FF | 22B | ghidra | callers(1): sub_FFF76841 */
undefined ** sub_FFF767FF(undefined *param_1)
{
 undefined **ppuVar1;
 for (ppuVar1 = &PTR_DAT_fff87eb0; (*ppuVar1 != (undefined *)0x0 && (*ppuVar1 < param_1));
   ppuVar1 = ppuVar1 + 2) {
 }
 return ppuVar1;
}

/* @@ 0xFFF76815 sub_FFF76815 | 44B | ghidra | callers(1): sub_FFF76841 */
void sub_FFF76815(uint param_1)
{
 int in_R2;
 char *in_R3;
 uint uVar1;
 uint uVar2;
 uVar1 = (uint)*(byte *)(in_R2 + 4) * (uint)*(byte *)(in_R2 + 5);
 uVar2 = param_1;
 if (uVar1 != 0) {
  uVar2 = param_1 / uVar1;
 }
 *(short *)(in_R3 + 2) = (short)uVar2;
 uVar1 = param_1 - (uVar2 & 0xffff) * uVar1;
 uVar2 = uVar1;
 if (*(byte *)(in_R2 + 5) != 0) {
  uVar2 = uVar1 / *(byte *)(in_R2 + 5);
 }
 *in_R3 = (char)uVar2;
 in_R3[1] = ((char)uVar1 - (char)uVar2 * *(char *)(in_R2 + 5)) + '\x01';
 return;
}

/* @@ 0xFFF76841 sub_FFF76841 | 555B | ghidra | callers(1): sub_FFF60E76 */
undefined *
sub_FFF76841(char *param_1,byte *param_2,undefined *param_3,byte *param_4,undefined1 *param_5)
{
 char cVar1;
 byte bVar2;
 char *pcVar3;
 char *pcVar4;
 byte *pbVar5;
 undefined1 *puVar6;
 undefined *puVar7;
 undefined *puVar8;
 undefined *puVar9;
 undefined **ppuVar10;
 uint *puVar11;
 int iVar12;
 int iVar13;
 int iVar14;
 uint uVar15;
 uint uVar16;
 char local_d4 [16];
 undefined4 local_c4 [2];
 undefined *local_bc;
 int local_b8;
 undefined4 local_b4 [2];
 undefined *local_ac;
 byte abStack_a4 [12];
 uint local_98;
 undefined4 local_94;
 undefined4 local_90;
 uint local_8c;
 undefined4 local_88;
 char local_70 [12];
 uint local_64;
 uint local_60;
 pcVar4 = local_d4;
 iVar12 = -1;
 pcVar3 = param_1;
 do {
  if (iVar12 == 0) break;
  cVar1 = *pcVar3;
  pcVar3 = pcVar3 + 1;
  iVar12 = iVar12 + -1;
 } while (cVar1 != '\0');
 iVar12 = -iVar12;
 iVar14 = iVar12 + -2;
 if (iVar14 < 0xf) {
  iVar13 = -1;
  pcVar3 = param_1;
  do {
   if (iVar13 == 0) break;
   cVar1 = *pcVar3;
   pcVar3 = pcVar3 + 1;
   *pcVar4 = cVar1;
   pcVar4 = pcVar4 + 1;
   iVar13 = iVar13 + -1;
  } while (cVar1 != '\0');
  if (param_1[iVar12 + -3] != '*') {
   local_d4[iVar12 + -2] = '*';
   iVar14 = iVar12 + -1;
   local_d4[iVar12 + -1] = '\0';
  }
  pbVar5 = param_4;
  for (iVar12 = 0x34; iVar12 != 0; iVar12 = iVar12 + -1) {
   *pbVar5 = 0;
   pbVar5 = pbVar5 + 1;
  }
  puVar6 = param_5;
  for (iVar12 = 0x14; iVar12 != 0; iVar12 = iVar12 + -1) {
   *puVar6 = 0;
   puVar6 = puVar6 + 1;
  }
  puVar7 = sub_FFF77E01(local_d4);
  if ((int)puVar7 < 0) {
   return puVar7;
  }
  if (((int)puVar7 >> 4 & 0xfU) != 0xf) goto LAB_fff76a65;
  puVar8 = sub_FFF79E51((int)puVar7,0,(undefined1 *)local_c4);
  if ((int)puVar8 < 0) {
   return puVar7;
  }
  sub_FFF79EA8(local_c4[0],(int)puVar7);
  if ((local_b8 != 9) || ((undefined *)0x3fffff < local_bc)) goto LAB_fff76a65;
  if (param_3 == (undefined *)0x0) {
   param_3 = local_bc;
  }
  else {
   if ((undefined *)0x3fffff < param_3) goto LAB_fff76a59;
   if (local_bc == (undefined *)0x0) {
    local_bc = param_3;
   }
   else if (local_bc < param_3) goto LAB_fff76a59;
  }
  puVar8 = local_bc;
  uVar15 = ((int)puVar7 >> 8 & 0xffU) << 8 | (uint)puVar7 & 0xf ^ 8 | 0xf0;
  puVar9 = sub_FFF79E51(uVar15,0,(undefined1 *)local_b4);
  if (puVar9 == (undefined *)0x0) {
   puVar8 = puVar8 + (int)local_ac;
   sub_FFF79EA8(local_b4[0],uVar15);
  }
  else {
   local_ac = (undefined *)0x0;
  }
  if (((uint)puVar7 & 8) == 0) {
   ppuVar10 = &PTR_DAT_fff87e60;
   puVar7 = puVar8;
  }
  else {
   ppuVar10 = (undefined **)&LAB_fff87e88;
   puVar7 = local_ac;
  }
  puVar11 = sub_FFF767ED((uint *)ppuVar10,(uint)puVar7);
  if (param_3 <= (undefined *)(uint)*(byte *)((int)puVar11 + 5)) {
LAB_fff76a59:
   return &DAT_ffffb9ea;
  }
  pbVar5 = abStack_a4;
  uVar15 = (int)param_3 - (int)(uint)*(byte *)((int)puVar11 + 5);
  for (iVar12 = 0x34; iVar12 != 0; iVar12 = iVar12 + -1) {
   *pbVar5 = 0;
   pbVar5 = pbVar5 + 1;
  }
  if (param_2 != (byte *)0x0) {
   iVar12 = -1;
   pbVar5 = param_2;
   do {
    if (iVar12 == 0) break;
    bVar2 = *pbVar5;
    pbVar5 = pbVar5 + 1;
    iVar12 = iVar12 + -1;
   } while (bVar2 != 0);
   uVar16 = -iVar12 - 2;
   pbVar5 = abStack_a4;
   for (iVar12 = 0xb; pbVar5 = pbVar5 + 1, iVar12 != 0; iVar12 = iVar12 + -1) {
    *pbVar5 = 0x20;
   }
   if (0xb < uVar16) {
    uVar16 = 0xb;
   }
   pbVar5 = abStack_a4;
   for (; pbVar5 = pbVar5 + 1, uVar16 != 0; uVar16 = uVar16 - 1) {
    *pbVar5 = *param_2;
    param_2 = param_2 + 1;
   }
  }
  local_98 = (uint)*(byte *)(puVar11 + 1);
  local_94 = 0x200;
  local_90 = 1;
  local_8c = (uint)*(byte *)((int)puVar11 + 5);
  local_88 = 3;
  puVar7 = sub_FFF7644F(uVar15,0,9,abStack_a4,param_4);
  if ((-1 < (int)puVar7) && (*param_4 != 3)) {
   iVar12 = sub_FFF767FF(puVar8);
   pcVar3 = local_70;
   for (iVar13 = 0x50; iVar13 != 0; iVar13 = iVar13 + -1) {
    *pcVar3 = '\0';
    pcVar3 = pcVar3 + 1;
   }
   local_70[0] = '\0';
   local_64 = *(int *)(param_4 + 0x30) + (uint)*(byte *)((int)puVar11 + 5);
   local_60 = uVar15 - *(int *)(param_4 + 0x2c);
   if (*param_4 == 1) {
    local_70[1] = 1;
   }
   else {
    local_70[1] = 4;
    if (0xffff < local_60) {
     local_70[1] = 6;
    }
   }
   sub_FFF76815(local_64);
   sub_FFF76815((local_64 + local_60) - 1);
   puVar7 = sub_FFF7A315(local_d4,0,local_70);
   if (-1 < (int)puVar7) {
    *(ushort *)(param_5 + 8) = (ushort)*(byte *)(iVar12 + 5);
    *(ushort *)(param_5 + 10) = (ushort)*(byte *)(iVar12 + 4);
    param_5[0x10] = 0xf8;
    local_d4[iVar14 + -1] = '\0';
    puVar7 = sub_FFF76584(local_d4,param_4,param_5);
    if ((-1 < (int)puVar7) && (*(int *)(param_4 + 0x30) != 0)) {
     puVar7 = &DAT_ffffb9fa;
    }
   }
   return puVar7;
  }
 }
LAB_fff76a65:
 return &DAT_ffffb9fa;
}

/* @@ 0xFFF76A6C sub_FFF76A6C | 36B | ghidra | callers(1): sub_FFF76A90 */
void sub_FFF76A6C(int param_1)
{
 for (; param_1 != 0; param_1 = *(int *)(param_1 + 0x1c)) {
  if (*(int *)(param_1 + 0x18) != 0) {
   sub_FFF76A6C(*(int *)(param_1 + 0x18));
  }
  (**(code **)(*(int *)(param_1 + 0x10) + 8))(param_1,0x8000);
 }
 return;
}

/* @@ 0xFFF76A90 sub_FFF76A90 | 660B | ghidra | callers(1): sub_FFF1B9B1 | strings: FS_TK; FS_CTL */
undefined * sub_FFF76A90(void)
{
 int *piVar1;
 undefined1 *puVar2;
 undefined *puVar3;
 uint uVar4;
 undefined2 *puVar5;
 undefined4 *puVar6;
 int iVar7;
 int iVar8;
 undefined4 *puVar9;
 DAT_00002bd4 = 0;
 DAT_00002c00 = 0x7b2;
 DAT_00002c04 = 0xffffffff;
 DAT_00002c08 = &DAT_00007e90;
 DAT_00002bd8 = 0;
 DAT_00002bf0 = 0;
 DAT_00002bec = (int *)&DAT_07003e58;
 puVar2 = &DAT_07003e58;
 for (iVar7 = 0xa84; piVar1 = DAT_00002bec, iVar7 != 0; iVar7 = iVar7 + -1) {
  *puVar2 = 0;
  puVar2 = puVar2 + 1;
 }
 DAT_00002bec[0x12] = 0x70048dc;
 piVar1[2] = 0x7003ea4;
 iVar7 = 0x7003ea4;
 for (iVar8 = 0; iVar8 < 1; iVar8 = iVar8 + 1) {
  *(int *)(iVar7 + 0x1c) = iVar7 + 0x80;
  iVar7 = iVar7 + 0x80;
 }
 *(undefined4 *)(iVar7 + -100) = 0;
 piVar1[0xc] = (int)&DAT_07003f24;
 puVar6 = (undefined4 *)&DAT_07003f24;
 for (iVar7 = 0; iVar7 < 2; iVar7 = iVar7 + 1) {
  *puVar6 = 0xffffffff;
  puVar6[5] = puVar6 + 7;
  iVar8 = sub_FFF7A512(puVar6 + 1,"FS_TK",iVar7);
  if (iVar8 != 0) goto LAB_fff76cfb;
  puVar6 = puVar6 + 7;
 }
 puVar9 = (undefined4 *)&DAT_07003f5c;
 puVar6[-2] = 0;
 puVar3 = (undefined *)0x70048dc;
 for (uVar4 = 0; uVar4 < 2; uVar4 = uVar4 + 1) {
  *puVar9 = 0xffffffff;
  *(undefined2 *)(puVar9 + 2) = 1;
  puVar9[6] = puVar3;
  puVar3 = puVar3 + 0x200;
  puVar9[7] = 0;
  puVar9[8] = piVar1[10];
  piVar1[10] = (int)puVar9;
  if (puVar9[8] == 0) {
   piVar1[9] = (int)puVar9;
  }
  else {
   *(undefined4 **)(puVar9[8] + 0x1c) = puVar9;
  }
  puVar9 = puVar9 + 0xc;
 }
 for (uVar4 = 0; uVar4 < 10; uVar4 = uVar4 + 1) {
  *puVar9 = 0xffffffff;
  *(undefined2 *)(puVar9 + 2) = 2;
  puVar9[6] = puVar3;
  puVar3 = &DAT_00001000 + (int)puVar3;
  puVar9[7] = 0;
  puVar9[8] = piVar1[8];
  piVar1[8] = (int)puVar9;
  if (puVar9[8] == 0) {
   piVar1[7] = (int)puVar9;
  }
  else {
   *(undefined4 **)(puVar9[8] + 0x1c) = puVar9;
  }
  puVar9 = puVar9 + 0xc;
 }
 piVar1[0xd] = (int)&DAT_0700419c;
 piVar1[0xe] = (int)&DAT_0700419c;
 puVar5 = (undefined2 *)&DAT_0700419c;
 for (uVar4 = 0; uVar4 < 0x10; uVar4 = uVar4 + 1) {
  *puVar5 = (short)uVar4;
  *(undefined4 *)(puVar5 + 6) = 0;
  *(undefined2 **)(puVar5 + 2) = puVar5 + 8;
  puVar5 = puVar5 + 8;
 }
 iVar7 = 0x700429c;
 *(undefined4 *)(puVar5 + -6) = 0;
 for (uVar4 = 0; uVar4 < 0x10; uVar4 = uVar4 + 1) {
  *(undefined4 *)(iVar7 + 0xc) = 0xffffffff;
  *(undefined4 *)(iVar7 + 0x3c) = 0;
  *(int *)(iVar7 + 0x40) = piVar1[6];
  piVar1[6] = iVar7;
  if (*(int *)(iVar7 + 0x40) == 0) {
   piVar1[5] = iVar7;
  }
  else {
   *(int *)(*(int *)(iVar7 + 0x40) + 0x3c) = iVar7;
  }
  iVar7 = iVar7 + 0x50;
 }
 piVar1[0xf] = 0x700479c;
 piVar1[0x10] = 0x700489c;
 iVar7 = sub_FFF7A512(piVar1,"FS_CTL",0);
 if (iVar7 == 0) {
  return (undefined *)0x0;
 }
LAB_fff76cfb:
 sub_FFF7A897();
 if (DAT_00002bec != (int *)0x0) {
  sub_FFF7A897();
  DAT_00002bec = (int *)0x0;
 }
 return &DAT_ffffb9fc;
}

/* @@ 0xFFF76D24 sub_FFF76D24 | 26B | ghidra | callers(2): sub_FFF76D3E, sub_FFF76F5E */
int * sub_FFF76D24(int param_1)
{
 int *piVar1;
 piVar1 = *(int **)(DAT_00002bec + 0x2c);
 while( true ) {
  if (piVar1 == (int *)0x0) {
   return (int *)0x0;
  }
  if (param_1 == *piVar1) break;
  piVar1 = (int *)piVar1[5];
 }
 return piVar1;
}

/* @@ 0xFFF76D3E sub_FFF76D3E | 6B | ghidra | callers(3): sub_FFF76D76, sub_FFF76DE7, sub_FFF76EA5 */
int * sub_FFF76D3E(void)
{
 int iVar1;
 int *piVar2;
 iVar1 = sub_FFF7A551();
 piVar2 = sub_FFF76D24(iVar1);
 return piVar2;
}

/* @@ 0xFFF76D44 sub_FFF76D44 | 50B | ghidra | callers(1): sub_FFF78653 */
void sub_FFF76D44(int param_1)
{
 int iVar1;
 int iVar2;
 for (iVar2 = *(int *)(DAT_00002bec + 0x2c); iVar2 != 0; iVar2 = *(int *)(iVar2 + 0x14)) {
  iVar1 = *(int *)(iVar2 + 0x10);
  if (((iVar1 != 0) && (iVar1 != -1)) && (param_1 == *(int *)(iVar1 + 0xc))) {
   sub_FFF77628(iVar1,1);
   *(undefined4 *)(iVar2 + 0x10) = 0xffffffff;
  }
 }
 return;
}

/* @@ 0xFFF76D76 sub_FFF76D76 | 113B | ghidra | callers(4): sub_FFF60D5A, sub_FFF76EA5, sub_FFF78782, sub_FFF79322 */
undefined * sub_FFF76D76(int *param_1)
{
 int iVar1;
 int *piVar2;
 int iVar3;
 int iVar4;
 iVar1 = DAT_00002bec;
 piVar2 = (int *)sub_FFF76D3E();
 if (piVar2 == (int *)0x0) {
  piVar2 = *(int **)(iVar1 + 0x30);
  if (piVar2 == (int *)0x0) {
   *param_1 = 0;
   return &DAT_ffffb9f7;
  }
  *(int *)(iVar1 + 0x30) = piVar2[5];
  iVar3 = sub_FFF7A551();
  *piVar2 = iVar3;
  piVar2[2] = 0;
  piVar2[3] = 0;
  piVar2[4] = 0;
 }
 else {
  if (piVar2 == *(int **)(iVar1 + 0x2c)) goto LAB_fff76dd6;
  iVar3 = piVar2[6];
  if (piVar2[5] == 0) {
   iVar4 = 0;
  }
  else {
   *(int *)(piVar2[5] + 0x18) = iVar3;
   iVar4 = piVar2[5];
   iVar3 = piVar2[6];
  }
  if (iVar3 == 0) {
   *(int *)(iVar1 + 0x2c) = iVar4;
  }
  else {
   *(int *)(iVar3 + 0x14) = iVar4;
  }
  piVar2[5] = 0;
  piVar2[6] = 0;
 }
 piVar2[6] = 0;
 piVar2[5] = *(int *)(iVar1 + 0x2c);
 *(int **)(iVar1 + 0x2c) = piVar2;
 if (piVar2[5] != 0) {
  *(int **)(piVar2[5] + 0x18) = piVar2;
 }
LAB_fff76dd6:
 *param_1 = (int)piVar2;
 return (undefined *)0x0;
}

/* @@ 0xFFF76DE7 sub_FFF76DE7 | 176B | ghidra | callers(4): sub_FFF76E97, sub_FFF76F3C, sub_FFF76F5E, sub_FFF76F8C */
undefined * sub_FFF76DE7(undefined4 *param_1)
{
 int iVar1;
 int iVar2;
 undefined4 uVar3;
 int iVar4;
 int iVar5;
 undefined *puVar6;
 iVar1 = DAT_00002bec;
 puVar6 = (undefined *)0x0;
 if ((param_1 == (undefined4 *)0x0) &&
  (param_1 = (undefined4 *)sub_FFF76D3E(), param_1 == (undefined4 *)0x0)) {
  return (undefined *)0x0;
 }
 iVar4 = param_1[4];
 if (iVar4 != 0) {
  if (iVar4 != -1) {
   if ((*(ushort *)(iVar4 + 2) & 1) != 0) {
    puVar6 = &DAT_ffffb9f5;
    goto LAB_fff76e22;
   }
   sub_FFF77628(iVar4,0);
  }
  param_1[4] = 0;
 }
LAB_fff76e22:
 if (param_1[3] != 0) {
  iVar4 = *(int *)(iVar1 + 0x34);
  for (iVar5 = 0; iVar5 < 0x10; iVar5 = iVar5 + 1) {
   if ((param_1 == *(undefined4 **)(iVar4 + 0xc)) && (iVar2 = sub_FFF77D12(iVar4,0), iVar2 != 0))
   {
    puVar6 = &DAT_ffffb9f5;
   }
   iVar4 = iVar4 + 0x10;
  }
  if (puVar6 == (undefined *)0x0) {
   param_1[3] = 0;
  }
 }
 if (puVar6 != (undefined *)0x0) {
  return puVar6;
 }
 *param_1 = 0xffffffff;
 iVar4 = param_1[6];
 if (param_1[5] == 0) {
  uVar3 = 0;
 }
 else {
  *(int *)(param_1[5] + 0x18) = iVar4;
  uVar3 = param_1[5];
  iVar4 = param_1[6];
 }
 if (iVar4 == 0) {
  *(undefined4 *)(iVar1 + 0x2c) = uVar3;
 }
 else {
  *(undefined4 *)(iVar4 + 0x14) = uVar3;
 }
 param_1[5] = 0;
 param_1[6] = 0;
 param_1[5] = *(undefined4 *)(iVar1 + 0x30);
 *(undefined4 **)(iVar1 + 0x30) = param_1;
 return (undefined *)0x0;
}

/* @@ 0xFFF76E97 sub_FFF76E97 | 14B | ghidra | callers(8): sub_FFF5FEE6, sub_FFF60D5A, sub_FFF76EA5, sub_FFF78A9E, sub_FFF78C7E */
void sub_FFF76E97(undefined4 *param_1)
{
 if ((param_1[3] == 0) && (param_1[4] == 0)) {
  sub_FFF76DE7(param_1);
  return;
 }
 return;
}

/* @@ 0xFFF76EA5 sub_FFF76EA5 | 112B | ghidra | callers(10): sub_FFF7704D, sub_FFF77385, sub_FFF773BB, sub_FFF773E7, sub_FFF7742C | strings: GRP_FS: no task environment(%d)
 */
void sub_FFF76EA5(undefined4 param_1)
{
 uint *puVar1;
 undefined *puVar2;
 undefined4 *local_c;
 puVar1 = DAT_00002bec;
 local_c = (undefined4 *)sub_FFF76D3E();
 if (local_c != (undefined4 *)0x0) {
  local_c[2] = param_1;
  sub_FFF7A54B(*puVar1);
  sub_FFF7A535(local_c[1]);
  sub_FFF7A535(*puVar1);
  return;
 }
 puVar2 = sub_FFF76D76((int *)&local_c);
 if (puVar2 == (undefined *)0x0) {
  local_c[2] = param_1;
  sub_FFF7A54B(*puVar1);
  sub_FFF7A535(local_c[1]);
  sub_FFF7A535(*puVar1);
  sub_FFF76E97(local_c);
  return;
 }
 sub_FFF7A551();
 sub_FFF7A5CA();
 return;
}

/* @@ 0xFFF76F15 sub_FFF76F15 | 39B | ghidra | callers(7): sub_FFF76FC0, sub_FFF773A0, sub_FFF773D6, sub_FFF7741B, sub_FFF77464 */
int sub_FFF76F15(int param_1)
{
 int iVar1;
 int iVar2;
 iVar1 = param_1;
 for (iVar2 = *(int *)(DAT_00002bec + 0x2c); iVar2 != 0; iVar2 = *(int *)(iVar2 + 0x14)) {
  if (param_1 == *(int *)(iVar2 + 8)) {
   *(undefined4 *)(iVar2 + 8) = 0;
   iVar1 = sub_FFF7A54B(*(uint *)(iVar2 + 4));
  }
 }
 return iVar1;
}

/* @@ 0xFFF76F3C sub_FFF76F3C | 34B | ghidra | callers(0):  */
undefined * sub_FFF76F3C(undefined4 param_1,undefined4 param_2,undefined4 param_3)
{
 uint *puVar1;
 undefined *puVar2;
 puVar1 = DAT_00002bec;
 sub_FFF7A535(*DAT_00002bec);
 puVar2 = sub_FFF76DE7((undefined4 *)0x0);
 sub_FFF7A54B(*puVar1);
 return puVar2;
}

/* @@ 0xFFF76F5E sub_FFF76F5E | 46B | ghidra | callers(0):  */
undefined * sub_FFF76F5E(int param_1,undefined4 param_2,undefined4 param_3)
{
 uint *puVar1;
 int *piVar2;
 undefined *puVar3;
 puVar1 = DAT_00002bec;
 sub_FFF7A535(*DAT_00002bec);
 piVar2 = sub_FFF76D24(param_1);
 puVar3 = &DAT_ffffb9f3;
 if (piVar2 != (int *)0x0) {
  puVar3 = sub_FFF76DE7(piVar2);
 }
 sub_FFF7A54B(*puVar1);
 return puVar3;
}

/* @@ 0xFFF76F8C sub_FFF76F8C | 52B | ghidra | callers(0):  */
undefined * sub_FFF76F8C(undefined4 param_1,undefined4 param_2,undefined4 param_3)
{
 undefined4 *puVar1;
 uint *puVar2;
 undefined *puVar3;
 undefined4 *puVar4;
 undefined *puVar5;
 puVar2 = DAT_00002bec;
 puVar5 = (undefined *)0x0;
 sub_FFF7A535(*DAT_00002bec);
 puVar4 = (undefined4 *)puVar2[0xb];
 while (puVar4 != (undefined4 *)0x0) {
  puVar1 = (undefined4 *)puVar4[5];
  puVar3 = sub_FFF76DE7(puVar4);
  if (puVar3 != (undefined *)0x0) {
   puVar5 = &DAT_ffffb9f5;
  }
  puVar4 = puVar1;
 }
 sub_FFF7A54B(*puVar2);
 return puVar5;
}

/* @@ 0xFFF76FC0 sub_FFF76FC0 | 76B | ghidra | callers(3): sub_FFF7700C, sub_FFF7724A, sub_FFF772ED */
void sub_FFF76FC0(int param_1)
{
 int iVar1;
 ushort uVar2;
 iVar1 = DAT_00002bec;
 uVar2 = *(ushort *)(param_1 + 8);
 if ((uVar2 & 0x8000) != 0) {
  *(ushort *)(param_1 + 8) = uVar2 & 0x7fff;
  sub_FFF76F15(param_1);
  uVar2 = *(ushort *)(param_1 + 8);
 }
 if (((uVar2 & 1) != 0) && ((*(uint *)(iVar1 + 4) & 0x100) != 0)) {
  *(uint *)(iVar1 + 4) = *(uint *)(iVar1 + 4) & 0xfffffeff;
  sub_FFF76F15(iVar1 + 0x28);
  uVar2 = *(ushort *)(param_1 + 8);
 }
 if (((uVar2 & 2) != 0) && ((*(uint *)(iVar1 + 4) & 0x200) != 0)) {
  *(uint *)(iVar1 + 4) = *(uint *)(iVar1 + 4) & 0xfffffdff;
  sub_FFF76F15(iVar1 + 0x20);
 }
 return;
}

/* @@ 0xFFF7700C sub_FFF7700C | 65B | ghidra | callers(3): sub_FFF7704D, sub_FFF77C4C, sub_FFF77CAA */
undefined * sub_FFF7700C(int param_1)
{
 undefined *puVar1;
 undefined *puVar2;
 int local_18;
 undefined4 local_14;
 undefined4 local_10;
 undefined4 local_c;
 *(int *)(param_1 + 4) = *(int *)(param_1 + 4) + 1;
 *(byte *)(param_1 + 8) = *(byte *)(param_1 + 8) | 1;
 local_10 = *(undefined4 *)(param_1 + 0x14);
 local_c = *(undefined4 *)(param_1 + 0x10);
 local_14 = *(undefined4 *)(param_1 + 0x18);
 local_18 = param_1;
 puVar1 = sub_FFF77A28(&local_18);
 *(byte *)(param_1 + 8) = *(byte *)(param_1 + 8) & 0xfe;
 puVar2 = (undefined *)0x0;
 *(int *)(param_1 + 4) = *(int *)(param_1 + 4) + -1;
 if (puVar1 != *(undefined **)(param_1 + 0x14)) {
  puVar2 = &DAT_ffffb9ff;
 }
 sub_FFF76FC0(param_1);
 return puVar2;
}

/* @@ 0xFFF7704D sub_FFF7704D | 509B | ghidra | callers(6): sub_FFF72E49, sub_FFF7355F, sub_FFF73641, sub_FFF738C0, sub_FFF747FB */
undefined * sub_FFF7704D(int *param_1,uint param_2,uint param_3,int param_4,undefined4 *param_5)
{
 ushort uVar1;
 int *piVar2;
 int *piVar3;
 undefined *puVar4;
 uint uVar5;
 int iVar6;
 uint uVar7;
 int iVar8;
 uint uVar9;
 int iVar10;
 ushort uVar11;
 int *piVar12;
 iVar10 = DAT_00002bec;
 *param_5 = 0;
 uVar9 = param_3 & 1;
 if (uVar9 == 0) {
  uVar7 = (uint)*(byte *)((int)param_1 + 0x46);
  uVar5 = param_1[0x13];
  uVar11 = 2;
  if (0xc < uVar7) {
LAB_fff7723c:
   return &DAT_ffffb9e9;
  }
 }
 else {
  uVar7 = (uint)*(byte *)((int)param_1 + 0x45);
  uVar5 = param_1[0x12];
  uVar11 = 1;
  if (9 < uVar7) goto LAB_fff7723c;
 }
 if ((uVar7 < *(byte *)(param_1 + 0x11)) ||
  (((1 << (*(byte *)(param_1 + 0x11) & 0x1f)) - 1U & uVar5) != 0)) {
  return &DAT_ffffb9fd;
 }
 piVar12 = (int *)(*(int *)(iVar10 + 0x3c) + (param_2 & 0x3f) * 4);
 iVar8 = *param_1;
 do {
  while( true ) {
   puVar4 = (undefined *)0x0;
   for (piVar3 = (int *)*piVar12; piVar3 != (int *)0x0; piVar3 = (int *)piVar3[9]) {
    if ((((param_2 == piVar3[4]) && (iVar8 == *piVar3)) &&
      (uVar1 = *(ushort *)(piVar3 + 2), (uVar11 & uVar1) != 0)) &&
     (param_1 == (int *)piVar3[3])) {
     piVar2 = piVar3;
     if ((uVar1 & 0x100) == 0) goto LAB_fff7718d;
     *(ushort *)(piVar3 + 2) = uVar1 | 0x8000;
     goto LAB_fff7715a;
    }
   }
   puVar4 = &DAT_ffffb9f3;
   if ((param_3 & 4) == 0) {
    *param_5 = 0;
    param_5[1] = 0;
    param_5[2] = 0;
    param_5[3] = 0;
    return &DAT_ffffb9f3;
   }
   piVar3 = (int *)(iVar10 + 0x20);
   if (uVar9 != 0) {
    piVar3 = (int *)(iVar10 + 0x28);
   }
   iVar6 = 0;
   for (piVar2 = (int *)*piVar3;
     (piVar2 != (int *)0x0 &&
     (((*(ushort *)(piVar2 + 2) & 0x800) != 0 || (iVar6 = iVar6 + 1, 0 < piVar2[1]))));
     piVar2 = (int *)piVar2[8]) {
   }
   if (piVar2 != (int *)0x0) break;
   if (iVar6 == 0) {
    return &DAT_ffffb9fc;
   }
   uVar7 = 0x200;
   if (uVar9 != 0) {
    uVar7 = 0x100;
   }
   *(uint *)(iVar10 + 4) = *(uint *)(iVar10 + 4) | uVar7;
LAB_fff7715a:
   sub_FFF76EA5(piVar3);
  }
  if (((*(ushort *)(piVar2 + 2) & 0x400) == 0) || (*piVar2 < 0)) break;
  sub_FFF7700C((int)piVar2);
 } while( true );
 piVar2[1] = 0;
 *piVar2 = iVar8;
 piVar2[4] = param_2;
 piVar2[3] = (int)param_1;
 uVar11 = *(ushort *)(piVar2 + 2);
 *(ushort *)(piVar2 + 2) = uVar11 & 3 | 0x100;
 if ((*(ushort *)(param_1 + 1) & 0x10) != 0) {
  *(ushort *)(piVar2 + 2) = uVar11 & 3 | 0x110;
 }
LAB_fff7718d:
 iVar8 = piVar2[8];
 iVar6 = piVar2[7];
 if ((*(ushort *)(piVar2 + 2) & 1) == 0) {
  if (iVar6 == 0) {
   *(int *)(iVar10 + 0x20) = iVar8;
  }
  else {
   *(int *)(iVar6 + 0x20) = iVar8;
  }
  if (piVar2[8] == 0) {
   *(int *)(iVar10 + 0x1c) = piVar2[7];
  }
  else {
   *(int *)(piVar2[8] + 0x1c) = piVar2[7];
  }
  piVar2[7] = 0;
  piVar2[8] = 0;
  piVar2[7] = *(int *)(iVar10 + 0x1c);
  *(int **)(iVar10 + 0x1c) = piVar2;
  iVar8 = piVar2[7];
  if (iVar8 == 0) {
   *(int **)(iVar10 + 0x20) = piVar2;
   goto LAB_fff771eb;
  }
 }
 else {
  if (iVar6 == 0) {
   *(int *)(iVar10 + 0x28) = iVar8;
  }
  else {
   *(int *)(iVar6 + 0x20) = iVar8;
  }
  if (piVar2[8] == 0) {
   *(int *)(iVar10 + 0x24) = piVar2[7];
  }
  else {
   *(int *)(piVar2[8] + 0x1c) = piVar2[7];
  }
  piVar2[7] = 0;
  piVar2[8] = 0;
  piVar2[7] = *(int *)(iVar10 + 0x24);
  *(int **)(iVar10 + 0x24) = piVar2;
  iVar8 = piVar2[7];
  if (iVar8 == 0) {
   *(int **)(iVar10 + 0x28) = piVar2;
   goto LAB_fff771eb;
  }
 }
 *(int **)(iVar8 + 0x20) = piVar2;
LAB_fff771eb:
 if (piVar2[0xb] != 0) {
  iVar10 = piVar2[10];
  if (piVar2[9] == 0) {
   iVar8 = 0;
  }
  else {
   *(int *)(piVar2[9] + 0x28) = iVar10;
   iVar8 = piVar2[9];
   iVar10 = piVar2[10];
  }
  if (iVar10 == 0) {
   *(int *)piVar2[0xb] = iVar8;
  }
  else {
   *(int *)(iVar10 + 0x24) = iVar8;
  }
  piVar2[9] = 0;
  piVar2[10] = 0;
 }
 piVar2[0xb] = (int)piVar12;
 piVar2[10] = 0;
 piVar2[9] = *piVar12;
 *piVar12 = (int)piVar2;
 if (piVar2[9] != 0) {
  *(int **)(piVar2[9] + 0x28) = piVar2;
 }
 piVar2[1] = piVar2[1] + 1;
 piVar2[5] = param_4;
 *param_5 = piVar2;
 param_5[1] = piVar2[6];
 param_5[2] = param_4;
 param_5[3] = param_2;
 return puVar4;
}

/* @@ 0xFFF7724A sub_FFF7724A | 163B | ghidra | callers(3): sub_FFF772ED, sub_FFF77C4C, sub_FFF798F3 */
void sub_FFF7724A(undefined4 *param_1,undefined4 param_2,undefined4 param_3)
{
 int iVar1;
 undefined4 uVar2;
 int iVar3;
 iVar1 = DAT_00002bec;
 sub_FFF76FC0((int)param_1);
 *param_1 = 0xffffffff;
 *(ushort *)(param_1 + 2) = *(ushort *)(param_1 + 2) & 3;
 if (param_1[0xb] != 0) {
  iVar3 = param_1[10];
  if (param_1[9] == 0) {
   uVar2 = 0;
  }
  else {
   *(int *)(param_1[9] + 0x28) = iVar3;
   uVar2 = param_1[9];
   iVar3 = param_1[10];
  }
  if (iVar3 == 0) {
   *(undefined4 *)param_1[0xb] = uVar2;
  }
  else {
   *(undefined4 *)(iVar3 + 0x24) = uVar2;
  }
  param_1[9] = 0;
  param_1[10] = 0;
  param_1[0xb] = 0;
 }
 iVar3 = param_1[7];
 uVar2 = param_1[8];
 if ((*(ushort *)(param_1 + 2) & 1) == 0) {
  if (iVar3 == 0) {
   *(undefined4 *)(iVar1 + 0x20) = uVar2;
  }
  else {
   *(undefined4 *)(iVar3 + 0x20) = uVar2;
  }
  if (param_1[8] == 0) {
   *(undefined4 *)(iVar1 + 0x1c) = param_1[7];
  }
  else {
   *(undefined4 *)(param_1[8] + 0x1c) = param_1[7];
  }
  param_1[8] = 0;
  param_1[7] = 0;
  param_1[8] = *(undefined4 *)(iVar1 + 0x20);
  *(undefined4 **)(iVar1 + 0x20) = param_1;
  iVar3 = param_1[8];
  if (iVar3 == 0) {
   *(undefined4 **)(iVar1 + 0x1c) = param_1;
   return;
  }
 }
 else {
  if (iVar3 == 0) {
   *(undefined4 *)(iVar1 + 0x28) = uVar2;
  }
  else {
   *(undefined4 *)(iVar3 + 0x20) = uVar2;
  }
  if (param_1[8] == 0) {
   *(undefined4 *)(iVar1 + 0x24) = param_1[7];
  }
  else {
   *(undefined4 *)(param_1[8] + 0x1c) = param_1[7];
  }
  param_1[8] = 0;
  param_1[7] = 0;
  param_1[8] = *(undefined4 *)(iVar1 + 0x28);
  *(undefined4 **)(iVar1 + 0x28) = param_1;
  iVar3 = param_1[8];
  if (iVar3 == 0) {
   *(undefined4 **)(iVar1 + 0x24) = param_1;
   return;
  }
 }
 *(undefined4 **)(iVar3 + 0x1c) = param_1;
 return;
}

/* @@ 0xFFF772ED sub_FFF772ED | 129B | ghidra | callers(12): sub_FFF72066, sub_FFF72119, sub_FFF7220D, sub_FFF72615, sub_FFF72823 | strings: GRP_FS: negative buf ref(dev:0x%x blk:0x */
void sub_FFF772ED(int *param_1)
{
 int *piVar1;
 undefined4 extraout_R2;
 undefined4 extraout_R2_00;
 undefined4 uVar2;
 undefined4 extraout_R3;
 undefined4 extraout_R3_00;
 undefined4 uVar3;
 ushort uVar5;
 int iVar4;
 piVar1 = (int *)*param_1;
 if (piVar1 != (int *)0x0) {
  uVar5 = *(ushort *)(piVar1 + 2) & 0xc10;
  if (((uVar5 == 0x410) || (uVar5 == 0x420)) && (piVar1[1] == 1)) {
   if (*piVar1 < 0) {
    *(ushort *)(piVar1 + 2) = *(ushort *)(piVar1 + 2) & 0xfbdf;
   }
   else {
    sub_FFF77A28(param_1);
   }
  }
  *param_1 = 0;
  param_1[2] = 0;
  iVar4 = piVar1[1] + -1;
  piVar1[1] = iVar4;
  if (iVar4 < 1) {
   if (iVar4 < 0) {
    sub_FFF7A5CA();
   }
   piVar1[1] = 0;
   sub_FFF76FC0((int)piVar1);
   uVar2 = extraout_R2;
   uVar3 = extraout_R3;
   if ((*(ushort *)(piVar1 + 2) & 0x200) != 0) {
    sub_FFF773A0(param_1,0);
    uVar2 = extraout_R2_00;
    uVar3 = extraout_R3_00;
   }
   if (*piVar1 < 0) {
    sub_FFF7724A(piVar1,uVar2,uVar3);
   }
  }
 }
 return;
}

/* @@ 0xFFF7736E sub_FFF7736E | 23B | ghidra | callers(4): sub_FFF738C0, sub_FFF747FB, sub_FFF748B9, sub_FFF74A9C */
void sub_FFF7736E(undefined4 *param_1,int param_2)
{
 undefined4 *puVar1;
 puVar1 = (undefined4 *)*param_1;
 if (((puVar1 != (undefined4 *)0x0) && ((*(ushort *)(puVar1 + 2) & 0x100) != 0)) &&
  (*(ushort *)(puVar1 + 2) = *(ushort *)(puVar1 + 2) & 0xfeff, param_2 != 0)) {
  *puVar1 = 0xffffffff;
 }
 return;
}

/* @@ 0xFFF77385 sub_FFF77385 | 27B | ghidra | callers(9): sub_FFF7220D, sub_FFF73486, sub_FFF738C0, sub_FFF745AD, sub_FFF747FB */
void sub_FFF77385(int *param_1)
{
 int iVar1;
 ushort uVar2;
 iVar1 = *param_1;
 while (uVar2 = *(ushort *)(iVar1 + 8), (uVar2 & 0x200) != 0) {
  *(ushort *)(iVar1 + 8) = uVar2 | 0x4000;
  sub_FFF76EA5(iVar1);
 }
 *(ushort *)(iVar1 + 8) = uVar2 | 0x200;
 return;
}

/* @@ 0xFFF773A0 sub_FFF773A0 | 27B | ghidra | callers(10): sub_FFF7220D, sub_FFF73486, sub_FFF738C0, sub_FFF745AD, sub_FFF747FB */
void sub_FFF773A0(int *param_1,uint param_2)
{
 int iVar1;
 ushort uVar2;
 ushort uVar3;
 iVar1 = *param_1;
 uVar3 = (ushort)param_2 & 0x420;
 uVar2 = *(ushort *)(iVar1 + 8);
 *(ushort *)(iVar1 + 8) = uVar2 & 0xfdff | uVar3;
 if ((uVar2 & 0x4000) == 0) {
  return;
 }
 *(ushort *)(iVar1 + 8) = uVar2 & 0xbdff | uVar3;
 sub_FFF76F15(iVar1);
 return;
}

/* @@ 0xFFF773BB sub_FFF773BB | 27B | ghidra | callers(2): sub_FFF72CBC, sub_FFF72E94 */
void sub_FFF773BB(int param_1)
{
 ushort uVar1;
 while (uVar1 = *(ushort *)(param_1 + 4), (uVar1 & 0x100) != 0) {
  *(ushort *)(param_1 + 4) = uVar1 | 0x200;
  sub_FFF76EA5(param_1);
 }
 *(ushort *)(param_1 + 4) = uVar1 | 0x100;
 return;
}

/* @@ 0xFFF773D6 sub_FFF773D6 | 17B | ghidra | callers(2): sub_FFF72CBC, sub_FFF72E94 */
void sub_FFF773D6(int param_1,undefined4 param_2,undefined4 param_3)
{
 ushort uVar1;
 uVar1 = *(ushort *)(param_1 + 4);
 *(ushort *)(param_1 + 4) = uVar1 & 0xfeff;
 if ((uVar1 & 0x200) == 0) {
  return;
 }
 *(ushort *)(param_1 + 4) = uVar1 & 0xfcff;
 sub_FFF76F15(param_1);
 return;
}

/* @@ 0xFFF773E7 sub_FFF773E7 | 52B | ghidra | callers(18): sub_FFF60D5A, sub_FFF61296, sub_FFF7254A, sub_FFF725A8, sub_FFF7420A */
void sub_FFF773E7(int param_1)
{
 int iVar1;
 ushort uVar2;
 int iVar3;
 iVar1 = *(int *)(param_1 + 0x34);
 do {
  uVar2 = *(ushort *)(param_1 + 2);
  if ((uVar2 & 1) == 0) {
   if (((*(ushort *)(iVar1 + 4) & 0x800) == 0) ||
    (*(int *)(iVar1 + 0x7c) != *(int *)(param_1 + 0x10))) {
    *(ushort *)(param_1 + 2) = uVar2 | 1;
    return;
   }
   *(ushort *)(iVar1 + 4) = *(ushort *)(iVar1 + 4) | 0x8000;
   iVar3 = iVar1 + 0x7c;
  }
  else {
   *(ushort *)(param_1 + 2) = uVar2 | 0x8000;
   iVar3 = param_1;
  }
  sub_FFF76EA5(iVar3);
 } while( true );
}

/* @@ 0xFFF7741B sub_FFF7741B | 17B | ghidra | callers(20): sub_FFF5FEE6, sub_FFF60D5A, sub_FFF61296, sub_FFF7254A, sub_FFF725A8 */
int sub_FFF7741B(int param_1)
{
 ushort uVar1;
 undefined4 uVar2;
 uVar1 = *(ushort *)(param_1 + 2);
 *(ushort *)(param_1 + 2) = uVar1 & 0xfffe;
 if ((uVar1 & 0x8000) == 0) {
  return param_1;
 }
 *(ushort *)(param_1 + 2) = uVar1 & 0x7ffe;
 uVar2 = sub_FFF76F15(param_1);
 return uVar2;
}

/* @@ 0xFFF7742C sub_FFF7742C | 56B | ghidra | callers(2): sub_FFF7254A, sub_FFF725A8 */
undefined4 sub_FFF7742C(int *param_1,uint param_2)
{
 int iVar1;
 undefined4 local_c;
 while( true ) {
  iVar1 = sub_FFF77733(param_1,param_2,0,&local_c);
  if (iVar1 == 0) {
   return local_c;
  }
  if ((*(ushort *)(param_1 + 1) & 0x800) == 0) break;
  *(ushort *)(param_1 + 1) = *(ushort *)(param_1 + 1) | 0x8000;
  sub_FFF76EA5(param_1 + 0x1f);
 }
 param_1[0x1f] = param_2;
 *(byte *)(param_1 + 1) = *(byte *)(param_1 + 1) | 8;
 return 0;
}

/* @@ 0xFFF77464 sub_FFF77464 | 21B | ghidra | callers(2): sub_FFF7254A, sub_FFF725A8 */
void sub_FFF77464(int param_1)
{
 ushort uVar1;
 uVar1 = *(ushort *)(param_1 + 4);
 *(ushort *)(param_1 + 4) = uVar1 & 0xf7ff;
 if ((uVar1 & 0x8000) == 0) {
  return;
 }
 *(ushort *)(param_1 + 4) = uVar1 & 0x77ff;
 sub_FFF76F15(param_1 + 0x7c);
 return;
}

/* @@ 0xFFF77479 sub_FFF77479 | 39B | ghidra | callers(3): sub_FFF738C0, sub_FFF74EB4, sub_FFF7563D */
void sub_FFF77479(int param_1,undefined4 param_2,undefined4 param_3)
{
 ushort uVar1;
 while (uVar1 = *(ushort *)(param_1 + 2), (uVar1 & 0x200) != 0) {
  *(ushort *)(param_1 + 2) = uVar1 | 0x4000;
  sub_FFF7741B(param_1);
  sub_FFF76EA5(param_1 + 2);
  sub_FFF773E7(param_1);
 }
 *(ushort *)(param_1 + 2) = uVar1 | 0x200;
 return;
}

/* @@ 0xFFF774A0 sub_FFF774A0 | 19B | ghidra | callers(3): sub_FFF738C0, sub_FFF74EB4, sub_FFF7563D */
void sub_FFF774A0(int param_1)
{
 ushort uVar1;
 uVar1 = *(ushort *)(param_1 + 2);
 *(ushort *)(param_1 + 2) = uVar1 & 0xfdff;
 if ((uVar1 & 0x4000) == 0) {
  return;
 }
 *(ushort *)(param_1 + 2) = uVar1 & 0xbdff;
 sub_FFF76F15(param_1 + 2);
 return;
}

/* @@ 0xFFF774B3 sub_FFF774B3 | 373B | ghidra | callers(2): sub_FFF77628, sub_FFF7762D | strings: GRP_FS: negative file ref dev:0x%x fid:0; GRP_FS: file not blocked dev:0x%x fid:0x; GRP_FS: file still busy dev:0x%x fid:0x%; GRP_FS: negative FS open dev:0x%x open:% */
int sub_FFF774B3(int param_1,uint param_2,undefined4 param_3)
{
 int *piVar1;
 int iVar2;
 undefined *puVar3;
 undefined4 uVar4;
 int iVar5;
 iVar2 = DAT_00002bec;
 iVar5 = *(int *)(param_1 + 8) + -1;
 *(int *)(param_1 + 8) = iVar5;
 if (iVar5 < 1) {
  piVar1 = *(int **)(param_1 + 0x34);
  if (iVar5 < 0) {
   sub_FFF7A5CA();
  }
  *(undefined4 *)(param_1 + 8) = 0;
  if ((param_2 & 2) == 0) {
   if ((*(ushort *)(param_1 + 2) & 1) != 0) {
    sub_FFF7A5CA();
   }
   sub_FFF773E7(param_1);
  }
  else if ((*(ushort *)(param_1 + 2) & 1) == 0) {
   sub_FFF7A5CA();
  }
  if ((param_2 & 1) == 0) {
   (**(code **)(piVar1[4] + 0x10))(param_1,1,param_3);
  }
  else {
   (**(code **)(piVar1[4] + 0x10))(param_1,0,param_3);
   *(undefined4 *)(param_1 + 0xc) = 0xffffffff;
   if (*(int *)(param_1 + 0x4c) != 0) {
    iVar5 = *(int *)(param_1 + 0x48);
    if (*(int *)(param_1 + 0x44) == 0) {
     uVar4 = 0;
    }
    else {
     *(int *)(*(int *)(param_1 + 0x44) + 0x48) = iVar5;
     uVar4 = *(undefined4 *)(param_1 + 0x44);
     iVar5 = *(int *)(param_1 + 0x48);
    }
    if (iVar5 == 0) {
     **(undefined4 **)(param_1 + 0x4c) = uVar4;
    }
    else {
     *(undefined4 *)(iVar5 + 0x44) = uVar4;
    }
    *(undefined4 *)(param_1 + 0x44) = 0;
    *(undefined4 *)(param_1 + 0x48) = 0;
    *(undefined4 *)(param_1 + 0x4c) = 0;
   }
   if (*(int *)(param_1 + 0x3c) == 0) {
    *(undefined4 *)(iVar2 + 0x18) = *(undefined4 *)(param_1 + 0x40);
   }
   else {
    *(undefined4 *)(*(int *)(param_1 + 0x3c) + 0x40) = *(undefined4 *)(param_1 + 0x40);
   }
   if (*(int *)(param_1 + 0x40) == 0) {
    *(undefined4 *)(iVar2 + 0x14) = *(undefined4 *)(param_1 + 0x3c);
   }
   else {
    *(undefined4 *)(*(int *)(param_1 + 0x40) + 0x3c) = *(undefined4 *)(param_1 + 0x3c);
   }
   *(undefined4 *)(param_1 + 0x40) = 0;
   *(undefined4 *)(param_1 + 0x3c) = 0;
   *(undefined4 *)(param_1 + 0x40) = *(undefined4 *)(iVar2 + 0x18);
   *(int *)(iVar2 + 0x18) = param_1;
   if (*(int *)(param_1 + 0x40) == 0) {
    *(int *)(iVar2 + 0x14) = param_1;
   }
   else {
    *(int *)(*(int *)(param_1 + 0x40) + 0x3c) = param_1;
   }
  }
  param_1 = sub_FFF7741B(param_1);
  if ((*(ushort *)(piVar1 + 1) & 0x20) != 0) {
   sub_FFF77CAA((undefined4 *)(iVar2 + 0x24),*piVar1,0);
   param_1 = (int)sub_FFF77CAA((undefined4 *)(iVar2 + 0x1c),*piVar1,0);
  }
  iVar5 = piVar1[3] + -1;
  piVar1[3] = iVar5;
  if (iVar5 < 1) {
   if (iVar5 < 0) {
    param_1 = sub_FFF7A5CA();
   }
   piVar1[3] = 0;
   if ((*(ushort *)(piVar1 + 1) & 0x40) != 0) {
    sub_FFF77CAA((undefined4 *)(iVar2 + 0x24),*piVar1,0);
    puVar3 = sub_FFF77CAA((undefined4 *)(iVar2 + 0x1c),*piVar1,0);
    return (int)puVar3;
   }
  }
 }
 else if ((param_2 & 2) != 0) {
  uVar4 = sub_FFF7741B(param_1);
  return uVar4;
 }
 return param_1;
}

/* @@ 0xFFF77628 sub_FFF77628 | 5B | ghidra | callers(25): sub_FFF5FEE6, sub_FFF60D5A, sub_FFF7254A, sub_FFF725A8, sub_FFF74196 */
undefined4 sub_FFF77628(int param_1,uint param_2)
{
 undefined4 uVar1;
 uVar1 = sub_FFF774B3(param_1,param_2,0);
 return uVar1;
}

/* @@ 0xFFF7762D sub_FFF7762D | 3B | ghidra | callers(1): sub_FFF77D12 */
undefined4 sub_FFF7762D(int param_1,uint param_2,undefined4 param_3)
{
 undefined4 uVar1;
 uVar1 = sub_FFF774B3(param_1,param_2,param_3);
 return uVar1;
}

/* @@ 0xFFF77630 sub_FFF77630 | 86B | ghidra | callers(1): sub_FFF7949F */
int sub_FFF77630(void)
{
 int iVar1;
 int iVar2;
 int iVar3;
 iVar3 = 0;
 for (iVar2 = *(int *)(DAT_00002bec + 0x14); iVar2 != 0; iVar2 = *(int *)(iVar2 + 0x3c)) {
  if (((-1 < *(int *)(iVar2 + 0xc)) && ((*(ushort *)(*(int *)(iVar2 + 0x34) + 4) & 1) == 0)) &&
   ((*(ushort *)(iVar2 + 2) & 0xe) != 0)) {
   sub_FFF773E7(iVar2);
   if (((*(ushort *)(iVar2 + 2) & 0xe) != 0) &&
    (iVar1 = (**(code **)(*(int *)(*(int *)(iVar2 + 0x34) + 0x10) + 0x10))(iVar2,2,0),
    iVar3 == 0)) {
    iVar3 = iVar1;
   }
   sub_FFF7741B(iVar2);
  }
 }
 return iVar3;
}

/* @@ 0xFFF77686 sub_FFF77686 | 173B | ghidra | callers(1): sub_FFF78653 */
undefined * sub_FFF77686(int param_1)
{
 int iVar1;
 int iVar2;
 int iVar3;
 undefined4 uVar4;
 int iVar5;
 int iVar6;
 iVar2 = DAT_00002bec;
 iVar1 = *(int *)(DAT_00002bec + 0x18);
 iVar6 = *(int *)(DAT_00002bec + 0x14);
 while( true ) {
  if (iVar6 == 0) {
   return (undefined *)0x0;
  }
  iVar3 = *(int *)(iVar6 + 0x3c);
  if (param_1 == *(int *)(iVar6 + 0xc)) {
   if (0 < *(int *)(iVar6 + 8)) {
    return &DAT_ffffb9f5;
   }
   sub_FFF773E7(iVar6);
   (**(code **)(*(int *)(*(int *)(iVar6 + 0x34) + 0x10) + 0x10))(iVar6,0);
   sub_FFF7741B(iVar6);
   iVar3 = *(int *)(iVar6 + 0x3c);
   *(undefined4 *)(iVar6 + 0xc) = 0xffffffff;
   if (*(int *)(iVar6 + 0x4c) != 0) {
    iVar5 = *(int *)(iVar6 + 0x48);
    if (*(int *)(iVar6 + 0x44) == 0) {
     uVar4 = 0;
    }
    else {
     *(int *)(*(int *)(iVar6 + 0x44) + 0x48) = iVar5;
     uVar4 = *(undefined4 *)(iVar6 + 0x44);
     iVar5 = *(int *)(iVar6 + 0x48);
    }
    if (iVar5 == 0) {
     **(undefined4 **)(iVar6 + 0x4c) = uVar4;
    }
    else {
     *(undefined4 *)(iVar5 + 0x44) = uVar4;
    }
    *(undefined4 *)(iVar6 + 0x44) = 0;
    *(undefined4 *)(iVar6 + 0x48) = 0;
   }
   *(undefined4 *)(iVar6 + 0x4c) = 0;
   if (*(int *)(iVar6 + 0x3c) == 0) {
    *(undefined4 *)(iVar2 + 0x18) = *(undefined4 *)(iVar6 + 0x40);
   }
   else {
    *(undefined4 *)(*(int *)(iVar6 + 0x3c) + 0x40) = *(undefined4 *)(iVar6 + 0x40);
   }
   if (*(int *)(iVar6 + 0x40) == 0) {
    *(undefined4 *)(iVar2 + 0x14) = *(undefined4 *)(iVar6 + 0x3c);
   }
   else {
    *(undefined4 *)(*(int *)(iVar6 + 0x40) + 0x3c) = *(undefined4 *)(iVar6 + 0x3c);
   }
   *(undefined4 *)(iVar6 + 0x40) = 0;
   *(undefined4 *)(iVar6 + 0x3c) = 0;
   *(undefined4 *)(iVar6 + 0x40) = *(undefined4 *)(iVar2 + 0x18);
   *(int *)(iVar2 + 0x18) = iVar6;
   if (*(int *)(iVar6 + 0x40) == 0) {
    *(int *)(iVar2 + 0x14) = iVar6;
   }
   else {
    *(int *)(*(int *)(iVar6 + 0x40) + 0x3c) = iVar6;
   }
  }
  if (iVar6 == iVar1) break;
  iVar6 = iVar3;
 }
 return (undefined *)0x0;
}

/* @@ 0xFFF77733 sub_FFF77733 | 343B | ghidra | callers(5): sub_FFF74196, sub_FFF7420A, sub_FFF74BA4, sub_FFF7572D, sub_FFF7742C */
undefined4 sub_FFF77733(int *param_1,uint param_2,int param_3,undefined4 *param_4)
{
 int iVar1;
 int *piVar2;
 ushort uVar3;
 int iVar4;
 int iVar5;
 int *piVar6;
 undefined4 local_24;
 iVar1 = DAT_00002bec;
 piVar6 = (int *)(*(int *)(DAT_00002bec + 0x40) + (param_2 & 0xf) * 4);
 iVar5 = *param_1;
 local_24 = 0;
 do {
  piVar2 = (int *)*piVar6;
  while( true ) {
   if (piVar2 == (int *)0x0) {
    local_24 = 0xffffffff;
    if (param_3 != 0) {
     for (piVar2 = *(int **)(iVar1 + 0x18);
       (piVar2 != (int *)0x0 && ((0 < piVar2[2] || ((*piVar2 & 1) != 0))));
       piVar2 = (int *)piVar2[0x10]) {
     }
     if (piVar2 != (int *)0x0) {
      if (-1 < piVar2[3]) {
       piVar2[2] = 1;
       sub_FFF773E7((int)piVar2);
       (**(code **)(*(int *)(piVar2[0xd] + 0x10) + 0x10))(piVar2,0);
       sub_FFF7741B((int)piVar2);
      }
      *(undefined2 *)((int)piVar2 + 2) = 0;
      piVar2[3] = iVar5;
      piVar2[4] = param_2;
      piVar2[2] = 0;
      piVar2[0xb] = 0;
      piVar2[10] = 0;
      piVar2[0xe] = 0;
      piVar2[0xc] = 0;
      piVar2[0xd] = (int)param_1;
      uVar3 = (ushort)*piVar2;
      goto LAB_fff777fd;
     }
    }
    *param_4 = 0;
    return 0xffffffff;
   }
   if ((iVar5 == piVar2[3]) && (piVar2[4] == param_2)) break;
   piVar2 = (int *)piVar2[0x11];
  }
  uVar3 = (ushort)*piVar2;
  if ((uVar3 & 1) == 0) {
   if (((*(ushort *)(param_1 + 1) & 0x800) == 0) || (piVar2[4] != param_1[0x1f])) {
LAB_fff777fd:
    *(ushort *)((int)piVar2 + 2) = uVar3 | 1;
    if (piVar2[0x13] != 0) {
     iVar5 = piVar2[0x12];
     if (piVar2[0x11] == 0) {
      iVar4 = 0;
     }
     else {
      *(int *)(piVar2[0x11] + 0x48) = iVar5;
      iVar4 = piVar2[0x11];
      iVar5 = piVar2[0x12];
     }
     if (iVar5 == 0) {
      *(int *)piVar2[0x13] = iVar4;
     }
     else {
      *(int *)(iVar5 + 0x44) = iVar4;
     }
     piVar2[0x11] = 0;
     piVar2[0x12] = 0;
    }
    piVar2[0x13] = (int)piVar6;
    piVar2[0x12] = 0;
    piVar2[0x11] = *piVar6;
    *piVar6 = (int)piVar2;
    if (piVar2[0x11] != 0) {
     *(int **)(piVar2[0x11] + 0x48) = piVar2;
    }
    if (piVar2[0xf] == 0) {
     *(int *)(iVar1 + 0x18) = piVar2[0x10];
    }
    else {
     *(int *)(piVar2[0xf] + 0x40) = piVar2[0x10];
    }
    if (piVar2[0x10] == 0) {
     *(int *)(iVar1 + 0x14) = piVar2[0xf];
    }
    else {
     *(int *)(piVar2[0x10] + 0x3c) = piVar2[0xf];
    }
    piVar2[0xf] = 0;
    piVar2[0x10] = 0;
    piVar2[0xf] = *(int *)(iVar1 + 0x14);
    *(int **)(iVar1 + 0x14) = piVar2;
    if (piVar2[0xf] == 0) {
     *(int **)(iVar1 + 0x18) = piVar2;
    }
    else {
     *(int **)(piVar2[0xf] + 0x40) = piVar2;
    }
    iVar5 = piVar2[2];
    piVar2[2] = iVar5 + 1;
    if (iVar5 == 0) {
     param_1[3] = param_1[3] + 1;
    }
    *param_4 = piVar2;
    return local_24;
   }
   *(ushort *)(param_1 + 1) = *(ushort *)(param_1 + 1) | 0x8000;
   piVar2 = param_1 + 0x1f;
  }
  else {
   *(ushort *)((int)piVar2 + 2) = uVar3 | 0x8000;
  }
  sub_FFF76EA5(piVar2);
 } while( true );
}

/* @@ 0xFFF7788A sub_FFF7788A | 81B | ghidra | callers(2): sub_FFF7254A, sub_FFF725A8 */
void sub_FFF7788A(int param_1,uint param_2)
{
 int *piVar1;
 undefined4 uVar2;
 int iVar3;
 piVar1 = (int *)(*(int *)(DAT_00002bec + 0x40) + (param_2 & 0xf) * 4);
 if (*(int *)(param_1 + 0x4c) != 0) {
  iVar3 = *(int *)(param_1 + 0x48);
  if (*(int *)(param_1 + 0x44) == 0) {
   uVar2 = 0;
  }
  else {
   *(int *)(*(int *)(param_1 + 0x44) + 0x48) = iVar3;
   uVar2 = *(undefined4 *)(param_1 + 0x44);
   iVar3 = *(int *)(param_1 + 0x48);
  }
  if (iVar3 == 0) {
   **(undefined4 **)(param_1 + 0x4c) = uVar2;
  }
  else {
   *(undefined4 *)(iVar3 + 0x44) = uVar2;
  }
  *(undefined4 *)(param_1 + 0x44) = 0;
  *(undefined4 *)(param_1 + 0x48) = 0;
 }
 *(uint *)(param_1 + 0x10) = param_2;
 *(int **)(param_1 + 0x4c) = piVar1;
 *(undefined4 *)(param_1 + 0x48) = 0;
 *(int *)(param_1 + 0x44) = *piVar1;
 *piVar1 = param_1;
 if (*(int *)(param_1 + 0x44) != 0) {
  *(int *)(*(int *)(param_1 + 0x44) + 0x48) = param_1;
 }
 return;
}

/* @@ 0xFFF778DB sub_FFF778DB | 73B | ghidra | callers(8): sub_FFF74EB4, sub_FFF7537F, sub_FFF77924, sub_FFF77A28, sub_FFF77B49 */
undefined * sub_FFF778DB(undefined4 *param_1,undefined4 param_2,undefined4 param_3,uint param_4)
{
 undefined *puVar1;
 if (((*(ushort *)(param_1 + 1) & 0x400) == 0) && ((param_4 & 0x10) == 0)) {
  return (undefined *)0x0;
 }
 puVar1 = &DAT_ffffb9ff;
 if (DAT_00002bf0 != (code *)0x0) {
  do {
   puVar1 = (undefined *)(*DAT_00002bf0)(*param_1,param_2,param_3,param_4);
   if (puVar1 != (undefined *)0x0) {
    return puVar1;
   }
   puVar1 = (undefined *)0x0;
  } while ((*(ushort *)(param_1 + 1) & 0x400) != 0);
 }
 return puVar1;
}

/* @@ 0xFFF77924 sub_FFF77924 | 260B | ghidra | callers(6): sub_FFF720B5, sub_FFF730B0, sub_FFF737F4, sub_FFF738C0, sub_FFF745AD */
undefined * sub_FFF77924(int *param_1,uint param_2,uint param_3,int param_4,int *param_5)
{
 int *piVar1;
 byte bVar2;
 uint uVar3;
 uint *puVar4;
 undefined *puVar5;
 undefined *puVar6;
 uint uVar7;
 int iVar8;
 puVar5 = sub_FFF7704D(param_1,param_2,param_3 | 4,param_4,param_5);
 if (puVar5 == (undefined *)0x0) {
LAB_fff77a22:
  return (undefined *)param_5[2];
 }
 if (puVar5 == &DAT_ffffb9f3) {
  piVar1 = (int *)*param_5;
  if ((*piVar1 >> 8 & 0xffU) == 0) {
   if ((param_3 & 1) == 0) {
    bVar2 = *(byte *)((int)param_1 + 0x46);
    uVar7 = param_1[0x13];
   }
   else {
    bVar2 = *(byte *)((int)param_1 + 0x45);
    uVar7 = param_1[0x12];
   }
   uVar3 = (uint)*(byte *)(param_1 + 0x11);
   uVar7 = (piVar1[4] << (bVar2 - uVar3 & 0x1f)) + (uVar7 >> (uVar3 & 0x1f));
   puVar5 = (undefined *)(((1 << (uVar3 & 0x1f)) + param_4) - 1U >> (uVar3 & 0x1f));
   if ((param_1[0xf] == 0) || (uVar7 < (uint)param_1[0xf])) {
    iVar8 = uVar7 + param_1[0x10];
    puVar6 = sub_FFF778DB(param_1,iVar8,puVar5,1);
    puVar4 = DAT_00002bec;
    while (DAT_00002bec = puVar4, puVar6 == (undefined *)0x0) {
     sub_FFF7A54B(*puVar4);
     puVar6 = sub_FFF79DAF(param_1[0xe],*piVar1,iVar8,(byte *)piVar1[6],puVar5);
     sub_FFF7A535(*puVar4);
     if (puVar6 == puVar5) {
      *(byte *)(piVar1 + 2) = *(byte *)(piVar1 + 2) & 0xfe;
      goto LAB_fff77a22;
     }
     puVar6 = sub_FFF778DB(param_1,iVar8,puVar5,0x11);
     puVar4 = DAT_00002bec;
    }
    puVar5 = &DAT_ffffb9ff;
   }
   else {
    puVar5 = (undefined *)0x0;
   }
  }
  else {
   puVar5 = &DAT_ffffb9fa;
  }
  *(byte *)(piVar1 + 2) = *(byte *)(piVar1 + 2) & 0xfe;
  *piVar1 = -1;
  sub_FFF772ED(param_5);
  param_5[2] = 0;
 }
 return puVar5;
}

