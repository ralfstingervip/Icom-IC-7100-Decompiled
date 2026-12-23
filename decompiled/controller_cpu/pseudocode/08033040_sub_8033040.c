// Function: sub_8033040 @ 0x08033040
int sub_8033040()
{
  int result; // r0

  result = 4;
  if ( (FLASH_SR & 1) != 0 )
    return 1;
  if ( (FLASH_SR & 4) != 0 )
    return 2;
  if ( (FLASH_SR & 0x10) != 0 )
    return 3;
  return result;
}

