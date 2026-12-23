// Function: sub_80306FE @ 0x080306FE
_BYTE *__fastcall sub_80306FE(_BYTE *result, char *a2)
{
  _BYTE *v2; // r2
  char v4; // t1

  v2 = result;
  if ( *result )
  {
    while ( *++v2 )
      ;
  }
  do
  {
    v4 = *a2++;
    *v2 = v4;
  }
  while ( *v2++ );
  return result;
}

