// Function: sub_8033990 @ 0x08033990
unsigned int sub_8033990()
{
  int v0; // r0
  int v1; // r0
  int v2; // r0
  int v3; // r0
  void *v4; // r2
  int v5; // r0
  char v6; // r0
  int v7; // r0
  void *v8; // r2
  char *v9; // r2
  int v10; // r0
  int v11; // r0
  char v12; // r0
  char v13; // r0
  int v14; // r1
  char v15; // r0
  int v16; // r1
  int v17; // r1
  int v18; // r1
  int v19; // r3
  char v20; // r0
  bool v21; // zf
  int v22; // r0
  int v23; // r0
  int v24; // r0
  int v25; // r0
  int v26; // r0
  int v27; // r0
  int v28; // r0
  int v29; // r0
  int v30; // r0
  bool v31; // zf
  bool v32; // zf
  char v33; // r2
  unsigned int v34; // r0
  unsigned int result; // r0
  int v36; // [sp+8h] [bp-30h] BYREF
  char v37[4]; // [sp+Ch] [bp-2Ch] BYREF
  char *v38; // [sp+10h] [bp-28h]
  char v39; // [sp+14h] [bp-24h]
  char v40; // [sp+15h] [bp-23h]
  char v41; // [sp+16h] [bp-22h]
  int v42; // [sp+18h] [bp-20h] BYREF
  int v43; // [sp+1Ch] [bp-1Ch] BYREF
  char *v44; // [sp+20h] [bp-18h] BYREF

  v36 = 0;
  v42 = 0;
  sub_8030648(&v43, 3u);
  if ( byte_2000106B < 0 )
    sub_803C078(0, 0, &unk_804AB08, 0);
  v0 = ((unsigned __int8)byte_2000106B >> 4) & 7;
  if ( (unsigned int)(v0 - 1) <= 3 )
    sub_803C078(0, 10, (char *)&unk_804ABB0 + 8 * v0 - 8, 0);
  sub_802EC0C(0x1Cu, 0);
  if ( (byte_20001095 & 8) != 0 )
  {
    v36 = 1900616;
    *(_WORD *)((char *)&v42 + 1) = word_20001096;
    LOBYTE(v42) = (byte_20001095 & 2) != 0;
    HIBYTE(v42) = (byte_20001095 & 4) != 0;
    sub_803AC68(&v36, &v42);
  }
  v1 = (unsigned __int8)byte_2000107E >> 5;
  if ( (unsigned int)(v1 - 1) <= 4 )
    sub_803C078(75, 10, (char *)&unk_804B39C + 8 * v1 - 8, 0);
  if ( byte_20001095 < 0 )
  {
    v2 = ((unsigned __int8)byte_20001095 >> 4) & 7;
    if ( (unsigned int)(v2 - 1) <= 3 )
    {
      v36 = 253427815;
      v44 = (char *)&unk_804B550 + 8 * v2 - 8;
      ((void (__fastcall *)(int *, int, _DWORD, char **, _DWORD, _DWORD))sub_803AA9A)(&v36, 42, 0, &v44, 0, 0);
    }
  }
  if ( (byte_2000106B & 8) != 0 )
    sub_803C078(133, 0, &unk_804ABD4, 0);
  if ( (byte_2000109A & 0x20) != 0 )
    sub_803C078(139, 0, &unk_804AC14, 0);
  v3 = (unsigned __int8)byte_2000109A >> 6;
  if ( v3 == 1 )
  {
    v4 = &unk_804ABF4;
  }
  else
  {
    if ( v3 != 2 )
      goto LABEL_21;
    v4 = &unk_804ABFC;
  }
  sub_803C078(153, 0, v4, 0);
LABEL_21:
  v5 = ((unsigned __int8)byte_2000106B >> 1) & 3;
  if ( (unsigned int)(v5 - 1) <= 1 )
    sub_803C078(163, 0, (char *)&unk_804AC2C + 8 * v5 - 8, 0);
  LOWORD(v36) = 173;
  BYTE2(v36) = 11;
  v37[0] = 2;
  sub_802FD28((int)&byte_20001079, 4);
  v39 = v6;
  v38 = &byte_20001079;
  v40 = 0;
  v41 = 0;
  sub_803B280(&v36, v37, (unsigned __int8)byte_2000107D, 0);
  v7 = ((unsigned __int8)byte_2000106D >> 5) & 3;
  if ( v7 == 1 )
  {
    if ( byte_200010AB != 5 || (byte_2000107E & 1) != 0 )
      v8 = &unk_804AF04;
    else
      v8 = &unk_804AF14;
    goto LABEL_34;
  }
  if ( v7 == 2 )
  {
    if ( byte_200010AB != 5 || (byte_2000107E & 1) != 0 )
      v8 = &unk_804AF0C;
    else
      v8 = &unk_804AF1C;
LABEL_34:
    sub_803C078(185, 20, v8, 0);
  }
  if ( byte_2000106D < 0 )
  {
    v9 = (char *)&unk_804AE7C;
LABEL_45:
    sub_803C078(136, 10, v9, 0);
    goto LABEL_46;
  }
  if ( (byte_20001095 & 1) != 0 )
    sub_803C078(172, 10, &unk_804B674, 0);
  v10 = byte_2000106C & 0x1F;
  if ( (unsigned int)(v10 - 1) <= 7 )
    sub_803C078(153, 10, (char *)&unk_804ADBC + 8 * v10 - 8, 0);
  if ( (byte_2000106C & 0x20) != 0 )
    sub_803C078(146, 10, &unk_804AC84, 0);
  v11 = (unsigned __int8)byte_2000106C >> 6;
  if ( (unsigned int)(v11 - 1) <= 2 )
  {
    v9 = (char *)&unk_804AC60 + 8 * v11 - 8;
    goto LABEL_45;
  }
LABEL_46:
  if ( byte_200010A4 )
  {
    v37[0] = 5;
    LOWORD(v36) = 5177;
    BYTE2(v36) = 47;
    v40 = 2;
    sub_802FD28((int)&unk_200010A5, 4);
    v39 = v12;
    v38 = (char *)&unk_200010A5;
    sub_803A5D4(&v36, v37, 0);
    LOWORD(v36) = 5224;
    BYTE2(v36) = 26;
    v40 = 0;
    sub_802FD28((int)&unk_200010A9, 2);
    v39 = v13;
    v38 = (char *)&unk_200010A9;
    sub_803A5D4(&v36, v37, 0);
  }
  else
  {
    sub_802FD28((int)&unk_2000109B, 9);
    v39 = v15;
    v38 = (char *)&unk_2000109B;
    v40 = 0;
    v41 = 2;
    if ( (byte_20001099 & 8) != 0 )
      v16 = 128;
    else
      v16 = 8;
    if ( (byte_20001099 & 0x10) != 0 )
      v17 = v16 | 0x100;
    else
      v17 = v16 | 8;
    if ( (byte_20001099 & 0x20) != 0 )
      v18 = v17 | 0x20;
    else
      v18 = v17 | 0x10;
    if ( (byte_20001099 & 0x40) != 0 )
      v19 = v18 | 0x40;
    else
      v19 = v18 | 0x10;
    if ( byte_200010E1 == 2 || (byte_2000107E & 1) != 0 )
    {
      LOWORD(v36) = 5403;
      v20 = 2;
    }
    else
    {
      LOWORD(v36) = 5376;
      v20 = 0;
    }
    v37[0] = v20;
    sub_803AF92(&v36, v37, 0, v19);
  }
  v21 = byte_200010E1 == 0;
  if ( byte_200010E1 )
    v21 = byte_200010DC == 10;
  if ( v21 )
  {
    v22 = ((unsigned __int8)byte_2000106D >> 3) & 3;
    if ( (unsigned int)(v22 - 1) <= 2 )
      sub_803C078(0, 48, (char *)&unk_804AF84 + 8 * v22 - 8, 0);
    v23 = byte_2000106D & 7;
    if ( (unsigned int)(v23 - 1) <= 3 )
      sub_803C078(36, 48, (char *)&unk_804B02C + 8 * v23 - 8, 0);
    v24 = (unsigned __int8)byte_2000106E >> 5;
    if ( (unsigned int)(v24 - 1) <= 3 )
      sub_803C078(74, 48, (char *)&unk_804B0FC + 8 * v24 - 8, 0);
    v25 = ((unsigned __int8)byte_2000107F >> 3) & 3;
    if ( (unsigned int)(v25 - 1) <= 1 )
      sub_803C078(122, 48, (char *)&unk_804B6AC + 8 * v25 - 8, 0);
    if ( (byte_2000106E & 1) != 0 )
      sub_803C078(151, 48, &unk_804B234, 0);
    sub_802F180(167, 0x30u);
    if ( byte_20001075 < 0 )
      sub_803C078(0, 58, &unk_804B278, 0);
    if ( (byte_20001075 & 0x40) != 0 )
      sub_803C078(31, 58, &unk_804B29C, 0);
    if ( (byte_20001075 & 0x20) != 0 )
      sub_803C078(47, 58, &unk_804B2C4, 0);
    v26 = ((unsigned __int8)byte_20001075 >> 3) & 3;
    if ( (unsigned int)(v26 - 1) <= 1 )
      sub_803C078(64, 58, (char *)&unk_804B314 + 8 * v26 - 8, 0);
    if ( (byte_2000106E & 8) != 0 )
      sub_803C078(83, 58, &unk_804B180, 0);
    if ( (byte_2000106E & 0x10) != 0 )
      sub_803C078(110, 58, &unk_804B144, 0);
    v27 = ((unsigned __int8)byte_2000106E >> 1) & 3;
    if ( (unsigned int)(v27 - 1) <= 2 )
      sub_803C078(131, 58, (char *)&unk_804B20C + 8 * v27 - 8, 0);
    if ( byte_200010DC != 10 )
    {
      LOWORD(v36) = 17664;
      LOWORD(v43) = word_20001076;
      BYTE2(v43) = byte_20001078;
      sub_803B380(&v36, &v43, byte_20001075 & 7);
    }
    v28 = (unsigned __int8)byte_2000107F >> 5;
    if ( v28 != 4 )
    {
      if ( (unsigned int)(v28 - 1) <= 2 )
        sub_803C078(173, 58, (char *)&unk_804B418 + 8 * v28 - 8, 0);
      v29 = ((unsigned __int8)byte_2000107E >> 1) & 3;
      if ( (unsigned int)(v29 - 1) <= 1 )
        sub_803C078(144, 74, (char *)&unk_804B460 + 8 * v29 - 8, 0);
    }
    v30 = ((unsigned __int8)byte_2000107F >> 1) & 3;
    if ( (unsigned int)(v30 - 1) <= 1 )
      sub_803C078(159, 74, (char *)&unk_804D290 + 8 * v30 - 8, 0);
    sub_802F270(170, 0x44u);
  }
  v31 = byte_200010E1 == 0;
  if ( byte_200010E1 )
  {
    v14 = (unsigned __int8)byte_200010DC;
    v31 = byte_200010DC == 10;
  }
  if ( v31 )
    goto LABEL_111;
  v32 = v14 == 1;
  if ( v14 != 1 )
    v32 = v14 == 2;
  if ( v32 || byte_200010E1 != 2 && v14 == 17 )
  {
LABEL_111:
    if ( (byte_2000107E & 1) != 0 )
      sub_802F2E2(58, 35);
  }
  if ( byte_200010AB == 1 )
  {
    sub_802FBE8(0x1Eu, 2u, 38, 11, 1);
    v33 = 42;
    v34 = 28;
  }
  else
  {
    if ( byte_200010AB != 2 )
      goto LABEL_118;
    sub_802FBE8(0x69u, 2u, 23, 11, 1);
    v33 = 27;
    v34 = 103;
  }
  sub_802F002(v34, 0, v33, 15);
LABEL_118:
  result = (unsigned __int8)byte_200010A4;
  if ( !byte_200010A4 )
  {
    if ( byte_200010E1 == 2 || (byte_2000107E & 1) != 0 )
    {
      result = (unsigned __int8)byte_200010AB;
      switch ( byte_200010AB )
      {
        case 3:
          return sub_802FBE8(0x1Au, 0x14u, 48, 14, 1);
        case 4:
          return sub_802FBE8(0x4Cu, 0x14u, 48, 14, 1);
        case 5:
          return sub_802FBE8(0x7Eu, 0x14u, 48, 14, 1);
      }
    }
    else
    {
      result = (unsigned __int8)byte_200010AB;
      switch ( byte_200010AB )
      {
        case 3:
          return sub_802FBE8(0, 0x14u, 64, 28, 1);
        case 4:
          return sub_802FBE8(0x46u, 0x14u, 65, 28, 1);
        case 5:
          if ( (((unsigned __int8)byte_2000106D >> 5) & 3) != 0 )
          {
            sub_802FBE8(0x8Du, 0x14u, 44, 28, 1);
            return sub_802FBE8(0xB9u, 0x1Du, 15, 19, 1);
          }
          else
          {
            return sub_802FBE8(0x8Du, 0x14u, 59, 28, 1);
          }
      }
    }
  }
  return result;
}

