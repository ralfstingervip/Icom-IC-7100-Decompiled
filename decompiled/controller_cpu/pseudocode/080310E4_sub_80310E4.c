// Function: sub_80310E4 @ 0x080310E4
unsigned int __fastcall sub_80310E4(unsigned __int8 *a1, unsigned __int8 *a2, unsigned int a3)
{
  unsigned int v3; // r12
  unsigned int result; // r0
  bool v6; // cf
  bool v7; // zf
  int v8; // r0
  int v9; // t1
  unsigned int v10; // t1
  bool v11; // zf
  unsigned int v12; // t1
  unsigned int v13; // t1
  unsigned int v14; // r2
  unsigned int v15; // r0
  unsigned int v16; // r12
  bool v17; // cc
  bool v18; // zf
  int v19; // r0
  int v20; // t1
  int v21; // t1

  result = 0;
  while ( ((unsigned __int8)a1 & 3) != 0 )
  {
    v6 = a3-- != 0;
    v7 = a3 == 0;
    if ( v6 )
    {
      v9 = *a1++;
      v8 = v9;
      v10 = *a2++;
      v3 = v10;
      result = v8 - v10;
      v7 = result == 0;
    }
    if ( !v7 )
      return result;
  }
  do
  {
    v6 = a3 >= 4;
    a3 -= 4;
    v11 = a3 == 0;
    if ( v6 )
    {
      v12 = *(_DWORD *)a1;
      a1 += 4;
      result = v12;
      v13 = *(_DWORD *)a2;
      a2 += 4;
      v3 = v13;
      v11 = result == v13;
    }
  }
  while ( v11 );
  v6 = __CFADD__(a3, 4);
  v14 = a3 + 4;
  if ( v6 )
  {
    do
    {
      v6 = v14-- != 0;
      v18 = v14 == 0;
      if ( v6 )
      {
        v20 = *a1++;
        v19 = v20;
        v21 = *a2++;
        result = v19 - v21;
        v18 = result == 0;
      }
    }
    while ( v18 );
    if ( v14 == -1 )
      return 0;
  }
  else
  {
    v15 = bswap32(result);
    v16 = bswap32(v3);
    v6 = v15 >= v16;
    result = v15 - v16;
    v17 = result != 0 && v6;
    if ( !v6 )
      result = -1;
    if ( v17 )
      return 1;
  }
  return result;
}

