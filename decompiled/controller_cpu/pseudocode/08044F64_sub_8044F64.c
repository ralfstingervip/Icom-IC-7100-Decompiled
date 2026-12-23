// Function: sub_8044F64 @ 0x08044F64
char *sub_8044F64()
{
  unsigned int v0; // r6
  int v1; // r7
  char *result; // r0
  char v3; // r1
  unsigned __int8 *v4; // r2
  _BYTE *v5; // r3
  unsigned __int8 *v6; // r4
  unsigned __int8 *v7; // r5
  unsigned int v8; // r12
  int v9; // r7
  unsigned int v10; // r12

  if ( byte_20001FB2 )
    v0 = 125;
  else
    v0 = 62;
  v1 = 0;
  result = &byte_20001FB3;
  v3 = byte_20001FB3;
  v4 = (unsigned __int8 *)&unk_20001EB4;
  v5 = &unk_20001EDC;
  v6 = (unsigned __int8 *)&unk_20001EC8;
  v7 = (unsigned __int8 *)&unk_20001EF0;
  do
  {
    if ( *v4 >= v0 )
    {
      *v4 = 0;
      if ( *v5 )
      {
        --*v5;
      }
      else
      {
        v8 = *v6;
        if ( v8 < *v7 )
        {
          *v6 = v8 + 1;
          v3 = 1;
        }
      }
    }
    v9 = v1 + 1;
    if ( v4[1] >= v0 )
    {
      v4[1] = 0;
      if ( v5[1] )
      {
        --v5[1];
      }
      else
      {
        v10 = v6[1];
        if ( v10 < v7[1] )
        {
          v6[1] = v10 + 1;
          v3 = 1;
        }
      }
    }
    v1 = v9 + 1;
    v7 += 2;
    v6 += 2;
    v5 += 2;
    v4 += 2;
  }
  while ( v1 < 20 );
  byte_20001FB3 = v3;
  return result;
}

