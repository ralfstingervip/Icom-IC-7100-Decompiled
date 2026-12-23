// Function: sub_8001348 @ 0x08001348
int sub_8001348()
{
  unsigned int v0; // r8
  unsigned int v1; // r9
  unsigned __int8 v2; // r10
  unsigned int v3; // r5
  int v4; // r4
  int v5; // r6
  unsigned __int8 v6; // r0
  unsigned __int8 v7; // r6
  bool v8; // zf
  unsigned int v9; // r11
  unsigned __int8 v10; // r6
  _BYTE *v11; // r0
  char v12; // r2
  _BYTE *v13; // r0
  int (*v14)(); // r1
  int v15; // r2
  char *v16; // r1
  char v17; // t1
  _BYTE *v18; // r0
  char v19; // t1
  char v20; // t1
  char v21; // t1
  char v22; // t1
  char v23; // t1
  char v24; // t1
  char v25; // t1
  unsigned __int8 v27; // [sp+0h] [bp-30h]
  unsigned __int8 v28[44]; // [sp+4h] [bp-2Ch] BYREF

  v0 = 2832;
  v1 = 2832;
  v2 = 0;
  v27 = 1;
  v3 = 0;
  v4 = 0;
  while ( 2 )
  {
    v5 = 200000;
    while ( 1 )
    {
      --v5;
      if ( sub_8001A40(&USART3_SR, 32) )
        break;
      sub_8001100(1);
      if ( !v5 )
        return v27;
    }
    v6 = sub_8001A38(&USART3_SR);
    v7 = v6;
    switch ( v4 )
    {
      case 0:
        if ( !v6 )
        {
          sub_8001136(0);
          v4 = 1;
        }
        continue;
      case 1:
        *(_BYTE *)(dword_20000000 + 3073) = v6;
        sub_8001136((unsigned __int8)~v6);
        v4 = 2;
        continue;
      case 2:
        *(_BYTE *)(dword_20000000 + 3072) = v6;
        *(_BYTE *)(dword_20000000 + 3073) ^= *(_BYTE *)(dword_20000000 + 3072);
        *(_BYTE *)(dword_20000000 + 3074) = 93;
        if ( sub_80012A6((_BYTE *)(dword_20000000 + 3072)) )
          goto LABEL_18;
        sub_8001136(170);
        v3 = 0;
        v4 = 3;
        continue;
      case 3:
        v28[v3] = v6;
        v3 = (unsigned __int8)(v3 + 1);
        if ( v3 < 8 )
          continue;
        v8 = ".00-000" == 0;
        if ( "0.00-000" != (char *)-1 )
          v8 = *(_BYTE *)(dword_20000000 + 3072) == 99;
        if ( !v8 )
        {
          v9 = sub_800131C(v28, 8);
          if ( v9 < sub_800131C("0.00-000", 8) )
          {
LABEL_18:
            sub_8001136(255);
            sub_8001152();
          }
        }
        sub_8001136(170);
        v4 = 4;
        continue;
      case 4:
        v2 = v6;
        v4 = 5;
        continue;
      case 5:
        v0 = dword_20000000;
        v10 = v6;
        v1 = v6 + dword_20000000 + (v2 << 8) - 1;
        sub_8001136(v2);
        sub_8001136(v10);
        v4 = 6;
        continue;
      case 6:
        v11 = (_BYTE *)(dword_20000000 + 3074);
        v12 = (*(_BYTE *)(dword_20000000 + 3074) + *(_BYTE *)(dword_20000000 + 3073)) ^ v7;
        *(_BYTE *)(dword_20000000 + 3073) = v12;
        ++*v11;
        *(_BYTE *)v0 = v12;
        if ( v0 < v1 )
        {
          ++v0;
          continue;
        }
        v27 = 0;
        v13 = (_BYTE *)(dword_20000000 + 2048);
        v14 = sub_80016C4;
        v15 = 58;
        do
        {
          v17 = *(_BYTE *)v14;
          v16 = (char *)v14 + 1;
          *v13 = v17;
          v18 = v13 + 1;
          v19 = *v16++;
          *v18++ = v19;
          v20 = *v16++;
          *v18++ = v20;
          v21 = *v16++;
          *v18++ = v21;
          v22 = *v16++;
          *v18++ = v22;
          v23 = *v16++;
          *v18++ = v23;
          v24 = *v16++;
          *v18++ = v24;
          v25 = *v16;
          v14 = (int (*)())(v16 + 1);
          *v18 = v25;
          v13 = v18 + 1;
          --v15;
        }
        while ( v15 );
        if ( (*(int (**)(void))(dword_20000000 + 2052))() )
        {
          sub_8001136(255);
          sub_8001152();
        }
        sub_8001136(170);
        return v27;
      default:
        continue;
    }
  }
}

