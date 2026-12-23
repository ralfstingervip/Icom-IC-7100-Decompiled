// Function: sub_803A7F6 @ 0x0803A7F6
__int64 __fastcall sub_803A7F6(unsigned __int8 *a1, unsigned int a2, int a3)
{
  int v6; // r0
  int v7; // r0
  int v8; // r0
  __int16 v9; // r3
  __int16 v10; // r2
  unsigned int v11; // r1
  unsigned __int8 v12; // r0
  int v13; // r0
  __int64 v15; // [sp+0h] [bp-18h]

  if ( a1 )
  {
    sub_803A99A(a1, a2);
    switch ( a2 )
    {
      case 1u:
        v7 = a1[3];
        if ( v7 - 2 < a3 )
          LOBYTE(a3) = v7 - 2;
        sub_802FBE8(*a1, a1[1], a1[2], (unsigned __int8)a3, 0);
        break;
      case 0u:
        goto LABEL_16;
      case 3u:
        v6 = a1[3];
        if ( v6 - 2 < a3 )
          LOBYTE(a3) = v6 - 2;
        sub_802FBE8(*a1, (unsigned __int8)(a1[1] - v6), a1[2], (unsigned __int8)a3, 0);
        break;
      default:
        if ( a2 < 3 )
        {
          v8 = a1[2];
          if ( v8 - 2 < a3 )
            LOBYTE(a3) = v8 - 2;
          v9 = a1[3];
          v10 = (unsigned __int8)a3;
          v11 = a1[1];
          v12 = *a1 - a3;
          goto LABEL_19;
        }
LABEL_16:
        v13 = a1[2];
        if ( v13 - 2 < a3 )
          LOBYTE(a3) = v13 - 2;
        v9 = a1[3];
        v10 = (unsigned __int8)a3;
        v11 = a1[1];
        v12 = *a1 + 1;
LABEL_19:
        sub_802FBE8(v12, v11, v10, v9, 0);
        return v15;
    }
  }
  return v15;
}

