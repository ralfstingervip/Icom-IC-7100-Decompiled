// Function: sub_8032692 @ 0x08032692
int sub_8032692()
{
  int result; // r0

  byte_20001F90 &= ~1u;
  byte_20001F90 &= ~2u;
  byte_20001E90 = 0;
  __disable_irq();
  sub_80023A8((int)TIM3_CR1, 2);
  result = sub_80022D4((int)TIM3_CR1, 2, 1);
  __enable_irq();
  return result;
}

