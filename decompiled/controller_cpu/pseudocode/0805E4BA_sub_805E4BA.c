// Function: sub_805E4BA @ 0x0805E4BA
void sub_805E4BA()
{
  int v0; // r4
  char *v1; // r4
  int v2; // r1
  int v3; // r1
  bool v4; // [sp+8h] [bp-20h] BYREF
  unsigned __int8 v5; // [sp+Ch] [bp-1Ch] BYREF
  char v6; // [sp+Dh] [bp-1Bh]
  char v7; // [sp+Eh] [bp-1Ah]
  char v8; // [sp+Fh] [bp-19h]
  char v9[4]; // [sp+10h] [bp-18h] BYREF
  int v10; // [sp+14h] [bp-14h]
  unsigned __int8 v11; // [sp+18h] [bp-10h]
  char v12; // [sp+19h] [bp-Fh]
  char v13; // [sp+1Ah] [bp-Eh]

  v0 = sub_802EFF2(0, 0x55u, (unsigned __int8)byte_20001361);
  sub_805E284();
  v13 = 0;
  v12 = 1;
  sub_80404A6(v9, 0, &v4);
  v1 = (char *)&unk_805E5E0 + 56 * v0;
  v11 = (unsigned __int8)sub_803071C(*(unsigned __int8 **)&v1[28 * v4 + 16]);
  v10 = *(_DWORD *)&v1[28 * v4 + 16];
  if ( (unsigned __int8)byte_20001362 == 151 )
    v2 = 41;
  else
    v2 = 42;
  v5 = 10;
  v6 = 82;
  v7 = 54;
  v8 = 23;
  sub_803AA9A(&v5, v2, (unsigned __int8 *)v9, 0, 0, 0);
  v11 = (unsigned __int8)sub_803071C(*(unsigned __int8 **)&v1[28 * v4 + 20]);
  v10 = *(_DWORD *)&v1[28 * v4 + 20];
  if ( (unsigned __int8)byte_20001362 == 152 )
    v3 = 41;
  else
    v3 = 42;
  v5 = 66;
  v6 = 82;
  v7 = 54;
  v8 = 23;
  sub_803AA9A(&v5, v3, (unsigned __int8 *)v9, 0, 0, 0);
  v11 = (unsigned __int8)sub_803071C(*(unsigned __int8 **)&v1[28 * v4 + 24]);
  v10 = *(_DWORD *)&v1[28 * v4 + 24];
  JUMPOUT(0x805E48E);
}

