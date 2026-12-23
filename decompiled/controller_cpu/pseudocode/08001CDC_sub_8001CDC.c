// Function: sub_8001CDC @ 0x08001CDC
int __fastcall sub_8001CDC(int a1, int a2)
{
  int result; // r0

  if ( a2 )
    result = a1 | RCC_APB2ENR;
  else
    result = RCC_APB2ENR & ~a1;
  RCC_APB2ENR = result;
  return result;
}

