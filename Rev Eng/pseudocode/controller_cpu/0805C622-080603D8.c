/* @@ 0x0805C622 sub_805C622 | 1366B | hexrays | callers(0):  */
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

/* @@ 0x0805CB88 sub_805CB88 | 4B | hexrays | callers(0):  */
int __fastcall sub_805CB88(int a1, int a2, unsigned int a3)
{
 STACK[0x190] = a3;
 return sub_805CB8C();
}

/* @@ 0x0805CB8C sub_805CB8C | 4B | hexrays | callers(0):  */
int __fastcall sub_805CB8C(int a1, int a2)
{
 *(_DWORD *)(a2 + 100) = a2;
 return sub_805CB90();
}

/* @@ 0x0805CB90 sub_805CB90 | 4B | hexrays | callers(0):  */
int __fastcall sub_805CB90(int a1, int a2)
{
 return sub_805CB94(a1, a2 + 45);
}

/* @@ 0x0805CB94 sub_805CB94 | 936B | hexrays | callers(1): sub_804054E | strings: (Eb */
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

/* @@ 0x0805CF54 sub_805CF54 | 1794B | hexrays | callers(0):  | strings: 6d6d6d;    999QQQ */
unsigned int sub_805CF54()
{
 int v0; // r2
 int v1; // r3
 int v2; // r2
 int v3; // r3
 int v4; // r2
 int v5; // r3
 int v6; // r2
 int v7; // r3
 int v8; // r2
 int v9; // r3
 char v10; // r4
 int v11; // r5
 int v12; // r2
 int v13; // r3
 int v14; // r2
 int v15; // r3
 int v16; // r2
 int v17; // r3
 unsigned __int8 v18; // r0
 int v19; // r2
 int v20; // r3
 unsigned __int8 v21; // r0
 int v22; // r2
 int v23; // r3
 int v24; // r5
 _DWORD *v25; // r6
 int *v26; // r7
 unsigned __int8 *v27; // r5
 char *v28; // r6
 unsigned __int8 **v29; // r7
 int v30; // r8
 _BYTE *v31; // r5
 unsigned __int8 v32; // t1
 _BYTE *v33; // r6
 char v34; // t1
 unsigned __int8 **v35; // r7
 unsigned __int8 *v36; // t1
 unsigned __int8 *v37; // t1
 unsigned __int8 *v38; // t1
 int v39; // r2
 int v40; // r3
 char v41; // r0
 int v42; // r2
 int v43; // r3
 unsigned int result; // r0
 char v45; // r3
 char v46; // r2
 unsigned int v47; // r1
 unsigned int v48; // r0
 unsigned __int8 v49; // [sp+Ch] [bp-6Ch] BYREF
 char v50; // [sp+Dh] [bp-6Bh]
 unsigned __int8 v51; // [sp+Eh] [bp-6Ah]
 char v52; // [sp+Fh] [bp-69h]
 unsigned __int8 v53[4]; // [sp+10h] [bp-68h] BYREF
 unsigned __int8 *v54; // [sp+14h] [bp-64h]
 char v55; // [sp+18h] [bp-60h]
 char v56; // [sp+19h] [bp-5Fh]
 char v57; // [sp+1Ah] [bp-5Eh]
 _BYTE v58[4]; // [sp+1Ch] [bp-5Ch] BYREF
 int v59; // [sp+20h] [bp-58h] BYREF
 _WORD v60[6]; // [sp+24h] [bp-54h] BYREF
 _WORD v61[6]; // [sp+30h] [bp-48h] BYREF
 _BYTE v62[60]; // [sp+3Ch] [bp-3Ch] BYREF
 v58[0] = 0;
 ((void (__fastcall *)(_BYTE *, void *, int))loc_80306A8)(v62, &unk_805D66C, 36);
 strcpy((char *)v60, "\b6d\b6d\b6d");
 v60[5] = unk_805D69A;
 strcpy((char *)v61, "   999QQQ");
 v61[5] = unk_805D6A6;
 v59 = -2105904534;
 v49 = 6;
 v50 = 3;
 v51 = -66;
 v52 = 122;
 sub_803AC5C(&v49, 2u, 1, *(unsigned int *)"99QQQ");
 v49 = 7;
 v50 = 4;
 v51 = -69;
 v52 = 22;
 sub_803A48C(&v49, 38, v0, v1);
 v51 = 47;
 v52 = 26;
 v49 = 7;
 v50 = 25;
 sub_803A48C(&v49, 38, v2, v3);
 v49 = 53;
 v50 = 25;
 sub_803A48C(&v49, 38, v4, v5);
 v49 = 99;
 v50 = 25;
 sub_803A48C(&v49, 38, v6, v7);
 v10 = 49;
 v11 = 3;
 do
 {
  v49 = 7;
  v50 = v10;
  sub_803A48C(&v49, 38, v8, v9);
  v49 = 53;
  v50 = v10;
  sub_803A48C(&v49, 38, v12, v13);
  v49 = 99;
  v50 = v10;
  sub_803A48C(&v49, 38, v14, v15);
  v10 += 24;
  --v11;
 }
 while ( v11 );
 v49 = -111;
 v50 = 25;
 v51 = 49;
 v52 = 98;
 sub_803A48C(&v49, 38, v8, v9);
 v49 = 9;
 v50 = 6;
 v51 = 27;
 v52 = 18;
 sub_803A48C(&v49, 42, v16, v17);
 v57 = 0;
 v56 = 1;
 v53[0] = 7;
 v49 = 11;
 v50 = 9;
 v51 = 23;
 v52 = 12;
 v55 = 2;
 v54 = (unsigned __int8 *)&unk_805D2A4;
 v18 = sub_802FD88(7, (int)&unk_805D2A4, 2, 0, 0);
 v58[0] = v49 + (v51 >> 1) - (v18 >> 1);
 sub_8004F70(v54, v58, v50, v53[0], 0);
 v49 = -91;
 v50 = 6;
 v51 = 27;
 v52 = 18;
 sub_803A48C(&v49, 42, v19, v20);
 v57 = 0;
 v56 = 1;
 v53[0] = 7;
 v49 = -89;
 v50 = 9;
 v51 = 23;
 v52 = 12;
 v55 = 2;
 v54 = (unsigned __int8 *)&unk_805D2A8;
 v21 = sub_802FD88(7, (int)&unk_805D2A8, 2, 0, 0);
 v58[0] = v49 + (v51 >> 1) - (v21 >> 1);
 sub_8004F70(v54, v58, v50, v53[0], 0);
 v57 = 0;
 v56 = 0;
 v53[0] = 7;
 v49 = 37;
 v50 = 9;
 v51 = 60;
 v52 = 12;
 v55 = 11;
 v54 = (unsigned __int8 *)&unk_805D6AC;
 sub_803A5D4(&v49, v53, 0);
 v57 = 0;
 v56 = 0;
 v53[0] = 3;
 v49 = 98;
 v50 = 9;
 v51 = 4;
 v52 = 12;
 v55 = 2;
 v54 = (unsigned __int8 *)&unk_805D2AC;
 sub_803A5D4(&v49, v53, 0);
 sub_802EEAC((unsigned __int8)v59, 0x15u, 6);
 sub_802EEAC(BYTE1(v59), 0x15u, 6);
 sub_802EEAC(BYTE2(v59), 0x15u, 6);
 sub_802EEAC(HIBYTE(v59), 0x15u, 6);
 v57 = 0;
 v56 = 0;
 v53[0] = 3;
 v50 = 9;
 v51 = 8;
 v52 = 12;
 v55 = 1;
 v24 = 0;
 v25 = &dword_20001044;
 v26 = &v59;
 do
 {
  if ( (unsigned int)(unsigned __int8)byte_20001293 - 1 < 4 && (unsigned __int8)byte_20001293 - 1 == v24 )
  {
   v49 = *((_BYTE *)&v60[-2] + (unsigned __int8)byte_20001293 - 1) - 1;
   v50 = 9;
   v51 = 8;
   v52 = 11;
   sub_803A48C(&v49, 37, v22, v23);
  }
  else if ( *((_BYTE *)v25 + 592) )
  {
   v49 = *(_BYTE *)v26 - 1;
   v54 = (unsigned __int8 *)(v25 + 148);
   sub_803A5D4(&v49, v53, 0);
  }
  ++v24;
  v26 = (int *)((char *)v26 + 1);
  v25 = (_DWORD *)((char *)v25 + 1);
 }
 while ( v24 < 4 );
 v57 = 0;
 v56 = 1;
 v53[0] = 3;
 v27 = (unsigned __int8 *)v60;
 v28 = (char *)v61;
 v29 = (unsigned __int8 **)v62;
 v30 = 3;
 do
 {
  v32 = *v27;
  v31 = v27 + 1;
  v49 = v32;
  v34 = *v28;
  v33 = v28 + 1;
  v50 = v34;
  v51 = 45;
  v52 = 12;
  v55 = 1;
  v36 = *v29;
  v35 = v29 + 1;
  v54 = v36;
  sub_803A5D4(&v49, v53, 0);
  LOBYTE(v36) = *v31++;
  v49 = (unsigned __int8)v36;
  LOBYTE(v36) = *v33++;
  v50 = (char)v36;
  v51 = 45;
  v52 = 12;
  v55 = 1;
  v37 = *v35++;
  v54 = v37;
  sub_803A5D4(&v49, v53, 0);
  LOBYTE(v37) = *v31;
  v27 = v31 + 1;
  v49 = (unsigned __int8)v37;
  LOBYTE(v37) = *v33;
  v28 = v33 + 1;
  v50 = (char)v37;
  v51 = 45;
  v52 = 12;
  v55 = 1;
  v38 = *v35;
  v29 = v35 + 1;
  v54 = v38;
  sub_803A5D4(&v49, v53, 0);
  --v30;
 }
 while ( v30 );
 v49 = HIBYTE(v60[0]);
 v50 = v59 - 1;
 v51 = 45;
 v52 = 12;
 v55 = 1;
 v54 = (unsigned __int8 *)&unk_805D65C;
 sub_803A5D4(&v49, v53, 0);
 if ( byte_20001298 == 1 )
 {
  v57 = 0;
  v56 = 2;
  v53[0] = 7;
  v49 = -116;
  v50 = 9;
  v51 = 24;
  v52 = 12;
  sub_802FD28((int)&unk_20001299, 4);
  v55 = v41;
  v54 = (unsigned __int8 *)&unk_20001299;
  sub_803A5D4(&v49, v53, 0);
 }
 v49 = -108;
 v50 = 27;
 v51 = 43;
 v52 = 22;
 sub_803A48C(&v49, 42, v39, v40);
 v57 = 0;
 v56 = 1;
 v53[0] = 3;
 v49 = -106;
 v50 = 32;
 v51 = 39;
 v52 = 12;
 v55 = sub_8040F64(byte_805D660, 4u);
 v54 = byte_805D660;
 sub_803A5D4(&v49, v53, 0);
 v49 = -108;
 v50 = 75;
 v51 = 43;
 v52 = 22;
 sub_803A48C(&v49, 42, v42, v43);
 v57 = 0;
 v56 = 1;
 v53[0] = 3;
 v49 = -106;
 v50 = 80;
 v51 = 39;
 v52 = 12;
 v55 = sub_8040F64(byte_805D664, 4u);
 v54 = byte_805D664;
 sub_803A5D4(&v49, v53, 0);
 sub_803C0DE(0x94u, 0x63u, 0x2Bu, 0x16u, (int)&unk_804BDCC, 12, 4);
 result = (unsigned __int8)byte_2000129D;
 switch ( byte_2000129D )
 {
  case 'p':
   sub_802FBE8(0xBu, 8u, 23, 14, 1);
   v45 = 18;
   v46 = 27;
   v47 = 6;
   v48 = 9;
   return (unsigned int)sub_802F002(v48, v47, v46, v45);
  case 'q':
   sub_802FBE8(0xA7u, 8u, 23, 14, 1);
   v45 = 18;
   v46 = 27;
   v47 = 6;
   v48 = 165;
   return (unsigned int)sub_802F002(v48, v47, v46, v45);
  case 'e':
   return sub_802FBE8(8u, 0x1Au, 45, 24, 1);
  case 'f':
   return sub_802FBE8(0x36u, 0x1Au, 45, 24, 1);
  case 'g':
   return sub_802FBE8(0x64u, 0x1Au, 45, 24, 1);
  case 'h':
   return sub_802FBE8(8u, 0x32u, 45, 23, 1);
  case 'i':
   return sub_802FBE8(0x36u, 0x32u, 45, 23, 1);
  case 'j':
   return sub_802FBE8(0x64u, 0x32u, 45, 23, 1);
  case 'k':
   return sub_802FBE8(8u, 0x4Au, 45, 23, 1);
  case 'l':
   return sub_802FBE8(0x36u, 0x4Au, 45, 23, 1);
  case 'm':
   return sub_802FBE8(0x64u, 0x4Au, 45, 23, 1);
 }
 if ( byte_2000129D != 110 )
 {
  switch ( byte_2000129D )
  {
   case 'r':
    sub_802FBE8(0x96u, 0x1Du, 39, 18, 1);
    v45 = 22;
    v46 = 43;
    v47 = 27;
    break;
   case 's':
    sub_802FBE8(0x96u, 0x4Du, 39, 18, 1);
    v45 = 22;
    v46 = 43;
    v47 = 75;
    break;
   case 't':
    sub_802FBE8(0x96u, 0x65u, 39, 18, 1);
    v45 = 22;
    v46 = 43;
    v47 = 99;
    break;
   default:
    return result;
  }
  v48 = 148;
  return (unsigned int)sub_802F002(v48, v47, v46, v45);
 }
 return sub_802FBE8(0x36u, 0x62u, 45, 24, 1);
}

/* @@ 0x0805D6B8 sub_805D6B8 | 2752B | hexrays | callers(0):  | strings: FREQ  :; MODE  :; POWER :; S-MET :; START :; RX POSITION; MY POSITION; LAT: */
unsigned __int8 *__fastcall sub_805D6B8(int a1, int a2, int a3, unsigned int a4)
{
 const char *v4; // r0
 const char *v5; // r0
 const char *v6; // r0
 const char *v7; // r0
 char *v8; // r0
 const char *v9; // r0
 const char *v10; // r0
 const char *v11; // r0
 const char *v12; // r0
 const char *v13; // r0
 unsigned __int8 v14; // r0
 const char *v15; // r0
 unsigned __int8 v16; // r0
 const char *v17; // r0
 const char *v18; // r0
 const char *v19; // r0
 const char *v20; // r0
 const char *v21; // r0
 const char *v22; // r0
 unsigned __int8 *result; // r0
 char v24; // r3
 unsigned int v25; // r1
 unsigned __int8 v26; // [sp+8h] [bp-20h] BYREF
 char v27; // [sp+9h] [bp-1Fh]
 char v28; // [sp+Ah] [bp-1Eh]
 char v29; // [sp+Bh] [bp-1Dh]
 unsigned __int8 v30[4]; // [sp+Ch] [bp-1Ch] BYREF
 char *v31; // [sp+10h] [bp-18h]
 char v32; // [sp+14h] [bp-14h]
 char v33; // [sp+15h] [bp-13h]
 char v34; // [sp+16h] [bp-12h]
 bool v35; // [sp+18h] [bp-10h] BYREF
 unsigned __int8 v36; // [sp+19h] [bp-Fh] BYREF
 unsigned __int8 v37; // [sp+1Ah] [bp-Eh] BYREF
 unsigned __int8 v38; // [sp+1Bh] [bp-Dh] BYREF
 v37 = 0;
 v36 = 0;
 v26 = 6;
 v27 = 3;
 v28 = -66;
 v29 = 122;
 sub_803AC5C(&v26, 2u, 1, a4);
 sub_802F0FA(0xAu, 7u, 113);
 sub_802EEAC(0xAu, 7u, 146);
 sub_802EEAC(0xAu, 0x77u, 146);
 sub_80403BE((unsigned __int8)byte_20001294, (unsigned __int8)byte_20001293);
 sub_80404A6(0, (char *)&v38, &v35);
 v34 = 0;
 if ( !byte_20001295 )
 {
  v30[0] = 7;
  v33 = 2;
  v32 = 7;
  if ( v35 )
   v4 = (const char *)&unk_805E17C;
  else
   v4 = "FREQ  :";
  v31 = (char *)v4;
  v26 = 13;
  v27 = 12;
  v28 = 42;
  v29 = 12;
  sub_803A5D4(&v26, v30, 0);
  v26 = 59;
  v27 = 12;
  v28 = 90;
  v29 = 12;
  v33 = 0;
  v32 = 10;
  v31 = (char *)&unk_20001297;
  sub_803A5D4(&v26, v30, 0);
  v33 = 2;
  v32 = 7;
  if ( v35 )
   v5 = (const char *)&unk_805E18C;
  else
   v5 = "MODE  :";
  v31 = (char *)v5;
  v26 = 13;
  v27 = 28;
  v28 = 42;
  v29 = 12;
  sub_803A5D4(&v26, v30, 0);
  v26 = 59;
  v27 = 28;
  v28 = 90;
  v29 = 12;
  v33 = 0;
  v32 = 9;
  v31 = (char *)&unk_200012A1;
  sub_803A5D4(&v26, v30, 0);
  v33 = 2;
  if ( v35 )
  {
   v32 = 7;
   if ( byte_20001296 )
    v6 = (const char *)&unk_805E19C;
   else
    v6 = (const char *)&unk_805E1A4;
  }
  else
  {
   v32 = 7;
   if ( byte_20001296 )
    v6 = "POWER :";
   else
    v6 = "S-MET :";
  }
  v31 = (char *)v6;
  v26 = 13;
  v27 = 44;
  v28 = 42;
  v29 = 12;
  sub_803A5D4(&v26, v30, 0);
  v26 = 59;
  v27 = 44;
  v28 = 90;
  v29 = 12;
  v33 = 0;
  v32 = 5;
  v31 = (char *)&unk_200012AA;
  sub_803A5D4(&v26, v30, 0);
  v33 = 2;
  v32 = 7;
  if ( v35 )
   v7 = (const char *)&unk_805E1BC;
  else
   v7 = "START :";
  v31 = (char *)v7;
  v26 = 13;
  v27 = 60;
  v28 = 42;
  v29 = 12;
  sub_803A5D4(&v26, v30, 0);
  v26 = 59;
  v27 = 60;
  v28 = 90;
  v29 = 12;
  v33 = 0;
  v32 = 10;
  v31 = (char *)&unk_200012AF;
  sub_803A5D4(&v26, v30, 0);
  v26 = 59;
  v27 = 76;
  v28 = 90;
  v29 = 12;
  v33 = 0;
  v32 = 8;
  v8 = (char *)&unk_200012B9;
  goto LABEL_71;
 }
 if ( byte_20001295 != 2 )
 {
  if ( (unsigned __int8)byte_20001295 < 2u )
  {
   v30[0] = 7;
   v33 = 0;
   if ( v35 )
   {
    if ( byte_20001296 )
    {
     v32 = 10;
     v9 = (const char *)&unk_805E1CC;
    }
    else
    {
     v32 = 8;
     v9 = (const char *)&unk_805E1D8;
    }
   }
   else
   {
    v32 = 11;
    if ( byte_20001296 )
     v9 = "RX POSITION";
    else
     v9 = "MY POSITION";
   }
   v31 = (char *)v9;
   v26 = 13;
   v27 = 12;
   v28 = 48;
   v29 = 12;
   sub_803A5D4(&v26, v30, 0);
   v33 = 2;
   if ( v35 )
   {
    v32 = 5;
    v10 = (const char *)&unk_805E1FC;
   }
   else
   {
    v32 = 4;
    v10 = "LAT:";
   }
   v31 = (char *)v10;
   v26 = 25;
   v27 = 28;
   v28 = 30;
   v29 = 12;
   sub_803A5D4(&v26, v30, 0);
   v26 = 65;
   v27 = 28;
   v28 = 84;
   v29 = 12;
   v33 = 0;
   v32 = 10;
   v31 = (char *)&unk_20001297;
   sub_803A5D4(&v26, v30, 0);
   v33 = 2;
   if ( v35 )
   {
    v32 = 5;
    v11 = (const char *)&unk_805E20C;
   }
   else
   {
    v32 = 4;
    v11 = "LON:";
   }
   v31 = (char *)v11;
   v26 = 25;
   v27 = 44;
   v28 = 30;
   v29 = 12;
   sub_803A5D4(&v26, v30, 0);
   v26 = 59;
   v27 = 44;
   v28 = 90;
   v29 = 12;
   v33 = 0;
   v32 = 11;
   v31 = (char *)&unk_200012A1;
   sub_803A5D4(&v26, v30, 0);
   v26 = 25;
   v27 = 60;
   v28 = 30;
   v29 = 12;
   v33 = 2;
   v32 = 3;
   v31 = (char *)&loc_805DBC8;
   sub_803A5D4(&v26, v30, 0);
   v26 = 59;
   v27 = 60;
   v28 = 90;
   v29 = 12;
   v33 = 0;
   v32 = 6;
   v31 = (char *)&unk_200012AC;
   sub_803A5D4(&v26, v30, 0);
   v33 = 2;
   if ( v35 )
   {
    v32 = 5;
    v12 = (const char *)&unk_805E21C;
   }
   else
   {
    v32 = 4;
    v12 = "ALT:";
   }
   v31 = (char *)v12;
   v26 = 25;
   v27 = 76;
   v28 = 30;
   v29 = 12;
   sub_803A5D4(&v26, v30, 0);
   v26 = 59;
   v27 = 76;
   v28 = 90;
   v29 = 12;
   v33 = 0;
   v32 = 8;
   v8 = (char *)&unk_200012B2;
  }
  else if ( byte_20001295 == 3 )
  {
   v30[0] = 7;
   v33 = 2;
   v32 = 5;
   if ( v35 )
    v17 = (const char *)&unk_805E244;
   else
    v17 = "NAME:";
   v31 = (char *)v17;
   v26 = 13;
   v27 = 12;
   v28 = 30;
   v29 = 12;
   sub_803A5D4(&v26, v30, 0);
   v26 = 47;
   v27 = 12;
   v28 = 102;
   v29 = 12;
   v33 = 0;
   v32 = 19;
   v31 = &byte_20001296;
   sub_803E4F4(12, 0, v30, 0x66u, &v37, (char *)&v36);
   sub_803A65E(&v26, v30, 0, v37, v36);
   v33 = 2;
   v32 = 5;
   if ( v35 )
    v18 = (const char *)&unk_805E254;
   else
    v18 = "SIZE:";
   v31 = (char *)v18;
   v26 = 13;
   v27 = 28;
   v28 = 30;
   v29 = 12;
   sub_803A5D4(&v26, v30, 0);
   v26 = 47;
   v27 = 28;
   v28 = 102;
   v29 = 12;
   v33 = 0;
   v32 = 6;
   v31 = (char *)&unk_200012A9;
   sub_803A5D4(&v26, v30, 0);
   v33 = 2;
   v32 = 5;
   if ( v35 )
    v19 = (const char *)&unk_805E264;
   else
    v19 = "DATE:";
   v31 = (char *)v19;
   v26 = 13;
   v27 = 44;
   v28 = 30;
   v29 = 12;
   sub_803A5D4(&v26, v30, 0);
   v26 = 47;
   v27 = 44;
   v28 = 102;
   v29 = 12;
   v33 = 0;
   v32 = 10;
   v31 = (char *)&unk_200012AF;
   sub_803A5D4(&v26, v30, 0);
   v26 = 47;
   v27 = 60;
   v28 = 48;
   v29 = 12;
   v33 = 0;
   v32 = 8;
   v8 = (char *)&unk_200012B9;
  }
  else
  {
   v30[0] = 7;
   v33 = 2;
   v32 = 5;
   if ( v35 )
    v20 = (const char *)&unk_805E244;
   else
    v20 = "NAME:";
   v31 = (char *)v20;
   v26 = 13;
   v27 = 12;
   v28 = 30;
   v29 = 12;
   sub_803A5D4(&v26, v30, 0);
   v26 = 47;
   v27 = 12;
   v28 = 102;
   v29 = 12;
   v33 = 0;
   v32 = 19;
   v31 = &byte_20001296;
   sub_803E4F4(12, 0, v30, 0x66u, &v37, (char *)&v36);
   sub_803A65E(&v26, v30, 0, v37, v36);
   v33 = 2;
   v32 = 5;
   if ( v35 )
    v21 = (const char *)&unk_805E274;
   else
    v21 = "FILE:";
   v31 = (char *)v21;
   v26 = 13;
   v27 = 28;
   v28 = 30;
   v29 = 12;
   sub_803A5D4(&v26, v30, 0);
   v26 = 47;
   v27 = 28;
   v28 = 102;
   v29 = 12;
   v33 = 0;
   v32 = 12;
   v31 = (char *)&unk_200012A9;
   sub_803A5D4(&v26, v30, 0);
   v33 = 2;
   v32 = 5;
   if ( v35 )
    v22 = (const char *)&unk_805E264;
   else
    v22 = "DATE:";
   v31 = (char *)v22;
   v26 = 13;
   v27 = 44;
   v28 = 30;
   v29 = 12;
   sub_803A5D4(&v26, v30, 0);
   v26 = 47;
   v27 = 44;
   v28 = 102;
   v29 = 12;
   v33 = 0;
   v32 = 10;
   v31 = (char *)&unk_200012B5;
   sub_803A5D4(&v26, v30, 0);
   v26 = 47;
   v27 = 60;
   v28 = 48;
   v29 = 12;
   v33 = 0;
   v32 = 8;
   v8 = &byte_200012BF;
  }
LABEL_71:
  v31 = v8;
  sub_803A5D4(&v26, v30, 0);
  goto LABEL_72;
 }
 v30[0] = 7;
 v33 = 0;
 if ( byte_20001296 )
 {
  v32 = 3;
  v13 = (const char *)&loc_805DBCC;
 }
 else
 {
  v32 = 7;
  v13 = "CALLER:";
 }
 v31 = (char *)v13;
 v26 = 13;
 v27 = 12;
 v28 = 42;
 v29 = 12;
 sub_803A5D4(&v26, v30, 0);
 v26 = 25;
 v27 = 28;
 v28 = 88;
 v29 = 12;
 v30[0] = 3;
 v33 = 0;
 v32 = 13;
 v31 = (char *)&unk_200012AA;
 sub_803A5D4(&v26, v30, 0);
 v14 = v38;
 if ( v38 != 3 )
  v14 = 7;
 v30[0] = v14;
 v26 = 25;
 v27 = 44;
 v28 = 126;
 v29 = 12;
 v33 = 0;
 v32 = 18;
 v31 = &byte_20001298;
 sub_803E4F4(12, 0, v30, 0x7Eu, &v37, (char *)&v36);
 sub_803A65E(&v26, v30, 0, v37, v36);
 v30[0] = 7;
 v33 = 0;
 if ( byte_20001296 )
 {
  v32 = 5;
  v15 = "FROM:";
 }
 else
 {
  v32 = 6;
  v15 = "RXRPT:";
 }
 v31 = (char *)v15;
 v26 = 13;
 v27 = 60;
 v28 = 36;
 v29 = 12;
 sub_803A5D4(&v26, v30, 0);
 v26 = 25;
 v27 = 76;
 v28 = 88;
 v29 = 12;
 v30[0] = 3;
 v33 = 0;
 v32 = 13;
 v31 = (char *)&unk_200012CA;
 sub_803A5D4(&v26, v30, 0);
 v16 = v38;
 if ( v38 != 3 )
  v16 = 7;
 v30[0] = v16;
 v26 = 25;
 v27 = 92;
 v28 = 126;
 v29 = 12;
 v33 = 0;
 v32 = 18;
 v31 = (char *)&unk_200012B8;
 sub_803E4F4(13, 0, v30, 0x7Eu, &v37, (char *)&v36);
 sub_803A65E(&v26, v30, 0, v37, v36);
LABEL_72:
 result = (unsigned __int8 *)(unsigned __int8)byte_200012D7;
 switch ( byte_200012D7 )
 {
  case 'f':
   sub_802FBE8(0xA4u, 9u, 25, 35, 1);
   v24 = 39;
   v25 = 7;
   break;
  case 'g':
   sub_802FBE8(0xA4u, 0x35u, 25, 35, 1);
   v24 = 39;
   v25 = 51;
   break;
  case 'h':
   sub_802FBE8(0xA4u, 0x63u, 25, 19, 1);
   v24 = 23;
   v25 = 97;
   break;
  default:
   return result;
 }
 return sub_802F002(0xA2u, v25, 29, v24);
}

/* @@ 0x0805E284 sub_805E284 | 182B | hexrays | callers(4): sub_804054E, sub_805E33A, sub_805E4BA, sub_805F8B0 */
unsigned int sub_805E284()
{
 int v0; // r7
 unsigned int v1; // r3
 unsigned __int8 v2; // r0
 int v3; // r4
 char v4; // r5
 int v5; // r6
 char *v6; // r7
 unsigned int result; // r0
 unsigned __int8 v8; // [sp+0h] [bp-28h] BYREF
 char v9; // [sp+1h] [bp-27h]
 char v10; // [sp+2h] [bp-26h]
 char v11; // [sp+3h] [bp-25h]
 bool v12; // [sp+4h] [bp-24h] BYREF
 unsigned __int8 v13[4]; // [sp+8h] [bp-20h] BYREF
 int v14; // [sp+Ch] [bp-1Ch]
 unsigned __int8 v15; // [sp+10h] [bp-18h]
 char v16; // [sp+11h] [bp-17h]
 char v17; // [sp+12h] [bp-16h]
 v0 = sub_802EFF2(0, 0x55u, (unsigned __int8)byte_20001361);
 v17 = 0;
 v16 = 0;
 sub_80404A6(0, 0, &v12);
 if ( v12 )
  v2 = 7;
 else
  v2 = 3;
 v13[0] = v2;
 v8 = 6;
 v9 = 19;
 v10 = -66;
 v11 = 91;
 sub_803AC5C(&v8, 2u, 0, v1);
 v3 = 0;
 v4 = 25;
 v5 = 4;
 v6 = (char *)&unk_805E5E0 + 56 * v0;
 do
 {
  v8 = 12;
  v9 = v4;
  v10 = -82;
  v15 = (unsigned __int8)sub_803071C(*(unsigned __int8 **)&v6[28 * v12 + v3]);
  v14 = *(_DWORD *)&v6[28 * v12 + v3];
  result = sub_803A5D4(&v8, v13, 0);
  v4 += 14;
  v3 += 4;
  --v5;
 }
 while ( v5 );
 return result;
}

/* @@ 0x0805E33A sub_805E33A | 384B | hexrays | callers(2): sub_804054E, sub_805E4BA */
unsigned __int8 *sub_805E33A()
{
 int v0; // r5
 unsigned __int8 v1; // r0
 char *v2; // r5
 int v3; // r1
 bool v5; // [sp+8h] [bp-20h] BYREF
 unsigned __int8 v6[4]; // [sp+Ch] [bp-1Ch] BYREF
 unsigned __int8 v7[4]; // [sp+10h] [bp-18h] BYREF
 int v8; // [sp+14h] [bp-14h]
 unsigned __int8 v9; // [sp+18h] [bp-10h]
 char v10; // [sp+19h] [bp-Fh]
 char v11; // [sp+1Ah] [bp-Eh]
 v0 = sub_802EFF2(0, 0x55u, (unsigned __int8)byte_20001361);
 sub_805E284();
 v11 = 0;
 v10 = 1;
 sub_80404A6(0, 0, &v5);
 if ( v5 )
  v1 = 7;
 else
  v1 = 3;
 v7[0] = v1;
 v2 = (char *)&unk_805E5E0 + 56 * v0;
 v9 = (unsigned __int8)sub_803071C(*(unsigned __int8 **)&v2[28 * v5 + 20]);
 v8 = *(_DWORD *)&v2[28 * v5 + 20];
 if ( (unsigned __int8)byte_20001362 == 152 )
  v3 = 41;
 else
  v3 = 42;
 qmemcpy(v6, "{RD", 3);
 v6[3] = 23;
 return sub_803AA9A(v6, v3, v7, 0, 0, 0);
}

/* @@ 0x0805E3B8 sub_805E3B8 | 258B | ghidra | callers(0):  */
void sub_805E3B8(void)
{
 uint uVar1;
 int iVar2;
 uint uVar3;
 byte local_20 [4];
 byte local_1c [8];
 undefined4 local_14;
 undefined1 local_10;
 undefined1 local_f;
 undefined1 local_e;
 uVar1 = sub_802EFF2(0,0x55,(uint)DAT_20001361);
 sub_805E284();
 local_e = 0;
 local_f = 1;
 sub_80404A6((undefined1 *)0x0,(undefined1 *)0x0,local_20);
 if (local_20[0] == 1) {
  local_1c[4] = 7;
 }
 else {
  local_1c[4] = 3;
 }
 iVar2 = sub_803071C(*(uint **)(&UNK_0805e5e0 + (uint)local_20[0] * 0x1c + uVar1 * 0x38 + 0x10));
 local_10 = (undefined1)iVar2;
 local_14 = *(undefined4 *)(&UNK_0805e5e0 + (uint)local_20[0] * 0x1c + uVar1 * 0x38 + 0x10);
 if (DAT_20001362 == -0x69) {
  uVar3 = 0x29;
 }
 else {
  uVar3 = 0x2a;
 }
 local_1c[0] = 0x35;
 local_1c[1] = 0x52;
 local_1c[2] = 0x44;
 local_1c[3] = 0x17;
 sub_803AA9A(local_1c,uVar3,local_1c + 4,(undefined4 *)0x0,'\0','\0');
 iVar2 = sub_803071C(*(uint **)(&UNK_0805e5e0 + (uint)local_20[0] * 0x1c + uVar1 * 0x38 + 0x14));
 local_10 = (undefined1)iVar2;
 local_14 = *(undefined4 *)(&UNK_0805e5e0 + (uint)local_20[0] * 0x1c + uVar1 * 0x38 + 0x14);
 if (DAT_20001362 == -0x68) {
  uVar1 = 0x29;
 }
 else {
  uVar1 = 0x2a;
 }
 local_1c[0] = 0x7b;
 local_1c[1] = 0x52;
 local_1c[2] = 0x44;
 local_1c[3] = 0x17;
 sub_803AA9A(local_1c,uVar1,local_1c + 4,(undefined4 *)0x0,'\0','\0');
 return;
}

/* @@ 0x0805E4BA sub_805E4BA | 288B | ghidra | callers(0):  */
void sub_805E4BA(void)
{
 uint uVar1;
 int iVar2;
 uint uVar3;
 byte local_20 [4];
 byte local_1c [8];
 undefined4 local_14;
 undefined1 local_10;
 undefined1 local_f;
 undefined1 local_e;
 uVar1 = sub_802EFF2(0,0x55,(uint)DAT_20001361);
 sub_805E284();
 local_e = 0;
 local_f = 1;
 sub_80404A6(local_1c + 4,(undefined1 *)0x0,local_20);
 iVar2 = sub_803071C(*(uint **)(&UNK_0805e5e0 + (uint)local_20[0] * 0x1c + uVar1 * 0x38 + 0x10));
 local_10 = (undefined1)iVar2;
 local_14 = *(undefined4 *)(&UNK_0805e5e0 + (uint)local_20[0] * 0x1c + uVar1 * 0x38 + 0x10);
 if (DAT_20001362 == -0x69) {
  uVar3 = 0x29;
 }
 else {
  uVar3 = 0x2a;
 }
 local_1c[0] = 10;
 local_1c[1] = 0x52;
 local_1c[2] = 0x36;
 local_1c[3] = 0x17;
 sub_803AA9A(local_1c,uVar3,local_1c + 4,(undefined4 *)0x0,'\0','\0');
 iVar2 = sub_803071C(*(uint **)(&UNK_0805e5e0 + (uint)local_20[0] * 0x1c + uVar1 * 0x38 + 0x14));
 local_10 = (undefined1)iVar2;
 local_14 = *(undefined4 *)(&UNK_0805e5e0 + (uint)local_20[0] * 0x1c + uVar1 * 0x38 + 0x14);
 if (DAT_20001362 == -0x68) {
  uVar3 = 0x29;
 }
 else {
  uVar3 = 0x2a;
 }
 local_1c[0] = 0x42;
 local_1c[1] = 0x52;
 local_1c[2] = 0x36;
 local_1c[3] = 0x17;
 sub_803AA9A(local_1c,uVar3,local_1c + 4,(undefined4 *)0x0,'\0','\0');
 iVar2 = sub_803071C(*(uint **)(&UNK_0805e5e0 + (uint)local_20[0] * 0x1c + uVar1 * 0x38 + 0x18));
 local_10 = (undefined1)iVar2;
 local_14 = *(undefined4 *)(&UNK_0805e5e0 + (uint)local_20[0] * 0x1c + uVar1 * 0x38 + 0x18);
 if (DAT_20001362 == -0x67) {
  uVar1 = 0x29;
 }
 else {
  uVar1 = 0x2a;
 }
 local_1c[0] = 0x7b;
 local_1c[1] = 0x52;
 local_1c[2] = 0x44;
 local_1c[3] = 0x17;
 sub_803AA9A(local_1c,uVar1,local_1c + 4,(undefined4 *)0x0,'\0','\0');
 return;
}

/* @@ 0x0805F8B0 sub_805F8B0 | 50B | hexrays | callers(1): sub_804054E */
int sub_805F8B0()
{
 int v1; // [sp+0h] [bp-8h] BYREF
 sub_805E284();
 v1 = 127425048;
 sub_803A7F6((unsigned __int8 *)&v1, 0, (unsigned __int8)byte_20001363);
 return v1;
}

/* @@ 0x0805F8E2 sub_805F8E2 | 356B | hexrays | callers(0):  | strings: Function is active. */
unsigned int sub_805F8E2()
{
 int v0; // r4
 int v1; // r5
 int v2; // r6
 int v3; // r7
 int v4; // r8
 unsigned int v5; // r3
 unsigned __int8 v6; // r0
 char v7; // r0
 const char *v8; // r0
 char v9; // r4
 _BYTE *v10; // r5
 unsigned __int8 **v11; // r6
 int v12; // r7
 unsigned int result; // r0
 unsigned __int8 *v14; // r0
 unsigned __int8 v15; // [sp+0h] [bp-68h] BYREF
 char v16; // [sp+1h] [bp-67h]
 char v17; // [sp+2h] [bp-66h]
 char v18; // [sp+3h] [bp-65h]
 char v19; // [sp+4h] [bp-64h] BYREF
 bool v20; // [sp+5h] [bp-63h] BYREF
 char v21[4]; // [sp+8h] [bp-60h] BYREF
 void *v22; // [sp+Ch] [bp-5Ch]
 unsigned __int8 v23; // [sp+10h] [bp-58h]
 char v24; // [sp+11h] [bp-57h]
 char v25; // [sp+12h] [bp-56h]
 _BYTE v26[8]; // [sp+14h] [bp-54h] BYREF
 _BYTE v27[76]; // [sp+1Ch] [bp-4Ch] BYREF
 v26[0] = (unsigned __int8)byte_20001363 >> 7;
 v0 = ((unsigned __int8)byte_20001363 >> 6) & 1;
 v26[1] = (byte_20001363 & 0x40) != 0;
 v1 = ((unsigned __int8)byte_20001363 >> 5) & 1;
 v26[2] = (byte_20001363 & 0x20) != 0;
 v2 = ((unsigned __int8)byte_20001363 >> 4) & 1;
 v26[3] = (byte_20001363 & 0x10) != 0;
 v3 = ((unsigned __int8)byte_20001363 >> 3) & 1;
 v26[4] = (byte_20001363 & 8) != 0;
 v4 = ((unsigned __int8)byte_20001363 >> 2) & 1;
 v26[5] = (byte_20001363 & 4) != 0;
 ((void (__fastcall *)(_BYTE *, void *, int))loc_80306A8)(v27, &unk_805FA48, 48);
 sub_80404A6(&v19, 0, &v20);
 v21[0] = v19;
 v25 = 0;
 v24 = 0;
 v6 = v26[0] != 0;
 if ( v0 )
  ++v6;
 if ( v1 )
  ++v6;
 if ( v2 )
  ++v6;
 if ( v3 )
  ++v6;
 if ( v4 )
  ++v6;
 v15 = 6;
 v16 = 19;
 v17 = -66;
 if ( v6 >= 6u )
  v7 = 105;
 else
  v7 = 91;
 v18 = v7;
 sub_803AC5C(&v15, 2u, 0, v5);
 v15 = 12;
 v16 = 23;
 v17 = -82;
 v18 = 12;
 if ( v21[0] == 3 )
 {
  v23 = 19;
  v8 = "Function is active.";
 }
 else
 {
  v23 = 18;
  v8 = (const char *)&unk_805FA8C;
 }
 v22 = (void *)v8;
 sub_803A5D4(&v15, (unsigned __int8 *)v21, 0);
 v9 = 0;
 v10 = v26;
 v11 = (unsigned __int8 **)v27;
 v12 = 6;
 do
 {
  result = (unsigned __int8)*v10;
  if ( *v10 )
  {
   v15 = 24;
   v16 = 14 * v9 + 37;
   v17 = -94;
   if ( v21[0] == 3 )
   {
    v23 = (unsigned __int8)sub_803071C(*v11);
    v14 = *v11;
   }
   else
   {
    v23 = (unsigned __int8)sub_803071C(v11[1]);
    v14 = v11[1];
   }
   v22 = v14;
   result = sub_803A5D4(&v15, (unsigned __int8 *)v21, 0);
   ++v9;
  }
  v11 += 2;
  ++v10;
  --v12;
 }
 while ( v12 );
 return result;
}

/* @@ 0x0805FAA0 sub_805FAA0 | 946B | hexrays | callers(0):  */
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

/* @@ 0x0805FE70 sub_805FE70 | 684B | hexrays | callers(1): sub_8066B96 */
int __fastcall sub_805FE70(int a1, int a2, int a3, int a4)
{
 bool v8; // zf
 char *v9; // r0
 _DWORD v11[6]; // [sp+0h] [bp-18h] BYREF
 v11[0] = a4;
 sub_8030648(v11, 3u);
 if ( a1 )
 {
  BYTE1(v11[0]) = -1;
  if ( byte_20001360 )
  {
   LOBYTE(v11[0]) = byte_20001360;
   v8 = byte_20001360 == 2;
   if ( byte_20001360 != 2 )
    v8 = byte_20001360 == 3;
   if ( v8 )
   {
    sub_8060CD6(a2, a3, v11);
   }
   else if ( byte_20001360 == 4 )
   {
    sub_8060D08(a2, a3, v11);
   }
   else
   {
    if ( byte_20001360 != 7 )
     goto LABEL_55;
    sub_8060D1E(a2, a3, v11);
   }
  }
  else if ( byte_2000128E )
  {
   LOBYTE(v11[0]) = byte_2000128E;
   switch ( byte_2000128E )
   {
    case 1:
     sub_8060C4C(a2, a3, v11);
     break;
    case 0:
LABEL_55:
     LOBYTE(v11[0]) = -1;
     break;
    case 3:
     sub_8060C62(a2, a3, v11);
     break;
    default:
     if ( (unsigned __int8)byte_2000128E >= 3u )
     {
      if ( byte_2000128E == 5 )
      {
       sub_8060CC0(a2, a3, v11);
      }
      else
      {
       if ( (unsigned __int8)byte_2000128E >= 5u )
        goto LABEL_55;
       sub_8060C8E(a2, a3, v11);
      }
     }
     else
     {
      sub_8060C78(a2, a3, v11);
     }
     break;
   }
  }
  else
  {
   v9 = sub_8040724();
   LOBYTE(v11[0]) = *v9;
   switch ( *v9 )
   {
    case 1:
     sub_806011C(a2, a3, v9, v11);
     break;
    case 2:
     sub_8060180(a2, a3, v9, v11);
     break;
    case 3:
     sub_80601D4(a2, a3, v9, v11);
     break;
    case 4:
     sub_80601EE(a2, a3, v9, v11);
     break;
    case 5:
    case 6:
     sub_8060208(a2, a3, v9, v11);
     break;
    case 7:
     sub_806025C(a2, a3, v9, v11);
     break;
    case 8:
     sub_8060370(a2, a3, v9, v11);
     break;
    case 9:
     sub_8060356(a2, a3, v9, v11);
     break;
    case 10:
     sub_8060276(a2, a3, v9, v11);
     break;
    case 11:
     sub_8060290(a2, a3, v9, v11);
     break;
    case 12:
     sub_80602AA(a2, a3, v9, v11);
     break;
    case 13:
     sub_80602C4(a2, a3, v9, v11);
     break;
    case 14:
     sub_806038A(a2, a3, v9, v11);
     break;
    case 15:
     sub_80602DE(a2, a3, v9, v11);
     break;
    case 16:
     sub_80602F8(a2, a3, v9, v11);
     break;
    case 17:
     sub_806033C(a2, a3, v9, v11);
     break;
    case 18:
     sub_80603D8(a2, a3, v9, v11);
     break;
    case 19:
     sub_80605D8(a2, a3, v9, v11);
     break;
    case 20:
     sub_80605F2(a2, a3, v9, v11);
     break;
    case 21:
     sub_80603A4(a2, a3, v9, v11);
     break;
    case 22:
     sub_80603BE(a2, a3, v9, v11);
     break;
    case 23:
     sub_806060C(a2, a3, v9, v11);
     break;
    case 24:
     sub_8060630(a2, a3, v9, v11);
     break;
    case 25:
     sub_806067E(a2, a3, v9, v11);
     break;
    case 26:
     sub_8060698(a2, a3, v9, v11);
     break;
    case 27:
     sub_8060664(a2, a3, v9, v11);
     break;
    case 28:
     sub_806064A(a2, a3, v9, v11);
     break;
    case 31:
     sub_80606DC(a2, a3, v9, v11);
     break;
    case 32:
     sub_80606F6(a2, a3, v9, v11);
     break;
    default:
     goto LABEL_55;
   }
  }
 }
 *(_WORD *)a4 = v11[0];
 *(_BYTE *)(a4 + 2) = BYTE2(v11[0]);
 return v11[0];
}

/* @@ 0x0806011C sub_806011C | 100B | ghidra | callers(1): sub_805FE70 */
int sub_806011C(int param_1,uint param_2,int param_3,int param_4)
{
 char cVar1;
 int extraout_r0;
 int iVar2;
 undefined4 *puVar3;
 uint uVar4;
 bool bVar5;
 undefined8 uVar6;
 if (*(char *)(param_3 + 2) == '\x01') {
  if (DAT_200010dc != '\n') goto LAB_0806014c;
  uVar4 = param_1 + 0x67U & 0xff;
  bVar5 = uVar4 < 0x2f;
  if (bVar5) {
   uVar4 = param_2 - 0x39;
  }
  if (bVar5 && uVar4 < 0x19) {
LAB_0806015e:
   uVar4 = 0x58;
  }
  else {
   uVar4 = 0x44;
  }
 }
 else if (*(char *)(param_3 + 2) == '\x02') {
LAB_0806014c:
  uVar4 = 0x30;
 }
 else {
  if (DAT_200010dc == '\0') {
   cVar1 = DAT_200010f6;
  }
  else {
   if (DAT_200010dc != '\x03') goto LAB_0806015e;
   cVar1 = DAT_20001100;
  }
  if (cVar1 == '\0') {
   uVar4 = 0x62;
  }
  else {
   uVar4 = 0x5a;
  }
 }
 if (uVar4 <= param_2) {
  sub_8060814(param_1,param_2,param_3,(undefined1 *)param_4);
  return extraout_r0;
 }
 uVar6 = sub_8060D34(param_1,param_2,(undefined4 *)&DAT_08060d94,5);
 iVar2 = (int)uVar6;
 if (iVar2 == 0xff) {
  if (DAT_200010a4 == '\0') {
   if (((int)((uint)DAT_2000107e << 0x1f) < 0) || (DAT_200010e1 == '\x02')) {
    puVar3 = (undefined4 *)&DAT_08060dc4;
   }
   else {
    puVar3 = (undefined4 *)&DAT_08060db0;
   }
   uVar6 = sub_8060D34(param_1,param_2,puVar3,4);
   iVar2 = (int)uVar6;
   if (iVar2 != 0xff) goto LAB_0806077e;
  }
  if (DAT_200010dc == '\n') {
   return param_4;
  }
  if (DAT_200010dc == '\0' || DAT_200010dc == '\x03') {
   puVar3 = (undefined4 *)&DAT_08060dd8;
  }
  else {
   puVar3 = (undefined4 *)&DAT_08060de8;
  }
  uVar6 = sub_8060D34(param_1,param_2,puVar3,3);
  iVar2 = (int)uVar6;
 }
LAB_0806077e:
 if (iVar2 != 0xff) {
  *(char *)(param_4 + 1) = (char)iVar2;
 }
 return param_4;
}

/* @@ 0x08060180 sub_8060180 | 84B | hexrays | callers(2): sub_805FE70, sub_806011C */
int __fastcall sub_8060180(int a1, unsigned int a2, int a3)
{
 int v3; // r4
 unsigned int v4; // r4
 int v5; // r4
 v3 = *(unsigned __int8 *)(a3 + 2);
 if ( v3 == 1 )
 {
  if ( byte_200010DC == 10 )
  {
   v4 = 68;
   goto LABEL_15;
  }
  goto LABEL_6;
 }
 if ( v3 == 2 )
 {
LABEL_6:
  v4 = 48;
  goto LABEL_15;
 }
 if ( !byte_200010DC )
 {
  v5 = (unsigned __int8)byte_200010F6;
  goto LABEL_12;
 }
 if ( byte_200010DC == 3 )
 {
  v5 = HIBYTE(word_200010FF);
LABEL_12:
  if ( v5 )
   v4 = 90;
  else
   v4 = 98;
  goto LABEL_15;
 }
 v4 = 88;
LABEL_15:
 if ( a2 >= v4 )
  return sub_8060814();
 else
  return sub_8060786();
}

/* @@ 0x080601D4 sub_80601D4 | 26B | hexrays | callers(1): sub_805FE70 */
int __fastcall sub_80601D4(int a1, int a2, int a3, _BYTE *a4)
{
 int result; // r0
 *a4 = 3;
 result = sub_8060D34(a1, a2, &unk_80667D8, 17);
 if ( result != 255 )
  a4[1] = result;
 return result;
}

/* @@ 0x080601EE sub_80601EE | 26B | hexrays | callers(1): sub_805FE70 */
int __fastcall sub_80601EE(int a1, int a2, int a3, _BYTE *a4)
{
 int result; // r0
 *a4 = 4;
 result = sub_8060D34(a1, a2, &unk_8066830, 16);
 if ( result != 255 )
  a4[1] = result;
 return result;
}

/* @@ 0x08060208 sub_8060208 | 84B | hexrays | callers(1): sub_805FE70 */
int __fastcall sub_8060208(int a1, int a2, _BYTE *a3, _BYTE *a4)
{
 int v7; // r3
 void *v8; // r2
 int result; // r0
 *a4 = *a3;
 if ( byte_20001072 )
 {
  if ( byte_20001073 )
  {
   v7 = 9;
   v8 = &unk_8066880;
  }
  else
  {
   v7 = 5;
   v8 = &unk_80668B0;
  }
 }
 else
 {
  v7 = 2;
  v8 = &unk_80668CC;
 }
 result = sub_8060D34(a1, a2, v8, v7);
 if ( result == 255 )
  result = sub_8060D34(a1, a2, &unk_80668D8, 4);
 if ( result != 255 )
  a4[1] = result;
 return result;
}

/* @@ 0x0806025C sub_806025C | 26B | hexrays | callers(1): sub_805FE70 */
int __fastcall sub_806025C(int a1, int a2, int a3, _BYTE *a4)
{
 int result; // r0
 *a4 = 7;
 result = sub_8060D34(a1, a2, 134614652, 8);
 if ( result != 255 )
  a4[1] = result;
 return result;
}

/* @@ 0x08060276 sub_8060276 | 26B | hexrays | callers(1): sub_805FE70 */
int __fastcall sub_8060276(int a1, int a2, int a3, _BYTE *a4)
{
 int result; // r0
 *a4 = 10;
 result = sub_8060D34(a1, a2, &unk_80668EC, 5);
 if ( result != 255 )
  a4[1] = result;
 return result;
}

/* @@ 0x08060290 sub_8060290 | 26B | hexrays | callers(1): sub_805FE70 */
int __fastcall sub_8060290(int a1, int a2, int a3, _BYTE *a4)
{
 int result; // r0
 *a4 = 11;
 result = sub_8060D34(a1, a2, &unk_8066908, 9);
 if ( result != 255 )
  a4[1] = result;
 return result;
}

/* @@ 0x080602AA sub_80602AA | 26B | hexrays | callers(1): sub_805FE70 */
int __fastcall sub_80602AA(int a1, int a2, int a3, _BYTE *a4)
{
 int result; // r0
 *a4 = 12;
 result = sub_8060D34(a1, a2, &unk_8066938, 12);
 if ( result != 255 )
  a4[1] = result;
 return result;
}

/* @@ 0x080602C4 sub_80602C4 | 26B | hexrays | callers(1): sub_805FE70 */
int __fastcall sub_80602C4(int a1, int a2, int a3, _BYTE *a4)
{
 int result; // r0
 *a4 = 13;
 result = sub_8060D34(a1, a2, &unk_8066974, 5);
 if ( result != 255 )
  a4[1] = result;
 return result;
}

/* @@ 0x080602DE sub_80602DE | 26B | hexrays | callers(1): sub_805FE70 */
int __fastcall sub_80602DE(int a1, int a2, int a3, _BYTE *a4)
{
 int result; // r0
 *a4 = 15;
 result = sub_8060D34(a1, a2, &unk_8066990, 8);
 if ( result != 255 )
  a4[1] = result;
 return result;
}

/* @@ 0x080602F8 sub_80602F8 | 26B | hexrays | callers(1): sub_805FE70 */
int __fastcall sub_80602F8(int a1, int a2, int a3, _BYTE *a4)
{
 int result; // r0
 *a4 = 16;
 result = sub_8060D34(a1, a2, &unk_8060314, 8);
 if ( result != 255 )
  a4[1] = result;
 return result;
}

/* @@ 0x0806033C sub_806033C | 26B | hexrays | callers(1): sub_805FE70 */
int __fastcall sub_806033C(int a1, int a2, int a3, _BYTE *a4)
{
 int result; // r0
 *a4 = 17;
 result = sub_8060D34(a1, a2, &unk_80669B8, 9);
 if ( result != 255 )
  a4[1] = result;
 return result;
}

/* @@ 0x08060356 sub_8060356 | 26B | hexrays | callers(1): sub_805FE70 */
int __fastcall sub_8060356(int a1, int a2, int a3, _BYTE *a4)
{
 int result; // r0
 *a4 = 9;
 result = sub_8060D34(a1, a2, &unk_8060E7C, 8);
 if ( result != 255 )
  a4[1] = result;
 return result;
}

/* @@ 0x08060370 sub_8060370 | 26B | hexrays | callers(1): sub_805FE70 */
int __fastcall sub_8060370(int a1, int a2, int a3, _BYTE *a4)
{
 int result; // r0
 *a4 = 8;
 result = sub_8060D34(a1, a2, &unk_8060E7C, 8);
 if ( result != 255 )
  a4[1] = result;
 return result;
}

/* @@ 0x0806038A sub_806038A | 26B | hexrays | callers(1): sub_805FE70 */
int __fastcall sub_806038A(int a1, int a2, int a3, _BYTE *a4)
{
 int result; // r0
 *a4 = 14;
 result = sub_8060D34(a1, a2, &unk_80669E8, 9);
 if ( result != 255 )
  a4[1] = result;
 return result;
}

/* @@ 0x080603A4 sub_80603A4 | 26B | hexrays | callers(1): sub_805FE70 */
int __fastcall sub_80603A4(int a1, int a2, int a3, _BYTE *a4)
{
 int result; // r0
 *a4 = 21;
 result = sub_8060D34(a1, a2, &unk_8066A18, 5);
 if ( result != 255 )
  a4[1] = result;
 return result;
}

/* @@ 0x080603BE sub_80603BE | 26B | hexrays | callers(1): sub_805FE70 */
int __fastcall sub_80603BE(int a1, int a2, int a3, _BYTE *a4)
{
 int result; // r0
 *a4 = 22;
 result = sub_8060D34(a1, a2, &unk_8066A34, 5);
 if ( result != 255 )
  a4[1] = result;
 return result;
}

/* @@ 0x080603D8 sub_80603D8 | 308B | hexrays | callers(1): sub_805FE70 */
__int64 __fastcall sub_80603D8(signed int a1, int a2, int a3, _BYTE *a4)
{
 int v7; // r7
 int v8; // r0
 int v9; // r5
 int v10; // r3
 void *v11; // r2
 void *v12; // r2
 void *v13; // r2
 int v15; // r1
 char *v16; // r2
 int v17; // r12
 char v18; // r1
 __int64 v19; // [sp+0h] [bp-28h]
 v7 = 34;
 *a4 = 18;
 a4[2] = -1;
 v8 = sub_8060D34(a1, a2, &unk_8066A50, 6);
 LOBYTE(v9) = v8;
 if ( v8 != 255 )
 {
  if ( v8 == 17 )
  {
   v15 = 0;
   if ( byte_20001F72 )
   {
    v16 = &byte_20001C01;
    LODWORD(v19) = (unsigned __int8)(byte_20001C01 - 4);
    while ( 1 )
    {
     v17 = !byte_2000106D || v15 ? (unsigned __int8)*v16 : (unsigned __int8)(byte_20001C01 - 4);
     if ( a1 >= v7 && a1 < v17 + v7
      || v15 == (unsigned __int8)byte_20001F72 - 1 && v7 < a1 && (unsigned int)a1 < 0xA6 )
     {
      break;
     }
     v7 = (unsigned __int8)(v7 + v17);
     ++v15;
     v16 += 2;
     if ( v15 >= (unsigned __int8)byte_20001F72 )
      goto LABEL_33;
    }
    v18 = byte_20001F73 + v15;
    if ( !v17 )
     --v18;
    a4[2] = v18;
   }
LABEL_33:
   if ( sub_8030588((int)&dword_20001044 + (unsigned __int8)byte_20001F73 + 46, (unsigned __int8)byte_20001F72, 21) )
    a4[2] |= 0x80u;
  }
  goto LABEL_15;
 }
 if ( byte_2000106D == 2 )
 {
  v10 = 17;
  v11 = &unk_806050C;
 }
 else
 {
  v10 = 13;
  v11 = &unk_8060564;
 }
 v9 = sub_8060D34(a1, a2, v11, v10);
 if ( v9 == 255 )
 {
  v12 = (byte_20001119 & 0x20) != 0 ? &unk_80605A8 : &unk_80605B4;
  v9 = sub_8060D34(a1, a2, v12, 2);
  if ( v9 == 255 )
  {
   if ( (byte_20001119 & 0x10) != 0 )
    v13 = &unk_80605CC;
   else
    v13 = &unk_80605C0;
   v9 = sub_8060D34(a1, a2, v13, 2);
  }
 }
 if ( v9 != 255 )
LABEL_15:
  a4[1] = v9;
 return v19;
}

