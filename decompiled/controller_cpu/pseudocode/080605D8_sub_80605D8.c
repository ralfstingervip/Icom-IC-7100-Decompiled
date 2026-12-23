// Function: sub_80605D8 @ 0x080605D8
int __fastcall sub_80605D8(int a1, int a2, int a3, _BYTE *a4)
{
  int result; // r0

  *a4 = 19;
  result = sub_8060D34(a1, a2, &unk_8060EA4, 5);
  if ( result != 255 )
    a4[1] = result;
  return result;
}

