// Function: sub_8040F64 @ 0x08040F64
unsigned int __fastcall sub_8040F64(unsigned __int8 *a1, unsigned int a2)
{
  unsigned int i; // r2

  for ( i = 0; i < a2; ++i )
  {
    if ( !*a1++ )
      break;
  }
  return i;
}

