// Function: sub_803388A @ 0x0803388A
int __fastcall sub_803388A(int result, int a2)
{
  bool v2; // zf
  int v3; // r1
  unsigned int v4; // r1

  v2 = a2 == 0;
  v3 = *(_DWORD *)(result + 4);
  if ( v2 )
    v4 = v3 & 0xFFFFF7FF;
  else
    v4 = v3 | 0x800;
  *(_DWORD *)(result + 4) = v4;
  return result;
}

