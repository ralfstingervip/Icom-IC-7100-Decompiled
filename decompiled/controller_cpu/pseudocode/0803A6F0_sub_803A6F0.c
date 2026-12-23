// Function: sub_803A6F0 @ 0x0803A6F0
void __fastcall sub_803A6F0(int a1, char *a2, char *a3, int a4, unsigned int a5, unsigned __int8 a6)
{
  bool v6; // zf
  unsigned __int8 v7[4]; // [sp+10h] [bp-28h] BYREF
  int v8; // [sp+14h] [bp-24h] BYREF
  char v9; // [sp+18h] [bp-20h]
  char v10; // [sp+19h] [bp-1Fh]
  int v11; // [sp+1Ch] [bp-1Ch] BYREF
  char v12; // [sp+20h] [bp-18h]
  char v13; // [sp+21h] [bp-17h]

  v7[0] = 0;
  v6 = a1 == 0;
  if ( a1 )
    v6 = a2 == 0;
  if ( !v6 )
  {
    if ( a3 )
    {
      v7[0] = *(_BYTE *)a1;
      v11 = *((_DWORD *)a2 + 1);
      v13 = a2[8];
      v12 = *a2;
      v8 = *((_DWORD *)a3 + 1);
      v10 = a3[8];
      v9 = *a3;
      sub_8004FE4(&v11, (int)&v8, v7, *(char *)(a1 + 1), a5, a6, *(unsigned __int8 *)(a1 + 2), a4);
    }
  }
}

