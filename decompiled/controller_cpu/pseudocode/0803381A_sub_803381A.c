// Function: sub_803381A @ 0x0803381A
int __fastcall sub_803381A(int result, int a2)
{
  bool v2; // zf
  int v3; // r1
  unsigned int v4; // r1

  v2 = a2 == 0;
  v3 = *(_DWORD *)(result + 8);
  if ( v2 )
    v4 = v3 & 0xFFFFFEFF;
  else
    v4 = v3 | 0x100;
  *(_DWORD *)(result + 8) = v4;
  return result;
}

