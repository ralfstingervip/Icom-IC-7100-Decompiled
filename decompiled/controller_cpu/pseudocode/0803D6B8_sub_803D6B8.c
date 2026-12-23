// Function: sub_803D6B8 @ 0x0803D6B8
int __fastcall sub_803D6B8(int a1, int a2, int a3, int a4)
{
  int v4; // r3
  void *v5; // r0
  unsigned __int8 v6; // r0
  char v7; // r0
  char *v8; // r0
  char v9; // r0
  unsigned __int8 v10; // r0
  char v11; // r0
  char v12; // r0
  char v13; // r0
  int v14; // r0
  char v15; // r0
  char v16; // r0
  char v17; // r0
  char v18; // r0
  int v19; // r0
  char v20; // r1
  char v21; // r0
  int result; // r0
  int v23; // [sp+8h] [bp-28h] BYREF
  __int16 v24; // [sp+Ch] [bp-24h] BYREF
  unsigned __int8 v25[4]; // [sp+10h] [bp-20h] BYREF
  char *v26; // [sp+14h] [bp-1Ch]
  char v27; // [sp+18h] [bp-18h]
  char v28; // [sp+19h] [bp-17h]
  char v29; // [sp+1Ah] [bp-16h]
  int v30[5]; // [sp+1Ch] [bp-14h] BYREF

  v24 = 0;
  v23 = 5889;
  v30[0] = (int)&unk_804CB38;
  sub_803A74A((unsigned __int8 *)&v23, v30, 0, a4);
  LOWORD(v23) = 8193;
  switch ( byte_2000107B )
  {
    case 1:
      v5 = &unk_804CCD4;
      goto LABEL_11;
    case 0:
      goto LABEL_12;
    case 3:
      v5 = &unk_804CCEC;
      goto LABEL_11;
  }
  if ( (unsigned __int8)byte_2000107B < 3u )
  {
    v5 = &unk_804CCDC;
LABEL_11:
    v30[0] = (int)v5;
    sub_803A74A((unsigned __int8 *)&v23, v30, 0, v4);
    goto LABEL_12;
  }
  if ( byte_2000107B == 4 )
  {
    v5 = &unk_804CCE4;
    goto LABEL_11;
  }
LABEL_12:
  LOWORD(v23) = 6433;
  BYTE2(v23) = -100;
  v28 = 0;
  v29 = 0;
  if ( !byte_2000107C )
  {
    if ( byte_2000104D < 0 )
    {
      if ( (byte_2000104D & 0x20) != 0 )
        v6 = 8;
      else
        v6 = 7;
    }
    else
    {
      if ( (byte_2000104D & 0x20) != 0 )
      {
        v25[0] = 4;
        BYTE1(v23) -= 3;
LABEL_21:
        sub_802FD28((int)&byte_2000107D, 16);
        v27 = v7;
        v8 = &byte_2000107D;
        goto LABEL_27;
      }
      v6 = 3;
    }
    v25[0] = v6;
    goto LABEL_21;
  }
  if ( byte_2000107C != 1 )
    goto LABEL_28;
  if ( (byte_2000104D & 0x20) != 0 )
  {
    v25[0] = 4;
    BYTE1(v23) -= 3;
  }
  else
  {
    v25[0] = 3;
  }
  sub_802FD28((int)&byte_2000108D, 8);
  v27 = v9;
  v8 = &byte_2000108D;
LABEL_27:
  v26 = v8;
  sub_803E4F4(0, 0, v25, BYTE2(v23), (char *)&v24 + 1, &v24);
  sub_803A65E((unsigned __int8 *)&v23, v25, 0, HIBYTE(v24), v24);
LABEL_28:
  if ( byte_20001095 )
  {
    v23 = 12801;
    v30[0] = (int)&unk_804CB5C;
    sub_803A74A((unsigned __int8 *)&v23, v30, 0, v4);
  }
  HIBYTE(v23) = 0;
  v29 = 0;
  if ( !(_BYTE)word_20001096 )
  {
    if ( byte_2000104D < 0 )
    {
      if ( (byte_2000104D & 0x20) != 0 )
        v10 = 8;
      else
        v10 = 7;
    }
    else
    {
      if ( (byte_2000104D & 0x20) != 0 )
      {
        v25[0] = 4;
        v11 = 40;
LABEL_42:
        BYTE1(v23) = v11;
        if ( byte_200010B9 )
          v12 = -124;
        else
          v12 = -100;
        BYTE2(v23) = v12;
        LOBYTE(v23) = 33;
        sub_802FD28((int)&word_20001096 + 1, 16);
        v27 = v13;
        v26 = (char *)&word_20001096 + 1;
        v28 = 0;
        sub_803E4F4(0, 1, v25, BYTE2(v23), (char *)&v24 + 1, &v24);
        sub_803A65E((unsigned __int8 *)&v23, v25, 0, HIBYTE(v24), v24);
        qmemcpy(&v23, "!88", 3);
        v25[0] = 2;
        sub_802FD28((int)&unk_200010AF, 10);
        v27 = v14;
        v26 = (char *)&unk_200010AF;
        v28 = 2;
        sub_8030046(&unk_200010AF, v14);
        sub_803A5D4((unsigned __int8 *)&v23, v25, 0);
        qmemcpy(&v23, "g90", 3);
        v25[0] = 1;
        sub_802FD28((int)&unk_200010A7, 8);
        v27 = v15;
        v26 = (char *)&unk_200010A7;
        v28 = 0;
        goto LABEL_58;
      }
      v10 = 3;
    }
    v25[0] = v10;
    v11 = 43;
    goto LABEL_42;
  }
  if ( (unsigned __int8)word_20001096 == 2 )
  {
    if ( (byte_2000104D & 0x20) != 0 )
    {
      v25[0] = 4;
      v21 = 45;
    }
    else
    {
      v25[0] = 3;
      v21 = 48;
    }
    BYTE1(v23) = v21;
    LOBYTE(v23) = 33;
    BYTE2(v23) = -124;
    sub_802FD28((int)&unk_200010AF, 10);
    v27 = v19;
    v26 = (char *)&unk_200010AF;
    v20 = 0;
    goto LABEL_57;
  }
  if ( (unsigned __int8)word_20001096 < 2u )
  {
    if ( (byte_2000104D & 0x20) != 0 )
    {
      v25[0] = 4;
      v16 = 40;
    }
    else
    {
      v25[0] = 3;
      v16 = 43;
    }
    BYTE1(v23) = v16;
    if ( byte_200010B9 )
      v17 = -124;
    else
      v17 = -100;
    BYTE2(v23) = v17;
    LOBYTE(v23) = 33;
    sub_802FD28((int)&unk_200010A7, 8);
    v27 = v18;
    v26 = (char *)&unk_200010A7;
    v28 = 0;
    sub_803E4F4(0, 1, v25, BYTE2(v23), (char *)&v24 + 1, &v24);
    sub_803A65E((unsigned __int8 *)&v23, v25, 0, HIBYTE(v24), v24);
    qmemcpy(&v23, "!88", 3);
    v25[0] = 2;
    sub_802FD28((int)&unk_200010AF, 10);
    v27 = v19;
    v26 = (char *)&unk_200010AF;
    v20 = 2;
LABEL_57:
    v28 = v20;
    sub_8030046(&unk_200010AF, v19);
LABEL_58:
    sub_803A5D4((unsigned __int8 *)&v23, v25, 0);
  }
  if ( byte_200010B9 )
  {
    v23 = 11438;
    v30[0] = (int)&unk_804CD24;
    sub_803A74A((unsigned __int8 *)&v23, v30, 0, v4);
  }
  result = ((unsigned __int8)byte_2000107A >> 5) & 3;
  if ( result == 1 )
  {
    v23 = 421275905;
    return sub_802FBE8(1u, 0x29u, 28, 25, 1);
  }
  else if ( result == 2 )
  {
    v23 = 432417025;
    return sub_802FBE8(1u, 0x29u, 198, 25, 1);
  }
  return result;
}

