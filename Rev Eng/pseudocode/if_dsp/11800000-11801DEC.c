/* @@ 0x11800000 sub_11800000 | 68B | ghidra | callers(0):  */
void sub_11800000(int param_1)
{
 bool bVar1;
 int iVar2;
 int iVar3;
 iVar3 = *(int *)(param_1 + 0xc);
 iVar2 = *(int *)(param_1 + 8);
 if (iVar3 < iVar2) {
  *(undefined1 *)(param_1 + 0x19) = 1;
 }
 else {
  *(undefined1 *)(param_1 + 0x19) = 0;
 }
 bVar1 = iVar2 < iVar3 + *(int *)(param_1 + 4);
 if (bVar1) {
  iVar2 = 1;
  *(undefined1 *)(param_1 + 0x18) = 1;
 }
 if (bVar1 || iVar3 < iVar2) {
  *(undefined1 *)(param_1 + 0x18) = 0;
 }
 return;
}

/* @@ 0x11800044 sub_11800044 | 128B | ghidra | callers(0):  */
void sub_11800044(int *param_1,undefined4 param_2)
{
 bool bVar1;
 int iVar2;
 int iVar3;
 iVar3 = param_1[3];
 iVar2 = param_1[2];
 if (iVar3 < iVar2) {
  *(undefined1 *)((int)param_1 + 0x19) = 1;
 }
 else {
  *(undefined1 *)((int)param_1 + 0x19) = 0;
 }
 bVar1 = iVar2 < iVar3 + param_1[1];
 if (bVar1) {
  iVar2 = 1;
  *(undefined1 *)(param_1 + 6) = 1;
 }
 if (bVar1 || iVar3 < iVar2) {
  *(undefined1 *)(param_1 + 6) = 0;
 }
 *(undefined4 *)(*param_1 + param_1[4] * 4) = param_2;
 iVar2 = param_1[4] + 1;
 param_1[2] = param_1[2] + 1;
 if (iVar2 < param_1[1]) {
  param_1[4] = iVar2;
 }
 else {
  iVar2 = iVar2 - param_1[1];
  param_1[4] = iVar2;
 }
 *(undefined4 *)(*param_1 + iVar2 * 4) = 0xdeaddead;
 return;
}

/* @@ 0x118000C4 sub_118000C4 | 328B | ghidra | callers(0):  */
void sub_118000C4(float param_1,float param_2)
{
 int iVar1;
 uint in_A1;
 float fVar2;
 if (param_1 < 0.0) {
  param_1 = -param_1;
 }
 fVar2 = param_2 * 0.3;
 if (fVar2 < 0.0) {
  fVar2 = -fVar2;
 }
 if (DAT_1182da10 == 0) {
  DAT_1182da10 = 0x60;
  DAT_1182da0c = DAT_1182da04 * 0.05 + DAT_1182da0c * 0.95;
  iVar1 = (uint)(byte)DAT_11816078 << 0x1a;
  if (-1 < iVar1) {
   in_A1 = (uint)(DAT_1182d9e4 < DAT_1182da0c);
  }
  if (iVar1 < 0) {
   in_A1 = 0;
  }
  if (in_A1 != 0) {
   DAT_11816078._0_1_ = (byte)DAT_11816078 | 0x20;
  }
  if (iVar1 < 0 && (iVar1 < 0 && DAT_1182da0c < DAT_1182d9ec)) {
   DAT_11816078._0_1_ = (byte)DAT_11816078 & 0xdf;
  }
  if (DAT_1182d9f0 != '\0') {
   DAT_11816078._0_1_ = (byte)DAT_11816078 & 0xdf;
  }
  if (DAT_1182da08 <= DAT_1182d9e8) {
   DAT_11816078._0_1_ = (byte)DAT_11816078 & 0xef;
  }
  else {
   if (DAT_1182d9f1 != '\0') {
    DAT_11816078._0_1_ = (byte)DAT_11816078 & 0xdf;
   }
   DAT_11816078._0_1_ = (byte)DAT_11816078 | 0x10;
  }
  DAT_1182da04 = 0.0;
  DAT_1182da08 = 0.0;
 }
 else {
  if (DAT_1182da04 < param_1) {
   DAT_1182da04 = param_1;
  }
  if (DAT_1182da08 < fVar2) {
   DAT_1182da08 = fVar2;
  }
  DAT_1182da10 = DAT_1182da10 + -1;
 }
 return;
}

/* @@ 0x1180020C sub_1180020C | 76B | ghidra | callers(0):  */
undefined4 sub_1180020C(undefined4 param_1)
{
 int iVar1;
 undefined4 uVar2;
 int iVar3;
 iVar1 = DAT_1182d9fc;
 *(undefined4 *)(DAT_1182d9fc * 4 + 0x11819f38) = param_1;
 uVar2 = *(undefined4 *)(DAT_1182da00 * 4 + 0x11819f38);
 iVar3 = DAT_1182da00;
 DAT_1182d9fc = sub_11815960(iVar1 + 1,0x960);
 DAT_1182da00 = sub_11815960(iVar3 + 1,0x960);
 return uVar2;
}

/* @@ 0x11800258 sub_11800258 | 124B | ghidra | callers(0):  */
float sub_11800258(uint param_1)
{
 float fVar1;
 float fVar2;
 if (param_1 < 2) {
  param_1 = 0;
 }
 fVar2 = (float)param_1 * 0.00390625;
 fVar1 = fVar2 * 0.03 + fVar2 * fVar2 * fVar2 * 1.8;
 if (fVar1 < fVar2) {
  fVar2 = fVar1;
 }
 return fVar2;
}

/* @@ 0x118002D4 sub_118002D4 | 236B | ghidra | callers(0):  */
float sub_118002D4(float param_1)
{
 float fVar1;
 uint uVar2;
 uint uVar3;
 uVar3 = DAT_1181602c & 0xff;
 if (DAT_1182d694 != uVar3) {
  uVar2 = uVar3;
  if (uVar3 < 2) {
   uVar2 = 0;
  }
  DAT_1182d69c = (float)uVar2 * 0.00390625;
  fVar1 = DAT_1182d69c * 0.03 + DAT_1182d69c * DAT_1182d69c * DAT_1182d69c * 1.8;
  if (fVar1 < DAT_1182d69c) {
   DAT_1182d69c = fVar1;
  }
  DAT_1182d694 = uVar3;
 }
 DAT_1182d698 = DAT_1182d69c * 0.01 + DAT_1182d698 * 0.99;
 return param_1 * DAT_1182d698;
}

/* @@ 0x118003C0 sub_118003C0 | 104B | ghidra | callers(10): sub_11800A88, sub_11802094, sub_118023CC, sub_11802590, sub_11802B88 */
uint * sub_118003C0(uint *param_1,uint *param_2)
{
 if ((param_1 != (uint *)0x0) || (param_1 = sub_118158C0(0x28,param_2), param_1 != (uint *)0x0)) {
  *(undefined2 *)param_1 = 0;
  *(undefined2 *)(param_1 + 3) = 0;
  param_1[1] = 0x3f800000;
  param_1[6] = 50000;
  param_1[7] = 0;
  param_1[4] = 0xfffe7960;
  param_1[5] = 0xffffffff;
  *(undefined1 *)((int)param_1 + 2) = 0;
 }
 return param_1;
}

/* @@ 0x11800428 sub_11800428 | 44B | ghidra | callers(0):  */
uint * sub_11800428(uint *param_1,uint *param_2)
{
 if ((param_1 != (uint *)0x0) || (param_1 = sub_118158C0(4,param_2), param_1 != (uint *)0x0)) {
  *param_1 = 0;
 }
 return param_1;
}

/* @@ 0x11800454 sub_11800454 | 32B | ghidra | callers(0):  */
void sub_11800454(float *param_1,uint param_2)
{
 *param_1 = (float)param_2 * 0.003921569;
 return;
}

/* @@ 0x11800474 sub_11800474 | 4B | ghidra | callers(0):  */
undefined4 sub_11800474(undefined4 *param_1)
{
 return *param_1;
}

/* @@ 0x11800478 sub_11800478 | 96B | ghidra | callers(0):  */
void sub_11800478(short *param_1)
{
 short sVar1;
 bool bVar2;
 int iVar3;
 int iVar4;
 if (0 < *param_1) {
  **(undefined4 **)(param_1 + 0x12) = 0;
  sVar1 = *param_1;
  iVar4 = *(int *)(param_1 + 0x12);
  iVar3 = 1;
  do {
   bVar2 = iVar3 < sVar1 * 2;
   if (bVar2) {
    *(undefined4 *)(iVar4 + iVar3 * 4) = 0;
   }
   sVar1 = *param_1;
   iVar4 = *(int *)(param_1 + 0x12);
   iVar3 = iVar3 + 1;
  } while (bVar2);
 }
 return;
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* void filter_clear_state(filter *f)
 f->n = int16 at +0 (sections), f->state = float* at +0x24.
 0x11800498-0x118004D0: C above is right here. 0x118004AE reads B5 while the load of f->state
 (0x118004A8) is in flight, so B4 = old B5 + 1 = 0 + 1: the index starts at 1, as shown above.
 In the loop the pointer and n are read again for every word. Interrupts are off
 from DINT 0x11800494 to RINT 0x118004D0. */
if (f->n > 0) {
  f->state[0] = 0;
  for (i = 1; i < 2 * f->n; i++)
    f->state[i] = 0;
}

/* @@ 0x118004D8 sub_118004D8 | 352B | ghidra | callers(25): sub_11800638, sub_11800AAC, sub_11800AEC, sub_11801494, sub_118016EC */
void sub_118004D8(short *param_1,int *param_2)
{
 bool bVar1;
 bool bVar2;
 int iVar3;
 short sVar4;
 uint *puVar5;
 int iVar6;
 uint *puVar7;
 int iVar8;
 if (param_2 != (int *)0x0) {
  *(undefined1 *)(param_1 + 1) = 0;
  sVar4 = (short)param_2[2];
  puVar7 = (uint *)(int)param_1[6];
  if ((int)puVar7 < (int)sVar4) {
   param_1[6] = sVar4;
   if (*param_1 != 0) {
    sub_11815F40(*(int *)(param_1 + 4));
    sub_11815F40(*(int *)(param_1 + 0x12));
    sVar4 = param_1[6];
   }
   puVar5 = sub_11815F80((int)sVar4 << 4,puVar7);
   *(uint **)(param_1 + 4) = puVar5;
   puVar7 = sub_11815F80((int)param_1[6] << 3,puVar7);
   *(uint **)(param_1 + 0x12) = puVar7;
   bVar2 = true;
   sVar4 = (short)param_2[2];
  }
  else {
   bVar2 = false;
  }
  *param_1 = sVar4;
  *(int *)(param_1 + 2) = param_2[1];
  if (0 < sVar4) {
   iVar3 = 0;
   iVar8 = 0;
   **(undefined4 **)(param_1 + 4) = *(undefined4 *)*param_2;
   while( true ) {
    iVar6 = *param_2;
    iVar8 = iVar8 + 1;
    iVar3 = iVar3 + 1;
    bVar1 = iVar8 < (int)(short)param_2[2] << 2;
    if (bVar1) {
     iVar6 = *(int *)(iVar6 + iVar3 * 4);
    }
    if (!bVar1) break;
    *(int *)(*(int *)(param_1 + 4) + iVar8 * 4) = iVar6;
   }
  }
  if ((bVar2) && (0 < *param_1)) {
   **(undefined4 **)(param_1 + 0x12) = 0;
   sVar4 = *param_1;
   iVar3 = *(int *)(param_1 + 0x12);
   iVar8 = 1;
   do {
    bVar2 = iVar8 < sVar4 * 2;
    if (bVar2) {
     *(undefined4 *)(iVar3 + iVar8 * 4) = 0;
    }
    sVar4 = *param_1;
    iVar3 = *(int *)(param_1 + 0x12);
    iVar8 = iVar8 + 1;
   } while (bVar2);
  }
  param_1[0x10] = 0;
  param_1[0x11] = 0;
 }
 return;
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* 0x11800580-0x118005B8: coefficient copy. C above is right here: the first word is stored before the loop,
 the pointers are reloaded in every pass and the last store sits in the delay slots.
 Object f: f[0] int16 n, +4 gain, +8 coef, +0x20 (cleared), +0x24 state.
 Descriptor d: d[0] source, d[1] gain, +8 int16 n. Simple form: */
if (f->n > 0)
  for (i = 0; i < 4 * d->n; i++)
    f->coef[i] = d->coef[i];
/* 0x118005D8-0x11800622: state clear, only after a new allocation. C above is right here: the ADD at
 0x11800602 reads the old B5 (= 0, the index), not the pointer loaded at 0x118005F8, so the index
 starts at 1; word 0 is cleared before the loop. Simple form: */
if (allocated && f->n > 0)
  for (i = 0; i < 2 * f->n; i++)
    f->state[i] = 0.0f;

/* @@ 0x11800638 sub_11800638 | 24B | ghidra | callers(0):  */
void sub_11800638(short *param_1,int *param_2)
{
 if (param_2 != (int *)0x0) {
  sub_118004D8(param_1,param_2);
 }
 return;
}

/* @@ 0x11800650 sub_11800650 | 112B | ghidra | callers(0):  */
float sub_11800650(float param_1,float *param_2,float *param_3,int param_4)
{
 float *pfVar1;
 float fVar2;
 undefined8 uVar3;
 float *pfVar4;
 DAT_1182d614 = param_1;
 param_3[param_4 + -1] = param_1;
 fVar2 = 0.0;
 pfVar1 = param_2;
 pfVar4 = param_3;
 if (param_4 + -1 != 0) {
  c6000_sploopd(4,0);
  pfVar4 = param_3 + 1;
  uVar3 = *(undefined8 *)param_3;
  pfVar1 = param_2 + 1;
  fVar2 = *param_2;
  *param_3 = (float)((ulonglong)uVar3 >> 0x20);
  c6000_spkernel(2);
  fVar2 = (float)uVar3 * fVar2 + 0.0;
 }
 return *pfVar1 * *pfVar4 + fVar2;
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* 0x11800650-0x118006BC: FIR, one sample. SPLOOPD ii = 4, ILC = n-2, so n-1 passes (skipped for n = 1);
 body 13 cycles. The last tap is done after the loop. LDNDW reads d[i] and d[i+1] together, 6 cycles
 before d[i] is overwritten. Same loop as 0x118008EC in filter_process.
 Registers: A4/B5 = delay line read/write, A3 = coefficients, A5 = sum, A6 = d[i], A7 = d[i+1].
 Arguments: x = A4, c = B4, d = A6, n = B6 (n >= 1).
 Wrong above: only one pass is shown, without the loop. */
dword_1182D614 = x;                 /* copy of the last input */
d[n - 1] = x;                       /* newest sample at the end */
float sum = 0.0f;
for (i = 0; i < n - 1; i++) {
  float old = d[i];
  d[i] = d[i + 1];
  sum += old * c[i];
}
return d[n - 1] * c[n - 1] + sum;   /* d[n-1] stays; the next call shifts it */

/* @@ 0x118006C0 sub_118006C0 | 364B | ghidra | callers(0):  */
/* WARNING: C6000 same-packet hazard at 118007c0: an instruction reads a register before an earlier
 write to it takes effect, in its execute packet or while a late result is in flight, so this C
 may be wrong (issues #71, #152) */
float sub_118006C0(float param_1,undefined8 *param_2,float *param_3,int param_4,undefined8 param_5)
{
 float *pfVar1;
 undefined8 *puVar2;
 undefined8 uVar3;
 float fVar4;
 float fVar5;
 undefined8 uVar6;
 float *pfVar7;
 float fVar8;
 undefined8 uVar9;
 if (0 < param_4) {
  if ((int)param_3 - (int)param_2 < param_4 << 4 && (int)param_2 - (int)param_3 < param_4 << 3) {
   pfVar7 = param_3;
   do {
    pfVar1 = pfVar7;
    param_4 = param_4 + -1;
    fVar5 = (float)((ulonglong)*(undefined8 *)pfVar1 >> 0x20);
    uVar6 = *param_2;
    puVar2 = param_2 + 1;
    if (param_4 == 0) break;
    pfVar7 = pfVar1 + 2;
    param_2 = param_2 + 2;
   } while (-1 < param_4);
   fVar8 = (float)*puVar2 * (float)*(undefined8 *)pfVar1 * (float)uVar6;
   fVar4 = fVar5 * (float)((ulonglong)uVar6 >> 0x20);
   fVar4 = fVar4 + fVar4 + param_1;
   pfVar1[1] = fVar4;
   *param_3 = fVar4;
   param_1 = fVar5 * fVar8 + fVar8 + fVar4;
  }
  else {
   do {
    pfVar7 = param_3;
    puVar2 = param_2;
    param_4 = param_4 + -1;
    uVar9 = *puVar2;
    uVar6 = *(undefined8 *)pfVar7;
    if (param_4 == 0) break;
    param_2 = puVar2 + 2;
    param_3 = pfVar7 + 2;
   } while (-1 < param_4);
   fVar8 = (float)((ulonglong)uVar6 >> 0x20);
   *pfVar7 = pfVar7[1];
   uVar3 = puVar2[1];
   fVar4 = (float)uVar3;
   fVar5 = fVar4 + param_1 + (float)((ulonglong)uVar9 >> 0x20) * fVar8;
   pfVar7[1] = fVar5;
   param_1 = (float)uVar6 * fVar4 + fVar5 + (float)((ulonglong)uVar3 >> 0x20) * fVar8;
  }
 }
 return param_1;
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* float biquad_cascade_step(float x, float *c, float *s, int n)
 0x118006CC-0x118006EC: C above is right here: only chooses the loop version. Memory overlap
 (s - c < 16*n && c - s < 8*n, byte distances) -> loop 1, otherwise -> loop 2. Same results. */
/* 0x118006F0-0x1180078A: loop 1, c and s may overlap. Same code as the IIR loop of
 sub_1180082C (0x11800858): kernel 18 cycles, n passes, last section finished in the epilogue.
 Registers: A3/B6 = state read/write, A4 = coefficients, A5 = x/y.
 Wrong above: state writes and all sections but one are missing. */
for (i = 0; i < n; i++) {
  float s0 = s[0], s1 = s[1];
  float w  = (x + c[0] * s0) + c[1] * s1;
  s[0] = s1;
  s[1] = w;
  x = (w + c[2] * s0) + c[3] * s1;
  s += 2;
  c += 4;
}
return x;
/* 0x1180078C-0x11800822: loop 2, no overlap. Kernel 16 cycles, n passes, last section finished in
 the epilogue (0x118007F0-). Registers: B4 = state, A3 = coefficients, A6 = x/y.
 A0 = 1 only in the first pass: it suppresses the store of w and the update of A6.
 Same equations; s[0] is written before w is known, which is why overlap must be excluded.
 Wrong above: old and new register values mixed, sections missing. */
for (i = 0; i < n; i++) {
  float s0 = s[0], s1 = s[1];
  s[0] = s1;
  float w = (x + c[0] * s0) + c[1] * s1;
  s[1] = w;
  x = (c[2] * s0 + w) + c[3] * s1;
  s += 2;
  c += 4;
}
return x;                           /* n <= 0: x unchanged */

/* @@ 0x1180082C sub_1180082C | 312B | ghidra | callers(23): sub_11800C0C, sub_11801494, sub_118016EC, sub_11802094, sub_118023CC */
float sub_1180082C(short *param_1,float param_2)
{
 undefined8 *puVar1;
 short sVar2;
 float *pfVar3;
 float *pfVar4;
 float *pfVar5;
 undefined8 *puVar6;
 float *pfVar7;
 float fVar8;
 int iVar9;
 float fVar10;
 float fVar11;
 undefined8 uVar12;
 float fVar13;
 if ((char)param_1[1] == '\0') {
  pfVar3 = *(float **)(param_1 + 0x12);
  fVar8 = *(float *)(param_1 + 2) * param_2;
  iVar9 = (int)*param_1;
  pfVar5 = pfVar3;
  puVar6 = *(undefined8 **)(param_1 + 4);
  if (0 < iVar9) {
   do {
    pfVar4 = pfVar5;
    iVar9 = iVar9 + -1;
    fVar11 = (float)((ulonglong)*(undefined8 *)pfVar4 >> 0x20);
    uVar12 = *puVar6;
    puVar1 = puVar6 + 1;
    if (iVar9 == 0) break;
    pfVar5 = pfVar4 + 2;
    puVar6 = puVar6 + 2;
   } while (-1 < iVar9);
   fVar13 = (float)*puVar1 * (float)*(undefined8 *)pfVar4 * (float)uVar12;
   fVar10 = fVar11 * (float)((ulonglong)uVar12 >> 0x20);
   fVar10 = fVar10 + fVar10 + fVar8;
   pfVar4[1] = fVar10;
   *pfVar3 = fVar10;
   fVar8 = fVar11 * fVar13 + fVar13 + fVar10;
  }
 }
 else {
  sVar2 = *param_1;
  pfVar7 = *(float **)(param_1 + 0x12);
  pfVar4 = *(float **)(param_1 + 4);
  DAT_1182d614 = param_2;
  DAT_1182d710 = param_2;
  pfVar7[sVar2 + -1] = param_2;
  fVar8 = 0.0;
  pfVar5 = pfVar4;
  pfVar3 = pfVar7;
  if (sVar2 + -1 != 0) {
   c6000_sploopd(4,0);
   c6000_spmask(2);
   pfVar3 = pfVar7 + 1;
   uVar12 = *(undefined8 *)pfVar7;
   pfVar5 = pfVar4 + 1;
   fVar8 = *pfVar4;
   *pfVar7 = (float)((ulonglong)uVar12 >> 0x20);
   c6000_spkernel(0x11);
   fVar8 = (float)uVar12 * fVar8 + 0.0;
  }
  fVar8 = *pfVar3 * *pfVar5 + fVar8;
 }
 return fVar8;
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* 0x11800858-0x118008E8: IIR cascade, one sample through n biquads (kernel of 18 cycles, a section
 is finished in the next pass; BDEC runs n passes, the last section is finished in the epilogue).
 Object f: f[0] int16 n, +2 int8 is_fir, +4 float gain, +8 float *c, +0x24 float *s.
 Registers: A3 = state (read), B6 = state (write), A4 = coefficients, A5 = x/y, A16 = c3*s1.
 A0 = 1 only in the first pass: it suppresses the stores and the update of A5.
 Wrong above: the state writes and all sections but one are missing, coefficients mixed up.
 Interrupts are off from DINT 0x11800850 to RINT 0x118008CC. */
float x = f->gain * in;             /* A5 */
float *s = f->state;                /* 2 floats per section: s[0] = w[n-2], s[1] = w[n-1] */
float *c = f->coef;                 /* 4 floats per section */
for (i = 0; i < f->n; i++) {        /* n <= 0: returns gain * in */
  float s0 = s[0], s1 = s[1];
  float w  = (x + c[0] * s0) + c[1] * s1;
  s[0] = s1;
  s[1] = w;
  x = (w + c[2] * s0) + c[3] * s1;    /* input of the next section */
  s += 2;
  c += 4;
}
return x;
/* 0x118008EC-0x11800960: FIR branch, SPLOOPD ii = 4, ILC = n-2, so n-1 passes. The last tap is
 done after the loop (it is the only one when n = 1). LDNDW reads s[i] and s[i+1] together, 6 cycles
 before s[i] is overwritten. Registers: A4/B5 = state read/write, A3 = coefficients, A5 = sum.
 Wrong above: only one pass is shown, without the loop. */
dword_1182D710 = in;
dword_1182D614 = in;
s = f->state;
c = f->coef;
s[f->n - 1] = in;                   /* newest sample at the end */
float sum = 0.0f;
for (i = 0; i < f->n - 1; i++) {
  float old = s[i];
  s[i] = s[i + 1];
  sum += old * c[i];
}
return s[f->n - 1] * c[f->n - 1] + sum;   /* s[n-1] stays; it is shifted by the next call */

/* @@ 0x11800964 sub_11800964 | 60B | ghidra | callers(0):  */
void sub_11800964(void)
{
 if (0 < DAT_11819d08) {
  c6000_sploop(1,0);
  *DAT_11819d2c = 0;
  c6000_spkernel(0x20);
 }
 return;
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* 0x1180098E-0x11800998: SPLOOP ii = 1, ILC = n, one doubleword store per pass, n passes.
 Object at 0x11819D08: +0 int16 n (biquads), +0x24 float *state (0x11819D2C).
 Wrong above: only the first store is shown. */
int16_t n     = *(int16_t *)0x11819D08;
float  *state = *(float **)0x11819D2C;
if (n > 0)
  for (i = 0; i < 2 * n; i++)
    state[i] = 0.0f;            /* 8 bytes per biquad */

/* @@ 0x118009A0 sub_118009A0 | 232B | ghidra | callers(0):  */
void sub_118009A0(void)
{
 if (0 < DAT_11819768) {
  c6000_sploop(1,0);
  *DAT_1181978c = 0;
  c6000_spkernel(0x20);
 }
 if (0 < DAT_11819790) {
  c6000_sploop(1,0);
  *DAT_118197b4 = 0;
  c6000_spkernel(0x20);
 }
 if (0 < DAT_118197b8) {
  c6000_sploop(1,0);
  *DAT_118197dc = 0;
  c6000_spkernel(0x20);
 }
 if (0 < DAT_118197e0) {
  c6000_sploop(1,0);
  *DAT_11819804 = 0;
  c6000_spkernel(0x20);
 }
 return;
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* 0x118009A0-0x11800A86: clears the state memory of four IIR filter objects.
 Four equal loops, SPLOOP ii = 1, ILC = n, so n passes of 8 bytes: 0x118009CA-0x118009D4,
 0x11800A04-0x11800A0C, 0x11800A40-0x11800A48, 0x11800A76-0x11800A84.
 Registers: A3 = state pointer, A5:A4 = 0, n = int16 at object + 0. State pointer at object + 0x24.
 Wrong above: only the first doubleword of each state memory is cleared. */
static const uint32_t obj[4] = { 0x11819768, 0x11819790, 0x118197B8, 0x118197E0 };
for (k = 0; k < 4; k++) {
  int    n = *(int16_t *)obj[k];              /* number of biquads */
  float *s = *(float **)(obj[k] + 0x24);      /* 2 floats per biquad */
  for (i = 0; i < n; i++) {                   /* n <= 0: loop is skipped */
    s[2 * i]     = 0.0f;
    s[2 * i + 1] = 0.0f;
  }
}
return;

/* @@ 0x11800A88 sub_11800A88 | 36B | ghidra | callers(2): sub_11809720, sub_1180DAC0 */
void sub_11800A88(uint *param_1,uint *param_2)
{
 if ((param_1 != (uint *)0x0) || (param_1 = sub_118158C0(0x28,param_2), param_1 != (uint *)0x0)) {
  sub_118003C0(param_1,param_2);
 }
 return;
}

/* @@ 0x11800AAC sub_11800AAC | 64B | ghidra | callers(0):  */
void sub_11800AAC(short *param_1,int *param_2)
{
 int iStack_c;
 int iStack_8;
 undefined2 uStack_4;
 if (param_2 != (int *)0x0) {
  iStack_c = *param_2;
  iStack_8 = param_2[1];
  uStack_4 = (undefined2)param_2[2];
  sub_118004D8(param_1,&iStack_c);
 }
 return;
}

/* @@ 0x11800AEC sub_11800AEC | 288B | ghidra | callers(2): sub_11800C0C, sub_1180D994 */
void sub_11800AEC(short *param_1,uint *param_2)
{
 uint uVar1;
 float *pfVar2;
 uint uVar3;
 float *pfVar4;
 uint *puStack_24;
 float fStack_20;
 undefined2 uStack_1c;
 if (DAT_1182d888 != '\0') {
  DAT_11818a60 = sub_11815F80(0x20,param_2);
  DAT_1182d888 = '\0';
 }
 puStack_24 = DAT_11818a60;
 uVar1 = *param_2;
 if (10 < uVar1) {
  uVar1 = 5;
 }
 uVar3 = param_2[1];
 if (10 < uVar3) {
  uVar3 = 5;
 }
 pfVar2 = (float *)(uVar1 * 4 + 0x11822878);
 pfVar4 = (float *)(uVar3 * 4 + 0x118228d8);
 DAT_11818a64 = *pfVar2 * *pfVar4;
 DAT_11818a68 = 2;
 *(undefined8 *)DAT_11818a60 = *(undefined8 *)(&DAT_11821780 + uVar1 * 0x10);
 *(undefined8 *)(puStack_24 + 4) = *(undefined8 *)(&DAT_118218e0 + uVar3 * 0x10);
 *(undefined8 *)(puStack_24 + 2) = *(undefined8 *)(uVar1 * 0x10 + 0x11821788);
 *(undefined8 *)(puStack_24 + 6) = *(undefined8 *)(uVar3 * 0x10 + 0x118218e8);
 fStack_20 = *pfVar4 * *pfVar2;
 uStack_1c = 2;
 sub_118004D8(param_1,(int *)&puStack_24);
 return;
}

/* @@ 0x11800C0C sub_11800C0C | 172B | ghidra | callers(1): sub_11809720 */
void sub_11800C0C(short *param_1,float param_2)
{
 bool bVar1;
 uint uVar2;
 float *pfVar3;
 uint uVar4;
 float fVar5;
 uVar4 = (_LAB_11816024 & 0xffff) >> 0xc;
 uVar2 = (_LAB_11816024 & 0xfff) >> 8;
 if (DAT_11818a9c != uVar4 || uVar2 != DAT_11818aa0) {
  DAT_11818a9c = uVar4;
  DAT_11818aa0 = uVar2;
  sub_11800AEC(param_1,&DAT_11818a9c);
 }
 pfVar3 = (float *)(*(int *)(param_1 + 0x12) + 8);
 fVar5 = *pfVar3;
 bVar1 = 100.0 < fVar5;
 if (bVar1) {
  fVar5 = 0.0;
  *pfVar3 = 0.0;
  pfVar3 = *(float **)(param_1 + 0x12);
 }
 if (bVar1) {
  pfVar3[3] = fVar5;
 }
 sub_1180082C(param_1,param_2);
 return;
}

/* @@ 0x11800CB8 sub_11800CB8 | 272B | ghidra | callers(0):  */
float sub_11800CB8(float param_1)
{
 float fVar1;
 float fVar2;
 fVar2 = ABS(DAT_1182d8a4 * param_1);
 if (DAT_1182d8dc < fVar2) {
  fVar1 = DAT_1182d8dc - (DAT_1182d8dc - fVar2) * 0.2;
  DAT_1182d8dc = fVar1;
 }
 else {
  fVar1 = DAT_1182d8dc - (DAT_1182d8dc - fVar2) * 0.0003;
  DAT_1182d8dc = DAT_1182d8dc - (DAT_1182d8dc - fVar2) * 0.0003;
 }
 fVar1 = fVar1 * DAT_1182d8d8;
 fVar2 = (fVar1 - 0.03394) * DAT_1182d8d8 * 0.015;
 if (0.03394 < fVar1) {
  fVar2 = DAT_1182d8d8 * (fVar1 - 0.03394) * 0.3;
 }
 DAT_1182d8d8 = DAT_1182d8d8 - fVar2;
 if (DAT_1182d8d8 < 0.03394) {
  DAT_1182d8d8 = 0.03394;
 }
 if (1.0 < DAT_1182d8d8) {
  DAT_1182d8d8 = 1.0;
 }
 return DAT_1182d8d8 * DAT_1182d8a4 * param_1 * 2.48662;
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* 0x11800CE0-0x11800D30: C above is right here: the listed read (0x11800D08 / 0x11800D10) is no hazard,
 0x11800D0C is the last delay slot of the branch at 0x11800CFC, so 0x11800D10 is not executed after it.
 The release branch calculates the same new envelope twice, once for memory and once for B4.
 0x11800D50-0x11800D88: C above is right here: the two subtractions have opposite conditions (B0),
 only one is executed and both read the old gain. Clean form of the function: */
float v = in_gain * x;                          /* in_gain = 0x1182D8A4 */
float a = fabsf(v);
if (env < a)                                    /* env = 0x1182D8DC */
  env = env - (env - a) * 0.2f;               /* attack */
else
  env = env - (env - a) * 0.0003f;            /* release */
float level = env * gain;                       /* gain = 0x1182D8D8 */
if (level > 0.03394f)
  gain -= (level - 0.03394f) * gain * 0.3f;
else
  gain -= (level - 0.03394f) * gain * 0.015f; /* gain rises */
if (gain < 0.03394f) gain = 0.03394f;
if (gain > 1.0f)     gain = 1.0f;
return gain * v * 2.48662f;

/* @@ 0x11800DC8 sub_11800DC8 | 294B | ghidra | callers(0):  */
void sub_11800DC8(undefined4 param_1,undefined4 param_2,float *param_3)
{
 int iVar1;
 bool bVar2;
 float *pfVar3;
 ulonglong uVar4;
 float in_B17;
 undefined1 auStack_18 [8];
 undefined8 uStack_10;
 undefined8 uStack_8;
 if (param_3 != (float *)0x0) {
  uStack_8 = DAT_11822d40;
  uStack_10 = DAT_11822d38;
  if (DAT_1182d981 != '\0') {
   DAT_1182d981 = '\0';
   DAT_1182d984 = (undefined1 *)0x0;
  }
  iVar1 = _LAB_11816000 << 0xf;
  uVar4 = CONCAT44(param_3,_LAB_11816010 >> 2) & 0xffffffff0000000c;
  pfVar3 = (float *)((_LAB_11816010 >> 2 & 0xc) + 0x11822e98);
  if (-1 < iVar1) {
   pfVar3 = *(float **)((int)uVar4 + 0x11822e88);
  }
  if (iVar1 < 0) {
   in_B17 = *pfVar3;
  }
  if (iVar1 < 0) {
   c6000_sploopd(5,0);
   c6000_spmask(8);
   bVar2 = in_B17 + -0.9999999 <= (float)DAT_1182d984;
   if (bVar2) {
    DAT_1182d984 = (undefined1 *)((float)DAT_1182d984 - in_B17);
   }
   c6000_spmask(2);
   if (!bVar2) {
    DAT_1182d984 = (undefined1 *)0xbf7ffffe;
   }
   c6000_spmask(0x20);
   c6000_spmask(2);
   c6000_spkernel(0);
   *param_3 = DAT_1182d8ac * 1.4 *
        (float)DAT_1182d984 * *(float *)(auStack_18 + DAT_1182d988 * 4 + 8);
  }
  else {
   c6000_sploopd(6,0);
   DAT_1182d984 = auStack_18 + DAT_1182d988 * 4;
   c6000_spmask(1);
   c6000_spmask(3);
   if (0.0 < (float)DAT_1182d984) {
    DAT_1182d984 = (undefined1 *)0x0;
   }
   c6000_spkernel(0);
   *(float *)(uVar4 >> 0x20) =
     DAT_1182d8ac * 1.4 * (float)DAT_1182d984 * *(float *)(auStack_18 + DAT_1182d988 * 4 + 8);
  }
  DAT_1182d988 = DAT_1182d988 + 1 & 3;
  DAT_11816078._1_1_ = ((float)DAT_1182d984 < 0.0) << 7 | DAT_11816078._1_1_ & 0x7f;
 }
 return;
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* 0x11800DC8-0x11800EE8: void cw_modulator(?, ?, float *out)      4 samples at 48 kHz, A6 = out
 0x11800DC8-0x11800E84: C above is right apart from names. Listed read at 0x11800E7C (LDW *B6): it uses the
 address in B6, because the load of B6 at 0x11800E78 is executed only for key up. */
if (out == NULL)
  return;
const float carrier[4] = { 1.0f, 0.0f, -1.0f, 0.0f };       /* copy of 0x11822D38 */
if (*(int8_t *)0x1182D981) {                /* restart */
  *(int8_t *)0x1182D981 = 0;
  *(float *)0x1182D984 = 0.0f;
}
float env      = *(float *)0x1182D984;      /* 0 = off .. -0.9999999 = full */
uint32_t phase = *(uint32_t *)0x1182D988;
float gain     = 1.4f * *(float *)0x1182D8AC;               /* drive level */
int key        = (*(uint32_t *)0x11816000 >> 16) & 1;
int sel        = (*(uint32_t *)0x11816010 >> 4) & 3;        /* CW rise time 2, 4, 6, 8 ms */
if (key) {
  static const float down_step[4] = { 0.001822916f, 0.0009114582f, 0.0006076389f, 0.0004557291f };
                      /* 0x11822E98: 11.4, 22.9, 34.3, 45.7 ms for the full range */
  float step = down_step[sel];
  /* loop at 0x11800EF4: see 11800EEE.c. Repeated here: */
  for (i = 0; i < 4; i++) {
    env = (env < step - 0.9999999f) ? -0.9999999f : env - step;
    out[i] = (env * carrier[phase]) * gain;
    phase = (phase + 1) & 3;
  }
} else {
  static const float up_step[4] = { 1.0f/96, 1.0f/192, 1.0f/288, 1.0f/384 };
                      /* 0x11822E88: 2, 4, 6, 8 ms for the full range */
  float step = up_step[sel];
  /* 0x11800E88-0x11800EEC: SPLOOPD ii = 6, ILC = 3, so 3 + 1 = 4 passes; body 15 cycles.
   Registers: B4 = env, but for four cycles also the carrier address: the load at 0x11800EA4 uses that address,
   the ADDSP result (env) arrives in B4 later. B6 = step, B9/A3 = phase, B8 = gain, A5 = out.
   0x11800EE2 and 0x11800EEC use the high registers: B20 = A3 (phase), B7 = B16 (env < 0).
   Wrong above: only one of 4 samples is shown and the envelope is replaced by an address. */
  for (i = 0; i < 4; i++) {
    env += step;
    if (env > 0.0f)
      env = 0.0f;
    out[i] = (carrier[phase] * env) * gain;
    phase = (phase + 1) & 3;
  }
}
/* 0x11800F64: common end */
*(float *)0x1182D984 = env;
*(uint32_t *)0x1182D988 = phase;
*(uint8_t *)0x11816079 = (*(uint8_t *)0x11816079 & 0x7F) | ((env < 0.0f) << 7);

/* @@ 0x11800EEE sub_11800EEE | 174B | ghidra | callers(1): sub_11800DC8 */
void sub_11800EEE(float param_1,float param_2,float param_3,undefined4 param_4,float *param_5,
        float param_6)
{
 bool bVar1;
 float *in_A0;
 float in_A7;
 int in_B20;
 undefined1 uStack00000008;
 c6000_sploopd(5,0);
 c6000_spmask(8);
 bVar1 = *param_5 + param_6 <= param_3;
 if (bVar1) {
  param_3 = param_3 - *param_5;
 }
 c6000_spmask(2);
 if (!bVar1) {
  param_3 = param_2;
 }
 c6000_spmask(0x20);
 c6000_spmask(2);
 c6000_spkernel(0);
 *in_A0 = in_A7 * param_3 * *(float *)(&uStack00000008 + in_B20 * 4);
 DAT_1182d984 = param_3;
 DAT_1182d988 = in_B20 + 1U & 3;
 DAT_11816078._1_1_ = (param_3 < param_1) << 7 | DAT_11816078._1_1_ & 0x7f;
 return;
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* 0x11800EEE is not an entry: cw_modulator (sub_11800DC8) jumps to 0x11800EF4. 0x11800EEE-0x11800EF0 load the
 step into B17 (IDA prints B1: high register set) and are never reached; 0x11800E7C does the same load.
 0x11800EF4-0x11800F62: key down. SPLOOPD ii = 5, ILC = 3, so 3 + 1 = 4 passes; body 15 cycles, so three
 passes overlap.
 Registers: B9 = env, B17 = step, B16 = limit, B18 = -0.9999999, B8 = phase, B6 = gain, B5 = out.
 Wrong above: only one of 4 samples is shown and the env / carrier values are mixed up. The envelope is
 negative: 0 = off, -0.9999999 = full. */
const float FULL = -0.9999999f;             /* 0xBF7FFFFE */
float limit = step + FULL;
for (i = 0; i < 4; i++) {
  if (env < limit)
    env = FULL;
  else
    env -= step;
  out[i] = (env * carrier[phase]) * gain;     /* gain = 1.4 * drive, carrier = 1, 0, -1, 0 */
  phase = (phase + 1) & 3;
}
/* 0x11800F64-0x11800F98: common end of both key states. C above is right here with env and phase from
 after the 4th pass: */
*(float *)0x1182D984 = env;
*(uint32_t *)0x1182D988 = phase;
*(uint8_t *)0x11816079 = (*(uint8_t *)0x11816079 & 0x7F) | ((env < 0.0f) << 7);

/* @@ 0x11800F9C sub_11800F9C | 92B | ghidra | callers(0):  */
void sub_11800F9C(float *param_1,float param_2)
{
 param_1[3] = -1.0;
 param_1[2] = 0.0;
 if (1e-06 <= ABS(param_2)) {
  *param_1 = param_2;
  param_1[5] = -0.1;
  param_1[4] = -1.0;
 }
 else {
  param_1[5] = 0.1;
 }
 return;
}

/* @@ 0x11800FF8 sub_11800FF8 | 160B | ghidra | callers(0):  */
uint * sub_11800FF8(uint *param_1,uint *param_2)
{
 if ((param_1 != (uint *)0x0) || (param_1 = sub_118158C0(0x18,param_2), param_1 != (uint *)0x0)) {
  *param_1 = (uint)param_2;
  param_1[1] = 0;
  param_1[2] = 0;
  param_1[3] = 0xbf800000;
  param_1[2] = 0;
  if (1e-06 <= ABS((float)param_2)) {
   *param_1 = (uint)param_2;
   param_1[5] = 0xbdcccccd;
   param_1[4] = 0xbf800000;
   return param_1;
  }
  param_1[5] = 0x3dcccccd;
 }
 return param_1;
}

/* @@ 0x11801098 sub_11801098 | 332B | ghidra | callers(2): sub_118011E4, sub_1180EE70 */
float sub_11801098(float *param_1)
{
 bool bVar1;
 bool bVar2;
 float fVar3;
 float fVar4;
 float fVar5;
 fVar3 = param_1[3];
 param_1[3] = param_1[2] + fVar3;
 fVar5 = 0.0;
 if (param_1[2] + fVar3 <= 0.0) {
  fVar3 = param_1[5];
 }
 else {
  fVar3 = 0.1;
  param_1[5] = 0.1;
 }
 bVar2 = 0.0 <= fVar3;
 if (bVar2) {
  fVar4 = param_1[4];
  bVar1 = true;
 }
 else {
  fVar4 = param_1[4];
  bVar1 = -0.9 < fVar4;
 }
 if (!bVar1) {
  fVar4 = -1.0;
  param_1[4] = -1.0;
  param_1[5] = 0.0;
  fVar3 = 0.0;
 }
 if (bVar2) {
  bVar1 = false;
 }
 if (bVar1) {
  fVar4 = fVar3 + fVar4;
  param_1[4] = fVar4;
 }
 if (0.0 < fVar3) {
  fVar4 = fVar3 + fVar4;
  bVar2 = 0.0 < fVar4;
 }
 else {
  bVar2 = true;
 }
 if (!bVar2) {
  param_1[4] = fVar4;
 }
 if (0.0 >= fVar3) {
  bVar2 = false;
 }
 if (bVar2) {
  param_1[4] = 0.0;
  param_1[5] = 0.0;
  fVar4 = 0.0;
 }
 if (0.0 <= fVar4) {
  param_1[4] = 0.0;
  param_1[5] = 0.0;
  param_1[1] = 0.0;
  *param_1 = 0.0;
 }
 else {
  fVar3 = *param_1 + param_1[1];
  bVar2 = 0.5 <= fVar3;
  fVar5 = fVar3;
  if (bVar2) {
   param_1[1] = fVar3 - 1.0;
   fVar5 = fVar3 - 1.0;
  }
  if (!bVar2 && fVar3 >= -0.5) {
   param_1[1] = fVar5;
  }
  if (!bVar2 && (bVar2 || fVar3 < -0.5)) {
   fVar5 = fVar5 + 1.0;
   param_1[1] = fVar5;
  }
  fVar5 = sub_11815274(fVar5 * 6.2831855);
  fVar5 = fVar5 * param_1[4];
 }
 return fVar5;
}

/* @@ 0x118011E4 sub_118011E4 | 688B | ghidra | callers(0):  */
void sub_118011E4(int param_1,undefined4 param_2,float *param_3)
{
 ulonglong uVar1;
 float *pfVar2;
 ulonglong uVar3;
 float fVar4;
 float *pfStack_3c;
 pfStack_3c = (float *)0x4;
 pfVar2 = param_3;
 fVar4 = DAT_11819ab0;
 while (param_3 != (float *)0x0) {
  DAT_11819ab0 = 0.0;
  if (DAT_1182d9a4 == 0) {
   DAT_1182d9a4 = 1;
   DAT_11819abc = 0xbf800000;
   DAT_11819ac4 = 0x3dcccccd;
   DAT_11819ab4 = DAT_11819ab0;
   DAT_11819ab8 = DAT_11819ab0;
   sub_11815E40((undefined4 *)&DAT_11819ac8);
   fVar4 = DAT_11819ab0;
  }
  DAT_11819ab0 = fVar4;
  if ((_LAB_11816000 & 0x8000) == 0) {
   fVar4 = *(float *)((int)&DAT_11822ce0 + (_LAB_11816028 & 0xc));
  }
  else {
   uVar3 = CONCAT44(0x11822ed8,_LAB_11816028) & 0xffffffff0000000c;
   uVar1 = CONCAT44((int)(uVar3 >> 0x20),_LAB_11816028) & 0xffffffff00000003;
   fVar4 = *(float *)((int)(uVar1 >> 0x20) + (int)uVar1 * 4) +
       *(float *)((int)&DAT_11822ce0 + (int)uVar3);
  }
  if (1e-06 < ABS(fVar4 - 0.0)) {
   DAT_11819abc = 0xbf800000;
   DAT_11819ab8 = 0.0;
   fVar4 = sub_11815DE0(12000.0 - fVar4,48000.0);
   if (1e-06 <= ABS(fVar4)) {
    DAT_11819ac4 = 0xbdcccccd;
    DAT_11819ac0 = 0xbf800000;
    DAT_11819ab0 = fVar4;
   }
   else {
    DAT_11819ac4 = 0x3dcccccd;
   }
  }
  fVar4 = sub_11801098(&DAT_11819ab0);
  *pfVar2 = fVar4;
  *(float *)(param_1 + 0x280) = fVar4 * DAT_1182d8a8 * 0.078058 + *(float *)(param_1 + 0x280);
  *(float *)(param_1 + 0x2b4) = *pfVar2 * 0.01081 + *(float *)(param_1 + 0x2b4);
  fVar4 = *pfVar2 * DAT_1182d8ac * 1.4;
  *pfVar2 = fVar4;
  *(float *)(_DAT_1182d99c * 4 + 0x118199b0) = fVar4;
  _DAT_1182d99c = _DAT_1182d99c + 1 & 0x3f;
  pfStack_3c = (float *)((int)pfStack_3c + -1);
  pfVar2 = pfVar2 + 1;
  fVar4 = DAT_11819ab0;
  param_3 = pfStack_3c;
 }
 DAT_11819ab0 = fVar4;
 return;
}

/* @@ 0x11801494 sub_11801494 | 600B | ghidra | callers(0):  */
void sub_11801494(undefined4 param_1,float *param_2,float *param_3,int param_4)
{
 short *psVar1;
 short *psVar2;
 float *pfVar3;
 float fVar4;
 float fVar5;
 float fVar6;
 short *psVar7;
 int iVar8;
 int iVar9;
 float fVar10;
 float fVar11;
 undefined8 uStack_20;
 undefined8 uStack_18;
 if (param_3 != (float *)0x0 && param_2 != (float *)0x0) {
  uStack_18 = DAT_11822d50;
  uStack_20 = DAT_11822d48;
  if (param_4 != 0 || DAT_1182d980 != '\0') {
   DAT_1182d97c = 30.656935;
   sub_118004D8(&DAT_11819768,(int *)&PTR_DAT_11816244);
   sub_118004D8(&DAT_11819790,(int *)&PTR_DAT_11819740);
   sub_118004D8(&DAT_118197b8,(int *)&PTR_DAT_1181974c);
   sub_118004D8(&DAT_118197e0,(int *)&PTR_DAT_11819758);
   DAT_1182d978 = 0;
   DAT_1182d980 = '\0';
  }
  psVar7 = &DAT_11819790;
  psVar1 = &DAT_118197b8;
  psVar2 = &DAT_118197e0;
  fVar6 = 0.5;
  iVar8 = 4;
  fVar11 = 1.4;
  fVar5 = 2.9078;
  iVar9 = 4;
  fVar10 = 1.4;
  fVar4 = 2.9078;
  if ((int)param_3 - (int)param_2 < 0x10 && (int)param_2 - (int)param_3 < 0x10) {
   do {
    pfVar3 = param_2 + 1;
    fVar4 = sub_1180082C(psVar1,DAT_1182d97c * *param_2);
    fVar4 = sub_1180082C(psVar2,fVar4);
    iVar8 = DAT_1182d978 * 4;
    DAT_1182d978 = DAT_1182d978 + 1 & 3;
    fVar4 = sub_1180082C(psVar7,fVar11 * DAT_1182d8ac *
                  (fVar6 + fVar5 * fVar4) * *(float *)((int)&uStack_20 + iVar8));
    *param_3 = fVar4;
    iVar9 = iVar9 + -1;
    param_2 = pfVar3;
    param_3 = param_3 + 1;
   } while (iVar9 != 0);
  }
  else {
   do {
    pfVar3 = param_2 + 1;
    fVar5 = sub_1180082C(psVar1,DAT_1182d97c * *param_2);
    fVar5 = sub_1180082C(psVar2,fVar5);
    iVar9 = DAT_1182d978 * 4;
    DAT_1182d978 = DAT_1182d978 + 1 & 3;
    fVar5 = sub_1180082C(psVar7,fVar10 * DAT_1182d8ac *
                  (fVar6 + fVar4 * fVar5) * *(float *)((int)&uStack_20 + iVar9));
    *param_3 = fVar5;
    iVar8 = iVar8 + -1;
    param_2 = pfVar3;
    param_3 = param_3 + 1;
   } while (iVar8 != 0);
  }
 }
 return;
}

/* @@ 0x118016EC sub_118016EC | 1064B | ghidra | callers(0):  */
void sub_118016EC(int param_1,undefined8 *param_2,float *param_3)
{
 bool bVar1;
 uint uVar2;
 float fVar3;
 float fVar4;
 float fVar5;
 float *pfVar6;
 float *pfVar7;
 float fVar8;
 short *psVar9;
 int *piVar10;
 int *piVar11;
 float fVar12;
 int *piVar13;
 int iVar14;
 undefined1 uVar15;
 undefined1 uVar16;
 undefined2 uVar17;
 undefined8 local_48;
 undefined8 uStack_40;
 if (DAT_1182d98c == 0) {
  DAT_1182d98c = 1;
  DAT_11819860 = 0;
  DAT_1181986c = 0;
  DAT_11819864 = 0x3f800000;
  DAT_11819878 = 50000;
  DAT_11819870 = 0xfffffffffffe7960;
  DAT_11819862 = 0;
 }
 if (DAT_1182d990 == 0) {
  DAT_1182d990 = 1;
  DAT_11819888 = 0;
  DAT_11819894 = 0;
  DAT_1181988c = 0x3f800000;
  DAT_118198a0 = 50000;
  DAT_11819898 = 0xfffffffffffe7960;
  DAT_1181988a = 0;
 }
 if (param_3 != (float *)0x0 && param_2 != (undefined8 *)0x0) {
  if (DAT_1182d998 != '\0') {
   DAT_1182d998 = '\0';
   sub_118004D8(&DAT_11819860,(int *)&PTR_DAT_11819848);
   sub_118004D8(&DAT_11819888,(int *)&PTR_DAT_11819854);
   c6000_sploopd(1,0);
   DAT_118198b0 = 0;
   DAT_118198b8 = 0;
   c6000_spkernel(0x20);
  }
  uVar2 = (_LAB_11816010 & 0xffffff) >> 0x10;
  if (uVar2 == 0xd) {
   fVar5 = (float)((ulonglong)param_2[1] >> 0x20) * 0.6237;
   local_48 = CONCAT44((float)((ulonglong)*param_2 >> 0x20) * 0.6237,(float)*param_2 * 0.6237);
   uStack_40 = CONCAT26((short)((uint)fVar5 >> 0x10),
             CONCAT24(SUB42(fVar5,0),(float)param_2[1] * 0.6237));
   uVar2 = 0xd;
  }
  else {
   pfVar6 = (float *)((int)param_2 + -4);
   fVar5 = 58.9;
   if (uVar2 != 0xb) {
    fVar5 = 117.8;
   }
   pfVar7 = (float *)&local_48;
   iVar14 = 4;
   do {
    pfVar6 = pfVar6 + 1;
    fVar8 = *pfVar6;
    *(float *)((int)&DAT_118198b0 + (uint)DAT_1182d999 * 4) = ABS(fVar8);
    c6000_sploopd(2,0);
    c6000_spmask(1);
    c6000_spkernel(0x11);
    fVar3 = 0.0043;
    if (0.0043 < (float)DAT_118198b0) {
     fVar3 = (float)DAT_118198b0;
    }
    DAT_1182d999 = DAT_1182d999 + 1 & 0x3f;
    fVar3 = sub_11815DE0(0.0016,fVar3);
    fVar3 = sub_1180082C(&DAT_11819888,fVar3 * fVar5 * fVar8);
    *pfVar7 = fVar3;
    bVar1 = iVar14 != 1;
    pfVar7 = pfVar7 + 1;
    iVar14 = iVar14 + -1;
   } while (bVar1);
   uVar2 = (_LAB_11816010 & 0xffffff) >> 0x10;
  }
  if (uVar2 == 0x10) {
   pfVar6 = (float *)&local_48;
   iVar14 = 4;
   fVar5 = 4.656613e-10;
   fVar12 = 0.055851;
   fVar8 = 4.0;
   fVar3 = 8388607.0;
   psVar9 = &DAT_11819860;
   piVar10 = (int *)(param_1 + 0x1c0);
   piVar11 = (int *)(param_1 + 0x1c4);
   piVar13 = (int *)(param_1 + 0x60);
   do {
    pfVar7 = pfVar6;
    fVar4 = sub_1180082C(psVar9,*(float *)((int)pfVar6 - ((uint)pfVar6 & 3)));
    *piVar10 = (int)(fVar8 * fVar3 * fVar4) * 0x100;
    *piVar11 = *piVar10;
    pfVar6 = pfVar7 + 1;
    *pfVar7 = fVar12 * fVar5 * (float)*piVar13;
    iVar14 = iVar14 + -1;
    piVar10 = piVar10 + 2;
    piVar11 = piVar11 + 2;
    piVar13 = piVar13 + 2;
   } while (iVar14 != 0);
  }
  pfVar6 = (float *)&local_48;
  iVar14 = 4;
  do {
   _DAT_1182d994 = _DAT_1182d994 + *pfVar6 + 0.5;
   uVar15 = SUB41(_DAT_1182d994,0);
   uVar16 = (undefined1)((uint)_DAT_1182d994 >> 8);
   uVar17 = (undefined2)((uint)_DAT_1182d994 >> 0x10);
   if (2.0 <= _DAT_1182d994) {
    _DAT_1182d994 = _DAT_1182d994 - 2.0;
    uVar15 = SUB41(_DAT_1182d994,0);
    uVar16 = (undefined1)((uint)_DAT_1182d994 >> 8);
    uVar17 = (undefined2)((uint)_DAT_1182d994 >> 0x10);
   }
   fVar5 = sub_11815274((float)CONCAT22(uVar17,CONCAT11(uVar16,uVar15)) * 3.1415927);
   *param_3 = fVar5 * DAT_1182d8ac * 1.4 * 0.85;
   bVar1 = iVar14 != 1;
   pfVar6 = pfVar6 + 1;
   iVar14 = iVar14 + -1;
   param_3 = param_3 + 1;
  } while (bVar1);
 }
 return;
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* 0x11801838-0x1180186C: SPLOOPD ii = 1, ILC = 16 - 4 = 12, so 16 passes of 16 bytes
 (B6 = even, A3 = B6 + 8 = odd doublewords). Wrong above: only the first pass is shown. */
float *peak_buf = (float *)0x118198B0;
for (i = 0; i < 64; i++)
  peak_buf[i] = 0.0f;                         /* up to 0x118199AF */
/* 0x118018F8-0x11801980: voice samples, one pass for each of the 4 input samples.
 Inside it 0x11801916-0x11801938 is an SPLOOPD ii = 2, ILC = 64 - 2 = 62, so 64 passes: maximum
 search. Registers: A5 = buffer, A3 = value, A4 = maximum (starts at 0.0043).
 Wrong above: the search shows only the first element. */
float dev = (mode == 0x0B) ? 58.9f : 117.8f;    /* mode = byte 2 of 0x11816010 */
for (k = 0; k < 4; k++) {
  float x = in[k];
  peak_buf[idx] = fabsf(x);                   /* idx = uint8 at 0x1182D999 */
  idx = (idx + 1) & 0x3F;
  float peak = 0.0043f;                       /* 0x3B8CE704, lower limit */
  for (i = 0; i < 64; i++)
    if (peak_buf[i] > peak)
      peak = peak_buf[i];
  float g = float_div(0.0016f, peak);
  tmp[k] = filter_process((void *)0x11819888, x * dev * g);
}
/* The other loops of this function are not software-pipelined. */

/* @@ 0x11801B14 sub_11801B14 | 688B | ghidra | callers(1): sub_11802094 */
void sub_11801B14(void)
{
 int iVar1;
 int iVar2;
 undefined8 *puVar3;
 undefined8 uVar4;
 undefined8 *puVar5;
 ulonglong *puVar6;
 ulonglong uVar7;
 ulonglong *puVar8;
 undefined *puStack_14;
 undefined4 uStack_10;
 undefined2 uStack_c;
 puStack_14 = PTR_DAT_11819e28;
 if (DAT_1182d9d8 == 0) {
  DAT_1182d9d8 = 1;
 }
 uVar7 = CONCAT44(_LAB_11816010,_LAB_11816010) & 0xffffffff00000003;
 iVar1 = (int)uVar7 + (_LAB_11816010 & 0xc);
 uStack_10 = *(undefined4 *)(iVar1 * 4 + 0x11822368);
 DAT_11819e2c = uStack_10;
 if (((uint)(uVar7 >> 0x20) & 0xffffff) >> 0x10 == 0) {
  _DAT_11819d30 = 0xbd10deaabd45cbc6;
  DAT_11819d38 = 0x3d10deaa3d45cbc6;
  iVar2 = iVar1 * 0x80;
  if ((int)(&DAT_1181ccb0 + (iVar2 - (int)PTR_DAT_11819e28)) < 0x80 &&
    (int)(PTR_DAT_11819e28 + iVar1 * -0x80 + -0x1181ccb0) < 0xfc) {
   iVar1 = 7;
   puVar3 = (undefined8 *)PTR_DAT_11819e28;
   puVar5 = (undefined8 *)(&DAT_1181ccb0 + iVar2);
   while( true ) {
    *puVar3 = *puVar5;
    if ((iVar1 == 0) || (iVar1 < 0)) break;
    iVar1 = iVar1 + -1;
    puVar3 = puVar3 + 2;
    puVar5 = puVar5 + 2;
   }
   puVar3[1] = puVar5[1];
  }
  else {
   c6000_sploopd(3,0);
   c6000_spmask(1);
   uVar4 = *(undefined8 *)(&DAT_1181ccb8 + iVar2);
   c6000_spmask(1);
   puVar3 = (undefined8 *)(PTR_DAT_11819e28 + 8);
   *(undefined8 *)PTR_DAT_11819e28 = *(undefined8 *)(&DAT_1181ccb0 + iVar2);
   c6000_spkernel(0);
   *puVar3 = uVar4;
  }
 }
 else {
  _DAT_11819d30 = 0x3d10deaabd45cbc6;
  DAT_11819d38 = 0xbd10deaa3d45cbc6;
  iVar2 = iVar1 * 0x80;
  if ((int)(&DAT_1181ccb0 + (iVar2 - (int)PTR_DAT_11819e28)) < 0x80 &&
    (int)(PTR_DAT_11819e28 + iVar1 * -0x80 + -0x1181ccb0) < 0xfc) {
   iVar1 = 7;
   puVar8 = (ulonglong *)PTR_DAT_11819e28;
   puVar6 = (ulonglong *)(&DAT_1181ccb0 + iVar2);
   while( true ) {
    *puVar8 = *puVar6 ^ 0x8000000000000000;
    if ((iVar1 == 0) || (iVar1 < 0)) break;
    iVar1 = iVar1 + -1;
    puVar8 = puVar8 + 2;
    puVar6 = puVar6 + 2;
   }
   puVar8[1] = puVar6[1] ^ 0x8000000000000000;
  }
  else {
   c6000_sploopd(3,0);
   c6000_spmask(3);
   uVar7 = *(ulonglong *)(&DAT_1181ccb8 + iVar2);
   puVar8 = (ulonglong *)(PTR_DAT_11819e28 + 8);
   *(ulonglong *)PTR_DAT_11819e28 = *(ulonglong *)(&DAT_1181ccb0 + iVar2) ^ 0x8000000000000000;
   c6000_spkernel(0x10);
   *puVar8 = uVar7 ^ 0x8000000000000000;
  }
 }
 uStack_c = uRam11819e30;
 sub_118004D8(&DAT_11819d08,(int *)&puStack_14);
 if (0 < DAT_11819d08) {
  c6000_sploop(1,0);
  *DAT_11819d2c = 0;
  c6000_spkernel(0x20);
 }
 return;
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* Common to the four copy loops: src = 0x1181CCB0 + 128 * (cmd22 & 15), dst = *(float **)0x11819E28,
 32 floats = 8 biquads of c[0..3]; cmd22 = word at 0x11816010. The loop pairs differ only in speed: the
 plain loop is used if (src - dst < 0x80 && dst - src < 0xFC), i.e. if the areas could overlap. */
/* 0x11801BF8-0x11801C10 (overlap case) and 0x11801C20-0x11801C40 (SPLOOPD ii = 3, ILC = 6, so 8 passes
 of 16 bytes): plain copy, byte 2 of cmd22 = 0.
 Wrong above: in the first loop the second 8 bytes of every pass are copied only once, after the loop (they
 sit in the delay slots of BDEC and belong to every pass); in the second loop only one pass is shown. */
if (((cmd22 >> 16) & 0xFF) == 0) {
  phase[0] = -0.04829f;           /* 0x11819D30 */
  phase[1] = -0.0353686f;
  phase[2] =  0.04829f;
  phase[3] =  0.0353686f;
  for (i = 0; i < 32; i++)
    dst[i] = src[i];
}
/* 0x11801CD0-0x11801D00 (overlap case, 8 passes) and 0x11801D0C-0x11801D54 (SPLOOPD ii = 3, ILC = 6, so
 8 passes of 16 bytes): copy with the sign of every odd coefficient inverted. XOR 0x80000000 acts on the
 high word of each 8-byte pair, which is the second float.
 Old value: 0x11801CF4 reads A4 = 0 (from 0x11801CF2), not the word loaded at 0x11801CE8; so the mask is
 0x80000000, and the store at 0x11801D00 writes the loaded A4 unchanged.
 Wrong above: same faults as in the plain copy. */
else {
  phase[0] = -0.04829f;
  phase[1] =  0.0353686f;
  phase[2] =  0.04829f;
  phase[3] = -0.0353686f;
  for (i = 0; i < 32; i += 2) {
    dst[i]     =  src[i];
    dst[i + 1] = -src[i + 1];   /* c[1] and c[3]: the z^-1 terms */
  }
}
/* 0x11801D58-0x11801DB0: load the filter, then clear its state. SPLOOP ii = 1, ILC = n, so n passes of
 8 bytes. Wrong above: only one pass is shown. */
desc.coef  = dst;
desc.gain  = gain;                  /* ((float *)0x11822368)[cmd22 & 15], also stored at 0x11819E2C */
desc.count = *(int16_t *)0x11819E30;
filter_load_iir(f, &desc);          /* f = 0x11819D08 */
if (f->n > 0)
  for (i = 0; i < f->n; i++) {    /* f->state = *(float **)0x11819D2C */
    f->state[2 * i]     = 0.0f;
    f->state[2 * i + 1] = 0.0f;
  }
return;

/* @@ 0x11801DC4 sub_11801DC4 | 40B | ghidra | callers(0):  */
undefined4 sub_11801DC4(void)
{
 uint uVar1;
 uVar1 = (_LAB_11816024 & 0xffffff) >> 0x10;
 if (10 < uVar1) {
  uVar1 = 10;
 }
 return (&DAT_11822848)[uVar1];
}

/* @@ 0x11801DEC sub_11801DEC | 680B | ghidra | callers(1): sub_11802094 */
/* WARNING: Restarted to delay deadcode elimination for space: ram */
void sub_11801DEC(float *param_1,int param_2)
{
 float *pfVar1;
 bool bVar2;
 int iVar3;
 int iVar4;
 uint uVar5;
 float fVar6;
 float fVar7;
 undefined8 uVar8;
 float *pfVar9;
 float *pfVar10;
 float *pfVar11;
 float afStack_50 [2];
 float local_48 [6];
 pfVar9 = (float *)(uint)(param_1 == (float *)0x0);
 if (param_2 != 0 && param_1 != (float *)0x0) {
  if (DAT_1182d9c0 == 0) {
   DAT_1182d9c0 = 1;
   DAT_1182d9c4 = DAT_11822848;
  }
  uVar5 = (_LAB_11816024 & 0xffffff) >> 0x10;
  bVar2 = DAT_1182d9c8 != uVar5;
  if (bVar2) {
   DAT_1182d9c8 = (byte)((_LAB_11816024 & 0xffffff) >> 0x10);
  }
  if (bVar2 && 10 < uVar5) {
   uVar5 = 10;
  }
  if (bVar2) {
   pfVar9 = &DAT_11822848;
  }
  if (bVar2) {
   DAT_1182d9c4 = *(float *)((int)(pfVar9 + uVar5) - ((uint)(pfVar9 + uVar5) & 3));
  }
  fVar7 = DAT_1182d9c4;
  if (DAT_1182d9d4 != '\0') {
   DAT_1182d9d4 = '\0';
   c6000_sploopd(1,0);
   DAT_11819e38 = 0;
   DAT_11819e40 = 0;
   c6000_spkernel(0x20);
  }
  DAT_1182d9cc = *param_1;
  pfVar9 = (float *)((int)&DAT_11819e38 + DAT_1182d9d0 * 4);
  *pfVar9 = DAT_1182d9cc;
  iVar4 = 3;
  c6000_sploopd(2,8);
  c6000_spmask(1);
  c6000_spkernel(0x11);
  pfVar10 = param_1;
  pfVar11 = local_48;
  if (DAT_1182d9cc < DAT_11819e38._4_4_) {
   DAT_1182d9cc = DAT_11819e38._4_4_;
  }
  do {
   *pfVar11 = DAT_1182d9cc;
   if (iVar4 != 0) {
    DAT_1182d9cc = pfVar10[1];
    pfVar9[1] = DAT_1182d9cc;
    pfVar9 = pfVar9 + 1;
    pfVar10 = pfVar10 + 1;
   }
   c6000_spmaskr(0,0x3d,0x3f);
   bVar2 = iVar4 != 0;
   iVar4 = iVar4 + -1;
   pfVar11 = pfVar11 + 1;
  } while (bVar2);
  DAT_1182d9d0 = DAT_1182d9d0 + 4 & 0x3f;
  pfVar9 = afStack_50;
  pfVar10 = param_1 + -2;
  iVar4 = 2;
  pfVar11 = (float *)(param_2 + -8);
  do {
   pfVar1 = pfVar9 + 2;
   uVar8 = *(undefined8 *)pfVar1;
   if ((float)uVar8 < fVar7) {
    *pfVar1 = fVar7;
   }
   fVar6 = sub_11815DE0(0.015,*pfVar1);
   pfVar11[2] = pfVar10[2] * fVar6 * 47.66;
   if ((float)((ulonglong)uVar8 >> 0x20) < fVar7) {
    pfVar9[3] = fVar7;
   }
   fVar6 = sub_11815DE0(0.015,pfVar9[3]);
   pfVar11[3] = fVar6 * pfVar10[3] * 47.66;
   bVar2 = iVar4 != 1;
   pfVar9 = pfVar1;
   pfVar10 = pfVar10 + 2;
   iVar4 = iVar4 + -1;
   pfVar11 = pfVar11 + 2;
  } while (bVar2);
  DAT_1182d8a4 = fVar6;
  fVar7 = sub_11815DE0(local_48[0],fVar7);
  fVar7 = sub_11814F80(fVar7);
  iVar4 = (int)(fVar7 * 200.0);
  iVar3 = iVar4;
  if (iVar4 < 0) {
   iVar3 = 0;
  }
  DAT_11816088._2_1_ = (undefined1)iVar3;
  if (0xff < iVar4) {
   DAT_11816088._2_1_ = 0xff;
  }
 }
 return;
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* void speech_compressor(float *in, float *out)       4 samples at 48 kHz, A4 = in, B4 = out
 0x11801DEC-0x11801E94: C above is right here: floor (A11, 0x1182D9C4) = table 0x11822848[level 0..10],
 0.015 for level 0 down to 0.000532 for level 10. */
float *ring = (float *)0x11819E38;          /* last 64 samples, 1.33 ms */
/* 0x11801ED8-0x11801EE8: SPLOOPD ii = 1, ILC = 12, so 12 + 4 = 16 passes of 2 * 8 bytes
 (B6 = even, A3 = odd doublewords). Wrong above: only the first pass is shown. */
if (*(int8_t *)0x1182D9D4) {
  *(int8_t *)0x1182D9D4 = 0;
  for (i = 0; i < 64; i++)
    ring[i] = 0.0f;
}
/* 0x11801F04-0x11801F80: two nested loops. Inner loop SPLOOPD ii = 2, ILC = 61, so 61 + 2 = 63 passes;
 SPMASKR at 0x11801F64 starts it again with 63 from RILC for the next sample (A1 = 3, 2, 1, 0).
 Registers: B5 = &ring[n], B6 = in, A4 = peak, A5 = scan pointer from 0x11819E3C = &ring[1], B8 = peaks.
 Wrong above: the search is reduced to one compare and is missing for samples 1..3; the order of
 the ring write and the peak is mixed up.
 ring[0] is not searched (63 passes from ring[1]); it counts only while it is the newest sample. The compare
 is signed, so only positive peaks count; the 12 kHz signal is symmetrical. */
uint32_t n = *(uint32_t *)0x1182D9D0;       /* 0, 4, .. 60 */
float peaks[4];
for (k = 0; k < 4; k++) {
  float peak = in[k];
  ring[n + k] = in[k];
  for (i = 1; i < 64; i++)
    if (peak < ring[i])
      peak = ring[i];
  peaks[k] = peak;
}
*(float *)0x1182D9CC = peaks[3];
*(uint32_t *)0x1182D9D0 = (n + 4) & 63;
/* 0x11801FB0-0x11802028: C above is right here (2 passes with 2 samples each). Clean form: */
float g;
for (k = 0; k < 4; k++) {
  if (peaks[k] < floor_level)             /* A11 */
    peaks[k] = floor_level;
  g = 0.015f / peaks[k];
  out[k] = in[k] * g * 47.66f;
}
*(float *)0x1182D8A4 = g;                   /* gain of the last sample */
/* 0x11802028-0x11802078: C above is right here */
int m = (int)(log10f(peaks[0] / floor_level) * 200.0f);
*(uint8_t *)0x1181608A = m < 0 ? 0 : (m > 255 ? 255 : m);

