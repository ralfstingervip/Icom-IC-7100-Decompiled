// Function: sub_8001D54 @ 0x08001D54
int *__fastcall sub_8001D54(int *result, unsigned __int16 *a2)
{
  unsigned int v2; // r2
  int v3; // r3
  unsigned int v4; // r4
  int v5; // r12
  int v6; // r7
  int v7; // lr
  int v8; // r12
  unsigned int i; // r2
  int v10; // r7

  v2 = 0;
  v3 = *((_BYTE *)a2 + 3) & 0xF;
  if ( (*((_BYTE *)a2 + 3) & 0x10) != 0 )
    v3 |= *((char *)a2 + 2);
  v4 = *a2;
  if ( (_BYTE)v4 )
  {
    v5 = *result;
    do
    {
      v6 = 1 << v2;
      if ( ((1 << v2) & v4) == 1 << v2 )
      {
        v5 = (v3 << (4 * v2)) | v5 & ~(15 << (4 * v2));
        v7 = *((char *)a2 + 3);
        if ( v7 == 40 )
        {
          result[5] = v6;
        }
        else if ( v7 == 72 )
        {
          result[4] = v6;
        }
      }
      ++v2;
    }
    while ( v2 < 8 );
    *result = v5;
  }
  if ( v4 >= 0x100 )
  {
    v8 = result[1];
    for ( i = 0; i < 8; ++i )
    {
      v10 = 1 << (i + 8);
      if ( (v10 & v4) == v10 )
      {
        v8 = (v3 << (4 * i)) | v8 & ~(15 << (4 * i));
        if ( *((_BYTE *)a2 + 3) == 40 )
          result[5] = v10;
        if ( *((_BYTE *)a2 + 3) == 72 )
          result[4] = v10;
      }
    }
    result[1] = v8;
  }
  return result;
}

