// Function: App_StartCode_08004130 @ 0x08004130
unsigned __int8 *__fastcall App_StartCode_08004130(unsigned __int8 *result, unsigned int a2, signed int a3, int a4)
{
  _BYTE *v4; // r5
  int v5; // r4
  signed int v6; // r9
  unsigned __int16 v7; // lr
  unsigned int v8; // r6
  bool v9; // cc
  bool v10; // cf
  int v11; // r3
  signed int v12; // r9
  unsigned __int16 v13; // lr
  unsigned int v14; // r6
  bool v15; // cc
  bool v16; // cf
  int v17; // r3
  signed int v18; // r9
  unsigned __int16 v19; // lr
  unsigned int v20; // r6
  bool v21; // cc
  bool v22; // cf

  v5 = *result;
  if ( a4 )
  {
    if ( a4 == 1 )
    {
      v11 = 0;
      if ( *result )
      {
        do
        {
          v12 = (unsigned __int8)(a3 + result[1]);
          v13 = v11;
          v14 = a3;
          v15 = a3 < v12;
          if ( a3 < v12 )
          {
            v4 = (char *)&unk_20000008 + 200 * a3 + a2;
            v15 = a3 < v12;
          }
          if ( v15 )
          {
            do
            {
              v16 = v14 >= 0x10;
              if ( v14 < 0x10 )
                v16 = a2 >= 0xC8;
              if ( !v16 )
                *v4 ^= *(_BYTE *)(v13 + *((_DWORD *)result + 1));
              v13 += v5;
              ++v14;
              v4 += 200;
            }
            while ( (int)v14 < v12 );
          }
          ++v11;
          ++a2;
        }
        while ( v11 < v5 );
      }
    }
    else
    {
      v17 = 0;
      if ( *result )
      {
        do
        {
          v18 = (unsigned __int8)(a3 + result[1]);
          v19 = v17;
          v20 = a3;
          v21 = a3 < v18;
          if ( a3 < v18 )
          {
            v4 = (char *)&unk_20000008 + 200 * a3 + a2;
            v21 = a3 < v18;
          }
          if ( v21 )
          {
            do
            {
              v22 = v20 >= 0x10;
              if ( v20 < 0x10 )
                v22 = a2 >= 0xC8;
              if ( !v22 )
                *v4 &= *(_BYTE *)(v19 + *((_DWORD *)result + 1));
              v19 += v5;
              ++v20;
              v4 += 200;
            }
            while ( (int)v20 < v18 );
          }
          ++v17;
          ++a2;
        }
        while ( v17 < v5 );
      }
    }
  }
  else if ( *result )
  {
    do
    {
      v6 = (unsigned __int8)(a3 + result[1]);
      v7 = a4;
      v8 = a3;
      v9 = a3 < v6;
      if ( a3 < v6 )
      {
        v4 = (char *)&unk_20000008 + 200 * a3 + a2;
        v9 = a3 < v6;
      }
      if ( v9 )
      {
        do
        {
          v10 = v8 >= 0x10;
          if ( v8 < 0x10 )
            v10 = a2 >= 0xC8;
          if ( !v10 )
            *v4 |= *(_BYTE *)(v7 + *((_DWORD *)result + 1));
          v7 += v5;
          ++v8;
          v4 += 200;
        }
        while ( (int)v8 < v6 );
      }
      ++a4;
      ++a2;
    }
    while ( a4 < v5 );
  }
  return result;
}

