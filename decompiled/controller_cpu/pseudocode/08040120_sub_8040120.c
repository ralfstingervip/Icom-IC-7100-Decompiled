// Function: sub_8040120 @ 0x08040120
unsigned __int8 *__fastcall sub_8040120(unsigned __int8 *a1, int a2, int a3)
{
  unsigned __int8 v6; // r1
  unsigned __int8 v7; // r3
  unsigned __int8 v8; // r0
  int v9; // r3
  int v11; // [sp+0h] [bp-18h]
  int v12; // [sp+0h] [bp-18h]

  sub_802F0FA(*a1, a1[1], a1[2]);
  sub_802F0FA((unsigned __int8)(a1[2] + *a1 - 1), a1[1], a1[2]);
  sub_802EEAC(*a1, a1[1], a1[2]);
  sub_802EEAC(*a1, (unsigned __int8)(a1[2] + a1[1] - 1), a1[2]);
  if ( a3 == 1 )
  {
    v6 = a1[1] + 1;
    v7 = a1[2] - 2;
    v8 = *a1 + 1;
    if ( a2 != 1 )
    {
      sub_802FBE8(v8, v6, v7, v7, 1);
      return (unsigned __int8 *)v12;
    }
    sub_802FBE8(v8, v6, v7, v7, 1);
    v9 = 1;
    return sub_803C078(*a1 + 1, a1[1] + 1, (int)&unk_804CF38, v9);
  }
  if ( a2 == 1 )
  {
    v9 = a3;
    return sub_803C078(*a1 + 1, a1[1] + 1, (int)&unk_804CF38, v9);
  }
  return (unsigned __int8 *)v11;
}

