// Function: sub_8030614 @ 0x08030614
_DWORD *__fastcall sub_8030614(_DWORD *result, unsigned int a2, int a3)
{
  bool v3; // cf
  int v4; // r1

  do
  {
    v3 = a2 >= 0x10;
    a2 -= 16;
    if ( v3 )
    {
      *result = a3;
      result[1] = a3;
      result[2] = a3;
      result[3] = a3;
      result += 4;
    }
  }
  while ( a2 != 0 && v3 );
  if ( __CFSHL__(a2, 29) )
  {
    *result = a3;
    result[1] = a3;
    result += 2;
  }
  if ( (a2 & 4) != 0 )
    *result++ = a3;
  v3 = __CFSHL__(a2, 31);
  v4 = a2 << 31;
  if ( v3 )
  {
    *(_WORD *)result = a3;
    result = (_DWORD *)((char *)result + 2);
  }
  if ( v4 < 0 )
  {
    *(_BYTE *)result = a3;
    return (_DWORD *)((char *)result + 1);
  }
  return result;
}

