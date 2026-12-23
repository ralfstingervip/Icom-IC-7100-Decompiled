// Function: sub_803002E @ 0x0803002E
_BYTE *__fastcall sub_803002E(_BYTE *result, int a2)
{
  for ( ; a2; a2 = (unsigned __int8)(a2 - 1) )
  {
    if ( *result == 48 )
      *result = 15;
    ++result;
  }
  return result;
}

