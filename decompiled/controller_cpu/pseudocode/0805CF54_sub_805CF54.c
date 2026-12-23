// Function: sub_805CF54 @ 0x0805CF54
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

