// Function: sub_80016DC @ 0x080016DC
int *sub_80016DC()
{
  int *result; // r0

  result = &FLASH_CR;
  FLASH_CR |= 0x80u;
  FLASH_CR2 |= 0x80u;
  return result;
}

