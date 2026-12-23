// Function: sub_80602C4 @ 0x080602C4
int __fastcall sub_80602C4(int a1, int a2, int a3, _BYTE *a4)
{
  int result; // r0

  *a4 = 13;
  result = sub_8060D34(a1, a2, &unk_8066974, 5);
  if ( result != 255 )
    a4[1] = result;
  return result;
}

