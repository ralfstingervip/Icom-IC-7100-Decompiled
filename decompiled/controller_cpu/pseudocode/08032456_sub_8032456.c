// Function: sub_8032456 @ 0x08032456
unsigned int sub_8032456()
{
  unsigned int result; // r0
  unsigned int v1; // r2
  int v2; // r3
  char v3; // r3
  int v4; // r3
  char v5; // r3

  result = (unsigned int)sub_8001E3E((int)&GPIOB_CRL) >> 8;
  if ( (unsigned __int8)byte_20001F30 != result )
  {
    byte_20001F30 = result;
    v1 = result;
    v2 = (result >> 4) & 1;
    if ( v2 != (((unsigned __int8)byte_20001F2C >> 4) & 1) )
    {
      byte_20001F2C = result;
      if ( v2 != ((result >> 5) & 1) )
        v3 = byte_20001E3E + 1;
      else
        v3 = byte_20001E3E - 1;
      byte_20001E3E = v3;
    }
    v4 = (result >> 6) & 1;
    if ( v4 != (((unsigned __int8)byte_20001F2D >> 6) & 1) )
    {
      byte_20001F2D = result;
      result = (unsigned __int8)byte_20001E3F;
      if ( v4 != v1 >> 7 )
        v5 = byte_20001E3F + 1;
      else
        v5 = byte_20001E3F - 1;
      byte_20001E3F = v5;
    }
  }
  return result;
}

