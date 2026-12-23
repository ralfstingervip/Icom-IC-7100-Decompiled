// Function: sub_20000026 @ 0x20000026
int __fastcall sub_20000026(int a1)
{
  int *v1; // r4
  int result; // r0

  v1 = off_200002B8;
  *(_WORD *)off_200002B8 &= ~4u;
  sub_2000000C(a1);
  result = *(unsigned __int16 *)v1 | 4;
  *(_WORD *)v1 = result;
  return result;
}

