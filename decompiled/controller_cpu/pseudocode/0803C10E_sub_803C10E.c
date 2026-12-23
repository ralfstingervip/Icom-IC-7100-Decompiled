// Function: sub_803C10E @ 0x0803C10E
void sub_803C10E()
{
  unsigned __int8 *v0; // r4
  _DWORD *v1; // r9
  unsigned __int8 v2; // r7
  int v3; // r5
  int v4; // r1
  int v5; // r6
  bool v6; // zf
  char v7; // r0
  unsigned __int8 v8[4]; // [sp+8h] [bp-38h] BYREF
  unsigned __int8 v9[4]; // [sp+Ch] [bp-34h] BYREF
  char *v10; // [sp+10h] [bp-30h]
  char v11; // [sp+14h] [bp-2Ch]
  char v12; // [sp+15h] [bp-2Bh]
  char v13; // [sp+16h] [bp-2Ah]
  _WORD v14[20]; // [sp+18h] [bp-28h] BYREF

  strcpy((char *)v14, "34567");
  v14[3] = unk_803C1F2;
  v0 = (unsigned __int8 *)v14;
  v1 = &dword_20001044;
  v2 = 1;
  v3 = 5;
  while ( 1 )
  {
    v4 = *v0;
    if ( byte_200010DC == 18 )
    {
      v6 = v4 == (unsigned __int8)byte_200010DB;
      if ( v4 != (unsigned __int8)byte_200010DB )
        v6 = v4 - 50 == (unsigned __int8)byte_2000110E;
      if ( !v6 )
      {
LABEL_10:
        v5 = 42;
        goto LABEL_11;
      }
      v5 = 41;
    }
    else
    {
      if ( v4 != (unsigned __int8)byte_200010DB )
        goto LABEL_10;
      v5 = 41;
    }
LABEL_11:
    v8[0] = v2;
    v8[1] = 113;
    v8[2] = 38;
    v8[3] = 15;
    v9[0] = 2;
    v12 = 1;
    v13 = 0;
    sub_802FD28((int)v1 + 126, 5);
    v11 = v7;
    v10 = (char *)v1 + 126;
    sub_803AA9A(v8, v5, v9, 0, 0, 0);
    v2 += 40;
    v1 = (_DWORD *)((char *)v1 + 5);
    ++v0;
    if ( !--v3 )
      JUMPOUT(0x803DEDE);
  }
}

