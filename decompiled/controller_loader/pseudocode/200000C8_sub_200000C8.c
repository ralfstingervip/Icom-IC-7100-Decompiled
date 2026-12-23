// Function: sub_200000C8 @ 0x200000C8
int __fastcall sub_200000C8(int a1, unsigned __int8 *a2, unsigned __int8 *a3)
{
  int v4; // r2
  unsigned int v5; // r3
  int v6; // r5
  unsigned __int8 *v7; // r6
  unsigned __int8 *v8; // r1
  unsigned __int8 *v9; // r6
  int v10; // r7
  int v11; // t1
  unsigned __int8 *v12; // r1
  int v13; // t1
  unsigned __int8 *v14; // r6
  int v15; // r7
  int v16; // t1
  unsigned __int8 *v17; // r1
  int v18; // t1
  bool v19; // zf
  int v20; // r7
  int v21; // t1
  int v22; // t1
  int v23; // r7
  int v24; // t1
  int v25; // t1
  unsigned __int8 *v26; // r6
  int v27; // r7
  int v28; // t1
  unsigned __int8 *v29; // r1
  int v30; // t1
  bool v31; // zf
  int v32; // r7
  int v33; // t1
  int v34; // t1
  int v35; // r7
  int v36; // t1
  int v37; // t1
  bool v38; // zf
  int v39; // r7
  int v40; // t1
  int v41; // t1

  v4 = 0;
  v5 = a2[3] + (a2[2] << 8) + (a2[1] << 16) + 0x8000000;
  v6 = 0;
  v7 = (unsigned __int8 *)v5;
  v8 = a2 + 4;
  while ( 1 )
  {
    v11 = *v7;
    v9 = v7 + 1;
    v10 = v11;
    v13 = *v8;
    v12 = v8 + 1;
    if ( v13 != v10 )
      break;
    v16 = *v9;
    v14 = v9 + 1;
    v15 = v16;
    v18 = *v12;
    v17 = v12 + 1;
    v19 = v18 == v15;
    if ( v18 == v15 )
    {
      v21 = *v14++;
      v20 = v21;
      v22 = *v17++;
      v19 = v22 == v20;
    }
    if ( v19 )
    {
      v24 = *v14++;
      v23 = v24;
      v25 = *v17++;
      v19 = v25 == v23;
    }
    if ( !v19 )
      break;
    v28 = *v14;
    v26 = v14 + 1;
    v27 = v28;
    v30 = *v17;
    v29 = v17 + 1;
    v31 = v30 == v27;
    if ( v30 == v27 )
    {
      v33 = *v26++;
      v32 = v33;
      v34 = *v29++;
      v31 = v34 == v32;
    }
    if ( !v31 )
      break;
    v36 = *v26;
    v7 = v26 + 1;
    v35 = v36;
    v37 = *v29;
    v8 = v29 + 1;
    v38 = v37 == v35;
    if ( v37 == v35 )
    {
      v40 = *v7++;
      v39 = v40;
      v41 = *v8++;
      v38 = v41 == v39;
    }
    if ( !v38 )
      break;
    v6 += 8;
    if ( v6 >= 128 )
      goto LABEL_19;
  }
  *a3 = 1;
LABEL_19:
  if ( v5 >= (unsigned int)off_200002BC )
  {
    if ( *a3 )
      (*(void (**)(void))(a1 + 2048))();
    return *a3;
  }
  return v4;
}

