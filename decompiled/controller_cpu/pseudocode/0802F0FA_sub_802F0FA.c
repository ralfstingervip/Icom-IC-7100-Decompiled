// Function: sub_802F0FA @ 0x0802F0FA
unsigned int __fastcall sub_802F0FA(unsigned int result, unsigned int a2, int a3)
{
  unsigned int v3; // r3
  unsigned int v4; // r3
  int v5; // r5
  int v6; // r6

  if ( result < 0xC8 && a2 < 0x80 && a3 )
  {
    if ( (unsigned __int16)(a2 + a3) >= 0x80u )
      a3 = (unsigned __int8)(0x80 - a2);
    v3 = a2 >> 3;
    if ( a2 >> 3 < 0x10 )
    {
      result += (unsigned int)&byte_20000008[200 * v3];
      v4 = 16 - v3;
      do
      {
        if ( a3 < 8 )
          v5 = (unsigned __int8)a3;
        else
          v5 = 8;
        v6 = a2 & 7;
        LOBYTE(a2) = 0;
        *(_BYTE *)result |= byte_802F174[v5] << v6;
        if ( 8 - v6 >= v5 )
          LOWORD(a3) = a3 - v5;
        else
          LOWORD(a3) = a3 + v6 - 8;
        a3 = (__int16)a3;
        if ( (__int16)a3 < 1 )
          break;
        result += 200;
        --v4;
      }
      while ( v4 );
    }
  }
  return result;
}

