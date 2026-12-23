// Function: sub_8064C28 @ 0x08064C28
int __fastcall sub_8064C28(int a1, int a2, int a3, int a4)
{
  bool v4; // zf
  char v5; // r0
  int v6; // r0
  int v7; // r1
  unsigned __int8 v8; // r0
  int v9; // r7
  int v10; // r0
  int v11; // r7
  int v12; // r0
  unsigned __int8 v13; // r0
  int v14; // r1
  int v15; // r0
  int v16; // r7
  int v17; // r0
  int v18; // r1
  int v19; // r0

  byte_20001F5C = -1;
  byte_20001F64 = 0;
  byte_20001F5D = -1;
  byte_20001F65 = 0;
  byte_20001F5E = -1;
  byte_20001F66 = 0;
  byte_20001F5F = -1;
  byte_20001F67 = 0;
  byte_20001F60 = -1;
  byte_20001F68 = 0;
  sub_8001E5C((int)&GPIOE_CRL, 1, 0);
  sub_8001E5C((int)&GPIOE_CRL, 2, 0);
  sub_8001E5C((int)&GPIOE_CRL, 128, 0);
  sub_8001E5C((int)&GPIOE_CRL, 256, 1);
  v4 = byte_20001FBA == 51;
  if ( byte_20001FBA != 51 )
    v4 = byte_20001FBA == 52;
  if ( !v4 )
    sub_8001E5C((int)&GPIOE_CRL, 512, 1);
  sub_8001E5C((int)&GPIOE_CRL, 1024, 1);
  sub_8032278();
  if ( (unsigned __int8)byte_20001E24 == 6 )
  {
    v5 = 17;
    goto LABEL_14;
  }
  if ( (unsigned __int8)byte_20001E24 >= 6u )
  {
    if ( (unsigned __int8)byte_20001E24 == 8 )
    {
      v5 = 42;
      goto LABEL_14;
    }
    if ( (unsigned __int8)byte_20001E24 < 8u )
    {
      v5 = 32;
      goto LABEL_14;
    }
  }
  v5 = 0;
LABEL_14:
  byte_20001FBA = v5;
  v6 = ((int (*)(void))sub_806533C)();
  sub_8064DA4(v6);
  do
  {
    while ( 1 )
    {
      v9 = (unsigned __int8)byte_20001FBA;
      if ( (unsigned __int8)byte_20001FBA >= 0x20u )
        break;
      do
      {
        v10 = sub_8065312();
        sub_80652EE(v10);
        LOBYTE(a4) = byte_20001F64;
        v8 = byte_20001FBA;
        v7 = (unsigned __int8)byte_20001F64 << 24;
        if ( byte_20001F64 < 0 )
        {
          v8 = byte_20001FBA + 1;
        }
        else
        {
          v7 = (unsigned __int8)byte_20001F64 << 25;
          if ( (byte_20001F64 & 0x40) != 0 && (unsigned __int8)byte_20001FBA >= 0x1Du )
            v8 = byte_20001FBA - 1;
        }
        byte_20001FBA = v8;
      }
      while ( v8 == v9 );
      sub_806533C(v8, v7);
    }
    if ( (unsigned int)(unsigned __int8)byte_20001FBA - 32 >= 0xA )
      break;
    do
    {
      v11 = (unsigned __int8)byte_20001FBA;
      do
      {
        v12 = sub_8065312();
        sub_80652EE(v12);
        LOBYTE(a4) = byte_20001F64;
        v13 = byte_20001FBA;
        v14 = (unsigned __int8)byte_20001F64 << 24;
        if ( byte_20001F64 < 0 )
        {
          v13 = byte_20001FBA + 1;
        }
        else
        {
          v14 = (unsigned __int8)byte_20001F64 << 25;
          if ( (byte_20001F64 & 0x40) != 0 )
            v13 = byte_20001FBA - 1;
        }
        byte_20001FBA = v13;
      }
      while ( v13 == v11 );
      sub_806533C(v13, v14);
    }
    while ( (unsigned int)(unsigned __int8)byte_20001FBA - 32 < 0xA );
  }
  while ( (unsigned __int8)byte_20001FBA < 0x20u );
  v15 = sub_8064E9C();
  do
  {
    sub_8064F6A(v15);
LABEL_37:
    v16 = (unsigned __int8)byte_20001FBA;
    if ( (unsigned __int8)byte_20001FBA < 0x38u )
    {
      while ( 1 )
      {
        v17 = sub_8065312();
        sub_80652EE(v17);
        LOBYTE(a4) = byte_20001F64;
        if ( byte_20001F64 < 0 )
        {
          ++byte_20001FBA;
        }
        else if ( (byte_20001F64 & 0x40) != 0 )
        {
          v19 = (unsigned __int8)byte_20001FBA-- - 1;
          sub_806533C(v19, v18);
          break;
        }
        if ( (unsigned __int8)byte_20001FBA != v16 )
        {
          sub_806533C((unsigned __int8)byte_20001FBA, v18);
          goto LABEL_37;
        }
      }
    }
    v15 = (unsigned __int8)byte_20001FBA;
  }
  while ( (unsigned __int8)byte_20001FBA < 0x38u );
  LOBYTE(byte_20001E24) = 4;
  return a4;
}

