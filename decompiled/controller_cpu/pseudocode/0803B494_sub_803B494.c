// Function: sub_803B494 @ 0x0803B494
void __fastcall sub_803B494(unsigned __int8 *a1, unsigned __int8 *a2, int a3, int a4)
{
  bool v6; // zf
  int v7; // r3
  int v8; // r3
  char v9; // r5
  int v10; // r6
  int v11; // r0
  char *v12; // r1
  int v13; // r0
  int v14; // r1
  int v15; // r0
  char v16; // r5
  int v17; // r6
  char *v18; // r1
  int v19; // r0
  char *v20; // r1
  int v21; // r0
  char v22; // r5
  int v23; // r6
  char *v24; // r1
  int v25; // r0
  char *v26; // r1
  int v27; // r0
  char v28; // r5
  int v29; // r6
  char *v30; // r1
  int v31; // r0
  char *v32; // r1
  int v33; // r0
  char v34; // r5
  int v35; // r6
  char *v36; // r1
  int v37; // r0
  char *v38; // r1
  int v39; // r0
  char *v40; // r0
  int v41; // r3
  char v42; // r5
  int v43; // r6
  char *v44; // r1
  int v45; // r0
  int v46; // r3
  char v47; // r5
  int v48; // r6
  char *v49; // r1
  int v50; // r0
  unsigned __int8 v51; // [sp+0h] [bp-28h] BYREF
  unsigned __int8 v52; // [sp+1h] [bp-27h]
  unsigned __int8 v53; // [sp+2h] [bp-26h]
  unsigned __int8 v54; // [sp+3h] [bp-25h]
  int v55[9]; // [sp+4h] [bp-24h] BYREF

  v6 = a1 == 0;
  if ( a1 )
    v6 = a2 == 0;
  if ( !v6 )
  {
    switch ( a3 )
    {
      case 0:
        v55[0] = (int)&unk_804C474;
        sub_803A74A(a1, v55, 0, a4);
        v51 = *a1;
        v52 = a1[1] + 13;
        v53 = a1[2];
        v54 = a1[3];
        v55[0] = (int)&unk_804C6E0;
        sub_803A74A(&v51, v55, 0, v7);
        v51 = *a1 + 10;
        v52 = a1[1] + 6;
        v9 = v51 + 10;
        if ( *a2 )
        {
          v10 = 0;
          do
          {
            v11 = byte_803BA10[2 * v10];
            v51 = byte_803BA10[2 * v10 + 1] + v9;
            v55[0] = (int)&unk_804C498 + 8 * v11;
            sub_803A74A(&v51, v55, 0, v8);
            v10 = (unsigned __int8)(v10 + 1);
          }
          while ( v10 < *a2 );
        }
        if ( a2[1] )
        {
          v12 = (char *)&byte_803BA10[2 * a2[1]];
          v13 = (unsigned __int8)*(v12 - 2);
          v51 = *(v12 - 1) + v9;
          v55[0] = (int)&unk_804C498 + 8 * v13;
          sub_803A74A(&v51, v55, 0, v8);
        }
        v14 = a2[2];
        if ( !a2[2] )
          goto LABEL_49;
        v15 = byte_803BA10[2 * v14 - 2];
        v51 = byte_803B9D0[2 * v14 - 1] + v9;
        v55[0] = (int)&unk_804C498 + 8 * v15;
        break;
      case 1:
        v51 = *a1;
        v52 = a1[1];
        v53 = a1[2];
        v54 = a1[3];
        v55[0] = (int)&unk_804C6E8;
        sub_803A74A(&v51, v55, 0, a4);
        v51 = *a1 + 10;
        v52 = a1[1] - 4;
        v16 = v51 + 10;
        if ( *a2 )
        {
          v17 = 0;
          do
          {
            v18 = (char *)&byte_803BA10[2 * v17];
            v19 = (unsigned __int8)v18[120];
            v51 = v18[121] + v16;
            v55[0] = (int)&unk_804C8C0 + 8 * v19;
            sub_803A74A(&v51, v55, 0, v8);
            v17 = (unsigned __int8)(v17 + 1);
          }
          while ( v17 < *a2 );
        }
        if ( !a2[1] )
          goto LABEL_49;
        v20 = (char *)&byte_803BA10[2 * a2[1]];
        v21 = (unsigned __int8)v20[118];
        v51 = v20[119] + v16;
        v55[0] = (int)&unk_804C8C0 + 8 * v21;
        break;
      case 2:
        v51 = *a1;
        v52 = a1[1];
        v53 = a1[2];
        v54 = a1[3];
        v55[0] = (int)&unk_804C788;
        sub_803A74A(&v51, v55, 0, a4);
        v51 = *a1 + 10;
        v52 = a1[1] - 1;
        v22 = v51 + 10;
        if ( *a2 )
        {
          v23 = 0;
          do
          {
            v24 = (char *)&byte_803BA10[2 * v23];
            v25 = (unsigned __int8)v24[240];
            v51 = v24[241] + v22;
            v55[0] = (int)&unk_804C7A8 + 8 * v25;
            sub_803A74A(&v51, v55, 0, v8);
            v23 = (unsigned __int8)(v23 + 1);
          }
          while ( v23 < *a2 );
        }
        if ( !a2[1] )
          goto LABEL_49;
        v26 = (char *)&byte_803BA10[2 * a2[1]];
        v27 = (unsigned __int8)v26[238];
        v51 = v26[239] + v22;
        v55[0] = (int)&unk_804C7A8 + 8 * v27;
        break;
      case 3:
        v51 = *a1;
        v52 = a1[1];
        v53 = a1[2];
        v54 = a1[3];
        v55[0] = (int)&unk_804C848;
        sub_803A74A(&v51, v55, 0, a4);
        v51 = *a1 + 10;
        v52 = a1[1];
        v28 = v51 + 10;
        if ( *a2 )
        {
          v29 = 0;
          do
          {
            v30 = (char *)&byte_803BA10[2 * v29];
            v31 = (unsigned __int8)v30[360];
            v51 = v30[361] + v28;
            v55[0] = (int)&byte_804C884[8 * v31];
            if ( (unsigned int)(v31 - 1) < 5 )
              sub_803005E(v51, v52, byte_804C884[8 * v31], 7);
            sub_803A74A(&v51, v55, 0, v8);
            v29 = (unsigned __int8)(v29 + 1);
          }
          while ( v29 < *a2 );
        }
        if ( !a2[1] )
          goto LABEL_49;
        v32 = (char *)&byte_803BA10[2 * a2[1]];
        v33 = (unsigned __int8)v32[358];
        v51 = v32[359] + v28;
        v55[0] = (int)&byte_804C884[8 * v33];
        if ( (unsigned int)(v33 - 1) < 5 )
          sub_803005E(v51, v52, byte_804C884[8 * v33], 7);
        break;
      case 4:
        v51 = *a1;
        v52 = a1[1];
        v53 = a1[2];
        v54 = a1[3];
        v55[0] = (int)&unk_804C960;
        sub_803A74A(&v51, v55, 0, a4);
        v51 = *a1 + 10;
        v52 = a1[1] - 4;
        v34 = v51 + 10;
        if ( *a2 )
        {
          v35 = 0;
          do
          {
            v36 = (char *)&byte_803BA10[2 * v35];
            v37 = (unsigned __int8)v36[480];
            v51 = v36[481] + v34;
            if ( v37 )
              v55[0] = (int)&unk_804C8C0 + 8 * v37;
            else
              v55[0] = (int)&unk_804C96C;
            sub_803A74A(&v51, v55, 0, v8);
            v35 = (unsigned __int8)(v35 + 1);
          }
          while ( v35 < *a2 );
        }
        if ( !a2[1] )
          goto LABEL_49;
        v38 = (char *)&byte_803BA10[2 * a2[1]];
        v39 = (unsigned __int8)v38[478];
        v51 = v38[479] + v34;
        if ( v39 )
          v40 = (char *)&unk_804C8C0 + 8 * v39;
        else
          v40 = (char *)&unk_804C96C;
        v55[0] = (int)v40;
        break;
      case 5:
        v51 = *a1 - 119;
        v52 = a1[1];
        v53 = a1[2];
        v54 = a1[3];
        v55[0] = (int)&unk_804CA34;
        sub_803A74A(&v51, v55, 0, a4);
        v51 = *a1 - 126;
        v52 = a1[1] + 10;
        v42 = v51 + 10;
        if ( *a2 )
        {
          v43 = 0;
          do
          {
            v44 = (char *)&byte_803BA10[2 * v43];
            v45 = (unsigned __int8)v44[600];
            v51 = v44[601] + v42;
            v55[0] = (int)&unk_804CA40 + 8 * v45;
            sub_803A74A(&v51, v55, 0, v41);
            v43 = (unsigned __int8)(v43 + 1);
          }
          while ( v43 < *a2 );
        }
        goto LABEL_49;
      case 6:
        v51 = *a1 - 119;
        v52 = a1[1];
        v53 = a1[2];
        v54 = a1[3];
        v55[0] = (int)&unk_804CB08;
        sub_803A74A(&v51, v55, 0, a4);
        v51 = *a1 - 126;
        v52 = a1[1] + 10;
        v47 = v51 + 10;
        if ( *a2 )
        {
          v48 = 0;
          do
          {
            v49 = (char *)&byte_803BA10[2 * v48];
            v50 = (unsigned __int8)v49[720];
            v51 = v49[721] + v47;
            v55[0] = (int)&unk_804CB14 + 8 * v50;
            sub_803A74A(&v51, v55, 0, v46);
            v48 = (unsigned __int8)(v48 + 1);
          }
          while ( v48 < *a2 );
        }
        goto LABEL_49;
      default:
        goto LABEL_49;
    }
    sub_803A74A(&v51, v55, 0, v8);
  }
LABEL_49:
  JUMPOUT(0x803E2B8);
}

