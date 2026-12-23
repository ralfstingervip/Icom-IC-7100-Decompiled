// Function: sub_805FAA0 @ 0x0805FAA0
void sub_805FAA0()
{
  unsigned int v0; // r3
  char v1; // r0
  char v2; // r0
  void *v3; // r0
  char v4; // r0
  void *v5; // r0
  char v6; // r0
  char v7; // r0
  int v8; // r1
  int v9; // r0
  void *v10; // r0
  char v11; // r0
  bool v12; // zf
  unsigned __int8 v13[3]; // [sp+8h] [bp-38h] BYREF
  char v14; // [sp+Bh] [bp-35h]
  int v15; // [sp+Ch] [bp-34h] BYREF
  void *v16; // [sp+10h] [bp-30h]
  int v17; // [sp+14h] [bp-2Ch]
  bool v18; // [sp+18h] [bp-28h] BYREF
  int v19; // [sp+1Ch] [bp-24h] BYREF
  void *v20; // [sp+20h] [bp-20h]
  int v21; // [sp+24h] [bp-1Ch]
  int v22; // [sp+28h] [bp-18h] BYREF
  void *v23; // [sp+2Ch] [bp-14h]
  int v24; // [sp+30h] [bp-10h]

  sub_80404A6(0, 0, &v18);
  v13[0] = 6;
  v13[1] = 8;
  v13[2] = -66;
  v14 = 117;
  sub_803AC5C(v13, 2u, 1, v0);
  v13[0] = 114;
  v13[1] = 16;
  v13[2] = 60;
  v14 = 12;
  LOBYTE(v15) = 7;
  *(_WORD *)((char *)&v17 + 1) = 2;
  sub_802FD28((int)&unk_20001365, 10);
  LOBYTE(v17) = v1;
  v16 = &unk_20001365;
  sub_803A5D4(v13, (unsigned __int8 *)&v15, 0);
  qmemcpy(v13, "l\"B", sizeof(v13));
  *(_WORD *)((char *)&v17 + 1) = 2;
  LOBYTE(v15) = 7;
  sub_802FD28((int)&unk_2000136F, 11);
  LOBYTE(v17) = v2;
  v16 = &unk_2000136F;
  sub_803A5D4(v13, (unsigned __int8 *)&v15, 0);
  qmemcpy(v13, "f4", 2);
  v13[2] = 30;
  *(_WORD *)((char *)&v17 + 1) = 2;
  LOBYTE(v15) = 7;
  if ( v18 )
  {
    LOBYTE(v17) = 5;
    v3 = &unk_8062530;
  }
  else
  {
    LOBYTE(v17) = 4;
    v3 = &unk_8062538;
  }
  v16 = v3;
  sub_803A5D4(v13, (unsigned __int8 *)&v15, 0);
  v13[0] = -120;
  qmemcpy(&v13[1], "40", 2);
  *(_WORD *)((char *)&v17 + 1) = 0;
  LOBYTE(v15) = 7;
  sub_802FD28((int)&unk_2000137A, 8);
  LOBYTE(v17) = v4;
  v16 = &unk_2000137A;
  sub_803A5D4(v13, (unsigned __int8 *)&v15, 0);
  qmemcpy(v13, "fF", 2);
  v13[2] = 30;
  *(_WORD *)((char *)&v17 + 1) = 2;
  LOBYTE(v15) = 7;
  if ( v18 )
  {
    LOBYTE(v17) = 5;
    v5 = &unk_8062540;
  }
  else
  {
    LOBYTE(v17) = 4;
    v5 = &unk_8062548;
  }
  v16 = v5;
  sub_803A5D4(v13, (unsigned __int8 *)&v15, 0);
  v13[0] = -120;
  qmemcpy(&v13[1], "F*", 2);
  *(_WORD *)((char *)&v17 + 1) = 0;
  LOBYTE(v15) = 7;
  sub_802FD28((int)&unk_20001382, 7);
  LOBYTE(v17) = v6;
  v16 = &unk_20001382;
  sub_803A5D4(v13, (unsigned __int8 *)&v15, 0);
  qmemcpy(v13, "lX<", sizeof(v13));
  *(_WORD *)((char *)&v17 + 1) = 0;
  LOBYTE(v15) = 7;
  sub_802FD28((int)&unk_20001389, 10);
  LOBYTE(v17) = v7;
  v16 = &unk_20001389;
  sub_803A5D4(v13, (unsigned __int8 *)&v15, 0);
  if ( byte_20001363 < 0 )
  {
    if ( (byte_20001363 & 0x40) != 0 && (v8 = ((unsigned __int8)byte_20001363 >> 4) & 3) != 0 )
    {
      if ( v8 == 1 )
      {
        sub_802E7BC(
          0x16u,
          0x16u,
          (unsigned __int8)(((unsigned __int8)byte_20001364 >> 4) + 1),
          (unsigned __int8)((byte_20001364 & 0xF) + 1),
          ((unsigned __int8)byte_20001363 >> 6) & 1,
          0);
      }
      else if ( v8 == 2 )
      {
        sub_802E7BC(
          0x16u,
          0x16u,
          (unsigned __int8)(((unsigned __int8)byte_20001364 >> 4) + 1),
          (unsigned __int8)((byte_20001364 & 0xF) + 1),
          ((unsigned __int8)byte_20001363 >> 6) & 1,
          1);
      }
    }
    else
    {
      sub_802E7BC(
        0x16u,
        0x16u,
        0,
        (unsigned __int8)((byte_20001364 & 0xF) + 1),
        ((unsigned __int8)byte_20001363 >> 6) & 1,
        0);
    }
  }
  v13[0] = 11;
  v13[1] = 108;
  v13[2] = -78;
  v14 = 0;
  v15 = 0;
  v16 = 0;
  v17 = 0;
  v19 = 0;
  v20 = 0;
  v21 = 0;
  v22 = 0;
  v23 = 0;
  v24 = 0;
  sub_80404A6(0, (char *)&v22, 0);
  LOBYTE(v15) = 7;
  *(_WORD *)((char *)&v17 + 1) = 0;
  v9 = (unsigned __int8)byte_20001393 >> 5;
  if ( v9 == 2 )
  {
    LOBYTE(v17) = 4;
    v16 = &unk_8062550;
    LOBYTE(v19) = 3;
    LOBYTE(v21) = byte_200013B6;
    v20 = &unk_200013A9;
    LOBYTE(v24) = byte_200013A8;
    v10 = &unk_20001394;
LABEL_23:
    v23 = v10;
    goto LABEL_24;
  }
  if ( v9 == 3 )
  {
    LOBYTE(v17) = 4;
    v16 = &unk_8062558;
    if ( byte_2000104D < 0 )
      v11 = 6;
    else
      v11 = 3;
    LOBYTE(v19) = v11;
    LOBYTE(v21) = byte_200013A8;
    v20 = &unk_20001394;
    LOBYTE(v22) = 3;
    v10 = 0;
    LOBYTE(v24) = 0;
    goto LABEL_23;
  }
LABEL_24:
  v12 = v16 == 0;
  if ( v16 )
    v12 = v20 == 0;
  if ( !v12 )
  {
    sub_803A5D4(v13, (unsigned __int8 *)&v15, 0);
    v13[0] = sub_802FD88((unsigned __int8)v15, (int)v16, (unsigned __int8)v17, 0, 0) + 13;
    v13[2] = -80 - sub_802FD88((unsigned __int8)v15, (int)v16, (unsigned __int8)v17, 0, 0);
    sub_803A6F0((int)v13, (char *)&v19, (char *)&v22, 0, (unsigned __int8)byte_200013B7, (byte_20001393 & 0x10) == 0);
  }
}

