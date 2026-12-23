// Function: sub_8032526 @ 0x08032526
int sub_8032526()
{
  int result; // r0

  if ( !sub_8001E44((int)&GPIOE_CRL, 1024) )
  {
    __disable_irq();
    byte_20001F90 &= ~4u;
    __enable_irq();
    LOBYTE(word_20001F18) = 0;
    result = byte_20001E35 & 0xFD;
    goto LABEL_7;
  }
  if ( (byte_20001F90 & 4) != 0 )
  {
    result = byte_20001E35 & 0xFD | (2 * sub_8001E2E((int)&GPIOA_CRL, 4096));
LABEL_7:
    byte_20001E35 = result;
    return result;
  }
  result = (unsigned __int8)word_20001F18;
  if ( (unsigned __int8)word_20001F18 >= 2u )
  {
    __disable_irq();
    result = (unsigned __int8)byte_20001F90 | 4;
    byte_20001F90 |= 4u;
    __enable_irq();
  }
  return result;
}

