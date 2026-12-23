// Function: sub_803264A @ 0x0803264A
int sub_803264A()
{
  int v0; // r1
  int v2; // [sp+0h] [bp-10h]

  LOWORD(v2) = sub_8001E3E((int)&GPIOA_CRL);
  v0 = BYTE1(v2) & 8;
  if ( v0 == (byte_20001E35 & 8) )
  {
    byte_20001E35 = byte_20001E35 & 0xF7 | (8 * (((~BYTE1(v2) << 24) & 0x8000000) != 0));
    if ( v0 )
      return ((int (__fastcall *)(_WORD))sub_80326C6)(v2);
    sub_8032692((unsigned int)(~BYTE1(v2) << 24) >> 27);
  }
  else if ( v0 )
  {
    return v2;
  }
  return ((int (__fastcall *)(_WORD))sub_80326E8)(v2);
}

