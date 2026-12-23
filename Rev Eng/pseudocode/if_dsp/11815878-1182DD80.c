/* @@ 0x11815878 sub_11815878 | 72B | ghidra | callers(0):  */
uint sub_11815878(uint param_1,undefined4 param_2,int param_3)
{
 int in_A1;
 uint in_A5;
 byte unaff_A10;
 uint uVar1;
 uint in_B1;
 uint in_B2;
 uint unaff_B10;
 if (in_A1 == 0) {
  in_B1 = param_1 >> (in_B2 & 0x3f);
 }
 uVar1 = -unaff_B10 & unaff_B10;
 if (in_A1 == 0) {
  in_A1 = param_3;
  in_A5 = in_B1;
 }
 if (in_A1 != 0) {
  in_A5 = -in_A5;
 }
 if (((unaff_B10 == uVar1 || -unaff_B10 == uVar1) & unaff_A10) != 0) {
  in_A5 = 0;
 }
 return in_A5;
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* 0x11815878-0x118158B8: end of remi (0x11815800), in the delay slots of the return.
 On entry: A5 = num, B10 = den, A4 = remainder in the upper bits, B2 = shift, A1 = (|num| < |den|),
 A6 = (num < 0), A10 = (num == 0x80000000) set at 0x11815854.
 Old value: 0x118158B4 reads that A10, not the caller's A10 that the load at 0x11815884 brings back one cycle later;
 0x1181587C and 0x1181588C likewise use den in B10 before it is restored.
 Wrong above: for |num| < |den| the result is num itself; it is not negated (A1 is cleared at
 0x1181589C before 0x118158A8 tests it). */
int32_t r;
if (abs_num < abs_den) {
  r = num;
} else {
  r = (int32_t)(acc >> shift);        /* unsigned shift; |num| % |den| */
  if (num < 0)
    r = -r;                         /* sign of the dividend */
}
uint32_t low_bit = -(uint32_t)den & (uint32_t)den;
if (num == INT32_MIN && ((uint32_t)den == low_bit || -(uint32_t)den == low_bit))
  r = 0;                              /* den is a power of two, positive or negative (or 0) */
return r;

/* @@ 0x118158C0 sub_118158C0 | 160B | ghidra | callers(11): sub_118003C0, sub_11800428, sub_11800A88, sub_11800FF8, sub_1180B4B0 */
uint * sub_118158C0(int param_1,uint *param_2)
{
 bool bVar1;
 bool bVar2;
 uint *puVar3;
 code *pcVar4;
 code *pcVar5;
 code *pcVar6;
 pcVar6 = (code *)0x0;
 bVar1 = false;
 if (param_1 == 0) {
  param_1 = 1;
 }
 puVar3 = sub_11814C20(param_1);
 pcVar5 = sub_11815F00;
 if (DAT_1182dab8 != (code *)0x0) {
  pcVar5 = DAT_1182dab8;
 }
 if (puVar3 == (uint *)0x0) {
  bVar2 = true;
  pcVar4 = pcVar5;
  do {
   if (bVar1) {
    (*pcVar6)();
   }
   if (bVar2) {
    (*pcVar5)();
   }
   bVar2 = false;
   bVar1 = pcVar4 != sub_11815F00;
   if (!bVar1) {
    puVar3 = (uint *)0x0;
    break;
   }
   puVar3 = sub_11814C20(param_1);
   if (DAT_1182dab8 == (code *)0x0) {
    pcVar6 = sub_11815F00;
   }
   else {
    pcVar6 = DAT_1182dab8;
   }
   bVar1 = puVar3 == (uint *)0x0;
   pcVar4 = pcVar6;
  } while (puVar3 == (uint *)0x0);
 }
 if (bVar1) {
  puVar3 = (uint *)(*pcVar6)();
 }
 return puVar3;
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* 0x118158C0-0x1181595C: no pipelined loop and no old-value read; the C above has the right effect but is hard to read,
 because the calls in delay slots appear under flags. The dropped block 0x11815958 is the NOP 4 of the return;
 the others (0x11815974, 0x11815978, 0x118159C4-0x118159DC) belong to the next functions, 0x11815960 and
 0x118159D4, and are not reached from here.
 0x11815F00 = empty default handler; dword_1182DAB8 = installed new-handler. */
void *operator_new(size_t size)
{
  if (size == 0)
    size = 1;
  void *p = malloc(size);
  while (p == NULL) {
    void (*handler)(void) = dword_1182DAB8 ? dword_1182DAB8 : sub_11815F00;
    handler();
    if (handler == sub_11815F00)
      return NULL;                /* default handler: no second try */
    p = malloc(size);
  }
  return p;
}

/* @@ 0x11815960 sub_11815960 | 116B | ghidra | callers(6): sub_1180020C, sub_11805CC8, sub_11805E74, sub_11809720, sub_1180D1D0 */
uint sub_11815960(uint param_1,uint param_2)
{
 uint uVar1;
 uint in_A7;
 uint uVar2;
 int iVar3;
 uint uVar4;
 iVar3 = LZCOUNT(param_1);
 uVar2 = LZCOUNT(param_2) - iVar3;
 uVar4 = param_2 << (uVar2 & 0x3f);
 uVar1 = param_1;
 if (iVar3 != 0) {
  uVar2 = uVar2 + 1;
 }
 while( true ) {
  if (uVar2 != 0) {
   if (uVar1 < uVar4) {
    uVar1 = uVar1 << 1;
   }
   else {
    uVar1 = (uVar1 - uVar4) * 2 + 1;
   }
  }
  if (uVar2 != 0) {
   uVar2 = uVar2 - 1;
  }
  if (iVar3 == 0) break;
  iVar3 = iVar3 + -1;
 }
 if (param_2 <= param_1) {
  param_1 = uVar1 >> (in_A7 & 0x3f);
 }
 return param_1;
}

/* @@ 0x118159D4 sub_118159D4 | 44B | ghidra | callers(0):  */
void sub_118159D4(void)
{
 return;
}

/* @@ 0x11815A00 memcpy | 160B | ghidra | callers(1): _auto_init */
void * memcpy(void *__dest,void *__src,size_t __n)
{
 uint uVar1;
 undefined1 in_A3;
 undefined8 *puVar2;
 undefined4 in_A7;
 undefined8 uVar3;
 int iVar4;
 undefined4 in_A16;
 uint uVar5;
 uint uVar6;
 undefined8 *puVar7;
 undefined1 in_B5;
 undefined8 in_B17_B16;
 uVar3 = CONCAT44(in_A7,__n);
 uVar1 = __n & 2;
 iVar4 = 1;
 puVar7 = __src;
 if ((__n & 1) != 0) {
  in_A3 = *(undefined1 *)__src;
  iVar4 = 2;
  puVar7 = (undefined8 *)((int)__src + 1);
 }
 if (uVar1 != 0) {
  in_B5 = *(undefined1 *)puVar7;
  puVar7 = (undefined8 *)((int)puVar7 + 2);
 }
 if (uVar1 != 0) {
  __src = (void *)(int)*(char *)((int)__src + iVar4);
 }
 uVar5 = __n >> 3;
 if ((__n & 4) != 0) {
  in_A16 = *(undefined4 *)puVar7;
  puVar7 = (undefined8 *)((int)puVar7 + 4);
 }
 iVar4 = 1;
 uVar6 = uVar5;
 if (uVar5 != 0) {
  uVar3 = *puVar7;
  uVar6 = uVar5 - 1;
  puVar7 = puVar7 + 1;
 }
 if (uVar5 < 3) {
  return __dest;
 }
 if (uVar6 != 0) {
  in_B17_B16 = *puVar7;
  puVar7 = puVar7 + 1;
 }
 puVar2 = __dest;
 if ((__n & 1) != 0) {
  *(undefined1 *)__dest = in_A3;
  iVar4 = 2;
  puVar2 = (undefined8 *)((int)__dest + 1);
 }
 if (uVar1 != 0) {
  *(undefined1 *)puVar2 = in_B5;
  puVar2 = (undefined8 *)((int)puVar2 + 2);
 }
 if (uVar1 != 0) {
  *(char *)((int)__dest + iVar4) = (char)__src;
 }
 if ((__n & 4) != 0) {
  *(undefined4 *)puVar2 = in_A16;
  puVar2 = (undefined8 *)((int)puVar2 + 4);
 }
 if (uVar5 != 0) {
  *puVar2 = uVar3;
  uVar5 = uVar5 - 1;
  puVar2 = puVar2 + 1;
 }
 c6000_sploop(2,0);
 if (uVar5 != 0) {
  *puVar2 = in_B17_B16;
  puVar2 = puVar2 + 1;
 }
 c6000_spkernel(0);
 *puVar2 = *puVar7;
 return __dest;
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* 0x11815A00-0x11815A94: void *memcpy(void *dst, const void *src, size_t n)
 Registers: A4 = dst (returned), A5 = write pointer, B4 = read pointer, A6 = n.
 Loop 0x11815A78-0x11815A90: SPLOOP ii = 2, ILC = n/8 - 2.
 Wrong above: "if (uVar5 < 3) return" comes too early. The return jump at 0x11815A44 has its
 delay slots, and all stores up to the second doubleword (0x11815A7C) are done in them.
 Also the loop is missing. */
const uint8_t *s = src;
uint8_t *d = dst;
uint32_t dw = n >> 3;
/* head: at most 1 + 2 + 4 + 8 + 8 bytes; all of them are loaded before the first store */
if (n & 1) *d++ = *s++;
if (n & 2) { d[0] = s[0]; d[1] = s[1]; d += 2; s += 2; }
if (n & 4) { *(unaligned uint32_t *)d = *(unaligned uint32_t *)s; d += 4; s += 4; }
if (dw >= 1) { *(unaligned uint64_t *)d = *(unaligned uint64_t *)s; d += 8; s += 8; }
if (dw >= 2) { *(unaligned uint64_t *)d = *(unaligned uint64_t *)s; d += 8; s += 8; }
for (i = 2; i < dw; i++) {              /* not entered for dw < 3 */
  *(unaligned uint64_t *)d = *(unaligned uint64_t *)s;
  d += 8;
  s += 8;
}
return dst;

/* @@ 0x11815AA0 sub_11815AA0 | 160B | ghidra | callers(2): sub_11814600, sub_11814C20 */
void sub_11815AA0(uint *param_1)
{
 uint uVar1;
 uint *puVar2;
 uint *puVar3;
 uint *puVar4;
 if (PTR___sysmem_1181cca0 == (undefined *)0x0) {
  PTR___sysmem_1181cca0 = (undefined *)param_1;
  param_1[1] = 0;
 }
 else {
  uVar1 = *(uint *)PTR___sysmem_1181cca0;
  puVar4 = (uint *)0x0;
  puVar2 = (uint *)PTR___sysmem_1181cca0;
  while( true ) {
   if (uVar1 < *param_1) {
    puVar4 = puVar2;
   }
   if (uVar1 < *param_1) {
    puVar3 = (uint *)puVar4[1];
    puVar2 = puVar3;
   }
   else {
    puVar3 = (uint *)0x0;
   }
   if (puVar3 == (uint *)0x0) break;
   uVar1 = *puVar2;
  }
  puVar3 = puVar4;
  if (puVar2 == (uint *)0x0) {
   puVar3 = (uint *)0x1;
  }
  if (puVar3 == (uint *)0x0) {
   param_1[1] = (uint)PTR___sysmem_1181cca0;
   PTR___sysmem_1181cca0 = (undefined *)param_1;
  }
  puVar3 = puVar4;
  if (puVar2 == (uint *)0x0) {
   puVar3 = (uint *)0x0;
  }
  if (puVar3 != (uint *)0x0) {
   param_1[1] = (uint)puVar2;
  }
  if (puVar2 == (uint *)0x0) {
   puVar4[1] = (uint)param_1;
  }
  if (puVar3 != (uint *)0x0) {
   puVar4[1] = (uint)param_1;
  }
  if (puVar2 == (uint *)0x0) {
   param_1[1] = 0;
  }
 }
 return;
}

/* @@ 0x11815B40 sub_11815B40 | 160B | ghidra | callers(2): sub_11814600, sub_11814C20 */
undefined * sub_11815B40(undefined *param_1,undefined *param_2)
{
 bool bVar1;
 bool bVar2;
 undefined *puVar3;
 undefined *puVar4;
 undefined *puVar5;
 undefined *puVar6;
 bVar2 = PTR___sysmem_1181cca0 == param_2;
 bVar1 = PTR___sysmem_1181cca0 != (undefined *)0x0;
 puVar3 = PTR___sysmem_1181cca0;
 if (!bVar2 && bVar1) {
  puVar3 = *(undefined **)(PTR___sysmem_1181cca0 + 4);
 }
 puVar6 = (undefined *)0x0;
 if (!bVar2 && bVar1) {
  puVar6 = PTR___sysmem_1181cca0;
  bVar1 = (bVar2 || !bVar1) && bVar1;
  if (puVar3 != (undefined *)0x0) {
   puVar6 = PTR___sysmem_1181cca0;
   bVar1 = !bVar2 && PTR___sysmem_1181cca0 != (undefined *)0x0;
  }
  do {
   param_1 = puVar6;
   puVar6 = puVar3;
   bVar2 = (bool)(puVar6 != param_2 & bVar1);
   puVar3 = puVar6;
   if (bVar2) {
    puVar3 = *(undefined **)(puVar6 + 4);
   }
   bVar1 = puVar3 != (undefined *)0x0;
  } while (bVar2);
  puVar6 = param_1;
 }
 puVar4 = puVar6;
 if (puVar3 == (undefined *)0x0) {
  puVar4 = (undefined *)0x1;
 }
 if (puVar4 == (undefined *)0x0) {
  param_1 = *(undefined **)(param_2 + 4);
 }
 puVar5 = puVar6;
 if (puVar3 == (undefined *)0x0) {
  puVar5 = (undefined *)0x0;
 }
 if (puVar4 == (undefined *)0x0) {
  PTR___sysmem_1181cca0 = param_1;
 }
 if (puVar5 != (undefined *)0x0) {
  *(undefined4 *)(puVar6 + 4) = *(undefined4 *)(param_2 + 4);
 }
 if (puVar3 == (undefined *)0x0) {
  PTR___sysmem_1181cca0 = (undefined *)0x0;
 }
 return param_2;
}

/* @@ 0x11815BE0 sub_11815BE0 | 160B | ghidra | callers(3): sub_11802590, sub_11809720, sub_1180CAB4 */
float sub_11815BE0(float param_1,float param_2)
{
 uint uVar1;
 float fVar2;
 float fVar3;
 int in_B0;
 uint uVar4;
 ulonglong uVar5;
 float fVar6;
 uVar5 = (longlong)in_B0 - (longlong)in_B0 & 0xffffffffff;
 fVar3 = ABS(param_2);
 uVar4 = (uint)uVar5 | 0x800000;
 uVar1 = (uint)fVar3 >> 0x17 & 0xff;
 if (uVar1 == 0xff) {
  if (((uint)param_2 & 0x7fffff) == 0) {
   fVar2 = 0.0;
  }
  else {
   fVar2 = NAN;
  }
 }
 else if (uVar1 == 0) {
  fVar2 = INFINITY;
 }
 else {
  fVar2 = (float)(double)((ulonglong)(1.0 / SQRT((double)fVar3)) & 0xfffff00000000000);
 }
 if ((int)param_2 < 0) {
  DAT_1181cca4 = 1;
 }
 if ((uint)ABS(param_2) >> 0x17 == 0) {
  fVar3 = 0.0;
 }
 else {
  param_1 = fVar3 * fVar2;
 }
 fVar6 = (float)((uint)(uVar5 >> 0x20) | 0x3fc00000);
 if ((uint)ABS(param_2) >> 0x17 == 0) {
  return fVar3;
 }
 fVar2 = fVar2 * (fVar6 - param_1 * (float)((int)fVar2 - uVar4));
 return fVar2 * (fVar6 - fVar3 * fVar2 * (float)((int)fVar2 - uVar4)) * fVar3;
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* 0x11815BE0-0x11815C68: no loop, C above has the right data flow, but the integer operations on float bits are hard
 to read, and the dropped block 0x11815C00 is the estimate (RSQRSP). (int)y - 0x800000 lowers the exponent
 by one: y / 2. 0x3FC00000 = 1.5. The argument is only A4; param_1 above is not an argument. */
if (signbit(x))
  *(uint32_t *)0x1181CCA4 = 1;                /* error flag; also for -0.0. The calculation goes on */
float a = fabsf(x);
if (((*(uint32_t *)&a) >> 23) == 0)             /* 0 or denormal */
  return 0.0f;
float y = rsqrsp(a);                            /* hardware estimate of 1 / sqrt(a), about 8 bits */
y = y * (1.5f - (a * y) * (y * 0.5f));          /* two Newton steps */
y = y * (1.5f - (a * y) * (y * 0.5f));
return y * a;                                   /* sqrt(|x|); infinity gives NaN (0 * inf) */

/* @@ 0x11815C80 sub_11815C80 | 128B | ghidra | callers(1): sub_1180C6D8 */
uint sub_11815C80(uint param_1,int param_2)
{
 bool bVar1;
 bool bVar2;
 bool bVar3;
 uint uVar4;
 uint uVar5;
 uint uVar6;
 uint in_A7;
 uint in_B0;
 uint in_B1;
 uVar4 = (param_1 & 0x7fffffff) >> 0x17;
 if (uVar4 != 0) {
  in_B0 = param_1 >> 0x1f;
 }
 uVar6 = 0x9e - uVar4;
 bVar3 = (int)uVar6 < 0;
 if (uVar4 != 0) {
  param_2 = 0x20;
 }
 if (bVar3) {
  in_A7 = 0;
 }
 else {
  in_B0 = 1;
 }
 if (uVar4 != 0) {
  in_B1 = (uint)((int)uVar6 < param_2);
 }
 if (bVar3) {
  in_A7 = in_A7 & 0xffff | 0x80000000;
 }
 if (in_B0 == 0) {
  in_A7 = 0xffffffff;
 }
 uVar5 = 0x9e;
 if (bVar3) {
  uVar5 = in_A7;
 }
 bVar1 = uVar4 != 0;
 bVar2 = bVar1 && bVar3;
 if (uVar4 == 0) {
  return 0;
 }
 if (bVar1 && bVar3) {
  in_B1 = 0;
 }
 else {
  in_A7 = 0;
  uVar5 = (param_1 & 0x7fffff) << 8;
  in_B0 = param_1 >> 0x1f;
 }
 if (!bVar1 || !bVar3) {
  uVar4 = in_A7 & 0xffff | 0x80000000;
  uVar5 = uVar4 + uVar5 >> (uVar6 & 0x3f);
  if (in_B1 != 0) {
   bVar2 = (int)uVar5 < 0;
  }
  if (in_B0 == 0) {
   bVar2 = false;
  }
  if (in_B1 == 0) {
   return 0;
  }
  if (bVar2) {
   uVar5 = uVar4;
  }
  if (in_B0 == 0) {
   bVar2 = true;
  }
  if (!bVar2) {
   uVar5 = -uVar5;
  }
 }
 return uVar5;
}

/* @@ 0x11815D00 _c_int00 | 128B | ghidra | callers(1): vec_RESET */
/* WARNING: This function may have set the stack pointer */
void _c_int00(undefined4 param_1)
{
 _auto_init(&__cinit_table,(size_t *)_auto_init);
 _args_main();
 exit(1);
 do {
          /* WARNING: Do nothing block with infinite loop */
 } while( true );
}

/* @@ 0x11815D80 sub_11815D80 | 96B | ghidra | callers(2): sub_11802094, sub_118029EC */
void sub_11815D80(uint *param_1,int param_2,uint param_3,undefined *param_4)
{
 sub_11814A60(param_1,param_2,param_3,0,0,param_4,0,(undefined *)0x0,0,0,(undefined *)0x0);
 return;
}

/* @@ 0x11815DE0 sub_11815DE0 | 96B | ghidra | callers(13): isr_INT7, sub_118011E4, sub_118016EC, sub_11801DEC, sub_118023CC */
float sub_11815DE0(float param_1,float param_2)
{
 uint uVar1;
 float fVar2;
 fVar2 = (float)((uint)param_2 & 0x80000000);
 uVar1 = (uint)param_2 >> 0x17 & 0xff;
 if (uVar1 == 0xff) {
  if (((uint)param_2 & 0x7fffff) != 0) {
   fVar2 = NAN;
  }
 }
 else if (uVar1 == 0) {
  fVar2 = (float)((uint)fVar2 | 0x7f800000);
 }
 else if ((uVar1 < 0xfe) && ((uVar1 != 0xfd || (((uint)param_2 & 0x7fffff) == 0)))) {
  fVar2 = (float)(double)((ulonglong)(1.0 / (double)param_2) & 0xfffff00000000000);
 }
 fVar2 = fVar2 * (2.0 - param_2 * fVar2);
 if ((uint)ABS(param_2) >> 0x17 == 0) {
  fVar2 = (float)((uint)param_1 | 0x7fffffff);
 }
 else {
  fVar2 = param_1 * fVar2 * (2.0 - param_2 * fVar2);
 }
 return fVar2;
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* 0x11815DE0-0x11815E30: straight code, no loop. The removed block 0x11815DE0 is only the inner part of
 the RCPSP instruction. C above is right here, except for the order of the last products
 (rounding): the second Newton step is finished before the multiplication by a. */
float r = RCPSP(b);                             /* 8-bit hardware estimate of 1/b */
r = r * (2.0f - b * r);
r = r * (2.0f - b * r);
if (((bits(b) >> 23) & 0xFF) == 0)              /* b = 0 or denormal */
  return from_bits(bits(a) | 0x7FFFFFFF);     /* NaN pattern with the sign of a */
return a * r;

/* @@ 0x11815E40 sub_11815E40 | 64B | ghidra | callers(4): pinit_ctor_5, pinit_ctor_7, sub_118011E4, sub_1180EE70 */
void sub_11815E40(undefined4 *param_1)
{
 undefined4 *puVar1;
 puVar1 = param_1;
 *param_1 = DAT_1181cca8;
 DAT_1181cca8 = puVar1;
 DAT_1181cc8c = sub_11815380;
 return;
}

/* @@ 0x11815E80 _args_main | 64B | ghidra | callers(1): _c_int00 */
undefined4 _args_main(void)
{
 dsp_init();
 dsp_main_loop();
 return 0;
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* 0x11815E80-0x11815EB0: int _args_main(void)
 0x11815E96 is the jump to main (0x118145E0); the instructions behind it are its delay slots and
 are executed. They set the arguments. __c_args__ is the link-time constant -1 (no arguments), so
 the loads never happen. C above has the right result, with the body of main inlined. */
ARGS *args = (ARGS *)-1;
int argc = 0;
char **argv = 0;
if (args != (ARGS *)-1) {               /* never true in this image */
  argc = args->argc;
  argv = args->argv;                  /* address args + 4 */
}
return main(argc, argv);                /* dsp_init(); dsp_main_loop(); return 0; */

/* @@ 0x11815EC0 sub_11815EC0 | 64B | ghidra | callers(1): sub_1180B718 */
void sub_11815EC0(undefined4 *param_1,undefined4 *param_2)
{
 c6000_sploopd(1,0);
 c6000_spkernel(0);
 *param_1 = *param_2;
 return;
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* 0x11815ED0-0x11815EE8: void copy_words(uint32_t *dst, const uint32_t *src, int bytes)
 SPLOOPD ii = 1, body 7 cycles, ILC = bytes/4 - 4, so bytes/4 passes.
 Registers: A30 = dst, B30 = src, A6 = byte count (third argument, missing above).
 Wrong above: only one word is copied, without the loop.
 The count must be at least 4 words: below that ILC becomes negative and the loop runs away.
 The only caller (0x1180B72C) copies 13 words. */
n = bytes >> 2;
for (i = 0; i < n; i++)
  dst[i] = src[i];
return;

/* @@ 0x11815F00 sub_11815F00 | 32B | ghidra | callers(0):  */
void sub_11815F00(void)
{
 return;
}

/* @@ 0x11815F20 sub_11815F20 | 32B | ghidra | callers(3): sub_11804F74, sub_11809470, sub_11815F40 */
void sub_11815F20(int param_1)
{
 if (param_1 == 0) {
  return;
 }
 sub_11814600(param_1);
 return;
}

/* @@ 0x11815F40 sub_11815F40 | 32B | ghidra | callers(3): sub_118004D8, sub_11802894, sub_11810B28 */
void sub_11815F40(int param_1)
{
 if (param_1 == 0) {
  return;
 }
 sub_11814600(param_1);
 return;
}

/* @@ 0x11815F60 sub_11815F60 | 32B | ghidra | callers(1): sub_11814A60 */
uint * sub_11815F60(uint *param_1,byte param_2,uint param_3)
{
 undefined1 *puVar1;
 bool bVar2;
 uint uVar3;
 uint uVar4;
 uint uVar5;
 uint uVar6;
 uint *puVar7;
 uint *puVar8;
 undefined3 in_register_00001011;
 uVar3 = CONCAT31(in_register_00001011,param_2);
 uVar4 = -(int)param_1;
 uVar5 = uVar4 & 7;
 bVar2 = uVar5 < uVar3;
 uVar6 = 0;
 if (bVar2) {
  uVar6 = uVar4 & 2;
  uVar3 = uVar3 - uVar5;
 }
 uVar5 = uVar4 & 1;
 if (bVar2) {
  uVar4 = uVar4 & 4;
 }
 else {
  uVar4 = 0;
  uVar5 = 0;
 }
 puVar7 = param_1;
 if (uVar5 != 0) {
  puVar7 = (uint *)((int)param_1 + 1);
  *(undefined1 *)param_1 = 0;
 }
 uVar5 = uVar3;
 if (uVar3 == 0) {
  uVar5 = 0;
 }
 if (uVar6 != 0) {
  *(undefined2 *)puVar7 = 0;
  puVar7 = (uint *)((int)puVar7 + 2);
 }
 if (uVar4 != 0) {
  *puVar7 = 0;
  puVar7 = puVar7 + 1;
 }
 puVar8 = puVar7;
 if (0xf < uVar3) {
  c6000_sploop(1,0);
  puVar8 = puVar7 + 4;
  puVar7[0] = 0;
  puVar7[1] = 0;
  puVar7[2] = 0;
  puVar7[3] = 0;
  c6000_spkernel(0x20);
 }
 puVar7 = puVar8;
 if ((uVar5 & 8) != 0) {
  puVar7 = puVar8 + 2;
  puVar8[0] = 0;
  puVar8[1] = 0;
 }
 puVar8 = puVar7;
 if ((uVar5 & 4) != 0) {
  puVar8 = puVar7 + 1;
  *puVar7 = 0;
 }
 if ((uVar5 & 2) != 0) {
  *(undefined1 *)puVar8 = 0;
 }
 puVar1 = (undefined1 *)((int)puVar8 + 1);
 if ((uVar5 & 2) != 0) {
  puVar8 = (uint *)((int)puVar8 + 2);
  *puVar1 = 0;
 }
 if ((uVar5 & 1) != 0) {
  *(undefined1 *)puVar8 = 0;
 }
 return param_1;
}

/* @@ 0x11815F80 sub_11815F80 | 32B | ghidra | callers(7): sub_118004D8, sub_11800AEC, sub_11802894, sub_1180B534, sub_1180D86C */
uint * sub_11815F80(int param_1,uint *param_2)
{
 bool bVar1;
 bool bVar2;
 uint *puVar3;
 code *pcVar4;
 code *pcVar5;
 code *pcVar6;
 pcVar6 = (code *)0x0;
 bVar1 = false;
 if (param_1 == 0) {
  param_1 = 1;
 }
 puVar3 = sub_11814C20(param_1);
 pcVar5 = sub_11815F00;
 if (DAT_1182dab8 != (code *)0x0) {
  pcVar5 = DAT_1182dab8;
 }
 if (puVar3 == (uint *)0x0) {
  bVar2 = true;
  pcVar4 = pcVar5;
  do {
   if (bVar1) {
    (*pcVar6)();
   }
   if (bVar2) {
    (*pcVar5)();
   }
   bVar2 = false;
   bVar1 = pcVar4 != sub_11815F00;
   if (!bVar1) {
    puVar3 = (uint *)0x0;
    break;
   }
   puVar3 = sub_11814C20(param_1);
   if (DAT_1182dab8 == (code *)0x0) {
    pcVar6 = sub_11815F00;
   }
   else {
    pcVar6 = DAT_1182dab8;
   }
   bVar1 = puVar3 == (uint *)0x0;
   pcVar4 = pcVar6;
  } while (puVar3 == (uint *)0x0);
 }
 if (bVar1) {
  puVar3 = (uint *)(*pcVar6)();
 }
 return puVar3;
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* 0x11815F80-0x11815F84: only a jump to operator_new (sub_118158C0); the body above is that function.
 Dropped blocks 0x11815958-0x118159DC: 0x11815958 is the last delay slot of its return, the others
 belong to the following unsigned division (0x11815960). Nothing is missing.
 C above is right here, but unrolled in a confusing way. Simple form of 0x118158C0-0x1181595C: */
void *operator_new_array(uint32_t size)
{
  void *p;
  if (size == 0)
    size = 1;
  p = malloc(size);                                    /* sub_11814C20 */
  while (p == 0) {
    void (*h)(void) = new_handler ? new_handler      /* dword_1182DAB8, 0 at start */
                   : default_new_handler;   /* sub_11815F00, empty */
    h();
    if (h == default_new_handler)
      return 0;                                    /* no handler installed: give up */
    p = malloc(size);
  }
  return p;
}

/* @@ 0x11815FA0 sub_11815FA0 | 32B | ghidra | callers(0):  */
void sub_11815FA0(void)
{
 return;
}

/* @@ 0x11815FC0 sub_11815FC0 | 32B | ghidra | callers(1): exit */
void sub_11815FC0(void)
{
 do {
          /* WARNING: Do nothing block with infinite loop */
 } while( true );
}

/* @@ 0x11815FE0 isr_default | 32B | ghidra | callers(11): vec_INT10, vec_INT11, vec_INT12, vec_INT4, vec_INT5 */
void isr_default(void)
{
 return;
}

/* @@ 0x1182DC00 vec_RESET | 32B | ghidra | callers(0):  */
void vec_RESET(void)
{
 undefined4 in_A4;
 _c_int00(in_A4);
 return;
}

/* @@ 0x1182DC20 vec_NMI | 32B | ghidra | callers(0):  */
void vec_NMI(void)
{
 isr_default();
 return;
}

/* @@ 0x1182DC40 vec_RSVD2 | 32B | ghidra | callers(0):  */
void vec_RSVD2(void)
{
 isr_default();
 return;
}

/* @@ 0x1182DC60 vec_RSVD3 | 32B | ghidra | callers(0):  */
void vec_RSVD3(void)
{
 isr_default();
 return;
}

/* @@ 0x1182DC80 vec_INT4 | 32B | ghidra | callers(0):  */
void vec_INT4(void)
{
 isr_default();
 return;
}

/* @@ 0x1182DCA0 vec_INT5 | 32B | ghidra | callers(0):  */
void vec_INT5(void)
{
 isr_default();
 return;
}

/* @@ 0x1182DCC0 vec_INT6 | 32B | ghidra | callers(0):  */
void vec_INT6(void)
{
 isr_default();
 return;
}

/* @@ 0x1182DCE0 vec_INT7 | 32B | ghidra | callers(0):  */
void vec_INT7(void)
{
 undefined4 in_A4;
 isr_INT7(in_A4);
 return;
}

/* @@ 0x1182DD00 vec_INT8 | 32B | ghidra | callers(0):  */
void vec_INT8(void)
{
 isr_default();
 return;
}

/* @@ 0x1182DD20 vec_INT9 | 32B | ghidra | callers(0):  */
void vec_INT9(void)
{
 isr_default();
 return;
}

/* @@ 0x1182DD40 vec_INT10 | 32B | ghidra | callers(0):  */
void vec_INT10(void)
{
 isr_default();
 return;
}

/* @@ 0x1182DD60 vec_INT11 | 32B | ghidra | callers(0):  */
void vec_INT11(void)
{
 isr_default();
 return;
}

/* @@ 0x1182DD80 vec_INT12 | 32B | ghidra | callers(0):  */
void vec_INT12(void)
{
 isr_default();
 return;
}

