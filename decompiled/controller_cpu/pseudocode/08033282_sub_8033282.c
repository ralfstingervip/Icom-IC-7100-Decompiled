// Function: sub_8033282 @ 0x08033282
int __fastcall sub_8033282(int a1, int a2)
{
  char *v2; // r3
  char *v3; // r4
  int result; // r0

  v2 = &byte_20013464[2 * a1];
  v3 = &byte_20013464[2 * a2];
  *v3 = a1;
  v3[1] = v2[1];
  result = (unsigned __int8)v2[1];
  byte_20013464[2 * result] = a2;
  v2[1] = a2;
  return result;
}

