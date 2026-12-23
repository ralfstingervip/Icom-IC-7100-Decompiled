// Function: sub_8059BFC @ 0x08059BFC
void sub_8059BFC()
{
  char v0; // r0
  char v1; // r0
  int v2; // r3
  char v3; // r0
  int v4; // [sp+8h] [bp-28h] BYREF
  char v5[4]; // [sp+Ch] [bp-24h] BYREF
  char v6[4]; // [sp+10h] [bp-20h] BYREF
  __int16 *v7; // [sp+14h] [bp-1Ch]
  char v8; // [sp+18h] [bp-18h]
  char v9; // [sp+19h] [bp-17h]
  char v10; // [sp+1Ah] [bp-16h]
  void *v11; // [sp+1Ch] [bp-14h] BYREF

  *(_WORD *)v5 = 0;
  v4 = 147347456;
  v6[0] = 2;
  sub_802FD28((int)&unk_200010E2, 20);
  v8 = v0;
  v7 = (__int16 *)&unk_200010E2;
  v9 = 0;
  v10 = 0;
  if ( &unk_200010E2 )
    sub_803A8E2((unsigned __int8 *)&v4, (unsigned __int8 *)v6, 1);
  LOWORD(v4) = 25856;
  BYTE2(v4) = 25;
  v6[0] = 2;
  v9 = 2;
  sub_802FD28((int)&word_200010F7, 2);
  v8 = v1;
  v7 = &word_200010F7;
  sub_803A5D4((unsigned __int8 *)&v4, (unsigned __int8 *)v6, 0);
  LOWORD(v4) = 25881;
  BYTE2(v4) = 12;
  v6[0] = 2;
  v9 = 0;
  v8 = 2;
  v7 = &word_200010F9;
  sub_803A5D4((unsigned __int8 *)&v4, (unsigned __int8 *)v6, 0);
  if ( byte_200010F6 < 0 )
  {
    v4 = 26115;
    v11 = &unk_804C3E4;
    sub_803A74A((unsigned __int8 *)&v4, (int *)&v11, 0, v2);
  }
  if ( (unsigned int)(unsigned __int8)word_200010FB - 1 <= 1 )
    sub_803C078(1u, 0x67u, (int)&unk_804D2C8 + 8 * (unsigned __int8)word_200010FB - 8, 0);
  qmemcpy(&v4, "7Z8", 3);
  v6[0] = 2;
  v9 = 2;
  sub_802FD28((int)&word_200010FB + 1, 10);
  v8 = v3;
  v7 = (__int16 *)((char *)&word_200010FB + 1);
  sub_803A5D4((unsigned __int8 *)&v4, (unsigned __int8 *)v6, 0);
  qmemcpy(&v4, "vZZ", 3);
  v6[0] = 2;
  v9 = 0;
  v8 = 6;
  v7 = (__int16 *)&byte_20001106;
  sub_803A5D4((unsigned __int8 *)&v4, (unsigned __int8 *)v6, 0);
  sub_80404A6(0, v6, 0);
  LOWORD(v4) = 25655;
  BYTE2(v4) = -112;
  v9 = 0;
  v8 = 16;
  v7 = (__int16 *)&unk_2000110C;
  sub_803E4F4(8, 0, (unsigned __int8 *)v6, 0x90u, &v5[1], v5);
  sub_803A65E((unsigned __int8 *)&v4, (unsigned __int8 *)v6, 0, (unsigned __int8)v5[1], v5[0]);
  sub_803C10E();
}

