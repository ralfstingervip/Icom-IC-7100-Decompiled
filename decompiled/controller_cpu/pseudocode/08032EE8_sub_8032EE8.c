// Function: sub_8032EE8 @ 0x08032EE8
// write access to const memory has been detected, the output may be wrong!
int __fastcall sub_8032EE8(__int16 *a1, int a2)
{
  int result; // r0
  bool v5; // zf
  __int16 v6; // r0

  if ( (unsigned int)a1 >= 0x807FFFD )
  {
    if ( a1 == &word_807FFFE )
    {
      v5 = sub_80330CC(0x2000) == 4;
      v6 = FLASH_CR;
      if ( v5 )
      {
        FLASH_CR |= 1u;
        word_807FFFE = a2;
        sub_80330CC(0x2000);
        v6 = FLASH_CR;
      }
      FLASH_CR = v6 & 0x1FFE;
      result = sub_80330EC(0x2000);
      if ( result == 4 )
      {
        FLASH_CR2 |= 1u;
        word_8080000 = HIWORD(a2);
        result = sub_80330EC(0x2000);
      }
    }
    else
    {
      result = sub_80330EC(0x2000);
      if ( result != 4 )
        return result;
      FLASH_CR2 |= 1u;
      *a1 = a2;
      result = sub_80330EC(0x2000);
      if ( result == 4 )
      {
        a1[1] = HIWORD(a2);
        result = sub_80330EC(0x2000);
      }
    }
    FLASH_CR2 &= 0x1FFEu;
  }
  else
  {
    result = sub_80330CC(0x2000);
    if ( result == 4 )
    {
      FLASH_CR |= 1u;
      *a1 = a2;
      result = sub_80330B0(0x2000);
      if ( result == 4 )
      {
        a1[1] = HIWORD(a2);
        result = sub_80330B0(0x2000);
      }
      FLASH_CR &= 0x1FFEu;
    }
  }
  return result;
}

