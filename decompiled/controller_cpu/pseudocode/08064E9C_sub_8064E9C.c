// Function: sub_8064E9C @ 0x08064E9C
__int64 sub_8064E9C()
{
  int v0; // r4
  unsigned int v1; // r0
  int v2; // r2
  int v3; // r0
  int v4; // r1
  char v5; // r0
  __int64 v8; // [sp+0h] [bp-20h]

  while ( (unsigned __int8)byte_20001FBA < 0x2Du )
  {
    v0 = (unsigned __int8)byte_20001FBA;
    v1 = (unsigned __int8)byte_20001FBA - 42;
    if ( byte_20001FBA == 42 )
    {
      sub_8001E5C((int)&GPIOE_CRL, 1, 0);
      v2 = 1;
LABEL_8:
      v1 = sub_8001E5C((int)&GPIOE_CRL, 2, v2);
      goto LABEL_9;
    }
    if ( byte_20001FBA == 44 || v1 < 2 )
    {
      sub_8001E5C((int)&GPIOE_CRL, 1, 1);
      v2 = 0;
      goto LABEL_8;
    }
    do
    {
LABEL_9:
      v3 = sub_8065312(v1);
      sub_80652EE(v3);
      LOBYTE(v8) = byte_20001F64;
      if ( byte_20001F64 < 0 )
      {
        if ( byte_20001FBA == 42 )
        {
          if ( sub_8001E2E((int)&GPIOA_CRL, 256) )
            goto LABEL_25;
          v5 = byte_20001FBA + 1;
          goto LABEL_24;
        }
        if ( byte_20001FBA == 44 )
        {
          if ( !sub_8001E2E((int)&GPIOA_CRL, 256) )
            goto LABEL_25;
          v5 = byte_20001FBA + 1;
          goto LABEL_24;
        }
        if ( (unsigned int)(unsigned __int8)byte_20001FBA - 42 < 2 )
        {
          if ( sub_8001E2E((int)&GPIOA_CRL, 256) )
          {
            v5 = byte_20001FBA + 1;
LABEL_24:
            byte_20001FBA = v5;
          }
        }
      }
      else if ( (byte_20001F64 & 0x40) != 0 && (unsigned __int8)byte_20001FBA >= 0x2Bu )
      {
        v5 = byte_20001FBA - 1;
        goto LABEL_24;
      }
LABEL_25:
      v1 = (unsigned __int8)byte_20001FBA;
    }
    while ( (unsigned __int8)byte_20001FBA == v0 );
    sub_806533C((unsigned __int8)byte_20001FBA, v4);
  }
  return v8;
}

