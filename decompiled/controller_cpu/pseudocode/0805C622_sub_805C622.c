// Function: sub_805C622 @ 0x0805C622
unsigned __int8 *sub_805C622()
{
  int v0; // r2
  int v1; // r3
  int v2; // r4
  int *v3; // r5
  int v4; // r6
  int *v5; // r7
  char v6; // r0
  unsigned __int8 v7; // r0
  char *v8; // r5
  _DWORD *v9; // r11
  int v10; // r6
  unsigned __int8 *v11; // r7
  char *v12; // r8
  int v13; // r9
  unsigned __int8 v14; // t1
  char v15; // t1
  char v16; // r0
  unsigned __int8 v17; // r0
  int *v18; // r5
  _DWORD *v19; // r11
  int v20; // r6
  unsigned __int8 *v21; // r7
  char *v22; // r8
  int v23; // r9
  unsigned __int8 v24; // t1
  char v25; // t1
  char v26; // r0
  bool v27; // zf
  bool v28; // zf
  bool v29; // zf
  bool v30; // zf
  bool v31; // zf
  bool v32; // zf
  bool v33; // zf
  bool v34; // zf
  bool v35; // zf
  bool v36; // zf
  bool v37; // zf
  bool v38; // zf
  bool v39; // zf
  bool v40; // zf
  unsigned __int8 *result; // r0
  unsigned __int8 v42; // [sp+Ch] [bp-54h] BYREF
  char v43; // [sp+Dh] [bp-53h]
  char v44; // [sp+Eh] [bp-52h]
  char v45; // [sp+Fh] [bp-51h]
  int v46; // [sp+10h] [bp-50h] BYREF
  int v47; // [sp+14h] [bp-4Ch]
  int v48; // [sp+18h] [bp-48h] BYREF
  int v49; // [sp+1Ch] [bp-44h]
  unsigned __int8 v50[4]; // [sp+20h] [bp-40h] BYREF
  char *v51; // [sp+24h] [bp-3Ch]
  char v52; // [sp+28h] [bp-38h]
  char v53; // [sp+29h] [bp-37h]
  char v54; // [sp+2Ah] [bp-36h]
  int v55; // [sp+2Ch] [bp-34h] BYREF
  int v56; // [sp+30h] [bp-30h] BYREF
  _DWORD v57[11]; // [sp+34h] [bp-2Ch] BYREF

  v48 = -1855769337;
  v49 = 193;
  v46 = 1564418308;
  v47 = 122;
  v57[0] = sub_805CB88;
  v56 = *(_DWORD *)sub_805CB8C;
  v55 = *(_DWORD *)sub_805CB90;
  v42 = 6;
  v43 = 3;
  v44 = -66;
  v45 = 122;
  sub_803AC5C(&v42, 2u, 1, 0x7Au);
  v42 = 7;
  v43 = 4;
  v44 = -69;
  v45 = 119;
  v2 = 0;
  v3 = &v48;
  do
  {
    v4 = 0;
    v5 = &v46;
    do
    {
      if ( v2 >= 3 && v4 >= 2 )
      {
        if ( v4 != 2 )
          goto LABEL_9;
        v44 = 49;
        v45 = 60;
        v42 = -111;
        v6 = 63;
      }
      else
      {
        v44 = *((_BYTE *)v3 + 1) - *(_BYTE *)v3 + 1;
        v45 = *((_BYTE *)v5 + 1) - *(_BYTE *)v5 + 1;
        v42 = *(_BYTE *)v3;
        v6 = *(_BYTE *)v5;
      }
      v43 = v6;
      sub_803A48C(&v42, 38, v0, v1);
LABEL_9:
      ++v4;
      v5 = (int *)((char *)v5 + 1);
    }
    while ( v4 < 4 );
    ++v2;
    v3 = (int *)((char *)v3 + 1);
  }
  while ( v2 < 4 );
  v54 = 0;
  v53 = 1;
  if ( byte_20001294 < 0 )
    v7 = 3;
  else
    v7 = 7;
  v50[0] = v7;
  v8 = (char *)&v56;
  v9 = &dword_20001044;
  v10 = 2;
  do
  {
    v11 = (unsigned __int8 *)v57;
    v12 = (char *)&v55;
    v13 = 4;
    do
    {
      v14 = *v11++;
      v42 = v14;
      v43 = *v8;
      v15 = *v12++;
      v44 = v15;
      v45 = 12;
      sub_802FD28((int)v9 + 593, 6);
      v52 = v16;
      v51 = (char *)v9 + 593;
      sub_803A5D4(&v42, v50, 0);
      v9 = (_DWORD *)((char *)v9 + 6);
      --v13;
    }
    while ( v13 );
    ++v8;
    --v10;
  }
  while ( v10 );
  v54 = 0;
  v53 = 1;
  if ( byte_20001294 < 0 )
    v17 = 3;
  else
    v17 = 7;
  v50[0] = v17;
  v18 = &v56;
  v19 = &dword_20001044;
  v20 = 2;
  do
  {
    v21 = (unsigned __int8 *)v57;
    v22 = (char *)&v55;
    v23 = 3;
    do
    {
      v24 = *v21++;
      v42 = v24;
      v43 = *((_BYTE *)v18 + 2);
      v25 = *v22++;
      v44 = v25;
      v45 = 12;
      sub_802FD28((int)v19 + 641, 6);
      v52 = v26;
      v51 = (char *)v19 + 641;
      sub_803A5D4(&v42, v50, 0);
      v19 = (_DWORD *)((char *)v19 + 6);
      --v23;
    }
    while ( v23 );
    v18 = (int *)((char *)v18 + 1);
    --v20;
  }
  while ( v20 );
  sub_803C0DE(0x94u, 0x5Eu, 0x2Bu, 0x1Au, (int)&unk_804BDCC, 12, 6);
  v27 = byte_200012E9 == 101;
  if ( byte_200012E9 != 101 )
    v27 = byte_20001293 == 0;
  if ( v27 )
    sub_802FBE8(
      (unsigned __int8)(v48 + 1),
      (unsigned __int8)(v46 + 1),
      (unsigned __int8)(BYTE1(v48) - 1 - v48),
      (unsigned __int8)(BYTE1(v46) - 1 - v46),
      1);
  v28 = byte_200012E9 == 102;
  if ( byte_200012E9 != 102 )
    v28 = byte_20001293 == 1;
  if ( v28 )
    sub_802FBE8(
      (unsigned __int8)(BYTE1(v48) + 1),
      (unsigned __int8)(v46 + 1),
      (unsigned __int8)(BYTE2(v48) - 1 - BYTE1(v48)),
      (unsigned __int8)(BYTE1(v46) - 1 - v46),
      1);
  v29 = byte_200012E9 == 103;
  if ( byte_200012E9 != 103 )
    v29 = byte_20001293 == 2;
  if ( v29 )
    sub_802FBE8(
      (unsigned __int8)(BYTE2(v48) + 1),
      (unsigned __int8)(v46 + 1),
      (unsigned __int8)(HIBYTE(v48) - 1 - BYTE2(v48)),
      (unsigned __int8)(BYTE1(v46) - 1 - v46),
      1);
  v30 = byte_200012E9 == 104;
  if ( byte_200012E9 != 104 )
    v30 = byte_20001293 == 3;
  if ( v30 )
    sub_802FBE8(
      (unsigned __int8)(HIBYTE(v48) + 1),
      (unsigned __int8)(v46 + 1),
      (unsigned __int8)(v49 - 1 - HIBYTE(v48)),
      (unsigned __int8)(BYTE1(v46) - 1 - v46),
      1);
  v31 = byte_200012E9 == 105;
  if ( byte_200012E9 != 105 )
    v31 = byte_20001293 == 4;
  if ( v31 )
    sub_802FBE8(
      (unsigned __int8)(v48 + 1),
      (unsigned __int8)(BYTE1(v46) + 1),
      (unsigned __int8)(BYTE1(v48) - 1 - v48),
      (unsigned __int8)(BYTE2(v46) - 1 - BYTE1(v46)),
      1);
  v32 = byte_200012E9 == 106;
  if ( byte_200012E9 != 106 )
    v32 = byte_20001293 == 5;
  if ( v32 )
    sub_802FBE8(
      (unsigned __int8)(BYTE1(v48) + 1),
      (unsigned __int8)(BYTE1(v46) + 1),
      (unsigned __int8)(BYTE2(v48) - 1 - BYTE1(v48)),
      (unsigned __int8)(BYTE2(v46) - 1 - BYTE1(v46)),
      1);
  v33 = byte_200012E9 == 107;
  if ( byte_200012E9 != 107 )
    v33 = byte_20001293 == 6;
  if ( v33 )
    sub_802FBE8(
      (unsigned __int8)(BYTE2(v48) + 1),
      (unsigned __int8)(BYTE1(v46) + 1),
      (unsigned __int8)(HIBYTE(v48) - 1 - BYTE2(v48)),
      (unsigned __int8)(BYTE2(v46) - 1 - BYTE1(v46)),
      1);
  v34 = byte_200012E9 == 108;
  if ( byte_200012E9 != 108 )
    v34 = byte_20001293 == 7;
  if ( v34 )
    sub_802FBE8(
      (unsigned __int8)(HIBYTE(v48) + 1),
      (unsigned __int8)(BYTE1(v46) + 1),
      (unsigned __int8)(v49 - 1 - HIBYTE(v48)),
      (unsigned __int8)(BYTE2(v46) - 1 - BYTE1(v46)),
      1);
  v35 = byte_200012E9 == 109;
  if ( byte_200012E9 != 109 )
    v35 = byte_20001293 == 8;
  if ( v35 )
    sub_802FBE8(
      (unsigned __int8)(v48 + 1),
      (unsigned __int8)(BYTE2(v46) + 1),
      (unsigned __int8)(BYTE1(v48) - 1 - v48),
      (unsigned __int8)(HIBYTE(v46) - 1 - BYTE2(v46)),
      1);
  v36 = byte_200012E9 == 110;
  if ( byte_200012E9 != 110 )
    v36 = byte_20001293 == 9;
  if ( v36 )
    sub_802FBE8(
      (unsigned __int8)(BYTE1(v48) + 1),
      (unsigned __int8)(BYTE2(v46) + 1),
      (unsigned __int8)(BYTE2(v48) - 1 - BYTE1(v48)),
      (unsigned __int8)(HIBYTE(v46) - 1 - BYTE2(v46)),
      1);
  v37 = byte_200012E9 == 111;
  if ( byte_200012E9 != 111 )
    v37 = byte_20001293 == 10;
  if ( v37 )
    sub_802FBE8(
      (unsigned __int8)(BYTE2(v48) + 1),
      (unsigned __int8)(BYTE2(v46) + 1),
      (unsigned __int8)(HIBYTE(v48) - 1 - BYTE2(v48)),
      (unsigned __int8)(HIBYTE(v46) - 1 - BYTE2(v46)),
      1);
  v38 = byte_200012E9 == 112;
  if ( byte_200012E9 != 112 )
    v38 = byte_20001293 == 11;
  if ( v38 )
    sub_802FBE8(
      (unsigned __int8)(v48 + 1),
      (unsigned __int8)(HIBYTE(v46) + 1),
      (unsigned __int8)(BYTE1(v48) - 1 - v48),
      (unsigned __int8)(v47 - 1 - HIBYTE(v46)),
      1);
  v39 = byte_200012E9 == 113;
  if ( byte_200012E9 != 113 )
    v39 = byte_20001293 == 12;
  if ( v39 )
    sub_802FBE8(
      (unsigned __int8)(BYTE1(v48) + 1),
      (unsigned __int8)(HIBYTE(v46) + 1),
      (unsigned __int8)(BYTE2(v48) - 1 - BYTE1(v48)),
      (unsigned __int8)(v47 - 1 - HIBYTE(v46)),
      1);
  v40 = byte_200012E9 == 114;
  if ( byte_200012E9 != 114 )
    v40 = byte_20001293 == 13;
  if ( v40 )
    sub_802FBE8(
      (unsigned __int8)(BYTE2(v48) + 1),
      (unsigned __int8)(HIBYTE(v46) + 1),
      (unsigned __int8)(HIBYTE(v48) - 1 - BYTE2(v48)),
      (unsigned __int8)(v47 - 1 - HIBYTE(v46)),
      1);
  result = (unsigned __int8 *)(unsigned __int8)byte_200012E9;
  if ( byte_200012E9 == 115 )
  {
    sub_802FBE8(0x96u, 0x60u, 39, 22, 1);
    return sub_802F002(0x94u, 0x5Eu, 43, 26);
  }
  return result;
}

