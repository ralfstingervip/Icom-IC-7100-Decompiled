// Function: sub_80592D0 @ 0x080592D0
void sub_80592D0()
{
  int v0; // r5
  int v1; // r2
  int v2; // r3
  int v3; // r2
  int v4; // r3
  int v5; // r0
  int v6; // r2
  int v7; // r3
  int v8; // r2
  int v9; // r3
  int v10; // r6
  unsigned __int8 *v11; // r7
  char *v12; // r10
  unsigned int v13; // r0
  char v14; // r11
  bool v15; // zf
  unsigned __int8 v16; // r0
  void *v17; // r0
  int v18; // r0
  int v19; // r0
  int v20; // r3
  _DWORD *v21; // r6
  int v22; // r7
  unsigned __int8 v23; // r0
  _DWORD *v24; // r6
  int v25; // r7
  unsigned __int8 v26; // r0
  char v27; // r0
  int v28; // r3
  char v29; // r0
  int v30; // r3
  char v31; // r1
  int v32; // r6
  char v33; // r0
  unsigned __int8 v34; // r0
  char v35; // r0
  int v36; // r3
  char v37; // r0
  char v38; // r0
  char v39; // r0
  char v40; // r0
  int v41; // r6
  unsigned int v42; // r5
  int v43; // r2
  int v44; // r3
  unsigned int v45; // r0
  unsigned int v46; // r0
  char v47; // r0
  int v48; // r3
  char v49; // r0
  unsigned __int8 v50; // [sp+4h] [bp-30h] BYREF
  char v51; // [sp+5h] [bp-2Fh]
  unsigned __int8 v52; // [sp+6h] [bp-2Eh]
  char v53; // [sp+7h] [bp-2Dh]
  unsigned __int8 v54[4]; // [sp+8h] [bp-2Ch] BYREF
  void *v55; // [sp+Ch] [bp-28h] BYREF
  unsigned __int8 v56[4]; // [sp+10h] [bp-24h] BYREF
  _DWORD *v57; // [sp+14h] [bp-20h]
  unsigned __int8 v58; // [sp+18h] [bp-1Ch]
  char v59; // [sp+19h] [bp-1Bh]
  unsigned __int8 v60[4]; // [sp+1Ch] [bp-18h] BYREF
  int v61; // [sp+20h] [bp-14h]
  int v62; // [sp+24h] [bp-10h]
  _DWORD v63[3]; // [sp+28h] [bp-Ch] BYREF
  unsigned __int8 v64[4]; // [sp+34h] [bp+0h] BYREF
  unsigned __int8 v65[69]; // [sp+38h] [bp+4h] BYREF
  unsigned __int8 v66[4]; // [sp+7Dh] [bp+49h] BYREF
  unsigned __int8 v67; // [sp+81h] [bp+4Dh] BYREF
  _BYTE v68[74]; // [sp+82h] [bp+4Eh] BYREF

  v63[0] = *(_DWORD *)sub_8059958;
  v63[1] = loc_805995C;
  v63[2] = loc_8059960;
  v54[0] = 0;
  if ( byte_200010E1 )
  {
    v0 = 1;
    v66[0] = 0;
    v66[1] = 35;
    v66[2] = -56;
    v66[3] = 77;
    sub_803A48C(v66, 38, *(int *)sub_8059958, loc_805995C);
    v67 = -116;
    qmemcpy(v68, "#<%", 3);
    sub_803A48C(&v67, 38, v6, v7);
    v67 = -116;
    qmemcpy(v68, "G<)", 3);
    sub_803A48C(&v67, 38, v8, v9);
    v68[67] = 8;
    v5 = 0;
  }
  else
  {
    v0 = 0;
    v64[0] = 0;
    v64[1] = 88;
    v64[2] = -56;
    v64[3] = 24;
    sub_803A48C(v64, 38, *(int *)sub_8059958, loc_805995C);
    v65[0] = -116;
    v65[1] = 88;
    v65[2] = 60;
    v65[3] = 24;
    sub_803A48C(v65, 38, v1, v2);
    v65[68] = 2;
    v5 = 1;
  }
  v62 = v5;
  v10 = 0;
  v61 = 73 * v0;
  v11 = &v64[73 * v0];
  if ( v11[72] )
  {
    do
    {
      v12 = (char *)&dword_20001044 + v10;
      v13 = *((unsigned __int8 *)&dword_20001044 + v10 + 179);
      if ( v13 < 8 )
      {
        v14 = 9 * v10;
        v15 = *((unsigned __int8 *)&dword_20001044 + 22 * v13 + 274) == 255;
        v16 = v64[v61];
        if ( v15 )
        {
          v50 = v16 + 2;
          v51 = v62 + v11[1] + v14 + 2;
          v52 = v11[2];
          v53 = v11[3];
          if ( *((_BYTE *)&dword_20001044 + 22 * (unsigned __int8)v12[179] + 275) == 82 )
            v17 = &unk_804C2B4;
          else
            v17 = &unk_804C2BC;
          v55 = v17;
          sub_803A74A(&v50, (int *)&v55, 0, v4);
          v50 = v64[v61] + 19;
          v51 = v62 + v11[1] + v14 + 3;
          v52 = 120;
          v53 = 7;
          v56[0] = 1;
          v59 = 0;
          v57 = (_DWORD *)((char *)&dword_20001044 + 22 * (unsigned __int8)v12[179] + 276);
          sub_802FD28((int)v57, 20);
          sub_802FD88(v56[0], (int)v57, v18, v52, (int)v54);
          v58 = v54[0];
          v54[0] = 20;
        }
        else
        {
          v50 = v16 + 7;
          v51 = v62 + v11[1] + v14 + 3;
          v52 = -124;
          v53 = 7;
          v56[0] = 1;
          v59 = 0;
          v57 = (_DWORD *)((char *)&dword_20001044 + 22 * (unsigned __int8)v12[179] + 274);
          sub_802FD28((int)v57, 22);
          sub_802FD88(v56[0], (int)v57, v19, v52, (int)v54);
          v58 = v54[0];
          v54[0] = 22;
        }
        if ( byte_200010F6 < 0 && v10 == v11[72] - 1 )
        {
          if ( v58 )
          {
            if ( v58 >= (unsigned int)v54[0] )
              v58 = v54[0] - 1;
            sub_803A5D4(&v50, v56, 0);
          }
          v60[0] = -123;
          v60[1] = 103;
          v60[2] = 103;
          v60[3] = 7;
          v55 = &unk_804C2C4;
          sub_803A74A(v60, (int *)&v55, 0, v20);
        }
        else
        {
          sub_803A5D4(&v50, v56, 0);
        }
      }
      v10 = (unsigned __int8)(v10 + 1);
    }
    while ( v10 < v11[72] );
  }
  if ( !byte_200010E1 )
    goto LABEL_27;
  v50 = -114;
  v51 = 74;
  v52 = 12;
  v53 = 7;
  v56[0] = 1;
  v59 = 0;
  v21 = v63;
  v22 = 4;
  do
  {
    v57 = v21;
    sub_802FD28((int)v21, 3);
    v58 = v23;
    sub_803A5D4(&v50, v56, 0);
    v51 += 9;
    v21 = (_DWORD *)((char *)v21 + 3);
    --v22;
  }
  while ( v22 );
  v50 = -101;
  v51 = 74;
  v52 = 42;
  v24 = &dword_20001044;
  v25 = 4;
  do
  {
    v57 = (_DWORD *)((char *)v24 + 246);
    sub_802FD28((int)v24 + 246, 7);
    v58 = v26;
    sub_803A5D4(&v50, v56, 0);
    v51 += 9;
    v24 = (_DWORD *)((char *)v24 + 7);
    --v25;
  }
  while ( v25 );
  if ( !byte_200010E1 )
  {
LABEL_27:
    if ( (byte_200010F6 & 0x20) == 0 )
      goto LABEL_49;
  }
  if ( (byte_200010F6 & 0x20) != 0 )
  {
    v50 = -115;
    if ( byte_200010E1 )
      v27 = 92;
    else
      v27 = 89;
    v51 = v27;
    v52 = 58;
    v53 = 111 - v27;
    sub_803A48C(&v50, 22, v3, v4);
    v50 += 2;
    if ( byte_200010E1 )
      v29 = v51 + 1;
    else
      v29 = v51 + 3;
    v51 = v29;
    v52 = 54;
    v53 = 18;
    v55 = &unk_804C3D4;
    sub_803A74A(&v50, (int *)&v55, 0, v28);
    if ( (_BYTE)word_200010FF )
    {
      v50 = -109;
      if ( byte_200010E1 )
        v31 = 105;
      else
        v31 = 104;
      v51 = v31;
      v52 = 37;
      v53 = 3;
      LOBYTE(v32) = 0;
LABEL_41:
      ++v50;
      v55 = &unk_804CA40;
      sub_803A74A(&v50, (int *)&v55, 0, v30);
      while ( 1 )
      {
        v32 = (unsigned __int8)(v32 + 1);
        if ( (unsigned __int8)word_200010FF < v32 )
          break;
        if ( v32 < 36 )
          goto LABEL_41;
      }
    }
    v50 = -72;
    if ( byte_200010E1 )
      v33 = 103;
    else
      v33 = 102;
    v51 = v33;
    v52 = 10;
    v53 = 5;
    v56[0] = 0;
    v59 = 2;
    v57 = (_DWORD *)((char *)&word_200010FF + 1);
    sub_802FD28((int)&word_200010FF + 1, 2);
    v58 = v34;
    sub_803A5D4(&v50, v56, 0);
  }
  if ( byte_200010E1 || (byte_200010F6 & 0x20) == 0 )
  {
LABEL_49:
    v50 = -114;
    if ( byte_200010E1 )
      v35 = 37;
    else
      v35 = 90;
    v51 = v35;
    v52 = 5;
    v53 = 29;
    v55 = &unk_804C310;
    sub_803A74A(&v50, (int *)&v55, 0, v4);
    if ( byte_20001102 < 0 )
    {
      v50 = -114;
      if ( byte_200010E1 )
        v37 = 37;
      else
        v37 = 90;
      v51 = v37;
      v52 = 3;
      v53 = 5;
      v55 = &unk_804C320;
      sub_803A74A(&v50, (int *)&v55, 0, v36);
    }
    if ( byte_200010E1 )
      v38 = 37;
    else
      v38 = 90;
    v51 = v38;
    v52 = 2;
    v53 = 5;
    v55 = &unk_804C318;
    if ( (byte_20001102 & 0x40) != 0 )
    {
      v50 = -110;
      sub_803A74A(&v50, (int *)&v55, 0, v36);
    }
    if ( (byte_20001102 & 0x20) != 0 )
    {
      v50 = -107;
      sub_803A74A(&v50, (int *)&v55, 0, v36);
    }
    if ( (byte_20001102 & 0x10) != 0 )
    {
      v50 = -104;
      sub_803A74A(&v50, (int *)&v55, 0, v36);
    }
    if ( byte_200010E1 )
      v39 = 37;
    else
      v39 = 90;
    v51 = v39;
    v52 = 2;
    v53 = 5;
    v55 = &unk_804C318;
    if ( (byte_20001102 & 8) != 0 )
    {
      v50 = -97;
      sub_803A74A(&v50, (int *)&v55, 0, v36);
    }
    if ( (byte_20001102 & 4) != 0 )
    {
      v50 = -94;
      sub_803A74A(&v50, (int *)&v55, 0, v36);
    }
    if ( (byte_20001102 & 2) != 0 )
    {
      v50 = -91;
      sub_803A74A(&v50, (int *)&v55, 0, v36);
    }
    if ( (byte_20001102 & 1) != 0 )
    {
      v50 = -88;
      if ( byte_200010E1 )
        v40 = 37;
      else
        v40 = 90;
      v51 = v40;
      v52 = 3;
      v53 = 5;
      v55 = &unk_804C328;
      sub_803A74A(&v50, (int *)&v55, 0, v36);
    }
    if ( v0 )
      v41 = 27;
    else
      v41 = 14;
    if ( v0 )
      v42 = 43;
    else
      v42 = 96;
    sub_803E606(144, v42, v41);
    if ( byte_20001138 )
    {
      if ( (unsigned __int8)byte_20001138 >= 0x36u )
        v45 = 197;
      else
        v45 = (unsigned __int8)(byte_20001138 - 112);
      sub_802F0FA(v45, v42, v41);
    }
    if ( byte_20001139 )
    {
      if ( (unsigned __int8)byte_20001139 >= 0x36u )
        v46 = 197;
      else
        v46 = (unsigned __int8)(byte_20001139 - 112);
      sub_802F0FA(v46, v42, v41);
    }
    if ( (byte_200010F6 & 0x40) != 0 )
    {
      v50 = -74;
      if ( byte_200010E1 )
        v47 = 36;
      else
        v47 = 89;
      v51 = v47;
      v52 = 16;
      v53 = 9;
      sub_803A48C(&v50, 22, v43, v44);
      v50 = -73;
      if ( byte_200010E1 )
        v49 = 37;
      else
        v49 = 90;
      v51 = v49;
      v52 = 15;
      v53 = 7;
      v55 = &unk_804C2DC;
      sub_803A74A(&v50, (int *)&v55, 0, v48);
    }
  }
  sub_803C10E();
}

