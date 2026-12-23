// Function: sub_8033356 @ 0x08033356
int *__fastcall sub_8033356(int a1, int a2)
{
  int *result; // r0

  *(_BYTE *)(a1 + 6) = 2;
  sub_8033282(*(unsigned __int8 *)(a1 + 9), a2);
  result = &dword_20013440;
  if ( *(unsigned __int8 *)(a1 + 9) < (unsigned int)(unsigned __int8)byte_20013449 )
    byte_20013447 = 1;
  return result;
}

