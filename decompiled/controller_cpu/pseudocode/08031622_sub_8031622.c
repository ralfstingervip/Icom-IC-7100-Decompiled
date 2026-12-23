// Function: sub_8031622 @ 0x08031622
int __fastcall sub_8031622(int a1, int a2, int a3, int a4)
{
  int v4; // r5
  int v5; // r6
  int v6; // r0

  v4 = byte_20001E32 & 0xE0;
  LOBYTE(v5) = 5;
  while ( 1 )
  {
    v6 = ~(unsigned __int8)sub_8001E3E((int)&GPIOB_CRL) & 0xE0;
    if ( v6 == v4 )
      break;
    v5 = (unsigned __int8)(v5 - 1);
    if ( !v5 )
    {
      byte_20001E32 = v6;
      return a4;
    }
  }
  return a4;
}

