// Function: sub_803CECC @ 0x0803CECC
void __fastcall sub_803CECC(unsigned __int8 *a1, int a2, int a3, int a4)
{
  bool v6; // zf
  int v7; // r6
  int v8; // r7
  char v9; // r8
  int v10; // r0
  bool v11; // zf
  unsigned __int8 v12; // r1
  int v13; // r2
  bool v14; // zf
  unsigned __int8 v15; // r0
  unsigned __int8 v16; // r0
  int v17; // r5
  const char *v18; // r0
  unsigned __int8 v19; // [sp+8h] [bp-38h] BYREF
  unsigned __int8 v20; // [sp+9h] [bp-37h]
  unsigned __int8 v21; // [sp+Ah] [bp-36h]
  char v22; // [sp+Bh] [bp-35h]
  unsigned __int8 v23; // [sp+Ch] [bp-34h] BYREF
  _BYTE v24[3]; // [sp+Dh] [bp-33h] BYREF
  unsigned __int8 v25[4]; // [sp+10h] [bp-30h] BYREF
  const char *v26; // [sp+14h] [bp-2Ch]
  unsigned __int8 v27; // [sp+18h] [bp-28h]
  char v28; // [sp+19h] [bp-27h]
  int v29; // [sp+1Ch] [bp-24h] BYREF

  v29 = a2;
  v6 = a1 == 0;
  if ( a1 )
    v6 = a3 == 0;
  if ( !v6 )
  {
    sub_803A48C(a1, 38, a3, a4);
    sub_802EEAC((unsigned __int8)(*a1 + 6), 0x2Bu, (unsigned __int8)(a1[2] - 6));
    sub_802EEAC((unsigned __int8)(*a1 + 6), 0x47u, (unsigned __int8)(a1[2] - 6));
    sub_802EEAC((unsigned __int8)(*a1 + 6), 0x63u, (unsigned __int8)(a1[2] - 6));
    v7 = 0;
    v8 = a3;
    v9 = 15;
    do
    {
      v10 = *(unsigned __int8 *)(v8 + 6);
      v11 = v10 == 255;
      if ( v10 == 255 )
        v11 = *(unsigned __int8 *)(v8 + 7) == 255;
      if ( !v11 )
      {
        a1[1] = v9;
        v19 = *a1 + 9;
        v12 = a1[1] + 5;
        v20 = v12;
        v21 = 21;
        v22 = 19;
        v13 = *(unsigned __int8 *)(a3 + 15);
        v14 = v13 == v7 + 1;
        if ( v13 != v7 + 1 )
          v14 = *(unsigned __int8 *)(a3 + 14) == v7 + 1;
        if ( v14 )
        {
          sub_802FBE8(v19, v12, 21, 19, 1);
          sub_802F358((unsigned __int8)(*a1 + 11), (unsigned __int8)(a1[1] + 7), (char *)(v8 + 6), 0, 1);
        }
        else
        {
          sub_802F358((unsigned __int8)(*a1 + 11), (unsigned __int8)(a1[1] + 7), (char *)(v8 + 6), 0, 0);
        }
        v19 = *a1 + 31;
        v20 = a1[1] + 9;
        v21 = 24;
        v22 = 12;
        v25[0] = 7;
        v28 = 0;
        sub_802FD28((int)"[  ]", 5);
        v27 = v15;
        v26 = "[  ]";
        sub_803A5D4(&v19, v25, 0);
        v19 = *a1 + 37;
        v20 = a1[1] + 11;
        v21 = 12;
        v22 = 7;
        v25[0] = 1;
        v28 = 1;
        sub_802FD28(v8 + 6, 2);
        v27 = v16;
        v26 = (const char *)(v8 + 6);
        sub_803A5D4(&v19, v25, 0);
        v19 = *a1 + 59;
        v20 = a1[1] + 9;
        v21 = 102;
        v22 = 12;
        v28 = 0;
        v17 = sub_802FBA8((_BYTE *)(v8 + 6));
        sub_80404A6(v25, 0, &v29);
        if ( v25[0] == 3 )
        {
          v27 = (unsigned __int8)sub_803071C(*(unsigned __int8 **)(v17 + 4));
          v18 = *(const char **)(v17 + 4);
        }
        else
        {
          if ( *(_BYTE *)v17 )
            v25[0] = 6;
          v27 = (unsigned __int8)sub_803071C(*(unsigned __int8 **)(v17 + 8));
          v18 = *(const char **)(v17 + 8);
        }
        v26 = v18;
        sub_803E4F4(0, (unsigned __int8)v7, v25, v21, v24, &v23);
        sub_803A65E(&v19, v25, 0, v24[0], v23);
      }
      ++v7;
      v9 += 28;
      v8 += 2;
    }
    while ( v7 < 4 );
  }
}

