// Function: sub_802EEEC @ 0x0802EEEC
unsigned int __fastcall sub_802EEEC(unsigned int result, unsigned int a2, __int16 a3, unsigned int a4, int a5)
{
  char v5; // r5
  unsigned __int8 i; // r7
  bool v7; // cf

  if ( a4 && result < 0xC8 )
  {
    if ( (unsigned __int16)(result + a3) >= 0xC8u )
      LOBYTE(a3) = -56 - result;
    v5 = 1 << (a2 & 7);
    result += (unsigned int)&byte_20000008[200 * (a2 >> 3)];
    LOBYTE(a2) = 0;
    for ( i = 0; ; i = 0 )
    {
      while ( i < a4 )
      {
        v7 = (unsigned __int8)a2 >= (unsigned int)(unsigned __int8)a3;
        LOBYTE(a2) = a2 + 1;
        if ( v7 )
          break;
        *(_BYTE *)result++ |= v5;
        ++i;
      }
      a2 = (unsigned __int8)(a5 + a2);
      if ( a2 >= (unsigned __int8)a3 )
        break;
      result += a5;
    }
  }
  return result;
}

