/* @@ 0x08040C7A sub_8040C7A | 176B | hexrays | callers(5): sub_8033114, sub_8040C3C, sub_8040DF4, sub_8040E68, sub_8066FC0 */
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

/* @@ 0x08040D2A sub_8040D2A | 100B | hexrays | callers(2): App_SysTick_Handler, App_TIM2_IRQHandler */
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

/* @@ 0x08040DF4 sub_8040DF4 | 116B | ghidra | callers(0):  */
/* WARNING: This function may have set the stack pointer */
void sub_8040DF4(undefined4 param_1,undefined4 param_2,uint param_3,byte *param_4,uint param_5,
        int param_6,int param_7)
{
 char cVar1;
 bool bVar2;
 uint uVar3;
 int iVar4;
 undefined4 *puVar5;
 undefined4 unaff_r4;
 uint uVar6;
 undefined4 unaff_r5;
 undefined4 uVar7;
 undefined4 unaff_r6;
 undefined4 unaff_r7;
 undefined4 unaff_r8;
 undefined4 unaff_r9;
 undefined4 unaff_r10;
 undefined4 unaff_r11;
 while (param_4[8] != 0) {
  param_4[8] = param_4[8] - 1;
  param_4[3] = 1;
  param_4[4] = (byte)param_3;
  sub_80335EA();
  param_4[3] = 0;
 }
 if ((*(ushort *)(param_4 + 10) != 0) &&
  (iVar4 = (&DAT_08066f70)[*(ushort *)(param_4 + 10)], *(int *)(iVar4 + 0xc) == 0)) {
  uVar3 = param_5;
  if (param_3 == 0) {
   param_3 = (uint)param_4[2];
   uVar3 = (uint)(byte)(param_4[1] | *param_4 | param_4[2]);
   if ((uVar3 == 0) && (param_3 = (uint)param_4[7], param_3 == 1)) {
    *(undefined4 *)(param_5 - 4) = unaff_r11;
    *(undefined4 *)(param_5 - 8) = unaff_r10;
    *(undefined4 *)(param_5 - 0xc) = unaff_r9;
    *(undefined4 *)(param_5 - 0x10) = unaff_r8;
    *(undefined4 *)(param_5 - 0x14) = unaff_r7;
    *(undefined4 *)(param_5 - 0x18) = unaff_r6;
    *(undefined4 *)(param_5 - 0x1c) = unaff_r5;
    *(undefined4 *)(param_5 - 0x20) = unaff_r4;
    *(uint *)(iVar4 + 0xc) = param_5 - 0x20;
    *(undefined1 *)(iVar4 + 7) = 1;
    sub_8040C7A();
    return;
   }
  }
  software_interrupt(1);
  sub_8040BB4(uVar3,iVar4,param_3);
  sub_8040C7A();
  return;
 }
 bVar2 = (bool)isCurrentModePrivileged();
 if (bVar2) {
  setBasePriority(0);
 }
 uVar6 = 0x8066fa4;
 uVar3 = sub_80332A0(0x8066fa4);
 if (uVar3 == 0) {
  do {
          /* WARNING: Do nothing block with infinite loop */
  } while( true );
 }
 cVar1 = *(char *)((&DAT_08066f70)[uVar3] + 7);
 iVar4 = *(int *)((&DAT_08066f70)[uVar3] + 0xc);
 if (cVar1 != '\x02') {
  if (cVar1 == '\x03') goto LAB_08040cbc;
  uVar6 = *(uint *)(iVar4 + 4);
  iVar4 = iVar4 + 0x20;
 }
 software_interrupt(0);
LAB_08040cbc:
 puVar5 = *(undefined4 **)(*(int *)(uVar6 + 4) + uVar3 * 4);
 uVar7 = puVar5[1];
 *(undefined4 *)(iVar4 + -4) = 0x1000000;
 *(undefined4 *)(iVar4 + -8) = uVar7;
 *(undefined4 *)(iVar4 + -0xc) = 0x8066fc1;
 *(undefined4 *)(iVar4 + -0x20) = *puVar5;
 *(undefined4 *)(iVar4 + -0x24) = 0xfffffff9;
 software_interrupt(0);
 *(short *)(param_6 + 10) = (short)param_5;
 *(undefined1 *)(param_6 + 9) = *(undefined1 *)(param_7 + 9);
 *(undefined4 *)(param_7 + 0xc) = 0;
 return;
}

/* @@ 0x08040E68 sub_8040E68 | 10B | hexrays | callers(1): sub_8066FC0 */
int __fastcall sub_8040E68(int a1, int a2, int a3)
{
 sub_8040BB4(a1, a2, a3);
 return sub_8040C7A();
}

/* @@ 0x08040E72 sub_8040E72 | 10B | hexrays | callers(3): sub_80333F0, sub_80450D0, sub_80450E4 */
unsigned int sub_8040E72()
{
 return __get_CPSR() & 1;
}

/* @@ 0x08040E7C sub_8040E7C | 10B | hexrays | callers(2): sub_80450D0, sub_80450E4 */
int __fastcall sub_8040E7C(char a1)
{
 int result; // r0
 result = a1 & 1;
 __asm { MSR.W   PRIMASK, R0 }
 return result;
}

/* @@ 0x08040E86 sub_8040E86 | 6B | hexrays | callers(2): sub_80333F0, sub_80450E4 */
unsigned int sub_8040E86()
{
 return __get_CPSR();
}

/* @@ 0x08040E8C sub_8040E8C | 8B | hexrays | callers(3): sub_80333F0, sub_803340E, sub_803343A */
int __fastcall sub_8040E8C(int result)
{
 __asm { MSR.W   BASEPRI, R0 }
 return result;
}

/* @@ 0x08040E94 App_SVC_Handler | 14B | hexrays | callers(0):  */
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

/* @@ 0x08040ECC sub_8040ECC | 42B | hexrays | callers(3): sub_8036142, sub_803CA42, sub_80420DE */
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

/* @@ 0x08040EF8 sub_8040EF8 | 108B | hexrays | callers(1): sub_8036142 */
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

/* @@ 0x08040F64 sub_8040F64 | 22B | hexrays | callers(2): sub_8036142, sub_805CF54 */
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

/* @@ 0x08040F7C sub_8040F7C | 356B | ghidra | callers(1): sub_803C1F4 */
void sub_8040F7C(int param_1,int param_2,char *param_3,int param_4,int param_5,byte *param_6,
        char *param_7)
{
 int iVar1;
 int iVar2;
 undefined1 auStack_28 [4];
 DAT_20001f78 = *param_3 + '\x05';
 DAT_20001f79 = param_3[1] + '\t';
 DAT_20001f7a = 0x9c;
 DAT_20001f7b = 0;
 sub_80404A6(&DAT_20001f04,(undefined1 *)0x0,auStack_28);
 iVar2 = param_4 * 0x19 + param_1;
 if (param_2 == 3) {
  if ((DAT_20001f04 == '\a') && ((&DAT_08065845)[(uint)*(ushort *)(iVar2 + 10) * 0xc] != '\0')) {
   DAT_20001f04 = '\x06';
  }
  iVar1 = sub_803071C(*(uint **)(&UNK_08065848 + (uint)*(ushort *)(iVar2 + 10) * 0xc + param_5 * 4
                 ));
  DAT_20001f0c = (undefined1)iVar1;
  DAT_20001f08 = *(undefined4 *)
          (&UNK_08065848 + (uint)*(ushort *)(iVar2 + 10) * 0xc + param_5 * 4);
 }
 else if (param_2 == 2) {
  if ((DAT_20001f04 == '\a') && ((&DAT_080559ab)[(uint)*(ushort *)(iVar2 + 10) * 0x20] != '\0')) {
   DAT_20001f04 = '\x06';
  }
  iVar1 = sub_803071C(*(uint **)(&UNK_080559b4 +
                 (uint)*(ushort *)(iVar2 + 10) * 0x20 + param_5 * 8));
  DAT_20001f0c = (undefined1)iVar1;
  DAT_20001f08 = *(undefined4 *)
          (&UNK_080559b4 + (uint)*(ushort *)(iVar2 + 10) * 0x20 + param_5 * 8);
 }
 else {
  if ((DAT_20001f04 == '\a') && ((&DAT_0805b75e)[(uint)*(ushort *)(iVar2 + 10) * 0x14] != '\0')) {
   DAT_20001f04 = '\x06';
  }
  iVar1 = sub_803071C(*(uint **)(&UNK_0805b764 +
                 (uint)*(ushort *)(iVar2 + 10) * 0x14 + param_5 * 8));
  DAT_20001f0c = (undefined1)iVar1;
  DAT_20001f08 = *(undefined4 *)
          (&UNK_0805b764 + (uint)*(ushort *)(iVar2 + 10) * 0x14 + param_5 * 8);
 }
 sub_803E4F4(0,param_4,(byte *)&DAT_20001f04,(uint)DAT_20001f7a,param_6,param_7);
 sub_803A65E((byte *)&DAT_20001f78,(byte *)&DAT_20001f04,'\0',(uint)*param_6,*param_7);
 return;
}

/* @@ 0x080410E0 sub_80410E0 | 600B | ghidra | callers(1): sub_803C1F4 */
void sub_80410E0(int param_1,int param_2,char *param_3,uint param_4,int param_5,byte *param_6,
        char *param_7)
{
 int iVar1;
 uint uVar2;
 byte *pbVar3;
 undefined1 *puVar4;
 undefined *puVar5;
 int iVar6;
 undefined1 auStack_30 [8];
 uint local_28;
 local_28 = param_4;
 sub_80404A6(&DAT_20001f04,(undefined1 *)0x0,auStack_30);
 DAT_20001f78 = *param_3 + '\x04';
 DAT_20001f79 = param_3[1] + '\x05';
 DAT_20001f7a = 0;
 DAT_20001f7b = 0;
 iVar6 = (local_28 & 0xff) * 0x19 + param_1;
 uVar2 = (uint)*(ushort *)(iVar6 + 10);
 if (param_2 == 1) {
  puVar5 = (undefined *)(uVar2 * 5);
  pbVar3 = *(byte **)(&UNK_0805b764 + uVar2 * 0x14 + param_5 * 8);
 }
 else if (param_2 == 2) {
  puVar5 = &DAT_080559a4;
  pbVar3 = *(byte **)(&UNK_080559b4 + uVar2 * 0x20 + param_5 * 8);
 }
 else {
  puVar5 = (undefined *)(uVar2 * 3);
  pbVar3 = *(byte **)(&UNK_08065848 + uVar2 * 0xc + param_5 * 4);
 }
 DAT_20001f7c = &UNK_0804d750 + (uint)*pbVar3 * 8;
 sub_803A74A((byte *)&DAT_20001f78,&DAT_20001f7c,0,(int)puVar5);
 sub_8040B4C(0x20001d10,0x80,0x20);
 if (param_2 == 1) {
  if ((DAT_20001f04 == '\a') && ((&DAT_0805b75e)[(uint)*(ushort *)(iVar6 + 10) * 0x14] != '\0')) {
   DAT_20001f04 = '\x06';
  }
  iVar1 = sub_803071C(*(uint **)(&UNK_0805b764 +
                 (uint)*(ushort *)(iVar6 + 10) * 0x14 + param_5 * 8));
  uVar2 = iVar1 - 1U & 0xff;
  iVar1 = 0;
  if (uVar2 != 0) {
   puVar4 = &DAT_20001d10;
   do {
    *puVar4 = *(undefined1 *)
         (iVar1 + *(int *)(&UNK_0805b764 +
                  param_5 * 8 + (uint)*(ushort *)(iVar6 + 10) * 0x14) + 1);
    iVar1 = iVar1 + 1;
    puVar4 = puVar4 + 1;
   } while (iVar1 < (int)uVar2);
  }
 }
 else if (param_2 == 2) {
  if ((DAT_20001f04 == '\a') && ((&DAT_0805b75e)[(uint)*(ushort *)(iVar6 + 10) * 0x14] != '\0')) {
   DAT_20001f04 = '\x06';
  }
  iVar1 = sub_803071C(*(uint **)(&UNK_080559b4 +
                 (uint)*(ushort *)(iVar6 + 10) * 0x20 + param_5 * 8));
  uVar2 = iVar1 - 1U & 0xff;
  iVar1 = 0;
  if (uVar2 != 0) {
   puVar4 = &DAT_20001d10;
   do {
    *puVar4 = *(undefined1 *)
         (iVar1 + *(int *)(&UNK_080559b4 +
                  param_5 * 8 + (uint)*(ushort *)(iVar6 + 10) * 0x20) + 1);
    iVar1 = iVar1 + 1;
    puVar4 = puVar4 + 1;
   } while (iVar1 < (int)uVar2);
  }
 }
 else {
  if ((DAT_20001f04 == '\a') && ((&DAT_08065845)[(uint)*(ushort *)(iVar6 + 10) * 0xc] != '\0')) {
   DAT_20001f04 = '\x06';
  }
  iVar1 = sub_803071C(*(uint **)(&UNK_08065848 + (uint)*(ushort *)(iVar6 + 10) * 0xc + param_5 * 4
                 ));
  uVar2 = iVar1 - 1U & 0xff;
  iVar1 = 0;
  if (uVar2 != 0) {
   puVar4 = &DAT_20001d10;
   do {
    *puVar4 = *(undefined1 *)
         (iVar1 + *(int *)(&UNK_08065848 +
                  param_5 * 4 + (uint)*(ushort *)(iVar6 + 10) * 0xc) + 1);
    iVar1 = iVar1 + 1;
    puVar4 = puVar4 + 1;
   } while (iVar1 < (int)uVar2);
  }
 }
 DAT_20001f78 = *param_3 + '\x19';
 DAT_20001f79 = param_3[1] + '\t';
 DAT_20001f7a = 0x84;
 DAT_20001f7b = 0xc;
 DAT_20001f0d = 0;
 uVar2 = sub_802FD28(0x20001d10,0x80);
 DAT_20001f0c = (undefined1)uVar2;
 DAT_20001f08 = &DAT_20001d10;
 sub_803E4F4(0,local_28 & 0xff,(byte *)&DAT_20001f04,(uint)DAT_20001f7a,param_6,param_7);
 sub_803A65E((byte *)&DAT_20001f78,(byte *)&DAT_20001f04,'\0',(uint)*param_6,*param_7);
 return;
}

/* @@ 0x08041338 sub_8041338 | 472B | ghidra | callers(1): sub_803C1F4 */
void sub_8041338(int param_1,int param_2,char *param_3,uint param_4,int param_5,byte *param_6,
        char *param_7)
{
 int iVar1;
 int iVar2;
 uint uVar3;
 undefined1 auStack_30 [8];
 uint local_28;
 local_28 = param_4;
 sub_80404A6(&DAT_20001f04,(undefined1 *)0x0,auStack_30);
 DAT_20001f78 = *param_3 + '\x05';
 DAT_20001f79 = param_3[1] + '\x02';
 DAT_20001f7a = 0x9c;
 DAT_20001f7b = 0xc;
 DAT_20001f0d = 0;
 uVar3 = local_28 & 0xff;
 iVar2 = uVar3 * 0x19 + param_1;
 if (param_2 == 1) {
  if ((DAT_20001f04 == '\a') && ((&DAT_0805b75e)[(uint)*(ushort *)(iVar2 + 10) * 0x14] != '\0')) {
   DAT_20001f04 = '\x06';
  }
  iVar1 = sub_803071C(*(uint **)(&UNK_0805b764 +
                 (uint)*(ushort *)(iVar2 + 10) * 0x14 + param_5 * 8));
  DAT_20001f0c = (undefined1)iVar1;
  DAT_20001f08 = *(undefined1 **)
          (&UNK_0805b764 + (uint)*(ushort *)(iVar2 + 10) * 0x14 + param_5 * 8);
 }
 else if (param_2 == 2) {
  if ((DAT_20001f04 == '\a') && ((&DAT_080559ab)[(uint)*(ushort *)(iVar2 + 10) * 0x20] != '\0')) {
   DAT_20001f04 = '\x06';
  }
  iVar1 = sub_803071C(*(uint **)(&UNK_080559b4 +
                 (uint)*(ushort *)(iVar2 + 10) * 0x20 + param_5 * 8));
  DAT_20001f0c = (undefined1)iVar1;
  DAT_20001f08 = *(undefined1 **)
          (&UNK_080559b4 + (uint)*(ushort *)(iVar2 + 10) * 0x20 + param_5 * 8);
 }
 else {
  if ((DAT_20001f04 == '\a') && ((&DAT_08065845)[(uint)*(ushort *)(iVar2 + 10) * 0xc] != '\0')) {
   DAT_20001f04 = '\x06';
  }
  iVar1 = sub_803071C(*(uint **)(&UNK_08065848 + (uint)*(ushort *)(iVar2 + 10) * 0xc + param_5 * 4
                 ));
  DAT_20001f0c = (undefined1)iVar1;
  DAT_20001f08 = *(undefined1 **)
          (&UNK_08065848 + (uint)*(ushort *)(iVar2 + 10) * 0xc + param_5 * 4);
 }
 sub_803E4F4(0,local_28 & 0xff,(byte *)&DAT_20001f04,(uint)DAT_20001f7a,param_6,param_7);
 sub_803A65E((byte *)&DAT_20001f78,(byte *)&DAT_20001f04,'\0',(uint)*param_6,*param_7);
 DAT_20001f78 = *param_3 + '9';
 DAT_20001f79 = param_3[1] + '\x12';
 DAT_20001f7a = 0x3e;
 DAT_20001f7b = 7;
 iVar2 = uVar3 * 0x4e;
 sub_803A7F6((byte *)&DAT_20001f78,0,(uint)(byte)(&DAT_20001156)[iVar2]);
 DAT_20001f78 = *param_3 + 'y';
 DAT_20001f79 = param_3[1] + '\x0f';
 DAT_20001f7a = 0x28;
 DAT_20001f7b = 0xc;
 DAT_20001f04 = 3;
 DAT_20001f0d = 2;
 uVar3 = sub_802FD28((int)(&DAT_20001157 + iVar2),4);
 DAT_20001f0c = (undefined1)uVar3;
 DAT_20001f08 = &DAT_20001157 + iVar2;
 sub_803A5D4((byte *)&DAT_20001f78,(byte *)&DAT_20001f04,'\0');
 return;
}

/* @@ 0x08041510 sub_8041510 | 566B | ghidra | callers(1): sub_803C1F4 */
void sub_8041510(int param_1,int param_2,char *param_3,uint param_4,int param_5,byte *param_6,
        char *param_7)
{
 char extraout_r0;
 char extraout_r0_00;
 int iVar1;
 undefined4 extraout_r3;
 int iVar2;
 uint uVar3;
 byte *pbVar4;
 undefined1 auStack_30 [8];
 uint local_28;
 local_28 = param_4;
 sub_80404A6(&DAT_20001f04,(undefined1 *)0x0,auStack_30);
 DAT_20001f78 = *param_3 + '\x05';
 DAT_20001f79 = param_3[1] + '\x02';
 DAT_20001f7a = 0x9c;
 DAT_20001f7b = 0xc;
 DAT_20001f0d = 0;
 uVar3 = local_28 & 0xff;
 iVar2 = uVar3 * 0x19 + param_1;
 if (param_2 == 1) {
  if ((DAT_20001f04 == '\a') && ((&DAT_0805b75e)[(uint)*(ushort *)(iVar2 + 10) * 0x14] != '\0')) {
   DAT_20001f04 = '\x06';
  }
  iVar1 = sub_803071C(*(uint **)(&UNK_0805b764 +
                 (uint)*(ushort *)(iVar2 + 10) * 0x14 + param_5 * 8));
  DAT_20001f0c = (undefined1)iVar1;
  DAT_20001f08 = *(byte **)(&UNK_0805b764 + (uint)*(ushort *)(iVar2 + 10) * 0x14 + param_5 * 8);
 }
 else if (param_2 == 2) {
  if ((DAT_20001f04 == '\a') && ((&DAT_080559ab)[(uint)*(ushort *)(iVar2 + 10) * 0x20] != '\0')) {
   DAT_20001f04 = '\x06';
  }
  iVar1 = sub_803071C(*(uint **)(&UNK_080559b4 +
                 (uint)*(ushort *)(iVar2 + 10) * 0x20 + param_5 * 8));
  DAT_20001f0c = (undefined1)iVar1;
  DAT_20001f08 = *(byte **)(&UNK_080559b4 + (uint)*(ushort *)(iVar2 + 10) * 0x20 + param_5 * 8);
 }
 else {
  if ((DAT_20001f04 == '\a') && ((&DAT_08065845)[(uint)*(ushort *)(iVar2 + 10) * 0xc] != '\0')) {
   DAT_20001f04 = '\x06';
  }
  iVar1 = sub_803071C(*(uint **)(&UNK_08065848 + (uint)*(ushort *)(iVar2 + 10) * 0xc + param_5 * 4
                 ));
  DAT_20001f0c = (undefined1)iVar1;
  DAT_20001f08 = *(byte **)(&UNK_08065848 + (uint)*(ushort *)(iVar2 + 10) * 0xc + param_5 * 4);
 }
 sub_803E4F4(0,local_28 & 0xff,&DAT_20001f04,(uint)DAT_20001f7a,param_6,param_7);
 sub_803A65E((byte *)&DAT_20001f78,&DAT_20001f04,'\0',(uint)*param_6,*param_7);
 sub_8040B4C(0x20001f44,5,0x20);
 sub_80404A6(&DAT_20001faf,(undefined1 *)0x0,auStack_30);
 iVar2 = uVar3 * 0x4e;
 sub_802E2C4((uint)DAT_20001faf,(uint)(byte)(&DAT_20001160)[iVar2],(undefined4 *)&DAT_20001f44,
       extraout_r3);
 uVar3 = sub_802FD28(0x20001f44,5);
 sub_802FD88((uint)DAT_20001faf,&DAT_20001f44,uVar3,0,(char *)0x0);
 pbVar4 = &DAT_20001156 + iVar2;
 sub_802FD88(3,pbVar4,10,0,(char *)0x0);
 DAT_20001f78 = ((*param_3 + -0x5f) - extraout_r0_00) - extraout_r0;
 DAT_20001f79 = param_3[1] + '\x0f';
 DAT_20001f04 = 3;
 DAT_20001f0d = 0;
 uVar3 = sub_802FD28((int)pbVar4,10);
 DAT_20001f0c = (undefined1)uVar3;
 DAT_20001f08 = pbVar4;
 sub_803A5D4((byte *)&DAT_20001f78,&DAT_20001f04,'\0');
 DAT_20001f78 = extraout_r0_00 + DAT_20001f78;
 DAT_20001f04 = DAT_20001faf;
 DAT_20001f0d = 2;
 DAT_20001f7a = extraout_r0;
 uVar3 = sub_802FD28(0x20001f44,5);
 DAT_20001f0c = (undefined1)uVar3;
 DAT_20001f08 = &DAT_20001f44;
 sub_803A5D4((byte *)&DAT_20001f78,&DAT_20001f04,'\0');
 return;
}

/* @@ 0x08041746 sub_8041746 | 330B | hexrays | callers(1): sub_803C1F4 */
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

/* @@ 0x08041890 sub_8041890 | 158B | ghidra | callers(1): sub_803C1F4 */
undefined8 sub_8041890(undefined4 param_1,char *param_2,int param_3,byte *param_4,byte *param_5)
{
 int iVar1;
 uint uVar2;
 int extraout_r3;
 byte *pbVar3;
 DAT_20001f78 = *param_2 + '\x05';
 DAT_20001f79 = param_2[1] + '\t';
 DAT_20001f7a = 0x12;
 DAT_20001f04 = 7;
 DAT_20001f0d = 0;
 DAT_20001f0c = 3;
 iVar1 = param_3 * 0x4e;
 DAT_20001f08 = &DAT_20001156 + iVar1;
 sub_803A5D4((byte *)&DAT_20001f78,&DAT_20001f04,'\0');
 if ((&DAT_20001169)[iVar1] == '\0') {
  DAT_20001f7a = 0x84;
 }
 else {
  DAT_20001f78 = *param_2 + -0x74;
  DAT_20001f79 = param_2[1] + '\n';
  DAT_20001f7a = 0;
  DAT_20001f7b = 0;
  DAT_20001f7c = &DAT_0804cd24;
  sub_803A74A((byte *)&DAT_20001f78,&DAT_20001f7c,0,extraout_r3);
  DAT_20001f7a = 0x6c;
 }
 sub_80404A6((undefined1 *)0x0,&DAT_20001f04,(undefined1 *)0x0);
 DAT_20001f78 = *param_2 + '\x19';
 DAT_20001f79 = param_2[1] + '\t';
 DAT_20001f0d = 0;
 DAT_20001f0c = 0x10;
 DAT_20001f08 = &DAT_20001159 + iVar1;
 pbVar3 = param_5;
 sub_803E4F4(0,param_3,&DAT_20001f04,(uint)DAT_20001f7a,param_4,param_5);
 uVar2 = (uint)*param_5;
 sub_803A65E((byte *)&DAT_20001f78,&DAT_20001f04,'\0',(uint)*param_4,*param_5);
 return CONCAT44(pbVar3,uVar2);
}

/* @@ 0x0804192E sub_804192E | 332B | ghidra | callers(1): sub_803C1F4 */
void sub_804192E(undefined4 param_1,char *param_2,int param_3,byte *param_4,char *param_5)
{
 char cVar1;
 int iVar2;
 uint uVar3;
 undefined1 *puVar4;
 iVar2 = param_3 * 0x4e;
 if ((&DAT_20001183)[iVar2] == '\0') {
  DAT_20001f7a = 0x9c;
 }
 else {
  DAT_20001f78 = *param_2 + -0x74;
  DAT_20001f79 = param_2[1] + '\x04';
  DAT_20001f7a = 0;
  DAT_20001f7b = 0;
  DAT_20001f7c = &DAT_0804cd24;
  sub_803A74A((byte *)&DAT_20001f78,&DAT_20001f7c,0,(int)param_4);
  DAT_20001f7a = 0x84;
 }
 DAT_20001f78 = *param_2 + '\x05';
 DAT_20001f79 = param_2[1] + '\x02';
 DAT_20001f0d = 0;
 if ((&DAT_20001156)[iVar2] == '\x01') {
  DAT_20001f04 = 3;
  puVar4 = (undefined1 *)(iVar2 + 0x20001168);
  uVar3 = 8;
 }
 else if ((&DAT_20001156)[iVar2] == '\x02') {
  DAT_20001f04 = 3;
  puVar4 = &DAT_20001178 + iVar2;
  uVar3 = 0xb;
 }
 else {
  sub_80404A6((undefined1 *)0x0,&DAT_20001f04,(undefined1 *)0x0);
  puVar4 = &DAT_20001158 + iVar2;
  uVar3 = 0x10;
 }
 uVar3 = sub_802FD28((int)puVar4,uVar3);
 DAT_20001f0c = (undefined1)uVar3;
 DAT_20001f08 = puVar4;
 sub_803E4F4(0,param_3,&DAT_20001f04,(uint)DAT_20001f7a,param_4,param_5);
 sub_803A65E((byte *)&DAT_20001f78,&DAT_20001f04,'\0',(uint)*param_4,*param_5);
 DAT_20001f78 = *param_2 + '\x11';
 DAT_20001f79 = param_2[1] + '\x0f';
 DAT_20001f7a = 0x30;
 DAT_20001f04 = 7;
 DAT_20001f0d = 0;
 DAT_20001f0c = 8;
 DAT_20001f08 = (undefined1 *)(iVar2 + 0x20001170);
 sub_803A5D4((byte *)&DAT_20001f78,&DAT_20001f04,'\0');
 if ((&DAT_20001157)[iVar2] == '\0') {
  if ((&DAT_20001156)[iVar2] == '\x01') {
   return;
  }
  cVar1 = *param_2;
  DAT_20001f79 = param_2[1] + '\x12';
  DAT_20001f7a = 0x30;
  DAT_20001f04 = 1;
  DAT_20001f0c = 8;
  DAT_20001f08 = (undefined1 *)(iVar2 + 0x20001168);
 }
 else {
  if ((&DAT_20001156)[iVar2] == '\x02') {
   return;
  }
  cVar1 = *param_2;
  DAT_20001f79 = param_2[1] + '\x11';
  DAT_20001f7a = 0x3e;
  DAT_20001f04 = 2;
  DAT_20001f0c = 0xb;
  DAT_20001f08 = &DAT_20001178 + iVar2;
 }
 DAT_20001f78 = cVar1 + 'Q';
 DAT_20001f0d = 0;
 sub_803A5D4((byte *)&DAT_20001f78,&DAT_20001f04,'\0');
 return;
}

/* @@ 0x08041A7A sub_8041A7A | 286B | ghidra | callers(1): sub_803C1F4 */
void sub_8041A7A(undefined4 param_1,char *param_2,int param_3,byte *param_4,char *param_5)
{
 char cVar1;
 int iVar2;
 undefined1 *puVar3;
 uint uVar4;
 byte bVar5;
 DAT_20001f78 = *param_2 + '\x05';
 DAT_20001f79 = param_2[1] + '\x02';
 DAT_20001f7a = 0x98;
 DAT_20001f0d = 0;
 iVar2 = param_3 * 0x4e;
 if ((&DAT_20001156)[iVar2] == '\x01') {
  DAT_20001f04 = 3;
  puVar3 = &DAT_20001169;
  uVar4 = 0xd;
 }
 else {
  sub_80404A6((undefined1 *)0x0,&DAT_20001f04,(undefined1 *)0x0);
  puVar3 = &DAT_20001157;
  uVar4 = 0x12;
 }
 uVar4 = sub_802FD28((int)(puVar3 + iVar2),uVar4);
 DAT_20001f0c = (undefined1)uVar4;
 DAT_20001f08 = puVar3 + iVar2;
 sub_803E4F4(0,param_3,&DAT_20001f04,(uint)DAT_20001f7a,param_4,param_5);
 sub_803A65E(&DAT_20001f78,&DAT_20001f04,'\0',(uint)*param_4,*param_5);
 if ((&DAT_20001156)[iVar2] != '\x01') {
  DAT_20001f78 = *param_2 + '\v';
  DAT_20001f79 = param_2[1] + '\x12';
  DAT_20001f7a = 0x30;
  DAT_20001f04 = 1;
  DAT_20001f0d = 0;
  DAT_20001f0c = 0xd;
  DAT_20001f08 = &DAT_20001169 + iVar2;
  sub_803A5D4(&DAT_20001f78,&DAT_20001f04,'\0');
 }
 if ((&DAT_20001176)[iVar2] == '\0') {
  return;
 }
 bVar5 = 0;
 uVar4 = 0;
 cVar1 = (&DAT_20001177)[iVar2];
 if (cVar1 == '\x01') {
  bVar5 = (&DAT_20001178)[iVar2] + 1;
 }
 else {
  if (cVar1 == '\x02') {
   bVar5 = (&DAT_20001178)[iVar2] + 1;
  }
  uVar4 = (uint)(cVar1 == '\x02');
 }
 DAT_20001f78 = *param_2 + 0x71;
 DAT_20001f79 = param_2[1] + 0xf;
 sub_802E524((uint)DAT_20001f78,(uint)DAT_20001f79,(uint)bVar5,'\x02',1,uVar4);
 DAT_20001f78 = *param_2 + -0x80;
 DAT_20001f79 = param_2[1] + '\x11';
 DAT_20001f7a = 0x1f;
 DAT_20001f04 = 2;
 DAT_20001f0d = 2;
 DAT_20001f0c = 5;
 DAT_20001f08 = (undefined1 *)(iVar2 + 0x20001179);
 sub_803A5D4(&DAT_20001f78,&DAT_20001f04,'\0');
 return;
}

/* @@ 0x08041B98 sub_8041B98 | 178B | ghidra | callers(1): sub_803C1F4 */
void sub_8041B98(undefined4 param_1,char *param_2,int param_3,byte *param_4,char *param_5)
{
 int iVar1;
 uint uVar2;
 undefined1 *puVar3;
 DAT_20001f78 = *param_2 + '\x05';
 DAT_20001f79 = param_2[1] + '\x02';
 DAT_20001f7a = 0x98;
 DAT_20001f0d = 0;
 iVar1 = param_3 * 0x4e;
 if ((&DAT_20001156)[iVar1] == '\x01') {
  DAT_20001f04 = 3;
  puVar3 = (undefined1 *)(iVar1 + 0x20001167);
  uVar2 = 8;
 }
 else {
  sub_80404A6((undefined1 *)0x0,&DAT_20001f04,(undefined1 *)0x0);
  puVar3 = &DAT_20001157 + iVar1;
  uVar2 = 0x10;
 }
 uVar2 = sub_802FD28((int)puVar3,uVar2);
 DAT_20001f0c = (undefined1)uVar2;
 DAT_20001f08 = puVar3;
 sub_803E4F4(0,param_3,&DAT_20001f04,(uint)DAT_20001f7a,param_4,param_5);
 sub_803A65E((byte *)&DAT_20001f78,&DAT_20001f04,'\0',(uint)*param_4,*param_5);
 if ((&DAT_20001156)[iVar1] == '\x01') {
  return;
 }
 DAT_20001f78 = *param_2 + 'Q';
 DAT_20001f79 = param_2[1] + '\x12';
 DAT_20001f7a = 0x30;
 DAT_20001f04 = 1;
 DAT_20001f0d = 0;
 DAT_20001f0c = 8;
 DAT_20001f08 = (undefined1 *)(iVar1 + 0x20001167);
 sub_803A5D4((byte *)&DAT_20001f78,&DAT_20001f04,'\0');
 return;
}

/* @@ 0x08041C5C sub_8041C5C | 398B | ghidra | callers(1): sub_803C1F4 */
void sub_8041C5C(int param_1,int param_2,char *param_3,uint param_4,int param_5,byte *param_6,
        char *param_7)
{
 int iVar1;
 uint uVar2;
 int iVar3;
 undefined1 auStack_30 [8];
 uint local_28;
 local_28 = param_4;
 sub_80404A6(&DAT_20001f04,(undefined1 *)0x0,auStack_30);
 DAT_20001f78 = *param_3 + '\x05';
 DAT_20001f79 = param_3[1] + '\x02';
 DAT_20001f7a = 0x9c;
 DAT_20001f0d = 0;
 iVar3 = (local_28 & 0xff) * 0x19 + param_1;
 if (param_2 == 1) {
  if ((DAT_20001f04 == '\a') && ((&DAT_0805b75e)[(uint)*(ushort *)(iVar3 + 10) * 0x14] != '\0')) {
   DAT_20001f04 = '\x06';
  }
  iVar1 = sub_803071C(*(uint **)(&UNK_0805b764 +
                 (uint)*(ushort *)(iVar3 + 10) * 0x14 + param_5 * 8));
  DAT_20001f0c = (undefined1)iVar1;
  DAT_20001f08 = *(int *)(&UNK_0805b764 + (uint)*(ushort *)(iVar3 + 10) * 0x14 + param_5 * 8);
 }
 else if (param_2 == 2) {
  if ((DAT_20001f04 == '\a') && ((&DAT_080559ab)[(uint)*(ushort *)(iVar3 + 10) * 0x20] != '\0')) {
   DAT_20001f04 = '\x06';
  }
  iVar1 = sub_803071C(*(uint **)(&UNK_080559b4 +
                 (uint)*(ushort *)(iVar3 + 10) * 0x20 + param_5 * 8));
  DAT_20001f0c = (undefined1)iVar1;
  DAT_20001f08 = *(int *)(&UNK_080559b4 + (uint)*(ushort *)(iVar3 + 10) * 0x20 + param_5 * 8);
 }
 else {
  if ((DAT_20001f04 == '\a') && ((&DAT_08065845)[(uint)*(ushort *)(iVar3 + 10) * 0xc] != '\0')) {
   DAT_20001f04 = '\x06';
  }
  iVar1 = sub_803071C(*(uint **)(&UNK_08065848 + (uint)*(ushort *)(iVar3 + 10) * 0xc + param_5 * 4
                 ));
  DAT_20001f0c = (undefined1)iVar1;
  DAT_20001f08 = *(int *)(&UNK_08065848 + (uint)*(ushort *)(iVar3 + 10) * 0xc + param_5 * 4);
 }
 sub_803E4F4(0,local_28 & 0xff,(byte *)&DAT_20001f04,(uint)DAT_20001f7a,param_6,param_7);
 sub_803A65E((byte *)&DAT_20001f78,(byte *)&DAT_20001f04,'\0',(uint)*param_6,*param_7);
 DAT_20001f78 = *param_3 + '\x05';
 DAT_20001f79 = param_3[1] + '\x0f';
 DAT_20001f7a = 0x9c;
 DAT_20001f04 = 3;
 DAT_20001f0d = 2;
 uVar2 = sub_802FD28(iVar3 + 0xc,0xd);
 DAT_20001f0c = (undefined1)uVar2;
 DAT_20001f08 = iVar3 + 0xc;
 sub_803E4F4(4,local_28 & 0xff,(byte *)&DAT_20001f04,(uint)DAT_20001f7a,param_6,param_7);
 sub_803A65E((byte *)&DAT_20001f78,(byte *)&DAT_20001f04,'\0',(uint)*param_6,*param_7);
 return;
}

/* @@ 0x08041DFC sub_8041DFC | 148B | hexrays | callers(3): sub_803C1F4, sub_8041890, sub_8043126 */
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

/* @@ 0x08041E90 sub_8041E90 | 462B | hexrays | callers(22): sub_803C1F4, sub_80410E0, sub_8041338, sub_8041510, sub_8041C5C */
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

/* @@ 0x0804205E sub_804205E | 128B | hexrays | callers(1): sub_803C1F4 */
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

/* @@ 0x080420DE sub_80420DE | 246B | hexrays | callers(6): sub_803C1F4, sub_8040F7C, sub_804192E, sub_8041A7A, sub_8041B98 | strings: --------  */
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

/* @@ 0x080421E0 sub_80421E0 | 176B | hexrays | callers(1): sub_803C1F4 */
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

/* @@ 0x0804229C sub_804229C | 404B | ghidra | callers(1): sub_803C1F4 */
void sub_804229C(int param_1,int param_2,char *param_3,uint param_4,int param_5,byte *param_6,
        char *param_7)
{
 int iVar1;
 int iVar2;
 undefined1 auStack_30 [8];
 uint local_28;
 local_28 = param_4;
 sub_80404A6(&DAT_20001f04,(undefined1 *)0x0,auStack_30);
 DAT_20001f78 = *param_3 + '\x05';
 DAT_20001f79 = param_3[1] + '\x02';
 DAT_20001f7a = 0x9c;
 DAT_20001f0d = 0;
 iVar2 = (local_28 & 0xff) * 0x19 + param_1;
 if (param_2 == 1) {
  if ((DAT_20001f04 == '\a') && ((&DAT_0805b75e)[(uint)*(ushort *)(iVar2 + 10) * 0x14] != '\0')) {
   DAT_20001f04 = '\x06';
  }
  iVar1 = sub_803071C(*(uint **)(&UNK_0805b764 +
                 (uint)*(ushort *)(iVar2 + 10) * 0x14 + param_5 * 8));
  DAT_20001f0c = (undefined1)iVar1;
  DAT_20001f08 = *(int *)(&UNK_0805b764 + (uint)*(ushort *)(iVar2 + 10) * 0x14 + param_5 * 8);
 }
 else if (param_2 == 2) {
  if ((DAT_20001f04 == '\a') && ((&DAT_080559ab)[(uint)*(ushort *)(iVar2 + 10) * 0x20] != '\0')) {
   DAT_20001f04 = '\x06';
  }
  iVar1 = sub_803071C(*(uint **)(&UNK_080559b4 +
                 (uint)*(ushort *)(iVar2 + 10) * 0x20 + param_5 * 8));
  DAT_20001f0c = (undefined1)iVar1;
  DAT_20001f08 = *(int *)(&UNK_080559b4 + (uint)*(ushort *)(iVar2 + 10) * 0x20 + param_5 * 8);
 }
 else {
  if ((DAT_20001f04 == '\a') && ((&DAT_08065845)[(uint)*(ushort *)(iVar2 + 10) * 0xc] != '\0')) {
   DAT_20001f04 = '\x06';
  }
  iVar1 = sub_803071C(*(uint **)(&UNK_08065848 + (uint)*(ushort *)(iVar2 + 10) * 0xc + param_5 * 4
                 ));
  DAT_20001f0c = (undefined1)iVar1;
  DAT_20001f08 = *(int *)(&UNK_08065848 + (uint)*(ushort *)(iVar2 + 10) * 0xc + param_5 * 4);
 }
 sub_803E4F4(0,local_28 & 0xff,(byte *)&DAT_20001f04,(uint)DAT_20001f7a,param_6,param_7);
 sub_803A65E((byte *)&DAT_20001f78,(byte *)&DAT_20001f04,'\0',(uint)*param_6,*param_7);
 sub_80404A6((undefined1 *)0x0,&DAT_20001f04,(undefined1 *)0x0);
 DAT_20001f78 = *param_3 + '\x11';
 DAT_20001f79 = param_3[1] + '\x0f';
 DAT_20001f7a = 0x90;
 DAT_20001f0d = 0;
 DAT_20001f0c = 0x10;
 DAT_20001f08 = iVar2 + 0xc;
 sub_803E4F4(4,local_28 & 0xff,(byte *)&DAT_20001f04,0x90,param_6,param_7);
 sub_803A65E((byte *)&DAT_20001f78,(byte *)&DAT_20001f04,'\0',(uint)*param_6,*param_7);
 return;
}

/* @@ 0x08042430 sub_8042430 | 398B | ghidra | callers(1): sub_803C1F4 */
void sub_8042430(int param_1,int param_2,char *param_3,uint param_4,int param_5,byte *param_6,
        char *param_7)
{
 int iVar1;
 int iVar2;
 undefined1 auStack_30 [8];
 uint local_28;
 local_28 = param_4;
 sub_80404A6(&DAT_20001f04,(undefined1 *)0x0,auStack_30);
 DAT_20001f78 = *param_3 + '\x05';
 DAT_20001f79 = param_3[1] + '\x02';
 DAT_20001f7a = 0x9c;
 DAT_20001f0d = 0;
 iVar2 = (local_28 & 0xff) * 0x19 + param_1;
 if (param_2 == 1) {
  if ((DAT_20001f04 == '\a') && ((&DAT_0805b75e)[(uint)*(ushort *)(iVar2 + 10) * 0x14] != '\0')) {
   DAT_20001f04 = '\x06';
  }
  iVar1 = sub_803071C(*(uint **)(&UNK_0805b764 +
                 (uint)*(ushort *)(iVar2 + 10) * 0x14 + param_5 * 8));
  DAT_20001f0c = (undefined1)iVar1;
  DAT_20001f08 = *(int *)(&UNK_0805b764 + (uint)*(ushort *)(iVar2 + 10) * 0x14 + param_5 * 8);
 }
 else if (param_2 == 2) {
  if ((DAT_20001f04 == '\a') && ((&DAT_080559ab)[(uint)*(ushort *)(iVar2 + 10) * 0x20] != '\0')) {
   DAT_20001f04 = '\x06';
  }
  iVar1 = sub_803071C(*(uint **)(&UNK_080559b4 +
                 (uint)*(ushort *)(iVar2 + 10) * 0x20 + param_5 * 8));
  DAT_20001f0c = (undefined1)iVar1;
  DAT_20001f08 = *(int *)(&UNK_080559b4 + (uint)*(ushort *)(iVar2 + 10) * 0x20 + param_5 * 8);
 }
 else {
  if ((DAT_20001f04 == '\a') && ((&DAT_08065845)[(uint)*(ushort *)(iVar2 + 10) * 0xc] != '\0')) {
   DAT_20001f04 = '\x06';
  }
  iVar1 = sub_803071C(*(uint **)(&UNK_08065848 + (uint)*(ushort *)(iVar2 + 10) * 0xc + param_5 * 4
                 ));
  DAT_20001f0c = (undefined1)iVar1;
  DAT_20001f08 = *(int *)(&UNK_08065848 + (uint)*(ushort *)(iVar2 + 10) * 0xc + param_5 * 4);
 }
 sub_803E4F4(0,local_28 & 0xff,(byte *)&DAT_20001f04,(uint)DAT_20001f7a,param_6,param_7);
 sub_803A65E((byte *)&DAT_20001f78,(byte *)&DAT_20001f04,'\0',(uint)*param_6,*param_7);
 DAT_20001f04 = 3;
 DAT_20001f78 = *param_3 + '\x11';
 DAT_20001f79 = param_3[1] + '\x0f';
 DAT_20001f7a = 0x90;
 DAT_20001f0d = 0;
 DAT_20001f0c = 8;
 DAT_20001f08 = iVar2 + 0xc;
 sub_803E4F4(4,local_28 & 0xff,(byte *)&DAT_20001f04,0x90,param_6,param_7);
 sub_803A65E((byte *)&DAT_20001f78,(byte *)&DAT_20001f04,'\0',(uint)*param_6,*param_7);
 return;
}

/* @@ 0x080425C8 sub_80425C8 | 494B | ghidra | callers(1): sub_803C1F4 */
void sub_80425C8(int param_1,int param_2,char *param_3,uint param_4,int param_5,byte *param_6,
        char *param_7)
{
 int iVar1;
 int iVar2;
 uint uVar3;
 undefined1 auStack_30 [8];
 uint local_28;
 local_28 = param_4;
 sub_80404A6(&DAT_20001f04,(undefined1 *)0x0,auStack_30);
 DAT_20001f78 = *param_3 + '\x05';
 DAT_20001f79 = param_3[1] + '\x02';
 DAT_20001f7a = 0x9c;
 DAT_20001f0d = 0;
 uVar3 = local_28 & 0xff;
 iVar2 = uVar3 * 0x19 + param_1;
 if (param_2 == 1) {
  if ((DAT_20001f04 == '\a') && ((&DAT_0805b75e)[(uint)*(ushort *)(iVar2 + 10) * 0x14] != '\0')) {
   DAT_20001f04 = '\x06';
  }
  iVar1 = sub_803071C(*(uint **)(&UNK_0805b764 +
                 (uint)*(ushort *)(iVar2 + 10) * 0x14 + param_5 * 8));
  DAT_20001f0c = (undefined1)iVar1;
  DAT_20001f08 = *(undefined1 **)
          (&UNK_0805b764 + (uint)*(ushort *)(iVar2 + 10) * 0x14 + param_5 * 8);
 }
 else if (param_2 == 2) {
  if ((DAT_20001f04 == '\a') && ((&DAT_080559ab)[(uint)*(ushort *)(iVar2 + 10) * 0x20] != '\0')) {
   DAT_20001f04 = '\x06';
  }
  iVar1 = sub_803071C(*(uint **)(&UNK_080559b4 +
                 (uint)*(ushort *)(iVar2 + 10) * 0x20 + param_5 * 8));
  DAT_20001f0c = (undefined1)iVar1;
  DAT_20001f08 = *(undefined1 **)
          (&UNK_080559b4 + (uint)*(ushort *)(iVar2 + 10) * 0x20 + param_5 * 8);
 }
 else {
  if ((DAT_20001f04 == '\a') && ((&DAT_08065845)[(uint)*(ushort *)(iVar2 + 10) * 0xc] != '\0')) {
   DAT_20001f04 = '\x06';
  }
  iVar1 = sub_803071C(*(uint **)(&UNK_08065848 + (uint)*(ushort *)(iVar2 + 10) * 0xc + param_5 * 4
                 ));
  DAT_20001f0c = (undefined1)iVar1;
  DAT_20001f08 = *(undefined1 **)
          (&UNK_08065848 + (uint)*(ushort *)(iVar2 + 10) * 0xc + param_5 * 4);
 }
 sub_803E4F4(0,local_28 & 0xff,(byte *)&DAT_20001f04,(uint)DAT_20001f7a,param_6,param_7);
 sub_803A65E((byte *)&DAT_20001f78,(byte *)&DAT_20001f04,'\0',(uint)*param_6,*param_7);
 DAT_20001f78 = *param_3 + '\x11';
 DAT_20001f79 = param_3[1] + '\x0f';
 DAT_20001f7a = 0x12;
 DAT_20001f04 = 7;
 DAT_20001f0d = 0;
 DAT_20001f0c = 3;
 iVar2 = uVar3 * 0x4e;
 DAT_20001f08 = &DAT_20001156 + iVar2;
 sub_803A5D4((byte *)&DAT_20001f78,(byte *)&DAT_20001f04,'\0');
 sub_80404A6((undefined1 *)0x0,&DAT_20001f04,(undefined1 *)0x0);
 DAT_20001f78 = *param_3 + '#';
 DAT_20001f79 = param_3[1] + '\x0f';
 DAT_20001f7a = 0x7e;
 DAT_20001f0d = 0;
 DAT_20001f0c = 0x10;
 DAT_20001f08 = &DAT_20001159 + iVar2;
 sub_803E4F4(4,local_28 & 0xff,(byte *)&DAT_20001f04,0x7e,param_6,param_7);
 sub_803A65E((byte *)&DAT_20001f78,(byte *)&DAT_20001f04,'\0',(uint)*param_6,*param_7);
 return;
}

/* @@ 0x080427B6 sub_80427B6 | 396B | ghidra | callers(1): sub_803C1F4 */
void sub_80427B6(int param_1,int param_2,char *param_3,uint param_4,int param_5,byte *param_6,
        char *param_7)
{
 int iVar1;
 int iVar2;
 undefined1 auStack_30 [8];
 uint local_28;
 local_28 = param_4;
 sub_80404A6(&DAT_20001f04,(undefined1 *)0x0,auStack_30);
 DAT_20001f78 = *param_3 + '\x05';
 DAT_20001f79 = param_3[1] + '\x02';
 DAT_20001f7a = 0x9c;
 DAT_20001f0d = 0;
 iVar2 = (local_28 & 0xff) * 0x19 + param_1;
 if (param_2 == 1) {
  if ((DAT_20001f04 == '\a') && ((&DAT_0805b75e)[(uint)*(ushort *)(iVar2 + 10) * 0x14] != '\0')) {
   DAT_20001f04 = '\x06';
  }
  iVar1 = sub_803071C(*(uint **)(&UNK_0805b764 +
                 (uint)*(ushort *)(iVar2 + 10) * 0x14 + param_5 * 8));
  DAT_20001f0c = (undefined1)iVar1;
  DAT_20001f08 = *(int *)(&UNK_0805b764 + (uint)*(ushort *)(iVar2 + 10) * 0x14 + param_5 * 8);
 }
 else if (param_2 == 2) {
  if ((DAT_20001f04 == '\a') && ((&DAT_080559ab)[(uint)*(ushort *)(iVar2 + 10) * 0x20] != '\0')) {
   DAT_20001f04 = '\x06';
  }
  iVar1 = sub_803071C(*(uint **)(&UNK_080559b4 +
                 (uint)*(ushort *)(iVar2 + 10) * 0x20 + param_5 * 8));
  DAT_20001f0c = (undefined1)iVar1;
  DAT_20001f08 = *(int *)(&UNK_080559b4 + (uint)*(ushort *)(iVar2 + 10) * 0x20 + param_5 * 8);
 }
 else {
  if ((DAT_20001f04 == '\a') && ((&DAT_08065845)[(uint)*(ushort *)(iVar2 + 10) * 0xc] != '\0')) {
   DAT_20001f04 = '\x06';
  }
  iVar1 = sub_803071C(*(uint **)(&UNK_08065848 + (uint)*(ushort *)(iVar2 + 10) * 0xc + param_5 * 4
                 ));
  DAT_20001f0c = (undefined1)iVar1;
  DAT_20001f08 = *(int *)(&UNK_08065848 + (uint)*(ushort *)(iVar2 + 10) * 0xc + param_5 * 4);
 }
 sub_803E4F4(0,local_28 & 0xff,(byte *)&DAT_20001f04,(uint)DAT_20001f7a,param_6,param_7);
 sub_803A65E((byte *)&DAT_20001f78,(byte *)&DAT_20001f04,'\0',(uint)*param_6,*param_7);
 DAT_20001f78 = *param_3 + '\x11';
 DAT_20001f79 = param_3[1] + '\x0f';
 DAT_20001f7a = 0x58;
 DAT_20001f04 = 3;
 DAT_20001f0d = 2;
 DAT_20001f0c = 0xc;
 DAT_20001f08 = iVar2 + 0xc;
 sub_803E4F4(4,local_28 & 0xff,(byte *)&DAT_20001f04,0x58,param_6,param_7);
 sub_803A65E((byte *)&DAT_20001f78,(byte *)&DAT_20001f04,'\0',(uint)*param_6,*param_7);
 return;
}

/* @@ 0x08042950 sub_8042950 | 510B | ghidra | callers(1): sub_803C1F4 */
void sub_8042950(int param_1,int param_2,char *param_3,uint param_4,int param_5,byte *param_6,
        char *param_7)
{
 int iVar1;
 undefined1 *puVar2;
 int iVar3;
 int iVar4;
 undefined1 auStack_30 [8];
 uint local_28;
 local_28 = param_4;
 sub_80404A6(&DAT_20001f04,(undefined1 *)0x0,auStack_30);
 DAT_20001f78 = *param_3 + '\x05';
 DAT_20001f79 = param_3[1] + '\x02';
 DAT_20001f7a = 0x9c;
 DAT_20001f0d = 0;
 iVar4 = (local_28 & 0xff) * 0x19 + param_1;
 if (param_2 == 1) {
  if ((DAT_20001f04 == '\a') && ((&DAT_0805b75e)[(uint)*(ushort *)(iVar4 + 10) * 0x14] != '\0')) {
   DAT_20001f04 = '\x06';
  }
  iVar1 = sub_803071C(*(uint **)(&UNK_0805b764 +
                 (uint)*(ushort *)(iVar4 + 10) * 0x14 + param_5 * 8));
  DAT_20001f0c = (undefined1)iVar1;
  DAT_20001f08 = *(undefined1 **)
          (&UNK_0805b764 + (uint)*(ushort *)(iVar4 + 10) * 0x14 + param_5 * 8);
 }
 else if (param_2 == 2) {
  if ((DAT_20001f04 == '\a') && ((&DAT_080559ab)[(uint)*(ushort *)(iVar4 + 10) * 0x20] != '\0')) {
   DAT_20001f04 = '\x06';
  }
  iVar1 = sub_803071C(*(uint **)(&UNK_080559b4 +
                 (uint)*(ushort *)(iVar4 + 10) * 0x20 + param_5 * 8));
  DAT_20001f0c = (undefined1)iVar1;
  DAT_20001f08 = *(undefined1 **)
          (&UNK_080559b4 + (uint)*(ushort *)(iVar4 + 10) * 0x20 + param_5 * 8);
 }
 else {
  if ((DAT_20001f04 == '\a') && ((&DAT_08065845)[(uint)*(ushort *)(iVar4 + 10) * 0xc] != '\0')) {
   DAT_20001f04 = '\x06';
  }
  iVar1 = sub_803071C(*(uint **)(&UNK_08065848 + (uint)*(ushort *)(iVar4 + 10) * 0xc + param_5 * 4
                 ));
  DAT_20001f0c = (undefined1)iVar1;
  DAT_20001f08 = *(undefined1 **)
          (&UNK_08065848 + (uint)*(ushort *)(iVar4 + 10) * 0xc + param_5 * 4);
 }
 sub_803E4F4(0,local_28 & 0xff,(byte *)&DAT_20001f04,(uint)DAT_20001f7a,param_6,param_7);
 sub_803A65E((byte *)&DAT_20001f78,(byte *)&DAT_20001f04,'\0',(uint)*param_6,*param_7);
 sub_803310C(0x20001f80,3);
 iVar3 = 3;
 puVar2 = &DAT_20001f80;
 iVar1 = iVar4;
 do {
  *puVar2 = *(undefined1 *)(iVar1 + 0xc);
  iVar1 = iVar1 + 1;
  iVar3 = iVar3 + -1;
  puVar2 = puVar2 + 1;
 } while (iVar3 != 0);
 DAT_20001f78 = *param_3 + '\x11';
 DAT_20001f79 = param_3[1] + '\x0f';
 DAT_20001f7a = 0x18;
 DAT_20001f04 = 3;
 DAT_20001f0d = 2;
 DAT_20001f0c = 3;
 DAT_20001f08 = &DAT_20001f80;
 sub_803A5D4((byte *)&DAT_20001f78,(byte *)&DAT_20001f04,'\0');
 sub_803310C(0x20001f3c,8);
 iVar1 = 8;
 puVar2 = &DAT_20001f3c;
 do {
  *puVar2 = *(undefined1 *)(iVar4 + 0xf);
  iVar4 = iVar4 + 1;
  iVar1 = iVar1 + -1;
  puVar2 = puVar2 + 1;
 } while (iVar1 != 0);
 DAT_20001f78 = *param_3 + ')';
 DAT_20001f79 = param_3[1] + '\x0f';
 DAT_20001f7a = 0x78;
 DAT_20001f0d = 0;
 DAT_20001f0c = 8;
 DAT_20001f08 = &DAT_20001f3c;
 sub_803A5D4((byte *)&DAT_20001f78,(byte *)&DAT_20001f04,'\0');
 return;
}

/* @@ 0x08042B58 sub_8042B58 | 490B | ghidra | callers(1): sub_803C1F4 */
void sub_8042B58(int param_1,int param_2,char *param_3,uint param_4,int param_5,byte *param_6,
        char *param_7)
{
 int iVar1;
 undefined1 *puVar2;
 int iVar3;
 undefined1 auStackY_b8 [128];
 undefined1 auStack_30 [8];
 uint local_28;
 local_28 = param_4;
 sub_80404A6(&DAT_20001f04,(undefined1 *)0x0,auStack_30);
 DAT_20001f78 = *param_3 + '\x05';
 DAT_20001f79 = param_3[1] + '\x02';
 DAT_20001f7a = 0x9c;
 DAT_20001f0d = 0;
 iVar3 = (local_28 & 0xff) * 0x19 + param_1;
 if (param_2 == 1) {
  if ((DAT_20001f04 == '\a') && ((&DAT_0805b75e)[(uint)*(ushort *)(iVar3 + 10) * 0x14] != '\0')) {
   DAT_20001f04 = '\x06';
  }
  iVar1 = sub_803071C(*(uint **)(&UNK_0805b764 +
                 (uint)*(ushort *)(iVar3 + 10) * 0x14 + param_5 * 8));
  DAT_20001f0c = (undefined1)iVar1;
  DAT_20001f08 = *(undefined1 **)
          (&UNK_0805b764 + (uint)*(ushort *)(iVar3 + 10) * 0x14 + param_5 * 8);
 }
 else if (param_2 == 2) {
  if ((DAT_20001f04 == '\a') && ((&DAT_080559ab)[(uint)*(ushort *)(iVar3 + 10) * 0x20] != '\0')) {
   DAT_20001f04 = '\x06';
  }
  iVar1 = sub_803071C(*(uint **)(&UNK_080559b4 +
                 (uint)*(ushort *)(iVar3 + 10) * 0x20 + param_5 * 8));
  DAT_20001f0c = (undefined1)iVar1;
  DAT_20001f08 = *(undefined1 **)
          (&UNK_080559b4 + (uint)*(ushort *)(iVar3 + 10) * 0x20 + param_5 * 8);
 }
 else {
  if ((DAT_20001f04 == '\a') && ((&DAT_08065845)[(uint)*(ushort *)(iVar3 + 10) * 0xc] != '\0')) {
   DAT_20001f04 = '\x06';
  }
  iVar1 = sub_803071C(*(uint **)(&UNK_08065848 + (uint)*(ushort *)(iVar3 + 10) * 0xc + param_5 * 4
                 ));
  DAT_20001f0c = (undefined1)iVar1;
  DAT_20001f08 = *(undefined1 **)
          (&UNK_08065848 + (uint)*(ushort *)(iVar3 + 10) * 0xc + param_5 * 4);
 }
 sub_803E4F4(0,local_28 & 0xff,(byte *)&DAT_20001f04,(uint)DAT_20001f7a,param_6,param_7);
 sub_803A65E((byte *)&DAT_20001f78,(byte *)&DAT_20001f04,'\0',(uint)*param_6,*param_7);
 DAT_20001f78 = *param_3 + '\x11';
 DAT_20001f79 = param_3[1] + '\x0f';
 DAT_20001f7a = 6;
 DAT_20001f04 = 7;
 DAT_20001f0d = 0;
 DAT_20001f0c = 1;
 DAT_20001f08 = auStackY_b8 + 0x80;
 sub_803A5D4((byte *)&DAT_20001f78,(byte *)&DAT_20001f04,'\0');
 sub_803310C(0x20001f34,5);
 iVar1 = 5;
 puVar2 = &DAT_20001f34;
 do {
  *puVar2 = *(undefined1 *)(iVar3 + 0xd);
  iVar3 = iVar3 + 1;
  iVar1 = iVar1 + -1;
  puVar2 = puVar2 + 1;
 } while (iVar1 != 0);
 DAT_20001f78 = *param_3 + '\x17';
 DAT_20001f79 = param_3[1] + '\x0f';
 DAT_20001f7a = 0x24;
 DAT_20001f04 = 3;
 DAT_20001f0d = 2;
 DAT_20001f0c = 5;
 DAT_20001f08 = &DAT_20001f34;
 sub_803A5D4((byte *)&DAT_20001f78,(byte *)&DAT_20001f04,'\0');
 return;
}

