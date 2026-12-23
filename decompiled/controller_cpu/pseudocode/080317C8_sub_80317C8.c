// Function: sub_80317C8 @ 0x080317C8
int sub_80317C8()
{
  int v0; // r2
  int v1; // r3
  int v2; // r2
  bool v3; // cc
  bool v4; // cc
  bool v5; // cc
  bool v6; // cc
  int v7; // r3
  unsigned int v8; // r2
  int result; // r0

  if ( (unsigned __int8)byte_20001E08 < 0x4Eu )
  {
    if ( (unsigned __int8)byte_20001E08 >= 0x1Fu )
    {
      if ( (unsigned int)(unsigned __int8)byte_20001E08 - 39 >= 0x27 )
        v0 = 255;
      else
        v0 = 64;
    }
    else
    {
      v0 = 128;
    }
  }
  else
  {
    v0 = 0;
  }
  v1 = (unsigned __int8)word_20001E0C;
  LOBYTE(word_20001E0C) = v0;
  if ( v0 == v1 && v0 != 255 )
    byte_20001E36 = v0 | byte_20001E36 & 0x3F;
  if ( (unsigned int)(unsigned __int8)byte_20001E08 - 79 < 0x97 )
  {
    v3 = (unsigned __int8)byte_20001E08 < (int)(unsigned __int8)byte_20001B62;
    if ( (unsigned __int8)byte_20001E08 >= (int)(unsigned __int8)byte_20001B62 )
      v3 = (unsigned __int8)byte_20001B63 < (int)(unsigned __int8)byte_20001E08;
    if ( v3 )
    {
      v4 = (unsigned __int8)byte_20001E08 < (int)(unsigned __int8)byte_20001B64;
      if ( (unsigned __int8)byte_20001E08 >= (int)(unsigned __int8)byte_20001B64 )
        v4 = (unsigned __int8)byte_20001B65 < (int)(unsigned __int8)byte_20001E08;
      if ( v4 )
      {
        v5 = (unsigned __int8)byte_20001E08 < (int)(unsigned __int8)byte_20001B66;
        if ( (unsigned __int8)byte_20001E08 >= (int)(unsigned __int8)byte_20001B66 )
          v5 = (unsigned __int8)byte_20001B67 < (int)(unsigned __int8)byte_20001E08;
        if ( v5 )
        {
          v6 = (unsigned __int8)byte_20001E08 < (int)(unsigned __int8)byte_20001B68;
          if ( (unsigned __int8)byte_20001E08 >= (int)(unsigned __int8)byte_20001B68 )
            v6 = (unsigned __int8)byte_20001B69 < (int)(unsigned __int8)byte_20001E08;
          if ( v6 )
            v2 = 255;
          else
            v2 = 4;
        }
        else
        {
          v2 = 8;
        }
      }
      else
      {
        v2 = 16;
      }
    }
    else
    {
      v2 = 32;
    }
  }
  else
  {
    v2 = 0;
  }
  v7 = HIBYTE(word_20001E0C);
  HIBYTE(word_20001E0C) = v2;
  if ( v2 == v7 && v2 != 255 )
    byte_20001E36 = byte_20001E36 & 0xC3 | v2;
  v8 = (unsigned __int8)(byte_20001E08 - byte_20001E37);
  if ( (unsigned __int8)byte_20001E08 < (int)(unsigned __int8)byte_20001E37 )
  {
    v8 = (unsigned __int8)(byte_20001E37 - byte_20001E08);
    LOBYTE(result) = byte_20001E08 + 1;
  }
  else
  {
    LOBYTE(result) = byte_20001E08 - 1;
  }
  result = (unsigned __int8)result;
  if ( v8 >= 2 )
    byte_20001E37 = result;
  return result;
}

