// Function: sub_8032278 @ 0x08032278
int sub_8032278()
{
  int result; // r0

  if ( byte_200017B7 < 0 )
  {
    NVIC_ICER0 = 128;
    result = 1;
  }
  else
  {
    NVIC_ISER0 = 128;
    result = 0;
  }
  byte_20001F1C = result;
  return result;
}

