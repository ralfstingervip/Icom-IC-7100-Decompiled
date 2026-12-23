// Function: sub_8059964 @ 0x08059964
unsigned __int8 *sub_8059964()
{
  char v0; // r0
  int v1; // r0
  int v2; // r2
  int v3; // r3
  _DWORD *v4; // r5
  unsigned __int8 v5; // r11
  int v6; // r7
  int v7; // r0
  int v8; // r5
  _DWORD *v9; // r11
  unsigned __int8 v10; // r7
  bool v11; // zf
  int v12; // r4
  int v13; // r10
  char v14; // r0
  int v15; // r3
  unsigned __int8 *result; // r0
  unsigned __int8 v17; // r0
  char v18; // r0
  unsigned __int8 v19; // [sp+8h] [bp-40h] BYREF
  char v20[7]; // [sp+9h] [bp-3Fh] BYREF
  unsigned __int8 v21[4]; // [sp+10h] [bp-38h] BYREF
  void *v22; // [sp+14h] [bp-34h]
  char v23; // [sp+18h] [bp-30h]
  char v24; // [sp+19h] [bp-2Fh]
  char v25; // [sp+1Ah] [bp-2Eh]
  int v26[11]; // [sp+1Ch] [bp-2Ch] BYREF

  v20[3] = 0;
  v19 = 0;
  v20[0] = 88;
  *(_WORD *)&v20[1] = 2248;
  v21[0] = 2;
  v24 = 0;
  v25 = 0;
  sub_802FD28((int)&unk_200010E2, 20);
  v23 = v0;
  v22 = &unk_200010E2;
  sub_803A8E2(&v19, v21, 1);
  v19 = -80;
  v20[0] = 89;
  *(_WORD *)&v20[1] = 2584;
  v21[0] = 2;
  v24 = 2;
  v23 = 4;
  v22 = &unk_200011EF;
  sub_803A5D4(&v19, v21, 0);
  if ( byte_20001156 )
  {
    v19 = 0;
    v20[0] = 101;
    *(_WORD *)&v20[1] = 2760;
    v21[0] = 2;
    v24 = 0;
    v22 = &unk_200011A3;
    sub_802FD28((int)&unk_200011A3, 73);
    sub_802FD88(v21[0], (int)v22, v1, (unsigned __int8)v20[1], (int)&v20[3]);
    v23 = v20[3];
    sub_803A5D4(&v19, v21, 0);
  }
  else
  {
    qmemcpy(v20, "e&\n", 3);
    v21[0] = 2;
    v24 = 1;
    v4 = &dword_20001044;
    v5 = 1;
    v6 = 4;
    do
    {
      v19 = v5;
      v22 = (char *)v4 + 275;
      sub_802FD28((int)v4 + 275, 19);
      sub_802FD88(v21[0], (int)v22, v7, (unsigned __int8)v20[1], (int)&v20[3]);
      v23 = v20[3];
      sub_803A5D4(&v19, v21, 0);
      v5 += 40;
      v4 = (_DWORD *)((char *)v4 + 19);
      --v6;
    }
    while ( v6 );
  }
  v21[0] = 2;
  v24 = 1;
  v25 = 0;
  v8 = 0;
  v9 = &dword_20001044;
  v10 = 1;
  do
  {
    v11 = v8 + 51 == (unsigned __int8)byte_200010DB;
    if ( v8 + 51 != (unsigned __int8)byte_200010DB )
      v11 = v8 + 1 == (unsigned __int8)byte_200011EE;
    if ( v11 )
      v12 = 41;
    else
      v12 = 42;
    v13 = v8 + 1;
    v19 = v10;
    if ( v8 + 1 == (unsigned __int8)byte_200011EC )
    {
      v20[0] = 113;
      *(_WORD *)&v20[1] = 3878;
      sub_803A48C(&v19, v12, v2, v3);
      v19 = v10 + 9;
      v20[0] = 116;
      *(_WORD *)&v20[1] = 14;
      sub_802FD28((int)v9 + 126, 5);
      v23 = v14;
      v22 = (char *)v9 + 126;
      sub_803A5D4(&v19, v21, 1);
      v19 = v10 + 28;
      strcpy(v20, "t");
      v20[2] = 0;
      v26[0] = (int)&unk_804C25C;
      sub_803A74A(&v19, v26, 1, v15);
      result = (unsigned __int8 *)(unsigned __int8)byte_200011ED;
      if ( v13 != (unsigned __int8)byte_200011ED )
        goto LABEL_17;
      v17 = v10 + 7;
    }
    else
    {
      v20[0] = 113;
      *(_WORD *)&v20[1] = 3878;
      sub_802FD28((int)v9 + 126, 5);
      v23 = v18;
      v22 = (char *)v9 + 126;
      sub_803AA9A(&v19, v12, v21, 0, 0, 0);
      result = (unsigned __int8 *)(unsigned __int8)byte_200011ED;
      if ( v13 != (unsigned __int8)byte_200011ED )
        goto LABEL_17;
      v17 = v19 + 10;
    }
    v19 = v17;
    strcpy(v20, "t");
    v20[2] = 0;
    v26[0] = (int)&unk_804C264;
    result = sub_803A74A(&v19, v26, 1, v3);
LABEL_17:
    ++v8;
    v10 += 40;
    v9 = (_DWORD *)((char *)v9 + 5);
  }
  while ( v8 < 5 );
  return result;
}

