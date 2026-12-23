// Function: sub_8032918 @ 0x08032918
int __fastcall sub_8032918(int a1, int a2, int a3, int a4)
{
  __int16 *v4; // r0

  __disable_irq();
  byte_20001F84 |= 0x40u;
  byte_20001F84 |= 0x10u;
  __enable_irq();
  HIBYTE(word_20001F88) = 0;
  v4 = &word_20001F10;
  HIBYTE(word_20001F10) = 5;
  while ( 1 )
  {
    sub_8032960(v4);
    if ( (byte_20001F84 & 0x40) == 0 )
      break;
    v4 = (__int16 *)HIBYTE(word_20001F88);
    if ( HIBYTE(word_20001F88) >= 0x4Bu )
    {
      __disable_irq();
      byte_20001F84 &= ~0x40u;
      __enable_irq();
      return a4;
    }
  }
  return a4;
}

