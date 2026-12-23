// Function: sub_80045D4 @ 0x080045D4
unsigned int __fastcall sub_80045D4(
        unsigned __int8 *a1,
        unsigned int a2,
        unsigned int a3,
        unsigned int a4,
        unsigned __int8 a5,
        unsigned __int8 a6,
        char a7,
        char a8)
{
  unsigned int result; // r0
  signed int v9; // r2
  unsigned int v10; // r3
  int v11; // r3
  unsigned int v12; // r7
  _BYTE *v13; // r10
  char *v14; // r9
  char *v15; // r8
  bool v16; // cc
  unsigned __int16 v17; // r6
  signed int v18; // r7
  signed int v19; // r12
  _BYTE *v20; // lr
  unsigned int v21; // r0
  bool v22; // zf
  signed int v23; // r6
  unsigned __int8 v24; // r0
  _BYTE *v25; // r6
  int v26; // r7
  int v27; // lr
  int j; // r12
  char v29; // lr
  int v30; // r0
  bool v31; // zf
  char v32; // r12
  char v33; // r0
  char v34; // r0
  char v35; // r0
  char v36; // r12
  char v37; // r0
  bool v38; // cf
  char v39; // r0
  char v40; // r12
  char v41; // r0
  unsigned int v42; // [sp+0h] [bp-68h]
  unsigned __int16 i; // [sp+10h] [bp-58h]
  char v44; // [sp+14h] [bp-54h]
  unsigned int v45; // [sp+18h] [bp-50h]
  int v46; // [sp+1Ch] [bp-4Ch]
  int v47; // [sp+20h] [bp-48h] BYREF
  int v48; // [sp+24h] [bp-44h]
  int v49; // [sp+28h] [bp-40h]
  int v50; // [sp+2Ch] [bp-3Ch]
  int v51; // [sp+30h] [bp-38h] BYREF
  int v52; // [sp+34h] [bp-34h]
  int v53; // [sp+38h] [bp-30h]
  int v54; // [sp+3Ch] [bp-2Ch]
  unsigned __int8 *v55; // [sp+40h] [bp-28h]

  v55 = a1;
  result = a4;
  if ( *((_DWORD *)v55 + 1) )
  {
    v44 = a3 & 7;
    v9 = a3 >> 3;
    v10 = *v55;
    if ( result >= v10 )
      LOWORD(result) = 0;
    if ( a5 >= v10 )
      a5 = 0;
    if ( a6 >= 0x10u )
      a6 = 15;
    if ( !a5 )
      a5 = -1;
    v46 = (unsigned __int8)(v10 - result);
    v11 = 0;
    for ( i = result; ; ++i )
    {
      result = v46;
      v16 = v11 < v46;
      if ( v11 < v46 )
      {
        result = a5;
        v16 = v11 < a5;
      }
      if ( !v16 )
        break;
      v47 = 0;
      v48 = 0;
      v49 = 0;
      v50 = 0;
      v17 = i;
      v18 = (unsigned __int8)(v9 + v55[1]);
      v19 = v9;
      if ( v9 < v18 )
      {
        v20 = (char *)&v47 + v9;
        do
        {
          v21 = *(unsigned __int8 *)(v17 + *((_DWORD *)v55 + 1));
          *v20 = v21;
          v22 = a6 == 0;
          if ( a6 )
          {
            *v20 = v21 >> a6;
            v22 = v19 == v9;
          }
          if ( !v22 )
            *(v20 - 1) |= (_BYTE)v21 << (8 - a6);
          v17 += *v55;
          ++v19;
          ++v20;
        }
        while ( v19 < v18 );
      }
      v23 = (unsigned __int8)(v55[1] + v9 + 1);
      if ( a7 == 2 )
      {
        v24 = 0;
        v51 = 0;
        v52 = 0;
        v53 = 0;
        v54 = 0;
        if ( (unsigned int)v9 < 0x10 )
        {
          v25 = (char *)&v51 + v9;
          v26 = 16 - v9;
          do
          {
            v27 = *((unsigned __int8 *)&v47 + v9 + ((int)v24 >> 1));
            if ( (v24 & 1) != 0 )
              v27 = (unsigned int)v27 >> 4;
            for ( j = 0; j < 8; ++j )
              *v25 |= ((v27 >> (j / 2)) & 1) << j;
            ++v24;
            ++v25;
            --v26;
          }
          while ( v26 );
        }
        v47 = v51;
        v48 = v52;
        v49 = v53;
        v50 = v54;
        v23 = (unsigned __int8)(v9 + 2 * v55[1] + 1);
      }
      if ( (unsigned int)v23 >= 0x10 )
        v23 = 15;
      v12 = v9;
      v29 = 0;
      if ( v23 >= v9 )
      {
        v15 = (char *)&v47 + v9;
        v14 = &byte_20000008[200 * v9 + a2];
        v13 = &byte_20000008[200 * v9];
        v42 = v11 + a2;
        v45 = v11 + a2;
        do
        {
          if ( v44 )
          {
            v30 = (unsigned __int8)*v15;
            *v15 = v29 | (v30 << v44);
            v29 = v30 >> (8 - v44);
          }
          v31 = a7 == 1;
          if ( a7 != 1 )
            v31 = a7 == 2;
          if ( v31 )
          {
            if ( v12 < 0x10 )
            {
              if ( v45 < 0xC8 )
              {
                v32 = v13[v42];
                v33 = *v15;
                if ( a8 )
                  v34 = v33 ^ v32;
                else
                  v34 = v33 | v32;
                v13[v42] = v34;
              }
              if ( v45 + 1 < 0xC8 )
              {
                v35 = v13[v42 + 1];
                v36 = *v15;
                if ( a8 )
                  v37 = v36 ^ v35;
                else
                  v37 = v36 | v35;
                v13[v42 + 1] = v37;
              }
            }
          }
          else
          {
            v38 = v12 >= 0x10;
            if ( v12 < 0x10 )
              v38 = a2 >= 0xC8;
            if ( !v38 )
            {
              v39 = *v15;
              v40 = *v14;
              if ( a8 )
                v41 = v39 ^ v40;
              else
                v41 = v39 | v40;
              *v14 = v41;
            }
          }
          v12 = (unsigned __int8)(v12 + 1);
          v13 += 200;
          v14 += 200;
          ++v15;
        }
        while ( v23 >= (int)v12 );
      }
      ++v11;
      ++a2;
    }
  }
  return result;
}

