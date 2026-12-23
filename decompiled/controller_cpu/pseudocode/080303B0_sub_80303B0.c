// Function: sub_80303B0 @ 0x080303B0
unsigned int __fastcall sub_80303B0(int a1, char a2, unsigned __int8 *a3)
{
  int v3; // r4
  unsigned int v4; // r7
  unsigned int v5; // r12
  __int16 v6; // lr
  int v7; // r0
  __int16 v8; // r12
  unsigned int v9; // r7

  v3 = (unsigned __int8)(46 * (90 - (unsigned int)a3[2]) / 0x5A);
  v4 = (unsigned __int16)(a3[3] + (a3[4] << 8));
  v5 = v4;
  v6 = 1;
  if ( v4 < 0x169 )
  {
    if ( v4 >= 0xB5 )
    {
      v6 = -1;
      v5 = (unsigned __int16)(v4 - 180);
    }
    if ( v5 >= 0x5B )
      LOWORD(v5) = 180 - v5;
  }
  else
  {
    LOWORD(v5) = 0;
  }
  v7 = a1 + (__int16)(v6 * word_8030470[(unsigned __int16)v5]) * v3 / 10000;
  v8 = 1;
  if ( v4 >= 0x169 )
    LOWORD(v4) = 0;
  v9 = (unsigned __int16)(v4 + 90);
  if ( v9 >= 0x169 )
    v9 = (unsigned __int16)(v9 - 360);
  if ( v9 >= 0xB5 )
  {
    v8 = -1;
    v9 = (unsigned __int16)(v9 - 180);
  }
  if ( v9 >= 0x5B )
    LOWORD(v9) = 180 - v9;
  return sub_8030124(
           (unsigned __int8)v7,
           (unsigned __int8)(a2 - v3 * (__int16)(v8 * word_8030470[(unsigned __int16)v9]) / 10000),
           a3[1],
           *a3);
}

