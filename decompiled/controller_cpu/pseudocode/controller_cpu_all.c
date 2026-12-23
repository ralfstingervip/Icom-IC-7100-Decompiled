// ============================================================================
// Hex-Rays Decompiled Pseudocode: controller_cpu
// Total Functions Attempted: 549
// ============================================================================

// Function: Boot_Reset_Handler @ 0x08001000
void __noreturn Boot_Reset_Handler()
{
  RCC_APB2ENR |= 1u;
  dword_40010004 = 0;
  RCC_APB2ENR |= 4u;
  dword_4001080C = 0;
  GPIOA_CRL = 71565312;
  dword_40010804 = -2004597580;
  RCC_APB2ENR |= 8u;
  dword_40010C0C = 0;
  GPIOB_CRL = 1145604096;
  dword_40010C04 = 1145326523;
  RCC_APB2ENR |= 0x10u;
  dword_4001100C = 256;
  GPIOC_CRL = -2004318072;
  dword_40011004 = -2009844669;
  RCC_APB2ENR |= 0x20u;
  dword_4001140C = 192;
  GPIOD_CRL = 858993732;
  dword_40011404 = 858993459;
  RCC_APB2ENR |= 0x40u;
  dword_4001180C = 1280;
  GPIOE_CRL = 948471859;
  dword_40011804 = 858993459;
  RCC_AHBENR |= 0x100u;
  sub_80024CC((char *)&loc_800250C + 1, -1610612736);
}


// Function: Default_Handler @ 0x080010E0
// attributes: thunk
void __noreturn Default_Handler()
{
  while ( 1 )
    ;
}


// Function: sub_8001100 @ 0x08001100
int __fastcall sub_8001100(int result)
{
  do
    --result;
  while ( result );
  return result;
}


// Function: sub_8001118 @ 0x08001118
int __fastcall sub_8001118(unsigned __int8 *a1, unsigned __int8 *a2, int a3)
{
  int v3; // r3
  int v4; // r4
  int v5; // t1
  int v6; // t1

  v3 = 0;
  while ( a3 )
  {
    v5 = *a1++;
    v4 = v5;
    v6 = *a2++;
    if ( v4 != v6 )
      return 1;
    --a3;
  }
  return v3;
}


// Function: sub_8001136 @ 0x08001136
int __fastcall sub_8001136(int a1)
{
  int result; // r0

  sub_8001A30(&USART3_SR, a1);
  do
    result = sub_8001A40(&USART3_SR, 64);
  while ( !result );
  return result;
}


// Function: sub_8001152 @ 0x08001152
void __noreturn sub_8001152()
{
  sub_8001136(69);
  sub_8001136(82);
  sub_8001136(82);
  sub_8001136(79);
  sub_8001136(82);
  while ( 1 )
    ;
}


// Function: sub_8001174 @ 0x08001174
int __fastcall sub_8001174(unsigned __int8 *a1, unsigned __int8 *a2, _BYTE *a3)
{
  int v6; // r5
  unsigned __int8 v7; // r0
  unsigned int v8; // r1
  int v9; // r0
  bool v10; // zf
  bool v11; // zf
  unsigned __int8 v12; // r1
  unsigned __int8 v13; // r1

  v6 = 1;
  while ( !sub_8001A40(&USART3_SR, 32) )
    ;
  v7 = sub_8001A38(&USART3_SR);
  if ( v7 == 254 )
  {
    *a2 = 1;
    *a3 = 0;
    return v6;
  }
  v8 = *a2;
  if ( v7 == 253 )
  {
    if ( v8 >= 2 && !*a3 )
    {
      v9 = *a1;
      if ( v9 == 240 )
      {
        sub_8001136(254);
        sub_8001136(241);
        sub_8001136(253);
        sub_8001136(254);
        sub_8001136(0);
        sub_8001136(3);
        sub_8001136(253);
      }
      else
      {
        v10 = v9 == 0;
        if ( !*a1 )
          v10 = a1[1] == 1;
        if ( v10 )
        {
          sub_8001A9C(a1[2]);
          v6 = 0;
        }
        else
        {
          v11 = v9 == 0;
          if ( !*a1 )
            v11 = a1[1] == 4;
          if ( v11 && v8 >= 3 )
            sub_8001B60(a1[3]);
        }
      }
    }
    goto LABEL_29;
  }
  if ( v7 == 255 )
  {
    if ( !*a2 )
      return v6;
    if ( *a3 != 1 )
    {
      *a3 = 1;
      return v6;
    }
LABEL_29:
    *a2 = 0;
    return v6;
  }
  if ( *a2 )
  {
    if ( v8 < 0xA )
    {
      if ( *a3 != 1 )
      {
        v13 = v8 + 1;
        *a2 = v13;
        a1[v13 - 2] = v7;
        return v6;
      }
      if ( (unsigned int)v7 - 13 < 3 )
      {
        *a3 = 0;
        v12 = *a2 + 1;
        *a2 = v12;
        a1[v12 - 2] = v7 - 16;
        return v6;
      }
    }
    goto LABEL_29;
  }
  *a1 = a1[1];
  a1[1] = a1[2];
  a1[2] = a1[3];
  a1[3] = a1[4];
  a1[4] = a1[5];
  a1[5] = a1[6];
  a1[6] = a1[7];
  a1[7] = a1[8];
  a1[8] = v7;
  if ( !sub_8001118(a1, "ICOM3393F", 9) )
  {
    v6 = 2;
    sub_8001136(85);
  }
  return v6;
}


// Function: sub_80012A6 @ 0x080012A6
int __fastcall sub_80012A6(_BYTE *a1)
{
  unsigned __int8 v2; // r5

  v2 = 0;
  if ( *a1 != 99 && sub_8001118("CTCSS AGC", "P-SCAN ON", 10) )
  {
    if ( *a1 != 20 || sub_8001118("CTCSS AGC", "TSQL DTCS", 10) )
    {
      if ( *a1 != 30 || sub_8001118("CTCSS AGC", "CTCSS AGC", 10) )
        *a1 = 10;
      else
        *a1 = 30;
    }
    else
    {
      *a1 = 20;
    }
  }
  else
  {
    *a1 = 99;
  }
  if ( *a1 == 10 )
    return 1;
  return v2;
}


// Function: sub_800131C @ 0x0800131C
int __fastcall sub_800131C(unsigned __int8 *a1, int a2)
{
  int i; // r2
  int v3; // r3
  int v4; // t1
  bool v6; // zf

  for ( i = 0; a2; --a2 )
  {
    i *= 16;
    v4 = *a1++;
    v3 = v4;
    if ( (unsigned int)(v4 - 48) >= 0xA )
    {
      v6 = v3 == 45;
      if ( v3 != 45 )
        v6 = v3 == 46;
      if ( !v6 )
        return 0;
    }
    else
    {
      i += v3 - 48;
    }
  }
  return i;
}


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


// Function: sub_800151A @ 0x0800151A
void __noreturn sub_800151A()
{
  __int16 v0; // [sp+0h] [bp-20h] BYREF
  int v1; // [sp+4h] [bp-1Ch]
  unsigned __int8 v2[24]; // [sp+8h] [bp-18h] BYREF

  memset(v2, 0, 12);
  v0 = 0;
  __disable_irq();
  SCB_VTOR = (int)&Boot_VectorTable;
  dword_20000000 = (int)&unk_20000004 + 4;
  *(_BYTE *)(dword_20000000 + 0xC00) = 0;
  *(_BYTE *)(dword_20000000 + 3073) = 0;
  *(_BYTE *)(dword_20000000 + 3074) = 0;
  while ( sub_8001174(v2, (unsigned __int8 *)&v0 + 1, &v0) != 2 )
    ;
  LOBYTE(v1) = 0;
  sub_8001A9C(v1);
  if ( !sub_8001348() )
    (*(void (__fastcall **)(_DWORD))dword_20000000)(*(_DWORD *)dword_20000000);
  sub_8001152();
}


// Function: sub_800157C @ 0x0800157C
int *sub_800157C()
{
  int *result; // r0

  result = &RCC_CR;
  RCC_CR |= 0x10000u;
  while ( (RCC_CR & 0x20000) == 0 )
    ;
  RCC_CFGR = 0x10000;
  RCC_CR |= 0x1000000u;
  while ( (RCC_CR & 0x2000000) == 0 )
    ;
  FLASH_ACR = 18;
  RCC_CFGR = 65538;
  while ( (RCC_CFGR & 0xC) != 8 )
    ;
  return result;
}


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


// Function: sub_80016C4 @ 0x080016C4
int *sub_80016C4()
{
  int *result; // r0

  result = &FLASH_KEYR;
  FLASH_KEYR = -839939669;
  FLASH_KEYR2 = -839939669;
  return result;
}


// Function: sub_80016DC @ 0x080016DC
int *sub_80016DC()
{
  int *result; // r0

  result = &FLASH_CR;
  FLASH_CR |= 0x80u;
  FLASH_CR2 |= 0x80u;
  return result;
}


// Function: sub_80016F0 @ 0x080016F0
int __fastcall sub_80016F0(unsigned int a1)
{
  int result; // r0

  if ( a1 >= (unsigned int)&word_807FFFE + 1 )
  {
    result = sub_80017EC(720896);
    if ( result == 4 )
    {
      FLASH_CR2 |= 2u;
      FLASH_AR2 = a1;
      FLASH_CR2 |= 0x40u;
      result = sub_80017EC(720896);
      FLASH_CR2 &= 0x1FFDu;
    }
  }
  else
  {
    result = sub_80017CC(720896);
    if ( result == 4 )
    {
      FLASH_CR |= 2u;
      FLASH_AR = a1;
      FLASH_CR |= 0x40u;
      result = sub_80017CC(720896);
      FLASH_CR &= 0x1FFDu;
    }
  }
  return result;
}


// Function: sub_800175E @ 0x0800175E
int __fastcall sub_800175E(int result)
{
  if ( result >= 0 )
    FLASH_SR = result;
  else
    FLASH_SR2 = result;
  return result;
}


// Function: sub_800176C @ 0x0800176C
int sub_800176C()
{
  int result; // r0

  result = 4;
  if ( (FLASH_SR & 1) != 0 )
    return 1;
  if ( (FLASH_SR & 4) != 0 )
    return 2;
  if ( (FLASH_SR & 0x10) != 0 )
    return 3;
  return result;
}


// Function: sub_800178E @ 0x0800178E
int sub_800178E()
{
  int result; // r0

  result = 4;
  if ( (FLASH_SR2 & 1) != 0 )
    return 1;
  if ( (FLASH_SR2 & 4) != 0 )
    return 2;
  if ( (FLASH_SR2 & 0x10) != 0 )
    return 3;
  return result;
}


// Function: sub_80017CC @ 0x080017CC
int __fastcall sub_80017CC(int a1)
{
  int result; // r0

  LOBYTE(result) = sub_800176C();
  while ( (unsigned __int8)result == 1 )
  {
    if ( !a1 )
      goto LABEL_6;
    LOBYTE(result) = sub_800176C();
    --a1;
  }
  if ( a1 )
    return (char)result;
LABEL_6:
  LOBYTE(result) = 5;
  return (char)result;
}


// Function: sub_80017EC @ 0x080017EC
int __fastcall sub_80017EC(int a1)
{
  int result; // r0

  LOBYTE(result) = sub_800178E();
  while ( (unsigned __int8)result == 1 )
  {
    if ( !a1 )
      goto LABEL_6;
    LOBYTE(result) = sub_800178E();
    --a1;
  }
  if ( a1 )
    return (char)result;
LABEL_6:
  LOBYTE(result) = 5;
  return (char)result;
}


// Function: sub_800180C @ 0x0800180C
int __fastcall sub_800180C(int a1, int a2)
{
  int v4; // r5
  unsigned int v5; // r6
  int *v6; // r0
  int v7; // t1

  v4 = 0;
  ((void (__fastcall *)(int))loc_80016CC)(dword_2000080C);
  sub_800175E(52);
  v5 = a2 + 1;
  while ( 2 )
  {
    v5 -= 2048;
    v6 = (int *)v5;
    while ( 1 )
    {
      v7 = *v6++;
      if ( v7 != -1 )
        break;
      if ( (int *)(v5 + 2048) == v6 )
        goto LABEL_5;
    }
    if ( sub_80016F0(v5) != 4 )
    {
      v4 = 1;
      break;
    }
LABEL_5:
    if ( a1 != v5 )
      continue;
    break;
  }
  sub_80016DC();
  return v4;
}


// Function: sub_8001868 @ 0x08001868
int sub_8001868()
{
  sub_800180C(134221824, 134234111);
  return sub_800180C((int)&App_VectorTable, 135002111);
}


// Function: sub_80018A0 @ 0x080018A0
int __fastcall sub_80018A0(int *a1)
{
  int v2; // r0
  int v3; // [sp+0h] [bp-8h]

  if ( a1 == &USART1_SR )
  {
    sub_8001D00(0x4000, 1);
    return sub_8001D00(0x4000, 0);
  }
  if ( a1 == &USART2_SR )
  {
    sub_8001D12(0x20000, 1);
    v2 = 0x20000;
  }
  else if ( a1 == &USART3_SR )
  {
    sub_8001D12(0x40000, 1);
    v2 = 0x40000;
  }
  else if ( a1 == &UART4_SR )
  {
    sub_8001D12(0x80000, 1);
    v2 = 0x80000;
  }
  else
  {
    if ( a1 != &UART5_SR )
      return v3;
    sub_8001D12(0x100000, 1);
    v2 = 0x100000;
  }
  return sub_8001D12(v2, 0);
}


// Function: sub_800192A @ 0x0800192A
int __fastcall sub_800192A(int a1, int *a2)
{
  int v4; // r0
  int v5; // r1
  unsigned int v6; // r0
  unsigned int v7; // r1
  unsigned int v8; // r1
  unsigned int v9; // r0
  unsigned int v10; // r1
  unsigned int v11; // r1
  int result; // r0
  _BYTE v13[8]; // [sp+0h] [bp-20h] BYREF
  int v14; // [sp+8h] [bp-18h]
  int v15; // [sp+Ch] [bp-14h]

  *(_WORD *)(a1 + 16) = *(_WORD *)(a1 + 16) & 0xCFFF | *((_WORD *)a2 + 3);
  *(_WORD *)(a1 + 12) = *(_WORD *)(a1 + 12) & 0xE9F3 | *((_WORD *)a2 + 2) | *((_WORD *)a2 + 4) | *((_WORD *)a2 + 5);
  *(_WORD *)(a1 + 20) = *(_WORD *)(a1 + 20) & 0xFCFF | *((_WORD *)a2 + 6);
  sub_8001C3C(v13);
  if ( (int *)a1 == &USART1_SR )
    v4 = v15;
  else
    v4 = v14;
  v5 = *a2;
  v6 = 25 * v4;
  if ( (*(_WORD *)(a1 + 12) & 0x8000) != 0 )
    v7 = 2 * v5;
  else
    v7 = 4 * v5;
  v8 = v6 / v7;
  v9 = 16 * (v8 / 0x64);
  v10 = v8 - 100 * ((v8 / 0x64) & 0xFFFFFFF);
  if ( (*(_WORD *)(a1 + 12) & 0x8000) != 0 )
    v11 = ((8 * v10 + 50) / 0x64) & 7;
  else
    v11 = ((16 * v10 + 50) / 0x64) & 0xF;
  result = v9 | v11;
  *(_WORD *)(a1 + 8) = result;
  return result;
}


// Function: sub_80019D4 @ 0x080019D4
int __fastcall sub_80019D4(int result)
{
  *(_DWORD *)result = 9600;
  *(_WORD *)(result + 4) = 0;
  *(_WORD *)(result + 6) = 0;
  *(_WORD *)(result + 8) = 0;
  *(_WORD *)(result + 10) = 12;
  *(_WORD *)(result + 12) = 0;
  return result;
}


// Function: sub_80019EC @ 0x080019EC
int __fastcall sub_80019EC(int result, int a2)
{
  bool v2; // zf
  __int16 v3; // r1
  __int16 v4; // r1

  v2 = a2 == 0;
  v3 = *(_WORD *)(result + 12);
  if ( v2 )
    v4 = v3 & 0xDFFF;
  else
    v4 = v3 | 0x2000;
  *(_WORD *)(result + 12) = v4;
  return result;
}


// Function: sub_8001A00 @ 0x08001A00
int *__fastcall sub_8001A00(int *a1, unsigned __int8 a2, int a3)
{
  int v3; // r3
  int v4; // r1
  int *result; // r0
  bool v6; // zf
  int v7; // r2
  int v8; // r1

  v3 = a2 >> 5;
  v4 = 1 << (a2 & 0x1F);
  if ( v3 == 1 )
  {
    result = a1 + 3;
  }
  else if ( v3 == 2 )
  {
    result = a1 + 4;
  }
  else
  {
    result = a1 + 5;
  }
  v6 = a3 == 0;
  v7 = *result;
  if ( v6 )
    v8 = v7 & ~v4;
  else
    v8 = v4 | v7;
  *result = v8;
  return result;
}


// Function: sub_8001A30 @ 0x08001A30
int __fastcall sub_8001A30(int result, __int16 a2)
{
  *(_WORD *)(result + 4) = a2 & 0x1FF;
  return result;
}


// Function: sub_8001A38 @ 0x08001A38
int __fastcall sub_8001A38(int a1)
{
  return *(_WORD *)(a1 + 4) & 0x1FF;
}


// Function: sub_8001A40 @ 0x08001A40
BOOL __fastcall sub_8001A40(_WORD *a1, __int16 a2)
{
  return (unsigned __int16)(*a1 & a2) != 0;
}


// Function: sub_8001A4E @ 0x08001A4E
int __fastcall sub_8001A4E(unsigned __int16 *a1, __int16 a2)
{
  int v3; // r1
  int v4; // r3
  int v5; // r3
  int v6; // r3
  int v7; // r0
  bool v8; // zf

  v3 = 0;
  v4 = (unsigned __int8)a2 >> 5;
  if ( v4 == 1 )
  {
    v5 = a1[6];
  }
  else if ( v4 == 2 )
  {
    v5 = a1[8];
  }
  else
  {
    v5 = a1[10];
  }
  v6 = v5 & (1 << (a2 & 0x1F));
  v7 = *a1 & (1 << SHIBYTE(a2));
  v8 = v6 == 0;
  if ( v6 )
    v8 = v7 == 0;
  if ( !v8 )
    return 1;
  return v3;
}


// Function: sub_8001A8C @ 0x08001A8C
_WORD *__fastcall sub_8001A8C(_WORD *result, __int16 a2)
{
  *result = ~(unsigned __int16)(1 << SHIBYTE(a2));
  return result;
}


// Function: sub_8001A9C @ 0x08001A9C
int __fastcall sub_8001A9C(unsigned __int8 a1)
{
  sub_8001E5C(&GPIOE_CRL, 2048, a1 >> 7);
  sub_8001E5C(&GPIOE_CRL, 4096, (a1 >> 6) & 1);
  sub_8001E5C(&GPIOE_CRL, 0x2000, (a1 >> 5) & 1);
  return sub_8001E5C(&GPIOE_CRL, 0x4000, (a1 >> 4) & 1);
}


// Function: sub_8001AF4 @ 0x08001AF4
int sub_8001AF4()
{
  int result; // r0
  _WORD v1[8]; // [sp+0h] [bp-28h] BYREF
  _BYTE v2[4]; // [sp+10h] [bp-18h] BYREF
  __int16 v3; // [sp+14h] [bp-14h]

  __disable_irq();
  sub_8001CEE(4, 1);
  sub_8001E90(&TIM4_CR1);
  sub_80022AE(v2);
  v3 = 511;
  sub_800203C(&TIM4_CR1, v2);
  v1[0] = 96;
  v1[1] = 1;
  v1[3] = 0;
  sub_80020CA(&TIM4_CR1, v1);
  sub_8002300(&TIM4_CR1, 8);
  sub_800213C(&TIM4_CR1, v1);
  sub_800230E(&TIM4_CR1, 8);
  result = sub_80022C0(&TIM4_CR1, 1);
  __enable_irq();
  return result;
}


// Function: sub_8001B60 @ 0x08001B60
int *__fastcall sub_8001B60(__int16 a1)
{
  __int16 v1; // r1
  int *result; // r0

  v1 = 2 * a1;
  result = &TIM4_CR1;
  word_4000083C = v1;
  return result;
}


// Function: sub_8001B6C @ 0x08001B6C
int sub_8001B6C()
{
  sub_8001E5C(&GPIOC_CRL, 1, 1);
  sub_8001E5C(&GPIOC_CRL, 2, 1);
  sub_8001E5C(&GPIOC_CRL, 4, 1);
  sub_8001E5C(&GPIOC_CRL, 8, 1);
  sub_8001E5C(&GPIOC_CRL, 16, 1);
  sub_8001E5C(&GPIOC_CRL, 32, 1);
  sub_8001E5C(&GPIOC_CRL, 64, 1);
  sub_8001E5C(&GPIOC_CRL, 128, 1);
  sub_8001E5C(&GPIOC_CRL, 0x4000, 1);
  return sub_8001E5C(&GPIOC_CRL, 0x8000, 1);
}


// Function: sub_8001BDC @ 0x08001BDC
int sub_8001BDC()
{
  int v1[2]; // [sp+0h] [bp-18h] BYREF
  __int16 v2; // [sp+8h] [bp-10h]
  __int16 v3; // [sp+Ah] [bp-Eh]
  __int16 v4; // [sp+Ch] [bp-Ch]

  sub_8001CEE(0x40000, 1);
  sub_80018A0(&USART3_SR);
  sub_80019D4((int)v1);
  v1[0] = 38400;
  v1[1] = 0;
  v2 = 0;
  v4 = 0;
  v3 = 12;
  sub_800192A((int)&USART3_SR, v1);
  return sub_80019EC((int)&USART3_SR, 1);
}


// Function: sub_8001C32 @ 0x08001C32
unsigned int __fastcall sub_8001C32(int a1)
{
  unsigned int result; // r0

  result = a1 | RCC_CFGR & 0xFFFF3FFF;
  RCC_CFGR = result;
  return result;
}


// Function: sub_8001C3C @ 0x08001C3C
unsigned int *__fastcall sub_8001C3C(unsigned int *result)
{
  int v1; // r3
  unsigned int v2; // r2

  if ( (RCC_CFGR & 0xC) == 4 )
  {
    v2 = 9830400;
  }
  else if ( (RCC_CFGR & 0xC) == 8 )
  {
    if ( (RCC_CFGR & 0x10000) != 0 )
    {
      if ( (RCC_CFGR & 0x20000) != 0 )
        v1 = 4915200;
      else
        v1 = 9830400;
    }
    else
    {
      v1 = 4000000;
    }
    v2 = ((((unsigned int)RCC_CFGR >> 18) & 0xF) + 2) * v1;
  }
  else
  {
    v2 = 8000000;
  }
  *result = v2;
  result[1] = *result >> byte_8001D44[(unsigned __int8)RCC_CFGR >> 4];
  result[2] = result[1] >> byte_8001D44[((unsigned int)RCC_CFGR >> 8) & 7];
  result[3] = result[1] >> byte_8001D44[((unsigned int)RCC_CFGR >> 11) & 7];
  result[4] = result[3] / *((unsigned __int8 *)sub_8001D54 + ((unsigned __int16)RCC_CFGR >> 14));
  return result;
}


// Function: sub_8001CCA @ 0x08001CCA
int __fastcall sub_8001CCA(int a1, int a2)
{
  int result; // r0

  if ( a2 )
    result = a1 | RCC_AHBENR;
  else
    result = RCC_AHBENR & ~a1;
  RCC_AHBENR = result;
  return result;
}


// Function: sub_8001CDC @ 0x08001CDC
int __fastcall sub_8001CDC(int a1, int a2)
{
  int result; // r0

  if ( a2 )
    result = a1 | RCC_APB2ENR;
  else
    result = RCC_APB2ENR & ~a1;
  RCC_APB2ENR = result;
  return result;
}


// Function: sub_8001CEE @ 0x08001CEE
int __fastcall sub_8001CEE(int a1, int a2)
{
  int result; // r0

  if ( a2 )
    result = a1 | RCC_APB1ENR;
  else
    result = RCC_APB1ENR & ~a1;
  RCC_APB1ENR = result;
  return result;
}


// Function: sub_8001D00 @ 0x08001D00
int __fastcall sub_8001D00(int a1, int a2)
{
  int result; // r0

  if ( a2 )
    result = a1 | dword_4002100C;
  else
    result = dword_4002100C & ~a1;
  dword_4002100C = result;
  return result;
}


// Function: sub_8001D12 @ 0x08001D12
int __fastcall sub_8001D12(int a1, int a2)
{
  int result; // r0

  if ( a2 )
    result = a1 | dword_40021010;
  else
    result = dword_40021010 & ~a1;
  dword_40021010 = result;
  return result;
}


// Function: sub_8001D54 @ 0x08001D54
int *__fastcall sub_8001D54(int *result, unsigned __int16 *a2)
{
  unsigned int v2; // r2
  int v3; // r3
  unsigned int v4; // r4
  int v5; // r12
  int v6; // r7
  int v7; // lr
  int v8; // r12
  unsigned int i; // r2
  int v10; // r7

  v2 = 0;
  v3 = *((_BYTE *)a2 + 3) & 0xF;
  if ( (*((_BYTE *)a2 + 3) & 0x10) != 0 )
    v3 |= *((char *)a2 + 2);
  v4 = *a2;
  if ( (_BYTE)v4 )
  {
    v5 = *result;
    do
    {
      v6 = 1 << v2;
      if ( ((1 << v2) & v4) == 1 << v2 )
      {
        v5 = (v3 << (4 * v2)) | v5 & ~(15 << (4 * v2));
        v7 = *((char *)a2 + 3);
        if ( v7 == 40 )
        {
          result[5] = v6;
        }
        else if ( v7 == 72 )
        {
          result[4] = v6;
        }
      }
      ++v2;
    }
    while ( v2 < 8 );
    *result = v5;
  }
  if ( v4 >= 0x100 )
  {
    v8 = result[1];
    for ( i = 0; i < 8; ++i )
    {
      v10 = 1 << (i + 8);
      if ( (v10 & v4) == v10 )
      {
        v8 = (v3 << (4 * i)) | v8 & ~(15 << (4 * i));
        if ( *((_BYTE *)a2 + 3) == 40 )
          result[5] = v10;
        if ( *((_BYTE *)a2 + 3) == 72 )
          result[4] = v10;
      }
    }
    result[1] = v8;
  }
  return result;
}


// Function: sub_8001E1E @ 0x08001E1E
int __fastcall sub_8001E1E(int result)
{
  *(_WORD *)result = -1;
  *(_BYTE *)(result + 2) = 2;
  *(_BYTE *)(result + 3) = 4;
  return result;
}


// Function: sub_8001E2E @ 0x08001E2E
BOOL __fastcall sub_8001E2E(int a1, __int16 a2)
{
  return (unsigned __int16)(*(_DWORD *)(a1 + 8) & a2) != 0;
}


// Function: sub_8001E3E @ 0x08001E3E
int __fastcall sub_8001E3E(int a1)
{
  return (unsigned __int16)*(_DWORD *)(a1 + 8);
}


// Function: sub_8001E44 @ 0x08001E44
BOOL __fastcall sub_8001E44(int a1, __int16 a2)
{
  return (unsigned __int16)(*(_DWORD *)(a1 + 12) & a2) != 0;
}


// Function: sub_8001E54 @ 0x08001E54
int __fastcall sub_8001E54(int result, int a2)
{
  *(_DWORD *)(result + 16) = a2;
  return result;
}


// Function: sub_8001E58 @ 0x08001E58
int __fastcall sub_8001E58(int result, int a2)
{
  *(_DWORD *)(result + 20) = a2;
  return result;
}


// Function: sub_8001E5C @ 0x08001E5C
int __fastcall sub_8001E5C(int result, int a2, int a3)
{
  if ( a3 )
    *(_DWORD *)(result + 16) = a2;
  else
    *(_DWORD *)(result + 20) = a2;
  return result;
}


// Function: sub_8001E66 @ 0x08001E66
int __fastcall sub_8001E66(int a1, int a2)
{
  char v2; // r2
  unsigned int v3; // r1
  int result; // r0

  v2 = 4 * (a2 & 3);
  v3 = a2 & 0xFFFFFFFC;
  *(_DWORD *)((char *)&unk_40010008 + v3) &= ~(15 << v2);
  result = (a1 << v2) | *(_DWORD *)((char *)&unk_40010008 + v3);
  *(_DWORD *)((char *)&unk_40010008 + v3) = result;
  return result;
}


// Function: sub_8001E90 @ 0x08001E90
int __fastcall sub_8001E90(int *a1)
{
  int v1; // r0
  int v2; // r0
  int v4; // [sp+0h] [bp-8h]

  if ( a1 != (int *)&unk_40012C00 )
  {
    if ( a1 == &TIM2_CR1 )
    {
      sub_8001D12(1, 1);
      v2 = 1;
    }
    else if ( a1 == &TIM3_CR1 )
    {
      sub_8001D12(2, 1);
      v2 = 2;
    }
    else if ( a1 == &TIM4_CR1 )
    {
      sub_8001D12(4, 1);
      v2 = 4;
    }
    else if ( a1 == &TIM5_CR1 )
    {
      sub_8001D12(8, 1);
      v2 = 8;
    }
    else if ( a1 == &TIM6_CR1 )
    {
      sub_8001D12(16, 1);
      v2 = 16;
    }
    else if ( a1 == &TIM7_CR1 )
    {
      sub_8001D12(32, 1);
      v2 = 32;
    }
    else
    {
      if ( a1 == (int *)&unk_40013400 )
      {
        sub_8001D00(0x2000, 1);
        v1 = 0x2000;
        return sub_8001D00(v1, 0);
      }
      if ( a1 == (int *)&unk_40014C00 )
      {
        sub_8001D00(0x80000, 1);
        v1 = 0x80000;
        return sub_8001D00(v1, 0);
      }
      if ( a1 == (int *)&unk_40015000 )
      {
        sub_8001D00(0x100000, 1);
        v1 = 0x100000;
        return sub_8001D00(v1, 0);
      }
      if ( a1 == (int *)&unk_40015400 )
      {
        sub_8001D00(0x200000, 1);
        v1 = 0x200000;
        return sub_8001D00(v1, 0);
      }
      if ( a1 == (int *)&unk_40001800 )
      {
        sub_8001D12(64, 1);
        v2 = 64;
      }
      else if ( a1 == (int *)&unk_40001C00 )
      {
        sub_8001D12(128, 1);
        v2 = 128;
      }
      else
      {
        if ( a1 != (int *)&unk_40002000 )
        {
          if ( a1 == (int *)&unk_40014000 )
          {
            sub_8001D00(0x10000, 1);
            v1 = 0x10000;
          }
          else if ( a1 == (int *)&unk_40014400 )
          {
            sub_8001D00(0x20000, 1);
            v1 = 0x20000;
          }
          else
          {
            if ( a1 != (int *)&unk_40014800 )
              return v4;
            sub_8001D00(0x40000, 1);
            v1 = 0x40000;
          }
          return sub_8001D00(v1, 0);
        }
        sub_8001D12(256, 1);
        v2 = 256;
      }
    }
    return sub_8001D12(v2, 0);
  }
  sub_8001D00(2048, 1);
  v1 = 2048;
  return sub_8001D00(v1, 0);
}


// Function: sub_800203C @ 0x0800203C
int *__fastcall sub_800203C(int *result, int a2)
{
  __int16 v2; // r3
  bool v3; // zf
  bool v4; // zf
  bool v5; // zf
  bool v6; // zf
  bool v7; // zf
  bool v8; // zf

  v2 = *(_WORD *)result;
  v3 = result == (int *)&unk_40012C00;
  if ( result != (int *)&unk_40012C00 )
    v3 = result == (int *)&unk_40013400;
  if ( v3 )
    goto LABEL_11;
  v4 = result == &TIM2_CR1;
  if ( result != &TIM2_CR1 )
    v4 = result == &TIM3_CR1;
  if ( v4 )
    goto LABEL_11;
  v5 = result == &TIM4_CR1;
  if ( result != &TIM4_CR1 )
    v5 = result == &TIM5_CR1;
  if ( v5 )
LABEL_11:
    v2 = v2 & 0xFF8F | *(_WORD *)(a2 + 2);
  v6 = result == &TIM6_CR1;
  if ( result != &TIM6_CR1 )
    v6 = result == &TIM7_CR1;
  if ( !v6 )
    v2 = v2 & 0xFCFF | *(_WORD *)(a2 + 6);
  *(_WORD *)result = v2;
  *((_WORD *)result + 22) = *(_WORD *)(a2 + 4);
  *((_WORD *)result + 20) = *(_WORD *)a2;
  v7 = result == (int *)&unk_40012C00;
  if ( result != (int *)&unk_40012C00 )
    v7 = result == (int *)&unk_40013400;
  if ( v7 )
    goto LABEL_23;
  v8 = result == (int *)&unk_40014000;
  if ( result != (int *)&unk_40014000 )
    v8 = result == (int *)&unk_40014400;
  if ( v8 || result == (int *)&unk_40014800 )
LABEL_23:
    *((_WORD *)result + 24) = *(unsigned __int8 *)(a2 + 8);
  *((_WORD *)result + 10) = 1;
  return result;
}


// Function: sub_80020CA @ 0x080020CA
_WORD *__fastcall sub_80020CA(_WORD *result, _WORD *a2)
{
  __int16 v2; // r2
  __int16 v3; // r3
  __int16 v4; // r4
  bool v5; // zf

  result[16] &= ~0x100u;
  v2 = result[2];
  v3 = result[14] & 0xFF8C | *a2;
  v4 = result[16] & 0xFDFF | ((a2[4] | a2[1]) << 8);
  v5 = result == (_WORD *)&unk_40012C00;
  if ( result != (_WORD *)&unk_40012C00 )
    v5 = result == (_WORD *)&unk_40013400;
  if ( v5 )
  {
    v4 = result[16] & 0xF1FF | ((a2[4] | a2[1]) << 8) & 0xF3FF | (a2[5] << 8) & 0xFBFF | (a2[2] << 8);
    v2 = v2 & 0xCFFF | (16 * (a2[6] | a2[7]));
  }
  result[2] = v2;
  result[14] = v3;
  result[30] = a2[3];
  result[16] = v4;
  return result;
}


// Function: sub_800213C @ 0x0800213C
void __fastcall sub_800213C(_WORD *a1, _WORD *a2)
{
  __int16 v2; // r2
  __int16 v3; // r3
  bool v4; // zf

  a1[16] &= ~0x1000u;
  v2 = a1[2];
  v3 = a1[14] & 0x8CFF | (*a2 << 8);
  v4 = a1 == (_WORD *)&unk_40012C00;
  if ( a1 != (_WORD *)&unk_40012C00 )
    v4 = a1 == (_WORD *)&unk_40013400;
  if ( v4 )
    v2 = v2 & 0xBFFF | (a2[6] << 6);
  a1[2] = v2;
  a1[14] = v3;
  a1[32] = a2[3];
  JUMPOUT(0x8002136);
}


// Function: sub_8002192 @ 0x08002192
int __fastcall sub_8002192(int *a1, unsigned __int16 *a2, int a3, int a4)
{
  int v6; // r1
  int v7; // r2
  int v8; // r3
  int v9; // r6
  __int16 v10; // r6
  __int16 v11; // r6
  __int16 v12; // r2
  bool v13; // zf
  bool v14; // zf
  bool v15; // zf
  __int16 v16; // r0
  __int16 v17; // r6
  __int16 v18; // r2
  bool v19; // zf
  bool v20; // zf
  bool v21; // zf
  __int16 v22; // r0

  v6 = a2[1];
  v7 = a2[2];
  v8 = a2[4];
  v9 = *a2;
  if ( *a2 )
  {
    if ( v9 == 4 )
    {
      sub_8002454(a1, v6, v7, v8);
      return sub_8002366(a1, a2[3], a4);
    }
    else
    {
      v13 = v9 == 8;
      v10 = *((_WORD *)a1 + 16);
      if ( v13 )
      {
        *((_WORD *)a1 + 16) = v10 & 0xFEFF;
        v11 = *((_WORD *)a1 + 16);
        v12 = v7 | a1[7] & 0xFF0C | (16 * v8);
        v13 = a1 == (int *)&unk_40012C00;
        if ( a1 != (int *)&unk_40012C00 )
          v13 = a1 == (int *)&unk_40013400;
        if ( v13 )
          goto LABEL_16;
        v14 = a1 == &TIM2_CR1;
        if ( a1 != &TIM2_CR1 )
          v14 = a1 == &TIM3_CR1;
        if ( v14 )
          goto LABEL_16;
        v15 = a1 == &TIM4_CR1;
        if ( a1 != &TIM4_CR1 )
          v15 = a1 == &TIM5_CR1;
        if ( v15 )
LABEL_16:
          v16 = v11 & 0xFDFF | ((_WORD)v6 << 8);
        else
          v16 = v11 & 0xF5FF | v6;
        *((_WORD *)a1 + 14) = v12;
        *((_WORD *)a1 + 16) = v16 | 0x100;
        return sub_8002374(a1, a2[3], a4);
      }
      else
      {
        *((_WORD *)a1 + 16) = v10 & 0xEFFF;
        v17 = *((_WORD *)a1 + 16);
        v18 = a1[7] & 0xCFF | ((_WORD)v7 << 8) | ((_WORD)v8 << 12);
        v19 = a1 == (int *)&unk_40012C00;
        if ( a1 != (int *)&unk_40012C00 )
          v19 = a1 == (int *)&unk_40013400;
        if ( v19 )
          goto LABEL_28;
        v20 = a1 == &TIM2_CR1;
        if ( a1 != &TIM2_CR1 )
          v20 = a1 == &TIM3_CR1;
        if ( v20 )
          goto LABEL_28;
        v21 = a1 == &TIM4_CR1;
        if ( a1 != &TIM4_CR1 )
          v21 = a1 == &TIM5_CR1;
        if ( v21 )
LABEL_28:
          v22 = v17 & 0xDFFF | ((_WORD)v6 << 12);
        else
          v22 = v17 & 0x7DFF | v6;
        *((_WORD *)a1 + 14) = v18;
        *((_WORD *)a1 + 16) = v22 | 0x1000;
        return sub_8002382(a1, a2[3], a4);
      }
    }
  }
  else
  {
    sub_80023B0(a1, v6, v7, v8);
    return sub_8002358(a1, a2[3], a4);
  }
}


// Function: sub_80022AE @ 0x080022AE
int __fastcall sub_80022AE(int result)
{
  *(_WORD *)(result + 4) = -1;
  *(_WORD *)result = 0;
  *(_WORD *)(result + 6) = 0;
  *(_WORD *)(result + 2) = 0;
  *(_BYTE *)(result + 8) = 0;
  return result;
}


// Function: sub_80022C0 @ 0x080022C0
__int16 *__fastcall sub_80022C0(__int16 *result, int a2)
{
  bool v2; // zf
  __int16 v3; // r1
  __int16 v4; // r1

  v2 = a2 == 0;
  v3 = *result;
  if ( v2 )
    v4 = v3 & 0xFFFE;
  else
    v4 = v3 | 1;
  *result = v4;
  return result;
}


// Function: sub_80022D4 @ 0x080022D4
int __fastcall sub_80022D4(int result, __int16 a2, int a3)
{
  bool v3; // zf
  __int16 v4; // r2
  __int16 v5; // r1

  v3 = a3 == 0;
  v4 = *(_WORD *)(result + 12);
  if ( v3 )
    v5 = v4 & ~a2;
  else
    v5 = a2 | v4;
  *(_WORD *)(result + 12) = v5;
  return result;
}


// Function: sub_80022E4 @ 0x080022E4
void sub_80022E4()
{
  JUMPOUT(0x8002340);
}


// Function: sub_8002300 @ 0x08002300
int __fastcall sub_8002300(int result, __int16 a2)
{
  *(_WORD *)(result + 28) = a2 | *(_WORD *)(result + 28) & 0xFFF7;
  return result;
}


// Function: sub_800230E @ 0x0800230E
int __fastcall sub_800230E(int result, __int16 a2)
{
  *(_WORD *)(result + 28) = *(_WORD *)(result + 28) & 0xF7FF | (a2 << 8);
  return result;
}


// Function: sub_800231E @ 0x0800231E
__int16 *__fastcall sub_800231E(__int16 *result, int a2)
{
  bool v2; // zf
  __int16 v3; // r1
  __int16 v4; // r1

  v2 = a2 == 0;
  v3 = *result;
  if ( v2 )
    v4 = v3 & 0xFFFB;
  else
    v4 = v3 | 4;
  *result = v4;
  return result;
}


// Function: sub_8002332 @ 0x08002332
int __fastcall sub_8002332(int result, __int16 a2)
{
  *(_WORD *)(result + 8) &= 0xFFF8u;
  *(_WORD *)(result + 8) |= a2;
  return result;
}


// Function: sub_8002346 @ 0x08002346
int __fastcall sub_8002346(int result, __int16 a2)
{
  *(_WORD *)(result + 36) = a2;
  return result;
}


// Function: sub_800234A @ 0x0800234A
int __fastcall sub_800234A(int result, __int16 a2)
{
  *(_WORD *)(result + 44) = a2;
  return result;
}


// Function: sub_8002352 @ 0x08002352
int __fastcall sub_8002352(int result, __int16 a2)
{
  *(_WORD *)(result + 64) = a2;
  return result;
}


// Function: sub_8002358 @ 0x08002358
int __fastcall sub_8002358(int result, __int16 a2)
{
  *(_WORD *)(result + 24) &= 0xFFF3u;
  *(_WORD *)(result + 24) |= a2;
  return result;
}


// Function: sub_8002366 @ 0x08002366
int __fastcall sub_8002366(int result, __int16 a2)
{
  *(_WORD *)(result + 24) &= 0xF3FFu;
  *(_WORD *)(result + 24) |= a2 << 8;
  return result;
}


// Function: sub_8002374 @ 0x08002374
void __fastcall sub_8002374(int a1)
{
  *(_WORD *)(a1 + 28) &= 0xFFF3u;
  JUMPOUT(0x8002308);
}


// Function: sub_8002382 @ 0x08002382
void __fastcall sub_8002382(int a1)
{
  *(_WORD *)(a1 + 28) &= 0xF3FFu;
  JUMPOUT(0x8002316);
}


// Function: sub_8002390 @ 0x08002390
int __fastcall sub_8002390(int a1)
{
  return *(unsigned __int16 *)(a1 + 52);
}


// Function: sub_8002394 @ 0x08002394
int __fastcall sub_8002394(int a1)
{
  return *(unsigned __int16 *)(a1 + 56);
}


// Function: sub_8002398 @ 0x08002398
BOOL __fastcall sub_8002398(int a1, __int16 a2)
{
  return (unsigned __int16)(*(_WORD *)(a1 + 16) & a2) != 0;
}


// Function: sub_80023A6 @ 0x080023A6
// attributes: thunk
void sub_80023A6()
{
  JUMPOUT(0x80023AA);
}


// Function: sub_80023A8 @ 0x080023A8
int __fastcall sub_80023A8(int result, __int16 a2)
{
  *(_WORD *)(result + 16) = ~a2;
  return result;
}


// Function: sub_80023B0 @ 0x080023B0
int *__fastcall sub_80023B0(int *result, __int16 a2, __int16 a3, __int16 a4)
{
  __int16 v4; // r4
  __int16 v5; // r2
  bool v6; // zf
  bool v7; // zf
  bool v8; // zf
  __int16 v9; // r1

  *((_WORD *)result + 16) &= ~1u;
  v4 = *((_WORD *)result + 16);
  v5 = a3 | result[6] & 0xFF0C | (16 * a4);
  v6 = result == (int *)&unk_40012C00;
  if ( result != (int *)&unk_40012C00 )
    v6 = result == (int *)&unk_40013400;
  if ( v6 )
    goto LABEL_11;
  v7 = result == &TIM2_CR1;
  if ( result != &TIM2_CR1 )
    v7 = result == &TIM3_CR1;
  if ( v7 )
    goto LABEL_11;
  v8 = result == &TIM4_CR1;
  if ( result != &TIM4_CR1 )
    v8 = result == &TIM5_CR1;
  if ( v8 )
LABEL_11:
    v9 = a2 | 1 | v4 & 0xFFFD;
  else
    v9 = a2 | v4 & 0xFFF5 | 1;
  *((_WORD *)result + 12) = v5;
  *((_WORD *)result + 16) = v9;
  return result;
}


// Function: sub_8002454 @ 0x08002454
int *__fastcall sub_8002454(int *result, __int16 a2, __int16 a3, __int16 a4)
{
  __int16 v4; // r4
  __int16 v5; // r2
  bool v6; // zf
  bool v7; // zf
  bool v8; // zf
  __int16 v9; // r1

  *((_WORD *)result + 16) &= ~0x10u;
  v4 = *((_WORD *)result + 16);
  v5 = result[6] & 0xCFF | (a4 << 12) | (a3 << 8);
  v6 = result == (int *)&unk_40012C00;
  if ( result != (int *)&unk_40012C00 )
    v6 = result == (int *)&unk_40013400;
  if ( v6 )
    goto LABEL_11;
  v7 = result == &TIM2_CR1;
  if ( result != &TIM2_CR1 )
    v7 = result == &TIM3_CR1;
  if ( v7 )
    goto LABEL_11;
  v8 = result == &TIM4_CR1;
  if ( result != &TIM4_CR1 )
    v8 = result == &TIM5_CR1;
  if ( v8 )
LABEL_11:
    v9 = v4 & 0xFFDF | (16 * a2);
  else
    v9 = a2 | v4 & 0xFF5F;
  *((_WORD *)result + 12) = v5;
  *((_WORD *)result + 16) = v9 | 0x10;
  return result;
}


// Function: sub_80024CC @ 0x080024CC
void __noreturn sub_80024CC()
{
  int v0; // r0

  sub_80024E2();
  v0 = sub_80015B8();
  sub_80024E6(v0);
}


// Function: sub_80024E2 @ 0x080024E2
int sub_80024E2()
{
  return 1;
}


// Function: sub_80024E6 @ 0x080024E6
void __fastcall __noreturn sub_80024E6(int a1)
{
  sub_80024F8(a1);
}


// Function: sub_80024F8 @ 0x080024F8
void __noreturn sub_80024F8()
{
  while ( 1 )
    __breakpoint(171);
}


// Function: App_StartCode_08004130 @ 0x08004130
unsigned __int8 *__fastcall App_StartCode_08004130(unsigned __int8 *result, unsigned int a2, signed int a3, int a4)
{
  _BYTE *v4; // r5
  int v5; // r4
  signed int v6; // r9
  unsigned __int16 v7; // lr
  unsigned int v8; // r6
  bool v9; // cc
  bool v10; // cf
  int v11; // r3
  signed int v12; // r9
  unsigned __int16 v13; // lr
  unsigned int v14; // r6
  bool v15; // cc
  bool v16; // cf
  int v17; // r3
  signed int v18; // r9
  unsigned __int16 v19; // lr
  unsigned int v20; // r6
  bool v21; // cc
  bool v22; // cf

  v5 = *result;
  if ( a4 )
  {
    if ( a4 == 1 )
    {
      v11 = 0;
      if ( *result )
      {
        do
        {
          v12 = (unsigned __int8)(a3 + result[1]);
          v13 = v11;
          v14 = a3;
          v15 = a3 < v12;
          if ( a3 < v12 )
          {
            v4 = (char *)&unk_20000008 + 200 * a3 + a2;
            v15 = a3 < v12;
          }
          if ( v15 )
          {
            do
            {
              v16 = v14 >= 0x10;
              if ( v14 < 0x10 )
                v16 = a2 >= 0xC8;
              if ( !v16 )
                *v4 ^= *(_BYTE *)(v13 + *((_DWORD *)result + 1));
              v13 += v5;
              ++v14;
              v4 += 200;
            }
            while ( (int)v14 < v12 );
          }
          ++v11;
          ++a2;
        }
        while ( v11 < v5 );
      }
    }
    else
    {
      v17 = 0;
      if ( *result )
      {
        do
        {
          v18 = (unsigned __int8)(a3 + result[1]);
          v19 = v17;
          v20 = a3;
          v21 = a3 < v18;
          if ( a3 < v18 )
          {
            v4 = (char *)&unk_20000008 + 200 * a3 + a2;
            v21 = a3 < v18;
          }
          if ( v21 )
          {
            do
            {
              v22 = v20 >= 0x10;
              if ( v20 < 0x10 )
                v22 = a2 >= 0xC8;
              if ( !v22 )
                *v4 &= *(_BYTE *)(v19 + *((_DWORD *)result + 1));
              v19 += v5;
              ++v20;
              v4 += 200;
            }
            while ( (int)v20 < v18 );
          }
          ++v17;
          ++a2;
        }
        while ( v17 < v5 );
      }
    }
  }
  else if ( *result )
  {
    do
    {
      v6 = (unsigned __int8)(a3 + result[1]);
      v7 = a4;
      v8 = a3;
      v9 = a3 < v6;
      if ( a3 < v6 )
      {
        v4 = (char *)&unk_20000008 + 200 * a3 + a2;
        v9 = a3 < v6;
      }
      if ( v9 )
      {
        do
        {
          v10 = v8 >= 0x10;
          if ( v8 < 0x10 )
            v10 = a2 >= 0xC8;
          if ( !v10 )
            *v4 |= *(_BYTE *)(v7 + *((_DWORD *)result + 1));
          v7 += v5;
          ++v8;
          v4 += 200;
        }
        while ( (int)v8 < v6 );
      }
      ++a4;
      ++a2;
    }
    while ( a4 < v5 );
  }
  return result;
}


// Function: sub_8004258 @ 0x08004258
void __fastcall sub_8004258(unsigned __int8 *a1, unsigned int a2, int a3, char a4, char a5)
{
  int v7; // r11
  char v9; // r8
  unsigned __int16 v10; // r0
  signed int v11; // r1
  unsigned int v12; // r2
  _BYTE *v13; // r3
  int v14; // r3
  signed int v15; // r0
  unsigned int v16; // r2
  unsigned int v17; // r1
  bool v18; // cf
  unsigned int v19; // r1
  bool v20; // cf
  int v21; // r3
  _BYTE *v22; // lr
  _BYTE *i; // r10
  unsigned int v24; // r1
  bool v25; // cf
  unsigned __int8 v26; // [sp+0h] [bp-48h]
  char v27; // [sp+1h] [bp-47h]
  int v28; // [sp+4h] [bp-44h]
  unsigned int v29; // [sp+8h] [bp-40h]
  _BYTE v30[20]; // [sp+Ch] [bp-3Ch] BYREF
  int v31; // [sp+20h] [bp-28h]

  v31 = a3;
  v28 = *a1;
  v7 = 0;
  if ( *a1 )
  {
    v9 = 8 - a4;
    v27 = 255 << (8 - a4);
    v26 = v31 - 1;
    v29 = (unsigned __int8)v31;
    do
    {
      if ( a5 == 2 )
        sub_803060C(v30, 17, 255);
      else
        sub_8030648(v30, 17);
      v10 = v7;
      v11 = (unsigned __int8)(v31 + a1[1]);
      v12 = v29;
      v13 = &v30[v29];
      while ( (int)v12 < v11 && v12 < 0x11 )
      {
        *v13++ = *(_BYTE *)(v10 + *((_DWORD *)a1 + 1));
        v10 += v28;
        ++v12;
      }
      LOBYTE(v14) = 0;
      v15 = (unsigned __int8)v31;
      if ( (_BYTE)v31 )
        v15 = v26;
      v16 = (unsigned __int8)(a1[1] + v31);
      if ( a5 )
      {
        if ( a5 == 1 )
        {
          while ( (int)v16 >= v15 )
          {
            if ( v16 < 0x11 )
            {
              v19 = (unsigned __int8)v30[v16];
              v30[v16] = v14 | (v19 >> a4);
              v14 = v19 << v9;
            }
            v20 = v16 >= 0x10;
            if ( v16 < 0x10 )
              v20 = a2 >= 0xC8;
            if ( !v20 )
              byte_20000008[200 * v16 + a2] ^= v30[v16];
            if ( !v16 )
              break;
            v16 = (unsigned __int8)(v16 - 1);
          }
        }
        else
        {
          LOBYTE(v21) = v27;
          v22 = &v30[v16];
          for ( i = &byte_20000008[200 * v16 + a2]; (int)v16 >= v15; i -= 200 )
          {
            if ( v16 < 0x11 )
            {
              v24 = (unsigned __int8)*v22;
              *v22 = v21 | (v24 >> a4);
              v21 = v24 << v9;
            }
            v25 = v16 >= 0x10;
            if ( v16 < 0x10 )
              v25 = a2 >= 0xC8;
            if ( !v25 )
              *i &= *v22;
            if ( !v16 )
              break;
            v16 = (unsigned __int8)(v16 - 1);
            --v22;
          }
        }
      }
      else
      {
        while ( (int)v16 >= v15 )
        {
          if ( v16 < 0x11 )
          {
            v17 = (unsigned __int8)v30[v16];
            v30[v16] = v14 | (v17 >> a4);
            v14 = v17 << v9;
          }
          v18 = v16 >= 0x10;
          if ( v16 < 0x10 )
            v18 = a2 >= 0xC8;
          if ( !v18 )
            byte_20000008[200 * v16 + a2] |= v30[v16];
          if ( !v16 )
            break;
          v16 = (unsigned __int8)(v16 - 1);
        }
      }
      ++v7;
      ++a2;
    }
    while ( v7 < v28 );
  }
  JUMPOUT(0x8004D7E);
}


// Function: sub_80043F2 @ 0x080043F2
_BYTE *__fastcall sub_80043F2(_BYTE *result, unsigned int a2, int a3, int a4, unsigned __int8 a5)
{
  _BYTE *v5; // r5
  char v6; // r10
  int v7; // r7
  int v8; // r8
  char v10; // r9
  unsigned __int16 v11; // r0
  int v12; // r1
  int v13; // r2
  _BYTE *v14; // r3
  bool v15; // cc
  int v16; // r1
  signed int v17; // r2
  unsigned int v18; // r12
  _BYTE *v19; // lr
  _BYTE *v20; // r6
  int v21; // r0
  int v22; // r3
  bool v23; // cf
  _BYTE *v24; // lr
  _BYTE *v25; // r6
  int v26; // r0
  int v27; // r3
  bool v28; // cf
  int v29; // r1
  _BYTE *v30; // lr
  _BYTE *v31; // r6
  int v32; // r0
  int v33; // r3
  bool v34; // cf
  signed int v35; // [sp+0h] [bp-40h]
  unsigned __int8 v36; // [sp+4h] [bp-3Ch]
  _BYTE v37[16]; // [sp+8h] [bp-38h] BYREF
  int v38; // [sp+18h] [bp-28h]
  int v39; // [sp+1Ch] [bp-24h]

  v38 = a3;
  v39 = a4;
  v5 = result;
  v6 = a4;
  v7 = (unsigned __int8)*result;
  v8 = 0;
  if ( *result )
  {
    v10 = 8 - a4;
    v36 = 255 >> (8 - a4);
    v35 = (unsigned __int8)v38;
    do
    {
      if ( a5 == 2 )
        sub_803060C(v37, 16, 255);
      else
        memset(v37, 0, sizeof(v37));
      v11 = v8;
      v12 = (unsigned __int8)(v38 + v5[1]);
      v13 = v35;
      v14 = (_BYTE *)(unsigned __int8)v38;
      v15 = (unsigned __int8)v38 < v12;
      if ( (unsigned __int8)v38 < v12 )
      {
        v14 = &v37[v35];
        v15 = v35 < v12;
      }
      if ( v15 )
      {
        do
        {
          *v14++ = *(_BYTE *)(v11 + *((_DWORD *)v5 + 1));
          v11 += v7;
          ++v13;
        }
        while ( v13 < v12 );
      }
      v16 = 0;
      v17 = (unsigned __int8)(v5[1] + v38 + 1);
      if ( (unsigned int)v17 >= 0x10 )
        v17 = 15;
      v18 = v35;
      result = (_BYTE *)a5;
      if ( a5 )
      {
        if ( a5 == 1 )
        {
          if ( v17 >= v35 )
          {
            v24 = &v37[v35];
            v25 = &byte_20000008[200 * v35 + a2];
            do
            {
              v26 = (unsigned __int8)*v24;
              v27 = (v26 << v6) | v16;
              *v24 = v27;
              v16 = v26 >> v10;
              v28 = v18 >= 0x10;
              if ( v18 < 0x10 )
                v28 = a2 >= 0xC8;
              if ( !v28 )
                *v25 ^= v27;
              result = (_BYTE *)(v18 + 1);
              v18 = (unsigned __int8)(v18 + 1);
              v25 += 200;
              ++v24;
            }
            while ( v17 >= (int)v18 );
          }
        }
        else
        {
          v29 = v36;
          if ( v17 >= v35 )
          {
            v30 = &v37[v35];
            v31 = &byte_20000008[200 * v35 + a2];
            do
            {
              v32 = (unsigned __int8)*v30;
              v33 = (v32 << v6) | v29;
              *v30 = v33;
              v29 = v32 >> v10;
              v34 = v18 >= 0x10;
              if ( v18 < 0x10 )
                v34 = a2 >= 0xC8;
              if ( !v34 )
                *v31 &= v33;
              result = (_BYTE *)(v18 + 1);
              v18 = (unsigned __int8)(v18 + 1);
              v31 += 200;
              ++v30;
            }
            while ( v17 >= (int)v18 );
          }
        }
      }
      else if ( v17 >= v35 )
      {
        v19 = &v37[v35];
        v20 = &byte_20000008[200 * v35 + a2];
        do
        {
          v21 = (unsigned __int8)*v19;
          v22 = (v21 << v6) | v16;
          *v19 = v22;
          v16 = v21 >> v10;
          v23 = v18 >= 0x10;
          if ( v18 < 0x10 )
            v23 = a2 >= 0xC8;
          if ( !v23 )
            *v20 |= v22;
          result = (_BYTE *)(v18 + 1);
          v18 = (unsigned __int8)(v18 + 1);
          v20 += 200;
          ++v19;
        }
        while ( v17 >= (int)v18 );
      }
      ++v8;
      ++a2;
    }
    while ( v8 < v7 );
  }
  return result;
}


// Function: sub_8004596 @ 0x08004596
unsigned __int8 *__fastcall sub_8004596(int a1, unsigned int a2, unsigned int a3, int a4)
{
  unsigned int v4; // r4
  signed int v5; // r2
  int v7; // [sp+0h] [bp-10h]
  int v8; // [sp+0h] [bp-10h]

  v7 = a4;
  if ( *(_DWORD *)(a1 + 4) )
  {
    v4 = a3 & 7;
    v5 = a3 >> 3;
    if ( !v4 )
      return App_StartCode_08004130((unsigned __int8 *)a1, a2, v5, a4);
    if ( v4 >= 5 && (unsigned __int8)(v5 + 1) < 0xEu )
    {
      sub_8004258((unsigned __int8 *)a1, a2, (unsigned __int8)(v5 + 1), 8 - v4, a4);
      return (unsigned __int8 *)v8;
    }
    sub_80043F2((_BYTE *)a1, a2, v5, v4, a4);
  }
  return (unsigned __int8 *)v7;
}


// Function: sub_80045D4 @ 0x080045D4
unsigned int __fastcall sub_80045D4(
        unsigned __int8 *a1,
        unsigned int a2,
        unsigned int a3,
        unsigned int a4,
        unsigned __int8 a5,
        unsigned __int8 a6,
        char a7,
        char a8)
{
  unsigned int result; // r0
  signed int v9; // r2
  unsigned int v10; // r3
  int v11; // r3
  unsigned int v12; // r7
  _BYTE *v13; // r10
  char *v14; // r9
  char *v15; // r8
  bool v16; // cc
  unsigned __int16 v17; // r6
  signed int v18; // r7
  signed int v19; // r12
  _BYTE *v20; // lr
  unsigned int v21; // r0
  bool v22; // zf
  signed int v23; // r6
  unsigned __int8 v24; // r0
  _BYTE *v25; // r6
  int v26; // r7
  int v27; // lr
  int j; // r12
  char v29; // lr
  int v30; // r0
  bool v31; // zf
  char v32; // r12
  char v33; // r0
  char v34; // r0
  char v35; // r0
  char v36; // r12
  char v37; // r0
  bool v38; // cf
  char v39; // r0
  char v40; // r12
  char v41; // r0
  unsigned int v42; // [sp+0h] [bp-68h]
  unsigned __int16 i; // [sp+10h] [bp-58h]
  char v44; // [sp+14h] [bp-54h]
  unsigned int v45; // [sp+18h] [bp-50h]
  int v46; // [sp+1Ch] [bp-4Ch]
  int v47; // [sp+20h] [bp-48h] BYREF
  int v48; // [sp+24h] [bp-44h]
  int v49; // [sp+28h] [bp-40h]
  int v50; // [sp+2Ch] [bp-3Ch]
  int v51; // [sp+30h] [bp-38h] BYREF
  int v52; // [sp+34h] [bp-34h]
  int v53; // [sp+38h] [bp-30h]
  int v54; // [sp+3Ch] [bp-2Ch]
  unsigned __int8 *v55; // [sp+40h] [bp-28h]

  v55 = a1;
  result = a4;
  if ( *((_DWORD *)v55 + 1) )
  {
    v44 = a3 & 7;
    v9 = a3 >> 3;
    v10 = *v55;
    if ( result >= v10 )
      LOWORD(result) = 0;
    if ( a5 >= v10 )
      a5 = 0;
    if ( a6 >= 0x10u )
      a6 = 15;
    if ( !a5 )
      a5 = -1;
    v46 = (unsigned __int8)(v10 - result);
    v11 = 0;
    for ( i = result; ; ++i )
    {
      result = v46;
      v16 = v11 < v46;
      if ( v11 < v46 )
      {
        result = a5;
        v16 = v11 < a5;
      }
      if ( !v16 )
        break;
      v47 = 0;
      v48 = 0;
      v49 = 0;
      v50 = 0;
      v17 = i;
      v18 = (unsigned __int8)(v9 + v55[1]);
      v19 = v9;
      if ( v9 < v18 )
      {
        v20 = (char *)&v47 + v9;
        do
        {
          v21 = *(unsigned __int8 *)(v17 + *((_DWORD *)v55 + 1));
          *v20 = v21;
          v22 = a6 == 0;
          if ( a6 )
          {
            *v20 = v21 >> a6;
            v22 = v19 == v9;
          }
          if ( !v22 )
            *(v20 - 1) |= (_BYTE)v21 << (8 - a6);
          v17 += *v55;
          ++v19;
          ++v20;
        }
        while ( v19 < v18 );
      }
      v23 = (unsigned __int8)(v55[1] + v9 + 1);
      if ( a7 == 2 )
      {
        v24 = 0;
        v51 = 0;
        v52 = 0;
        v53 = 0;
        v54 = 0;
        if ( (unsigned int)v9 < 0x10 )
        {
          v25 = (char *)&v51 + v9;
          v26 = 16 - v9;
          do
          {
            v27 = *((unsigned __int8 *)&v47 + v9 + ((int)v24 >> 1));
            if ( (v24 & 1) != 0 )
              v27 = (unsigned int)v27 >> 4;
            for ( j = 0; j < 8; ++j )
              *v25 |= ((v27 >> (j / 2)) & 1) << j;
            ++v24;
            ++v25;
            --v26;
          }
          while ( v26 );
        }
        v47 = v51;
        v48 = v52;
        v49 = v53;
        v50 = v54;
        v23 = (unsigned __int8)(v9 + 2 * v55[1] + 1);
      }
      if ( (unsigned int)v23 >= 0x10 )
        v23 = 15;
      v12 = v9;
      v29 = 0;
      if ( v23 >= v9 )
      {
        v15 = (char *)&v47 + v9;
        v14 = &byte_20000008[200 * v9 + a2];
        v13 = &byte_20000008[200 * v9];
        v42 = v11 + a2;
        v45 = v11 + a2;
        do
        {
          if ( v44 )
          {
            v30 = (unsigned __int8)*v15;
            *v15 = v29 | (v30 << v44);
            v29 = v30 >> (8 - v44);
          }
          v31 = a7 == 1;
          if ( a7 != 1 )
            v31 = a7 == 2;
          if ( v31 )
          {
            if ( v12 < 0x10 )
            {
              if ( v45 < 0xC8 )
              {
                v32 = v13[v42];
                v33 = *v15;
                if ( a8 )
                  v34 = v33 ^ v32;
                else
                  v34 = v33 | v32;
                v13[v42] = v34;
              }
              if ( v45 + 1 < 0xC8 )
              {
                v35 = v13[v42 + 1];
                v36 = *v15;
                if ( a8 )
                  v37 = v36 ^ v35;
                else
                  v37 = v36 | v35;
                v13[v42 + 1] = v37;
              }
            }
          }
          else
          {
            v38 = v12 >= 0x10;
            if ( v12 < 0x10 )
              v38 = a2 >= 0xC8;
            if ( !v38 )
            {
              v39 = *v15;
              v40 = *v14;
              if ( a8 )
                v41 = v39 ^ v40;
              else
                v41 = v39 | v40;
              *v14 = v41;
            }
          }
          v12 = (unsigned __int8)(v12 + 1);
          v13 += 200;
          v14 += 200;
          ++v15;
        }
        while ( v23 >= (int)v12 );
      }
      ++v11;
      ++a2;
    }
  }
  return result;
}


// Function: sub_80048B4 @ 0x080048B4
int __fastcall sub_80048B4(char *a1, _BYTE *a2, unsigned int a3)
{
  unsigned __int8 v6; // r7
  unsigned __int8 v7; // r4
  char v8; // t1

  v6 = 0;
  v7 = 0;
  if ( a3 < 0x4A && a3 )
  {
    do
    {
      v8 = *a1++;
      *a2 = v8;
      ++v6;
      if ( sub_8030650(a2) )
      {
        *a2 = 16;
        ++a1;
        ++v6;
      }
      ++a2;
      ++v7;
    }
    while ( v6 < a3 );
  }
  return v7;
}


// Function: sub_80048F2 @ 0x080048F2
unsigned int __fastcall sub_80048F2(unsigned __int8 *a1)
{
  unsigned int result; // r0
  unsigned __int8 *v2; // r1
  int v3; // r2

  result = a1[1] | (*a1 << 8);
  v2 = (unsigned __int8 *)&unk_8004934;
  v3 = 103;
  while ( (v2[3] | (v2[2] << 8)) < result )
  {
    v2 += 6;
    if ( !--v3 )
      goto LABEL_6;
  }
  if ( result >= (v2[1] | (*v2 << 8)) )
  {
    LOWORD(result) = result + *((_WORD *)v2 + 2) - _byteswap_ushort(*(_WORD *)v2);
    return (unsigned __int16)result;
  }
LABEL_6:
  LOWORD(result) = -1;
  return (unsigned __int16)result;
}


// Function: sub_8004BA0 @ 0x08004BA0
unsigned int __fastcall sub_8004BA0(int a1, char *a2, char a3, _BYTE *a4, unsigned __int8 a5, char a6)
{
  unsigned __int8 *v7; // r5
  unsigned __int8 v8; // r6
  char v10; // r8
  unsigned int result; // r0
  bool v12; // zf
  int v13; // r9
  int v14; // r11
  unsigned int v15; // r11
  int v16; // r0
  unsigned __int8 v17; // r2
  int v18; // r0
  int v19; // r8
  int v20; // r4
  unsigned int v21; // r9
  int v22; // r9
  int v23; // r0
  unsigned __int8 v24; // r2
  _BYTE v25[4]; // [sp+10h] [bp-38h] BYREF
  unsigned __int8 v26[4]; // [sp+14h] [bp-34h] BYREF
  int v27; // [sp+18h] [bp-30h]
  int v28; // [sp+1Ch] [bp-2Ch]
  int v29; // [sp+20h] [bp-28h]

  v7 = (unsigned __int8 *)a2;
  v8 = a3;
  v25[0] = 0;
  v29 = 0;
  v10 = 0;
  v28 = 1;
  result = (unsigned __int8)byte_2000104D << 24;
  if ( (byte_2000104D & 0x80) == 0 )
  {
    result = sub_80048B4(a2, byte_20001D90, a3);
    v8 = result;
    v7 = byte_20001D90;
  }
  if ( a1 != 6 )
  {
    v12 = a1 == 7;
    if ( a1 != 7 )
      v12 = a1 == 8;
    if ( v12 || a1 == 9 )
    {
      result = 1;
      v29 = 1;
      if ( a1 == 8 )
      {
        v10 = 1;
      }
      else
      {
        if ( a1 != 9 )
          goto LABEL_14;
        v10 = 2;
      }
      result = 2;
      v28 = 2;
    }
    while ( 1 )
    {
LABEL_14:
      if ( !v8 )
        return result;
      v13 = 0;
      if ( v29 )
      {
        v13 = sub_8030650(v7);
        if ( v13 )
        {
          a1 = 11;
          if ( v8 < 2u )
            v15 = 0xFFFF;
          else
            v15 = sub_80048F2(v7);
          sub_80055A4(v26, 11, v15, v25);
          if ( v15 == 0xFFFF )
            goto LABEL_28;
          goto LABEL_24;
        }
        a1 = 10;
      }
      v14 = sub_802EBA0(a1, *v7);
      sub_80055A4(v26, a1, v14, v25);
      if ( v14 == 255 )
        goto LABEL_28;
LABEL_24:
      if ( v27 )
      {
        LOBYTE(v16) = 0;
        v17 = a5;
        if ( (a5 & 0x80u) != 0 )
        {
          v16 = -(char)a5;
          v17 = 0;
        }
        sub_80045D4(v26, (unsigned __int8)*a4, v17, 0, 0, v16, v10, a6);
      }
LABEL_28:
      LOBYTE(result) = *a4 + v28 * (v25[0] + v26[0]);
      *a4 = result;
      result = (unsigned __int8)result;
      if ( (unsigned __int8)result >= 0xC8u )
        return result;
      if ( v13 && v8 >= 2u )
      {
        v7 += 2;
        v8 -= 2;
      }
      else
      {
        ++v7;
        --v8;
      }
    }
  }
  while ( v8 )
  {
    v18 = sub_8030664(v7);
    v19 = v18;
    if ( v18 == 2 )
    {
      v20 = 10;
    }
    else
    {
      if ( v18 == 1 )
      {
        v20 = 11;
LABEL_38:
        if ( v8 < 2u )
          v21 = 0xFFFF;
        else
          v21 = sub_80048F2(v7);
        sub_80055A4(v26, v20, v21, v25);
        if ( v21 == 0xFFFF )
          goto LABEL_49;
        goto LABEL_45;
      }
      v20 = 3;
      if ( v18 )
        goto LABEL_38;
    }
    v22 = sub_802EBA0(v20, *v7);
    sub_80055A4(v26, v20, v22, v25);
    if ( v22 == 255 )
      goto LABEL_49;
LABEL_45:
    if ( v27 )
    {
      LOBYTE(v23) = 0;
      v24 = a5;
      if ( (a5 & 0x80u) != 0 )
      {
        v23 = -(char)a5;
        v24 = 0;
      }
      sub_80045D4(v26, (unsigned __int8)*a4, v24, 0, 0, v23, 0, a6);
    }
LABEL_49:
    *a4 += v25[0] + v26[0];
    result = (unsigned __int8)*a4;
    if ( result >= 0xC8 )
      return result;
    if ( v19 == 1 && v8 >= 2u )
    {
      v7 += 2;
      v8 -= 2;
    }
    else
    {
      ++v7;
      --v8;
    }
  }
  return result;
}


// Function: sub_8004D84 @ 0x08004D84
void __fastcall sub_8004D84(int a1, char *a2, char a3, unsigned __int8 *a4, unsigned __int8 a5, char a6)
{
  unsigned __int8 *v7; // r8
  unsigned __int8 v8; // r6
  char v10; // r5
  bool v11; // zf
  int v12; // r9
  int v13; // r11
  unsigned int v14; // r11
  int v15; // r0
  unsigned __int8 v16; // r2
  unsigned __int8 v17; // r0
  int v18; // r0
  int v19; // r5
  int v20; // r4
  unsigned int v21; // r9
  int v22; // r9
  int v23; // r0
  unsigned __int8 v24; // r2
  _BYTE v25[4]; // [sp+10h] [bp-38h] BYREF
  unsigned __int8 v26[4]; // [sp+14h] [bp-34h] BYREF
  int v27; // [sp+18h] [bp-30h]
  int v28; // [sp+1Ch] [bp-2Ch]
  int v29; // [sp+20h] [bp-28h]

  v7 = (unsigned __int8 *)a2;
  v8 = a3;
  v25[0] = 0;
  v29 = 0;
  v10 = 0;
  v28 = 1;
  if ( (byte_2000104D & 0x80) == 0 )
  {
    v8 = sub_80048B4(a2, byte_20001D90, a3);
    v7 = byte_20001D90;
  }
  if ( a1 != 6 )
  {
    v11 = a1 == 7;
    if ( a1 != 7 )
      v11 = a1 == 8;
    if ( !v11 && a1 != 9 )
    {
      v10 = 2;
      goto LABEL_15;
    }
    v29 = 1;
    if ( a1 == 8 )
    {
      v10 = 1;
    }
    else
    {
      if ( a1 != 9 )
        goto LABEL_15;
      v10 = 2;
    }
    v28 = 2;
    while ( 1 )
    {
LABEL_15:
      if ( !v8 )
        goto LABEL_54;
      v12 = 0;
      if ( v29 )
      {
        v12 = sub_8030650(v7);
        if ( v12 )
        {
          a1 = 11;
          if ( v8 < 2u )
            v14 = 0xFFFF;
          else
            v14 = sub_80048F2(v7);
          sub_80055A4(v26, 11, v14, v25);
          if ( v14 == 0xFFFF )
            goto LABEL_29;
          goto LABEL_25;
        }
        a1 = 10;
      }
      v13 = sub_802EBA0(a1, *v7);
      sub_80055A4(v26, a1, v13, v25);
      if ( v13 == 255 )
        goto LABEL_29;
LABEL_25:
      if ( v27 )
      {
        LOBYTE(v15) = 0;
        v16 = a5;
        if ( (a5 & 0x80u) != 0 )
        {
          v15 = -(char)a5;
          v16 = 0;
        }
        sub_80045D4(v26, *a4, v16, 0, 0, v15, v10, a6);
      }
LABEL_29:
      v17 = *a4 + v28 * (v25[0] + v26[0]);
      *a4 = v17;
      if ( v17 >= 0xC8u )
        goto LABEL_54;
      if ( v12 && v8 >= 2u )
      {
        v7 += 2;
        v8 -= 2;
      }
      else
      {
        ++v7;
        --v8;
      }
    }
  }
  while ( 1 )
  {
    if ( !v8 )
LABEL_54:
      JUMPOUT(0x8004D7E);
    v18 = sub_8030664(v7);
    v19 = v18;
    if ( v18 == 2 )
    {
      v20 = 10;
    }
    else
    {
      if ( v18 == 1 )
      {
        v20 = 11;
LABEL_39:
        if ( v8 < 2u )
          v21 = 0xFFFF;
        else
          v21 = sub_80048F2(v7);
        sub_80055A4(v26, v20, v21, v25);
        if ( v21 == 0xFFFF )
          goto LABEL_50;
        goto LABEL_46;
      }
      v20 = 3;
      if ( v18 )
        goto LABEL_39;
    }
    v22 = sub_802EBA0(v20, *v7);
    sub_80055A4(v26, v20, v22, v25);
    if ( v22 == 255 )
      goto LABEL_50;
LABEL_46:
    if ( v27 )
    {
      LOBYTE(v23) = 0;
      v24 = a5;
      if ( (a5 & 0x80u) != 0 )
      {
        v23 = -(char)a5;
        v24 = 0;
      }
      sub_80045D4(v26, *a4, v24, 0, 0, v23, 0, a6);
    }
LABEL_50:
    *a4 += v25[0] + v26[0];
    if ( *a4 >= 0xC8u )
      goto LABEL_54;
    if ( v19 == 1 && v8 >= 2u )
    {
      v7 += 2;
      v8 -= 2;
    }
    else
    {
      ++v7;
      --v8;
    }
  }
}


// Function: sub_8004F70 @ 0x08004F70
int __fastcall sub_8004F70(unsigned __int8 *a1, _BYTE *a2, int a3, int a4, char a5)
{
  unsigned int v8; // r0
  unsigned int v9; // r9
  int v10; // r8
  bool v11; // zf
  int v12; // r0
  int result; // r0
  _BYTE v14[4]; // [sp+10h] [bp-28h] BYREF
  unsigned __int8 v15[4]; // [sp+14h] [bp-24h] BYREF
  int v16; // [sp+18h] [bp-20h]

  v8 = sub_80048F2(a1);
  v9 = v8;
  if ( a4 )
    v10 = 2;
  else
    v10 = 1;
  sub_80055A4(v15, 11, v8, v14);
  v11 = v9 == 0xFFFF;
  if ( v9 != 0xFFFF )
    v11 = v16 == 0;
  if ( !v11 )
  {
    LOBYTE(v12) = 0;
    if ( a3 < 0 )
    {
      v12 = -a3;
      LOBYTE(a3) = 0;
    }
    sub_80045D4(v15, (unsigned __int8)*a2, (unsigned __int8)a3, 0, 0, v12, a4, a5);
  }
  result = (unsigned __int8)*a2 + v10 * (v14[0] + v15[0]);
  *a2 = result;
  return result;
}


// Function: sub_8004FE4 @ 0x08004FE4
void __fastcall sub_8004FE4(
        int *a1,
        int a2,
        unsigned __int8 *a3,
        int a4,
        unsigned int a5,
        unsigned __int8 a6,
        int a7,
        int a8)
{
  int v12; // r1
  int v13; // r0
  int v14; // r0
  int v15; // r11
  int v16; // r0
  unsigned __int8 v17; // r6
  int v18; // r0
  bool v19; // zf
  int v20; // r0
  unsigned __int8 v21; // r4
  unsigned __int8 v22; // [sp+14h] [bp-2Ch]

  v22 = *a3;
  v12 = *((unsigned __int8 *)a1 + 5);
  v13 = *a1;
  if ( *((_BYTE *)a1 + 4) == 6 )
    v14 = sub_8030528(v13, v12);
  else
    v14 = sub_802FD28(v13, v12);
  v15 = v14;
  sub_80050A6(*((unsigned __int8 *)a1 + 4), *a1, v14, a3, a4, a5, a6, a7, a8);
  v16 = sub_802FD98(*((unsigned __int8 *)a1 + 4), *a1, v15, a5, 0, 0);
  if ( v16 == *a3 - v22 )
  {
    v17 = a7 - v16;
    v18 = *((unsigned __int8 *)a1 + 4);
    v19 = v18 == 4;
    if ( v18 == 4 )
      v19 = *(_BYTE *)(a2 + 4) == 7;
    if ( v19 )
      LOBYTE(a4) = a4 + 3;
    v20 = sub_8005540();
    if ( v20 )
      LOBYTE(v20) = v20 - 1;
    if ( (unsigned __int8)v20 >= a5 )
      v21 = 0;
    else
      v21 = a5 - v20;
    sub_80050A6(
      *(unsigned __int8 *)(a2 + 4),
      *(_DWORD *)a2,
      *(unsigned __int8 *)(a2 + 5),
      a3,
      (char)a4,
      v21,
      a6,
      v17,
      a8);
  }
  JUMPOUT(0x802FFCC);
}


// Function: sub_80050A6 @ 0x080050A6
int __fastcall sub_80050A6(
        int a1,
        char *a2,
        unsigned int a3,
        unsigned __int8 *a4,
        char a5,
        unsigned int a6,
        unsigned __int8 a7,
        unsigned __int8 a8,
        char a9)
{
  char *v10; // r4
  unsigned int v11; // r5
  int v12; // r8
  int result; // r0
  bool v14; // zf
  char *v15; // r9
  int v16; // r10
  unsigned int v17; // r11
  unsigned __int8 *v18; // r4
  unsigned __int8 v19; // r5
  int v20; // r6
  int v21; // r9
  int v22; // r11
  int v23; // r2
  bool v24; // zf
  unsigned int v25; // r11
  unsigned int v26; // r10
  int v27; // r11
  unsigned int v28; // r1
  int v29; // r0
  bool v30; // zf
  char *v31; // r8
  int v32; // r7
  unsigned int v33; // r9
  unsigned __int8 *v34; // r4
  unsigned __int8 v35; // r5
  unsigned __int8 v36; // r6
  int v37; // r9
  int v38; // r0
  int v39; // r8
  int v40; // r7
  unsigned int v41; // r11
  int v42; // r11
  int v43; // r2
  bool v44; // zf
  int v45; // r7
  int v46; // r11
  unsigned int v47; // r1
  int v48; // r0
  bool v49; // zf
  char v50; // [sp+10h] [bp-40h] BYREF
  char v51; // [sp+11h] [bp-3Fh]
  unsigned __int8 v52; // [sp+12h] [bp-3Eh]
  unsigned __int8 v53; // [sp+13h] [bp-3Dh]
  unsigned __int8 v54[4]; // [sp+14h] [bp-3Ch] BYREF
  int v55; // [sp+18h] [bp-38h]
  int v56; // [sp+1Ch] [bp-34h]
  int v57; // [sp+20h] [bp-30h]
  int v58; // [sp+24h] [bp-2Ch]
  _BYTE *v59; // [sp+28h] [bp-28h]

  v59 = a4;
  v10 = a2;
  v11 = a3;
  v50 = 0;
  v57 = *a4;
  v58 = 0;
  v52 = 0;
  v12 = 0;
  v51 = 0;
  v56 = 1;
  result = (unsigned __int8)byte_2000104D << 24;
  if ( (byte_2000104D & 0x80) == 0 )
  {
    result = sub_80048B4(a2, byte_20001D90, a3);
    v11 = result;
    v10 = byte_20001D90;
  }
  if ( a1 == 6 )
  {
    if ( a6 >= v11 )
      return result;
    v31 = v10;
    v32 = 0;
    if ( a6 )
    {
      v33 = a6;
LABEL_59:
      result = sub_8030664(v31);
      if ( result == 1 )
        v32 = 1;
      while ( 1 )
      {
        ++v31;
        if ( !--v33 )
          break;
        if ( !v32 )
          goto LABEL_59;
        v32 = 0;
      }
      if ( v32 )
      {
        v34 = (unsigned __int8 *)&v10[a6 - 1];
        v35 = v11 - a6 + 1;
        result = 1;
        v51 = 1;
        goto LABEL_67;
      }
    }
    v34 = (unsigned __int8 *)&v10[a6];
    v35 = v11 - a6;
    while ( 1 )
    {
LABEL_67:
      if ( !v35 )
        return result;
      v52 = 0;
      v36 = 0;
      v37 = 0;
      v38 = sub_8030664(v34);
      v39 = v38;
      if ( v38 == 2 )
        break;
      if ( v38 == 1 )
      {
        v40 = 11;
      }
      else
      {
        v40 = 3;
        if ( !v38 )
          goto LABEL_75;
      }
      if ( v35 < 2u )
        v41 = 0xFFFF;
      else
        v41 = sub_80048F2(v34);
      sub_80055A4(v54, v40, v41, &v50);
      v44 = v41 == 0xFFFF;
LABEL_78:
      if ( !v44 && v55 )
        v37 = 1;
      v45 = v54[0];
      if ( v51 )
      {
        v45 = v54[0] >> 1;
        v52 = v54[0] >> 1;
        v51 = 0;
      }
      v46 = a8 + v57;
      v47 = (unsigned __int8)*v59;
      LOBYTE(v48) = v45 + v47;
      if ( v46 < (int)(v45 + v47) )
      {
        result = a7;
        if ( !a7 )
          return result;
        v43 = a8;
        LOBYTE(v48) = a8 + v57 - v47;
        LOBYTE(v45) = v48;
        v36 = v48;
      }
      v49 = v37 == 0;
      if ( v37 )
      {
        LOBYTE(v48) = 0;
        v43 = a5;
        v49 = v55 == 0;
      }
      if ( !v49 )
      {
        if ( v43 < 0 )
        {
          v48 = -v43;
          LOBYTE(v43) = 0;
        }
        sub_80045D4(v54, v47, (unsigned __int8)v43, v52, v36, v48, 0, a9);
      }
      *v59 += v50 + v45;
      result = (unsigned __int8)*v59;
      if ( result >= v46 || (unsigned int)result >= 0xC8 )
        return result;
      if ( v39 == 1 && v35 >= 2u )
      {
        v34 += 2;
        v35 -= 2;
      }
      else
      {
        ++v34;
        --v35;
      }
    }
    v40 = 10;
LABEL_75:
    v42 = sub_802EBA0(v40, *v34);
    sub_80055A4(v54, v40, v42, &v50);
    v44 = v42 == 255;
    goto LABEL_78;
  }
  if ( a6 < v11 )
  {
    v14 = a1 == 7;
    if ( a1 != 7 )
      v14 = a1 == 8;
    if ( v14 || a1 == 9 )
    {
      v15 = v10;
      v16 = 0;
      result = 1;
      v58 = 1;
      if ( a1 != 7 )
      {
        result = 2;
        v56 = 2;
        if ( a1 == 8 )
          result = 1;
        v52 = result;
      }
      if ( a6 )
      {
        v17 = a6;
LABEL_16:
        result = sub_8030650(v15);
        v12 = result;
        if ( result )
          v16 = 1;
        while ( 1 )
        {
          ++v15;
          if ( !--v17 )
            break;
          if ( !v16 )
            goto LABEL_16;
          v16 = 0;
        }
        if ( v16 )
        {
          v18 = (unsigned __int8 *)&v10[a6 - 1];
          v19 = v11 - a6 + 1;
          result = 1;
          v51 = 1;
          goto LABEL_24;
        }
      }
    }
    v18 = (unsigned __int8 *)&v10[a6];
    v19 = v11 - a6;
LABEL_24:
    while ( v19 )
    {
      v53 = 0;
      LOBYTE(v20) = 0;
      v21 = 0;
      if ( v58 )
      {
        v12 = sub_8030650(v18);
        if ( v12 )
          a1 = 11;
        else
          a1 = 10;
        v50 *= (_BYTE)v56;
      }
      if ( v12 )
      {
        if ( v19 < 2u )
          v25 = 0xFFFF;
        else
          v25 = sub_80048F2(v18);
        sub_80055A4(v54, a1, v25, &v50);
        v24 = v25 == 0xFFFF;
      }
      else
      {
        v22 = sub_802EBA0(a1, *v18);
        sub_80055A4(v54, a1, v22, &v50);
        v24 = v22 == 255;
      }
      if ( !v24 && v55 )
        v21 = 1;
      v26 = (unsigned __int8)(v54[0] * v56);
      if ( v51 )
      {
        v53 = v54[0] >> 1;
        v26 >>= 1;
        v51 = 0;
      }
      v27 = a8 + v57;
      v28 = (unsigned __int8)*v59;
      LOBYTE(v29) = v26 + v28;
      if ( v27 < (int)(v26 + v28) )
      {
        result = a7;
        if ( !a7 )
          return result;
        LOBYTE(v29) = a8 + v57 - v28;
        LOBYTE(v26) = v29;
        v23 = v56;
        v20 = (unsigned __int8)v29 / v56;
      }
      v30 = v21 == 0;
      if ( v21 )
      {
        LOBYTE(v29) = 0;
        v23 = a5;
        v30 = v55 == 0;
      }
      if ( !v30 )
      {
        if ( v23 < 0 )
        {
          v29 = -v23;
          LOBYTE(v23) = 0;
        }
        sub_80045D4(v54, v28, (unsigned __int8)v23, v53, v20, v29, v52, a9);
      }
      *v59 += v50 + v26;
      result = (unsigned __int8)*v59;
      if ( result >= v27 || (unsigned int)result >= 0xC8 )
        break;
      if ( v12 && v19 >= 2u )
      {
        v18 += 2;
        v19 -= 2;
      }
      else
      {
        ++v18;
        --v19;
      }
    }
  }
  return result;
}


// Function: sub_8005416 @ 0x08005416
void __fastcall sub_8005416(int a1, int a2, int a3, unsigned __int8 a4, unsigned int a5, int a6, _BYTE *a7, char *a8)
{
  char v11; // r4
  int v12; // r0
  unsigned __int8 v13; // r3
  char *v14; // r5
  char v15; // r0

  v11 = a5;
  if ( byte_20001DDC[2 * a6] == 255 )
    byte_20001DDC[2 * a6] = sub_8005540(a1);
  if ( a1 == 6 )
    v12 = sub_8030528(a2, a3);
  else
    v12 = sub_802FD28(a2, a3);
  if ( a5 )
    v13 = a5 - 1;
  else
    v13 = 0;
  v14 = (char *)&byte_20001DDC[2 * a6];
  if ( v14[1] && a4 >= (unsigned int)sub_802FD98(a1, a2, v12, v13, 0, 0) )
    v14[1] = 0;
  if ( a5 >= byte_20001DDC[2 * a6] )
  {
    v11 = 0;
    v15 = 0;
  }
  else
  {
    v15 = 1;
  }
  *a7 = v11;
  *a8 = v15;
  JUMPOUT(0x800553A);
}


// Function: sub_8005496 @ 0x08005496
int __fastcall sub_8005496(_DWORD *a1, int a2, int a3, unsigned __int8 a4, int a5, _BYTE *a6, char *a7)
{
  int v9; // r8
  int v10; // r0
  int v11; // r4
  int v12; // r0
  int result; // r0
  char v14; // r1

  if ( byte_20001DDC[2 * a5] == 255 )
  {
    v9 = sub_8005540(*((unsigned __int8 *)a1 + 4));
    if ( v9 )
    {
      v12 = sub_8005540(*(unsigned __int8 *)(a2 + 4));
      if ( v12 )
        LOBYTE(v9) = v9 + v12 - 1;
    }
    else
    {
      v10 = sub_802FD28(*a1, *((unsigned __int8 *)a1 + 5));
      sub_802FD98(*((unsigned __int8 *)a1 + 4), *a1, v10, 0, 0, 0);
      v11 = sub_8005540(*(unsigned __int8 *)(a2 + 4));
      if ( v11 )
        LOBYTE(v9) = v11 - 1 + sub_8005540(*((unsigned __int8 *)a1 + 4));
    }
    byte_20001DDC[2 * a5] = v9;
  }
  result = a4;
  if ( a4 >= (unsigned int)byte_20001DDC[2 * a5] )
  {
    result = 0;
    v14 = 0;
  }
  else
  {
    v14 = 1;
  }
  *a6 = result;
  *a7 = v14;
  return result;
}


// Function: sub_8005540 @ 0x08005540
int __fastcall sub_8005540(int a1, char *a2, unsigned int a3, unsigned int a4)
{
  char *v5; // r8
  int v6; // r0
  unsigned __int8 v8; // r7
  int v9; // r0
  char v10; // r5

  v5 = a2;
  v6 = a3;
  v8 = 0;
  if ( (byte_2000104D & 0x80) == 0 )
  {
    v6 = sub_80048B4(a2, byte_20001D90, a3);
    v5 = byte_20001D90;
  }
  if ( a4 )
  {
    if ( a1 == 6 )
      v9 = sub_8030528(v5, v6);
    else
      v9 = sub_802FD28(v5, v6);
    v10 = v9;
    if ( v9 && a4 < sub_802FD98(a1, v5, v9, 0, 0, 0) )
      return (unsigned __int8)(v10 + 1);
  }
  return v8;
}


// Function: sub_80055A4 @ 0x080055A4
int __fastcall sub_80055A4(int result, unsigned int a2, unsigned int a3, _BYTE *a4)
{
  char *v4; // r1
  int v5; // r3
  int v6; // r4
  char *v7; // r1

  if ( a2 >= 0xC )
    a2 = 4;
  v4 = (char *)&unk_8005608 + 8 * a2;
  *a4 = v4[6];
  v5 = *(_DWORD *)v4;
  if ( !*(_DWORD *)v4 )
  {
    *(_BYTE *)result = 12;
    *(_BYTE *)(result + 1) = 2;
    if ( a3 < 0x1B29 )
      v7 = (char *)&unk_8005668 + 24 * a3;
    else
      v7 = 0;
    goto LABEL_12;
  }
  v6 = 0;
  if ( a3 >= *((unsigned __int16 *)v4 + 2) || !*(_DWORD *)(v5 + 8 * a3 + 4) )
  {
    a3 = 0;
    v6 = 1;
  }
  *(_QWORD *)result = *(_QWORD *)(v5 + 8 * a3);
  if ( v6 )
  {
    v7 = 0;
LABEL_12:
    *(_DWORD *)(result + 4) = v7;
  }
  return result;
}


// Function: sub_802E240 @ 0x0802E240
unsigned int __fastcall sub_802E240(unsigned int result)
{
  bool v1; // zf
  bool v2; // zf
  bool v3; // zf
  bool v4; // zf
  bool v5; // zf
  bool v6; // zf
  bool v7; // zf

  if ( result >= 0xA )
  {
    if ( (unsigned __int8)(result - 48) >= 0xAu )
    {
      switch ( result )
      {
        case '.':
          return 10;
        case '+':
          return 11;
        case '-':
          return 12;
        default:
          v1 = result == 65;
          if ( result != 65 )
            v1 = result == 97;
          if ( v1 )
          {
            return 13;
          }
          else
          {
            v2 = result == 66;
            if ( result != 66 )
              v2 = result == 98;
            if ( v2 )
            {
              return 14;
            }
            else
            {
              v3 = result == 67;
              if ( result != 67 )
                v3 = result == 99;
              if ( v3 )
              {
                return 15;
              }
              else
              {
                v4 = result == 68;
                if ( result != 68 )
                  v4 = result == 100;
                if ( v4 )
                {
                  return 16;
                }
                else
                {
                  v5 = result == 69;
                  if ( result != 69 )
                    v5 = result == 101;
                  if ( v5 )
                  {
                    return 17;
                  }
                  else
                  {
                    v6 = result == 77;
                    if ( result != 77 )
                      v6 = result == 109;
                    if ( v6 )
                    {
                      return 18;
                    }
                    else
                    {
                      v7 = result == 75;
                      if ( result != 75 )
                        v7 = result == 107;
                      if ( v7 )
                        return 19;
                      else
                        return 255;
                    }
                  }
                }
              }
            }
          }
      }
    }
    else
    {
      return (unsigned __int8)(result - 48);
    }
  }
  return result;
}


// Function: sub_802E2C4 @ 0x0802E2C4
__int64 __fastcall sub_802E2C4(int a1, int a2, __int64 a3)
{
  int v5; // r4
  int v6; // r5
  int *v7; // r0
  const char *v8; // r1
  _QWORD v10[3]; // [sp+0h] [bp-18h] BYREF

  v10[0] = a3;
  v5 = a3;
  sub_8030648(v10, 5);
  if ( a1 == 7 )
  {
    v6 = 4;
    switch ( a2 )
    {
      case 1:
        v7 = &dword_802E378;
        goto LABEL_10;
      case 2:
        v7 = &dword_802E380;
        goto LABEL_10;
      case 3:
        v7 = &dword_802E388;
        goto LABEL_10;
      case 4:
        v7 = &dword_802E390;
        goto LABEL_10;
      case 5:
        v7 = &dword_802E398;
        goto LABEL_10;
      case 6:
        v7 = &dword_802E3A0;
        goto LABEL_10;
      case 7:
        v7 = &dword_802E3A8;
LABEL_10:
        LODWORD(v10[0]) = *v7;
        break;
      default:
        break;
    }
  }
  else
  {
    v6 = 5;
    switch ( a2 )
    {
      case 1:
        v8 = "(Sun)";
        goto LABEL_19;
      case 2:
        v8 = "(Mon)";
        goto LABEL_19;
      case 3:
        v8 = "(Tue)";
        goto LABEL_19;
      case 4:
        v8 = "(Wed)";
        goto LABEL_19;
      case 5:
        v8 = "(Thu)";
        goto LABEL_19;
      case 6:
        v8 = "(Fri)";
        goto LABEL_19;
      case 7:
        v8 = "(Sat)";
LABEL_19:
        ((void (__fastcall *)(_QWORD *, const char *, int))loc_80306A8)(v10, v8, 5);
        break;
      default:
        break;
    }
  }
  sub_8030688(v5, v10, v6);
  return v10[0];
}


// Function: sub_802E3E8 @ 0x0802E3E8
void sub_802E3E8()
{
  JUMPOUT(0x802EB02);
}


// Function: sub_802E524 @ 0x0802E524
void __fastcall sub_802E524(unsigned int a1, unsigned int a2, unsigned int a3, char a4, int a5, int a6)
{
  unsigned int v7; // r5
  unsigned int v8; // r6
  int v9; // r10
  int v10; // r8
  int v11; // r9
  int v12; // r7
  char *v13; // r6
  unsigned __int8 v14; // r4
  int v15; // [sp+0h] [bp-30h]
  char v16; // [sp+4h] [bp-2Ch]

  v7 = a2;
  LOBYTE(v8) = a3;
  if ( a3 >= 0x11 )
  {
    LOBYTE(v8) = 16;
    a3 = 16;
  }
  v16 = 1;
  v9 = 1;
  v15 = 0;
  v10 = 1;
  v11 = 2;
  v12 = 3;
  if ( a4 == 1 )
  {
    if ( !a5 )
    {
      LOBYTE(v8) = 0;
      if ( a3 )
      {
        v15 = (unsigned __int8)((int)(a3 - 1) % 4);
        v10 = (unsigned __int8)(((int)(a3 - 1) / 4 + 1) % 4);
        v11 = (unsigned __int8)((v10 + 1) % 4);
        v12 = (unsigned __int8)((v11 + 1) % 4);
      }
      else
      {
        v9 = 0;
      }
      if ( a6 )
        LOBYTE(v8) = 16;
      goto LABEL_22;
    }
  }
  else if ( !a4 )
  {
    v16 = 0;
    v9 = 0;
    goto LABEL_21;
  }
  if ( a3 )
  {
    if ( a4 != 3 )
    {
      LOBYTE(v8) = v8 - 1;
      goto LABEL_18;
    }
    v8 = (unsigned __int8)(v8 + 7);
    if ( v8 >= 0x10 )
      LOBYTE(v8) = v8 - 16;
  }
  else
  {
    v9 = 0;
    if ( a4 != 3 )
      goto LABEL_18;
  }
  v10 = 3;
  v11 = 0;
  v12 = 1;
LABEL_18:
  if ( a6 )
    LOBYTE(v8) = 16;
LABEL_21:
  if ( a5 )
  {
    sub_8004596((int)&unk_802E724, a1, a2, 0);
    if ( v9 )
      sub_8004596((int)&unk_802E72C + 8 * (unsigned __int8)v8, a1, v7, 0);
    if ( v16 )
    {
      v14 = a1 + 4;
      if ( a4 != 2 )
        LOBYTE(v7) = v7 + 10;
      sub_803005E(v14, (unsigned __int8)v7, 7, 3);
LABEL_33:
      JUMPOUT(0x802F0F0);
    }
LABEL_34:
    JUMPOUT(0x800553A);
  }
LABEL_22:
  sub_8004596((int)&unk_802E9EC + 8 * v15, a1, a2, 0);
  if ( v9 )
    sub_8004596((int)&unk_802EA0C + 8 * (unsigned __int8)v8, a1, v7, 0);
  if ( v16 )
  {
    v13 = (char *)&unk_802E704 + 8 * v15;
    sub_8004596((int)&unk_802EAB4 + 8 * v10, (unsigned __int8)(*v13 + a1), (unsigned __int8)(v13[1] + v7), 0);
    sub_8004596((int)&unk_802EAB4 + 8 * v11, (unsigned __int8)(v13[2] + a1), (unsigned __int8)(v13[3] + v7), 0);
    sub_8004596((int)&unk_802EAB4 + 8 * v12, (unsigned __int8)(v13[4] + a1), (unsigned __int8)(v13[5] + v7), 0);
    goto LABEL_33;
  }
  goto LABEL_34;
}


// Function: sub_802E7BC @ 0x0802E7BC
void __fastcall sub_802E7BC(unsigned int a1, unsigned int a2, unsigned int a3, int a4, int a5, int a6)
{
  unsigned __int8 v8; // r6
  int v9; // r7
  int v10; // r8
  int v11; // r9
  int v12; // r10
  int v13; // r3
  bool v14; // zf
  bool v15; // zf
  int v16; // r11
  bool v17; // zf
  bool v18; // zf
  bool v19; // zf
  bool v20; // zf
  bool v21; // zf
  char *v22; // r6
  char v23; // [sp+0h] [bp-4h]
  char v24; // [sp+1h] [bp-3h]

  v8 = a3;
  if ( a3 >= 0x11 )
  {
    v8 = 16;
    a3 = 16;
  }
  v9 = 1;
  v24 = 1;
  v23 = 1;
  v10 = 2;
  v11 = 3;
  v12 = 0;
  v13 = a4 - 1;
  v14 = v13 == 1;
  if ( v13 != 1 )
    v14 = v13 == 5;
  if ( v14 )
    goto LABEL_10;
  v15 = v13 == 9;
  if ( v13 != 9 )
    v15 = v13 == 13;
  if ( v15 )
  {
LABEL_10:
    v16 = 3;
    switch ( v13 )
    {
      case 1:
        goto LABEL_36;
      case 5:
        goto LABEL_38;
      case 9:
        goto LABEL_40;
    }
    v17 = v13 == 13;
  }
  else
  {
    v18 = v13 == 2;
    if ( v13 != 2 )
      v18 = v13 == 6;
    if ( !v18 )
    {
      v19 = v13 == 10;
      if ( v13 != 10 )
        v19 = v13 == 14;
      if ( !v19 )
      {
        v20 = v13 == 3;
        if ( v13 != 3 )
          v20 = v13 == 7;
        if ( !v20 )
        {
          v21 = v13 == 11;
          if ( v13 != 11 )
            v21 = v13 == 15;
          if ( !v21 )
          {
            v16 = 0;
            if ( v13 )
            {
              switch ( v13 )
              {
                case 4:
                  v9 = 0;
                  v10 = 1;
                  v11 = 2;
                  v12 = 3;
                  break;
                case 8:
                  v9 = 3;
                  v10 = 0;
                  v11 = 1;
                  v12 = 2;
                  break;
                case 12:
                  v9 = 2;
                  v10 = 3;
                  v11 = 0;
                  v12 = 1;
                  break;
              }
            }
            else
            {
              v9 = 1;
              v10 = 2;
              v11 = 3;
              v12 = 0;
            }
LABEL_51:
            if ( a3 )
              --v8;
            else
              v23 = 0;
            if ( a6 )
              v8 = 16;
            if ( !a5 )
            {
              v24 = 0;
              v23 = 0;
            }
            sub_8004596((int)&unk_802E9EC + 8 * v16, a1, a2, 0);
            if ( v23 )
              sub_8004596((int)&unk_802EA0C + 8 * v8, a1, a2, 0);
            if ( v24 )
            {
              v22 = (char *)&unk_802EA94 + 8 * v16;
              sub_8004596((int)&unk_802EAB4 + 8 * v9, (unsigned __int8)(*v22 + a1), (unsigned __int8)(v22[1] + a2), 0);
              sub_8004596(
                (int)&unk_802EAB4 + 8 * v10,
                (unsigned __int8)(v22[2] + a1),
                (unsigned __int8)(v22[3] + a2),
                0);
              sub_8004596(
                (int)&unk_802EAB4 + 8 * v11,
                (unsigned __int8)(v22[4] + a1),
                (unsigned __int8)(v22[5] + a2),
                0);
              sub_8004596(
                (int)&unk_802EAB4 + 8 * v12,
                (unsigned __int8)(v22[6] + a1),
                (unsigned __int8)(v22[7] + a2),
                0);
            }
            JUMPOUT(0x8004D7E);
          }
        }
        v16 = 1;
        switch ( v13 )
        {
          case 3:
LABEL_36:
            v9 = 0;
            v10 = 1;
            v11 = 2;
            v12 = 3;
            goto LABEL_51;
          case 7:
LABEL_38:
            v9 = 3;
            v10 = 0;
            v11 = 1;
            v12 = 2;
            goto LABEL_51;
          case 11:
LABEL_40:
            v9 = 2;
            v10 = 3;
            v11 = 0;
            v12 = 1;
            goto LABEL_51;
        }
        if ( v13 != 15 )
          goto LABEL_51;
LABEL_42:
        v9 = 1;
        v10 = 2;
        v11 = 3;
        v12 = 0;
        goto LABEL_51;
      }
    }
    v16 = 2;
    switch ( v13 )
    {
      case 2:
        goto LABEL_36;
      case 6:
        goto LABEL_38;
      case 10:
        goto LABEL_40;
    }
    v17 = v13 == 14;
  }
  if ( !v17 )
    goto LABEL_51;
  goto LABEL_42;
}


// Function: sub_802EAD4 @ 0x0802EAD4
unsigned __int8 *__fastcall sub_802EAD4(unsigned int a1, unsigned int a2, unsigned int a3)
{
  int v3; // r4

  v3 = 0;
  if ( a1 == 65 )
  {
    v3 = 13;
  }
  else if ( a1 >= 0x41 )
  {
    if ( a1 == 67 )
    {
      v3 = 15;
    }
    else if ( a1 >= 0x43 )
    {
      if ( a1 == 69 )
      {
        v3 = 17;
      }
      else if ( a1 < 0x45 )
      {
        v3 = 16;
      }
    }
    else
    {
      v3 = 14;
    }
  }
  return sub_8004596((int)&unk_802EB10 + 8 * v3, a2, a3, 0);
}


// Function: sub_802EBA0 @ 0x0802EBA0
int __fastcall sub_802EBA0(int a1, unsigned int a2)
{
  unsigned int v2; // r2

  v2 = (unsigned __int8)(a2 - 32);
  if ( v2 < 0x60 )
  {
LABEL_17:
    if ( (byte_2000104D & 0x80) == 0 )
      return (unsigned __int8)v2;
    goto LABEL_18;
  }
  if ( a2 - 15 < 0x11 )
  {
    LOBYTE(v2) = a2 + 81;
    goto LABEL_17;
  }
  if ( a2 )
  {
    if ( a2 < 0xF )
    {
      LOBYTE(v2) = a2 + 112;
      goto LABEL_17;
    }
    if ( a2 >= 0xF0 && a2 != 255 )
    {
      LOBYTE(v2) = a2 - 113;
      goto LABEL_17;
    }
  }
  if ( (unsigned __int8)(a2 + 96) >= 0x40u )
  {
    LOBYTE(v2) = -1;
    goto LABEL_17;
  }
  if ( (byte_2000104D & 0x80) == 0 )
  {
    LOBYTE(v2) = 63;
    return (unsigned __int8)v2;
  }
  if ( a1 == 3 )
    LOBYTE(v2) = -1;
  else
    LOBYTE(v2) = a2 - 18;
LABEL_18:
  if ( a2 == 92 )
    LOBYTE(v2) = -114;
  return (unsigned __int8)v2;
}


// Function: sub_802EC0C @ 0x0802EC0C
int __fastcall sub_802EC0C(unsigned int a1, unsigned int a2)
{
  int result; // r0

  result = 18;
  if ( byte_20001098 < 0 )
  {
    switch ( ((unsigned __int8)byte_20001098 >> 2) & 0x1F )
    {
      case 0:
        if ( (byte_20001098 & 1) != 0 )
        {
          result = 16;
          goto LABEL_14;
        }
        if ( (byte_20001098 & 2) == 0 )
          goto LABEL_15;
        result = 17;
        goto LABEL_14;
      case 1:
        result = (unsigned __int8)byte_20001099 >> 7;
        goto LABEL_13;
      case 2:
        if ( byte_20001099 < 0 )
          result = 3;
        else
          result = 2;
        goto LABEL_14;
      case 3:
        result = 4;
        goto LABEL_14;
      case 4:
        result = 5;
        goto LABEL_14;
      case 5:
        result = 6;
        goto LABEL_14;
      case 6:
        result = 7;
        goto LABEL_14;
      case 7:
        if ( byte_20001099 < 0 )
          result = 9;
        else
          result = 8;
        goto LABEL_14;
      case 8:
        if ( byte_20001099 < 0 )
          result = 11;
        else
          result = 10;
        goto LABEL_14;
      case 9:
        result = 12;
        goto LABEL_14;
      case 0xA:
        if ( (byte_20001098 & 1) != 0 )
        {
          result = 15;
        }
        else if ( (byte_20001098 & 2) != 0 )
        {
          result = 14;
        }
        else
        {
          result = 13;
        }
        goto LABEL_14;
      default:
LABEL_13:
        if ( result != 18 )
        {
LABEL_14:
          sub_8004596((int)&unk_802ECD0 + 8 * result, a1, a2, 0);
LABEL_15:
          result = sub_802F002(a1, a2, 42, 15);
        }
        break;
    }
  }
  return result;
}


// Function: sub_802ED60 @ 0x0802ED60
unsigned int __fastcall sub_802ED60(int a1, signed __int8 a2, int a3)
{
  int v5; // r6
  int v6; // r7
  int v7; // r2
  const char *v8; // r1
  unsigned __int8 v9; // r0
  _DWORD v11[6]; // [sp+8h] [bp-30h] BYREF
  int v12; // [sp+20h] [bp-18h] BYREF

  v12 = a1;
  v5 = (unsigned __int8)byte_200010FF >> 3;
  v6 = (unsigned __int8)byte_200010FF >> 2;
  sub_8030648(v11, 20);
  switch ( v5 )
  {
    case 1:
      v11[0] = 4346700;
      if ( (v6 & 1) != 0 )
        goto LABEL_11;
      goto LABEL_19;
    case 2:
      v11[0] = 4346709;
      if ( (v6 & 1) != 0 )
        goto LABEL_11;
      goto LABEL_19;
    case 3:
      v7 = 3;
      v8 = (const char *)&unk_802EF68;
      goto LABEL_17;
    case 4:
      v7 = 5;
      v8 = "CW-R";
      goto LABEL_17;
    case 5:
      v7 = 5;
      v8 = "RTTY";
      goto LABEL_17;
    case 6:
      v7 = 7;
      v8 = "RTTY-R";
      goto LABEL_17;
    case 7:
      v8 = (const char *)&unk_802EF5C;
      if ( (v6 & 1) != 0 )
        goto LABEL_10;
      v7 = 3;
      goto LABEL_17;
    case 8:
      v8 = (const char *)&unk_802EF60;
      if ( (v6 & 1) != 0 )
      {
LABEL_10:
        ((void (__fastcall *)(_DWORD *, const char *, int))loc_80306A8)(v11, v8, 3);
LABEL_11:
        sub_80306FE(v11, &unk_802EF64);
      }
      else
      {
        v7 = 3;
LABEL_17:
        ((void (__fastcall *)(_DWORD *, const char *, int))loc_80306A8)(v11, v8, v7);
      }
LABEL_19:
      if ( a3 != 1 )
        return sub_8004BA0(2, (char *)v11, 20, &v12, a2, 1);
      v9 = sub_803071C(v11);
      return ((int (__fastcall *)(int, _DWORD *, _DWORD, _DWORD, _DWORD, int))sub_802FFD2)(
               2,
               v11,
               v9,
               (unsigned __int8)v12,
               a2,
               1);
    case 9:
      v11[0] = 5064279;
      goto LABEL_19;
    case 10:
      v7 = 3;
      v8 = (const char *)&unk_802EF50;
      goto LABEL_17;
    default:
      goto LABEL_19;
  }
}


// Function: sub_802EE58 @ 0x0802EE58
unsigned __int8 *__fastcall sub_802EE58(unsigned __int8 *result, unsigned int a2)
{
  int v2; // r2

  v2 = ((unsigned __int8)byte_200010F6 >> 1) & 3;
  if ( v2 == 1 )
    return sub_8004596((int)&unk_802EE9C, (unsigned int)result, a2, 0);
  if ( v2 == 2 )
    return sub_8004596((int)&unk_802EEA4, (unsigned int)result, a2, 0);
  return result;
}


// Function: sub_802EEAC @ 0x0802EEAC
unsigned int __fastcall sub_802EEAC(unsigned int result, unsigned int a2, int a3)
{
  if ( result < 0xC8 )
  {
    if ( (unsigned __int16)(result + a3) >= 0xC8u )
      LOBYTE(a3) = -56 - result;
    result += (unsigned int)&byte_20000008[200 * (a2 >> 3)];
    a3 = (unsigned __int8)a3;
    if ( (_BYTE)a3 )
    {
      do
      {
        *(_BYTE *)result++ |= 1 << (a2 & 7);
        --a3;
      }
      while ( a3 );
    }
  }
  return result;
}


// Function: sub_802EEEC @ 0x0802EEEC
unsigned int __fastcall sub_802EEEC(unsigned int result, unsigned int a2, __int16 a3, unsigned int a4, int a5)
{
  char v5; // r5
  unsigned __int8 i; // r7
  bool v7; // cf

  if ( a4 && result < 0xC8 )
  {
    if ( (unsigned __int16)(result + a3) >= 0xC8u )
      LOBYTE(a3) = -56 - result;
    v5 = 1 << (a2 & 7);
    result += (unsigned int)&byte_20000008[200 * (a2 >> 3)];
    LOBYTE(a2) = 0;
    for ( i = 0; ; i = 0 )
    {
      while ( i < a4 )
      {
        v7 = (unsigned __int8)a2 >= (unsigned int)(unsigned __int8)a3;
        LOBYTE(a2) = a2 + 1;
        if ( v7 )
          break;
        *(_BYTE *)result++ |= v5;
        ++i;
      }
      a2 = (unsigned __int8)(a5 + a2);
      if ( a2 >= (unsigned __int8)a3 )
        break;
      result += a5;
    }
  }
  return result;
}


// Function: sub_802EF6C @ 0x0802EF6C
int __fastcall sub_802EF6C(int a1, unsigned int a2, signed int a3, int a4, _BYTE *a5)
{
  int v5; // r6
  unsigned int v6; // r7
  int v7; // r6
  unsigned int v8; // r0
  _WORD v10[2]; // [sp+8h] [bp-20h] BYREF
  _WORD v11[14]; // [sp+Ch] [bp-1Ch] BYREF

  if ( a1 % a3 )
    a1 = (a3 + a1) / a3 * a3;
  v5 = ((unsigned __int16)a1 >> 1) + a3 * a4;
  v6 = (unsigned __int8)(v5 / (unsigned __int16)a1);
  if ( !(unsigned __int8)(v5 / (unsigned __int16)a1) )
    v6 = 1;
  v7 = v6;
  if ( v6 < 8 )
    v7 = 8;
  if ( a2 >= a3 )
  {
    if ( (int)a2 < (unsigned __int16)a1 - a3 )
    {
      v11[0] = a3;
      v11[1] = a1 - 2 * a3;
      v10[0] = 2 * v6;
      v10[1] = 2 * (a4 - v7 - v6);
      v8 = ((unsigned int)(unsigned __int8)((int (__fastcall *)(unsigned int, _WORD *, _WORD *, int, _DWORD, int))sub_8030754)(
                                             a2,
                                             v11,
                                             v10,
                                             2,
                                             0,
                                             1)
          + 1) << 16 >> 17;
    }
    else
    {
      LOBYTE(v8) = a4 - v7;
    }
  }
  else
  {
    LOBYTE(v8) = 0;
  }
  *a5 = v8;
  return v7;
}


// Function: sub_802EFF2 @ 0x0802EFF2
int __fastcall sub_802EFF2(unsigned int a1, unsigned int a2, unsigned int a3)
{
  if ( a3 < a1 )
    a3 = a1;
  if ( a2 > a3 )
    LOBYTE(a2) = a3;
  return (unsigned __int8)a2;
}


// Function: sub_802F002 @ 0x0802F002
unsigned __int8 *__fastcall sub_802F002(unsigned int a1, unsigned int a2, char a3, char a4)
{
  unsigned __int8 v8; // r7
  unsigned __int8 v9; // r8
  unsigned __int8 v10; // r10
  char v11; // r11
  unsigned __int8 v12; // r6

  v8 = a1 + 4;
  v9 = a3 - 8;
  sub_802EEAC((unsigned __int8)(a1 + 4), a2, (unsigned __int8)(a3 - 8));
  sub_802EEAC(v8, (unsigned __int8)(a2 + 1), v9);
  v10 = a4 - 8;
  sub_802F0FA(a1, (unsigned __int8)(a2 + 4), (unsigned __int8)(a4 - 8));
  sub_802F0FA((unsigned __int8)(a1 + 1), (unsigned __int8)(a2 + 4), (unsigned __int8)(a4 - 8));
  v11 = a4 + a2;
  sub_802EEAC(v8, (unsigned __int8)(v11 - 2), v9);
  sub_802EEAC(v8, (unsigned __int8)(v11 - 1), v9);
  v12 = a3 + a1;
  sub_802F0FA((unsigned __int8)(v12 - 2), (unsigned __int8)(a2 + 4), v10);
  sub_802F0FA((unsigned __int8)(v12 - 1), (unsigned __int8)(a2 + 4), v10);
  sub_8004596((int)&unk_802F0D0, a1, a2, 0);
  v12 -= 4;
  sub_8004596((int)&unk_802F0D8, v12, a2, 0);
  sub_8004596((int)&unk_802F0E0, v12, (unsigned __int8)(v11 - 4), 0);
  return sub_8004596((int)&unk_802F0E8, a1, (unsigned __int8)(v11 - 4), 0);
}


// Function: sub_802F0FA @ 0x0802F0FA
unsigned int __fastcall sub_802F0FA(unsigned int result, unsigned int a2, int a3)
{
  unsigned int v3; // r3
  unsigned int v4; // r3
  int v5; // r5
  int v6; // r6

  if ( result < 0xC8 && a2 < 0x80 && a3 )
  {
    if ( (unsigned __int16)(a2 + a3) >= 0x80u )
      a3 = (unsigned __int8)(0x80 - a2);
    v3 = a2 >> 3;
    if ( a2 >> 3 < 0x10 )
    {
      result += (unsigned int)&byte_20000008[200 * v3];
      v4 = 16 - v3;
      do
      {
        if ( a3 < 8 )
          v5 = (unsigned __int8)a3;
        else
          v5 = 8;
        v6 = a2 & 7;
        LOBYTE(a2) = 0;
        *(_BYTE *)result |= byte_802F174[v5] << v6;
        if ( 8 - v6 >= v5 )
          LOWORD(a3) = a3 - v5;
        else
          LOWORD(a3) = a3 + v6 - 8;
        a3 = (__int16)a3;
        if ( (__int16)a3 < 1 )
          break;
        result += 200;
        --v4;
      }
      while ( v4 );
    }
  }
  return result;
}


// Function: sub_802F180 @ 0x0802F180
unsigned int __fastcall sub_802F180(char a1, unsigned __int8 a2)
{
  _BYTE v5[24]; // [sp+8h] [bp-18h] BYREF

  v5[0] = a1;
  sub_8030046(&byte_2000106F, 1);
  sub_8004BA0(2, &byte_2000106F, 1, v5, a2, 0);
  v5[0] = a1 + 6;
  sub_8030046(&byte_20001070, 1);
  sub_8004BA0(2, &byte_20001070, 1, v5, a2, 0);
  v5[0] = a1 + 13;
  sub_8030046(&byte_20001071, 1);
  sub_8004BA0(2, &byte_20001071, 1, v5, a2, 0);
  v5[0] = a1 + 15;
  sub_8030046(&byte_20001072, 1);
  sub_8004BA0(2, &byte_20001072, 1, v5, a2, 0);
  v5[0] = a1 + 21;
  sub_8030046(&byte_20001073, 1);
  sub_8004BA0(2, &byte_20001073, 1, v5, a2, 0);
  v5[0] = a1 + 27;
  sub_8030046(&byte_20001074, 1);
  return sub_8004BA0(2, &byte_20001074, 1, v5, a2, 0);
}


// Function: sub_802F270 @ 0x0802F270
void __fastcall sub_802F270(char a1, unsigned __int8 a2)
{
  char v2; // [sp+8h] [bp-18h] BYREF

  if ( (unsigned __int8)byte_2000107F >> 5 == 4 )
  {
    v2 = a1 - 16;
    sub_8004BA0(4, &byte_20001080, 5, &v2, a2, 1);
  }
  else
  {
    sub_802EAD4((unsigned __int8)byte_20001080, a1, (unsigned __int8)(a2 + 3));
    sub_802E3E8();
    sub_802E3E8();
  }
}


// Function: sub_802F2E2 @ 0x0802F2E2
unsigned int __fastcall sub_802F2E2(int a1, signed __int8 a2)
{
  int v3; // r6
  int v4; // r0
  int v6; // [sp+Ch] [bp-14h] BYREF

  v6 = a1;
  if ( byte_2000104D < 0 )
  {
    if ( (byte_2000104D & 0x20) != 0 )
      v3 = 8;
    else
      v3 = 7;
  }
  else
  {
    v3 = 3;
  }
  v4 = sub_802FD28(byte_20001085, 16);
  if ( (unsigned __int8)sub_802FD98(v3, byte_20001085, v4, 0, 0, 0) < 0x8Eu )
    return sub_8004BA0(v3, byte_20001085, 16, &v6, a2, 0);
  else
    return sub_802FFD2(v3, byte_20001085, 16, 199, a2, 0);
}


// Function: sub_802F358 @ 0x0802F358
int __fastcall sub_802F358(unsigned int a1, unsigned int a2, char *a3, int a4, int a5)
{
  unsigned __int8 v9; // r4
  int v10; // r1
  int result; // r0
  int v12; // r10
  char *v13; // r0
  int v14; // r2
  bool v15; // cf
  unsigned __int8 v16; // r5
  unsigned __int8 v17; // r6
  int v18; // r0
  int v19; // r0
  char v20; // [sp+8h] [bp-28h] BYREF
  char v21; // [sp+9h] [bp-27h] BYREF
  char v22[38]; // [sp+Ah] [bp-26h] BYREF

  v9 = a1 - 1;
  v20 = a1 - 1;
  v21 = a1 + 2;
  v10 = 0;
  result = (unsigned __int8)a3[1] - 33;
  v12 = (unsigned __int8)result;
  if ( (unsigned __int8)result < 0x60u )
  {
    v13 = (char *)&unk_802F5A0 + 8 * (unsigned __int8)result;
    if ( *((_DWORD *)v13 + 1) && *a3 == 47 )
    {
      sub_8004596((int)v13, a1, a2, a5);
      v10 = 1;
    }
    result = (int)&unk_802F8A0 + 8 * v12;
    if ( *(_DWORD *)(result + 4) )
    {
      v14 = (unsigned __int8)*a3;
      if ( v14 == 92 )
        goto LABEL_10;
      v15 = (unsigned int)(v14 - 65) >= 0x1A;
      if ( (unsigned int)(v14 - 65) >= 0x1A )
        v15 = (unsigned int)(v14 - 48) >= 0xA;
      if ( !v15 )
      {
LABEL_10:
        sub_8004596(result, a1, a2, a5);
        result = (unsigned __int8)*a3;
        if ( result != 92 )
        {
          v16 = a2 - 1;
          v17 = a2 - 1;
          sub_803005E(v9, v17, 7, 8);
          if ( a5 == 1 )
          {
            sub_802FBE8(v9, v17, 7, 8, 1);
            return sub_8004BA0(1, a3, 1, &v20, v16, 1);
          }
          else
          {
            return sub_8004BA0(1, a3, 1, &v20, v16, a5);
          }
        }
        return result;
      }
    }
    if ( v10 )
      return result;
  }
  if ( a4 )
  {
    sub_8004596((int)&unk_802FBA0, v9, (unsigned __int8)(a2 + 1), a5);
    v18 = (unsigned __int8)*a3;
    if ( (unsigned int)(v18 - 33) >= 0x5E )
      LOBYTE(v18) = 32;
    v22[0] = v18;
    v19 = (unsigned __int8)a3[1];
    if ( (unsigned int)(v19 - 33) >= 0x5E )
      LOBYTE(v19) = 32;
    v22[1] = v19;
    return sub_8004BA0(1, v22, 2, &v21, a2 + 4, a5);
  }
  return result;
}


// Function: sub_802F47E @ 0x0802F47E
void __fastcall sub_802F47E(unsigned int a1, unsigned int a2, char *a3, int a4, char a5)
{
  unsigned __int8 v9; // r9
  int v10; // r1
  unsigned __int8 v11; // r0
  int v12; // r10
  unsigned __int8 *v13; // r0
  unsigned __int8 *v14; // r0
  int v15; // r2
  bool v16; // cf
  int v17; // r0
  int v18; // r0
  char v19[2]; // [sp+10h] [bp-28h] BYREF
  unsigned __int8 v20; // [sp+12h] [bp-26h] BYREF
  unsigned __int8 v21[37]; // [sp+13h] [bp-25h] BYREF

  v9 = a1 - 2;
  v21[0] = a1 - 2;
  v20 = a1 + 4;
  v10 = 0;
  v11 = a3[1] - 33;
  v12 = v11;
  if ( v11 < 0x60u )
  {
    v13 = (unsigned __int8 *)&unk_802F5A0 + 8 * v11;
    if ( *((_DWORD *)v13 + 1) && *a3 == 47 )
    {
      sub_80045D4(v13, a1, a2, 0, 0, 0, 2, 0);
      v10 = 1;
    }
    v14 = (unsigned __int8 *)&unk_802F8A0 + 8 * v12;
    if ( *((_DWORD *)v14 + 1) )
    {
      v15 = (unsigned __int8)*a3;
      if ( v15 == 92 )
        goto LABEL_10;
      v16 = (unsigned int)(v15 - 65) >= 0x1A;
      if ( (unsigned int)(v15 - 65) >= 0x1A )
        v16 = (unsigned int)(v15 - 48) >= 0xA;
      if ( !v16 )
      {
LABEL_10:
        sub_80045D4(v14, a1, a2, 0, 0, 0, 2, 0);
        if ( *a3 != 92 )
        {
          sub_803005E(v9, (unsigned __int8)(a2 - 2), 14, 16);
          sub_8004D84(1, a3, 1, v21, a2 - 2, 0);
        }
        return;
      }
    }
    if ( v10 )
      return;
  }
  if ( a4 )
  {
    sub_80045D4(byte_802FBA0, (unsigned __int8)(a1 - 1), (unsigned __int8)(a2 + 1), 0, 0, 0, 2, a5);
    v17 = (unsigned __int8)*a3;
    if ( (unsigned int)(v17 - 33) >= 0x5E )
      LOBYTE(v17) = 32;
    v19[0] = v17;
    v18 = (unsigned __int8)a3[1];
    if ( (unsigned int)(v18 - 33) >= 0x5E )
      LOBYTE(v18) = 32;
    v19[1] = v18;
    sub_8004D84(1, v19, 2, &v20, a2 + 8, 0);
  }
}


// Function: sub_802FBA8 @ 0x0802FBA8
int __fastcall sub_802FBA8(_BYTE *a1)
{
  int v1; // r1
  int v2; // r2

  v1 = 0;
  v2 = (unsigned __int8)a1[1];
  if ( (unsigned int)(v2 - 33) < 0x5E )
  {
    v1 = 1128 * (*a1 != 47) + 134625984 + 12 * v2 - 396;
    if ( !**(_BYTE **)(1128 * (*a1 != 47) + 134625984 + 12 * v2 - 392) )
      return 134625996;
  }
  return v1;
}


// Function: sub_802FBE8 @ 0x0802FBE8
unsigned int __fastcall sub_802FBE8(unsigned int result, unsigned int a2, __int16 a3, __int16 a4, int a5)
{
  unsigned int v5; // r5
  int v6; // r6
  int v7; // r7
  unsigned __int8 v8; // r1
  _BYTE *v9; // r3
  _BYTE *v10; // r6
  int v11; // r7
  _BYTE *v12; // r6
  int v13; // r7

  v5 = a2 >> 3;
  v6 = a2 & 7;
  if ( (unsigned __int16)(a4 + a2) >= 0x81u )
    LOBYTE(a4) = 0x80 - a2;
  if ( (unsigned __int16)((unsigned __int8)a4 + (_WORD)v6) < 9u )
    v7 = (unsigned __int8)a4;
  else
    v7 = (unsigned __int8)(8 - v6);
  v8 = a4 - v7;
  if ( result < 0xC8 )
  {
    if ( (unsigned __int16)(result + a3) >= 0xC8u )
      LOBYTE(a3) = -56 - result;
    while ( v5 < 0x10 && v7 )
    {
      v9 = (char *)&unk_80300E4 + 8 * v6 + v7 - 1;
      if ( a5 )
      {
        if ( (_BYTE)a3 )
        {
          v12 = &byte_20000008[200 * v5 + result];
          v13 = (unsigned __int8)a3;
          do
          {
            *v12++ ^= *v9;
            --v13;
          }
          while ( v13 );
        }
      }
      else if ( (_BYTE)a3 )
      {
        v10 = &byte_20000008[200 * v5 + result];
        v11 = (unsigned __int8)a3;
        do
        {
          *v10++ |= *v9;
          --v11;
        }
        while ( v11 );
      }
      if ( v8 < 9u )
        v7 = v8;
      else
        v7 = 8;
      v8 -= v7;
      v5 = (unsigned __int8)(v5 + 1);
      v6 = 0;
    }
  }
  return result;
}


// Function: sub_802FC9C @ 0x0802FC9C
unsigned int __fastcall sub_802FC9C(int a1, unsigned __int8 a2, int a3, int a4)
{
  char v8[12]; // [sp+8h] [bp-20h] BYREF
  int v9; // [sp+14h] [bp-14h] BYREF

  v9 = a1;
  sub_8030648(v8, 5);
  sub_8030688(v8, a3, a4);
  sub_803002E(v8, 5);
  return sub_8004BA0(3, v8, 5, &v9, a2, 0);
}


// Function: sub_802FCD8 @ 0x0802FCD8
void __fastcall sub_802FCD8(int a1, char *a2, int a3, unsigned __int8 a4, char a5, char a6)
{
  int v9; // r0
  char v10; // r6
  _BYTE v11[32]; // [sp+8h] [bp-20h] BYREF

  v9 = sub_802FD28(a2, a3);
  v10 = v9;
  if ( v9 )
  {
    v11[0] = a5 + ((201 - (unsigned int)(unsigned __int8)sub_802FD98(a1, a2, v9, 0, 0, 0)) >> 1);
    sub_8004BA0(a1, a2, v10, v11, a4, a6);
  }
  JUMPOUT(0x8030022);
}


// Function: sub_802FD28 @ 0x0802FD28
void __fastcall sub_802FD28(int a1, int a2)
{
  int v4; // r7

  v4 = 0;
  if ( a2 >= 1 )
  {
    do
    {
      if ( sub_8030650(v4 + a1) )
      {
        if ( byte_2000104D < 0 )
          sub_80310E4(v4 + a1, &unk_802FD84, 2);
        LOBYTE(v4) = v4 + 1;
      }
      v4 = (unsigned __int8)(v4 + 1);
    }
    while ( v4 < a2 );
  }
  JUMPOUT(0x8030582);
}


// Function: sub_802FD88 @ 0x0802FD88
int __fastcall sub_802FD88(int a1, int a2, int a3, int a4, int a5)
{
  return sub_802FD98(a1, a2, a3, 0, a4, a5);
}


// Function: sub_802FD98 @ 0x0802FD98
unsigned int __fastcall sub_802FD98(
        unsigned int a1,
        unsigned __int8 *a2,
        unsigned __int8 a3,
        unsigned __int8 a4,
        unsigned __int8 a5,
        _BYTE *a6)
{
  unsigned int v6; // r4
  unsigned int v10; // r8
  int v11; // r9
  bool v12; // zf
  int v13; // r5
  unsigned int v14; // r0
  int v15; // r11
  int v16; // r0
  int v17; // r5
  unsigned int v18; // r4
  bool v19; // zf
  unsigned int v20; // r2
  int v21; // r11
  unsigned int v22; // r0
  bool v23; // zf
  bool v24; // zf
  bool v25; // zf
  int v27; // [sp+0h] [bp-40h]
  _BYTE v28[4]; // [sp+4h] [bp-3Ch] BYREF
  _BYTE v29[8]; // [sp+8h] [bp-38h] BYREF
  int v30; // [sp+10h] [bp-30h]
  int v31; // [sp+14h] [bp-2Ch]

  v6 = a1;
  v10 = 0;
  v27 = 0;
  v11 = 0;
  v30 = 1;
  v31 = 0;
  if ( a6 )
    *a6 = 0;
  if ( (byte_2000104D & 0x80) == 0 )
    v27 = 1;
  if ( a1 != 6 )
  {
    v12 = a1 == 7;
    if ( a1 != 7 )
      v12 = a1 == 8;
    if ( v12 || a1 == 9 )
    {
      v31 = 1;
      if ( a1 != 7 )
        v30 = 2;
    }
    while ( 1 )
    {
      if ( !a3 )
        return v10;
      v13 = 0;
      if ( v31 )
      {
        v13 = sub_8030650(a2);
        if ( v13 )
          v6 = 11;
        else
          v6 = 10;
      }
      if ( !v27 && v13 )
      {
        if ( a3 < 2u )
          goto LABEL_88;
        v14 = sub_80048F2(a2);
      }
      else
      {
        if ( !v27 || !sub_8030650(a2) )
        {
          v14 = sub_802EBA0(v6, *a2);
LABEL_26:
          v15 = 1;
          goto LABEL_30;
        }
        v14 = sub_802EBA0(v6, 0x10u);
        if ( a3 < 2u )
          goto LABEL_26;
      }
      v15 = 2;
LABEL_30:
      sub_80055A4((int)v29, v6, v14, v28);
      if ( a4 )
      {
        if ( !v27 && v13 && a4 == 1 )
          v10 = (unsigned __int16)(v10 + (v28[0] + v29[0]) * v30 / 2);
      }
      else
      {
        v10 = (unsigned __int16)(v10 + v30 * (v28[0] + v29[0]));
      }
      if ( !v11 )
      {
        if ( a6 && a5 >= v10 )
          *a6 += v15;
        else
          v11 = 1;
      }
      a2 += v15;
      a3 -= v15;
      if ( v27 || !v13 || a4 < 2u )
      {
        if ( a4 )
          --a4;
      }
      else
      {
        a4 -= 2;
      }
    }
  }
  while ( a3 )
  {
    v16 = sub_8030664(a2);
    v17 = v16;
    if ( v16 == 1 )
    {
      v18 = 11;
    }
    else if ( v16 == 2 )
    {
      v18 = 10;
    }
    else
    {
      v18 = 3;
    }
    if ( v27 )
      goto LABEL_59;
    v19 = v16 == 0;
    if ( v16 )
      v19 = v16 == 2;
    if ( v19 )
    {
LABEL_59:
      if ( !v27 || v16 != 1 )
      {
        v20 = sub_802EBA0(v18, *a2);
LABEL_63:
        v21 = 1;
        goto LABEL_67;
      }
      v20 = sub_802EBA0(v18, 0x10u);
      if ( a3 < 2u )
        goto LABEL_63;
    }
    else
    {
      if ( a3 < 2u )
      {
LABEL_88:
        v25 = v11 == 0;
        if ( !v11 )
          v25 = a4 == 0;
        if ( v25 )
          *a6 += a3;
        return v10;
      }
      v20 = sub_80048F2(a2);
    }
    v21 = 2;
LABEL_67:
    sub_80055A4((int)v29, v18, v20, v28);
    if ( !a4 )
    {
      LOWORD(v22) = v28[0] + v29[0] + (_WORD)v10;
LABEL_76:
      v10 = (unsigned __int16)v22;
      goto LABEL_77;
    }
    v23 = v27 == 0;
    if ( !v27 )
      v23 = v17 == 1;
    if ( v23 )
      v23 = a4 == 1;
    if ( v23 )
    {
      v22 = v10 + (v28[0] + v29[0]) / 2;
      goto LABEL_76;
    }
LABEL_77:
    if ( !v11 )
    {
      if ( a6 && a5 >= v10 )
        *a6 += v21;
      else
        v11 = 1;
    }
    a2 += v21;
    a3 -= v21;
    if ( v27 )
      goto LABEL_45;
    v24 = v17 == 0;
    if ( v17 )
      v24 = v17 == 2;
    if ( v24 || a4 < 2u )
    {
LABEL_45:
      if ( a4 )
        --a4;
    }
    else
    {
      a4 -= 2;
    }
  }
  return v10;
}


// Function: sub_802FFD2 @ 0x0802FFD2
void __fastcall sub_802FFD2(unsigned int a1, unsigned __int8 *a2, int a3, int a4, unsigned __int8 a5, char a6)
{
  int v9; // r0
  char v10; // r5
  unsigned __int8 v11; // r0
  char v12; // r0
  _BYTE v13[32]; // [sp+8h] [bp-20h] BYREF

  sub_802FD28((int)a2, a3);
  v10 = v9;
  if ( v9 )
  {
    v11 = sub_802FD98(a1, a2, v9, 0, 0, 0);
    if ( a4 < v11 )
      v12 = 0;
    else
      v12 = a4 - v11 + 1;
    v13[0] = v12;
    sub_8004BA0(a1, (char *)a2, v10, v13, a5, a6);
  }
}


// Function: sub_803002E @ 0x0803002E
_BYTE *__fastcall sub_803002E(_BYTE *result, int a2)
{
  for ( ; a2; a2 = (unsigned __int8)(a2 - 1) )
  {
    if ( *result == 48 )
      *result = 15;
    ++result;
  }
  return result;
}


// Function: sub_8030046 @ 0x08030046
_BYTE *__fastcall sub_8030046(_BYTE *result, int a2)
{
  for ( ; a2; a2 = (unsigned __int8)(a2 - 1) )
  {
    if ( *result == 48 )
      *result = 15;
    ++result;
  }
  return result;
}


// Function: sub_803005E @ 0x0803005E
unsigned int __fastcall sub_803005E(unsigned int result, unsigned int a2, __int16 a3, __int16 a4)
{
  unsigned int v4; // r4
  int v5; // r5
  int v6; // r6
  unsigned __int8 v7; // r1
  char v8; // r3
  _BYTE *v9; // r5
  int v10; // r6

  v4 = a2 >> 3;
  v5 = a2 & 7;
  if ( (unsigned __int16)(a4 + a2) >= 0x81u )
    LOBYTE(a4) = 0x80 - a2;
  if ( (unsigned __int16)((unsigned __int8)a4 + (_WORD)v5) < 9u )
    v6 = (unsigned __int8)a4;
  else
    v6 = (unsigned __int8)(8 - v5);
  v7 = a4 - v6;
  if ( result < 0xC8 )
  {
    if ( (unsigned __int16)(result + a3) >= 0xC8u )
      LOBYTE(a3) = -56 - result;
    while ( v4 < 0x10 && v6 )
    {
      v8 = ~byte_80300E4[8 * v5 - 1 + v6];
      if ( (_BYTE)a3 )
      {
        v9 = &byte_20000008[200 * v4 + result];
        v10 = (unsigned __int8)a3;
        do
        {
          *v9++ &= v8;
          --v10;
        }
        while ( v10 );
      }
      if ( v7 < 9u )
        v6 = v7;
      else
        v6 = 8;
      v7 -= v6;
      v4 = (unsigned __int8)(v4 + 1);
      v5 = 0;
    }
  }
  return result;
}


// Function: sub_8030124 @ 0x08030124
unsigned int __fastcall sub_8030124(unsigned int a1, unsigned int a2, int a3, int a4)
{
  char v4; // r5
  char v5; // r7
  char v7; // r6
  unsigned __int8 v8; // r0
  unsigned __int8 v9; // r1
  unsigned __int8 v10; // r6
  unsigned __int8 v11; // r4
  unsigned __int8 v13; // r9
  unsigned __int8 v14; // r11
  int v15; // r10

  v4 = a1;
  v5 = a2;
  if ( a3 == 1 )
  {
    v7 = a2 - 3;
    sub_8004596((int)&unk_8030250, (unsigned __int8)(a1 - 3), (unsigned __int8)(a2 - 3), 0);
    sub_803005E((unsigned __int8)(v4 - 1), (unsigned __int8)(v7 + 1), 3, 5);
    return sub_803005E((unsigned __int8)(v4 - 2), (unsigned __int8)(v5 - 1), 5, 3);
  }
  else
  {
    if ( (unsigned int)(a3 - 2) <= 1 )
    {
      if ( a1 < 7 )
        v8 = 0;
      else
        v8 = a1 - 6;
      if ( a2 < 5 )
        v9 = 0;
      else
        v9 = a2 - 4;
      v10 = v9 + 1;
      v11 = v8 + 1;
      if ( a3 == 2 )
      {
        v13 = v8;
        v14 = v9;
        v15 = (unsigned __int8)(a4 % 100 / 10);
        sub_8004596((int)&unk_80302A8 + 8 * v15, v8, v9, 2);
        sub_8004596((int)&unk_8030258 + 8 * v15, v11, v10, 0);
        sub_8004596((int)&unk_80302F8 + 8 * (unsigned __int8)(a4 % 10), (unsigned __int8)(v13 + 7), v14, 2);
      }
      else
      {
        sub_802FBE8(v8, v9, 13, 9, 0);
        sub_8004596((int)&unk_8030258 + 8 * (unsigned __int8)(a4 % 100 / 10), v11, v10, 1);
      }
      JUMPOUT(0x802F0F2);
    }
    return a4;
  }
}


// Function: sub_8030348 @ 0x08030348
__int64 __fastcall sub_8030348(unsigned int a1, unsigned int a2)
{
  char v2; // r4
  char v3; // r5
  unsigned __int8 v4; // r4
  unsigned __int8 v5; // r5
  unsigned __int8 *v6; // r6
  int v7; // r7
  char *v8; // r9
  int v9; // r10
  __int64 v11; // [sp+0h] [bp-28h] BYREF

  v2 = a1;
  v3 = a2;
  LODWORD(v11) = 197121;
  sub_8004596((int)&unk_80303A8, a1, a2, 0);
  v4 = v2 + 50;
  v5 = v3 + 51;
  v6 = (unsigned __int8 *)&v11;
  v7 = 3;
  do
  {
    v8 = (char *)&unk_200010F3;
    v9 = 36;
    do
    {
      if ( (unsigned __int8)v8[277] == *v6 )
        sub_80303B0(v4, v5, v8 + 276);
      v8 -= 5;
      --v9;
    }
    while ( v9 );
    ++v6;
    --v7;
  }
  while ( v7 );
  return v11;
}


// Function: sub_80303B0 @ 0x080303B0
unsigned int __fastcall sub_80303B0(int a1, char a2, unsigned __int8 *a3)
{
  int v3; // r4
  unsigned int v4; // r7
  unsigned int v5; // r12
  __int16 v6; // lr
  int v7; // r0
  __int16 v8; // r12
  unsigned int v9; // r7

  v3 = (unsigned __int8)(46 * (90 - (unsigned int)a3[2]) / 0x5A);
  v4 = (unsigned __int16)(a3[3] + (a3[4] << 8));
  v5 = v4;
  v6 = 1;
  if ( v4 < 0x169 )
  {
    if ( v4 >= 0xB5 )
    {
      v6 = -1;
      v5 = (unsigned __int16)(v4 - 180);
    }
    if ( v5 >= 0x5B )
      LOWORD(v5) = 180 - v5;
  }
  else
  {
    LOWORD(v5) = 0;
  }
  v7 = a1 + (__int16)(v6 * word_8030470[(unsigned __int16)v5]) * v3 / 10000;
  v8 = 1;
  if ( v4 >= 0x169 )
    LOWORD(v4) = 0;
  v9 = (unsigned __int16)(v4 + 90);
  if ( v9 >= 0x169 )
    v9 = (unsigned __int16)(v9 - 360);
  if ( v9 >= 0xB5 )
  {
    v8 = -1;
    v9 = (unsigned __int16)(v9 - 180);
  }
  if ( v9 >= 0x5B )
    LOWORD(v9) = 180 - v9;
  return sub_8030124(
           (unsigned __int8)v7,
           (unsigned __int8)(a2 - v3 * (__int16)(v8 * word_8030470[(unsigned __int16)v9]) / 10000),
           a3[1],
           *a3);
}


// Function: sub_8030528 @ 0x08030528
unsigned int __fastcall sub_8030528(int a1, int a2)
{
  unsigned int v3; // r5
  unsigned __int8 v4; // r6
  signed int v5; // r7

  v3 = a2;
  v4 = 0;
  v5 = 0;
  if ( a2 >= 1 )
  {
    do
    {
      if ( sub_8030664(v5 + a1) == 1 )
      {
        if ( byte_2000104D < 0 )
        {
          if ( sub_80310E4(v5 + a1, &unk_80305F4, 2) )
            v4 = v5 + 2;
          LOBYTE(v5) = v5 + 1;
        }
      }
      else if ( *(_BYTE *)(v5 + a1) != 32 )
      {
        v4 = v5 + 1;
      }
      v5 = (unsigned __int8)(v5 + 1);
    }
    while ( v5 < (int)v3 );
  }
  if ( v3 > v4 )
    return v4;
  return v3;
}


// Function: sub_8030588 @ 0x08030588
int __fastcall sub_8030588(int a1, int a2, int a3)
{
  int v6; // r6
  int v7; // r7
  int v8; // r0
  int v9; // r5
  int v10; // r0

  v6 = a2;
  v7 = 1;
  if ( !a1 )
    return 0;
  sub_802FD28(a1, a2);
  if ( v8 )
  {
    v9 = 0;
    if ( a2 >= 1 )
    {
      do
      {
        if ( sub_8030664(v9 + a1) == 1 )
        {
          if ( !sub_80310E4(v9 + a1, &unk_80305F4, 2) )
          {
            v6 -= 2;
            LOBYTE(v9) = v9 + 1;
          }
        }
        else
        {
          v10 = *(unsigned __int8 *)(v9 + a1);
          if ( v10 == 32 || a3 && a3 == v10 )
            --v6;
        }
        v9 = (unsigned __int8)(v9 + 1);
      }
      while ( v9 < a2 );
    }
    if ( (_BYTE)v6 )
      return 0;
  }
  return v7;
}


// Function: sub_803060C @ 0x0803060C
int __fastcall sub_803060C(int a1, int a2, unsigned __int8 a3)
{
  return sub_8030614(a1, a2, (unsigned __int16)(a3 | (a3 << 8)) | ((unsigned __int16)(a3 | (a3 << 8)) << 16));
}


// Function: sub_8030614 @ 0x08030614
_DWORD *__fastcall sub_8030614(_DWORD *result, unsigned int a2, int a3)
{
  bool v3; // cf
  int v4; // r1

  do
  {
    v3 = a2 >= 0x10;
    a2 -= 16;
    if ( v3 )
    {
      *result = a3;
      result[1] = a3;
      result[2] = a3;
      result[3] = a3;
      result += 4;
    }
  }
  while ( a2 != 0 && v3 );
  if ( __CFSHL__(a2, 29) )
  {
    *result = a3;
    result[1] = a3;
    result += 2;
  }
  if ( (a2 & 4) != 0 )
    *result++ = a3;
  v3 = __CFSHL__(a2, 31);
  v4 = a2 << 31;
  if ( v3 )
  {
    *(_WORD *)result = a3;
    result = (_DWORD *)((char *)result + 2);
  }
  if ( v4 < 0 )
  {
    *(_BYTE *)result = a3;
    return (_DWORD *)((char *)result + 1);
  }
  return result;
}


// Function: sub_8030648 @ 0x08030648
_DWORD *__fastcall sub_8030648(_DWORD *a1, unsigned int a2)
{
  return sub_8030614(a1, a2, 0);
}


// Function: sub_8030650 @ 0x08030650
int __fastcall sub_8030650(unsigned __int8 *a1)
{
  int v1; // r1
  int result; // r0
  bool v3; // cf

  v1 = *a1;
  result = 0;
  v3 = (unsigned int)(v1 - 129) >= 0x1F;
  if ( (unsigned int)(v1 - 129) >= 0x1F )
    v3 = (unsigned int)(v1 - 224) >= 0x10;
  if ( !v3 )
    return 1;
  return result;
}


// Function: sub_8030664 @ 0x08030664
int __fastcall sub_8030664(unsigned __int8 *a1)
{
  int v1; // r1
  int result; // r0
  bool v3; // cf

  v1 = *a1;
  result = 0;
  v3 = (unsigned int)(v1 - 129) >= 0x1F;
  if ( (unsigned int)(v1 - 129) >= 0x1F )
    v3 = (unsigned int)(v1 - 224) >= 0x10;
  if ( !v3 )
    return 1;
  if ( (unsigned int)(v1 - 161) < 0x3F )
    return 2;
  return result;
}


// Function: sub_8030688 @ 0x08030688
_DWORD *__fastcall sub_8030688(_DWORD *result, int *a2, unsigned int a3)
{
  char v3; // t1
  bool v4; // cf
  unsigned int i; // r2
  int v6; // r3
  int v7; // r4
  int v8; // r5
  int v9; // r12
  bool v10; // nf
  int v11; // r3
  int v12; // r12
  int v13; // t1
  __int16 v14; // t1
  int v15; // r3
  int v16; // r12
  _DWORD *v17; // r0

  if ( a3 )
  {
    if ( (_DWORD)a2 << 30 )
    {
      while ( 1 )
      {
        --a3;
        v3 = *(_BYTE *)a2;
        a2 = (int *)((char *)a2 + 1);
        *(_BYTE *)result = v3;
        result = (_DWORD *)((char *)result + 1);
        if ( !a3 )
          break;
        if ( !((_DWORD)a2 << 30) )
          goto LABEL_5;
      }
    }
    else
    {
LABEL_5:
      if ( (_DWORD)result << 30 )
      {
        v4 = a3 >= 8;
        for ( i = a3 - 8; v4; result = v17 + 1 )
        {
          v15 = *a2;
          v16 = a2[1];
          a2 += 2;
          v4 = i >= 8;
          i -= 8;
          *result = v15;
          v17 = result + 1;
          *v17 = v16;
        }
        v10 = (i & 4) != 0;
      }
      else
      {
        v4 = a3 >= 0x10;
        for ( i = a3 - 16; v4; result += 4 )
        {
          v6 = *a2;
          v7 = a2[1];
          v8 = a2[2];
          v9 = a2[3];
          a2 += 4;
          v4 = i >= 0x10;
          i -= 16;
          *result = v6;
          result[1] = v7;
          result[2] = v8;
          result[3] = v9;
        }
        v10 = (i & 4) != 0;
        if ( __CFSHL__(i, 29) )
        {
          v11 = *a2;
          v12 = a2[1];
          a2 += 2;
          *result = v11;
          result[1] = v12;
          result += 2;
        }
      }
      if ( v10 )
      {
        v13 = *a2++;
        *result++ = v13;
      }
      if ( __CFSHL__(i, 31) )
      {
        v14 = *(_WORD *)a2;
        a2 = (int *)((char *)a2 + 2);
        *(_WORD *)result = v14;
        result = (_DWORD *)((char *)result + 2);
      }
      if ( (i & 1) != 0 )
        *(_BYTE *)result = *(_BYTE *)a2;
    }
  }
  return result;
}


// Function: sub_80306FE @ 0x080306FE
_BYTE *__fastcall sub_80306FE(_BYTE *result, char *a2)
{
  _BYTE *v2; // r2
  char v4; // t1

  v2 = result;
  if ( *result )
  {
    while ( *++v2 )
      ;
  }
  do
  {
    v4 = *a2++;
    *v2 = v4;
  }
  while ( *v2++ );
  return result;
}


// Function: sub_803071C @ 0x0803071C
unsigned __int8 *__fastcall sub_803071C(unsigned __int8 *a1)
{
  unsigned __int8 *v1; // r3
  int i; // r2
  int v4; // t1
  int j; // r1
  int v6; // t1
  int v7; // t1

  v1 = a1 + 1;
  if ( (_DWORD)a1 << 30 )
  {
    while ( *a1++ )
    {
      if ( !((_DWORD)a1 << 30) )
        goto LABEL_4;
    }
  }
  else
  {
LABEL_4:
    for ( i = *(_DWORD *)a1; ((i - 16843009) & ~i & 0x80808080) == 0; i = v4 )
    {
      v4 = *((_DWORD *)a1 + 1);
      a1 += 4;
    }
    v6 = *a1++;
    for ( j = v6; j; j = v7 )
      v7 = *a1++;
  }
  return (unsigned __int8 *)(a1 - v1);
}


// Function: sub_8030754 @ 0x08030754
unsigned int __fastcall sub_8030754(unsigned int a1, _WORD *a2, unsigned __int16 *a3, int a4, int a5, int a6)
{
  int v6; // r6
  signed int v8; // r3
  unsigned int v9; // r1
  int v10; // r4
  int i; // r2
  int v12; // r0
  unsigned int v13; // r0

  v6 = a4;
  while ( a1 >= (unsigned __int16)*a2 )
  {
    ++a2;
    ++a3;
    if ( !--v6 )
      goto LABEL_6;
  }
  if ( !v6 )
  {
LABEL_6:
    --a2;
    --a3;
    if ( a6 )
      return *a3;
  }
  if ( v6 == a4 )
  {
    if ( a5 )
      return *a3;
    ++a2;
    ++a3;
  }
  v8 = (unsigned __int16)*(a2 - 1);
  v9 = (unsigned __int16)(*a2 - v8);
  v10 = *(a3 - 1);
  for ( i = *a3 - v10; (int)a1 < v8; v10 -= i )
    v8 -= v9;
  v12 = (unsigned __int16)(a1 - v8);
  if ( i < 0 )
    v13 = v10 - v12 * (unsigned int)(unsigned __int16)-(__int16)i / v9;
  else
    v13 = v12 * (unsigned int)(unsigned __int16)i / v9 + v10;
  return __usat(0x10u, v13);
}


// Function: sub_80307C8 @ 0x080307C8
int __fastcall sub_80307C8(int a1)
{
  int v1; // r4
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
  int result; // r0

  v1 = 0;
  dword_40011010 = 2048;
  dword_40011014 = 2048;
  if ( a1 )
    dword_40011014 = 0x2000;
  else
    dword_40011010 = 0x2000;
  dword_40011010 = 2048;
  dword_40011014 = 2048;
  while ( (dword_40011008 & 0x200) == 0 )
    ;
  dword_40011010 = 2048;
  dword_40011014 = 2048;
  while ( (dword_40011008 & 0x200) != 0 )
    ;
  if ( (dword_40011008 & 0x1000) != 0 )
    v1 = 1;
  dword_40011010 = 2048;
  v2 = 2 * v1;
  dword_40011014 = 2048;
  if ( (dword_40011008 & 0x1000) != 0 )
    v2 |= 1u;
  dword_40011010 = 2048;
  v3 = 2 * v2;
  dword_40011014 = 2048;
  if ( (dword_40011008 & 0x1000) != 0 )
    v3 |= 1u;
  dword_40011010 = 2048;
  v4 = 2 * v3;
  dword_40011014 = 2048;
  if ( (dword_40011008 & 0x1000) != 0 )
    v4 |= 1u;
  dword_40011010 = 2048;
  v5 = 2 * v4;
  dword_40011014 = 2048;
  if ( (dword_40011008 & 0x1000) != 0 )
    v5 |= 1u;
  dword_40011010 = 2048;
  v6 = 2 * v5;
  dword_40011014 = 2048;
  if ( (dword_40011008 & 0x1000) != 0 )
    v6 |= 1u;
  dword_40011010 = 2048;
  v7 = 2 * v6;
  dword_40011014 = 2048;
  if ( (dword_40011008 & 0x1000) != 0 )
    v7 |= 1u;
  dword_40011010 = 2048;
  v8 = 2 * v7;
  dword_40011014 = 2048;
  if ( (dword_40011008 & 0x1000) != 0 )
    v8 |= 1u;
  dword_40011010 = 2048;
  v9 = 2 * v8;
  dword_40011014 = 2048;
  if ( (dword_40011008 & 0x1000) != 0 )
    v9 |= 1u;
  dword_40011010 = 2048;
  v10 = 2 * v9;
  dword_40011014 = 2048;
  if ( (dword_40011008 & 0x1000) != 0 )
    v10 |= 1u;
  dword_40011010 = 2048;
  v11 = 2 * v10;
  dword_40011014 = 2048;
  if ( (dword_40011008 & 0x1000) != 0 )
    v11 |= 1u;
  dword_40011010 = 2048;
  result = 2 * v11;
  dword_40011014 = 2048;
  if ( (dword_40011008 & 0x1000) != 0 )
    result |= 1u;
  dword_40011014 = 2048;
  dword_40011010 = 256;
  return result;
}


// Function: sub_8030ABA @ 0x08030ABA
int sub_8030ABA()
{
  int result; // r0
  unsigned int v1; // r10
  unsigned int v2; // r9
  int v3; // r0
  int v4; // r1
  bool v5; // cc
  unsigned int v6; // r0
  unsigned int v7; // r0
  char v8; // r4
  unsigned int v9; // r1
  __int16 v10; // r0
  unsigned int v11; // r0
  unsigned int v12; // r1
  __int16 v13; // r0
  unsigned int v14; // r6
  unsigned int v15; // r0
  bool v16; // zf
  __int16 v17; // [sp+8h] [bp-30h] BYREF
  __int16 v18; // [sp+Ah] [bp-2Eh]
  unsigned __int16 v19; // [sp+Ch] [bp-2Ch] BYREF
  __int16 v20; // [sp+Eh] [bp-2Ah]
  __int16 v21; // [sp+10h] [bp-28h] BYREF
  __int16 v22; // [sp+12h] [bp-26h]

  if ( byte_20001F6C != 1 )
  {
    result = sub_8001E2E((int)&GPIOC_CRL, 1024);
    if ( result )
      return result;
    word_20001F6E = sub_80307C8(0);
    word_20001F70 = sub_80307C8(1);
    LOBYTE(word_20001F14) = 0;
    result = 1;
    goto LABEL_46;
  }
  result = (unsigned __int8)word_20001F14;
  if ( (unsigned __int8)word_20001F14 < 0xAu )
    return result;
  if ( !sub_8001E2E((int)&GPIOC_CRL, 1024) )
  {
    v1 = sub_80307C8(0);
    v2 = sub_80307C8(1);
    if ( (byte_20001F94 & 1) != 0 )
    {
      LOBYTE(v17) = byte_20001FBB;
      v8 = byte_20001FBC;
      v9 = (unsigned __int16)(v1 - word_20001F6E);
      if ( (_WORD)v1 != word_20001F6E )
      {
        if ( v1 < (unsigned __int16)word_20001F6E )
        {
          v9 = (unsigned __int16)(word_20001F6E - v1);
          v10 = v1 + 8;
        }
        else
        {
          v10 = v1 - 8;
        }
        if ( v9 >= 9 )
        {
          word_20001F6E = v10;
          v19 = word_20001F70;
          v17 = word_20001FA6;
          v18 = word_20001FA2;
          v22 = sub_8030754((unsigned __int16)word_20001F70, &v17, (unsigned __int16 *)&word_20001F98, 2, 1, 1);
          v17 = word_20001FA4;
          v18 = word_20001FA0;
          v21 = sub_8030754(v19, &v17, (unsigned __int16 *)&word_20001F9C, 2, 1, 1);
          v11 = sub_8030754((unsigned __int16)word_20001F6E, &v21, word_80310DC, 2, 0, 0);
          if ( v11 >= 0xC8 )
            LOBYTE(v11) = -57;
          LOBYTE(v17) = -57 - v11;
        }
      }
      v12 = (unsigned __int16)(v2 - word_20001F70);
      if ( (_WORD)v2 != word_20001F70 )
      {
        if ( v2 < (unsigned __int16)word_20001F70 )
        {
          v12 = (unsigned __int16)(word_20001F70 - v2);
          v13 = v2 + 8;
        }
        else
        {
          v13 = v2 - 8;
        }
        if ( v12 >= 9 )
        {
          word_20001F70 = v13;
          v14 = (unsigned __int16)word_20001F6E;
          v19 = word_20001F9E;
          v20 = word_20001F9A;
          v22 = sub_8030754((unsigned __int16)word_20001F6E, &v19, (unsigned __int16 *)&word_20001FA0, 2, 1, 1);
          v19 = word_20001F9C;
          v20 = word_20001F98;
          v21 = sub_8030754(v14, &v19, (unsigned __int16 *)&word_20001FA4, 2, 1, 1);
          v15 = sub_8030754((unsigned __int16)word_20001F70, &v21, word_80310E0, 2, 0, 0);
          if ( v15 >= 0x80 )
            LOBYTE(v15) = 127;
          v8 = 127 - v15;
        }
      }
      v16 = (unsigned __int8)v17 == (unsigned __int8)byte_20001FBB;
      if ( (unsigned __int8)v17 == (unsigned __int8)byte_20001FBB )
        v16 = v8 == byte_20001FBC;
      if ( v16 )
        goto LABEL_42;
      __disable_irq();
      byte_20001FBB = v17;
      byte_20001FBC = v8;
    }
    else
    {
      v3 = (__int16)(v1 - word_20001F6E);
      v4 = (__int16)(v2 - word_20001F70);
      if ( v3 < 0 )
        v3 = -v3;
      if ( v4 < 0 )
        v4 = -v4;
      word_20001F6E = v1;
      word_20001F70 = v2;
      v5 = (__int16)v3 < 33;
      if ( (__int16)v3 < 33 )
        v5 = (__int16)v4 < 33;
      if ( !v5 )
        goto LABEL_42;
      v17 = word_20001FA6;
      v18 = word_20001FA2;
      v20 = sub_8030754(v2, &v17, (unsigned __int16 *)&word_20001F98, 2, 1, 1);
      v17 = word_20001FA4;
      v18 = word_20001FA0;
      v19 = sub_8030754(v2, &v17, (unsigned __int16 *)&word_20001F9C, 2, 1, 1);
      v6 = sub_8030754(v1, &v19, word_80310DC, 2, 0, 0);
      if ( v6 >= 0xC8 )
        LOBYTE(v6) = -57;
      LOBYTE(v17) = -57 - v6;
      v19 = word_20001F9E;
      v20 = word_20001F9A;
      v22 = sub_8030754(v1, &v19, (unsigned __int16 *)&word_20001FA0, 2, 1, 1);
      v19 = word_20001F9C;
      v20 = word_20001F98;
      v21 = sub_8030754(v1, &v19, (unsigned __int16 *)&word_20001FA4, 2, 1, 1);
      v7 = sub_8030754(v2, &v21, word_80310E0, 2, 0, 0);
      if ( v7 >= 0x80 )
        LOBYTE(v7) = 127;
      __disable_irq();
      byte_20001FBB = v17;
      byte_20001FBC = 127 - v7;
      byte_20001F94 |= 1u;
    }
    __enable_irq();
    if ( byte_20001E24 != 4 )
      byte_20001FB6 = 1;
LABEL_42:
    result = (int)&word_20001F10;
    LOBYTE(word_20001F14) = 0;
    return result;
  }
  __disable_irq();
  byte_20001FBB = 0;
  byte_20001FBC = 0;
  byte_20001F94 &= ~1u;
  __enable_irq();
  if ( byte_20001E24 != 4 )
    byte_20001FB6 = 1;
  result = 0;
LABEL_46:
  byte_20001F6C = result;
  return result;
}


// Function: sub_8030E08 @ 0x08030E08
__int16 *sub_8030E08()
{
  __int16 *v0; // r4
  __int16 *result; // r0

  word_20001F6E = 255;
  word_20001F70 = 255;
  byte_20001FBB = 0;
  byte_20001FBC = 0;
  byte_20001F94 &= ~1u;
  byte_20001F6C = 0;
  v0 = &word_80BF800;
  if ( sub_80310E4(&unk_80BF810, "SX3393 V0.50-000", 16) )
    v0 = &word_80310CC;
  word_20001F98 = v0[4];
  word_20001F9A = *v0;
  word_20001F9C = v0[6];
  word_20001F9E = v0[2];
  word_20001FA4 = v0[7];
  word_20001FA6 = v0[5];
  result = &word_20001FA0;
  word_20001FA0 = v0[3];
  word_20001FA2 = v0[1];
  return result;
}


// Function: sub_8030E6A @ 0x08030E6A
int __fastcall sub_8030E6A(int a1)
{
  int v2; // r0
  int v3; // r0
  int v4; // r0
  int v5; // r0
  int v6; // r0
  int v7; // r0
  int v8; // r0
  unsigned __int16 *v9; // r1
  unsigned int v10; // r3
  bool v11; // cf
  unsigned int v12; // r2
  bool v13; // cf
  int v14; // r1
  int i; // r0
  int v16; // r6
  int v17; // r7
  int v18; // r8
  int v19; // r9
  int v20; // r10
  int v21; // r0
  unsigned __int16 v23; // [sp+0h] [bp-68h] BYREF
  unsigned __int16 v24; // [sp+2h] [bp-66h]
  unsigned __int16 v25; // [sp+4h] [bp-64h]
  unsigned __int16 v26; // [sp+6h] [bp-62h]
  unsigned __int16 v27; // [sp+8h] [bp-60h]
  unsigned __int16 v28; // [sp+Ah] [bp-5Eh]
  unsigned __int16 v29; // [sp+Ch] [bp-5Ch]
  unsigned __int16 v30; // [sp+Eh] [bp-5Ah]
  _DWORD v31[4]; // [sp+10h] [bp-58h] BYREF
  _DWORD v32[18]; // [sp+20h] [bp-48h] BYREF

  v32[0] = 268372736;
  v32[1] = 268372736;
  v32[2] = 83820544;
  v32[3] = 268372736;
  v32[4] = 268372736;
  v32[5] = 83820544;
  v32[6] = 83820544;
  v32[7] = 83820544;
  if ( !a1 )
  {
    sub_8031154(128);
    sub_80314EE(128);
  }
  byte_20001FBD = 0;
  byte_20001FB4 = 1;
  sub_8031584(10);
  while ( 1 )
  {
    while ( 1 )
    {
      sub_8032DC8(1);
      v8 = (unsigned __int8)byte_20001F94 << 31;
      if ( (byte_20001F94 & 1) != 0 )
      {
        v9 = (unsigned __int16 *)(unsigned __int8)byte_20001FBD;
        v8 = (int)&byte_20001F6C;
        v10 = LOWORD(v32[2 * (unsigned __int8)byte_20001FBD]);
        v11 = (unsigned __int16)word_20001F6E >= v10;
        if ( (unsigned __int16)word_20001F6E >= v10 )
        {
          v9 = (unsigned __int16 *)&v32[2 * (unsigned __int8)byte_20001FBD];
          v11 = v9[1] >= (unsigned int)(unsigned __int16)word_20001F6E;
        }
        if ( v11 )
        {
          v8 = (unsigned __int16)word_20001F70;
          v12 = v9[2];
          v13 = (unsigned __int16)word_20001F70 >= v12;
          if ( (unsigned __int16)word_20001F70 >= v12 )
            v13 = v9[3] >= (unsigned int)(unsigned __int16)word_20001F70;
          if ( v13 )
          {
            if ( !a1 )
              goto LABEL_19;
            break;
          }
        }
      }
      if ( !a1 )
        goto LABEL_7;
      if ( !byte_200017B4 )
        break;
      v2 = sub_80315E4(1);
      v3 = sub_8031B00(v2);
      v4 = sub_80323AC(v3);
      v5 = sub_8031DD8(v4);
      v6 = sub_8032526(v5);
      v7 = sub_803264A(v6);
      v8 = sub_8031182(v7);
LABEL_7:
      sub_8032960(v8);
    }
    if ( !byte_200017B4 )
      goto LABEL_24;
LABEL_19:
    v14 = (unsigned __int8)byte_20001FBD;
    *(&v23 + 2 * (unsigned __int8)byte_20001FBD) = word_20001F6E;
    *(&v23 + 2 * v14 + 1) = word_20001F70;
    byte_20001FBD = v14 + 1;
    if ( (unsigned __int8)(v14 + 1) == 4 )
      break;
    byte_20001FB4 = 1;
    sub_8031584(10);
    for ( i = (unsigned __int8)byte_20001F94 << 31; (byte_20001F94 & 1) != 0; i = (unsigned __int8)byte_20001F94 << 31 )
    {
      sub_8032960(i);
      sub_8032DC8(1);
    }
  }
  if ( !a1 )
    goto LABEL_25;
LABEL_24:
  if ( !byte_200017B4 )
    goto LABEL_26;
LABEL_25:
  word_20001F98 = v27;
  word_20001F9A = v23;
  word_20001F9C = v29;
  v16 = v25;
  word_20001F9E = v25;
  v17 = v30;
  word_20001FA4 = v30;
  v18 = v28;
  word_20001FA6 = v28;
  v19 = v26;
  word_20001FA0 = v26;
  v20 = v24;
  word_20001FA2 = v24;
  qmemcpy(v31, "SX3393 V0.50-000", sizeof(v31));
  sub_8032E48();
  sub_8032E74(&word_80BF800);
  sub_8032FE4(&word_80BF800, v23);
  sub_8032FE4(&word_80BF802, v20);
  sub_8032FE4(&word_80BF804, v16);
  sub_8032FE4(&word_80BF806, v19);
  sub_8032FE4(&word_80BF808, v27);
  sub_8032FE4(&word_80BF80A, v18);
  sub_8032FE4(&word_80BF80C, v29);
  sub_8032FE4(&word_80BF80E, v17);
  sub_8032EE8(&unk_80BF810, v31[0]);
  sub_8032EE8(&unk_80BF814, v31[1]);
  sub_8032EE8(&unk_80BF818, v31[2]);
  v21 = sub_8032EE8(&unk_80BF81C, v31[3]);
  sub_8032E5E(v21);
LABEL_26:
  byte_20001E24 = 0;
  byte_200017B4 = 0;
  byte_20001FB4 = 1;
  return sub_8031584(10);
}


// Function: sub_80310E4 @ 0x080310E4
unsigned int __fastcall sub_80310E4(unsigned __int8 *a1, unsigned __int8 *a2, unsigned int a3)
{
  unsigned int v3; // r12
  unsigned int result; // r0
  bool v6; // cf
  bool v7; // zf
  int v8; // r0
  int v9; // t1
  unsigned int v10; // t1
  bool v11; // zf
  unsigned int v12; // t1
  unsigned int v13; // t1
  unsigned int v14; // r2
  unsigned int v15; // r0
  unsigned int v16; // r12
  bool v17; // cc
  bool v18; // zf
  int v19; // r0
  int v20; // t1
  int v21; // t1

  result = 0;
  while ( ((unsigned __int8)a1 & 3) != 0 )
  {
    v6 = a3-- != 0;
    v7 = a3 == 0;
    if ( v6 )
    {
      v9 = *a1++;
      v8 = v9;
      v10 = *a2++;
      v3 = v10;
      result = v8 - v10;
      v7 = result == 0;
    }
    if ( !v7 )
      return result;
  }
  do
  {
    v6 = a3 >= 4;
    a3 -= 4;
    v11 = a3 == 0;
    if ( v6 )
    {
      v12 = *(_DWORD *)a1;
      a1 += 4;
      result = v12;
      v13 = *(_DWORD *)a2;
      a2 += 4;
      v3 = v13;
      v11 = result == v13;
    }
  }
  while ( v11 );
  v6 = __CFADD__(a3, 4);
  v14 = a3 + 4;
  if ( v6 )
  {
    do
    {
      v6 = v14-- != 0;
      v18 = v14 == 0;
      if ( v6 )
      {
        v20 = *a1++;
        v19 = v20;
        v21 = *a2++;
        result = v19 - v21;
        v18 = result == 0;
      }
    }
    while ( v18 );
    if ( v14 == -1 )
      return 0;
  }
  else
  {
    v15 = bswap32(result);
    v16 = bswap32(v3);
    v6 = v15 >= v16;
    result = v15 - v16;
    v17 = result != 0 && v6;
    if ( !v6 )
      result = -1;
    if ( v17 )
      return 1;
  }
  return result;
}


// Function: sub_8031148 @ 0x08031148
char *sub_8031148()
{
  char *result; // r0

  byte_20001FB8 = 0;
  result = &byte_20001FB9;
  byte_20001FB9 = 0;
  return result;
}


// Function: sub_8031154 @ 0x08031154
int __fastcall sub_8031154(int a1, int a2, int a3, int a4)
{
  char v4; // r4

  v4 = a1;
  if ( a1 != (unsigned __int8)byte_20001FB8 )
  {
    sub_8001B60(a1);
    byte_20001FB8 = v4;
  }
  return a4;
}


// Function: sub_803116A @ 0x0803116A
int __fastcall sub_803116A(int a1, int a2, int a3, int a4)
{
  char v4; // r4

  v4 = a1;
  if ( a1 != (unsigned __int8)byte_20001FB9 )
  {
    sub_8002352((int)&TIM4_CR1, 2 * a1);
    byte_20001FB9 = v4;
  }
  return a4;
}


// Function: sub_8031182 @ 0x08031182
int __fastcall sub_8031182(int a1, int a2, int a3, int a4)
{
  if ( byte_200017B9 != byte_20001FB8 )
  {
    sub_8001B60((unsigned __int8)byte_200017B9);
    byte_20001FB8 = byte_200017B9;
  }
  if ( byte_200017B8 != byte_20001FB9 )
  {
    sub_8002352((int)&TIM4_CR1, 2 * (unsigned __int8)byte_200017B8);
    byte_20001FB9 = byte_200017B8;
  }
  return a4;
}


// Function: sub_80311C4 @ 0x080311C4
int sub_80311C4()
{
  int v0; // r0
  unsigned __int16 i; // r1
  int v2; // r0
  unsigned __int16 j; // r1
  unsigned __int16 v5; // [sp+0h] [bp-20h] BYREF
  char v6; // [sp+2h] [bp-1Eh]
  char v7; // [sp+3h] [bp-1Dh]
  unsigned __int16 v8; // [sp+4h] [bp-1Ch]
  __int16 v9; // [sp+8h] [bp-18h]

  sub_803310C(byte_20000008, 3200);
  byte_20001FAE = -1;
  sub_8001E54((int)&GPIOD_CRL, 32);
  v0 = 20;
  do
  {
    for ( i = 0; ; i = v8 + 1 )
    {
      v8 = i;
      if ( i >= 0x7D0u )
        break;
    }
    --v0;
  }
  while ( v0 );
  word_20001FAA = 0;
  do
  {
    sub_8001E1E((int)&v5);
    v5 = -256;
    ((void (__fastcall *)(int *, unsigned __int16 *))loc_8001D58)(&GPIOD_CRL, &v5);
    sub_8001E54((int)&GPIOD_CRL, 8);
    sub_8001E58((int)&GPIOD_CRL, 16);
    sub_8001E58((int)&GPIOD_CRL, 128);
    sub_8001E54((int)&GPIOD_CRL, 128);
    v9 = sub_8001E3E((int)&GPIOD_CRL);
    sub_8001E58((int)&GPIOD_CRL, 8);
    v7 = 16;
    v6 = 3;
    ((void (__fastcall *)(int *, unsigned __int16 *))loc_8001D58)(&GPIOD_CRL, &v5);
  }
  while ( v9 < 0 && (unsigned __int16)word_20001FAA < 0xFAu );
  sub_8001E54((int)&GPIOD_CRL, 8);
  LOBYTE(v5) = dword_4001140C;
  byte_2000104A = 56;
  dword_40011414 = 64;
  HIBYTE(v5) = 47;
  dword_4001140C = v5;
  dword_40011410 = 64;
  sub_8001E58((int)&GPIOD_CRL, 8);
  v2 = 20;
  do
  {
    for ( j = 0; ; j = v8 + 1 )
    {
      v8 = j;
      if ( j >= 0x7D0u )
        break;
    }
    --v2;
  }
  while ( v2 );
  sub_80313FC();
  LOBYTE(v5) = dword_4001140C;
  dword_40011414 = 64;
  HIBYTE(v5) = -56;
  dword_4001140C = v5;
  dword_40011410 = 64;
  return sub_8001E58((int)&GPIOD_CRL, 8);
}


// Function: sub_80313FC @ 0x080313FC
__int64 __fastcall sub_80313FC(int a1, int a2, int a3, int a4)
{
  int v4; // r1
  char *v5; // r2
  char *v6; // r3
  int v7; // r4
  char *v8; // r3
  char v9; // t1
  char v10; // t1
  char v11; // t1
  char v12; // t1
  char v13; // t1
  __int64 v15; // [sp+0h] [bp-10h]

  WORD1(v15) = HIWORD(a3);
  HIWORD(v15) = HIWORD(a4);
  LOBYTE(v15) = -72;
  dword_40011410 = 8;
  v4 = 0;
  v5 = byte_20000008;
  do
  {
    dword_40011414 = 64;
    WORD2(v15) = (unsigned __int8)dword_4001140C;
    dword_4001140C = (unsigned __int8)dword_4001140C;
    dword_40011410 = 16;
    v6 = v5;
    v7 = 40;
    do
    {
      dword_40011414 = 64;
      v9 = *v6;
      v8 = v6 + 1;
      BYTE1(v15) = v9;
      dword_4001140C = (unsigned __int16)v15;
      dword_40011410 = 64;
      dword_40011414 = 64;
      v10 = *v8++;
      BYTE1(v15) = v10;
      dword_4001140C = (unsigned __int16)v15;
      dword_40011410 = 64;
      dword_40011414 = 64;
      v11 = *v8++;
      BYTE1(v15) = v11;
      dword_4001140C = (unsigned __int16)v15;
      dword_40011410 = 64;
      dword_40011414 = 64;
      v12 = *v8++;
      BYTE1(v15) = v12;
      dword_4001140C = (unsigned __int16)v15;
      dword_40011410 = 64;
      dword_40011414 = 64;
      v13 = *v8;
      v6 = v8 + 1;
      BYTE1(v15) = v13;
      dword_4001140C = (unsigned __int16)v15;
      dword_40011410 = 64;
      --v7;
    }
    while ( v7 );
    ++v4;
    v5 += 200;
  }
  while ( v4 < 16 );
  dword_40011414 = 8;
  return v15;
}


// Function: sub_80314EE @ 0x080314EE
__int64 __fastcall sub_80314EE(unsigned int a1)
{
  unsigned __int8 v1; // r0
  unsigned __int8 v2; // r2
  __int64 v4; // [sp+0h] [bp-10h]

  v1 = sub_8030754(a1, word_8031574, word_803157C, 3, 1, 1);
  if ( v1 != (unsigned __int8)byte_20001FAE )
  {
    if ( v1 < 0x2Fu )
      v2 = v1;
    else
      v2 = v1 + 18;
    LOBYTE(v4) = dword_4001140C;
    BYTE1(v4) = v2;
    dword_4001140C = (unsigned __int16)v4;
    dword_40011410 = 64;
    dword_40011414 = 8;
    byte_20001FAE = v1;
  }
  return v4;
}


// Function: sub_8031584 @ 0x08031584
int sub_8031584()
{
  int v0; // r4
  int v1; // r5
  int v2; // r6
  int v3; // r0
  int v4; // r0

  v0 = 0;
  v1 = sub_8033318();
  if ( v1 >= 0 )
  {
    v2 = (int)*(&off_8066F70 + v1);
    sub_80333F0();
    v3 = *(unsigned __int8 *)(v2 + 6);
    if ( v3 == 16 )
    {
      v0 = -41;
    }
    else if ( (v3 & 0x44) == 0x44 )
    {
      if ( (v3 & 0x80) != 0 )
        sub_803350C((unsigned __int8)v1);
      sub_8033356(v2, (unsigned __int8)v1);
    }
    else
    {
      v4 = *(unsigned __int8 *)(v2 + 10);
      if ( v4 == 255 )
        v0 = -43;
      else
        *(_BYTE *)(v2 + 10) = v4 + 1;
    }
    return sub_803340E(v0);
  }
  return v1;
}


// Function: sub_80315E4 @ 0x080315E4
int sub_80315E4()
{
  int v0; // r0

  if ( HIBYTE(word_20001F12) >= 2u )
  {
    v0 = sub_80316FC();
    sub_80317C8(v0);
    HIBYTE(word_20001F12) = 0;
  }
  if ( (unsigned __int8)word_20001F16 >= 0xCu )
  {
    sub_803173C(0, 3);
    LOBYTE(word_20001F16) = 0;
  }
  if ( HIBYTE(word_20001F16) >= 0x18u )
  {
    sub_8031622();
    HIBYTE(word_20001F16) = 0;
  }
  return sub_8031650();
}


// Function: sub_8031622 @ 0x08031622
int __fastcall sub_8031622(int a1, int a2, int a3, int a4)
{
  int v4; // r5
  int v5; // r6
  int v6; // r0

  v4 = byte_20001E32 & 0xE0;
  LOBYTE(v5) = 5;
  while ( 1 )
  {
    v6 = ~(unsigned __int8)sub_8001E3E((int)&GPIOB_CRL) & 0xE0;
    if ( v6 == v4 )
      break;
    v5 = (unsigned __int8)(v5 - 1);
    if ( !v5 )
    {
      byte_20001E32 = v6;
      return a4;
    }
  }
  return a4;
}


// Function: sub_8031650 @ 0x08031650
__int64 __fastcall sub_8031650(int a1, int a2, int a3, int a4)
{
  int v4; // r5
  __int16 v5; // r0
  int v6; // r5
  int v7; // r0
  __int64 v9; // [sp+0h] [bp-18h]

  WORD1(v9) = HIWORD(a3);
  HIWORD(v9) = HIWORD(a4);
  BYTE5(v9) = byte_20001E35 & 1;
  BYTE4(v9) = byte_20001E35 & 0x30;
  LOBYTE(v4) = 5;
  while ( 1 )
  {
    v5 = sub_8001E3E((int)&GPIOA_CRL);
    BYTE1(v9) = HIBYTE(v5) & 1;
    LOBYTE(v9) = ~(_BYTE)v5 & 0x30;
    if ( (unsigned __int16)v9 == WORD2(v9) )
      break;
    v4 = (unsigned __int8)(v4 - 1);
    if ( !v4 )
    {
      byte_20001E35 = HIBYTE(v5) & 1 | byte_20001E35 & 0xCE | v9;
      break;
    }
  }
  BYTE4(v9) = byte_20001E35 & 4;
  LOBYTE(v6) = 5;
  while ( 1 )
  {
    v7 = sub_8001E3E((int)&GPIOD_CRL) & 4;
    LOBYTE(v9) = v7;
    if ( v7 == BYTE4(v9) )
      break;
    v6 = (unsigned __int8)(v6 - 1);
    if ( !v6 )
    {
      byte_20001E35 = byte_20001E35 & 0xFB | v7;
      return v9;
    }
  }
  return v9;
}


// Function: sub_80316FC @ 0x080316FC
char *sub_80316FC()
{
  char *result; // r0
  unsigned __int8 *v1; // r1
  int v2; // r2
  int v3; // r3
  int v4; // r4
  unsigned int v5; // r5
  unsigned __int8 v6; // r3

  result = &byte_20001E09;
  v1 = (unsigned __int8 *)&unk_20001E29;
  v2 = 2;
  do
  {
    v3 = (unsigned __int8)*result;
    v4 = v1[23];
    v5 = (unsigned __int8)(v3 - v4);
    if ( (_BYTE)v3 != (_BYTE)v4 )
    {
      if ( v3 < v4 )
      {
        v5 = (unsigned __int8)(v4 - v3);
        v6 = v3 + 1;
      }
      else
      {
        v6 = v3 - 1;
      }
      if ( v5 >= 2 )
        v1[23] = v6;
    }
    ++v1;
    ++result;
    --v2;
  }
  while ( v2 );
  return result;
}


// Function: sub_8031730 @ 0x08031730
int *sub_8031730()
{
  int *result; // r0

  result = &dword_20001E10;
  dword_20001E10 = 0;
  return result;
}


// Function: sub_8031738 @ 0x08031738
int sub_8031738()
{
  return sub_803173C(0, 3);
}


// Function: sub_803173C @ 0x0803173C
int __fastcall sub_803173C(int result, int a2)
{
  char *v2; // r2
  char *v3; // r3
  char *v4; // r4
  unsigned int v5; // r6
  int v6; // r7
  int v7; // r12
  _BYTE *v8; // r6
  bool v9; // zf

  v2 = &byte_20001E04[result];
  v3 = &byte_20001E04[result + 12];
  v4 = (char *)&unk_8031AD0 + 12 * result;
  do
  {
    v5 = (unsigned __int8)*v2;
    v6 = 0;
    if ( v5 < 0xE6 )
    {
      if ( v5 < 0xB9 )
      {
        if ( v5 < 0x74 )
        {
          if ( v5 < 0x35 )
          {
            v6 = 4;
            v7 = 25;
          }
          else
          {
            v6 = 3;
            v7 = 72;
          }
        }
        else
        {
          v6 = 2;
          v7 = 141;
        }
      }
      else
      {
        v6 = 1;
        v7 = 204;
      }
      if ( v7 < (int)v5 )
        v6 = 255;
    }
    v8 = (_BYTE *)(unsigned __int8)*v3;
    *v3 = v6;
    if ( (_BYTE *)v6 == v8 )
    {
      v9 = v6 == 255;
      if ( v6 != 255 )
      {
        v8 = *(_BYTE **)v4;
        v9 = *(_DWORD *)v4 == 0;
      }
      if ( !v9 )
        **(_BYTE **)v4 = *v8 & v4[4] | v4[v6 + 5];
    }
    result = (unsigned __int8)(result + 1);
    v4 += 12;
    ++v3;
    ++v2;
  }
  while ( a2 >= result );
  return result;
}


// Function: sub_80317C0 @ 0x080317C0
char *sub_80317C0()
{
  char *result; // r0

  result = byte_20001E04;
  word_20001E0C = 0;
  return result;
}


// Function: sub_80317C8 @ 0x080317C8
int sub_80317C8()
{
  int v0; // r2
  int v1; // r3
  int v2; // r2
  bool v3; // cc
  bool v4; // cc
  bool v5; // cc
  bool v6; // cc
  int v7; // r3
  unsigned int v8; // r2
  int result; // r0

  if ( (unsigned __int8)byte_20001E08 < 0x4Eu )
  {
    if ( (unsigned __int8)byte_20001E08 >= 0x1Fu )
    {
      if ( (unsigned int)(unsigned __int8)byte_20001E08 - 39 >= 0x27 )
        v0 = 255;
      else
        v0 = 64;
    }
    else
    {
      v0 = 128;
    }
  }
  else
  {
    v0 = 0;
  }
  v1 = (unsigned __int8)word_20001E0C;
  LOBYTE(word_20001E0C) = v0;
  if ( v0 == v1 && v0 != 255 )
    byte_20001E36 = v0 | byte_20001E36 & 0x3F;
  if ( (unsigned int)(unsigned __int8)byte_20001E08 - 79 < 0x97 )
  {
    v3 = (unsigned __int8)byte_20001E08 < (int)(unsigned __int8)byte_20001B62;
    if ( (unsigned __int8)byte_20001E08 >= (int)(unsigned __int8)byte_20001B62 )
      v3 = (unsigned __int8)byte_20001B63 < (int)(unsigned __int8)byte_20001E08;
    if ( v3 )
    {
      v4 = (unsigned __int8)byte_20001E08 < (int)(unsigned __int8)byte_20001B64;
      if ( (unsigned __int8)byte_20001E08 >= (int)(unsigned __int8)byte_20001B64 )
        v4 = (unsigned __int8)byte_20001B65 < (int)(unsigned __int8)byte_20001E08;
      if ( v4 )
      {
        v5 = (unsigned __int8)byte_20001E08 < (int)(unsigned __int8)byte_20001B66;
        if ( (unsigned __int8)byte_20001E08 >= (int)(unsigned __int8)byte_20001B66 )
          v5 = (unsigned __int8)byte_20001B67 < (int)(unsigned __int8)byte_20001E08;
        if ( v5 )
        {
          v6 = (unsigned __int8)byte_20001E08 < (int)(unsigned __int8)byte_20001B68;
          if ( (unsigned __int8)byte_20001E08 >= (int)(unsigned __int8)byte_20001B68 )
            v6 = (unsigned __int8)byte_20001B69 < (int)(unsigned __int8)byte_20001E08;
          if ( v6 )
            v2 = 255;
          else
            v2 = 4;
        }
        else
        {
          v2 = 8;
        }
      }
      else
      {
        v2 = 16;
      }
    }
    else
    {
      v2 = 32;
    }
  }
  else
  {
    v2 = 0;
  }
  v7 = HIBYTE(word_20001E0C);
  HIBYTE(word_20001E0C) = v2;
  if ( v2 == v7 && v2 != 255 )
    byte_20001E36 = byte_20001E36 & 0xC3 | v2;
  v8 = (unsigned __int8)(byte_20001E08 - byte_20001E37);
  if ( (unsigned __int8)byte_20001E08 < (int)(unsigned __int8)byte_20001E37 )
  {
    v8 = (unsigned __int8)(byte_20001E37 - byte_20001E08);
    LOBYTE(result) = byte_20001E08 + 1;
  }
  else
  {
    LOBYTE(result) = byte_20001E08 - 1;
  }
  result = (unsigned __int8)result;
  if ( v8 >= 2 )
    byte_20001E37 = result;
  return result;
}


// Function: sub_8031886 @ 0x08031886
__int16 *sub_8031886()
{
  char v1; // [sp+0h] [bp-60h] BYREF
  char v2; // [sp+1h] [bp-5Fh]
  char v3; // [sp+2h] [bp-5Eh]
  char v4; // [sp+3h] [bp-5Dh]
  _WORD v5[6]; // [sp+4h] [bp-5Ch] BYREF
  int v6; // [sp+10h] [bp-50h] BYREF
  char v7; // [sp+14h] [bp-4Ch]
  char v8; // [sp+15h] [bp-4Bh]
  int v9; // [sp+18h] [bp-48h]
  int v10; // [sp+1Ch] [bp-44h]
  char v11; // [sp+20h] [bp-40h]
  _DWORD v12[15]; // [sp+24h] [bp-3Ch] BYREF

  sub_8001C32(0);
  sub_8001CCA(1, 1);
  sub_8001CDC(512, 1);
  sub_8001CEE(8, 1);
  sub_8033670(&unk_40020008);
  v12[0] = &unk_4001244C;
  v12[1] = &word_20001E14;
  v12[2] = 0;
  v12[3] = 7;
  v12[4] = 0;
  v12[5] = 128;
  v12[6] = 256;
  v12[7] = 1024;
  v12[8] = 32;
  v12[9] = 0x2000;
  v12[10] = 0;
  sub_8033740(&unk_40020008, v12);
  sub_8033776(&unk_40020008, 1);
  v6 = 0;
  v7 = 1;
  v8 = 0;
  v9 = 917504;
  v10 = 0;
  v11 = 7;
  sub_80337C8(&ADC1_SR, &v6);
  sub_803389C(&ADC1_SR, 0, 1, 6);
  sub_803389C(&ADC1_SR, 1, 2, 6);
  sub_803389C(&ADC1_SR, 2, 3, 6);
  sub_803389C(&ADC1_SR, 3, 4, 6);
  sub_803389C(&ADC1_SR, 7, 5, 6);
  sub_803389C(&ADC1_SR, 8, 6, 6);
  sub_803389C(&ADC1_SR, 9, 7, 6);
  sub_803387A(&ADC1_SR, 7);
  sub_803388A(&ADC1_SR, 1);
  sub_8033808(&ADC1_SR, 1);
  v1 = 18;
  v2 = 1;
  v3 = 1;
  v4 = 1;
  sub_8033924(&v1);
  sub_803382E(&ADC1_SR, 544, 1);
  sub_803060C((int)byte_20001E04, 7, 1u);
  sub_8033840(&ADC1_SR);
  while ( sub_803384A(&ADC1_SR) )
    ;
  sub_8033852(&ADC1_SR);
  while ( sub_803385C(&ADC1_SR) )
    ;
  sub_803381A(&ADC1_SR, 1);
  byte_20001E0E = 0;
  sub_8033868(&ADC1_SR, 1);
  sub_8001E90(TIM5_CR1);
  sub_80022AE((int)v5);
  v5[2] = 153;
  v5[0] = 31;
  sub_800203C(TIM5_CR1, (int)v5);
  v1 = 50;
  v2 = 1;
  v3 = 1;
  v4 = 1;
  sub_8033924(&v1);
  sub_80022D4((int)TIM5_CR1, 1, 1);
  return sub_80022C0((__int16 *)TIM5_CR1, 1);
}


// Function: App_ADC1_IRQHandler @ 0x08031A44
char *App_ADC1_IRQHandler()
{
  char *result; // r0

  result = byte_20001E04;
  byte_20001E04[0] = (unsigned __int16)word_20001E14 >> 4;
  byte_20001E05 = (unsigned __int16)word_20001E16 >> 4;
  byte_20001E06 = (unsigned __int16)word_20001E18 >> 4;
  byte_20001E07 = (unsigned __int16)word_20001E1A >> 4;
  byte_20001E08 = (unsigned __int16)word_20001E1C >> 4;
  byte_20001E09 = (unsigned __int16)word_20001E1E >> 4;
  byte_20001E0A = (unsigned __int16)word_20001E20 >> 4;
  byte_20001E0E = 1;
  return result;
}


// Function: App_TIM5_IRQHandler @ 0x08031A76
int App_TIM5_IRQHandler()
{
  int v1; // [sp+0h] [bp-8h]

  sub_80023A8((int)TIM5_CR1, 1);
  if ( !byte_20001E0E )
    return v1;
  byte_20001E0E = 0;
  return sub_8033868(&ADC1_SR, 1);
}


// Function: sub_8031B00 @ 0x08031B00
int __fastcall sub_8031B00(int a1, int a2, int a3, int a4)
{
  char v4; // r0
  char v5; // r0

  sub_8001A9C(byte_200017B5);
  sub_8001E5C((int)&GPIOE_CRL, 1, (unsigned __int8)byte_200017B6 >> 7);
  sub_8001E5C((int)&GPIOE_CRL, 2, ((unsigned __int8)byte_200017B6 >> 6) & 1);
  sub_8001E5C((int)&GPIOE_CRL, 128, ((unsigned __int8)byte_200017B6 >> 5) & 1);
  sub_8001E5C((int)&GPIOE_CRL, 256, ((unsigned __int8)byte_200017B6 >> 4) & 1);
  sub_8001E5C((int)&GPIOE_CRL, 512, ((unsigned __int8)byte_200017B6 >> 3) & 1);
  sub_8001E5C((int)&GPIOE_CRL, 1024, ((unsigned __int8)byte_200017B6 >> 2) & 1);
  sub_8001E5C((int)&GPIOE_CRL, 0x8000, ((unsigned __int8)byte_200017B6 >> 1) & 1);
  v4 = byte_20001B6A;
  if ( (unsigned __int8)byte_20001B6A >= 3u )
  {
    if ( (unsigned __int8)byte_20001B6A >= 0xFDu )
      v4 = -4;
  }
  else
  {
    v4 = 3;
  }
  byte_20001FA8 = v4;
  v5 = byte_20001B6B;
  if ( (unsigned __int8)byte_20001B6B >= 3u )
  {
    if ( (unsigned __int8)byte_20001B6B >= 0xFDu )
      v5 = -4;
  }
  else
  {
    v5 = 3;
  }
  byte_20001FA9 = v5;
  return sub_8032278(a4);
}


// Function: sub_8031BA6 @ 0x08031BA6
__int64 sub_8031BA6()
{
  __int64 v0; // r0
  int v1; // r2
  int v2; // r3
  int v3; // r0
  char v4; // r0
  char v5; // r0
  int v7; // [sp+0h] [bp-18h] BYREF
  int v8; // [sp+4h] [bp-14h] BYREF
  char *v9; // [sp+8h] [bp-10h] BYREF
  char v10; // [sp+Ch] [bp-Ch]
  char v11; // [sp+Dh] [bp-Bh]
  char v12; // [sp+Eh] [bp-Ah]

  sub_803310C(byte_20000008, 3200);
  if ( byte_20001E24 == 4 )
  {
    LOBYTE(v9) = 25;
    sub_8004BA0(3, "Touch Screen Calibration", 24, &v9, 0x3Cu, 0);
    switch ( byte_20001FBD )
    {
      case 1:
        LODWORD(v0) = sub_802FBE8(0xBBu, 0xAu, 3, 3, 0);
        return sub_80313FC(v0, SHIDWORD(v0), v1, v2);
      case 0:
        goto LABEL_10;
      case 3:
        LODWORD(v0) = sub_802FBE8(0xBBu, 0x73u, 3, 3, 0);
        return sub_80313FC(v0, SHIDWORD(v0), v1, v2);
    }
    if ( (unsigned __int8)byte_20001FBD >= 3u )
    {
LABEL_10:
      LODWORD(v0) = sub_802FBE8(0xAu, 0xAu, 3, 3, 0);
      return sub_80313FC(v0, SHIDWORD(v0), v1, v2);
    }
    LODWORD(v0) = sub_802FBE8(0xAu, 0x73u, 3, 3, 0);
  }
  else if ( (unsigned __int8)byte_20001E24 < 5u )
  {
    LODWORD(v0) = (unsigned __int8)byte_2000104B;
    if ( byte_2000104B == 2 )
    {
      v3 = ((int (*)(void))loc_80397F8)();
      ((void (__fastcall *)(int))loc_8039818)(v3);
      v7 = 213935876;
      v12 = 0;
      v11 = 0;
      LOBYTE(v8) = 7;
      sub_802FD28((int)&byte_2000104D, 33);
      v10 = v4;
      v9 = &byte_2000104D;
      sub_803A5D4(&v7, &v8, 0);
      v7 = 213939204;
      v12 = 0;
      v11 = 0;
      LOBYTE(v8) = 7;
      sub_802FD28((int)&byte_2000106E, 33);
      v10 = v5;
      v9 = &byte_2000106E;
      LODWORD(v0) = sub_803A5D4(&v7, &v8, 0);
    }
    else if ( byte_2000104B == 1 )
    {
      v0 = sub_804054E();
    }
  }
  else
  {
    LODWORD(v0) = sub_8031CEE((unsigned __int8)byte_20001FBA);
  }
  return sub_80313FC(v0, SHIDWORD(v0), v1, v2);
}


// Function: sub_8031CEE @ 0x08031CEE
void __fastcall sub_8031CEE(int a1)
{
  unsigned int v2; // r0
  unsigned int j; // r5
  int v4; // r4
  unsigned __int8 *v5; // r6
  char v6; // r0
  char *v7; // r4
  unsigned __int8 *v8; // r5
  unsigned __int8 v9; // r0
  unsigned __int8 *v10; // r4
  unsigned __int8 v11; // r0
  unsigned __int8 i; // [sp+8h] [bp-18h] BYREF

  if ( (unsigned int)(a1 - 33) < 9 )
  {
    v2 = a1 - 32;
    switch ( a1 )
    {
      case '!':
        for ( i = 0; i < 0xC8u; i += 2 )
          sub_802F0FA(i, 0, 128);
        break;
      case ' ':
        goto LABEL_14;
      case '#':
        sub_802FBE8(0, 0, 200, 128, 0);
        break;
      default:
        if ( v2 >= 3 )
        {
LABEL_14:
          sub_8004596((int)&unk_8051E34, 0, 0, 0);
          sub_803005E(0x23u, 0x5Au, 130, 12);
          break;
        }
        for ( j = 0; j < 0x80; j += 2 )
          sub_802EEAC(0, j, 200);
        break;
    }
  }
  i = 20;
  v4 = 12 * a1;
  v5 = *(unsigned __int8 **)((char *)&unk_8031ED0 + v4);
  v6 = (unsigned __int8)sub_803071C(v5);
  sub_8004BA0(3, (char *)v5, v6, &i, 0x1Eu, 0);
  v7 = (char *)&unk_8031ED0 + v4;
  v8 = (unsigned __int8 *)*((_DWORD *)v7 + 1);
  v9 = (unsigned __int8)sub_803071C(v8);
  sub_802FCD8(3, (char *)v8, v9, 0x3Cu, 0, 0);
  v10 = (unsigned __int8 *)*((_DWORD *)v7 + 2);
  v11 = (unsigned __int8)sub_803071C(v10);
  sub_802FCD8(3, (char *)v10, v11, 0x5Au, 0, 0);
}


// Function: sub_8031DD8 @ 0x08031DD8
int sub_8031DD8()
{
  bool v0; // zf
  int result; // r0
  bool v2; // zf
  char *v3; // r0
  bool v4; // zf
  int v5; // [sp+0h] [bp-30h] BYREF

  v0 = byte_20001B61 == byte_200017A9;
  if ( byte_20001B61 == byte_200017A9 )
    v0 = byte_20001FB0 == 0;
  if ( !v0 )
  {
    __disable_irq();
    byte_20001FB0 = 0;
    sub_8030688(dword_200013FC, (int *)&byte_200017B4, 0x3B8u);
    __enable_irq();
  }
  sub_80409A8(10, &v5);
  result = v5;
  v2 = v5 == 16;
  if ( v5 != 16 )
    v2 = v5 == 4;
  if ( v2 )
  {
    if ( byte_200017BA == byte_2000104A )
    {
      v4 = byte_200017A9 == byte_200013F1;
      if ( byte_200017A9 == byte_200013F1 )
        v4 = byte_20001FB1 == 0;
      if ( v4 )
      {
        result = (unsigned __int8)byte_20001FB3;
        if ( byte_20001FB3 )
        {
          byte_20001FB4 = 1;
          sub_8031584();
          result = 0;
          byte_20001FB3 = 0;
        }
        return result;
      }
      sub_8030688(&dword_20001044, dword_200013FC, 0x3B8u);
      byte_20001FB1 = 0;
      v3 = &byte_20001FB4;
    }
    else
    {
      byte_2000104A = byte_200017BA;
      v3 = &byte_20001FB7;
    }
    *v3 = 1;
    return sub_8031584();
  }
  return result;
}


// Function: sub_803217C @ 0x0803217C
__int16 *sub_803217C()
{
  __int16 *result; // r0
  char v1; // [sp+0h] [bp-20h] BYREF
  char v2; // [sp+1h] [bp-1Fh]
  char v3; // [sp+2h] [bp-1Eh]
  char v4; // [sp+3h] [bp-1Dh]
  int v5; // [sp+4h] [bp-1Ch] BYREF
  char v6; // [sp+8h] [bp-18h]
  char v7; // [sp+9h] [bp-17h]
  char v8; // [sp+Ah] [bp-16h]
  _WORD v9[10]; // [sp+Ch] [bp-14h] BYREF

  word_20001F22 = 0;
  word_20001F24 = 0;
  byte_20001F1D = 0;
  LOBYTE(word_20001F12) = 0;
  byte_20001F1E = 0;
  byte_20001F1F = 0;
  byte_20001F20 = 1;
  byte_20001F1C = 1;
  __disable_irq();
  sub_8001E66(3, 0);
  v5 = 1;
  v6 = 0;
  v7 = 16;
  v8 = 1;
  sub_8040AA8(&v5);
  v1 = 6;
  v2 = 1;
  v3 = 1;
  v4 = 0;
  sub_8033924(&v1);
  sub_8001E66(3, 1);
  v5 = 2;
  v6 = 0;
  v7 = 16;
  v8 = 1;
  sub_8040AA8(&v5);
  v1 = 7;
  v2 = 1;
  v3 = 1;
  v4 = 0;
  sub_8033924(&v1);
  sub_8001CEE(16, 1);
  sub_8001E90(TIM6_CR1);
  sub_80022AE((int)v9);
  v9[2] = 122;
  v9[0] = 31;
  sub_800203C(TIM6_CR1, (int)v9);
  v1 = 54;
  v2 = 1;
  v3 = 1;
  v4 = 1;
  sub_8033924(&v1);
  sub_80022D4((int)TIM6_CR1, 1, 1);
  result = sub_80022C0((__int16 *)TIM6_CR1, 1);
  __enable_irq();
  return result;
}


// Function: sub_8032278 @ 0x08032278
int sub_8032278()
{
  int result; // r0

  if ( byte_200017B7 < 0 )
  {
    NVIC_ICER0 = 128;
    result = 1;
  }
  else
  {
    NVIC_ISER0 = 128;
    result = 0;
  }
  byte_20001F1C = result;
  return result;
}


// Function: sub_80322A0 @ 0x080322A0
int sub_80322A0()
{
  __int64 v0; // r2
  char v1; // r1
  bool v2; // zf
  __int16 v3; // r3
  int v5; // [sp+0h] [bp-8h]

  LODWORD(v0) = sub_8001E3E((int)&GPIOD_CRL) & 3;
  BYTE1(v5) = byte_20001E3B;
  LOBYTE(v5) = byte_20001E3C;
  if ( (_DWORD)v0 != 3 )
  {
    HIDWORD(v0) = (unsigned __int8)byte_20001F1F;
    if ( byte_20001F1F == 1 )
    {
      if ( (_DWORD)v0 == 2 )
      {
        v3 = v5 + 1;
LABEL_15:
        LOWORD(v5) = v3;
      }
    }
    else if ( v0 == 0x200000001LL )
    {
      v3 = v5 - 1;
      goto LABEL_15;
    }
    byte_20001E3B = BYTE1(v5);
    byte_20001E3C = v5;
    byte_20001F1E = v0;
    v1 = -1;
    goto LABEL_17;
  }
  if ( byte_20001F1E == 1 )
  {
    if ( (unsigned __int8)byte_20001F1F == 255 )
    {
      v1 = 1;
LABEL_17:
      byte_20001F1F = v1;
    }
  }
  else
  {
    v2 = byte_20001F1E == 2;
    if ( byte_20001F1E == 2 )
      v2 = (unsigned __int8)byte_20001F1F == 255;
    if ( v2 )
    {
      v1 = 2;
      goto LABEL_17;
    }
  }
  return v5;
}


// Function: App_EXTI0_IRQHandler @ 0x08032316
char *App_EXTI0_IRQHandler()
{
  char *result; // r0
  __int16 v1; // r1
  __int16 v2; // [sp+10h] [bp-10h]
  unsigned __int8 v3; // [sp+14h] [bp-Ch]

  sub_8040B16(1);
  v3 = sub_8001E3E((int)&GPIOD_CRL);
  result = &byte_20001E24;
  HIBYTE(v2) = byte_20001E3B;
  LOBYTE(v2) = byte_20001E3C;
  if ( (v3 & 1) == ((v3 >> 1) & 1) )
    v1 = v2 - 1;
  else
    v1 = v2 + 1;
  byte_20001E3B = HIBYTE(v1);
  byte_20001E3C = v1;
  return result;
}


// Function: sub_80323AC @ 0x080323AC
__int16 *__fastcall sub_80323AC(int a1, int a2, int a3, int a4)
{
  __int16 *result; // r0
  int v5; // r2
  int v6; // r3
  int v7; // r3
  int v8; // r2
  unsigned int v9; // r3
  char v10; // r1
  bool v11; // cc
  int v12; // [sp+0h] [bp-8h]

  result = &word_20001F10;
  if ( (unsigned __int8)word_20001F12 >= 5u )
  {
    HIWORD(v12) = HIWORD(a4);
    LOBYTE(word_20001F12) = 0;
    if ( byte_200017B7 < 0 )
      v5 = 750;
    else
      v5 = 188;
    BYTE1(v12) = byte_20001E3B;
    LOBYTE(v12) = byte_20001E3C;
    v6 = (unsigned __int16)word_20001F22;
    word_20001F22 = v12;
    v7 = (unsigned __int16)v12 - v6;
    if ( (v7 & 0x8000u) != 0 )
      v7 = -v7;
    word_20001F24 = word_20001F24
                  + ((v5 * (unsigned __int16)v7 * (0xFFFF - (unsigned int)(unsigned __int16)word_20001F24)) >> 16)
                  - ((600 * (unsigned int)(unsigned __int16)word_20001F24) >> 16);
    v8 = HIBYTE(word_20001F24);
    v9 = (unsigned __int8)(byte_20001F1D - HIBYTE(word_20001F24));
    if ( (v9 & 0x80u) != 0 )
      v9 = (unsigned __int8)(HIBYTE(word_20001F24) - byte_20001F1D);
    if ( v9 >= 3 )
      byte_20001F1D = HIBYTE(word_20001F24);
    v10 = 0;
    v11 = v8 < (unsigned __int8)byte_20001FA8;
    if ( v8 >= (unsigned __int8)byte_20001FA8 )
    {
      v10 = 1;
      v11 = v8 < (unsigned __int8)byte_20001FA9;
    }
    if ( !v11 )
      v10 = 2;
    byte_20001E3D = v10;
    return (__int16 *)v12;
  }
  return result;
}


// Function: sub_8032440 @ 0x08032440
int sub_8032440()
{
  int v1; // [sp+0h] [bp-8h]

  byte_20001F2C = (unsigned __int16)sub_8001E3E((int)&GPIOB_CRL) >> 8;
  byte_20001F2D = byte_20001F2C;
  byte_20001F30 = 0;
  return v1;
}


// Function: sub_8032456 @ 0x08032456
unsigned int sub_8032456()
{
  unsigned int result; // r0
  unsigned int v1; // r2
  int v2; // r3
  char v3; // r3
  int v4; // r3
  char v5; // r3

  result = (unsigned int)sub_8001E3E((int)&GPIOB_CRL) >> 8;
  if ( (unsigned __int8)byte_20001F30 != result )
  {
    byte_20001F30 = result;
    v1 = result;
    v2 = (result >> 4) & 1;
    if ( v2 != (((unsigned __int8)byte_20001F2C >> 4) & 1) )
    {
      byte_20001F2C = result;
      if ( v2 != ((result >> 5) & 1) )
        v3 = byte_20001E3E + 1;
      else
        v3 = byte_20001E3E - 1;
      byte_20001E3E = v3;
    }
    v4 = (result >> 6) & 1;
    if ( v4 != (((unsigned __int8)byte_20001F2D >> 6) & 1) )
    {
      byte_20001F2D = result;
      result = (unsigned __int8)byte_20001E3F;
      if ( v4 != v1 >> 7 )
        v5 = byte_20001E3F + 1;
      else
        v5 = byte_20001E3F - 1;
      byte_20001E3F = v5;
    }
  }
  return result;
}


// Function: App_TIM6_IRQHandler @ 0x080324BE
int App_TIM6_IRQHandler()
{
  int result; // r0

  sub_80023A8((int)TIM6_CR1, 1);
  if ( byte_20001F1C )
    sub_80322A0();
  if ( byte_20001F20 == 1 )
  {
    sub_8032456();
    result = 0;
  }
  else
  {
    result = 1;
  }
  byte_20001F20 = result;
  return result;
}


// Function: sub_8032514 @ 0x08032514
__int16 *sub_8032514()
{
  __int16 *result; // r0

  byte_20001F90 &= ~4u;
  result = &word_20001F10;
  LOBYTE(word_20001F18) = 0;
  return result;
}


// Function: sub_8032526 @ 0x08032526
int sub_8032526()
{
  int result; // r0

  if ( !sub_8001E44((int)&GPIOE_CRL, 1024) )
  {
    __disable_irq();
    byte_20001F90 &= ~4u;
    __enable_irq();
    LOBYTE(word_20001F18) = 0;
    result = byte_20001E35 & 0xFD;
    goto LABEL_7;
  }
  if ( (byte_20001F90 & 4) != 0 )
  {
    result = byte_20001E35 & 0xFD | (2 * sub_8001E2E((int)&GPIOA_CRL, 4096));
LABEL_7:
    byte_20001E35 = result;
    return result;
  }
  result = (unsigned __int8)word_20001F18;
  if ( (unsigned __int8)word_20001F18 >= 2u )
  {
    __disable_irq();
    result = (unsigned __int8)byte_20001F90 | 4;
    byte_20001F90 |= 4u;
    __enable_irq();
  }
  return result;
}


// Function: sub_80325A0 @ 0x080325A0
__int16 *sub_80325A0()
{
  int v0; // r2
  int v1; // r3
  int v2; // r2
  int v3; // r3
  int v4; // r0
  _BYTE v6[4]; // [sp+0h] [bp-28h] BYREF
  int v7; // [sp+4h] [bp-24h] BYREF
  __int16 v8; // [sp+8h] [bp-20h]
  __int16 v9; // [sp+Ah] [bp-1Eh]
  __int16 v10; // [sp+Ch] [bp-1Ch]
  _WORD v11[12]; // [sp+10h] [bp-18h] BYREF

  sub_8001CEE(2, 1);
  sub_80022AE((int)v11);
  v11[0] = 31;
  v11[2] = -1;
  sub_800203C(TIM3_CR1, (int)v11);
  v7 = 0;
  v8 = 1;
  v9 = 0;
  v10 = 0;
  sub_8002192(TIM3_CR1, (unsigned __int16 *)&v7, v0, v1);
  v7 = 131076;
  v8 = 2;
  v9 = 0;
  v10 = 0;
  sub_8002192(TIM3_CR1, (unsigned __int16 *)&v7, v2, v3);
  sub_800231E((__int16 *)TIM3_CR1, 1);
  sub_80022E4();
  sub_8002332((int)TIM3_CR1, 4);
  v6[0] = 29;
  v6[1] = 1;
  v6[2] = 1;
  v6[3] = 1;
  v4 = sub_8033924(v6);
  sub_8032692(v4);
  return sub_80022C0((__int16 *)TIM3_CR1, 1);
}


// Function: sub_803264A @ 0x0803264A
int sub_803264A()
{
  int v0; // r1
  int v2; // [sp+0h] [bp-10h]

  LOWORD(v2) = sub_8001E3E((int)&GPIOA_CRL);
  v0 = BYTE1(v2) & 8;
  if ( v0 == (byte_20001E35 & 8) )
  {
    byte_20001E35 = byte_20001E35 & 0xF7 | (8 * (((~BYTE1(v2) << 24) & 0x8000000) != 0));
    if ( v0 )
      return ((int (__fastcall *)(_WORD))sub_80326C6)(v2);
    sub_8032692((unsigned int)(~BYTE1(v2) << 24) >> 27);
  }
  else if ( v0 )
  {
    return v2;
  }
  return ((int (__fastcall *)(_WORD))sub_80326E8)(v2);
}


// Function: sub_8032692 @ 0x08032692
int sub_8032692()
{
  int result; // r0

  byte_20001F90 &= ~1u;
  byte_20001F90 &= ~2u;
  byte_20001E90 = 0;
  __disable_irq();
  sub_80023A8((int)TIM3_CR1, 2);
  result = sub_80022D4((int)TIM3_CR1, 2, 1);
  __enable_irq();
  return result;
}


// Function: sub_80326C6 @ 0x080326C6
int sub_80326C6()
{
  int v1; // [sp+0h] [bp-8h]

  __disable_irq();
  sub_80022D4((int)TIM3_CR1, 2, 0);
  byte_20001E42 = 0;
  byte_20001E43 = 0;
  byte_20001E35 &= ~0x80u;
  __enable_irq();
  return v1;
}


// Function: sub_80326E8 @ 0x080326E8
char *sub_80326E8()
{
  int v0; // r3
  int v1; // r7
  char *v2; // r5
  unsigned __int16 *v3; // r6
  unsigned int v4; // r12
  int v5; // r7
  unsigned int v6; // r12
  bool v7; // zf
  char *result; // r0

  v0 = 0;
  if ( (byte_20001F90 & 2) != 0 )
  {
    LOBYTE(word_20001F8A) = 0;
    v1 = 0;
    v2 = &byte_20001E8C;
    v3 = (unsigned __int16 *)&unk_20001E94;
    do
    {
      v4 = *v3;
      if ( (v4 & 0x21) != 0 )
        v0 = 1;
      *v2 = ((v4 >> 1) & 0xF) + ((v4 >> 2) & 0xF0);
      v5 = v1 + 1;
      v6 = v3[1];
      if ( (v6 & 0x21) != 0 )
        v0 = 1;
      v2[1] = ((v6 >> 1) & 0xF) + ((v6 >> 2) & 0xF0);
      v1 = v5 + 1;
      v3 += 2;
      v2 += 2;
    }
    while ( v1 < 4 );
    byte_20001F90 &= ~2u;
    v7 = byte_20001E8C == byte_20001E8E;
    if ( byte_20001E8C == byte_20001E8E )
    {
      LOBYTE(v2) = byte_20001E8D;
      v7 = byte_20001E8D == byte_20001E8F;
    }
    if ( !v7 || v0 )
    {
      byte_20001E42 = 0;
      byte_20001E43 = 0;
    }
    else
    {
      byte_20001E42 = byte_20001E8C;
      byte_20001E43 = (char)v2;
    }
  }
  result = &byte_20001E24;
  if ( (unsigned __int8)word_20001F8A < 0x19u )
  {
    byte_20001E35 |= 0x80u;
  }
  else
  {
    LOBYTE(word_20001F8A) = 25;
    byte_20001E35 &= ~0x80u;
    byte_20001E42 &= 0x80u;
    byte_20001E43 &= 0x80u;
  }
  return result;
}


// Function: App_TIM3_IRQHandler @ 0x080327AC
char *__fastcall App_TIM3_IRQHandler(int a1, int a2, int a3, int a4)
{
  int v4; // r1
  char *result; // r0
  bool v6; // zf
  int v7; // r2
  char v8; // r1
  bool v9; // zf

  sub_80023A8((int)TIM3_CR1, 2);
  word_20001E9E = sub_8002394((int)TIM3_CR1);
  word_20001E9C = sub_8002390((int)TIM3_CR1);
  if ( sub_8002398((int)TIM3_CR1, 1) )
  {
    sub_80023A6();
    goto LABEL_30;
  }
  if ( (byte_20001F90 & 2) != 0 )
    return (char *)a4;
  if ( (unsigned int)(unsigned __int16)word_20001E9E - 61 < 0x7D )
  {
    if ( (unsigned int)(unsigned __int16)word_20001E9C - 184 >= 0x7D )
    {
      if ( (unsigned int)(unsigned __int16)word_20001E9C - 307 >= 0x7D )
      {
        if ( (unsigned int)(unsigned __int16)word_20001E9C - 553 >= 0x7D )
          goto LABEL_30;
        v4 = 2;
      }
      else
      {
        v4 = 1;
      }
    }
    else
    {
      v4 = 0;
    }
    if ( (byte_20001F90 & 1) == 0 )
    {
      if ( !v4 )
      {
        ++byte_20001E90;
        return (char *)a4;
      }
      if ( v4 == 2 && (unsigned int)(unsigned __int8)byte_20001E90 - 3 < 5 )
      {
        byte_20001E92 = 0;
        byte_20001E91 = 0;
        byte_20001F90 |= 1u;
        return (char *)a4;
      }
      goto LABEL_30;
    }
    v6 = v4 == 0;
    if ( v4 )
      v6 = v4 == 1;
    if ( v6 )
    {
      v7 = (unsigned __int8)byte_20001E92;
      *(_WORD *)&byte_20001E8C[2 * (unsigned __int8)byte_20001E92 + 8] = v4
                                                                       | (2
                                                                        * *(_WORD *)&byte_20001E8C[2
                                                                                                 * (unsigned __int8)byte_20001E92
                                                                                                 + 8]);
      v8 = ++byte_20001E91;
      v9 = v7 == 3;
      if ( v7 == 3 )
        v9 = v8 == 9;
      if ( v9 )
      {
        word_20001E9A *= 2;
        byte_20001F90 |= 2u;
        byte_20001F90 &= ~1u;
        return (char *)a4;
      }
      if ( v8 == 10 )
      {
        byte_20001E91 = 0;
        byte_20001E92 = v7 + 1;
        return (char *)a4;
      }
      return (char *)a4;
    }
  }
LABEL_30:
  byte_20001F90 &= ~1u;
  result = byte_20001E8C;
  byte_20001E90 = 0;
  return result;
}


// Function: sub_80328C4 @ 0x080328C4
int sub_80328C4()
{
  int v1; // [sp+0h] [bp-8h] BYREF

  word_20001F2A = 0;
  byte_20001F26 = 0;
  byte_20001F84 = 0;
  v1 = 16843047;
  sub_8033924(&v1);
  sub_8001A00(&USART3_SR, 0x25u, 1);
  HIBYTE(word_20001F8A) = 0;
  byte_20001FB0 = 0;
  byte_20001FB1 = 0;
  return v1;
}


// Function: sub_8032918 @ 0x08032918
int __fastcall sub_8032918(int a1, int a2, int a3, int a4)
{
  __int16 *v4; // r0

  __disable_irq();
  byte_20001F84 |= 0x40u;
  byte_20001F84 |= 0x10u;
  __enable_irq();
  HIBYTE(word_20001F88) = 0;
  v4 = &word_20001F10;
  HIBYTE(word_20001F10) = 5;
  while ( 1 )
  {
    sub_8032960(v4);
    if ( (byte_20001F84 & 0x40) == 0 )
      break;
    v4 = (__int16 *)HIBYTE(word_20001F88);
    if ( HIBYTE(word_20001F88) >= 0x4Bu )
    {
      __disable_irq();
      byte_20001F84 &= ~0x40u;
      __enable_irq();
      return a4;
    }
  }
  return a4;
}


// Function: sub_8032960 @ 0x08032960
__int16 *sub_8032960()
{
  __int16 *result; // r0
  char v1; // r2
  char *v2; // r1
  int v3; // r2
  _BYTE v4[36]; // [sp+4h] [bp-24h] BYREF

  result = (__int16 *)&byte_20001F84;
  if ( (byte_20001F84 & 2) == 0 )
  {
    if ( (byte_20001F84 & 0x20) != 0 )
    {
      __disable_irq();
      byte_20001F84 &= ~0x20u;
      __enable_irq();
      v1 = -15;
LABEL_7:
      byte_20001C8C = v1;
      byte_20001F27 = 1;
      __disable_irq();
      byte_20001F84 |= 2u;
      byte_20001F28 = 0;
      sub_8001A30((int)&USART3_SR, 254);
      byte_20001F29 = -2;
      sub_8001A00(&USART3_SR, 0x26u, 1);
      __enable_irq();
      result = &word_20001F88;
      HIBYTE(word_20001F8A) = 0;
      return result;
    }
    if ( (byte_20001F84 & 0x40) != 0 )
    {
      if ( HIBYTE(word_20001F10) < 5u )
        return result;
      HIBYTE(word_20001F10) = 0;
      v1 = -16;
      goto LABEL_7;
    }
    v2 = (char *)&byte_20001E24;
    if ( (byte_20001F84 & 0x10) != 0 )
    {
      __disable_irq();
      byte_20001F84 &= ~0x10u;
      __enable_irq();
      __disable_irq();
      sub_8030688(dword_20001E44, &byte_20001E24, 0x20u);
      __enable_irq();
      v3 = 32;
      v2 = (char *)dword_20001E44;
      return (__int16 *)sub_8032B38(0, v2, v3);
    }
    if ( (unsigned __int8)byte_20001E24 == 1 && (unsigned __int8)word_20001F88 >= 0x7Du )
    {
      LOBYTE(word_20001F88) = 0;
      sub_8032A52(v4);
      return (__int16 *)sub_8032B38(80, v4, 17);
    }
    if ( HIBYTE(word_20001F8A) >= 0x19u )
    {
      v3 = 1;
      return (__int16 *)sub_8032B38(0, v2, v3);
    }
    return (__int16 *)sub_8032A94();
  }
  return result;
}


// Function: sub_8032A52 @ 0x08032A52
_BYTE *__fastcall sub_8032A52(_BYTE *a1)
{
  _BYTE *result; // r0
  char *v2; // r1
  int v3; // r2
  char *v4; // r1
  char v5; // t1
  _BYTE *v6; // r0
  char v7; // t1
  char v8; // t1
  char v9; // t1

  *a1 = 73;
  result = a1 + 1;
  v2 = (char *)&unk_8032D75;
  v3 = 4;
  do
  {
    v5 = *v2;
    v4 = v2 + 1;
    *result = v5 ^ 0x55;
    v6 = result + 1;
    v7 = *v4++;
    *v6++ = v7 ^ 0x55;
    v8 = *v4++;
    *v6++ = v8 ^ 0x55;
    v9 = *v4;
    v2 = v4 + 1;
    *v6 = v9 ^ 0x55;
    result = v6 + 1;
    --v3;
  }
  while ( v3 );
  return result;
}


// Function: sub_8032A94 @ 0x08032A94
int __fastcall sub_8032A94(int a1, int a2, int a3, int a4)
{
  int v4; // r7
  int v5; // r7
  unsigned __int8 v6; // r6
  char v7; // r8
  char *v8; // r0
  int v10; // r0
  unsigned __int8 *v11; // r1
  unsigned __int8 *v12; // r0
  int v13; // r2
  int v14; // t1
  int v15; // t1

  v4 = (unsigned __int8)(byte_20001F26
                       + sub_8040B28(
                           (char *)&byte_20001E24 + (unsigned __int8)byte_20001F26,
                           (char *)dword_20001E44 + (unsigned __int8)byte_20001F26,
                           32 - (unsigned __int8)byte_20001F26));
  if ( (unsigned int)v4 < 0x21
    || (v4 = (unsigned __int8)sub_8040B28(&byte_20001E24, dword_20001E44, (unsigned __int8)byte_20001F26),
        (unsigned __int8)byte_20001F26 >= v4) )
  {
    v5 = byte_8032D88[v4];
    v6 = byte_8032DA8[v5];
    v7 = 0;
    if ( !v6 )
    {
      v8 = &byte_8032DA8[v5];
      do
        ++v6;
      while ( !*++v8 );
      v10 = v6 + v5;
      v11 = (unsigned __int8 *)&byte_20001E24 + v10 - 1;
      v12 = (unsigned __int8 *)dword_20001E44 + v10 - 1;
      while ( 1 )
      {
        v14 = *v11--;
        v13 = v14;
        v15 = *v12--;
        if ( v13 != v15 )
          break;
        if ( !v6 )
          goto LABEL_12;
        --v6;
        ++v7;
      }
    }
    if ( v6 )
    {
      __disable_irq();
      sub_8030688((_DWORD *)((char *)dword_20001E44 + v5), (int *)((char *)&byte_20001E24 + v5), v6);
      __enable_irq();
      sub_8032B38(v5, (char *)dword_20001E44 + v5, v6);
    }
LABEL_12:
    byte_20001F26 = v6 + v5 + v7;
  }
  return a4;
}


// Function: sub_8032B38 @ 0x08032B38
__int16 *__fastcall sub_8032B38(__int16 *result, int *a2, char a3)
{
  if ( (byte_20001F84 & 2) == 0 )
  {
    byte_20001C8C = (char)result;
    __disable_irq();
    sub_8030688(dword_20001C8D, a2, a3);
    __enable_irq();
    byte_20001F27 = a3 + 1;
    __disable_irq();
    byte_20001F84 |= 2u;
    byte_20001F28 = 0;
    sub_8001A30((int)&USART3_SR, 254);
    byte_20001F29 = -2;
    sub_8001A00(&USART3_SR, 0x26u, 1);
    __enable_irq();
    result = &word_20001F88;
    HIBYTE(word_20001F8A) = 0;
  }
  return result;
}


// Function: sub_8032B8C @ 0x08032B8C
int __fastcall sub_8032B8C(int a1, int a2, int a3, int a4)
{
  unsigned __int8 v4; // r0
  __int16 v6; // r2
  unsigned int v7; // r3
  unsigned int v8; // r2
  char *v9; // r1

  v4 = sub_8001A38((int)&USART3_SR);
  if ( v4 == 254 )
  {
    word_20001F2A = 1;
    byte_20001F84 &= ~1u;
    return a4;
  }
  v6 = word_20001F2A;
  if ( v4 == 253 )
  {
    if ( (unsigned __int16)word_20001F2A >= 2u && (byte_20001F84 & 1) == 0 )
    {
      if ( (unsigned __int8)byte_20000C88[0] == 240 )
      {
        a4 = byte_20001F84 & 0x8F | 0x30;
        byte_20001F84 = byte_20001F84 & 0x8F | 0x30;
      }
      else if ( (unsigned __int8)byte_20000C88[0] == 241 )
      {
        byte_20001F84 &= ~0x40u;
      }
      else if ( (unsigned __int8)byte_20000C88[0] != 242 )
      {
        if ( (unsigned __int8)byte_20000C88[0] == 248 )
        {
          byte_20001F8C |= 0x80u;
        }
        else
        {
          v7 = (unsigned __int16)((unsigned __int8)byte_20000C89 + ((unsigned __int8)byte_20000C88[0] << 8));
          if ( v7 < 0x3B8 )
          {
            v8 = (unsigned __int16)(word_20001F2A - 3);
            if ( word_20001F2A != 3 && v8 + v7 - 1 < 0x3B8 )
            {
              sub_8030688(&byte_200017B4[v7], dword_20000C8A, v8);
              if ( byte_200017BB == 2 )
              {
                byte_20001FB0 = 1;
                byte_20001FB1 = 1;
              }
            }
          }
        }
      }
    }
    goto LABEL_26;
  }
  if ( v4 != 255 )
  {
    if ( !word_20001F2A )
      return a4;
    if ( (unsigned __int16)word_20001F2A < 0x3BBu )
    {
      if ( (byte_20001F84 & 1) != 0 )
      {
        if ( (unsigned int)v4 - 13 >= 3 )
          goto LABEL_26;
        byte_20001F84 &= ~1u;
        ++word_20001F2A;
        v9 = &byte_20000C88[(unsigned __int16)(v6 + 1)];
        v4 -= 16;
      }
      else
      {
        ++word_20001F2A;
        v9 = &byte_20000C88[(unsigned __int16)(v6 + 1)];
      }
      *(v9 - 2) = v4;
      return a4;
    }
LABEL_26:
    word_20001F2A = 0;
    return a4;
  }
  if ( word_20001F2A )
  {
    if ( (byte_20001F84 & 1) == 0 )
    {
      byte_20001F84 |= 1u;
      return a4;
    }
    goto LABEL_26;
  }
  return a4;
}


// Function: App_USART3_IRQHandler @ 0x08032C9E
int *App_USART3_IRQHandler()
{
  _WORD *v0; // r0
  int v1; // r1
  int v2; // r2
  int v3; // r3
  int *result; // r0
  unsigned int v5; // r6

  if ( sub_8001A40(&USART3_SR, 14) )
  {
    sub_8001A38((int)&USART3_SR);
    word_20001F2A = 0;
  }
  else if ( sub_8001A4E((unsigned __int16 *)&USART3_SR, 1317) == 1 )
  {
    v0 = sub_8001A8C(&USART3_SR, 1317);
    sub_8032B8C((int)v0, v1, v2, v3);
  }
  result = (int *)sub_8001A4E((unsigned __int16 *)&USART3_SR, 1574);
  if ( result == (int *)1 )
  {
    sub_8001A8C(&USART3_SR, 1574);
    if ( (unsigned __int8)byte_20001F29 == 253 )
    {
      byte_20001F84 &= ~2u;
      return sub_8001A00(&USART3_SR, 0x26u, 0);
    }
    if ( byte_20001F28 == byte_20001F27 )
    {
      LOWORD(v5) = 253;
LABEL_15:
      result = (int *)sub_8001A30((int)&USART3_SR, v5);
      byte_20001F29 = v5;
      return result;
    }
    v5 = (unsigned __int8)byte_20001C8C[(unsigned __int8)byte_20001F28];
    if ( v5 >= 0xFD )
    {
      if ( (unsigned __int8)byte_20001F29 != 255 )
      {
        LOWORD(v5) = 255;
        goto LABEL_15;
      }
      LOWORD(v5) = v5 & 0xF;
    }
    ++byte_20001F28;
    goto LABEL_15;
  }
  return result;
}


// Function: sub_8032DC8 @ 0x08032DC8
int __fastcall sub_8032DC8(int a1)
{
  int v1; // r4
  int v2; // r5
  int v4; // r8

  v1 = a1;
  v2 = 0;
  if ( a1 > 8 || (HIBYTE(word_20013444) || HIBYTE(dword_20013440) == 1) && !a1 )
    return -17;
  sub_80333F0();
  if ( !v1 )
    v1 = *((unsigned __int8 *)*(&off_8066F70 + (unsigned __int16)word_2001344A) + 9);
  v4 = (unsigned __int8)byte_20013464[2 * v1];
  if ( v4 != (unsigned __int8)byte_20013464[2 * v1 + 1] )
  {
    if ( (byte_8066F14[v4] & 4) != 0 )
    {
      v2 = -9;
    }
    else
    {
      sub_8033266(v4);
      sub_8033282((unsigned __int8)v1, v4);
      if ( (unsigned __int8)byte_20013449 >= v1 )
        byte_20013447 = 1;
    }
  }
  return sub_803340E(v2);
}


// Function: sub_8032E48 @ 0x08032E48
int *sub_8032E48()
{
  int *result; // r0

  result = &FLASH_KEYR;
  FLASH_KEYR = -839939669;
  FLASH_KEYR2 = -839939669;
  return result;
}


// Function: sub_8032E5E @ 0x08032E5E
int *sub_8032E5E()
{
  int *result; // r0

  result = &FLASH_CR;
  FLASH_CR |= 0x80u;
  FLASH_CR2 |= 0x80u;
  return result;
}


// Function: sub_8032E74 @ 0x08032E74
int __fastcall sub_8032E74(unsigned int a1)
{
  int result; // r0

  if ( a1 >= (unsigned int)&word_807FFFE + 1 )
  {
    result = sub_80330EC(720896);
    if ( result == 4 )
    {
      FLASH_CR2 |= 2u;
      FLASH_AR2 = a1;
      FLASH_CR2 |= 0x40u;
      result = sub_80330EC(720896);
      FLASH_CR2 &= 0x1FFDu;
    }
  }
  else
  {
    result = sub_80330CC(720896);
    if ( result == 4 )
    {
      FLASH_CR |= 2u;
      FLASH_AR = a1;
      FLASH_CR |= 0x40u;
      result = sub_80330CC(720896);
      FLASH_CR &= 0x1FFDu;
    }
  }
  return result;
}


// Function: sub_8032EE8 @ 0x08032EE8
// write access to const memory has been detected, the output may be wrong!
int __fastcall sub_8032EE8(__int16 *a1, int a2)
{
  int result; // r0
  bool v5; // zf
  __int16 v6; // r0

  if ( (unsigned int)a1 >= 0x807FFFD )
  {
    if ( a1 == &word_807FFFE )
    {
      v5 = sub_80330CC(0x2000) == 4;
      v6 = FLASH_CR;
      if ( v5 )
      {
        FLASH_CR |= 1u;
        word_807FFFE = a2;
        sub_80330CC(0x2000);
        v6 = FLASH_CR;
      }
      FLASH_CR = v6 & 0x1FFE;
      result = sub_80330EC(0x2000);
      if ( result == 4 )
      {
        FLASH_CR2 |= 1u;
        word_8080000 = HIWORD(a2);
        result = sub_80330EC(0x2000);
      }
    }
    else
    {
      result = sub_80330EC(0x2000);
      if ( result != 4 )
        return result;
      FLASH_CR2 |= 1u;
      *a1 = a2;
      result = sub_80330EC(0x2000);
      if ( result == 4 )
      {
        a1[1] = HIWORD(a2);
        result = sub_80330EC(0x2000);
      }
    }
    FLASH_CR2 &= 0x1FFEu;
  }
  else
  {
    result = sub_80330CC(0x2000);
    if ( result == 4 )
    {
      FLASH_CR |= 1u;
      *a1 = a2;
      result = sub_80330B0(0x2000);
      if ( result == 4 )
      {
        a1[1] = HIWORD(a2);
        result = sub_80330B0(0x2000);
      }
      FLASH_CR &= 0x1FFEu;
    }
  }
  return result;
}


// Function: sub_8032FE4 @ 0x08032FE4
int __fastcall sub_8032FE4(_WORD *a1, __int16 a2)
{
  int result; // r0

  result = sub_80330B0(0x2000);
  if ( a1 >= (__int16 *)((char *)&word_807FFFE + 1) )
  {
    if ( result == 4 )
    {
      FLASH_CR2 |= 1u;
      *a1 = a2;
      result = sub_80330EC(0x2000);
      FLASH_CR2 &= 0x1FFEu;
    }
  }
  else if ( result == 4 )
  {
    FLASH_CR |= 1u;
    *a1 = a2;
    result = sub_80330CC(0x2000);
    FLASH_CR &= 0x1FFEu;
  }
  return result;
}


// Function: sub_8033040 @ 0x08033040
int sub_8033040()
{
  int result; // r0

  result = 4;
  if ( (FLASH_SR & 1) != 0 )
    return 1;
  if ( (FLASH_SR & 4) != 0 )
    return 2;
  if ( (FLASH_SR & 0x10) != 0 )
    return 3;
  return result;
}


// Function: sub_8033062 @ 0x08033062
int sub_8033062()
{
  int result; // r0

  result = 4;
  if ( (FLASH_SR2 & 1) != 0 )
    return 1;
  if ( (FLASH_SR2 & 4) != 0 )
    return 2;
  if ( (FLASH_SR2 & 0x10) != 0 )
    return 3;
  return result;
}


// Function: sub_80330B0 @ 0x080330B0
int __fastcall sub_80330B0(int a1)
{
  int result; // r0

  result = sub_8033040();
  while ( result == 1 )
  {
    if ( !a1 )
      return 5;
    result = sub_8033040();
    --a1;
  }
  if ( a1 )
    return result;
  return 5;
}


// Function: sub_80330CC @ 0x080330CC
int __fastcall sub_80330CC(int a1)
{
  int result; // r0

  LOBYTE(result) = sub_8033040();
  while ( (unsigned __int8)result == 1 )
  {
    if ( !a1 )
      goto LABEL_6;
    LOBYTE(result) = sub_8033040();
    --a1;
  }
  if ( a1 )
    return (char)result;
LABEL_6:
  LOBYTE(result) = 5;
  return (char)result;
}


// Function: sub_80330EC @ 0x080330EC
int __fastcall sub_80330EC(int a1)
{
  int result; // r0

  LOBYTE(result) = sub_8033062();
  while ( (unsigned __int8)result == 1 )
  {
    if ( !a1 )
      goto LABEL_6;
    LOBYTE(result) = sub_8033062();
    --a1;
  }
  if ( a1 )
    return (char)result;
LABEL_6:
  LOBYTE(result) = 5;
  return (char)result;
}


// Function: sub_803310C @ 0x0803310C
int __fastcall sub_803310C(int a1, int a2)
{
  return sub_8040B54(a1, a2, 0);
}


// Function: sub_8033114 @ 0x08033114
int sub_8033114()
{
  int v0; // r8
  int i; // r4
  _DWORD *v2; // r2
  __int16 j; // r3
  int v4; // r1
  _BYTE *v5; // r0
  char v6; // r1
  char *v7; // r1
  _DWORD *v8; // r0
  int *v9; // r1
  int v10; // r1
  int v11; // r1
  unsigned __int16 *v12; // r0

  sub_8030648(&dword_20013440, 0x24u);
  HIBYTE(dword_20013440) = 1;
  v0 = sub_803337C();
  if ( !v0 )
  {
    for ( i = 0; ; i = (unsigned __int8)(i + 1) )
    {
      if ( i > 12 )
      {
        sub_8040C28();
        HIBYTE(dword_20013440) = 0;
        sub_8040C7A();
        return v0;
      }
      if ( (byte_8066F14[i] & 0xF0) != 0x30 )
      {
        byte_20013464[2 * i] = i;
        byte_20013464[2 * i + 1] = i;
      }
      v4 = byte_8066F14[i] & 0xF0;
      switch ( v4 )
      {
        case 32:
          v5 = *(&off_8066F70 + i);
          v6 = 0;
LABEL_21:
          *v5 = v6;
          continue;
        case 48:
          *((_BYTE *)*(&off_8066F70 + i) + 6) = (byte_8066F14[i] & 2) != 0;
          if ( (byte_8066F14[i] & 6) != 0 )
            sub_8033490(i);
          break;
        case 64:
          *((_BYTE *)*(&off_8066F70 + i) + 6) = 16;
          if ( (byte_8066F14[i] & 2) != 0 )
            sub_8040BB4(i, *(&off_8066F70 + i), dword_8066F60[i]);
          break;
        case 80:
          v5 = (_BYTE *)sub_8033258();
          v6 = *v7;
          goto LABEL_21;
        case 96:
          v8 = (_DWORD *)sub_8033258();
          v10 = *v9;
LABEL_28:
          *v8 = v10;
          continue;
        case 112:
          *(_WORD *)*(&off_8066F70 + i) = 0;
          *((_WORD *)*(&off_8066F70 + i) + 1) = 0;
          break;
        case 144:
          v8 = *(&off_8066F70 + i);
          v10 = 0;
          goto LABEL_28;
        case 160:
          v11 = (int)*(&off_8066F70 + i);
          v12 = (unsigned __int16 *)dword_8066F60[i];
          v2 = (_DWORD *)*((_DWORD *)v12 + 1);
          *(_DWORD *)v11 = v2;
          for ( j = 1; ; j = *(_WORD *)(v11 + 4) + 1 )
          {
            *(_WORD *)(v11 + 4) = j;
            if ( *(unsigned __int16 *)(v11 + 4) >= (unsigned int)*v12 )
              break;
            *v2 = (char *)v2 + v12[1];
            v2 = (_DWORD *)((char *)v2 + v12[1]);
          }
          *v2 = 0;
          break;
      }
    }
  }
  return v0;
}


// Function: sub_8033258 @ 0x08033258
int sub_8033258()
{
  int v0; // r4
  int v1; // r6

  return *(_DWORD *)(*(_DWORD *)(v1 + 20) + 4 * v0);
}


// Function: sub_8033266 @ 0x08033266
int __fastcall sub_8033266(int a1)
{
  char *v1; // r0
  char *v2; // r1
  int result; // r0

  v1 = &byte_20013464[2 * a1];
  byte_20013464[2 * (unsigned __int8)v1[1]] = *v1;
  v2 = &byte_20013464[2 * (unsigned __int8)*v1];
  result = (unsigned __int8)v1[1];
  v2[1] = result;
  return result;
}


// Function: sub_8033282 @ 0x08033282
int __fastcall sub_8033282(int a1, int a2)
{
  char *v2; // r3
  char *v3; // r4
  int result; // r0

  v2 = &byte_20013464[2 * a1];
  v3 = &byte_20013464[2 * a2];
  *v3 = a1;
  v3[1] = v2[1];
  result = (unsigned __int8)v2[1];
  byte_20013464[2 * result] = a2;
  v2[1] = a2;
  return result;
}


// Function: sub_80332A0 @ 0x080332A0
int __fastcall sub_80332A0(int a1)
{
  int v2; // r5
  int i; // r6
  int v4; // r8
  int v5; // r0
  int v6; // r7
  int v7; // r0
  int v8; // r1
  bool v9; // zf
  _BYTE *v10; // r0

  v2 = 0;
  for ( i = 1; *(unsigned __int8 *)(a1 + 26) >= i; i = (unsigned __int8)(i + 1) )
  {
    v4 = *(unsigned __int8 *)(*(_DWORD *)(a1 + 16) + 2 * i);
    if ( v4 != i )
    {
      v5 = *(_DWORD *)(*(_DWORD *)(a1 + 4) + 4 * v4);
      v6 = *(unsigned __int8 *)(v5 + 16);
      if ( !*(_BYTE *)(v5 + 16) )
        return v4;
      v7 = *(_DWORD *)(a1 + 20);
      v8 = **(unsigned __int8 **)(v7 + 4 * v6);
      v9 = v8 == 0;
      v10 = *(_BYTE **)(v7 + 4 * v6);
      if ( v8 )
        v9 = v8 == v4;
      else
        *v10 = v4;
      if ( v9 )
        return v4;
      sub_803343A(1);
      sub_8033266(v4);
      *(_BYTE *)(*(_DWORD *)(*(_DWORD *)(a1 + 20) + 4 * v4) + 6) = 34;
      *(_BYTE *)(*(_DWORD *)(*(_DWORD *)(a1 + 20) + 4 * v4) + 8) = v6;
      sub_8033282(v6, v4);
      sub_803343A(0);
    }
  }
  return v2;
}


// Function: sub_8033318 @ 0x08033318
int __fastcall sub_8033318(unsigned int a1)
{
  unsigned int v1; // r1

  v1 = a1;
  if ( a1 > 0xC )
    return -18;
  if ( HIBYTE(word_20013444) || HIBYTE(dword_20013440) == 1 )
  {
    if ( !a1 )
      return -18;
  }
  else if ( !a1 )
  {
    a1 = (unsigned __int16)word_2001344A;
    v1 = (unsigned __int16)word_2001344A;
  }
  if ( (byte_8066F14[a1] & 0xF0) != 0x40 )
    return -18;
  return v1;
}


// Function: sub_8033356 @ 0x08033356
int *__fastcall sub_8033356(int a1, int a2)
{
  int *result; // r0

  *(_BYTE *)(a1 + 6) = 2;
  sub_8033282(*(unsigned __int8 *)(a1 + 9), a2);
  result = &dword_20013440;
  if ( *(unsigned __int8 *)(a1 + 9) < (unsigned int)(unsigned __int8)byte_20013449 )
    byte_20013447 = 1;
  return result;
}


// Function: sub_803337C @ 0x0803337C
int sub_803337C()
{
  unsigned int v0; // r0
  int result; // r0
  int v2; // r2
  int i; // r3
  int v4; // r5

  v0 = ((unsigned int)SCB_AIRCR >> 8) & 7;
  if ( v0 == 7 )
  {
    result = -17;
  }
  else
  {
    dword_2001345C = byte_8033464[v0];
    dword_20013460 = byte_803345C[v0];
    result = 0;
  }
  v2 = dword_E000E004 + 1;
  for ( i = 0; i < 8 * v2; ++i )
  {
    v4 = NVIC_IPR0[i];
    if ( !(_BYTE)v4 )
      v4 |= dword_20013460;
    if ( (v4 & 0xFF00) == 0 )
      v4 |= dword_20013460 << 8;
    if ( (v4 & 0xFF0000) == 0 )
      v4 |= dword_20013460 << 16;
    if ( (v4 & 0xFF000000) == 0 )
      v4 |= dword_20013460 << 24;
    NVIC_IPR0[i] = v4;
  }
  return result;
}


// Function: sub_80333F0 @ 0x080333F0
int sub_80333F0()
{
  int v0; // r4
  int v1; // r5
  int result; // r0

  v0 = sub_8040E86();
  v1 = sub_8040E72();
  sub_8040E8C(dword_2001345C);
  result = v1 | v0;
  LOBYTE(word_20013444) = v1 | v0;
  return result;
}


// Function: sub_803340E @ 0x0803340E
int __fastcall sub_803340E(int a1)
{
  int v1; // r4

  v1 = a1;
  if ( !dword_20013440 && !word_20013444 && byte_20013447 == 1 )
    return sub_8040C3C(a1);
  sub_8040E8C(word_20013444 & 0xFE);
  return v1;
}


// Function: sub_803343A @ 0x0803343A
int __fastcall sub_803343A(int a1)
{
  int v1; // r0
  int v3; // [sp+0h] [bp-8h]

  if ( a1 == 1 )
    v1 = dword_2001345C;
  else
    v1 = 0;
  sub_8040E8C(v1);
  return v3;
}


// Function: sub_803346C @ 0x0803346C
char __fastcall sub_803346C(char result, int a2, int a3, int a4)
{
  if ( a2 )
    *((_BYTE *)*(&off_8066F70 + a2) + 4) = result;
  else
    byte_20013464[0] = result;
  *(_BYTE *)(a4 + 5) = a2;
  *(_BYTE *)(a4 + 4) = a3;
  if ( a3 )
    *((_BYTE *)*(&off_8066F70 + a3) + 5) = result;
  return result;
}


// Function: sub_8033490 @ 0x08033490
int __fastcall sub_8033490(char a1, int a2, int *a3, int a4)
{
  unsigned int v4; // r4
  unsigned int v5; // r3
  int v6; // r5
  char v7; // r6
  int v8; // r4
  int v9; // r5
  int v10; // r2
  unsigned int v11; // r3
  char v12; // zf
  int v14; // r2
  unsigned int v15; // r3

  v4 = a3[1];
  v5 = a4 + v4;
  v6 = *a3;
  if ( v5 < v4 )
    ++v6;
  if ( (v6 & 1) != 0 )
    v7 = 8;
  else
    v7 = 0;
  *(_DWORD *)a2 = v5;
  *(_BYTE *)(a2 + 6) |= v7;
  v8 = (unsigned __int8)byte_20013464[0];
  if ( v6 == *a3 )
  {
    v9 = 0;
    while ( v8 )
    {
      a1 = sub_80334FA(a1);
      if ( !v12 || v11 < *(_DWORD *)v10 )
        break;
      v9 = v8;
      v8 = *(unsigned __int8 *)(v10 + 4);
    }
  }
  else
  {
    v9 = 0;
    while ( v8 )
    {
      a1 = sub_80334FA(a1);
      if ( v12 )
      {
        if ( v15 < *(_DWORD *)v14 )
          break;
      }
      v9 = v8;
      v8 = *(unsigned __int8 *)(v14 + 4);
    }
  }
  return sub_803346C(a1, v9, v8, a2);
}


// Function: sub_80334FA @ 0x080334FA
void sub_80334FA()
{
  ;
}


// Function: sub_803350C @ 0x0803350C
int __fastcall sub_803350C(int a1)
{
  int result; // r0
  int v2; // r1

  result = (int)*(&off_8066F70 + a1);
  if ( *(_BYTE *)(result + 5) )
    *((_BYTE *)*(&off_8066F70 + *(unsigned __int8 *)(result + 5)) + 4) = *(_BYTE *)(result + 4);
  else
    byte_20013464[0] = *(_BYTE *)(result + 4);
  v2 = *(unsigned __int8 *)(result + 4);
  if ( *(_BYTE *)(result + 4) )
  {
    result = *(unsigned __int8 *)(result + 5);
    *((_BYTE *)*(&off_8066F70 + v2) + 5) = result;
  }
  return result;
}


// Function: sub_8033536 @ 0x08033536
__int64 __fastcall sub_8033536(int a1, int a2, __int64 a3)
{
  _DWORD *v5; // r9
  int v6; // r1
  _DWORD *v7; // r4
  void (__fastcall *v8)(_DWORD); // r10
  int v9; // r0
  __int64 v11; // [sp+0h] [bp-28h] BYREF

  v11 = a3;
  v5 = (_DWORD *)a3;
  byte_20013464[0] = *(_BYTE *)(a2 + 4);
  v6 = *(unsigned __int8 *)(a2 + 4);
  if ( v6 )
    *((_BYTE *)*(&off_8066F70 + v6) + 5) = 0;
  if ( (byte_8066F14[a1] & 0xF0) == 0x40 )
  {
    if ( *(_BYTE *)(a2 + 8) )
    {
      sub_8033266(a1);
    }
    else if ( (*(_BYTE *)(a2 + 6) & 0x40) == 0 )
    {
LABEL_8:
      sub_8033356(a2, a1);
      return v11;
    }
    *(_DWORD *)(*(_DWORD *)(a2 + 12) + 40) = -50;
    goto LABEL_8;
  }
  v7 = (_DWORD *)dword_8066F60[a1];
  if ( (*(_BYTE *)(a2 + 6) & 1) != 0 )
  {
    v8 = (void (__fastcall *)(_DWORD))v7[1];
    sub_803340E(0);
    v8(*v7);
    sub_80333F0();
  }
  LODWORD(v11) = *v5;
  HIDWORD(v11) = *(_DWORD *)a2;
  if ( (v11 & 1) != ((*(unsigned __int8 *)(a2 + 6) >> 3) & 1) )
    LODWORD(v11) = v11 + 1;
  v9 = *(_BYTE *)(a2 + 6) & 1;
  *(_BYTE *)(a2 + 6) = v9;
  if ( (byte_8066F14[a1] & 4) != 0 || v9 == 1 )
    sub_8033490(a1, a2, (int *)&v11, v7[2]);
  return v11;
}


// Function: sub_80335EA @ 0x080335EA
__int64 sub_80335EA()
{
  int v0; // r6
  __int64 v1; // r2
  int v2; // r1
  unsigned int v3; // r2
  __int64 v5; // [sp+0h] [bp-20h] BYREF

  v5 = qword_2001344C;
  HIDWORD(qword_2001344C) += 2;
  if ( HIDWORD(qword_2001344C) < HIDWORD(v5) )
    LODWORD(qword_2001344C) = qword_2001344C + 1;
  if ( (qword_2001344C & 1) != 0 )
    v0 = 8;
  else
    v0 = 0;
  while ( byte_20013464[0] )
  {
    v2 = (int)*(&off_8066F70 + (unsigned __int8)byte_20013464[0]);
    v3 = *(_DWORD *)v2;
    if ( (*(_BYTE *)(v2 + 6) & 8) == v0 )
    {
      HIDWORD(v1) = HIDWORD(qword_2001344C);
      if ( HIDWORD(qword_2001344C) < v3 )
        return v5;
    }
    else
    {
      HIDWORD(v1) = HIDWORD(v5);
      if ( HIDWORD(v5) >= v3 )
        return v5;
    }
    LODWORD(v1) = &v5;
    sub_8033536((unsigned __int8)byte_20013464[0], v2, v1);
  }
  return v5;
}


// Function: sub_8033646 @ 0x08033646
int sub_8033646()
{
  if ( !HIBYTE(word_20013444) )
    return -25;
  if ( (unsigned __int8)byte_20013448 == 255 )
    return -43;
  ++byte_20013448;
  return 0;
}


// Function: sub_8033670 @ 0x08033670
int *__fastcall sub_8033670(int *result)
{
  int v1; // r1

  *result &= 0xFFFEu;
  *result = 0;
  result[1] = 0;
  result[2] = 0;
  result[3] = 0;
  if ( result == (int *)&unk_40020008 )
  {
    result = &dword_40020004;
    v1 = dword_40020004 | 0xF;
  }
  else if ( result == (int *)&unk_4002001C )
  {
    result = &dword_40020004;
    v1 = dword_40020004 | 0xF0;
  }
  else if ( result == (int *)&unk_40020030 )
  {
    result = &dword_40020004;
    v1 = dword_40020004 | 0xF00;
  }
  else
  {
    if ( result != (int *)&unk_40020044 )
    {
      if ( result == (int *)&unk_40020058 )
      {
        result = &dword_40020004;
      }
      else
      {
        if ( result == (int *)&unk_4002006C )
        {
          result = &dword_40020004;
          v1 = dword_40020004 | 0xF00000;
          goto LABEL_26;
        }
        if ( result == (int *)&unk_40020080 )
        {
          result = &dword_40020004;
          v1 = dword_40020004 | 0xF000000;
          goto LABEL_26;
        }
        if ( result == (int *)&unk_40020408 )
        {
          result = &dword_40020404;
          v1 = dword_40020404 | 0xF;
          goto LABEL_26;
        }
        if ( result == (int *)&unk_4002041C )
        {
          result = &dword_40020404;
          v1 = dword_40020404 | 0xF0;
          goto LABEL_26;
        }
        if ( result == (int *)&unk_40020430 )
        {
          result = &dword_40020404;
          v1 = dword_40020404 | 0xF00;
          goto LABEL_26;
        }
        if ( result == (int *)&unk_40020444 )
        {
          result = &dword_40020404;
          v1 = dword_40020404 | 0xF000;
          goto LABEL_26;
        }
        if ( result != (int *)&unk_40020458 )
          return result;
        result = &dword_40020404;
      }
      v1 = *result | 0xF0000;
      goto LABEL_26;
    }
    result = &dword_40020004;
    v1 = dword_40020004 | 0xF000;
  }
LABEL_26:
  *result = v1;
  return result;
}


// Function: sub_8033740 @ 0x08033740
unsigned int *__fastcall sub_8033740(unsigned int *result, unsigned int *a2)
{
  *result = *result & 0xFFFF800F | a2[2] | a2[8] | a2[4] | a2[5] | a2[6] | a2[7] | a2[9] | a2[10];
  result[1] = a2[3];
  result[2] = *a2;
  result[3] = a2[1];
  return result;
}


// Function: sub_8033776 @ 0x08033776
int *__fastcall sub_8033776(int *result, int a2)
{
  int v2; // r1

  if ( a2 )
    v2 = *result | 1;
  else
    v2 = *result & 0xFFFE;
  *result = v2;
  return result;
}


// Function: sub_80337C8 @ 0x080337C8
_DWORD *__fastcall sub_80337C8(_DWORD *result, int a2)
{
  result[1] = result[1] & 0xFFF0FEFF | *(_DWORD *)a2 | (*(char *)(a2 + 4) << 8);
  result[2] = result[2] & 0xFFF1F7FD | *(_DWORD *)(a2 + 12) | *(_DWORD *)(a2 + 8) | (2 * *(char *)(a2 + 5));
  result[11] = result[11] & 0xFF0FFFFF | ((unsigned __int8)(*(_BYTE *)(a2 + 16) - 1) << 20);
  return result;
}


// Function: sub_8033808 @ 0x08033808
int __fastcall sub_8033808(int result, int a2)
{
  bool v2; // zf
  unsigned int v3; // r1
  int v4; // r1

  v2 = a2 == 0;
  v3 = *(_DWORD *)(result + 8);
  if ( v2 )
    v4 = 2 * (v3 >> 1);
  else
    v4 = v3 | 1;
  *(_DWORD *)(result + 8) = v4;
  return result;
}


// Function: sub_803381A @ 0x0803381A
int __fastcall sub_803381A(int result, int a2)
{
  bool v2; // zf
  int v3; // r1
  unsigned int v4; // r1

  v2 = a2 == 0;
  v3 = *(_DWORD *)(result + 8);
  if ( v2 )
    v4 = v3 & 0xFFFFFEFF;
  else
    v4 = v3 | 0x100;
  *(_DWORD *)(result + 8) = v4;
  return result;
}


// Function: sub_803382E @ 0x0803382E
int __fastcall sub_803382E(int result, unsigned __int8 a2, int a3)
{
  bool v3; // zf
  int v4; // r2
  int v5; // r1

  v3 = a3 == 0;
  v4 = *(_DWORD *)(result + 4);
  if ( v3 )
    v5 = v4 & ~a2;
  else
    v5 = a2 | v4;
  *(_DWORD *)(result + 4) = v5;
  return result;
}


// Function: sub_8033840 @ 0x08033840
int __fastcall sub_8033840(int result)
{
  *(_DWORD *)(result + 8) |= 8u;
  return result;
}


// Function: sub_803384A @ 0x0803384A
void sub_803384A()
{
  JUMPOUT(0x8033862);
}


// Function: sub_8033852 @ 0x08033852
int __fastcall sub_8033852(int result)
{
  *(_DWORD *)(result + 8) |= 4u;
  return result;
}


// Function: sub_803385C @ 0x0803385C
int __fastcall sub_803385C(int a1)
{
  return (*(_DWORD *)(a1 + 8) << 24 >> 26) & 1;
}


// Function: sub_8033868 @ 0x08033868
int __fastcall sub_8033868(int result, int a2)
{
  bool v2; // zf
  int v3; // r1
  unsigned int v4; // r1

  v2 = a2 == 0;
  v3 = *(_DWORD *)(result + 8);
  if ( v2 )
    v4 = v3 & 0xFFAFFFFF;
  else
    v4 = v3 | 0x500000;
  *(_DWORD *)(result + 8) = v4;
  return result;
}


// Function: sub_803387A @ 0x0803387A
int __fastcall sub_803387A(int result, int a2)
{
  *(_DWORD *)(result + 4) = *(_DWORD *)(result + 4) & 0xFFFF1FFF | ((a2 - 1) << 13);
  return result;
}


// Function: sub_803388A @ 0x0803388A
int __fastcall sub_803388A(int result, int a2)
{
  bool v2; // zf
  int v3; // r1
  unsigned int v4; // r1

  v2 = a2 == 0;
  v3 = *(_DWORD *)(result + 4);
  if ( v2 )
    v4 = v3 & 0xFFFFF7FF;
  else
    v4 = v3 | 0x800;
  *(_DWORD *)(result + 4) = v4;
  return result;
}


// Function: sub_803389C @ 0x0803389C
_DWORD *__fastcall sub_803389C(_DWORD *result, unsigned int a2, unsigned int a3, int a4)
{
  if ( a2 < 0xA )
    result[4] = (a4 << (3 * a2)) | result[4] & ~(7 << (3 * a2));
  else
    result[3] = (a4 << (3 * (a2 - 10))) | result[3] & ~(7 << (3 * (a2 - 10)));
  if ( a3 >= 7 )
  {
    if ( a3 >= 0xD )
      result[11] = (a2 << (5 * (a3 - 13))) | result[11] & ~(31 << (5 * (a3 - 13)));
    else
      result[12] = (a2 << (5 * (a3 - 7))) | result[12] & ~(31 << (5 * (a3 - 7)));
  }
  else
  {
    result[13] = (a2 << (5 * (a3 - 1))) | result[13] & ~(31 << (5 * (a3 - 1)));
  }
  return result;
}


// Function: sub_8033924 @ 0x08033924
int __fastcall sub_8033924(char *a1)
{
  char v1; // r3
  int v2; // r2
  int v3; // r0
  int v4; // r2
  int result; // r0

  v1 = *a1;
  v2 = (unsigned __int8)*a1;
  if ( a1[3] )
  {
    NVIC_IPR0[v2] = 16
                  * ((0xFu >> ((unsigned __int16)(1792 - (SCB_AIRCR & 0x700)) >> 8)) & a1[2]
                   | (a1[1] << (4 - ((unsigned __int16)(1792 - (SCB_AIRCR & 0x700)) >> 8))));
    v3 = (unsigned __int8)*a1;
    v4 = v3 >> 5;
    result = 1 << (v3 & 0x1F);
    NVIC_ISER0[v4] = result;
  }
  else
  {
    result = v2 >> 5;
    NVIC_ICER0[v2 >> 5] = 1 << (v1 & 0x1F);
  }
  return result;
}


// Function: sub_8033990 @ 0x08033990
unsigned int sub_8033990()
{
  int v0; // r0
  int v1; // r0
  int v2; // r0
  int v3; // r0
  void *v4; // r2
  int v5; // r0
  char v6; // r0
  int v7; // r0
  void *v8; // r2
  char *v9; // r2
  int v10; // r0
  int v11; // r0
  char v12; // r0
  char v13; // r0
  int v14; // r1
  char v15; // r0
  int v16; // r1
  int v17; // r1
  int v18; // r1
  int v19; // r3
  char v20; // r0
  bool v21; // zf
  int v22; // r0
  int v23; // r0
  int v24; // r0
  int v25; // r0
  int v26; // r0
  int v27; // r0
  int v28; // r0
  int v29; // r0
  int v30; // r0
  bool v31; // zf
  bool v32; // zf
  char v33; // r2
  unsigned int v34; // r0
  unsigned int result; // r0
  int v36; // [sp+8h] [bp-30h] BYREF
  char v37[4]; // [sp+Ch] [bp-2Ch] BYREF
  char *v38; // [sp+10h] [bp-28h]
  char v39; // [sp+14h] [bp-24h]
  char v40; // [sp+15h] [bp-23h]
  char v41; // [sp+16h] [bp-22h]
  int v42; // [sp+18h] [bp-20h] BYREF
  int v43; // [sp+1Ch] [bp-1Ch] BYREF
  char *v44; // [sp+20h] [bp-18h] BYREF

  v36 = 0;
  v42 = 0;
  sub_8030648(&v43, 3u);
  if ( byte_2000106B < 0 )
    sub_803C078(0, 0, &unk_804AB08, 0);
  v0 = ((unsigned __int8)byte_2000106B >> 4) & 7;
  if ( (unsigned int)(v0 - 1) <= 3 )
    sub_803C078(0, 10, (char *)&unk_804ABB0 + 8 * v0 - 8, 0);
  sub_802EC0C(0x1Cu, 0);
  if ( (byte_20001095 & 8) != 0 )
  {
    v36 = 1900616;
    *(_WORD *)((char *)&v42 + 1) = word_20001096;
    LOBYTE(v42) = (byte_20001095 & 2) != 0;
    HIBYTE(v42) = (byte_20001095 & 4) != 0;
    sub_803AC68(&v36, &v42);
  }
  v1 = (unsigned __int8)byte_2000107E >> 5;
  if ( (unsigned int)(v1 - 1) <= 4 )
    sub_803C078(75, 10, (char *)&unk_804B39C + 8 * v1 - 8, 0);
  if ( byte_20001095 < 0 )
  {
    v2 = ((unsigned __int8)byte_20001095 >> 4) & 7;
    if ( (unsigned int)(v2 - 1) <= 3 )
    {
      v36 = 253427815;
      v44 = (char *)&unk_804B550 + 8 * v2 - 8;
      ((void (__fastcall *)(int *, int, _DWORD, char **, _DWORD, _DWORD))sub_803AA9A)(&v36, 42, 0, &v44, 0, 0);
    }
  }
  if ( (byte_2000106B & 8) != 0 )
    sub_803C078(133, 0, &unk_804ABD4, 0);
  if ( (byte_2000109A & 0x20) != 0 )
    sub_803C078(139, 0, &unk_804AC14, 0);
  v3 = (unsigned __int8)byte_2000109A >> 6;
  if ( v3 == 1 )
  {
    v4 = &unk_804ABF4;
  }
  else
  {
    if ( v3 != 2 )
      goto LABEL_21;
    v4 = &unk_804ABFC;
  }
  sub_803C078(153, 0, v4, 0);
LABEL_21:
  v5 = ((unsigned __int8)byte_2000106B >> 1) & 3;
  if ( (unsigned int)(v5 - 1) <= 1 )
    sub_803C078(163, 0, (char *)&unk_804AC2C + 8 * v5 - 8, 0);
  LOWORD(v36) = 173;
  BYTE2(v36) = 11;
  v37[0] = 2;
  sub_802FD28((int)&byte_20001079, 4);
  v39 = v6;
  v38 = &byte_20001079;
  v40 = 0;
  v41 = 0;
  sub_803B280(&v36, v37, (unsigned __int8)byte_2000107D, 0);
  v7 = ((unsigned __int8)byte_2000106D >> 5) & 3;
  if ( v7 == 1 )
  {
    if ( byte_200010AB != 5 || (byte_2000107E & 1) != 0 )
      v8 = &unk_804AF04;
    else
      v8 = &unk_804AF14;
    goto LABEL_34;
  }
  if ( v7 == 2 )
  {
    if ( byte_200010AB != 5 || (byte_2000107E & 1) != 0 )
      v8 = &unk_804AF0C;
    else
      v8 = &unk_804AF1C;
LABEL_34:
    sub_803C078(185, 20, v8, 0);
  }
  if ( byte_2000106D < 0 )
  {
    v9 = (char *)&unk_804AE7C;
LABEL_45:
    sub_803C078(136, 10, v9, 0);
    goto LABEL_46;
  }
  if ( (byte_20001095 & 1) != 0 )
    sub_803C078(172, 10, &unk_804B674, 0);
  v10 = byte_2000106C & 0x1F;
  if ( (unsigned int)(v10 - 1) <= 7 )
    sub_803C078(153, 10, (char *)&unk_804ADBC + 8 * v10 - 8, 0);
  if ( (byte_2000106C & 0x20) != 0 )
    sub_803C078(146, 10, &unk_804AC84, 0);
  v11 = (unsigned __int8)byte_2000106C >> 6;
  if ( (unsigned int)(v11 - 1) <= 2 )
  {
    v9 = (char *)&unk_804AC60 + 8 * v11 - 8;
    goto LABEL_45;
  }
LABEL_46:
  if ( byte_200010A4 )
  {
    v37[0] = 5;
    LOWORD(v36) = 5177;
    BYTE2(v36) = 47;
    v40 = 2;
    sub_802FD28((int)&unk_200010A5, 4);
    v39 = v12;
    v38 = (char *)&unk_200010A5;
    sub_803A5D4(&v36, v37, 0);
    LOWORD(v36) = 5224;
    BYTE2(v36) = 26;
    v40 = 0;
    sub_802FD28((int)&unk_200010A9, 2);
    v39 = v13;
    v38 = (char *)&unk_200010A9;
    sub_803A5D4(&v36, v37, 0);
  }
  else
  {
    sub_802FD28((int)&unk_2000109B, 9);
    v39 = v15;
    v38 = (char *)&unk_2000109B;
    v40 = 0;
    v41 = 2;
    if ( (byte_20001099 & 8) != 0 )
      v16 = 128;
    else
      v16 = 8;
    if ( (byte_20001099 & 0x10) != 0 )
      v17 = v16 | 0x100;
    else
      v17 = v16 | 8;
    if ( (byte_20001099 & 0x20) != 0 )
      v18 = v17 | 0x20;
    else
      v18 = v17 | 0x10;
    if ( (byte_20001099 & 0x40) != 0 )
      v19 = v18 | 0x40;
    else
      v19 = v18 | 0x10;
    if ( byte_200010E1 == 2 || (byte_2000107E & 1) != 0 )
    {
      LOWORD(v36) = 5403;
      v20 = 2;
    }
    else
    {
      LOWORD(v36) = 5376;
      v20 = 0;
    }
    v37[0] = v20;
    sub_803AF92(&v36, v37, 0, v19);
  }
  v21 = byte_200010E1 == 0;
  if ( byte_200010E1 )
    v21 = byte_200010DC == 10;
  if ( v21 )
  {
    v22 = ((unsigned __int8)byte_2000106D >> 3) & 3;
    if ( (unsigned int)(v22 - 1) <= 2 )
      sub_803C078(0, 48, (char *)&unk_804AF84 + 8 * v22 - 8, 0);
    v23 = byte_2000106D & 7;
    if ( (unsigned int)(v23 - 1) <= 3 )
      sub_803C078(36, 48, (char *)&unk_804B02C + 8 * v23 - 8, 0);
    v24 = (unsigned __int8)byte_2000106E >> 5;
    if ( (unsigned int)(v24 - 1) <= 3 )
      sub_803C078(74, 48, (char *)&unk_804B0FC + 8 * v24 - 8, 0);
    v25 = ((unsigned __int8)byte_2000107F >> 3) & 3;
    if ( (unsigned int)(v25 - 1) <= 1 )
      sub_803C078(122, 48, (char *)&unk_804B6AC + 8 * v25 - 8, 0);
    if ( (byte_2000106E & 1) != 0 )
      sub_803C078(151, 48, &unk_804B234, 0);
    sub_802F180(167, 0x30u);
    if ( byte_20001075 < 0 )
      sub_803C078(0, 58, &unk_804B278, 0);
    if ( (byte_20001075 & 0x40) != 0 )
      sub_803C078(31, 58, &unk_804B29C, 0);
    if ( (byte_20001075 & 0x20) != 0 )
      sub_803C078(47, 58, &unk_804B2C4, 0);
    v26 = ((unsigned __int8)byte_20001075 >> 3) & 3;
    if ( (unsigned int)(v26 - 1) <= 1 )
      sub_803C078(64, 58, (char *)&unk_804B314 + 8 * v26 - 8, 0);
    if ( (byte_2000106E & 8) != 0 )
      sub_803C078(83, 58, &unk_804B180, 0);
    if ( (byte_2000106E & 0x10) != 0 )
      sub_803C078(110, 58, &unk_804B144, 0);
    v27 = ((unsigned __int8)byte_2000106E >> 1) & 3;
    if ( (unsigned int)(v27 - 1) <= 2 )
      sub_803C078(131, 58, (char *)&unk_804B20C + 8 * v27 - 8, 0);
    if ( byte_200010DC != 10 )
    {
      LOWORD(v36) = 17664;
      LOWORD(v43) = word_20001076;
      BYTE2(v43) = byte_20001078;
      sub_803B380(&v36, &v43, byte_20001075 & 7);
    }
    v28 = (unsigned __int8)byte_2000107F >> 5;
    if ( v28 != 4 )
    {
      if ( (unsigned int)(v28 - 1) <= 2 )
        sub_803C078(173, 58, (char *)&unk_804B418 + 8 * v28 - 8, 0);
      v29 = ((unsigned __int8)byte_2000107E >> 1) & 3;
      if ( (unsigned int)(v29 - 1) <= 1 )
        sub_803C078(144, 74, (char *)&unk_804B460 + 8 * v29 - 8, 0);
    }
    v30 = ((unsigned __int8)byte_2000107F >> 1) & 3;
    if ( (unsigned int)(v30 - 1) <= 1 )
      sub_803C078(159, 74, (char *)&unk_804D290 + 8 * v30 - 8, 0);
    sub_802F270(170, 0x44u);
  }
  v31 = byte_200010E1 == 0;
  if ( byte_200010E1 )
  {
    v14 = (unsigned __int8)byte_200010DC;
    v31 = byte_200010DC == 10;
  }
  if ( v31 )
    goto LABEL_111;
  v32 = v14 == 1;
  if ( v14 != 1 )
    v32 = v14 == 2;
  if ( v32 || byte_200010E1 != 2 && v14 == 17 )
  {
LABEL_111:
    if ( (byte_2000107E & 1) != 0 )
      sub_802F2E2(58, 35);
  }
  if ( byte_200010AB == 1 )
  {
    sub_802FBE8(0x1Eu, 2u, 38, 11, 1);
    v33 = 42;
    v34 = 28;
  }
  else
  {
    if ( byte_200010AB != 2 )
      goto LABEL_118;
    sub_802FBE8(0x69u, 2u, 23, 11, 1);
    v33 = 27;
    v34 = 103;
  }
  sub_802F002(v34, 0, v33, 15);
LABEL_118:
  result = (unsigned __int8)byte_200010A4;
  if ( !byte_200010A4 )
  {
    if ( byte_200010E1 == 2 || (byte_2000107E & 1) != 0 )
    {
      result = (unsigned __int8)byte_200010AB;
      switch ( byte_200010AB )
      {
        case 3:
          return sub_802FBE8(0x1Au, 0x14u, 48, 14, 1);
        case 4:
          return sub_802FBE8(0x4Cu, 0x14u, 48, 14, 1);
        case 5:
          return sub_802FBE8(0x7Eu, 0x14u, 48, 14, 1);
      }
    }
    else
    {
      result = (unsigned __int8)byte_200010AB;
      switch ( byte_200010AB )
      {
        case 3:
          return sub_802FBE8(0, 0x14u, 64, 28, 1);
        case 4:
          return sub_802FBE8(0x46u, 0x14u, 65, 28, 1);
        case 5:
          if ( (((unsigned __int8)byte_2000106D >> 5) & 3) != 0 )
          {
            sub_802FBE8(0x8Du, 0x14u, 44, 28, 1);
            return sub_802FBE8(0xB9u, 0x1Du, 15, 19, 1);
          }
          else
          {
            return sub_802FBE8(0x8Du, 0x14u, 59, 28, 1);
          }
      }
    }
  }
  return result;
}


// Function: sub_8034050 @ 0x08034050
int sub_8034050()
{
  int v0; // r0
  int v1; // r1
  unsigned int v2; // r2
  int v3; // r0
  int v4; // r0
  void *v5; // r2
  int v6; // r0
  void *v7; // r2
  int v8; // r0
  int v9; // r1
  int v10; // r0
  void *v11; // r2
  int v12; // r0
  char v13; // r0
  int v14; // r0
  int v15; // r0
  int v16; // r0
  int v17; // r0
  int result; // r0
  char v19; // [sp+8h] [bp-28h] BYREF
  char v20; // [sp+9h] [bp-27h]
  char v21; // [sp+Ah] [bp-26h]
  char v22; // [sp+Bh] [bp-25h]
  char *v23; // [sp+Ch] [bp-24h] BYREF
  _BYTE v24[4]; // [sp+10h] [bp-20h] BYREF
  char v25[4]; // [sp+14h] [bp-1Ch] BYREF
  char *v26; // [sp+18h] [bp-18h]
  char v27; // [sp+1Ch] [bp-14h]
  char v28; // [sp+1Dh] [bp-13h]
  char v29; // [sp+1Eh] [bp-12h]

  if ( byte_2000106B < 0 )
    sub_803C078(0, 0, &unk_804AB08, 0);
  v0 = ((unsigned __int8)byte_2000106B >> 4) & 7;
  if ( (unsigned int)(v0 - 1) <= 3 )
    sub_803C078(0, 10, (char *)&unk_804ABB0 + 8 * v0 - 8, 0);
  if ( byte_20001073 < 0 )
  {
    if ( byte_20001074 == 1 )
      v1 = 41;
    else
      v1 = 42;
    v19 = 28;
    v20 = 0;
    v21 = 42;
    v22 = 15;
    v2 = ((unsigned __int8)byte_20001073 >> 5) & 3;
    if ( !v2 )
    {
      if ( (byte_20001073 & 8) != 0 )
      {
        v3 = 134409552;
      }
      else
      {
        if ( (byte_20001073 & 0x10) == 0 )
        {
          sub_803A48C(&v19, v1, (unsigned __int8)byte_20001073 << 28);
          goto LABEL_25;
        }
        v3 = 134409560;
      }
      goto LABEL_24;
    }
    if ( v2 == 2 )
    {
      if ( (byte_20001073 & 8) != 0 )
      {
        v3 = 134409544;
      }
      else if ( (byte_20001073 & 0x10) != 0 )
      {
        v3 = 134409536;
      }
      else
      {
        v3 = 134409528;
      }
      goto LABEL_24;
    }
    if ( v2 < 2 )
    {
      v3 = 134409504;
LABEL_24:
      v23 = (char *)v3;
      ((void (__fastcall *)(char *, int, _DWORD, char **, _DWORD, _DWORD))sub_803AA9A)(&v19, v1, 0, &v23, 0, 0);
    }
  }
LABEL_25:
  v4 = (unsigned __int8)byte_2000106D >> 6;
  if ( v4 == 1 )
  {
    v5 = &unk_804B214;
LABEL_30:
    sub_803C078(75, 0, v5, 0);
    goto LABEL_31;
  }
  if ( v4 == 2 )
  {
    v5 = &unk_804B21C;
    goto LABEL_30;
  }
LABEL_31:
  v6 = ((unsigned __int8)byte_2000106D >> 4) & 3;
  if ( v6 == 1 )
  {
    v7 = &unk_804B3B4;
  }
  else
  {
    if ( v6 != 2 )
      goto LABEL_37;
    v7 = &unk_804B3BC;
  }
  sub_803C078(75, 10, v7, 0);
LABEL_37:
  if ( (byte_20001073 & 4) != 0 )
  {
    v8 = byte_20001073 & 3;
    if ( (unsigned int)(v8 - 1) <= 2 )
    {
      v19 = 103;
      v20 = 0;
      v21 = 27;
      v22 = 15;
      v23 = (char *)&unk_804B550 + 8 * v8 - 8;
      if ( byte_20001074 == 2 )
        v9 = 41;
      else
        v9 = 42;
      ((void (__fastcall *)(char *, int, _DWORD, char **, _DWORD, _DWORD))sub_803AA9A)(&v19, v9, 0, &v23, 0, 0);
    }
  }
  if ( (byte_2000106B & 8) != 0 )
    sub_803C078(133, 0, &unk_804ABD4, 0);
  if ( (byte_2000106D & 2) != 0 )
    sub_803C078(139, 0, &unk_804AC14, 0);
  v10 = ((unsigned __int8)byte_2000106D >> 2) & 3;
  if ( v10 == 1 )
  {
    v11 = &unk_804ABF4;
  }
  else
  {
    if ( v10 != 2 )
      goto LABEL_52;
    v11 = &unk_804ABFC;
  }
  sub_803C078(153, 0, v11, 0);
LABEL_52:
  v12 = ((unsigned __int8)byte_2000106B >> 1) & 3;
  if ( (unsigned int)(v12 - 1) <= 1 )
    sub_803C078(163, 0, (char *)&unk_804AC2C + 8 * v12 - 8, 0);
  v19 = -83;
  v20 = 0;
  v21 = 11;
  v25[0] = 2;
  sub_802FD28((int)&byte_20001075, 4);
  v27 = v13;
  v26 = &byte_20001075;
  v28 = 0;
  v29 = 0;
  sub_803B280(&v19, v25, (unsigned __int8)byte_20001079, 0);
  v14 = (unsigned __int8)byte_2000106C >> 6;
  if ( (unsigned int)(v14 - 1) <= 2 )
    sub_803C078(136, 10, (char *)&unk_804AC60 + 8 * v14 - 8, 0);
  if ( (byte_2000106C & 0x20) != 0 )
    sub_803C078(146, 10, &unk_804AC84, 0);
  v15 = byte_2000106C & 0x1F;
  if ( (unsigned int)(v15 - 1) <= 3 )
    sub_803C078(153, 10, (char *)&unk_804ADBC + 8 * v15 + 24, 0);
  v16 = (unsigned __int8)byte_2000106E << 24;
  if ( byte_2000106E < 0 )
    v16 = sub_803C078(185, 10, &unk_804AF04, 0);
  sub_803BDA6(v16);
  if ( byte_200010DC != 10 )
  {
    v19 = 0;
    v20 = 69;
    v24[0] = byte_20001070;
    v24[1] = byte_20001071;
    v24[2] = byte_20001072;
    sub_803B380(&v19, v24, (unsigned __int8)byte_2000106F >> 5);
  }
  if ( (byte_2000106E & 0x40) != 0 )
    sub_803C078(143, 67, &unk_804AF84, 0);
  v17 = ((unsigned __int8)byte_2000106E >> 3) & 7;
  if ( (unsigned int)(v17 - 1) <= 3 )
    sub_803C078(167, 67, (char *)&unk_804B02C + 8 * v17 - 8, 0);
  if ( (byte_2000106E & 4) != 0 )
    sub_803C078(137, 77, &unk_804B2C4, 0);
  if ( (byte_2000106E & 2) != 0 )
    sub_803C078(154, 77, &unk_804B180, 0);
  result = (unsigned __int8)byte_2000106E << 31;
  if ( (byte_2000106E & 1) != 0 )
    return sub_803C078(181, 77, &unk_804B144, 0);
  return result;
}


// Function: sub_80343B4 @ 0x080343B4
unsigned int sub_80343B4()
{
  int v0; // r1
  int v1; // r1
  int v2; // r1
  int v3; // r5
  unsigned __int8 v4; // r0
  const char *v5; // r0
  unsigned int result; // r0
  unsigned int v7; // r1
  int v8; // [sp+Ch] [bp-1Ch] BYREF
  char v9; // [sp+10h] [bp-18h] BYREF
  char *v10; // [sp+14h] [bp-14h]
  unsigned __int8 v11; // [sp+18h] [bp-10h]
  char v12; // [sp+19h] [bp-Fh]
  char v13; // [sp+1Ah] [bp-Eh]

  sub_802EEAC(0, 0x16u, 200);
  sub_802EEAC(0, 0x30u, 148);
  sub_802EEAC(0, 0x4Au, 148);
  sub_802EEAC(0, 0x64u, 148);
  sub_802EEAC(0, 0x7Fu, 200);
  sub_802F0FA(0, 0x16u, 106);
  sub_802F0FA(0x31u, 0x16u, 106);
  sub_802F0FA(0x62u, 0x16u, 106);
  sub_802F0FA(0x93u, 0x16u, 106);
  sub_802F0FA(0xC7u, 0x16u, 106);
  v9 = 3;
  v12 = 1;
  v13 = 0;
  LOWORD(v8) = 7681;
  strcpy((char *)&v8 + 2, "0");
  v11 = 1;
  v10 = (char *)&unk_8034678;
  sub_803A5D4(&v8, &v9, 0);
  LOWORD(v8) = 7730;
  BYTE2(v8) = 48;
  v11 = 1;
  v10 = (char *)&unk_803467C;
  sub_803A5D4(&v8, &v9, 0);
  LOWORD(v8) = 7779;
  BYTE2(v8) = 48;
  v11 = 1;
  v10 = (char *)&unk_8034680;
  sub_803A5D4(&v8, &v9, 0);
  LOBYTE(v8) = 1;
  qmemcpy((char *)&v8 + 1, "80", 2);
  v11 = 1;
  v10 = (char *)&unk_8034684;
  sub_803A5D4(&v8, &v9, 0);
  qmemcpy(&v8, "280", 3);
  v11 = 1;
  v10 = (char *)&unk_8034854;
  sub_803A5D4(&v8, &v9, 0);
  qmemcpy(&v8, "c80", 3);
  v11 = 1;
  v10 = (char *)&unk_8034858;
  sub_803A5D4(&v8, &v9, 0);
  LOBYTE(v8) = 1;
  qmemcpy((char *)&v8 + 1, "R0", 2);
  v11 = 1;
  v10 = (char *)&unk_803485C;
  sub_803A5D4(&v8, &v9, 0);
  qmemcpy(&v8, "2R0", 3);
  v11 = 1;
  v10 = (char *)&unk_8034864;
  sub_803A5D4(&v8, &v9, 0);
  qmemcpy(&v8, "cR0", 3);
  v11 = 1;
  v10 = (char *)&unk_803486C;
  sub_803A5D4(&v8, &v9, 0);
  qmemcpy(&v8, "2l0", 3);
  v11 = 1;
  v10 = (char *)&unk_8034874;
  sub_803A5D4(&v8, &v9, 0);
  LOWORD(v8) = 25857;
  sub_803C078(1, 101, &unk_804D398, 0);
  qmemcpy(&v8, "cl0", 3);
  v11 = 2;
  v10 = (char *)&unk_8034878;
  sub_803A5D4(&v8, &v9, 0);
  if ( (byte_2000106B & 0x10) != 0 )
    v0 = 128;
  else
    v0 = 8;
  if ( (byte_2000106B & 0x20) != 0 )
    v1 = v0 | 0x100;
  else
    v1 = v0 | 8;
  if ( (byte_2000106B & 0x40) != 0 )
    v2 = v1 | 0x20;
  else
    v2 = v1 | 0x10;
  if ( byte_2000106B < 0 )
    v3 = v2 | 0x40;
  else
    v3 = v2 | 0x10;
  LOWORD(v8) = 813;
  v9 = 1;
  sub_802FD28((int)&byte_2000106C, 9);
  v11 = v4;
  v10 = &byte_2000106C;
  v12 = 0;
  v13 = 2;
  sub_803AF92(&v8, &v9, 0, v3);
  if ( byte_20001075 )
  {
    v11 = 6;
    v5 = (const char *)&unk_80348DC;
  }
  else
  {
    v11 = 5;
    v5 = "SPLIT";
  }
  v10 = (char *)v5;
  sub_803C09A(150, 24, 47, 24, v5, v11);
  sub_803C09A(150, 50, 47, 24, "MEMO", 4);
  sub_803C09A(150, 76, 47, 24, &unk_8034880, 3);
  sub_803C0DE(150, 102, 47, 24, &unk_804BDCC, 14, 5);
  result = (unsigned __int8)word_20001076;
  switch ( (unsigned __int8)word_20001076 )
  {
    case 1u:
      return sub_802FBE8(1u, 0x17u, 48, 25, 1);
    case 2u:
      return sub_802FBE8(0x32u, 0x17u, 48, 25, 1);
    case 3u:
      return sub_802FBE8(0x63u, 0x17u, 48, 25, 1);
    case 4u:
      return sub_802FBE8(1u, 0x31u, 48, 25, 1);
    case 5u:
      return sub_802FBE8(0x32u, 0x31u, 48, 25, 1);
    case 6u:
      return sub_802FBE8(0x63u, 0x31u, 48, 25, 1);
    case 7u:
      return sub_802FBE8(1u, 0x4Bu, 48, 25, 1);
    case 8u:
      return sub_802FBE8(0x32u, 0x4Bu, 48, 25, 1);
    case 9u:
      return sub_802FBE8(0x63u, 0x4Bu, 48, 25, 1);
    case 0xBu:
      return sub_802FBE8(1u, 0x65u, 48, 26, 1);
    case 0xAu:
      return sub_802FBE8(0x32u, 0x65u, 48, 26, 1);
    case 0xCu:
      return sub_802FBE8(0x63u, 0x65u, 48, 26, 1);
    case 0xDu:
      sub_802FBE8(0x98u, 0x1Au, 43, 20, 1);
      v7 = 24;
      break;
    case 0xEu:
      sub_802FBE8(0x98u, 0x34u, 43, 20, 1);
      v7 = 50;
      break;
    case 0xFu:
      sub_802FBE8(0x98u, 0x4Eu, 43, 20, 1);
      v7 = 76;
      break;
    case 0x10u:
      sub_802FBE8(0x98u, 0x68u, 43, 20, 1);
      v7 = 102;
      break;
    default:
      return result;
  }
  return (unsigned int)sub_802F002(0x96u, v7, 47, 24);
}


// Function: sub_80348F4 @ 0x080348F4
unsigned int sub_80348F4()
{
  int v0; // r2
  const char *v1; // r1
  int v2; // r1
  int v3; // r1
  int v4; // r1
  int v5; // r5
  char v6; // r0
  unsigned int result; // r0
  unsigned int v8; // r1
  int v9; // [sp+Ch] [bp-34h] BYREF
  char v10; // [sp+10h] [bp-30h] BYREF
  char *v11; // [sp+14h] [bp-2Ch]
  char v12; // [sp+18h] [bp-28h]
  char v13; // [sp+19h] [bp-27h]
  char v14; // [sp+1Ah] [bp-26h]
  _DWORD v15[9]; // [sp+1Ch] [bp-24h] BYREF

  sub_802EEAC(0, 0x16u, 200);
  sub_802EEAC(0, 0x30u, 200);
  sub_802EEAC(0, 0x4Au, 148);
  sub_802EEAC(0, 0x64u, 148);
  sub_802EEAC(0, 0x7Fu, 200);
  sub_802F0FA(0, 0x16u, 106);
  sub_802F0FA(0x31u, 0x16u, 106);
  sub_802F0FA(0x62u, 0x16u, 106);
  sub_802F0FA(0x93u, 0x16u, 106);
  sub_802F0FA(0xC7u, 0x16u, 106);
  v10 = 3;
  v13 = 1;
  v14 = 0;
  LOWORD(v9) = 7681;
  strcpy((char *)&v9 + 2, "0");
  v11 = (char *)&loc_8034BE4;
  v12 = 3;
  sub_803A5D4(&v9, &v10, 0);
  LOWORD(v9) = 7730;
  BYTE2(v9) = 48;
  v11 = (char *)&loc_8034BE8;
  v12 = 3;
  sub_803A5D4(&v9, &v10, 0);
  LOWORD(v9) = 7779;
  BYTE2(v9) = 48;
  v11 = (char *)&loc_8034BEC;
  v12 = 1;
  sub_803A5D4(&v9, &v10, 0);
  LOBYTE(v9) = 1;
  qmemcpy((char *)&v9 + 1, "80", 2);
  v11 = (char *)&loc_8034BF0;
  v12 = 2;
  sub_803A5D4(&v9, &v10, 0);
  qmemcpy(&v9, "280", 3);
  v11 = (char *)&loc_8034BF4;
  v12 = 2;
  sub_803A5D4(&v9, &v10, 0);
  qmemcpy(&v9, "c80", 3);
  v11 = (char *)&loc_8034BF8;
  v12 = 2;
  sub_803A5D4(&v9, &v10, 0);
  LOBYTE(v9) = 1;
  qmemcpy((char *)&v9 + 1, "R0", 2);
  v11 = (char *)&loc_8034BFC;
  v12 = 2;
  sub_803A5D4(&v9, &v10, 0);
  qmemcpy(&v9, "2R0", 3);
  v11 = (char *)&loc_8034C00;
  v12 = 2;
  sub_803A5D4(&v9, &v10, 0);
  qmemcpy(&v9, "cR0", 3);
  v11 = (char *)&loc_8034C04;
  v12 = 2;
  sub_803A5D4(&v9, &v10, 0);
  LOBYTE(v9) = 1;
  qmemcpy((char *)&v9 + 1, "l0", 2);
  v11 = (char *)&loc_8034C08;
  v12 = 2;
  sub_803A5D4(&v9, &v10, 0);
  qmemcpy(&v9, "2l0", 3);
  v11 = (char *)&loc_8034C0C;
  v12 = 3;
  sub_803A5D4(&v9, &v10, 0);
  qmemcpy(&v9, "cl0", 3);
  v11 = (char *)&unk_8034E88;
  v12 = 3;
  sub_803A5D4(&v9, &v10, 0);
  LOWORD(v9) = 7828;
  BYTE2(v9) = 51;
  v11 = "GENE";
  v12 = 4;
  sub_803A5D4(&v9, &v10, 0);
  sub_8030648(v15, 0x14u);
  switch ( (unsigned __int8)byte_2000106B >> 3 )
  {
    case 1:
      v15[0] = 4346700;
      if ( (byte_2000106B & 4) != 0 )
        goto LABEL_4;
      goto LABEL_18;
    case 2:
      v15[0] = 4346709;
      if ( (byte_2000106B & 4) != 0 )
LABEL_4:
        sub_80306FE(v15, "-D");
      goto LABEL_18;
    case 3:
      v0 = 3;
      v1 = (const char *)&unk_8034EA4;
      goto LABEL_16;
    case 4:
      v0 = 5;
      v1 = "CW-R";
      goto LABEL_16;
    case 5:
      v0 = 5;
      v1 = "RTTY";
      goto LABEL_16;
    case 6:
      v0 = 7;
      v1 = "RTTY-R";
      goto LABEL_16;
    case 7:
      v1 = (const char *)&unk_8034E9C;
      if ( (byte_2000106B & 4) != 0 )
        goto LABEL_10;
      v0 = 3;
      goto LABEL_16;
    case 8:
      v1 = (const char *)&unk_8034EA0;
      if ( (byte_2000106B & 4) != 0 )
      {
LABEL_10:
        ((void (__fastcall *)(_DWORD *, const char *, int))loc_80306A8)(v15, v1, 3);
        sub_80306FE(v15, "-D");
      }
      else
      {
        v0 = 3;
LABEL_16:
        ((void (__fastcall *)(_DWORD *, const char *, int))loc_80306A8)(v15, v1, v0);
      }
LABEL_18:
      LOWORD(v9) = 258;
      v10 = 2;
      v12 = 20;
      v11 = (char *)v15;
      v13 = 0;
      v14 = 0;
      sub_803A5D4(&v9, &v10, 1);
      if ( (byte_2000106C & 0x40) != 0 )
        sub_803C078(82, 0, &unk_804BCBC, 0);
      if ( byte_2000106C < 0 )
        sub_803C078(135, 0, &unk_804BCBC, 0);
      if ( (byte_2000106C & 0x10) != 0 )
        v2 = 128;
      else
        v2 = 8;
      if ( (byte_2000106C & 0x20) != 0 )
        v3 = v2 | 0x100;
      else
        v3 = v2 | 8;
      if ( (byte_2000106C & 0x40) != 0 )
        v4 = v3 | 0x20;
      else
        v4 = v3 | 0x10;
      if ( byte_2000106C < 0 )
        v5 = v4 | 0x40;
      else
        v5 = v4 | 0x10;
      LOWORD(v9) = 813;
      v10 = 1;
      sub_802FD28((int)&byte_2000106D, 9);
      v12 = v6;
      v11 = &byte_2000106D;
      v13 = 0;
      v14 = 2;
      sub_803AF92(&v9, &v10, 0, v5);
      sub_803C09A(150, 76, 47, 24, "F-INP", 5);
      sub_803C0DE(150, 102, 47, 24, &unk_804BDCC, 14, 5);
      result = (unsigned __int8)word_20001076;
      switch ( (unsigned __int8)word_20001076 )
      {
        case 1u:
          return sub_802FBE8(1u, 0x17u, 48, 25, 1);
        case 2u:
          return sub_802FBE8(0x32u, 0x17u, 48, 25, 1);
        case 3u:
          return sub_802FBE8(0x63u, 0x17u, 48, 25, 1);
        case 4u:
          return sub_802FBE8(1u, 0x31u, 48, 25, 1);
        case 5u:
          return sub_802FBE8(0x32u, 0x31u, 48, 25, 1);
        case 6u:
          return sub_802FBE8(0x63u, 0x31u, 48, 25, 1);
        case 7u:
          return sub_802FBE8(1u, 0x4Bu, 48, 25, 1);
        case 8u:
          return sub_802FBE8(0x32u, 0x4Bu, 48, 25, 1);
        case 9u:
          return sub_802FBE8(0x63u, 0x4Bu, 48, 25, 1);
        case 0xAu:
          return sub_802FBE8(1u, 0x65u, 48, 26, 1);
        case 0xBu:
          return sub_802FBE8(0x32u, 0x65u, 48, 26, 1);
        case 0xCu:
          return sub_802FBE8(0x63u, 0x65u, 48, 26, 1);
        case 0xDu:
          return sub_802FBE8(0x94u, 0x17u, 51, 25, 1);
        case 0xEu:
          sub_802FBE8(0x98u, 0x4Eu, 43, 20, 1);
          v8 = 76;
          break;
        case 0xFu:
          sub_802FBE8(0x98u, 0x68u, 43, 20, 1);
          v8 = 102;
          break;
        default:
          return result;
      }
      return (unsigned int)sub_802F002(0x96u, v8, 47, 24);
    case 9:
      v15[0] = 5064279;
      goto LABEL_18;
    case 0xA:
      v0 = 3;
      v1 = (const char *)&unk_8034E8C;
      goto LABEL_16;
    default:
      goto LABEL_18;
  }
}


// Function: sub_8034ED4 @ 0x08034ED4
unsigned __int8 *sub_8034ED4()
{
  unsigned __int16 v0; // r1
  int v1; // r1
  int v2; // r0
  char *v3; // r6
  bool v4; // zf
  bool v5; // zf
  bool v6; // zf
  bool v7; // zf
  unsigned __int8 *result; // r0
  char v9; // r3
  unsigned int v10; // r1
  int v11; // [sp+0h] [bp-98h]
  int v12; // [sp+4h] [bp-94h]
  unsigned __int8 v13; // [sp+8h] [bp-90h] BYREF
  _BYTE v14[3]; // [sp+9h] [bp-8Fh] BYREF
  _BYTE v15[4]; // [sp+Ch] [bp-8Ch] BYREF
  _DWORD v16[34]; // [sp+10h] [bp-88h] BYREF

  sub_80404A6(v14, 0, &v13);
  v0 = (unsigned __int8)byte_2000106E + ((unsigned __int8)byte_2000106F << 8);
  if ( (unsigned __int16)((unsigned __int8)byte_2000106B + ((unsigned __int8)byte_2000106C << 8)) < 0xADu )
  {
    v3 = (char *)&unk_805B75C + 5120 * (unsigned __int8)byte_2000106C + 20 * (unsigned __int8)byte_2000106B;
    v12 = (unsigned __int8)v3[1];
    v11 = v0;
    v1 = v14[0];
    v2 = *(_DWORD *)&v3[8 * v13 + 4];
  }
  else
  {
    v12 = 1;
    v11 = v0;
    v1 = v14[0];
    v2 = *((_DWORD *)&unk_805B75C + 2 * v13 + 861);
  }
  sub_80401BC(v2, v1, 2);
  sub_8030688(v16, (int *)&byte_2000106B, 0x6Fu);
  v15[0] = 0;
  v15[1] = 15;
  v15[2] = -91;
  v15[3] = 113;
  sub_803BD58(v15, 1, v13, v16, v11, v12);
  sub_8040234(
    (unsigned __int16)((unsigned __int8)byte_20001070 + ((unsigned __int8)byte_20001071 << 8)),
    (unsigned __int16)((unsigned __int8)byte_2000106E + ((unsigned __int8)byte_2000106F << 8)));
  v4 = byte_200010D9 == 1;
  if ( byte_200010D9 != 1 )
    v4 = byte_200010D8 == 1;
  if ( v4 )
    sub_802FBE8(1u, 0x10u, 163, 27, 1);
  v5 = byte_200010D9 == 2;
  if ( byte_200010D9 != 2 )
    v5 = byte_200010D8 == 2;
  if ( v5 )
    sub_802FBE8(1u, 0x2Cu, 163, 27, 1);
  v6 = byte_200010D9 == 3;
  if ( byte_200010D9 != 3 )
    v6 = byte_200010D8 == 3;
  if ( v6 )
    sub_802FBE8(1u, 0x48u, 163, 27, 1);
  v7 = byte_200010D9 == 4;
  if ( byte_200010D9 != 4 )
    v7 = byte_200010D8 == 4;
  if ( v7 )
    sub_802FBE8(1u, 0x64u, 163, 27, 1);
  result = (unsigned __int8 *)(unsigned __int8)byte_200010D9;
  switch ( byte_200010D9 )
  {
    case 5:
      sub_802FBE8(0xADu, 0x11u, 25, 35, 1);
      v9 = 39;
      v10 = 15;
      break;
    case 6:
      sub_802FBE8(0xADu, 0x3Du, 25, 35, 1);
      v9 = 39;
      v10 = 59;
      break;
    case 7:
      sub_802FBE8(0xADu, 0x6Bu, 25, 19, 1);
      v9 = 23;
      v10 = 105;
      break;
    default:
      return result;
  }
  return sub_802F002(0xABu, v10, 29, v9);
}


// Function: sub_8035074 @ 0x08035074
unsigned __int8 *sub_8035074()
{
  unsigned __int16 v0; // r1
  int v1; // r1
  int v2; // r0
  char *v3; // r5
  bool v4; // zf
  bool v5; // zf
  bool v6; // zf
  bool v7; // zf
  unsigned __int8 *result; // r0
  char v9; // r3
  unsigned int v10; // r1
  int v11; // [sp+0h] [bp-30h]
  int v12; // [sp+4h] [bp-2Ch]
  unsigned __int8 v13; // [sp+8h] [bp-28h] BYREF
  _BYTE v14[3]; // [sp+9h] [bp-27h] BYREF
  _BYTE v15[4]; // [sp+Ch] [bp-24h] BYREF
  _DWORD v16[8]; // [sp+10h] [bp-20h] BYREF

  sub_80404A6(v14, 0, &v13);
  v0 = (unsigned __int8)byte_2000106D + ((unsigned __int8)byte_2000106E << 8);
  if ( (unsigned __int16)((unsigned __int8)byte_2000106B + ((unsigned __int8)byte_2000106C << 8)) < 0x104u )
  {
    v3 = (char *)&unk_80559A4 + 0x2000 * (unsigned __int8)byte_2000106C + 32 * (unsigned __int8)byte_2000106B;
    v12 = (unsigned __int8)v3[6];
    v11 = v0;
    v1 = v14[0];
    v2 = *(_DWORD *)&v3[8 * v13 + 12];
  }
  else
  {
    v12 = *((unsigned __int8 *)&unk_80559A4 + 8294);
    v11 = v0;
    v1 = v14[0];
    v2 = *((_DWORD *)&unk_80559A4 + 2 * v13 + 2075);
  }
  sub_80401BC(v2, v1, 1);
  sub_8030688(v16, (int *)&byte_2000106B, 0xCu);
  v15[0] = 0;
  v15[1] = 15;
  v15[2] = -91;
  v15[3] = 113;
  sub_803BD58(v15, 2, v13, v16, v11, v12);
  sub_8040234(
    (unsigned __int16)((unsigned __int8)byte_2000106F + ((unsigned __int8)byte_20001070 << 8)),
    (unsigned __int16)((unsigned __int8)byte_2000106D + ((unsigned __int8)byte_2000106E << 8)));
  v4 = (unsigned __int8)word_20001076 == 1;
  if ( (unsigned __int8)word_20001076 != 1 )
    v4 = byte_20001075 == 1;
  if ( v4 )
    sub_802FBE8(6u, 0x10u, 158, 27, 1);
  v5 = (unsigned __int8)word_20001076 == 2;
  if ( (unsigned __int8)word_20001076 != 2 )
    v5 = byte_20001075 == 2;
  if ( v5 )
    sub_802FBE8(6u, 0x2Cu, 158, 27, 1);
  v6 = (unsigned __int8)word_20001076 == 3;
  if ( (unsigned __int8)word_20001076 != 3 )
    v6 = byte_20001075 == 3;
  if ( v6 )
    sub_802FBE8(6u, 0x48u, 158, 27, 1);
  v7 = (unsigned __int8)word_20001076 == 4;
  if ( (unsigned __int8)word_20001076 != 4 )
    v7 = byte_20001075 == 4;
  if ( v7 )
    sub_802FBE8(6u, 0x64u, 158, 27, 1);
  result = (unsigned __int8 *)(unsigned __int8)word_20001076;
  switch ( (unsigned __int8)word_20001076 )
  {
    case 5u:
      sub_802FBE8(0xADu, 0x11u, 25, 35, 1);
      v9 = 39;
      v10 = 15;
      break;
    case 6u:
      sub_802FBE8(0xADu, 0x3Du, 25, 35, 1);
      v9 = 39;
      v10 = 59;
      break;
    case 7u:
      sub_802FBE8(0xADu, 0x6Bu, 25, 19, 1);
      v9 = 23;
      v10 = 105;
      break;
    default:
      return result;
  }
  return sub_802F002(0xABu, v10, 29, v9);
}


// Function: sub_803520E @ 0x0803520E
unsigned __int8 *sub_803520E()
{
  int v0; // r0
  int v1; // r2
  char v2; // r0
  unsigned __int8 *result; // r0
  char v4; // r2
  unsigned int v5; // r1
  unsigned int v6; // r0
  unsigned __int8 v7; // [sp+6Ch] [bp-2Ch] BYREF
  _BYTE v8[3]; // [sp+6Dh] [bp-2Bh] BYREF
  char v9; // [sp+70h] [bp-28h] BYREF
  char v10; // [sp+71h] [bp-27h]
  char v11; // [sp+72h] [bp-26h]
  char v12; // [sp+73h] [bp-25h]
  char v13[4]; // [sp+74h] [bp-24h] BYREF
  char *v14; // [sp+78h] [bp-20h]
  char v15; // [sp+7Ch] [bp-1Ch]
  char v16; // [sp+7Dh] [bp-1Bh]
  char v17; // [sp+7Eh] [bp-1Ah]

  sub_80404A6(&v7, 0, v8);
  if ( (unsigned __int16)((unsigned __int8)byte_2000106B + ((unsigned __int8)byte_2000106C << 8)) < 0x104u )
    v0 = *((_DWORD *)&unk_80559A4
         + 2048 * (unsigned __int8)byte_2000106C
         + 8 * (unsigned __int8)byte_2000106B
         + 2 * v8[0]
         + 3);
  else
    v0 = *((_DWORD *)&unk_80559A4 + 2 * v8[0] + 2075);
  sub_80401BC(v0, v7, 0);
  sub_802F0FA(0, 0xEu, 114);
  sub_802EEAC(1u, 0x7Fu, 198);
  sub_802F0FA(0xC7u, 0xEu, 114);
  sub_803C0DE(3, 49, 38, 24, &unk_804CEFC, 2, 6);
  v9 = 69;
  v10 = 53;
  v11 = 62;
  v12 = 16;
  sub_803A48C(&v9, 38, v1);
  v9 = 70;
  v10 = 55;
  v11 = 60;
  v12 = 12;
  v13[0] = 3;
  v16 = 1;
  v17 = 0;
  sub_802FD28((int)&byte_2000106D, 7);
  v15 = v2;
  v14 = &byte_2000106D;
  sub_803A5D4(&v9, v13, 1);
  sub_803C0DE(159, 49, 38, 24, &unk_804CEF4, 2, 6);
  sub_803C0DE(166, 101, 31, 24, &unk_804BDCC, 6, 5);
  result = (unsigned __int8 *)(unsigned __int8)byte_20001074;
  switch ( byte_20001074 )
  {
    case 2:
      sub_802FBE8(5u, 0x33u, 34, 20, 1);
      v4 = 38;
      v5 = 49;
      v6 = 3;
      break;
    case 1:
      sub_802FBE8(0xA1u, 0x33u, 34, 20, 1);
      v4 = 38;
      v5 = 49;
      v6 = 159;
      break;
    case 4:
      sub_802FBE8(0xA8u, 0x67u, 27, 20, 1);
      v4 = 31;
      v5 = 101;
      v6 = 166;
      break;
    default:
      return result;
  }
  return sub_802F002(v6, v5, v4, 24);
}


// Function: sub_8035E50 @ 0x08035E50
unsigned __int8 *sub_8035E50()
{
  unsigned __int16 v0; // r1
  int v1; // r1
  int v2; // r0
  char *v3; // r6
  bool v4; // zf
  bool v5; // zf
  bool v6; // zf
  bool v7; // zf
  unsigned __int8 *result; // r0
  char v9; // r3
  unsigned int v10; // r1
  int v11; // [sp+78h] [bp-78h]
  int v12; // [sp+7Ch] [bp-74h]
  unsigned __int8 v13; // [sp+80h] [bp-70h] BYREF
  _BYTE v14[3]; // [sp+81h] [bp-6Fh] BYREF
  _BYTE v15[4]; // [sp+84h] [bp-6Ch] BYREF
  _DWORD v16[26]; // [sp+88h] [bp-68h] BYREF

  sub_80404A6(v14, 0, &v13);
  v0 = (unsigned __int8)byte_2000106D + ((unsigned __int8)byte_2000106E << 8);
  if ( (unsigned __int16)((unsigned __int8)byte_2000106B + ((unsigned __int8)byte_2000106C << 8)) < 0x104u )
  {
    v3 = (char *)&unk_80559A4 + 0x2000 * (unsigned __int8)byte_2000106C + 32 * (unsigned __int8)byte_2000106B;
    v12 = (unsigned __int8)v3[6];
    v11 = v0;
    v1 = v14[0];
    v2 = *(_DWORD *)&v3[8 * v13 + 12];
  }
  else
  {
    v12 = *((unsigned __int8 *)&unk_80559A4 + 8294);
    v11 = v0;
    v1 = v14[0];
    v2 = *((_DWORD *)&unk_80559A4 + 2 * v13 + 2075);
  }
  sub_80401BC(v2, v1, 1);
  sub_8030688(v16, (int *)&byte_2000106B, 0x54u);
  v15[0] = 0;
  v15[1] = 15;
  v15[2] = -91;
  v15[3] = 113;
  sub_803BD58(v15, 8, v13, v16, v11, v12);
  sub_8040234(
    (unsigned __int16)((unsigned __int8)byte_2000106F + ((unsigned __int8)byte_20001070 << 8)),
    (unsigned __int16)((unsigned __int8)byte_2000106D + ((unsigned __int8)byte_2000106E << 8)));
  v4 = byte_200010BE == 1;
  if ( byte_200010BE != 1 )
    v4 = byte_200010BD == 1;
  if ( v4 )
    sub_802FBE8(6u, 0x10u, 158, 27, 1);
  v5 = byte_200010BE == 2;
  if ( byte_200010BE != 2 )
    v5 = byte_200010BD == 2;
  if ( v5 )
    sub_802FBE8(6u, 0x2Cu, 158, 27, 1);
  v6 = byte_200010BE == 3;
  if ( byte_200010BE != 3 )
    v6 = byte_200010BD == 3;
  if ( v6 )
    sub_802FBE8(6u, 0x48u, 158, 27, 1);
  v7 = byte_200010BE == 4;
  if ( byte_200010BE != 4 )
    v7 = byte_200010BD == 4;
  if ( v7 )
    sub_802FBE8(6u, 0x64u, 158, 27, 1);
  result = (unsigned __int8 *)(unsigned __int8)byte_200010BE;
  switch ( byte_200010BE )
  {
    case 5:
      sub_802FBE8(0xADu, 0x11u, 25, 35, 1);
      v9 = 39;
      v10 = 15;
      break;
    case 6:
      sub_802FBE8(0xADu, 0x3Du, 25, 35, 1);
      v9 = 39;
      v10 = 59;
      break;
    case 7:
      sub_802FBE8(0xADu, 0x6Bu, 25, 19, 1);
      v9 = 23;
      v10 = 105;
      break;
    default:
      return result;
  }
  return sub_802F002(0xABu, v10, 29, v9);
}


// Function: sub_8036142 @ 0x08036142
unsigned __int8 *sub_8036142()
{
  int v0; // r0
  unsigned __int8 **v1; // r5
  char v2; // r6
  int v3; // r7
  unsigned __int8 **v4; // r8
  char v5; // r9
  int v6; // r10
  unsigned __int8 *v7; // r11
  unsigned __int8 *result; // r0
  char v9; // [sp+220h] [bp-5Ch] BYREF
  char v10; // [sp+221h] [bp-5Bh]
  char v11; // [sp+222h] [bp-5Ah]
  char v12; // [sp+223h] [bp-59h]
  unsigned __int8 v13; // [sp+224h] [bp-58h] BYREF
  _BYTE v14[3]; // [sp+225h] [bp-57h] BYREF
  unsigned __int8 v15[4]; // [sp+228h] [bp-54h] BYREF
  unsigned __int8 *v16; // [sp+22Ch] [bp-50h]
  unsigned __int8 v17; // [sp+230h] [bp-4Ch]
  char v18; // [sp+231h] [bp-4Bh]
  char v19; // [sp+232h] [bp-4Ah]
  _DWORD v20[9]; // [sp+234h] [bp-48h] BYREF

  v20[0] = loc_8036390;
  v20[1] = loc_8036394;
  v20[2] = loc_8036398;
  v20[3] = loc_803639C;
  v20[4] = loc_80363A0;
  v20[5] = loc_80363A4;
  v20[6] = loc_80363A8;
  v20[7] = loc_80363AC;
  sub_80404A6(&v13, 0, v14);
  if ( (unsigned __int16)((unsigned __int8)byte_2000106B + ((unsigned __int8)byte_2000106C << 8)) < 0x104u )
    v0 = *((_DWORD *)&unk_80559A4
         + 2048 * (unsigned __int8)byte_2000106C
         + 8 * (unsigned __int8)byte_2000106B
         + 2 * v14[0]
         + 3);
  else
    v0 = *((_DWORD *)&unk_80559A4 + 2 * v14[0] + 2075);
  sub_80401BC(v0, v13, 0);
  sub_802F0FA(0, 0xFu, 113);
  sub_802F0FA(0x54u, 0xFu, 113);
  sub_802F0FA(0xA8u, 0xFu, 113);
  sub_802EEAC(0, 0xFu, 169);
  sub_802EEAC(0, 0x2Bu, 169);
  sub_802EEAC(0, 0x47u, 169);
  sub_802EEAC(0, 0x63u, 169);
  sub_802EEAC(0, 0x7Fu, 169);
  v1 = (unsigned __int8 **)v20;
  v2 = 24;
  v3 = 4;
  do
  {
    v4 = v1;
    v5 = 28;
    v6 = 2;
    do
    {
      v7 = *v4;
      if ( *v4 )
      {
        v9 = v5;
        v10 = v2;
        v12 = 12;
        v15[0] = 3;
        v18 = 0;
        v19 = 0;
        v17 = (unsigned __int8)sub_803071C(v7);
        v16 = v7;
        v11 = sub_802FD88(v15[0], (int)v7, v17, 0, 0);
        sub_803A5D4(&v9, v15, 0);
      }
      v5 += 84;
      ++v4;
      --v6;
    }
    while ( v6 );
    v2 += 28;
    v1 += 2;
    --v3;
  }
  while ( v3 );
  v9 = 5;
  v10 = 20;
  v11 = 19;
  v12 = 19;
  sub_8040120(&v9, (unsigned __int8)byte_2000106D >> 7, byte_2000106E == 1);
  v9 = 89;
  v10 = 20;
  sub_8040120(&v9, ((unsigned __int8)byte_2000106D >> 3) & 1, byte_2000106E == 5);
  v9 = 5;
  v10 = 48;
  sub_8040120(&v9, ((unsigned __int8)byte_2000106D >> 6) & 1, byte_2000106E == 2);
  v9 = 89;
  v10 = 48;
  sub_8040120(&v9, ((unsigned __int8)byte_2000106D >> 2) & 1, byte_2000106E == 6);
  v9 = 5;
  v10 = 76;
  sub_8040120(&v9, ((unsigned __int8)byte_2000106D >> 5) & 1, byte_2000106E == 3);
  v9 = 5;
  v10 = 104;
  sub_8040120(&v9, ((unsigned __int8)byte_2000106D >> 4) & 1, byte_2000106E == 4);
  sub_803C0DE(171, 105, 29, 23, &unk_804BDCC, 5, 4);
  result = (unsigned __int8 *)(unsigned __int8)byte_2000106E;
  if ( byte_2000106E == 7 )
  {
    sub_802FBE8(0xADu, 0x6Bu, 25, 19, 1);
    return sub_802F002(0xABu, 0x69u, 29, 23);
  }
  return result;
}


// Function: sub_8039CD4 @ 0x08039CD4
int sub_8039CD4()
{
  const char *v0; // r0
  char v1; // r0
  char v2; // r0
  char v3; // r0
  char *v4; // r0
  int (*v5)(); // r0
  char v7; // [sp+0h] [bp-20h] BYREF
  char v8; // [sp+1h] [bp-1Fh]
  char v9; // [sp+2h] [bp-1Eh]
  char v10[4]; // [sp+4h] [bp-1Ch] BYREF
  char *v11; // [sp+8h] [bp-18h]
  char v12; // [sp+Ch] [bp-14h]
  char v13; // [sp+Dh] [bp-13h]
  char v14; // [sp+Eh] [bp-12h]
  char v15; // [sp+10h] [bp-10h] BYREF

  sub_80404A6(0, 0, &v15);
  v14 = 0;
  if ( byte_2000106B == 1 )
  {
    v12 = 3;
    v0 = (const char *)sub_8039EAC;
  }
  else if ( byte_2000106B == 2 )
  {
    v12 = 8;
    v0 = "RF Power";
  }
  else if ( v15 == 1 )
  {
    v12 = 9;
    v0 = (const char *)&unk_803A46C;
  }
  else
  {
    v12 = 14;
    v0 = "Auto Power OFF";
  }
  v11 = (char *)v0;
  v7 = 0;
  v8 = 41;
  v9 = -56;
  v13 = 1;
  v10[0] = 4;
  sub_803A5D4(&v7, v10, 0);
  v14 = 0;
  if ( byte_2000106B == 1 )
  {
    v7 = 0;
    v8 = 68;
    v9 = -56;
    v13 = 1;
    v10[0] = 4;
    sub_802FD28((int)&byte_2000106C, 7);
    v12 = v1;
    v11 = &byte_2000106C;
    return sub_803A5D4(&v7, v10, 0);
  }
  if ( byte_2000106B == 2 )
  {
    v7 = 0;
    v8 = 68;
    v9 = -56;
    v13 = 1;
    v10[0] = 4;
    sub_802FD28((int)&byte_2000106C, 4);
    v12 = v2;
    v11 = &byte_2000106C;
    return sub_803A5D4(&v7, v10, 0);
  }
  if ( v15 == 1 )
    v3 = 78;
  else
    v3 = 70;
  v7 = v3;
  v8 = 68;
  v9 = 27;
  v13 = 2;
  v10[0] = 4;
  if ( byte_2000106C == 1 )
  {
    v12 = 2;
    v4 = (char *)&unk_803A10C;
LABEL_27:
    v11 = v4;
    sub_803A5D4(&v7, v10, 0);
    goto LABEL_28;
  }
  if ( byte_2000106C )
  {
    if ( byte_2000106C == 3 )
    {
      v12 = 2;
      v4 = (char *)&unk_803A114;
    }
    else if ( (unsigned __int8)byte_2000106C >= 3u )
    {
      if ( byte_2000106C != 4 )
        goto LABEL_28;
      v12 = 3;
      v4 = (char *)&unk_803A118;
    }
    else
    {
      v12 = 2;
      v4 = (char *)&unk_803A110;
    }
    goto LABEL_27;
  }
LABEL_28:
  v13 = 0;
  if ( v15 == 1 )
  {
    v7 = 105;
    v8 = 71;
    v9 = 12;
    v10[0] = 7;
    v12 = 2;
    v5 = (int (*)())&unk_803A124;
  }
  else
  {
    v7 = 97;
    v8 = 68;
    v9 = 28;
    v10[0] = 4;
    v12 = 3;
    v5 = sub_803A128;
  }
  v11 = (char *)v5;
  return sub_803A5D4(&v7, v10, 0);
}


// Function: sub_8039EAC @ 0x08039EAC
int __fastcall sub_8039EAC(int a1)
{
  return sub_8039EB0(a1, loc_8039FF8);
}


// Function: sub_8039EB0 @ 0x08039EB0
unsigned __int8 *sub_8039EB0()
{
  int v0; // r0
  char v1; // r0
  char v2; // r0
  char v3; // r0
  char v4; // r0
  char v5; // r0
  unsigned __int8 *result; // r0
  int v7; // [sp+Ch] [bp-24h] BYREF
  unsigned __int8 v8; // [sp+10h] [bp-20h] BYREF
  _BYTE v9[3]; // [sp+11h] [bp-1Fh] BYREF
  int v10; // [sp+14h] [bp-1Ch] BYREF
  void *v11; // [sp+18h] [bp-18h]
  int v12; // [sp+1Ch] [bp-14h]

  v7 = 0;
  v10 = 0;
  v11 = 0;
  v12 = 0;
  sub_80404A6(&v8, 0, v9);
  if ( (unsigned __int16)((unsigned __int8)byte_20001156 + ((unsigned __int8)byte_20001157 << 8)) < 0xADu )
    v0 = *((_DWORD *)&unk_805B75C
         + 1280 * (unsigned __int8)byte_20001157
         + 5 * (unsigned __int8)byte_20001156
         + 2 * v9[0]
         + 1);
  else
    v0 = *((_DWORD *)&unk_805B75C + 2 * v9[0] + 861);
  sub_80401BC(v0, v8, 0);
  sub_802F0FA(0, 0xEu, 114);
  sub_802EEAC(1u, 0x7Fu, 198);
  sub_802F0FA(0xC7u, 0xEu, 114);
  v7 = 202972809;
  LOBYTE(v10) = 3;
  LOWORD(v12) = 3;
  v11 = &unk_803A2D0;
  sub_803A5D4(&v7, &v10, 0);
  v1 = sub_802FD88(3, (int)v11, 3, 0, 0);
  LOBYTE(v7) = v1 + v7;
  BYTE2(v7) = 6;
  LOBYTE(v10) = 7;
  LOWORD(v12) = 1;
  v11 = &unk_803A2D8;
  sub_803A5D4(&v7, &v10, 0);
  v7 = 202383017;
  BYTE1(v12) = 0;
  LOBYTE(v10) = 3;
  sub_802FD28((int)&unk_2000120C, 2);
  LOBYTE(v12) = v2;
  v11 = &unk_2000120C;
  sub_803A5D4(&v7, &v10, 0);
  v7 = 205141887;
  BYTE1(v12) = 2;
  LOBYTE(v10) = 3;
  sub_802FD28((int)&unk_2000120E, 8);
  LOBYTE(v12) = v3;
  v11 = &unk_2000120E;
  sub_803A5D4(&v7, &v10, 0);
  v7 = 205670007;
  BYTE1(v12) = 2;
  LOBYTE(v10) = 7;
  sub_802FD28((int)&unk_20001216, 10);
  LOBYTE(v12) = v4;
  v11 = &unk_20001216;
  sub_803A5D4(&v7, &v10, 0);
  v7 = 205673847;
  BYTE1(v12) = 2;
  LOBYTE(v10) = 7;
  sub_802FD28((int)&unk_20001220, 11);
  LOBYTE(v12) = v5;
  v11 = &unk_20001220;
  sub_803A5D4(&v7, &v10, 0);
  sub_8030348(7u, 0x13u);
  sub_803C0DE(166, 101, 31, 24, &unk_804BDCC, 6, 5);
  result = (unsigned __int8 *)(unsigned __int8)byte_2000122B;
  if ( byte_2000122B == 2 )
  {
    sub_802FBE8(0xA8u, 0x67u, 27, 20, 1);
    return sub_802F002(0xA6u, 0x65u, 31, 24);
  }
  return result;
}


// Function: sub_803A128 @ 0x0803A128
int sub_803A128()
{
  return sub_803A12C();
}


// Function: sub_803A12C @ 0x0803A12C
unsigned __int8 *sub_803A12C()
{
  int v0; // r0
  int v1; // r2
  char v2; // r0
  int v3; // r6
  _DWORD *v4; // r8
  int v5; // r0
  unsigned int v6; // r0
  unsigned __int8 *result; // r0
  char v8; // r3
  unsigned int v9; // r1
  unsigned __int8 v10; // [sp+8h] [bp-30h] BYREF
  char v11; // [sp+9h] [bp-2Fh] BYREF
  _BYTE v12[2]; // [sp+Ah] [bp-2Eh] BYREF
  int v13; // [sp+Ch] [bp-2Ch] BYREF
  int v14; // [sp+10h] [bp-28h] BYREF
  char *v15; // [sp+14h] [bp-24h]
  int v16; // [sp+18h] [bp-20h]

  v13 = 0;
  v14 = 0;
  v15 = 0;
  v16 = 0;
  sub_80404A6(&v10, 0, v12);
  if ( (unsigned __int16)((unsigned __int8)byte_20001156 + ((unsigned __int8)byte_20001157 << 8)) < 0xADu )
    v0 = *((_DWORD *)&unk_805B75C
         + 1280 * (unsigned __int8)byte_20001157
         + 5 * (unsigned __int8)byte_20001156
         + 2 * v12[0]
         + 1);
  else
    v0 = *((_DWORD *)&unk_805B75C + 2 * v12[0] + 861);
  sub_80401BC(v0, v10, 1);
  v13 = 1906642688;
  sub_803A48C(&v13, 38, v1);
  v13 = 211555076;
  BYTE1(v16) = 0;
  if ( byte_2000115A )
    v2 = 3;
  else
    v2 = 7;
  LOBYTE(v14) = v2;
  v3 = 0;
  v4 = &dword_20001044;
  do
  {
    BYTE1(v13) = (HIBYTE(v13) + 2) * v3 + 19;
    sub_802FD28((int)v4 + 279, 26);
    LOBYTE(v16) = v5;
    if ( v5 )
    {
      v6 = sub_802FD88((unsigned __int8)v14, (int)v4 + 279, v5, 0, 0);
      if ( BYTE2(v13) < v6 )
      {
        sub_802FD88((unsigned __int8)v14, (int)v4 + 279, (unsigned __int8)v16, BYTE2(v13), (int)&v11);
        LOBYTE(v16) = v11;
      }
      v15 = (char *)v4 + 279;
      sub_803A5D4(&v13, &v14, 0);
    }
    ++v3;
    v4 = (_DWORD *)((char *)v4 + 26);
  }
  while ( v3 < 7 );
  sub_8040234((unsigned __int8)byte_20001159, (unsigned __int8)byte_20001158);
  result = (unsigned __int8 *)(unsigned __int8)byte_20001211;
  switch ( byte_20001211 )
  {
    case 2:
      sub_802FBE8(0xADu, 0x11u, 25, 35, 1);
      v8 = 39;
      v9 = 15;
      break;
    case 3:
      sub_802FBE8(0xADu, 0x3Du, 25, 35, 1);
      v8 = 39;
      v9 = 59;
      break;
    case 4:
      sub_802FBE8(0xADu, 0x6Bu, 25, 19, 1);
      v8 = 23;
      v9 = 105;
      break;
    default:
      return result;
  }
  return sub_802F002(0xABu, v9, 29, v8);
}


// Function: sub_803A2E0 @ 0x0803A2E0
int __fastcall sub_803A2E0(unsigned __int8 *a1, int a2, int a3, int a4, unsigned __int8 a5, unsigned __int8 a6)
{
  int v9; // r7
  int result; // r0
  int v11; // r11
  int v12; // r5
  unsigned __int8 *v13; // r0
  unsigned __int8 v14; // r0
  char *v15; // r5
  char v16[8]; // [sp+8h] [bp-30h] BYREF
  int v17; // [sp+10h] [bp-28h]

  v17 = a4;
  *(_WORD *)v16 = *(_WORD *)"  ";
  v9 = 0;
  result = (unsigned __int8)a4;
  if ( (_BYTE)a4 )
  {
    do
    {
      v11 = 1;
      v12 = v9 + a3;
      v13 = (unsigned __int8 *)(v9 + a3);
      if ( a5 == a6 + v9 )
      {
        if ( sub_8030650(v13) == 1 )
        {
          v11 = 2;
          v16[0] = *(_BYTE *)(v9 + a3);
          v16[1] = *(_BYTE *)(v12 + 1);
        }
        else
        {
          v16[0] = *(_BYTE *)(v9 + a3);
        }
        v14 = sub_802FD88(a2, (int)v16, v11, 0, 0);
        if ( byte_2000106E == 1 )
        {
          sub_802FBE8(*a1, (unsigned __int8)(a1[3] + a1[1]), v14, 2, 1);
        }
        else if ( byte_2000106E == 2 )
        {
          sub_802FBE8(*a1, (unsigned __int8)(a1[1] - 1), v14, (unsigned __int8)(a1[3] + 2), 0);
        }
      }
      else if ( sub_8030650(v13) == 1 )
      {
        v11 = 2;
        sub_802FD88(a2, v9 + a3, 2, 0, 0);
        v16[0] = *(_BYTE *)(v9 + a3);
        v16[1] = *(_BYTE *)(v12 + 1);
      }
      else
      {
        sub_802FD88(a2, v9 + a3, 1, 0, 0);
        v16[0] = *(_BYTE *)(v9 + a3);
      }
      sub_8004BA0(a2, v16, v11, a1, a1[1], 0);
      v15 = (char *)&unk_20001C00 + 2 * v9;
      if ( v11 == 2 )
      {
        v15[1] = sub_802FD88(a2, (int)v16, 2, 0, 0);
        *((_BYTE *)&unk_20001C00 + 2 * v9) = v16[0];
        v15[3] = 0;
        v15[2] = v16[1];
        LOBYTE(v9) = v9 + 1;
      }
      else
      {
        v15[1] = sub_802FD88(a2, (int)v16, v11, 0, 0);
        *((_BYTE *)&unk_20001C00 + 2 * v9) = v16[0];
      }
      v9 = (unsigned __int8)(v9 + 1);
      result = (unsigned __int8)v17;
    }
    while ( v9 < (unsigned __int8)v17 );
  }
  return result;
}


// Function: sub_803A48C @ 0x0803A48C
unsigned int __fastcall sub_803A48C(unsigned __int8 *a1, int a2, int a3, int a4)
{
  char v5; // r5
  bool v6; // zf
  int v7; // r6
  int v8; // r3
  unsigned int v9; // r2
  unsigned int v10; // r1
  int v12; // [sp+0h] [bp-18h]

  v12 = a4;
  v5 = a2;
  v6 = a1 == 0;
  if ( a1 )
    v6 = a2 == 0;
  if ( !v6 )
  {
    if ( (a2 & 3) == 1 )
    {
      if ( (a2 & 4) != 0 )
        sub_802FBE8(*a1, a1[1], a1[2], a1[3], 1);
      v7 = 0;
    }
    else
    {
      sub_803005E(*a1, a1[1], a1[2], a1[3]);
      v7 = 1;
    }
    if ( (v5 & 0x20) != 0 )
    {
      if ( (v5 & 8) != 0 )
      {
        if ( (v5 & 2) == 0 )
        {
          sub_802FBE8(
            (unsigned __int8)(*a1 + 1),
            (unsigned __int8)(a1[1] + 1),
            (unsigned __int8)(a1[2] - 2),
            (unsigned __int8)(a1[3] - 2),
            v7);
          sub_802EEAC((unsigned __int8)(*a1 + 2), a1[1], (unsigned __int8)(a1[2] - 4));
          sub_802EEAC((unsigned __int8)(*a1 + 2), (unsigned __int8)(a1[3] + a1[1] - 1), (unsigned __int8)(a1[2] - 4));
          sub_802F0FA(*a1, (unsigned __int8)(a1[1] + 2), (unsigned __int8)(a1[3] - 4));
          return sub_802F0FA(
                   (unsigned __int8)(a1[2] + *a1 - 1),
                   (unsigned __int8)(a1[1] + 2),
                   (unsigned __int8)(a1[3] - 4));
        }
        v8 = v7;
        v9 = a1[1];
        v10 = *a1;
        goto LABEL_18;
      }
      if ( (v5 & 4) == 0 )
      {
        v8 = v7;
        v9 = a1[1];
        v10 = *a1;
LABEL_18:
        sub_8004596(134410448, v10, v9, v8);
        sub_8004596(134410456, (unsigned __int8)(a1[2] + *a1 - 4), a1[1], v7);
        sub_8004596(134410464, (unsigned __int8)(a1[2] + *a1 - 4), (unsigned __int8)(a1[3] + a1[1] - 4), v7);
        sub_8004596(134410472, *a1, (unsigned __int8)(a1[3] + a1[1] - 4), v7);
        return sub_803A9DA(a1, v7, v12);
      }
      if ( (v5 & 2) != 0 )
        return sub_803A99A(a1, v12);
    }
  }
  return v12;
}


// Function: sub_803A5D4 @ 0x0803A5D4
unsigned int __fastcall sub_803A5D4(unsigned __int8 *a1, unsigned __int8 *a2, char a3)
{
  unsigned int result; // r0
  bool v7; // zf
  int v8; // r0
  int v9; // r0
  int v10; // r1
  int v11; // r0
  char v12; // [sp+8h] [bp-18h] BYREF

  result = 0;
  v12 = 0;
  v7 = a1 == 0;
  if ( a1 )
    v7 = a2 == 0;
  if ( !v7 )
  {
    v8 = a2[9];
    if ( v8 == 1 )
    {
      v11 = sub_802FD88(*a2, *((_DWORD *)a2 + 1), a2[8], 0, 0);
      v10 = *a1;
      if ( (unsigned int)(v11 + v10) < 0xC9 )
      {
        v9 = v10 + (a1[2] >> 1) - (v11 >> 1);
        goto LABEL_12;
      }
    }
    else
    {
      if ( v8 != 2 )
      {
        LOBYTE(v9) = *a1;
        goto LABEL_12;
      }
      v9 = sub_802FD88(*a2, *((_DWORD *)a2 + 1), a2[8], 0, 0);
      v10 = *a1;
      if ( (unsigned int)(v9 + v10) < 0xC9 )
      {
        LOBYTE(v9) = a1[2] + v10 - v9;
LABEL_12:
        v12 = v9;
        return sub_8004BA0(*a2, *((char **)a2 + 1), a2[8], &v12, a1[1], a3);
      }
    }
    v12 = v10;
    return sub_8004BA0(*a2, *((char **)a2 + 1), a2[8], &v12, a1[1], a3);
  }
  return result;
}


// Function: sub_803A65E @ 0x0803A65E
void __fastcall sub_803A65E(unsigned __int8 *a1, unsigned __int8 *a2, char a3, unsigned int a4, unsigned __int8 a5)
{
  bool v9; // zf
  int v10; // r0
  int v11; // r0
  int v12; // r1
  unsigned __int8 v13[28]; // [sp+14h] [bp-1Ch] BYREF

  v13[0] = 0;
  v9 = a1 == 0;
  if ( a1 )
    v9 = a2 == 0;
  if ( v9 )
LABEL_12:
    JUMPOUT(0x803F88A);
  v10 = a2[9];
  if ( v10 == 1 )
  {
    v11 = *a1 + (a1[2] >> 1) - ((unsigned int)sub_802FD88(*a2, *((_DWORD *)a2 + 1), a2[8], 0, 0) >> 1);
  }
  else
  {
    if ( v10 != 2 )
    {
LABEL_10:
      LOBYTE(v11) = *a1;
      goto LABEL_11;
    }
    v11 = sub_802FD88(*a2, *((_DWORD *)a2 + 1), a2[8], 0, 0);
    v12 = a1[2];
    if ( v12 < v11 )
    {
      a2[9] = 0;
      goto LABEL_10;
    }
    LOBYTE(v11) = v12 + *a1 - v11;
  }
LABEL_11:
  v13[0] = v11;
  sub_80050A6(*a2, *((char **)a2 + 1), a2[8], v13, a1[1], a4, a5, a1[2], a3);
  goto LABEL_12;
}


// Function: sub_803A6F0 @ 0x0803A6F0
void __fastcall sub_803A6F0(int a1, char *a2, char *a3, int a4, unsigned int a5, unsigned __int8 a6)
{
  bool v6; // zf
  unsigned __int8 v7[4]; // [sp+10h] [bp-28h] BYREF
  int v8; // [sp+14h] [bp-24h] BYREF
  char v9; // [sp+18h] [bp-20h]
  char v10; // [sp+19h] [bp-1Fh]
  int v11; // [sp+1Ch] [bp-1Ch] BYREF
  char v12; // [sp+20h] [bp-18h]
  char v13; // [sp+21h] [bp-17h]

  v7[0] = 0;
  v6 = a1 == 0;
  if ( a1 )
    v6 = a2 == 0;
  if ( !v6 )
  {
    if ( a3 )
    {
      v7[0] = *(_BYTE *)a1;
      v11 = *((_DWORD *)a2 + 1);
      v13 = a2[8];
      v12 = *a2;
      v8 = *((_DWORD *)a3 + 1);
      v10 = a3[8];
      v9 = *a3;
      sub_8004FE4(&v11, (int)&v8, v7, *(char *)(a1 + 1), a5, a6, *(unsigned __int8 *)(a1 + 2), a4);
    }
  }
}


// Function: sub_803A74A @ 0x0803A74A
unsigned __int8 *__fastcall sub_803A74A(unsigned __int8 *a1, int *a2, int a3, int a4)
{
  bool v4; // zf

  v4 = a1 == 0;
  if ( a1 )
    v4 = a2 == 0;
  if ( v4 )
    return (unsigned __int8 *)a4;
  else
    return sub_8004596(*a2, *a1, a1[1], a3);
}


// Function: sub_803A76A @ 0x0803A76A
int __fastcall sub_803A76A(char *a1, unsigned __int8 *a2, int a3, char a4)
{
  int v6; // r6
  int result; // r0
  unsigned __int8 v9; // r7
  char v10; // r9
  bool v11; // zf
  char *v12; // r10
  bool v13; // zf
  unsigned __int8 v14; // [sp+8h] [bp-28h] BYREF

  v6 = a3;
  result = 0;
  v14 = 0;
  v9 = a2[8];
  v10 = *a1;
  v11 = a1 == 0;
  if ( a1 )
    v11 = a2 == 0;
  if ( !v11 )
  {
    v12 = (char *)*((_DWORD *)a2 + 1);
    v13 = v12 == 0;
    if ( v12 )
      v13 = a3 == 0;
    if ( !v13 )
    {
      do
      {
        sub_802FD88(*a2, (int)v12, a2[8], (unsigned __int8)a1[2], (int)&v14);
        LOBYTE(result) = v14;
        if ( v9 <= (unsigned int)v14 )
          LOBYTE(result) = v9;
        v14 = result;
        result = (unsigned __int8)result;
        if ( !(_BYTE)result )
          break;
        sub_8004BA0(*a2, v12, v14, a1, a1[1], 0);
        *a1 = v10;
        a1[1] += a1[3] + a4;
        result = v14;
        v12 += v14;
        v9 -= v14;
        --v6;
      }
      while ( v6 );
    }
  }
  return result;
}


// Function: sub_803A7F6 @ 0x0803A7F6
__int64 __fastcall sub_803A7F6(unsigned __int8 *a1, unsigned int a2, int a3)
{
  int v6; // r0
  int v7; // r0
  int v8; // r0
  __int16 v9; // r3
  __int16 v10; // r2
  unsigned int v11; // r1
  unsigned __int8 v12; // r0
  int v13; // r0
  __int64 v15; // [sp+0h] [bp-18h]

  if ( a1 )
  {
    sub_803A99A(a1, a2);
    switch ( a2 )
    {
      case 1u:
        v7 = a1[3];
        if ( v7 - 2 < a3 )
          LOBYTE(a3) = v7 - 2;
        sub_802FBE8(*a1, a1[1], a1[2], (unsigned __int8)a3, 0);
        break;
      case 0u:
        goto LABEL_16;
      case 3u:
        v6 = a1[3];
        if ( v6 - 2 < a3 )
          LOBYTE(a3) = v6 - 2;
        sub_802FBE8(*a1, (unsigned __int8)(a1[1] - v6), a1[2], (unsigned __int8)a3, 0);
        break;
      default:
        if ( a2 < 3 )
        {
          v8 = a1[2];
          if ( v8 - 2 < a3 )
            LOBYTE(a3) = v8 - 2;
          v9 = a1[3];
          v10 = (unsigned __int8)a3;
          v11 = a1[1];
          v12 = *a1 - a3;
          goto LABEL_19;
        }
LABEL_16:
        v13 = a1[2];
        if ( v13 - 2 < a3 )
          LOBYTE(a3) = v13 - 2;
        v9 = a1[3];
        v10 = (unsigned __int8)a3;
        v11 = a1[1];
        v12 = *a1 + 1;
LABEL_19:
        sub_802FBE8(v12, v11, v10, v9, 0);
        return v15;
    }
  }
  return v15;
}


// Function: sub_803A884 @ 0x0803A884
__int64 __fastcall sub_803A884(_BYTE *a1, unsigned int a2, __int64 a3)
{
  __int16 v5; // r6
  bool v6; // zf
  __int16 v7; // r0
  __int64 v9; // [sp+0h] [bp-18h] BYREF

  v9 = a3;
  v5 = a3;
  if ( a1 || MEMORY[2] >= 5u )
  {
    v6 = HIDWORD(a3) == 1;
    if ( HIDWORD(a3) != 1 )
      v6 = HIDWORD(a3) == 3;
    if ( v6 )
    {
      sub_803A99A(a1, a2);
      if ( a2 >= 2 )
      {
        v7 = sub_802EF6C(a2, (unsigned __int16)(v5 - 1), 1, (unsigned __int8)(a1[3] - 4), (_BYTE *)&v9 + 4);
        sub_802FBE8(
          (unsigned __int8)(*a1 + 2),
          (unsigned __int8)(BYTE4(v9) + a1[1] + 2),
          (unsigned __int8)(a1[2] - 4),
          v7,
          1);
      }
    }
  }
  return v9;
}


// Function: sub_803A8E2 @ 0x0803A8E2
__int64 __fastcall sub_803A8E2(unsigned __int8 *a1, unsigned __int8 *a2, __int64 a3)
{
  int v5; // r6
  int v6; // r0
  unsigned __int8 v7; // r7
  __int64 v9; // [sp+0h] [bp-20h] BYREF

  v9 = a3;
  v5 = HIDWORD(a3);
  if ( (_DWORD)a3 == 3 )
  {
    HIDWORD(v9) = &unk_804BD8C;
    sub_803A74A(a1, (int *)&v9 + 1, SHIDWORD(a3), SHIDWORD(a3));
    sub_802EEAC(*a1, (unsigned __int8)(a1[3] + a1[1]), a1[2]);
    ++*a1;
    a1[2] = 20;
LABEL_6:
    sub_803A5D4(a1, a2, 1);
    return v9;
  }
  if ( (_DWORD)a3 == 1 )
  {
    sub_802EEAC(*a1, a1[1], a1[2]);
    sub_802FD28(*((_DWORD *)a2 + 1), 20);
    v7 = sub_802FD88(*a2, *((_DWORD *)a2 + 1), v6, 0, 0);
    sub_802FBE8(2u, (unsigned __int8)(a1[1] + 1), v7, 8, 1);
    sub_8004596((int)&unk_804BD94, 0, a1[1], 0);
    sub_8004596((int)&unk_804BD9C, (unsigned __int8)(v7 + 1), a1[1], v5);
    ++*a1;
    if ( *a2 == 1 )
      ++a1[1];
    goto LABEL_6;
  }
  return v9;
}


// Function: sub_803A99A @ 0x0803A99A
unsigned int __fastcall sub_803A99A(unsigned __int8 *a1)
{
  sub_802EEAC(*a1, a1[1], a1[2]);
  sub_802F0FA(*a1, a1[1], a1[3]);
  sub_802EEAC(*a1, (unsigned __int8)(a1[3] + a1[1] - 1), a1[2]);
  return sub_802F0FA((unsigned __int8)(a1[2] + *a1 - 1), a1[1], a1[3]);
}


// Function: sub_803A9DA @ 0x0803A9DA
void __fastcall sub_803A9DA(unsigned __int8 *a1)
{
  sub_802EEAC((unsigned __int8)(*a1 + 4), a1[1], (unsigned __int8)(a1[2] - 8));
  sub_802EEAC((unsigned __int8)(*a1 + 4), (unsigned __int8)(a1[1] + 1), (unsigned __int8)(a1[2] - 8));
  sub_802F0FA(*a1, (unsigned __int8)(a1[1] + 4), (unsigned __int8)(a1[3] - 8));
  sub_802F0FA((unsigned __int8)(*a1 + 1), (unsigned __int8)(a1[1] + 4), (unsigned __int8)(a1[3] - 8));
  sub_802EEAC((unsigned __int8)(*a1 + 4), (unsigned __int8)(a1[3] + a1[1] - 2), (unsigned __int8)(a1[2] - 8));
  sub_802EEAC((unsigned __int8)(*a1 + 4), (unsigned __int8)(a1[3] + a1[1] - 1), (unsigned __int8)(a1[2] - 8));
  sub_802F0FA((unsigned __int8)(a1[2] + *a1 - 2), (unsigned __int8)(a1[1] + 4), (unsigned __int8)(a1[3] - 8));
  JUMPOUT(0x803A9C8);
}


// Function: sub_803AA9A @ 0x0803AA9A
unsigned __int8 *__fastcall sub_803AA9A(unsigned __int8 *a1, int a2, unsigned __int8 *a3, int *a4, char a5, char a6)
{
  char v7; // r7
  bool v10; // zf
  int v11; // r0
  bool v12; // zf
  char v13; // r0

  v7 = a2;
  v10 = a1 == 0;
  if ( a1 )
    v10 = a2 == 0;
  if ( v10 )
    return (unsigned __int8 *)a4;
  sub_803A48C(a1, a2, (int)a3, (int)a4);
  if ( !a3 )
  {
    if ( a4 )
    {
      *a1 += a5;
      a1[1] += a6;
      return sub_803A74A(a1, a4, (v7 & 1) != 0, (int)a4);
    }
    return (unsigned __int8 *)a4;
  }
  v11 = *a3;
  v12 = v11 == 3;
  if ( v11 != 3 )
    v12 = v11 == 7;
  if ( v12 )
    v13 = 6;
  else
    v13 = 5;
  a1[1] = (unsigned __int8)(10 * a1[3] / 2 + 5) / 10 + a1[1] - v13;
  return (unsigned __int8 *)sub_803A5D4(a1, a3, (v7 & 1) != 0);
}


// Function: sub_803AB20 @ 0x0803AB20
unsigned int __fastcall sub_803AB20(_BYTE *a1)
{
  sub_802F0FA((unsigned __int8)(*a1 + 1), (unsigned __int8)(a1[1] + 5), (unsigned __int8)(a1[3] - 10));
  sub_802EEAC((unsigned __int8)(*a1 + 5), (unsigned __int8)(a1[1] + 1), (unsigned __int8)(a1[2] - 10));
  sub_802F0FA((unsigned __int8)(a1[2] + *a1 - 3), (unsigned __int8)(a1[1] + 5), (unsigned __int8)(a1[3] - 10));
  sub_802F0FA((unsigned __int8)(a1[2] + *a1 - 2), (unsigned __int8)(a1[1] + 5), (unsigned __int8)(a1[3] - 10));
  sub_802EEAC((unsigned __int8)(*a1 + 5), (unsigned __int8)(a1[3] + a1[1] - 3), (unsigned __int8)(a1[2] - 10));
  return sub_802EEAC((unsigned __int8)(*a1 + 5), (unsigned __int8)(a1[3] + a1[1] - 2), (unsigned __int8)(a1[2] - 10));
}


// Function: sub_803ABC8 @ 0x0803ABC8
unsigned int __fastcall sub_803ABC8(unsigned __int8 *a1, unsigned int a2, int a3, unsigned int a4)
{
  unsigned int v5; // r2
  bool v6; // cf
  void *v7; // r5
  unsigned int v9; // [sp+0h] [bp-10h]

  v9 = a4;
  v5 = a1[2];
  v6 = v5 >= 0xB;
  if ( v5 >= 0xB )
  {
    a4 = a1[3];
    v6 = a4 >= 0xB;
  }
  if ( !v6 )
    return v9;
  if ( !a2 )
  {
LABEL_10:
    sub_803005E(*a1, a1[1], v5, a4);
    v7 = &unk_804BD34;
    goto LABEL_11;
  }
  if ( a2 != 2 )
  {
    if ( a2 >= 2 )
      return v9;
    goto LABEL_10;
  }
  sub_803005E(*a1, a1[1], v5, a4);
  v7 = &unk_804BCF4;
LABEL_11:
  sub_8004596((int)v7, *a1, a1[1], 0);
  sub_8004596((int)v7 + 8, (unsigned __int8)(a1[2] + *a1 - 5), a1[1], 0);
  sub_8004596((int)v7 + 16, (unsigned __int8)(a1[2] + *a1 - 5), (unsigned __int8)(a1[3] + a1[1] - 5), 0);
  sub_8004596((int)v7 + 24, *a1, (unsigned __int8)(a1[3] + a1[1] - 5), 0);
  return sub_803AB20(a1);
}


// Function: sub_803AC5C @ 0x0803AC5C
unsigned __int8 *__fastcall sub_803AC5C(unsigned __int8 *a1, unsigned int a2, int a3, unsigned int a4)
{
  if ( a1 )
  {
    if ( (unsigned int)a3 <= 1 )
      return (unsigned __int8 *)sub_803ABC8(a1, a2, a3, a4);
  }
  return a1;
}


// Function: sub_803AC68 @ 0x0803AC68
int __fastcall sub_803AC68(int result, _BYTE *a2)
{
  unsigned __int8 *v2; // r4
  bool v4; // zf
  int v5; // r0
  int v6; // r0
  int v7; // r0
  int v8; // r0
  char v9; // r8
  char v10; // r0
  unsigned int v11; // r7
  int v12; // r0
  unsigned __int8 v13; // r0
  unsigned int v14; // r7
  int v15; // r3
  _BYTE v16[4]; // [sp+0h] [bp-88h] BYREF
  _DWORD *v17; // [sp+4h] [bp-84h]
  _DWORD v18[3]; // [sp+8h] [bp-80h] BYREF
  char v19; // [sp+16h] [bp-72h]

  v2 = (unsigned __int8 *)result;
  v4 = result == 0;
  if ( result )
    v4 = a2 == 0;
  if ( !v4 )
  {
    v5 = (char)a2[2] - (char)a2[1];
    if ( v5 < 0 )
      v5 = (char)a2[1] - (char)a2[2];
    result = v5 + 1;
    if ( v2[2] >= result )
    {
      v2[1] = 0;
      v6 = (char)a2[1];
      if ( v6 >= -14 )
      {
        if ( v6 >= 15 )
          a2[1] = 14;
      }
      else
      {
        a2[1] = -14;
      }
      v7 = (char)a2[2];
      if ( v7 >= -14 )
      {
        if ( v7 >= 15 )
          a2[2] = 14;
      }
      else
      {
        a2[2] = -14;
      }
      v8 = (char)a2[2] - (char)a2[1];
      if ( v8 < 0 )
        LOBYTE(v8) = v8 - 1;
      v9 = (char)v8 / 2;
      sub_8030648(v18, 0x64u);
      v10 = a2[1];
      v11 = (unsigned __int8)(v10 + (v2[2] >> 1) + v9 + 1);
      v12 = (unsigned __int8)(15 - v10);
      if ( *a2 )
        sub_8030688(v18, (int *)(v12 + 134526408), v11);
      else
        sub_8030688(v18, (int *)(v12 + 134526320), v11);
      v16[0] = v11;
      v13 = v2[2];
      v14 = (unsigned __int8)(v13 - v11);
      if ( *a2 )
        v15 = 134526408;
      else
        v15 = 134526320;
      sub_8030688(
        (_DWORD *)((char *)v18 + v16[0]),
        (int *)((unsigned __int8)(a2[1] + (v13 & 0xFE) + 59 - a2[2] - v13 + v9 + 1) + v15),
        v14);
      v19 |= 0xE0u;
      v17 = v18;
      v16[0] += v14;
      v16[1] = 1;
      sub_8004596((int)v16, *v2, v2[1], 0);
      result = (unsigned __int8)a2[3];
      if ( a2[3] )
        return (int)sub_8004596((int)&unk_804B634, (unsigned __int8)(*v2 + 27), v2[1], 0);
    }
  }
  return result;
}


// Function: sub_803ADA8 @ 0x0803ADA8
unsigned __int8 *__fastcall sub_803ADA8(unsigned __int8 *a1, _BYTE *a2, int a3, int a4)
{
  int v6; // r6
  unsigned __int8 v7; // r7
  char v8; // r1
  char v9; // r6
  char v10; // r0
  int v11; // r12
  int v12; // r0
  int v13; // r12
  unsigned __int8 v14; // r7
  unsigned int v15; // r9
  char v16; // r1
  int v17; // r0
  int v18; // r12
  unsigned int v19; // r6
  char v20; // r0
  int v21; // r12
  int v22; // r12
  char v23; // r0
  int v25; // [sp+0h] [bp-20h]

  v25 = a4;
  if ( !a1 )
    return (unsigned __int8 *)v25;
  sub_802EEAC((unsigned __int8)(*a1 - (a2[1] >> 1)), a1[1], (unsigned __int8)a2[1]);
  v6 = (unsigned __int8)a2[2] >> 1;
  if ( (*a2 & 0x40) != 0 )
  {
    v7 = a1[1] - 16;
    v8 = a2[4] + *a1 - v6;
    v9 = v8;
    if ( (*a2 & 0x20) != 0 )
    {
      v10 = 6;
      v11 = 10;
    }
    else
    {
      v10 = 8;
      v11 = 4;
    }
    sub_8004596((int)&unk_804BF34 + 8 * v11, (unsigned __int8)(v8 - v10 + 1), v7, 1);
    v12 = (unsigned __int8)a2[2];
    if ( v12 - 2 >= 1 )
      sub_802FBE8((unsigned __int8)(v9 + 1), (unsigned __int8)(a1[1] - 15), (unsigned __int8)(v12 - 2), 15, 1);
    if ( (*a2 & 0x20) != 0 )
      v13 = 11;
    else
      v13 = 5;
    sub_8004596((int)&unk_804BF34 + 8 * v13, (unsigned __int8)(a2[2] + v9 - 1), v7, 1);
    if ( a2[2] == 1 )
      sub_802F0FA(*a1, (unsigned __int8)(a1[1] - 15), 15);
    sub_803005E(*a1, (unsigned __int8)(a1[1] - 4), 1, 4);
  }
  else
  {
    if ( (*a2 & 0x80) == 0 )
    {
      v14 = a1[1] - 16;
      v15 = (unsigned __int8)(a2[3] + *a1 - v6);
      if ( (*a2 & 0x20) != 0 )
        v16 = 6;
      else
        v16 = 8;
      if ( (*a2 & 0x20) != 0 )
        v17 = 6;
      else
        v17 = 0;
      sub_8004596((int)&unk_804BF34 + 8 * v17, (unsigned __int8)(v15 - v16 + 1), v14, 0);
      sub_802EEAC(v15, (unsigned __int8)(v14 + 2), (unsigned __int8)a2[2]);
      if ( (*a2 & 0x20) != 0 )
        v18 = 7;
      else
        v18 = 1;
      sub_8004596((int)&unk_804BF34 + 8 * v18, (unsigned __int8)(a2[2] + v15 - 1), v14, 0);
    }
    v7 = a1[1] - 16;
    v19 = (unsigned __int8)(a2[4] + *a1 - v6);
    if ( (*a2 & 0x20) != 0 )
    {
      v20 = 6;
      v21 = 8;
    }
    else
    {
      v20 = 8;
      v21 = 2;
    }
    sub_8004596((int)&unk_804BF34 + 8 * v21, (unsigned __int8)(v19 - v20 + 1), v7, 0);
    sub_802EEAC(v19, (unsigned __int8)(a1[1] - 15), (unsigned __int8)a2[2]);
    v22 = (*a2 & 0x20) != 0 ? 9 : 3;
    sub_8004596((int)&unk_804BF34 + 8 * v22, (unsigned __int8)(a2[2] + v19 - 1), v7, 0);
    sub_802F0FA(*a1, (unsigned __int8)(a1[1] - 4), 4);
  }
  if ( (*a2 & 0x10) == 0 )
    return (unsigned __int8 *)v25;
  if ( (*a2 & 0x20) != 0 )
    v23 = 6;
  else
    v23 = 8;
  return sub_8004596((int)&unk_804B634, (unsigned __int8)(v23 + a2[2] + *a1 - 1), v7, 0);
}


// Function: sub_803AF92 @ 0x0803AF92
unsigned int __fastcall sub_803AF92(unsigned int result, unsigned __int8 *a2, int a3, int a4)
{
  bool v7; // zf
  int v8; // r0
  char v9; // r0
  char *v10; // r11
  char v11; // r8
  char v12; // r0
  unsigned int v13; // r5
  int v14; // r7
  unsigned int v15; // r0
  unsigned int v16; // r9
  char v17; // r0
  unsigned int v18; // r5
  int v19; // r7
  unsigned int v20; // r0
  unsigned int v21; // r9
  char v22; // r0
  void *v23; // r0
  void *v24; // r0
  unsigned int v25; // r6
  unsigned int v26; // r5
  int v27; // r7
  unsigned int v28; // r0
  unsigned int v29; // r9
  char v30; // r0
  unsigned __int8 v31; // [sp+0h] [bp-38h]
  unsigned __int8 v32; // [sp+0h] [bp-38h]
  unsigned __int8 v33; // [sp+1h] [bp-37h]
  unsigned __int8 v34; // [sp+2h] [bp-36h]
  unsigned __int8 v35; // [sp+3h] [bp-35h]
  unsigned __int8 v36; // [sp+4h] [bp-34h]
  unsigned __int8 v37; // [sp+5h] [bp-33h]
  char v38; // [sp+6h] [bp-32h]
  char v39; // [sp+7h] [bp-31h]
  unsigned __int8 v40; // [sp+8h] [bp-30h]
  unsigned __int8 *v41; // [sp+10h] [bp-28h]

  v41 = (unsigned __int8 *)result;
  v7 = result == 0;
  if ( result )
    v7 = a2 == 0;
  if ( !v7 )
    v7 = a4 == 0;
  if ( !v7 )
  {
    v8 = *a2;
    if ( v8 == 1 )
    {
      v10 = &byte_8049FD0;
      v11 = 2;
      v39 = 48;
      v38 = 101;
      v31 = 98;
      v37 = -105;
      v36 = 82;
      v35 = 0;
      v34 = -121;
      v9 = 0;
    }
    else
    {
      if ( v8 == 2 )
      {
        v10 = &byte_8049DB4;
        v11 = 2;
        v39 = 47;
        v38 = 97;
        v31 = 77;
        v37 = 127;
        v36 = 62;
        v35 = 17;
        v12 = 112;
      }
      else
      {
        v10 = &byte_804A330;
        v11 = 3;
        v39 = 65;
        v38 = -120;
        v31 = 71;
        v37 = -114;
        v36 = 49;
        v35 = 17;
        v12 = 120;
      }
      v34 = v12;
      v9 = 17;
    }
    v33 = v9;
    v13 = *v41;
    v40 = v41[1];
    v14 = 3;
    do
    {
      v15 = sub_802E240(**((unsigned __int8 **)a2 + 1));
      v16 = v15;
      if ( v15 == 255 )
      {
        v17 = *v10;
      }
      else
      {
        sub_8004596((int)&v10[8 * v15], v13, v40, a3);
        v17 = v10[8 * v16];
      }
      v13 = (unsigned __int8)(v13 + v17 + v11);
      ++*((_DWORD *)a2 + 1);
      --v14;
    }
    while ( v14 );
    if ( a4 != 1 && (a4 & 0x80) != 0 )
      sub_8004596((int)(v10 + 80), (unsigned __int8)(v39 + *v41), v40, a3);
    v18 = v31;
    v32 = v41[1];
    v19 = 3;
    do
    {
      v20 = sub_802E240(**((unsigned __int8 **)a2 + 1));
      v21 = v20;
      if ( v20 == 255 )
      {
        v22 = *v10;
      }
      else
      {
        sub_8004596((int)&v10[8 * v20], v18, v32, a3);
        v22 = v10[8 * v21];
      }
      v18 = (unsigned __int8)(v18 + v22 + v11);
      ++*((_DWORD *)a2 + 1);
      --v19;
    }
    while ( v19 );
    if ( a4 == 1 )
      goto LABEL_29;
    if ( (a4 & 0x100) != 0 )
      sub_8004596((int)(v10 + 80), (unsigned __int8)(v38 + *v41), v32, a3);
    if ( a4 != 16 )
    {
LABEL_29:
      if ( (a4 & 0x20) != 0 )
      {
        v23 = &unk_804BCB4;
        if ( v10 == &byte_8049FD0 )
          v23 = &unk_804BCBC;
        sub_8004596((int)v23, v36, v35, a3);
      }
      if ( (a4 & 0x40) != 0 )
      {
        v24 = &unk_804BCB4;
        if ( v10 == &byte_8049FD0 )
          v24 = &unk_804BCBC;
        sub_8004596((int)v24, v34, v33, a3);
      }
    }
    v25 = v37;
    v26 = v41[1];
    v27 = 2;
    do
    {
      v28 = sub_802E240(**((unsigned __int8 **)a2 + 1));
      v29 = v28;
      if ( v28 == 255 )
      {
        v30 = *v10;
      }
      else
      {
        sub_8004596((int)&v10[8 * v28], v25, v26, a3);
        v30 = v10[8 * v29];
      }
      v25 = (unsigned __int8)(v25 + v30 + v11);
      ++*((_DWORD *)a2 + 1);
      --v27;
    }
    while ( v27 );
    if ( !*a2 )
    {
      v10 = &byte_8049FD0;
      v25 = (unsigned __int8)(v25 - 1);
      LOBYTE(v26) = v41[1] + 9;
    }
    result = sub_802E240(**((unsigned __int8 **)a2 + 1));
    if ( result != 255 )
      return (unsigned int)sub_8004596((int)&v10[8 * result], v25, (unsigned __int8)v26, a3);
  }
  return result;
}


// Function: sub_803B1EC @ 0x0803B1EC
void __fastcall sub_803B1EC(int a1, int *a2)
{
  int *v2; // r5
  char v3; // r6
  bool v4; // zf
  char v5; // r0
  int v6; // r7
  int v7; // r8
  int *v8; // r9
  bool v9; // zf
  int v10; // [sp+0h] [bp-30h] BYREF
  int v11; // [sp+4h] [bp-2Ch] BYREF
  int v12; // [sp+8h] [bp-28h] BYREF

  v2 = a2;
  v3 = 0;
  v4 = a1 == 0;
  if ( a1 )
    v4 = a2 == 0;
  if ( !v4 )
  {
    a2 = (int *)a2[1];
    v4 = a2 == 0;
  }
  if ( !v4 && *((_BYTE *)v2 + 8) == 8 )
  {
    sub_8030688(&v10, a2, 3u);
    HIBYTE(v10) = 46;
    sub_8030688(&v11, (int *)(v2[1] + 3), 3u);
    HIBYTE(v11) = 46;
    sub_8030688(&v12, (int *)(v2[1] + 6), 3u);
    v5 = *((_BYTE *)v2 + 8);
    v6 = (unsigned __int8)(v5 + 2);
    v7 = 0;
    if ( v5 != -2 )
    {
      v8 = &v10;
      do
      {
        sub_802E3E8();
        v9 = v7 == 3;
        if ( v7 != 3 )
          v9 = v7 == 7;
        if ( v9 )
          ++v3;
        ++v7;
        v8 = (int *)((char *)v8 + 1);
      }
      while ( v7 < v6 );
    }
  }
}


// Function: sub_803B280 @ 0x0803B280
unsigned int __fastcall sub_803B280(int a1, int a2, int a3, int a4)
{
  char v7; // r0
  int v8; // r3
  char v9; // r0
  int v11; // [sp+0h] [bp-28h] BYREF
  char v12; // [sp+4h] [bp-24h] BYREF
  char v13; // [sp+5h] [bp-23h] BYREF
  char v14; // [sp+6h] [bp-22h] BYREF
  char v15; // [sp+7h] [bp-21h] BYREF
  unsigned __int8 v16[4]; // [sp+8h] [bp-20h] BYREF
  char *v17; // [sp+Ch] [bp-1Ch]
  char v18; // [sp+10h] [bp-18h]
  char v19; // [sp+11h] [bp-17h]
  char v20; // [sp+12h] [bp-16h]
  void *v21; // [sp+14h] [bp-14h] BYREF

  v11 = 0;
  v14 = **(_BYTE **)(a2 + 4);
  v15 = *(_BYTE *)(*(_DWORD *)(a2 + 4) + 1);
  v12 = *(_BYTE *)(*(_DWORD *)(a2 + 4) + 2);
  v13 = *(_BYTE *)(*(_DWORD *)(a2 + 4) + 3);
  sub_8030046(&v14, 1);
  sub_8030046(&v15, 1);
  LOWORD(v11) = *(_WORD *)a1;
  BYTE2(v11) = 12;
  v16[0] = 2;
  sub_802FD28((int)&v14, 2);
  v18 = v7;
  v17 = &v14;
  v19 = 2;
  v20 = 0;
  sub_803A5D4((unsigned __int8 *)&v11, v16, a4);
  if ( a3 )
  {
    LOBYTE(v11) = *(_BYTE *)a1 + 12;
    BYTE1(v11) = *(_BYTE *)(a1 + 1);
    BYTE2(v11) = 3;
    v21 = &unk_804AC94;
    sub_803A74A((unsigned __int8 *)&v11, (int *)&v21, a4, v8);
  }
  sub_8030046(&v12, 1);
  sub_8030046(&v13, 1);
  LOBYTE(v11) = *(_BYTE *)a1 + 15;
  BYTE1(v11) = *(_BYTE *)(a1 + 1);
  BYTE2(v11) = 12;
  v16[0] = 2;
  sub_802FD28((int)&v12, 2);
  v18 = v9;
  v17 = &v12;
  v19 = 0;
  v20 = 0;
  return sub_803A5D4((unsigned __int8 *)&v11, v16, a4);
}


// Function: sub_803B380 @ 0x0803B380
__int64 __fastcall sub_803B380(int a1, unsigned __int8 *a2, __int64 a3)
{
  int v5; // r6
  bool v6; // zf
  int v7; // r3
  int v8; // r3
  char v9; // r5
  int v10; // r6
  int v11; // r0
  unsigned __int8 *v12; // r1
  int v13; // r0
  unsigned __int8 *v14; // r1
  int v15; // r0
  _QWORD v17[4]; // [sp+0h] [bp-20h] BYREF

  v17[0] = a3;
  v5 = a3;
  v6 = a1 == 0;
  if ( a1 )
    v6 = a2 == 0;
  if ( !v6 && (unsigned int)(a3 - 1) <= 3 )
  {
    HIDWORD(v17[0]) = &unk_804C474;
    sub_803A74A((unsigned __int8 *)a1, (int *)v17 + 1, 0, SHIDWORD(a3));
    LOBYTE(v17[0]) = *(_BYTE *)a1;
    BYTE1(v17[0]) = *(_BYTE *)(a1 + 1) + 13;
    WORD1(v17[0]) = *(_WORD *)(a1 + 2);
    HIDWORD(v17[0]) = (char *)&unk_804C6E0 + 8 * v5 - 8;
    sub_803A74A((unsigned __int8 *)v17, (int *)v17 + 1, 0, v7);
    LOBYTE(v17[0]) = *(_BYTE *)a1 + 10;
    BYTE1(v17[0]) = *(_BYTE *)(a1 + 1) + 6;
    v9 = LOBYTE(v17[0]) + 10;
    if ( *a2 )
    {
      v10 = 0;
      do
      {
        v11 = byte_803B9D0[2 * v10];
        LOBYTE(v17[0]) = byte_803B9D0[2 * v10 + 1] + v9;
        HIDWORD(v17[0]) = (char *)&unk_804C498 + 8 * v11;
        sub_803A74A((unsigned __int8 *)v17, (int *)v17 + 1, 0, v8);
        v10 = (unsigned __int8)(v10 + 1);
      }
      while ( v10 < *a2 );
    }
    if ( a2[1] )
    {
      v12 = &byte_803B9D0[2 * a2[1]];
      v13 = *(v12 - 2);
      LOBYTE(v17[0]) = *(v12 - 1) + v9;
      HIDWORD(v17[0]) = (char *)&unk_804C498 + 8 * v13;
      sub_803A74A((unsigned __int8 *)v17, (int *)v17 + 1, 0, v8);
    }
    if ( a2[2] )
    {
      v14 = &byte_803B9D0[2 * a2[2]];
      v15 = *(v14 - 2);
      LOBYTE(v17[0]) = *(v14 - 1) + v9;
      HIDWORD(v17[0]) = (char *)&unk_804C498 + 8 * v15;
      sub_803A74A((unsigned __int8 *)v17, (int *)v17 + 1, 0, v8);
    }
  }
  return v17[0];
}


// Function: sub_803B494 @ 0x0803B494
void __fastcall sub_803B494(unsigned __int8 *a1, unsigned __int8 *a2, int a3, int a4)
{
  bool v6; // zf
  int v7; // r3
  int v8; // r3
  char v9; // r5
  int v10; // r6
  int v11; // r0
  char *v12; // r1
  int v13; // r0
  int v14; // r1
  int v15; // r0
  char v16; // r5
  int v17; // r6
  char *v18; // r1
  int v19; // r0
  char *v20; // r1
  int v21; // r0
  char v22; // r5
  int v23; // r6
  char *v24; // r1
  int v25; // r0
  char *v26; // r1
  int v27; // r0
  char v28; // r5
  int v29; // r6
  char *v30; // r1
  int v31; // r0
  char *v32; // r1
  int v33; // r0
  char v34; // r5
  int v35; // r6
  char *v36; // r1
  int v37; // r0
  char *v38; // r1
  int v39; // r0
  char *v40; // r0
  int v41; // r3
  char v42; // r5
  int v43; // r6
  char *v44; // r1
  int v45; // r0
  int v46; // r3
  char v47; // r5
  int v48; // r6
  char *v49; // r1
  int v50; // r0
  unsigned __int8 v51; // [sp+0h] [bp-28h] BYREF
  unsigned __int8 v52; // [sp+1h] [bp-27h]
  unsigned __int8 v53; // [sp+2h] [bp-26h]
  unsigned __int8 v54; // [sp+3h] [bp-25h]
  int v55[9]; // [sp+4h] [bp-24h] BYREF

  v6 = a1 == 0;
  if ( a1 )
    v6 = a2 == 0;
  if ( !v6 )
  {
    switch ( a3 )
    {
      case 0:
        v55[0] = (int)&unk_804C474;
        sub_803A74A(a1, v55, 0, a4);
        v51 = *a1;
        v52 = a1[1] + 13;
        v53 = a1[2];
        v54 = a1[3];
        v55[0] = (int)&unk_804C6E0;
        sub_803A74A(&v51, v55, 0, v7);
        v51 = *a1 + 10;
        v52 = a1[1] + 6;
        v9 = v51 + 10;
        if ( *a2 )
        {
          v10 = 0;
          do
          {
            v11 = byte_803BA10[2 * v10];
            v51 = byte_803BA10[2 * v10 + 1] + v9;
            v55[0] = (int)&unk_804C498 + 8 * v11;
            sub_803A74A(&v51, v55, 0, v8);
            v10 = (unsigned __int8)(v10 + 1);
          }
          while ( v10 < *a2 );
        }
        if ( a2[1] )
        {
          v12 = (char *)&byte_803BA10[2 * a2[1]];
          v13 = (unsigned __int8)*(v12 - 2);
          v51 = *(v12 - 1) + v9;
          v55[0] = (int)&unk_804C498 + 8 * v13;
          sub_803A74A(&v51, v55, 0, v8);
        }
        v14 = a2[2];
        if ( !a2[2] )
          goto LABEL_49;
        v15 = byte_803BA10[2 * v14 - 2];
        v51 = byte_803B9D0[2 * v14 - 1] + v9;
        v55[0] = (int)&unk_804C498 + 8 * v15;
        break;
      case 1:
        v51 = *a1;
        v52 = a1[1];
        v53 = a1[2];
        v54 = a1[3];
        v55[0] = (int)&unk_804C6E8;
        sub_803A74A(&v51, v55, 0, a4);
        v51 = *a1 + 10;
        v52 = a1[1] - 4;
        v16 = v51 + 10;
        if ( *a2 )
        {
          v17 = 0;
          do
          {
            v18 = (char *)&byte_803BA10[2 * v17];
            v19 = (unsigned __int8)v18[120];
            v51 = v18[121] + v16;
            v55[0] = (int)&unk_804C8C0 + 8 * v19;
            sub_803A74A(&v51, v55, 0, v8);
            v17 = (unsigned __int8)(v17 + 1);
          }
          while ( v17 < *a2 );
        }
        if ( !a2[1] )
          goto LABEL_49;
        v20 = (char *)&byte_803BA10[2 * a2[1]];
        v21 = (unsigned __int8)v20[118];
        v51 = v20[119] + v16;
        v55[0] = (int)&unk_804C8C0 + 8 * v21;
        break;
      case 2:
        v51 = *a1;
        v52 = a1[1];
        v53 = a1[2];
        v54 = a1[3];
        v55[0] = (int)&unk_804C788;
        sub_803A74A(&v51, v55, 0, a4);
        v51 = *a1 + 10;
        v52 = a1[1] - 1;
        v22 = v51 + 10;
        if ( *a2 )
        {
          v23 = 0;
          do
          {
            v24 = (char *)&byte_803BA10[2 * v23];
            v25 = (unsigned __int8)v24[240];
            v51 = v24[241] + v22;
            v55[0] = (int)&unk_804C7A8 + 8 * v25;
            sub_803A74A(&v51, v55, 0, v8);
            v23 = (unsigned __int8)(v23 + 1);
          }
          while ( v23 < *a2 );
        }
        if ( !a2[1] )
          goto LABEL_49;
        v26 = (char *)&byte_803BA10[2 * a2[1]];
        v27 = (unsigned __int8)v26[238];
        v51 = v26[239] + v22;
        v55[0] = (int)&unk_804C7A8 + 8 * v27;
        break;
      case 3:
        v51 = *a1;
        v52 = a1[1];
        v53 = a1[2];
        v54 = a1[3];
        v55[0] = (int)&unk_804C848;
        sub_803A74A(&v51, v55, 0, a4);
        v51 = *a1 + 10;
        v52 = a1[1];
        v28 = v51 + 10;
        if ( *a2 )
        {
          v29 = 0;
          do
          {
            v30 = (char *)&byte_803BA10[2 * v29];
            v31 = (unsigned __int8)v30[360];
            v51 = v30[361] + v28;
            v55[0] = (int)&byte_804C884[8 * v31];
            if ( (unsigned int)(v31 - 1) < 5 )
              sub_803005E(v51, v52, byte_804C884[8 * v31], 7);
            sub_803A74A(&v51, v55, 0, v8);
            v29 = (unsigned __int8)(v29 + 1);
          }
          while ( v29 < *a2 );
        }
        if ( !a2[1] )
          goto LABEL_49;
        v32 = (char *)&byte_803BA10[2 * a2[1]];
        v33 = (unsigned __int8)v32[358];
        v51 = v32[359] + v28;
        v55[0] = (int)&byte_804C884[8 * v33];
        if ( (unsigned int)(v33 - 1) < 5 )
          sub_803005E(v51, v52, byte_804C884[8 * v33], 7);
        break;
      case 4:
        v51 = *a1;
        v52 = a1[1];
        v53 = a1[2];
        v54 = a1[3];
        v55[0] = (int)&unk_804C960;
        sub_803A74A(&v51, v55, 0, a4);
        v51 = *a1 + 10;
        v52 = a1[1] - 4;
        v34 = v51 + 10;
        if ( *a2 )
        {
          v35 = 0;
          do
          {
            v36 = (char *)&byte_803BA10[2 * v35];
            v37 = (unsigned __int8)v36[480];
            v51 = v36[481] + v34;
            if ( v37 )
              v55[0] = (int)&unk_804C8C0 + 8 * v37;
            else
              v55[0] = (int)&unk_804C96C;
            sub_803A74A(&v51, v55, 0, v8);
            v35 = (unsigned __int8)(v35 + 1);
          }
          while ( v35 < *a2 );
        }
        if ( !a2[1] )
          goto LABEL_49;
        v38 = (char *)&byte_803BA10[2 * a2[1]];
        v39 = (unsigned __int8)v38[478];
        v51 = v38[479] + v34;
        if ( v39 )
          v40 = (char *)&unk_804C8C0 + 8 * v39;
        else
          v40 = (char *)&unk_804C96C;
        v55[0] = (int)v40;
        break;
      case 5:
        v51 = *a1 - 119;
        v52 = a1[1];
        v53 = a1[2];
        v54 = a1[3];
        v55[0] = (int)&unk_804CA34;
        sub_803A74A(&v51, v55, 0, a4);
        v51 = *a1 - 126;
        v52 = a1[1] + 10;
        v42 = v51 + 10;
        if ( *a2 )
        {
          v43 = 0;
          do
          {
            v44 = (char *)&byte_803BA10[2 * v43];
            v45 = (unsigned __int8)v44[600];
            v51 = v44[601] + v42;
            v55[0] = (int)&unk_804CA40 + 8 * v45;
            sub_803A74A(&v51, v55, 0, v41);
            v43 = (unsigned __int8)(v43 + 1);
          }
          while ( v43 < *a2 );
        }
        goto LABEL_49;
      case 6:
        v51 = *a1 - 119;
        v52 = a1[1];
        v53 = a1[2];
        v54 = a1[3];
        v55[0] = (int)&unk_804CB08;
        sub_803A74A(&v51, v55, 0, a4);
        v51 = *a1 - 126;
        v52 = a1[1] + 10;
        v47 = v51 + 10;
        if ( *a2 )
        {
          v48 = 0;
          do
          {
            v49 = (char *)&byte_803BA10[2 * v48];
            v50 = (unsigned __int8)v49[720];
            v51 = v49[721] + v47;
            v55[0] = (int)&unk_804CB14 + 8 * v50;
            sub_803A74A(&v51, v55, 0, v46);
            v48 = (unsigned __int8)(v48 + 1);
          }
          while ( v48 < *a2 );
        }
        goto LABEL_49;
      default:
        goto LABEL_49;
    }
    sub_803A74A(&v51, v55, 0, v8);
  }
LABEL_49:
  JUMPOUT(0x803E2B8);
}


// Function: sub_803BD58 @ 0x0803BD58
int __fastcall sub_803BD58(int a1, int a2, int a3, int a4)
{
  int result; // r0

  switch ( a2 )
  {
    case 1:
      result = sub_803C1F4(a1, a3, a4, a4);
      break;
    case 2:
      result = sub_803C704(a1, a3, a4, a4);
      break;
    case 4:
      result = sub_803C850(a1, a3, a4, a4);
      break;
    case 5:
      result = sub_803C9E0(a1, a3, a4, a4);
      break;
    case 6:
      result = sub_803CA42(a1, a3, a4, a4);
      break;
    case 7:
      result = sub_803CECC(a1, a3, a4, a4);
      break;
    case 8:
      result = sub_803D0CC(a1, a3, a4, a4);
      break;
    case 9:
      result = sub_803D1DE(a1, a3, a4, a4);
      break;
    default:
      result = a4;
      break;
  }
  return result;
}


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


// Function: sub_803C038 @ 0x0803C038
int sub_803C038()
{
  int v0; // r0
  int result; // r0

  v0 = (unsigned __int8)byte_20001293;
  if ( (unsigned __int8)byte_20001293 >= 0x89u )
    v0 = 136;
  result = byte_8062CA5[16 * v0];
  switch ( result )
  {
    case 0:
      result = sub_803DAAE();
      break;
    case 1:
      result = sub_803DCB4();
      break;
    case 2:
      result = sub_803DFB6();
      break;
    case 3:
      result = sub_803DB9E();
      break;
    case 4:
      result = sub_803DDD0();
      break;
    case 5:
      result = sub_803DEE4();
      break;
    default:
      return result;
  }
  return result;
}


// Function: sub_803C078 @ 0x0803C078
unsigned __int8 *__fastcall sub_803C078(unsigned __int8 a1, unsigned __int8 a2, int a3, int a4)
{
  unsigned __int8 v5[2]; // [sp+0h] [bp-10h] BYREF
  __int16 v6; // [sp+2h] [bp-Eh]
  int v7; // [sp+4h] [bp-Ch] BYREF

  v5[0] = a1;
  v5[1] = a2;
  v6 = 0;
  v7 = a3;
  return sub_803A74A(v5, &v7, a4, a4);
}


// Function: sub_803C09A @ 0x0803C09A
unsigned __int8 *__fastcall sub_803C09A(
        unsigned __int8 a1,
        unsigned __int8 a2,
        unsigned __int8 a3,
        unsigned __int8 a4,
        int a5,
        char a6)
{
  unsigned __int8 v7[4]; // [sp+8h] [bp-20h] BYREF
  unsigned __int8 v8[4]; // [sp+Ch] [bp-1Ch] BYREF
  int v9; // [sp+10h] [bp-18h]
  char v10; // [sp+14h] [bp-14h]
  char v11; // [sp+15h] [bp-13h]
  char v12; // [sp+16h] [bp-12h]

  v7[0] = a1;
  v7[1] = a2;
  v7[2] = a3;
  v7[3] = a4;
  v8[0] = 3;
  v10 = a6;
  v9 = a5;
  v11 = 1;
  v12 = 0;
  return sub_803AA9A(v7, 42, v8, 0, 0, 0);
}


// Function: sub_803C0DE @ 0x0803C0DE
unsigned __int8 *__fastcall sub_803C0DE(
        unsigned __int8 a1,
        unsigned __int8 a2,
        unsigned __int8 a3,
        unsigned __int8 a4,
        int a5,
        char a6,
        char a7)
{
  unsigned __int8 v8[4]; // [sp+8h] [bp-18h] BYREF
  int v9[5]; // [sp+Ch] [bp-14h] BYREF

  v8[0] = a1;
  v8[1] = a2;
  v8[2] = a3;
  v8[3] = a4;
  v9[0] = a5;
  return sub_803AA9A(v8, 42, 0, v9, a6, a7);
}


// Function: sub_803C10E @ 0x0803C10E
void sub_803C10E()
{
  unsigned __int8 *v0; // r4
  _DWORD *v1; // r9
  unsigned __int8 v2; // r7
  int v3; // r5
  int v4; // r1
  int v5; // r6
  bool v6; // zf
  char v7; // r0
  unsigned __int8 v8[4]; // [sp+8h] [bp-38h] BYREF
  unsigned __int8 v9[4]; // [sp+Ch] [bp-34h] BYREF
  char *v10; // [sp+10h] [bp-30h]
  char v11; // [sp+14h] [bp-2Ch]
  char v12; // [sp+15h] [bp-2Bh]
  char v13; // [sp+16h] [bp-2Ah]
  _WORD v14[20]; // [sp+18h] [bp-28h] BYREF

  strcpy((char *)v14, "34567");
  v14[3] = unk_803C1F2;
  v0 = (unsigned __int8 *)v14;
  v1 = &dword_20001044;
  v2 = 1;
  v3 = 5;
  while ( 1 )
  {
    v4 = *v0;
    if ( byte_200010DC == 18 )
    {
      v6 = v4 == (unsigned __int8)byte_200010DB;
      if ( v4 != (unsigned __int8)byte_200010DB )
        v6 = v4 - 50 == (unsigned __int8)byte_2000110E;
      if ( !v6 )
      {
LABEL_10:
        v5 = 42;
        goto LABEL_11;
      }
      v5 = 41;
    }
    else
    {
      if ( v4 != (unsigned __int8)byte_200010DB )
        goto LABEL_10;
      v5 = 41;
    }
LABEL_11:
    v8[0] = v2;
    v8[1] = 113;
    v8[2] = 38;
    v8[3] = 15;
    v9[0] = 2;
    v12 = 1;
    v13 = 0;
    sub_802FD28((int)v1 + 126, 5);
    v11 = v7;
    v10 = (char *)v1 + 126;
    sub_803AA9A(v8, v5, v9, 0, 0, 0);
    v2 += 40;
    v1 = (_DWORD *)((char *)v1 + 5);
    ++v0;
    if ( !--v3 )
      JUMPOUT(0x803DEDE);
  }
}


// Function: sub_803C1F4 @ 0x0803C1F4
int __fastcall sub_803C1F4(unsigned __int8 *a1, int a2, int a3, int a4)
{
  int result; // r0
  bool v8; // zf
  unsigned int v9; // r7
  unsigned __int8 *v10; // r6
  char v11; // r9
  char v12; // r0
  unsigned int v13; // r1
  int v14; // r2
  int v15; // r0
  unsigned __int8 *v16; // r2
  int v17; // r2
  int v18; // r2
  _WORD v19[18]; // [sp+Ch] [bp-24h] BYREF

  result = 0;
  v19[0] = 0;
  v8 = a1 == 0;
  if ( a1 )
    v8 = a3 == 0;
  if ( !v8 )
  {
    sub_803A48C(a1, 38, a3, a4);
    if ( byte_20001072 )
    {
      sub_802EEAC(*a1, 0x2Bu, a1[2]);
      sub_802EEAC(*a1, 0x47u, a1[2]);
      sub_802EEAC(*a1, 0x63u, a1[2]);
    }
    v9 = 0;
    v10 = (unsigned __int8 *)a3;
    v11 = 15;
    do
    {
      a1[1] = v11;
      byte_20001F0D = 0;
      byte_20001F0E = 0;
      if ( a2 )
        v12 = 7;
      else
        v12 = 3;
      byte_20001F04 = v12;
      result = 255;
      v13 = v10[9];
      if ( v13 == 1 )
      {
        result = v10[10];
        v14 = v10[11];
        if ( (unsigned __int16)(result + ((_WORD)v14 << 8)) < 0xADu )
        {
          v15 = 20 * (result + (v14 << 8));
          v16 = (unsigned __int8 *)&unk_805B75C;
LABEL_21:
          result = v16[v15];
LABEL_22:
          switch ( result )
          {
            case 0:
              result = sub_8040F7C(a3);
              break;
            case 1:
              result = sub_80410E0(a3);
              break;
            case 2:
              result = sub_804414C(a3, a1, v9, a2, (char *)v19 + 1, v19);
              break;
            case 3:
              result = sub_8041338(a3);
              break;
            case 4:
              result = sub_8041510(a3);
              break;
            case 5:
              result = sub_8041746(a3);
              break;
            case 6:
              result = sub_8041890(a3, a1, v9, (char *)v19 + 1, v19);
              break;
            case 7:
              result = sub_804192E(a3, a1, v9, (char *)v19 + 1, v19);
              break;
            case 8:
              result = sub_8041A7A(a3, a1, v9, (char *)v19 + 1, v19);
              break;
            case 9:
              result = sub_8041B98(a3, a1, v9, (char *)v19 + 1, v19);
              break;
            case 10:
              result = sub_8041C5C(a3);
              break;
            case 11:
              result = sub_8041DFC(a3, a1, v9, (char *)v19 + 1, v19);
              break;
            case 12:
              result = sub_8041E90(a3);
              break;
            case 13:
              result = sub_804205E(a3, a1, v9);
              break;
            case 14:
              result = sub_80420DE(a3, a1, v9, (char *)v19 + 1, v19);
              break;
            case 15:
              result = sub_80421E0(a3, a1, v9);
              break;
            case 16:
              result = sub_804229C(a3);
              break;
            case 17:
              result = sub_8042430(a3);
              break;
            case 18:
              result = sub_80425C8(a3);
              break;
            case 19:
              result = sub_80427B6(a3);
              break;
            case 20:
              result = sub_8044354(a3, a1, v9, a2, (char *)v19 + 1, v19);
              break;
            case 21:
              result = sub_8042950(a3);
              break;
            case 22:
              result = sub_8042B58(a3);
              break;
            case 23:
              result = sub_8042F78(a3);
              break;
            case 24:
              result = sub_8042D42(a3);
              break;
            case 25:
              result = sub_8044718(a3);
              break;
            case 26:
              result = sub_8043126(a3, a1, v9, (char *)v19 + 1, v19);
              break;
            case 27:
              result = sub_80432BE(a3, a1, v9);
              break;
            case 28:
              result = sub_80434A4(a3);
              break;
            case 29:
              result = sub_8043B1C(a3, a1, v9, a2, (char *)v19 + 1, v19);
              break;
            case 30:
              result = sub_8043688(a3, a1, v9, (char *)v19 + 1, v19);
              break;
            case 31:
              result = sub_8043710(a3, a1, v9, (char *)v19 + 1, v19);
              break;
            case 32:
              result = sub_8043764(a3, a1, v9, (char *)v19 + 1, v19);
              break;
            case 33:
              result = sub_80438FA(a3, a1, v9);
              break;
            case 34:
              result = sub_804397C(a3, a1, v9);
              break;
            case 35:
              result = sub_8043A00(a3, a1, v9, (char *)v19 + 1, v19);
              break;
            case 36:
              result = sub_8043CC4(a3);
              break;
            case 37:
              result = sub_8044514(a3, a1, v9);
              break;
            case 38:
              result = sub_804463C(a3, a1, v9, a2, (char *)v19 + 1, v19);
              break;
            case 39:
              result = sub_8043F1C(a3);
              break;
            case 40:
              result = sub_80448D4(a3);
              break;
            case 41:
              result = sub_8044D1A(a3);
              break;
            case 42:
              result = sub_8044C6A(a3);
              break;
            case 43:
              result = sub_8044CA8(a3);
              break;
            default:
              break;
          }
        }
      }
      else
      {
        if ( !v10[9] )
          goto LABEL_22;
        if ( v13 == 3 )
        {
          result = v10[10];
          v18 = v10[11];
          if ( (unsigned __int16)(result + ((_WORD)v18 << 8)) < 0x42u )
          {
            v15 = 12 * (result + (v18 << 8));
            v16 = (unsigned __int8 *)&unk_8065844;
            goto LABEL_21;
          }
        }
        else
        {
          if ( v13 >= 3 )
            goto LABEL_22;
          result = v10[10];
          v17 = v10[11];
          if ( (unsigned __int16)(result + ((_WORD)v17 << 8)) < 0x104u )
          {
            result = byte_80559A4[0x2000 * v17 + 5 + 32 * result];
            goto LABEL_22;
          }
        }
      }
      ++v9;
      v11 += 28;
      v10 += 25;
    }
    while ( v9 < 4 );
  }
  return result;
}


// Function: sub_803C704 @ 0x0803C704
void __fastcall sub_803C704(unsigned __int8 *a1, int a2, unsigned __int8 *a3, int a4)
{
  int v6; // r6
  bool v7; // zf
  int v8; // r8
  unsigned __int8 *v9; // r7
  char v10; // r9
  __int16 v11; // [sp+8h] [bp-38h] BYREF
  unsigned __int8 v12[2]; // [sp+Ch] [bp-34h] BYREF
  unsigned __int8 v13; // [sp+Eh] [bp-32h]
  char v14; // [sp+Fh] [bp-31h]
  unsigned __int8 v15[4]; // [sp+10h] [bp-30h] BYREF
  int v16; // [sp+14h] [bp-2Ch]
  unsigned __int8 v17; // [sp+18h] [bp-28h]
  char v18; // [sp+19h] [bp-27h]
  char v19; // [sp+1Ah] [bp-26h]
  int v20; // [sp+1Ch] [bp-24h] BYREF

  v20 = a2;
  v6 = 0;
  v11 = 0;
  v7 = a1 == 0;
  if ( a1 )
    v7 = a3 == 0;
  if ( !v7 )
  {
    sub_803A48C(a1, 38, (int)a3, a4);
    sub_802EEAC((unsigned __int8)(*a1 + 6), 0x2Bu, (unsigned __int8)(a1[2] - 6));
    sub_802EEAC((unsigned __int8)(*a1 + 6), 0x47u, (unsigned __int8)(a1[2] - 6));
    sub_802EEAC((unsigned __int8)(*a1 + 6), 0x63u, (unsigned __int8)(a1[2] - 6));
    sub_80404A6(v15, 0, &v20);
    if ( v15[0] == 7 )
    {
      if ( byte_80559A4[0x2000 * a3[1] + 8 + 32 * *a3] )
        v15[0] = 6;
      v6 = (unsigned __int8)(byte_80559A4[0x2000 * a3[1] + 32 * *a3] + 1);
    }
    v18 = 0;
    v19 = 0;
    v8 = 0;
    v9 = a3;
    v10 = 15;
    do
    {
      a1[1] = v10;
      if ( v9[6] != 255 )
      {
        v12[0] = *a1 + 9;
        v12[1] = a1[1] + 9;
        v13 = -106;
        v14 = 0;
        v16 = *(_DWORD *)(*(_DWORD *)&byte_80559A4[0x2000 * a3[1] + 28 + 32 * *a3] + 4 * (v6 + v9[6]));
        v17 = (unsigned __int8)sub_803071C(*(unsigned __int8 **)(*(_DWORD *)&byte_80559A4[0x2000 * a3[1] + 28 + 32 * *a3]
                                                               + 4 * (v6 + v9[6])));
        sub_803E4F4(0, (unsigned __int8)v8, v15, v13, (char *)&v11 + 1, &v11);
        sub_803A65E(v12, v15, 0, HIBYTE(v11), v11);
      }
      ++v8;
      v10 += 28;
      ++v9;
    }
    while ( v8 < 4 );
  }
  JUMPOUT(0x803D0BC);
}


// Function: sub_803C850 @ 0x0803C850
int __fastcall sub_803C850(unsigned __int8 *a1, int a2, int a3)
{
  int result; // r0
  int v6; // r7
  bool v7; // zf
  int v8; // r5
  int v9; // r2
  int v10; // r3
  _BYTE *v11; // r0
  int v12; // r1
  int v13; // r2
  int v14; // r3
  int v15; // r2
  int v16; // r3
  _BYTE *v17; // r10
  int v18; // r7
  unsigned __int8 v19; // r5
  int v20; // r9
  unsigned __int8 v21; // r0
  int v22; // r6
  unsigned __int8 v23; // r0
  __int16 v24; // [sp+8h] [bp-28h] BYREF
  unsigned __int8 v25; // [sp+Ch] [bp-24h] BYREF
  unsigned __int8 v26; // [sp+Dh] [bp-23h]
  unsigned __int8 v27; // [sp+Eh] [bp-22h]
  unsigned __int8 v28; // [sp+Fh] [bp-21h]

  result = 0;
  v24 = 0;
  v6 = 0;
  v7 = a1 == 0;
  if ( a1 )
    v7 = a3 == 0;
  if ( !v7 )
  {
    v8 = a3 + 4;
    sub_8030648(&unk_20001B6C, 0x94u);
    sub_803A48C(a1, 38, v9, v10);
    v11 = (_BYTE *)(a3 + 4);
    v12 = 70;
    do
    {
      if ( *(_BYTE *)(v6 + v8) == 42 )
      {
        if ( *(_BYTE *)(a3 + 74) == 32 )
        {
          v13 = a3 + 1;
          v14 = 3;
          do
          {
            *((_BYTE *)&unk_20001B6C + v6) = *(_BYTE *)(v13 + 74);
            *((_BYTE *)&unk_20001B6C + v6 + 74) = 1;
            v6 = (unsigned __int8)(v6 + 1);
            ++v13;
            --v14;
          }
          while ( v14 );
        }
        else
        {
          v15 = a3;
          v16 = 4;
          do
          {
            *((_BYTE *)&unk_20001B6C + v6) = *(_BYTE *)(v15 + 74);
            *((_BYTE *)&unk_20001B6C + v6 + 74) = 1;
            v6 = (unsigned __int8)(v6 + 1);
            ++v15;
            --v16;
          }
          while ( v16 );
        }
      }
      else
      {
        *((_BYTE *)&unk_20001B6C + v6) = *v11;
        *((_BYTE *)&unk_20001B6C + v6 + 74) = 0;
        v6 = (unsigned __int8)(v6 + 1);
      }
      ++v11;
      --v12;
    }
    while ( v12 );
    v25 = *a1 + 5;
    v26 = a1[1] + 5;
    v27 = -102;
    v28 = 12;
    v17 = &unk_20001B6C;
    v18 = 0;
    v19 = 74;
    v20 = 6;
    do
    {
      sub_802FD88(3, (int)v17, 74, v27, (int)&v24);
      v21 = v24;
      if ( v19 <= (unsigned int)(unsigned __int8)v24 )
        v21 = v19;
      LOBYTE(v24) = v21;
      v22 = 0;
      if ( v21 )
      {
        do
        {
          HIBYTE(v24) = v17[v22];
          v23 = sub_802FD88(3, (int)&v24 + 1, 1, 0, 0);
          if ( *((_BYTE *)&unk_20001B6C + v18 + v22 + 74) )
          {
            sub_802FBE8(v25, v26, v23, v28, 1);
            sub_8004BA0(3, (char *)&v24 + 1, 1, &v25, v26, 1);
          }
          else
          {
            sub_8004BA0(3, (char *)&v24 + 1, 1, &v25, v26, *((_BYTE *)&unk_20001B6C + v18 + v22 + 74));
          }
          v22 = (unsigned __int8)(v22 + 1);
        }
        while ( v22 < (unsigned __int8)v24 );
      }
      v25 = *a1 + 4;
      v26 += v28 + 1;
      result = (unsigned __int8)v24;
      v17 += (unsigned __int8)v24;
      v18 = (unsigned __int8)(v24 + v18);
      v19 -= v24;
      --v20;
    }
    while ( v20 );
  }
  return result;
}


// Function: sub_803C9E0 @ 0x0803C9E0
unsigned __int8 *__fastcall sub_803C9E0(unsigned __int8 *result, int a2, int a3, int a4)
{
  unsigned __int8 *v4; // r5
  bool v6; // zf
  unsigned __int8 v7; // r0
  char v8[4]; // [sp+0h] [bp-20h] BYREF
  unsigned __int8 v9[4]; // [sp+4h] [bp-1Ch] BYREF
  int v10; // [sp+8h] [bp-18h]
  char v11; // [sp+Ch] [bp-14h]
  char v12; // [sp+Dh] [bp-13h]

  v4 = result;
  v6 = result == 0;
  if ( result )
    v6 = a3 == 0;
  if ( !v6 )
  {
    sub_803A48C(result, 38, a3, a4);
    if ( *(_BYTE *)(a3 + 4) )
      v7 = 3;
    else
      v7 = 7;
    v9[0] = v7;
    v8[0] = *v4 + 5;
    v8[1] = v4[1] + 5;
    v8[2] = -102;
    v8[3] = 12;
    v12 = 0;
    v11 = 70;
    v10 = a3 + 5;
    return (unsigned __int8 *)sub_803A76A(v8, v9, 6, 1);
  }
  return result;
}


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


// Function: sub_803CECC @ 0x0803CECC
void __fastcall sub_803CECC(unsigned __int8 *a1, int a2, int a3, int a4)
{
  bool v6; // zf
  int v7; // r6
  int v8; // r7
  char v9; // r8
  int v10; // r0
  bool v11; // zf
  unsigned __int8 v12; // r1
  int v13; // r2
  bool v14; // zf
  unsigned __int8 v15; // r0
  unsigned __int8 v16; // r0
  int v17; // r5
  const char *v18; // r0
  unsigned __int8 v19; // [sp+8h] [bp-38h] BYREF
  unsigned __int8 v20; // [sp+9h] [bp-37h]
  unsigned __int8 v21; // [sp+Ah] [bp-36h]
  char v22; // [sp+Bh] [bp-35h]
  unsigned __int8 v23; // [sp+Ch] [bp-34h] BYREF
  _BYTE v24[3]; // [sp+Dh] [bp-33h] BYREF
  unsigned __int8 v25[4]; // [sp+10h] [bp-30h] BYREF
  const char *v26; // [sp+14h] [bp-2Ch]
  unsigned __int8 v27; // [sp+18h] [bp-28h]
  char v28; // [sp+19h] [bp-27h]
  int v29; // [sp+1Ch] [bp-24h] BYREF

  v29 = a2;
  v6 = a1 == 0;
  if ( a1 )
    v6 = a3 == 0;
  if ( !v6 )
  {
    sub_803A48C(a1, 38, a3, a4);
    sub_802EEAC((unsigned __int8)(*a1 + 6), 0x2Bu, (unsigned __int8)(a1[2] - 6));
    sub_802EEAC((unsigned __int8)(*a1 + 6), 0x47u, (unsigned __int8)(a1[2] - 6));
    sub_802EEAC((unsigned __int8)(*a1 + 6), 0x63u, (unsigned __int8)(a1[2] - 6));
    v7 = 0;
    v8 = a3;
    v9 = 15;
    do
    {
      v10 = *(unsigned __int8 *)(v8 + 6);
      v11 = v10 == 255;
      if ( v10 == 255 )
        v11 = *(unsigned __int8 *)(v8 + 7) == 255;
      if ( !v11 )
      {
        a1[1] = v9;
        v19 = *a1 + 9;
        v12 = a1[1] + 5;
        v20 = v12;
        v21 = 21;
        v22 = 19;
        v13 = *(unsigned __int8 *)(a3 + 15);
        v14 = v13 == v7 + 1;
        if ( v13 != v7 + 1 )
          v14 = *(unsigned __int8 *)(a3 + 14) == v7 + 1;
        if ( v14 )
        {
          sub_802FBE8(v19, v12, 21, 19, 1);
          sub_802F358((unsigned __int8)(*a1 + 11), (unsigned __int8)(a1[1] + 7), (char *)(v8 + 6), 0, 1);
        }
        else
        {
          sub_802F358((unsigned __int8)(*a1 + 11), (unsigned __int8)(a1[1] + 7), (char *)(v8 + 6), 0, 0);
        }
        v19 = *a1 + 31;
        v20 = a1[1] + 9;
        v21 = 24;
        v22 = 12;
        v25[0] = 7;
        v28 = 0;
        sub_802FD28((int)"[  ]", 5);
        v27 = v15;
        v26 = "[  ]";
        sub_803A5D4(&v19, v25, 0);
        v19 = *a1 + 37;
        v20 = a1[1] + 11;
        v21 = 12;
        v22 = 7;
        v25[0] = 1;
        v28 = 1;
        sub_802FD28(v8 + 6, 2);
        v27 = v16;
        v26 = (const char *)(v8 + 6);
        sub_803A5D4(&v19, v25, 0);
        v19 = *a1 + 59;
        v20 = a1[1] + 9;
        v21 = 102;
        v22 = 12;
        v28 = 0;
        v17 = sub_802FBA8((_BYTE *)(v8 + 6));
        sub_80404A6(v25, 0, &v29);
        if ( v25[0] == 3 )
        {
          v27 = (unsigned __int8)sub_803071C(*(unsigned __int8 **)(v17 + 4));
          v18 = *(const char **)(v17 + 4);
        }
        else
        {
          if ( *(_BYTE *)v17 )
            v25[0] = 6;
          v27 = (unsigned __int8)sub_803071C(*(unsigned __int8 **)(v17 + 8));
          v18 = *(const char **)(v17 + 8);
        }
        v26 = v18;
        sub_803E4F4(0, (unsigned __int8)v7, v25, v21, v24, &v23);
        sub_803A65E(&v19, v25, 0, v24[0], v23);
      }
      ++v7;
      v9 += 28;
      v8 += 2;
    }
    while ( v7 < 4 );
  }
}


// Function: sub_803D0CC @ 0x0803D0CC
void __fastcall sub_803D0CC(unsigned __int8 *a1, int a2, int a3, int a4)
{
  int v5; // r7
  bool v6; // zf
  int v7; // r5
  char v8; // r6
  char v9; // r0
  char v10; // r0
  __int16 v11; // [sp+8h] [bp-28h] BYREF
  unsigned __int8 v12; // [sp+Ch] [bp-24h] BYREF
  char v13; // [sp+Dh] [bp-23h]
  char v14; // [sp+Eh] [bp-22h]
  char v15; // [sp+Fh] [bp-21h]
  unsigned __int8 v16[4]; // [sp+10h] [bp-20h] BYREF
  int v17; // [sp+14h] [bp-1Ch]
  char v18; // [sp+18h] [bp-18h]
  char v19; // [sp+19h] [bp-17h]
  char v20; // [sp+1Ah] [bp-16h]

  v5 = a3;
  v11 = 0;
  v6 = a1 == 0;
  if ( a1 )
    v6 = a3 == 0;
  if ( !v6 )
  {
    sub_803A48C(a1, 38, a3, a4);
    sub_802EEAC((unsigned __int8)(*a1 + 6), 0x2Bu, (unsigned __int8)(a1[2] - 6));
    sub_802EEAC((unsigned __int8)(*a1 + 6), 0x47u, (unsigned __int8)(a1[2] - 6));
    sub_802EEAC((unsigned __int8)(*a1 + 6), 0x63u, (unsigned __int8)(a1[2] - 6));
    v7 = 0;
    v8 = 15;
    do
    {
      a1[1] = v8;
      v19 = 0;
      v16[0] = 7;
      v20 = 0;
      v17 = v5 + 6;
      sub_802FD28(v5 + 6, 3);
      v18 = v9;
      v12 = *a1 + 10;
      v13 = a1[1] + 9;
      v14 = 18;
      v15 = 12;
      sub_803A5D4(&v12, v16, 0);
      sub_80404A6(0, v16, 0);
      v19 = 0;
      v17 = v5 + 9;
      sub_802FD28(v5 + 9, 16);
      v18 = v10;
      v12 = *a1 + 30;
      v13 = a1[1] + 9;
      v14 = -124;
      sub_803E4F4(0, (unsigned __int8)v7, v16, 132, (char *)&v11 + 1, &v11);
      sub_803A65E(&v12, v16, 0, HIBYTE(v11), v11);
      ++v7;
      v8 += 28;
      v5 += 19;
    }
    while ( v7 < 4 );
  }
}


// Function: sub_803D1DE @ 0x0803D1DE
void __fastcall sub_803D1DE(unsigned __int8 *a1, int a2, int a3, int a4)
{
  int v5; // r7
  bool v6; // zf
  int v7; // r5
  char i; // r6
  int v9; // r0
  char v10; // r0
  char v11; // r0
  char v12; // r0
  __int16 v13; // [sp+8h] [bp-28h] BYREF
  unsigned __int8 v14; // [sp+Ch] [bp-24h] BYREF
  char v15; // [sp+Dh] [bp-23h]
  char v16; // [sp+Eh] [bp-22h]
  char v17; // [sp+Fh] [bp-21h]
  unsigned __int8 v18[4]; // [sp+10h] [bp-20h] BYREF
  int v19; // [sp+14h] [bp-1Ch]
  char v20; // [sp+18h] [bp-18h]
  char v21; // [sp+19h] [bp-17h]
  char v22; // [sp+1Ah] [bp-16h]

  v5 = a3;
  v13 = 0;
  v6 = a1 == 0;
  if ( a1 )
    v6 = a3 == 0;
  if ( !v6 )
  {
    sub_803A48C(a1, 38, a3, a4);
    sub_802EEAC((unsigned __int8)(*a1 + 6), 0x2Bu, (unsigned __int8)(a1[2] - 6));
    sub_802EEAC((unsigned __int8)(*a1 + 6), 0x47u, (unsigned __int8)(a1[2] - 6));
    sub_802EEAC((unsigned __int8)(*a1 + 6), 0x63u, (unsigned __int8)(a1[2] - 6));
    v7 = 0;
    for ( i = 15; ; i += 28 )
    {
      a1[1] = i;
      v9 = *(unsigned __int8 *)(v5 + 6);
      if ( !*(_BYTE *)(v5 + 6) )
        break;
      if ( v9 == 1 )
      {
        v21 = 0;
        v18[0] = 7;
        v22 = 0;
        v19 = v5 + 7;
        sub_802FD28(v5 + 7, 2);
        v20 = v11;
        v14 = *a1 + 10;
        v15 = a1[1] + 9;
        v16 = 12;
        v17 = 12;
        sub_803A5D4(&v14, v18, 0);
        sub_80404A6(0, v18, 0);
        v21 = 0;
        v19 = v5 + 9;
        sub_802FD28(v5 + 9, 16);
        v20 = v12;
        v14 = *a1 + 24;
        v15 = a1[1] + 9;
        v16 = -118;
        v17 = 12;
        sub_803E4F4(0, (unsigned __int8)v7, v18, 138, (char *)&v13 + 1, &v13);
        goto LABEL_9;
      }
LABEL_10:
      ++v7;
      v5 += 19;
      if ( v7 >= 4 )
        return;
    }
    sub_80404A6(v9, v18, 0);
    v21 = 0;
    v22 = 0;
    v19 = v5 + 9;
    sub_802FD28(v5 + 9, 16);
    v20 = v10;
    v14 = *a1 + 10;
    v15 = a1[1] + 9;
    v16 = -106;
    v17 = 12;
    sub_803E4F4(0, (unsigned __int8)v7, v18, 150, (char *)&v13 + 1, &v13);
LABEL_9:
    sub_803A65E(&v14, v18, 0, HIBYTE(v13), v13);
    goto LABEL_10;
  }
}


// Function: sub_803D34C @ 0x0803D34C
int __fastcall sub_803D34C(int a1, int a2, int a3, int a4)
{
  int v4; // r3
  void *v5; // r0
  unsigned __int8 v6; // r0
  char v7; // r0
  char v8; // r0
  char v9; // r0
  char v10; // r0
  char v11; // r0
  char v12; // r0
  unsigned __int8 v13; // r0
  char v14; // r0
  char *v15; // r0
  char v16; // r0
  char v17; // r0
  int result; // r0
  int v19; // [sp+8h] [bp-28h] BYREF
  __int16 v20; // [sp+Ch] [bp-24h] BYREF
  unsigned __int8 v21[4]; // [sp+10h] [bp-20h] BYREF
  char *v22; // [sp+14h] [bp-1Ch]
  char v23; // [sp+18h] [bp-18h]
  char v24; // [sp+19h] [bp-17h]
  char v25; // [sp+1Ah] [bp-16h]
  int v26[5]; // [sp+1Ch] [bp-14h] BYREF

  v20 = 0;
  v19 = 6145;
  v26[0] = (int)&unk_804CB38;
  sub_803A74A((unsigned __int8 *)&v19, v26, 0, a4);
  LOWORD(v19) = 8449;
  switch ( byte_2000107B )
  {
    case 1:
      v5 = &unk_804CC44;
      goto LABEL_11;
    case 0:
      goto LABEL_12;
    case 3:
      v5 = &unk_804CC5C;
      goto LABEL_11;
  }
  if ( (unsigned __int8)byte_2000107B < 3u )
  {
    v5 = &unk_804CC4C;
LABEL_11:
    v26[0] = (int)v5;
    sub_803A74A((unsigned __int8 *)&v19, v26, 0, v4);
    goto LABEL_12;
  }
  if ( byte_2000107B == 4 )
  {
    v5 = &unk_804CC54;
    goto LABEL_11;
  }
LABEL_12:
  HIBYTE(v19) = 0;
  v25 = 0;
  if ( !byte_2000107C )
  {
    if ( byte_2000104D < 0 )
    {
      if ( (byte_2000104D & 0x20) != 0 )
        v6 = 8;
      else
        v6 = 7;
    }
    else
    {
      if ( (byte_2000104D & 0x20) != 0 )
      {
        v21[0] = 4;
        v7 = 20;
LABEL_23:
        BYTE1(v19) = v7;
        LOBYTE(v19) = 33;
        BYTE2(v19) = -100;
        sub_802FD28((int)&byte_2000107D, 16);
        v23 = v8;
        v22 = &byte_2000107D;
        v24 = 0;
        sub_803E4F4(0, 0, v21, BYTE2(v19), (char *)&v20 + 1, &v20);
        sub_803A65E((unsigned __int8 *)&v19, v21, 0, HIBYTE(v20), v20);
        qmemcpy(&v19, "!%0", 3);
        v21[0] = 1;
        sub_802FD28((int)&byte_2000108D, 8);
        v23 = v9;
        v22 = &byte_2000108D;
        v24 = 0;
        sub_803A5D4((unsigned __int8 *)&v19, v21, 0);
        goto LABEL_28;
      }
      v6 = 3;
    }
    v21[0] = v6;
    v7 = 23;
    goto LABEL_23;
  }
  if ( byte_2000107C == 1 )
  {
    if ( (byte_2000104D & 0x20) != 0 )
    {
      v21[0] = 4;
      v10 = 25;
    }
    else
    {
      v21[0] = 3;
      v10 = 28;
    }
    BYTE1(v19) = v10;
    LOBYTE(v19) = 33;
    BYTE2(v19) = -100;
    sub_802FD28((int)&byte_2000108D, 8);
    v23 = v11;
    v22 = &byte_2000108D;
    v24 = 0;
    sub_803E4F4(0, 0, v21, BYTE2(v19), (char *)&v20 + 1, &v20);
    sub_803A65E((unsigned __int8 *)&v19, v21, 0, HIBYTE(v20), v20);
  }
LABEL_28:
  if ( byte_20001095 )
  {
    v19 = 13569;
    v26[0] = (int)&unk_804CB5C;
    sub_803A74A((unsigned __int8 *)&v19, v26, 0, v4);
  }
  if ( byte_200010B9 )
    v12 = -124;
  else
    v12 = -100;
  BYTE2(v19) = v12;
  LOWORD(v19) = 13089;
  v24 = 0;
  v25 = 0;
  if ( !(_BYTE)word_20001096 )
  {
    if ( byte_2000104D < 0 )
    {
      if ( (byte_2000104D & 0x20) != 0 )
        v13 = 8;
      else
        v13 = 7;
    }
    else
    {
      if ( (byte_2000104D & 0x20) != 0 )
      {
        v21[0] = 4;
        BYTE1(v19) -= 3;
LABEL_45:
        sub_802FD28((int)&word_20001096 + 1, 16);
        v23 = v14;
        v15 = (char *)&word_20001096 + 1;
LABEL_54:
        v22 = v15;
        sub_803E4F4(0, 1, v21, BYTE2(v19), (char *)&v20 + 1, &v20);
        sub_803A65E((unsigned __int8 *)&v19, v21, 0, HIBYTE(v20), v20);
        goto LABEL_55;
      }
      v13 = 3;
    }
    v21[0] = v13;
    goto LABEL_45;
  }
  if ( (unsigned __int8)word_20001096 == 2 )
  {
    if ( (byte_2000104D & 0x20) != 0 )
    {
      v21[0] = 4;
      BYTE1(v19) -= 3;
    }
    else
    {
      v21[0] = 3;
    }
    sub_802FD28((int)&unk_200010AF, 10);
    v23 = v17;
    v15 = (char *)&unk_200010AF;
    goto LABEL_54;
  }
  if ( (unsigned __int8)word_20001096 < 2u )
  {
    if ( (byte_2000104D & 0x20) != 0 )
    {
      v21[0] = 4;
      BYTE1(v19) -= 3;
    }
    else
    {
      v21[0] = 3;
    }
    sub_802FD28((int)&unk_200010A7, 8);
    v23 = v16;
    v15 = (char *)&unk_200010A7;
    goto LABEL_54;
  }
LABEL_55:
  if ( byte_200010B9 )
  {
    v19 = 13486;
    v26[0] = (int)&unk_804CD24;
    sub_803A74A((unsigned __int8 *)&v19, v26, 0, v4);
  }
  result = ((unsigned __int8)byte_2000107A >> 5) & 3;
  if ( result == 1 )
  {
    v19 = 421270785;
    return sub_802FBE8(1u, 0x15u, 28, 25, 1);
  }
  else if ( result == 2 )
  {
    v19 = 432411905;
    return sub_802FBE8(1u, 0x15u, 198, 25, 1);
  }
  return result;
}


// Function: sub_803D6B8 @ 0x0803D6B8
int __fastcall sub_803D6B8(int a1, int a2, int a3, int a4)
{
  int v4; // r3
  void *v5; // r0
  unsigned __int8 v6; // r0
  char v7; // r0
  char *v8; // r0
  char v9; // r0
  unsigned __int8 v10; // r0
  char v11; // r0
  char v12; // r0
  char v13; // r0
  int v14; // r0
  char v15; // r0
  char v16; // r0
  char v17; // r0
  char v18; // r0
  int v19; // r0
  char v20; // r1
  char v21; // r0
  int result; // r0
  int v23; // [sp+8h] [bp-28h] BYREF
  __int16 v24; // [sp+Ch] [bp-24h] BYREF
  unsigned __int8 v25[4]; // [sp+10h] [bp-20h] BYREF
  char *v26; // [sp+14h] [bp-1Ch]
  char v27; // [sp+18h] [bp-18h]
  char v28; // [sp+19h] [bp-17h]
  char v29; // [sp+1Ah] [bp-16h]
  int v30[5]; // [sp+1Ch] [bp-14h] BYREF

  v24 = 0;
  v23 = 5889;
  v30[0] = (int)&unk_804CB38;
  sub_803A74A((unsigned __int8 *)&v23, v30, 0, a4);
  LOWORD(v23) = 8193;
  switch ( byte_2000107B )
  {
    case 1:
      v5 = &unk_804CCD4;
      goto LABEL_11;
    case 0:
      goto LABEL_12;
    case 3:
      v5 = &unk_804CCEC;
      goto LABEL_11;
  }
  if ( (unsigned __int8)byte_2000107B < 3u )
  {
    v5 = &unk_804CCDC;
LABEL_11:
    v30[0] = (int)v5;
    sub_803A74A((unsigned __int8 *)&v23, v30, 0, v4);
    goto LABEL_12;
  }
  if ( byte_2000107B == 4 )
  {
    v5 = &unk_804CCE4;
    goto LABEL_11;
  }
LABEL_12:
  LOWORD(v23) = 6433;
  BYTE2(v23) = -100;
  v28 = 0;
  v29 = 0;
  if ( !byte_2000107C )
  {
    if ( byte_2000104D < 0 )
    {
      if ( (byte_2000104D & 0x20) != 0 )
        v6 = 8;
      else
        v6 = 7;
    }
    else
    {
      if ( (byte_2000104D & 0x20) != 0 )
      {
        v25[0] = 4;
        BYTE1(v23) -= 3;
LABEL_21:
        sub_802FD28((int)&byte_2000107D, 16);
        v27 = v7;
        v8 = &byte_2000107D;
        goto LABEL_27;
      }
      v6 = 3;
    }
    v25[0] = v6;
    goto LABEL_21;
  }
  if ( byte_2000107C != 1 )
    goto LABEL_28;
  if ( (byte_2000104D & 0x20) != 0 )
  {
    v25[0] = 4;
    BYTE1(v23) -= 3;
  }
  else
  {
    v25[0] = 3;
  }
  sub_802FD28((int)&byte_2000108D, 8);
  v27 = v9;
  v8 = &byte_2000108D;
LABEL_27:
  v26 = v8;
  sub_803E4F4(0, 0, v25, BYTE2(v23), (char *)&v24 + 1, &v24);
  sub_803A65E((unsigned __int8 *)&v23, v25, 0, HIBYTE(v24), v24);
LABEL_28:
  if ( byte_20001095 )
  {
    v23 = 12801;
    v30[0] = (int)&unk_804CB5C;
    sub_803A74A((unsigned __int8 *)&v23, v30, 0, v4);
  }
  HIBYTE(v23) = 0;
  v29 = 0;
  if ( !(_BYTE)word_20001096 )
  {
    if ( byte_2000104D < 0 )
    {
      if ( (byte_2000104D & 0x20) != 0 )
        v10 = 8;
      else
        v10 = 7;
    }
    else
    {
      if ( (byte_2000104D & 0x20) != 0 )
      {
        v25[0] = 4;
        v11 = 40;
LABEL_42:
        BYTE1(v23) = v11;
        if ( byte_200010B9 )
          v12 = -124;
        else
          v12 = -100;
        BYTE2(v23) = v12;
        LOBYTE(v23) = 33;
        sub_802FD28((int)&word_20001096 + 1, 16);
        v27 = v13;
        v26 = (char *)&word_20001096 + 1;
        v28 = 0;
        sub_803E4F4(0, 1, v25, BYTE2(v23), (char *)&v24 + 1, &v24);
        sub_803A65E((unsigned __int8 *)&v23, v25, 0, HIBYTE(v24), v24);
        qmemcpy(&v23, "!88", 3);
        v25[0] = 2;
        sub_802FD28((int)&unk_200010AF, 10);
        v27 = v14;
        v26 = (char *)&unk_200010AF;
        v28 = 2;
        sub_8030046(&unk_200010AF, v14);
        sub_803A5D4((unsigned __int8 *)&v23, v25, 0);
        qmemcpy(&v23, "g90", 3);
        v25[0] = 1;
        sub_802FD28((int)&unk_200010A7, 8);
        v27 = v15;
        v26 = (char *)&unk_200010A7;
        v28 = 0;
        goto LABEL_58;
      }
      v10 = 3;
    }
    v25[0] = v10;
    v11 = 43;
    goto LABEL_42;
  }
  if ( (unsigned __int8)word_20001096 == 2 )
  {
    if ( (byte_2000104D & 0x20) != 0 )
    {
      v25[0] = 4;
      v21 = 45;
    }
    else
    {
      v25[0] = 3;
      v21 = 48;
    }
    BYTE1(v23) = v21;
    LOBYTE(v23) = 33;
    BYTE2(v23) = -124;
    sub_802FD28((int)&unk_200010AF, 10);
    v27 = v19;
    v26 = (char *)&unk_200010AF;
    v20 = 0;
    goto LABEL_57;
  }
  if ( (unsigned __int8)word_20001096 < 2u )
  {
    if ( (byte_2000104D & 0x20) != 0 )
    {
      v25[0] = 4;
      v16 = 40;
    }
    else
    {
      v25[0] = 3;
      v16 = 43;
    }
    BYTE1(v23) = v16;
    if ( byte_200010B9 )
      v17 = -124;
    else
      v17 = -100;
    BYTE2(v23) = v17;
    LOBYTE(v23) = 33;
    sub_802FD28((int)&unk_200010A7, 8);
    v27 = v18;
    v26 = (char *)&unk_200010A7;
    v28 = 0;
    sub_803E4F4(0, 1, v25, BYTE2(v23), (char *)&v24 + 1, &v24);
    sub_803A65E((unsigned __int8 *)&v23, v25, 0, HIBYTE(v24), v24);
    qmemcpy(&v23, "!88", 3);
    v25[0] = 2;
    sub_802FD28((int)&unk_200010AF, 10);
    v27 = v19;
    v26 = (char *)&unk_200010AF;
    v20 = 2;
LABEL_57:
    v28 = v20;
    sub_8030046(&unk_200010AF, v19);
LABEL_58:
    sub_803A5D4((unsigned __int8 *)&v23, v25, 0);
  }
  if ( byte_200010B9 )
  {
    v23 = 11438;
    v30[0] = (int)&unk_804CD24;
    sub_803A74A((unsigned __int8 *)&v23, v30, 0, v4);
  }
  result = ((unsigned __int8)byte_2000107A >> 5) & 3;
  if ( result == 1 )
  {
    v23 = 421275905;
    return sub_802FBE8(1u, 0x29u, 28, 25, 1);
  }
  else if ( result == 2 )
  {
    v23 = 432417025;
    return sub_802FBE8(1u, 0x29u, 198, 25, 1);
  }
  return result;
}


// Function: sub_803DAAE @ 0x0803DAAE
void __fastcall sub_803DAAE(int a1, int a2, int a3, int a4)
{
  int v4; // r4
  char v5; // r5
  _DWORD *v6; // r6
  int v7; // r0
  unsigned __int8 v8; // [sp+8h] [bp-28h] BYREF
  unsigned __int8 v9; // [sp+9h] [bp-27h] BYREF
  _BYTE v10[2]; // [sp+Ah] [bp-26h] BYREF
  unsigned __int8 v11; // [sp+Ch] [bp-24h] BYREF
  char v12; // [sp+Dh] [bp-23h]
  unsigned __int8 v13; // [sp+Eh] [bp-22h]
  char v14; // [sp+Fh] [bp-21h]
  unsigned __int8 v15[4]; // [sp+10h] [bp-20h] BYREF
  int v16; // [sp+14h] [bp-1Ch]
  unsigned __int8 v17; // [sp+18h] [bp-18h]
  char v18; // [sp+19h] [bp-17h]
  char v19; // [sp+1Ah] [bp-16h]

  v10[0] = 0;
  v9 = 0;
  v18 = 0;
  v19 = 0;
  v4 = 0;
  v5 = 7;
  v6 = &dword_20001044;
  do
  {
    v11 = 10;
    v13 = -110;
    v14 = 29;
    v12 = v5;
    sub_803A48C(&v11, 38, a3, a4);
    if ( *((unsigned __int8 *)v6 + 594) != 255 )
    {
      sub_80404A6(v15, 0, &v8);
      v7 = 16 * *((unsigned __int8 *)v6 + 594) + 134622372;
      if ( v15[0] == 7 )
      {
        if ( byte_8062CA5[16 * *((unsigned __int8 *)v6 + 594) + 1] )
          v15[0] = 6;
      }
      v11 += 5;
      v12 += 9;
      v13 = -118;
      v14 = 12;
      v17 = (unsigned __int8)sub_803071C(*(unsigned __int8 **)(v7 + 4 * v8 + 4));
      v16 = *((_DWORD *)&unk_8062CA4 + 4 * *((unsigned __int8 *)v6 + 594) + v8 + 1);
      sub_803E4F4(12, (unsigned __int8)v4, v15, v13, v10, &v9);
      sub_803A65E(&v11, v15, 0, v10[0], v9);
    }
    ++v4;
    v6 = (_DWORD *)((char *)v6 + 50);
    v5 += 28;
  }
  while ( v4 < 4 );
}


// Function: sub_803DB9E @ 0x0803DB9E
void sub_803DB9E()
{
  int v0; // r4
  char v1; // r5
  _DWORD *i; // r9
  int v3; // r7
  int v4; // r0
  unsigned __int8 v5; // [sp+8h] [bp-30h] BYREF
  char v6; // [sp+9h] [bp-2Fh]
  unsigned __int8 v7; // [sp+Ah] [bp-2Eh]
  char v8; // [sp+Bh] [bp-2Dh]
  __int16 v9; // [sp+Ch] [bp-2Ch] BYREF
  _BYTE v10[2]; // [sp+Eh] [bp-2Ah] BYREF
  unsigned __int8 v11[4]; // [sp+10h] [bp-28h] BYREF
  int v12; // [sp+14h] [bp-24h]
  unsigned __int8 v13; // [sp+18h] [bp-20h]
  char v14; // [sp+19h] [bp-1Fh]
  char v15; // [sp+1Ah] [bp-1Eh]

  v9 = 0;
  v15 = 0;
  v14 = 0;
  v0 = 0;
  v1 = 7;
  for ( i = &dword_20001044; ; i = (_DWORD *)((char *)i + 50) )
  {
    v5 = 10;
    v7 = -110;
    v8 = 29;
    v6 = v1;
    sub_803E2BE(&v5, (unsigned __int8)v0);
    if ( *((unsigned __int8 *)i + 594) != 255 )
    {
      v5 = 19;
      v6 += 10;
      v7 = -124;
      v8 = 0;
      sub_80404A6(v11, 0, v10);
      if ( v11[0] == 7 )
      {
        if ( byte_8062CA5[16 * (unsigned __int8)byte_20001293 + 2] )
          v11[0] = 6;
        v3 = (unsigned __int8)(*((_BYTE *)i + 594) + *((_BYTE *)&unk_8062CA4 + 16 * (unsigned __int8)byte_20001293) + 1);
        v13 = (unsigned __int8)sub_803071C(*(unsigned __int8 **)(*(_DWORD *)&byte_8062CA5[16
                                                                                        * (unsigned __int8)byte_20001293
                                                                                        + 11]
                                                               + 4 * v3));
        v4 = *(_DWORD *)(*(_DWORD *)&byte_8062CA5[16 * (unsigned __int8)byte_20001293 + 11] + 4 * v3);
      }
      else
      {
        v13 = (unsigned __int8)sub_803071C(*(unsigned __int8 **)(*(_DWORD *)&byte_8062CA5[16
                                                                                        * (unsigned __int8)byte_20001293
                                                                                        + 11]
                                                               + 4 * *((unsigned __int8 *)i + 594)));
        v4 = *(_DWORD *)(*(_DWORD *)&byte_8062CA5[16 * (unsigned __int8)byte_20001293 + 11]
                       + 4 * *((unsigned __int8 *)i + 594));
      }
      v12 = v4;
      sub_803E4F4(12, (unsigned __int8)v0, v11, v7, (char *)&v9 + 1, &v9);
      sub_803A65E(&v5, v11, 0, HIBYTE(v9), v9);
    }
    ++v0;
    v1 += 28;
    if ( v0 >= 4 )
      JUMPOUT(0x803E600);
  }
}


// Function: sub_803DCB4 @ 0x0803DCB4
unsigned int __fastcall sub_803DCB4(int a1, int a2, int a3, int a4)
{
  char v4; // r4
  _DWORD *v5; // r5
  int v6; // r6
  unsigned int result; // r0
  unsigned __int8 v8; // [sp+0h] [bp-40h] BYREF
  char v9; // [sp+1h] [bp-3Fh]
  char v10; // [sp+2h] [bp-3Eh]
  char v11; // [sp+3h] [bp-3Dh]
  unsigned __int8 v12[4]; // [sp+4h] [bp-3Ch] BYREF
  int *v13; // [sp+8h] [bp-38h]
  char v14; // [sp+Ch] [bp-34h]
  char v15; // [sp+Dh] [bp-33h]
  char v16; // [sp+Eh] [bp-32h]
  char v17; // [sp+10h] [bp-30h] BYREF
  int v18; // [sp+14h] [bp-2Ch] BYREF
  _DWORD v19[3]; // [sp+18h] [bp-28h] BYREF
  _DWORD v20[7]; // [sp+24h] [bp-1Ch] BYREF

  v12[0] = 2;
  v16 = 0;
  v4 = 7;
  v5 = &dword_20001044;
  v6 = 4;
  do
  {
    v8 = 10;
    v10 = -110;
    v11 = 29;
    v9 = v4;
    sub_803A48C(&v8, 38, a3, a4);
    v9 += 10;
    v11 = 0;
    v8 = 15;
    v10 = 13;
    v15 = 0;
    v14 = 3;
    sub_8030688(&v18, (_DWORD *)((char *)v5 + 619), 3u);
    v13 = &v18;
    sub_803A5D4(&v8, v12, 0);
    v8 = 31;
    v10 = 56;
    v15 = 2;
    v14 = 10;
    sub_8030688(v20, (_DWORD *)((char *)v5 + 622), 0xAu);
    v13 = v20;
    sub_803A5D4(&v8, v12, 0);
    v8 = 88;
    v10 = 6;
    v15 = 0;
    v14 = 1;
    v17 = *((_BYTE *)v5 + 632);
    v13 = (int *)&v17;
    sub_803A5D4(&v8, v12, 0);
    v8 = 95;
    v10 = 56;
    v15 = 2;
    v14 = 10;
    sub_8030688(v19, (_DWORD *)((char *)v5 + 633), 0xAu);
    v13 = v19;
    result = sub_803A5D4(&v8, v12, 0);
    v5 = (_DWORD *)((char *)v5 + 50);
    v4 += 28;
    --v6;
  }
  while ( v6 );
  return result;
}


// Function: sub_803DDD0 @ 0x0803DDD0
void sub_803DDD0()
{
  int v0; // r4
  char v1; // r5
  _DWORD *v2; // r8
  int v3; // r0
  int v4; // r1
  char v5; // r0
  unsigned __int8 v6; // [sp+8h] [bp-38h] BYREF
  char v7; // [sp+9h] [bp-37h]
  unsigned __int8 v8; // [sp+Ah] [bp-36h]
  char v9; // [sp+Bh] [bp-35h]
  __int16 v10; // [sp+Ch] [bp-34h] BYREF
  _BYTE v11[4]; // [sp+10h] [bp-30h] BYREF
  unsigned __int8 v12[4]; // [sp+14h] [bp-2Ch] BYREF
  _BYTE *v13; // [sp+18h] [bp-28h]
  unsigned __int8 v14; // [sp+1Ch] [bp-24h]
  char v15; // [sp+1Dh] [bp-23h]
  char v16; // [sp+1Eh] [bp-22h]

  v10 = 0;
  v16 = 0;
  v15 = 0;
  v0 = 0;
  v1 = 7;
  v2 = &dword_20001044;
  do
  {
    v6 = 10;
    v8 = -110;
    v9 = 29;
    v7 = v1;
    sub_803E2BE(&v6, (unsigned __int8)v0);
    v6 = 19;
    v7 += 9;
    v8 = 18;
    v9 = 0;
    v12[0] = 7;
    v14 = 3;
    v3 = *((unsigned __int8 *)v2 + 594);
    if ( v3 != 255 )
    {
      v4 = (v3 + 1) / 10;
      v11[0] = v4 + 48;
      if ( (_BYTE)v4 )
        v5 = (v3 + 1) % 10 + 48;
      else
        v5 = v3 + 49;
      v11[1] = v5;
      v11[2] = 58;
      v13 = v11;
      sub_8030046(v11, v14);
      sub_803A5D4(&v6, v12, 0);
    }
    v6 = 39;
    v8 = 114;
    v9 = 0;
    sub_80404A6(0, v12, 0);
    v14 = (unsigned __int8)sub_803071C((unsigned __int8 *)v2 + 595);
    v13 = (char *)v2 + 595;
    sub_803E4F4(12, (unsigned __int8)v0, v12, v8, (char *)&v10 + 1, &v10);
    sub_803A65E(&v6, v12, 0, HIBYTE(v10), v10);
    ++v0;
    v2 = (_DWORD *)((char *)v2 + 50);
    v1 += 28;
  }
  while ( v0 < 4 );
}


// Function: sub_803DEE4 @ 0x0803DEE4
void sub_803DEE4()
{
  int v0; // r4
  char v1; // r5
  _DWORD *v2; // r6
  char v3; // r0
  unsigned __int8 v4; // [sp+8h] [bp-48h] BYREF
  char v5; // [sp+9h] [bp-47h]
  unsigned __int8 v6; // [sp+Ah] [bp-46h]
  char v7; // [sp+Bh] [bp-45h]
  __int16 v8; // [sp+Ch] [bp-44h] BYREF
  unsigned __int8 v9[4]; // [sp+10h] [bp-40h] BYREF
  char *v10; // [sp+14h] [bp-3Ch]
  char v11; // [sp+18h] [bp-38h]
  char v12; // [sp+19h] [bp-37h]
  char v13; // [sp+1Ah] [bp-36h]
  char v14; // [sp+1Ch] [bp-34h] BYREF
  int v15; // [sp+1Dh] [bp-33h] BYREF

  v8 = 0;
  v9[0] = 3;
  v13 = 0;
  v12 = 0;
  v0 = 0;
  v1 = 7;
  v2 = &dword_20001044;
  do
  {
    v4 = 10;
    v6 = -110;
    v7 = 29;
    v5 = v1;
    sub_803E2BE(&v4, (unsigned __int8)v0);
    v4 = 19;
    v5 += 8;
    v6 = -124;
    v7 = 0;
    sub_802FD28((int)v2 + 595, 24);
    v11 = v3;
    if ( *((_BYTE *)v2 + 643) )
    {
      v14 = 42;
      sub_8030688(&v15, (_DWORD *)((char *)v2 + 595), 0x18u);
      v10 = &v14;
      ++v11;
    }
    else
    {
      v10 = (char *)v2 + 595;
    }
    sub_803E4F4(12, (unsigned __int8)v0, v9, v6, (char *)&v8 + 1, &v8);
    sub_803A65E(&v4, v9, 0, HIBYTE(v8), v8);
    ++v0;
    v2 = (_DWORD *)((char *)v2 + 50);
    v1 += 28;
  }
  while ( v0 < 4 );
}


// Function: sub_803DFB6 @ 0x0803DFB6
unsigned int __fastcall sub_803DFB6(int a1, int a2, int a3, int a4)
{
  char v4; // r4
  _DWORD *v5; // r8
  int v6; // r6
  unsigned int v7; // r0
  char v8; // r0
  int v9; // r5
  int v10; // r0
  int v11; // r0
  unsigned int result; // r0
  unsigned __int8 v13; // [sp+4h] [bp-14h] BYREF
  _BYTE v14[3]; // [sp+5h] [bp-13h] BYREF
  unsigned __int8 v15; // [sp+8h] [bp-10h] BYREF
  char v16; // [sp+9h] [bp-Fh]
  unsigned __int8 v17; // [sp+Ah] [bp-Eh]
  char v18; // [sp+Bh] [bp-Dh]
  unsigned __int8 v19[4]; // [sp+Ch] [bp-Ch] BYREF
  _BYTE *v20; // [sp+10h] [bp-8h]
  unsigned __int8 v21; // [sp+14h] [bp-4h]
  char v22; // [sp+15h] [bp-3h]
  char v23; // [sp+16h] [bp-2h]
  _BYTE v24[8]; // [sp+18h] [bp+0h] BYREF

  v13 = 0;
  v23 = 0;
  v22 = 0;
  v4 = 7;
  v5 = &dword_20001044;
  v6 = 4;
  do
  {
    v15 = 10;
    v17 = -110;
    v18 = 29;
    v16 = v4;
    sub_803A48C(&v15, 38, a3, a4);
    v15 = 15;
    v16 += 9;
    v17 = 18;
    v18 = 0;
    v19[0] = 7;
    v21 = 3;
    v7 = *((unsigned __int8 *)v5 + 594);
    if ( v7 >= 0x10 )
    {
      v9 = (int)v5 + 595;
      if ( v7 == 16 )
      {
        v15 = 15;
        v17 = -118;
        v18 = 0;
        sub_80404A6(v19, 0, v14);
        v20 = (char *)v5 + 595;
        sub_802FD28((int)v5 + 595, 24);
        sub_802FD88(v19[0], (int)v20, v10, v17, (int)&v13);
        goto LABEL_15;
      }
      v15 = 35;
      v17 = 119;
      v18 = 0;
      v19[0] = 3;
    }
    else
    {
      v24[0] = 100;
      if ( v7 >= 0xA )
      {
        if ( v7 - 10 >= 4 )
        {
          if ( v7 == 14 )
            v8 = 42;
          else
            v8 = 35;
        }
        else
        {
          v8 = v7 + 55;
        }
      }
      else
      {
        v8 = v7 + 48;
      }
      v24[1] = v8;
      v24[2] = 58;
      v20 = v24;
      sub_8030046(v24, v21);
      sub_803A5D4(&v15, v19, 0);
      v15 = 35;
      v17 = 119;
      v18 = 0;
      v19[0] = 3;
      v9 = (int)v5 + 595;
    }
    v20 = (_BYTE *)v9;
    sub_802FD28(v9, 24);
    sub_802FD88(v19[0], (int)v20, v11, v17, (int)&v13);
LABEL_15:
    v21 = v13;
    result = sub_803A5D4(&v15, v19, 0);
    v5 = (_DWORD *)((char *)v5 + 50);
    v4 += 28;
    --v6;
  }
  while ( v6 );
  return result;
}


// Function: sub_803E128 @ 0x0803E128
unsigned int sub_803E128()
{
  char v0; // r6
  char v1; // r7
  int v2; // r3
  int v3; // r2
  int v4; // r3
  char v5; // r1
  int v6; // r4
  char v7; // r0
  int v8; // r0
  int v10; // [sp+4h] [bp-24h] BYREF
  int v11[8]; // [sp+8h] [bp-20h] BYREF

  v0 = 3;
  v1 = 0;
  sub_803C078(0x29u, 0x5Au, (int)&unk_804C0E8, 0);
  if ( byte_200010F8 )
  {
    v10 = 31283;
    v11[0] = (int)&unk_804C100;
    sub_803A74A((unsigned __int8 *)&v10, v11, 0, v2);
  }
  if ( byte_200010F9 )
  {
    v10 = 31383;
    v11[0] = (int)&unk_804C108;
    sub_803A74A((unsigned __int8 *)&v10, v11, 0, v2);
  }
  sub_803C078(0x95u, 0x5Au, (int)&unk_804C0F0, 0);
  v10 = 0;
  switch ( byte_200010FA )
  {
    case 3:
      v1 = 59;
      v5 = 27;
LABEL_19:
      BYTE2(v10) = v5;
      break;
    case 5:
      v1 = 59;
      v5 = 15;
      goto LABEL_19;
    case 7:
      v1 = 62;
      v5 = 9;
      goto LABEL_19;
    case 9:
      v1 = 59;
      v5 = 7;
      goto LABEL_19;
    case 11:
      v1 = 60;
LABEL_18:
      v5 = 5;
      goto LABEL_19;
    case 13:
      v0 = 2;
      v1 = 58;
      goto LABEL_18;
  }
  v6 = 0;
  if ( byte_200010FA )
  {
    while ( 1 )
    {
      LOBYTE(v10) = v1 + v6 * (v0 + BYTE2(v10));
      v7 = *((_BYTE *)&dword_20001044 + v6 + 187);
      BYTE1(v10) = 120 - v7;
      HIBYTE(v10) = v7;
      sub_803A48C((unsigned __int8 *)&v10, 21, v3, v4);
      v8 = (unsigned __int8)byte_200010F7 - 1;
      if ( v6 != (unsigned __int8)byte_200010FA >> 1 )
        break;
      if ( v6 == v8 )
        goto LABEL_25;
      sub_802F0FA((unsigned __int8)(v10 + (BYTE2(v10) >> 1)), (unsigned __int8)(BYTE1(v10) + HIBYTE(v10) + 2), 3);
LABEL_27:
      v6 = (unsigned __int8)(v6 + 1);
      if ( v6 >= (unsigned __int8)byte_200010FA )
        return sub_802EEEC(0x39u, 0x6Eu, 91, 1u, 1);
    }
    if ( v6 != v8 )
    {
      sub_802EEAC((unsigned __int8)(v10 + (BYTE2(v10) >> 1)), (unsigned __int8)(BYTE1(v10) + HIBYTE(v10) + v0), 1);
      goto LABEL_27;
    }
LABEL_25:
    sub_8004596(
      (int)&unk_804C118,
      (unsigned __int8)(v10 + (BYTE2(v10) >> 1) - 2),
      (unsigned __int8)(BYTE1(v10) + HIBYTE(v10) + 2),
      0);
    goto LABEL_27;
  }
  return sub_802EEEC(0x39u, 0x6Eu, 91, 1u, 1);
}


// Function: sub_803E2BE @ 0x0803E2BE
unsigned __int8 *__fastcall sub_803E2BE(unsigned __int8 *result, int a2)
{
  unsigned __int8 *v2; // r4
  bool v3; // zf

  v2 = result;
  if ( !a2 )
  {
    sub_802EEAC(*result, result[1], result[2]);
    sub_802F0FA(*v2, v2[1], v2[3]);
    goto LABEL_11;
  }
  v3 = a2 == 1;
  if ( a2 != 1 )
    v3 = a2 == 2;
  if ( v3 || a2 == 3 )
  {
    sub_802EEAC((unsigned __int8)(*result + 6), result[1], (unsigned __int8)(result[2] - 6));
    sub_802F0FA(*v2, v2[1], v2[3]);
LABEL_11:
    JUMPOUT(0x803A9C0);
  }
  return result;
}


// Function: sub_803E360 @ 0x0803E360
unsigned int __fastcall sub_803E360(unsigned int result, int a2, int a3)
{
  unsigned __int8 *v3; // r4
  unsigned __int8 v4; // r0
  unsigned __int8 v5; // r0
  unsigned __int8 v6; // [sp+4h] [bp-1Ch] BYREF
  char v7; // [sp+5h] [bp-1Bh]
  char v8; // [sp+6h] [bp-1Ah]
  char v9; // [sp+7h] [bp-19h]
  unsigned __int8 v10[4]; // [sp+8h] [bp-18h] BYREF
  unsigned __int8 *v11; // [sp+Ch] [bp-14h]
  unsigned __int8 v12; // [sp+10h] [bp-10h]
  char v13; // [sp+11h] [bp-Fh]
  char v14; // [sp+12h] [bp-Eh]

  v3 = (unsigned __int8 *)result;
  if ( result )
  {
    if ( a2 == 7 )
    {
      if ( a3 == 1 )
        v4 = 6;
      else
        v4 = 7;
      v10[0] = v4;
    }
    else
    {
      v10[0] = a2;
    }
    v13 = 0;
    v14 = 0;
    v12 = (unsigned __int8)sub_803071C(v3);
    v11 = v3;
    v6 = 11;
    v7 = 1;
    v8 = sub_802FD88(v10[0], (int)v3, v12, 0, 0);
    v9 = 0;
    sub_803A5D4(&v6, v10, 1);
    if ( v10[0] == 6 )
      v5 = sub_8030528((int)&unk_2000104F, 20);
    else
      sub_802FD28((int)&unk_2000104F, 20);
    v12 = v5;
    v11 = (unsigned __int8 *)&unk_2000104F;
    v6 += v8;
    v7 = 1;
    v8 = sub_802FD88(v10[0], (int)&unk_2000104F, v5, 0, 0);
    v9 = 0;
    return sub_803A5D4(&v6, v10, 1);
  }
  return result;
}


// Function: sub_803E438 @ 0x0803E438
int sub_803E438()
{
  char *v0; // r4
  bool v1; // zf
  int v2; // r5
  _BYTE *v3; // r6
  int result; // r0

  sub_8045006((byte_2000104D & 0x10) == 0);
  v0 = &byte_20001E64;
  byte_20001E64 = byte_20001063;
  byte_20001E65 = byte_20001064;
  byte_20001E66 = byte_20001065;
  byte_20001E67 = byte_20001066;
  byte_20001E68 = byte_20001067;
  byte_20001E69 = byte_20001068;
  byte_20001E6A = byte_20001069;
  byte_20001E6B = byte_2000106A;
  v1 = byte_2000104E == 1;
  if ( byte_2000104E != 1 )
    v1 = byte_2000104E == 2;
  if ( v1 )
  {
    byte_20001E6C = byte_200010DD;
    byte_20001E6D = byte_200010DE;
    byte_20001E6E = byte_200010DF;
    byte_20001E6F = byte_200010E0;
  }
  byte_20001E70 = byte_2000128F;
  byte_20001E71 = byte_20001290;
  byte_20001E72 = byte_20001291;
  byte_20001E73 = byte_20001292;
  byte_20001E74 = byte_200013C8;
  byte_20001E75 = byte_200013C9;
  byte_20001E76 = byte_200013CA;
  byte_20001E77 = byte_200013CB;
  v2 = 0;
  v3 = &unk_20001E78;
  do
  {
    result = (unsigned __int8)*v0;
    if ( !*v0 )
    {
      *v3 = result;
      result = sub_804502A((unsigned __int8)v2);
    }
    ++v2;
    ++v3;
    ++v0;
  }
  while ( v2 < 20 );
  return result;
}


// Function: sub_803E4F4 @ 0x0803E4F4
void __fastcall sub_803E4F4(int a1, int a2, unsigned __int8 *a3, unsigned __int8 a4, _BYTE *a5, char *a6)
{
  int v8; // r7
  int v9; // r2
  unsigned __int8 v10; // r5
  unsigned int v11; // r0

  v8 = a2 + a1;
  v9 = (unsigned __int8)byte_20001E64[a2 + a1];
  v10 = a2 + a1;
  if ( v9 != byte_20001E78[a2 + a1] )
  {
    byte_20001E78[v8] = v9;
    byte_20001DDC[2 * v8] = -1;
    byte_20001DDC[2 * v8 + 1] = 0;
    sub_8005416(*a3, *((_DWORD *)a3 + 1), a3[8], a4, 0, v10, a5, a6);
    sub_804500C(v10, byte_20001DDC[2 * v8], 2);
  }
  v11 = sub_8045044(v10);
  sub_8005416(*a3, *((_DWORD *)a3 + 1), a3[8], a4, v11, v10, a5, a6);
}


// Function: sub_803E570 @ 0x0803E570
int __fastcall sub_803E570(int a1, int a2, char *a3, char *a4, int a5, _BYTE *a6, char *a7)
{
  int v7; // r7
  int v8; // r2
  unsigned __int8 v9; // r4
  unsigned __int8 v10; // r0
  int v12; // [sp+Ch] [bp-2Ch] BYREF
  char v13; // [sp+10h] [bp-28h]
  char v14; // [sp+11h] [bp-27h]
  int v15; // [sp+14h] [bp-24h] BYREF
  char v16; // [sp+18h] [bp-20h]
  char v17; // [sp+19h] [bp-1Fh]

  v15 = *((_DWORD *)a3 + 1);
  v16 = *a3;
  v17 = a3[8];
  v12 = *((_DWORD *)a4 + 1);
  v13 = *a4;
  v14 = a4[8];
  v7 = a2 + a1;
  v8 = (unsigned __int8)byte_20001E64[a2 + a1];
  v9 = a2 + a1;
  if ( v8 != byte_20001E78[a2 + a1] )
  {
    byte_20001E78[v7] = v8;
    byte_20001DDC[2 * v7] = -1;
    byte_20001DDC[2 * v7 + 1] = 0;
    sub_8005496(&v15, (int)&v12, a5, 0, v9, a6, a7);
    sub_804500C(v9, byte_20001DDC[2 * v7], 2);
  }
  v10 = sub_8045044(v9);
  return sub_8005496(&v15, (int)&v12, a5, v10, v9, a6, a7);
}


// Function: sub_803E606 @ 0x0803E606
unsigned int __fastcall sub_803E606(char a1, char a2, int a3)
{
  int v5; // r6
  int v6; // r9
  char *v7; // r5
  int v8; // r8
  unsigned __int8 v9; // r7
  unsigned int v10; // r0
  unsigned int v11; // r1
  int v12; // r10
  unsigned int v13; // r0
  unsigned int v14; // r1
  int v15; // r10
  int v17; // [sp+0h] [bp-28h]
  int v18; // [sp+0h] [bp-28h]

  v5 = a3 - 1 - (unsigned __int8)byte_20001103;
  v6 = 0;
  v7 = &byte_20001103;
  v8 = 52;
  do
  {
    v9 = v6 + a1;
    v10 = (unsigned __int8)*v7;
    v11 = (unsigned __int8)v7[1];
    if ( v11 >= v10 )
    {
      v13 = (unsigned __int8)v7[1];
      v14 = (unsigned __int8)*v7;
      if ( v14 >= v13 )
      {
        sub_802EEAC(v9, (unsigned __int8)(v5 + a2), 1);
        ++v6;
      }
      else
      {
        v15 = v14 + v5 - v13;
        v18 = (v15 + v5) / 2;
        do
          sub_802EEAC(v9, (unsigned __int8)(v5-- + a2), 1);
        while ( v18 < v5 );
        ++v6;
        for ( ; v15 < v5; --v5 )
          sub_802EEAC((unsigned __int8)(v6 + a1), (unsigned __int8)(v5 + a2), 1);
      }
    }
    else
    {
      v12 = v10 + v5 - v11;
      v17 = (v12 + v5) / 2;
      do
        sub_802EEAC(v9, (unsigned __int8)(v5++ + a2), 1);
      while ( v5 < v17 );
      ++v6;
      for ( ; v5 < v12; ++v5 )
        sub_802EEAC((unsigned __int8)(v6 + a1), (unsigned __int8)(v5 + a2), 1);
    }
    ++v7;
    --v8;
  }
  while ( v8 );
  return sub_802EEAC((unsigned __int8)(v6 + a1), (unsigned __int8)(v5 + a2), 1);
}


// Function: sub_803E6F2 @ 0x0803E6F2
void __fastcall sub_803E6F2(int a1, unsigned __int8 a2, _BYTE *a3, char *a4, const char *a5)
{
  char v9; // r0
  unsigned __int8 v10; // r0
  unsigned __int8 v11; // r0
  char v12; // r0
  unsigned __int8 v13; // r0
  unsigned __int8 v14; // r0
  unsigned __int8 v15; // [sp+8h] [bp-30h] BYREF
  char v16; // [sp+9h] [bp-2Fh]
  unsigned __int8 v17; // [sp+Ah] [bp-2Eh]
  char v18; // [sp+Bh] [bp-2Dh]
  unsigned __int8 v19[4]; // [sp+Ch] [bp-2Ch] BYREF
  const char *v20; // [sp+10h] [bp-28h]
  unsigned __int8 v21; // [sp+14h] [bp-24h]
  char v22; // [sp+15h] [bp-23h]
  char v23; // [sp+16h] [bp-22h]

  if ( a5 )
  {
    v18 = 0;
    v22 = 0;
    v23 = 0;
    v15 = 5;
    v16 = 20;
    v17 = 72;
    v19[0] = 3;
    v21 = 6;
    v20 = "CALLER";
    sub_803A5D4(&v15, v19, 0);
    v9 = sub_802FD88(v19[0], (int)v20, v21, 0, 0);
    v15 += v9;
    v16 = 20;
    v19[0] = a1;
    v21 = 1;
    v20 = (const char *)&unk_803E91C;
    v17 = sub_802FD88(a1, (int)&unk_803E91C, 1, 0, 0);
    sub_803A5D4(&v15, v19, 0);
    v15 = 15;
    v16 = 36;
    v17 = -112;
    v19[0] = 3;
    sub_802FD28((int)(a5 + 28), 13);
    v21 = v10;
    v20 = a5 + 28;
    sub_803A5D4(&v15, v19, 0);
    v15 = 15;
    v16 = 52;
    v17 = -112;
    v19[0] = a2;
    sub_802FD28((int)(a5 + 10), 18);
    v21 = v11;
    v20 = a5 + 10;
    sub_803E4F4(0, 0, v19, v17, a3, a4);
    sub_803A65E(&v15, v19, 0, (unsigned __int8)*a3, *a4);
    v15 = 5;
    v16 = 68;
    v17 = 72;
    v19[0] = 3;
    v21 = 6;
    v20 = "CALLED";
    sub_803A5D4(&v15, v19, 0);
    v12 = sub_802FD88(v19[0], (int)v20, v21, 0, 0);
    v15 += v12;
    v16 = 68;
    v19[0] = a1;
    v21 = 1;
    v20 = (const char *)&unk_803E91C;
    v17 = sub_802FD88(a1, (int)&unk_803E91C, 1, 0, 0);
    sub_803A5D4(&v15, v19, 0);
    v15 = 15;
    v16 = 84;
    v17 = -112;
    v19[0] = 3;
    sub_802FD28((int)(a5 + 60), 13);
    v21 = v13;
    v20 = a5 + 60;
    sub_803A5D4(&v15, v19, 0);
    v15 = 15;
    v16 = 100;
    v17 = -112;
    v19[0] = a2;
    sub_802FD28((int)(a5 + 42), 18);
    v21 = v14;
    v20 = a5 + 42;
    sub_803E4F4(1, 0, v19, v17, a3, a4);
    sub_803A65E(&v15, v19, 0, (unsigned __int8)*a3, *a4);
  }
  JUMPOUT(0x803E600);
}


// Function: sub_803E930 @ 0x0803E930
void __fastcall sub_803E930(int a1, unsigned __int8 a2, _BYTE *a3, char *a4, int a5)
{
  char v9; // r0
  unsigned __int8 v10; // r0
  unsigned __int8 v11; // r0
  char v12; // r0
  unsigned __int8 v13; // r0
  unsigned __int8 v14; // r0
  const char *v15; // r0
  unsigned __int8 v16; // r0
  unsigned __int8 v17[4]; // [sp+8h] [bp-30h] BYREF
  unsigned __int8 v18[4]; // [sp+Ch] [bp-2Ch] BYREF
  const char *v19; // [sp+10h] [bp-28h]
  unsigned __int8 v20; // [sp+14h] [bp-24h]
  char v21; // [sp+15h] [bp-23h]
  char v22; // [sp+16h] [bp-22h]

  if ( a5 )
  {
    v17[3] = 0;
    v21 = 0;
    v22 = 0;
    if ( (*(_BYTE *)(a5 + 9) & 0x80) != 0 )
    {
      v17[0] = 5;
      v17[1] = 20;
      v17[2] = 72;
      v18[0] = a1;
      if ( a1 == 7 )
      {
        v20 = 7;
        v15 = (const char *)&unk_803EC04;
      }
      else
      {
        v20 = 10;
        v15 = "FREQUENCY:";
      }
      v19 = v15;
      sub_803A5D4(v17, v18, 0);
      v17[0] = 15;
      qmemcpy(&v17[1], "$H", 2);
      v18[0] = 3;
    }
    else
    {
      v17[0] = 5;
      v17[1] = 20;
      v17[2] = 72;
      v18[0] = 3;
      v20 = 6;
      v19 = "RXRPT1";
      sub_803A5D4(v17, v18, 0);
      v9 = sub_802FD88(v18[0], (int)v19, v20, 0, 0);
      v17[0] += v9;
      v17[1] = 20;
      v18[0] = a1;
      v20 = 1;
      v19 = (const char *)&unk_803EBF0;
      v17[2] = sub_802FD88(a1, (int)&unk_803EBF0, 1, 0, 0);
      sub_803A5D4(v17, v18, 0);
      v17[0] = 15;
      v17[1] = 36;
      v17[2] = -112;
      v18[0] = 3;
      sub_802FD28(a5 + 29, 13);
      v20 = v10;
      v19 = (const char *)(a5 + 29);
      sub_803A5D4(v17, v18, 0);
      v17[0] = 15;
      v17[1] = 52;
      v17[2] = -112;
      v18[0] = a2;
      sub_802FD28(a5 + 11, 18);
      v20 = v11;
      v19 = (const char *)(a5 + 11);
      sub_803E4F4(0, 0, v18, v17[2], a3, a4);
      sub_803A65E(v17, v18, 0, (unsigned __int8)*a3, *a4);
      v17[0] = 5;
      qmemcpy(&v17[1], "DH", 2);
      v18[0] = 3;
      v20 = 6;
      v19 = "RXRPT2";
      sub_803A5D4(v17, v18, 0);
      v12 = sub_802FD88(v18[0], (int)v19, v20, 0, 0);
      v17[0] += v12;
      v17[1] = 68;
      v18[0] = a1;
      v20 = 1;
      v19 = (const char *)&unk_803EBF0;
      v17[2] = sub_802FD88(a1, (int)&unk_803EBF0, 1, 0, 0);
      sub_803A5D4(v17, v18, 0);
      v17[0] = 15;
      v17[1] = 84;
      v17[2] = -112;
      v18[0] = 3;
      sub_802FD28(a5 + 61, 13);
      v20 = v13;
      v19 = (const char *)(a5 + 61);
      sub_803A5D4(v17, v18, 0);
      v17[0] = 15;
      v17[1] = 100;
      v17[2] = -112;
      v18[0] = a2;
      sub_802FD28(a5 + 43, 18);
      v20 = v14;
      v19 = (const char *)(a5 + 43);
      sub_803E4F4(1, 0, v18, v17[2], a3, a4);
      sub_803A65E(v17, v18, 0, (unsigned __int8)*a3, *a4);
      qmemcpy(v17, "ME8", 3);
      v18[0] = 2;
    }
    v21 = 2;
    sub_802FD28(a5 + 74, 10);
    v20 = v16;
    v19 = (const char *)(a5 + 74);
    sub_803A5D4(v17, v18, 0);
  }
  JUMPOUT(0x803E600);
}


// Function: sub_803EC18 @ 0x0803EC18
unsigned int __fastcall sub_803EC18(int a1, int a2, int a3)
{
  unsigned int result; // r0
  const char *v6; // r0
  unsigned __int8 v7; // r0
  unsigned __int8 v8; // r0
  const char *v9; // r0
  unsigned __int8 v10; // r0
  _DWORD *v11; // r0
  const char *v12; // r0
  unsigned __int8 v13; // r0
  unsigned __int8 v14; // [sp+0h] [bp-58h] BYREF
  char v15; // [sp+1h] [bp-57h]
  char v16; // [sp+2h] [bp-56h]
  char v17; // [sp+3h] [bp-55h]
  unsigned __int8 v18[4]; // [sp+4h] [bp-54h] BYREF
  const char *v19; // [sp+8h] [bp-50h]
  unsigned __int8 v20; // [sp+Ch] [bp-4Ch]
  char v21; // [sp+Dh] [bp-4Bh]
  char v22; // [sp+Eh] [bp-4Ah]
  _DWORD v23[18]; // [sp+10h] [bp-48h] BYREF

  result = ((int (__fastcall *)(_DWORD *, void *, int))loc_80306A8)(v23, &unk_803EE38, 56);
  if ( a3 )
  {
    v14 = 5;
    v15 = 20;
    v16 = 90;
    v17 = 12;
    v21 = 0;
    v22 = 0;
    v18[0] = a1;
    if ( a1 == 3 )
    {
      v20 = 12;
      v6 = "RX MESSAGE:";
    }
    else
    {
      v20 = 16;
      v6 = (const char *)&unk_803EE7C;
    }
    v19 = v6;
    sub_803A5D4(&v14, v18, 0);
    v14 = 15;
    v15 = 36;
    v16 = -112;
    v17 = 12;
    v21 = 0;
    v22 = 0;
    if ( byte_2000104D < 0 )
      v7 = 6;
    else
      v7 = 3;
    v18[0] = v7;
    sub_802FD28(a3 + 9, 20);
    v20 = v8;
    v19 = (const char *)(a3 + 9);
    sub_803A76A((char *)&v14, v18, 2, 1);
    v14 = 5;
    v15 = 68;
    v16 = 55;
    v17 = 12;
    v21 = 0;
    v22 = 0;
    v18[0] = a1;
    if ( a1 == 3 )
    {
      v20 = 9;
      v9 = "RX TIME:";
    }
    else
    {
      v20 = 10;
      v9 = (const char *)&unk_803EE98;
    }
    v19 = v9;
    sub_803A5D4(&v14, v18, 0);
    v14 = 15;
    v15 = 84;
    v16 = 76;
    v17 = 12;
    v21 = 0;
    v22 = 0;
    v18[0] = 3;
    sub_802FD28(a3 + 29, 10);
    v20 = v10;
    v19 = (const char *)(a3 + 29);
    sub_803A5D4(&v14, v18, 0);
    v14 = 91;
    v15 = 84;
    v16 = 35;
    v17 = 12;
    v21 = 0;
    v18[0] = a1;
    v22 = 0;
    if ( *(_BYTE *)(a3 + 39) )
    {
      v11 = &v23[*(unsigned __int8 *)(a3 + 39)];
      if ( a1 == 3 )
      {
        v20 = (unsigned __int8)sub_803071C((unsigned __int8 *)*(v11 - 1));
        v12 = (const char *)v23[*(unsigned __int8 *)(a3 + 39) - 1];
      }
      else
      {
        v20 = (unsigned __int8)sub_803071C((unsigned __int8 *)v11[6]);
        v12 = (const char *)v23[*(unsigned __int8 *)(a3 + 39) + 6];
      }
      v19 = v12;
      sub_803A5D4(&v14, v18, 0);
    }
    v14 = 15;
    v15 = 100;
    v16 = 56;
    v17 = 12;
    v21 = 0;
    v22 = 0;
    v18[0] = 3;
    sub_802FD28(a3 + 40, 8);
    v20 = v13;
    v19 = (const char *)(a3 + 40);
    return sub_803A5D4(&v14, v18, 0);
  }
  return result;
}


// Function: sub_803EEA4 @ 0x0803EEA4
int __fastcall sub_803EEA4(int result, int a2, _BYTE *a3)
{
  int v3; // r4
  char v5; // r0
  char v6; // r0
  char v7; // r0
  const char *v8; // r0
  char v9; // r0
  const char *v10; // r0
  char v11; // r0
  char v12; // r0
  const char *v13; // r0
  char v14; // r0
  const char *v15; // r0
  char v16; // r0
  char v17; // r0
  unsigned int v18; // r0
  int v19; // r1
  bool v20; // zf
  unsigned __int8 v21; // [sp+8h] [bp-20h] BYREF
  char v22; // [sp+9h] [bp-1Fh]
  char v23; // [sp+Ah] [bp-1Eh]
  char v24; // [sp+Bh] [bp-1Dh]
  unsigned __int8 v25[4]; // [sp+Ch] [bp-1Ch] BYREF
  const char *v26; // [sp+10h] [bp-18h]
  char v27; // [sp+14h] [bp-14h]
  char v28; // [sp+15h] [bp-13h]
  char v29; // [sp+16h] [bp-12h]

  v3 = result;
  if ( a3 )
  {
    v21 = 90;
    v22 = 20;
    v23 = 60;
    v24 = 12;
    v28 = 2;
    v29 = 0;
    v25[0] = 7;
    sub_802FD28((int)(a3 + 13), 10);
    v27 = v5;
    v26 = a3 + 13;
    sub_803A5D4(&v21, v25, 0);
    v21 = 84;
    v22 = 34;
    v23 = 66;
    v24 = 12;
    v28 = 2;
    v25[0] = 7;
    sub_802FD28((int)(a3 + 23), 11);
    v27 = v6;
    v26 = a3 + 23;
    sub_803A5D4(&v21, v25, 0);
    v21 = 66;
    v22 = 48;
    v23 = 42;
    v24 = 12;
    v28 = 2;
    v25[0] = 7;
    v27 = 3;
    v26 = (const char *)&loc_803F204;
    sub_803A5D4(&v21, v25, 0);
    v21 = 112;
    v22 = 48;
    v23 = 48;
    v24 = 12;
    v28 = 0;
    v25[0] = 7;
    sub_802FD28((int)(a3 + 34), 6);
    v27 = v7;
    v26 = a3 + 34;
    sub_803A5D4(&v21, v25, 0);
    v21 = 66;
    v22 = 61;
    v23 = 42;
    v24 = 12;
    v28 = 2;
    v25[0] = 7;
    if ( v3 == 3 )
    {
      v27 = 4;
      v8 = "ALT:";
    }
    else
    {
      v27 = 5;
      v8 = (const char *)&unk_8040514;
    }
    v26 = v8;
    sub_803A5D4(&v21, v25, 0);
    v21 = 112;
    v22 = 61;
    v23 = 48;
    v24 = 12;
    v28 = 0;
    v25[0] = 7;
    sub_802FD28((int)(a3 + 61), 8);
    v27 = v9;
    v26 = a3 + 61;
    sub_803A5D4(&v21, v25, 0);
    v21 = 66;
    v22 = 74;
    v23 = 42;
    v24 = 12;
    v28 = 2;
    v25[0] = 7;
    if ( v3 == 3 )
    {
      v27 = 4;
      v10 = "DST:";
    }
    else
    {
      v27 = 5;
      v10 = (const char *)&unk_8040524;
    }
    v26 = v10;
    sub_803A5D4(&v21, v25, 0);
    v21 = 112;
    v22 = 74;
    v23 = 48;
    v24 = 12;
    v28 = 0;
    v25[0] = 7;
    sub_802FD28((int)(a3 + 40), 7);
    v27 = v11;
    v26 = a3 + 40;
    sub_803A5D4(&v21, v25, 0);
    v21 = 66;
    v22 = 87;
    v23 = 42;
    v24 = 12;
    v28 = 2;
    v25[0] = 7;
    v27 = 5;
    v26 = "SSID:";
    sub_803A5D4(&v21, v25, 0);
    v21 = 112;
    v22 = 87;
    v23 = 48;
    v24 = 12;
    v28 = 0;
    v25[0] = 7;
    sub_802FD28((int)(a3 + 47), 2);
    v27 = v12;
    v26 = a3 + 47;
    sub_803A5D4(&v21, v25, 0);
    v21 = 66;
    v22 = 100;
    v23 = 42;
    v24 = 12;
    v28 = 2;
    v25[0] = 7;
    if ( v3 == 3 )
    {
      v27 = 7;
      v13 = "COURSE:";
    }
    else
    {
      v27 = 5;
      v13 = (const char *)&unk_803FD74;
    }
    v26 = v13;
    sub_803A5D4(&v21, v25, 0);
    v21 = 112;
    v22 = 100;
    v23 = 48;
    v24 = 12;
    v28 = 0;
    v25[0] = 7;
    sub_802FD28((int)(a3 + 49), 4);
    v27 = v14;
    v26 = a3 + 49;
    sub_803A5D4(&v21, v25, 0);
    v21 = 66;
    v22 = 113;
    v23 = 42;
    v24 = 12;
    v28 = 2;
    v25[0] = 7;
    if ( v3 == 3 )
    {
      v27 = 6;
      v15 = "SPEED:";
    }
    else
    {
      v27 = 5;
      v15 = (const char *)&unk_8040534;
    }
    v26 = v15;
    sub_803A5D4(&v21, v25, 0);
    v21 = 112;
    v22 = 113;
    v23 = 48;
    v24 = 12;
    v28 = 0;
    v25[0] = 7;
    sub_802FD28((int)(a3 + 53), 8);
    v27 = v16;
    v26 = a3 + 53;
    sub_803A5D4(&v21, v25, 0);
    v21 = 4;
    v22 = 113;
    v23 = 60;
    v24 = 12;
    v28 = 0;
    v25[0] = 7;
    sub_802FD28((int)(a3 + 69), 10);
    v27 = v17;
    v26 = a3 + 69;
    sub_803A5D4(&v21, v25, 0);
    v18 = (unsigned __int8)a3[9];
    if ( (v18 & 0x80) != 0 )
    {
      if ( (v18 & 0x40) != 0 && (v19 = (v18 >> 4) & 3) != 0 )
      {
        if ( v19 == 1 )
        {
          sub_802E7BC(
            0xAu,
            0x12u,
            (unsigned __int8)((a3[10] >> 4) + 1),
            (unsigned __int8)((a3[10] & 0xF) + 1),
            (v18 >> 6) & 1,
            0);
        }
        else if ( v19 == 2 )
        {
          sub_802E7BC(
            0xAu,
            0x12u,
            (unsigned __int8)((a3[10] >> 4) + 1),
            (unsigned __int8)((a3[10] & 0xF) + 1),
            (v18 >> 6) & 1,
            1);
        }
      }
      else
      {
        sub_802E7BC(0xAu, 0x12u, 0, (unsigned __int8)((a3[10] & 0xF) + 1), (v18 >> 6) & 1, 0);
      }
    }
    result = (unsigned __int8)a3[11];
    v20 = result == 255;
    if ( result == 255 )
    {
      result = (unsigned __int8)a3[12];
      v20 = result == 255;
    }
    if ( !v20 )
      return sub_802F358(0x8Du, 0x5Bu, a3 + 11, 1, 0);
  }
  return result;
}


// Function: sub_803F338 @ 0x0803F338
int __fastcall sub_803F338(int result, int a2, int a3)
{
  const char *v4; // r0
  unsigned __int8 v5; // r0
  char v6; // r0
  unsigned __int8 v7; // [sp+0h] [bp-18h] BYREF
  char v8; // [sp+1h] [bp-17h]
  char v9; // [sp+2h] [bp-16h]
  char v10; // [sp+3h] [bp-15h]
  unsigned __int8 v11[4]; // [sp+4h] [bp-14h] BYREF
  const char *v12; // [sp+8h] [bp-10h]
  char v13; // [sp+Ch] [bp-Ch]
  char v14; // [sp+Dh] [bp-Bh]
  char v15; // [sp+Eh] [bp-Ah]

  if ( a3 )
  {
    v7 = 5;
    v8 = 20;
    v9 = 92;
    v10 = 12;
    v14 = 0;
    v15 = 0;
    v11[0] = result;
    if ( result == 3 )
    {
      v13 = 12;
      v4 = "GPS MESSAGE:";
    }
    else
    {
      v13 = 14;
      v4 = (const char *)&unk_803F3FC;
    }
    v12 = v4;
    sub_803A5D4(&v7, v11, 0);
    v7 = 15;
    v8 = 36;
    v9 = -112;
    v10 = 12;
    v14 = 0;
    v15 = 0;
    if ( byte_2000104D < 0 )
      v5 = 6;
    else
      v5 = 3;
    v11[0] = v5;
    sub_802FD28(a3 + 9, 43);
    v13 = v6;
    v12 = (const char *)(a3 + 9);
    return sub_803A76A((char *)&v7, v11, 4, 3);
  }
  return result;
}


// Function: sub_803F40C @ 0x0803F40C
unsigned int __fastcall sub_803F40C(unsigned int a1, int a2, char a3, _BYTE *a4, char *a5, char *a6)
{
  int v7; // [sp+0h] [bp-10h]
  int v8; // [sp+0h] [bp-10h]

  if ( a1 == 1 )
  {
    sub_803E6F2(a2, a3, a4, a5, a6);
    return v7;
  }
  else if ( a1 )
  {
    if ( a1 == 3 )
    {
      return sub_803EC18(a2, a3, (int)a6);
    }
    else if ( a1 >= 3 )
    {
      if ( a1 == 5 )
      {
        return sub_803F338(a2, a3, (int)a6);
      }
      else if ( a1 >= 5 )
      {
        return (unsigned int)a4;
      }
      else
      {
        return sub_803EEA4(a2, a3, a6);
      }
    }
    else
    {
      sub_803E930(a2, a3, a4, a5, (int)a6);
      return v8;
    }
  }
  else
  {
    return (unsigned int)a4;
  }
}


// Function: sub_803F45C @ 0x0803F45C
void __fastcall sub_803F45C(int a1, int a2, _BYTE *a3, char *a4, unsigned __int8 *a5)
{
  char v9; // r0
  char v10; // r0
  char v11; // r0
  const char *v12; // r0
  char v13; // r0
  char v14; // r0
  int v15; // r0
  unsigned __int8 v16; // r0
  char v17; // r0
  unsigned __int8 *v18; // r0
  unsigned __int8 v19; // r0
  char v20; // r0
  unsigned __int8 v21; // r0
  char v22; // r0
  char v23; // r0
  unsigned __int8 v24; // r0
  char v25; // r0
  unsigned __int8 v26; // r0
  char v27; // r0
  unsigned int v28; // r0
  int v29; // r1
  unsigned __int8 v30[4]; // [sp+8h] [bp-28h] BYREF
  unsigned __int8 v31[4]; // [sp+Ch] [bp-24h] BYREF
  const char *v32; // [sp+10h] [bp-20h]
  char v33; // [sp+14h] [bp-1Ch]
  char v34; // [sp+15h] [bp-1Bh]
  char v35; // [sp+16h] [bp-1Ah]

  if ( !a5 )
    return;
  v30[0] = 90;
  v30[1] = 20;
  v30[2] = 60;
  v30[3] = 12;
  v34 = 2;
  v35 = 0;
  v31[0] = 7;
  sub_802FD28((int)(a5 + 6), 10);
  v33 = v9;
  v32 = (const char *)(a5 + 6);
  sub_803A5D4(v30, v31, 0);
  qmemcpy(v30, "T\"B", 3);
  v34 = 2;
  v31[0] = 7;
  sub_802FD28((int)(a5 + 16), 11);
  v33 = v10;
  v32 = (const char *)(a5 + 16);
  sub_803A5D4(v30, v31, 0);
  qmemcpy(v30, "Z0", 2);
  v30[2] = 18;
  v34 = 2;
  v31[0] = 7;
  v33 = 3;
  v32 = (const char *)&loc_803F674;
  sub_803A5D4(v30, v31, 0);
  qmemcpy(v30, "p00", 3);
  v34 = 0;
  v31[0] = 7;
  sub_802FD28((int)(a5 + 27), 6);
  v33 = v11;
  v32 = (const char *)(a5 + 27);
  sub_803A5D4(v30, v31, 0);
  qmemcpy(v30, "N=", 2);
  v30[2] = 30;
  v34 = 2;
  v31[0] = 7;
  if ( a1 == 3 )
  {
    v33 = 4;
    v12 = "DST:";
  }
  else
  {
    v33 = 5;
    v12 = (const char *)&unk_8040524;
  }
  v32 = v12;
  sub_803A5D4(v30, v31, 0);
  qmemcpy(v30, "p=0", 3);
  v34 = 0;
  v31[0] = 7;
  sub_802FD28((int)(a5 + 38), 7);
  v33 = v13;
  v32 = (const char *)(a5 + 38);
  sub_803A5D4(v30, v31, 0);
  if ( a5[36] )
  {
    v30[0] = 4;
    v30[1] = 113;
    v30[2] = 29;
    v34 = 0;
    v31[0] = 3;
    sub_802FD28((int)(a5 + 33), 3);
    v33 = v14;
    v32 = (const char *)(a5 + 33);
    sub_803A5D4(v30, v31, 0);
  }
  v15 = a5[45];
  if ( !a5[45] )
  {
    if ( a5[36] )
      v16 = 38;
    else
      v16 = 4;
    v30[0] = v16;
    qmemcpy(&v30[1], "qx", 2);
    v34 = 0;
    v31[0] = 7;
    if ( a2 == 3 )
      v31[0] = 3;
    sub_802FD28((int)(a5 + 55), 19);
    v33 = v17;
    v18 = a5 + 55;
    goto LABEL_36;
  }
  switch ( v15 )
  {
    case 1:
      if ( a5[36] )
        v19 = 38;
      else
        v19 = 4;
      v30[0] = v19;
      qmemcpy(&v30[1], "qx", 2);
      v34 = 0;
      v31[0] = 7;
      sub_802FD28((int)(a5 + 55), 19);
      v33 = v20;
      v18 = a5 + 55;
LABEL_36:
      v32 = (const char *)v18;
      sub_803E4F4(0, 0, v31, v30[2], a3, a4);
      sub_803A65E(v30, v31, 0, (unsigned __int8)*a3, *a4);
      break;
    case 2:
      if ( a5[36] )
        v21 = 38;
      else
        v21 = 4;
      v30[0] = v21;
      qmemcpy(&v30[1], "qx", 2);
      v34 = 0;
      v31[0] = 7;
      if ( a1 == 3 )
        v31[0] = 3;
      sub_802FD28((int)(a5 + 55), 19);
      v33 = v22;
      v32 = (const char *)(a5 + 55);
      sub_803E4F4(0, 0, v31, v30[2], a3, a4);
      sub_803A65E(v30, v31, 0, (unsigned __int8)*a3, *a4);
      qmemcpy(v30, "_q6", 3);
      v31[0] = 7;
      v34 = 0;
      sub_802FD28((int)(a5 + 46), 9);
      v33 = v23;
      v32 = (const char *)(a5 + 46);
      sub_803A5D4(v30, v31, 0);
      break;
    case 3:
      if ( a5[36] )
        v24 = 38;
      else
        v24 = 4;
      v30[0] = v24;
      v30[1] = 113;
      v30[2] = 12;
      v34 = 0;
      v31[0] = 7;
      sub_802FD28((int)(a5 + 55), 2);
      v33 = v25;
      v32 = (const char *)(a5 + 55);
      sub_803A5D4(v30, v31, 0);
      if ( a5[36] )
        v26 = 52;
      else
        v26 = 18;
      v30[0] = v26;
      qmemcpy(&v30[1], "ql", 2);
      v34 = 0;
      v31[0] = 7;
      if ( a2 == 3 )
        v31[0] = 3;
      sub_802FD28((int)(a5 + 57), 16);
      v33 = v27;
      v18 = a5 + 57;
      goto LABEL_36;
  }
  v28 = a5[4];
  if ( (v28 & 0x80) != 0 )
  {
    if ( (v28 & 0x40) != 0 && (v29 = (v28 >> 4) & 3) != 0 )
    {
      if ( v29 == 1 )
      {
        sub_802E7BC(
          0xAu,
          0x12u,
          (unsigned __int8)((a5[5] >> 4) + 1),
          (unsigned __int8)((a5[5] & 0xF) + 1),
          (v28 >> 6) & 1,
          0);
      }
      else if ( v29 == 2 )
      {
        sub_802E7BC(
          0xAu,
          0x12u,
          (unsigned __int8)((a5[5] >> 4) + 1),
          (unsigned __int8)((a5[5] & 0xF) + 1),
          (v28 >> 6) & 1,
          1);
      }
    }
    else
    {
      sub_802E7BC(0xAu, 0x12u, 0, (unsigned __int8)((a5[5] & 0xF) + 1), (v28 >> 6) & 1, 0);
    }
  }
}


// Function: sub_803F890 @ 0x0803F890
int __fastcall sub_803F890(int result, _BYTE *a2)
{
  int v2; // r4
  char v4; // r0
  char v5; // r0
  char v6; // r0
  const char *v7; // r0
  char v8; // r0
  const char *v9; // r0
  char v10; // r0
  char v11; // r0
  const char *v12; // r0
  char v13; // r0
  const char *v14; // r0
  char v15; // r0
  char v16; // r0
  char v17; // r0
  char v18; // r0
  unsigned int v19; // r0
  int v20; // r1
  bool v21; // zf
  unsigned __int8 v22[4]; // [sp+8h] [bp-20h] BYREF
  unsigned __int8 v23[4]; // [sp+Ch] [bp-1Ch] BYREF
  const char *v24; // [sp+10h] [bp-18h]
  char v25; // [sp+14h] [bp-14h]
  char v26; // [sp+15h] [bp-13h]
  char v27; // [sp+16h] [bp-12h]

  v2 = result;
  if ( a2 )
  {
    v22[0] = 90;
    v22[1] = 20;
    v22[2] = 60;
    v22[3] = 12;
    v26 = 2;
    v27 = 0;
    v23[0] = 7;
    sub_802FD28((int)(a2 + 6), 10);
    v25 = v4;
    v24 = a2 + 6;
    sub_803A5D4(v22, v23, 0);
    qmemcpy(v22, "T\"B", 3);
    v26 = 2;
    v23[0] = 7;
    sub_802FD28((int)(a2 + 16), 11);
    v25 = v5;
    v24 = a2 + 16;
    sub_803A5D4(v22, v23, 0);
    qmemcpy(v22, "Z0", 2);
    v22[2] = 18;
    v26 = 2;
    v23[0] = 7;
    v25 = 3;
    v24 = (const char *)&loc_803FCE4;
    sub_803A5D4(v22, v23, 0);
    qmemcpy(v22, "p00", 3);
    v26 = 0;
    v23[0] = 7;
    sub_802FD28((int)(a2 + 27), 6);
    v25 = v6;
    v24 = a2 + 27;
    sub_803A5D4(v22, v23, 0);
    qmemcpy(v22, "N=", 2);
    v22[2] = 30;
    v26 = 2;
    v23[0] = 7;
    if ( v2 == 3 )
    {
      v25 = 4;
      v7 = "ALT:";
    }
    else
    {
      v25 = 5;
      v7 = (const char *)&unk_8040514;
    }
    v24 = v7;
    sub_803A5D4(v22, v23, 0);
    qmemcpy(v22, "p=0", 3);
    v26 = 0;
    v23[0] = 7;
    sub_802FD28((int)(a2 + 38), 8);
    v25 = v8;
    v24 = a2 + 38;
    sub_803A5D4(v22, v23, 0);
    qmemcpy(v22, "NJ", 2);
    v22[2] = 30;
    v26 = 2;
    v23[0] = 7;
    if ( v2 == 3 )
    {
      v25 = 4;
      v9 = "DST:";
    }
    else
    {
      v25 = 5;
      v9 = (const char *)&unk_8040524;
    }
    v24 = v9;
    sub_803A5D4(v22, v23, 0);
    qmemcpy(v22, "pJ0", 3);
    v26 = 0;
    v23[0] = 7;
    sub_802FD28((int)(a2 + 46), 7);
    v25 = v10;
    v24 = a2 + 46;
    sub_803A5D4(v22, v23, 0);
    qmemcpy(v22, "NW", 2);
    v22[2] = 30;
    v26 = 2;
    v23[0] = 7;
    v25 = 5;
    v24 = "SSID:";
    sub_803A5D4(v22, v23, 0);
    qmemcpy(v22, "pW", 2);
    v22[2] = 12;
    v26 = 0;
    v23[0] = 7;
    sub_802FD28((int)(a2 + 53), 2);
    v25 = v11;
    v24 = a2 + 53;
    sub_803A5D4(v22, v23, 0);
    qmemcpy(v22, "Bd*", 3);
    v26 = 2;
    v23[0] = 7;
    if ( v2 == 3 )
    {
      v25 = 7;
      v12 = "COURSE:";
    }
    else
    {
      v25 = 5;
      v12 = (const char *)&unk_803FD74;
    }
    v24 = v12;
    sub_803A5D4(v22, v23, 0);
    qmemcpy(v22, "pd", 2);
    v22[2] = 24;
    v26 = 0;
    v23[0] = 7;
    sub_802FD28((int)(a2 + 55), 4);
    v25 = v13;
    v24 = a2 + 55;
    sub_803A5D4(v22, v23, 0);
    qmemcpy(v22, "Hq$", 3);
    v26 = 2;
    v23[0] = 7;
    if ( v2 == 3 )
    {
      v25 = 6;
      v14 = "SPEED:";
    }
    else
    {
      v25 = 5;
      v14 = (const char *)&unk_8040534;
    }
    v24 = v14;
    sub_803A5D4(v22, v23, 0);
    qmemcpy(v22, "pq0", 3);
    v26 = 0;
    v23[0] = 7;
    sub_802FD28((int)(a2 + 59), 8);
    v25 = v15;
    v24 = a2 + 59;
    sub_803A5D4(v22, v23, 0);
    v22[0] = 4;
    qmemcpy(&v22[1], "W<", 2);
    v26 = 0;
    v23[0] = 7;
    sub_802FD28((int)(a2 + 69), 10);
    v25 = v16;
    v24 = a2 + 69;
    sub_803A5D4(v22, v23, 0);
    v22[0] = 4;
    qmemcpy(&v22[1], "d6", 2);
    v26 = 0;
    v23[0] = 7;
    sub_802FD28((int)(a2 + 79), 9);
    v25 = v17;
    v24 = a2 + 79;
    sub_803A5D4(v22, v23, 0);
    if ( a2[36] )
    {
      v22[0] = 4;
      v22[1] = 113;
      v22[2] = 17;
      v26 = 0;
      v23[0] = 3;
      sub_802FD28((int)(a2 + 33), 3);
      v25 = v18;
      v24 = a2 + 33;
      sub_803A5D4(v22, v23, 0);
    }
    v19 = (unsigned __int8)a2[4];
    if ( (v19 & 0x80) != 0 )
    {
      if ( (v19 & 0x40) != 0 && (v20 = (v19 >> 4) & 3) != 0 )
      {
        if ( v20 == 1 )
        {
          sub_802E7BC(
            0xAu,
            0x12u,
            (unsigned __int8)((a2[5] >> 4) + 1),
            (unsigned __int8)((a2[5] & 0xF) + 1),
            (v19 >> 6) & 1,
            0);
        }
        else if ( v20 == 2 )
        {
          sub_802E7BC(
            0xAu,
            0x12u,
            (unsigned __int8)((a2[5] >> 4) + 1),
            (unsigned __int8)((a2[5] & 0xF) + 1),
            (v19 >> 6) & 1,
            1);
        }
      }
      else
      {
        sub_802E7BC(0xAu, 0x12u, 0, (unsigned __int8)((a2[5] & 0xF) + 1), (v19 >> 6) & 1, 0);
      }
    }
    result = (unsigned __int8)a2[67];
    v21 = result == 255;
    if ( result == 255 )
    {
      result = (unsigned __int8)a2[68];
      v21 = result == 255;
    }
    if ( !v21 )
      return sub_802F358(0x8Eu, 0x5Cu, a2 + 67, 1, 0);
  }
  return result;
}


// Function: sub_803FD7C @ 0x0803FD7C
void __fastcall sub_803FD7C(int a1, unsigned __int8 *a2)
{
  char v4; // r0
  char v5; // r0
  char v6; // r0
  const char *v7; // r0
  char v8; // r0
  const char *v9; // r0
  char v10; // r0
  const char *v11; // r0
  char v12; // r0
  char v13; // r0
  char v14; // r0
  unsigned int v15; // r0
  int v16; // r1
  unsigned __int8 v17[4]; // [sp+8h] [bp-20h] BYREF
  unsigned __int8 v18[4]; // [sp+Ch] [bp-1Ch] BYREF
  int (*v19)(); // [sp+10h] [bp-18h]
  char v20; // [sp+14h] [bp-14h]
  char v21; // [sp+15h] [bp-13h]
  char v22; // [sp+16h] [bp-12h]

  if ( a2 )
  {
    v17[0] = 90;
    v17[1] = 20;
    v17[2] = 60;
    v17[3] = 12;
    v21 = 2;
    v22 = 0;
    v18[0] = 7;
    sub_802FD28((int)(a2 + 6), 10);
    v20 = v4;
    v19 = (int (*)())(a2 + 6);
    sub_803A5D4(v17, v18, 0);
    qmemcpy(v17, "T\"B", 3);
    v21 = 2;
    v18[0] = 7;
    sub_802FD28((int)(a2 + 16), 11);
    v20 = v5;
    v19 = (int (*)())(a2 + 16);
    sub_803A5D4(v17, v18, 0);
    qmemcpy(v17, "Z0", 2);
    v17[2] = 18;
    v21 = 2;
    v18[0] = 7;
    v20 = 3;
    v19 = sub_80401B8;
    sub_803A5D4(v17, v18, 0);
    qmemcpy(v17, "p00", 3);
    v21 = 0;
    v18[0] = 7;
    sub_802FD28((int)(a2 + 27), 6);
    v20 = v6;
    v19 = (int (*)())(a2 + 27);
    sub_803A5D4(v17, v18, 0);
    qmemcpy(v17, "N=", 2);
    v17[2] = 30;
    v21 = 2;
    v18[0] = 7;
    if ( a1 == 3 )
    {
      v20 = 4;
      v7 = "ALT:";
    }
    else
    {
      v20 = 5;
      v7 = (const char *)&unk_8040514;
    }
    v19 = (int (*)())v7;
    sub_803A5D4(v17, v18, 0);
    qmemcpy(v17, "p=0", 3);
    v21 = 0;
    v18[0] = 7;
    sub_802FD28((int)(a2 + 38), 8);
    v20 = v8;
    v19 = (int (*)())(a2 + 38);
    sub_803A5D4(v17, v18, 0);
    qmemcpy(v17, "HJ$", 3);
    v21 = 2;
    v18[0] = 7;
    if ( a1 == 3 )
    {
      v20 = 6;
      v9 = "SPEED:";
    }
    else
    {
      v20 = 5;
      v9 = (const char *)&unk_8040534;
    }
    v19 = (int (*)())v9;
    sub_803A5D4(v17, v18, 0);
    qmemcpy(v17, "pJ0", 3);
    v21 = 0;
    v18[0] = 7;
    sub_802FD28((int)(a2 + 50), 8);
    v20 = v10;
    v19 = (int (*)())(a2 + 50);
    sub_803A5D4(v17, v18, 0);
    qmemcpy(v17, "NW", 2);
    v17[2] = 30;
    v18[0] = 7;
    v21 = 2;
    v20 = 5;
    if ( a1 == 3 )
      v11 = "TIME:";
    else
      v11 = (const char *)&unk_8040544;
    v19 = (int (*)())v11;
    sub_803A5D4(v17, v18, 0);
    qmemcpy(v17, "pW0", 3);
    v21 = 0;
    v18[0] = 7;
    sub_802FD28((int)(a2 + 58), 8);
    v20 = v12;
    v19 = (int (*)())(a2 + 58);
    sub_803A5D4(v17, v18, 0);
    v17[0] = 28;
    v17[1] = 81;
    v17[2] = 24;
    v21 = 1;
    v18[0] = 7;
    sub_802FD28((int)(a2 + 46), 4);
    v20 = v13;
    v19 = (int (*)())(a2 + 46);
    sub_803A5D4(v17, v18, 0);
    if ( a2[36] )
    {
      v17[0] = 4;
      v17[1] = 113;
      v17[2] = 19;
      v21 = 0;
      v18[0] = 3;
      sub_802FD28((int)(a2 + 33), 3);
      v20 = v14;
      v19 = (int (*)())(a2 + 33);
      sub_803A5D4(v17, v18, 0);
    }
    v15 = a2[4];
    if ( (v15 & 0x80) != 0 )
    {
      if ( (v15 & 0x40) != 0 && (v16 = (v15 >> 4) & 3) != 0 )
      {
        if ( v16 == 1 )
        {
          sub_802E7BC(
            0xAu,
            0x12u,
            (unsigned __int8)((a2[5] >> 4) + 1),
            (unsigned __int8)((a2[5] & 0xF) + 1),
            (v15 >> 6) & 1,
            0);
        }
        else if ( v16 == 2 )
        {
          sub_802E7BC(
            0xAu,
            0x12u,
            (unsigned __int8)((a2[5] >> 4) + 1),
            (unsigned __int8)((a2[5] & 0xF) + 1),
            (v15 >> 6) & 1,
            1);
        }
      }
      else
      {
        sub_802E7BC(0xAu, 0x12u, 0, (unsigned __int8)((a2[5] & 0xF) + 1), (v15 >> 6) & 1, 0);
      }
    }
  }
}


// Function: sub_80400F0 @ 0x080400F0
void __fastcall sub_80400F0(unsigned int a1, int a2, int a3, _BYTE *a4, char *a5, unsigned __int8 *a6)
{
  if ( a1 )
  {
    if ( a1 == 2 )
    {
      sub_803F45C(a2, a3, a4, a5, a6);
    }
    else if ( a1 < 2 )
    {
      sub_803F890(a2, a6);
    }
  }
  else
  {
    sub_803FD7C(a2, a6);
  }
}


// Function: sub_8040120 @ 0x08040120
unsigned __int8 *__fastcall sub_8040120(unsigned __int8 *a1, int a2, int a3)
{
  unsigned __int8 v6; // r1
  unsigned __int8 v7; // r3
  unsigned __int8 v8; // r0
  int v9; // r3
  int v11; // [sp+0h] [bp-18h]
  int v12; // [sp+0h] [bp-18h]

  sub_802F0FA(*a1, a1[1], a1[2]);
  sub_802F0FA((unsigned __int8)(a1[2] + *a1 - 1), a1[1], a1[2]);
  sub_802EEAC(*a1, a1[1], a1[2]);
  sub_802EEAC(*a1, (unsigned __int8)(a1[2] + a1[1] - 1), a1[2]);
  if ( a3 == 1 )
  {
    v6 = a1[1] + 1;
    v7 = a1[2] - 2;
    v8 = *a1 + 1;
    if ( a2 != 1 )
    {
      sub_802FBE8(v8, v6, v7, v7, 1);
      return (unsigned __int8 *)v12;
    }
    sub_802FBE8(v8, v6, v7, v7, 1);
    v9 = 1;
    return sub_803C078(*a1 + 1, a1[1] + 1, (int)&unk_804CF38, v9);
  }
  if ( a2 == 1 )
  {
    v9 = a3;
    return sub_803C078(*a1 + 1, a1[1] + 1, (int)&unk_804CF38, v9);
  }
  return (unsigned __int8 *)v11;
}


// Function: sub_80401B8 @ 0x080401B8
int __fastcall sub_80401B8(int a1, int a2)
{
  int v2; // r7

  return sub_80401BC(a1, a2, v2);
}


// Function: sub_80401BC @ 0x080401BC
__int64 __fastcall sub_80401BC(unsigned int a1, int a2, int a3, int a4, unsigned __int16 a5, int a6)
{
  int v10; // r2
  int v11; // r3
  unsigned __int8 v13[40]; // [sp+0h] [bp-28h] BYREF

  sub_803C078(0, 0, (int)&unk_804C024, 0);
  *(_DWORD *)v13 = 246808585;
  sub_803A48C(v13, 21, v10, v11);
  sub_803E360(a1, a2, a6);
  if ( a3 == 2 )
  {
    if ( !byte_2000106D )
      goto LABEL_6;
    goto LABEL_5;
  }
  if ( a3 == 1 )
LABEL_5:
    sub_80402C2(a5, a4);
LABEL_6:
  sub_803C078(0xBFu, 0, (int)&unk_804C02C, 0);
  return *(_QWORD *)v13;
}


// Function: sub_8040234 @ 0x08040234
void __fastcall sub_8040234(unsigned int a1, unsigned int a2)
{
  int v2; // r2
  int v3; // r3
  int v4; // r2
  int v5; // r3
  unsigned __int8 v6; // [sp+8h] [bp-10h] BYREF
  char v7; // [sp+9h] [bp-Fh]
  char v8; // [sp+Ah] [bp-Eh]
  char v9; // [sp+Bh] [bp-Dh]
  char v10; // [sp+Ch] [bp-Ch]

  v6 = -92;
  v7 = 15;
  v8 = 6;
  v9 = 113;
  sub_803A884(&v6, a1, a2 | 0x100000000LL);
  v6 = -85;
  v7 = 15;
  v8 = 29;
  v9 = 39;
  sub_803A48C(&v6, 42, v2, v3);
  sub_802FC9C(180, 0x1Du, (int)&unk_80404F4, 1);
  v6 = -85;
  v7 = 59;
  v8 = 29;
  v9 = 39;
  sub_803A48C(&v6, 42, v4, v5);
  sub_802FC9C(180, 0x49u, (int)&unk_80404F8, 1);
  v10 = -85;
  JUMPOUT(0x804044A);
}


// Function: sub_80402C2 @ 0x080402C2
unsigned int __fastcall sub_80402C2(int a1, int a2)
{
  _BYTE v5[4]; // [sp+0h] [bp-30h] BYREF
  unsigned __int8 v6[2]; // [sp+4h] [bp-2Ch] BYREF
  _BYTE v7[2]; // [sp+6h] [bp-2Ah] BYREF
  unsigned __int8 v8[12]; // [sp+8h] [bp-28h] BYREF
  unsigned __int8 v9[4]; // [sp+14h] [bp-1Ch] BYREF
  unsigned __int8 *v10; // [sp+18h] [bp-18h]
  unsigned __int8 v11; // [sp+1Ch] [bp-14h]
  char v12; // [sp+1Dh] [bp-13h]
  char v13; // [sp+1Eh] [bp-12h]

  sub_8030648(v8, 0xAu);
  v5[0] = 0;
  sub_8040352(a1, v8, v5);
  v8[v5[0]++] = 47;
  sub_8040352(a2, v8, v5);
  v8[v5[0]] = 0;
  v6[0] = -118;
  v6[1] = 4;
  qmemcpy(v7, "3\n", sizeof(v7));
  v12 = 2;
  v13 = 0;
  v9[0] = 2;
  v11 = (unsigned __int8)sub_803071C(v8);
  v10 = v8;
  sub_8030046(v8, v11);
  return sub_803A5D4(v6, v9, 1);
}


// Function: sub_8040352 @ 0x08040352
signed int __fastcall sub_8040352(signed int result, int a2, _BYTE *a3)
{
  unsigned int v3; // r3
  int v4; // r4
  int v5; // r6
  int v6; // r7
  bool v7; // zf
  int v8; // r7
  int v9; // r6

  if ( (unsigned int)result < 0x2710 )
  {
    v3 = 0;
    v4 = 1000;
    v5 = 0;
    while ( 1 )
    {
      if ( !(result / v4) )
        goto LABEL_12;
      do
      {
        v6 = result / v4;
        if ( !v5 )
          goto LABEL_11;
        v7 = v6 == 0;
        if ( !v6 )
          v7 = v3 == 3;
        if ( v7 )
        {
          v8 = (unsigned __int8)*a3;
          *a3 = v8 + 1;
          *(_BYTE *)(v8 + a2) = result + 48;
        }
        else
        {
LABEL_11:
          v9 = (unsigned __int8)*a3;
          *a3 = v9 + 1;
          *(_BYTE *)(v9 + a2) = v6 + 48;
          result = (unsigned __int16)(result % v4);
          v5 = 1;
        }
LABEL_12:
        ++v3;
        v4 = (unsigned __int16)(v4 / 10);
        if ( v3 >= 4 )
          return result;
      }
      while ( v5 );
    }
  }
  return result;
}


// Function: sub_80403BE @ 0x080403BE
unsigned __int8 *__fastcall sub_80403BE(unsigned int a1, unsigned int a2)
{
  int v2; // r2
  int v3; // r3
  int v4; // r2
  int v5; // r3
  unsigned __int8 v7; // [sp+8h] [bp-10h] BYREF
  char v8; // [sp+9h] [bp-Fh]
  char v9; // [sp+Ah] [bp-Eh]
  char v10; // [sp+Bh] [bp-Dh]
  unsigned __int8 v11[4]; // [sp+Ch] [bp-Ch] BYREF
  void *v12; // [sp+10h] [bp-8h] BYREF

  v7 = -101;
  v8 = 7;
  v9 = 6;
  v10 = 113;
  sub_803A884(&v7, a1, a2 | 0x100000000LL);
  v7 = -94;
  v8 = 7;
  v9 = 29;
  v10 = 39;
  sub_803A48C(&v7, 42, v2, v3);
  sub_802FC9C(171, 0x15u, (int)&unk_80404F4, 1);
  v7 = -94;
  v8 = 51;
  v9 = 29;
  v10 = 39;
  sub_803A48C(&v7, 42, v4, v5);
  sub_802FC9C(171, 0x41u, (int)&unk_80404F8, 1);
  v11[0] = -94;
  v11[1] = 97;
  v11[2] = 29;
  v11[3] = 23;
  v12 = &unk_804BDCC;
  return sub_803AA9A(v11, 42, 0, (int *)&v12, 5, 4);
}


// Function: sub_8040476 @ 0x08040476
unsigned __int8 *__fastcall sub_8040476(unsigned __int8 *a1, int a2, int a3, int a4)
{
  if ( a2 == 1 )
    return sub_8040120(a1, a3, a4);
  if ( a3 == 1 )
    return sub_803C078(*a1 + 1, a1[1] + 1, (int)&unk_804CF38, 0);
  return (unsigned __int8 *)a4;
}


// Function: sub_80404A6 @ 0x080404A6
char *__fastcall sub_80404A6(char *result, char *a2, bool *a3)
{
  char v3; // r1
  char v4; // r4
  int v5; // r1

  if ( (byte_2000104D & 0x40) == 0 )
  {
    if ( !a2 )
      goto LABEL_18;
    if ( (byte_2000104D & 0x80) == 0 )
    {
      v4 = 3;
LABEL_17:
      *a2 = v4;
      goto LABEL_18;
    }
LABEL_16:
    v4 = 7;
    goto LABEL_17;
  }
  if ( (byte_2000104D & 0x80) == 0 )
  {
    if ( a2 )
      *a2 = 3;
    if ( a3 )
    {
      *a3 = 0;
LABEL_7:
      if ( !result )
        return result;
      v3 = 3;
      goto LABEL_9;
    }
    return result;
  }
  if ( a2 )
    goto LABEL_16;
LABEL_18:
  if ( a3 )
  {
    v5 = ((unsigned __int8)byte_2000104D >> 6) & 1;
    *a3 = (byte_2000104D & 0x40) != 0;
    if ( v5 != 1 )
      goto LABEL_7;
    if ( result )
    {
      v3 = 7;
LABEL_9:
      *result = v3;
    }
  }
  return result;
}


// Function: nullsub_2 @ 0x0804054C
void nullsub_2()
{
  ;
}


// Function: sub_804054E @ 0x0804054E
int sub_804054E()
{
  int v0; // r5
  unsigned __int8 *v1; // r0
  unsigned __int8 *v2; // r0
  int v3; // t1
  void (*v4)(void); // r0
  int v5; // t1
  int v6; // r0
  bool v7; // zf
  int v8; // r5
  unsigned __int8 *v9; // r1
  unsigned __int8 *v10; // r1
  int v11; // t1
  void (*v12)(void); // r0
  unsigned __int8 *v13; // r1
  int v14; // t1
  bool v15; // zf
  int v16; // t1
  int v17; // t1
  int v18; // t1
  bool v19; // zf
  int v20; // t1
  int v21; // t1
  int v22; // r0
  void (*v23)(void); // r0
  bool v24; // zf
  bool v25; // zf
  int v26; // r0
  void (*v27)(void); // r0
  bool v28; // zf
  bool v29; // zf
  bool v30; // zf
  int v31; // r0
  void (*v32)(void); // r0
  bool v33; // zf
  bool v34; // zf
  int result; // r0
  bool v36; // zf
  bool v37; // zf

  sub_803E438();
  byte_20001F74 = byte_2000104E;
  byte_20001F75 = byte_200010DC;
  byte_20001F76 = byte_200010E1;
  v0 = 0;
  v1 = (unsigned __int8 *)&unk_8040738;
  while ( 1 )
  {
    v3 = *v1;
    v2 = v1 + 8;
    if ( v3 == (unsigned __int8)byte_2000104E )
      break;
    ++v0;
    v5 = *v2;
    v1 = v2 + 8;
    if ( v5 == (unsigned __int8)byte_2000104E )
      break;
    if ( ++v0 >= 34 )
      goto LABEL_9;
  }
  v4 = (void (*)(void))*((_DWORD *)&unk_8040738 + 2 * v0 + 1);
  if ( v4 )
  {
    if ( byte_2000104E != 18 )
    {
      byte_20001F72 = 0;
      byte_20001F73 = 0;
    }
    v4();
  }
LABEL_9:
  v6 = *((unsigned __int8 *)&unk_8040738 + 8 * v0);
  v7 = v6 == 1;
  if ( v6 != 1 )
    v7 = v6 == 2;
  if ( v7 )
  {
    v8 = 0;
    v9 = (unsigned __int8 *)&unk_8040849;
    while ( 1 )
    {
      v11 = *v9;
      v10 = v9 + 8;
      if ( v11 == (unsigned __int8)byte_200010DC )
        break;
      ++v8;
      v14 = *v10;
      v13 = v10 + 8;
      v15 = v14 == (unsigned __int8)byte_200010DC;
      if ( v14 != (unsigned __int8)byte_200010DC )
      {
        ++v8;
        v16 = *v13;
        v13 += 8;
        v15 = v16 == (unsigned __int8)byte_200010DC;
      }
      if ( !v15 )
      {
        ++v8;
        v17 = *v13;
        v13 += 8;
        v15 = v17 == (unsigned __int8)byte_200010DC;
      }
      if ( v15 )
        break;
      ++v8;
      v18 = *v13;
      v9 = v13 + 8;
      v19 = v18 == (unsigned __int8)byte_200010DC;
      if ( v18 != (unsigned __int8)byte_200010DC )
      {
        ++v8;
        v20 = *v9;
        v9 += 8;
        v19 = v20 == (unsigned __int8)byte_200010DC;
      }
      if ( !v19 )
      {
        ++v8;
        v21 = *v9;
        v9 += 8;
        v19 = v21 == (unsigned __int8)byte_200010DC;
      }
      if ( v19 )
        break;
      if ( ++v8 >= 21 )
        goto LABEL_28;
    }
    v12 = (void (*)(void))*((_DWORD *)&unk_8040848 + 2 * v8 + 1);
    if ( v12 )
      v12();
  }
LABEL_28:
  v22 = 0;
  if ( byte_2000128E == 1 )
    goto LABEL_29;
  v22 = 1;
  v24 = byte_2000128E == 3;
  if ( byte_2000128E != 3 )
  {
    v22 = 2;
    v24 = byte_2000128E == 2;
  }
  if ( v24 )
    goto LABEL_29;
  v22 = 3;
  v25 = byte_2000128E == 4;
  if ( byte_2000128E != 4 )
  {
    v22 = 4;
    v25 = byte_2000128E == 5;
  }
  if ( !v25 )
  {
    v22 = 5;
    v25 = byte_2000128E == 0;
  }
  if ( v25 )
  {
LABEL_29:
    v23 = (void (*)(void))*((_DWORD *)&unk_80408F0 + 2 * v22 + 1);
    if ( v23 )
      v23();
  }
  v26 = 0;
  if ( byte_20001360 == 1 )
    goto LABEL_40;
  v26 = 1;
  v28 = byte_20001360 == 2;
  if ( byte_20001360 != 2 )
  {
    v26 = 2;
    v28 = byte_20001360 == 3;
  }
  if ( v28 )
    goto LABEL_40;
  v26 = 3;
  v29 = byte_20001360 == 4;
  if ( byte_20001360 != 4 )
  {
    v26 = 4;
    v29 = byte_20001360 == 5;
  }
  if ( v29 )
    goto LABEL_40;
  v26 = 5;
  v30 = byte_20001360 == 6;
  if ( byte_20001360 != 6 )
  {
    v26 = 6;
    v30 = byte_20001360 == 7;
  }
  if ( !v30 )
  {
    v26 = 7;
    v30 = byte_20001360 == 0;
  }
  if ( v30 )
  {
LABEL_40:
    v27 = (void (*)(void))*((_DWORD *)&unk_8040928 + 2 * v26 + 1);
    if ( v27 )
      v27();
  }
  v31 = 0;
  if ( byte_200013B8 == 1 )
    goto LABEL_54;
  v31 = 1;
  v33 = byte_200013B8 == 3;
  if ( byte_200013B8 != 3 )
  {
    v31 = 2;
    v33 = byte_200013B8 == 2;
  }
  if ( v33 )
    goto LABEL_54;
  v31 = 3;
  v34 = byte_200013B8 == 4;
  if ( byte_200013B8 != 4 )
  {
    v31 = 4;
    v34 = byte_200013B8 == 5;
  }
  if ( !v34 )
  {
    v31 = 5;
    v34 = byte_200013B8 == 0;
  }
  if ( v34 )
  {
LABEL_54:
    v32 = (void (*)(void))*((_DWORD *)&unk_8040968 + 2 * v31 + 1);
    if ( v32 )
      v32();
  }
  result = 0;
  if ( byte_200013C7 == 1 )
    goto LABEL_65;
  result = 1;
  v36 = byte_200013C7 == 0;
  if ( byte_200013C7 )
  {
    result = 2;
    v36 = *(unsigned __int8 *)sub_80409A8 == (unsigned __int8)byte_200013C7;
  }
  if ( v36 )
    goto LABEL_65;
  result = 3;
  v37 = loc_80409B0 == (unsigned __int8)byte_200013C7;
  if ( loc_80409B0 != (unsigned __int8)byte_200013C7 )
  {
    result = 4;
    v37 = loc_80409B8 == (unsigned __int8)byte_200013C7;
  }
  if ( !v37 )
  {
    result = 5;
    v37 = loc_80409C0 == (unsigned __int8)byte_200013C7;
  }
  if ( v37 )
  {
LABEL_65:
    result = *((_DWORD *)&unk_8040998 + 2 * result + 1);
    if ( result )
      return ((int (*)(void))result)();
  }
  return result;
}


// Function: sub_8040724 @ 0x08040724
char *sub_8040724()
{
  return &byte_20001F74;
}


// Function: sub_80409A8 @ 0x080409A8
int __fastcall sub_80409A8(unsigned int a1, int *a2)
{
  int v4; // r8
  int v5; // r5
  int v6; // r0
  int v7; // r1
  int v8; // r0
  unsigned int v9; // r0
  unsigned int v10; // r2
  int v11; // r0
  _DWORD v13[16]; // [sp+0h] [bp-40h] BYREF

  ((void (__fastcall *)(_DWORD *, void *, int))loc_80306A8)(v13, &unk_8040A84, 36);
  v4 = sub_8033318(a1);
  if ( !HIBYTE(word_20013444) )
  {
    if ( v4 < 0 )
      return v4;
    v5 = (int)*(&off_8066F70 + v4);
    sub_80333F0();
    if ( v4 == (unsigned __int16)word_2001344A )
    {
      *a2 = 1;
LABEL_21:
      a2[1] = *(unsigned __int8 *)(v5 + 9);
      a2[2] = *(unsigned __int8 *)(v5 + 9);
      a2[6] = *(unsigned __int8 *)(v5 + 11);
      a2[7] = *(unsigned __int8 *)(v5 + 10);
      a2[8] = 0;
      return sub_803340E(0);
    }
    if ( (*(_BYTE *)(v5 + 6) & 0x20) != 0 )
    {
      *a2 = 4;
    }
    else
    {
      v6 = *(_BYTE *)(v5 + 6) & 0x16;
      *a2 = v6;
      if ( v6 != 4 )
        goto LABEL_21;
    }
    v7 = *(unsigned __int8 *)(v5 + 8);
    if ( *(_BYTE *)(v5 + 8) )
    {
      v8 = v13[((int)(unsigned __int8)byte_8066F14[*(unsigned __int8 *)(v5 + 8)] >> 4) - 2];
      if ( v8 == 16 )
        --v7;
    }
    else if ( (*(_BYTE *)(v5 + 6) & 0x40) != 0 )
    {
      v8 = 1;
    }
    else
    {
      v8 = 2;
    }
    a2[3] = v8;
    a2[4] = v7;
    if ( (*(_BYTE *)(v5 + 6) & 0x80) != 0 )
    {
      v9 = *(_DWORD *)v5 - HIDWORD(qword_2001344C);
      v10 = 2 * (v9 / 2);
      if ( v9 != v10 )
      {
        a2[5] = v10;
        goto LABEL_21;
      }
      v11 = v10 - 2;
    }
    else
    {
      v11 = -1;
    }
    a2[5] = v11;
    goto LABEL_21;
  }
  return -25;
}


// Function: sub_8040AA8 @ 0x08040AA8
int __fastcall sub_8040AA8(int *a1)
{
  int v1; // r3
  int v2; // r3
  int v3; // r5
  int result; // r0
  char *v5; // r4

  v1 = ~*a1;
  if ( *((_BYTE *)a1 + 6) )
  {
    EXTI_IMR &= v1;
    dword_40010404 &= ~*a1;
    *(int *)((char *)&EXTI_IMR + *((char *)a1 + 4)) |= *a1;
    dword_40010408 &= ~*a1;
    dword_4001040C &= ~*a1;
    v2 = *((char *)a1 + 5);
    v3 = *a1;
    if ( v2 == 16 )
    {
      dword_40010408 |= v3;
      result = *a1 | dword_4001040C;
      dword_4001040C = result;
      return result;
    }
    v5 = (char *)&EXTI_IMR + v2;
    result = *(int *)((char *)&EXTI_IMR + v2) | v3;
  }
  else
  {
    v5 = (char *)&EXTI_IMR + *((char *)a1 + 4);
    result = *(_DWORD *)v5 & v1;
  }
  *(_DWORD *)v5 = result;
  return result;
}


// Function: sub_8040B16 @ 0x08040B16
int __fastcall sub_8040B16(int result)
{
  dword_40010414 = result;
  return result;
}


// Function: sub_8040B28 @ 0x08040B28
int __fastcall sub_8040B28(unsigned __int8 *a1, unsigned __int8 *a2, int a3)
{
  int i; // r3
  int v4; // r4
  int v5; // t1
  int v6; // t1

  for ( i = 0; i < a3; ++i )
  {
    v5 = *a1++;
    v4 = v5;
    v6 = *a2++;
    if ( v4 != v6 )
      return i;
  }
  if ( a3 == i )
    ++i;
  return i;
}


// Function: sub_8040B4C @ 0x08040B4C
int __fastcall sub_8040B4C(int a1, int a2, unsigned __int8 a3)
{
  return sub_8040B54(a1, a2, (unsigned __int16)(a3 | (a3 << 8)) | ((unsigned __int16)(a3 | (a3 << 8)) << 16));
}


// Function: sub_8040B54 @ 0x08040B54
int __fastcall sub_8040B54(int a1, unsigned int a2, int a3)
{
  int result; // r0
  unsigned int v4; // r3
  bool v5; // cf
  int v6; // r1
  int v7; // r1
  unsigned int v8; // r1

  result = a1 + a2;
  v4 = result & 3;
  if ( (result & 3) != 0 )
  {
    v5 = a2 >= v4;
    a2 -= v4;
    if ( !v5 )
    {
      v8 = a2 + v4;
      if ( v8 )
        *(_BYTE *)--result = a3;
      if ( __CFSHL__(v8, 31) )
        *(_BYTE *)--result = a3;
      return result;
    }
    if ( (result & 1) != 0 )
      *(_BYTE *)--result = a3;
    if ( __CFSHL__(v4, 31) )
    {
      *(_WORD *)(result - 2) = a3;
      result -= 2;
    }
  }
  do
  {
    v5 = a2 >= 0x10;
    a2 -= 16;
    if ( v5 )
    {
      *(_DWORD *)(result - 16) = a3;
      *(_DWORD *)(result - 12) = a3;
      *(_DWORD *)(result - 8) = a3;
      *(_DWORD *)(result - 4) = a3;
      result -= 16;
    }
  }
  while ( a2 != 0 && v5 );
  v5 = __CFSHL__(a2, 29);
  v6 = a2 << 29;
  if ( v5 )
  {
    *(_DWORD *)(result - 8) = a3;
    *(_DWORD *)(result - 4) = a3;
    result -= 8;
  }
  if ( v6 < 0 )
  {
    *(_DWORD *)(result - 4) = a3;
    result -= 4;
  }
  v5 = __CFSHL__(v6, 2);
  v7 = 4 * v6;
  if ( v5 )
  {
    *(_WORD *)(result - 2) = a3;
    result -= 2;
  }
  if ( v7 < 0 )
    *(_BYTE *)--result = a3;
  return result;
}


// Function: sub_8040BB4 @ 0x08040BB4
int *__fastcall sub_8040BB4(int a1, int a2, int a3)
{
  *(_DWORD *)(a2 + 12) = *(_DWORD *)(a3 + 8) + *(_DWORD *)(a3 + 12);
  *(_BYTE *)(a2 + 9) = *(_BYTE *)(a3 + 20);
  *(_BYTE *)(a2 + 10) = 0;
  *(_BYTE *)(a2 + 7) = 3;
  return sub_8033356(a2, a1);
}


// Function: sub_8040BD8 @ 0x08040BD8
int __fastcall sub_8040BD8(unsigned int a1)
{
  int v1; // r4
  int v2; // r0
  int v3; // r6
  int v4; // r5
  int v5; // r7
  int v6; // r0

  v1 = 0;
  v2 = sub_8033318(a1);
  v3 = v2;
  if ( v2 >= 0 )
  {
    v4 = (int)*(&off_8066F70 + v2);
    v5 = dword_8066F60[v2];
    sub_80333F0();
    if ( *(_BYTE *)(v4 + 6) == 16 )
    {
      sub_8040BB4((unsigned __int8)v3, v4, v5);
    }
    else
    {
      v6 = *(unsigned __int8 *)(v4 + 11);
      if ( v6 == 255 )
        v1 = -43;
      else
        *(_BYTE *)(v4 + 11) = v6 + 1;
    }
    return sub_803340E(v1);
  }
  return v3;
}


// Function: sub_8040C28 @ 0x08040C28
// attributes: thunk
int sub_8040C28(void)
{
  return sub_8045096();
}


// Function: sub_8040C3C @ 0x08040C3C
int __fastcall sub_8040C3C(int a1, int a2, int a3)
{
  int v3; // r4
  int v4; // r5
  int v5; // r6
  int v6; // r7
  int v7; // r8
  int v8; // r9
  int v9; // r10
  int v10; // r11
  int v11; // lr
  int v12; // r1
  int v14; // [sp-48h] [bp-48h] BYREF
  int v15; // [sp-44h] [bp-44h]
  int v16; // [sp-40h] [bp-40h]
  int v17; // [sp-3Ch] [bp-3Ch]
  int v18; // [sp-38h] [bp-38h]
  int v19; // [sp-34h] [bp-34h]
  int v20; // [sp-30h] [bp-30h]
  int v21; // [sp-2Ch] [bp-2Ch]
  int v22; // [sp-24h] [bp-24h]
  int v23; // [sp-20h] [bp-20h]
  int v24; // [sp-1Ch] [bp-1Ch]
  int v25; // [sp-18h] [bp-18h]
  unsigned int v26; // [sp-14h] [bp-14h]
  int v27; // [sp-10h] [bp-10h]
  unsigned int v28; // [sp-8h] [bp-8h]
  int v29; // [sp-4h] [bp-4h]

  v28 = v11 & 0xFFFFFFFE;
  v29 = 0x1000000;
  v23 = a1;
  v24 = a2;
  v25 = a3;
  v26 = v11 & 0xFFFFFFFE;
  v27 = 0x1000000;
  v22 = -7;
  v14 = v3;
  v15 = v4;
  v16 = v5;
  v17 = v6;
  v18 = v7;
  v19 = v8;
  v20 = v9;
  v21 = v10;
  v12 = (int)*(&off_8066F70 + (unsigned __int16)word_2001344A);
  *(_DWORD *)(v12 + 12) = &v14;
  byte_20013449 = -1;
  *(_BYTE *)(v12 + 7) = 0;
  return sub_8040C7A();
}


// Function: sub_8040C7A @ 0x08040C7A
// positive sp value has been detected, the output may be wrong!
int sub_8040C7A()
{
  void *v0; // r6
  int v1; // r7
  char (**v7)[20]; // r5
  int v8; // r0
  int v9; // r2
  int *v10; // r1
  unsigned int v11; // r4
  unsigned int *v12; // r3
  void **v13; // r4
  unsigned int v14; // r6
  unsigned int *v15; // r3
  void *v16; // r6
  int v17; // r0
  int (*v18)(void); // lr
  __int16 v20; // [sp-10h] [bp-10h]
  int v21; // [sp-Ch] [bp-Ch]
  int v22; // [sp-8h] [bp-8h]
  int v23; // [sp-4h] [bp-4h]

  byte_20013447 = 0;
  word_2001344A = 0;
  _R0 = 0;
  __asm { MSR.W   BASEPRI, R0 }
  v7 = &off_8066FA4;
  v8 = sub_80332A0((int)&off_8066FA4);
  if ( !v8 )
  {
    while ( 1 )
      ;
  }
  v9 = (int)*(&off_8066F70 + v8);
  v10 = &dword_20013440;
  v11 = *(unsigned __int8 *)(v9 + 7);
  v12 = *(unsigned int **)(v9 + 12);
  if ( v11 == 2 )
    goto LABEL_5;
  if ( v11 != 3 )
  {
    v11 = *v12;
    v7 = (char (**)[20])v12[1];
    v0 = (void *)v12[2];
    v1 = v12[3];
    v12 += 8;
LABEL_5:
    v8 = linux_eabi_syscall(v1, (void *)v8, &dword_20013440, (void *)v9, v12, (void *)v11, v7, v0);
  }
  v13 = *(void ***)&(*v7[1])[4 * v8];
  v14 = (unsigned int)v13[1];
  *(v12 - 3) = (unsigned int)sub_8066FC0;
  *(v12 - 2) = v14;
  *(v12 - 1) = 0x1000000;
  v15 = v12 - 7;
  v16 = *v13;
  *(v15 - 2) = -7;
  *(v15 - 1) = (unsigned int)v16;
  v17 = linux_eabi_syscall(0x1000000, (void *)v8, v10, (void *)v9, v15 - 3, v13, (void *)0xFFFFFFF9, v16);
  *(_WORD *)(v21 + 10) = v20;
  v18 = *(int (**)(void))(v23 + 4);
  *(_BYTE *)(v21 + 9) = *(_BYTE *)(v22 + 9);
  *(_DWORD *)(v22 + 12) = 0;
  return v18();
}


// Function: sub_8040D2A @ 0x08040D2A
int __fastcall sub_8040D2A(int a1, int a2, int a3, int a4, unsigned int CPSR, char a6)
{
  bool v6; // zf
  int result; // r0

  __disable_irq();
  CPSR = __get_CPSR();
  v6 = HIBYTE(word_20013444) == 0;
  result = HIBYTE(word_20013444) + 1;
  ++HIBYTE(word_20013444);
  if ( v6 )
  {
    result = HIBYTE(dword_20013440);
    if ( HIBYTE(dword_20013440) != 1 )
    {
      result = (unsigned __int16)word_2001344A;
      if ( word_2001344A )
      {
        result = *((_DWORD *)*(&off_8066F70 + (unsigned __int16)word_2001344A) + 3);
        if ( !result )
        {
          CPSR = (unsigned int)&CPSR;
          result = __get_CPSR();
          __enable_irq();
          return result;
        }
      }
      if ( (a6 & 8) != 0 )
        result = __get_CPSR();
    }
  }
  __enable_irq();
  return result;
}


// Function: sub_8040DF4 @ 0x08040DF4
// positive sp value has been detected, the output may be wrong!
int __fastcall sub_8040DF4(int a1, int a2, int a3, unsigned __int8 *a4)
{
  int v4; // r4
  int v5; // r5
  int v6; // r6
  int v7; // r7
  int v8; // r8
  int v9; // r9
  unsigned __int8 *v10; // r10
  int v11; // r11
  int v12; // r1
  _DWORD v18[5]; // [sp-20h] [bp-20h] BYREF
  int v19; // [sp-Ch] [bp-Ch]
  unsigned __int8 *v20; // [sp-8h] [bp-8h]
  int v21; // [sp-4h] [bp-4h]

  while ( a4[8] )
  {
    --a4[8];
    v19 = a3;
    v20 = a4;
    a4[3] = 1;
    a4[4] = a3;
    sub_80335EA();
    a3 = v19;
    a4 = v20;
    v20[3] = 0;
  }
  if ( !*((_WORD *)a4 + 5) || (v12 = (int)*(&off_8066F70 + *((unsigned __int16 *)a4 + 5)), *(_DWORD *)(v12 + 12)) )
    JUMPOUT(0x8040C88);
  if ( a3 || a4[1] | *a4 | a4[2] || a4[7] != 1 )
  {
    __asm { SVC     1 }
    return sub_8040E68();
  }
  else
  {
    v18[0] = v4;
    v18[1] = v5;
    v18[2] = v6;
    v18[3] = v7;
    v18[4] = v8;
    v19 = v9;
    v20 = v10;
    v21 = v11;
    *(_DWORD *)(v12 + 12) = v18;
    *(_BYTE *)(v12 + 7) = 1;
    return sub_8040C7A();
  }
}


// Function: sub_8040E68 @ 0x08040E68
int __fastcall sub_8040E68(int a1, int a2, int a3)
{
  sub_8040BB4(a1, a2, a3);
  return sub_8040C7A();
}


// Function: sub_8040E72 @ 0x08040E72
unsigned int sub_8040E72()
{
  return __get_CPSR() & 1;
}


// Function: sub_8040E7C @ 0x08040E7C
int __fastcall sub_8040E7C(char a1)
{
  int result; // r0

  result = a1 & 1;
  __asm { MSR.W   PRIMASK, R0 }
  return result;
}


// Function: sub_8040E86 @ 0x08040E86
unsigned int sub_8040E86()
{
  return __get_CPSR();
}


// Function: sub_8040E8C @ 0x08040E8C
int __fastcall sub_8040E8C(int result)
{
  __asm { MSR.W   BASEPRI, R0 }
  return result;
}


// Function: App_SVC_Handler @ 0x08040E94
int __fastcall App_SVC_Handler(
        int a1,
        int a2,
        int a3,
        int a4,
        int a5,
        int a6,
        int a7,
        int a8,
        int a9,
        int a10,
        int a11)
{
  return off_8040EA4[*(unsigned __int8 *)(a11 - 2)]();
}


// Function: sub_8040ECC @ 0x08040ECC
int __fastcall sub_8040ECC(unsigned __int8 *a1, unsigned __int8 *a2, int a3)
{
  unsigned int v3; // r3
  unsigned int v4; // r12

  while ( 1 )
  {
    if ( !a3 )
      return 0;
    v3 = *a2;
    v4 = *a1;
    if ( v4 != v3 )
      break;
    if ( !*a1++ )
      return 0;
    ++a2;
    --a3;
  }
  if ( v4 >= v3 )
    return 1;
  else
    return -1;
}


// Function: sub_8040EF8 @ 0x08040EF8
void __fastcall __spoils<R1,R2,R3,R12> sub_8040EF8(_BYTE *a1, unsigned __int8 *a2, unsigned int a3)
{
  bool v3; // cf
  int v4; // r3
  int v5; // t1
  unsigned int v6; // r12
  unsigned int v7; // r1
  int v8; // t1
  int v9; // t1

  if ( (_DWORD)a2 << 30 )
  {
    if ( a3 < 4 )
    {
LABEL_11:
      if ( !a3 )
        return;
      do
      {
        v9 = *a2++;
        --a3;
        *a1++ = v9;
      }
      while ( v9 && a3 );
    }
    else
    {
      while ( 1 )
      {
        v8 = *a2++;
        --a3;
        *a1++ = v8;
        if ( !v8 )
          break;
        if ( !((_DWORD)a2 << 30) )
          goto LABEL_2;
      }
    }
  }
  else
  {
    while ( 1 )
    {
LABEL_2:
      v3 = a3 >= 4;
      a3 -= 4;
      if ( !v3 )
      {
        a3 += 4;
        goto LABEL_11;
      }
      v5 = *(_DWORD *)a2;
      a2 += 4;
      v4 = v5;
      v6 = (v5 - 16843009) & ~v5 & 0x80808080;
      if ( v6 )
        break;
      *(_DWORD *)a1 = v4;
      a1 += 4;
    }
    v7 = 24 - __clz(bswap32(v6));
    *(_DWORD *)a1 = (unsigned int)(v4 << v7) >> v7;
    a1 += 4;
  }
  if ( a3 )
    sub_8040B54((int)a1, a3, 0);
}


// Function: sub_8040F64 @ 0x08040F64
unsigned int __fastcall sub_8040F64(unsigned __int8 *a1, unsigned int a2)
{
  unsigned int i; // r2

  for ( i = 0; i < a2; ++i )
  {
    if ( !*a1++ )
      break;
  }
  return i;
}


// Function: sub_8040F7C @ 0x08040F7C
void __fastcall sub_8040F7C(int a1, int a2, _BYTE *a3, int a4, int a5, _BYTE *a6, char *a7)
{
  int v10; // r6
  int v11; // r0
  bool v12; // [sp+8h] [bp-28h] BYREF

  byte_20001F78 = *a3 + 5;
  byte_20001F79 = a3[1] + 9;
  byte_20001F7A = -100;
  byte_20001F7B = 0;
  sub_80404A6(byte_20001F04, 0, &v12);
  v10 = a1 + 25 * a4;
  if ( a2 == 3 )
  {
    if ( byte_20001F04[0] == 7
      && *((_BYTE *)&unk_8065844 + 3072 * *(unsigned __int8 *)(v10 + 11) + 12 * *(unsigned __int8 *)(v10 + 10) + 1) )
    {
      byte_20001F04[0] = 6;
    }
    byte_20001F0C = (unsigned __int8)sub_803071C(*((unsigned __int8 **)&unk_8065844
                                                 + 768 * *(unsigned __int8 *)(v10 + 11)
                                                 + 3 * *(unsigned __int8 *)(v10 + 10)
                                                 + a5
                                                 + 1));
    v11 = *((_DWORD *)&unk_8065844 + 768 * *(unsigned __int8 *)(v10 + 11) + 3 * *(unsigned __int8 *)(v10 + 10) + a5 + 1);
  }
  else if ( a2 == 2 )
  {
    if ( byte_20001F04[0] == 7
      && byte_80559A4[0x2000 * *(unsigned __int8 *)(v10 + 11) + 7 + 32 * *(unsigned __int8 *)(v10 + 10)] )
    {
      byte_20001F04[0] = 6;
    }
    byte_20001F0C = (unsigned __int8)sub_803071C(*(unsigned __int8 **)&byte_80559A4[0x2000
                                                                                  * *(unsigned __int8 *)(v10 + 11)
                                                                                  + 16
                                                                                  + 32 * *(unsigned __int8 *)(v10 + 10)
                                                                                  + 8 * a5]);
    v11 = *(_DWORD *)&byte_80559A4[0x2000 * *(unsigned __int8 *)(v10 + 11)
                                 + 16
                                 + 32 * *(unsigned __int8 *)(v10 + 10)
                                 + 8 * a5];
  }
  else
  {
    if ( byte_20001F04[0] == 7
      && *((_BYTE *)&unk_805B75C + 5120 * *(unsigned __int8 *)(v10 + 11) + 20 * *(unsigned __int8 *)(v10 + 10) + 2) )
    {
      byte_20001F04[0] = 6;
    }
    byte_20001F0C = (unsigned __int8)sub_803071C(*((unsigned __int8 **)&unk_805B75C
                                                 + 1280 * *(unsigned __int8 *)(v10 + 11)
                                                 + 5 * *(unsigned __int8 *)(v10 + 10)
                                                 + 2 * a5
                                                 + 2));
    v11 = *((_DWORD *)&unk_805B75C
          + 1280 * *(unsigned __int8 *)(v10 + 11)
          + 5 * *(unsigned __int8 *)(v10 + 10)
          + 2 * a5
          + 2);
  }
  dword_20001F08 = v11;
  sub_803E4F4(0, a4, (unsigned __int8 *)byte_20001F04, byte_20001F7A, a6, a7);
  JUMPOUT(0x80421CA);
}


// Function: sub_80410E0 @ 0x080410E0
void __fastcall sub_80410E0(int a1, int a2, _BYTE *a3, int a4, int a5, _BYTE *a6, char *a7)
{
  int v10; // r7
  int v11; // r2
  int v12; // r3
  unsigned __int8 *v13; // r2
  int v14; // r0
  int v15; // r1
  _BYTE *v16; // r2
  int v17; // r0
  int v18; // r1
  _BYTE *v19; // r2
  int v20; // r0
  int v21; // r1
  _BYTE *v22; // r2
  char v23; // r0
  bool v24; // [sp+8h] [bp-30h] BYREF
  int v25; // [sp+10h] [bp-28h]

  v25 = a4;
  sub_80404A6(byte_20001F04, 0, &v24);
  byte_20001F78 = *a3 + 4;
  byte_20001F79 = a3[1] + 5;
  byte_20001F7A = 0;
  byte_20001F7B = 0;
  v10 = a1 + 25 * (unsigned __int8)v25;
  v11 = *(unsigned __int8 *)(v10 + 10) + (*(unsigned __int8 *)(v10 + 11) << 8);
  if ( a2 == 1 )
  {
    v12 = 5 * v11;
    v13 = (unsigned __int8 *)*((_DWORD *)&unk_805B75C + 5 * v11 + 2 * a5 + 2);
  }
  else if ( a2 == 2 )
  {
    v12 = (int)byte_80559A4;
    v13 = *(unsigned __int8 **)&byte_80559A4[32 * v11 + 16 + 8 * a5];
  }
  else
  {
    v12 = 3 * v11;
    v13 = (unsigned __int8 *)*((_DWORD *)&unk_8065844 + 3 * v11 + a5 + 1);
  }
  dword_20001F7C = (int)&unk_804D758 + 8 * *v13 - 8;
  sub_803A74A((unsigned __int8 *)&byte_20001F78, &dword_20001F7C, 0, v12);
  sub_8040B4C((int)&unk_20001D10, 128, 0x20u);
  if ( a2 == 1 )
  {
    if ( byte_20001F04[0] == 7
      && *((_BYTE *)&unk_805B75C + 5120 * *(unsigned __int8 *)(v10 + 11) + 20 * *(unsigned __int8 *)(v10 + 10) + 2) )
    {
      byte_20001F04[0] = 6;
    }
    v14 = (unsigned __int8)((unsigned __int8)sub_803071C(*((unsigned __int8 **)&unk_805B75C
                                                         + 1280 * *(unsigned __int8 *)(v10 + 11)
                                                         + 5 * *(unsigned __int8 *)(v10 + 10)
                                                         + 2 * a5
                                                         + 2))
                          - 1);
    v15 = 0;
    if ( v14 >= 1 )
    {
      v16 = &unk_20001D10;
      do
      {
        *v16++ = *(_BYTE *)(v15
                          + *((_DWORD *)&unk_805B75C
                            + 1280 * *(unsigned __int8 *)(v10 + 11)
                            + 5 * *(unsigned __int8 *)(v10 + 10)
                            + 2 * a5
                            + 2)
                          + 1);
        ++v15;
      }
      while ( v15 < v14 );
    }
  }
  else if ( a2 == 2 )
  {
    if ( byte_20001F04[0] == 7
      && *((_BYTE *)&unk_805B75C + 5120 * *(unsigned __int8 *)(v10 + 11) + 20 * *(unsigned __int8 *)(v10 + 10) + 2) )
    {
      byte_20001F04[0] = 6;
    }
    v17 = (unsigned __int8)((unsigned __int8)sub_803071C(*(unsigned __int8 **)&byte_80559A4[0x2000
                                                                                          * *(unsigned __int8 *)(v10 + 11)
                                                                                          + 16
                                                                                          + 32
                                                                                          * *(unsigned __int8 *)(v10 + 10)
                                                                                          + 8 * a5])
                          - 1);
    v18 = 0;
    if ( v17 >= 1 )
    {
      v19 = &unk_20001D10;
      do
      {
        *v19++ = *(_BYTE *)(v18
                          + *(_DWORD *)&byte_80559A4[0x2000 * *(unsigned __int8 *)(v10 + 11)
                                                   + 16
                                                   + 32 * *(unsigned __int8 *)(v10 + 10)
                                                   + 8 * a5]
                          + 1);
        ++v18;
      }
      while ( v18 < v17 );
    }
  }
  else
  {
    if ( byte_20001F04[0] == 7
      && *((_BYTE *)&unk_8065844 + 3072 * *(unsigned __int8 *)(v10 + 11) + 12 * *(unsigned __int8 *)(v10 + 10) + 1) )
    {
      byte_20001F04[0] = 6;
    }
    v20 = (unsigned __int8)((unsigned __int8)sub_803071C(*((unsigned __int8 **)&unk_8065844
                                                         + 768 * *(unsigned __int8 *)(v10 + 11)
                                                         + 3 * *(unsigned __int8 *)(v10 + 10)
                                                         + a5
                                                         + 1))
                          - 1);
    v21 = 0;
    if ( v20 >= 1 )
    {
      v22 = &unk_20001D10;
      do
      {
        *v22++ = *(_BYTE *)(v21
                          + *((_DWORD *)&unk_8065844
                            + 768 * *(unsigned __int8 *)(v10 + 11)
                            + 3 * *(unsigned __int8 *)(v10 + 10)
                            + a5
                            + 1)
                          + 1);
        ++v21;
      }
      while ( v21 < v20 );
    }
  }
  byte_20001F78 = *a3 + 25;
  byte_20001F79 = a3[1] + 9;
  byte_20001F7A = -124;
  byte_20001F7B = 12;
  byte_20001F0D = 0;
  sub_802FD28((int)&unk_20001D10, 128);
  byte_20001F0C = v23;
  dword_20001F08 = (int)&unk_20001D10;
  sub_803E4F4(0, (unsigned __int8)v25, (unsigned __int8 *)byte_20001F04, byte_20001F7A, a6, a7);
  JUMPOUT(0x8042054);
}


// Function: sub_8041338 @ 0x08041338
void __fastcall sub_8041338(int a1, int a2, _BYTE *a3, int a4, int a5, _BYTE *a6, char *a7)
{
  int v10; // r8
  int v11; // r4
  int v12; // r0
  char *v13; // r9
  char v14; // r0
  bool v15; // [sp+8h] [bp-30h] BYREF
  int v16; // [sp+10h] [bp-28h]

  v16 = a4;
  sub_80404A6(byte_20001F04, 0, &v15);
  byte_20001F78 = *a3 + 5;
  byte_20001F79 = a3[1] + 2;
  byte_20001F7A = -100;
  byte_20001F7B = 12;
  byte_20001F0D = 0;
  v10 = (unsigned __int8)v16;
  v11 = a1 + 25 * (unsigned __int8)v16;
  if ( a2 == 1 )
  {
    if ( byte_20001F04[0] == 7
      && *((_BYTE *)&unk_805B75C + 5120 * *(unsigned __int8 *)(v11 + 11) + 20 * *(unsigned __int8 *)(v11 + 10) + 2) )
    {
      byte_20001F04[0] = 6;
    }
    byte_20001F0C = (unsigned __int8)sub_803071C(*((unsigned __int8 **)&unk_805B75C
                                                 + 1280 * *(unsigned __int8 *)(v11 + 11)
                                                 + 5 * *(unsigned __int8 *)(v11 + 10)
                                                 + 2 * a5
                                                 + 2));
    v12 = *((_DWORD *)&unk_805B75C
          + 1280 * *(unsigned __int8 *)(v11 + 11)
          + 5 * *(unsigned __int8 *)(v11 + 10)
          + 2 * a5
          + 2);
  }
  else if ( a2 == 2 )
  {
    if ( byte_20001F04[0] == 7
      && byte_80559A4[0x2000 * *(unsigned __int8 *)(v11 + 11) + 7 + 32 * *(unsigned __int8 *)(v11 + 10)] )
    {
      byte_20001F04[0] = 6;
    }
    byte_20001F0C = (unsigned __int8)sub_803071C(*(unsigned __int8 **)&byte_80559A4[0x2000
                                                                                  * *(unsigned __int8 *)(v11 + 11)
                                                                                  + 16
                                                                                  + 32 * *(unsigned __int8 *)(v11 + 10)
                                                                                  + 8 * a5]);
    v12 = *(_DWORD *)&byte_80559A4[0x2000 * *(unsigned __int8 *)(v11 + 11)
                                 + 16
                                 + 32 * *(unsigned __int8 *)(v11 + 10)
                                 + 8 * a5];
  }
  else
  {
    if ( byte_20001F04[0] == 7
      && *((_BYTE *)&unk_8065844 + 3072 * *(unsigned __int8 *)(v11 + 11) + 12 * *(unsigned __int8 *)(v11 + 10) + 1) )
    {
      byte_20001F04[0] = 6;
    }
    byte_20001F0C = (unsigned __int8)sub_803071C(*((unsigned __int8 **)&unk_8065844
                                                 + 768 * *(unsigned __int8 *)(v11 + 11)
                                                 + 3 * *(unsigned __int8 *)(v11 + 10)
                                                 + a5
                                                 + 1));
    v12 = *((_DWORD *)&unk_8065844 + 768 * *(unsigned __int8 *)(v11 + 11) + 3 * *(unsigned __int8 *)(v11 + 10) + a5 + 1);
  }
  dword_20001F08 = v12;
  sub_803E4F4(0, (unsigned __int8)v16, (unsigned __int8 *)byte_20001F04, byte_20001F7A, a6, a7);
  sub_803A65E((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0, (unsigned __int8)*a6, *a7);
  byte_20001F78 = *a3 + 57;
  byte_20001F79 = a3[1] + 18;
  byte_20001F7A = 62;
  byte_20001F7B = 7;
  v13 = (char *)&dword_20001044 + 78 * v10;
  sub_803A7F6((unsigned __int8 *)&byte_20001F78, 0, (unsigned __int8)v13[274]);
  byte_20001F78 = *a3 + 121;
  byte_20001F79 = a3[1] + 15;
  byte_20001F7A = 40;
  byte_20001F7B = 12;
  byte_20001F04[0] = 3;
  byte_20001F0D = 2;
  v13 += 275;
  sub_802FD28((int)v13, 4);
  byte_20001F0C = v14;
  dword_20001F08 = (int)v13;
  sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
  JUMPOUT(0x8042058);
}


// Function: sub_8041510 @ 0x08041510
void __fastcall sub_8041510(int a1, int a2, _BYTE *a3, int a4, int a5, _BYTE *a6, char *a7)
{
  int v10; // r8
  int v11; // r4
  int v12; // r0
  char *v13; // r10
  __int64 v14; // r2
  int v15; // r0
  char v16; // r8
  char v17; // r5
  char v18; // r0
  char v19; // r0
  bool v20[8]; // [sp+8h] [bp-30h] BYREF
  int v21; // [sp+10h] [bp-28h]

  v21 = a4;
  sub_80404A6(byte_20001F04, 0, v20);
  byte_20001F78 = *a3 + 5;
  byte_20001F79 = a3[1] + 2;
  byte_20001F7A = -100;
  byte_20001F7B = 12;
  byte_20001F0D = 0;
  v10 = (unsigned __int8)v21;
  v11 = a1 + 25 * (unsigned __int8)v21;
  if ( a2 == 1 )
  {
    if ( byte_20001F04[0] == 7
      && *((_BYTE *)&unk_805B75C + 5120 * *(unsigned __int8 *)(v11 + 11) + 20 * *(unsigned __int8 *)(v11 + 10) + 2) )
    {
      byte_20001F04[0] = 6;
    }
    byte_20001F0C = (unsigned __int8)sub_803071C(*((unsigned __int8 **)&unk_805B75C
                                                 + 1280 * *(unsigned __int8 *)(v11 + 11)
                                                 + 5 * *(unsigned __int8 *)(v11 + 10)
                                                 + 2 * a5
                                                 + 2));
    v12 = *((_DWORD *)&unk_805B75C
          + 1280 * *(unsigned __int8 *)(v11 + 11)
          + 5 * *(unsigned __int8 *)(v11 + 10)
          + 2 * a5
          + 2);
  }
  else if ( a2 == 2 )
  {
    if ( byte_20001F04[0] == 7
      && byte_80559A4[0x2000 * *(unsigned __int8 *)(v11 + 11) + 7 + 32 * *(unsigned __int8 *)(v11 + 10)] )
    {
      byte_20001F04[0] = 6;
    }
    byte_20001F0C = (unsigned __int8)sub_803071C(*(unsigned __int8 **)&byte_80559A4[0x2000
                                                                                  * *(unsigned __int8 *)(v11 + 11)
                                                                                  + 16
                                                                                  + 32 * *(unsigned __int8 *)(v11 + 10)
                                                                                  + 8 * a5]);
    v12 = *(_DWORD *)&byte_80559A4[0x2000 * *(unsigned __int8 *)(v11 + 11)
                                 + 16
                                 + 32 * *(unsigned __int8 *)(v11 + 10)
                                 + 8 * a5];
  }
  else
  {
    if ( byte_20001F04[0] == 7
      && *((_BYTE *)&unk_8065844 + 3072 * *(unsigned __int8 *)(v11 + 11) + 12 * *(unsigned __int8 *)(v11 + 10) + 1) )
    {
      byte_20001F04[0] = 6;
    }
    byte_20001F0C = (unsigned __int8)sub_803071C(*((unsigned __int8 **)&unk_8065844
                                                 + 768 * *(unsigned __int8 *)(v11 + 11)
                                                 + 3 * *(unsigned __int8 *)(v11 + 10)
                                                 + a5
                                                 + 1));
    v12 = *((_DWORD *)&unk_8065844 + 768 * *(unsigned __int8 *)(v11 + 11) + 3 * *(unsigned __int8 *)(v11 + 10) + a5 + 1);
  }
  dword_20001F08 = v12;
  sub_803E4F4(0, (unsigned __int8)v21, (unsigned __int8 *)byte_20001F04, byte_20001F7A, a6, a7);
  sub_803A65E((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0, (unsigned __int8)*a6, *a7);
  sub_8040B4C((int)&unk_20001F44, 5, 0x20u);
  sub_80404A6(&byte_20001FAF, 0, v20);
  v13 = (char *)&dword_20001044 + 78 * v10;
  LODWORD(v14) = &unk_20001F44;
  sub_802E2C4((unsigned __int8)byte_20001FAF, (unsigned __int8)v13[284], v14);
  sub_802FD28((int)&unk_20001F44, 5);
  v16 = sub_802FD88((unsigned __int8)byte_20001FAF, (int)&unk_20001F44, v15, 0, 0);
  v13 += 274;
  v17 = sub_802FD88(3, (int)v13, 10, 0, 0);
  byte_20001F78 = *a3 - 95 - v17 - v16;
  byte_20001F79 = a3[1] + 15;
  byte_20001F7A = v17;
  byte_20001F04[0] = 3;
  byte_20001F0D = 0;
  sub_802FD28((int)v13, 10);
  byte_20001F0C = v18;
  dword_20001F08 = (int)v13;
  sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
  byte_20001F78 += v17;
  byte_20001F7A = v16;
  byte_20001F04[0] = byte_20001FAF;
  byte_20001F0D = 2;
  sub_802FD28((int)&unk_20001F44, 5);
  byte_20001F0C = v19;
  dword_20001F08 = (int)&unk_20001F44;
  sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
  JUMPOUT(0x8042058);
}


// Function: sub_8041746 @ 0x08041746
__int64 __fastcall sub_8041746(int a1, int a2, _BYTE *a3, int a4, int a5)
{
  int v9; // r7
  int v10; // r0
  bool v12[40]; // [sp+0h] [bp-28h] BYREF

  sub_80404A6(byte_20001F04, 0, v12);
  byte_20001F78 = *a3 + 1;
  byte_20001F79 = a3[1] + 9;
  byte_20001F7A = -93;
  byte_20001F0D = 1;
  v9 = a1 + 25 * a4;
  if ( a2 == 1 )
  {
    if ( byte_20001F04[0] == 7
      && *((_BYTE *)&unk_805B75C + 5120 * *(unsigned __int8 *)(v9 + 11) + 20 * *(unsigned __int8 *)(v9 + 10) + 2) )
    {
      byte_20001F04[0] = 6;
    }
    byte_20001F0C = (unsigned __int8)sub_803071C(*((unsigned __int8 **)&unk_805B75C
                                                 + 1280 * *(unsigned __int8 *)(v9 + 11)
                                                 + 5 * *(unsigned __int8 *)(v9 + 10)
                                                 + 2 * a5
                                                 + 2));
    v10 = *((_DWORD *)&unk_805B75C
          + 1280 * *(unsigned __int8 *)(v9 + 11)
          + 5 * *(unsigned __int8 *)(v9 + 10)
          + 2 * a5
          + 2);
  }
  else if ( a2 == 2 )
  {
    if ( byte_20001F04[0] == 7
      && byte_80559A4[0x2000 * *(unsigned __int8 *)(v9 + 11) + 7 + 32 * *(unsigned __int8 *)(v9 + 10)] )
    {
      byte_20001F04[0] = 6;
    }
    byte_20001F0C = (unsigned __int8)sub_803071C(*(unsigned __int8 **)&byte_80559A4[0x2000
                                                                                  * *(unsigned __int8 *)(v9 + 11)
                                                                                  + 16
                                                                                  + 32 * *(unsigned __int8 *)(v9 + 10)
                                                                                  + 8 * a5]);
    v10 = *(_DWORD *)&byte_80559A4[0x2000 * *(unsigned __int8 *)(v9 + 11)
                                 + 16
                                 + 32 * *(unsigned __int8 *)(v9 + 10)
                                 + 8 * a5];
  }
  else
  {
    if ( byte_20001F04[0] == 7
      && *((_BYTE *)&unk_8065844 + 3072 * *(unsigned __int8 *)(v9 + 11) + 12 * *(unsigned __int8 *)(v9 + 10) + 1) )
    {
      byte_20001F04[0] = 6;
    }
    byte_20001F0C = (unsigned __int8)sub_803071C(*((unsigned __int8 **)&unk_8065844
                                                 + 768 * *(unsigned __int8 *)(v9 + 11)
                                                 + 3 * *(unsigned __int8 *)(v9 + 10)
                                                 + a5
                                                 + 1));
    v10 = *((_DWORD *)&unk_8065844 + 768 * *(unsigned __int8 *)(v9 + 11) + 3 * *(unsigned __int8 *)(v9 + 10) + a5 + 1);
  }
  dword_20001F08 = v10;
  sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
  return *(_QWORD *)v12;
}


// Function: sub_8041890 @ 0x08041890
void __fastcall sub_8041890(int a1, _BYTE *a2, int a3)
{
  char *v4; // r10
  int v5; // r3
  char v6; // r0

  byte_20001F78 = *a2 + 5;
  byte_20001F79 = a2[1] + 9;
  byte_20001F7A = 18;
  byte_20001F04[0] = 7;
  byte_20001F0D = 0;
  byte_20001F0C = 3;
  v4 = (char *)&dword_20001044 + 78 * a3;
  dword_20001F08 = (int)(v4 + 274);
  sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
  if ( v4[293] )
  {
    byte_20001F78 = *a2 - 116;
    byte_20001F79 = a2[1] + 10;
    byte_20001F7A = 0;
    byte_20001F7B = 0;
    dword_20001F7C = (int)&unk_804CD24;
    sub_803A74A((unsigned __int8 *)&byte_20001F78, &dword_20001F7C, 0, v5);
    v6 = 108;
  }
  else
  {
    v6 = -124;
  }
  byte_20001F7A = v6;
  sub_80404A6(0, byte_20001F04, 0);
  byte_20001F78 = *a2 + 25;
  byte_20001F79 = a2[1] + 9;
  byte_20001F0D = 0;
  byte_20001F0C = 16;
  JUMPOUT(0x8041E66);
}


// Function: sub_804192E @ 0x0804192E
void __fastcall sub_804192E(int a1, _BYTE *a2, int a3, _BYTE *a4, char *a5)
{
  unsigned __int8 *v8; // r8
  char v9; // r0
  int v10; // r0
  int v11; // r11
  int v12; // r1
  char v13; // r0
  int v14; // r0

  v8 = (unsigned __int8 *)&dword_20001044 + 78 * a3;
  if ( v8[319] )
  {
    byte_20001F78 = *a2 - 116;
    byte_20001F79 = a2[1] + 4;
    byte_20001F7A = 0;
    byte_20001F7B = 0;
    dword_20001F7C = (int)&unk_804CD24;
    sub_803A74A((unsigned __int8 *)&byte_20001F78, &dword_20001F7C, 0, (int)a4);
    v9 = -124;
  }
  else
  {
    v9 = -100;
  }
  byte_20001F7A = v9;
  byte_20001F78 = *a2 + 5;
  byte_20001F79 = a2[1] + 2;
  byte_20001F0D = 0;
  v10 = v8[274];
  if ( v10 == 1 )
  {
    byte_20001F04[0] = 3;
    v11 = (int)(v8 + 292);
    v12 = 8;
  }
  else if ( v10 == 2 )
  {
    byte_20001F04[0] = 3;
    v11 = (int)(v8 + 308);
    v12 = 11;
  }
  else
  {
    sub_80404A6(0, byte_20001F04, 0);
    v11 = (int)(v8 + 276);
    v12 = 16;
  }
  sub_802FD28(v11, v12);
  byte_20001F0C = v13;
  dword_20001F08 = v11;
  sub_803E4F4(0, a3, (unsigned __int8 *)byte_20001F04, byte_20001F7A, a4, a5);
  sub_803A65E((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0, (unsigned __int8)*a4, *a5);
  byte_20001F78 = *a2 + 17;
  byte_20001F79 = a2[1] + 15;
  byte_20001F7A = 48;
  byte_20001F04[0] = 7;
  byte_20001F0D = 0;
  byte_20001F0C = 8;
  dword_20001F08 = (int)(v8 + 300);
  sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
  v14 = v8[274];
  if ( v8[275] )
  {
    if ( v14 != 2 )
    {
      byte_20001F78 = *a2 + 81;
      byte_20001F79 = a2[1] + 17;
      byte_20001F7A = 62;
      byte_20001F04[0] = 2;
      byte_20001F0D = 0;
      byte_20001F0C = 11;
LABEL_15:
      JUMPOUT(0x80438E8);
    }
  }
  else if ( v14 != 1 )
  {
    byte_20001F78 = *a2 + 81;
    byte_20001F79 = a2[1] + 18;
    byte_20001F7A = 48;
    byte_20001F04[0] = 1;
    byte_20001F0D = 0;
    byte_20001F0C = 8;
    goto LABEL_15;
  }
  JUMPOUT(0x80421CE);
}


// Function: sub_8041A7A @ 0x08041A7A
void __fastcall sub_8041A7A(int a1, _BYTE *a2, int a3, _BYTE *a4, char *a5)
{
  char *v8; // r10
  int v9; // r11
  int v10; // r1
  char v11; // r0
  unsigned __int8 v12; // r2
  int v13; // r3
  int v14; // r1

  byte_20001F78 = *a2 + 5;
  byte_20001F79 = a2[1] + 2;
  byte_20001F7A = -104;
  byte_20001F0D = 0;
  v8 = (char *)&dword_20001044 + 78 * a3;
  if ( v8[274] == 1 )
  {
    byte_20001F04[0] = 3;
    v9 = (int)(v8 + 293);
    v10 = 13;
  }
  else
  {
    sub_80404A6(0, byte_20001F04, 0);
    v9 = (int)(v8 + 275);
    v10 = 18;
  }
  sub_802FD28(v9, v10);
  byte_20001F0C = v11;
  dword_20001F08 = v9;
  sub_803E4F4(0, a3, (unsigned __int8 *)byte_20001F04, byte_20001F7A, a4, a5);
  sub_803A65E((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0, (unsigned __int8)*a4, *a5);
  if ( v8[274] != 1 )
  {
    byte_20001F78 = *a2 + 11;
    byte_20001F79 = a2[1] + 18;
    byte_20001F7A = 48;
    byte_20001F04[0] = 1;
    byte_20001F0D = 0;
    byte_20001F0C = 13;
    dword_20001F08 = (int)(v8 + 293);
    sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
  }
  if ( v8[306] )
  {
    v12 = 0;
    v13 = 0;
    v14 = (unsigned __int8)v8[307];
    if ( v14 == 1 )
    {
      v12 = v8[308] + 1;
    }
    else if ( v14 == 2 )
    {
      v12 = v8[308] + 1;
      v13 = 1;
    }
    byte_20001F78 = *a2 + 113;
    byte_20001F79 = a2[1] + 15;
    sub_802E524((unsigned __int8)byte_20001F78, (unsigned __int8)byte_20001F79, v12, 2, 1, v13);
    byte_20001F78 = *a2 + 0x80;
    byte_20001F79 = a2[1] + 17;
    byte_20001F7A = 31;
    byte_20001F04[0] = 2;
    byte_20001F0D = 2;
    byte_20001F0C = 5;
    JUMPOUT(0x80438E8);
  }
  JUMPOUT(0x80421CE);
}


// Function: sub_8041B98 @ 0x08041B98
void __fastcall sub_8041B98(int a1, _BYTE *a2, int a3, _BYTE *a4, char *a5)
{
  char *v8; // r10
  int v9; // r11
  int v10; // r1
  char v11; // r0

  byte_20001F78 = *a2 + 5;
  byte_20001F79 = a2[1] + 2;
  byte_20001F7A = -104;
  byte_20001F0D = 0;
  v8 = (char *)&dword_20001044 + 78 * a3;
  if ( v8[274] == 1 )
  {
    byte_20001F04[0] = 3;
    v9 = (int)(v8 + 291);
    v10 = 8;
  }
  else
  {
    sub_80404A6(0, byte_20001F04, 0);
    v9 = (int)(v8 + 275);
    v10 = 16;
  }
  sub_802FD28(v9, v10);
  byte_20001F0C = v11;
  dword_20001F08 = v9;
  sub_803E4F4(0, a3, (unsigned __int8 *)byte_20001F04, byte_20001F7A, a4, a5);
  sub_803A65E((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0, (unsigned __int8)*a4, *a5);
  if ( v8[274] != 1 )
  {
    byte_20001F78 = *a2 + 81;
    byte_20001F79 = a2[1] + 18;
    byte_20001F7A = 48;
    byte_20001F04[0] = 1;
    byte_20001F0D = 0;
    byte_20001F0C = 8;
    JUMPOUT(0x80438E8);
  }
  JUMPOUT(0x80421CE);
}


// Function: sub_8041C5C @ 0x08041C5C
void __fastcall sub_8041C5C(int a1, int a2, _BYTE *a3, int a4, int a5, _BYTE *a6, char *a7)
{
  int v10; // r6
  int v11; // r0
  bool v12; // [sp+8h] [bp-30h] BYREF
  int v13; // [sp+10h] [bp-28h]

  v13 = a4;
  sub_80404A6(byte_20001F04, 0, &v12);
  byte_20001F78 = *a3 + 5;
  byte_20001F79 = a3[1] + 2;
  byte_20001F7A = -100;
  byte_20001F0D = 0;
  v10 = a1 + 25 * (unsigned __int8)v13;
  if ( a2 == 1 )
  {
    if ( byte_20001F04[0] == 7
      && *((_BYTE *)&unk_805B75C + 5120 * *(unsigned __int8 *)(v10 + 11) + 20 * *(unsigned __int8 *)(v10 + 10) + 2) )
    {
      byte_20001F04[0] = 6;
    }
    byte_20001F0C = (unsigned __int8)sub_803071C(*((unsigned __int8 **)&unk_805B75C
                                                 + 1280 * *(unsigned __int8 *)(v10 + 11)
                                                 + 5 * *(unsigned __int8 *)(v10 + 10)
                                                 + 2 * a5
                                                 + 2));
    v11 = *((_DWORD *)&unk_805B75C
          + 1280 * *(unsigned __int8 *)(v10 + 11)
          + 5 * *(unsigned __int8 *)(v10 + 10)
          + 2 * a5
          + 2);
  }
  else if ( a2 == 2 )
  {
    if ( byte_20001F04[0] == 7
      && byte_80559A4[0x2000 * *(unsigned __int8 *)(v10 + 11) + 7 + 32 * *(unsigned __int8 *)(v10 + 10)] )
    {
      byte_20001F04[0] = 6;
    }
    byte_20001F0C = (unsigned __int8)sub_803071C(*(unsigned __int8 **)&byte_80559A4[0x2000
                                                                                  * *(unsigned __int8 *)(v10 + 11)
                                                                                  + 16
                                                                                  + 32 * *(unsigned __int8 *)(v10 + 10)
                                                                                  + 8 * a5]);
    v11 = *(_DWORD *)&byte_80559A4[0x2000 * *(unsigned __int8 *)(v10 + 11)
                                 + 16
                                 + 32 * *(unsigned __int8 *)(v10 + 10)
                                 + 8 * a5];
  }
  else
  {
    if ( byte_20001F04[0] == 7
      && *((_BYTE *)&unk_8065844 + 3072 * *(unsigned __int8 *)(v10 + 11) + 12 * *(unsigned __int8 *)(v10 + 10) + 1) )
    {
      byte_20001F04[0] = 6;
    }
    byte_20001F0C = (unsigned __int8)sub_803071C(*((unsigned __int8 **)&unk_8065844
                                                 + 768 * *(unsigned __int8 *)(v10 + 11)
                                                 + 3 * *(unsigned __int8 *)(v10 + 10)
                                                 + a5
                                                 + 1));
    v11 = *((_DWORD *)&unk_8065844 + 768 * *(unsigned __int8 *)(v10 + 11) + 3 * *(unsigned __int8 *)(v10 + 10) + a5 + 1);
  }
  dword_20001F08 = v11;
  sub_803E4F4(0, (unsigned __int8)v13, (unsigned __int8 *)byte_20001F04, byte_20001F7A, a6, a7);
  sub_803A65E((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0, (unsigned __int8)*a6, *a7);
  byte_20001F78 = *a3 + 5;
  byte_20001F79 = a3[1] + 15;
  byte_20001F7A = -100;
  byte_20001F04[0] = 3;
  byte_20001F0D = 2;
  JUMPOUT(0x8042022);
}


// Function: sub_8041DFC @ 0x08041DFC
__int64 __fastcall sub_8041DFC(int a1, _BYTE *a2, int a3, _BYTE *a4, char *a5)
{
  char *v8; // r10
  __int64 v10; // [sp+0h] [bp-28h]

  byte_20001F78 = *a2 + 7;
  byte_20001F79 = a2[1] + 9;
  byte_20001F7A = 12;
  byte_20001F04[0] = 7;
  byte_20001F0D = 0;
  byte_20001F0C = 2;
  v8 = (char *)&dword_20001044 + 78 * a3;
  dword_20001F08 = (int)(v8 + 274);
  sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
  byte_20001F78 = *a2 + 21;
  byte_20001F79 = a2[1] + 9;
  byte_20001F7A = -118;
  byte_20001F04[0] = 3;
  byte_20001F0D = 0;
  byte_20001F0C = 13;
  dword_20001F08 = (int)(v8 + 276);
  sub_803E4F4(0, a3, (unsigned __int8 *)byte_20001F04, 0x8Au, a4, a5);
  sub_803A65E((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0, (unsigned __int8)*a4, *a5);
  return v10;
}


// Function: sub_8041E90 @ 0x08041E90
void __fastcall sub_8041E90(int a1, int a2, _BYTE *a3, int a4, int a5, _BYTE *a6, char *a7)
{
  int v10; // r6
  int v11; // r0
  char v12; // r0
  bool v13; // [sp+8h] [bp-30h] BYREF
  int v14; // [sp+10h] [bp-28h]

  v14 = a4;
  sub_80404A6(byte_20001F04, 0, &v13);
  byte_20001F78 = *a3 + 5;
  byte_20001F79 = a3[1] + 2;
  byte_20001F7A = -100;
  byte_20001F0D = 0;
  v10 = a1 + 25 * (unsigned __int8)v14;
  if ( a2 == 1 )
  {
    if ( byte_20001F04[0] == 7
      && *((_BYTE *)&unk_805B75C + 5120 * *(unsigned __int8 *)(v10 + 11) + 20 * *(unsigned __int8 *)(v10 + 10) + 2) )
    {
      byte_20001F04[0] = 6;
    }
    byte_20001F0C = (unsigned __int8)sub_803071C(*((unsigned __int8 **)&unk_805B75C
                                                 + 1280 * *(unsigned __int8 *)(v10 + 11)
                                                 + 5 * *(unsigned __int8 *)(v10 + 10)
                                                 + 2 * a5
                                                 + 2));
    v11 = *((_DWORD *)&unk_805B75C
          + 1280 * *(unsigned __int8 *)(v10 + 11)
          + 5 * *(unsigned __int8 *)(v10 + 10)
          + 2 * a5
          + 2);
  }
  else if ( a2 == 2 )
  {
    if ( byte_20001F04[0] == 7
      && byte_80559A4[0x2000 * *(unsigned __int8 *)(v10 + 11) + 7 + 32 * *(unsigned __int8 *)(v10 + 10)] )
    {
      byte_20001F04[0] = 6;
    }
    byte_20001F0C = (unsigned __int8)sub_803071C(*(unsigned __int8 **)&byte_80559A4[0x2000
                                                                                  * *(unsigned __int8 *)(v10 + 11)
                                                                                  + 16
                                                                                  + 32 * *(unsigned __int8 *)(v10 + 10)
                                                                                  + 8 * a5]);
    v11 = *(_DWORD *)&byte_80559A4[0x2000 * *(unsigned __int8 *)(v10 + 11)
                                 + 16
                                 + 32 * *(unsigned __int8 *)(v10 + 10)
                                 + 8 * a5];
  }
  else
  {
    if ( byte_20001F04[0] == 7
      && *((_BYTE *)&unk_8065844 + 3072 * *(unsigned __int8 *)(v10 + 11) + 12 * *(unsigned __int8 *)(v10 + 10) + 1) )
    {
      byte_20001F04[0] = 6;
    }
    byte_20001F0C = (unsigned __int8)sub_803071C(*((unsigned __int8 **)&unk_8065844
                                                 + 768 * *(unsigned __int8 *)(v10 + 11)
                                                 + 3 * *(unsigned __int8 *)(v10 + 10)
                                                 + a5
                                                 + 1));
    v11 = *((_DWORD *)&unk_8065844 + 768 * *(unsigned __int8 *)(v10 + 11) + 3 * *(unsigned __int8 *)(v10 + 10) + a5 + 1);
  }
  dword_20001F08 = v11;
  sub_803E4F4(0, (unsigned __int8)v14, (unsigned __int8 *)byte_20001F04, byte_20001F7A, a6, a7);
  sub_803A65E((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0, (unsigned __int8)*a6, *a7);
  sub_80404A6(0, byte_20001F04, 0);
  byte_20001F78 = *a3 + 5;
  byte_20001F79 = a3[1] + 15;
  byte_20001F7A = -100;
  byte_20001F0D = 2;
  sub_802FD28(v10 + 12, 20);
  byte_20001F0C = v12;
  dword_20001F08 = v10 + 12;
  sub_803E4F4(4, (unsigned __int8)v14, (unsigned __int8 *)byte_20001F04, byte_20001F7A, a6, a7);
  sub_803A65E((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0, (unsigned __int8)*a6, *a7);
}


// Function: sub_804205E @ 0x0804205E
int __fastcall sub_804205E(int a1, _BYTE *a2, int a3)
{
  char *v4; // r7

  byte_20001F78 = *a2 + 5;
  byte_20001F79 = a2[1] + 2;
  byte_20001F7A = 12;
  byte_20001F04[0] = 7;
  byte_20001F0D = 0;
  byte_20001F0C = 2;
  v4 = (char *)&dword_20001044 + 78 * a3;
  dword_20001F08 = (int)(v4 + 274);
  sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
  sub_80404A6(0, byte_20001F04, 0);
  byte_20001F78 = *a2 + 19;
  byte_20001F79 = a2[1] + 2;
  byte_20001F7A = -113;
  byte_20001F7B = 12;
  byte_20001F0D = 0;
  byte_20001F0C = 20;
  dword_20001F08 = (int)(v4 + 276);
  return sub_803A76A(&byte_20001F78, (unsigned __int8 *)byte_20001F04, 2, 1);
}


// Function: sub_80420DE @ 0x080420DE
void __fastcall sub_80420DE(int a1, _BYTE *a2, int a3, _BYTE *a4, char *a5)
{
  unsigned __int8 *v8; // r10
  char v9; // r0

  byte_20001F78 = *a2 + 5;
  byte_20001F79 = a2[1] + 2;
  byte_20001F7A = 18;
  byte_20001F04[0] = 7;
  byte_20001F0D = 0;
  byte_20001F0C = 3;
  v8 = (unsigned __int8 *)&dword_20001044 + 78 * a3;
  dword_20001F08 = (int)(v8 + 274);
  sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
  if ( sub_8040ECC("-------- ", v8 + 295, 9) )
    v9 = 3;
  else
    v9 = 7;
  byte_20001F04[0] = v9;
  byte_20001F78 = *a2 + 25;
  byte_20001F79 = a2[1] + 2;
  byte_20001F7A = -118;
  byte_20001F0D = 0;
  byte_20001F0C = 9;
  dword_20001F08 = (int)(v8 + 295);
  sub_803E4F4(0, a3, (unsigned __int8 *)byte_20001F04, 0x8Au, a4, a5);
  sub_803A65E((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0, (unsigned __int8)*a4, *a5);
  sub_80404A6(0, byte_20001F04, 0);
  byte_20001F78 = *a2 + 25;
  byte_20001F79 = a2[1] + 15;
  byte_20001F7A = -118;
  byte_20001F0D = 0;
  byte_20001F0C = 18;
  dword_20001F08 = (int)(v8 + 277);
  sub_803E4F4(4, a3, (unsigned __int8 *)byte_20001F04, 0x8Au, a4, a5);
  sub_803A65E((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0, (unsigned __int8)*a4, *a5);
}


// Function: sub_80421E0 @ 0x080421E0
unsigned int __fastcall sub_80421E0(int a1, _BYTE *a2, int a3)
{
  char *v4; // r7
  _BYTE *v5; // r1
  char *v6; // r2
  int v7; // r3
  _BYTE *v8; // r1
  int v9; // r2

  byte_20001F78 = *a2 + 5;
  byte_20001F79 = a2[1] + 2;
  byte_20001F7A = 18;
  byte_20001F04[0] = 7;
  byte_20001F0D = 0;
  byte_20001F0C = 3;
  v4 = (char *)&dword_20001044 + 78 * a3;
  dword_20001F08 = (int)(v4 + 274);
  sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
  byte_20001F78 = *a2 + 25;
  byte_20001F7A = -118;
  byte_20001F04[0] = 3;
  byte_20001F0D = 0;
  v5 = &unk_20001F4C;
  v6 = v4;
  v7 = 8;
  do
  {
    *v5++ = v6[277];
    ++v6;
    --v7;
  }
  while ( v7 );
  byte_20001F79 = a2[1] + 2;
  byte_20001F0C = 8;
  dword_20001F08 = (int)&unk_20001F4C;
  sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
  v8 = &unk_20001F54;
  v9 = 5;
  do
  {
    *v8++ = v4[285];
    ++v4;
    --v9;
  }
  while ( v9 );
  byte_20001F79 = a2[1] + 15;
  byte_20001F0C = 5;
  dword_20001F08 = (int)&unk_20001F54;
  return sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
}


// Function: sub_804229C @ 0x0804229C
void __fastcall sub_804229C(int a1, int a2, _BYTE *a3, int a4, int a5, _BYTE *a6, char *a7)
{
  int v10; // r6
  int v11; // r0
  bool v12; // [sp+8h] [bp-30h] BYREF
  int v13; // [sp+10h] [bp-28h]

  v13 = a4;
  sub_80404A6(byte_20001F04, 0, &v12);
  byte_20001F78 = *a3 + 5;
  byte_20001F79 = a3[1] + 2;
  byte_20001F7A = -100;
  byte_20001F0D = 0;
  v10 = a1 + 25 * (unsigned __int8)v13;
  if ( a2 == 1 )
  {
    if ( byte_20001F04[0] == 7
      && *((_BYTE *)&unk_805B75C + 5120 * *(unsigned __int8 *)(v10 + 11) + 20 * *(unsigned __int8 *)(v10 + 10) + 2) )
    {
      byte_20001F04[0] = 6;
    }
    byte_20001F0C = (unsigned __int8)sub_803071C(*((unsigned __int8 **)&unk_805B75C
                                                 + 1280 * *(unsigned __int8 *)(v10 + 11)
                                                 + 5 * *(unsigned __int8 *)(v10 + 10)
                                                 + 2 * a5
                                                 + 2));
    v11 = *((_DWORD *)&unk_805B75C
          + 1280 * *(unsigned __int8 *)(v10 + 11)
          + 5 * *(unsigned __int8 *)(v10 + 10)
          + 2 * a5
          + 2);
  }
  else if ( a2 == 2 )
  {
    if ( byte_20001F04[0] == 7
      && byte_80559A4[0x2000 * *(unsigned __int8 *)(v10 + 11) + 7 + 32 * *(unsigned __int8 *)(v10 + 10)] )
    {
      byte_20001F04[0] = 6;
    }
    byte_20001F0C = (unsigned __int8)sub_803071C(*(unsigned __int8 **)&byte_80559A4[0x2000
                                                                                  * *(unsigned __int8 *)(v10 + 11)
                                                                                  + 16
                                                                                  + 32 * *(unsigned __int8 *)(v10 + 10)
                                                                                  + 8 * a5]);
    v11 = *(_DWORD *)&byte_80559A4[0x2000 * *(unsigned __int8 *)(v10 + 11)
                                 + 16
                                 + 32 * *(unsigned __int8 *)(v10 + 10)
                                 + 8 * a5];
  }
  else
  {
    if ( byte_20001F04[0] == 7
      && *((_BYTE *)&unk_8065844 + 3072 * *(unsigned __int8 *)(v10 + 11) + 12 * *(unsigned __int8 *)(v10 + 10) + 1) )
    {
      byte_20001F04[0] = 6;
    }
    byte_20001F0C = (unsigned __int8)sub_803071C(*((unsigned __int8 **)&unk_8065844
                                                 + 768 * *(unsigned __int8 *)(v10 + 11)
                                                 + 3 * *(unsigned __int8 *)(v10 + 10)
                                                 + a5
                                                 + 1));
    v11 = *((_DWORD *)&unk_8065844 + 768 * *(unsigned __int8 *)(v10 + 11) + 3 * *(unsigned __int8 *)(v10 + 10) + a5 + 1);
  }
  dword_20001F08 = v11;
  sub_803E4F4(0, (unsigned __int8)v13, (unsigned __int8 *)byte_20001F04, byte_20001F7A, a6, a7);
  sub_803A65E((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0, (unsigned __int8)*a6, *a7);
  sub_80404A6(0, byte_20001F04, 0);
  byte_20001F78 = *a3 + 17;
  byte_20001F79 = a3[1] + 15;
  byte_20001F7A = -112;
  byte_20001F0D = 0;
  JUMPOUT(0x804202A);
}


// Function: sub_8042430 @ 0x08042430
void __fastcall sub_8042430(int a1, int a2, _BYTE *a3, int a4, int a5, _BYTE *a6, char *a7)
{
  int v10; // r6
  int v11; // r0
  bool v12; // [sp+8h] [bp-30h] BYREF
  int v13; // [sp+10h] [bp-28h]

  v13 = a4;
  sub_80404A6(byte_20001F04, 0, &v12);
  byte_20001F78 = *a3 + 5;
  byte_20001F79 = a3[1] + 2;
  byte_20001F7A = -100;
  byte_20001F0D = 0;
  v10 = a1 + 25 * (unsigned __int8)v13;
  if ( a2 == 1 )
  {
    if ( byte_20001F04[0] == 7
      && *((_BYTE *)&unk_805B75C + 5120 * *(unsigned __int8 *)(v10 + 11) + 20 * *(unsigned __int8 *)(v10 + 10) + 2) )
    {
      byte_20001F04[0] = 6;
    }
    byte_20001F0C = (unsigned __int8)sub_803071C(*((unsigned __int8 **)&unk_805B75C
                                                 + 1280 * *(unsigned __int8 *)(v10 + 11)
                                                 + 5 * *(unsigned __int8 *)(v10 + 10)
                                                 + 2 * a5
                                                 + 2));
    v11 = *((_DWORD *)&unk_805B75C
          + 1280 * *(unsigned __int8 *)(v10 + 11)
          + 5 * *(unsigned __int8 *)(v10 + 10)
          + 2 * a5
          + 2);
  }
  else if ( a2 == 2 )
  {
    if ( byte_20001F04[0] == 7
      && byte_80559A4[0x2000 * *(unsigned __int8 *)(v10 + 11) + 7 + 32 * *(unsigned __int8 *)(v10 + 10)] )
    {
      byte_20001F04[0] = 6;
    }
    byte_20001F0C = (unsigned __int8)sub_803071C(*(unsigned __int8 **)&byte_80559A4[0x2000
                                                                                  * *(unsigned __int8 *)(v10 + 11)
                                                                                  + 16
                                                                                  + 32 * *(unsigned __int8 *)(v10 + 10)
                                                                                  + 8 * a5]);
    v11 = *(_DWORD *)&byte_80559A4[0x2000 * *(unsigned __int8 *)(v10 + 11)
                                 + 16
                                 + 32 * *(unsigned __int8 *)(v10 + 10)
                                 + 8 * a5];
  }
  else
  {
    if ( byte_20001F04[0] == 7
      && *((_BYTE *)&unk_8065844 + 3072 * *(unsigned __int8 *)(v10 + 11) + 12 * *(unsigned __int8 *)(v10 + 10) + 1) )
    {
      byte_20001F04[0] = 6;
    }
    byte_20001F0C = (unsigned __int8)sub_803071C(*((unsigned __int8 **)&unk_8065844
                                                 + 768 * *(unsigned __int8 *)(v10 + 11)
                                                 + 3 * *(unsigned __int8 *)(v10 + 10)
                                                 + a5
                                                 + 1));
    v11 = *((_DWORD *)&unk_8065844 + 768 * *(unsigned __int8 *)(v10 + 11) + 3 * *(unsigned __int8 *)(v10 + 10) + a5 + 1);
  }
  dword_20001F08 = v11;
  sub_803E4F4(0, (unsigned __int8)v13, (unsigned __int8 *)byte_20001F04, byte_20001F7A, a6, a7);
  sub_803A65E((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0, (unsigned __int8)*a6, *a7);
  byte_20001F04[0] = 3;
  byte_20001F78 = *a3 + 17;
  byte_20001F79 = a3[1] + 15;
  byte_20001F7A = -112;
  byte_20001F0D = 0;
  JUMPOUT(0x804202A);
}


// Function: sub_80425C8 @ 0x080425C8
void __fastcall sub_80425C8(int a1, int a2, _BYTE *a3, int a4, int a5, _BYTE *a6, char *a7)
{
  int v10; // r8
  int v11; // r4
  int v12; // r0
  char *v13; // r9
  bool v14; // [sp+8h] [bp-30h] BYREF
  int v15; // [sp+10h] [bp-28h]

  v15 = a4;
  sub_80404A6(byte_20001F04, 0, &v14);
  byte_20001F78 = *a3 + 5;
  byte_20001F79 = a3[1] + 2;
  byte_20001F7A = -100;
  byte_20001F0D = 0;
  v10 = (unsigned __int8)v15;
  v11 = a1 + 25 * (unsigned __int8)v15;
  if ( a2 == 1 )
  {
    if ( byte_20001F04[0] == 7
      && *((_BYTE *)&unk_805B75C + 5120 * *(unsigned __int8 *)(v11 + 11) + 20 * *(unsigned __int8 *)(v11 + 10) + 2) )
    {
      byte_20001F04[0] = 6;
    }
    byte_20001F0C = (unsigned __int8)sub_803071C(*((unsigned __int8 **)&unk_805B75C
                                                 + 1280 * *(unsigned __int8 *)(v11 + 11)
                                                 + 5 * *(unsigned __int8 *)(v11 + 10)
                                                 + 2 * a5
                                                 + 2));
    v12 = *((_DWORD *)&unk_805B75C
          + 1280 * *(unsigned __int8 *)(v11 + 11)
          + 5 * *(unsigned __int8 *)(v11 + 10)
          + 2 * a5
          + 2);
  }
  else if ( a2 == 2 )
  {
    if ( byte_20001F04[0] == 7
      && byte_80559A4[0x2000 * *(unsigned __int8 *)(v11 + 11) + 7 + 32 * *(unsigned __int8 *)(v11 + 10)] )
    {
      byte_20001F04[0] = 6;
    }
    byte_20001F0C = (unsigned __int8)sub_803071C(*(unsigned __int8 **)&byte_80559A4[0x2000
                                                                                  * *(unsigned __int8 *)(v11 + 11)
                                                                                  + 16
                                                                                  + 32 * *(unsigned __int8 *)(v11 + 10)
                                                                                  + 8 * a5]);
    v12 = *(_DWORD *)&byte_80559A4[0x2000 * *(unsigned __int8 *)(v11 + 11)
                                 + 16
                                 + 32 * *(unsigned __int8 *)(v11 + 10)
                                 + 8 * a5];
  }
  else
  {
    if ( byte_20001F04[0] == 7
      && *((_BYTE *)&unk_8065844 + 3072 * *(unsigned __int8 *)(v11 + 11) + 12 * *(unsigned __int8 *)(v11 + 10) + 1) )
    {
      byte_20001F04[0] = 6;
    }
    byte_20001F0C = (unsigned __int8)sub_803071C(*((unsigned __int8 **)&unk_8065844
                                                 + 768 * *(unsigned __int8 *)(v11 + 11)
                                                 + 3 * *(unsigned __int8 *)(v11 + 10)
                                                 + a5
                                                 + 1));
    v12 = *((_DWORD *)&unk_8065844 + 768 * *(unsigned __int8 *)(v11 + 11) + 3 * *(unsigned __int8 *)(v11 + 10) + a5 + 1);
  }
  dword_20001F08 = v12;
  sub_803E4F4(0, (unsigned __int8)v15, (unsigned __int8 *)byte_20001F04, byte_20001F7A, a6, a7);
  sub_803A65E((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0, (unsigned __int8)*a6, *a7);
  byte_20001F78 = *a3 + 17;
  byte_20001F79 = a3[1] + 15;
  byte_20001F7A = 18;
  byte_20001F04[0] = 7;
  byte_20001F0D = 0;
  byte_20001F0C = 3;
  v13 = (char *)&dword_20001044 + 78 * v10;
  dword_20001F08 = (int)(v13 + 274);
  sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
  sub_80404A6(0, byte_20001F04, 0);
  byte_20001F78 = *a3 + 35;
  byte_20001F79 = a3[1] + 15;
  byte_20001F7A = 126;
  byte_20001F0D = 0;
  byte_20001F0C = 16;
  dword_20001F08 = (int)(v13 + 277);
  sub_803E4F4(4, (unsigned __int8)v15, (unsigned __int8 *)byte_20001F04, 0x7Eu, a6, a7);
  JUMPOUT(0x8042054);
}


// Function: sub_80427B6 @ 0x080427B6
void __fastcall sub_80427B6(int a1, int a2, _BYTE *a3, int a4, int a5, _BYTE *a6, char *a7)
{
  int v10; // r6
  int v11; // r0
  bool v12; // [sp+8h] [bp-30h] BYREF
  int v13; // [sp+10h] [bp-28h]

  v13 = a4;
  sub_80404A6(byte_20001F04, 0, &v12);
  byte_20001F78 = *a3 + 5;
  byte_20001F79 = a3[1] + 2;
  byte_20001F7A = -100;
  byte_20001F0D = 0;
  v10 = a1 + 25 * (unsigned __int8)v13;
  if ( a2 == 1 )
  {
    if ( byte_20001F04[0] == 7
      && *((_BYTE *)&unk_805B75C + 5120 * *(unsigned __int8 *)(v10 + 11) + 20 * *(unsigned __int8 *)(v10 + 10) + 2) )
    {
      byte_20001F04[0] = 6;
    }
    byte_20001F0C = (unsigned __int8)sub_803071C(*((unsigned __int8 **)&unk_805B75C
                                                 + 1280 * *(unsigned __int8 *)(v10 + 11)
                                                 + 5 * *(unsigned __int8 *)(v10 + 10)
                                                 + 2 * a5
                                                 + 2));
    v11 = *((_DWORD *)&unk_805B75C
          + 1280 * *(unsigned __int8 *)(v10 + 11)
          + 5 * *(unsigned __int8 *)(v10 + 10)
          + 2 * a5
          + 2);
  }
  else if ( a2 == 2 )
  {
    if ( byte_20001F04[0] == 7
      && byte_80559A4[0x2000 * *(unsigned __int8 *)(v10 + 11) + 7 + 32 * *(unsigned __int8 *)(v10 + 10)] )
    {
      byte_20001F04[0] = 6;
    }
    byte_20001F0C = (unsigned __int8)sub_803071C(*(unsigned __int8 **)&byte_80559A4[0x2000
                                                                                  * *(unsigned __int8 *)(v10 + 11)
                                                                                  + 16
                                                                                  + 32 * *(unsigned __int8 *)(v10 + 10)
                                                                                  + 8 * a5]);
    v11 = *(_DWORD *)&byte_80559A4[0x2000 * *(unsigned __int8 *)(v10 + 11)
                                 + 16
                                 + 32 * *(unsigned __int8 *)(v10 + 10)
                                 + 8 * a5];
  }
  else
  {
    if ( byte_20001F04[0] == 7
      && *((_BYTE *)&unk_8065844 + 3072 * *(unsigned __int8 *)(v10 + 11) + 12 * *(unsigned __int8 *)(v10 + 10) + 1) )
    {
      byte_20001F04[0] = 6;
    }
    byte_20001F0C = (unsigned __int8)sub_803071C(*((unsigned __int8 **)&unk_8065844
                                                 + 768 * *(unsigned __int8 *)(v10 + 11)
                                                 + 3 * *(unsigned __int8 *)(v10 + 10)
                                                 + a5
                                                 + 1));
    v11 = *((_DWORD *)&unk_8065844 + 768 * *(unsigned __int8 *)(v10 + 11) + 3 * *(unsigned __int8 *)(v10 + 10) + a5 + 1);
  }
  dword_20001F08 = v11;
  sub_803E4F4(0, (unsigned __int8)v13, (unsigned __int8 *)byte_20001F04, byte_20001F7A, a6, a7);
  sub_803A65E((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0, (unsigned __int8)*a6, *a7);
  byte_20001F78 = *a3 + 17;
  byte_20001F79 = a3[1] + 15;
  byte_20001F7A = 88;
  byte_20001F04[0] = 3;
  byte_20001F0D = 2;
  JUMPOUT(0x804202A);
}


// Function: sub_8042950 @ 0x08042950
void __fastcall sub_8042950(int a1, int a2, _BYTE *a3, int a4, int a5, _BYTE *a6, char *a7)
{
  unsigned __int8 *v10; // r6
  int v11; // r0
  _BYTE *v12; // r0
  unsigned __int8 *v13; // r1
  int v14; // r2
  _BYTE *v15; // r0
  int v16; // r1
  bool v17; // [sp+8h] [bp-30h] BYREF
  int v18; // [sp+10h] [bp-28h]

  v18 = a4;
  sub_80404A6(byte_20001F04, 0, &v17);
  byte_20001F78 = *a3 + 5;
  byte_20001F79 = a3[1] + 2;
  byte_20001F7A = -100;
  byte_20001F0D = 0;
  v10 = (unsigned __int8 *)(a1 + 25 * (unsigned __int8)v18);
  if ( a2 == 1 )
  {
    if ( byte_20001F04[0] == 7 && *((_BYTE *)&unk_805B75C + 5120 * v10[11] + 20 * v10[10] + 2) )
      byte_20001F04[0] = 6;
    byte_20001F0C = (unsigned __int8)sub_803071C(*((unsigned __int8 **)&unk_805B75C
                                                 + 1280 * v10[11]
                                                 + 5 * v10[10]
                                                 + 2 * a5
                                                 + 2));
    v11 = *((_DWORD *)&unk_805B75C + 1280 * v10[11] + 5 * v10[10] + 2 * a5 + 2);
  }
  else if ( a2 == 2 )
  {
    if ( byte_20001F04[0] == 7 && byte_80559A4[0x2000 * v10[11] + 7 + 32 * v10[10]] )
      byte_20001F04[0] = 6;
    byte_20001F0C = (unsigned __int8)sub_803071C(*(unsigned __int8 **)&byte_80559A4[0x2000 * v10[11]
                                                                                  + 16
                                                                                  + 32 * v10[10]
                                                                                  + 8 * a5]);
    v11 = *(_DWORD *)&byte_80559A4[0x2000 * v10[11] + 16 + 32 * v10[10] + 8 * a5];
  }
  else
  {
    if ( byte_20001F04[0] == 7 && *((_BYTE *)&unk_8065844 + 3072 * v10[11] + 12 * v10[10] + 1) )
      byte_20001F04[0] = 6;
    byte_20001F0C = (unsigned __int8)sub_803071C(*((unsigned __int8 **)&unk_8065844
                                                 + 768 * v10[11]
                                                 + 3 * v10[10]
                                                 + a5
                                                 + 1));
    v11 = *((_DWORD *)&unk_8065844 + 768 * v10[11] + 3 * v10[10] + a5 + 1);
  }
  dword_20001F08 = v11;
  sub_803E4F4(0, (unsigned __int8)v18, (unsigned __int8 *)byte_20001F04, byte_20001F7A, a6, a7);
  sub_803A65E((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0, (unsigned __int8)*a6, *a7);
  sub_803310C((int)&unk_20001F80, 3);
  v12 = &unk_20001F80;
  v13 = v10;
  v14 = 3;
  do
  {
    *v12++ = v13[12];
    ++v13;
    --v14;
  }
  while ( v14 );
  byte_20001F78 = *a3 + 17;
  byte_20001F79 = a3[1] + 15;
  byte_20001F7A = 24;
  byte_20001F04[0] = 3;
  byte_20001F0D = 2;
  byte_20001F0C = 3;
  dword_20001F08 = (int)&unk_20001F80;
  sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
  sub_803310C((int)&unk_20001F3C, 8);
  v15 = &unk_20001F3C;
  v16 = 8;
  do
  {
    *v15++ = v10[15];
    ++v10;
    --v16;
  }
  while ( v16 );
  byte_20001F78 = *a3 + 41;
  byte_20001F79 = a3[1] + 15;
  byte_20001F7A = 120;
  byte_20001F0D = 0;
  byte_20001F0C = 8;
  dword_20001F08 = (int)&unk_20001F3C;
  sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
  JUMPOUT(0x8042058);
}


// Function: sub_8042B58 @ 0x08042B58
void __fastcall sub_8042B58(int a1, int a2, _BYTE *a3, int a4, int a5, _BYTE *a6, char *a7)
{
  unsigned __int8 *v10; // r6
  int v11; // r0
  _BYTE *v12; // r0
  int v13; // r1
  int v14; // [sp+0h] [bp-38h] BYREF
  bool v15; // [sp+8h] [bp-30h] BYREF
  int v16; // [sp+10h] [bp-28h]

  v16 = a4;
  sub_80404A6(byte_20001F04, 0, &v15);
  byte_20001F78 = *a3 + 5;
  byte_20001F79 = a3[1] + 2;
  byte_20001F7A = -100;
  byte_20001F0D = 0;
  v10 = (unsigned __int8 *)(a1 + 25 * (unsigned __int8)v16);
  if ( a2 == 1 )
  {
    if ( byte_20001F04[0] == 7 && *((_BYTE *)&unk_805B75C + 5120 * v10[11] + 20 * v10[10] + 2) )
      byte_20001F04[0] = 6;
    byte_20001F0C = (unsigned __int8)sub_803071C(*((unsigned __int8 **)&unk_805B75C
                                                 + 1280 * v10[11]
                                                 + 5 * v10[10]
                                                 + 2 * a5
                                                 + 2));
    v11 = *((_DWORD *)&unk_805B75C + 1280 * v10[11] + 5 * v10[10] + 2 * a5 + 2);
  }
  else if ( a2 == 2 )
  {
    if ( byte_20001F04[0] == 7 && byte_80559A4[0x2000 * v10[11] + 7 + 32 * v10[10]] )
      byte_20001F04[0] = 6;
    byte_20001F0C = (unsigned __int8)sub_803071C(*(unsigned __int8 **)&byte_80559A4[0x2000 * v10[11]
                                                                                  + 16
                                                                                  + 32 * v10[10]
                                                                                  + 8 * a5]);
    v11 = *(_DWORD *)&byte_80559A4[0x2000 * v10[11] + 16 + 32 * v10[10] + 8 * a5];
  }
  else
  {
    if ( byte_20001F04[0] == 7 && *((_BYTE *)&unk_8065844 + 3072 * v10[11] + 12 * v10[10] + 1) )
      byte_20001F04[0] = 6;
    byte_20001F0C = (unsigned __int8)sub_803071C(*((unsigned __int8 **)&unk_8065844
                                                 + 768 * v10[11]
                                                 + 3 * v10[10]
                                                 + a5
                                                 + 1));
    v11 = *((_DWORD *)&unk_8065844 + 768 * v10[11] + 3 * v10[10] + a5 + 1);
  }
  dword_20001F08 = v11;
  sub_803E4F4(0, (unsigned __int8)v16, (unsigned __int8 *)byte_20001F04, byte_20001F7A, a6, a7);
  sub_803A65E((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0, (unsigned __int8)*a6, *a7);
  LOBYTE(v14) = v10[12];
  byte_20001F78 = *a3 + 17;
  byte_20001F79 = a3[1] + 15;
  byte_20001F7A = 6;
  byte_20001F04[0] = 7;
  byte_20001F0D = 0;
  byte_20001F0C = 1;
  dword_20001F08 = (int)&v14;
  sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
  sub_803310C((int)&unk_20001F34, 5);
  v12 = &unk_20001F34;
  v13 = 5;
  do
  {
    *v12++ = v10[13];
    ++v10;
    --v13;
  }
  while ( v13 );
  byte_20001F78 = *a3 + 23;
  byte_20001F79 = a3[1] + 15;
  byte_20001F7A = 36;
  byte_20001F04[0] = 3;
  byte_20001F0D = 2;
  byte_20001F0C = 5;
  dword_20001F08 = (int)&unk_20001F34;
  sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
  JUMPOUT(0x8042058);
}


// Function: sub_8042D42 @ 0x08042D42
void __fastcall sub_8042D42(int a1, int a2, _BYTE *a3, int a4, int a5, _BYTE *a6, char *a7)
{
  int v10; // r8
  int v11; // r4
  int v12; // r0
  char *v13; // r10
  __int64 v14; // r2
  int v15; // r0
  char v16; // r8
  char v17; // r11
  char v18; // r0
  char v19; // r0
  bool v20[8]; // [sp+8h] [bp-30h] BYREF
  int v21; // [sp+10h] [bp-28h]

  v21 = a4;
  sub_80404A6(byte_20001F04, 0, v20);
  byte_20001F78 = *a3 + 5;
  byte_20001F79 = a3[1] + 2;
  byte_20001F7A = -100;
  byte_20001F0D = 0;
  v10 = (unsigned __int8)v21;
  v11 = a1 + 25 * (unsigned __int8)v21;
  if ( a2 == 1 )
  {
    if ( byte_20001F04[0] == 7
      && *((_BYTE *)&unk_805B75C + 5120 * *(unsigned __int8 *)(v11 + 11) + 20 * *(unsigned __int8 *)(v11 + 10) + 2) )
    {
      byte_20001F04[0] = 6;
    }
    byte_20001F0C = (unsigned __int8)sub_803071C(*((unsigned __int8 **)&unk_805B75C
                                                 + 1280 * *(unsigned __int8 *)(v11 + 11)
                                                 + 5 * *(unsigned __int8 *)(v11 + 10)
                                                 + 2 * a5
                                                 + 2));
    v12 = *((_DWORD *)&unk_805B75C
          + 1280 * *(unsigned __int8 *)(v11 + 11)
          + 5 * *(unsigned __int8 *)(v11 + 10)
          + 2 * a5
          + 2);
  }
  else if ( a2 == 2 )
  {
    if ( byte_20001F04[0] == 7
      && byte_80559A4[0x2000 * *(unsigned __int8 *)(v11 + 11) + 7 + 32 * *(unsigned __int8 *)(v11 + 10)] )
    {
      byte_20001F04[0] = 6;
    }
    byte_20001F0C = (unsigned __int8)sub_803071C(*(unsigned __int8 **)&byte_80559A4[0x2000
                                                                                  * *(unsigned __int8 *)(v11 + 11)
                                                                                  + 16
                                                                                  + 32 * *(unsigned __int8 *)(v11 + 10)
                                                                                  + 8 * a5]);
    v12 = *(_DWORD *)&byte_80559A4[0x2000 * *(unsigned __int8 *)(v11 + 11)
                                 + 16
                                 + 32 * *(unsigned __int8 *)(v11 + 10)
                                 + 8 * a5];
  }
  else
  {
    if ( byte_20001F04[0] == 7
      && *((_BYTE *)&unk_8065844 + 3072 * *(unsigned __int8 *)(v11 + 11) + 12 * *(unsigned __int8 *)(v11 + 10) + 1) )
    {
      byte_20001F04[0] = 6;
    }
    byte_20001F0C = (unsigned __int8)sub_803071C(*((unsigned __int8 **)&unk_8065844
                                                 + 768 * *(unsigned __int8 *)(v11 + 11)
                                                 + 3 * *(unsigned __int8 *)(v11 + 10)
                                                 + a5
                                                 + 1));
    v12 = *((_DWORD *)&unk_8065844 + 768 * *(unsigned __int8 *)(v11 + 11) + 3 * *(unsigned __int8 *)(v11 + 10) + a5 + 1);
  }
  dword_20001F08 = v12;
  sub_803E4F4(0, (unsigned __int8)v21, (unsigned __int8 *)byte_20001F04, byte_20001F7A, a6, a7);
  sub_803A65E((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0, (unsigned __int8)*a6, *a7);
  sub_8040B4C((int)&unk_20001F44, 5, 0x20u);
  sub_80404A6(&byte_20001FAF, 0, v20);
  v13 = (char *)&dword_20001044 + 78 * v10;
  LODWORD(v14) = &unk_20001F44;
  sub_802E2C4((unsigned __int8)byte_20001FAF, (unsigned __int8)v13[284], v14);
  sub_802FD28((int)&unk_20001F44, 5);
  v16 = sub_802FD88((unsigned __int8)byte_20001FAF, (int)&unk_20001F44, v15, 0, 0);
  v13 += 274;
  v17 = sub_802FD88(3, (int)v13, 10, 0, 0);
  byte_20001F78 = *a3 + 17;
  byte_20001F79 = a3[1] + 15;
  byte_20001F7A = v17;
  byte_20001F04[0] = 3;
  byte_20001F0D = 0;
  sub_802FD28((int)v13, 10);
  byte_20001F0C = v18;
  dword_20001F08 = (int)v13;
  sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
  byte_20001F78 += v17;
  byte_20001F7A = v16;
  byte_20001F04[0] = byte_20001FAF;
  byte_20001F0D = 0;
  sub_802FD28((int)&unk_20001F44, 5);
  byte_20001F0C = v19;
  dword_20001F08 = (int)&unk_20001F44;
  sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
  JUMPOUT(0x8042058);
}


// Function: sub_8042F78 @ 0x08042F78
void __fastcall sub_8042F78(int a1, int a2, _BYTE *a3, int a4, int a5, _BYTE *a6, char *a7)
{
  int v10; // r8
  int v11; // r4
  int v12; // r0
  char v13; // r0
  bool v14; // [sp+8h] [bp-30h] BYREF
  int v15; // [sp+10h] [bp-28h]

  v15 = a4;
  sub_80404A6(byte_20001F04, 0, &v14);
  byte_20001F78 = *a3 + 5;
  byte_20001F79 = a3[1] + 2;
  byte_20001F7A = -100;
  byte_20001F0D = 0;
  v10 = 25 * (unsigned __int8)v15;
  v11 = a1 + v10;
  if ( a2 == 1 )
  {
    if ( byte_20001F04[0] == 7
      && *((_BYTE *)&unk_805B75C + 5120 * *(unsigned __int8 *)(v11 + 11) + 20 * *(unsigned __int8 *)(v11 + 10) + 2) )
    {
      byte_20001F04[0] = 6;
    }
    byte_20001F0C = (unsigned __int8)sub_803071C(*((unsigned __int8 **)&unk_805B75C
                                                 + 1280 * *(unsigned __int8 *)(v11 + 11)
                                                 + 5 * *(unsigned __int8 *)(v11 + 10)
                                                 + 2 * a5
                                                 + 2));
    v12 = *((_DWORD *)&unk_805B75C
          + 1280 * *(unsigned __int8 *)(v11 + 11)
          + 5 * *(unsigned __int8 *)(v11 + 10)
          + 2 * a5
          + 2);
  }
  else if ( a2 == 2 )
  {
    if ( byte_20001F04[0] == 7
      && byte_80559A4[0x2000 * *(unsigned __int8 *)(v11 + 11) + 7 + 32 * *(unsigned __int8 *)(v11 + 10)] )
    {
      byte_20001F04[0] = 6;
    }
    byte_20001F0C = (unsigned __int8)sub_803071C(*(unsigned __int8 **)&byte_80559A4[0x2000
                                                                                  * *(unsigned __int8 *)(v11 + 11)
                                                                                  + 16
                                                                                  + 32 * *(unsigned __int8 *)(v11 + 10)
                                                                                  + 8 * a5]);
    v12 = *(_DWORD *)&byte_80559A4[0x2000 * *(unsigned __int8 *)(v11 + 11)
                                 + 16
                                 + 32 * *(unsigned __int8 *)(v11 + 10)
                                 + 8 * a5];
  }
  else
  {
    if ( byte_20001F04[0] == 7
      && *((_BYTE *)&unk_8065844 + 3072 * *(unsigned __int8 *)(v11 + 11) + 12 * *(unsigned __int8 *)(v11 + 10) + 1) )
    {
      byte_20001F04[0] = 6;
    }
    byte_20001F0C = (unsigned __int8)sub_803071C(*((unsigned __int8 **)&unk_8065844
                                                 + 768 * *(unsigned __int8 *)(v11 + 11)
                                                 + 3 * *(unsigned __int8 *)(v11 + 10)
                                                 + a5
                                                 + 1));
    v12 = *((_DWORD *)&unk_8065844 + 768 * *(unsigned __int8 *)(v11 + 11) + 3 * *(unsigned __int8 *)(v11 + 10) + a5 + 1);
  }
  dword_20001F08 = v12;
  sub_803E4F4(0, (unsigned __int8)v15, (unsigned __int8 *)byte_20001F04, byte_20001F7A, a6, a7);
  sub_803A65E((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0, (unsigned __int8)*a6, *a7);
  byte_20001F78 = *a3 + 17;
  byte_20001F79 = a3[1] + 15;
  byte_20001F7A = 56;
  byte_20001F04[0] = 3;
  byte_20001F0D = 2;
  sub_802FD28((int)&dword_20001044 + v10 + 51, 8);
  byte_20001F0C = v13;
  dword_20001F08 = (int)&dword_20001044 + v10 + 51;
  sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
  JUMPOUT(0x8042058);
}


// Function: sub_8043126 @ 0x08043126
void __fastcall sub_8043126(int a1, char *a2, int a3, _BYTE *a4, char *a5)
{
  char *v8; // r8
  int v9; // r2
  char v10; // r0
  int v11; // r3
  unsigned __int8 v12; // r0
  unsigned __int8 v13; // r1

  v8 = (char *)&dword_20001044 + 78 * a3;
  v9 = (unsigned __int8)v8[276];
  v10 = *a2;
  if ( v8[276] )
  {
    v12 = v10 + 1;
    byte_20001F78 = v12;
    v13 = a2[1] + 2;
    byte_20001F79 = a2[1] + 2;
    if ( (unsigned int)(v9 - 1) <= 1 )
      sub_803C078(v12, v13, (int)&unk_804D2C8 + 8 * v9 - 8, 0);
    byte_20001F78 = *a2 + 2;
    byte_20001F79 = a2[1] + 9;
    byte_20001F7A = 12;
    byte_20001F04[0] = 7;
    byte_20001F0D = 0;
    byte_20001F0C = 2;
    dword_20001F08 = (int)(v8 + 274);
    sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
  }
  else
  {
    byte_20001F78 = v10 + 2;
    byte_20001F79 = a2[1] + 1;
    byte_20001F7A = 12;
    byte_20001F04[0] = 7;
    byte_20001F0D = 0;
    byte_20001F0C = 2;
    dword_20001F08 = (int)(v8 + 274);
    sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, v9);
    if ( v8[277] )
    {
      byte_20001F78 = *a2 + 5;
      byte_20001F79 = a2[1] + 16;
      byte_20001F7A = 0;
      byte_20001F7B = 0;
      dword_20001F7C = (int)&unk_804C3E4;
      sub_803A74A((unsigned __int8 *)&byte_20001F78, &dword_20001F7C, 0, v11);
    }
  }
  byte_20001F78 = *a2 + 25;
  byte_20001F79 = a2[1] + 1;
  byte_20001F7A = 60;
  byte_20001F04[0] = 7;
  byte_20001F0D = 0;
  byte_20001F0C = 10;
  dword_20001F08 = (int)(v8 + 278);
  sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
  byte_20001F78 = *a2 + 93;
  byte_20001F79 = a2[1] + 2;
  byte_20001F7A = 36;
  byte_20001F04[0] = 2;
  byte_20001F0D = 0;
  byte_20001F0C = 6;
  dword_20001F08 = (int)(v8 + 288);
  sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
  byte_20001F78 = *a2 - 120;
  byte_20001F79 = a2[1] + 2;
  byte_20001F7A = 25;
  byte_20001F04[0] = 2;
  byte_20001F0D = 0;
  byte_20001F0C = 5;
  dword_20001F08 = (int)(v8 + 294);
  sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
  byte_20001F78 = *a2 + 23;
  byte_20001F79 = a2[1] + 14;
  byte_20001F7A = -118;
  sub_80404A6(0, byte_20001F04, 0);
  byte_20001F0D = 0;
  byte_20001F0C = 16;
  dword_20001F08 = (int)(v8 + 299);
  sub_803E4F4(4, a3, (unsigned __int8 *)byte_20001F04, byte_20001F7A, a4, a5);
  JUMPOUT(0x8041E82);
}


// Function: sub_80432BE @ 0x080432BE
void __fastcall sub_80432BE(int a1, _BYTE *a2, int a3, int a4)
{
  int v4; // r7
  char *v5; // r11
  int v6; // r1
  _BYTE *v7; // r2
  int v8; // r3
  char *v9; // r12
  int v10; // lr
  char *v11; // r12
  int v12; // lr
  _BYTE *v13; // r11
  int v14; // r8
  unsigned __int8 v15; // r6
  int v16; // r10
  unsigned __int8 v17; // r0
  int v18; // r7
  unsigned __int8 v19; // r0
  unsigned __int8 v20[8]; // [sp+8h] [bp-30h] BYREF
  _BYTE *v21; // [sp+10h] [bp-28h]

  v21 = a2;
  v4 = 78 * a3;
  v5 = (char *)&dword_20001044 + 78 * a3;
  if ( v5[277] )
  {
    byte_20001F78 = *a2 + 2;
    byte_20001F79 = v21[1] + 3;
    byte_20001F7A = 0;
    byte_20001F7B = 0;
    dword_20001F7C = (int)&unk_804C25C;
    sub_803A74A((unsigned __int8 *)&byte_20001F78, &dword_20001F7C, 1, a4);
  }
  byte_20001F78 = *v21 + 10;
  byte_20001F79 = v21[1] + 2;
  byte_20001F7A = 12;
  byte_20001F04[0] = 7;
  byte_20001F0D = 0;
  byte_20001F0C = 3;
  dword_20001F08 = (int)(v5 + 274);
  sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
  v6 = 0;
  *(_WORD *)v20 = 0;
  v7 = (char *)&dword_20001044 + v4 + 278;
  v8 = 70;
  do
  {
    if ( *((_BYTE *)&dword_20001044 + v4 + v6 + 278) == 42 )
    {
      if ( v5[348] == 32 )
      {
        v9 = v5 + 1;
        v10 = 3;
        do
        {
          byte_20001B6C[v6] = v9[348];
          byte_20001B6C[v6 + 74] = 1;
          v6 = (unsigned __int8)(v6 + 1);
          ++v9;
          --v10;
        }
        while ( v10 );
      }
      else
      {
        v11 = v5;
        v12 = 4;
        do
        {
          byte_20001B6C[v6] = v11[348];
          byte_20001B6C[v6 + 74] = 1;
          v6 = (unsigned __int8)(v6 + 1);
          ++v11;
          --v12;
        }
        while ( v12 );
      }
    }
    else
    {
      byte_20001B6C[v6] = *v7;
      byte_20001B6C[v6 + 74] = 0;
      v6 = (unsigned __int8)(v6 + 1);
    }
    ++v7;
    --v8;
  }
  while ( v8 );
  byte_20001F78 = *v21 + 30;
  byte_20001F79 = v21[1] + 2;
  byte_20001F7A = -124;
  byte_20001F7B = 12;
  byte_20001F04[0] = 3;
  byte_20001F0D = 0;
  v13 = byte_20001B6C;
  v14 = 0;
  v15 = 74;
  v16 = 2;
  while ( 1 )
  {
    sub_802FD88((unsigned __int8)byte_20001F04[0], (int)v13, 74, (unsigned __int8)byte_20001F7A, (int)v20);
    v17 = v20[0];
    if ( v15 <= (unsigned int)v20[0] )
      v17 = v15;
    v20[0] = v17;
    v18 = 0;
    if ( v17 )
    {
      do
      {
        v20[1] = v13[v18];
        v19 = sub_802FD88((unsigned __int8)byte_20001F04[0], (int)&v20[1], 1, 0, 0);
        if ( byte_20001B6C[v14 + 74 + v18] )
        {
          sub_802FBE8(
            (unsigned __int8)byte_20001F78,
            (unsigned __int8)byte_20001F79,
            v19,
            (unsigned __int8)byte_20001F7B,
            1);
          sub_8004BA0((unsigned __int8)byte_20001F04[0], (char *)&v20[1], 1, &byte_20001F78, byte_20001F79, 1);
        }
        else
        {
          sub_8004BA0(
            (unsigned __int8)byte_20001F04[0],
            (char *)&v20[1],
            1,
            &byte_20001F78,
            byte_20001F79,
            byte_20001B6C[v14 + 74 + v18]);
        }
        v18 = (unsigned __int8)(v18 + 1);
      }
      while ( v18 < v20[0] );
    }
    byte_20001F78 = *v21 + 30;
    byte_20001F79 += byte_20001F7B + 1;
    v13 += v20[0];
    v14 = (unsigned __int8)(v14 + v20[0]);
    v15 -= v20[0];
    if ( !--v16 )
      JUMPOUT(0x8042058);
  }
}


// Function: sub_80434A4 @ 0x080434A4
void __fastcall sub_80434A4(int a1, int a2, _BYTE *a3, int a4, int a5, _BYTE *a6, char *a7)
{
  int v9; // r8
  int v10; // r4
  int v11; // r0
  char *v12; // r0
  int v13; // r1
  char v14; // r1
  int v15; // r9
  char v16; // r0
  bool v17; // [sp+8h] [bp-30h] BYREF
  _BYTE *v18; // [sp+Ch] [bp-2Ch]
  int v19; // [sp+10h] [bp-28h]

  v18 = a3;
  v19 = a4;
  sub_80404A6(byte_20001F04, 0, &v17);
  byte_20001F78 = *v18 + 5;
  byte_20001F79 = v18[1] + 2;
  byte_20001F7A = -100;
  byte_20001F0D = 0;
  v9 = (unsigned __int8)v19;
  v10 = a1 + 25 * (unsigned __int8)v19;
  if ( a2 == 1 )
  {
    if ( byte_20001F04[0] == 7
      && *((_BYTE *)&unk_805B75C + 5120 * *(unsigned __int8 *)(v10 + 11) + 20 * *(unsigned __int8 *)(v10 + 10) + 2) )
    {
      byte_20001F04[0] = 6;
    }
    byte_20001F0C = (unsigned __int8)sub_803071C(*((unsigned __int8 **)&unk_805B75C
                                                 + 1280 * *(unsigned __int8 *)(v10 + 11)
                                                 + 5 * *(unsigned __int8 *)(v10 + 10)
                                                 + 2 * a5
                                                 + 2));
    v11 = *((_DWORD *)&unk_805B75C
          + 1280 * *(unsigned __int8 *)(v10 + 11)
          + 5 * *(unsigned __int8 *)(v10 + 10)
          + 2 * a5
          + 2);
  }
  else if ( a2 == 2 )
  {
    if ( byte_20001F04[0] == 7
      && byte_80559A4[0x2000 * *(unsigned __int8 *)(v10 + 11) + 7 + 32 * *(unsigned __int8 *)(v10 + 10)] )
    {
      byte_20001F04[0] = 6;
    }
    byte_20001F0C = (unsigned __int8)sub_803071C(*(unsigned __int8 **)&byte_80559A4[0x2000
                                                                                  * *(unsigned __int8 *)(v10 + 11)
                                                                                  + 16
                                                                                  + 32 * *(unsigned __int8 *)(v10 + 10)
                                                                                  + 8 * a5]);
    v11 = *(_DWORD *)&byte_80559A4[0x2000 * *(unsigned __int8 *)(v10 + 11)
                                 + 16
                                 + 32 * *(unsigned __int8 *)(v10 + 10)
                                 + 8 * a5];
  }
  else
  {
    if ( byte_20001F04[0] == 7
      && *((_BYTE *)&unk_8065844 + 3072 * *(unsigned __int8 *)(v10 + 11) + 12 * *(unsigned __int8 *)(v10 + 10) + 1) )
    {
      byte_20001F04[0] = 6;
    }
    byte_20001F0C = (unsigned __int8)sub_803071C(*((unsigned __int8 **)&unk_8065844
                                                 + 768 * *(unsigned __int8 *)(v10 + 11)
                                                 + 3 * *(unsigned __int8 *)(v10 + 10)
                                                 + a5
                                                 + 1));
    v11 = *((_DWORD *)&unk_8065844 + 768 * *(unsigned __int8 *)(v10 + 11) + 3 * *(unsigned __int8 *)(v10 + 10) + a5 + 1);
  }
  dword_20001F08 = v11;
  sub_803E4F4(0, (unsigned __int8)v19, (unsigned __int8 *)byte_20001F04, byte_20001F7A, a6, a7);
  sub_803A65E((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0, (unsigned __int8)*a6, *a7);
  v12 = (char *)&dword_20001044 + 78 * v9;
  v13 = (unsigned __int8)v12[274];
  if ( v13 == 1 )
  {
    v14 = 3;
  }
  else if ( v13 == 2 )
  {
    v14 = 6;
  }
  else
  {
    v14 = 7;
  }
  byte_20001F04[0] = v14;
  byte_20001F78 = *v18 + 5;
  byte_20001F79 = v18[1] + 15;
  byte_20001F7A = -100;
  byte_20001F0D = 2;
  v15 = (int)(v12 + 275);
  sub_802FD28((int)(v12 + 275), 70);
  byte_20001F0C = v16;
  dword_20001F08 = v15;
  sub_803E4F4(4, (unsigned __int8)v19, (unsigned __int8 *)byte_20001F04, byte_20001F7A, a6, a7);
  JUMPOUT(0x8042054);
}


// Function: sub_8043688 @ 0x08043688
void __fastcall sub_8043688(int a1, _BYTE *a2, int a3, _BYTE *a4, char *a5)
{
  char *v8; // r9
  char v9; // r0

  sub_803C078(*a2 + 4, a2[1] + 5, (int)&unk_804D758, 0);
  byte_20001F78 = *a2 + 25;
  byte_20001F79 = a2[1] + 9;
  byte_20001F7A = -124;
  byte_20001F7B = 12;
  v8 = (char *)&dword_20001044 + 25 * a3;
  sub_802FD28((int)(v8 + 51), 20);
  byte_20001F0C = v9;
  dword_20001F08 = (int)(v8 + 51);
  byte_20001F0D = 0;
  byte_20001F04[0] = 7;
  sub_803E4F4(0, a3, (unsigned __int8 *)byte_20001F04, byte_20001F7A, a4, a5);
  JUMPOUT(0x8044D10);
}


// Function: sub_8043710 @ 0x08043710
void __fastcall sub_8043710(int a1, _BYTE *a2, int a3)
{
  char *v3; // r9
  char v4; // r0

  byte_20001F78 = *a2 + 5;
  byte_20001F79 = a2[1] + 9;
  byte_20001F7A = -100;
  byte_20001F7B = 12;
  v3 = (char *)&dword_20001044 + 25 * a3;
  sub_802FD28((int)(v3 + 51), 20);
  byte_20001F0C = v4;
  dword_20001F08 = (int)(v3 + 51);
  byte_20001F0D = 0;
  byte_20001F04[0] = 7;
  JUMPOUT(0x8044CF4);
}


// Function: sub_8043764 @ 0x08043764
unsigned int __fastcall sub_8043764(int a1, _BYTE *a2, int a3, _BYTE *a4, char *a5)
{
  char *v8; // r8
  char v9; // r0
  int v10; // r1
  char v11; // r0
  char v12; // r0
  char v13; // r0
  char v14; // r0
  char v15; // r0
  char v16; // r0

  v8 = (char *)&dword_20001044 + 78 * a3;
  v9 = *a2 + 5;
  v10 = (unsigned __int8)v8[274];
  byte_20001F78 = v9;
  byte_20001F79 = a2[1] + 2;
  if ( v10 )
  {
    byte_20001F7A = -100;
    byte_20001F7B = 12;
    sub_802FD28((int)(v8 + 275), 19);
    byte_20001F0C = v13;
    dword_20001F08 = (int)(v8 + 275);
    byte_20001F0D = 0;
    byte_20001F04[0] = 7;
    sub_803E4F4(0, a3, (unsigned __int8 *)byte_20001F04, byte_20001F7A, a4, a5);
    sub_803A65E((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0, (unsigned __int8)*a4, *a5);
  }
  else
  {
    byte_20001F7A = 63;
    byte_20001F7B = 12;
    sub_802FD28((int)(v8 + 275), 10);
    byte_20001F0C = v11;
    dword_20001F08 = (int)(v8 + 275);
    byte_20001F0D = 0;
    byte_20001F04[0] = 7;
    sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
    byte_20001F78 = *a2 + 76;
    byte_20001F79 = a2[1] + 2;
    byte_20001F7A = 48;
    byte_20001F7B = 12;
    sub_802FD28((int)(v8 + 285), 8);
    byte_20001F0C = v12;
    dword_20001F08 = (int)(v8 + 285);
    byte_20001F0D = 2;
    byte_20001F04[0] = 7;
    sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
  }
  byte_20001F78 = *a2 + 12;
  byte_20001F79 = a2[1] + 17;
  byte_20001F7A = 56;
  byte_20001F7B = 10;
  sub_802FD28((int)(v8 + 294), 10);
  byte_20001F0C = v14;
  dword_20001F08 = (int)(v8 + 294);
  byte_20001F0D = 2;
  byte_20001F04[0] = 2;
  sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
  byte_20001F78 = *a2 + 76;
  byte_20001F79 = a2[1] + 17;
  byte_20001F7A = 36;
  byte_20001F7B = 10;
  sub_802FD28((int)(v8 + 304), 6);
  byte_20001F0C = v15;
  dword_20001F08 = (int)(v8 + 304);
  byte_20001F0D = 0;
  byte_20001F04[0] = 2;
  sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
  byte_20001F78 = *a2 + 121;
  byte_20001F79 = a2[1] + 17;
  byte_20001F7A = 40;
  byte_20001F7B = 10;
  sub_802FD28((int)(v8 + 310), 8);
  byte_20001F0C = v16;
  dword_20001F08 = (int)(v8 + 310);
  byte_20001F0D = 2;
  byte_20001F04[0] = 2;
  return sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
}


// Function: sub_80438FA @ 0x080438FA
unsigned int __fastcall sub_80438FA(int a1, _BYTE *a2, int a3)
{
  char *v4; // r8
  char v5; // r0
  char v6; // r0

  byte_20001F04[0] = 7;
  byte_20001F78 = *a2 + 3;
  byte_20001F79 = a2[1] + 9;
  byte_20001F7A = 18;
  byte_20001F7B = 12;
  byte_20001F0D = 0;
  v4 = (char *)&dword_20001044 + 78 * a3;
  sub_802FD28((int)(v4 + 274), 3);
  byte_20001F0C = v5;
  dword_20001F08 = (int)(v4 + 274);
  sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
  byte_20001F78 = *a2 + 21;
  byte_20001F79 = a2[1] + 9;
  byte_20001F7A = -118;
  sub_802FD28((int)(v4 + 277), 23);
  byte_20001F0C = v6;
  dword_20001F08 = (int)(v4 + 277);
  return sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
}


// Function: sub_804397C @ 0x0804397C
int __fastcall sub_804397C(int a1, _BYTE *a2, int a3)
{
  char *v4; // r8
  char v5; // r0
  char v6; // r0

  byte_20001F78 = *a2 + 5;
  byte_20001F79 = a2[1] + 2;
  byte_20001F7A = 24;
  byte_20001F04[0] = 7;
  byte_20001F0D = 0;
  v4 = (char *)&dword_20001044 + 78 * a3;
  sub_802FD28((int)(v4 + 274), 4);
  byte_20001F0C = v5;
  dword_20001F08 = (int)(v4 + 274);
  sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
  byte_20001F78 = *a2 + 31;
  byte_20001F79 = a2[1] + 2;
  byte_20001F7A = -124;
  byte_20001F7B = 12;
  byte_20001F04[0] = 3;
  byte_20001F0D = 0;
  sub_802FD28((int)(v4 + 278), 70);
  byte_20001F0C = v6;
  dword_20001F08 = (int)(v4 + 278);
  return sub_803A76A(&byte_20001F78, (unsigned __int8 *)byte_20001F04, 2, 1);
}


// Function: sub_8043A00 @ 0x08043A00
void __fastcall sub_8043A00(int a1, _BYTE *a2, unsigned __int8 a3, _BYTE *a4, char *a5)
{
  char *v6; // r9
  int *v7; // r11
  unsigned int v8; // r2
  int v9; // r1
  char v10; // r0
  char v11; // r0

  byte_20001F78 = *a2 + 5;
  byte_20001F79 = a2[1] + 2;
  byte_20001F7A = -104;
  byte_20001F0D = 0;
  sub_8040B4C((int)&byte_20001EA0, 20, 0x20u);
  byte_20001EA0 = 42;
  v6 = (char *)&dword_20001044 + 78 * a3;
  if ( v6[274] == 1 )
  {
    byte_20001F04[0] = 3;
    v7 = (int *)(v6 + 291);
    if ( v6[299] == 1 )
    {
      v8 = 8;
LABEL_7:
      sub_8030688(dword_20001EA1, v7, v8);
      sub_802FD28((int)&byte_20001EA0, 20);
      v7 = (int *)&byte_20001EA0;
      goto LABEL_10;
    }
    v9 = 8;
  }
  else
  {
    sub_80404A6(0, byte_20001F04, 0);
    v7 = (int *)(v6 + 275);
    if ( v6[299] == 1 )
    {
      v8 = 16;
      goto LABEL_7;
    }
    v9 = 16;
  }
  sub_802FD28((int)v7, v9);
LABEL_10:
  byte_20001F0C = v10;
  dword_20001F08 = (int)v7;
  sub_803E4F4(0, a3, (unsigned __int8 *)byte_20001F04, byte_20001F7A, a4, a5);
  sub_803A65E((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0, (unsigned __int8)*a4, *a5);
  if ( v6[274] != 1 )
  {
    byte_20001F78 = *a2 + 81;
    byte_20001F79 = a2[1] + 18;
    byte_20001F7A = 48;
    byte_20001F04[0] = 1;
    byte_20001F0D = 0;
    sub_802FD28((int)(v6 + 291), 8);
    byte_20001F0C = v11;
    dword_20001F08 = (int)(v6 + 291);
    JUMPOUT(0x80438F2);
  }
  JUMPOUT(0x8042058);
}


// Function: sub_8043B1C @ 0x08043B1C
void __fastcall sub_8043B1C(int a1, _BYTE *a2, int a3, int a4, _BYTE *a5, char *a6)
{
  int v7; // r10
  char *v8; // r8
  char v9; // r0
  char *v10; // r8
  int v11; // r0
  int v12; // r7
  unsigned __int8 v13; // r0
  int v14; // r1
  char v15; // r0
  char v16; // r0
  unsigned __int8 v17; // r0
  unsigned __int8 v18; // r1
  bool v19; // zf
  bool v20; // [sp+8h] [bp-30h] BYREF
  int v21; // [sp+10h] [bp-28h]

  v21 = a3;
  byte_20001F78 = *a2 + 5;
  byte_20001F79 = a2[1] + 2;
  byte_20001F7A = 12;
  byte_20001F7B = 12;
  byte_20001F04[0] = 7;
  byte_20001F0D = 0;
  v7 = (unsigned __int8)a3;
  v8 = (char *)&dword_20001044 + 78 * (unsigned __int8)a3;
  sub_802FD28((int)(v8 + 274), 2);
  byte_20001F0C = v9;
  dword_20001F08 = (int)(v8 + 274);
  sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
  sub_80404A6(byte_20001F04, 0, &v20);
  v10 = v8 + 276;
  v11 = sub_802FBA8(v10);
  v12 = v11;
  byte_20001F78 = *a2 + 19;
  byte_20001F79 = a2[1] + 2;
  byte_20001F7A = 114;
  byte_20001F7B = 12;
  byte_20001F0D = 0;
  if ( byte_20001F04[0] == 3 )
  {
    v13 = (unsigned __int8)sub_803071C(*(unsigned __int8 **)(v11 + 4));
    v14 = *(_DWORD *)(v12 + 4);
  }
  else
  {
    if ( *(_BYTE *)v11 )
      byte_20001F04[0] = 6;
    v13 = (unsigned __int8)sub_803071C(*(unsigned __int8 **)(v11 + 8));
    v14 = *(_DWORD *)(v12 + 8);
  }
  byte_20001F0C = v13;
  dword_20001F08 = v14;
  sub_803E4F4(0, (unsigned __int8)v21, (unsigned __int8 *)byte_20001F04, byte_20001F7A, a5, a6);
  sub_803A65E((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0, (unsigned __int8)*a5, *a6);
  byte_20001F78 = *a2 + 112;
  byte_20001F79 = a2[1] + 15;
  byte_20001F7A = 24;
  byte_20001F7B = 12;
  byte_20001F04[0] = 7;
  byte_20001F0D = 0;
  sub_802FD28((int)"[  ]", 5);
  byte_20001F0C = v15;
  dword_20001F08 = (int)"[  ]";
  sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
  byte_20001F78 = *a2 + 118;
  byte_20001F79 = a2[1] + 17;
  byte_20001F7A = 12;
  byte_20001F7B = 7;
  byte_20001F04[0] = 1;
  byte_20001F0D = 1;
  sub_802FD28((int)v10, 2);
  byte_20001F0C = v16;
  dword_20001F08 = (int)v10;
  sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
  v17 = *a2 - 117;
  byte_20001F78 = v17;
  v18 = a2[1] + 5;
  byte_20001F79 = v18;
  byte_20001F7A = 21;
  byte_20001F7B = 19;
  v19 = (unsigned __int8)byte_200010D9 == v7 + 1;
  if ( (unsigned __int8)byte_200010D9 != v7 + 1 )
    v19 = (unsigned __int8)byte_200010D8 == v7 + 1;
  if ( v19 )
  {
    sub_802FBE8(v17, v18, 21, 19, 1);
    sub_802F358((unsigned __int8)(*a2 - 115), (unsigned __int8)(a2[1] + 7), v10, 0, 1);
  }
  else
  {
    sub_802F358((unsigned __int8)(*a2 - 115), (unsigned __int8)(a2[1] + 7), v10, 0, 0);
  }
  JUMPOUT(0x8042058);
}


// Function: sub_8043CC4 @ 0x08043CC4
void __fastcall sub_8043CC4(int a1, int a2, _BYTE *a3, int a4, int a5, _BYTE *a6, char *a7)
{
  int v10; // r8
  unsigned __int8 *v11; // r4
  int v12; // r0
  int v13; // r9
  unsigned __int8 v14; // r0
  int v15; // r1
  unsigned __int8 v16; // r0
  unsigned __int8 v17; // r1
  bool v18; // zf
  bool v19; // [sp+8h] [bp-30h] BYREF
  int v20; // [sp+10h] [bp-28h]

  v20 = a4;
  sub_80404A6(byte_20001F04, 0, &v19);
  byte_20001F78 = *a3 + 5;
  byte_20001F79 = a3[1] + 2;
  byte_20001F7A = 126;
  byte_20001F0D = 0;
  v10 = (unsigned __int8)v20;
  v11 = (unsigned __int8 *)(a1 + 25 * (unsigned __int8)v20);
  if ( a2 == 1 )
  {
    if ( byte_20001F04[0] == 7 && *((_BYTE *)&unk_805B75C + 5120 * v11[11] + 20 * v11[10] + 2) )
      byte_20001F04[0] = 6;
    byte_20001F0C = (unsigned __int8)sub_803071C(*((unsigned __int8 **)&unk_805B75C
                                                 + 1280 * v11[11]
                                                 + 5 * v11[10]
                                                 + 2 * a5
                                                 + 2));
    v12 = *((_DWORD *)&unk_805B75C + 1280 * v11[11] + 5 * v11[10] + 2 * a5 + 2);
  }
  else if ( a2 == 2 )
  {
    if ( byte_20001F04[0] == 7 && byte_80559A4[0x2000 * v11[11] + 7 + 32 * v11[10]] )
      byte_20001F04[0] = 6;
    byte_20001F0C = (unsigned __int8)sub_803071C(*(unsigned __int8 **)&byte_80559A4[0x2000 * v11[11]
                                                                                  + 16
                                                                                  + 32 * v11[10]
                                                                                  + 8 * a5]);
    v12 = *(_DWORD *)&byte_80559A4[0x2000 * v11[11] + 16 + 32 * v11[10] + 8 * a5];
  }
  else
  {
    if ( byte_20001F04[0] == 7 && *((_BYTE *)&unk_8065844 + 3072 * v11[11] + 12 * v11[10] + 1) )
      byte_20001F04[0] = 6;
    byte_20001F0C = (unsigned __int8)sub_803071C(*((unsigned __int8 **)&unk_8065844
                                                 + 768 * v11[11]
                                                 + 3 * v11[10]
                                                 + a5
                                                 + 1));
    v12 = *((_DWORD *)&unk_8065844 + 768 * v11[11] + 3 * v11[10] + a5 + 1);
  }
  dword_20001F08 = v12;
  sub_803E4F4(0, (unsigned __int8)v20, (unsigned __int8 *)byte_20001F04, byte_20001F7A, a6, a7);
  sub_803A65E((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0, (unsigned __int8)*a6, *a7);
  byte_20001F78 = *a3 + 10;
  byte_20001F79 = a3[1] + 15;
  byte_20001F7A = 126;
  byte_20001F7B = 12;
  v13 = sub_802FBA8(v11 + 12);
  byte_20001F0D = 2;
  if ( byte_20001F04[0] == 3 )
  {
    v14 = (unsigned __int8)sub_803071C(*(unsigned __int8 **)(v13 + 4));
    v15 = *(_DWORD *)(v13 + 4);
  }
  else
  {
    if ( *(_BYTE *)v13 )
      byte_20001F04[0] = 6;
    v14 = (unsigned __int8)sub_803071C(*(unsigned __int8 **)(v13 + 8));
    v15 = *(_DWORD *)(v13 + 8);
  }
  byte_20001F0C = v14;
  dword_20001F08 = v15;
  sub_803E4F4(4, (unsigned __int8)v20, (unsigned __int8 *)byte_20001F04, byte_20001F7A, a6, a7);
  sub_803A65E((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0, (unsigned __int8)*a6, *a7);
  v16 = *a3 - 117;
  byte_20001F78 = v16;
  v17 = a3[1] + 5;
  byte_20001F79 = v17;
  byte_20001F7A = 21;
  byte_20001F7B = 19;
  v18 = (unsigned __int8)byte_200010D9 == v10 + 1;
  if ( (unsigned __int8)byte_200010D9 != v10 + 1 )
    v18 = (unsigned __int8)byte_200010D8 == v10 + 1;
  if ( v18 )
  {
    sub_802FBE8(v16, v17, 21, 19, 1);
    sub_802F358((unsigned __int8)(*a3 - 115), (unsigned __int8)(a3[1] + 7), (char *)v11 + 12, 1, 1);
  }
  else
  {
    sub_802F358((unsigned __int8)(*a3 - 115), (unsigned __int8)(a3[1] + 7), (char *)v11 + 12, 1, 0);
  }
  JUMPOUT(0x8042058);
}


// Function: sub_8043F1C @ 0x08043F1C
unsigned __int8 *__fastcall sub_8043F1C(int a1, int a2, _BYTE *a3, int a4, int a5, _BYTE *a6, char *a7)
{
  int v9; // r7
  char *v10; // r0
  int v11; // r9
  int v12; // r10
  int v13; // r7
  int v14; // r0
  bool v15; // zf
  int v16; // r2
  int v17; // r3
  unsigned __int8 *result; // r0
  bool v19; // [sp+8h] [bp-38h] BYREF
  int v20; // [sp+Ch] [bp-34h]
  int v21; // [sp+14h] [bp-2Ch]
  int v22; // [sp+18h] [bp-28h]

  v21 = a1;
  v22 = a4;
  v20 = a4;
  v9 = 25 * a4;
  v10 = (char *)&dword_20001044 + 25 * a4;
  v11 = (unsigned __int8)v10[51];
  v12 = (unsigned __int8)v10[52];
  sub_80404A6(byte_20001F04, 0, &v19);
  byte_20001F78 = *a3 + 28;
  byte_20001F79 = a3[1] + 9;
  byte_20001F7A = -124;
  byte_20001F7B = 12;
  byte_20001F0D = 0;
  v13 = v9 + v21;
  if ( a2 == 1 )
  {
    if ( byte_20001F04[0] == 7
      && *((_BYTE *)&unk_805B75C + 5120 * *(unsigned __int8 *)(v13 + 11) + 20 * *(unsigned __int8 *)(v13 + 10) + 2) )
    {
      byte_20001F04[0] = 6;
    }
    byte_20001F0C = (unsigned __int8)sub_803071C(*((unsigned __int8 **)&unk_805B75C
                                                 + 1280 * *(unsigned __int8 *)(v13 + 11)
                                                 + 5 * *(unsigned __int8 *)(v13 + 10)
                                                 + 2 * a5
                                                 + 2));
    v14 = *((_DWORD *)&unk_805B75C
          + 1280 * *(unsigned __int8 *)(v13 + 11)
          + 5 * *(unsigned __int8 *)(v13 + 10)
          + 2 * a5
          + 2);
  }
  else if ( a2 == 2 )
  {
    if ( byte_20001F04[0] == 7
      && byte_80559A4[0x2000 * *(unsigned __int8 *)(v13 + 11) + 7 + 32 * *(unsigned __int8 *)(v13 + 10)] )
    {
      byte_20001F04[0] = 6;
    }
    byte_20001F0C = (unsigned __int8)sub_803071C(*(unsigned __int8 **)&byte_80559A4[0x2000
                                                                                  * *(unsigned __int8 *)(v13 + 11)
                                                                                  + 16
                                                                                  + 32 * *(unsigned __int8 *)(v13 + 10)
                                                                                  + 8 * a5]);
    v14 = *(_DWORD *)&byte_80559A4[0x2000 * *(unsigned __int8 *)(v13 + 11)
                                 + 16
                                 + 32 * *(unsigned __int8 *)(v13 + 10)
                                 + 8 * a5];
  }
  else
  {
    if ( byte_20001F04[0] == 7
      && *((_BYTE *)&unk_8065844 + 3072 * *(unsigned __int8 *)(v13 + 11) + 12 * *(unsigned __int8 *)(v13 + 10) + 1) )
    {
      byte_20001F04[0] = 6;
    }
    byte_20001F0C = (unsigned __int8)sub_803071C(*((unsigned __int8 **)&unk_8065844
                                                 + 768 * *(unsigned __int8 *)(v13 + 11)
                                                 + 3 * *(unsigned __int8 *)(v13 + 10)
                                                 + a5
                                                 + 1));
    v14 = *((_DWORD *)&unk_8065844 + 768 * *(unsigned __int8 *)(v13 + 11) + 3 * *(unsigned __int8 *)(v13 + 10) + a5 + 1);
  }
  dword_20001F08 = v14;
  sub_803E4F4(0, (unsigned __int8)v22, (unsigned __int8 *)byte_20001F04, byte_20001F7A, a6, a7);
  sub_803A65E((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0, (unsigned __int8)*a6, *a7);
  byte_20001F78 = *a3 + 5;
  byte_20001F79 = a3[1] + 5;
  byte_20001F7A = 19;
  byte_20001F7B = 19;
  v15 = (unsigned __int8)byte_200010D9 == v20 + 1;
  if ( (unsigned __int8)byte_200010D9 != v20 + 1 )
    v15 = (unsigned __int8)byte_200010D8 == v20 + 1;
  if ( !v15 )
    return sub_8040476((unsigned __int8 *)&byte_20001F78, v11, v12, 0);
  if ( v11 )
  {
    sub_802FBE8((unsigned __int8)(*a3 + 1), (unsigned __int8)(a3[1] + 1), (unsigned __int8)(a3[2] - 2), 27, 1);
    result = (unsigned __int8 *)sub_803A48C((unsigned __int8 *)&byte_20001F78, 22, v16, v17);
    if ( v12 )
      return sub_803C078(byte_20001F78 + 1, byte_20001F79 + 1, (int)&unk_804CF38, 0);
  }
  else
  {
    sub_8040476((unsigned __int8 *)&byte_20001F78, 0, v12, 0);
    return (unsigned __int8 *)sub_802FBE8(
                                (unsigned __int8)(*a3 + 1),
                                (unsigned __int8)(a3[1] + 1),
                                (unsigned __int8)(a3[2] - 2),
                                27,
                                1);
  }
  return result;
}


// Function: sub_804414C @ 0x0804414C
void __fastcall sub_804414C(int a1, _BYTE *a2, int a3, int a4, _BYTE *a5, char *a6)
{
  int v8; // r6
  unsigned __int8 *v9; // r4
  unsigned __int8 *v10; // r0
  int v11; // r0
  int v12; // r1
  unsigned __int8 *v13; // r11
  int v14; // r1
  int v15; // r2
  unsigned __int16 v16; // r0
  int v17; // r1
  unsigned __int8 *v18; // r0
  int v19; // r0
  int v20; // r1
  int v21; // r2
  int v22; // r1
  int v23; // r0
  bool v24; // [sp+8h] [bp-30h] BYREF
  _BYTE *v25; // [sp+Ch] [bp-2Ch]
  int v26; // [sp+10h] [bp-28h]

  v25 = a2;
  v26 = a3;
  v8 = 0;
  sub_80404A6(byte_20001F04, 0, &v24);
  v9 = (unsigned __int8 *)(a1 + 25 * (unsigned __int8)v26);
  if ( (unsigned __int16)(v9[10] + (v9[11] << 8)) < 0x104u )
  {
    if ( byte_20001F04[0] != 7 )
      goto LABEL_8;
    v10 = &byte_80559A4[0x2000 * v9[11] + 32 * v9[10]];
  }
  else
  {
    if ( byte_20001F04[0] != 7 )
      goto LABEL_8;
    v10 = (unsigned __int8 *)&unk_8057A04;
  }
  if ( v10[7] )
    byte_20001F04[0] = 6;
LABEL_8:
  byte_20001F78 = *v25 + 5;
  byte_20001F79 = v25[1] + 2;
  byte_20001F7A = -100;
  byte_20001F7B = 0;
  byte_20001F0D = 0;
  v11 = v9[10];
  v12 = v9[11];
  if ( (unsigned __int16)(v11 + ((_WORD)v12 << 8)) < 0x104u )
  {
    byte_20001F0C = (unsigned __int8)sub_803071C(*(unsigned __int8 **)&byte_80559A4[0x2000 * v12
                                                                                  + 16
                                                                                  + 32 * v11
                                                                                  + 8 * a4]);
    v13 = *(unsigned __int8 **)&byte_80559A4[0x2000 * v9[11] + 16 + 32 * v9[10] + 8 * a4];
  }
  else
  {
    v13 = *(unsigned __int8 **)&byte_80559A4[8 * a4 + 8304];
    byte_20001F0C = (unsigned __int8)sub_803071C(v13);
  }
  dword_20001F08 = (int)v13;
  sub_803E4F4(0, (unsigned __int8)v26, (unsigned __int8 *)byte_20001F04, byte_20001F7A, a5, a6);
  sub_803A65E((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0, (unsigned __int8)*a5, *a6);
  v14 = v9[10];
  v15 = v9[11];
  v16 = v14 + ((_WORD)v15 << 8);
  if ( a4 )
  {
    if ( v16 < 0x104u )
      v17 = 32 * (v14 + (v15 << 8));
    else
      v17 = 8288;
    v8 = (unsigned __int8)(byte_80559A4[v17] + 1);
  }
  if ( v16 < 0x104u )
  {
    if ( byte_20001F04[0] != 7 )
      goto LABEL_23;
    v18 = &byte_80559A4[0x2000 * v9[11] + 32 * v9[10]];
  }
  else
  {
    if ( byte_20001F04[0] != 7 )
      goto LABEL_23;
    v18 = (unsigned __int8 *)&unk_8057A04;
  }
  if ( v18[8] )
    byte_20001F04[0] = 6;
LABEL_23:
  if ( v9[12] != 255 )
  {
    byte_20001F78 = *v25 + 5;
    byte_20001F79 = v25[1] + 16;
    byte_20001F7A = -100;
    byte_20001F7B = 0;
    byte_20001F0D = 2;
    v19 = v8 + v9[12];
    v20 = v9[10];
    v21 = v9[11];
    if ( (unsigned __int16)(v20 + ((_WORD)v21 << 8)) < 0x104u )
    {
      dword_20001F08 = *(_DWORD *)(*(_DWORD *)&byte_80559A4[0x2000 * v21 + 28 + 32 * v20] + 4 * v19);
      v23 = v8 + v9[12];
      v22 = *(_DWORD *)&byte_80559A4[0x2000 * v9[11] + 28 + 32 * v9[10]];
    }
    else
    {
      v22 = 0;
      dword_20001F08 = *(_DWORD *)(4 * v19);
      v23 = v8 + v9[12];
    }
    byte_20001F0C = (unsigned __int8)sub_803071C(*(unsigned __int8 **)(v22 + 4 * v23));
    sub_803E4F4(4, (unsigned __int8)v26, (unsigned __int8 *)byte_20001F04, byte_20001F7A, a5, a6);
    sub_803A65E((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0, (unsigned __int8)*a5, *a6);
  }
  JUMPOUT(0x8042058);
}


// Function: sub_8044354 @ 0x08044354
void __fastcall sub_8044354(int a1, _BYTE *a2, int a3, int a4, _BYTE *a5, char *a6)
{
  int v8; // r9
  unsigned __int8 *v9; // r6
  unsigned __int8 *v10; // r0
  int v11; // r0
  int v12; // r1
  unsigned __int8 *v13; // r11
  int v14; // r0
  int v15; // r1
  int v16; // r0
  int v17; // r0
  int v18; // r1
  int v19; // r2
  int v20; // r1
  int v21; // r0
  bool v22; // [sp+8h] [bp-30h] BYREF
  _BYTE *v23; // [sp+Ch] [bp-2Ch]
  int v24; // [sp+10h] [bp-28h]

  v23 = a2;
  v24 = a3;
  v8 = 0;
  sub_80404A6(byte_20001F04, 0, &v22);
  v9 = (unsigned __int8 *)(a1 + 25 * (unsigned __int8)v24);
  if ( (unsigned __int16)(v9[10] + (v9[11] << 8)) < 0x104u )
  {
    if ( byte_20001F04[0] != 7 )
      goto LABEL_8;
    v10 = &byte_80559A4[0x2000 * v9[11] + 32 * v9[10]];
  }
  else
  {
    if ( byte_20001F04[0] != 7 )
      goto LABEL_8;
    v10 = (unsigned __int8 *)&unk_8057A04;
  }
  if ( v10[7] )
    byte_20001F04[0] = 6;
LABEL_8:
  byte_20001F78 = *v23 + 5;
  byte_20001F79 = v23[1] + 2;
  byte_20001F7A = -100;
  v11 = v9[10];
  v12 = v9[11];
  if ( (unsigned __int16)(v11 + ((_WORD)v12 << 8)) < 0x104u )
  {
    byte_20001F0C = (unsigned __int8)sub_803071C(*(unsigned __int8 **)&byte_80559A4[0x2000 * v12
                                                                                  + 16
                                                                                  + 32 * v11
                                                                                  + 8 * a4]);
    v13 = *(unsigned __int8 **)&byte_80559A4[0x2000 * v9[11] + 16 + 32 * v9[10] + 8 * a4];
  }
  else
  {
    v13 = *(unsigned __int8 **)&byte_80559A4[8 * a4 + 8304];
    byte_20001F0C = (unsigned __int8)sub_803071C(v13);
  }
  dword_20001F08 = (int)v13;
  sub_803E4F4(0, (unsigned __int8)v24, (unsigned __int8 *)byte_20001F04, byte_20001F7A, a5, a6);
  sub_803A65E((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0, (unsigned __int8)*a5, *a6);
  if ( a4 )
  {
    v14 = v9[10];
    v15 = v9[11];
    if ( (unsigned __int16)(v14 + ((_WORD)v15 << 8)) < 0x104u )
      v16 = 32 * (v14 + (v15 << 8));
    else
      v16 = 8288;
    v8 = (unsigned __int8)(byte_80559A4[v16] + 1);
  }
  if ( v9[12] != 255 )
  {
    byte_20001F78 = *v23 + 17;
    byte_20001F79 = v23[1] + 15;
    byte_20001F7A = -112;
    v17 = v9[12] + v8;
    v18 = v9[10];
    v19 = v9[11];
    if ( (unsigned __int16)(v18 + ((_WORD)v19 << 8)) < 0x104u )
    {
      dword_20001F08 = *(_DWORD *)(*(_DWORD *)&byte_80559A4[0x2000 * v19 + 28 + 32 * v18] + 4 * v17);
      v21 = v9[12] + v8;
      v20 = *(_DWORD *)&byte_80559A4[0x2000 * v9[11] + 28 + 32 * v9[10]];
    }
    else
    {
      v20 = 0;
      dword_20001F08 = *(_DWORD *)(4 * v17);
      v21 = v9[12] + v8;
    }
    byte_20001F0C = (unsigned __int8)sub_803071C(*(unsigned __int8 **)(v20 + 4 * v21));
    sub_803E4F4(4, (unsigned __int8)v24, (unsigned __int8 *)byte_20001F04, byte_20001F7A, a5, a6);
    sub_803A65E((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0, (unsigned __int8)*a5, *a6);
  }
  JUMPOUT(0x8042058);
}


// Function: sub_8044514 @ 0x08044514
void __fastcall sub_8044514(int a1, _BYTE *a2, int a3)
{
  char *v4; // r7
  char v5; // r0
  int v6; // r8
  int v7; // r0
  unsigned int v8; // r7
  int v9; // r9
  char v10; // r8
  char v11; // r0
  char v12; // r0
  _BYTE v13[36]; // [sp+4h] [bp-24h] BYREF

  v13[0] = 0;
  byte_20001F78 = *a2 + 5;
  byte_20001F79 = a2[1] + 2;
  byte_20001F7A = 18;
  byte_20001F04[0] = 7;
  byte_20001F0D = 0;
  v4 = (char *)&dword_20001044 + 78 * a3;
  sub_802FD28((int)(v4 + 274), 3);
  byte_20001F0C = v5;
  dword_20001F08 = (int)(v4 + 274);
  sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
  byte_20001F78 = *a2 + 25;
  byte_20001F79 = a2[1] + 2;
  byte_20001F7A = -118;
  byte_20001F7B = 12;
  byte_20001F04[0] = 3;
  v6 = (int)(v4 + 277);
  sub_802FD28((int)(v4 + 277), 24);
  v8 = v7;
  byte_20001F0C = v7;
  dword_20001F08 = v6;
  v9 = v6;
  v10 = byte_20001F78;
  sub_802FD88((unsigned __int8)byte_20001F04[0], v9, v7, (unsigned __int8)byte_20001F7A, (int)v13);
  v11 = v13[0];
  if ( v8 <= v13[0] )
    v11 = v8;
  v13[0] = v11;
  if ( v11 )
  {
    byte_20001F78 = v10;
    byte_20001F79 += byte_20001F7B + 1;
    LOBYTE(v8) = v8 - v13[0];
    sub_802FD88(
      (unsigned __int8)byte_20001F04[0],
      v13[0] + v9,
      (unsigned __int8)byte_20001F0C,
      (unsigned __int8)byte_20001F7A,
      (int)v13);
    v12 = v13[0];
    if ( (unsigned __int8)v8 <= (unsigned int)v13[0] )
      v12 = v8;
    v13[0] = v12;
    if ( v12 )
    {
      byte_20001F78 = v10;
      byte_20001F79 += byte_20001F7B + 1;
      LOBYTE(v8) = v8 - v13[0];
    }
  }
  if ( !(_BYTE)v8 )
  {
    byte_20001F78 = *a2 + 25;
    byte_20001F79 = a2[1] + 2;
    byte_20001F7A = -118;
    byte_20001F7B = 12;
    byte_20001F0D = 0;
    sub_803A76A(&byte_20001F78, (unsigned __int8 *)byte_20001F04, 2, 1);
  }
  JUMPOUT(0x8044D14);
}


// Function: sub_804463C @ 0x0804463C
void __fastcall sub_804463C(int a1, _BYTE *a2, int a3, int a4, _BYTE *a5, char *a6)
{
  char *v8; // r10
  char v9; // r0
  char v10; // r0
  char v11; // r0

  byte_20001F78 = *a2 + 5;
  byte_20001F79 = a2[1] + 9;
  byte_20001F7A = 18;
  byte_20001F0D = 0;
  byte_20001F04[0] = 7;
  v8 = (char *)&dword_20001044 + 78 * a3;
  sub_802FD28((int)(v8 + 274), 3);
  byte_20001F0C = v9;
  dword_20001F08 = (int)(v8 + 274);
  sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
  byte_20001F0D = 0;
  byte_20001F0E = 0;
  sub_80404A6(0, byte_20001F04, 0);
  byte_20001F78 = *a2 + 25;
  byte_20001F79 = a2[1] + 9;
  byte_20001F7A = 102;
  dword_20001F08 = (int)(v8 + 277);
  sub_802FD28((int)(v8 + 277), 16);
  byte_20001F0C = v10;
  sub_803E4F4(0, a3, (unsigned __int8 *)byte_20001F04, byte_20001F7A, a5, a6);
  sub_803A65E((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0, (unsigned __int8)*a5, *a6);
  byte_20001F78 = *a2 - 120;
  byte_20001F79 = a2[1] + 9;
  byte_20001F7A = 24;
  byte_20001F0D = 2;
  byte_20001F04[0] = 7;
  sub_802FD28((int)(v8 + 293), 4);
  byte_20001F0C = v11;
  dword_20001F08 = (int)(v8 + 293);
  JUMPOUT(0x80438F0);
}


// Function: sub_8044718 @ 0x08044718
void __fastcall sub_8044718(int a1, int a2, _BYTE *a3, int a4, int a5, _BYTE *a6, char *a7)
{
  int v10; // r8
  int v11; // r4
  int v12; // r0
  char v13; // r0
  bool v14; // [sp+8h] [bp-30h] BYREF
  int v15; // [sp+10h] [bp-28h]

  v15 = a4;
  sub_80404A6(byte_20001F04, 0, &v14);
  byte_20001F78 = *a3 + 5;
  byte_20001F79 = a3[1] + 2;
  byte_20001F7A = -100;
  byte_20001F0D = 0;
  v10 = 25 * (unsigned __int8)v15;
  v11 = a1 + v10;
  if ( a2 == 1 )
  {
    if ( byte_20001F04[0] == 7
      && *((_BYTE *)&unk_805B75C + 5120 * *(unsigned __int8 *)(v11 + 11) + 20 * *(unsigned __int8 *)(v11 + 10) + 2) )
    {
      byte_20001F04[0] = 6;
    }
    byte_20001F0C = (unsigned __int8)sub_803071C(*((unsigned __int8 **)&unk_805B75C
                                                 + 1280 * *(unsigned __int8 *)(v11 + 11)
                                                 + 5 * *(unsigned __int8 *)(v11 + 10)
                                                 + 2 * a5
                                                 + 2));
    v12 = *((_DWORD *)&unk_805B75C
          + 1280 * *(unsigned __int8 *)(v11 + 11)
          + 5 * *(unsigned __int8 *)(v11 + 10)
          + 2 * a5
          + 2);
  }
  else if ( a2 == 2 )
  {
    if ( byte_20001F04[0] == 7
      && byte_80559A4[0x2000 * *(unsigned __int8 *)(v11 + 11) + 7 + 32 * *(unsigned __int8 *)(v11 + 10)] )
    {
      byte_20001F04[0] = 6;
    }
    byte_20001F0C = (unsigned __int8)sub_803071C(*(unsigned __int8 **)&byte_80559A4[0x2000
                                                                                  * *(unsigned __int8 *)(v11 + 11)
                                                                                  + 16
                                                                                  + 32 * *(unsigned __int8 *)(v11 + 10)
                                                                                  + 8 * a5]);
    v12 = *(_DWORD *)&byte_80559A4[0x2000 * *(unsigned __int8 *)(v11 + 11)
                                 + 16
                                 + 32 * *(unsigned __int8 *)(v11 + 10)
                                 + 8 * a5];
  }
  else
  {
    if ( byte_20001F04[0] == 7
      && *((_BYTE *)&unk_8065844 + 3072 * *(unsigned __int8 *)(v11 + 11) + 12 * *(unsigned __int8 *)(v11 + 10) + 1) )
    {
      byte_20001F04[0] = 6;
    }
    byte_20001F0C = (unsigned __int8)sub_803071C(*((unsigned __int8 **)&unk_8065844
                                                 + 768 * *(unsigned __int8 *)(v11 + 11)
                                                 + 3 * *(unsigned __int8 *)(v11 + 10)
                                                 + a5
                                                 + 1));
    v12 = *((_DWORD *)&unk_8065844 + 768 * *(unsigned __int8 *)(v11 + 11) + 3 * *(unsigned __int8 *)(v11 + 10) + a5 + 1);
  }
  dword_20001F08 = v12;
  sub_803E4F4(0, (unsigned __int8)v15, (unsigned __int8 *)byte_20001F04, byte_20001F7A, a6, a7);
  sub_803A65E((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0, (unsigned __int8)*a6, *a7);
  byte_20001F78 = *a3 + 39;
  byte_20001F79 = a3[1] + 15;
  byte_20001F7A = 58;
  byte_20001F04[0] = 3;
  byte_20001F0D = 0;
  sub_802FD28((int)&dword_20001044 + v10 + 51, 8);
  byte_20001F0C = v13;
  dword_20001F08 = (int)&dword_20001044 + v10 + 51;
  sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
  JUMPOUT(0x8042058);
}


// Function: sub_80448D4 @ 0x080448D4
void __fastcall sub_80448D4(int a1, int a2, _BYTE *a3, int a4, int a5, _BYTE *a6, char *a7)
{
  int v9; // r10
  unsigned __int8 *v10; // r7
  int v11; // r0
  char *v12; // r8
  int v13; // r0
  int v14; // r10
  int v15; // r0
  int v16; // r7
  int v17; // r7
  char v18; // r0
  char v19; // r0
  char v20; // r1
  char v21; // r0
  char v22; // r0
  int v23; // r0
  char v24; // r0
  char *v25; // r7
  char v26; // r0
  char v27; // r0
  bool v28; // [sp+8h] [bp-30h] BYREF
  int v29; // [sp+Ch] [bp-2Ch]
  _BYTE *v30; // [sp+10h] [bp-28h]

  v29 = a2;
  v30 = a3;
  sub_80404A6(byte_20001F04, 0, &v28);
  byte_20001F78 = *v30 + 5;
  byte_20001F79 = v30[1] + 2;
  byte_20001F7A = -100;
  byte_20001F0D = 0;
  v9 = 25 * a4;
  v10 = (unsigned __int8 *)(a1 + 25 * a4);
  if ( (unsigned __int8)v29 == 1 )
  {
    if ( byte_20001F04[0] == 7 && *((_BYTE *)&unk_805B75C + 5120 * v10[11] + 20 * v10[10] + 2) )
      byte_20001F04[0] = 6;
    byte_20001F0C = (unsigned __int8)sub_803071C(*((unsigned __int8 **)&unk_805B75C
                                                 + 1280 * v10[11]
                                                 + 5 * v10[10]
                                                 + 2 * a5
                                                 + 2));
    v11 = *((_DWORD *)&unk_805B75C + 1280 * v10[11] + 5 * v10[10] + 2 * a5 + 2);
  }
  else if ( (unsigned __int8)v29 == 2 )
  {
    if ( byte_20001F04[0] == 7 && byte_80559A4[0x2000 * v10[11] + 7 + 32 * v10[10]] )
      byte_20001F04[0] = 6;
    byte_20001F0C = (unsigned __int8)sub_803071C(*(unsigned __int8 **)&byte_80559A4[0x2000 * v10[11]
                                                                                  + 16
                                                                                  + 32 * v10[10]
                                                                                  + 8 * a5]);
    v11 = *(_DWORD *)&byte_80559A4[0x2000 * v10[11] + 16 + 32 * v10[10] + 8 * a5];
  }
  else
  {
    if ( byte_20001F04[0] == 7 && *((_BYTE *)&unk_8065844 + 3072 * v10[11] + 12 * v10[10] + 1) )
      byte_20001F04[0] = 6;
    byte_20001F0C = (unsigned __int8)sub_803071C(*((unsigned __int8 **)&unk_8065844
                                                 + 768 * v10[11]
                                                 + 3 * v10[10]
                                                 + a5
                                                 + 1));
    v11 = *((_DWORD *)&unk_8065844 + 768 * v10[11] + 3 * v10[10] + a5 + 1);
  }
  dword_20001F08 = v11;
  sub_803E4F4(0, a4, (unsigned __int8 *)byte_20001F04, byte_20001F7A, a6, a7);
  sub_803A65E((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0, (unsigned __int8)*a6, *a7);
  byte_20001F78 = *v30 + 17;
  byte_20001F79 = v30[1] + 15;
  byte_20001F7A = -112;
  switch ( v10[12] )
  {
    case 0u:
      sub_80404A6(byte_20001F04, 0, &v28);
      if ( byte_20001F04[0] == 7 )
        byte_20001F04[0] = 6;
      byte_20001F0D = 2;
      goto LABEL_28;
    case 1u:
      sub_80404A6(0, byte_20001F04, 0);
      byte_20001F0D = 2;
      goto LABEL_28;
    case 2u:
      v12 = (char *)&dword_20001044 + v9;
      sub_802FD28((int)&dword_20001044 + v9 + 71, 2);
      v14 = sub_802FD88(7, (int)&dword_20001044 + v9 + 71, v13, 0, 0);
      sub_802FD28((int)(v12 + 52), 19);
      v16 = v15;
      sub_80404A6(0, byte_20001F04, 0);
      v17 = sub_802FD88((unsigned __int8)byte_20001F04[0], (int)(v12 + 52), v16, 0, 0);
      if ( v17 + v14 + 2 < 145 )
      {
        byte_20001F78 = *v30 + 17;
        byte_20001F7A = -114 - v17;
        byte_20001F04[0] = 7;
        byte_20001F0D = 2;
        sub_802FD28((int)(v12 + 71), 2);
        byte_20001F0C = v21;
        dword_20001F08 = (int)(v12 + 71);
        sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
        sub_80404A6(0, byte_20001F04, 0);
        v19 = *v30 - 95 - v17;
        v20 = 2;
      }
      else
      {
        byte_20001F7A = 12;
        byte_20001F04[0] = 7;
        byte_20001F0D = 0;
        sub_802FD28((int)(v12 + 71), 2);
        byte_20001F0C = v18;
        dword_20001F08 = (int)(v12 + 71);
        sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
        sub_80404A6(0, byte_20001F04, 0);
        v19 = *v30 + 31;
        LOBYTE(v17) = -126;
        v20 = 0;
      }
      byte_20001F7A = v17;
      byte_20001F78 = v19;
      byte_20001F0D = v20;
      sub_802FD28((int)(v12 + 52), 19);
      byte_20001F0C = v22;
      v23 = (int)(v12 + 52);
      goto LABEL_30;
    case 3u:
      byte_20001F0D = 2;
      byte_20001F04[0] = 7;
      sub_802FD28((int)&dword_20001044 + v9 + 52, 19);
      byte_20001F0C = v24;
      dword_20001F08 = (int)&dword_20001044 + v9 + 52;
      sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
      break;
    case 4u:
      byte_20001F78 = *v30 + 17;
      byte_20001F7A = 12;
      byte_20001F04[0] = 7;
      byte_20001F0D = 0;
      v25 = (char *)&dword_20001044 + v9;
      sub_802FD28((int)&dword_20001044 + v9 + 71, 2);
      byte_20001F0C = v26;
      dword_20001F08 = (int)&dword_20001044 + v9 + 71;
      sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
      sub_80404A6(0, byte_20001F04, 0);
      byte_20001F78 = *v30 + 31;
      byte_20001F7A = 126;
      byte_20001F0D = 0;
      goto LABEL_29;
    case 5u:
      sub_80404A6(byte_20001F04, 0, &v28);
      if ( byte_20001F04[0] == 7 )
        byte_20001F04[0] = 6;
LABEL_28:
      v25 = (char *)&dword_20001044 + v9;
LABEL_29:
      sub_802FD28((int)(v25 + 52), 19);
      byte_20001F0C = v27;
      v23 = (int)(v25 + 52);
LABEL_30:
      dword_20001F08 = v23;
      sub_803E4F4(4, a4, (unsigned __int8 *)byte_20001F04, byte_20001F7A, a6, a7);
      sub_803A65E((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0, (unsigned __int8)*a6, *a7);
      break;
    default:
      break;
  }
  JUMPOUT(0x8042058);
}


// Function: sub_8044C6A @ 0x08044C6A
void __fastcall sub_8044C6A(int a1, int a2, _BYTE *a3)
{
  bool v3; // [sp+8h] [bp-20h] BYREF

  byte_20001F78 = *a3 + 5;
  byte_20001F79 = a3[1] + 9;
  byte_20001F7A = -100;
  byte_20001F7B = 12;
  sub_80404A6(byte_20001F04, 0, &v3);
  if ( byte_20001F04[0] == 7 )
    byte_20001F04[0] = 6;
  JUMPOUT(0x8044CD6);
}


// Function: sub_8044CA8 @ 0x08044CA8
void __fastcall sub_8044CA8(int a1, int a2, _BYTE *a3, int a4, _BYTE *a5, char *a6)
{
  char *v7; // r9
  char v8; // r0

  byte_20001F78 = *a3 + 5;
  byte_20001F79 = a3[1] + 9;
  byte_20001F7A = -100;
  byte_20001F7B = 12;
  sub_80404A6(0, byte_20001F04, 0);
  byte_20001F0D = 0;
  v7 = (char *)&dword_20001044 + 25 * a4;
  sub_802FD28((int)(v7 + 51), 20);
  byte_20001F0C = v8;
  dword_20001F08 = (int)(v7 + 51);
  sub_803E4F4(0, a4, (unsigned __int8 *)byte_20001F04, byte_20001F7A, a5, a6);
  sub_803A65E((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0, (unsigned __int8)*a5, *a6);
}


// Function: sub_8044D1A @ 0x08044D1A
void __fastcall sub_8044D1A(int a1, int a2, _BYTE *a3, int a4, _BYTE *a5, char *a6)
{
  char *v8; // r10
  int v9; // r0
  char v10; // r0
  char v11; // r0
  char v12; // r0

  byte_20001F78 = *a3 + 5;
  byte_20001F79 = a3[1] + 9;
  byte_20001F7A = -100;
  byte_20001F7B = 12;
  byte_20001F0D = 0;
  v8 = (char *)&dword_20001044 + 78 * a4;
  v9 = (unsigned __int8)v8[274];
  if ( v8[274] )
  {
    if ( v9 == 1 )
    {
      byte_20001F04[0] = 7;
      sub_802FD28((int)(v8 + 275), 19);
      byte_20001F0C = v11;
      dword_20001F08 = (int)(v8 + 275);
      JUMPOUT(0x80438EE);
    }
    if ( v9 != 2 )
LABEL_9:
      JUMPOUT(0x80421CE);
  }
  else
  {
    byte_20001F7A = 12;
    byte_20001F04[0] = 7;
    sub_802FD28((int)(v8 + 294), 2);
    byte_20001F0C = v10;
    dword_20001F08 = (int)(v8 + 294);
    sub_803A5D4((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0);
    byte_20001F78 = *a3 + 19;
    byte_20001F7A = -118;
  }
  sub_80404A6(0, byte_20001F04, 0);
  sub_802FD28((int)(v8 + 275), 19);
  byte_20001F0C = v12;
  dword_20001F08 = (int)(v8 + 275);
  sub_803E4F4(0, a4, (unsigned __int8 *)byte_20001F04, byte_20001F7A, a5, a6);
  sub_803A65E((unsigned __int8 *)&byte_20001F78, (unsigned __int8 *)byte_20001F04, 0, (unsigned __int8)*a5, *a6);
  goto LABEL_9;
}


// Function: sub_8044E0C @ 0x08044E0C
char *sub_8044E0C()
{
  char *result; // r0

  sub_803310C((int)&unk_20001EC8, 20);
  sub_803310C((int)&unk_20001EDC, 20);
  sub_803310C((int)&unk_20001EF0, 20);
  byte_20001FB2 = 0;
  byte_20001FB3 = 0;
  result = &byte_20001FAC;
  byte_20001FAD = 0;
  byte_20001FAC = 1;
  return result;
}


// Function: sub_8044E3A @ 0x08044E3A
char *sub_8044E3A()
{
  char *result; // r0
  _BYTE *v1; // r0
  int v2; // r1
  _BYTE *v3; // r0
  __int16 v4; // [sp+0h] [bp-8h]
  int v5; // [sp+0h] [bp-8h]
  __int16 v6; // [sp+0h] [bp-8h]

  result = &byte_20001FAC;
  if ( byte_20001FAC )
  {
    HIBYTE(v4) = HIBYTE(word_20001F10) + 1;
    LOBYTE(v4) = word_20001F10 + 1;
    word_20001F10 = v4;
    HIBYTE(v4) = HIBYTE(word_20001F12) + 1;
    LOBYTE(v4) = word_20001F12 + 1;
    word_20001F12 = v4;
    HIBYTE(v4) = HIBYTE(word_20001F14) + 1;
    LOBYTE(v4) = word_20001F14 + 1;
    word_20001F14 = v4;
    HIBYTE(v4) = HIBYTE(word_20001F16) + 1;
    LOBYTE(v4) = word_20001F16 + 1;
    word_20001F16 = v4;
    v5 = (unsigned __int16)word_20001F18;
    *(_WORD *)((char *)&v5 + 1) = (unsigned __int8)(HIBYTE(word_20001F18) + 1);
    LOBYTE(v5) = word_20001F18 + 1;
    word_20001F18 = v5;
    if ( (++byte_20001FAD & 1) == 0 )
    {
      HIBYTE(v6) = HIBYTE(word_20001F88) + 1;
      LOBYTE(v6) = word_20001F88 + 1;
      word_20001F88 = v6;
      v5 = (unsigned __int16)word_20001F8A;
      *(_WORD *)((char *)&v5 + 1) = (unsigned __int8)(HIBYTE(word_20001F8A) + 1);
      LOBYTE(v5) = word_20001F8A + 1;
      word_20001F8A = v5;
      if ( (byte_20001FAD & 3) == 0 )
      {
        v1 = &unk_20001EB4;
        v2 = 4;
        do
        {
          ++*v1;
          v3 = v1 + 1;
          ++*v3++;
          ++*v3++;
          ++*v3++;
          ++*v3;
          v1 = v3 + 1;
          --v2;
        }
        while ( v2 );
      }
    }
    return (char *)v5;
  }
  return result;
}


// Function: sub_8044F64 @ 0x08044F64
char *sub_8044F64()
{
  unsigned int v0; // r6
  int v1; // r7
  char *result; // r0
  char v3; // r1
  unsigned __int8 *v4; // r2
  _BYTE *v5; // r3
  unsigned __int8 *v6; // r4
  unsigned __int8 *v7; // r5
  unsigned int v8; // r12
  int v9; // r7
  unsigned int v10; // r12

  if ( byte_20001FB2 )
    v0 = 125;
  else
    v0 = 62;
  v1 = 0;
  result = &byte_20001FB3;
  v3 = byte_20001FB3;
  v4 = (unsigned __int8 *)&unk_20001EB4;
  v5 = &unk_20001EDC;
  v6 = (unsigned __int8 *)&unk_20001EC8;
  v7 = (unsigned __int8 *)&unk_20001EF0;
  do
  {
    if ( *v4 >= v0 )
    {
      *v4 = 0;
      if ( *v5 )
      {
        --*v5;
      }
      else
      {
        v8 = *v6;
        if ( v8 < *v7 )
        {
          *v6 = v8 + 1;
          v3 = 1;
        }
      }
    }
    v9 = v1 + 1;
    if ( v4[1] >= v0 )
    {
      v4[1] = 0;
      if ( v5[1] )
      {
        --v5[1];
      }
      else
      {
        v10 = v6[1];
        if ( v10 < v7[1] )
        {
          v6[1] = v10 + 1;
          v3 = 1;
        }
      }
    }
    v1 = v9 + 1;
    v7 += 2;
    v6 += 2;
    v5 += 2;
    v4 += 2;
  }
  while ( v1 < 20 );
  byte_20001FB3 = v3;
  return result;
}


// Function: sub_8045006 @ 0x08045006
char __fastcall sub_8045006(char result)
{
  byte_20001FB2 = result;
  return result;
}


// Function: sub_804500C @ 0x0804500C
unsigned int __fastcall sub_804500C(unsigned int result, char a2, char a3)
{
  if ( result < 0x14 )
  {
    byte_20001EC8[result] = 0;
    byte_20001EDC[result] = a3;
    byte_20001EF0[result] = a2;
    byte_20001EB4[result] = 0;
  }
  return result;
}


// Function: sub_804502A @ 0x0804502A
unsigned int __fastcall sub_804502A(unsigned int result)
{
  if ( result < 0x14 )
  {
    byte_20001EC8[result] = -1;
    byte_20001EDC[result] = 0;
    byte_20001EF0[result] = 0;
    byte_20001EB4[result] = 0;
  }
  return result;
}


// Function: sub_8045044 @ 0x08045044
int __fastcall sub_8045044(unsigned int a1)
{
  int v1; // r1

  v1 = 0;
  if ( a1 < 0x14 )
    return (unsigned __int8)byte_20001EC8[a1];
  return v1;
}


// Function: sub_8045078 @ 0x08045078
char *sub_8045078()
{
  if ( (SYST_CSR & 0x10000) != 0 )
    sub_8033646();
  ++word_20001FAA;
  return sub_8044E3A();
}


// Function: sub_8045096 @ 0x08045096
int sub_8045096()
{
  int result; // r0

  SYST_CSR = 0;
  SYST_CVR = 0;
  sub_80450D0();
  SCB_SHPR3 = SCB_SHPR3 & 0xFFFFFF | 0xF0000000;
  sub_80450E4();
  SYST_RVR = 39319;
  result = 7;
  SYST_CSR = 7;
  return result;
}


// Function: sub_80450D0 @ 0x080450D0
int sub_80450D0()
{
  if ( !sub_8040E72() )
    sub_8040E7C(1);
  return 0;
}


// Function: sub_80450E4 @ 0x080450E4
int sub_80450E4()
{
  int v0; // r4
  unsigned int v1; // r5
  int v2; // r2

  v0 = 0;
  if ( sub_8040E72() == 1 )
  {
    v1 = sub_8040E86();
    sub_8040E7C(0);
    if ( !v1 && !(_BYTE)dword_20013440 && !HIBYTE(dword_20013440) && !HIBYTE(word_20013444) && byte_20013447 == 1 )
      return sub_8040C3C(0, HIBYTE(word_20013444), v2);
  }
  return v0;
}


// Function: sub_8057A24 @ 0x08057A24
void sub_8057A24()
{
  char v0; // r0
  unsigned __int8 v1[4]; // [sp+0h] [bp-18h] BYREF
  unsigned __int8 v2[4]; // [sp+4h] [bp-14h] BYREF
  void *v3; // [sp+8h] [bp-10h]
  char v4; // [sp+Ch] [bp-Ch]
  char v5; // [sp+Dh] [bp-Bh]
  char v6; // [sp+Eh] [bp-Ah]

  v1[0] = 0;
  v1[1] = 103;
  v1[2] = -56;
  v1[3] = 8;
  v2[0] = 2;
  sub_802FD28((int)&unk_200010E2, 20);
  v4 = v0;
  v3 = &unk_200010E2;
  v5 = 1;
  v6 = 0;
  if ( &unk_200010E2 )
    sub_803A8E2(v1, v2, 3);
  sub_803C10E();
}


// Function: sub_8057A7A @ 0x08057A7A
unsigned int sub_8057A7A()
{
  char v0; // r0
  int v1; // r2
  int v2; // r3
  int v3; // r6
  unsigned __int8 *v4; // r7
  unsigned __int8 *v5; // r8
  int *v6; // r9
  int *v7; // r10
  unsigned __int8 *v8; // r11
  int v9; // r1
  unsigned __int8 *v10; // r2
  int *v11; // r3
  int v12; // t1
  unsigned int result; // r0
  bool v14; // zf
  bool v15; // zf
  bool v16; // zf
  bool v17; // zf
  bool v18; // zf
  bool v19; // zf
  bool v20; // zf
  bool v21; // zf
  bool v22; // zf
  unsigned int v23; // r1
  unsigned int v24; // r0
  bool v25; // zf
  bool v26; // zf
  int v27; // [sp+0h] [bp-88h] BYREF
  int v28; // [sp+4h] [bp-84h] BYREF
  int v29; // [sp+8h] [bp-80h] BYREF
  unsigned __int8 v30; // [sp+Ch] [bp-7Ch] BYREF
  const char *v31; // [sp+10h] [bp-78h]
  char v32; // [sp+14h] [bp-74h]
  char v33; // [sp+15h] [bp-73h]
  char v34; // [sp+16h] [bp-72h]
  int v35; // [sp+18h] [bp-70h] BYREF
  int v36; // [sp+1Ch] [bp-6Ch] BYREF
  int v37; // [sp+20h] [bp-68h] BYREF
  _DWORD v38[3]; // [sp+24h] [bp-64h] BYREF
  _DWORD v39[3]; // [sp+30h] [bp-58h] BYREF
  char v40; // [sp+3Ch] [bp-4Ch] BYREF

  sub_802F0FA(0, 0x31u, 79);
  sub_802F0FA(0x30u, 0x31u, 79);
  sub_802F0FA(0x60u, 0x31u, 79);
  sub_802F0FA(0x90u, 0x31u, 79);
  sub_802F0FA(0x95u, 0x31u, 79);
  sub_802F0FA(0xC7u, 0x31u, 79);
  sub_802EEAC(0, 0x31u, 200);
  sub_802EEAC(0, 0x4Bu, 145);
  sub_802EEAC(0, 0x65u, 145);
  sub_802EEAC(0, 0x7Fu, 200);
  v30 = 3;
  v33 = 1;
  v34 = 0;
  LOWORD(v29) = 14593;
  strcpy((char *)&v29 + 2, "/");
  if ( byte_200010F6 )
  {
    v31 = (const char *)&unk_8057EFC;
    v32 = 3;
    sub_803A5D4((unsigned __int8 *)&v29, &v30, 0);
    qmemcpy(&v29, "19/", 3);
    v31 = (const char *)&unk_8057F18;
    v0 = 4;
  }
  else
  {
    v31 = (const char *)&unk_8057F00;
    v32 = 4;
    sub_803A5D4((unsigned __int8 *)&v29, &v30, 0);
    qmemcpy(&v29, "19/", 3);
    v31 = (const char *)&unk_8057EE4;
    v32 = 2;
    sub_803A5D4((unsigned __int8 *)&v29, &v30, 0);
    qmemcpy(&v29, "a9/", 3);
    v31 = (const char *)&unk_8057EE8;
    v32 = 2;
    sub_803A5D4((unsigned __int8 *)&v29, &v30, 0);
    LOWORD(v29) = 21249;
    BYTE2(v29) = 47;
    v31 = "6.25k";
    v32 = 5;
    sub_803A5D4((unsigned __int8 *)&v29, &v30, 0);
    qmemcpy(&v29, "1S/", 3);
    v31 = (const char *)&unk_8057EEC;
    v32 = 2;
    sub_803A5D4((unsigned __int8 *)&v29, &v30, 0);
    qmemcpy(&v29, "aS/", 3);
    v31 = (const char *)&unk_8057EF0;
    v32 = 3;
    sub_803A5D4((unsigned __int8 *)&v29, &v30, 0);
    LOWORD(v29) = 27905;
    BYTE2(v29) = 47;
    v31 = "12.5k";
    v32 = 5;
    sub_803A5D4((unsigned __int8 *)&v29, &v30, 0);
    qmemcpy(&v29, "1m/", 3);
    v31 = (const char *)&unk_8057EF4;
    v32 = 3;
    sub_803A5D4((unsigned __int8 *)&v29, &v30, 0);
    qmemcpy(&v29, "am/", 3);
    v31 = (const char *)&unk_8057EF8;
    v0 = 3;
  }
  v32 = v0;
  sub_803A5D4((unsigned __int8 *)&v29, &v30, 0);
  v28 = 1325805968;
  sub_803A884(&v28, 2u, (unsigned __int16)((unsigned __int8)byte_200010F6 + 1) | 0x100000000LL);
  v27 = 1328755093;
  sub_803A48C((unsigned __int8 *)&v27, 38, v1, v2);
  v39[0] = 422458263;
  v39[1] = 422465175;
  v39[2] = 355363223;
  ((void (*)(void))loc_80306A8)();
  v38[0] = 0;
  v38[1] = 0;
  v38[2] = 134528460;
  v37 = sub_8057F5C;
  v36 = *(_DWORD *)sub_8057F60;
  v35 = *(_DWORD *)sub_8057F64;
  v3 = 0;
  v4 = (unsigned __int8 *)&v35;
  v5 = (unsigned __int8 *)&v36;
  v6 = &v37;
  v7 = v38;
  v8 = (unsigned __int8 *)&v40;
  do
  {
    if ( *v4 == (unsigned __int8)byte_200010DB )
      v9 = 41;
    else
      v9 = 42;
    if ( *((_DWORD *)v8 + 1) )
      v10 = v8;
    else
      v10 = 0;
    if ( *v7 )
      v11 = v7;
    else
      v11 = 0;
    v12 = *v5++;
    v28 = v12;
    LOBYTE(v12) = *(_BYTE *)v6;
    v6 = (int *)((char *)v6 + 1);
    sub_803AA9A((unsigned __int8 *)&v39[v3++], v9, v10, v11, v12, v28);
    v8 += 12;
    ++v7;
    ++v4;
  }
  while ( v3 < 3 );
  result = (unsigned __int8)byte_200010F6;
  if ( !byte_200010F6 )
  {
    v14 = byte_200010DB == 51;
    if ( byte_200010DB != 51 )
      v14 = byte_200010F7 == 0;
    if ( v14 )
      sub_802FBE8(1u, 0x32u, 47, 25, 1);
    v15 = byte_200010DB == 52;
    if ( byte_200010DB != 52 )
      v15 = byte_200010F7 == 1;
    if ( v15 )
      sub_802FBE8(0x31u, 0x32u, 47, 25, 1);
    v16 = byte_200010DB == 53;
    if ( byte_200010DB != 53 )
      v16 = byte_200010F7 == 2;
    if ( v16 )
      sub_802FBE8(0x61u, 0x32u, 47, 25, 1);
    v17 = byte_200010DB == 54;
    if ( byte_200010DB != 54 )
      v17 = byte_200010F7 == 3;
    if ( v17 )
      sub_802FBE8(1u, 0x4Cu, 47, 25, 1);
    v18 = byte_200010DB == 55;
    if ( byte_200010DB != 55 )
      v18 = byte_200010F7 == 4;
    if ( v18 )
      sub_802FBE8(0x31u, 0x4Cu, 47, 25, 1);
    v19 = byte_200010DB == 56;
    if ( byte_200010DB != 56 )
      v19 = byte_200010F7 == 5;
    if ( v19 )
      sub_802FBE8(0x61u, 0x4Cu, 47, 25, 1);
    v20 = byte_200010DB == 57;
    if ( byte_200010DB != 57 )
      v20 = byte_200010F7 == 6;
    if ( v20 )
      sub_802FBE8(1u, 0x66u, 47, 25, 1);
    v21 = byte_200010DB == 58;
    if ( byte_200010DB != 58 )
      v21 = byte_200010F7 == 7;
    if ( v21 )
      sub_802FBE8(0x31u, 0x66u, 47, 25, 1);
    result = (unsigned __int8)byte_200010DB;
    v22 = byte_200010DB == 59;
    if ( byte_200010DB != 59 )
    {
      result = (unsigned __int8)byte_200010F7;
      v22 = byte_200010F7 == 8;
    }
    if ( !v22 )
      return result;
    v27 = 1;
    v23 = 102;
    v24 = 97;
    return sub_802FBE8(v24, v23, 47, 25, v27);
  }
  if ( byte_200010F6 == 1 )
  {
    v25 = byte_200010DB == 60;
    if ( byte_200010DB != 60 )
      v25 = byte_200010F7 == 9;
    if ( v25 )
      sub_802FBE8(1u, 0x32u, 47, 25, 1);
    result = (unsigned __int8)byte_200010DB;
    v26 = byte_200010DB == 61;
    if ( byte_200010DB != 61 )
    {
      result = (unsigned __int8)byte_200010F7;
      v26 = byte_200010F7 == 10;
    }
    if ( v26 )
    {
      v27 = 1;
      v23 = 50;
      v24 = 49;
      return sub_802FBE8(v24, v23, 47, 25, v27);
    }
  }
  return result;
}


// Function: sub_8057F5C @ 0x08057F5C
int __fastcall sub_8057F5C(int a1, int a2)
{
  return sub_8057F60(a1, a2, &STACK[0x2A8]);
}


// Function: sub_8057F60 @ 0x08057F60
int __fastcall sub_8057F60(int a1, int a2, int a3)
{
  int v3; // r4
  int v4; // r7

  return sub_8057F64(a1, a2, a3, *(char *)(v4 + v3));
}


// Function: sub_8057F64 @ 0x08057F64
int __fastcall sub_8057F64(int a1)
{
  return sub_8057F68(2 * a1);
}


// Function: sub_8057F68 @ 0x08057F68
unsigned int sub_8057F68()
{
  int v0; // r2
  int v1; // r3
  int v2; // r1
  unsigned int result; // r0
  unsigned int v4; // r0
  __int16 v5; // r2
  unsigned int v6; // r1
  int v7; // [sp+0h] [bp-28h] BYREF
  unsigned __int8 v8[4]; // [sp+8h] [bp-20h] BYREF
  unsigned __int8 v9[4]; // [sp+Ch] [bp-1Ch] BYREF
  const char *v10; // [sp+10h] [bp-18h]
  char v11; // [sp+14h] [bp-14h]
  char v12; // [sp+15h] [bp-13h]
  char v13; // [sp+16h] [bp-12h]
  void *v14; // [sp+18h] [bp-10h] BYREF
  int v15; // [sp+1Ch] [bp-Ch] BYREF

  sub_802F0FA(0, 0x31u, 79);
  sub_802F0FA(0x32u, 0x31u, 79);
  sub_802F0FA(0x63u, 0x31u, 79);
  sub_802F0FA(0x94u, 0x31u, 79);
  sub_802F0FA(0xC7u, 0x31u, 79);
  sub_802EEAC(0, 0x31u, 200);
  sub_802EEAC(0, 0x4Bu, 149);
  sub_802EEAC(0, 0x65u, 149);
  sub_802EEAC(0, 0x7Fu, 200);
  v9[0] = 3;
  v12 = 1;
  v13 = 0;
  v8[0] = 1;
  qmemcpy(&v8[1], "91", 2);
  v10 = (const char *)&unk_805830C;
  v11 = 3;
  sub_803A5D4(v8, v9, 0);
  qmemcpy(v8, "390", 3);
  v10 = (const char *)&unk_8058310;
  v11 = 2;
  sub_803A5D4(v8, v9, 0);
  qmemcpy(v8, "d90", 3);
  v10 = "RTTY";
  v11 = 4;
  sub_803A5D4(v8, v9, 0);
  v8[0] = 1;
  qmemcpy(&v8[1], "S1", 2);
  v10 = (const char *)&unk_80583C8;
  v11 = 2;
  sub_803A5D4(v8, v9, 0);
  qmemcpy(v8, "3S0", 3);
  v10 = (const char *)&unk_80583CC;
  v11 = 2;
  sub_803A5D4(v8, v9, 0);
  qmemcpy(v8, "dS0", 3);
  v10 = (const char *)&unk_80583D0;
  v11 = 3;
  sub_803A5D4(v8, v9, 0);
  v8[0] = 1;
  qmemcpy(&v8[1], "m1", 2);
  v10 = (const char *)&unk_80583D4;
  v11 = 2;
  sub_803A5D4(v8, v9, 0);
  if ( byte_200010F6 )
  {
    qmemcpy(v8, "dm0", 3);
    v10 = "DATA";
    v11 = 4;
    sub_803A5D4(v8, v9, 0);
  }
  v7 = 355363223;
  sub_803A48C((unsigned __int8 *)&v7, 42, v0, v1);
  v2 = 42;
  v15 = 355363223;
  v14 = &unk_804BDCC;
  if ( byte_200010DB == 59 )
    v2 = 41;
  sub_803AA9A((unsigned __int8 *)&v15, v2, 0, (int *)&v14, 14, 4);
  result = (unsigned __int8)byte_200010DB;
  if ( byte_200010DB == 51 )
  {
    v4 = 1;
    v7 = 1;
    v5 = 49;
    v6 = 50;
  }
  else
  {
    if ( byte_200010DB != 52 )
    {
      switch ( byte_200010DB )
      {
        case '5':
          v7 = 1;
          v5 = 48;
          v6 = 50;
          break;
        case '6':
          v4 = 1;
          v7 = 1;
          v5 = 49;
          v6 = 76;
          return sub_802FBE8(v4, v6, v5, 25, v7);
        case '7':
          v7 = 1;
          v5 = 48;
          v6 = 76;
          v4 = 51;
          return sub_802FBE8(v4, v6, v5, 25, v7);
        case '9':
          v7 = 1;
          v5 = 48;
          v6 = 76;
          break;
        case '8':
          v4 = 1;
          v7 = 1;
          v5 = 49;
          v6 = 102;
          return sub_802FBE8(v4, v6, v5, 25, v7);
        case ':':
          v7 = 1;
          v5 = 48;
          v6 = 102;
          break;
        default:
          return result;
      }
      v4 = 100;
      return sub_802FBE8(v4, v6, v5, 25, v7);
    }
    v7 = 1;
    v5 = 48;
    v6 = 50;
    v4 = 51;
  }
  return sub_802FBE8(v4, v6, v5, 25, v7);
}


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


// Function: sub_8058314 @ 0x08058314
void sub_8058314()
{
  char v0; // r0
  char v1; // r0
  char v2; // r0
  unsigned __int8 v3; // [sp+0h] [bp-20h] BYREF
  char v4; // [sp+1h] [bp-1Fh]
  __int16 v5; // [sp+2h] [bp-1Eh]
  unsigned __int8 v6[4]; // [sp+4h] [bp-1Ch] BYREF
  char *v7; // [sp+8h] [bp-18h]
  char v8; // [sp+Ch] [bp-14h]
  char v9; // [sp+Dh] [bp-13h]
  char v10; // [sp+Eh] [bp-12h]

  v3 = 0;
  v4 = 88;
  v5 = 2248;
  v6[0] = 1;
  sub_802FD28((int)&unk_200010E2, 20);
  v8 = v0;
  v7 = (char *)&unk_200010E2;
  v9 = 0;
  v10 = 0;
  sub_803A8E2(&v3, v6, 1);
  v6[0] = 1;
  v9 = 0;
  v10 = 0;
  v3 = 1;
  v4 = 90;
  v5 = 0;
  sub_802FD28((int)&byte_200010F6, 33);
  v8 = v1;
  v7 = &byte_200010F6;
  sub_803A5D4(&v3, v6, 0);
  v3 = 1;
  v4 = 102;
  v5 = 0;
  sub_802FD28((int)&unk_20001117, 33);
  v8 = v2;
  v7 = (char *)&unk_20001117;
  JUMPOUT(0x8058EC0);
}


// Function: sub_80583D8 @ 0x080583D8
void sub_80583D8()
{
  int v0; // r5
  char v1; // r0
  char v2; // r0
  char v3; // r0
  char v4; // r0
  int v5; // r2
  int v6; // r3
  char v7; // r0
  const char *v8; // r0
  char v9[4]; // [sp+0h] [bp-20h] BYREF
  unsigned __int8 v10[4]; // [sp+4h] [bp-1Ch] BYREF
  char *v11; // [sp+8h] [bp-18h]
  char v12; // [sp+Ch] [bp-14h]
  char v13; // [sp+Dh] [bp-13h]
  char v14; // [sp+Eh] [bp-12h]

  v0 = 0;
  v9[0] = 0;
  v9[1] = 88;
  v9[2] = -56;
  v9[3] = 8;
  v10[0] = 2;
  sub_802FD28((int)&unk_200010E2, 20);
  v12 = v1;
  v11 = (char *)&unk_200010E2;
  v13 = 0;
  v14 = 0;
  sub_803A8E2((unsigned __int8 *)v9, v10, 1);
  strcpy(v9, "+a\"");
  v10[0] = 2;
  sub_802FD28((int)&byte_200010F6, 4);
  v12 = v2;
  v11 = &byte_200010F6;
  v13 = 1;
  v14 = 0;
  sub_803A5D4((unsigned __int8 *)v9, v10, 0);
  strcpy(v9, "Sa\"");
  v10[0] = 2;
  sub_802FD28((int)&byte_200010FA, 4);
  v12 = v3;
  v11 = &byte_200010FA;
  v13 = 1;
  v14 = 0;
  sub_803A5D4((unsigned __int8 *)v9, v10, 0);
  strcpy(v9, "{a\"");
  v10[0] = 2;
  sub_802FD28((int)&byte_200010FE, 4);
  v12 = v4;
  v11 = &byte_200010FE;
  v13 = 1;
  v14 = 0;
  sub_803A5D4((unsigned __int8 *)v9, v10, 0);
  switch ( byte_20001102 )
  {
    case 1:
      v7 = 43;
      break;
    case 0:
      goto LABEL_10;
    case 3:
      v7 = 123;
      break;
    default:
      if ( (unsigned __int8)byte_20001102 >= 3u )
      {
LABEL_10:
        v9[0] = 0;
LABEL_11:
        qmemcpy(&v9[1], "a\"\n", 3);
        sub_803A48C((unsigned __int8 *)v9, v0, v5, v6);
        switch ( byte_20001103 )
        {
          case 0:
            v12 = 4;
            v8 = (const char *)&unk_80587A0;
            goto LABEL_19;
          case 1:
            v12 = 3;
            v8 = (const char *)&unk_8058798;
            goto LABEL_19;
          case 2:
            v12 = 5;
            v8 = "RTTY";
            goto LABEL_19;
          case 3:
            v12 = 3;
            v8 = (const char *)&unk_8058790;
            goto LABEL_19;
          case 4:
            v12 = 3;
            v8 = (const char *)&unk_8058794;
            goto LABEL_19;
          case 5:
            v12 = 4;
            v8 = (const char *)&unk_805879C;
            goto LABEL_19;
          case 6:
            v12 = 3;
            v8 = (const char *)&unk_805878C;
LABEL_19:
            v11 = (char *)v8;
            break;
          default:
            break;
        }
        v9[0] = -94;
        qmemcpy(&v9[1], "[$", 2);
        v10[0] = 2;
        v13 = 2;
        v14 = 0;
        JUMPOUT(0x805A2D6);
      }
      v7 = 83;
      break;
  }
  v9[0] = v7;
  v0 = 37;
  goto LABEL_11;
}


// Function: sub_80585AC @ 0x080585AC
__int64 sub_80585AC()
{
  char v0; // r0
  char v1; // r0
  char v2; // r0
  char v3; // r0
  char v4; // r0
  char v5; // r0
  char v6; // r0
  unsigned __int8 v8; // [sp+0h] [bp-20h] BYREF
  char v9; // [sp+1h] [bp-1Fh]
  char v10; // [sp+2h] [bp-1Eh]
  char v11; // [sp+3h] [bp-1Dh]
  unsigned __int8 v12[4]; // [sp+4h] [bp-1Ch] BYREF
  char *v13; // [sp+8h] [bp-18h]
  char v14; // [sp+Ch] [bp-14h]
  char v15; // [sp+Dh] [bp-13h]
  char v16; // [sp+Eh] [bp-12h]

  v8 = 0;
  v9 = 88;
  v10 = -56;
  v11 = 8;
  v12[0] = 2;
  sub_802FD28((int)&unk_200010E2, 20);
  v14 = v0;
  v13 = (char *)&unk_200010E2;
  v15 = 0;
  v16 = 0;
  if ( &unk_200010E2 )
    sub_803A8E2(&v8, v12, 1);
  sub_803C078(1u, 0x66u, (int)&unk_804BFF4, 0);
  v8 = 34;
  v9 = 101;
  v12[0] = 2;
  sub_802FD28((int)&byte_200010F6, 10);
  v14 = v1;
  v13 = &byte_200010F6;
  v15 = 0;
  sub_803A5D4(&v8, v12, 0);
  v8 = -103;
  v9 = 101;
  v10 = 18;
  sub_802FD28((int)&byte_20001101, 3);
  v14 = v2;
  v13 = &byte_20001101;
  v15 = 2;
  sub_803A5D4(&v8, v12, 0);
  v8 = -82;
  v9 = 101;
  sub_802FD28((int)&byte_20001104, 3);
  v14 = v3;
  v13 = &byte_20001104;
  v15 = 0;
  sub_803A5D4(&v8, v12, 0);
  v8 = 34;
  v9 = 115;
  v12[0] = 2;
  sub_802FD28((int)&byte_20001107, 10);
  v14 = v4;
  v13 = &byte_20001107;
  v15 = 0;
  sub_803A5D4(&v8, v12, 0);
  v8 = -103;
  v9 = 115;
  v10 = 18;
  sub_802FD28((int)&unk_20001112, 3);
  v14 = v5;
  v13 = (char *)&unk_20001112;
  v15 = 2;
  sub_803A5D4(&v8, v12, 0);
  v8 = -82;
  v9 = 115;
  sub_802FD28((int)&unk_20001115, 3);
  v14 = v6;
  v13 = (char *)&unk_20001115;
  v15 = 0;
  sub_803A5D4(&v8, v12, 0);
  v8 = 88;
  v9 = 102;
  v10 = 62;
  v11 = 7;
  sub_803A7F6(&v8, 0, (unsigned __int8)byte_20001100);
  v8 = 88;
  v9 = 116;
  v10 = 62;
  v11 = 7;
  return sub_803A7F6(&v8, 0, (unsigned __int8)byte_20001111);
}


// Function: sub_80587A8 @ 0x080587A8
unsigned int sub_80587A8()
{
  unsigned int v0; // r0
  int v1; // r2
  int v2; // r3
  _DWORD *v3; // r0
  int v4; // r2
  const char *v5; // r1
  int v6; // r0
  void *v7; // r1
  unsigned int result; // r0
  unsigned __int8 v9; // [sp+4h] [bp-4Ch] BYREF
  char v10; // [sp+5h] [bp-4Bh]
  char v11; // [sp+6h] [bp-4Ah]
  unsigned __int8 v12[4]; // [sp+8h] [bp-48h] BYREF
  char *v13; // [sp+Ch] [bp-44h]
  unsigned __int8 v14; // [sp+10h] [bp-40h]
  char v15; // [sp+11h] [bp-3Fh]
  char v16; // [sp+12h] [bp-3Eh]
  char v17; // [sp+14h] [bp-3Ch] BYREF
  char v18; // [sp+15h] [bp-3Bh] BYREF
  char v19; // [sp+16h] [bp-3Ah] BYREF
  char v20; // [sp+17h] [bp-39h] BYREF
  _BYTE v21[4]; // [sp+18h] [bp-38h] BYREF
  _DWORD v22[2]; // [sp+1Ch] [bp-34h] BYREF
  _BYTE v23[4]; // [sp+24h] [bp-2Ch] BYREF
  _BYTE v24[4]; // [sp+28h] [bp-28h] BYREF
  _BYTE v25[4]; // [sp+2Ch] [bp-24h] BYREF
  _BYTE v26[32]; // [sp+30h] [bp-20h] BYREF

  sub_8030648(v22, 5u);
  sub_803060C((int)v21, 3, 0x20u);
  sub_802EEAC(0, 0x58u, 200);
  v24[0] = byte_200010FC;
  v24[1] = byte_200010FD;
  v24[2] = byte_200010FE;
  v18 = byte_200010FF;
  sub_803C078(7u, 0x5Bu, 134409868, 0);
  v9 = 36;
  v10 = 91;
  v11 = 18;
  v12[0] = 2;
  v14 = 3;
  v13 = v24;
  sub_8030046(v24, 3);
  v15 = 2;
  v16 = 0;
  sub_803A5D4(&v9, v12, 0);
  v9 = 54;
  v10 = 91;
  v11 = 5;
  v12[0] = 2;
  v14 = 1;
  v13 = &v18;
  sub_8030046(&v18, 1);
  v15 = 0;
  v16 = 0;
  sub_803A5D4(&v9, v12, 0);
  v20 = byte_20001100;
  v25[0] = byte_20001101;
  v25[1] = byte_20001102;
  v25[2] = byte_20001103;
  v19 = byte_20001104;
  sub_803C078(7u, 0x66u, 134409876, 0);
  v9 = 30;
  v10 = 102;
  v11 = 5;
  v12[0] = 2;
  v14 = 1;
  v13 = &v20;
  sub_8030046(&v20, 1);
  v15 = 0;
  v16 = 0;
  sub_803A5D4(&v9, v12, 0);
  v9 = 36;
  v10 = 102;
  v11 = 18;
  v12[0] = 2;
  v14 = 3;
  v13 = v25;
  sub_8030046(v25, 3);
  v15 = 2;
  v16 = 0;
  sub_803A5D4(&v9, v12, 0);
  v9 = 54;
  v10 = 102;
  v11 = 5;
  v12[0] = 2;
  v14 = 1;
  v13 = &v19;
  sub_8030046(&v19, 1);
  v15 = 0;
  v16 = 0;
  sub_803A5D4(&v9, v12, 0);
  v0 = (unsigned __int8)byte_200010F7;
  v1 = v26[0] & 0x8F | (((v0 >> 6) & 1) << 6) | (32 * ((v0 >> 5) & 1)) | (16 * ((v0 >> 4) & 1));
  v26[0] = v26[0] & 0x8F | (((v0 & 0x40) != 0) << 6) | (32 * ((v0 & 0x20) != 0)) | (16 * ((v0 & 0x10) != 0));
  v26[1] = byte_200010F8;
  v26[2] = byte_200010F9;
  v26[3] = byte_200010FA;
  v26[4] = byte_200010FB;
  v26[0] = v26[0] & 0x7F | ((byte_200010F7 < 0) << 7);
  v9 = 99;
  v10 = 110;
  sub_803ADA8(&v9, v26, v1, v2);
  switch ( (unsigned __int8)byte_200010F6 >> 5 )
  {
    case 0:
      v3 = &loc_8058C84;
      goto LABEL_9;
    case 1:
      v4 = 5;
      v5 = "SSBD";
      goto LABEL_11;
    case 2:
      v4 = 3;
      v5 = (const char *)&loc_8058C88;
      goto LABEL_11;
    case 3:
      v4 = 5;
      v5 = "RTTY";
      goto LABEL_11;
    case 4:
      v4 = 3;
      v5 = (const char *)&loc_8058C8C;
      goto LABEL_11;
    case 5:
      v4 = 3;
      v5 = (const char *)&loc_8058C90;
      goto LABEL_11;
    case 6:
      v3 = &loc_8058C94;
LABEL_9:
      v22[0] = *v3;
      goto LABEL_12;
    default:
      v4 = 3;
      v5 = (const char *)&loc_8058C98;
LABEL_11:
      ((void (__fastcall *)(_DWORD *, const char *, int))loc_80306A8)(v22, v5, v4);
LABEL_12:
      v9 = -120;
      v10 = 91;
      v11 = 24;
      v15 = 2;
      v14 = (unsigned __int8)sub_803071C((unsigned __int8 *)v22);
      v13 = (char *)v22;
      v12[0] = 2;
      sub_803A5D4(&v9, v12, 0);
      v9 = -96;
      v10 = 91;
      v11 = 12;
      v15 = 0;
      v12[0] = 2;
      v6 = ((unsigned __int8)byte_200010F6 >> 3) & 3;
      switch ( v6 )
      {
        case 1:
          v7 = &loc_8058C9C;
          break;
        case 0:
          goto LABEL_19;
        case 3:
          v7 = &loc_8058CA4;
          break;
        default:
          v7 = &loc_8058CA0;
          break;
      }
      ((void (__fastcall *)(_BYTE *, void *, int))loc_80306A8)(v21, v7, 3);
      v13 = v21;
      sub_803A5D4(&v9, v12, 0);
LABEL_19:
      v23[0] = byte_20001105;
      v23[1] = byte_20001106;
      v23[2] = byte_20001107;
      v17 = byte_20001108;
      sub_803C078(7u, 0x5Bu, 134409868, 0);
      v9 = -117;
      v10 = 102;
      v11 = 18;
      v12[0] = 2;
      v14 = 3;
      v13 = v23;
      sub_8030046(v23, 3);
      v15 = 2;
      v16 = 0;
      sub_803A5D4(&v9, v12, 0);
      v9 = -99;
      v10 = 102;
      v11 = 0;
      v12[0] = 2;
      v14 = 1;
      v13 = &v17;
      sub_8030046(&v17, 1);
      v15 = 0;
      v16 = 0;
      sub_803A5D4(&v9, v12, 0);
      sub_802EE58((unsigned __int8 *)0xAD, 0x65u);
      sub_803C10E();
      result = (unsigned __int8)byte_200010F7 << 25;
      if ( (byte_200010F7 & 0x40) != 0 )
        return sub_802FBE8(0x8Bu, 0x66u, 25, 9, 1);
      return result;
  }
}


// Function: sub_8058B68 @ 0x08058B68
void sub_8058B68()
{
  char v0; // r0
  int v1; // r0
  char v2; // r0
  char v3; // r0
  char v4[4]; // [sp+24h] [bp-1Ch] BYREF
  unsigned __int8 v5; // [sp+28h] [bp-18h] BYREF
  char *v6; // [sp+2Ch] [bp-14h]
  char v7; // [sp+30h] [bp-10h]
  char v8; // [sp+31h] [bp-Fh]
  char v9; // [sp+32h] [bp-Eh]

  v4[0] = 0;
  v4[1] = 88;
  v4[2] = -56;
  v4[3] = 8;
  v5 = 2;
  sub_802FD28((int)&unk_200010E2, 20);
  v7 = v0;
  v6 = (char *)&unk_200010E2;
  v8 = 0;
  v9 = 0;
  sub_803A8E2((unsigned __int8 *)v4, &v5, 1);
  sub_802FD28((int)&unk_200010E2, 20);
  v4[0] = sub_802FD88(2, (int)&unk_200010E2, v1, 0, 0) + 6;
  strcpy(&v4[1], "Zn");
  v5 = 2;
  sub_802FD28((int)&byte_200010F6, 20);
  v7 = v2;
  v6 = &byte_200010F6;
  v8 = 0;
  v9 = 0;
  sub_803A5D4((unsigned __int8 *)v4, &v5, 0);
  if ( byte_2000110A )
  {
    v4[0] = 88;
    v4[1] = 102;
    v4[2] = 62;
    v4[3] = 7;
    sub_803A7F6((unsigned __int8 *)v4, 0, (unsigned __int8)byte_2000110B);
  }
  strcpy(v4, "teP");
  v5 = 2;
  sub_802FD28((int)&unk_2000110C, 10);
  v7 = v3;
  v6 = (char *)&unk_2000110C;
  v8 = 2;
  v9 = 0;
  sub_803A5D4((unsigned __int8 *)v4, &v5, 0);
  sub_803C10E();
}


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


// Function: sub_8058FD8 @ 0x08058FD8
unsigned __int8 *sub_8058FD8()
{
  char v0; // r0
  int v1; // r0
  int v2; // r2
  int v3; // r3
  int v4; // r3
  char v5; // r0
  int v6; // r1
  unsigned __int8 v8; // [sp+Ch] [bp-24h] BYREF
  char v9[7]; // [sp+Dh] [bp-23h] BYREF
  char *v10; // [sp+14h] [bp-1Ch]
  char v11; // [sp+18h] [bp-18h]
  char v12; // [sp+19h] [bp-17h]
  char v13; // [sp+1Ah] [bp-16h]
  void *v14; // [sp+1Ch] [bp-14h] BYREF

  v8 = 0;
  v9[0] = 88;
  v9[1] = -56;
  v9[2] = 8;
  v9[3] = 2;
  sub_802FD28((int)&unk_200010E2, 20);
  v11 = v0;
  v10 = (char *)&unk_200010E2;
  v12 = 0;
  v13 = 0;
  sub_803A8E2(&v8, (unsigned __int8 *)&v9[3], 1);
  sub_803E128();
  v8 = -93;
  strcpy(v9, "[\"");
  v9[3] = 2;
  v12 = 1;
  v13 = 0;
  sub_802FD28((int)"STEP", 5);
  v11 = v1;
  v10 = "STEP";
  sub_8030046("STEP", v1);
  sub_803A5D4(&v8, (unsigned __int8 *)&v9[3], 0);
  v8 = -87;
  v9[0] = 101;
  v9[1] = 23;
  v9[2] = 0;
  v9[3] = 2;
  v12 = 2;
  v13 = 0;
  v11 = 4;
  v10 = &byte_200010FB;
  sub_8030046(&byte_200010FB, 4);
  sub_803A5D4(&v8, (unsigned __int8 *)&v9[3], 0);
  v9[1] = 38;
  v9[2] = 15;
  if ( byte_200010DB == 51 )
  {
    v8 = 1;
    v9[0] = 113;
    sub_803A48C(&v8, 41, v2, v3);
    v8 = 11;
    v9[0] = 116;
    if ( byte_200010F6 )
      v14 = &unk_804C170;
    else
      v14 = &unk_804C168;
    sub_803A74A(&v8, (int *)&v14, 1, v4);
  }
  else if ( byte_200010F6 )
  {
    sub_803C0DE(1u, 0x71u, 0x26u, 0xFu, (int)&unk_804C170, 10, 3);
  }
  else
  {
    sub_803C0DE(1u, 0x71u, 0x26u, 0xFu, (int)&unk_804C168, 10, 3);
  }
  v8 = -95;
  v9[0] = 113;
  v9[3] = 2;
  v12 = 1;
  v13 = 0;
  sub_802FD28((int)&unk_200010D6, 5);
  v11 = v5;
  v10 = (char *)&unk_200010D6;
  if ( byte_200010DB == 55 )
    v6 = 41;
  else
    v6 = 42;
  return sub_803AA9A(&v8, v6, (unsigned __int8 *)&v9[3], 0, 0, 0);
}


// Function: sub_8059194 @ 0x08059194
__int64 __fastcall sub_8059194(int a1, int a2, int a3, int a4)
{
  int v4; // r3
  int v5; // r3
  int v6; // r3
  int v7; // r3
  int v8; // r3
  int v9; // r3
  _QWORD v11[2]; // [sp+0h] [bp-10h] BYREF

  *(_WORD *)((char *)v11 + 3) = HIBYTE(a3);
  HIWORD(v11[0]) = HIWORD(a4);
  BYTE5(v11[0]) = 69;
  LOWORD(v11[0]) = word_200010F7;
  BYTE2(v11[0]) = byte_200010F6;
  sub_803B494((unsigned __int8 *)v11 + 4, (unsigned __int8 *)v11, 0, a4);
  WORD2(v11[0]) = 28160;
  LOWORD(v11[0]) = word_200010FD;
  BYTE2(v11[0]) = 0;
  sub_803B494((unsigned __int8 *)v11 + 4, (unsigned __int8 *)v11, 1, v4);
  WORD2(v11[0]) = 23040;
  LOWORD(v11[0]) = word_200010F9;
  BYTE2(v11[0]) = 0;
  sub_803B494((unsigned __int8 *)v11 + 4, (unsigned __int8 *)v11, 2, v5);
  WORD2(v11[0]) = 24832;
  LOWORD(v11[0]) = word_200010FB;
  BYTE2(v11[0]) = 0;
  sub_803B494((unsigned __int8 *)v11 + 4, (unsigned __int8 *)v11, 3, v6);
  WORD2(v11[0]) = 30976;
  LOWORD(v11[0]) = word_200010FF;
  BYTE2(v11[0]) = 0;
  sub_803B494((unsigned __int8 *)v11 + 4, (unsigned __int8 *)v11, 4, v7);
  WORD2(v11[0]) = 22528;
  LOWORD(v11[0]) = (unsigned __int8)byte_20001101;
  BYTE2(v11[0]) = 0;
  sub_803B494((unsigned __int8 *)v11 + 4, (unsigned __int8 *)v11, 5, v8);
  WORD2(v11[0]) = 27648;
  LOWORD(v11[0]) = (unsigned __int8)byte_20001102;
  BYTE2(v11[0]) = 0;
  sub_803B494((unsigned __int8 *)v11 + 4, (unsigned __int8 *)v11, 6, v9);
  return v11[0];
}


// Function: sub_80592D0 @ 0x080592D0
void sub_80592D0()
{
  int v0; // r5
  int v1; // r2
  int v2; // r3
  int v3; // r2
  int v4; // r3
  int v5; // r0
  int v6; // r2
  int v7; // r3
  int v8; // r2
  int v9; // r3
  int v10; // r6
  unsigned __int8 *v11; // r7
  char *v12; // r10
  unsigned int v13; // r0
  char v14; // r11
  bool v15; // zf
  unsigned __int8 v16; // r0
  void *v17; // r0
  int v18; // r0
  int v19; // r0
  int v20; // r3
  _DWORD *v21; // r6
  int v22; // r7
  unsigned __int8 v23; // r0
  _DWORD *v24; // r6
  int v25; // r7
  unsigned __int8 v26; // r0
  char v27; // r0
  int v28; // r3
  char v29; // r0
  int v30; // r3
  char v31; // r1
  int v32; // r6
  char v33; // r0
  unsigned __int8 v34; // r0
  char v35; // r0
  int v36; // r3
  char v37; // r0
  char v38; // r0
  char v39; // r0
  char v40; // r0
  int v41; // r6
  unsigned int v42; // r5
  int v43; // r2
  int v44; // r3
  unsigned int v45; // r0
  unsigned int v46; // r0
  char v47; // r0
  int v48; // r3
  char v49; // r0
  unsigned __int8 v50; // [sp+4h] [bp-30h] BYREF
  char v51; // [sp+5h] [bp-2Fh]
  unsigned __int8 v52; // [sp+6h] [bp-2Eh]
  char v53; // [sp+7h] [bp-2Dh]
  unsigned __int8 v54[4]; // [sp+8h] [bp-2Ch] BYREF
  void *v55; // [sp+Ch] [bp-28h] BYREF
  unsigned __int8 v56[4]; // [sp+10h] [bp-24h] BYREF
  _DWORD *v57; // [sp+14h] [bp-20h]
  unsigned __int8 v58; // [sp+18h] [bp-1Ch]
  char v59; // [sp+19h] [bp-1Bh]
  unsigned __int8 v60[4]; // [sp+1Ch] [bp-18h] BYREF
  int v61; // [sp+20h] [bp-14h]
  int v62; // [sp+24h] [bp-10h]
  _DWORD v63[3]; // [sp+28h] [bp-Ch] BYREF
  unsigned __int8 v64[4]; // [sp+34h] [bp+0h] BYREF
  unsigned __int8 v65[69]; // [sp+38h] [bp+4h] BYREF
  unsigned __int8 v66[4]; // [sp+7Dh] [bp+49h] BYREF
  unsigned __int8 v67; // [sp+81h] [bp+4Dh] BYREF
  _BYTE v68[74]; // [sp+82h] [bp+4Eh] BYREF

  v63[0] = *(_DWORD *)sub_8059958;
  v63[1] = loc_805995C;
  v63[2] = loc_8059960;
  v54[0] = 0;
  if ( byte_200010E1 )
  {
    v0 = 1;
    v66[0] = 0;
    v66[1] = 35;
    v66[2] = -56;
    v66[3] = 77;
    sub_803A48C(v66, 38, *(int *)sub_8059958, loc_805995C);
    v67 = -116;
    qmemcpy(v68, "#<%", 3);
    sub_803A48C(&v67, 38, v6, v7);
    v67 = -116;
    qmemcpy(v68, "G<)", 3);
    sub_803A48C(&v67, 38, v8, v9);
    v68[67] = 8;
    v5 = 0;
  }
  else
  {
    v0 = 0;
    v64[0] = 0;
    v64[1] = 88;
    v64[2] = -56;
    v64[3] = 24;
    sub_803A48C(v64, 38, *(int *)sub_8059958, loc_805995C);
    v65[0] = -116;
    v65[1] = 88;
    v65[2] = 60;
    v65[3] = 24;
    sub_803A48C(v65, 38, v1, v2);
    v65[68] = 2;
    v5 = 1;
  }
  v62 = v5;
  v10 = 0;
  v61 = 73 * v0;
  v11 = &v64[73 * v0];
  if ( v11[72] )
  {
    do
    {
      v12 = (char *)&dword_20001044 + v10;
      v13 = *((unsigned __int8 *)&dword_20001044 + v10 + 179);
      if ( v13 < 8 )
      {
        v14 = 9 * v10;
        v15 = *((unsigned __int8 *)&dword_20001044 + 22 * v13 + 274) == 255;
        v16 = v64[v61];
        if ( v15 )
        {
          v50 = v16 + 2;
          v51 = v62 + v11[1] + v14 + 2;
          v52 = v11[2];
          v53 = v11[3];
          if ( *((_BYTE *)&dword_20001044 + 22 * (unsigned __int8)v12[179] + 275) == 82 )
            v17 = &unk_804C2B4;
          else
            v17 = &unk_804C2BC;
          v55 = v17;
          sub_803A74A(&v50, (int *)&v55, 0, v4);
          v50 = v64[v61] + 19;
          v51 = v62 + v11[1] + v14 + 3;
          v52 = 120;
          v53 = 7;
          v56[0] = 1;
          v59 = 0;
          v57 = (_DWORD *)((char *)&dword_20001044 + 22 * (unsigned __int8)v12[179] + 276);
          sub_802FD28((int)v57, 20);
          sub_802FD88(v56[0], (int)v57, v18, v52, (int)v54);
          v58 = v54[0];
          v54[0] = 20;
        }
        else
        {
          v50 = v16 + 7;
          v51 = v62 + v11[1] + v14 + 3;
          v52 = -124;
          v53 = 7;
          v56[0] = 1;
          v59 = 0;
          v57 = (_DWORD *)((char *)&dword_20001044 + 22 * (unsigned __int8)v12[179] + 274);
          sub_802FD28((int)v57, 22);
          sub_802FD88(v56[0], (int)v57, v19, v52, (int)v54);
          v58 = v54[0];
          v54[0] = 22;
        }
        if ( byte_200010F6 < 0 && v10 == v11[72] - 1 )
        {
          if ( v58 )
          {
            if ( v58 >= (unsigned int)v54[0] )
              v58 = v54[0] - 1;
            sub_803A5D4(&v50, v56, 0);
          }
          v60[0] = -123;
          v60[1] = 103;
          v60[2] = 103;
          v60[3] = 7;
          v55 = &unk_804C2C4;
          sub_803A74A(v60, (int *)&v55, 0, v20);
        }
        else
        {
          sub_803A5D4(&v50, v56, 0);
        }
      }
      v10 = (unsigned __int8)(v10 + 1);
    }
    while ( v10 < v11[72] );
  }
  if ( !byte_200010E1 )
    goto LABEL_27;
  v50 = -114;
  v51 = 74;
  v52 = 12;
  v53 = 7;
  v56[0] = 1;
  v59 = 0;
  v21 = v63;
  v22 = 4;
  do
  {
    v57 = v21;
    sub_802FD28((int)v21, 3);
    v58 = v23;
    sub_803A5D4(&v50, v56, 0);
    v51 += 9;
    v21 = (_DWORD *)((char *)v21 + 3);
    --v22;
  }
  while ( v22 );
  v50 = -101;
  v51 = 74;
  v52 = 42;
  v24 = &dword_20001044;
  v25 = 4;
  do
  {
    v57 = (_DWORD *)((char *)v24 + 246);
    sub_802FD28((int)v24 + 246, 7);
    v58 = v26;
    sub_803A5D4(&v50, v56, 0);
    v51 += 9;
    v24 = (_DWORD *)((char *)v24 + 7);
    --v25;
  }
  while ( v25 );
  if ( !byte_200010E1 )
  {
LABEL_27:
    if ( (byte_200010F6 & 0x20) == 0 )
      goto LABEL_49;
  }
  if ( (byte_200010F6 & 0x20) != 0 )
  {
    v50 = -115;
    if ( byte_200010E1 )
      v27 = 92;
    else
      v27 = 89;
    v51 = v27;
    v52 = 58;
    v53 = 111 - v27;
    sub_803A48C(&v50, 22, v3, v4);
    v50 += 2;
    if ( byte_200010E1 )
      v29 = v51 + 1;
    else
      v29 = v51 + 3;
    v51 = v29;
    v52 = 54;
    v53 = 18;
    v55 = &unk_804C3D4;
    sub_803A74A(&v50, (int *)&v55, 0, v28);
    if ( (_BYTE)word_200010FF )
    {
      v50 = -109;
      if ( byte_200010E1 )
        v31 = 105;
      else
        v31 = 104;
      v51 = v31;
      v52 = 37;
      v53 = 3;
      LOBYTE(v32) = 0;
LABEL_41:
      ++v50;
      v55 = &unk_804CA40;
      sub_803A74A(&v50, (int *)&v55, 0, v30);
      while ( 1 )
      {
        v32 = (unsigned __int8)(v32 + 1);
        if ( (unsigned __int8)word_200010FF < v32 )
          break;
        if ( v32 < 36 )
          goto LABEL_41;
      }
    }
    v50 = -72;
    if ( byte_200010E1 )
      v33 = 103;
    else
      v33 = 102;
    v51 = v33;
    v52 = 10;
    v53 = 5;
    v56[0] = 0;
    v59 = 2;
    v57 = (_DWORD *)((char *)&word_200010FF + 1);
    sub_802FD28((int)&word_200010FF + 1, 2);
    v58 = v34;
    sub_803A5D4(&v50, v56, 0);
  }
  if ( byte_200010E1 || (byte_200010F6 & 0x20) == 0 )
  {
LABEL_49:
    v50 = -114;
    if ( byte_200010E1 )
      v35 = 37;
    else
      v35 = 90;
    v51 = v35;
    v52 = 5;
    v53 = 29;
    v55 = &unk_804C310;
    sub_803A74A(&v50, (int *)&v55, 0, v4);
    if ( byte_20001102 < 0 )
    {
      v50 = -114;
      if ( byte_200010E1 )
        v37 = 37;
      else
        v37 = 90;
      v51 = v37;
      v52 = 3;
      v53 = 5;
      v55 = &unk_804C320;
      sub_803A74A(&v50, (int *)&v55, 0, v36);
    }
    if ( byte_200010E1 )
      v38 = 37;
    else
      v38 = 90;
    v51 = v38;
    v52 = 2;
    v53 = 5;
    v55 = &unk_804C318;
    if ( (byte_20001102 & 0x40) != 0 )
    {
      v50 = -110;
      sub_803A74A(&v50, (int *)&v55, 0, v36);
    }
    if ( (byte_20001102 & 0x20) != 0 )
    {
      v50 = -107;
      sub_803A74A(&v50, (int *)&v55, 0, v36);
    }
    if ( (byte_20001102 & 0x10) != 0 )
    {
      v50 = -104;
      sub_803A74A(&v50, (int *)&v55, 0, v36);
    }
    if ( byte_200010E1 )
      v39 = 37;
    else
      v39 = 90;
    v51 = v39;
    v52 = 2;
    v53 = 5;
    v55 = &unk_804C318;
    if ( (byte_20001102 & 8) != 0 )
    {
      v50 = -97;
      sub_803A74A(&v50, (int *)&v55, 0, v36);
    }
    if ( (byte_20001102 & 4) != 0 )
    {
      v50 = -94;
      sub_803A74A(&v50, (int *)&v55, 0, v36);
    }
    if ( (byte_20001102 & 2) != 0 )
    {
      v50 = -91;
      sub_803A74A(&v50, (int *)&v55, 0, v36);
    }
    if ( (byte_20001102 & 1) != 0 )
    {
      v50 = -88;
      if ( byte_200010E1 )
        v40 = 37;
      else
        v40 = 90;
      v51 = v40;
      v52 = 3;
      v53 = 5;
      v55 = &unk_804C328;
      sub_803A74A(&v50, (int *)&v55, 0, v36);
    }
    if ( v0 )
      v41 = 27;
    else
      v41 = 14;
    if ( v0 )
      v42 = 43;
    else
      v42 = 96;
    sub_803E606(144, v42, v41);
    if ( byte_20001138 )
    {
      if ( (unsigned __int8)byte_20001138 >= 0x36u )
        v45 = 197;
      else
        v45 = (unsigned __int8)(byte_20001138 - 112);
      sub_802F0FA(v45, v42, v41);
    }
    if ( byte_20001139 )
    {
      if ( (unsigned __int8)byte_20001139 >= 0x36u )
        v46 = 197;
      else
        v46 = (unsigned __int8)(byte_20001139 - 112);
      sub_802F0FA(v46, v42, v41);
    }
    if ( (byte_200010F6 & 0x40) != 0 )
    {
      v50 = -74;
      if ( byte_200010E1 )
        v47 = 36;
      else
        v47 = 89;
      v51 = v47;
      v52 = 16;
      v53 = 9;
      sub_803A48C(&v50, 22, v43, v44);
      v50 = -73;
      if ( byte_200010E1 )
        v49 = 37;
      else
        v49 = 90;
      v51 = v49;
      v52 = 15;
      v53 = 7;
      v55 = &unk_804C2DC;
      sub_803A74A(&v50, (int *)&v55, 0, v48);
    }
  }
  sub_803C10E();
}


// Function: sub_8059958 @ 0x08059958
int __fastcall sub_8059958(int a1, int a2)
{
  int v2; // r7

  return sub_8059964(a1, a2, v2);
}


// Function: sub_8059964 @ 0x08059964
unsigned __int8 *sub_8059964()
{
  char v0; // r0
  int v1; // r0
  int v2; // r2
  int v3; // r3
  _DWORD *v4; // r5
  unsigned __int8 v5; // r11
  int v6; // r7
  int v7; // r0
  int v8; // r5
  _DWORD *v9; // r11
  unsigned __int8 v10; // r7
  bool v11; // zf
  int v12; // r4
  int v13; // r10
  char v14; // r0
  int v15; // r3
  unsigned __int8 *result; // r0
  unsigned __int8 v17; // r0
  char v18; // r0
  unsigned __int8 v19; // [sp+8h] [bp-40h] BYREF
  char v20[7]; // [sp+9h] [bp-3Fh] BYREF
  unsigned __int8 v21[4]; // [sp+10h] [bp-38h] BYREF
  void *v22; // [sp+14h] [bp-34h]
  char v23; // [sp+18h] [bp-30h]
  char v24; // [sp+19h] [bp-2Fh]
  char v25; // [sp+1Ah] [bp-2Eh]
  int v26[11]; // [sp+1Ch] [bp-2Ch] BYREF

  v20[3] = 0;
  v19 = 0;
  v20[0] = 88;
  *(_WORD *)&v20[1] = 2248;
  v21[0] = 2;
  v24 = 0;
  v25 = 0;
  sub_802FD28((int)&unk_200010E2, 20);
  v23 = v0;
  v22 = &unk_200010E2;
  sub_803A8E2(&v19, v21, 1);
  v19 = -80;
  v20[0] = 89;
  *(_WORD *)&v20[1] = 2584;
  v21[0] = 2;
  v24 = 2;
  v23 = 4;
  v22 = &unk_200011EF;
  sub_803A5D4(&v19, v21, 0);
  if ( byte_20001156 )
  {
    v19 = 0;
    v20[0] = 101;
    *(_WORD *)&v20[1] = 2760;
    v21[0] = 2;
    v24 = 0;
    v22 = &unk_200011A3;
    sub_802FD28((int)&unk_200011A3, 73);
    sub_802FD88(v21[0], (int)v22, v1, (unsigned __int8)v20[1], (int)&v20[3]);
    v23 = v20[3];
    sub_803A5D4(&v19, v21, 0);
  }
  else
  {
    qmemcpy(v20, "e&\n", 3);
    v21[0] = 2;
    v24 = 1;
    v4 = &dword_20001044;
    v5 = 1;
    v6 = 4;
    do
    {
      v19 = v5;
      v22 = (char *)v4 + 275;
      sub_802FD28((int)v4 + 275, 19);
      sub_802FD88(v21[0], (int)v22, v7, (unsigned __int8)v20[1], (int)&v20[3]);
      v23 = v20[3];
      sub_803A5D4(&v19, v21, 0);
      v5 += 40;
      v4 = (_DWORD *)((char *)v4 + 19);
      --v6;
    }
    while ( v6 );
  }
  v21[0] = 2;
  v24 = 1;
  v25 = 0;
  v8 = 0;
  v9 = &dword_20001044;
  v10 = 1;
  do
  {
    v11 = v8 + 51 == (unsigned __int8)byte_200010DB;
    if ( v8 + 51 != (unsigned __int8)byte_200010DB )
      v11 = v8 + 1 == (unsigned __int8)byte_200011EE;
    if ( v11 )
      v12 = 41;
    else
      v12 = 42;
    v13 = v8 + 1;
    v19 = v10;
    if ( v8 + 1 == (unsigned __int8)byte_200011EC )
    {
      v20[0] = 113;
      *(_WORD *)&v20[1] = 3878;
      sub_803A48C(&v19, v12, v2, v3);
      v19 = v10 + 9;
      v20[0] = 116;
      *(_WORD *)&v20[1] = 14;
      sub_802FD28((int)v9 + 126, 5);
      v23 = v14;
      v22 = (char *)v9 + 126;
      sub_803A5D4(&v19, v21, 1);
      v19 = v10 + 28;
      strcpy(v20, "t");
      v20[2] = 0;
      v26[0] = (int)&unk_804C25C;
      sub_803A74A(&v19, v26, 1, v15);
      result = (unsigned __int8 *)(unsigned __int8)byte_200011ED;
      if ( v13 != (unsigned __int8)byte_200011ED )
        goto LABEL_17;
      v17 = v10 + 7;
    }
    else
    {
      v20[0] = 113;
      *(_WORD *)&v20[1] = 3878;
      sub_802FD28((int)v9 + 126, 5);
      v23 = v18;
      v22 = (char *)v9 + 126;
      sub_803AA9A(&v19, v12, v21, 0, 0, 0);
      result = (unsigned __int8 *)(unsigned __int8)byte_200011ED;
      if ( v13 != (unsigned __int8)byte_200011ED )
        goto LABEL_17;
      v17 = v19 + 10;
    }
    v19 = v17;
    strcpy(v20, "t");
    v20[2] = 0;
    v26[0] = (int)&unk_804C264;
    result = sub_803A74A(&v19, v26, 1, v3);
LABEL_17:
    ++v8;
    v10 += 40;
    v9 = (_DWORD *)((char *)v9 + 5);
  }
  while ( v8 < 5 );
  return result;
}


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


// Function: sub_8059DDC @ 0x08059DDC
unsigned __int8 *sub_8059DDC()
{
  char v0; // r0
  char v1; // r0
  int v2; // r3
  int v3; // r6
  _DWORD *v4; // r7
  unsigned __int8 v5; // r4
  __int16 v6; // r3
  int v7; // r2
  int v8; // r3
  int v9; // r3
  int v10; // r3
  int v11; // r5
  char *v12; // r6
  unsigned __int8 v13; // r7
  int v14; // r4
  char v15; // r0
  unsigned __int8 *result; // r0
  unsigned __int8 v17; // [sp+Ch] [bp-34h] BYREF
  char v18; // [sp+Dh] [bp-33h]
  __int16 v19; // [sp+Eh] [bp-32h]
  void *v20; // [sp+10h] [bp-30h] BYREF
  unsigned __int8 v21[4]; // [sp+14h] [bp-2Ch] BYREF
  char *v22; // [sp+18h] [bp-28h]
  char v23; // [sp+1Ch] [bp-24h]
  char v24; // [sp+1Dh] [bp-23h]
  char v25; // [sp+1Eh] [bp-22h]

  v17 = 0;
  v18 = 88;
  v19 = 2248;
  v21[0] = 2;
  sub_802FD28((int)&unk_200010E2, 20);
  v23 = v0;
  v22 = (char *)&unk_200010E2;
  v24 = 0;
  v25 = 0;
  sub_803A8E2(&v17, v21, 1);
  v17 = -84;
  v18 = 101;
  LOBYTE(v19) = 20;
  v21[0] = 2;
  v24 = 2;
  sub_802FD28((int)&word_200010F9 + 1, 4);
  v23 = v1;
  v22 = (char *)&word_200010F9 + 1;
  sub_803A5D4(&v17, v21, 0);
  if ( HIBYTE(word_200010F7) )
  {
    v17 = 34;
    v18 = 106;
    v19 = 0;
    v20 = &unk_804C204;
    sub_803A74A(&v17, (int *)&v20, 0, v2);
  }
  if ( (_BYTE)word_200010F9 )
  {
    v17 = -93;
    v18 = 106;
    v19 = 0;
    v20 = &unk_804C20C;
    sub_803A74A(&v17, (int *)&v20, 0, v2);
  }
  v17 = 39;
  v18 = 106;
  v19 = 0;
  v20 = &unk_804C1F4;
  sub_803A74A(&v17, (int *)&v20, 0, v2);
  LOBYTE(v19) = 2;
  v3 = 0;
  v4 = &dword_20001044;
  v5 = 39;
  do
  {
    v17 = v5;
    v6 = *((unsigned __int8 *)v4 + 186);
    v18 = 106 - v6;
    HIBYTE(v19) = v6;
    sub_802FBE8(v5, (unsigned __int8)(106 - v6), (unsigned __int8)v19, v6, 0);
    if ( v3 + 1 == (unsigned __int8)word_200010F7 )
    {
      v17 = v5 - 2;
      v18 = 107;
      v19 = 774;
      v20 = &unk_804C21C;
      sub_803005E((unsigned __int8)(v5 - 2), 0x6Bu, 6, 3);
      sub_803A74A(&v17, (int *)&v20, 0, v9);
      v17 = v5;
      v18 = 106;
      v19 = 258;
      sub_802FBE8(v5, 0x6Au, 2, 1, 1);
    }
    ++v3;
    v5 += 2;
    v4 = (_DWORD *)((char *)v4 + 1);
  }
  while ( v3 < 61 );
  v19 = 3878;
  v21[0] = 2;
  v24 = 1;
  v25 = 0;
  if ( byte_200010DB == 51 )
  {
    v17 = 1;
    v18 = 113;
    v19 = 3878;
    sub_803A48C(&v17, 41, v7, v8);
    v17 = 11;
    v18 = 116;
    if ( byte_200010F6 )
      v20 = &unk_804C170;
    else
      v20 = &unk_804C168;
    sub_803A74A(&v17, (int *)&v20, 1, v10);
  }
  else if ( byte_200010F6 )
  {
    sub_803C0DE(1u, 0x71u, 0x26u, 0xFu, (int)&unk_804C170, 10, 3);
  }
  else
  {
    sub_803C0DE(1u, 0x71u, 0x26u, 0xFu, (int)&unk_804C168, 10, 3);
  }
  v11 = 1;
  v12 = (char *)&unk_20001049;
  v13 = 41;
  do
  {
    if ( v11 + 51 == (unsigned __int8)byte_200010DB )
      v14 = 41;
    else
      v14 = 42;
    v17 = v13;
    v18 = 113;
    v19 = 3878;
    sub_802FD28((int)(v12 + 126), 5);
    v23 = v15;
    v22 = v12 + 126;
    result = sub_803AA9A(&v17, v14, v21, 0, 0, 0);
    ++v11;
    v13 += 40;
    v12 += 5;
  }
  while ( v11 < 5 );
  return result;
}


// Function: sub_805A084 @ 0x0805A084
void sub_805A084()
{
  int v0; // r5
  char v1; // r0
  char v2; // r0
  char v3; // r0
  char v4; // r0
  char v5; // r0
  char v6; // r0
  char v7; // r0
  char v8; // r0
  char v9; // r0
  char v10; // r0
  char v11; // r0
  char v12; // r0
  char v13; // r0
  char v14; // r0
  char v15; // r0
  char v16; // r0
  char v17; // r0
  char v18; // r0
  unsigned __int8 v19; // [sp+0h] [bp-20h] BYREF
  char v20; // [sp+1h] [bp-1Fh]
  char v21; // [sp+2h] [bp-1Eh]
  char v22; // [sp+3h] [bp-1Dh]
  unsigned __int8 v23[4]; // [sp+4h] [bp-1Ch] BYREF
  char *v24; // [sp+8h] [bp-18h]
  char v25; // [sp+Ch] [bp-14h]
  char v26; // [sp+Dh] [bp-13h]
  char v27; // [sp+Eh] [bp-12h]

  v0 = (unsigned __int8)byte_200010E1;
  v19 = 0;
  if ( byte_200010E1 == 1 )
    v1 = 56;
  else
    v1 = 35;
  v20 = v1;
  v21 = -56;
  v22 = 8;
  v23[0] = 2;
  sub_802FD28((int)&unk_200010E2, 20);
  v25 = v2;
  v24 = (char *)&unk_200010E2;
  v26 = 0;
  v27 = 0;
  if ( &dword_20001044 != (_DWORD *)-158 )
    sub_803A8E2(&v19, v23, 1);
  v19 = 7;
  if ( v0 == 1 )
    v3 = 69;
  else
    v3 = 51;
  v20 = v3;
  v21 = 18;
  v23[0] = 1;
  v26 = 0;
  sub_802FD28((int)&byte_20001156, 4);
  v25 = v4;
  v24 = &byte_20001156;
  sub_803A5D4(&v19, v23, 0);
  v19 = 37;
  if ( v0 == 1 )
    v5 = 69;
  else
    v5 = 51;
  v20 = v5;
  v21 = -94;
  v23[0] = 1;
  v26 = 0;
  sub_802FD28((int)&byte_2000115A, 70);
  v25 = v6;
  v24 = &byte_2000115A;
  sub_803A5D4(&v19, v23, 0);
  v19 = 7;
  if ( v0 == 1 )
    v7 = 80;
  else
    v7 = 67;
  v20 = v7;
  v21 = 18;
  v23[0] = 1;
  v26 = 0;
  sub_802FD28((int)&unk_200011A0, 4);
  v25 = v8;
  v24 = (char *)&unk_200011A0;
  sub_803A5D4(&v19, v23, 0);
  v19 = 37;
  if ( v0 == 1 )
    v9 = 80;
  else
    v9 = 67;
  v20 = v9;
  v21 = -94;
  v23[0] = 1;
  v26 = 0;
  sub_802FD28((int)&unk_200011A4, 70);
  v25 = v10;
  v24 = (char *)&unk_200011A4;
  sub_803A5D4(&v19, v23, 0);
  v19 = 7;
  if ( v0 == 1 )
    v11 = 91;
  else
    v11 = 83;
  v20 = v11;
  v21 = 18;
  v23[0] = 1;
  v26 = 0;
  sub_802FD28((int)&unk_200011EA, 4);
  v25 = v12;
  v24 = (char *)&unk_200011EA;
  sub_803A5D4(&v19, v23, 0);
  v19 = 37;
  if ( v0 == 1 )
    v13 = 91;
  else
    v13 = 83;
  v20 = v13;
  v21 = -94;
  v23[0] = 1;
  v26 = 0;
  sub_802FD28((int)&byte_200011EE, 70);
  v25 = v14;
  v24 = &byte_200011EE;
  sub_803A5D4(&v19, v23, 0);
  v19 = 7;
  if ( v0 == 1 )
    v15 = 102;
  else
    v15 = 99;
  v20 = v15;
  v21 = 18;
  v23[0] = 1;
  v26 = 0;
  sub_802FD28((int)&unk_20001234, 4);
  v25 = v16;
  v24 = (char *)&unk_20001234;
  sub_803A5D4(&v19, v23, 0);
  v19 = 37;
  if ( v0 == 1 )
    v17 = 102;
  else
    v17 = 99;
  v20 = v17;
  v21 = -94;
  v23[0] = 1;
  v26 = 0;
  sub_802FD28((int)&unk_20001238, 70);
  v25 = v18;
  v24 = (char *)&unk_20001238;
  sub_803A5D4(&v19, v23, 0);
  sub_803C10E();
}


// Function: sub_805A2E8 @ 0x0805A2E8
void sub_805A2E8()
{
  char v0; // r0
  unsigned __int8 v1; // [sp+0h] [bp-20h] BYREF
  char v2; // [sp+1h] [bp-1Fh]
  char v3; // [sp+2h] [bp-1Eh]
  char v4; // [sp+3h] [bp-1Dh]
  unsigned __int8 v5[4]; // [sp+4h] [bp-1Ch] BYREF
  char *v6; // [sp+8h] [bp-18h]
  char v7; // [sp+Ch] [bp-14h]
  char v8; // [sp+Dh] [bp-13h]
  char v9; // [sp+Eh] [bp-12h]

  v1 = 0;
  v2 = 88;
  v3 = -56;
  v4 = 8;
  v5[0] = 2;
  sub_802FD28((int)&unk_200010E2, 20);
  v7 = v0;
  v6 = (char *)&unk_200010E2;
  v8 = 0;
  v9 = 0;
  if ( &unk_200010E2 )
    sub_803A8E2(&v1, v5, 1);
  v1 = 0;
  v2 = 101;
  v3 = -56;
  v8 = 0;
  v5[0] = 2;
  v7 = 24;
  v6 = &byte_200010F6;
  JUMPOUT(0x8058EC0);
}


// Function: sub_805A370 @ 0x0805A370
unsigned int sub_805A370()
{
  char v0; // r0
  _DWORD *v1; // r5
  unsigned __int8 v2; // r6
  int v3; // r7
  int v4; // r0
  int v5; // r5
  _DWORD *v6; // r6
  unsigned __int8 v7; // r7
  bool v8; // zf
  int v9; // r4
  char v10; // r0
  int v11; // r2
  int v12; // r3
  unsigned int result; // r0
  int v14; // r3
  int v15; // r3
  int v16; // r5
  bool v17; // cc
  char v18; // r0
  unsigned __int8 v19; // [sp+8h] [bp-30h] BYREF
  char v20; // [sp+9h] [bp-2Fh]
  __int16 v21; // [sp+Ah] [bp-2Eh]
  char v22[4]; // [sp+Ch] [bp-2Ch] BYREF
  void *v23; // [sp+10h] [bp-28h]
  char v24; // [sp+14h] [bp-24h] BYREF
  char v25; // [sp+15h] [bp-23h]
  char v26; // [sp+16h] [bp-22h]
  int v27[8]; // [sp+18h] [bp-20h] BYREF

  v19 = 0;
  v20 = 88;
  v21 = 2248;
  v22[0] = 2;
  sub_802FD28((int)&unk_200010E2, 20);
  v24 = v0;
  v23 = &unk_200010E2;
  v25 = 0;
  v26 = 0;
  sub_803A8E2(&v19, (unsigned __int8 *)v22, 1);
  v20 = 100;
  v21 = 3108;
  v25 = 1;
  sub_80404A6(0, v22, 0);
  v1 = &dword_20001044;
  v2 = 2;
  v3 = 4;
  do
  {
    v19 = v2;
    v23 = (char *)v1 + 178;
    sub_802FD28((int)v1 + 178, 16);
    sub_802FD88((unsigned __int8)v22[0], (int)v23, v4, (unsigned __int8)v21, (int)&v24);
    sub_803A5D4(&v19, (unsigned __int8 *)v22, 0);
    v2 += 40;
    v1 += 4;
    --v3;
  }
  while ( v3 );
  v22[0] = 2;
  v25 = 1;
  v26 = 0;
  v5 = 0;
  v6 = &dword_20001044;
  v7 = 1;
  do
  {
    v8 = v5 + 51 == (unsigned __int8)byte_200010DB;
    if ( v5 + 51 != (unsigned __int8)byte_200010DB )
      v8 = v5 + 1 == (unsigned __int8)byte_20001137;
    if ( v8 )
      v9 = 41;
    else
      v9 = 42;
    v19 = v7;
    v20 = 113;
    v21 = 3878;
    sub_802FD28((int)v6 + 126, 5);
    v24 = v10;
    v23 = (char *)v6 + 126;
    sub_803AA9A(&v19, v9, (unsigned __int8 *)v22, 0, 0, 0);
    if ( v5 + 1 == (unsigned __int8)byte_20001136 )
    {
      v19 += 10;
      v20 = 116;
      v21 = 0;
      v27[0] = (int)&unk_804C264;
      sub_803A74A(&v19, v27, 1, v12);
    }
    ++v5;
    v7 += 40;
    v6 = (_DWORD *)((char *)v6 + 5);
  }
  while ( v5 < 5 );
  result = (unsigned __int8)byte_20001138;
  if ( byte_20001138 == 1 )
  {
    v19 = 121;
    v20 = 89;
    v21 = 6223;
    sub_803A48C(&v19, 22, v11, v12);
    v19 += 8;
    v20 += 4;
    v21 = 4419;
    v27[0] = (int)&unk_804D260;
    sub_803A74A(&v19, v27, 0, v14);
    v16 = (unsigned __int8)byte_20001139;
    if ( byte_20001139 )
    {
      v19 = -123;
      v20 = 105;
      v21 = 513;
      v17 = (unsigned __int8)byte_20001139 < 0x24u;
      if ( (unsigned __int8)byte_20001139 < 0x24u )
        v17 = byte_20001139 == 0;
      else
        v16 = 35;
      if ( !v17 )
      {
        do
        {
          ++v19;
          v27[0] = (int)&unk_804CA40;
          sub_803A74A(&v19, v27, 0, v15);
          --v16;
        }
        while ( v16 );
      }
    }
    v19 = -86;
    v20 = 103;
    v21 = 1294;
    v22[0] = 0;
    v25 = 2;
    v23 = &unk_2000113A;
    sub_802FD28((int)&unk_2000113A, 3);
    v24 = v18;
    return sub_803A5D4(&v19, (unsigned __int8 *)v22, 0);
  }
  return result;
}


// Function: sub_805C4E0 @ 0x0805C4E0
unsigned __int8 *sub_805C4E0()
{
  int v0; // r5
  unsigned int v1; // r3
  int v2; // r0
  bool v3; // zf
  unsigned int v4; // r5
  __int16 v5; // r6
  bool v6; // zf
  bool v7; // zf
  bool v8; // zf
  bool v9; // zf
  unsigned __int8 *result; // r0
  char v11; // r3
  unsigned int v12; // r1
  unsigned __int8 v13[28]; // [sp+4h] [bp-1Ch] BYREF

  v0 = sub_802EFF2(0, 0x88u, (unsigned __int8)byte_20001293);
  v13[0] = 6;
  v13[1] = 3;
  v13[2] = -66;
  v13[3] = 122;
  sub_803AC5C(v13, 2u, 1, v1);
  sub_803C038();
  sub_80403BE((unsigned __int8)byte_20001295, (unsigned __int8)byte_20001294);
  v2 = byte_8062CA5[16 * v0];
  v3 = v2 == 0;
  if ( byte_8062CA5[16 * v0] )
    v3 = v2 == 1;
  if ( v3 || v2 == 2 )
  {
    v4 = 11;
    v5 = 144;
  }
  else
  {
    v4 = 16;
    v5 = 139;
  }
  v6 = byte_2000135F == 101;
  if ( byte_2000135F != 101 )
    v6 = byte_2000135E == 1;
  if ( v6 )
    sub_802FBE8(v4, 8u, v5, 27, 1);
  v7 = byte_2000135F == 102;
  if ( byte_2000135F != 102 )
    v7 = byte_2000135E == 2;
  if ( v7 )
    sub_802FBE8(v4, 0x24u, v5, 27, 1);
  v8 = byte_2000135F == 103;
  if ( byte_2000135F != 103 )
    v8 = byte_2000135E == 3;
  if ( v8 )
    sub_802FBE8(v4, 0x40u, v5, 27, 1);
  v9 = byte_2000135F == 104;
  if ( byte_2000135F != 104 )
    v9 = byte_2000135E == 4;
  if ( v9 )
    sub_802FBE8(v4, 0x5Cu, v5, 27, 1);
  result = (unsigned __int8 *)(unsigned __int8)byte_2000135F;
  switch ( byte_2000135F )
  {
    case 'i':
      sub_802FBE8(0xA4u, 9u, 25, 35, 1);
      v11 = 39;
      v12 = 7;
      break;
    case 'j':
      sub_802FBE8(0xA4u, 0x35u, 25, 35, 1);
      v11 = 39;
      v12 = 51;
      break;
    case 'k':
      sub_802FBE8(0xA4u, 0x63u, 25, 19, 1);
      v11 = 23;
      v12 = 97;
      break;
    default:
      return result;
  }
  return sub_802F002(0xA2u, v12, 29, v11);
}


// Function: sub_805C622 @ 0x0805C622
unsigned __int8 *sub_805C622()
{
  int v0; // r2
  int v1; // r3
  int v2; // r4
  int *v3; // r5
  int v4; // r6
  int *v5; // r7
  char v6; // r0
  unsigned __int8 v7; // r0
  char *v8; // r5
  _DWORD *v9; // r11
  int v10; // r6
  unsigned __int8 *v11; // r7
  char *v12; // r8
  int v13; // r9
  unsigned __int8 v14; // t1
  char v15; // t1
  char v16; // r0
  unsigned __int8 v17; // r0
  int *v18; // r5
  _DWORD *v19; // r11
  int v20; // r6
  unsigned __int8 *v21; // r7
  char *v22; // r8
  int v23; // r9
  unsigned __int8 v24; // t1
  char v25; // t1
  char v26; // r0
  bool v27; // zf
  bool v28; // zf
  bool v29; // zf
  bool v30; // zf
  bool v31; // zf
  bool v32; // zf
  bool v33; // zf
  bool v34; // zf
  bool v35; // zf
  bool v36; // zf
  bool v37; // zf
  bool v38; // zf
  bool v39; // zf
  bool v40; // zf
  unsigned __int8 *result; // r0
  unsigned __int8 v42; // [sp+Ch] [bp-54h] BYREF
  char v43; // [sp+Dh] [bp-53h]
  char v44; // [sp+Eh] [bp-52h]
  char v45; // [sp+Fh] [bp-51h]
  int v46; // [sp+10h] [bp-50h] BYREF
  int v47; // [sp+14h] [bp-4Ch]
  int v48; // [sp+18h] [bp-48h] BYREF
  int v49; // [sp+1Ch] [bp-44h]
  unsigned __int8 v50[4]; // [sp+20h] [bp-40h] BYREF
  char *v51; // [sp+24h] [bp-3Ch]
  char v52; // [sp+28h] [bp-38h]
  char v53; // [sp+29h] [bp-37h]
  char v54; // [sp+2Ah] [bp-36h]
  int v55; // [sp+2Ch] [bp-34h] BYREF
  int v56; // [sp+30h] [bp-30h] BYREF
  _DWORD v57[11]; // [sp+34h] [bp-2Ch] BYREF

  v48 = -1855769337;
  v49 = 193;
  v46 = 1564418308;
  v47 = 122;
  v57[0] = sub_805CB88;
  v56 = *(_DWORD *)sub_805CB8C;
  v55 = *(_DWORD *)sub_805CB90;
  v42 = 6;
  v43 = 3;
  v44 = -66;
  v45 = 122;
  sub_803AC5C(&v42, 2u, 1, 0x7Au);
  v42 = 7;
  v43 = 4;
  v44 = -69;
  v45 = 119;
  v2 = 0;
  v3 = &v48;
  do
  {
    v4 = 0;
    v5 = &v46;
    do
    {
      if ( v2 >= 3 && v4 >= 2 )
      {
        if ( v4 != 2 )
          goto LABEL_9;
        v44 = 49;
        v45 = 60;
        v42 = -111;
        v6 = 63;
      }
      else
      {
        v44 = *((_BYTE *)v3 + 1) - *(_BYTE *)v3 + 1;
        v45 = *((_BYTE *)v5 + 1) - *(_BYTE *)v5 + 1;
        v42 = *(_BYTE *)v3;
        v6 = *(_BYTE *)v5;
      }
      v43 = v6;
      sub_803A48C(&v42, 38, v0, v1);
LABEL_9:
      ++v4;
      v5 = (int *)((char *)v5 + 1);
    }
    while ( v4 < 4 );
    ++v2;
    v3 = (int *)((char *)v3 + 1);
  }
  while ( v2 < 4 );
  v54 = 0;
  v53 = 1;
  if ( byte_20001294 < 0 )
    v7 = 3;
  else
    v7 = 7;
  v50[0] = v7;
  v8 = (char *)&v56;
  v9 = &dword_20001044;
  v10 = 2;
  do
  {
    v11 = (unsigned __int8 *)v57;
    v12 = (char *)&v55;
    v13 = 4;
    do
    {
      v14 = *v11++;
      v42 = v14;
      v43 = *v8;
      v15 = *v12++;
      v44 = v15;
      v45 = 12;
      sub_802FD28((int)v9 + 593, 6);
      v52 = v16;
      v51 = (char *)v9 + 593;
      sub_803A5D4(&v42, v50, 0);
      v9 = (_DWORD *)((char *)v9 + 6);
      --v13;
    }
    while ( v13 );
    ++v8;
    --v10;
  }
  while ( v10 );
  v54 = 0;
  v53 = 1;
  if ( byte_20001294 < 0 )
    v17 = 3;
  else
    v17 = 7;
  v50[0] = v17;
  v18 = &v56;
  v19 = &dword_20001044;
  v20 = 2;
  do
  {
    v21 = (unsigned __int8 *)v57;
    v22 = (char *)&v55;
    v23 = 3;
    do
    {
      v24 = *v21++;
      v42 = v24;
      v43 = *((_BYTE *)v18 + 2);
      v25 = *v22++;
      v44 = v25;
      v45 = 12;
      sub_802FD28((int)v19 + 641, 6);
      v52 = v26;
      v51 = (char *)v19 + 641;
      sub_803A5D4(&v42, v50, 0);
      v19 = (_DWORD *)((char *)v19 + 6);
      --v23;
    }
    while ( v23 );
    v18 = (int *)((char *)v18 + 1);
    --v20;
  }
  while ( v20 );
  sub_803C0DE(0x94u, 0x5Eu, 0x2Bu, 0x1Au, (int)&unk_804BDCC, 12, 6);
  v27 = byte_200012E9 == 101;
  if ( byte_200012E9 != 101 )
    v27 = byte_20001293 == 0;
  if ( v27 )
    sub_802FBE8(
      (unsigned __int8)(v48 + 1),
      (unsigned __int8)(v46 + 1),
      (unsigned __int8)(BYTE1(v48) - 1 - v48),
      (unsigned __int8)(BYTE1(v46) - 1 - v46),
      1);
  v28 = byte_200012E9 == 102;
  if ( byte_200012E9 != 102 )
    v28 = byte_20001293 == 1;
  if ( v28 )
    sub_802FBE8(
      (unsigned __int8)(BYTE1(v48) + 1),
      (unsigned __int8)(v46 + 1),
      (unsigned __int8)(BYTE2(v48) - 1 - BYTE1(v48)),
      (unsigned __int8)(BYTE1(v46) - 1 - v46),
      1);
  v29 = byte_200012E9 == 103;
  if ( byte_200012E9 != 103 )
    v29 = byte_20001293 == 2;
  if ( v29 )
    sub_802FBE8(
      (unsigned __int8)(BYTE2(v48) + 1),
      (unsigned __int8)(v46 + 1),
      (unsigned __int8)(HIBYTE(v48) - 1 - BYTE2(v48)),
      (unsigned __int8)(BYTE1(v46) - 1 - v46),
      1);
  v30 = byte_200012E9 == 104;
  if ( byte_200012E9 != 104 )
    v30 = byte_20001293 == 3;
  if ( v30 )
    sub_802FBE8(
      (unsigned __int8)(HIBYTE(v48) + 1),
      (unsigned __int8)(v46 + 1),
      (unsigned __int8)(v49 - 1 - HIBYTE(v48)),
      (unsigned __int8)(BYTE1(v46) - 1 - v46),
      1);
  v31 = byte_200012E9 == 105;
  if ( byte_200012E9 != 105 )
    v31 = byte_20001293 == 4;
  if ( v31 )
    sub_802FBE8(
      (unsigned __int8)(v48 + 1),
      (unsigned __int8)(BYTE1(v46) + 1),
      (unsigned __int8)(BYTE1(v48) - 1 - v48),
      (unsigned __int8)(BYTE2(v46) - 1 - BYTE1(v46)),
      1);
  v32 = byte_200012E9 == 106;
  if ( byte_200012E9 != 106 )
    v32 = byte_20001293 == 5;
  if ( v32 )
    sub_802FBE8(
      (unsigned __int8)(BYTE1(v48) + 1),
      (unsigned __int8)(BYTE1(v46) + 1),
      (unsigned __int8)(BYTE2(v48) - 1 - BYTE1(v48)),
      (unsigned __int8)(BYTE2(v46) - 1 - BYTE1(v46)),
      1);
  v33 = byte_200012E9 == 107;
  if ( byte_200012E9 != 107 )
    v33 = byte_20001293 == 6;
  if ( v33 )
    sub_802FBE8(
      (unsigned __int8)(BYTE2(v48) + 1),
      (unsigned __int8)(BYTE1(v46) + 1),
      (unsigned __int8)(HIBYTE(v48) - 1 - BYTE2(v48)),
      (unsigned __int8)(BYTE2(v46) - 1 - BYTE1(v46)),
      1);
  v34 = byte_200012E9 == 108;
  if ( byte_200012E9 != 108 )
    v34 = byte_20001293 == 7;
  if ( v34 )
    sub_802FBE8(
      (unsigned __int8)(HIBYTE(v48) + 1),
      (unsigned __int8)(BYTE1(v46) + 1),
      (unsigned __int8)(v49 - 1 - HIBYTE(v48)),
      (unsigned __int8)(BYTE2(v46) - 1 - BYTE1(v46)),
      1);
  v35 = byte_200012E9 == 109;
  if ( byte_200012E9 != 109 )
    v35 = byte_20001293 == 8;
  if ( v35 )
    sub_802FBE8(
      (unsigned __int8)(v48 + 1),
      (unsigned __int8)(BYTE2(v46) + 1),
      (unsigned __int8)(BYTE1(v48) - 1 - v48),
      (unsigned __int8)(HIBYTE(v46) - 1 - BYTE2(v46)),
      1);
  v36 = byte_200012E9 == 110;
  if ( byte_200012E9 != 110 )
    v36 = byte_20001293 == 9;
  if ( v36 )
    sub_802FBE8(
      (unsigned __int8)(BYTE1(v48) + 1),
      (unsigned __int8)(BYTE2(v46) + 1),
      (unsigned __int8)(BYTE2(v48) - 1 - BYTE1(v48)),
      (unsigned __int8)(HIBYTE(v46) - 1 - BYTE2(v46)),
      1);
  v37 = byte_200012E9 == 111;
  if ( byte_200012E9 != 111 )
    v37 = byte_20001293 == 10;
  if ( v37 )
    sub_802FBE8(
      (unsigned __int8)(BYTE2(v48) + 1),
      (unsigned __int8)(BYTE2(v46) + 1),
      (unsigned __int8)(HIBYTE(v48) - 1 - BYTE2(v48)),
      (unsigned __int8)(HIBYTE(v46) - 1 - BYTE2(v46)),
      1);
  v38 = byte_200012E9 == 112;
  if ( byte_200012E9 != 112 )
    v38 = byte_20001293 == 11;
  if ( v38 )
    sub_802FBE8(
      (unsigned __int8)(v48 + 1),
      (unsigned __int8)(HIBYTE(v46) + 1),
      (unsigned __int8)(BYTE1(v48) - 1 - v48),
      (unsigned __int8)(v47 - 1 - HIBYTE(v46)),
      1);
  v39 = byte_200012E9 == 113;
  if ( byte_200012E9 != 113 )
    v39 = byte_20001293 == 12;
  if ( v39 )
    sub_802FBE8(
      (unsigned __int8)(BYTE1(v48) + 1),
      (unsigned __int8)(HIBYTE(v46) + 1),
      (unsigned __int8)(BYTE2(v48) - 1 - BYTE1(v48)),
      (unsigned __int8)(v47 - 1 - HIBYTE(v46)),
      1);
  v40 = byte_200012E9 == 114;
  if ( byte_200012E9 != 114 )
    v40 = byte_20001293 == 13;
  if ( v40 )
    sub_802FBE8(
      (unsigned __int8)(BYTE2(v48) + 1),
      (unsigned __int8)(HIBYTE(v46) + 1),
      (unsigned __int8)(HIBYTE(v48) - 1 - BYTE2(v48)),
      (unsigned __int8)(v47 - 1 - HIBYTE(v46)),
      1);
  result = (unsigned __int8 *)(unsigned __int8)byte_200012E9;
  if ( byte_200012E9 == 115 )
  {
    sub_802FBE8(0x96u, 0x60u, 39, 22, 1);
    return sub_802F002(0x94u, 0x5Eu, 43, 26);
  }
  return result;
}


// Function: sub_805CB88 @ 0x0805CB88
int __fastcall sub_805CB88(int a1, int a2, unsigned int a3)
{
  STACK[0x190] = a3;
  return sub_805CB8C();
}


// Function: sub_805CB8C @ 0x0805CB8C
int __fastcall sub_805CB8C(int a1, int a2)
{
  *(_DWORD *)(a2 + 100) = a2;
  return sub_805CB90();
}


// Function: sub_805CB90 @ 0x0805CB90
int __fastcall sub_805CB90(int a1, int a2)
{
  return sub_805CB94(a1, a2 + 45);
}


// Function: sub_805CB94 @ 0x0805CB94
unsigned __int8 *sub_805CB94()
{
  int v0; // r2
  int v1; // r3
  char v2; // r4
  int v3; // r5
  unsigned __int8 v4; // r6
  int v5; // r7
  unsigned __int8 v6; // r0
  char *v7; // r6
  _DWORD *v8; // r11
  int v9; // r7
  unsigned __int8 *v10; // r8
  int v11; // r9
  unsigned __int8 v12; // t1
  char v13; // r0
  bool v14; // zf
  bool v15; // zf
  bool v16; // zf
  bool v17; // zf
  bool v18; // zf
  bool v19; // zf
  bool v20; // zf
  bool v21; // zf
  bool v22; // zf
  bool v23; // zf
  bool v24; // zf
  bool v25; // zf
  bool v26; // zf
  bool v27; // zf
  bool v28; // zf
  bool v29; // zf
  bool v30; // zf
  bool v31; // zf
  bool v32; // zf
  bool v33; // zf
  unsigned __int8 *result; // r0
  char v35; // r3
  unsigned int v36; // r1
  unsigned __int8 v37; // [sp+4h] [bp-44h] BYREF
  char v38; // [sp+5h] [bp-43h]
  char v39; // [sp+6h] [bp-42h]
  char v40; // [sp+7h] [bp-41h]
  unsigned __int8 v41[4]; // [sp+8h] [bp-40h] BYREF
  char *v42; // [sp+Ch] [bp-3Ch]
  char v43; // [sp+10h] [bp-38h]
  char v44; // [sp+11h] [bp-37h]
  char v45; // [sp+12h] [bp-36h]
  _DWORD v46[2]; // [sp+14h] [bp-34h] BYREF
  _DWORD v47[11]; // [sp+1Ch] [bp-2Ch] BYREF

  v47[0] = 1648699403;
  v47[1] = 127;
  v46[0] = 1682451472;
  v46[1] = 0;
  v37 = 6;
  v38 = 3;
  v39 = -66;
  v40 = 122;
  sub_803AC5C(&v37, 2u, 1, 0);
  v39 = 30;
  v40 = 29;
  v2 = 7;
  v3 = 4;
  do
  {
    v4 = 10;
    v5 = 5;
    do
    {
      v37 = v4;
      v38 = v2;
      sub_803A48C(&v37, 38, v0, v1);
      v4 += 29;
      --v5;
    }
    while ( v5 );
    v2 += 28;
    --v3;
  }
  while ( v3 );
  v45 = 0;
  v44 = 1;
  if ( byte_20001296 < 0 )
    v6 = 3;
  else
    v6 = 7;
  v41[0] = v6;
  v7 = (char *)v46;
  v8 = &dword_20001044;
  v9 = 4;
  do
  {
    v10 = (unsigned __int8 *)v47;
    v11 = 5;
    do
    {
      v12 = *v10++;
      v37 = v12;
      v38 = *v7;
      v39 = 28;
      v40 = 12;
      sub_802FD28((int)v8 + 595, 2);
      v43 = v13;
      v42 = (char *)v8 + 595;
      sub_803A5D4(&v37, v41, 0);
      v8 = (_DWORD *)((char *)v8 + 2);
      --v11;
    }
    while ( v11 );
    ++v7;
    --v9;
  }
  while ( v9 );
  sub_80403BE((unsigned __int8)byte_20001294, (unsigned __int8)byte_20001293);
  v14 = byte_200012BF == 101;
  if ( byte_200012BF != 101 )
    v14 = byte_20001295 == 0;
  if ( v14 )
    sub_802FBE8(0xBu, 8u, 28, 27, 1);
  v15 = byte_200012BF == 102;
  if ( byte_200012BF != 102 )
    v15 = byte_20001295 == 1;
  if ( v15 )
    sub_802FBE8(0x28u, 8u, 28, 27, 1);
  v16 = byte_200012BF == 103;
  if ( byte_200012BF != 103 )
    v16 = byte_20001295 == 2;
  if ( v16 )
    sub_802FBE8(0x45u, 8u, 28, 27, 1);
  v17 = byte_200012BF == 104;
  if ( byte_200012BF != 104 )
    v17 = byte_20001295 == 3;
  if ( v17 )
    sub_802FBE8(0x62u, 8u, 28, 27, 1);
  v18 = byte_200012BF == 105;
  if ( byte_200012BF != 105 )
    v18 = byte_20001295 == 4;
  if ( v18 )
    sub_802FBE8(0x7Fu, 8u, 28, 27, 1);
  v19 = byte_200012BF == 106;
  if ( byte_200012BF != 106 )
    v19 = byte_20001295 == 5;
  if ( v19 )
    sub_802FBE8(0xBu, 0x24u, 28, 27, 1);
  v20 = byte_200012BF == 107;
  if ( byte_200012BF != 107 )
    v20 = byte_20001295 == 6;
  if ( v20 )
    sub_802FBE8(0x28u, 0x24u, 28, 27, 1);
  v21 = byte_200012BF == 108;
  if ( byte_200012BF != 108 )
    v21 = byte_20001295 == 7;
  if ( v21 )
    sub_802FBE8(0x45u, 0x24u, 28, 27, 1);
  v22 = byte_200012BF == 109;
  if ( byte_200012BF != 109 )
    v22 = byte_20001295 == 8;
  if ( v22 )
    sub_802FBE8(0x62u, 0x24u, 28, 27, 1);
  v23 = byte_200012BF == 110;
  if ( byte_200012BF != 110 )
    v23 = byte_20001295 == 9;
  if ( v23 )
    sub_802FBE8(0x7Fu, 0x24u, 28, 27, 1);
  v24 = byte_200012BF == 111;
  if ( byte_200012BF != 111 )
    v24 = byte_20001295 == 10;
  if ( v24 )
    sub_802FBE8(0xBu, 0x40u, 28, 27, 1);
  v25 = byte_200012BF == 112;
  if ( byte_200012BF != 112 )
    v25 = byte_20001295 == 11;
  if ( v25 )
    sub_802FBE8(0x28u, 0x40u, 28, 27, 1);
  v26 = byte_200012BF == 113;
  if ( byte_200012BF != 113 )
    v26 = byte_20001295 == 12;
  if ( v26 )
    sub_802FBE8(0x45u, 0x40u, 28, 27, 1);
  v27 = byte_200012BF == 114;
  if ( byte_200012BF != 114 )
    v27 = byte_20001295 == 13;
  if ( v27 )
    sub_802FBE8(0x62u, 0x40u, 28, 27, 1);
  v28 = byte_200012BF == 115;
  if ( byte_200012BF != 115 )
    v28 = byte_20001295 == 14;
  if ( v28 )
    sub_802FBE8(0x7Fu, 0x40u, 28, 27, 1);
  v29 = byte_200012BF == 116;
  if ( byte_200012BF != 116 )
    v29 = byte_20001295 == 15;
  if ( v29 )
    sub_802FBE8(0xBu, 0x5Cu, 28, 27, 1);
  v30 = byte_200012BF == 117;
  if ( byte_200012BF != 117 )
    v30 = byte_20001295 == 16;
  if ( v30 )
    sub_802FBE8(0x28u, 0x5Cu, 28, 27, 1);
  v31 = byte_200012BF == 118;
  if ( byte_200012BF != 118 )
    v31 = byte_20001295 == 17;
  if ( v31 )
    sub_802FBE8(0x45u, 0x5Cu, 28, 27, 1);
  v32 = byte_200012BF == 119;
  if ( byte_200012BF != 119 )
    v32 = byte_20001295 == 18;
  if ( v32 )
    sub_802FBE8(0x62u, 0x5Cu, 28, 27, 1);
  v33 = byte_200012BF == 120;
  if ( byte_200012BF != 120 )
    v33 = byte_20001295 == 19;
  if ( v33 )
    sub_802FBE8(0x7Fu, 0x5Cu, 28, 27, 1);
  result = (unsigned __int8 *)(unsigned __int8)byte_200012BF;
  switch ( byte_200012BF )
  {
    case 'y':
      sub_802FBE8(0xA4u, 9u, 25, 35, 1);
      v35 = 39;
      v36 = 7;
      break;
    case 'z':
      sub_802FBE8(0xA4u, 0x35u, 25, 35, 1);
      v35 = 39;
      v36 = 51;
      break;
    case '{':
      sub_802FBE8(0xA4u, 0x63u, 25, 19, 1);
      v35 = 23;
      v36 = 97;
      break;
    default:
      return result;
  }
  return sub_802F002(0xA2u, v36, 29, v35);
}


// Function: sub_805CF54 @ 0x0805CF54
unsigned int sub_805CF54()
{
  int v0; // r2
  int v1; // r3
  int v2; // r2
  int v3; // r3
  int v4; // r2
  int v5; // r3
  int v6; // r2
  int v7; // r3
  int v8; // r2
  int v9; // r3
  char v10; // r4
  int v11; // r5
  int v12; // r2
  int v13; // r3
  int v14; // r2
  int v15; // r3
  int v16; // r2
  int v17; // r3
  unsigned __int8 v18; // r0
  int v19; // r2
  int v20; // r3
  unsigned __int8 v21; // r0
  int v22; // r2
  int v23; // r3
  int v24; // r5
  _DWORD *v25; // r6
  int *v26; // r7
  unsigned __int8 *v27; // r5
  char *v28; // r6
  unsigned __int8 **v29; // r7
  int v30; // r8
  _BYTE *v31; // r5
  unsigned __int8 v32; // t1
  _BYTE *v33; // r6
  char v34; // t1
  unsigned __int8 **v35; // r7
  unsigned __int8 *v36; // t1
  unsigned __int8 *v37; // t1
  unsigned __int8 *v38; // t1
  int v39; // r2
  int v40; // r3
  char v41; // r0
  int v42; // r2
  int v43; // r3
  unsigned int result; // r0
  char v45; // r3
  char v46; // r2
  unsigned int v47; // r1
  unsigned int v48; // r0
  unsigned __int8 v49; // [sp+Ch] [bp-6Ch] BYREF
  char v50; // [sp+Dh] [bp-6Bh]
  unsigned __int8 v51; // [sp+Eh] [bp-6Ah]
  char v52; // [sp+Fh] [bp-69h]
  unsigned __int8 v53[4]; // [sp+10h] [bp-68h] BYREF
  unsigned __int8 *v54; // [sp+14h] [bp-64h]
  char v55; // [sp+18h] [bp-60h]
  char v56; // [sp+19h] [bp-5Fh]
  char v57; // [sp+1Ah] [bp-5Eh]
  _BYTE v58[4]; // [sp+1Ch] [bp-5Ch] BYREF
  int v59; // [sp+20h] [bp-58h] BYREF
  _WORD v60[6]; // [sp+24h] [bp-54h] BYREF
  _WORD v61[6]; // [sp+30h] [bp-48h] BYREF
  _BYTE v62[60]; // [sp+3Ch] [bp-3Ch] BYREF

  v58[0] = 0;
  ((void (__fastcall *)(_BYTE *, void *, int))loc_80306A8)(v62, &unk_805D66C, 36);
  strcpy((char *)v60, "\b6d\b6d\b6d");
  v60[5] = unk_805D69A;
  strcpy((char *)v61, "   999QQQ");
  v61[5] = unk_805D6A6;
  v59 = -2105904534;
  v49 = 6;
  v50 = 3;
  v51 = -66;
  v52 = 122;
  sub_803AC5C(&v49, 2u, 1, *(unsigned int *)"99QQQ");
  v49 = 7;
  v50 = 4;
  v51 = -69;
  v52 = 22;
  sub_803A48C(&v49, 38, v0, v1);
  v51 = 47;
  v52 = 26;
  v49 = 7;
  v50 = 25;
  sub_803A48C(&v49, 38, v2, v3);
  v49 = 53;
  v50 = 25;
  sub_803A48C(&v49, 38, v4, v5);
  v49 = 99;
  v50 = 25;
  sub_803A48C(&v49, 38, v6, v7);
  v10 = 49;
  v11 = 3;
  do
  {
    v49 = 7;
    v50 = v10;
    sub_803A48C(&v49, 38, v8, v9);
    v49 = 53;
    v50 = v10;
    sub_803A48C(&v49, 38, v12, v13);
    v49 = 99;
    v50 = v10;
    sub_803A48C(&v49, 38, v14, v15);
    v10 += 24;
    --v11;
  }
  while ( v11 );
  v49 = -111;
  v50 = 25;
  v51 = 49;
  v52 = 98;
  sub_803A48C(&v49, 38, v8, v9);
  v49 = 9;
  v50 = 6;
  v51 = 27;
  v52 = 18;
  sub_803A48C(&v49, 42, v16, v17);
  v57 = 0;
  v56 = 1;
  v53[0] = 7;
  v49 = 11;
  v50 = 9;
  v51 = 23;
  v52 = 12;
  v55 = 2;
  v54 = (unsigned __int8 *)&unk_805D2A4;
  v18 = sub_802FD88(7, (int)&unk_805D2A4, 2, 0, 0);
  v58[0] = v49 + (v51 >> 1) - (v18 >> 1);
  sub_8004F70(v54, v58, v50, v53[0], 0);
  v49 = -91;
  v50 = 6;
  v51 = 27;
  v52 = 18;
  sub_803A48C(&v49, 42, v19, v20);
  v57 = 0;
  v56 = 1;
  v53[0] = 7;
  v49 = -89;
  v50 = 9;
  v51 = 23;
  v52 = 12;
  v55 = 2;
  v54 = (unsigned __int8 *)&unk_805D2A8;
  v21 = sub_802FD88(7, (int)&unk_805D2A8, 2, 0, 0);
  v58[0] = v49 + (v51 >> 1) - (v21 >> 1);
  sub_8004F70(v54, v58, v50, v53[0], 0);
  v57 = 0;
  v56 = 0;
  v53[0] = 7;
  v49 = 37;
  v50 = 9;
  v51 = 60;
  v52 = 12;
  v55 = 11;
  v54 = (unsigned __int8 *)&unk_805D6AC;
  sub_803A5D4(&v49, v53, 0);
  v57 = 0;
  v56 = 0;
  v53[0] = 3;
  v49 = 98;
  v50 = 9;
  v51 = 4;
  v52 = 12;
  v55 = 2;
  v54 = (unsigned __int8 *)&unk_805D2AC;
  sub_803A5D4(&v49, v53, 0);
  sub_802EEAC((unsigned __int8)v59, 0x15u, 6);
  sub_802EEAC(BYTE1(v59), 0x15u, 6);
  sub_802EEAC(BYTE2(v59), 0x15u, 6);
  sub_802EEAC(HIBYTE(v59), 0x15u, 6);
  v57 = 0;
  v56 = 0;
  v53[0] = 3;
  v50 = 9;
  v51 = 8;
  v52 = 12;
  v55 = 1;
  v24 = 0;
  v25 = &dword_20001044;
  v26 = &v59;
  do
  {
    if ( (unsigned int)(unsigned __int8)byte_20001293 - 1 < 4 && (unsigned __int8)byte_20001293 - 1 == v24 )
    {
      v49 = *((_BYTE *)&v60[-2] + (unsigned __int8)byte_20001293 - 1) - 1;
      v50 = 9;
      v51 = 8;
      v52 = 11;
      sub_803A48C(&v49, 37, v22, v23);
    }
    else if ( *((_BYTE *)v25 + 592) )
    {
      v49 = *(_BYTE *)v26 - 1;
      v54 = (unsigned __int8 *)(v25 + 148);
      sub_803A5D4(&v49, v53, 0);
    }
    ++v24;
    v26 = (int *)((char *)v26 + 1);
    v25 = (_DWORD *)((char *)v25 + 1);
  }
  while ( v24 < 4 );
  v57 = 0;
  v56 = 1;
  v53[0] = 3;
  v27 = (unsigned __int8 *)v60;
  v28 = (char *)v61;
  v29 = (unsigned __int8 **)v62;
  v30 = 3;
  do
  {
    v32 = *v27;
    v31 = v27 + 1;
    v49 = v32;
    v34 = *v28;
    v33 = v28 + 1;
    v50 = v34;
    v51 = 45;
    v52 = 12;
    v55 = 1;
    v36 = *v29;
    v35 = v29 + 1;
    v54 = v36;
    sub_803A5D4(&v49, v53, 0);
    LOBYTE(v36) = *v31++;
    v49 = (unsigned __int8)v36;
    LOBYTE(v36) = *v33++;
    v50 = (char)v36;
    v51 = 45;
    v52 = 12;
    v55 = 1;
    v37 = *v35++;
    v54 = v37;
    sub_803A5D4(&v49, v53, 0);
    LOBYTE(v37) = *v31;
    v27 = v31 + 1;
    v49 = (unsigned __int8)v37;
    LOBYTE(v37) = *v33;
    v28 = v33 + 1;
    v50 = (char)v37;
    v51 = 45;
    v52 = 12;
    v55 = 1;
    v38 = *v35;
    v29 = v35 + 1;
    v54 = v38;
    sub_803A5D4(&v49, v53, 0);
    --v30;
  }
  while ( v30 );
  v49 = HIBYTE(v60[0]);
  v50 = v59 - 1;
  v51 = 45;
  v52 = 12;
  v55 = 1;
  v54 = (unsigned __int8 *)&unk_805D65C;
  sub_803A5D4(&v49, v53, 0);
  if ( byte_20001298 == 1 )
  {
    v57 = 0;
    v56 = 2;
    v53[0] = 7;
    v49 = -116;
    v50 = 9;
    v51 = 24;
    v52 = 12;
    sub_802FD28((int)&unk_20001299, 4);
    v55 = v41;
    v54 = (unsigned __int8 *)&unk_20001299;
    sub_803A5D4(&v49, v53, 0);
  }
  v49 = -108;
  v50 = 27;
  v51 = 43;
  v52 = 22;
  sub_803A48C(&v49, 42, v39, v40);
  v57 = 0;
  v56 = 1;
  v53[0] = 3;
  v49 = -106;
  v50 = 32;
  v51 = 39;
  v52 = 12;
  v55 = sub_8040F64(byte_805D660, 4u);
  v54 = byte_805D660;
  sub_803A5D4(&v49, v53, 0);
  v49 = -108;
  v50 = 75;
  v51 = 43;
  v52 = 22;
  sub_803A48C(&v49, 42, v42, v43);
  v57 = 0;
  v56 = 1;
  v53[0] = 3;
  v49 = -106;
  v50 = 80;
  v51 = 39;
  v52 = 12;
  v55 = sub_8040F64(byte_805D664, 4u);
  v54 = byte_805D664;
  sub_803A5D4(&v49, v53, 0);
  sub_803C0DE(0x94u, 0x63u, 0x2Bu, 0x16u, (int)&unk_804BDCC, 12, 4);
  result = (unsigned __int8)byte_2000129D;
  switch ( byte_2000129D )
  {
    case 'p':
      sub_802FBE8(0xBu, 8u, 23, 14, 1);
      v45 = 18;
      v46 = 27;
      v47 = 6;
      v48 = 9;
      return (unsigned int)sub_802F002(v48, v47, v46, v45);
    case 'q':
      sub_802FBE8(0xA7u, 8u, 23, 14, 1);
      v45 = 18;
      v46 = 27;
      v47 = 6;
      v48 = 165;
      return (unsigned int)sub_802F002(v48, v47, v46, v45);
    case 'e':
      return sub_802FBE8(8u, 0x1Au, 45, 24, 1);
    case 'f':
      return sub_802FBE8(0x36u, 0x1Au, 45, 24, 1);
    case 'g':
      return sub_802FBE8(0x64u, 0x1Au, 45, 24, 1);
    case 'h':
      return sub_802FBE8(8u, 0x32u, 45, 23, 1);
    case 'i':
      return sub_802FBE8(0x36u, 0x32u, 45, 23, 1);
    case 'j':
      return sub_802FBE8(0x64u, 0x32u, 45, 23, 1);
    case 'k':
      return sub_802FBE8(8u, 0x4Au, 45, 23, 1);
    case 'l':
      return sub_802FBE8(0x36u, 0x4Au, 45, 23, 1);
    case 'm':
      return sub_802FBE8(0x64u, 0x4Au, 45, 23, 1);
  }
  if ( byte_2000129D != 110 )
  {
    switch ( byte_2000129D )
    {
      case 'r':
        sub_802FBE8(0x96u, 0x1Du, 39, 18, 1);
        v45 = 22;
        v46 = 43;
        v47 = 27;
        break;
      case 's':
        sub_802FBE8(0x96u, 0x4Du, 39, 18, 1);
        v45 = 22;
        v46 = 43;
        v47 = 75;
        break;
      case 't':
        sub_802FBE8(0x96u, 0x65u, 39, 18, 1);
        v45 = 22;
        v46 = 43;
        v47 = 99;
        break;
      default:
        return result;
    }
    v48 = 148;
    return (unsigned int)sub_802F002(v48, v47, v46, v45);
  }
  return sub_802FBE8(0x36u, 0x62u, 45, 24, 1);
}


// Function: sub_805D6B8 @ 0x0805D6B8
unsigned __int8 *__fastcall sub_805D6B8(int a1, int a2, int a3, unsigned int a4)
{
  const char *v4; // r0
  const char *v5; // r0
  const char *v6; // r0
  const char *v7; // r0
  char *v8; // r0
  const char *v9; // r0
  const char *v10; // r0
  const char *v11; // r0
  const char *v12; // r0
  const char *v13; // r0
  unsigned __int8 v14; // r0
  const char *v15; // r0
  unsigned __int8 v16; // r0
  const char *v17; // r0
  const char *v18; // r0
  const char *v19; // r0
  const char *v20; // r0
  const char *v21; // r0
  const char *v22; // r0
  unsigned __int8 *result; // r0
  char v24; // r3
  unsigned int v25; // r1
  unsigned __int8 v26; // [sp+8h] [bp-20h] BYREF
  char v27; // [sp+9h] [bp-1Fh]
  char v28; // [sp+Ah] [bp-1Eh]
  char v29; // [sp+Bh] [bp-1Dh]
  unsigned __int8 v30[4]; // [sp+Ch] [bp-1Ch] BYREF
  char *v31; // [sp+10h] [bp-18h]
  char v32; // [sp+14h] [bp-14h]
  char v33; // [sp+15h] [bp-13h]
  char v34; // [sp+16h] [bp-12h]
  bool v35; // [sp+18h] [bp-10h] BYREF
  unsigned __int8 v36; // [sp+19h] [bp-Fh] BYREF
  unsigned __int8 v37; // [sp+1Ah] [bp-Eh] BYREF
  unsigned __int8 v38; // [sp+1Bh] [bp-Dh] BYREF

  v37 = 0;
  v36 = 0;
  v26 = 6;
  v27 = 3;
  v28 = -66;
  v29 = 122;
  sub_803AC5C(&v26, 2u, 1, a4);
  sub_802F0FA(0xAu, 7u, 113);
  sub_802EEAC(0xAu, 7u, 146);
  sub_802EEAC(0xAu, 0x77u, 146);
  sub_80403BE((unsigned __int8)byte_20001294, (unsigned __int8)byte_20001293);
  sub_80404A6(0, (char *)&v38, &v35);
  v34 = 0;
  if ( !byte_20001295 )
  {
    v30[0] = 7;
    v33 = 2;
    v32 = 7;
    if ( v35 )
      v4 = (const char *)&unk_805E17C;
    else
      v4 = "FREQ  :";
    v31 = (char *)v4;
    v26 = 13;
    v27 = 12;
    v28 = 42;
    v29 = 12;
    sub_803A5D4(&v26, v30, 0);
    v26 = 59;
    v27 = 12;
    v28 = 90;
    v29 = 12;
    v33 = 0;
    v32 = 10;
    v31 = (char *)&unk_20001297;
    sub_803A5D4(&v26, v30, 0);
    v33 = 2;
    v32 = 7;
    if ( v35 )
      v5 = (const char *)&unk_805E18C;
    else
      v5 = "MODE  :";
    v31 = (char *)v5;
    v26 = 13;
    v27 = 28;
    v28 = 42;
    v29 = 12;
    sub_803A5D4(&v26, v30, 0);
    v26 = 59;
    v27 = 28;
    v28 = 90;
    v29 = 12;
    v33 = 0;
    v32 = 9;
    v31 = (char *)&unk_200012A1;
    sub_803A5D4(&v26, v30, 0);
    v33 = 2;
    if ( v35 )
    {
      v32 = 7;
      if ( byte_20001296 )
        v6 = (const char *)&unk_805E19C;
      else
        v6 = (const char *)&unk_805E1A4;
    }
    else
    {
      v32 = 7;
      if ( byte_20001296 )
        v6 = "POWER :";
      else
        v6 = "S-MET :";
    }
    v31 = (char *)v6;
    v26 = 13;
    v27 = 44;
    v28 = 42;
    v29 = 12;
    sub_803A5D4(&v26, v30, 0);
    v26 = 59;
    v27 = 44;
    v28 = 90;
    v29 = 12;
    v33 = 0;
    v32 = 5;
    v31 = (char *)&unk_200012AA;
    sub_803A5D4(&v26, v30, 0);
    v33 = 2;
    v32 = 7;
    if ( v35 )
      v7 = (const char *)&unk_805E1BC;
    else
      v7 = "START :";
    v31 = (char *)v7;
    v26 = 13;
    v27 = 60;
    v28 = 42;
    v29 = 12;
    sub_803A5D4(&v26, v30, 0);
    v26 = 59;
    v27 = 60;
    v28 = 90;
    v29 = 12;
    v33 = 0;
    v32 = 10;
    v31 = (char *)&unk_200012AF;
    sub_803A5D4(&v26, v30, 0);
    v26 = 59;
    v27 = 76;
    v28 = 90;
    v29 = 12;
    v33 = 0;
    v32 = 8;
    v8 = (char *)&unk_200012B9;
    goto LABEL_71;
  }
  if ( byte_20001295 != 2 )
  {
    if ( (unsigned __int8)byte_20001295 < 2u )
    {
      v30[0] = 7;
      v33 = 0;
      if ( v35 )
      {
        if ( byte_20001296 )
        {
          v32 = 10;
          v9 = (const char *)&unk_805E1CC;
        }
        else
        {
          v32 = 8;
          v9 = (const char *)&unk_805E1D8;
        }
      }
      else
      {
        v32 = 11;
        if ( byte_20001296 )
          v9 = "RX POSITION";
        else
          v9 = "MY POSITION";
      }
      v31 = (char *)v9;
      v26 = 13;
      v27 = 12;
      v28 = 48;
      v29 = 12;
      sub_803A5D4(&v26, v30, 0);
      v33 = 2;
      if ( v35 )
      {
        v32 = 5;
        v10 = (const char *)&unk_805E1FC;
      }
      else
      {
        v32 = 4;
        v10 = "LAT:";
      }
      v31 = (char *)v10;
      v26 = 25;
      v27 = 28;
      v28 = 30;
      v29 = 12;
      sub_803A5D4(&v26, v30, 0);
      v26 = 65;
      v27 = 28;
      v28 = 84;
      v29 = 12;
      v33 = 0;
      v32 = 10;
      v31 = (char *)&unk_20001297;
      sub_803A5D4(&v26, v30, 0);
      v33 = 2;
      if ( v35 )
      {
        v32 = 5;
        v11 = (const char *)&unk_805E20C;
      }
      else
      {
        v32 = 4;
        v11 = "LON:";
      }
      v31 = (char *)v11;
      v26 = 25;
      v27 = 44;
      v28 = 30;
      v29 = 12;
      sub_803A5D4(&v26, v30, 0);
      v26 = 59;
      v27 = 44;
      v28 = 90;
      v29 = 12;
      v33 = 0;
      v32 = 11;
      v31 = (char *)&unk_200012A1;
      sub_803A5D4(&v26, v30, 0);
      v26 = 25;
      v27 = 60;
      v28 = 30;
      v29 = 12;
      v33 = 2;
      v32 = 3;
      v31 = (char *)&loc_805DBC8;
      sub_803A5D4(&v26, v30, 0);
      v26 = 59;
      v27 = 60;
      v28 = 90;
      v29 = 12;
      v33 = 0;
      v32 = 6;
      v31 = (char *)&unk_200012AC;
      sub_803A5D4(&v26, v30, 0);
      v33 = 2;
      if ( v35 )
      {
        v32 = 5;
        v12 = (const char *)&unk_805E21C;
      }
      else
      {
        v32 = 4;
        v12 = "ALT:";
      }
      v31 = (char *)v12;
      v26 = 25;
      v27 = 76;
      v28 = 30;
      v29 = 12;
      sub_803A5D4(&v26, v30, 0);
      v26 = 59;
      v27 = 76;
      v28 = 90;
      v29 = 12;
      v33 = 0;
      v32 = 8;
      v8 = (char *)&unk_200012B2;
    }
    else if ( byte_20001295 == 3 )
    {
      v30[0] = 7;
      v33 = 2;
      v32 = 5;
      if ( v35 )
        v17 = (const char *)&unk_805E244;
      else
        v17 = "NAME:";
      v31 = (char *)v17;
      v26 = 13;
      v27 = 12;
      v28 = 30;
      v29 = 12;
      sub_803A5D4(&v26, v30, 0);
      v26 = 47;
      v27 = 12;
      v28 = 102;
      v29 = 12;
      v33 = 0;
      v32 = 19;
      v31 = &byte_20001296;
      sub_803E4F4(12, 0, v30, 0x66u, &v37, (char *)&v36);
      sub_803A65E(&v26, v30, 0, v37, v36);
      v33 = 2;
      v32 = 5;
      if ( v35 )
        v18 = (const char *)&unk_805E254;
      else
        v18 = "SIZE:";
      v31 = (char *)v18;
      v26 = 13;
      v27 = 28;
      v28 = 30;
      v29 = 12;
      sub_803A5D4(&v26, v30, 0);
      v26 = 47;
      v27 = 28;
      v28 = 102;
      v29 = 12;
      v33 = 0;
      v32 = 6;
      v31 = (char *)&unk_200012A9;
      sub_803A5D4(&v26, v30, 0);
      v33 = 2;
      v32 = 5;
      if ( v35 )
        v19 = (const char *)&unk_805E264;
      else
        v19 = "DATE:";
      v31 = (char *)v19;
      v26 = 13;
      v27 = 44;
      v28 = 30;
      v29 = 12;
      sub_803A5D4(&v26, v30, 0);
      v26 = 47;
      v27 = 44;
      v28 = 102;
      v29 = 12;
      v33 = 0;
      v32 = 10;
      v31 = (char *)&unk_200012AF;
      sub_803A5D4(&v26, v30, 0);
      v26 = 47;
      v27 = 60;
      v28 = 48;
      v29 = 12;
      v33 = 0;
      v32 = 8;
      v8 = (char *)&unk_200012B9;
    }
    else
    {
      v30[0] = 7;
      v33 = 2;
      v32 = 5;
      if ( v35 )
        v20 = (const char *)&unk_805E244;
      else
        v20 = "NAME:";
      v31 = (char *)v20;
      v26 = 13;
      v27 = 12;
      v28 = 30;
      v29 = 12;
      sub_803A5D4(&v26, v30, 0);
      v26 = 47;
      v27 = 12;
      v28 = 102;
      v29 = 12;
      v33 = 0;
      v32 = 19;
      v31 = &byte_20001296;
      sub_803E4F4(12, 0, v30, 0x66u, &v37, (char *)&v36);
      sub_803A65E(&v26, v30, 0, v37, v36);
      v33 = 2;
      v32 = 5;
      if ( v35 )
        v21 = (const char *)&unk_805E274;
      else
        v21 = "FILE:";
      v31 = (char *)v21;
      v26 = 13;
      v27 = 28;
      v28 = 30;
      v29 = 12;
      sub_803A5D4(&v26, v30, 0);
      v26 = 47;
      v27 = 28;
      v28 = 102;
      v29 = 12;
      v33 = 0;
      v32 = 12;
      v31 = (char *)&unk_200012A9;
      sub_803A5D4(&v26, v30, 0);
      v33 = 2;
      v32 = 5;
      if ( v35 )
        v22 = (const char *)&unk_805E264;
      else
        v22 = "DATE:";
      v31 = (char *)v22;
      v26 = 13;
      v27 = 44;
      v28 = 30;
      v29 = 12;
      sub_803A5D4(&v26, v30, 0);
      v26 = 47;
      v27 = 44;
      v28 = 102;
      v29 = 12;
      v33 = 0;
      v32 = 10;
      v31 = (char *)&unk_200012B5;
      sub_803A5D4(&v26, v30, 0);
      v26 = 47;
      v27 = 60;
      v28 = 48;
      v29 = 12;
      v33 = 0;
      v32 = 8;
      v8 = &byte_200012BF;
    }
LABEL_71:
    v31 = v8;
    sub_803A5D4(&v26, v30, 0);
    goto LABEL_72;
  }
  v30[0] = 7;
  v33 = 0;
  if ( byte_20001296 )
  {
    v32 = 3;
    v13 = (const char *)&loc_805DBCC;
  }
  else
  {
    v32 = 7;
    v13 = "CALLER:";
  }
  v31 = (char *)v13;
  v26 = 13;
  v27 = 12;
  v28 = 42;
  v29 = 12;
  sub_803A5D4(&v26, v30, 0);
  v26 = 25;
  v27 = 28;
  v28 = 88;
  v29 = 12;
  v30[0] = 3;
  v33 = 0;
  v32 = 13;
  v31 = (char *)&unk_200012AA;
  sub_803A5D4(&v26, v30, 0);
  v14 = v38;
  if ( v38 != 3 )
    v14 = 7;
  v30[0] = v14;
  v26 = 25;
  v27 = 44;
  v28 = 126;
  v29 = 12;
  v33 = 0;
  v32 = 18;
  v31 = &byte_20001298;
  sub_803E4F4(12, 0, v30, 0x7Eu, &v37, (char *)&v36);
  sub_803A65E(&v26, v30, 0, v37, v36);
  v30[0] = 7;
  v33 = 0;
  if ( byte_20001296 )
  {
    v32 = 5;
    v15 = "FROM:";
  }
  else
  {
    v32 = 6;
    v15 = "RXRPT:";
  }
  v31 = (char *)v15;
  v26 = 13;
  v27 = 60;
  v28 = 36;
  v29 = 12;
  sub_803A5D4(&v26, v30, 0);
  v26 = 25;
  v27 = 76;
  v28 = 88;
  v29 = 12;
  v30[0] = 3;
  v33 = 0;
  v32 = 13;
  v31 = (char *)&unk_200012CA;
  sub_803A5D4(&v26, v30, 0);
  v16 = v38;
  if ( v38 != 3 )
    v16 = 7;
  v30[0] = v16;
  v26 = 25;
  v27 = 92;
  v28 = 126;
  v29 = 12;
  v33 = 0;
  v32 = 18;
  v31 = (char *)&unk_200012B8;
  sub_803E4F4(13, 0, v30, 0x7Eu, &v37, (char *)&v36);
  sub_803A65E(&v26, v30, 0, v37, v36);
LABEL_72:
  result = (unsigned __int8 *)(unsigned __int8)byte_200012D7;
  switch ( byte_200012D7 )
  {
    case 'f':
      sub_802FBE8(0xA4u, 9u, 25, 35, 1);
      v24 = 39;
      v25 = 7;
      break;
    case 'g':
      sub_802FBE8(0xA4u, 0x35u, 25, 35, 1);
      v24 = 39;
      v25 = 51;
      break;
    case 'h':
      sub_802FBE8(0xA4u, 0x63u, 25, 19, 1);
      v24 = 23;
      v25 = 97;
      break;
    default:
      return result;
  }
  return sub_802F002(0xA2u, v25, 29, v24);
}


// Function: sub_805E284 @ 0x0805E284
unsigned int sub_805E284()
{
  int v0; // r7
  unsigned int v1; // r3
  unsigned __int8 v2; // r0
  int v3; // r4
  char v4; // r5
  int v5; // r6
  char *v6; // r7
  unsigned int result; // r0
  unsigned __int8 v8; // [sp+0h] [bp-28h] BYREF
  char v9; // [sp+1h] [bp-27h]
  char v10; // [sp+2h] [bp-26h]
  char v11; // [sp+3h] [bp-25h]
  bool v12; // [sp+4h] [bp-24h] BYREF
  unsigned __int8 v13[4]; // [sp+8h] [bp-20h] BYREF
  int v14; // [sp+Ch] [bp-1Ch]
  unsigned __int8 v15; // [sp+10h] [bp-18h]
  char v16; // [sp+11h] [bp-17h]
  char v17; // [sp+12h] [bp-16h]

  v0 = sub_802EFF2(0, 0x55u, (unsigned __int8)byte_20001361);
  v17 = 0;
  v16 = 0;
  sub_80404A6(0, 0, &v12);
  if ( v12 )
    v2 = 7;
  else
    v2 = 3;
  v13[0] = v2;
  v8 = 6;
  v9 = 19;
  v10 = -66;
  v11 = 91;
  sub_803AC5C(&v8, 2u, 0, v1);
  v3 = 0;
  v4 = 25;
  v5 = 4;
  v6 = (char *)&unk_805E5E0 + 56 * v0;
  do
  {
    v8 = 12;
    v9 = v4;
    v10 = -82;
    v15 = (unsigned __int8)sub_803071C(*(unsigned __int8 **)&v6[28 * v12 + v3]);
    v14 = *(_DWORD *)&v6[28 * v12 + v3];
    result = sub_803A5D4(&v8, v13, 0);
    v4 += 14;
    v3 += 4;
    --v5;
  }
  while ( v5 );
  return result;
}


// Function: sub_805E33A @ 0x0805E33A
unsigned __int8 *sub_805E33A()
{
  int v0; // r5
  unsigned __int8 v1; // r0
  char *v2; // r5
  int v3; // r1
  bool v5; // [sp+8h] [bp-20h] BYREF
  unsigned __int8 v6[4]; // [sp+Ch] [bp-1Ch] BYREF
  unsigned __int8 v7[4]; // [sp+10h] [bp-18h] BYREF
  int v8; // [sp+14h] [bp-14h]
  unsigned __int8 v9; // [sp+18h] [bp-10h]
  char v10; // [sp+19h] [bp-Fh]
  char v11; // [sp+1Ah] [bp-Eh]

  v0 = sub_802EFF2(0, 0x55u, (unsigned __int8)byte_20001361);
  sub_805E284();
  v11 = 0;
  v10 = 1;
  sub_80404A6(0, 0, &v5);
  if ( v5 )
    v1 = 7;
  else
    v1 = 3;
  v7[0] = v1;
  v2 = (char *)&unk_805E5E0 + 56 * v0;
  v9 = (unsigned __int8)sub_803071C(*(unsigned __int8 **)&v2[28 * v5 + 20]);
  v8 = *(_DWORD *)&v2[28 * v5 + 20];
  if ( (unsigned __int8)byte_20001362 == 152 )
    v3 = 41;
  else
    v3 = 42;
  qmemcpy(v6, "{RD", 3);
  v6[3] = 23;
  return sub_803AA9A(v6, v3, v7, 0, 0, 0);
}


// Function: sub_805E4BA @ 0x0805E4BA
void sub_805E4BA()
{
  int v0; // r4
  char *v1; // r4
  int v2; // r1
  int v3; // r1
  bool v4; // [sp+8h] [bp-20h] BYREF
  unsigned __int8 v5; // [sp+Ch] [bp-1Ch] BYREF
  char v6; // [sp+Dh] [bp-1Bh]
  char v7; // [sp+Eh] [bp-1Ah]
  char v8; // [sp+Fh] [bp-19h]
  char v9[4]; // [sp+10h] [bp-18h] BYREF
  int v10; // [sp+14h] [bp-14h]
  unsigned __int8 v11; // [sp+18h] [bp-10h]
  char v12; // [sp+19h] [bp-Fh]
  char v13; // [sp+1Ah] [bp-Eh]

  v0 = sub_802EFF2(0, 0x55u, (unsigned __int8)byte_20001361);
  sub_805E284();
  v13 = 0;
  v12 = 1;
  sub_80404A6(v9, 0, &v4);
  v1 = (char *)&unk_805E5E0 + 56 * v0;
  v11 = (unsigned __int8)sub_803071C(*(unsigned __int8 **)&v1[28 * v4 + 16]);
  v10 = *(_DWORD *)&v1[28 * v4 + 16];
  if ( (unsigned __int8)byte_20001362 == 151 )
    v2 = 41;
  else
    v2 = 42;
  v5 = 10;
  v6 = 82;
  v7 = 54;
  v8 = 23;
  sub_803AA9A(&v5, v2, (unsigned __int8 *)v9, 0, 0, 0);
  v11 = (unsigned __int8)sub_803071C(*(unsigned __int8 **)&v1[28 * v4 + 20]);
  v10 = *(_DWORD *)&v1[28 * v4 + 20];
  if ( (unsigned __int8)byte_20001362 == 152 )
    v3 = 41;
  else
    v3 = 42;
  v5 = 66;
  v6 = 82;
  v7 = 54;
  v8 = 23;
  sub_803AA9A(&v5, v3, (unsigned __int8 *)v9, 0, 0, 0);
  v11 = (unsigned __int8)sub_803071C(*(unsigned __int8 **)&v1[28 * v4 + 24]);
  v10 = *(_DWORD *)&v1[28 * v4 + 24];
  JUMPOUT(0x805E48E);
}


// Function: sub_805F8B0 @ 0x0805F8B0
int sub_805F8B0()
{
  int v1; // [sp+0h] [bp-8h] BYREF

  sub_805E284();
  v1 = 127425048;
  sub_803A7F6((unsigned __int8 *)&v1, 0, (unsigned __int8)byte_20001363);
  return v1;
}


// Function: sub_805F8E2 @ 0x0805F8E2
unsigned int sub_805F8E2()
{
  int v0; // r4
  int v1; // r5
  int v2; // r6
  int v3; // r7
  int v4; // r8
  unsigned int v5; // r3
  unsigned __int8 v6; // r0
  char v7; // r0
  const char *v8; // r0
  char v9; // r4
  _BYTE *v10; // r5
  unsigned __int8 **v11; // r6
  int v12; // r7
  unsigned int result; // r0
  unsigned __int8 *v14; // r0
  unsigned __int8 v15; // [sp+0h] [bp-68h] BYREF
  char v16; // [sp+1h] [bp-67h]
  char v17; // [sp+2h] [bp-66h]
  char v18; // [sp+3h] [bp-65h]
  char v19; // [sp+4h] [bp-64h] BYREF
  bool v20; // [sp+5h] [bp-63h] BYREF
  char v21[4]; // [sp+8h] [bp-60h] BYREF
  void *v22; // [sp+Ch] [bp-5Ch]
  unsigned __int8 v23; // [sp+10h] [bp-58h]
  char v24; // [sp+11h] [bp-57h]
  char v25; // [sp+12h] [bp-56h]
  _BYTE v26[8]; // [sp+14h] [bp-54h] BYREF
  _BYTE v27[76]; // [sp+1Ch] [bp-4Ch] BYREF

  v26[0] = (unsigned __int8)byte_20001363 >> 7;
  v0 = ((unsigned __int8)byte_20001363 >> 6) & 1;
  v26[1] = (byte_20001363 & 0x40) != 0;
  v1 = ((unsigned __int8)byte_20001363 >> 5) & 1;
  v26[2] = (byte_20001363 & 0x20) != 0;
  v2 = ((unsigned __int8)byte_20001363 >> 4) & 1;
  v26[3] = (byte_20001363 & 0x10) != 0;
  v3 = ((unsigned __int8)byte_20001363 >> 3) & 1;
  v26[4] = (byte_20001363 & 8) != 0;
  v4 = ((unsigned __int8)byte_20001363 >> 2) & 1;
  v26[5] = (byte_20001363 & 4) != 0;
  ((void (__fastcall *)(_BYTE *, void *, int))loc_80306A8)(v27, &unk_805FA48, 48);
  sub_80404A6(&v19, 0, &v20);
  v21[0] = v19;
  v25 = 0;
  v24 = 0;
  v6 = v26[0] != 0;
  if ( v0 )
    ++v6;
  if ( v1 )
    ++v6;
  if ( v2 )
    ++v6;
  if ( v3 )
    ++v6;
  if ( v4 )
    ++v6;
  v15 = 6;
  v16 = 19;
  v17 = -66;
  if ( v6 >= 6u )
    v7 = 105;
  else
    v7 = 91;
  v18 = v7;
  sub_803AC5C(&v15, 2u, 0, v5);
  v15 = 12;
  v16 = 23;
  v17 = -82;
  v18 = 12;
  if ( v21[0] == 3 )
  {
    v23 = 19;
    v8 = "Function is active.";
  }
  else
  {
    v23 = 18;
    v8 = (const char *)&unk_805FA8C;
  }
  v22 = (void *)v8;
  sub_803A5D4(&v15, (unsigned __int8 *)v21, 0);
  v9 = 0;
  v10 = v26;
  v11 = (unsigned __int8 **)v27;
  v12 = 6;
  do
  {
    result = (unsigned __int8)*v10;
    if ( *v10 )
    {
      v15 = 24;
      v16 = 14 * v9 + 37;
      v17 = -94;
      if ( v21[0] == 3 )
      {
        v23 = (unsigned __int8)sub_803071C(*v11);
        v14 = *v11;
      }
      else
      {
        v23 = (unsigned __int8)sub_803071C(v11[1]);
        v14 = v11[1];
      }
      v22 = v14;
      result = sub_803A5D4(&v15, (unsigned __int8 *)v21, 0);
      ++v9;
    }
    v11 += 2;
    ++v10;
    --v12;
  }
  while ( v12 );
  return result;
}


// Function: sub_805FAA0 @ 0x0805FAA0
void sub_805FAA0()
{
  unsigned int v0; // r3
  char v1; // r0
  char v2; // r0
  void *v3; // r0
  char v4; // r0
  void *v5; // r0
  char v6; // r0
  char v7; // r0
  int v8; // r1
  int v9; // r0
  void *v10; // r0
  char v11; // r0
  bool v12; // zf
  unsigned __int8 v13[3]; // [sp+8h] [bp-38h] BYREF
  char v14; // [sp+Bh] [bp-35h]
  int v15; // [sp+Ch] [bp-34h] BYREF
  void *v16; // [sp+10h] [bp-30h]
  int v17; // [sp+14h] [bp-2Ch]
  bool v18; // [sp+18h] [bp-28h] BYREF
  int v19; // [sp+1Ch] [bp-24h] BYREF
  void *v20; // [sp+20h] [bp-20h]
  int v21; // [sp+24h] [bp-1Ch]
  int v22; // [sp+28h] [bp-18h] BYREF
  void *v23; // [sp+2Ch] [bp-14h]
  int v24; // [sp+30h] [bp-10h]

  sub_80404A6(0, 0, &v18);
  v13[0] = 6;
  v13[1] = 8;
  v13[2] = -66;
  v14 = 117;
  sub_803AC5C(v13, 2u, 1, v0);
  v13[0] = 114;
  v13[1] = 16;
  v13[2] = 60;
  v14 = 12;
  LOBYTE(v15) = 7;
  *(_WORD *)((char *)&v17 + 1) = 2;
  sub_802FD28((int)&unk_20001365, 10);
  LOBYTE(v17) = v1;
  v16 = &unk_20001365;
  sub_803A5D4(v13, (unsigned __int8 *)&v15, 0);
  qmemcpy(v13, "l\"B", sizeof(v13));
  *(_WORD *)((char *)&v17 + 1) = 2;
  LOBYTE(v15) = 7;
  sub_802FD28((int)&unk_2000136F, 11);
  LOBYTE(v17) = v2;
  v16 = &unk_2000136F;
  sub_803A5D4(v13, (unsigned __int8 *)&v15, 0);
  qmemcpy(v13, "f4", 2);
  v13[2] = 30;
  *(_WORD *)((char *)&v17 + 1) = 2;
  LOBYTE(v15) = 7;
  if ( v18 )
  {
    LOBYTE(v17) = 5;
    v3 = &unk_8062530;
  }
  else
  {
    LOBYTE(v17) = 4;
    v3 = &unk_8062538;
  }
  v16 = v3;
  sub_803A5D4(v13, (unsigned __int8 *)&v15, 0);
  v13[0] = -120;
  qmemcpy(&v13[1], "40", 2);
  *(_WORD *)((char *)&v17 + 1) = 0;
  LOBYTE(v15) = 7;
  sub_802FD28((int)&unk_2000137A, 8);
  LOBYTE(v17) = v4;
  v16 = &unk_2000137A;
  sub_803A5D4(v13, (unsigned __int8 *)&v15, 0);
  qmemcpy(v13, "fF", 2);
  v13[2] = 30;
  *(_WORD *)((char *)&v17 + 1) = 2;
  LOBYTE(v15) = 7;
  if ( v18 )
  {
    LOBYTE(v17) = 5;
    v5 = &unk_8062540;
  }
  else
  {
    LOBYTE(v17) = 4;
    v5 = &unk_8062548;
  }
  v16 = v5;
  sub_803A5D4(v13, (unsigned __int8 *)&v15, 0);
  v13[0] = -120;
  qmemcpy(&v13[1], "F*", 2);
  *(_WORD *)((char *)&v17 + 1) = 0;
  LOBYTE(v15) = 7;
  sub_802FD28((int)&unk_20001382, 7);
  LOBYTE(v17) = v6;
  v16 = &unk_20001382;
  sub_803A5D4(v13, (unsigned __int8 *)&v15, 0);
  qmemcpy(v13, "lX<", sizeof(v13));
  *(_WORD *)((char *)&v17 + 1) = 0;
  LOBYTE(v15) = 7;
  sub_802FD28((int)&unk_20001389, 10);
  LOBYTE(v17) = v7;
  v16 = &unk_20001389;
  sub_803A5D4(v13, (unsigned __int8 *)&v15, 0);
  if ( byte_20001363 < 0 )
  {
    if ( (byte_20001363 & 0x40) != 0 && (v8 = ((unsigned __int8)byte_20001363 >> 4) & 3) != 0 )
    {
      if ( v8 == 1 )
      {
        sub_802E7BC(
          0x16u,
          0x16u,
          (unsigned __int8)(((unsigned __int8)byte_20001364 >> 4) + 1),
          (unsigned __int8)((byte_20001364 & 0xF) + 1),
          ((unsigned __int8)byte_20001363 >> 6) & 1,
          0);
      }
      else if ( v8 == 2 )
      {
        sub_802E7BC(
          0x16u,
          0x16u,
          (unsigned __int8)(((unsigned __int8)byte_20001364 >> 4) + 1),
          (unsigned __int8)((byte_20001364 & 0xF) + 1),
          ((unsigned __int8)byte_20001363 >> 6) & 1,
          1);
      }
    }
    else
    {
      sub_802E7BC(
        0x16u,
        0x16u,
        0,
        (unsigned __int8)((byte_20001364 & 0xF) + 1),
        ((unsigned __int8)byte_20001363 >> 6) & 1,
        0);
    }
  }
  v13[0] = 11;
  v13[1] = 108;
  v13[2] = -78;
  v14 = 0;
  v15 = 0;
  v16 = 0;
  v17 = 0;
  v19 = 0;
  v20 = 0;
  v21 = 0;
  v22 = 0;
  v23 = 0;
  v24 = 0;
  sub_80404A6(0, (char *)&v22, 0);
  LOBYTE(v15) = 7;
  *(_WORD *)((char *)&v17 + 1) = 0;
  v9 = (unsigned __int8)byte_20001393 >> 5;
  if ( v9 == 2 )
  {
    LOBYTE(v17) = 4;
    v16 = &unk_8062550;
    LOBYTE(v19) = 3;
    LOBYTE(v21) = byte_200013B6;
    v20 = &unk_200013A9;
    LOBYTE(v24) = byte_200013A8;
    v10 = &unk_20001394;
LABEL_23:
    v23 = v10;
    goto LABEL_24;
  }
  if ( v9 == 3 )
  {
    LOBYTE(v17) = 4;
    v16 = &unk_8062558;
    if ( byte_2000104D < 0 )
      v11 = 6;
    else
      v11 = 3;
    LOBYTE(v19) = v11;
    LOBYTE(v21) = byte_200013A8;
    v20 = &unk_20001394;
    LOBYTE(v22) = 3;
    v10 = 0;
    LOBYTE(v24) = 0;
    goto LABEL_23;
  }
LABEL_24:
  v12 = v16 == 0;
  if ( v16 )
    v12 = v20 == 0;
  if ( !v12 )
  {
    sub_803A5D4(v13, (unsigned __int8 *)&v15, 0);
    v13[0] = sub_802FD88((unsigned __int8)v15, (int)v16, (unsigned __int8)v17, 0, 0) + 13;
    v13[2] = -80 - sub_802FD88((unsigned __int8)v15, (int)v16, (unsigned __int8)v17, 0, 0);
    sub_803A6F0((int)v13, (char *)&v19, (char *)&v22, 0, (unsigned __int8)byte_200013B7, (byte_20001393 & 0x10) == 0);
  }
}


// Function: sub_805FE70 @ 0x0805FE70
int __fastcall sub_805FE70(int a1, int a2, int a3, int a4)
{
  bool v8; // zf
  char *v9; // r0
  _DWORD v11[6]; // [sp+0h] [bp-18h] BYREF

  v11[0] = a4;
  sub_8030648(v11, 3u);
  if ( a1 )
  {
    BYTE1(v11[0]) = -1;
    if ( byte_20001360 )
    {
      LOBYTE(v11[0]) = byte_20001360;
      v8 = byte_20001360 == 2;
      if ( byte_20001360 != 2 )
        v8 = byte_20001360 == 3;
      if ( v8 )
      {
        sub_8060CD6(a2, a3, v11);
      }
      else if ( byte_20001360 == 4 )
      {
        sub_8060D08(a2, a3, v11);
      }
      else
      {
        if ( byte_20001360 != 7 )
          goto LABEL_55;
        sub_8060D1E(a2, a3, v11);
      }
    }
    else if ( byte_2000128E )
    {
      LOBYTE(v11[0]) = byte_2000128E;
      switch ( byte_2000128E )
      {
        case 1:
          sub_8060C4C(a2, a3, v11);
          break;
        case 0:
LABEL_55:
          LOBYTE(v11[0]) = -1;
          break;
        case 3:
          sub_8060C62(a2, a3, v11);
          break;
        default:
          if ( (unsigned __int8)byte_2000128E >= 3u )
          {
            if ( byte_2000128E == 5 )
            {
              sub_8060CC0(a2, a3, v11);
            }
            else
            {
              if ( (unsigned __int8)byte_2000128E >= 5u )
                goto LABEL_55;
              sub_8060C8E(a2, a3, v11);
            }
          }
          else
          {
            sub_8060C78(a2, a3, v11);
          }
          break;
      }
    }
    else
    {
      v9 = sub_8040724();
      LOBYTE(v11[0]) = *v9;
      switch ( *v9 )
      {
        case 1:
          sub_806011C(a2, a3, v9, v11);
          break;
        case 2:
          sub_8060180(a2, a3, v9, v11);
          break;
        case 3:
          sub_80601D4(a2, a3, v9, v11);
          break;
        case 4:
          sub_80601EE(a2, a3, v9, v11);
          break;
        case 5:
        case 6:
          sub_8060208(a2, a3, v9, v11);
          break;
        case 7:
          sub_806025C(a2, a3, v9, v11);
          break;
        case 8:
          sub_8060370(a2, a3, v9, v11);
          break;
        case 9:
          sub_8060356(a2, a3, v9, v11);
          break;
        case 10:
          sub_8060276(a2, a3, v9, v11);
          break;
        case 11:
          sub_8060290(a2, a3, v9, v11);
          break;
        case 12:
          sub_80602AA(a2, a3, v9, v11);
          break;
        case 13:
          sub_80602C4(a2, a3, v9, v11);
          break;
        case 14:
          sub_806038A(a2, a3, v9, v11);
          break;
        case 15:
          sub_80602DE(a2, a3, v9, v11);
          break;
        case 16:
          sub_80602F8(a2, a3, v9, v11);
          break;
        case 17:
          sub_806033C(a2, a3, v9, v11);
          break;
        case 18:
          sub_80603D8(a2, a3, v9, v11);
          break;
        case 19:
          sub_80605D8(a2, a3, v9, v11);
          break;
        case 20:
          sub_80605F2(a2, a3, v9, v11);
          break;
        case 21:
          sub_80603A4(a2, a3, v9, v11);
          break;
        case 22:
          sub_80603BE(a2, a3, v9, v11);
          break;
        case 23:
          sub_806060C(a2, a3, v9, v11);
          break;
        case 24:
          sub_8060630(a2, a3, v9, v11);
          break;
        case 25:
          sub_806067E(a2, a3, v9, v11);
          break;
        case 26:
          sub_8060698(a2, a3, v9, v11);
          break;
        case 27:
          sub_8060664(a2, a3, v9, v11);
          break;
        case 28:
          sub_806064A(a2, a3, v9, v11);
          break;
        case 31:
          sub_80606DC(a2, a3, v9, v11);
          break;
        case 32:
          sub_80606F6(a2, a3, v9, v11);
          break;
        default:
          goto LABEL_55;
      }
    }
  }
  *(_WORD *)a4 = v11[0];
  *(_BYTE *)(a4 + 2) = BYTE2(v11[0]);
  return v11[0];
}


// Function: sub_806011C @ 0x0806011C
int __fastcall sub_806011C(char a1, unsigned int a2, int a3)
{
  int v3; // r4
  unsigned int v4; // r4
  bool v5; // cf
  unsigned int v6; // r4
  int v7; // r4

  v3 = *(unsigned __int8 *)(a3 + 2);
  if ( v3 == 1 )
  {
    if ( byte_200010DC == 10 )
    {
      v4 = (unsigned __int8)(a1 + 103);
      v5 = v4 >= 0x2F;
      if ( v4 < 0x2F )
        v5 = a2 - 57 >= 0x19;
      if ( v5 )
      {
        v6 = 68;
        goto LABEL_19;
      }
      goto LABEL_13;
    }
LABEL_10:
    v6 = 48;
    goto LABEL_19;
  }
  if ( v3 == 2 )
    goto LABEL_10;
  if ( byte_200010DC )
  {
    if ( byte_200010DC != 3 )
    {
LABEL_13:
      v6 = 88;
      goto LABEL_19;
    }
    v7 = HIBYTE(word_200010FF);
  }
  else
  {
    v7 = (unsigned __int8)byte_200010F6;
  }
  if ( v7 )
    v6 = 90;
  else
    v6 = 98;
LABEL_19:
  if ( a2 >= v6 )
    JUMPOUT(0x80601D0);
  return sub_8060710();
}


// Function: sub_8060180 @ 0x08060180
int __fastcall sub_8060180(int a1, unsigned int a2, int a3)
{
  int v3; // r4
  unsigned int v4; // r4
  int v5; // r4

  v3 = *(unsigned __int8 *)(a3 + 2);
  if ( v3 == 1 )
  {
    if ( byte_200010DC == 10 )
    {
      v4 = 68;
      goto LABEL_15;
    }
    goto LABEL_6;
  }
  if ( v3 == 2 )
  {
LABEL_6:
    v4 = 48;
    goto LABEL_15;
  }
  if ( !byte_200010DC )
  {
    v5 = (unsigned __int8)byte_200010F6;
    goto LABEL_12;
  }
  if ( byte_200010DC == 3 )
  {
    v5 = HIBYTE(word_200010FF);
LABEL_12:
    if ( v5 )
      v4 = 90;
    else
      v4 = 98;
    goto LABEL_15;
  }
  v4 = 88;
LABEL_15:
  if ( a2 >= v4 )
    return sub_8060814();
  else
    return sub_8060786();
}


// Function: sub_80601D4 @ 0x080601D4
int __fastcall sub_80601D4(int a1, int a2, int a3, _BYTE *a4)
{
  int result; // r0

  *a4 = 3;
  result = sub_8060D34(a1, a2, &unk_80667D8, 17);
  if ( result != 255 )
    a4[1] = result;
  return result;
}


// Function: sub_80601EE @ 0x080601EE
int __fastcall sub_80601EE(int a1, int a2, int a3, _BYTE *a4)
{
  int result; // r0

  *a4 = 4;
  result = sub_8060D34(a1, a2, &unk_8066830, 16);
  if ( result != 255 )
    a4[1] = result;
  return result;
}


// Function: sub_8060208 @ 0x08060208
int __fastcall sub_8060208(int a1, int a2, _BYTE *a3, _BYTE *a4)
{
  int v7; // r3
  void *v8; // r2
  int result; // r0

  *a4 = *a3;
  if ( byte_20001072 )
  {
    if ( byte_20001073 )
    {
      v7 = 9;
      v8 = &unk_8066880;
    }
    else
    {
      v7 = 5;
      v8 = &unk_80668B0;
    }
  }
  else
  {
    v7 = 2;
    v8 = &unk_80668CC;
  }
  result = sub_8060D34(a1, a2, v8, v7);
  if ( result == 255 )
    result = sub_8060D34(a1, a2, &unk_80668D8, 4);
  if ( result != 255 )
    a4[1] = result;
  return result;
}


// Function: sub_806025C @ 0x0806025C
int __fastcall sub_806025C(int a1, int a2, int a3, _BYTE *a4)
{
  int result; // r0

  *a4 = 7;
  result = sub_8060D34(a1, a2, 134614652, 8);
  if ( result != 255 )
    a4[1] = result;
  return result;
}


// Function: sub_8060276 @ 0x08060276
int __fastcall sub_8060276(int a1, int a2, int a3, _BYTE *a4)
{
  int result; // r0

  *a4 = 10;
  result = sub_8060D34(a1, a2, &unk_80668EC, 5);
  if ( result != 255 )
    a4[1] = result;
  return result;
}


// Function: sub_8060290 @ 0x08060290
int __fastcall sub_8060290(int a1, int a2, int a3, _BYTE *a4)
{
  int result; // r0

  *a4 = 11;
  result = sub_8060D34(a1, a2, &unk_8066908, 9);
  if ( result != 255 )
    a4[1] = result;
  return result;
}


// Function: sub_80602AA @ 0x080602AA
int __fastcall sub_80602AA(int a1, int a2, int a3, _BYTE *a4)
{
  int result; // r0

  *a4 = 12;
  result = sub_8060D34(a1, a2, &unk_8066938, 12);
  if ( result != 255 )
    a4[1] = result;
  return result;
}


// Function: sub_80602C4 @ 0x080602C4
int __fastcall sub_80602C4(int a1, int a2, int a3, _BYTE *a4)
{
  int result; // r0

  *a4 = 13;
  result = sub_8060D34(a1, a2, &unk_8066974, 5);
  if ( result != 255 )
    a4[1] = result;
  return result;
}


// Function: sub_80602DE @ 0x080602DE
int __fastcall sub_80602DE(int a1, int a2, int a3, _BYTE *a4)
{
  int result; // r0

  *a4 = 15;
  result = sub_8060D34(a1, a2, &unk_8066990, 8);
  if ( result != 255 )
    a4[1] = result;
  return result;
}


// Function: sub_80602F8 @ 0x080602F8
int __fastcall sub_80602F8(int a1, int a2, int a3, _BYTE *a4)
{
  int result; // r0

  *a4 = 16;
  result = sub_8060D34(a1, a2, &unk_8060314, 8);
  if ( result != 255 )
    a4[1] = result;
  return result;
}


// Function: sub_806033C @ 0x0806033C
int __fastcall sub_806033C(int a1, int a2, int a3, _BYTE *a4)
{
  int result; // r0

  *a4 = 17;
  result = sub_8060D34(a1, a2, &unk_80669B8, 9);
  if ( result != 255 )
    a4[1] = result;
  return result;
}


// Function: sub_8060356 @ 0x08060356
int __fastcall sub_8060356(int a1, int a2, int a3, _BYTE *a4)
{
  int result; // r0

  *a4 = 9;
  result = sub_8060D34(a1, a2, &unk_8060E7C, 8);
  if ( result != 255 )
    a4[1] = result;
  return result;
}


// Function: sub_8060370 @ 0x08060370
int __fastcall sub_8060370(int a1, int a2, int a3, _BYTE *a4)
{
  int result; // r0

  *a4 = 8;
  result = sub_8060D34(a1, a2, &unk_8060E7C, 8);
  if ( result != 255 )
    a4[1] = result;
  return result;
}


// Function: sub_806038A @ 0x0806038A
int __fastcall sub_806038A(int a1, int a2, int a3, _BYTE *a4)
{
  int result; // r0

  *a4 = 14;
  result = sub_8060D34(a1, a2, &unk_80669E8, 9);
  if ( result != 255 )
    a4[1] = result;
  return result;
}


// Function: sub_80603A4 @ 0x080603A4
int __fastcall sub_80603A4(int a1, int a2, int a3, _BYTE *a4)
{
  int result; // r0

  *a4 = 21;
  result = sub_8060D34(a1, a2, &unk_8066A18, 5);
  if ( result != 255 )
    a4[1] = result;
  return result;
}


// Function: sub_80603BE @ 0x080603BE
int __fastcall sub_80603BE(int a1, int a2, int a3, _BYTE *a4)
{
  int result; // r0

  *a4 = 22;
  result = sub_8060D34(a1, a2, &unk_8066A34, 5);
  if ( result != 255 )
    a4[1] = result;
  return result;
}


// Function: sub_80603D8 @ 0x080603D8
__int64 __fastcall sub_80603D8(signed int a1, int a2, int a3, _BYTE *a4)
{
  int v7; // r7
  int v8; // r0
  int v9; // r5
  int v10; // r3
  void *v11; // r2
  void *v12; // r2
  void *v13; // r2
  int v15; // r1
  char *v16; // r2
  int v17; // r12
  char v18; // r1
  __int64 v19; // [sp+0h] [bp-28h]

  v7 = 34;
  *a4 = 18;
  a4[2] = -1;
  v8 = sub_8060D34(a1, a2, &unk_8066A50, 6);
  LOBYTE(v9) = v8;
  if ( v8 != 255 )
  {
    if ( v8 == 17 )
    {
      v15 = 0;
      if ( byte_20001F72 )
      {
        v16 = &byte_20001C01;
        LODWORD(v19) = (unsigned __int8)(byte_20001C01 - 4);
        while ( 1 )
        {
          v17 = !byte_2000106D || v15 ? (unsigned __int8)*v16 : (unsigned __int8)(byte_20001C01 - 4);
          if ( a1 >= v7 && a1 < v17 + v7
            || v15 == (unsigned __int8)byte_20001F72 - 1 && v7 < a1 && (unsigned int)a1 < 0xA6 )
          {
            break;
          }
          v7 = (unsigned __int8)(v7 + v17);
          ++v15;
          v16 += 2;
          if ( v15 >= (unsigned __int8)byte_20001F72 )
            goto LABEL_33;
        }
        v18 = byte_20001F73 + v15;
        if ( !v17 )
          --v18;
        a4[2] = v18;
      }
LABEL_33:
      if ( sub_8030588((int)&dword_20001044 + (unsigned __int8)byte_20001F73 + 46, (unsigned __int8)byte_20001F72, 21) )
        a4[2] |= 0x80u;
    }
    goto LABEL_15;
  }
  if ( byte_2000106D == 2 )
  {
    v10 = 17;
    v11 = &unk_806050C;
  }
  else
  {
    v10 = 13;
    v11 = &unk_8060564;
  }
  v9 = sub_8060D34(a1, a2, v11, v10);
  if ( v9 == 255 )
  {
    v12 = (byte_20001119 & 0x20) != 0 ? &unk_80605A8 : &unk_80605B4;
    v9 = sub_8060D34(a1, a2, v12, 2);
    if ( v9 == 255 )
    {
      if ( (byte_20001119 & 0x10) != 0 )
        v13 = &unk_80605CC;
      else
        v13 = &unk_80605C0;
      v9 = sub_8060D34(a1, a2, v13, 2);
    }
  }
  if ( v9 != 255 )
LABEL_15:
    a4[1] = v9;
  return v19;
}


// Function: sub_80605D8 @ 0x080605D8
int __fastcall sub_80605D8(int a1, int a2, int a3, _BYTE *a4)
{
  int result; // r0

  *a4 = 19;
  result = sub_8060D34(a1, a2, &unk_8060EA4, 5);
  if ( result != 255 )
    a4[1] = result;
  return result;
}


// Function: sub_80605F2 @ 0x080605F2
int __fastcall sub_80605F2(int a1, int a2, int a3, _BYTE *a4)
{
  int result; // r0

  *a4 = 20;
  result = sub_8060D34(a1, a2, &unk_8060EC0, 5);
  if ( result != 255 )
    a4[1] = result;
  return result;
}


// Function: sub_806060C @ 0x0806060C
int __fastcall sub_806060C(int result, int a2, int a3, _BYTE *a4)
{
  *a4 = 23;
  if ( !byte_2000106D )
  {
    result = sub_8060D34(result, a2, &unk_8060EDC, 2);
    if ( result != 255 )
      a4[1] = result;
  }
  return result;
}


// Function: sub_8060630 @ 0x08060630
int __fastcall sub_8060630(int a1, int a2, int a3, _BYTE *a4)
{
  int result; // r0

  *a4 = 24;
  result = sub_8060D34(a1, a2, &unk_8060EE8, 5);
  if ( result != 255 )
    a4[1] = result;
  return result;
}


// Function: sub_806064A @ 0x0806064A
int __fastcall sub_806064A(int a1, int a2, int a3, _BYTE *a4)
{
  int result; // r0

  *a4 = 28;
  result = sub_8060D34(a1, a2, &unk_8060F04, 4);
  if ( result != 255 )
    a4[1] = result;
  return result;
}


// Function: sub_8060664 @ 0x08060664
int __fastcall sub_8060664(int a1, int a2, int a3, _BYTE *a4)
{
  int result; // r0

  *a4 = 27;
  result = sub_8060D34(a1, a2, &unk_8060F18, 5);
  if ( result != 255 )
    a4[1] = result;
  return result;
}


// Function: sub_806067E @ 0x0806067E
int __fastcall sub_806067E(int a1, int a2, int a3, _BYTE *a4)
{
  int result; // r0

  *a4 = 25;
  result = sub_8060D34(a1, a2, &unk_8060F34, 8);
  if ( result != 255 )
    a4[1] = result;
  return result;
}


// Function: sub_8060698 @ 0x08060698
int __fastcall sub_8060698(int a1, int a2, int a3, _BYTE *a4)
{
  int result; // r0
  void *v8; // r2

  *a4 = 26;
  result = sub_8060D34(a1, a2, &unk_8060F5C, 3);
  if ( result == 255 )
  {
    if ( byte_2000108F )
      v8 = &unk_8060F8C;
    else
      v8 = &unk_8060F6C;
    result = sub_8060D34(a1, a2, v8, 6);
  }
  if ( result != 255 )
    a4[1] = result;
  return result;
}


// Function: sub_80606DC @ 0x080606DC
int __fastcall sub_80606DC(int a1, int a2, int a3, _BYTE *a4)
{
  int result; // r0

  *a4 = 31;
  result = sub_8060D34(a1, a2, &unk_8060F04, 4);
  if ( result != 255 )
    a4[1] = result;
  return result;
}


// Function: sub_80606F6 @ 0x080606F6
int __fastcall sub_80606F6(int a1, int a2, int a3, _BYTE *a4)
{
  int result; // r0

  *a4 = 32;
  result = sub_8060D34(a1, a2, &unk_8060FAC, 5);
  if ( result != 255 )
    a4[1] = result;
  return result;
}


// Function: sub_8060710 @ 0x08060710
int __fastcall sub_8060710(int a1, int a2, int a3, int a4)
{
  int v7; // r0
  void *v8; // r2
  bool v9; // zf
  void *v10; // r2

  v7 = sub_8060D34(a1, a2, &unk_8060D94, 5);
  if ( v7 == 255 )
  {
    if ( byte_200010A4
      || ((byte_2000107E & 1) != 0 || byte_200010E1 == 2 ? (v8 = &unk_8060DC4) : (v8 = &unk_8060DB0),
          v7 = sub_8060D34(a1, a2, v8, 4),
          v7 == 255) )
    {
      if ( byte_200010DC == 10 )
        return a4;
      v9 = byte_200010DC == 0;
      if ( byte_200010DC )
        v9 = byte_200010DC == 3;
      if ( v9 )
        v10 = &unk_8060DD8;
      else
        v10 = &unk_8060DE8;
      v7 = sub_8060D34(a1, a2, v10, 3);
    }
  }
  if ( v7 != 255 )
    *(_BYTE *)(a4 + 1) = v7;
  return a4;
}


// Function: sub_8060786 @ 0x08060786
int __fastcall sub_8060786(int a1, int a2, int a3, int a4)
{
  int v7; // r0
  bool v8; // zf
  void *v9; // r2

  v7 = sub_8060D34(a1, a2, &unk_8060DF8, 4);
  if ( v7 == 255 )
  {
    if ( byte_2000107A < 0 )
    {
      v7 = sub_8060D34(a1, a2, &unk_8060E40, 7);
      if ( v7 != 255 )
        goto LABEL_16;
      if ( byte_200010DC == 10 )
        return a4;
      if ( byte_200010DC )
        v9 = &unk_8060E70;
      else
        v9 = &unk_8060E64;
    }
    else
    {
      v7 = sub_8060D34(a1, a2, &unk_8060E0C, 5);
      if ( v7 != 255 )
        goto LABEL_16;
      if ( byte_200010DC == 10 )
        return a4;
      v8 = byte_200010DC == 0;
      if ( byte_200010DC )
        v8 = byte_200010DC == 3;
      if ( v8 )
        v9 = &unk_8060E28;
      else
        v9 = &unk_8060E34;
    }
    v7 = sub_8060D34(a1, a2, v9, 2);
  }
LABEL_16:
  if ( v7 != 255 )
    *(_BYTE *)(a4 + 1) = v7;
  return a4;
}


// Function: sub_8060814 @ 0x08060814
int __fastcall sub_8060814(int a1, int a2, int a3, _BYTE *a4)
{
  int v5; // r3
  int result; // r0
  int v7; // r3
  void *v8; // r2

  v5 = *(unsigned __int8 *)(a3 + 1);
  *a4 = v5;
  switch ( v5 )
  {
    case 0:
    case 3:
      result = sub_80608E0(a1, a2, a4);
      break;
    case 1:
      result = sub_8060956(a1, a2, a3, a4);
      break;
    case 2:
      result = sub_8060992(a1, a2, a3, a4);
      break;
    case 4:
      result = sub_8060932(a1, a2, a3, a4);
      break;
    case 5:
      result = sub_80609F6(a1, a2, a3, a4);
      break;
    case 6:
      v7 = 2;
      v8 = &unk_8061094;
      goto LABEL_13;
    case 7:
      result = sub_80609C6(a1, a2, a3, a4);
      break;
    case 8:
      result = sub_8060A1A(a1, a2, a3, a4);
      break;
    case 9:
      result = sub_8060B3A(a1, a2, a3, a4);
      break;
    case 10:
      result = sub_8060AAA(a1, a2, a3, a4);
      break;
    case 11:
      result = sub_8060A62(a1, a2, a3, a4);
      break;
    case 12:
      v7 = 5;
      v8 = &unk_80610A0;
LABEL_13:
      result = sub_8060D34(a1, a2, v8, v7);
      if ( result != 255 )
        a4[1] = result;
      break;
    case 13:
      result = sub_8060A3E(a1, a2, a3, a4);
      break;
    case 14:
      result = sub_8060B16(a1, a2, a3, a4);
      break;
    case 15:
      result = sub_8060A86(a1, a2, a3, a4);
      break;
    case 16:
      result = sub_8060AF2(a1, a2, a3, a4);
      break;
    case 17:
      result = sub_8060B74(a1, a2, a3, a4);
      break;
    case 18:
      result = sub_8060C04(a1, a2, a3, a4);
      break;
    case 19:
      result = sub_8060C28(a1, a2, a3, a4);
      break;
    default:
      result = 255;
      *a4 = -1;
      break;
  }
  return result;
}


// Function: sub_80608E0 @ 0x080608E0
int __fastcall sub_80608E0(int a1, int a2, int a3)
{
  int v6; // r3
  void *v7; // r2
  int result; // r0

  if ( byte_200010DC )
  {
    if ( byte_200010DC != 3 || !HIBYTE(word_200010FF) )
      goto LABEL_3;
  }
  else if ( !byte_200010F6 )
  {
LABEL_3:
    v6 = 6;
    v7 = &unk_8060FC8;
LABEL_4:
    result = sub_8060D34(a1, a2, v7, v6);
    goto LABEL_5;
  }
  result = sub_8060D34(a1, a2, &unk_8060FC8, 6);
  if ( result == 255 )
  {
    v6 = 2;
    v7 = &unk_8060FE8;
    goto LABEL_4;
  }
LABEL_5:
  if ( result != 255 )
    *(_BYTE *)(a3 + 1) = result;
  return result;
}


// Function: sub_8060932 @ 0x08060932
int __fastcall sub_8060932(int a1, int a2, int a3, int a4)
{
  int result; // r0

  result = sub_8060D34(a1, a2, &unk_8060FF4, 2);
  if ( result == 255 )
  {
    result = *(unsigned __int8 *)(a4 + 1);
    if ( result == 255 )
      JUMPOUT(0x80609EA);
  }
  else
  {
    *(_BYTE *)(a4 + 1) = result;
  }
  return result;
}


// Function: sub_8060956 @ 0x08060956
int __fastcall sub_8060956(int a1, int a2, int a3, int a4)
{
  int result; // r0
  int v8; // r3
  void *v9; // r2

  result = sub_8060D34(a1, a2, &unk_8061000, 4);
  if ( result == 255 )
  {
    if ( byte_200010F6 )
    {
      v8 = 3;
      v9 = &unk_8061048;
    }
    else
    {
      v8 = 10;
      v9 = &unk_8061014;
    }
    result = sub_8060D34(a1, a2, v9, v8);
  }
  if ( result != 255 )
    *(_BYTE *)(a4 + 1) = result;
  return result;
}


// Function: sub_8060992 @ 0x08060992
int __fastcall sub_8060992(int a1, int a2, int a3, int a4)
{
  int result; // r0

  result = sub_8060D34(a1, a2, &unk_8061058, 9);
  if ( result == 255 )
  {
    result = (unsigned __int8)byte_200010F6;
    if ( !byte_200010F6 )
      return result;
    result = sub_8060D34(a1, a2, &unk_8061088, 2);
  }
  if ( result != 255 )
    *(_BYTE *)(a4 + 1) = result;
  return result;
}


// Function: sub_80609C6 @ 0x080609C6
int __fastcall sub_80609C6(int a1, int a2, int a3, int a4)
{
  int result; // r0

  result = sub_8060D34(a1, a2, &unk_8060FF4, 2);
  if ( result == 255 )
  {
    result = *(unsigned __int8 *)(a4 + 1);
    if ( result == 255 )
      return sub_80608E0(a1, a2, a4);
  }
  else
  {
    *(_BYTE *)(a4 + 1) = result;
  }
  return result;
}


// Function: sub_80609F6 @ 0x080609F6
int __fastcall sub_80609F6(int a1, int a2, int a3, int a4)
{
  int result; // r0

  result = sub_8060D34(a1, a2, &unk_8060FF4, 2);
  if ( result == 255 )
  {
    result = *(unsigned __int8 *)(a4 + 1);
    if ( result == 255 )
      JUMPOUT(0x80609EA);
  }
  else
  {
    *(_BYTE *)(a4 + 1) = result;
  }
  return result;
}


// Function: sub_8060A1A @ 0x08060A1A
int __fastcall sub_8060A1A(int a1, int a2, int a3, int a4)
{
  int result; // r0

  result = sub_8060D34(a1, a2, &unk_8060FF4, 2);
  if ( result == 255 )
  {
    result = *(unsigned __int8 *)(a4 + 1);
    if ( result == 255 )
      JUMPOUT(0x80609EA);
  }
  else
  {
    *(_BYTE *)(a4 + 1) = result;
  }
  return result;
}


// Function: sub_8060A3E @ 0x08060A3E
int __fastcall sub_8060A3E(int a1, int a2, int a3, int a4)
{
  int result; // r0

  result = sub_8060D34(a1, a2, &unk_8060FF4, 2);
  if ( result == 255 )
  {
    result = *(unsigned __int8 *)(a4 + 1);
    if ( result == 255 )
      JUMPOUT(0x80609EA);
  }
  else
  {
    *(_BYTE *)(a4 + 1) = result;
  }
  return result;
}


// Function: sub_8060A62 @ 0x08060A62
int __fastcall sub_8060A62(int a1, int a2, int a3, int a4)
{
  int result; // r0

  result = sub_8060D34(a1, a2, &unk_8060FF4, 2);
  if ( result == 255 )
  {
    result = *(unsigned __int8 *)(a4 + 1);
    if ( result == 255 )
      JUMPOUT(0x80609EA);
  }
  else
  {
    *(_BYTE *)(a4 + 1) = result;
  }
  return result;
}


// Function: sub_8060A86 @ 0x08060A86
int __fastcall sub_8060A86(int a1, int a2, int a3, int a4)
{
  int result; // r0

  result = sub_8060D34(a1, a2, &unk_8060FF4, 2);
  if ( result == 255 )
  {
    result = *(unsigned __int8 *)(a4 + 1);
    if ( result == 255 )
      JUMPOUT(0x80609EA);
  }
  else
  {
    *(_BYTE *)(a4 + 1) = result;
  }
  return result;
}


// Function: sub_8060AAA @ 0x08060AAA
int __fastcall sub_8060AAA(int a1, int a2, int a3, int a4)
{
  void *v7; // r2
  int result; // r0

  if ( byte_2000104E != 2 || byte_2000107A < 0 )
    v7 = &unk_80610BC;
  else
    v7 = &unk_80610C8;
  result = sub_8060D34(a1, a2, v7, 2);
  if ( result == 255 )
    result = sub_8060D34(a1, a2, &unk_80610D4, 2);
  if ( result != 255 )
    *(_BYTE *)(a4 + 1) = result;
  return result;
}


// Function: sub_8060AF2 @ 0x08060AF2
int __fastcall sub_8060AF2(int a1, int a2, int a3, int a4)
{
  int result; // r0

  result = sub_8060D34(a1, a2, &unk_8060FF4, 2);
  if ( result == 255 )
  {
    result = *(unsigned __int8 *)(a4 + 1);
    if ( result == 255 )
      JUMPOUT(0x80609EA);
  }
  else
  {
    *(_BYTE *)(a4 + 1) = result;
  }
  return result;
}


// Function: sub_8060B16 @ 0x08060B16
int __fastcall sub_8060B16(int a1, int a2, int a3, int a4)
{
  int result; // r0

  result = sub_8060D34(a1, a2, &unk_8060FF4, 2);
  if ( result == 255 )
  {
    result = *(unsigned __int8 *)(a4 + 1);
    if ( result == 255 )
      JUMPOUT(0x80609EA);
  }
  else
  {
    *(_BYTE *)(a4 + 1) = result;
  }
  return result;
}


// Function: sub_8060B3A @ 0x08060B3A
int __fastcall sub_8060B3A(int a1, int a2, int a3, int a4)
{
  int result; // r0
  void *v8; // r2

  sub_80608E0(a1, a2, a4);
  result = *(unsigned __int8 *)(a4 + 1);
  if ( result == 255 )
  {
    if ( byte_200010E1 )
      v8 = &unk_80610E0;
    else
      v8 = &unk_8060FF4;
    result = sub_8060D34(a1, a2, v8, 2);
    if ( result != 255 )
      *(_BYTE *)(a4 + 1) = result;
  }
  return result;
}


// Function: sub_8060B74 @ 0x08060B74
int __fastcall sub_8060B74(int a1, int a2, int a3, int a4)
{
  int result; // r0
  void *v8; // r2

  sub_80608E0(a1, a2, a4);
  result = *(unsigned __int8 *)(a4 + 1);
  if ( result == 255 )
  {
    if ( byte_200010E1 == 1 )
      v8 = &unk_80610EC;
    else
      v8 = &unk_80610F8;
    result = sub_8060D34(a1, a2, v8, 2);
    if ( result != 255 )
      *(_BYTE *)(a4 + 1) = result;
  }
  return result;
}


// Function: sub_8060C04 @ 0x08060C04
int __fastcall sub_8060C04(int a1, int a2, int a3, int a4)
{
  int result; // r0

  result = sub_8060D34(a1, a2, &unk_8060FF4, 2);
  if ( result == 255 )
  {
    result = *(unsigned __int8 *)(a4 + 1);
    if ( result == 255 )
      JUMPOUT(0x80609EA);
  }
  else
  {
    *(_BYTE *)(a4 + 1) = result;
  }
  return result;
}


// Function: sub_8060C28 @ 0x08060C28
int __fastcall sub_8060C28(int a1, int a2, int a3, int a4)
{
  int result; // r0

  result = sub_8060D34(a1, a2, &unk_8060FF4, 2);
  if ( result == 255 )
  {
    result = *(unsigned __int8 *)(a4 + 1);
    if ( result == 255 )
      JUMPOUT(0x80609EA);
  }
  else
  {
    *(_BYTE *)(a4 + 1) = result;
  }
  return result;
}


// Function: sub_8060C4C @ 0x08060C4C
int __fastcall sub_8060C4C(int a1, int a2, int a3)
{
  int result; // r0

  result = sub_8060D34(a1, a2, &unk_8061104, 8);
  if ( result != 255 )
    *(_BYTE *)(a3 + 1) = result;
  return result;
}


// Function: sub_8060C62 @ 0x08060C62
int __fastcall sub_8060C62(int a1, int a2, int a3)
{
  int result; // r0

  result = sub_8060D34(a1, a2, &unk_806112C, 16);
  if ( result != 255 )
    *(_BYTE *)(a3 + 1) = result;
  return result;
}


// Function: sub_8060C78 @ 0x08060C78
int __fastcall sub_8060C78(int a1, int a2, int a3)
{
  int result; // r0

  result = sub_8060D34(a1, a2, &unk_806117C, 24);
  if ( result != 255 )
    *(_BYTE *)(a3 + 1) = result;
  return result;
}


// Function: sub_8060C8E @ 0x08060C8E
int __fastcall sub_8060C8E(int a1, int a2, int a3, int a4)
{
  int v7; // r0
  char v8; // r7

  v7 = sub_8060D34(a1, a2, &unk_80611F4, 17);
  v8 = v7;
  if ( v7 == 111 )
  {
    *(_BYTE *)(a3 + 2) = sub_8060D34(a1, a2, &unk_806124C, 5);
LABEL_4:
    *(_BYTE *)(a3 + 1) = v8;
    return a4;
  }
  if ( v7 != 255 )
    goto LABEL_4;
  return a4;
}


// Function: sub_8060CC0 @ 0x08060CC0
int __fastcall sub_8060CC0(int a1, int a2, int a3)
{
  int result; // r0

  result = sub_8060D34(a1, a2, &unk_8061268, 5);
  if ( result != 255 )
    *(_BYTE *)(a3 + 1) = result;
  return result;
}


// Function: sub_8060CD6 @ 0x08060CD6
int __fastcall sub_8060CD6(int a1, int a2, unsigned __int8 *a3)
{
  int result; // r0

  result = sub_8060D34(a1, a2, &unk_8061284, 2);
  if ( result == 255 )
  {
    result = *a3;
    if ( result != 3 )
      return result;
    result = sub_8060D34(a1, a2, &unk_8061290, 2);
  }
  if ( result != 255 )
    a3[1] = result;
  return result;
}


// Function: sub_8060D08 @ 0x08060D08
int __fastcall sub_8060D08(int a1, int a2, int a3)
{
  int result; // r0

  result = sub_8060D34(a1, a2, &unk_806129C, 4);
  if ( result != 255 )
    *(_BYTE *)(a3 + 1) = result;
  return result;
}


// Function: sub_8060D1E @ 0x08060D1E
int __fastcall sub_8060D1E(int a1, int a2, int a3)
{
  int result; // r0

  result = sub_8060D34(a1, a2, &unk_80612B0, 2);
  if ( result != 255 )
    *(_BYTE *)(a3 + 1) = result;
  return result;
}


// Function: sub_8060D34 @ 0x08060D34
int __fastcall sub_8060D34(int a1, int a2, int *a3, int a4)
{
  int *v6; // r10
  int v7; // r6
  int i; // r7
  bool v9; // zf
  int *v11; // [sp+0h] [bp-20h] BYREF
  int v12; // [sp+4h] [bp-1Ch]

  v11 = a3;
  v12 = a4;
  v6 = a3;
  v7 = a4;
  for ( i = 255; v7; --v7 )
  {
    sub_8030688(&v11, v6, 5u);
    v9 = BYTE2(v11) == 0;
    if ( !BYTE2(v11) )
      v9 = HIBYTE(v11) == 0;
    if ( v9 )
      break;
    if ( a1 >= (unsigned int)(unsigned __int8)v11
      && a1 < BYTE2(v11) + (unsigned __int8)v11
      && a2 >= (unsigned int)BYTE1(v11)
      && a2 < HIBYTE(v11) + BYTE1(v11) )
    {
      return (unsigned __int8)v12;
    }
    v6 = (int *)((char *)v6 + 5);
  }
  return i;
}


// Function: sub_8064390 @ 0x08064390
int sub_8064390()
{
  int v0; // r0
  int v1; // r0
  int v3; // [sp+0h] [bp-8h]

  sub_8001B6C();
  sub_8031148();
  v0 = sub_8001AF4();
  v1 = sub_80643B8(v0);
  sub_8064C00(v1);
  if ( (unsigned __int8)byte_20001E24 == 1 )
  {
    while ( 1 )
      sub_8032960();
  }
  return v3;
}


// Function: sub_80643B8 @ 0x080643B8
int __fastcall sub_80643B8(int a1, int a2, int a3, int a4)
{
  sub_8064790();
  sub_80311C4();
  sub_8030E08();
  nullsub_2();
  __disable_irq();
  sub_8030688(&byte_20001E24, dword_8064828, 0x20u);
  __enable_irq();
  sub_8031886();
  sub_8031730();
  sub_80317C0();
  sub_8032514();
  sub_80325A0();
  sub_8044E0C();
  LOBYTE(word_20001F10) = 0;
  HIBYTE(word_20001F12) = 2;
  word_20001F16 = 6156;
  do
    sub_80315E4();
  while ( (unsigned __int8)word_20001F10 < 0x32u );
  LOBYTE(byte_20001E24) = sub_806442C();
  byte_20001FBA = 0;
  HIBYTE(word_20001F12) = 0;
  word_20001F16 = 0;
  return a4;
}


// Function: sub_806442C @ 0x0806442C
int sub_806442C()
{
  int result; // r0
  unsigned int v1; // r2
  bool v2; // cf

  result = 0;
  if ( (byte_20001E32 & 0x80) == 0
    && (byte_20001E32 & 0x40) == 0
    && (byte_20001E32 & 0x20) == 0
    && byte_20001E33 < 0
    && (byte_20001E33 & 0x40) == 0
    && (byte_20001E33 & 0x20) == 0
    && (byte_20001E33 & 0x10) == 0
    && (byte_20001E33 & 8) == 0
    && (byte_20001E33 & 4) == 0
    && (byte_20001E33 & 2) == 0
    && (byte_20001E33 & 1) == 0
    && (byte_20001E34 & 0x80) == 0
    && (byte_20001E34 & 0x40) != 0
    && (byte_20001E34 & 0x20) == 0
    && (byte_20001E34 & 8) == 0
    && (byte_20001E34 & 4) == 0
    && (byte_20001E34 & 2) == 0 )
  {
    return 5;
  }
  if ( (byte_20001E32 & 0x80) == 0
    && (byte_20001E32 & 0x40) == 0
    && (byte_20001E32 & 0x20) == 0
    && byte_20001E33 < 0
    && (byte_20001E33 & 0x40) == 0
    && (byte_20001E33 & 0x20) == 0
    && (byte_20001E33 & 0x10) == 0
    && (byte_20001E33 & 8) == 0
    && (byte_20001E33 & 4) != 0
    && (byte_20001E33 & 2) == 0
    && (byte_20001E33 & 1) == 0
    && (byte_20001E34 & 0x80) == 0
    && (byte_20001E34 & 0x40) != 0
    && (byte_20001E34 & 0x20) == 0
    && (byte_20001E34 & 8) == 0
    && (byte_20001E34 & 4) == 0
    && (byte_20001E34 & 2) == 0 )
  {
    return 6;
  }
  if ( (byte_20001E32 & 0x80) == 0
    && (byte_20001E32 & 0x40) == 0
    && (byte_20001E32 & 0x20) == 0
    && byte_20001E33 < 0
    && (byte_20001E33 & 0x40) == 0
    && (byte_20001E33 & 0x20) == 0
    && (byte_20001E33 & 0x10) == 0
    && (byte_20001E33 & 8) == 0
    && (byte_20001E33 & 4) == 0
    && (byte_20001E33 & 2) == 0
    && (byte_20001E33 & 1) != 0
    && (byte_20001E34 & 0x80) == 0
    && (byte_20001E34 & 0x40) != 0
    && (byte_20001E34 & 0x20) == 0
    && (byte_20001E34 & 8) == 0
    && (byte_20001E34 & 4) == 0
    && (byte_20001E34 & 2) == 0 )
  {
    return 7;
  }
  if ( (byte_20001E32 & 0x80) == 0
    && (byte_20001E32 & 0x40) == 0
    && (byte_20001E32 & 0x20) == 0
    && byte_20001E33 < 0
    && (byte_20001E33 & 0x40) == 0
    && (byte_20001E33 & 0x20) == 0
    && (byte_20001E33 & 0x10) == 0
    && (byte_20001E33 & 8) != 0
    && (byte_20001E33 & 4) == 0
    && (byte_20001E33 & 2) == 0
    && (byte_20001E33 & 1) == 0
    && (byte_20001E34 & 0x80) == 0
    && (byte_20001E34 & 0x40) != 0
    && (byte_20001E34 & 0x20) == 0
    && (byte_20001E34 & 8) == 0
    && (byte_20001E34 & 4) == 0
    && (byte_20001E34 & 2) == 0 )
  {
    return 8;
  }
  v1 = (unsigned __int8)byte_20001E40 - 32;
  v2 = v1 >= 0x21;
  if ( v1 < 0x21 )
    v2 = (unsigned __int8)(byte_20001E41 + 64) >= 0x21u;
  if ( v2 )
  {
    if ( (((unsigned __int8)byte_20001E32 | (unsigned __int8)byte_20001E33) & 0x80) == 0
      && (((unsigned __int8)byte_20001E32 | (unsigned __int8)byte_20001E33) & 0x40) == 0
      && (((unsigned __int8)byte_20001E32 | (unsigned __int8)byte_20001E33) & 0x20) == 0
      && (byte_20001E33 & 0x10) != 0
      && (byte_20001E33 & 8) == 0
      && (byte_20001E33 & 4) == 0
      && (byte_20001E33 & 2) == 0
      && (byte_20001E33 & 1) == 0
      && (byte_20001E34 & 0x80) == 0
      && (byte_20001E34 & 0x40) == 0
      && (byte_20001E34 & 0x20) == 0
      && (byte_20001E34 & 8) == 0
      && (byte_20001E34 & 4) != 0
      && (byte_20001E34 & 2) == 0 )
    {
      return 4;
    }
  }
  else if ( byte_20001E32 < 0
         && (byte_20001E32 & 0x40) != 0
         && (byte_20001E32 & 0x20) == 0
         && (byte_20001E33 & 0x80) == 0
         && (byte_20001E33 & 0x40) == 0
         && (byte_20001E33 & 0x20) == 0
         && (byte_20001E33 & 0x10) == 0
         && (byte_20001E33 & 8) == 0
         && (byte_20001E33 & 4) == 0
         && (byte_20001E33 & 2) == 0
         && (byte_20001E33 & 1) == 0
         && (byte_20001E34 & 0x80) == 0
         && (byte_20001E34 & 0x40) == 0
         && (byte_20001E34 & 0x20) != 0
         && (byte_20001E34 & 8) == 0
         && (byte_20001E34 & 4) != 0
         && (byte_20001E34 & 2) == 0 )
  {
    return 1;
  }
  return result;
}


// Function: sub_8064790 @ 0x08064790
_DWORD *sub_8064790()
{
  __disable_irq();
  sub_803310C((int)byte_200017B4, 952);
  sub_8030688(byte_200017B4, dword_8064848, 0x3B8u);
  sub_8030688(dword_200013FC, (int *)byte_200017B4, 0x3B8u);
  __enable_irq();
  return sub_8030688(&dword_20001044, dword_200013FC, 0x3B8u);
}


// Function: sub_80647CE @ 0x080647CE
int sub_80647CE()
{
  int result; // r0
  int v1; // [sp+0h] [bp-28h] BYREF

  result = (unsigned __int8)byte_200017B4[0];
  if ( byte_200017B4[0] == 1 )
  {
    while ( 1 )
    {
      do
        sub_80409A8(0xAu, &v1);
      while ( v1 == 1 );
      if ( v1 != 2 )
        sub_800151A();
    }
  }
  return result;
}


// Function: sub_80647F6 @ 0x080647F6
int sub_80647F6()
{
  int result; // r0

  result = (unsigned __int8)byte_200017B4[0];
  if ( byte_200017B4[0] == 2 )
  {
    LOBYTE(byte_20001E24) = 4;
    return sub_8030E6A(1);
  }
  return result;
}


// Function: nullsub_1 @ 0x08064824
void nullsub_1()
{
  ;
}


// Function: sub_8064C00 @ 0x08064C00
int sub_8064C00()
{
  int v0; // r2
  int v1; // r3
  int v3; // [sp+0h] [bp-8h]

  sub_8001BDC();
  sub_80328C4();
  sub_8032440();
  sub_803217C();
  byte_20001E32 = 0;
  byte_20001E33 = 0;
  byte_20001E34 = 0;
  return sub_8032918(v3, 0, v0, v1);
}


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


// Function: sub_8064DA4 @ 0x08064DA4
int __fastcall sub_8064DA4(int a1, unsigned int a2)
{
  int result; // r0
  unsigned __int8 *v3; // r11
  int v4; // r0
  unsigned __int8 v5[8]; // [sp+0h] [bp-38h] BYREF
  unsigned __int8 v6[48]; // [sp+8h] [bp-30h] BYREF

  for ( result = (unsigned __int8)byte_20001FBA;
        (unsigned __int8)byte_20001FBA < 0x1Cu;
        result = (unsigned __int8)byte_20001FBA )
  {
    if ( (unsigned __int8)byte_20001FBA >= 0x11u )
    {
      if ( (unsigned __int8)byte_20001FBA >= 0x12u )
      {
        if ( (unsigned __int8)byte_20001FBA >= 0x14u )
        {
          if ( (unsigned __int8)byte_20001FBA >= 0x18u )
          {
            if ( (unsigned __int8)byte_20001FBA < 0x1Cu )
              sub_8065252();
          }
          else
          {
            v3 = (unsigned __int8 *)dword_806543C[((unsigned __int8)byte_20001FBA - 20) / 2];
            do
            {
              while ( 1 )
              {
                sub_8065312();
                a2 = *v3;
                if ( ((unsigned __int8)byte_20001FBA - 20) % 2 )
                  break;
                if ( a2 >= 0xFD )
                  goto LABEL_25;
              }
            }
            while ( a2 >= 3 );
          }
        }
        else
        {
          sub_8065290();
        }
      }
      else
      {
        HIBYTE(word_20001F12) = 0;
        do
        {
          sub_8065312();
          if ( (byte_20001E35 & 4) == 0 )
            HIBYTE(word_20001F12) = 0;
        }
        while ( HIBYTE(word_20001F12) < 2u );
      }
    }
    else
    {
      sub_8030648(v5, 5u);
      v5[byte_8065420[(unsigned __int8)byte_20001FBA] & 0xF] = 1 << (byte_8065420[(unsigned __int8)byte_20001FBA] >> 4);
      HIBYTE(word_20001F12) = 0;
      do
      {
        sub_8065312();
        sub_8030688(v6, (int *)&byte_20001E32, 5u);
        v6[3] &= 0xF2u;
        if ( sub_80310E4(v6, v5, 5u) )
          HIBYTE(word_20001F12) = 0;
      }
      while ( HIBYTE(word_20001F12) < 2u );
    }
LABEL_25:
    v4 = (unsigned __int8)byte_20001FBA++ + 1;
    sub_806533C(v4, a2);
  }
  return result;
}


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


// Function: sub_8065252 @ 0x08065252
int sub_8065252()
{
  char *v0; // r2
  int result; // r0
  char v2; // r1
  char v3; // r1

  v0 = (char *)dword_8065434[((unsigned __int8)byte_20001FBA - 24) / 2];
  result = (unsigned __int8)*v0;
  do
  {
    v2 = *v0;
    if ( ((unsigned __int8)byte_20001FBA - 24) % 2 )
      v3 = result - v2;
    else
      v3 = v2 - result;
  }
  while ( v3 < 5 );
  return result;
}


// Function: sub_8065290 @ 0x08065290
int sub_8065290()
{
  int result; // r0
  int v1; // r1
  __int16 v2; // [sp+0h] [bp-8h]
  __int16 v3; // [sp+4h] [bp-4h]

  result = 36;
  HIBYTE(v3) = byte_20001E3B;
  LOBYTE(v3) = byte_20001E3C;
  do
  {
    HIBYTE(v2) = byte_20001E3B;
    LOBYTE(v2) = byte_20001E3C;
    if ( ((unsigned __int8)byte_20001FBA - 18) % 2 )
      v1 = v3 - v2;
    else
      v1 = v2 - v3;
  }
  while ( v1 < 36 );
  return result;
}


// Function: sub_80652EE @ 0x080652EE
char *sub_80652EE()
{
  char *result; // r0
  int *v1; // r1
  char *v2; // r2
  int v3; // r3
  char v4; // r4

  result = &byte_20001F64;
  v1 = &byte_20001E24;
  v2 = &byte_20001F5C;
  v3 = 5;
  do
  {
    v4 = *((_BYTE *)v1 + 14);
    *result++ = (*v2 ^ v4) & v4;
    *v2++ = v4;
    v1 = (int *)((char *)v1 + 1);
    --v3;
  }
  while ( v3 );
  return result;
}


// Function: sub_8065312 @ 0x08065312
int sub_8065312()
{
  int v0; // r0
  int v1; // r1
  int v2; // r2
  int v3; // r3
  int v4; // r0
  int v5; // r1
  int v6; // r2
  int v7; // r3
  int v9; // [sp+0h] [bp-8h]

  sub_80316FC();
  sub_80317C8();
  v0 = sub_8031738();
  v4 = sub_8031622(v0, v1, v2, v3);
  sub_8031650(v4, v5, v6, v7);
  sub_8032526();
  sub_803264A();
  byte_20001E36 &= 0xFCu;
  return v9;
}


// Function: sub_806533C @ 0x0806533C
int sub_806533C()
{
  unsigned int v0; // r4
  int v1; // r5
  int v2; // r6
  unsigned int v3; // r0
  __int64 v4; // r0
  int v5; // r2
  int v6; // r3
  int v7; // r3
  int v9; // [sp+0h] [bp-18h]
  int v10; // [sp+4h] [bp-14h]

  v0 = 128;
  v1 = 128;
  v2 = 0;
  LOBYTE(v9) = 0;
  byte_20001FB4 = 1;
  sub_8031584();
  if ( (unsigned int)(unsigned __int8)byte_20001FBA - 28 >= 4 )
  {
    if ( (unsigned __int8)byte_20001FBA < 0x2Du )
    {
      switch ( ((unsigned __int8)byte_20001FBA - 32) % 10 )
      {
        case 4:
          v0 = 0;
          break;
        case 5:
          v0 = 255;
          break;
        case 6:
          v1 = 0;
          break;
        case 7:
          v1 = 255;
          break;
        case 8:
          LOBYTE(v9) = -16;
          break;
        case 9:
          LOBYTE(v9) = -16;
          v2 = 255;
          break;
        default:
          break;
      }
    }
  }
  else
  {
    v2 = 255;
    v3 = ((unsigned __int8)byte_20001FBA - 28) % 4;
    if ( v3 )
    {
      if ( v3 == 2 )
      {
        LOBYTE(v9) = 32;
      }
      else if ( v3 >= 2 )
      {
        if ( v3 == 3 )
          LOBYTE(v9) = 16;
      }
      else
      {
        LOBYTE(v9) = 0x80;
      }
    }
    else
    {
      LOBYTE(v9) = 64;
    }
  }
  v4 = sub_80314EE(v0);
  sub_8031154(v1, SHIDWORD(v4), v5, v6);
  sub_8001A9C(v9);
  return sub_803116A(v2, v9, v10, v7);
}


// Function: sub_8065B5C @ 0x08065B5C
unsigned __int8 *__fastcall sub_8065B5C(int a1, int a2, int a3, unsigned int a4)
{
  int v4; // r2
  int v5; // r3
  unsigned __int8 v7[4]; // [sp+0h] [bp-40h] BYREF
  char v8; // [sp+4h] [bp-3Ch] BYREF
  char v9; // [sp+5h] [bp-3Bh] BYREF
  _BYTE v10[2]; // [sp+6h] [bp-3Ah] BYREF
  unsigned __int8 v11[4]; // [sp+8h] [bp-38h] BYREF
  char *v12; // [sp+Ch] [bp-34h]
  char v13; // [sp+10h] [bp-30h]
  char v14; // [sp+11h] [bp-2Fh]
  char v15; // [sp+12h] [bp-2Eh]
  _BYTE v16[4]; // [sp+14h] [bp-2Ch] BYREF
  _BYTE v17[4]; // [sp+18h] [bp-28h] BYREF
  _BYTE v18[5]; // [sp+1Ch] [bp-24h] BYREF
  int v19; // [sp+21h] [bp-1Fh] BYREF
  int v20; // [sp+25h] [bp-1Bh] BYREF

  v7[0] = 28;
  v7[1] = 81;
  v7[2] = -111;
  v7[3] = 29;
  sub_803AC5C(v7, 2u, 1, a4);
  v16[0] = byte_200013BE;
  v16[1] = byte_200013BF;
  v16[2] = byte_200013C0;
  v8 = byte_200013C1;
  sub_803C078(0x20u, 0x55u, 134409868, 0);
  qmemcpy(v7, "=U", 2);
  v7[2] = 18;
  v11[0] = 2;
  v13 = 3;
  v12 = v16;
  sub_8030046(v16, 3);
  v14 = 2;
  v15 = 0;
  sub_803A5D4(v7, v11, 0);
  qmemcpy(v7, "OU", 2);
  v7[2] = 5;
  v11[0] = 2;
  v13 = 1;
  v12 = &v8;
  sub_8030046(&v8, 1);
  v14 = 0;
  v15 = 0;
  sub_803A5D4(v7, v11, 0);
  v10[0] = byte_200013C2;
  v17[0] = byte_200013C3;
  v17[1] = byte_200013C4;
  v17[2] = byte_200013C5;
  v9 = byte_200013C6;
  sub_803C078(0x20u, 0x60u, 134409876, 0);
  qmemcpy(v7, "7`", 2);
  v7[2] = 6;
  v11[0] = 2;
  v13 = 1;
  v12 = v10;
  sub_8030046(v10, 1);
  v14 = 0;
  v15 = 0;
  sub_803A5D4(v7, v11, 0);
  qmemcpy(v7, "=`", 2);
  v7[2] = 18;
  v11[0] = 2;
  v13 = 3;
  v12 = v17;
  sub_8030046(v17, 3);
  v14 = 2;
  v15 = 0;
  sub_803A5D4(v7, v11, 0);
  qmemcpy(v7, "O`", 2);
  v7[2] = 5;
  v11[0] = 2;
  v13 = 1;
  v12 = &v9;
  sub_8030046(&v9, 1);
  v14 = 0;
  v15 = 0;
  sub_803A5D4(v7, v11, 0);
  v18[0] = v18[0] & 0x3F | ((unsigned __int8)byte_200013B9 >> 7 << 7) | (((byte_200013B9 & 0x40) != 0) << 6);
  v18[0] = v18[0] & 0xDF | (32 * ((byte_200013B9 & 0x20) != 0));
  v18[0] = v18[0] & 0xEF | (16 * ((byte_200013B9 & 0x10) != 0));
  v18[1] = byte_200013BA;
  v18[2] = byte_200013BB;
  v18[3] = byte_200013BC;
  v18[4] = byte_200013BD;
  sub_8030688(&v19, (int *)&byte_200013BE, 4u);
  sub_8030688(&v20, (int *)&byte_200013C2, 5u);
  qmemcpy(v7, "{hI", 3);
  return sub_803ADA8(v7, v18, v4, v5);
}


// Function: sub_8065D9C @ 0x08065D9C
unsigned int __fastcall sub_8065D9C(int a1, int a2, int a3, unsigned int a4)
{
  unsigned int result; // r0
  const char *v5; // r0
  unsigned __int8 v6[4]; // [sp+0h] [bp-18h] BYREF
  unsigned __int8 v7[4]; // [sp+4h] [bp-14h] BYREF
  const char *v8; // [sp+8h] [bp-10h]
  char v9; // [sp+Ch] [bp-Ch]
  char v10; // [sp+Dh] [bp-Bh]
  char v11; // [sp+Eh] [bp-Ah]

  qmemcpy(v6, "7^\\", 3);
  v6[3] = 16;
  sub_803AC5C(v6, 0, 1, a4);
  qmemcpy(v6, ">a&", 3);
  v7[0] = 2;
  v9 = 8;
  v8 = "SSB TBW";
  v10 = 0;
  v11 = 0;
  sub_803A5D4(v6, v7, 0);
  qmemcpy(v6, "ja ", 3);
  v7[0] = 2;
  v10 = 1;
  v11 = 0;
  result = (unsigned __int8)byte_200013B9;
  if ( !byte_200013B9 )
  {
    v9 = 5;
    v5 = "WIDE";
    goto LABEL_8;
  }
  if ( byte_200013B9 == 2 )
  {
    v9 = 4;
    v5 = (const char *)&unk_8066014;
    goto LABEL_8;
  }
  if ( (unsigned __int8)byte_200013B9 < 2u )
  {
    v9 = 4;
    v5 = (const char *)&unk_8066010;
LABEL_8:
    v8 = v5;
    return sub_803A5D4(v6, v7, 0);
  }
  return result;
}


// Function: sub_8065E5C @ 0x08065E5C
unsigned int __fastcall sub_8065E5C(int a1, int a2, int a3, unsigned int a4)
{
  unsigned __int8 v5[4]; // [sp+18h] [bp-18h] BYREF
  unsigned __int8 v6[4]; // [sp+1Ch] [bp-14h] BYREF
  char *v7; // [sp+20h] [bp-10h]
  char v8; // [sp+24h] [bp-Ch]
  char v9; // [sp+25h] [bp-Bh]
  char v10; // [sp+26h] [bp-Ah]

  qmemcpy(v5, "A^H", 3);
  v5[3] = 16;
  sub_803AC5C(v5, 0, 1, a4);
  qmemcpy(v5, "Ha", 2);
  v5[2] = 16;
  v6[0] = 2;
  v8 = 4;
  v7 = (char *)&unk_8066018;
  v9 = 0;
  v10 = 0;
  sub_803A5D4(v5, v6, 0);
  qmemcpy(v5, "[a%", 3);
  v6[0] = 2;
  v9 = 2;
  v10 = 0;
  v8 = 7;
  v7 = &byte_200013B9;
  sub_8030046(&byte_200013B9, 7);
  return sub_803A5D4(v5, v6, 0);
}


// Function: sub_8065F4E @ 0x08065F4E
unsigned int sub_8065F4E()
{
  int v0; // r4
  char *v1; // r4
  unsigned int v2; // r3
  bool v4; // [sp+4h] [bp-1Ch] BYREF
  unsigned __int8 v5; // [sp+8h] [bp-18h] BYREF
  char v6; // [sp+9h] [bp-17h]
  unsigned __int8 v7; // [sp+Ah] [bp-16h]
  char v8; // [sp+Bh] [bp-15h]
  char v9[4]; // [sp+Ch] [bp-14h] BYREF
  int v10; // [sp+10h] [bp-10h]
  unsigned __int8 v11; // [sp+14h] [bp-Ch]
  char v12; // [sp+15h] [bp-Bh]
  char v13; // [sp+16h] [bp-Ah]

  v0 = sub_802EFF2(0, 0x16u, (unsigned __int8)byte_200013B9);
  sub_80404A6(v9, 0, &v4);
  v1 = (char *)&unk_8066044 + 8 * v0;
  v11 = (unsigned __int8)sub_803071C(*(unsigned __int8 **)&v1[4 * v4]);
  v10 = *(_DWORD *)&v1[4 * v4];
  LOBYTE(v1) = sub_802FD88((unsigned __int8)v9[0], v10, v11, 0, 0);
  v7 = (_BYTE)v1 + 17;
  v5 = (200 - (unsigned __int8)((_BYTE)v1 + 17)) / 2;
  v6 = 52;
  v8 = 24;
  sub_803AC5C(&v5, 0, 1, v2);
  v5 = (200 - v7) / 2 + 8;
  v6 = 58;
  v7 = (unsigned __int8)v1;
  v8 = 12;
  v12 = 0;
  v13 = 0;
  return sub_803A5D4(&v5, (unsigned __int8 *)v9, 0);
}


// Function: sub_8066A70 @ 0x08066A70
int sub_8066A70()
{
  sub_800234A(
    0x40000000,
    *((_WORD *)sub_8066C8C + (unsigned __int8)byte_20013464[2 * (unsigned __int8)byte_20013466] - 9));
  return sub_8002346(0x40000000, 0);
}


// Function: sub_8066A9C @ 0x08066A9C
int sub_8066A9C()
{
  sub_80023A8(0x40000000, 1);
  sub_8066A70();
  return sub_8032DC8(1);
}


// Function: sub_8066AB6 @ 0x08066AB6
void __noreturn sub_8066AB6()
{
  int v0; // r1
  int v1; // r2
  int v2; // r3
  int v3; // r0
  int v4; // r1
  int v5; // r2
  int v6; // r3
  int v7; // r0
  int v8; // r1
  int v9; // r2
  int v10; // r3
  int v11; // r0
  int v12; // r1
  int v13; // r2
  int v14; // r3
  char v15[4]; // [sp+0h] [bp-20h] BYREF
  _WORD v16[14]; // [sp+4h] [bp-1Ch] BYREF

  sub_8064390();
  byte_20001FB4 = 0;
  byte_20001FB5 = 0;
  byte_20001FB6 = 0;
  byte_20001FB7 = 0;
  sub_8031BA6();
  sub_80314EE((unsigned __int8)byte_2000104A);
  sub_8001CEE(1, 1);
  sub_80022AE((int)v16);
  v16[0] = 31;
  v16[2] = 152;
  sub_800203C(TIM2_CR1, (int)v16);
  v15[0] = 28;
  v15[1] = 1;
  v15[2] = 1;
  v15[3] = 1;
  sub_8033924(v15);
  sub_80022D4(0x40000000, 1, 1);
  sub_80022C0((__int16 *)TIM2_CR1, 1);
  sub_8040BD8(0xAu);
  sub_8040BD8(0xBu);
  if ( (unsigned __int8)byte_20001E24 != 4 )
  {
    if ( (unsigned __int8)byte_20001E24 < 5u )
    {
      while ( 1 )
      {
        do
        {
LABEL_5:
          v3 = sub_80315E4();
          v7 = sub_8031B00(v3, v4, v5, v6);
          sub_80323AC(v7, v8, v9, v10);
          sub_8044F64();
          sub_8031DD8();
          sub_8032526();
          sub_803264A();
          sub_8032960();
          sub_80647CE();
          v11 = sub_80647F6();
          sub_8031182(v11, v12, v13, v14);
        }
        while ( byte_20001FB6 != 1 );
        byte_20001FB6 = 0;
        byte_20001FB5 = 1;
        sub_8031584();
      }
    }
    sub_8064C28((unsigned __int8)byte_20001E24, v0, v1, v2);
  }
  sub_8030E6A(0);
  goto LABEL_5;
}


// Function: sub_8066B96 @ 0x08066B96
void __fastcall __noreturn sub_8066B96(int a1, int a2, int a3, int a4)
{
  int v4; // r0
  int v5; // r1
  int v6; // r2
  int v7[10]; // [sp+0h] [bp-28h] BYREF

  v7[0] = a4;
  while ( 1 )
  {
    __disable_irq();
    sub_8066A70();
    dword_E000E280 = 0x10000000;
    __enable_irq();
    ((void (__fastcall *)(int))loc_8066C94)(-1);
    if ( byte_20001FB4 != 1 || (byte_20001FB4 = 0, sub_8031BA6(), (unsigned __int8)byte_20001E24 == 4) )
    {
      if ( byte_20001FB5 != 1 )
        goto LABEL_5;
    }
    else
    {
      byte_20001FB5 = 1;
    }
    if ( byte_2000104B == 1 )
    {
      byte_20001FB5 = 0;
      __disable_irq();
      v4 = byte_20001F94 & 1;
      v5 = (unsigned __int8)byte_20001FBB;
      v6 = (unsigned __int8)byte_20001FBC;
      __enable_irq();
      sub_805FE70(v4, v5, v6, (int)v7);
      __disable_irq();
      sub_8030688(&unk_20001E38, v7, 3u);
      __enable_irq();
    }
LABEL_5:
    if ( byte_20001FB7 == 1 )
    {
      byte_20001FB7 = 0;
      sub_80314EE((unsigned __int8)byte_2000104A);
    }
  }
}


// Function: sub_8066C2E @ 0x08066C2E
void __noreturn sub_8066C2E()
{
  while ( 1 )
  {
    sub_8030ABA();
    __disable_irq();
    sub_8066A70();
    dword_E000E280 = 0x10000000;
    __enable_irq();
    sub_8032DC8(1);
  }
}


// Function: sub_8066C4C @ 0x08066C4C
// attributes: thunk
void __noreturn sub_8066C4C()
{
  while ( 1 )
    ;
}


// Function: FwTrailer_Entry @ 0x08066C4E
int FwTrailer_Entry()
{
  SCB_VTOR = (int)&App_VectorTable;
  return sub_8033114();
}


// Function: sub_8066C8C @ 0x08066C8C
int __fastcall sub_8066C8C(int a1, int a2)
{
  int v2; // r4
  int v3; // r5
  int v4; // r8
  _BYTE *v5; // r6

  v2 = a2 << 9;
  v3 = 0;
  v4 = -25;
  if ( HIBYTE(dword_20013440) != 1 && !HIBYTE(word_20013444) )
  {
    if ( (byte_8066F14[(unsigned __int16)word_2001344A] & 4) != 0 )
    {
      return -9;
    }
    else if ( v2 >= -1 )
    {
      v5 = *(&off_8066F70 + (unsigned __int16)word_2001344A);
      sub_80333F0();
      if ( v5[10] )
      {
        --v5[10];
      }
      else if ( v2 )
      {
        if ( dword_20013440 || word_20013444 )
        {
          v3 = -25;
        }
        else
        {
          sub_8033266((unsigned __int8)word_2001344A);
          v5[6] = 68;
          v5[8] = 0;
          if ( v2 != -1 )
          {
            sub_8033490(word_2001344A, (int)v5, (int *)&qword_2001344C, v2);
            v5[6] |= 0x80u;
          }
          byte_20013447 = 1;
        }
      }
      else
      {
        v3 = -50;
      }
      return sub_803340E(v3);
    }
    else
    {
      return -17;
    }
  }
  return v4;
}


// Function: sub_8066D40 @ 0x08066D40
void __fastcall sub_8066D40(int a1, int a2, int a3, unsigned int a4)
{
  const char *v4; // r0
  bool v5; // zf
  unsigned __int8 v6; // [sp+8h] [bp-30h] BYREF
  char v7; // [sp+9h] [bp-2Fh]
  char v8; // [sp+Ah] [bp-2Eh]
  char v9; // [sp+Bh] [bp-2Dh]
  int v10; // [sp+Ch] [bp-2Ch] BYREF
  const char *v11; // [sp+10h] [bp-28h]
  int v12; // [sp+14h] [bp-24h]
  int v13; // [sp+18h] [bp-20h] BYREF
  void *v14; // [sp+1Ch] [bp-1Ch]
  int v15; // [sp+20h] [bp-18h]
  int v16; // [sp+24h] [bp-14h] BYREF
  void *v17; // [sp+28h] [bp-10h]
  int v18; // [sp+2Ch] [bp-Ch]

  v6 = 2;
  v7 = 91;
  v8 = -59;
  v9 = 20;
  sub_803AC5C(&v6, 2u, 1, a4);
  v6 = 7;
  v7 = 92;
  v8 = -70;
  v9 = 0;
  v10 = 4;
  v11 = 0;
  v12 = 0;
  v16 = 0;
  v17 = 0;
  v18 = 0;
  v13 = 0;
  v14 = 0;
  v15 = 0;
  switch ( (unsigned __int8)byte_200013CC >> 5 )
  {
    case 0:
      LOBYTE(v12) = 4;
      v4 = (const char *)&unk_8066EE4;
      goto LABEL_9;
    case 1:
      LOBYTE(v12) = 4;
      v4 = (const char *)&unk_8066EE8;
      goto LABEL_9;
    case 2:
      LOBYTE(v12) = 4;
      v4 = (const char *)&unk_8066EEC;
      goto LABEL_9;
    case 3:
      LOBYTE(v12) = 5;
      v11 = "MSG:";
      LOBYTE(v16) = 4;
      LOBYTE(v18) = byte_200013E1;
      v17 = &unk_200013CD;
      LOBYTE(v13) = 4;
      LOBYTE(v15) = 0;
      v14 = 0;
      break;
    case 4:
      LOBYTE(v12) = 5;
      v4 = "UR?:";
      goto LABEL_9;
    case 5:
      LOBYTE(v12) = 6;
      v4 = "RPT?:";
      goto LABEL_9;
    case 6:
      LOBYTE(v12) = 8;
      v4 = (const char *)&unk_8066F0C;
LABEL_9:
      v11 = v4;
      LOBYTE(v16) = 4;
      LOBYTE(v18) = byte_200013EF;
      v17 = &unk_200013E2;
      LOBYTE(v13) = sub_8066EC6();
      LOBYTE(v15) = byte_200013E1;
      v14 = &unk_200013CD;
      break;
    default:
      break;
  }
  v5 = v11 == 0;
  if ( v11 )
    v5 = v17 == 0;
  if ( !v5 )
  {
    sub_803A5D4(&v6, (unsigned __int8 *)&v10, 0);
    v6 = sub_802FD88((unsigned __int8)v10, (int)v11, (unsigned __int8)v12, 0, 0) + 7;
    v8 = -70 - sub_802FD88((unsigned __int8)v10, (int)v11, (unsigned __int8)v12, 0, 0);
    sub_803A6F0((int)&v6, (char *)&v16, (char *)&v13, 0, (unsigned __int8)byte_200013F0, (byte_200013CC & 0x10) == 0);
  }
}


// Function: sub_8066EC6 @ 0x08066EC6
int sub_8066EC6()
{
  if ( (byte_2000104D & 0x40) != 0 )
  {
    if ( byte_2000104D < 0 )
      return 7;
    return 4;
  }
  if ( (byte_2000104D & 0x80) == 0 )
    return 4;
  return 7;
}


// Function: sub_8066FC0 @ 0x08066FC0
int sub_8066FC0()
{
  int result; // r0
  int v1; // r4
  int v2; // r6
  int v3; // r7
  int v4; // r2
  int v5; // r1
  int v6; // r0
  int v7; // r0

  result = HIBYTE(word_20013444);
  if ( !HIBYTE(word_20013444) )
  {
    result = HIBYTE(dword_20013440);
    if ( !HIBYTE(dword_20013440) )
    {
      v1 = (unsigned __int16)word_2001344A;
      v2 = (int)*(&off_8066F70 + (unsigned __int16)word_2001344A);
      v3 = dword_8066F60[(unsigned __int16)word_2001344A];
      sub_80333F0();
      *(_BYTE *)(v2 + 6) = 16;
      sub_8033266((unsigned __int8)v1);
      LOBYTE(dword_20013440) = 0;
      byte_20013447 = 1;
      LOBYTE(word_20013444) = 0;
      byte_20013449 = -1;
      word_2001344A = 0;
      if ( *(_BYTE *)(v2 + 11) )
      {
        --*(_BYTE *)(v2 + 11);
        v4 = v3;
        v5 = v2;
      }
      else
      {
        v6 = *(_DWORD *)(v3 + 16);
        if ( !v6 )
          return sub_8040C7A();
        *(_BYTE *)*(&off_8066F70 + v6) = 0;
        v7 = *(_DWORD *)(v3 + 16);
        v1 = (unsigned __int8)byte_20013464[2 * v7];
        if ( v1 == v7 )
          return sub_8040C7A();
        sub_8033266((unsigned __int8)byte_20013464[2 * v7]);
        v4 = dword_8066F60[v1];
        v5 = (int)*(&off_8066F70 + v1);
      }
      sub_8040E68(v1, v5, v4);
      return sub_8040C7A();
    }
  }
  return result;
}


// Function: App_NMI_Handler @ 0x08067128
// attributes: thunk
void __noreturn App_NMI_Handler()
{
  while ( 1 )
    ;
}


// Function: App_HardFault_Handler @ 0x0806712A
// attributes: thunk
void __noreturn App_HardFault_Handler()
{
  while ( 1 )
    ;
}


// Function: App_MemManage_Handler @ 0x0806712C
// attributes: thunk
void __noreturn App_MemManage_Handler()
{
  while ( 1 )
    ;
}


// Function: App_BusFault_Handler @ 0x0806712E
// attributes: thunk
void __noreturn App_BusFault_Handler()
{
  while ( 1 )
    ;
}


// Function: App_UsageFault_Handler @ 0x08067130
// attributes: thunk
void __noreturn App_UsageFault_Handler()
{
  while ( 1 )
    ;
}


// Function: App_DebugMon_Handler @ 0x08067132
// attributes: thunk
void __noreturn App_DebugMon_Handler()
{
  while ( 1 )
    ;
}


// Function: App_PendSV_Handler @ 0x08067134
// attributes: thunk
void __noreturn App_PendSV_Handler()
{
  while ( 1 )
    ;
}


// Function: App_SysTick_Handler @ 0x08067138
// positive sp value has been detected, the output may be wrong!
int (__fastcall *__fastcall App_SysTick_Handler(
        int a1,
        int a2,
        int a3,
        int a4,
        int a5))(int a1, int a2, int a3, unsigned __int8 *a4)
{
  int (__fastcall *result)(int, int, int, unsigned __int8 *); // r0
  int v12; // [sp-4h] [bp-Ch]
  unsigned int v13; // [sp-4h] [bp-Ch]
  char v14; // [sp+0h] [bp-8h]
  char v15; // [sp+0h] [bp-8h]

  sub_8040D2A(a1, a2, a3, a4, v13, v14);
  sub_8045078();
  _R2 = v12;
  _R0 = dword_2001345C;
  __asm { MSR.W   BASEPRI, R0 }
  result = (int (__fastcall *)(int, int, int, unsigned __int8 *))(HIBYTE(word_20013444) - 1);
  _ZF = HIBYTE(word_20013444) == 1;
  --HIBYTE(word_20013444);
  if ( _ZF )
  {
    result = (int (__fastcall *)(int, int, int, unsigned __int8 *))HIBYTE(dword_20013440);
    if ( HIBYTE(dword_20013440) != 1 )
    {
      result = (int (__fastcall *)(int, int, int, unsigned __int8 *))(unsigned __int16)word_2001344A;
      if ( word_2001344A )
      {
        result = (int (__fastcall *)(int, int, int, unsigned __int8 *))*((_DWORD *)*(&off_8066F70
                                                                                   + (unsigned __int16)word_2001344A)
                                                                       + 3);
        if ( !result )
        {
          if ( (v15 & 8) == 0 )
          {
            __asm { MSR.W   BASEPRI, R2 }
            __asm { POP     {PC} }
          }
          return sub_8040DF4;
        }
      }
      if ( (v15 & 8) != 0 )
        return sub_8040DF4;
    }
  }
  __asm { MSR.W   BASEPRI, R2 }
  return result;
}


// Function: App_TIM2_IRQHandler @ 0x08067154
// positive sp value has been detected, the output may be wrong!
int (__fastcall *__fastcall App_TIM2_IRQHandler(
        int a1,
        int a2,
        int a3,
        int a4,
        int a5))(int a1, int a2, int a3, unsigned __int8 *a4)
{
  int (__fastcall *result)(int, int, int, unsigned __int8 *); // r0
  int v12; // [sp-4h] [bp-Ch]
  unsigned int v13; // [sp-4h] [bp-Ch]
  char v14; // [sp+0h] [bp-8h]
  char v15; // [sp+0h] [bp-8h]

  sub_8040D2A(a1, a2, a3, a4, v13, v14);
  sub_8066A9C();
  _R2 = v12;
  _R0 = dword_2001345C;
  __asm { MSR.W   BASEPRI, R0 }
  result = (int (__fastcall *)(int, int, int, unsigned __int8 *))(HIBYTE(word_20013444) - 1);
  _ZF = HIBYTE(word_20013444) == 1;
  --HIBYTE(word_20013444);
  if ( _ZF )
  {
    result = (int (__fastcall *)(int, int, int, unsigned __int8 *))HIBYTE(dword_20013440);
    if ( HIBYTE(dword_20013440) != 1 )
    {
      result = (int (__fastcall *)(int, int, int, unsigned __int8 *))(unsigned __int16)word_2001344A;
      if ( word_2001344A )
      {
        result = (int (__fastcall *)(int, int, int, unsigned __int8 *))*((_DWORD *)*(&off_8066F70
                                                                                   + (unsigned __int16)word_2001344A)
                                                                       + 3);
        if ( !result )
        {
          if ( (v15 & 8) == 0 )
          {
            __asm { MSR.W   BASEPRI, R2 }
            __asm { POP     {PC} }
          }
          return sub_8040DF4;
        }
      }
      if ( (v15 & 8) != 0 )
        return sub_8040DF4;
    }
  }
  __asm { MSR.W   BASEPRI, R2 }
  return result;
}

