// Function: sub_8032960 @ 0x08032960
__int16 *sub_8032960()
{
  __int16 *result; // r0
  char v1; // r2
  char *v2; // r1
  int v3; // r2
  _BYTE v4[36]; // [sp+4h] [bp-24h] BYREF

  result = (__int16 *)&byte_20001F84;
  if ( (byte_20001F84 & 2) == 0 )
  {
    if ( (byte_20001F84 & 0x20) != 0 )
    {
      __disable_irq();
      byte_20001F84 &= ~0x20u;
      __enable_irq();
      v1 = -15;
LABEL_7:
      byte_20001C8C = v1;
      byte_20001F27 = 1;
      __disable_irq();
      byte_20001F84 |= 2u;
      byte_20001F28 = 0;
      sub_8001A30((int)&USART3_SR, 254);
      byte_20001F29 = -2;
      sub_8001A00(&USART3_SR, 0x26u, 1);
      __enable_irq();
      result = &word_20001F88;
      HIBYTE(word_20001F8A) = 0;
      return result;
    }
    if ( (byte_20001F84 & 0x40) != 0 )
    {
      if ( HIBYTE(word_20001F10) < 5u )
        return result;
      HIBYTE(word_20001F10) = 0;
      v1 = -16;
      goto LABEL_7;
    }
    v2 = (char *)&byte_20001E24;
    if ( (byte_20001F84 & 0x10) != 0 )
    {
      __disable_irq();
      byte_20001F84 &= ~0x10u;
      __enable_irq();
      __disable_irq();
      sub_8030688(dword_20001E44, &byte_20001E24, 0x20u);
      __enable_irq();
      v3 = 32;
      v2 = (char *)dword_20001E44;
      return (__int16 *)sub_8032B38(0, v2, v3);
    }
    if ( (unsigned __int8)byte_20001E24 == 1 && (unsigned __int8)word_20001F88 >= 0x7Du )
    {
      LOBYTE(word_20001F88) = 0;
      sub_8032A52(v4);
      return (__int16 *)sub_8032B38(80, v4, 17);
    }
    if ( HIBYTE(word_20001F8A) >= 0x19u )
    {
      v3 = 1;
      return (__int16 *)sub_8032B38(0, v2, v3);
    }
    return (__int16 *)sub_8032A94();
  }
  return result;
}

