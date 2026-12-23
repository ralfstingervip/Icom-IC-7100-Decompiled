// Function: sub_80022C0 @ 0x080022C0
__int16 *__fastcall sub_80022C0(__int16 *result, int a2)
{
  bool v2; // zf
  __int16 v3; // r1
  __int16 v4; // r1

  v2 = a2 == 0;
  v3 = *result;
  if ( v2 )
    v4 = v3 & 0xFFFE;
  else
    v4 = v3 | 1;
  *result = v4;
  return result;
}

