// Function: sub_8033924 @ 0x08033924
int __fastcall sub_8033924(char *a1)
{
  char v1; // r3
  int v2; // r2
  int v3; // r0
  int v4; // r2
  int result; // r0

  v1 = *a1;
  v2 = (unsigned __int8)*a1;
  if ( a1[3] )
  {
    NVIC_IPR0[v2] = 16
                  * ((0xFu >> ((unsigned __int16)(1792 - (SCB_AIRCR & 0x700)) >> 8)) & a1[2]
                   | (a1[1] << (4 - ((unsigned __int16)(1792 - (SCB_AIRCR & 0x700)) >> 8))));
    v3 = (unsigned __int8)*a1;
    v4 = v3 >> 5;
    result = 1 << (v3 & 0x1F);
    NVIC_ISER0[v4] = result;
  }
  else
  {
    result = v2 >> 5;
    NVIC_ICER0[v2 >> 5] = 1 << (v1 & 0x1F);
  }
  return result;
}

