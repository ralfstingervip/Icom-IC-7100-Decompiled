// Function: sub_8065E5C @ 0x08065E5C
unsigned int __fastcall sub_8065E5C(int a1, int a2, int a3, unsigned int a4)
{
  unsigned __int8 v5[4]; // [sp+18h] [bp-18h] BYREF
  unsigned __int8 v6[4]; // [sp+1Ch] [bp-14h] BYREF
  char *v7; // [sp+20h] [bp-10h]
  char v8; // [sp+24h] [bp-Ch]
  char v9; // [sp+25h] [bp-Bh]
  char v10; // [sp+26h] [bp-Ah]

  qmemcpy(v5, "A^H", 3);
  v5[3] = 16;
  sub_803AC5C(v5, 0, 1, a4);
  qmemcpy(v5, "Ha", 2);
  v5[2] = 16;
  v6[0] = 2;
  v8 = 4;
  v7 = (char *)&unk_8066018;
  v9 = 0;
  v10 = 0;
  sub_803A5D4(v5, v6, 0);
  qmemcpy(v5, "[a%", 3);
  v6[0] = 2;
  v9 = 2;
  v10 = 0;
  v8 = 7;
  v7 = &byte_200013B9;
  sub_8030046(&byte_200013B9, 7);
  return sub_803A5D4(v5, v6, 0);
}

