// Function: sub_8060992 @ 0x08060992
int __fastcall sub_8060992(int a1, int a2, int a3, int a4)
{
  int result; // r0

  result = sub_8060D34(a1, a2, &unk_8061058, 9);
  if ( result == 255 )
  {
    result = (unsigned __int8)byte_200010F6;
    if ( !byte_200010F6 )
      return result;
    result = sub_8060D34(a1, a2, &unk_8061088, 2);
  }
  if ( result != 255 )
    *(_BYTE *)(a4 + 1) = result;
  return result;
}

