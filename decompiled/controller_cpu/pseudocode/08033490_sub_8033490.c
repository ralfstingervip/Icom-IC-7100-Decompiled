// Function: sub_8033490 @ 0x08033490
int __fastcall sub_8033490(char a1, int a2, int *a3, int a4)
{
  unsigned int v4; // r4
  unsigned int v5; // r3
  int v6; // r5
  char v7; // r6
  int v8; // r4
  int v9; // r5
  int v10; // r2
  unsigned int v11; // r3
  char v12; // zf
  int v14; // r2
  unsigned int v15; // r3

  v4 = a3[1];
  v5 = a4 + v4;
  v6 = *a3;
  if ( v5 < v4 )
    ++v6;
  if ( (v6 & 1) != 0 )
    v7 = 8;
  else
    v7 = 0;
  *(_DWORD *)a2 = v5;
  *(_BYTE *)(a2 + 6) |= v7;
  v8 = (unsigned __int8)byte_20013464[0];
  if ( v6 == *a3 )
  {
    v9 = 0;
    while ( v8 )
    {
      a1 = sub_80334FA(a1);
      if ( !v12 || v11 < *(_DWORD *)v10 )
        break;
      v9 = v8;
      v8 = *(unsigned __int8 *)(v10 + 4);
    }
  }
  else
  {
    v9 = 0;
    while ( v8 )
    {
      a1 = sub_80334FA(a1);
      if ( v12 )
      {
        if ( v15 < *(_DWORD *)v14 )
          break;
      }
      v9 = v8;
      v8 = *(unsigned __int8 *)(v14 + 4);
    }
  }
  return sub_803346C(a1, v9, v8, a2);
}

