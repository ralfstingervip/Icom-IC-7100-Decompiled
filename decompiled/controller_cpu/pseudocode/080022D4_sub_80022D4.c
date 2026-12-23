// Function: sub_80022D4 @ 0x080022D4
int __fastcall sub_80022D4(int result, __int16 a2, int a3)
{
  bool v3; // zf
  __int16 v4; // r2
  __int16 v5; // r1

  v3 = a3 == 0;
  v4 = *(_WORD *)(result + 12);
  if ( v3 )
    v5 = v4 & ~a2;
  else
    v5 = a2 | v4;
  *(_WORD *)(result + 12) = v5;
  return result;
}

