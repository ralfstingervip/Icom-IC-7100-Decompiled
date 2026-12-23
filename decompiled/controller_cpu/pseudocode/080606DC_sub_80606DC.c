// Function: sub_80606DC @ 0x080606DC
int __fastcall sub_80606DC(int a1, int a2, int a3, _BYTE *a4)
{
  int result; // r0

  *a4 = 31;
  result = sub_8060D34(a1, a2, &unk_8060F04, 4);
  if ( result != 255 )
    a4[1] = result;
  return result;
}

