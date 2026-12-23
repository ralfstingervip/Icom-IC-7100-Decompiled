// Function: sub_80332A0 @ 0x080332A0
int __fastcall sub_80332A0(int a1)
{
  int v2; // r5
  int i; // r6
  int v4; // r8
  int v5; // r0
  int v6; // r7
  int v7; // r0
  int v8; // r1
  bool v9; // zf
  _BYTE *v10; // r0

  v2 = 0;
  for ( i = 1; *(unsigned __int8 *)(a1 + 26) >= i; i = (unsigned __int8)(i + 1) )
  {
    v4 = *(unsigned __int8 *)(*(_DWORD *)(a1 + 16) + 2 * i);
    if ( v4 != i )
    {
      v5 = *(_DWORD *)(*(_DWORD *)(a1 + 4) + 4 * v4);
      v6 = *(unsigned __int8 *)(v5 + 16);
      if ( !*(_BYTE *)(v5 + 16) )
        return v4;
      v7 = *(_DWORD *)(a1 + 20);
      v8 = **(unsigned __int8 **)(v7 + 4 * v6);
      v9 = v8 == 0;
      v10 = *(_BYTE **)(v7 + 4 * v6);
      if ( v8 )
        v9 = v8 == v4;
      else
        *v10 = v4;
      if ( v9 )
        return v4;
      sub_803343A(1);
      sub_8033266(v4);
      *(_BYTE *)(*(_DWORD *)(*(_DWORD *)(a1 + 20) + 4 * v4) + 6) = 34;
      *(_BYTE *)(*(_DWORD *)(*(_DWORD *)(a1 + 20) + 4 * v4) + 8) = v6;
      sub_8033282(v6, v4);
      sub_803343A(0);
    }
  }
  return v2;
}

