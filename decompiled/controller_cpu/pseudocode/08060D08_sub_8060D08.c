// Function: sub_8060D08 @ 0x08060D08
int __fastcall sub_8060D08(int a1, int a2, int a3)
{
  int result; // r0

  result = sub_8060D34(a1, a2, &unk_806129C, 4);
  if ( result != 255 )
    *(_BYTE *)(a3 + 1) = result;
  return result;
}

