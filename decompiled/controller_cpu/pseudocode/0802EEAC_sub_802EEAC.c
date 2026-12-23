// Function: sub_802EEAC @ 0x0802EEAC
unsigned int __fastcall sub_802EEAC(unsigned int result, unsigned int a2, int a3)
{
  if ( result < 0xC8 )
  {
    if ( (unsigned __int16)(result + a3) >= 0xC8u )
      LOBYTE(a3) = -56 - result;
    result += (unsigned int)&byte_20000008[200 * (a2 >> 3)];
    a3 = (unsigned __int8)a3;
    if ( (_BYTE)a3 )
    {
      do
      {
        *(_BYTE *)result++ |= 1 << (a2 & 7);
        --a3;
      }
      while ( a3 );
    }
  }
  return result;
}

