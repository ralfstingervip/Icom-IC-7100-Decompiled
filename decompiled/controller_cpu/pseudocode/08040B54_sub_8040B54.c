// Function: sub_8040B54 @ 0x08040B54
int __fastcall sub_8040B54(int a1, unsigned int a2, int a3)
{
  int result; // r0
  unsigned int v4; // r3
  bool v5; // cf
  int v6; // r1
  int v7; // r1
  unsigned int v8; // r1

  result = a1 + a2;
  v4 = result & 3;
  if ( (result & 3) != 0 )
  {
    v5 = a2 >= v4;
    a2 -= v4;
    if ( !v5 )
    {
      v8 = a2 + v4;
      if ( v8 )
        *(_BYTE *)--result = a3;
      if ( __CFSHL__(v8, 31) )
        *(_BYTE *)--result = a3;
      return result;
    }
    if ( (result & 1) != 0 )
      *(_BYTE *)--result = a3;
    if ( __CFSHL__(v4, 31) )
    {
      *(_WORD *)(result - 2) = a3;
      result -= 2;
    }
  }
  do
  {
    v5 = a2 >= 0x10;
    a2 -= 16;
    if ( v5 )
    {
      *(_DWORD *)(result - 16) = a3;
      *(_DWORD *)(result - 12) = a3;
      *(_DWORD *)(result - 8) = a3;
      *(_DWORD *)(result - 4) = a3;
      result -= 16;
    }
  }
  while ( a2 != 0 && v5 );
  v5 = __CFSHL__(a2, 29);
  v6 = a2 << 29;
  if ( v5 )
  {
    *(_DWORD *)(result - 8) = a3;
    *(_DWORD *)(result - 4) = a3;
    result -= 8;
  }
  if ( v6 < 0 )
  {
    *(_DWORD *)(result - 4) = a3;
    result -= 4;
  }
  v5 = __CFSHL__(v6, 2);
  v7 = 4 * v6;
  if ( v5 )
  {
    *(_WORD *)(result - 2) = a3;
    result -= 2;
  }
  if ( v7 < 0 )
    *(_BYTE *)--result = a3;
  return result;
}

