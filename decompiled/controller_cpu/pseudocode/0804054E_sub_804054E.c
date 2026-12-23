// Function: sub_804054E @ 0x0804054E
int sub_804054E()
{
  int v0; // r5
  unsigned __int8 *v1; // r0
  unsigned __int8 *v2; // r0
  int v3; // t1
  void (*v4)(void); // r0
  int v5; // t1
  int v6; // r0
  bool v7; // zf
  int v8; // r5
  unsigned __int8 *v9; // r1
  unsigned __int8 *v10; // r1
  int v11; // t1
  void (*v12)(void); // r0
  unsigned __int8 *v13; // r1
  int v14; // t1
  bool v15; // zf
  int v16; // t1
  int v17; // t1
  int v18; // t1
  bool v19; // zf
  int v20; // t1
  int v21; // t1
  int v22; // r0
  void (*v23)(void); // r0
  bool v24; // zf
  bool v25; // zf
  int v26; // r0
  void (*v27)(void); // r0
  bool v28; // zf
  bool v29; // zf
  bool v30; // zf
  int v31; // r0
  void (*v32)(void); // r0
  bool v33; // zf
  bool v34; // zf
  int result; // r0
  bool v36; // zf
  bool v37; // zf

  sub_803E438();
  byte_20001F74 = byte_2000104E;
  byte_20001F75 = byte_200010DC;
  byte_20001F76 = byte_200010E1;
  v0 = 0;
  v1 = (unsigned __int8 *)&unk_8040738;
  while ( 1 )
  {
    v3 = *v1;
    v2 = v1 + 8;
    if ( v3 == (unsigned __int8)byte_2000104E )
      break;
    ++v0;
    v5 = *v2;
    v1 = v2 + 8;
    if ( v5 == (unsigned __int8)byte_2000104E )
      break;
    if ( ++v0 >= 34 )
      goto LABEL_9;
  }
  v4 = (void (*)(void))*((_DWORD *)&unk_8040738 + 2 * v0 + 1);
  if ( v4 )
  {
    if ( byte_2000104E != 18 )
    {
      byte_20001F72 = 0;
      byte_20001F73 = 0;
    }
    v4();
  }
LABEL_9:
  v6 = *((unsigned __int8 *)&unk_8040738 + 8 * v0);
  v7 = v6 == 1;
  if ( v6 != 1 )
    v7 = v6 == 2;
  if ( v7 )
  {
    v8 = 0;
    v9 = (unsigned __int8 *)&unk_8040849;
    while ( 1 )
    {
      v11 = *v9;
      v10 = v9 + 8;
      if ( v11 == (unsigned __int8)byte_200010DC )
        break;
      ++v8;
      v14 = *v10;
      v13 = v10 + 8;
      v15 = v14 == (unsigned __int8)byte_200010DC;
      if ( v14 != (unsigned __int8)byte_200010DC )
      {
        ++v8;
        v16 = *v13;
        v13 += 8;
        v15 = v16 == (unsigned __int8)byte_200010DC;
      }
      if ( !v15 )
      {
        ++v8;
        v17 = *v13;
        v13 += 8;
        v15 = v17 == (unsigned __int8)byte_200010DC;
      }
      if ( v15 )
        break;
      ++v8;
      v18 = *v13;
      v9 = v13 + 8;
      v19 = v18 == (unsigned __int8)byte_200010DC;
      if ( v18 != (unsigned __int8)byte_200010DC )
      {
        ++v8;
        v20 = *v9;
        v9 += 8;
        v19 = v20 == (unsigned __int8)byte_200010DC;
      }
      if ( !v19 )
      {
        ++v8;
        v21 = *v9;
        v9 += 8;
        v19 = v21 == (unsigned __int8)byte_200010DC;
      }
      if ( v19 )
        break;
      if ( ++v8 >= 21 )
        goto LABEL_28;
    }
    v12 = (void (*)(void))*((_DWORD *)&unk_8040848 + 2 * v8 + 1);
    if ( v12 )
      v12();
  }
LABEL_28:
  v22 = 0;
  if ( byte_2000128E == 1 )
    goto LABEL_29;
  v22 = 1;
  v24 = byte_2000128E == 3;
  if ( byte_2000128E != 3 )
  {
    v22 = 2;
    v24 = byte_2000128E == 2;
  }
  if ( v24 )
    goto LABEL_29;
  v22 = 3;
  v25 = byte_2000128E == 4;
  if ( byte_2000128E != 4 )
  {
    v22 = 4;
    v25 = byte_2000128E == 5;
  }
  if ( !v25 )
  {
    v22 = 5;
    v25 = byte_2000128E == 0;
  }
  if ( v25 )
  {
LABEL_29:
    v23 = (void (*)(void))*((_DWORD *)&unk_80408F0 + 2 * v22 + 1);
    if ( v23 )
      v23();
  }
  v26 = 0;
  if ( byte_20001360 == 1 )
    goto LABEL_40;
  v26 = 1;
  v28 = byte_20001360 == 2;
  if ( byte_20001360 != 2 )
  {
    v26 = 2;
    v28 = byte_20001360 == 3;
  }
  if ( v28 )
    goto LABEL_40;
  v26 = 3;
  v29 = byte_20001360 == 4;
  if ( byte_20001360 != 4 )
  {
    v26 = 4;
    v29 = byte_20001360 == 5;
  }
  if ( v29 )
    goto LABEL_40;
  v26 = 5;
  v30 = byte_20001360 == 6;
  if ( byte_20001360 != 6 )
  {
    v26 = 6;
    v30 = byte_20001360 == 7;
  }
  if ( !v30 )
  {
    v26 = 7;
    v30 = byte_20001360 == 0;
  }
  if ( v30 )
  {
LABEL_40:
    v27 = (void (*)(void))*((_DWORD *)&unk_8040928 + 2 * v26 + 1);
    if ( v27 )
      v27();
  }
  v31 = 0;
  if ( byte_200013B8 == 1 )
    goto LABEL_54;
  v31 = 1;
  v33 = byte_200013B8 == 3;
  if ( byte_200013B8 != 3 )
  {
    v31 = 2;
    v33 = byte_200013B8 == 2;
  }
  if ( v33 )
    goto LABEL_54;
  v31 = 3;
  v34 = byte_200013B8 == 4;
  if ( byte_200013B8 != 4 )
  {
    v31 = 4;
    v34 = byte_200013B8 == 5;
  }
  if ( !v34 )
  {
    v31 = 5;
    v34 = byte_200013B8 == 0;
  }
  if ( v34 )
  {
LABEL_54:
    v32 = (void (*)(void))*((_DWORD *)&unk_8040968 + 2 * v31 + 1);
    if ( v32 )
      v32();
  }
  result = 0;
  if ( byte_200013C7 == 1 )
    goto LABEL_65;
  result = 1;
  v36 = byte_200013C7 == 0;
  if ( byte_200013C7 )
  {
    result = 2;
    v36 = *(unsigned __int8 *)sub_80409A8 == (unsigned __int8)byte_200013C7;
  }
  if ( v36 )
    goto LABEL_65;
  result = 3;
  v37 = loc_80409B0 == (unsigned __int8)byte_200013C7;
  if ( loc_80409B0 != (unsigned __int8)byte_200013C7 )
  {
    result = 4;
    v37 = loc_80409B8 == (unsigned __int8)byte_200013C7;
  }
  if ( !v37 )
  {
    result = 5;
    v37 = loc_80409C0 == (unsigned __int8)byte_200013C7;
  }
  if ( v37 )
  {
LABEL_65:
    result = *((_DWORD *)&unk_8040998 + 2 * result + 1);
    if ( result )
      return ((int (*)(void))result)();
  }
  return result;
}

