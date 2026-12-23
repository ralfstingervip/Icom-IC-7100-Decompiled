// Function: sub_8031182 @ 0x08031182
int __fastcall sub_8031182(int a1, int a2, int a3, int a4)
{
  if ( byte_200017B9 != byte_20001FB8 )
  {
    sub_8001B60((unsigned __int8)byte_200017B9);
    byte_20001FB8 = byte_200017B9;
  }
  if ( byte_200017B8 != byte_20001FB9 )
  {
    sub_8002352((int)&TIM4_CR1, 2 * (unsigned __int8)byte_200017B8);
    byte_20001FB9 = byte_200017B8;
  }
  return a4;
}

