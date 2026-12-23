// Function: sub_80311C4 @ 0x080311C4
int sub_80311C4()
{
  int v0; // r0
  unsigned __int16 i; // r1
  int v2; // r0
  unsigned __int16 j; // r1
  unsigned __int16 v5; // [sp+0h] [bp-20h] BYREF
  char v6; // [sp+2h] [bp-1Eh]
  char v7; // [sp+3h] [bp-1Dh]
  unsigned __int16 v8; // [sp+4h] [bp-1Ch]
  __int16 v9; // [sp+8h] [bp-18h]

  sub_803310C(byte_20000008, 3200);
  byte_20001FAE = -1;
  sub_8001E54((int)&GPIOD_CRL, 32);
  v0 = 20;
  do
  {
    for ( i = 0; ; i = v8 + 1 )
    {
      v8 = i;
      if ( i >= 0x7D0u )
        break;
    }
    --v0;
  }
  while ( v0 );
  word_20001FAA = 0;
  do
  {
    sub_8001E1E((int)&v5);
    v5 = -256;
    ((void (__fastcall *)(int *, unsigned __int16 *))loc_8001D58)(&GPIOD_CRL, &v5);
    sub_8001E54((int)&GPIOD_CRL, 8);
    sub_8001E58((int)&GPIOD_CRL, 16);
    sub_8001E58((int)&GPIOD_CRL, 128);
    sub_8001E54((int)&GPIOD_CRL, 128);
    v9 = sub_8001E3E((int)&GPIOD_CRL);
    sub_8001E58((int)&GPIOD_CRL, 8);
    v7 = 16;
    v6 = 3;
    ((void (__fastcall *)(int *, unsigned __int16 *))loc_8001D58)(&GPIOD_CRL, &v5);
  }
  while ( v9 < 0 && (unsigned __int16)word_20001FAA < 0xFAu );
  sub_8001E54((int)&GPIOD_CRL, 8);
  LOBYTE(v5) = dword_4001140C;
  byte_2000104A = 56;
  dword_40011414 = 64;
  HIBYTE(v5) = 47;
  dword_4001140C = v5;
  dword_40011410 = 64;
  sub_8001E58((int)&GPIOD_CRL, 8);
  v2 = 20;
  do
  {
    for ( j = 0; ; j = v8 + 1 )
    {
      v8 = j;
      if ( j >= 0x7D0u )
        break;
    }
    --v2;
  }
  while ( v2 );
  sub_80313FC();
  LOBYTE(v5) = dword_4001140C;
  dword_40011414 = 64;
  HIBYTE(v5) = -56;
  dword_4001140C = v5;
  dword_40011410 = 64;
  return sub_8001E58((int)&GPIOD_CRL, 8);
}

