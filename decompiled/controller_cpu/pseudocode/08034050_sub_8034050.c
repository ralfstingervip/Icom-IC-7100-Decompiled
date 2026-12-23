// Function: sub_8034050 @ 0x08034050
int sub_8034050()
{
  int v0; // r0
  int v1; // r1
  unsigned int v2; // r2
  int v3; // r0
  int v4; // r0
  void *v5; // r2
  int v6; // r0
  void *v7; // r2
  int v8; // r0
  int v9; // r1
  int v10; // r0
  void *v11; // r2
  int v12; // r0
  char v13; // r0
  int v14; // r0
  int v15; // r0
  int v16; // r0
  int v17; // r0
  int result; // r0
  char v19; // [sp+8h] [bp-28h] BYREF
  char v20; // [sp+9h] [bp-27h]
  char v21; // [sp+Ah] [bp-26h]
  char v22; // [sp+Bh] [bp-25h]
  char *v23; // [sp+Ch] [bp-24h] BYREF
  _BYTE v24[4]; // [sp+10h] [bp-20h] BYREF
  char v25[4]; // [sp+14h] [bp-1Ch] BYREF
  char *v26; // [sp+18h] [bp-18h]
  char v27; // [sp+1Ch] [bp-14h]
  char v28; // [sp+1Dh] [bp-13h]
  char v29; // [sp+1Eh] [bp-12h]

  if ( byte_2000106B < 0 )
    sub_803C078(0, 0, &unk_804AB08, 0);
  v0 = ((unsigned __int8)byte_2000106B >> 4) & 7;
  if ( (unsigned int)(v0 - 1) <= 3 )
    sub_803C078(0, 10, (char *)&unk_804ABB0 + 8 * v0 - 8, 0);
  if ( byte_20001073 < 0 )
  {
    if ( byte_20001074 == 1 )
      v1 = 41;
    else
      v1 = 42;
    v19 = 28;
    v20 = 0;
    v21 = 42;
    v22 = 15;
    v2 = ((unsigned __int8)byte_20001073 >> 5) & 3;
    if ( !v2 )
    {
      if ( (byte_20001073 & 8) != 0 )
      {
        v3 = 134409552;
      }
      else
      {
        if ( (byte_20001073 & 0x10) == 0 )
        {
          sub_803A48C(&v19, v1, (unsigned __int8)byte_20001073 << 28);
          goto LABEL_25;
        }
        v3 = 134409560;
      }
      goto LABEL_24;
    }
    if ( v2 == 2 )
    {
      if ( (byte_20001073 & 8) != 0 )
      {
        v3 = 134409544;
      }
      else if ( (byte_20001073 & 0x10) != 0 )
      {
        v3 = 134409536;
      }
      else
      {
        v3 = 134409528;
      }
      goto LABEL_24;
    }
    if ( v2 < 2 )
    {
      v3 = 134409504;
LABEL_24:
      v23 = (char *)v3;
      ((void (__fastcall *)(char *, int, _DWORD, char **, _DWORD, _DWORD))sub_803AA9A)(&v19, v1, 0, &v23, 0, 0);
    }
  }
LABEL_25:
  v4 = (unsigned __int8)byte_2000106D >> 6;
  if ( v4 == 1 )
  {
    v5 = &unk_804B214;
LABEL_30:
    sub_803C078(75, 0, v5, 0);
    goto LABEL_31;
  }
  if ( v4 == 2 )
  {
    v5 = &unk_804B21C;
    goto LABEL_30;
  }
LABEL_31:
  v6 = ((unsigned __int8)byte_2000106D >> 4) & 3;
  if ( v6 == 1 )
  {
    v7 = &unk_804B3B4;
  }
  else
  {
    if ( v6 != 2 )
      goto LABEL_37;
    v7 = &unk_804B3BC;
  }
  sub_803C078(75, 10, v7, 0);
LABEL_37:
  if ( (byte_20001073 & 4) != 0 )
  {
    v8 = byte_20001073 & 3;
    if ( (unsigned int)(v8 - 1) <= 2 )
    {
      v19 = 103;
      v20 = 0;
      v21 = 27;
      v22 = 15;
      v23 = (char *)&unk_804B550 + 8 * v8 - 8;
      if ( byte_20001074 == 2 )
        v9 = 41;
      else
        v9 = 42;
      ((void (__fastcall *)(char *, int, _DWORD, char **, _DWORD, _DWORD))sub_803AA9A)(&v19, v9, 0, &v23, 0, 0);
    }
  }
  if ( (byte_2000106B & 8) != 0 )
    sub_803C078(133, 0, &unk_804ABD4, 0);
  if ( (byte_2000106D & 2) != 0 )
    sub_803C078(139, 0, &unk_804AC14, 0);
  v10 = ((unsigned __int8)byte_2000106D >> 2) & 3;
  if ( v10 == 1 )
  {
    v11 = &unk_804ABF4;
  }
  else
  {
    if ( v10 != 2 )
      goto LABEL_52;
    v11 = &unk_804ABFC;
  }
  sub_803C078(153, 0, v11, 0);
LABEL_52:
  v12 = ((unsigned __int8)byte_2000106B >> 1) & 3;
  if ( (unsigned int)(v12 - 1) <= 1 )
    sub_803C078(163, 0, (char *)&unk_804AC2C + 8 * v12 - 8, 0);
  v19 = -83;
  v20 = 0;
  v21 = 11;
  v25[0] = 2;
  sub_802FD28((int)&byte_20001075, 4);
  v27 = v13;
  v26 = &byte_20001075;
  v28 = 0;
  v29 = 0;
  sub_803B280(&v19, v25, (unsigned __int8)byte_20001079, 0);
  v14 = (unsigned __int8)byte_2000106C >> 6;
  if ( (unsigned int)(v14 - 1) <= 2 )
    sub_803C078(136, 10, (char *)&unk_804AC60 + 8 * v14 - 8, 0);
  if ( (byte_2000106C & 0x20) != 0 )
    sub_803C078(146, 10, &unk_804AC84, 0);
  v15 = byte_2000106C & 0x1F;
  if ( (unsigned int)(v15 - 1) <= 3 )
    sub_803C078(153, 10, (char *)&unk_804ADBC + 8 * v15 + 24, 0);
  v16 = (unsigned __int8)byte_2000106E << 24;
  if ( byte_2000106E < 0 )
    v16 = sub_803C078(185, 10, &unk_804AF04, 0);
  sub_803BDA6(v16);
  if ( byte_200010DC != 10 )
  {
    v19 = 0;
    v20 = 69;
    v24[0] = byte_20001070;
    v24[1] = byte_20001071;
    v24[2] = byte_20001072;
    sub_803B380(&v19, v24, (unsigned __int8)byte_2000106F >> 5);
  }
  if ( (byte_2000106E & 0x40) != 0 )
    sub_803C078(143, 67, &unk_804AF84, 0);
  v17 = ((unsigned __int8)byte_2000106E >> 3) & 7;
  if ( (unsigned int)(v17 - 1) <= 3 )
    sub_803C078(167, 67, (char *)&unk_804B02C + 8 * v17 - 8, 0);
  if ( (byte_2000106E & 4) != 0 )
    sub_803C078(137, 77, &unk_804B2C4, 0);
  if ( (byte_2000106E & 2) != 0 )
    sub_803C078(154, 77, &unk_804B180, 0);
  result = (unsigned __int8)byte_2000106E << 31;
  if ( (byte_2000106E & 1) != 0 )
    return sub_803C078(181, 77, &unk_804B144, 0);
  return result;
}

