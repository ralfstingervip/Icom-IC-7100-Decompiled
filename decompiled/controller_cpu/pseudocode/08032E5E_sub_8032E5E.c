// Function: sub_8032E5E @ 0x08032E5E
int *sub_8032E5E()
{
  int *result; // r0

  result = &FLASH_CR;
  FLASH_CR |= 0x80u;
  FLASH_CR2 |= 0x80u;
  return result;
}

