// Function: sub_8030754 @ 0x08030754
unsigned int __fastcall sub_8030754(unsigned int a1, _WORD *a2, unsigned __int16 *a3, int a4, int a5, int a6)
{
  int v6; // r6
  signed int v8; // r3
  unsigned int v9; // r1
  int v10; // r4
  int i; // r2
  int v12; // r0
  unsigned int v13; // r0

  v6 = a4;
  while ( a1 >= (unsigned __int16)*a2 )
  {
    ++a2;
    ++a3;
    if ( !--v6 )
      goto LABEL_6;
  }
  if ( !v6 )
  {
LABEL_6:
    --a2;
    --a3;
    if ( a6 )
      return *a3;
  }
  if ( v6 == a4 )
  {
    if ( a5 )
      return *a3;
    ++a2;
    ++a3;
  }
  v8 = (unsigned __int16)*(a2 - 1);
  v9 = (unsigned __int16)(*a2 - v8);
  v10 = *(a3 - 1);
  for ( i = *a3 - v10; (int)a1 < v8; v10 -= i )
    v8 -= v9;
  v12 = (unsigned __int16)(a1 - v8);
  if ( i < 0 )
    v13 = v10 - v12 * (unsigned int)(unsigned __int16)-(__int16)i / v9;
  else
    v13 = v12 * (unsigned int)(unsigned __int16)i / v9 + v10;
  return __usat(0x10u, v13);
}

