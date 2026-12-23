// Function: sub_80602AA @ 0x080602AA
int __fastcall sub_80602AA(int a1, int a2, int a3, _BYTE *a4)
{
  int result; // r0

  *a4 = 12;
  result = sub_8060D34(a1, a2, &unk_8066938, 12);
  if ( result != 255 )
    a4[1] = result;
  return result;
}

