// Function: sub_8030046 @ 0x08030046
_BYTE *__fastcall sub_8030046(_BYTE *result, int a2)
{
  for ( ; a2; a2 = (unsigned __int8)(a2 - 1) )
  {
    if ( *result == 48 )
      *result = 15;
    ++result;
  }
  return result;
}

