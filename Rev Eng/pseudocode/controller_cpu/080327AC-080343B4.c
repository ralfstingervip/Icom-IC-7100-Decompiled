/* @@ 0x080327AC App_TIM3_IRQHandler | 256B | hexrays | callers(0):  */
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

/* @@ 0x080328C4 sub_80328C4 | 84B | hexrays | callers(1): sub_8064C00 */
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

/* @@ 0x08032918 sub_8032918 | 72B | hexrays | callers(1): sub_8064C00 */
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

/* @@ 0x08032960 sub_8032960 | 242B | hexrays | callers(4): sub_8030E6A, sub_8032918, sub_8064390, sub_8066AB6 */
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

/* @@ 0x08032A52 sub_8032A52 | 66B | hexrays | callers(1): sub_8032960 */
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

/* @@ 0x08032A94 sub_8032A94 | 164B | hexrays | callers(1): sub_8032960 */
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

/* @@ 0x08032B38 sub_8032B38 | 84B | hexrays | callers(2): sub_8032960, sub_8032A94 */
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

/* @@ 0x08032B8C sub_8032B8C | 274B | hexrays | callers(1): App_USART3_IRQHandler */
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

/* @@ 0x08032C9E App_USART3_IRQHandler | 162B | hexrays | callers(0):  */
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

/* @@ 0x08032DC8 sub_8032DC8 | 120B | hexrays | callers(3): sub_8030E6A, sub_8066A9C, sub_8066C2E */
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

/* @@ 0x08032E48 sub_8032E48 | 22B | hexrays | callers(1): sub_8030E6A */
int *sub_8032E48()
{
 int *result; // r0
 result = &FLASH_KEYR;
 FLASH_KEYR = -839939669;
 FLASH_KEYR2 = -839939669;
 return result;
}

/* @@ 0x08032E5E sub_8032E5E | 22B | hexrays | callers(1): sub_8030E6A */
int *sub_8032E5E()
{
 int *result; // r0
 result = &FLASH_CR;
 FLASH_CR |= 0x80u;
 FLASH_CR2 |= 0x80u;
 return result;
}

/* @@ 0x08032E74 sub_8032E74 | 116B | hexrays | callers(1): sub_8030E6A */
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

/* @@ 0x08032EE8 sub_8032EE8 | 252B | hexrays | callers(1): sub_8030E6A */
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

/* @@ 0x08032FE4 sub_8032FE4 | 92B | hexrays | callers(1): sub_8030E6A */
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

/* @@ 0x08033040 sub_8033040 | 34B | hexrays | callers(2): sub_80330B0, sub_80330CC */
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

/* @@ 0x08033062 sub_8033062 | 34B | hexrays | callers(1): sub_80330EC */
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

/* @@ 0x080330B0 sub_80330B0 | 28B | hexrays | callers(2): sub_8032EE8, sub_8032FE4 */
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

/* @@ 0x080330CC sub_80330CC | 32B | hexrays | callers(3): sub_8032E74, sub_8032EE8, sub_8032FE4 */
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

/* @@ 0x080330EC sub_80330EC | 32B | hexrays | callers(3): sub_8032E74, sub_8032EE8, sub_8032FE4 */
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

/* @@ 0x0803310C sub_803310C | 6B | hexrays | callers(6): sub_80311C4, sub_8031BA6, sub_8042950, sub_8042B58, sub_8044E0C */
int __fastcall sub_803310C(int a1, int a2)
{
 return sub_8040B54(a1, a2, 0);
}

/* @@ 0x08033114 sub_8033114 | 324B | hexrays | callers(1): FwTrailer_Entry */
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

/* @@ 0x08033258 sub_8033258 | 14B | hexrays | callers(1): sub_8033114 */
int sub_8033258()
{
 int v0; // r4
 int v1; // r6
 return *(_DWORD *)(*(_DWORD *)(v1 + 20) + 4 * v0);
}

/* @@ 0x08033266 sub_8033266 | 28B | hexrays | callers(5): sub_8032DC8, sub_80332A0, sub_8033536, sub_8066C8C, sub_8066FC0 */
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

/* @@ 0x08033282 sub_8033282 | 30B | hexrays | callers(3): sub_8032DC8, sub_80332A0, sub_8033356 */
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

/* @@ 0x080332A0 sub_80332A0 | 120B | hexrays | callers(1): sub_8040C7A */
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

/* @@ 0x08033318 sub_8033318 | 62B | hexrays | callers(3): sub_8031584, sub_80409A8, sub_8040BD8 */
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

/* @@ 0x08033356 sub_8033356 | 30B | hexrays | callers(3): sub_8031584, sub_8033536, sub_8040BB4 */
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

/* @@ 0x0803337C sub_803337C | 116B | hexrays | callers(1): sub_8033114 */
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

/* @@ 0x080333F0 sub_80333F0 | 30B | hexrays | callers(7): sub_8031584, sub_8032DC8, sub_8033536, sub_80409A8, sub_8040BD8 */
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

/* @@ 0x0803340E sub_803340E | 44B | hexrays | callers(6): sub_8031584, sub_8032DC8, sub_8033536, sub_80409A8, sub_8040BD8 */
int __fastcall sub_803340E(int a1)
{
 int v1; // r4
 v1 = a1;
 if ( !dword_20013440 && !word_20013444 && byte_20013447 == 1 )
  return sub_8040C3C(a1);
 sub_8040E8C(word_20013444 & 0xFE);
 return v1;
}

/* @@ 0x0803343A sub_803343A | 18B | hexrays | callers(1): sub_80332A0 */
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

/* @@ 0x0803346C sub_803346C | 36B | hexrays | callers(1): sub_8033490 */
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

/* @@ 0x08033490 sub_8033490 | 106B | hexrays | callers(3): sub_8033114, sub_8033536, sub_8066C8C */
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

/* @@ 0x080334FA sub_80334FA | 18B | hexrays | callers(1): sub_8033490 */
void sub_80334FA()
{
 ;
}

/* @@ 0x0803350C sub_803350C | 42B | hexrays | callers(1): sub_8031584 */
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

/* @@ 0x08033536 sub_8033536 | 180B | hexrays | callers(1): sub_80335EA */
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

/* @@ 0x080335EA sub_80335EA | 92B | hexrays | callers(1): sub_8040DF4 */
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

/* @@ 0x08033646 sub_8033646 | 34B | hexrays | callers(1): sub_8045078 */
int sub_8033646()
{
 if ( !HIBYTE(word_20013444) )
  return -25;
 if ( (unsigned __int8)byte_20013448 == 255 )
  return -43;
 ++byte_20013448;
 return 0;
}

/* @@ 0x08033670 sub_8033670 | 208B | hexrays | callers(1): sub_8031886 */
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

/* @@ 0x08033740 sub_8033740 | 54B | hexrays | callers(1): sub_8031886 */
unsigned int *__fastcall sub_8033740(unsigned int *result, unsigned int *a2)
{
 *result = *result & 0xFFFF800F | a2[2] | a2[8] | a2[4] | a2[5] | a2[6] | a2[7] | a2[9] | a2[10];
 result[1] = a2[3];
 result[2] = *a2;
 result[3] = a2[1];
 return result;
}

/* @@ 0x08033776 sub_8033776 | 20B | hexrays | callers(1): sub_8031886 */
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

/* @@ 0x080337C8 sub_80337C8 | 64B | hexrays | callers(1): sub_8031886 */
_DWORD *__fastcall sub_80337C8(_DWORD *result, int a2)
{
 result[1] = result[1] & 0xFFF0FEFF | *(_DWORD *)a2 | (*(char *)(a2 + 4) << 8);
 result[2] = result[2] & 0xFFF1F7FD | *(_DWORD *)(a2 + 12) | *(_DWORD *)(a2 + 8) | (2 * *(char *)(a2 + 5));
 result[11] = result[11] & 0xFF0FFFFF | ((unsigned __int8)(*(_BYTE *)(a2 + 16) - 1) << 20);
 return result;
}

/* @@ 0x08033808 sub_8033808 | 18B | hexrays | callers(1): sub_8031886 */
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

/* @@ 0x0803381A sub_803381A | 20B | hexrays | callers(1): sub_8031886 */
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

/* @@ 0x0803382E sub_803382E | 18B | hexrays | callers(1): sub_8031886 */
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

/* @@ 0x08033840 sub_8033840 | 10B | hexrays | callers(1): sub_8031886 */
int __fastcall sub_8033840(int result)
{
 *(_DWORD *)(result + 8) |= 8u;
 return result;
}

/* @@ 0x0803384A sub_803384A | 8B | ghidra | callers(1): sub_8031886 */
uint sub_803384A(int param_1)
{
 return (*(uint *)(param_1 + 8) & 0xff) >> 3 & 1;
}

/* @@ 0x08033852 sub_8033852 | 10B | hexrays | callers(1): sub_8031886 */
int __fastcall sub_8033852(int result)
{
 *(_DWORD *)(result + 8) |= 4u;
 return result;
}

/* @@ 0x0803385C sub_803385C | 12B | hexrays | callers(2): sub_8031886, sub_803384A */
int __fastcall sub_803385C(int a1)
{
 return (*(_DWORD *)(a1 + 8) << 24 >> 26) & 1;
}

/* @@ 0x08033868 sub_8033868 | 18B | hexrays | callers(2): App_TIM5_IRQHandler, sub_8031886 */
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

/* @@ 0x0803387A sub_803387A | 16B | hexrays | callers(1): sub_8031886 */
int __fastcall sub_803387A(int result, int a2)
{
 *(_DWORD *)(result + 4) = *(_DWORD *)(result + 4) & 0xFFFF1FFF | ((a2 - 1) << 13);
 return result;
}

/* @@ 0x0803388A sub_803388A | 18B | hexrays | callers(1): sub_8031886 */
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

/* @@ 0x0803389C sub_803389C | 128B | hexrays | callers(1): sub_8031886 */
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

/* @@ 0x08033924 sub_8033924 | 92B | hexrays | callers(5): sub_8031886, sub_803217C, sub_80325A0, sub_80328C4, sub_8066AB6 */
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

/* @@ 0x08033990 sub_8033990 | 1728B | hexrays | callers(0):  */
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

/* @@ 0x08034050 sub_8034050 | 802B | hexrays | callers(0):  */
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

/* @@ 0x080343B4 sub_80343B4 | 1184B | hexrays | callers(0):  | strings: SPLIT; MEMO */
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

