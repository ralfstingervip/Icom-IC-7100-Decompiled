// Function: sub_8044E3A @ 0x08044E3A
char *sub_8044E3A()
{
  char *result; // r0
  _BYTE *v1; // r0
  int v2; // r1
  _BYTE *v3; // r0
  __int16 v4; // [sp+0h] [bp-8h]
  int v5; // [sp+0h] [bp-8h]
  __int16 v6; // [sp+0h] [bp-8h]

  result = &byte_20001FAC;
  if ( byte_20001FAC )
  {
    HIBYTE(v4) = HIBYTE(word_20001F10) + 1;
    LOBYTE(v4) = word_20001F10 + 1;
    word_20001F10 = v4;
    HIBYTE(v4) = HIBYTE(word_20001F12) + 1;
    LOBYTE(v4) = word_20001F12 + 1;
    word_20001F12 = v4;
    HIBYTE(v4) = HIBYTE(word_20001F14) + 1;
    LOBYTE(v4) = word_20001F14 + 1;
    word_20001F14 = v4;
    HIBYTE(v4) = HIBYTE(word_20001F16) + 1;
    LOBYTE(v4) = word_20001F16 + 1;
    word_20001F16 = v4;
    v5 = (unsigned __int16)word_20001F18;
    *(_WORD *)((char *)&v5 + 1) = (unsigned __int8)(HIBYTE(word_20001F18) + 1);
    LOBYTE(v5) = word_20001F18 + 1;
    word_20001F18 = v5;
    if ( (++byte_20001FAD & 1) == 0 )
    {
      HIBYTE(v6) = HIBYTE(word_20001F88) + 1;
      LOBYTE(v6) = word_20001F88 + 1;
      word_20001F88 = v6;
      v5 = (unsigned __int16)word_20001F8A;
      *(_WORD *)((char *)&v5 + 1) = (unsigned __int8)(HIBYTE(word_20001F8A) + 1);
      LOBYTE(v5) = word_20001F8A + 1;
      word_20001F8A = v5;
      if ( (byte_20001FAD & 3) == 0 )
      {
        v1 = &unk_20001EB4;
        v2 = 4;
        do
        {
          ++*v1;
          v3 = v1 + 1;
          ++*v3++;
          ++*v3++;
          ++*v3++;
          ++*v3;
          v1 = v3 + 1;
          --v2;
        }
        while ( v2 );
      }
    }
    return (char *)v5;
  }
  return result;
}

