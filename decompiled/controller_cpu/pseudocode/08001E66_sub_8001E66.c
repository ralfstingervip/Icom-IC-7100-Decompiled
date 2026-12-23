// Function: sub_8001E66 @ 0x08001E66
int __fastcall sub_8001E66(int a1, int a2)
{
  char v2; // r2
  unsigned int v3; // r1
  int result; // r0

  v2 = 4 * (a2 & 3);
  v3 = a2 & 0xFFFFFFFC;
  *(_DWORD *)((char *)&unk_40010008 + v3) &= ~(15 << v2);
  result = (a1 << v2) | *(_DWORD *)((char *)&unk_40010008 + v3);
  *(_DWORD *)((char *)&unk_40010008 + v3) = result;
  return result;
}

