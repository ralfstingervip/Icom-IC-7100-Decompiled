// Function: sub_802E7BC @ 0x0802E7BC
void __fastcall sub_802E7BC(unsigned int a1, unsigned int a2, unsigned int a3, int a4, int a5, int a6)
{
  unsigned __int8 v8; // r6
  int v9; // r7
  int v10; // r8
  int v11; // r9
  int v12; // r10
  int v13; // r3
  bool v14; // zf
  bool v15; // zf
  int v16; // r11
  bool v17; // zf
  bool v18; // zf
  bool v19; // zf
  bool v20; // zf
  bool v21; // zf
  char *v22; // r6
  char v23; // [sp+0h] [bp-4h]
  char v24; // [sp+1h] [bp-3h]

  v8 = a3;
  if ( a3 >= 0x11 )
  {
    v8 = 16;
    a3 = 16;
  }
  v9 = 1;
  v24 = 1;
  v23 = 1;
  v10 = 2;
  v11 = 3;
  v12 = 0;
  v13 = a4 - 1;
  v14 = v13 == 1;
  if ( v13 != 1 )
    v14 = v13 == 5;
  if ( v14 )
    goto LABEL_10;
  v15 = v13 == 9;
  if ( v13 != 9 )
    v15 = v13 == 13;
  if ( v15 )
  {
LABEL_10:
    v16 = 3;
    switch ( v13 )
    {
      case 1:
        goto LABEL_36;
      case 5:
        goto LABEL_38;
      case 9:
        goto LABEL_40;
    }
    v17 = v13 == 13;
  }
  else
  {
    v18 = v13 == 2;
    if ( v13 != 2 )
      v18 = v13 == 6;
    if ( !v18 )
    {
      v19 = v13 == 10;
      if ( v13 != 10 )
        v19 = v13 == 14;
      if ( !v19 )
      {
        v20 = v13 == 3;
        if ( v13 != 3 )
          v20 = v13 == 7;
        if ( !v20 )
        {
          v21 = v13 == 11;
          if ( v13 != 11 )
            v21 = v13 == 15;
          if ( !v21 )
          {
            v16 = 0;
            if ( v13 )
            {
              switch ( v13 )
              {
                case 4:
                  v9 = 0;
                  v10 = 1;
                  v11 = 2;
                  v12 = 3;
                  break;
                case 8:
                  v9 = 3;
                  v10 = 0;
                  v11 = 1;
                  v12 = 2;
                  break;
                case 12:
                  v9 = 2;
                  v10 = 3;
                  v11 = 0;
                  v12 = 1;
                  break;
              }
            }
            else
            {
              v9 = 1;
              v10 = 2;
              v11 = 3;
              v12 = 0;
            }
LABEL_51:
            if ( a3 )
              --v8;
            else
              v23 = 0;
            if ( a6 )
              v8 = 16;
            if ( !a5 )
            {
              v24 = 0;
              v23 = 0;
            }
            sub_8004596((int)&unk_802E9EC + 8 * v16, a1, a2, 0);
            if ( v23 )
              sub_8004596((int)&unk_802EA0C + 8 * v8, a1, a2, 0);
            if ( v24 )
            {
              v22 = (char *)&unk_802EA94 + 8 * v16;
              sub_8004596((int)&unk_802EAB4 + 8 * v9, (unsigned __int8)(*v22 + a1), (unsigned __int8)(v22[1] + a2), 0);
              sub_8004596(
                (int)&unk_802EAB4 + 8 * v10,
                (unsigned __int8)(v22[2] + a1),
                (unsigned __int8)(v22[3] + a2),
                0);
              sub_8004596(
                (int)&unk_802EAB4 + 8 * v11,
                (unsigned __int8)(v22[4] + a1),
                (unsigned __int8)(v22[5] + a2),
                0);
              sub_8004596(
                (int)&unk_802EAB4 + 8 * v12,
                (unsigned __int8)(v22[6] + a1),
                (unsigned __int8)(v22[7] + a2),
                0);
            }
            JUMPOUT(0x8004D7E);
          }
        }
        v16 = 1;
        switch ( v13 )
        {
          case 3:
LABEL_36:
            v9 = 0;
            v10 = 1;
            v11 = 2;
            v12 = 3;
            goto LABEL_51;
          case 7:
LABEL_38:
            v9 = 3;
            v10 = 0;
            v11 = 1;
            v12 = 2;
            goto LABEL_51;
          case 11:
LABEL_40:
            v9 = 2;
            v10 = 3;
            v11 = 0;
            v12 = 1;
            goto LABEL_51;
        }
        if ( v13 != 15 )
          goto LABEL_51;
LABEL_42:
        v9 = 1;
        v10 = 2;
        v11 = 3;
        v12 = 0;
        goto LABEL_51;
      }
    }
    v16 = 2;
    switch ( v13 )
    {
      case 2:
        goto LABEL_36;
      case 6:
        goto LABEL_38;
      case 10:
        goto LABEL_40;
    }
    v17 = v13 == 14;
  }
  if ( !v17 )
    goto LABEL_51;
  goto LABEL_42;
}

