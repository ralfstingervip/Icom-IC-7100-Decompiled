// Function: sub_803CA42 @ 0x0803CA42
unsigned int sub_803CA42()
{
  int v0; // r3
  unsigned __int8 v1; // r0
  char *v2; // r0
  unsigned int v3; // r0
  unsigned int v4; // r5
  unsigned int v5; // r0
  unsigned int v6; // r6
  unsigned __int8 v7; // r0
  char *v8; // r0
  unsigned __int8 v9; // r0
  int v10; // r0
  char *v11; // r0
  unsigned __int8 v12; // r0
  unsigned __int8 v13; // r0
  unsigned __int8 v15; // [sp+8h] [bp-48h] BYREF
  char v16; // [sp+9h] [bp-47h]
  __int16 v17; // [sp+Ah] [bp-46h]
  __int16 v18; // [sp+Ch] [bp-44h] BYREF
  unsigned __int8 v19[2]; // [sp+Eh] [bp-42h] BYREF
  unsigned __int8 v20[4]; // [sp+10h] [bp-40h] BYREF
  char *v21; // [sp+14h] [bp-3Ch]
  unsigned __int8 v22; // [sp+18h] [bp-38h]
  char v23; // [sp+19h] [bp-37h]
  char v24; // [sp+1Ah] [bp-36h]
  void *v25; // [sp+1Ch] [bp-34h] BYREF
  int v26[2]; // [sp+20h] [bp-30h] BYREF
  _DWORD v27[10]; // [sp+28h] [bp-28h] BYREF

  v18 = 0;
  sub_80404A6(0, v19, 0);
  v15 = 5;
  v16 = 17;
  v17 = 3104;
  v20[0] = 7;
  v23 = 0;
  v24 = 0;
  v22 = 5;
  v21 = &byte_20001075;
  sub_803A5D4(&v15, v20, 0);
  if ( byte_20001074 < 0 )
  {
    v15 = 83;
    v16 = 17;
    v17 = 0;
    v25 = &unk_804CD7C;
    sub_803A74A(&v15, (int *)&v25, 0, v0);
  }
  if ( (byte_20001074 & 0x40) != 0 )
  {
    v15 = 107;
    v16 = 17;
    v17 = 0;
    v25 = &unk_804CD84;
    sub_803A74A(&v15, (int *)&v25, 0, v0);
  }
  if ( (byte_20001074 & 0x20) != 0 )
  {
    v15 = -126;
    v16 = 18;
    v17 = 2579;
    v20[0] = 2;
    v23 = 0;
    v22 = 5;
    v21 = "(UP)";
    sub_803A5D4(&v15, v20, 0);
  }
  v15 = 15;
  v16 = 32;
  v17 = 3216;
  v23 = 0;
  sub_8030648(v27, 0x18u);
  sub_8030648(v26, 6u);
  if ( byte_2000107A == 1 )
  {
    v20[0] = 3;
    sub_802FD28((int)&byte_2000108D, 13);
    v22 = v1;
    v2 = &byte_2000108D;
  }
  else
  {
    v20[0] = v19[0];
    sub_802FD28((int)&byte_2000107B, 18);
    v4 = v3;
    sub_8030688(v27, (int *)&byte_2000107B, v3);
    sub_802FD28((int)&byte_20001095, 5);
    v6 = v5;
    sub_8030688(v26, (int *)&byte_20001095, v5);
    if ( sub_8040ECC("     ", v26, 5) )
      sub_8030688((_DWORD *)((char *)v27 + v4), v26, v6);
    v22 = (unsigned __int8)sub_803071C((unsigned __int8 *)v27);
    v2 = (char *)v27;
  }
  v21 = v2;
  sub_803E4F4(0, 0, v20, (unsigned __int8)v17, (char *)&v18 + 1, &v18);
  sub_803A65E(&v15, v20, 0, HIBYTE(v18), v18);
  v15 = 21;
  v16 = 45;
  v17 = 3084;
  v20[0] = 7;
  v23 = 0;
  v22 = 3;
  v21 = (char *)byte_803CE98;
  sub_8004F70(byte_803CE98, &v15, 45, 7, 0);
  v15 = 33;
  v16 = 45;
  v17 = 3198;
  v23 = 0;
  if ( byte_2000109A == 1 )
  {
    v20[0] = 3;
    sub_802FD28((int)&unk_200010AD, 13);
    v22 = v7;
    v8 = (char *)&unk_200010AD;
  }
  else
  {
    v20[0] = v19[0];
    sub_802FD28((int)&unk_2000109B, 18);
    v22 = v9;
    v8 = (char *)&unk_2000109B;
  }
  v21 = v8;
  sub_803E4F4(0, 1, v20, (unsigned __int8)v17, (char *)&v18 + 1, &v18);
  sub_803A65E(&v15, v20, 0, HIBYTE(v18), v18);
  v10 = ((unsigned __int8)byte_20001074 >> 3) & 3;
  if ( v10 == 1 )
  {
    v15 = 15;
    v16 = 94;
    v17 = 3096;
    v20[0] = 7;
    v23 = 0;
    v22 = 5;
    v21 = "RPT:";
    sub_803A5D4(&v15, v20, 0);
    v15 = 41;
    v16 = 94;
    v17 = 3192;
    v23 = 0;
    if ( byte_200010BA )
    {
      v20[0] = 3;
      v22 = 13;
      v11 = (char *)&unk_200010CD;
    }
    else
    {
      v20[0] = v19[0];
      v22 = 18;
      v11 = (char *)&unk_200010BB;
    }
    v21 = v11;
    sub_803E4F4(0, 2, v20, (unsigned __int8)v17, (char *)&v18 + 1, &v18);
    sub_803A65E(&v15, v20, 0, HIBYTE(v18), v18);
  }
  else if ( v10 == 2 )
  {
    v15 = 15;
    v16 = 94;
    v17 = 3096;
    v20[0] = 7;
    v23 = 0;
    v22 = 5;
    v21 = "FRQ:";
    sub_803A5D4(&v15, v20, 0);
    v15 = 41;
    v16 = 94;
    v17 = 3144;
    v20[0] = 3;
    v23 = 2;
    v22 = 10;
    v21 = (char *)&unk_200010DA;
    sub_803A5D4(&v15, v20, 0);
  }
  v15 = 15;
  v16 = 63;
  v17 = 3216;
  v23 = 0;
  if ( byte_2000104D < 0 )
    v12 = 6;
  else
    v12 = 3;
  v20[0] = v12;
  sub_802FD28((int)&unk_200010E4, 20);
  v22 = v13;
  v21 = (char *)&unk_200010E4;
  sub_803A76A((char *)&v15, v20, 2, 1);
  v15 = 15;
  v16 = 113;
  v17 = 3202;
  v20[0] = 3;
  v23 = 0;
  v22 = 18;
  v21 = &byte_200010F8;
  return sub_803A5D4(&v15, v20, 0);
}

