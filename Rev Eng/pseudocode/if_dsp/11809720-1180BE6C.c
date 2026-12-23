/* @@ 0x11809720 sub_11809720 | 7432B | ghidra | callers(1): sub_1180F498 */
/* WARNING: C6000 same-packet hazard at 1180a704, 1180a70c: an instruction reads a register before
 an earlier write to it takes effect, in its execute packet or while a late result is in flight,
 so this C may be wrong (issues #71, #152) */
void sub_11809720(int *param_1,float param_2,float *param_3)
{
 bool bVar1;
 bool bVar2;
 bool bVar3;
 byte bVar4;
 uint in_A1;
 uint uVar5;
 short *psVar6;
 int iVar7;
 float fVar8;
 short *psVar9;
 float fVar10;
 ulonglong *puVar11;
 uint uVar12;
 float *pfVar13;
 float fVar14;
 ulonglong uVar15;
 undefined8 uVar16;
 uint *puVar17;
 uint *puVar18;
 undefined4 in_A16;
 uint *puVar19;
 int *piVar20;
 undefined4 *puVar22;
 undefined4 *puVar21;
 float *pfVar24;
 float *pfVar23;
 float *pfVar25;
 uint *in_A22;
 uint *in_A23;
 int iVar26;
 int iVar27;
 uint uVar28;
 float fVar29;
 float *pfVar30;
 float fVar31;
 float afStack_90 [2];
 float afStack_88 [8];
 undefined8 uStack_68;
 undefined8 uStack_60;
 int *piStack_48;
 float *pfStack_44;
 uint *puStack_40;
 int iStack_3c;
 bVar1 = false;
 pfVar25 = afStack_90;
 pfVar13 = afStack_90;
 if (param_3 != (float *)0x0 && param_1 != (int *)0x0) {
  piStack_48 = param_1;
  pfStack_44 = param_3;
  if (DAT_1182d928 == 0) {
   DAT_1182d928 = 1;
   sub_118003C0((uint *)&DAT_11819550,(uint *)0x1);
  }
  if (DAT_1182d92c == 0) {
   DAT_1182d92c = 1;
   sub_118003C0((uint *)&DAT_11819578,(uint *)0x1);
  }
  if (DAT_1182d930 == 0) {
   DAT_1182d930 = 1;
   sub_118003C0((uint *)&DAT_118195a0,(uint *)0x1);
  }
  if (DAT_1182d934 == 0) {
   DAT_1182d934 = 1;
   DAT_118195c8 = 0;
   DAT_118195d4 = 0;
   DAT_118195cc = 0x3f800000;
   DAT_118195e0 = 50000;
   DAT_118195d8 = 0xfffffffffffe7960;
   DAT_118195ca = 0;
  }
  if (DAT_1182d938 == 0) {
   DAT_1182d938 = 1;
   DAT_118195f0 = 0;
   DAT_118195fc = 0;
   DAT_118195f4 = 0x3f800000;
   DAT_11819608 = 50000;
   DAT_11819600 = 0xfffffffffffe7960;
   DAT_118195f2 = 0;
  }
  if (DAT_1182d93c == 0) {
   DAT_1182d93c = 1;
   DAT_11819618 = 0;
   DAT_11819624 = 0;
   DAT_1181961c = 0x3f800000;
   DAT_11819630 = 50000;
   uRam11819628 = 0xfffffffffffe7960;
   uRam1181961a = 0;
  }
  if (_DAT_1182d940 == 0) {
   _DAT_1182d940 = 1;
   sRam11819640 = 0;
   uRam1181964c = 0;
   uRam11819644 = 0x3f800000;
   uRam11819658 = 50000;
   uRam11819650 = 0xfffffffffffe7960;
   uRam11819642 = 0;
  }
  if (_DAT_1182d944 == 0) {
   _DAT_1182d944 = 1;
   uRam11819668 = 0;
   uRam11819674 = 0;
   uRam1181966c = 0x3f800000;
   uRam11819680 = 50000;
   uRam11819678 = 0xfffffffffffe7960;
   uRam1181966a = 0;
  }
  if (_DAT_1182d948 == 0) {
   _DAT_1182d948 = 1;
   sub_118003C0((uint *)0x11819690,(uint *)0x1);
  }
  if (_DAT_1182d94c == 0) {
   fRam118196b8 = 0.0;
   _DAT_1182d94c = 1;
  }
  uVar15 = CONCAT44(&DAT_11816048,DAT_11816048) & 0xffffffff000000ff;
  if ((uint)DAT_1182d95e != (uint)uVar15) {
   DAT_1182d95e = (byte)uVar15;
   DAT_1182d8a8 = (float)(DAT_11816048 & 0xff) * 0.003921569;
   fRam118196b8 = DAT_1182d8a8;
  }
  uVar5 = (uint)uVar15 == 0 ^ 1;
  if ((int)DAT_1182d95f != uVar5) {
   DAT_1182d95f = (char)uVar5;
   DAT_1182d8d8 = 1.0;
   DAT_1182d8dc = 0.0;
  }
  iVar27 = (int)(uVar15 >> 0x20);
  puVar18 = (uint *)(iVar27 + -0x48);
  uVar5 = (uint)DAT_1182d95d;
  if (DAT_1182d954 == '\0') {
   uVar12 = *puVar18;
   uVar16 = CONCAT44((int)DAT_1182d95c,(uVar12 & 3) >> 1);
  }
  else {
   sub_118004D8((short *)&DAT_11819550,(int *)&PTR_DAT_11818ca8);
   sub_118004D8((short *)&DAT_11819578,(int *)&PTR_DAT_11818ca8);
   sub_118004D8(&DAT_11819618,(int *)&PTR_DAT_11816244);
   sub_118004D8((short *)&DAT_118195a0,(int *)&PTR_DAT_11818c90);
   sub_118004D8(&DAT_118195c8,(int *)&PTR_DAT_11818c9c);
   sub_118004D8(&DAT_118195f0,(int *)&PTR_DAT_11816220);
   sub_118004D8((short *)0x11819640,(int *)&PTR_DAT_11816238);
   sub_118004D8((short *)0x11819668,(int *)&PTR_DAT_11816238);
   sub_118004D8((short *)0x11819690,(int *)&PTR_DAT_1181622c);
   if (0 < _DAT_11819550) {
    c6000_sploop(1,0);
    *puRam11819574 = 0;
    c6000_spkernel(0x20);
   }
   DAT_1182d954 = '\0';
   uVar12 = *puVar18;
   uVar28 = (uVar12 & 3) >> 1;
   DAT_1182d95c = (char)uVar28;
   uVar5 = (uint)DAT_1182d95c;
   uVar16 = CONCAT44(uVar5,uVar28);
   DAT_1182d95d = (char)((uVar12 & 3) >> 1);
  }
  uVar28 = (uVar12 & 7) >> 2;
  bVar2 = (int)((ulonglong)uVar16 >> 0x20) != (int)uVar16;
  bVar3 = uVar5 != uVar28;
  if (bVar2) {
   uVar28 = (uVar12 & 7) >> 2;
  }
  if (bVar2 || bVar3) {
   DAT_1182d95c = (char)uVar16;
   DAT_1182d95d = (char)uVar28;
   DAT_1182d955 = '\x01';
  }
  fVar14 = 0.0;
  if (_DAT_1182d950 == 0) {
   _DAT_1182d950 = 1;
   uRam118196bc = 0;
  }
  uVar5 = *(uint *)(iVar27 + -0xc) & 0xffffff;
  uVar12 = uVar5 >> 0x10;
  if (DAT_1182d960 != uVar12) {
   DAT_1182d960 = (byte)(uVar5 >> 0x10);
   fVar31 = (float)uVar12;
   if (fVar31 <= 100.0) {
    _DAT_1182d964 = fVar31 * 0.02 + -2.0;
   }
   else {
    _DAT_1182d964 = fVar14;
    if (fVar31 <= 200.0) {
     _DAT_1182d964 = fVar31 * 0.01 + -1.0;
    }
   }
   _DAT_1182d964 = sub_11815100(10.0,_DAT_1182d964);
  }
  piStack_48[0xad] = 0;
  piStack_48[0xa0] = 0;
  if ((*(uint *)(iVar27 + -0x38) & 0xffffff) >> 0x10 == 0xd) {
   psVar6 = (short *)0x11819690;
   if ((*puVar18 & 2) == 0) {
    iVar7 = *piStack_48;
    iVar26 = 4;
    fVar14 = 4.656613e-10;
    fVar31 = 6.4;
    pfVar23 = (float *)0x118196c0;
    pfVar30 = (float *)(piStack_48 + 0xa1);
    piVar20 = piStack_48;
    while( true ) {
     fVar8 = sub_1180082C(psVar6,fVar14 * (float)iVar7);
     *pfVar23 = fVar31 * _DAT_1182d964 * fVar8;
     psVar9 = (short *)sub_1180082C(psVar6,fVar14 * (float)piVar20[1]);
     fVar8 = DAT_1182d8a8 * *pfVar23;
     *pfVar30 = fVar8;
     iVar26 = iVar26 + -1;
     piVar20 = piVar20 + 2;
     if (iVar26 == 0) break;
     iVar7 = *piVar20;
     pfVar23 = pfVar23 + 1;
     pfVar30 = pfVar30 + 1;
    }
    bVar1 = false;
   }
   else {
    pfVar23 = (float *)(piStack_48 + 0xa1);
    bVar2 = true;
    iVar7 = 4;
    pfVar30 = (float *)0x118196c0;
    do {
     fVar14 = 0.0;
     pfVar24 = pfVar23;
     psVar9 = psVar6;
     if (bVar1) {
      psVar9 = (short *)sub_1180082C(psVar6,0.0);
      pfVar24 = pfVar23;
     }
     if (bVar2) {
      psVar9 = (short *)sub_1180082C(psVar9,fVar14);
     }
     bVar2 = false;
     *pfVar30 = (float)psVar9;
     psVar9 = (short *)sub_1180082C(psVar6,0.0);
     fVar8 = DAT_1182d8a8;
     pfVar23 = pfVar24 + 1;
     *pfVar24 = *pfVar30 * DAT_1182d8a8;
     iVar7 = iVar7 + -1;
     bVar1 = iVar7 != 0;
     pfVar30 = pfVar30 + 1;
    } while (iVar7 != 0);
   }
   iVar7 = (int)DAT_1182d924;
   if (bVar1) {
    sub_1180082C(psVar9,fVar8);
   }
   bVar1 = false;
   if (iVar7 != 0) {
    c6000_sploopw(2,2);
    c6000_spmask(3);
    c6000_spmask(4);
    uRam118194d8 = 0;
    fRam118194d0 = 0.0;
    c6000_spkernel(0);
    DAT_1182d924 = '\0';
   }
   c6000_sploopd(4,0);
   fVar14 = fRam118196c0 * 0.06965944 * 0.91068536;
   in_A16 = 0;
   c6000_spmask(2);
   fVar31 = fRam118196c4 * 0.06965944 * 0.91068536;
   c6000_spmask(8);
   c6000_spmask(4);
   if (fVar14 <= 0.0) {
    *(float *)(_DAT_1182d920 * 4 + 0x118194d0) = -fVar14;
   }
   uVar15 = (CONCAT44(fVar31,_DAT_1182d920 + 1) ^ 0x8000000000000000) & 0xffffffff0000001f;
   if (fVar14 > 0.0) {
    *(float *)(_DAT_1182d920 * 4 + 0x118194d0) = fVar14;
   }
   iVar7 = (int)uVar15;
   _DAT_1182d920 = iVar7 + 1U & 0x1f;
   if (0.0 < fVar31) {
    *(float *)(iVar7 * 4 + 0x118194d0) = fVar31;
   }
   if (0.0 >= fVar31) {
    *(int *)(iVar7 * 4 + 0x118194d0) = (int)(uVar15 >> 0x20);
   }
   fVar14 = _DAT_1182d918;
   c6000_spkernel(0x12);
   uRam1182d91c = 0x3c1fe868;
   c6000_sploopw(4,2);
   c6000_spmask(2);
   c6000_spmask(8);
   fVar31 = 4.48416e-44;
   c6000_spmask(1);
   c6000_spkernel(0);
   fRam1182d914 = 0.0;
   if (0.0 < fRam118194d0) {
    fRam1182d914 = fRam118194d0;
   }
   uVar15 = (ulonglong)CONCAT14((byte)DAT_11816078,(uint)(byte)DAT_11816078);
   bVar4 = (byte)DAT_11816078 & 8;
   if (((byte)DAT_11816078 & 8) == 0) {
    fVar31 = -NAN;
   }
   if (((byte)DAT_11816078 & 8) == 0) {
    fVar31 = (float)((uint)fVar31 & 0xffff | 0x3c470000);
   }
   if (((byte)DAT_11816078 & 8) == 0) {
    _DAT_1182d918 = fVar31;
   }
   if (((byte)DAT_11816078 & 8) == 0 && (((byte)DAT_11816078 & 8) != 0 || fVar31 < fRam1182d914))
   {
    uVar15 = (ulonglong)CONCAT14((byte)DAT_11816078,(uint)(byte)DAT_11816078) | 8;
    DAT_11816078._0_1_ = (byte)uVar15;
   }
   fVar31 = fRam1182d914;
   if (bVar4 != 0) {
    uVar5 = (uint)(uVar15 >> 0x20);
    if (fVar14 <= fRam1182d914) {
     uVar15 = (ulonglong)(uVar5 | 8);
     DAT_11816078._0_1_ = (byte)(uVar5 | 8);
    }
    else {
     _DAT_1182d918 = fVar14 * 0.999;
     if (_DAT_1182d918 < fRam1182d914) {
      uVar15 = (ulonglong)(uVar5 | 8);
      DAT_11816078._0_1_ = (byte)(uVar5 | 8);
     }
     else if (fRam1182d914 < 0.00976) {
      uVar15 = (ulonglong)(uVar5 & 0xf7);
      DAT_11816078._0_1_ = (byte)(uVar5 & 0xf7);
     }
    }
   }
  }
  else {
   iVar7 = piStack_48[8];
   iVar26 = 8;
   fVar31 = 4.656613e-10;
   fVar8 = 0.6337879;
   psVar6 = (short *)&DAT_11819550;
   pfVar23 = (float *)&uStack_68;
   piVar20 = piStack_48 + 9;
   while( true ) {
    fVar10 = sub_1180082C(psVar6,fVar31 * fVar8 * (float)iVar7);
    *pfVar23 = fVar10;
    iVar26 = iVar26 + -1;
    if (iVar26 == 0) break;
    iVar7 = *piVar20;
    pfVar23 = pfVar23 + 1;
    piVar20 = piVar20 + 1;
   }
   psVar6 = (short *)&DAT_11819578;
   in_A22 = puVar18;
   if ((*puVar18 & 2) == 0) {
    iVar7 = *piStack_48;
    iVar26 = 8;
    fVar8 = 2.13;
    pfVar23 = afStack_88;
    piVar20 = piStack_48;
    while( true ) {
     piVar20 = piVar20 + 1;
     fVar10 = fVar31 * fVar8 * (float)iVar7;
     psVar9 = (short *)sub_1180082C(psVar6,fVar10);
     *pfVar23 = (float)psVar9;
     iVar26 = iVar26 + -1;
     if (iVar26 == 0) break;
     iVar7 = *piVar20;
     pfVar23 = pfVar23 + 1;
    }
    bVar1 = false;
   }
   else {
    bVar2 = true;
    iVar7 = 8;
    pfVar23 = afStack_88;
    do {
     fVar10 = 0.0;
     psVar9 = psVar6;
     if (bVar1) {
      fVar10 = 0.0;
      psVar9 = (short *)sub_1180082C(psVar6,0.0);
     }
     pfVar30 = pfVar23;
     if (bVar2) {
      psVar9 = (short *)sub_1180082C(psVar9,fVar10);
     }
     bVar2 = false;
     pfVar23 = pfVar30 + 1;
     *pfVar30 = (float)psVar9;
     iVar7 = iVar7 + -1;
     bVar1 = iVar7 != 0;
    } while (iVar7 != 0);
   }
   fVar31 = (float)uStack_68;
   if (bVar1) {
    sub_1180082C(psVar9,fVar10);
   }
   uVar5 = DAT_1182d9fc;
   bVar1 = false;
   fVar8 = fVar31;
   if (fVar31 < 0.0) {
    fVar8 = -fVar31;
   }
   fVar10 = param_2 * 0.3;
   if (fVar10 < 0.0) {
    fVar10 = -fVar10;
   }
   if (DAT_1182da10 == 0) {
    DAT_1182da10 = 0x60;
    DAT_1182da0c = DAT_1182da04 * 0.05 + DAT_1182da0c * 0.95;
    iVar7 = (uint)(byte)DAT_11816078 << 0x1a;
    if (-1 < iVar7) {
     in_A1 = (uint)(DAT_1182d9e4 < DAT_1182da0c);
    }
    if (iVar7 < 0) {
     in_A1 = 0;
    }
    if (in_A1 != 0) {
     DAT_11816078._0_1_ = (byte)DAT_11816078 | 0x20;
    }
    if (iVar7 < 0 && (iVar7 < 0 && DAT_1182da0c < DAT_1182d9ec)) {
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
    DAT_1182da04 = fVar14;
    DAT_1182da08 = fVar14;
   }
   else {
    if (DAT_1182da04 < fVar8) {
     DAT_1182da04 = fVar8;
    }
    if (DAT_1182da08 < fVar10) {
     DAT_1182da08 = fVar10;
    }
    DAT_1182da10 = DAT_1182da10 + -1;
   }
   uVar12 = *(uint *)((int)in_A22 - ((uint)in_A22 & 3));
   if ((uVar12 & 4) != 0) {
    fVar31 = fVar14;
   }
   uVar15 = CONCAT44(fVar31,uVar12);
   *(float *)(DAT_1182d9fc * 4 + 0x11819f38) = fVar31;
   fVar31 = *(float *)(DAT_1182da00 * 4 + 0x11819f38);
   uVar12 = DAT_1182da00;
   puStack_40 = in_A22;
   DAT_1182d9fc = sub_11815960(uVar5 + 1,0x960);
   DAT_1182da00 = sub_11815960(uVar12 + 1,0x960);
   fVar31 = fVar31 + *(float *)((int)(piStack_48 + 0xb6) - ((uint)(piStack_48 + 0xb6) & 3));
   uStack_68 = CONCAT44(uStack_68._4_4_,fVar31);
   if (DAT_1182d955 != '\0') {
    if (0 < *psVar6) {
     c6000_sploop(1,0);
     **(undefined8 **)(psVar6 + 0x12) = 0;
     c6000_spkernel(0x20);
    }
    if (0 < DAT_11819618) {
     c6000_sploop(1,0);
     *puRam1181963c = 0;
     c6000_spkernel(0x20);
    }
    if (0 < _DAT_118195a0) {
     c6000_sploop(1,0);
     *puRam118195c4 = 0;
     c6000_spkernel(0x20);
    }
    if (0 < DAT_118195c8) {
     c6000_sploop(1,0);
     *puRam118195ec = 0;
     c6000_spkernel(0x20);
    }
    if (0 < DAT_118195f0) {
     c6000_sploop(1,0);
     *puRam11819614 = 0;
     c6000_spkernel(0x20);
    }
    if (0 < sRam11819640) {
     c6000_sploop(1,0);
     *puRam11819664 = 0;
     c6000_spkernel(0x20);
    }
    if (0 < sRam11819690) {
     c6000_sploop(1,0);
     *puRam118196b4 = 0;
     c6000_spkernel(0x20);
    }
    if (0 < DAT_11819d08) {
     c6000_sploop(1,0);
     *DAT_11819d2c = 0;
     c6000_spkernel(0x20);
    }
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
    uVar15 = CONCAT44(psVar6 + 0x12,*puVar18);
    _DAT_1182d958 = fVar14;
   }
   if (_DAT_1182d968 == 0) {
    _DAT_1182d968 = 1;
    fRam118196d0 = 0.0;
   }
   uVar5 = *(uint *)(iVar27 + -0xc);
   if ((uint)DAT_1182d96c != (uVar5 & 0xff)) {
    uVar15 = CONCAT44(uVar5,(int)uVar15) & 0xffffffffff;
    fRam118196d0 = (float)(uVar15 >> 0x20) * 0.003921569;
    DAT_1182d96c = (byte)(uVar15 >> 0x20);
   }
   fVar8 = _DAT_1182d964 * afStack_88[0];
   fVar31 = fRam118196d0 * fVar31;
   if ((uVar15 & 8) == 0) {
    iVar7 = *(int *)(iVar27 + 0x10) << 0x1b;
    fVar10 = _DAT_1182d904;
    if (-1 < iVar7) {
     fVar10 = 0.0;
    }
    fVar29 = fVar31;
    if (-1 < iVar7) {
     fVar10 = (float)((uint)fVar10 & 0xffff | 0xc1a00000);
     fVar29 = _DAT_1182d958;
    }
    if (iVar7 < 0) {
     pfVar23 = (float *)0x118194c4;
     iStack_3c = 2;
     pfVar30 = (float *)&DAT_118190c0;
     do {
      pfVar23 = pfVar23 + 1;
      fVar10 = sub_11815274(*pfVar23 * 3.1415927);
      fVar14 = fVar10 + fVar14;
      fVar10 = *pfVar30 + *pfVar23;
      *pfVar23 = fVar10;
      if (1.0 < fVar10) {
       *pfVar23 = fVar10 - 2.0;
      }
      bVar2 = iStack_3c != 1;
      pfVar30 = pfVar30 + 1;
      iStack_3c = iStack_3c + -1;
     } while (bVar2);
     fVar10 = fVar14 * 0.00468864;
     iStack_3c = 0;
     fVar29 = _DAT_1182d958;
    }
   }
   else {
    fVar10 = sub_11815274(_DAT_1182d904 * 3.1415927);
    _DAT_1182d904 = _DAT_1182d904 + 0.29166666;
    if (1.0 < _DAT_1182d904) {
     _DAT_1182d904 = _DAT_1182d904 - 2.0;
    }
    fVar10 = fVar10 * 0.00715678;
    fVar29 = _DAT_1182d958;
   }
   fVar14 = fVar31 + fVar8;
   if (-10.0 <= fVar10) {
    fVar14 = fVar10;
   }
   piStack_48[0xad] = (int)((float)piStack_48[0xad] + fVar14 * 0.7);
   fVar31 = 0.78;
   fVar14 = fVar29 * fVar14 * 0.7 * 0.78;
   uVar15 = 0x3f7bbb14;
   if (0.98332334 <= fVar29) {
    _DAT_1182d958 = 0.99999;
    fVar31 = 0.99999;
   }
   else {
    uVar15 = 0x3c888889;
    _DAT_1182d958 = fVar29 + 0.016666668;
   }
   if ((int)(*puVar18 << 8) < 0) {
    if (_DAT_1182d970 == 0) {
     _DAT_1182d970 = 1;
     sub_11800A88((uint *)0x118196d8,(uint *)0x1);
    }
    bVar1 = fVar10 >= -10.0;
    if (!bVar1) {
     fVar31 = 2.0445576e-28;
     sub_11800C0C((short *)0x118196d8,fVar14);
     fVar14 = fVar31;
    }
    bVar1 = bVar1 && fVar10 < -10.0;
    fVar8 = sub_1180082C((short *)&DAT_118195a0,fVar14);
    fVar10 = DAT_1182d8a4 * fVar8 * 4.0;
    fVar31 = -fVar10;
    if (0.0 <= fVar10) {
     fVar31 = fVar10;
    }
    if (DAT_1182d8dc < fVar31) {
     fVar29 = DAT_1182d8dc - (DAT_1182d8dc - fVar31) * 0.2;
     DAT_1182d8dc = fVar29;
    }
    else {
     fVar29 = DAT_1182d8dc - (DAT_1182d8dc - fVar31) * 0.0003;
     DAT_1182d8dc = DAT_1182d8dc - (DAT_1182d8dc - fVar31) * 0.0003;
    }
    fVar29 = fVar29 * DAT_1182d8d8;
    fVar31 = (fVar29 - 0.03394) * DAT_1182d8d8 * 0.015;
    if (0.03394 < fVar29) {
     fVar31 = DAT_1182d8d8 * (fVar29 - 0.03394) * 0.3;
    }
    DAT_1182d8d8 = DAT_1182d8d8 - fVar31;
    if (DAT_1182d8d8 < 0.03394) {
     DAT_1182d8d8 = 0.03394;
    }
    if (1.0 < DAT_1182d8d8) {
     DAT_1182d8d8 = 1.0;
    }
    pfVar23 = (float *)(piStack_48 + 0xa0);
    *pfVar23 = DAT_1182d8d8 * fVar10 * 2.48662 * DAT_1182d8a8 +
         *(float *)((int)pfVar23 - ((uint)pfVar23 & 3));
    uVar5 = (_LAB_11816010 & 0xffffff) >> 0x10;
    if (uVar5 == 0xc || uVar5 == 0xb) {
     fVar8 = sub_1180082C(&DAT_118195c8,fVar14);
     uVar5 = (_LAB_11816010 & 0xffffff) >> 0x10;
    }
    if ((uVar5 == 0xd || (uVar5 == 0xb || (uVar5 == 10 || uVar5 == 0xc))) || uVar5 == 0x10) {
     if (DAT_1182d8e4 != '\0') {
      c6000_sploopd(1,0);
      uRam118190c8 = 0;
      uRam118190d0 = 0;
      c6000_spkernel(0x20);
      c6000_sploopd(1,0);
      uRam118192c8 = 0;
      uRam118192d0 = 0;
      c6000_spkernel(0x20);
      DAT_1182d8e4 = '\0';
     }
     fVar14 = fVar8;
     if (fVar8 < 0.0) {
      fVar14 = -fVar8;
     }
     *(float *)(_DAT_1182d8e0 * 4 + 0x118190c8) = fVar14;
     uVar15 = CONCAT44(0x90c8,_DAT_1182d8e0 + 1) & 0xffffffff0000007f;
     _DAT_1182d8e0 = (int)uVar15;
     c6000_sploopd(2,0);
     fVar31 = *(float *)((uint)(uVar15 >> 0x20) | 0x11810000);
     c6000_spmask(1);
     c6000_spkernel(0x11);
     fVar14 = 0.0;
     if (0.0 < fVar31) {
      fVar14 = fVar31;
     }
     fVar31 = fVar8 * fVar8 * 0.0078125;
     *(float *)(_DAT_1182d8e8 * 4 + 0x118192c8) = fVar31;
     _DAT_1182d8e8 =
       (_DAT_1182d8e8 -
       (_DAT_1182d8e8 + ((uint)(_DAT_1182d8e8 + 1 >> 6) >> 0x19) + 1 & 0xffffff80)) + 1;
     _DAT_1182d8ec = (_DAT_1182d8ec + fVar31) - *(float *)(_DAT_1182d8e8 * 4 + 0x118192c8);
     fVar31 = sub_11815BE0(fVar31,_DAT_1182d8ec);
     if ((_LAB_11816010 & 0xffffff) >> 0x10 != 0x10 && fVar14 < fVar31 * 1.4142137) {
      fVar14 = fVar31 * 1.4142137;
     }
     if (0.0075 < fVar14) {
      fRam1182d8f0 = sub_11815DE0(0.0075,fVar14);
      fVar8 = fRam1182d8f0 * fVar8;
     }
     _DAT_1182d974 = fVar8;
    }
    else {
     _DAT_1182d974 = fVar8;
    }
    puVar17 = puStack_40;
    DAT_1182d8a4 = 1.0;
    fVar14 = 0.0;
    uVar5 = *puStack_40;
    if ((int)(uVar5 << 0xc) < 0) {
     uVar12 = (uint)(DAT_1182d8bc == 0x58);
     if (uVar12 == 0) {
      DAT_1182d8bc = DAT_1182d8bc + 1;
     }
     else {
      DAT_1182d8b8 = sub_11815960(DAT_1182d8b8 + 1,0x17);
      DAT_1182d8bc = 0;
     }
     fVar14 = _DAT_1182d908;
     if ((1 << (DAT_1182d8b8 & 0x3f) & DAT_1182d8b4) == 0) {
      fVar31 = -0.00079215;
     }
     else {
      fVar31 = 0.00079215;
     }
     fVar8 = _DAT_1182d908 - fVar31;
     if ((double)fVar8 < (double)((longlong)(int)uVar12 - (longlong)(int)uVar12 & 0xffffffffff)
      ) {
      fVar8 = -fVar8;
     }
     bVar2 = fVar8 <= 3.629e-05;
     fVar8 = fVar31;
     if (!bVar2) {
      fVar8 = _DAT_1182d908;
     }
     _DAT_1182d908 = fVar8;
     if (!bVar2 && fVar14 >= fVar31) {
      _DAT_1182d908 = _DAT_1182d908 - 3.629e-05;
     }
     if (!bVar2 && (bVar2 || fVar14 < fVar31)) {
      _DAT_1182d908 = _DAT_1182d908 + 3.629e-05;
     }
     fVar14 = _DAT_1182d908 + 0.0;
    }
    if ((uVar5 & 1) != 0) {
     fVar31 = sub_11815274(_DAT_1182d90c * 3.1415927);
     _DAT_1182d8cc = _DAT_1182d8cc + 1;
     _DAT_1182d90c = _DAT_1182d90c + 0.0224;
     if (1.0 < _DAT_1182d90c) {
      _DAT_1182d90c = _DAT_1182d90c - 2.0;
     }
     uVar5 = *puVar17;
     fVar14 = fVar14 + fVar31 * 0.00079215;
    }
    if ((int)(uVar5 << 0xb) < 0) {
     fVar31 = sub_11815274(_DAT_1182d910 * 3.1415927);
     _DAT_1182d910 = DAT_1182d8d4 + _DAT_1182d910;
     if (1.0 < _DAT_1182d910) {
      _DAT_1182d910 = _DAT_1182d910 - 2.0;
     }
     if ((_LAB_11816010 & 0xffffff) >> 0x10 == 0xb) {
      fVar31 = fVar31 * 0.0011074;
     }
     else {
      fVar31 = fVar31 * 0.000791;
     }
     fVar14 = fVar31 + fVar14;
    }
    _DAT_1182d974 = fVar14 + _DAT_1182d974;
    fRam118196c0 = sub_1180082C(&DAT_118195f0,_DAT_1182d974 * 2.4);
    puVar21 = (undefined4 *)0x118196c4;
    bVar2 = true;
    iVar7 = 3;
    do {
     uVar15 = 0x118195f0;
     fVar31 = 0.0;
     if (bVar1) {
      fVar31 = 0.0;
      fVar14 = sub_1180082C(&DAT_118195f0,0.0);
      uVar15 = (ulonglong)(uint)fVar14;
     }
     puVar22 = puVar21;
     if (bVar2) {
      fVar14 = sub_1180082C((short *)uVar15,fVar31);
      uVar15 = (ulonglong)(uint)fVar14;
     }
     bVar2 = false;
     puVar21 = puVar22 + 1;
     *puVar22 = (int)uVar15;
     iVar7 = iVar7 + -1;
     bVar1 = iVar7 != 0;
    } while (iVar7 != 0);
   }
  }
  puVar17 = (uint *)0x0;
  uVar5 = *puVar18;
  if (bVar1) {
   sub_1180082C((short *)uVar15,fVar31);
  }
  if ((int)(uVar5 << 8) < 0) {
   uStack_60 = uRam11822da0;
   uStack_68 = uRam11822d98;
   (*(code *)PTR_sub_11804FCC_1182d6b0)
        (piStack_48,CONCAT44(PTR_sub_11804FCC_1182d6b0,0x96c0) | 0x11810000,&uStack_68,
        (int)DAT_1182d955);
   uVar15 = CONCAT44(0x9640,in_A16) | 0x1181000000000000;
   iVar7 = 4;
   pfVar23 = (float *)&uStack_68;
   do {
    fVar14 = sub_1180082C((short *)(uVar15 >> 0x20),*pfVar23);
    pfVar25 = pfVar25 + 2;
    *pfVar25 = fVar14;
    fVar14 = sub_1180082C((short *)(uVar15 >> 0x20),0.0);
    pfVar25[1] = fVar14;
    iVar7 = iVar7 + -1;
    pfVar23 = pfVar23 + 1;
   } while (iVar7 != 0);
   if (pfStack_44 != (float *)0x0) {
    uVar5 = *(uint *)(iVar27 + -0x28) & 0xff;
    if (DAT_1182d8f4 != uVar5) {
     fVar14 = (float)uVar5 * 0.00390625;
     DAT_1182d8ac = fVar14 * fVar14 * 1.5;
     DAT_1182d8f4 = (byte)*(uint *)(iVar27 + -0x28);
    }
    uVar5 = (*(uint *)(iVar27 + -0x38) & 0xffffff) >> 0x10;
    if (uVar5 == 10) {
     fVar14 = 0.00020833334;
     _DAT_1182d8fc = 0x395a740e;
    }
    else {
     fVar14 = 0.00045572917;
     _DAT_1182d8fc = 0x39eeeeef;
    }
    puVar18 = (uint *)0x3f800000;
    iVar27 = 4;
    pfVar25 = pfStack_44;
    uVar12 = _DAT_1182d900;
    do {
     bVar4 = DAT_11816078._1_1_;
     pfVar13 = (float *)((int)pfVar13 + 8);
     uVar16 = *(undefined8 *)pfVar13;
     if (uVar5 == 3 || uVar5 == 2) {
      _DAT_1182d8f8 = puVar18;
     }
     else {
      if (uVar5 != uVar12) {
       _DAT_1182d8f8 = puVar17;
      }
      iVar7 = _LAB_11816000 << 0x1b;
      puVar19 = (uint *)uVar15;
      if (-1 < iVar7) {
       puVar19 = (uint *)((float)_DAT_1182d8f8 - 0.0052083335);
       uVar15 = ZEXT48(puVar19);
       pfStack_44 = (float *)(uint)(0.0 < (float)puVar19);
      }
      if (iVar7 < 0) {
       pfStack_44 = (float *)0x0;
      }
      if (pfStack_44 != (float *)0x0) {
       DAT_11816078._1_1_ = DAT_11816078._1_1_ | 0x80;
       _DAT_1182d8f8 = puVar19;
      }
      if (iVar7 < 0) {
       pfStack_44 = (float *)0x1;
      }
      if (pfStack_44 == (float *)0x0) {
       DAT_11816078._1_1_ = bVar4 & 0x7f;
       _DAT_1182d8f8 = puVar17;
      }
      uVar12 = uVar5;
      _DAT_1182d900 = uVar5;
      if (iVar7 < 0) {
       if (1.0 - fVar14 <= (float)_DAT_1182d8f8) {
        _DAT_1182d8f8 = puVar18;
       }
       else {
        _DAT_1182d8f8 = (uint *)(fVar14 + (float)_DAT_1182d8f8);
       }
       DAT_11816078._1_1_ = bVar4 | 0x80;
      }
     }
     fVar31 = (float)_DAT_1182d8f8 * (float)uVar16;
     if (0.99999 < fVar31) {
      fVar31 = 0.99999;
     }
     bVar1 = fVar31 < -0.99999;
     if (bVar1) {
      fVar31 = -0.99999;
     }
     *pfVar25 = fVar31;
     bVar4 = DAT_11816078._1_1_;
     if (uVar5 == 3 || uVar5 == 2) {
      _DAT_1182d8f8 = puVar18;
     }
     else {
      if (uVar5 != uVar12) {
       _DAT_1182d8f8 = puVar17;
      }
      iVar7 = _LAB_11816000 << 0x1b;
      if (-1 < iVar7) {
       in_A23 = (uint *)((float)_DAT_1182d8f8 - 0.0052083335);
       bVar1 = 0.0 < (float)in_A23;
      }
      if (iVar7 < 0) {
       bVar1 = false;
      }
      if (bVar1) {
       DAT_11816078._1_1_ = DAT_11816078._1_1_ | 0x80;
       _DAT_1182d8f8 = in_A23;
      }
      if (iVar7 < 0) {
       bVar1 = true;
      }
      if (!bVar1) {
       DAT_11816078._1_1_ = bVar4 & 0x7f;
       _DAT_1182d8f8 = puVar17;
      }
      uVar12 = uVar5;
      _DAT_1182d900 = uVar5;
      if (iVar7 < 0) {
       if (1.0 - fVar14 <= (float)_DAT_1182d8f8) {
        _DAT_1182d8f8 = puVar18;
       }
       else {
        _DAT_1182d8f8 = (uint *)(fVar14 + (float)_DAT_1182d8f8);
       }
       DAT_11816078._1_1_ = bVar4 | 0x80;
      }
     }
     fVar31 = (float)_DAT_1182d8f8 * (float)((ulonglong)uVar16 >> 0x20);
     if (0.99999 < fVar31) {
      fVar31 = 0.99999;
     }
     pfStack_44 = (float *)(uint)(fVar31 < -0.99999);
     if (pfStack_44 != (float *)0x0) {
      fVar31 = -0.99999;
     }
     pfVar25[1] = fVar31;
     iVar27 = iVar27 + -1;
     pfVar25 = pfVar25 + 2;
    } while (iVar27 != 0);
   }
   DAT_1182d955 = '\0';
  }
  else {
   DAT_1182d955 = '\x01';
   c6000_sploopd(1,0);
   pfStack_44[0] = 0.0;
   pfStack_44[1] = 0.0;
   c6000_spkernel(0x20);
   piStack_48[0xa0] = 0;
   c6000_sploopd(1,0);
   piStack_48[0xa1] = 0;
   c6000_spkernel(0x20);
   uVar5 = *(uint *)(iVar27 + -0x28) & 0xff;
   if (DAT_1182d8f4 != uVar5) {
    fVar14 = (float)uVar5 * 0.00390625;
    DAT_1182d8ac = fVar14 * fVar14 * 1.5;
    DAT_1182d8f4 = (byte)*(uint *)(iVar27 + -0x28);
   }
   uVar5 = (*(uint *)(iVar27 + -0x38) & 0xffffff) >> 0x10;
   if (uVar5 == 10) {
    fVar14 = 0.00020833334;
    _DAT_1182d8fc = 0x395a740e;
   }
   else {
    fVar14 = 0.00045572917;
    _DAT_1182d8fc = 0x39eeeeef;
   }
   puVar18 = (uint *)0x3f800000;
   pfVar25 = (float *)0x11819720;
   puVar11 = (ulonglong *)0x118196f8;
   iVar27 = 4;
   bVar1 = false;
   uVar12 = _DAT_1182d900;
   do {
    bVar4 = DAT_11816078._1_1_;
    puVar11 = puVar11 + 1;
    uVar15 = *puVar11;
    if (uVar5 == 3 || uVar5 == 2) {
     _DAT_1182d8f8 = puVar18;
    }
    else {
     if (uVar5 != uVar12) {
      _DAT_1182d8f8 = puVar17;
     }
     iVar7 = _LAB_11816000 << 0x1b;
     if (-1 < iVar7) {
      in_A22 = (uint *)((float)_DAT_1182d8f8 - 0.0052083335);
      bVar1 = 0.0 < (float)in_A22;
     }
     if (iVar7 < 0) {
      bVar1 = false;
     }
     if (bVar1) {
      DAT_11816078._1_1_ = DAT_11816078._1_1_ | 0x80;
      _DAT_1182d8f8 = in_A22;
     }
     if (iVar7 < 0) {
      bVar1 = true;
     }
     if (!bVar1) {
      DAT_11816078._1_1_ = bVar4 & 0x7f;
      _DAT_1182d8f8 = puVar17;
     }
     uVar12 = uVar5;
     _DAT_1182d900 = uVar5;
     if (iVar7 < 0) {
      if (1.0 - fVar14 <= (float)_DAT_1182d8f8) {
       _DAT_1182d8f8 = puVar18;
      }
      else {
       _DAT_1182d8f8 = (uint *)(fVar14 + (float)_DAT_1182d8f8);
      }
      DAT_11816078._1_1_ = bVar4 | 0x80;
     }
    }
    fVar31 = (float)_DAT_1182d8f8 * (float)uVar15;
    if (0.99999 < fVar31) {
     fVar31 = 0.99999;
    }
    bVar1 = fVar31 < -0.99999;
    if (bVar1) {
     fVar31 = -0.99999;
    }
    *pfVar25 = fVar31;
    bVar4 = DAT_11816078._1_1_;
    if (uVar5 == 3 || uVar5 == 2) {
     _DAT_1182d8f8 = puVar18;
    }
    else {
     if (uVar5 != uVar12) {
      _DAT_1182d8f8 = puVar17;
     }
     uVar15 = uVar15 & 0xffffffff00000000;
     iVar7 = _LAB_11816000 << 0x1b;
     if (-1 < iVar7) {
      in_A23 = (uint *)((float)_DAT_1182d8f8 - 0.0052083335);
      bVar1 = 0.0 < (float)in_A23;
     }
     if (iVar7 < 0) {
      bVar1 = false;
     }
     if (bVar1) {
      DAT_11816078._1_1_ = DAT_11816078._1_1_ | 0x80;
      _DAT_1182d8f8 = in_A23;
     }
     if (iVar7 < 0) {
      bVar1 = true;
     }
     if (!bVar1) {
      DAT_11816078._1_1_ = bVar4 & 0x7f;
      _DAT_1182d8f8 = puVar17;
     }
     uVar12 = uVar5;
     _DAT_1182d900 = uVar5;
     if (iVar7 < 0) {
      if (1.0 - fVar14 <= (float)_DAT_1182d8f8) {
       _DAT_1182d8f8 = puVar18;
      }
      else {
       _DAT_1182d8f8 = (uint *)(fVar14 + (float)_DAT_1182d8f8);
      }
      DAT_11816078._1_1_ = bVar4 | 0x80;
     }
    }
    fVar31 = (float)_DAT_1182d8f8 * (float)(uVar15 >> 0x20);
    if (0.99999 < fVar31) {
     fVar31 = 0.99999;
    }
    bVar1 = fVar31 < -0.99999;
    if (bVar1) {
     fVar31 = -0.99999;
    }
    pfVar25[1] = fVar31;
    iVar27 = iVar27 + -1;
    pfVar25 = pfVar25 + 2;
   } while (iVar27 != 0);
  }
 }
 return;
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* 0x11809BB4-0x11809BE0: clear the state of the TX input filter 0x11819550 after its reload.
 SPLOOP ii = 1, ILC = n, 8 zero bytes per pass. Wrong above: only the first 8 bytes are cleared. */
static void clear_iir_state(iir_t *f)        /* int16 n at +0, float *state at +0x24 */
{
  for (i = 0; i < f->n; i++) {             /* n <= 0: nothing */
    f->state[2 * i]     = 0.0f;
    f->state[2 * i + 1] = 0.0f;
  }
}
clear_iir_state((iir_t *)0x11819550);
/* 0x11809D58-0x11809E74: input of mode 0x0D. C above is right here: both listed old-value reads are only
 apparent. The load at 0x11809D64 runs when bit 1 of 0x11816000 is set (mute) and the ADD at 0x11809D78 when it is clear;
 INTSP at 0x11809E14 is a delay slot of the loop branch and never falls into 0x11809E1C.
 Simple form (filter 0x11819690, decimation by 2, input is zero when bit 1 of 0x11816000 is set): */
float *tmp = (float *)0x118196C0;
for (i = 0; i < 4; i++) {
  float a = mute ? 0.0f : (float)frame[2 * i]     * 4.656613e-10f;    /* 2^-31 */
  float b = mute ? 0.0f : (float)frame[2 * i + 1] * 4.656613e-10f;
  tmp[i] = filter_process(f, a);
  if (!mute)
    tmp[i] *= 6.4f * flt_1182D964;
  filter_process(f, b);                    /* output not used */
  ((float *)frame)[0xA1 + i] = tmp[i] * flt_1182D8A8;
}
/* 0x11809E78-0x11809EC8: clear the level ring once. SPLOOPW ii = 2, B0 = loop condition, 8 passes of
 16 bytes. Dropped block 0x11809EB6 is the middle of this loop (it ends the loop and stores 8 bytes).
 Wrong above: only 16 bytes are cleared. */
float *ring = (float *)0x118194D0;           /* 32 floats */
if (byte_1182D924) {
  for (i = 0; i < 32; i++)
    ring[i] = 0.0f;
  byte_1182D924 = 0;
}
/* 0x11809ECC-0x11809F90: magnitudes of the 4 samples into the ring. SPLOOPD ii = 4, ILC = 1, so 2 passes
 with two samples each. Registers: A17 = tmp, B5/A4/B16 = index, A3/B4 = ring.
 Wrong above: only the first two samples are stored. */
int k = dword_1182D920;
for (i = 0; i < 4; i++) {
  float v = tmp[i] * 0.06965944f * 0.91068536f;
  ring[k] = v > 0.0f ? v : -v;
  k = (k + 1) & 31;
}
dword_1182D920 = k;
/* 0x11809F94-0x11809FE4: peak of the ring. SPLOOPW ii = 4, 32 passes; A4 = maximum, B5 = counter.
 Wrong above: only ring[0] is examined. */
float peak = 0.0f;
for (i = 0; i < 32; i++)
  if (ring[i] > peak)
    peak = ring[i];
flt_1182D914 = peak;
flt_1182D91C = 0.00976f;
/* 0x11809FE8-0x1180A074: C above is right here (status bit 3 of 0x11816078). Simple form: */
if (!(status & 8)) {
  flt_1182D918 = 0.0122f;                  /* 0x3C47E282 */
  if (peak > 0.0122f)
    status |= 8;
} else if (peak >= flt_1182D918) {
  status |= 8;
} else {
  flt_1182D918 *= 0.999f;                  /* threshold falls while the level is low */
  if (peak > flt_1182D918)
    status |= 8;
  else if (peak < 0.00976f)
    status &= ~8;
}
/* 0x1180A34C-0x1180A5B4: transmit start (byte_1182D955 set): clear the state of twelve filters. Twelve
 copies of the SPLOOP at 0x11809BD6 (ii = 1, ILC = n), at 0x1180A37A, 0x1180A3AE, 0x1180A3E2, 0x1180A412,
 0x1180A446, 0x1180A476, 0x1180A4AA, 0x1180A4DA, 0x1180A50E, 0x1180A542, 0x1180A572, 0x1180A5A6.
 Wrong above: each one clears only the first 8 bytes. */
static iir_t *const list[12] = {
  0x11819578, 0x11819618, 0x118195A0, 0x118195C8, 0x118195F0, 0x11819640,
  0x11819690, 0x11819D08, 0x11819768, 0x11819790, 0x118197B8, 0x118197E0 };
for (j = 0; j < 12; j++)                     /* 0x11819550 and 0x11819668 are not in the list */
  clear_iir_state(list[j]);
flt_1182D958 = 0.0f;                         /* fade-in starts at 0 */
/* 0x1180A6EC-0x1180A764: C above is right here. The load at 0x1180A700 is the last delay slot of the
 branch to 0x1180A76C (its value, the fade-in factor, is used at 0x1180A7A0); 0x1180A704 is another path. */
/* 0x1180A880-0x1180A958: ALC. C above is right here. The listed reads are not old values: the branch at
 0x1180A8AA leaves before 0x1180A8C4, and the two SUBSP at 0x1180A930 and 0x1180A934 have opposite
 conditions. Simple form, a = |x|: */
env -= (env - a) * (env < a ? 0.2f : 0.0003f);
float over = env * gain - 0.03394f;
gain -= gain * over * (over > 0.0f ? 0.3f : 0.015f);
if (gain < 0.03394f) gain = 0.03394f;
if (gain > 1.0f)     gain = 1.0f;
/* 0x1180AA10-0x1180AA70: clear both limiter rings once. Two SPLOOPD, ii = 1, ILC = 28, so 32 passes of
 16 bytes each. Wrong above: only 16 bytes per ring are cleared. */
float *mag = (float *)0x118190C8;            /* 128 floats, |x| */
float *sq  = (float *)0x118192C8;            /* 128 floats, x*x/128 */
if (byte_1182D8E4) {
  for (i = 0; i < 128; i++) mag[i] = 0.0f;
  for (i = 0; i < 128; i++) sq[i]  = 0.0f;
  byte_1182D8E4 = 0;
}
/* 0x1180AA74-0x1180AAD4: peak of the last 128 samples. SPLOOPD ii = 2, ILC = 126, so 128 passes;
 A4 = maximum. Wrong above: only mag[0] is examined. */
mag[dword_1182D8E0] = fabsf(x);
dword_1182D8E0 = (dword_1182D8E0 + 1) & 127;
float pk = 0.0f;
for (i = 0; i < 128; i++)
  if (mag[i] > pk)
    pk = mag[i];
/* 0x1180AAD8-0x1180ABAC: C above is right here: running sum of sq[], pk = max(pk, 1.4142137 * rms) except
 in mode 0x10, then x *= 0.0075 / pk when pk > 0.0075. */
/* 0x1180ADA8-0x1180ADC8: C above is right here: the two MPYSP have opposite conditions (CTCSS level
 0.0011074 in mode 0x0B, else 0.000791). */
/* 0x1180AE54-0x1180AEA4: transmitter off (bit 23 of 0x11816000 clear). Two SPLOOPD, ii = 1, ILC = 0, so
 4 passes each (8 bytes and 4 bytes per pass). Wrong above: only the first pass of each is shown. */
byte_1182D955 = 1;
for (i = 0; i < 8; i++)
  out[i] = 0.0f;                           /* third argument, transmit IF */
frame[0xA0] = 0;
for (i = 0; i < 4; i++)
  frame[0xA1 + i] = 0;                     /* frame + 0x284 */

/* @@ 0x1180B428 sub_1180B428 | 76B | ghidra | callers(1): sub_1180F498 */
void sub_1180B428(int param_1)
{
 int iVar1;
 iVar1 = *(int *)(param_1 + 0x10);
 if (DAT_1182d884 != iVar1) {
  *(undefined1 *)(param_1 + 6) = 1;
  sub_11813D00(iVar1,(undefined1 *)(param_1 + 0x20),8);
  DAT_1182d884 = iVar1;
  *(int *)(param_1 + 0x14) = iVar1;
 }
 return;
}

/* @@ 0x1180B474 sub_1180B474 | 60B | ghidra | callers(0):  */
void sub_1180B474(void)
{
 if (0 < DAT_11816f10) {
  c6000_sploop(1,0);
  *DAT_11816f34 = 0;
  c6000_spkernel(0x20);
 }
 return;
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* 0x1180B4A2-0x1180B4AC: SPLOOP ii = 1, ILC = n, one doubleword store per pass, n passes.
 Same code as sub_11800964, for the object at 0x11816F10: +0 int16 n (biquads),
 +0x24 float *state (0x11816F34). Wrong above: only the first store is shown. */
int16_t n     = *(int16_t *)0x11816F10;
float  *state = *(float **)0x11816F34;
if (n > 0)
  for (i = 0; i < 2 * n; i++)
    state[i] = 0.0f;            /* 8 bytes per biquad */

/* @@ 0x1180B4B0 sub_1180B4B0 | 132B | ghidra | callers(1): sub_1180DAC0 */
void sub_1180B4B0(uint *param_1,uint *param_2)
{
 if (((param_1 != (uint *)0x0) || (param_1 = sub_118158C0(0x28,param_2), param_1 != (uint *)0x0))
  && ((param_1 != (uint *)0x0 || (param_1 = sub_118158C0(0x28,param_2), param_1 != (uint *)0x0)))
  ) {
  *(undefined2 *)param_1 = 0;
  *(undefined2 *)(param_1 + 3) = 0;
  param_1[1] = 0x3f800000;
  param_1[6] = 50000;
  param_1[7] = 0;
  param_1[4] = 0xfffe7960;
  param_1[5] = 0xffffffff;
  *(undefined1 *)((int)param_1 + 2) = 0;
 }
 return;
}

/* @@ 0x1180B534 sub_1180B534 | 304B | ghidra | callers(1): sub_1180B664 */
void sub_1180B534(short *param_1,uint *param_2)
{
 uint uVar1;
 float *pfVar2;
 uint uVar3;
 float *pfVar4;
 uint *puStack_24;
 float fStack_20;
 undefined2 uStack_1c;
 if (DAT_1182d889 != '\0') {
  DAT_11818a6c = sub_11815F80(0x20,param_2);
  DAT_1182d889 = '\0';
 }
 puStack_24 = DAT_11818a6c;
 uVar1 = *param_2;
 if (10 < uVar1) {
  uVar1 = 5;
 }
 uVar3 = param_2[1];
 if (10 < uVar3) {
  uVar3 = 5;
 }
 pfVar2 = (float *)(uVar1 * 4 + 0x118228a8);
 pfVar4 = (float *)(uVar3 * 4 + 0x11822908);
 DAT_11818a70 = *pfVar2 * *pfVar4;
 DAT_11818a74 = 2;
 *(undefined8 *)DAT_11818a6c = *(undefined8 *)(&DAT_118216d0 + uVar1 * 0x10);
 *(undefined8 *)(puStack_24 + 4) = *(undefined8 *)(&DAT_11821830 + uVar3 * 0x10);
 *(undefined8 *)(puStack_24 + 2) = *(undefined8 *)(uVar1 * 0x10 + 0x118216d8);
 *(undefined8 *)(puStack_24 + 6) = *(undefined8 *)(uVar3 * 0x10 + 0x11821838);
 fStack_20 = *pfVar4 * *pfVar2;
 uStack_1c = 2;
 sub_118004D8(param_1,(int *)&puStack_24);
 return;
}

/* @@ 0x1180B664 sub_1180B664 | 180B | ghidra | callers(1): sub_1180DAC0 */
void sub_1180B664(short *param_1,float param_2)
{
 bool bVar1;
 float *pfVar2;
 uint uVar3;
 float fVar4;
 undefined4 *puVar5;
 uVar3 = (_LAB_11816024 & 0xff) >> 4;
 puVar5 = &DAT_11818a98;
 if (DAT_11818a94 == uVar3) {
  puVar5 = DAT_11818a98;
 }
 if (DAT_11818a94 != uVar3 || (undefined4 *)(_LAB_11816024 & 0xf) != puVar5) {
  DAT_11818a94 = uVar3;
  DAT_11818a98 = (undefined4 *)(_LAB_11816024 & 0xf);
  sub_1180B534(param_1,&DAT_11818a94);
 }
 pfVar2 = (float *)(*(int *)(param_1 + 0x12) + 8);
 fVar4 = *pfVar2;
 bVar1 = 100.0 < fVar4;
 if (bVar1) {
  fVar4 = 0.0;
  *pfVar2 = 0.0;
  pfVar2 = *(float **)(param_1 + 0x12);
 }
 if (bVar1) {
  pfVar2[3] = fVar4;
 }
 sub_1180082C(param_1,param_2);
 return;
}

/* @@ 0x1180B718 sub_1180B718 | 236B | ghidra | callers(1): sub_1180B804 */
void sub_1180B718(undefined4 param_1)
{
 float fVar1;
 int iVar2;
 float fVar3;
 undefined8 uVar4;
 undefined8 auStack_38 [7];
 sub_11815EC0((undefined4 *)auStack_38,(undefined4 *)&DAT_118225a0);
 if (DAT_1182d598 == -1) {
  c6000_sploopd(1,0);
  _DAT_118160c8 = 0;
  c6000_spkernel(0x20);
  DAT_1182d598 = 0;
 }
 fVar1 = (float)(&DAT_118160c8)[DAT_1182d598];
 (&DAT_118160c8)[DAT_1182d598] = param_1;
 DAT_1182d598 = DAT_1182d598 + 1;
 if (0x1d < DAT_1182d598) {
  DAT_1182d598 = 0;
 }
 fVar1 = (fVar1 - 0.32) * -10.3093;
 if (fVar1 < 0.0) {
  fVar1 = 0.0;
 }
 iVar2 = (int)fVar1;
 if (0xb < iVar2) {
  iVar2 = 0xb;
 }
 uVar4 = *(undefined8 *)((int)auStack_38 + iVar2 * 4);
 fVar3 = (float)uVar4;
 DAT_1182d514 = sub_11815100(10.0,(fVar1 - (float)iVar2) *
                 ((float)((ulonglong)uVar4 >> 0x20) - fVar3) + fVar3);
 return;
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* 0x1180B718-0x1180B802: void analog_agc_gain_compensation(float dac)
 0x1180B752-0x1180B760: SPLOOPD ii = 1, ILC = 11, so 11 + 4 = 15 passes of 8 bytes. A3 = write pointer.
 Wrong above: only the first store is shown. */
float *delay = (float *)0x118160C8;
if (*(int32_t *)0x1182D598 == -1) {         /* first call */
  for (i = 0; i < 30; i++)
    delay[i] = 0.0f;
  *(int32_t *)0x1182D598 = 0;
}
/* 0x1180B764-0x1180B7FA: C above is right here (no late reads). In short: */
int n = *(int32_t *)0x1182D598;
float old = delay[n];                       /* value of 30 calls ago */
delay[n] = dac;
*(int32_t *)0x1182D598 = (n + 1 < 30) ? n + 1 : 0;
float x = (old - 0.32f) * -10.3093f;        /* undoes dac = 0.32 - 1.94 * u: x = 20 * u */
if (x < 0.0f) x = 0.0f;
int k = (int)x;
if (k > 11) k = 11;
/* curve: copy of 0x118225A0 on the stack = { 0.45, 0.5106186, 0.6207837, 0.8277263, 1.12973, 1.450512,
 1.791499, 2.117058, 2.419846, 2.670319, 2.96939, 3.268761, 4.291585 } */
*(float *)0x1182D514 = powf(10.0f, curve[k] + (x - (float)k) * (curve[k + 1] - curve[k]));

/* @@ 0x1180B804 sub_1180B804 | 940B | ghidra | callers(1): sub_1180DAC0 */
void sub_1180B804(undefined8 *param_1,int *param_2)
{
 bool bVar1;
 int iVar2;
 float fVar3;
 float fVar4;
 float fVar5;
 undefined *puVar6;
 int iVar7;
 if (DAT_1182d558 != '\0') {
  DAT_1182d558 = '\0';
  DAT_1182d55c = 0.0;
 }
 if ((DAT_1182d540 == 0) ||
  ((*(char *)(DAT_1182da9c + 6) == '\0' && (-1 < (int)((uint)(byte)DAT_11816078 << 0x19))))) {
  c6000_sploopd(4,0);
  fVar5 = (float)*param_1;
  fVar4 = (float)((ulonglong)*param_1 >> 0x20);
  puVar6 = (undefined *)(fVar5 * fVar5);
  c6000_spmask(1);
  c6000_spmask(4);
  c6000_spmask(2);
  fVar3 = fVar4 * fVar4 * 0.5;
  c6000_spmask(1);
  c6000_spkernel(0x30);
  fVar4 = (float)puVar6 * 0.5 + 0.0;
  fVar5 = fVar4 + fVar3 + 0.0;
  bVar1 = fVar5 <= DAT_1182d55c;
  if (bVar1) {
   puVar6 = &DAT_118160c0;
  }
  if (bVar1) {
   puVar6 = *(undefined **)(puVar6 + DAT_1182d540 * 4);
   fVar3 = (float)(DAT_1182d540 << 2);
   fVar5 = (fVar5 - DAT_1182d55c) * (float)puVar6;
   fVar4 = fVar5 + DAT_1182d55c;
  }
  else {
   puVar6 = &DAT_118160b0;
  }
  if (!bVar1) {
   fVar3 = (float)(DAT_1182d540 << 2);
   fVar4 = (fVar5 - DAT_1182d55c) * *(float *)(puVar6 + DAT_1182d540 * 4) + DAT_1182d55c;
  }
  DAT_1182d55c = *(float *)(&DAT_118160b8 + (int)fVar3) * fVar4;
  if (DAT_1182d50a < 1) {
   __bss_dp_base = 0;
   DAT_1182d50a = 0;
   iVar7 = 0;
  }
  else {
   iVar2 = (DAT_1182d50a + -1) * 0x10000;
   iVar7 = iVar2 >> 0x10;
   if (iVar7 < 1) {
    iVar7 = 0;
    __bss_dp_base = 0;
    DAT_1182d50a = 0;
   }
   else {
    DAT_1182d50a = (short)((uint)iVar2 >> 0x10);
   }
  }
  if ((~(_LAB_11816000 >> 8) & 1) == 0 && iVar7 < 1) {
   fVar4 = fVar4 - 0.008;
   if (DAT_1182d560 < fVar4) {
    if (DAT_1182d560 <= 0.1) {
     fVar4 = DAT_1182d560 - (DAT_1182d560 - fVar4) * 0.007;
    }
    else {
     fVar4 = DAT_1182d560 - (DAT_1182d560 - fVar4) * 0.004;
    }
   }
   else {
    if (-1 < (int)(_LAB_11816000 << 0x18)) {
     fVar4 = DAT_1182d560 - (DAT_1182d560 - fVar4) * 0.0003;
    }
    if ((int)(_LAB_11816000 << 0x18) < 0) {
     fVar4 = DAT_1182d560 - 0.0015;
    }
   }
   DAT_1182d560 = fVar4;
  }
  else {
   DAT_1182d55c = 0.0;
   uRam1182d528 = 0;
   fVar4 = 0.0;
  }
  fVar5 = fVar4;
  if (0.63 < fVar4) {
   fVar5 = 0.63;
  }
  if (0.63 >= fVar4 && fVar4 < 0.0) {
   fVar5 = 0.0;
  }
  _DAT_1182d568 = DAT_1182d520 * 0.008 + _DAT_1182d568 * 0.992;
  if (fVar5 < _DAT_1182d568) {
   fVar5 = _DAT_1182d568;
  }
  if (-1 < (int)(_LAB_11816000 << 0x1a)) {
   _DAT_1182d564 = fVar5;
  }
  if ((int)(_LAB_11816000 << 0x1a) < 0) {
   fVar5 = 0.2;
   _DAT_1182d564 = 0.2;
   DAT_1182d560 = 0.2;
  }
  _DAT_1182d570 = 0.32 - fVar5 * 1.94;
  fVar4 = _DAT_1182d570 - _DAT_1182d56c;
  c6000_sploopd(4,0);
  c6000_spkernel(0);
  *param_2 = (int)(_DAT_1182d56c * 2.1260088e+09);
  _DAT_1182d56c = fVar4 * 0.125 + _DAT_1182d56c;
  fRam1182d534 = sub_11814E20(fVar5 * -14.0);
  fRam1182d534 = DAT_1182d538 * fRam1182d534;
  fRam1182d530 = sub_11815DE0(1.0,fRam1182d534);
  sub_1180B718(_DAT_1182d570);
 }
 return;
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* 0x1180B864-0x1180B8B4: wideband power of 8 input samples. SPLOOPD ii = 4, ILC = 3, so 4 passes with two
 samples each; body 16 cycles, constants are set in the first pass only.
 Registers: A6 = in, A7/B6 = the two sums, A5 = 0.5.
 Wrong above: only the first two samples are added. */
float sum_odd = 0.0f, sum_even = 0.0f;
for (i = 0; i < 4; i++) {
  sum_even += in[2 * i]     * in[2 * i]     * 0.5f;
  sum_odd  += in[2 * i + 1] * in[2 * i + 1] * 0.5f;
}
float power = sum_odd + sum_even;            /* fVar5 above */
/* 0x1180B8B8-0x1180BB00: C above is right here. In short, m = dword_1182D540:
 level = prev + (power - prev) * (power > prev ? table_118160B0[m] : table_118160C0[m]);
 flt_1182D55C = table_118160B8[m] * level;      0 when the AGC is off or the wait counter runs
 Start values: B0 and C0 = {0.999999, 0.01}, B8 = {0.0, 0.9999999}. The integrator uses level - 0.008
 (the value before the B8 factor). */
/* 0x1180BB04-0x1180BB64: DAC ramp. SPLOOPD ii = 4, ILC = 7, so 8 passes.
 Registers: A5 = y, A6 = step, A7 = out, A8 = 0x4EFD70A4. A pass stores the value before the step.
 Wrong above: only one output sample and one step are shown. */
float y    = flt_1182D56C;
float step = (flt_1182D570 - y) * 0.125f;    /* flt_1182D570 = 0.32 - 1.94 * x */
for (i = 0; i < 8; i++) {
  out[i] = (int32_t)(y * 2.1260088e9f);    /* 0.99 * 2^31; truncation */
  y += step;
}
flt_1182D56C = y;                            /* now flt_1182D570, apart from rounding */
/* 0x1180BB68-0x1180BBA8: C above is right here (the first store to 0x1182D534 is only a Ghidra artefact):
 flt_1182D534 = flt_1182D538 * expf(-14.0 * x); flt_1182D530 = 1.0 / flt_1182D534; */

/* @@ 0x1180BBB0 sub_1180BBB0 | 678B | ghidra | callers(0):  */
/* WARNING: C6000 same-packet hazard at 1180bc80: an instruction reads a register before an earlier
 write to it takes effect, in its execute packet or while a late result is in flight, so this C
 may be wrong (issues #71, #152) */
undefined8
sub_1180BBB0(float *param_1,float *param_2,undefined4 param_3,undefined4 param_4,undefined8 param_5,
      uint param_6)
{
 bool bVar1;
 int iVar2;
 uint uVar3;
 uint uVar4;
 float *pfVar5;
 uint uVar6;
 float *pfVar7;
 undefined *puVar8;
 float fVar9;
 uint uVar10;
 float fVar11;
 float *pfVar12;
 if (DAT_1182d748 == '\0') {
  param_6 = _LAB_11816000;
 }
 uVar10 = (param_6 & 0x7fff) >> 0xe;
 if (DAT_1182d748 != '\0') {
  uVar4 = _LAB_11816018 & 0xff;
  uVar6 = (_LAB_11816018 & 0xffff) >> 8;
  uVar3 = (_LAB_11816018 & 0xfffff) >> 0x10;
  if (uVar4 != DAT_1182d73c) {
   param_5 = 0x40000000;
   DAT_1182d730 = (float *)((float)(0xff - uVar4) * 0.015686275 + 2.0);
  }
  if (uVar6 != DAT_1182d738) {
   param_5 = 0x11817c40;
  }
  if (uVar6 != DAT_1182d738) {
   fVar9 = *(float *)((int)param_5 + uVar6 * 4);
   param_5 = CONCAT44(fVar9,1.0 - fVar9);
   DAT_11817c38 = param_5;
  }
  puVar8 = (undefined *)param_5;
  if (DAT_1182d740 != uVar3) {
   puVar8 = &DAT_118229c8;
  }
  if (DAT_1182d740 != uVar3) {
   DAT_1182d734 = *(float *)(puVar8 + uVar3 * 4);
  }
  uVar10 = (_LAB_11816000 & 0x7fff) >> 0xe;
  DAT_1182d749 = (char)uVar10;
  DAT_1182d748 = '\0';
  DAT_1182d744 = (float *)0x0;
  DAT_1182d738 = uVar6;
  DAT_1182d73c = uVar4;
  DAT_1182d740 = uVar3;
 }
 pfVar5 = DAT_1182d730;
 if (uVar10 != (int)DAT_1182d749) {
  DAT_1182d749 = (char)uVar10;
  DAT_1182d744 = (float *)0x0;
 }
 bVar1 = 0x1f < (int)param_2 - (int)param_1 || 0x1f < (int)param_1 - (int)param_2;
 fVar9 = (float)((ulonglong)DAT_11817c38 >> 0x20);
 if ((0x1f < (int)&DAT_11817c38 - (int)param_2 || 7 < (int)(param_2 + -0x4605f0e)) && bVar1) {
  for (iVar2 = 7; (iVar2 != 0 && (-1 < iVar2)); iVar2 = iVar2 + -1) {
  }
  pfVar7 = param_1 + 1;
  fVar11 = *param_1;
  pfVar5 = (float *)ABS(fVar11);
  DAT_1182d744 = (float *)(fVar9 * (float)pfVar5 + (float)DAT_1182d744 * (float)DAT_11817c38);
  if ((float)DAT_1182d744 * (float)DAT_1182d730 < (float)pfVar5) {
   fVar11 = DAT_1182d734 * fVar11;
  }
  *param_2 = fVar11;
 }
 else {
  iVar2 = 7;
  pfVar7 = DAT_1182d744;
  pfVar12 = param_1;
  while( true ) {
   fVar11 = *pfVar12;
   pfVar7 = (float *)((float)pfVar7 * (float)DAT_11817c38 + ABS(fVar11) * fVar9);
   if ((iVar2 == 0) || (iVar2 < 0)) break;
   iVar2 = iVar2 + -1;
   pfVar12 = pfVar12 + 1;
  }
  if ((float)pfVar7 * (float)DAT_1182d730 < ABS(fVar11)) {
   fVar11 = DAT_1182d734 * fVar11;
  }
  *param_2 = fVar11;
  DAT_1182d744 = pfVar7;
 }
 if (uVar10 == 0) {
  if (uVar10 == 0 && bVar1) {
   c6000_sploopd(1,0);
   pfVar5 = param_1 + 1;
   c6000_spkernel(0x18);
   *param_2 = *param_1;
  }
  else {
   c6000_sploopd(6,0);
   *param_2 = *param_1;
   c6000_spkernel(0);
   pfVar5 = param_1;
  }
 }
 return CONCAT44(pfVar7,pfVar5);
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* 0x1180BBB0-0x1180BC64: C above is right here: threshold and averaging pair when level or time byte change.
 thr (0x1182D730) = (255 - level) * 0.0156863 + 2; a = ((float *)0x11817C40)[time]; pair 0x11817C38 = { 1 - a, a }. */
/* 0x1180BC68-0x1180BCB8: depth factor. The fetch packet 0x1180BC80 is protected, so the store 0x1180BC84 gets the new
 table value, not the old B5. Wrong above: the store to 0x1182D734 is missing. */
if (n != dword_1182D740) {                              /* n = bits 16-19 of 0x11816018 */
  depth = ((float *)0x118229C8)[n];                   /* 0.562, 0.278, 0.138, .. 0.00202, 0 */
  flt_1182D734 = depth;
}
/* then: old values saved, average = 0, "changed" flag 0x1182D748 = 0. If the on/off state (flag 14) changes: average = 0. */
/* 0x1180BD10-0x1180BD6C: blocks overlap: 8 passes (BDEC, A0 = 7), pass of 26 cycles, nothing overlaps.
 Registers: B7 = in, B6 = out, A5 = average, A4 = thr, A9:A8 = { a, 1 - a }.
 0x1180BD72-0x1180BE08: no overlap: the first pass only loads in[0] (A1 = 1 suppresses the store and the update of the average),
 passes 2-8 finish in[0..6], the code from 0x1180BDC8 finishes in[7]. Registers: A5 = in, B8 = out,
 B6 = average, B4 = thr, B9 = pair; IDA prints B1:B0 for B17:B16 at 0x1180BDCC (high register set).
 Blocks 0x1180BD80, 0x1180BD98 and 0x1180BDC0 are the instructions suppressed in the first pass.
 Same result in both versions. Wrong above: only one sample is processed. */
for (i = 0; i < 8; i++) {
  float x = in[i], mag = fabsf(x);
  average = average * (1.0f - a) + mag * a;
  out[i]  = (mag > average * thr) ? depth * x : x;
}
flt_1182D744 = average;
/* 0x1180BE20-0x1180BE68 (part 0x1180BE56 included): blanker off (flag 14 = 0): the input is copied over the result.
 SPLOOPD ii = 6, ILC = 7, 7 + 1 = 8 passes if the blocks overlap (0x1180BE48); SPLOOPD ii = 1,
 ILC = 4, 4 + 4 = 8 passes if not (0x1180BE58).
 Wrong above: only one sample is copied. If in == out, in[] already holds the blanked samples here and the
 copy changes nothing. The function has no return value. */
if (!((flags >> 14) & 1))
  for (i = 0; i < 8; i++)
    out[i] = in[i];
return;

/* @@ 0x1180BE56 sub_1180BE56 | 22B | ghidra | callers(1): sub_1180BBB0 */
undefined4 * sub_1180BE56(undefined4 *param_1)
{
 undefined4 *in_B5;
 c6000_sploopd(1,0);
 c6000_spkernel(0x18);
 *in_B5 = *param_1;
 return param_1 + 1;
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* 0x1180BE56-0x1180BE66: end part of noise_blanker (sub_1180BBB0), not a function.
 SPLOOPD ii = 1, ILC = count - 4, so `count` passes. The only jump goes to 0x1180BE58 with
 ILC already 8 - 4, so 8 words are copied; the subtraction at 0x1180BE56 is never reached.
 Registers: A4 = in, B5 = out. Used when the two blocks do not overlap (A2 = 1).
 Wrong above: only one word is shown. */
for (i = 0; i < 8; i++)
  out[i] = in[i];                     /* float */
/* 0x1180BE68: return of noise_blanker */

/* @@ 0x1180BE6C sub_1180BE6C | 468B | ghidra | callers(1): sub_1180DAC0 */
void sub_1180BE6C(float *param_1,undefined4 *param_2)
{
 int iVar1;
 int iVar2;
 float fVar3;
 short *psVar4;
 float *pfVar5;
 float *pfVar6;
 if (DAT_1182d72e != '\0') {
  sub_118004D8((short *)&DAT_11817b08,(int *)&PTR_DAT_11817b88);
  sub_11802894((short *)&DAT_11817b30,(int *)&PTR_DAT_11817c04);
  DAT_1182d72e = '\0';
 }
 if ((_LAB_11816010 & 0xffff) >> 8 == 0xd) {
  psVar4 = (short *)&DAT_11817b30;
  iVar2 = 8;
  iVar1 = 8;
  pfVar5 = (float *)&DAT_11817c18;
  pfVar6 = (float *)&DAT_11817c18;
  if ((int)(param_1 + -0x4605f06) < 0x20 && (int)&DAT_11817c18 - (int)param_1 < 0x20) {
   do {
    pfVar5 = param_1 + 1;
    fVar3 = sub_1180082C(psVar4,*param_1);
    *pfVar6 = fVar3;
    iVar2 = iVar2 + -1;
    pfVar6 = pfVar6 + 1;
    param_1 = pfVar5;
   } while (iVar2 != 0);
  }
  else {
   do {
    pfVar6 = param_1 + 1;
    fVar3 = sub_1180082C(psVar4,*param_1);
    *pfVar5 = fVar3;
    iVar1 = iVar1 + -1;
    pfVar5 = pfVar5 + 1;
    param_1 = pfVar6;
   } while (iVar1 != 0);
  }
 }
 else {
  psVar4 = (short *)&DAT_11817b08;
  iVar2 = 8;
  iVar1 = 8;
  pfVar5 = (float *)&DAT_11817c18;
  pfVar6 = (float *)&DAT_11817c18;
  if ((int)(param_1 + -0x4605f06) < 0x20 && (int)&DAT_11817c18 - (int)param_1 < 0x20) {
   do {
    pfVar5 = param_1 + 1;
    fVar3 = sub_1180082C(psVar4,*param_1);
    *pfVar6 = fVar3;
    iVar2 = iVar2 + -1;
    pfVar6 = pfVar6 + 1;
    param_1 = pfVar5;
   } while (iVar2 != 0);
  }
  else {
   do {
    pfVar6 = param_1 + 1;
    fVar3 = sub_1180082C(psVar4,*param_1);
    *pfVar5 = fVar3;
    iVar1 = iVar1 + -1;
    pfVar5 = pfVar5 + 1;
    param_1 = pfVar6;
   } while (iVar1 != 0);
  }
 }
 for (iVar1 = 3; (iVar1 != 0 && (-1 < iVar1)); iVar1 = iVar1 + -1) {
 }
 *param_2 = DAT_11817c18;
 return;
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* 0x1180BEE4-0x1180C010: C above is right here: two pairs of equal loops, chosen by a memory overlap test.
 Dropped blocks 0x1180BF38 and 0x1180BFD4 are only the delay slots of the loop branches (they leave to
 0x1180C014 after the last pass). Simple form of all four loops: */
filter = ((dword_11816010 >> 8 & 0xFF) == 0x0D) ? (void *)0x11817B30    /* 27-tap FIR */
                       : (void *)0x11817B08;   /* 4 biquads */
float *tmp = (float *)0x11817C18;
for (i = 0; i < 8; i++)
  tmp[i] = filter_process(filter, in[i]);          /* sub_1180082C */
/* 0x1180C014-0x1180C02C: decimation by 2. BDEC with A0 = 3 runs 4 passes, the store is in the delay
 slot of the branch. Interrupts are off. Registers: B5 = tmp, B4 = out.
 Wrong above: the loop is shown empty and only out[0] is stored. */
for (i = 0; i < 4; i++)
  out[i] = tmp[2 * i];
return;

