// Function: sub_8060D1E @ 0x08060D1E
int __fastcall sub_8060D1E(int a1, int a2, int a3)
{
  int result; // r0

  result = sub_8060D34(a1, a2, &unk_80612B0, 2);
  if ( result != 255 )
    *(_BYTE *)(a3 + 1) = result;
  return result;
}

