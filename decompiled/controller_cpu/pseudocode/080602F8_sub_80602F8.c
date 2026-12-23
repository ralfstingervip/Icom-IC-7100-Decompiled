// Function: sub_80602F8 @ 0x080602F8
int __fastcall sub_80602F8(int a1, int a2, int a3, _BYTE *a4)
{
  int result; // r0

  *a4 = 16;
  result = sub_8060D34(a1, a2, &unk_8060314, 8);
  if ( result != 255 )
    a4[1] = result;
  return result;
}

