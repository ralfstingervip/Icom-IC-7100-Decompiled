// Function: sub_80652EE @ 0x080652EE
char *sub_80652EE()
{
  char *result; // r0
  int *v1; // r1
  char *v2; // r2
  int v3; // r3
  char v4; // r4

  result = &byte_20001F64;
  v1 = &byte_20001E24;
  v2 = &byte_20001F5C;
  v3 = 5;
  do
  {
    v4 = *((_BYTE *)v1 + 14);
    *result++ = (*v2 ^ v4) & v4;
    *v2++ = v4;
    v1 = (int *)((char *)v1 + 1);
    --v3;
  }
  while ( v3 );
  return result;
}

