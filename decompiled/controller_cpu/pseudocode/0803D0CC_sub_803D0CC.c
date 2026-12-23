// Function: sub_803D0CC @ 0x0803D0CC
void __fastcall sub_803D0CC(unsigned __int8 *a1, int a2, int a3, int a4)
{
  int v5; // r7
  bool v6; // zf
  int v7; // r5
  char v8; // r6
  char v9; // r0
  char v10; // r0
  __int16 v11; // [sp+8h] [bp-28h] BYREF
  unsigned __int8 v12; // [sp+Ch] [bp-24h] BYREF
  char v13; // [sp+Dh] [bp-23h]
  char v14; // [sp+Eh] [bp-22h]
  char v15; // [sp+Fh] [bp-21h]
  unsigned __int8 v16[4]; // [sp+10h] [bp-20h] BYREF
  int v17; // [sp+14h] [bp-1Ch]
  char v18; // [sp+18h] [bp-18h]
  char v19; // [sp+19h] [bp-17h]
  char v20; // [sp+1Ah] [bp-16h]

  v5 = a3;
  v11 = 0;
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
    v8 = 15;
    do
    {
      a1[1] = v8;
      v19 = 0;
      v16[0] = 7;
      v20 = 0;
      v17 = v5 + 6;
      sub_802FD28(v5 + 6, 3);
      v18 = v9;
      v12 = *a1 + 10;
      v13 = a1[1] + 9;
      v14 = 18;
      v15 = 12;
      sub_803A5D4(&v12, v16, 0);
      sub_80404A6(0, v16, 0);
      v19 = 0;
      v17 = v5 + 9;
      sub_802FD28(v5 + 9, 16);
      v18 = v10;
      v12 = *a1 + 30;
      v13 = a1[1] + 9;
      v14 = -124;
      sub_803E4F4(0, (unsigned __int8)v7, v16, 132, (char *)&v11 + 1, &v11);
      sub_803A65E(&v12, v16, 0, HIBYTE(v11), v11);
      ++v7;
      v8 += 28;
      v5 += 19;
    }
    while ( v7 < 4 );
  }
}

