// Function: sub_8060C62 @ 0x08060C62
int __fastcall sub_8060C62(int a1, int a2, int a3)
{
  int result; // r0

  result = sub_8060D34(a1, a2, &unk_806112C, 16);
  if ( result != 255 )
    *(_BYTE *)(a3 + 1) = result;
  return result;
}

