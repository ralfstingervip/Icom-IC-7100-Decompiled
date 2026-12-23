// Function: sub_8060630 @ 0x08060630
int __fastcall sub_8060630(int a1, int a2, int a3, _BYTE *a4)
{
  int result; // r0

  *a4 = 24;
  result = sub_8060D34(a1, a2, &unk_8060EE8, 5);
  if ( result != 255 )
    a4[1] = result;
  return result;
}

