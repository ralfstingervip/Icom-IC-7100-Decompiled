// Function: sub_2000007E @ 0x2000007E
int __fastcall sub_2000007E(unsigned __int8 *a1)
{
  unsigned __int16 *v1; // r4
  unsigned int v2; // r0
  unsigned int v3; // r5
  int v4; // r6
  int v5; // r7
  int v6; // t1

  v1 = (unsigned __int16 *)(a1 + 4);
  v2 = a1[3] + (a1[2] << 8) + (a1[1] << 16);
  v3 = v2 + 0x8000000;
  if ( v2 < 0x1000 )
    return 4;
  sub_200002F4();
  sub_20000374(52);
  v5 = 64;
  do
  {
    v6 = *v1++;
    v4 = sub_20000318(v3, v6);
    if ( v4 != 4 )
      break;
    v3 += 2;
    --v5;
  }
  while ( v5 );
  sub_20000304();
  return v4;
}

