// Function: sub_8032B38 @ 0x08032B38
__int16 *__fastcall sub_8032B38(__int16 *result, int *a2, char a3)
{
  if ( (byte_20001F84 & 2) == 0 )
  {
    byte_20001C8C = (char)result;
    __disable_irq();
    sub_8030688(dword_20001C8D, a2, a3);
    __enable_irq();
    byte_20001F27 = a3 + 1;
    __disable_irq();
    byte_20001F84 |= 2u;
    byte_20001F28 = 0;
    sub_8001A30((int)&USART3_SR, 254);
    byte_20001F29 = -2;
    sub_8001A00(&USART3_SR, 0x26u, 1);
    __enable_irq();
    result = &word_20001F88;
    HIBYTE(word_20001F8A) = 0;
  }
  return result;
}

