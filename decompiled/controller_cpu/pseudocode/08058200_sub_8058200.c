// Function: sub_8058200 @ 0x08058200
void sub_8058200()
{
  int v0; // r6
  char v1; // r0
  _DWORD *v2; // r5
  int v3; // r7
  int v4; // r0
  char v5; // r0
  char v6; // r0
  unsigned __int8 v7; // [sp+0h] [bp-28h] BYREF
  char v8; // [sp+1h] [bp-27h]
  char v9; // [sp+2h] [bp-26h]
  char v10; // [sp+3h] [bp-25h]
  int v11; // [sp+4h] [bp-24h] BYREF
  char *v12; // [sp+8h] [bp-20h]
  char v13; // [sp+Ch] [bp-1Ch]
  char v14; // [sp+Dh] [bp-1Bh]
  char v15; // [sp+Eh] [bp-1Ah]

  v0 = 34;
  v7 = -105;
  v8 = 105;
  v9 = 46;
  v10 = 21;
  LOBYTE(v11) = 0;
  v12 = &byte_200010F7;
  sub_802FD28((int)&byte_200010F7, 8);
  v13 = v1;
  v15 = 0;
  if ( &byte_200010F7 )
  {
    if ( byte_200010F6 == 1 )
    {
      v2 = &dword_20001044;
      v3 = 8;
      do
      {
        sub_802E3E8();
        v4 = 9;
        if ( *((_BYTE *)v2 + 179) == 46 )
          v4 = 2;
        v0 += v4 + 2;
        v2 = (_DWORD *)((char *)v2 + 1);
        --v3;
      }
      while ( v3 );
    }
    else if ( !byte_200010F6 )
    {
      v7 = 34;
      v8 = 95;
      v9 = 9;
      v10 = 13;
      LOBYTE(v11) = 0;
      v12 = &byte_200010F7;
      sub_802FD28((int)&byte_200010F7, 8);
      v13 = v5;
      v15 = 2;
      v14 = 34;
      sub_803B1EC((int)&v7, &v11);
      sub_802ED60(134, 100, 0);
    }
  }
  v7 = 0;
  v8 = 103;
  v9 = -56;
  v10 = 8;
  LOBYTE(v11) = 2;
  sub_802FD28((int)&unk_200010E2, 20);
  v13 = v6;
  v12 = (char *)&unk_200010E2;
  v14 = 1;
  v15 = 0;
  sub_803A8E2(&v7, (unsigned __int8 *)&v11, 3);
  JUMPOUT(0x8058FC8);
}

