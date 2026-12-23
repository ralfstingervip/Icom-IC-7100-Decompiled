// Function: sub_80601D4 @ 0x080601D4
int __fastcall sub_80601D4(int a1, int a2, int a3, _BYTE *a4)
{
  int result; // r0

  *a4 = 3;
  result = sub_8060D34(a1, a2, &unk_80667D8, 17);
  if ( result != 255 )
    a4[1] = result;
  return result;
}

