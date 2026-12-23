// Function: sub_8040234 @ 0x08040234
void __fastcall sub_8040234(unsigned int a1, unsigned int a2)
{
  int v2; // r2
  int v3; // r3
  int v4; // r2
  int v5; // r3
  unsigned __int8 v6; // [sp+8h] [bp-10h] BYREF
  char v7; // [sp+9h] [bp-Fh]
  char v8; // [sp+Ah] [bp-Eh]
  char v9; // [sp+Bh] [bp-Dh]
  char v10; // [sp+Ch] [bp-Ch]

  v6 = -92;
  v7 = 15;
  v8 = 6;
  v9 = 113;
  sub_803A884(&v6, a1, a2 | 0x100000000LL);
  v6 = -85;
  v7 = 15;
  v8 = 29;
  v9 = 39;
  sub_803A48C(&v6, 42, v2, v3);
  sub_802FC9C(180, 0x1Du, (int)&unk_80404F4, 1);
  v6 = -85;
  v7 = 59;
  v8 = 29;
  v9 = 39;
  sub_803A48C(&v6, 42, v4, v5);
  sub_802FC9C(180, 0x49u, (int)&unk_80404F8, 1);
  v10 = -85;
  JUMPOUT(0x804044A);
}

