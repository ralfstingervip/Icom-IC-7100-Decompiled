// Function: sub_806033C @ 0x0806033C
int __fastcall sub_806033C(int a1, int a2, int a3, _BYTE *a4)
{
  int result; // r0

  *a4 = 17;
  result = sub_8060D34(a1, a2, &unk_80669B8, 9);
  if ( result != 255 )
    a4[1] = result;
  return result;
}

