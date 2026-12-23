// Function: sub_8058FD8 @ 0x08058FD8
unsigned __int8 *sub_8058FD8()
{
  char v0; // r0
  int v1; // r0
  int v2; // r2
  int v3; // r3
  int v4; // r3
  char v5; // r0
  int v6; // r1
  unsigned __int8 v8; // [sp+Ch] [bp-24h] BYREF
  char v9[7]; // [sp+Dh] [bp-23h] BYREF
  char *v10; // [sp+14h] [bp-1Ch]
  char v11; // [sp+18h] [bp-18h]
  char v12; // [sp+19h] [bp-17h]
  char v13; // [sp+1Ah] [bp-16h]
  void *v14; // [sp+1Ch] [bp-14h] BYREF

  v8 = 0;
  v9[0] = 88;
  v9[1] = -56;
  v9[2] = 8;
  v9[3] = 2;
  sub_802FD28((int)&unk_200010E2, 20);
  v11 = v0;
  v10 = (char *)&unk_200010E2;
  v12 = 0;
  v13 = 0;
  sub_803A8E2(&v8, (unsigned __int8 *)&v9[3], 1);
  sub_803E128();
  v8 = -93;
  strcpy(v9, "[\"");
  v9[3] = 2;
  v12 = 1;
  v13 = 0;
  sub_802FD28((int)"STEP", 5);
  v11 = v1;
  v10 = "STEP";
  sub_8030046("STEP", v1);
  sub_803A5D4(&v8, (unsigned __int8 *)&v9[3], 0);
  v8 = -87;
  v9[0] = 101;
  v9[1] = 23;
  v9[2] = 0;
  v9[3] = 2;
  v12 = 2;
  v13 = 0;
  v11 = 4;
  v10 = &byte_200010FB;
  sub_8030046(&byte_200010FB, 4);
  sub_803A5D4(&v8, (unsigned __int8 *)&v9[3], 0);
  v9[1] = 38;
  v9[2] = 15;
  if ( byte_200010DB == 51 )
  {
    v8 = 1;
    v9[0] = 113;
    sub_803A48C(&v8, 41, v2, v3);
    v8 = 11;
    v9[0] = 116;
    if ( byte_200010F6 )
      v14 = &unk_804C170;
    else
      v14 = &unk_804C168;
    sub_803A74A(&v8, (int *)&v14, 1, v4);
  }
  else if ( byte_200010F6 )
  {
    sub_803C0DE(1u, 0x71u, 0x26u, 0xFu, (int)&unk_804C170, 10, 3);
  }
  else
  {
    sub_803C0DE(1u, 0x71u, 0x26u, 0xFu, (int)&unk_804C168, 10, 3);
  }
  v8 = -95;
  v9[0] = 113;
  v9[3] = 2;
  v12 = 1;
  v13 = 0;
  sub_802FD28((int)&unk_200010D6, 5);
  v11 = v5;
  v10 = (char *)&unk_200010D6;
  if ( byte_200010DB == 55 )
    v6 = 41;
  else
    v6 = 42;
  return sub_803AA9A(&v8, v6, (unsigned __int8 *)&v9[3], 0, 0, 0);
}

