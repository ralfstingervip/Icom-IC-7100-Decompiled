/* @@ 0x080369CC sub_80369CC | 3466B | ghidra | callers(0):  */
void sub_80369CC(void)
{
 undefined1 uVar1;
 byte extraout_r0;
 bool bVar2;
 byte extraout_r0_00;
 byte extraout_r0_01;
 byte extraout_r0_02;
 byte extraout_r0_03;
 byte extraout_r0_04;
 byte extraout_r0_05;
 char extraout_r0_06;
 char extraout_r0_07;
 char extraout_r0_08;
 char extraout_r0_09;
 uint *puVar3;
 uint extraout_r0_10;
 uint extraout_r0_11;
 int iVar4;
 byte bVar5;
 byte bVar6;
 undefined4 extraout_r2;
 undefined4 extraout_r2_00;
 undefined4 extraout_r2_01;
 undefined4 extraout_r2_02;
 undefined4 extraout_r2_03;
 undefined4 extraout_r2_04;
 undefined4 extraout_r2_05;
 undefined4 extraout_r2_06;
 undefined4 extraout_r2_07;
 undefined4 extraout_r2_08;
 undefined4 extraout_r2_09;
 undefined4 uVar7;
 uint uVar8;
 undefined4 extraout_r3;
 undefined4 extraout_r3_00;
 undefined4 extraout_r3_01;
 undefined4 extraout_r3_02;
 undefined4 extraout_r3_03;
 undefined4 extraout_r3_04;
 undefined4 extraout_r3_05;
 undefined4 extraout_r3_06;
 undefined4 uVar9;
 undefined4 extraout_r3_07;
 undefined4 extraout_r3_08;
 undefined4 extraout_r3_09;
 undefined **ppuVar10;
 int extraout_r3_10;
 char cVar11;
 uint uVar12;
 undefined *puVar13;
 int iVar14;
 undefined4 *puVar15;
 int iVar16;
 undefined1 *puVar17;
 undefined1 *puVar18;
 byte *pbVar19;
 byte *pbVar20;
 char cVar21;
 uint uVar22;
 uint uVar23;
 byte bStack_115;
 byte local_114 [3];
 byte local_111;
 byte local_110;
 byte local_10f;
 undefined2 local_10e;
 byte local_10c [4];
 byte *local_108;
 byte local_104;
 undefined1 local_103;
 undefined1 local_102;
 byte local_100;
 byte local_ff;
 byte local_fe;
 undefined1 local_fd;
 undefined1 *local_fc;
 undefined4 uStack_f8;
 byte bStack_f3;
 byte abStack_f2 [6];
 undefined *local_ec;
 byte local_e8 [16];
 undefined4 local_d8;
 uint local_90 [18];
 byte local_48 [36];
 uVar12 = 0x2a;
 local_114[0] = 0;
 local_114[1] = 0;
 local_48[0] = 0x31;
 local_48[1] = 0;
 local_48[2] = 0x32;
 local_48[3] = 0;
 local_48[4] = 0x33;
 local_48[5] = 0;
 local_48[6] = 0x41;
 local_48[7] = 0;
 local_48[8] = 0x34;
 local_48[9] = 0;
 local_48[10] = 0x35;
 local_48[0xb] = 0;
 local_48[0xc] = 0x36;
 local_48[0xd] = 0;
 local_48[0xe] = 0x42;
 local_48[0xf] = 0;
 local_48[0x10] = 0x37;
 local_48[0x11] = 0;
 local_48[0x12] = 0x38;
 local_48[0x13] = 0;
 local_48[0x14] = 0x39;
 local_48[0x15] = 0;
 local_48[0x16] = 0x43;
 local_48[0x17] = 0;
 local_48[0x18] = 0x2a;
 local_48[0x19] = 0;
 local_48[0x1a] = 0xf;
 local_48[0x1b] = 0;
 local_48[0x1c] = 0x23;
 local_48[0x1d] = 0;
 local_48[0x1e] = 0x44;
 local_48[0x1f] = 0;
 local_e8[0] = 1;
 local_e8[1] = 2;
 local_e8[2] = 3;
 local_e8[3] = 0xd;
 local_e8[4] = 4;
 local_e8[5] = 5;
 local_e8[6] = 6;
 local_e8[7] = 0xe;
 local_e8[8] = 7;
 local_e8[9] = 8;
 local_e8[10] = 9;
 local_e8[0xb] = 0xf;
 local_e8[0xc] = 10;
 local_e8[0xd] = 0xb;
 local_e8[0xe] = 0xc;
 local_e8[0xf] = 0x10;
 sub_80404A6(local_114 + 2,(undefined1 *)0x0,&local_111);
 local_fc = &DAT_2000106b;
 if (CONCAT11(DAT_2000106c,DAT_2000106b) < 0xad) {
  iVar14 = (uint)CONCAT11(DAT_2000106c,DAT_2000106b) * 0x14;
  uVar22 = (uint)(byte)(&DAT_0805b75d)[iVar14];
  puVar3 = *(uint **)(&UNK_0805b760 + iVar14 + (uint)local_111 * 8);
 }
 else {
  uVar22 = 1;
  puVar3 = *(uint **)(&DAT_0805c4d0 + (uint)local_111 * 8);
 }
 sub_80401BC(puVar3,(uint)local_114[2],0,0,0,uVar22);
 local_10e._1_1_ = 0xe;
 sub_802F0FA(0,0xe,0x14);
 sub_802F0FA(199,(uint)local_10e._1_1_,0x14);
 if (DAT_20001129 == 0x12) {
  uVar12 = 0x29;
 }
 local_110 = 2;
 local_10f = '\x0f';
 local_10e = 0x121b;
 local_10c[0] = 7;
 local_103 = 1;
 local_102 = 0;
 local_104 = 0;
 local_108 = &DAT_08036cec;
 sub_803AA9A(&local_110,uVar12,local_10c,(undefined4 *)0x0,'\0','\0');
 uVar12 = sub_802FD28(0x8036cf0,2);
 local_104 = (byte)uVar12;
 local_108 = &DAT_08036cf0;
 sub_802FD88((uint)local_10c[0],&DAT_08036cf0,uVar12,0,(char *)0x0);
 local_114[0] = (local_110 + ((byte)local_10e >> 1)) - (extraout_r0 >> 1);
 sub_8004F70(local_108,local_114,(int)(char)local_10f,(uint)local_10c[0],'\x01');
 local_103 = 0;
 if ((int)((uint)(byte)local_fc[5] << 0x18) < 0) {
  local_10c[0] = 3;
 }
 else {
  local_10c[0] = 7;
 }
 bVar5 = local_fc[4];
 uVar12 = (uint)bVar5;
 sub_803060C(&local_d8,0x46,0x20);
 cVar11 = local_fc[2];
 if (cVar11 == '\x01') {
  local_110 = 0x1e;
  local_10f = 0x12;
  local_10e = 0xc8a;
  sub_8030688(&local_d8,(undefined4 *)&DAT_20001072,0x46);
  uVar22 = 0;
  puVar13 = &DAT_20001044;
  puVar15 = &local_d8;
  puVar17 = &DAT_20001c00;
  if (DAT_200010b8 != 0) {
   do {
    sub_802FD88((uint)local_10c[0],puVar13 + 0x2e,1,0,(char *)0x0);
    uVar1 = *(undefined1 *)puVar15;
    if (uVar22 == uVar12 - DAT_20001f73) {
     if (local_fc[3] == '\x01') {
      uVar8 = 2;
      bVar5 = local_10e._1_1_ + local_10f;
      iVar14 = 1;
     }
     else {
      if (local_fc[3] != '\x02') goto LAB_08036bf0;
      iVar14 = 0;
      uVar8 = (uint)(byte)(local_10e._1_1_ + 2);
      bVar5 = local_10f - 1;
     }
     sub_802FBE8((uint)local_110,(uint)bVar5,extraout_r0_10 & 0xff,uVar8,iVar14);
    }
LAB_08036bf0:
    sub_8004BA0((uint)local_10c[0],local_114 + -4,1,&local_110,local_10f,'\0');
    puVar18 = puVar17 + 1;
    *puVar17 = uVar1;
    puVar17 = puVar17 + 2;
    *puVar18 = (char)extraout_r0_10;
    uVar22 = uVar22 + 1 & 0xff;
    puVar15 = (undefined4 *)((int)puVar15 + 1);
    puVar13 = puVar13 + 1;
   } while (uVar22 < DAT_200010b8);
  }
  if ((int)((uint)(byte)local_fc[6] << 0x18) < 0) {
   sub_802EEAC(0x1e,0x1e,0x42);
  }
  if ((int)((uint)(byte)local_fc[6] << 0x19) < 0) {
   sub_802EEAC(0x66,0x1e,0x42);
  }
  DAT_20001f73 = 0;
  DAT_20001f72 = (char)uVar22 + 1;
 }
 else if (cVar11 == '\0' || cVar11 == '\x02') {
  local_110 = 0x22;
  local_10f = 0x12;
  local_10e = 0xc84;
  if (DAT_20001f72 == 0) {
   sub_802FD88((uint)local_10c[0],&DAT_20001072 + DAT_20001f73,(uint)DAT_200010b8,0x84,
         (char *)(local_114 + 1));
   DAT_20001f72 = local_114[1];
  }
  uVar22 = (uint)DAT_20001f73;
  if ((int)uVar12 < (int)(DAT_20001f72 + uVar22 + -1)) {
   if (uVar22 < uVar12) {
    sub_802FD88((uint)local_10c[0],&DAT_20001072 + uVar22,(uint)DAT_200010b8,0x84,
          (char *)(local_114 + 1));
    uVar12 = (uint)local_114[1];
    uVar22 = (uint)DAT_20001f73;
    puVar13 = &DAT_20001044 + uVar22;
    puVar15 = &local_d8;
    for (iVar14 = 0; iVar14 < (int)uVar12; iVar14 = iVar14 + 1) {
     *(undefined *)puVar15 = puVar13[0x2e];
     if (uVar22 == 0x45) {
      uVar12 = iVar14 + 1;
      break;
     }
     uVar22 = uVar22 + 1;
     puVar13 = puVar13 + 1;
     puVar15 = (undefined4 *)((int)puVar15 + 1);
    }
   }
   else {
    if (uVar12 != 0) {
     if ((uVar12 < 2) || (bVar2 = sub_8030650(&DAT_20001070 + uVar12), !bVar2)) {
      uVar12 = 1;
     }
     else {
      uVar12 = 2;
     }
     DAT_20001f73 = bVar5 - (char)uVar12;
     sub_802FD88((uint)local_10c[0],&DAT_20001072 + DAT_20001f73,uVar12 + DAT_20001f72 & 0xff,
           0x84,(char *)(local_114 + 1));
     DAT_20001f72 = local_114[1];
     uVar22 = (uint)DAT_20001f73;
     puVar13 = &DAT_20001044 + uVar22;
     puVar15 = &local_d8;
     for (iVar14 = 0; iVar14 < (int)(uint)local_114[1]; iVar14 = iVar14 + 1) {
      *(undefined *)puVar15 = puVar13[0x2e];
      if ((int)(DAT_200010b8 - 1) <= (int)uVar22) break;
      puVar13 = puVar13 + 1;
      uVar22 = uVar22 + 1;
      puVar15 = (undefined4 *)((int)puVar15 + 1);
     }
     bVar5 = 0;
     pbVar20 = (byte *)&local_d8;
     pbVar19 = &DAT_20001c00;
     if (local_114[1] != 0) {
      do {
       bVar2 = sub_8030650(pbVar20);
       if (bVar2) {
        sub_802FD88((uint)local_10c[0],pbVar20,2,0,(char *)0x0);
        pbVar19[1] = extraout_r0_01;
        *pbVar19 = *pbVar20;
        pbVar19[3] = 0;
        pbVar19[2] = pbVar20[1];
       }
       else {
        sub_802FD88((uint)local_10c[0],pbVar20,1,0,(char *)0x0);
        pbVar19[1] = extraout_r0_02;
        *pbVar19 = *pbVar20;
       }
       bVar5 = bVar5 + 1;
       pbVar19 = pbVar19 + 2;
       pbVar20 = pbVar20 + 1;
      } while (bVar5 < DAT_20001f72);
     }
     sub_802FD88((uint)local_10c[0],(byte *)&local_d8,uVar12,0,(char *)0x0);
     bVar2 = sub_8030650(local_e8 + uVar12 + 0x10);
     if (bVar2) {
      uVar22 = 2;
     }
     else {
      uVar22 = 1;
     }
     sub_802FD88((uint)local_10c[0],local_e8 + uVar12 + 0x10,uVar22,0,(char *)0x0);
     if (local_fc[3] == '\x01') {
      uVar12 = 2;
      bVar6 = local_10e._1_1_ + local_10f;
      iVar14 = 1;
LAB_08036f08:
      sub_802FBE8((uint)extraout_r0_03 + (uint)local_110 & 0xff,(uint)bVar6,
            extraout_r0_11 & 0xff,uVar12,iVar14);
     }
     else if (local_fc[3] == '\x02') {
      iVar14 = 0;
      uVar12 = (uint)(byte)(local_10e._1_1_ + 2);
      bVar6 = local_10f - 1;
      goto LAB_08036f08;
     }
     sub_802FD88((uint)local_10c[0],(byte *)&local_d8,(uint)(byte)(bVar5 + 1),0x84,
           (char *)(local_114 + 1));
     sub_8004BA0((uint)local_10c[0],(byte *)&local_d8,(uint)local_114[1],&local_110,local_10f,
           '\0');
     goto LAB_08036fe0;
    }
    DAT_20001f73 = 0;
    sub_802FD88((uint)local_10c[0],&DAT_20001072,(uint)DAT_200010b8,0x84,(char *)(local_114 + 1)
         );
    uVar12 = (uint)local_114[1];
    if (uVar12 != 0) {
     puVar13 = &DAT_20001044 + DAT_20001f73;
     puVar15 = &local_d8;
     uVar22 = uVar12;
     do {
      *(undefined *)puVar15 = puVar13[0x2e];
      puVar13 = puVar13 + 1;
      uVar22 = uVar22 - 1;
      puVar15 = (undefined4 *)((int)puVar15 + 1);
     } while (uVar22 != 0);
    }
   }
  }
  else if (uVar12 < DAT_200010b8) {
   uVar22 = 0;
   sub_803060C(local_90,0x46,0x20);
   if (uVar12 < 0x45) {
    bVar2 = sub_8030650(&DAT_20001073 + uVar12);
    if (bVar2) {
     iVar14 = 2;
    }
    else {
     iVar14 = 1;
    }
   }
   else {
    iVar14 = 0;
   }
   while( true ) {
    uVar8 = (iVar14 + uVar12) - uVar22 & 0xff;
    *(undefined1 *)((int)local_90 + uVar22) = (&DAT_20001072)[uVar8];
    bVar6 = (char)uVar22 + 1;
    uVar23 = (uint)bVar6;
    sub_802FD88((uint)local_10c[0],(byte *)local_90,(uint)bVar6,0,(char *)0x0);
    if (0x84 < extraout_r0_00) break;
    if (uVar8 == 0) goto LAB_08036d42;
    uVar22 = uVar23 & 0xff;
   }
   uVar22 = (uint)(byte)((char)uVar22 - 1);
LAB_08036d42:
   DAT_20001f73 = (char)(iVar14 + uVar12) - (char)uVar22;
   uVar12 = uVar22 + 1 & 0xff;
   if (uVar12 != 0) {
    puVar15 = &local_d8;
    uVar8 = uVar12;
    uVar22 = uVar12;
    do {
     uVar22 = uVar22 - 1 & 0xff;
     *(undefined1 *)puVar15 = *(undefined1 *)((int)local_90 + uVar22);
     uVar8 = uVar8 - 1;
     puVar15 = (undefined4 *)((int)puVar15 + 1);
    } while (uVar8 != 0);
   }
  }
  else {
   sub_802FD88((uint)local_10c[0],&DAT_20001072 + uVar22,(uint)DAT_200010b8,0x84,
         (char *)(local_114 + 1));
   uVar12 = (uint)local_114[1];
   if (uVar12 != 0) {
    puVar13 = &DAT_20001044 + DAT_20001f73;
    puVar15 = &local_d8;
    uVar22 = uVar12;
    do {
     *(undefined *)puVar15 = puVar13[0x2e];
     puVar13 = puVar13 + 1;
     uVar22 = uVar22 - 1;
     puVar15 = (undefined4 *)((int)puVar15 + 1);
    } while (uVar22 != 0);
   }
  }
  DAT_20001f72 = (byte)uVar12;
  sub_803A2E0(&local_110,(uint)local_10c[0],(int)&local_d8,uVar12 & 0xff,bVar5,DAT_20001f73);
 }
LAB_08036fe0:
 if (DAT_20001129 == 0x13) {
  uVar12 = 0x29;
 }
 else {
  uVar12 = 0x2a;
 }
 local_110 = 0xab;
 local_10f = '\x0f';
 local_10e._0_1_ = 0x1b;
 local_10e._1_1_ = 0x12;
 local_10c[0] = 7;
 local_103 = 1;
 local_104 = 0;
 local_108 = &DAT_0803734c;
 sub_803AA9A(&local_110,uVar12,local_10c,(undefined4 *)0x0,'\0','\0');
 uVar12 = sub_802FD28(0x8037350,2);
 local_104 = (byte)uVar12;
 local_108 = &DAT_08037350;
 sub_802FD88((uint)local_10c[0],&DAT_08037350,uVar12,0,(char *)0x0);
 local_114[0] = (local_110 + ((byte)local_10e >> 1)) - (extraout_r0_04 >> 1);
 sub_8004F70(local_108,local_114,(int)(char)local_10f,(uint)local_10c[0],'\x01');
 if ((int)((uint)(byte)local_fc[5] << 0x19) < 0) {
  bVar5 = 3;
 }
 else {
  bVar5 = 7;
 }
 if (local_fc[2] == '\x02') {
  iVar14 = 0;
  pbVar20 = local_e8;
  pbVar19 = local_48;
  cVar11 = '\"';
  uVar7 = extraout_r2;
  uVar9 = extraout_r3;
  do {
   local_10e._1_1_ = '\x18';
   if (iVar14 == 3) {
    local_10e._1_1_ = '\x19';
   }
   iVar16 = 0;
   local_10f = cVar11;
   do {
    local_110 = (char)iVar16 * ((byte)local_10e - 1);
    if (iVar16 == 3) {
     local_10e._0_1_ = 0x25;
    }
    else {
     local_10e._0_1_ = 0x26;
    }
    local_100 = local_110 + 1;
    local_ff = local_10f + 6;
    local_fe = (byte)local_10e - 2;
    local_fd = 0xc;
    local_10c[0] = 3;
    local_103 = 1;
    local_104 = 1;
    local_108 = pbVar19;
    sub_803A48C(&local_110,0x26,uVar7,uVar9);
    sub_803A5D4(&local_100,local_10c,'\0');
    uVar7 = extraout_r2_08;
    uVar9 = extraout_r3_08;
    if (*pbVar20 == DAT_20001129) {
     sub_802FBE8((uint)(byte)(local_110 + 1),(uint)(byte)(local_10f + 1),
           (uint)(byte)((byte)local_10e - 2),(uint)(byte)(local_10e._1_1_ - 2),1);
     uVar7 = extraout_r2_09;
     uVar9 = extraout_r3_09;
    }
    iVar16 = iVar16 + 1;
    pbVar19 = pbVar19 + 2;
    pbVar20 = pbVar20 + 1;
   } while (iVar16 < 4);
   iVar14 = iVar14 + 1;
   cVar11 = cVar11 + '\x17';
  } while (iVar14 < 4);
 }
 else {
  local_10e = 0x1832;
  iVar14 = 0;
  uVar12 = 1;
  puVar13 = &DAT_20001044;
  do {
   local_10f = (char)iVar14 * (local_10e._1_1_ + -1) + '\"';
   if (iVar14 == 3) {
    local_10e = CONCAT11(local_10e._1_1_ + '\x01',(byte)local_10e);
   }
   iVar16 = 0;
   do {
    local_110 = (char)iVar16 * ((byte)local_10e + -1);
    local_100 = local_110 + 1;
    local_ff = local_10f + 6;
    local_fe = 0x30;
    local_fd = 0xc;
    local_103 = 1;
    pbVar20 = puVar13 + 0x75;
    iVar4 = sub_8040ECC(&aAb12,pbVar20,4);
    if (iVar4 == 0) {
     sub_803A48C(&local_110,0x26,extraout_r2_00,extraout_r3_00);
     sub_803060C(&uStack_f8,9,0x20);
     sub_8040EF8(&uStack_f8,(uint *)&DAT_08037788,9);
     local_10c[0] = 7;
     uVar22 = sub_8040F64(&DAT_08037788,9);
     local_104 = (byte)uVar22;
     local_108 = &DAT_08037788;
     pbVar20 = &DAT_08037788;
LAB_080371a2:
     sub_802FD88((uint)local_10c[0],pbVar20,(uint)local_104,0,(char *)0x0);
     local_104 = 2;
     local_108 = (byte *)&uStack_f8;
     local_100 = (local_100 + (local_fe >> 1)) - (extraout_r0_05 >> 1);
     local_114[0] = local_100;
     sub_8004BA0((uint)local_10c[0],local_108,2,&local_100,local_ff,'\0');
     local_104 = 1;
     local_108 = (byte *)((int)&uStack_f8 + 2);
     sub_802FD88((uint)local_10c[0],(byte *)((int)&uStack_f8 + 2),1,0,(char *)0x0);
     local_100 = extraout_r0_06 + local_114[0];
     local_114[0] = local_100;
     sub_8004BA0((uint)local_10c[0],local_108,(uint)local_104,&local_100,local_ff,'\0');
     local_104 = 2;
     local_108 = (byte *)((int)&uStack_f8 + 3);
     sub_802FD88((uint)local_10c[0],(byte *)((int)&uStack_f8 + 3),2,0,(char *)0x0);
     local_100 = extraout_r0_07 + local_114[0];
     local_114[0] = local_100;
     sub_8004F70(local_108,&local_100,(int)(char)local_ff,(uint)local_10c[0],'\0');
     local_104 = 1;
     local_108 = &bStack_f3;
     sub_802FD88((uint)local_10c[0],&bStack_f3,1,0,(char *)0x0);
     local_100 = extraout_r0_08 + local_114[0];
     local_114[0] = local_100;
     sub_8004BA0((uint)local_10c[0],local_108,(uint)local_104,&local_100,local_ff,'\0');
     local_104 = 2;
     local_108 = abStack_f2;
     sub_802FD88((uint)local_10c[0],abStack_f2,2,0,(char *)0x0);
     local_100 = extraout_r0_09 + local_114[0];
     local_114[0] = local_100;
     sub_8004BA0((uint)local_10c[0],local_108,(uint)local_104,&local_100,local_ff,'\0');
     uVar7 = extraout_r2_02;
     uVar9 = extraout_r3_02;
    }
    else {
     iVar4 = sub_8040ECC(&aAb12_0,pbVar20,4);
     if (iVar4 == 0) {
      sub_803A48C(&local_110,0x26,extraout_r2_01,extraout_r3_01);
      sub_803060C(&uStack_f8,9,0x20);
      sub_8040EF8(&uStack_f8,(uint *)&LAB_080377a4,9);
      local_10c[0] = 7;
      uVar22 = sub_8040F64(&LAB_080377a4,9);
      local_104 = (byte)uVar22;
      local_108 = &LAB_080377a4;
      pbVar20 = &LAB_080377a4;
      goto LAB_080371a2;
     }
     iVar4 = sub_8040ECC(&DAT_080375f8,pbVar20,2);
     if (iVar4 == 0) {
      local_ec = &DAT_0804ce64;
      sub_803A48C(&local_110,0x26,extraout_r2_03,extraout_r3_03);
      sub_803C078(local_110 + 0x14,local_10f + '\a',local_ec,0);
      uVar7 = extraout_r2_04;
      uVar9 = extraout_r3_04;
     }
     else {
      local_10c[0] = bVar5;
      uVar22 = sub_802FD28((int)pbVar20,8);
      local_104 = (byte)uVar22;
      local_108 = pbVar20;
      sub_803A48C(&local_110,0x26,extraout_r2_05,extraout_r3_05);
      sub_803A5D4(&local_100,local_10c,'\0');
      uVar7 = extraout_r2_06;
      uVar9 = extraout_r3_06;
     }
    }
    if (uVar12 == DAT_20001129) {
     sub_802FBE8((uint)(byte)(local_110 + 1),(uint)(byte)(local_10f + 1),
           (uint)(byte)((byte)local_10e - 2),(uint)(byte)(local_10e._1_1_ - 2),1);
     uVar7 = extraout_r2_07;
     uVar9 = extraout_r3_07;
    }
    iVar16 = iVar16 + 1;
    puVar13 = puVar13 + 8;
    uVar12 = uVar12 + 1;
   } while (iVar16 < 3);
   iVar14 = iVar14 + 1;
  } while (iVar14 < 4);
 }
 local_110 = 0x93;
 local_10f = 0x22;
 local_10e = 0x5e35;
 sub_803A48C(&local_110,0x26,uVar7,uVar9);
 local_102 = 0;
 if ((int)((uint)DAT_20001119 << 0x18) < 0) {
  local_103 = 1;
  uVar12 = sub_80310E4((uint *)&DAT_08037774,(uint *)&DAT_2000111a,3);
  if (uVar12 == 0) {
   local_10c[0] = 3;
  }
  else {
   uVar12 = sub_80310E4((uint *)&DAT_0803777c,(uint *)&DAT_2000111a,3);
   if (uVar12 == 0) {
    local_10c[0] = 3;
   }
   else if (DAT_20001126 == '\0') {
    local_10c[0] = 7;
   }
   else {
    local_10c[0] = 3;
   }
  }
  if ((int)((uint)DAT_20001119 << 0x1a) < 0) {
   local_110 = 0x93;
   local_10f = 0x22;
   local_10e = 0x1835;
   uVar12 = sub_802FD28(0x2000111a,6);
   local_104 = (byte)uVar12;
   local_108 = &DAT_2000111a;
   sub_803AA9A(&local_110,0x26,local_10c,(undefined4 *)0x0,'\0','\0');
   if (DAT_20001129 == 0x14) {
    sub_802FBE8(0x94,0x23,0x33,0x16,1);
   }
  }
  else {
   if (DAT_20001129 == 0x14) {
    uVar12 = 0x29;
   }
   else {
    uVar12 = 0x2a;
   }
   local_110 = 0x96;
   local_10f = 0x24;
   local_10e = 0x152f;
   uVar22 = sub_802FD28(0x2000111a,6);
   iVar14 = sub_8040ECC(&DAT_080378bc,&DAT_2000111a,uVar22);
   if (iVar14 == 0) {
    local_ec = &DAT_0804cde4;
    cVar21 = '\x05';
    cVar11 = '\x02';
    ppuVar10 = &local_ec;
    pbVar20 = (byte *)0x0;
   }
   else {
    uVar22 = sub_802FD28(0x2000111a,6);
    local_104 = (byte)uVar22;
    local_108 = &DAT_2000111a;
    cVar21 = '\0';
    cVar11 = '\0';
    ppuVar10 = (undefined **)0x0;
    pbVar20 = local_10c;
   }
   sub_803AA9A(&local_110,uVar12,pbVar20,ppuVar10,cVar11,cVar21);
  }
 }
 if (-1 < (int)((uint)DAT_20001119 << 0x19)) goto LAB_080376ce;
 local_103 = 1;
 uVar12 = sub_80310E4((uint *)&DAT_08037774,(uint *)&DAT_20001120,3);
 if (uVar12 == 0) {
LAB_08037604:
  local_10c[0] = 7;
 }
 else {
  uVar12 = sub_80310E4((uint *)&DAT_0803777c,(uint *)&DAT_20001120,3);
  if (uVar12 == 0) {
   local_10c[0] = 3;
  }
  else {
   if (DAT_20001127 == '\0') goto LAB_08037604;
   local_10c[0] = 3;
  }
 }
 if ((int)((uint)DAT_20001119 << 0x1b) < 0) {
  local_110 = 0x93;
  local_10f = 0x39;
  local_10e = 0x1835;
  uVar12 = sub_802FD28(0x20001120,6);
  local_104 = (byte)uVar12;
  local_108 = &DAT_20001120;
  sub_803AA9A(&local_110,0x26,local_10c,(undefined4 *)0x0,'\0','\0');
  if (DAT_20001129 == 0x15) {
   sub_802FBE8(0x94,0x3a,0x33,0x16,1);
  }
 }
 else {
  if (DAT_20001129 == 0x15) {
   uVar12 = 0x29;
  }
  else {
   uVar12 = 0x2a;
  }
  local_110 = 0x96;
  local_10f = 0x3b;
  local_10e = 0x152f;
  uVar22 = sub_802FD28(0x20001120,6);
  local_104 = (byte)uVar22;
  local_108 = &DAT_20001120;
  sub_803AA9A(&local_110,uVar12,local_10c,(undefined4 *)0x0,'\0','\0');
  if ((int)((uint)DAT_20001119 << 0x1c) < 0) {
   local_110 = 0x98;
   local_10f = 0x40;
   local_10e = 0;
   local_ec = &DAT_0804ce44;
   sub_803A74A(&local_110,&local_ec,0,extraout_r3_10);
  }
 }
LAB_080376ce:
 if (DAT_20001129 == 0x16) {
  uVar12 = 0x29;
 }
 else {
  uVar12 = 0x2a;
 }
 if ((local_fc[2] == '\x02') && (DAT_20001128 != '\0')) {
  local_104 = 2;
  local_108 = &DAT_080379d4;
 }
 else {
  local_104 = 3;
  local_108 = &DAT_080379d8;
 }
 local_110 = 0x96;
 local_10f = 0x52;
 local_10e = 0x152f;
 local_10c[0] = 3;
 local_103 = 1;
 sub_803AA9A(&local_110,uVar12,local_10c,(undefined4 *)0x0,'\0','\0');
 sub_803C0DE(0x96,0x69,0x2f,0x15,&LAB_0804bdcc,'\r','\x04');
 if (DAT_20001129 == 0x17) {
  sub_802FBE8(0x98,0x6b,0x2b,0x11,1);
  sub_802F002(0x96,0x69,0x2f,0x15);
 }
 return;
}

/* @@ 0x080377B0 sub_80377B0 | 266B | ghidra | callers(0):  */
void sub_80377B0(void)
{
 uint *puVar1;
 int iVar2;
 uint uVar3;
 byte local_70;
 byte local_6f [3];
 byte local_6c [4];
 ushort auStack_68 [42];
 sub_80404A6(local_6f,(undefined1 *)0x0,&local_70);
 if (CONCAT11(DAT_2000106c,DAT_2000106b) < 0xad) {
  iVar2 = (uint)CONCAT11(DAT_2000106c,DAT_2000106b) * 0x14;
  uVar3 = (uint)(byte)(&DAT_0805b75d)[iVar2];
  puVar1 = *(uint **)(&UNK_0805b760 + iVar2 + (uint)local_70 * 8);
 }
 else {
  uVar3 = 1;
  puVar1 = *(uint **)(&DAT_0805c4d0 + (uint)local_70 * 8);
 }
 sub_80401BC(puVar1,(uint)local_6f[0],1,(uint)DAT_2000106e,(uint)DAT_2000106d,uVar3);
 sub_8030688((undefined4 *)auStack_68,(undefined4 *)&DAT_2000106b,0x4f);
 local_6c[0] = 0;
 local_6c[1] = 0xf;
 local_6c[2] = 0xa5;
 local_6c[3] = 0x71;
 sub_803BD58(local_6c,4,(uint)local_70,auStack_68);
 sub_8040234((uint)DAT_2000106e,(uint)DAT_2000106d);
 if (DAT_200010b9 == '\x02') {
  sub_802FBE8(0xad,0x11,0x19,0x23,1);
  iVar2 = 0x27;
  uVar3 = 0xf;
 }
 else if (DAT_200010b9 == '\x03') {
  sub_802FBE8(0xad,0x3d,0x19,0x23,1);
  iVar2 = 0x27;
  uVar3 = 0x3b;
 }
 else {
  if (DAT_200010b9 != '\x04') {
   return;
  }
  sub_802FBE8(0xad,0x6b,0x19,0x13,1);
  iVar2 = 0x17;
  uVar3 = 0x69;
 }
 sub_802F002(0xab,uVar3,0x1d,iVar2);
 return;
}

/* @@ 0x080378C0 sub_80378C0 | 266B | ghidra | callers(0):  */
void sub_80378C0(void)
{
 uint *puVar1;
 int iVar2;
 uint uVar3;
 byte local_68;
 byte local_67 [3];
 byte local_64 [4];
 ushort auStack_60 [38];
 sub_80404A6(local_67,(undefined1 *)0x0,&local_68);
 if (CONCAT11(DAT_2000106c,DAT_2000106b) < 0xad) {
  iVar2 = (uint)CONCAT11(DAT_2000106c,DAT_2000106b) * 0x14;
  uVar3 = (uint)(byte)(&DAT_0805b75d)[iVar2];
  puVar1 = *(uint **)(&UNK_0805b760 + iVar2 + (uint)local_68 * 8);
 }
 else {
  uVar3 = 1;
  puVar1 = *(uint **)(&DAT_0805c4d0 + (uint)local_68 * 8);
 }
 sub_80401BC(puVar1,(uint)local_67[0],1,(uint)DAT_2000106e,(uint)DAT_2000106d,uVar3);
 sub_8030688((undefined4 *)auStack_60,(undefined4 *)&DAT_2000106b,0x4c);
 local_64[0] = 0;
 local_64[1] = 0xf;
 local_64[2] = 0xa5;
 local_64[3] = 0x71;
 sub_803BD58(local_64,5,(uint)local_68,auStack_60);
 sub_8040234((uint)DAT_2000106e,(uint)DAT_2000106d);
 if (DAT_200010b6 == '\x02') {
  sub_802FBE8(0xad,0x11,0x19,0x23,1);
  iVar2 = 0x27;
  uVar3 = 0xf;
 }
 else if (DAT_200010b6 == '\x03') {
  sub_802FBE8(0xad,0x3d,0x19,0x23,1);
  iVar2 = 0x27;
  uVar3 = 0x3b;
 }
 else {
  if (DAT_200010b6 != '\x04') {
   return;
  }
  sub_802FBE8(0xad,0x6b,0x19,0x13,1);
  iVar2 = 0x17;
  uVar3 = 0x69;
 }
 sub_802F002(0xab,uVar3,0x1d,iVar2);
 return;
}

/* @@ 0x080379DC sub_80379DC | 370B | ghidra | callers(0):  */
void sub_80379DC(void)
{
 uint *puVar1;
 undefined4 extraout_r2;
 undefined4 extraout_r3;
 int iVar2;
 uint uVar3;
 byte local_c8;
 byte local_c7 [3];
 byte local_c4 [8];
 undefined1 *local_bc;
 undefined1 local_b8;
 undefined1 local_b7;
 undefined1 local_b6;
 ushort auStack_b4 [82];
 sub_80404A6(local_c7,(undefined1 *)0x0,&local_c8);
 if (CONCAT11(DAT_2000106c,DAT_2000106b) < 0xad) {
  iVar2 = (uint)CONCAT11(DAT_2000106c,DAT_2000106b) * 0x14;
  uVar3 = (uint)(byte)(&DAT_0805b75d)[iVar2];
  puVar1 = *(uint **)(&UNK_0805b760 + iVar2 + (uint)local_c8 * 8);
 }
 else {
  uVar3 = 1;
  puVar1 = *(uint **)(&DAT_0805c4d0 + (uint)local_c8 * 8);
 }
 sub_80401BC(puVar1,(uint)local_c7[0],0,0,0,uVar3);
 local_c4[0] = 0xa1;
 local_c4[1] = 4;
 local_c4[2] = 0x1b;
 local_c4[3] = 10;
 local_c4[4] = 2;
 local_b7 = 0;
 local_b6 = 0;
 uVar3 = sub_802FD28(0x2000106d,4);
 local_b8 = (undefined1)uVar3;
 local_bc = &DAT_2000106d;
 sub_803B280((char *)local_c4,(int)(local_c4 + 4),(uint)DAT_20001071,1);
 local_c4[0] = 0;
 local_c4[1] = 0xf;
 local_c4[2] = 0xa5;
 local_c4[3] = 0x71;
 sub_803A48C(local_c4,0x26,extraout_r2,extraout_r3);
 sub_8030688((undefined4 *)auStack_b4,(undefined4 *)&DAT_2000106b,0xa0);
 local_c4[0] = 0;
 local_c4[1] = 0xf;
 local_c4[2] = 0xa5;
 local_c4[3] = 0x71;
 sub_803BD58(local_c4,6,(uint)local_c8,auStack_b4);
 sub_8040234((uint)DAT_20001073,(uint)DAT_20001072);
 if (DAT_2000110a == '\x02') {
  sub_802FBE8(0xad,0x11,0x19,0x23,1);
  iVar2 = 0x27;
  uVar3 = 0xf;
 }
 else if (DAT_2000110a == '\x03') {
  sub_802FBE8(0xad,0x3d,0x19,0x23,1);
  iVar2 = 0x27;
  uVar3 = 0x3b;
 }
 else {
  if (DAT_2000110a != '\x04') {
   return;
  }
  sub_802FBE8(0xad,0x6b,0x19,0x13,1);
  iVar2 = 0x17;
  uVar3 = 0x69;
 }
 sub_802F002(0xab,uVar3,0x1d,iVar2);
 return;
}

/* @@ 0x08037B4E sub_8037B4E | 360B | ghidra | callers(0):  */
void sub_8037B4E(void)
{
 uint *puVar1;
 undefined4 extraout_r2;
 undefined4 extraout_r3;
 int iVar2;
 uint uVar3;
 byte local_28;
 byte local_27;
 byte local_26;
 char acStack_25 [9];
 undefined1 local_1c [4];
 undefined1 *local_18;
 undefined1 local_14;
 undefined1 local_13;
 undefined1 local_12;
 sub_80404A6(&local_28,(undefined1 *)0x0,&local_27);
 if (CONCAT11(DAT_2000106c,DAT_2000106b) < 0xad) {
  iVar2 = (uint)CONCAT11(DAT_2000106c,DAT_2000106b) * 0x14;
  uVar3 = (uint)(byte)(&DAT_0805b75d)[iVar2];
  puVar1 = *(uint **)(&UNK_0805b760 + iVar2 + (uint)local_27 * 8);
 }
 else {
  uVar3 = 1;
  puVar1 = *(uint **)(&DAT_0805c4d0 + (uint)local_27 * 8);
 }
 sub_80401BC(puVar1,(uint)local_28,0,0,0,uVar3);
 acStack_25[1] = 0xa1;
 acStack_25[2] = 4;
 acStack_25[3] = 0x1b;
 acStack_25[4] = 10;
 local_1c[0] = 2;
 local_13 = 0;
 local_12 = 0;
 uVar3 = sub_802FD28(0x2000106d,4);
 local_14 = (undefined1)uVar3;
 local_18 = &DAT_2000106d;
 sub_803B280(acStack_25 + 1,(int)local_1c,(uint)DAT_20001071,1);
 acStack_25[1] = 0;
 acStack_25[2] = 0xf;
 acStack_25[3] = 0xa5;
 acStack_25[4] = 0x71;
 sub_803A48C((byte *)(acStack_25 + 1),0x26,extraout_r2,extraout_r3);
 sub_80404A6(&local_26,&local_28,&local_27);
 sub_803F40C((uint)DAT_20001072,(uint)local_26,(uint)local_28,(byte *)(acStack_25 + 5),acStack_25,
       &DAT_2000106b);
 sub_8040234((uint)DAT_20001073,(uint)DAT_20001072);
 if (DAT_200010bf == '\x02') {
  sub_802FBE8(0xad,0x11,0x19,0x23,1);
  iVar2 = 0x27;
  uVar3 = 0xf;
 }
 else if (DAT_200010bf == '\x03') {
  sub_802FBE8(0xad,0x3d,0x19,0x23,1);
  iVar2 = 0x27;
  uVar3 = 0x3b;
 }
 else {
  if (DAT_200010bf != '\x04') {
   return;
  }
  sub_802FBE8(0xad,0x6b,0x19,0x13,1);
  iVar2 = 0x17;
  uVar3 = 0x69;
 }
 sub_802F002(0xab,uVar3,0x1d,iVar2);
 return;
}

/* @@ 0x08037CB8 sub_8037CB8 | 824B | ghidra | callers(0):  */
void sub_8037CB8(void)
{
 int iVar1;
 byte bVar2;
 uint *puVar3;
 undefined1 uVar4;
 undefined4 extraout_r2;
 undefined *puVar5;
 undefined4 extraout_r2_00;
 undefined4 extraout_r3;
 undefined4 extraout_r3_00;
 uint uVar6;
 byte local_30 [5];
 byte local_2b [3];
 byte local_28 [4];
 char *local_24;
 undefined1 local_20;
 undefined1 local_1f;
 undefined1 local_1e;
 char acStack_1c [12];
 sub_80404A6(local_30 + 4,(undefined1 *)0x0,local_2b);
 if (CONCAT11(DAT_2000106c,DAT_2000106b) < 0xad) {
  iVar1 = (uint)CONCAT11(DAT_2000106c,DAT_2000106b) * 0x14;
  uVar6 = (uint)(byte)(&DAT_0805b75d)[iVar1];
  puVar3 = *(uint **)(&UNK_0805b760 + iVar1 + (uint)local_2b[0] * 8);
 }
 else {
  uVar6 = 1;
  puVar3 = *(uint **)(&DAT_0805c4d0 + (uint)local_2b[0] * 8);
 }
 sub_80401BC(puVar3,(uint)local_30[4],0,0,0,uVar6);
 sub_802F0FA(0,0xe,0x72);
 sub_802EEAC(1,0x7f,0xc6);
 sub_802F0FA(199,0xe,0x72);
 switch(DAT_2000106d) {
 case 0:
  sub_803C078(5,0x12,&DAT_08052644,0);
  sub_803C078(0xc,0x36,&DAT_0805232c,0);
  sub_803C078(0x7e,0x39,&DAT_08052334,0);
  local_30[0] = 0x47;
  local_30[1] = 0x5d;
  local_30[2] = 0x3a;
  local_30[3] = 0x18;
  sub_803A48C(local_30,0x2a,extraout_r2,extraout_r3);
  local_30[0] = 0x49;
  local_30[1] = 99;
  local_30[2] = 0x36;
  local_30[3] = 0xc;
  local_1e = 0;
  local_1f = 1;
  local_28[0] = 3;
  local_20 = 3;
  local_24 = "OUT";
  sub_803A5D4(local_30,local_28,'\0');
  if (DAT_20001070 == '\x01') {
   sub_802FBE8(0x49,0x5f,0x36,0x14,1);
   sub_802F002(0x47,0x5d,0x3a,0x18);
  }
  goto def_8037D50;
 case 1:
  sub_803C078(6,0x2f,&DAT_0805234c,0);
  sub_803C078(0x7e,0x36,&DAT_0805232c,0);
  uVar6 = (uint)DAT_2000106e;
  if (3 < uVar6) {
   uVar6 = 3;
  }
  sub_8030648((undefined4 *)acStack_1c,0xb);
  sub_80306A8((undefined4 *)acStack_1c,(undefined4 *)"Ready",6);
  for (; uVar6 != 0; uVar6 = uVar6 - 1) {
   sub_80306FE(acStack_1c,".");
  }
  local_30[0] = 0x4b;
  local_30[1] = 99;
  local_30[2] = 0x30;
  local_30[3] = 0xc;
  local_1e = 0;
  local_1f = 0;
  local_28[0] = 3;
  uVar6 = sub_802FD28((int)acStack_1c,0xb);
  local_20 = (undefined1)uVar6;
  local_24 = acStack_1c;
  sub_803A5D4(local_30,local_28,'\0');
  goto def_8037D50;
 case 2:
  sub_803C078(0xc,0x36,&DAT_0805232c,0);
  puVar5 = &DAT_08052344;
  uVar4 = 0x2d;
  bVar2 = 0x7e;
  break;
 case 3:
  sub_803C078(5,0x12,&DAT_08052644,0);
  sub_803C078(0xc,0x36,&DAT_0805232c,0);
  puVar5 = &DAT_08052334;
  uVar4 = 0x39;
  bVar2 = 0x7e;
  break;
 case 4:
  sub_803C078(6,0x2f,&DAT_0805234c,0);
  puVar5 = &DAT_0805232c;
  uVar4 = 0x36;
  bVar2 = 0x7e;
  break;
 case 5:
  local_30[0] = 0x3f;
  local_30[1] = 0x37;
  local_30[2] = 0x1d;
  local_30[3] = 0xc;
  local_1e = 0;
  local_1f = 0;
  local_28[0] = 3;
  local_20 = 4;
  local_24 = "Push";
  sub_803A5D4(local_30,local_28,'\0');
  puVar5 = &DAT_080525e0;
  uVar4 = 0x34;
  bVar2 = 0x62;
  break;
 case 6:
  if (DAT_2000106e != 0) {
   sub_803C078(0x25,0x27,&DAT_0805258c,0);
  }
  puVar5 = &DAT_0805233c;
  uVar4 = 0x3e;
  bVar2 = 0x5d;
  break;
 default:
  goto def_8037D50;
 }
 sub_803C078(bVar2,uVar4,puVar5,0);
def_8037D50:
 if ((DAT_2000106d < 2) || ((DAT_2000106d == 2 || DAT_2000106d == 3) || DAT_2000106d == 4)) {
  uVar6 = (uint)DAT_2000106f;
  if (3 < uVar6) {
   uVar6 = 3;
  }
  sub_803C078(0x52,0x3b,&UNK_08052474 + uVar6 * 8,0);
 }
 if ((DAT_2000106d == 2 || DAT_2000106d == 3) || (DAT_2000106d == 4 || DAT_2000106d == 5)) {
  sub_802EEAC(0x31,0x66,0x66);
  sub_802F0FA(0x31,0x66,6);
  sub_802EEAC(0x31,0x6b,0x66);
  sub_802F0FA(0x96,0x66,6);
  local_30[2] = DAT_2000106e;
  if (100 < DAT_2000106e) {
   local_30[2] = 100;
  }
  local_30[0] = 0x32;
  local_30[1] = 0x67;
  local_30[3] = 4;
  sub_803A48C(local_30,0x25,extraout_r2_00,extraout_r3_00);
 }
 return;
}

/* @@ 0x0803801C sub_803801C | 784B | ghidra | callers(0):  */
void sub_803801C(void)
{
 uint *puVar1;
 int iVar2;
 undefined4 extraout_r2;
 undefined4 extraout_r2_00;
 undefined4 extraout_r2_01;
 undefined4 extraout_r3;
 undefined4 extraout_r3_00;
 undefined4 extraout_r3_01;
 uint uVar3;
 byte local_40 [5];
 byte local_3b [3];
 byte local_38 [4];
 uint *local_34;
 undefined1 local_30;
 undefined1 local_2f;
 undefined1 local_2e;
 uint auStack_2c [6];
 sub_80404A6(local_3b,(undefined1 *)0x0,local_40 + 4);
 if (CONCAT11(DAT_2000106c,DAT_2000106b) < 0xad) {
  iVar2 = (uint)CONCAT11(DAT_2000106c,DAT_2000106b) * 0x14;
  uVar3 = (uint)(byte)(&DAT_0805b75d)[iVar2];
  puVar1 = *(uint **)(&UNK_0805b760 + iVar2 + (uint)local_40[4] * 8);
 }
 else {
  uVar3 = 1;
  puVar1 = *(uint **)(&DAT_0805c4d0 + (uint)local_40[4] * 8);
 }
 sub_80401BC(puVar1,(uint)local_3b[0],1,(uint)DAT_2000106e,(uint)DAT_2000106d,uVar3);
 local_40[0] = 0;
 local_40[1] = 0xf;
 local_40[2] = 0xa5;
 local_40[3] = 0x71;
 sub_803A48C(local_40,0x26,extraout_r2,extraout_r3);
 if (local_40[4] == 0) {
  local_38[0] = 3;
  local_30 = 0xb;
  local_34 = (uint *)0x8038344;
 }
 else {
  local_38[0] = 7;
  local_30 = 9;
  local_34 = (uint *)&DAT_08038350;
 }
 local_40[0] = 5;
 local_40[1] = 0x12;
 local_40[2] = 0x40;
 local_40[3] = 0xc;
 local_2f = 0;
 local_2e = 0;
 sub_803A5D4(local_40,local_38,'\0');
 local_40[0] = 0x20;
 local_40[1] = 0x23;
 local_40[2] = 0x66;
 local_40[3] = 7;
 sub_803A48C(local_40,0x26,extraout_r2_00,extraout_r3_00);
 local_40[2] = DAT_2000106f;
 if (100 < DAT_2000106f) {
  local_40[2] = 100;
 }
 local_40[0] = 0x21;
 local_40[1] = 0x24;
 local_40[3] = 5;
 sub_803A48C(local_40,0x25,extraout_r2_01,extraout_r3_01);
 local_40[0] = 0x20;
 local_40[1] = 0x2f;
 local_40[2] = 0x4b;
 local_40[3] = 0xc;
 local_2f = 0;
 local_2e = 0;
 local_38[0] = 3;
 uVar3 = sub_802FD28(0x20001070,10);
 local_30 = (undefined1)uVar3;
 local_34 = (uint *)&DAT_20001070;
 sub_803A5D4(local_40,local_38,'\0');
 if (DAT_2000108f != '\0') {
  local_40[0] = 0x20;
  local_40[1] = 0x3d;
  local_40[2] = 0x6e;
  local_40[3] = 0xc;
  local_2f = 0;
  local_2e = 0;
  sub_8030648(auStack_2c,0x15);
  if (local_40[4] == 0) {
   local_38[0] = 3;
   uVar3 = 7;
   puVar1 = (uint *)&DAT_0803835c;
  }
  else {
   local_38[0] = 7;
   uVar3 = 8;
   puVar1 = (uint *)&DAT_08038364;
  }
  sub_8040EF8(auStack_2c,puVar1,uVar3);
  uVar3 = sub_802FD28(0x20001084,0xb);
  iVar2 = sub_803071C(auStack_2c);
  sub_8030688((undefined4 *)((int)auStack_2c + iVar2),(undefined4 *)&DAT_20001084,uVar3);
  sub_80306FE((char *)auStack_2c,")");
  iVar2 = sub_803071C(auStack_2c);
  local_30 = (undefined1)iVar2;
  local_34 = auStack_2c;
  sub_803A5D4(local_40,local_38,'\0');
 }
 if (local_40[4] == 0) {
  local_38[0] = 3;
  local_30 = 9;
  local_34 = (uint *)0x803836c;
 }
 else {
  local_38[0] = 7;
  local_30 = 7;
  local_34 = (uint *)&DAT_08038378;
 }
 local_40[0] = 5;
 local_40[1] = 0x4e;
 local_40[2] = 0x38;
 local_40[3] = 0xc;
 local_2f = 0;
 local_2e = 0;
 sub_803A5D4(local_40,local_38,'\0');
 local_40[0] = 0x20;
 local_40[1] = 0x5c;
 local_40[2] = 0x4b;
 local_40[3] = 0xc;
 local_2f = 0;
 local_2e = 0;
 local_38[0] = 3;
 uVar3 = sub_802FD28(0x2000107a,10);
 local_30 = (undefined1)uVar3;
 local_34 = (uint *)&DAT_2000107a;
 sub_803A5D4(local_40,local_38,'\0');
 sub_8040234((uint)DAT_2000106e,(uint)DAT_2000106d);
 if (DAT_20001090 == '\x02') {
  sub_802FBE8(0xad,0x11,0x19,0x23,1);
  iVar2 = 0x27;
  uVar3 = 0xf;
 }
 else if (DAT_20001090 == '\x03') {
  sub_802FBE8(0xad,0x3d,0x19,0x23,1);
  iVar2 = 0x27;
  uVar3 = 0x3b;
 }
 else {
  if (DAT_20001090 != '\x04') {
   return;
  }
  sub_802FBE8(0xad,0x6b,0x19,0x13,1);
  iVar2 = 0x17;
  uVar3 = 0x69;
 }
 sub_802F002(0xab,uVar3,0x1d,iVar2);
 return;
}

/* @@ 0x08038380 sub_8038380 | 1140B | ghidra | callers(0):  */
void sub_8038380(void)
{
 uint *puVar1;
 byte *pbVar2;
 byte *pbVar3;
 uint uVar4;
 byte *pbVar5;
 uint uVar6;
 uint uVar7;
 int iVar8;
 byte local_34 [5];
 byte local_2f;
 char local_2e;
 byte local_2d;
 byte local_2c [4];
 uint *local_28;
 undefined1 local_24;
 undefined1 local_23;
 uint auStack_20 [4];
 sub_80404A6(local_34 + 4,(undefined1 *)0x0,&local_2f);
 if (CONCAT11(DAT_2000106c,DAT_2000106b) < 0xad) {
  iVar8 = (uint)CONCAT11(DAT_2000106c,DAT_2000106b) * 0x14;
  uVar7 = (uint)(byte)(&DAT_0805b75d)[iVar8];
  puVar1 = *(uint **)(&UNK_0805b760 + iVar8 + (uint)local_2f * 8);
 }
 else {
  uVar7 = 1;
  puVar1 = *(uint **)(&DAT_0805c4d0 + (uint)local_2f * 8);
 }
 sub_80401BC(puVar1,(uint)local_34[4],0,0,0,uVar7);
 sub_802F0FA(0,0xe,0x72);
 sub_802EEAC(1,0x7f,0xc6);
 sub_802F0FA(199,0xe,0x72);
 local_34[0] = 5;
 local_34[1] = 0x14;
 local_34[2] = 0xba;
 local_34[3] = 0xc;
 local_23 = 0;
 if (DAT_2000107d == '\0') {
  pbVar5 = (byte *)0x0;
  pbVar3 = local_34 + 4;
  pbVar2 = (byte *)0x0;
 }
 else {
  pbVar5 = &local_2f;
  pbVar3 = (byte *)0x0;
  pbVar2 = local_34 + 4;
 }
 sub_80404A6(pbVar2,pbVar3,pbVar5);
 local_2c[0] = local_34[4];
 uVar7 = sub_802FD28(0x2000106d,0x10);
 local_24 = (undefined1)uVar7;
 local_28 = (uint *)&DAT_2000106d;
 sub_803E4F4(0,0,local_2c,(uint)local_34[2],&local_2d,&local_2e);
 sub_803A65E(local_34,local_2c,'\0',(uint)local_2d,local_2e);
 local_34[0] = 10;
 local_34[1] = 0x24;
 local_34[2] = 0x30;
 local_23 = 0;
 local_2c[0] = 7;
 uVar7 = sub_802FD28(0x2000107e,8);
 local_24 = (undefined1)uVar7;
 local_28 = (uint *)&DAT_2000107e;
 sub_803A5D4(local_34,local_2c,'\0');
 local_34[0] = 0x4e;
 local_34[1] = 0x24;
 local_34[2] = 0x58;
 local_23 = 0;
 local_2c[0] = 3;
 uVar7 = sub_802FD28(0x20001086,8);
 local_24 = (undefined1)uVar7;
 local_28 = (uint *)&DAT_20001086;
 sub_803A5D4(local_34,local_2c,'\0');
 local_34[0] = 0xb;
 local_34[1] = 0x34;
 local_34[2] = 0x1e;
 local_34[3] = 10;
 local_23 = 0;
 local_2c[0] = 2;
 uVar7 = sub_802FD28(0x2000108e,5);
 local_24 = (undefined1)uVar7;
 local_28 = (uint *)&DAT_2000108e;
 sub_803A5D4(local_34,local_2c,'\0');
 local_34[3] = 0xc;
 local_2c[0] = 3;
 local_34[0] = 0x46;
 local_34[1] = 0x34;
 local_34[2] = 0x20;
 local_23 = 2;
 sub_803060C(auStack_20,0xc,0x20);
 sub_8030688(auStack_20,(undefined4 *)&DAT_20001093,4);
 uVar7 = sub_802FD28((int)auStack_20,0xc);
 local_24 = (undefined1)uVar7;
 local_28 = auStack_20;
 sub_803A5D4(local_34,local_2c,'\0');
 local_34[0] = 0x66;
 local_34[1] = 0x34;
 local_34[2] = 0x30;
 local_23 = 0;
 sub_803060C(auStack_20,0xc,0x20);
 sub_8030688(auStack_20,(undefined4 *)&DAT_20001097,7);
 uVar7 = sub_802FD28((int)auStack_20,0xc);
 local_24 = (undefined1)uVar7;
 local_28 = auStack_20;
 sub_803A5D4(local_34,local_2c,'\0');
 local_34[0] = 0x9c;
 local_34[1] = 0x34;
 local_34[2] = 0x23;
 local_23 = 0;
 local_2c[0] = 3;
 uVar7 = sub_802FD28(0x2000109e,4);
 local_24 = (undefined1)uVar7;
 local_28 = (uint *)&DAT_2000109e;
 sub_803A5D4(local_34,local_2c,'\0');
 local_34[0] = 0x4e;
 local_34[1] = 0x52;
 local_34[2] = 0x1e;
 local_23 = 2;
 if (local_2f == 1) {
  local_2c[0] = 7;
  local_24 = 5;
  local_28 = (uint *)&DAT_080387f4;
 }
 else {
  local_2c[0] = 3;
  local_24 = 4;
  local_28 = (uint *)&aDst;
 }
 sub_803A5D4(local_34,local_2c,'\0');
 local_34[0] = 0x6e;
 local_34[1] = 0x52;
 local_34[2] = 0x3a;
 local_23 = 0;
 local_2c[0] = 3;
 uVar7 = sub_802FD28(0x200010a4,7);
 local_24 = (undefined1)uVar7;
 local_28 = (uint *)&DAT_200010a4;
 sub_803A5D4(local_34,local_2c,'\0');
 local_34[0] = 0x4a;
 local_34[1] = 0x62;
 local_34[2] = 0x22;
 local_23 = 2;
 if (local_2f == 1) {
  local_2c[0] = 7;
  local_28 = (uint *)&LAB_08038804;
 }
 else {
  local_2c[0] = 3;
  local_28 = (uint *)&LAB_0803880c;
 }
 local_24 = 5;
 sub_803A5D4(local_34,local_2c,'\0');
 local_34[0] = 0x6e;
 local_34[1] = 0x62;
 local_34[2] = 0x24;
 local_23 = 0;
 local_2c[0] = 3;
 uVar7 = sub_802FD28(0x200010ab,5);
 local_24 = (undefined1)uVar7;
 local_28 = (uint *)&DAT_200010ab;
 sub_803A5D4(local_34,local_2c,'\0');
 uVar7 = (uint)DAT_200010a2;
 if ((int)(uVar7 << 0x18) < 0) {
  if (((int)(uVar7 << 0x19) < 0) && (uVar4 = (uVar7 & 0x3f) >> 4, uVar4 != 0)) {
   if (uVar4 == 1) {
    iVar8 = 0;
    uVar7 = (uVar7 & 0x7f) >> 6;
    uVar6 = (DAT_200010a3 & 0xf) + 1;
    uVar4 = (DAT_200010a3 >> 4) + 1;
   }
   else {
    if (uVar4 != 2) goto LAB_080387b0;
    iVar8 = 1;
    uVar7 = (uVar7 & 0x7f) >> 6;
    uVar6 = (DAT_200010a3 & 0xf) + 1;
    uVar4 = (DAT_200010a3 >> 4) + 1;
   }
  }
  else {
   iVar8 = 0;
   uVar7 = (uVar7 & 0x7f) >> 6;
   uVar6 = (uint)(byte)((DAT_200010a3 & 0xf) + 1);
   uVar4 = 0;
  }
  sub_802E7BC(7,0x43,uVar4,uVar6,uVar7,iVar8);
 }
LAB_080387b0:
 sub_803C0DE(0xa6,0x65,0x1f,0x18,&LAB_0804bdcc,'\x06','\x05');
 if (DAT_200010b0 == '\x02') {
  sub_802FBE8(0xa8,0x67,0x1b,0x14,1);
  sub_802F002(0xa6,0x65,0x1f,0x18);
 }
 return;
}

/* @@ 0x08038814 sub_8038814 | 294B | ghidra | callers(0):  */
void sub_8038814(void)
{
 uint *puVar1;
 int iVar2;
 undefined4 extraout_r2;
 undefined4 extraout_r3;
 uint uVar3;
 byte local_20;
 byte local_1f;
 char cStack_1e;
 byte abStack_1d [9];
 sub_80404A6(&local_20,(undefined1 *)0x0,&local_1f);
 if (CONCAT11(DAT_2000106c,DAT_2000106b) < 0xad) {
  iVar2 = (uint)CONCAT11(DAT_2000106c,DAT_2000106b) * 0x14;
  uVar3 = (uint)(byte)(&DAT_0805b75d)[iVar2];
  puVar1 = *(uint **)(&UNK_0805b760 + iVar2 + (uint)local_1f * 8);
 }
 else {
  uVar3 = 1;
  puVar1 = *(uint **)(&DAT_0805c4d0 + (uint)local_1f * 8);
 }
 sub_80401BC(puVar1,(uint)local_20,1,(uint)DAT_2000106e,(uint)DAT_2000106d,uVar3);
 abStack_1d[1] = 0;
 abStack_1d[2] = 0xf;
 abStack_1d[3] = 0xa5;
 abStack_1d[4] = 0x71;
 sub_803A48C(abStack_1d + 1,0x26,extraout_r2,extraout_r3);
 sub_80404A6((undefined1 *)0x0,&local_20,(undefined1 *)0x0);
 if (local_1f == 1) {
  iVar2 = 7;
 }
 else {
  iVar2 = 3;
 }
 sub_80400F0((uint)DAT_20001090,iVar2,(uint)local_20,abStack_1d,&cStack_1e,&DAT_2000106b);
 sub_8040234((uint)DAT_2000106e,(uint)DAT_2000106d);
 if (DAT_200010c3 == '\x02') {
  sub_802FBE8(0xad,0x11,0x19,0x23,1);
  iVar2 = 0x27;
  uVar3 = 0xf;
 }
 else if (DAT_200010c3 == '\x03') {
  sub_802FBE8(0xad,0x3d,0x19,0x23,1);
  iVar2 = 0x27;
  uVar3 = 0x3b;
 }
 else {
  if (DAT_200010c3 != '\x04') {
   return;
  }
  sub_802FBE8(0xad,0x6b,0x19,0x13,1);
  iVar2 = 0x17;
  uVar3 = 0x69;
 }
 sub_802F002(0xab,uVar3,0x1d,iVar2);
 return;
}

/* @@ 0x08038958 sub_8038958 | 1904B | ghidra | callers(0):  */
void sub_8038958(void)
{
 uint *puVar1;
 int iVar2;
 uint uVar3;
 undefined *puVar4;
 undefined4 extraout_r2;
 int iVar5;
 undefined4 extraout_r3;
 undefined **ppuVar6;
 uint uVar7;
 byte local_6c [8];
 undefined1 *local_64;
 undefined1 local_60;
 undefined1 local_5f;
 byte local_5c;
 char local_5b;
 byte local_5a;
 byte local_59;
 undefined *local_58;
 byte local_54 [4];
 undefined *local_50;
 byte local_4c;
 undefined1 local_4b;
 byte local_48 [4];
 undefined *local_44;
 undefined1 local_40;
 undefined1 local_3f;
 undefined1 local_3c [40];
 sub_80404A6(&local_5c,(undefined1 *)0x0,&local_59);
 if (CONCAT11(DAT_2000106c,DAT_2000106b) < 0xad) {
  iVar2 = (uint)CONCAT11(DAT_2000106c,DAT_2000106b) * 0x14;
  uVar7 = (uint)(byte)(&DAT_0805b75d)[iVar2];
  puVar1 = *(uint **)(&UNK_0805b760 + iVar2 + (uint)local_59 * 8);
 }
 else {
  uVar7 = 1;
  puVar1 = *(uint **)(&DAT_0805c4d0 + (uint)local_59 * 8);
 }
 sub_80401BC(puVar1,(uint)local_5c,1,(uint)CONCAT11(DAT_20001070,DAT_2000106f),
       (uint)CONCAT11(DAT_2000106e,DAT_2000106d),uVar7);
 sub_802F0FA(0,0xe,0x72);
 sub_802EEAC(1,0x7f,0xc6);
 sub_802F0FA(199,0xe,0x72);
 if (DAT_20001071 == '\0') {
  local_6c[0] = 0x19;
  local_6c[1] = 0x13;
  local_6c[2] = 0x3c;
  local_6c[3] = 0xc;
  local_5f = 2;
  local_6c[4] = 7;
  uVar7 = sub_802FD28(0x20001072,10);
  local_60 = (undefined1)uVar7;
  local_64 = &DAT_20001072;
  sub_803A5D4(local_6c,local_6c + 4,'\0');
  local_6c[0] = 0x67;
  local_6c[1] = 0x13;
  local_6c[2] = 0x30;
  local_5f = 2;
  local_6c[4] = 7;
  uVar7 = sub_802FD28(0x2000107c,8);
  local_60 = (undefined1)uVar7;
  local_64 = &DAT_2000107c;
  sub_803A5D4(local_6c,local_6c + 4,'\0');
  local_6c[0] = 0x13;
  local_6c[1] = 0x23;
  local_6c[2] = 0x3c;
  local_5f = 2;
  local_6c[4] = 7;
  uVar7 = sub_802FD28(0x20001084,0xb);
  local_60 = (undefined1)uVar7;
  local_64 = &DAT_20001084;
  sub_803A5D4(local_6c,local_6c + 4,'\0');
  local_6c[0] = 0x67;
  local_6c[1] = 0x23;
  local_6c[2] = 0x24;
  local_5f = 0;
  local_6c[4] = 7;
  uVar7 = sub_802FD28(0x2000108f,6);
  local_60 = (undefined1)uVar7;
  local_64 = &DAT_2000108f;
  sub_803A5D4(local_6c,local_6c + 4,'\0');
  local_6c[0] = 0x91;
  local_6c[1] = 0x23;
  local_6c[2] = 0xc;
  local_5f = 0;
  local_6c[4] = 7;
  uVar7 = sub_802FD28(0x20001095,2);
  local_60 = (undefined1)uVar7;
  local_64 = &DAT_20001095;
 }
 else {
  local_6c[0] = 0x19;
  local_6c[1] = 0x13;
  local_6c[2] = 0x72;
  local_5f = 0;
  local_6c[4] = 7;
  uVar7 = sub_802FD28(0x20001072,0x13);
  local_60 = (undefined1)uVar7;
  local_64 = &DAT_20001072;
 }
 sub_803A5D4(local_6c,local_6c + 4,'\0');
 if (DAT_20001097 == '\x01') {
  puVar4 = &DAT_0804d098;
LAB_08038b82:
  sub_803C078(0x1c,0x32,puVar4,0);
 }
 else if (DAT_20001097 == '\x02') {
  puVar4 = &DAT_0804d0a0;
  goto LAB_08038b82;
 }
 sub_802EEAC(0x31,0x34,0x66);
 sub_802F0FA(0x31,0x34,7);
 sub_802EEAC(0x31,0x3a,0x66);
 sub_802F0FA(0x96,0x34,7);
 local_6c[2] = DAT_20001099;
 if (100 < DAT_20001099) {
  local_6c[2] = 100;
 }
 local_6c[0] = 0x32;
 local_6c[1] = 0x35;
 local_6c[3] = 5;
 sub_803A48C(local_6c,0x25,extraout_r2,extraout_r3);
 uVar7 = sub_80310E4((uint *)&DAT_200010a2,(uint *)&DAT_08038f74,3);
 if (uVar7 == 0) {
  local_6c[0] = 0x50;
  local_6c[1] = 0x3d;
  local_6c[2] = 0x1e;
  local_5f = 2;
  local_6c[4] = 7;
  uVar7 = sub_802FD28(0x2000109a,8);
  local_60 = (undefined1)uVar7;
  local_64 = &DAT_2000109a;
  sub_803A5D4(local_6c,local_6c + 4,'\0');
  local_6c[0] = 0x70;
  local_6c[1] = 0x3d;
  local_6c[2] = 6;
  local_5f = 1;
  local_6c[4] = 7;
  local_60 = 1;
  local_64 = &DAT_08038f70;
  sub_803A5D4(local_6c,local_6c + 4,'\0');
  local_6c[0] = 0x78;
  local_6c[2] = 0x1e;
 }
 else {
  uVar7 = sub_80310E4((uint *)&DAT_200010a2,(uint *)&DAT_08038f78,1);
  if (uVar7 == 0) {
   local_6c[0] = 0x38;
   local_6c[1] = 0x3d;
   local_6c[2] = 0x2a;
   local_5f = 2;
   local_6c[4] = 7;
   uVar7 = sub_802FD28(0x2000109a,8);
   local_60 = (undefined1)uVar7;
   local_64 = &DAT_2000109a;
   sub_803A5D4(local_6c,local_6c + 4,'\0');
   local_6c[0] = 100;
   local_6c[1] = 0x3d;
   local_6c[2] = 6;
   local_5f = 1;
   local_6c[4] = 7;
   local_60 = 1;
   local_64 = &DAT_08038f70;
   sub_803A5D4(local_6c,local_6c + 4,'\0');
   local_6c[0] = 0x6c;
   local_6c[2] = 0x2a;
  }
  else {
   local_6c[0] = 0x2c;
   local_6c[1] = 0x3d;
   local_6c[2] = 0x30;
   local_5f = 2;
   local_6c[4] = 7;
   uVar7 = sub_802FD28(0x2000109a,8);
   local_60 = (undefined1)uVar7;
   local_64 = &DAT_2000109a;
   sub_803A5D4(local_6c,local_6c + 4,'\0');
   local_6c[0] = 0x5e;
   local_6c[1] = 0x3d;
   local_6c[2] = 6;
   local_5f = 1;
   local_6c[4] = 7;
   local_60 = 1;
   local_64 = &DAT_08038f70;
   sub_803A5D4(local_6c,local_6c + 4,'\0');
   local_6c[0] = 0x66;
   local_6c[2] = 0x30;
  }
 }
 local_6c[1] = 0x3d;
 local_5f = 2;
 local_6c[4] = 7;
 uVar7 = sub_802FD28(0x200010a2,8);
 local_60 = (undefined1)uVar7;
 local_64 = &DAT_200010a2;
 sub_803A5D4(local_6c,local_6c + 4,'\0');
 local_6c[0] = 0xf;
 local_6c[1] = 0x6b;
 local_6c[2] = 0x18;
 local_5f = 2;
 local_6c[4] = 7;
 uVar7 = sub_802FD28(0x200010aa,4);
 local_60 = (undefined1)uVar7;
 local_64 = &DAT_200010aa;
 sub_803A5D4(local_6c,local_6c + 4,'\0');
 local_6c[0] = 0x29;
 local_6c[1] = 0x6b;
 local_6c[2] = 0x78;
 local_3f = 0;
 local_48[0] = 7;
 uVar7 = sub_802FD28(0x200010c1,0xd);
 local_40 = (undefined1)uVar7;
 local_44 = &DAT_200010c1;
 if (DAT_200010ae == '\0') {
  sub_803E4F4(0,0,local_48,(uint)local_6c[2],&local_5a,&local_5b);
  sub_803A65E(local_6c,local_48,'\0',(uint)local_5a,local_5b);
 }
 else {
  sub_80404A6((undefined1 *)0x0,&local_5c,(undefined1 *)0x0);
  local_54[0] = local_5c;
  local_4b = 0;
  uVar7 = sub_802FD28(0x200010af,0x12);
  local_4c = (byte)uVar7;
  local_50 = &DAT_200010af;
  sub_8030648((undefined4 *)local_3c,0x22);
  local_3c[0] = 0x28;
  sub_8030688((undefined4 *)(local_3c + 1),(undefined4 *)&DAT_200010af,(uint)local_4c);
  local_3c[local_4c + 1] = 0x29;
  iVar2 = sub_803071C((uint *)local_3c);
  local_4c = (byte)iVar2;
  local_50 = local_3c;
  sub_803E570(0,0,local_48,local_54,(uint)local_6c[2],&local_5a,&local_5b);
  sub_803A6F0(local_6c,local_48,local_54,'\0',(uint)local_5a,local_5b);
 }
 local_6c[0] = 3;
 local_6c[1] = 0x4c;
 local_6c[2] = 0x1f;
 local_6c[3] = 0x15;
 local_58 = &DAT_0804d018;
 sub_803AA9A(local_6c,0x2a,(byte *)0x0,&local_58,'\t','\x05');
 local_6c[0] = 0x2b;
 local_6c[1] = 0x4c;
 local_6c[2] = 0x1f;
 local_6c[3] = 0x15;
 local_58 = &DAT_0804d020;
 sub_803AA9A(local_6c,0x2a,(byte *)0x0,&local_58,'\t','\x05');
 local_6c[0] = 0x4d;
 local_6c[1] = 0x4c;
 local_6c[2] = 0x2e;
 local_6c[3] = 0x15;
 if (DAT_20001098 == '\0') {
  ppuVar6 = (undefined **)0x0;
 }
 else {
  if (DAT_20001098 == '\x01') {
   local_58 = &DAT_0804d040;
  }
  else {
   local_58 = &DAT_0804d048;
  }
  ppuVar6 = &local_58;
 }
 sub_803AA9A(local_6c,0x2a,(byte *)0x0,ppuVar6,'\x12','\x05');
 local_6c[0] = 0x7e;
 local_6c[1] = 0x4c;
 local_6c[2] = 0x1f;
 local_6c[3] = 0x15;
 local_58 = &DAT_0804d030;
 sub_803AA9A(local_6c,0x2a,(byte *)0x0,&local_58,'\n','\x05');
 local_6c[0] = 0xa6;
 local_6c[1] = 0x4c;
 local_6c[2] = 0x1f;
 local_6c[3] = 0x15;
 local_58 = &DAT_0804d038;
 sub_803AA9A(local_6c,0x2a,(byte *)0x0,&local_58,'\t','\x05');
 sub_803C0DE(0xa6,0x65,0x1f,0x18,&LAB_0804bdcc,'\x06','\x05');
 if (DAT_200010ce == '\a') {
  sub_802FBE8(0xa8,0x67,0x1b,0x14,1);
  iVar2 = 0x18;
  uVar7 = 0x65;
 }
 else {
  if (DAT_200010ce == '\x02') {
   sub_802FBE8(5,0x4e,0x1b,0x11,1);
   iVar2 = 0x15;
   iVar5 = 0x1f;
   uVar7 = 0x4c;
   uVar3 = 3;
   goto LAB_080390ce;
  }
  if (DAT_200010ce == '\x03') {
   sub_802FBE8(0x2d,0x4e,0x1b,0x11,1);
   iVar2 = 0x15;
   iVar5 = 0x1f;
   uVar7 = 0x4c;
   uVar3 = 0x2b;
   goto LAB_080390ce;
  }
  if (DAT_200010ce == '\x04') {
   sub_802FBE8(0x4f,0x4e,0x2a,0x11,1);
   iVar2 = 0x15;
   iVar5 = 0x2e;
   uVar7 = 0x4c;
   uVar3 = 0x4d;
   goto LAB_080390ce;
  }
  if (DAT_200010ce == '\x05') {
   sub_802FBE8(0x80,0x4e,0x1b,0x11,1);
   iVar2 = 0x15;
   iVar5 = 0x1f;
   uVar7 = 0x4c;
   uVar3 = 0x7e;
   goto LAB_080390ce;
  }
  if (DAT_200010ce != '\x06') {
   return;
  }
  sub_802FBE8(0xa8,0x4e,0x1b,0x11,1);
  iVar2 = 0x15;
  uVar7 = 0x4c;
 }
 iVar5 = 0x1f;
 uVar3 = 0xa6;
LAB_080390ce:
 sub_802F002(uVar3,uVar7,iVar5,iVar2);
 return;
}

