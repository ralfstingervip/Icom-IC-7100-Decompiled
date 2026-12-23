// Function: sub_8033266 @ 0x08033266
int __fastcall sub_8033266(int a1)
{
  char *v1; // r0
  char *v2; // r1
  int result; // r0

  v1 = &byte_20013464[2 * a1];
  byte_20013464[2 * (unsigned __int8)v1[1]] = *v1;
  v2 = &byte_20013464[2 * (unsigned __int8)*v1];
  result = (unsigned __int8)v1[1];
  v2[1] = result;
  return result;
}

