// Function: sub_8001C32 @ 0x08001C32
unsigned int __fastcall sub_8001C32(int a1)
{
  unsigned int result; // r0

  result = a1 | RCC_CFGR & 0xFFFF3FFF;
  RCC_CFGR = result;
  return result;
}

