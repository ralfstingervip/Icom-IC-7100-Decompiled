// Function: sub_800157C @ 0x0800157C
int *sub_800157C()
{
  int *result; // r0

  result = &RCC_CR;
  RCC_CR |= 0x10000u;
  while ( (RCC_CR & 0x20000) == 0 )
    ;
  RCC_CFGR = 0x10000;
  RCC_CR |= 0x1000000u;
  while ( (RCC_CR & 0x2000000) == 0 )
    ;
  FLASH_ACR = 18;
  RCC_CFGR = 65538;
  while ( (RCC_CFGR & 0xC) != 8 )
    ;
  return result;
}

