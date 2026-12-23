// Function: sub_8060698 @ 0x08060698
int __fastcall sub_8060698(int a1, int a2, int a3, _BYTE *a4)
{
  int result; // r0
  void *v8; // r2

  *a4 = 26;
  result = sub_8060D34(a1, a2, &unk_8060F5C, 3);
  if ( result == 255 )
  {
    if ( byte_2000108F )
      v8 = &unk_8060F8C;
    else
      v8 = &unk_8060F6C;
    result = sub_8060D34(a1, a2, v8, 6);
  }
  if ( result != 255 )
    a4[1] = result;
  return result;
}

