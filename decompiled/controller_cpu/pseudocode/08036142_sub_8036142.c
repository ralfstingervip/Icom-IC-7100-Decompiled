// Function: sub_8036142 @ 0x08036142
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

