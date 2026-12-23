// Function: sub_802F47E @ 0x0802F47E
void __fastcall sub_802F47E(unsigned int a1, unsigned int a2, char *a3, int a4, char a5)
{
  unsigned __int8 v9; // r9
  int v10; // r1
  unsigned __int8 v11; // r0
  int v12; // r10
  unsigned __int8 *v13; // r0
  unsigned __int8 *v14; // r0
  int v15; // r2
  bool v16; // cf
  int v17; // r0
  int v18; // r0
  char v19[2]; // [sp+10h] [bp-28h] BYREF
  unsigned __int8 v20; // [sp+12h] [bp-26h] BYREF
  unsigned __int8 v21[37]; // [sp+13h] [bp-25h] BYREF

  v9 = a1 - 2;
  v21[0] = a1 - 2;
  v20 = a1 + 4;
  v10 = 0;
  v11 = a3[1] - 33;
  v12 = v11;
  if ( v11 < 0x60u )
  {
    v13 = (unsigned __int8 *)&unk_802F5A0 + 8 * v11;
    if ( *((_DWORD *)v13 + 1) && *a3 == 47 )
    {
      sub_80045D4(v13, a1, a2, 0, 0, 0, 2, 0);
      v10 = 1;
    }
    v14 = (unsigned __int8 *)&unk_802F8A0 + 8 * v12;
    if ( *((_DWORD *)v14 + 1) )
    {
      v15 = (unsigned __int8)*a3;
      if ( v15 == 92 )
        goto LABEL_10;
      v16 = (unsigned int)(v15 - 65) >= 0x1A;
      if ( (unsigned int)(v15 - 65) >= 0x1A )
        v16 = (unsigned int)(v15 - 48) >= 0xA;
      if ( !v16 )
      {
LABEL_10:
        sub_80045D4(v14, a1, a2, 0, 0, 0, 2, 0);
        if ( *a3 != 92 )
        {
          sub_803005E(v9, (unsigned __int8)(a2 - 2), 14, 16);
          sub_8004D84(1, a3, 1, v21, a2 - 2, 0);
        }
        return;
      }
    }
    if ( v10 )
      return;
  }
  if ( a4 )
  {
    sub_80045D4(byte_802FBA0, (unsigned __int8)(a1 - 1), (unsigned __int8)(a2 + 1), 0, 0, 0, 2, a5);
    v17 = (unsigned __int8)*a3;
    if ( (unsigned int)(v17 - 33) >= 0x5E )
      LOBYTE(v17) = 32;
    v19[0] = v17;
    v18 = (unsigned __int8)a3[1];
    if ( (unsigned int)(v18 - 33) >= 0x5E )
      LOBYTE(v18) = 32;
    v19[1] = v18;
    sub_8004D84(1, v19, 2, &v20, a2 + 8, 0);
  }
}

