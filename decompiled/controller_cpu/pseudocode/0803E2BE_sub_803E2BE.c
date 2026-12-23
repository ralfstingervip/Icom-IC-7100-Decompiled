// Function: sub_803E2BE @ 0x0803E2BE
unsigned __int8 *__fastcall sub_803E2BE(unsigned __int8 *result, int a2)
{
  unsigned __int8 *v2; // r4
  bool v3; // zf

  v2 = result;
  if ( !a2 )
  {
    sub_802EEAC(*result, result[1], result[2]);
    sub_802F0FA(*v2, v2[1], v2[3]);
    goto LABEL_11;
  }
  v3 = a2 == 1;
  if ( a2 != 1 )
    v3 = a2 == 2;
  if ( v3 || a2 == 3 )
  {
    sub_802EEAC((unsigned __int8)(*result + 6), result[1], (unsigned __int8)(result[2] - 6));
    sub_802F0FA(*v2, v2[1], v2[3]);
LABEL_11:
    JUMPOUT(0x803A9C0);
  }
  return result;
}

