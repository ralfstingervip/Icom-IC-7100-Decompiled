// Function: App_USART3_IRQHandler @ 0x08032C9E
int *App_USART3_IRQHandler()
{
  _WORD *v0; // r0
  int v1; // r1
  int v2; // r2
  int v3; // r3
  int *result; // r0
  unsigned int v5; // r6

  if ( sub_8001A40(&USART3_SR, 14) )
  {
    sub_8001A38((int)&USART3_SR);
    word_20001F2A = 0;
  }
  else if ( sub_8001A4E((unsigned __int16 *)&USART3_SR, 1317) == 1 )
  {
    v0 = sub_8001A8C(&USART3_SR, 1317);
    sub_8032B8C((int)v0, v1, v2, v3);
  }
  result = (int *)sub_8001A4E((unsigned __int16 *)&USART3_SR, 1574);
  if ( result == (int *)1 )
  {
    sub_8001A8C(&USART3_SR, 1574);
    if ( (unsigned __int8)byte_20001F29 == 253 )
    {
      byte_20001F84 &= ~2u;
      return sub_8001A00(&USART3_SR, 0x26u, 0);
    }
    if ( byte_20001F28 == byte_20001F27 )
    {
      LOWORD(v5) = 253;
LABEL_15:
      result = (int *)sub_8001A30((int)&USART3_SR, v5);
      byte_20001F29 = v5;
      return result;
    }
    v5 = (unsigned __int8)byte_20001C8C[(unsigned __int8)byte_20001F28];
    if ( v5 >= 0xFD )
    {
      if ( (unsigned __int8)byte_20001F29 != 255 )
      {
        LOWORD(v5) = 255;
        goto LABEL_15;
      }
      LOWORD(v5) = v5 & 0xF;
    }
    ++byte_20001F28;
    goto LABEL_15;
  }
  return result;
}

