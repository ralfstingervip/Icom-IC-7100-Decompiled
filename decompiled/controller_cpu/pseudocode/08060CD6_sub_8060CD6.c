// Function: sub_8060CD6 @ 0x08060CD6
int __fastcall sub_8060CD6(int a1, int a2, unsigned __int8 *a3)
{
  int result; // r0

  result = sub_8060D34(a1, a2, &unk_8061284, 2);
  if ( result == 255 )
  {
    result = *a3;
    if ( result != 3 )
      return result;
    result = sub_8060D34(a1, a2, &unk_8061290, 2);
  }
  if ( result != 255 )
    a3[1] = result;
  return result;
}

