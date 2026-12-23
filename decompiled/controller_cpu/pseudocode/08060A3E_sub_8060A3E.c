// Function: sub_8060A3E @ 0x08060A3E
int __fastcall sub_8060A3E(int a1, int a2, int a3, int a4)
{
  int result; // r0

  result = sub_8060D34(a1, a2, &unk_8060FF4, 2);
  if ( result == 255 )
  {
    result = *(unsigned __int8 *)(a4 + 1);
    if ( result == 255 )
      JUMPOUT(0x80609EA);
  }
  else
  {
    *(_BYTE *)(a4 + 1) = result;
  }
  return result;
}

