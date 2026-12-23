// Function: sub_80585AC @ 0x080585AC
__int64 sub_80585AC()
{
  char v0; // r0
  char v1; // r0
  char v2; // r0
  char v3; // r0
  char v4; // r0
  char v5; // r0
  char v6; // r0
  unsigned __int8 v8; // [sp+0h] [bp-20h] BYREF
  char v9; // [sp+1h] [bp-1Fh]
  char v10; // [sp+2h] [bp-1Eh]
  char v11; // [sp+3h] [bp-1Dh]
  unsigned __int8 v12[4]; // [sp+4h] [bp-1Ch] BYREF
  char *v13; // [sp+8h] [bp-18h]
  char v14; // [sp+Ch] [bp-14h]
  char v15; // [sp+Dh] [bp-13h]
  char v16; // [sp+Eh] [bp-12h]

  v8 = 0;
  v9 = 88;
  v10 = -56;
  v11 = 8;
  v12[0] = 2;
  sub_802FD28((int)&unk_200010E2, 20);
  v14 = v0;
  v13 = (char *)&unk_200010E2;
  v15 = 0;
  v16 = 0;
  if ( &unk_200010E2 )
    sub_803A8E2(&v8, v12, 1);
  sub_803C078(1u, 0x66u, (int)&unk_804BFF4, 0);
  v8 = 34;
  v9 = 101;
  v12[0] = 2;
  sub_802FD28((int)&byte_200010F6, 10);
  v14 = v1;
  v13 = &byte_200010F6;
  v15 = 0;
  sub_803A5D4(&v8, v12, 0);
  v8 = -103;
  v9 = 101;
  v10 = 18;
  sub_802FD28((int)&byte_20001101, 3);
  v14 = v2;
  v13 = &byte_20001101;
  v15 = 2;
  sub_803A5D4(&v8, v12, 0);
  v8 = -82;
  v9 = 101;
  sub_802FD28((int)&byte_20001104, 3);
  v14 = v3;
  v13 = &byte_20001104;
  v15 = 0;
  sub_803A5D4(&v8, v12, 0);
  v8 = 34;
  v9 = 115;
  v12[0] = 2;
  sub_802FD28((int)&byte_20001107, 10);
  v14 = v4;
  v13 = &byte_20001107;
  v15 = 0;
  sub_803A5D4(&v8, v12, 0);
  v8 = -103;
  v9 = 115;
  v10 = 18;
  sub_802FD28((int)&unk_20001112, 3);
  v14 = v5;
  v13 = (char *)&unk_20001112;
  v15 = 2;
  sub_803A5D4(&v8, v12, 0);
  v8 = -82;
  v9 = 115;
  sub_802FD28((int)&unk_20001115, 3);
  v14 = v6;
  v13 = (char *)&unk_20001115;
  v15 = 0;
  sub_803A5D4(&v8, v12, 0);
  v8 = 88;
  v9 = 102;
  v10 = 62;
  v11 = 7;
  sub_803A7F6(&v8, 0, (unsigned __int8)byte_20001100);
  v8 = 88;
  v9 = 116;
  v10 = 62;
  v11 = 7;
  return sub_803A7F6(&v8, 0, (unsigned __int8)byte_20001111);
}

