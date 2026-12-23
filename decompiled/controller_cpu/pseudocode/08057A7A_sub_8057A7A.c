// Function: sub_8057A7A @ 0x08057A7A
unsigned int sub_8057A7A()
{
  char v0; // r0
  int v1; // r2
  int v2; // r3
  int v3; // r6
  unsigned __int8 *v4; // r7
  unsigned __int8 *v5; // r8
  int *v6; // r9
  int *v7; // r10
  unsigned __int8 *v8; // r11
  int v9; // r1
  unsigned __int8 *v10; // r2
  int *v11; // r3
  int v12; // t1
  unsigned int result; // r0
  bool v14; // zf
  bool v15; // zf
  bool v16; // zf
  bool v17; // zf
  bool v18; // zf
  bool v19; // zf
  bool v20; // zf
  bool v21; // zf
  bool v22; // zf
  unsigned int v23; // r1
  unsigned int v24; // r0
  bool v25; // zf
  bool v26; // zf
  int v27; // [sp+0h] [bp-88h] BYREF
  int v28; // [sp+4h] [bp-84h] BYREF
  int v29; // [sp+8h] [bp-80h] BYREF
  unsigned __int8 v30; // [sp+Ch] [bp-7Ch] BYREF
  const char *v31; // [sp+10h] [bp-78h]
  char v32; // [sp+14h] [bp-74h]
  char v33; // [sp+15h] [bp-73h]
  char v34; // [sp+16h] [bp-72h]
  int v35; // [sp+18h] [bp-70h] BYREF
  int v36; // [sp+1Ch] [bp-6Ch] BYREF
  int v37; // [sp+20h] [bp-68h] BYREF
  _DWORD v38[3]; // [sp+24h] [bp-64h] BYREF
  _DWORD v39[3]; // [sp+30h] [bp-58h] BYREF
  char v40; // [sp+3Ch] [bp-4Ch] BYREF

  sub_802F0FA(0, 0x31u, 79);
  sub_802F0FA(0x30u, 0x31u, 79);
  sub_802F0FA(0x60u, 0x31u, 79);
  sub_802F0FA(0x90u, 0x31u, 79);
  sub_802F0FA(0x95u, 0x31u, 79);
  sub_802F0FA(0xC7u, 0x31u, 79);
  sub_802EEAC(0, 0x31u, 200);
  sub_802EEAC(0, 0x4Bu, 145);
  sub_802EEAC(0, 0x65u, 145);
  sub_802EEAC(0, 0x7Fu, 200);
  v30 = 3;
  v33 = 1;
  v34 = 0;
  LOWORD(v29) = 14593;
  strcpy((char *)&v29 + 2, "/");
  if ( byte_200010F6 )
  {
    v31 = (const char *)&unk_8057EFC;
    v32 = 3;
    sub_803A5D4((unsigned __int8 *)&v29, &v30, 0);
    qmemcpy(&v29, "19/", 3);
    v31 = (const char *)&unk_8057F18;
    v0 = 4;
  }
  else
  {
    v31 = (const char *)&unk_8057F00;
    v32 = 4;
    sub_803A5D4((unsigned __int8 *)&v29, &v30, 0);
    qmemcpy(&v29, "19/", 3);
    v31 = (const char *)&unk_8057EE4;
    v32 = 2;
    sub_803A5D4((unsigned __int8 *)&v29, &v30, 0);
    qmemcpy(&v29, "a9/", 3);
    v31 = (const char *)&unk_8057EE8;
    v32 = 2;
    sub_803A5D4((unsigned __int8 *)&v29, &v30, 0);
    LOWORD(v29) = 21249;
    BYTE2(v29) = 47;
    v31 = "6.25k";
    v32 = 5;
    sub_803A5D4((unsigned __int8 *)&v29, &v30, 0);
    qmemcpy(&v29, "1S/", 3);
    v31 = (const char *)&unk_8057EEC;
    v32 = 2;
    sub_803A5D4((unsigned __int8 *)&v29, &v30, 0);
    qmemcpy(&v29, "aS/", 3);
    v31 = (const char *)&unk_8057EF0;
    v32 = 3;
    sub_803A5D4((unsigned __int8 *)&v29, &v30, 0);
    LOWORD(v29) = 27905;
    BYTE2(v29) = 47;
    v31 = "12.5k";
    v32 = 5;
    sub_803A5D4((unsigned __int8 *)&v29, &v30, 0);
    qmemcpy(&v29, "1m/", 3);
    v31 = (const char *)&unk_8057EF4;
    v32 = 3;
    sub_803A5D4((unsigned __int8 *)&v29, &v30, 0);
    qmemcpy(&v29, "am/", 3);
    v31 = (const char *)&unk_8057EF8;
    v0 = 3;
  }
  v32 = v0;
  sub_803A5D4((unsigned __int8 *)&v29, &v30, 0);
  v28 = 1325805968;
  sub_803A884(&v28, 2u, (unsigned __int16)((unsigned __int8)byte_200010F6 + 1) | 0x100000000LL);
  v27 = 1328755093;
  sub_803A48C((unsigned __int8 *)&v27, 38, v1, v2);
  v39[0] = 422458263;
  v39[1] = 422465175;
  v39[2] = 355363223;
  ((void (*)(void))loc_80306A8)();
  v38[0] = 0;
  v38[1] = 0;
  v38[2] = 134528460;
  v37 = sub_8057F5C;
  v36 = *(_DWORD *)sub_8057F60;
  v35 = *(_DWORD *)sub_8057F64;
  v3 = 0;
  v4 = (unsigned __int8 *)&v35;
  v5 = (unsigned __int8 *)&v36;
  v6 = &v37;
  v7 = v38;
  v8 = (unsigned __int8 *)&v40;
  do
  {
    if ( *v4 == (unsigned __int8)byte_200010DB )
      v9 = 41;
    else
      v9 = 42;
    if ( *((_DWORD *)v8 + 1) )
      v10 = v8;
    else
      v10 = 0;
    if ( *v7 )
      v11 = v7;
    else
      v11 = 0;
    v12 = *v5++;
    v28 = v12;
    LOBYTE(v12) = *(_BYTE *)v6;
    v6 = (int *)((char *)v6 + 1);
    sub_803AA9A((unsigned __int8 *)&v39[v3++], v9, v10, v11, v12, v28);
    v8 += 12;
    ++v7;
    ++v4;
  }
  while ( v3 < 3 );
  result = (unsigned __int8)byte_200010F6;
  if ( !byte_200010F6 )
  {
    v14 = byte_200010DB == 51;
    if ( byte_200010DB != 51 )
      v14 = byte_200010F7 == 0;
    if ( v14 )
      sub_802FBE8(1u, 0x32u, 47, 25, 1);
    v15 = byte_200010DB == 52;
    if ( byte_200010DB != 52 )
      v15 = byte_200010F7 == 1;
    if ( v15 )
      sub_802FBE8(0x31u, 0x32u, 47, 25, 1);
    v16 = byte_200010DB == 53;
    if ( byte_200010DB != 53 )
      v16 = byte_200010F7 == 2;
    if ( v16 )
      sub_802FBE8(0x61u, 0x32u, 47, 25, 1);
    v17 = byte_200010DB == 54;
    if ( byte_200010DB != 54 )
      v17 = byte_200010F7 == 3;
    if ( v17 )
      sub_802FBE8(1u, 0x4Cu, 47, 25, 1);
    v18 = byte_200010DB == 55;
    if ( byte_200010DB != 55 )
      v18 = byte_200010F7 == 4;
    if ( v18 )
      sub_802FBE8(0x31u, 0x4Cu, 47, 25, 1);
    v19 = byte_200010DB == 56;
    if ( byte_200010DB != 56 )
      v19 = byte_200010F7 == 5;
    if ( v19 )
      sub_802FBE8(0x61u, 0x4Cu, 47, 25, 1);
    v20 = byte_200010DB == 57;
    if ( byte_200010DB != 57 )
      v20 = byte_200010F7 == 6;
    if ( v20 )
      sub_802FBE8(1u, 0x66u, 47, 25, 1);
    v21 = byte_200010DB == 58;
    if ( byte_200010DB != 58 )
      v21 = byte_200010F7 == 7;
    if ( v21 )
      sub_802FBE8(0x31u, 0x66u, 47, 25, 1);
    result = (unsigned __int8)byte_200010DB;
    v22 = byte_200010DB == 59;
    if ( byte_200010DB != 59 )
    {
      result = (unsigned __int8)byte_200010F7;
      v22 = byte_200010F7 == 8;
    }
    if ( !v22 )
      return result;
    v27 = 1;
    v23 = 102;
    v24 = 97;
    return sub_802FBE8(v24, v23, 47, 25, v27);
  }
  if ( byte_200010F6 == 1 )
  {
    v25 = byte_200010DB == 60;
    if ( byte_200010DB != 60 )
      v25 = byte_200010F7 == 9;
    if ( v25 )
      sub_802FBE8(1u, 0x32u, 47, 25, 1);
    result = (unsigned __int8)byte_200010DB;
    v26 = byte_200010DB == 61;
    if ( byte_200010DB != 61 )
    {
      result = (unsigned __int8)byte_200010F7;
      v26 = byte_200010F7 == 10;
    }
    if ( v26 )
    {
      v27 = 1;
      v23 = 50;
      v24 = 49;
      return sub_802FBE8(v24, v23, 47, 25, v27);
    }
  }
  return result;
}

