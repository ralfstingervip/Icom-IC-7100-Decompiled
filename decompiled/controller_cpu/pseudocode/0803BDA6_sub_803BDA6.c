// Function: sub_803BDA6 @ 0x0803BDA6
unsigned int __fastcall sub_803BDA6(int a1, int a2, int a3, int a4)
{
  unsigned int v4; // r0
  int v5; // r2
  unsigned int v6; // r3
  unsigned int result; // r0
  char v8; // r0
  char v9; // r0
  char *v10; // r0
  char v11; // r0
  unsigned int v12; // r0
  int v13; // r2
  unsigned int v14; // r3
  char v15; // r0
  char v16; // r0
  char v17; // r0
  unsigned __int8 v18; // [sp+0h] [bp-18h] BYREF
  char v19; // [sp+1h] [bp-17h]
  char v20; // [sp+2h] [bp-16h]
  char v21; // [sp+3h] [bp-15h]
  unsigned __int8 v22[4]; // [sp+4h] [bp-14h] BYREF
  char *v23; // [sp+8h] [bp-10h]
  char v24; // [sp+Ch] [bp-Ch]
  char v25; // [sp+Dh] [bp-Bh]
  char v26; // [sp+Eh] [bp-Ah]

  v18 = 0;
  v19 = 20;
  v20 = -56;
  v21 = 47;
  sub_803A48C(&v18, 38, a3, a4);
  sub_802F0FA(0x1Du, 0x15u, 45);
  if ( (byte_2000107A & 0x80) == 0 )
  {
    v12 = sub_802EEAC(1u, 0x2Eu, 198);
    sub_803D34C(v12);
    v22[0] = 2;
    v26 = 0;
    result = ((unsigned __int8)byte_2000107A >> 3) & 3;
    if ( result == 1 )
    {
      v18 = 90;
      v19 = 48;
      v20 = 51;
      v21 = 18;
      sub_803ABC8(&v18, 0, v13, v14);
      v18 = 94;
      v19 = 52;
      v20 = 18;
      v21 = 0;
      v25 = 2;
      sub_802FD28((int)&byte_200010BA, 3);
      v24 = v15;
      v23 = &byte_200010BA;
      sub_803A5D4(&v18, v22, 0);
      v18 = 112;
      v19 = 52;
      v20 = 5;
      v21 = 0;
      v25 = 1;
      v24 = 1;
      v23 = (char *)&unk_803C1C0;
      sub_803A5D4(&v18, v22, 0);
      v18 = 117;
      v19 = 52;
      v20 = 18;
      v21 = 0;
      v25 = 0;
      sub_802FD28((int)&byte_200010BD, 3);
      v24 = v16;
      v10 = &byte_200010BD;
      goto LABEL_11;
    }
    if ( result != 2 )
      return result;
    v18 = 88;
    v19 = 48;
    v20 = 55;
    v21 = 18;
    sub_803ABC8(&v18, 0, v13, v14);
    v18 = 92;
    v11 = 52;
LABEL_10:
    v19 = v11;
    v20 = 45;
    v21 = 0;
    v25 = 0;
    sub_802FD28((int)&byte_200010BA, 8);
    v24 = v17;
    v10 = &byte_200010BA;
    goto LABEL_11;
  }
  v4 = sub_802EEAC(1u, 0x28u, 198);
  sub_803D6B8(v4);
  v22[0] = 2;
  v26 = 0;
  result = ((unsigned __int8)byte_2000107A >> 3) & 3;
  if ( result != 1 )
  {
    if ( result != 2 )
      return result;
    v18 = 88;
    v19 = 22;
    v20 = 55;
    v21 = 18;
    sub_803ABC8(&v18, 0, v5, v6);
    v18 = 92;
    v11 = 26;
    goto LABEL_10;
  }
  v18 = 90;
  v19 = 22;
  v20 = 51;
  v21 = 18;
  sub_803ABC8(&v18, 0, v5, v6);
  v18 = 94;
  v19 = 26;
  v20 = 18;
  v21 = 0;
  v25 = 2;
  sub_802FD28((int)&byte_200010BA, 3);
  v24 = v8;
  v23 = &byte_200010BA;
  sub_803A5D4(&v18, v22, 0);
  v18 = 112;
  v19 = 26;
  v20 = 5;
  v21 = 0;
  v25 = 1;
  v24 = 1;
  v23 = (char *)&unk_803C1C0;
  sub_803A5D4(&v18, v22, 0);
  v18 = 117;
  v19 = 26;
  v20 = 18;
  v21 = 0;
  v25 = 0;
  sub_802FD28((int)&byte_200010BD, 3);
  v24 = v9;
  v10 = &byte_200010BD;
LABEL_11:
  v23 = v10;
  return sub_803A5D4(&v18, v22, 0);
}

