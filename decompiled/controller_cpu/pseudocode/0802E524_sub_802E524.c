// Function: sub_802E524 @ 0x0802E524
void __fastcall sub_802E524(unsigned int a1, unsigned int a2, unsigned int a3, char a4, int a5, int a6)
{
  unsigned int v7; // r5
  unsigned int v8; // r6
  int v9; // r10
  int v10; // r8
  int v11; // r9
  int v12; // r7
  char *v13; // r6
  unsigned __int8 v14; // r4
  int v15; // [sp+0h] [bp-30h]
  char v16; // [sp+4h] [bp-2Ch]

  v7 = a2;
  LOBYTE(v8) = a3;
  if ( a3 >= 0x11 )
  {
    LOBYTE(v8) = 16;
    a3 = 16;
  }
  v16 = 1;
  v9 = 1;
  v15 = 0;
  v10 = 1;
  v11 = 2;
  v12 = 3;
  if ( a4 == 1 )
  {
    if ( !a5 )
    {
      LOBYTE(v8) = 0;
      if ( a3 )
      {
        v15 = (unsigned __int8)((int)(a3 - 1) % 4);
        v10 = (unsigned __int8)(((int)(a3 - 1) / 4 + 1) % 4);
        v11 = (unsigned __int8)((v10 + 1) % 4);
        v12 = (unsigned __int8)((v11 + 1) % 4);
      }
      else
      {
        v9 = 0;
      }
      if ( a6 )
        LOBYTE(v8) = 16;
      goto LABEL_22;
    }
  }
  else if ( !a4 )
  {
    v16 = 0;
    v9 = 0;
    goto LABEL_21;
  }
  if ( a3 )
  {
    if ( a4 != 3 )
    {
      LOBYTE(v8) = v8 - 1;
      goto LABEL_18;
    }
    v8 = (unsigned __int8)(v8 + 7);
    if ( v8 >= 0x10 )
      LOBYTE(v8) = v8 - 16;
  }
  else
  {
    v9 = 0;
    if ( a4 != 3 )
      goto LABEL_18;
  }
  v10 = 3;
  v11 = 0;
  v12 = 1;
LABEL_18:
  if ( a6 )
    LOBYTE(v8) = 16;
LABEL_21:
  if ( a5 )
  {
    sub_8004596((int)&unk_802E724, a1, a2, 0);
    if ( v9 )
      sub_8004596((int)&unk_802E72C + 8 * (unsigned __int8)v8, a1, v7, 0);
    if ( v16 )
    {
      v14 = a1 + 4;
      if ( a4 != 2 )
        LOBYTE(v7) = v7 + 10;
      sub_803005E(v14, (unsigned __int8)v7, 7, 3);
LABEL_33:
      JUMPOUT(0x802F0F0);
    }
LABEL_34:
    JUMPOUT(0x800553A);
  }
LABEL_22:
  sub_8004596((int)&unk_802E9EC + 8 * v15, a1, a2, 0);
  if ( v9 )
    sub_8004596((int)&unk_802EA0C + 8 * (unsigned __int8)v8, a1, v7, 0);
  if ( v16 )
  {
    v13 = (char *)&unk_802E704 + 8 * v15;
    sub_8004596((int)&unk_802EAB4 + 8 * v10, (unsigned __int8)(*v13 + a1), (unsigned __int8)(v13[1] + v7), 0);
    sub_8004596((int)&unk_802EAB4 + 8 * v11, (unsigned __int8)(v13[2] + a1), (unsigned __int8)(v13[3] + v7), 0);
    sub_8004596((int)&unk_802EAB4 + 8 * v12, (unsigned __int8)(v13[4] + a1), (unsigned __int8)(v13[5] + v7), 0);
    goto LABEL_33;
  }
  goto LABEL_34;
}

