// Function: sub_8033776 @ 0x08033776
int *__fastcall sub_8033776(int *result, int a2)
{
  int v2; // r1

  if ( a2 )
    v2 = *result | 1;
  else
    v2 = *result & 0xFFFE;
  *result = v2;
  return result;
}

