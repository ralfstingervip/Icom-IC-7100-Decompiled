// Function: sub_8060290 @ 0x08060290
int __fastcall sub_8060290(int a1, int a2, int a3, _BYTE *a4)
{
  int result; // r0

  *a4 = 11;
  result = sub_8060D34(a1, a2, &unk_8066908, 9);
  if ( result != 255 )
    a4[1] = result;
  return result;
}

