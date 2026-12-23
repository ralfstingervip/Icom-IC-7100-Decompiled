// Function: sub_8058314 @ 0x08058314
void sub_8058314()
{
  char v0; // r0
  char v1; // r0
  char v2; // r0
  unsigned __int8 v3; // [sp+0h] [bp-20h] BYREF
  char v4; // [sp+1h] [bp-1Fh]
  __int16 v5; // [sp+2h] [bp-1Eh]
  unsigned __int8 v6[4]; // [sp+4h] [bp-1Ch] BYREF
  char *v7; // [sp+8h] [bp-18h]
  char v8; // [sp+Ch] [bp-14h]
  char v9; // [sp+Dh] [bp-13h]
  char v10; // [sp+Eh] [bp-12h]

  v3 = 0;
  v4 = 88;
  v5 = 2248;
  v6[0] = 1;
  sub_802FD28((int)&unk_200010E2, 20);
  v8 = v0;
  v7 = (char *)&unk_200010E2;
  v9 = 0;
  v10 = 0;
  sub_803A8E2(&v3, v6, 1);
  v6[0] = 1;
  v9 = 0;
  v10 = 0;
  v3 = 1;
  v4 = 90;
  v5 = 0;
  sub_802FD28((int)&byte_200010F6, 33);
  v8 = v1;
  v7 = &byte_200010F6;
  sub_803A5D4(&v3, v6, 0);
  v3 = 1;
  v4 = 102;
  v5 = 0;
  sub_802FD28((int)&unk_20001117, 33);
  v8 = v2;
  v7 = (char *)&unk_20001117;
  JUMPOUT(0x8058EC0);
}

