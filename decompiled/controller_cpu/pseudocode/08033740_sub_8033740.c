// Function: sub_8033740 @ 0x08033740
unsigned int *__fastcall sub_8033740(unsigned int *result, unsigned int *a2)
{
  *result = *result & 0xFFFF800F | a2[2] | a2[8] | a2[4] | a2[5] | a2[6] | a2[7] | a2[9] | a2[10];
  result[1] = a2[3];
  result[2] = *a2;
  result[3] = a2[1];
  return result;
}

