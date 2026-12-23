// Function: sub_80403BE @ 0x080403BE
unsigned __int8 *__fastcall sub_80403BE(unsigned int a1, unsigned int a2)
{
  int v2; // r2
  int v3; // r3
  int v4; // r2
  int v5; // r3
  unsigned __int8 v7; // [sp+8h] [bp-10h] BYREF
  char v8; // [sp+9h] [bp-Fh]
  char v9; // [sp+Ah] [bp-Eh]
  char v10; // [sp+Bh] [bp-Dh]
  unsigned __int8 v11[4]; // [sp+Ch] [bp-Ch] BYREF
  void *v12; // [sp+10h] [bp-8h] BYREF

  v7 = -101;
  v8 = 7;
  v9 = 6;
  v10 = 113;
  sub_803A884(&v7, a1, a2 | 0x100000000LL);
  v7 = -94;
  v8 = 7;
  v9 = 29;
  v10 = 39;
  sub_803A48C(&v7, 42, v2, v3);
  sub_802FC9C(171, 0x15u, (int)&unk_80404F4, 1);
  v7 = -94;
  v8 = 51;
  v9 = 29;
  v10 = 39;
  sub_803A48C(&v7, 42, v4, v5);
  sub_802FC9C(171, 0x41u, (int)&unk_80404F8, 1);
  v11[0] = -94;
  v11[1] = 97;
  v11[2] = 29;
  v11[3] = 23;
  v12 = &unk_804BDCC;
  return sub_803AA9A(v11, 42, 0, (int *)&v12, 5, 4);
}

