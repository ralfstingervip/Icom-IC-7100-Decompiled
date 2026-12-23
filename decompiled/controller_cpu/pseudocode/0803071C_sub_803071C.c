// Function: sub_803071C @ 0x0803071C
unsigned __int8 *__fastcall sub_803071C(unsigned __int8 *a1)
{
  unsigned __int8 *v1; // r3
  int i; // r2
  int v4; // t1
  int j; // r1
  int v6; // t1
  int v7; // t1

  v1 = a1 + 1;
  if ( (_DWORD)a1 << 30 )
  {
    while ( *a1++ )
    {
      if ( !((_DWORD)a1 << 30) )
        goto LABEL_4;
    }
  }
  else
  {
LABEL_4:
    for ( i = *(_DWORD *)a1; ((i - 16843009) & ~i & 0x80808080) == 0; i = v4 )
    {
      v4 = *((_DWORD *)a1 + 1);
      a1 += 4;
    }
    v6 = *a1++;
    for ( j = v6; j; j = v7 )
      v7 = *a1++;
  }
  return (unsigned __int8 *)(a1 - v1);
}

