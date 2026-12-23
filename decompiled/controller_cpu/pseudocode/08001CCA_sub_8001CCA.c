// Function: sub_8001CCA @ 0x08001CCA
int __fastcall sub_8001CCA(int a1, int a2)
{
  int result; // r0

  if ( a2 )
    result = a1 | RCC_AHBENR;
  else
    result = RCC_AHBENR & ~a1;
  RCC_AHBENR = result;
  return result;
}

