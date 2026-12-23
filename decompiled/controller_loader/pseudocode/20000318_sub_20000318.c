// Function: sub_20000318 @ 0x20000318
int __fastcall sub_20000318(_WORD *a1, __int16 a2)
{
  int result; // r0
  int *v5; // r4
  int *v6; // r4

  result = sub_200003E4(0x2000);
  if ( a1 >= (_WORD *)off_200003D8 )
  {
    if ( result == 4 )
    {
      v6 = off_200003D4;
      off_200003D4[16] |= 1u;
      *a1 = a2;
      result = sub_20000420(0x2000);
      v6[16] &= 0x1FFEu;
    }
  }
  else if ( result == 4 )
  {
    v5 = off_200003D4;
    *off_200003D4 |= 1u;
    *a1 = a2;
    result = sub_20000400(0x2000);
    *v5 &= 0x1FFEu;
  }
  return result;
}

