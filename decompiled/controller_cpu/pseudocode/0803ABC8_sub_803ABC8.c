// Function: sub_803ABC8 @ 0x0803ABC8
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

