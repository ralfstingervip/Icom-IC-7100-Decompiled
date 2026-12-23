// Function: sub_803E570 @ 0x0803E570
int __fastcall sub_803E570(int a1, int a2, char *a3, char *a4, int a5, _BYTE *a6, char *a7)
{
  int v7; // r7
  int v8; // r2
  unsigned __int8 v9; // r4
  unsigned __int8 v10; // r0
  int v12; // [sp+Ch] [bp-2Ch] BYREF
  char v13; // [sp+10h] [bp-28h]
  char v14; // [sp+11h] [bp-27h]
  int v15; // [sp+14h] [bp-24h] BYREF
  char v16; // [sp+18h] [bp-20h]
  char v17; // [sp+19h] [bp-1Fh]

  v15 = *((_DWORD *)a3 + 1);
  v16 = *a3;
  v17 = a3[8];
  v12 = *((_DWORD *)a4 + 1);
  v13 = *a4;
  v14 = a4[8];
  v7 = a2 + a1;
  v8 = (unsigned __int8)byte_20001E64[a2 + a1];
  v9 = a2 + a1;
  if ( v8 != byte_20001E78[a2 + a1] )
  {
    byte_20001E78[v7] = v8;
    byte_20001DDC[2 * v7] = -1;
    byte_20001DDC[2 * v7 + 1] = 0;
    sub_8005496(&v15, (int)&v12, a5, 0, v9, a6, a7);
    sub_804500C(v9, byte_20001DDC[2 * v7], 2);
  }
  v10 = sub_8045044(v9);
  return sub_8005496(&v15, (int)&v12, a5, v10, v9, a6, a7);
}

