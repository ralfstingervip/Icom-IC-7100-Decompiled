/* @@ 0xFFF715D5 sub_FFF715D5 | 52B | ghidra | callers(7): sub_FFF712B7, sub_FFF71349, sub_FFF71378, sub_FFF71491, sub_FFF714F7 */
undefined4 sub_FFF715D5(void)
{
 int iVar1;
 undefined2 *puVar2;
 puVar2 = &DAT_0000c350;
 do {
  iVar1 = sub_FFF706AD(1,0xff);
  if (-1 < iVar1) {
   return 0;
  }
  sub_FFF70372(0x19);
  puVar2 = (undefined2 *)((int)puVar2 + -1);
 } while (puVar2 != (undefined2 *)0x0);
 sub_FFF70245();
 return 0xfffffffe;
}

/* @@ 0xFFF71609 sub_FFF71609 | 116B | ghidra | callers(2): sub_FFF71441, sub_FFF71556 */
int sub_FFF71609(void)
{
 int iVar1;
 short sVar2;
 byte local_8 [4];
 local_8[0] = 0;
 sVar2 = 10;
 do {
  sub_FFF70636(1,local_8);
  local_8[0] = local_8[0] & 0x1f;
  if (local_8[0] == 5) break;
  if (local_8[0] == 0xb) {
   sub_FFF70245();
   return -3;
  }
  if (local_8[0] == 0xd) goto LAB_fff71663;
  sVar2 = sVar2 + -1;
 } while (sVar2 != 0);
 if (sVar2 != 0) {
  iVar1 = sub_FFF715D5();
  if (iVar1 < 0) {
   sub_FFF70245();
   return iVar1;
  }
  return 0;
 }
LAB_fff71663:
 sub_FFF70245();
 return -2;
}

/* @@ 0xFFF7167D sub_FFF7167D | 47B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF7167D(void)
{
 bool bVar1;
 sub_FFF70377();
 sub_FFF70E79();
 sub_FFF7038A();
 bVar1 = false;
 while (!bVar1) {
  sub_FFF703CC();
  sub_FFF70E8D(0);
  bVar1 = true;
 }
 return;
}

/* @@ 0xFFF716AC sub_FFF716AC | 99B | ghidra | callers(1): sub_FFF79AF7 */
int sub_FFF716AC(char param_1)
{
 int iVar1;
 if (param_1 != '\0') {
  sub_FFF70245();
  return -1;
 }
 sub_FFF70E8D(0);
 sub_FFF703B7();
 iVar1 = sub_FFF70EF6(0);
 if (iVar1 < 0) {
  sub_FFF70E79();
  sub_FFF703B7();
  sub_FFF70E8D(0);
  sub_FFF70245();
  return iVar1;
 }
 sub_FFF70E79();
 sub_FFF703B7();
 return 0;
}

/* @@ 0xFFF7170F sub_FFF7170F | 51B | ghidra | callers(1): sub_FFF79C3D */
undefined4 sub_FFF7170F(char param_1)
{
 if (param_1 == '\0') {
  sub_FFF70E79();
  sub_FFF703CC();
  sub_FFF70E8D(0);
  return 0;
 }
 sub_FFF70245();
 return 0xffffffff;
}

/* @@ 0xFFF71742 sub_FFF71742 | 378B | ghidra | callers(3): sub_FFF60E76, sub_FFF79CFD, sub_FFF79DAF */
int sub_FFF71742(char param_1,int param_2,uint param_3,byte *param_4,undefined4 param_5)
{
 int iVar1;
 uint uVar2;
 int iVar3;
 uVar2 = param_3 & 0xffff;
 iVar3 = 0;
 if ((((param_1 != '\0') || (param_5._0_1_ != '\0')) || (param_4 == (byte *)0x0)) ||
  ((uVar2 == 0 || (_DAT_00002bcc + 1U < param_2 + uVar2)))) {
  sub_FFF70245();
  return -1;
 }
 if (DAT_00012bb1 == '\0') {
  sub_FFF70245();
  return -7;
 }
 sub_FFF703B7();
 iVar1 = sub_FFF711A1();
 if (iVar1 != -5) {
  if (iVar1 < 0) {
   sub_FFF70E79();
   sub_FFF703B7();
LAB_fff71871:
   sub_FFF70245();
  }
  else {
   while ((uVar2 != 0 && (iVar3 = sub_FFF71245(0,param_4), -1 < iVar3))) {
    uVar2 = uVar2 - 1 & 0xffff;
    param_4 = param_4 + 0x200;
   }
   iVar1 = sub_FFF712B7();
   if ((-1 < iVar1) && (-1 < iVar3)) goto LAB_fff7188a;
   sub_FFF70E79();
   sub_FFF703B7();
   sub_FFF70245();
   if (iVar3 < 0) {
    return iVar3;
   }
  }
  return iVar1;
 }
 for (; uVar2 != 0; uVar2 = uVar2 - 1 & 0xffff) {
  iVar1 = sub_FFF71302();
  if (iVar1 < 0) {
   sub_FFF70E79();
   sub_FFF703B7();
   goto LAB_fff71871;
  }
  iVar1 = sub_FFF71245(0,param_4);
  if (iVar1 < 0) {
   sub_FFF70E79();
   sub_FFF703B7();
   goto LAB_fff71871;
  }
  iVar1 = sub_FFF71349();
  if (iVar1 < 0) {
   sub_FFF70E79();
   sub_FFF703B7();
   goto LAB_fff71871;
  }
  param_4 = param_4 + 0x200;
 }
 sub_FFF70E79();
LAB_fff7188a:
 sub_FFF703B7();
 return 0;
}

/* @@ 0xFFF718BC sub_FFF718BC | 418B | ghidra | callers(1): sub_FFF79DEA */
int sub_FFF718BC(char param_1,int param_2,uint param_3,byte *param_4,undefined4 param_5)
{
 int iVar1;
 uint uVar2;
 int iVar3;
 uVar2 = param_3 & 0xffff;
 iVar3 = 0;
 if ((param_1 != '\0') ||
  ((((param_5._0_1_ != '\0' && (param_5._0_1_ != '\x02')) || (param_4 == (byte *)0x0)) ||
   ((uVar2 == 0 || (_DAT_00002bcc + 1U < param_2 + uVar2)))))) {
  sub_FFF70245();
  return -1;
 }
 if (DAT_00012bb1 == '\0') {
  sub_FFF70245();
  return -7;
 }
 if ((DAT_00012bb2 != '\0') && (param_5._0_1_ != '\x02')) {
  sub_FFF70245();
  return -4;
 }
 sub_FFF703B7();
 iVar1 = sub_FFF71378();
 if (iVar1 != -5) {
  if (iVar1 < 0) {
   sub_FFF70E79();
   sub_FFF703B7();
LAB_fff71a1a:
   sub_FFF70245();
  }
  else {
   while ((uVar2 != 0 && (iVar3 = sub_FFF71441(param_4), -1 < iVar3))) {
    uVar2 = uVar2 - 1 & 0xffff;
    param_4 = param_4 + 0x200;
   }
   iVar1 = sub_FFF71491();
   if ((-1 < iVar1) && (-1 < iVar3)) goto LAB_fff71a33;
   sub_FFF70E79();
   sub_FFF703B7();
   sub_FFF70245();
   if (iVar3 < 0) {
    return iVar3;
   }
  }
  return iVar1;
 }
 for (; uVar2 != 0; uVar2 = uVar2 - 1 & 0xffff) {
  iVar1 = sub_FFF714F7();
  if (iVar1 < 0) {
   sub_FFF70E79();
   sub_FFF703B7();
   goto LAB_fff71a1a;
  }
  iVar1 = sub_FFF71556(param_4);
  if (iVar1 < 0) {
   sub_FFF70E79();
   sub_FFF703B7();
   goto LAB_fff71a1a;
  }
  iVar1 = sub_FFF715A6();
  if (iVar1 < 0) {
   sub_FFF70E79();
   sub_FFF703B7();
   goto LAB_fff71a1a;
  }
  param_4 = param_4 + 0x200;
 }
 sub_FFF70E79();
LAB_fff71a33:
 sub_FFF703B7();
 return 0;
}

/* @@ 0xFFF71A5E sub_FFF71A5E | 47B | ghidra | callers(4): sub_FFF79C3D, sub_FFF79CED, sub_FFF79DAF, sub_FFF79DEA */
undefined4 sub_FFF71A5E(char param_1,int param_2)
{
 bool bVar1;
 if ((param_1 == '\0') && (param_2 != 0)) {
  bVar1 = sub_FFF703DB();
  *(bool *)param_2 = bVar1;
  return 0;
 }
 sub_FFF70245();
 return 0xffffffff;
}

/* @@ 0xFFF71A8D sub_FFF71A8D | 81B | ghidra | callers(1): sub_FFF79AF7 */
undefined4 sub_FFF71A8D(char param_1,undefined1 *param_2)
{
 undefined1 uVar1;
 if ((param_1 == '\0') && (param_2 != (undefined1 *)0x0)) {
  *param_2 = DAT_00012bb1;
  uVar1 = sub_FFF70FAF(0);
  param_2[1] = uVar1;
  *(undefined4 *)(param_2 + 4) = _DAT_00002bc8;
  *(undefined4 *)(param_2 + 8) = _DAT_00002bcc;
  return 0;
 }
 sub_FFF70245();
 return 0xffffffff;
}

/* @@ 0xFFF71ADE sub_FFF71ADE | 80B | ghidra | callers(2): sub_FFF71B73, sub_FFF71CE0 */
uint sub_FFF71ADE(uint param_1,int param_2,int param_3,int param_4,int param_5)
{
 uint uVar1;
 int iVar2;
 uint uVar3;
 int iVar4;
 ushort *puVar5;
 iVar4 = param_5 + -1;
 while( true ) {
  while( true ) {
   if (iVar4 < param_4) {
    return 0;
   }
   iVar2 = (param_4 + iVar4) / 2;
   puVar5 = (ushort *)(iVar2 * 4 + param_2);
   uVar1 = (uint)*puVar5;
   if (param_3 == 0) {
    uVar3 = 1;
   }
   else {
    uVar3 = (uint)*(byte *)(param_3 + iVar2);
   }
   if (uVar1 <= param_1) break;
   iVar4 = iVar2 + -1;
  }
  if (param_1 < uVar1 + uVar3) break;
  param_4 = iVar2 + 1;
 }
 uVar3 = (uint)puVar5[1];
 if (uVar3 == 0) {
  return 0;
 }
 return (param_1 + uVar3) - uVar1 & 0xffff;
}

/* @@ 0xFFF71B2E sub_FFF71B2E | 60B | ghidra | callers(1): sub_FFF71B73 */
undefined4 sub_FFF71B2E(uint param_1,int param_2,ushort *param_3,int param_4,uint *param_5)
{
 uint uVar1;
 *param_5 = param_1;
 for (; (param_3[1] != 0 && (*param_3 <= param_1)); param_3 = param_3 + 3) {
  if (param_1 < (uint)*param_3 + (uint)param_3[1]) {
   return 0xffffffff;
  }
  param_4 = param_4 - (uint)param_3[2];
 }
 uVar1 = (uint)*(ushort *)(param_2 + param_4 * 2);
 if (uVar1 == 0) {
  return 0xffffffff;
 }
 *param_5 = uVar1;
 return 2;
}

/* @@ 0xFFF71B6A sub_FFF71B6A | 9B | ghidra | callers(1): sub_FFF7A5BE */
undefined4 sub_FFF71B6A(byte *param_1)
{
 undefined4 uVar1;
 uint uStack_4;
 uVar1 = sub_FFF71B73(param_1,&uStack_4);
 return uVar1;
}

/* @@ 0xFFF71B73 sub_FFF71B73 | 365B | ghidra | callers(3): sub_FFF6505E, sub_FFF71B6A, sub_FFF7A5C2 */
undefined4 sub_FFF71B73(byte *param_1,uint *param_2)
{
 uint uVar1;
 byte bVar2;
 byte *pbVar3;
 undefined *puVar4;
 uint uVar5;
 undefined4 uVar6;
 undefined **ppuVar7;
 ushort *puVar8;
 undefined *puVar9;
 int iVar10;
 bVar2 = *param_1;
 uVar5 = (uint)bVar2;
 pbVar3 = param_1 + 1;
 if (uVar5 == 0) {
  *param_2 = 0;
  return 0;
 }
 if (uVar5 < 0x80) {
  *param_2 = uVar5;
 }
 else {
  if ((uVar5 < 0xa1) || (0xdf < uVar5)) {
   if ((uVar5 < 0x81) || (0x9f < uVar5)) {
    if ((0xdf < uVar5) && (uVar5 < 0xeb)) {
     uVar1 = (uint)*pbVar3;
     puVar4 = (undefined *)(uint)CONCAT11(bVar2,*pbVar3);
     if ((uVar1 < 0x40) || (0x7e < uVar1)) {
      if (uVar1 < 0x80) {
       return 0xffffffff;
      }
      if (0xfc < uVar1) {
       return 0xffffffff;
      }
      puVar9 = &UNK_ffff9220 + uVar5 * 0x7d + uVar1;
      ppuVar7 = (undefined **)&DAT_fff8fdf0;
      puVar8 = (ushort *)&DAT_fff8fde4;
     }
     else {
      puVar9 = (undefined *)(uVar5 * 0x3f + uVar1 + -0x3760);
      ppuVar7 = (undefined **)&DAT_fff8f87a;
      puVar8 = (ushort *)&DAT_fff8f874;
     }
     goto LAB_fff71c88;
    }
    if (((0xef < uVar5) && (uVar5 < 0xfa)) &&
     (((uVar1 = (uint)*pbVar3, 0x3f < uVar1 && (uVar1 < 0x7f)) ||
      ((0x7f < uVar1 && (uVar1 < 0xfd)))))) {
     iVar10 = uVar1 - 0x41;
     if (uVar1 < 0x80) {
      iVar10 = uVar1 - 0x40;
     }
     *param_2 = (uint)(&DAT_00002fc0 + iVar10 + uVar5 * 0xbc);
     return 2;
    }
   }
   else {
    uVar1 = (uint)*pbVar3;
    puVar4 = (undefined *)(uint)CONCAT11(bVar2,*pbVar3);
    if ((puVar4 < &DAT_00008240) || (&DAT_00008480 <= puVar4)) {
     if ((uVar1 < 0x40) || (0x7e < uVar1)) {
      if (uVar1 < 0x80) {
       return 0xffffffff;
      }
      if (0xfc < uVar1) {
       return 0xffffffff;
      }
      puVar9 = &UNK_ffffc083 + uVar5 * 0x7d + uVar1;
      ppuVar7 = &PTR_DAT_fff8e008;
      puVar8 = (ushort *)&LAB_fff8dfea;
     }
     else {
      puVar9 = (undefined *)(uVar5 * 0x3f + uVar1 + -0x1fff);
      ppuVar7 = (undefined **)&DAT_fff8d41a;
      puVar8 = (ushort *)&DAT_fff8d408;
     }
LAB_fff71c88:
     uVar6 = sub_FFF71B2E((uint)puVar4,(int)ppuVar7,puVar8,(int)puVar9,param_2);
     return uVar6;
    }
    uVar5 = sub_FFF71ADE((uint)puVar4,-0x72c38,-0x62c71,0,0x10);
    *param_2 = uVar5;
    if (uVar5 != 0) {
     return 2;
    }
   }
   return 0xffffffff;
  }
  *param_2 = (uint)(&DAT_0000fec0 + uVar5);
 }
 return 1;
}

/* @@ 0xFFF71CE0 sub_FFF71CE0 | 200B | ghidra | callers(1): sub_FFF7A5C6 */
undefined4 sub_FFF71CE0(char *param_1,undefined *param_2)
{
 uint uVar1;
 undefined *puVar2;
 char cVar4;
 undefined *puVar3;
 uint uVar5;
 if (param_2 < (undefined *)0x80) {
  if (param_2 == (undefined *)0x0) {
   return 0;
  }
  *param_1 = (char)param_2;
  return 1;
 }
 if (((undefined *)0xdfff < param_2) && (param_2 < &DAT_0000e758)) {
  uVar1 = (uint)(param_2 + -0xe000) % 0xbc;
  *param_1 = (char)((uint)(param_2 + -0xe000) / 0xbc) + -0x10;
  cVar4 = (char)uVar1;
  if (uVar1 < 0x3f) {
   cVar4 = cVar4 + '@';
  }
  else {
   cVar4 = cVar4 + 'A';
  }
  param_1[1] = cVar4;
  return 2;
 }
 uVar1 = (uint)(byte)(&DAT_fff9d3d9)[(uint)param_2 >> 8];
 if (uVar1 != 0) {
  uVar5 = (uint)*(ushort *)(&LAB_fff96e16 + (uVar1 - 1) * 2);
  if (uVar5 < 0x3a) {
   puVar3 = &DAT_fff9d39f;
   puVar2 = &DAT_fff907fe;
  }
  else {
   uVar5 = uVar5 - 0x3a;
   puVar3 = (undefined *)0x0;
   puVar2 = &DAT_fff908e6;
  }
  uVar1 = sub_FFF71ADE((uint)param_2,(int)puVar2,(int)puVar3,uVar5,
            (byte)(&UNK_fff9d4d8)[uVar1] + uVar5);
  if (uVar1 != 0) {
   cVar4 = (char)(uVar1 >> 8);
   *param_1 = cVar4;
   if (cVar4 == '\0') {
    *param_1 = (char)uVar1;
    return 1;
   }
   param_1[1] = (char)uVar1;
   return 2;
  }
 }
 return 0xffffffff;
}

/* @@ 0xFFF71DA8 sub_FFF71DA8 | 110B | ghidra | callers(4): sub_FFF71E5A, sub_FFF730B0, sub_FFF7420A, sub_FFF74EB4 | strings:  .$%'-_@~`!(){}^#&; +,;=[] */
void sub_FFF71DA8(void)
{
 byte bVar1;
 int iVar2;
 int iVar3;
 byte *pbVar4;
 byte *pbVar5;
 iVar3 = 0x1a;
 iVar2 = 0x1a;
 pbVar4 = &DAT_00012c38;
 do {
  *pbVar4 = *pbVar4 | 3;
  iVar2 = iVar2 + -1;
  pbVar4 = pbVar4 + 1;
 } while (iVar2 != 0);
 pbVar4 = &DAT_00012c18;
 do {
  *pbVar4 = *pbVar4 | 3;
  iVar3 = iVar3 + -1;
  pbVar4 = pbVar4 + 1;
 } while (iVar3 != 0);
 iVar2 = 10;
 pbVar4 = &DAT_00012c07;
 do {
  *pbVar4 = *pbVar4 | 3;
  iVar2 = iVar2 + -1;
  pbVar4 = pbVar4 + 1;
 } while (iVar2 != 0);
 pbVar4 = &DAT_fff9f638;
 while( true ) {
  bVar1 = *pbVar4;
  pbVar5 = &DAT_fff9f64b;
  if (bVar1 == 0) break;
  pbVar4 = pbVar4 + 1;
  (&DAT_00012bd7)[bVar1] = (&DAT_00012bd7)[bVar1] | 3;
 }
 for (; *pbVar5 != 0; pbVar5 = pbVar5 + 1) {
  (&DAT_00012bd7)[*pbVar5] = (&DAT_00012bd7)[*pbVar5] | 2;
 }
 DAT_00002bd4 = 1;
 return;
}

/* @@ 0xFFF71E16 sub_FFF71E16 | 68B | ghidra | callers(2): sub_FFF71E5A, sub_FFF730B0 */
undefined4 sub_FFF71E16(void)
{
 uint uVar1;
 undefined4 *puVar2;
 DAT_00012c57 = &DAT_00012c63;
 DAT_00012c5b = &DAT_00012c63;
 DAT_00012c5f = 0;
 puVar2 = &DAT_00012c63;
 for (uVar1 = 0; uVar1 < 0x11; uVar1 = uVar1 + 1) {
  puVar2[1] = uVar1 | 0x80000000;
  *puVar2 = 0xffffffff;
  puVar2[10] = puVar2 + 0xc;
  puVar2 = puVar2 + 0xc;
 }
 puVar2[-2] = 0;
 DAT_00002bd8 = &DAT_00012c57;
 return 0;
}

/* @@ 0xFFF71E5A sub_FFF71E5A | 40B | ghidra | callers(0):  */
undefined * sub_FFF71E5A(void)
{
 int iVar1;
 if (DAT_00002bd4 == 0) {
  sub_FFF71DA8();
 }
 if ((DAT_00002bd8 == 0) && (iVar1 = sub_FFF71E16(), iVar1 < 0)) {
  return &DAT_ffffb9fc;
 }
 return (undefined *)0x0;
}

/* @@ 0xFFF71E82 sub_FFF71E82 | 99B | ghidra | callers(2): sub_FFF71EE5, sub_FFF730B0 */
undefined * sub_FFF71E82(int param_1,short *param_2,int param_3)
{
 byte bVar1;
 byte *pbVar2;
 byte *pbVar3;
 uint uVar4;
 int iVar5;
 uint uVar6;
 byte bVar7;
 uint *puVar8;
 bVar1 = *(byte *)(param_2 + 2);
 bVar7 = bVar1 & 0xf;
 pbVar2 = (byte *)(param_1 + *param_2);
 puVar8 = (uint *)((uint)*(byte *)((int)param_2 + 5) + param_3);
 iVar5 = (int)param_2[1];
 if (bVar7 < 3) {
  if ((bVar1 & 0xf) != 0) {
   for (; 0 < iVar5; iVar5 = iVar5 + -1) {
    bVar1 = *pbVar2;
    pbVar2 = pbVar2 + 1;
    *(byte *)puVar8 = bVar1;
    puVar8 = (uint *)((int)puVar8 + 1);
   }
  }
 }
 else {
  uVar4 = 0;
  for (pbVar3 = pbVar2 + iVar5 + -1; pbVar2 <= pbVar3; pbVar3 = pbVar3 + -1) {
   uVar4 = uVar4 * 0x100 + (uint)*pbVar3;
  }
  if ((bVar1 & 0x10) != 0) {
   if (bVar7 == 4) {
    uVar6 = *puVar8;
   }
   else {
    uVar6 = (uint)*(ushort *)puVar8;
   }
   if (uVar6 != 0) {
    if (uVar4 == 0) {
     return (undefined *)0x0;
    }
    return &DAT_ffffb9fd;
   }
  }
  if (bVar7 == 4) {
   *puVar8 = uVar4;
  }
  else {
   *(ushort *)puVar8 = (ushort)uVar4;
  }
 }
 return (undefined *)0x0;
}

/* @@ 0xFFF71EE5 sub_FFF71EE5 | 36B | ghidra | callers(1): sub_FFF730B0 */
undefined * sub_FFF71EE5(int param_1,short *param_2,int param_3)
{
 undefined *puVar1;
 while ((puVar1 = (undefined *)0x0, -1 < *param_2 &&
    (puVar1 = sub_FFF71E82(param_1,param_2,param_3), puVar1 == (undefined *)0x0))) {
  param_2 = param_2 + 3;
 }
 return puVar1;
}

/* @@ 0xFFF71F09 sub_FFF71F09 | 76B | ghidra | callers(1): sub_FFF73486 */
void sub_FFF71F09(int param_1,short *param_2,int param_3)
{
 undefined1 *puVar1;
 uint *puVar2;
 int iVar3;
 byte bVar5;
 uint uVar4;
 do {
  if (*param_2 < 0) {
   return;
  }
  bVar5 = *(byte *)(param_2 + 2) & 0xf;
  puVar2 = (uint *)((uint)*(byte *)((int)param_2 + 5) + param_3);
  puVar1 = (undefined1 *)(*param_2 + param_1);
  if ((bVar5 == 1) || (bVar5 == 2)) {
   for (iVar3 = (int)param_2[1]; iVar3 != 0; iVar3 = iVar3 + -1) {
    *puVar1 = *(undefined1 *)puVar2;
    puVar1 = puVar1 + 1;
    puVar2 = (uint *)((int)puVar2 + 1);
   }
  }
  else {
   if (bVar5 == 3) {
    uVar4 = (uint)*(ushort *)puVar2;
   }
   else {
    if (bVar5 != 4) goto LAB_fff71f4a;
    uVar4 = *puVar2;
   }
   for (iVar3 = 0; iVar3 < param_2[1]; iVar3 = iVar3 + 1) {
    *puVar1 = (char)uVar4;
    uVar4 = uVar4 >> 8;
    puVar1 = puVar1 + 1;
   }
  }
LAB_fff71f4a:
  param_2 = param_2 + 3;
 } while( true );
}

/* @@ 0xFFF71F55 sub_FFF71F55 | 31B | ghidra | callers(1): sub_FFF730B0 */
int sub_FFF71F55(uint param_1)
{
 int iVar1;
 if (((param_1 - 1 & param_1) != 0) || (iVar1 = 0, param_1 == 0)) {
  return -1;
 }
 for (; (param_1 & 1) == 0; param_1 = param_1 >> 1) {
  iVar1 = iVar1 + 1;
 }
 return iVar1;
}

/* @@ 0xFFF71F74 sub_FFF71F74 | 101B | ghidra | callers(1): sub_FFF73FA3 */
void sub_FFF71F74(int *param_1,byte *param_2,undefined1 *param_3,int param_4)
{
 int iVar1;
 uint uVar2;
 byte local_c;
 byte local_b;
 byte local_a;
 byte local_9;
 byte local_8;
 short local_6;
 iVar1 = 0;
 if (param_3 != (undefined1 *)0x0) {
  iVar1 = (uint)CONCAT11(param_3[1],*param_3) * 2 + param_4;
 }
 local_c = (byte)iVar1 & 0x3f;
 local_b = (byte)(iVar1 >> 6) & 0x3f;
 local_a = (byte)(iVar1 >> 0xc) & 0x1f;
 uVar2 = (uint)CONCAT11(param_2[1],*param_2);
 local_9 = *param_2 & 0x1f;
 local_8 = (byte)((int)uVar2 >> 5) & 0xf;
 local_6 = (short)((int)uVar2 >> 9) + 0x7bc;
 iVar1 = sub_FFF7A9FF(&local_c);
 if (iVar1 == -1) {
  *param_1 = 0;
  return;
 }
 *param_1 = iVar1;
 return;
}

/* @@ 0xFFF71FD9 sub_FFF71FD9 | 141B | ghidra | callers(2): sub_FFF745AD, sub_FFF749EB */
void sub_FFF71FD9(byte *param_1,byte *param_2,char *param_3,int param_4,int param_5)
{
 byte bVar1;
 int iVar2;
 byte local_14;
 byte local_13;
 byte local_12;
 byte local_11;
 byte local_10;
 short local_e;
 if ((param_5 == 0) || ((*(ushort *)(param_5 + 4) & 0x1000) == 0)) {
  sub_FFF7AB17(param_4,(char *)&local_14);
  iVar2 = (local_10 & 0xf) << 5;
  *param_1 = (byte)iVar2 | local_11 & 0x1f;
  param_1[1] = (byte)((uint)iVar2 >> 8) | (byte)((uint)((local_e + -0x7bc) * 0x200) >> 8);
  if (param_2 != (byte *)0x0) {
   iVar2 = (local_13 & 0x3f) << 5;
   bVar1 = (byte)((int)(uint)local_14 >> 1);
   *param_2 = (byte)iVar2 | bVar1 & 0x1f;
   param_2[1] = (byte)(((local_12 & 0x1f) << 0xb) >> 8) | (byte)((uint)iVar2 >> 8);
   if (param_3 != (char *)0x0) {
    *param_3 = (bVar1 & 1) * 'd';
   }
  }
 }
 else {
  param_1[0] = 0;
  param_1[1] = 0;
  if ((param_2 != (byte *)0x0) && (param_2[0] = 0, param_2[1] = 0, param_3 != (char *)0x0)) {
   *param_3 = '\0';
   return;
  }
 }
 return;
}

/* @@ 0xFFF72066 sub_FFF72066 | 79B | ghidra | callers(14): sub_FFF720B5, sub_FFF72370, sub_FFF723E2, sub_FFF72CBC, sub_FFF7302B | strings: FAT: write failed on block 0x%x(dev 0x%x */
undefined * sub_FFF72066(int *param_1)
{
 undefined *puVar1;
 ushort uVar2;
 undefined *puVar3;
 puVar3 = (undefined *)0x0;
 if (*param_1 != 0) {
  uVar2 = *(ushort *)(*param_1 + 8) & 0x430;
  if ((uVar2 == 0x410) || (uVar2 == 0x420)) {
   puVar1 = sub_FFF77A28(param_1);
   puVar3 = (undefined *)0x0;
   if (puVar1 != (undefined *)param_1[2]) {
    sub_FFF7A5CA();
    puVar3 = &DAT_ffffb9ff;
   }
  }
  sub_FFF772ED(param_1);
 }
 return puVar3;
}

/* @@ 0xFFF720B5 sub_FFF720B5 | 100B | ghidra | callers(7): sub_FFF72119, sub_FFF7220D, sub_FFF72823, sub_FFF730B0, sub_FFF73486 */
undefined * sub_FFF720B5(int *param_1,uint param_2,uint param_3,int *param_4)
{
 int iVar1;
 undefined *puVar2;
 int iVar3;
 undefined *puVar4;
 if (*param_4 != 0) {
  if ((param_2 == param_4[3]) && (param_4[2] != 0)) {
   return (undefined *)0x0;
  }
  puVar4 = sub_FFF72066(param_4);
  if (puVar4 != (undefined *)0x0) {
   return puVar4;
  }
 }
 iVar1 = param_1[0x1e];
 if (param_3 == 1) {
  iVar3 = param_1[0x13] - (param_2 << (*(uint *)(iVar1 + 0x7c) & 0x1f));
  iVar1 = *(int *)(iVar1 + 0x8c);
  puVar4 = (undefined *)((uint)(iVar1 < iVar3) * iVar1 + (uint)(iVar1 >= iVar3) * iVar3);
 }
 else {
  puVar4 = *(undefined **)(iVar1 + 0x88);
 }
 puVar2 = sub_FFF77924(param_1,param_2,param_3,(int)puVar4,param_4);
 if (puVar2 == puVar4) {
  return (undefined *)0x0;
 }
 if ((int)puVar2 < 0) {
  return puVar2;
 }
 return &DAT_ffffb9fd;
}

/* @@ 0xFFF72119 sub_FFF72119 | 244B | ghidra | callers(2): sub_FFF723E2, sub_FFF72615 */
undefined * sub_FFF72119(int *param_1,byte *param_2,int *param_3,uint *param_4)
{
 int iVar1;
 byte bVar2;
 byte bVar3;
 undefined *puVar4;
 byte *pbVar5;
 int iVar6;
 byte *pbVar7;
 uint uVar8;
 uint uVar9;
 int local_30 [4];
 if (param_3 == (int *)0x0) {
  local_30[0] = 0;
  param_3 = local_30;
 }
 iVar1 = param_1[0x1e];
 if (((int)param_2 < 1) || (*(int *)(iVar1 + 0x50) <= (int)param_2)) {
  puVar4 = &DAT_ffffb9fd;
 }
 else {
  pbVar5 = (byte *)((int)param_2 << 2);
  if ((*(int *)(iVar1 + 0x70) != 3) &&
   (pbVar5 = (byte *)((int)param_2 << 1), *(int *)(iVar1 + 0x70) != 2)) {
   pbVar5 = param_2 + (int)param_2 / 2;
  }
  iVar6 = *(int *)(iVar1 + 0x94);
  uVar9 = (uint)(pbVar5 + iVar6) >> (*(uint *)(iVar1 + 0x7c) & 0x1f);
  puVar4 = sub_FFF720B5(param_1,uVar9,1,param_3);
  if (puVar4 == (undefined *)0x0) {
   uVar8 = (uint)(pbVar5 + iVar6) & *(int *)(iVar1 + 0x8c) - 1U;
   pbVar5 = (byte *)(param_3[1] + uVar8);
   if (*(int *)(iVar1 + 0x70) == 1) {
    bVar2 = *pbVar5;
    if ((int)(uVar8 + 1) < param_3[2]) {
     bVar3 = pbVar5[1];
    }
    else {
     puVar4 = sub_FFF720B5(param_1,uVar9 + 1,1,param_3);
     if (puVar4 != (undefined *)0x0) goto LAB_fff721f0;
     bVar3 = *(byte *)param_3[1];
    }
    uVar9 = (uint)(ushort)(CONCAT11(bVar3,bVar2) >> 4);
    if (((uint)param_2 & 1) == 0) {
     uVar9 = CONCAT11(bVar3,bVar2) & 0xfff;
    }
   }
   else {
    iVar6 = 1;
    if (*(int *)(iVar1 + 0x70) == 3) {
     iVar6 = 3;
    }
    uVar9 = 0;
    for (pbVar7 = pbVar5 + iVar6; pbVar5 <= pbVar7; pbVar7 = pbVar7 + -1) {
     uVar9 = uVar9 * 0x100 + (uint)*pbVar7;
    }
   }
   if ((param_3 == local_30) && (*param_3 != 0)) {
    sub_FFF772ED(param_3);
   }
   *param_4 = uVar9;
   return (undefined *)0x0;
  }
 }
LAB_fff721f0:
 if (*param_3 != 0) {
  sub_FFF772ED(param_3);
 }
 *param_4 = 0x7fffffff;
 return puVar4;
}

/* @@ 0xFFF7220D sub_FFF7220D | 355B | ghidra | callers(3): sub_FFF72370, sub_FFF72BE0, sub_FFF72F1A */
undefined * sub_FFF7220D(int *param_1,uint param_2,int *param_3,uint *param_4,int param_5)
{
 byte bVar1;
 undefined *puVar2;
 int iVar3;
 byte *pbVar4;
 ushort uVar8;
 int iVar5;
 byte *pbVar6;
 uint uVar7;
 uint uVar9;
 uint uVar10;
 byte *pbVar11;
 uint uVar12;
 uint uVar13;
 iVar5 = param_1[0x1e];
 if (((int)param_2 < 1) || (*(int *)(iVar5 + 0x50) <= (int)param_2)) {
  puVar2 = &DAT_ffffb9fd;
 }
 else {
  iVar3 = param_2 << 2;
  if ((*(int *)(iVar5 + 0x70) != 3) && (iVar3 = param_2 << 1, *(int *)(iVar5 + 0x70) != 2)) {
   iVar3 = param_2 + (int)param_2 / 2;
  }
  uVar10 = (param_5 * *(int *)(iVar5 + 0x20) + (uint)*(ushort *)(iVar5 + 0x12) <<
      (*(uint *)(iVar5 + 0x98) & 0x1f)) + iVar3;
  uVar13 = uVar10 >> (*(uint *)(iVar5 + 0x7c) & 0x1f);
  puVar2 = sub_FFF720B5(param_1,uVar13,1,param_3);
  if (puVar2 == (undefined *)0x0) {
   uVar10 = uVar10 & *(int *)(iVar5 + 0x8c) - 1U;
   pbVar11 = (byte *)(param_3[1] + uVar10);
   uVar9 = *param_4;
   sub_FFF77385(param_3);
   uVar8 = 0x420;
   if (param_2 != 1) {
    uVar8 = 0x400;
   }
   if (*(int *)(iVar5 + 0x70) == 1) {
    uVar7 = uVar9 << 4;
    uVar12 = param_2 & 1;
    if (uVar12 == 0) {
     uVar7 = uVar9 & 0xfff;
    }
    if ((int)(uVar10 + 1) < param_3[2]) {
     uVar10 = 0xf000;
     uVar13 = (uint)CONCAT11(pbVar11[1],*pbVar11);
     if (uVar12 != 0) {
      uVar10 = 0xf;
     }
     uVar7 = uVar7 | uVar10 & uVar13;
     *pbVar11 = (byte)uVar7;
     pbVar11[1] = (byte)(uVar7 >> 8);
    }
    else {
     bVar1 = *pbVar11;
     if (uVar12 != 0) {
      uVar7 = uVar7 | bVar1 & 0xf;
     }
     *pbVar11 = (byte)uVar7;
     sub_FFF773A0(param_3,(uint)uVar8);
     puVar2 = sub_FFF720B5(param_1,uVar13 + 1,1,param_3);
     if (puVar2 != (undefined *)0x0) goto LAB_fff7234e;
     sub_FFF77385(param_3);
     uVar13 = (uint)CONCAT11(*(undefined1 *)param_3[1],bVar1);
     if (uVar12 == 0) {
      uVar7 = uVar7 | uVar13 & 0xf000;
     }
     *(undefined1 *)param_3[1] = (char)(uVar7 >> 8);
    }
    uVar10 = uVar13 >> 4;
    if (uVar12 == 0) {
     uVar10 = uVar13 & 0xfff;
    }
   }
   else {
    if (*(int *)(iVar5 + 0x70) == 3) {
     iVar5 = 3;
    }
    else {
     iVar5 = 1;
    }
    uVar10 = 0;
    pbVar4 = pbVar11 + iVar5;
    for (pbVar6 = pbVar4; pbVar11 <= pbVar6; pbVar6 = pbVar6 + -1) {
     uVar10 = uVar10 * 0x100 + (uint)*pbVar6;
    }
    for (; pbVar11 <= pbVar4; pbVar11 = pbVar11 + 1) {
     *pbVar11 = (byte)uVar9;
     uVar9 = uVar9 >> 8;
    }
   }
   sub_FFF773A0(param_3,(uint)uVar8);
   *param_4 = uVar10;
   return (undefined *)0x0;
  }
 }
LAB_fff7234e:
 if (*param_3 != 0) {
  sub_FFF772ED(param_3);
 }
 return puVar2;
}

/* @@ 0xFFF72370 sub_FFF72370 | 114B | ghidra | callers(3): sub_FFF723E2, sub_FFF72BE0, sub_FFF72E94 */
undefined * sub_FFF72370(int *param_1,uint param_2,int *param_3,uint *param_4)
{
 int iVar1;
 uint uVar2;
 undefined *puVar3;
 int iVar4;
 undefined *puVar5;
 int local_30 [4];
 puVar5 = (undefined *)0x0;
 iVar1 = param_1[0x1e];
 if (param_3 == (int *)0x0) {
  local_30[0] = 0;
  param_3 = local_30;
 }
 if ((*(int *)(iVar1 + 0x70) == 3) && ((*(ushort *)(iVar1 + 0x1a) & 0x80) != 0)) {
  puVar5 = sub_FFF7220D(param_1,param_2,param_3,param_4,*(ushort *)(iVar1 + 0x1a) & 0xf);
 }
 else {
  uVar2 = *param_4;
  for (iVar4 = 0; iVar4 < (int)(uint)*(byte *)(iVar1 + 0xb); iVar4 = iVar4 + 1) {
   *param_4 = uVar2;
   puVar5 = sub_FFF7220D(param_1,param_2,param_3,param_4,iVar4);
   if (puVar5 != (undefined *)0x0) break;
  }
 }
 if ((param_3 == local_30) && (puVar3 = sub_FFF72066(param_3), puVar5 == (undefined *)0x0)) {
  puVar5 = puVar3;
 }
 return puVar5;
}

/* @@ 0xFFF723E2 sub_FFF723E2 | 172B | ghidra | callers(2): sub_FFF730B0, sub_FFF73486 */
undefined * sub_FFF723E2(int *param_1,int *param_2,int param_3)
{
 int iVar1;
 undefined *puVar2;
 uint local_14;
 iVar1 = param_1[0x1e];
 puVar2 = sub_FFF72119(param_1,(byte *)0x1,param_2,&local_14);
 if (puVar2 == (undefined *)0x0) {
  if (param_3 == 1) {
   if (*(int *)(iVar1 + 0x70) == 3) {
    if ((local_14 & 0x3ffffff) != 0x3ffffff) goto LAB_fff72444;
    if (((local_14 & 0x8000000) == 0) || ((local_14 & 0x4000000) == 0)) goto LAB_fff7243d;
    local_14 = local_14 & 0xf7ffffff;
   }
   else {
    if ((local_14 & 0x3fff) != 0x3fff) {
LAB_fff72444:
     return &DAT_ffffb9fd;
    }
    if (((local_14 & 0x8000) == 0) || ((local_14 & 0x4000) == 0)) {
LAB_fff7243d:
     return &DAT_ffffb9fb;
    }
    local_14 = local_14 & 0xffff7fff;
   }
  }
  else if (*(int *)(iVar1 + 0x70) == 3) {
   local_14 = 0xfffffff;
  }
  else {
   local_14 = 0xffff;
  }
  puVar2 = sub_FFF72370(param_1,1,param_2,&local_14);
  if (puVar2 == (undefined *)0x0) {
   puVar2 = sub_FFF72066(param_2);
  }
 }
 return puVar2;
}

/* @@ 0xFFF7248E sub_FFF7248E | 32B | ghidra | callers(5): sub_FFF724C0, sub_FFF74196, sub_FFF7420A, sub_FFF74BA4, sub_FFF7572D */
undefined4 * sub_FFF7248E(undefined4 param_1)
{
 undefined4 *puVar1;
 puVar1 = *(undefined4 **)(DAT_00002bd8 + 4);
 if (puVar1 == (undefined4 *)0x0) {
  return (undefined4 *)0x0;
 }
 *(undefined4 *)(DAT_00002bd8 + 4) = puVar1[10];
 *puVar1 = param_1;
 puVar1[0xb] = 0;
 puVar1[10] = 0;
 return puVar1;
}

/* @@ 0xFFF724AE sub_FFF724AE | 18B | ghidra | callers(3): sub_FFF7420A, sub_FFF746A5, sub_FFF74EB4 */
void sub_FFF724AE(undefined4 *param_1)
{
 int iVar1;
 iVar1 = DAT_00002bd8;
 *param_1 = 0xffffffff;
 param_1[10] = *(undefined4 *)(iVar1 + 4);
 *(undefined4 **)(iVar1 + 4) = param_1;
 return;
}

/* @@ 0xFFF724C0 sub_FFF724C0 | 102B | ghidra | callers(3): sub_FFF7420A, sub_FFF74EB4, sub_FFF7572D */
int sub_FFF724C0(int param_1,int param_2,int param_3,undefined4 *param_4)
{
 int iVar1;
 int *piVar2;
 iVar1 = DAT_00002bd8;
 piVar2 = *(int **)(DAT_00002bd8 + 8);
 do {
  if (piVar2 == (int *)0x0) {
   if (param_4 != (undefined4 *)0x0) {
    piVar2 = sub_FFF7248E(param_1);
    *param_4 = piVar2;
    if (piVar2 != (int *)0x0) {
     piVar2[2] = param_2;
     piVar2[5] = param_3;
     piVar2[0xb] = 0;
     piVar2[10] = *(int *)(iVar1 + 8);
     *(int **)(iVar1 + 8) = piVar2;
     if (piVar2[10] != 0) {
      *(int **)(piVar2[10] + 0x2c) = piVar2;
     }
LAB_fff72518:
     return piVar2[1];
    }
   }
   return 0x7fffffff;
  }
  if (((param_1 == *piVar2) && (param_2 == piVar2[2])) && (param_3 == piVar2[5])) {
   if (param_4 != (undefined4 *)0x0) {
    *param_4 = 0;
   }
   goto LAB_fff72518;
  }
  piVar2 = (int *)piVar2[10];
 } while( true );
}

/* @@ 0xFFF72526 sub_FFF72526 | 36B | ghidra | callers(4): sub_FFF7254A, sub_FFF7420A, sub_FFF746A5, sub_FFF74EB4 */
void sub_FFF72526(int param_1)
{
 int iVar1;
 undefined4 uVar2;
 int iVar3;
 iVar1 = DAT_00002bd8;
 iVar3 = *(int *)(param_1 + 0x2c);
 if (*(int *)(param_1 + 0x28) == 0) {
  uVar2 = 0;
 }
 else {
  *(int *)(*(int *)(param_1 + 0x28) + 0x2c) = iVar3;
  uVar2 = *(undefined4 *)(param_1 + 0x28);
  iVar3 = *(int *)(param_1 + 0x2c);
 }
 if (iVar3 == 0) {
  *(undefined4 *)(iVar1 + 8) = uVar2;
 }
 else {
  *(undefined4 *)(iVar3 + 0x28) = uVar2;
 }
 *(undefined4 *)(param_1 + 0x28) = 0;
 *(undefined4 *)(param_1 + 0x2c) = 0;
 return;
}

/* @@ 0xFFF7254A sub_FFF7254A | 94B | ghidra | callers(1): sub_FFF72CBC */
undefined * sub_FFF7254A(int param_1,uint param_2)
{
 int iVar1;
 undefined *puVar2;
 iVar1 = *(int *)(param_1 + 0x38);
 sub_FFF72526(iVar1);
 sub_FFF7788A(param_1,param_2);
 sub_FFF7A5B1((int *)(param_1 + 0x1c));
 *(undefined4 *)(param_1 + 0x20) = *(undefined4 *)(param_1 + 0x1c);
 *(ushort *)(param_1 + 2) = *(ushort *)(param_1 + 2) | 0xe;
 sub_FFF7741B(param_1);
 iVar1 = sub_FFF7742C(*(int **)(param_1 + 0x34),*(uint *)(iVar1 + 8));
 sub_FFF773E7(param_1);
 puVar2 = sub_FFF745AD(param_1,(undefined4 *)0x0);
 if (iVar1 == 0) {
  sub_FFF77464(*(int *)(param_1 + 0x34));
 }
 else {
  sub_FFF77628(iVar1,2);
 }
 return puVar2;
}

/* @@ 0xFFF725A8 sub_FFF725A8 | 109B | ghidra | callers(3): sub_FFF736DD, sub_FFF738C0, sub_FFF7563D */
undefined * sub_FFF725A8(int param_1)
{
 uint uVar1;
 int iVar2;
 int iVar3;
 undefined *puVar4;
 iVar2 = DAT_00002bd8;
 iVar3 = *(int *)(param_1 + 0x38);
 uVar1 = *(uint *)(iVar3 + 4);
 *(undefined4 *)(iVar3 + 0x2c) = 0;
 *(undefined4 *)(iVar3 + 0x28) = *(undefined4 *)(iVar2 + 8);
 *(int *)(iVar2 + 8) = iVar3;
 if (*(int *)(iVar3 + 0x28) != 0) {
  *(int *)(*(int *)(iVar3 + 0x28) + 0x2c) = iVar3;
 }
 sub_FFF7788A(param_1,uVar1);
 sub_FFF7A5B1((int *)(param_1 + 0x1c));
 *(undefined4 *)(param_1 + 0x20) = *(undefined4 *)(param_1 + 0x1c);
 *(ushort *)(param_1 + 2) = *(ushort *)(param_1 + 2) | 0xe;
 sub_FFF7741B(param_1);
 iVar3 = sub_FFF7742C(*(int **)(param_1 + 0x34),*(uint *)(iVar3 + 8));
 sub_FFF773E7(param_1);
 puVar4 = sub_FFF745AD(param_1,(undefined4 *)0x0);
 if (iVar3 == 0) {
  sub_FFF77464(*(int *)(param_1 + 0x34));
 }
 else {
  sub_FFF77628(iVar3,2);
 }
 return puVar4;
}

/* @@ 0xFFF72615 sub_FFF72615 | 261B | ghidra | callers(1): sub_FFF7271A */
undefined * sub_FFF72615(int param_1,uint param_2,undefined4 param_3)
{
 int *piVar1;
 int iVar2;
 undefined *puVar3;
 uint uVar4;
 uint uVar5;
 int iVar6;
 int local_2c [4];
 byte *local_1c;
 piVar1 = *(int **)(param_1 + 0x34);
 iVar6 = *(int *)(param_1 + 0x2c);
 iVar2 = piVar1[0x1e];
 if ((iVar6 == 0) || (uVar5 = *(int *)(param_1 + 0x28) + iVar6, param_2 < uVar5)) {
  uVar5 = 0;
  local_1c = *(byte **)(param_1 + 0x10);
 }
 else {
  uVar5 = uVar5 - 1;
  local_1c = *(byte **)(*(int *)(param_1 + 0x30) + (iVar6 + -1) * 4);
 }
 local_2c[0] = 0;
 while ((uVar5 != param_2 && (local_1c != (byte *)0x7fffffff))) {
  puVar3 = sub_FFF72119(piVar1,local_1c,local_2c,(uint *)&local_1c);
  if (puVar3 != (undefined *)0x0) goto LAB_fff72697;
  if (local_1c < *(byte **)(iVar2 + 0x5c)) {
   if ((local_1c < (byte *)0x2) || (*(byte **)(iVar2 + 0x50) <= local_1c)) {
    puVar3 = &DAT_ffffb9fd;
LAB_fff72697:
    *(undefined4 *)(param_1 + 0x2c) = 0;
    *(undefined4 *)(param_1 + 0x28) = 0;
    if (local_2c[0] != 0) {
     sub_FFF772ED(local_2c);
    }
    return puVar3;
   }
   if (local_1c == *(byte **)(iVar2 + 0x60)) {
    puVar3 = &DAT_ffffb9ff;
    goto LAB_fff72697;
   }
  }
  else {
   local_1c = (byte *)0x7fffffff;
  }
  uVar5 = uVar5 + 1;
 }
 uVar4 = 4;
 **(undefined4 **)(param_1 + 0x30) = local_1c;
 *(uint *)(param_1 + 0x28) = uVar5;
 iVar6 = 3;
 do {
  if ((local_1c == (byte *)0x7fffffff) ||
   (puVar3 = sub_FFF72119(piVar1,local_1c,local_2c,(uint *)&local_1c),
   puVar3 != (undefined *)0x0)) {
LAB_fff72705:
   uVar4 = uVar4 >> 2;
   goto LAB_fff72707;
  }
  if (local_1c < *(byte **)(iVar2 + 0x5c)) {
   if (((local_1c < (byte *)0x2) || (*(byte **)(iVar2 + 0x50) <= local_1c)) ||
    (local_1c == *(byte **)(iVar2 + 0x60))) goto LAB_fff72705;
  }
  else {
   local_1c = (byte *)0x7fffffff;
  }
  *(byte **)(*(int *)(param_1 + 0x30) + uVar4) = local_1c;
  uVar4 = uVar4 + 4;
  iVar6 = iVar6 + -1;
 } while (iVar6 != 0);
 uVar4 = 4;
LAB_fff72707:
 *(uint *)(param_1 + 0x2c) = uVar4;
 if (local_2c[0] != 0) {
  sub_FFF772ED(local_2c);
 }
 return (undefined *)0x0;
}

/* @@ 0xFFF7271A sub_FFF7271A | 87B | ghidra | callers(5): sub_FFF72771, sub_FFF727D7, sub_FFF72CBC, sub_FFF7302B, sub_FFF7563D */
undefined * sub_FFF7271A(int param_1,uint param_2,uint *param_3)
{
 undefined *puVar1;
 uint uVar2;
 if ((*(uint *)(param_1 + 0x10) & 0x80000000) == 0) {
  if (param_2 == 0) {
   *param_3 = *(uint *)(param_1 + 0x10);
   return (undefined *)0x0;
  }
  *param_3 = 0x7fffffff;
  uVar2 = *(uint *)(param_1 + 0x28);
  if ((param_2 < uVar2) || (*(int *)(param_1 + 0x2c) + uVar2 <= param_2)) {
   puVar1 = sub_FFF72615(param_1,param_2,param_3);
   if (puVar1 != (undefined *)0x0) {
    return puVar1;
   }
   uVar2 = *(uint *)(param_1 + 0x28);
   if (*(int *)(param_1 + 0x2c) + uVar2 <= param_2) goto LAB_fff72763;
  }
  *param_3 = *(uint *)(*(int *)(param_1 + 0x30) + (param_2 - uVar2) * 4);
 }
 else {
LAB_fff72763:
  *param_3 = 0x7fffffff;
 }
 return (undefined *)0x0;
}

/* @@ 0xFFF72771 sub_FFF72771 | 102B | ghidra | callers(5): sub_FFF7355F, sub_FFF737F4, sub_FFF738C0, sub_FFF73E8F, sub_FFF748B9 */
undefined * sub_FFF72771(int param_1,uint param_2,uint *param_3)
{
 int iVar1;
 undefined *puVar2;
 uint local_10;
 iVar1 = *(int *)(*(int *)(param_1 + 0x34) + 0x78);
 if (*(int *)(param_1 + 0x10) == 0) {
  if (*(uint *)(iVar1 + 0x90) <= param_2) {
   param_2 = 0xffffffff;
  }
  *param_3 = param_2;
 }
 else {
  puVar2 = sub_FFF7271A(param_1,param_2 >> (*(uint *)(iVar1 + 0x80) & 0x1f),&local_10);
  if (puVar2 != (undefined *)0x0) {
   *param_3 = 0xffffffff;
   return puVar2;
  }
  if (local_10 == 0x7fffffff) {
   *param_3 = 0xffffffff;
  }
  else {
   *param_3 = (local_10 - 2 << (*(uint *)(iVar1 + 0x80) & 0x1f)) + *(int *)(iVar1 + 0x90) +
        (param_2 & (1 << (*(uint *)(iVar1 + 0x80) & 0x1f)) - 1U);
  }
 }
 return (undefined *)0x0;
}

/* @@ 0xFFF727D7 sub_FFF727D7 | 76B | ghidra | callers(2): sub_FFF755A8, sub_FFF7572D */
undefined * sub_FFF727D7(int param_1,int *param_2)
{
 int iVar1;
 undefined *puVar2;
 uint uVar3;
 uint local_14;
 iVar1 = *(int *)(param_1 + 0x34);
 if (*(int *)(param_1 + 0x10) == 0) {
  *param_2 = *(int *)(*(int *)(iVar1 + 0x78) + 0x90) << (*(byte *)(iVar1 + 0x46) & 0x1f);
  return (undefined *)0x0;
 }
 uVar3 = 0;
 while ((puVar2 = sub_FFF7271A(param_1,uVar3,&local_14), puVar2 == (undefined *)0x0 &&
    (local_14 != 0x7fffffff))) {
  uVar3 = uVar3 + 1;
 }
 *param_2 = uVar3 << (*(byte *)(iVar1 + 0x47) & 0x1f);
 return puVar2;
}

/* @@ 0xFFF72823 sub_FFF72823 | 957B | ghidra | callers(2): sub_FFF72CBC, sub_FFF730B0 */
/* WARNING: Type propagation algorithm not settling */
undefined * sub_FFF72823(int *param_1)
{
 uint uVar1;
 undefined *puVar2;
 undefined *puVar3;
 uint uVar4;
 int iVar5;
 int iVar6;
 int iVar7;
 undefined *puVar8;
 byte *pbVar9;
 byte *pbVar10;
 uint uVar11;
 uint uVar12;
 undefined *puVar13;
 int local_8c;
 int local_88;
 int local_84;
 byte *local_7c;
 int local_78;
 uint local_74;
 uint local_70;
 uint local_6c;
 uint local_68;
 int local_64;
 uint local_60;
 uint local_5c;
 uint local_58;
 byte *local_54;
 int *local_50;
 int local_4c;
 uint local_48;
 int local_44;
 undefined *local_40;
 byte local_3c;
 uint local_34;
 uint local_30;
 undefined *local_2c;
 uint local_28;
 int *local_24;
 iVar6 = param_1[0x1e];
 local_74 = 0;
 local_4c = 0;
 local_48 = 0;
 local_44 = 0;
 local_40 = (undefined *)0x0;
 if ((param_1[0x14] == 0) && ((*(uint *)(iVar6 + 0x4c) & 8) != 0)) {
  return (undefined *)0x0;
 }
 iVar7 = *(int *)(iVar6 + 0x70);
 uVar11 = *(uint *)(iVar6 + 0x98);
 local_3c = param_1[0x14] == -1;
 local_58 = *(uint *)(iVar6 + 0x50);
 local_68 = *(uint *)(iVar6 + 0x54);
 if (local_68 == 0xffffffff) {
  local_44 = 0x8000 >> (uVar11 & 0x1f);
  iVar5 = local_58 << 2;
  if ((iVar7 != 3) && (iVar5 = local_58 << 1, iVar7 != 2)) {
   iVar5 = (local_58 >> 1) + local_58;
  }
  local_48 = (iVar5 + *(int *)(iVar6 + 0x94) + (uint)*(ushort *)(iVar6 + 0x10)) - 1 >>
       (uVar11 & 0x1f);
 }
 if (local_68 == 0xffffffff) {
  local_68 = 2;
 }
 if ((local_68 < 2) || (local_58 <= local_68)) {
  local_68 = 2;
 }
 if (iVar7 == 1) {
  local_68 = local_68 & 0xfffffffe;
 }
 iVar5 = local_68 << 2;
 if ((iVar7 != 3) && (iVar5 = local_68 << 1, iVar7 != 2)) {
  iVar5 = (local_68 >> 1) + local_68;
 }
 local_34 = iVar5 + *(int *)(iVar6 + 0x94);
 local_30 = local_34 >> (*(uint *)(iVar6 + 0x7c) & 0x1f);
 local_34 = local_34 & *(int *)(iVar6 + 0x8c) - 1U;
 local_2c = (undefined *)(local_30 << (*(uint *)(iVar6 + 0x7c) - uVar11 & 0x1f));
 local_8c = 0;
 local_64 = iVar6;
 local_50 = param_1;
 puVar2 = sub_FFF720B5(param_1,local_30,1,&local_8c);
 if (puVar2 == (undefined *)0x0) {
  local_7c = (byte *)(local_34 + local_88);
  local_54 = (byte *)(local_88 + local_84);
  local_30 = local_30 + 1;
  local_34 = 0;
 }
 else {
  local_54 = (byte *)0x0;
  local_7c = (byte *)0x0;
 }
 *(undefined4 *)(iVar6 + 0x9c) = 0;
 *(undefined4 *)(iVar6 + 0xa0) = 0;
 local_6c = 0;
 if (param_1[0x14] == -1) {
  local_60 = *(uint *)(iVar6 + 0x50);
 }
 else {
  local_60 = 0x10;
 }
 local_70 = 2;
 local_5c = 2;
 local_78 = 0;
 do {
  local_24 = &local_8c;
  local_28 = (uint)local_3c;
  pbVar9 = local_7c;
  pbVar10 = local_54;
  puVar2 = local_40;
  uVar11 = local_30;
  uVar12 = local_34;
  puVar13 = local_2c;
  iVar6 = local_78;
  while( true ) {
   if (local_58 <= local_5c) {
    local_7c = pbVar9;
    local_78 = iVar6;
    local_54 = pbVar10;
    local_40 = puVar2;
    local_34 = uVar12;
    local_30 = uVar11;
    local_2c = puVar13;
    goto LAB_fff72b87;
   }
   if (pbVar10 <= pbVar9) {
    if (local_8c != 0) {
     sub_FFF772ED(&local_8c);
    }
    if (local_4c == 0) {
     puVar2 = sub_FFF720B5(local_50,uVar11,1,local_24);
     if ((local_28 != 0) && (DAT_0000dae6 != '\0')) {
      DAT_0000dae7 = 1;
      local_40 = &DAT_ffffb9ff;
      local_7c = pbVar9;
      local_78 = iVar6;
      local_54 = pbVar10;
      local_34 = uVar12;
      local_30 = uVar11;
      local_2c = puVar13;
      goto LAB_fff72bc3;
     }
     if ((int)puVar2 < 0) {
      local_7c = pbVar9;
      local_78 = iVar6;
      local_54 = pbVar10;
      local_40 = puVar2;
      local_34 = uVar12;
      local_30 = uVar11;
      local_2c = puVar13;
      goto LAB_fff72bc3;
     }
     pbVar10 = (byte *)(local_84 + local_88);
     uVar11 = uVar11 + 1;
     iVar7 = local_88;
    }
    else {
     iVar7 = local_48 - (int)puVar13;
     puVar8 = (undefined *)
         ((uint)(local_44 < iVar7) * local_44 + (uint)(local_44 >= iVar7) * iVar7);
     puVar3 = sub_FFF77B49(local_50,uVar11,local_4c,puVar8,1,1);
     if (puVar3 != puVar8) {
      local_40 = &DAT_ffffb9ff;
      local_7c = pbVar9;
      local_78 = iVar6;
      local_54 = pbVar10;
      local_34 = uVar12;
      local_30 = uVar11;
      local_2c = puVar13;
      goto LAB_fff72bc3;
     }
     pbVar10 = (byte *)(local_4c + ((int)puVar3 << (*(uint *)(local_64 + 0x98) & 0x1f)));
     uVar11 = uVar11 + ((int)puVar3 >>
              (*(int *)(local_64 + 0x7c) - *(uint *)(local_64 + 0x98) & 0x1f));
     puVar13 = puVar13 + (int)puVar3;
     iVar7 = local_4c;
    }
    pbVar9 = (byte *)(iVar7 + uVar12);
    uVar12 = 0;
   }
   if (*(int *)(local_64 + 0x70) != 1) {
    if (*(int *)(local_64 + 0x70) == 2) {
     uVar4 = (uint)CONCAT11(pbVar9[1],*pbVar9);
     local_7c = pbVar9 + 2;
     local_78 = iVar6;
    }
    else {
     local_70 = 4;
     uVar4 = (uint)pbVar9[3] << 0x18 | (uint)pbVar9[2] << 0x10 | (uint)pbVar9[1] << 8 |
         (uint)*pbVar9;
     local_7c = pbVar9 + 4;
     local_78 = iVar6;
    }
    goto LAB_fff72adc;
   }
   if (iVar6 != 0) break;
   local_74 = (uint)*pbVar9;
   pbVar9 = pbVar9 + 1;
   iVar6 = 1;
  }
  uVar1 = (uint)*pbVar9;
  local_7c = pbVar9 + 1;
  if (iVar6 == 1) {
   uVar4 = local_74 | (uVar1 & 0xf) << 8;
   local_70 = 0xf00;
   local_78 = 2;
   local_74 = uVar1;
  }
  else {
   uVar4 = local_74 >> 4 | uVar1 << 4;
   local_78 = 0;
  }
LAB_fff72adc:
  local_54 = pbVar10;
  local_40 = puVar2;
  local_34 = uVar12;
  local_30 = uVar11;
  local_2c = puVar13;
  if (uVar4 == 0) {
   if (local_6c < 0x10) {
    iVar6 = *(int *)(local_64 + 0x9c);
    local_70 = local_68;
    *(int *)(local_64 + 0x9c) = iVar6 + 1;
    *(uint *)(local_64 + 0xa8 + iVar6 * 4) = local_68;
   }
   local_6c = local_6c + 1;
   if (local_60 <= local_6c) {
LAB_fff72b87:
    iVar6 = *(int *)(local_64 + 0x9c);
    if (0xf < iVar6) {
     iVar6 = 0;
    }
    *(int *)(local_64 + 0xa4) = iVar6;
    if (local_58 <= local_5c) {
     *(byte *)(local_64 + 0x4f) = *(byte *)(local_64 + 0x4f) | 8;
     local_50[0x14] = local_6c;
     local_50[0x15] = local_6c;
    }
    uVar11 = 2;
    if (*(int *)(local_64 + 0x9c) != 0) {
     uVar11 = *(int *)(local_64 + 0xa4 + *(int *)(local_64 + 0x9c) * 4) + 1;
    }
    *(uint *)(local_64 + 0x54) = uVar11;
    if (local_58 <= uVar11) {
     *(undefined4 *)(local_64 + 0x54) = 2;
    }
LAB_fff72bc3:
    if (local_4c != 0) {
     sub_FFF7A897();
    }
    if (local_8c != 0) {
     sub_FFF772ED(&local_8c);
    }
    return local_40;
   }
  }
  local_5c = local_5c + 1;
  local_68 = local_68 + 1;
  if ((local_58 <= local_68) && (local_5c < local_58 - 1)) {
   local_54 = (byte *)0x0;
   local_7c = (byte *)0x0;
   local_68 = 2;
   if (*(int *)(local_64 + 0x70) == 3) {
    local_70 = 8;
   }
   else if (*(int *)(local_64 + 0x70) == 2) {
    local_70 = 4;
   }
   else {
    local_70 = 3;
   }
   local_78 = 0;
   uVar11 = *(int *)(local_64 + 0x94) + local_70;
   local_30 = uVar11 >> (*(uint *)(local_64 + 0x7c) & 0x1f);
   local_34 = uVar11 & *(int *)(local_64 + 0x8c) - 1U;
   local_2c = (undefined *)
        (local_30 << (*(uint *)(local_64 + 0x7c) - *(int *)(local_64 + 0x98) & 0x1f));
  }
 } while( true );
}

/* @@ 0xFFF72BE0 sub_FFF72BE0 | 220B | ghidra | callers(1): sub_FFF72CBC | strings: FAT: not free FAT%d 0x%x(dev 0x%x)
; FAT: not EOC FAT%d 0x%x(dev 0x%x)
; FAT: restore FAT 0x%x failed(value 0x%x, */
undefined * sub_FFF72BE0(int *param_1,uint param_2,uint param_3,int *param_4,int param_5)
{
 int iVar1;
 undefined *puVar2;
 undefined *puVar3;
 uint local_24;
 uint local_20;
 iVar1 = param_1[0x1e];
 local_24 = *(uint *)(iVar1 + 0x58);
 puVar2 = sub_FFF7220D(param_1,param_3,param_4,&local_24,param_5);
 if (puVar2 == (undefined *)0x0) {
  if (local_24 == 0) {
   if (param_2 == 0) {
    return (undefined *)0x0;
   }
   local_20 = param_3;
   puVar2 = sub_FFF7220D(param_1,param_2,param_4,&local_20,param_5);
   if (puVar2 == (undefined *)0x0) {
    if (local_20 == *(uint *)(iVar1 + 0x58)) {
     return (undefined *)0x0;
    }
    sub_FFF7A5CA();
    puVar3 = sub_FFF72370(param_1,param_2,param_4,&local_20);
    puVar2 = &DAT_ffffb9fd;
    if (puVar3 != (undefined *)0x0) {
     sub_FFF7A5CA();
    }
   }
  }
  else {
   sub_FFF7A5CA();
   puVar2 = &DAT_ffffb9fd;
  }
  puVar3 = sub_FFF72370(param_1,param_3,param_4,&local_24);
  if (puVar3 != (undefined *)0x0) {
   sub_FFF7A5CA();
  }
 }
 return puVar2;
}

/* @@ 0xFFF72CBC sub_FFF72CBC | 397B | ghidra | callers(4): sub_FFF73641, sub_FFF738C0, sub_FFF74874, sub_FFF74EB4 */
undefined * sub_FFF72CBC(int *param_1,int param_2,int param_3,int param_4,uint *param_5)
{
 int iVar1;
 uint uVar2;
 undefined *puVar3;
 undefined4 extraout_R2;
 undefined4 extraout_R2_00;
 undefined4 extraout_R2_01;
 undefined4 extraout_R2_02;
 undefined4 uVar4;
 undefined4 extraout_R2_03;
 uint *extraout_R3;
 uint *extraout_R3_00;
 uint *extraout_R3_01;
 uint *extraout_R3_02;
 uint *puVar5;
 uint *extraout_R3_03;
 int iVar6;
 uint uVar7;
 uint uVar8;
 undefined *puVar9;
 uint local_3c;
 int local_38 [4];
 int *local_28;
 int local_24;
 puVar9 = (undefined *)0x0;
 local_3c = 0;
 *param_5 = 0x7fffffff;
 local_28 = param_1;
 local_24 = param_4;
 if (param_3 == 0) {
  if ((param_2 != 0) && (uVar2 = *(uint *)(param_2 + 0x10), (uVar2 & 0x80000000) == 0)) {
   *param_5 = uVar2;
   puVar9 = (undefined *)0x1;
   param_3 = 1;
   local_3c = uVar2;
   if (param_4 < 2) {
    return (undefined *)0x1;
   }
  }
 }
 else {
  puVar3 = sub_FFF7271A(param_2,param_3 - 1,&local_3c);
  if (puVar3 != (undefined *)0x0) {
   return puVar3;
  }
  if (local_3c == 0x7fffffff) {
   return &DAT_ffffb9fd;
  }
 }
 puVar3 = (undefined *)0x0;
 local_38[0] = 0;
 iVar1 = local_28[0x1e];
 sub_FFF773BB((int)local_28);
 uVar4 = extraout_R2;
 puVar5 = extraout_R3;
 while( true ) {
  if ((local_24 <= (int)puVar9) ||
   ((*(int *)(iVar1 + 0x9c) < 1 &&
    (puVar3 = sub_FFF72823(local_28), uVar4 = extraout_R2_00, puVar5 = extraout_R3_00,
    (int)puVar3 < 0)))) goto LAB_fff72e2c;
  if (*(int *)(iVar1 + 0x9c) < 1) break;
  puVar5 = *(uint **)(iVar1 + 0xa0);
  uVar2 = *(uint *)(iVar1 + 0xa8 + (int)puVar5 * 4);
  if (puVar9 == (undefined *)0x0) {
   *param_5 = uVar2;
  }
  else if (uVar2 != local_3c + 1) goto LAB_fff72e2c;
  iVar6 = local_28[0x14];
  local_28[0x14] = iVar6 + -1;
  local_28[0x15] = iVar6 + -1;
  *(int *)(iVar1 + 0x9c) = *(int *)(iVar1 + 0x9c) + -1;
  iVar6 = *(int *)(iVar1 + 0xa0) + 1;
  *(int *)(iVar1 + 0xa0) = iVar6;
  if (0xf < iVar6) {
   *(undefined4 *)(iVar1 + 0xa0) = 0;
  }
  if ((*(int *)(iVar1 + 0x70) == 3) && ((*(ushort *)(iVar1 + 0x1a) & 0x80) != 0)) {
   uVar8 = *(ushort *)(iVar1 + 0x1a) & 0xf;
   uVar7 = 1;
   goto LAB_fff72db3;
  }
  uVar8 = 0;
  uVar7 = (uint)*(byte *)(iVar1 + 0xb);
  while (0 < (int)uVar7) {
LAB_fff72db3:
   uVar7 = uVar7 - 1;
   puVar3 = sub_FFF72BE0(local_28,local_3c,uVar2,local_38,uVar8);
   uVar8 = uVar8 + 1;
   uVar4 = extraout_R2_01;
   puVar5 = extraout_R3_01;
   if ((int)puVar3 < 0) goto LAB_fff72e2c;
  }
  if (param_2 != 0) {
   if ((*(uint *)(param_2 + 0x10) & 0x80000000) == 0) {
    uVar7 = *(uint *)(param_2 + 0x2c);
    if ((*(int *)(param_2 + 0x28) + uVar7 != param_3) || (3 < uVar7)) {
     *(undefined4 *)(param_2 + 0x2c) = 0;
     *(int *)(param_2 + 0x28) = param_3;
     uVar7 = *(uint *)(param_2 + 0x2c);
    }
    puVar5 = (uint *)(*(int *)(param_2 + 0x30) + uVar7 * 4);
    *(uint *)(param_2 + 0x2c) = uVar7 + 1;
    *puVar5 = uVar2;
   }
   else {
    sub_FFF773D6((int)local_28,uVar4,puVar5);
    puVar3 = sub_FFF7254A(param_2,uVar2);
    sub_FFF773BB((int)local_28);
    uVar4 = extraout_R2_02;
    puVar5 = extraout_R3_02;
    if ((int)puVar3 < 0) goto LAB_fff72e2c;
   }
  }
  param_3 = param_3 + 1;
  puVar9 = puVar9 + 1;
  local_3c = uVar2;
 }
 puVar3 = &DAT_ffffb9ef;
LAB_fff72e2c:
 if (local_38[0] != 0) {
  puVar3 = sub_FFF72066(local_38);
  uVar4 = extraout_R2_03;
  puVar5 = extraout_R3_03;
 }
 sub_FFF773D6((int)local_28,uVar4,puVar5);
 if (puVar9 == (undefined *)0x0) {
  puVar9 = puVar3;
 }
 return puVar9;
}

/* @@ 0xFFF72E49 sub_FFF72E49 | 75B | ghidra | callers(1): sub_FFF72F1A */
void sub_FFF72E49(int *param_1,int param_2)
{
 int iVar1;
 undefined *puVar2;
 uint uVar3;
 int iVar4;
 undefined4 *local_24 [4];
 iVar1 = param_1[0x1e];
 uVar3 = (param_2 + -2 << (*(uint *)(iVar1 + 0x80) & 0x1f)) + *(int *)(iVar1 + 0x90);
 iVar4 = 1 << (*(uint *)(iVar1 + 0x80) & 0x1f);
 while (0 < iVar4) {
  iVar4 = iVar4 + -1;
  puVar2 = sub_FFF7704D(param_1,uVar3,2,*(int *)(iVar1 + 0x88),local_24);
  uVar3 = uVar3 + 1;
  if (puVar2 == (undefined *)0x0) {
   *local_24[0] = 0xffffffff;
   sub_FFF772ED((int *)local_24);
  }
 }
 return;
}

/* @@ 0xFFF72E94 sub_FFF72E94 | 134B | ghidra | callers(1): sub_FFF74EB4 | strings: FAT: failed to free FAT 0x%x
(dev 0x%x)
 */
undefined * sub_FFF72E94(int *param_1,int *param_2,uint param_3,uint *param_4)
{
 int iVar1;
 int iVar2;
 undefined *puVar3;
 undefined4 extraout_R2;
 undefined4 extraout_R2_00;
 undefined4 uVar4;
 undefined4 extraout_R3;
 undefined4 extraout_R3_00;
 undefined4 uVar5;
 uint local_1c;
 if (param_2 == (int *)0x0) {
  sub_FFF773BB((int)param_1);
 }
 iVar2 = param_1[0x1e];
 local_1c = 0;
 puVar3 = sub_FFF72370(param_1,param_3,param_2,&local_1c);
 *param_4 = 0x7fffffff;
 if (puVar3 == (undefined *)0x0) {
  if (*(int *)(iVar2 + 0x9c) < 0x10) {
   *(int *)(iVar2 + 0x9c) = *(int *)(iVar2 + 0x9c) + 1;
   iVar1 = *(int *)(iVar2 + 0xa4);
   *(int *)(iVar2 + 0xa4) = iVar1 + 1;
   *(uint *)(iVar2 + 0xa8 + iVar1 * 4) = param_3;
   if (0xf < *(int *)(iVar2 + 0xa4)) {
    *(undefined4 *)(iVar2 + 0xa4) = 0;
   }
  }
  iVar2 = param_1[0x14];
  param_1[0x14] = iVar2 + 1;
  param_1[0x15] = iVar2 + 1;
  *param_4 = local_1c;
  uVar4 = extraout_R2;
  uVar5 = extraout_R3;
 }
 else {
  sub_FFF7A5CA();
  uVar4 = extraout_R2_00;
  uVar5 = extraout_R3_00;
 }
 if (param_2 == (int *)0x0) {
  sub_FFF773D6((int)param_1,uVar4,uVar5);
 }
 return puVar3;
}

/* @@ 0xFFF72F1A sub_FFF72F1A | 273B | ghidra | callers(1): sub_FFF7302B | strings: FAT: cannot set EOC for FAT%d 0x%x(blk%d; FAT: failed to free FAT%d 0x%x
(dev 0x%x; FAT: FAT%d 0x%x is not EOC(0x%x)(dev 0x% */
undefined *
sub_FFF72F1A(int param_1,uint param_2,int param_3,uint param_4,int param_5,int *param_6,int param_7)
{
 int *piVar1;
 int iVar2;
 int iVar3;
 undefined *puVar4;
 undefined *puVar5;
 uint local_24;
 puVar4 = (undefined *)0x0;
 local_24 = 0;
 piVar1 = *(int **)(param_1 + 0x34);
 puVar5 = (undefined *)0x0;
 iVar2 = piVar1[0x1e];
 if (param_4 != 0) {
  local_24 = *(uint *)(iVar2 + 0x58);
  puVar4 = sub_FFF7220D(piVar1,param_4,param_6,&local_24,param_7);
  if (puVar4 != (undefined *)0x0) {
   sub_FFF7A5CA();
  }
 }
 while( true ) {
  if ((*(uint *)(iVar2 + 0x5c) <= param_2) || (param_2 < 2)) goto LAB_fff73000;
  local_24 = 0;
  puVar5 = sub_FFF7220D(piVar1,param_2,param_6,&local_24,param_7);
  if (puVar5 != (undefined *)0x0) break;
  if (param_5 == 0) {
   if (*(int *)(iVar2 + 0x9c) < 0x10) {
    *(int *)(iVar2 + 0x9c) = *(int *)(iVar2 + 0x9c) + 1;
    iVar3 = *(int *)(iVar2 + 0xa4);
    *(int *)(iVar2 + 0xa4) = iVar3 + 1;
    *(uint *)(iVar2 + 0xa8 + iVar3 * 4) = param_2;
    if (0xf < *(int *)(iVar2 + 0xa4)) {
     *(undefined4 *)(iVar2 + 0xa4) = 0;
    }
   }
   iVar3 = piVar1[0x14];
   piVar1[0x14] = iVar3 + 1;
   piVar1[0x15] = iVar3 + 1;
   sub_FFF72E49(piVar1,param_2);
  }
  param_2 = local_24;
  if ((param_3 != 0) && (param_3 = param_3 + -1, param_3 == 0)) {
LAB_fff73000:
   if (param_2 != *(uint *)(iVar2 + 0x58)) {
    sub_FFF7A5CA();
   }
   if (puVar4 == (undefined *)0x0) {
    puVar4 = puVar5;
   }
   return puVar4;
  }
 }
 sub_FFF7A5CA();
 goto LAB_fff73000;
}

/* @@ 0xFFF7302B sub_FFF7302B | 133B | ghidra | callers(4): sub_FFF736DD, sub_FFF738C0, sub_FFF7537F, sub_FFF7563D */
undefined * sub_FFF7302B(int param_1,uint param_2,int param_3,int param_4)
{
 int iVar1;
 undefined *puVar2;
 uint uVar3;
 uint uVar4;
 undefined *puVar5;
 uint local_2c [5];
 puVar5 = (undefined *)0x0;
 local_2c[0] = 0;
 iVar1 = *(int *)(*(int *)(param_1 + 0x34) + 0x78);
 local_2c[1] = 0;
 if (((param_4 != 0) &&
   (puVar5 = sub_FFF7271A(param_1,param_4 - 1,local_2c), puVar5 != (undefined *)0x0)) &&
  (local_2c[0] == 0x7fffffff)) {
  local_2c[0] = 0;
 }
 if ((*(int *)(iVar1 + 0x70) == 3) && ((*(ushort *)(iVar1 + 0x1a) & 0x80) != 0)) {
  uVar4 = *(ushort *)(iVar1 + 0x1a) & 0xf;
  uVar3 = 1;
  goto LAB_fff7307a;
 }
 uVar4 = 0;
 uVar3 = (uint)*(byte *)(iVar1 + 0xb);
 while (0 < (int)uVar3) {
LAB_fff7307a:
  uVar3 = uVar3 - 1;
  puVar2 = sub_FFF72F1A(param_1,param_2,param_3,local_2c[0],uVar3,(int *)(local_2c + 1),uVar4);
  uVar4 = uVar4 + 1;
  if ((puVar5 == (undefined *)0x0) && (puVar2 != (undefined *)0x0)) {
   puVar5 = puVar2;
  }
 }
 puVar2 = sub_FFF72066((int *)(local_2c + 1));
 if (puVar5 == (undefined *)0x0) {
  puVar5 = puVar2;
 }
 return puVar5;
}

