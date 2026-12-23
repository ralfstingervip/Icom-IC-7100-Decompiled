// Function: sub_803A12C @ 0x0803A12C
unsigned __int8 *sub_803A12C()
{
  int v0; // r0
  int v1; // r2
  char v2; // r0
  int v3; // r6
  _DWORD *v4; // r8
  int v5; // r0
  unsigned int v6; // r0
  unsigned __int8 *result; // r0
  char v8; // r3
  unsigned int v9; // r1
  unsigned __int8 v10; // [sp+8h] [bp-30h] BYREF
  char v11; // [sp+9h] [bp-2Fh] BYREF
  _BYTE v12[2]; // [sp+Ah] [bp-2Eh] BYREF
  int v13; // [sp+Ch] [bp-2Ch] BYREF
  int v14; // [sp+10h] [bp-28h] BYREF
  char *v15; // [sp+14h] [bp-24h]
  int v16; // [sp+18h] [bp-20h]

  v13 = 0;
  v14 = 0;
  v15 = 0;
  v16 = 0;
  sub_80404A6(&v10, 0, v12);
  if ( (unsigned __int16)((unsigned __int8)byte_20001156 + ((unsigned __int8)byte_20001157 << 8)) < 0xADu )
    v0 = *((_DWORD *)&unk_805B75C
         + 1280 * (unsigned __int8)byte_20001157
         + 5 * (unsigned __int8)byte_20001156
         + 2 * v12[0]
         + 1);
  else
    v0 = *((_DWORD *)&unk_805B75C + 2 * v12[0] + 861);
  sub_80401BC(v0, v10, 1);
  v13 = 1906642688;
  sub_803A48C(&v13, 38, v1);
  v13 = 211555076;
  BYTE1(v16) = 0;
  if ( byte_2000115A )
    v2 = 3;
  else
    v2 = 7;
  LOBYTE(v14) = v2;
  v3 = 0;
  v4 = &dword_20001044;
  do
  {
    BYTE1(v13) = (HIBYTE(v13) + 2) * v3 + 19;
    sub_802FD28((int)v4 + 279, 26);
    LOBYTE(v16) = v5;
    if ( v5 )
    {
      v6 = sub_802FD88((unsigned __int8)v14, (int)v4 + 279, v5, 0, 0);
      if ( BYTE2(v13) < v6 )
      {
        sub_802FD88((unsigned __int8)v14, (int)v4 + 279, (unsigned __int8)v16, BYTE2(v13), (int)&v11);
        LOBYTE(v16) = v11;
      }
      v15 = (char *)v4 + 279;
      sub_803A5D4(&v13, &v14, 0);
    }
    ++v3;
    v4 = (_DWORD *)((char *)v4 + 26);
  }
  while ( v3 < 7 );
  sub_8040234((unsigned __int8)byte_20001159, (unsigned __int8)byte_20001158);
  result = (unsigned __int8 *)(unsigned __int8)byte_20001211;
  switch ( byte_20001211 )
  {
    case 2:
      sub_802FBE8(0xADu, 0x11u, 25, 35, 1);
      v8 = 39;
      v9 = 15;
      break;
    case 3:
      sub_802FBE8(0xADu, 0x3Du, 25, 35, 1);
      v8 = 39;
      v9 = 59;
      break;
    case 4:
      sub_802FBE8(0xADu, 0x6Bu, 25, 19, 1);
      v8 = 23;
      v9 = 105;
      break;
    default:
      return result;
  }
  return sub_802F002(0xABu, v9, 29, v8);
}

