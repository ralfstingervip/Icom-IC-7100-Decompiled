// Function: sub_8032E48 @ 0x08032E48
int *sub_8032E48()
{
  int *result; // r0

  result = &FLASH_KEYR;
  FLASH_KEYR = -839939669;
  FLASH_KEYR2 = -839939669;
  return result;
}

