// Function: sub_803005E @ 0x0803005E
unsigned int __fastcall sub_803005E(unsigned int result, unsigned int a2, __int16 a3, __int16 a4)
{
  unsigned int v4; // r4
  int v5; // r5
  int v6; // r6
  unsigned __int8 v7; // r1
  char v8; // r3
  _BYTE *v9; // r5
  int v10; // r6

  v4 = a2 >> 3;
  v5 = a2 & 7;
  if ( (unsigned __int16)(a4 + a2) >= 0x81u )
    LOBYTE(a4) = 0x80 - a2;
  if ( (unsigned __int16)((unsigned __int8)a4 + (_WORD)v5) < 9u )
    v6 = (unsigned __int8)a4;
  else
    v6 = (unsigned __int8)(8 - v5);
  v7 = a4 - v6;
  if ( result < 0xC8 )
  {
    if ( (unsigned __int16)(result + a3) >= 0xC8u )
      LOBYTE(a3) = -56 - result;
    while ( v4 < 0x10 && v6 )
    {
      v8 = ~byte_80300E4[8 * v5 - 1 + v6];
      if ( (_BYTE)a3 )
      {
        v9 = &byte_20000008[200 * v4 + result];
        v10 = (unsigned __int8)a3;
        do
        {
          *v9++ &= v8;
          --v10;
        }
        while ( v10 );
      }
      if ( v7 < 9u )
        v6 = v7;
      else
        v6 = 8;
      v7 -= v6;
      v4 = (unsigned __int8)(v4 + 1);
      v5 = 0;
    }
  }
  return result;
}

