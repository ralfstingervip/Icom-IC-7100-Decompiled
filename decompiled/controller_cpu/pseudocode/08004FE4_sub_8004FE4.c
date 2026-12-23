// Function: sub_8004FE4 @ 0x08004FE4
void __fastcall sub_8004FE4(
        int *a1,
        int a2,
        unsigned __int8 *a3,
        int a4,
        unsigned int a5,
        unsigned __int8 a6,
        int a7,
        int a8)
{
  int v12; // r1
  int v13; // r0
  int v14; // r0
  int v15; // r11
  int v16; // r0
  unsigned __int8 v17; // r6
  int v18; // r0
  bool v19; // zf
  int v20; // r0
  unsigned __int8 v21; // r4
  unsigned __int8 v22; // [sp+14h] [bp-2Ch]

  v22 = *a3;
  v12 = *((unsigned __int8 *)a1 + 5);
  v13 = *a1;
  if ( *((_BYTE *)a1 + 4) == 6 )
    v14 = sub_8030528(v13, v12);
  else
    v14 = sub_802FD28(v13, v12);
  v15 = v14;
  sub_80050A6(*((unsigned __int8 *)a1 + 4), *a1, v14, a3, a4, a5, a6, a7, a8);
  v16 = sub_802FD98(*((unsigned __int8 *)a1 + 4), *a1, v15, a5, 0, 0);
  if ( v16 == *a3 - v22 )
  {
    v17 = a7 - v16;
    v18 = *((unsigned __int8 *)a1 + 4);
    v19 = v18 == 4;
    if ( v18 == 4 )
      v19 = *(_BYTE *)(a2 + 4) == 7;
    if ( v19 )
      LOBYTE(a4) = a4 + 3;
    v20 = sub_8005540();
    if ( v20 )
      LOBYTE(v20) = v20 - 1;
    if ( (unsigned __int8)v20 >= a5 )
      v21 = 0;
    else
      v21 = a5 - v20;
    sub_80050A6(
      *(unsigned __int8 *)(a2 + 4),
      *(_DWORD *)a2,
      *(unsigned __int8 *)(a2 + 5),
      a3,
      (char)a4,
      v21,
      a6,
      v17,
      a8);
  }
  JUMPOUT(0x802FFCC);
}

