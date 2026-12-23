// Function: sub_80016C4 @ 0x080016C4
int *sub_80016C4()
{
  int *result; // r0

  result = &FLASH_KEYR;
  FLASH_KEYR = -839939669;
  FLASH_KEYR2 = -839939669;
  return result;
}

