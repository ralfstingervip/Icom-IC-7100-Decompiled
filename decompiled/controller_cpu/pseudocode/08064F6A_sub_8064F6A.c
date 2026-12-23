// Function: sub_8064F6A @ 0x08064F6A
void sub_8064F6A()
{
  bool v0; // zf
  int v1; // r1
  int v2; // r0
  int v3; // r0
  int v4; // r0
  int v5; // r0
  int v6; // r0
  int v7; // r0
  int v8; // r0
  int v9; // r0
  int v10; // r0
  int v11; // r0
  int v12; // r0
  int v13; // r0
  int v14; // r0
  _DWORD v15[2]; // [sp+4h] [bp-34h] BYREF
  unsigned __int8 v16[44]; // [sp+Ch] [bp-2Ch] BYREF

  sub_8001E5C((int)&GPIOE_CRL, 1, 0);
  sub_8001E5C((int)&GPIOE_CRL, 2, 0);
  if ( (unsigned __int8)byte_20001FBA >= 0x37u )
LABEL_59:
    JUMPOUT(0x8064E96);
  while ( 1 )
  {
    sub_8001E5C((int)&GPIOE_CRL, 1, 0);
    sub_8001E5C((int)&GPIOE_CRL, 2, 0);
    sub_8001E5C((int)&GPIOE_CRL, 128, 0);
    sub_8001E5C((int)&GPIOE_CRL, 256, 1);
    v0 = byte_20001FBA == 51;
    if ( byte_20001FBA != 51 )
      v0 = byte_20001FBA == 52;
    if ( !v0 )
      sub_8001E5C((int)&GPIOE_CRL, 512, 1);
    sub_8001E5C((int)&GPIOE_CRL, 1024, 1);
    v2 = (unsigned __int8)byte_20001FBA;
    if ( (unsigned __int8)byte_20001FBA < 0x31u )
      break;
    if ( (unsigned __int8)byte_20001FBA >= 0x33u )
    {
      if ( (unsigned __int8)byte_20001FBA < 0x34u )
      {
        sub_8030648(v15, 5u);
        *((_BYTE *)v15 + byte_806544C[2 * (unsigned __int8)byte_20001FBA - 102]) = 1 << byte_806544C[2 * (unsigned __int8)byte_20001FBA - 101];
        sub_8001E5C((int)&GPIOE_CRL, 512, 0);
        v7 = 0;
        HIBYTE(word_20001F12) = 0;
        do
        {
          v8 = sub_8065312(v7);
          sub_80652EE(v8);
          if ( byte_20001F64 < 0 )
            break;
          if ( (byte_20001F64 & 0x40) != 0 )
            goto LABEL_11;
          sub_8030688(v16, (int *)&byte_20001E32, 5u);
          v16[3] &= 0xFAu;
          if ( sub_80310E4(v16, (unsigned __int8 *)v15, 5u) )
            HIBYTE(word_20001F12) = 0;
          v7 = HIBYTE(word_20001F12);
        }
        while ( HIBYTE(word_20001F12) < 2u );
        goto LABEL_18;
      }
      if ( (unsigned __int8)byte_20001FBA < 0x35u )
      {
        HIBYTE(word_20001F12) = 0;
        sub_8001E5C((int)&GPIOE_CRL, 256, 0);
        v9 = sub_8001E5C((int)&GPIOE_CRL, 512, 0);
        do
        {
          v10 = sub_8065312(v9);
          sub_80652EE(v10);
          if ( byte_20001F64 < 0 )
            break;
          if ( (byte_20001F64 & 0x40) != 0 )
            goto LABEL_11;
          if ( byte_20001E43 != 65 )
            HIBYTE(word_20001F12) = 0;
          v9 = HIBYTE(word_20001F12);
        }
        while ( HIBYTE(word_20001F12) < 2u );
        goto LABEL_18;
      }
      if ( (unsigned __int8)byte_20001FBA < 0x36u )
      {
        sub_8030648(v16, 5u);
        v16[byte_8065450[2 * (unsigned __int8)byte_20001FBA - 106]] = 1 << byte_8065450[2
                                                                                      * (unsigned __int8)byte_20001FBA
                                                                                      - 105];
        v11 = 0;
        HIBYTE(word_20001F12) = 0;
        do
        {
          v12 = sub_8065312(v11);
          sub_80652EE(v12);
          if ( byte_20001F64 < 0 )
            break;
          if ( (byte_20001F64 & 0x40) != 0 )
            goto LABEL_11;
          sub_8030688(v15, (int *)&byte_20001E32, 5u);
          HIBYTE(v15[0]) &= 0xF2u;
          if ( sub_80310E4((unsigned __int8 *)v15, v16, 5u) )
            HIBYTE(word_20001F12) = 0;
          v11 = HIBYTE(word_20001F12);
        }
        while ( HIBYTE(word_20001F12) < 2u );
        goto LABEL_18;
      }
      if ( (unsigned __int8)byte_20001FBA >= 0x37u )
        goto LABEL_13;
      v13 = (unsigned __int8)byte_20001FBA - 49;
      if ( byte_20001FBA == 50 )
        v13 = sub_8001E5C((int)&GPIOE_CRL, 128, 1);
      do
      {
        while ( 1 )
        {
          v14 = sub_8065312(v13);
          sub_80652EE(v14);
          if ( (byte_20001F64 & 0x80) == 0 )
            break;
          v13 = sub_8001E2E((int)&GPIOA_CRL, 2048);
          if ( v13 == 1 )
            goto LABEL_18;
        }
        v13 = (unsigned __int8)byte_20001F64 << 25;
      }
      while ( (byte_20001F64 & 0x40) == 0 );
    }
    else
    {
      v5 = (unsigned __int8)byte_20001FBA - 49;
      if ( byte_20001FBA == 50 )
        v5 = sub_8001E5C((int)&GPIOE_CRL, 128, 1);
      do
      {
        while ( 1 )
        {
          v6 = sub_8065312(v5);
          sub_80652EE(v6);
          if ( (byte_20001F64 & 0x80) == 0 )
            break;
          v5 = sub_8001E2E((int)&GPIOA_CRL, 2048);
          if ( v5 == 1 )
            goto LABEL_18;
        }
        v5 = (unsigned __int8)byte_20001F64 << 25;
      }
      while ( (byte_20001F64 & 0x40) == 0 );
    }
LABEL_11:
    v2 = (unsigned __int8)byte_20001FBA - 1;
LABEL_12:
    byte_20001FBA = v2;
LABEL_13:
    sub_806533C(v2, v1);
    if ( (unsigned __int8)byte_20001FBA >= 0x37u )
      goto LABEL_59;
  }
  sub_8030648(v16, 5u);
  v16[byte_8065444[2 * (unsigned __int8)byte_20001FBA - 90]] = 1 << byte_8065444[2 * (unsigned __int8)byte_20001FBA - 89];
  v3 = 0;
  HIBYTE(word_20001F12) = 0;
  do
  {
    v4 = sub_8065312(v3);
    sub_80652EE(v4);
    if ( byte_20001F64 < 0 )
      break;
    if ( (byte_20001F64 & 0x40) != 0 && byte_20001FBA != 45 )
      goto LABEL_11;
    sub_8030688(v15, (int *)&byte_20001E32, 5u);
    HIBYTE(v15[0]) &= 0xF2u;
    if ( sub_80310E4((unsigned __int8 *)v15, v16, 5u) )
      HIBYTE(word_20001F12) = 0;
    v3 = HIBYTE(word_20001F12);
  }
  while ( HIBYTE(word_20001F12) < 2u );
LABEL_18:
  v2 = (unsigned __int8)byte_20001FBA + 1;
  goto LABEL_12;
}

