// Function: sub_8001A00 @ 0x08001A00
int *__fastcall sub_8001A00(int *a1, unsigned __int8 a2, int a3)
{
  int v3; // r3
  int v4; // r1
  int *result; // r0
  bool v6; // zf
  int v7; // r2
  int v8; // r1

  v3 = a2 >> 5;
  v4 = 1 << (a2 & 0x1F);
  if ( v3 == 1 )
  {
    result = a1 + 3;
  }
  else if ( v3 == 2 )
  {
    result = a1 + 4;
  }
  else
  {
    result = a1 + 5;
  }
  v6 = a3 == 0;
  v7 = *result;
  if ( v6 )
    v8 = v7 & ~v4;
  else
    v8 = v4 | v7;
  *result = v8;
  return result;
}

