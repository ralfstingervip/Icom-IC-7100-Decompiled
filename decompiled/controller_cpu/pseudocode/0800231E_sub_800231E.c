// Function: sub_800231E @ 0x0800231E
__int16 *__fastcall sub_800231E(__int16 *result, int a2)
{
  bool v2; // zf
  __int16 v3; // r1
  __int16 v4; // r1

  v2 = a2 == 0;
  v3 = *result;
  if ( v2 )
    v4 = v3 & 0xFFFB;
  else
    v4 = v3 | 4;
  *result = v4;
  return result;
}

