// Function: sub_803A48C @ 0x0803A48C
unsigned int __fastcall sub_803A48C(unsigned __int8 *a1, int a2, int a3, int a4)
{
  char v5; // r5
  bool v6; // zf
  int v7; // r6
  int v8; // r3
  unsigned int v9; // r2
  unsigned int v10; // r1
  int v12; // [sp+0h] [bp-18h]

  v12 = a4;
  v5 = a2;
  v6 = a1 == 0;
  if ( a1 )
    v6 = a2 == 0;
  if ( !v6 )
  {
    if ( (a2 & 3) == 1 )
    {
      if ( (a2 & 4) != 0 )
        sub_802FBE8(*a1, a1[1], a1[2], a1[3], 1);
      v7 = 0;
    }
    else
    {
      sub_803005E(*a1, a1[1], a1[2], a1[3]);
      v7 = 1;
    }
    if ( (v5 & 0x20) != 0 )
    {
      if ( (v5 & 8) != 0 )
      {
        if ( (v5 & 2) == 0 )
        {
          sub_802FBE8(
            (unsigned __int8)(*a1 + 1),
            (unsigned __int8)(a1[1] + 1),
            (unsigned __int8)(a1[2] - 2),
            (unsigned __int8)(a1[3] - 2),
            v7);
          sub_802EEAC((unsigned __int8)(*a1 + 2), a1[1], (unsigned __int8)(a1[2] - 4));
          sub_802EEAC((unsigned __int8)(*a1 + 2), (unsigned __int8)(a1[3] + a1[1] - 1), (unsigned __int8)(a1[2] - 4));
          sub_802F0FA(*a1, (unsigned __int8)(a1[1] + 2), (unsigned __int8)(a1[3] - 4));
          return sub_802F0FA(
                   (unsigned __int8)(a1[2] + *a1 - 1),
                   (unsigned __int8)(a1[1] + 2),
                   (unsigned __int8)(a1[3] - 4));
        }
        v8 = v7;
        v9 = a1[1];
        v10 = *a1;
        goto LABEL_18;
      }
      if ( (v5 & 4) == 0 )
      {
        v8 = v7;
        v9 = a1[1];
        v10 = *a1;
LABEL_18:
        sub_8004596(134410448, v10, v9, v8);
        sub_8004596(134410456, (unsigned __int8)(a1[2] + *a1 - 4), a1[1], v7);
        sub_8004596(134410464, (unsigned __int8)(a1[2] + *a1 - 4), (unsigned __int8)(a1[3] + a1[1] - 4), v7);
        sub_8004596(134410472, *a1, (unsigned __int8)(a1[3] + a1[1] - 4), v7);
        return sub_803A9DA(a1, v7, v12);
      }
      if ( (v5 & 2) != 0 )
        return sub_803A99A(a1, v12);
    }
  }
  return v12;
}

