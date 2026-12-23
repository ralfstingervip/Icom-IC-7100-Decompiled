// Function: sub_806064A @ 0x0806064A
int __fastcall sub_806064A(int a1, int a2, int a3, _BYTE *a4)
{
  int result; // r0

  *a4 = 28;
  result = sub_8060D34(a1, a2, &unk_8060F04, 4);
  if ( result != 255 )
    a4[1] = result;
  return result;
}

