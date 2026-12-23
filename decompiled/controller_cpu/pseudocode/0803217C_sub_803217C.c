// Function: sub_803217C @ 0x0803217C
__int16 *sub_803217C()
{
  __int16 *result; // r0
  char v1; // [sp+0h] [bp-20h] BYREF
  char v2; // [sp+1h] [bp-1Fh]
  char v3; // [sp+2h] [bp-1Eh]
  char v4; // [sp+3h] [bp-1Dh]
  int v5; // [sp+4h] [bp-1Ch] BYREF
  char v6; // [sp+8h] [bp-18h]
  char v7; // [sp+9h] [bp-17h]
  char v8; // [sp+Ah] [bp-16h]
  _WORD v9[10]; // [sp+Ch] [bp-14h] BYREF

  word_20001F22 = 0;
  word_20001F24 = 0;
  byte_20001F1D = 0;
  LOBYTE(word_20001F12) = 0;
  byte_20001F1E = 0;
  byte_20001F1F = 0;
  byte_20001F20 = 1;
  byte_20001F1C = 1;
  __disable_irq();
  sub_8001E66(3, 0);
  v5 = 1;
  v6 = 0;
  v7 = 16;
  v8 = 1;
  sub_8040AA8(&v5);
  v1 = 6;
  v2 = 1;
  v3 = 1;
  v4 = 0;
  sub_8033924(&v1);
  sub_8001E66(3, 1);
  v5 = 2;
  v6 = 0;
  v7 = 16;
  v8 = 1;
  sub_8040AA8(&v5);
  v1 = 7;
  v2 = 1;
  v3 = 1;
  v4 = 0;
  sub_8033924(&v1);
  sub_8001CEE(16, 1);
  sub_8001E90(TIM6_CR1);
  sub_80022AE((int)v9);
  v9[2] = 122;
  v9[0] = 31;
  sub_800203C(TIM6_CR1, (int)v9);
  v1 = 54;
  v2 = 1;
  v3 = 1;
  v4 = 1;
  sub_8033924(&v1);
  sub_80022D4((int)TIM6_CR1, 1, 1);
  result = sub_80022C0((__int16 *)TIM6_CR1, 1);
  __enable_irq();
  return result;
}

