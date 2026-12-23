// Function: sub_8004BA0 @ 0x08004BA0
unsigned int __fastcall sub_8004BA0(int a1, char *a2, char a3, _BYTE *a4, unsigned __int8 a5, char a6)
{
  unsigned __int8 *v7; // r5
  unsigned __int8 v8; // r6
  char v10; // r8
  unsigned int result; // r0
  bool v12; // zf
  int v13; // r9
  int v14; // r11
  unsigned int v15; // r11
  int v16; // r0
  unsigned __int8 v17; // r2
  int v18; // r0
  int v19; // r8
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
  result = (unsigned __int8)byte_2000104D << 24;
  if ( (byte_2000104D & 0x80) == 0 )
  {
    result = sub_80048B4(a2, byte_20001D90, a3);
    v8 = result;
    v7 = byte_20001D90;
  }
  if ( a1 != 6 )
  {
    v12 = a1 == 7;
    if ( a1 != 7 )
      v12 = a1 == 8;
    if ( v12 || a1 == 9 )
    {
      result = 1;
      v29 = 1;
      if ( a1 == 8 )
      {
        v10 = 1;
      }
      else
      {
        if ( a1 != 9 )
          goto LABEL_14;
        v10 = 2;
      }
      result = 2;
      v28 = 2;
    }
    while ( 1 )
    {
LABEL_14:
      if ( !v8 )
        return result;
      v13 = 0;
      if ( v29 )
      {
        v13 = sub_8030650(v7);
        if ( v13 )
        {
          a1 = 11;
          if ( v8 < 2u )
            v15 = 0xFFFF;
          else
            v15 = sub_80048F2(v7);
          sub_80055A4(v26, 11, v15, v25);
          if ( v15 == 0xFFFF )
            goto LABEL_28;
          goto LABEL_24;
        }
        a1 = 10;
      }
      v14 = sub_802EBA0(a1, *v7);
      sub_80055A4(v26, a1, v14, v25);
      if ( v14 == 255 )
        goto LABEL_28;
LABEL_24:
      if ( v27 )
      {
        LOBYTE(v16) = 0;
        v17 = a5;
        if ( (a5 & 0x80u) != 0 )
        {
          v16 = -(char)a5;
          v17 = 0;
        }
        sub_80045D4(v26, (unsigned __int8)*a4, v17, 0, 0, v16, v10, a6);
      }
LABEL_28:
      LOBYTE(result) = *a4 + v28 * (v25[0] + v26[0]);
      *a4 = result;
      result = (unsigned __int8)result;
      if ( (unsigned __int8)result >= 0xC8u )
        return result;
      if ( v13 && v8 >= 2u )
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
  while ( v8 )
  {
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
LABEL_38:
        if ( v8 < 2u )
          v21 = 0xFFFF;
        else
          v21 = sub_80048F2(v7);
        sub_80055A4(v26, v20, v21, v25);
        if ( v21 == 0xFFFF )
          goto LABEL_49;
        goto LABEL_45;
      }
      v20 = 3;
      if ( v18 )
        goto LABEL_38;
    }
    v22 = sub_802EBA0(v20, *v7);
    sub_80055A4(v26, v20, v22, v25);
    if ( v22 == 255 )
      goto LABEL_49;
LABEL_45:
    if ( v27 )
    {
      LOBYTE(v23) = 0;
      v24 = a5;
      if ( (a5 & 0x80u) != 0 )
      {
        v23 = -(char)a5;
        v24 = 0;
      }
      sub_80045D4(v26, (unsigned __int8)*a4, v24, 0, 0, v23, 0, a6);
    }
LABEL_49:
    *a4 += v25[0] + v26[0];
    result = (unsigned __int8)*a4;
    if ( result >= 0xC8 )
      return result;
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
  return result;
}

