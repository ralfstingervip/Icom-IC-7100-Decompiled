// Function: sub_803C850 @ 0x0803C850
int __fastcall sub_803C850(unsigned __int8 *a1, int a2, int a3)
{
  int result; // r0
  int v6; // r7
  bool v7; // zf
  int v8; // r5
  int v9; // r2
  int v10; // r3
  _BYTE *v11; // r0
  int v12; // r1
  int v13; // r2
  int v14; // r3
  int v15; // r2
  int v16; // r3
  _BYTE *v17; // r10
  int v18; // r7
  unsigned __int8 v19; // r5
  int v20; // r9
  unsigned __int8 v21; // r0
  int v22; // r6
  unsigned __int8 v23; // r0
  __int16 v24; // [sp+8h] [bp-28h] BYREF
  unsigned __int8 v25; // [sp+Ch] [bp-24h] BYREF
  unsigned __int8 v26; // [sp+Dh] [bp-23h]
  unsigned __int8 v27; // [sp+Eh] [bp-22h]
  unsigned __int8 v28; // [sp+Fh] [bp-21h]

  result = 0;
  v24 = 0;
  v6 = 0;
  v7 = a1 == 0;
  if ( a1 )
    v7 = a3 == 0;
  if ( !v7 )
  {
    v8 = a3 + 4;
    sub_8030648(&unk_20001B6C, 0x94u);
    sub_803A48C(a1, 38, v9, v10);
    v11 = (_BYTE *)(a3 + 4);
    v12 = 70;
    do
    {
      if ( *(_BYTE *)(v6 + v8) == 42 )
      {
        if ( *(_BYTE *)(a3 + 74) == 32 )
        {
          v13 = a3 + 1;
          v14 = 3;
          do
          {
            *((_BYTE *)&unk_20001B6C + v6) = *(_BYTE *)(v13 + 74);
            *((_BYTE *)&unk_20001B6C + v6 + 74) = 1;
            v6 = (unsigned __int8)(v6 + 1);
            ++v13;
            --v14;
          }
          while ( v14 );
        }
        else
        {
          v15 = a3;
          v16 = 4;
          do
          {
            *((_BYTE *)&unk_20001B6C + v6) = *(_BYTE *)(v15 + 74);
            *((_BYTE *)&unk_20001B6C + v6 + 74) = 1;
            v6 = (unsigned __int8)(v6 + 1);
            ++v15;
            --v16;
          }
          while ( v16 );
        }
      }
      else
      {
        *((_BYTE *)&unk_20001B6C + v6) = *v11;
        *((_BYTE *)&unk_20001B6C + v6 + 74) = 0;
        v6 = (unsigned __int8)(v6 + 1);
      }
      ++v11;
      --v12;
    }
    while ( v12 );
    v25 = *a1 + 5;
    v26 = a1[1] + 5;
    v27 = -102;
    v28 = 12;
    v17 = &unk_20001B6C;
    v18 = 0;
    v19 = 74;
    v20 = 6;
    do
    {
      sub_802FD88(3, (int)v17, 74, v27, (int)&v24);
      v21 = v24;
      if ( v19 <= (unsigned int)(unsigned __int8)v24 )
        v21 = v19;
      LOBYTE(v24) = v21;
      v22 = 0;
      if ( v21 )
      {
        do
        {
          HIBYTE(v24) = v17[v22];
          v23 = sub_802FD88(3, (int)&v24 + 1, 1, 0, 0);
          if ( *((_BYTE *)&unk_20001B6C + v18 + v22 + 74) )
          {
            sub_802FBE8(v25, v26, v23, v28, 1);
            sub_8004BA0(3, (char *)&v24 + 1, 1, &v25, v26, 1);
          }
          else
          {
            sub_8004BA0(3, (char *)&v24 + 1, 1, &v25, v26, *((_BYTE *)&unk_20001B6C + v18 + v22 + 74));
          }
          v22 = (unsigned __int8)(v22 + 1);
        }
        while ( v22 < (unsigned __int8)v24 );
      }
      v25 = *a1 + 4;
      v26 += v28 + 1;
      result = (unsigned __int8)v24;
      v17 += (unsigned __int8)v24;
      v18 = (unsigned __int8)(v24 + v18);
      v19 -= v24;
      --v20;
    }
    while ( v20 );
  }
  return result;
}

