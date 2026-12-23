// Function: sub_8033808 @ 0x08033808
int __fastcall sub_8033808(int result, int a2)
{
  bool v2; // zf
  unsigned int v3; // r1
  int v4; // r1

  v2 = a2 == 0;
  v3 = *(_DWORD *)(result + 8);
  if ( v2 )
    v4 = 2 * (v3 >> 1);
  else
    v4 = v3 | 1;
  *(_DWORD *)(result + 8) = v4;
  return result;
}

