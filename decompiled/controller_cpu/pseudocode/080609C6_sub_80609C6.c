// Function: sub_80609C6 @ 0x080609C6
int __fastcall sub_80609C6(int a1, int a2, int a3, int a4)
{
  int result; // r0

  result = sub_8060D34(a1, a2, &unk_8060FF4, 2);
  if ( result == 255 )
  {
    result = *(unsigned __int8 *)(a4 + 1);
    if ( result == 255 )
      return sub_80608E0(a1, a2, a4);
  }
  else
  {
    *(_BYTE *)(a4 + 1) = result;
  }
  return result;
}

