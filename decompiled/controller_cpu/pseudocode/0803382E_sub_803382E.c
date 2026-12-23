// Function: sub_803382E @ 0x0803382E
int __fastcall sub_803382E(int result, unsigned __int8 a2, int a3)
{
  bool v3; // zf
  int v4; // r2
  int v5; // r1

  v3 = a3 == 0;
  v4 = *(_DWORD *)(result + 4);
  if ( v3 )
    v5 = v4 & ~a2;
  else
    v5 = a2 | v4;
  *(_DWORD *)(result + 4) = v5;
  return result;
}

