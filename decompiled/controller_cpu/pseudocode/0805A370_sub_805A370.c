// Function: sub_805A370 @ 0x0805A370
unsigned int sub_805A370()
{
  char v0; // r0
  _DWORD *v1; // r5
  unsigned __int8 v2; // r6
  int v3; // r7
  int v4; // r0
  int v5; // r5
  _DWORD *v6; // r6
  unsigned __int8 v7; // r7
  bool v8; // zf
  int v9; // r4
  char v10; // r0
  int v11; // r2
  int v12; // r3
  unsigned int result; // r0
  int v14; // r3
  int v15; // r3
  int v16; // r5
  bool v17; // cc
  char v18; // r0
  unsigned __int8 v19; // [sp+8h] [bp-30h] BYREF
  char v20; // [sp+9h] [bp-2Fh]
  __int16 v21; // [sp+Ah] [bp-2Eh]
  char v22[4]; // [sp+Ch] [bp-2Ch] BYREF
  void *v23; // [sp+10h] [bp-28h]
  char v24; // [sp+14h] [bp-24h] BYREF
  char v25; // [sp+15h] [bp-23h]
  char v26; // [sp+16h] [bp-22h]
  int v27[8]; // [sp+18h] [bp-20h] BYREF

  v19 = 0;
  v20 = 88;
  v21 = 2248;
  v22[0] = 2;
  sub_802FD28((int)&unk_200010E2, 20);
  v24 = v0;
  v23 = &unk_200010E2;
  v25 = 0;
  v26 = 0;
  sub_803A8E2(&v19, (unsigned __int8 *)v22, 1);
  v20 = 100;
  v21 = 3108;
  v25 = 1;
  sub_80404A6(0, v22, 0);
  v1 = &dword_20001044;
  v2 = 2;
  v3 = 4;
  do
  {
    v19 = v2;
    v23 = (char *)v1 + 178;
    sub_802FD28((int)v1 + 178, 16);
    sub_802FD88((unsigned __int8)v22[0], (int)v23, v4, (unsigned __int8)v21, (int)&v24);
    sub_803A5D4(&v19, (unsigned __int8 *)v22, 0);
    v2 += 40;
    v1 += 4;
    --v3;
  }
  while ( v3 );
  v22[0] = 2;
  v25 = 1;
  v26 = 0;
  v5 = 0;
  v6 = &dword_20001044;
  v7 = 1;
  do
  {
    v8 = v5 + 51 == (unsigned __int8)byte_200010DB;
    if ( v5 + 51 != (unsigned __int8)byte_200010DB )
      v8 = v5 + 1 == (unsigned __int8)byte_20001137;
    if ( v8 )
      v9 = 41;
    else
      v9 = 42;
    v19 = v7;
    v20 = 113;
    v21 = 3878;
    sub_802FD28((int)v6 + 126, 5);
    v24 = v10;
    v23 = (char *)v6 + 126;
    sub_803AA9A(&v19, v9, (unsigned __int8 *)v22, 0, 0, 0);
    if ( v5 + 1 == (unsigned __int8)byte_20001136 )
    {
      v19 += 10;
      v20 = 116;
      v21 = 0;
      v27[0] = (int)&unk_804C264;
      sub_803A74A(&v19, v27, 1, v12);
    }
    ++v5;
    v7 += 40;
    v6 = (_DWORD *)((char *)v6 + 5);
  }
  while ( v5 < 5 );
  result = (unsigned __int8)byte_20001138;
  if ( byte_20001138 == 1 )
  {
    v19 = 121;
    v20 = 89;
    v21 = 6223;
    sub_803A48C(&v19, 22, v11, v12);
    v19 += 8;
    v20 += 4;
    v21 = 4419;
    v27[0] = (int)&unk_804D260;
    sub_803A74A(&v19, v27, 0, v14);
    v16 = (unsigned __int8)byte_20001139;
    if ( byte_20001139 )
    {
      v19 = -123;
      v20 = 105;
      v21 = 513;
      v17 = (unsigned __int8)byte_20001139 < 0x24u;
      if ( (unsigned __int8)byte_20001139 < 0x24u )
        v17 = byte_20001139 == 0;
      else
        v16 = 35;
      if ( !v17 )
      {
        do
        {
          ++v19;
          v27[0] = (int)&unk_804CA40;
          sub_803A74A(&v19, v27, 0, v15);
          --v16;
        }
        while ( v16 );
      }
    }
    v19 = -86;
    v20 = 103;
    v21 = 1294;
    v22[0] = 0;
    v25 = 2;
    v23 = &unk_2000113A;
    sub_802FD28((int)&unk_2000113A, 3);
    v24 = v18;
    return sub_803A5D4(&v19, (unsigned __int8 *)v22, 0);
  }
  return result;
}

