// Function: sub_803F890 @ 0x0803F890
int __fastcall sub_803F890(int result, _BYTE *a2)
{
  int v2; // r4
  char v4; // r0
  char v5; // r0
  char v6; // r0
  const char *v7; // r0
  char v8; // r0
  const char *v9; // r0
  char v10; // r0
  char v11; // r0
  const char *v12; // r0
  char v13; // r0
  const char *v14; // r0
  char v15; // r0
  char v16; // r0
  char v17; // r0
  char v18; // r0
  unsigned int v19; // r0
  int v20; // r1
  bool v21; // zf
  unsigned __int8 v22[4]; // [sp+8h] [bp-20h] BYREF
  unsigned __int8 v23[4]; // [sp+Ch] [bp-1Ch] BYREF
  const char *v24; // [sp+10h] [bp-18h]
  char v25; // [sp+14h] [bp-14h]
  char v26; // [sp+15h] [bp-13h]
  char v27; // [sp+16h] [bp-12h]

  v2 = result;
  if ( a2 )
  {
    v22[0] = 90;
    v22[1] = 20;
    v22[2] = 60;
    v22[3] = 12;
    v26 = 2;
    v27 = 0;
    v23[0] = 7;
    sub_802FD28((int)(a2 + 6), 10);
    v25 = v4;
    v24 = a2 + 6;
    sub_803A5D4(v22, v23, 0);
    qmemcpy(v22, "T\"B", 3);
    v26 = 2;
    v23[0] = 7;
    sub_802FD28((int)(a2 + 16), 11);
    v25 = v5;
    v24 = a2 + 16;
    sub_803A5D4(v22, v23, 0);
    qmemcpy(v22, "Z0", 2);
    v22[2] = 18;
    v26 = 2;
    v23[0] = 7;
    v25 = 3;
    v24 = (const char *)&loc_803FCE4;
    sub_803A5D4(v22, v23, 0);
    qmemcpy(v22, "p00", 3);
    v26 = 0;
    v23[0] = 7;
    sub_802FD28((int)(a2 + 27), 6);
    v25 = v6;
    v24 = a2 + 27;
    sub_803A5D4(v22, v23, 0);
    qmemcpy(v22, "N=", 2);
    v22[2] = 30;
    v26 = 2;
    v23[0] = 7;
    if ( v2 == 3 )
    {
      v25 = 4;
      v7 = "ALT:";
    }
    else
    {
      v25 = 5;
      v7 = (const char *)&unk_8040514;
    }
    v24 = v7;
    sub_803A5D4(v22, v23, 0);
    qmemcpy(v22, "p=0", 3);
    v26 = 0;
    v23[0] = 7;
    sub_802FD28((int)(a2 + 38), 8);
    v25 = v8;
    v24 = a2 + 38;
    sub_803A5D4(v22, v23, 0);
    qmemcpy(v22, "NJ", 2);
    v22[2] = 30;
    v26 = 2;
    v23[0] = 7;
    if ( v2 == 3 )
    {
      v25 = 4;
      v9 = "DST:";
    }
    else
    {
      v25 = 5;
      v9 = (const char *)&unk_8040524;
    }
    v24 = v9;
    sub_803A5D4(v22, v23, 0);
    qmemcpy(v22, "pJ0", 3);
    v26 = 0;
    v23[0] = 7;
    sub_802FD28((int)(a2 + 46), 7);
    v25 = v10;
    v24 = a2 + 46;
    sub_803A5D4(v22, v23, 0);
    qmemcpy(v22, "NW", 2);
    v22[2] = 30;
    v26 = 2;
    v23[0] = 7;
    v25 = 5;
    v24 = "SSID:";
    sub_803A5D4(v22, v23, 0);
    qmemcpy(v22, "pW", 2);
    v22[2] = 12;
    v26 = 0;
    v23[0] = 7;
    sub_802FD28((int)(a2 + 53), 2);
    v25 = v11;
    v24 = a2 + 53;
    sub_803A5D4(v22, v23, 0);
    qmemcpy(v22, "Bd*", 3);
    v26 = 2;
    v23[0] = 7;
    if ( v2 == 3 )
    {
      v25 = 7;
      v12 = "COURSE:";
    }
    else
    {
      v25 = 5;
      v12 = (const char *)&unk_803FD74;
    }
    v24 = v12;
    sub_803A5D4(v22, v23, 0);
    qmemcpy(v22, "pd", 2);
    v22[2] = 24;
    v26 = 0;
    v23[0] = 7;
    sub_802FD28((int)(a2 + 55), 4);
    v25 = v13;
    v24 = a2 + 55;
    sub_803A5D4(v22, v23, 0);
    qmemcpy(v22, "Hq$", 3);
    v26 = 2;
    v23[0] = 7;
    if ( v2 == 3 )
    {
      v25 = 6;
      v14 = "SPEED:";
    }
    else
    {
      v25 = 5;
      v14 = (const char *)&unk_8040534;
    }
    v24 = v14;
    sub_803A5D4(v22, v23, 0);
    qmemcpy(v22, "pq0", 3);
    v26 = 0;
    v23[0] = 7;
    sub_802FD28((int)(a2 + 59), 8);
    v25 = v15;
    v24 = a2 + 59;
    sub_803A5D4(v22, v23, 0);
    v22[0] = 4;
    qmemcpy(&v22[1], "W<", 2);
    v26 = 0;
    v23[0] = 7;
    sub_802FD28((int)(a2 + 69), 10);
    v25 = v16;
    v24 = a2 + 69;
    sub_803A5D4(v22, v23, 0);
    v22[0] = 4;
    qmemcpy(&v22[1], "d6", 2);
    v26 = 0;
    v23[0] = 7;
    sub_802FD28((int)(a2 + 79), 9);
    v25 = v17;
    v24 = a2 + 79;
    sub_803A5D4(v22, v23, 0);
    if ( a2[36] )
    {
      v22[0] = 4;
      v22[1] = 113;
      v22[2] = 17;
      v26 = 0;
      v23[0] = 3;
      sub_802FD28((int)(a2 + 33), 3);
      v25 = v18;
      v24 = a2 + 33;
      sub_803A5D4(v22, v23, 0);
    }
    v19 = (unsigned __int8)a2[4];
    if ( (v19 & 0x80) != 0 )
    {
      if ( (v19 & 0x40) != 0 && (v20 = (v19 >> 4) & 3) != 0 )
      {
        if ( v20 == 1 )
        {
          sub_802E7BC(
            0xAu,
            0x12u,
            (unsigned __int8)((a2[5] >> 4) + 1),
            (unsigned __int8)((a2[5] & 0xF) + 1),
            (v19 >> 6) & 1,
            0);
        }
        else if ( v20 == 2 )
        {
          sub_802E7BC(
            0xAu,
            0x12u,
            (unsigned __int8)((a2[5] >> 4) + 1),
            (unsigned __int8)((a2[5] & 0xF) + 1),
            (v19 >> 6) & 1,
            1);
        }
      }
      else
      {
        sub_802E7BC(0xAu, 0x12u, 0, (unsigned __int8)((a2[5] & 0xF) + 1), (v19 >> 6) & 1, 0);
      }
    }
    result = (unsigned __int8)a2[67];
    v21 = result == 255;
    if ( result == 255 )
    {
      result = (unsigned __int8)a2[68];
      v21 = result == 255;
    }
    if ( !v21 )
      return sub_802F358(0x8Eu, 0x5Cu, a2 + 67, 1, 0);
  }
  return result;
}

