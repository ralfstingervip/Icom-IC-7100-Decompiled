// Function: sub_803ADA8 @ 0x0803ADA8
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

