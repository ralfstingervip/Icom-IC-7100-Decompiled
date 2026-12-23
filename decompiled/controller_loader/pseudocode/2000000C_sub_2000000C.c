// Function: sub_2000000C @ 0x2000000C
int __fastcall sub_2000000C(int a1)
{
  int *v1; // r4
  int result; // r0

  v1 = off_200002B4[0];
  sub_200002D4(off_200002B4[0], a1);
  do
    result = sub_200002E4(v1, 64);
  while ( !result );
  return result;
}

