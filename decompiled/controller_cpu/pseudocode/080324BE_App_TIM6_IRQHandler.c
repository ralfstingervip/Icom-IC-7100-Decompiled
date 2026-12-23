// Function: App_TIM6_IRQHandler @ 0x080324BE
int App_TIM6_IRQHandler()
{
  int result; // r0

  sub_80023A8((int)TIM6_CR1, 1);
  if ( byte_20001F1C )
    sub_80322A0();
  if ( byte_20001F20 == 1 )
  {
    sub_8032456();
    result = 0;
  }
  else
  {
    result = 1;
  }
  byte_20001F20 = result;
  return result;
}

