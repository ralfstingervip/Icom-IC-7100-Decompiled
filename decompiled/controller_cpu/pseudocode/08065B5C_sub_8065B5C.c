// Function: sub_8065B5C @ 0x08065B5C
unsigned __int8 *__fastcall sub_8065B5C(int a1, int a2, int a3, unsigned int a4)
{
  int v4; // r2
  int v5; // r3
  unsigned __int8 v7[4]; // [sp+0h] [bp-40h] BYREF
  char v8; // [sp+4h] [bp-3Ch] BYREF
  char v9; // [sp+5h] [bp-3Bh] BYREF
  _BYTE v10[2]; // [sp+6h] [bp-3Ah] BYREF
  unsigned __int8 v11[4]; // [sp+8h] [bp-38h] BYREF
  char *v12; // [sp+Ch] [bp-34h]
  char v13; // [sp+10h] [bp-30h]
  char v14; // [sp+11h] [bp-2Fh]
  char v15; // [sp+12h] [bp-2Eh]
  _BYTE v16[4]; // [sp+14h] [bp-2Ch] BYREF
  _BYTE v17[4]; // [sp+18h] [bp-28h] BYREF
  _BYTE v18[5]; // [sp+1Ch] [bp-24h] BYREF
  int v19; // [sp+21h] [bp-1Fh] BYREF
  int v20; // [sp+25h] [bp-1Bh] BYREF

  v7[0] = 28;
  v7[1] = 81;
  v7[2] = -111;
  v7[3] = 29;
  sub_803AC5C(v7, 2u, 1, a4);
  v16[0] = byte_200013BE;
  v16[1] = byte_200013BF;
  v16[2] = byte_200013C0;
  v8 = byte_200013C1;
  sub_803C078(0x20u, 0x55u, 134409868, 0);
  qmemcpy(v7, "=U", 2);
  v7[2] = 18;
  v11[0] = 2;
  v13 = 3;
  v12 = v16;
  sub_8030046(v16, 3);
  v14 = 2;
  v15 = 0;
  sub_803A5D4(v7, v11, 0);
  qmemcpy(v7, "OU", 2);
  v7[2] = 5;
  v11[0] = 2;
  v13 = 1;
  v12 = &v8;
  sub_8030046(&v8, 1);
  v14 = 0;
  v15 = 0;
  sub_803A5D4(v7, v11, 0);
  v10[0] = byte_200013C2;
  v17[0] = byte_200013C3;
  v17[1] = byte_200013C4;
  v17[2] = byte_200013C5;
  v9 = byte_200013C6;
  sub_803C078(0x20u, 0x60u, 134409876, 0);
  qmemcpy(v7, "7`", 2);
  v7[2] = 6;
  v11[0] = 2;
  v13 = 1;
  v12 = v10;
  sub_8030046(v10, 1);
  v14 = 0;
  v15 = 0;
  sub_803A5D4(v7, v11, 0);
  qmemcpy(v7, "=`", 2);
  v7[2] = 18;
  v11[0] = 2;
  v13 = 3;
  v12 = v17;
  sub_8030046(v17, 3);
  v14 = 2;
  v15 = 0;
  sub_803A5D4(v7, v11, 0);
  qmemcpy(v7, "O`", 2);
  v7[2] = 5;
  v11[0] = 2;
  v13 = 1;
  v12 = &v9;
  sub_8030046(&v9, 1);
  v14 = 0;
  v15 = 0;
  sub_803A5D4(v7, v11, 0);
  v18[0] = v18[0] & 0x3F | ((unsigned __int8)byte_200013B9 >> 7 << 7) | (((byte_200013B9 & 0x40) != 0) << 6);
  v18[0] = v18[0] & 0xDF | (32 * ((byte_200013B9 & 0x20) != 0));
  v18[0] = v18[0] & 0xEF | (16 * ((byte_200013B9 & 0x10) != 0));
  v18[1] = byte_200013BA;
  v18[2] = byte_200013BB;
  v18[3] = byte_200013BC;
  v18[4] = byte_200013BD;
  sub_8030688(&v19, (int *)&byte_200013BE, 4u);
  sub_8030688(&v20, (int *)&byte_200013C2, 5u);
  qmemcpy(v7, "{hI", 3);
  return sub_803ADA8(v7, v18, v4, v5);
}

