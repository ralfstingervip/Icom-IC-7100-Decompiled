// Function: sub_8039EB0 @ 0x08039EB0
unsigned __int8 *sub_8039EB0()
{
  int v0; // r0
  char v1; // r0
  char v2; // r0
  char v3; // r0
  char v4; // r0
  char v5; // r0
  unsigned __int8 *result; // r0
  int v7; // [sp+Ch] [bp-24h] BYREF
  unsigned __int8 v8; // [sp+10h] [bp-20h] BYREF
  _BYTE v9[3]; // [sp+11h] [bp-1Fh] BYREF
  int v10; // [sp+14h] [bp-1Ch] BYREF
  void *v11; // [sp+18h] [bp-18h]
  int v12; // [sp+1Ch] [bp-14h]

  v7 = 0;
  v10 = 0;
  v11 = 0;
  v12 = 0;
  sub_80404A6(&v8, 0, v9);
  if ( (unsigned __int16)((unsigned __int8)byte_20001156 + ((unsigned __int8)byte_20001157 << 8)) < 0xADu )
    v0 = *((_DWORD *)&unk_805B75C
         + 1280 * (unsigned __int8)byte_20001157
         + 5 * (unsigned __int8)byte_20001156
         + 2 * v9[0]
         + 1);
  else
    v0 = *((_DWORD *)&unk_805B75C + 2 * v9[0] + 861);
  sub_80401BC(v0, v8, 0);
  sub_802F0FA(0, 0xEu, 114);
  sub_802EEAC(1u, 0x7Fu, 198);
  sub_802F0FA(0xC7u, 0xEu, 114);
  v7 = 202972809;
  LOBYTE(v10) = 3;
  LOWORD(v12) = 3;
  v11 = &unk_803A2D0;
  sub_803A5D4(&v7, &v10, 0);
  v1 = sub_802FD88(3, (int)v11, 3, 0, 0);
  LOBYTE(v7) = v1 + v7;
  BYTE2(v7) = 6;
  LOBYTE(v10) = 7;
  LOWORD(v12) = 1;
  v11 = &unk_803A2D8;
  sub_803A5D4(&v7, &v10, 0);
  v7 = 202383017;
  BYTE1(v12) = 0;
  LOBYTE(v10) = 3;
  sub_802FD28((int)&unk_2000120C, 2);
  LOBYTE(v12) = v2;
  v11 = &unk_2000120C;
  sub_803A5D4(&v7, &v10, 0);
  v7 = 205141887;
  BYTE1(v12) = 2;
  LOBYTE(v10) = 3;
  sub_802FD28((int)&unk_2000120E, 8);
  LOBYTE(v12) = v3;
  v11 = &unk_2000120E;
  sub_803A5D4(&v7, &v10, 0);
  v7 = 205670007;
  BYTE1(v12) = 2;
  LOBYTE(v10) = 7;
  sub_802FD28((int)&unk_20001216, 10);
  LOBYTE(v12) = v4;
  v11 = &unk_20001216;
  sub_803A5D4(&v7, &v10, 0);
  v7 = 205673847;
  BYTE1(v12) = 2;
  LOBYTE(v10) = 7;
  sub_802FD28((int)&unk_20001220, 11);
  LOBYTE(v12) = v5;
  v11 = &unk_20001220;
  sub_803A5D4(&v7, &v10, 0);
  sub_8030348(7u, 0x13u);
  sub_803C0DE(166, 101, 31, 24, &unk_804BDCC, 6, 5);
  result = (unsigned __int8 *)(unsigned __int8)byte_2000122B;
  if ( byte_2000122B == 2 )
  {
    sub_802FBE8(0xA8u, 0x67u, 27, 20, 1);
    return sub_802F002(0xA6u, 0x65u, 31, 24);
  }
  return result;
}

