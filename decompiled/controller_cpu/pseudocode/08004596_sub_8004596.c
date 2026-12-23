// Function: sub_8004596 @ 0x08004596
unsigned __int8 *__fastcall sub_8004596(int a1, unsigned int a2, unsigned int a3, int a4)
{
  unsigned int v4; // r4
  signed int v5; // r2
  int v7; // [sp+0h] [bp-10h]
  int v8; // [sp+0h] [bp-10h]

  v7 = a4;
  if ( *(_DWORD *)(a1 + 4) )
  {
    v4 = a3 & 7;
    v5 = a3 >> 3;
    if ( !v4 )
      return App_StartCode_08004130((unsigned __int8 *)a1, a2, v5, a4);
    if ( v4 >= 5 && (unsigned __int8)(v5 + 1) < 0xEu )
    {
      sub_8004258((unsigned __int8 *)a1, a2, (unsigned __int8)(v5 + 1), 8 - v4, a4);
      return (unsigned __int8 *)v8;
    }
    sub_80043F2((_BYTE *)a1, a2, v5, v4, a4);
  }
  return (unsigned __int8 *)v7;
}

