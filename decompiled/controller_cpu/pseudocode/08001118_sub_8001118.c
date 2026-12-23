// Function: sub_8001118 @ 0x08001118
int __fastcall sub_8001118(unsigned __int8 *a1, unsigned __int8 *a2, int a3)
{
  int v3; // r3
  int v4; // r4
  int v5; // t1
  int v6; // t1

  v3 = 0;
  while ( a3 )
  {
    v5 = *a1++;
    v4 = v5;
    v6 = *a2++;
    if ( v4 != v6 )
      return 1;
    --a3;
  }
  return v3;
}

