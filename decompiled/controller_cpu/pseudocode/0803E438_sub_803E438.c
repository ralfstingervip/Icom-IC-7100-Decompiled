// Function: sub_803E438 @ 0x0803E438
int sub_803E438()
{
  char *v0; // r4
  bool v1; // zf
  int v2; // r5
  _BYTE *v3; // r6
  int result; // r0

  sub_8045006((byte_2000104D & 0x10) == 0);
  v0 = &byte_20001E64;
  byte_20001E64 = byte_20001063;
  byte_20001E65 = byte_20001064;
  byte_20001E66 = byte_20001065;
  byte_20001E67 = byte_20001066;
  byte_20001E68 = byte_20001067;
  byte_20001E69 = byte_20001068;
  byte_20001E6A = byte_20001069;
  byte_20001E6B = byte_2000106A;
  v1 = byte_2000104E == 1;
  if ( byte_2000104E != 1 )
    v1 = byte_2000104E == 2;
  if ( v1 )
  {
    byte_20001E6C = byte_200010DD;
    byte_20001E6D = byte_200010DE;
    byte_20001E6E = byte_200010DF;
    byte_20001E6F = byte_200010E0;
  }
  byte_20001E70 = byte_2000128F;
  byte_20001E71 = byte_20001290;
  byte_20001E72 = byte_20001291;
  byte_20001E73 = byte_20001292;
  byte_20001E74 = byte_200013C8;
  byte_20001E75 = byte_200013C9;
  byte_20001E76 = byte_200013CA;
  byte_20001E77 = byte_200013CB;
  v2 = 0;
  v3 = &unk_20001E78;
  do
  {
    result = (unsigned __int8)*v0;
    if ( !*v0 )
    {
      *v3 = result;
      result = sub_804502A((unsigned __int8)v2);
    }
    ++v2;
    ++v3;
    ++v0;
  }
  while ( v2 < 20 );
  return result;
}

