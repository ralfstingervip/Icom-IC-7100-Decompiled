// Function: sub_8060AAA @ 0x08060AAA
int __fastcall sub_8060AAA(int a1, int a2, int a3, int a4)
{
  void *v7; // r2
  int result; // r0

  if ( byte_2000104E != 2 || byte_2000107A < 0 )
    v7 = &unk_80610BC;
  else
    v7 = &unk_80610C8;
  result = sub_8060D34(a1, a2, v7, 2);
  if ( result == 255 )
    result = sub_8060D34(a1, a2, &unk_80610D4, 2);
  if ( result != 255 )
    *(_BYTE *)(a4 + 1) = result;
  return result;
}

