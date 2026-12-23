// Function: sub_8031650 @ 0x08031650
__int64 __fastcall sub_8031650(int a1, int a2, int a3, int a4)
{
  int v4; // r5
  __int16 v5; // r0
  int v6; // r5
  int v7; // r0
  __int64 v9; // [sp+0h] [bp-18h]

  WORD1(v9) = HIWORD(a3);
  HIWORD(v9) = HIWORD(a4);
  BYTE5(v9) = byte_20001E35 & 1;
  BYTE4(v9) = byte_20001E35 & 0x30;
  LOBYTE(v4) = 5;
  while ( 1 )
  {
    v5 = sub_8001E3E((int)&GPIOA_CRL);
    BYTE1(v9) = HIBYTE(v5) & 1;
    LOBYTE(v9) = ~(_BYTE)v5 & 0x30;
    if ( (unsigned __int16)v9 == WORD2(v9) )
      break;
    v4 = (unsigned __int8)(v4 - 1);
    if ( !v4 )
    {
      byte_20001E35 = HIBYTE(v5) & 1 | byte_20001E35 & 0xCE | v9;
      break;
    }
  }
  BYTE4(v9) = byte_20001E35 & 4;
  LOBYTE(v6) = 5;
  while ( 1 )
  {
    v7 = sub_8001E3E((int)&GPIOD_CRL) & 4;
    LOBYTE(v9) = v7;
    if ( v7 == BYTE4(v9) )
      break;
    v6 = (unsigned __int8)(v6 - 1);
    if ( !v6 )
    {
      byte_20001E35 = byte_20001E35 & 0xFB | v7;
      return v9;
    }
  }
  return v9;
}

