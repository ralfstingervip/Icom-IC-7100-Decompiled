/* @@ 0xFFF730B0 sub_FFF730B0 | 982B | ghidra | callers(0):  */
undefined * sub_FFF730B0(int *param_1,uint param_2)
{
 undefined1 *puVar1;
 undefined *puVar2;
 uint uVar3;
 int *piVar4;
 undefined1 *puVar5;
 uint uVar6;
 short *psVar7;
 int iVar8;
 uint uVar9;
 int iVar10;
 undefined1 auStack_128 [11];
 byte local_11d;
 byte local_119;
 ushort local_118;
 ushort local_116;
 ushort local_114;
 ushort local_10e;
 ushort local_10c;
 int local_108;
 uint local_104;
 int local_f6;
 undefined1 auStack_f2 [20];
 short local_de;
 byte local_d9;
 undefined *local_d8;
 undefined *local_d4;
 undefined4 local_d0;
 undefined4 local_cc;
 undefined *local_c8;
 int local_b8;
 uint local_b4;
 uint local_b0;
 uint local_ac;
 int local_a8;
 int local_a4;
 int local_a0;
 undefined *local_9c;
 uint local_98;
 int local_94;
 uint local_90;
 int local_40;
 int local_3c;
 undefined *local_38;
 int local_30;
 int local_2c;
 undefined *local_28;
 undefined *local_24;
 int local_20;
 if (DAT_00002bd4 == 0) {
  sub_FFF71DA8();
 }
 if ((DAT_00002bd8 == 0) && (iVar8 = sub_FFF71E16(), iVar8 < 0)) {
  return &DAT_ffffb9fc;
 }
 sub_FFF77CE9(*param_1,2);
 puVar1 = auStack_128;
 for (iVar8 = 0xe8; iVar8 != 0; iVar8 = iVar8 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 if ((param_2 & 1) != 0) {
  local_d9 = local_d9 | 1;
 }
 if ((param_2 & 0x10) != 0) {
  local_d9 = local_d9 | 2;
 }
 local_ac = 9;
 local_9c = &DAT_00000200;
 *(undefined1 *)((int)param_1 + 0x45) = 9;
 param_1[0x12] = 0;
 local_40 = 0;
 puVar2 = sub_FFF77924(param_1,0,1,0x200,&local_40);
 if ((int)puVar2 < 0x200) {
  if (-1 < (int)puVar2) {
   puVar2 = &DAT_ffffb9fd;
  }
  goto LAB_fff7346a;
 }
 puVar2 = sub_FFF71EE5(local_3c,(short *)&LAB_fff96ed0,(int)auStack_128);
 iVar8 = local_108;
 if (-1 < (int)puVar2) {
  if (local_108 == 0) {
   sub_FFF71E82(local_3c,(short *)&DAT_fff96f5a,(int)auStack_128);
  }
  if ((local_de == -0x55ab) && (uVar3 = sub_FFF71F55((uint)local_119), -1 < (int)uVar3)) {
   local_90 = sub_FFF71F55((uint)local_118);
   if ((0 < (int)local_90) &&
    (((((int)local_90 < 10 && ((int)local_90 < 0xd)) && (local_11d != 0)) && (local_108 != 0)))
    ) {
    local_b4 = uVar3 + local_90;
    local_a4 = 1 << (local_b4 & 0x1f);
    uVar6 = ((uint)local_114 * 0x20 + (uint)local_118) - 1 >> (local_90 & 0x1f);
    iVar10 = (uint)local_116 + (uint)local_11d * local_108;
    if (uVar6 + iVar10 < local_104) {
     local_d8 = (undefined *)((local_104 - (iVar10 + uVar6) >> (uVar3 & 0x1f)) + 2);
     local_94 = (uint)local_116 << (local_90 & 0x1f);
     param_1[0x14] = -1;
     local_d4 = (undefined *)0xffffffff;
     uVar9 = local_108 << (local_90 & 0x1f);
     if (local_d8 < (undefined *)0xff7) {
      puVar2 = (undefined *)(uVar9 * 3 >> 1);
      local_b8 = 1;
      *(undefined2 *)((int)param_1 + 0x76) = 0xc;
      local_d0 = 0xfff;
      local_cc = 0xff8;
      local_c8 = (undefined *)0xff7;
     }
     else if ((local_d8 < &DAT_00000ff7) || (&DAT_0000fff7 <= local_d8)) {
      local_b8 = 3;
      *(undefined2 *)((int)param_1 + 0x76) = 0x20;
      local_d0 = 0xfffffff;
      local_cc = 0xffffff8;
      local_c8 = (undefined *)0xffffff7;
      puVar2 = (undefined *)(uVar9 >> 2);
     }
     else {
      local_b8 = 2;
      *(undefined2 *)((int)param_1 + 0x76) = 0x10;
      local_d0 = 0xffff;
      local_cc = 0xfff8;
      local_c8 = &DAT_0000fff7;
      puVar2 = (undefined *)(uVar9 >> 1);
     }
     if ((iVar8 != 0) || (local_b8 == 3)) {
      if (puVar2 < local_d8) {
       local_d8 = puVar2;
      }
      if ((int)(uint)*(byte *)(param_1 + 0x11) <= (int)local_90) {
       param_1[0x16] = (int)(local_d8 + -2);
       iVar8 = 0;
       param_1[0x17] = (int)(local_d8 + -2);
       for (; ((local_b0 = iVar8 + local_90, iVar8 < (int)uVar3 && ((int)local_b0 < 0xc)) &&
          ((uVar6 & 1) == 0)); uVar6 = (int)uVar6 >> 1) {
        iVar8 = iVar8 + 1;
       }
       local_a0 = 1 << (local_b0 & 0x1f);
       local_a8 = local_b4 - local_b0;
       *(char *)((int)param_1 + 0x46) = (char)local_b0;
       param_1[0x13] = iVar10 << (local_90 & 0x1f);
       *(char *)((int)param_1 + 0x47) = (char)local_b4;
       puVar2 = (undefined *)param_1[0x13];
       if (puVar2 < local_9c) {
        *(undefined **)(local_40 + 0x14) = puVar2;
        local_38 = puVar2;
       }
       psVar7 = (short *)&DAT_fff96f30;
       if (local_b8 == 3) {
        psVar7 = (short *)&LAB_fff96f60;
       }
       local_98 = uVar6;
       puVar2 = sub_FFF71EE5(local_3c,psVar7,(int)auStack_128);
       if (-1 < (int)puVar2) {
        piVar4 = param_1 + 0x19;
        puVar1 = auStack_f2;
        for (iVar8 = 0xb; iVar8 != 0; iVar8 = iVar8 + -1) {
         *(undefined1 *)piVar4 = *puVar1;
         piVar4 = (int *)((int)piVar4 + 1);
         puVar1 = puVar1 + 1;
        }
        *(undefined1 *)((int)param_1 + 0x6f) = 0;
        *(undefined2 *)(param_1 + 0x1d) = 0xb;
        param_1[0x18] = local_f6;
        param_1[0x1e] = (int)auStack_128;
        if (local_b8 == 3) {
         if ((local_10e & 0x80) != 0) {
          local_94 = local_94 + ((local_10e & 0xf) * local_108 << (local_90 & 0x1f));
         }
         uVar3 = (uint)local_10c << (local_90 & 0x1f);
         puVar2 = sub_FFF720B5(param_1,uVar3 >> (local_ac & 0x1f),1,&local_40);
         if (puVar2 != (undefined *)0x0) goto LAB_fff7346a;
         uVar3 = uVar3 & (uint)(local_9c + -1);
         if (local_38 < (undefined *)(uVar3 + 0x200)) goto LAB_fff73466;
         puVar2 = sub_FFF71EE5(local_3c + uVar3,(short *)&DAT_fff96fae,(int)&local_30);
         if (((puVar2 == (undefined *)0x0) && (local_30 == 0x41615252)) &&
          ((local_2c == 0x61417272 && (local_20 == -0x55ab0000)))) {
          if (local_28 <= local_d8 + -2) {
           param_1[0x14] = (int)local_28;
          }
          if ((local_24 < local_d8) && ((undefined *)0x1 < local_24)) {
           local_d4 = local_24;
          }
         }
        }
        if ((param_2 & 1) == 0) {
         *(byte *)(local_40 + 8) = *(byte *)(local_40 + 8) | 4;
         puVar2 = sub_FFF77A28(&local_40);
         if (puVar2 != local_38) {
          local_d9 = local_d9 | 1;
          *(byte *)((int)param_1 + 5) = *(byte *)((int)param_1 + 5) | 1;
          param_2 = param_2 | 1;
         }
        }
        if (local_b8 != 1) {
         if ((param_2 & 0xb) == 0) {
          puVar2 = sub_FFF723E2(param_1,&local_40,1);
          if (puVar2 != (undefined *)0x0) goto LAB_fff7346a;
         }
         else if ((param_2 & 2) != 0) {
          param_1[0x14] = -1;
          local_d4 = (undefined *)0xffffffff;
         }
        }
        if (local_40 != 0) {
         sub_FFF772ED(&local_40);
        }
        puVar2 = sub_FFF72823(param_1);
        puVar1 = auStack_128;
        if (puVar2 == (undefined *)0x0) {
         puVar5 = &DAT_00012f93;
         param_1[0x15] = param_1[0x14];
         param_1[0x1e] = (int)&DAT_00012f93;
         for (iVar8 = 0xe8; iVar8 != 0; iVar8 = iVar8 + -1) {
          *puVar5 = *puVar1;
          puVar5 = puVar5 + 1;
          puVar1 = puVar1 + 1;
         }
         *(byte *)((int)param_1 + 5) = *(byte *)((int)param_1 + 5) | 2;
         return (undefined *)0x0;
        }
        goto LAB_fff7346a;
       }
      }
     }
    }
   }
  }
 }
LAB_fff73466:
 puVar2 = &DAT_ffffb9fd;
LAB_fff7346a:
 sub_FFF772ED(&local_40);
 sub_FFF77CE9(*param_1,2);
 return puVar2;
}

/* @@ 0xFFF73486 sub_FFF73486 | 217B | ghidra | callers(0):  */
undefined * sub_FFF73486(int *param_1,uint param_2,undefined4 param_3)
{
 int iVar1;
 uint uVar2;
 undefined *puVar3;
 int local_38;
 int local_34;
 uint local_30;
 undefined4 local_28;
 undefined4 local_24;
 int local_20;
 undefined4 local_1c;
 undefined4 local_18;
 iVar1 = param_1[0x1e];
 puVar3 = (undefined *)0x0;
 if (((param_2 & 0x8000) != 0) || ((*(ushort *)(param_1 + 1) & 1) != 0)) goto LAB_fff73550;
 local_38 = 0;
 if (*(int *)(iVar1 + 0x70) == 3) {
  local_28 = 0x41615252;
  local_24 = 0x61417272;
  local_18 = 0xaa550000;
  local_20 = param_1[0x14];
  local_1c = *(undefined4 *)(iVar1 + 0x54);
  uVar2 = (uint)*(ushort *)(iVar1 + 0x1c) << (*(uint *)(iVar1 + 0x98) & 0x1f);
  puVar3 = sub_FFF720B5(param_1,uVar2 >> (*(uint *)(iVar1 + 0x7c) & 0x1f),1,&local_38);
  uVar2 = uVar2 & *(int *)(iVar1 + 0x8c) - 1U;
  if (puVar3 != (undefined *)0x0) goto LAB_fff7351f;
  if (uVar2 + 0x200 <= local_30) {
   sub_FFF77385(&local_38);
   sub_FFF71F09(local_34 + uVar2,(short *)&DAT_fff96fae,(int)&local_28);
   sub_FFF773A0(&local_38,0x420);
   goto LAB_fff7351f;
  }
  puVar3 = &DAT_ffffb9fd;
 }
 else {
LAB_fff7351f:
  if (((puVar3 == (undefined *)0x0) && ((*(ushort *)(param_1 + 1) & 8) == 0)) &&
   (*(int *)(iVar1 + 0x70) != 1)) {
   puVar3 = sub_FFF723E2(param_1,&local_38,2);
  }
 }
 if (local_38 != 0) {
  sub_FFF772ED(&local_38);
 }
 if ((puVar3 != (undefined *)0x0) && ((param_2 & 1) == 0)) {
  return puVar3;
 }
LAB_fff73550:
 sub_FFF7A897();
 param_1[0x1e] = 0;
 return (undefined *)0x0;
}

/* @@ 0xFFF7355F sub_FFF7355F | 226B | ghidra | callers(1): sub_FFF736DD */
undefined * sub_FFF7355F(int param_1,uint param_2,int param_3,uint param_4,uint *param_5)
{
 int *piVar1;
 int iVar2;
 undefined *puVar3;
 uint uVar4;
 undefined *puVar5;
 uint uVar6;
 undefined *local_34;
 undefined4 *local_30 [4];
 piVar1 = *(int **)(param_1 + 0x34);
 iVar2 = piVar1[0x1e];
 local_34 = (undefined *)0x0;
 if ((*(uint *)(param_1 + 0x10) & 0x80000000) != 0) {
  *param_5 = 0xffffffff;
  return (undefined *)0x0;
 }
 if ((param_4 & 2) == 0) {
  uVar4 = *(int *)(param_1 + 0x14) >> (*(uint *)(iVar2 + 0x78) & 0x1f);
 }
 else {
  uVar4 = (*(int *)(iVar2 + 0x84) + *(int *)(param_1 + 0x14)) - 1U >>
      (*(uint *)(iVar2 + 0x74) & 0x1f);
  if (uVar4 == 0) {
   uVar4 = 1;
  }
  uVar4 = uVar4 << (*(uint *)(iVar2 + 0x80) & 0x1f);
 }
 uVar6 = param_2 + (param_3 >> (*(uint *)(iVar2 + 0x78) & 0x1f));
 if (uVar4 < uVar6) {
  uVar6 = uVar4;
 }
 puVar5 = (undefined *)0x0;
 do {
  if (uVar6 <= param_2) {
   return puVar5;
  }
  if ((puVar5 == (undefined *)0x0) ||
   (((1 << (*(uint *)(iVar2 + 0x80) & 0x1f)) - 1U & param_2) == 0)) {
   puVar3 = sub_FFF72771(param_1,param_2,(uint *)&local_34);
   if ((int)puVar3 < 0) {
    if ((int)puVar5 < 1) {
     return puVar3;
    }
    return puVar5;
   }
   if (puVar5 == (undefined *)0x0) {
    *param_5 = (uint)local_34;
   }
   else if (puVar5 + *param_5 != local_34) {
    return puVar5;
   }
  }
  else {
   local_34 = local_34 + 1;
  }
  puVar3 = sub_FFF7704D(piVar1,(uint)local_34,2,*(int *)(iVar2 + 0x88),local_30);
  if (puVar3 == (undefined *)0x0) {
   if ((param_4 & 2) == 0) {
    sub_FFF772ED((int *)local_30);
    return puVar5;
   }
   *local_30[0] = 0xffffffff;
   sub_FFF772ED((int *)local_30);
  }
  param_2 = param_2 + 1;
  puVar5 = puVar5 + 1;
 } while( true );
}

/* @@ 0xFFF73641 sub_FFF73641 | 156B | ghidra | callers(1): sub_FFF736DD */
undefined * sub_FFF73641(int param_1,undefined *param_2,int param_3,uint *param_4)
{
 int *piVar1;
 int iVar2;
 undefined *puVar3;
 undefined *puVar4;
 uint uVar5;
 undefined *puVar6;
 uint uVar7;
 uint local_30;
 undefined4 *local_2c [4];
 piVar1 = *(int **)(param_1 + 0x34);
 iVar2 = piVar1[0x1e];
 uVar5 = *(uint *)(iVar2 + 0x80);
 uVar7 = (uint)param_2 >> (uVar5 & 0x1f);
 puVar6 = param_2 + (param_3 >> (*(uint *)(iVar2 + 0x78) & 0x1f));
 puVar3 = sub_FFF72CBC(piVar1,param_1,uVar7,
            ((uint)(puVar6 + (1 << (uVar5 & 0x1f)) + -1) >> (uVar5 & 0x1f)) - uVar7,
            &local_30);
 if ((int)puVar3 < 0) {
  return puVar3;
 }
 puVar3 = (undefined *)((int)puVar3 << (*(uint *)(iVar2 + 0x80) & 0x1f));
 puVar4 = param_2 + (int)puVar3;
 uVar5 = (local_30 - 2 << (*(uint *)(iVar2 + 0x80) & 0x1f)) + *(int *)(iVar2 + 0x90);
 if (puVar6 <= puVar4) {
  puVar3 = puVar6 + -(int)param_2;
  puVar4 = puVar6;
 }
 *param_4 = uVar5;
 for (; param_2 < puVar4; param_2 = param_2 + 1) {
  puVar6 = sub_FFF7704D(piVar1,uVar5,2,*(int *)(iVar2 + 0x88),local_2c);
  if (puVar6 == (undefined *)0x0) {
   *local_2c[0] = 0xffffffff;
   sub_FFF772ED((int *)local_2c);
  }
  uVar5 = uVar5 + 1;
 }
 return puVar3;
}

/* @@ 0xFFF736DD sub_FFF736DD | 279B | ghidra | callers(2): sub_FFF737F4, sub_FFF738C0 */
undefined * sub_FFF736DD(int param_1,undefined *param_2,undefined4 param_3,int param_4,uint param_5)
{
 int iVar1;
 int iVar2;
 int *piVar3;
 undefined *puVar4;
 undefined *puVar5;
 int iVar6;
 uint uVar7;
 uint uVar8;
 undefined *puVar9;
 uint uVar10;
 uint local_28;
 uint local_24;
 piVar3 = *(int **)(param_1 + 0x34);
 iVar1 = piVar3[0x1e];
 uVar10 = (*(int *)(iVar1 + 0x84) + *(int *)(param_1 + 0x14)) - 1U >>
     (*(uint *)(iVar1 + 0x74) & 0x1f);
 local_24 = (uint)param_2 >> (*(uint *)(iVar1 + 0x80) & 0x1f);
 if (local_24 < uVar10) {
  puVar4 = sub_FFF7355F(param_1,(uint)param_2,param_4,param_5,&local_28);
 }
 else {
  puVar4 = sub_FFF73641(param_1,param_2,param_4,&local_28);
 }
 if ((int)puVar4 < 1) {
  return puVar4;
 }
 puVar9 = (undefined *)((int)puVar4 << (*(int *)(iVar1 + 0x78) - *(int *)(iVar1 + 0x98) & 0x1fU));
 puVar5 = sub_FFF77B49(piVar3,local_28,param_3,puVar9,param_5,2);
 if ((param_5 & 2) != 0) {
  sub_FFF7A5B1((int *)(param_1 + 0x1c));
  *(undefined4 *)(param_1 + 0x20) = *(undefined4 *)(param_1 + 0x1c);
  *(ushort *)(param_1 + 2) = *(ushort *)(param_1 + 2) | 0xe;
  iVar6 = 0;
  if (0 < (int)puVar5) {
   iVar6 = (int)puVar5 << (*(uint *)(iVar1 + 0x98) & 0x1f);
  }
  iVar2 = *(int *)(param_1 + 0x14);
  iVar6 = ((int)param_2 << (*(uint *)(iVar1 + 0x78) & 0x1f)) + iVar6;
  *(uint *)(param_1 + 0x14) = (uint)(iVar2 < iVar6) * iVar6 + (uint)(iVar2 >= iVar6) * iVar2;
  if ((uVar10 <= local_24) && (puVar5 != puVar9)) {
   uVar10 = *(uint *)(iVar1 + 0x80);
   uVar8 = (uint)(param_2 + (int)puVar4 + (1 << (uVar10 & 0x1f)) + -1) >> (uVar10 & 0x1f);
   uVar7 = (*(int *)(iVar1 + 0x84) + iVar6) - 1U >> (*(uint *)(iVar1 + 0x74) & 0x1f);
   if ((uVar7 < uVar8) &&
    (sub_FFF7302B(param_1,(local_28 - *(int *)(iVar1 + 0x90) >> (uVar10 & 0x1f)) +
               (uVar7 - local_24) + 2,uVar8 - uVar7,uVar7), uVar7 == 0)) {
    sub_FFF725A8(param_1);
   }
  }
 }
 if (-1 < (int)puVar5) {
  puVar5 = (undefined *)((int)puVar5 << (*(uint *)(iVar1 + 0x98) & 0x1f));
 }
 return puVar5;
}

/* @@ 0xFFF737F4 sub_FFF737F4 | 204B | ghidra | callers(0):  */
undefined *
sub_FFF737F4(char *param_1,undefined *param_2,int param_3,undefined1 *param_4,int param_5,
      uint param_6)
{
 int *piVar1;
 uint uVar2;
 undefined *puVar3;
 int iVar4;
 uint uVar5;
 uint local_34;
 int iStack_30;
 int local_2c;
 piVar1 = *(int **)(param_1 + 0x34);
 iVar4 = piVar1[0x1e];
 sub_FFF77EE7((int)param_1);
 if (param_5 < 1) {
  return (undefined *)0x0;
 }
 uVar2 = *(uint *)(iVar4 + 0x88);
 uVar5 = uVar2;
 if (*param_1 == '\x01') {
  puVar3 = (undefined *)((int)*(uint *)(param_1 + 0x14) >> (*(uint *)(iVar4 + 0x78) & 0x1f));
  if (puVar3 < param_2) {
   return (undefined *)0x0;
  }
  if ((puVar3 == param_2) &&
   (uVar5 = uVar2 - 1 & *(uint *)(param_1 + 0x14), (int)uVar5 <= param_3)) {
   return (undefined *)0x0;
  }
 }
 if (((((param_6 & 0x2000) == 0) || (param_3 != 0)) || (uVar5 != uVar2)) ||
  ((param_5 < (int)uVar5 ||
   (puVar3 = sub_FFF736DD((int)param_1,param_2,param_4,param_5,1), puVar3 == (undefined *)0x0))))
 {
  puVar3 = sub_FFF72771((int)param_1,(uint)param_2,&local_34);
  if ((int)puVar3 < 0) {
   return puVar3;
  }
  if (local_34 == 0xffffffff) {
   return (undefined *)0x0;
  }
  puVar3 = sub_FFF77924(piVar1,local_34,2,*(int *)(iVar4 + 0x88),&iStack_30);
  if (-1 < (int)puVar3) {
   iVar4 = (((int)uVar5 < (int)puVar3) * uVar5 + (uint)((int)uVar5 >= (int)puVar3) * (int)puVar3)
       - param_3;
   if (iVar4 < 1) {
    puVar3 = (undefined *)0x0;
   }
   else {
    puVar3 = (undefined *)
        sub_FFF7A57D(param_4,(undefined1 *)(local_2c + param_3),
               (uint)(iVar4 < param_5) * iVar4 + (uint)(iVar4 >= param_5) * param_5);
   }
   sub_FFF772ED(&iStack_30);
  }
 }
 return puVar3;
}

/* @@ 0xFFF738C0 sub_FFF738C0 | 566B | ghidra | callers(0):  */
undefined *
sub_FFF738C0(char *param_1,undefined *param_2,undefined *param_3,undefined1 *param_4,
      undefined *param_5,uint param_6)
{
 int iVar1;
 uint uVar2;
 undefined *puVar3;
 undefined *puVar4;
 undefined1 *puVar5;
 int iVar6;
 undefined *puVar7;
 undefined *puVar8;
 undefined *puVar9;
 uint local_44;
 uint local_40 [3];
 undefined *local_34;
 undefined1 *local_2c;
 int *local_28;
 int local_24;
 local_28 = *(int **)(param_1 + 0x34);
 puVar7 = (undefined *)0x0;
 iVar1 = local_28[0x1e];
 local_40[0] = 0;
 if ((*param_1 == '\x02') || ((*(ushort *)(local_28 + 1) & 1) != 0)) {
  return &DAT_ffffb9f9;
 }
 if ((int)param_5 < 1) {
  return (undefined *)0x0;
 }
 local_2c = param_4;
 sub_FFF77479((int)param_1,param_2,param_3);
 sub_FFF77EE7((int)param_1);
 uVar2 = *(uint *)(param_1 + 0x14);
 local_24 = *(int *)(iVar1 + 0x88);
 puVar8 = (undefined *)((int)uVar2 >> (*(uint *)(iVar1 + 0x78) & 0x1f));
 puVar9 = (undefined *)(local_24 - 1U & uVar2);
 if ((puVar8 < param_2) || ((puVar8 == param_2 && (puVar9 < param_3)))) {
  puVar4 = &UNK_ffffb9f0;
  goto LAB_fff73ae3;
 }
 if ((((param_6 & 0x2000) == 0) || (param_3 != (undefined *)0x0)) || ((int)param_5 < local_24)) {
  if (((param_2 < puVar8) || ((*(int *)(iVar1 + 0x84) - 1U & uVar2) != 0)) ||
   (((*(uint *)(param_1 + 0x10) & 0x80000000) == 0 && (puVar8 == (undefined *)0x0)))) {
   puVar3 = sub_FFF72771((int)param_1,(uint)param_2,&local_44);
   if ((int)puVar3 < 0) goto LAB_fff73adc;
   if (local_44 == 0xffffffff) {
    puVar4 = &DAT_ffffb9fd;
    goto LAB_fff73ae3;
   }
  }
  else {
   puVar4 = sub_FFF72CBC(local_28,(int)param_1,(uint)puVar8 >> (*(uint *)(iVar1 + 0x80) & 0x1f),1
              ,local_40);
   sub_FFF7A5B1((int *)(param_1 + 0x1c));
   *(undefined4 *)(param_1 + 0x20) = *(undefined4 *)(param_1 + 0x1c);
   *(ushort *)(param_1 + 2) = *(ushort *)(param_1 + 2) | 6;
   if ((int)puVar4 < 0) goto LAB_fff73ae3;
   local_44 = *(int *)(iVar1 + 0x90) + (local_40[0] - 2 << (*(uint *)(iVar1 + 0x80) & 0x1f));
  }
  local_40[1] = 0;
  if ((param_3 == (undefined *)0x0) &&
   ((local_24 <= (int)param_5 || ((puVar8 <= param_2 && (puVar9 <= param_5)))))) {
   puVar4 = sub_FFF7704D(local_28,local_44,6,*(int *)(iVar1 + 0x88),local_40 + 1);
   if ((puVar4 == (undefined *)0x0) || (puVar4 == &DAT_ffffb9f3)) {
    puVar4 = local_34;
    puVar7 = local_34;
LAB_fff73a1d:
    iVar6 = ((uint)(local_24 < (int)puVar4) * local_24 +
        (uint)(local_24 >= (int)puVar4) * (int)puVar4) - (int)param_3;
    if (iVar6 < 1) {
     puVar4 = (undefined *)0x0;
    }
    else {
     sub_FFF77385((int *)(local_40 + 1));
     puVar4 = (undefined *)
         sub_FFF7A572(param_3 + local_40[2],local_2c,
                (uint)(iVar6 < (int)param_5) * iVar6 +
                (uint)(iVar6 >= (int)param_5) * (int)param_5);
     if ((-1 < (int)puVar4) && ((int)puVar4 < (int)puVar7)) {
      puVar5 = puVar4 + local_40[2];
      for (iVar6 = (int)puVar7 - (int)puVar4; iVar6 != 0; iVar6 = iVar6 + -1) {
       *puVar5 = 0;
       puVar5 = puVar5 + 1;
      }
     }
     sub_FFF773A0((int *)(local_40 + 1),0x400);
     sub_FFF7A5B1((int *)(param_1 + 0x1c));
     *(undefined4 *)(param_1 + 0x20) = *(undefined4 *)(param_1 + 0x1c);
     *(ushort *)(param_1 + 2) = *(ushort *)(param_1 + 2) | 0xe;
     if ((int)puVar4 < 0) goto LAB_fff73aa3;
     if ((puVar8 == param_2) && (puVar9 < param_3 + (int)puVar4)) {
      *(undefined **)(param_1 + 0x14) =
        param_3 + (int)puVar4 + ((int)puVar8 << (*(byte *)((int)local_28 + 0x46) & 0x1f));
     }
    }
    sub_FFF7736E(local_40 + 1,0);
    puVar3 = sub_FFF72066((int *)(local_40 + 1));
    if (-1 < (int)puVar3) goto LAB_fff73ae3;
    goto LAB_fff73adc;
   }
  }
  else {
   puVar4 = sub_FFF77924(local_28,local_44,2,*(int *)(iVar1 + 0x88),(int *)(local_40 + 1));
   if (-1 < (int)puVar4) goto LAB_fff73a1d;
  }
LAB_fff73aa3:
  if (((puVar8 == param_2) && ((*(uint *)(param_1 + 0x14) & *(int *)(iVar1 + 0x84) - 1U) == 0)) &&
   (sub_FFF7302B((int)param_1,local_40[0],1,(uint)puVar8 >> (*(uint *)(iVar1 + 0x80) & 0x1f)),
   puVar8 == (undefined *)0x0)) {
   sub_FFF725A8((int)param_1);
  }
  sub_FFF7736E(local_40 + 1,1);
  sub_FFF72066((int *)(local_40 + 1));
 }
 else {
  puVar3 = sub_FFF736DD((int)param_1,param_2,local_2c,(int)param_5,2);
LAB_fff73adc:
  puVar4 = puVar3;
 }
LAB_fff73ae3:
 sub_FFF774A0((int)param_1);
 return puVar4;
}

/* @@ 0xFFF73AF6 sub_FFF73AF6 | 106B | ghidra | callers(2): sub_FFF73B60, sub_FFF73C46 */
int sub_FFF73AF6(byte *param_1,byte *param_2,byte *param_3,int param_4)
{
 byte bVar1;
 uint uVar2;
 int iVar3;
 int iVar4;
 iVar3 = sub_FFF7A5BE(param_1);
 if (iVar3 == 1) {
  bVar1 = *param_1;
  uVar2 = (uint)bVar1;
  if ((0x60 < uVar2) && (uVar2 < 0x7b)) {
   *param_2 = bVar1 - 0x20;
   *(byte *)(param_4 + 3) = *(byte *)(param_4 + 3) | 1;
   return 1;
  }
  if ((0x7f < uVar2) || (((&DAT_00012bd7)[uVar2] & 1) != 0)) {
   *param_2 = bVar1;
   return 1;
  }
  *param_2 = 0x5f;
 }
 else {
  if (iVar3 < 2) {
   return iVar3;
  }
  if (param_2 + iVar3 <= param_3) {
   for (iVar4 = iVar3; iVar4 != 0; iVar4 = iVar4 + -1) {
    *param_2 = *param_1;
    param_2 = param_2 + 1;
    param_1 = param_1 + 1;
   }
   return iVar3;
  }
  for (iVar4 = (int)param_3 - (int)param_2; iVar4 != 0; iVar4 = iVar4 + -1) {
   *param_2 = 0x5f;
   param_2 = param_2 + 1;
  }
 }
 *(byte *)(param_4 + 3) = *(byte *)(param_4 + 3) | 2;
 return iVar3;
}

/* @@ 0xFFF73B60 sub_FFF73B60 | 230B | ghidra | callers(1): sub_FFF7420A */
uint sub_FFF73B60(byte *param_1,byte *param_2)
{
 int iVar1;
 byte bVar2;
 byte *pbVar3;
 byte *pbVar4;
 byte *pbVar5;
 byte *pbVar6;
 uint local_18;
 local_18 = 0;
 bVar2 = *param_1;
 if (bVar2 == 0x2e) {
  if ((param_1[1] == 0) || ((param_1[1] == 0x2e && (param_1[2] == 0)))) {
   pbVar5 = param_2 + 1;
   *param_2 = 0x2e;
   if (param_1[1] != 0) {
    *pbVar5 = 0x2e;
    pbVar5 = param_2 + 2;
   }
   *pbVar5 = 0;
   return 0;
  }
 }
 else {
  for (pbVar5 = param_2; ((bVar2 != 0 && (bVar2 != 0x2e)) && (pbVar5 < param_2 + 8));
    pbVar5 = pbVar5 + iVar1) {
   if (bVar2 == 0x20) goto LAB_fff73c36;
   iVar1 = sub_FFF73AF6(param_1,pbVar5,param_2 + 8,(int)&local_18);
   param_1 = param_1 + iVar1;
   bVar2 = *param_1;
  }
  if (((local_18 & 2) == 0) && ((bVar2 == 0x2e || (bVar2 == 0)))) {
   pbVar6 = param_1;
   pbVar4 = param_1;
   while (bVar2 != 0) {
    if (bVar2 == 0x2e) {
     pbVar3 = pbVar6 + 1;
     pbVar4 = pbVar6;
    }
    else {
     iVar1 = sub_FFF7A5BE(pbVar6);
     pbVar3 = pbVar6 + iVar1;
    }
    pbVar6 = pbVar3;
    bVar2 = *pbVar3;
   }
   if (pbVar4 == param_1) {
    if (*pbVar4 == 0x2e) {
     *pbVar5 = 0x2e;
     pbVar6 = pbVar5 + 4;
     pbVar4 = pbVar4 + 1;
     for (pbVar5 = pbVar5 + 1; (bVar2 = *pbVar4, bVar2 != 0 && (pbVar5 < pbVar6));
       pbVar5 = pbVar5 + iVar1) {
      if (bVar2 == 0x20) goto LAB_fff73c36;
      iVar1 = sub_FFF73AF6(pbVar4,pbVar5,pbVar6,(int)&local_18);
      pbVar4 = pbVar4 + iVar1;
     }
    }
    else {
     bVar2 = 0;
    }
    if (((local_18 & 2) == 0) && (bVar2 == 0)) {
     *pbVar5 = 0;
     return local_18;
    }
   }
  }
 }
LAB_fff73c36:
 *param_2 = 0;
 return 2;
}

/* @@ 0xFFF73C46 sub_FFF73C46 | 202B | ghidra | callers(1): sub_FFF74EB4 */
undefined4 sub_FFF73C46(byte *param_1,byte *param_2)
{
 int iVar1;
 byte bVar2;
 byte *pbVar3;
 byte *pbVar4;
 byte *pbVar5;
 byte *pbVar6;
 undefined4 local_14;
 local_14 = 0;
 for (; bVar2 = *param_1, bVar2 == 0x2e; param_1 = param_1 + 1) {
  local_14 = 2;
 }
 pbVar4 = param_2 + 8;
 while (((bVar2 != 0 && (bVar2 != 0x2e)) && (param_2 < pbVar4))) {
  if (bVar2 == 0x20) {
   param_1 = param_1 + 1;
   local_14 = 2;
  }
  else {
   iVar1 = sub_FFF73AF6(param_1,param_2,pbVar4,(int)&local_14);
   param_1 = param_1 + iVar1;
   param_2 = param_2 + iVar1;
  }
  bVar2 = *param_1;
 }
 if (pbVar4 < param_2) {
  param_2 = pbVar4;
 }
 if ((bVar2 != 0x2e) && (bVar2 != 0)) {
  local_14 = 2;
  bVar2 = *param_1;
 }
 pbVar4 = param_1;
 pbVar5 = param_1;
 while (bVar2 != 0) {
  if (bVar2 == 0x2e) {
   pbVar3 = pbVar4 + 1;
   pbVar5 = pbVar4;
  }
  else {
   iVar1 = sub_FFF7A5BE(pbVar4);
   pbVar3 = pbVar4 + iVar1;
  }
  pbVar4 = pbVar3;
  bVar2 = *pbVar3;
 }
 if (pbVar5 != param_1) {
  local_14 = 2;
 }
 if (*pbVar5 == 0x2e) {
  pbVar3 = param_2 + 1;
  *param_2 = 0x2e;
  pbVar6 = param_2 + 4;
  pbVar4 = pbVar5 + 1;
  while ((*pbVar4 != 0 && (pbVar3 < pbVar6))) {
   if (*pbVar4 == 0x20) {
    pbVar4 = pbVar4 + 1;
    local_14 = 2;
   }
   else {
    iVar1 = sub_FFF73AF6(pbVar4,pbVar3,pbVar6,(int)&local_14);
    pbVar4 = pbVar4 + iVar1;
    pbVar3 = pbVar3 + iVar1;
   }
  }
  param_2 = pbVar3;
  if (pbVar6 < pbVar3) {
   param_2 = pbVar6;
  }
 }
 *param_2 = 0;
 if (*pbVar4 != 0) {
  local_14 = 2;
 }
 return local_14;
}

/* @@ 0xFFF73D10 sub_FFF73D10 | 93B | ghidra | callers(1): sub_FFF74EB4 */
undefined * sub_FFF73D10(byte *param_1)
{
 uint uVar1;
 int iVar2;
 byte *pbVar3;
 undefined *puVar4;
 puVar4 = (undefined *)0x0;
 pbVar3 = (byte *)0x0;
 for (; *param_1 != 0; param_1 = param_1 + iVar2) {
  iVar2 = sub_FFF7A5BE(param_1);
  if (iVar2 == 1) {
   uVar1 = (uint)*param_1;
   if ((uVar1 < 0x80) && (((&DAT_00012bd7)[uVar1] & 2) == 0)) goto LAB_fff73d66;
   if ((uVar1 != 0x20) && (uVar1 != 0x2e)) goto LAB_fff73d4b;
   if (pbVar3 == (byte *)0x0) {
    pbVar3 = param_1;
   }
  }
  else {
   if (iVar2 < 2) goto LAB_fff73d66;
LAB_fff73d4b:
   pbVar3 = (byte *)0x0;
  }
  puVar4 = puVar4 + 1;
 }
 if (pbVar3 != (byte *)0x0) {
  puVar4 = puVar4 + -((int)param_1 - (int)pbVar3);
  *pbVar3 = 0;
 }
 if (puVar4 == (undefined *)0x0) {
LAB_fff73d66:
  puVar4 = &DAT_ffffb9ee;
 }
 return puVar4;
}

/* @@ 0xFFF73D6D sub_FFF73D6D | 64B | ghidra | callers(2): sub_FFF73FA3, sub_FFF749EB */
int sub_FFF73D6D(byte *param_1,byte *param_2,int param_3,byte param_4)
{
 int iVar1;
 int iVar2;
 byte *pbVar3;
 pbVar3 = param_2;
 while ((((pbVar3 < param_2 + param_3 && (*pbVar3 != 0)) && (*pbVar3 != param_4)) &&
    ((iVar1 = sub_FFF7A5BE(pbVar3), 0 < iVar1 && (pbVar3 + iVar1 <= param_2 + param_3))))) {
  pbVar3 = pbVar3 + iVar1;
 }
 iVar2 = (int)pbVar3 - (int)param_2;
 for (iVar1 = iVar2; iVar1 != 0; iVar1 = iVar1 + -1) {
  *param_1 = *param_2;
  param_1 = param_1 + 1;
  param_2 = param_2 + 1;
 }
 return iVar2;
}

/* @@ 0xFFF73DAD sub_FFF73DAD | 193B | ghidra | callers(1): sub_FFF73EED */
void sub_FFF73DAD(int param_1,int param_2,int *param_3)
{
 char cVar1;
 byte bVar2;
 char *pcVar3;
 undefined1 *puVar4;
 int iVar5;
 undefined1 *puVar6;
 int iVar7;
 char *pcVar8;
 undefined *puVar9;
 int iVar10;
 char *pcVar11;
 int *piVar12;
 int local_6c [6];
 char local_54 [56];
 piVar12 = local_6c;
 pcVar8 = (char *)(param_1 + 1);
 local_6c[0] = param_1 + 0xe;
 local_6c[1] = 0xc;
 local_6c[2] = param_1 + 0x1c;
 local_6c[3] = 4;
 local_6c[4] = 0;
 local_6c[5] = 4;
 pcVar11 = (char *)(param_1 + 0xb);
 pcVar3 = local_54;
 while (pcVar8 != (char *)0x0) {
  bVar2 = pcVar8[1];
  cVar1 = *pcVar8;
  puVar9 = (undefined *)(uint)CONCAT11(bVar2,cVar1);
  if (puVar9 == (undefined *)0x0) break;
  iVar7 = sub_FFF7A5C6(pcVar3,puVar9);
  if (iVar7 < 1) {
   if ((undefined *)0xff < puVar9) {
    *pcVar3 = cVar1;
    puVar9 = (undefined *)(uint)bVar2;
    pcVar3 = pcVar3 + 1;
   }
   *pcVar3 = (char)puVar9;
   pcVar3 = pcVar3 + 1;
  }
  else {
   pcVar3 = pcVar3 + iVar7;
  }
  pcVar8 = pcVar8 + 2;
  if (pcVar11 <= pcVar8) {
   pcVar8 = (char *)*piVar12;
   pcVar11 = pcVar8 + piVar12[1];
   piVar12 = piVar12 + 2;
  }
 }
 *pcVar3 = '\0';
 pcVar8 = local_54;
 iVar10 = (int)pcVar3 - (int)pcVar8;
 iVar7 = *(short *)(param_2 + 0xc) + -1;
 if (iVar7 <= iVar10) {
  *param_3 = iVar7;
  pcVar3 = *(char **)(param_2 + 8);
  for (; iVar7 != 0; iVar7 = iVar7 + -1) {
   *pcVar3 = *pcVar8;
   pcVar3 = pcVar3 + 1;
   pcVar8 = pcVar8 + 1;
  }
  return;
 }
 iVar5 = *param_3;
 iVar7 = iVar7 - iVar10;
 iVar7 = (uint)(iVar7 < iVar5) * iVar7 + (uint)(iVar7 >= iVar5) * iVar5;
 puVar4 = *(undefined1 **)(param_2 + 8);
 puVar6 = puVar4 + iVar10;
 if ((int)puVar4 < (int)puVar6) {
  puVar6 = puVar6 + iVar7;
  puVar4 = puVar4 + iVar7;
  iVar5 = iVar7;
  while( true ) {
   puVar4 = puVar4 + -1;
   puVar6 = puVar6 + -1;
   if (iVar5 == 0) break;
   *puVar6 = *puVar4;
   iVar5 = iVar5 + -1;
  }
 }
 else {
  for (iVar5 = iVar7; iVar5 != 0; iVar5 = iVar5 + -1) {
   *puVar6 = *puVar4;
   puVar6 = puVar6 + 1;
   puVar4 = puVar4 + 1;
  }
 }
 pcVar8 = *(char **)(param_2 + 8);
 pcVar3 = local_54;
 for (iVar5 = iVar10; iVar5 != 0; iVar5 = iVar5 + -1) {
  *pcVar8 = *pcVar3;
  pcVar8 = pcVar8 + 1;
  pcVar3 = pcVar3 + 1;
 }
 *param_3 = iVar7 + iVar10;
 return;
}

/* @@ 0xFFF73E6E sub_FFF73E6E | 33B | ghidra | callers(2): sub_FFF73FA3, sub_FFF74BA4 */
uint sub_FFF73E6E(byte *param_1)
{
 byte bVar1;
 byte *pbVar2;
 uint uVar3;
 int iVar4;
 uVar3 = 0;
 pbVar2 = param_1 + 0xb;
 while( true ) {
  if (pbVar2 <= param_1) break;
  iVar4 = 0;
  if ((uVar3 & 1) != 0) {
   iVar4 = 0x80;
  }
  bVar1 = *param_1;
  param_1 = param_1 + 1;
  uVar3 = iVar4 + ((int)(uVar3 & 0xff) >> 1) + (uint)bVar1;
 }
 return uVar3 & 0xff;
}

/* @@ 0xFFF73E8F sub_FFF73E8F | 94B | ghidra | callers(2): sub_FFF73EED, sub_FFF73FA3 */
undefined * sub_FFF73E8F(int param_1,uint param_2,int *param_3)
{
 int iVar1;
 undefined *puVar2;
 uint uVar3;
 uint local_10;
 iVar1 = *(int *)(*(int *)(param_1 + 0x34) + 0x78);
 puVar2 = (undefined *)0x0;
 uVar3 = *(int *)(iVar1 + 0x88) - 1U & param_2;
 if (uVar3 != 0) {
  puVar2 = (undefined *)(param_3[2] - uVar3);
 }
 if ((int)puVar2 < 0x20) {
  puVar2 = sub_FFF72771(param_1,param_2 >> (*(uint *)(iVar1 + 0x78) & 0x1f),&local_10);
  if ((int)puVar2 < 0) {
   return puVar2;
  }
  if (local_10 == 0xffffffff) {
   return (undefined *)0x0;
  }
  puVar2 = sub_FFF720B5(*(int **)(param_1 + 0x34),local_10,2,param_3);
  if ((int)puVar2 < 0) {
   return puVar2;
  }
  puVar2 = (undefined *)(param_3[2] - uVar3);
  if ((int)puVar2 < 1) {
   return (undefined *)0x0;
  }
 }
 return puVar2;
}

/* @@ 0xFFF73EED sub_FFF73EED | 182B | ghidra | callers(1): sub_FFF73FA3 */
undefined * sub_FFF73EED(int param_1,byte *param_2,int *param_3,undefined4 *param_4)
{
 int iVar1;
 undefined *puVar2;
 uint uVar3;
 uint uVar4;
 int local_28;
 int *local_24;
 local_28 = 0;
 if ((*param_2 & 0x40) != 0) {
  sub_FFF73DAD((int)param_2,(int)param_4,&local_28);
  local_24 = &local_28;
  uVar3 = param_4[0xb];
  iVar1 = *(int *)(*(int *)(param_1 + 0x34) + 0x78);
  uVar4 = *param_2 & 0xffffffbf;
  while( true ) {
   uVar3 = uVar3 + 0x20;
   if ((int)uVar4 < 2) {
    *param_4 = *(undefined4 *)(param_1 + 0xc);
    param_4[1] = 0;
    *(undefined1 *)(param_4[2] + local_28) = 0;
    *(short *)(param_4 + 3) = (short)local_28;
    *(undefined1 *)((int)param_4 + 0xe) = 3;
    param_4[4] = 0;
    param_4[5] = 0;
    param_4[6] = 0;
    param_4[7] = 0;
    param_4[8] = 0;
    param_4[10] = (uint)param_2[0xd];
    param_4[9] = 0xf;
    param_4[0xc] = uVar3;
    return (undefined *)(uVar3 - param_4[0xb]);
   }
   puVar2 = sub_FFF73E8F(param_1,uVar3,param_3);
   if ((int)puVar2 < 0) {
    return puVar2;
   }
   if (((puVar2 < (undefined *)0x20) ||
     (param_2 = (byte *)(param_3[1] + (*(int *)(iVar1 + 0x88) - 1U & uVar3)),
     (param_2[0xb] & 0x3f) != 0xf)) || (uVar4 = uVar4 - 1, uVar4 != *param_2)) break;
   sub_FFF73DAD((int)param_2,(int)param_4,local_24);
  }
 }
 return &DAT_ffffb9fd;
}

/* @@ 0xFFF73FA3 sub_FFF73FA3 | 499B | ghidra | callers(3): sub_FFF7420A, sub_FFF752B1, sub_FFF7572D */
undefined * sub_FFF73FA3(int param_1,int *param_2,undefined4 *param_3)
{
 byte bVar1;
 undefined *puVar2;
 int iVar3;
 undefined4 uVar4;
 byte *pbVar5;
 uint uVar6;
 uint uVar7;
 byte *pbVar8;
 byte *pbVar9;
 byte local_20 [8];
 pbVar8 = local_20;
 iVar3 = *(int *)(*(int *)(param_1 + 0x34) + 0x78);
 uVar7 = param_3[0xb];
 do {
  puVar2 = sub_FFF73E8F(param_1,uVar7,param_2);
  if ((int)puVar2 < 0x20) {
LAB_fff7417a:
   param_3[0xc] = uVar7;
   if (-1 < (int)puVar2) {
    if ((puVar2 != (undefined *)0x0) && (puVar2 < (undefined *)0x20)) {
LAB_fff7418a:
     return &DAT_ffffb9fd;
    }
    puVar2 = (undefined *)0x0;
   }
   return puVar2;
  }
  pbVar9 = (byte *)(param_2[1] + (*(int *)(iVar3 + 0x88) - 1U & uVar7));
  if (*pbVar9 != 0xe5) {
   if (*pbVar9 != 0) {
    bVar1 = pbVar9[0xb];
    if ((bVar1 & 0x3f) == 0xf) {
     param_3[0xb] = uVar7;
     puVar2 = sub_FFF73EED(param_1,pbVar9,param_2,param_3);
     return puVar2;
    }
    if (((bVar1 & 0x10) == 0) || ((bVar1 & 8) == 0)) {
     *param_3 = *(undefined4 *)(param_1 + 0xc);
     uVar6 = (uint)pbVar9[0x15] * 0x1000000 + (uint)pbVar9[0x14] * 0x10000 +
         (uint)pbVar9[0x1b] * 0x100 + (uint)pbVar9[0x1a];
     param_3[1] = uVar6;
     if ((uVar6 & 0x80000000) == 0) {
      param_3[9] = (uint)pbVar9[0xb];
      if ((pbVar9[0xb] & 8) != 0) {
       *(undefined1 *)((int)param_3 + 0xe) = 4;
       param_3[4] = 0;
       goto LAB_fff740cf;
      }
      param_3[4] = 0x124;
      bVar1 = pbVar9[0xb];
      if ((bVar1 & 1) == 0) {
       param_3[4] = 0x1b6;
       bVar1 = pbVar9[0xb];
      }
      if ((bVar1 & 0x10) == 0) {
       *(undefined1 *)((int)param_3 + 0xe) = 1;
       bVar1 = pbVar9[8];
       if ((((((bVar1 == 0x45) && (pbVar9[9] == 0x58)) && (pbVar9[10] == 0x45)) ||
         (((bVar1 == 0x43 && (pbVar9[9] == 0x4f)) && (pbVar9[10] == 0x4d)))) ||
         (((bVar1 == 0x44 && (pbVar9[9] == 0x4c)) && (pbVar9[10] == 0x4c)))) ||
        (((bVar1 == 0x42 && (pbVar9[9] == 0x41)) && (pbVar9[10] == 0x54))))
       goto LAB_fff740b9;
      }
      else {
       *(undefined1 *)((int)param_3 + 0xe) = 2;
LAB_fff740b9:
       param_3[4] = param_3[4] | 0x49;
      }
      if ((pbVar9[0xb] & 2) != 0) {
       param_3[4] = param_3[4] & 0xffffffc0;
      }
LAB_fff740cf:
      param_3[5] = CONCAT13(pbVar9[0x1f],
                 CONCAT12(pbVar9[0x1e],CONCAT11(pbVar9[0x1d],pbVar9[0x1c])));
      pbVar5 = pbVar9;
      if (*pbVar9 == 5) {
       for (iVar3 = 8; iVar3 != 0; iVar3 = iVar3 + -1) {
        *pbVar8 = *pbVar5;
        pbVar8 = pbVar8 + 1;
        pbVar5 = pbVar5 + 1;
       }
       local_20[0] = 0xe5;
       pbVar5 = local_20;
      }
      pbVar8 = (byte *)param_3[2];
      iVar3 = sub_FFF73D6D(pbVar8,pbVar5,8,0x20);
      pbVar8[iVar3] = 0x2e;
      pbVar8 = pbVar8 + iVar3 + 1;
      iVar3 = sub_FFF73D6D(pbVar8,pbVar9 + 8,3,0x20);
      if (iVar3 == 0) {
       iVar3 = -1;
      }
      *(short *)(param_3 + 3) = ((short)pbVar8 - (short)param_3[2]) + (short)iVar3;
      pbVar8[iVar3] = 0;
      sub_FFF71F74(param_3 + 6,pbVar9 + 0x10,pbVar9 + 0xe,pbVar9[0xd] / 200);
      sub_FFF71F74(param_3 + 7,pbVar9 + 0x18,pbVar9 + 0x16,0);
      sub_FFF71F74(param_3 + 8,pbVar9 + 0x12,(undefined1 *)0x0,0);
      uVar4 = sub_FFF73E6E(pbVar9);
      param_3[10] = uVar4;
      param_3[0xb] = uVar7;
      param_3[0xc] = uVar7 + 0x20;
      return (undefined *)0x20;
     }
    }
    goto LAB_fff7418a;
   }
   goto LAB_fff7417a;
  }
  uVar7 = uVar7 + 0x20;
 } while( true );
}

/* @@ 0xFFF74196 sub_FFF74196 | 116B | ghidra | callers(0):  */
undefined * sub_FFF74196(int *param_1,undefined4 *param_2)
{
 int iVar1;
 undefined1 *puVar2;
 int iVar3;
 undefined4 *puVar4;
 iVar1 = param_1[0x1e];
 iVar3 = sub_FFF77733(param_1,*(uint *)(iVar1 + 0x2c),1,param_2);
 if (iVar3 == 0) {
  return (undefined *)0x0;
 }
 puVar2 = (undefined1 *)*param_2;
 if (puVar2 != (undefined1 *)0x0) {
  puVar4 = sub_FFF7248E(*param_1);
  if (puVar4 != (undefined4 *)0x0) {
   *(ushort *)(puVar2 + 2) = *(ushort *)(puVar2 + 2) | 0x10;
   *(undefined4 *)(puVar2 + 0x14) = 0;
   *(undefined4 *)(puVar2 + 0x18) = *(undefined4 *)(iVar1 + 100);
   *(undefined4 *)(puVar2 + 0x1c) = *(undefined4 *)(iVar1 + 0x68);
   *(undefined4 *)(puVar2 + 0x20) = *(undefined4 *)(iVar1 + 0x6c);
   *(undefined4 *)(puVar2 + 0x24) = 0x10;
   *puVar2 = 2;
   *(undefined4 *)(puVar2 + 4) = 0x1ff;
   *(undefined4 **)(puVar2 + 0x30) = puVar4 + 6;
   puVar4[2] = 0;
   puVar4[3] = 0;
   puVar4[4] = 0;
   puVar4[5] = 0;
   *(undefined4 **)(puVar2 + 0x38) = puVar4;
   return (undefined *)0x0;
  }
  *(ushort *)(puVar2 + 2) = *(ushort *)(puVar2 + 2) | 0x100;
  sub_FFF77628((int)puVar2,3);
  *param_2 = 0;
 }
 return &DAT_ffffb9f7;
}

/* @@ 0xFFF7420A sub_FFF7420A | 931B | ghidra | callers(3): sub_FFF74EB4, sub_FFF7537F, sub_FFF754AE | strings: IC-7100; Voice; RxLog; QsoLog; Decode; Rtty */
undefined *
sub_FFF7420A(int param_1,byte *param_2,undefined4 param_3,int *param_4,int param_5,int *param_6,
      char *param_7)
{
 uint uVar1;
 byte bVar2;
 int iVar3;
 byte *pbVar4;
 byte bVar6;
 undefined *puVar5;
 char *pcVar7;
 byte *pbVar8;
 int iVar9;
 int iVar10;
 ushort uVar11;
 undefined *puVar12;
 int iVar13;
 int iVar14;
 bool bVar15;
 byte abStack_a4 [16];
 byte abStack_94 [20];
 int local_80;
 int local_7c [2];
 undefined4 local_74;
 undefined4 local_70;
 undefined4 uStack_6c;
 uint local_68;
 byte *local_64;
 undefined2 local_60;
 char local_5e;
 undefined4 local_5c;
 undefined4 local_58;
 undefined4 local_54;
 undefined4 local_50;
 undefined4 local_4c;
 undefined4 local_48;
 int local_44;
 int local_40;
 int local_3c;
 undefined4 *local_38;
 int *local_34;
 undefined4 local_30;
 uint local_2c;
 int local_28;
 uint local_24;
 iVar13 = 0;
 local_38 = (undefined4 *)0x0;
 iVar14 = -1;
 local_30 = 0;
 local_34 = param_4;
 if (DAT_00002bd4 == 0) {
  sub_FFF71DA8();
 }
 local_2c = sub_FFF73B60(param_2,abStack_a4);
 if (local_34 != (int *)0x0) {
  *local_34 = 0;
 }
 local_7c[0] = 0;
 local_74 = 0;
 local_28 = *(int *)(*(int *)(param_1 + 0x34) + 0x78);
 if (*param_7 == '\0') {
  local_64 = abStack_94;
  bVar15 = local_64 == (byte *)0x0;
  local_60 = 0x14;
  pcVar7 = "IC-7100";
  iVar9 = -1;
  pbVar4 = param_2;
  while (iVar9 != 0) {
   bVar6 = *pbVar4;
   bVar2 = *pcVar7;
   pbVar4 = pbVar4 + 1;
   pcVar7 = pcVar7 + 1;
   iVar9 = iVar9 + -1;
   bVar15 = bVar6 == bVar2;
   if ((bVar6 != bVar2) || (bVar6 == 0)) break;
  }
  if (bVar15) {
   local_40 = *(int *)(param_7 + 0x14);
  }
  else {
   pcVar7 = "Voice";
   iVar9 = -1;
   bVar15 = false;
   pbVar4 = param_2;
   while (iVar9 != 0) {
    bVar6 = *pbVar4;
    bVar2 = *pcVar7;
    pbVar4 = pbVar4 + 1;
    pcVar7 = pcVar7 + 1;
    iVar9 = iVar9 + -1;
    bVar15 = bVar6 == bVar2;
    if ((bVar6 != bVar2) || (bVar6 == 0)) break;
   }
   if (bVar15) {
    local_40 = *(int *)(param_7 + 0x1c);
   }
   else {
    pbVar8 = &aGps;
    iVar9 = -1;
    bVar15 = false;
    pbVar4 = param_2;
    while (iVar9 != 0) {
     bVar6 = *pbVar4;
     bVar2 = *pbVar8;
     pbVar4 = pbVar4 + 1;
     pbVar8 = pbVar8 + 1;
     iVar9 = iVar9 + -1;
     bVar15 = bVar6 == bVar2;
     if ((bVar6 != bVar2) || (bVar6 == 0)) break;
    }
    if (bVar15) {
     local_40 = *(int *)(param_7 + 0x18);
    }
    else {
     pcVar7 = "RxLog";
     iVar9 = -1;
     bVar15 = false;
     pbVar4 = param_2;
     while (iVar9 != 0) {
      bVar6 = *pbVar4;
      bVar2 = *pcVar7;
      pbVar4 = pbVar4 + 1;
      pcVar7 = pcVar7 + 1;
      iVar9 = iVar9 + -1;
      bVar15 = bVar6 == bVar2;
      if ((bVar6 != bVar2) || (bVar6 == 0)) break;
     }
     if (bVar15) {
      local_40 = *(int *)(param_7 + 0x28);
     }
     else {
      pcVar7 = "QsoLog";
      iVar9 = -1;
      bVar15 = false;
      pbVar4 = param_2;
      while (iVar9 != 0) {
       bVar6 = *pbVar4;
       bVar2 = *pcVar7;
       pbVar4 = pbVar4 + 1;
       pcVar7 = pcVar7 + 1;
       iVar9 = iVar9 + -1;
       bVar15 = bVar6 == bVar2;
       if ((bVar6 != bVar2) || (bVar6 == 0)) break;
      }
      if (bVar15) {
       local_40 = *(int *)(param_7 + 0x2c);
      }
      else {
       pcVar7 = "Decode";
       iVar9 = -1;
       bVar15 = false;
       pbVar4 = param_2;
       while (iVar9 != 0) {
        bVar6 = *pbVar4;
        bVar2 = *pcVar7;
        pbVar4 = pbVar4 + 1;
        pcVar7 = pcVar7 + 1;
        iVar9 = iVar9 + -1;
        bVar15 = bVar6 == bVar2;
        if ((bVar6 != bVar2) || (bVar6 == 0)) break;
       }
       if (bVar15) {
        local_40 = *(int *)(param_7 + 0x30);
       }
       else {
        pbVar8 = &aRtty_1;
        iVar9 = -1;
        bVar15 = false;
        pbVar4 = param_2;
        while (iVar9 != 0) {
         bVar6 = *pbVar4;
         bVar2 = *pbVar8;
         pbVar4 = pbVar4 + 1;
         pbVar8 = pbVar8 + 1;
         iVar9 = iVar9 + -1;
         bVar15 = bVar6 == bVar2;
         if ((bVar6 != bVar2) || (bVar6 == 0)) break;
        }
        if (bVar15) {
         local_40 = *(int *)(param_7 + 0x34);
        }
        else {
         iVar9 = -1;
         pbVar4 = param_2;
         do {
          if (iVar9 == 0) break;
          bVar6 = *pbVar4;
          pbVar4 = pbVar4 + 1;
          iVar9 = iVar9 + -1;
         } while (bVar6 != 0);
         uVar1 = -iVar9 - 2U & 0xff;
         if ((uVar1 == 8) || (uVar1 == 9)) {
          bVar6 = 0;
          if (uVar1 == 9) {
           bVar6 = sub_FFF1AF4C(param_2[8]);
          }
          iVar9 = sub_FFF1AE70(param_2,8);
          if ((((iVar9 != 0) && (*param_2 == 0x32)) && (param_2[1] == 0x30)) &&
           ((uVar1 != 9 || ((0x40 < bVar6 && (bVar6 < 0x5b)))))) {
           local_80 = 0;
           sub_FFF1AEBA((byte *)&local_80,param_2 + 2,6);
           if (bVar6 != 0) {
            local_80 = local_80 + (uint)(byte)(bVar6 - 0x40);
           }
           if (local_80 == *(int *)(param_7 + 0x24)) {
            local_40 = *(int *)(param_7 + 0x20);
            goto LAB_fff74371;
           }
          }
         }
         local_40 = *(int *)(param_7 + 0xc);
        }
       }
      }
     }
    }
   }
  }
LAB_fff74371:
  local_3c = 0;
  local_24 = local_2c & 2;
  while( true ) {
   pbVar4 = abStack_a4;
   puVar5 = sub_FFF73FA3(param_1,local_7c,&uStack_6c);
   iVar3 = local_3c;
   iVar9 = local_44;
   puVar12 = puVar5;
   if ((int)puVar5 < 1) break;
   if ((param_5 != 0) && (param_5 <= local_40 - iVar13)) {
    param_5 = 0;
    *param_6 = iVar13;
   }
   iVar13 = iVar3;
   if (local_5e == '\x03') {
    iVar14 = local_40;
    if (local_2c == 0) goto LAB_fff7457b;
    iVar14 = -1;
    bVar15 = false;
    pbVar4 = local_64;
    pbVar8 = param_2;
    while (iVar14 != 0) {
     bVar6 = *pbVar4;
     bVar2 = *pbVar8;
     pbVar4 = pbVar4 + 1;
     pbVar8 = pbVar8 + 1;
     iVar14 = iVar14 + -1;
     bVar15 = bVar6 == bVar2;
     if ((bVar6 != bVar2) || (bVar6 == 0)) break;
    }
    iVar14 = local_40;
    if (!bVar15) goto LAB_fff7457b;
    *(int *)(param_7 + 0x10) = local_40;
LAB_fff743e0:
    if (iVar14 < 0) {
     *(int *)(param_7 + 0x10) = local_40;
     iVar14 = local_40;
    }
    if (local_5e != '\x03') {
LAB_fff7442c:
     if (local_7c[0] != 0) {
      local_30 = local_70;
     }
     sub_FFF72066(local_7c);
     if ((int)puVar5 < 0) {
      return puVar5;
     }
     if (local_34 == (int *)0x0) {
      return (undefined *)0x0;
     }
     pbVar8 = &DAT_fff9f7d8;
     iVar13 = -1;
     bVar15 = false;
     pbVar4 = param_2;
     goto code_r0xfff74454;
    }
    local_60 = 0x14;
    local_40 = local_3c;
    puVar5 = sub_FFF73FA3(param_1,local_7c,&uStack_6c);
    puVar12 = (undefined *)0x0;
    if (puVar5 == (undefined *)0x0) break;
    if (((int)puVar5 < 1) ||
     (((local_5e != '\x03' && (iVar3 == local_40)) && (iVar9 == local_44))))
    goto LAB_fff7442c;
    sub_FFF72066(local_7c);
   }
   else {
    if (local_5e != '\x04') {
     if (local_24 == 0) {
      iVar10 = -1;
      bVar15 = true;
      pbVar8 = local_64;
      while (iVar10 != 0) {
       bVar6 = *pbVar8;
       bVar2 = *pbVar4;
       pbVar8 = pbVar8 + 1;
       pbVar4 = pbVar4 + 1;
       iVar10 = iVar10 + -1;
       bVar15 = bVar6 == bVar2;
       if ((bVar6 != bVar2) || (bVar6 == 0)) break;
      }
      if (bVar15) goto LAB_fff743e0;
     }
     iVar14 = -1;
    }
LAB_fff7457b:
    local_60 = 0x14;
    local_40 = local_3c;
   }
  }
  if (puVar12 != (undefined *)0x0) goto LAB_fff74592;
 }
 puVar12 = &DAT_ffffb9f3;
LAB_fff74592:
 sub_FFF72066(local_7c);
 if (param_5 != 0) {
  *param_6 = iVar13;
 }
 return puVar12;
code_r0xfff74454:
 if (iVar13 == 0) goto code_r0xfff74456;
 bVar6 = *pbVar4;
 bVar2 = *pbVar8;
 pbVar4 = pbVar4 + 1;
 pbVar8 = pbVar8 + 1;
 iVar13 = iVar13 + -1;
 bVar15 = bVar6 == bVar2;
 if ((bVar6 != bVar2) || (bVar6 == 0)) goto code_r0xfff74456;
 goto code_r0xfff74454;
code_r0xfff74456:
 if (local_68 == 0) {
  if ((bVar15) || (local_5e != '\x01')) {
   if (*(uint *)(local_28 + 0x2c) != 0) {
    local_68 = *(uint *)(local_28 + 0x2c);
   }
  }
  else {
   local_68 = sub_FFF724C0(*(int *)(param_1 + 0xc),*(int *)(param_1 + 0x10),local_3c,&local_38);
   if (local_68 == 0x7fffffff) goto LAB_fff74540;
  }
 }
 if (local_68 == *(uint *)(param_1 + 0x10)) {
  *local_34 = param_1;
  return (undefined *)0x0;
 }
 if (bVar15) {
  sub_FFF7741B(param_1);
 }
 iVar13 = sub_FFF77733(*(int **)(param_1 + 0x34),local_68,1,local_34);
 if (bVar15) {
  sub_FFF773E7(param_1);
 }
 pcVar7 = (char *)*local_34;
 if (iVar13 == 0) {
LAB_fff74547:
  bVar15 = *(int *)(param_1 + 0x10) == *(int *)(pcVar7 + 0x10);
  if (!bVar15) {
   pbVar4 = &DAT_fff9f7d8;
   iVar13 = -1;
   while (iVar13 != 0) {
    bVar6 = *param_2;
    bVar2 = *pbVar4;
    param_2 = param_2 + 1;
    pbVar4 = pbVar4 + 1;
    iVar13 = iVar13 + -1;
    bVar15 = bVar6 == bVar2;
    if ((bVar6 != bVar2) || (bVar6 == 0)) break;
   }
   if (!bVar15) {
    if ((*(uint *)(param_1 + 4) & 0x80) == 0) {
     uVar11 = *(ushort *)(pcVar7 + 2) | 0x40;
    }
    else {
     uVar11 = *(ushort *)(pcVar7 + 2) & 0xffbf;
    }
    *(ushort *)(pcVar7 + 2) = uVar11;
   }
  }
  sub_FFF77628(param_1,2);
  return (undefined *)0x0;
 }
 if (pcVar7 != (char *)0x0) {
  if (local_38 == (undefined4 *)0x0) {
   local_38 = sub_FFF7248E(*(undefined4 *)(param_1 + 0xc));
  }
  if (local_38 != (undefined4 *)0x0) {
   if (*(uint *)(local_28 + 0x2c) == local_68) {
    pcVar7[3] = pcVar7[3] | 0x10;
   }
   *(undefined4 *)(pcVar7 + 0x14) = local_58;
   *(undefined4 *)(pcVar7 + 0x18) = local_54;
   *(undefined4 *)(pcVar7 + 0x1c) = local_50;
   *(undefined4 *)(pcVar7 + 0x20) = local_4c;
   *(undefined4 *)(pcVar7 + 0x24) = local_48;
   *pcVar7 = local_5e;
   *(undefined4 *)(pcVar7 + 4) = local_5c;
   *(undefined4 **)(pcVar7 + 0x30) = local_38 + 6;
   local_38[2] = *(undefined4 *)(param_1 + 0x10);
   local_38[3] = local_30;
   local_38[4] = iVar14;
   local_38[5] = local_3c;
   *(undefined4 **)(pcVar7 + 0x38) = local_38;
   goto LAB_fff74547;
  }
  pcVar7[2] = pcVar7[2] | 1;
  sub_FFF77628((int)pcVar7,3);
 }
 if (local_38 != (undefined4 *)0x0) {
  sub_FFF72526((int)local_38);
  sub_FFF724AE(local_38);
 }
LAB_fff74540:
 return &DAT_ffffb9f7;
}

/* @@ 0xFFF745AD sub_FFF745AD | 248B | ghidra | callers(3): sub_FFF7254A, sub_FFF725A8, sub_FFF746A5 */
undefined * sub_FFF745AD(int param_1,undefined4 *param_2)
{
 int *piVar1;
 int iVar2;
 undefined *puVar3;
 undefined *puVar4;
 int iVar5;
 uint uVar6;
 int iStack_28;
 int local_24;
 piVar1 = *(int **)(param_1 + 0x34);
 uVar6 = *(uint *)(param_1 + 0x10);
 iVar5 = piVar1[0x1e];
 iVar2 = *(int *)(param_1 + 0x38);
 if ((uVar6 & 0x80000000) != 0) {
  uVar6 = 0;
 }
 puVar4 = sub_FFF77924(piVar1,*(uint *)(iVar2 + 0xc),2,*(int *)(iVar5 + 0x88),&iStack_28);
 if ((int)puVar4 < 0) {
  return puVar4;
 }
 puVar3 = *(undefined **)(iVar5 + 0x88);
 if (puVar4 == puVar3) {
  iVar5 = local_24 + (*(int *)(iVar2 + 0x14) - 0x20U & (uint)(puVar3 + -1));
  sub_FFF77385(&iStack_28);
  if ((*(ushort *)(param_1 + 2) & 8) != 0) {
   *(char *)(iVar5 + 0x1a) = (char)uVar6;
   *(char *)(iVar5 + 0x1b) = (char)(uVar6 >> 8);
   *(char *)(iVar5 + 0x14) = (char)(uVar6 >> 0x10);
   *(char *)(iVar5 + 0x15) = (char)(uVar6 >> 0x18);
   *(char *)(iVar5 + 0x1c) = (char)*(undefined4 *)(param_1 + 0x14);
   *(char *)(iVar5 + 0x1d) = (char)((uint)*(undefined4 *)(param_1 + 0x14) >> 8);
   *(char *)(iVar5 + 0x1e) = (char)((uint)*(undefined4 *)(param_1 + 0x14) >> 0x10);
   *(char *)(iVar5 + 0x1f) = (char)((uint)*(undefined4 *)(param_1 + 0x14) >> 0x18);
   *(char *)(iVar5 + 0xb) = (char)*(undefined4 *)(param_1 + 0x24);
   if ((*(ushort *)(piVar1 + 1) & 0x1000) == 0) {
    sub_FFF71FD9((byte *)(iVar5 + 0x10),(byte *)(iVar5 + 0xe),(char *)(iVar5 + 0xd),
          *(int *)(param_1 + 0x18),(int)piVar1);
   }
   if (param_2 != (undefined4 *)0x0) {
    *param_2 = *(undefined4 *)(param_1 + 0x14);
   }
  }
  sub_FFF71FD9((byte *)(iVar5 + 0x18),(byte *)(iVar5 + 0x16),(char *)0x0,*(int *)(param_1 + 0x1c),
        0);
  sub_FFF71FD9((byte *)(iVar5 + 0x12),(byte *)0x0,(char *)0x0,*(int *)(param_1 + 0x20),(int)piVar1
        );
  sub_FFF773A0(&iStack_28,0x400);
  puVar4 = sub_FFF72066(&iStack_28);
  if (puVar4 == (undefined *)0x0) {
   *(ushort *)(param_1 + 2) = *(ushort *)(param_1 + 2) & 0xfff1;
  }
 }
 else {
  sub_FFF72066(&iStack_28);
  puVar4 = &DAT_ffffb9ff;
 }
 return puVar4;
}

/* @@ 0xFFF746A5 sub_FFF746A5 | 123B | ghidra | callers(0):  */
undefined * sub_FFF746A5(int param_1,int param_2,undefined4 *param_3)
{
 ushort uVar1;
 int iVar2;
 int iVar3;
 undefined4 *puVar4;
 ushort uVar5;
 undefined *puVar6;
 iVar2 = *(int *)(param_1 + 0x34);
 uVar1 = *(ushort *)(param_1 + 2);
 iVar3 = *(int *)(iVar2 + 0x78);
 puVar6 = (undefined *)0x0;
 uVar5 = 8;
 if ((uVar1 & 0x40) == 0) {
  if ((*(ushort *)(iVar2 + 4) & 4) == 0) {
   uVar5 = 10;
  }
  uVar5 = uVar5 | 4;
 }
 if (*(int *)(param_1 + 0x10) == *(int *)(iVar3 + 0x2c)) {
  *(undefined4 *)(iVar3 + 0x68) = *(undefined4 *)(param_1 + 0x1c);
  *(undefined4 *)(iVar3 + 0x6c) = *(undefined4 *)(param_1 + 0x20);
  *(ushort *)(param_1 + 2) = *(ushort *)(param_1 + 2) & 0xfff1;
 }
 else if (((((*(ushort *)(iVar2 + 4) & 1) == 0) && ((uVar1 & 0x100) == 0)) &&
     ((uVar5 & uVar1) != 0)) && (*(int *)(param_1 + 0x38) != 0)) {
  puVar6 = sub_FFF745AD(param_1,param_3);
 }
 if ((param_2 == 0) && (puVar4 = *(undefined4 **)(param_1 + 0x38), puVar4 != (undefined4 *)0x0)) {
  if ((*(uint *)(param_1 + 0x10) & 0x80000000) != 0) {
   sub_FFF72526((int)puVar4);
  }
  sub_FFF724AE(puVar4);
  *(undefined4 *)(param_1 + 0x38) = 0;
  *(undefined4 *)(param_1 + 0x30) = 0;
  *(undefined4 *)(param_1 + 0x2c) = 0;
 }
 return puVar6;
}

/* @@ 0xFFF74720 sub_FFF74720 | 79B | ghidra | callers(1): sub_FFF7476F */
int sub_FFF74720(char *param_1,int param_2)
{
 char cVar1;
 int iVar2;
 int iVar3;
 int iVar4;
 cVar1 = '\0';
 for (iVar4 = param_2; iVar4 != 0; iVar4 = iVar4 / 10) {
  cVar1 = cVar1 + '\x01';
 }
 *param_1 = '~';
 iVar4 = 1;
 for (; param_1 = param_1 + 1, cVar1 != '\0'; cVar1 = cVar1 + -1) {
  iVar2 = param_2;
  for (iVar3 = 0; iVar3 < (int)(uint)(byte)(cVar1 - 1); iVar3 = iVar3 + 1) {
   iVar2 = iVar2 / 10;
  }
  *param_1 = (char)iVar2 + (char)(iVar2 / 10) * -10 + '0';
  iVar4 = iVar4 + 1;
 }
 return iVar4;
}

/* @@ 0xFFF7476F sub_FFF7476F | 140B | ghidra | callers(1): sub_FFF74EB4 */
void sub_FFF7476F(byte *param_1,byte *param_2,int param_3)
{
 byte bVar1;
 int iVar2;
 byte *pbVar3;
 byte *pbVar4;
 byte *pbVar5;
 int iVar6;
 int iVar7;
 int iVar8;
 int iVar9;
 byte abStack_20 [8];
 iVar2 = sub_FFF74720((char *)abStack_20,param_3);
 pbVar4 = abStack_20;
 iVar8 = 0;
 pbVar5 = param_2;
 while( true ) {
  iVar9 = iVar2 + iVar8;
  if (((*pbVar5 == 0) || (*pbVar5 == 0x2e)) || (iVar6 = sub_FFF7A5BE(pbVar5), 8 < iVar6 + iVar9))
  break;
  iVar8 = iVar8 + iVar6;
  pbVar5 = pbVar5 + iVar6;
 }
 pbVar3 = param_1;
 for (iVar6 = iVar8; iVar6 != 0; iVar6 = iVar6 + -1) {
  *pbVar3 = *param_2;
  pbVar3 = pbVar3 + 1;
  param_2 = param_2 + 1;
 }
 if ((*pbVar5 == 0) || (*pbVar5 == 0x2e)) {
  iVar6 = 0;
 }
 else {
  iVar6 = 8 - iVar9;
  if (iVar6 != 0) {
   pbVar3 = param_1 + iVar8;
   for (iVar7 = iVar6; iVar7 != 0; iVar7 = iVar7 + -1) {
    *pbVar3 = 0x5f;
    pbVar3 = pbVar3 + 1;
   }
  }
 }
 pbVar3 = param_1 + iVar8 + iVar6;
 for (; iVar2 != 0; iVar2 = iVar2 + -1) {
  *pbVar3 = *pbVar4;
  pbVar3 = pbVar3 + 1;
  pbVar4 = pbVar4 + 1;
 }
 for (; (*pbVar5 != 0 && (*pbVar5 != 0x2e)); pbVar5 = pbVar5 + iVar2) {
  iVar2 = sub_FFF7A5BE(pbVar5);
 }
 pbVar4 = param_1 + iVar6 + iVar9;
 iVar2 = -1;
 do {
  if (iVar2 == 0) {
   return;
  }
  bVar1 = *pbVar5;
  pbVar5 = pbVar5 + 1;
  *pbVar4 = bVar1;
  pbVar4 = pbVar4 + 1;
  iVar2 = iVar2 + -1;
 } while (bVar1 != 0);
 return;
}

/* @@ 0xFFF747FB sub_FFF747FB | 121B | ghidra | callers(2): sub_FFF74874, sub_FFF74A9C */
undefined * sub_FFF747FB(int *param_1,int param_2,int *param_3,int *param_4)
{
 int iVar1;
 undefined *puVar2;
 undefined1 *puVar3;
 int iVar4;
 int iVar5;
 int iVar6;
 iVar1 = param_1[0x1e];
 *param_3 = 0;
 iVar6 = (param_2 + -2 << (*(uint *)(iVar1 + 0x80) & 0x1f)) + *(int *)(iVar1 + 0x90);
 iVar5 = 1 << (*(uint *)(iVar1 + 0x80) & 0x1f);
 while( true ) {
  iVar5 = iVar5 + -1;
  if (iVar5 < 0) {
   *param_4 = iVar6;
   return *(undefined **)(iVar1 + 0x88);
  }
  if (*param_3 != 0) {
   sub_FFF7736E(param_3,0);
   sub_FFF72066(param_3);
  }
  puVar2 = sub_FFF7704D(param_1,iVar5 + iVar6,6,*(int *)(iVar1 + 0x88),param_3);
  if ((puVar2 != (undefined *)0x0) && (puVar2 != &DAT_ffffb9f3)) break;
  sub_FFF77385(param_3);
  puVar3 = (undefined1 *)param_3[1];
  for (iVar4 = param_3[2]; iVar4 != 0; iVar4 = iVar4 + -1) {
   *puVar3 = 0;
   puVar3 = puVar3 + 1;
  }
  sub_FFF773A0(param_3,0x400);
 }
 return puVar2;
}

/* @@ 0xFFF74874 sub_FFF74874 | 69B | ghidra | callers(1): sub_FFF748B9 */
undefined * sub_FFF74874(int param_1,uint param_2,int *param_3,int *param_4)
{
 int *piVar1;
 int iVar2;
 undefined *puVar3;
 uint local_10;
 piVar1 = *(int **)(param_1 + 0x34);
 iVar2 = piVar1[0x1e];
 *param_3 = 0;
 *param_4 = -1;
 if (*(int *)(param_1 + 0x10) == 0) {
  return &DAT_ffffb9ef;
 }
 puVar3 = sub_FFF72CBC(piVar1,param_1,param_2 >> (*(uint *)(iVar2 + 0x80) & 0x1f),1,&local_10);
 if (-1 < (int)puVar3) {
  puVar3 = sub_FFF747FB(piVar1,local_10,param_3,param_4);
 }
 return puVar3;
}

