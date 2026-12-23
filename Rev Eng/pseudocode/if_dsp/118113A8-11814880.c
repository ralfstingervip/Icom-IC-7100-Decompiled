/* @@ 0x118113A8 dsp_main_loop | 604B | ghidra | callers(1): main */
/* WARNING: Restarted to delay deadcode elimination for space: ram */
void dsp_main_loop(void)
{
 bool bVar1;
 bool bVar2;
 bool bVar3;
 undefined *puVar4;
 int iVar5;
 int iVar6;
 int iVar7;
 undefined1 *puVar8;
 uint uVar9;
 do {
  while( true ) {
   uVar9 = (uint)(char)((*(uint *)(pEDMA3CC_REGS + 0x1068) & 7) >> 2);
   if ((uVar9 | (*(uint *)(pEDMA3CC_REGS + 0x1068) & 3) >> 1) == 1) {
    sub_11811204(uVar9);
   }
   iVar6 = DAT_11817ac0;
   iVar5 = DAT_11817abc;
   puVar4 = PTR_DAT_11817ab8;
   bVar1 = DAT_11817ac4 < DAT_11817ac0;
   iVar7 = DAT_11817abc + DAT_11817ac4;
   bVar2 = DAT_11817ac0 < iVar7;
   puVar8 = &DAT_11817ad0;
   if (bVar2) {
    DAT_11817ad0 = 1;
   }
   bVar3 = bVar2 || DAT_11817ac0 <= DAT_11817ac4;
   if (!bVar2 && DAT_11817ac0 > DAT_11817ac4) {
    DAT_11817ad0 = bVar3;
   }
   if (!bVar1) break;
   bVar1 = DAT_11817ac4 < DAT_11817ac0;
   if (!bVar1) {
    puVar8 = &DAT_11817ad1;
   }
   if (bVar1) {
    DAT_11817ad1 = 1;
   }
   else {
    *puVar8 = bVar1 && bVar3;
   }
   bVar1 = iVar6 < iVar7;
   if (bVar1) {
    DAT_11817ad0 = 1;
   }
   if (!bVar1 && iVar6 > DAT_11817ac4) {
    DAT_11817ad0 = bVar1 || iVar6 <= DAT_11817ac4;
   }
   uVar9 = *(uint *)(puVar4 + DAT_11817acc * 4);
   DAT_11817ac4 = DAT_11817ac4 + 1;
   DAT_11817acc = DAT_11817acc + 1;
   if (iVar5 <= DAT_11817acc) {
    DAT_11817acc = DAT_11817acc - iVar5;
   }
   bVar1 = 1 < (uVar9 >> 0x18) - 0x20;
   if (bVar1) {
    if (bVar1 && uVar9 >> 0x18 == 0x25) {
     DAT_1182d724 = uVar9;
    }
    else {
     (**(code **)((int)&PTR_sub_118093A4_11816898 + (uVar9 >> 0x16 & 0xfffffffc)))(uVar9);
    }
   }
   else {
    DAT_1182d71c = uVar9;
   }
  }
  DAT_11817ad1 = bVar1;
  if (DAT_1182d71c != DAT_1182d720) {
   (**(code **)((int)&PTR_sub_118093A4_11816898 + (DAT_1182d71c >> 0x16 & 0xfffffffc)))
        (DAT_1182d71c);
   DAT_1182d720 = DAT_1182d71c;
  }
  if (DAT_1182d724 != DAT_1182d728) {
   (**(code **)((int)&PTR_sub_118093A4_11816898 + (DAT_1182d724 >> 0x16 & 0xfffffffc)))
        (DAT_1182d724);
   DAT_1182d728 = DAT_1182d724;
  }
 } while( true );
}

/* @@ 0x11811604 sub_11811604 | 76B | ghidra | callers(1): dsp_init */
void sub_11811604(void)
{
 DAT_118160a8 = DAT_11821e30;
 DAT_118160ac = DAT_11821e34;
 DAT_1182d50c = 100;
 DAT_1182d510 = 200;
 DAT_1182d524 = 0;
 DAT_1182d520 = 0x3f570a3d;
 return;
}

/* @@ 0x11811650 sub_11811650 | 84B | ghidra | callers(0):  */
int sub_11811650(int param_1)
{
 bool bVar1;
 int iVar2;
 int iVar3;
 int iVar4;
 iVar3 = *(int *)(param_1 + 8);
 iVar4 = *(int *)(param_1 + 0xc);
 if (iVar4 < iVar3) {
  *(undefined1 *)(param_1 + 0x19) = 1;
 }
 else {
  *(undefined1 *)(param_1 + 0x19) = 0;
 }
 bVar1 = iVar3 < *(int *)(param_1 + 4) + iVar4;
 iVar2 = param_1;
 if (bVar1) {
  *(undefined1 *)(param_1 + 0x18) = 1;
  iVar2 = 1;
 }
 if (!bVar1 && iVar4 < iVar3) {
  *(undefined1 *)(param_1 + 0x18) = 0;
  iVar2 = 0;
 }
 if (!bVar1 && (bVar1 || iVar4 >= iVar3)) {
  iVar2 = (int)*(char *)(param_1 + 0x18);
 }
 return iVar2;
}

/* @@ 0x118116A4 sub_118116A4 | 48B | ghidra | callers(0):  */
float sub_118116A4(float *param_1,float param_2)
{
 bool bVar1;
 float fVar2;
 float in_B5;
 fVar2 = *param_1;
 if (param_2 <= fVar2) {
  in_B5 = -fVar2;
  bVar1 = param_2 < in_B5;
 }
 else {
  bVar1 = true;
 }
 if (!bVar1) {
  in_B5 = param_2;
 }
 if (param_2 <= fVar2) {
  fVar2 = in_B5;
 }
 return fVar2;
}

/* @@ 0x118116D4 sub_118116D4 | 100B | ghidra | callers(0):  */
void sub_118116D4(short *param_1,float param_2)
{
 int iVar1;
 float *pfVar2;
 float fVar3;
 int iVar4;
 if (0 < *param_1) {
  pfVar2 = *(float **)(param_1 + 0x12);
  iVar1 = 0;
  iVar4 = 0;
  fVar3 = *pfVar2;
  while( true ) {
   pfVar2[iVar4] = param_2 * fVar3;
   pfVar2 = *(float **)(param_1 + 0x12);
   iVar4 = iVar4 + 1;
   iVar1 = iVar1 + 1;
   if (*param_1 * 2 <= iVar4) break;
   fVar3 = pfVar2[iVar1];
  }
 }
 return;
}

/* @@ 0x11811738 sub_11811738 | 44B | ghidra | callers(0):  */
float sub_11811738(float *param_1,float param_2)
{
 float fVar1;
 if (param_1 == (float *)0x0) {
  fVar1 = 0.0;
 }
 else {
  fVar1 = (float)*(undefined8 *)param_1 +
      ((float)((ulonglong)*(undefined8 *)param_1 >> 0x20) - *param_1) * param_2;
 }
 return fVar1;
}

/* @@ 0x11811764 sub_11811764 | 236B | ghidra | callers(0):  */
uint sub_11811764(int *param_1,int param_2)
{
 bool bVar1;
 bool bVar2;
 int iVar3;
 uint uVar4;
 int iVar5;
 uint uVar6;
 int iVar7;
 if (param_1 == (int *)0x0) {
  uVar4 = 0;
 }
 else {
  uVar6 = param_2 - *param_1;
  if ((int)uVar6 < 0) {
   uVar6 = -uVar6;
   uVar4 = 2;
  }
  else {
   uVar4 = 0;
  }
  iVar5 = param_1[1];
  c6000_sploopd(3,0);
  if ((ushort)(&DAT_11821618)[iVar5] < uVar6) {
   uVar4 = uVar4 | 1;
  }
  c6000_spkernel(1);
  iVar3 = *param_1 +
      ((uint)(ushort)(&DAT_11821618)[iVar5] * ((int)((uVar4 * 2 + 1) * 0x10000) >> 0x10) + 1
      >> 3);
  if (iVar3 < -0x8000) {
   iVar3 = -0x8000;
  }
  iVar7 = 0x8000;
  bVar1 = iVar3 < 0x8000;
  if (!bVar1) {
   iVar3 = 0x7fff;
  }
  *param_1 = iVar3;
  iVar5 = iVar5 + *(char *)(uVar4 + 0x11822ec8);
  bVar2 = iVar5 < 0;
  if (bVar2) {
   iVar5 = 0;
  }
  else {
   iVar7 = 0x58;
  }
  bVar1 = !bVar2 && bVar1;
  if (!bVar2) {
   bVar1 = iVar7 < iVar5;
  }
  if (bVar1) {
   iVar5 = 0x58;
  }
  param_1[1] = iVar5;
 }
 return uVar4;
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* 0x11811764-0x1181184E: uint8_t ima_adpcm_encode(int32_t *st, int32_t sample)
 st[0] = predictor, st[1] = step index 0..88. Dropped block 0x118117F4: the branch "minus delta".
 0x11811798-0x118117B6: SPLOOPD ii = 3, ILC = 1, so 1 + 2 = 3 passes, no overlap.
 Registers: A4 = code, B4 = |difference|, B5 = step (not changed).
 Wrong above: only one pass is shown; subtraction and doubling of the difference are missing. */
if (st == NULL)
  return 0;
int32_t diff = sample - st[0];
uint32_t code = 0;
if (diff < 0) {
  diff = -diff;
  code = 2;                               /* sign, ends in bit 3 */
}
const uint16_t *step_tab = (const uint16_t *)0x11821618;    /* 7, 8, 9 .. 32767, 89 values */
uint32_t step = step_tab[st[1]];
for (i = 0; i < 3; i++) {
  if ((uint32_t)diff > step) {            /* strictly greater; the usual IMA code has >= */
    diff -= step;
    code |= 1;
  }
  code = (code << 1) & 0xFFFF;
  diff <<= 1;                             /* difference is doubled instead of halving the step */
}
code = (code >> 1) & 15;                    /* 0x118117B8 */
/* 0x118117C0-0x11811814: new predictor */
int32_t delta = (int32_t)(step * (2 * (code & 7) + 1) + 1) >> 3;
int32_t p = (code & 8) ? st[0] - delta : st[0] + delta;
if (p < -32768) p = -32768;
if (p >  32767) p =  32767;
st[0] = p;
/* 0x11811818-0x1181184C: step index */
static const int8_t index_tab[16] = { -1,-1,-1,-1, 2,4,6,8, -1,-1,-1,-1, 2,4,6,8 };     /* 0x11822EC8 */
int32_t idx = st[1] + index_tab[code];
if (idx < 0)  idx = 0;
if (idx > 88) idx = 88;
st[1] = idx;
return code;

/* @@ 0x11811850 pinit_ctor_0 | 28B | ghidra | callers(0):  */
void pinit_ctor_0(void)
{
 DAT_11819d0c = 0x3f800000;
 return;
}

/* @@ 0x1181186C pinit_ctor_1 | 40B | ghidra | callers(0):  */
void pinit_ctor_1(void)
{
 DAT_11816f14 = 0x3f800000;
 DAT_1181701c = DAT_1182d6ec;
 return;
}

/* @@ 0x11811894 pinit_ctor_2 | 60B | ghidra | callers(0):  */
void pinit_ctor_2(void)
{
 DAT_1181976c = 0x3f800000;
 DAT_11819794 = 0x3f800000;
 DAT_118197bc = 0x3f800000;
 DAT_118197e4 = 0x3f800000;
 return;
}

/* @@ 0x118118D0 pinit_ctor_3 | 36B | ghidra | callers(0):  */
void pinit_ctor_3(void)
{
 DAT_1181857c = 0x3f800000;
 DAT_118185a4 = 0x3f800000;
 return;
}

/* @@ 0x118118F4 sub_118118F4 | 60B | ghidra | callers(0):  */
uint * sub_118118F4(uint *param_1,uint *param_2)
{
 if ((param_1 != (uint *)0x0) || (param_1 = sub_118158C0(0x24,param_2), param_1 != (uint *)0x0)) {
  *param_1 = 0;
  param_1[1] = 0;
  *(undefined1 *)(param_1 + 3) = 0;
  param_1[4] = 0;
 }
 return param_1;
}

/* @@ 0x11811930 pinit_ctor_4 | 32B | ghidra | callers(0):  */
void pinit_ctor_4(void)
{
 DAT_11816d40 = 0;
 DAT_11816d44 = 0;
 return;
}

/* @@ 0x11811950 pinit_ctor_5 | 144B | ghidra | callers(0):  */
void pinit_ctor_5(void)
{
 DAT_1181625c = 0;
 DAT_11816260 = 0;
 DAT_11816268 = 0xbf800000;
 DAT_11816264 = 0;
 DAT_11816270 = 0x3dcccccd;
 sub_11815E40((undefined4 *)&DAT_1181688c);
 DAT_11816274 = 0;
 DAT_11816278 = 0;
 DAT_1181627c = 0;
 DAT_11816280 = 0;
 return;
}

/* @@ 0x118119E0 pinit_ctor_6 | 44B | ghidra | callers(0):  */
void pinit_ctor_6(void)
{
 DAT_11818b10 = 0x3d02c89b;
 DAT_11818b30 = 0x3ca7ba04;
 return;
}

/* @@ 0x11811A0C sub_11811A0C | 184B | ghidra | callers(0):  */
uint * sub_11811A0C(uint *param_1,uint *param_2,uint param_3)
{
 bool bVar1;
 uint uVar2;
 if ((param_1 != (uint *)0x0) || (param_1 = sub_118158C0(0x1c,param_2), param_1 != (uint *)0x0)) {
  *param_1 = (uint)param_2;
  param_1[1] = param_3;
  param_1[4] = 0;
  param_1[5] = 0;
  param_1[3] = 0;
  param_1[2] = 0;
  *(undefined1 *)(param_1 + 6) = 1;
  *(undefined1 *)((int)param_1 + 0x19) = 0;
  if ((int)param_1[3] < (int)param_1[2]) {
   *(undefined1 *)((int)param_1 + 0x19) = 1;
  }
  else {
   *(undefined1 *)((int)param_1 + 0x19) = 0;
  }
  uVar2 = param_1[2];
  bVar1 = (int)uVar2 < (int)(param_1[3] + param_1[1]);
  if (bVar1) {
   *(undefined1 *)(param_1 + 6) = 1;
  }
  if (bVar1 || (int)param_1[3] < (int)uVar2) {
   *(undefined1 *)(param_1 + 6) = 0;
  }
 }
 return param_1;
}

/* @@ 0x11811AC4 pinit_ctor_7 | 28B | ghidra | callers(0):  */
void pinit_ctor_7(void)
{
 sub_11815E40((undefined4 *)&DAT_11817ad4);
 return;
}

/* @@ 0x11811AE0 pinit_ctor_8 | 44B | ghidra | callers(0):  */
void pinit_ctor_8(void)
{
 DAT_11817ae4 = 0x3f800000;
 DAT_11817b0c = 0x3f800000;
 DAT_11817b34 = 0x3f800000;
 return;
}

/* @@ 0x11811B0C sub_11811B0C | 52B | ghidra | callers(0):  */
uint * sub_11811B0C(uint *param_1,uint *param_2)
{
 if ((param_1 != (uint *)0x0) || (param_1 = sub_118158C0(4,param_2), param_1 != (uint *)0x0)) {
  *param_1 = (uint)param_2;
 }
 return param_1;
}

/* @@ 0x11811B40 sub_11811B40 | 104B | ghidra | callers(1): dsp_init */
uint * sub_11811B40(uint *param_1,uint *param_2)
{
 if ((param_1 != (uint *)0x0) || (param_1 = sub_118158C0(0x30,param_2), param_1 != (uint *)0x0)) {
  *param_1 = 0;
  *(undefined2 *)(param_1 + 1) = 0;
  param_1[10] = 0;
  param_1[2] = 0;
  param_1[3] = 0;
  param_1[4] = 0;
  param_1[5] = 0;
  param_1[6] = 0;
  param_1[7] = 0;
  param_1[8] = 0;
  param_1[9] = 0;
  *(undefined1 *)(param_1 + 0xb) = 0;
  *(undefined1 *)((int)param_1 + 6) = 0;
 }
 return param_1;
}

/* @@ 0x11811BA8 sub_11811BA8 | 132B | ghidra | callers(1): dsp_init */
void sub_11811BA8(void)
{
 float fVar1;
 float *pfVar2;
 uint uVar3;
 uVar3 = 0;
 pfVar2 = (float *)&DAT_11817c40;
 do {
  fVar1 = sub_11815100(10.0,(float)uVar3 * -0.01171875 + -1.0);
  *pfVar2 = fVar1;
  uVar3 = uVar3 + 1;
  pfVar2 = pfVar2 + 1;
 } while (uVar3 < 0x100);
 return;
}

/* @@ 0x11811C2C sub_11811C2C | 820B | ghidra | callers(2): dsp_init, sub_11811BA8 */
void sub_11811C2C(void)
{
 _LAB_11816000 = 0;
 _LAB_11816004 = 0x1000000;
 _LAB_11816008 = 0xffffffff;
 _LAB_1181600c = 0xffffffff;
 _LAB_11816010 = 0x22ffffff;
 _LAB_11816014 = 0x23000000;
 _LAB_11816018 = 0x24000000;
 _LAB_1181601c = 0x25000000;
 _LAB_11816020 = 0x27000000;
 _LAB_11816024 = 0x40005555;
 _LAB_11816028 = 0x41000000;
 DAT_1181602c = 0x42000000;
 DAT_11816030 = 0x43000000;
 DAT_11816034 = 0x48000000;
 DAT_11816038 = 0x49000000;
 DAT_1181603c = 0x4a000000;
 DAT_11816040 = 0x4b000000;
 DAT_11816044 = 0x4c000000;
 DAT_11816048 = 0x4d000000;
 DAT_1181604c = 0x4e000000;
 DAT_11816050 = 0x4f000000;
 DAT_11816054 = 0x61000000;
 DAT_11816058 = 0x62000000;
 DAT_1181605c = 0x6b000000;
 DAT_11816060 = 0x80000000;
 DAT_11816064 = 0x81000000;
 DAT_11816068 = 0xe0000000;
 DAT_11816c98 = 0;
 DAT_11816c9c = 0x1000000;
 DAT_11816ca0 = 0xffffffff;
 DAT_11816ca4 = 0xffffffff;
 DAT_11816ca8 = 0x22ffffff;
 DAT_11816cac = 0x23000000;
 DAT_11816cb0 = 0x24000000;
 DAT_11816cb4 = 0x25000000;
 DAT_11816cb8 = 0x27000000;
 DAT_11816cbc = 0x40005555;
 DAT_11816cc0 = 0x41000000;
 DAT_11816cc4 = 0x42000000;
 DAT_11816cc8 = 0x43000000;
 DAT_11816ccc = 0x48000000;
 DAT_11816cd0 = 0x49000000;
 DAT_11816cd4 = 0x4a000000;
 DAT_11816cd8 = 0x4b000000;
 DAT_11816cdc = 0x4c000000;
 DAT_11816ce0 = 0x4d000000;
 DAT_11816ce4 = 0x4e000000;
 DAT_11816ce8 = 0x4f000000;
 DAT_11816cec = 0x61000000;
 DAT_11816cf0 = 0x62000000;
 DAT_11816cf4 = 0x6b000000;
 DAT_11816cf8 = 0x80000000;
 DAT_11816cfc = 0x81000000;
 DAT_11816d00 = 0xe0000000;
 DAT_11816078 = 0;
 _DAT_11816080 = 0x10000000;
 _DAT_11816088 = 0x20000000;
 DAT_11816090 = 0x70000000;
 _DAT_11816098 = 0x80000000;
 DAT_118160a0 = 0xf0000000;
 DAT_11816d10 = 0;
 uRam11816d18 = 0x10000000;
 uRam11816d20 = 0x20000000;
 DAT_11816d28 = 0x70000000;
 uRam11816d30 = 0x80000000;
 DAT_11816d38 = 0xf0000000;
 sub_11806628();
 return;
}

/* @@ 0x11811F60 dsp_init | 192B | ghidra | callers(1): main */
void dsp_init(void)
{
 uint *puVar1;
 sub_11815720(&DAT_11817348,0,800);
 DAT_118175c8 = 0;
 sub_118143EC();
 sub_11812328();
 sub_118120D0();
 sub_11812020();
 puVar1 = (uint *)(*(uint *)(pGPIO_REGS + 0x8c) & 0xfffeffff | 0x10000);
 *(uint **)(pGPIO_REGS + 0x8c) = puVar1;
 sub_11812060();
 sub_118120AC();
 sub_11813AEC();
 sub_118141F0();
 sub_11812F24();
 sub_11812658();
 DAT_1182da48 = &LAB_11816000;
 sub_11811C2C();
 sub_11811604();
 sub_11811BA8();
 DAT_1182da9c = sub_11811B40((uint *)0x0,puVar1);
 DAT_1182dab0 = 1;
 *(uint *)(pGPIO_REGS + 0x8c) =
   *(uint *)(pGPIO_REGS + 0x8c + -((uint)(pGPIO_REGS + 0x8c) & 3)) & 0xffbfffff | 0x400000;
 return;
}

/* @@ 0x11812020 sub_11812020 | 64B | ghidra | callers(1): dsp_init */
void sub_11812020(void)
{
 *(uint *)(pGPIO_REGS + 0x88) = *(uint *)(pGPIO_REGS + 0x88) & 0xff9e00ff;
 *(uint *)(pGPIO_REGS + 0x88) = *(uint *)(pGPIO_REGS + 0x88) | 0x1000000;
 return;
}

/* @@ 0x11812060 sub_11812060 | 76B | ghidra | callers(1): dsp_init */
void sub_11812060(void)
{
 *(undefined4 *)(pDSP_INTC_REGS + 0x104) = 0x3d060504;
 return;
}

/* @@ 0x118120AC sub_118120AC | 36B | ghidra | callers(1): dsp_init */
void sub_118120AC(void)
{
 return;
}

/* @@ 0x118120D0 sub_118120D0 | 120B | ghidra | callers(1): dsp_init */
void sub_118120D0(void)
{
 sub_11812148(0,0);
 sub_11812148(0,1);
 sub_11812148(0,4);
 sub_11812148(0,0xb);
 sub_11812148(0,0xc);
 sub_11812238(0,3);
 sub_11812238(0,7);
 sub_11812238(0,8);
 sub_11812238(0,0xb);
 sub_11812238(0,0x1a);
 return;
}

/* @@ 0x11812148 sub_11812148 | 240B | ghidra | callers(1): sub_118120D0 */
void sub_11812148(uint param_1,int param_2)
{
 uint uVar1;
 uint uVar2;
 *(uint *)(pPSC0_REGS + param_2 * 4 + 0xa00) =
   *(uint *)(pPSC0_REGS + param_2 * 4 + 0xa00) & 0xffffffe0 | 3;
 uVar2 = 1 << (param_1 & 0x3f);
 *(uint *)(pPSC0_REGS + 0x120) = uVar2;
 uVar1 = *(uint *)(pPSC0_REGS + 0x128);
 while ((uVar1 & uVar2) != 0) {
  uVar1 = *(uint *)(pPSC0_REGS + 0x128);
 }
 uVar1 = *(uint *)(pPSC0_REGS + param_2 * 4 + 0x800);
 while ((uVar1 & 0x1f) != 3) {
  uVar1 = *(uint *)(pPSC0_REGS + param_2 * 4 + 0x800);
 }
 return;
}

/* @@ 0x11812238 sub_11812238 | 240B | ghidra | callers(1): sub_118120D0 */
void sub_11812238(uint param_1,int param_2)
{
 uint uVar1;
 uint uVar2;
 *(uint *)(pPSC1_REGS + param_2 * 4 + 0xa00) =
   *(uint *)(pPSC1_REGS + param_2 * 4 + 0xa00) & 0xffffffe0 | 3;
 uVar2 = 1 << (param_1 & 0x3f);
 *(uint *)(pPSC1_REGS + 0x120) = uVar2;
 uVar1 = *(uint *)(pPSC1_REGS + 0x128);
 while ((uVar1 & uVar2) != 0) {
  uVar1 = *(uint *)(pPSC1_REGS + 0x128);
 }
 uVar1 = *(uint *)(pPSC1_REGS + param_2 * 4 + 0x800);
 while ((uVar1 & 0x1f) != 3) {
  uVar1 = *(uint *)(pPSC1_REGS + param_2 * 4 + 0x800);
 }
 return;
}

/* @@ 0x11812328 sub_11812328 | 816B | ghidra | callers(1): dsp_init */
void sub_11812328(void)
{
 uint uVar1;
 int iVar2;
 *(uint *)(pPLLC0_REGS + 0x100) = *(uint *)(pPLLC0_REGS + 0x100) & 0xfffffffe;
 iVar2 = 0;
 do {
  iVar2 = iVar2 + 1;
 } while (iVar2 < 4);
 *(uint *)(pPLLC0_REGS + 0x100) = *(uint *)(pPLLC0_REGS + 0x100) & 0xfffffeff;
 *(undefined4 *)(pPLLC0_REGS + 0x100) = *(undefined4 *)(pPLLC0_REGS + 0x100);
 *(uint *)(pPLLC0_REGS + 0x100) = *(uint *)(pPLLC0_REGS + 0x100) & 0xffffffdf;
 *(uint *)(pPLLC0_REGS + 0x100) = *(uint *)(pPLLC0_REGS + 0x100) & 0xfffffdff;
 *(uint *)(pPLLC0_REGS + 0x100) = *(uint *)(pPLLC0_REGS + 0x100) & 0xfffffff7;
 *(uint *)(pPLLC0_REGS + 0x100) = *(uint *)(pPLLC0_REGS + 0x100) | 0x10;
 *(uint *)(pPLLC0_REGS + 0x100) = *(uint *)(pPLLC0_REGS + 0x100) & 0xfffffffd;
 *(uint *)(pPLLC0_REGS + 0x100) = *(uint *)(pPLLC0_REGS + 0x100) & 0xffffffef;
 *(undefined4 *)(pPLLC0_REGS + 0x110) = 0x1d;
 *(undefined4 *)(pPLLC0_REGS + 0x128) = 0x8000;
 uVar1 = *(uint *)(pPLLC0_REGS + 0x13c);
 while ((uVar1 & 1) != 0) {
  uVar1 = *(uint *)(pPLLC0_REGS + 0x13c);
 }
 *(undefined4 *)(pPLLC0_REGS + 0x11c) = 0x8001;
 *(undefined4 *)(pPLLC0_REGS + 0x120) = 0x8002;
 *(undefined4 *)(pPLLC0_REGS + 0x160) = 0x8003;
 *(undefined4 *)(pPLLC0_REGS + 0x164) = 0x8005;
 *(undefined4 *)(pPLLC0_REGS + 0x16c) = 0x8007;
 *(uint *)(pPLLC0_REGS + 0x138) = *(uint *)(pPLLC0_REGS + 0x138) | 1;
 uVar1 = *(uint *)(pPLLC0_REGS + 0x13c);
 while ((uVar1 & 1) != 0) {
  uVar1 = *(uint *)(pPLLC0_REGS + 0x13c);
 }
 *(uint *)(pPLLC0_REGS + 0x100) = *(uint *)(pPLLC0_REGS + 0x100) | 8;
 iVar2 = 0;
 do {
  iVar2 = iVar2 + 1;
 } while (iVar2 < 0x960);
 *(uint *)(pPLLC0_REGS + 0x100) = *(uint *)(pPLLC0_REGS + 0x100) | 1;
 *(undefined4 *)(pPLLC0_REGS + 0x1f0) = 0;
 *(undefined4 *)(pSYSCFG0_REGS + 0x38) = 0x83e70b13;
 *(undefined4 *)(pSYSCFG0_REGS + 0x3c) = 0x95a4f1e0;
 *(uint *)(pSYSCFG0_REGS + 0x188) = *(uint *)(pSYSCFG0_REGS + 0x188) | 4;
 *(uint *)(pSYSCFG0_REGS + 0x188) = *(uint *)(pSYSCFG0_REGS + 0x188) | 1;
 return;
}

/* @@ 0x11812658 sub_11812658 | 2252B | ghidra | callers(1): dsp_init */
void sub_11812658(void)
{
 int iVar1;
 uint uVar2;
 *(undefined4 *)(pMCASP0_REGS + 0x44) = 0;
 *(undefined4 *)(pMCASP0_REGS + 0x60) = 0;
 *(undefined4 *)(pMCASP0_REGS + 0xa0) = 0;
 *(undefined4 *)(pMCASP0_REGS + 4) = 1;
 *(undefined4 *)(pMCASP0_REGS + 100) = 0xffffffff;
 *(undefined4 *)(pMCASP0_REGS + 0x68) = 0x180f0;
 *(undefined4 *)(pMCASP0_REGS + 0x6c) = 0x113;
 *(undefined4 *)(pMCASP0_REGS + 0x70) = 0xa1;
 *(undefined4 *)(pMCASP0_REGS + 0x74) = 0x8000;
 *(undefined4 *)(pMCASP0_REGS + 0x78) = 3;
 *(undefined4 *)(pMCASP0_REGS + 0x7c) = 0;
 *(undefined4 *)(pMCASP0_REGS + 0x88) = 0xff0008;
 *(undefined4 *)(pMCASP0_REGS + 0xa4) = 0xffffffff;
 *(undefined4 *)(pMCASP0_REGS + 0xa8) = 0x180f0;
 *(undefined4 *)(pMCASP0_REGS + 0xac) = 0x113;
 *(undefined4 *)(pMCASP0_REGS + 0xb0) = 0xa1;
 *(undefined4 *)(pMCASP0_REGS + 0xb4) = 0x8000;
 *(undefined4 *)(pMCASP0_REGS + 0xb8) = 3;
 *(undefined4 *)(pMCASP0_REGS + 0xbc) = 0;
 *(undefined4 *)(pMCASP0_REGS + 200) = 0xff0008;
 *(undefined4 *)(pMCASP0_REGS + 0x180) = 0xd;
 *(undefined4 *)(pMCASP0_REGS + 0x188) = 0xd;
 *(undefined4 *)(pMCASP0_REGS + 0x18c) = 0xe;
 *(undefined4 *)(pMCASP0_REGS + 400) = 0xd;
 *(undefined4 *)(pMCASP0_REGS + 0x194) = 0xe;
 *(undefined4 *)(pMCASP0_REGS + 0x10) = 0xfc0;
 *(undefined4 *)(pMCASP0_REGS + 0x14) = 0xfc000015;
 *(undefined4 *)(pMCASP0_REGS + 0x50) = 0;
 *(undefined4 *)(pMCASP0_REGS + 0x4c) = 0;
 *(undefined4 *)(pMCASP0_REGS + 0x48) = 0;
 *(uint *)(pMCASP0_REGS + 0xa0) = *(uint *)(pMCASP0_REGS + 0xa0) | 0x200;
 iVar1 = *(int *)(pMCASP0_REGS + 0xa0);
 while (-1 < iVar1 << 0x16) {
  iVar1 = *(int *)(pMCASP0_REGS + 0xa0);
 }
 *(uint *)(pMCASP0_REGS + 0x60) = *(uint *)(pMCASP0_REGS + 0x60) | 2;
 uVar2 = *(uint *)(pMCASP0_REGS + 0x60);
 while ((uVar2 & 2) == 0) {
  uVar2 = *(uint *)(pMCASP0_REGS + 0x60);
 }
 *(uint *)(pMCASP0_REGS + 0xa0) = *(uint *)(pMCASP0_REGS + 0xa0) | 0x100;
 iVar1 = *(int *)(pMCASP0_REGS + 0xa0);
 while (-1 < iVar1 << 0x17) {
  iVar1 = *(int *)(pMCASP0_REGS + 0xa0);
 }
 *(uint *)(pMCASP0_REGS + 0x60) = *(uint *)(pMCASP0_REGS + 0x60) | 1;
 uVar2 = *(uint *)(pMCASP0_REGS + 0x60);
 while ((uVar2 & 1) == 0) {
  uVar2 = *(uint *)(pMCASP0_REGS + 0x60);
 }
 *(undefined4 *)(pMCASP0_REGS + 0xc0) = 0xffff;
 *(undefined4 *)(pMCASP0_REGS + 0x80) = 0xffff;
 *(uint *)(pMCASP0_REGS + 0xa0) = *(uint *)(pMCASP0_REGS + 0xa0) | 0x400;
 iVar1 = *(int *)(pMCASP0_REGS + 0xa0);
 while (-1 < iVar1 << 0x15) {
  iVar1 = *(int *)(pMCASP0_REGS + 0xa0);
 }
 *(uint *)(pMCASP0_REGS + 0x60) = *(uint *)(pMCASP0_REGS + 0x60) | 4;
 uVar2 = *(uint *)(pMCASP0_REGS + 0x60);
 while ((uVar2 & 4) == 0) {
  uVar2 = *(uint *)(pMCASP0_REGS + 0x60);
 }
 *(undefined4 *)(pMCASP0_REGS + 0x208) = 0;
 *(undefined4 *)(pMCASP0_REGS + 0x28c) = 0;
 *(uint *)(pMCASP0_REGS + 0xa0) = *(uint *)(pMCASP0_REGS + 0xa0) | 0x800;
 iVar1 = *(int *)(pMCASP0_REGS + 0xa0);
 while (-1 < iVar1 << 0x14) {
  iVar1 = *(int *)(pMCASP0_REGS + 0xa0);
 }
 *(uint *)(pMCASP0_REGS + 0x60) = *(uint *)(pMCASP0_REGS + 0x60) | 8;
 uVar2 = *(uint *)(pMCASP0_REGS + 0x60);
 while ((uVar2 & 8) == 0) {
  uVar2 = *(uint *)(pMCASP0_REGS + 0x60);
 }
 *(uint *)(pMCASP0_REGS + 0xa0) = *(uint *)(pMCASP0_REGS + 0xa0) | 0x1000;
 iVar1 = *(int *)(pMCASP0_REGS + 0xa0);
 while (-1 < iVar1 << 0x13) {
  iVar1 = *(int *)(pMCASP0_REGS + 0xa0);
 }
 *(uint *)(pMCASP0_REGS + 0x60) = *(uint *)(pMCASP0_REGS + 0x60) | 0x10;
 iVar1 = *(int *)(pMCASP0_REGS + 0x60);
 while (-1 < iVar1 << 0x1b) {
  iVar1 = *(int *)(pMCASP0_REGS + 0x60);
 }
 *(undefined4 *)(pMCASP1_REGS + 0x44) = 0;
 *(undefined4 *)(pMCASP1_REGS + 0x60) = 0;
 *(undefined4 *)(pMCASP1_REGS + 0xa0) = 0;
 *(undefined4 *)(pMCASP1_REGS + 4) = 1;
 *(undefined4 *)(pMCASP1_REGS + 100) = 0xffffffff;
 *(undefined4 *)(pMCASP1_REGS + 0x68) = 0x180f8;
 *(undefined4 *)(pMCASP1_REGS + 0x6c) = 0;
 *(undefined4 *)(pMCASP1_REGS + 0x70) = 0x80;
 *(undefined4 *)(pMCASP1_REGS + 0x74) = 0;
 *(undefined4 *)(pMCASP1_REGS + 0x78) = 1;
 *(undefined4 *)(pMCASP1_REGS + 0x7c) = 0x20;
 *(undefined4 *)(pMCASP1_REGS + 0x88) = 0;
 *(undefined4 *)(pMCASP1_REGS + 0xa4) = 0xffffffff;
 *(undefined4 *)(pMCASP1_REGS + 0xa8) = 0x180f0;
 *(undefined4 *)(pMCASP1_REGS + 0xac) = 0;
 *(undefined4 *)(pMCASP1_REGS + 0xb0) = 0xc0;
 *(undefined4 *)(pMCASP1_REGS + 0xb4) = 0;
 *(undefined4 *)(pMCASP1_REGS + 0xb8) = 1;
 *(undefined4 *)(pMCASP1_REGS + 0xbc) = 0x20;
 *(undefined4 *)(pMCASP1_REGS + 200) = 0;
 *(undefined4 *)(pMCASP1_REGS + 0x48) = 0;
 *(undefined4 *)(pMCASP1_REGS + 0x10) = 0x1f9;
 *(undefined4 *)(pMCASP1_REGS + 0x14) = 2;
 *(undefined4 *)(pMCASP1_REGS + 0x188) = 2;
 *(undefined4 *)(pMCASP1_REGS + 0x184) = 1;
 *(uint *)(pMCASP1_REGS + 0xa0) = *(uint *)(pMCASP1_REGS + 0xa0) | 0x200;
 iVar1 = *(int *)(pMCASP1_REGS + 0xa0);
 while (-1 < iVar1 << 0x16) {
  iVar1 = *(int *)(pMCASP1_REGS + 0xa0);
 }
 *(uint *)(pMCASP1_REGS + 0x60) = *(uint *)(pMCASP1_REGS + 0x60) | 2;
 uVar2 = *(uint *)(pMCASP1_REGS + 0x60);
 while ((uVar2 & 2) == 0) {
  uVar2 = *(uint *)(pMCASP1_REGS + 0x60);
 }
 *(uint *)(pMCASP1_REGS + 0xa0) = *(uint *)(pMCASP1_REGS + 0xa0) | 0x100;
 iVar1 = *(int *)(pMCASP1_REGS + 0xa0);
 while (-1 < iVar1 << 0x17) {
  iVar1 = *(int *)(pMCASP1_REGS + 0xa0);
 }
 *(uint *)(pMCASP1_REGS + 0x60) = *(uint *)(pMCASP1_REGS + 0x60) | 1;
 uVar2 = *(uint *)(pMCASP1_REGS + 0x60);
 while ((uVar2 & 1) == 0) {
  uVar2 = *(uint *)(pMCASP1_REGS + 0x60);
 }
 *(undefined4 *)(pMCASP1_REGS + 0x80) = 0xffff;
 *(undefined4 *)(pMCASP1_REGS + 0xc0) = 0xffff;
 *(uint *)(pMCASP1_REGS + 0xa0) = *(uint *)(pMCASP1_REGS + 0xa0) | 0x400;
 iVar1 = *(int *)(pMCASP1_REGS + 0xa0);
 while (-1 < iVar1 << 0x15) {
  iVar1 = *(int *)(pMCASP1_REGS + 0xa0);
 }
 *(uint *)(pMCASP1_REGS + 0x60) = *(uint *)(pMCASP1_REGS + 0x60) | 4;
 uVar2 = *(uint *)(pMCASP1_REGS + 0x60);
 while ((uVar2 & 4) == 0) {
  uVar2 = *(uint *)(pMCASP1_REGS + 0x60);
 }
 *(undefined4 *)(pMCASP1_REGS + 0x204) = 0;
 *(undefined4 *)(pMCASP1_REGS + 0x288) = 0;
 *(uint *)(pMCASP1_REGS + 0xa0) = *(uint *)(pMCASP1_REGS + 0xa0) | 0x800;
 iVar1 = *(int *)(pMCASP1_REGS + 0xa0);
 while (-1 < iVar1 << 0x14) {
  iVar1 = *(int *)(pMCASP1_REGS + 0xa0);
 }
 *(uint *)(pMCASP1_REGS + 0x60) = *(uint *)(pMCASP1_REGS + 0x60) | 8;
 uVar2 = *(uint *)(pMCASP1_REGS + 0x60);
 while ((uVar2 & 8) == 0) {
  uVar2 = *(uint *)(pMCASP1_REGS + 0x60);
 }
 *(uint *)(pMCASP1_REGS + 0xa0) = *(uint *)(pMCASP1_REGS + 0xa0) | 0x1000;
 iVar1 = *(int *)(pMCASP1_REGS + 0xa0);
 while (-1 < iVar1 << 0x13) {
  iVar1 = *(int *)(pMCASP1_REGS + 0xa0);
 }
 *(uint *)(pMCASP1_REGS + 0x60) = *(uint *)(pMCASP1_REGS + 0x60) | 0x10;
 iVar1 = *(int *)(pMCASP1_REGS + 0x60);
 while (-1 < iVar1 << 0x1b) {
  iVar1 = *(int *)(pMCASP1_REGS + 0x60);
 }
 return;
}

/* @@ 0x11812F24 sub_11812F24 | 528B | ghidra | callers(1): dsp_init */
void sub_11812F24(void)
{
 uint *puVar1;
 int iStack_c;
 *(undefined4 *)(pEDMA3CC_REGS + 0x1008) = 0xffffffff;
 *(undefined4 *)(pEDMA3CC_REGS + 0x1040) = 0xffffffff;
 *(undefined4 *)(pEDMA3CC_REGS + 0x1058) = 0xffffffff;
 *(undefined4 *)(pEDMA3CC_REGS + 0x1070) = 0xffffffff;
 puVar1 = sub_11815720((uint *)&DAT_1181c4f0,0,0x100);
 if ((((puVar1 != (uint *)0x0) &&
   (puVar1 = sub_11815720(&DAT_1181c5f0,0,0x180), puVar1 != (uint *)0x0)) &&
   (puVar1 = sub_11815720((uint *)&DAT_1181c770,0,0x140), puVar1 != (uint *)0x0)) &&
  (puVar1 = sub_11815720((uint *)&DAT_1181c8b0,0,0x140), puVar1 != (uint *)0x0)) {
  iStack_c = 0;
  do {
   (&DAT_118173c8)[iStack_c] = 0;
   iStack_c = iStack_c + 1;
  } while (iStack_c < 0x50);
  sub_118132B4((int)pMCASP0_DATA_RX,0x1181c4f0,0x1181c570,0x1181c530,0x1181c5b0,8);
  sub_11813134(0x1181c5f0,0x1181c6b0,0x1181c650,0x1181c710,(int)pMCASP0_DATA_TX,0xc);
  sub_11813448(&DAT_1182daa4,pMCASP1_DATA_TX,4,0x24,3,6);
  sub_118134B0(pI2C0_ICDRR,&DAT_1181c770,1,0x27,0x18,7,0x140);
  sub_1181352C(&DAT_1181c8b0,pI2C1_ICDXR,1,0x26,0x1b,8,0x140);
  sub_11813974(0,0);
  sub_11813974(1,0);
  sub_11813974(0x18,0);
  sub_11813974(0x1b,0);
  sub_11813974(3,0);
  sub_11813938(1);
  sub_11813938(2);
  sub_11813878(1);
  sub_11813878(2);
 }
 return;
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* 0x1181300C-0x1181306C: C above is right here: the old-value read is only apparent. The load of
 0x1182DA88 at 0x11813040 (A4, McASP0 receive address) finishes in the delay slots of the call at
 0x11813044 and is its first argument. A4 is set again to 0x1181C5F0 (0x1181304C, 0x11813058) before
 0x11813064 computes A6 = 0x1181C5F0 + 0x60 = 0x1181C650. One argument is missing above: sub_118132B4
 and sub_11813134 take a seventh one in A10 (= 8, set at 0x1181302C and not changed between the calls): */
sub_118132B4(pMCASP0_DATA_RX, 0x1181C4F0, 0x1181C570, 0x1181C530, 0x1181C5B0, 8, 8);
sub_11813134(0x1181C5F0, 0x1181C6B0, 0x1181C650, 0x1181C710, pMCASP0_DATA_TX, 12, 8);

/* @@ 0x11813134 sub_11813134 | 384B | ghidra | callers(1): sub_11812F24 */
void sub_11813134(int param_1,int param_2,int param_3,int param_4,int param_5,uint param_6)
{
 undefined4 uStack_30;
 int iStack_2c;
 uint uStack_28;
 int iStack_24;
 uint uStack_20;
 undefined4 uStack_1c;
 uint uStack_18;
 ushort uStack_10;
 ushort uStack_e;
 if ((((param_1 != 0) && (param_3 != 0)) && (param_2 != 0)) && ((param_4 != 0 && (param_5 != 0))))
 {
  if (param_3 < param_1) {
   uStack_10 = ~(((short)param_1 - (short)param_3) + 1U);
  }
  else {
   uStack_10 = (short)param_3 - (short)param_1;
  }
  if (param_4 < param_2) {
   uStack_e = ~(((short)param_2 - (short)param_4) + 1U);
  }
  else {
   uStack_e = (short)param_4 - (short)param_2;
  }
  uStack_30 = 0x103000;
  uStack_28 = param_6 | 0x20000;
  uStack_20 = (uint)uStack_10;
  uStack_1c = 0x20420;
  uStack_18 = (uint)(ushort)((short)param_6 + ~uStack_10 + 1);
  iStack_2c = param_1;
  iStack_24 = param_5;
  sub_118135A4(1,&uStack_30);
  sub_118135A4(0x20,&uStack_30);
  uStack_30 = 0x104000;
  uStack_20 = (uint)uStack_e;
  uStack_1c = 0x20400;
  uStack_18 = (uint)(ushort)((short)param_6 + ~uStack_e + 1);
  iStack_2c = param_2;
  sub_118135A4(0x21,&uStack_30);
 }
 return;
}

/* @@ 0x118132B4 sub_118132B4 | 404B | ghidra | callers(1): sub_11812F24 */
void sub_118132B4(int param_1,int param_2,int param_3,int param_4,int param_5,uint param_6)
{
 undefined4 uStack_30;
 int iStack_2c;
 uint uStack_28;
 int iStack_24;
 int iStack_20;
 undefined4 uStack_1c;
 int iStack_18;
 ushort uStack_10;
 ushort uStack_e;
 if ((((param_2 != 0) && (param_4 != 0)) && (param_3 != 0)) && ((param_5 != 0 && (param_1 != 0))))
 {
  if (param_4 < param_2) {
   uStack_10 = ~(((short)param_2 - (short)param_4) + 1U);
  }
  else {
   uStack_10 = (short)param_4 - (short)param_2;
  }
  if (param_5 < param_3) {
   uStack_e = ~(((short)param_3 - (short)param_5) + 1U);
  }
  else {
   uStack_e = (short)param_5 - (short)param_3;
  }
  uStack_30 = 0x101000;
  uStack_28 = param_6 | 0x20000;
  iStack_20 = (uint)uStack_10 << 0x10;
  uStack_1c = 0x20460;
  iStack_18 = (uint)(ushort)((short)param_6 + ~uStack_10 + 1) << 0x10;
  iStack_2c = param_1;
  iStack_24 = param_2;
  sub_118135A4(0,&uStack_30);
  sub_118135A4(0x22,&uStack_30);
  uStack_30 = 0x102000;
  iStack_20 = (uint)uStack_e << 0x10;
  uStack_1c = 0x20440;
  iStack_18 = (uint)(ushort)((short)param_6 + ~uStack_e + 1) << 0x10;
  iStack_24 = param_3;
  sub_118135A4(0x23,&uStack_30);
 }
 return;
}

/* @@ 0x11813448 sub_11813448 | 104B | ghidra | callers(1): sub_11812F24 */
void sub_11813448(undefined4 param_1,undefined4 param_2,uint param_3,int param_4,int param_5,
        int param_6)
{
 uint uStack_24;
 undefined4 uStack_20;
 uint uStack_1c;
 undefined4 uStack_18;
 undefined4 uStack_14;
 uint uStack_10;
 undefined4 uStack_c;
 undefined4 uStack_8;
 uStack_24 = param_6 << 0xc | 0x100000;
 uStack_1c = param_3 | 0x10000;
 uStack_14 = 0;
 uStack_10 = param_4 << 5 | 0x10000;
 uStack_c = 0;
 uStack_8 = 1;
 uStack_20 = param_1;
 uStack_18 = param_2;
 sub_118135A4(param_5,&uStack_24);
 sub_118135A4(param_4,&uStack_24);
 return;
}

/* @@ 0x118134B0 sub_118134B0 | 124B | ghidra | callers(1): sub_11812F24 */
void sub_118134B0(undefined4 param_1,undefined4 param_2,undefined4 param_3,int param_4,int param_5,
        int param_6,int unaff_A10)
{
 uint uStack_28;
 undefined4 uStack_24;
 uint uStack_20;
 undefined4 uStack_1c;
 undefined4 uStack_18;
 int iStack_14;
 undefined4 uStack_10;
 undefined4 uStack_c;
 uStack_28 = param_6 << 0xc | 0x100000;
 uStack_20 = unaff_A10 << 0x10 | 1;
 uStack_18 = 0x10000;
 iStack_14 = param_4 << 5;
 uStack_10 = 0;
 uStack_24 = param_1;
 uStack_1c = param_2;
 uStack_c = param_3;
 sub_118135A4(param_5,&uStack_28);
 sub_118135A4(param_4,&uStack_28);
 return;
}

/* @@ 0x1181352C sub_1181352C | 120B | ghidra | callers(1): sub_11812F24 */
void sub_1181352C(undefined4 param_1,undefined4 param_2,undefined4 param_3,int param_4,int param_5,
        int param_6,int unaff_A10)
{
 uint uStack_28;
 undefined4 uStack_24;
 uint uStack_20;
 undefined4 uStack_1c;
 undefined4 uStack_18;
 int iStack_14;
 undefined4 uStack_10;
 undefined4 uStack_c;
 uStack_28 = param_6 << 0xc | 0x100000;
 uStack_20 = unaff_A10 << 0x10 | 1;
 uStack_18 = 1;
 iStack_14 = param_4 << 5;
 uStack_10 = 0;
 uStack_24 = param_1;
 uStack_1c = param_2;
 uStack_c = param_3;
 sub_118135A4(param_5,&uStack_28);
 sub_118135A4(param_4,&uStack_28);
 return;
}

/* @@ 0x118135A4 sub_118135A4 | 276B | ghidra | callers(5): sub_11813134, sub_118132B4, sub_11813448, sub_118134B0, sub_1181352C */
void sub_118135A4(int param_1,undefined4 *param_2)
{
 if (param_2 != (undefined4 *)0x0) {
  *(undefined4 *)(pEDMA3CC_REGS + param_1 * 0x20 + 0x4000) = *param_2;
  *(undefined4 *)(pEDMA3CC_REGS + param_1 * 0x20 + 0x4004) = param_2[1];
  *(undefined4 *)(pEDMA3CC_REGS + param_1 * 0x20 + 0x4008) = param_2[2];
  *(undefined4 *)(pEDMA3CC_REGS + param_1 * 0x20 + 0x400c) = param_2[3];
  *(undefined4 *)(pEDMA3CC_REGS + param_1 * 0x20 + 0x4010) = param_2[4];
  *(undefined4 *)(pEDMA3CC_REGS + param_1 * 0x20 + 0x4014) = param_2[5];
  *(undefined4 *)(pEDMA3CC_REGS + param_1 * 0x20 + 0x4018) = param_2[6];
  *(undefined4 *)(pEDMA3CC_REGS + param_1 * 0x20 + 0x401c) = param_2[7];
 }
 return;
}

/* @@ 0x118136B8 sub_118136B8 | 400B | ghidra | callers(0):  */
void sub_118136B8(int param_1,int param_2)
{
 *(undefined4 *)(pEDMA3CC_REGS + param_1 * 0x20 + 0x4000) =
   *(undefined4 *)(pEDMA3CC_REGS + param_2 * 0x20 + 0x4000);
 *(undefined4 *)(pEDMA3CC_REGS + param_1 * 0x20 + 0x4004) =
   *(undefined4 *)(pEDMA3CC_REGS + param_2 * 0x20 + 0x4004);
 *(undefined4 *)(pEDMA3CC_REGS + param_1 * 0x20 + 0x4008) =
   *(undefined4 *)(pEDMA3CC_REGS + param_2 * 0x20 + 0x4008);
 *(undefined4 *)(pEDMA3CC_REGS + param_1 * 0x20 + 0x400c) =
   *(undefined4 *)(pEDMA3CC_REGS + param_2 * 0x20 + 0x400c);
 *(undefined4 *)(pEDMA3CC_REGS + param_1 * 0x20 + 0x4010) =
   *(undefined4 *)(pEDMA3CC_REGS + param_2 * 0x20 + 0x4010);
 *(undefined4 *)(pEDMA3CC_REGS + param_1 * 0x20 + 0x4014) =
   *(undefined4 *)(pEDMA3CC_REGS + param_2 * 0x20 + 0x4014);
 *(undefined4 *)(pEDMA3CC_REGS + param_1 * 0x20 + 0x4018) =
   *(undefined4 *)(pEDMA3CC_REGS + param_2 * 0x20 + 0x4018);
 *(undefined4 *)(pEDMA3CC_REGS + param_1 * 0x20 + 0x401c) =
   *(undefined4 *)(pEDMA3CC_REGS + param_2 * 0x20 + 0x401c);
 return;
}

/* @@ 0x11813848 sub_11813848 | 48B | ghidra | callers(0):  */
void sub_11813848(uint param_1)
{
 *(int *)(pEDMA3CC_REGS + 0x1010) = 1 << (param_1 & 0x3f);
 return;
}

/* @@ 0x11813878 sub_11813878 | 132B | ghidra | callers(1): sub_11812F24 */
void sub_11813878(uint param_1)
{
 *(int *)(pEDMA3CC_REGS + 0x1060) = 1 << (param_1 & 0x3f);
 *(uint *)(pEDMA3CC_REGS + 0x340) = *(uint *)(pEDMA3CC_REGS + 0x340) & ~(1 << (param_1 & 0x3f));
 *(uint *)(pEDMA3CC_REGS + 0x348) = 1 << (param_1 & 0x3f) | *(uint *)(pEDMA3CC_REGS + 0x348);
 return;
}

/* @@ 0x118138FC sub_118138FC | 60B | ghidra | callers(0):  */
void sub_118138FC(uint param_1)
{
 *(uint *)(pEDMA3CC_REGS + 0x340) = *(uint *)(pEDMA3CC_REGS + 0x340) & ~(1 << (param_1 & 0x3f));
 return;
}

/* @@ 0x11813938 sub_11813938 | 48B | ghidra | callers(2): sub_11812F24, sub_11813A88 */
void sub_11813938(uint param_1)
{
 *(int *)(pEDMA3CC_REGS + 0x1070) = 1 << (param_1 & 0x3f);
 return;
}

/* @@ 0x11813968 sub_11813968 | 12B | ghidra | callers(0):  */
undefined4 sub_11813968(void)
{
 return *(undefined4 *)(pEDMA3CC_REGS + 0x1068);
}

/* @@ 0x11813974 sub_11813974 | 232B | ghidra | callers(1): sub_11812F24 */
void sub_11813974(uint param_1,uint param_2)
{
 *(int *)(pEDMA3CC_REGS + 0x308) = 1 << (param_1 & 0x3f);
 *(int *)(pEDMA3CC_REGS + 0x1040) = 1 << (param_1 & 0x3f);
 *(uint *)(pEDMA3CC_REGS + (param_1 >> 3) * 4 + 0x240) =
   *(uint *)(pEDMA3CC_REGS + (param_1 >> 3) * 4 + 0x240) & ~(7 << ((param_1 & 7) << 2));
 *(uint *)(pEDMA3CC_REGS + (param_1 >> 3) * 4 + 0x240) =
   (param_2 & 1) << ((param_1 & 7) << 2) | *(uint *)(pEDMA3CC_REGS + (param_1 >> 3) * 4 + 0x240)
 ;
 *(int *)(pEDMA3CC_REGS + 0x1030) = 1 << (param_1 & 0x3f);
 return;
}

/* @@ 0x11813A5C sub_11813A5C | 44B | ghidra | callers(0):  */
void sub_11813A5C(uint param_1)
{
 *(int *)(pEDMA3CC_REGS + 0x1028) = 1 << (param_1 & 0x3f);
 return;
}

/* @@ 0x11813A88 sub_11813A88 | 100B | ghidra | callers(0):  */
void sub_11813A88(uint param_1)
{
 uint uVar1;
 uVar1 = *(uint *)(pEDMA3CC_REGS + 0x1068);
 while ((1 << (param_1 & 0x3f) & uVar1) == 0) {
  uVar1 = *(uint *)(pEDMA3CC_REGS + 0x1068);
 }
 sub_11813938(param_1);
 return;
}

/* @@ 0x11813AEC sub_11813AEC | 188B | ghidra | callers(1): dsp_init */
void sub_11813AEC(void)
{
 *(undefined4 *)pSPI0_REGS = 0;
 *(undefined4 *)pSPI0_REGS = 1;
 *(undefined4 *)(pSPI0_REGS + 4) = 3;
 *(undefined4 *)(pSPI0_REGS + 0x14) = 0xe03;
 *(undefined4 *)(pSPI0_REGS + 0x50) = 0x10408;
 DAT_1182daac = 0x10020000;
 *(undefined4 *)(pSPI0_REGS + 0x3c) = 0x10020000;
 *(undefined4 *)(pSPI0_REGS + 0x48) = 0x8080000;
 *(undefined4 *)(pSPI0_REGS + 0x4c) = 3;
 *(undefined4 *)(pSPI0_REGS + 8) = 0x10;
 *(undefined4 *)(pSPI0_REGS + 0xc) = 0;
 *(uint *)(pSPI0_REGS + 4) = *(uint *)(pSPI0_REGS + 4) | 0x1000000;
 return;
}

/* @@ 0x11813BA8 sub_11813BA8 | 300B | ghidra | callers(7): sub_11813CD4, sub_11813D00, sub_11813DA8, sub_11813EA4, sub_11813FCC */
int sub_11813BA8(int param_1,ushort param_2)
{
 int iVar1;
 ushort uVar2;
 if (param_1 != 0) {
  uVar2 = 0;
  do {
   iVar1 = *(int *)(pSPI0_REGS + 0x40);
   while (iVar1 << 3 < 0) {
    iVar1 = *(int *)(pSPI0_REGS + 0x40);
   }
   if (uVar2 == param_2) {
    *(uint *)(pSPI0_REGS + 0x3c) =
      (uint)*(byte *)(param_1 + (uint)uVar2) | DAT_1182daac & 0xffcffff;
   }
   else {
    *(uint *)(pSPI0_REGS + 0x3c) = *(byte *)(param_1 + (uint)uVar2) | DAT_1182daac;
   }
   iVar1 = *(int *)(pSPI0_REGS + 0x40);
   while (iVar1 < 0) {
    iVar1 = *(int *)(pSPI0_REGS + 0x40);
   }
   *(char *)(param_1 + (uint)uVar2) = (char)*(undefined4 *)(pSPI0_REGS + 0x40);
   uVar2 = uVar2 + 1;
  } while (uVar2 <= param_2);
 }
 return param_1;
}

/* @@ 0x11813CD4 sub_11813CD4 | 44B | ghidra | callers(5): sub_11813DA8, sub_11813EA4, sub_11813FCC, sub_118140C4, sub_118141B0 */
undefined1 sub_11813CD4(void)
{
 int iVar1;
 DAT_1181caf8 = 5;
 DAT_1181caf9 = 0;
 iVar1 = sub_11813BA8(0x1181caf8,2);
 return *(undefined1 *)(iVar1 + 1);
}

/* @@ 0x11813D00 sub_11813D00 | 168B | ghidra | callers(3): sub_11805200, sub_11806070, sub_1180B428 */
int sub_11813D00(undefined4 param_1,undefined1 *param_2,uint param_3)
{
 int iVar1;
 uint uStack_10;
 undefined1 *puStack_c;
 undefined1 *puStack_8;
 DAT_1181c9f0 = 3;
 DAT_1181c9f1 = (undefined1)((uint)param_1 >> 0x10);
 DAT_1181c9f2 = (undefined1)((uint)param_1 >> 8);
 DAT_1181c9f3 = (undefined1)param_1;
 iVar1 = sub_11813BA8(0x1181c9f0,(short)param_3 + 5);
 uStack_10 = 0;
 puStack_c = (undefined1 *)(iVar1 + 4);
 puStack_8 = param_2;
 if (param_3 != 0) {
  do {
   *puStack_8 = *puStack_c;
   uStack_10 = uStack_10 + 1;
   puStack_c = puStack_c + 1;
   puStack_8 = puStack_8 + 1;
  } while (uStack_10 < param_3);
 }
 return iVar1;
}

/* @@ 0x11813DA8 sub_11813DA8 | 252B | ghidra | callers(0):  */
void sub_11813DA8(uint param_1,uint param_2)
{
 byte bVar1;
 undefined1 *puVar2;
 uint uStack_8;
 undefined1 uStack_4;
 for (; param_2 != 0; param_2 = param_2 - uStack_8) {
  uStack_8 = param_2;
  if (0x1000 < param_2) {
   uStack_8 = 0x1000;
  }
  if ((param_1 & 0x1000) != (uStack_8 + param_1 & 0xfffff000)) {
   uStack_8 = (uStack_8 + param_1 & 0xfffff000) - param_1;
  }
  DAT_1181c9f0 = 6;
  puVar2 = (undefined1 *)sub_11813BA8(0x1181c9f0,0);
  *puVar2 = 0x20;
  puVar2[1] = (char)(param_1 >> 0x10);
  puVar2[2] = (char)(param_1 >> 8);
  uStack_4 = (undefined1)param_1;
  puVar2[3] = uStack_4;
  sub_11813BA8((int)puVar2,3);
  bVar1 = sub_11813CD4();
  while ((bVar1 & 1) != 0) {
   bVar1 = sub_11813CD4();
  }
  param_1 = uStack_8 + param_1;
 }
 return;
}

/* @@ 0x11813EA4 sub_11813EA4 | 296B | ghidra | callers(2): sub_11805200, sub_118052B0 */
void sub_11813EA4(undefined1 *param_1,uint param_2,uint param_3)
{
 undefined1 *puVar1;
 byte bVar2;
 undefined1 *puVar3;
 undefined1 uStack_18;
 uint uStack_10;
 uint uStack_8;
 undefined1 *puStack_4;
 for (; param_3 != 0; param_3 = param_3 - uStack_8) {
  uStack_8 = param_3;
  if (0x100 < param_3) {
   uStack_8 = 0x100;
  }
  if ((param_2 & 0xffffff00) != (uStack_8 + param_2 & 0xffffff00)) {
   uStack_8 = (uStack_8 + param_2 & 0xffffff00) - param_2;
  }
  DAT_1181c9f0 = 6;
  puVar3 = (undefined1 *)sub_11813BA8(0x1181c9f0,0);
  *puVar3 = 2;
  puVar3[1] = (char)(param_2 >> 0x10);
  puVar3[2] = (char)(param_2 >> 8);
  uStack_18 = (undefined1)param_2;
  puVar3[3] = uStack_18;
  uStack_10 = 0;
  puStack_4 = param_1;
  if (uStack_8 != 0) {
   do {
    puVar1 = puStack_4 + 1;
    puVar3[uStack_10 + 4] = *puStack_4;
    uStack_10 = uStack_10 + 1;
    puStack_4 = puVar1;
   } while (uStack_10 < uStack_8);
  }
  sub_11813BA8((int)puVar3,(short)uStack_8 + 3);
  bVar2 = sub_11813CD4();
  while ((bVar2 & 1) != 0) {
   bVar2 = sub_11813CD4();
  }
  param_2 = uStack_8 + param_2;
  param_1 = puStack_4;
 }
 return;
}

/* @@ 0x11813FCC sub_11813FCC | 248B | ghidra | callers(0):  */
void sub_11813FCC(uint param_1,int param_2)
{
 byte bVar1;
 undefined1 *puVar2;
 int iStack_8;
 undefined1 uStack_4;
 for (; 0 < param_2; param_2 = param_2 - iStack_8) {
  iStack_8 = param_2;
  if (0x1000 < param_2) {
   iStack_8 = 0x1000;
  }
  if ((param_1 & 0x1000) != (iStack_8 + param_1 & 0xfffff000)) {
   iStack_8 = (iStack_8 + param_1 & 0xfffff000) - param_1;
  }
  DAT_1181c9f0 = 6;
  puVar2 = (undefined1 *)sub_11813BA8(0x1181c9f0,0);
  *puVar2 = 0x20;
  puVar2[1] = (char)(param_1 >> 0x10);
  puVar2[2] = (char)(param_1 >> 8);
  uStack_4 = (undefined1)param_1;
  puVar2[3] = uStack_4;
  sub_11813BA8((int)puVar2,3);
  bVar1 = sub_11813CD4();
  while ((bVar1 & 1) != 0) {
   bVar1 = sub_11813CD4();
  }
  param_1 = iStack_8 + param_1;
 }
 return;
}

/* @@ 0x118140C4 sub_118140C4 | 236B | ghidra | callers(3): sub_11804FD0, sub_11804FE4, sub_11805200 */
void sub_118140C4(uint param_1,int param_2)
{
 byte bVar1;
 undefined1 *puVar2;
 int iStack_8;
 undefined1 uStack_4;
 for (; 0 < param_2; param_2 = param_2 - iStack_8) {
  iStack_8 = param_2;
  if (0x10000 < param_2) {
   iStack_8 = 0x10000;
  }
  if ((param_1 & 0x10000) != (iStack_8 + param_1 & 0xffff0000)) {
   iStack_8 = (iStack_8 + param_1 & 0xffff0000) - param_1;
  }
  DAT_1181c9f0 = 6;
  puVar2 = (undefined1 *)sub_11813BA8(0x1181c9f0,0);
  *puVar2 = 0xd8;
  puVar2[1] = (char)(param_1 >> 0x10);
  puVar2[2] = (char)(param_1 >> 8);
  uStack_4 = (undefined1)param_1;
  puVar2[3] = uStack_4;
  sub_11813BA8((int)puVar2,3);
  bVar1 = sub_11813CD4();
  while ((bVar1 & 1) != 0) {
   bVar1 = sub_11813CD4();
  }
  param_1 = iStack_8 + param_1;
 }
 return;
}

/* @@ 0x118141B0 sub_118141B0 | 64B | ghidra | callers(0):  */
void sub_118141B0(void)
{
 byte bVar1;
 undefined1 *puVar2;
 DAT_1181c9f0 = 6;
 puVar2 = (undefined1 *)sub_11813BA8(0x1181c9f0,0);
 *puVar2 = 199;
 sub_11813BA8((int)puVar2,0);
 bVar1 = sub_11813CD4();
 while ((bVar1 & 1) != 0) {
  bVar1 = sub_11813CD4();
 }
 return;
}

/* @@ 0x118141F0 sub_118141F0 | 456B | ghidra | callers(2): dsp_init, sub_118140C4 */
void sub_118141F0(void)
{
 *(undefined4 *)(pI2C0_REGS + 0x24) = 0;
 *(undefined4 *)pI2C0_REGS = 0x55;
 *(undefined4 *)(pI2C0_REGS + 4) = 0;
 *(undefined4 *)(pI2C0_REGS + 8) = 0x400;
 *(undefined4 *)(pI2C0_REGS + 0xc) = 0;
 *(undefined4 *)(pI2C0_REGS + 0x10) = 0;
 *(undefined4 *)(pI2C0_REGS + 0x14) = 0;
 *(undefined4 *)(pI2C0_REGS + 0x18) = 0;
 *(undefined4 *)(pI2C0_REGS + 0x1c) = 0x3ff;
 *(undefined4 *)(pI2C0_REGS + 0x20) = 0;
 *(undefined4 *)(pI2C0_REGS + 0x28) = 0;
 *(undefined4 *)(pI2C0_REGS + 0x2c) = 1;
 *(undefined4 *)(pI2C0_REGS + 0x30) = 0;
 *(undefined4 *)(pI2C0_REGS + 0x3c) = 1;
 *(undefined4 *)(pI2C0_REGS + 0x48) = 0;
 *(undefined4 *)(pI2C0_REGS + 0x24) = 0x6220;
 *(undefined4 *)(pI2C1_REGS + 0x24) = 0;
 *(undefined4 *)pI2C1_REGS = 0x55;
 *(undefined4 *)(pI2C1_REGS + 4) = 0;
 *(undefined4 *)(pI2C1_REGS + 8) = 0x400;
 *(undefined4 *)(pI2C1_REGS + 0xc) = 0;
 *(undefined4 *)(pI2C1_REGS + 0x10) = 0;
 *(undefined4 *)(pI2C1_REGS + 0x14) = 0;
 *(undefined4 *)(pI2C1_REGS + 0x18) = 0;
 *(undefined4 *)(pI2C1_REGS + 0x1c) = 0x3ff;
 *(undefined4 *)(pI2C1_REGS + 0x20) = 0;
 *(undefined4 *)(pI2C1_REGS + 0x28) = 0;
 *(undefined4 *)(pI2C1_REGS + 0x2c) = 1;
 *(undefined4 *)(pI2C1_REGS + 0x30) = 7;
 *(undefined4 *)(pI2C1_REGS + 0x3c) = 2;
 *(undefined4 *)(pI2C1_REGS + 0x48) = 0;
 *(undefined4 *)(pI2C1_REGS + 0x24) = 0x6220;
 return;
}

/* @@ 0x118143B8 sub_118143B8 | 52B | ghidra | callers(0):  */
void sub_118143B8(int param_1)
{
 int iVar1;
 iVar1 = 0;
 if (0 < param_1) {
  do {
   iVar1 = iVar1 + 1;
  } while (iVar1 < param_1);
 }
 return;
}

/* @@ 0x118143EC sub_118143EC | 500B | ghidra | callers(1): dsp_init */
void sub_118143EC(void)
{
 *(undefined4 *)(pSYSCFG0_REGS + 0x38) = 0x83e70b13;
 *(undefined4 *)(pSYSCFG0_REGS + 0x3c) = 0x95a4f1e0;
 *(undefined4 *)(pSYSCFG0_REGS + 0x120) = 1;
 *(undefined4 *)(pSYSCFG0_REGS + 0x124) = 0x88888888;
 *(undefined4 *)(pSYSCFG0_REGS + 0x128) = 0x8888888;
 *(undefined4 *)(pSYSCFG0_REGS + 300) = 0;
 *(undefined4 *)(pSYSCFG0_REGS + 0x130) = 0;
 *(undefined4 *)(pSYSCFG0_REGS + 0x134) = 0x88888880;
 *(undefined4 *)(pSYSCFG0_REGS + 0x138) = 0x88888888;
 *(undefined4 *)(pSYSCFG0_REGS + 0x13c) = 0x11111888;
 *(undefined4 *)(pSYSCFG0_REGS + 0x140) = 0x88822822;
 *(undefined4 *)(pSYSCFG0_REGS + 0x144) = 0x11101;
 *(undefined4 *)(pSYSCFG0_REGS + 0x148) = 0x81111110;
 *(undefined4 *)(pSYSCFG0_REGS + 0x14c) = 0x11188888;
 *(undefined4 *)(pSYSCFG0_REGS + 0x150) = 0x81188110;
 *(undefined4 *)(pSYSCFG0_REGS + 0x154) = 0x81088888;
 *(undefined4 *)(pSYSCFG0_REGS + 0x158) = 0x111111;
 *(undefined4 *)(pSYSCFG0_REGS + 0x15c) = 0x81000000;
 *(undefined4 *)(pSYSCFG0_REGS + 0x160) = 0x11118111;
 *(undefined4 *)(pSYSCFG0_REGS + 0x164) = 0x11181;
 *(undefined4 *)(pSYSCFG0_REGS + 0x168) = 0x111010;
 *(undefined4 *)(pSYSCFG0_REGS + 0x16c) = 1;
 return;
}

/* @@ 0x118145E0 main | 32B | ghidra | callers(1): _args_main */
undefined4 main(void)
{
 dsp_init();
 dsp_main_loop();
 return 0;
}

/* @@ 0x11814600 sub_11814600 | 640B | ghidra | callers(1): sub_11815F20 */
void sub_11814600(int param_1)
{
 uint *puVar1;
 uint uVar2;
 uint *puVar3;
 undefined *puVar4;
 uint uVar5;
 uint *puVar6;
 uint *puVar7;
 undefined **ppuVar8;
 uint in_B5;
 ppuVar8 = &PTR_sub_11815FA0_1181cc94;
 if (param_1 != 0) {
  ppuVar8 = (undefined **)PTR_sub_11815FA0_1181cc94;
 }
 puVar6 = &__sysmem;
 if (param_1 != 0) {
  (*(code *)ppuVar8)();
  puVar7 = (uint *)0x0;
  if (&__sysmem < (undefined4 *)(param_1 + -8)) {
   uVar2 = __sysmem;
   puVar7 = puVar6;
   while (puVar6 = (uint *)((int)puVar7 + (uVar2 & 0xfffffffe) + 8),
      puVar6 < (uint *)(param_1 + -8)) {
    uVar2 = *puVar6;
    puVar7 = puVar6;
   }
  }
  if (puVar6 == (uint *)(param_1 + -8)) {
   puVar3 = (uint *)(&__STACK_END + DAT_1181cc9c);
   if ((*puVar6 & 1) != 0) {
    *puVar6 = *puVar6 & 0xfffffffe;
    uVar2 = (uint)(puVar7 != (uint *)0x0);
    if (uVar2 != 0) {
     in_B5 = *puVar7;
    }
    uVar5 = (int)puVar6 + *puVar6;
    puVar1 = (uint *)(uVar5 + 8);
    if (puVar3 < puVar1) {
     puVar1 = (uint *)0x0;
    }
    puVar4 = (undefined *)(uint)(puVar1 != (uint *)0x0);
    if (puVar4 != (undefined *)0x0) {
     uVar5 = *puVar1;
    }
    if (uVar2 == 0) {
     in_B5 = 0;
    }
    else {
     in_B5 = in_B5 & 1;
    }
    if (puVar4 == (undefined *)0x0) {
     uVar5 = 0;
    }
    else {
     uVar5 = uVar5 & 1;
    }
    if (uVar5 != 0) {
     puVar4 = (undefined *)0x0;
    }
    if (in_B5 != 0) {
     uVar2 = 0;
    }
    if (in_B5 != 0) {
     puVar7 = (uint *)0x0;
    }
    ppuVar8 = &PTR_sub_11815FA0_1181cc98;
    if (uVar5 != 0) {
     puVar1 = (uint *)0x0;
    }
    if ((uVar2 & (uint)puVar4) != 0) {
     if ((uVar2 & (uint)puVar4) != 0) {
      sub_11815B40(puVar4,(undefined *)puVar7);
     }
     sub_11815B40(puVar4,(undefined *)puVar1);
     *puVar7 = *puVar1 + *puVar6 + *puVar7 + 0x10;
     sub_11815AA0(puVar7);
     (*(code *)*ppuVar8)();
     return;
    }
    if (puVar7 != (uint *)0x0) {
     puVar1 = (uint *)0x0;
    }
    ppuVar8 = &PTR_sub_11815FA0_1181cc98;
    if (puVar7 != (uint *)0x0) {
     puVar3 = (uint *)0x0;
     if (puVar7 != (uint *)0x0) {
      puVar3 = (uint *)sub_11815B40(puVar4,(undefined *)puVar7);
     }
     *puVar7 = *puVar6 + *puVar7 + 8;
     sub_11815AA0(puVar3);
     (*(code *)*ppuVar8)();
     return;
    }
    if (puVar1 == (uint *)0x0) {
     ppuVar8 = &PTR_sub_11815FA0_1181cc98;
     sub_11815AA0(puVar6);
     (*(code *)*ppuVar8)();
     return;
    }
    if (puVar1 != (uint *)0x0) {
     sub_11815B40(puVar4,(undefined *)puVar1);
    }
    *puVar6 = *puVar1 + *puVar6 + 8;
    sub_11815AA0(puVar6);
    (*(code *)*ppuVar8)();
    return;
   }
  }
  (*(code *)PTR_sub_11815FA0_1181cc98)();
 }
 return;
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* 0x11814668-0x11814690: C above is right here: pipelined search loop, the load of the next header is
 in the delay slots of the branch. Afterwards hdr = first block at or above the wanted
 header, prev = the block before it (B2, 0 if hdr is the first block).
 0x11814720-0x11814770: C above is right here. The removed blocks 0x11814740, 0x1181475C and 0x11814760
 are delay slots of overlapping branches (jump, then call in its delay slots); their work is
 shown in the branches of the C: 0x11814740 sets next = 0 when prev is free, 0x1181475C/0x11814760
 call heap_list_insert when no neighbour is free. The first argument (A4) of heap_list_unlink is
 the block; the C shows it as the second one. Clean form: */
/* header: word 0 = size, bit 0 = in use; data starts 8 bytes later. heap end = 0x11826F48 + *(int *)0x1181CC9C */
if (p == 0) return;
lock();                                         /* *(0x1181CC94) */
/* ... search ... */
if (hdr == (uint32_t *)((char *)p - 8) && (*hdr & 1)) {
  *hdr &= ~1u;
  uint32_t *next = (uint32_t *)((char *)hdr + *hdr + 8);
  if (next > heap_end)        next = 0;
  if (next && (*next & 1))    next = 0;       /* in use */
  if (prev && (*prev & 1))    prev = 0;
  if (prev && next) {
    heap_list_unlink(prev);
    heap_list_unlink(next);
    *prev = *hdr + *prev + *next + 16;
    heap_list_insert(prev);
  } else if (prev) {
    heap_list_unlink(prev);
    *prev = *hdr + *prev + 8;
    heap_list_insert(prev);
  } else if (next) {
    heap_list_unlink(next);
    *hdr = *hdr + *next + 8;
    heap_list_insert(hdr);
  } else {
    heap_list_insert(hdr);
  }
}
unlock();                                       /* *(0x1181CC98) */

/* @@ 0x11814880 sub_11814880 | 180B | ghidra | callers(2): sub_11802B88, sub_11814934 */
void sub_11814880(float param_1,float param_2,undefined4 param_3)
{
 uint uVar1;
 bool bVar2;
 bool bVar3;
 float fVar4;
 float fVar5;
 uint in_A9;
 uint uVar6;
 bVar2 = param_1 == 0.0;
 bVar3 = param_2 == 0.0;
 if (bVar3) {
  in_A9 = (uint)bVar2;
 }
 uVar6 = (uint)param_2 & 0x80000000;
 if (bVar3) {
  DAT_1181cca4 = in_A9;
 }
 if (ABS(param_2) < ABS(param_1)) {
  fVar5 = param_1;
 }
 else {
  fVar5 = param_2;
  param_2 = param_1;
 }
 if (bVar3) {
  fVar5 = (float)((uint)param_1 & 0x80000000 | 0x3fc90fdb);
 }
 if (bVar2) {
  fVar5 = 0.0;
 }
 if (!(bVar3 || bVar2)) {
  fVar4 = (float)((uint)fVar5 & 0x80000000);
  uVar1 = (uint)fVar5 >> 0x17 & 0xff;
  if (uVar1 == 0xff) {
   if (((uint)fVar5 & 0x7fffff) != 0) {
    fVar4 = NAN;
   }
  }
  else if (uVar1 == 0) {
   fVar4 = (float)((uint)fVar4 | 0x7f800000);
  }
  else if ((uVar1 < 0xfe) && ((uVar1 != 0xfd || (((uint)fVar5 & 0x7fffff) == 0)))) {
   fVar4 = (float)(double)((ulonglong)(1.0 / (double)fVar5) & 0xfffff00000000000);
  }
  fVar4 = fVar4 * (2.0 - fVar5 * fVar4);
  sub_11814984(fVar4 * param_2 * (2.0 - fVar5 * fVar4),1.5707964,param_3,uVar6,
        (uint)param_1 & 0x80000000);
  return;
 }
 return;
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* 0x11814880-0x11814930: float atan2f(float y, float x)        A4 = y, B4 = x
 No loop, no old-value read. "Dropped block" 0x118148EC: Ghidra has merged it (the division below).
 Wrong above: the result of the tail call at 0x11814924 (kernel of atanf, 0x11814984 in
 sub_11814934) is not returned, and its register arguments B0 = swap, B6 = sign of x,
 B4 = pi/2 are missing. */
if (x == 0)
  errno = (y == 0);                   /* 0x1181CCA4: EDOM = 1 for (0,0), otherwise set to 0 */
if (y == 0)
  return 0.0f;                        /* for every x: also for x < 0, where pi would be right */
if (x == 0)
  return y < 0 ? -1.5707964f : 1.5707964f;
int   swap = fabsf(x) < fabsf(y);
float num  = swap ? x : y;
float den  = swap ? y : x;
/* 0x118148EC-0x1181492C: num / den, estimate and two Newton steps. atanf enters here with A2 = 0
 and gets the reciprocal alone. */
float r = rcp_estimate(den);            /* RCPSP */
r = r * (2.0f - den * r);
float q = (r * num) * (2.0f - den * r);
/* 0x11814984: atan of |q| <= 1 by polynomial (see sub_11814934), then the quadrant */
float a = atan_poly(q);
if (swap)
  return (y < 0 ? -1.5707964f : 1.5707964f) - a;
if (x < 0)
  return (y < 0 ? -3.1415927f : 3.1415927f) + a;
return a;

