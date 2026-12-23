// Function: sub_8057F68 @ 0x08057F68
unsigned int sub_8057F68()
{
  int v0; // r2
  int v1; // r3
  int v2; // r1
  unsigned int result; // r0
  unsigned int v4; // r0
  __int16 v5; // r2
  unsigned int v6; // r1
  int v7; // [sp+0h] [bp-28h] BYREF
  unsigned __int8 v8[4]; // [sp+8h] [bp-20h] BYREF
  unsigned __int8 v9[4]; // [sp+Ch] [bp-1Ch] BYREF
  const char *v10; // [sp+10h] [bp-18h]
  char v11; // [sp+14h] [bp-14h]
  char v12; // [sp+15h] [bp-13h]
  char v13; // [sp+16h] [bp-12h]
  void *v14; // [sp+18h] [bp-10h] BYREF
  int v15; // [sp+1Ch] [bp-Ch] BYREF

  sub_802F0FA(0, 0x31u, 79);
  sub_802F0FA(0x32u, 0x31u, 79);
  sub_802F0FA(0x63u, 0x31u, 79);
  sub_802F0FA(0x94u, 0x31u, 79);
  sub_802F0FA(0xC7u, 0x31u, 79);
  sub_802EEAC(0, 0x31u, 200);
  sub_802EEAC(0, 0x4Bu, 149);
  sub_802EEAC(0, 0x65u, 149);
  sub_802EEAC(0, 0x7Fu, 200);
  v9[0] = 3;
  v12 = 1;
  v13 = 0;
  v8[0] = 1;
  qmemcpy(&v8[1], "91", 2);
  v10 = (const char *)&unk_805830C;
  v11 = 3;
  sub_803A5D4(v8, v9, 0);
  qmemcpy(v8, "390", 3);
  v10 = (const char *)&unk_8058310;
  v11 = 2;
  sub_803A5D4(v8, v9, 0);
  qmemcpy(v8, "d90", 3);
  v10 = "RTTY";
  v11 = 4;
  sub_803A5D4(v8, v9, 0);
  v8[0] = 1;
  qmemcpy(&v8[1], "S1", 2);
  v10 = (const char *)&unk_80583C8;
  v11 = 2;
  sub_803A5D4(v8, v9, 0);
  qmemcpy(v8, "3S0", 3);
  v10 = (const char *)&unk_80583CC;
  v11 = 2;
  sub_803A5D4(v8, v9, 0);
  qmemcpy(v8, "dS0", 3);
  v10 = (const char *)&unk_80583D0;
  v11 = 3;
  sub_803A5D4(v8, v9, 0);
  v8[0] = 1;
  qmemcpy(&v8[1], "m1", 2);
  v10 = (const char *)&unk_80583D4;
  v11 = 2;
  sub_803A5D4(v8, v9, 0);
  if ( byte_200010F6 )
  {
    qmemcpy(v8, "dm0", 3);
    v10 = "DATA";
    v11 = 4;
    sub_803A5D4(v8, v9, 0);
  }
  v7 = 355363223;
  sub_803A48C((unsigned __int8 *)&v7, 42, v0, v1);
  v2 = 42;
  v15 = 355363223;
  v14 = &unk_804BDCC;
  if ( byte_200010DB == 59 )
    v2 = 41;
  sub_803AA9A((unsigned __int8 *)&v15, v2, 0, (int *)&v14, 14, 4);
  result = (unsigned __int8)byte_200010DB;
  if ( byte_200010DB == 51 )
  {
    v4 = 1;
    v7 = 1;
    v5 = 49;
    v6 = 50;
  }
  else
  {
    if ( byte_200010DB != 52 )
    {
      switch ( byte_200010DB )
      {
        case '5':
          v7 = 1;
          v5 = 48;
          v6 = 50;
          break;
        case '6':
          v4 = 1;
          v7 = 1;
          v5 = 49;
          v6 = 76;
          return sub_802FBE8(v4, v6, v5, 25, v7);
        case '7':
          v7 = 1;
          v5 = 48;
          v6 = 76;
          v4 = 51;
          return sub_802FBE8(v4, v6, v5, 25, v7);
        case '9':
          v7 = 1;
          v5 = 48;
          v6 = 76;
          break;
        case '8':
          v4 = 1;
          v7 = 1;
          v5 = 49;
          v6 = 102;
          return sub_802FBE8(v4, v6, v5, 25, v7);
        case ':':
          v7 = 1;
          v5 = 48;
          v6 = 102;
          break;
        default:
          return result;
      }
      v4 = 100;
      return sub_802FBE8(v4, v6, v5, 25, v7);
    }
    v7 = 1;
    v5 = 48;
    v6 = 50;
    v4 = 51;
  }
  return sub_802FBE8(v4, v6, v5, 25, v7);
}

