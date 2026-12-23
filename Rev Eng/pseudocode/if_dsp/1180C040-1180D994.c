/* @@ 0x1180C040 sub_1180C040 | 184B | ghidra | callers(1): sub_1180DAC0 */
void sub_1180C040(float *param_1,float *param_2)
{
 int iVar1;
 int iVar2;
 float fVar3;
 short *psVar4;
 short *psVar5;
 float *pfVar6;
 if ((_LAB_11816000 >> 6 & ~(_LAB_11816000 >> 0xc) & 1) == 0) {
  *(undefined8 *)param_2 = *(undefined8 *)param_1;
  *(undefined8 *)(param_2 + 2) = *(undefined8 *)(param_1 + 2);
 }
 else {
  iVar2 = 4;
  iVar1 = 4;
  psVar5 = (short *)&DAT_11817ae0;
  psVar4 = (short *)&DAT_11817ae0;
  if ((int)param_2 - (int)param_1 < 0x10 && (int)param_1 - (int)param_2 < 0x10) {
   do {
    pfVar6 = param_1 + 1;
    fVar3 = sub_1180082C(psVar5,*param_1);
    *param_2 = fVar3;
    iVar2 = iVar2 + -1;
    param_2 = param_2 + 1;
    param_1 = pfVar6;
   } while (iVar2 != 0);
  }
  else {
   do {
    pfVar6 = param_1 + 1;
    fVar3 = sub_1180082C(psVar4,*param_1);
    *param_2 = fVar3;
    iVar1 = iVar1 + -1;
    param_2 = param_2 + 1;
    param_1 = pfVar6;
   } while (iVar1 != 0);
  }
 }
 return;
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* 0x1180C040-0x1180C0F6: no pipelined loop, C above is right here. The two filter loops (0x1180C0A4 blocks overlap,
 0x1180C0C8 no overlap) are the same. The dropped block 0x1180C0E4 is only the exit branch of the
 second loop. The copy at 0x1180C0EA is in a protected fetch packet: each load is complete before its store. */
uint32_t flags = *(uint32_t *)0x11816000;
if (((flags >> 6) & 1) && !((flags >> 12) & 1)) {           /* manual notch on, auto notch off */
  for (i = 0; i < 4; i++)
    out[i] = filter_process((void *)0x11817AE0, in[i]); /* 0x1180082C */
} else {
  for (i = 0; i < 4; i++)                                 /* two doublewords */
    out[i] = in[i];
}
return;

/* @@ 0x1180C0F8 sub_1180C0F8 | 188B | ghidra | callers(1): sub_1180DAC0 */
void sub_1180C0F8(float *param_1,float *param_2)
{
 float fVar1;
 float fVar2;
 float *pfVar3;
 float fVar4;
 float fVar5;
 short *psVar6;
 short *psVar7;
 int iVar8;
 int iVar9;
 iVar8 = 4;
 fVar2 = 0.1;
 iVar9 = 4;
 psVar7 = &DAT_11816f10;
 fVar1 = 0.1;
 fVar5 = 10.0;
 psVar6 = &DAT_11816f10;
 fVar4 = 10.0;
 if ((int)param_1 - (int)param_2 < 0x10 && (int)param_2 - (int)param_1 < 0x10) {
  do {
   pfVar3 = param_1 + 1;
   fVar1 = sub_1180082C(psVar7,fVar2 * *param_1);
   *param_2 = fVar5 * fVar1;
   iVar9 = iVar9 + -1;
   param_1 = pfVar3;
   param_2 = param_2 + 1;
  } while (iVar9 != 0);
 }
 else {
  do {
   pfVar3 = param_1 + 1;
   fVar2 = sub_1180082C(psVar6,fVar1 * *param_1);
   *param_2 = fVar4 * fVar2;
   iVar8 = iVar8 + -1;
   param_1 = pfVar3;
   param_2 = param_2 + 1;
  } while (iVar8 != 0);
 }
 return;
}

/* @@ 0x1180C1B4 sub_1180C1B4 | 84B | ghidra | callers(0):  */
void sub_1180C1B4(float param_1)
{
 ushort uVar1;
 int iVar2;
 iVar2 = (int)param_1;
 if (0x3ff < iVar2) {
  iVar2 = 0x3ff;
 }
 uVar1 = (ushort)iVar2 & 0x3ff;
 DAT_11816080._2_2_ = DAT_11816080._2_2_ & 0xfc00 | uVar1;
 DAT_11816098._2_2_ = uVar1 | DAT_11816098._2_2_ & 0xfc00;
 return;
}

/* @@ 0x1180C208 sub_1180C208 | 40B | ghidra | callers(0):  */
void sub_1180C208(float param_1)
{
 sub_11815100(10.0,-param_1 * 30.0);
 return;
}

/* @@ 0x1180C230 sub_1180C230 | 1192B | ghidra | callers(1): sub_1180C6D8 */
float sub_1180C230(undefined8 *param_1)
{
 ushort uVar1;
 float fVar2;
 float fVar3;
 float fVar4;
 float fVar5;
 int iVar6;
 int iVar7;
 float fVar8;
 float fVar9;
 undefined8 uStack_50;
 undefined8 uStack_48;
 undefined8 uStack_40;
 undefined8 uStack_38;
 undefined8 uStack_30;
 undefined8 uStack_28;
 undefined8 uStack_20;
 undefined8 uStack_18;
 undefined8 uStack_10;
 undefined8 uStack_8;
 uStack_50 = DAT_11822d28;
 uStack_48 = DAT_11822d30;
 uStack_38 = DAT_11822d70;
 uStack_40 = DAT_11822d68;
 uStack_28 = DAT_11822db0;
 uStack_30 = DAT_11822da8;
 uStack_20 = DAT_11822dd8;
 uStack_18 = DAT_11822de0;
 uStack_8 = DAT_11822e20;
 uStack_10 = DAT_11822e18;
 iVar6 = _LAB_11816000 << 0x18;
 if (param_1 == (undefined8 *)0x0) {
  fVar5 = 0.0;
 }
 else {
  iVar7 = 2;
  if (-1 < iVar6 && (_LAB_11816000 & 0x3f) >> 5 == 0) {
   iVar7 = 0;
  }
  if ((DAT_1182d50a < 1 && (~(_LAB_11816000 >> 8) & 1) == 0) && (_LAB_11816004 & 1) == 0) {
   fVar2 = (float)*param_1;
   fVar2 = fVar2 * fVar2;
   fVar4 = (float)((ulonglong)*param_1 >> 0x20);
   fVar3 = *(float *)((int)&uStack_30 + (DAT_1182d540 + iVar7) * 4);
   fVar4 = fVar4 * fVar4;
   fVar5 = DAT_1182d594 + fVar2;
   fVar9 = *(float *)((int)&uStack_40 + (DAT_1182d540 + iVar7) * 4);
   fVar2 = fVar2 + fVar4;
   fVar8 = fVar9;
   if (fVar5 <= DAT_1182d584) {
    fVar8 = fVar3;
   }
   fVar5 = fVar8 * (fVar5 - DAT_1182d584) + DAT_1182d584;
   fVar8 = fVar9;
   if (fVar2 <= fVar5) {
    fVar8 = fVar3;
   }
   fVar5 = (fVar2 - fVar5) * fVar8 + fVar5;
   fVar2 = (float)param_1[1];
   fVar8 = (float)((ulonglong)param_1[1] >> 0x20);
   fVar2 = fVar2 * fVar2;
   DAT_1182d594 = fVar8 * fVar8;
   fVar4 = fVar4 + fVar2;
   fVar2 = fVar2 + DAT_1182d594;
   fVar8 = fVar3;
   if (fVar5 < fVar4) {
    fVar8 = fVar9;
   }
   fVar5 = fVar8 * (fVar4 - fVar5) + fVar5;
   if (fVar5 < fVar2) {
    fVar3 = fVar9;
   }
   DAT_1182d584 = fVar3 * (fVar2 - fVar5) + fVar5;
   _DAT_1182d574 = DAT_1182d584 * 0.5;
   _DAT_1182d57c = _DAT_1182d574 - *(float *)((int)&uStack_50 + DAT_1182d540 * 4);
   if (_DAT_1182d57c < 0.0) {
    _DAT_1182d57c = 0.0;
   }
   if (_DAT_1182d580 < _DAT_1182d57c) {
    _DAT_1182d57c = _DAT_1182d57c - _DAT_1182d580;
    if (iVar6 < 0) {
     _DAT_1182d57c = _DAT_1182d57c * 0.003;
    }
    else {
     fVar5 = *(float *)((int)&uStack_20 + DAT_1182d540 * 4);
     if (fVar5 < _DAT_1182d57c) {
      _DAT_1182d57c = fVar5;
     }
     _DAT_1182d57c = _DAT_1182d57c * *(float *)((int)&uStack_10 + DAT_1182d540 * 4);
    }
    _DAT_1182d57c = _DAT_1182d580 + _DAT_1182d57c;
    DAT_1182d50c = 0;
   }
   else {
    if (iVar6 < 0) {
     _DAT_1182d57c = _DAT_1182d580 - (_DAT_1182d580 - _DAT_1182d57c) * 0.03;
    }
    else if (DAT_1182d50c < DAT_1182d51c) {
     DAT_1182d50c = DAT_1182d50c + 1;
     _DAT_1182d57c =
       (_DAT_1182d580 - (float)uRam11821e98 * (_DAT_1182d580 - _DAT_1182d57c)) -
       (float)((ulonglong)uRam11821e98 >> 0x20);
    }
    else {
     DAT_1182d50c = DAT_1182d51c;
     _DAT_1182d57c =
       (_DAT_1182d580 - (float)_DAT_118160a8 * (_DAT_1182d580 - _DAT_1182d57c)) -
       (float)((ulonglong)_DAT_118160a8 >> 0x20);
    }
    if (_DAT_1182d57c < 0.0) {
     _DAT_1182d57c = 0.0;
    }
   }
   _DAT_1182d580 = _DAT_1182d57c;
  }
  else {
   _DAT_1182d580 = 0.0;
   DAT_1182d584 = 0.0;
   DAT_1182d594 = 0.0;
  }
  _DAT_1182d590 = DAT_1182d524 * 0.005 + _DAT_1182d590 * 0.995;
  if (_DAT_1182d590 <= _DAT_1182d580) {
   _DAT_1182d578 = _DAT_1182d580;
  }
  else {
   _DAT_1182d578 = _DAT_1182d590;
  }
  _DAT_1182d588 = _DAT_1182d578 + _DAT_1182d588;
  if (_DAT_1182d58c < 8) {
   _DAT_1182d58c = _DAT_1182d58c + 1;
  }
  else {
   iVar6 = (int)(_DAT_1182d588 * 0.3375 * 4096.0);
   if (0x3ff < iVar6) {
    iVar6 = 0x3ff;
   }
   uVar1 = (ushort)iVar6 & 0x3ff;
   DAT_11816080._2_2_ = DAT_11816080._2_2_ & 0xfc00 | uVar1;
   DAT_11816098._2_2_ = uVar1 | DAT_11816098._2_2_ & 0xfc00;
   _DAT_1182d58c = 0;
   _DAT_1182d588 = 0.0;
  }
  _DAT_1182d57c = _DAT_1182d580;
  _DAT_1182d57c = sub_11815100(10.0,-_DAT_1182d578 * 30.0);
  fVar5 = _DAT_1182d57c * _DAT_1182d57c * DAT_1182d514;
 }
 return fVar5;
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* 0x1180C230-0x1180C330: C above is right here: copies five tables of 4 floats to the stack and selects the path. */
/* 0x1180C334-0x1180C418: C above is right here, no old-value problem. The listed pair 0x1180C3E8 / 0x1180C3EC is
 "if (!A0) A6 = A30 + A6; if (A0) A6 = B8 + A6": only one of them runs, both read the same old A6.
 The pairs at 0x1180C380 / 0x1180C384, 0x1180C3A4 / 0x1180C3A8 and 0x1180C40C / 0x1180C410 work the same way.
 Clean form: level detector over 4 samples, power of two successive samples (12 kHz IF at
 48 kHz: 90 degrees apart, so the sum is the squared amplitude). */
static const float up[4]   = { 1.0f, 0.02f, 0.5f, 0.5f };   /* 0x11822D68, power above level */
static const float down[4] = { 1.0f, 0.02f, 0.1f, 0.1f };   /* 0x11822DA8, power below or equal */
int k = dword_1182D540 + ((flags & 0xA0) ? 2 : 0);          /* flags = *(uint32_t *)0x11816000, bits 5 and 7 */
float level = flt_1182D584, last = flt_1182D594;            /* last = x[3]^2 of the previous call */
for (i = 0; i < 4; i++) {
  float sq = x[i] * x[i];
  float p  = last + sq;
  level += (p > level ? up[k] : down[k]) * (p - level);
  last = sq;
}
flt_1182D594 = last;
flt_1182D584 = level;
/* 0x1180C41C-0x1180C6D4: C above is right here (thresholds, attack, hang, release, S-meter, gain).
 All late results are waited for. The line "_DAT_1182d57c = _DAT_1182d580" has no store of its own: both hold the
 same value there. Table 0x11822D28 = threshold (0.14), 0x11822DD8 = attack limit { 2, 1, 5, 5 },
 0x11822E18 = attack factor { 0.004, 0.0003, 0.005, 0.005 }. Result:
 g = powf(10.0f, -30.0f * max(control, floor)); return g * g * flt_1182D514; */

/* @@ 0x1180C6D8 sub_1180C6D8 | 988B | ghidra | callers(1): sub_1180DAC0 */
/* WARNING: C6000 same-packet hazard at 1180c904: an instruction reads a register before an earlier
 write to it takes effect, in its execute packet or while a late result is in flight, so this C
 may be wrong (issues #71, #152) */
void sub_1180C6D8(float *param_1,float *param_2)
{
 float fVar1;
 ushort uVar2;
 uint uVar3;
 float fVar4;
 float *pfVar5;
 short *psVar6;
 int iVar7;
 ulonglong uVar8;
 ushort *puVar9;
 float fVar10;
 float fVar11;
 if (DAT_1182d6bc == 0) {
  DAT_1182d6bc = 1;
  DAT_11816e78 = 0;
  DAT_11816e84 = 0;
  DAT_11816e7c = 0x3f800000;
  DAT_11816e90 = 50000;
  DAT_11816e88 = 0xfffffffffffe7960;
  DAT_11816e7a = 0;
 }
 if (DAT_1182d6d4 != '\0') {
  c6000_sploopd(1,0);
  DAT_11816ea0 = 0;
  c6000_spkernel(0x20);
  sub_118004D8(&DAT_11816e78,(int *)&PTR_DAT_11816e68);
  DAT_1182d6d4 = '\0';
 }
 uVar3 = (_LAB_11816020 & 0xffff) >> 8;
 if (DAT_1182d6cc != uVar3) {
  fVar4 = (float)uVar3;
  DAT_1182d6d0 = fVar4;
  uVar3 = sub_11815C80((uint)fVar4,(uint)DAT_1182d6cc);
  DAT_1182d6cc = (byte)uVar3;
  DAT_1182d6c8 = fVar4 * 7.058824;
 }
 fVar4 = DAT_1182d6c8;
 if (DAT_1182d6c0 == 0) {
  DAT_1182d6c0 = 1;
  DAT_1182d6dc = DAT_1182d6c8;
 }
 if (DAT_1182d6c4 == 0) {
  DAT_1182d6c4 = 1;
  DAT_1182d6e0 = DAT_1182d6c8;
 }
 fVar10 = 0.0;
 iVar7 = 4;
 psVar6 = &DAT_11816e78;
 if (_LAB_11816000 << 0x1a < 0) {
  do {
   pfVar5 = param_1 + 1;
   fVar4 = sub_1180082C(psVar6,ABS(*param_1));
   *param_2 = fVar10;
   iVar7 = iVar7 + -1;
   param_1 = pfVar5;
   param_2 = param_2 + 1;
  } while (iVar7 != 0);
  _DAT_1182d6e8 = (float)((int)_DAT_1182d6e8 + 1);
  _DAT_1182d6e4 = fVar10;
  if (8 < (int)_DAT_1182d6e8) {
   fVar4 = sub_11814F80(fVar4 * (float)((_LAB_11816020 & 0xffff) >> 8));
   fVar4 = fVar4 * 0.086 + 0.21828;
   if (fVar4 < DAT_1182d524 * 5.4) {
    fVar4 = DAT_1182d524 * 5.4;
   }
   fVar4 = fVar4 * 0.5625 * 4096.0;
   if (fVar4 < fVar10) {
    fVar4 = fVar10;
   }
   if (1023.0 < fVar4) {
    fVar4 = 1023.0;
   }
   iVar7 = (int)fVar4;
   if (0x3ff < iVar7) {
    iVar7 = 0x3ff;
   }
   uVar8 = CONCAT44(0x11816082,iVar7) & 0xffffffff000003ff;
   uVar2 = (ushort)uVar8;
   puVar9 = (ushort *)(uVar8 >> 0x20);
   *puVar9 = uVar2 | DAT_11816080._2_2_ & 0xfc00;
   puVar9[0xc] = DAT_11816098._2_2_ & 0xfc00 | uVar2;
   _DAT_1182d6e4 = fVar10;
   _DAT_1182d6e8 = fVar10;
  }
 }
 else {
  fVar10 = (DAT_1182d6dc - DAT_1182d6e0) * 0.25;
  iVar7 = 2;
  pfVar5 = (float *)&DAT_11816f00;
  while( true ) {
   *pfVar5 = DAT_1182d6e0 * *(float *)((int)&DAT_11816ea0 + DAT_1182d6d8 * 4) * DAT_1182d6e0;
   fVar11 = *param_1;
   if ((iVar7 == 0) || (iVar7 < 0)) break;
   iVar7 = iVar7 + -1;
   pfVar5 = pfVar5 + 1;
   param_1 = param_1 + 1;
  }
  fVar1 = fVar10 + DAT_1182d6e0;
  *(float *)((int)&DAT_11816ea0 + DAT_1182d6d8 * 4) = fVar11 * 0.9447619;
  iVar7 = DAT_1182d6d8 + 1;
  *param_2 = fVar11 * 0.9447619;
  if (0x17 < iVar7) {
   iVar7 = 0;
  }
  pfVar5[1] = fVar1 * *(float *)((int)&DAT_11816ea0 + iVar7 * 4) * fVar1;
  fVar11 = param_1[1] * 0.9447619;
  DAT_1182d6e0 = fVar10 + fVar1;
  *(float *)((int)&DAT_11816ea0 + iVar7 * 4) = fVar11;
  DAT_1182d6d8 = iVar7 + 1;
  param_2[1] = fVar11;
  if (0x17 < DAT_1182d6d8) {
   DAT_1182d6d8 = 0;
  }
  fVar10 = sub_1180C230((undefined8 *)&DAT_11816f00);
  DAT_1182d6dc = fVar4 * fVar10;
 }
 return;
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* 0x1180C6D8-0x1180C754: C above is right here (static filter object 0x11816E78). */
/* 0x1180C76C-0x1180C778: SPLOOPD ii = 1, ILC = 8, so 8 + 4 = 12 passes of 8 bytes. A3 = 0x11816EA0, A5:A4 = 0.
 Wrong above: only the first pass is shown. */
float *delay = (float *)0x11816EA0;             /* 24 samples, ends at 0x11816EFF */
for (i = 0; i < 24; i++)
  delay[i] = 0.0f;
/* 0x1180C780-0x1180C85A: C above is right here. if_gain (0x1182D6C8) = level byte * 7.058824 (1800 / 255). */
/* 0x1180C860-0x1180C948: gain and delay line, 4 samples. BDEC loop with a kernel of 17 cycles, 3 passes (A0 = 2, 1, 0); the
 fourth sample is the straight copy 0x1180C900-0x1180C948. Interrupts are off (DINT 0x1180C898, RINT 0x1180C940).
 Registers: B18 = in, B9 = out, B17 = 0x11816F00, B5 = delay line, B7 = index, B6 = gain, B8 = step,
 B16 = 0.9447619 (0x3F71DBEA). B19 carries three values in turn, always read in the cycle in which
 the older result arrives:
  in[i] (loaded in the pass before)      -> 0x1180C8C4 MPYSP -> stored at 0x1180C8D0 (level buffer)
  delay[index] (0x1180C8B8)              -> 0x1180C8CC MPYSP -> 0x1180C8E0 MPYSP -> stored at 0x1180C8F4 (out)
  in[i] (loaded again at 0x1180C8D4)     -> stored at 0x1180C8EC (delay line)
 Wrong above: gain squared, the delayed sample goes to the level buffer, the new sample to the output. */
float target = flt_1182D6DC, gain = flt_1182D6E0;
float step   = (float)((double)(target - gain) * 0.25);
float *level = (float *)0x11816F00;
int   index  = dword_1182D6D8;
for (i = 0; i < 4; i++) {
  level[i] = gain * in[i];                            /* not delayed, for the detector */
  out[i]   = 0.9447619f * (delay[index] * gain);      /* sample from 24 samples ago */
  delay[index] = in[i];
  gain += step;
  if (++index >= 24)
    index = 0;
}
flt_1182D6E0   = gain;                                  /* = target, apart from rounding */
dword_1182D6D8 = index;
/* 0x1180C950-0x1180C960: C above is right here */
flt_1182D6DC = if_gain * digital_agc_loop(level);       /* 0x1180C230, gain for the end of the next block */
return;
/* 0x1180C964-0x1180CAA4: C above is right here (flag 5): 4 x filter_process(0x11816E78, |in[i]|), out[i] = 0, and
 every 9th call the S-meter value from log10f of the last filter result. dword_1182D6E8 is an integer counter. */

/* @@ 0x1180CAB4 sub_1180CAB4 | 1156B | ghidra | callers(1): sub_1180DAC0 */
void sub_1180CAB4(float *param_1)
{
 bool bVar1;
 float fVar2;
 uint uVar3;
 float fVar4;
 float fVar5;
 float fVar6;
 float *pfVar7;
 float *pfVar8;
 int iVar9;
 ulonglong uVar10;
 undefined8 uStack_60;
 undefined8 uStack_58;
 undefined8 uStack_50;
 undefined8 uStack_48;
 float fStack_40;
 int iStack_3c;
 if (DAT_1182d5f0 == 0) {
  DAT_1182d5f0 = 1;
  DAT_11816180 = 0;
  DAT_1181618c = 0;
  DAT_11816184 = 0x3f800000;
  DAT_11816198 = 50000;
  DAT_11816190 = 0xfffffffffffe7960;
  DAT_11816182 = 0;
 }
 if (DAT_1182d5f4 == 0) {
  DAT_1182d5f4 = 1;
  sub_118003C0((uint *)&DAT_118161a8,(uint *)0x1);
 }
 if (DAT_1182d5f8 == 0) {
  DAT_1182d5f8 = 1;
  sub_118003C0((uint *)&DAT_118161d0,(uint *)0x1);
 }
 if (DAT_1182d5fc == 0) {
  DAT_1182d5fc = 1;
  sub_118003C0((uint *)&DAT_118161f8,(uint *)0x1);
 }
 uStack_58 = DAT_11822e10;
 uStack_60 = DAT_11822e08;
 uStack_48 = DAT_11822e40;
 uStack_50 = DAT_11822e38;
 uVar3 = (_LAB_11816010 & 0xffff) >> 8;
 if (uVar3 == 2) {
  fStack_40 = 1.0;
 }
 else {
  if (uVar3 != 3) {
   return;
  }
  fStack_40 = -1.0;
 }
 if (DAT_1182d610 != '\0') {
  sub_118004D8(&DAT_11816180,(int *)&PTR_DAT_11816174);
  sub_118004D8((short *)&DAT_118161a8,(int *)&PTR_DAT_11816174);
  sub_118004D8((short *)&DAT_118161d0,(int *)&PTR_DAT_1181615c);
  sub_118004D8((short *)&DAT_118161f8,(int *)&PTR_DAT_11816168);
  DAT_1182d610 = '\0';
 }
 _DAT_1182d5e8 = (float)(DAT_1181604c & 0x7f) * 5.0 + 300.0;
 iStack_3c = 4;
 pfVar7 = (float *)&uStack_50;
 pfVar8 = (float *)&uStack_60;
 do {
  _DAT_1182d600 = sub_1180082C(&DAT_11816180,*param_1 * *pfVar8);
  _DAT_1182d604 = sub_1180082C((short *)&DAT_118161a8,*param_1 * *pfVar7);
  fVar5 = _DAT_1182d604 * _DAT_1182d604 + _DAT_1182d600 * _DAT_1182d600;
  fVar4 = sub_11815BE0(_DAT_1182d600 * _DAT_1182d600,fVar5);
  fVar2 = _DAT_1182d604;
  fVar6 = _DAT_1182d600;
  if (fVar5 < 0.0001) {
   fVar5 = 0.0001;
  }
  fVar5 = sub_11815DE0(_DAT_1182d600 * _DAT_1182d60c - _DAT_1182d604 * _DAT_1182d608,fVar5);
  _DAT_1182d608 = fVar6;
  _DAT_1182d60c = fVar2;
  if (fVar5 < -0.9) {
   fVar5 = -0.9;
  }
  if (0.9 < fVar5) {
   fVar5 = 0.9;
  }
  fVar5 = sub_1180082C((short *)&DAT_118161d0,fVar5);
  fVar5 = fVar5 * fStack_40 * 7662.8354 - _DAT_1182d5e8;
  fVar4 = ABS(fVar4);
  fVar6 = sub_1180082C((short *)&DAT_118161f8,fVar4);
  bVar1 = iStack_3c != 1;
  iStack_3c = iStack_3c + -1;
  pfVar7 = pfVar7 + 1;
  pfVar8 = pfVar8 + 1;
  param_1 = param_1 + 1;
 } while (bVar1);
 if (_DAT_1182d5d8 < fVar4) {
  _DAT_1182d5e4 = fVar5;
 }
 if (ABS(_DAT_1182d5e4) <= 511.0) {
  _DAT_1182d5e0 = (uint)(_DAT_1182d5dc < fVar6);
 }
 uVar3 = (uint)(_DAT_1182d5dc < fVar6);
 fVar5 = _DAT_1182d5e4;
 if (ABS(_DAT_1182d5e4) > 511.0) {
  _DAT_1182d5e0 = 0;
  fVar5 = 511.0;
  uVar3 = 0;
 }
 iVar9 = (int)fVar5;
 if (iVar9 < 0) {
  iVar9 = iVar9 + 0x400;
 }
 uVar10 = (ulonglong)CONCAT14(DAT_11816090._1_1_,iVar9) & 0x7fffffffff;
 DAT_11816090._4_4_ = DAT_11816090._4_4_ + 1;
 DAT_11816090._0_2_ =
   ((byte)((byte)(uVar3 << 7) | (byte)(uVar10 >> 0x20)) & 0xfc) << 8 | (ushort)uVar10 & 0x3ff;
 return;
}

/* @@ 0x1180CF38 sub_1180CF38 | 664B | ghidra | callers(1): sub_1180DAC0 */
void sub_1180CF38(float param_1)
{
 bool bVar1;
 bool bVar2;
 uint uVar3;
 float fVar4;
 if (DAT_1182da38 == 0) {
  DAT_1182da38 = 1;
  DAT_1181c4c8 = 0;
  DAT_1181c4d4 = 0;
  DAT_1181c4cc = 0x3f800000;
  DAT_1181c4e0 = 50000;
  DAT_1181c4d8 = 0xfffffffffffe7960;
  DAT_1181c4ca = 0;
 }
 if (DAT_1182da44 != '\0') {
  sub_118004D8(&DAT_1181c4c8,(int *)&PTR_DAT_1181c4b8);
  DAT_1182da44 = '\0';
  DAT_1182da18 = 0;
  DAT_1182da1c = 0.0;
  DAT_1182da24 = 0.27;
  DAT_1182da28 = 0.0;
  DAT_1182da2c = 0.0006;
  DAT_1182da30 = 0.00015;
  DAT_1182da20 = 1.0;
 }
 uVar3 = _LAB_11816004 & 4;
 if (uVar3 != 0) {
  bVar1 = DAT_1182da20 * DAT_1182da1c < DAT_1182d6ac;
  bVar2 = DAT_1182d6ac <= DAT_1182da20 * param_1 * 0.3;
  if (!bVar2 || !bVar1) {
   DAT_1182da18 = 0;
  }
  fVar4 = 0.0;
  if (bVar2 && bVar1) {
   fVar4 = 1.0;
   DAT_1182da18 = 0x3f800000;
   DAT_1182da20 = -DAT_1182da20;
  }
  DAT_1182da1c = param_1 * 0.3;
  DAT_1182da40 = sub_1180082C(&DAT_1181c4c8,fVar4);
  fVar4 = DAT_1182da40;
  if ((double)DAT_1182da40 < (double)((longlong)(int)uVar3 - (longlong)(int)uVar3 & 0xffffffffff))
  {
   fVar4 = -DAT_1182da40;
  }
  if (DAT_1182da24 < fVar4) {
   fVar4 = DAT_1182da2c * (1.0 - DAT_1182da28);
   DAT_1182da3c = 0x3d4ccccd;
   DAT_1182da24 = 0.05;
  }
  else {
   fVar4 = DAT_1182da30 * -DAT_1182da28;
   DAT_1182da24 = 0.27;
   DAT_1182da3c = 0x3e8a3d71;
  }
  DAT_1182da28 = DAT_1182da28 + fVar4;
  if (0.5 <= DAT_1182da28) {
   DAT_11816078._1_1_ = DAT_11816078._1_1_ | 0x20;
  }
  else {
   DAT_11816078._1_1_ = DAT_11816078._1_1_ & 0xdf;
  }
 }
 return;
}

/* @@ 0x1180D1D0 sub_1180D1D0 | 1652B | ghidra | callers(0):  */
/* WARNING: C6000 same-packet hazard at 1180d5f4, 1180d5f8: an instruction reads a register before
 an earlier write to it takes effect, in its execute packet or while a late result is in flight,
 so this C may be wrong (issues #71, #152) */
float sub_1180D1D0(float param_1)
{
 float fVar1;
 uint uVar2;
 uint uVar3;
 float fVar4;
 float fVar5;
 uVar3 = DAT_1182d778;
 uVar2 = DAT_1182d774;
 if (DAT_1182d74a != '\0') {
  if (DAT_1182d74a == '\x01') {
   fVar4 = *(float *)((int)&DAT_11818140 + DAT_1182d778 * 4);
   *(float *)((int)&DAT_11818140 + DAT_1182d778 * 4) = param_1;
   DAT_1182d75c = param_1;
   DAT_1182d778 = sub_11815960(uVar3 + 1,uVar2);
   c6000_sploopd(1,0);
   c6000_spmask(8);
   c6000_spkernel(0x18);
   DAT_118180c0._0_4_ = DAT_118180c0._4_4_;
   c6000_sploopd(4,0);
   c6000_spmask(3);
   c6000_spmask(3);
   c6000_spmask(3);
   fVar1 = (float)uRam11818048 * (float)uRam118180c8 + (float)uRam11818048 * (float)uRam118180c8;
   fVar5 = (float)((ulonglong)uRam118180c8 >> 0x20) * (float)((ulonglong)uRam11818048 >> 0x20) +
       0.0;
   c6000_spkernel(0x23);
   DAT_1182d760 = fVar1 + 0.0 + fVar5 + 0.0 + fVar1 + fVar5;
   DAT_1182d754 = DAT_1182d75c - DAT_1182d760;
   DAT_1182d758 = DAT_1182d754 * DAT_1182d768;
   c6000_sploopd(5,0);
   c6000_spmask(1);
   c6000_spmask(3);
   DAT_11818040._0_4_ = DAT_1182d758 * DAT_118180c0._4_4_ + DAT_1182d770 * (float)DAT_11818040;
   fVar1 = DAT_1182d770 * DAT_11818040._4_4_ + DAT_1182d758 * fVar4;
   DAT_11818040._4_4_ = -0.0;
   if (fVar1 <= DAT_1182d770) {
    DAT_11818040._4_4_ = fVar1;
   }
   if (fVar1 > DAT_1182d770) {
    DAT_11818040._4_4_ = DAT_1182d770;
   }
   if ((float)DAT_11818040 <= DAT_1182d770) {
   }
   else {
    DAT_11818040._0_4_ = DAT_1182d770;
   }
   if ((float)DAT_11818040 < -DAT_1182d770) {
    DAT_11818040._0_4_ = -DAT_1182d770;
   }
   if (DAT_11818040._4_4_ < -DAT_1182d770) {
    DAT_11818040._4_4_ = -DAT_1182d770;
   }
   c6000_spkernel(9);
   c6000_sploopd(5,0);
   c6000_spmask(1);
   c6000_spmask(3);
   fRam11818088 = DAT_1182d758 * (float)uRam11818108 + DAT_1182d770 * fRam11818088;
   fVar1 = DAT_1182d770 * fRam1181808c + DAT_1182d758 * (float)((ulonglong)uRam11818108 >> 0x20);
   fRam1181808c = -0.0;
   if (fVar1 <= DAT_1182d770) {
    fRam1181808c = fVar1;
   }
   if (fVar1 > DAT_1182d770) {
    fRam1181808c = DAT_1182d770;
   }
   if (fRam11818088 <= DAT_1182d770) {
   }
   else {
    fRam11818088 = DAT_1182d770;
   }
   if (fRam11818088 < -DAT_1182d770) {
    fRam11818088 = -DAT_1182d770;
   }
   if (fRam1181808c < -DAT_1182d770) {
    fRam1181808c = -DAT_1182d770;
   }
   c6000_spkernel(9);
   param_1 = DAT_1182d754;
   if (DAT_1182d74c != 0) {
    param_1 = DAT_1182d764 * DAT_1182d754 + DAT_1182d760;
   }
   DAT_118180c0._4_4_ = fVar4;
  }
  else if (-1 < _LAB_11816000 << 0x19) {
   fVar4 = *(float *)((int)&DAT_11818360 + DAT_1182d780 * 4);
   *(float *)((int)&DAT_11818360 + DAT_1182d780 * 4) = param_1;
   DAT_1182d780 = DAT_1182d780 + 1 & 0x1f;
   c6000_sploopd(1,0);
   c6000_spmask(2);
   c6000_spkernel(0x18);
   DAT_118182e0 = DAT_118182e4;
   c6000_sploopd(4,0);
   c6000_spmask(1);
   c6000_spkernel(0x22);
   DAT_1182d75c = param_1 - (DAT_118182e4 * DAT_11818220 + 0.0);
   c6000_sploopd(6,0);
   c6000_spmask(4);
   c6000_spmask(4);
   c6000_spmask(4);
   c6000_spmask(4);
   fVar1 = DAT_1182d75c * 0.05 * DAT_118182e4 + DAT_11818220 * 0.999995;
   c6000_spmask(8);
   c6000_spmask(8);
   c6000_spmask(9);
   c6000_spmask(1);
   c6000_spmask(8);
   fVar5 = 0.999995;
   c6000_spmask(4);
   if (fVar1 <= 0.999995) {
    fVar5 = fVar1;
   }
   c6000_spmask(4);
   DAT_11818220 = -0.999995;
   c6000_spmask(2);
   if (-0.999995 <= fVar5) {
    DAT_11818220 = fVar5;
   }
   c6000_spkernel(0x2d);
   fVar5 = *(float *)((int)&DAT_11818340 + DAT_1182d77c * 4);
   DAT_118182e4 = fVar4;
   DAT_1182d754 = DAT_1182d75c;
   *(float *)((int)&DAT_11818340 + DAT_1182d77c * 4) = DAT_1182d75c;
   DAT_1182d77c = DAT_1182d77c + 1 & 7;
   c6000_sploopd(1,0);
   c6000_spmask(2);
   c6000_spkernel(0x18);
   DAT_11818280._0_4_ = DAT_11818280._4_4_;
   c6000_sploopd(4,0);
   c6000_spmask(1);
   c6000_spkernel(0x22);
   DAT_1182d760 = DAT_11818280._4_4_ * (float)DAT_118181c0 + 0.0;
   DAT_1182d754 = DAT_1182d754 - DAT_1182d760;
   DAT_1182d758 = DAT_1182d754 * DAT_1182d768;
   c6000_sploopd(6,0);
   c6000_spmask(8);
   c6000_spmask(4);
   c6000_spmask(5);
   fVar1 = DAT_1182d758 * DAT_11818280._4_4_ + (float)DAT_118181c0 * 0.99995;
   c6000_spmask(8);
   c6000_spmask(8);
   c6000_spmask(1);
   c6000_spmask(1);
   c6000_spmask(8);
   c6000_spmask(0x21);
   c6000_spmask(8);
   DAT_118181c0._0_4_ = 1.31722e-43;
   if (fVar1 <= 0.99995) {
    DAT_118181c0._0_4_ = fVar1;
   }
   if (fVar1 > 0.99995) {
    DAT_118181c0._0_4_ = 0.99995;
   }
   c6000_spmask(2);
   if ((float)DAT_118181c0 < -0.99995) {
    DAT_118181c0._0_4_ = -0.99995;
   }
   c6000_spkernel(0x2d);
   param_1 = DAT_1182d760 + DAT_1182d764 * DAT_1182d754;
   DAT_11818280._4_4_ = fVar5;
  }
 }
 return param_1;
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* float nr_anf_process(float x). mode = byte_1182D74A: 0 off, 1 one filter, 2 two filters in series.
 Not normalised: the step is a constant, there is no division by the signal power.
 mix = 0x1182D764, step = 0x1182D768, leak = 0x1182D770, len = 0x1182D774. */
/* 0x1180D1D0-0x1180D20C: C above is right here */
if (mode == 0)
  return x;
if (mode != 1) {
  if (*(uint32_t *)0x11816000 & 0x40)                 /* manual notch on */
    return x;
  /* ---- mode 2, first filter: auto notch, 23 taps, delay 32 ---- */
  /* 0x1180D210-0x1180D234: C above is right here */
  float *ring1 = (float *)0x11818360;                 /* 32 */
  float d = ring1[idx1];                              /* idx1 = 0x1182D780 */
  ring1[idx1] = x;
  flt_1182D75C = x;
  idx1 = (idx1 + 1) & 31;
  /* 0x1180D238-0x1180D268: shift of the history. SPLOOPD ii = 1, ILC = 18, so 18 + 4 = 22 passes. A4 = read, B5 = write.
   Wrong above: only one word is moved, and the new sample goes to word 1 instead of word 22. */
  float *h1 = (float *)0x118182E0, *w1 = (float *)0x11818220;
  for (i = 0; i < 22; i++)
    h1[i] = h1[i + 1];
  h1[22] = d;
  /* 0x1180D288-0x1180D2AC: prediction. SPLOOPD ii = 4, ILC = 22, so 22 + 1 = 23 passes. A6 = history, B4 = weights,
   A5 = sum. Wrong above: only the first tap is shown. */
  float y1 = 0.0f;
  for (i = 0; i < 23; i++)
    y1 += w1[i] * h1[i];
  flt_1182D760 = y1;
  /* 0x1180D2B0-0x1180D2E4: C above is right here */
  float e1 = x - y1;
  flt_1182D754 = e1;
  float g1 = (float)((double)e1 * 0.05);
  flt_1182D758 = g1;
  /* 0x1180D2EE-0x1180D3B4: weight update. SPLOOPD ii = 6, ILC = 22, so 23 passes; body 41 cycles.
   Registers: A3 / A20 = weights read / write, B6 = history, B18 = g1 (loaded again in each pass),
   A9:A8 = 0.999995 (double), limits B5 / A4 = +-0.999995f. B21:B20 = -0.999995 (IDA prints B4 for B20 at
   0x1180D396, high register set). Wrong above: only the first weight is updated. */
  for (i = 0; i < 23; i++) {
    float w = (float)((double)w1[i] * 0.999995 + (double)(g1 * h1[i]));
    if (w > 0.999995f)  w = 0.999995f;
    if (w < -0.999995f) w = -0.999995f;
    w1[i] = w;
  }
  /* ---- mode 2, second filter: noise reduction, 23 taps, delay 8 ---- */
  /* 0x1180D3B8-0x1180D3E0: C above is right here */
  float *ring2 = (float *)0x11818340;                 /* 8 */
  d = ring2[idx2];                                    /* idx2 = 0x1182D77C */
  ring2[idx2] = e1;
  flt_1182D75C = e1;
  idx2 = (idx2 + 1) & 7;
  /* 0x1180D3E4-0x1180D410: shift, SPLOOPD ii = 1, ILC = 18, so 22 passes. Wrong above: as in the first filter. */
  float *h2 = (float *)0x11818280, *w2 = (float *)0x118181C0;
  for (i = 0; i < 22; i++)
    h2[i] = h2[i + 1];
  h2[22] = d;
  /* 0x1180D42C-0x1180D450: prediction, SPLOOPD ii = 4, ILC = 22, so 23 passes. Wrong above: only the first tap. */
  float y2 = 0.0f;
  for (i = 0; i < 23; i++)
    y2 += w2[i] * h2[i];
  flt_1182D760 = y2;
  /* 0x1180D454-0x1180D474: C above is right here */
  float e2 = e1 - y2;
  flt_1182D754 = e2;
  float g2 = e2 * step;
  flt_1182D758 = g2;
  /* 0x1180D484-0x1180D544: weight update, SPLOOPD ii = 6, ILC = 22, so 23 passes; same code, other constants. The
   constants are made from those of the first filter by subtracting 94 (B4) from the upper words:
   0x3FEFFFF5 - 94 = 0x3FEFFF97. The value 1.31722e-43 in the C above is this 94, left in B4; it never reaches
   a weight. Wrong above: only the first weight is updated. */
  for (i = 0; i < 23; i++) {
    float w = (float)((double)w2[i] * 0.99995 + (double)(g2 * h2[i]));
    if (w > 0.99995f)  w = 0.99995f;
    if (w < -0.99995f) w = -0.99995f;
    w2[i] = w;
  }
  /* 0x1180D548-0x1180D560: C above is right here */
  return y2 + mix * e2;
}
/* ---- mode 1: one filter, 32 taps, delay len (8 or 32) ---- */
/* 0x1180D564-0x1180D588: C above is right here */
float *ring = (float *)0x11818140;                      /* 32 */
float d = ring[idx];                                    /* idx = 0x1182D778 */
ring[idx] = x;
flt_1182D75C = x;
idx = (idx + 1) % len;                                  /* remu, 0x11815960 */
/* 0x1180D58C-0x1180D5B2: shift of the history. SPLOOPD ii = 1, ILC = 27, so 27 + 4 = 31 passes. A4 = read, B5 = write.
 Wrong above: only one word is moved, and the new sample goes to word 1 instead of word 31. */
float *h = (float *)0x118180C0, *w = (float *)0x11818040;
for (i = 0; i < 31; i++)
  h[i] = h[i + 1];
h[31] = d;
/* 0x1180D5D0-0x1180D65C: prediction. SPLOOPD ii = 4, ILC = 7, so 7 + 1 = 8 passes with 4 taps each; body 11 cycles.
 Registers: A8 / A3 = history (even / odd pairs), B8 / B9 = weights. Two loads in successive cycles use the same
 registers A5:A4 and B5:B4: the products at 0x1180D600 / 0x1180D604 use the first pair, those at 0x1180D60C / 0x1180D610 the
 second. B6 and A6 are used twice: the add in cycle 9 still reads the sum of the pass before (the new product
 arrives in cycle 10), the add in cycle 10 reads the new product.
 Sums: B6 = taps 4i, A6 = 4i+1, B7 = 4i+2, A7 = 4i+3.
 Wrong above: only the first pass is shown, with taps 2 and 3 counted twice. */
float s0 = 0, s1 = 0, s2 = 0, s3 = 0;
for (i = 0; i < 32; i += 4) {
  s0 += w[i]     * h[i];
  s1 += w[i + 1] * h[i + 1];
  s2 += w[i + 2] * h[i + 2];
  s3 += w[i + 3] * h[i + 3];
}
float y = ((s1 + s0) + s3) + s2;
flt_1182D760 = y;
/* 0x1180D660-0x1180D680: C above is right here */
float e = x - y;
flt_1182D754 = e;
float g = e * step;
flt_1182D758 = g;
/* 0x1180D690-0x1180D748: update of weights 0-17, SPLOOPD ii = 5, ILC = 8, so 8 + 1 = 9 passes with 2 weights each.
 0x1180D760-0x1180D80C: the same code for weights 18-31, ILC = 6, so 7 passes. Body 26 cycles.
 Registers: A5 = weights read, B7 / A8 = write (even / odd), B5 = history, A21:A20 = weights, B21:B20 = history,
 B17 = leak, B6 = g. B6 is loaded in each pass (0x1180D6C4, 0x1180D78C), but the first pass multiplies before the load
 arrives (0x1180D6D0, 0x1180D798): the old B6 is the same g, so there is no difference.
 A18 and B20 also carry second values (sign mask, leak); each read gets the right one. IDA prints B2 for B18 at
 0x1180D702, 0x1180D70C, 0x1180D7CA and 0x1180D7D4 (high register set).
 Wrong above: each loop shows only its first pass; the values -0.0 are the sign mask, not weights.
 Leakage and limit are the same variable: 0.99995 (noise reduction) or 0.999995 (notch). */
for (i = 0; i < 32; i++) {
  float v = g * h[i] + leak * w[i];
  if (v > leak)  v = leak;
  if (v < -leak) v = -leak;
  w[i] = v;
}
/* 0x1180D810-0x1180D836: C above is right here */
if (dword_1182D74C != 0)
  return y + mix * e;                                 /* noise reduction */
return e;                                               /* notch: prediction error */

/* @@ 0x1180D844 sub_1180D844 | 40B | ghidra | callers(1): sub_1180DAC0 */
void sub_1180D844(uint *param_1,uint *param_2)
{
 if ((param_1 != (uint *)0x0) || (param_1 = sub_118158C0(0x28,param_2), param_1 != (uint *)0x0)) {
  sub_118003C0(param_1,param_2);
 }
 return;
}

/* @@ 0x1180D86C sub_1180D86C | 296B | ghidra | callers(1): sub_1180D994 */
void sub_1180D86C(short *param_1,uint *param_2)
{
 uint uVar1;
 uint uVar2;
 uint *puStack_2c;
 float fStack_28;
 undefined2 uStack_24;
 uVar1 = *param_2;
 uVar2 = param_2[1];
 if (DAT_1182d88a != '\0') {
  DAT_11818a78 = sub_11815F80(0x20,param_2);
  DAT_1182d88a = '\0';
 }
 puStack_2c = DAT_11818a78;
 if (0x18 < uVar2) {
  uVar2 = 0;
 }
 if (0x18 < uVar1) {
  uVar1 = 0;
 }
 DAT_11818a80 = 2;
 DAT_11818a7c = (float)(&DAT_11821f80)[uVar1] * (float)(&DAT_11821f18)[uVar2];
 *(undefined8 *)DAT_11818a78 = (&DAT_11820e60)[uVar1 * 2];
 *(undefined8 *)(puStack_2c + 4) = (&DAT_11820cd0)[uVar2 * 2];
 *(undefined8 *)(puStack_2c + 2) = (&DAT_11820e68)[uVar1 * 2];
 *(undefined8 *)(puStack_2c + 6) = (&DAT_11820cd8)[uVar2 * 2];
 fStack_28 = (float)(&DAT_11821f18)[uVar2] * (float)(&DAT_11821f80)[uVar1];
 uStack_24 = 2;
 sub_118004D8(param_1,(int *)&puStack_2c);
 return;
}

/* @@ 0x1180D994 sub_1180D994 | 300B | ghidra | callers(1): sub_1180DAC0 */
void sub_1180D994(short *param_1,float param_2)
{
 undefined4 *puVar1;
 float *pfVar2;
 float fVar3;
 uint uVar4;
 float fVar5;
 uint in_A7;
 if ((_LAB_11816004 & 8) == 0) {
  uVar4 = (_LAB_11816024 & 0xff) >> 4;
  if (DAT_11818a84 == uVar4) {
   in_A7 = DAT_11818a88;
  }
  if (DAT_11818a84 != uVar4 || in_A7 != (_LAB_11816024 & 0xf)) {
   DAT_11818a84 = uVar4;
   DAT_11818a88 = _LAB_11816024 & 0xf;
   sub_11800AEC(param_1,&DAT_11818a84);
  }
  fVar3 = 100.0;
  pfVar2 = (float *)(*(int *)(param_1 + 0x12) + 8);
  fVar5 = *pfVar2;
  if (100.0 < fVar5) {
   fVar3 = 0.0;
   *pfVar2 = 0.0;
   pfVar2 = *(float **)(param_1 + 0x12);
  }
  if (100.0 < fVar5) {
   pfVar2[3] = fVar3;
  }
  sub_1180082C(param_1,param_2);
 }
 else {
  uVar4 = (DAT_11816050 & 0x3ff) >> 5;
  puVar1 = DAT_11818a8c;
  if (DAT_11818a90 != uVar4) {
   puVar1 = &DAT_11818a90;
  }
  if (DAT_11818a90 != uVar4 || puVar1 != (undefined4 *)(DAT_11816050 & 0x1f)) {
   DAT_11818a8c = (undefined4 *)(DAT_11816050 & 0x1f);
   DAT_11818a90 = uVar4;
   sub_1180D86C(param_1 + 0x14,(uint *)&DAT_11818a8c);
  }
  sub_1180082C(param_1 + 0x14,param_2);
 }
 return;
}

