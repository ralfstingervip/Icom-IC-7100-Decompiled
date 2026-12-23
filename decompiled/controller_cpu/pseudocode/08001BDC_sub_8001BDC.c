// Function: sub_8001BDC @ 0x08001BDC
int sub_8001BDC()
{
  int v1[2]; // [sp+0h] [bp-18h] BYREF
  __int16 v2; // [sp+8h] [bp-10h]
  __int16 v3; // [sp+Ah] [bp-Eh]
  __int16 v4; // [sp+Ch] [bp-Ch]

  sub_8001CEE(0x40000, 1);
  sub_80018A0(&USART3_SR);
  sub_80019D4((int)v1);
  v1[0] = 38400;
  v1[1] = 0;
  v2 = 0;
  v4 = 0;
  v3 = 12;
  sub_800192A((int)&USART3_SR, v1);
  return sub_80019EC((int)&USART3_SR, 1);
}

