// Function: App_TIM5_IRQHandler @ 0x08031A76
int App_TIM5_IRQHandler()
{
  int v1; // [sp+0h] [bp-8h]

  sub_80023A8((int)TIM5_CR1, 1);
  if ( !byte_20001E0E )
    return v1;
  byte_20001E0E = 0;
  return sub_8033868(&ADC1_SR, 1);
}

