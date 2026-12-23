// Function: sub_8060370 @ 0x08060370
int __fastcall sub_8060370(int a1, int a2, int a3, _BYTE *a4)
{
  int result; // r0

  *a4 = 8;
  result = sub_8060D34(a1, a2, &unk_8060E7C, 8);
  if ( result != 255 )
    a4[1] = result;
  return result;
}

