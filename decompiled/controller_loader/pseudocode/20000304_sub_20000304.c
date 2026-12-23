// Function: sub_20000304 @ 0x20000304
int *sub_20000304()
{
  int *result; // r0

  result = off_200003D4;
  *off_200003D4 |= 0x80u;
  result[16] |= 0x80u;
  return result;
}

