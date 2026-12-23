// Function: sub_8034ED4 @ 0x08034ED4
unsigned __int8 *sub_8034ED4()
{
  unsigned __int16 v0; // r1
  int v1; // r1
  int v2; // r0
  char *v3; // r6
  bool v4; // zf
  bool v5; // zf
  bool v6; // zf
  bool v7; // zf
  unsigned __int8 *result; // r0
  char v9; // r3
  unsigned int v10; // r1
  int v11; // [sp+0h] [bp-98h]
  int v12; // [sp+4h] [bp-94h]
  unsigned __int8 v13; // [sp+8h] [bp-90h] BYREF
  _BYTE v14[3]; // [sp+9h] [bp-8Fh] BYREF
  _BYTE v15[4]; // [sp+Ch] [bp-8Ch] BYREF
  _DWORD v16[34]; // [sp+10h] [bp-88h] BYREF

  sub_80404A6(v14, 0, &v13);
  v0 = (unsigned __int8)byte_2000106E + ((unsigned __int8)byte_2000106F << 8);
  if ( (unsigned __int16)((unsigned __int8)byte_2000106B + ((unsigned __int8)byte_2000106C << 8)) < 0xADu )
  {
    v3 = (char *)&unk_805B75C + 5120 * (unsigned __int8)byte_2000106C + 20 * (unsigned __int8)byte_2000106B;
    v12 = (unsigned __int8)v3[1];
    v11 = v0;
    v1 = v14[0];
    v2 = *(_DWORD *)&v3[8 * v13 + 4];
  }
  else
  {
    v12 = 1;
    v11 = v0;
    v1 = v14[0];
    v2 = *((_DWORD *)&unk_805B75C + 2 * v13 + 861);
  }
  sub_80401BC(v2, v1, 2);
  sub_8030688(v16, (int *)&byte_2000106B, 0x6Fu);
  v15[0] = 0;
  v15[1] = 15;
  v15[2] = -91;
  v15[3] = 113;
  sub_803BD58(v15, 1, v13, v16, v11, v12);
  sub_8040234(
    (unsigned __int16)((unsigned __int8)byte_20001070 + ((unsigned __int8)byte_20001071 << 8)),
    (unsigned __int16)((unsigned __int8)byte_2000106E + ((unsigned __int8)byte_2000106F << 8)));
  v4 = byte_200010D9 == 1;
  if ( byte_200010D9 != 1 )
    v4 = byte_200010D8 == 1;
  if ( v4 )
    sub_802FBE8(1u, 0x10u, 163, 27, 1);
  v5 = byte_200010D9 == 2;
  if ( byte_200010D9 != 2 )
    v5 = byte_200010D8 == 2;
  if ( v5 )
    sub_802FBE8(1u, 0x2Cu, 163, 27, 1);
  v6 = byte_200010D9 == 3;
  if ( byte_200010D9 != 3 )
    v6 = byte_200010D8 == 3;
  if ( v6 )
    sub_802FBE8(1u, 0x48u, 163, 27, 1);
  v7 = byte_200010D9 == 4;
  if ( byte_200010D9 != 4 )
    v7 = byte_200010D8 == 4;
  if ( v7 )
    sub_802FBE8(1u, 0x64u, 163, 27, 1);
  result = (unsigned __int8 *)(unsigned __int8)byte_200010D9;
  switch ( byte_200010D9 )
  {
    case 5:
      sub_802FBE8(0xADu, 0x11u, 25, 35, 1);
      v9 = 39;
      v10 = 15;
      break;
    case 6:
      sub_802FBE8(0xADu, 0x3Du, 25, 35, 1);
      v9 = 39;
      v10 = 59;
      break;
    case 7:
      sub_802FBE8(0xADu, 0x6Bu, 25, 19, 1);
      v9 = 23;
      v10 = 105;
      break;
    default:
      return result;
  }
  return sub_802F002(0xABu, v10, 29, v9);
}

