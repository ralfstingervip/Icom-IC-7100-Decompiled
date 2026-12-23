// Function: sub_803C704 @ 0x0803C704
void __fastcall sub_803C704(unsigned __int8 *a1, int a2, unsigned __int8 *a3, int a4)
{
  int v6; // r6
  bool v7; // zf
  int v8; // r8
  unsigned __int8 *v9; // r7
  char v10; // r9
  __int16 v11; // [sp+8h] [bp-38h] BYREF
  unsigned __int8 v12[2]; // [sp+Ch] [bp-34h] BYREF
  unsigned __int8 v13; // [sp+Eh] [bp-32h]
  char v14; // [sp+Fh] [bp-31h]
  unsigned __int8 v15[4]; // [sp+10h] [bp-30h] BYREF
  int v16; // [sp+14h] [bp-2Ch]
  unsigned __int8 v17; // [sp+18h] [bp-28h]
  char v18; // [sp+19h] [bp-27h]
  char v19; // [sp+1Ah] [bp-26h]
  int v20; // [sp+1Ch] [bp-24h] BYREF

  v20 = a2;
  v6 = 0;
  v11 = 0;
  v7 = a1 == 0;
  if ( a1 )
    v7 = a3 == 0;
  if ( !v7 )
  {
    sub_803A48C(a1, 38, (int)a3, a4);
    sub_802EEAC((unsigned __int8)(*a1 + 6), 0x2Bu, (unsigned __int8)(a1[2] - 6));
    sub_802EEAC((unsigned __int8)(*a1 + 6), 0x47u, (unsigned __int8)(a1[2] - 6));
    sub_802EEAC((unsigned __int8)(*a1 + 6), 0x63u, (unsigned __int8)(a1[2] - 6));
    sub_80404A6(v15, 0, &v20);
    if ( v15[0] == 7 )
    {
      if ( byte_80559A4[0x2000 * a3[1] + 8 + 32 * *a3] )
        v15[0] = 6;
      v6 = (unsigned __int8)(byte_80559A4[0x2000 * a3[1] + 32 * *a3] + 1);
    }
    v18 = 0;
    v19 = 0;
    v8 = 0;
    v9 = a3;
    v10 = 15;
    do
    {
      a1[1] = v10;
      if ( v9[6] != 255 )
      {
        v12[0] = *a1 + 9;
        v12[1] = a1[1] + 9;
        v13 = -106;
        v14 = 0;
        v16 = *(_DWORD *)(*(_DWORD *)&byte_80559A4[0x2000 * a3[1] + 28 + 32 * *a3] + 4 * (v6 + v9[6]));
        v17 = (unsigned __int8)sub_803071C(*(unsigned __int8 **)(*(_DWORD *)&byte_80559A4[0x2000 * a3[1] + 28 + 32 * *a3]
                                                               + 4 * (v6 + v9[6])));
        sub_803E4F4(0, (unsigned __int8)v8, v15, v13, (char *)&v11 + 1, &v11);
        sub_803A65E(v12, v15, 0, HIBYTE(v11), v11);
      }
      ++v8;
      v10 += 28;
      ++v9;
    }
    while ( v8 < 4 );
  }
  JUMPOUT(0x803D0BC);
}

