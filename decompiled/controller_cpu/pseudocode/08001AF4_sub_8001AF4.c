// Function: sub_8001AF4 @ 0x08001AF4
int sub_8001AF4()
{
  int result; // r0
  _WORD v1[8]; // [sp+0h] [bp-28h] BYREF
  _BYTE v2[4]; // [sp+10h] [bp-18h] BYREF
  __int16 v3; // [sp+14h] [bp-14h]

  __disable_irq();
  sub_8001CEE(4, 1);
  sub_8001E90(&TIM4_CR1);
  sub_80022AE(v2);
  v3 = 511;
  sub_800203C(&TIM4_CR1, v2);
  v1[0] = 96;
  v1[1] = 1;
  v1[3] = 0;
  sub_80020CA(&TIM4_CR1, v1);
  sub_8002300(&TIM4_CR1, 8);
  sub_800213C(&TIM4_CR1, v1);
  sub_800230E(&TIM4_CR1, 8);
  result = sub_80022C0(&TIM4_CR1, 1);
  __enable_irq();
  return result;
}

