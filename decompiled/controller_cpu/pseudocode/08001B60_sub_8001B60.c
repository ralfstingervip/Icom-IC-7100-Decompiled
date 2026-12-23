// Function: sub_8001B60 @ 0x08001B60
int *__fastcall sub_8001B60(__int16 a1)
{
  __int16 v1; // r1
  int *result; // r0

  v1 = 2 * a1;
  result = &TIM4_CR1;
  word_4000083C = v1;
  return result;
}

