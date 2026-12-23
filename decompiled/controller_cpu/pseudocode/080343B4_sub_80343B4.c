// Function: sub_80343B4 @ 0x080343B4
unsigned int sub_80343B4()
{
  int v0; // r1
  int v1; // r1
  int v2; // r1
  int v3; // r5
  unsigned __int8 v4; // r0
  const char *v5; // r0
  unsigned int result; // r0
  unsigned int v7; // r1
  int v8; // [sp+Ch] [bp-1Ch] BYREF
  char v9; // [sp+10h] [bp-18h] BYREF
  char *v10; // [sp+14h] [bp-14h]
  unsigned __int8 v11; // [sp+18h] [bp-10h]
  char v12; // [sp+19h] [bp-Fh]
  char v13; // [sp+1Ah] [bp-Eh]

  sub_802EEAC(0, 0x16u, 200);
  sub_802EEAC(0, 0x30u, 148);
  sub_802EEAC(0, 0x4Au, 148);
  sub_802EEAC(0, 0x64u, 148);
  sub_802EEAC(0, 0x7Fu, 200);
  sub_802F0FA(0, 0x16u, 106);
  sub_802F0FA(0x31u, 0x16u, 106);
  sub_802F0FA(0x62u, 0x16u, 106);
  sub_802F0FA(0x93u, 0x16u, 106);
  sub_802F0FA(0xC7u, 0x16u, 106);
  v9 = 3;
  v12 = 1;
  v13 = 0;
  LOWORD(v8) = 7681;
  strcpy((char *)&v8 + 2, "0");
  v11 = 1;
  v10 = (char *)&unk_8034678;
  sub_803A5D4(&v8, &v9, 0);
  LOWORD(v8) = 7730;
  BYTE2(v8) = 48;
  v11 = 1;
  v10 = (char *)&unk_803467C;
  sub_803A5D4(&v8, &v9, 0);
  LOWORD(v8) = 7779;
  BYTE2(v8) = 48;
  v11 = 1;
  v10 = (char *)&unk_8034680;
  sub_803A5D4(&v8, &v9, 0);
  LOBYTE(v8) = 1;
  qmemcpy((char *)&v8 + 1, "80", 2);
  v11 = 1;
  v10 = (char *)&unk_8034684;
  sub_803A5D4(&v8, &v9, 0);
  qmemcpy(&v8, "280", 3);
  v11 = 1;
  v10 = (char *)&unk_8034854;
  sub_803A5D4(&v8, &v9, 0);
  qmemcpy(&v8, "c80", 3);
  v11 = 1;
  v10 = (char *)&unk_8034858;
  sub_803A5D4(&v8, &v9, 0);
  LOBYTE(v8) = 1;
  qmemcpy((char *)&v8 + 1, "R0", 2);
  v11 = 1;
  v10 = (char *)&unk_803485C;
  sub_803A5D4(&v8, &v9, 0);
  qmemcpy(&v8, "2R0", 3);
  v11 = 1;
  v10 = (char *)&unk_8034864;
  sub_803A5D4(&v8, &v9, 0);
  qmemcpy(&v8, "cR0", 3);
  v11 = 1;
  v10 = (char *)&unk_803486C;
  sub_803A5D4(&v8, &v9, 0);
  qmemcpy(&v8, "2l0", 3);
  v11 = 1;
  v10 = (char *)&unk_8034874;
  sub_803A5D4(&v8, &v9, 0);
  LOWORD(v8) = 25857;
  sub_803C078(1, 101, &unk_804D398, 0);
  qmemcpy(&v8, "cl0", 3);
  v11 = 2;
  v10 = (char *)&unk_8034878;
  sub_803A5D4(&v8, &v9, 0);
  if ( (byte_2000106B & 0x10) != 0 )
    v0 = 128;
  else
    v0 = 8;
  if ( (byte_2000106B & 0x20) != 0 )
    v1 = v0 | 0x100;
  else
    v1 = v0 | 8;
  if ( (byte_2000106B & 0x40) != 0 )
    v2 = v1 | 0x20;
  else
    v2 = v1 | 0x10;
  if ( byte_2000106B < 0 )
    v3 = v2 | 0x40;
  else
    v3 = v2 | 0x10;
  LOWORD(v8) = 813;
  v9 = 1;
  sub_802FD28((int)&byte_2000106C, 9);
  v11 = v4;
  v10 = &byte_2000106C;
  v12 = 0;
  v13 = 2;
  sub_803AF92(&v8, &v9, 0, v3);
  if ( byte_20001075 )
  {
    v11 = 6;
    v5 = (const char *)&unk_80348DC;
  }
  else
  {
    v11 = 5;
    v5 = "SPLIT";
  }
  v10 = (char *)v5;
  sub_803C09A(150, 24, 47, 24, v5, v11);
  sub_803C09A(150, 50, 47, 24, "MEMO", 4);
  sub_803C09A(150, 76, 47, 24, &unk_8034880, 3);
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
    case 0xBu:
      return sub_802FBE8(1u, 0x65u, 48, 26, 1);
    case 0xAu:
      return sub_802FBE8(0x32u, 0x65u, 48, 26, 1);
    case 0xCu:
      return sub_802FBE8(0x63u, 0x65u, 48, 26, 1);
    case 0xDu:
      sub_802FBE8(0x98u, 0x1Au, 43, 20, 1);
      v7 = 24;
      break;
    case 0xEu:
      sub_802FBE8(0x98u, 0x34u, 43, 20, 1);
      v7 = 50;
      break;
    case 0xFu:
      sub_802FBE8(0x98u, 0x4Eu, 43, 20, 1);
      v7 = 76;
      break;
    case 0x10u:
      sub_802FBE8(0x98u, 0x68u, 43, 20, 1);
      v7 = 102;
      break;
    default:
      return result;
  }
  return (unsigned int)sub_802F002(0x96u, v7, 47, 24);
}

