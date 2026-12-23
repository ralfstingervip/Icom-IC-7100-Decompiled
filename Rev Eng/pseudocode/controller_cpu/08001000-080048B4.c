/* @@ 0x08001000 Boot_Reset_Handler | 152B | hexrays | callers(0):  */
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

/* @@ 0x080010E0 Default_Handler | 2B | hexrays | callers(0):  */
void __noreturn Default_Handler()
{
 while ( 1 )
  ;
}

/* @@ 0x08001100 sub_8001100 | 24B | hexrays | callers(1): sub_8001348 */
int __fastcall sub_8001100(int result)
{
 do
  --result;
 while ( result );
 return result;
}

/* @@ 0x08001118 sub_8001118 | 30B | hexrays | callers(2): sub_8001174, sub_80012A6 */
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

/* @@ 0x08001136 sub_8001136 | 28B | hexrays | callers(3): sub_8001152, sub_8001174, sub_8001348 */
int __fastcall sub_8001136(int a1)
{
 int result; // r0
 sub_8001A30(&USART3_SR, a1);
 do
  result = sub_8001A40(&USART3_SR, 64);
 while ( !result );
 return result;
}

/* @@ 0x08001152 sub_8001152 | 34B | hexrays | callers(2): sub_8001348, sub_800151A */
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

/* @@ 0x08001174 sub_8001174 | 306B | hexrays | callers(1): sub_800151A | strings: ICOM3393F */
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

/* @@ 0x080012A6 sub_80012A6 | 118B | hexrays | callers(1): sub_8001348 | strings: P-SCAN ON; CTCSS AGC; TSQL DTCS; CTCSS AGC */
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

/* @@ 0x0800131C sub_800131C | 44B | hexrays | callers(1): sub_8001348 */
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

/* @@ 0x08001348 sub_8001348 | 466B | hexrays | callers(1): sub_800151A | strings: 0.00-000 */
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

/* @@ 0x0800151A sub_800151A | 96B | hexrays | callers(2): sub_80015B8, sub_80647CE */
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

/* @@ 0x0800157C sub_800157C | 60B | hexrays | callers(1): sub_80015B8 */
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

/* @@ 0x080015B8 sub_80015B8 | 138B | hexrays | callers(1): sub_80024CC */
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

/* @@ 0x080016C4 sub_80016C4 | 24B | hexrays | callers(1): sub_800180C */
int *sub_80016C4()
{
 int *result; // r0
 result = &FLASH_KEYR;
 FLASH_KEYR = -839939669;
 FLASH_KEYR2 = -839939669;
 return result;
}

/* @@ 0x080016CC sub_80016CC | 16B | ghidra | callers(0):  */
void sub_80016CC(void)
{
 FLASH_KEYR = 0x45670123;
 FLASH_KEYR = 0xcdef89ab;
 FLASH_KEYR2 = 0x45670123;
 FLASH_KEYR2 = 0xcdef89ab;
 return;
}

/* @@ 0x080016DC sub_80016DC | 20B | hexrays | callers(1): sub_800180C */
int *sub_80016DC()
{
 int *result; // r0
 result = &FLASH_CR;
 FLASH_CR |= 0x80u;
 FLASH_CR2 |= 0x80u;
 return result;
}

/* @@ 0x080016F0 sub_80016F0 | 110B | hexrays | callers(1): sub_800180C */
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

/* @@ 0x0800175E sub_800175E | 14B | hexrays | callers(1): sub_800180C */
int __fastcall sub_800175E(int result)
{
 if ( result >= 0 )
  FLASH_SR = result;
 else
  FLASH_SR2 = result;
 return result;
}

/* @@ 0x0800176C sub_800176C | 34B | hexrays | callers(1): sub_80017CC */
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

/* @@ 0x0800178E sub_800178E | 34B | hexrays | callers(1): sub_80017EC */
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

/* @@ 0x080017CC sub_80017CC | 32B | hexrays | callers(1): sub_80016F0 */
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

/* @@ 0x080017EC sub_80017EC | 32B | hexrays | callers(1): sub_80016F0 */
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

/* @@ 0x0800180C sub_800180C | 80B | hexrays | callers(1): sub_8001868 */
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

/* @@ 0x08001868 sub_8001868 | 20B | hexrays | callers(0):  */
int sub_8001868()
{
 sub_800180C(134221824, 134234111);
 return sub_800180C((int)&App_VectorTable, 135002111);
}

/* @@ 0x080018A0 sub_80018A0 | 138B | hexrays | callers(1): sub_8001BDC */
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

/* @@ 0x0800192A sub_800192A | 148B | hexrays | callers(1): sub_8001BDC */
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

/* @@ 0x080019D4 sub_80019D4 | 24B | hexrays | callers(1): sub_8001BDC */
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

/* @@ 0x080019EC sub_80019EC | 20B | hexrays | callers(1): sub_8001BDC */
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

/* @@ 0x08001A00 sub_8001A00 | 48B | hexrays | callers(4): App_USART3_IRQHandler, sub_80328C4, sub_8032960, sub_8032B38 */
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

/* @@ 0x08001A30 sub_8001A30 | 8B | hexrays | callers(4): App_USART3_IRQHandler, sub_8001136, sub_8032960, sub_8032B38 */
int __fastcall sub_8001A30(int result, __int16 a2)
{
 *(_WORD *)(result + 4) = a2 & 0x1FF;
 return result;
}

/* @@ 0x08001A38 sub_8001A38 | 8B | hexrays | callers(4): App_USART3_IRQHandler, sub_8001174, sub_8001348, sub_8032B8C */
int __fastcall sub_8001A38(int a1)
{
 return *(_WORD *)(a1 + 4) & 0x1FF;
}

/* @@ 0x08001A40 sub_8001A40 | 14B | hexrays | callers(4): App_USART3_IRQHandler, sub_8001136, sub_8001174, sub_8001348 */
BOOL __fastcall sub_8001A40(_WORD *a1, __int16 a2)
{
 return (unsigned __int16)(*a1 & a2) != 0;
}

/* @@ 0x08001A4E sub_8001A4E | 62B | hexrays | callers(1): App_USART3_IRQHandler */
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

/* @@ 0x08001A8C sub_8001A8C | 16B | hexrays | callers(1): App_USART3_IRQHandler */
_WORD *__fastcall sub_8001A8C(_WORD *result, __int16 a2)
{
 *result = ~(unsigned __int16)(1 << SHIBYTE(a2));
 return result;
}

/* @@ 0x08001A9C sub_8001A9C | 82B | hexrays | callers(4): sub_8001174, sub_800151A, sub_8031B00, sub_806533C */
int __fastcall sub_8001A9C(unsigned __int8 a1)
{
 sub_8001E5C(&GPIOE_CRL, 2048, a1 >> 7);
 sub_8001E5C(&GPIOE_CRL, 4096, (a1 >> 6) & 1);
 sub_8001E5C(&GPIOE_CRL, 0x2000, (a1 >> 5) & 1);
 return sub_8001E5C(&GPIOE_CRL, 0x4000, (a1 >> 4) & 1);
}

/* @@ 0x08001AF4 sub_8001AF4 | 108B | hexrays | callers(2): sub_80015B8, sub_8064390 */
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

/* @@ 0x08001B60 sub_8001B60 | 12B | hexrays | callers(3): sub_8001174, sub_8031154, sub_8031182 */
int *__fastcall sub_8001B60(__int16 a1)
{
 __int16 v1; // r1
 int *result; // r0
 v1 = 2 * a1;
 result = &TIM4_CR1;
 word_4000083C = v1;
 return result;
}

/* @@ 0x08001B6C sub_8001B6C | 112B | hexrays | callers(2): sub_80015B8, sub_8064390 */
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

/* @@ 0x08001BDC sub_8001BDC | 72B | hexrays | callers(2): sub_80015B8, sub_8064C00 */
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

/* @@ 0x08001C32 sub_8001C32 | 16B | hexrays | callers(1): sub_8031886 */
unsigned int __fastcall sub_8001C32(int a1)
{
 unsigned int result; // r0
 result = a1 | RCC_CFGR & 0xFFFF3FFF;
 RCC_CFGR = result;
 return result;
}

/* @@ 0x08001C3C sub_8001C3C | 142B | hexrays | callers(1): sub_800192A */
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

/* @@ 0x08001CCA sub_8001CCA | 18B | hexrays | callers(1): sub_8031886 */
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

/* @@ 0x08001CDC sub_8001CDC | 18B | hexrays | callers(1): sub_8031886 */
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

/* @@ 0x08001CEE sub_8001CEE | 18B | hexrays | callers(6): sub_8001AF4, sub_8001BDC, sub_8031886, sub_803217C, sub_80325A0 */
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

/* @@ 0x08001D00 sub_8001D00 | 18B | hexrays | callers(2): sub_80018A0, sub_8001E90 */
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

/* @@ 0x08001D12 sub_8001D12 | 18B | hexrays | callers(2): sub_80018A0, sub_8001E90 */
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

/* @@ 0x08001D54 sub_8001D54 | 202B | hexrays | callers(1): sub_80311C4 */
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

/* @@ 0x08001D58 sub_8001D58 | 198B | ghidra | callers(0):  */
void sub_8001D58(uint *param_1,ushort *param_2)
{
 uint uVar1;
 uint uVar2;
 uint uVar3;
 uint uVar4;
 uint uVar5;
 uVar1 = 0;
 uVar2 = (int)*(char *)((int)param_2 + 3) & 0xf;
 if ((int)*(char *)((int)param_2 + 3) << 0x1b < 0) {
  uVar2 = uVar2 | (int)(char)param_2[1];
 }
 uVar3 = (uint)*param_2;
 if ((char)*param_2 != '\0') {
  uVar5 = *param_1;
  do {
   uVar4 = 1 << (uVar1 & 0xff);
   if ((uVar4 & uVar3) == uVar4) {
    uVar5 = uVar2 << (uVar1 << 2 & 0xff) | uVar5 & ~(0xf << (uVar1 << 2 & 0xff));
    if (*(char *)((int)param_2 + 3) == '(') {
     param_1[5] = uVar4;
    }
    else if (*(char *)((int)param_2 + 3) == 'H') {
     param_1[4] = uVar4;
    }
   }
   uVar1 = uVar1 + 1;
  } while (uVar1 < 8);
  *param_1 = uVar5;
 }
 if (0xff < uVar3) {
  uVar5 = param_1[1];
  uVar1 = 0;
  do {
   uVar4 = 1 << (uVar1 + 8 & 0xff);
   if ((uVar4 & uVar3) == uVar4) {
    uVar5 = uVar2 << (uVar1 << 2 & 0xff) | uVar5 & ~(0xf << (uVar1 << 2 & 0xff));
    if (*(char *)((int)param_2 + 3) == '(') {
     param_1[5] = uVar4;
    }
    if (*(char *)((int)param_2 + 3) == 'H') {
     param_1[4] = uVar4;
    }
   }
   uVar1 = uVar1 + 1;
  } while (uVar1 < 8);
  param_1[1] = uVar5;
 }
 return;
}

/* @@ 0x08001E1E sub_8001E1E | 16B | hexrays | callers(1): sub_80311C4 */
int __fastcall sub_8001E1E(int result)
{
 *(_WORD *)result = -1;
 *(_BYTE *)(result + 2) = 2;
 *(_BYTE *)(result + 3) = 4;
 return result;
}

/* @@ 0x08001E2E sub_8001E2E | 16B | hexrays | callers(4): sub_8030ABA, sub_8032526, sub_8064E9C, sub_8064F6A */
BOOL __fastcall sub_8001E2E(int a1, __int16 a2)
{
 return (unsigned __int16)(*(_DWORD *)(a1 + 8) & a2) != 0;
}

/* @@ 0x08001E3E sub_8001E3E | 6B | hexrays | callers(8): App_EXTI0_IRQHandler, sub_80311C4, sub_8031622, sub_8031650, sub_80322A0 */
int __fastcall sub_8001E3E(int a1)
{
 return (unsigned __int16)*(_DWORD *)(a1 + 8);
}

/* @@ 0x08001E44 sub_8001E44 | 16B | hexrays | callers(1): sub_8032526 */
BOOL __fastcall sub_8001E44(int a1, __int16 a2)
{
 return (unsigned __int16)(*(_DWORD *)(a1 + 12) & a2) != 0;
}

/* @@ 0x08001E54 sub_8001E54 | 4B | hexrays | callers(1): sub_80311C4 */
int __fastcall sub_8001E54(int result, int a2)
{
 *(_DWORD *)(result + 16) = a2;
 return result;
}

/* @@ 0x08001E58 sub_8001E58 | 4B | hexrays | callers(1): sub_80311C4 */
int __fastcall sub_8001E58(int result, int a2)
{
 *(_DWORD *)(result + 20) = a2;
 return result;
}

/* @@ 0x08001E5C sub_8001E5C | 10B | hexrays | callers(6): sub_8001A9C, sub_8001B6C, sub_8031B00, sub_8064C28, sub_8064E9C */
int __fastcall sub_8001E5C(int result, int a2, int a3)
{
 if ( a3 )
  *(_DWORD *)(result + 16) = a2;
 else
  *(_DWORD *)(result + 20) = a2;
 return result;
}

/* @@ 0x08001E66 sub_8001E66 | 36B | hexrays | callers(1): sub_803217C */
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

/* @@ 0x08001E90 sub_8001E90 | 428B | hexrays | callers(3): sub_8001AF4, sub_8031886, sub_803217C */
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

/* @@ 0x0800203C sub_800203C | 142B | hexrays | callers(5): sub_8001AF4, sub_8031886, sub_803217C, sub_80325A0, sub_8066AB6 */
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

/* @@ 0x080020CA sub_80020CA | 114B | hexrays | callers(2): sub_8001AF4, sub_800213C */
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

/* @@ 0x0800213C sub_800213C | 86B | ghidra | callers(1): sub_8001AF4 */
void sub_800213C(undefined *param_1,short *param_2)
{
 short sVar1;
 ushort uVar2;
 ushort uVar3;
 ushort uVar4;
 undefined *puVar5;
 *(ushort *)(param_1 + 0x20) = *(ushort *)(param_1 + 0x20) & 0xefff;
 uVar4 = *(ushort *)(param_1 + 4);
 sVar1 = *param_2;
 uVar2 = param_2[4];
 uVar3 = param_2[1];
 puVar5 = &UNK_40012c00;
 if (param_1 != &UNK_40012c00) {
  puVar5 = &UNK_40013400;
 }
 if (param_1 == &UNK_40012c00 || param_1 == puVar5) {
  uVar4 = uVar4 & 0xbfff | param_2[6] << 6;
 }
 *(ushort *)(param_1 + 4) = uVar4;
 *(ushort *)(param_1 + 0x1c) = *(ushort *)(param_1 + 0x1c) & 0x8cff | sVar1 << 8;
 *(short *)(param_1 + 0x40) = param_2[3];
 *(ushort *)(param_1 + 0x20) = *(ushort *)(param_1 + 0x20) & 0xdfff | (uVar2 | uVar3) << 0xc;
 return;
}

/* @@ 0x08002192 sub_8002192 | 284B | hexrays | callers(1): sub_80325A0 */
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

/* @@ 0x080022AE sub_80022AE | 18B | hexrays | callers(5): sub_8001AF4, sub_8031886, sub_803217C, sub_80325A0, sub_8066AB6 */
int __fastcall sub_80022AE(int result)
{
 *(_WORD *)(result + 4) = -1;
 *(_WORD *)result = 0;
 *(_WORD *)(result + 6) = 0;
 *(_WORD *)(result + 2) = 0;
 *(_BYTE *)(result + 8) = 0;
 return result;
}

/* @@ 0x080022C0 sub_80022C0 | 20B | hexrays | callers(5): sub_8001AF4, sub_8031886, sub_803217C, sub_80325A0, sub_8066AB6 */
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

/* @@ 0x080022D4 sub_80022D4 | 16B | hexrays | callers(5): sub_8031886, sub_803217C, sub_8032692, sub_80326C6, sub_8066AB6 */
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

/* @@ 0x080022E4 sub_80022E4 | 10B | ghidra | callers(1): sub_80325A0 */
void sub_80022E4(int param_1,ushort param_2)
{
 *(ushort *)(param_1 + 8) = param_2 | *(ushort *)(param_1 + 8) & 0xff8f;
 return;
}

/* @@ 0x08002300 sub_8002300 | 14B | hexrays | callers(2): sub_8001AF4, sub_8002374 */
int __fastcall sub_8002300(int result, __int16 a2)
{
 *(_WORD *)(result + 28) = a2 | *(_WORD *)(result + 28) & 0xFFF7;
 return result;
}

/* @@ 0x0800230E sub_800230E | 16B | hexrays | callers(2): sub_8001AF4, sub_8002382 */
int __fastcall sub_800230E(int result, __int16 a2)
{
 *(_WORD *)(result + 28) = *(_WORD *)(result + 28) & 0xF7FF | (a2 << 8);
 return result;
}

/* @@ 0x0800231E sub_800231E | 20B | hexrays | callers(1): sub_80325A0 */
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

/* @@ 0x08002332 sub_8002332 | 20B | hexrays | callers(2): sub_80022E4, sub_80325A0 */
int __fastcall sub_8002332(int result, __int16 a2)
{
 *(_WORD *)(result + 8) &= 0xFFF8u;
 *(_WORD *)(result + 8) |= a2;
 return result;
}

/* @@ 0x08002346 sub_8002346 | 4B | hexrays | callers(1): sub_8066A70 */
int __fastcall sub_8002346(int result, __int16 a2)
{
 *(_WORD *)(result + 36) = a2;
 return result;
}

/* @@ 0x0800234A sub_800234A | 4B | hexrays | callers(1): sub_8066A70 */
int __fastcall sub_800234A(int result, __int16 a2)
{
 *(_WORD *)(result + 44) = a2;
 return result;
}

/* @@ 0x08002352 sub_8002352 | 6B | hexrays | callers(2): sub_803116A, sub_8031182 */
int __fastcall sub_8002352(int result, __int16 a2)
{
 *(_WORD *)(result + 64) = a2;
 return result;
}

/* @@ 0x08002358 sub_8002358 | 20B | hexrays | callers(1): sub_8002192 */
int __fastcall sub_8002358(int result, __int16 a2)
{
 *(_WORD *)(result + 24) &= 0xFFF3u;
 *(_WORD *)(result + 24) |= a2;
 return result;
}

/* @@ 0x08002366 sub_8002366 | 22B | hexrays | callers(1): sub_8002192 */
int __fastcall sub_8002366(int result, __int16 a2)
{
 *(_WORD *)(result + 24) &= 0xF3FFu;
 *(_WORD *)(result + 24) |= a2 << 8;
 return result;
}

/* @@ 0x08002374 sub_8002374 | 14B | ghidra | callers(1): sub_8002192 */
void sub_8002374(int param_1,ushort param_2)
{
 *(ushort *)(param_1 + 0x1c) = *(ushort *)(param_1 + 0x1c) & 0xfff3;
 *(ushort *)(param_1 + 0x1c) = param_2 | *(ushort *)(param_1 + 0x1c);
 return;
}

/* @@ 0x08002382 sub_8002382 | 14B | ghidra | callers(1): sub_8002192 */
void sub_8002382(int param_1,short param_2)
{
 *(ushort *)(param_1 + 0x1c) = *(ushort *)(param_1 + 0x1c) & 0xf3ff;
 *(ushort *)(param_1 + 0x1c) = *(ushort *)(param_1 + 0x1c) | param_2 << 8;
 return;
}

/* @@ 0x08002390 sub_8002390 | 4B | hexrays | callers(1): App_TIM3_IRQHandler */
int __fastcall sub_8002390(int a1)
{
 return *(unsigned __int16 *)(a1 + 52);
}

/* @@ 0x08002394 sub_8002394 | 4B | hexrays | callers(1): App_TIM3_IRQHandler */
int __fastcall sub_8002394(int a1)
{
 return *(unsigned __int16 *)(a1 + 56);
}

/* @@ 0x08002398 sub_8002398 | 14B | hexrays | callers(1): App_TIM3_IRQHandler */
BOOL __fastcall sub_8002398(int a1, __int16 a2)
{
 return (unsigned __int16)(*(_WORD *)(a1 + 16) & a2) != 0;
}

/* @@ 0x080023A6 sub_80023A6 | 2B | ghidra | callers(1): App_TIM3_IRQHandler */
void sub_80023A6(int param_1,ushort param_2)
{
 *(ushort *)(param_1 + 0x10) = ~param_2;
 return;
}

/* @@ 0x080023A8 sub_80023A8 | 8B | hexrays | callers(6): App_TIM3_IRQHandler, App_TIM5_IRQHandler, App_TIM6_IRQHandler, sub_80023A6, sub_8032692 */
int __fastcall sub_80023A8(int result, __int16 a2)
{
 *(_WORD *)(result + 16) = ~a2;
 return result;
}

/* @@ 0x080023B0 sub_80023B0 | 98B | hexrays | callers(1): sub_8002192 */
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

/* @@ 0x08002454 sub_8002454 | 120B | hexrays | callers(1): sub_8002192 */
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

/* @@ 0x080024CC sub_80024CC | 22B | hexrays | callers(1): Boot_Reset_Handler */
void __noreturn sub_80024CC()
{
 int v0; // r0
 sub_80024E2();
 v0 = sub_80015B8();
 sub_80024E6(v0);
}

/* @@ 0x080024E2 sub_80024E2 | 4B | hexrays | callers(1): sub_80024CC */
int sub_80024E2()
{
 return 1;
}

/* @@ 0x080024E6 sub_80024E6 | 14B | hexrays | callers(1): sub_80024CC */
void __fastcall __noreturn sub_80024E6(int a1)
{
 sub_80024F8(a1);
}

/* @@ 0x080024F8 sub_80024F8 | 16B | hexrays | callers(1): sub_80024E6 */
void __noreturn sub_80024F8()
{
 while ( 1 )
  __breakpoint(171);
}

/* @@ 0x08004130 App_StartCode_08004130 | 296B | hexrays | callers(1): sub_8004596 */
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

/* @@ 0x08004258 sub_8004258 | 410B | ghidra | callers(1): sub_8004596 */
void sub_8004258(byte *param_1,uint param_2,uint param_3,uint param_4,char param_5)
{
 byte bVar1;
 uint uVar2;
 uint uVar3;
 byte bVar4;
 uint uVar5;
 undefined1 *puVar6;
 int iVar7;
 uint uVar8;
 uint uVar9;
 byte *pbVar10;
 uint uVar11;
 byte *pbVar12;
 uint auStack_3c [5];
 uint local_28;
 uVar2 = (uint)*param_1;
 uVar11 = 0;
 if (uVar2 != 0) {
  uVar9 = 8 - param_4;
  local_28._0_1_ = (char)param_3;
  bVar1 = (char)local_28 - 1;
  local_28 = param_3;
  do {
   if (param_5 == '\x02') {
    sub_803060C(auStack_3c,0x11,0xff);
   }
   else {
    sub_8030648(auStack_3c,0x11);
   }
   bVar4 = (char)local_28 + param_1[1];
   uVar3 = uVar11;
   puVar6 = (undefined1 *)((int)auStack_3c + (param_3 & 0xff));
   for (uVar5 = param_3 & 0xff; ((int)uVar5 < (int)(uint)bVar4 && (uVar5 < 0x11));
     uVar5 = uVar5 + 1) {
    *puVar6 = *(undefined1 *)((uVar3 & 0xffff) + *(int *)(param_1 + 4));
    uVar3 = uVar3 + uVar2 & 0xffff;
    puVar6 = puVar6 + 1;
   }
   iVar7 = 0;
   uVar3 = 0;
   if ((local_28 & 0xff) != 0) {
    uVar3 = (uint)bVar1;
   }
   uVar5 = (uint)(byte)(param_1[1] + (char)local_28);
   if (param_5 == '\0') {
    for (; uVar3 <= uVar5; uVar5 = uVar5 - 1 & 0xff) {
     if (uVar5 < 0x11) {
      bVar4 = *(byte *)((int)auStack_3c + uVar5);
      *(byte *)((int)auStack_3c + uVar5) = (byte)iVar7 | bVar4 >> (param_4 & 0xff);
      iVar7 = (uint)bVar4 << (uVar9 & 0xff);
     }
     if (uVar5 < 0x10 && param_2 < 200) {
      (&DAT_20000008)[uVar5 * 200 + param_2] =
        (&DAT_20000008)[uVar5 * 200 + param_2] | *(byte *)((int)auStack_3c + uVar5);
     }
     if (uVar5 == 0) break;
    }
   }
   else if (param_5 == '\x01') {
    for (; uVar3 <= uVar5; uVar5 = uVar5 - 1 & 0xff) {
     if (uVar5 < 0x11) {
      bVar4 = *(byte *)((int)auStack_3c + uVar5);
      *(byte *)((int)auStack_3c + uVar5) = (byte)iVar7 | bVar4 >> (param_4 & 0xff);
      iVar7 = (uint)bVar4 << (uVar9 & 0xff);
     }
     if (uVar5 < 0x10 && param_2 < 200) {
      (&DAT_20000008)[uVar5 * 200 + param_2] =
        (&DAT_20000008)[uVar5 * 200 + param_2] ^ *(byte *)((int)auStack_3c + uVar5);
     }
     if (uVar5 == 0) break;
    }
   }
   else {
    uVar8 = 0xff << (uVar9 & 0xff) & 0xff;
    pbVar12 = (byte *)((int)auStack_3c + uVar5);
    pbVar10 = &DAT_20000008 + uVar5 * 200 + param_2;
    for (; uVar3 <= uVar5; uVar5 = uVar5 - 1 & 0xff) {
     if (uVar5 < 0x11) {
      bVar4 = *pbVar12;
      *pbVar12 = (byte)uVar8 | bVar4 >> (param_4 & 0xff);
      uVar8 = (uint)bVar4 << (uVar9 & 0xff);
     }
     if (uVar5 < 0x10 && param_2 < 200) {
      *pbVar10 = *pbVar10 & *pbVar12;
     }
     if (uVar5 == 0) break;
     pbVar10 = pbVar10 + -200;
     pbVar12 = pbVar12 + -1;
    }
   }
   uVar11 = uVar11 + 1;
   param_2 = param_2 + 1;
  } while ((int)uVar11 < (int)uVar2);
 }
 return;
}

/* @@ 0x080043F2 sub_80043F2 | 420B | hexrays | callers(1): sub_8004596 */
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

/* @@ 0x08004596 sub_8004596 | 62B | hexrays | callers(18): sub_802E524, sub_802E7BC, sub_802EAD4, sub_802EC0C, sub_802EE58 */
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

/* @@ 0x080045D4 sub_80045D4 | 736B | hexrays | callers(5): sub_8004BA0, sub_8004D84, sub_8004F70, sub_80050A6, sub_802F47E */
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

/* @@ 0x080048B4 sub_80048B4 | 62B | hexrays | callers(4): sub_8004BA0, sub_8004D84, sub_80050A6, sub_8005540 */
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

