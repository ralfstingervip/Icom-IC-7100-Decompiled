// Function: sub_8060B3A @ 0x08060B3A
int __fastcall sub_8060B3A(int a1, int a2, int a3, int a4)
{
  int result; // r0
  void *v8; // r2

  sub_80608E0(a1, a2, a4);
  result = *(unsigned __int8 *)(a4 + 1);
  if ( result == 255 )
  {
    if ( byte_200010E1 )
      v8 = &unk_80610E0;
    else
      v8 = &unk_8060FF4;
    result = sub_8060D34(a1, a2, v8, 2);
    if ( result != 255 )
      *(_BYTE *)(a4 + 1) = result;
  }
  return result;
}

