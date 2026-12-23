// Function: sub_80050A6 @ 0x080050A6
int __fastcall sub_80050A6(
        int a1,
        char *a2,
        unsigned int a3,
        unsigned __int8 *a4,
        char a5,
        unsigned int a6,
        unsigned __int8 a7,
        unsigned __int8 a8,
        char a9)
{
  char *v10; // r4
  unsigned int v11; // r5
  int v12; // r8
  int result; // r0
  bool v14; // zf
  char *v15; // r9
  int v16; // r10
  unsigned int v17; // r11
  unsigned __int8 *v18; // r4
  unsigned __int8 v19; // r5
  int v20; // r6
  int v21; // r9
  int v22; // r11
  int v23; // r2
  bool v24; // zf
  unsigned int v25; // r11
  unsigned int v26; // r10
  int v27; // r11
  unsigned int v28; // r1
  int v29; // r0
  bool v30; // zf
  char *v31; // r8
  int v32; // r7
  unsigned int v33; // r9
  unsigned __int8 *v34; // r4
  unsigned __int8 v35; // r5
  unsigned __int8 v36; // r6
  int v37; // r9
  int v38; // r0
  int v39; // r8
  int v40; // r7
  unsigned int v41; // r11
  int v42; // r11
  int v43; // r2
  bool v44; // zf
  int v45; // r7
  int v46; // r11
  unsigned int v47; // r1
  int v48; // r0
  bool v49; // zf
  char v50; // [sp+10h] [bp-40h] BYREF
  char v51; // [sp+11h] [bp-3Fh]
  unsigned __int8 v52; // [sp+12h] [bp-3Eh]
  unsigned __int8 v53; // [sp+13h] [bp-3Dh]
  unsigned __int8 v54[4]; // [sp+14h] [bp-3Ch] BYREF
  int v55; // [sp+18h] [bp-38h]
  int v56; // [sp+1Ch] [bp-34h]
  int v57; // [sp+20h] [bp-30h]
  int v58; // [sp+24h] [bp-2Ch]
  _BYTE *v59; // [sp+28h] [bp-28h]

  v59 = a4;
  v10 = a2;
  v11 = a3;
  v50 = 0;
  v57 = *a4;
  v58 = 0;
  v52 = 0;
  v12 = 0;
  v51 = 0;
  v56 = 1;
  result = (unsigned __int8)byte_2000104D << 24;
  if ( (byte_2000104D & 0x80) == 0 )
  {
    result = sub_80048B4(a2, byte_20001D90, a3);
    v11 = result;
    v10 = byte_20001D90;
  }
  if ( a1 == 6 )
  {
    if ( a6 >= v11 )
      return result;
    v31 = v10;
    v32 = 0;
    if ( a6 )
    {
      v33 = a6;
LABEL_59:
      result = sub_8030664(v31);
      if ( result == 1 )
        v32 = 1;
      while ( 1 )
      {
        ++v31;
        if ( !--v33 )
          break;
        if ( !v32 )
          goto LABEL_59;
        v32 = 0;
      }
      if ( v32 )
      {
        v34 = (unsigned __int8 *)&v10[a6 - 1];
        v35 = v11 - a6 + 1;
        result = 1;
        v51 = 1;
        goto LABEL_67;
      }
    }
    v34 = (unsigned __int8 *)&v10[a6];
    v35 = v11 - a6;
    while ( 1 )
    {
LABEL_67:
      if ( !v35 )
        return result;
      v52 = 0;
      v36 = 0;
      v37 = 0;
      v38 = sub_8030664(v34);
      v39 = v38;
      if ( v38 == 2 )
        break;
      if ( v38 == 1 )
      {
        v40 = 11;
      }
      else
      {
        v40 = 3;
        if ( !v38 )
          goto LABEL_75;
      }
      if ( v35 < 2u )
        v41 = 0xFFFF;
      else
        v41 = sub_80048F2(v34);
      sub_80055A4(v54, v40, v41, &v50);
      v44 = v41 == 0xFFFF;
LABEL_78:
      if ( !v44 && v55 )
        v37 = 1;
      v45 = v54[0];
      if ( v51 )
      {
        v45 = v54[0] >> 1;
        v52 = v54[0] >> 1;
        v51 = 0;
      }
      v46 = a8 + v57;
      v47 = (unsigned __int8)*v59;
      LOBYTE(v48) = v45 + v47;
      if ( v46 < (int)(v45 + v47) )
      {
        result = a7;
        if ( !a7 )
          return result;
        v43 = a8;
        LOBYTE(v48) = a8 + v57 - v47;
        LOBYTE(v45) = v48;
        v36 = v48;
      }
      v49 = v37 == 0;
      if ( v37 )
      {
        LOBYTE(v48) = 0;
        v43 = a5;
        v49 = v55 == 0;
      }
      if ( !v49 )
      {
        if ( v43 < 0 )
        {
          v48 = -v43;
          LOBYTE(v43) = 0;
        }
        sub_80045D4(v54, v47, (unsigned __int8)v43, v52, v36, v48, 0, a9);
      }
      *v59 += v50 + v45;
      result = (unsigned __int8)*v59;
      if ( result >= v46 || (unsigned int)result >= 0xC8 )
        return result;
      if ( v39 == 1 && v35 >= 2u )
      {
        v34 += 2;
        v35 -= 2;
      }
      else
      {
        ++v34;
        --v35;
      }
    }
    v40 = 10;
LABEL_75:
    v42 = sub_802EBA0(v40, *v34);
    sub_80055A4(v54, v40, v42, &v50);
    v44 = v42 == 255;
    goto LABEL_78;
  }
  if ( a6 < v11 )
  {
    v14 = a1 == 7;
    if ( a1 != 7 )
      v14 = a1 == 8;
    if ( v14 || a1 == 9 )
    {
      v15 = v10;
      v16 = 0;
      result = 1;
      v58 = 1;
      if ( a1 != 7 )
      {
        result = 2;
        v56 = 2;
        if ( a1 == 8 )
          result = 1;
        v52 = result;
      }
      if ( a6 )
      {
        v17 = a6;
LABEL_16:
        result = sub_8030650(v15);
        v12 = result;
        if ( result )
          v16 = 1;
        while ( 1 )
        {
          ++v15;
          if ( !--v17 )
            break;
          if ( !v16 )
            goto LABEL_16;
          v16 = 0;
        }
        if ( v16 )
        {
          v18 = (unsigned __int8 *)&v10[a6 - 1];
          v19 = v11 - a6 + 1;
          result = 1;
          v51 = 1;
          goto LABEL_24;
        }
      }
    }
    v18 = (unsigned __int8 *)&v10[a6];
    v19 = v11 - a6;
LABEL_24:
    while ( v19 )
    {
      v53 = 0;
      LOBYTE(v20) = 0;
      v21 = 0;
      if ( v58 )
      {
        v12 = sub_8030650(v18);
        if ( v12 )
          a1 = 11;
        else
          a1 = 10;
        v50 *= (_BYTE)v56;
      }
      if ( v12 )
      {
        if ( v19 < 2u )
          v25 = 0xFFFF;
        else
          v25 = sub_80048F2(v18);
        sub_80055A4(v54, a1, v25, &v50);
        v24 = v25 == 0xFFFF;
      }
      else
      {
        v22 = sub_802EBA0(a1, *v18);
        sub_80055A4(v54, a1, v22, &v50);
        v24 = v22 == 255;
      }
      if ( !v24 && v55 )
        v21 = 1;
      v26 = (unsigned __int8)(v54[0] * v56);
      if ( v51 )
      {
        v53 = v54[0] >> 1;
        v26 >>= 1;
        v51 = 0;
      }
      v27 = a8 + v57;
      v28 = (unsigned __int8)*v59;
      LOBYTE(v29) = v26 + v28;
      if ( v27 < (int)(v26 + v28) )
      {
        result = a7;
        if ( !a7 )
          return result;
        LOBYTE(v29) = a8 + v57 - v28;
        LOBYTE(v26) = v29;
        v23 = v56;
        v20 = (unsigned __int8)v29 / v56;
      }
      v30 = v21 == 0;
      if ( v21 )
      {
        LOBYTE(v29) = 0;
        v23 = a5;
        v30 = v55 == 0;
      }
      if ( !v30 )
      {
        if ( v23 < 0 )
        {
          v29 = -v23;
          LOBYTE(v23) = 0;
        }
        sub_80045D4(v54, v28, (unsigned __int8)v23, v53, v20, v29, v52, a9);
      }
      *v59 += v50 + v26;
      result = (unsigned __int8)*v59;
      if ( result >= v27 || (unsigned int)result >= 0xC8 )
        break;
      if ( v12 && v19 >= 2u )
      {
        v18 += 2;
        v19 -= 2;
      }
      else
      {
        ++v18;
        --v19;
      }
    }
  }
  return result;
}

