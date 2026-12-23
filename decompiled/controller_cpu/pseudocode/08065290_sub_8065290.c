// Function: sub_8065290 @ 0x08065290
int sub_8065290()
{
  int result; // r0
  int v1; // r1
  __int16 v2; // [sp+0h] [bp-8h]
  __int16 v3; // [sp+4h] [bp-4h]

  result = 36;
  HIBYTE(v3) = byte_20001E3B;
  LOBYTE(v3) = byte_20001E3C;
  do
  {
    HIBYTE(v2) = byte_20001E3B;
    LOBYTE(v2) = byte_20001E3C;
    if ( ((unsigned __int8)byte_20001FBA - 18) % 2 )
      v1 = v3 - v2;
    else
      v1 = v2 - v3;
  }
  while ( v1 < 36 );
  return result;
}

