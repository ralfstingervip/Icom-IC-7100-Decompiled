// Function: sub_80587A8 @ 0x080587A8
unsigned int sub_80587A8()
{
  unsigned int v0; // r0
  int v1; // r2
  int v2; // r3
  _DWORD *v3; // r0
  int v4; // r2
  const char *v5; // r1
  int v6; // r0
  void *v7; // r1
  unsigned int result; // r0
  unsigned __int8 v9; // [sp+4h] [bp-4Ch] BYREF
  char v10; // [sp+5h] [bp-4Bh]
  char v11; // [sp+6h] [bp-4Ah]
  unsigned __int8 v12[4]; // [sp+8h] [bp-48h] BYREF
  char *v13; // [sp+Ch] [bp-44h]
  unsigned __int8 v14; // [sp+10h] [bp-40h]
  char v15; // [sp+11h] [bp-3Fh]
  char v16; // [sp+12h] [bp-3Eh]
  char v17; // [sp+14h] [bp-3Ch] BYREF
  char v18; // [sp+15h] [bp-3Bh] BYREF
  char v19; // [sp+16h] [bp-3Ah] BYREF
  char v20; // [sp+17h] [bp-39h] BYREF
  _BYTE v21[4]; // [sp+18h] [bp-38h] BYREF
  _DWORD v22[2]; // [sp+1Ch] [bp-34h] BYREF
  _BYTE v23[4]; // [sp+24h] [bp-2Ch] BYREF
  _BYTE v24[4]; // [sp+28h] [bp-28h] BYREF
  _BYTE v25[4]; // [sp+2Ch] [bp-24h] BYREF
  _BYTE v26[32]; // [sp+30h] [bp-20h] BYREF

  sub_8030648(v22, 5u);
  sub_803060C((int)v21, 3, 0x20u);
  sub_802EEAC(0, 0x58u, 200);
  v24[0] = byte_200010FC;
  v24[1] = byte_200010FD;
  v24[2] = byte_200010FE;
  v18 = byte_200010FF;
  sub_803C078(7u, 0x5Bu, 134409868, 0);
  v9 = 36;
  v10 = 91;
  v11 = 18;
  v12[0] = 2;
  v14 = 3;
  v13 = v24;
  sub_8030046(v24, 3);
  v15 = 2;
  v16 = 0;
  sub_803A5D4(&v9, v12, 0);
  v9 = 54;
  v10 = 91;
  v11 = 5;
  v12[0] = 2;
  v14 = 1;
  v13 = &v18;
  sub_8030046(&v18, 1);
  v15 = 0;
  v16 = 0;
  sub_803A5D4(&v9, v12, 0);
  v20 = byte_20001100;
  v25[0] = byte_20001101;
  v25[1] = byte_20001102;
  v25[2] = byte_20001103;
  v19 = byte_20001104;
  sub_803C078(7u, 0x66u, 134409876, 0);
  v9 = 30;
  v10 = 102;
  v11 = 5;
  v12[0] = 2;
  v14 = 1;
  v13 = &v20;
  sub_8030046(&v20, 1);
  v15 = 0;
  v16 = 0;
  sub_803A5D4(&v9, v12, 0);
  v9 = 36;
  v10 = 102;
  v11 = 18;
  v12[0] = 2;
  v14 = 3;
  v13 = v25;
  sub_8030046(v25, 3);
  v15 = 2;
  v16 = 0;
  sub_803A5D4(&v9, v12, 0);
  v9 = 54;
  v10 = 102;
  v11 = 5;
  v12[0] = 2;
  v14 = 1;
  v13 = &v19;
  sub_8030046(&v19, 1);
  v15 = 0;
  v16 = 0;
  sub_803A5D4(&v9, v12, 0);
  v0 = (unsigned __int8)byte_200010F7;
  v1 = v26[0] & 0x8F | (((v0 >> 6) & 1) << 6) | (32 * ((v0 >> 5) & 1)) | (16 * ((v0 >> 4) & 1));
  v26[0] = v26[0] & 0x8F | (((v0 & 0x40) != 0) << 6) | (32 * ((v0 & 0x20) != 0)) | (16 * ((v0 & 0x10) != 0));
  v26[1] = byte_200010F8;
  v26[2] = byte_200010F9;
  v26[3] = byte_200010FA;
  v26[4] = byte_200010FB;
  v26[0] = v26[0] & 0x7F | ((byte_200010F7 < 0) << 7);
  v9 = 99;
  v10 = 110;
  sub_803ADA8(&v9, v26, v1, v2);
  switch ( (unsigned __int8)byte_200010F6 >> 5 )
  {
    case 0:
      v3 = &loc_8058C84;
      goto LABEL_9;
    case 1:
      v4 = 5;
      v5 = "SSBD";
      goto LABEL_11;
    case 2:
      v4 = 3;
      v5 = (const char *)&loc_8058C88;
      goto LABEL_11;
    case 3:
      v4 = 5;
      v5 = "RTTY";
      goto LABEL_11;
    case 4:
      v4 = 3;
      v5 = (const char *)&loc_8058C8C;
      goto LABEL_11;
    case 5:
      v4 = 3;
      v5 = (const char *)&loc_8058C90;
      goto LABEL_11;
    case 6:
      v3 = &loc_8058C94;
LABEL_9:
      v22[0] = *v3;
      goto LABEL_12;
    default:
      v4 = 3;
      v5 = (const char *)&loc_8058C98;
LABEL_11:
      ((void (__fastcall *)(_DWORD *, const char *, int))loc_80306A8)(v22, v5, v4);
LABEL_12:
      v9 = -120;
      v10 = 91;
      v11 = 24;
      v15 = 2;
      v14 = (unsigned __int8)sub_803071C((unsigned __int8 *)v22);
      v13 = (char *)v22;
      v12[0] = 2;
      sub_803A5D4(&v9, v12, 0);
      v9 = -96;
      v10 = 91;
      v11 = 12;
      v15 = 0;
      v12[0] = 2;
      v6 = ((unsigned __int8)byte_200010F6 >> 3) & 3;
      switch ( v6 )
      {
        case 1:
          v7 = &loc_8058C9C;
          break;
        case 0:
          goto LABEL_19;
        case 3:
          v7 = &loc_8058CA4;
          break;
        default:
          v7 = &loc_8058CA0;
          break;
      }
      ((void (__fastcall *)(_BYTE *, void *, int))loc_80306A8)(v21, v7, 3);
      v13 = v21;
      sub_803A5D4(&v9, v12, 0);
LABEL_19:
      v23[0] = byte_20001105;
      v23[1] = byte_20001106;
      v23[2] = byte_20001107;
      v17 = byte_20001108;
      sub_803C078(7u, 0x5Bu, 134409868, 0);
      v9 = -117;
      v10 = 102;
      v11 = 18;
      v12[0] = 2;
      v14 = 3;
      v13 = v23;
      sub_8030046(v23, 3);
      v15 = 2;
      v16 = 0;
      sub_803A5D4(&v9, v12, 0);
      v9 = -99;
      v10 = 102;
      v11 = 0;
      v12[0] = 2;
      v14 = 1;
      v13 = &v17;
      sub_8030046(&v17, 1);
      v15 = 0;
      v16 = 0;
      sub_803A5D4(&v9, v12, 0);
      sub_802EE58((unsigned __int8 *)0xAD, 0x65u);
      sub_803C10E();
      result = (unsigned __int8)byte_200010F7 << 25;
      if ( (byte_200010F7 & 0x40) != 0 )
        return sub_802FBE8(0x8Bu, 0x66u, 25, 9, 1);
      return result;
  }
}

