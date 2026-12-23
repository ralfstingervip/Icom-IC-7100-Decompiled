// Function: sub_802EE58 @ 0x0802EE58
unsigned __int8 *__fastcall sub_802EE58(unsigned __int8 *result, unsigned int a2)
{
  int v2; // r2

  v2 = ((unsigned __int8)byte_200010F6 >> 1) & 3;
  if ( v2 == 1 )
    return sub_8004596((int)&unk_802EE9C, (unsigned int)result, a2, 0);
  if ( v2 == 2 )
    return sub_8004596((int)&unk_802EEA4, (unsigned int)result, a2, 0);
  return result;
}

