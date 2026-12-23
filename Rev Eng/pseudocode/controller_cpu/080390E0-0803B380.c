/* @@ 0x080390E0 sub_80390E0 | 1768B | ghidra | callers(0):  */
void sub_80390E0(void)
{
 byte bVar1;
 uint *puVar2;
 undefined1 uVar3;
 undefined1 uVar4;
 undefined *puVar5;
 undefined4 extraout_r2;
 undefined4 extraout_r2_00;
 undefined4 extraout_r2_01;
 undefined4 extraout_r2_02;
 int iVar6;
 undefined1 uVar7;
 undefined4 extraout_r3;
 undefined4 extraout_r3_00;
 undefined4 extraout_r3_01;
 int extraout_r3_02;
 undefined4 extraout_r3_03;
 int extraout_r3_04;
 int iVar8;
 uint uVar9;
 bool bVar10;
 char cVar11;
 uint uVar12;
 char cVar13;
 byte local_2c;
 char local_2b;
 byte local_2a;
 undefined1 local_29;
 byte local_28;
 char local_27;
 byte local_26;
 byte local_25;
 byte local_24 [4];
 char *local_20;
 undefined1 local_1c;
 undefined1 local_1b;
 undefined *local_18;
 uVar9 = 0x2a;
 sub_80404A6(&local_28,(undefined1 *)0x0,&local_25);
 if (CONCAT11(DAT_2000106c,DAT_2000106b) < 0xad) {
  iVar6 = (uint)CONCAT11(DAT_2000106c,DAT_2000106b) * 0x14;
  uVar12 = (uint)(byte)(&DAT_0805b75d)[iVar6];
  puVar2 = *(uint **)(&UNK_0805b760 + iVar6 + (uint)local_25 * 8);
 }
 else {
  uVar12 = 1;
  puVar2 = *(uint **)(&DAT_0805c4d0 + (uint)local_25 * 8);
 }
 sub_80401BC(puVar2,(uint)local_28,0,0,0,uVar12);
 sub_802F0FA(0,0xe,0x72);
 sub_802EEAC(1,0x7f,0xc6);
 sub_802F0FA(199,0xe,0x72);
 local_2c = 10;
 local_2b = 0x13;
 local_2a = 0xb4;
 local_29 = 0xc;
 local_1b = 0;
 sub_80404A6((undefined1 *)0x0,&local_28,(undefined1 *)0x0);
 local_24[0] = local_28;
 uVar12 = sub_802FD28(0x2000106d,0x13);
 local_1c = (undefined1)uVar12;
 local_20 = &DAT_2000106d;
 sub_803E4F4(0,0,local_24,(uint)local_2a,&local_26,&local_27);
 sub_803A65E(&local_2c,local_24,'\0',(uint)local_26,local_27);
 if (DAT_20001080 == '\x01') {
  puVar5 = &DAT_0804d098;
 }
 else if (DAT_20001080 == '\x02') {
  puVar5 = &DAT_0804d0a0;
 }
 else {
  if (DAT_20001080 != '\x03') goto LAB_0803920e;
  puVar5 = &DAT_0804d0a8;
 }
 sub_803C078(0x1f,0x27,puVar5,0);
LAB_0803920e:
 sub_802EEAC(0x35,0x29,0x66);
 sub_802F0FA(0x35,0x29,7);
 sub_802EEAC(0x35,0x2f,0x66);
 sub_802F0FA(0x9a,0x29,7);
 local_2a = DAT_20001081;
 if (100 < DAT_20001081) {
  local_2a = 100;
 }
 local_2c = 0x36;
 local_2b = 0x2a;
 local_29 = 5;
 sub_803A48C(&local_2c,0x25,extraout_r2,extraout_r3);
 if (DAT_20001082 == '\x01') {
  local_2c = 0x54;
  local_2b = 0x32;
  local_2a = 0x1e;
  local_1b = 2;
  local_24[0] = 7;
  uVar12 = sub_802FD28(0x20001083,5);
  local_1c = (undefined1)uVar12;
  local_20 = &DAT_20001083;
  sub_803A5D4(&local_2c,local_24,'\0');
  local_2c = 0x74;
  local_2b = 0x32;
  local_2a = 6;
  local_1b = 1;
  local_24[0] = 7;
  local_1c = 1;
  local_20 = "/";
  sub_803A5D4(&local_2c,local_24,'\0');
 }
 local_2c = 0x7c;
 local_2b = 0x32;
 local_2a = 0x1e;
 local_1b = 2;
 local_24[0] = 7;
 uVar12 = sub_802FD28(0x20001088,5);
 local_1c = (undefined1)uVar12;
 local_20 = &DAT_20001088;
 sub_803A5D4(&local_2c,local_24,'\0');
 local_2c = 0x10;
 local_2b = 0x3f;
 local_2a = 0x11;
 local_29 = 10;
 local_1b = 1;
 local_24[0] = 2;
 local_1c = 3;
 local_20 = "REC";
 sub_803A5D4(&local_2c,local_24,'\0');
 local_2c = 0xd;
 local_2b = 0x48;
 local_2a = 0x17;
 local_1b = 1;
 local_24[0] = 2;
 local_1c = 5;
 local_20 = "Level";
 sub_803A5D4(&local_2c,local_24,'\0');
 sub_803C078(0x2b,0x4d,&DAT_0804d180,0);
 local_2c = 0x2b;
 if (DAT_2000108d != 0) {
  bVar1 = 0;
  do {
   sub_803C078(local_2c,0x45,&DAT_0804d18c,0);
   local_2c = local_2c + 2;
   bVar1 = bVar1 + 1;
  } while (bVar1 < DAT_2000108d);
 }
 if (DAT_2000108e != '\0') {
  sub_803C078(DAT_2000108e * '\x02' + 0x29,0x45,&DAT_0804d18c,0);
 }
 if (DAT_20001095 == '\x06') {
  uVar9 = 0x29;
 }
 local_2c = 0xa6;
 local_2b = 0x38;
 local_2a = 0x1f;
 local_29 = 0x18;
 local_24[0] = 2;
 local_1b = 1;
 local_1c = 0;
 local_20 = "";
 sub_803AA9A(&local_2c,uVar9,local_24,(undefined4 *)0x0,'\0','\0');
 local_2c = 0xa8;
 local_2b = 0x3b;
 local_2a = 0x1b;
 local_29 = 10;
 local_24[0] = 2;
 local_1b = 1;
 local_1c = 3;
 local_20 = "MIC";
 bVar10 = DAT_20001095 != '\x06';
 if (bVar10) {
  sub_803A5D4(&local_2c,local_24,'\0');
 }
 else {
  sub_803A5D4(&local_2c,local_24,'\x01');
 }
 local_1c = 4;
 local_20 = "GAIN";
 local_2b = 0x44;
 local_2c = 0xa8;
 sub_803A5D4(&local_2c,local_24,!bVar10);
 if (DAT_2000108f == '\0') {
  local_2c = 0x11;
  local_2b = 0x5d;
  local_2a = 0x26;
  local_29 = 0x17;
  local_18 = &DAT_0804d0f8;
  sub_803AA9A(&local_2c,0x2a,(byte *)0x0,&local_18,'\x0e','\x06');
  local_2c = 0x3f;
  local_2b = 0x5d;
  local_2a = 0x26;
  local_29 = 0x17;
  local_18 = &DAT_0804d100;
  sub_803AA9A(&local_2c,0x2a,(byte *)0x0,&local_18,'\x0f','\x06');
  local_2c = 0x6d;
  local_2b = ']';
  local_2a = 0x26;
  local_29 = 0x17;
  local_18 = &DAT_0804d108;
  sub_803AA9A(&local_2c,0x2a,(byte *)0x0,&local_18,'\x0e','\x06');
  cVar13 = '\x05';
  cVar11 = '\x06';
  uVar7 = 0x18;
  uVar4 = 0x1f;
  uVar3 = 0x65;
  bVar1 = 0xa6;
 }
 else {
  sub_802EEAC(5,0x53,0xc0);
  sub_802F0FA(5,0x53,0x2a);
  sub_802EEAC(5,0x7c,0xc0);
  sub_802F0FA(0xc4,0x53,0x2a);
  local_2c = 0x3b;
  local_2b = 0x58;
  local_2a = 0x2e;
  local_1b = 1;
  local_29 = 10;
  local_24[0] = 2;
  local_1c = 8;
  local_20 = "MIC GAIN";
  sub_803A5D4(&local_2c,local_24,'\0');
  local_2c = 0x45;
  local_2b = 0x6e;
  local_2a = 0x1a;
  local_1b = 1;
  local_24[0] = 2;
  uVar9 = sub_802FD28(0x20001091,4);
  local_1c = (undefined1)uVar9;
  local_20 = &DAT_20001091;
  sub_803A5D4(&local_2c,local_24,'\0');
  sub_802EEAC(0x31,100,0x42);
  sub_802F0FA(0x31,100,7);
  sub_802EEAC(0x31,0x6a,0x42);
  sub_802F0FA(0x72,100,7);
  local_2a = DAT_20001090;
  if (0x40 < DAT_20001090) {
   local_2a = 0x40;
  }
  local_2c = 0x32;
  local_2b = 0x65;
  local_29 = 5;
  sub_803A48C(&local_2c,0x25,extraout_r2_00,extraout_r3_00);
  local_2c = 0x11;
  local_2b = ']';
  local_2a = 0x1d;
  local_29 = 0x17;
  sub_803A48C(&local_2c,0x2a,extraout_r2_01,extraout_r3_01);
  local_2c = local_2c - 3;
  local_2b = local_2b + '\x06';
  local_18 = &DAT_0804cefc;
  sub_803A74A(&local_2c,&local_18,0,extraout_r3_02);
  local_2c = 0x76;
  local_2b = ']';
  local_2a = 0x1d;
  local_29 = 0x17;
  sub_803A48C(&local_2c,0x2a,extraout_r2_02,extraout_r3_03);
  local_2c = local_2c - 3;
  local_2b = local_2b + '\x06';
  local_18 = &DAT_0804cef4;
  sub_803A74A(&local_2c,&local_18,0,extraout_r3_04);
  cVar13 = '\x03';
  cVar11 = '\x04';
  uVar7 = 0x14;
  uVar4 = 0x1b;
  uVar3 = 0x66;
  bVar1 = 0xa7;
 }
 sub_803C0DE(bVar1,uVar3,uVar4,uVar7,&LAB_0804bdcc,cVar11,cVar13);
 if (DAT_2000108f == '\0') {
  if (DAT_20001095 == '\x05') {
   sub_802FBE8(0xa8,0x67,0x1b,0x14,1);
   iVar8 = 0x18;
   iVar6 = 0x1f;
   uVar12 = 0x65;
   uVar9 = 0xa6;
  }
  else if (DAT_20001095 == '\x03') {
   sub_802FBE8(0x41,0x5f,0x22,0x13,1);
   iVar8 = 0x17;
   iVar6 = 0x26;
   uVar12 = 0x5d;
   uVar9 = 0x3f;
  }
  else if (DAT_20001095 == '\x02') {
   sub_802FBE8(0x13,0x5f,0x22,0x13,1);
   iVar8 = 0x17;
   iVar6 = 0x26;
   uVar12 = 0x5d;
   uVar9 = 0x11;
  }
  else {
   if (DAT_20001095 != '\x04') {
    return;
   }
   sub_802FBE8(0x6f,0x5f,0x22,0x13,1);
   iVar8 = 0x17;
   iVar6 = 0x26;
   uVar12 = 0x5d;
   uVar9 = 0x6d;
  }
 }
 else if (DAT_20001095 == '\b') {
  sub_802FBE8(0x13,0x5f,0x19,0x13,1);
  iVar8 = 0x17;
  iVar6 = 0x1d;
  uVar12 = 0x5d;
  uVar9 = 0x11;
 }
 else if (DAT_20001095 == '\a') {
  sub_802FBE8(0x78,0x5f,0x19,0x13,1);
  iVar8 = 0x17;
  iVar6 = 0x1d;
  uVar12 = 0x5d;
  uVar9 = 0x76;
 }
 else {
  if (DAT_20001095 != '\n') {
   return;
  }
  sub_802FBE8(0xa9,0x68,0x17,0x10,1);
  iVar8 = 0x14;
  iVar6 = 0x1b;
  uVar12 = 0x66;
  uVar9 = 0xa7;
 }
 sub_802F002(uVar9,uVar12,iVar6,iVar8);
 return;
}

/* @@ 0x080397F8 sub_80397F8 | 20B | ghidra | callers(0):  */
void sub_80397F8(void)
{
 int in_r3;
 byte local_10 [4];
 undefined *local_c [2];
 local_c[0] = &DAT_08050a74;
 local_10[0] = 0x38;
 local_10[1] = 0x1d;
 local_10[2] = 0;
 local_10[3] = 0;
 sub_803A74A(local_10,local_c,0,in_r3);
 return;
}

/* @@ 0x08039818 sub_8039818 | 42B | ghidra | callers(0):  */
void sub_8039818(void)
{
 int in_r3;
 byte local_10 [4];
 undefined *local_c [2];
 local_c[0] = &DAT_08050b18;
 local_10[0] = 0x3d;
 local_10[1] = 0x4f;
 local_10[2] = 0;
 local_10[3] = 0;
 sub_803A74A(local_10,local_c,0,in_r3);
 return;
}

/* @@ 0x08039842 sub_8039842 | 480B | ghidra | callers(0):  */
void sub_8039842(void)
{
 uint uVar1;
 byte local_20 [8];
 undefined1 *local_18;
 undefined1 local_14;
 undefined1 local_13;
 undefined1 local_12;
 if (DAT_2000106b == '\x01') {
  sub_80397F8();
 }
 if (DAT_2000106c == '\x01') {
  sub_8039818();
 }
 if (DAT_2000106d == 1) {
  if (DAT_2000106c != '\x01') {
   return;
  }
  local_20[0] = 0;
  local_20[1] = 0x6c;
  local_20[2] = 200;
  local_20[3] = 0x10;
  local_12 = 0;
  local_13 = 1;
  local_20[4] = 4;
  uVar1 = sub_802FD28(0x2000106e,0x21);
  local_14 = (undefined1)uVar1;
  local_18 = &DAT_2000106e;
 }
 else {
  if (DAT_2000106d == 0) {
   return;
  }
  if (DAT_2000106d == 3) {
   if (DAT_2000106c == '\x01') {
    sub_802EEAC(4,0x6a,0xc0);
    sub_802EEAC(4,0x6b,0xc0);
    local_20[0] = 0;
    local_20[1] = 0x6d;
    local_20[2] = 200;
    local_20[3] = 0xc;
    local_12 = 0;
    local_13 = 1;
    local_20[4] = 3;
    uVar1 = sub_802FD28(0x2000106e,0x21);
    local_14 = (undefined1)uVar1;
    local_18 = &DAT_2000106e;
    sub_803A5D4(local_20,local_20 + 4,'\0');
    sub_802EEAC(4,0x7a,0xc0);
    sub_802EEAC(4,0x7b,0xc0);
    return;
   }
   return;
  }
  if (DAT_2000106d < 3) {
   if (DAT_2000106c != '\x01') {
    return;
   }
   if (DAT_200010b0 == '\0') {
    local_20[4] = 7;
   }
   else {
    local_20[4] = 3;
   }
   local_20[0] = 0;
   local_20[1] = 0x6f;
   local_20[2] = 200;
   local_20[3] = 0xc;
   local_12 = 0;
   local_13 = 1;
   uVar1 = sub_802FD28(0x2000106e,0x21);
   local_14 = (undefined1)uVar1;
   local_18 = &DAT_2000106e;
  }
  else {
   if (DAT_2000106d != 4) {
    return;
   }
   if (DAT_2000106c != '\x01') {
    return;
   }
   local_20[0] = 4;
   local_20[1] = 0x67;
   local_20[2] = 0xc0;
   local_20[3] = 0xc;
   local_12 = 0;
   local_13 = 0;
   local_20[4] = 7;
   uVar1 = sub_802FD28(0x2000106e,0x21);
   local_14 = (undefined1)uVar1;
   local_18 = &DAT_2000106e;
   sub_803A5D4(local_20,local_20 + 4,'\0');
   local_20[0] = 4;
   local_20[1] = 0x74;
   local_20[2] = 0xc0;
   local_20[3] = 0xc;
   local_12 = 0;
   local_13 = 0;
   local_20[4] = 7;
   uVar1 = sub_802FD28(0x2000108f,0x21);
   local_14 = (undefined1)uVar1;
   local_18 = &DAT_2000108f;
  }
 }
 sub_803A5D4(local_20,local_20 + 4,'\0');
 return;
}

/* @@ 0x08039A28 sub_8039A28 | 652B | ghidra | callers(0):  */
void sub_8039A28(void)
{
 uint *puVar1;
 undefined **ppuVar2;
 char cVar3;
 int iVar4;
 undefined **ppuVar5;
 byte bVar6;
 int iVar7;
 uint uVar8;
 byte local_5c;
 char local_5b;
 undefined1 local_5a;
 undefined1 local_59;
 byte local_58;
 byte local_57 [3];
 byte local_54 [4];
 uint *local_50;
 undefined1 local_4c;
 undefined1 local_4b;
 undefined1 local_4a;
 undefined *local_48;
 undefined *puStack_44;
 undefined *puStack_40;
 undefined *puStack_3c;
 undefined1 *puStack_38;
 undefined *puStack_34;
 undefined *puStack_30;
 undefined4 uStack_2c;
 local_48 = &DAT_08067124;
 puStack_44 = &DAT_080670d0;
 puStack_40 = &DAT_080670d4;
 puStack_3c = &DAT_080670d8;
 puStack_38 = &aRtty;
 puStack_34 = &DAT_080670c8;
 puStack_30 = &DAT_080670cc;
 uStack_2c = 0;
 sub_80404A6(&local_58,(undefined1 *)0x0,local_57);
 if (CONCAT11(DAT_2000106c,DAT_2000106b) < 0x104) {
  iVar4 = (uint)CONCAT11(DAT_2000106c,DAT_2000106b) * 0x20;
  uVar8 = (uint)(byte)(&DAT_080559aa)[iVar4];
  puVar1 = *(uint **)(&UNK_080559b0 + iVar4 + (uint)local_57[0] * 8);
 }
 else {
  uVar8 = 0;
  puVar1 = *(uint **)(&DAT_08057a10 + (uint)local_57[0] * 8);
 }
 sub_80401BC(puVar1,(uint)local_58,0,0,0,uVar8);
 sub_802F0FA(0,0xf,0x71);
 sub_802F0FA(0x54,0xf,0x71);
 sub_802F0FA(0xa8,0xf,0x71);
 sub_802EEAC(0,0xf,0xa9);
 sub_802EEAC(0,0x2b,0xa9);
 sub_802EEAC(0,0x47,0xa9);
 sub_802EEAC(0,99,0xa9);
 sub_802EEAC(0,0x7f,0xa9);
 ppuVar2 = &local_48;
 cVar3 = '\x18';
 iVar4 = 4;
 do {
  bVar6 = 0x1c;
  iVar7 = 2;
  ppuVar5 = ppuVar2;
  do {
   puVar1 = (uint *)*ppuVar5;
   if (puVar1 != (uint *)0x0) {
    local_59 = 0xc;
    local_54[0] = 3;
    local_4b = 0;
    local_4a = 0;
    local_5c = bVar6;
    local_5b = cVar3;
    uVar8 = sub_803071C(puVar1);
    local_4c = (undefined1)uVar8;
    local_50 = puVar1;
    sub_802FD88((uint)local_54[0],(byte *)puVar1,uVar8 & 0xff,0,(char *)0x0);
    sub_803A5D4(&local_5c,local_54,'\0');
   }
   bVar6 = bVar6 + 0x54;
   ppuVar5 = ppuVar5 + 1;
   iVar7 = iVar7 + -1;
  } while (iVar7 != 0);
  cVar3 = cVar3 + '\x1c';
  ppuVar2 = ppuVar2 + 2;
  iVar4 = iVar4 + -1;
 } while (iVar4 != 0);
 local_5c = 5;
 local_5b = 0x14;
 local_5a = 0x13;
 local_59 = 0x13;
 sub_8040120(&local_5c,(uint)(DAT_2000106d >> 7),(uint)(DAT_2000106e == '\x01'));
 local_5c = 0x59;
 local_5b = 0x14;
 sub_8040120(&local_5c,(DAT_2000106d & 0xf) >> 3,(uint)(DAT_2000106e == '\x05'));
 local_5c = 5;
 local_5b = 0x30;
 sub_8040120(&local_5c,(DAT_2000106d & 0x7f) >> 6,(uint)(DAT_2000106e == '\x02'));
 local_5c = 0x59;
 local_5b = 0x30;
 sub_8040120(&local_5c,(DAT_2000106d & 7) >> 2,(uint)(DAT_2000106e == '\x06'));
 local_5c = 5;
 local_5b = 0x4c;
 sub_8040120(&local_5c,(DAT_2000106d & 0x3f) >> 5,(uint)(DAT_2000106e == '\x03'));
 local_5c = 0x59;
 local_5b = 0x4c;
 sub_8040120(&local_5c,(DAT_2000106d & 3) >> 1,(uint)(DAT_2000106e == '\a'));
 local_5c = 5;
 local_5b = 0x68;
 sub_8040120(&local_5c,(DAT_2000106d & 0x1f) >> 4,(uint)(DAT_2000106e == '\x04'));
 sub_803C0DE(0xab,0x69,0x1d,0x17,&LAB_0804bdcc,'\x05','\x04');
 if (DAT_2000106e == '\b') {
  sub_802FBE8(0xad,0x6b,0x19,0x13,1);
  sub_802F002(0xab,0x69,0x1d,0x17);
 }
 return;
}

/* @@ 0x08039CD4 sub_8039CD4 | 462B | hexrays | callers(0):  | strings: RF Power; Auto Power OFF */
int sub_8039CD4()
{
 const char *v0; // r0
 char v1; // r0
 char v2; // r0
 char v3; // r0
 char *v4; // r0
 int (*v5)(); // r0
 char v7; // [sp+0h] [bp-20h] BYREF
 char v8; // [sp+1h] [bp-1Fh]
 char v9; // [sp+2h] [bp-1Eh]
 char v10[4]; // [sp+4h] [bp-1Ch] BYREF
 char *v11; // [sp+8h] [bp-18h]
 char v12; // [sp+Ch] [bp-14h]
 char v13; // [sp+Dh] [bp-13h]
 char v14; // [sp+Eh] [bp-12h]
 char v15; // [sp+10h] [bp-10h] BYREF
 sub_80404A6(0, 0, &v15);
 v14 = 0;
 if ( byte_2000106B == 1 )
 {
  v12 = 3;
  v0 = (const char *)sub_8039EAC;
 }
 else if ( byte_2000106B == 2 )
 {
  v12 = 8;
  v0 = "RF Power";
 }
 else if ( v15 == 1 )
 {
  v12 = 9;
  v0 = (const char *)&unk_803A46C;
 }
 else
 {
  v12 = 14;
  v0 = "Auto Power OFF";
 }
 v11 = (char *)v0;
 v7 = 0;
 v8 = 41;
 v9 = -56;
 v13 = 1;
 v10[0] = 4;
 sub_803A5D4(&v7, v10, 0);
 v14 = 0;
 if ( byte_2000106B == 1 )
 {
  v7 = 0;
  v8 = 68;
  v9 = -56;
  v13 = 1;
  v10[0] = 4;
  sub_802FD28((int)&byte_2000106C, 7);
  v12 = v1;
  v11 = &byte_2000106C;
  return sub_803A5D4(&v7, v10, 0);
 }
 if ( byte_2000106B == 2 )
 {
  v7 = 0;
  v8 = 68;
  v9 = -56;
  v13 = 1;
  v10[0] = 4;
  sub_802FD28((int)&byte_2000106C, 4);
  v12 = v2;
  v11 = &byte_2000106C;
  return sub_803A5D4(&v7, v10, 0);
 }
 if ( v15 == 1 )
  v3 = 78;
 else
  v3 = 70;
 v7 = v3;
 v8 = 68;
 v9 = 27;
 v13 = 2;
 v10[0] = 4;
 if ( byte_2000106C == 1 )
 {
  v12 = 2;
  v4 = (char *)&unk_803A10C;
LABEL_27:
  v11 = v4;
  sub_803A5D4(&v7, v10, 0);
  goto LABEL_28;
 }
 if ( byte_2000106C )
 {
  if ( byte_2000106C == 3 )
  {
   v12 = 2;
   v4 = (char *)&unk_803A114;
  }
  else if ( (unsigned __int8)byte_2000106C >= 3u )
  {
   if ( byte_2000106C != 4 )
    goto LABEL_28;
   v12 = 3;
   v4 = (char *)&unk_803A118;
  }
  else
  {
   v12 = 2;
   v4 = (char *)&unk_803A110;
  }
  goto LABEL_27;
 }
LABEL_28:
 v13 = 0;
 if ( v15 == 1 )
 {
  v7 = 105;
  v8 = 71;
  v9 = 12;
  v10[0] = 7;
  v12 = 2;
  v5 = (int (*)())&unk_803A124;
 }
 else
 {
  v7 = 97;
  v8 = 68;
  v9 = 28;
  v10[0] = 4;
  v12 = 3;
  v5 = sub_803A128;
 }
 v11 = (char *)v5;
 return sub_803A5D4(&v7, v10, 0);
}

/* @@ 0x08039EAC sub_8039EAC | 4B | hexrays | callers(0):  */
int __fastcall sub_8039EAC(int a1)
{
 return sub_8039EB0(a1, loc_8039FF8);
}

/* @@ 0x08039EB0 sub_8039EB0 | 602B | hexrays | callers(0):  */
unsigned __int8 *sub_8039EB0()
{
 int v0; // r0
 char v1; // r0
 char v2; // r0
 char v3; // r0
 char v4; // r0
 char v5; // r0
 unsigned __int8 *result; // r0
 int v7; // [sp+Ch] [bp-24h] BYREF
 unsigned __int8 v8; // [sp+10h] [bp-20h] BYREF
 _BYTE v9[3]; // [sp+11h] [bp-1Fh] BYREF
 int v10; // [sp+14h] [bp-1Ch] BYREF
 void *v11; // [sp+18h] [bp-18h]
 int v12; // [sp+1Ch] [bp-14h]
 v7 = 0;
 v10 = 0;
 v11 = 0;
 v12 = 0;
 sub_80404A6(&v8, 0, v9);
 if ( (unsigned __int16)((unsigned __int8)byte_20001156 + ((unsigned __int8)byte_20001157 << 8)) < 0xADu )
  v0 = *((_DWORD *)&unk_805B75C
    + 1280 * (unsigned __int8)byte_20001157
    + 5 * (unsigned __int8)byte_20001156
    + 2 * v9[0]
    + 1);
 else
  v0 = *((_DWORD *)&unk_805B75C + 2 * v9[0] + 861);
 sub_80401BC(v0, v8, 0);
 sub_802F0FA(0, 0xEu, 114);
 sub_802EEAC(1u, 0x7Fu, 198);
 sub_802F0FA(0xC7u, 0xEu, 114);
 v7 = 202972809;
 LOBYTE(v10) = 3;
 LOWORD(v12) = 3;
 v11 = &unk_803A2D0;
 sub_803A5D4(&v7, &v10, 0);
 v1 = sub_802FD88(3, (int)v11, 3, 0, 0);
 LOBYTE(v7) = v1 + v7;
 BYTE2(v7) = 6;
 LOBYTE(v10) = 7;
 LOWORD(v12) = 1;
 v11 = &unk_803A2D8;
 sub_803A5D4(&v7, &v10, 0);
 v7 = 202383017;
 BYTE1(v12) = 0;
 LOBYTE(v10) = 3;
 sub_802FD28((int)&unk_2000120C, 2);
 LOBYTE(v12) = v2;
 v11 = &unk_2000120C;
 sub_803A5D4(&v7, &v10, 0);
 v7 = 205141887;
 BYTE1(v12) = 2;
 LOBYTE(v10) = 3;
 sub_802FD28((int)&unk_2000120E, 8);
 LOBYTE(v12) = v3;
 v11 = &unk_2000120E;
 sub_803A5D4(&v7, &v10, 0);
 v7 = 205670007;
 BYTE1(v12) = 2;
 LOBYTE(v10) = 7;
 sub_802FD28((int)&unk_20001216, 10);
 LOBYTE(v12) = v4;
 v11 = &unk_20001216;
 sub_803A5D4(&v7, &v10, 0);
 v7 = 205673847;
 BYTE1(v12) = 2;
 LOBYTE(v10) = 7;
 sub_802FD28((int)&unk_20001220, 11);
 LOBYTE(v12) = v5;
 v11 = &unk_20001220;
 sub_803A5D4(&v7, &v10, 0);
 sub_8030348(7u, 0x13u);
 sub_803C0DE(166, 101, 31, 24, &unk_804BDCC, 6, 5);
 result = (unsigned __int8 *)(unsigned __int8)byte_2000122B;
 if ( byte_2000122B == 2 )
 {
  sub_802FBE8(0xA8u, 0x67u, 27, 20, 1);
  return sub_802F002(0xA6u, 0x65u, 31, 24);
 }
 return result;
}

/* @@ 0x0803A128 sub_803A128 | 4B | hexrays | callers(0):  */
int sub_803A128()
{
 return sub_803A12C();
}

/* @@ 0x0803A12C sub_803A12C | 418B | hexrays | callers(0):  */
unsigned __int8 *sub_803A12C()
{
 int v0; // r0
 int v1; // r2
 char v2; // r0
 int v3; // r6
 _DWORD *v4; // r8
 int v5; // r0
 unsigned int v6; // r0
 unsigned __int8 *result; // r0
 char v8; // r3
 unsigned int v9; // r1
 unsigned __int8 v10; // [sp+8h] [bp-30h] BYREF
 char v11; // [sp+9h] [bp-2Fh] BYREF
 _BYTE v12[2]; // [sp+Ah] [bp-2Eh] BYREF
 int v13; // [sp+Ch] [bp-2Ch] BYREF
 int v14; // [sp+10h] [bp-28h] BYREF
 char *v15; // [sp+14h] [bp-24h]
 int v16; // [sp+18h] [bp-20h]
 v13 = 0;
 v14 = 0;
 v15 = 0;
 v16 = 0;
 sub_80404A6(&v10, 0, v12);
 if ( (unsigned __int16)((unsigned __int8)byte_20001156 + ((unsigned __int8)byte_20001157 << 8)) < 0xADu )
  v0 = *((_DWORD *)&unk_805B75C
    + 1280 * (unsigned __int8)byte_20001157
    + 5 * (unsigned __int8)byte_20001156
    + 2 * v12[0]
    + 1);
 else
  v0 = *((_DWORD *)&unk_805B75C + 2 * v12[0] + 861);
 sub_80401BC(v0, v10, 1);
 v13 = 1906642688;
 sub_803A48C(&v13, 38, v1);
 v13 = 211555076;
 BYTE1(v16) = 0;
 if ( byte_2000115A )
  v2 = 3;
 else
  v2 = 7;
 LOBYTE(v14) = v2;
 v3 = 0;
 v4 = &dword_20001044;
 do
 {
  BYTE1(v13) = (HIBYTE(v13) + 2) * v3 + 19;
  sub_802FD28((int)v4 + 279, 26);
  LOBYTE(v16) = v5;
  if ( v5 )
  {
   v6 = sub_802FD88((unsigned __int8)v14, (int)v4 + 279, v5, 0, 0);
   if ( BYTE2(v13) < v6 )
   {
    sub_802FD88((unsigned __int8)v14, (int)v4 + 279, (unsigned __int8)v16, BYTE2(v13), (int)&v11);
    LOBYTE(v16) = v11;
   }
   v15 = (char *)v4 + 279;
   sub_803A5D4(&v13, &v14, 0);
  }
  ++v3;
  v4 = (_DWORD *)((char *)v4 + 26);
 }
 while ( v3 < 7 );
 sub_8040234((unsigned __int8)byte_20001159, (unsigned __int8)byte_20001158);
 result = (unsigned __int8 *)(unsigned __int8)byte_20001211;
 switch ( byte_20001211 )
 {
  case 2:
   sub_802FBE8(0xADu, 0x11u, 25, 35, 1);
   v8 = 39;
   v9 = 15;
   break;
  case 3:
   sub_802FBE8(0xADu, 0x3Du, 25, 35, 1);
   v8 = 39;
   v9 = 59;
   break;
  case 4:
   sub_802FBE8(0xADu, 0x6Bu, 25, 19, 1);
   v8 = 23;
   v9 = 105;
   break;
  default:
   return result;
 }
 return sub_802F002(0xABu, v9, 29, v8);
}

/* @@ 0x0803A2E0 sub_803A2E0 | 352B | hexrays | callers(1): sub_8036142 */
int __fastcall sub_803A2E0(unsigned __int8 *a1, int a2, int a3, int a4, unsigned __int8 a5, unsigned __int8 a6)
{
 int v9; // r7
 int result; // r0
 int v11; // r11
 int v12; // r5
 unsigned __int8 *v13; // r0
 unsigned __int8 v14; // r0
 char *v15; // r5
 char v16[8]; // [sp+8h] [bp-30h] BYREF
 int v17; // [sp+10h] [bp-28h]
 v17 = a4;
 *(_WORD *)v16 = *(_WORD *)"  ";
 v9 = 0;
 result = (unsigned __int8)a4;
 if ( (_BYTE)a4 )
 {
  do
  {
   v11 = 1;
   v12 = v9 + a3;
   v13 = (unsigned __int8 *)(v9 + a3);
   if ( a5 == a6 + v9 )
   {
    if ( sub_8030650(v13) == 1 )
    {
     v11 = 2;
     v16[0] = *(_BYTE *)(v9 + a3);
     v16[1] = *(_BYTE *)(v12 + 1);
    }
    else
    {
     v16[0] = *(_BYTE *)(v9 + a3);
    }
    v14 = sub_802FD88(a2, (int)v16, v11, 0, 0);
    if ( byte_2000106E == 1 )
    {
     sub_802FBE8(*a1, (unsigned __int8)(a1[3] + a1[1]), v14, 2, 1);
    }
    else if ( byte_2000106E == 2 )
    {
     sub_802FBE8(*a1, (unsigned __int8)(a1[1] - 1), v14, (unsigned __int8)(a1[3] + 2), 0);
    }
   }
   else if ( sub_8030650(v13) == 1 )
   {
    v11 = 2;
    sub_802FD88(a2, v9 + a3, 2, 0, 0);
    v16[0] = *(_BYTE *)(v9 + a3);
    v16[1] = *(_BYTE *)(v12 + 1);
   }
   else
   {
    sub_802FD88(a2, v9 + a3, 1, 0, 0);
    v16[0] = *(_BYTE *)(v9 + a3);
   }
   sub_8004BA0(a2, v16, v11, a1, a1[1], 0);
   v15 = (char *)&unk_20001C00 + 2 * v9;
   if ( v11 == 2 )
   {
    v15[1] = sub_802FD88(a2, (int)v16, 2, 0, 0);
    *((_BYTE *)&unk_20001C00 + 2 * v9) = v16[0];
    v15[3] = 0;
    v15[2] = v16[1];
    LOBYTE(v9) = v9 + 1;
   }
   else
   {
    v15[1] = sub_802FD88(a2, (int)v16, v11, 0, 0);
    *((_BYTE *)&unk_20001C00 + 2 * v9) = v16[0];
   }
   v9 = (unsigned __int8)(v9 + 1);
   result = (unsigned __int8)v17;
  }
  while ( v9 < (unsigned __int8)v17 );
 }
 return result;
}

/* @@ 0x0803A48C sub_803A48C | 328B | hexrays | callers(32): sub_8034050, sub_803520E, sub_8036142, sub_803A12C, sub_803AA9A */
unsigned int __fastcall sub_803A48C(unsigned __int8 *a1, int a2, int a3, int a4)
{
 char v5; // r5
 bool v6; // zf
 int v7; // r6
 int v8; // r3
 unsigned int v9; // r2
 unsigned int v10; // r1
 int v12; // [sp+0h] [bp-18h]
 v12 = a4;
 v5 = a2;
 v6 = a1 == 0;
 if ( a1 )
  v6 = a2 == 0;
 if ( !v6 )
 {
  if ( (a2 & 3) == 1 )
  {
   if ( (a2 & 4) != 0 )
    sub_802FBE8(*a1, a1[1], a1[2], a1[3], 1);
   v7 = 0;
  }
  else
  {
   sub_803005E(*a1, a1[1], a1[2], a1[3]);
   v7 = 1;
  }
  if ( (v5 & 0x20) != 0 )
  {
   if ( (v5 & 8) != 0 )
   {
    if ( (v5 & 2) == 0 )
    {
     sub_802FBE8(
      (unsigned __int8)(*a1 + 1),
      (unsigned __int8)(a1[1] + 1),
      (unsigned __int8)(a1[2] - 2),
      (unsigned __int8)(a1[3] - 2),
      v7);
     sub_802EEAC((unsigned __int8)(*a1 + 2), a1[1], (unsigned __int8)(a1[2] - 4));
     sub_802EEAC((unsigned __int8)(*a1 + 2), (unsigned __int8)(a1[3] + a1[1] - 1), (unsigned __int8)(a1[2] - 4));
     sub_802F0FA(*a1, (unsigned __int8)(a1[1] + 2), (unsigned __int8)(a1[3] - 4));
     return sub_802F0FA(
         (unsigned __int8)(a1[2] + *a1 - 1),
         (unsigned __int8)(a1[1] + 2),
         (unsigned __int8)(a1[3] - 4));
    }
    v8 = v7;
    v9 = a1[1];
    v10 = *a1;
    goto LABEL_18;
   }
   if ( (v5 & 4) == 0 )
   {
    v8 = v7;
    v9 = a1[1];
    v10 = *a1;
LABEL_18:
    sub_8004596(134410448, v10, v9, v8);
    sub_8004596(134410456, (unsigned __int8)(a1[2] + *a1 - 4), a1[1], v7);
    sub_8004596(134410464, (unsigned __int8)(a1[2] + *a1 - 4), (unsigned __int8)(a1[3] + a1[1] - 4), v7);
    sub_8004596(134410472, *a1, (unsigned __int8)(a1[3] + a1[1] - 4), v7);
    return sub_803A9DA(a1, v7, v12);
   }
   if ( (v5 & 2) != 0 )
    return sub_803A99A(a1, v12);
  }
 }
 return v12;
}

/* @@ 0x0803A5D4 sub_803A5D4 | 138B | hexrays | callers(85): sub_8031BA6, sub_8033990, sub_80343B4, sub_80348F4, sub_803520E */
unsigned int __fastcall sub_803A5D4(unsigned __int8 *a1, unsigned __int8 *a2, char a3)
{
 unsigned int result; // r0
 bool v7; // zf
 int v8; // r0
 int v9; // r0
 int v10; // r1
 int v11; // r0
 char v12; // [sp+8h] [bp-18h] BYREF
 result = 0;
 v12 = 0;
 v7 = a1 == 0;
 if ( a1 )
  v7 = a2 == 0;
 if ( !v7 )
 {
  v8 = a2[9];
  if ( v8 == 1 )
  {
   v11 = sub_802FD88(*a2, *((_DWORD *)a2 + 1), a2[8], 0, 0);
   v10 = *a1;
   if ( (unsigned int)(v11 + v10) < 0xC9 )
   {
    v9 = v10 + (a1[2] >> 1) - (v11 >> 1);
    goto LABEL_12;
   }
  }
  else
  {
   if ( v8 != 2 )
   {
    LOBYTE(v9) = *a1;
    goto LABEL_12;
   }
   v9 = sub_802FD88(*a2, *((_DWORD *)a2 + 1), a2[8], 0, 0);
   v10 = *a1;
   if ( (unsigned int)(v9 + v10) < 0xC9 )
   {
    LOBYTE(v9) = a1[2] + v10 - v9;
LABEL_12:
    v12 = v9;
    return sub_8004BA0(*a2, *((char **)a2 + 1), a2[8], &v12, a1[1], a3);
   }
  }
  v12 = v10;
  return sub_8004BA0(*a2, *((char **)a2 + 1), a2[8], &v12, a1[1], a3);
 }
 return result;
}

/* @@ 0x0803A65E sub_803A65E | 146B | ghidra | callers(47): sub_8036142, sub_803C704, sub_803CA42, sub_803CECC, sub_803D0CC */
void sub_803A65E(byte *param_1,byte *param_2,char param_3,uint param_4,char param_5)
{
 int extraout_r0;
 uint extraout_r0_00;
 byte local_1c [4];
 local_1c[0] = 0;
 if (param_1 == (byte *)0x0 || param_2 == (byte *)0x0) {
  return;
 }
 if (param_2[9] == 1) {
  sub_802FD88((uint)*param_2,*(byte **)(param_2 + 4),(uint)param_2[8],0,(char *)0x0);
  local_1c[0] = (*param_1 + (param_1[2] >> 1)) - (char)(extraout_r0_00 >> 1);
 }
 else {
  if (param_2[9] == 2) {
   sub_802FD88((uint)*param_2,*(byte **)(param_2 + 4),(uint)param_2[8],0,(char *)0x0);
   if (extraout_r0 <= (int)(uint)param_1[2]) {
    local_1c[0] = (param_1[2] + *param_1) - (char)extraout_r0;
    goto LAB_0803a6ca;
   }
   param_2[9] = 0;
  }
  local_1c[0] = *param_1;
 }
LAB_0803a6ca:
 sub_80050A6((uint)*param_2,*(byte **)(param_2 + 4),(uint)param_2[8],local_1c,param_1[1],param_4,
       param_5,param_1[2],param_3);
 return;
}

/* @@ 0x0803A6F0 sub_803A6F0 | 90B | hexrays | callers(3): sub_8036142, sub_805FAA0, sub_8066D40 */
void __fastcall sub_803A6F0(int a1, char *a2, char *a3, int a4, unsigned int a5, unsigned __int8 a6)
{
 bool v6; // zf
 unsigned __int8 v7[4]; // [sp+10h] [bp-28h] BYREF
 int v8; // [sp+14h] [bp-24h] BYREF
 char v9; // [sp+18h] [bp-20h]
 char v10; // [sp+19h] [bp-1Fh]
 int v11; // [sp+1Ch] [bp-1Ch] BYREF
 char v12; // [sp+20h] [bp-18h]
 char v13; // [sp+21h] [bp-17h]
 v7[0] = 0;
 v6 = a1 == 0;
 if ( a1 )
  v6 = a2 == 0;
 if ( !v6 )
 {
  if ( a3 )
  {
   v7[0] = *(_BYTE *)a1;
   v11 = *((_DWORD *)a2 + 1);
   v13 = a2[8];
   v12 = *a2;
   v8 = *((_DWORD *)a3 + 1);
   v10 = a3[8];
   v9 = *a3;
   sub_8004FE4(&v11, (int)&v8, v7, *(char *)(a1 + 1), a5, a6, *(unsigned __int8 *)(a1 + 2), a4);
  }
 }
}

/* @@ 0x0803A74A sub_803A74A | 32B | hexrays | callers(22): sub_8036142, sub_803A8E2, sub_803AA9A, sub_803B280, sub_803B380 */
unsigned __int8 *__fastcall sub_803A74A(unsigned __int8 *a1, int *a2, int a3, int a4)
{
 bool v4; // zf
 v4 = a1 == 0;
 if ( a1 )
  v4 = a2 == 0;
 if ( v4 )
  return (unsigned __int8 *)a4;
 else
  return sub_8004596(*a2, *a1, a1[1], a3);
}

/* @@ 0x0803A76A sub_803A76A | 146B | hexrays | callers(9): sub_803C850, sub_803C9E0, sub_803CA42, sub_803E4F4, sub_803EC18 */
int __fastcall sub_803A76A(char *a1, unsigned __int8 *a2, int a3, char a4)
{
 int v6; // r6
 int result; // r0
 unsigned __int8 v9; // r7
 char v10; // r9
 bool v11; // zf
 char *v12; // r10
 bool v13; // zf
 unsigned __int8 v14; // [sp+8h] [bp-28h] BYREF
 v6 = a3;
 result = 0;
 v14 = 0;
 v9 = a2[8];
 v10 = *a1;
 v11 = a1 == 0;
 if ( a1 )
  v11 = a2 == 0;
 if ( !v11 )
 {
  v12 = (char *)*((_DWORD *)a2 + 1);
  v13 = v12 == 0;
  if ( v12 )
   v13 = a3 == 0;
  if ( !v13 )
  {
   do
   {
    sub_802FD88(*a2, (int)v12, a2[8], (unsigned __int8)a1[2], (int)&v14);
    LOBYTE(result) = v14;
    if ( v9 <= (unsigned int)v14 )
     LOBYTE(result) = v9;
    v14 = result;
    result = (unsigned __int8)result;
    if ( !(_BYTE)result )
     break;
    sub_8004BA0(*a2, v12, v14, a1, a1[1], 0);
    *a1 = v10;
    a1[1] += a1[3] + a4;
    result = v14;
    v12 += v14;
    v9 -= v14;
    --v6;
   }
   while ( v6 );
  }
 }
 return result;
}

/* @@ 0x0803A7F6 sub_803A7F6 | 142B | hexrays | callers(4): sub_8041338, sub_80585AC, sub_8058B68, sub_805F8B0 */
__int64 __fastcall sub_803A7F6(unsigned __int8 *a1, unsigned int a2, int a3)
{
 int v6; // r0
 int v7; // r0
 int v8; // r0
 __int16 v9; // r3
 __int16 v10; // r2
 unsigned int v11; // r1
 unsigned __int8 v12; // r0
 int v13; // r0
 __int64 v15; // [sp+0h] [bp-18h]
 if ( a1 )
 {
  sub_803A99A(a1, a2);
  switch ( a2 )
  {
   case 1u:
    v7 = a1[3];
    if ( v7 - 2 < a3 )
     LOBYTE(a3) = v7 - 2;
    sub_802FBE8(*a1, a1[1], a1[2], (unsigned __int8)a3, 0);
    break;
   case 0u:
    goto LABEL_16;
   case 3u:
    v6 = a1[3];
    if ( v6 - 2 < a3 )
     LOBYTE(a3) = v6 - 2;
    sub_802FBE8(*a1, (unsigned __int8)(a1[1] - v6), a1[2], (unsigned __int8)a3, 0);
    break;
   default:
    if ( a2 < 3 )
    {
     v8 = a1[2];
     if ( v8 - 2 < a3 )
      LOBYTE(a3) = v8 - 2;
     v9 = a1[3];
     v10 = (unsigned __int8)a3;
     v11 = a1[1];
     v12 = *a1 - a3;
     goto LABEL_19;
    }
LABEL_16:
    v13 = a1[2];
    if ( v13 - 2 < a3 )
     LOBYTE(a3) = v13 - 2;
    v9 = a1[3];
    v10 = (unsigned __int8)a3;
    v11 = a1[1];
    v12 = *a1 + 1;
LABEL_19:
    sub_802FBE8(v12, v11, v10, v9, 0);
    return v15;
  }
 }
 return v15;
}

/* @@ 0x0803A884 sub_803A884 | 94B | hexrays | callers(3): sub_8040234, sub_80403BE, sub_8057A7A */
__int64 __fastcall sub_803A884(_BYTE *a1, unsigned int a2, __int64 a3)
{
 __int16 v5; // r6
 bool v6; // zf
 __int16 v7; // r0
 __int64 v9; // [sp+0h] [bp-18h] BYREF
 v9 = a3;
 v5 = a3;
 if ( a1 || MEMORY[2] >= 5u )
 {
  v6 = HIDWORD(a3) == 1;
  if ( HIDWORD(a3) != 1 )
   v6 = HIDWORD(a3) == 3;
  if ( v6 )
  {
   sub_803A99A(a1, a2);
   if ( a2 >= 2 )
   {
    v7 = sub_802EF6C(a2, (unsigned __int16)(v5 - 1), 1, (unsigned __int8)(a1[3] - 4), (_BYTE *)&v9 + 4);
    sub_802FBE8(
     (unsigned __int8)(*a1 + 2),
     (unsigned __int8)(BYTE4(v9) + a1[1] + 2),
     (unsigned __int8)(a1[2] - 4),
     v7,
     1);
   }
  }
 }
 return v9;
}

/* @@ 0x0803A8E2 sub_803A8E2 | 184B | hexrays | callers(14): sub_8057A24, sub_8058200, sub_8058314, sub_80583D8, sub_80585AC */
__int64 __fastcall sub_803A8E2(unsigned __int8 *a1, unsigned __int8 *a2, __int64 a3)
{
 int v5; // r6
 int v6; // r0
 unsigned __int8 v7; // r7
 __int64 v9; // [sp+0h] [bp-20h] BYREF
 v9 = a3;
 v5 = HIDWORD(a3);
 if ( (_DWORD)a3 == 3 )
 {
  HIDWORD(v9) = &unk_804BD8C;
  sub_803A74A(a1, (int *)&v9 + 1, SHIDWORD(a3), SHIDWORD(a3));
  sub_802EEAC(*a1, (unsigned __int8)(a1[3] + a1[1]), a1[2]);
  ++*a1;
  a1[2] = 20;
LABEL_6:
  sub_803A5D4(a1, a2, 1);
  return v9;
 }
 if ( (_DWORD)a3 == 1 )
 {
  sub_802EEAC(*a1, a1[1], a1[2]);
  sub_802FD28(*((_DWORD *)a2 + 1), 20);
  v7 = sub_802FD88(*a2, *((_DWORD *)a2 + 1), v6, 0, 0);
  sub_802FBE8(2u, (unsigned __int8)(a1[1] + 1), v7, 8, 1);
  sub_8004596((int)&unk_804BD94, 0, a1[1], 0);
  sub_8004596((int)&unk_804BD9C, (unsigned __int8)(v7 + 1), a1[1], v5);
  ++*a1;
  if ( *a2 == 1 )
   ++a1[1];
  goto LABEL_6;
 }
 return v9;
}

/* @@ 0x0803A99A sub_803A99A | 64B | hexrays | callers(5): sub_803A48C, sub_803A7F6, sub_803A884, sub_803A9DA, sub_803E2BE */
unsigned int __fastcall sub_803A99A(unsigned __int8 *a1)
{
 sub_802EEAC(*a1, a1[1], a1[2]);
 sub_802F0FA(*a1, a1[1], a1[3]);
 sub_802EEAC(*a1, (unsigned __int8)(a1[3] + a1[1] - 1), a1[2]);
 return sub_802F0FA((unsigned __int8)(a1[2] + *a1 - 1), a1[1], a1[3]);
}

/* @@ 0x0803A9DA sub_803A9DA | 192B | ghidra | callers(1): sub_803A48C */
void sub_803A9DA(byte *param_1)
{
 sub_802EEAC((uint)(byte)(*param_1 + 4),(uint)param_1[1],(uint)(byte)(param_1[2] - 8));
 sub_802EEAC((uint)(byte)(*param_1 + 4),(uint)(byte)(param_1[1] + 1),(uint)(byte)(param_1[2] - 8));
 sub_802F0FA((uint)*param_1,(uint)(byte)(param_1[1] + 4),(uint)(byte)(param_1[3] - 8));
 sub_802F0FA((uint)(byte)(*param_1 + 1),(uint)(byte)(param_1[1] + 4),(uint)(byte)(param_1[3] - 8));
 sub_802EEAC((uint)(byte)(*param_1 + 4),(uint)(byte)((param_1[3] + param_1[1]) - 2),
       (uint)(byte)(param_1[2] - 8));
 sub_802EEAC((uint)(byte)(*param_1 + 4),(uint)(byte)((param_1[3] + param_1[1]) - 1),
       (uint)(byte)(param_1[2] - 8));
 sub_802F0FA((uint)(byte)((param_1[2] + *param_1) - 2),(uint)(byte)(param_1[1] + 4),
       (uint)(byte)(param_1[3] - 8));
 sub_802F0FA((uint)(byte)((param_1[2] + *param_1) - 1),(uint)(byte)(param_1[1] + 4),
       (uint)(byte)(param_1[3] - 8));
 return;
}

/* @@ 0x0803AA9A sub_803AA9A | 134B | hexrays | callers(16): sub_8033990, sub_8034050, sub_803520E, sub_8036142, sub_803C09A */
unsigned __int8 *__fastcall sub_803AA9A(unsigned __int8 *a1, int a2, unsigned __int8 *a3, int *a4, char a5, char a6)
{
 char v7; // r7
 bool v10; // zf
 int v11; // r0
 bool v12; // zf
 char v13; // r0
 v7 = a2;
 v10 = a1 == 0;
 if ( a1 )
  v10 = a2 == 0;
 if ( v10 )
  return (unsigned __int8 *)a4;
 sub_803A48C(a1, a2, (int)a3, (int)a4);
 if ( !a3 )
 {
  if ( a4 )
  {
   *a1 += a5;
   a1[1] += a6;
   return sub_803A74A(a1, a4, (v7 & 1) != 0, (int)a4);
  }
  return (unsigned __int8 *)a4;
 }
 v11 = *a3;
 v12 = v11 == 3;
 if ( v11 != 3 )
  v12 = v11 == 7;
 if ( v12 )
  v13 = 6;
 else
  v13 = 5;
 a1[1] = (unsigned __int8)(10 * a1[3] / 2 + 5) / 10 + a1[1] - v13;
 return (unsigned __int8 *)sub_803A5D4(a1, a3, (v7 & 1) != 0);
}

/* @@ 0x0803AB20 sub_803AB20 | 168B | hexrays | callers(1): sub_803ABC8 */
unsigned int __fastcall sub_803AB20(_BYTE *a1)
{
 sub_802F0FA((unsigned __int8)(*a1 + 1), (unsigned __int8)(a1[1] + 5), (unsigned __int8)(a1[3] - 10));
 sub_802EEAC((unsigned __int8)(*a1 + 5), (unsigned __int8)(a1[1] + 1), (unsigned __int8)(a1[2] - 10));
 sub_802F0FA((unsigned __int8)(a1[2] + *a1 - 3), (unsigned __int8)(a1[1] + 5), (unsigned __int8)(a1[3] - 10));
 sub_802F0FA((unsigned __int8)(a1[2] + *a1 - 2), (unsigned __int8)(a1[1] + 5), (unsigned __int8)(a1[3] - 10));
 sub_802EEAC((unsigned __int8)(*a1 + 5), (unsigned __int8)(a1[3] + a1[1] - 3), (unsigned __int8)(a1[2] - 10));
 return sub_802EEAC((unsigned __int8)(*a1 + 5), (unsigned __int8)(a1[3] + a1[1] - 2), (unsigned __int8)(a1[2] - 10));
}

/* @@ 0x0803ABC8 sub_803ABC8 | 148B | hexrays | callers(2): sub_803AC5C, sub_803BDA6 */
unsigned int __fastcall sub_803ABC8(unsigned __int8 *a1, unsigned int a2, int a3, unsigned int a4)
{
 unsigned int v5; // r2
 bool v6; // cf
 void *v7; // r5
 unsigned int v9; // [sp+0h] [bp-10h]
 v9 = a4;
 v5 = a1[2];
 v6 = v5 >= 0xB;
 if ( v5 >= 0xB )
 {
  a4 = a1[3];
  v6 = a4 >= 0xB;
 }
 if ( !v6 )
  return v9;
 if ( !a2 )
 {
LABEL_10:
  sub_803005E(*a1, a1[1], v5, a4);
  v7 = &unk_804BD34;
  goto LABEL_11;
 }
 if ( a2 != 2 )
 {
  if ( a2 >= 2 )
   return v9;
  goto LABEL_10;
 }
 sub_803005E(*a1, a1[1], v5, a4);
 v7 = &unk_804BCF4;
LABEL_11:
 sub_8004596((int)v7, *a1, a1[1], 0);
 sub_8004596((int)v7 + 8, (unsigned __int8)(a1[2] + *a1 - 5), a1[1], 0);
 sub_8004596((int)v7 + 16, (unsigned __int8)(a1[2] + *a1 - 5), (unsigned __int8)(a1[3] + a1[1] - 5), 0);
 sub_8004596((int)v7 + 24, *a1, (unsigned __int8)(a1[3] + a1[1] - 5), 0);
 return sub_803AB20(a1);
}

/* @@ 0x0803AC5C sub_803AC5C | 12B | hexrays | callers(13): sub_805C4E0, sub_805C622, sub_805CB94, sub_805CF54, sub_805D6B8 */
unsigned __int8 *__fastcall sub_803AC5C(unsigned __int8 *a1, unsigned int a2, int a3, unsigned int a4)
{
 if ( a1 )
 {
  if ( (unsigned int)a3 <= 1 )
   return (unsigned __int8 *)sub_803ABC8(a1, a2, a3, a4);
 }
 return a1;
}

/* @@ 0x0803AC68 sub_803AC68 | 320B | hexrays | callers(1): sub_8033990 */
int __fastcall sub_803AC68(int result, _BYTE *a2)
{
 unsigned __int8 *v2; // r4
 bool v4; // zf
 int v5; // r0
 int v6; // r0
 int v7; // r0
 int v8; // r0
 char v9; // r8
 char v10; // r0
 unsigned int v11; // r7
 int v12; // r0
 unsigned __int8 v13; // r0
 unsigned int v14; // r7
 int v15; // r3
 _BYTE v16[4]; // [sp+0h] [bp-88h] BYREF
 _DWORD *v17; // [sp+4h] [bp-84h]
 _DWORD v18[3]; // [sp+8h] [bp-80h] BYREF
 char v19; // [sp+16h] [bp-72h]
 v2 = (unsigned __int8 *)result;
 v4 = result == 0;
 if ( result )
  v4 = a2 == 0;
 if ( !v4 )
 {
  v5 = (char)a2[2] - (char)a2[1];
  if ( v5 < 0 )
   v5 = (char)a2[1] - (char)a2[2];
  result = v5 + 1;
  if ( v2[2] >= result )
  {
   v2[1] = 0;
   v6 = (char)a2[1];
   if ( v6 >= -14 )
   {
    if ( v6 >= 15 )
     a2[1] = 14;
   }
   else
   {
    a2[1] = -14;
   }
   v7 = (char)a2[2];
   if ( v7 >= -14 )
   {
    if ( v7 >= 15 )
     a2[2] = 14;
   }
   else
   {
    a2[2] = -14;
   }
   v8 = (char)a2[2] - (char)a2[1];
   if ( v8 < 0 )
    LOBYTE(v8) = v8 - 1;
   v9 = (char)v8 / 2;
   sub_8030648(v18, 0x64u);
   v10 = a2[1];
   v11 = (unsigned __int8)(v10 + (v2[2] >> 1) + v9 + 1);
   v12 = (unsigned __int8)(15 - v10);
   if ( *a2 )
    sub_8030688(v18, (int *)(v12 + 134526408), v11);
   else
    sub_8030688(v18, (int *)(v12 + 134526320), v11);
   v16[0] = v11;
   v13 = v2[2];
   v14 = (unsigned __int8)(v13 - v11);
   if ( *a2 )
    v15 = 134526408;
   else
    v15 = 134526320;
   sub_8030688(
    (_DWORD *)((char *)v18 + v16[0]),
    (int *)((unsigned __int8)(a2[1] + (v13 & 0xFE) + 59 - a2[2] - v13 + v9 + 1) + v15),
    v14);
   v19 |= 0xE0u;
   v17 = v18;
   v16[0] += v14;
   v16[1] = 1;
   sub_8004596((int)v16, *v2, v2[1], 0);
   result = (unsigned __int8)a2[3];
   if ( a2[3] )
    return (int)sub_8004596((int)&unk_804B634, (unsigned __int8)(*v2 + 27), v2[1], 0);
  }
 }
 return result;
}

/* @@ 0x0803ADA8 sub_803ADA8 | 490B | hexrays | callers(2): sub_80587A8, sub_8065B5C */
unsigned __int8 *__fastcall sub_803ADA8(unsigned __int8 *a1, _BYTE *a2, int a3, int a4)
{
 int v6; // r6
 unsigned __int8 v7; // r7
 char v8; // r1
 char v9; // r6
 char v10; // r0
 int v11; // r12
 int v12; // r0
 int v13; // r12
 unsigned __int8 v14; // r7
 unsigned int v15; // r9
 char v16; // r1
 int v17; // r0
 int v18; // r12
 unsigned int v19; // r6
 char v20; // r0
 int v21; // r12
 int v22; // r12
 char v23; // r0
 int v25; // [sp+0h] [bp-20h]
 v25 = a4;
 if ( !a1 )
  return (unsigned __int8 *)v25;
 sub_802EEAC((unsigned __int8)(*a1 - (a2[1] >> 1)), a1[1], (unsigned __int8)a2[1]);
 v6 = (unsigned __int8)a2[2] >> 1;
 if ( (*a2 & 0x40) != 0 )
 {
  v7 = a1[1] - 16;
  v8 = a2[4] + *a1 - v6;
  v9 = v8;
  if ( (*a2 & 0x20) != 0 )
  {
   v10 = 6;
   v11 = 10;
  }
  else
  {
   v10 = 8;
   v11 = 4;
  }
  sub_8004596((int)&unk_804BF34 + 8 * v11, (unsigned __int8)(v8 - v10 + 1), v7, 1);
  v12 = (unsigned __int8)a2[2];
  if ( v12 - 2 >= 1 )
   sub_802FBE8((unsigned __int8)(v9 + 1), (unsigned __int8)(a1[1] - 15), (unsigned __int8)(v12 - 2), 15, 1);
  if ( (*a2 & 0x20) != 0 )
   v13 = 11;
  else
   v13 = 5;
  sub_8004596((int)&unk_804BF34 + 8 * v13, (unsigned __int8)(a2[2] + v9 - 1), v7, 1);
  if ( a2[2] == 1 )
   sub_802F0FA(*a1, (unsigned __int8)(a1[1] - 15), 15);
  sub_803005E(*a1, (unsigned __int8)(a1[1] - 4), 1, 4);
 }
 else
 {
  if ( (*a2 & 0x80) == 0 )
  {
   v14 = a1[1] - 16;
   v15 = (unsigned __int8)(a2[3] + *a1 - v6);
   if ( (*a2 & 0x20) != 0 )
    v16 = 6;
   else
    v16 = 8;
   if ( (*a2 & 0x20) != 0 )
    v17 = 6;
   else
    v17 = 0;
   sub_8004596((int)&unk_804BF34 + 8 * v17, (unsigned __int8)(v15 - v16 + 1), v14, 0);
   sub_802EEAC(v15, (unsigned __int8)(v14 + 2), (unsigned __int8)a2[2]);
   if ( (*a2 & 0x20) != 0 )
    v18 = 7;
   else
    v18 = 1;
   sub_8004596((int)&unk_804BF34 + 8 * v18, (unsigned __int8)(a2[2] + v15 - 1), v14, 0);
  }
  v7 = a1[1] - 16;
  v19 = (unsigned __int8)(a2[4] + *a1 - v6);
  if ( (*a2 & 0x20) != 0 )
  {
   v20 = 6;
   v21 = 8;
  }
  else
  {
   v20 = 8;
   v21 = 2;
  }
  sub_8004596((int)&unk_804BF34 + 8 * v21, (unsigned __int8)(v19 - v20 + 1), v7, 0);
  sub_802EEAC(v19, (unsigned __int8)(a1[1] - 15), (unsigned __int8)a2[2]);
  v22 = (*a2 & 0x20) != 0 ? 9 : 3;
  sub_8004596((int)&unk_804BF34 + 8 * v22, (unsigned __int8)(a2[2] + v19 - 1), v7, 0);
  sub_802F0FA(*a1, (unsigned __int8)(a1[1] - 4), 4);
 }
 if ( (*a2 & 0x10) == 0 )
  return (unsigned __int8 *)v25;
 if ( (*a2 & 0x20) != 0 )
  v23 = 6;
 else
  v23 = 8;
 return sub_8004596((int)&unk_804B634, (unsigned __int8)(v23 + a2[2] + *a1 - 1), v7, 0);
}

/* @@ 0x0803AF92 sub_803AF92 | 596B | hexrays | callers(3): sub_8033990, sub_80343B4, sub_80348F4 */
unsigned int __fastcall sub_803AF92(unsigned int result, unsigned __int8 *a2, int a3, int a4)
{
 bool v7; // zf
 int v8; // r0
 char v9; // r0
 char *v10; // r11
 char v11; // r8
 char v12; // r0
 unsigned int v13; // r5
 int v14; // r7
 unsigned int v15; // r0
 unsigned int v16; // r9
 char v17; // r0
 unsigned int v18; // r5
 int v19; // r7
 unsigned int v20; // r0
 unsigned int v21; // r9
 char v22; // r0
 void *v23; // r0
 void *v24; // r0
 unsigned int v25; // r6
 unsigned int v26; // r5
 int v27; // r7
 unsigned int v28; // r0
 unsigned int v29; // r9
 char v30; // r0
 unsigned __int8 v31; // [sp+0h] [bp-38h]
 unsigned __int8 v32; // [sp+0h] [bp-38h]
 unsigned __int8 v33; // [sp+1h] [bp-37h]
 unsigned __int8 v34; // [sp+2h] [bp-36h]
 unsigned __int8 v35; // [sp+3h] [bp-35h]
 unsigned __int8 v36; // [sp+4h] [bp-34h]
 unsigned __int8 v37; // [sp+5h] [bp-33h]
 char v38; // [sp+6h] [bp-32h]
 char v39; // [sp+7h] [bp-31h]
 unsigned __int8 v40; // [sp+8h] [bp-30h]
 unsigned __int8 *v41; // [sp+10h] [bp-28h]
 v41 = (unsigned __int8 *)result;
 v7 = result == 0;
 if ( result )
  v7 = a2 == 0;
 if ( !v7 )
  v7 = a4 == 0;
 if ( !v7 )
 {
  v8 = *a2;
  if ( v8 == 1 )
  {
   v10 = &byte_8049FD0;
   v11 = 2;
   v39 = 48;
   v38 = 101;
   v31 = 98;
   v37 = -105;
   v36 = 82;
   v35 = 0;
   v34 = -121;
   v9 = 0;
  }
  else
  {
   if ( v8 == 2 )
   {
    v10 = &byte_8049DB4;
    v11 = 2;
    v39 = 47;
    v38 = 97;
    v31 = 77;
    v37 = 127;
    v36 = 62;
    v35 = 17;
    v12 = 112;
   }
   else
   {
    v10 = &byte_804A330;
    v11 = 3;
    v39 = 65;
    v38 = -120;
    v31 = 71;
    v37 = -114;
    v36 = 49;
    v35 = 17;
    v12 = 120;
   }
   v34 = v12;
   v9 = 17;
  }
  v33 = v9;
  v13 = *v41;
  v40 = v41[1];
  v14 = 3;
  do
  {
   v15 = sub_802E240(**((unsigned __int8 **)a2 + 1));
   v16 = v15;
   if ( v15 == 255 )
   {
    v17 = *v10;
   }
   else
   {
    sub_8004596((int)&v10[8 * v15], v13, v40, a3);
    v17 = v10[8 * v16];
   }
   v13 = (unsigned __int8)(v13 + v17 + v11);
   ++*((_DWORD *)a2 + 1);
   --v14;
  }
  while ( v14 );
  if ( a4 != 1 && (a4 & 0x80) != 0 )
   sub_8004596((int)(v10 + 80), (unsigned __int8)(v39 + *v41), v40, a3);
  v18 = v31;
  v32 = v41[1];
  v19 = 3;
  do
  {
   v20 = sub_802E240(**((unsigned __int8 **)a2 + 1));
   v21 = v20;
   if ( v20 == 255 )
   {
    v22 = *v10;
   }
   else
   {
    sub_8004596((int)&v10[8 * v20], v18, v32, a3);
    v22 = v10[8 * v21];
   }
   v18 = (unsigned __int8)(v18 + v22 + v11);
   ++*((_DWORD *)a2 + 1);
   --v19;
  }
  while ( v19 );
  if ( a4 == 1 )
   goto LABEL_29;
  if ( (a4 & 0x100) != 0 )
   sub_8004596((int)(v10 + 80), (unsigned __int8)(v38 + *v41), v32, a3);
  if ( a4 != 16 )
  {
LABEL_29:
   if ( (a4 & 0x20) != 0 )
   {
    v23 = &unk_804BCB4;
    if ( v10 == &byte_8049FD0 )
     v23 = &unk_804BCBC;
    sub_8004596((int)v23, v36, v35, a3);
   }
   if ( (a4 & 0x40) != 0 )
   {
    v24 = &unk_804BCB4;
    if ( v10 == &byte_8049FD0 )
     v24 = &unk_804BCBC;
    sub_8004596((int)v24, v34, v33, a3);
   }
  }
  v25 = v37;
  v26 = v41[1];
  v27 = 2;
  do
  {
   v28 = sub_802E240(**((unsigned __int8 **)a2 + 1));
   v29 = v28;
   if ( v28 == 255 )
   {
    v30 = *v10;
   }
   else
   {
    sub_8004596((int)&v10[8 * v28], v25, v26, a3);
    v30 = v10[8 * v29];
   }
   v25 = (unsigned __int8)(v25 + v30 + v11);
   ++*((_DWORD *)a2 + 1);
   --v27;
  }
  while ( v27 );
  if ( !*a2 )
  {
   v10 = &byte_8049FD0;
   v25 = (unsigned __int8)(v25 - 1);
   LOBYTE(v26) = v41[1] + 9;
  }
  result = sub_802E240(**((unsigned __int8 **)a2 + 1));
  if ( result != 255 )
   return (unsigned int)sub_8004596((int)&v10[8 * result], v25, (unsigned __int8)v26, a3);
 }
 return result;
}

/* @@ 0x0803B1EC sub_803B1EC | 148B | hexrays | callers(1): sub_8058200 */
void __fastcall sub_803B1EC(int a1, int *a2)
{
 int *v2; // r5
 char v3; // r6
 bool v4; // zf
 char v5; // r0
 int v6; // r7
 int v7; // r8
 int *v8; // r9
 bool v9; // zf
 int v10; // [sp+0h] [bp-30h] BYREF
 int v11; // [sp+4h] [bp-2Ch] BYREF
 int v12; // [sp+8h] [bp-28h] BYREF
 v2 = a2;
 v3 = 0;
 v4 = a1 == 0;
 if ( a1 )
  v4 = a2 == 0;
 if ( !v4 )
 {
  a2 = (int *)a2[1];
  v4 = a2 == 0;
 }
 if ( !v4 && *((_BYTE *)v2 + 8) == 8 )
 {
  sub_8030688(&v10, a2, 3u);
  HIBYTE(v10) = 46;
  sub_8030688(&v11, (int *)(v2[1] + 3), 3u);
  HIBYTE(v11) = 46;
  sub_8030688(&v12, (int *)(v2[1] + 6), 3u);
  v5 = *((_BYTE *)v2 + 8);
  v6 = (unsigned __int8)(v5 + 2);
  v7 = 0;
  if ( v5 != -2 )
  {
   v8 = &v10;
   do
   {
    sub_802E3E8();
    v9 = v7 == 3;
    if ( v7 != 3 )
     v9 = v7 == 7;
    if ( v9 )
     ++v3;
    ++v7;
    v8 = (int *)((char *)v8 + 1);
   }
   while ( v7 < v6 );
  }
 }
}

/* @@ 0x0803B280 sub_803B280 | 256B | hexrays | callers(3): sub_8033990, sub_8034050, sub_8036142 */
unsigned int __fastcall sub_803B280(int a1, int a2, int a3, int a4)
{
 char v7; // r0
 int v8; // r3
 char v9; // r0
 int v11; // [sp+0h] [bp-28h] BYREF
 char v12; // [sp+4h] [bp-24h] BYREF
 char v13; // [sp+5h] [bp-23h] BYREF
 char v14; // [sp+6h] [bp-22h] BYREF
 char v15; // [sp+7h] [bp-21h] BYREF
 unsigned __int8 v16[4]; // [sp+8h] [bp-20h] BYREF
 char *v17; // [sp+Ch] [bp-1Ch]
 char v18; // [sp+10h] [bp-18h]
 char v19; // [sp+11h] [bp-17h]
 char v20; // [sp+12h] [bp-16h]
 void *v21; // [sp+14h] [bp-14h] BYREF
 v11 = 0;
 v14 = **(_BYTE **)(a2 + 4);
 v15 = *(_BYTE *)(*(_DWORD *)(a2 + 4) + 1);
 v12 = *(_BYTE *)(*(_DWORD *)(a2 + 4) + 2);
 v13 = *(_BYTE *)(*(_DWORD *)(a2 + 4) + 3);
 sub_8030046(&v14, 1);
 sub_8030046(&v15, 1);
 LOWORD(v11) = *(_WORD *)a1;
 BYTE2(v11) = 12;
 v16[0] = 2;
 sub_802FD28((int)&v14, 2);
 v18 = v7;
 v17 = &v14;
 v19 = 2;
 v20 = 0;
 sub_803A5D4((unsigned __int8 *)&v11, v16, a4);
 if ( a3 )
 {
  LOBYTE(v11) = *(_BYTE *)a1 + 12;
  BYTE1(v11) = *(_BYTE *)(a1 + 1);
  BYTE2(v11) = 3;
  v21 = &unk_804AC94;
  sub_803A74A((unsigned __int8 *)&v11, (int *)&v21, a4, v8);
 }
 sub_8030046(&v12, 1);
 sub_8030046(&v13, 1);
 LOBYTE(v11) = *(_BYTE *)a1 + 15;
 BYTE1(v11) = *(_BYTE *)(a1 + 1);
 BYTE2(v11) = 12;
 v16[0] = 2;
 sub_802FD28((int)&v12, 2);
 v18 = v9;
 v17 = &v12;
 v19 = 0;
 v20 = 0;
 return sub_803A5D4((unsigned __int8 *)&v11, v16, a4);
}

/* @@ 0x0803B380 sub_803B380 | 270B | hexrays | callers(2): sub_8033990, sub_8034050 */
__int64 __fastcall sub_803B380(int a1, unsigned __int8 *a2, __int64 a3)
{
 int v5; // r6
 bool v6; // zf
 int v7; // r3
 int v8; // r3
 char v9; // r5
 int v10; // r6
 int v11; // r0
 unsigned __int8 *v12; // r1
 int v13; // r0
 unsigned __int8 *v14; // r1
 int v15; // r0
 _QWORD v17[4]; // [sp+0h] [bp-20h] BYREF
 v17[0] = a3;
 v5 = a3;
 v6 = a1 == 0;
 if ( a1 )
  v6 = a2 == 0;
 if ( !v6 && (unsigned int)(a3 - 1) <= 3 )
 {
  HIDWORD(v17[0]) = &unk_804C474;
  sub_803A74A((unsigned __int8 *)a1, (int *)v17 + 1, 0, SHIDWORD(a3));
  LOBYTE(v17[0]) = *(_BYTE *)a1;
  BYTE1(v17[0]) = *(_BYTE *)(a1 + 1) + 13;
  WORD1(v17[0]) = *(_WORD *)(a1 + 2);
  HIDWORD(v17[0]) = (char *)&unk_804C6E0 + 8 * v5 - 8;
  sub_803A74A((unsigned __int8 *)v17, (int *)v17 + 1, 0, v7);
  LOBYTE(v17[0]) = *(_BYTE *)a1 + 10;
  BYTE1(v17[0]) = *(_BYTE *)(a1 + 1) + 6;
  v9 = LOBYTE(v17[0]) + 10;
  if ( *a2 )
  {
   v10 = 0;
   do
   {
    v11 = byte_803B9D0[2 * v10];
    LOBYTE(v17[0]) = byte_803B9D0[2 * v10 + 1] + v9;
    HIDWORD(v17[0]) = (char *)&unk_804C498 + 8 * v11;
    sub_803A74A((unsigned __int8 *)v17, (int *)v17 + 1, 0, v8);
    v10 = (unsigned __int8)(v10 + 1);
   }
   while ( v10 < *a2 );
  }
  if ( a2[1] )
  {
   v12 = &byte_803B9D0[2 * a2[1]];
   v13 = *(v12 - 2);
   LOBYTE(v17[0]) = *(v12 - 1) + v9;
   HIDWORD(v17[0]) = (char *)&unk_804C498 + 8 * v13;
   sub_803A74A((unsigned __int8 *)v17, (int *)v17 + 1, 0, v8);
  }
  if ( a2[2] )
  {
   v14 = &byte_803B9D0[2 * a2[2]];
   v15 = *(v14 - 2);
   LOBYTE(v17[0]) = *(v14 - 1) + v9;
   HIDWORD(v17[0]) = (char *)&unk_804C498 + 8 * v15;
   sub_803A74A((unsigned __int8 *)v17, (int *)v17 + 1, 0, v8);
  }
 }
 return v17[0];
}

