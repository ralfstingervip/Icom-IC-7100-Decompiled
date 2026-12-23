// Function: sub_803AF92 @ 0x0803AF92
unsigned int __fastcall sub_803AF92(unsigned int result, unsigned __int8 *a2, int a3, int a4)
{
  bool v7; // zf
  int v8; // r0
  char v9; // r0
  char *v10; // r11
  char v11; // r8
  char v12; // r0
  unsigned int v13; // r5
  int v14; // r7
  unsigned int v15; // r0
  unsigned int v16; // r9
  char v17; // r0
  unsigned int v18; // r5
  int v19; // r7
  unsigned int v20; // r0
  unsigned int v21; // r9
  char v22; // r0
  void *v23; // r0
  void *v24; // r0
  unsigned int v25; // r6
  unsigned int v26; // r5
  int v27; // r7
  unsigned int v28; // r0
  unsigned int v29; // r9
  char v30; // r0
  unsigned __int8 v31; // [sp+0h] [bp-38h]
  unsigned __int8 v32; // [sp+0h] [bp-38h]
  unsigned __int8 v33; // [sp+1h] [bp-37h]
  unsigned __int8 v34; // [sp+2h] [bp-36h]
  unsigned __int8 v35; // [sp+3h] [bp-35h]
  unsigned __int8 v36; // [sp+4h] [bp-34h]
  unsigned __int8 v37; // [sp+5h] [bp-33h]
  char v38; // [sp+6h] [bp-32h]
  char v39; // [sp+7h] [bp-31h]
  unsigned __int8 v40; // [sp+8h] [bp-30h]
  unsigned __int8 *v41; // [sp+10h] [bp-28h]

  v41 = (unsigned __int8 *)result;
  v7 = result == 0;
  if ( result )
    v7 = a2 == 0;
  if ( !v7 )
    v7 = a4 == 0;
  if ( !v7 )
  {
    v8 = *a2;
    if ( v8 == 1 )
    {
      v10 = &byte_8049FD0;
      v11 = 2;
      v39 = 48;
      v38 = 101;
      v31 = 98;
      v37 = -105;
      v36 = 82;
      v35 = 0;
      v34 = -121;
      v9 = 0;
    }
    else
    {
      if ( v8 == 2 )
      {
        v10 = &byte_8049DB4;
        v11 = 2;
        v39 = 47;
        v38 = 97;
        v31 = 77;
        v37 = 127;
        v36 = 62;
        v35 = 17;
        v12 = 112;
      }
      else
      {
        v10 = &byte_804A330;
        v11 = 3;
        v39 = 65;
        v38 = -120;
        v31 = 71;
        v37 = -114;
        v36 = 49;
        v35 = 17;
        v12 = 120;
      }
      v34 = v12;
      v9 = 17;
    }
    v33 = v9;
    v13 = *v41;
    v40 = v41[1];
    v14 = 3;
    do
    {
      v15 = sub_802E240(**((unsigned __int8 **)a2 + 1));
      v16 = v15;
      if ( v15 == 255 )
      {
        v17 = *v10;
      }
      else
      {
        sub_8004596((int)&v10[8 * v15], v13, v40, a3);
        v17 = v10[8 * v16];
      }
      v13 = (unsigned __int8)(v13 + v17 + v11);
      ++*((_DWORD *)a2 + 1);
      --v14;
    }
    while ( v14 );
    if ( a4 != 1 && (a4 & 0x80) != 0 )
      sub_8004596((int)(v10 + 80), (unsigned __int8)(v39 + *v41), v40, a3);
    v18 = v31;
    v32 = v41[1];
    v19 = 3;
    do
    {
      v20 = sub_802E240(**((unsigned __int8 **)a2 + 1));
      v21 = v20;
      if ( v20 == 255 )
      {
        v22 = *v10;
      }
      else
      {
        sub_8004596((int)&v10[8 * v20], v18, v32, a3);
        v22 = v10[8 * v21];
      }
      v18 = (unsigned __int8)(v18 + v22 + v11);
      ++*((_DWORD *)a2 + 1);
      --v19;
    }
    while ( v19 );
    if ( a4 == 1 )
      goto LABEL_29;
    if ( (a4 & 0x100) != 0 )
      sub_8004596((int)(v10 + 80), (unsigned __int8)(v38 + *v41), v32, a3);
    if ( a4 != 16 )
    {
LABEL_29:
      if ( (a4 & 0x20) != 0 )
      {
        v23 = &unk_804BCB4;
        if ( v10 == &byte_8049FD0 )
          v23 = &unk_804BCBC;
        sub_8004596((int)v23, v36, v35, a3);
      }
      if ( (a4 & 0x40) != 0 )
      {
        v24 = &unk_804BCB4;
        if ( v10 == &byte_8049FD0 )
          v24 = &unk_804BCBC;
        sub_8004596((int)v24, v34, v33, a3);
      }
    }
    v25 = v37;
    v26 = v41[1];
    v27 = 2;
    do
    {
      v28 = sub_802E240(**((unsigned __int8 **)a2 + 1));
      v29 = v28;
      if ( v28 == 255 )
      {
        v30 = *v10;
      }
      else
      {
        sub_8004596((int)&v10[8 * v28], v25, v26, a3);
        v30 = v10[8 * v29];
      }
      v25 = (unsigned __int8)(v25 + v30 + v11);
      ++*((_DWORD *)a2 + 1);
      --v27;
    }
    while ( v27 );
    if ( !*a2 )
    {
      v10 = &byte_8049FD0;
      v25 = (unsigned __int8)(v25 - 1);
      LOBYTE(v26) = v41[1] + 9;
    }
    result = sub_802E240(**((unsigned __int8 **)a2 + 1));
    if ( result != 255 )
      return (unsigned int)sub_8004596((int)&v10[8 * result], v25, (unsigned __int8)v26, a3);
  }
  return result;
}

