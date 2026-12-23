// Function: sub_803F45C @ 0x0803F45C
void __fastcall sub_803F45C(int a1, int a2, _BYTE *a3, char *a4, unsigned __int8 *a5)
{
  char v9; // r0
  char v10; // r0
  char v11; // r0
  const char *v12; // r0
  char v13; // r0
  char v14; // r0
  int v15; // r0
  unsigned __int8 v16; // r0
  char v17; // r0
  unsigned __int8 *v18; // r0
  unsigned __int8 v19; // r0
  char v20; // r0
  unsigned __int8 v21; // r0
  char v22; // r0
  char v23; // r0
  unsigned __int8 v24; // r0
  char v25; // r0
  unsigned __int8 v26; // r0
  char v27; // r0
  unsigned int v28; // r0
  int v29; // r1
  unsigned __int8 v30[4]; // [sp+8h] [bp-28h] BYREF
  unsigned __int8 v31[4]; // [sp+Ch] [bp-24h] BYREF
  const char *v32; // [sp+10h] [bp-20h]
  char v33; // [sp+14h] [bp-1Ch]
  char v34; // [sp+15h] [bp-1Bh]
  char v35; // [sp+16h] [bp-1Ah]

  if ( !a5 )
    return;
  v30[0] = 90;
  v30[1] = 20;
  v30[2] = 60;
  v30[3] = 12;
  v34 = 2;
  v35 = 0;
  v31[0] = 7;
  sub_802FD28((int)(a5 + 6), 10);
  v33 = v9;
  v32 = (const char *)(a5 + 6);
  sub_803A5D4(v30, v31, 0);
  qmemcpy(v30, "T\"B", 3);
  v34 = 2;
  v31[0] = 7;
  sub_802FD28((int)(a5 + 16), 11);
  v33 = v10;
  v32 = (const char *)(a5 + 16);
  sub_803A5D4(v30, v31, 0);
  qmemcpy(v30, "Z0", 2);
  v30[2] = 18;
  v34 = 2;
  v31[0] = 7;
  v33 = 3;
  v32 = (const char *)&loc_803F674;
  sub_803A5D4(v30, v31, 0);
  qmemcpy(v30, "p00", 3);
  v34 = 0;
  v31[0] = 7;
  sub_802FD28((int)(a5 + 27), 6);
  v33 = v11;
  v32 = (const char *)(a5 + 27);
  sub_803A5D4(v30, v31, 0);
  qmemcpy(v30, "N=", 2);
  v30[2] = 30;
  v34 = 2;
  v31[0] = 7;
  if ( a1 == 3 )
  {
    v33 = 4;
    v12 = "DST:";
  }
  else
  {
    v33 = 5;
    v12 = (const char *)&unk_8040524;
  }
  v32 = v12;
  sub_803A5D4(v30, v31, 0);
  qmemcpy(v30, "p=0", 3);
  v34 = 0;
  v31[0] = 7;
  sub_802FD28((int)(a5 + 38), 7);
  v33 = v13;
  v32 = (const char *)(a5 + 38);
  sub_803A5D4(v30, v31, 0);
  if ( a5[36] )
  {
    v30[0] = 4;
    v30[1] = 113;
    v30[2] = 29;
    v34 = 0;
    v31[0] = 3;
    sub_802FD28((int)(a5 + 33), 3);
    v33 = v14;
    v32 = (const char *)(a5 + 33);
    sub_803A5D4(v30, v31, 0);
  }
  v15 = a5[45];
  if ( !a5[45] )
  {
    if ( a5[36] )
      v16 = 38;
    else
      v16 = 4;
    v30[0] = v16;
    qmemcpy(&v30[1], "qx", 2);
    v34 = 0;
    v31[0] = 7;
    if ( a2 == 3 )
      v31[0] = 3;
    sub_802FD28((int)(a5 + 55), 19);
    v33 = v17;
    v18 = a5 + 55;
    goto LABEL_36;
  }
  switch ( v15 )
  {
    case 1:
      if ( a5[36] )
        v19 = 38;
      else
        v19 = 4;
      v30[0] = v19;
      qmemcpy(&v30[1], "qx", 2);
      v34 = 0;
      v31[0] = 7;
      sub_802FD28((int)(a5 + 55), 19);
      v33 = v20;
      v18 = a5 + 55;
LABEL_36:
      v32 = (const char *)v18;
      sub_803E4F4(0, 0, v31, v30[2], a3, a4);
      sub_803A65E(v30, v31, 0, (unsigned __int8)*a3, *a4);
      break;
    case 2:
      if ( a5[36] )
        v21 = 38;
      else
        v21 = 4;
      v30[0] = v21;
      qmemcpy(&v30[1], "qx", 2);
      v34 = 0;
      v31[0] = 7;
      if ( a1 == 3 )
        v31[0] = 3;
      sub_802FD28((int)(a5 + 55), 19);
      v33 = v22;
      v32 = (const char *)(a5 + 55);
      sub_803E4F4(0, 0, v31, v30[2], a3, a4);
      sub_803A65E(v30, v31, 0, (unsigned __int8)*a3, *a4);
      qmemcpy(v30, "_q6", 3);
      v31[0] = 7;
      v34 = 0;
      sub_802FD28((int)(a5 + 46), 9);
      v33 = v23;
      v32 = (const char *)(a5 + 46);
      sub_803A5D4(v30, v31, 0);
      break;
    case 3:
      if ( a5[36] )
        v24 = 38;
      else
        v24 = 4;
      v30[0] = v24;
      v30[1] = 113;
      v30[2] = 12;
      v34 = 0;
      v31[0] = 7;
      sub_802FD28((int)(a5 + 55), 2);
      v33 = v25;
      v32 = (const char *)(a5 + 55);
      sub_803A5D4(v30, v31, 0);
      if ( a5[36] )
        v26 = 52;
      else
        v26 = 18;
      v30[0] = v26;
      qmemcpy(&v30[1], "ql", 2);
      v34 = 0;
      v31[0] = 7;
      if ( a2 == 3 )
        v31[0] = 3;
      sub_802FD28((int)(a5 + 57), 16);
      v33 = v27;
      v18 = a5 + 57;
      goto LABEL_36;
  }
  v28 = a5[4];
  if ( (v28 & 0x80) != 0 )
  {
    if ( (v28 & 0x40) != 0 && (v29 = (v28 >> 4) & 3) != 0 )
    {
      if ( v29 == 1 )
      {
        sub_802E7BC(
          0xAu,
          0x12u,
          (unsigned __int8)((a5[5] >> 4) + 1),
          (unsigned __int8)((a5[5] & 0xF) + 1),
          (v28 >> 6) & 1,
          0);
      }
      else if ( v29 == 2 )
      {
        sub_802E7BC(
          0xAu,
          0x12u,
          (unsigned __int8)((a5[5] >> 4) + 1),
          (unsigned __int8)((a5[5] & 0xF) + 1),
          (v28 >> 6) & 1,
          1);
      }
    }
    else
    {
      sub_802E7BC(0xAu, 0x12u, 0, (unsigned __int8)((a5[5] & 0xF) + 1), (v28 >> 6) & 1, 0);
    }
  }
}

