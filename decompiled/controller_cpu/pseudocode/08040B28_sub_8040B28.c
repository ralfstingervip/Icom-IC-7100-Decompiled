// Function: sub_8040B28 @ 0x08040B28
int __fastcall sub_8040B28(unsigned __int8 *a1, unsigned __int8 *a2, int a3)
{
  int i; // r3
  int v4; // r4
  int v5; // t1
  int v6; // t1

  for ( i = 0; i < a3; ++i )
  {
    v5 = *a1++;
    v4 = v5;
    v6 = *a2++;
    if ( v4 != v6 )
      return i;
  }
  if ( a3 == i )
    ++i;
  return i;
}

