// Function: sub_80601EE @ 0x080601EE
int __fastcall sub_80601EE(int a1, int a2, int a3, _BYTE *a4)
{
  int result; // r0

  *a4 = 4;
  result = sub_8060D34(a1, a2, &unk_8066830, 16);
  if ( result != 255 )
    a4[1] = result;
  return result;
}

