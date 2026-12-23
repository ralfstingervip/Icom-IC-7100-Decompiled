// Function: sub_80603A4 @ 0x080603A4
int __fastcall sub_80603A4(int a1, int a2, int a3, _BYTE *a4)
{
  int result; // r0

  *a4 = 21;
  result = sub_8060D34(a1, a2, &unk_8066A18, 5);
  if ( result != 255 )
    a4[1] = result;
  return result;
}

