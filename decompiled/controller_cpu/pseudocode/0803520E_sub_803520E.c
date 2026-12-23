// Function: sub_803520E @ 0x0803520E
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

