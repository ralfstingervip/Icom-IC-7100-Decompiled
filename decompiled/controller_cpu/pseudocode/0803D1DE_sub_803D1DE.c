// Function: sub_803D1DE @ 0x0803D1DE
void __fastcall sub_803D1DE(unsigned __int8 *a1, int a2, int a3, int a4)
{
  int v5; // r7
  bool v6; // zf
  int v7; // r5
  char i; // r6
  int v9; // r0
  char v10; // r0
  char v11; // r0
  char v12; // r0
  __int16 v13; // [sp+8h] [bp-28h] BYREF
  unsigned __int8 v14; // [sp+Ch] [bp-24h] BYREF
  char v15; // [sp+Dh] [bp-23h]
  char v16; // [sp+Eh] [bp-22h]
  char v17; // [sp+Fh] [bp-21h]
  unsigned __int8 v18[4]; // [sp+10h] [bp-20h] BYREF
  int v19; // [sp+14h] [bp-1Ch]
  char v20; // [sp+18h] [bp-18h]
  char v21; // [sp+19h] [bp-17h]
  char v22; // [sp+1Ah] [bp-16h]

  v5 = a3;
  v13 = 0;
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
    for ( i = 15; ; i += 28 )
    {
      a1[1] = i;
      v9 = *(unsigned __int8 *)(v5 + 6);
      if ( !*(_BYTE *)(v5 + 6) )
        break;
      if ( v9 == 1 )
      {
        v21 = 0;
        v18[0] = 7;
        v22 = 0;
        v19 = v5 + 7;
        sub_802FD28(v5 + 7, 2);
        v20 = v11;
        v14 = *a1 + 10;
        v15 = a1[1] + 9;
        v16 = 12;
        v17 = 12;
        sub_803A5D4(&v14, v18, 0);
        sub_80404A6(0, v18, 0);
        v21 = 0;
        v19 = v5 + 9;
        sub_802FD28(v5 + 9, 16);
        v20 = v12;
        v14 = *a1 + 24;
        v15 = a1[1] + 9;
        v16 = -118;
        v17 = 12;
        sub_803E4F4(0, (unsigned __int8)v7, v18, 138, (char *)&v13 + 1, &v13);
        goto LABEL_9;
      }
LABEL_10:
      ++v7;
      v5 += 19;
      if ( v7 >= 4 )
        return;
    }
    sub_80404A6(v9, v18, 0);
    v21 = 0;
    v22 = 0;
    v19 = v5 + 9;
    sub_802FD28(v5 + 9, 16);
    v20 = v10;
    v14 = *a1 + 10;
    v15 = a1[1] + 9;
    v16 = -106;
    v17 = 12;
    sub_803E4F4(0, (unsigned __int8)v7, v18, 150, (char *)&v13 + 1, &v13);
LABEL_9:
    sub_803A65E(&v14, v18, 0, HIBYTE(v13), v13);
    goto LABEL_10;
  }
}

