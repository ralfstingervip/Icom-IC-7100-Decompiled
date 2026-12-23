// Function: sub_8040C3C @ 0x08040C3C
int __fastcall sub_8040C3C(int a1, int a2, int a3)
{
  int v3; // r4
  int v4; // r5
  int v5; // r6
  int v6; // r7
  int v7; // r8
  int v8; // r9
  int v9; // r10
  int v10; // r11
  int v11; // lr
  int v12; // r1
  int v14; // [sp-48h] [bp-48h] BYREF
  int v15; // [sp-44h] [bp-44h]
  int v16; // [sp-40h] [bp-40h]
  int v17; // [sp-3Ch] [bp-3Ch]
  int v18; // [sp-38h] [bp-38h]
  int v19; // [sp-34h] [bp-34h]
  int v20; // [sp-30h] [bp-30h]
  int v21; // [sp-2Ch] [bp-2Ch]
  int v22; // [sp-24h] [bp-24h]
  int v23; // [sp-20h] [bp-20h]
  int v24; // [sp-1Ch] [bp-1Ch]
  int v25; // [sp-18h] [bp-18h]
  unsigned int v26; // [sp-14h] [bp-14h]
  int v27; // [sp-10h] [bp-10h]
  unsigned int v28; // [sp-8h] [bp-8h]
  int v29; // [sp-4h] [bp-4h]

  v28 = v11 & 0xFFFFFFFE;
  v29 = 0x1000000;
  v23 = a1;
  v24 = a2;
  v25 = a3;
  v26 = v11 & 0xFFFFFFFE;
  v27 = 0x1000000;
  v22 = -7;
  v14 = v3;
  v15 = v4;
  v16 = v5;
  v17 = v6;
  v18 = v7;
  v19 = v8;
  v20 = v9;
  v21 = v10;
  v12 = (int)*(&off_8066F70 + (unsigned __int16)word_2001344A);
  *(_DWORD *)(v12 + 12) = &v14;
  byte_20013449 = -1;
  *(_BYTE *)(v12 + 7) = 0;
  return sub_8040C7A();
}

