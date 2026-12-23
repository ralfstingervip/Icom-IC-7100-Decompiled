// Function: sub_8058ED2 @ 0x08058ED2
void sub_8058ED2()
{
  char v0; // r0
  unsigned __int8 v1; // r7
  const char *v2; // r4
  int v3; // r1
  char v4; // r0
  unsigned __int8 v5; // [sp+0h] [bp-28h] BYREF
  char v6[7]; // [sp+1h] [bp-27h] BYREF
  const char *v7; // [sp+8h] [bp-20h]
  char v8; // [sp+Ch] [bp-1Ch]
  char v9; // [sp+Dh] [bp-1Bh]
  char v10; // [sp+Eh] [bp-1Ah]

  v5 = 0;
  v6[0] = 88;
  v6[1] = -56;
  v6[2] = 8;
  v6[3] = 2;
  sub_802FD28((int)&unk_200010E2, 20);
  v8 = v0;
  v7 = (const char *)&unk_200010E2;
  v9 = 0;
  v10 = 0;
  sub_803A8E2(&v5, (unsigned __int8 *)&v6[3], 1);
  sub_803C078(0x44u, 0x65u, (int)&unk_804C088, 0);
  v1 = byte_200010F7 + 68;
  if ( byte_200010F6 )
  {
    sub_803C078(byte_200010F7 + 63, 0x5Eu, (int)&unk_804C090, 0);
    sub_803C078(v1, 0x65u, (int)&unk_804C098, 0);
  }
  v5 = -93;
  strcpy(v6, "e\"");
  v6[3] = 2;
  v9 = 1;
  v10 = 0;
  if ( byte_200010F8 == 1 )
  {
    v2 = (const char *)&unk_80592B8;
    goto LABEL_13;
  }
  if ( byte_200010F8 )
  {
    if ( byte_200010F8 == 3 )
    {
      v2 = (const char *)&unk_80592BC;
    }
    else
    {
      if ( (unsigned __int8)byte_200010F8 < 3u )
      {
        v2 = "WIDE";
        v3 = 5;
LABEL_14:
        sub_802FD28((int)v2, v3);
        v8 = v4;
        v7 = v2;
        sub_803A5D4(&v5, (unsigned __int8 *)&v6[3], 0);
        goto LABEL_15;
      }
      if ( byte_200010F8 != 4 )
        goto LABEL_15;
      v2 = (const char *)&unk_80592C0;
    }
LABEL_13:
    v3 = 4;
    goto LABEL_14;
  }
LABEL_15:
  sub_803C10E();
}

