/* @@ 0x08030348 sub_8030348 | 94B | hexrays | callers(1): sub_8039EB0 */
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

/* @@ 0x080303B0 sub_80303B0 | 192B | hexrays | callers(1): sub_8030348 */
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

/* @@ 0x08030528 sub_8030528 | 96B | hexrays | callers(5): sub_8004FE4, sub_8005416, sub_8005540, sub_802FD28, sub_803E360 */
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

/* @@ 0x08030588 sub_8030588 | 106B | hexrays | callers(1): sub_80603D8 */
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

/* @@ 0x0803060C sub_803060C | 8B | hexrays | callers(5): sub_8004258, sub_80043F2, sub_8031886, sub_8036142, sub_80587A8 */
int __fastcall sub_803060C(int a1, int a2, unsigned __int8 a3)
{
 return sub_8030614(a1, a2, (unsigned __int16)(a3 | (a3 << 8)) | ((unsigned __int16)(a3 | (a3 << 8)) << 16));
}

/* @@ 0x08030614 sub_8030614 | 50B | hexrays | callers(1): sub_8030648 */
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

/* @@ 0x08030648 sub_8030648 | 6B | hexrays | callers(16): sub_8004258, sub_802E2C4, sub_802ED60, sub_802FC9C, sub_8033114 */
_DWORD *__fastcall sub_8030648(_DWORD *a1, unsigned int a2)
{
 return sub_8030614(a1, a2, 0);
}

/* @@ 0x08030650 sub_8030650 | 20B | hexrays | callers(8): sub_80048B4, sub_8004BA0, sub_8004D84, sub_80050A6, sub_802FD28 */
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

/* @@ 0x08030664 sub_8030664 | 34B | hexrays | callers(6): sub_8004BA0, sub_8004D84, sub_80050A6, sub_802FD98, sub_8030528 */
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

/* @@ 0x08030688 sub_8030688 | 118B | hexrays | callers(32): sub_802E2C4, sub_802ED60, sub_802FC9C, sub_8031DD8, sub_8032960 */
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

/* @@ 0x080306A8 sub_80306A8 | 62B | ghidra | callers(0):  */
void sub_80306A8(undefined4 *param_1,undefined4 *param_2,uint param_3)
{
 uint uVar1;
 undefined4 *puVar2;
 undefined4 *puVar3;
 undefined4 *puVar4;
 undefined4 *puVar5;
 undefined4 uVar6;
 undefined4 uVar7;
 undefined4 uVar8;
 undefined4 uVar9;
 while (uVar1 = param_3 - 0x10, 0xf < param_3) {
  uVar6 = *param_2;
  uVar7 = param_2[1];
  uVar8 = param_2[2];
  uVar9 = param_2[3];
  param_2 = param_2 + 4;
  *param_1 = uVar6;
  param_1[1] = uVar7;
  param_1[2] = uVar8;
  param_1[3] = uVar9;
  param_1 = param_1 + 4;
  param_3 = uVar1;
 }
 if ((uVar1 & 8) != 0) {
  uVar6 = *param_2;
  uVar7 = param_2[1];
  param_2 = param_2 + 2;
  *param_1 = uVar6;
  param_1[1] = uVar7;
  param_1 = param_1 + 2;
 }
 puVar2 = param_1;
 puVar4 = param_2;
 if ((int)(param_3 << 0x1d) < 0) {
  puVar4 = param_2 + 1;
  puVar2 = param_1 + 1;
  *param_1 = *param_2;
 }
 puVar3 = puVar2;
 puVar5 = puVar4;
 if ((uVar1 & 2) != 0) {
  puVar5 = (undefined4 *)((int)puVar4 + 2);
  puVar3 = (undefined4 *)((int)puVar2 + 2);
  *(undefined2 *)puVar2 = *(undefined2 *)puVar4;
 }
 if ((int)(param_3 << 0x1f) < 0) {
  *(undefined1 *)puVar3 = *(undefined1 *)puVar5;
 }
 return;
}

/* @@ 0x080306FE sub_80306FE | 30B | hexrays | callers(3): sub_802ED60, sub_80348F4, sub_8036142 */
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

/* @@ 0x0803071C sub_803071C | 54B | hexrays | callers(41): sub_802ED60, sub_8031CEE, sub_8036142, sub_803C704, sub_803CA42 */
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

/* @@ 0x08030754 sub_8030754 | 116B | hexrays | callers(3): sub_802EF6C, sub_8030ABA, sub_80314EE */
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

/* @@ 0x080307C8 sub_80307C8 | 754B | hexrays | callers(1): sub_8030ABA */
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

/* @@ 0x08030ABA sub_8030ABA | 846B | hexrays | callers(1): sub_8066C2E */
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

/* @@ 0x08030E08 sub_8030E08 | 98B | hexrays | callers(1): sub_80643B8 | strings: SX3393 V0.50-000 */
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

/* @@ 0x08030E6A sub_8030E6A | 490B | hexrays | callers(2): sub_80647F6, sub_8066AB6 | strings: SX3393 V0.50-000 */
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

/* @@ 0x080310E4 sub_80310E4 | 98B | hexrays | callers(7): sub_802FD28, sub_8030528, sub_8030588, sub_8030E08, sub_8036142 */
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

/* @@ 0x08031148 sub_8031148 | 12B | hexrays | callers(1): sub_8064390 */
char *sub_8031148()
{
 char *result; // r0
 byte_20001FB8 = 0;
 result = &byte_20001FB9;
 byte_20001FB9 = 0;
 return result;
}

/* @@ 0x08031154 sub_8031154 | 22B | hexrays | callers(2): sub_8030E6A, sub_806533C */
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

/* @@ 0x0803116A sub_803116A | 24B | hexrays | callers(1): sub_806533C */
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

/* @@ 0x08031182 sub_8031182 | 50B | hexrays | callers(2): sub_8030E6A, sub_8066AB6 */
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

/* @@ 0x080311C4 sub_80311C4 | 568B | hexrays | callers(1): sub_80643B8 */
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

/* @@ 0x080313FC sub_80313FC | 242B | hexrays | callers(2): sub_80311C4, sub_8031BA6 */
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

/* @@ 0x080314EE sub_80314EE | 108B | hexrays | callers(4): sub_8030E6A, sub_806533C, sub_8066AB6, sub_8066B96 */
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

/* @@ 0x08031584 sub_8031584 | 90B | hexrays | callers(4): sub_8030E6A, sub_8031DD8, sub_806533C, sub_8066AB6 */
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

/* @@ 0x080315E4 sub_80315E4 | 62B | hexrays | callers(3): sub_8030E6A, sub_80643B8, sub_8066AB6 */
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

/* @@ 0x08031622 sub_8031622 | 46B | hexrays | callers(2): sub_80315E4, sub_8065312 */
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

/* @@ 0x08031650 sub_8031650 | 172B | hexrays | callers(2): sub_80315E4, sub_8065312 */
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

/* @@ 0x080316FC sub_80316FC | 52B | hexrays | callers(2): sub_80315E4, sub_8065312 */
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

/* @@ 0x08031730 sub_8031730 | 8B | hexrays | callers(1): sub_80643B8 */
int *sub_8031730()
{
 int *result; // r0
 result = &dword_20001E10;
 dword_20001E10 = 0;
 return result;
}

/* @@ 0x08031738 sub_8031738 | 4B | hexrays | callers(1): sub_8065312 */
int sub_8031738()
{
 return sub_803173C(0, 3);
}

/* @@ 0x0803173C sub_803173C | 132B | hexrays | callers(1): sub_80315E4 */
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

/* @@ 0x080317C0 sub_80317C0 | 8B | hexrays | callers(1): sub_80643B8 */
char *sub_80317C0()
{
 char *result; // r0
 result = byte_20001E04;
 word_20001E0C = 0;
 return result;
}

/* @@ 0x080317C8 sub_80317C8 | 190B | hexrays | callers(2): sub_80315E4, sub_8065312 */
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

/* @@ 0x08031886 sub_8031886 | 446B | hexrays | callers(1): sub_80643B8 */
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

/* @@ 0x08031A44 App_ADC1_IRQHandler | 50B | hexrays | callers(0):  */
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

/* @@ 0x08031A76 App_TIM5_IRQHandler | 34B | hexrays | callers(0):  */
int App_TIM5_IRQHandler()
{
 int v1; // [sp+0h] [bp-8h]
 sub_80023A8((int)TIM5_CR1, 1);
 if ( !byte_20001E0E )
  return v1;
 byte_20001E0E = 0;
 return sub_8033868(&ADC1_SR, 1);
}

/* @@ 0x08031B00 sub_8031B00 | 166B | hexrays | callers(2): sub_8030E6A, sub_8066AB6 */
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

/* @@ 0x08031BA6 sub_8031BA6 | 328B | hexrays | callers(2): sub_8066AB6, sub_8066B96 | strings: Touch Screen Calibration */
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

/* @@ 0x08031CEE sub_8031CEE | 234B | hexrays | callers(1): sub_8031BA6 */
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

/* @@ 0x08031DD8 sub_8031DD8 | 158B | hexrays | callers(2): sub_8030E6A, sub_8066AB6 */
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

/* @@ 0x0803217C sub_803217C | 252B | hexrays | callers(1): sub_8064C00 */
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

/* @@ 0x08032278 sub_8032278 | 40B | hexrays | callers(2): sub_8031B00, sub_8064C28 */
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

/* @@ 0x080322A0 sub_80322A0 | 118B | hexrays | callers(1): App_TIM6_IRQHandler */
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

/* @@ 0x08032316 App_EXTI0_IRQHandler | 150B | hexrays | callers(0):  */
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

/* @@ 0x08032358 sub_8032358 | 84B | ghidra | callers(0):  */
void sub_8032358(void)
{
 uint uVar1;
 short sVar2;
 undefined2 local_10;
 sub_8040B16(2);
 uVar1 = sub_8001E3E(0x40011400);
 local_10 = CONCAT11(DAT_20001e3b,DAT_20001e3c);
 if (((byte)uVar1 >> 1 & 1) == ((byte)uVar1 & 1)) {
  sVar2 = local_10 + 1;
 }
 else {
  sVar2 = local_10 + -1;
 }
 local_10._1_1_ = (undefined1)((ushort)sVar2 >> 8);
 DAT_20001e3b = local_10._1_1_;
 local_10._0_1_ = (undefined1)sVar2;
 DAT_20001e3c = (undefined1)local_10;
 return;
}

/* @@ 0x080323AC sub_80323AC | 148B | hexrays | callers(2): sub_8030E6A, sub_8066AB6 */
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

/* @@ 0x08032440 sub_8032440 | 22B | hexrays | callers(1): sub_8064C00 */
int sub_8032440()
{
 int v1; // [sp+0h] [bp-8h]
 byte_20001F2C = (unsigned __int16)sub_8001E3E((int)&GPIOB_CRL) >> 8;
 byte_20001F2D = byte_20001F2C;
 byte_20001F30 = 0;
 return v1;
}

/* @@ 0x08032456 sub_8032456 | 104B | hexrays | callers(1): App_TIM6_IRQHandler */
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

/* @@ 0x080324BE App_TIM6_IRQHandler | 40B | hexrays | callers(0):  */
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

/* @@ 0x08032514 sub_8032514 | 18B | hexrays | callers(1): sub_80643B8 */
__int16 *sub_8032514()
{
 __int16 *result; // r0
 byte_20001F90 &= ~4u;
 result = &word_20001F10;
 LOBYTE(word_20001F18) = 0;
 return result;
}

/* @@ 0x08032526 sub_8032526 | 100B | hexrays | callers(3): sub_8030E6A, sub_8065312, sub_8066AB6 */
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

/* @@ 0x080325A0 sub_80325A0 | 170B | hexrays | callers(1): sub_80643B8 */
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

/* @@ 0x0803264A sub_803264A | 72B | hexrays | callers(3): sub_8030E6A, sub_8065312, sub_8066AB6 */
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

/* @@ 0x08032692 sub_8032692 | 52B | hexrays | callers(2): sub_80325A0, sub_803264A */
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

/* @@ 0x080326C6 sub_80326C6 | 34B | hexrays | callers(1): sub_803264A */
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

/* @@ 0x080326E8 sub_80326E8 | 196B | hexrays | callers(1): sub_803264A */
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

