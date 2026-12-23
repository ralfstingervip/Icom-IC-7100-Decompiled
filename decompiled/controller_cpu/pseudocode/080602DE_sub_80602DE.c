// Function: sub_80602DE @ 0x080602DE
int __fastcall sub_80602DE(int a1, int a2, int a3, _BYTE *a4)
{
  int result; // r0

  *a4 = 15;
  result = sub_8060D34(a1, a2, &unk_8066990, 8);
  if ( result != 255 )
    a4[1] = result;
  return result;
}

