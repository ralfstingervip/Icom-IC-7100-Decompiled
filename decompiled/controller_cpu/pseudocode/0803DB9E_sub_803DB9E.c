// Function: sub_803DB9E @ 0x0803DB9E
void sub_803DB9E()
{
  int v0; // r4
  char v1; // r5
  _DWORD *i; // r9
  int v3; // r7
  int v4; // r0
  unsigned __int8 v5; // [sp+8h] [bp-30h] BYREF
  char v6; // [sp+9h] [bp-2Fh]
  unsigned __int8 v7; // [sp+Ah] [bp-2Eh]
  char v8; // [sp+Bh] [bp-2Dh]
  __int16 v9; // [sp+Ch] [bp-2Ch] BYREF
  _BYTE v10[2]; // [sp+Eh] [bp-2Ah] BYREF
  unsigned __int8 v11[4]; // [sp+10h] [bp-28h] BYREF
  int v12; // [sp+14h] [bp-24h]
  unsigned __int8 v13; // [sp+18h] [bp-20h]
  char v14; // [sp+19h] [bp-1Fh]
  char v15; // [sp+1Ah] [bp-1Eh]

  v9 = 0;
  v15 = 0;
  v14 = 0;
  v0 = 0;
  v1 = 7;
  for ( i = &dword_20001044; ; i = (_DWORD *)((char *)i + 50) )
  {
    v5 = 10;
    v7 = -110;
    v8 = 29;
    v6 = v1;
    sub_803E2BE(&v5, (unsigned __int8)v0);
    if ( *((unsigned __int8 *)i + 594) != 255 )
    {
      v5 = 19;
      v6 += 10;
      v7 = -124;
      v8 = 0;
      sub_80404A6(v11, 0, v10);
      if ( v11[0] == 7 )
      {
        if ( byte_8062CA5[16 * (unsigned __int8)byte_20001293 + 2] )
          v11[0] = 6;
        v3 = (unsigned __int8)(*((_BYTE *)i + 594) + *((_BYTE *)&unk_8062CA4 + 16 * (unsigned __int8)byte_20001293) + 1);
        v13 = (unsigned __int8)sub_803071C(*(unsigned __int8 **)(*(_DWORD *)&byte_8062CA5[16
                                                                                        * (unsigned __int8)byte_20001293
                                                                                        + 11]
                                                               + 4 * v3));
        v4 = *(_DWORD *)(*(_DWORD *)&byte_8062CA5[16 * (unsigned __int8)byte_20001293 + 11] + 4 * v3);
      }
      else
      {
        v13 = (unsigned __int8)sub_803071C(*(unsigned __int8 **)(*(_DWORD *)&byte_8062CA5[16
                                                                                        * (unsigned __int8)byte_20001293
                                                                                        + 11]
                                                               + 4 * *((unsigned __int8 *)i + 594)));
        v4 = *(_DWORD *)(*(_DWORD *)&byte_8062CA5[16 * (unsigned __int8)byte_20001293 + 11]
                       + 4 * *((unsigned __int8 *)i + 594));
      }
      v12 = v4;
      sub_803E4F4(12, (unsigned __int8)v0, v11, v7, (char *)&v9 + 1, &v9);
      sub_803A65E(&v5, v11, 0, HIBYTE(v9), v9);
    }
    ++v0;
    v1 += 28;
    if ( v0 >= 4 )
      JUMPOUT(0x803E600);
  }
}

