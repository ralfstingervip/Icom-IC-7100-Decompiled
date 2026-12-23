// Function: sub_80316FC @ 0x080316FC
char *sub_80316FC()
{
  char *result; // r0
  unsigned __int8 *v1; // r1
  int v2; // r2
  int v3; // r3
  int v4; // r4
  unsigned int v5; // r5
  unsigned __int8 v6; // r3

  result = &byte_20001E09;
  v1 = (unsigned __int8 *)&unk_20001E29;
  v2 = 2;
  do
  {
    v3 = (unsigned __int8)*result;
    v4 = v1[23];
    v5 = (unsigned __int8)(v3 - v4);
    if ( (_BYTE)v3 != (_BYTE)v4 )
    {
      if ( v3 < v4 )
      {
        v5 = (unsigned __int8)(v4 - v3);
        v6 = v3 + 1;
      }
      else
      {
        v6 = v3 - 1;
      }
      if ( v5 >= 2 )
        v1[23] = v6;
    }
    ++v1;
    ++result;
    --v2;
  }
  while ( v2 );
  return result;
}

