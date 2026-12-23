// Function: sub_802FBE8 @ 0x0802FBE8
unsigned int __fastcall sub_802FBE8(unsigned int result, unsigned int a2, __int16 a3, __int16 a4, int a5)
{
  unsigned int v5; // r5
  int v6; // r6
  int v7; // r7
  unsigned __int8 v8; // r1
  _BYTE *v9; // r3
  _BYTE *v10; // r6
  int v11; // r7
  _BYTE *v12; // r6
  int v13; // r7

  v5 = a2 >> 3;
  v6 = a2 & 7;
  if ( (unsigned __int16)(a4 + a2) >= 0x81u )
    LOBYTE(a4) = 0x80 - a2;
  if ( (unsigned __int16)((unsigned __int8)a4 + (_WORD)v6) < 9u )
    v7 = (unsigned __int8)a4;
  else
    v7 = (unsigned __int8)(8 - v6);
  v8 = a4 - v7;
  if ( result < 0xC8 )
  {
    if ( (unsigned __int16)(result + a3) >= 0xC8u )
      LOBYTE(a3) = -56 - result;
    while ( v5 < 0x10 && v7 )
    {
      v9 = (char *)&unk_80300E4 + 8 * v6 + v7 - 1;
      if ( a5 )
      {
        if ( (_BYTE)a3 )
        {
          v12 = &byte_20000008[200 * v5 + result];
          v13 = (unsigned __int8)a3;
          do
          {
            *v12++ ^= *v9;
            --v13;
          }
          while ( v13 );
        }
      }
      else if ( (_BYTE)a3 )
      {
        v10 = &byte_20000008[200 * v5 + result];
        v11 = (unsigned __int8)a3;
        do
        {
          *v10++ |= *v9;
          --v11;
        }
        while ( v11 );
      }
      if ( v8 < 9u )
        v7 = v8;
      else
        v7 = 8;
      v8 -= v7;
      v5 = (unsigned __int8)(v5 + 1);
      v6 = 0;
    }
  }
  return result;
}

