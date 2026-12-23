// Function: sub_803D34C @ 0x0803D34C
int __fastcall sub_803D34C(int a1, int a2, int a3, int a4)
{
  int v4; // r3
  void *v5; // r0
  unsigned __int8 v6; // r0
  char v7; // r0
  char v8; // r0
  char v9; // r0
  char v10; // r0
  char v11; // r0
  char v12; // r0
  unsigned __int8 v13; // r0
  char v14; // r0
  char *v15; // r0
  char v16; // r0
  char v17; // r0
  int result; // r0
  int v19; // [sp+8h] [bp-28h] BYREF
  __int16 v20; // [sp+Ch] [bp-24h] BYREF
  unsigned __int8 v21[4]; // [sp+10h] [bp-20h] BYREF
  char *v22; // [sp+14h] [bp-1Ch]
  char v23; // [sp+18h] [bp-18h]
  char v24; // [sp+19h] [bp-17h]
  char v25; // [sp+1Ah] [bp-16h]
  int v26[5]; // [sp+1Ch] [bp-14h] BYREF

  v20 = 0;
  v19 = 6145;
  v26[0] = (int)&unk_804CB38;
  sub_803A74A((unsigned __int8 *)&v19, v26, 0, a4);
  LOWORD(v19) = 8449;
  switch ( byte_2000107B )
  {
    case 1:
      v5 = &unk_804CC44;
      goto LABEL_11;
    case 0:
      goto LABEL_12;
    case 3:
      v5 = &unk_804CC5C;
      goto LABEL_11;
  }
  if ( (unsigned __int8)byte_2000107B < 3u )
  {
    v5 = &unk_804CC4C;
LABEL_11:
    v26[0] = (int)v5;
    sub_803A74A((unsigned __int8 *)&v19, v26, 0, v4);
    goto LABEL_12;
  }
  if ( byte_2000107B == 4 )
  {
    v5 = &unk_804CC54;
    goto LABEL_11;
  }
LABEL_12:
  HIBYTE(v19) = 0;
  v25 = 0;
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
        v21[0] = 4;
        v7 = 20;
LABEL_23:
        BYTE1(v19) = v7;
        LOBYTE(v19) = 33;
        BYTE2(v19) = -100;
        sub_802FD28((int)&byte_2000107D, 16);
        v23 = v8;
        v22 = &byte_2000107D;
        v24 = 0;
        sub_803E4F4(0, 0, v21, BYTE2(v19), (char *)&v20 + 1, &v20);
        sub_803A65E((unsigned __int8 *)&v19, v21, 0, HIBYTE(v20), v20);
        qmemcpy(&v19, "!%0", 3);
        v21[0] = 1;
        sub_802FD28((int)&byte_2000108D, 8);
        v23 = v9;
        v22 = &byte_2000108D;
        v24 = 0;
        sub_803A5D4((unsigned __int8 *)&v19, v21, 0);
        goto LABEL_28;
      }
      v6 = 3;
    }
    v21[0] = v6;
    v7 = 23;
    goto LABEL_23;
  }
  if ( byte_2000107C == 1 )
  {
    if ( (byte_2000104D & 0x20) != 0 )
    {
      v21[0] = 4;
      v10 = 25;
    }
    else
    {
      v21[0] = 3;
      v10 = 28;
    }
    BYTE1(v19) = v10;
    LOBYTE(v19) = 33;
    BYTE2(v19) = -100;
    sub_802FD28((int)&byte_2000108D, 8);
    v23 = v11;
    v22 = &byte_2000108D;
    v24 = 0;
    sub_803E4F4(0, 0, v21, BYTE2(v19), (char *)&v20 + 1, &v20);
    sub_803A65E((unsigned __int8 *)&v19, v21, 0, HIBYTE(v20), v20);
  }
LABEL_28:
  if ( byte_20001095 )
  {
    v19 = 13569;
    v26[0] = (int)&unk_804CB5C;
    sub_803A74A((unsigned __int8 *)&v19, v26, 0, v4);
  }
  if ( byte_200010B9 )
    v12 = -124;
  else
    v12 = -100;
  BYTE2(v19) = v12;
  LOWORD(v19) = 13089;
  v24 = 0;
  v25 = 0;
  if ( !(_BYTE)word_20001096 )
  {
    if ( byte_2000104D < 0 )
    {
      if ( (byte_2000104D & 0x20) != 0 )
        v13 = 8;
      else
        v13 = 7;
    }
    else
    {
      if ( (byte_2000104D & 0x20) != 0 )
      {
        v21[0] = 4;
        BYTE1(v19) -= 3;
LABEL_45:
        sub_802FD28((int)&word_20001096 + 1, 16);
        v23 = v14;
        v15 = (char *)&word_20001096 + 1;
LABEL_54:
        v22 = v15;
        sub_803E4F4(0, 1, v21, BYTE2(v19), (char *)&v20 + 1, &v20);
        sub_803A65E((unsigned __int8 *)&v19, v21, 0, HIBYTE(v20), v20);
        goto LABEL_55;
      }
      v13 = 3;
    }
    v21[0] = v13;
    goto LABEL_45;
  }
  if ( (unsigned __int8)word_20001096 == 2 )
  {
    if ( (byte_2000104D & 0x20) != 0 )
    {
      v21[0] = 4;
      BYTE1(v19) -= 3;
    }
    else
    {
      v21[0] = 3;
    }
    sub_802FD28((int)&unk_200010AF, 10);
    v23 = v17;
    v15 = (char *)&unk_200010AF;
    goto LABEL_54;
  }
  if ( (unsigned __int8)word_20001096 < 2u )
  {
    if ( (byte_2000104D & 0x20) != 0 )
    {
      v21[0] = 4;
      BYTE1(v19) -= 3;
    }
    else
    {
      v21[0] = 3;
    }
    sub_802FD28((int)&unk_200010A7, 8);
    v23 = v16;
    v15 = (char *)&unk_200010A7;
    goto LABEL_54;
  }
LABEL_55:
  if ( byte_200010B9 )
  {
    v19 = 13486;
    v26[0] = (int)&unk_804CD24;
    sub_803A74A((unsigned __int8 *)&v19, v26, 0, v4);
  }
  result = ((unsigned __int8)byte_2000107A >> 5) & 3;
  if ( result == 1 )
  {
    v19 = 421270785;
    return sub_802FBE8(1u, 0x15u, 28, 25, 1);
  }
  else if ( result == 2 )
  {
    v19 = 432411905;
    return sub_802FBE8(1u, 0x15u, 198, 25, 1);
  }
  return result;
}

