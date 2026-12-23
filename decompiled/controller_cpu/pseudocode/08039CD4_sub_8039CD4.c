// Function: sub_8039CD4 @ 0x08039CD4
int sub_8039CD4()
{
  const char *v0; // r0
  char v1; // r0
  char v2; // r0
  char v3; // r0
  char *v4; // r0
  int (*v5)(); // r0
  char v7; // [sp+0h] [bp-20h] BYREF
  char v8; // [sp+1h] [bp-1Fh]
  char v9; // [sp+2h] [bp-1Eh]
  char v10[4]; // [sp+4h] [bp-1Ch] BYREF
  char *v11; // [sp+8h] [bp-18h]
  char v12; // [sp+Ch] [bp-14h]
  char v13; // [sp+Dh] [bp-13h]
  char v14; // [sp+Eh] [bp-12h]
  char v15; // [sp+10h] [bp-10h] BYREF

  sub_80404A6(0, 0, &v15);
  v14 = 0;
  if ( byte_2000106B == 1 )
  {
    v12 = 3;
    v0 = (const char *)sub_8039EAC;
  }
  else if ( byte_2000106B == 2 )
  {
    v12 = 8;
    v0 = "RF Power";
  }
  else if ( v15 == 1 )
  {
    v12 = 9;
    v0 = (const char *)&unk_803A46C;
  }
  else
  {
    v12 = 14;
    v0 = "Auto Power OFF";
  }
  v11 = (char *)v0;
  v7 = 0;
  v8 = 41;
  v9 = -56;
  v13 = 1;
  v10[0] = 4;
  sub_803A5D4(&v7, v10, 0);
  v14 = 0;
  if ( byte_2000106B == 1 )
  {
    v7 = 0;
    v8 = 68;
    v9 = -56;
    v13 = 1;
    v10[0] = 4;
    sub_802FD28((int)&byte_2000106C, 7);
    v12 = v1;
    v11 = &byte_2000106C;
    return sub_803A5D4(&v7, v10, 0);
  }
  if ( byte_2000106B == 2 )
  {
    v7 = 0;
    v8 = 68;
    v9 = -56;
    v13 = 1;
    v10[0] = 4;
    sub_802FD28((int)&byte_2000106C, 4);
    v12 = v2;
    v11 = &byte_2000106C;
    return sub_803A5D4(&v7, v10, 0);
  }
  if ( v15 == 1 )
    v3 = 78;
  else
    v3 = 70;
  v7 = v3;
  v8 = 68;
  v9 = 27;
  v13 = 2;
  v10[0] = 4;
  if ( byte_2000106C == 1 )
  {
    v12 = 2;
    v4 = (char *)&unk_803A10C;
LABEL_27:
    v11 = v4;
    sub_803A5D4(&v7, v10, 0);
    goto LABEL_28;
  }
  if ( byte_2000106C )
  {
    if ( byte_2000106C == 3 )
    {
      v12 = 2;
      v4 = (char *)&unk_803A114;
    }
    else if ( (unsigned __int8)byte_2000106C >= 3u )
    {
      if ( byte_2000106C != 4 )
        goto LABEL_28;
      v12 = 3;
      v4 = (char *)&unk_803A118;
    }
    else
    {
      v12 = 2;
      v4 = (char *)&unk_803A110;
    }
    goto LABEL_27;
  }
LABEL_28:
  v13 = 0;
  if ( v15 == 1 )
  {
    v7 = 105;
    v8 = 71;
    v9 = 12;
    v10[0] = 7;
    v12 = 2;
    v5 = (int (*)())&unk_803A124;
  }
  else
  {
    v7 = 97;
    v8 = 68;
    v9 = 28;
    v10[0] = 4;
    v12 = 3;
    v5 = sub_803A128;
  }
  v11 = (char *)v5;
  return sub_803A5D4(&v7, v10, 0);
}

