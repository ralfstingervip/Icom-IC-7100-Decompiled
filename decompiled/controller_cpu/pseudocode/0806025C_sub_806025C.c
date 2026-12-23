// Function: sub_806025C @ 0x0806025C
int __fastcall sub_806025C(int a1, int a2, int a3, _BYTE *a4)
{
  int result; // r0

  *a4 = 7;
  result = sub_8060D34(a1, a2, 134614652, 8);
  if ( result != 255 )
    a4[1] = result;
  return result;
}

