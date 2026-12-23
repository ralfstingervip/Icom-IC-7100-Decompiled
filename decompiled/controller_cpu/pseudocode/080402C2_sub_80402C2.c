// Function: sub_80402C2 @ 0x080402C2
unsigned int __fastcall sub_80402C2(int a1, int a2)
{
  _BYTE v5[4]; // [sp+0h] [bp-30h] BYREF
  unsigned __int8 v6[2]; // [sp+4h] [bp-2Ch] BYREF
  _BYTE v7[2]; // [sp+6h] [bp-2Ah] BYREF
  unsigned __int8 v8[12]; // [sp+8h] [bp-28h] BYREF
  unsigned __int8 v9[4]; // [sp+14h] [bp-1Ch] BYREF
  unsigned __int8 *v10; // [sp+18h] [bp-18h]
  unsigned __int8 v11; // [sp+1Ch] [bp-14h]
  char v12; // [sp+1Dh] [bp-13h]
  char v13; // [sp+1Eh] [bp-12h]

  sub_8030648(v8, 0xAu);
  v5[0] = 0;
  sub_8040352(a1, v8, v5);
  v8[v5[0]++] = 47;
  sub_8040352(a2, v8, v5);
  v8[v5[0]] = 0;
  v6[0] = -118;
  v6[1] = 4;
  qmemcpy(v7, "3\n", sizeof(v7));
  v12 = 2;
  v13 = 0;
  v9[0] = 2;
  v11 = (unsigned __int8)sub_803071C(v8);
  v10 = v8;
  sub_8030046(v8, v11);
  return sub_803A5D4(v6, v9, 1);
}

