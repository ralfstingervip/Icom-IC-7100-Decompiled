// Function: sub_8057A24 @ 0x08057A24
void sub_8057A24()
{
  char v0; // r0
  unsigned __int8 v1[4]; // [sp+0h] [bp-18h] BYREF
  unsigned __int8 v2[4]; // [sp+4h] [bp-14h] BYREF
  void *v3; // [sp+8h] [bp-10h]
  char v4; // [sp+Ch] [bp-Ch]
  char v5; // [sp+Dh] [bp-Bh]
  char v6; // [sp+Eh] [bp-Ah]

  v1[0] = 0;
  v1[1] = 103;
  v1[2] = -56;
  v1[3] = 8;
  v2[0] = 2;
  sub_802FD28((int)&unk_200010E2, 20);
  v4 = v0;
  v3 = &unk_200010E2;
  v5 = 1;
  v6 = 0;
  if ( &unk_200010E2 )
    sub_803A8E2(v1, v2, 3);
  sub_803C10E();
}

