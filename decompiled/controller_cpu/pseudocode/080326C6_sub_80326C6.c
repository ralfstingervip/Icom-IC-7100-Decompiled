// Function: sub_80326C6 @ 0x080326C6
int sub_80326C6()
{
  int v1; // [sp+0h] [bp-8h]

  __disable_irq();
  sub_80022D4((int)TIM3_CR1, 2, 0);
  byte_20001E42 = 0;
  byte_20001E43 = 0;
  byte_20001E35 &= ~0x80u;
  __enable_irq();
  return v1;
}

