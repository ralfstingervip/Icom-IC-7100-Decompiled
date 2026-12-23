// Function: sub_803E6F2 @ 0x0803E6F2
void __fastcall sub_803E6F2(int a1, unsigned __int8 a2, _BYTE *a3, char *a4, const char *a5)
{
  char v9; // r0
  unsigned __int8 v10; // r0
  unsigned __int8 v11; // r0
  char v12; // r0
  unsigned __int8 v13; // r0
  unsigned __int8 v14; // r0
  unsigned __int8 v15; // [sp+8h] [bp-30h] BYREF
  char v16; // [sp+9h] [bp-2Fh]
  unsigned __int8 v17; // [sp+Ah] [bp-2Eh]
  char v18; // [sp+Bh] [bp-2Dh]
  unsigned __int8 v19[4]; // [sp+Ch] [bp-2Ch] BYREF
  const char *v20; // [sp+10h] [bp-28h]
  unsigned __int8 v21; // [sp+14h] [bp-24h]
  char v22; // [sp+15h] [bp-23h]
  char v23; // [sp+16h] [bp-22h]

  if ( a5 )
  {
    v18 = 0;
    v22 = 0;
    v23 = 0;
    v15 = 5;
    v16 = 20;
    v17 = 72;
    v19[0] = 3;
    v21 = 6;
    v20 = "CALLER";
    sub_803A5D4(&v15, v19, 0);
    v9 = sub_802FD88(v19[0], (int)v20, v21, 0, 0);
    v15 += v9;
    v16 = 20;
    v19[0] = a1;
    v21 = 1;
    v20 = (const char *)&unk_803E91C;
    v17 = sub_802FD88(a1, (int)&unk_803E91C, 1, 0, 0);
    sub_803A5D4(&v15, v19, 0);
    v15 = 15;
    v16 = 36;
    v17 = -112;
    v19[0] = 3;
    sub_802FD28((int)(a5 + 28), 13);
    v21 = v10;
    v20 = a5 + 28;
    sub_803A5D4(&v15, v19, 0);
    v15 = 15;
    v16 = 52;
    v17 = -112;
    v19[0] = a2;
    sub_802FD28((int)(a5 + 10), 18);
    v21 = v11;
    v20 = a5 + 10;
    sub_803E4F4(0, 0, v19, v17, a3, a4);
    sub_803A65E(&v15, v19, 0, (unsigned __int8)*a3, *a4);
    v15 = 5;
    v16 = 68;
    v17 = 72;
    v19[0] = 3;
    v21 = 6;
    v20 = "CALLED";
    sub_803A5D4(&v15, v19, 0);
    v12 = sub_802FD88(v19[0], (int)v20, v21, 0, 0);
    v15 += v12;
    v16 = 68;
    v19[0] = a1;
    v21 = 1;
    v20 = (const char *)&unk_803E91C;
    v17 = sub_802FD88(a1, (int)&unk_803E91C, 1, 0, 0);
    sub_803A5D4(&v15, v19, 0);
    v15 = 15;
    v16 = 84;
    v17 = -112;
    v19[0] = 3;
    sub_802FD28((int)(a5 + 60), 13);
    v21 = v13;
    v20 = a5 + 60;
    sub_803A5D4(&v15, v19, 0);
    v15 = 15;
    v16 = 100;
    v17 = -112;
    v19[0] = a2;
    sub_802FD28((int)(a5 + 42), 18);
    v21 = v14;
    v20 = a5 + 42;
    sub_803E4F4(1, 0, v19, v17, a3, a4);
    sub_803A65E(&v15, v19, 0, (unsigned __int8)*a3, *a4);
  }
  JUMPOUT(0x803E600);
}

