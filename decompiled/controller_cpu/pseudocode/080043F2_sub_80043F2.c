// Function: sub_80043F2 @ 0x080043F2
_BYTE *__fastcall sub_80043F2(_BYTE *result, unsigned int a2, int a3, int a4, unsigned __int8 a5)
{
  _BYTE *v5; // r5
  char v6; // r10
  int v7; // r7
  int v8; // r8
  char v10; // r9
  unsigned __int16 v11; // r0
  int v12; // r1
  int v13; // r2
  _BYTE *v14; // r3
  bool v15; // cc
  int v16; // r1
  signed int v17; // r2
  unsigned int v18; // r12
  _BYTE *v19; // lr
  _BYTE *v20; // r6
  int v21; // r0
  int v22; // r3
  bool v23; // cf
  _BYTE *v24; // lr
  _BYTE *v25; // r6
  int v26; // r0
  int v27; // r3
  bool v28; // cf
  int v29; // r1
  _BYTE *v30; // lr
  _BYTE *v31; // r6
  int v32; // r0
  int v33; // r3
  bool v34; // cf
  signed int v35; // [sp+0h] [bp-40h]
  unsigned __int8 v36; // [sp+4h] [bp-3Ch]
  _BYTE v37[16]; // [sp+8h] [bp-38h] BYREF
  int v38; // [sp+18h] [bp-28h]
  int v39; // [sp+1Ch] [bp-24h]

  v38 = a3;
  v39 = a4;
  v5 = result;
  v6 = a4;
  v7 = (unsigned __int8)*result;
  v8 = 0;
  if ( *result )
  {
    v10 = 8 - a4;
    v36 = 255 >> (8 - a4);
    v35 = (unsigned __int8)v38;
    do
    {
      if ( a5 == 2 )
        sub_803060C(v37, 16, 255);
      else
        memset(v37, 0, sizeof(v37));
      v11 = v8;
      v12 = (unsigned __int8)(v38 + v5[1]);
      v13 = v35;
      v14 = (_BYTE *)(unsigned __int8)v38;
      v15 = (unsigned __int8)v38 < v12;
      if ( (unsigned __int8)v38 < v12 )
      {
        v14 = &v37[v35];
        v15 = v35 < v12;
      }
      if ( v15 )
      {
        do
        {
          *v14++ = *(_BYTE *)(v11 + *((_DWORD *)v5 + 1));
          v11 += v7;
          ++v13;
        }
        while ( v13 < v12 );
      }
      v16 = 0;
      v17 = (unsigned __int8)(v5[1] + v38 + 1);
      if ( (unsigned int)v17 >= 0x10 )
        v17 = 15;
      v18 = v35;
      result = (_BYTE *)a5;
      if ( a5 )
      {
        if ( a5 == 1 )
        {
          if ( v17 >= v35 )
          {
            v24 = &v37[v35];
            v25 = &byte_20000008[200 * v35 + a2];
            do
            {
              v26 = (unsigned __int8)*v24;
              v27 = (v26 << v6) | v16;
              *v24 = v27;
              v16 = v26 >> v10;
              v28 = v18 >= 0x10;
              if ( v18 < 0x10 )
                v28 = a2 >= 0xC8;
              if ( !v28 )
                *v25 ^= v27;
              result = (_BYTE *)(v18 + 1);
              v18 = (unsigned __int8)(v18 + 1);
              v25 += 200;
              ++v24;
            }
            while ( v17 >= (int)v18 );
          }
        }
        else
        {
          v29 = v36;
          if ( v17 >= v35 )
          {
            v30 = &v37[v35];
            v31 = &byte_20000008[200 * v35 + a2];
            do
            {
              v32 = (unsigned __int8)*v30;
              v33 = (v32 << v6) | v29;
              *v30 = v33;
              v29 = v32 >> v10;
              v34 = v18 >= 0x10;
              if ( v18 < 0x10 )
                v34 = a2 >= 0xC8;
              if ( !v34 )
                *v31 &= v33;
              result = (_BYTE *)(v18 + 1);
              v18 = (unsigned __int8)(v18 + 1);
              v31 += 200;
              ++v30;
            }
            while ( v17 >= (int)v18 );
          }
        }
      }
      else if ( v17 >= v35 )
      {
        v19 = &v37[v35];
        v20 = &byte_20000008[200 * v35 + a2];
        do
        {
          v21 = (unsigned __int8)*v19;
          v22 = (v21 << v6) | v16;
          *v19 = v22;
          v16 = v21 >> v10;
          v23 = v18 >= 0x10;
          if ( v18 < 0x10 )
            v23 = a2 >= 0xC8;
          if ( !v23 )
            *v20 |= v22;
          result = (_BYTE *)(v18 + 1);
          v18 = (unsigned __int8)(v18 + 1);
          v20 += 200;
          ++v19;
        }
        while ( v17 >= (int)v18 );
      }
      ++v8;
      ++a2;
    }
    while ( v8 < v7 );
  }
  return result;
}

