// Function: sub_805E33A @ 0x0805E33A
unsigned __int8 *sub_805E33A()
{
  int v0; // r5
  unsigned __int8 v1; // r0
  char *v2; // r5
  int v3; // r1
  bool v5; // [sp+8h] [bp-20h] BYREF
  unsigned __int8 v6[4]; // [sp+Ch] [bp-1Ch] BYREF
  unsigned __int8 v7[4]; // [sp+10h] [bp-18h] BYREF
  int v8; // [sp+14h] [bp-14h]
  unsigned __int8 v9; // [sp+18h] [bp-10h]
  char v10; // [sp+19h] [bp-Fh]
  char v11; // [sp+1Ah] [bp-Eh]

  v0 = sub_802EFF2(0, 0x55u, (unsigned __int8)byte_20001361);
  sub_805E284();
  v11 = 0;
  v10 = 1;
  sub_80404A6(0, 0, &v5);
  if ( v5 )
    v1 = 7;
  else
    v1 = 3;
  v7[0] = v1;
  v2 = (char *)&unk_805E5E0 + 56 * v0;
  v9 = (unsigned __int8)sub_803071C(*(unsigned __int8 **)&v2[28 * v5 + 20]);
  v8 = *(_DWORD *)&v2[28 * v5 + 20];
  if ( (unsigned __int8)byte_20001362 == 152 )
    v3 = 41;
  else
    v3 = 42;
  qmemcpy(v6, "{RD", 3);
  v6[3] = 23;
  return sub_803AA9A(v6, v3, v7, 0, 0, 0);
}

