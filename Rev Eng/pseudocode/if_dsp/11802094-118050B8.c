/* @@ 0x11802094 sub_11802094 | 824B | ghidra | callers(0):  */
void sub_11802094(undefined4 param_1,float *param_2,float *param_3,undefined4 param_4)
{
 bool bVar1;
 float fVar2;
 float *pfVar3;
 float *pfVar4;
 float *pfVar5;
 short *psVar6;
 short *psVar7;
 int iVar8;
 int iVar9;
 float *pfVar10;
 float *pfVar11;
 ulonglong uVar12;
 undefined8 uVar13;
 int aiStack_3c [2];
 undefined2 uStack_34;
 if (DAT_1182d9b8 == 0) {
  DAT_1182d9b8 = 1;
  sub_11815D80((uint *)&DAT_11819d40,4,0x28,sub_118003C0);
 }
 if (DAT_1182d9bc == 0) {
  DAT_1182d9bc = 1;
  sub_118003C0((uint *)&DAT_11819de0,(uint *)0x1);
 }
 uVar12 = CONCAT44(param_4,_LAB_11816010) & 0xffffffff00ff000f;
 iVar8 = (int)uVar12;
 if (DAT_1182d9b0 != iVar8) {
  sub_11801B14();
  DAT_1182d9b0 = iVar8;
 }
 if ((int)(uVar12 >> 0x20) != 0 || DAT_1182d9b4 != '\0') {
  if (0 < DAT_11819d08) {
   c6000_sploop(1,0);
   *DAT_11819d2c = 0;
   c6000_spkernel(0x20);
  }
  DAT_1182d9b4 = '\0';
  uVar13 = 0x611819b58;
  psVar6 = (short *)&DAT_11819d40;
  iVar8 = 4;
  do {
   aiStack_3c[1] = 0x3ecadaba;
   uStack_34 = (undefined2)((ulonglong)uVar13 >> 0x20);
   aiStack_3c[0] = (int)uVar13;
   sub_118004D8(psVar6,aiStack_3c);
   psVar6 = psVar6 + 0x14;
   uVar13 = CONCAT44((int)((ulonglong)uVar13 >> 0x20),(int)uVar13 + 0x60);
   bVar1 = iVar8 != 1;
   iVar8 = iVar8 + -1;
  } while (bVar1);
  sub_118004D8((short *)&DAT_11819de0,(int *)&PTR_DAT_11819cf8);
 }
 iVar8 = 4;
 pfVar3 = (float *)0x11819e08;
 iVar9 = 4;
 psVar7 = (short *)&DAT_11819d40;
 psVar6 = (short *)&DAT_11819d40;
 pfVar4 = (float *)0x11819e08;
 pfVar5 = (float *)0x11819e08;
 pfVar10 = (float *)&DAT_11819d30;
 pfVar11 = (float *)&DAT_11819d30;
 if ((int)(param_2 + -0x4606782) < 0x10 && 0x11819e08 - (int)param_2 < 0x10) {
  do {
   pfVar4 = param_2 + 1;
   pfVar10 = pfVar11 + 1;
   fVar2 = sub_1180082C(psVar7,*pfVar11 * *param_2);
   fVar2 = sub_1180082C((short *)&DAT_11819de0,fVar2);
   *pfVar5 = fVar2;
   psVar7 = psVar7 + 0x14;
   iVar9 = iVar9 + -1;
   param_2 = pfVar4;
   pfVar5 = pfVar5 + 1;
   pfVar11 = pfVar10;
  } while (iVar9 != 0);
 }
 else {
  do {
   pfVar5 = pfVar10 + 1;
   fVar2 = sub_1180082C(psVar6,*pfVar10 * *param_2);
   fVar2 = sub_1180082C((short *)&DAT_11819de0,fVar2);
   *pfVar4 = fVar2;
   iVar8 = iVar8 + -1;
   psVar6 = psVar6 + 0x14;
   pfVar4 = pfVar4 + 1;
   pfVar10 = pfVar5;
   param_2 = param_2 + 1;
  } while (iVar8 != 0);
 }
 sub_11801DEC(pfVar3,0x11819e18);
 iVar9 = 4;
 iVar8 = 4;
 psVar7 = &DAT_11819d08;
 psVar6 = &DAT_11819d08;
 pfVar4 = (float *)0x11819e18;
 if (0x11819e18 - (int)param_3 < 0x10 && (int)(param_3 + -0x4606786) < 0x10) {
  do {
   pfVar5 = pfVar4 + 1;
   fVar2 = sub_1180082C(psVar7,DAT_1182d8ac * (*pfVar4 + *pfVar4));
   *param_3 = fVar2;
   iVar9 = iVar9 + -1;
   pfVar4 = pfVar5;
   param_3 = param_3 + 1;
  } while (iVar9 != 0);
 }
 else {
  do {
   pfVar5 = pfVar4 + 1;
   fVar2 = sub_1180082C(psVar6,DAT_1182d8ac * (*pfVar4 + *pfVar4));
   *param_3 = fVar2;
   iVar8 = iVar8 + -1;
   pfVar4 = pfVar5;
   param_3 = param_3 + 1;
  } while (iVar8 != 0);
 }
 return;
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* 0x11802094-0x1180218C: C above is right here (static constructors, filter selection on change). */
/* 0x11802192-0x118021A0: clears the state of the sideband filter object 0x11819D08. SPLOOP ii = 1, ILC = n, so n passes
 of 8 bytes. Registers: A3 = state pointer, A5:A4 = 0.
 Wrong above: only the first doubleword is cleared. */
int    n = *(int16_t *)0x11819D08;
float *s = *(float **)0x11819D2C;
for (i = 0; i < n; i++) {                       /* skipped if n <= 0 */
  s[2 * i]     = 0.0f;
  s[2 * i + 1] = 0.0f;
}
/* 0x118021A2-0x1180221C: C above is right here. Descriptor on the stack: coefficients
 0x11819B58 + 96 * k, gain 0.3962 (0x3ECADABA), 6 biquads. */
for (k = 0; k < 4; k++) {
  struct { float *coef; float gain; int16_t sections; } d = { (float *)(0x11819B58 + 96 * k), 0.3962f, 6 };
  filter_load_iir((void *)(0x11819D40 + 40 * k), &d);     /* 0x118004D8 */
}
filter_load_iir((void *)0x11819DE0, (void *)0x11819CF8);
/* 0x11802220-0x118022EC: C above is right here: two equal loops, chosen by memory overlap of in and tmp.
 carrier = 0x11819D30, tmp = 0x11819E08. */
for (i = 0; i < 4; i++) {
  float y = filter_process((void *)(0x11819D40 + 40 * i), in[i] * carrier[i]);
  tmp[i]  = filter_process((void *)0x11819DE0, y);        /* one common notch filter */
}
speech_compressor(tmp, tmp + 4);                /* 0x11801DEC, output at 0x11819E18 */
/* 0x11802304-0x118023B0: C above is right here: two equal loops, chosen by memory overlap. In the first one IDA prints
 A4 / A5 for A20 / A21 (high register set). */
for (i = 0; i < 4; i++)
  out[i] = filter_process((void *)0x11819D08, flt_1182D8AC * (tmp[4 + i] + tmp[4 + i]));
return;

/* @@ 0x118023CC sub_118023CC | 452B | ghidra | callers(0):  */
float sub_118023CC(float param_1)
{
 int iVar1;
 float fVar2;
 float fVar3;
 if (DAT_1182d894 == 0) {
  DAT_1182d894 = 1;
  sub_118003C0((uint *)&DAT_11818c20,(uint *)0x1);
 }
 if (DAT_1182d898 == 0) {
  DAT_1182d898 = 1;
  sub_118003C0((uint *)&DAT_11818c48,(uint *)0x1);
 }
 if (DAT_1182d8a0 != '\0') {
  sub_118004D8((short *)&DAT_11818c20,(int *)&PTR_DAT_11818aa4);
  sub_118004D8((short *)&DAT_11818c48,(int *)&PTR_DAT_11818ab0);
  c6000_sploopd(1,0);
  _DAT_11818c70 = 0;
  c6000_spkernel(0x20);
  DAT_1182d8a0 = '\0';
 }
 iVar1 = (int)param_1;
 if (iVar1 == -0x80000000) {
  iVar1 = 0x7fffffff;
 }
 else if (iVar1 < 0) {
  iVar1 = -iVar1;
 }
 (&DAT_11818c70)[DAT_1182d89c] = (float)iVar1;
 DAT_1182d89c = (DAT_1182d89c -
        (DAT_1182d89c + ((uint)(DAT_1182d89c + 1 >> 2) >> 0x1d) + 1 & 0xfffffff8)) + 1;
 c6000_sploopd(2,0);
 c6000_spmask(1);
 c6000_spkernel(0x11);
 fVar2 = 0.0125;
 if (0.0125 < DAT_11818c70) {
  fVar2 = DAT_11818c70;
 }
 fVar2 = sub_11815DE0(0.0125,fVar2);
 fVar3 = param_1 * fVar2 * 32.0;
 fVar2 = sub_1180082C((short *)&DAT_11818c20,fVar3);
 fVar3 = sub_1180082C((short *)&DAT_11818c48,fVar3);
 fVar2 = (fVar3 + fVar2) * 0.0085;
 if (-1 < _LAB_11816028 << 0x18) {
  fVar2 = param_1 * 0.275;
 }
 return fVar2;
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* 0x11802492-0x118024A4: SPLOOPD ii = 1, ILC = 0, so 4 passes of 8 bytes: clears the level history
 (only when byte_1182D8A0 asks for the initialisation). Wrong above: one pass is shown. */
for (i = 0; i < 8; i++)
  level[i] = 0.0f;                    /* float level[8] at 0x11818C70 */
byte_1182D8A0 = 0;
/* 0x118024A8-0x118024E0: C above is right here (one ring entry, magnitude of the integer part of x). */
level[idx] = (float)abs((int)x);        /* idx = dword_1182D89C; saturating */
idx = (idx + 1) % 8;
/* 0x118024E4-0x11802514: SPLOOPD ii = 2, ILC = 6, so 8 passes: peak of the 8 levels with a floor. The start
 value is set in the first pass only (SPMASK). Registers: A4 = pointer, A5 = peak, A3 = level.
 Wrong above: only level[0] is compared. */
float peak = 0.0125f;
for (i = 0; i < 8; i++)
  if (peak < level[i])
    peak = level[i];
/* 0x11802516-0x1180258C: C above is right here: */
float v = x * (0.0125f / peak) * 32.0f;
float y = (filter_process(mark, v) + filter_process(space, v)) * 0.0085f;   /* 0x11818C20, 0x11818C48 */
if ((*(uint32_t *)0x11816028 & 0x80) == 0)
  y = x * 0.275f;                     /* filters off; they were still run */
return y;

/* @@ 0x11802590 sub_11802590 | 768B | ghidra | callers(0):  */
float sub_11802590(undefined4 param_1,float *param_2)
{
 bool bVar1;
 float fVar2;
 float *pfVar3;
 ulonglong uVar4;
 float fVar5;
 int iVar6;
 float local_40 [6];
 if (DAT_1182d7b0 == 0) {
  DAT_1182d7b0 = 1;
  sub_118003C0((uint *)&DAT_118184d8,(uint *)0x1);
 }
 if (DAT_1182d7b4 == 0) {
  DAT_1182d7b4 = 1;
  sub_118003C0((uint *)&DAT_11818500,(uint *)0x1);
 }
 if (DAT_1182d7b8 == 0) {
  DAT_1182d7b8 = 1;
  sub_118003C0((uint *)&DAT_11818528,(uint *)0x1);
 }
 if (DAT_1182d7bc == 0) {
  DAT_1182d7bc = 1;
  DAT_11818550 = 0;
  DAT_1181855c = 0;
  DAT_11818554 = 0x3f800000;
  DAT_11818568 = 50000;
  DAT_11818560 = 0xfffffffffffe7960;
  DAT_11818552 = 0;
 }
 if (DAT_1182d7c0 != '\0') {
  sub_118004D8((short *)&DAT_118184d8,(int *)&PTR_DAT_118184b0);
  sub_118004D8((short *)&DAT_11818500,(int *)&PTR_DAT_118184b0);
  sub_118004D8((short *)&DAT_11818528,(int *)&PTR_DAT_118184bc);
  sub_118004D8(&DAT_11818550,(int *)&PTR_DAT_118184c8);
  DAT_1182d7c0 = '\0';
 }
 iVar6 = 4;
 pfVar3 = local_40;
 do {
  fVar5 = local_40[DAT_1182d7c4 + -4] * *param_2 * 0.25;
  fVar2 = sub_1180082C((short *)&DAT_118184d8,local_40[DAT_1182d7c4 + -8] * *param_2 * 0.25);
  fVar5 = sub_1180082C((short *)&DAT_11818500,fVar5);
  uVar4 = CONCAT44(fVar5,DAT_1182d7c4 + 1) & 0xffffffff00000003;
  DAT_1182d7c4 = (int)uVar4;
  fVar5 = (float)(uVar4 >> 0x20);
  fVar2 = sub_11815BE0(fVar2 * fVar2,fVar2 * fVar2 + fVar5 * fVar5);
  fVar2 = sub_1180082C((short *)&DAT_11818528,fVar2 * 0.9);
  if ((_LAB_11816000 >> 8 & (uint)(0.2 < fVar2)) != 0) {
   fVar2 = 0.2;
  }
  *pfVar3 = fVar2;
  bVar1 = iVar6 != 1;
  iVar6 = iVar6 + -1;
  param_2 = param_2 + 1;
  pfVar3 = pfVar3 + 1;
 } while (bVar1);
 fVar2 = sub_1180082C(&DAT_11818550,local_40[0]);
 return fVar2 * 1.634;
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* 0x11802804-0x11802810: C above is right here: the ADDSP at 0x11802804 is in the same cycle as the
 call of sqrtf (CALLP waits 5 cycles), so A4 holds I*I + Q*Q before sqrtf starts, and the MPYSP at
 0x11802810 reads the result of sqrtf. sqrtf has only one argument: */
float mag = sqrtf(i_filt * i_filt + q_filt * q_filt);
float y   = filter_process((void *)0x11818528, 0.9f * mag);
/* 0x118025A8-0x118025E2: missing above: the two mixer tables are copied to the stack
 (local_40[-8..-5] and local_40[-4..-1] in the C above). */
static const float cos_tab[4] = { 1.0f, 0.0f, -1.0f, 0.0f };    /* 0x11822DF8 -> SP+0x08 */
static const float sin_tab[4] = { 0.0f, 1.0f, 0.0f, -1.0f };    /* 0x11822E28 -> SP+0x18 */
/* I = cos_tab[phase] * x * 0.25, Q = sin_tab[phase] * x * 0.25, phase = 0x1182D7C4;
 the four outputs go to SP+0x28 and only the first one goes to the high-pass filter. */

/* @@ 0x11802890 sub_11802890 | 4B | ghidra | callers(0):  */
undefined4 sub_11802890(void)
{
 return 0;
}

/* @@ 0x11802894 sub_11802894 | 344B | ghidra | callers(2): sub_11802B88, sub_1180BE6C */
void sub_11802894(short *param_1,int *param_2)
{
 uint uVar1;
 bool bVar2;
 byte bVar3;
 uint *puVar4;
 int iVar5;
 short sVar6;
 uint *puVar7;
 int iVar8;
 int iVar9;
 if (param_2 != (int *)0x0) {
  *(undefined1 *)(param_1 + 1) = 1;
  sVar6 = (short)param_2[1];
  puVar4 = (uint *)(int)sVar6;
  if (param_1[6] < sVar6) {
   param_1[6] = sVar6;
   if (*param_1 != 0) {
    sub_11815F40(*(int *)(param_1 + 4));
    sub_11815F40(*(int *)(param_1 + 0x12));
    sVar6 = param_1[6];
   }
   puVar7 = sub_11815F80((int)sVar6 << 2,puVar4);
   *(uint **)(param_1 + 4) = puVar7;
   puVar4 = sub_11815F80((int)param_1[6] << 2,puVar4);
   *(uint **)(param_1 + 0x12) = puVar4;
   bVar3 = 1;
   sVar6 = (short)param_2[1];
   puVar4 = (uint *)(int)sVar6;
  }
  else {
   bVar3 = 0;
  }
  *param_1 = sVar6;
  if (0 < (int)puVar4) {
   iVar5 = 0;
   iVar9 = 0;
   **(undefined4 **)(param_1 + 4) = *(undefined4 *)*param_2;
   while( true ) {
    puVar4 = (uint *)(int)(short)param_2[1];
    iVar8 = *param_2;
    iVar9 = iVar9 + 1;
    iVar5 = iVar5 + 1;
    bVar2 = iVar9 < (short)param_2[1];
    uVar1 = iVar8 + iVar5 * 4;
    if (bVar2) {
     iVar8 = *(int *)(uVar1 - (uVar1 & 3));
    }
    if (!bVar2) break;
    *(int *)(*(int *)(param_1 + 4) + iVar9 * 4) = iVar8;
   }
  }
  if ((bool)(0 < (int)puVar4 & bVar3)) {
   iVar9 = 0;
   **(undefined4 **)(param_1 + 0x12) = 0;
   sVar6 = (short)param_2[1];
   iVar5 = *(int *)(param_1 + 0x12);
   iVar8 = 1;
   do {
    iVar9 = iVar9 + 1;
    bVar2 = iVar8 < sVar6;
    if (bVar2) {
     *(undefined4 *)(iVar5 + iVar9 * 4) = 0;
    }
    sVar6 = (short)param_2[1];
    iVar5 = *(int *)(param_1 + 0x12);
    iVar8 = iVar8 + 1;
   } while (bVar2);
  }
  param_1[0x10] = 0;
  param_1[0x11] = 0;
 }
 return;
}

/* @@ 0x118029EC sub_118029EC | 412B | ghidra | callers(1): sub_11802B88 */
/* WARNING: C6000 same-packet hazard at 11802b42: an instruction reads a register before an earlier
 write to it takes effect, in its execute packet or while a late result is in flight, so this C
 may be wrong (issues #71, #152) */
float sub_118029EC(float param_1)
{
 bool bVar1;
 uint uVar2;
 int iVar3;
 float fVar4;
 short *psVar5;
 undefined *puVar6;
 undefined4 *puVar7;
 undefined *puStack_3c;
 undefined4 uStack_38;
 undefined2 uStack_34;
 if (DAT_1182d870 == 0) {
  DAT_1182d870 = 1;
  sub_11815D80((uint *)&DAT_118186b8,7,0x28,sub_118003C0);
 }
 psVar5 = (short *)&DAT_118186b8;
 if (DAT_1182d7c8 != '\0') {
  puVar6 = &DAT_11821158;
  puVar7 = &DAT_11822cc0;
  iVar3 = 7;
  do {
   DAT_118185cc = *puVar7;
   DAT_118185d0 = 3;
   uStack_34 = 3;
   DAT_118185c8 = puVar6;
   puStack_3c = puVar6;
   uStack_38 = DAT_118185cc;
   sub_118004D8(psVar5,(int *)&puStack_3c);
   psVar5 = psVar5 + 0x14;
   puVar6 = puVar6 + 0x30;
   bVar1 = iVar3 != 1;
   puVar7 = puVar7 + 1;
   iVar3 = iVar3 + -1;
  } while (bVar1);
  DAT_1182d7c8 = '\0';
 }
 if (_LAB_11816000 << 0xe < 0) {
  iVar3 = 5;
 }
 else {
  uVar2 = DAT_11816054;
  if (0x34 < (DAT_11816054 & 0xffffff) >> 0x10) {
   DAT_11816054 = DAT_11816054 & 0xff00ffff | 0x340000;
   uVar2 = 0x340000;
  }
  iVar3 = (int)*(char *)(((uVar2 & 0xffffff) >> 0x10) + 0x11822568);
 }
 fVar4 = sub_1180082C((short *)(&DAT_118186b8 + iVar3 * 0x28),param_1);
 return fVar4 * 6.0;
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* 0x11802B42: C above is right here: the load at 0x11802B3C belongs to the branch taken at 0x11802B2C, which lands at
 0x11802B44 and skips this MVK. Only the other path (tone burst flag set) runs it and gets index 5 = 1750 Hz filter. */

/* @@ 0x11802B88 sub_11802B88 | 4968B | ghidra | callers(0):  */
float sub_11802B88(float *param_1,float *param_2)
{
 bool bVar1;
 bool bVar2;
 int iVar3;
 uint uVar4;
 undefined1 uVar5;
 float fVar6;
 float fVar7;
 float fVar8;
 undefined8 uVar9;
 float *pfVar10;
 float *pfVar11;
 float unaff_A14;
 float *pfVar12;
 float *pfVar13;
 undefined8 uVar14;
 short *psVar15;
 uint uVar16;
 int iVar17;
 float fVar18;
 uint uVar19;
 undefined8 *puVar20;
 ulonglong uVar21;
 float *pfVar22;
 float fVar23;
 float *pfVar24;
 float *pfVar25;
 float *pfVar26;
 float afStack_80 [4];
 undefined8 uStack_70;
 undefined8 uStack_68;
 undefined8 uStack_60;
 undefined8 uStack_58;
 float *pfStack_50;
 int iStack_4c;
 float *pfStack_48;
 int iStack_44;
 float *pfStack_40;
 float *pfStack_3c;
 if (DAT_1182d810 == 0) {
  DAT_1182d810 = 1;
  DAT_11818810 = 0;
  DAT_1181881c = 0;
  DAT_11818814 = 0x3f800000;
  DAT_11818828 = 50000;
  DAT_11818820 = 0xfffffffffffe7960;
  DAT_11818812 = 0;
 }
 if (DAT_1182d814 == 0) {
  DAT_1182d814 = 1;
  DAT_11818838 = 0;
  DAT_11818844 = 0;
  DAT_1181883c = 0x3f800000;
  DAT_11818850 = 50000;
  DAT_11818848 = 0xfffffffffffe7960;
  DAT_1181883a = 0;
 }
 if (DAT_1182d818 == 0) {
  DAT_1182d818 = 1;
  DAT_11818860 = 0;
  DAT_1181886c = 0;
  DAT_11818864 = 0x3f800000;
  DAT_11818878 = 50000;
  DAT_11818870 = 0xfffffffffffe7960;
  DAT_11818862 = 0;
 }
 if (DAT_1182d81c == 0) {
  DAT_1182d81c = 1;
  DAT_11818888 = 0;
  DAT_11818894 = 0;
  DAT_1181888c = 0x3f800000;
  DAT_118188a0 = 50000;
  DAT_11818898 = 0xfffffffffffe7960;
  DAT_1181888a = 0;
 }
 if (DAT_1182d820 == 0) {
  DAT_1182d820 = 1;
  sub_118003C0((uint *)&DAT_118188b0,(uint *)0x1);
 }
 if (DAT_1182d824 == 0) {
  DAT_1182d824 = 1;
  sub_118003C0((uint *)0x118188d8,(uint *)0x1);
 }
 if (_DAT_1182d828 == 0) {
  _DAT_1182d828 = 1;
  sub_118003C0((uint *)0x11818900,(uint *)0x1);
 }
 if (_DAT_1182d82c == 0) {
  _DAT_1182d82c = 1;
  sub_118003C0((uint *)0x11818928,(uint *)0x1);
 }
 if (_DAT_1182d830 == 0) {
  _DAT_1182d830 = 1;
  uRam11818950 = 0;
  uRam1181895c = 0;
  uRam11818954 = 0x3f800000;
  uRam11818968 = 50000;
  uRam11818960 = 0xfffffffffffe7960;
  uRam11818952 = 0;
 }
 if (_DAT_1182d834 == 0) {
  _DAT_1182d834 = 1;
  sub_118003C0((uint *)0x11818978,(uint *)0x1);
 }
 if (_DAT_1182d838 == 0) {
  _DAT_1182d838 = 1;
  sub_118003C0((uint *)0x118189a0,(uint *)0x1);
 }
 if (_DAT_1182d83c == 0) {
  _DAT_1182d83c = 1;
  sub_118003C0((uint *)0x118189c8,(uint *)0x1);
 }
 uStack_68 = uRam11822d80;
 uStack_70 = uRam11822d78;
 uStack_60 = uRam11822d88;
 uStack_58 = uRam11822d90;
 if (DAT_1182d858 != '\0') {
  sub_118004D8(&DAT_11818810,(int *)&PTR_DAT_118185d4);
  sub_118004D8(&DAT_11818860,(int *)&PTR_DAT_118185e0);
  sub_118004D8(&DAT_11818888,(int *)&PTR_DAT_11816168);
  sub_118004D8((short *)&DAT_118188b0,(int *)&PTR_DAT_11818604);
  sub_118004D8((short *)0x118188d8,(int *)&PTR_DAT_11818610);
  sub_118004D8((short *)0x11818900,(int *)&PTR_DAT_1181861c);
  sub_118004D8((short *)0x11818928,(int *)&PTR_DAT_11818628);
  sub_118004D8(&DAT_11818838,(int *)&PTR_DAT_118186a0);
  sub_118004D8((short *)0x118189a0,(int *)&PTR_DAT_11818648);
  sub_118004D8((short *)0x118189c8,(int *)&PTR_DAT_11818648);
  sub_11802894((short *)0x11818950,(int *)&PTR_DAT_11818698);
  sub_118004D8((short *)0x11818978,(int *)&PTR_DAT_118186ac);
  c6000_sploopd(1,0);
  uRam118187d0 = 0;
  c6000_spkernel(0);
  uRam11818808 = 0;
  DAT_1182d858 = '\0';
 }
 uVar19 = (_LAB_11816010 & 0xffff) >> 8;
 uVar21 = (ulonglong)uVar19;
 fVar18 = (float)(uint)(uVar19 == 0xc);
 if (uVar19 == 0xb || uVar19 == 0xc) {
  uVar21 = CONCAT44(0xcccd,uVar19) | 0x3ecc000000000000;
  if ((float)(uVar21 >> 0x20) < _DAT_1182d7e8) {
   pfStack_50 = (float *)0x3f19999a;
   bVar1 = true;
  }
  else {
   fVar18 = 1.0;
   pfStack_50 = (float *)(-_DAT_1182d7e8 + 1.0);
   bVar1 = 1.0 < -_DAT_1182d7e8 + 1.0;
  }
  if (bVar1) {
   pfStack_50 = (float *)fVar18;
  }
 }
 else {
  pfStack_50 = (float *)0x3f800000;
 }
 if ((int)uVar21 == 0xd) {
  iStack_4c = 4;
  pfVar11 = param_1 + 0x59;
  iStack_44 = 4;
  pfStack_3c = param_1 + 0x58;
  uVar19 = (int)param_2 - (int)param_1 < 0x32c ^ 1 | (uint)(-0x151 < (int)param_1 - (int)param_2);
  uVar21 = (ulonglong)uVar19;
  pfStack_48 = param_1 + 0x58;
  pfStack_40 = param_1 + 0xb7;
  pfStack_50 = param_1 + 0xb7;
  pfVar10 = param_1 + 0x59;
  pfVar12 = afStack_80;
  pfVar13 = afStack_80;
  pfVar24 = (float *)0x11818638;
  pfVar22 = (float *)0x11818638;
  pfVar26 = param_1 + 0xc0;
  pfVar25 = param_1 + 0xc0;
  if (((((int)(param_2 + -0x460618e) < 0x10 && 0x11818638 - (int)param_2 < 0x10) ^ 1) & uVar19) ==
    0) {
   do {
    _DAT_1182d860 = sub_1180082C((short *)0x118189a0,afStack_80[_DAT_1182d85c + 4] * *param_2);
    _DAT_1182d864 =
      (undefined8 *)
      sub_1180082C((short *)0x118189c8,
             *(float *)((int)&uStack_60 + _DAT_1182d85c * 4) *
             *(float *)((int)param_2 - ((uint)param_2 & 3)));
    fVar18 = (float)_DAT_1182d864 * (float)_DAT_1182d864 + _DAT_1182d860 * _DAT_1182d860;
    if (1e-06 <= ABS(fVar18)) {
     uVar21 = (ulonglong)(uint)_DAT_1182d868;
     fVar18 = sub_11815DE0(_DAT_1182d860 * (float)_DAT_1182d86c -
                (float)_DAT_1182d864 * _DAT_1182d868,fVar18);
    }
    else {
     fVar18 = 0.0;
    }
    fVar18 = (fVar18 * fVar18 * 0.000507 + fVar18 * fVar18 * fVar18 * -0.297715) -
        fVar18 * 0.626261;
    if (fVar18 < -0.9) {
     fVar18 = -0.9;
    }
    if (0.9 < fVar18) {
     fVar18 = 0.9;
    }
    fVar7 = sub_1180082C((short *)0x11818950,fVar18 * 0.15);
    fVar8 = sub_118029EC(-(fVar18 * 0.5) * DAT_1182d6f8);
    *pfStack_50 = fVar8;
    *pfVar24 = fVar18 + fVar18;
    *pfStack_48 = 0.0;
    *pfVar11 = 0.0;
    _DAT_1182d868 = _DAT_1182d860;
    _DAT_1182d86c = _DAT_1182d864;
    fVar7 = fVar7 * DAT_1182d6f8 * 2.15 * 0.760744;
    _DAT_1182d85c = _DAT_1182d85c + 1 & 3;
    pfStack_50 = pfStack_50 + 1;
    pfStack_48 = pfStack_48 + 2;
    fVar18 = sub_1180082C((short *)0x11818978,fVar7);
    *pfVar26 = fVar18;
    fVar18 = sub_1180082C((short *)0x11818978,fVar7);
    puVar20 = (undefined8 *)uVar21;
    pfVar11[0x68] = fVar18;
    *pfVar13 = 0.0;
    iVar17 = iStack_4c;
    pfVar11 = pfVar11 + 2;
    iStack_4c = iStack_4c + -1;
    pfVar13 = pfVar13 + 1;
    pfVar24 = pfVar24 + 1;
    param_2 = param_2 + 1;
    pfVar26 = pfVar26 + 2;
   } while (iVar17 != 1);
  }
  else {
   do {
    _DAT_1182d860 = sub_1180082C((short *)0x118189a0,afStack_80[_DAT_1182d85c + 4] * *param_2);
    _DAT_1182d864 =
      (undefined8 *)
      sub_1180082C((short *)0x118189c8,
             *(float *)((int)&uStack_60 + _DAT_1182d85c * 4) * *param_2);
    fVar18 = (float)_DAT_1182d864 * (float)_DAT_1182d864 + _DAT_1182d860 * _DAT_1182d860;
    puVar20 = _DAT_1182d86c;
    if (1e-06 <= ABS(fVar18)) {
     fVar18 = sub_11815DE0(_DAT_1182d860 * (float)_DAT_1182d86c -
                (float)_DAT_1182d864 * _DAT_1182d868,fVar18);
    }
    else {
     fVar18 = 0.0;
    }
    fVar18 = (fVar18 * fVar18 * 0.000507 + fVar18 * fVar18 * fVar18 * -0.297715) -
        fVar18 * 0.626261;
    if (fVar18 < -0.9) {
     fVar18 = -0.9;
    }
    if (0.9 < fVar18) {
     fVar18 = 0.9;
    }
    fVar7 = sub_1180082C((short *)0x11818950,fVar18 * 0.15);
    fVar8 = sub_118029EC(-(fVar18 * 0.5) * DAT_1182d6f8);
    *pfStack_40 = fVar8;
    *pfVar22 = fVar18 + fVar18;
    *pfStack_3c = 0.0;
    *pfVar10 = 0.0;
    _DAT_1182d868 = _DAT_1182d860;
    _DAT_1182d86c = _DAT_1182d864;
    fVar7 = fVar7 * DAT_1182d6f8 * 2.15 * 0.760744;
    _DAT_1182d85c = _DAT_1182d85c + 1 & 3;
    pfStack_40 = pfStack_40 + 1;
    pfStack_3c = pfStack_3c + 2;
    fVar18 = sub_1180082C((short *)0x11818978,fVar7);
    *pfVar25 = fVar18;
    fVar18 = sub_1180082C((short *)0x11818978,fVar7);
    pfVar10[0x68] = fVar18;
    *pfVar12 = 0.0;
    iVar17 = iStack_44;
    pfVar10 = pfVar10 + 2;
    iStack_44 = iStack_44 + -1;
    pfVar12 = pfVar12 + 1;
    pfVar22 = pfVar22 + 1;
    param_2 = param_2 + 1;
    pfVar25 = pfVar25 + 2;
   } while (iVar17 != 1);
  }
  if (DAT_1182d7ca != '\0') {
   sub_118004D8((short *)&DAT_118185a0,(int *)&PTR_DAT_118185f8);
   _DAT_1182d804 = 0;
   _DAT_1182d808 = 0;
   _DAT_1182d80c = 0;
   DAT_1182d7ca = '\0';
  }
  uVar9 = 0x5f;
  iVar17 = 4;
  psVar15 = (short *)&DAT_118185a0;
  uVar16 = 0x20;
  uVar14 = 0x3ed0e56000000000;
  uVar19 = 0x11818634;
  do {
   uVar19 = uVar19 + 4;
   fVar18 = sub_1180082C(psVar15,*(float *)(uVar19 - (uVar19 & 3)));
   _DAT_1182d80c = (uint)((float)((ulonglong)uVar14 >> 0x20) < ABS(fVar18)) + _DAT_1182d80c;
   if (_DAT_1182d804 < (int)uVar9) {
    _DAT_1182d804 = _DAT_1182d804 + 1;
   }
   else {
    uVar4 = uVar16 & _LAB_11816000;
    if (uVar4 == 0) {
     puVar20 = &DAT_11816078;
     _DAT_1182d80c = (int)((float)_DAT_1182d80c * 2.2);
    }
    uVar5 = (undefined1)_DAT_1182d80c;
    if (uVar4 == 0) {
     *(undefined1 *)(puVar20 + 1) = uVar5;
     *(char *)((int)puVar20 + 9) = (char)_DAT_1182d808;
    }
    else {
     uVar5 = 0xff;
     puVar20 = &DAT_11816078;
    }
    if (uVar4 != 0) {
     *(undefined1 *)(puVar20 + 1) = uVar5;
     *(char *)((int)puVar20 + 9) = (char)_DAT_1182d808;
    }
    _DAT_1182d804 = 0;
    _DAT_1182d80c = 0;
    puVar20 = (undefined8 *)(_DAT_1182d808 + ((uint)(_DAT_1182d808 + 1 >> 7) >> 0x18) + 1);
    _DAT_1182d808 = (_DAT_1182d808 - ((uint)puVar20 & 0xffffff00)) + 1;
   }
   iVar17 = iVar17 + -1;
  } while (iVar17 != 0);
 }
 else {
  pfVar12 = param_2 + -1;
  pfVar26 = param_1 + 0x68;
  pfVar22 = param_1 + 0x69;
  pfVar24 = afStack_80;
  iStack_44 = 4;
  iVar17 = 0;
  iStack_4c = 0;
  pfVar13 = (float *)0x11818638;
  do {
   fVar8 = _DAT_1182d844;
   pfVar12 = pfVar12 + 1;
   fVar6 = *pfVar12;
   c6000_sploopd(4,0);
   c6000_spmask(1);
   c6000_spkernel(0x22);
   fVar18 = fRam118224a8 * fVar6 + 0.0;
   fVar7 = uRam118187e8._4_4_;
   uVar9 = CONCAT44((int)uRam118187f0,uRam118187e8._4_4_);
   uVar14 = CONCAT44((int)uRam118187e8,(int)((ulonglong)uRam118187e0 >> 0x20));
   uRam118187e0 = CONCAT44((int)uRam118187e0,(int)((ulonglong)uRam118187d8 >> 0x20));
   uVar21 = (ulonglong)uRam118187f8 >> 0x20;
   uRam118187f8 = CONCAT44((int)uRam118187f8,(int)((ulonglong)uRam118187f0 >> 0x20));
   uRam11818808 = (undefined4)((ulonglong)uRam11818800 >> 0x20);
   uRam11818800 = CONCAT44((int)uRam11818800,(int)uVar21);
   uRam118187d8 = CONCAT44((int)uRam118187d8,uRam118187d0._4_4_);
   uRam118187d0 = CONCAT44(fVar6,fVar6);
   uRam118187e8 = uVar14;
   uRam118187f0 = uVar9;
   if (ABS(fVar18) < 1e-06 && ABS(uRam118187e8._4_4_) < 1e-06) {
    fVar18 = 0.0;
   }
   else {
    sub_11814880(fVar18,fVar7,0xa0000000);
   }
   fVar7 = fVar18 - fVar8;
   bVar1 = fVar7 < 3.1415927;
   if (bVar1) {
    bVar1 = fVar7 < -3.1415927;
   }
   else {
    fVar7 = fVar7 - 6.2831855;
   }
   if (bVar1) {
    fVar7 = fVar7 + 6.2831855;
   }
   fVar6 = fVar7 * 0.1 + _DAT_1182d84c;
   bVar1 = 1.5707964 <= fVar6;
   fVar23 = fVar6;
   if (bVar1) {
    _DAT_1182d84c = fVar6 - 1.5707964;
    fVar23 = _DAT_1182d84c;
   }
   if (!bVar1 && -1.5707964 < fVar6) {
    _DAT_1182d84c = fVar23;
   }
   if (!bVar1 && (bVar1 || -1.5707964 >= fVar6)) {
    fVar23 = fVar23 + 1.5707964;
    _DAT_1182d84c = fVar23;
   }
   fVar23 = fVar23 + fVar7 * 0.4;
   fVar6 = (fVar18 - _DAT_1182d850) - 1.5707964;
   fVar7 = fVar6;
   if (3.1415927 <= fVar6) {
    fVar7 = fVar6 - 6.2831855;
   }
   if (3.1415927 > fVar6 && fVar6 < -3.1415927) {
    fVar7 = fVar7 + 6.2831855;
   }
   _DAT_1182d844 = fVar23 + 1.5707964 + fVar8;
   bVar1 = _DAT_1182d844 < 3.1415927;
   bVar2 = !bVar1;
   if (bVar2) {
    _DAT_1182d844 = _DAT_1182d844 - 6.2831855;
   }
   if (!bVar2 && bVar1) {
    _DAT_1182d844 = _DAT_1182d844 + 6.2831855;
   }
   _DAT_1182d848 = fVar18 - _DAT_1182d848;
   fVar8 = _DAT_1182d848;
   if (3.1415927 <= _DAT_1182d848) {
    fVar8 = _DAT_1182d848 - 6.2831855;
   }
   if (3.1415927 > _DAT_1182d848 && _DAT_1182d848 < -3.1415927) {
    fVar8 = fVar8 + 6.2831855;
   }
   fVar23 = fVar23 * 0.31830987;
   _DAT_1182d848 = fVar18;
   _DAT_1182d850 = fVar18;
   *pfVar13 = DAT_1182d6f8 * fVar8;
   fVar18 = fVar23 - _DAT_1182d854;
   if (0.1 < fVar18) {
    fVar23 = _DAT_1182d854 + 0.1;
   }
   else {
    unaff_A14 = -0.1;
   }
   if (0.1 >= fVar18 && fVar18 < -0.1) {
    fVar23 = _DAT_1182d854 + unaff_A14;
   }
   fVar23 = (float)pfStack_50 * fVar23;
   _DAT_1182d854 = fVar23;
   fVar18 = sub_1180082C(&DAT_11818838,fVar7 * 0.31830987 * 10.22);
   if (0.999 < fVar18) {
    fVar18 = 0.999;
   }
   if (fVar18 < -0.999) {
    fVar18 = -0.999;
   }
   *pfVar26 = (float)((int)(fVar18 * 8388607.0) * 0x100);
   *pfVar22 = *pfVar26;
   if ((_LAB_11816010 & 0xffff) >> 8 == 0x10) {
    uVar19 = (int)param_1 + iVar17 + 0x40;
    fVar18 = sub_1180082C(&DAT_11818860,(float)*(int *)(uVar19 - (uVar19 & 3)) * 4.656613e-10);
    fVar18 = sub_1180082C((short *)0x11818928,fVar18 * 0.05);
    *pfVar24 = fVar18 + fVar18;
   }
   else {
    fVar18 = sub_118029EC(-fVar23 * DAT_1182d6f8);
    *(float *)((int)param_1 + iStack_4c + 0x2dc) = fVar18;
    fVar18 = sub_1180082C(&DAT_11818810,fVar23);
    if ((int)((_LAB_11816000 | _LAB_11816000 >> 1) << 0xe) < 0) {
     fVar18 = sub_1180082C((short *)0x11818900,fVar18 * 1.8);
     *pfVar24 = fVar18 * DAT_1182d6f8;
    }
    else {
     fVar18 = sub_1180082C((short *)0x11818928,fVar18 * 1.8);
     *pfVar24 = fVar18 * DAT_1182d6f8;
    }
   }
   iVar3 = iStack_44;
   iVar17 = iVar17 + 8;
   pfVar13 = pfVar13 + 1;
   pfVar24 = pfVar24 + 1;
   pfVar26 = pfVar26 + 2;
   pfVar22 = pfVar22 + 2;
   iStack_44 = iStack_44 + -1;
   iStack_4c = iStack_4c + 4;
  } while (iVar3 != 1);
  if (DAT_1182d7c9 != '\0') {
   sub_118004D8((short *)&DAT_11818578,(int *)&PTR_DAT_118185ec);
   _DAT_1182d7f8 = 0;
   _DAT_1182d7fc = 0;
   _DAT_1182d800 = (undefined8 *)0x0;
   DAT_1182d7c9 = '\0';
  }
  pfVar12 = (float *)0x11818634;
  iVar17 = 4;
  do {
   pfVar12 = pfVar12 + 1;
   fVar18 = *pfVar12;
   fVar7 = sub_1180082C((short *)&DAT_11818578,fVar18);
   if (ABS(fVar7) <= 0.35) {
    fVar18 = 0.0;
   }
   else {
    _DAT_1182d800 = (undefined8 *)((int)_DAT_1182d800 + 1);
   }
   if (ABS(fVar7) > 0.35) {
    fVar18 = 1.0;
   }
   if (_DAT_1182d7f8 < 0x5f) {
    _DAT_1182d7f8 = _DAT_1182d7f8 + 1;
   }
   else {
    uVar5 = 0x20;
    uVar19 = _LAB_11816000 & 0x20;
    if (uVar19 == 0) {
     fVar7 = (float)(int)_DAT_1182d800;
     _DAT_1182d800 = &DAT_11816078;
     uVar5 = (undefined1)(int)(fVar7 * 2.2);
    }
    if (uVar19 == 0) {
     *(undefined1 *)(_DAT_1182d800 + 1) = uVar5;
     *(char *)((int)_DAT_1182d800 + 9) = (char)_DAT_1182d7fc;
    }
    else {
     uVar5 = 0xff;
     _DAT_1182d800 = &DAT_11816078;
    }
    if (uVar19 != 0) {
     *(undefined1 *)(_DAT_1182d800 + 1) = uVar5;
     *(char *)((int)_DAT_1182d800 + 9) = (char)_DAT_1182d7fc;
    }
    _DAT_1182d7f8 = 0;
    _DAT_1182d800 = (undefined8 *)0x0;
    _DAT_1182d7fc =
      (_DAT_1182d7fc -
      (_DAT_1182d7fc + ((uint)(_DAT_1182d7fc + 1 >> 7) >> 0x18) + 1 & 0xffffff00)) + 1;
   }
   fVar7 = _DAT_1182d7e8;
   fVar18 = sub_11815DE0(fVar18 - _DAT_1182d7e8,4700.0);
   _DAT_1182d7e8 = fVar7 + fVar18 * 2.08;
   bVar1 = iVar17 != 1;
   iVar17 = iVar17 + -1;
  } while (bVar1);
 }
 return -afStack_80[0] * 2.52;
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* void fm_demod(void *out, const float *in)
 The rest of the C above is right apart from missing return values of calls (atan2f). */
/* 0x11803060-0x1180306E (and the store 0x11803070): clears the delay line of the quadrature FIR.
 SPLOOPD ii = 1, ILC = 3, so 3 + 4 = 7 passes of 8 bytes, then one word.
 Wrong above: only the first doubleword is cleared. */
float *x = (float *)0x118187D0;         /* 15 floats, x[0] = newest */
for (i = 0; i < 15; i++)
  x[i] = 0;
/* 0x11803804-0x118038E8: one 48 kHz sample: 15-tap Hilbert FIR, then the delay line is shifted.
 Loop 0x11803832-0x1180384C: SPLOOPD ii = 4, ILC = 15 - 1, so 15 passes; the sum starts at 0.
 Registers: B5 = x[], A6 = h[], A5 = sum (B6 afterwards), A24 = x[7] read before the shift.
 Wrong above: only the first product is shown. */
static const float h[15] = {            /* 0x118224A8; a 16th value 0.0 is not used */
  -0.0190415f, -2.2593e-6f, -0.0613265f, -5.2865e-6f, -0.1654892f, -7.7658e-6f, -0.6196885f, 0.0f,
  0.6196885f,  7.7658e-6f,  0.1654892f,  5.2865e-6f,  0.0613265f,  2.2593e-6f,  0.0190415f };
x[0] = *in++;
float q = 0;
for (k = 0; k < 15; k++)
  q += h[k] * x[k];
float i_ = x[7];                        /* centre tap = in-phase signal, same delay */
for (k = 14; k > 0; k--)                /* unrolled with doublewords in the machine code */
  x[k] = x[k - 1];
/* 0x118038EC-0x11803948: phase of the 12 kHz signal */
float phase;
if (fabs((double)i_) < 1.0e-6 && fabs((double)q) < 1.0e-6)
  phase = 0;                          /* i_ is the value before the shift */
else
  phase = atan2f(q, i_);
/* 0x11803A20-0x11803A58: C above is right here. The compare at 0x11803A50 looks as if it read A3 too
 early, but the subtraction at 0x11803A40 has the opposite condition ([!B0] / [B0]): */
float d = phase - *(float *)0x1182D850 - 1.5707964f;    /* minus 12 kHz at 48 kHz */
*(float *)0x1182D850 = phase;
if (d >= 3.1415927f)       d -= 6.2831855f;
else if (d < -3.1415927f)  d += 6.2831855f;
/* 0x11803AA4-0x11803ADC: C above is right here, for the same reason (0x11803AC4 / 0x11803AD4): */
float d2 = phase - *(float *)0x1182D848;
*(float *)0x1182D848 = phase;
if (d2 >= 3.1415927f)      d2 -= 6.2831855f;
else if (d2 < -3.1415927f) d2 += 6.2831855f;
*raw++ = *(float *)0x1182D6F8 * d2;     /* 0x11818638[4], input of the squelch noise filter */
/* 0x118037B8 (dropped block): C above is right here. It is only the jump out of the noise count loop
 0x118036E8 of mode 0x0D to the end of the function (0x11803EB8), with the condition [!B1] opposite
 to the loop jump [B1] at 0x118037B4. */

/* @@ 0x11803EF0 sub_11803EF0 | 64B | ghidra | callers(0):  */
float sub_11803EF0(undefined4 param_1,float param_2)
{
 float fVar1;
 fVar1 = sub_11814F80(param_2);
 return fVar1 * 10.0 * 1.06;
}

/* @@ 0x11803F30 sub_11803F30 | 2072B | ghidra | callers(3): sub_11804748, sub_11804824, sub_1180646C */
undefined * sub_11803F30(void)
{
 bool bVar1;
 ulonglong uVar2;
 float fVar3;
 uint uVar4;
 undefined **ppuVar5;
 ulonglong *puVar6;
 undefined *puVar7;
 float fVar8;
 int iVar9;
 int iVar10;
 float fVar11;
 undefined8 *puVar12;
 undefined8 *puVar13;
 undefined8 *puVar14;
 float fVar15;
 ulonglong *puStack_c;
 undefined4 uStack_8;
 undefined2 uStack_4;
 puStack_c = (ulonglong *)PTR_DAT_11817c0c;
 fVar11 = -1.0;
 if (-1 < (int)(_LAB_1181601c << 8)) {
  fVar11 = 1.0;
 }
 fVar3 = (float)(_LAB_1181601c & 0x3ff);
 if (1020.0 < fVar3) {
  fVar3 = 1020.0;
 }
 fVar11 = fVar11 * fVar3 + 1020.0;
 fVar3 = fVar11 * fVar11;
 fVar15 = fVar11 * fVar3;
 uVar4 = (_LAB_1181601c & 0x3ffff) >> 0x10;
 uStack_8 = *(undefined4 *)(uVar4 * 4 + 0x11822f18);
 bVar1 = uVar4 == 1;
 DAT_11817c10 = uStack_8;
 if (uVar4 == 0) {
  if ((int)(PTR_DAT_11817c0c + -0x11822698) < 0x3c && 0x11822698 - (int)PTR_DAT_11817c0c < 0x30 ||
    ((int)(PTR_DAT_11817c0c + -0x11822728) < 0x3c && 0x11822728 - (int)PTR_DAT_11817c0c < 0x30
    || 0x11822608 - (int)PTR_DAT_11817c0c < 0x30 && (int)(PTR_DAT_11817c0c + -0x11822608) < 0x3c
    )) {
   iVar10 = 2;
   puVar14 = (undefined8 *)0x11822608;
   puVar6 = (ulonglong *)PTR_DAT_11817c0c;
   iVar9 = 0x11822698;
   puVar12 = (undefined8 *)0x11822728;
   while( true ) {
    fVar8 = fVar3 * (float)((ulonglong)*puVar14 >> 0x20);
    *puVar6 = (ulonglong)
         (uint)((fVar8 + (float)*(undefined8 *)(iVar9 + 8)) * fVar11 +
            fVar3 * fVar8 + fVar15 * fVar15 * (float)*puVar14 +
            fVar11 * (float)puVar14[1] + (float)((ulonglong)puVar14[1] >> 0x20)) <<
         0x20 ^ 0x8000000000000000;
    fVar8 = fVar11 * (float)*puVar12 * fVar15;
    if ((iVar10 == 0) || (iVar10 < 0)) break;
    iVar10 = iVar10 + -1;
    puVar14 = puVar14 + 2;
    puVar6 = puVar6 + 2;
    iVar9 = iVar9 + 0x10;
    puVar12 = puVar12 + 2;
   }
   puVar6[1] = CONCAT44((float)((ulonglong)puVar12[1] >> 0x20) +
             fVar8 + (float)((ulonglong)*puVar12 >> 0x20) * fVar3 + fVar8,0x3f800000);
  }
  else {
   c6000_sploopd(6,0);
   c6000_spmask(1);
   c6000_spmask(1);
   c6000_spmask(2);
   c6000_spmask(2);
   c6000_spmask(2);
   c6000_spmask(1);
   fVar8 = fVar11 * (float)uRam11822610;
   c6000_spmask(3);
   puVar14 = (undefined8 *)(PTR_DAT_11817c0c + 8);
   uVar2 = (ulonglong)uRam11822730 >> 0x20;
   fVar8 = fVar8 + fVar3 * (float)((ulonglong)uRam11822728 >> 0x20) +
           fVar15 * (float)uRam11822608 + fVar8 + fVar11 * (float)uRam11822730;
   *(ulonglong *)PTR_DAT_11817c0c =
     CONCAT44((float)((ulonglong)uRam11822610 >> 0x20) + fVar8,
          (float)((ulonglong)uRam11822698 >> 0x20) * fVar3 + fVar15 * (float)uRam11822698
          + fVar11 * (float)uRam118226a0 + (float)((ulonglong)uRam118226a0 >> 0x20)) ^
     0x8000000080000000;
   c6000_spkernel(0x32);
   *puVar14 = CONCAT44(fVar8 + (float)uVar2,0x3f800000);
  }
 }
 else {
  if (bVar1) {
   ppuVar5 = (undefined **)0x1;
  }
  else {
   ppuVar5 = &PTR_DAT_11817c0c;
  }
  if (bVar1) {
   if ((int)(PTR_DAT_11817c0c + -0x11822668) < 0x3c && 0x11822668 - (int)PTR_DAT_11817c0c < 0x30
     || ((int)(PTR_DAT_11817c0c + -0x118226f8) < 0x3c &&
       0x118226f8 - (int)PTR_DAT_11817c0c < 0x30 ||
      0x118225d8 - (int)PTR_DAT_11817c0c < 0x30 &&
      (int)(PTR_DAT_11817c0c + -0x118225d8) < 0x3c)) {
    iVar10 = 2;
    puVar14 = (undefined8 *)0x118225d8;
    puVar6 = (ulonglong *)PTR_DAT_11817c0c;
    iVar9 = 0x11822668;
    puVar12 = (undefined8 *)0x118226f8;
    while( true ) {
     fVar8 = fVar3 * (float)((ulonglong)*puVar14 >> 0x20);
     *puVar6 = CONCAT44((fVar8 + (float)*(undefined8 *)(iVar9 + 8)) * fVar11 +
              fVar3 * fVar8 + fVar15 * fVar15 * (float)*puVar14 +
              fVar11 * (float)puVar14[1] + (float)((ulonglong)puVar14[1] >> 0x20),
              0x80000000) ^ 0x8000000080000000;
     fVar8 = fVar11 * (float)*puVar12 * fVar15;
     if ((iVar10 == 0) || (iVar10 < 0)) break;
     iVar10 = iVar10 + -1;
     puVar14 = puVar14 + 2;
     puVar6 = puVar6 + 2;
     iVar9 = iVar9 + 0x10;
     puVar12 = puVar12 + 2;
    }
    puVar6[1] = CONCAT44((float)((ulonglong)puVar12[1] >> 0x20) +
              fVar8 + (float)((ulonglong)*puVar12 >> 0x20) * fVar3 + fVar8,0x3f800000
              );
   }
   else {
    c6000_sploopd(6,0);
    c6000_spmask(1);
    c6000_spmask(1);
    c6000_spmask(2);
    c6000_spmask(2);
    c6000_spmask(2);
    c6000_spmask(1);
    fVar8 = fVar11 * (float)uRam118225e0;
    c6000_spmask(6);
    puVar14 = (undefined8 *)(PTR_DAT_11817c0c + 8);
    uVar2 = (ulonglong)uRam11822700 >> 0x20;
    fVar8 = fVar8 + fVar3 * (float)((ulonglong)uRam118226f8 >> 0x20) +
            fVar15 * (float)uRam118225d8 + fVar8 + fVar11 * (float)uRam11822700;
    *(ulonglong *)PTR_DAT_11817c0c =
      CONCAT44((float)((ulonglong)uRam118225e0 >> 0x20) + fVar8,
           (float)((ulonglong)uRam11822668 >> 0x20) * fVar3 +
           fVar15 * (float)uRam11822668 + fVar11 * (float)uRam11822670 +
           (float)((ulonglong)uRam11822670 >> 0x20)) ^ 0x8000000080000000;
    c6000_spkernel(0x32);
    *puVar14 = CONCAT44(fVar8 + (float)uVar2,0x3f800000);
   }
  }
  else if (bVar1 || uVar4 == 2) {
   puStack_c = (ulonglong *)*ppuVar5;
   if ((int)(puStack_c + -0x23044d9) < 0x3c && (int)&DAT_118226c8 - (int)puStack_c < 0x30 ||
     ((int)(puStack_c + -0x23044eb) < 0x3c && (int)&DAT_11822758 - (int)puStack_c < 0x30 ||
     (int)&DAT_11822638 - (int)puStack_c < 0x30 && (int)(puStack_c + -0x23044c7) < 0x3c)) {
    iVar9 = 2;
    puVar6 = puStack_c;
    puVar14 = &DAT_11822638;
    puVar12 = &DAT_118226c8;
    puVar13 = &DAT_11822758;
    while( true ) {
     fVar8 = fVar3 * (float)((ulonglong)*puVar14 >> 0x20);
     *puVar6 = (ulonglong)
          (uint)((fVar8 + (float)puVar12[1]) * fVar11 +
             fVar3 * fVar8 + fVar15 * fVar15 * (float)*puVar14 +
             fVar11 * (float)puVar14[1] + (float)((ulonglong)puVar14[1] >> 0x20)) <<
          0x20 ^ 0x8000000000000000;
     fVar8 = fVar11 * (float)*puVar13 * fVar15;
     if ((iVar9 == 0) || (iVar9 < 0)) break;
     iVar9 = iVar9 + -1;
     puVar6 = puVar6 + 2;
     puVar14 = puVar14 + 2;
     puVar12 = puVar12 + 2;
     puVar13 = puVar13 + 2;
    }
    puVar6[1] = CONCAT44((float)((ulonglong)puVar13[1] >> 0x20) +
              fVar8 + (float)((ulonglong)*puVar13 >> 0x20) * fVar3 + fVar8,0x3f800000
              );
   }
   else {
    c6000_sploopd(6,0);
    c6000_spmask(1);
    c6000_spmask(1);
    c6000_spmask(2);
    c6000_spmask(2);
    c6000_spmask(2);
    c6000_spmask(3);
    c6000_spmask(1);
    fVar8 = fVar11 * (float)DAT_11822640;
    c6000_spmask(2);
    uVar2 = (ulonglong)DAT_11822760 >> 0x20;
    fVar8 = fVar8 + fVar3 * (float)((ulonglong)DAT_11822758 >> 0x20) +
            fVar15 * (float)DAT_11822638 + fVar8 + fVar11 * (float)DAT_11822760;
    *puStack_c = CONCAT44((float)((ulonglong)DAT_11822640 >> 0x20) + fVar8,
               (float)((ulonglong)DAT_118226c8 >> 0x20) * fVar3 +
               fVar15 * (float)DAT_118226c8 + fVar11 * (float)DAT_118226d0 +
               (float)((ulonglong)DAT_118226d0 >> 0x20)) ^ 0x8000000080000000;
    c6000_spkernel(0x32);
    puStack_c[1] = CONCAT44(fVar8 + (float)uVar2,0x3f800000);
   }
  }
  else {
   puStack_c = (ulonglong *)*ppuVar5;
  }
 }
 uStack_4 = uRam11817c14;
 puVar7 = &DAT_11817ae0;
 sub_118004D8((short *)&DAT_11817ae0,(int *)&puStack_c);
 return puVar7;
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* Input of all loops (word at 0x1181601C, 0x11803F30-0x11803FB4, C above is right here):
 p = 1020 + (bit 23 ? -1 : +1) * min(word & 0x3FF, 1020);  B8 = p, B5 = p*p, B21 = p*p*p
 width = (word >> 16) & 3;  gain = {0.94083, 0.90784, 0.87141}[width] (0x11822F18)
 coef = *(float **)0x11817C0C (B28), 3 sections of 4 floats.
 ROM tables, 3 rows {a3, a2, a1, a0} each:
  width 0:  T1 = 0x11822608, T2 = 0x11822698, T3 = 0x11822728
  width 1:  T1 = 0x118225D8, T2 = 0x11822668, T3 = 0x118226F8
  width 2:  T1 = 0x11822638, T2 = 0x118226C8, T3 = 0x11822758
 All polynomials are cubic; the products of 6th order above do not exist.
 Each width has two versions of the same loop. The SPLOOPD version is used when coef overlaps none
 of the three tables; the other one is for overlapping memory. */
/* 0x11804078-0x11804148 (width 2), 0x118042E8-0x118043B8 (width 1), 0x1180454E-0x11804618 (width 0):
 version for overlapping memory, one section per pass (49 cycles, passes do not overlap),
 B0 = 2 for BDEC, so 3 passes. Registers: A16 = p^3, A9 = p^2, B9 or B16 = p.
 Wrong above: T1/T2 values mixed, the last two coefficients only stored after the loop, dst[0]
 lost (T2 polynomial not shown).
 0x1180414C-0x11804234 (width 2), 0x118043C0-0x118044A8 (width 1), 0x11804620-0x11804704 (width 0):
 SPLOOPD ii = 6, ILC = 2, so 3 passes; body of 30 cycles. Registers: A19 = p^3, B5 = p^2, B7 or B8 = p
 (and A3), A17/A16 = T1, A18/A17 = T2, B19 = T3.
 Wrong above: only one pass is shown, some factors belong to another table row.
 In this version the disassembler prints B5 for B21 (p^3) in "MV B5, A19" at 0x11804172, 0x118043E6
 and 0x11804646 (compact code with the high register set).
 All six loops do this: */
float p2 = p * p;
float p3 = p * p2;
for (i = 0; i < 3; i++) {
  float c1 = ((p3 * T1[0] + p2 * T1[1]) + p * T1[2]) + T1[3];
  float c0 = ((p3 * T2[0] + p2 * T2[1]) + p * T2[2]) + T2[3];
  float n1 = ((p3 * T3[0] + p2 * T3[1]) + p * T3[2]) + T3[3];
  coef[0] = -c0;                  /* w[n-2], feedback: minus pole radius squared */
  coef[1] = -c1;                  /* w[n-1], feedback */
  coef[2] = 1.0f;                 /* w[n-2], numerator */
  coef[3] = n1;                   /* w[n-1], numerator: -2*cos(notch frequency) */
  coef += 4;
  T1 += 4;
  T2 += 4;
  T3 += 4;
}
/* Check with the ROM tables: for p = 1020 the zeros are at fs/4 (centre) with the outer sections
 some Hz on each side; the pole radius is 0.955..0.992 (width 0) and 0.90..0.98 (width 2).
 width == 3: no loop, the old coefficients stay and only the gain (0.0) changes. */

/* @@ 0x11804748 sub_11804748 | 220B | ghidra | callers(4): isr_INT7, sub_11804824, sub_1180540C, sub_11805544 */
void sub_11804748(int param_1,int param_2)
{
 uint uVar1;
 uint uVar2;
 uint *puVar3;
 *(int *)(param_1 + 0x10) = param_2;
 if (param_2 == 6) {
  if (*(char *)(param_1 + 0xc) == '\x01') {
   PTR_sub_118094A4_1182d5a8 = *(undefined **)(param_1 + 0x20);
   _LAB_1181601c = *(undefined4 *)(param_1 + 0x18);
   _LAB_11816000 = (*(byte *)(param_1 + 0x1c) & 1) << 6 | _LAB_11816000 & 0xffffffbf;
   uVar2 = sub_11803F30();
   _LAB_11816000 = (*(byte *)(param_1 + 0x1d) & 1) << 7 | _LAB_11816000 & 0xffffff7f;
   *(undefined1 *)(param_1 + 0xc) = 0;
   puVar3 = (uint *)(uint)DAT_11816098._1_1_;
   if ((DAT_11816098._1_1_ & 2) != 0) {
    uVar2 = (uint)*(byte *)(param_1 + 0x1e);
   }
   uVar1 = 0;
   if ((DAT_11816098._1_1_ & 2) != 0) {
    uVar1 = _LAB_11816020;
   }
   if ((DAT_11816098._1_1_ & 2) != 0) {
    puVar3 = (uint *)&DAT_00000020;
   }
   if ((DAT_11816098._1_1_ & 2) != 0) {
    puVar3 = puVar3 + 0x4605800;
   }
   if ((DAT_11816098._1_1_ & 2) != 0) {
    uVar2 = uVar2 << 8;
   }
   if ((DAT_11816098._1_1_ & 2) != 0) {
    uVar1 = uVar1 & 0xffff00ff;
   }
   if ((DAT_11816098._1_1_ & 2) != 0) {
    uVar1 = uVar2 | uVar1;
   }
   if ((DAT_11816098._1_1_ & 2) != 0) {
    *puVar3 = uVar1;
   }
  }
  *(undefined4 *)(param_1 + 0x10) = 7;
 }
 return;
}

/* @@ 0x11804824 sub_11804824 | 1808B | ghidra | callers(1): sub_11804F34 */
void sub_11804824(float param_1,float *param_2,undefined8 param_3)
{
 bool bVar1;
 uint uVar2;
 float fVar3;
 ulonglong uVar4;
 float fVar5;
 fVar3 = (float)param_3 * (float)param_3 * 0.001 + DAT_1182d5c4 * 0.999;
 DAT_1182d5c4 = fVar3;
 if ((int)param_2[5] < 1) {
  param_1 = param_2[4];
  bVar1 = 4 < (int)param_1 - 1U;
  uVar2 = DAT_1182d5cc;
 }
 else {
  param_2[5] = (float)((int)param_2[5] + -1);
  bVar1 = true;
  uVar2 = (uint)((ulonglong)param_3 >> 0x20);
 }
 if (!bVar1) {
  param_1 = (float)((int)param_1 * 4 + -4);
 }
 if (!bVar1) {
          /* WARNING: Switch is manually overridden */
  switch(*(undefined4 *)
      (__switch_tables + (int)param_1 + -((uint)(__switch_tables + (int)param_1) & 3))) {
  case 0x118048ac:
   if ((int)uVar2 < 0xff) {
    fVar3 = sub_11814F80(fVar3);
    fVar3 = fVar3 * 10.0 * 1.06;
    param_2[2] = fVar3;
    if (DAT_1182d5c8 - fVar3 <= *param_2) {
     DAT_11816098._0_1_ = (undefined1)DAT_1182d5cc;
     DAT_11816098._1_1_ = DAT_11816098._1_1_ & 0xfc;
     _LAB_11816020 = (DAT_1182d5cc & 0xff) << 8 | _LAB_11816020 & 0xffff00ff;
     sub_11804748((int)param_2,6);
    }
    param_2[5] = 1.68156e-42;
    DAT_1182d5cc = DAT_1182d5cc + 1;
    _LAB_11816020 = (DAT_1182d5cc & 0xff) << 8 | _LAB_11816020 & 0xffff00ff;
   }
   else {
    DAT_11816098._1_1_ = DAT_11816098._1_1_ & 0xfe | 2;
    sub_11804748((int)param_2,6);
   }
   break;
  case 0x118049dc:
   if ((int)uVar2 < 0xff) {
    fVar3 = sub_11814F80(fVar3);
    fVar3 = fVar3 * 10.0 * 1.06;
    param_2[2] = fVar3;
    fVar3 = DAT_1182d5c8 - fVar3;
    fVar5 = *param_2;
    if (fVar3 < fVar5) {
     DAT_1182d5cc = _DAT_1182d5d0;
     sub_11804748((int)param_2,5);
     param_2[5] = 4.03574e-41;
     uVar2 = DAT_1182d5cc;
    }
    else {
     if (fVar5 + 0.5 < fVar3) {
      _DAT_1182d5d0 = DAT_1182d5cc;
     }
     fVar3 = fVar3 - fVar5;
     bVar1 = fVar3 < 1.5;
     if (bVar1) {
      DAT_1182d5cc = DAT_1182d5cc + 8;
     }
     if (!bVar1 && fVar3 >= 5.0) {
      DAT_1182d5cc = DAT_1182d5cc + 0x20;
     }
     if (!bVar1 && (bVar1 || fVar3 < 5.0)) {
      DAT_1182d5cc = DAT_1182d5cc + 0x10;
     }
     uVar2 = DAT_1182d5cc;
     param_2[5] = 1.00893e-41;
    }
    _LAB_11816020 = (uVar2 & 0xff) << 8 | _LAB_11816020 & 0xffff00ff;
   }
   else {
    DAT_11816098._1_1_ = DAT_11816098._1_1_ & 0xfe | 2;
    sub_11804748((int)param_2,6);
   }
   break;
  case 0x11804b54:
   if ((int)uVar2 < 7) {
    fVar3 = sub_11814F80(fVar3);
    *(float *)(DAT_1182d5cc * 4 + 0x11816140) = fVar3 * 10.0 * 1.06;
    DAT_1182d5cc = DAT_1182d5cc + 1;
    uVar4 = CONCAT44(_LAB_1181601c,_DAT_1182d5d4) & 0xffffffff000003ff;
    _LAB_1181601c = (uint)uVar4 | (uint)(uVar4 >> 0x20) & 0xfffffc00;
    sub_11803F30();
    _DAT_1182d5d4 = _DAT_1182d5d4 + 1;
    param_2[5] = 3.36312e-42;
   }
   else {
    c6000_sploopd(0xe,0);
    c6000_spmask(0x25);
    uVar2 = (uint)(fRam11816144 < fRam11816140);
    fVar3 = fRam11816140;
    if (fRam11816144 < fRam11816140) {
     fVar3 = fRam11816144;
    }
    if (fRam11816148 < fVar3) {
     uVar2 = 2;
     fVar3 = fRam11816148;
    }
    c6000_spkernel(0);
    if (DAT_1182d5c8 - fVar3 < 10.0) {
     DAT_11816098._1_1_ = DAT_11816098._1_1_ & 0xfe | 2;
     sub_11804748((int)param_2,6);
    }
    else {
     fVar5 = *(float *)(uVar2 * 4 + 0x11816140);
     uRam1182d5b4 = uVar2;
     if (uVar2 != 0 && fVar5 <= fVar3 + 1.0) {
      c6000_sploopw(9,0xc);
      c6000_spmask(1);
      uRam1182d5b4 = uVar2 - 1;
      c6000_spkernel(0);
     }
     if (fVar5 <= fVar3 + 1.0) {
      c6000_sploopw(9,0xc);
      c6000_spmask(1);
      uVar2 = uVar2 + 1;
      c6000_spkernel(0);
     }
     uRam1182d5bc = (uRam1182d5b4 + uVar2 >> 1) + 0x129;
     uRam1182d5c0 = *(undefined4 *)(((int)((uRam1182d5b4 + uVar2) * 2) >> 2) * 4 + 0x11816140);
     _LAB_1181601c = uRam1182d5bc & 0x3ff | _LAB_1181601c & 0xfffffc00;
     uRam1182d5b8 = uVar2;
     _DAT_1182d5d4 = uRam1182d5bc;
     sub_11803F30();
     param_2[5] = 8.40779e-42;
     _LAB_11816020 = _LAB_11816020 & 0xffff00ff;
     DAT_1182d5c4 = 0.0;
     DAT_1182d5cc = 0;
     sub_11804748((int)param_2,4);
    }
   }
   break;
  case 0x11804e20:
   fVar3 = sub_11814F80(fVar3);
   fVar3 = fVar3 * 10.0 * 1.06;
   DAT_1182d5c8 = fVar3;
   if (fVar3 < -25.0) {
    DAT_11816098._1_1_ = DAT_11816098._1_1_ & 0xfe | 2;
    sub_11804748((int)param_2,6);
   }
   else {
    param_2[1] = fVar3;
    _LAB_11816000 = _LAB_11816000 | 0x40;
    _LAB_1181601c = _LAB_1181601c & 0xff7efc00 | 0x20000;
    fRam1182d5ac = fVar3;
    sub_11803F30();
    _DAT_1182d5d4 = 0x129;
    DAT_1182d5cc = 0;
    sub_11804748((int)param_2,3);
    param_2[5] = 3.36312e-42;
   }
   break;
  case 0x11804f12:
   sub_11804748((int)param_2,2);
   param_2[5] = 1.68156e-41;
  }
 }
 return;
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* State 3 of the test, after 7 notch positions. m[k] = level in dB at position k,
 float m[7] at 0x11816140 (A5, B8). */
/* 0x11804B5C-0x11804BB8: SPLOOPD ii = 14, ILC = 2, so 3 passes, two values per pass.
 Registers: B8 = minimum, A3 (then A6) = its index, A4 = 1, 3, 5. The load at 0x11804B98 is protected
 (.fphead p), so the compare at 0x11804BA0 sees the new minimum.
 Wrong above: only m[1] and m[2] are compared. */
float min = m[0];
int   idx = 0;
for (k = 1; k < 7; k++)
  if (min > m[k]) {
    min = m[k];
    idx = k;
  }
if (total_db - min < 10.0) {        /* 0x1182D5C8; notch removes less than 10 dB: error, state 6 */
  ...
}
float limit = min + 1.0f;           /* B5; calculated in double */
/* 0x11804C34-0x11804C6C: SPLOOPW ii = 9 on A0, do-while: search down from the minimum. The next pass
 starts before the test is ready, but its load and index copy are conditional on A0.
 Registers: A5/A4 = index, B7 = value. Wrong above: one step only, without the test. */
int lo = idx;
if (idx > 0) {                      /* m[idx] <= limit is always true */
  do {
    lo--;
  } while (lo > 0 && m[lo] <= limit);
}
/* 0x11804C70-0x11804CB8: the same upwards. There is no test of idx < 6 before the first step, so
 m[7] (0x1181615C) can be read; its value has no effect because hi = 7 ends the loop. */
int hi = idx;
do {
  hi++;
} while (hi < 7 && m[hi] <= limit);
/* lo and hi are the first positions above the limit on each side (or 0 and 7) */
/* 0x11804CC0-0x11804D14: C above is right here: centre of the range */
*(int *)0x1182D5B4 = lo;
*(int *)0x1182D5B8 = hi;
notch_pos = ((lo + hi) >> 1) + 297; /* 0x129; stored at 0x1182D5D4 and 0x1182D5BC */
*(float *)0x1182D5C0 = m[(lo + hi) >> 1];
*(uint32_t *)0x1181601C = (*(uint32_t *)0x1181601C & ~0x3FFu) | (notch_pos & 0x3FF);
manual_notch_design();

/* @@ 0x11804F34 sub_11804F34 | 60B | ghidra | callers(0):  */
float sub_11804F34(float param_1)
{
 undefined4 in_B5;
 sub_11804824(0.25,(float *)&DAT_11816d40,CONCAT44(in_B5,param_1 * 0.25));
 return param_1 * 0.25;
}

/* @@ 0x11804F70 sub_11804F70 | 4B | ghidra | callers(0):  */
undefined4 sub_11804F70(void)
{
 return 0;
}

/* @@ 0x11804F74 sub_11804F74 | 48B | ghidra | callers(0):  */
void sub_11804F74(int param_1,uint param_2)
{
 if ((param_1 != 0) && (*(undefined4 *)(param_1 + 4) = 0, (param_2 & 1) != 0)) {
  sub_11815F20(param_1);
 }
 return;
}

/* @@ 0x11804FA4 sub_11804FA4 | 40B | ghidra | callers(0):  */
undefined4 sub_11804FA4(void)
{
 bool bVar1;
 bVar1 = DAT_1182d78c < 1;
 DAT_1182d78c = DAT_1182d78c + -1;
 if (bVar1) {
  PTR_sub_11804F70_1182d784 = PTR_sub_11804FA4_1182d6b4;
  DAT_1182d78c = 0;
 }
 return 0;
}

/* @@ 0x11804FCC sub_11804FCC | 4B | ghidra | callers(0):  */
void sub_11804FCC(void)
{
 return;
}

/* @@ 0x11804FD0 sub_11804FD0 | 20B | ghidra | callers(0):  */
void sub_11804FD0(int param_1)
{
 sub_118140C4(param_1 << 0x10,0x10000);
 return;
}

/* @@ 0x11804FE4 sub_11804FE4 | 164B | ghidra | callers(1): sub_11805088 */
void sub_11804FE4(void)
{
 uint uVar1;
 if (*(int *)(pGPIO_REGS + 0x98) << 7 < 0) {
  *(uint *)(pGPIO_REGS + 0x8c) = *(uint *)(pGPIO_REGS + 0x8c) & 0xffbfffff;
  uVar1 = 2;
  do {
   sub_118140C4(uVar1 << 0x10,0x10000);
   uVar1 = uVar1 + 1;
  } while (uVar1 < 4);
  DAT_1182d6ba = 0;
  DAT_1182dab0 = 0;
  *(uint *)(pGPIO_REGS + 0x8c) = *(uint *)(pGPIO_REGS + 0x8c) | 0x400000;
 }
 return;
}

/* @@ 0x11805088 sub_11805088 | 48B | ghidra | callers(0):  */
void sub_11805088(undefined4 param_1)
{
 DAT_11816d04 = DAT_1181606c;
 DAT_1181606c = param_1;
 sub_11804FE4();
 return;
}

/* @@ 0x118050B8 sub_118050B8 | 328B | ghidra | callers(1): sub_11804FE4 */
/* WARNING: Restarted to delay deadcode elimination for space: ram */
void sub_118050B8(uint param_1)
{
 char cVar1;
 int iVar2;
 uint uVar3;
 DAT_11816d00 = DAT_11816068;
 uVar3 = param_1 & 1;
 iVar2 = uVar3 * 5;
 if (*(char *)(iVar2 + 0x11822f3b) < '0' || '9' < *(char *)(iVar2 + 0x11822f3b)) {
  cVar1 = *(char *)(uVar3 * 5 + 0x11822f3b);
  if (cVar1 < 'A' || 'F' < cVar1) {
   if (cVar1 < 'g' && '`' < cVar1) {
    DAT_118160a0._3_1_ = cVar1 - 7U & 0xf | DAT_118160a0._3_1_ & 0xf0;
   }
   else {
    DAT_118160a0._3_1_ = DAT_118160a0._3_1_ & 0xf0;
   }
  }
  else {
   DAT_118160a0._3_1_ = cVar1 - 7U & 0xf | DAT_118160a0._3_1_ & 0xf0;
  }
 }
 else {
  DAT_118160a0._3_1_ = *(byte *)(uVar3 * 5 + 0x11822f3b) & 0xf | DAT_118160a0._3_1_ & 0xf0;
 }
 DAT_118160a0._4_4_ = DAT_118160a0._4_4_ + 1;
 DAT_11816068 = param_1;
 DAT_118160a0._0_1_ = *(undefined1 *)(iVar2 + 0x11822f3a);
 DAT_118160a0._1_1_ = *(undefined1 *)(iVar2 + 0x11822f39);
 DAT_118160a0._2_1_ = *(undefined1 *)(iVar2 + 0x11822f38);
 return;
}

