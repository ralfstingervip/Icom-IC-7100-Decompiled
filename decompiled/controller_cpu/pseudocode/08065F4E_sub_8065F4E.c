// Function: sub_8065F4E @ 0x08065F4E
unsigned int sub_8065F4E()
{
  int v0; // r4
  char *v1; // r4
  unsigned int v2; // r3
  bool v4; // [sp+4h] [bp-1Ch] BYREF
  unsigned __int8 v5; // [sp+8h] [bp-18h] BYREF
  char v6; // [sp+9h] [bp-17h]
  unsigned __int8 v7; // [sp+Ah] [bp-16h]
  char v8; // [sp+Bh] [bp-15h]
  char v9[4]; // [sp+Ch] [bp-14h] BYREF
  int v10; // [sp+10h] [bp-10h]
  unsigned __int8 v11; // [sp+14h] [bp-Ch]
  char v12; // [sp+15h] [bp-Bh]
  char v13; // [sp+16h] [bp-Ah]

  v0 = sub_802EFF2(0, 0x16u, (unsigned __int8)byte_200013B9);
  sub_80404A6(v9, 0, &v4);
  v1 = (char *)&unk_8066044 + 8 * v0;
  v11 = (unsigned __int8)sub_803071C(*(unsigned __int8 **)&v1[4 * v4]);
  v10 = *(_DWORD *)&v1[4 * v4];
  LOBYTE(v1) = sub_802FD88((unsigned __int8)v9[0], v10, v11, 0, 0);
  v7 = (_BYTE)v1 + 17;
  v5 = (200 - (unsigned __int8)((_BYTE)v1 + 17)) / 2;
  v6 = 52;
  v8 = 24;
  sub_803AC5C(&v5, 0, 1, v2);
  v5 = (200 - v7) / 2 + 8;
  v6 = 58;
  v7 = (unsigned __int8)v1;
  v8 = 12;
  v12 = 0;
  v13 = 0;
  return sub_803A5D4(&v5, (unsigned __int8 *)v9, 0);
}

