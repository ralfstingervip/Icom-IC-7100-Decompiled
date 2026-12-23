// Function: sub_806067E @ 0x0806067E
int __fastcall sub_806067E(int a1, int a2, int a3, _BYTE *a4)
{
  int result; // r0

  *a4 = 25;
  result = sub_8060D34(a1, a2, &unk_8060F34, 8);
  if ( result != 255 )
    a4[1] = result;
  return result;
}

