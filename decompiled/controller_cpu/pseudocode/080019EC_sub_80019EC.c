// Function: sub_80019EC @ 0x080019EC
int __fastcall sub_80019EC(int result, int a2)
{
  bool v2; // zf
  __int16 v3; // r1
  __int16 v4; // r1

  v2 = a2 == 0;
  v3 = *(_WORD *)(result + 12);
  if ( v2 )
    v4 = v3 & 0xDFFF;
  else
    v4 = v3 | 0x2000;
  *(_WORD *)(result + 12) = v4;
  return result;
}

