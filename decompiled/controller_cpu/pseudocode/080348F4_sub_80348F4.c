// Function: sub_80348F4 @ 0x080348F4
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

