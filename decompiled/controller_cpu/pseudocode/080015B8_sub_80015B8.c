// Function: sub_80015B8 @ 0x080015B8
int sub_80015B8()
{
  int v0; // r0
  int *v1; // r1
  int *v2; // r2
  int v3; // r3
  int v4; // r0
  int *v5; // r1
  int *i; // r0
  int v7; // r0
  int v8; // r0

  v0 = dword_E000E004 + 1;
  if ( dword_E000E004 + 1 >= 1 )
  {
    v1 = &NVIC_ICER0;
    v2 = &dword_E000E280;
    v3 = dword_E000E004 + 1;
    do
    {
      *v1++ = -1;
      *v2++ = -1;
      --v3;
    }
    while ( v3 );
  }
  v4 = 8 * v0;
  if ( v4 >= 1 )
  {
    v5 = &NVIC_IPR0;
    do
    {
      *v5++ = -1;
      --v4;
    }
    while ( v4 );
  }
  SCB_AIRCR = 100270848;
  SCB_VTOR = (int)&Boot_VectorTable;
  SCB_SHPR1 = 0;
  SCB_SHPR2 = 0;
  SCB_SHPR3 = 0;
  SCB_CCR |= 0x200u;
  sub_800157C();
  for ( i = &dword_20000000; i < dword_20013800; i = (int *)((char *)i + 1) )
    *(_BYTE *)i = 0;
  if ( !&loc_8066C50 )
  {
    v7 = sub_8001B6C();
    v8 = sub_8001AF4(v7);
    sub_8001BDC(v8);
    sub_800151A();
  }
  FwTrailer_Entry();
  return 0;
}

