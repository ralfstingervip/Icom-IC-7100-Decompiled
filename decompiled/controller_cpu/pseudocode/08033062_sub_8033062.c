// Function: sub_8033062 @ 0x08033062
int sub_8033062()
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

