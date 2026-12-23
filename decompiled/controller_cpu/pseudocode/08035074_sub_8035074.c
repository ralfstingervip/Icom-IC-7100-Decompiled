// Function: sub_8035074 @ 0x08035074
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

