// Function: sub_803E930 @ 0x0803E930
void __fastcall sub_803E930(int a1, unsigned __int8 a2, _BYTE *a3, char *a4, int a5)
{
  char v9; // r0
  unsigned __int8 v10; // r0
  unsigned __int8 v11; // r0
  char v12; // r0
  unsigned __int8 v13; // r0
  unsigned __int8 v14; // r0
  const char *v15; // r0
  unsigned __int8 v16; // r0
  unsigned __int8 v17[4]; // [sp+8h] [bp-30h] BYREF
  unsigned __int8 v18[4]; // [sp+Ch] [bp-2Ch] BYREF
  const char *v19; // [sp+10h] [bp-28h]
  unsigned __int8 v20; // [sp+14h] [bp-24h]
  char v21; // [sp+15h] [bp-23h]
  char v22; // [sp+16h] [bp-22h]

  if ( a5 )
  {
    v17[3] = 0;
    v21 = 0;
    v22 = 0;
    if ( (*(_BYTE *)(a5 + 9) & 0x80) != 0 )
    {
      v17[0] = 5;
      v17[1] = 20;
      v17[2] = 72;
      v18[0] = a1;
      if ( a1 == 7 )
      {
        v20 = 7;
        v15 = (const char *)&unk_803EC04;
      }
      else
      {
        v20 = 10;
        v15 = "FREQUENCY:";
      }
      v19 = v15;
      sub_803A5D4(v17, v18, 0);
      v17[0] = 15;
      qmemcpy(&v17[1], "$H", 2);
      v18[0] = 3;
    }
    else
    {
      v17[0] = 5;
      v17[1] = 20;
      v17[2] = 72;
      v18[0] = 3;
      v20 = 6;
      v19 = "RXRPT1";
      sub_803A5D4(v17, v18, 0);
      v9 = sub_802FD88(v18[0], (int)v19, v20, 0, 0);
      v17[0] += v9;
      v17[1] = 20;
      v18[0] = a1;
      v20 = 1;
      v19 = (const char *)&unk_803EBF0;
      v17[2] = sub_802FD88(a1, (int)&unk_803EBF0, 1, 0, 0);
      sub_803A5D4(v17, v18, 0);
      v17[0] = 15;
      v17[1] = 36;
      v17[2] = -112;
      v18[0] = 3;
      sub_802FD28(a5 + 29, 13);
      v20 = v10;
      v19 = (const char *)(a5 + 29);
      sub_803A5D4(v17, v18, 0);
      v17[0] = 15;
      v17[1] = 52;
      v17[2] = -112;
      v18[0] = a2;
      sub_802FD28(a5 + 11, 18);
      v20 = v11;
      v19 = (const char *)(a5 + 11);
      sub_803E4F4(0, 0, v18, v17[2], a3, a4);
      sub_803A65E(v17, v18, 0, (unsigned __int8)*a3, *a4);
      v17[0] = 5;
      qmemcpy(&v17[1], "DH", 2);
      v18[0] = 3;
      v20 = 6;
      v19 = "RXRPT2";
      sub_803A5D4(v17, v18, 0);
      v12 = sub_802FD88(v18[0], (int)v19, v20, 0, 0);
      v17[0] += v12;
      v17[1] = 68;
      v18[0] = a1;
      v20 = 1;
      v19 = (const char *)&unk_803EBF0;
      v17[2] = sub_802FD88(a1, (int)&unk_803EBF0, 1, 0, 0);
      sub_803A5D4(v17, v18, 0);
      v17[0] = 15;
      v17[1] = 84;
      v17[2] = -112;
      v18[0] = 3;
      sub_802FD28(a5 + 61, 13);
      v20 = v13;
      v19 = (const char *)(a5 + 61);
      sub_803A5D4(v17, v18, 0);
      v17[0] = 15;
      v17[1] = 100;
      v17[2] = -112;
      v18[0] = a2;
      sub_802FD28(a5 + 43, 18);
      v20 = v14;
      v19 = (const char *)(a5 + 43);
      sub_803E4F4(1, 0, v18, v17[2], a3, a4);
      sub_803A65E(v17, v18, 0, (unsigned __int8)*a3, *a4);
      qmemcpy(v17, "ME8", 3);
      v18[0] = 2;
    }
    v21 = 2;
    sub_802FD28(a5 + 74, 10);
    v20 = v16;
    v19 = (const char *)(a5 + 74);
    sub_803A5D4(v17, v18, 0);
  }
  JUMPOUT(0x803E600);
}

