// Function: sub_803337C @ 0x0803337C
int sub_803337C()
{
  unsigned int v0; // r0
  int result; // r0
  int v2; // r2
  int i; // r3
  int v4; // r5

  v0 = ((unsigned int)SCB_AIRCR >> 8) & 7;
  if ( v0 == 7 )
  {
    result = -17;
  }
  else
  {
    dword_2001345C = byte_8033464[v0];
    dword_20013460 = byte_803345C[v0];
    result = 0;
  }
  v2 = dword_E000E004 + 1;
  for ( i = 0; i < 8 * v2; ++i )
  {
    v4 = NVIC_IPR0[i];
    if ( !(_BYTE)v4 )
      v4 |= dword_20013460;
    if ( (v4 & 0xFF00) == 0 )
      v4 |= dword_20013460 << 8;
    if ( (v4 & 0xFF0000) == 0 )
      v4 |= dword_20013460 << 16;
    if ( (v4 & 0xFF000000) == 0 )
      v4 |= dword_20013460 << 24;
    NVIC_IPR0[i] = v4;
  }
  return result;
}

