/* @@ 0x080348F4 sub_80348F4 | 1426B | hexrays | callers(0):  | strings: GENE; CW-R; RTTY; RTTY-R; F-INP */
unsigned int sub_80348F4()
{
 int v0; // r2
 const char *v1; // r1
 int v2; // r1
 int v3; // r1
 int v4; // r1
 int v5; // r5
 char v6; // r0
 unsigned int result; // r0
 unsigned int v8; // r1
 int v9; // [sp+Ch] [bp-34h] BYREF
 char v10; // [sp+10h] [bp-30h] BYREF
 char *v11; // [sp+14h] [bp-2Ch]
 char v12; // [sp+18h] [bp-28h]
 char v13; // [sp+19h] [bp-27h]
 char v14; // [sp+1Ah] [bp-26h]
 _DWORD v15[9]; // [sp+1Ch] [bp-24h] BYREF
 sub_802EEAC(0, 0x16u, 200);
 sub_802EEAC(0, 0x30u, 200);
 sub_802EEAC(0, 0x4Au, 148);
 sub_802EEAC(0, 0x64u, 148);
 sub_802EEAC(0, 0x7Fu, 200);
 sub_802F0FA(0, 0x16u, 106);
 sub_802F0FA(0x31u, 0x16u, 106);
 sub_802F0FA(0x62u, 0x16u, 106);
 sub_802F0FA(0x93u, 0x16u, 106);
 sub_802F0FA(0xC7u, 0x16u, 106);
 v10 = 3;
 v13 = 1;
 v14 = 0;
 LOWORD(v9) = 7681;
 strcpy((char *)&v9 + 2, "0");
 v11 = (char *)&loc_8034BE4;
 v12 = 3;
 sub_803A5D4(&v9, &v10, 0);
 LOWORD(v9) = 7730;
 BYTE2(v9) = 48;
 v11 = (char *)&loc_8034BE8;
 v12 = 3;
 sub_803A5D4(&v9, &v10, 0);
 LOWORD(v9) = 7779;
 BYTE2(v9) = 48;
 v11 = (char *)&loc_8034BEC;
 v12 = 1;
 sub_803A5D4(&v9, &v10, 0);
 LOBYTE(v9) = 1;
 qmemcpy((char *)&v9 + 1, "80", 2);
 v11 = (char *)&loc_8034BF0;
 v12 = 2;
 sub_803A5D4(&v9, &v10, 0);
 qmemcpy(&v9, "280", 3);
 v11 = (char *)&loc_8034BF4;
 v12 = 2;
 sub_803A5D4(&v9, &v10, 0);
 qmemcpy(&v9, "c80", 3);
 v11 = (char *)&loc_8034BF8;
 v12 = 2;
 sub_803A5D4(&v9, &v10, 0);
 LOBYTE(v9) = 1;
 qmemcpy((char *)&v9 + 1, "R0", 2);
 v11 = (char *)&loc_8034BFC;
 v12 = 2;
 sub_803A5D4(&v9, &v10, 0);
 qmemcpy(&v9, "2R0", 3);
 v11 = (char *)&loc_8034C00;
 v12 = 2;
 sub_803A5D4(&v9, &v10, 0);
 qmemcpy(&v9, "cR0", 3);
 v11 = (char *)&loc_8034C04;
 v12 = 2;
 sub_803A5D4(&v9, &v10, 0);
 LOBYTE(v9) = 1;
 qmemcpy((char *)&v9 + 1, "l0", 2);
 v11 = (char *)&loc_8034C08;
 v12 = 2;
 sub_803A5D4(&v9, &v10, 0);
 qmemcpy(&v9, "2l0", 3);
 v11 = (char *)&loc_8034C0C;
 v12 = 3;
 sub_803A5D4(&v9, &v10, 0);
 qmemcpy(&v9, "cl0", 3);
 v11 = (char *)&unk_8034E88;
 v12 = 3;
 sub_803A5D4(&v9, &v10, 0);
 LOWORD(v9) = 7828;
 BYTE2(v9) = 51;
 v11 = "GENE";
 v12 = 4;
 sub_803A5D4(&v9, &v10, 0);
 sub_8030648(v15, 0x14u);
 switch ( (unsigned __int8)byte_2000106B >> 3 )
 {
  case 1:
   v15[0] = 4346700;
   if ( (byte_2000106B & 4) != 0 )
    goto LABEL_4;
   goto LABEL_18;
  case 2:
   v15[0] = 4346709;
   if ( (byte_2000106B & 4) != 0 )
LABEL_4:
    sub_80306FE(v15, "-D");
   goto LABEL_18;
  case 3:
   v0 = 3;
   v1 = (const char *)&unk_8034EA4;
   goto LABEL_16;
  case 4:
   v0 = 5;
   v1 = "CW-R";
   goto LABEL_16;
  case 5:
   v0 = 5;
   v1 = "RTTY";
   goto LABEL_16;
  case 6:
   v0 = 7;
   v1 = "RTTY-R";
   goto LABEL_16;
  case 7:
   v1 = (const char *)&unk_8034E9C;
   if ( (byte_2000106B & 4) != 0 )
    goto LABEL_10;
   v0 = 3;
   goto LABEL_16;
  case 8:
   v1 = (const char *)&unk_8034EA0;
   if ( (byte_2000106B & 4) != 0 )
   {
LABEL_10:
    ((void (__fastcall *)(_DWORD *, const char *, int))loc_80306A8)(v15, v1, 3);
    sub_80306FE(v15, "-D");
   }
   else
   {
    v0 = 3;
LABEL_16:
    ((void (__fastcall *)(_DWORD *, const char *, int))loc_80306A8)(v15, v1, v0);
   }
LABEL_18:
   LOWORD(v9) = 258;
   v10 = 2;
   v12 = 20;
   v11 = (char *)v15;
   v13 = 0;
   v14 = 0;
   sub_803A5D4(&v9, &v10, 1);
   if ( (byte_2000106C & 0x40) != 0 )
    sub_803C078(82, 0, &unk_804BCBC, 0);
   if ( byte_2000106C < 0 )
    sub_803C078(135, 0, &unk_804BCBC, 0);
   if ( (byte_2000106C & 0x10) != 0 )
    v2 = 128;
   else
    v2 = 8;
   if ( (byte_2000106C & 0x20) != 0 )
    v3 = v2 | 0x100;
   else
    v3 = v2 | 8;
   if ( (byte_2000106C & 0x40) != 0 )
    v4 = v3 | 0x20;
   else
    v4 = v3 | 0x10;
   if ( byte_2000106C < 0 )
    v5 = v4 | 0x40;
   else
    v5 = v4 | 0x10;
   LOWORD(v9) = 813;
   v10 = 1;
   sub_802FD28((int)&byte_2000106D, 9);
   v12 = v6;
   v11 = &byte_2000106D;
   v13 = 0;
   v14 = 2;
   sub_803AF92(&v9, &v10, 0, v5);
   sub_803C09A(150, 76, 47, 24, "F-INP", 5);
   sub_803C0DE(150, 102, 47, 24, &unk_804BDCC, 14, 5);
   result = (unsigned __int8)word_20001076;
   switch ( (unsigned __int8)word_20001076 )
   {
    case 1u:
     return sub_802FBE8(1u, 0x17u, 48, 25, 1);
    case 2u:
     return sub_802FBE8(0x32u, 0x17u, 48, 25, 1);
    case 3u:
     return sub_802FBE8(0x63u, 0x17u, 48, 25, 1);
    case 4u:
     return sub_802FBE8(1u, 0x31u, 48, 25, 1);
    case 5u:
     return sub_802FBE8(0x32u, 0x31u, 48, 25, 1);
    case 6u:
     return sub_802FBE8(0x63u, 0x31u, 48, 25, 1);
    case 7u:
     return sub_802FBE8(1u, 0x4Bu, 48, 25, 1);
    case 8u:
     return sub_802FBE8(0x32u, 0x4Bu, 48, 25, 1);
    case 9u:
     return sub_802FBE8(0x63u, 0x4Bu, 48, 25, 1);
    case 0xAu:
     return sub_802FBE8(1u, 0x65u, 48, 26, 1);
    case 0xBu:
     return sub_802FBE8(0x32u, 0x65u, 48, 26, 1);
    case 0xCu:
     return sub_802FBE8(0x63u, 0x65u, 48, 26, 1);
    case 0xDu:
     return sub_802FBE8(0x94u, 0x17u, 51, 25, 1);
    case 0xEu:
     sub_802FBE8(0x98u, 0x4Eu, 43, 20, 1);
     v8 = 76;
     break;
    case 0xFu:
     sub_802FBE8(0x98u, 0x68u, 43, 20, 1);
     v8 = 102;
     break;
    default:
     return result;
   }
   return (unsigned int)sub_802F002(0x96u, v8, 47, 24);
  case 9:
   v15[0] = 5064279;
   goto LABEL_18;
  case 0xA:
   v0 = 3;
   v1 = (const char *)&unk_8034E8C;
   goto LABEL_16;
  default:
   goto LABEL_18;
 }
}

/* @@ 0x08034ED4 sub_8034ED4 | 416B | hexrays | callers(0):  */
unsigned __int8 *sub_8034ED4()
{
 unsigned __int16 v0; // r1
 int v1; // r1
 int v2; // r0
 char *v3; // r6
 bool v4; // zf
 bool v5; // zf
 bool v6; // zf
 bool v7; // zf
 unsigned __int8 *result; // r0
 char v9; // r3
 unsigned int v10; // r1
 int v11; // [sp+0h] [bp-98h]
 int v12; // [sp+4h] [bp-94h]
 unsigned __int8 v13; // [sp+8h] [bp-90h] BYREF
 _BYTE v14[3]; // [sp+9h] [bp-8Fh] BYREF
 _BYTE v15[4]; // [sp+Ch] [bp-8Ch] BYREF
 _DWORD v16[34]; // [sp+10h] [bp-88h] BYREF
 sub_80404A6(v14, 0, &v13);
 v0 = (unsigned __int8)byte_2000106E + ((unsigned __int8)byte_2000106F << 8);
 if ( (unsigned __int16)((unsigned __int8)byte_2000106B + ((unsigned __int8)byte_2000106C << 8)) < 0xADu )
 {
  v3 = (char *)&unk_805B75C + 5120 * (unsigned __int8)byte_2000106C + 20 * (unsigned __int8)byte_2000106B;
  v12 = (unsigned __int8)v3[1];
  v11 = v0;
  v1 = v14[0];
  v2 = *(_DWORD *)&v3[8 * v13 + 4];
 }
 else
 {
  v12 = 1;
  v11 = v0;
  v1 = v14[0];
  v2 = *((_DWORD *)&unk_805B75C + 2 * v13 + 861);
 }
 sub_80401BC(v2, v1, 2);
 sub_8030688(v16, (int *)&byte_2000106B, 0x6Fu);
 v15[0] = 0;
 v15[1] = 15;
 v15[2] = -91;
 v15[3] = 113;
 sub_803BD58(v15, 1, v13, v16, v11, v12);
 sub_8040234(
  (unsigned __int16)((unsigned __int8)byte_20001070 + ((unsigned __int8)byte_20001071 << 8)),
  (unsigned __int16)((unsigned __int8)byte_2000106E + ((unsigned __int8)byte_2000106F << 8)));
 v4 = byte_200010D9 == 1;
 if ( byte_200010D9 != 1 )
  v4 = byte_200010D8 == 1;
 if ( v4 )
  sub_802FBE8(1u, 0x10u, 163, 27, 1);
 v5 = byte_200010D9 == 2;
 if ( byte_200010D9 != 2 )
  v5 = byte_200010D8 == 2;
 if ( v5 )
  sub_802FBE8(1u, 0x2Cu, 163, 27, 1);
 v6 = byte_200010D9 == 3;
 if ( byte_200010D9 != 3 )
  v6 = byte_200010D8 == 3;
 if ( v6 )
  sub_802FBE8(1u, 0x48u, 163, 27, 1);
 v7 = byte_200010D9 == 4;
 if ( byte_200010D9 != 4 )
  v7 = byte_200010D8 == 4;
 if ( v7 )
  sub_802FBE8(1u, 0x64u, 163, 27, 1);
 result = (unsigned __int8 *)(unsigned __int8)byte_200010D9;
 switch ( byte_200010D9 )
 {
  case 5:
   sub_802FBE8(0xADu, 0x11u, 25, 35, 1);
   v9 = 39;
   v10 = 15;
   break;
  case 6:
   sub_802FBE8(0xADu, 0x3Du, 25, 35, 1);
   v9 = 39;
   v10 = 59;
   break;
  case 7:
   sub_802FBE8(0xADu, 0x6Bu, 25, 19, 1);
   v9 = 23;
   v10 = 105;
   break;
  default:
   return result;
 }
 return sub_802F002(0xABu, v10, 29, v9);
}

/* @@ 0x08035074 sub_8035074 | 410B | hexrays | callers(0):  */
unsigned __int8 *sub_8035074()
{
 unsigned __int16 v0; // r1
 int v1; // r1
 int v2; // r0
 char *v3; // r5
 bool v4; // zf
 bool v5; // zf
 bool v6; // zf
 bool v7; // zf
 unsigned __int8 *result; // r0
 char v9; // r3
 unsigned int v10; // r1
 int v11; // [sp+0h] [bp-30h]
 int v12; // [sp+4h] [bp-2Ch]
 unsigned __int8 v13; // [sp+8h] [bp-28h] BYREF
 _BYTE v14[3]; // [sp+9h] [bp-27h] BYREF
 _BYTE v15[4]; // [sp+Ch] [bp-24h] BYREF
 _DWORD v16[8]; // [sp+10h] [bp-20h] BYREF
 sub_80404A6(v14, 0, &v13);
 v0 = (unsigned __int8)byte_2000106D + ((unsigned __int8)byte_2000106E << 8);
 if ( (unsigned __int16)((unsigned __int8)byte_2000106B + ((unsigned __int8)byte_2000106C << 8)) < 0x104u )
 {
  v3 = (char *)&unk_80559A4 + 0x2000 * (unsigned __int8)byte_2000106C + 32 * (unsigned __int8)byte_2000106B;
  v12 = (unsigned __int8)v3[6];
  v11 = v0;
  v1 = v14[0];
  v2 = *(_DWORD *)&v3[8 * v13 + 12];
 }
 else
 {
  v12 = *((unsigned __int8 *)&unk_80559A4 + 8294);
  v11 = v0;
  v1 = v14[0];
  v2 = *((_DWORD *)&unk_80559A4 + 2 * v13 + 2075);
 }
 sub_80401BC(v2, v1, 1);
 sub_8030688(v16, (int *)&byte_2000106B, 0xCu);
 v15[0] = 0;
 v15[1] = 15;
 v15[2] = -91;
 v15[3] = 113;
 sub_803BD58(v15, 2, v13, v16, v11, v12);
 sub_8040234(
  (unsigned __int16)((unsigned __int8)byte_2000106F + ((unsigned __int8)byte_20001070 << 8)),
  (unsigned __int16)((unsigned __int8)byte_2000106D + ((unsigned __int8)byte_2000106E << 8)));
 v4 = (unsigned __int8)word_20001076 == 1;
 if ( (unsigned __int8)word_20001076 != 1 )
  v4 = byte_20001075 == 1;
 if ( v4 )
  sub_802FBE8(6u, 0x10u, 158, 27, 1);
 v5 = (unsigned __int8)word_20001076 == 2;
 if ( (unsigned __int8)word_20001076 != 2 )
  v5 = byte_20001075 == 2;
 if ( v5 )
  sub_802FBE8(6u, 0x2Cu, 158, 27, 1);
 v6 = (unsigned __int8)word_20001076 == 3;
 if ( (unsigned __int8)word_20001076 != 3 )
  v6 = byte_20001075 == 3;
 if ( v6 )
  sub_802FBE8(6u, 0x48u, 158, 27, 1);
 v7 = (unsigned __int8)word_20001076 == 4;
 if ( (unsigned __int8)word_20001076 != 4 )
  v7 = byte_20001075 == 4;
 if ( v7 )
  sub_802FBE8(6u, 0x64u, 158, 27, 1);
 result = (unsigned __int8 *)(unsigned __int8)word_20001076;
 switch ( (unsigned __int8)word_20001076 )
 {
  case 5u:
   sub_802FBE8(0xADu, 0x11u, 25, 35, 1);
   v9 = 39;
   v10 = 15;
   break;
  case 6u:
   sub_802FBE8(0xADu, 0x3Du, 25, 35, 1);
   v9 = 39;
   v10 = 59;
   break;
  case 7u:
   sub_802FBE8(0xADu, 0x6Bu, 25, 19, 1);
   v9 = 23;
   v10 = 105;
   break;
  default:
   return result;
 }
 return sub_802F002(0xABu, v10, 29, v9);
}

/* @@ 0x0803520E sub_803520E | 3138B | hexrays | callers(0):  */
unsigned __int8 *sub_803520E()
{
 int v0; // r0
 int v1; // r2
 char v2; // r0
 unsigned __int8 *result; // r0
 char v4; // r2
 unsigned int v5; // r1
 unsigned int v6; // r0
 unsigned __int8 v7; // [sp+6Ch] [bp-2Ch] BYREF
 _BYTE v8[3]; // [sp+6Dh] [bp-2Bh] BYREF
 char v9; // [sp+70h] [bp-28h] BYREF
 char v10; // [sp+71h] [bp-27h]
 char v11; // [sp+72h] [bp-26h]
 char v12; // [sp+73h] [bp-25h]
 char v13[4]; // [sp+74h] [bp-24h] BYREF
 char *v14; // [sp+78h] [bp-20h]
 char v15; // [sp+7Ch] [bp-1Ch]
 char v16; // [sp+7Dh] [bp-1Bh]
 char v17; // [sp+7Eh] [bp-1Ah]
 sub_80404A6(&v7, 0, v8);
 if ( (unsigned __int16)((unsigned __int8)byte_2000106B + ((unsigned __int8)byte_2000106C << 8)) < 0x104u )
  v0 = *((_DWORD *)&unk_80559A4
    + 2048 * (unsigned __int8)byte_2000106C
    + 8 * (unsigned __int8)byte_2000106B
    + 2 * v8[0]
    + 3);
 else
  v0 = *((_DWORD *)&unk_80559A4 + 2 * v8[0] + 2075);
 sub_80401BC(v0, v7, 0);
 sub_802F0FA(0, 0xEu, 114);
 sub_802EEAC(1u, 0x7Fu, 198);
 sub_802F0FA(0xC7u, 0xEu, 114);
 sub_803C0DE(3, 49, 38, 24, &unk_804CEFC, 2, 6);
 v9 = 69;
 v10 = 53;
 v11 = 62;
 v12 = 16;
 sub_803A48C(&v9, 38, v1);
 v9 = 70;
 v10 = 55;
 v11 = 60;
 v12 = 12;
 v13[0] = 3;
 v16 = 1;
 v17 = 0;
 sub_802FD28((int)&byte_2000106D, 7);
 v15 = v2;
 v14 = &byte_2000106D;
 sub_803A5D4(&v9, v13, 1);
 sub_803C0DE(159, 49, 38, 24, &unk_804CEF4, 2, 6);
 sub_803C0DE(166, 101, 31, 24, &unk_804BDCC, 6, 5);
 result = (unsigned __int8 *)(unsigned __int8)byte_20001074;
 switch ( byte_20001074 )
 {
  case 2:
   sub_802FBE8(5u, 0x33u, 34, 20, 1);
   v4 = 38;
   v5 = 49;
   v6 = 3;
   break;
  case 1:
   sub_802FBE8(0xA1u, 0x33u, 34, 20, 1);
   v4 = 38;
   v5 = 49;
   v6 = 159;
   break;
  case 4:
   sub_802FBE8(0xA8u, 0x67u, 27, 20, 1);
   v4 = 31;
   v5 = 101;
   v6 = 166;
   break;
  default:
   return result;
 }
 return sub_802F002(v6, v5, v4, 24);
}

/* @@ 0x08035368 sub_8035368 | 872B | ghidra | callers(0):  */
void sub_8035368(void)
{
 char cVar1;
 uint *puVar2;
 uint uVar3;
 undefined4 extraout_r2;
 undefined4 extraout_r2_00;
 int iVar4;
 undefined4 extraout_r3;
 undefined4 extraout_r3_00;
 uint uVar5;
 byte local_2c [5];
 byte local_27 [3];
 byte local_24 [4];
 undefined1 *local_20;
 undefined1 local_1c;
 undefined1 local_1b;
 undefined1 local_1a;
 sub_80404A6(local_2c + 4,(undefined1 *)0x0,local_27);
 if (CONCAT11(DAT_2000106c,DAT_2000106b) < 0x104) {
  iVar4 = (uint)CONCAT11(DAT_2000106c,DAT_2000106b) * 0x20;
  uVar5 = (uint)(byte)(&DAT_080559aa)[iVar4];
  puVar2 = *(uint **)(&UNK_080559b0 + iVar4 + (uint)local_27[0] * 8);
 }
 else {
  uVar5 = 0;
  puVar2 = *(uint **)(&DAT_08057a10 + (uint)local_27[0] * 8);
 }
 sub_80401BC(puVar2,(uint)local_2c[4],0,0,0,uVar5);
 sub_802F0FA(0,0xe,0x72);
 sub_802EEAC(1,0x7f,0xc6);
 sub_802F0FA(199,0xe,0x72);
 local_24[0] = 3;
 local_1b = 1;
 local_1a = 0;
 sub_803C0DE(0x26,0x31,0x26,0x18,&DAT_0804cef4,'\x02','\x06');
 local_2c[0] = 0x26;
 local_2c[1] = 0x1b;
 local_2c[2] = 0x26;
 local_2c[3] = 0x10;
 sub_803A48C(local_2c,0x26,extraout_r2,extraout_r3);
 local_2c[0] = 0x27;
 local_2c[1] = 0x1d;
 local_2c[2] = 0x24;
 local_2c[3] = 0xc;
 uVar5 = sub_802FD28(0x2000106e,4);
 local_1c = (undefined1)uVar5;
 local_20 = &DAT_2000106e;
 sub_803A5D4(local_2c,local_24,'\x01');
 local_2c[0] = 0x4c;
 local_2c[1] = 0x1d;
 local_2c[2] = 0xe;
 local_2c[3] = 0xc;
 uVar5 = sub_802FD28(0x20001076,2);
 local_1c = (undefined1)uVar5;
 local_20 = &DAT_20001076;
 sub_803A5D4(local_2c,local_24,'\x01');
 sub_803C0DE(0x26,0x4b,0x26,0x18,&DAT_0804cefc,'\x02','\x06');
 sub_803C0DE(0x5a,0x31,0x26,0x18,&DAT_0804cef4,'\x02','\x06');
 local_2c[0] = 0x5a;
 local_2c[1] = 0x1b;
 local_2c[2] = 0x26;
 local_2c[3] = 0x10;
 sub_803A48C(local_2c,0x26,extraout_r2_00,extraout_r3_00);
 local_2c[0] = 0x5b;
 local_2c[1] = 0x1d;
 local_2c[2] = 0x24;
 local_2c[3] = 0xc;
 uVar5 = sub_802FD28(0x20001072,4);
 local_1c = (undefined1)uVar5;
 local_20 = &DAT_20001072;
 sub_803A5D4(local_2c,local_24,'\x01');
 local_2c[0] = 0x80;
 local_2c[1] = 0x1d;
 local_2c[2] = 0xe;
 local_2c[3] = 0xc;
 uVar5 = sub_802FD28(0x20001078,2);
 local_1c = (undefined1)uVar5;
 local_20 = &DAT_20001078;
 sub_803A5D4(local_2c,local_24,'\x01');
 sub_803C0DE(0x5a,0x4b,0x26,0x18,&DAT_0804cefc,'\x02','\x06');
 if (DAT_2000106d != '\0') {
  local_2c[0] = 0xa6;
  local_2c[1] = 0x4b;
  local_2c[2] = 0x1f;
  local_2c[3] = 0x18;
  local_1c = 3;
  local_20 = &DAT_080356d0;
  sub_803AA9A(local_2c,0x2a,local_24,(undefined4 *)0x0,'\0','\0');
 }
 sub_803C0DE(0xa6,0x65,0x1f,0x18,&LAB_0804bdcc,'\x06','\x05');
 cVar1 = DAT_2000107b;
 if (DAT_2000107b != '\x05') {
  cVar1 = DAT_2000107a;
 }
 if (DAT_2000107b == '\x05' || cVar1 == '\x01') {
  sub_802FBE8(0x27,0x1c,0x24,0xe,1);
 }
 cVar1 = DAT_2000107b;
 if (DAT_2000107b != '\x06') {
  cVar1 = DAT_2000107a;
 }
 if (DAT_2000107b == '\x06' || cVar1 == '\x02') {
  sub_802FBE8(0x5b,0x1c,0x24,0xe,1);
 }
 if (DAT_2000107b == '\x01') {
  sub_802FBE8(0x28,0x33,0x22,0x14,1);
  iVar4 = 0x26;
  uVar5 = 0x31;
  uVar3 = 0x26;
 }
 else if (DAT_2000107b == '\x02') {
  sub_802FBE8(0x5c,0x33,0x22,0x14,1);
  iVar4 = 0x26;
  uVar5 = 0x31;
  uVar3 = 0x5a;
 }
 else if (DAT_2000107b == '\x03') {
  sub_802FBE8(0x28,0x4d,0x22,0x14,1);
  iVar4 = 0x26;
  uVar5 = 0x4b;
  uVar3 = 0x26;
 }
 else if (DAT_2000107b == '\x04') {
  sub_802FBE8(0x5c,0x4d,0x22,0x14,1);
  iVar4 = 0x26;
  uVar5 = 0x4b;
  uVar3 = 0x5a;
 }
 else {
  if (DAT_2000107b == '\a') {
   if (DAT_2000106d == '\0') {
    return;
   }
   sub_802FBE8(0xa8,0x4d,0x1b,0x14,1);
   uVar5 = 0x4b;
  }
  else {
   if (DAT_2000107b != '\b') {
    return;
   }
   sub_802FBE8(0xa8,0x67,0x1b,0x14,1);
   uVar5 = 0x65;
  }
  iVar4 = 0x1f;
  uVar3 = 0xa6;
 }
 sub_802F002(uVar3,uVar5,iVar4,0x18);
 return;
}

/* @@ 0x080356D8 sub_80356D8 | 1346B | ghidra | callers(0):  */
void sub_80356D8(void)
{
 char cVar1;
 uint *puVar2;
 uint uVar3;
 undefined4 extraout_r2;
 undefined4 extraout_r2_00;
 undefined4 extraout_r2_01;
 int iVar4;
 undefined4 extraout_r3;
 undefined4 extraout_r3_00;
 undefined4 extraout_r3_01;
 uint uVar5;
 byte local_2c [8];
 char *local_24;
 undefined1 local_20;
 undefined1 local_1f;
 undefined1 local_1e;
 byte local_1c;
 byte local_1b [7];
 sub_80404A6(&local_1c,(undefined1 *)0x0,local_1b);
 if (CONCAT11(DAT_2000106c,DAT_2000106b) < 0x104) {
  iVar4 = (uint)CONCAT11(DAT_2000106c,DAT_2000106b) * 0x20;
  uVar5 = (uint)(byte)(&DAT_080559aa)[iVar4];
  puVar2 = *(uint **)(&UNK_080559b0 + iVar4 + (uint)local_1b[0] * 8);
 }
 else {
  uVar5 = 0;
  puVar2 = *(uint **)(&DAT_08057a10 + (uint)local_1b[0] * 8);
 }
 sub_80401BC(puVar2,(uint)local_1c,0,0,0,uVar5);
 sub_802F0FA(0,0xe,0x72);
 sub_802EEAC(1,0x7f,0xc6);
 sub_802F0FA(199,0xe,0x72);
 local_2c[4] = 3;
 local_1f = 1;
 local_1e = 0;
 sub_803C0DE(0xc,0x31,0x26,0x18,&DAT_0804cef4,'\x02','\x06');
 local_2c[0] = 0xc;
 local_2c[1] = 0x1b;
 local_2c[2] = 0x26;
 local_2c[3] = 0x10;
 sub_803A48C(local_2c,0x26,extraout_r2,extraout_r3);
 local_2c[0] = 0xd;
 local_2c[1] = 0x1d;
 local_2c[2] = 0x24;
 local_2c[3] = 0xc;
 uVar5 = sub_802FD28(0x2000106f,4);
 local_20 = (undefined1)uVar5;
 local_24 = &DAT_2000106f;
 sub_803A5D4(local_2c,local_2c + 4,'\x01');
 local_2c[0] = 0x32;
 local_2c[1] = 0x1d;
 local_2c[2] = 0xe;
 local_2c[3] = 0xc;
 uVar5 = sub_802FD28(0x20001077,2);
 local_20 = (undefined1)uVar5;
 local_24 = &DAT_20001077;
 sub_803A5D4(local_2c,local_2c + 4,'\x01');
 sub_803C0DE(0xc,0x4b,0x26,0x18,&DAT_0804cefc,'\x02','\x06');
 sub_803C0DE(0x40,0x31,0x26,0x18,&DAT_0804cef4,'\x02','\x06');
 local_2c[0] = 0x40;
 local_2c[1] = 0x1b;
 local_2c[2] = 0x26;
 local_2c[3] = 0x10;
 sub_803A48C(local_2c,0x26,extraout_r2_00,extraout_r3_00);
 local_2c[0] = 0x41;
 local_2c[1] = 0x1d;
 local_2c[2] = 0x24;
 local_2c[3] = 0xc;
 uVar5 = sub_802FD28(0x20001073,2);
 local_20 = (undefined1)uVar5;
 local_24 = &DAT_20001073;
 sub_803A5D4(local_2c,local_2c + 4,'\x01');
 local_2c[0] = 0x66;
 local_2c[1] = 0x1d;
 local_2c[2] = 0xe;
 local_2c[3] = 0xc;
 uVar5 = sub_802FD28(0x20001079,2);
 local_20 = (undefined1)uVar5;
 local_24 = &DAT_20001079;
 sub_803A5D4(local_2c,local_2c + 4,'\x01');
 sub_803C0DE(0x40,0x4b,0x26,0x18,&DAT_0804cefc,'\x02','\x06');
 sub_803C0DE(0x74,0x31,0x26,0x18,&DAT_0804cef4,'\x02','\x06');
 local_2c[0] = 0x74;
 local_2c[1] = 0x1b;
 local_2c[2] = 0x26;
 local_2c[3] = 0x10;
 sub_803A48C(local_2c,0x26,extraout_r2_01,extraout_r3_01);
 local_2c[0] = 0x75;
 local_2c[1] = 0x1d;
 local_2c[2] = 0x24;
 local_2c[3] = 0xc;
 uVar5 = sub_802FD28(0x20001075,2);
 local_20 = (undefined1)uVar5;
 local_24 = &DAT_20001075;
 sub_803A5D4(local_2c,local_2c + 4,'\x01');
 sub_803C0DE(0x74,0x4b,0x26,0x18,&DAT_0804cefc,'\x02','\x06');
 local_2c[0] = 0x9b;
 local_2c[1] = 0x1d;
 local_2c[2] = 0x23;
 local_2c[4] = local_1c;
 local_1f = 0;
 if (local_1c == 7) {
  switch(DAT_2000107b) {
  case 1:
   local_20 = 4;
   local_24 = &DAT_08035c38;
   break;
  case 2:
   local_20 = 4;
   local_24 = &DAT_08035c40;
   break;
  case 3:
   local_20 = 4;
   local_24 = &DAT_08035c48;
   break;
  case 4:
   local_20 = 4;
   local_24 = &DAT_08035c50;
   break;
  case 5:
   local_20 = 4;
   local_24 = &DAT_08035c58;
   break;
  case 6:
   local_20 = 4;
   local_24 = &DAT_08035c60;
   break;
  case 7:
   local_20 = 4;
   local_24 = &DAT_08035c68;
   break;
  default:
   goto def_80359B0;
  }
 }
 else {
  switch(DAT_2000107b) {
  case 1:
   local_20 = 5;
   local_24 = "(Sun)";
   break;
  case 2:
   local_20 = 5;
   local_24 = "(Mon)";
   break;
  case 3:
   local_20 = 5;
   local_24 = "(Tue)";
   break;
  case 4:
   local_20 = 5;
   local_24 = "(Wed)";
   break;
  case 5:
   local_20 = 5;
   local_24 = "(Thu)";
   break;
  case 6:
   local_20 = 5;
   local_24 = "(Fri)";
   break;
  case 7:
   local_20 = 5;
   local_24 = "(Sat)";
   break;
  default:
   goto def_80359B0;
  }
 }
 sub_803A5D4(local_2c,local_2c + 4,'\x01');
def_80359B0:
 if (DAT_2000106e != '\0') {
  local_2c[0] = 0xa6;
  local_2c[1] = 0x4b;
  local_2c[2] = 0x1f;
  local_2c[3] = 0x18;
  local_2c[4] = 3;
  local_1f = 1;
  local_20 = 3;
  local_24 = "SET";
  sub_803AA9A(local_2c,0x2a,local_2c + 4,(undefined4 *)0x0,'\0','\0');
 }
 sub_803C0DE(0xa6,0x65,0x1f,0x18,&LAB_0804bdcc,'\x06','\x05');
 cVar1 = DAT_2000107d;
 if (DAT_2000107d != '\a') {
  cVar1 = DAT_2000107c;
 }
 if (DAT_2000107d == '\a' || cVar1 == '\x01') {
  sub_802FBE8(0xd,0x1c,0x24,0xe,1);
 }
 cVar1 = DAT_2000107d;
 if (DAT_2000107d != '\b') {
  cVar1 = DAT_2000107c;
 }
 if (DAT_2000107d == '\b' || cVar1 == '\x02') {
  sub_802FBE8(0x41,0x1c,0x24,0xe,1);
 }
 cVar1 = DAT_2000107d;
 if (DAT_2000107d != '\t') {
  cVar1 = DAT_2000107c;
 }
 if (DAT_2000107d == '\t' || cVar1 == '\x03') {
  sub_802FBE8(0x75,0x1c,0x24,0xe,1);
 }
 if (DAT_2000107d == '\x01') {
  sub_802FBE8(0xe,0x33,0x22,0x14,1);
  iVar4 = 0x26;
  uVar5 = 0x31;
  uVar3 = 0xc;
 }
 else if (DAT_2000107d == '\x02') {
  sub_802FBE8(0x42,0x33,0x22,0x14,1);
  iVar4 = 0x26;
  uVar5 = 0x31;
  uVar3 = 0x40;
 }
 else if (DAT_2000107d == '\x03') {
  sub_802FBE8(0x76,0x33,0x22,0x14,1);
  iVar4 = 0x26;
  uVar5 = 0x31;
  uVar3 = 0x74;
 }
 else if (DAT_2000107d == '\x04') {
  sub_802FBE8(0xe,0x4d,0x22,0x14,1);
  iVar4 = 0x26;
  uVar5 = 0x4b;
  uVar3 = 0xc;
 }
 else if (DAT_2000107d == '\x05') {
  sub_802FBE8(0x42,0x4d,0x22,0x14,1);
  iVar4 = 0x26;
  uVar5 = 0x4b;
  uVar3 = 0x40;
 }
 else if (DAT_2000107d == '\x06') {
  sub_802FBE8(0x76,0x4d,0x22,0x14,1);
  iVar4 = 0x26;
  uVar5 = 0x4b;
  uVar3 = 0x74;
 }
 else {
  if (DAT_2000107d == '\n') {
   if (DAT_2000106e == '\0') {
    return;
   }
   sub_802FBE8(0xa8,0x4d,0x1b,0x14,1);
   uVar5 = 0x4b;
  }
  else {
   if (DAT_2000107d != '\v') {
    return;
   }
   sub_802FBE8(0xa8,0x67,0x1b,0x14,1);
   uVar5 = 0x65;
  }
  iVar4 = 0x1f;
  uVar3 = 0xa6;
 }
 sub_802F002(uVar3,uVar5,iVar4,0x18);
 return;
}

/* @@ 0x08035CA8 sub_8035CA8 | 424B | ghidra | callers(0):  */
void sub_8035CA8(void)
{
 uint *puVar1;
 uint uVar2;
 int iVar3;
 uint uVar4;
 byte local_2c;
 byte local_2b [3];
 byte local_28 [8];
 undefined1 *local_20;
 undefined1 local_1c;
 undefined1 local_1b;
 undefined1 local_1a;
 sub_80404A6(&local_2c,(undefined1 *)0x0,local_2b);
 if (CONCAT11(DAT_2000106c,DAT_2000106b) < 0x104) {
  iVar3 = (uint)CONCAT11(DAT_2000106c,DAT_2000106b) * 0x20;
  uVar4 = (uint)(byte)(&DAT_080559aa)[iVar3];
  puVar1 = *(uint **)(&UNK_080559b0 + iVar3 + (uint)local_2b[0] * 8);
 }
 else {
  uVar4 = 0;
  puVar1 = *(uint **)(&DAT_08057a10 + (uint)local_2b[0] * 8);
 }
 sub_80401BC(puVar1,(uint)local_2c,0,0,0,uVar4);
 sub_802F0FA(0,0xe,0x72);
 sub_802EEAC(1,0x7f,0xc6);
 sub_802F0FA(199,0xe,0x72);
 sub_803C0DE(3,0x31,0x26,0x18,&DAT_0804cefc,'\x02','\x06');
 local_28[0] = 0x31;
 local_28[1] = 0x39;
 local_28[2] = 0x66;
 local_28[3] = 7;
 sub_803A7F6(local_28,0,(uint)DAT_2000106d);
 local_28[0] = 0x31;
 local_28[1] = 0x44;
 local_28[2] = 0x66;
 local_28[3] = 0xc;
 local_28[4] = 3;
 local_1b = 1;
 local_1a = 0;
 uVar4 = sub_802FD28(0x2000106e,4);
 local_1c = (undefined1)uVar4;
 local_20 = &DAT_2000106e;
 sub_803A5D4(local_28,local_28 + 4,'\x01');
 sub_803C0DE(0x9f,0x31,0x26,0x18,&DAT_0804cef4,'\x02','\x06');
 sub_803C0DE(0xa6,0x65,0x1f,0x18,&LAB_0804bdcc,'\x06','\x05');
 if (DAT_20001072 == '\x02') {
  sub_802FBE8(5,0x33,0x22,0x14,1);
  iVar3 = 0x26;
  uVar2 = 0x31;
  uVar4 = 3;
 }
 else if (DAT_20001072 == '\x01') {
  sub_802FBE8(0xa1,0x33,0x22,0x14,1);
  iVar3 = 0x26;
  uVar2 = 0x31;
  uVar4 = 0x9f;
 }
 else {
  if (DAT_20001072 != '\x04') {
   return;
  }
  sub_802FBE8(0xa8,0x67,0x1b,0x14,1);
  iVar3 = 0x1f;
  uVar2 = 0x65;
  uVar4 = 0xa6;
 }
 sub_802F002(uVar4,uVar2,iVar3,0x18);
 return;
}

/* @@ 0x08035E50 sub_8035E50 | 754B | hexrays | callers(0):  */
unsigned __int8 *sub_8035E50()
{
 unsigned __int16 v0; // r1
 int v1; // r1
 int v2; // r0
 char *v3; // r6
 bool v4; // zf
 bool v5; // zf
 bool v6; // zf
 bool v7; // zf
 unsigned __int8 *result; // r0
 char v9; // r3
 unsigned int v10; // r1
 int v11; // [sp+78h] [bp-78h]
 int v12; // [sp+7Ch] [bp-74h]
 unsigned __int8 v13; // [sp+80h] [bp-70h] BYREF
 _BYTE v14[3]; // [sp+81h] [bp-6Fh] BYREF
 _BYTE v15[4]; // [sp+84h] [bp-6Ch] BYREF
 _DWORD v16[26]; // [sp+88h] [bp-68h] BYREF
 sub_80404A6(v14, 0, &v13);
 v0 = (unsigned __int8)byte_2000106D + ((unsigned __int8)byte_2000106E << 8);
 if ( (unsigned __int16)((unsigned __int8)byte_2000106B + ((unsigned __int8)byte_2000106C << 8)) < 0x104u )
 {
  v3 = (char *)&unk_80559A4 + 0x2000 * (unsigned __int8)byte_2000106C + 32 * (unsigned __int8)byte_2000106B;
  v12 = (unsigned __int8)v3[6];
  v11 = v0;
  v1 = v14[0];
  v2 = *(_DWORD *)&v3[8 * v13 + 12];
 }
 else
 {
  v12 = *((unsigned __int8 *)&unk_80559A4 + 8294);
  v11 = v0;
  v1 = v14[0];
  v2 = *((_DWORD *)&unk_80559A4 + 2 * v13 + 2075);
 }
 sub_80401BC(v2, v1, 1);
 sub_8030688(v16, (int *)&byte_2000106B, 0x54u);
 v15[0] = 0;
 v15[1] = 15;
 v15[2] = -91;
 v15[3] = 113;
 sub_803BD58(v15, 8, v13, v16, v11, v12);
 sub_8040234(
  (unsigned __int16)((unsigned __int8)byte_2000106F + ((unsigned __int8)byte_20001070 << 8)),
  (unsigned __int16)((unsigned __int8)byte_2000106D + ((unsigned __int8)byte_2000106E << 8)));
 v4 = byte_200010BE == 1;
 if ( byte_200010BE != 1 )
  v4 = byte_200010BD == 1;
 if ( v4 )
  sub_802FBE8(6u, 0x10u, 158, 27, 1);
 v5 = byte_200010BE == 2;
 if ( byte_200010BE != 2 )
  v5 = byte_200010BD == 2;
 if ( v5 )
  sub_802FBE8(6u, 0x2Cu, 158, 27, 1);
 v6 = byte_200010BE == 3;
 if ( byte_200010BE != 3 )
  v6 = byte_200010BD == 3;
 if ( v6 )
  sub_802FBE8(6u, 0x48u, 158, 27, 1);
 v7 = byte_200010BE == 4;
 if ( byte_200010BE != 4 )
  v7 = byte_200010BD == 4;
 if ( v7 )
  sub_802FBE8(6u, 0x64u, 158, 27, 1);
 result = (unsigned __int8 *)(unsigned __int8)byte_200010BE;
 switch ( byte_200010BE )
 {
  case 5:
   sub_802FBE8(0xADu, 0x11u, 25, 35, 1);
   v9 = 39;
   v10 = 15;
   break;
  case 6:
   sub_802FBE8(0xADu, 0x3Du, 25, 35, 1);
   v9 = 39;
   v10 = 59;
   break;
  case 7:
   sub_802FBE8(0xADu, 0x6Bu, 25, 19, 1);
   v9 = 23;
   v10 = 105;
   break;
  default:
   return result;
 }
 return sub_802F002(0xABu, v10, 29, v9);
}

/* @@ 0x08035F98 sub_8035F98 | 426B | ghidra | callers(0):  */
void sub_8035F98(void)
{
 char cVar1;
 uint *puVar2;
 int iVar3;
 uint uVar4;
 byte local_70;
 byte local_6f [3];
 byte local_6c [4];
 ushort auStack_68 [42];
 sub_80404A6(local_6f,(undefined1 *)0x0,&local_70);
 if (CONCAT11(DAT_2000106c,DAT_2000106b) < 0x104) {
  iVar3 = (uint)CONCAT11(DAT_2000106c,DAT_2000106b) * 0x20;
  uVar4 = (uint)(byte)(&DAT_080559aa)[iVar3];
  puVar2 = *(uint **)(&UNK_080559b0 + iVar3 + (uint)local_70 * 8);
 }
 else {
  uVar4 = 0;
  puVar2 = *(uint **)(&DAT_08057a10 + (uint)local_70 * 8);
 }
 sub_80401BC(puVar2,(uint)local_6f[0],1,(uint)CONCAT11(DAT_20001070,DAT_2000106f),
       (uint)CONCAT11(DAT_2000106e,DAT_2000106d),uVar4);
 sub_8030688((undefined4 *)auStack_68,(undefined4 *)&DAT_2000106b,0x54);
 local_6c[0] = 0;
 local_6c[1] = 0xf;
 local_6c[2] = 0xa5;
 local_6c[3] = 0x71;
 sub_803BD58(local_6c,9,(uint)local_70,auStack_68);
 sub_8040234((uint)CONCAT11(DAT_20001070,DAT_2000106f),(uint)CONCAT11(DAT_2000106e,DAT_2000106d));
 cVar1 = '\x01';
 if (DAT_200010be != '\x01') {
  cVar1 = DAT_200010bd;
 }
 if (DAT_200010be == '\x01' || cVar1 == '\x01') {
  sub_802FBE8(6,0x10,0x9e,0x1b,1);
 }
 cVar1 = DAT_200010be;
 if (DAT_200010be != '\x02') {
  cVar1 = DAT_200010bd;
 }
 if (DAT_200010be == '\x02' || cVar1 == '\x02') {
  sub_802FBE8(6,0x2c,0x9e,0x1b,1);
 }
 cVar1 = DAT_200010be;
 if (DAT_200010be != '\x03') {
  cVar1 = DAT_200010bd;
 }
 if (DAT_200010be == '\x03' || cVar1 == '\x03') {
  sub_802FBE8(6,0x48,0x9e,0x1b,1);
 }
 cVar1 = DAT_200010be;
 if (DAT_200010be != '\x04') {
  cVar1 = DAT_200010bd;
 }
 if (DAT_200010be == '\x04' || cVar1 == '\x04') {
  sub_802FBE8(6,100,0x9e,0x1b,1);
 }
 if (DAT_200010be == '\x05') {
  sub_802FBE8(0xad,0x11,0x19,0x23,1);
  iVar3 = 0x27;
  uVar4 = 0xf;
 }
 else if (DAT_200010be == '\x06') {
  sub_802FBE8(0xad,0x3d,0x19,0x23,1);
  iVar3 = 0x27;
  uVar4 = 0x3b;
 }
 else {
  if (DAT_200010be != '\a') {
   return;
  }
  sub_802FBE8(0xad,0x6b,0x19,0x13,1);
  iVar3 = 0x17;
  uVar4 = 0x69;
 }
 sub_802F002(0xab,uVar4,0x1d,iVar3);
 return;
}

/* @@ 0x08036142 sub_8036142 | 15218B | hexrays | callers(1): sub_8031BA6 | strings: 123A456B789C*; AB12; ab12; Push; DST:; GAIN */
unsigned __int8 *sub_8036142()
{
 int v0; // r0
 unsigned __int8 **v1; // r5
 char v2; // r6
 int v3; // r7
 unsigned __int8 **v4; // r8
 char v5; // r9
 int v6; // r10
 unsigned __int8 *v7; // r11
 unsigned __int8 *result; // r0
 char v9; // [sp+220h] [bp-5Ch] BYREF
 char v10; // [sp+221h] [bp-5Bh]
 char v11; // [sp+222h] [bp-5Ah]
 char v12; // [sp+223h] [bp-59h]
 unsigned __int8 v13; // [sp+224h] [bp-58h] BYREF
 _BYTE v14[3]; // [sp+225h] [bp-57h] BYREF
 unsigned __int8 v15[4]; // [sp+228h] [bp-54h] BYREF
 unsigned __int8 *v16; // [sp+22Ch] [bp-50h]
 unsigned __int8 v17; // [sp+230h] [bp-4Ch]
 char v18; // [sp+231h] [bp-4Bh]
 char v19; // [sp+232h] [bp-4Ah]
 _DWORD v20[9]; // [sp+234h] [bp-48h] BYREF
 v20[0] = loc_8036390;
 v20[1] = loc_8036394;
 v20[2] = loc_8036398;
 v20[3] = loc_803639C;
 v20[4] = loc_80363A0;
 v20[5] = loc_80363A4;
 v20[6] = loc_80363A8;
 v20[7] = loc_80363AC;
 sub_80404A6(&v13, 0, v14);
 if ( (unsigned __int16)((unsigned __int8)byte_2000106B + ((unsigned __int8)byte_2000106C << 8)) < 0x104u )
  v0 = *((_DWORD *)&unk_80559A4
    + 2048 * (unsigned __int8)byte_2000106C
    + 8 * (unsigned __int8)byte_2000106B
    + 2 * v14[0]
    + 3);
 else
  v0 = *((_DWORD *)&unk_80559A4 + 2 * v14[0] + 2075);
 sub_80401BC(v0, v13, 0);
 sub_802F0FA(0, 0xFu, 113);
 sub_802F0FA(0x54u, 0xFu, 113);
 sub_802F0FA(0xA8u, 0xFu, 113);
 sub_802EEAC(0, 0xFu, 169);
 sub_802EEAC(0, 0x2Bu, 169);
 sub_802EEAC(0, 0x47u, 169);
 sub_802EEAC(0, 0x63u, 169);
 sub_802EEAC(0, 0x7Fu, 169);
 v1 = (unsigned __int8 **)v20;
 v2 = 24;
 v3 = 4;
 do
 {
  v4 = v1;
  v5 = 28;
  v6 = 2;
  do
  {
   v7 = *v4;
   if ( *v4 )
   {
    v9 = v5;
    v10 = v2;
    v12 = 12;
    v15[0] = 3;
    v18 = 0;
    v19 = 0;
    v17 = (unsigned __int8)sub_803071C(v7);
    v16 = v7;
    v11 = sub_802FD88(v15[0], (int)v7, v17, 0, 0);
    sub_803A5D4(&v9, v15, 0);
   }
   v5 += 84;
   ++v4;
   --v6;
  }
  while ( v6 );
  v2 += 28;
  v1 += 2;
  --v3;
 }
 while ( v3 );
 v9 = 5;
 v10 = 20;
 v11 = 19;
 v12 = 19;
 sub_8040120(&v9, (unsigned __int8)byte_2000106D >> 7, byte_2000106E == 1);
 v9 = 89;
 v10 = 20;
 sub_8040120(&v9, ((unsigned __int8)byte_2000106D >> 3) & 1, byte_2000106E == 5);
 v9 = 5;
 v10 = 48;
 sub_8040120(&v9, ((unsigned __int8)byte_2000106D >> 6) & 1, byte_2000106E == 2);
 v9 = 89;
 v10 = 48;
 sub_8040120(&v9, ((unsigned __int8)byte_2000106D >> 2) & 1, byte_2000106E == 6);
 v9 = 5;
 v10 = 76;
 sub_8040120(&v9, ((unsigned __int8)byte_2000106D >> 5) & 1, byte_2000106E == 3);
 v9 = 5;
 v10 = 104;
 sub_8040120(&v9, ((unsigned __int8)byte_2000106D >> 4) & 1, byte_2000106E == 4);
 sub_803C0DE(171, 105, 29, 23, &unk_804BDCC, 5, 4);
 result = (unsigned __int8 *)(unsigned __int8)byte_2000106E;
 if ( byte_2000106E == 7 )
 {
  sub_802FBE8(0xADu, 0x6Bu, 25, 19, 1);
  return sub_802F002(0xABu, 0x69u, 29, 23);
 }
 return result;
}

/* @@ 0x080363B0 sub_80363B0 | 412B | ghidra | callers(0):  */
void sub_80363B0(void)
{
 char cVar1;
 uint *puVar2;
 int iVar3;
 uint uVar4;
 byte local_30;
 byte local_2f [3];
 byte local_2c [4];
 ushort auStack_28 [10];
 sub_80404A6(local_2f,(undefined1 *)0x0,&local_30);
 if (CONCAT11(DAT_2000106c,DAT_2000106b) < 0x104) {
  iVar3 = (uint)CONCAT11(DAT_2000106c,DAT_2000106b) * 0x20;
  uVar4 = (uint)(byte)(&DAT_080559aa)[iVar3];
  puVar2 = *(uint **)(&UNK_080559b0 + iVar3 + (uint)local_30 * 8);
 }
 else {
  uVar4 = 0;
  puVar2 = *(uint **)(&DAT_08057a10 + (uint)local_30 * 8);
 }
 sub_80401BC(puVar2,(uint)local_2f[0],1,(uint)CONCAT11(DAT_20001070,DAT_2000106f),
       (uint)CONCAT11(DAT_2000106e,DAT_2000106d),uVar4);
 sub_8030688((undefined4 *)auStack_28,(undefined4 *)&DAT_2000106b,0x10);
 local_2c[0] = 0;
 local_2c[1] = 0xf;
 local_2c[2] = 0xa5;
 local_2c[3] = 0x71;
 sub_803BD58(local_2c,7,(uint)local_30,auStack_28);
 sub_8040234((uint)CONCAT11(DAT_20001070,DAT_2000106f),(uint)CONCAT11(DAT_2000106e,DAT_2000106d));
 cVar1 = '\x01';
 if (DAT_2000107a != '\x01') {
  cVar1 = DAT_20001079;
 }
 if (DAT_2000107a == '\x01' || cVar1 == '\x01') {
  sub_802FBE8(6,0x10,0x9e,0x1b,1);
 }
 cVar1 = DAT_2000107a;
 if (DAT_2000107a != '\x02') {
  cVar1 = DAT_20001079;
 }
 if (DAT_2000107a == '\x02' || cVar1 == '\x02') {
  sub_802FBE8(6,0x2c,0x9e,0x1b,1);
 }
 cVar1 = DAT_2000107a;
 if (DAT_2000107a != '\x03') {
  cVar1 = DAT_20001079;
 }
 if (DAT_2000107a == '\x03' || cVar1 == '\x03') {
  sub_802FBE8(6,0x48,0x9e,0x1b,1);
 }
 cVar1 = DAT_2000107a;
 if (DAT_2000107a != '\x04') {
  cVar1 = DAT_20001079;
 }
 if (DAT_2000107a == '\x04' || cVar1 == '\x04') {
  sub_802FBE8(6,100,0x9e,0x1b,1);
 }
 if (DAT_2000107a == '\x05') {
  sub_802FBE8(0xad,0x11,0x19,0x23,1);
  iVar3 = 0x27;
  uVar4 = 0xf;
 }
 else if (DAT_2000107a == '\x06') {
  sub_802FBE8(0xad,0x3d,0x19,0x23,1);
  iVar3 = 0x27;
  uVar4 = 0x3b;
 }
 else {
  if (DAT_2000107a != '\a') {
   return;
  }
  sub_802FBE8(0xad,0x6b,0x19,0x13,1);
  iVar3 = 0x17;
  uVar4 = 0x69;
 }
 sub_802F002(0xab,uVar4,0x1d,iVar3);
 return;
}

/* @@ 0x0803654C sub_803654C | 1132B | ghidra | callers(0):  */
void sub_803654C(void)
{
 char cVar1;
 uint *puVar2;
 char *pcVar3;
 int iVar4;
 uint extraout_r0;
 uint uVar5;
 undefined4 extraout_r2;
 undefined4 extraout_r2_00;
 undefined4 extraout_r3;
 undefined4 extraout_r3_00;
 uint uVar6;
 byte local_2c [5];
 byte local_27;
 char local_26;
 byte local_25;
 byte local_24 [4];
 byte *local_20;
 byte local_1c;
 undefined1 local_1b;
 undefined1 local_1a;
 sub_80404A6(&local_27,(undefined1 *)0x0,local_2c + 4);
 if (CONCAT11(DAT_2000106c,DAT_2000106b) < 0x104) {
  iVar4 = (uint)CONCAT11(DAT_2000106c,DAT_2000106b) * 0x20;
  uVar6 = (uint)(byte)(&DAT_080559aa)[iVar4];
  puVar2 = *(uint **)(&UNK_080559b0 + iVar4 + (uint)local_2c[4] * 8);
 }
 else {
  uVar6 = 0;
  puVar2 = *(uint **)(&DAT_08057a10 + (uint)local_2c[4] * 8);
 }
 sub_80401BC(puVar2,(uint)local_27,0,0,0,uVar6);
 sub_802F0FA(0,0xe,0x72);
 sub_802EEAC(1,0x7f,0xc6);
 sub_802F0FA(199,0xe,0x72);
 sub_803C0DE(0x3e,0x31,0x26,0x18,&DAT_0804cef4,'\x02','\x06');
 local_2c[0] = 0x3e;
 local_2c[1] = 0x1b;
 local_2c[2] = 0x26;
 local_2c[3] = 0x10;
 sub_803A48C(local_2c,0x26,extraout_r2,extraout_r3);
 local_2c[0] = 0x3f;
 local_2c[1] = 0x1d;
 local_2c[2] = 0x24;
 local_2c[3] = 0xc;
 local_24[0] = 7;
 local_1b = 1;
 local_1a = 0;
 uVar6 = sub_802FD28(0x2000106d,1);
 local_1c = (byte)uVar6;
 local_20 = &DAT_2000106d;
 sub_803A5D4(local_2c,local_24,'\0');
 sub_803C0DE(0x3e,0x4b,0x26,0x18,&DAT_0804cefc,'\x02','\x06');
 sub_803C0DE(0x72,0x31,0x26,0x18,&DAT_0804cef4,'\x02','\x06');
 local_2c[0] = 0x72;
 local_2c[1] = 0x1b;
 local_2c[2] = 0x26;
 local_2c[3] = 0x10;
 sub_803A48C(local_2c,0x26,extraout_r2_00,extraout_r3_00);
 local_2c[0] = 0x73;
 local_2c[1] = 0x1d;
 local_2c[2] = 0x24;
 local_2c[3] = 0xc;
 local_24[0] = 7;
 local_1b = 1;
 local_1a = 0;
 uVar6 = sub_802FD28(0x2000106e,1);
 local_1c = (byte)uVar6;
 local_20 = &DAT_2000106e;
 sub_803A5D4(local_2c,local_24,'\0');
 sub_803C0DE(0x72,0x4b,0x26,0x18,&DAT_0804cefc,'\x02','\x06');
 local_2c[0] = 0x19;
 local_2c[1] = 0x51;
 local_2c[2] = 6;
 local_2c[3] = 0xc;
 local_24[0] = 7;
 local_1b = 0;
 local_1a = 0;
 uVar6 = sub_802FD28(0x2000106d,1);
 local_1c = (byte)uVar6;
 local_20 = &DAT_2000106d;
 sub_803A5D4(local_2c,local_24,'\0');
 local_2c[0] = 0x20;
 local_2c[1] = 0x51;
 local_2c[2] = 6;
 local_2c[3] = 0xc;
 local_24[0] = 7;
 local_1b = 0;
 local_1a = 0;
 uVar6 = sub_802FD28(0x2000106e,1);
 local_1c = (byte)uVar6;
 local_20 = &DAT_2000106e;
 sub_803A5D4(local_2c,local_24,'\0');
 pcVar3 = sub_802FBA8(&DAT_2000106d);
 local_2c[0] = 0xe;
 local_2c[1] = 0x6b;
 local_2c[2] = 0x90;
 local_2c[3] = 0xc;
 sub_80404A6(local_24,(undefined1 *)0x0,local_2c + 4);
 if (local_24[0] == 3) {
  iVar4 = sub_803071C(*(uint **)(pcVar3 + 4));
  local_1c = (byte)iVar4;
  local_20 = *(byte **)(pcVar3 + 4);
 }
 else {
  if (*pcVar3 != '\0') {
   local_24[0] = 6;
  }
  iVar4 = sub_803071C(*(uint **)(pcVar3 + 8));
  local_1c = (byte)iVar4;
  local_20 = *(byte **)(pcVar3 + 8);
 }
 sub_802FD88((uint)local_24[0],local_20,(uint)local_1c,0,(char *)0x0);
 if (extraout_r0 < 0x23) {
  local_2c[2] = 0x22;
  local_1b = 1;
  sub_803A5D4(local_2c,local_24,'\0');
 }
 else {
  local_1b = 0;
  sub_803E4F4(0,0,local_24,(uint)local_2c[2],&local_25,&local_26);
  sub_803A65E(local_2c,local_24,'\0',(uint)local_25,local_26);
 }
 sub_802F47E(0xe,0x2c,&DAT_2000106d,0,'\0');
 local_2c[0] = 0xa6;
 local_2c[1] = 0x4b;
 local_2c[2] = 0x1f;
 local_2c[3] = 0x18;
 local_24[0] = 3;
 local_1b = 1;
 local_1c = 3;
 local_20 = &DAT_080369b8;
 sub_803AA9A(local_2c,0x2a,local_24,(undefined4 *)0x0,'\0','\0');
 sub_803C0DE(0xa6,0x65,0x1f,0x18,&LAB_0804bdcc,'\x06','\x05');
 cVar1 = DAT_20001070;
 if (DAT_20001070 != '\x05') {
  cVar1 = DAT_2000106f;
 }
 if (DAT_20001070 == '\x05' || cVar1 == '\x01') {
  sub_802FBE8(0x3f,0x1c,0x24,0xe,1);
 }
 cVar1 = DAT_20001070;
 if (DAT_20001070 != '\x06') {
  cVar1 = DAT_2000106f;
 }
 if (DAT_20001070 == '\x06' || cVar1 == '\x02') {
  sub_802FBE8(0x73,0x1c,0x24,0xe,1);
 }
 if (DAT_20001070 == '\x01') {
  sub_802FBE8(0x40,0x33,0x22,0x14,1);
  iVar4 = 0x26;
  uVar6 = 0x31;
  uVar5 = 0x3e;
 }
 else if (DAT_20001070 == '\x02') {
  sub_802FBE8(0x74,0x33,0x22,0x14,1);
  iVar4 = 0x26;
  uVar6 = 0x31;
  uVar5 = 0x72;
 }
 else if (DAT_20001070 == '\x03') {
  sub_802FBE8(0x40,0x4d,0x22,0x14,1);
  iVar4 = 0x26;
  uVar6 = 0x4b;
  uVar5 = 0x3e;
 }
 else if (DAT_20001070 == '\x04') {
  sub_802FBE8(0x74,0x4d,0x22,0x14,1);
  iVar4 = 0x26;
  uVar6 = 0x4b;
  uVar5 = 0x72;
 }
 else {
  if (DAT_20001070 == '\a') {
   sub_802FBE8(0xa8,0x4d,0x1b,0x14,1);
   uVar6 = 0x4b;
  }
  else {
   if (DAT_20001070 != '\b') {
    return;
   }
   sub_802FBE8(0xa8,0x67,0x1b,0x14,1);
   uVar6 = 0x65;
  }
  iVar4 = 0x1f;
  uVar5 = 0xa6;
 }
 sub_802F002(uVar5,uVar6,iVar4,0x18);
 return;
}

