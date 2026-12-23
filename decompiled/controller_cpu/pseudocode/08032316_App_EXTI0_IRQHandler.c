// Function: App_EXTI0_IRQHandler @ 0x08032316
char *App_EXTI0_IRQHandler()
{
  char *result; // r0
  __int16 v1; // r1
  __int16 v2; // [sp+10h] [bp-10h]
  unsigned __int8 v3; // [sp+14h] [bp-Ch]

  sub_8040B16(1);
  v3 = sub_8001E3E((int)&GPIOD_CRL);
  result = &byte_20001E24;
  HIBYTE(v2) = byte_20001E3B;
  LOBYTE(v2) = byte_20001E3C;
  if ( (v3 & 1) == ((v3 >> 1) & 1) )
    v1 = v2 - 1;
  else
    v1 = v2 + 1;
  byte_20001E3B = HIBYTE(v1);
  byte_20001E3C = v1;
  return result;
}

