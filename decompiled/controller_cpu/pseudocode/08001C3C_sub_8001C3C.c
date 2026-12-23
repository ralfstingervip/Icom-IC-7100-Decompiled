// Function: sub_8001C3C @ 0x08001C3C
unsigned int *__fastcall sub_8001C3C(unsigned int *result)
{
  int v1; // r3
  unsigned int v2; // r2

  if ( (RCC_CFGR & 0xC) == 4 )
  {
    v2 = 9830400;
  }
  else if ( (RCC_CFGR & 0xC) == 8 )
  {
    if ( (RCC_CFGR & 0x10000) != 0 )
    {
      if ( (RCC_CFGR & 0x20000) != 0 )
        v1 = 4915200;
      else
        v1 = 9830400;
    }
    else
    {
      v1 = 4000000;
    }
    v2 = ((((unsigned int)RCC_CFGR >> 18) & 0xF) + 2) * v1;
  }
  else
  {
    v2 = 8000000;
  }
  *result = v2;
  result[1] = *result >> byte_8001D44[(unsigned __int8)RCC_CFGR >> 4];
  result[2] = result[1] >> byte_8001D44[((unsigned int)RCC_CFGR >> 8) & 7];
  result[3] = result[1] >> byte_8001D44[((unsigned int)RCC_CFGR >> 11) & 7];
  result[4] = result[3] / *((unsigned __int8 *)sub_8001D54 + ((unsigned __int16)RCC_CFGR >> 14));
  return result;
}

