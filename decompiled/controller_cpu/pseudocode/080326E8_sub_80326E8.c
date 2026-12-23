// Function: sub_80326E8 @ 0x080326E8
char *sub_80326E8()
{
  int v0; // r3
  int v1; // r7
  char *v2; // r5
  unsigned __int16 *v3; // r6
  unsigned int v4; // r12
  int v5; // r7
  unsigned int v6; // r12
  bool v7; // zf
  char *result; // r0

  v0 = 0;
  if ( (byte_20001F90 & 2) != 0 )
  {
    LOBYTE(word_20001F8A) = 0;
    v1 = 0;
    v2 = &byte_20001E8C;
    v3 = (unsigned __int16 *)&unk_20001E94;
    do
    {
      v4 = *v3;
      if ( (v4 & 0x21) != 0 )
        v0 = 1;
      *v2 = ((v4 >> 1) & 0xF) + ((v4 >> 2) & 0xF0);
      v5 = v1 + 1;
      v6 = v3[1];
      if ( (v6 & 0x21) != 0 )
        v0 = 1;
      v2[1] = ((v6 >> 1) & 0xF) + ((v6 >> 2) & 0xF0);
      v1 = v5 + 1;
      v3 += 2;
      v2 += 2;
    }
    while ( v1 < 4 );
    byte_20001F90 &= ~2u;
    v7 = byte_20001E8C == byte_20001E8E;
    if ( byte_20001E8C == byte_20001E8E )
    {
      LOBYTE(v2) = byte_20001E8D;
      v7 = byte_20001E8D == byte_20001E8F;
    }
    if ( !v7 || v0 )
    {
      byte_20001E42 = 0;
      byte_20001E43 = 0;
    }
    else
    {
      byte_20001E42 = byte_20001E8C;
      byte_20001E43 = (char)v2;
    }
  }
  result = &byte_20001E24;
  if ( (unsigned __int8)word_20001F8A < 0x19u )
  {
    byte_20001E35 |= 0x80u;
  }
  else
  {
    LOBYTE(word_20001F8A) = 25;
    byte_20001E35 &= ~0x80u;
    byte_20001E42 &= 0x80u;
    byte_20001E43 &= 0x80u;
  }
  return result;
}

