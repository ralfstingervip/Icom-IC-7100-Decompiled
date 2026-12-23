// Function: sub_8058B68 @ 0x08058B68
void sub_8058B68()
{
  char v0; // r0
  int v1; // r0
  char v2; // r0
  char v3; // r0
  char v4[4]; // [sp+24h] [bp-1Ch] BYREF
  unsigned __int8 v5; // [sp+28h] [bp-18h] BYREF
  char *v6; // [sp+2Ch] [bp-14h]
  char v7; // [sp+30h] [bp-10h]
  char v8; // [sp+31h] [bp-Fh]
  char v9; // [sp+32h] [bp-Eh]

  v4[0] = 0;
  v4[1] = 88;
  v4[2] = -56;
  v4[3] = 8;
  v5 = 2;
  sub_802FD28((int)&unk_200010E2, 20);
  v7 = v0;
  v6 = (char *)&unk_200010E2;
  v8 = 0;
  v9 = 0;
  sub_803A8E2((unsigned __int8 *)v4, &v5, 1);
  sub_802FD28((int)&unk_200010E2, 20);
  v4[0] = sub_802FD88(2, (int)&unk_200010E2, v1, 0, 0) + 6;
  strcpy(&v4[1], "Zn");
  v5 = 2;
  sub_802FD28((int)&byte_200010F6, 20);
  v7 = v2;
  v6 = &byte_200010F6;
  v8 = 0;
  v9 = 0;
  sub_803A5D4((unsigned __int8 *)v4, &v5, 0);
  if ( byte_2000110A )
  {
    v4[0] = 88;
    v4[1] = 102;
    v4[2] = 62;
    v4[3] = 7;
    sub_803A7F6((unsigned __int8 *)v4, 0, (unsigned __int8)byte_2000110B);
  }
  strcpy(v4, "teP");
  v5 = 2;
  sub_802FD28((int)&unk_2000110C, 10);
  v7 = v3;
  v6 = (char *)&unk_2000110C;
  v8 = 2;
  v9 = 0;
  sub_803A5D4((unsigned __int8 *)v4, &v5, 0);
  sub_803C10E();
}

