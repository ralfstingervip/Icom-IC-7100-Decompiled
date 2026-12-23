// Function: sub_805A2E8 @ 0x0805A2E8
void sub_805A2E8()
{
  char v0; // r0
  unsigned __int8 v1; // [sp+0h] [bp-20h] BYREF
  char v2; // [sp+1h] [bp-1Fh]
  char v3; // [sp+2h] [bp-1Eh]
  char v4; // [sp+3h] [bp-1Dh]
  unsigned __int8 v5[4]; // [sp+4h] [bp-1Ch] BYREF
  char *v6; // [sp+8h] [bp-18h]
  char v7; // [sp+Ch] [bp-14h]
  char v8; // [sp+Dh] [bp-13h]
  char v9; // [sp+Eh] [bp-12h]

  v1 = 0;
  v2 = 88;
  v3 = -56;
  v4 = 8;
  v5[0] = 2;
  sub_802FD28((int)&unk_200010E2, 20);
  v7 = v0;
  v6 = (char *)&unk_200010E2;
  v8 = 0;
  v9 = 0;
  if ( &unk_200010E2 )
    sub_803A8E2(&v1, v5, 1);
  v1 = 0;
  v2 = 101;
  v3 = -56;
  v8 = 0;
  v5[0] = 2;
  v7 = 24;
  v6 = &byte_200010F6;
  JUMPOUT(0x8058EC0);
}

