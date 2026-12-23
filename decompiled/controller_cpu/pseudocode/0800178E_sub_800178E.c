// Function: sub_800178E @ 0x0800178E
int sub_800178E()
{
  int result; // r0

  result = 4;
  if ( (FLASH_SR2 & 1) != 0 )
    return 1;
  if ( (FLASH_SR2 & 4) != 0 )
    return 2;
  if ( (FLASH_SR2 & 0x10) != 0 )
    return 3;
  return result;
}

