// Function: sub_8001CEE @ 0x08001CEE
int __fastcall sub_8001CEE(int a1, int a2)
{
  int result; // r0

  if ( a2 )
    result = a1 | RCC_APB1ENR;
  else
    result = RCC_APB1ENR & ~a1;
  RCC_APB1ENR = result;
  return result;
}

