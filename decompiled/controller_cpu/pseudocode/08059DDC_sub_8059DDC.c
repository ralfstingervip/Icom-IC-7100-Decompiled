// Function: sub_8059DDC @ 0x08059DDC
unsigned __int8 *sub_8059DDC()
{
  char v0; // r0
  char v1; // r0
  int v2; // r3
  int v3; // r6
  _DWORD *v4; // r7
  unsigned __int8 v5; // r4
  __int16 v6; // r3
  int v7; // r2
  int v8; // r3
  int v9; // r3
  int v10; // r3
  int v11; // r5
  char *v12; // r6
  unsigned __int8 v13; // r7
  int v14; // r4
  char v15; // r0
  unsigned __int8 *result; // r0
  unsigned __int8 v17; // [sp+Ch] [bp-34h] BYREF
  char v18; // [sp+Dh] [bp-33h]
  __int16 v19; // [sp+Eh] [bp-32h]
  void *v20; // [sp+10h] [bp-30h] BYREF
  unsigned __int8 v21[4]; // [sp+14h] [bp-2Ch] BYREF
  char *v22; // [sp+18h] [bp-28h]
  char v23; // [sp+1Ch] [bp-24h]
  char v24; // [sp+1Dh] [bp-23h]
  char v25; // [sp+1Eh] [bp-22h]

  v17 = 0;
  v18 = 88;
  v19 = 2248;
  v21[0] = 2;
  sub_802FD28((int)&unk_200010E2, 20);
  v23 = v0;
  v22 = (char *)&unk_200010E2;
  v24 = 0;
  v25 = 0;
  sub_803A8E2(&v17, v21, 1);
  v17 = -84;
  v18 = 101;
  LOBYTE(v19) = 20;
  v21[0] = 2;
  v24 = 2;
  sub_802FD28((int)&word_200010F9 + 1, 4);
  v23 = v1;
  v22 = (char *)&word_200010F9 + 1;
  sub_803A5D4(&v17, v21, 0);
  if ( HIBYTE(word_200010F7) )
  {
    v17 = 34;
    v18 = 106;
    v19 = 0;
    v20 = &unk_804C204;
    sub_803A74A(&v17, (int *)&v20, 0, v2);
  }
  if ( (_BYTE)word_200010F9 )
  {
    v17 = -93;
    v18 = 106;
    v19 = 0;
    v20 = &unk_804C20C;
    sub_803A74A(&v17, (int *)&v20, 0, v2);
  }
  v17 = 39;
  v18 = 106;
  v19 = 0;
  v20 = &unk_804C1F4;
  sub_803A74A(&v17, (int *)&v20, 0, v2);
  LOBYTE(v19) = 2;
  v3 = 0;
  v4 = &dword_20001044;
  v5 = 39;
  do
  {
    v17 = v5;
    v6 = *((unsigned __int8 *)v4 + 186);
    v18 = 106 - v6;
    HIBYTE(v19) = v6;
    sub_802FBE8(v5, (unsigned __int8)(106 - v6), (unsigned __int8)v19, v6, 0);
    if ( v3 + 1 == (unsigned __int8)word_200010F7 )
    {
      v17 = v5 - 2;
      v18 = 107;
      v19 = 774;
      v20 = &unk_804C21C;
      sub_803005E((unsigned __int8)(v5 - 2), 0x6Bu, 6, 3);
      sub_803A74A(&v17, (int *)&v20, 0, v9);
      v17 = v5;
      v18 = 106;
      v19 = 258;
      sub_802FBE8(v5, 0x6Au, 2, 1, 1);
    }
    ++v3;
    v5 += 2;
    v4 = (_DWORD *)((char *)v4 + 1);
  }
  while ( v3 < 61 );
  v19 = 3878;
  v21[0] = 2;
  v24 = 1;
  v25 = 0;
  if ( byte_200010DB == 51 )
  {
    v17 = 1;
    v18 = 113;
    v19 = 3878;
    sub_803A48C(&v17, 41, v7, v8);
    v17 = 11;
    v18 = 116;
    if ( byte_200010F6 )
      v20 = &unk_804C170;
    else
      v20 = &unk_804C168;
    sub_803A74A(&v17, (int *)&v20, 1, v10);
  }
  else if ( byte_200010F6 )
  {
    sub_803C0DE(1u, 0x71u, 0x26u, 0xFu, (int)&unk_804C170, 10, 3);
  }
  else
  {
    sub_803C0DE(1u, 0x71u, 0x26u, 0xFu, (int)&unk_804C168, 10, 3);
  }
  v11 = 1;
  v12 = (char *)&unk_20001049;
  v13 = 41;
  do
  {
    if ( v11 + 51 == (unsigned __int8)byte_200010DB )
      v14 = 41;
    else
      v14 = 42;
    v17 = v13;
    v18 = 113;
    v19 = 3878;
    sub_802FD28((int)(v12 + 126), 5);
    v23 = v15;
    v22 = v12 + 126;
    result = sub_803AA9A(&v17, v14, v21, 0, 0, 0);
    ++v11;
    v13 += 40;
    v12 += 5;
  }
  while ( v11 < 5 );
  return result;
}

