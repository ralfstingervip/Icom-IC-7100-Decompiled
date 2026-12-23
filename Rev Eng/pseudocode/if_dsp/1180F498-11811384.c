/* @@ 0x1180F498 sub_1180F498 | 4848B | ghidra | callers(1): sub_11811204 */
/* WARNING: Restarted to delay deadcode elimination for space: ram */
/* WARNING: C6000 same-packet hazard at 1180ffe4, 11810000, 118101c4: an instruction reads a
 register before an earlier write to it takes effect, in its execute packet or while a late result
 is in flight, so this C may be wrong (issues #71, #152) */
void sub_1180F498(int *param_1,undefined4 param_2,undefined8 param_3,longlong param_4,float param_5)
{
 undefined4 *puVar1;
 bool bVar2;
 bool bVar3;
 byte bVar4;
 short sVar5;
 ushort uVar6;
 short sVar7;
 float fVar8;
 uint uVar9;
 uint uVar10;
 int iVar11;
 byte bVar12;
 float fVar13;
 uint uVar14;
 int *piVar15;
 float fVar16;
 float fVar17;
 ulonglong uVar18;
 int *extraout_A5;
 int *extraout_A5_00;
 undefined4 uVar19;
 uint uVar21;
 undefined8 uVar20;
 uint *puVar22;
 float fVar23;
 float fVar24;
 float *pfVar25;
 int *piVar26;
 int *in_A16;
 float fVar27;
 float *pfVar28;
 float *pfVar29;
 float *pfVar30;
 short *psVar31;
 float *pfVar32;
 int *piVar33;
 int *piVar34;
 int iVar35;
 float fVar36;
 ulonglong uVar37;
 uint *puVar38;
 undefined *puVar39;
 undefined1 *puVar41;
 longlong lVar40;
 undefined1 *puVar42;
 undefined1 auStack_10c [4];
 float afStack_108 [8];
 float fStack_e8;
 undefined1 auStack_e4 [28];
 char cStack_c8;
 float fStack_c0;
 float fStack_bc;
 undefined8 uStack_a0;
 undefined8 uStack_98;
 undefined8 uStack_90;
 undefined8 uStack_88;
 undefined8 auStack_80 [3];
 float afStack_68 [2];
 undefined8 auStack_60 [4];
 int *piStack_40;
 int iStack_3c;
 piStack_40 = param_1;
 if (DAT_1182d624 == 0) {
  DAT_1182d624 = 1;
  sub_118003C0((uint *)&DAT_118162b8,(uint *)0x1);
 }
 if (DAT_1182d628 == 0) {
  DAT_1182d628 = 1;
  sub_118003C0((uint *)&DAT_118162e0,(uint *)0x1);
 }
 if (DAT_1182d62c == 0) {
  DAT_1182d62c = 1;
  sub_118003C0((uint *)&DAT_11816308,(uint *)0x1);
 }
 if (DAT_1182d630 == 0) {
  DAT_1182d630 = 1;
  sub_118003C0((uint *)&DAT_11816330,(uint *)0x1);
 }
 if (DAT_1182d634 == 0) {
  DAT_1182d634 = 1;
  sub_118003C0((uint *)&DAT_11816358,(uint *)0x1);
 }
 if (DAT_1182d638 == 0) {
  DAT_1182d638 = 1;
  sub_118003C0((uint *)&DAT_11816380,(uint *)0x1);
 }
 if (DAT_1182d63c == 0) {
  DAT_1182d63c = 1;
  sub_118003C0((uint *)&DAT_118163a8,(uint *)0x1);
 }
 if (DAT_1182d640 == 0) {
  DAT_1182d640 = 1;
  sub_118003C0((uint *)&DAT_118163d0,(uint *)0x1);
 }
 if (piStack_40 == (int *)0x0) {
  return;
 }
 if (DAT_1182d648 != '\0') {
  DAT_1182d648 = '\0';
  sub_118004D8((short *)&DAT_118162b8,(int *)&PTR_DAT_1181622c);
  sub_118004D8((short *)&DAT_118162e0,(int *)&PTR_DAT_11816244);
  sub_118004D8((short *)&DAT_11816308,(int *)&PTR_DAT_11816244);
  sub_118004D8((short *)&DAT_11816330,(int *)&PTR_DAT_11816244);
  sub_118004D8((short *)&DAT_118163d0,(int *)&PTR_DAT_11816244);
  sub_118004D8((short *)&DAT_11816358,(int *)&PTR_DAT_11816250);
  sub_118004D8((short *)&DAT_11816380,(int *)&PTR_DAT_11816250);
  sub_118004D8((short *)&DAT_118163a8,(int *)&PTR_DAT_11816250);
  c6000_sploopd(1,0);
  afStack_108[0] = 0.0;
  afStack_108[1] = 0.0;
  c6000_spkernel(0x20);
 }
 if (_DAT_1182d644 == 0) {
  _DAT_1182d644 = 1;
  fRam11816408 = 0.0;
 }
 fVar36 = (float)(uint)DAT_1182d649;
 fVar13 = (float)((DAT_11816040 & 0xffff) >> 8);
 if (fVar13 != fVar36) {
  DAT_1182d649 = (byte)((DAT_11816040 & 0xffff) >> 8);
  fVar36 = (float)(uint)fVar13 * 0.003921569;
  _DAT_1182d64c = fVar36;
  fRam11816408 = fVar36;
 }
 sub_1180B428(DAT_1182da9c);
 piVar33 = piStack_40;
 fVar13 = (float)sub_1180DAC0(piStack_40,fVar36,param_3,(int)param_4,param_5);
 *(undefined1 *)(DAT_1182da9c + 6) = 0;
 sub_1180E8B0((int)piVar33,fVar13,(int)param_3,(int)param_4,param_5);
 pfVar25 = (float *)(piVar33 + 0xa5);
 fVar36 = 0.0;
 fVar27 = 0.45;
 iVar11 = 8;
 pfVar29 = &fStack_e8;
 pfVar28 = (float *)(piVar33 + 0xc0);
 pfVar32 = (float *)(piVar33 + 0xa5);
 do {
  iVar35 = DAT_1182d6a4;
  uVar9 = _LAB_11816000 & 0x400;
  if (uVar9 == 0) {
   fVar24 = DAT_1182d6a0 * 0.82540417;
   fVar16 = DAT_1182d6a0 * 0.82540417;
   param_4 = (ulonglong)(uint)fVar16 << 0x20;
   bVar2 = fVar16 < 0.0001;
  }
  else {
   bVar2 = true;
   fVar16 = (float)((ulonglong)param_4 >> 0x20);
   fVar24 = DAT_1182d6a0;
  }
  if (!bVar2) {
   DAT_1182d6a0 = fVar16;
  }
  if (uVar9 != 0) {
   bVar2 = false;
  }
  if (bVar2) {
   DAT_1182d6a0 = 0.0;
   DAT_1182d6a4 = 0;
   fVar24 = 0.0;
  }
  if (uVar9 != 0 && iVar35 >= 0x3c) {
   DAT_1182d6a4 = 0x3c;
   DAT_1182d6a0 = fVar24 * 0.97938216 + 0.020617818;
   fVar24 = DAT_1182d6a0;
  }
  if (uVar9 != 0 && (uVar9 == 0 || iVar35 < 0x3c)) {
   DAT_1182d6a4 = iVar35 + 1;
   DAT_1182d6a0 = 0.0;
   fVar24 = 0.0;
  }
  fVar16 = sub_1180082C((short *)&DAT_11816330,fVar13);
  uVar19 = (undefined4)((ulonglong)param_4 >> 0x20);
  fVar16 = fVar27 * (*pfVar28 + fVar16) * fVar24;
  pfVar30 = pfVar29 + 1;
  *pfVar29 = fVar16;
  *pfVar32 = fVar16;
  *pfVar28 = 0.0;
  iVar11 = iVar11 + -1;
  pfVar29 = pfVar30;
  pfVar28 = pfVar28 + 1;
  pfVar32 = pfVar32 + 1;
 } while (iVar11 != 0);
 cStack_c8 = '\x01';
 if (_DAT_1182d660 < 2) {
  puVar39 = &DAT_11816400;
  fVar13 = sub_1180EE70((float *)(&DAT_11816400 + _DAT_1182d660 * 4));
  uVar9 = DAT_1182da9c;
  param_4 = CONCAT44(uVar19,fVar13 * 0.25);
  if (*(short *)(DAT_1182da9c + 4) == 0) {
   iVar11 = 0;
   *(undefined2 *)(DAT_1182da9c + 4) = 0;
   DAT_11818a58 = 0;
   DAT_11818a5c = 0;
  }
  else if ((int)*(uint *)(DAT_1182da9c + 0x28) < 0) {
   *(int *)(DAT_1182da9c + 0x28) = *(int *)(DAT_1182da9c + 0x28) + 1;
   iVar11 = 0;
  }
  else {
   uVar14 = (*(uint *)(DAT_1182da9c + 0x28) & 0xfffffff8) +
       *(int *)(DAT_1182da9c - (DAT_1182da9c & 3));
   bVar2 = uVar14 == *(uint *)(DAT_1182da9c + 0x14);
   uVar18 = (ulonglong)CONCAT14(bVar2,(uint)(uVar14 == *(uint *)(DAT_1182da9c + 8))) ^ 1;
   uVar21 = (uint)bVar2;
   uVar10 = (uint)uVar18 & uVar21;
   if (uVar10 != 0) {
    uVar18 = CONCAT44(uVar21,0x20);
   }
   uVar21 = DAT_1182da9c + 0x14;
   puVar1 = (undefined4 *)(DAT_1182da9c + 8);
   if (uVar10 != 0) {
    uVar20 = *(undefined8 *)(DAT_1182da9c + (int)uVar18);
    *(undefined8 *)(DAT_1182da9c + 0x18) = uVar20;
    uVar19 = *(undefined4 *)(uVar21 - (uVar21 & 3));
    uVar18 = CONCAT44((int)((ulonglong)uVar20 >> 0x20),uVar19);
    *puVar1 = uVar19;
   }
   uVar10 = *(uint *)(uVar9 + 8);
   uVar37 = CONCAT44(puVar39,uVar10);
   bVar2 = uVar10 != uVar14;
   if (bVar2) {
    *(uint *)(uVar9 + 0x10) = uVar14;
    uVar37 = (ulonglong)uVar10;
   }
   else {
    uVar14 = uVar9 + (*(uint *)((uVar9 + 0x28) - (uVar9 + 0x28 & 3)) & 7);
   }
   if (bVar2) {
    bVar2 = false;
   }
   else {
    uVar37 = (ulonglong)CONCAT14(*(undefined1 *)(uVar14 + 0x18),(int)uVar37);
    bVar2 = 0xe < *(ushort *)(uVar9 + 4);
   }
   if (bVar2) {
    iVar11 = (int)uVar37 + 8;
    uVar37 = CONCAT44((int)(uVar37 >> 0x20),iVar11);
    *(int *)(uVar9 + 0x10) = iVar11;
   }
   uVar6 = *(ushort *)(uVar9 + 4);
   uVar10 = (uint)uVar6;
   if ((uVar6 & 1) == 0) {
    uVar19 = (undefined4)(uVar37 >> 0x20);
    uVar37 = CONCAT44(uVar19,uVar19) & 0xffffffff0000000f;
   }
   if ((uVar6 & 1) == 0) {
    uVar37 = (ulonglong)((uint)uVar37 & 0xff) << 0x20;
   }
   puVar38 = (uint *)(uVar37 >> 0x20);
   if ((uVar6 & 1) != 0) {
    puVar38 = (uint *)(((uint)puVar38 & 0xfff) >> 4);
   }
   if ((uVar6 & 1) != 0) {
    uVar10 = *(uint *)((uVar9 + 0x28) - (uVar9 + 0x28 & 3));
   }
   if ((uVar6 & 1) != 0) {
    uVar10 = uVar10 + 1;
   }
   if ((uVar6 & 1) != 0) {
    *(uint *)(uVar9 + 0x28) = uVar10;
   }
   *(short *)(uVar9 + 4) = *(short *)(uVar9 + 4) + -1;
   uVar21 = (uint)puVar38 & 0xf;
   puVar22 = (uint *)(uVar18 >> 0x20);
   uVar18 = CONCAT44(puVar38,fVar13 * 0.25) & 0x7ffffffff;
   iVar11 = (int)(uVar18 >> 0x20) * 2 + 1;
   param_4 = CONCAT44(iVar11,(int)uVar18);
   DAT_11818a58 = (uint)(ushort)(&DAT_11821618)[DAT_11818a5c] * (int)(short)iVar11 + 1 >> 3;
   uVar10 = (uint)puVar38 & 8;
   uVar14 = (uint)puVar38 & 8;
   if (((uint)puVar38 & 8) == 0) {
    puVar22 = &DAT_11818a58;
   }
   if (((uint)puVar38 & 8) == 0) {
    puVar22 = *(uint **)((int)puVar22 - ((uint)puVar22 & 3));
   }
   if (((uint)puVar38 & 8) == 0) {
    DAT_11818a58 = DAT_11818a58 + (int)puVar22;
   }
   if (((uint)puVar38 & 8) != 0) {
    puVar38 = &DAT_11818a58;
   }
   if (uVar10 != 0) {
    puVar38 = *(uint **)((int)puVar38 - ((uint)puVar38 & 3));
   }
   if (uVar14 != 0) {
    DAT_11818a58 = (int)puVar38 - DAT_11818a58;
   }
   bVar2 = (int)DAT_11818a58 < -0x8000;
   if (bVar2) {
    DAT_11818a58 = 0xffff8000;
   }
   if (0x7fff < (int)DAT_11818a58) {
    DAT_11818a58 = 0x7fff;
   }
   puVar38 = &DAT_11818a58;
   DAT_11818a5c = DAT_11818a5c + *(char *)(uVar21 + 0x11822ec8);
   bVar3 = DAT_11818a5c < 0;
   if (bVar3) {
    DAT_11818a5c = 0;
   }
   else {
    puVar38 = (uint *)0x58;
   }
   bVar2 = !bVar3 && bVar2;
   if (!bVar3) {
    bVar2 = (int)puVar38 < DAT_11818a5c;
   }
   if (bVar2) {
    DAT_11818a5c = 0x58;
   }
   iVar11 = (int)(short)DAT_11818a58;
  }
  uVar18 = ((ulonglong)
       CONCAT14(DAT_11816078._1_1_,
           (uint)(*(char *)(uVar9 + 0x2c) == '\0' && *(short *)(uVar9 + 4) == 0)) ^ 1) &
      0xfffffffeffffffff;
  DAT_11816078._1_1_ = (byte)uVar18 | (byte)(uVar18 >> 0x20);
  *(float *)(&DAT_118163f8 + _DAT_1182d660 * 4) =
    (float)param_4 + DAT_1181627c * (float)iVar11 * 3.0517578e-05 * 0.053282;
 }
 piVar33 = piStack_40;
 pfVar29 = (float *)(piStack_40 + 0xae);
 pfVar28 = (float *)(piStack_40 + 0xae);
 iStack_3c = 8;
 do {
  if ((DAT_11816040 & 0x800000) == 0) {
   fVar13 = sub_1180082C((short *)&DAT_11816380,_DAT_1182d668);
   piStack_40[0xb6] = 0;
   fVar13 = fVar13 * _DAT_1182d64c;
   *pfVar29 = fVar13 * 0.653488;
   if (fVar13 != 0.0) {
    cStack_c8 = '\0';
   }
  }
  else {
   fVar13 = sub_1180082C((short *)&DAT_11816380,_DAT_1182d664);
   piStack_40[0xb6] = (int)(fVar13 * _DAT_1182d64c * 0.494482);
   *pfVar29 = 0.0;
  }
  fVar27 = (float)((DAT_11816040 & 0x7fffff) >> 0x16);
  fVar13 = sub_1180082C((short *)&DAT_118163a8,
             fVar27 * *(float *)((int)(piStack_40 + 0xad) -
                      ((uint)(piStack_40 + 0xad) & 3)) * 12.62 +
             (float)((DAT_11816040 & 0x3fffff) >> 0x15) * *pfVar25 * 3.24894);
  _DAT_1182d650 = _DAT_1182d650 + 1;
  _DAT_1182d650 = sub_11815800(_DAT_1182d650,0xc,(int)fVar27);
  piVar15 = (int *)((ulonglong)param_4 >> 0x20);
  if (_DAT_1182d650 == 0) {
   piVar26 = piStack_40 + 0x20;
   fVar16 = (float)(int)*(short *)((int)piStack_40 + _DAT_1182d654 * 2 + 0x80) * 3.0517578e-05;
   if (DAT_1182d66c != '\0') {
    in_A16 = (int *)&uRam11816410;
    DAT_1182d66c = '\0';
    c6000_sploopd(4,0);
    c6000_spmask(2);
    uRam11816620 = 0;
    param_5 = 2.0415628e-28;
    uRam11816610 = 0;
    uRam11816410 = 0;
    piVar15 = (int *)0x11816630;
    uRam11816420 = 0;
    c6000_spmask(2);
    uRam11816618 = 0;
    uRam11816628 = 0;
    fVar27 = 2.0414395e-28;
    uRam11816418 = 0;
    uRam11816428 = 0;
    c6000_spkernel(1);
   }
   fVar24 = fVar16;
   if (fVar16 < 0.0) {
    fVar24 = -fVar16;
   }
   _DAT_1182d664 = fVar16;
   *(float *)((int)&uRam11816610 + (int)_DAT_1182d670 * 4) = fVar24;
   c6000_sploopd(2,0);
   c6000_spkernel(0x11);
   fVar24 = fVar36;
   if (0.0 < (float)uRam11816610) {
    fVar24 = (float)uRam11816610;
   }
   puVar39 = _DAT_1182d670;
   if (fVar24 <= 0.14137) {
    _DAT_1182d668 = fVar16;
    _DAT_1182d670 = (undefined *)((uint)(_DAT_1182d670 + 2) & 0x7f);
   }
   else {
    _DAT_1182d670 = (undefined *)((uint)(_DAT_1182d670 + 2) & 0x7f);
    _DAT_1182d668 = sub_11815DE0(0.14137,fVar24);
    _DAT_1182d668 = fVar16 * _DAT_1182d668;
   }
   if ((DAT_11816040 & 0x400000) != 0) {
    puVar39 = &DAT_11816400;
   }
   if ((DAT_11816040 & 0x400000) != 0) {
    fVar13 = *(float *)(puVar39 + (char)DAT_1182d674 * 4 +
             -((uint)(puVar39 + (char)DAT_1182d674 * 4) & 3)) * 1.0869 + fVar13;
   }
   DAT_1182d674 = ~DAT_1182d674 & 1;
   fVar16 = fVar13;
   if (fVar13 < 0.0) {
    fVar16 = -fVar13;
   }
   *(float *)((int)&uRam11816410 + _DAT_1182d678 * 4) = fVar16;
   _DAT_1182d678 = _DAT_1182d678 + 1 & 0x7f;
   c6000_sploopd(2,0);
   c6000_spkernel(0x11);
   fVar16 = fVar36;
   if (0.0 < (float)uRam11816410) {
    fVar16 = (float)uRam11816410;
   }
   if (1.0 < fVar16) {
    fVar16 = sub_11815DE0(1.0,fVar16);
    fVar13 = fVar16 * fVar13;
   }
   uVar9 = _DAT_1182d654;
   *(short *)((int)piStack_40 + _DAT_1182d654 * 2 + 0x1e0) = (short)(int)(fVar13 * 32767.0);
   _DAT_1182d654 = _DAT_1182d654 + 1;
   iVar11 = 0x50;
   piVar34 = piStack_40;
   _DAT_1182d654 = sub_11815800(_DAT_1182d654,0x50,(int)fVar27);
   if (_DAT_1182d654 == 0) {
    uVar9 = 0x1e0;
    pfVar30 = (float *)0x0;
    iVar11 = 0x1e2;
    in_A16 = (int *)&DAT_1181c8b0;
    param_5 = 0.0;
    piVar15 = piVar26;
   }
   if (_DAT_1182d654 == 0) {
    pfVar30 = (float *)((uint)pfVar30 & 0xffff | 0x1400000);
    piVar34 = in_A16;
   }
   param_4 = CONCAT44(piVar15,(short *)((int)piStack_40 + 0x82));
   if (_DAT_1182d654 == 0) {
    c6000_sploopd(5,0);
    c6000_spmask(2);
    c6000_spmask(1);
    *(short *)piVar15 = _DAT_1181c770;
    c6000_spmask(5);
    sVar7 = *(short *)((int)piStack_40 + uVar9);
    *(short *)((int)piStack_40 + 0x82) = DAT_1181c770_2;
    sVar5 = *(short *)((int)piStack_40 + iVar11);
    c6000_spmask(1);
    _DAT_1181c770 = param_5;
    *(short *)piVar34 = sVar7;
    c6000_spkernel(0x11);
    *(short *)((int)piVar34 + 2) = sVar5;
    *(uint *)(pI2C1_REGS + 0x20) = (int)(short)*in_A16 & 0xff;
    *(int *)(pEDMA3CC_REGS + 0x4364) = (int)in_A16 + 1;
    *(uint *)(pEDMA3CC_REGS + 0x4368) =
      (uint)pfVar30 |
      *(uint *)(pEDMA3CC_REGS + 0x4368 + -((uint)(pEDMA3CC_REGS + 0x4368) & 3)) & 0xffff;
    *(undefined **)(pEDMA3CC_REGS + 0x430c) = &DAT_1181c770;
    *(uint *)(pEDMA3CC_REGS + 0x4308) =
      (uint)pfVar30 |
      *(uint *)(pEDMA3CC_REGS + 0x4308 + -((uint)(pEDMA3CC_REGS + 0x4308) & 3)) & 0xffff;
    param_4 = CONCAT44(piVar15 + 1,pGPIO_REGS + 0x8c);
    *(uint *)(pGPIO_REGS + 0x8c) =
      (uint)DAT_1182d65c << 0x16 |
      *(uint *)(pGPIO_REGS + 0x8c + -((uint)(pGPIO_REGS + 0x8c) & 3)) & 0xffbfffff;
    DAT_1182d65c = DAT_1182d65c + 1 & 1;
   }
  }
  uVar9 = 0x40;
  pfVar29 = pfVar29 + 1;
  pfVar25 = pfVar25 + 1;
  bVar2 = iStack_3c != 1;
  iStack_3c = iStack_3c + -1;
 } while (bVar2);
 puVar42 = auStack_e4;
 fVar13 = *pfVar28;
 iVar11 = 0x280;
 iVar35 = 8;
 iStack_3c = 0;
 pfVar28 = &fStack_c0;
 pfVar29 = (float *)(piVar33 + 0xaf);
 while( true ) {
  *pfVar28 = fVar13 + fStack_e8;
  puVar41 = puVar42;
  fVar13 = sub_1180082C((short *)&DAT_118163d0,
             *(float *)((iVar11 + (int)piStack_40) - (iVar11 + (int)piStack_40 & 3U)));
  *pfVar28 = fVar13 + *(float *)((int)pfVar28 - ((uint)pfVar28 & 3));
  iVar35 = iVar35 + -1;
  puVar42 = puVar41 + 4;
  if (iVar35 == 0) break;
  fStack_e8 = *(float *)(puVar41 + -((uint)puVar41 & 3));
  fVar13 = *pfVar29;
  pfVar28 = pfVar28 + 1;
  pfVar29 = pfVar29 + 1;
 }
 c6000_sploopd(3,0);
 c6000_spmask(1);
 c6000_spmask(3);
 fVar13 = *(float *)(iVar11 + 4 + (int)piStack_40);
 fStack_c0 = fVar13 + fStack_c0;
 fStack_bc = fStack_bc + fVar13;
 c6000_spkernel(0x30);
 fVar27 = 0.25;
 fVar13 = fStack_bc;
 if (_DAT_1182d660 == 0) {
  fVar13 = _DAT_118163f8;
 }
 uStack_a0 = CONCAT44(fVar13,fVar13);
 if (_DAT_1182d660 == 0) {
  _DAT_1182d660 = 0;
  c6000_sploopd(1,0);
  c6000_spkernel(0x20);
 }
 else if (_DAT_1182d660 == 1) {
  uStack_a0 = CONCAT44(_DAT_118163f8,_DAT_118163f8);
  uStack_90 = CONCAT44(uRam118163fc,uRam118163fc);
  _DAT_1182d660 = 1;
  uStack_98 = uStack_a0;
  uStack_88 = uStack_90;
 }
 else {
  uStack_a0 = CONCAT44(uRam118163fc,uRam118163fc);
  c6000_sploopd(1,0);
  c6000_spkernel(0x20);
  _DAT_1182d660 = _DAT_1182d660 + -3;
 }
 _DAT_1182d660 = _DAT_1182d660 + 1;
 lVar40 = ZEXT48(&uStack_a0) << 0x20;
 iVar11 = 8;
 fVar13 = 0.707;
 pfVar29 = afStack_108;
 pfVar28 = &fStack_c0;
 do {
  uVar10 = (uint)((ulonglong)lVar40 >> 0x20);
  lVar40 = (ulonglong)(uVar10 + 4) << 0x20;
  fVar16 = sub_1180082C((short *)&DAT_11816358,*(float *)(uVar10 - (uVar10 & 3)));
  *pfVar29 = fVar13 * fVar16 + fVar27 * *pfVar28;
  iVar11 = iVar11 + -1;
  pfVar29 = pfVar29 + 1;
  pfVar28 = pfVar28 + 1;
 } while (iVar11 != 0);
 bVar4 = DAT_11816078._3_1_;
 if ((DAT_11816078._3_1_ & 2) == 0) {
  bVar4 = (byte)DAT_11816078;
 }
 if ((DAT_11816078._3_1_ & 2) == 0) {
  bVar12 = 0;
  if ((uVar9 & bVar4) == 0) {
   bVar12 = DAT_11816078._1_1_;
  }
  if (((((uVar9 & bVar4) != 0) || ((bVar12 & 1) != 0)) || (cStack_c8 == '\0')) ||
   ((DAT_11816048 & 0xff) != 0)) goto LAB_1181043c;
  if ((_LAB_11816000 & 0x400) == 0) {
   DAT_1182d6a0 = DAT_1182d6a0 * 0.82540417;
   if (DAT_1182d6a0 < 0.0001) {
    DAT_1182d6a0 = 0.0;
    DAT_1182d6a4 = 0;
   }
  }
  else if (DAT_1182d6a4 < 0x3c) {
   DAT_1182d6a4 = DAT_1182d6a4 + 1;
   DAT_1182d6a0 = 0.0;
  }
  else {
   DAT_1182d6a4 = 0x3c;
   DAT_1182d6a0 = DAT_1182d6a0 * 0.97938216 + 0.020617818;
  }
  iVar11 = 1;
  if (1e-06 < ABS(DAT_1182d6a0)) goto LAB_1181043c;
 }
 else {
LAB_1181043c:
  iVar11 = 0;
 }
 fVar16 = 0.99999;
 puVar42 = auStack_10c;
 iVar35 = 8;
 fVar24 = 120.0;
 fVar13 = -0.00833;
 fVar27 = 0.00833;
 piVar33 = piStack_40 + 0x60;
 do {
  puVar42 = puVar42 + 4;
  fVar17 = sub_1180082C((short *)&DAT_118162b8,*(float *)(puVar42 + -((uint)puVar42 & 3)));
  if (iVar11 == 0) {
   DAT_1182d684 = '\0';
   fVar23 = fVar16;
   _DAT_1182d680 = fVar16;
  }
  else {
   _DAT_1182d680 = _DAT_1182d680 * 0.99;
   bVar2 = 0.001 <= _DAT_1182d680;
   if (!bVar2) {
    _DAT_1182d680 = 0.0;
   }
   fVar23 = _DAT_1182d680;
   if (bVar2 || DAT_1182d684 != '\x01') {
    if (0 < _DAT_118162b8) {
     c6000_sploop(1,0);
     *puRam118162dc = CONCAT44(_DAT_1182d680,_DAT_1182d680);
     c6000_spkernel(0x20);
    }
    DAT_1182d684 = '\x01';
   }
  }
  uVar9 = DAT_1181602c & 0xff;
  if (DAT_1182d694 == uVar9) {
  }
  else {
   uVar10 = uVar9;
   if (uVar9 < 2) {
    uVar10 = 0;
   }
   DAT_1182d69c = (float)uVar10 * 0.00390625;
   fVar8 = DAT_1182d69c * 0.03 + DAT_1182d69c * DAT_1182d69c * DAT_1182d69c * 1.8;
   if (fVar8 < DAT_1182d69c) {
    DAT_1182d69c = fVar8;
   }
   DAT_1182d694 = uVar9;
  }
  DAT_1182d698 = DAT_1182d69c * 0.01 + DAT_1182d698 * 0.99;
  fVar17 = DAT_1182d698 * fVar23 * fVar17;
  if (fVar27 < fVar17) {
   fVar17 = fVar27;
  }
  if (fVar17 < fVar13) {
   fVar17 = fVar13;
  }
  iVar35 = iVar35 + -1;
  *piVar33 = (int)(fVar24 * fVar17 * 2.1260088e+09);
  piVar33 = piVar33 + 1;
 } while (iVar35 != 0);
 sub_11809720(piStack_40,fVar17 * 86.4,(float *)auStack_80);
 uVar10 = _LAB_11816010;
 uVar9 = _LAB_11816000;
 iVar11 = _LAB_11816000 << 8;
 if (-1 < iVar11 || (_LAB_11816010 & 0xffffff) >> 0x10 != 0x10) {
  c6000_sploopd(1,0);
  piStack_40[0x70] = 0;
  c6000_spkernel(0x20);
 }
 fVar13 = (float)((uVar10 & 0xffff) >> 8);
 if ((~(uVar9 >> 0x16) & 1) != 0 ||
   (fVar13 != 1.68156e-44 && fVar13 != 2.24208e-44) && fVar13 != 1.54143e-44) {
  c6000_sploopd(1,0);
  piStack_40[0x68] = 0;
  c6000_spkernel(0x20);
 }
 if (iVar11 < 0) {
  c6000_sploopd(2,0);
  c6000_spmask(0x20);
  c6000_spkernel(0x30);
  auStack_60[0] = auStack_80[0];
 }
 else {
  if ((int)(uVar9 << 0x14) < 0) {
   psVar31 = (short *)&DAT_11816308;
   iVar35 = 8;
   iVar11 = 0x2ec;
   fVar36 = *(float *)((int)(piStack_40 + 0xbb) - ((uint)(piStack_40 + 0xbb) & 3));
   pfVar29 = (float *)auStack_60;
   while( true ) {
    fVar36 = sub_1180082C(psVar31,fVar36);
    *pfVar29 = fVar36;
    iVar35 = iVar35 + -1;
    if (iVar35 == 0) break;
    fVar36 = *(float *)((iVar11 + (int)piStack_40) - (iVar11 + (int)piStack_40 & 3U));
    pfVar29 = pfVar29 + 1;
   }
   piVar33 = extraout_A5_00;
   goto code_r0x11810878;
  }
  uVar9 = (uint)(fVar13 == 1.54143e-44);
  fVar16 = (float)(uint)(fVar13 == 1.82169e-44);
  piVar15 = (int *)(uint)(fVar13 == 1.68156e-44 || fVar13 == 1.54143e-44);
  fVar27 = fVar36;
  piVar33 = piVar15;
  if (fVar16 != 0.0 || piVar15 != (int *)0x0) {
   uVar9 = 0x2dc;
   fVar36 = fVar16;
   fVar27 = fVar13;
   piVar33 = piStack_40;
  }
  if (fVar16 != 0.0 || piVar15 != (int *)0x0) {
   lVar40 = (ulonglong)(uVar9 + (int)piVar33) << 0x20;
   pfVar29 = afStack_68;
   iVar11 = 4;
   psVar31 = (short *)&DAT_11816308;
   do {
    pfVar28 = (float *)((ulonglong)lVar40 >> 0x20);
    fVar36 = sub_1180082C(psVar31,*pfVar28);
    pfVar29 = pfVar29 + 2;
    *pfVar29 = fVar36;
    lVar40 = ZEXT48(pfVar28 + 1) << 0x20;
    fVar36 = sub_1180082C(psVar31,*pfVar28);
    pfVar29[1] = fVar36;
    iVar11 = iVar11 + -1;
   } while (iVar11 != 0);
   piVar33 = extraout_A5;
   goto code_r0x11810878;
  }
  c6000_sploopd(1,0);
  c6000_spkernel(0);
  auStack_60[0] = CONCAT44(fVar27,fVar36);
 }
 piVar33 = (int *)((ulonglong)auStack_60[0] >> 0x20);
code_r0x11810878:
 c6000_sploopd(3,0);
 c6000_spmask(2);
 c6000_spmask(0xc);
 c6000_spmask(0xc);
 bVar2 = 0.999 < (float)(int *)auStack_60[0];
 c6000_spmask(9);
 piVar15 = (int *)auStack_60[0];
 if (bVar2) {
  auStack_60[0]._0_4_ = (int *)0x3f7fbe77;
  piVar15 = piVar33;
 }
 if (bVar2) {
  piVar15 = (int *)0x3f7fbe77;
 }
 if ((float)(int *)auStack_60[0] >= -0.999) {
  in_A16 = piVar15;
 }
 c6000_spmask(0x10);
 if ((float)(int *)auStack_60[0] < -0.999) {
  in_A16 = (int *)0xbf7fbe77;
 }
 c6000_spkernel(0x18);
 piStack_40[0x58] = (int)((float)in_A16 * 2.1260088e+09);
 return;
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* Names. frame = A4 = *(B15 + 0xD0). Stack arrays of 8 floats: mix[] B15 + 8, rx[] B15 + 0x28, sum[] B15 + 0x50,
 hold[] B15 + 0x70, tx_if[] B15 + 0x90, out[] B15 + 0xB0; quiet = byte B15 + 0x48.
 cmd00 = word 0x11816000, cmd22 = word 0x11816010, cmd40 = word 0x11816040. B11 = 0 in the whole function.
 filter_process(object, x) = 0x1180082C. The ordinary loops contain calls; one pass ends before the next. */
/* 0x1180F6F6-0x1180F70C: SPLOOPD ii = 1, ILC = 0, so 4 passes of 8 bytes. Wrong above: one pass is shown. */
for (i = 0; i < 8; i++)
  mix[i] = 0.0f;                          /* at the first call only */
/* 0x1180F7C8-0x1180F918: C above is right here, apart from invented 64-bit variables. In plain form: */
for (i = 0; i < 8; i++) {                   /* gain = 1182D6A0, wait = 1182D6A4 */
  if (cmd00 & 0x400) {                    /* audio open */
    if (wait < 60) { wait++; gain = 0.0f; }
    else           { wait = 60; gain = gain * 0.979382181319673 + 0.020617818214665684; }
  } else {
    gain = gain * 0.825404185268018;
    if (gain < 1e-4) { gain = 0.0f; wait = 0; }
  }
  float a = 0.45f * ((*(float *)(frame + 0x300 + 4 * i) + filter_process(0x11816330, rx_out)) * gain);
  rx[i] = a;                              /* rx_out = result of rx_chain, the same for all 8 */
  *(float *)(frame + 0x294 + 4 * i) = a;
  *(float *)(frame + 0x300 + 4 * i) = 0.0f;
}
quiet = 1;
/* 0x1180F924-0x1180FB8C: 8 kHz tones and voice, no loop. C above has the right effect, but joins unrelated registers
 to 64-bit values. tick = 1182D660 (0, 1, 2); v = voice player *(0x1182DA9C); pred = 11818A58, index = 11818A5C. */
if (tick < 2) {
  float tone = sidetone_and_beep((float *)0x11816400 + tick) * 0.25f;
  int sample = 0;
  if (v->remaining == 0) {                                /* uint16 +4 */
    pred = 0;
    index = 0;
  } else if (v->pos < 0) {                                /* int32 +0x28 */
    v->pos++;
  } else {
    uint32_t block = v->start + (v->pos & ~7);          /* +0 */
    if (block != v->addr_a && block == v->addr_b) {     /* +8, +0x14 */
      v->cache_a = v->cache_b;                        /* 8 bytes: +0x18 = +0x20 */
      v->addr_a = v->addr_b;
    }
    uint32_t code = 0;
    if (block == v->addr_a) {
      code = v->cache_a[v->pos & 7];
      if (v->remaining > 14)
        v->request = v->addr_a + 8;                 /* +0x10 */
    } else {
      v->request = block;
    }
    if (v->remaining & 1) {                             /* odd: high nibble, byte finished */
      code >>= 4;
      v->pos++;
    }
    code &= 15;
    v->remaining--;
    int step = ((uint16_t *)0x11821618)[index];
    int diff = (uint32_t)(step * (2 * (code & 7) + 1) + 1) >> 3;
    pred = (code & 8) ? pred - diff : pred + diff;
    if (pred < -32768) pred = -32768;
    if (pred >  32767) pred =  32767;
    index += ((int8_t *)0x11822EC8)[code];
    if (index < 0)  index = 0;
    if (index > 88) index = 88;
    sample = (int16_t)pred;
  }
  uint8_t *status = (uint8_t *)0x11816079;                /* bit 0 = voice active */
  *status = (*status & ~1) | (((int8_t)v->byte_2C | v->remaining) != 0);
  ((float *)0x118163F8)[tick] =
    tone + *(float *)0x1181627C * ((float)sample * 3.0517578e-05f * 0.053282f);
}
/* 0x1180FB90-0x11810120: loop over the 8 samples of the frame; everything down to the end of the block exchange is
 inside it. play_raw = 1182D664, play = 1182D668, play_volume = 1182D64C. */
for (i = 0; i < 8; i++) {
  /* C above is right in this part */
  float *to_speaker = (float *)(frame + 0x2B8) + i;
  float *to_tx = (float *)(frame + 0x2D8);                /* one value: the last pass remains */
  if (cmd40 & 0x800000) {
    *to_tx = filter_process(0x11816380, play_raw) * play_volume * 0.494482f;
    *to_speaker = 0.0f;
  } else {
    float p = filter_process(0x11816380, play);
    *to_tx = 0.0f;
    p *= play_volume;
    *to_speaker = p * 0.653488f;
    if (p != 0.0f)
      quiet = 0;
  }
  float rec = filter_process(0x118163A8,
     (float)((cmd40 >> 21) & 1) * *(float *)(frame + 0x294 + 4 * i) * 3.24894f     /* receive audio */
    + (float)((cmd40 >> 22) & 1) * *(float *)(frame + 0x2B4) * 12.62f);             /* transmit audio */
  /* 0x1180FCB8-0x1180FCE0: C above is right here: the A4 stored at 0x1180FCD4 is the result of the call; the load
   at 0x1180FCCC ends during the call and is its argument. */
  div12 = (div12 + 1) % 12;                               /* 1182D650; 96 kHz -> 8 kHz */
  if (div12 != 0)
    continue;
  float s = (float)((int16_t *)(frame + 0x80))[n80] * 3.0517578e-05f;     /* n80 = 1182D654 */
  play_raw = s;
  /* 0x1180FD20-0x1180FDC0: SPLOOPD ii = 4, ILC = 15, so 16 passes of 32 bytes in each of the two arrays (8 stores
   per pass). Wrong above: one pass is shown, and the values in registers after it are not constants. */
  float *rec_level  = (float *)0x11816410;                /* 128 floats */
  float *play_level = (float *)0x11816610;                /* 128 floats */
  if (byte_1182D66C != 0) {
    byte_1182D66C = 0;
    for (k = 0; k < 128; k++) {
      play_level[k] = 0.0f;
      rec_level[k] = 0.0f;
    }
  }
  /* 0x1180FDC4-0x1180FE34: playback limiter. Peak search: SPLOOPD ii = 2, ILC = 126, so 128 passes.
   Wrong above: only play_level[0] is compared. The index advances by 2, so only the 64 even entries are used:
   the window is 64 samples (8 ms). */
  play_level[ip] = (s < 0.0f) ? -s : s;                   /* ip = 1182D670 */
  ip = (ip + 2) & 0x7F;
  float peak = 0.0f;
  for (k = 0; k < 128; k++)
    if (peak < play_level[k])
      peak = play_level[k];
  play = (peak > 0.14137f) ? s * float_div(0.14137f, peak) : s;
  /* 0x1180FE38-0x1180FF08: recording. Same peak search (ii = 2, ILC = 126, 128 passes), index step 1: the window is
   128 samples (16 ms). Wrong above: only rec_level[0] is compared. */
  if (cmd40 & 0x400000)
    rec += ((float *)0x11816400)[(int8_t)tone_slot] * 1.0869f;          /* tone_slot = 1182D674 */
  tone_slot = ~tone_slot & 1;
  rec_level[ir] = (rec < 0.0f) ? -rec : rec;              /* ir = 1182D678 */
  ir = (ir + 1) & 0x7F;
  peak = 0.0f;
  for (k = 0; k < 128; k++)
    if (peak < rec_level[k])
      peak = rec_level[k];
  if (peak > 1.0f)
    rec *= float_div(1.0f, peak);
  ((int16_t *)(frame + 0x1E0))[n80] = (int16_t)(int)(rec * 32767.0f);
  n80 = (n80 + 1) % 80;
  if (n80 != 0)
    continue;
  /* 0x1180FF72-0x11810014: exchange of the blocks, every 10 ms. SPLOOPD ii = 5, ILC = 39, so 40 passes of 2 + 2
   samples; body 16 cycles; the pointers B5, A3, A4, A6, A7 are set in the first pass only.
   Old values: two loads each go to the same register: the STH at 0x1180FFEA stores the word loaded at
   0x1180FFD4 (not 0x1180FFE4), the STH at 0x1180FFFA the one of 0x1180FFE4; the STH at 0x1181000E stores
   the word loaded at 0x1180FFF8 (not 0x11810000), the STH at 0x11810014 the one of 0x11810000.
   Wrong above: one pass is shown, with the values mixed up. */
  int16_t *i2c_rx = (int16_t *)0x1181C770;                /* DMA buffers of 0x140 bytes; 160 bytes are used */
  int16_t *i2c_tx = (int16_t *)0x1181C8B0;
  for (k = 0; k < 80; k++) {
    ((int16_t *)(frame + 0x80))[k] = i2c_rx[k];
    i2c_tx[k] = ((int16_t *)(frame + 0x1E0))[k];
    i2c_rx[k] = 0;                                      /* cleared after reading, as 32-bit words */
  }
  /* 0x11810018-0x118100F8: first byte by hand, then the DMA is armed again; no loop */
  I2C1[0x20 / 4] = i2c_tx[0] & 0xFF;                      /* ICDXR */
  EDMA[0x4364 / 4] = 0x1181C8B1;                          /* source = second byte */
  EDMA[0x4368 / 4] = (EDMA[0x4368 / 4] & 0xFFFF) | 0x01400000;    /* BCNT = 0x140 */
  EDMA[0x430C / 4] = 0x1181C770;                          /* destination */
  EDMA[0x4308 / 4] = (EDMA[0x4308 / 4] & 0xFFFF) | 0x01400000;
  GPIO[0x8C / 4] = (GPIO[0x8C / 4] & 0xFFBFFFFF) | (gp7_6 << 22);         /* gp7_6 = byte 1182D65C */
  gp7_6 = (gp7_6 + 1) & 1;
}
/* 0x11810124-0x1181019A: C above is right here: */
for (i = 0; i < 8; i++)
  sum[i] = rx[i] + *(float *)(frame + 0x2B8 + 4 * i) + filter_process(0x118163D0, *(float *)(frame + 0x280));
/* 0x118101A0-0x118101D8: SPLOOPD ii = 3, ILC = 2, so 4 passes; body 12 cycles. B8 and B6 both run over
 frame + 0x284. Old value: the ADDSP at 0x118101C8 reads the B4 loaded at 0x118101B0, the ADDSP at 0x118101CC the one
 of 0x118101C4 (the same address, so the same value). Wrong above: one pass is shown. */
for (i = 0; i < 4; i++) {
  float t = *(float *)(frame + 0x284 + 4 * i);
  sum[2 * i]     += t;
  sum[2 * i + 1] += t;
}
/* 0x118101E0-0x11810274: 8 kHz to 96 kHz by holding: 2 values (mix8 = 0x118163F8) for 3 frames of 8 samples, 12 each.
 The two fills at 0x11810224 and 0x11810264 are SPLOOPD ii = 1, ILC = 0: 4 passes of 8 bytes.
 Wrong above: one pass is shown for each. */
for (i = 0; i < 8; i++) {
  if (tick == 0)      hold[i] = mix8[0];
  else if (tick == 1) hold[i] = (i < 4) ? mix8[0] : mix8[1];
  else                hold[i] = mix8[1];
}
tick = (tick == 0 || tick == 1) ? tick + 1 : tick - 2;      /* 0, 1, 2, 0 */
/* 0x11810278-0x118102CC: C above is right here: */
for (i = 0; i < 8; i++)
  mix[i] = 0.707f * filter_process(0x11816358, hold[i]) + 0.25f * sum[i];
/* 0x118102D0-0x11810450: C above is right here. silent = A1. When nothing else sounds, the mute gain is updated
 once more per frame. */
bool silent = false;
if ((*(uint8_t *)0x1181607B & 2) == 0 && (*(uint8_t *)0x11816078 & 0x40) == 0 &&
  (*(uint8_t *)0x11816079 & 1) == 0 && quiet && (*(uint32_t *)0x11816048 & 0xFF) == 0) {
  mute_gain_step();                       /* same rules as at 0x1180F7E0, one step of gain and wait */
  silent = !(fabs((double)gain) > 1e-6);
}
/* 0x11810460-0x11810678: speaker output, 8 passes. fade = 1182D680, flushed = byte 1182D684,
 vol_code = 1182D694, vol = 1182D69C, vol_smooth = 1182D698.
 Clearing the filter state at 0x1181050C-0x11810538: SPLOOP ii = 1, ILC = n, so n passes of 8 bytes.
 Wrong above: one pass is shown, and the test for it is lost: it runs only if fade < 0.001 and
 flushed != 1 (B0 at 0x11810500), i.e. once per silent period. */
for (i = 0; i < 8; i++) {
  float y = filter_process(0x118162B8, mix[i]);
  float g;
  if (silent) {
    g = (float)(fade * 0.99);
    if (g < 0.001) {
      g = 0.0f;
      fade = g;
      if (flushed != 1) {
        filter *f = (filter *)0x118162B8;
        for (k = 0; k < f->n; k++) {
          f->state[2 * k]     = 0.0f;
          f->state[2 * k + 1] = 0.0f;
        }
        flushed = 1;
      }
    } else {
      fade = g;
    }
  } else {
    g = 0.99999f;
    fade = g;
    flushed = 0;
  }
  y *= g;
  int code = *(uint32_t *)0x1181602C & 0xFF;
  if (code != vol_code) {
    float x = (float)(code < 2 ? 0 : code) * 0.00390625f;       /* 1/256 */
    float t = (float)(x * 1.8 * x * x + x * 0.03);
    vol = (x > t) ? t : x;
    vol_code = code;
  }
  vol_smooth = (float)(vol * 0.01 + vol_smooth * 0.99);
  last = vol_smooth * y;
  if (last > 0.00833f)
    last = 0.00833f;
  if (last < -0.00833f)
    last = -0.00833f;
  ((int32_t *)(frame + 0x180))[i] = (int32_t)(last * 120.0f * 2.1260088e9f);
}
tx_chain(frame, last * 86.4f, tx_if);       /* 0x11809720; result in tx_if[] */
/* 0x118106D4-0x118106E0 and 0x11810728-0x11810730: SPLOOPD ii = 1, ILC = 4, so 8 passes of one word each.
 Wrong above: one pass is shown for each. */
int mode = (cmd22 >> 8) & 0xFF;
bool transmit = (cmd00 >> 23) & 1;
if (!transmit || ((cmd22 >> 16) & 0xFF) != 0x10)
  for (i = 0; i < 8; i++)
    ((int32_t *)(frame + 0x1C0))[i] = 0;                /* microphone audio to the DV DSP */
if (((cmd00 >> 22) & 1) == 0 || (mode != 11 && mode != 12 && mode != 16))
  for (i = 0; i < 8; i++)
    ((int32_t *)(frame + 0x1A0))[i] = 0;                /* discriminator output to the DV DSP */
/* 0x11810734-0x11810786: source of the output at frame + 0x160. The zero fill at 0x11810770 is SPLOOPD ii = 1, ILC = 0:
 4 passes of 8 bytes. Wrong above: one pass is shown, and its value looks undefined; A5:A4 = B11 = 0. */
if (transmit) {
  for (i = 0; i < 8; i++)                                 /* 0x11810848, SPLOOPD ii = 2, 4 passes of 8 bytes */
    out[i] = tx_if[i];
} else if (cmd00 & 0x800) {
  for (i = 0; i < 8; i++)                                 /* 0x118107EC */
    out[i] = filter_process(0x11816308, *(float *)(frame + 0x2EC));
} else if (mode >= 11 && mode <= 13) {
  for (i = 0; i < 8; i++)                                 /* 0x118107A0 */
    out[i] = filter_process(0x11816308, *(float *)(frame + 0x2DC + 4 * (i / 2)));
} else {
  for (i = 0; i < 8; i++)
    out[i] = 0.0f;
}
/* 0x11810874-0x11810904: limiter and conversion, 8 passes (SPLOOPD ii = 3, ILC = 6); details in 11810788.c.
 Wrong above: only the first value is shown. */
for (i = 0; i < 8; i++) {
  float o = out[i];
  if (o > 0.999f)
    o = 0.999f;
  if (o < -0.999f)
    o = -0.999f;
  out[i] = o;
  ((int32_t *)(frame + 0x160))[i] = (int32_t)(o * 2.1260088e9f);
}
return;

/* @@ 0x11810788 sub_11810788 | 412B | ghidra | callers(1): sub_1180F498 */
/* WARNING: C6000 same-packet hazard at 118107ec, 118107f0, 118107f4, 118107f8, 11810840: an
 instruction reads a register before an earlier write to it takes effect, in its execute packet or
 while a late result is in flight, so this C may be wrong (issues #71, #152) */
void sub_11810788(void)
{
 bool bVar1;
 float fVar2;
 float extraout_A5;
 float unaff_A10;
 float in_A16;
 float *pfVar3;
 short *psVar4;
 int iVar5;
 float *pfVar6;
 float *pfVar7;
 float fStack000000a8;
 float in_stack_000000b0;
 int in_stack_000000d0;
 pfVar3 = &fStack000000a8;
 iVar5 = 4;
 psVar4 = (short *)&DAT_11816308;
 pfVar6 = (float *)(in_stack_000000d0 + 0x2dc);
 do {
  fVar2 = sub_1180082C(psVar4,*pfVar6);
  pfVar3 = pfVar3 + 2;
  *pfVar3 = fVar2;
  pfVar7 = pfVar6 + 1;
  fVar2 = sub_1180082C(psVar4,*pfVar6);
  pfVar3[1] = fVar2;
  iVar5 = iVar5 + -1;
  pfVar6 = pfVar7;
 } while (iVar5 != 0);
 c6000_sploopd(3,0);
 c6000_spmask(2);
 c6000_spmask(0xc);
 c6000_spmask(0xc);
 bVar1 = 0.999 < in_stack_000000b0;
 c6000_spmask(9);
 fVar2 = in_stack_000000b0;
 if (bVar1) {
  in_stack_000000b0 = 0.999;
  fVar2 = extraout_A5;
 }
 if (bVar1) {
  fVar2 = 0.999;
 }
 if (in_stack_000000b0 >= -0.999) {
  in_A16 = fVar2;
 }
 c6000_spmask(0x10);
 if (in_stack_000000b0 < -0.999) {
  in_A16 = -0.999;
 }
 c6000_spkernel(0x18);
 *(int *)(in_stack_000000d0 + 0x160) = (int)(unaff_A10 * in_A16);
 return;
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* Tail of audio_frame_process (0x1180F498). frame = *(B15 + 0xD0); out[8] = floats at B15 + 0xB0;
 A10 = 2.1260088e9 (0x4EFD70A4), set by the first part. filter 0x11816308 = low-pass 5.4 kHz at 96 kHz.
 Four entries, one per source; the first part selects:
  transmit (flag 23 of command 0x00)      -> 0x11810848
  else flag 11 of command 0x00            -> 0x118107EC
  else mode (command 0x22 byte 1) 11..13  -> 0x118107A0
  else out[] = 0                          -> 0x1181086C */
/* 0x118107A0-0x118107E8: C above is right here: 4 samples, each twice through the filter. The load at
 0x118107E4 (frame) and B4 = 0x160 are for 0x11810874; the branch there is taken when the loop ends. */
float *in = (float *)(frame + 0x2DC);
for (i = 0; i < 4; i++) {
  out[2 * i]     = filter_process((void *)0x11816308, in[i]);
  out[2 * i + 1] = filter_process((void *)0x11816308, in[i]);
}
/* 0x118107EC-0x11810844: block that Ghidra dropped: one sample, 8 times through the filter.
 Old values: A3 at 0x118107F4 is the filter address 0x11816308 (the load at 0x118107E4 is not in this path, the
 one at 0x118107F8 arrives later). 0x1181083C reloads frame[0x2EC] for the next pass and 0x11810840 loads
 frame for 0x11810874; neither has anything to do with A3 at 0x11810854. */
for (i = 0; i < 8; i++)
  out[i] = filter_process((void *)0x11816308, *(float *)(frame + 0x2EC));
/* 0x11810848-0x1181086A: SPLOOPD ii = 2, ILC = 2, so 4 passes of 8 bytes: result of tx_chain.
 A3 is the stack address B15 + 0x90 here. Dropped above. */
for (i = 0; i < 8; i++)
  out[i] = tx_if[i];                  /* floats at B15 + 0x90 */
/* 0x1181086C-0x11810904: common end. SPLOOPD ii = 3, ILC = 6, so 8 passes; body 21 cycles. Constants and
 pointers are set in the first pass only (SPMASK). Registers: A8/B7 = out[] read/write, B9 = output,
 B5/A4 = +0.999, A3/B4 = -0.999, B8/A16 = limited value, A9 = scale.
 Wrong above: only the first value is shown and the limited value is mixed up with registers. */
int32_t *dac = (int32_t *)(frame + 0x160);
for (i = 0; i < 8; i++) {
  float v = out[i];
  if (v > 0.999f)
    v = 0.999f;
  if (v < -0.999f)
    v = -0.999f;
  out[i] = v;
  dac[i] = (int32_t)(v * 2.1260088e9f);   /* truncation */
}
return;                                 /* 0x11810908: restores registers for the whole function */

/* @@ 0x11810924 sub_11810924 | 20B | ghidra | callers(0):  */
void sub_11810924(short *param_1)
{
 if (*param_1 != 0) {
  *param_1 = 0;
 }
 param_1[2] = 0;
 param_1[3] = 0x3f80;
 return;
}

/* @@ 0x11810938 sub_11810938 | 8B | ghidra | callers(0):  */
void sub_11810938(undefined4 *param_1,undefined4 param_2)
{
 *param_1 = param_2;
 return;
}

/* @@ 0x11810940 sub_11810940 | 32B | ghidra | callers(0):  */
void sub_11810940(float *param_1,uint param_2)
{
 *param_1 = (float)param_2 * 1.5259022e-05;
 return;
}

/* @@ 0x11810960 sub_11810960 | 208B | ghidra | callers(0):  */
undefined4 sub_11810960(float *param_1)
{
 double dVar1;
 bool bVar2;
 bool bVar3;
 float fVar4;
 undefined4 uVar5;
 if (param_1 == (float *)0x0) {
  uVar5 = 0;
 }
 else {
  fVar4 = *param_1;
  bVar2 = (double)fVar4 < (double)((longlong)(int)param_1 - (longlong)(int)param_1 & 0xffffffffff)
  ;
  if (bVar2) {
   fVar4 = -fVar4;
  }
  c6000_sploopw(0xb,2);
  c6000_spmask(10);
  c6000_spmask(0x2a);
  dVar1 = (double)fVar4;
  bVar3 = fVar4 < 1.0;
  if (!bVar3) {
   fVar4 = (float)(dVar1 * 0.5);
  }
  c6000_spkernel(0);
  uVar5 = SUB84(dVar1 * 0.5,0);
  if (!bVar3) {
   *param_1 = 0.0;
   uVar5 = 0;
  }
  if (bVar3 && bVar2) {
   fVar4 = -fVar4;
  }
  if (bVar3) {
   *param_1 = fVar4;
   uVar5 = 0;
  }
 }
 return uVar5;
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* 0x11810960-0x11810A2C: SPLOOPW ii = 11, body 22 cycles, B0 = "go on". The flag of pass i is ready at cycle 18,
 just in time for the stage boundary at cycle 22. By then the next pass has only done its first stage (it
 prepares the constant and starts a multiplication whose result is not used), and SPLOOPW ends without an
 epilogue. So it is a do-while loop.
 Registers: A3 = m, B5 = passes left (32), B8 = count (starts at -1), B1 = "m was still >= 1", B2 = negative,
 A5:A4 = 0.5, B7:B6 = 1.0.
 Wrong above: the loop is missing, and the return value is not always 0. */
if (p == NULL)
  return 0;
float m = *p;
bool negative = (double)m < 0.0;
if (negative)
  m = -m;
int left = 32, count = -1;
bool big;
do {
  big = !((double)m < 1.0);           /* also true for NaN */
  left--;
  if (big)
    m = (float)((double)m * 0.5);
  count++;
} while (big && left != 0);
if (big) {                              /* 32 passes without m < 1: |*p| >= 2^31 or NaN */
  *p = 0.0f;
  return 0;
}
*p = negative ? -m : m;                 /* at most 31 halvings */
return (int16_t)count;                  /* number of halvings */

/* @@ 0x11810A30 sub_11810A30 | 248B | ghidra | callers(0):  */
void sub_11810A30(short *param_1,undefined4 param_2,uint param_3)
{
 uint *puVar1;
 int iVar2;
 uint uVar3;
 int iVar4;
 if (*(uint *)(param_1 + 0x10) == 0) {
  iVar4 = 0;
  if (0 < *param_1) {
   puVar1 = (uint *)(*(int *)(param_1 + 4) + 4);
   uVar3 = *puVar1;
   iVar2 = 0;
   while( true ) {
    *puVar1 = uVar3 ^ 0x80000000;
    puVar1 = (uint *)(iVar4 + *(int *)(param_1 + 4) + 0xc);
    *puVar1 = *puVar1 ^ 0x80000000;
    iVar4 = iVar4 + 0x14;
    iVar2 = iVar2 + 1;
    puVar1 = (uint *)(*(int *)(param_1 + 4) + iVar4 + 4);
    if (*param_1 <= iVar2) break;
    uVar3 = *puVar1;
   }
  }
 }
 else if ((*(uint *)(param_1 + 0x10) < 2) && (0 < *param_1)) {
  c6000_sploopw(0xe,2);
  c6000_spmask(1);
  c6000_spmask(8);
  *(uint *)(*(int *)(param_1 + 4) + 0xc) = *(uint *)(*(int *)(param_1 + 4) + 0xc) ^ 0x80000000;
  c6000_spkernel(0);
 }
 return;
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* f = A4 (+0 int16 n, +8 float *coef, +0x20 int32 format). Sections of 5 floats (20 bytes). f->n and f->coef are
 read again in every pass. format >= 2 (unsigned; negative too): nothing is done. */
/* 0x11810A9A-0x11810B20, format 0: C above is right here. The SET at 0x11810AE8 reads the old B6 = 0 (from
 0x11810AE4), not the word loaded at 0x11810AE0, so the mask is 0x80000000; the XOR after it uses the word. */
if (f->format == 0) {
  for (i = 0; i < f->n; i++) {
    f->coef[5 * i + 1] = -f->coef[5 * i + 1];
    f->coef[5 * i + 3] = -f->coef[5 * i + 3];
  }
}
/* 0x11810A50-0x11810A96, format 1: SPLOOPW ii = 14, body 28 cycles, B0 = "another section". The flag is ready at
 cycle 24, before the boundary at cycle 28; the next pass, already started, skips its load ([B0]) and ends
 before its store. So the loop runs exactly n passes; n <= 0 was sorted out before.
 Registers: A5 = byte offset (0, 20, ...), B5 = i. Wrong above: only the first section is shown. */
else if (f->format == 1) {
  for (i = 0; i < f->n; i++)
    f->coef[5 * i + 3] = -f->coef[5 * i + 3];   /* sign bit inverted (XOR 0x80000000) */
}
return;

/* @@ 0x11810B28 sub_11810B28 | 292B | ghidra | callers(0):  */
void sub_11810B28(short *param_1,uint *param_2)
{
 short sVar1;
 bool bVar2;
 uint *puVar3;
 uint *puVar4;
 int iVar5;
 int iVar6;
 if ((int)param_1[6] < (int)param_2) {
  param_1[6] = (short)param_2;
  puVar3 = param_2;
  puVar4 = param_2;
  if (*param_1 != 0) {
   sub_11815F40(*(int *)(param_1 + 4));
   sub_11815F40(*(int *)(param_1 + 0x12));
   puVar3 = (uint *)(int)param_1[6];
  }
  puVar3 = sub_11815F80((int)puVar3 << 4,puVar4);
  *(uint **)(param_1 + 4) = puVar3;
  puVar3 = sub_11815F80((int)param_1[6] << 3,puVar4);
  *(uint **)(param_1 + 0x12) = puVar3;
 }
 *param_1 = (short)param_2;
 param_1[2] = 0;
 param_1[3] = 0;
 if (0 < (int)param_2) {
  c6000_sploopd(0xd,0);
  c6000_spmask(2);
  **(undefined4 **)(param_1 + 4) = 0;
  *(undefined4 *)(*(int *)(param_1 + 4) + 4) = 0;
  c6000_spkernel(1);
  param_2 = (uint *)(int)*param_1;
 }
 if (0 < (int)param_2) {
  **(undefined4 **)(param_1 + 0x12) = 0;
  sVar1 = *param_1;
  iVar5 = *(int *)(param_1 + 0x12);
  iVar6 = 1;
  do {
   bVar2 = iVar6 < sVar1 * 2;
   if (bVar2) {
    *(undefined4 *)(iVar5 + iVar6 * 4) = 0;
   }
   sVar1 = *param_1;
   iVar5 = *(int *)(param_1 + 0x12);
   iVar6 = iVar6 + 1;
  } while (bVar2);
 }
 param_1[0x10] = 0;
 param_1[0x11] = 0;
 return;
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* void filter_resize(filter *f, int n)
 0x11810BB0-0x11810BE4: SPLOOPD ii = 13, ILC = 2*n - 1, so 2*n passes, two floats per pass.
 Registers: B7 = f, B6 = 0, 2, 4, .. (index), B4 = f->coef, loaded again before each store.
 Wrong above: only the first pass is shown. Afterwards n is read again from f. */
f->n    = n;
f->gain = 0.0f;                     /* +4: a resized filter is silent until a gain is loaded */
for (i = 0; i < 4 * n; i++)
  f->coef[i] = 0.0f;              /* 16 bytes per section */
/* 0x11810BEC-0x11810C34: C above is right here: normal pipelined loop, the first store is before
 the loop and the loads for the next test are in the delay slots of the branch. */
for (i = 0; i < 2 * f->n; i++)
  f->state[i] = 0.0f;             /* 8 bytes per section */
*(int32_t *)((char *)f + 0x20) = 0; /* coefficient format */

/* @@ 0x11810C4C sub_11810C4C | 120B | ghidra | callers(0):  */
undefined4 sub_11810C4C(int *param_1)
{
 bool bVar1;
 int iVar2;
 undefined4 uVar3;
 int iVar4;
 int iVar5;
 iVar4 = param_1[3];
 iVar2 = param_1[2];
 if (iVar4 < iVar2) {
  *(undefined1 *)((int)param_1 + 0x19) = 1;
 }
 else {
  *(undefined1 *)((int)param_1 + 0x19) = 0;
 }
 iVar5 = param_1[1];
 bVar1 = iVar2 < iVar4 + iVar5;
 if (bVar1) {
  iVar2 = 1;
  *(undefined1 *)(param_1 + 6) = 1;
 }
 if (bVar1 || iVar4 < iVar2) {
  *(undefined1 *)(param_1 + 6) = 0;
 }
 uVar3 = *(undefined4 *)(*param_1 + param_1[5] * 4);
 param_1[3] = iVar4 + 1;
 iVar2 = param_1[5] + 1;
 if (iVar2 < iVar5) {
  param_1[5] = iVar2;
 }
 else {
  param_1[5] = iVar2 - iVar5;
 }
 return uVar3;
}

/* @@ 0x11810CC4 sub_11810CC4 | 60B | ghidra | callers(0):  */
float sub_11810CC4(float *param_1,float param_2,int param_3)
{
 float fVar1;
 if (param_1 == (float *)0x0) {
  fVar1 = 0.0;
 }
 else {
  fVar1 = *param_1;
  if (0 < param_3) {
   do {
    param_1 = param_1 + 1;
    param_3 = param_3 + -1;
    fVar1 = *param_1 + param_2 * fVar1;
   } while (param_3 != 0);
  }
 }
 return fVar1;
}

/* @@ 0x11810D00 sub_11810D00 | 44B | ghidra | callers(0):  */
undefined8 sub_11810D00(void)
{
 return *(undefined8 *)(pPLLC0_REGS + 0x1f0);
}

/* @@ 0x11810D2C sub_11810D2C | 44B | ghidra | callers(0):  */
void sub_11810D2C(undefined2 *param_1)
{
 int iVar1;
 *param_1 = 1;
 *(undefined4 *)(param_1 + 2) = 0;
 for (iVar1 = 4; (iVar1 != 0 && (-1 < iVar1)); iVar1 = iVar1 + -1) {
 }
 **(undefined4 **)(param_1 + 4) = 0;
 return;
}

/* @@ 0x11810D58 isr_INT7 | 1196B | ghidra | callers(1): vec_INT7 */
undefined4 isr_INT7(undefined4 param_1)
{
 bool bVar1;
 int iVar2;
 undefined8 uVar3;
 int iVar4;
 undefined8 uVar5;
 undefined *puVar6;
 float fVar7;
 uint uVar8;
 uint uVar9;
 uVar5 = DAT_11816d10;
 iVar4 = DAT_11816078._4_4_;
 iVar2 = (int)DAT_11816078;
 uVar3 = CONCAT44(DAT_11816078._4_4_,(int)DAT_11816078);
 if (*(int *)(pMCASP1_REGS + 0x80) << 0x1a < 0) {
  uVar9 = *(uint *)(pMCASP1_REGS + 0x288);
  uVar8 = uVar9 & 0xff000000;
  _DAT_1182daa0 = uVar9;
  if (uVar8 == 0x43000000) {
   DAT_11816cc8 = DAT_11816030;
   DAT_11816264 = 0x3d800000;
   if ((uVar9 & 0xffff) >> 8 == 0) {
    DAT_11816264 = 0;
   }
   DAT_11816268 = 0xbf800000;
   DAT_11816030 = uVar9;
   fVar7 = sub_11815DE0((float)((uVar9 & 0xffffff) >> 0x10) * 10.0,8000.0);
   if (1e-06 <= ABS(fVar7)) {
    DAT_11816270 = 0xbdcccccd;
    DAT_1181626c = 0xbf800000;
    DAT_1181625c = fVar7;
   }
   else {
    DAT_11816270 = 0x3dcccccd;
   }
  }
  else {
   bVar1 = uVar8 == 0x48000000;
   iVar2 = 0x43000000;
   if (bVar1) {
    uVar8 = 0x2c;
    iVar2 = DAT_1182da9c;
   }
   if (bVar1) {
    *(undefined1 *)(iVar2 + uVar8) = 1;
   }
   iVar2 = DAT_11817abc;
   puVar6 = PTR_DAT_11817ab8;
   DAT_11817ad1 = DAT_11817ac4 < DAT_11817ac0;
   bVar1 = DAT_11817ac0 < DAT_11817ac4 + DAT_11817abc;
   if (bVar1) {
    DAT_11817ad0 = 1;
   }
   if (bVar1 || DAT_11817ac4 < DAT_11817ac0) {
    DAT_11817ad0 = 0;
   }
   *(uint *)(PTR_DAT_11817ab8 + iRam11817ac8 * 4) = uVar9;
   iRam11817ac8 = iRam11817ac8 + 1;
   DAT_11817ac0 = DAT_11817ac0 + 1;
   if (iVar2 <= iRam11817ac8) {
    iRam11817ac8 = iRam11817ac8 - iVar2;
   }
   *(undefined4 *)(puVar6 + iRam11817ac8 * 4) = 0xdeaddead;
  }
 }
 else {
  *(uint *)(pMCASP1_REGS + 0xc0) = *(uint *)(pMCASP1_REGS + 0xc0) | 0x40;
  if ((int)((ulonglong)uVar5 >> 0x20) == iVar4 && (int)uVar5 == iVar2) {
   if (DAT_11816d28._4_4_ == DAT_11816090._4_4_) {
    if (DAT_11816d38._4_4_ == DAT_118160a0._4_4_) {
     if (DAT_11816d50 == 0) {
      if ((_LAB_11816000 & 0xffffff) >> 0x17 == 0) {
       DAT_1182daa4 = DAT_11816080;
      }
      else {
       DAT_1182daa4 = DAT_11816088;
      }
     }
     else {
      DAT_1182daa4 = DAT_11816098;
      if (DAT_11816d50 == 7) {
       sub_11804748(0x11816d40,0);
      }
     }
    }
    else {
     DAT_1182daa4 = (int)DAT_118160a0;
     DAT_11816d38 = CONCAT44(DAT_118160a0._4_4_,(int)DAT_118160a0);
    }
   }
   else {
    DAT_1182daa4 = (int)DAT_11816090;
    DAT_11816d28 = CONCAT44(DAT_11816090._4_4_,(int)DAT_11816090);
   }
  }
  else {
   DAT_1182daa4 = (int)DAT_11816078;
   DAT_11816d10 = uVar3;
  }
 }
 return param_1;
}

/* @@ 0x11811204 sub_11811204 | 308B | ghidra | callers(1): dsp_main_loop */
void sub_11811204(uint param_1)
{
 undefined4 uVar1;
 undefined4 uVar2;
 undefined4 uVar3;
 undefined4 uVar4;
 undefined4 uVar5;
 uint uVar6;
 int iVar7;
 int iVar8;
 uVar6 = 0x66;
 *(undefined4 *)(pEDMA3CC_REGS + 0x1070) = 0x66;
 uVar5 = DAT_11817508;
 uVar4 = DAT_118174e8;
 uVar3 = DAT_118174c8;
 uVar2 = DAT_11817488;
 uVar1 = DAT_11817468;
 iVar8 = param_1 * 0x80;
 iVar7 = iVar8;
 if (DAT_1182dab0 == '\x01') {
  iVar7 = 0xc0;
  uVar6 = 0xffffc5e4;
 }
 if ((param_1 & 0xffff) == 0) {
  iVar7 = 0;
 }
 if (DAT_1182dab0 == '\x01') {
  iVar7 = (uVar6 & 0xffff | 0x11810000) + iVar7;
  c6000_sploopd(10,0);
  c6000_spmask(2);
  DAT_11817348 = (undefined4)*(undefined8 *)(&DAT_1181c4f0 + iVar8);
  c6000_spmask(0x10);
  DAT_11817368 = (undefined4)*(undefined8 *)(&DAT_1181c530 + iVar8);
  c6000_spmask(0x10);
  DAT_11817388 = (undefined4)((ulonglong)*(undefined8 *)(&DAT_1181c530 + iVar8) >> 0x20);
  c6000_spmask(0x10);
  DAT_118173a8 = (undefined4)((ulonglong)*(undefined8 *)(&DAT_1181c4f0 + iVar8) >> 0x20);
  c6000_spmask(2);
  c6000_spmask(10);
  c6000_spmask(2);
  c6000_spmask(0x20);
  *(undefined4 *)(iVar7 + 0x10) = DAT_118174a8;
  *(undefined4 *)(iVar7 + 0x6c) = uVar2;
  *(undefined4 *)(iVar7 + 0x70) = uVar3;
  *(undefined4 *)(iVar7 + 0x14) = uVar4;
  *(undefined4 *)(iVar7 + 0xc) = uVar1;
  c6000_spkernel(0x27);
  *(undefined4 *)(iVar7 + 0x74) = uVar5;
  sub_1180F498(&DAT_11817348,uVar4,CONCAT44(iVar7 + 0x80,uVar1),
        CONCAT44(0x1181734c,iVar8 + 0x1181c4f8),(float)(iVar7 + 0x1c));
 }
 return;
}
/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */
/* 0x11811204-0x1181127C: C above is right here: clears the EDMA flags (ICR = 0x66), returns if byte_1182DAB0 != 1. */
*(uint32_t *)(pEDMA3CC_REGS + 0x1070) = 0x66;
if (*(int8_t *)0x1182DAB0 != 1)
  return;
/* 0x11811280-0x11811328: SPLOOPD ii = 10, ILC = 7, so 8 passes; body 27 cycles, no overlap with the call after it.
 Registers: B6 / B17 = receive buffer, B23:B22 and B5:B4 = its data (IDA prints B6 for B22 at 0x1181129A and
 A1 for A17 at 0x11811298, high register set), B7, B20, B19, B18 = the four inputs of the frame,
 A16 = output arrays (pre-increment), A8, A9, B16, B9, B8, A7 = transmit buffer.
 Old-value reads: A3 is first the pointer &out3[i] (0x118112EC), used by the loads 0x118112F0-0x11811300, and after that the
 value of out1[i] loaded at 0x118112E8, stored at 0x11811308.
 Wrong above: only the first of the 8 passes is shown. */
uint32_t *rx  = (uint32_t *)(0x1181C4F0 + buffer * 0x80);
uint32_t *tx  = (uint32_t *)(0x1181C5F0 + ((buffer & 0xFFFF) ? 0xC0 : 0));
uint32_t *in  = (uint32_t *)0x11817348;         /* frame + 0 */
uint32_t *out = (uint32_t *)0x11817468;         /* frame + 0x120 */
for (i = 0; i < 8; i++) {
  in[i]      = rx[2 * i];                     /* +0x00: serializer A left */
  in[i + 8]  = rx[2 * i + 16];                /* +0x20: serializer B left */
  in[i + 16] = rx[2 * i + 17];                /* +0x40: serializer B right */
  in[i + 24] = rx[2 * i + 1];                 /* +0x60: serializer A right */
  tx[3 * i]      = out[i];                    /* +0x120 */
  tx[3 * i + 1]  = out[i + 16];               /* +0x160 */
  tx[3 * i + 2]  = out[i + 32];               /* +0x1A0 */
  tx[3 * i + 24] = out[i + 8];                /* +0x140 */
  tx[3 * i + 25] = out[i + 24];               /* +0x180 */
  tx[3 * i + 26] = out[i + 40];               /* +0x1C0 */
}
audio_frame_process((void *)0x11817348);        /* 0x1180F498; A4 is the only argument */
return;

/* @@ 0x11811338 sub_11811338 | 76B | ghidra | callers(0):  */
uint sub_11811338(uint param_1)
{
 bool bVar1;
 bool bVar2;
 uint uVar3;
 int iVar4;
 uint uVar5;
 int iVar6;
 iVar6 = *(int *)(param_1 + 0xc);
 iVar4 = *(int *)(param_1 + 8);
 if (iVar4 <= iVar6) {
  *(undefined1 *)(param_1 + 0x19) = 0;
 }
 else {
  *(undefined1 *)(param_1 + 0x19) = 1;
 }
 uVar3 = (uint)(iVar4 > iVar6);
 bVar2 = iVar4 < iVar6 + *(int *)(param_1 + 4);
 if (bVar2) {
  iVar4 = 1;
  *(undefined1 *)(param_1 + 0x18) = 1;
 }
 bVar1 = iVar6 < iVar4;
 uVar5 = uVar3;
 if (bVar2 || bVar1) {
  iVar4 = 0;
  uVar5 = param_1;
 }
 if (bVar2 || bVar1) {
  *(char *)(uVar5 + 0x18) = (char)iVar4;
  uVar5 = uVar3;
 }
 return uVar5;
}

/* @@ 0x11811384 sub_11811384 | 36B | ghidra | callers(0):  */
void sub_11811384(uint param_1)
{
 (*(code *)(&PTR_sub_118093A4_11816898)[param_1 >> 0x18])();
 return;
}

