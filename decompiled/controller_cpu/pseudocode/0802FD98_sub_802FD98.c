// Function: sub_802FD98 @ 0x0802FD98
unsigned int __fastcall sub_802FD98(
        unsigned int a1,
        unsigned __int8 *a2,
        unsigned __int8 a3,
        unsigned __int8 a4,
        unsigned __int8 a5,
        _BYTE *a6)
{
  unsigned int v6; // r4
  unsigned int v10; // r8
  int v11; // r9
  bool v12; // zf
  int v13; // r5
  unsigned int v14; // r0
  int v15; // r11
  int v16; // r0
  int v17; // r5
  unsigned int v18; // r4
  bool v19; // zf
  unsigned int v20; // r2
  int v21; // r11
  unsigned int v22; // r0
  bool v23; // zf
  bool v24; // zf
  bool v25; // zf
  int v27; // [sp+0h] [bp-40h]
  _BYTE v28[4]; // [sp+4h] [bp-3Ch] BYREF
  _BYTE v29[8]; // [sp+8h] [bp-38h] BYREF
  int v30; // [sp+10h] [bp-30h]
  int v31; // [sp+14h] [bp-2Ch]

  v6 = a1;
  v10 = 0;
  v27 = 0;
  v11 = 0;
  v30 = 1;
  v31 = 0;
  if ( a6 )
    *a6 = 0;
  if ( (byte_2000104D & 0x80) == 0 )
    v27 = 1;
  if ( a1 != 6 )
  {
    v12 = a1 == 7;
    if ( a1 != 7 )
      v12 = a1 == 8;
    if ( v12 || a1 == 9 )
    {
      v31 = 1;
      if ( a1 != 7 )
        v30 = 2;
    }
    while ( 1 )
    {
      if ( !a3 )
        return v10;
      v13 = 0;
      if ( v31 )
      {
        v13 = sub_8030650(a2);
        if ( v13 )
          v6 = 11;
        else
          v6 = 10;
      }
      if ( !v27 && v13 )
      {
        if ( a3 < 2u )
          goto LABEL_88;
        v14 = sub_80048F2(a2);
      }
      else
      {
        if ( !v27 || !sub_8030650(a2) )
        {
          v14 = sub_802EBA0(v6, *a2);
LABEL_26:
          v15 = 1;
          goto LABEL_30;
        }
        v14 = sub_802EBA0(v6, 0x10u);
        if ( a3 < 2u )
          goto LABEL_26;
      }
      v15 = 2;
LABEL_30:
      sub_80055A4((int)v29, v6, v14, v28);
      if ( a4 )
      {
        if ( !v27 && v13 && a4 == 1 )
          v10 = (unsigned __int16)(v10 + (v28[0] + v29[0]) * v30 / 2);
      }
      else
      {
        v10 = (unsigned __int16)(v10 + v30 * (v28[0] + v29[0]));
      }
      if ( !v11 )
      {
        if ( a6 && a5 >= v10 )
          *a6 += v15;
        else
          v11 = 1;
      }
      a2 += v15;
      a3 -= v15;
      if ( v27 || !v13 || a4 < 2u )
      {
        if ( a4 )
          --a4;
      }
      else
      {
        a4 -= 2;
      }
    }
  }
  while ( a3 )
  {
    v16 = sub_8030664(a2);
    v17 = v16;
    if ( v16 == 1 )
    {
      v18 = 11;
    }
    else if ( v16 == 2 )
    {
      v18 = 10;
    }
    else
    {
      v18 = 3;
    }
    if ( v27 )
      goto LABEL_59;
    v19 = v16 == 0;
    if ( v16 )
      v19 = v16 == 2;
    if ( v19 )
    {
LABEL_59:
      if ( !v27 || v16 != 1 )
      {
        v20 = sub_802EBA0(v18, *a2);
LABEL_63:
        v21 = 1;
        goto LABEL_67;
      }
      v20 = sub_802EBA0(v18, 0x10u);
      if ( a3 < 2u )
        goto LABEL_63;
    }
    else
    {
      if ( a3 < 2u )
      {
LABEL_88:
        v25 = v11 == 0;
        if ( !v11 )
          v25 = a4 == 0;
        if ( v25 )
          *a6 += a3;
        return v10;
      }
      v20 = sub_80048F2(a2);
    }
    v21 = 2;
LABEL_67:
    sub_80055A4((int)v29, v18, v20, v28);
    if ( !a4 )
    {
      LOWORD(v22) = v28[0] + v29[0] + (_WORD)v10;
LABEL_76:
      v10 = (unsigned __int16)v22;
      goto LABEL_77;
    }
    v23 = v27 == 0;
    if ( !v27 )
      v23 = v17 == 1;
    if ( v23 )
      v23 = a4 == 1;
    if ( v23 )
    {
      v22 = v10 + (v28[0] + v29[0]) / 2;
      goto LABEL_76;
    }
LABEL_77:
    if ( !v11 )
    {
      if ( a6 && a5 >= v10 )
        *a6 += v21;
      else
        v11 = 1;
    }
    a2 += v21;
    a3 -= v21;
    if ( v27 )
      goto LABEL_45;
    v24 = v17 == 0;
    if ( v17 )
      v24 = v17 == 2;
    if ( v24 || a4 < 2u )
    {
LABEL_45:
      if ( a4 )
        --a4;
    }
    else
    {
      a4 -= 2;
    }
  }
  return v10;
}

