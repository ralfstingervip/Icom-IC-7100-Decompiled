// Function: sub_805CB94 @ 0x0805CB94
unsigned __int8 *sub_805CB94()
{
  int v0; // r2
  int v1; // r3
  char v2; // r4
  int v3; // r5
  unsigned __int8 v4; // r6
  int v5; // r7
  unsigned __int8 v6; // r0
  char *v7; // r6
  _DWORD *v8; // r11
  int v9; // r7
  unsigned __int8 *v10; // r8
  int v11; // r9
  unsigned __int8 v12; // t1
  char v13; // r0
  bool v14; // zf
  bool v15; // zf
  bool v16; // zf
  bool v17; // zf
  bool v18; // zf
  bool v19; // zf
  bool v20; // zf
  bool v21; // zf
  bool v22; // zf
  bool v23; // zf
  bool v24; // zf
  bool v25; // zf
  bool v26; // zf
  bool v27; // zf
  bool v28; // zf
  bool v29; // zf
  bool v30; // zf
  bool v31; // zf
  bool v32; // zf
  bool v33; // zf
  unsigned __int8 *result; // r0
  char v35; // r3
  unsigned int v36; // r1
  unsigned __int8 v37; // [sp+4h] [bp-44h] BYREF
  char v38; // [sp+5h] [bp-43h]
  char v39; // [sp+6h] [bp-42h]
  char v40; // [sp+7h] [bp-41h]
  unsigned __int8 v41[4]; // [sp+8h] [bp-40h] BYREF
  char *v42; // [sp+Ch] [bp-3Ch]
  char v43; // [sp+10h] [bp-38h]
  char v44; // [sp+11h] [bp-37h]
  char v45; // [sp+12h] [bp-36h]
  _DWORD v46[2]; // [sp+14h] [bp-34h] BYREF
  _DWORD v47[11]; // [sp+1Ch] [bp-2Ch] BYREF

  v47[0] = 1648699403;
  v47[1] = 127;
  v46[0] = 1682451472;
  v46[1] = 0;
  v37 = 6;
  v38 = 3;
  v39 = -66;
  v40 = 122;
  sub_803AC5C(&v37, 2u, 1, 0);
  v39 = 30;
  v40 = 29;
  v2 = 7;
  v3 = 4;
  do
  {
    v4 = 10;
    v5 = 5;
    do
    {
      v37 = v4;
      v38 = v2;
      sub_803A48C(&v37, 38, v0, v1);
      v4 += 29;
      --v5;
    }
    while ( v5 );
    v2 += 28;
    --v3;
  }
  while ( v3 );
  v45 = 0;
  v44 = 1;
  if ( byte_20001296 < 0 )
    v6 = 3;
  else
    v6 = 7;
  v41[0] = v6;
  v7 = (char *)v46;
  v8 = &dword_20001044;
  v9 = 4;
  do
  {
    v10 = (unsigned __int8 *)v47;
    v11 = 5;
    do
    {
      v12 = *v10++;
      v37 = v12;
      v38 = *v7;
      v39 = 28;
      v40 = 12;
      sub_802FD28((int)v8 + 595, 2);
      v43 = v13;
      v42 = (char *)v8 + 595;
      sub_803A5D4(&v37, v41, 0);
      v8 = (_DWORD *)((char *)v8 + 2);
      --v11;
    }
    while ( v11 );
    ++v7;
    --v9;
  }
  while ( v9 );
  sub_80403BE((unsigned __int8)byte_20001294, (unsigned __int8)byte_20001293);
  v14 = byte_200012BF == 101;
  if ( byte_200012BF != 101 )
    v14 = byte_20001295 == 0;
  if ( v14 )
    sub_802FBE8(0xBu, 8u, 28, 27, 1);
  v15 = byte_200012BF == 102;
  if ( byte_200012BF != 102 )
    v15 = byte_20001295 == 1;
  if ( v15 )
    sub_802FBE8(0x28u, 8u, 28, 27, 1);
  v16 = byte_200012BF == 103;
  if ( byte_200012BF != 103 )
    v16 = byte_20001295 == 2;
  if ( v16 )
    sub_802FBE8(0x45u, 8u, 28, 27, 1);
  v17 = byte_200012BF == 104;
  if ( byte_200012BF != 104 )
    v17 = byte_20001295 == 3;
  if ( v17 )
    sub_802FBE8(0x62u, 8u, 28, 27, 1);
  v18 = byte_200012BF == 105;
  if ( byte_200012BF != 105 )
    v18 = byte_20001295 == 4;
  if ( v18 )
    sub_802FBE8(0x7Fu, 8u, 28, 27, 1);
  v19 = byte_200012BF == 106;
  if ( byte_200012BF != 106 )
    v19 = byte_20001295 == 5;
  if ( v19 )
    sub_802FBE8(0xBu, 0x24u, 28, 27, 1);
  v20 = byte_200012BF == 107;
  if ( byte_200012BF != 107 )
    v20 = byte_20001295 == 6;
  if ( v20 )
    sub_802FBE8(0x28u, 0x24u, 28, 27, 1);
  v21 = byte_200012BF == 108;
  if ( byte_200012BF != 108 )
    v21 = byte_20001295 == 7;
  if ( v21 )
    sub_802FBE8(0x45u, 0x24u, 28, 27, 1);
  v22 = byte_200012BF == 109;
  if ( byte_200012BF != 109 )
    v22 = byte_20001295 == 8;
  if ( v22 )
    sub_802FBE8(0x62u, 0x24u, 28, 27, 1);
  v23 = byte_200012BF == 110;
  if ( byte_200012BF != 110 )
    v23 = byte_20001295 == 9;
  if ( v23 )
    sub_802FBE8(0x7Fu, 0x24u, 28, 27, 1);
  v24 = byte_200012BF == 111;
  if ( byte_200012BF != 111 )
    v24 = byte_20001295 == 10;
  if ( v24 )
    sub_802FBE8(0xBu, 0x40u, 28, 27, 1);
  v25 = byte_200012BF == 112;
  if ( byte_200012BF != 112 )
    v25 = byte_20001295 == 11;
  if ( v25 )
    sub_802FBE8(0x28u, 0x40u, 28, 27, 1);
  v26 = byte_200012BF == 113;
  if ( byte_200012BF != 113 )
    v26 = byte_20001295 == 12;
  if ( v26 )
    sub_802FBE8(0x45u, 0x40u, 28, 27, 1);
  v27 = byte_200012BF == 114;
  if ( byte_200012BF != 114 )
    v27 = byte_20001295 == 13;
  if ( v27 )
    sub_802FBE8(0x62u, 0x40u, 28, 27, 1);
  v28 = byte_200012BF == 115;
  if ( byte_200012BF != 115 )
    v28 = byte_20001295 == 14;
  if ( v28 )
    sub_802FBE8(0x7Fu, 0x40u, 28, 27, 1);
  v29 = byte_200012BF == 116;
  if ( byte_200012BF != 116 )
    v29 = byte_20001295 == 15;
  if ( v29 )
    sub_802FBE8(0xBu, 0x5Cu, 28, 27, 1);
  v30 = byte_200012BF == 117;
  if ( byte_200012BF != 117 )
    v30 = byte_20001295 == 16;
  if ( v30 )
    sub_802FBE8(0x28u, 0x5Cu, 28, 27, 1);
  v31 = byte_200012BF == 118;
  if ( byte_200012BF != 118 )
    v31 = byte_20001295 == 17;
  if ( v31 )
    sub_802FBE8(0x45u, 0x5Cu, 28, 27, 1);
  v32 = byte_200012BF == 119;
  if ( byte_200012BF != 119 )
    v32 = byte_20001295 == 18;
  if ( v32 )
    sub_802FBE8(0x62u, 0x5Cu, 28, 27, 1);
  v33 = byte_200012BF == 120;
  if ( byte_200012BF != 120 )
    v33 = byte_20001295 == 19;
  if ( v33 )
    sub_802FBE8(0x7Fu, 0x5Cu, 28, 27, 1);
  result = (unsigned __int8 *)(unsigned __int8)byte_200012BF;
  switch ( byte_200012BF )
  {
    case 'y':
      sub_802FBE8(0xA4u, 9u, 25, 35, 1);
      v35 = 39;
      v36 = 7;
      break;
    case 'z':
      sub_802FBE8(0xA4u, 0x35u, 25, 35, 1);
      v35 = 39;
      v36 = 51;
      break;
    case '{':
      sub_802FBE8(0xA4u, 0x63u, 25, 19, 1);
      v35 = 23;
      v36 = 97;
      break;
    default:
      return result;
  }
  return sub_802F002(0xA2u, v36, 29, v35);
}

