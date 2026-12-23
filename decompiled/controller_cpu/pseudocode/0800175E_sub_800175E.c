// Function: sub_800175E @ 0x0800175E
int __fastcall sub_800175E(int result)
{
  if ( result >= 0 )
    FLASH_SR = result;
  else
    FLASH_SR2 = result;
  return result;
}

