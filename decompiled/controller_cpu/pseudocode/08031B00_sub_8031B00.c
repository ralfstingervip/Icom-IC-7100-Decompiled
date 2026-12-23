// Function: sub_8031B00 @ 0x08031B00
int __fastcall sub_8031B00(int a1, int a2, int a3, int a4)
{
  char v4; // r0
  char v5; // r0

  sub_8001A9C(byte_200017B5);
  sub_8001E5C((int)&GPIOE_CRL, 1, (unsigned __int8)byte_200017B6 >> 7);
  sub_8001E5C((int)&GPIOE_CRL, 2, ((unsigned __int8)byte_200017B6 >> 6) & 1);
  sub_8001E5C((int)&GPIOE_CRL, 128, ((unsigned __int8)byte_200017B6 >> 5) & 1);
  sub_8001E5C((int)&GPIOE_CRL, 256, ((unsigned __int8)byte_200017B6 >> 4) & 1);
  sub_8001E5C((int)&GPIOE_CRL, 512, ((unsigned __int8)byte_200017B6 >> 3) & 1);
  sub_8001E5C((int)&GPIOE_CRL, 1024, ((unsigned __int8)byte_200017B6 >> 2) & 1);
  sub_8001E5C((int)&GPIOE_CRL, 0x8000, ((unsigned __int8)byte_200017B6 >> 1) & 1);
  v4 = byte_20001B6A;
  if ( (unsigned __int8)byte_20001B6A >= 3u )
  {
    if ( (unsigned __int8)byte_20001B6A >= 0xFDu )
      v4 = -4;
  }
  else
  {
    v4 = 3;
  }
  byte_20001FA8 = v4;
  v5 = byte_20001B6B;
  if ( (unsigned __int8)byte_20001B6B >= 3u )
  {
    if ( (unsigned __int8)byte_20001B6B >= 0xFDu )
      v5 = -4;
  }
  else
  {
    v5 = 3;
  }
  byte_20001FA9 = v5;
  return sub_8032278(a4);
}

