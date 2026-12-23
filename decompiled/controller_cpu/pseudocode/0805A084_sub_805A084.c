// Function: sub_805A084 @ 0x0805A084
void sub_805A084()
{
  int v0; // r5
  char v1; // r0
  char v2; // r0
  char v3; // r0
  char v4; // r0
  char v5; // r0
  char v6; // r0
  char v7; // r0
  char v8; // r0
  char v9; // r0
  char v10; // r0
  char v11; // r0
  char v12; // r0
  char v13; // r0
  char v14; // r0
  char v15; // r0
  char v16; // r0
  char v17; // r0
  char v18; // r0
  unsigned __int8 v19; // [sp+0h] [bp-20h] BYREF
  char v20; // [sp+1h] [bp-1Fh]
  char v21; // [sp+2h] [bp-1Eh]
  char v22; // [sp+3h] [bp-1Dh]
  unsigned __int8 v23[4]; // [sp+4h] [bp-1Ch] BYREF
  char *v24; // [sp+8h] [bp-18h]
  char v25; // [sp+Ch] [bp-14h]
  char v26; // [sp+Dh] [bp-13h]
  char v27; // [sp+Eh] [bp-12h]

  v0 = (unsigned __int8)byte_200010E1;
  v19 = 0;
  if ( byte_200010E1 == 1 )
    v1 = 56;
  else
    v1 = 35;
  v20 = v1;
  v21 = -56;
  v22 = 8;
  v23[0] = 2;
  sub_802FD28((int)&unk_200010E2, 20);
  v25 = v2;
  v24 = (char *)&unk_200010E2;
  v26 = 0;
  v27 = 0;
  if ( &dword_20001044 != (_DWORD *)-158 )
    sub_803A8E2(&v19, v23, 1);
  v19 = 7;
  if ( v0 == 1 )
    v3 = 69;
  else
    v3 = 51;
  v20 = v3;
  v21 = 18;
  v23[0] = 1;
  v26 = 0;
  sub_802FD28((int)&byte_20001156, 4);
  v25 = v4;
  v24 = &byte_20001156;
  sub_803A5D4(&v19, v23, 0);
  v19 = 37;
  if ( v0 == 1 )
    v5 = 69;
  else
    v5 = 51;
  v20 = v5;
  v21 = -94;
  v23[0] = 1;
  v26 = 0;
  sub_802FD28((int)&byte_2000115A, 70);
  v25 = v6;
  v24 = &byte_2000115A;
  sub_803A5D4(&v19, v23, 0);
  v19 = 7;
  if ( v0 == 1 )
    v7 = 80;
  else
    v7 = 67;
  v20 = v7;
  v21 = 18;
  v23[0] = 1;
  v26 = 0;
  sub_802FD28((int)&unk_200011A0, 4);
  v25 = v8;
  v24 = (char *)&unk_200011A0;
  sub_803A5D4(&v19, v23, 0);
  v19 = 37;
  if ( v0 == 1 )
    v9 = 80;
  else
    v9 = 67;
  v20 = v9;
  v21 = -94;
  v23[0] = 1;
  v26 = 0;
  sub_802FD28((int)&unk_200011A4, 70);
  v25 = v10;
  v24 = (char *)&unk_200011A4;
  sub_803A5D4(&v19, v23, 0);
  v19 = 7;
  if ( v0 == 1 )
    v11 = 91;
  else
    v11 = 83;
  v20 = v11;
  v21 = 18;
  v23[0] = 1;
  v26 = 0;
  sub_802FD28((int)&unk_200011EA, 4);
  v25 = v12;
  v24 = (char *)&unk_200011EA;
  sub_803A5D4(&v19, v23, 0);
  v19 = 37;
  if ( v0 == 1 )
    v13 = 91;
  else
    v13 = 83;
  v20 = v13;
  v21 = -94;
  v23[0] = 1;
  v26 = 0;
  sub_802FD28((int)&byte_200011EE, 70);
  v25 = v14;
  v24 = &byte_200011EE;
  sub_803A5D4(&v19, v23, 0);
  v19 = 7;
  if ( v0 == 1 )
    v15 = 102;
  else
    v15 = 99;
  v20 = v15;
  v21 = 18;
  v23[0] = 1;
  v26 = 0;
  sub_802FD28((int)&unk_20001234, 4);
  v25 = v16;
  v24 = (char *)&unk_20001234;
  sub_803A5D4(&v19, v23, 0);
  v19 = 37;
  if ( v0 == 1 )
    v17 = 102;
  else
    v17 = 99;
  v20 = v17;
  v21 = -94;
  v23[0] = 1;
  v26 = 0;
  sub_802FD28((int)&unk_20001238, 70);
  v25 = v18;
  v24 = (char *)&unk_20001238;
  sub_803A5D4(&v19, v23, 0);
  sub_803C10E();
}

