// Function: sub_8032B8C @ 0x08032B8C
int __fastcall sub_8032B8C(int a1, int a2, int a3, int a4)
{
  unsigned __int8 v4; // r0
  __int16 v6; // r2
  unsigned int v7; // r3
  unsigned int v8; // r2
  char *v9; // r1

  v4 = sub_8001A38((int)&USART3_SR);
  if ( v4 == 254 )
  {
    word_20001F2A = 1;
    byte_20001F84 &= ~1u;
    return a4;
  }
  v6 = word_20001F2A;
  if ( v4 == 253 )
  {
    if ( (unsigned __int16)word_20001F2A >= 2u && (byte_20001F84 & 1) == 0 )
    {
      if ( (unsigned __int8)byte_20000C88[0] == 240 )
      {
        a4 = byte_20001F84 & 0x8F | 0x30;
        byte_20001F84 = byte_20001F84 & 0x8F | 0x30;
      }
      else if ( (unsigned __int8)byte_20000C88[0] == 241 )
      {
        byte_20001F84 &= ~0x40u;
      }
      else if ( (unsigned __int8)byte_20000C88[0] != 242 )
      {
        if ( (unsigned __int8)byte_20000C88[0] == 248 )
        {
          byte_20001F8C |= 0x80u;
        }
        else
        {
          v7 = (unsigned __int16)((unsigned __int8)byte_20000C89 + ((unsigned __int8)byte_20000C88[0] << 8));
          if ( v7 < 0x3B8 )
          {
            v8 = (unsigned __int16)(word_20001F2A - 3);
            if ( word_20001F2A != 3 && v8 + v7 - 1 < 0x3B8 )
            {
              sub_8030688(&byte_200017B4[v7], dword_20000C8A, v8);
              if ( byte_200017BB == 2 )
              {
                byte_20001FB0 = 1;
                byte_20001FB1 = 1;
              }
            }
          }
        }
      }
    }
    goto LABEL_26;
  }
  if ( v4 != 255 )
  {
    if ( !word_20001F2A )
      return a4;
    if ( (unsigned __int16)word_20001F2A < 0x3BBu )
    {
      if ( (byte_20001F84 & 1) != 0 )
      {
        if ( (unsigned int)v4 - 13 >= 3 )
          goto LABEL_26;
        byte_20001F84 &= ~1u;
        ++word_20001F2A;
        v9 = &byte_20000C88[(unsigned __int16)(v6 + 1)];
        v4 -= 16;
      }
      else
      {
        ++word_20001F2A;
        v9 = &byte_20000C88[(unsigned __int16)(v6 + 1)];
      }
      *(v9 - 2) = v4;
      return a4;
    }
LABEL_26:
    word_20001F2A = 0;
    return a4;
  }
  if ( word_20001F2A )
  {
    if ( (byte_20001F84 & 1) == 0 )
    {
      byte_20001F84 |= 1u;
      return a4;
    }
    goto LABEL_26;
  }
  return a4;
}

