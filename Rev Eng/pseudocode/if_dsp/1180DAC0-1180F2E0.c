/* @@ 0x1180DAC0 sub_1180DAC0 | 3568B | ghidra | callers(1): sub_1180F498 */
/* WARNING: Restarted to delay deadcode elimination for space: ram */
/* WARNING: C6000 same-packet hazard at 1180e5f4, 1180e5f8: an instruction reads a register before
 an earlier write to it takes effect, in its execute packet or while a late result is in flight,
 so this C may be wrong (issues #71, #152) */
undefined4
sub_1180DAC0(int *param_1,undefined4 param_2,undefined8 param_3,undefined4 param_4,float param_5)
{
 bool bVar1;
 bool bVar2;
 uint uVar3;
 char cVar4;
 undefined *puVar5;
 ulonglong uVar6;
 int iVar7;
 float fVar8;
 float fVar9;
 undefined4 *puVar10;
 float fVar11;
 int *piVar12;
 undefined4 unaff_A15;
 float *pfVar13;
 int iVar14;
 uint uVar15;
 uint *puVar16;
 float fVar17;
 undefined8 *puVar19;
 undefined8 *puVar18;
 float *pfVar20;
 float afStack_c0 [4];
 float afStack_b0 [4];
 ulonglong local_a0 [4];
 undefined8 auStack_80 [2];
 float afStack_70 [4];
 ulonglong auStack_60 [4];
 float afStack_40 [6];
 puVar10 = (undefined4 *)((ulonglong)param_3 >> 0x20);
 if (param_1 == (int *)0x0) {
  unaff_A15 = 0;
 }
 else {
  if (DAT_1182d790 == 0) {
   DAT_1182d790 = 1;
   DAT_11818410 = 0;
   DAT_1181841c = 0;
   DAT_11818414 = 0x3f800000;
   DAT_11818428 = 50000;
   DAT_11818420 = 0xfffffffffffe7960;
   DAT_11818412 = 0;
  }
  if (DAT_1182d795 != '\0') {
   sub_118004D8(&DAT_11818410,(int *)&PTR_DAT_11816244);
   DAT_1182d795 = '\0';
  }
  cVar4 = DAT_1182d794;
  iVar14 = (int)_LAB_11816000 << 9;
  if (-1 < iVar14) {
   DAT_1182d794 = '\0';
  }
  if (-1 < iVar14) {
   unaff_A15 = 0;
  }
  if (iVar14 < 0) {
   if (cVar4 != '\0') {
    if (0 < DAT_11816f10) {
     c6000_sploop(1,0);
     *DAT_11816f34 = 0;
     c6000_spkernel(0x20);
    }
    DAT_1182d794 = '\0';
   }
   piVar12 = _LAB_11816000;
   c6000_sploopd(1,0);
   c6000_spmask(4);
   c6000_spmask(4);
   DAT_118183f0 = (float)*param_1 * 4.656613e-10;
   c6000_spmask(8);
   c6000_spmask(8);
   c6000_spmask(2);
   c6000_spkernel(0x2c);
   if ((_LAB_11816004 & 1) == 0) {
    if (0 < DAT_1182d50a && 0.0 <= DAT_1182d788) {
     DAT_1182d788 = 0.0;
     c6000_sploopd(1,0);
     local_a0[0] = 0;
     c6000_spkernel(0);
    }
    else {
     c6000_sploopd(9,0);
     DAT_1182d788 = DAT_1182d788 + 0.0010416667;
     c6000_spmask(1);
     c6000_spmask(4);
     c6000_spmask(4);
     puVar10 = (undefined4 *)0x3f800000;
     if (1.0 < DAT_1182d788) {
      DAT_1182d788 = 1.0;
     }
     if (0.0 < DAT_1182d788) {
      param_5 = DAT_1182d788 * DAT_118183f0;
     }
     else {
      local_a0[0] = local_a0[0] & 0xffffffff00000000;
     }
     c6000_spkernel(0);
     if (0.0 < DAT_1182d788) {
      local_a0[0] = CONCAT44(local_a0[0]._4_4_,param_5);
     }
    }
   }
   else {
    DAT_1182d788 = -1.0;
    c6000_sploopd(1,0);
    local_a0[0] = 0;
    c6000_spkernel(0x20);
   }
   bVar1 = false;
   if ((_LAB_11816010 & 0xffff) >> 8 == 0xf) {
    c6000_sploopd(2,0);
    c6000_spmask(4);
    c6000_spmask(0x14);
    c6000_spmask(8);
    c6000_spmask(0x2a);
    c6000_spmask(0xe);
    param_1[0x50] = 0x4fd566dc;
    c6000_spkernel(0);
    auStack_80[0] =
      CONCAT44((float)(local_a0[0] >> 0x20) * 0.281838,(float)local_a0[0] * 0.281838);
    param_1[0x51] = 0x4fd566dc;
    c6000_sploopd(1,0);
    param_1[0xbc] = 0;
    c6000_spkernel(0x20);
    if (DAT_1182d50a < 1) {
     __bss_dp_base = 0;
     DAT_1182d50a = 0;
    }
    else {
     DAT_1182d50a = DAT_1182d50a + -1;
     if (DAT_1182d50a < 1) {
      __bss_dp_base = 0;
      DAT_1182d50a = 0;
     }
    }
    if ((int)(((uint)piVar12 | (uint)piVar12 >> 1) << 0x13) < 0) {
     iVar14 = 8;
     puVar19 = auStack_80;
     do {
      puVar18 = (undefined8 *)((int)puVar19 + 4);
      fVar11 = sub_1180082C(&DAT_11818410,*(float *)((int)puVar19 - ((uint)puVar19 & 3)));
      iVar14 = iVar14 + -1;
      puVar19 = puVar18;
     } while (iVar14 != 0);
    }
    else {
     if (_DAT_1182d798 == 0) {
      _DAT_1182d798 = 1;
      sub_1180B4B0((uint *)0x11818438,(uint *)0x1);
     }
     piVar12 = param_1 + 0xc0;
     iVar14 = 8;
     pfVar13 = (float *)auStack_80;
     do {
      fVar11 = sub_1180082C(&DAT_11818410,*pfVar13);
      iVar7 = 0x11818438;
      sub_1180B664((short *)0x11818438,*pfVar13);
      *piVar12 = iVar7;
      bVar1 = iVar14 != 1;
      piVar12 = piVar12 + 1;
      iVar14 = iVar14 + -1;
      pfVar13 = pfVar13 + 1;
     } while (bVar1);
     bVar1 = true;
    }
   }
   else {
    piVar12 = param_1 + 0x50;
    sub_1180B804(local_a0,piVar12);
    bVar1 = false;
    if (DAT_1182d748 == '\0') {
     piVar12 = _LAB_11816000;
    }
    uVar15 = ((uint)piVar12 & 0x7fff) >> 0xe;
    if (DAT_1182d748 != '\0') {
     uVar6 = CONCAT44((_LAB_11816018 & 0xffff) >> 8,_LAB_11816018) & 0xffffffff000000ff;
     puVar5 = (undefined *)((_LAB_11816018 & 0xfffff) >> 0x10);
     iVar14 = (int)uVar6;
     if (DAT_1182d73c != iVar14) {
      puVar10 = (undefined4 *)0x40000000;
      DAT_1182d730 = (float)(0xff - iVar14) * 0.015686275 + 2.0;
     }
     iVar7 = (int)(uVar6 >> 0x20);
     if (DAT_1182d738 != iVar7) {
      puVar10 = &DAT_11817c40;
     }
     if (DAT_1182d738 != iVar7) {
      fVar11 = *(float *)((int)(puVar10 + iVar7) - ((uint)(puVar10 + iVar7) & 3));
      DAT_11817c38 = CONCAT44(fVar11,1.0 - fVar11);
     }
     bVar2 = puVar5 != DAT_1182d740;
     if (bVar2) {
      DAT_1182d740 = &DAT_118229c8;
     }
     if (bVar2) {
      DAT_1182d734 = *(float *)(DAT_1182d740 + (int)puVar5 * 4 +
                  -((uint)(DAT_1182d740 + (int)puVar5 * 4) & 3));
     }
     uVar15 = ((uint)_LAB_11816000 & 0x7fff) >> 0xe;
     DAT_1182d749 = (char)uVar15;
     DAT_1182d748 = '\0';
     DAT_1182d744 = 0.0;
     DAT_1182d738 = iVar7;
     DAT_1182d73c = iVar14;
     DAT_1182d740 = puVar5;
    }
    if ((int)DAT_1182d749 != uVar15) {
     DAT_1182d749 = (char)uVar15;
     DAT_1182d744 = 0.0;
    }
    c6000_sploopd(8,0);
    c6000_spmask(1);
    c6000_spmask(1);
    fVar9 = ABS((float)local_a0[0]) * (float)((ulonglong)DAT_11817c38 >> 0x20);
    fVar11 = DAT_1182d744 * (float)DAT_11817c38;
    DAT_1182d744 = fVar9 + fVar11;
    c6000_spmask(0x20);
    if (DAT_1182d730 * DAT_1182d744 < fVar11) {
     fVar9 = DAT_1182d734 * fVar9;
    }
    c6000_spkernel(0x12);
    auStack_60[0] = CONCAT44(auStack_60[0]._4_4_,fVar9);
    if (uVar15 == 0) {
     c6000_sploopd(2,0);
     c6000_spmask(0x20);
     c6000_spkernel(0x30);
     auStack_60[0] = local_a0[0];
    }
    sub_1180BE6C((float *)auStack_60,afStack_70);
    pfVar13 = (float *)auStack_80;
    sub_1180C040(afStack_70,pfVar13);
    pfVar20 = afStack_40;
    sub_1180C0F8(pfVar13,pfVar20);
    sub_1180C6D8(pfVar20,afStack_c0);
    fVar11 = DAT_1182d788;
    pfVar13 = afStack_c0;
    iVar14 = 4;
    bVar2 = 1.0 < DAT_1182d788;
    do {
     if (bVar2) {
      pfVar13[4] = *pfVar13;
     }
     if (!bVar2 && DAT_1182d788 >= 0.0) {
      pfVar13[4] = DAT_1182d788 * *pfVar13;
     }
     if (!bVar2 && (bVar2 || DAT_1182d788 < 0.0)) {
      pfVar13[4] = 0.0;
     }
     iVar14 = iVar14 + -1;
     pfVar13 = pfVar13 + 1;
    } while (iVar14 != 0);
    c6000_sploopd(1,0);
    c6000_spkernel(0x18);
    param_1[0xbc] = (int)afStack_c0[0];
    if ((_LAB_11816004 & 2) != 0) {
     sub_1180CAB4(afStack_b0);
    }
    fVar11 = (float)(*(code *)PTR_sub_11804F70_1182d784)(CONCAT44(fVar11,param_1));
    param_1[0xbb] = (int)(fVar11 * 3.0);
   }
   unaff_A15 = 0;
   sub_1180CF38(fVar11);
   uVar3 = DAT_1182d778;
   uVar15 = DAT_1182d774;
   if (!bVar1) {
    if (DAT_1182d74a == '\0') {
     fRam1182d7a0 = fVar11;
    }
    else if (DAT_1182d74a == '\x01') {
     fVar17 = *(float *)((int)&DAT_11818140 + DAT_1182d778 * 4);
     *(float *)((int)&DAT_11818140 + DAT_1182d778 * 4) = fVar11;
     DAT_1182d75c = fVar11;
     DAT_1182d778 = sub_11815960(uVar3 + 1,uVar15);
     c6000_sploopd(1,0);
     c6000_spmask(8);
     c6000_spkernel(0x18);
     DAT_118180c0._0_4_ = DAT_118180c0._4_4_;
     c6000_sploopd(4,0);
     c6000_spmask(3);
     c6000_spmask(2);
     fVar9 = (float)((ulonglong)uRam118180c8 >> 0x20);
     fVar8 = (float)((ulonglong)uRam11818048 >> 0x20);
     c6000_spmask(2);
     fVar11 = (float)uRam11818048 * (float)uRam118180c8 +
         (float)uRam11818048 * (float)uRam118180c8;
     fVar9 = fVar9 * fVar8 + fVar9 * fVar8;
     c6000_spkernel(0x23);
     DAT_1182d760 = fVar11 + 0.0 + fVar9 + 0.0 + fVar11 + fVar9;
     DAT_1182d754 = DAT_1182d75c - DAT_1182d760;
     DAT_1182d758 = DAT_1182d754 * DAT_1182d768;
     c6000_sploopd(5,0);
     c6000_spmask(1);
     c6000_spmask(3);
     DAT_11818040._0_4_ =
       DAT_1182d758 * DAT_118180c0._4_4_ + DAT_1182d770 * (float)DAT_11818040;
     fVar11 = DAT_1182d770 * DAT_11818040._4_4_ + DAT_1182d758 * fVar17;
     DAT_11818040._4_4_ = -0.0;
     if (fVar11 <= DAT_1182d770) {
      DAT_11818040._4_4_ = fVar11;
     }
     if (fVar11 > DAT_1182d770) {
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
     fVar11 = DAT_1182d770 * fRam1181808c +
         DAT_1182d758 * (float)((ulonglong)uRam11818108 >> 0x20);
     fRam1181808c = -0.0;
     if (fVar11 <= DAT_1182d770) {
      fRam1181808c = fVar11;
     }
     if (fVar11 > DAT_1182d770) {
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
     DAT_118180c0._4_4_ = fVar17;
     if (DAT_1182d74c == 0) {
      fRam1182d7a0 = DAT_1182d754;
     }
     else {
      fRam1182d7a0 = DAT_1182d764 * DAT_1182d754 + DAT_1182d760;
     }
    }
    else if (((uint)_LAB_11816000 & 0x40) == 0) {
     fVar8 = *(float *)((int)&DAT_11818360 + DAT_1182d780 * 4);
     *(float *)((int)&DAT_11818360 + DAT_1182d780 * 4) = fVar11;
     DAT_1182d780 = DAT_1182d780 + 1 & 0x1f;
     c6000_sploopd(1,0);
     c6000_spmask(2);
     c6000_spkernel(0x18);
     DAT_118182e0 = DAT_118182e4;
     c6000_sploopd(4,0);
     c6000_spmask(1);
     c6000_spkernel(0x22);
     DAT_1182d75c = fVar11 - (DAT_118182e4 * DAT_11818220 + 0.0);
     c6000_sploopd(6,0);
     c6000_spmask(4);
     c6000_spmask(4);
     c6000_spmask(4);
     c6000_spmask(4);
     fVar11 = DAT_1182d75c * 0.05 * DAT_118182e4 + DAT_11818220 * 0.999995;
     c6000_spmask(8);
     c6000_spmask(8);
     c6000_spmask(9);
     c6000_spmask(1);
     c6000_spmask(8);
     fVar9 = 0.999995;
     c6000_spmask(4);
     if (fVar11 <= 0.999995) {
      fVar9 = fVar11;
     }
     c6000_spmask(4);
     DAT_11818220 = -0.999995;
     c6000_spmask(2);
     if (-0.999995 <= fVar9) {
      DAT_11818220 = fVar9;
     }
     c6000_spkernel(0x2d);
     fVar9 = *(float *)((int)&DAT_11818340 + DAT_1182d77c * 4);
     DAT_118182e4 = fVar8;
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
     fVar11 = DAT_1182d758 * DAT_11818280._4_4_ + (float)DAT_118181c0 * 0.99995;
     c6000_spmask(0x21);
     c6000_spmask(8);
     c6000_spmask(8);
     c6000_spmask(8);
     c6000_spmask(1);
     c6000_spmask(8);
     DAT_118181c0._0_4_ = 0.99995;
     c6000_spmask(1);
     if (fVar11 <= 0.99995) {
      DAT_118181c0._0_4_ = fVar11;
     }
     c6000_spmask(2);
     if ((float)DAT_118181c0 < -0.99995) {
      DAT_118181c0._0_4_ = -0.99995;
     }
     c6000_spkernel(0x2d);
     DAT_11818280._4_4_ = fVar9;
     fRam1182d7a0 = DAT_1182d764 * DAT_1182d754 + DAT_1182d760;
    }
    else {
     fRam1182d7a0 = fVar11;
    }
    fVar11 = fRam1182d7a0;
    puVar16 = (uint *)0x1;
    if (_DAT_1182d79c == 0) {
     _DAT_1182d79c = 1;
     sub_11800A88((uint *)0x11818460,(uint *)0x1);
     sub_1180D844((uint *)0x11818488,puVar16);
    }
    unaff_A15 = 0x11818460;
    sub_1180D994((short *)0x11818460,fVar11);
    fRam1182d7a0 = (float)unaff_A15;
   }
  }
 }
 return unaff_A15;
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* float rx_chain(int32_t *rx)      returns the last 12 kHz audio sample (0 when off); one frame: 8 IF samples at 96 kHz in rx[0..7]
 Parts not listed here: C above is right. Stack buffers (S = stack pointer): x = S+0x28 (8 floats),
 y = S+0x68 (8), b = S+0x58 (4), c = S+0x48 (4 or 8), d = S+0x88 (4), z = S+8 (4), zr = S+0x18 (4).
 IDA shows wrong constants for some 16-bit "ADDAW B15" (3 instead of 10 words and so on).
 Bits of flags = *(uint32_t *)0x11816000, test = *(uint32_t *)0x11816004. */
/* 0x1180DBCA-0x1180DBD4: SPLOOP ii = 1, ILC = n, exactly n passes of 8 bytes.
 Clears the channel filter state (object 0x11816F10: +0 count, +0x24 state) when reception starts.
 Wrong above: only the first word is shown. */
int n = *(int16_t *)0x11816F10;
float *state = *(float **)0x11816F34;
for (i = 0; i < n; i++) {                   /* skipped for n <= 0 */
  state[2 * i]     = 0.0f;
  state[2 * i + 1] = 0.0f;
}
/* 0x1180DBE4-0x1180DC1A: SPLOOPD ii = 1, ILC = 4, so 4 + 4 = 8 passes.
 Registers: A5 = rx, A6 = 2^-31, B5 = s. Wrong above: only the first sample is shown. */
float *s = (float *)0x118183F0;
for (i = 0; i < 8; i++)
  s[i] = (float)rx[i] * 4.656613e-10f;    /* 0x30000000 = 2^-31 */
/* 0x1180DC20-0x1180DD28: start mute and fade-in. ramp = 0x1182D788, x = output.
 Case 1 (0x1180DD20) and case 2 (0x1180DCFA): SPLOOPD ii = 1, ILC = 0, so 4 passes of 8 bytes.
 Case 3 (0x1180DC70-0x1180DCD8): SPLOOPD ii = 9, ILC = 7, so 7 + 1 = 8 passes, body 18 cycles.
 Registers: A17 = ramp, A7 = 1.0, A6 = 0, A16 = &s[i], B5 / B4 = &x[i + 1].
 Wrong above: one pass only, always with s[0], and x is cleared or written once at the end. */
float ramp = *(float *)0x1182D788;
if (test & 1) {                             /* 1: input off */
  ramp = -1.0f;
  for (i = 0; i < 8; i++) x[i] = 0.0f;
} else if (*(int16_t *)0x1182D50A > 0 && ramp >= 0.0f) {    /* 2: 4 ms blanking pulse */
  ramp = 0.0f;
  for (i = 0; i < 8; i++) x[i] = 0.0f;
} else {                                    /* 3 */
  for (i = 0; i < 8; i++) {
    ramp += 0.0010416667f;              /* 1/960: 0 to 1 in 10 ms at 96 kHz */
    if (ramp > 1.0f) ramp = 1.0f;
    x[i] = (ramp > 0.0f) ? ramp * s[i] : 0.0f;
  }
}
*(float *)0x1182D788 = ramp;
if (((*(uint32_t *)0x11816010 >> 8) & 0xFF) == 0x0F) {
  /* ---- mode 0x0F: bypass ---- */
  /* 0x1180E030-0x1180E094: SPLOOPD ii = 2, ILC = 2, so 2 + 2 = 4 passes with 2 samples each.
   Registers: A16 = x, A8 = c, A9 = 0.281838, B5 / B4 = rx + 0x50 / 0x51.
   Wrong above: only 2 of 8 samples are shown. */
  for (i = 0; i < 8; i++) {
    c[i] = x[i] * 0.281838f;            /* 0x3E904D12, -11 dB */
    rx[0x50 + i] = 0x4FD566DC;          /* AGC DAC, integer: 0.63 * 0.99 * 2^31 */
  }
  /* 0x1180E0AE-0x1180E0B4: SPLOOPD ii = 1, ILC = 0, so 4 passes */
  for (i = 0; i < 4; i++)
    ((float *)rx)[0xBC + i] = 0.0f;
  /* 0x1180E0B8-0x1180E1A4: C above is right here, except: the result of sub_1180B664(0x11818438, c[i])
   is stored as float in rx[0xC0 + i] (not the address), and c[] is read in both loops as c[0..7].
   "in" for the part below is the last result of sub_1180082C(0x11818410, c[i]). */
} else {
  /* ---- normal modes ---- */
  /* 0x1180DD44-0x1180DE74: C above is right here. Result of the noise blanker settings (new command only):
   threshold thr = 0x1182D730 = (255 - b0) / 63.75 + 2;   a = table 0x11817C40[b1];
   0x11817C38 = { 1 - a, a };   depth = 0x1182D734 = table 0x118229C8[b2 & 15];
   env = 0x1182D744 becomes 0 after a new command or when flag 14 changes. */
  sub_1180B804(x, &rx[0x50]);             /* analog AGC */
  /* 0x1180DE8A-0x1180DEF4: noise blanker, inline copy of noise_blanker. SPLOOPD ii = 8, ILC = 7, so
   7 + 1 = 8 passes; body 26 cycles.
   Listed reads: 0x1180DEB8 copies the OLD A6 = x (the product at 0x1180DEB0 arrives two cycles later),
   0x1180DEBC copies the OLD A5 = |x|. So A3 = x, A4 = |x|, while A6 / A5 become the two products.
   Wrong above: the compare uses the wrong values, the sign of x is lost, one sample only. */
  float a1 = ((float *)0x11817C38)[0];    /* 1 - a */
  float a  = ((float *)0x11817C38)[1];
  for (i = 0; i < 8; i++) {
    float m = fabsf(x[i]);
    env  = m * a + env * a1;
    y[i] = (thr * env < m) ? depth * x[i] : x[i];
  }
  *(float *)0x1182D744 = env;             /* runs also when the blanker is off */
  /* 0x1180DF0C-0x1180DF28: SPLOOPD ii = 2, ILC = 2, so 4 passes of 8 bytes */
  if (!(flags & (1 << 14)))
    for (i = 0; i < 8; i++)
      y[i] = x[i];
  sub_1180BE6C(y, b);                     /* decimate to 48 kHz: 4 samples */
  sub_1180C040(b, c);                     /* manual notch */
  sub_1180C0F8(c, d);                     /* channel filter */
  sub_1180C6D8(d, z);                     /* digital AGC */
  /* 0x1180DF80-0x1180DFB4: ordinary loop, 4 passes, no overlap (the reported place 0x1180DF90 is harmless).
   Wrong above: for ramp > 1 the C stores before it loads. ramp never exceeds 1.0. */
  for (i = 0; i < 4; i++) {
    if (ramp > 1.0f)       zr[i] = z[i];
    else if (ramp >= 0.0f) zr[i] = ramp * z[i];
    else                   zr[i] = 0.0f;
  }
  /* 0x1180DFC6-0x1180DFD4: SPLOOPD ii = 1, ILC = 0, so 4 passes. Without ramp. */
  for (i = 0; i < 4; i++)
    ((float *)rx)[0xBC + i] = z[i];
  if (test & 2)
    sub_1180CAB4(zr);                   /* CW tuning error */
  in = demod(rx, zr);                     /* pointer in 0x1182D784; returns one 12 kHz sample, A11 */
  ((float *)rx)[0xBB] = in * 3.0f;
}
/* 0x1180E1A8-0x1180E1D8: C above is right here. After the bypass with audio already written: return 0. */
/* ======== mode byte 0x1182D74A: 0 = off, 1 = one filter, 2 = notch + noise reduction ========
 Leaky LMS predictors with fixed step; weights are limited. "in" = demodulated sample. */
/* ---- mode 1, 0x1180E560-0x1180E840: 32 taps ---- */
float *w    = (float *)0x11818040;          /* 32 weights */
float *h    = (float *)0x118180C0;          /* 32 past samples, newest at the end */
float *ring = (float *)0x11818140;          /* delay line */
uint32_t p  = *(uint32_t *)0x1182D778;
float delayed = ring[p];
ring[p] = in;
*(float *)0x1182D75C = in;
*(uint32_t *)0x1182D778 = (p + 1) % *(uint32_t *)0x1182D774;    /* delay length */
/* 0x1180E5A0-0x1180E5B2: SPLOOPD ii = 1, ILC = 27, so 27 + 4 = 31 passes, then the new sample.
 Wrong above: only one move is shown and the new sample is stored too late. */
for (i = 0; i < 31; i++)
  h[i] = h[i + 1];
h[31] = delayed;
/* 0x1180E5D8-0x1180E658: SPLOOPD ii = 4, ILC = 7, so 7 + 1 = 8 passes with 4 taps each.
 Listed reads: 0x1180E604/08 use the pair loaded at 0x1180E5EC/F0 (taps 4i, 4i+1), 0x1180E60C/10 the
 pair from 0x1180E5F4/F8 (taps 4i+2, 4i+3). 0x1180E620/24 add the first products to B6 / A6 before
 the second products arrive in the same registers; 0x1180E62C/30 then read the second products.
 Registers of the sums: B6, A6, B7, A7. Wrong above: one pass, products and sums mixed. */
float s0 = 0, s1 = 0, s2 = 0, s3 = 0;
for (i = 0; i < 32; i += 4) {
  s0 += w[i]     * h[i];
  s1 += w[i + 1] * h[i + 1];
  s2 += w[i + 2] * h[i + 2];
  s3 += w[i + 3] * h[i + 3];
}
float pred = ((s0 + s1) + s3) + s2;         /* prediction, 0x1182D760 */
float err  = in - pred;                     /* 0x1182D754 */
float step = err * *(float *)0x1182D768;    /* 0x1182D758; 0.16, 0.25 or 0.35 */
/* 0x1180E690-0x1180E748 (taps 0..17) and 0x1180E760-0x1180E80C (taps 18..31): SPLOOPD ii = 5,
 ILC = 8 and 6, so 9 and 7 passes with 2 taps each; body 26 cycles, same code.
 Listed reads 0x1180E6D0, 0x1180E798: B6 is the value of an earlier load (in the first pass the register from
 0x1180E674); all are the same number, step, because 0x1182D758 does not change in the loop.
 0x1180E702, 0x1180E70C (and 0x1180E7CA, 0x1180E7D4) read B18 (IDA: B2), the new even weight.
 Registers: A8 / B7 = write pointers of odd / even weights. Wrong above: one pass each and the new
 odd weight is replaced by -0.0. */
float leak = *(float *)0x1182D770;          /* 0.99995 or 0.999995: leakage and limit at the same time */
for (i = 0; i < 32; i++) {
  float v = step * h[i] + leak * w[i];
  if (v > leak)  v = leak;
  if (v < -leak) v = -leak;
  w[i] = v;
}
/* 0x1180E810-0x1180E840: C above is right here */
if (*(int32_t *)0x1182D74C == 0)
  result = err;                           /* automatic notch */
else
  result = *(float *)0x1182D764 * err + pred;     /* noise reduction with a share of the rest */
/* ---- mode 2, 0x1180E1E8-0x1180E550: notch, then noise reduction, 23 taps each ----
 (flag 6, manual notch, on: result = in, nothing is updated) */
float *wn = (float *)0x11818220, *hn = (float *)0x118182E0, *rn = (float *)0x11818360;  /* notch */
float *wr = (float *)0x118181C0, *hr = (float *)0x11818280, *rr = (float *)0x11818340;  /* NR */
p = *(uint32_t *)0x1182D780;
delayed = rn[p];
rn[p] = in;
*(uint32_t *)0x1182D780 = (p + 1) & 31;     /* delay 32 */
/* 0x1180E234-0x1180E250: SPLOOPD ii = 1, ILC = 18, so 22 passes. Wrong above: one move only. */
for (i = 0; i < 22; i++)
  hn[i] = hn[i + 1];
hn[22] = delayed;
/* 0x1180E26C-0x1180E298: SPLOOPD ii = 4, ILC = 22, so 23 passes. A6 = hn, B4 = wn, A5 = sum.
 The packet has protected loads. Wrong above: one tap only. */
pred = 0.0f;
for (i = 0; i < 23; i++)
  pred += wn[i] * hn[i];
err = in - pred;                            /* 0x1182D754 and 0x1182D75C; notch output */
step = (float)((double)err * 0.05);         /* 0x1182D758 */
/* 0x1180E2D2-0x1180E398: SPLOOPD ii = 6, ILC = 22, so 23 passes; body 41 cycles. The SPMASK instructions only
 load constants. The history is loaded into B22 (0x1180E2E0, IDA: B6), the lower limit is B21:B20
 (0x1180E37A, IDA: B4). Leakage and compare in double, step product in single precision.
 Wrong above: one weight only. */
for (i = 0; i < 23; i++) {
  float v = (float)((double)(step * hn[i]) + (double)wn[i] * 0.999995);
  if ((double)v > 0.999995)  v = 0.999995f;
  if ((double)v < -0.999995) v = -0.999995f;
  wn[i] = v;
}
p = *(uint32_t *)0x1182D77C;
delayed = rr[p];
rr[p] = err;
*(float *)0x1182D75C = err;
*(uint32_t *)0x1182D77C = (p + 1) & 7;      /* delay 8 */
/* 0x1180E3D8-0x1180E3F4: as 0x1180E234, 22 passes */
for (i = 0; i < 22; i++)
  hr[i] = hr[i + 1];
hr[22] = delayed;
/* 0x1180E410-0x1180E440: as 0x1180E26C, 23 passes */
pred = 0.0f;
for (i = 0; i < 23; i++)
  pred += wr[i] * hr[i];
float err2 = err - pred;                    /* 0x1182D754 */
step = err2 * *(float *)0x1182D768;
/* 0x1180E468-0x1180E528: as 0x1180E2D2, 23 passes, with 0.99995 (high word made from the old
 constants in A7 and B21 minus 94; 0x1180E50A writes B20, IDA: B4) */
for (i = 0; i < 23; i++) {
  float v = (float)((double)(step * hr[i]) + (double)wr[i] * 0.99995);
  if ((double)v > 0.99995)  v = 0.99995f;
  if ((double)v < -0.99995) v = -0.99995f;
  wr[i] = v;
}
result = *(float *)0x1182D764 * err2 + pred;
/* ---- end, 0x1180E84C-0x1180E8AC ----  mode 0: result = in.
 C above is right here, but the return value of sub_1180D994 is missing: */
*(float *)0x1182D7A0 = result;
float out = sub_1180D994(0x11818460, result);       /* tone control */
*(float *)0x1182D7A0 = out;
return out;

/* @@ 0x1180E8B0 sub_1180E8B0 | 912B | ghidra | callers(1): sub_1180F498 */
void sub_1180E8B0(int param_1,float param_2,undefined4 param_3,undefined4 param_4,float param_5)
{
 bool bVar1;
 bool bVar2;
 uint uVar3;
 float fVar4;
 float *pfVar5;
 float *pfVar6;
 float *pfVar7;
 float fVar8;
 float *pfVar9;
 short *psVar10;
 short *psVar11;
 int iVar12;
 int iVar13;
 bVar1 = false;
 if (DAT_1182d688 == 0) {
  DAT_1182d688 = 1;
  sub_118003C0((uint *)&DAT_11816810,(uint *)0x1);
 }
 if (DAT_1182d68c == 0) {
  DAT_1182d68c = 1;
  sub_118003C0((uint *)&DAT_11816838,(uint *)0x1);
 }
 uVar3 = (DAT_1181603c & 0xffff) >> 8;
 if (DAT_1182d691 != uVar3) {
  DAT_1182d691 = (byte)((DAT_1181603c & 0xffff) >> 8);
  fVar8 = (float)uVar3;
  if (fVar8 <= 100.0) {
   DAT_1182d618 = fVar8 * 0.02 + -2.0;
  }
  else if (200.0 < fVar8) {
   DAT_1182d618 = 0.0;
  }
  else {
   DAT_1182d618 = fVar8 * 0.01 + -1.0;
  }
  DAT_1182d618 = sub_11815100(10.0,DAT_1182d618);
 }
 if (param_1 != 0) {
  if (DAT_1182d690 != '\0') {
   sub_118004D8((short *)&DAT_11816810,(int *)&PTR_DAT_11816244);
   sub_118004D8((short *)&DAT_11816838,(int *)&PTR_DAT_1181622c);
   DAT_1182d690 = '\0';
   c6000_sploopd(1,0);
   _DAT_11816860 = 0;
   c6000_spkernel(0x20);
  }
  if (_LAB_11816000 << 9 < 0) {
   if (_LAB_11816004 << 0x1b < 0) {
    iVar12 = 4;
    psVar10 = (short *)&DAT_11816838;
    fVar8 = 0.04765;
    pfVar5 = (float *)0x11816858;
    pfVar6 = (float *)(param_1 + 0x2f0);
    do {
     fVar4 = sub_1180082C(psVar10,*pfVar6);
     pfVar5 = pfVar5 + 2;
     *pfVar5 = fVar8 * fVar4;
     pfVar7 = pfVar6 + 1;
     fVar4 = sub_1180082C(psVar10,*pfVar6);
     pfVar5[1] = fVar8 * fVar4;
     iVar12 = iVar12 + -1;
     param_5 = DAT_1182d618;
     pfVar6 = pfVar7;
    } while (iVar12 != 0);
   }
   else if ((_LAB_11816010 & 0xffff) >> 8 == 0xd) {
    c6000_sploopd(1,0);
    c6000_spmask(2);
    c6000_spmask(8);
    c6000_spmask(8);
    c6000_spkernel(0x30);
    _DAT_11816860 = CONCAT44(DAT_11816864,*(float *)(param_1 + 0x300) * 0.67418);
    param_5 = DAT_1182d618;
   }
   else {
    pfVar5 = (float *)(param_1 + 0x300);
    bVar2 = true;
    iVar12 = 8;
    psVar11 = (short *)&DAT_11816810;
    fVar4 = 0.3285;
    psVar10 = (short *)&DAT_11816810;
    pfVar6 = &DAT_11816860;
    fVar8 = param_2;
    do {
     pfVar7 = pfVar6;
     pfVar9 = pfVar5;
     if (bVar1) {
      psVar10 = (short *)sub_1180082C(psVar10,fVar8);
      pfVar7 = pfVar6;
      pfVar9 = pfVar5;
     }
     if (bVar2) {
      psVar10 = (short *)sub_1180082C(psVar10,fVar8);
     }
     bVar2 = false;
     pfVar5 = pfVar9 + 1;
     pfVar6 = pfVar7 + 1;
     *pfVar7 = fVar4 * (*pfVar9 + (float)psVar10);
     iVar12 = iVar12 + -1;
     if (iVar12 == 0) {
      param_5 = DAT_1182d618;
     }
     else {
      fVar8 = param_2;
      psVar10 = psVar11;
     }
     bVar1 = iVar12 != 0;
    } while (iVar12 != 0);
   }
  }
  else if (_LAB_11816004 << 0x1b < 0) {
   c6000_sploopd(1,0);
   _DAT_11816860 = 0;
   c6000_spkernel(0);
   param_5 = DAT_1182d618;
  }
  else if ((_LAB_11816010 & 0xffffff) >> 0x10 == 0xd) {
   iVar12 = 4;
   psVar10 = (short *)&DAT_11816838;
   pfVar5 = (float *)0x11816858;
   fVar8 = 0.3285;
   pfVar6 = (float *)(param_1 + 0x284);
   do {
    fVar4 = sub_1180082C(psVar10,*pfVar6);
    pfVar5 = pfVar5 + 2;
    *pfVar5 = fVar8 * fVar4;
    pfVar7 = pfVar6 + 1;
    fVar4 = sub_1180082C(psVar10,*pfVar6);
    pfVar5[1] = fVar8 * fVar4;
    iVar12 = iVar12 + -1;
    param_5 = DAT_1182d618;
    pfVar6 = pfVar7;
   } while (iVar12 != 0);
  }
  else {
   iVar12 = 0x280;
   iVar13 = 8;
   fVar8 = *(float *)(param_1 + 0x280);
   fVar4 = 0.3285;
   psVar10 = (short *)&DAT_11816810;
   pfVar5 = &DAT_11816860;
   while( true ) {
    fVar8 = sub_1180082C(psVar10,fVar8);
    *pfVar5 = fVar4 * fVar8;
    iVar13 = iVar13 + -1;
    param_5 = DAT_1182d618;
    if (iVar13 == 0) break;
    fVar8 = *(float *)(iVar12 + param_1);
    pfVar5 = pfVar5 + 1;
   }
  }
  c6000_sploopd(3,0);
  c6000_spmask(2);
  fVar8 = param_5 * DAT_11816860;
  c6000_spmask(8);
  c6000_spmask(8);
  c6000_spmask(8);
  c6000_spmask(8);
  c6000_spmask(5);
  if (0.999999 < fVar8) {
   fVar8 = 0.999999;
  }
  c6000_spmask(5);
  if (fVar8 < -0.999999) {
   fVar8 = -0.999999;
  }
  _DAT_11816860 = CONCAT44(DAT_11816864,fVar8);
  c6000_spkernel(0x38);
  *(int *)(param_1 + 0x120) = (int)(fVar8 * 2.1260088e+09);
 }
 return;
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* Arguments: A4 = frame, B4 = voice (one float at 12 kHz). The code from 0x1180EC40 on is the second part (1180EC40.c).
 buf = 0x11816860 (8 floats), flags0 = *(uint32_t *)0x11816000, flags1 = *(uint32_t *)0x11816004. */
/* 0x1180E8B0-0x1180EA14: C above is right here: constructors, level curve (powf(10, x), x = 0.02n - 2 up to 100, 0.01n - 1 up to 200, then 0),
 loading of the filters 0x11816810 and 0x11816838. */
/* 0x1180EA16-0x1180EA2C: SPLOOPD ii = 1, ILC = 0, so 4 passes of 8 bytes. A3 = buf, A5:A4 = 0.
 Wrong above: only the first pass is shown. */
for (i = 0; i < 8; i++)
  buf[i] = 0.0f;
if (!(flags0 & (1 << 22))) {                            /* receiver not active */
  if (flags1 & 0x10) {
    /* 0x1180EB34-0x1180EB50: SPLOOPD ii = 1, ILC = 0, so 4 passes of 8 bytes: silence.
     Wrong above: only the first pass is shown. */
    for (i = 0; i < 8; i++)
      buf[i] = 0.0f;
  } else if (((*(uint32_t *)0x11816010 >> 16) & 0xFF) == 0x0D) {
    /* 0x1180EA60-0x1180EACC: C above is right here: every sample goes twice through the filter */
    float *p = (float *)(frame + 0x284);
    for (i = 0; i < 4; i++) {
      buf[2 * i]     = 0.3285f * filter_process((void *)0x11816838, p[i]);
      buf[2 * i + 1] = 0.3285f * filter_process((void *)0x11816838, p[i]);
    }
  } else {
    /* 0x1180EAD0-0x1180EB30: C above is right here: the same sample 8 times */
    for (i = 0; i < 8; i++)
      buf[i] = 0.3285f * filter_process((void *)0x11816810, *(float *)(frame + 0x280));
  }
} else if (flags1 & 0x10) {
  /* 0x1180EB54-0x1180EB68 and 0x1180EC40-0x1180ECA8: C above is right here: IF output */
  float *p = (float *)(frame + 0x2F0);
  for (i = 0; i < 4; i++) {
    buf[2 * i]     = 0.04765f * filter_process((void *)0x11816838, p[i]);
    buf[2 * i + 1] = 0.04765f * filter_process((void *)0x11816838, p[i]);
  }
} else if (((*(uint32_t *)0x11816010 >> 8) & 0xFF) != 0x0D) {
  /* 0x1180EB80-0x1180EBF0: C above is right in effect; the two calls with bVar1 / bVar2 are the first call (0x1180EB88) and
   the call in the delay slots of the loop branch (0x1180EBE4), one per pass. The dropped block 0x1180EBEC
   is the exit of the loop (output pointer frame + 0x120). */
  float *p = (float *)(frame + 0x300);
  for (i = 0; i < 8; i++)
    buf[i] = 0.3285f * (p[i] + filter_process((void *)0x11816810, voice));
} else {
  /* 0x1180EBF4-0x1180EC38: SPLOOPD ii = 1, ILC = 4, so 4 + 4 = 8 passes; body 10 cycles.
   Registers: A4 = input, B5 = buf, B6 = 0.67418 (0x3F2C970F). Wrong above: only the first pass is shown. */
  float *p = (float *)(frame + 0x300);
  for (i = 0; i < 8; i++)
    buf[i] = 0.67418f * p[i];
}
/* 0x1180ECB4-0x1180ED4E: volume, limiter, conversion. SPLOOPD ii = 3, ILC = 6, so 8 passes. Details in 1180EC40.c.
 Wrong above: only the first pass is shown. */
int32_t *out = (int32_t *)(frame + 0x120);
for (i = 0; i < 8; i++) {
  float y = flt_1182D618 * buf[i];
  if (y > 0.999999f)
    y = 0.999999f;
  if (y < -0.999999f)
    y = -0.999999f;
  buf[i] = y;
  out[i] = (int32_t)(y * 2126008832.0f);
}
return;

/* @@ 0x1180EC40 sub_1180EC40 | 288B | ghidra | callers(1): sub_1180E8B0 */
void sub_1180EC40(void)
{
 float fVar1;
 int unaff_A10;
 float *pfVar2;
 float fVar3;
 short *psVar4;
 int iVar5;
 float *pfVar6;
 float *pfVar7;
 iVar5 = 4;
 psVar4 = (short *)&DAT_11816838;
 fVar3 = 0.04765;
 pfVar2 = (float *)0x11816858;
 pfVar6 = (float *)(unaff_A10 + 0x2f0);
 do {
  fVar1 = sub_1180082C(psVar4,*pfVar6);
  pfVar2 = pfVar2 + 2;
  *pfVar2 = fVar3 * fVar1;
  pfVar7 = pfVar6 + 1;
  fVar1 = sub_1180082C(psVar4,*pfVar6);
  pfVar2[1] = fVar3 * fVar1;
  iVar5 = iVar5 + -1;
  pfVar6 = pfVar7;
 } while (iVar5 != 0);
 c6000_sploopd(3,0);
 c6000_spmask(2);
 DAT_11816860 = DAT_1182d618 * DAT_11816860;
 c6000_spmask(8);
 c6000_spmask(8);
 c6000_spmask(8);
 c6000_spmask(8);
 c6000_spmask(5);
 if (0.999999 < DAT_11816860) {
  DAT_11816860 = 0.999999;
 }
 c6000_spmask(5);
 if (DAT_11816860 < -0.999999) {
  DAT_11816860 = -0.999999;
 }
 c6000_spkernel(0x38);
 *(int *)(unaff_A10 + 0x120) = (int)(DAT_11816860 * 2.1260088e+09);
 return;
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* 0x1180EC40-0x1180ECA8: C above is right here: each of 4 samples from frame + 0x2F0 goes twice through
 the filter object 0x11816838 (hold interpolation by 2), times 0.04765, into 8 floats at 0x11816860. */
/* 0x1180ECAC-0x1180ED4E: volume, limiter and conversion of the 8 samples. SPLOOPD ii = 3, ILC = 6,
 so 8 passes; body 24 cycles. The constants are loaded in the first pass only (SPMASK).
 Registers: A16/B9 = buffer read/write, B7 = output, A8 = volume, B6/B5 = limits, A9 = scale.
 Wrong above: only the first sample is shown. */
float vol = flt_1182D618;
float *buf = (float *)0x11816860;
int32_t *out = (int32_t *)(frame + 0x120);
for (i = 0; i < 8; i++) {
  float y = vol * buf[i];
  if (y > 0.999999f)
    y = 0.999999f;
  if (y < -0.999999f)                      /* tested on the value limited above */
    y = -0.999999f;
  buf[i] = y;                              /* limited value goes back to the buffer */
  out[i] = (int32_t)(y * 2.1260088e9f);    /* 0x4EFD70A4 = 0.99 * 2^31; truncation */
}
return;

/* @@ 0x1180ED60 sub_1180ED60 | 220B | ghidra | callers(0):  */
float sub_1180ED60(void)
{
 if (_LAB_11816000 << 0x15 < 0) {
  if (DAT_1182d6a4 < 0x3c) {
   DAT_1182d6a4 = DAT_1182d6a4 + 1;
   DAT_1182d6a0 = 0.0;
  }
  else {
   DAT_1182d6a4 = 0x3c;
   DAT_1182d6a0 = DAT_1182d6a0 * 0.97938216 + 0.020617818;
  }
 }
 else {
  DAT_1182d6a0 = DAT_1182d6a0 * 0.82540417;
  if (DAT_1182d6a0 < 0.0001) {
   DAT_1182d6a0 = 0.0;
   DAT_1182d6a4 = 0;
  }
 }
 return DAT_1182d6a0;
}

/* @@ 0x1180EE3C sub_1180EE3C | 52B | ghidra | callers(0):  */
bool sub_1180EE3C(float *param_1)
{
 return 1e-06 <= ABS(*param_1);
}

/* @@ 0x1180EE70 sub_1180EE70 | 820B | ghidra | callers(1): sub_1180F498 */
/* WARNING: Restarted to delay deadcode elimination for space: ram */
float sub_1180EE70(float *param_1)
{
 uint uVar1;
 float fVar2;
 float fVar3;
 if (DAT_1182d6a8 == 0) {
  DAT_1182d6a8 = 1;
  DAT_1181629c = 0.0;
  DAT_118162a0 = 0;
  DAT_118162a8 = 0xbf800000;
  DAT_118162a4 = 0;
  DAT_118162b0 = 0x3dcccccd;
  sub_11815E40((undefined4 *)&DAT_11816880);
 }
 uVar1 = (_LAB_11816028 & 0x7fff) >> 8;
 if (DAT_1182d61e != '\0' || (int)DAT_1182d61c != uVar1) {
  DAT_1182d61c = (short)((_LAB_11816028 & 0x7fff) >> 8);
  DAT_118162a8 = 0xbf800000;
  DAT_118162a4 = 0;
  fVar2 = sub_11815DE0((float)uVar1 * 5.0 + 300.0,8000.0);
  if (1e-06 <= ABS(fVar2)) {
   DAT_118162b0 = 0xbdcccccd;
   DAT_118162ac = 0xbf800000;
   DAT_1181629c = fVar2;
  }
  else {
   DAT_118162b0 = 0x3dcccccd;
  }
  DAT_1182d61e = '\0';
 }
 if (_LAB_11816000 << 10 < 0) {
  DAT_1182d620 = DAT_1182d620 + *(float *)(&DAT_11816288 + (_LAB_11816010 >> 2 & 0xc));
  if (1.0 < DAT_1182d620) {
   DAT_1182d620 = 1.0;
  }
  DAT_11816078._3_1_ = DAT_11816078._3_1_ | 2;
 }
 else {
  DAT_1182d620 = DAT_1182d620 - *(float *)(&DAT_11816288 + (_LAB_11816010 >> 2 & 0xc));
  if (0.0 <= DAT_1182d620) {
   DAT_11816078._3_1_ = DAT_11816078._3_1_ | 2;
  }
  else {
   DAT_1182d620 = 0.0;
   DAT_11816078._3_1_ = DAT_11816078._3_1_ & 0xfd;
  }
 }
 fVar2 = DAT_1182d620;
 fVar3 = sub_11801098(&DAT_1181629c);
 fVar3 = fVar2 * fVar3 * 0.085955;
 *param_1 = fVar3;
 fVar3 = DAT_11816274 * fVar3;
 fVar2 = sub_11801098(&DAT_1181625c);
 DAT_11816078._0_1_ = (1e-06 <= ABS(DAT_1181625c)) << 6 | (byte)DAT_11816078 & 0xbf;
 return DAT_11816278 * fVar2 * 0.040987 + fVar3;
}

/* @@ 0x1180F1A4 sub_1180F1A4 | 140B | ghidra | callers(0):  */
void sub_1180F1A4(undefined4 *param_1)
{
 uint uVar1;
 uint uVar2;
 ulonglong uVar3;
 int iVar4;
 int iVar5;
 uVar3 = CONCAT44(param_1[10],*param_1) & 0xfffffff8ffffffff;
 iVar5 = (int)(uVar3 >> 0x20) + (int)uVar3;
 iVar4 = param_1[2];
 uVar2 = (uint)(iVar5 == param_1[5]);
 uVar1 = (iVar5 == iVar4 ^ 1) & uVar2;
 if (uVar1 != 0) {
  uVar2 = 0x20;
 }
 if (uVar1 != 0) {
  *(undefined8 *)(param_1 + 6) = *(undefined8 *)((int)param_1 + uVar2);
  param_1[2] = param_1[5];
  iVar4 = param_1[2];
 }
 if (iVar4 == iVar5) {
  param_1[4] = iVar4 + 8;
 }
 else {
  param_1[4] = iVar5;
 }
 return;
}

/* @@ 0x1180F230 sub_1180F230 | 176B | ghidra | callers(0):  */
int sub_1180F230(int *param_1,uint param_2)
{
 bool bVar1;
 bool bVar2;
 int iVar3;
 int iVar4;
 uint uVar5;
 if (param_1 == (int *)0x0) {
  iVar3 = 0;
 }
 else {
  uVar5 = (int)(short)(((ushort)param_2 & 7) * 2 + 1) * (uint)(ushort)(&DAT_11821618)[param_1[1]]
      + 1 >> 3;
  if ((param_2 & 8) == 0) {
   iVar3 = *param_1 + uVar5;
  }
  else {
   iVar3 = *param_1 - uVar5;
  }
  bVar2 = iVar3 < -0x8000;
  if (bVar2) {
   iVar3 = -0x8000;
  }
  if (0x7fff < iVar3) {
   iVar3 = 0x7fff;
  }
  *param_1 = iVar3;
  iVar4 = param_1[1] + (int)*(char *)((param_2 & 0xf) + 0x11822ec8);
  bVar1 = iVar4 < 0;
  if (bVar1) {
   iVar4 = 0;
  }
  bVar2 = !bVar1 && bVar2;
  if (!bVar1) {
   bVar2 = 0x58 < iVar4;
  }
  if (bVar2) {
   iVar4 = 0x58;
  }
  param_1[1] = iVar4;
  iVar3 = (int)(short)iVar3;
 }
 return iVar3;
}

/* @@ 0x1180F2E0 sub_1180F2E0 | 440B | ghidra | callers(0):  */
/* WARNING: Restarted to delay deadcode elimination for space: ram */
int sub_1180F2E0(int *param_1)
{
 bool bVar1;
 ushort uVar2;
 bool bVar3;
 uint uVar4;
 int iVar5;
 uint uVar6;
 uint uVar7;
 uint uVar8;
 uint uVar9;
 uVar2 = *(ushort *)(param_1 + 1);
 if (uVar2 == 0) {
  *(undefined2 *)(param_1 + 1) = 0;
  DAT_11818a58 = 0;
  DAT_11818a5c = 0;
  iVar5 = 0;
 }
 else {
  uVar7 = param_1[10];
  if ((int)uVar7 < 0) {
   param_1[10] = uVar7 + 1;
   iVar5 = 0;
  }
  else {
   uVar8 = (uVar7 & 0xfffffff8) + *param_1;
   uVar6 = param_1[2];
   uVar7 = param_1[5];
   uVar9 = uVar8 == uVar6 ^ 1;
   uVar4 = uVar9 & uVar8 == uVar7;
   if (uVar4 != 0) {
    uVar9 = 0x20;
   }
   if (uVar4 != 0) {
    *(undefined8 *)(param_1 + 6) = *(undefined8 *)((int)param_1 + uVar9);
    uVar2 = *(ushort *)(param_1 + 1);
    param_1[2] = param_1[5];
    uVar6 = param_1[2];
   }
   bVar3 = uVar6 != uVar8;
   if (bVar3) {
    param_1[4] = uVar8;
    uVar7 = 0;
   }
   else {
    uVar8 = (int)param_1 + (param_1[10] & 7U);
   }
   bVar3 = !bVar3;
   if (bVar3) {
    uVar7 = (uint)*(byte *)(uVar8 + 0x18);
   }
   if (bVar3 && 0xe < uVar2) {
    param_1[4] = uVar6 + 8;
   }
   if ((uVar2 & 1) == 0) {
    uVar7 = uVar7 & 0xf;
   }
   else {
    uVar7 = (uVar7 & 0xfff) >> 4;
    param_1[10] = param_1[10] + 1;
   }
   *(short *)(param_1 + 1) = (short)param_1[1] + -1;
   uVar4 = (uint)(ushort)(&DAT_11821618)[DAT_11818a5c] *
       (int)(short)(((ushort)uVar7 & 7) * 2 + 1) + 1 >> 3;
   if ((uVar7 & 8) != 0) {
    uVar4 = -uVar4;
   }
   DAT_11818a58 = uVar4 + DAT_11818a58;
   bVar3 = DAT_11818a58 < -0x8000;
   if (bVar3) {
    DAT_11818a58 = -0x8000;
   }
   if (0x7fff < DAT_11818a58) {
    DAT_11818a58 = 0x7fff;
   }
   DAT_11818a5c = DAT_11818a5c + *(char *)((uVar7 & 0xf) + 0x11822ec8);
   bVar1 = DAT_11818a5c < 0;
   if (bVar1) {
    DAT_11818a5c = 0;
   }
   bVar3 = !bVar1 && bVar3;
   if (!bVar1) {
    bVar3 = 0x58 < DAT_11818a5c;
   }
   if (bVar3) {
    DAT_11818a5c = 0x58;
   }
   iVar5 = (int)(short)DAT_11818a58;
  }
 }
 return iVar5;
}

