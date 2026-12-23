// Function: sub_803EC18 @ 0x0803EC18
unsigned int __fastcall sub_803EC18(int a1, int a2, int a3)
{
  unsigned int result; // r0
  const char *v6; // r0
  unsigned __int8 v7; // r0
  unsigned __int8 v8; // r0
  const char *v9; // r0
  unsigned __int8 v10; // r0
  _DWORD *v11; // r0
  const char *v12; // r0
  unsigned __int8 v13; // r0
  unsigned __int8 v14; // [sp+0h] [bp-58h] BYREF
  char v15; // [sp+1h] [bp-57h]
  char v16; // [sp+2h] [bp-56h]
  char v17; // [sp+3h] [bp-55h]
  unsigned __int8 v18[4]; // [sp+4h] [bp-54h] BYREF
  const char *v19; // [sp+8h] [bp-50h]
  unsigned __int8 v20; // [sp+Ch] [bp-4Ch]
  char v21; // [sp+Dh] [bp-4Bh]
  char v22; // [sp+Eh] [bp-4Ah]
  _DWORD v23[18]; // [sp+10h] [bp-48h] BYREF

  result = ((int (__fastcall *)(_DWORD *, void *, int))loc_80306A8)(v23, &unk_803EE38, 56);
  if ( a3 )
  {
    v14 = 5;
    v15 = 20;
    v16 = 90;
    v17 = 12;
    v21 = 0;
    v22 = 0;
    v18[0] = a1;
    if ( a1 == 3 )
    {
      v20 = 12;
      v6 = "RX MESSAGE:";
    }
    else
    {
      v20 = 16;
      v6 = (const char *)&unk_803EE7C;
    }
    v19 = v6;
    sub_803A5D4(&v14, v18, 0);
    v14 = 15;
    v15 = 36;
    v16 = -112;
    v17 = 12;
    v21 = 0;
    v22 = 0;
    if ( byte_2000104D < 0 )
      v7 = 6;
    else
      v7 = 3;
    v18[0] = v7;
    sub_802FD28(a3 + 9, 20);
    v20 = v8;
    v19 = (const char *)(a3 + 9);
    sub_803A76A((char *)&v14, v18, 2, 1);
    v14 = 5;
    v15 = 68;
    v16 = 55;
    v17 = 12;
    v21 = 0;
    v22 = 0;
    v18[0] = a1;
    if ( a1 == 3 )
    {
      v20 = 9;
      v9 = "RX TIME:";
    }
    else
    {
      v20 = 10;
      v9 = (const char *)&unk_803EE98;
    }
    v19 = v9;
    sub_803A5D4(&v14, v18, 0);
    v14 = 15;
    v15 = 84;
    v16 = 76;
    v17 = 12;
    v21 = 0;
    v22 = 0;
    v18[0] = 3;
    sub_802FD28(a3 + 29, 10);
    v20 = v10;
    v19 = (const char *)(a3 + 29);
    sub_803A5D4(&v14, v18, 0);
    v14 = 91;
    v15 = 84;
    v16 = 35;
    v17 = 12;
    v21 = 0;
    v18[0] = a1;
    v22 = 0;
    if ( *(_BYTE *)(a3 + 39) )
    {
      v11 = &v23[*(unsigned __int8 *)(a3 + 39)];
      if ( a1 == 3 )
      {
        v20 = (unsigned __int8)sub_803071C((unsigned __int8 *)*(v11 - 1));
        v12 = (const char *)v23[*(unsigned __int8 *)(a3 + 39) - 1];
      }
      else
      {
        v20 = (unsigned __int8)sub_803071C((unsigned __int8 *)v11[6]);
        v12 = (const char *)v23[*(unsigned __int8 *)(a3 + 39) + 6];
      }
      v19 = v12;
      sub_803A5D4(&v14, v18, 0);
    }
    v14 = 15;
    v15 = 100;
    v16 = 56;
    v17 = 12;
    v21 = 0;
    v22 = 0;
    v18[0] = 3;
    sub_802FD28(a3 + 40, 8);
    v20 = v13;
    v19 = (const char *)(a3 + 40);
    return sub_803A5D4(&v14, v18, 0);
  }
  return result;
}

