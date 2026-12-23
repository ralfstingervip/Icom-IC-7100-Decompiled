// Function: sub_8032FE4 @ 0x08032FE4
int __fastcall sub_8032FE4(_WORD *a1, __int16 a2)
{
  int result; // r0

  result = sub_80330B0(0x2000);
  if ( a1 >= (__int16 *)((char *)&word_807FFFE + 1) )
  {
    if ( result == 4 )
    {
      FLASH_CR2 |= 1u;
      *a1 = a2;
      result = sub_80330EC(0x2000);
      FLASH_CR2 &= 0x1FFEu;
    }
  }
  else if ( result == 4 )
  {
    FLASH_CR |= 1u;
    *a1 = a2;
    result = sub_80330CC(0x2000);
    FLASH_CR &= 0x1FFEu;
  }
  return result;
}

