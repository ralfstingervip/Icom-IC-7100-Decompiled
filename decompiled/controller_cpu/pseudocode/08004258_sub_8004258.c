// Function: sub_8004258 @ 0x08004258
void __fastcall sub_8004258(unsigned __int8 *a1, unsigned int a2, int a3, char a4, char a5)
{
  int v7; // r11
  char v9; // r8
  unsigned __int16 v10; // r0
  signed int v11; // r1
  unsigned int v12; // r2
  _BYTE *v13; // r3
  int v14; // r3
  signed int v15; // r0
  unsigned int v16; // r2
  unsigned int v17; // r1
  bool v18; // cf
  unsigned int v19; // r1
  bool v20; // cf
  int v21; // r3
  _BYTE *v22; // lr
  _BYTE *i; // r10
  unsigned int v24; // r1
  bool v25; // cf
  unsigned __int8 v26; // [sp+0h] [bp-48h]
  char v27; // [sp+1h] [bp-47h]
  int v28; // [sp+4h] [bp-44h]
  unsigned int v29; // [sp+8h] [bp-40h]
  _BYTE v30[20]; // [sp+Ch] [bp-3Ch] BYREF
  int v31; // [sp+20h] [bp-28h]

  v31 = a3;
  v28 = *a1;
  v7 = 0;
  if ( *a1 )
  {
    v9 = 8 - a4;
    v27 = 255 << (8 - a4);
    v26 = v31 - 1;
    v29 = (unsigned __int8)v31;
    do
    {
      if ( a5 == 2 )
        sub_803060C(v30, 17, 255);
      else
        sub_8030648(v30, 17);
      v10 = v7;
      v11 = (unsigned __int8)(v31 + a1[1]);
      v12 = v29;
      v13 = &v30[v29];
      while ( (int)v12 < v11 && v12 < 0x11 )
      {
        *v13++ = *(_BYTE *)(v10 + *((_DWORD *)a1 + 1));
        v10 += v28;
        ++v12;
      }
      LOBYTE(v14) = 0;
      v15 = (unsigned __int8)v31;
      if ( (_BYTE)v31 )
        v15 = v26;
      v16 = (unsigned __int8)(a1[1] + v31);
      if ( a5 )
      {
        if ( a5 == 1 )
        {
          while ( (int)v16 >= v15 )
          {
            if ( v16 < 0x11 )
            {
              v19 = (unsigned __int8)v30[v16];
              v30[v16] = v14 | (v19 >> a4);
              v14 = v19 << v9;
            }
            v20 = v16 >= 0x10;
            if ( v16 < 0x10 )
              v20 = a2 >= 0xC8;
            if ( !v20 )
              byte_20000008[200 * v16 + a2] ^= v30[v16];
            if ( !v16 )
              break;
            v16 = (unsigned __int8)(v16 - 1);
          }
        }
        else
        {
          LOBYTE(v21) = v27;
          v22 = &v30[v16];
          for ( i = &byte_20000008[200 * v16 + a2]; (int)v16 >= v15; i -= 200 )
          {
            if ( v16 < 0x11 )
            {
              v24 = (unsigned __int8)*v22;
              *v22 = v21 | (v24 >> a4);
              v21 = v24 << v9;
            }
            v25 = v16 >= 0x10;
            if ( v16 < 0x10 )
              v25 = a2 >= 0xC8;
            if ( !v25 )
              *i &= *v22;
            if ( !v16 )
              break;
            v16 = (unsigned __int8)(v16 - 1);
            --v22;
          }
        }
      }
      else
      {
        while ( (int)v16 >= v15 )
        {
          if ( v16 < 0x11 )
          {
            v17 = (unsigned __int8)v30[v16];
            v30[v16] = v14 | (v17 >> a4);
            v14 = v17 << v9;
          }
          v18 = v16 >= 0x10;
          if ( v16 < 0x10 )
            v18 = a2 >= 0xC8;
          if ( !v18 )
            byte_20000008[200 * v16 + a2] |= v30[v16];
          if ( !v16 )
            break;
          v16 = (unsigned __int8)(v16 - 1);
        }
      }
      ++v7;
      ++a2;
    }
    while ( v7 < v28 );
  }
  JUMPOUT(0x8004D7E);
}

