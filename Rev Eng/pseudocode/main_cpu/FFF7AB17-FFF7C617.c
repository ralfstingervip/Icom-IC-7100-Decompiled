/* @@ 0xFFF7AB17 sub_FFF7AB17 | 300B | ghidra | callers(4): sub_FFF5CFEE, sub_FFF5D03E, sub_FFF71FD9, sub_FFF762B6 */
undefined4 sub_FFF7AB17(int param_1,char *param_2)
{
 bool bVar1;
 int iVar2;
 int iVar3;
 uint uVar4;
 int iVar5;
 uint uVar6;
 short *psVar7;
 int iVar8;
 uint uVar9;
 int iVar10;
 char cVar11;
 uVar4 = param_1 + DAT_00002c08;
 if (param_1 < -DAT_00002c08) {
  uVar6 = ((int)&DAT_0001517f + -uVar4) / 0x15180;
  uVar9 = -uVar6;
  uVar4 = -(-uVar4 + uVar6 * -0x15180);
 }
 else {
  uVar9 = uVar4 / 0x15180;
  uVar4 = uVar4 % 0x15180;
 }
 if (DAT_00002c04 < 0) {
  sub_FFF7A9AC();
 }
 iVar10 = uVar9 + DAT_00002c04;
 if (iVar10 < 0) {
  return 0xffffffff;
 }
 param_2[5] = (char)(iVar10 + 6U) + (char)((iVar10 + 6U & 0xff) / 7) * -7;
 uVar9 = iVar10 / 0x16d;
 while (iVar2 = sub_FFF7A90C(uVar9,1,1), iVar10 < iVar2) {
  uVar9 = uVar9 - 1;
 }
 iVar3 = (int)(short)uVar9;
 *(short *)(param_2 + 6) = (short)uVar9;
 bVar1 = false;
 if ((iVar3 == (iVar3 / 4) * 4) &&
  ((iVar3 != (iVar3 / 100) * 100 || (iVar3 == (iVar3 / 400) * 400)))) {
  bVar1 = true;
 }
 psVar7 = &DAT_fff96fde;
 iVar5 = 0;
 iVar3 = 0xc;
 do {
  iVar8 = (int)*psVar7;
  if ((bVar1) && (1 < iVar5)) {
   iVar8 = iVar8 + 1;
  }
  if (iVar10 - iVar2 < iVar8) break;
  iVar5 = iVar5 + 1;
  psVar7 = psVar7 + 1;
  iVar3 = iVar3 + -1;
 } while (iVar3 != 0);
 param_2[4] = (char)iVar5;
 cVar11 = (char)(iVar10 - iVar2) - (char)(&DAT_fff96fdc)[iVar5];
 if ((bVar1) && (1 < iVar5)) {
  cVar11 = cVar11 + -1;
 }
 iVar10 = uVar4 + ((int)uVar4 / 0xe10 & 0xffU) * -0xe10;
 param_2[3] = cVar11 + '\x01';
 param_2[2] = (char)((int)uVar4 / 0xe10);
 param_2[1] = (char)(iVar10 / 0x3c);
 *param_2 = (char)iVar10 + (char)(iVar10 / 0x3c) * -0x3c;
 return 0;
}

/* @@ 0xFFF7AC43 sub_FFF7AC43 | 372B | ghidra | callers(1): sub_FFF7ADB7 */
/* WARNING: Unknown calling convention */
double sub_FFF7AC43(double a1)
{
 double dVar1;
 double dVar2;
 dVar1 = sub_FFF7B834(1.0,a1);
 dVar2 = sub_FFF7BD59(dVar1,4.212731196087779e-05);
 dVar2 = sub_FFF7B83B(5.6816541888565025e-05,dVar2);
 dVar2 = sub_FFF7BD59(dVar1,dVar2);
 dVar2 = sub_FFF7B83B(0.00015600540473396205,dVar2);
 dVar2 = sub_FFF7BD59(dVar1,dVar2);
 dVar2 = sub_FFF7B83B(0.0003831961370562618,dVar2);
 dVar2 = sub_FFF7BD59(dVar1,dVar2);
 dVar2 = sub_FFF7B83B(0.000988741336970386,dVar2);
 dVar2 = sub_FFF7BD59(dVar1,dVar2);
 dVar2 = sub_FFF7B83B(0.0026854086672933697,dVar2);
 dVar2 = sub_FFF7BD59(dVar1,dVar2);
 dVar2 = sub_FFF7B83B(0.00789181679130529,dVar2);
 dVar2 = sub_FFF7BD59(dVar1,dVar2);
 dVar2 = sub_FFF7B83B(0.02651650429392004,dVar2);
 dVar2 = sub_FFF7BD59(dVar1,dVar2);
 dVar2 = sub_FFF7B83B(0.11785113019776139,dVar2);
 dVar2 = sub_FFF7BD59(dVar1,dVar2);
 dVar2 = sub_FFF7B83B(1.414213562373095,dVar2);
 dVar1 = sub_FFF7C385(dVar1);
 dVar1 = sub_FFF7BD59(dVar2,dVar1);
 return dVar1;
}

/* @@ 0xFFF7ADB7 sub_FFF7ADB7 | 139B | ghidra | callers(2): sub_FFF1AF5E, sub_FFF54111 */
/* WARNING: Unknown calling convention */
double sub_FFF7ADB7(double a1)
{
 int iVar1;
 double dVar2;
 uint local_14;
 local_14 = (uint)((ulonglong)a1 >> 0x20);
 if ((local_14 & 0x7ff00000) != 0x7ff00000) {
  iVar1 = sub_FFF7C861(a1,0.8);
  if (iVar1 == 0) {
   dVar2 = sub_FFF7C0B4(-a1);
   dVar2 = sub_FFF7B83B(dVar2,0.008296326794896619);
   dVar2 = sub_FFF7B83B(dVar2,1.5625);
   return dVar2;
  }
  iVar1 = sub_FFF7BB04(a1,1.0);
  if (iVar1 == 0) {
   dVar2 = sub_FFF7AC43(a1);
   return dVar2;
  }
 }
 DAT_00002c0c = 0x21;
 dVar2 = sub_FFF7C451();
 return dVar2;
}

/* @@ 0xFFF7AE42 sub_FFF7AE42 | 323B | ghidra | callers(1): sub_FFF7AFB4 */
/* WARNING: Unknown calling convention */
double sub_FFF7AE42(double a1)
{
 double dVar1;
 double dVar2;
 double dVar3;
 double dVar4;
 dVar1 = sub_FFF7BD59(a1,a1);
 dVar2 = sub_FFF7BD59(dVar1,dVar1);
 dVar3 = sub_FFF7BD59(-0.015411449615035691,dVar2);
 dVar3 = sub_FFF7B83B(dVar3,-0.0493693574464071);
 dVar4 = sub_FFF7BD59(0.03563100239739262,dVar2);
 dVar4 = sub_FFF7B83B(dVar4,0.05823592331147597);
 dVar3 = sub_FFF7BD59(dVar3,dVar2);
 dVar3 = sub_FFF7B83B(dVar3,-0.06659531726494963);
 dVar4 = sub_FFF7BD59(dVar4,dVar2);
 dVar4 = sub_FFF7B83B(dVar4,0.07691724025151823);
 dVar3 = sub_FFF7BD59(dVar3,dVar2);
 dVar3 = sub_FFF7B83B(dVar3,-0.0909087755104979);
 dVar4 = sub_FFF7BD59(dVar4,dVar2);
 dVar4 = sub_FFF7B83B(dVar4,0.11111110033070735);
 dVar4 = sub_FFF7BD59(dVar4,dVar2);
 dVar4 = sub_FFF7B83B(dVar4,0.19999999999784845);
 dVar4 = sub_FFF7BD59(dVar4,dVar2);
 dVar3 = sub_FFF7BD59(dVar3,dVar2);
 dVar3 = sub_FFF7B83B(dVar3,-0.14285714264201504);
 dVar2 = sub_FFF7BD59(dVar3,dVar2);
 dVar2 = sub_FFF7B83B(dVar2,-0.3333333333333258);
 dVar1 = sub_FFF7BD59(dVar2,dVar1);
 dVar1 = sub_FFF7B83B(dVar4,dVar1);
 dVar1 = sub_FFF7BD59(dVar1,a1);
 dVar1 = sub_FFF7B83B(a1,dVar1);
 return dVar1;
}

/* @@ 0xFFF7AF85 sub_FFF7AF85 | 47B | ghidra | callers(1): sub_FFF7AFB4 */
/* WARNING: Unknown calling convention */
double sub_FFF7AF85(double a1)
{
 undefined4 uVar1;
 double dVar2;
 if ((((ulonglong)a1 & 0xfffff) != 0) || ((int)((ulonglong)a1 >> 0x20) != 0)) {
  DAT_00002c0c = 0x21;
  dVar2 = sub_FFF7C451();
  return dVar2;
 }
 uVar1 = 0x3ff921fb;
 if (((ulonglong)a1 & 0x80000000) != 0) {
  uVar1 = 0xbff921fb;
 }
 return (double)CONCAT44(uVar1,0x54442d18);
}

/* @@ 0xFFF7AFB4 sub_FFF7AFB4 | 917B | ghidra | callers(3): sub_FFF1AF5E, sub_FFF54111, sub_FFF7C0B4 */
/* WARNING: Unknown calling convention */
double sub_FFF7AFB4(double a1)
{
 int iVar1;
 undefined4 uVar2;
 undefined4 uVar3;
 double dVar4;
 double dVar5;
 undefined8 local_10;
 local_10._0_4_ = (uint)((ulonglong)a1 >> 0x20);
 local_10._4_4_ = SUB84(a1,0);
 if ((local_10._0_4_ & 0x7ff00000) == 0x7ff00000) {
  dVar5 = sub_FFF7AF85((double)CONCAT44(local_10._4_4_,local_10._0_4_));
  return dVar5;
 }
 iVar1 = sub_FFF7BAA9(a1,0.0);
 if (iVar1 != 0) {
  return a1;
 }
 iVar1 = sub_FFF7C861(a1,0.0);
 if (iVar1 != 0) {
  iVar1 = sub_FFF7BBF0(a1,0.4);
  if (iVar1 != 0) {
   dVar5 = sub_FFF7AE42(a1);
   return dVar5;
  }
  iVar1 = sub_FFF7BBF0(a1,0.72);
  if (iVar1 == 0) {
   iVar1 = sub_FFF7BBF0(a1,1.4);
   if (iVar1 == 0) {
    iVar1 = sub_FFF7BBF0(a1,3.0);
    if (iVar1 == 0) {
     dVar5 = sub_FFF7B834(a1,5.0);
     dVar4 = sub_FFF7BD59(a1,5.0);
     dVar4 = sub_FFF7B83B(dVar4,1.0);
     dVar5 = sub_FFF7B729(dVar5,dVar4);
     dVar5 = sub_FFF7AE42(dVar5);
     uVar2 = 0x15254857;
     uVar3 = 0x3ff5f973;
    }
    else {
     dVar5 = sub_FFF7B834(a1,2.0);
     dVar4 = sub_FFF7BD59(a1,2.0);
     dVar4 = sub_FFF7B83B(dVar4,1.0);
     dVar5 = sub_FFF7B729(dVar5,dVar4);
     dVar5 = sub_FFF7AE42(dVar5);
     uVar2 = 0x92ebbe44;
     uVar3 = 0x3ff1b6e1;
    }
   }
   else {
    dVar5 = sub_FFF7B834(a1,1.0);
    dVar4 = sub_FFF7B83B(a1,1.0);
    dVar5 = sub_FFF7B729(dVar5,dVar4);
    dVar5 = sub_FFF7AE42(dVar5);
    uVar2 = 0x54442d18;
    uVar3 = 0x3fe921fb;
   }
  }
  else {
   dVar5 = sub_FFF7B834(a1,0.5);
   dVar4 = sub_FFF7BD59(a1,0.5);
   dVar4 = sub_FFF7B83B(dVar4,1.0);
   dVar5 = sub_FFF7B729(dVar5,dVar4);
   dVar5 = sub_FFF7AE42(dVar5);
   uVar2 = 0x561bb4f;
   uVar3 = 0x3fddac67;
  }
  dVar5 = sub_FFF7B83B(dVar5,(double)CONCAT44(uVar3,uVar2));
  return dVar5;
 }
 local_10 = -a1;
 iVar1 = sub_FFF7BBF0(-a1,0.4);
 if (iVar1 != 0) {
  dVar5 = sub_FFF7AE42(local_10);
  return -dVar5;
 }
 iVar1 = sub_FFF7BBF0(local_10,0.72);
 if (iVar1 == 0) {
  iVar1 = sub_FFF7BBF0(local_10,1.4);
  if (iVar1 == 0) {
   iVar1 = sub_FFF7BBF0(local_10,3.0);
   if (iVar1 == 0) {
    dVar5 = sub_FFF7B834(local_10,5.0);
    dVar4 = sub_FFF7BD59(local_10,5.0);
    dVar4 = sub_FFF7B83B(dVar4,1.0);
    dVar5 = sub_FFF7B729(dVar5,dVar4);
    dVar5 = sub_FFF7AE42(dVar5);
    uVar2 = 0x15254857;
    uVar3 = 0xbff5f973;
   }
   else {
    dVar5 = sub_FFF7B834(local_10,2.0);
    dVar4 = sub_FFF7BD59(local_10,2.0);
    dVar4 = sub_FFF7B83B(dVar4,1.0);
    dVar5 = sub_FFF7B729(dVar5,dVar4);
    dVar5 = sub_FFF7AE42(dVar5);
    uVar2 = 0x92ebbe44;
    uVar3 = 0xbff1b6e1;
   }
  }
  else {
   dVar5 = sub_FFF7B834(local_10,1.0);
   dVar4 = sub_FFF7B83B(local_10,1.0);
   dVar5 = sub_FFF7B729(dVar5,dVar4);
   dVar5 = sub_FFF7AE42(dVar5);
   uVar2 = 0x54442d18;
   uVar3 = 0xbfe921fb;
  }
 }
 else {
  dVar5 = sub_FFF7B834(local_10,0.5);
  dVar4 = sub_FFF7BD59(local_10,0.5);
  dVar4 = sub_FFF7B83B(dVar4,1.0);
  dVar5 = sub_FFF7B729(dVar5,dVar4);
  dVar5 = sub_FFF7AE42(dVar5);
  uVar2 = 0x561bb4f;
  uVar3 = 0xbfddac67;
 }
 dVar5 = sub_FFF7B834((double)CONCAT44(uVar3,uVar2),dVar5);
 return dVar5;
}

/* @@ 0xFFF7B349 sub_FFF7B349 | 64B | ghidra | callers(1): sub_FFF7B389 */
/* WARNING: Unknown calling convention */
double sub_FFF7B349(double a1)
{
 double dVar1;
 uint local_8;
 local_8 = (uint)((ulonglong)a1 >> 0x20);
 if ((local_8 & 0x7ff00000) == 0x7ff00000) {
  DAT_00002c0c = 0x21;
  dVar1 = sub_FFF7C451();
  return dVar1;
 }
 dVar1 = sub_FFF7C1D4(a1,6.283185307179586);
 dVar1 = sub_FFF7B389(dVar1);
 return dVar1;
}

/* @@ 0xFFF7B389 sub_FFF7B389 | 266B | ghidra | callers(3): sub_FFF1AF5E, sub_FFF54111, sub_FFF7B349 */
/* WARNING: Unknown calling convention */
double sub_FFF7B389(double a1)
{
 int iVar1;
 uint a1_00;
 double dVar2;
 double dVar3;
 uint local_30;
 local_30 = (uint)((ulonglong)a1 >> 0x20);
 if ((local_30 & 0x7ff00000) < 0x41d00000) {
  iVar1 = sub_FFF7BBF0(a1,0.0);
  if (iVar1 == 0) {
   dVar2 = sub_FFF7B729(a1,0.7853981633974483);
   a1_00 = sub_FFF7BCD4(dVar2);
  }
  else {
   dVar2 = sub_FFF7B729(-a1,0.7853981633974483);
   iVar1 = sub_FFF7BCD4(dVar2);
   a1_00 = -iVar1 - 1;
  }
  if ((a1_00 & 1) != 0) {
   a1_00 = a1_00 + 1;
  }
  dVar2 = sub_FFF7BC64(a1_00);
  dVar3 = sub_FFF7BD59(0.785400390625,dVar2);
  dVar3 = sub_FFF7B834(a1,dVar3);
  dVar2 = sub_FFF7BD59(-2.2272275516903845e-06,dVar2);
  dVar2 = sub_FFF7B834(dVar3,dVar2);
  iVar1 = (int)(a1_00 & 7) >> 1;
  if (iVar1 == 0) {
   dVar2 = sub_FFF7C462(dVar2);
  }
  else {
   local_30 = (uint)((ulonglong)dVar2 >> 0x20);
   if (iVar1 == 1) {
    local_30 = local_30 ^ 0x80000000;
   }
   else {
    if (iVar1 == 2) {
     dVar2 = sub_FFF7C53E(dVar2);
     return dVar2;
    }
    if (iVar1 != 3) {
     return (double)CONCAT44(iVar1,SUB84(dVar2,0));
    }
   }
   dVar2 = sub_FFF7C549((double)CONCAT44(local_30,SUB84(dVar2,0)));
  }
 }
 else {
  dVar2 = sub_FFF7B349(a1);
 }
 return dVar2;
}

/* @@ 0xFFF7B493 sub_FFF7B493 | 64B | ghidra | callers(1): sub_FFF7B4D3 */
/* WARNING: Unknown calling convention */
double sub_FFF7B493(double a1)
{
 double dVar1;
 uint local_8;
 local_8 = (uint)((ulonglong)a1 >> 0x20);
 if ((local_8 & 0x7ff00000) == 0x7ff00000) {
  DAT_00002c0c = 0x21;
  dVar1 = sub_FFF7C451();
  return dVar1;
 }
 dVar1 = sub_FFF7C1D4(a1,6.283185307179586);
 dVar1 = sub_FFF7B4D3(dVar1);
 return dVar1;
}

/* @@ 0xFFF7B4D3 sub_FFF7B4D3 | 288B | ghidra | callers(3): sub_FFF1AF5E, sub_FFF54111, sub_FFF7B493 */
/* WARNING: Unknown calling convention */
double sub_FFF7B4D3(double a1)
{
 int iVar1;
 uint a1_00;
 double dVar2;
 double dVar3;
 uint local_30;
 local_30 = (uint)((ulonglong)a1 >> 0x20);
 if (0x41cfffff < (local_30 & 0x7ff00000)) {
  dVar2 = sub_FFF7B493(a1);
  return dVar2;
 }
 iVar1 = sub_FFF7BAA9(a1,0.0);
 if (iVar1 != 0) {
  return a1;
 }
 iVar1 = sub_FFF7BBF0(a1,0.0);
 if (iVar1 == 0) {
  dVar2 = sub_FFF7B729(a1,0.7853981633974483);
  a1_00 = sub_FFF7BCD4(dVar2);
 }
 else {
  dVar2 = sub_FFF7B729(-a1,0.7853981633974483);
  iVar1 = sub_FFF7BCD4(dVar2);
  a1_00 = -iVar1 - 1;
 }
 if ((a1_00 & 1) != 0) {
  a1_00 = a1_00 + 1;
 }
 dVar2 = sub_FFF7BC64(a1_00);
 dVar3 = sub_FFF7BD59(0.785400390625,dVar2);
 dVar3 = sub_FFF7B834(a1,dVar3);
 dVar2 = sub_FFF7BD59(-2.2272275516903845e-06,dVar2);
 dVar2 = sub_FFF7B834(dVar3,dVar2);
 iVar1 = (int)(a1_00 & 7) >> 1;
 local_30 = (uint)((ulonglong)dVar2 >> 0x20);
 if (iVar1 != 0) {
  if (iVar1 == 1) {
   dVar2 = sub_FFF7C462(dVar2);
   return dVar2;
  }
  if (iVar1 != 2) {
   if (iVar1 == 3) {
    dVar2 = sub_FFF7C53E(dVar2);
    return dVar2;
   }
   return (double)CONCAT44(iVar1,SUB84(dVar2,0));
  }
  local_30 = local_30 ^ 0x80000000;
 }
 dVar2 = sub_FFF7C549((double)CONCAT44(local_30,SUB84(dVar2,0)));
 return dVar2;
}

/* @@ 0xFFF7B5F3 sub_FFF7B5F3 | 571B | ghidra | callers(1): sub_FFF5D1E4 | strings:          `````                  H */
uint sub_FFF7B5F3(byte *param_1)
{
 uint uVar1;
 uVar1 = sub_FFF7C62E(param_1,(undefined4 *)0x0,10);
 return uVar1;
}

/* @@ 0xFFF7B5FB sub_FFF7B5FB | 38B | ghidra | callers(158): sub_FFF05171, sub_FFF05F65, sub_FFF06096, sub_FFF07324, sub_FFF0752D */
int sub_FFF7B5FB(char *param_1,char *param_2,uint param_3)
{
 char cVar1;
 char cVar2;
 uint uVar3;
 if (param_3 == 0) {
  return 0;
 }
 for (uVar3 = 0; uVar3 < param_3; uVar3 = uVar3 + 1) {
  cVar1 = *param_1;
  param_1 = param_1 + 1;
  cVar2 = *param_2;
  param_2 = param_2 + 1;
  if (cVar1 != cVar2) break;
 }
 return (uint)(byte)param_1[-1] - (uint)(byte)param_2[-1];
}

/* @@ 0xFFF7B621 sub_FFF7B621 | 54B | ghidra | callers(1): sub_FFF0C94B */
char * sub_FFF7B621(char *param_1,char *param_2)
{
 char *pcVar1;
 char *pcVar2;
 char cVar3;
 char *pcVar4;
 cVar3 = *param_2;
 if (cVar3 != '\0') {
  while (pcVar1 = sub_FFF7C617(param_1,cVar3), pcVar1 != (char *)0x0) {
   pcVar2 = pcVar1;
   pcVar4 = param_2;
   do {
    pcVar4 = pcVar4 + 1;
    if (*pcVar4 == '\0') {
     return pcVar1;
    }
    pcVar2 = pcVar2 + 1;
   } while (*pcVar2 == *pcVar4);
   param_1 = pcVar1 + 1;
   cVar3 = *param_2;
  }
  param_1 = (char *)0x0;
 }
 return param_1;
}

/* @@ 0xFFF7B729 sub_FFF7B729 | 477B | ghidra | callers(9): sub_FFF1AF5E, sub_FFF4068F, sub_FFF54111, sub_FFF5B1A0, sub_FFF5C7D2 */
/* WARNING: Unknown calling convention */
double sub_FFF7B729(double a1,double a2)
{
 uint uVar1;
 uint uVar2;
 uint uVar3;
 uint uVar4;
 uint uVar5;
 uint uVar6;
 uint uVar7;
 uint uVar8;
 uint uVar9;
 int iVar10;
 uint uVar11;
 uint uVar12;
 uint uVar13;
 uint uVar14;
 bool bVar15;
 uVar8 = (uint)((ulonglong)a2 >> 0x20);
 uVar6 = SUB84(a2,0);
 uVar3 = (uint)((ulonglong)a1 >> 0x20);
 uVar1 = SUB84(a1,0);
 uVar13 = uVar3 ^ uVar8;
 uVar9 = uVar3 >> 0x14 & 0x7ff;
 uVar11 = uVar8 >> 0x14 & 0x7ff;
 uVar3 = uVar3 & 0xfffff;
 uVar8 = uVar8 & 0xfffff;
 if (uVar9 == 0x7ff) {
  if ((uVar1 != 0 || ((ulonglong)a1 & 0xfffff00000000) != 0) || (uVar11 == 0x7ff)) {
   return NAN;
  }
LAB_fff7b70b:
  return (double)((ulonglong)(uVar13 & 0x80000000 | 0x7ff00000) << 0x20);
 }
 if (uVar11 == 0x7ff) {
  if (uVar6 != 0 || ((ulonglong)a2 & 0xfffff00000000) != 0) {
   return NAN;
  }
 }
 else {
  if (uVar9 == 0) {
   if (((ulonglong)a1 & 0xfffff00000000) == 0 && uVar1 == 0) {
    if ((uVar11 == 0) && (uVar6 == 0 && ((ulonglong)a2 & 0xfffff00000000) == 0)) {
     return NAN;
    }
    goto LAB_fff7b700;
   }
   uVar5 = uVar1 >> 0x1f;
   uVar1 = uVar1 << 1;
   uVar7 = uVar3 << 1;
   uVar3 = uVar7 | uVar5;
   if ((uVar7 & 0x100000) == 0) {
    uVar7 = uVar1;
    uVar5 = 0;
    do {
     uVar9 = uVar5 - 1;
     uVar1 = uVar7 << 1;
     uVar14 = uVar3 << 1;
     uVar3 = uVar14 | uVar7 >> 0x1f;
     if ((uVar14 & 0x100000) != 0) break;
     uVar9 = uVar5 - 2;
     uVar1 = uVar7 << 2;
     uVar3 = uVar3 << 1 | (uVar7 & 0x7fffffff) >> 0x1e;
     if ((uVar14 & 0x80000) != 0) break;
     uVar9 = uVar5 - 3;
     uVar1 = uVar7 << 3;
     uVar3 = uVar3 << 1 | (uVar7 & 0x3fffffff) >> 0x1d;
     if ((uVar14 & 0x40000) != 0) break;
     uVar9 = uVar5 - 4;
     uVar1 = uVar7 << 4;
     uVar3 = uVar3 << 1 | (uVar7 & 0x1fffffff) >> 0x1c;
     uVar7 = uVar1;
     uVar5 = uVar9;
    } while ((uVar14 & 0x20000) == 0);
   }
  }
  if (uVar11 == 0) {
   if (((ulonglong)a2 & 0xfffff00000000) == 0 && uVar6 == 0) goto LAB_fff7b70b;
   uVar5 = uVar6 << 1;
   uVar7 = uVar8 << 1;
   uVar8 = uVar7 | uVar6 >> 0x1f;
   uVar6 = uVar5;
   if ((uVar7 & 0x100000) == 0) {
    uVar7 = 0;
    do {
     uVar14 = uVar8 << 1;
     uVar8 = uVar14 | uVar5 >> 0x1f;
     uVar6 = uVar5 << 1;
     uVar11 = uVar7 - 1;
     if ((uVar14 & 0x100000) != 0) break;
     uVar8 = uVar8 << 1 | (uVar5 & 0x7fffffff) >> 0x1e;
     uVar6 = uVar5 << 2;
     uVar11 = uVar7 - 2;
     if ((uVar14 & 0x80000) != 0) break;
     uVar8 = uVar8 << 1 | (uVar5 & 0x3fffffff) >> 0x1d;
     uVar6 = uVar5 << 3;
     uVar11 = uVar7 - 3;
     if ((uVar14 & 0x40000) != 0) break;
     uVar7 = uVar7 - 4;
     uVar6 = uVar5 & 0x1fffffff;
     uVar5 = uVar5 << 4;
     uVar8 = uVar8 << 1 | uVar6 >> 0x1c;
     uVar6 = uVar5;
     uVar11 = uVar7;
    } while ((uVar14 & 0x20000) == 0);
   }
  }
  iVar10 = (uVar9 - uVar11) + 0x3ff;
  if (-0x35 < iVar10) {
   uVar3 = uVar3 | 0x100000;
   uVar14 = 0x100;
   uVar7 = uVar6 * 2;
   uVar5 = (uVar8 | 0x100000) << 1 | uVar6 >> 0x1f;
   uVar8 = 0;
   do {
    while( true ) {
     uVar2 = uVar1 * 2;
     uVar4 = uVar3 << 1 | uVar1 >> 0x1f;
     if ((int)uVar3 < 0) break;
     uVar1 = uVar2 + uVar6 * -2;
     uVar3 = (uVar4 - uVar5) - (uint)(uVar2 < uVar7);
     uVar12 = uVar14 >> 0x1f;
     uVar14 = uVar14 << 1 | (uint)(uVar5 < uVar4 || uVar2 >= uVar7 && uVar4 == uVar5);
     uVar12 = uVar8 << 1 | uVar12;
     bVar15 = (int)uVar8 < 0;
     uVar8 = uVar12;
     if (bVar15) goto LAB_fff7b7a1;
    }
    uVar1 = uVar2 + uVar7;
    uVar3 = uVar4 + uVar5 + (uint)CARRY4(uVar7,uVar2);
    uVar12 = uVar14 >> 0x1f;
    uVar14 = uVar14 << 1 |
        (uint)(CARRY4(uVar4,uVar5) || CARRY4(uVar4 + uVar5,(uint)CARRY4(uVar7,uVar2)));
    uVar12 = uVar8 << 1 | uVar12;
    bVar15 = -1 < (int)uVar8;
    uVar8 = uVar12;
   } while (bVar15);
LAB_fff7b7a1:
   if ((uVar14 & 1) == 0) {
    bVar15 = CARRY4(uVar7,uVar1);
    uVar1 = uVar1 + uVar7;
    uVar3 = uVar3 + uVar5 + (uint)bVar15;
   }
   if (uVar1 != 0 || uVar3 != 0) {
    uVar14 = uVar14 | 1;
   }
   if ((int)uVar12 < 0x800000) {
    uVar3 = uVar14 >> 0x1f;
    uVar14 = uVar14 << 1;
    uVar12 = uVar12 << 1 | uVar3;
    iVar10 = (uVar9 - uVar11) + 0x3fe;
   }
   if (iVar10 < 0x7ff) {
    uVar3 = uVar12;
    if (iVar10 < 1) {
     while( true ) {
      uVar12 = uVar3 >> 1;
      uVar6 = uVar14 & 1;
      uVar14 = uVar14 >> 1 | uVar3 << 0x1f;
      if (uVar6 != 0) {
       uVar14 = uVar14 | 1;
      }
      if (-1 < iVar10) break;
      iVar10 = iVar10 + 1;
      uVar3 = uVar12;
     }
     if (((((uVar14 & 4) != 0) && ((uVar14 & 0xb) != 0)) &&
       (bVar15 = 0xfffffff7 < uVar14, uVar14 = uVar14 + 8, bVar15)) &&
      (uVar12 = uVar12 + 1, 0x7fffff < (int)uVar12)) {
      iVar10 = iVar10 + 1;
     }
    }
    else if (((uVar14 & 4) != 0) && ((uVar14 & 0xb) != 0)) {
     bVar15 = 0xfffffff7 < uVar14;
     uVar14 = uVar14 + 8;
     if (bVar15) {
      uVar12 = uVar12 + 1;
     }
     if (0xffffff < (int)uVar12) {
      uVar14 = uVar14 >> 1 | uVar12 << 0x1f;
      iVar10 = iVar10 + 1;
      uVar12 = uVar12 >> 1;
     }
    }
    return (double)CONCAT44(uVar12 >> 3 & 0xfffff | iVar10 << 0x14 | uVar13 & 0x80000000,
                uVar14 >> 3 | uVar12 << 0x1d);
   }
   goto LAB_fff7b70b;
  }
 }
LAB_fff7b700:
 return (double)((ulonglong)(uVar13 & 0x80000000) << 0x20);
}

/* @@ 0xFFF7B834 sub_FFF7B834 | 7B | ghidra | callers(9): sub_FFF1769D, sub_FFF1AF5E, sub_FFF54111, sub_FFF7AC43, sub_FFF7AFB4 */
/* WARNING: Unknown calling convention */
double sub_FFF7B834(double a1,double a2)
{
 uint uVar1;
 uint uVar2;
 uint uVar3;
 uint uVar4;
 uint uVar5;
 uint uVar6;
 uint uVar7;
 uint uVar8;
 uint uVar9;
 uint uVar10;
 uint uVar11;
 int iVar12;
 byte bVar13;
 bool bVar14;
 uVar8 = (uint)((ulonglong)a2 >> 0x20);
 uVar10 = (uint)((ulonglong)a1 >> 0x20);
 uVar7 = uVar8 ^ 0x80000000;
 uVar1 = SUB84(a1,0) * 2;
 uVar3 = uVar10 << 1 | SUB84(a1,0) >> 0x1f;
 uVar5 = SUB84(a2,0) * 2;
 uVar8 = uVar8 << 1 | SUB84(a2,0) >> 0x1f;
 uVar10 = ((uint)((int)(uVar10 ^ uVar7) < 0) * -2 | (uint)(byte)((ulonglong)a1 >> 0x3f)) << 1 |
     uVar7 >> 0x1f;
 if ((uVar3 < uVar8) || ((uVar8 == uVar3 && (uVar1 < uVar5)))) {
  uVar7 = uVar5;
  uVar9 = uVar8;
  uVar5 = uVar1;
  uVar8 = uVar3;
 }
 else {
  uVar10 = (int)uVar10 >> 1;
  uVar7 = uVar1;
  uVar9 = uVar3;
 }
 uVar3 = uVar9 >> 0x15;
 uVar11 = uVar8 >> 0x15;
 uVar1 = uVar9 & 0x1fffff;
 uVar8 = uVar8 & 0x1fffff;
 if (uVar3 == 0x7ff) {
  if (uVar1 != 0 || uVar7 != 0) {
   return NAN;
  }
  if (-1 < (int)uVar10) goto LAB_fff7b94c;
  if (uVar11 == 0x7ff) {
   return NAN;
  }
 }
 else {
  if (uVar11 == 0) {
   if (uVar8 == 0 && uVar5 == 0) {
    if (((uVar3 == 0) && (uVar1 == 0 && uVar7 == 0)) && ((int)uVar10 < 0)) {
     return (double)(CONCAT44(uVar9,uVar7) & 0x1fffffffffffff);
    }
    goto LAB_fff7b94c;
   }
   if (uVar3 == 0) {
    if (-1 < (int)uVar10) {
     bVar14 = CARRY4(uVar5,uVar7);
     uVar7 = uVar7 + uVar5;
     uVar1 = uVar1 + uVar8 + (uint)bVar14;
     uVar3 = (uint)(0x1fffff < uVar1);
     goto LAB_fff7b94c;
    }
    bVar14 = uVar7 < uVar5;
    uVar7 = uVar7 - uVar5;
    uVar1 = (uVar1 - uVar8) - (uint)bVar14;
    if (uVar1 != 0 || uVar7 != 0) goto LAB_fff7b94c;
    goto LAB_fff7b93c;
   }
   uVar9 = uVar5 >> 0x1f;
   uVar5 = uVar5 << 1;
   uVar9 = uVar8 << 1 | uVar9;
  }
  else {
   uVar9 = uVar8 | 0x200000;
  }
  uVar8 = (uVar7 & 0x7fffffff) >> 0x1e;
  uVar2 = uVar7 * 4;
  uVar4 = ((uVar1 | 0x200000) << 1 | uVar7 >> 0x1f) << 1 | uVar8;
  uVar6 = uVar5 * 4;
  uVar9 = (uVar9 << 1 | uVar5 >> 0x1f) << 1 | (uVar5 & 0x7fffffff) >> 0x1e;
  iVar12 = uVar11 - uVar3;
  if (iVar12 != 0) {
   if (iVar12 < -0x36) {
    uVar7 = ((uVar7 & 0x3fffffff) << 1 | uVar8 << 0x1f) >> 1 | (uVar7 >> 0x1f) << 0x1f;
LAB_fff7b94c:
    return (double)CONCAT44((uVar1 | uVar3 << 0x15) >> 1 | uVar10 << 0x1f,
                uVar7 >> 1 | (uint)((byte)uVar1 & 1) << 0x1f);
   }
   if (iVar12 < -0x1f) {
    uVar6 = uVar9 | uVar6 != 0;
    uVar8 = 0;
    uVar9 = uVar8;
    if (iVar12 == -0x20) goto LAB_fff7b8f5;
    uVar5 = uVar6 >> (-(iVar12 + 0x20) & 0x1fU);
    bVar13 = (byte)((-uVar6 ^ uVar6) >> (-(iVar12 + 0x20) & 0x1fU));
   }
   else {
    uVar1 = -iVar12;
    bVar13 = (byte)((uVar5 * -4 ^ uVar6) >> (uVar1 & 0x1f));
    uVar8 = uVar9 >> (uVar1 & 0x1f);
    uVar5 = uVar6 >> (uVar1 & 0x1f) | uVar9 << (iVar12 + 0x20U & 0x1f);
   }
   uVar6 = uVar5 | bVar13 & 1;
   uVar9 = uVar8;
  }
LAB_fff7b8f5:
  if ((int)uVar10 < 0) {
   uVar7 = uVar2 - uVar6;
   uVar1 = (uVar4 - uVar9) - (uint)(uVar2 < uVar6);
   uVar5 = uVar7;
   if (uVar1 == 0) {
    if (uVar7 == 0) {
     uVar1 = 0;
     uVar7 = 0;
     goto LAB_fff7b93c;
    }
    if ((uVar7 & 0xff000000) == 0) {
     uVar3 = uVar3 - 0x20;
     uVar5 = 0;
     uVar1 = uVar7;
    }
   }
   else if (0x7fffff < (int)uVar1) goto LAB_fff7b90c;
   uVar7 = uVar5;
   if ((uVar1 & 0xffffff00) == 0) {
    uVar1 = uVar1 << 0x10 | uVar5 >> 0x10;
    uVar3 = uVar3 - 0x10;
    uVar7 = uVar5 << 0x10;
   }
   if ((uVar1 & 0xffff0000) == 0) {
    uVar5 = uVar7 >> 0x18;
    uVar7 = uVar7 << 8;
    uVar1 = uVar1 << 8 | uVar5;
    uVar3 = uVar3 - 8;
   }
   if ((uVar1 & 0xfff00000) == 0) {
    uVar5 = uVar7 >> 0x1c;
    uVar7 = uVar7 << 4;
    uVar1 = uVar1 << 4 | uVar5;
    uVar3 = uVar3 - 4;
   }
   if ((uVar1 & 0xffc00000) == 0) {
    uVar5 = uVar7 >> 0x1f;
    uVar8 = uVar7 & 0x7fffffff;
    uVar7 = uVar7 << 2;
    uVar1 = (uVar1 << 1 | uVar5) << 1 | uVar8 >> 0x1e;
    uVar3 = uVar3 - 2;
   }
   if ((uVar1 & 0xff800000) == 0) {
    uVar5 = uVar7 >> 0x1f;
    uVar7 = uVar7 << 1;
    uVar1 = uVar1 << 1 | uVar5;
    uVar3 = uVar3 - 1;
   }
   if ((int)uVar3 < 1) {
    iVar12 = uVar3 - 1;
    if (iVar12 < -0x1f) {
     if (iVar12 != -0x20) {
      uVar1 = uVar1 >> (-(uVar3 + 0x1f) & 0x1f);
     }
     uVar3 = 0;
     uVar7 = uVar1;
     uVar1 = 0;
    }
    else {
     uVar7 = uVar7 >> (-iVar12 & 0x1fU) | uVar1 << (uVar3 + 0x1f & 0x1f);
     uVar3 = 0;
     uVar1 = uVar1 >> (-iVar12 & 0x1fU);
    }
   }
  }
  else {
   uVar7 = uVar2 + uVar6;
   uVar1 = uVar4 + uVar9 + (uint)CARRY4(uVar6,uVar2);
   if (0xffffff < (int)uVar1) {
    uVar7 = uVar7 >> 1 | uVar1 * -0x80000000 | (uint)((byte)uVar7 & 1);
    uVar3 = uVar3 + 1;
    uVar1 = uVar1 >> 1;
    if (uVar3 == 0x7ff) {
     return (double)((ulonglong)(uVar10 << 0x1f | 0x7ff00000) << 0x20);
    }
   }
  }
 }
LAB_fff7b90c:
 uVar5 = uVar7 >> 1;
 uVar8 = 0;
 if (((uVar5 & 2) != 0) && ((uVar5 & 5) != 0 || (uVar7 & 1) != 0)) {
  uVar8 = 2;
 }
 uVar7 = (uVar5 | uVar1 << 0x1f) >> 1 | (uVar1 >> 1) << 0x1f;
 uVar5 = (uVar1 >> 2 & 0xffdfffff | uVar3 << 0x15) + (uint)CARRY4(uVar8,uVar7);
 uVar1 = uVar5 >> 1 | uVar10 << 0x1f;
 uVar7 = uVar7 + uVar8 >> 1 | (uint)((byte)uVar5 & 1) << 0x1f;
LAB_fff7b93c:
 return (double)CONCAT44(uVar1,uVar7);
}

/* @@ 0xFFF7B83B sub_FFF7B83B | 622B | ghidra | callers(12): sub_FFF1AF5E, sub_FFF54111, sub_FFF5B1A0, sub_FFF5C7D2, sub_FFF7AC43 */
/* WARNING: Unknown calling convention */
double sub_FFF7B83B(double a1,double a2)
{
 uint uVar1;
 uint uVar2;
 uint uVar3;
 uint uVar4;
 uint uVar5;
 uint uVar6;
 uint uVar7;
 uint uVar8;
 uint uVar9;
 uint uVar10;
 uint uVar11;
 int iVar12;
 byte bVar13;
 bool bVar14;
 uVar3 = (uint)((ulonglong)a2 >> 0x20);
 uVar10 = (uint)((ulonglong)a1 >> 0x20);
 uVar1 = SUB84(a1,0) * 2;
 uVar4 = uVar10 << 1 | SUB84(a1,0) >> 0x1f;
 uVar6 = SUB84(a2,0) * 2;
 uVar8 = uVar3 << 1 | SUB84(a2,0) >> 0x1f;
 uVar10 = ((uint)((int)(uVar10 ^ uVar3) < 0) * -2 | (uint)(byte)((ulonglong)a1 >> 0x3f)) << 1 |
     (uint)(byte)((ulonglong)a2 >> 0x3f);
 if ((uVar4 < uVar8) || ((uVar8 == uVar4 && (uVar1 < uVar6)))) {
  uVar3 = uVar6;
  uVar9 = uVar8;
  uVar6 = uVar1;
  uVar8 = uVar4;
 }
 else {
  uVar10 = (int)uVar10 >> 1;
  uVar3 = uVar1;
  uVar9 = uVar4;
 }
 uVar4 = uVar9 >> 0x15;
 uVar11 = uVar8 >> 0x15;
 uVar1 = uVar9 & 0x1fffff;
 uVar8 = uVar8 & 0x1fffff;
 if (uVar4 == 0x7ff) {
  if (uVar1 != 0 || uVar3 != 0) {
   return NAN;
  }
  if (-1 < (int)uVar10) goto LAB_fff7b94c;
  if (uVar11 == 0x7ff) {
   return NAN;
  }
 }
 else {
  if (uVar11 == 0) {
   if (uVar8 == 0 && uVar6 == 0) {
    if (((uVar4 == 0) && (uVar1 == 0 && uVar3 == 0)) && ((int)uVar10 < 0)) {
     return (double)(CONCAT44(uVar9,uVar3) & 0x1fffffffffffff);
    }
    goto LAB_fff7b94c;
   }
   if (uVar4 == 0) {
    if (-1 < (int)uVar10) {
     bVar14 = CARRY4(uVar6,uVar3);
     uVar3 = uVar3 + uVar6;
     uVar1 = uVar1 + uVar8 + (uint)bVar14;
     uVar4 = (uint)(0x1fffff < uVar1);
     goto LAB_fff7b94c;
    }
    bVar14 = uVar3 < uVar6;
    uVar3 = uVar3 - uVar6;
    uVar1 = (uVar1 - uVar8) - (uint)bVar14;
    if (uVar1 != 0 || uVar3 != 0) goto LAB_fff7b94c;
    goto LAB_fff7b93c;
   }
   uVar9 = uVar6 >> 0x1f;
   uVar6 = uVar6 << 1;
   uVar9 = uVar8 << 1 | uVar9;
  }
  else {
   uVar9 = uVar8 | 0x200000;
  }
  uVar8 = (uVar3 & 0x7fffffff) >> 0x1e;
  uVar2 = uVar3 * 4;
  uVar5 = ((uVar1 | 0x200000) << 1 | uVar3 >> 0x1f) << 1 | uVar8;
  uVar7 = uVar6 * 4;
  uVar9 = (uVar9 << 1 | uVar6 >> 0x1f) << 1 | (uVar6 & 0x7fffffff) >> 0x1e;
  iVar12 = uVar11 - uVar4;
  if (iVar12 != 0) {
   if (iVar12 < -0x36) {
    uVar3 = ((uVar3 & 0x3fffffff) << 1 | uVar8 << 0x1f) >> 1 | (uVar3 >> 0x1f) << 0x1f;
LAB_fff7b94c:
    return (double)CONCAT44((uVar1 | uVar4 << 0x15) >> 1 | uVar10 << 0x1f,
                uVar3 >> 1 | (uint)((byte)uVar1 & 1) << 0x1f);
   }
   if (iVar12 < -0x1f) {
    uVar7 = uVar9 | uVar7 != 0;
    uVar8 = 0;
    uVar9 = uVar8;
    if (iVar12 == -0x20) goto LAB_fff7b8f5;
    uVar6 = uVar7 >> (-(iVar12 + 0x20) & 0x1fU);
    bVar13 = (byte)((-uVar7 ^ uVar7) >> (-(iVar12 + 0x20) & 0x1fU));
   }
   else {
    uVar1 = -iVar12;
    bVar13 = (byte)((uVar6 * -4 ^ uVar7) >> (uVar1 & 0x1f));
    uVar8 = uVar9 >> (uVar1 & 0x1f);
    uVar6 = uVar7 >> (uVar1 & 0x1f) | uVar9 << (iVar12 + 0x20U & 0x1f);
   }
   uVar7 = uVar6 | bVar13 & 1;
   uVar9 = uVar8;
  }
LAB_fff7b8f5:
  if ((int)uVar10 < 0) {
   uVar3 = uVar2 - uVar7;
   uVar1 = (uVar5 - uVar9) - (uint)(uVar2 < uVar7);
   uVar6 = uVar3;
   if (uVar1 == 0) {
    if (uVar3 == 0) {
     uVar1 = 0;
     uVar3 = 0;
     goto LAB_fff7b93c;
    }
    if ((uVar3 & 0xff000000) == 0) {
     uVar4 = uVar4 - 0x20;
     uVar6 = 0;
     uVar1 = uVar3;
    }
   }
   else if (0x7fffff < (int)uVar1) goto LAB_fff7b90c;
   uVar3 = uVar6;
   if ((uVar1 & 0xffffff00) == 0) {
    uVar1 = uVar1 << 0x10 | uVar6 >> 0x10;
    uVar4 = uVar4 - 0x10;
    uVar3 = uVar6 << 0x10;
   }
   if ((uVar1 & 0xffff0000) == 0) {
    uVar6 = uVar3 >> 0x18;
    uVar3 = uVar3 << 8;
    uVar1 = uVar1 << 8 | uVar6;
    uVar4 = uVar4 - 8;
   }
   if ((uVar1 & 0xfff00000) == 0) {
    uVar6 = uVar3 >> 0x1c;
    uVar3 = uVar3 << 4;
    uVar1 = uVar1 << 4 | uVar6;
    uVar4 = uVar4 - 4;
   }
   if ((uVar1 & 0xffc00000) == 0) {
    uVar6 = uVar3 >> 0x1f;
    uVar8 = uVar3 & 0x7fffffff;
    uVar3 = uVar3 << 2;
    uVar1 = (uVar1 << 1 | uVar6) << 1 | uVar8 >> 0x1e;
    uVar4 = uVar4 - 2;
   }
   if ((uVar1 & 0xff800000) == 0) {
    uVar6 = uVar3 >> 0x1f;
    uVar3 = uVar3 << 1;
    uVar1 = uVar1 << 1 | uVar6;
    uVar4 = uVar4 - 1;
   }
   if ((int)uVar4 < 1) {
    iVar12 = uVar4 - 1;
    if (iVar12 < -0x1f) {
     if (iVar12 != -0x20) {
      uVar1 = uVar1 >> (-(uVar4 + 0x1f) & 0x1f);
     }
     uVar4 = 0;
     uVar3 = uVar1;
     uVar1 = 0;
    }
    else {
     uVar3 = uVar3 >> (-iVar12 & 0x1fU) | uVar1 << (uVar4 + 0x1f & 0x1f);
     uVar4 = 0;
     uVar1 = uVar1 >> (-iVar12 & 0x1fU);
    }
   }
  }
  else {
   uVar3 = uVar2 + uVar7;
   uVar1 = uVar5 + uVar9 + (uint)CARRY4(uVar7,uVar2);
   if (0xffffff < (int)uVar1) {
    uVar3 = uVar3 >> 1 | uVar1 * -0x80000000 | (uint)((byte)uVar3 & 1);
    uVar4 = uVar4 + 1;
    uVar1 = uVar1 >> 1;
    if (uVar4 == 0x7ff) {
     return (double)((ulonglong)(uVar10 << 0x1f | 0x7ff00000) << 0x20);
    }
   }
  }
 }
LAB_fff7b90c:
 uVar6 = uVar3 >> 1;
 uVar8 = 0;
 if (((uVar6 & 2) != 0) && ((uVar6 & 5) != 0 || (uVar3 & 1) != 0)) {
  uVar8 = 2;
 }
 uVar3 = (uVar6 | uVar1 << 0x1f) >> 1 | (uVar1 >> 1) << 0x1f;
 uVar6 = (uVar1 >> 2 & 0xffdfffff | uVar4 << 0x15) + (uint)CARRY4(uVar8,uVar3);
 uVar1 = uVar6 >> 1 | uVar10 << 0x1f;
 uVar3 = uVar3 + uVar8 >> 1 | (uint)((byte)uVar6 & 1) << 0x1f;
LAB_fff7b93c:
 return (double)CONCAT44(uVar1,uVar3);
}

/* @@ 0xFFF7BAA9 sub_FFF7BAA9 | 91B | ghidra | callers(5): sub_FFF54111, sub_FFF7AFB4, sub_FFF7B4D3, sub_FFF7C0B4, sub_FFF7C919 */
/* WARNING: Unknown calling convention */
int sub_FFF7BAA9(double a1,double a2)
{
 uint uVar1;
 uint uVar2;
 uint uVar3;
 uint uVar4;
 uVar3 = (uint)((ulonglong)a2 >> 0x20);
 uVar1 = (uint)((ulonglong)a1 >> 0x20);
 uVar2 = uVar1 & 0xfffff;
 uVar4 = uVar3 & 0xfffff;
 if ((uVar1 & 0x7ff00000) == 0x7ff00000) {
  if (((ulonglong)a1 & 0xfffff00000000) != 0 || SUB84(a1,0) != 0) {
   return 0;
  }
  uVar2 = 0;
 }
 if ((uVar3 & 0x7ff00000) == 0x7ff00000) {
  if (((ulonglong)a2 & 0xfffff00000000) != 0 || SUB84(a2,0) != 0) {
   return 0;
  }
  uVar4 = 0;
 }
 if (((ulonglong)a1 & 0x7ff0000000000000) == 0) {
  if (((ulonglong)a2 & 0x7ff0000000000000) != 0) {
   return 0;
  }
  if (uVar2 == SUB84(a1,0)) {
   if (uVar4 == 0 && SUB84(a2,0) == 0) {
    return 1;
   }
   return 0;
  }
 }
 if (a1 == a2) {
  return 1;
 }
 return 0;
}

/* @@ 0xFFF7BB04 sub_FFF7BB04 | 116B | ghidra | callers(3): sub_FFF5B1A0, sub_FFF7ADB7, sub_FFF7C0B4 */
/* WARNING: Unknown calling convention */
int sub_FFF7BB04(double a1,double a2)
{
 uint uVar1;
 uint uVar2;
 uint uVar3;
 uint uVar4;
 uint uVar5;
 uint uVar6;
 uVar5 = (uint)((ulonglong)a2 >> 0x20);
 uVar4 = SUB84(a2,0);
 uVar2 = (uint)((ulonglong)a1 >> 0x20);
 uVar1 = SUB84(a1,0);
 uVar3 = uVar2 & 0xfffff;
 uVar6 = uVar5 & 0xfffff;
 if ((uVar2 & 0x7ff00000) == 0x7ff00000) {
  if (((ulonglong)a1 & 0xfffff00000000) != 0 || uVar1 != 0) {
   return 0;
  }
  uVar3 = 0;
 }
 if ((uVar5 & 0x7ff00000) == 0x7ff00000) {
  if (((ulonglong)a2 & 0xfffff00000000) != 0 || uVar4 != 0) {
   return 0;
  }
  uVar6 = 0;
 }
 if ((((((ulonglong)a1 & 0x7ff0000000000000) == 0) && (((ulonglong)a2 & 0x7ff0000000000000) == 0))
   && (uVar3 == 0 && uVar1 == 0)) && (uVar6 == 0 && uVar4 == 0)) {
  return 0;
 }
 if ((int)(uVar5 ^ uVar2) < 0) {
  return (uint)(-1 < (longlong)a1);
 }
 if (((ulonglong)a1 & 0x8000000000000000) == 0) {
  return (uint)(uVar5 <= uVar2 && (uVar4 < uVar1 || uVar5 != uVar2));
 }
 return (uint)(uVar2 <= uVar5 && (uVar1 < uVar4 || uVar2 != uVar5));
}

/* @@ 0xFFF7BB78 sub_FFF7BB78 | 120B | ghidra | callers(5): isr_vec_104, sub_FFF54111, sub_FFF5B1A0, sub_FFF5C7D2, sub_FFF7C919 */
/* WARNING: Unknown calling convention */
int sub_FFF7BB78(double a1,double a2)
{
 uint uVar1;
 uint uVar2;
 uint uVar3;
 uint uVar4;
 uint uVar5;
 uint uVar6;
 uVar5 = (uint)((ulonglong)a2 >> 0x20);
 uVar4 = SUB84(a2,0);
 uVar2 = (uint)((ulonglong)a1 >> 0x20);
 uVar1 = SUB84(a1,0);
 uVar3 = uVar2 & 0xfffff;
 uVar6 = uVar5 & 0xfffff;
 if ((uVar2 & 0x7ff00000) == 0x7ff00000) {
  if (((ulonglong)a1 & 0xfffff00000000) != 0 || uVar1 != 0) {
   return 1;
  }
  uVar3 = 0;
 }
 if ((uVar5 & 0x7ff00000) == 0x7ff00000) {
  if (((ulonglong)a2 & 0xfffff00000000) != 0 || uVar4 != 0) {
   return 1;
  }
  uVar6 = 0;
 }
 if ((((((ulonglong)a1 & 0x7ff0000000000000) == 0) && (((ulonglong)a2 & 0x7ff0000000000000) == 0))
   && (uVar3 == 0 && uVar1 == 0)) && (uVar6 == 0 && uVar4 == 0)) {
  return 1;
 }
 if ((int)(uVar5 ^ uVar2) < 0) {
  return (uint)(-1 < (longlong)a2);
 }
 if (((ulonglong)a1 & 0x8000000000000000) == 0) {
  return (uint)(uVar2 <= uVar5 &&
        (uVar1 <= uVar4 && (((ulonglong)a1 & 0x8000000000000000) == 0 || uVar1 != uVar4) ||
        uVar2 != uVar5));
 }
 return (uint)(uVar5 <= uVar2 && (uVar4 <= uVar1 || uVar5 != uVar2));
}

/* @@ 0xFFF7BBF0 sub_FFF7BBF0 | 116B | ghidra | callers(9): sub_FFF1AF5E, sub_FFF54111, sub_FFF5B1A0, sub_FFF5C7D2, sub_FFF7AFB4 */
/* WARNING: Unknown calling convention */
int sub_FFF7BBF0(double a1,double a2)
{
 uint uVar1;
 uint uVar2;
 uint uVar3;
 uint uVar4;
 uint uVar5;
 uint uVar6;
 uVar5 = (uint)((ulonglong)a2 >> 0x20);
 uVar4 = SUB84(a2,0);
 uVar2 = (uint)((ulonglong)a1 >> 0x20);
 uVar1 = SUB84(a1,0);
 uVar3 = uVar2 & 0xfffff;
 uVar6 = uVar5 & 0xfffff;
 if ((uVar2 & 0x7ff00000) == 0x7ff00000) {
  if (((ulonglong)a1 & 0xfffff00000000) != 0 || uVar1 != 0) {
   return 1;
  }
  uVar3 = 0;
 }
 if ((uVar5 & 0x7ff00000) == 0x7ff00000) {
  if (((ulonglong)a2 & 0xfffff00000000) != 0 || uVar4 != 0) {
   return 1;
  }
  uVar6 = 0;
 }
 if ((((((ulonglong)a1 & 0x7ff0000000000000) == 0) && (((ulonglong)a2 & 0x7ff0000000000000) == 0))
   && (uVar3 == 0 && uVar1 == 0)) && (uVar6 == 0 && uVar4 == 0)) {
  return 0;
 }
 if ((int)(uVar5 ^ uVar2) < 0) {
  return (uint)(-1 < (longlong)a2);
 }
 if (((ulonglong)a1 & 0x8000000000000000) == 0) {
  return (uint)(uVar2 <= uVar5 && (uVar1 < uVar4 || uVar2 != uVar5));
 }
 return (uint)(uVar5 <= uVar2 && (uVar4 < uVar1 || uVar5 != uVar2));
}

/* @@ 0xFFF7BC64 sub_FFF7BC64 | 61B | ghidra | callers(4): sub_FFF5B1A0, sub_FFF5C7D2, sub_FFF7B389, sub_FFF7B4D3 */
/* WARNING: Unknown calling convention */
double sub_FFF7BC64(int a1)
{
 byte bVar1;
 uint uVar2;
 int iVar3;
 int iVar4;
 bool bVar5;
 if (a1 == 0) {
  return 0.0;
 }
 bVar5 = a1 < 0;
 if (bVar5) {
  a1 = -a1;
 }
 iVar3 = 0x41f;
 do {
  bVar1 = (byte)((uint)a1 >> 0x18);
  uVar2 = a1 << 1;
  iVar4 = iVar3 + -1;
  if ((bool)(bVar1 >> 7)) break;
  uVar2 = a1 << 2;
  iVar4 = iVar3 + -2;
  if ((bool)((bVar1 & 0x7f) >> 6)) break;
  uVar2 = a1 << 3;
  iVar4 = iVar3 + -3;
  if ((bool)((bVar1 & 0x3f) >> 5)) break;
  iVar3 = iVar3 + -4;
  a1 = a1 << 4;
  uVar2 = a1;
  iVar4 = iVar3;
 } while (!(bool)((bVar1 & 0x1f) >> 4));
 return (double)CONCAT44(uVar2 >> 0xc | iVar4 << 0x14 | (uint)bVar5 << 0x1f,uVar2 << 0x14);
}

/* @@ 0xFFF7BCA1 sub_FFF7BCA1 | 48B | ghidra | callers(5): isr_vec_104, sub_FFF1769D, sub_FFF4068F, sub_FFF5B1A0, sub_FFF5C7D2 */
/* WARNING: Unknown calling convention */
double sub_FFF7BCA1(uint a1)
{
 byte bVar1;
 uint uVar2;
 int iVar3;
 int iVar4;
 if (a1 == 0) {
  return 0.0;
 }
 iVar3 = 0x41f;
 do {
  bVar1 = (byte)(a1 >> 0x18);
  uVar2 = a1 << 1;
  iVar4 = iVar3 + -1;
  if ((bool)(bVar1 >> 7)) break;
  uVar2 = a1 << 2;
  iVar4 = iVar3 + -2;
  if ((bool)((bVar1 & 0x7f) >> 6)) break;
  uVar2 = a1 << 3;
  iVar4 = iVar3 + -3;
  if ((bool)((bVar1 & 0x3f) >> 5)) break;
  iVar3 = iVar3 + -4;
  a1 = a1 << 4;
  uVar2 = a1;
  iVar4 = iVar3;
 } while (!(bool)((bVar1 & 0x1f) >> 4));
 return (double)CONCAT44(uVar2 >> 0xc | iVar4 << 0x14,uVar2 << 0x14);
}

/* @@ 0xFFF7BCD1 sub_FFF7BCD1 | 136B | ghidra | callers(6): sub_FFF1769D, sub_FFF4068F, sub_FFF5B1A0, sub_FFF5C7D2, sub_FFF7B389 */
/* WARNING: Unknown calling convention */
uint sub_FFF7BCD1(double a1)
{
 uint uVar1;
 uint uVar2;
 int iVar3;
 uVar1 = (uint)((ulonglong)a1 >> 0x20);
 uVar2 = uVar1 >> 0x14 & 0x7ff;
 iVar3 = uVar2 - 0x3ff;
 if (iVar3 < 0) {
  return 0;
 }
 if ((iVar3 < 0x20) && ((uVar1 & 0xfff00000) != 0xc1e00000)) {
  uVar1 = uVar1 & 0xfffff | 0x100000;
  uVar2 = uVar2 - 0x413;
  if (uVar2 != 0) {
   if (-1 < (int)uVar2) {
    uVar1 = SUB84(a1,0) >> (0x20 - uVar2 & 0x1f) | uVar1 << (uVar2 & 0x1f);
    if ((longlong)a1 < 0) {
     return -uVar1;
    }
    return uVar1;
   }
   uVar1 = uVar1 >> (-uVar2 & 0x1f);
  }
  if ((longlong)a1 < 0) {
   uVar1 = -uVar1;
  }
 }
 else {
  uVar1 = 0xffffffff;
  if ((longlong)a1 < 0) {
   return 0x80000000;
  }
 }
 return uVar1;
}

/* @@ 0xFFF7BCD4 sub_FFF7BCD4 | 133B | ghidra | callers(0):  */
/* WARNING: Unknown calling convention */
int sub_FFF7BCD4(double a1)
{
 uint uVar1;
 uint uVar2;
 int iVar3;
 uVar1 = (uint)((ulonglong)a1 >> 0x20);
 uVar2 = uVar1 >> 0x14 & 0x7ff;
 iVar3 = uVar2 - 0x3ff;
 if (iVar3 < 0) {
  return 0;
 }
 if (iVar3 < 0x1f) {
  if ((uVar1 & 0xfff00000) == 0xc1e00000) {
   uVar1 = 0xffffffff;
   if ((longlong)a1 < 0) {
    return -0x80000000;
   }
  }
  else {
   uVar1 = uVar1 & 0xfffff | 0x100000;
   uVar2 = uVar2 - 0x413;
   if (uVar2 != 0) {
    if (-1 < (int)uVar2) {
     uVar1 = SUB84(a1,0) >> (0x20 - uVar2 & 0x1f) | uVar1 << (uVar2 & 0x1f);
     if ((longlong)a1 < 0) {
      return -uVar1;
     }
     return uVar1;
    }
    uVar1 = uVar1 >> (-uVar2 & 0x1f);
   }
   if ((longlong)a1 < 0) {
    uVar1 = -uVar1;
   }
  }
 }
 else {
  uVar1 = 0x7fffffff;
  if ((longlong)a1 < 0) {
   return -0x80000000;
  }
 }
 return uVar1;
}

/* @@ 0xFFF7BD59 sub_FFF7BD59 | 497B | ghidra | callers(14): sub_FFF1AF5E, sub_FFF54111, sub_FFF5B1A0, sub_FFF5C7D2, sub_FFF7AC43 */
/* WARNING: Unknown calling convention */
double sub_FFF7BD59(double a1,double a2)
{
 longlong lVar1;
 longlong lVar2;
 ulonglong uVar3;
 uint uVar4;
 uint uVar5;
 uint uVar6;
 uint uVar7;
 uint uVar8;
 uint uVar9;
 uint uVar10;
 uint uVar11;
 uint uVar12;
 int iVar13;
 int iVar14;
 uint uVar15;
 uVar10 = (uint)((ulonglong)a2 >> 0x20);
 uVar8 = (uint)((ulonglong)a1 >> 0x20);
 uVar15 = (uint)((int)(uVar8 ^ uVar10) < 0);
 uVar4 = SUB84(a1,0) * 2;
 uVar6 = uVar8 << 1 | SUB84(a1,0) >> 0x1f;
 uVar8 = SUB84(a2,0) * 2;
 uVar10 = uVar10 << 1 | SUB84(a2,0) >> 0x1f;
 if ((uVar6 < uVar10) || ((uVar5 = uVar4, uVar11 = uVar6, uVar10 == uVar6 && (uVar4 < uVar8)))) {
  uVar5 = uVar8;
  uVar11 = uVar10;
  uVar8 = uVar4;
  uVar10 = uVar6;
 }
 uVar6 = uVar11 >> 0x15;
 uVar4 = uVar10 >> 0x15;
 uVar10 = uVar10 & 0x1fffff;
 if (uVar6 == 0x7ff) {
  if (((uVar11 & 0x1fffff) != 0 || uVar5 != 0) || ((uVar10 == 0 && uVar8 == 0) && uVar4 == 0)) {
   return NAN;
  }
 }
 else {
  if (uVar4 == 0) {
   if ((uVar10 == 0 && uVar8 == 0) || (uVar6 == 0)) goto LAB_fff7be83;
   uVar4 = 1;
   uVar7 = uVar8;
   if ((uVar10 == 0) && ((uVar8 & 0xffc00000) == 0)) {
    uVar4 = 0xffffffe1;
    uVar7 = 0;
    uVar10 = uVar8;
   }
   uVar8 = uVar7;
   if ((uVar10 & 0xffffffc0) == 0) {
    uVar7 = uVar8 >> 0x10;
    uVar8 = uVar8 << 0x10;
    uVar10 = uVar10 << 0x10 | uVar7;
    uVar4 = uVar4 - 0x10;
   }
   if ((uVar10 & 0xffffc000) == 0) {
    uVar7 = uVar8 >> 0x18;
    uVar8 = uVar8 << 8;
    uVar10 = uVar10 << 8 | uVar7;
    uVar4 = uVar4 - 8;
   }
   if ((uVar10 & 0xfffc0000) == 0) {
    uVar7 = uVar8 >> 0x1c;
    uVar8 = uVar8 << 4;
    uVar10 = uVar10 << 4 | uVar7;
    uVar4 = uVar4 - 4;
   }
   if ((uVar10 & 0xfff00000) == 0) {
    uVar7 = uVar8 >> 0x1f;
    uVar9 = uVar8 & 0x7fffffff;
    uVar8 = uVar8 << 2;
    uVar10 = (uVar10 << 1 | uVar7) << 1 | uVar9 >> 0x1e;
    uVar4 = uVar4 - 2;
   }
   if ((uVar10 & 0xffe00000) == 0) {
    uVar7 = uVar8 >> 0x1f;
    uVar8 = uVar8 << 1;
    uVar10 = uVar10 << 1 | uVar7;
    uVar4 = uVar4 - 1;
   }
  }
  else {
   uVar10 = uVar10 | 0x200000;
  }
  uVar7 = uVar11 & 0x1fffff | 0x200000;
  iVar13 = uVar6 + uVar4 + -0x3ff;
  lVar2 = (ulonglong)uVar7 * (ulonglong)uVar8 + ((ulonglong)uVar8 * (ulonglong)uVar5 >> 0x20);
  uVar11 = (uint)((ulonglong)lVar2 >> 0x20);
  lVar1 = (ulonglong)uVar10 * (ulonglong)uVar5;
  uVar9 = (uint)((ulonglong)lVar1 >> 0x20);
  uVar3 = lVar2 + lVar1;
  lVar1 = (ulonglong)uVar10 * (ulonglong)uVar7 +
      (ulonglong)
      CONCAT14(CARRY4(uVar11,uVar9) ||
          CARRY4(uVar11 + uVar9,(uint)CARRY4((uint)lVar1,(uint)lVar2)),
          (int)(uVar3 >> 0x20));
  uVar11 = (uint)lVar1;
  uVar12 = (uint)uVar3 >> 0x10;
  uVar7 = uVar11 >> 0x10;
  uVar9 = uVar7 | (int)((ulonglong)lVar1 >> 0x20) * 0x10000;
  uVar10 = uVar9 >> 4;
  uVar11 = (uVar12 | uVar11 * 0x10000) >> 4 | uVar7 << 0x1c;
  uVar8 = uVar11 | ((uVar12 & 0xf) != 0 ||
          ((uVar3 & 0xffff) != 0 || (int)((ulonglong)uVar8 * (ulonglong)uVar5) != 0));
  if (0x7fffff < uVar10) {
   uVar8 = uVar11 >> 1 | uVar10 << 0x1f | (uint)((byte)uVar8 & 1);
   iVar13 = uVar6 + uVar4 + -0x3fe;
   uVar10 = uVar9 >> 5;
  }
  if (iVar13 < 0x7ff) {
   if (iVar13 < 1) {
    if (iVar13 < -0x35) {
LAB_fff7be83:
     return (double)((ulonglong)(uVar15 * -0x80000000) << 0x20);
    }
    iVar14 = iVar13 + -1;
    uVar4 = uVar10;
    if (iVar14 < -0x1f) {
     uVar8 = uVar10 | uVar8 != 0;
     iVar14 = iVar13 + 0x1f;
     uVar4 = 0;
    }
    uVar10 = uVar4 >> (-iVar14 & 0x1fU);
    uVar8 = uVar8 >> (-iVar14 & 0x1fU) | uVar4 << (iVar14 + 0x20U & 0x1f);
    iVar13 = 0;
   }
   uVar4 = 0;
   if (((uVar8 & 2) != 0) && ((uVar8 & 5) != 0)) {
    uVar4 = 2;
   }
   uVar6 = uVar8 >> 1 | uVar10 << 0x1f;
   uVar8 = (uVar10 >> 1 & 0xffdfffff | iVar13 << 0x15) + (uint)CARRY4(uVar4,uVar6);
   return (double)CONCAT44(uVar8 >> 1 | uVar15 * -0x80000000,
               uVar6 + uVar4 >> 1 | (uint)((byte)uVar8 & 1) << 0x1f);
  }
 }
 return (double)((ulonglong)(uVar15 * -0x80000000 | 0x7ff00000) << 0x20);
}

/* @@ 0xFFF7BF4A sub_FFF7BF4A | 362B | ghidra | callers(1): sub_FFF7C0B4 */
/* WARNING: Unknown calling convention */
double sub_FFF7BF4A(double a1)
{
 double dVar1;
 double dVar2;
 dVar1 = sub_FFF7BD59(a1,a1);
 dVar2 = sub_FFF7BD59(0.03176179900802851,dVar1);
 dVar2 = sub_FFF7B83B(-0.015998442264688165,dVar2);
 dVar2 = sub_FFF7BD59(dVar2,dVar1);
 dVar2 = sub_FFF7B83B(0.019380699448302275,dVar2);
 dVar2 = sub_FFF7BD59(dVar2,dVar1);
 dVar2 = sub_FFF7B83B(0.006583064985029343,dVar2);
 dVar2 = sub_FFF7BD59(dVar2,dVar1);
 dVar2 = sub_FFF7B83B(0.012156256544304501,dVar2);
 dVar2 = sub_FFF7BD59(dVar2,dVar1);
 dVar2 = sub_FFF7B83B(0.013887231158013437,dVar2);
 dVar2 = sub_FFF7BD59(dVar2,dVar1);
 dVar2 = sub_FFF7B83B(0.01735950183060853,dVar2);
 dVar2 = sub_FFF7BD59(dVar2,dVar1);
 dVar2 = sub_FFF7B83B(0.022371771442767675,dVar2);
 dVar2 = sub_FFF7BD59(dVar2,dVar1);
 dVar2 = sub_FFF7B83B(0.030381958588206873,dVar2);
 dVar2 = sub_FFF7BD59(dVar2,dVar1);
 dVar2 = sub_FFF7B83B(0.04464285684114634,dVar2);
 dVar2 = sub_FFF7BD59(dVar2,dVar1);
 dVar2 = sub_FFF7B83B(0.07500000000322583,dVar2);
 dVar2 = sub_FFF7BD59(dVar2,dVar1);
 dVar2 = sub_FFF7B83B(0.1666666666666546,dVar2);
 dVar1 = sub_FFF7BD59(dVar2,dVar1);
 dVar1 = sub_FFF7B83B(dVar1,1.0);
 dVar1 = sub_FFF7BD59(dVar1,a1);
 return dVar1;
}

/* @@ 0xFFF7C0B4 sub_FFF7C0B4 | 288B | ghidra | callers(1): sub_FFF7ADB7 */
/* WARNING: Unknown calling convention */
double sub_FFF7C0B4(double a1)
{
 int iVar1;
 double a2;
 double dVar2;
 uint local_18;
 undefined4 local_14;
 undefined8 local_10;
 local_18 = (uint)((ulonglong)a1 >> 0x20);
 if ((local_18 & 0x7ff00000) != 0x7ff00000) {
  iVar1 = sub_FFF7BAA9(a1,0.0);
  if (iVar1 != 0) {
   return a1;
  }
  local_14 = SUB84(a1,0);
  iVar1 = sub_FFF7BBF0(a1,0.0);
  local_10._0_4_ = local_18;
  if (iVar1 != 0) {
   local_10._0_4_ = local_18 ^ 0x80000000;
  }
  local_10 = (double)CONCAT44(local_10._0_4_,local_14);
  iVar1 = sub_FFF7BBF0(local_10,0.5);
  if (iVar1 != 0) {
   dVar2 = sub_FFF7BF4A(a1);
   return dVar2;
  }
  iVar1 = sub_FFF7BB04(local_10,1.0);
  if (iVar1 == 0) {
   dVar2 = sub_FFF7B834(1.0,a1);
   a2 = sub_FFF7B83B(a1,1.0);
   dVar2 = sub_FFF7BD59(dVar2,a2);
   dVar2 = sub_FFF7C385(dVar2);
   iVar1 = sub_FFF7BAA9(dVar2,0.0);
   if (iVar1 == 0) {
    dVar2 = sub_FFF7B729(a1,dVar2);
    dVar2 = sub_FFF7AFB4(dVar2);
    return dVar2;
   }
   iVar1 = sub_FFF7BBF0(a1,0.0);
   local_10 = 1.5707963267948966;
   if (iVar1 != 0) {
    local_10 = -1.5707963267948966;
   }
   return local_10;
  }
 }
 DAT_00002c0c = 0x21;
 dVar2 = sub_FFF7C451();
 return dVar2;
}

/* @@ 0xFFF7C1D4 sub_FFF7C1D4 | 68B | ghidra | callers(2): sub_FFF7B349, sub_FFF7B493 */
/* WARNING: Unknown calling convention */
double sub_FFF7C1D4(double a1,double a2)
{
 int iVar1;
 uint extraout_R2;
 uint auStack_c [3];
 iVar1 = sub_FFF7C919(SUB84(a1,0),(uint)((ulonglong)a1 >> 0x20),SUB84(a2,0),
           (uint)((ulonglong)a2 >> 0x20),auStack_c);
 if ((extraout_R2 & 0x7ff00000) == 0x7ff00000) {
  if (((extraout_R2 & 0xfffff) == 0) && (iVar1 == 0)) {
   DAT_00002c0c = 0x22;
  }
  else {
   DAT_00002c0c = 0x21;
  }
 }
 return (double)CONCAT44(extraout_R2,iVar1);
}

/* @@ 0xFFF7C218 sub_FFF7C218 | 13B | ghidra | callers(2): sub_FFF7C2BD, sub_FFF7C385 */
undefined4 sub_FFF7C218(uint param_1,uint param_2)
{
 longlong lVar1;
 lVar1 = sub_FFF7CB76((ulonglong)param_1,(ulonglong)param_2);
 return (int)((ulonglong)lVar1 >> 0x20);
}

/* @@ 0xFFF7C225 sub_FFF7C225 | 17B | ghidra | callers(1): sub_FFF7C2BD */
undefined4 sub_FFF7C225(int param_1,int param_2)
{
 longlong lVar1;
 lVar1 = sub_FFF7CB76((longlong)param_1,(longlong)param_2);
 return (int)((ulonglong)lVar1 >> 0x20);
}

/* @@ 0xFFF7C236 sub_FFF7C236 | 135B | ghidra | callers(1): sub_FFF7C385 */
/* WARNING: Unknown calling convention */
double sub_FFF7C236(double a1)
{
 uint uVar1;
 int iVar2;
 int iVar3;
 double dVar4;
 undefined4 local_8;
 iVar2 = (int)((ulonglong)a1 >> 0x20);
 uVar1 = SUB84(a1,0);
 iVar3 = ((uVar1 & 0x7fffffff) >> 0x14) - 0x3fe;
 dVar4 = a1;
 if ((int)uVar1 < 0) {
  if ((((ulonglong)a1 & 0x7fffffff) == 0) && (iVar2 == 0)) goto LAB_fff7c2b9;
 }
 else {
  if (iVar3 != 0x401) {
   dVar4 = (double)CONCAT44(iVar3,iVar2);
   if (iVar3 == -0x3fe) {
    if (a1 == 0.0) {
     dVar4 = 0.0;
    }
    else {
     dVar4 = sub_FFF7CAF8(CONCAT44(uVar1,iVar2));
     dVar4 = sub_FFF7C385(dVar4);
     dVar4 = sub_FFF7C8D9(dVar4,-0x219);
     local_8 = (undefined4)((ulonglong)dVar4 >> 0x20);
     dVar4 = (double)CONCAT44(SUB84(dVar4,0),local_8);
    }
   }
   goto LAB_fff7c2b9;
  }
  if ((((ulonglong)a1 & 0xfffff) == 0) && (iVar2 == 0)) {
   DAT_00002c0c = 0x22;
   goto LAB_fff7c2b9;
  }
 }
 DAT_00002c0c = 0x21;
 dVar4 = 1.06073886279331e-314;
LAB_fff7c2b9:
 return (double)CONCAT44(SUB84(dVar4,0),(int)((ulonglong)dVar4 >> 0x20));
}

/* @@ 0xFFF7C2BD sub_FFF7C2BD | 200B | ghidra | callers(1): sub_FFF7C385 */
uint sub_FFF7C2BD(uint param_1,uint param_2)
{
 uint uVar1;
 int iVar2;
 uint uVar3;
 uVar1 = param_1 ^ 0x80000000;
 iVar2 = sub_FFF7C225(0x3ce000ea,uVar1);
 iVar2 = sub_FFF7C225(iVar2 + -0x45d65641,uVar1);
 iVar2 = sub_FFF7C225(iVar2 + 0x267782e6,uVar1);
 iVar2 = sub_FFF7C225(iVar2 + -0x1679e291,uVar1);
 uVar3 = (iVar2 + 0x16948421) * 8;
 uVar1 = sub_FFF7C218(param_1,uVar3);
 iVar2 = sub_FFF7C218(uVar1,uVar3);
 uVar1 = ~(iVar2 << 2);
 iVar2 = sub_FFF7C225(0x2800425c,uVar1);
 iVar2 = sub_FFF7C225(iVar2 + 0x30003958,uVar1);
 iVar2 = sub_FFF7C225(iVar2 + 0x3fffffff,uVar1);
 uVar1 = sub_FFF7C218(uVar3,iVar2 + 0x7fffffff);
 iVar2 = sub_FFF7C218(uVar1 << 1,param_1);
 uVar3 = iVar2 * 2;
 iVar2 = sub_FFF7C218(uVar3,uVar3);
 uVar3 = (param_1 - (iVar2 + (uint)(param_2 < uVar3 * uVar3))) * 0x4000000 |
     param_2 - uVar3 * uVar3 >> 6;
 iVar2 = sub_FFF7C225(uVar1 & 0x7fffffff,uVar3);
 return iVar2 << 7 | (uVar1 & 0x7fffffff) * uVar3 >> 0x19;
}

/* @@ 0xFFF7C385 sub_FFF7C385 | 204B | ghidra | callers(3): sub_FFF7AC43, sub_FFF7C0B4, sub_FFF7C236 */
/* WARNING: Unknown calling convention */
double sub_FFF7C385(double a1)
{
 uint uVar1;
 uint uVar2;
 int iVar3;
 uint extraout_R2;
 uint uVar4;
 uint uVar5;
 uint uVar6;
 uint uVar7;
 undefined8 local_2c;
 uVar2 = SUB84(a1,0);
 uVar1 = (uint)((ulonglong)a1 >> 0x20);
 if (((int)uVar1 >> 0x14) - 1U < 0x7fe) {
  uVar4 = (uVar1 & 0x7fffffff) >> 0x14;
  uVar7 = uVar4 - 0x3fe;
  uVar1 = uVar1 << 0xb | 0x80000000 | uVar2 >> 0x15;
  uVar6 = uVar2 << 0xb;
  if ((uVar7 & 1) != 0) {
   uVar6 = (uVar2 & 0x1fffff) << 10 | (uVar2 >> 0x15) << 0x1f;
   uVar1 = uVar1 >> 1;
   uVar7 = uVar4 - 0x3fd;
  }
  uVar1 = sub_FFF7C2BD(uVar1,uVar6);
  uVar2 = uVar1 & 0xfffffc00 | 0x400;
  iVar3 = sub_FFF7C218(extraout_R2,uVar2);
  uVar4 = sub_FFF7C218(uVar2,uVar2);
  uVar5 = extraout_R2 * uVar2 * 2 + uVar4;
  uVar2 = (uint)(-1 < (int)(uVar6 - (extraout_R2 * extraout_R2 + (uint)(uVar5 < uVar4) +
                   (iVar3 << 1 | extraout_R2 * uVar2 >> 0x1f) |
                   (uint)(uVar5 != 0 || uVar2 * uVar2 != 0))));
  uVar1 = (uVar1 >> 0xb | extraout_R2 << 0x15) + uVar2;
  iVar3 = (extraout_R2 >> 0xb) + ((uVar7 >> 1) + 0x3fd) * 0x100000;
  if (uVar1 < uVar2) {
   iVar3 = iVar3 + 1;
  }
  local_2c = (double)CONCAT44(iVar3,uVar1);
 }
 else {
  local_2c = sub_FFF7C236((double)CONCAT44(uVar2,uVar1));
 }
 return local_2c;
}

/* @@ 0xFFF7C451 sub_FFF7C451 | 17B | ghidra | callers(5): sub_FFF7ADB7, sub_FFF7AF85, sub_FFF7B349, sub_FFF7B493, sub_FFF7C0B4 */
/* WARNING: Unknown calling convention */
double sub_FFF7C451(void)
{
 return NAN;
}

/* @@ 0xFFF7C462 sub_FFF7C462 | 220B | ghidra | callers(3): sub_FFF7B389, sub_FFF7B4D3, sub_FFF7C53E */
/* WARNING: Unknown calling convention */
double sub_FFF7C462(double a1)
{
 double dVar1;
 double dVar2;
 dVar1 = sub_FFF7BD59(a1,a1);
 dVar2 = sub_FFF7BD59(-1.1357405540113226e-11,dVar1);
 dVar2 = sub_FFF7B83B(2.087568144376293e-09,dVar2);
 dVar2 = sub_FFF7BD59(dVar2,dVar1);
 dVar2 = sub_FFF7B83B(-2.755731406054636e-07,dVar2);
 dVar2 = sub_FFF7BD59(dVar2,dVar1);
 dVar2 = sub_FFF7B83B(2.4801587288558698e-05,dVar2);
 dVar2 = sub_FFF7BD59(dVar2,dVar1);
 dVar2 = sub_FFF7B83B(-0.0013888888888872887,dVar2);
 dVar2 = sub_FFF7BD59(dVar2,dVar1);
 dVar2 = sub_FFF7B83B(0.041666666666666595,dVar2);
 dVar2 = sub_FFF7BD59(dVar2,dVar1);
 dVar2 = sub_FFF7B83B(-0.5,dVar2);
 dVar1 = sub_FFF7BD59(dVar2,dVar1);
 dVar1 = sub_FFF7B83B(dVar1,1.0);
 return dVar1;
}

/* @@ 0xFFF7C53E sub_FFF7C53E | 11B | ghidra | callers(2): sub_FFF7B389, sub_FFF7B4D3 */
/* WARNING: Unknown calling convention */
double sub_FFF7C53E(double a1)
{
 double dVar1;
 dVar1 = sub_FFF7C462(a1);
 return -dVar1;
}

/* @@ 0xFFF7C549 sub_FFF7C549 | 206B | ghidra | callers(2): sub_FFF7B389, sub_FFF7B4D3 */
/* WARNING: Unknown calling convention */
double sub_FFF7C549(double a1)
{
 double dVar1;
 double dVar2;
 dVar1 = sub_FFF7BD59(a1,a1);
 dVar2 = sub_FFF7BD59(1.5895773535458025e-10,dVar1);
 dVar2 = sub_FFF7B83B(-2.50507395287685e-08,dVar2);
 dVar2 = sub_FFF7BD59(dVar2,dVar1);
 dVar2 = sub_FFF7B83B(2.7557313565432903e-06,dVar2);
 dVar2 = sub_FFF7BD59(dVar2,dVar1);
 dVar2 = sub_FFF7B83B(-0.0001984126982941278,dVar2);
 dVar2 = sub_FFF7BD59(dVar2,dVar1);
 dVar2 = sub_FFF7B83B(0.008333333333321863,dVar2);
 dVar2 = sub_FFF7BD59(dVar2,dVar1);
 dVar2 = sub_FFF7B83B(-0.1666666666666663,dVar2);
 dVar1 = sub_FFF7BD59(dVar2,dVar1);
 dVar1 = sub_FFF7BD59(dVar1,a1);
 dVar1 = sub_FFF7B83B(a1,dVar1);
 return dVar1;
}

/* @@ 0xFFF7C617 sub_FFF7C617 | 23B | ghidra | callers(1): sub_FFF7B621 */
char * sub_FFF7C617(char *param_1,char param_2)
{
 while( true ) {
  if (*param_1 == param_2) {
   return param_1;
  }
  if (*param_1 == '\0') break;
  param_1 = param_1 + 1;
 }
 return (char *)0x0;
}

