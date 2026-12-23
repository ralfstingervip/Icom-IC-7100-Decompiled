/* @@ 0x11807338 sub_11807338 | 3020B | ghidra | callers(1): sub_11807F04 */
/* WARNING: Heritage AFTER dead removal. Example location: r0x1181600c : 0x11807448 */
/* WARNING: Restarted to delay deadcode elimination for space: ram */
/* WARNING: C6000 same-packet hazard at 11807d28, 11807d7c, 11807e00: an instruction reads a
 register before an earlier write to it takes effect, in its execute packet or while a late result
 is in flight, so this C may be wrong (issues #71, #152) */
void sub_11807338(undefined4 param_1,undefined4 param_2,ulonglong param_3)
{
 float *pfVar1;
 undefined *puVar2;
 float fVar3;
 bool bVar4;
 bool bVar5;
 bool bVar6;
 bool bVar7;
 uint uVar8;
 int iVar9;
 short *psVar10;
 undefined8 uVar11;
 undefined8 *puVar12;
 float fVar13;
 float *pfVar14;
 ulonglong *puVar15;
 ulonglong *puVar16;
 ulonglong *puVar17;
 short *psVar18;
 uint uVar19;
 int iVar20;
 undefined4 *puVar21;
 uint uVar22;
 uint uVar23;
 uint uVar24;
 float fVar25;
 undefined8 uVar26;
 ulonglong uVar27;
 ulonglong uVar28;
 ulonglong uVar29;
 undefined8 *puVar30;
 undefined8 *puVar31;
 float *pfVar32;
 ulonglong *puVar33;
 undefined8 *puVar34;
 float fVar35;
 ulonglong *puVar36;
 uint in_B26;
 ulonglong *puStack_14;
 undefined4 uStack_10;
 undefined2 uStack_c;
 puVar36 = (ulonglong *)PTR_DAT_11817018;
 bVar7 = false;
 uVar19 = _LAB_1181600c & 0x3f;
 iVar20 = (int)(_LAB_1181600c << 8) >> 0x13;
 psVar18 = &DAT_11817020;
 if (uVar19 < 0xb) {
  in_B26 = (uint)DAT_11817020;
 }
 puVar21 = &DAT_1181701c;
 if (uVar19 >= 0xb) {
  if (uVar19 < 0x18) {
   DAT_1182d6f4 = 2;
   DAT_1182d6f8 = 0x40000000;
  }
  else {
   if (0x1d < uVar19) {
    DAT_1182d6f8 = 0x3f800000;
   }
   else {
    DAT_1182d6f8 = 0x40000000;
   }
   DAT_1182d6f4 = 0x1d >= uVar19;
  }
  DAT_1181701c = *(undefined4 *)((uint)DAT_1182d6f4 * 4 + 0x11822f08);
  c6000_sploopd(6,0);
  c6000_spmask(0x10);
  c6000_spmask(4);
  c6000_spmask(1);
  c6000_spmask(4);
  c6000_spmask(1);
  c6000_spkernel(0);
  puVar2 = PTR_DAT_11817018 + 8;
  *(undefined8 *)PTR_DAT_11817018 = *(undefined8 *)((uint)DAT_1182d6f4 * 0x50 + 0x118212a8);
  param_3 = ZEXT48(puVar2);
  DAT_11817020 = 5;
  in_B26 = 5;
 }
 bVar5 = uVar19 < 0xb;
 uVar22 = (uint)bVar5;
 uVar24 = (_LAB_1181600c & 0x3ff) >> 9;
 if (bVar5 && iVar20 < 0xe7) {
  if ((int)(_LAB_1181600c << 0x15) < 0) {
   puVar30 = (undefined8 *)(uVar19 * 0x60 + 0x1181e110);
   psVar10 = (short *)(uVar19 * 0x60 + 0x1181e530);
   puVar33 = (ulonglong *)(uVar19 * 0x60 + 0x1181e950);
   DAT_1181701c = *(undefined4 *)(uVar19 * 4 + 0x11822818);
  }
  else {
   puVar30 = (undefined8 *)(uVar19 * 0x60 + 0x1181ed70);
   psVar10 = (short *)(uVar19 * 0x60 + 0x1181f190);
   puVar33 = (ulonglong *)(uVar19 * 0x60 + 0x1181f5b0);
   DAT_1181701c = *(undefined4 *)(uVar19 * 4 + 0x11822938);
  }
  uVar24 = (_LAB_1181600c & 0x3ff) >> 9;
  puVar31 = (undefined8 *)0x3f800000;
  uVar29 = 0x60bf800000;
  if (-1 < (int)(_LAB_1181600c << 0x16)) {
   uVar29 = 0x603f800000;
  }
  fVar13 = (float)uVar29;
  puVar16 = (ulonglong *)0x0;
  puVar17 = (ulonglong *)(float)((double)(iVar20 - 10U & 0xff) + 1.0);
  uVar27 = CONCAT44((_LAB_1181600c & 0x7ff) >> 10,fVar13) ^ 0x180000000;
  puVar34 = puVar31;
  if (((uint)(uVar19 < 3) & (uint)(uVar27 >> 0x20)) == 0) {
   iVar9 = (int)(uVar29 >> 0x20);
   bVar4 = (int)puVar36 - (int)puVar30 < iVar9;
   bVar6 = (int)puVar33 - (int)puVar36 < 0xc0;
   puVar12 = (undefined8 *)(uint)(bVar6 && (int)puVar36 - (int)puVar33 < iVar9);
   in_B26 = ((int)puVar30 - (int)puVar36 < 0xc0 && bVar4) ^ 1;
   uVar8 = (((int)puVar36 - (int)psVar10 < iVar9 && (int)psVar10 - (int)puVar36 < 0xc0) ^ 1) &
       ((uint)puVar12 ^ 1) & in_B26;
   puVar2 = (undefined *)(uint)bVar6;
   puVar16 = (ulonglong *)(uint)bVar4;
   if (uVar8 == 0) {
    uVar29 = CONCAT44(psVar10,fVar13);
    in_B26 = 0xc;
    puVar12 = puVar30;
    puVar2 = (undefined *)puVar36;
    puVar16 = puVar33;
   }
   param_3 = CONCAT44(puVar2,puVar12);
   uVar23 = in_B26;
   if (uVar8 == 0) {
    do {
     uVar23 = uVar23 - 1;
     puVar15 = (ulonglong *)(param_3 >> 0x20);
     uVar11 = *(undefined8 *)param_3;
     puVar30 = (undefined8 *)(uVar29 >> 0x20);
     fVar35 = (float)uVar29;
     uVar29 = CONCAT44(puVar30 + 1,fVar35);
     uVar26 = *puVar30;
     *puVar15 = CONCAT44(-fVar13 * ((float)((ulonglong)uVar11 >> 0x20) +
                    (float)puVar17 * (float)uVar11),
               (float)((ulonglong)uVar26 >> 0x20) + (float)uVar26 * (float)puVar17) ^
          0x80000000;
     param_3 = CONCAT44(puVar15 + 2,(undefined8 *)param_3 + 1);
     uVar27 = *puVar16;
     if (uVar23 == 0) break;
     puVar16 = puVar16 + 1;
    } while (-1 < (int)uVar23);
    puVar15[1] = CONCAT44(fVar35 * ((float)(uVar27 >> 0x20) + (float)uVar27 * (float)puVar17),
               0x3f800000);
    bVar4 = true;
    puVar16 = puVar17;
   }
   else {
    bVar4 = false;
    fVar35 = (float)uVar29;
    c6000_sploopd(5,0);
    puVar31 = puVar30 + 1;
    puVar16 = puVar33 + 1;
    param_3 = *puVar33;
    c6000_spmask(1);
    c6000_spmask(2);
    puVar33 = (ulonglong *)0x0;
    puVar34 = (undefined8 *)0x80000000;
    c6000_spmask(1);
    c6000_spmask(0xc);
    in_B26 = 0xc;
    uVar29 = CONCAT44(-fVar13 * ((float)((ulonglong)*puVar30 >> 0x20) +
                  (float)*puVar30 * (float)puVar17),
             (float)((ulonglong)*(undefined8 *)psVar10 >> 0x20) +
             (float)*(undefined8 *)psVar10 * (float)puVar17) ^ 0x80000000;
    *puVar36 = uVar29;
    c6000_spkernel(0x30);
    *(ulonglong *)((int)puVar36 + 8) =
      CONCAT44(fVar35 * ((float)(param_3 >> 0x20) + (float)puVar17 * (float)param_3),
           0x3f800000);
    bVar7 = true;
   }
   DAT_11817020 = 0xc;
   uVar27 = 0x1181701c;
   psVar10 = &DAT_11817020;
   if ((bVar4) || (puVar30 = puVar31, bVar7)) goto LAB_118078e0;
  }
  if ((int)puVar36 - (int)psVar10 < 0x40 && (int)psVar10 - (int)puVar36 < 0x80 ||
    ((int)puVar33 - (int)puVar36 < 0x80 && (int)puVar36 - (int)puVar33 < 0x40 ||
    (int)puVar30 - (int)puVar36 < 0x80 && (int)puVar36 - (int)puVar30 < 0x40)) {
   param_3 = CONCAT44(puVar36,puVar30);
   in_B26 = 8;
   uVar8 = in_B26;
   do {
    uVar8 = uVar8 - 1;
    puVar30 = (undefined8 *)(param_3 >> 0x20);
    uVar11 = *(undefined8 *)param_3;
    *puVar30 = CONCAT44((float)uVar27 *
              ((float)((ulonglong)uVar11 >> 0x20) + (float)puVar17 * (float)uVar11),
              ((uint)puVar16 | 0x80000000) ^
              (uint)((float)((ulonglong)*(undefined8 *)psVar10 >> 0x20) +
                 (float)*(undefined8 *)psVar10 * (float)puVar17));
    param_3 = CONCAT44(puVar30 + 2,(undefined8 *)param_3 + 1);
    uVar28 = *puVar33;
    if (uVar8 == 0) break;
    puVar33 = puVar33 + 1;
    psVar10 = psVar10 + 4;
   } while (-1 < (int)uVar8);
   puVar30[1] = CONCAT44((float)uVar29 *
              ((float)(uVar28 >> 0x20) + (float)uVar28 * (float)puVar17),puVar34);
   DAT_11817020 = 8;
  }
  else {
   in_B26 = 8;
   c6000_sploopd(5,0);
   param_3 = *puVar33;
   c6000_spmask(1);
   c6000_spmask(2);
   c6000_spmask(1);
   c6000_spmask(0xc);
   *puVar36 = CONCAT44((float)uVar27 *
             ((float)((ulonglong)*puVar30 >> 0x20) + (float)*puVar30 * (float)puVar17),
             (float)((ulonglong)*(undefined8 *)psVar10 >> 0x20) +
             (float)*(undefined8 *)psVar10 * (float)puVar17) ^ 0x80000000;
   c6000_spkernel(0x30);
   *(ulonglong *)((int)puVar36 + 8) =
     CONCAT44((float)uVar29 * ((float)(param_3 >> 0x20) + (float)puVar17 * (float)param_3),
          puVar34);
   DAT_11817020 = 8;
  }
 }
LAB_118078e0:
 uStack_10 = DAT_1181701c;
 fVar13 = (float)param_3;
 if (bVar5 && (0xe6 < iVar20 && iVar20 < 0x15f)) {
  uVar8 = sub_11815560(iVar20 - 0xbe,5,(int)(float)param_3);
  uVar23 = uVar19 & 0xff;
  uStack_10 = *(undefined4 *)(uVar23 * 4 + 0x11822998);
  fVar35 = -1.0;
  if (uVar24 == 0) {
   fVar35 = 1.0;
  }
  fVar25 = (float)(uVar8 & 0xff) + 1.0;
  iVar9 = uVar23 * 0x60;
  if (((int)(puVar36 + uVar23 * -0xc + -0x23040c6) < 0xbc &&
    iVar9 + (0x11820630 - (int)puVar36) < 0xc0 ||
    iVar9 + (0x1181fdf0 - (int)puVar36) < 0xc0 &&
    (int)(puVar36 + uVar23 * -0xc + -0x2303fbe) < 0xbc) ||
    (int)(puVar36 + uVar23 * -0xc + -0x2304042) < 0xbc &&
    iVar9 + (0x11820210 - (int)puVar36) < 0xc0) {
   iVar9 = uVar23 * 0x60;
   in_B26 = 0xc;
   puVar30 = (undefined8 *)(iVar9 + 0x11820630);
   puVar33 = puVar36;
   uVar8 = in_B26;
   puVar31 = (undefined8 *)(iVar9 + 0x1181fdf0);
   puVar34 = (undefined8 *)(iVar9 + 0x11820210);
   do {
    puVar16 = puVar33;
    uVar8 = uVar8 - 1;
    *puVar16 = CONCAT44(-fVar35 * ((float)((ulonglong)*puVar31 >> 0x20) +
                   fVar25 * (float)*puVar31),
              (float)((ulonglong)*puVar34 >> 0x20) + (float)*puVar34 * fVar25) ^
         0x80000000;
    uVar11 = *puVar30;
    if (uVar8 == 0) break;
    puVar30 = puVar30 + 1;
    puVar33 = puVar16 + 2;
    puVar31 = puVar31 + 1;
    puVar34 = puVar34 + 1;
   } while (-1 < (int)uVar8);
   puVar16[1] = CONCAT44(fVar35 * ((float)((ulonglong)uVar11 >> 0x20) + fVar25 * (float)uVar11),
              0x3f800000);
   *psVar18 = 0xc;
   *puVar21 = uStack_10;
   fVar13 = fVar25;
  }
  else {
   in_B26 = 0xc;
   iVar9 = uVar23 * 0x60;
   c6000_sploopd(4,0);
   c6000_spmask(1);
   uVar11 = *(undefined8 *)(iVar9 + 0x1181fdf0);
   c6000_spmask(1);
   fVar13 = fVar25 * (float)*(undefined8 *)(iVar9 + 0x11820630);
   c6000_spmask(1);
   fVar3 = (float)((ulonglong)*(undefined8 *)(iVar9 + 0x11820210) >> 0x20) +
       fVar25 * (float)*(undefined8 *)(iVar9 + 0x11820210);
   c6000_spmask(8);
   c6000_spmask(0x24);
   puVar36[1] = CONCAT44(fVar35 * fVar3,0x3f800000);
   c6000_spkernel(8);
   *puVar36 = CONCAT44(-fVar35 * ((float)((ulonglong)uVar11 >> 0x20) + (float)uVar11 * fVar25),
             fVar3) ^ 0x80000000;
   *psVar18 = 0xc;
   *puVar21 = uStack_10;
  }
 }
 if ((uVar22 & 0x15e < iVar20) != 0) {
  uVar22 = sub_11815560(iVar20 - 0xca,5,(int)fVar13);
  uVar19 = uVar19 & 0xff;
  uStack_10 = *(undefined4 *)(uVar19 * 4 + 0x11822968);
  *puVar21 = uStack_10;
  fVar13 = -1.0;
  if (uVar24 == 0) {
   fVar13 = 1.0;
  }
  fVar35 = (float)((double)(uVar22 & 0xff) + 1.0);
  *psVar18 = 0xc;
  if ((int)(puVar36 + uVar19 * -0xc + -0x2303f3a) < 0xbc &&
    (int)(uVar19 * 0x60 + (0x1181f9d0 - (int)puVar36)) < 0xc0 ||
    ((int)((0x1181dae0 - (int)puVar36) + uVar19 * 0x90) < 0xc0 &&
    (int)(puVar36 + uVar19 * -0x12 + -0x2303b5c) < 0x11c ||
    (int)(uVar19 * 0x90 + (0x1181d4b0 - (int)puVar36)) < 0xc0 &&
    (int)(puVar36 + uVar19 * -0x12 + -0x2303a96) < 0x11c)) {
   in_B26 = 0xc;
   pfVar32 = (float *)(uVar19 * 0x90 + 0x1181dae0);
   pfVar14 = (float *)(uVar19 * 0x90 + 0x1181d4b0);
   puVar33 = puVar36;
   puVar30 = (undefined8 *)(uVar19 * 0x60 + 0x1181f9d0);
   uVar19 = in_B26;
   do {
    puVar16 = puVar33;
    uVar19 = uVar19 - 1;
    *puVar16 = CONCAT44(-fVar13 * ((float)((ulonglong)*(undefined8 *)(pfVar14 + 1) >> 0x20) +
                   fVar35 * *pfVar14 + fVar35 * fVar35 * fVar35 * *pfVar14),
              (float)((ulonglong)*puVar30 >> 0x20) + (float)*puVar30 * fVar35) ^
         0x80000000;
    pfVar1 = pfVar32 + 1;
    fVar25 = *pfVar32;
    if (uVar19 == 0) break;
    pfVar32 = pfVar32 + 3;
    pfVar14 = pfVar14 + 3;
    puVar33 = puVar16 + 2;
    puVar30 = puVar30 + 1;
   } while (-1 < (int)uVar19);
   puVar16[1] = CONCAT44(fVar13 * ((float)((ulonglong)*(undefined8 *)pfVar1 >> 0x20) +
                  fVar25 * fVar35 + fVar25 * fVar35 * fVar35),0x3f800000);
  }
  else {
   iVar20 = uVar19 * 0x90;
   c6000_sploopd(6,0);
   c6000_spmask(3);
   c6000_spmask(2);
   c6000_spmask(3);
   c6000_spmask(1);
   uVar26 = *(undefined8 *)(iVar20 + 0x1181dae4);
   c6000_spmask(10);
   fVar25 = fVar35 * (float)uVar26;
   uVar11 = *(undefined8 *)(uVar19 * 0x60 + 0x1181f9d0);
   c6000_spmask(1);
   fVar35 = -fVar13 * ((float)((ulonglong)*(undefined8 *)(iVar20 + 0x1181d4b4) >> 0x20) +
            fVar35 * *(float *)(iVar20 + 0x1181dae0) + fVar25);
   c6000_spmask(10);
   in_B26 = 0xc;
   *puVar36 = CONCAT44(fVar35,fVar35) ^ 0x80000000;
   c6000_spkernel(0x34);
   puVar36[1] = CONCAT44(fVar13 * ((float)((ulonglong)uVar26 >> 0x20) + (float)uVar11 + fVar25),
              0x3f800000);
  }
 }
 uStack_c = (undefined2)in_B26;
 puStack_14 = puVar36;
 sub_118004D8(&DAT_11816f10,(int *)&puStack_14);
 if (0 < DAT_11816f10) {
  c6000_sploop(1,0);
  *DAT_11816f34 = 0;
  c6000_spkernel(0x20);
 }
 return;
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* void if_filter_design_fixed(void)       command word 0x21 at 0x1181600C
 Descriptor at 0x11817018: float *coef, float gain (0x1181701C), int16 n (0x11817020).
 Every section is 4 floats: c[0] = -a2, c[1] = -a1, c[2] = b2, c[3] = b1 (see 1180082C.c).
 Checked by computing the responses: all tested filters are stable, have a gain of 1.0 and a -6 dB
 width of about index * 50 Hz (57 to 540 Hz). */
uint32_t cmd  = *(uint32_t *)0x1181600C;
int idx   = cmd & 0x3F;
int shift = (int)(cmd << 8) >> 19;              /* bits 11-23, signed */
float sgn = (cmd & 0x200) ? -1.0f : 1.0f;       /* b9: sideband, mirrors the filter */
int  b10  = (cmd >> 10) & 1;                    /* shape: 0 = sharper */
float *coef = desc->coef;
float gain = desc->gain;                        /* used as they are if no branch below is taken */
int   n    = desc->n;
/* 0x118073EE-0x11807434: FM filter, idx >= 11. SPLOOPD ii = 6, ILC = 9, so 10 passes of 8 bytes.
 Registers: A3 = source, A6 = destination. Wrong above: only the first doubleword is copied. */
if (idx > 10) {
  int k = (idx < 24) ? 2 : (idx < 30) ? 1 : 0;        /* 0x1182D6F4 */
  *(float *)0x1182D6F8 = (idx < 30) ? 2.0f : 1.0f;    /* discriminator gain */
  const float *src = (float *)(0x118212A8 + k * 0x50);
  for (i = 0; i < 20; i++)
    coef[i] = src[i];
  n    = 5;
  gain = ((float *)0x11822F08)[k];
}
/* 0x11807480-0x118078D8: idx 1-10, shift <= 230, linear tables.
 Four loops with the same result, selected by overlap of coef with the tables and by the count:
  0x11807610-0x11807674  normal loop, 12 passes     0x118076B0-0x11807724  SPLOOPD ii = 5, ILC = 11, 12 passes
  0x118077E0-0x11807844  normal loop, 8 passes      0x11807864-0x118078CC  SPLOOPD ii = 5, ILC = 7, 8 passes
 Registers: B8 = tabA, A4 = tabB, B16 = tabC, B24 = coef, A16 = t, B6 = sgn, B4 = -sgn.
 Wrong above: the SPLOOPs show one pass only, and the values of the sections are mixed. */
if (idx < 11 && shift < 231) {
  float t = (float)(((shift - 10) & 0xFF) + 1.0);
  const float *tabA = (float *)((b10 ? 0x1181E110 : 0x1181ED70) + idx * 96);
  const float *tabB = (float *)((b10 ? 0x1181E530 : 0x1181F190) + idx * 96);
  const float *tabC = (float *)((b10 ? 0x1181E950 : 0x1181F5B0) + idx * 96);
  gain = ((float *)(b10 ? 0x11822818 : 0x11822938))[idx];
  n = (idx < 3 && !b10) ? 8 : 12;
  for (i = 0; i < n; i++) {
    coef[4*i + 0] = -(tabB[2*i + 1] + t * tabB[2*i]);
    coef[4*i + 1] = -sgn * (tabA[2*i + 1] + t * tabA[2*i]);
    coef[4*i + 2] = 1.0f;
    coef[4*i + 3] = sgn * (tabC[2*i + 1] + t * tabC[2*i]);
  }
}
/* 0x118078FC-0x11807B8C: idx 1-10, shift 231..350, linear tables. Same formula, 12 sections.
 Loops 0x11807A64-0x11807ACC (normal, coef overlaps a table) and 0x11807B00-0x11807B80 (SPLOOPD
 ii = 4, ILC = 11, 12 passes).
 0x11807B54 reads the OLD A3 = sum of tabC (0x11807B44); the sum of tabB (0x11807B48) arrives one cycle
 later and goes to coef[0]. Wrong above: one pass only, tabB used for coef[3]. */
if (idx < 11 && shift > 230 && shift < 351) {
  float t = 1.0f + (float)(((shift - 190) / 5) & 0xFF);
  const float *tabA = (float *)(0x1181FDF0 + idx * 96);
  const float *tabB = (float *)(0x11820210 + idx * 96);
  const float *tabC = (float *)(0x11820630 + idx * 96);
  gain = ((float *)0x11822998)[idx];
  n = 12;
  for (i = 0; i < 12; i++) {
    coef[4*i + 0] = -(tabB[2*i + 1] + t * tabB[2*i]);
    coef[4*i + 1] = -sgn * (tabA[2*i + 1] + t * tabA[2*i]);
    coef[4*i + 2] = 1.0f;
    coef[4*i + 3] = sgn * (tabC[2*i + 1] + t * tabC[2*i]);
  }
}
/* 0x11807BA4-0x11807E90: idx 1-10, shift >= 351. tabA and tabC are QUADRATIC (3 floats per section),
 tabB is linear. Loops 0x11807D24-0x11807DB0 (normal, overlap) and 0x11807DE4-0x11807E90 (SPLOOPD
 ii = 6, ILC = 11, 12 passes).
 The overlapping loads LDNDW [1],[2] and LDW [0] into the same register (0x11807D24/28, 0x11807D78/7C,
 0x11807DEC/0x11807E00) arrive one cycle apart, so 0x11807D30, 0x11807D84 and 0x11807E24 multiply [1]
 and the next instruction multiplies [0].
 Wrong above: element [0] is used for both products, which gives t^3 and t terms.
 Registers: A8/B19 = t, A9/B20 = t*t, B6 = sgn, B21 = -sgn, B8 = 1.0. */
if (idx < 11 && shift > 350) {
  float t = (float)((((shift - 202) / 5) & 0xFF) + 1.0);
  const float *tabA = (float *)(0x1181D4B0 + idx * 144);
  const float *tabB = (float *)(0x1181F9D0 + idx * 96);
  const float *tabC = (float *)(0x1181DAE0 + idx * 144);
  gain = ((float *)0x11822968)[idx];
  n = 12;
  for (i = 0; i < 12; i++) {
    coef[4*i + 0] = -(tabB[2*i + 1] + t * tabB[2*i]);
    coef[4*i + 1] = -sgn * (t*t * tabA[3*i] + t * tabA[3*i + 1] + tabA[3*i + 2]);
    coef[4*i + 2] = 1.0f;
    coef[4*i + 3] = sgn * (t*t * tabC[3*i] + t * tabC[3*i + 1] + tabC[3*i + 2]);
  }
}
desc->gain = gain;
desc->n = n;
filter_load_iir((filter *)0x11816F10, &(struct { float *c; float g; int16_t n; }){ coef, gain, n });
/* 0x11807EE6-0x11807EF0: clears the filter state. SPLOOP ii = 1, ILC = n passes of 8 bytes.
 Wrong above: one pass only. */
filter *f = (filter *)0x11816F10;
for (i = 0; i < 2 * f->n; i++)
  f->state[i] = 0;                            /* pointer at 0x11816F34 */

/* @@ 0x11807F04 sub_11807F04 | 136B | ghidra | callers(0):  */
void sub_11807F04(uint param_1)
{
 bool bVar1;
 uint uVar2;
 undefined4 uVar3;
 uint uVar4;
 undefined4 in_A7;
 DAT_11816ca4 = _LAB_1181600c;
 uVar2 = param_1;
 if (param_1 != _LAB_1181600c) {
  uVar2 = _LAB_1181600c & 0x3ff;
  uVar4 = 0xffffffff;
  bVar1 = _LAB_1181600c != 0xffffffff;
  if (bVar1) {
   _LAB_1181600c = (_LAB_1181600c & 0x7ff) >> 10;
  }
  uVar3 = 1;
  if (bVar1) {
   uVar4 = (param_1 & 0x7ff) >> 10;
  }
  if ((bVar1) && ((param_1 & 0x3ff) >> 9 == uVar2 >> 9 && uVar4 == _LAB_1181600c)) {
   uVar3 = 0;
  }
  _LAB_1181600c = param_1;
  sub_11807338(uVar3,(int)(char)((param_1 & 0x7ff) >> 10),CONCAT44(in_A7,uVar4));
  _LAB_11816008 = 0xffffffff;
  uVar2 = _LAB_1181600c;
 }
 _LAB_1181600c = uVar2;
 return;
}

/* @@ 0x11807F8C sub_11807F8C | 4972B | ghidra | callers(1): sub_118092F8 */
/* WARNING: C6000 same-packet hazard at 11808238, 11808248, 11808294, 11808340, 11808464, 11808470,
 118084c0, 11808520, 1180852c, 11808578, 118087ac, 1180880c, 11808880, 11808d4c, 11808d58,
 11808da8, 11808e50, 11808f70, 11808f7c, 11808fc8, 11809030, 1180903c, 11809088: an instruction
 reads a register before an earlier write to it takes effect, in its execute packet or while a
 late result is in flight, so this C may be wrong (issues #71, #152) */
void sub_11807F8C(undefined8 param_1)
{
 bool bVar1;
 bool bVar2;
 bool bVar3;
 float fVar4;
 undefined8 uVar5;
 undefined8 uVar6;
 undefined8 uVar7;
 undefined8 uVar8;
 undefined8 uVar9;
 undefined8 uVar10;
 int iVar11;
 float *pfVar12;
 float *pfVar13;
 float fVar14;
 uint uVar15;
 uint uVar16;
 float fVar17;
 float fVar18;
 float fVar19;
 undefined *puVar20;
 undefined8 *puVar21;
 float fVar22;
 float fVar23;
 int iVar24;
 int iVar25;
 float *pfVar26;
 float fVar27;
 undefined8 *puVar28;
 ulonglong *puVar29;
 float *pfVar30;
 float *pfVar31;
 float fVar32;
 ulonglong *puVar33;
 undefined *puVar34;
 undefined *puVar35;
 undefined *puStack_20;
 float fStack_1c;
 undefined2 uStack_18;
 puStack_20 = PTR_DAT_11817018;
 uVar16 = (uint)((ulonglong)param_1 >> 0x20);
 iVar25 = ((_LAB_11816008 & 0x3ffff) >> 9) - 0xb4;
 bVar3 = (int)((_LAB_11816008 & 0x1ff) - iVar25) < -0x8b;
 if (bVar3) {
  uVar16 = 0;
 }
 uVar15 = _LAB_11816008 & 0x1ff;
 if (bVar3) {
  fVar17 = (float)(uVar16 | 0x3f800000);
  DAT_1182d6f0 = 0;
  fVar14 = 0.0;
 }
 else {
  fVar17 = 1.0;
  DAT_1182d6f0 = 0x3f800000;
  fVar14 = fVar17;
 }
 if ((int)(_LAB_11816008 << 8) < 0) {
  fVar18 = (float)iVar25 * 0.00390625;
  fVar22 = (float)uVar15 * 0.00390625;
  fVar23 = ((float)(int)(uVar15 + iVar25) * 25.0 - 3500.0) * 0.5;
  fVar32 = fVar18 * fVar18;
  fVar27 = fVar22 * fVar22;
  DAT_1182d708 = ABS(fVar18 - fVar22);
  fVar19 = -1.0;
  if (-1 < (int)(_LAB_11816008 << 9)) {
   fVar19 = fVar17;
  }
  fStack_1c = (fVar22 * 0.014156928 + (fVar22 * fVar27 * 0.058168516 - fVar27 * 0.01060823) +
        0.0028619661) *
        fVar14 * (((fVar32 * 0.05524833 + fVar18 * fVar32 * -0.022853171) -
             fVar18 * 0.048901543) + 0.016862785) * 0.011857683;
  DAT_1181701c = fStack_1c;
  DAT_1182d6fc = fVar18;
  DAT_1182d700 = fVar22;
  if ((0x11821b88 - (int)PTR_DAT_11817018 < 0x60 && (int)(PTR_DAT_11817018 + -0x11821b88) < 0x50
    || (int)(PTR_DAT_11817018 + -0x11821cd8) < 0x50 && 0x11821cd8 - (int)PTR_DAT_11817018 < 0x60
    ) || (int)(PTR_DAT_11817018 + -0x11821c30) < 0x50 &&
      0x11821c30 - (int)PTR_DAT_11817018 < 0x60) {
   iVar25 = 5;
   pfVar13 = (float *)0x11821c30;
   pfVar26 = (float *)PTR_DAT_11817018;
   pfVar30 = (float *)0x11821cd8;
   pfVar31 = (float *)0x11821b88;
   while( true ) {
    fVar14 = (float)((ulonglong)*(undefined8 *)(pfVar13 + 1) >> 0x20) +
        *pfVar13 * fVar18 + *pfVar13 * fVar32;
    pfVar12 = pfVar26 + 4;
    *(ulonglong *)pfVar26 =
      CONCAT44(fVar19 * (float)((uint)((float)((ulonglong)*(undefined8 *)(pfVar31 + 1) >>
                          0x20) +
                      fVar18 * *pfVar31 + fVar32 * fVar18 * *pfVar31) ^
                   (uint)fVar14),fVar14) ^ 0x80000000;
    if ((iVar25 == 0) || (iVar25 < 0)) break;
    iVar25 = iVar25 + -1;
    pfVar13 = pfVar13 + 3;
    pfVar26 = pfVar12;
    pfVar30 = pfVar30 + 3;
    pfVar31 = pfVar31 + 3;
   }
   *(ulonglong *)(pfVar26 + 2) =
     CONCAT44(fVar19 * ((float)((ulonglong)*(undefined8 *)(pfVar30 + 1) >> 0x20) +
              fVar18 * *pfVar30 + fVar32 * *pfVar30),fVar17);
  }
  else {
   c6000_sploopd(7,0);
   c6000_spmask(2);
   c6000_spmask(1);
   c6000_spmask(3);
   c6000_spmask(7);
   fVar4 = (float)((ulonglong)uRam11821b8c >> 0x20);
   c6000_spmask(1);
   fVar14 = fVar32 * fRam11821b88 + fVar4;
   c6000_spmask(2);
   fVar32 = fVar19 * -(fVar4 + fVar14);
   *(ulonglong *)(PTR_DAT_11817018 + 8) =
     CONCAT44(((float)((ulonglong)uRam11821c34 >> 0x20) +
          (float)uRam11821cdc * fVar18 + fVar14) * fVar19,fVar17);
   c6000_spkernel(0x10);
   pfVar12 = (float *)(puStack_20 + 0x10);
   *(ulonglong *)puStack_20 = CONCAT44(fVar32,fVar32) ^ 0x80000000;
  }
  if (0x11821c30 - (int)puStack_20 < 0x78 && (int)(puStack_20 + -0x11821c30) < 0x38 ||
    ((int)(puStack_20 + -0x11821b88) < 0x38 && 0x11821b88 - (int)puStack_20 < 0x78 ||
    0x11821cd8 - (int)puStack_20 < 0x78 && (int)(puStack_20 + -0x11821cd8) < 0x38)) {
   iVar25 = 5;
   pfVar13 = (float *)0x11821c78;
   pfVar26 = (float *)0x11821d20;
   pfVar30 = (float *)0x11821bd0;
   while( true ) {
    fVar14 = (float)((ulonglong)*(undefined8 *)(pfVar13 + 1) >> 0x20) +
        *pfVar13 * fVar22 + *pfVar13 * fVar27;
    pfVar31 = pfVar12 + 4;
    *(ulonglong *)pfVar12 =
      CONCAT44(fVar19 * (float)((uint)((float)((ulonglong)*(undefined8 *)(pfVar30 + 1) >>
                          0x20) +
                      fVar22 * *pfVar30 + fVar27 * fVar22 * *pfVar30) ^
                   (uint)fVar14),fVar14) ^ 0x80000000;
    if ((iVar25 == 0) || (iVar25 < 0)) break;
    iVar25 = iVar25 + -1;
    pfVar13 = pfVar13 + 3;
    pfVar12 = pfVar31;
    pfVar26 = pfVar26 + 3;
    pfVar30 = pfVar30 + 3;
   }
   *(ulonglong *)(pfVar12 + 2) =
     CONCAT44(fVar19 * ((float)((ulonglong)*(undefined8 *)(pfVar26 + 1) >> 0x20) +
              fVar22 * *pfVar26 + fVar27 * *pfVar26),fVar17);
  }
  else {
   iVar25 = 5;
   pfVar13 = (float *)0x11821c78;
   pfVar26 = (float *)0x11821d20;
   pfVar30 = (float *)0x11821bd0;
   while( true ) {
    fVar14 = (float)((ulonglong)*(undefined8 *)(pfVar13 + 1) >> 0x20) +
        *pfVar13 * fVar22 + *pfVar13 * fVar27;
    pfVar31 = pfVar12 + 4;
    *(ulonglong *)pfVar12 =
      CONCAT44(fVar19 * (float)((uint)((float)((ulonglong)*(undefined8 *)(pfVar30 + 1) >>
                          0x20) +
                      fVar22 * *pfVar30 + fVar27 * fVar22 * *pfVar30) ^
                   (uint)fVar14),fVar14) ^ 0x80000000;
    if ((iVar25 == 0) || (iVar25 < 0)) break;
    iVar25 = iVar25 + -1;
    pfVar13 = pfVar13 + 3;
    pfVar12 = pfVar31;
    pfVar26 = pfVar26 + 3;
    pfVar30 = pfVar30 + 3;
   }
   *(ulonglong *)(pfVar12 + 2) =
     CONCAT44(fVar19 * ((float)((ulonglong)*(undefined8 *)(pfVar26 + 1) >> 0x20) +
              fVar22 * *pfVar26 + fVar27 * *pfVar26),fVar17);
  }
  uVar10 = uRam11822df0;
  uVar9 = uRam11822de8;
  uVar8 = uRam11822dc0;
  uVar7 = uRam11822db8;
  uVar6 = uRam11822d20;
  uVar5 = uRam11822d18;
  fVar14 = fVar23 * fVar23;
  fVar22 = fVar23 * fVar14;
  *pfVar31 = -((float)((ulonglong)uRam11822d60 >> 0x20) +
        fVar23 * (float)uRam11822d60 +
        fVar14 * (float)((ulonglong)uRam11822d58 >> 0x20) + fVar22 * (float)uRam11822d58);
  fVar27 = -fVar19;
  pfVar31[1] = fVar27 * ((float)((ulonglong)uVar6 >> 0x20) +
             (float)uVar6 * fVar23 +
             (float)((ulonglong)uVar5 >> 0x20) * fVar14 + (float)uVar5 * fVar22);
  pfVar31[2] = fVar17;
  pfVar31[3] = fVar27 + fVar27;
  pfVar31[4] = -(fVar23 * (float)uVar10 +
         (float)((ulonglong)uVar9 >> 0x20) * fVar14 + (float)uVar9 * fVar22 +
         (float)((ulonglong)uVar10 >> 0x20));
  pfVar31[5] = fVar27 * ((float)((ulonglong)uVar8 >> 0x20) +
             (float)uVar8 * fVar23 +
             (float)uVar7 * fVar22 + fVar14 * (float)((ulonglong)uVar7 >> 0x20));
  pfVar31[6] = fVar17;
  pfVar31[7] = fVar19 + fVar19;
  uStack_18 = 0xe;
  DAT_11817020 = 0xe;
 }
 else if ((int)(iVar25 - uVar15) < -4) {
  fVar19 = (float)iVar25 * -0.25 + 35.0;
  fVar14 = (float)uVar15 * 0.25;
  puVar20 = (undefined *)(fVar19 * fVar19);
  fVar22 = fVar19 * (float)puVar20;
  fVar23 = fVar14 * fVar14;
  fVar32 = fVar14 * fVar23;
  fVar27 = (float)((ulonglong)uRam11822d0c >> 0x20);
  fStack_1c = (fVar27 + fVar14 * (float)uRam11822d0c +
             fVar23 * fRam11822d08 +
             fVar32 * fRam11822d04 + fVar23 * fVar23 * fRam11822d00) *
        (fVar27 + (float)uRam11822d0c * fVar19 +
             fRam11822d08 * (float)puVar20 +
             fVar22 * fRam11822d04 + (float)puVar20 * (float)puVar20 * fRam11822d00);
  puVar34 = PTR_DAT_11817018 + -0x11822268;
  bVar2 = 0x3f < 0x11822228 - (int)PTR_DAT_11817018;
  bVar3 = 0x3f < 0x118222a8 - (int)PTR_DAT_11817018;
  bVar1 = 0x3f < 0x11822268 - (int)PTR_DAT_11817018;
  puVar35 = puVar34;
  if (((0x4b < (int)(PTR_DAT_11817018 + -0x11822228) || bVar2) &&
    (bVar3 || 0x4b < (int)(PTR_DAT_11817018 + -0x118222a8))) && (0x4b < (int)puVar34 || bVar1))
  {
   puVar35 = puVar20;
  }
  DAT_1181701c = fStack_1c;
  DAT_1182d6fc = fVar19;
  DAT_1182d700 = fVar14;
  if (((0x4b < (int)(PTR_DAT_11817018 + -0x11822228) || bVar2) &&
    (bVar3 || 0x4b < (int)(PTR_DAT_11817018 + -0x118222a8))) && (0x4b < (int)puVar34 || bVar1))
  {
   c6000_sploopd(7,0);
   c6000_spmask(2);
   c6000_spmask(3);
   c6000_spmask(2);
   fVar27 = fVar22 * (float)uRam118222a8;
   c6000_spmask(2);
   puVar33 = (ulonglong *)(PTR_DAT_11817018 + 8);
   c6000_spmask(0xb);
   fVar22 = fVar22 * fVar27 * (float)puVar35;
   fVar18 = fVar19 * (float)uRam11822270;
   c6000_spmask(0x20);
   fVar27 = (float)((ulonglong)uRam118222b0 >> 0x20) + fVar18 + fVar22 + fVar27 + fVar18;
   puVar29 = (ulonglong *)(PTR_DAT_11817018 + 0x10);
   *(ulonglong *)PTR_DAT_11817018 =
     CONCAT44((float)((ulonglong)uRam11822230 >> 0x20) +
          fVar19 * (float)uRam11822230 +
          fVar22 + (float)puVar35 * (float)((ulonglong)uRam11822228 >> 0x20),fVar27) ^
     0x80000000;
   c6000_spkernel(0x25);
   *puVar33 = CONCAT44(fVar27,fVar17) ^ 0x8000000000000000;
  }
  else {
   iVar11 = 3;
   iVar25 = 0x118222a8;
   iVar24 = 0x11822268;
   puVar33 = (ulonglong *)PTR_DAT_11817018;
   puVar21 = (undefined8 *)0x11822228;
   while( true ) {
    fVar27 = (float)((ulonglong)*(undefined8 *)(iVar24 + 8) >> 0x20);
    fVar18 = fVar19 * (float)puVar20 * fVar27;
    fVar27 = fVar27 + (float)puVar21[1] * fVar19 + fVar18 + fVar18 + (float)*puVar21 * fVar22;
    puVar29 = puVar33 + 2;
    *puVar33 = CONCAT44((float)((ulonglong)puVar21[1] >> 0x20) + fVar27,fVar27) ^ 0x80000000;
    fVar18 = (float)((ulonglong)*(undefined8 *)(iVar25 + 8) >> 0x20);
    fVar27 = (float)puVar20 * fVar18;
    if ((iVar11 == 0) || (iVar11 < 0)) break;
    iVar11 = iVar11 + -1;
    iVar25 = iVar25 + 0x10;
    iVar24 = iVar24 + 0x10;
    puVar33 = puVar29;
    puVar21 = puVar21 + 2;
   }
   puVar33[1] = CONCAT44(fVar18 + fVar27 + fVar22 * (float)*(undefined8 *)(iVar25 + 8) +
                  fVar19 * fVar27,fVar17) ^ 0x8000000000000000;
  }
  if ((int)(puStack_20 + -0x11822268) < 0xc && 0x11822268 - (int)puStack_20 < 0x80 ||
    (0x118222a8 - (int)puStack_20 < 0x80 && (int)(puStack_20 + -0x118222a8) < 0xc ||
    0x11822228 - (int)puStack_20 < 0x80 && (int)(puStack_20 + -0x11822228) < 0xc)) {
   iVar24 = 3;
   puVar21 = (undefined8 *)0x11822228;
   puVar28 = (undefined8 *)0x118222a8;
   iVar25 = 0x11822268;
   while( true ) {
    fVar19 = fVar23 * (float)((ulonglong)*puVar21 >> 0x20);
    *puVar29 = (ulonglong)
         (uint)((fVar19 + (float)*(undefined8 *)(iVar25 + 8)) * fVar14 +
             fVar23 * fVar19 + fVar32 * fVar32 * (float)*puVar21 +
             fVar14 * (float)puVar21[1] + (float)((ulonglong)puVar21[1] >> 0x20)) <<
         0x20 ^ 0x8000000000000000;
    fVar19 = fVar14 * (float)puVar28[1];
    if ((iVar24 == 0) || (iVar24 < 0)) break;
    iVar24 = iVar24 + -1;
    puVar29 = puVar29 + 2;
    puVar21 = puVar21 + 2;
    puVar28 = puVar28 + 2;
    iVar25 = iVar25 + 0x10;
   }
   puVar29[1] = CONCAT44((float)((ulonglong)puVar28[1] >> 0x20) +
              fVar19 + (float)((ulonglong)*puVar28 >> 0x20) * fVar23 + fVar19,fVar17);
  }
  else {
   iVar24 = 3;
   puVar21 = (undefined8 *)0x11822228;
   puVar28 = (undefined8 *)0x118222a8;
   iVar25 = 0x11822268;
   while( true ) {
    fVar19 = fVar23 * (float)((ulonglong)*puVar21 >> 0x20);
    *puVar29 = (ulonglong)
         (uint)((fVar19 + (float)*(undefined8 *)(iVar25 + 8)) * fVar14 +
             fVar23 * fVar19 + fVar32 * fVar32 * (float)*puVar21 +
             fVar14 * (float)puVar21[1] + (float)((ulonglong)puVar21[1] >> 0x20)) <<
         0x20 ^ 0x8000000000000000;
    fVar19 = fVar14 * (float)puVar28[1];
    if ((iVar24 == 0) || (iVar24 < 0)) break;
    iVar24 = iVar24 + -1;
    puVar29 = puVar29 + 2;
    puVar21 = puVar21 + 2;
    puVar28 = puVar28 + 2;
    iVar25 = iVar25 + 0x10;
   }
   puVar29[1] = CONCAT44((float)((ulonglong)puVar28[1] >> 0x20) +
              fVar19 + (float)((ulonglong)*puVar28 >> 0x20) * fVar23 + fVar19,fVar17);
  }
  uStack_18 = 8;
  DAT_11817020 = 8;
 }
 else {
  fVar32 = (float)iVar25 * 0.00390625;
  fVar22 = (float)uVar15 * 0.00390625;
  fVar27 = fVar32 * fVar32;
  fVar23 = fVar22 * fVar22;
  DAT_1182d708 = ABS(fVar32 - fVar22);
  fVar19 = -1.0;
  if (-1 < (int)(_LAB_11816008 << 9)) {
   fVar19 = fVar17;
  }
  fStack_1c = (fVar22 * 0.0029107232 +
        fVar23 * 0.015442844 +
        (fVar23 * fVar23 * 0.038014185 - fVar22 * fVar23 * 0.017357208) + 0.0009854392) *
        fVar14 * (((fVar27 * 0.04584365 +
             (fVar27 * fVar27 * 0.012486832 - fVar32 * fVar27 * 0.03761002)) -
             fVar32 * 0.028262015) + 0.0077665043);
  DAT_1181701c = fStack_1c;
  DAT_1182d6fc = fVar32;
  DAT_1182d700 = fVar22;
  if ((int)(PTR_DAT_11817018 + -0x11821a38) < 0x5c && 0x11821a38 - (int)PTR_DAT_11817018 < 0x70 ||
    ((int)(PTR_DAT_11817018 + -0x11821ae0) < 0x5c && 0x11821ae0 - (int)PTR_DAT_11817018 < 0x70
    || 0x11821990 - (int)PTR_DAT_11817018 < 0x70 && (int)(PTR_DAT_11817018 + -0x11821990) < 0x5c
    )) {
   iVar25 = 6;
   pfVar12 = (float *)0x11821a38;
   pfVar13 = (float *)0x11821ae0;
   puVar33 = (ulonglong *)PTR_DAT_11817018;
   pfVar26 = (float *)0x11821990;
   while( true ) {
    fVar14 = (float)((ulonglong)*(undefined8 *)(pfVar12 + 1) >> 0x20) +
        *pfVar12 * fVar32 + *pfVar12 * fVar27;
    puVar29 = puVar33 + 2;
    *puVar33 = CONCAT44(fVar19 * (float)((uint)((float)((ulonglong)*(undefined8 *)(pfVar26 + 1)
                             >> 0x20) +
                         fVar32 * *pfVar26 + fVar27 * fVar32 * *pfVar26) ^
                      (uint)fVar14),fVar14) ^ 0x80000000;
    if ((iVar25 == 0) || (iVar25 < 0)) break;
    iVar25 = iVar25 + -1;
    pfVar12 = pfVar12 + 3;
    pfVar13 = pfVar13 + 3;
    puVar33 = puVar29;
    pfVar26 = pfVar26 + 3;
   }
   puVar33[1] = CONCAT44(fVar19 * ((float)((ulonglong)*(undefined8 *)(pfVar13 + 1) >> 0x20) +
                  fVar32 * *pfVar13 + fVar27 * *pfVar13),fVar17);
  }
  else {
   c6000_sploopd(7,0);
   c6000_spmask(1);
   c6000_spmask(2);
   c6000_spmask(2);
   c6000_spmask(1);
   c6000_spmask(2);
   c6000_spmask(1);
   fVar18 = (float)((ulonglong)uRam11821994 >> 0x20);
   c6000_spmask(1);
   fVar14 = fVar27 * fRam11821990 + fVar18;
   c6000_spmask(3);
   fVar27 = fVar19 * -(fVar18 + fVar14);
   *(ulonglong *)(PTR_DAT_11817018 + 8) =
     CONCAT44(((float)((ulonglong)uRam11821a3c >> 0x20) +
          (float)uRam11821ae4 * fVar32 + fVar14) * fVar19,fVar17);
   c6000_spkernel(5);
   puVar29 = (ulonglong *)(puStack_20 + 0x10);
   *(ulonglong *)puStack_20 = CONCAT44(fVar27,fVar27) ^ 0x80000000;
  }
  if ((int)(puStack_20 + -0x11821a38) < 0x40 && 0x11821a38 - (int)puStack_20 < 0x8c ||
    ((int)(puStack_20 + -0x11821990) < 0x40 && 0x11821990 - (int)puStack_20 < 0x8c ||
    (int)(puStack_20 + -0x11821ae0) < 0x40 && 0x11821ae0 - (int)puStack_20 < 0x8c)) {
   iVar25 = 6;
   pfVar12 = (float *)0x11821a8c;
   pfVar13 = (float *)0x11821b34;
   pfVar26 = (float *)0x118219e4;
   while( true ) {
    fVar14 = (float)((ulonglong)*(undefined8 *)(pfVar12 + 1) >> 0x20) +
        *pfVar12 * fVar22 + *pfVar12 * fVar23;
    *puVar29 = CONCAT44(fVar19 * (float)((uint)((float)((ulonglong)*(undefined8 *)(pfVar26 + 1)
                             >> 0x20) +
                         fVar22 * *pfVar26 + fVar23 * fVar22 * *pfVar26) ^
                      (uint)fVar14),fVar14) ^ 0x80000000;
    if ((iVar25 == 0) || (iVar25 < 0)) break;
    iVar25 = iVar25 + -1;
    pfVar12 = pfVar12 + 3;
    pfVar13 = pfVar13 + 3;
    puVar29 = puVar29 + 2;
    pfVar26 = pfVar26 + 3;
   }
   puVar29[1] = CONCAT44(fVar19 * ((float)((ulonglong)*(undefined8 *)(pfVar13 + 1) >> 0x20) +
                  fVar22 * *pfVar13 + fVar23 * *pfVar13),fVar17);
  }
  else {
   iVar25 = 6;
   pfVar12 = (float *)0x11821a8c;
   pfVar13 = (float *)0x11821b34;
   pfVar26 = (float *)0x118219e4;
   while( true ) {
    fVar14 = (float)((ulonglong)*(undefined8 *)(pfVar12 + 1) >> 0x20) +
        *pfVar12 * fVar22 + *pfVar12 * fVar23;
    *puVar29 = CONCAT44(fVar19 * (float)((uint)((float)((ulonglong)*(undefined8 *)(pfVar26 + 1)
                             >> 0x20) +
                         fVar22 * *pfVar26 + fVar23 * fVar22 * *pfVar26) ^
                      (uint)fVar14),fVar14) ^ 0x80000000;
    if ((iVar25 == 0) || (iVar25 < 0)) break;
    iVar25 = iVar25 + -1;
    pfVar12 = pfVar12 + 3;
    pfVar13 = pfVar13 + 3;
    puVar29 = puVar29 + 2;
    pfVar26 = pfVar26 + 3;
   }
   puVar29[1] = CONCAT44(fVar19 * ((float)((ulonglong)*(undefined8 *)(pfVar13 + 1) >> 0x20) +
                  fVar22 * *pfVar13 + fVar23 * *pfVar13),fVar17);
  }
  uStack_18 = 0xe;
  DAT_11817020 = 0xe;
 }
 sub_118004D8(&DAT_11816f10,(int *)&puStack_20);
 if (0 < DAT_11816f10) {
  c6000_sploop(1,0);
  *DAT_11816f34 = 0;
  c6000_spkernel(0x20);
 }
 return;
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* void if_filter_design_twin_pbt(void)    command word 0x20 at 0x11816008
 Descriptor and section format as in 11807338.c. Checked by computing the responses: all tested
 filters are stable and have a gain of about 1.0 (0.92 to 1.02). */
uint32_t cmd = *(uint32_t *)0x11816008;
int   lo  = ((cmd >> 9) & 0x1FF) - 180;         /* lower edge, 25 Hz steps */
int   hi  = cmd & 0x1FF;                        /* upper edge */
float on  = (hi - lo > -140) ? 1.0f : 0.0f;     /* 0x1182D6F0; 0 when the edges cross */
float sgn = (cmd & 0x400000) ? -1.0f : 1.0f;    /* b22: sideband, mirrors the filter */
float *coef = desc->coef;                       /* *0x11817018 */
/* Quadratic edge cascade. Used in the branches A and C below, 8 times inlined.
 tA, tB, tC: 3 floats per section. Two loads into the same register arrive one cycle apart
 (LDNDW [1],[2], then LDW [0]); the first product uses [1], the next one [0]. This covers all listed
 pairs of the form LDW <- MPYSP. The sum for coef[0] (A4) is ready one cycle after the old A4 = 0x80000000
 was used to invert the sum for coef[1] (B4); these are the pairs ADDSP <- XOR.
 Wrong above: element [0] is used for both products (t^3 and t), and the sign change is shown as an XOR
 of two sums. */
static float *quad_cascade(float *c, const float *tA, const float *tB, const float *tC,
             int count, float t, float sgn)
{
  for (i = 0; i < count; i++) {
    c[0] = -(t*t * tB[0] + t * tB[1] + tB[2]);
    c[1] = -sgn * (t*t * tA[0] + t * tA[1] + tA[2]);
    c[2] = 1.0f;
    c[3] = sgn * (t*t * tC[0] + t * tC[1] + tC[2]);
    c += 4;  tA += 3;  tB += 3;  tC += 3;
  }
  return c;
}
if (!(cmd & 0x800000) && lo - hi >= -4) {
  /* ---- A, 0x11808000-0x118085D0: b23 = 0, pass band up to about 3.75 kHz: 7 + 7 sections ---- */
  float l = lo / 256.0f, h = hi / 256.0f;     /* 0x1182D6FC, 0x1182D700; |l - h| to 0x1182D708 */
  /* 0x1180806C-0x1180817C: C above is right here (gain, calculated in double) */
  gain = on * (0.0009854392 + 0.0029107232*h + 0.015442844*h*h - 0.017357208*h*h*h + 0.038014185*h*h*h*h)
       * (0.0077665043 - 0.028262015*l + 0.04584365*l*l - 0.03761002*l*l*l + 0.012486832*l*l*l*l);
  /* lower edge: loops 0x11808234-0x118082CC (normal, coef overlaps a table) and
   0x118082E0-0x118083A8 (SPLOOPD ii = 7, ILC = 6, 7 passes; one pass is shown above).
   In the SPLOOP: 0x11808338 uses A4 = tC[0], 0x11808340 moves the OLD A19 = tC[2] (the new load of tB
   arrives one cycle later), 0x11808358 adds the OLD A5 = t*t*tC[0], 0x1180839C uses the OLD B5 = coef[0]. */
  c = quad_cascade(coef, (float *)0x11821990, (float *)0x11821A38, (float *)0x11821AE0, 7, l, sgn);
  /* upper edge: loops 0x11808460-0x118084F0 and 0x11808518-0x118085B0 (identical, 7 passes) */
  c = quad_cascade(c,    (float *)0x118219E4, (float *)0x11821A8C, (float *)0x11821B34, 7, h, sgn);
  n = 14;
}
else if (!(cmd & 0x800000)) {
  /* ---- B, 0x118085D4-0x11808B58: b23 = 0, wider pass band: 4 + 4 sections, cubic tables ----
   b22 and `on` are not used here (the edges cannot cross); 0x1182D708 is not written. */
  float x = 35.0f - lo * 0.25f;               /* 0x1182D6FC */
  float y = hi * 0.25f;                       /* 0x1182D700 */
  const float *g = (float *)0x11822D00;       /* 5 floats */
  #define G4(v) (g[0]*v*v*v*v + g[1]*v*v*v + g[2]*v*v + g[3]*v + g[4])
  gain = G4(x) * G4(y);                       /* 0x11808658-0x118086D0: C above is right here */
  #define CUB(p, v) (p[0]*v*v*v + p[1]*v*v + p[2]*v + p[3])
  const float *tA = (float *)0x11822228, *tB = (float *)0x11822268, *tC = (float *)0x118222A8;
  /* lower edge: loops 0x118087A0-0x11808848 (normal, overlap) and 0x11808854-0x1180892C (SPLOOPD ii = 7,
   ILC = 3, 4 passes). [0],[1] and [2],[3] are loaded into the same register pair, 4 or 5 cycles apart;
   each product takes the value that is still in the register. Wrong above: sums of wrong elements,
   and one pass only.
   Registers: A3/B8 = x^3, B9/B28 = x^2, B27 = x. In the SPLOOP: A5 = tB[1] at 0x11808894 and tC[1] at
   0x118088B8, A6 = x^3*tA[0] at 0x118088BC. */
  for (i = 0; i < 4; i++) {
    const float *a = tA + 4*i, *b = tB + 4*i, *d = tC + 4*i;
    coef[4*i + 0] = -CUB(b, x);
    coef[4*i + 1] =  CUB(a, x);
    coef[4*i + 2] =  1.0f;
    coef[4*i + 3] = -CUB(d, x);
  }
  /* upper edge: loops 0x118089CC-0x11808A70 and 0x11808AA0-0x11808B44 (identical, 4 passes). Same tables,
   signs of the odd coefficients reversed (low-pass from the mirrored high-pass).
   Registers: A3 = y^3, A8 = y^2, B17 = y. Wrong above: coef[0] and the y^3 terms. */
  for (i = 0; i < 4; i++) {
    const float *a = tA + 4*i, *b = tB + 4*i, *d = tC + 4*i;
    coef[16 + 4*i + 0] = -CUB(b, y);
    coef[16 + 4*i + 1] = -CUB(a, y);
    coef[16 + 4*i + 2] =  1.0f;
    coef[16 + 4*i + 3] =  CUB(d, y);
  }
  n = 8;
}
else {
  /* ---- C, 0x11808B60-0x11809288: b23 = 1: 6 + 6 sections and 2 centre sections ---- */
  float l = lo / 256.0f, h = hi / 256.0f;     /* 0x1182D6FC, 0x1182D700; |l - h| to 0x1182D708 */
  float m = ((lo + hi) * 25.0f - 3500.0f) * 0.5f;     /* centre of the pass band - 12000 Hz */
  /* 0x11808BF8-0x11808C8C: C above is right here (gain) */
  gain = on * (0.0028619661f + 0.014156928f*h - 0.01060823f*h*h + 0.058168516f*h*h*h)
       * (0.016862785f - 0.048901543f*l + 0.05524833f*l*l - 0.022853171f*l*l*l) * 0.011857683f;
  /* lower edge: loops 0x11808D48-0x11808DD8 (normal, overlap) and 0x11808DEC-0x11808EB4 (SPLOOPD ii = 7,
   ILC = 5, 6 passes; same schedule as in branch A) */
  c = quad_cascade(coef, (float *)0x11821B88, (float *)0x11821C30, (float *)0x11821CD8, 6, l, sgn);
  /* upper edge: loops 0x11808F6C-0x11808FF8 and 0x1180902C-0x118090B8 (identical, 6 passes) */
  c = quad_cascade(c,    (float *)0x11821BD0, (float *)0x11821C78, (float *)0x11821D20, 6, h, sgn);
  /* 0x118090CC-0x1180927A: C above is right here. Two band-pass sections around m,
   cubic in m with 4 floats each. */
  c[0] = -CUB(((float *)0x11822D58), m);
  c[1] = -sgn * CUB(((float *)0x11822D18), m);
  c[2] = 1.0f;
  c[3] = -2.0f * sgn;
  c[4] = -CUB(((float *)0x11822DE8), m);
  c[5] = -sgn * CUB(((float *)0x11822DB8), m);
  c[6] = 1.0f;
  c[7] = 2.0f * sgn;
  n = 14;
}
desc->gain = gain;                              /* 0x1181701C */
desc->n = n;                                    /* 0x11817020 */
filter_load_iir((filter *)0x11816F10, &(struct { float *c; float g; int16_t n; }){ coef, gain, n });
/* 0x118092E0-0x118092E8: clears the filter state. SPLOOP ii = 1, ILC = n passes of 8 bytes.
 Wrong above: one pass only. */
filter *f = (filter *)0x11816F10;
for (i = 0; i < 2 * f->n; i++)
  f->state[i] = 0;                            /* pointer at 0x11816F34 */

/* @@ 0x118092F8 sub_118092F8 | 124B | ghidra | callers(0):  */
void sub_118092F8(uint param_1)
{
 bool bVar1;
 uint uVar2;
 undefined4 uVar3;
 uint uVar4;
 DAT_11816ca0 = _LAB_11816008;
 uVar2 = param_1;
 if (param_1 != _LAB_11816008) {
  uVar2 = _LAB_11816008 & 0x7fffff;
  bVar1 = _LAB_11816008 != 0xffffffff;
  if (bVar1) {
   _LAB_11816008 = (_LAB_11816008 & 0xffffff) >> 0x17;
  }
  uVar3 = 1;
  uVar4 = param_1;
  if (bVar1) {
   uVar4 = (param_1 & 0xffffff) >> 0x17;
  }
  if ((bVar1) && ((param_1 & 0x7fffff) >> 0x16 == uVar2 >> 0x16 && uVar4 == _LAB_11816008)) {
   uVar3 = 0;
  }
  _LAB_11816008 = param_1;
  sub_11807F8C(CONCAT44(uVar4,uVar3));
  _LAB_1181600c = 0xffffffff;
  uVar2 = _LAB_11816008;
 }
 _LAB_11816008 = uVar2;
 return;
}

/* @@ 0x11809374 sub_11809374 | 4B | ghidra | callers(0):  */
void sub_11809374(void)
{
 return;
}

/* @@ 0x11809378 sub_11809378 | 44B | ghidra | callers(0):  */
void sub_11809378(undefined4 param_1)
{
 DAT_11816c9c = _LAB_11816004;
 _LAB_11816004 = param_1;
 return;
}

/* @@ 0x118093A4 sub_118093A4 | 204B | ghidra | callers(0):  */
void sub_118093A4(uint param_1)
{
 uint uVar1;
 byte *pbVar2;
 uint *puVar3;
 uint *puVar4;
 byte abStack_4 [4];
 puVar3 = (uint *)&LAB_11816000;
 DAT_11816c98 = _LAB_11816000;
 puVar4 = (uint *)&LAB_11816000;
 uVar1 = param_1 >> 0xb & 2 | (param_1 & 0x3fff) >> 0xd | abStack_4[0] & 0xffffffc0;
 abStack_4[0] = (byte)uVar1;
 pbVar2 = &DAT_11816d64;
 _LAB_11816000 = param_1;
 if (DAT_1182d6b8 != '\0' || DAT_11816d64 != uVar1) {
  sub_118068CC(abStack_4,(char)param_1);
  *pbVar2 = abStack_4[0];
  param_1 = *puVar4;
  DAT_1182d6b8 = '\0';
 }
 if ((int)(param_1 << 0x16) < 0) {
  __bss_dp_base = 1;
  *puVar3 = param_1 & 0xfffffdff;
  if (-1 < (int)(param_1 << 0x1a)) {
   DAT_1182d50a = 0x30;
  }
 }
 return;
}

/* @@ 0x11809470 sub_11809470 | 52B | ghidra | callers(0):  */
void sub_11809470(int param_1,uint param_2)
{
 if ((param_2 & 1) != 0 && param_1 != 0) {
  sub_11815F20(param_1);
 }
 return;
}

/* @@ 0x118094A4 sub_118094A4 | 16B | ghidra | callers(0):  */
float sub_118094A4(float param_1)
{
 return param_1 * 0.25;
}

/* @@ 0x118094B4 sub_118094B4 | 620B | ghidra | callers(0):  */
void sub_118094B4(undefined4 param_1,int param_2)
{
 int iVar1;
 float fVar2;
 float fVar3;
 float in_A17;
 float *pfVar4;
 float fVar5;
 short *psVar6;
 float *pfVar7;
 uint uVar8;
 int iVar9;
 uint uVar10;
 uint *puVar11;
 float afStack_18 [5];
 if (DAT_1182d874 == 0) {
  DAT_1182d874 = 1;
  DAT_11818a08 = 0;
  DAT_11818a14 = 0;
  DAT_11818a0c = 0x3f800000;
  DAT_11818a20 = 50000;
  DAT_11818a18 = 0xfffffffffffe7960;
  DAT_11818a0a = 0;
 }
 if (DAT_1182d878 == 0) {
  DAT_1182d878 = 1;
  DAT_11818a30 = 0;
  DAT_11818a3c = 0;
  DAT_11818a34 = 0x3f800000;
  DAT_11818a48 = 50000;
  DAT_11818a40 = 0xfffffffffffe7960;
  DAT_11818a32 = 0;
 }
 if (DAT_1182d87c != '\0') {
  sub_118004D8(&DAT_11818a08,(int *)&PTR_DAT_118189f0);
  sub_118004D8(&DAT_11818a30,(int *)&PTR_DAT_118189fc);
  DAT_1182d87c = '\0';
 }
 fVar5 = 0.7;
 uVar10 = 0x100;
 pfVar7 = (float *)(param_2 + -4);
 psVar6 = &DAT_11818a08;
 fVar3 = 0.9;
 iVar9 = 4;
 puVar11 = (uint *)&LAB_11816000;
 pfVar4 = afStack_18;
 do {
  pfVar7 = pfVar7 + 1;
  uVar8 = uVar10 & *puVar11;
  fVar2 = fVar5 * *pfVar7;
  if (uVar8 != 0 && fVar3 < fVar5 * *pfVar7) {
   fVar2 = fVar3;
  }
  if (uVar8 != 0) {
   in_A17 = -0.9;
  }
  if (uVar8 != 0 && fVar2 < -0.9) {
   fVar2 = in_A17;
  }
  iVar1 = DAT_1182d880 - 4;
  DAT_1182d880 = DAT_1182d880 + 1 & 3;
  fVar2 = sub_1180082C(psVar6,afStack_18[iVar1] * fVar2);
  *pfVar4 = fVar2;
  iVar9 = iVar9 + -1;
  pfVar4 = pfVar4 + 1;
 } while (iVar9 != 0);
 fVar3 = (float)(*(code *)PTR_sub_118094A4_1182d5a8)(afStack_18[0] * 0.8 * 4.0);
 sub_1180082C(&DAT_11818a30,fVar3 * 0.5);
 return;
}

