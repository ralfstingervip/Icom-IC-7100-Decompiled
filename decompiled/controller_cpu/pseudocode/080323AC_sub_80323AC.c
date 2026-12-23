// Function: sub_80323AC @ 0x080323AC
__int16 *__fastcall sub_80323AC(int a1, int a2, int a3, int a4)
{
  __int16 *result; // r0
  int v5; // r2
  int v6; // r3
  int v7; // r3
  int v8; // r2
  unsigned int v9; // r3
  char v10; // r1
  bool v11; // cc
  int v12; // [sp+0h] [bp-8h]

  result = &word_20001F10;
  if ( (unsigned __int8)word_20001F12 >= 5u )
  {
    HIWORD(v12) = HIWORD(a4);
    LOBYTE(word_20001F12) = 0;
    if ( byte_200017B7 < 0 )
      v5 = 750;
    else
      v5 = 188;
    BYTE1(v12) = byte_20001E3B;
    LOBYTE(v12) = byte_20001E3C;
    v6 = (unsigned __int16)word_20001F22;
    word_20001F22 = v12;
    v7 = (unsigned __int16)v12 - v6;
    if ( (v7 & 0x8000u) != 0 )
      v7 = -v7;
    word_20001F24 = word_20001F24
                  + ((v5 * (unsigned __int16)v7 * (0xFFFF - (unsigned int)(unsigned __int16)word_20001F24)) >> 16)
                  - ((600 * (unsigned int)(unsigned __int16)word_20001F24) >> 16);
    v8 = HIBYTE(word_20001F24);
    v9 = (unsigned __int8)(byte_20001F1D - HIBYTE(word_20001F24));
    if ( (v9 & 0x80u) != 0 )
      v9 = (unsigned __int8)(HIBYTE(word_20001F24) - byte_20001F1D);
    if ( v9 >= 3 )
      byte_20001F1D = HIBYTE(word_20001F24);
    v10 = 0;
    v11 = v8 < (unsigned __int8)byte_20001FA8;
    if ( v8 >= (unsigned __int8)byte_20001FA8 )
    {
      v10 = 1;
      v11 = v8 < (unsigned __int8)byte_20001FA9;
    }
    if ( !v11 )
      v10 = 2;
    byte_20001E3D = v10;
    return (__int16 *)v12;
  }
  return result;
}

