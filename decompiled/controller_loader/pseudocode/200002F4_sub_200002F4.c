// Function: sub_200002F4 @ 0x200002F4
int *sub_200002F4()
{
  int *result; // r0
  int v1; // r1
  int v2; // r2

  result = off_200003C8;
  v1 = dword_200003CC;
  *off_200003C8 = dword_200003CC;
  v2 = dword_200003D0;
  *result = dword_200003D0;
  result[16] = v1;
  result[16] = v2;
  return result;
}

