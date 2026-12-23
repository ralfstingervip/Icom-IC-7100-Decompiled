// Function: sub_8032E74 @ 0x08032E74
int __fastcall sub_8032E74(unsigned int a1)
{
  int result; // r0

  if ( a1 >= (unsigned int)&word_807FFFE + 1 )
  {
    result = sub_80330EC(720896);
    if ( result == 4 )
    {
      FLASH_CR2 |= 2u;
      FLASH_AR2 = a1;
      FLASH_CR2 |= 0x40u;
      result = sub_80330EC(720896);
      FLASH_CR2 &= 0x1FFDu;
    }
  }
  else
  {
    result = sub_80330CC(720896);
    if ( result == 4 )
    {
      FLASH_CR |= 2u;
      FLASH_AR = a1;
      FLASH_CR |= 0x40u;
      result = sub_80330CC(720896);
      FLASH_CR &= 0x1FFDu;
    }
  }
  return result;
}

