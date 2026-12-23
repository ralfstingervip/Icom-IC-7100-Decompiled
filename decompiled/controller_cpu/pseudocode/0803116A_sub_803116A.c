// Function: sub_803116A @ 0x0803116A
int __fastcall sub_803116A(int a1, int a2, int a3, int a4)
{
  char v4; // r4

  v4 = a1;
  if ( a1 != (unsigned __int8)byte_20001FB9 )
  {
    sub_8002352((int)&TIM4_CR1, 2 * a1);
    byte_20001FB9 = v4;
  }
  return a4;
}

