// Function: sub_8060CC0 @ 0x08060CC0
int __fastcall sub_8060CC0(int a1, int a2, int a3)
{
  int result; // r0

  result = sub_8060D34(a1, a2, &unk_8061268, 5);
  if ( result != 255 )
    *(_BYTE *)(a3 + 1) = result;
  return result;
}

