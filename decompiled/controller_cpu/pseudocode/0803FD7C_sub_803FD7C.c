// Function: sub_803FD7C @ 0x0803FD7C
void __fastcall sub_803FD7C(int a1, unsigned __int8 *a2)
{
  char v4; // r0
  char v5; // r0
  char v6; // r0
  const char *v7; // r0
  char v8; // r0
  const char *v9; // r0
  char v10; // r0
  const char *v11; // r0
  char v12; // r0
  char v13; // r0
  char v14; // r0
  unsigned int v15; // r0
  int v16; // r1
  unsigned __int8 v17[4]; // [sp+8h] [bp-20h] BYREF
  unsigned __int8 v18[4]; // [sp+Ch] [bp-1Ch] BYREF
  int (*v19)(); // [sp+10h] [bp-18h]
  char v20; // [sp+14h] [bp-14h]
  char v21; // [sp+15h] [bp-13h]
  char v22; // [sp+16h] [bp-12h]

  if ( a2 )
  {
    v17[0] = 90;
    v17[1] = 20;
    v17[2] = 60;
    v17[3] = 12;
    v21 = 2;
    v22 = 0;
    v18[0] = 7;
    sub_802FD28((int)(a2 + 6), 10);
    v20 = v4;
    v19 = (int (*)())(a2 + 6);
    sub_803A5D4(v17, v18, 0);
    qmemcpy(v17, "T\"B", 3);
    v21 = 2;
    v18[0] = 7;
    sub_802FD28((int)(a2 + 16), 11);
    v20 = v5;
    v19 = (int (*)())(a2 + 16);
    sub_803A5D4(v17, v18, 0);
    qmemcpy(v17, "Z0", 2);
    v17[2] = 18;
    v21 = 2;
    v18[0] = 7;
    v20 = 3;
    v19 = sub_80401B8;
    sub_803A5D4(v17, v18, 0);
    qmemcpy(v17, "p00", 3);
    v21 = 0;
    v18[0] = 7;
    sub_802FD28((int)(a2 + 27), 6);
    v20 = v6;
    v19 = (int (*)())(a2 + 27);
    sub_803A5D4(v17, v18, 0);
    qmemcpy(v17, "N=", 2);
    v17[2] = 30;
    v21 = 2;
    v18[0] = 7;
    if ( a1 == 3 )
    {
      v20 = 4;
      v7 = "ALT:";
    }
    else
    {
      v20 = 5;
      v7 = (const char *)&unk_8040514;
    }
    v19 = (int (*)())v7;
    sub_803A5D4(v17, v18, 0);
    qmemcpy(v17, "p=0", 3);
    v21 = 0;
    v18[0] = 7;
    sub_802FD28((int)(a2 + 38), 8);
    v20 = v8;
    v19 = (int (*)())(a2 + 38);
    sub_803A5D4(v17, v18, 0);
    qmemcpy(v17, "HJ$", 3);
    v21 = 2;
    v18[0] = 7;
    if ( a1 == 3 )
    {
      v20 = 6;
      v9 = "SPEED:";
    }
    else
    {
      v20 = 5;
      v9 = (const char *)&unk_8040534;
    }
    v19 = (int (*)())v9;
    sub_803A5D4(v17, v18, 0);
    qmemcpy(v17, "pJ0", 3);
    v21 = 0;
    v18[0] = 7;
    sub_802FD28((int)(a2 + 50), 8);
    v20 = v10;
    v19 = (int (*)())(a2 + 50);
    sub_803A5D4(v17, v18, 0);
    qmemcpy(v17, "NW", 2);
    v17[2] = 30;
    v18[0] = 7;
    v21 = 2;
    v20 = 5;
    if ( a1 == 3 )
      v11 = "TIME:";
    else
      v11 = (const char *)&unk_8040544;
    v19 = (int (*)())v11;
    sub_803A5D4(v17, v18, 0);
    qmemcpy(v17, "pW0", 3);
    v21 = 0;
    v18[0] = 7;
    sub_802FD28((int)(a2 + 58), 8);
    v20 = v12;
    v19 = (int (*)())(a2 + 58);
    sub_803A5D4(v17, v18, 0);
    v17[0] = 28;
    v17[1] = 81;
    v17[2] = 24;
    v21 = 1;
    v18[0] = 7;
    sub_802FD28((int)(a2 + 46), 4);
    v20 = v13;
    v19 = (int (*)())(a2 + 46);
    sub_803A5D4(v17, v18, 0);
    if ( a2[36] )
    {
      v17[0] = 4;
      v17[1] = 113;
      v17[2] = 19;
      v21 = 0;
      v18[0] = 3;
      sub_802FD28((int)(a2 + 33), 3);
      v20 = v14;
      v19 = (int (*)())(a2 + 33);
      sub_803A5D4(v17, v18, 0);
    }
    v15 = a2[4];
    if ( (v15 & 0x80) != 0 )
    {
      if ( (v15 & 0x40) != 0 && (v16 = (v15 >> 4) & 3) != 0 )
      {
        if ( v16 == 1 )
        {
          sub_802E7BC(
            0xAu,
            0x12u,
            (unsigned __int8)((a2[5] >> 4) + 1),
            (unsigned __int8)((a2[5] & 0xF) + 1),
            (v15 >> 6) & 1,
            0);
        }
        else if ( v16 == 2 )
        {
          sub_802E7BC(
            0xAu,
            0x12u,
            (unsigned __int8)((a2[5] >> 4) + 1),
            (unsigned __int8)((a2[5] & 0xF) + 1),
            (v15 >> 6) & 1,
            1);
        }
      }
      else
      {
        sub_802E7BC(0xAu, 0x12u, 0, (unsigned __int8)((a2[5] & 0xF) + 1), (v15 >> 6) & 1, 0);
      }
    }
  }
}

