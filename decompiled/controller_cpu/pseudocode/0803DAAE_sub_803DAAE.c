// Function: sub_803DAAE @ 0x0803DAAE
void __fastcall sub_803DAAE(int a1, int a2, int a3, int a4)
{
  int v4; // r4
  char v5; // r5
  _DWORD *v6; // r6
  int v7; // r0
  unsigned __int8 v8; // [sp+8h] [bp-28h] BYREF
  unsigned __int8 v9; // [sp+9h] [bp-27h] BYREF
  _BYTE v10[2]; // [sp+Ah] [bp-26h] BYREF
  unsigned __int8 v11; // [sp+Ch] [bp-24h] BYREF
  char v12; // [sp+Dh] [bp-23h]
  unsigned __int8 v13; // [sp+Eh] [bp-22h]
  char v14; // [sp+Fh] [bp-21h]
  unsigned __int8 v15[4]; // [sp+10h] [bp-20h] BYREF
  int v16; // [sp+14h] [bp-1Ch]
  unsigned __int8 v17; // [sp+18h] [bp-18h]
  char v18; // [sp+19h] [bp-17h]
  char v19; // [sp+1Ah] [bp-16h]

  v10[0] = 0;
  v9 = 0;
  v18 = 0;
  v19 = 0;
  v4 = 0;
  v5 = 7;
  v6 = &dword_20001044;
  do
  {
    v11 = 10;
    v13 = -110;
    v14 = 29;
    v12 = v5;
    sub_803A48C(&v11, 38, a3, a4);
    if ( *((unsigned __int8 *)v6 + 594) != 255 )
    {
      sub_80404A6(v15, 0, &v8);
      v7 = 16 * *((unsigned __int8 *)v6 + 594) + 134622372;
      if ( v15[0] == 7 )
      {
        if ( byte_8062CA5[16 * *((unsigned __int8 *)v6 + 594) + 1] )
          v15[0] = 6;
      }
      v11 += 5;
      v12 += 9;
      v13 = -118;
      v14 = 12;
      v17 = (unsigned __int8)sub_803071C(*(unsigned __int8 **)(v7 + 4 * v8 + 4));
      v16 = *((_DWORD *)&unk_8062CA4 + 4 * *((unsigned __int8 *)v6 + 594) + v8 + 1);
      sub_803E4F4(12, (unsigned __int8)v4, v15, v13, v10, &v9);
      sub_803A65E(&v11, v15, 0, v10[0], v9);
    }
    ++v4;
    v6 = (_DWORD *)((char *)v6 + 50);
    v5 += 28;
  }
  while ( v4 < 4 );
}

