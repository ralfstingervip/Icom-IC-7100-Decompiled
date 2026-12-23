// Function: sub_803DCB4 @ 0x0803DCB4
unsigned int __fastcall sub_803DCB4(int a1, int a2, int a3, int a4)
{
  char v4; // r4
  _DWORD *v5; // r5
  int v6; // r6
  unsigned int result; // r0
  unsigned __int8 v8; // [sp+0h] [bp-40h] BYREF
  char v9; // [sp+1h] [bp-3Fh]
  char v10; // [sp+2h] [bp-3Eh]
  char v11; // [sp+3h] [bp-3Dh]
  unsigned __int8 v12[4]; // [sp+4h] [bp-3Ch] BYREF
  int *v13; // [sp+8h] [bp-38h]
  char v14; // [sp+Ch] [bp-34h]
  char v15; // [sp+Dh] [bp-33h]
  char v16; // [sp+Eh] [bp-32h]
  char v17; // [sp+10h] [bp-30h] BYREF
  int v18; // [sp+14h] [bp-2Ch] BYREF
  _DWORD v19[3]; // [sp+18h] [bp-28h] BYREF
  _DWORD v20[7]; // [sp+24h] [bp-1Ch] BYREF

  v12[0] = 2;
  v16 = 0;
  v4 = 7;
  v5 = &dword_20001044;
  v6 = 4;
  do
  {
    v8 = 10;
    v10 = -110;
    v11 = 29;
    v9 = v4;
    sub_803A48C(&v8, 38, a3, a4);
    v9 += 10;
    v11 = 0;
    v8 = 15;
    v10 = 13;
    v15 = 0;
    v14 = 3;
    sub_8030688(&v18, (_DWORD *)((char *)v5 + 619), 3u);
    v13 = &v18;
    sub_803A5D4(&v8, v12, 0);
    v8 = 31;
    v10 = 56;
    v15 = 2;
    v14 = 10;
    sub_8030688(v20, (_DWORD *)((char *)v5 + 622), 0xAu);
    v13 = v20;
    sub_803A5D4(&v8, v12, 0);
    v8 = 88;
    v10 = 6;
    v15 = 0;
    v14 = 1;
    v17 = *((_BYTE *)v5 + 632);
    v13 = (int *)&v17;
    sub_803A5D4(&v8, v12, 0);
    v8 = 95;
    v10 = 56;
    v15 = 2;
    v14 = 10;
    sub_8030688(v19, (_DWORD *)((char *)v5 + 633), 0xAu);
    v13 = v19;
    result = sub_803A5D4(&v8, v12, 0);
    v5 = (_DWORD *)((char *)v5 + 50);
    v4 += 28;
    --v6;
  }
  while ( v6 );
  return result;
}

