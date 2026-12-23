// Function: sub_802FFD2 @ 0x0802FFD2
void __fastcall sub_802FFD2(unsigned int a1, unsigned __int8 *a2, int a3, int a4, unsigned __int8 a5, char a6)
{
  int v9; // r0
  char v10; // r5
  unsigned __int8 v11; // r0
  char v12; // r0
  _BYTE v13[32]; // [sp+8h] [bp-20h] BYREF

  sub_802FD28((int)a2, a3);
  v10 = v9;
  if ( v9 )
  {
    v11 = sub_802FD98(a1, a2, v9, 0, 0, 0);
    if ( a4 < v11 )
      v12 = 0;
    else
      v12 = a4 - v11 + 1;
    v13[0] = v12;
    sub_8004BA0(a1, (char *)a2, v10, v13, a5, a6);
  }
}

