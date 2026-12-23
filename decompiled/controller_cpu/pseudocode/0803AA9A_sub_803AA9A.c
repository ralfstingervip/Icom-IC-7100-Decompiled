// Function: sub_803AA9A @ 0x0803AA9A
unsigned __int8 *__fastcall sub_803AA9A(unsigned __int8 *a1, int a2, unsigned __int8 *a3, int *a4, char a5, char a6)
{
  char v7; // r7
  bool v10; // zf
  int v11; // r0
  bool v12; // zf
  char v13; // r0

  v7 = a2;
  v10 = a1 == 0;
  if ( a1 )
    v10 = a2 == 0;
  if ( v10 )
    return (unsigned __int8 *)a4;
  sub_803A48C(a1, a2, (int)a3, (int)a4);
  if ( !a3 )
  {
    if ( a4 )
    {
      *a1 += a5;
      a1[1] += a6;
      return sub_803A74A(a1, a4, (v7 & 1) != 0, (int)a4);
    }
    return (unsigned __int8 *)a4;
  }
  v11 = *a3;
  v12 = v11 == 3;
  if ( v11 != 3 )
    v12 = v11 == 7;
  if ( v12 )
    v13 = 6;
  else
    v13 = 5;
  a1[1] = (unsigned __int8)(10 * a1[3] / 2 + 5) / 10 + a1[1] - v13;
  return (unsigned __int8 *)sub_803A5D4(a1, a3, (v7 & 1) != 0);
}

