// Function: sub_8004D84 @ 0x08004D84
void __fastcall sub_8004D84(int a1, char *a2, char a3, unsigned __int8 *a4, unsigned __int8 a5, char a6)
{
  unsigned __int8 *v7; // r8
  unsigned __int8 v8; // r6
  char v10; // r5
  bool v11; // zf
  int v12; // r9
  int v13; // r11
  unsigned int v14; // r11
  int v15; // r0
  unsigned __int8 v16; // r2
  unsigned __int8 v17; // r0
  int v18; // r0
  int v19; // r5
  int v20; // r4
  unsigned int v21; // r9
  int v22; // r9
  int v23; // r0
  unsigned __int8 v24; // r2
  _BYTE v25[4]; // [sp+10h] [bp-38h] BYREF
  unsigned __int8 v26[4]; // [sp+14h] [bp-34h] BYREF
  int v27; // [sp+18h] [bp-30h]
  int v28; // [sp+1Ch] [bp-2Ch]
  int v29; // [sp+20h] [bp-28h]

  v7 = (unsigned __int8 *)a2;
  v8 = a3;
  v25[0] = 0;
  v29 = 0;
  v10 = 0;
  v28 = 1;
  if ( (byte_2000104D & 0x80) == 0 )
  {
    v8 = sub_80048B4(a2, byte_20001D90, a3);
    v7 = byte_20001D90;
  }
  if ( a1 != 6 )
  {
    v11 = a1 == 7;
    if ( a1 != 7 )
      v11 = a1 == 8;
    if ( !v11 && a1 != 9 )
    {
      v10 = 2;
      goto LABEL_15;
    }
    v29 = 1;
    if ( a1 == 8 )
    {
      v10 = 1;
    }
    else
    {
      if ( a1 != 9 )
        goto LABEL_15;
      v10 = 2;
    }
    v28 = 2;
    while ( 1 )
    {
LABEL_15:
      if ( !v8 )
        goto LABEL_54;
      v12 = 0;
      if ( v29 )
      {
        v12 = sub_8030650(v7);
        if ( v12 )
        {
          a1 = 11;
          if ( v8 < 2u )
            v14 = 0xFFFF;
          else
            v14 = sub_80048F2(v7);
          sub_80055A4(v26, 11, v14, v25);
          if ( v14 == 0xFFFF )
            goto LABEL_29;
          goto LABEL_25;
        }
        a1 = 10;
      }
      v13 = sub_802EBA0(a1, *v7);
      sub_80055A4(v26, a1, v13, v25);
      if ( v13 == 255 )
        goto LABEL_29;
LABEL_25:
      if ( v27 )
      {
        LOBYTE(v15) = 0;
        v16 = a5;
        if ( (a5 & 0x80u) != 0 )
        {
          v15 = -(char)a5;
          v16 = 0;
        }
        sub_80045D4(v26, *a4, v16, 0, 0, v15, v10, a6);
      }
LABEL_29:
      v17 = *a4 + v28 * (v25[0] + v26[0]);
      *a4 = v17;
      if ( v17 >= 0xC8u )
        goto LABEL_54;
      if ( v12 && v8 >= 2u )
      {
        v7 += 2;
        v8 -= 2;
      }
      else
      {
        ++v7;
        --v8;
      }
    }
  }
  while ( 1 )
  {
    if ( !v8 )
LABEL_54:
      JUMPOUT(0x8004D7E);
    v18 = sub_8030664(v7);
    v19 = v18;
    if ( v18 == 2 )
    {
      v20 = 10;
    }
    else
    {
      if ( v18 == 1 )
      {
        v20 = 11;
LABEL_39:
        if ( v8 < 2u )
          v21 = 0xFFFF;
        else
          v21 = sub_80048F2(v7);
        sub_80055A4(v26, v20, v21, v25);
        if ( v21 == 0xFFFF )
          goto LABEL_50;
        goto LABEL_46;
      }
      v20 = 3;
      if ( v18 )
        goto LABEL_39;
    }
    v22 = sub_802EBA0(v20, *v7);
    sub_80055A4(v26, v20, v22, v25);
    if ( v22 == 255 )
      goto LABEL_50;
LABEL_46:
    if ( v27 )
    {
      LOBYTE(v23) = 0;
      v24 = a5;
      if ( (a5 & 0x80u) != 0 )
      {
        v23 = -(char)a5;
        v24 = 0;
      }
      sub_80045D4(v26, *a4, v24, 0, 0, v23, 0, a6);
    }
LABEL_50:
    *a4 += v25[0] + v26[0];
    if ( *a4 >= 0xC8u )
      goto LABEL_54;
    if ( v19 == 1 && v8 >= 2u )
    {
      v7 += 2;
      v8 -= 2;
    }
    else
    {
      ++v7;
      --v8;
    }
  }
}

