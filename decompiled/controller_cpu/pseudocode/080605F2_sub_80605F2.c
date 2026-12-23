// Function: sub_80605F2 @ 0x080605F2
int __fastcall sub_80605F2(int a1, int a2, int a3, _BYTE *a4)
{
  int result; // r0

  *a4 = 20;
  result = sub_8060D34(a1, a2, &unk_8060EC0, 5);
  if ( result != 255 )
    a4[1] = result;
  return result;
}

