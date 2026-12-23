/* @@ 0x0803B494 sub_803B494 | 1302B | ghidra | callers(1): sub_8059194 */
void sub_803B494(byte *param_1,byte *param_2,undefined4 param_3,int param_4)
{
 int iVar1;
 byte bVar2;
 int extraout_r3;
 int extraout_r3_00;
 int extraout_r3_01;
 int extraout_r3_02;
 int extraout_r3_03;
 int extraout_r3_04;
 int extraout_r3_05;
 int extraout_r3_06;
 int extraout_r3_07;
 int extraout_r3_08;
 int extraout_r3_09;
 int extraout_r3_10;
 int extraout_r3_11;
 int extraout_r3_12;
 int iVar3;
 int extraout_r3_13;
 int extraout_r3_14;
 int extraout_r3_15;
 int extraout_r3_16;
 char cVar4;
 uint uVar5;
 byte local_28;
 byte local_27;
 byte local_26;
 byte local_25;
 byte *local_24 [2];
 if (param_1 == (byte *)0x0 || param_2 == (byte *)0x0) {
  return;
 }
 switch(param_3) {
 case 0:
  local_24[0] = &DAT_0804c474;
  sub_803A74A(param_1,local_24,0,param_4);
  local_28 = *param_1;
  local_27 = param_1[1] + 0xd;
  local_26 = param_1[2];
  local_25 = param_1[3];
  local_24[0] = &DAT_0804c6e0;
  sub_803A74A(&local_28,local_24,0,extraout_r3);
  local_27 = param_1[1] + 6;
  cVar4 = *param_1 + 0x14;
  iVar3 = extraout_r3_00;
  if (*param_2 != 0) {
   uVar5 = 0;
   if (*param_2 != 0) {
    do {
     local_28 = (&DAT_0803ba11)[uVar5 * 2] + cVar4;
     local_24[0] = &UNK_0804c498 + (uint)(byte)(&DAT_0803ba10)[uVar5 * 2] * 8;
     sub_803A74A(&local_28,local_24,0,iVar3);
     uVar5 = uVar5 + 1 & 0xff;
     iVar3 = extraout_r3_01;
    } while (uVar5 < *param_2);
   }
  }
  if (param_2[1] != 0) {
   iVar1 = (uint)param_2[1] * 2;
   local_28 = (&DAT_0803ba0f)[iVar1] + cVar4;
   local_24[0] = &UNK_0804c498 + (uint)(byte)(&DAT_0803ba0e)[iVar1] * 8;
   sub_803A74A(&local_28,local_24,0,iVar3);
   iVar3 = extraout_r3_02;
  }
  uVar5 = (uint)param_2[2];
  if (uVar5 == 0) {
   return;
  }
  local_28 = *(char *)((int)&DAT_0803b9cc + uVar5 * 2 + 3) + cVar4;
  local_24[0] = &UNK_0804c498 + (uint)(byte)(&DAT_0803ba0e)[uVar5 * 2] * 8;
  break;
 case 1:
  local_28 = *param_1;
  local_27 = param_1[1];
  local_26 = param_1[2];
  local_25 = param_1[3];
  local_24[0] = &DAT_0804c6e8;
  sub_803A74A(&local_28,local_24,0,param_4);
  bVar2 = *param_1;
  local_27 = param_1[1] - 4;
  iVar3 = extraout_r3_03;
  if (*param_2 != 0) {
   uVar5 = 0;
   if (*param_2 != 0) {
    do {
     local_28 = (&DAT_0803ba89)[uVar5 * 2] + bVar2 + 0x14;
     local_24[0] = &UNK_0804c8c0 + (uint)(byte)(&DAT_0803ba88)[uVar5 * 2] * 8;
     sub_803A74A(&local_28,local_24,0,iVar3);
     uVar5 = uVar5 + 1 & 0xff;
     iVar3 = extraout_r3_04;
    } while (uVar5 < *param_2);
   }
  }
  if (param_2[1] == 0) {
   return;
  }
  iVar1 = (uint)param_2[1] * 2;
  local_28 = (&DAT_0803ba87)[iVar1] + bVar2 + 0x14;
  local_24[0] = &UNK_0804c8c0 + (uint)(byte)(&DAT_0803ba86)[iVar1] * 8;
  break;
 case 2:
  local_28 = *param_1;
  local_27 = param_1[1];
  local_26 = param_1[2];
  local_25 = param_1[3];
  local_24[0] = &DAT_0804c788;
  sub_803A74A(&local_28,local_24,0,param_4);
  bVar2 = *param_1;
  local_27 = param_1[1] - 1;
  iVar3 = extraout_r3_05;
  if (*param_2 != 0) {
   uVar5 = 0;
   if (*param_2 != 0) {
    do {
     local_28 = (&DAT_0803bb01)[uVar5 * 2] + bVar2 + 0x14;
     local_24[0] = &UNK_0804c7a8 + (uint)(byte)(&DAT_0803bb00)[uVar5 * 2] * 8;
     sub_803A74A(&local_28,local_24,0,iVar3);
     uVar5 = uVar5 + 1 & 0xff;
     iVar3 = extraout_r3_06;
    } while (uVar5 < *param_2);
   }
  }
  if (param_2[1] == 0) {
   return;
  }
  iVar1 = (uint)param_2[1] * 2;
  local_28 = (&DAT_0803baff)[iVar1] + bVar2 + 0x14;
  local_24[0] = &UNK_0804c7a8 + (uint)(byte)(&DAT_0803bafe)[iVar1] * 8;
  break;
 case 3:
  local_28 = *param_1;
  local_27 = param_1[1];
  local_26 = param_1[2];
  local_25 = param_1[3];
  local_24[0] = &DAT_0804c848;
  sub_803A74A(&local_28,local_24,0,param_4);
  bVar2 = *param_1;
  local_27 = param_1[1];
  iVar3 = extraout_r3_07;
  if (*param_2 != 0) {
   uVar5 = 0;
   if (*param_2 != 0) {
    do {
     local_28 = (&DAT_0803bb79)[uVar5 * 2] + bVar2 + 0x14;
     local_24[0] = &DAT_0804c884 + (uint)(byte)(&DAT_0803bb78)[uVar5 * 2] * 8;
     if ((byte)(&DAT_0803bb78)[uVar5 * 2] - 1 < 5) {
      sub_803005E((uint)local_28,(uint)local_27,(uint)*local_24[0],7);
      iVar3 = extraout_r3_08;
     }
     sub_803A74A(&local_28,local_24,0,iVar3);
     uVar5 = uVar5 + 1 & 0xff;
     iVar3 = extraout_r3_09;
    } while (uVar5 < *param_2);
   }
  }
  if (param_2[1] == 0) {
   return;
  }
  iVar1 = (uint)param_2[1] * 2;
  local_28 = (&DAT_0803bb77)[iVar1] + bVar2 + 0x14;
  local_24[0] = &DAT_0804c884 + (uint)(byte)(&DAT_0803bb76)[iVar1] * 8;
  if ((byte)(&DAT_0803bb76)[iVar1] - 1 < 5) {
   sub_803005E((uint)local_28,(uint)local_27,(uint)*local_24[0],7);
   iVar3 = extraout_r3_10;
  }
  break;
 case 4:
  local_28 = *param_1;
  local_27 = param_1[1];
  local_26 = param_1[2];
  local_25 = param_1[3];
  local_24[0] = &DAT_0804c960;
  sub_803A74A(&local_28,local_24,0,param_4);
  bVar2 = *param_1;
  local_27 = param_1[1] - 4;
  iVar3 = extraout_r3_11;
  if (*param_2 != 0) {
   uVar5 = 0;
   if (*param_2 != 0) {
    do {
     local_28 = (&DAT_0803bbf1)[uVar5 * 2] + bVar2 + 0x14;
     if ((byte)(&DAT_0803bbf0)[uVar5 * 2] == 0) {
      local_24[0] = &DAT_0804c96c;
     }
     else {
      local_24[0] = &UNK_0804c8c0 + (uint)(byte)(&DAT_0803bbf0)[uVar5 * 2] * 8;
     }
     sub_803A74A(&local_28,local_24,0,iVar3);
     uVar5 = uVar5 + 1 & 0xff;
     iVar3 = extraout_r3_12;
    } while (uVar5 < *param_2);
   }
  }
  if (param_2[1] == 0) {
   return;
  }
  iVar1 = (uint)param_2[1] * 2;
  local_28 = (&DAT_0803bbef)[iVar1] + bVar2 + 0x14;
  if ((byte)(&DAT_0803bbee)[iVar1] == 0) {
   local_24[0] = &DAT_0804c96c;
  }
  else {
   local_24[0] = &UNK_0804c8c0 + (uint)(byte)(&DAT_0803bbee)[iVar1] * 8;
  }
  break;
 case 5:
  local_28 = *param_1 + 0x89;
  local_27 = param_1[1];
  local_26 = param_1[2];
  local_25 = param_1[3];
  local_24[0] = &DAT_0804ca34;
  sub_803A74A(&local_28,local_24,0,param_4);
  bVar2 = *param_1;
  local_27 = param_1[1] + 10;
  if (*param_2 == 0) {
   return;
  }
  uVar5 = 0;
  iVar3 = extraout_r3_13;
  if (*param_2 == 0) {
   return;
  }
  do {
   local_28 = (&DAT_0803bc69)[uVar5 * 2] + bVar2 + 0x8c;
   local_24[0] = &DAT_0804ca40 + (uint)(byte)(&DAT_0803bc68)[uVar5 * 2] * 8;
   sub_803A74A(&local_28,local_24,0,iVar3);
   uVar5 = uVar5 + 1 & 0xff;
   iVar3 = extraout_r3_14;
  } while (uVar5 < *param_2);
  return;
 case 6:
  local_28 = *param_1 + 0x89;
  local_27 = param_1[1];
  local_26 = param_1[2];
  local_25 = param_1[3];
  local_24[0] = &DAT_0804cb08;
  sub_803A74A(&local_28,local_24,0,param_4);
  bVar2 = *param_1;
  local_27 = param_1[1] + 10;
  if (*param_2 != 0) {
   uVar5 = 0;
   iVar3 = extraout_r3_15;
   if (*param_2 != 0) {
    do {
     local_28 = (&DAT_0803bce1)[uVar5 * 2] + bVar2 + 0x8c;
     local_24[0] = &UNK_0804cb14 + (uint)(byte)(&DAT_0803bce0)[uVar5 * 2] * 8;
     sub_803A74A(&local_28,local_24,0,iVar3);
     uVar5 = uVar5 + 1 & 0xff;
     iVar3 = extraout_r3_16;
    } while (uVar5 < *param_2);
   }
  }
 default:
  goto LAB_0803e2b8;
 }
 sub_803A74A(&local_28,local_24,0,iVar3);
LAB_0803e2b8:
 return;
}

/* @@ 0x0803BD58 sub_803BD58 | 78B | hexrays | callers(4): sub_8034ED4, sub_8035074, sub_8035E50, sub_8036142 */
int __fastcall sub_803BD58(int a1, int a2, int a3, int a4)
{
 int result; // r0
 switch ( a2 )
 {
  case 1:
   result = sub_803C1F4(a1, a3, a4, a4);
   break;
  case 2:
   result = sub_803C704(a1, a3, a4, a4);
   break;
  case 4:
   result = sub_803C850(a1, a3, a4, a4);
   break;
  case 5:
   result = sub_803C9E0(a1, a3, a4, a4);
   break;
  case 6:
   result = sub_803CA42(a1, a3, a4, a4);
   break;
  case 7:
   result = sub_803CECC(a1, a3, a4, a4);
   break;
  case 8:
   result = sub_803D0CC(a1, a3, a4, a4);
   break;
  case 9:
   result = sub_803D1DE(a1, a3, a4, a4);
   break;
  default:
   result = a4;
   break;
 }
 return result;
}

/* @@ 0x0803BDA6 sub_803BDA6 | 658B | hexrays | callers(1): sub_8034050 */
unsigned int __fastcall sub_803BDA6(int a1, int a2, int a3, int a4)
{
 unsigned int v4; // r0
 int v5; // r2
 unsigned int v6; // r3
 unsigned int result; // r0
 char v8; // r0
 char v9; // r0
 char *v10; // r0
 char v11; // r0
 unsigned int v12; // r0
 int v13; // r2
 unsigned int v14; // r3
 char v15; // r0
 char v16; // r0
 char v17; // r0
 unsigned __int8 v18; // [sp+0h] [bp-18h] BYREF
 char v19; // [sp+1h] [bp-17h]
 char v20; // [sp+2h] [bp-16h]
 char v21; // [sp+3h] [bp-15h]
 unsigned __int8 v22[4]; // [sp+4h] [bp-14h] BYREF
 char *v23; // [sp+8h] [bp-10h]
 char v24; // [sp+Ch] [bp-Ch]
 char v25; // [sp+Dh] [bp-Bh]
 char v26; // [sp+Eh] [bp-Ah]
 v18 = 0;
 v19 = 20;
 v20 = -56;
 v21 = 47;
 sub_803A48C(&v18, 38, a3, a4);
 sub_802F0FA(0x1Du, 0x15u, 45);
 if ( (byte_2000107A & 0x80) == 0 )
 {
  v12 = sub_802EEAC(1u, 0x2Eu, 198);
  sub_803D34C(v12);
  v22[0] = 2;
  v26 = 0;
  result = ((unsigned __int8)byte_2000107A >> 3) & 3;
  if ( result == 1 )
  {
   v18 = 90;
   v19 = 48;
   v20 = 51;
   v21 = 18;
   sub_803ABC8(&v18, 0, v13, v14);
   v18 = 94;
   v19 = 52;
   v20 = 18;
   v21 = 0;
   v25 = 2;
   sub_802FD28((int)&byte_200010BA, 3);
   v24 = v15;
   v23 = &byte_200010BA;
   sub_803A5D4(&v18, v22, 0);
   v18 = 112;
   v19 = 52;
   v20 = 5;
   v21 = 0;
   v25 = 1;
   v24 = 1;
   v23 = (char *)&unk_803C1C0;
   sub_803A5D4(&v18, v22, 0);
   v18 = 117;
   v19 = 52;
   v20 = 18;
   v21 = 0;
   v25 = 0;
   sub_802FD28((int)&byte_200010BD, 3);
   v24 = v16;
   v10 = &byte_200010BD;
   goto LABEL_11;
  }
  if ( result != 2 )
   return result;
  v18 = 88;
  v19 = 48;
  v20 = 55;
  v21 = 18;
  sub_803ABC8(&v18, 0, v13, v14);
  v18 = 92;
  v11 = 52;
LABEL_10:
  v19 = v11;
  v20 = 45;
  v21 = 0;
  v25 = 0;
  sub_802FD28((int)&byte_200010BA, 8);
  v24 = v17;
  v10 = &byte_200010BA;
  goto LABEL_11;
 }
 v4 = sub_802EEAC(1u, 0x28u, 198);
 sub_803D6B8(v4);
 v22[0] = 2;
 v26 = 0;
 result = ((unsigned __int8)byte_2000107A >> 3) & 3;
 if ( result != 1 )
 {
  if ( result != 2 )
   return result;
  v18 = 88;
  v19 = 22;
  v20 = 55;
  v21 = 18;
  sub_803ABC8(&v18, 0, v5, v6);
  v18 = 92;
  v11 = 26;
  goto LABEL_10;
 }
 v18 = 90;
 v19 = 22;
 v20 = 51;
 v21 = 18;
 sub_803ABC8(&v18, 0, v5, v6);
 v18 = 94;
 v19 = 26;
 v20 = 18;
 v21 = 0;
 v25 = 2;
 sub_802FD28((int)&byte_200010BA, 3);
 v24 = v8;
 v23 = &byte_200010BA;
 sub_803A5D4(&v18, v22, 0);
 v18 = 112;
 v19 = 26;
 v20 = 5;
 v21 = 0;
 v25 = 1;
 v24 = 1;
 v23 = (char *)&unk_803C1C0;
 sub_803A5D4(&v18, v22, 0);
 v18 = 117;
 v19 = 26;
 v20 = 18;
 v21 = 0;
 v25 = 0;
 sub_802FD28((int)&byte_200010BD, 3);
 v24 = v9;
 v10 = &byte_200010BD;
LABEL_11:
 v23 = v10;
 return sub_803A5D4(&v18, v22, 0);
}

/* @@ 0x0803C038 sub_803C038 | 64B | hexrays | callers(1): sub_805C4E0 */
int sub_803C038()
{
 int v0; // r0
 int result; // r0
 v0 = (unsigned __int8)byte_20001293;
 if ( (unsigned __int8)byte_20001293 >= 0x89u )
  v0 = 136;
 result = byte_8062CA5[16 * v0];
 switch ( result )
 {
  case 0:
   result = sub_803DAAE();
   break;
  case 1:
   result = sub_803DCB4();
   break;
  case 2:
   result = sub_803DFB6();
   break;
  case 3:
   result = sub_803DB9E();
   break;
  case 4:
   result = sub_803DDD0();
   break;
  case 5:
   result = sub_803DEE4();
   break;
  default:
   return result;
 }
 return result;
}

/* @@ 0x0803C078 sub_803C078 | 34B | hexrays | callers(17): sub_8033990, sub_8034050, sub_80343B4, sub_80348F4, sub_8036142 */
unsigned __int8 *__fastcall sub_803C078(unsigned __int8 a1, unsigned __int8 a2, int a3, int a4)
{
 unsigned __int8 v5[2]; // [sp+0h] [bp-10h] BYREF
 __int16 v6; // [sp+2h] [bp-Eh]
 int v7; // [sp+4h] [bp-Ch] BYREF
 v5[0] = a1;
 v5[1] = a2;
 v6 = 0;
 v7 = a3;
 return sub_803A74A(v5, &v7, a4, a4);
}

/* @@ 0x0803C09A sub_803C09A | 68B | hexrays | callers(2): sub_80343B4, sub_80348F4 */
unsigned __int8 *__fastcall sub_803C09A(
    unsigned __int8 a1,
    unsigned __int8 a2,
    unsigned __int8 a3,
    unsigned __int8 a4,
    int a5,
    char a6)
{
 unsigned __int8 v7[4]; // [sp+8h] [bp-20h] BYREF
 unsigned __int8 v8[4]; // [sp+Ch] [bp-1Ch] BYREF
 int v9; // [sp+10h] [bp-18h]
 char v10; // [sp+14h] [bp-14h]
 char v11; // [sp+15h] [bp-13h]
 char v12; // [sp+16h] [bp-12h]
 v7[0] = a1;
 v7[1] = a2;
 v7[2] = a3;
 v7[3] = a4;
 v8[0] = 3;
 v10 = a6;
 v9 = a5;
 v11 = 1;
 v12 = 0;
 return sub_803AA9A(v7, 42, v8, 0, 0, 0);
}

/* @@ 0x0803C0DE sub_803C0DE | 48B | hexrays | callers(9): sub_80343B4, sub_80348F4, sub_803520E, sub_8036142, sub_8039EB0 */
unsigned __int8 *__fastcall sub_803C0DE(
    unsigned __int8 a1,
    unsigned __int8 a2,
    unsigned __int8 a3,
    unsigned __int8 a4,
    int a5,
    char a6,
    char a7)
{
 unsigned __int8 v8[4]; // [sp+8h] [bp-18h] BYREF
 int v9[5]; // [sp+Ch] [bp-14h] BYREF
 v8[0] = a1;
 v8[1] = a2;
 v8[2] = a3;
 v8[3] = a4;
 v9[0] = a5;
 return sub_803AA9A(v8, 42, 0, v9, a6, a7);
}

/* @@ 0x0803C10E sub_803C10E | 166B | ghidra | callers(7): sub_8057A24, sub_80587A8, sub_8058B68, sub_8058ED2, sub_80592D0 | strings: 34567 */
void sub_803C10E(void)
{
 uint uVar1;
 uint uVar2;
 byte *pbVar3;
 int iVar4;
 byte bVar5;
 undefined *puVar6;
 bool bVar7;
 byte local_38 [8];
 undefined *local_30;
 undefined1 local_2c;
 undefined1 local_2b;
 undefined1 local_2a;
 byte local_28 [12];
 local_28[0] = 0x33;
 local_28[1] = 0x34;
 local_28[2] = 0x35;
 local_28[3] = 0x36;
 local_28[4] = 0x37;
 local_28[5] = 0;
 local_28[6] = 0;
 local_28[7] = 0;
 pbVar3 = local_28;
 puVar6 = &DAT_20001044;
 bVar5 = 1;
 iVar4 = 5;
 do {
  uVar1 = (uint)DAT_200010db;
  uVar2 = (uint)*pbVar3;
  if (DAT_200010dc == '\x12') {
   bVar7 = uVar2 != uVar1;
   if (bVar7) {
    uVar1 = uVar2 - 0x32;
    uVar2 = (uint)DAT_2000110e;
   }
   if (bVar7 && uVar1 != uVar2) goto LAB_0803c154;
   uVar2 = 0x29;
  }
  else if (uVar2 == uVar1) {
   uVar2 = 0x29;
  }
  else {
LAB_0803c154:
   uVar2 = 0x2a;
  }
  local_38[1] = 0x71;
  local_38[2] = 0x26;
  local_38[3] = 0xf;
  local_38[4] = 2;
  local_2b = 1;
  local_2a = 0;
  local_38[0] = bVar5;
  uVar1 = sub_802FD28((int)(puVar6 + 0x7e),5);
  local_2c = (undefined1)uVar1;
  local_30 = puVar6 + 0x7e;
  sub_803AA9A(local_38,uVar2,local_38 + 4,(undefined4 *)0x0,'\0','\0');
  bVar5 = bVar5 + 0x28;
  puVar6 = puVar6 + 5;
  pbVar3 = pbVar3 + 1;
  iVar4 = iVar4 + -1;
  if (iVar4 == 0) {
   return;
  }
 } while( true );
}

/* @@ 0x0803C1F4 sub_803C1F4 | 1278B | hexrays | callers(1): sub_803BD58 */
int __fastcall sub_803C1F4(unsigned __int8 *a1, int a2, int a3, int a4)
{
 int result; // r0
 bool v8; // zf
 unsigned int v9; // r7
 unsigned __int8 *v10; // r6
 char v11; // r9
 char v12; // r0
 unsigned int v13; // r1
 int v14; // r2
 int v15; // r0
 unsigned __int8 *v16; // r2
 int v17; // r2
 int v18; // r2
 _WORD v19[18]; // [sp+Ch] [bp-24h] BYREF
 result = 0;
 v19[0] = 0;
 v8 = a1 == 0;
 if ( a1 )
  v8 = a3 == 0;
 if ( !v8 )
 {
  sub_803A48C(a1, 38, a3, a4);
  if ( byte_20001072 )
  {
   sub_802EEAC(*a1, 0x2Bu, a1[2]);
   sub_802EEAC(*a1, 0x47u, a1[2]);
   sub_802EEAC(*a1, 0x63u, a1[2]);
  }
  v9 = 0;
  v10 = (unsigned __int8 *)a3;
  v11 = 15;
  do
  {
   a1[1] = v11;
   byte_20001F0D = 0;
   byte_20001F0E = 0;
   if ( a2 )
    v12 = 7;
   else
    v12 = 3;
   byte_20001F04 = v12;
   result = 255;
   v13 = v10[9];
   if ( v13 == 1 )
   {
    result = v10[10];
    v14 = v10[11];
    if ( (unsigned __int16)(result + ((_WORD)v14 << 8)) < 0xADu )
    {
     v15 = 20 * (result + (v14 << 8));
     v16 = (unsigned __int8 *)&unk_805B75C;
LABEL_21:
     result = v16[v15];
LABEL_22:
     switch ( result )
     {
      case 0:
       result = sub_8040F7C(a3);
       break;
      case 1:
       result = sub_80410E0(a3);
       break;
      case 2:
       result = sub_804414C(a3, a1, v9, a2, (char *)v19 + 1, v19);
       break;
      case 3:
       result = sub_8041338(a3);
       break;
      case 4:
       result = sub_8041510(a3);
       break;
      case 5:
       result = sub_8041746(a3);
       break;
      case 6:
       result = sub_8041890(a3, a1, v9, (char *)v19 + 1, v19);
       break;
      case 7:
       result = sub_804192E(a3, a1, v9, (char *)v19 + 1, v19);
       break;
      case 8:
       result = sub_8041A7A(a3, a1, v9, (char *)v19 + 1, v19);
       break;
      case 9:
       result = sub_8041B98(a3, a1, v9, (char *)v19 + 1, v19);
       break;
      case 10:
       result = sub_8041C5C(a3);
       break;
      case 11:
       result = sub_8041DFC(a3, a1, v9, (char *)v19 + 1, v19);
       break;
      case 12:
       result = sub_8041E90(a3);
       break;
      case 13:
       result = sub_804205E(a3, a1, v9);
       break;
      case 14:
       result = sub_80420DE(a3, a1, v9, (char *)v19 + 1, v19);
       break;
      case 15:
       result = sub_80421E0(a3, a1, v9);
       break;
      case 16:
       result = sub_804229C(a3);
       break;
      case 17:
       result = sub_8042430(a3);
       break;
      case 18:
       result = sub_80425C8(a3);
       break;
      case 19:
       result = sub_80427B6(a3);
       break;
      case 20:
       result = sub_8044354(a3, a1, v9, a2, (char *)v19 + 1, v19);
       break;
      case 21:
       result = sub_8042950(a3);
       break;
      case 22:
       result = sub_8042B58(a3);
       break;
      case 23:
       result = sub_8042F78(a3);
       break;
      case 24:
       result = sub_8042D42(a3);
       break;
      case 25:
       result = sub_8044718(a3);
       break;
      case 26:
       result = sub_8043126(a3, a1, v9, (char *)v19 + 1, v19);
       break;
      case 27:
       result = sub_80432BE(a3, a1, v9);
       break;
      case 28:
       result = sub_80434A4(a3);
       break;
      case 29:
       result = sub_8043B1C(a3, a1, v9, a2, (char *)v19 + 1, v19);
       break;
      case 30:
       result = sub_8043688(a3, a1, v9, (char *)v19 + 1, v19);
       break;
      case 31:
       result = sub_8043710(a3, a1, v9, (char *)v19 + 1, v19);
       break;
      case 32:
       result = sub_8043764(a3, a1, v9, (char *)v19 + 1, v19);
       break;
      case 33:
       result = sub_80438FA(a3, a1, v9);
       break;
      case 34:
       result = sub_804397C(a3, a1, v9);
       break;
      case 35:
       result = sub_8043A00(a3, a1, v9, (char *)v19 + 1, v19);
       break;
      case 36:
       result = sub_8043CC4(a3);
       break;
      case 37:
       result = sub_8044514(a3, a1, v9);
       break;
      case 38:
       result = sub_804463C(a3, a1, v9, a2, (char *)v19 + 1, v19);
       break;
      case 39:
       result = sub_8043F1C(a3);
       break;
      case 40:
       result = sub_80448D4(a3);
       break;
      case 41:
       result = sub_8044D1A(a3);
       break;
      case 42:
       result = sub_8044C6A(a3);
       break;
      case 43:
       result = sub_8044CA8(a3);
       break;
      default:
       break;
     }
    }
   }
   else
   {
    if ( !v10[9] )
     goto LABEL_22;
    if ( v13 == 3 )
    {
     result = v10[10];
     v18 = v10[11];
     if ( (unsigned __int16)(result + ((_WORD)v18 << 8)) < 0x42u )
     {
      v15 = 12 * (result + (v18 << 8));
      v16 = (unsigned __int8 *)&unk_8065844;
      goto LABEL_21;
     }
    }
    else
    {
     if ( v13 >= 3 )
      goto LABEL_22;
     result = v10[10];
     v17 = v10[11];
     if ( (unsigned __int16)(result + ((_WORD)v17 << 8)) < 0x104u )
     {
      result = byte_80559A4[0x2000 * v17 + 5 + 32 * result];
      goto LABEL_22;
     }
    }
   }
   ++v9;
   v11 += 28;
   v10 += 25;
  }
  while ( v9 < 4 );
 }
 return result;
}

/* @@ 0x0803C704 sub_803C704 | 326B | ghidra | callers(1): sub_803BD58 */
void sub_803C704(byte *param_1,undefined4 param_2,ushort *param_3,undefined4 param_4)
{
 int iVar1;
 uint uVar2;
 ushort *puVar3;
 uint uVar4;
 byte bVar5;
 undefined2 local_38;
 byte local_34;
 char local_33;
 byte local_32;
 undefined1 local_31;
 byte local_30 [4];
 undefined4 local_2c;
 undefined1 local_28;
 undefined1 local_27;
 undefined1 local_26;
 undefined4 uStack_24;
 uVar2 = 0;
 local_38 = 0;
 if (param_1 != (byte *)0x0 && param_3 != (ushort *)0x0) {
  uStack_24 = param_2;
  sub_803A48C(param_1,0x26,param_3,param_4);
  sub_802EEAC((uint)(byte)(*param_1 + 6),0x2b,(uint)(byte)(param_1[2] - 6));
  sub_802EEAC((uint)(byte)(*param_1 + 6),0x47,(uint)(byte)(param_1[2] - 6));
  sub_802EEAC((uint)(byte)(*param_1 + 6),99,(uint)(byte)(param_1[2] - 6));
  sub_80404A6(local_30,(undefined1 *)0x0,(undefined1 *)&uStack_24);
  if (local_30[0] == 7) {
   if ((&DAT_080559ac)[(uint)*param_3 * 0x20] != '\0') {
    local_30[0] = 6;
   }
   uVar2 = (uint)(byte)((&DAT_080559a4)[(uint)*param_3 * 0x20] + 1);
  }
  local_27 = 0;
  local_26 = 0;
  uVar4 = 0;
  bVar5 = 0xf;
  puVar3 = param_3;
  do {
   param_1[1] = bVar5;
   if ((char)puVar3[3] != -1) {
    local_34 = *param_1 + 9;
    local_33 = param_1[1] + 9;
    local_32 = 0x96;
    local_31 = 0;
    local_2c = *(undefined4 *)
          (*(int *)(&LAB_080559c0 + (uint)*param_3 * 0x20) + (uVar2 + (byte)puVar3[3]) * 4
          );
    iVar1 = sub_803071C(*(uint **)(*(int *)(&LAB_080559c0 + (uint)*param_3 * 0x20) +
                   (uVar2 + (byte)puVar3[3]) * 4));
    local_28 = (undefined1)iVar1;
    sub_803E4F4(0,uVar4 & 0xff,local_30,(uint)local_32,(undefined1 *)((int)&local_38 + 1),
          &local_38);
    sub_803A65E(&local_34,local_30,'\0',(uint)local_38._1_1_,(char)local_38);
   }
   uVar4 = uVar4 + 1;
   bVar5 = bVar5 + 0x1c;
   puVar3 = (ushort *)((int)puVar3 + 1);
  } while ((int)uVar4 < 4);
 }
 return;
}

/* @@ 0x0803C850 sub_803C850 | 400B | hexrays | callers(1): sub_803BD58 */
int __fastcall sub_803C850(unsigned __int8 *a1, int a2, int a3)
{
 int result; // r0
 int v6; // r7
 bool v7; // zf
 int v8; // r5
 int v9; // r2
 int v10; // r3
 _BYTE *v11; // r0
 int v12; // r1
 int v13; // r2
 int v14; // r3
 int v15; // r2
 int v16; // r3
 _BYTE *v17; // r10
 int v18; // r7
 unsigned __int8 v19; // r5
 int v20; // r9
 unsigned __int8 v21; // r0
 int v22; // r6
 unsigned __int8 v23; // r0
 __int16 v24; // [sp+8h] [bp-28h] BYREF
 unsigned __int8 v25; // [sp+Ch] [bp-24h] BYREF
 unsigned __int8 v26; // [sp+Dh] [bp-23h]
 unsigned __int8 v27; // [sp+Eh] [bp-22h]
 unsigned __int8 v28; // [sp+Fh] [bp-21h]
 result = 0;
 v24 = 0;
 v6 = 0;
 v7 = a1 == 0;
 if ( a1 )
  v7 = a3 == 0;
 if ( !v7 )
 {
  v8 = a3 + 4;
  sub_8030648(&unk_20001B6C, 0x94u);
  sub_803A48C(a1, 38, v9, v10);
  v11 = (_BYTE *)(a3 + 4);
  v12 = 70;
  do
  {
   if ( *(_BYTE *)(v6 + v8) == 42 )
   {
    if ( *(_BYTE *)(a3 + 74) == 32 )
    {
     v13 = a3 + 1;
     v14 = 3;
     do
     {
      *((_BYTE *)&unk_20001B6C + v6) = *(_BYTE *)(v13 + 74);
      *((_BYTE *)&unk_20001B6C + v6 + 74) = 1;
      v6 = (unsigned __int8)(v6 + 1);
      ++v13;
      --v14;
     }
     while ( v14 );
    }
    else
    {
     v15 = a3;
     v16 = 4;
     do
     {
      *((_BYTE *)&unk_20001B6C + v6) = *(_BYTE *)(v15 + 74);
      *((_BYTE *)&unk_20001B6C + v6 + 74) = 1;
      v6 = (unsigned __int8)(v6 + 1);
      ++v15;
      --v16;
     }
     while ( v16 );
    }
   }
   else
   {
    *((_BYTE *)&unk_20001B6C + v6) = *v11;
    *((_BYTE *)&unk_20001B6C + v6 + 74) = 0;
    v6 = (unsigned __int8)(v6 + 1);
   }
   ++v11;
   --v12;
  }
  while ( v12 );
  v25 = *a1 + 5;
  v26 = a1[1] + 5;
  v27 = -102;
  v28 = 12;
  v17 = &unk_20001B6C;
  v18 = 0;
  v19 = 74;
  v20 = 6;
  do
  {
   sub_802FD88(3, (int)v17, 74, v27, (int)&v24);
   v21 = v24;
   if ( v19 <= (unsigned int)(unsigned __int8)v24 )
    v21 = v19;
   LOBYTE(v24) = v21;
   v22 = 0;
   if ( v21 )
   {
    do
    {
     HIBYTE(v24) = v17[v22];
     v23 = sub_802FD88(3, (int)&v24 + 1, 1, 0, 0);
     if ( *((_BYTE *)&unk_20001B6C + v18 + v22 + 74) )
     {
      sub_802FBE8(v25, v26, v23, v28, 1);
      sub_8004BA0(3, (char *)&v24 + 1, 1, &v25, v26, 1);
     }
     else
     {
      sub_8004BA0(3, (char *)&v24 + 1, 1, &v25, v26, *((_BYTE *)&unk_20001B6C + v18 + v22 + 74));
     }
     v22 = (unsigned __int8)(v22 + 1);
    }
    while ( v22 < (unsigned __int8)v24 );
   }
   v25 = *a1 + 4;
   v26 += v28 + 1;
   result = (unsigned __int8)v24;
   v17 += (unsigned __int8)v24;
   v18 = (unsigned __int8)(v24 + v18);
   v19 -= v24;
   --v20;
  }
  while ( v20 );
 }
 return result;
}

/* @@ 0x0803C9E0 sub_803C9E0 | 98B | hexrays | callers(1): sub_803BD58 */
unsigned __int8 *__fastcall sub_803C9E0(unsigned __int8 *result, int a2, int a3, int a4)
{
 unsigned __int8 *v4; // r5
 bool v6; // zf
 unsigned __int8 v7; // r0
 char v8[4]; // [sp+0h] [bp-20h] BYREF
 unsigned __int8 v9[4]; // [sp+4h] [bp-1Ch] BYREF
 int v10; // [sp+8h] [bp-18h]
 char v11; // [sp+Ch] [bp-14h]
 char v12; // [sp+Dh] [bp-13h]
 v4 = result;
 v6 = result == 0;
 if ( result )
  v6 = a3 == 0;
 if ( !v6 )
 {
  sub_803A48C(result, 38, a3, a4);
  if ( *(_BYTE *)(a3 + 4) )
   v7 = 3;
  else
   v7 = 7;
  v9[0] = v7;
  v8[0] = *v4 + 5;
  v8[1] = v4[1] + 5;
  v8[2] = -102;
  v8[3] = 12;
  v12 = 0;
  v11 = 70;
  v10 = a3 + 5;
  return (unsigned __int8 *)sub_803A76A(v8, v9, 6, 1);
 }
 return result;
}

/* @@ 0x0803CA42 sub_803CA42 | 1104B | hexrays | callers(1): sub_803BD58 | strings: (UP);      ; RPT:; FRQ: */
unsigned int sub_803CA42()
{
 int v0; // r3
 unsigned __int8 v1; // r0
 char *v2; // r0
 unsigned int v3; // r0
 unsigned int v4; // r5
 unsigned int v5; // r0
 unsigned int v6; // r6
 unsigned __int8 v7; // r0
 char *v8; // r0
 unsigned __int8 v9; // r0
 int v10; // r0
 char *v11; // r0
 unsigned __int8 v12; // r0
 unsigned __int8 v13; // r0
 unsigned __int8 v15; // [sp+8h] [bp-48h] BYREF
 char v16; // [sp+9h] [bp-47h]
 __int16 v17; // [sp+Ah] [bp-46h]
 __int16 v18; // [sp+Ch] [bp-44h] BYREF
 unsigned __int8 v19[2]; // [sp+Eh] [bp-42h] BYREF
 unsigned __int8 v20[4]; // [sp+10h] [bp-40h] BYREF
 char *v21; // [sp+14h] [bp-3Ch]
 unsigned __int8 v22; // [sp+18h] [bp-38h]
 char v23; // [sp+19h] [bp-37h]
 char v24; // [sp+1Ah] [bp-36h]
 void *v25; // [sp+1Ch] [bp-34h] BYREF
 int v26[2]; // [sp+20h] [bp-30h] BYREF
 _DWORD v27[10]; // [sp+28h] [bp-28h] BYREF
 v18 = 0;
 sub_80404A6(0, v19, 0);
 v15 = 5;
 v16 = 17;
 v17 = 3104;
 v20[0] = 7;
 v23 = 0;
 v24 = 0;
 v22 = 5;
 v21 = &byte_20001075;
 sub_803A5D4(&v15, v20, 0);
 if ( byte_20001074 < 0 )
 {
  v15 = 83;
  v16 = 17;
  v17 = 0;
  v25 = &unk_804CD7C;
  sub_803A74A(&v15, (int *)&v25, 0, v0);
 }
 if ( (byte_20001074 & 0x40) != 0 )
 {
  v15 = 107;
  v16 = 17;
  v17 = 0;
  v25 = &unk_804CD84;
  sub_803A74A(&v15, (int *)&v25, 0, v0);
 }
 if ( (byte_20001074 & 0x20) != 0 )
 {
  v15 = -126;
  v16 = 18;
  v17 = 2579;
  v20[0] = 2;
  v23 = 0;
  v22 = 5;
  v21 = "(UP)";
  sub_803A5D4(&v15, v20, 0);
 }
 v15 = 15;
 v16 = 32;
 v17 = 3216;
 v23 = 0;
 sub_8030648(v27, 0x18u);
 sub_8030648(v26, 6u);
 if ( byte_2000107A == 1 )
 {
  v20[0] = 3;
  sub_802FD28((int)&byte_2000108D, 13);
  v22 = v1;
  v2 = &byte_2000108D;
 }
 else
 {
  v20[0] = v19[0];
  sub_802FD28((int)&byte_2000107B, 18);
  v4 = v3;
  sub_8030688(v27, (int *)&byte_2000107B, v3);
  sub_802FD28((int)&byte_20001095, 5);
  v6 = v5;
  sub_8030688(v26, (int *)&byte_20001095, v5);
  if ( sub_8040ECC("     ", v26, 5) )
   sub_8030688((_DWORD *)((char *)v27 + v4), v26, v6);
  v22 = (unsigned __int8)sub_803071C((unsigned __int8 *)v27);
  v2 = (char *)v27;
 }
 v21 = v2;
 sub_803E4F4(0, 0, v20, (unsigned __int8)v17, (char *)&v18 + 1, &v18);
 sub_803A65E(&v15, v20, 0, HIBYTE(v18), v18);
 v15 = 21;
 v16 = 45;
 v17 = 3084;
 v20[0] = 7;
 v23 = 0;
 v22 = 3;
 v21 = (char *)byte_803CE98;
 sub_8004F70(byte_803CE98, &v15, 45, 7, 0);
 v15 = 33;
 v16 = 45;
 v17 = 3198;
 v23 = 0;
 if ( byte_2000109A == 1 )
 {
  v20[0] = 3;
  sub_802FD28((int)&unk_200010AD, 13);
  v22 = v7;
  v8 = (char *)&unk_200010AD;
 }
 else
 {
  v20[0] = v19[0];
  sub_802FD28((int)&unk_2000109B, 18);
  v22 = v9;
  v8 = (char *)&unk_2000109B;
 }
 v21 = v8;
 sub_803E4F4(0, 1, v20, (unsigned __int8)v17, (char *)&v18 + 1, &v18);
 sub_803A65E(&v15, v20, 0, HIBYTE(v18), v18);
 v10 = ((unsigned __int8)byte_20001074 >> 3) & 3;
 if ( v10 == 1 )
 {
  v15 = 15;
  v16 = 94;
  v17 = 3096;
  v20[0] = 7;
  v23 = 0;
  v22 = 5;
  v21 = "RPT:";
  sub_803A5D4(&v15, v20, 0);
  v15 = 41;
  v16 = 94;
  v17 = 3192;
  v23 = 0;
  if ( byte_200010BA )
  {
   v20[0] = 3;
   v22 = 13;
   v11 = (char *)&unk_200010CD;
  }
  else
  {
   v20[0] = v19[0];
   v22 = 18;
   v11 = (char *)&unk_200010BB;
  }
  v21 = v11;
  sub_803E4F4(0, 2, v20, (unsigned __int8)v17, (char *)&v18 + 1, &v18);
  sub_803A65E(&v15, v20, 0, HIBYTE(v18), v18);
 }
 else if ( v10 == 2 )
 {
  v15 = 15;
  v16 = 94;
  v17 = 3096;
  v20[0] = 7;
  v23 = 0;
  v22 = 5;
  v21 = "FRQ:";
  sub_803A5D4(&v15, v20, 0);
  v15 = 41;
  v16 = 94;
  v17 = 3144;
  v20[0] = 3;
  v23 = 2;
  v22 = 10;
  v21 = (char *)&unk_200010DA;
  sub_803A5D4(&v15, v20, 0);
 }
 v15 = 15;
 v16 = 63;
 v17 = 3216;
 v23 = 0;
 if ( byte_2000104D < 0 )
  v12 = 6;
 else
  v12 = 3;
 v20[0] = v12;
 sub_802FD28((int)&unk_200010E4, 20);
 v22 = v13;
 v21 = (char *)&unk_200010E4;
 sub_803A76A((char *)&v15, v20, 2, 1);
 v15 = 15;
 v16 = 113;
 v17 = 3202;
 v20[0] = 3;
 v23 = 0;
 v22 = 18;
 v21 = &byte_200010F8;
 return sub_803A5D4(&v15, v20, 0);
}

/* @@ 0x0803CECC sub_803CECC | 502B | hexrays | callers(2): sub_803BD58, sub_803C704 | strings: [  ] */
void __fastcall sub_803CECC(unsigned __int8 *a1, int a2, int a3, int a4)
{
 bool v6; // zf
 int v7; // r6
 int v8; // r7
 char v9; // r8
 int v10; // r0
 bool v11; // zf
 unsigned __int8 v12; // r1
 int v13; // r2
 bool v14; // zf
 unsigned __int8 v15; // r0
 unsigned __int8 v16; // r0
 int v17; // r5
 const char *v18; // r0
 unsigned __int8 v19; // [sp+8h] [bp-38h] BYREF
 unsigned __int8 v20; // [sp+9h] [bp-37h]
 unsigned __int8 v21; // [sp+Ah] [bp-36h]
 char v22; // [sp+Bh] [bp-35h]
 unsigned __int8 v23; // [sp+Ch] [bp-34h] BYREF
 _BYTE v24[3]; // [sp+Dh] [bp-33h] BYREF
 unsigned __int8 v25[4]; // [sp+10h] [bp-30h] BYREF
 const char *v26; // [sp+14h] [bp-2Ch]
 unsigned __int8 v27; // [sp+18h] [bp-28h]
 char v28; // [sp+19h] [bp-27h]
 int v29; // [sp+1Ch] [bp-24h] BYREF
 v29 = a2;
 v6 = a1 == 0;
 if ( a1 )
  v6 = a3 == 0;
 if ( !v6 )
 {
  sub_803A48C(a1, 38, a3, a4);
  sub_802EEAC((unsigned __int8)(*a1 + 6), 0x2Bu, (unsigned __int8)(a1[2] - 6));
  sub_802EEAC((unsigned __int8)(*a1 + 6), 0x47u, (unsigned __int8)(a1[2] - 6));
  sub_802EEAC((unsigned __int8)(*a1 + 6), 0x63u, (unsigned __int8)(a1[2] - 6));
  v7 = 0;
  v8 = a3;
  v9 = 15;
  do
  {
   v10 = *(unsigned __int8 *)(v8 + 6);
   v11 = v10 == 255;
   if ( v10 == 255 )
    v11 = *(unsigned __int8 *)(v8 + 7) == 255;
   if ( !v11 )
   {
    a1[1] = v9;
    v19 = *a1 + 9;
    v12 = a1[1] + 5;
    v20 = v12;
    v21 = 21;
    v22 = 19;
    v13 = *(unsigned __int8 *)(a3 + 15);
    v14 = v13 == v7 + 1;
    if ( v13 != v7 + 1 )
     v14 = *(unsigned __int8 *)(a3 + 14) == v7 + 1;
    if ( v14 )
    {
     sub_802FBE8(v19, v12, 21, 19, 1);
     sub_802F358((unsigned __int8)(*a1 + 11), (unsigned __int8)(a1[1] + 7), (char *)(v8 + 6), 0, 1);
    }
    else
    {
     sub_802F358((unsigned __int8)(*a1 + 11), (unsigned __int8)(a1[1] + 7), (char *)(v8 + 6), 0, 0);
    }
    v19 = *a1 + 31;
    v20 = a1[1] + 9;
    v21 = 24;
    v22 = 12;
    v25[0] = 7;
    v28 = 0;
    sub_802FD28((int)"[  ]", 5);
    v27 = v15;
    v26 = "[  ]";
    sub_803A5D4(&v19, v25, 0);
    v19 = *a1 + 37;
    v20 = a1[1] + 11;
    v21 = 12;
    v22 = 7;
    v25[0] = 1;
    v28 = 1;
    sub_802FD28(v8 + 6, 2);
    v27 = v16;
    v26 = (const char *)(v8 + 6);
    sub_803A5D4(&v19, v25, 0);
    v19 = *a1 + 59;
    v20 = a1[1] + 9;
    v21 = 102;
    v22 = 12;
    v28 = 0;
    v17 = sub_802FBA8((_BYTE *)(v8 + 6));
    sub_80404A6(v25, 0, &v29);
    if ( v25[0] == 3 )
    {
     v27 = (unsigned __int8)sub_803071C(*(unsigned __int8 **)(v17 + 4));
     v18 = *(const char **)(v17 + 4);
    }
    else
    {
     if ( *(_BYTE *)v17 )
      v25[0] = 6;
     v27 = (unsigned __int8)sub_803071C(*(unsigned __int8 **)(v17 + 8));
     v18 = *(const char **)(v17 + 8);
    }
    v26 = v18;
    sub_803E4F4(0, (unsigned __int8)v7, v25, v21, v24, &v23);
    sub_803A65E(&v19, v25, 0, v24[0], v23);
   }
   ++v7;
   v9 += 28;
   v8 += 2;
  }
  while ( v7 < 4 );
 }
}

/* @@ 0x0803D0CC sub_803D0CC | 274B | hexrays | callers(1): sub_803BD58 */
void __fastcall sub_803D0CC(unsigned __int8 *a1, int a2, int a3, int a4)
{
 int v5; // r7
 bool v6; // zf
 int v7; // r5
 char v8; // r6
 char v9; // r0
 char v10; // r0
 __int16 v11; // [sp+8h] [bp-28h] BYREF
 unsigned __int8 v12; // [sp+Ch] [bp-24h] BYREF
 char v13; // [sp+Dh] [bp-23h]
 char v14; // [sp+Eh] [bp-22h]
 char v15; // [sp+Fh] [bp-21h]
 unsigned __int8 v16[4]; // [sp+10h] [bp-20h] BYREF
 int v17; // [sp+14h] [bp-1Ch]
 char v18; // [sp+18h] [bp-18h]
 char v19; // [sp+19h] [bp-17h]
 char v20; // [sp+1Ah] [bp-16h]
 v5 = a3;
 v11 = 0;
 v6 = a1 == 0;
 if ( a1 )
  v6 = a3 == 0;
 if ( !v6 )
 {
  sub_803A48C(a1, 38, a3, a4);
  sub_802EEAC((unsigned __int8)(*a1 + 6), 0x2Bu, (unsigned __int8)(a1[2] - 6));
  sub_802EEAC((unsigned __int8)(*a1 + 6), 0x47u, (unsigned __int8)(a1[2] - 6));
  sub_802EEAC((unsigned __int8)(*a1 + 6), 0x63u, (unsigned __int8)(a1[2] - 6));
  v7 = 0;
  v8 = 15;
  do
  {
   a1[1] = v8;
   v19 = 0;
   v16[0] = 7;
   v20 = 0;
   v17 = v5 + 6;
   sub_802FD28(v5 + 6, 3);
   v18 = v9;
   v12 = *a1 + 10;
   v13 = a1[1] + 9;
   v14 = 18;
   v15 = 12;
   sub_803A5D4(&v12, v16, 0);
   sub_80404A6(0, v16, 0);
   v19 = 0;
   v17 = v5 + 9;
   sub_802FD28(v5 + 9, 16);
   v18 = v10;
   v12 = *a1 + 30;
   v13 = a1[1] + 9;
   v14 = -124;
   sub_803E4F4(0, (unsigned __int8)v7, v16, 132, (char *)&v11 + 1, &v11);
   sub_803A65E(&v12, v16, 0, HIBYTE(v11), v11);
   ++v7;
   v8 += 28;
   v5 += 19;
  }
  while ( v7 < 4 );
 }
}

/* @@ 0x0803D1DE sub_803D1DE | 366B | hexrays | callers(1): sub_803BD58 */
void __fastcall sub_803D1DE(unsigned __int8 *a1, int a2, int a3, int a4)
{
 int v5; // r7
 bool v6; // zf
 int v7; // r5
 char i; // r6
 int v9; // r0
 char v10; // r0
 char v11; // r0
 char v12; // r0
 __int16 v13; // [sp+8h] [bp-28h] BYREF
 unsigned __int8 v14; // [sp+Ch] [bp-24h] BYREF
 char v15; // [sp+Dh] [bp-23h]
 char v16; // [sp+Eh] [bp-22h]
 char v17; // [sp+Fh] [bp-21h]
 unsigned __int8 v18[4]; // [sp+10h] [bp-20h] BYREF
 int v19; // [sp+14h] [bp-1Ch]
 char v20; // [sp+18h] [bp-18h]
 char v21; // [sp+19h] [bp-17h]
 char v22; // [sp+1Ah] [bp-16h]
 v5 = a3;
 v13 = 0;
 v6 = a1 == 0;
 if ( a1 )
  v6 = a3 == 0;
 if ( !v6 )
 {
  sub_803A48C(a1, 38, a3, a4);
  sub_802EEAC((unsigned __int8)(*a1 + 6), 0x2Bu, (unsigned __int8)(a1[2] - 6));
  sub_802EEAC((unsigned __int8)(*a1 + 6), 0x47u, (unsigned __int8)(a1[2] - 6));
  sub_802EEAC((unsigned __int8)(*a1 + 6), 0x63u, (unsigned __int8)(a1[2] - 6));
  v7 = 0;
  for ( i = 15; ; i += 28 )
  {
   a1[1] = i;
   v9 = *(unsigned __int8 *)(v5 + 6);
   if ( !*(_BYTE *)(v5 + 6) )
    break;
   if ( v9 == 1 )
   {
    v21 = 0;
    v18[0] = 7;
    v22 = 0;
    v19 = v5 + 7;
    sub_802FD28(v5 + 7, 2);
    v20 = v11;
    v14 = *a1 + 10;
    v15 = a1[1] + 9;
    v16 = 12;
    v17 = 12;
    sub_803A5D4(&v14, v18, 0);
    sub_80404A6(0, v18, 0);
    v21 = 0;
    v19 = v5 + 9;
    sub_802FD28(v5 + 9, 16);
    v20 = v12;
    v14 = *a1 + 24;
    v15 = a1[1] + 9;
    v16 = -118;
    v17 = 12;
    sub_803E4F4(0, (unsigned __int8)v7, v18, 138, (char *)&v13 + 1, &v13);
    goto LABEL_9;
   }
LABEL_10:
   ++v7;
   v5 += 19;
   if ( v7 >= 4 )
    return;
  }
  sub_80404A6(v9, v18, 0);
  v21 = 0;
  v22 = 0;
  v19 = v5 + 9;
  sub_802FD28(v5 + 9, 16);
  v20 = v10;
  v14 = *a1 + 10;
  v15 = a1[1] + 9;
  v16 = -106;
  v17 = 12;
  sub_803E4F4(0, (unsigned __int8)v7, v18, 150, (char *)&v13 + 1, &v13);
LABEL_9:
  sub_803A65E(&v14, v18, 0, HIBYTE(v13), v13);
  goto LABEL_10;
 }
}

/* @@ 0x0803D34C sub_803D34C | 858B | hexrays | callers(1): sub_803BDA6 */
int __fastcall sub_803D34C(int a1, int a2, int a3, int a4)
{
 int v4; // r3
 void *v5; // r0
 unsigned __int8 v6; // r0
 char v7; // r0
 char v8; // r0
 char v9; // r0
 char v10; // r0
 char v11; // r0
 char v12; // r0
 unsigned __int8 v13; // r0
 char v14; // r0
 char *v15; // r0
 char v16; // r0
 char v17; // r0
 int result; // r0
 int v19; // [sp+8h] [bp-28h] BYREF
 __int16 v20; // [sp+Ch] [bp-24h] BYREF
 unsigned __int8 v21[4]; // [sp+10h] [bp-20h] BYREF
 char *v22; // [sp+14h] [bp-1Ch]
 char v23; // [sp+18h] [bp-18h]
 char v24; // [sp+19h] [bp-17h]
 char v25; // [sp+1Ah] [bp-16h]
 int v26[5]; // [sp+1Ch] [bp-14h] BYREF
 v20 = 0;
 v19 = 6145;
 v26[0] = (int)&unk_804CB38;
 sub_803A74A((unsigned __int8 *)&v19, v26, 0, a4);
 LOWORD(v19) = 8449;
 switch ( byte_2000107B )
 {
  case 1:
   v5 = &unk_804CC44;
   goto LABEL_11;
  case 0:
   goto LABEL_12;
  case 3:
   v5 = &unk_804CC5C;
   goto LABEL_11;
 }
 if ( (unsigned __int8)byte_2000107B < 3u )
 {
  v5 = &unk_804CC4C;
LABEL_11:
  v26[0] = (int)v5;
  sub_803A74A((unsigned __int8 *)&v19, v26, 0, v4);
  goto LABEL_12;
 }
 if ( byte_2000107B == 4 )
 {
  v5 = &unk_804CC54;
  goto LABEL_11;
 }
LABEL_12:
 HIBYTE(v19) = 0;
 v25 = 0;
 if ( !byte_2000107C )
 {
  if ( byte_2000104D < 0 )
  {
   if ( (byte_2000104D & 0x20) != 0 )
    v6 = 8;
   else
    v6 = 7;
  }
  else
  {
   if ( (byte_2000104D & 0x20) != 0 )
   {
    v21[0] = 4;
    v7 = 20;
LABEL_23:
    BYTE1(v19) = v7;
    LOBYTE(v19) = 33;
    BYTE2(v19) = -100;
    sub_802FD28((int)&byte_2000107D, 16);
    v23 = v8;
    v22 = &byte_2000107D;
    v24 = 0;
    sub_803E4F4(0, 0, v21, BYTE2(v19), (char *)&v20 + 1, &v20);
    sub_803A65E((unsigned __int8 *)&v19, v21, 0, HIBYTE(v20), v20);
    qmemcpy(&v19, "!%0", 3);
    v21[0] = 1;
    sub_802FD28((int)&byte_2000108D, 8);
    v23 = v9;
    v22 = &byte_2000108D;
    v24 = 0;
    sub_803A5D4((unsigned __int8 *)&v19, v21, 0);
    goto LABEL_28;
   }
   v6 = 3;
  }
  v21[0] = v6;
  v7 = 23;
  goto LABEL_23;
 }
 if ( byte_2000107C == 1 )
 {
  if ( (byte_2000104D & 0x20) != 0 )
  {
   v21[0] = 4;
   v10 = 25;
  }
  else
  {
   v21[0] = 3;
   v10 = 28;
  }
  BYTE1(v19) = v10;
  LOBYTE(v19) = 33;
  BYTE2(v19) = -100;
  sub_802FD28((int)&byte_2000108D, 8);
  v23 = v11;
  v22 = &byte_2000108D;
  v24 = 0;
  sub_803E4F4(0, 0, v21, BYTE2(v19), (char *)&v20 + 1, &v20);
  sub_803A65E((unsigned __int8 *)&v19, v21, 0, HIBYTE(v20), v20);
 }
LABEL_28:
 if ( byte_20001095 )
 {
  v19 = 13569;
  v26[0] = (int)&unk_804CB5C;
  sub_803A74A((unsigned __int8 *)&v19, v26, 0, v4);
 }
 if ( byte_200010B9 )
  v12 = -124;
 else
  v12 = -100;
 BYTE2(v19) = v12;
 LOWORD(v19) = 13089;
 v24 = 0;
 v25 = 0;
 if ( !(_BYTE)word_20001096 )
 {
  if ( byte_2000104D < 0 )
  {
   if ( (byte_2000104D & 0x20) != 0 )
    v13 = 8;
   else
    v13 = 7;
  }
  else
  {
   if ( (byte_2000104D & 0x20) != 0 )
   {
    v21[0] = 4;
    BYTE1(v19) -= 3;
LABEL_45:
    sub_802FD28((int)&word_20001096 + 1, 16);
    v23 = v14;
    v15 = (char *)&word_20001096 + 1;
LABEL_54:
    v22 = v15;
    sub_803E4F4(0, 1, v21, BYTE2(v19), (char *)&v20 + 1, &v20);
    sub_803A65E((unsigned __int8 *)&v19, v21, 0, HIBYTE(v20), v20);
    goto LABEL_55;
   }
   v13 = 3;
  }
  v21[0] = v13;
  goto LABEL_45;
 }
 if ( (unsigned __int8)word_20001096 == 2 )
 {
  if ( (byte_2000104D & 0x20) != 0 )
  {
   v21[0] = 4;
   BYTE1(v19) -= 3;
  }
  else
  {
   v21[0] = 3;
  }
  sub_802FD28((int)&unk_200010AF, 10);
  v23 = v17;
  v15 = (char *)&unk_200010AF;
  goto LABEL_54;
 }
 if ( (unsigned __int8)word_20001096 < 2u )
 {
  if ( (byte_2000104D & 0x20) != 0 )
  {
   v21[0] = 4;
   BYTE1(v19) -= 3;
  }
  else
  {
   v21[0] = 3;
  }
  sub_802FD28((int)&unk_200010A7, 8);
  v23 = v16;
  v15 = (char *)&unk_200010A7;
  goto LABEL_54;
 }
LABEL_55:
 if ( byte_200010B9 )
 {
  v19 = 13486;
  v26[0] = (int)&unk_804CD24;
  sub_803A74A((unsigned __int8 *)&v19, v26, 0, v4);
 }
 result = ((unsigned __int8)byte_2000107A >> 5) & 3;
 if ( result == 1 )
 {
  v19 = 421270785;
  return sub_802FBE8(1u, 0x15u, 28, 25, 1);
 }
 else if ( result == 2 )
 {
  v19 = 432411905;
  return sub_802FBE8(1u, 0x15u, 198, 25, 1);
 }
 return result;
}

/* @@ 0x0803D6B8 sub_803D6B8 | 1014B | hexrays | callers(1): sub_803BDA6 */
int __fastcall sub_803D6B8(int a1, int a2, int a3, int a4)
{
 int v4; // r3
 void *v5; // r0
 unsigned __int8 v6; // r0
 char v7; // r0
 char *v8; // r0
 char v9; // r0
 unsigned __int8 v10; // r0
 char v11; // r0
 char v12; // r0
 char v13; // r0
 int v14; // r0
 char v15; // r0
 char v16; // r0
 char v17; // r0
 char v18; // r0
 int v19; // r0
 char v20; // r1
 char v21; // r0
 int result; // r0
 int v23; // [sp+8h] [bp-28h] BYREF
 __int16 v24; // [sp+Ch] [bp-24h] BYREF
 unsigned __int8 v25[4]; // [sp+10h] [bp-20h] BYREF
 char *v26; // [sp+14h] [bp-1Ch]
 char v27; // [sp+18h] [bp-18h]
 char v28; // [sp+19h] [bp-17h]
 char v29; // [sp+1Ah] [bp-16h]
 int v30[5]; // [sp+1Ch] [bp-14h] BYREF
 v24 = 0;
 v23 = 5889;
 v30[0] = (int)&unk_804CB38;
 sub_803A74A((unsigned __int8 *)&v23, v30, 0, a4);
 LOWORD(v23) = 8193;
 switch ( byte_2000107B )
 {
  case 1:
   v5 = &unk_804CCD4;
   goto LABEL_11;
  case 0:
   goto LABEL_12;
  case 3:
   v5 = &unk_804CCEC;
   goto LABEL_11;
 }
 if ( (unsigned __int8)byte_2000107B < 3u )
 {
  v5 = &unk_804CCDC;
LABEL_11:
  v30[0] = (int)v5;
  sub_803A74A((unsigned __int8 *)&v23, v30, 0, v4);
  goto LABEL_12;
 }
 if ( byte_2000107B == 4 )
 {
  v5 = &unk_804CCE4;
  goto LABEL_11;
 }
LABEL_12:
 LOWORD(v23) = 6433;
 BYTE2(v23) = -100;
 v28 = 0;
 v29 = 0;
 if ( !byte_2000107C )
 {
  if ( byte_2000104D < 0 )
  {
   if ( (byte_2000104D & 0x20) != 0 )
    v6 = 8;
   else
    v6 = 7;
  }
  else
  {
   if ( (byte_2000104D & 0x20) != 0 )
   {
    v25[0] = 4;
    BYTE1(v23) -= 3;
LABEL_21:
    sub_802FD28((int)&byte_2000107D, 16);
    v27 = v7;
    v8 = &byte_2000107D;
    goto LABEL_27;
   }
   v6 = 3;
  }
  v25[0] = v6;
  goto LABEL_21;
 }
 if ( byte_2000107C != 1 )
  goto LABEL_28;
 if ( (byte_2000104D & 0x20) != 0 )
 {
  v25[0] = 4;
  BYTE1(v23) -= 3;
 }
 else
 {
  v25[0] = 3;
 }
 sub_802FD28((int)&byte_2000108D, 8);
 v27 = v9;
 v8 = &byte_2000108D;
LABEL_27:
 v26 = v8;
 sub_803E4F4(0, 0, v25, BYTE2(v23), (char *)&v24 + 1, &v24);
 sub_803A65E((unsigned __int8 *)&v23, v25, 0, HIBYTE(v24), v24);
LABEL_28:
 if ( byte_20001095 )
 {
  v23 = 12801;
  v30[0] = (int)&unk_804CB5C;
  sub_803A74A((unsigned __int8 *)&v23, v30, 0, v4);
 }
 HIBYTE(v23) = 0;
 v29 = 0;
 if ( !(_BYTE)word_20001096 )
 {
  if ( byte_2000104D < 0 )
  {
   if ( (byte_2000104D & 0x20) != 0 )
    v10 = 8;
   else
    v10 = 7;
  }
  else
  {
   if ( (byte_2000104D & 0x20) != 0 )
   {
    v25[0] = 4;
    v11 = 40;
LABEL_42:
    BYTE1(v23) = v11;
    if ( byte_200010B9 )
     v12 = -124;
    else
     v12 = -100;
    BYTE2(v23) = v12;
    LOBYTE(v23) = 33;
    sub_802FD28((int)&word_20001096 + 1, 16);
    v27 = v13;
    v26 = (char *)&word_20001096 + 1;
    v28 = 0;
    sub_803E4F4(0, 1, v25, BYTE2(v23), (char *)&v24 + 1, &v24);
    sub_803A65E((unsigned __int8 *)&v23, v25, 0, HIBYTE(v24), v24);
    qmemcpy(&v23, "!88", 3);
    v25[0] = 2;
    sub_802FD28((int)&unk_200010AF, 10);
    v27 = v14;
    v26 = (char *)&unk_200010AF;
    v28 = 2;
    sub_8030046(&unk_200010AF, v14);
    sub_803A5D4((unsigned __int8 *)&v23, v25, 0);
    qmemcpy(&v23, "g90", 3);
    v25[0] = 1;
    sub_802FD28((int)&unk_200010A7, 8);
    v27 = v15;
    v26 = (char *)&unk_200010A7;
    v28 = 0;
    goto LABEL_58;
   }
   v10 = 3;
  }
  v25[0] = v10;
  v11 = 43;
  goto LABEL_42;
 }
 if ( (unsigned __int8)word_20001096 == 2 )
 {
  if ( (byte_2000104D & 0x20) != 0 )
  {
   v25[0] = 4;
   v21 = 45;
  }
  else
  {
   v25[0] = 3;
   v21 = 48;
  }
  BYTE1(v23) = v21;
  LOBYTE(v23) = 33;
  BYTE2(v23) = -124;
  sub_802FD28((int)&unk_200010AF, 10);
  v27 = v19;
  v26 = (char *)&unk_200010AF;
  v20 = 0;
  goto LABEL_57;
 }
 if ( (unsigned __int8)word_20001096 < 2u )
 {
  if ( (byte_2000104D & 0x20) != 0 )
  {
   v25[0] = 4;
   v16 = 40;
  }
  else
  {
   v25[0] = 3;
   v16 = 43;
  }
  BYTE1(v23) = v16;
  if ( byte_200010B9 )
   v17 = -124;
  else
   v17 = -100;
  BYTE2(v23) = v17;
  LOBYTE(v23) = 33;
  sub_802FD28((int)&unk_200010A7, 8);
  v27 = v18;
  v26 = (char *)&unk_200010A7;
  v28 = 0;
  sub_803E4F4(0, 1, v25, BYTE2(v23), (char *)&v24 + 1, &v24);
  sub_803A65E((unsigned __int8 *)&v23, v25, 0, HIBYTE(v24), v24);
  qmemcpy(&v23, "!88", 3);
  v25[0] = 2;
  sub_802FD28((int)&unk_200010AF, 10);
  v27 = v19;
  v26 = (char *)&unk_200010AF;
  v20 = 2;
LABEL_57:
  v28 = v20;
  sub_8030046(&unk_200010AF, v19);
LABEL_58:
  sub_803A5D4((unsigned __int8 *)&v23, v25, 0);
 }
 if ( byte_200010B9 )
 {
  v23 = 11438;
  v30[0] = (int)&unk_804CD24;
  sub_803A74A((unsigned __int8 *)&v23, v30, 0, v4);
 }
 result = ((unsigned __int8)byte_2000107A >> 5) & 3;
 if ( result == 1 )
 {
  v23 = 421275905;
  return sub_802FBE8(1u, 0x29u, 28, 25, 1);
 }
 else if ( result == 2 )
 {
  v23 = 432417025;
  return sub_802FBE8(1u, 0x29u, 198, 25, 1);
 }
 return result;
}

/* @@ 0x0803DAAE sub_803DAAE | 240B | hexrays | callers(1): sub_803C038 */
void __fastcall sub_803DAAE(int a1, int a2, int a3, int a4)
{
 int v4; // r4
 char v5; // r5
 _DWORD *v6; // r6
 int v7; // r0
 unsigned __int8 v8; // [sp+8h] [bp-28h] BYREF
 unsigned __int8 v9; // [sp+9h] [bp-27h] BYREF
 _BYTE v10[2]; // [sp+Ah] [bp-26h] BYREF
 unsigned __int8 v11; // [sp+Ch] [bp-24h] BYREF
 char v12; // [sp+Dh] [bp-23h]
 unsigned __int8 v13; // [sp+Eh] [bp-22h]
 char v14; // [sp+Fh] [bp-21h]
 unsigned __int8 v15[4]; // [sp+10h] [bp-20h] BYREF
 int v16; // [sp+14h] [bp-1Ch]
 unsigned __int8 v17; // [sp+18h] [bp-18h]
 char v18; // [sp+19h] [bp-17h]
 char v19; // [sp+1Ah] [bp-16h]
 v10[0] = 0;
 v9 = 0;
 v18 = 0;
 v19 = 0;
 v4 = 0;
 v5 = 7;
 v6 = &dword_20001044;
 do
 {
  v11 = 10;
  v13 = -110;
  v14 = 29;
  v12 = v5;
  sub_803A48C(&v11, 38, a3, a4);
  if ( *((unsigned __int8 *)v6 + 594) != 255 )
  {
   sub_80404A6(v15, 0, &v8);
   v7 = 16 * *((unsigned __int8 *)v6 + 594) + 134622372;
   if ( v15[0] == 7 )
   {
    if ( byte_8062CA5[16 * *((unsigned __int8 *)v6 + 594) + 1] )
     v15[0] = 6;
   }
   v11 += 5;
   v12 += 9;
   v13 = -118;
   v14 = 12;
   v17 = (unsigned __int8)sub_803071C(*(unsigned __int8 **)(v7 + 4 * v8 + 4));
   v16 = *((_DWORD *)&unk_8062CA4 + 4 * *((unsigned __int8 *)v6 + 594) + v8 + 1);
   sub_803E4F4(12, (unsigned __int8)v4, v15, v13, v10, &v9);
   sub_803A65E(&v11, v15, 0, v10[0], v9);
  }
  ++v4;
  v6 = (_DWORD *)((char *)v6 + 50);
  v5 += 28;
 }
 while ( v4 < 4 );
}

/* @@ 0x0803DB9E sub_803DB9E | 278B | ghidra | callers(1): sub_803C038 */
void sub_803DB9E(void)
{
 int iVar1;
 uint uVar2;
 char cVar3;
 uint uVar4;
 undefined *puVar5;
 byte local_30;
 char local_2f;
 byte local_2e;
 undefined1 local_2d;
 undefined2 local_2c;
 undefined1 auStack_2a [2];
 byte local_28 [4];
 undefined4 local_24;
 undefined1 local_20;
 undefined1 local_1f;
 undefined1 local_1e;
 local_2c = 0;
 local_1e = 0;
 local_1f = 0;
 uVar2 = 0;
 cVar3 = '\a';
 puVar5 = &DAT_20001044;
 do {
  local_30 = 10;
  local_2e = 0x92;
  local_2d = 0x1d;
  local_2f = cVar3;
  sub_803E2BE(&local_30,uVar2 & 0xff);
  if (puVar5[0x252] != -1) {
   local_30 = 0x13;
   local_2f = local_2f + '\n';
   local_2e = 0x84;
   local_2d = 0;
   sub_80404A6(local_28,(undefined1 *)0x0,auStack_2a);
   iVar1 = (uint)DAT_20001293 * 0x10;
   if (local_28[0] == 7) {
    if ((&DAT_08062ca7)[iVar1] != '\0') {
     local_28[0] = 6;
    }
    uVar4 = (uint)(byte)(puVar5[0x252] + (&DAT_08062ca4)[iVar1] + 1);
    iVar1 = sub_803071C(*(uint **)(*(int *)(&DAT_08062cb0 + iVar1) + uVar4 * 4));
    local_20 = (undefined1)iVar1;
    local_24 = *(undefined4 *)(*(int *)(&DAT_08062cb0 + (uint)DAT_20001293 * 0x10) + uVar4 * 4);
   }
   else {
    iVar1 = sub_803071C(*(uint **)(*(int *)(&DAT_08062cb0 + iVar1) +
                   (uint)(byte)puVar5[0x252] * 4));
    local_20 = (undefined1)iVar1;
    local_24 = *(undefined4 *)
          (*(int *)(&DAT_08062cb0 + (uint)DAT_20001293 * 0x10) +
          (uint)(byte)puVar5[0x252] * 4);
   }
   sub_803E4F4(0xc,uVar2 & 0xff,local_28,(uint)local_2e,(undefined1 *)((int)&local_2c + 1),
         &local_2c);
   sub_803A65E(&local_30,local_28,'\0',(uint)local_2c._1_1_,(char)local_2c);
  }
  uVar2 = uVar2 + 1;
  puVar5 = puVar5 + 0x32;
  cVar3 = cVar3 + '\x1c';
 } while ((int)uVar2 < 4);
 return;
}

/* @@ 0x0803DCB4 sub_803DCB4 | 284B | hexrays | callers(1): sub_803C038 */
unsigned int __fastcall sub_803DCB4(int a1, int a2, int a3, int a4)
{
 char v4; // r4
 _DWORD *v5; // r5
 int v6; // r6
 unsigned int result; // r0
 unsigned __int8 v8; // [sp+0h] [bp-40h] BYREF
 char v9; // [sp+1h] [bp-3Fh]
 char v10; // [sp+2h] [bp-3Eh]
 char v11; // [sp+3h] [bp-3Dh]
 unsigned __int8 v12[4]; // [sp+4h] [bp-3Ch] BYREF
 int *v13; // [sp+8h] [bp-38h]
 char v14; // [sp+Ch] [bp-34h]
 char v15; // [sp+Dh] [bp-33h]
 char v16; // [sp+Eh] [bp-32h]
 char v17; // [sp+10h] [bp-30h] BYREF
 int v18; // [sp+14h] [bp-2Ch] BYREF
 _DWORD v19[3]; // [sp+18h] [bp-28h] BYREF
 _DWORD v20[7]; // [sp+24h] [bp-1Ch] BYREF
 v12[0] = 2;
 v16 = 0;
 v4 = 7;
 v5 = &dword_20001044;
 v6 = 4;
 do
 {
  v8 = 10;
  v10 = -110;
  v11 = 29;
  v9 = v4;
  sub_803A48C(&v8, 38, a3, a4);
  v9 += 10;
  v11 = 0;
  v8 = 15;
  v10 = 13;
  v15 = 0;
  v14 = 3;
  sub_8030688(&v18, (_DWORD *)((char *)v5 + 619), 3u);
  v13 = &v18;
  sub_803A5D4(&v8, v12, 0);
  v8 = 31;
  v10 = 56;
  v15 = 2;
  v14 = 10;
  sub_8030688(v20, (_DWORD *)((char *)v5 + 622), 0xAu);
  v13 = v20;
  sub_803A5D4(&v8, v12, 0);
  v8 = 88;
  v10 = 6;
  v15 = 0;
  v14 = 1;
  v17 = *((_BYTE *)v5 + 632);
  v13 = (int *)&v17;
  sub_803A5D4(&v8, v12, 0);
  v8 = 95;
  v10 = 56;
  v15 = 2;
  v14 = 10;
  sub_8030688(v19, (_DWORD *)((char *)v5 + 633), 0xAu);
  v13 = v19;
  result = sub_803A5D4(&v8, v12, 0);
  v5 = (_DWORD *)((char *)v5 + 50);
  v4 += 28;
  --v6;
 }
 while ( v6 );
 return result;
}

/* @@ 0x0803DDD0 sub_803DDD0 | 276B | hexrays | callers(2): sub_803C038, sub_803C10E */
void sub_803DDD0()
{
 int v0; // r4
 char v1; // r5
 _DWORD *v2; // r8
 int v3; // r0
 int v4; // r1
 char v5; // r0
 unsigned __int8 v6; // [sp+8h] [bp-38h] BYREF
 char v7; // [sp+9h] [bp-37h]
 unsigned __int8 v8; // [sp+Ah] [bp-36h]
 char v9; // [sp+Bh] [bp-35h]
 __int16 v10; // [sp+Ch] [bp-34h] BYREF
 _BYTE v11[4]; // [sp+10h] [bp-30h] BYREF
 unsigned __int8 v12[4]; // [sp+14h] [bp-2Ch] BYREF
 _BYTE *v13; // [sp+18h] [bp-28h]
 unsigned __int8 v14; // [sp+1Ch] [bp-24h]
 char v15; // [sp+1Dh] [bp-23h]
 char v16; // [sp+1Eh] [bp-22h]
 v10 = 0;
 v16 = 0;
 v15 = 0;
 v0 = 0;
 v1 = 7;
 v2 = &dword_20001044;
 do
 {
  v6 = 10;
  v8 = -110;
  v9 = 29;
  v7 = v1;
  sub_803E2BE(&v6, (unsigned __int8)v0);
  v6 = 19;
  v7 += 9;
  v8 = 18;
  v9 = 0;
  v12[0] = 7;
  v14 = 3;
  v3 = *((unsigned __int8 *)v2 + 594);
  if ( v3 != 255 )
  {
   v4 = (v3 + 1) / 10;
   v11[0] = v4 + 48;
   if ( (_BYTE)v4 )
    v5 = (v3 + 1) % 10 + 48;
   else
    v5 = v3 + 49;
   v11[1] = v5;
   v11[2] = 58;
   v13 = v11;
   sub_8030046(v11, v14);
   sub_803A5D4(&v6, v12, 0);
  }
  v6 = 39;
  v8 = 114;
  v9 = 0;
  sub_80404A6(0, v12, 0);
  v14 = (unsigned __int8)sub_803071C((unsigned __int8 *)v2 + 595);
  v13 = (char *)v2 + 595;
  sub_803E4F4(12, (unsigned __int8)v0, v12, v8, (char *)&v10 + 1, &v10);
  sub_803A65E(&v6, v12, 0, HIBYTE(v10), v10);
  ++v0;
  v2 = (_DWORD *)((char *)v2 + 50);
  v1 += 28;
 }
 while ( v0 < 4 );
}

/* @@ 0x0803DEE4 sub_803DEE4 | 210B | hexrays | callers(1): sub_803C038 */
void sub_803DEE4()
{
 int v0; // r4
 char v1; // r5
 _DWORD *v2; // r6
 char v3; // r0
 unsigned __int8 v4; // [sp+8h] [bp-48h] BYREF
 char v5; // [sp+9h] [bp-47h]
 unsigned __int8 v6; // [sp+Ah] [bp-46h]
 char v7; // [sp+Bh] [bp-45h]
 __int16 v8; // [sp+Ch] [bp-44h] BYREF
 unsigned __int8 v9[4]; // [sp+10h] [bp-40h] BYREF
 char *v10; // [sp+14h] [bp-3Ch]
 char v11; // [sp+18h] [bp-38h]
 char v12; // [sp+19h] [bp-37h]
 char v13; // [sp+1Ah] [bp-36h]
 char v14; // [sp+1Ch] [bp-34h] BYREF
 int v15; // [sp+1Dh] [bp-33h] BYREF
 v8 = 0;
 v9[0] = 3;
 v13 = 0;
 v12 = 0;
 v0 = 0;
 v1 = 7;
 v2 = &dword_20001044;
 do
 {
  v4 = 10;
  v6 = -110;
  v7 = 29;
  v5 = v1;
  sub_803E2BE(&v4, (unsigned __int8)v0);
  v4 = 19;
  v5 += 8;
  v6 = -124;
  v7 = 0;
  sub_802FD28((int)v2 + 595, 24);
  v11 = v3;
  if ( *((_BYTE *)v2 + 643) )
  {
   v14 = 42;
   sub_8030688(&v15, (_DWORD *)((char *)v2 + 595), 0x18u);
   v10 = &v14;
   ++v11;
  }
  else
  {
   v10 = (char *)v2 + 595;
  }
  sub_803E4F4(12, (unsigned __int8)v0, v9, v6, (char *)&v8 + 1, &v8);
  sub_803A65E(&v4, v9, 0, HIBYTE(v8), v8);
  ++v0;
  v2 = (_DWORD *)((char *)v2 + 50);
  v1 += 28;
 }
 while ( v0 < 4 );
}

/* @@ 0x0803DFB6 sub_803DFB6 | 346B | hexrays | callers(1): sub_803C038 */
unsigned int __fastcall sub_803DFB6(int a1, int a2, int a3, int a4)
{
 char v4; // r4
 _DWORD *v5; // r8
 int v6; // r6
 unsigned int v7; // r0
 char v8; // r0
 int v9; // r5
 int v10; // r0
 int v11; // r0
 unsigned int result; // r0
 unsigned __int8 v13; // [sp+4h] [bp-14h] BYREF
 _BYTE v14[3]; // [sp+5h] [bp-13h] BYREF
 unsigned __int8 v15; // [sp+8h] [bp-10h] BYREF
 char v16; // [sp+9h] [bp-Fh]
 unsigned __int8 v17; // [sp+Ah] [bp-Eh]
 char v18; // [sp+Bh] [bp-Dh]
 unsigned __int8 v19[4]; // [sp+Ch] [bp-Ch] BYREF
 _BYTE *v20; // [sp+10h] [bp-8h]
 unsigned __int8 v21; // [sp+14h] [bp-4h]
 char v22; // [sp+15h] [bp-3h]
 char v23; // [sp+16h] [bp-2h]
 _BYTE v24[8]; // [sp+18h] [bp+0h] BYREF
 v13 = 0;
 v23 = 0;
 v22 = 0;
 v4 = 7;
 v5 = &dword_20001044;
 v6 = 4;
 do
 {
  v15 = 10;
  v17 = -110;
  v18 = 29;
  v16 = v4;
  sub_803A48C(&v15, 38, a3, a4);
  v15 = 15;
  v16 += 9;
  v17 = 18;
  v18 = 0;
  v19[0] = 7;
  v21 = 3;
  v7 = *((unsigned __int8 *)v5 + 594);
  if ( v7 >= 0x10 )
  {
   v9 = (int)v5 + 595;
   if ( v7 == 16 )
   {
    v15 = 15;
    v17 = -118;
    v18 = 0;
    sub_80404A6(v19, 0, v14);
    v20 = (char *)v5 + 595;
    sub_802FD28((int)v5 + 595, 24);
    sub_802FD88(v19[0], (int)v20, v10, v17, (int)&v13);
    goto LABEL_15;
   }
   v15 = 35;
   v17 = 119;
   v18 = 0;
   v19[0] = 3;
  }
  else
  {
   v24[0] = 100;
   if ( v7 >= 0xA )
   {
    if ( v7 - 10 >= 4 )
    {
     if ( v7 == 14 )
      v8 = 42;
     else
      v8 = 35;
    }
    else
    {
     v8 = v7 + 55;
    }
   }
   else
   {
    v8 = v7 + 48;
   }
   v24[1] = v8;
   v24[2] = 58;
   v20 = v24;
   sub_8030046(v24, v21);
   sub_803A5D4(&v15, v19, 0);
   v15 = 35;
   v17 = 119;
   v18 = 0;
   v19[0] = 3;
   v9 = (int)v5 + 595;
  }
  v20 = (_BYTE *)v9;
  sub_802FD28(v9, 24);
  sub_802FD88(v19[0], (int)v20, v11, v17, (int)&v13);
LABEL_15:
  v21 = v13;
  result = sub_803A5D4(&v15, v19, 0);
  v5 = (_DWORD *)((char *)v5 + 50);
  v4 += 28;
  --v6;
 }
 while ( v6 );
 return result;
}

