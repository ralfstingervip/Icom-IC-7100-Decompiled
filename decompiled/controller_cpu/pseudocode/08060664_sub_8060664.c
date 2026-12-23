// Function: sub_8060664 @ 0x08060664
int __fastcall sub_8060664(int a1, int a2, int a3, _BYTE *a4)
{
  int result; // r0

  *a4 = 27;
  result = sub_8060D34(a1, a2, &unk_8060F18, 5);
  if ( result != 255 )
    a4[1] = result;
  return result;
}

