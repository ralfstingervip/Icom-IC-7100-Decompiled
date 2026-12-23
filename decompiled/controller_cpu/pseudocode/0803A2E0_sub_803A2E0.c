// Function: sub_803A2E0 @ 0x0803A2E0
int __fastcall sub_803A2E0(unsigned __int8 *a1, int a2, int a3, int a4, unsigned __int8 a5, unsigned __int8 a6)
{
  int v9; // r7
  int result; // r0
  int v11; // r11
  int v12; // r5
  unsigned __int8 *v13; // r0
  unsigned __int8 v14; // r0
  char *v15; // r5
  char v16[8]; // [sp+8h] [bp-30h] BYREF
  int v17; // [sp+10h] [bp-28h]

  v17 = a4;
  *(_WORD *)v16 = *(_WORD *)"  ";
  v9 = 0;
  result = (unsigned __int8)a4;
  if ( (_BYTE)a4 )
  {
    do
    {
      v11 = 1;
      v12 = v9 + a3;
      v13 = (unsigned __int8 *)(v9 + a3);
      if ( a5 == a6 + v9 )
      {
        if ( sub_8030650(v13) == 1 )
        {
          v11 = 2;
          v16[0] = *(_BYTE *)(v9 + a3);
          v16[1] = *(_BYTE *)(v12 + 1);
        }
        else
        {
          v16[0] = *(_BYTE *)(v9 + a3);
        }
        v14 = sub_802FD88(a2, (int)v16, v11, 0, 0);
        if ( byte_2000106E == 1 )
        {
          sub_802FBE8(*a1, (unsigned __int8)(a1[3] + a1[1]), v14, 2, 1);
        }
        else if ( byte_2000106E == 2 )
        {
          sub_802FBE8(*a1, (unsigned __int8)(a1[1] - 1), v14, (unsigned __int8)(a1[3] + 2), 0);
        }
      }
      else if ( sub_8030650(v13) == 1 )
      {
        v11 = 2;
        sub_802FD88(a2, v9 + a3, 2, 0, 0);
        v16[0] = *(_BYTE *)(v9 + a3);
        v16[1] = *(_BYTE *)(v12 + 1);
      }
      else
      {
        sub_802FD88(a2, v9 + a3, 1, 0, 0);
        v16[0] = *(_BYTE *)(v9 + a3);
      }
      sub_8004BA0(a2, v16, v11, a1, a1[1], 0);
      v15 = (char *)&unk_20001C00 + 2 * v9;
      if ( v11 == 2 )
      {
        v15[1] = sub_802FD88(a2, (int)v16, 2, 0, 0);
        *((_BYTE *)&unk_20001C00 + 2 * v9) = v16[0];
        v15[3] = 0;
        v15[2] = v16[1];
        LOBYTE(v9) = v9 + 1;
      }
      else
      {
        v15[1] = sub_802FD88(a2, (int)v16, v11, 0, 0);
        *((_BYTE *)&unk_20001C00 + 2 * v9) = v16[0];
      }
      v9 = (unsigned __int8)(v9 + 1);
      result = (unsigned __int8)v17;
    }
    while ( v9 < (unsigned __int8)v17 );
  }
  return result;
}

