// Function: sub_80603BE @ 0x080603BE
int __fastcall sub_80603BE(int a1, int a2, int a3, _BYTE *a4)
{
  int result; // r0

  *a4 = 22;
  result = sub_8060D34(a1, a2, &unk_8066A34, 5);
  if ( result != 255 )
    a4[1] = result;
  return result;
}

