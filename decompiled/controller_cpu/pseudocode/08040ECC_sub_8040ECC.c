// Function: sub_8040ECC @ 0x08040ECC
int __fastcall sub_8040ECC(unsigned __int8 *a1, unsigned __int8 *a2, int a3)
{
  unsigned int v3; // r3
  unsigned int v4; // r12

  while ( 1 )
  {
    if ( !a3 )
      return 0;
    v3 = *a2;
    v4 = *a1;
    if ( v4 != v3 )
      break;
    if ( !*a1++ )
      return 0;
    ++a2;
    --a3;
  }
  if ( v4 >= v3 )
    return 1;
  else
    return -1;
}

