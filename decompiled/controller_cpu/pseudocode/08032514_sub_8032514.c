// Function: sub_8032514 @ 0x08032514
__int16 *sub_8032514()
{
  __int16 *result; // r0

  byte_20001F90 &= ~4u;
  result = &word_20001F10;
  LOBYTE(word_20001F18) = 0;
  return result;
}

