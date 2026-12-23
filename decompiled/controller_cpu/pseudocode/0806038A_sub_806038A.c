// Function: sub_806038A @ 0x0806038A
int __fastcall sub_806038A(int a1, int a2, int a3, _BYTE *a4)
{
  int result; // r0

  *a4 = 14;
  result = sub_8060D34(a1, a2, &unk_80669E8, 9);
  if ( result != 255 )
    a4[1] = result;
  return result;
}

