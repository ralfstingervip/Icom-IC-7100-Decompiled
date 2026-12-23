// Function: sub_803B280 @ 0x0803B280
unsigned int __fastcall sub_803B280(int a1, int a2, int a3, int a4)
{
  char v7; // r0
  int v8; // r3
  char v9; // r0
  int v11; // [sp+0h] [bp-28h] BYREF
  char v12; // [sp+4h] [bp-24h] BYREF
  char v13; // [sp+5h] [bp-23h] BYREF
  char v14; // [sp+6h] [bp-22h] BYREF
  char v15; // [sp+7h] [bp-21h] BYREF
  unsigned __int8 v16[4]; // [sp+8h] [bp-20h] BYREF
  char *v17; // [sp+Ch] [bp-1Ch]
  char v18; // [sp+10h] [bp-18h]
  char v19; // [sp+11h] [bp-17h]
  char v20; // [sp+12h] [bp-16h]
  void *v21; // [sp+14h] [bp-14h] BYREF

  v11 = 0;
  v14 = **(_BYTE **)(a2 + 4);
  v15 = *(_BYTE *)(*(_DWORD *)(a2 + 4) + 1);
  v12 = *(_BYTE *)(*(_DWORD *)(a2 + 4) + 2);
  v13 = *(_BYTE *)(*(_DWORD *)(a2 + 4) + 3);
  sub_8030046(&v14, 1);
  sub_8030046(&v15, 1);
  LOWORD(v11) = *(_WORD *)a1;
  BYTE2(v11) = 12;
  v16[0] = 2;
  sub_802FD28((int)&v14, 2);
  v18 = v7;
  v17 = &v14;
  v19 = 2;
  v20 = 0;
  sub_803A5D4((unsigned __int8 *)&v11, v16, a4);
  if ( a3 )
  {
    LOBYTE(v11) = *(_BYTE *)a1 + 12;
    BYTE1(v11) = *(_BYTE *)(a1 + 1);
    BYTE2(v11) = 3;
    v21 = &unk_804AC94;
    sub_803A74A((unsigned __int8 *)&v11, (int *)&v21, a4, v8);
  }
  sub_8030046(&v12, 1);
  sub_8030046(&v13, 1);
  LOBYTE(v11) = *(_BYTE *)a1 + 15;
  BYTE1(v11) = *(_BYTE *)(a1 + 1);
  BYTE2(v11) = 12;
  v16[0] = 2;
  sub_802FD28((int)&v12, 2);
  v18 = v9;
  v17 = &v12;
  v19 = 0;
  v20 = 0;
  return sub_803A5D4((unsigned __int8 *)&v11, v16, a4);
}

