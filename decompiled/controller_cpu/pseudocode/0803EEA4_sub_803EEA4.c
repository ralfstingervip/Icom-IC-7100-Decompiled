// Function: sub_803EEA4 @ 0x0803EEA4
int __fastcall sub_803EEA4(int result, int a2, _BYTE *a3)
{
  int v3; // r4
  char v5; // r0
  char v6; // r0
  char v7; // r0
  const char *v8; // r0
  char v9; // r0
  const char *v10; // r0
  char v11; // r0
  char v12; // r0
  const char *v13; // r0
  char v14; // r0
  const char *v15; // r0
  char v16; // r0
  char v17; // r0
  unsigned int v18; // r0
  int v19; // r1
  bool v20; // zf
  unsigned __int8 v21; // [sp+8h] [bp-20h] BYREF
  char v22; // [sp+9h] [bp-1Fh]
  char v23; // [sp+Ah] [bp-1Eh]
  char v24; // [sp+Bh] [bp-1Dh]
  unsigned __int8 v25[4]; // [sp+Ch] [bp-1Ch] BYREF
  const char *v26; // [sp+10h] [bp-18h]
  char v27; // [sp+14h] [bp-14h]
  char v28; // [sp+15h] [bp-13h]
  char v29; // [sp+16h] [bp-12h]

  v3 = result;
  if ( a3 )
  {
    v21 = 90;
    v22 = 20;
    v23 = 60;
    v24 = 12;
    v28 = 2;
    v29 = 0;
    v25[0] = 7;
    sub_802FD28((int)(a3 + 13), 10);
    v27 = v5;
    v26 = a3 + 13;
    sub_803A5D4(&v21, v25, 0);
    v21 = 84;
    v22 = 34;
    v23 = 66;
    v24 = 12;
    v28 = 2;
    v25[0] = 7;
    sub_802FD28((int)(a3 + 23), 11);
    v27 = v6;
    v26 = a3 + 23;
    sub_803A5D4(&v21, v25, 0);
    v21 = 66;
    v22 = 48;
    v23 = 42;
    v24 = 12;
    v28 = 2;
    v25[0] = 7;
    v27 = 3;
    v26 = (const char *)&loc_803F204;
    sub_803A5D4(&v21, v25, 0);
    v21 = 112;
    v22 = 48;
    v23 = 48;
    v24 = 12;
    v28 = 0;
    v25[0] = 7;
    sub_802FD28((int)(a3 + 34), 6);
    v27 = v7;
    v26 = a3 + 34;
    sub_803A5D4(&v21, v25, 0);
    v21 = 66;
    v22 = 61;
    v23 = 42;
    v24 = 12;
    v28 = 2;
    v25[0] = 7;
    if ( v3 == 3 )
    {
      v27 = 4;
      v8 = "ALT:";
    }
    else
    {
      v27 = 5;
      v8 = (const char *)&unk_8040514;
    }
    v26 = v8;
    sub_803A5D4(&v21, v25, 0);
    v21 = 112;
    v22 = 61;
    v23 = 48;
    v24 = 12;
    v28 = 0;
    v25[0] = 7;
    sub_802FD28((int)(a3 + 61), 8);
    v27 = v9;
    v26 = a3 + 61;
    sub_803A5D4(&v21, v25, 0);
    v21 = 66;
    v22 = 74;
    v23 = 42;
    v24 = 12;
    v28 = 2;
    v25[0] = 7;
    if ( v3 == 3 )
    {
      v27 = 4;
      v10 = "DST:";
    }
    else
    {
      v27 = 5;
      v10 = (const char *)&unk_8040524;
    }
    v26 = v10;
    sub_803A5D4(&v21, v25, 0);
    v21 = 112;
    v22 = 74;
    v23 = 48;
    v24 = 12;
    v28 = 0;
    v25[0] = 7;
    sub_802FD28((int)(a3 + 40), 7);
    v27 = v11;
    v26 = a3 + 40;
    sub_803A5D4(&v21, v25, 0);
    v21 = 66;
    v22 = 87;
    v23 = 42;
    v24 = 12;
    v28 = 2;
    v25[0] = 7;
    v27 = 5;
    v26 = "SSID:";
    sub_803A5D4(&v21, v25, 0);
    v21 = 112;
    v22 = 87;
    v23 = 48;
    v24 = 12;
    v28 = 0;
    v25[0] = 7;
    sub_802FD28((int)(a3 + 47), 2);
    v27 = v12;
    v26 = a3 + 47;
    sub_803A5D4(&v21, v25, 0);
    v21 = 66;
    v22 = 100;
    v23 = 42;
    v24 = 12;
    v28 = 2;
    v25[0] = 7;
    if ( v3 == 3 )
    {
      v27 = 7;
      v13 = "COURSE:";
    }
    else
    {
      v27 = 5;
      v13 = (const char *)&unk_803FD74;
    }
    v26 = v13;
    sub_803A5D4(&v21, v25, 0);
    v21 = 112;
    v22 = 100;
    v23 = 48;
    v24 = 12;
    v28 = 0;
    v25[0] = 7;
    sub_802FD28((int)(a3 + 49), 4);
    v27 = v14;
    v26 = a3 + 49;
    sub_803A5D4(&v21, v25, 0);
    v21 = 66;
    v22 = 113;
    v23 = 42;
    v24 = 12;
    v28 = 2;
    v25[0] = 7;
    if ( v3 == 3 )
    {
      v27 = 6;
      v15 = "SPEED:";
    }
    else
    {
      v27 = 5;
      v15 = (const char *)&unk_8040534;
    }
    v26 = v15;
    sub_803A5D4(&v21, v25, 0);
    v21 = 112;
    v22 = 113;
    v23 = 48;
    v24 = 12;
    v28 = 0;
    v25[0] = 7;
    sub_802FD28((int)(a3 + 53), 8);
    v27 = v16;
    v26 = a3 + 53;
    sub_803A5D4(&v21, v25, 0);
    v21 = 4;
    v22 = 113;
    v23 = 60;
    v24 = 12;
    v28 = 0;
    v25[0] = 7;
    sub_802FD28((int)(a3 + 69), 10);
    v27 = v17;
    v26 = a3 + 69;
    sub_803A5D4(&v21, v25, 0);
    v18 = (unsigned __int8)a3[9];
    if ( (v18 & 0x80) != 0 )
    {
      if ( (v18 & 0x40) != 0 && (v19 = (v18 >> 4) & 3) != 0 )
      {
        if ( v19 == 1 )
        {
          sub_802E7BC(
            0xAu,
            0x12u,
            (unsigned __int8)((a3[10] >> 4) + 1),
            (unsigned __int8)((a3[10] & 0xF) + 1),
            (v18 >> 6) & 1,
            0);
        }
        else if ( v19 == 2 )
        {
          sub_802E7BC(
            0xAu,
            0x12u,
            (unsigned __int8)((a3[10] >> 4) + 1),
            (unsigned __int8)((a3[10] & 0xF) + 1),
            (v18 >> 6) & 1,
            1);
        }
      }
      else
      {
        sub_802E7BC(0xAu, 0x12u, 0, (unsigned __int8)((a3[10] & 0xF) + 1), (v18 >> 6) & 1, 0);
      }
    }
    result = (unsigned __int8)a3[11];
    v20 = result == 255;
    if ( result == 255 )
    {
      result = (unsigned __int8)a3[12];
      v20 = result == 255;
    }
    if ( !v20 )
      return sub_802F358(0x8Du, 0x5Bu, a3 + 11, 1, 0);
  }
  return result;
}

