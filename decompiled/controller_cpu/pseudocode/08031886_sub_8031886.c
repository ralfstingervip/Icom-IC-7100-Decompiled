// Function: sub_8031886 @ 0x08031886
__int16 *sub_8031886()
{
  char v1; // [sp+0h] [bp-60h] BYREF
  char v2; // [sp+1h] [bp-5Fh]
  char v3; // [sp+2h] [bp-5Eh]
  char v4; // [sp+3h] [bp-5Dh]
  _WORD v5[6]; // [sp+4h] [bp-5Ch] BYREF
  int v6; // [sp+10h] [bp-50h] BYREF
  char v7; // [sp+14h] [bp-4Ch]
  char v8; // [sp+15h] [bp-4Bh]
  int v9; // [sp+18h] [bp-48h]
  int v10; // [sp+1Ch] [bp-44h]
  char v11; // [sp+20h] [bp-40h]
  _DWORD v12[15]; // [sp+24h] [bp-3Ch] BYREF

  sub_8001C32(0);
  sub_8001CCA(1, 1);
  sub_8001CDC(512, 1);
  sub_8001CEE(8, 1);
  sub_8033670(&unk_40020008);
  v12[0] = &unk_4001244C;
  v12[1] = &word_20001E14;
  v12[2] = 0;
  v12[3] = 7;
  v12[4] = 0;
  v12[5] = 128;
  v12[6] = 256;
  v12[7] = 1024;
  v12[8] = 32;
  v12[9] = 0x2000;
  v12[10] = 0;
  sub_8033740(&unk_40020008, v12);
  sub_8033776(&unk_40020008, 1);
  v6 = 0;
  v7 = 1;
  v8 = 0;
  v9 = 917504;
  v10 = 0;
  v11 = 7;
  sub_80337C8(&ADC1_SR, &v6);
  sub_803389C(&ADC1_SR, 0, 1, 6);
  sub_803389C(&ADC1_SR, 1, 2, 6);
  sub_803389C(&ADC1_SR, 2, 3, 6);
  sub_803389C(&ADC1_SR, 3, 4, 6);
  sub_803389C(&ADC1_SR, 7, 5, 6);
  sub_803389C(&ADC1_SR, 8, 6, 6);
  sub_803389C(&ADC1_SR, 9, 7, 6);
  sub_803387A(&ADC1_SR, 7);
  sub_803388A(&ADC1_SR, 1);
  sub_8033808(&ADC1_SR, 1);
  v1 = 18;
  v2 = 1;
  v3 = 1;
  v4 = 1;
  sub_8033924(&v1);
  sub_803382E(&ADC1_SR, 544, 1);
  sub_803060C((int)byte_20001E04, 7, 1u);
  sub_8033840(&ADC1_SR);
  while ( sub_803384A(&ADC1_SR) )
    ;
  sub_8033852(&ADC1_SR);
  while ( sub_803385C(&ADC1_SR) )
    ;
  sub_803381A(&ADC1_SR, 1);
  byte_20001E0E = 0;
  sub_8033868(&ADC1_SR, 1);
  sub_8001E90(TIM5_CR1);
  sub_80022AE((int)v5);
  v5[2] = 153;
  v5[0] = 31;
  sub_800203C(TIM5_CR1, (int)v5);
  v1 = 50;
  v2 = 1;
  v3 = 1;
  v4 = 1;
  sub_8033924(&v1);
  sub_80022D4((int)TIM5_CR1, 1, 1);
  return sub_80022C0((__int16 *)TIM5_CR1, 1);
}

