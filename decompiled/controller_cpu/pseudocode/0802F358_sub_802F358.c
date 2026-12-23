// Function: sub_802F358 @ 0x0802F358
int __fastcall sub_802F358(unsigned int a1, unsigned int a2, char *a3, int a4, int a5)
{
  unsigned __int8 v9; // r4
  int v10; // r1
  int result; // r0
  int v12; // r10
  char *v13; // r0
  int v14; // r2
  bool v15; // cf
  unsigned __int8 v16; // r5
  unsigned __int8 v17; // r6
  int v18; // r0
  int v19; // r0
  char v20; // [sp+8h] [bp-28h] BYREF
  char v21; // [sp+9h] [bp-27h] BYREF
  char v22[38]; // [sp+Ah] [bp-26h] BYREF

  v9 = a1 - 1;
  v20 = a1 - 1;
  v21 = a1 + 2;
  v10 = 0;
  result = (unsigned __int8)a3[1] - 33;
  v12 = (unsigned __int8)result;
  if ( (unsigned __int8)result < 0x60u )
  {
    v13 = (char *)&unk_802F5A0 + 8 * (unsigned __int8)result;
    if ( *((_DWORD *)v13 + 1) && *a3 == 47 )
    {
      sub_8004596((int)v13, a1, a2, a5);
      v10 = 1;
    }
    result = (int)&unk_802F8A0 + 8 * v12;
    if ( *(_DWORD *)(result + 4) )
    {
      v14 = (unsigned __int8)*a3;
      if ( v14 == 92 )
        goto LABEL_10;
      v15 = (unsigned int)(v14 - 65) >= 0x1A;
      if ( (unsigned int)(v14 - 65) >= 0x1A )
        v15 = (unsigned int)(v14 - 48) >= 0xA;
      if ( !v15 )
      {
LABEL_10:
        sub_8004596(result, a1, a2, a5);
        result = (unsigned __int8)*a3;
        if ( result != 92 )
        {
          v16 = a2 - 1;
          v17 = a2 - 1;
          sub_803005E(v9, v17, 7, 8);
          if ( a5 == 1 )
          {
            sub_802FBE8(v9, v17, 7, 8, 1);
            return sub_8004BA0(1, a3, 1, &v20, v16, 1);
          }
          else
          {
            return sub_8004BA0(1, a3, 1, &v20, v16, a5);
          }
        }
        return result;
      }
    }
    if ( v10 )
      return result;
  }
  if ( a4 )
  {
    sub_8004596((int)&unk_802FBA0, v9, (unsigned __int8)(a2 + 1), a5);
    v18 = (unsigned __int8)*a3;
    if ( (unsigned int)(v18 - 33) >= 0x5E )
      LOBYTE(v18) = 32;
    v22[0] = v18;
    v19 = (unsigned __int8)a3[1];
    if ( (unsigned int)(v19 - 33) >= 0x5E )
      LOBYTE(v19) = 32;
    v22[1] = v19;
    return sub_8004BA0(1, v22, 2, &v21, a2 + 4, a5);
  }
  return result;
}

