// Function: sub_8033868 @ 0x08033868
int __fastcall sub_8033868(int result, int a2)
{
  bool v2; // zf
  int v3; // r1
  unsigned int v4; // r1

  v2 = a2 == 0;
  v3 = *(_DWORD *)(result + 8);
  if ( v2 )
    v4 = v3 & 0xFFAFFFFF;
  else
    v4 = v3 | 0x500000;
  *(_DWORD *)(result + 8) = v4;
  return result;
}

