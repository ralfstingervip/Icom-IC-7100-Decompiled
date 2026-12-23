// Function: sub_803389C @ 0x0803389C
_DWORD *__fastcall sub_803389C(_DWORD *result, unsigned int a2, unsigned int a3, int a4)
{
  if ( a2 < 0xA )
    result[4] = (a4 << (3 * a2)) | result[4] & ~(7 << (3 * a2));
  else
    result[3] = (a4 << (3 * (a2 - 10))) | result[3] & ~(7 << (3 * (a2 - 10)));
  if ( a3 >= 7 )
  {
    if ( a3 >= 0xD )
      result[11] = (a2 << (5 * (a3 - 13))) | result[11] & ~(31 << (5 * (a3 - 13)));
    else
      result[12] = (a2 << (5 * (a3 - 7))) | result[12] & ~(31 << (5 * (a3 - 7)));
  }
  else
  {
    result[13] = (a2 << (5 * (a3 - 1))) | result[13] & ~(31 << (5 * (a3 - 1)));
  }
  return result;
}

