/* @@ 0xFFF7C62E sub_FFF7C62E | 563B | ghidra | callers(0):  */
uint sub_FFF7C62E(byte *param_1,undefined4 *param_2,uint param_3)
{
 bool bVar1;
 int iVar2;
 byte bVar3;
 byte bVar6;
 uint uVar4;
 uint uVar5;
 uint uVar7;
 byte *pbVar8;
 byte *pbVar9;
 uint uVar10;
 uint uVar11;
 uVar10 = 0;
 uVar11 = 0;
 pbVar8 = param_1;
 while (uVar5 = (uint)*pbVar8, ((&DAT_fff9d546)[uVar5] & 0x40) != 0) {
  pbVar8 = pbVar8 + 1;
  iVar2 = sub_FFF7CAC7((char *)pbVar8,(int)param_1);
  if (iVar2 != 0) {
   return 0;
  }
 }
 if ((uVar5 == 0x2b) || (uVar5 == 0x2d)) {
  uVar11 = (uint)(uVar5 == 0x2d);
  pbVar8 = pbVar8 + 1;
  iVar2 = sub_FFF7CAC7((char *)pbVar8,(int)param_1);
  if (iVar2 != 0) {
   return 0;
  }
 }
 if (param_3 == 0) {
  uVar5 = (uint)*pbVar8;
  if (uVar5 == 0x30) {
   pbVar9 = pbVar8 + 1;
   iVar2 = sub_FFF7CAC7((char *)pbVar9,(int)param_1);
   if (iVar2 != 0) {
    return 0;
   }
   uVar5 = (uint)*pbVar9;
   bVar6 = (&DAT_fff9d546)[uVar5];
   bVar3 = bVar6 & 1;
   uVar7 = uVar5;
   if ((bVar6 & 1) != 0) {
    uVar7 = uVar5 + 0x20;
   }
   if (uVar7 == 0x78) {
    pbVar8 = pbVar8 + 2;
    iVar2 = sub_FFF7CAC7((char *)pbVar8,(int)param_1);
    if (iVar2 != 0) {
     return 0;
    }
    uVar5 = (uint)*pbVar8;
    param_3 = 0x10;
    bVar6 = (&DAT_fff9d546)[uVar5];
    bVar3 = bVar6 & 1;
    goto LAB_fff7c721;
   }
   param_3 = 8;
   pbVar8 = pbVar9;
  }
  else {
   bVar6 = (&DAT_fff9d546)[uVar5];
   param_3 = 10;
   bVar3 = bVar6 & 1;
  }
LAB_fff7c725:
  uVar7 = param_3 + 0x2f;
 }
 else {
  if ((param_3 == 0x10) && (*pbVar8 == 0x30)) {
   pbVar9 = pbVar8 + 1;
   uVar5 = (uint)*pbVar9;
   if (((&DAT_fff9d546)[uVar5] & 1) != 0) {
    uVar5 = uVar5 + 0x20;
   }
   if (uVar5 == 0x78) {
    pbVar9 = pbVar8 + 2;
   }
   iVar2 = sub_FFF7CAC7((char *)pbVar9,(int)param_1);
   pbVar8 = pbVar9;
   if (iVar2 != 0) {
    return 0;
   }
  }
  if (((int)param_3 < 2) || (0x24 < (int)param_3)) {
   DAT_00002c0c = 0x4b0;
   goto LAB_fff7c850;
  }
  uVar5 = (uint)*pbVar8;
  bVar6 = (&DAT_fff9d546)[uVar5];
  bVar3 = bVar6 & 1;
  if ((int)param_3 < 0xb) goto LAB_fff7c725;
LAB_fff7c721:
  uVar7 = param_3 + 0x56;
 }
 if ((bVar6 & 7) != 0) {
  uVar4 = uVar5;
  if (bVar3 != 0) {
   uVar4 = uVar5 + 0x20;
  }
  if (uVar4 <= (uVar7 & 0xff)) {
   while (*pbVar8 == 0x30) {
    pbVar8 = pbVar8 + 1;
    iVar2 = sub_FFF7CAC7((char *)pbVar8,(int)param_1);
    if (iVar2 != 0) {
     return 0;
    }
   }
   bVar1 = false;
   uVar10 = 0;
   while( true ) {
    uVar5 = (uint)*pbVar8;
    bVar3 = (&DAT_fff9d546)[uVar5];
    if ((bVar3 & 7) == 0) break;
    uVar4 = uVar5;
    if ((bVar3 & 1) != 0) {
     uVar4 = uVar5 + 0x20;
    }
    if ((uVar7 & 0xff) < uVar4) break;
    if (!bVar1) {
     if ((bVar3 & 4) == 0) {
      if ((bVar3 & 1) != 0) {
       uVar5 = uVar5 + 0x20;
      }
      iVar2 = uVar5 - 0x57;
     }
     else {
      iVar2 = uVar5 - 0x30;
     }
     uVar5 = (0x7fffffff - iVar2) + uVar11;
     if (param_3 != 0) {
      uVar5 = uVar5 / param_3;
     }
     if (uVar5 < uVar10) {
      bVar1 = true;
     }
     else {
      uVar10 = uVar10 * param_3 + iVar2;
     }
    }
    pbVar8 = pbVar8 + 1;
    iVar2 = sub_FFF7CAC7((char *)pbVar8,(int)param_1);
    if (iVar2 != 0) {
     return 0;
    }
   }
   if (bVar1) {
    DAT_00002c0c = 0x22;
    uVar5 = (uint)*pbVar8;
    uVar10 = 0x80000000;
    bVar3 = (&DAT_fff9d546)[uVar5] & 1;
    if (uVar11 == 0) {
     uVar10 = 0x7fffffff;
    }
   }
   else {
    bVar3 = bVar3 & 1;
    if (uVar11 != 0) {
     uVar10 = -uVar10;
    }
   }
  }
 }
 uVar11 = uVar5;
 if (bVar3 != 0) {
  uVar11 = uVar5 + 0x20;
 }
 pbVar9 = pbVar8;
 if (uVar11 == 0x75) {
  uVar5 = (uint)pbVar8[1];
  bVar3 = (&DAT_fff9d546)[uVar5] & 1;
  uVar11 = uVar5;
  if (((&DAT_fff9d546)[uVar5] & 1) != 0) {
   uVar11 = uVar5 + 0x20;
  }
  pbVar9 = pbVar8 + 1;
  if (uVar11 == 0x6c) {
   uVar5 = (uint)pbVar8[2];
   bVar3 = (&DAT_fff9d546)[uVar5] & 1;
   pbVar9 = pbVar8 + 2;
  }
 }
 if (bVar3 != 0) {
  uVar5 = uVar5 + 0x20;
 }
 pbVar8 = pbVar9;
 if (uVar5 == 0x6c) {
  uVar11 = (uint)pbVar9[1];
  if (((&DAT_fff9d546)[uVar11] & 1) != 0) {
   uVar11 = uVar11 + 0x20;
  }
  pbVar8 = pbVar9 + 1;
  if (uVar11 == 0x75) {
   pbVar8 = pbVar9 + 2;
  }
 }
 iVar2 = sub_FFF7CAC7((char *)pbVar8,(int)param_1);
 if (iVar2 != 0) {
  return 0;
 }
LAB_fff7c850:
 if (param_2 != (undefined4 *)0x0) {
  *param_2 = pbVar8;
 }
 return uVar10;
}

/* @@ 0xFFF7C861 sub_FFF7C861 | 120B | ghidra | callers(2): sub_FFF7ADB7, sub_FFF7AFB4 */
/* WARNING: Unknown calling convention */
int sub_FFF7C861(double a1,double a2)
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
  return 1;
 }
 if ((int)(uVar5 ^ uVar2) < 0) {
  return (uint)(-1 < (longlong)a1);
 }
 if (((ulonglong)a1 & 0x8000000000000000) == 0) {
  return (uint)(uVar5 <= uVar2 &&
        (uVar4 <= uVar1 && (((ulonglong)a1 & 0x8000000000000000) == 0 || uVar4 != uVar1) ||
        uVar5 != uVar2));
 }
 return (uint)(uVar2 <= uVar5 && (uVar1 <= uVar4 || uVar2 != uVar5));
}

/* @@ 0xFFF7C8D9 sub_FFF7C8D9 | 64B | ghidra | callers(1): sub_FFF7C236 */
/* WARNING: Unknown calling convention */
double sub_FFF7C8D9(double a1,int a2)
{
 double dVar1;
 uint local_8;
 int local_4;
 dVar1 = sub_FFF7CB82(a1,a2);
 local_8 = (uint)((ulonglong)dVar1 >> 0x20);
 if ((local_8 & 0x7ff00000) == 0x7ff00000) {
  if ((((ulonglong)dVar1 & 0xfffff00000000) == 0) && (local_4 = SUB84(dVar1,0), local_4 == 0)) {
   DAT_00002c0c = 0x22;
  }
  else {
   DAT_00002c0c = 0x21;
  }
 }
 return dVar1;
}

/* @@ 0xFFF7C919 sub_FFF7C919 | 430B | ghidra | callers(1): sub_FFF7C1D4 */
undefined4 sub_FFF7C919(undefined4 param_1,uint param_2,int param_3,uint param_4,uint *param_5)
{
 int iVar1;
 int iVar2;
 uint uVar3;
 double a2;
 double a1;
 undefined8 local_38;
 undefined8 local_30;
 local_38 = (double)CONCAT44(param_2,param_1);
 local_30 = (double)CONCAT44(param_4,param_3);
 if (((param_2 & 0x7ff00000) == 0x7ff00000) ||
  ((((param_4 & 0x7ff00000) == 0x7ff00000 && (((param_4 & 0xfffff) != 0 || (param_3 != 0)))) ||
   (iVar1 = sub_FFF7BAA9((double)CONCAT44(param_4,param_3),0.0), iVar1 != 0)))) {
  *param_5 = 0;
  local_38 = 0.0;
 }
 else if (((param_4 & 0x7ff00000) == 0x7ff00000) ||
     (iVar1 = sub_FFF7BAA9(local_38,0.0), iVar1 != 0)) {
  *param_5 = 0;
 }
 else {
  iVar1 = sub_FFF7BBF0(local_38,0.0);
  if (iVar1 != 0) {
   local_38 = -(double)CONCAT44(param_2,param_1);
  }
  iVar2 = sub_FFF7BBF0(local_30,0.0);
  if (iVar2 != 0) {
   local_30 = -(double)CONCAT44(param_4,param_3);
  }
  *param_5 = 0;
  iVar2 = sub_FFF7BB78(local_30,local_38);
  if (iVar2 != 0) {
   uVar3 = 0;
   a2 = sub_FFF7BD59(1.7976931348623157e+308,0.5);
   while( true ) {
    a1 = sub_FFF7BD59(local_30,2.0);
    iVar2 = sub_FFF7BB78(a1,local_38);
    if ((iVar2 == 0) || (iVar2 = sub_FFF7BB78(local_30,a2), iVar2 == 0)) break;
    uVar3 = uVar3 + 1;
    local_30 = a1;
   }
   for (; -1 < (int)uVar3; uVar3 = uVar3 - 1) {
    iVar2 = sub_FFF7BB78(local_30,local_38);
    if (iVar2 != 0) {
     local_38 = sub_FFF7B834(local_38,local_30);
     if ((int)uVar3 < 0x20) {
      *param_5 = *param_5 | 1 << (uVar3 & 0x1f);
     }
     iVar2 = sub_FFF7BAA9(local_38,0.0);
     if (iVar2 != 0) break;
    }
    local_30 = sub_FFF7BD59(local_30,0.5);
   }
  }
  if (iVar1 != 0) {
   local_38 = (double)((ulonglong)local_38 & 0xffffffff);
  }
 }
 return local_38._4_4_;
}

/* @@ 0xFFF7CAC7 sub_FFF7CAC7 | 29B | ghidra | callers(1): sub_FFF7B5F3 */
undefined4 sub_FFF7CAC7(char *param_1,int param_2)
{
 if ((*param_1 == '\0') || ((int)param_1 - param_2 < 0x200)) {
  return 0;
 }
 DAT_00002c0c = 0x450;
 return 1;
}

/* @@ 0xFFF7CAE4 sub_FFF7CAE4 | 146B | ghidra | callers(1): sub_FFF7C236 */
/* WARNING: Unknown calling convention */
double sub_FFF7CAE4(longlong a1)
{
 byte bVar1;
 double dVar2;
 uint uVar3;
 uint uVar4;
 uint uVar5;
 int iVar6;
 uint uVar7;
 int iVar8;
 uVar7 = (uint)(byte)((ulonglong)a1 >> 0x3f);
 if (a1 < 0) {
  a1 = CONCAT44(~(uint)((ulonglong)a1 >> 0x20) + (uint)(-(int)a1 == 0),-(int)a1);
  uVar7 = uVar7 << 0x1f;
 }
 uVar3 = (uint)a1;
 if ((int)((ulonglong)a1 >> 0x20) == 0) {
  if (uVar3 == 0) {
   return (double)a1;
  }
  iVar8 = 0x20;
  do {
   bVar1 = (byte)(uVar3 >> 0x18);
   uVar4 = uVar3 << 1;
   iVar6 = iVar8 + -1;
   if ((bool)(bVar1 >> 7)) break;
   uVar4 = uVar3 << 2;
   iVar6 = iVar8 + -2;
   if ((bool)((bVar1 & 0x7f) >> 6)) break;
   uVar4 = uVar3 << 3;
   iVar6 = iVar8 + -3;
   if ((bool)((bVar1 & 0x3f) >> 5)) break;
   iVar8 = iVar8 + -4;
   uVar3 = uVar3 << 4;
   uVar4 = uVar3;
   iVar6 = iVar8;
  } while (!(bool)((bVar1 & 0x1f) >> 4));
  a1 = (ulonglong)uVar4 << 0x20;
 }
 else {
  iVar8 = 0x40;
  do {
   uVar4 = (uint)a1;
   iVar6 = iVar8 + -1;
   dVar2 = (double)(a1 << 1);
   bVar1 = (byte)((ulonglong)a1 >> 0x38);
   uVar3 = (int)((ulonglong)a1 >> 0x20) << 1;
   a1 = (longlong)dVar2;
   if ((bool)(bVar1 >> 7)) break;
   iVar6 = iVar8 + -2;
   uVar5 = (int)((ulonglong)dVar2 >> 0x20) << 1 | (uVar4 & 0x7fffffff) >> 0x1e;
   a1 = CONCAT44(uVar5,uVar4 << 2);
   if ((bool)((bVar1 & 0x7f) >> 6)) break;
   iVar6 = iVar8 + -3;
   uVar5 = uVar5 << 1 | (uVar4 & 0x3fffffff) >> 0x1d;
   a1 = CONCAT44(uVar5,uVar4 << 3);
   if ((bool)(((byte)(uVar3 >> 0x18) & 0x7f) >> 6)) break;
   iVar6 = iVar8 + -4;
   a1 = CONCAT44(uVar5 << 1 | (uVar4 & 0x1fffffff) >> 0x1c,uVar4 << 4);
   iVar8 = iVar6;
  } while (!SUB41(((uVar3 & 0x3fffffff) << 1) >> 0x1e,0));
 }
 uVar4 = (uint)((ulonglong)a1 >> 0x20);
 uVar3 = (uint)a1;
 iVar6 = iVar6 + 0x3ff;
 if (((a1 & 0x800U) != 0) && ((a1 & 0x17ffU) != 0)) {
  iVar8 = uVar3 + 0x1000;
  a1 = CONCAT44(uVar4,iVar8);
  if (0xffffefff < uVar3) {
   a1 = CONCAT44(uVar4 + 1,iVar8);
   iVar6 = iVar6 + (uint)(0xfffffffe < uVar4);
  }
 }
 return (double)CONCAT44((uint)(((ulonglong)a1 >> 0xc) >> 0x20) | iVar6 << 0x14 | uVar7,
             (int)((ulonglong)a1 >> 0xc));
}

/* @@ 0xFFF7CAF8 sub_FFF7CAF8 | 126B | ghidra | callers(0):  */
/* WARNING: Unknown calling convention */
double sub_FFF7CAF8(longlong a1)
{
 byte bVar1;
 ulonglong uVar2;
 uint uVar3;
 uint uVar4;
 uint uVar5;
 int iVar6;
 int iVar7;
 uVar3 = (uint)a1;
 if ((int)((ulonglong)a1 >> 0x20) == 0) {
  if (uVar3 == 0) {
   return (double)a1;
  }
  iVar7 = 0x20;
  do {
   bVar1 = (byte)(uVar3 >> 0x18);
   uVar4 = uVar3 << 1;
   iVar6 = iVar7 + -1;
   if ((bool)(bVar1 >> 7)) break;
   uVar4 = uVar3 << 2;
   iVar6 = iVar7 + -2;
   if ((bool)((bVar1 & 0x7f) >> 6)) break;
   uVar4 = uVar3 << 3;
   iVar6 = iVar7 + -3;
   if ((bool)((bVar1 & 0x3f) >> 5)) break;
   iVar7 = iVar7 + -4;
   uVar3 = uVar3 << 4;
   uVar4 = uVar3;
   iVar6 = iVar7;
  } while (!(bool)((bVar1 & 0x1f) >> 4));
  a1 = (ulonglong)uVar4 << 0x20;
 }
 else {
  iVar7 = 0x40;
  do {
   uVar4 = (uint)a1;
   iVar6 = iVar7 + -1;
   uVar2 = a1 << 1;
   bVar1 = (byte)((ulonglong)a1 >> 0x38);
   uVar3 = (int)((ulonglong)a1 >> 0x20) << 1;
   a1 = uVar2;
   if ((bool)(bVar1 >> 7)) break;
   iVar6 = iVar7 + -2;
   uVar5 = (int)(uVar2 >> 0x20) << 1 | (uVar4 & 0x7fffffff) >> 0x1e;
   a1 = CONCAT44(uVar5,uVar4 << 2);
   if ((bool)((bVar1 & 0x7f) >> 6)) break;
   iVar6 = iVar7 + -3;
   uVar5 = uVar5 << 1 | (uVar4 & 0x3fffffff) >> 0x1d;
   a1 = CONCAT44(uVar5,uVar4 << 3);
   if ((bool)(((byte)(uVar3 >> 0x18) & 0x7f) >> 6)) break;
   iVar6 = iVar7 + -4;
   a1 = CONCAT44(uVar5 << 1 | (uVar4 & 0x1fffffff) >> 0x1c,uVar4 << 4);
   iVar7 = iVar6;
  } while (!SUB41(((uVar3 & 0x3fffffff) << 1) >> 0x1e,0));
 }
 uVar4 = (uint)((ulonglong)a1 >> 0x20);
 uVar3 = (uint)a1;
 iVar6 = iVar6 + 0x3ff;
 if (((a1 & 0x800U) != 0) && ((a1 & 0x17ffU) != 0)) {
  iVar7 = uVar3 + 0x1000;
  a1 = CONCAT44(uVar4,iVar7);
  if (0xffffefff < uVar3) {
   a1 = CONCAT44(uVar4 + 1,iVar7);
   iVar6 = iVar6 + (uint)(0xfffffffe < uVar4);
  }
 }
 return (double)CONCAT44((uint)(((ulonglong)a1 >> 0xc) >> 0x20) | iVar6 << 0x14,
             (int)((ulonglong)a1 >> 0xc));
}

/* @@ 0xFFF7CB76 sub_FFF7CB76 | 12B | ghidra | callers(2): sub_FFF7C218, sub_FFF7C225 */
/* WARNING: Unknown calling convention */
longlong sub_FFF7CB76(longlong a1,longlong a2)
{
 return a1 * a2;
}

/* @@ 0xFFF7CB82 sub_FFF7CB82 | 161B | ghidra | callers(1): sub_FFF7C8D9 */
/* WARNING: Unknown calling convention */
double sub_FFF7CB82(double a1,int a2)
{
 int iVar1;
 undefined8 local_8;
 local_8._0_4_ = (uint)((ulonglong)a1 >> 0x20);
 local_8._4_4_ = SUB84(a1,0);
 if ((local_8._0_4_ & 0x7ff00000) == 0x7ff00000) {
  if ((((ulonglong)a1 & 0xfffff00000000) != 0) || (local_8._4_4_ != 0)) {
   return NAN;
  }
LAB_fff7cbdf:
  if (((ulonglong)a1 & 0x8000000000000000) == 0) {
   return INFINITY;
  }
  return -INFINITY;
 }
 if (((ulonglong)a1 & 0x7ff0000000000000) != 0) {
  iVar1 = ((int)(local_8._0_4_ & 0x7ff00000) >> 0x14) + a2;
  if ((0 < iVar1) && (iVar1 < 0x7ff)) {
   local_8 = (double)CONCAT44(local_8._0_4_ & 0x80000000 | iVar1 * 0x100000 |
                local_8._0_4_ & 0xfffff,local_8._4_4_);
   return local_8;
  }
  if (-1 < a2) goto LAB_fff7cbdf;
 }
 if (((ulonglong)a1 & 0x8000000000000000) == 0) {
  return 0.0;
 }
 return -0.0;
}

/* @@ 0xFFFFC134 boot_delay_ms | 24B | ghidra | callers(7): sub_FFF05F65, sub_FFF06096, sub_FFF062B6, sub_FFF0644B, sub_FFF067C5 */
void boot_delay_ms(int param_1)
{
 undefined *local_4;
 do {
  local_4 = &DAT_0000125c;
  do {
   local_4 = local_4 + -1;
  } while (local_4 != (undefined *)0x0);
  param_1 = param_1 + -1;
 } while (param_1 != 0);
 return;
}

/* @@ 0xFFFFC14C sub_FFFFC14C | 23B | ghidra | callers(4): sub_FFF067C5, sub_FFFFC1AF, sub_FFFFC2A1, sub_FFFFC651 */
void sub_FFFFC14C(int param_1)
{
 int local_4;
 do {
  local_4 = 4;
  do {
   local_4 = local_4 + -1;
  } while (local_4 != 0);
  param_1 = param_1 + -1;
 } while (param_1 != 0);
 return;
}

/* @@ 0xFFFFC163 sub_FFFFC163 | 26B | ghidra | callers(3): sub_FFF061EB, sub_FFFFC2F7, sub_FFFFC575 */
undefined4 sub_FFFFC163(char *param_1,char *param_2,int param_3)
{
 while( true ) {
  if (param_3 == 0) {
   return 0;
  }
  if (*param_1 != *param_2) break;
  param_1 = param_1 + 1;
  param_2 = param_2 + 1;
  param_3 = param_3 + -1;
 }
 return 1;
}

/* @@ 0xFFFFC17D sub_FFFFC17D | 14B | ghidra | callers(1): sub_FFFFC3CB */
void sub_FFFFC17D(undefined1 *param_1,undefined1 *param_2,int param_3)
{
 undefined1 uVar1;
 for (; param_3 != 0; param_3 = param_3 + -1) {
  uVar1 = *param_2;
  param_2 = param_2 + 1;
  *param_1 = uVar1;
  param_1 = param_1 + 1;
 }
 return;
}

/* @@ 0xFFFFC18B sub_FFFFC18B | 36B | ghidra | callers(2): sub_FFFFC651, sub_FFFFC7EC */
void sub_FFFFC18B(void)
{
 byte bVar1;
 bVar1 = DAT_0008c041;
 if ((bVar1 & 2) == 0) {
  bVar1 = DAT_0008c026;
  if ((bVar1 & 4) != 0) {
   bVar1 = DAT_0008c026;
   DAT_0008c026 = bVar1 & 0xfb;
  }
 }
 else {
  bVar1 = DAT_0008c026;
  if ((bVar1 & 4) == 0) {
   bVar1 = DAT_0008c026;
   DAT_0008c026 = bVar1 | 4;
   boot_delay_ms(0x32);
   return;
  }
 }
 return;
}

/* @@ 0xFFFFC1AF sub_FFFFC1AF | 119B | ghidra | callers(2): sub_FFF06241, sub_FFFFC3CB */
undefined1 sub_FFFFC1AF(undefined1 *param_1)
{
 uint uVar1;
 byte bVar2;
 undefined1 uVar3;
 uint in_PSW;
 int local_10;
 local_10 = 2000000;
 do {
  if (local_10 == 0) {
   return 1;
  }
  bVar2 = DAT_00088254;
  local_10 = local_10 + -1;
  if ((bVar2 & 0x78) != 0) {
   if ((bVar2 & 0x60) != 0) {
    uVar3 = DAT_00088255;
    *param_1 = uVar3;
    return 0;
   }
   uVar1 = in_PSW & 0x10000;
   in_PSW = 0;
   bVar2 = DAT_00088254;
   if ((bVar2 & 0x38) != 0) {
    bVar2 = DAT_00088254;
    DAT_00088254 = bVar2 & 199;
    do {
     bVar2 = DAT_00088254;
    } while ((bVar2 & 0x38) != 0);
   }
   if (uVar1 != 0) {
    in_PSW = 0x10000;
   }
  }
  sub_FFFFC14C(1);
 } while( true );
}

/* @@ 0xFFFFC226 sub_FFFFC226 | 90B | ghidra | callers(8): sub_FFF05F65, sub_FFF06096, sub_FFF061EB, sub_FFF063A0, sub_FFF06567 */
bool sub_FFFFC226(undefined1 *param_1)
{
 byte bVar1;
 undefined1 uVar2;
 bool local_c;
 bVar1 = DAT_00088254;
 local_c = true;
 if ((bVar1 & 0x78) != 0) {
  local_c = (bVar1 & 0x60) != 0;
  if (local_c) {
   uVar2 = DAT_00088255;
   *param_1 = uVar2;
  }
  local_c = !local_c;
  bVar1 = DAT_00088254;
  if ((bVar1 & 0x38) != 0) {
   bVar1 = DAT_00088254;
   DAT_00088254 = bVar1 & 199;
   do {
    bVar1 = DAT_00088254;
   } while ((bVar1 & 0x38) != 0);
  }
 }
 return local_c;
}

/* @@ 0xFFFFC280 sub_FFFFC280 | 33B | ghidra | callers(14): boot_reset, sub_FFF05F65, sub_FFF06096, sub_FFF061EB, sub_FFF06241 */
void sub_FFFFC280(undefined1 param_1)
{
 byte bVar1;
 undefined1 uVar2;
 bVar1 = DAT_00088252;
 DAT_00088252 = bVar1 & 0xef;
 do {
  bVar1 = DAT_00088254;
 } while ((bVar1 & 0x80) == 0);
 DAT_00088253 = param_1;
 bVar1 = DAT_00088254;
 DAT_00088254 = bVar1 & 0x7f;
 do {
  bVar1 = DAT_00088254;
 } while ((bVar1 & 4) == 0);
 uVar2 = DAT_00088255;
 bVar1 = DAT_00088252;
 DAT_00088252 = bVar1 | 0x10;
 return;
}

/* @@ 0xFFFFC2A1 sub_FFFFC2A1 | 86B | ghidra | callers(1): sub_FFFFC7EC */
undefined4 sub_FFFFC2A1(void)
{
 bool bVar1;
 uint uVar2;
 uint uVar3;
 uint uVar4;
 int iVar5;
 byte local_18 [4];
 uVar3 = 0;
 uVar2 = 0;
 uVar4 = 0;
 iVar5 = 0x5dc;
 do {
  bVar1 = sub_FFFFC226(local_18);
  if (!bVar1) {
   uVar3 = uVar3 << 8 | uVar2 >> 0x18;
   uVar2 = uVar2 << 8 | uVar4;
   uVar4 = (uint)local_18[0];
   if (((uVar3 == 0x49434f4d) && (uVar2 == 0x33333933)) && (uVar4 == 0x4d)) {
    sub_FFFFC280(0x55);
    return 0;
   }
  }
  sub_FFFFC14C(100);
  iVar5 = iVar5 + -1;
  if (iVar5 == 0) {
   return 1;
  }
 } while( true );
}

/* @@ 0xFFFFC2F7 sub_FFFFC2F7 | 101B | ghidra | callers(1): sub_FFFFC3CB | strings: CTCSS AGC; P-SCAN ON; CTCSS AGC; MSK TRAIN */
char sub_FFFFC2F7(char *param_1)
{
 int iVar1;
 if ((*param_1 == 'c') || (iVar1 = sub_FFFFC163("CTCSS AGC","P-SCAN ON",10), iVar1 == 0)) {
  *param_1 = 'c';
 }
 else if ((*param_1 == '\x1e') && (iVar1 = sub_FFFFC163("CTCSS AGC","CTCSS AGC",10), iVar1 == 0)) {
  *param_1 = '\x1e';
 }
 else if ((*param_1 == '(') && (iVar1 = sub_FFFFC163("CTCSS AGC","MSK TRAIN",10), iVar1 == 0)) {
  *param_1 = '(';
 }
 else {
  *param_1 = '\n';
 }
 return *param_1;
}

/* @@ 0xFFFFC35C sub_FFFFC35C | 65B | ghidra | callers(1): sub_FFFFC39D */
int sub_FFFFC35C(byte *param_1,uint param_2)
{
 uint uVar1;
 int iVar2;
 int iVar3;
 iVar2 = 0;
 iVar3 = 0;
 do {
  if ((int)(param_2 & 0xff) <= iVar3) {
   return iVar2;
  }
  uVar1 = (uint)*param_1;
  param_1 = param_1 + 1;
  iVar2 = iVar2 * 0x10;
  if ((uVar1 < 0x30) || (0x39 < uVar1)) {
   if ((((uVar1 != 0x2d) && (uVar1 != 0x2e)) && (uVar1 != 0x41)) &&
    ((uVar1 != 0x4a && (uVar1 != 0x45)))) {
    return 0;
   }
  }
  else {
   iVar2 = iVar2 + uVar1 + -0x30;
  }
  iVar3 = iVar3 + 1;
 } while( true );
}

/* @@ 0xFFFFC39D sub_FFFFC39D | 28B | ghidra | callers(1): sub_FFFFC3CB | strings: 0.00-000 */
bool sub_FFFFC39D(byte *param_1)
{
 uint uVar1;
 uint uVar2;
 uVar1 = sub_FFFFC35C(param_1,8);
 uVar2 = sub_FFFFC35C((byte *)"0.00-000",8);
 return uVar1 < uVar2;
}

/* @@ 0xFFFFC3B9 sub_FFFFC3B9 | 18B | ghidra | callers(3): sub_FFF063A0, sub_FFF06567, sub_FFFFC3CB */
byte sub_FFFFC3B9(byte param_1,byte *param_2,char *param_3)
{
 *param_2 = param_1 ^ *param_2 + *param_3;
 *param_3 = *param_3 + '\x01';
 return *param_2;
}

/* @@ 0xFFFFC3CB sub_FFFFC3CB | 426B | ghidra | callers(1): sub_FFFFC7EC */
int sub_FFFFC3CB(byte *param_1,char *param_2)
{
 char cVar2;
 bool bVar3;
 byte bVar4;
 code cVar5;
 int iVar1;
 int iVar6;
 code *pcVar7;
 uint uVar8;
 byte bVar9;
 byte local_54 [8];
 byte local_4c [4];
 byte local_48 [4];
 byte *local_44;
 char *local_40;
 code *local_3c;
 code *local_38;
 byte local_34;
 undefined1 local_30;
 byte local_2c;
 int local_28;
 byte local_24;
 byte local_20;
 pcVar7 = (code *)&DAT_0000ffff;
 local_3c = (code *)&DAT_0000ffff;
 local_38 = (code *)&DAT_0000ffff;
 local_34 = 0;
 local_48[0] = 0;
 uVar8 = 0;
 local_2c = 0;
 local_28 = 0x280;
 local_24 = 0;
 iVar6 = 1;
 local_44 = param_1;
 local_40 = param_2;
 bVar9 = 0;
 bVar4 = 0;
 do {
  while( true ) {
   if ((6 < bVar9) || (cVar2 = sub_FFFFC1AF(local_4c), cVar2 != '\0')) {
    if (iVar6 == 0) {
     sub_FFFFC17D((undefined1 *)0x0,sub_FFFFE0D4,0x280);
     sub_FFFFC17D((undefined1 *)(local_28 + 0x500),
           (undefined1 *)&PTR_FLASH_PE_CMD_BASE_ffffc044,0xf0);
     iVar6 = FUN_000000f0();
     local_30 = (undefined1)iVar6;
     if (iVar6 == 0) {
      iVar1 = FUN_0000021b();
      if (iVar1 != 0) {
       sub_FFFFC280(0xff);
       do {
        bVar9 = DAT_0008c043;
       } while ((bVar9 & 0x10) != 0);
       WDT_TCSR_WINA = 0xa5ff;
       WDT_TCSR_WINA = 0x5afe;
       WDT_RSTCSR_WINA = 0x5a5f;
       do {
          /* WARNING: Do nothing block with infinite loop */
       } while( true );
      }
      sub_FFFFC280(0xaa);
     }
    }
    return iVar6;
   }
   if (bVar4 == 0) break;
   if (bVar4 == 1) {
    *param_1 = local_4c[0];
    bVar4 = ~local_4c[0];
    goto LAB_ffffc4c1;
   }
   if (bVar4 == 2) {
    local_48[0] = local_4c[0];
    *param_1 = *param_1 ^ local_4c[0];
    *local_40 = ']';
    cVar2 = sub_FFFFC2F7((char *)local_48);
    if (cVar2 != '\n') {
     uVar8 = 0;
     sub_FFFFC280(0xaa);
     local_2c = 0;
     goto LAB_ffffc4d9;
    }
LAB_ffffc48e:
    sub_FFFFC280(0xff);
   }
   else if (bVar4 == 3) {
    local_54[uVar8] = local_4c[0];
    local_2c = (char)uVar8 + 1;
    uVar8 = (uint)local_2c;
    if (7 < uVar8) {
     bVar3 = sub_FFFFC39D(local_54);
     if ((bVar3) && (local_48[0] != 99)) goto LAB_ffffc48e;
     bVar4 = 0xaa;
     goto LAB_ffffc4c1;
    }
   }
   else {
    if (bVar4 == 4) {
     local_34 = local_4c[0];
     goto LAB_ffffc4d9;
    }
    if (bVar4 == 5) {
     local_38 = (code *)(CONCAT11(local_34,local_4c[0]) + 0x27f);
     local_20 = local_4c[0];
     sub_FFFFC280(local_34);
     pcVar7 = FUN_00000280;
     local_3c = FUN_00000280;
     bVar4 = local_20;
     goto LAB_ffffc4c1;
    }
    if (bVar4 == 6) {
     cVar5 = (code)sub_FFFFC3B9(local_4c[0],param_1,local_40);
     *pcVar7 = cVar5;
     if (pcVar7 < local_38) {
      pcVar7 = pcVar7 + 1;
      local_3c = pcVar7;
     }
     else {
      iVar6 = 0;
LAB_ffffc4d9:
      local_24 = bVar9 + 1;
      bVar9 = local_24;
      bVar4 = local_24;
     }
    }
   }
  }
 } while (local_4c[0] != 0);
 bVar4 = 0;
LAB_ffffc4c1:
 sub_FFFFC280(bVar4);
 goto LAB_ffffc4d9;
}

/* @@ 0xFFFFC575 sub_FFFFC575 | 17B | ghidra | callers(1): boot_reset | strings: Icom Inc; Icom Inc */
undefined4 sub_FFFFC575(void)
{
 undefined4 uVar1;
 uVar1 = sub_FFFFC163("Icom Inc","Icom Inc",9);
 return uVar1;
}

/* @@ 0xFFFFC586 boot_reset | 203B | ghidra | callers(2): ?, sub_FFFFC651 | strings: X.XX-EXX; X.XX-XXX */
void boot_reset(void)
{
 int iVar1;
 SYSTEM_SCKCR = 0x1820100;
 SYSTEM_MSTPCRA = 0xffffffff;
 SYSTEM_MSTPCRB = 0xffffffff;
 SYSTEM_MSTPCRC = 0xffff0000;
 iVar1 = sub_FFFFC575();
 if (iVar1 != 0) {
  sub_FFFFE037();
  sub_FFFFC651();
 }
 app_reset();
 return;
}

/* @@ 0xFFFFC5D3 sub_FFFFC5D3 | 126B | ghidra | callers(0):  */
void sub_FFFFC5D3(void)
{
 undefined1 uVar1;
 undefined1 *puVar2;
 int iVar3;
 undefined1 *puVar4;
 iVar3 = 8;
 puVar2 = &aXXxExx;
 do {
  uVar1 = *puVar2;
  puVar2 = puVar2 + 1;
  sub_FFFFC280(uVar1);
  iVar3 = iVar3 + -1;
 } while (iVar3 != 0);
 puVar4 = &aXXxXxx;
 puVar2 = &aXXxXxx;
 iVar3 = 8;
 do {
  uVar1 = *puVar2;
  puVar2 = puVar2 + 1;
  sub_FFFFC280(uVar1);
  iVar3 = iVar3 + -1;
 } while (iVar3 != 0);
 iVar3 = 8;
 do {
  uVar1 = *puVar4;
  puVar4 = puVar4 + 1;
  sub_FFFFC280(uVar1);
  iVar3 = iVar3 + -1;
 } while (iVar3 != 0);
 sub_FFFFC280(0x20);
 sub_FFFFC280(0x20);
 sub_FFFFC280(0x20);
 sub_FFFFC280(0x20);
 sub_FFFFC280(0x20);
 sub_FFFFC280(0x20);
 sub_FFFFC280(0x20);
 sub_FFFFC280(0x20);
 sub_FFFFC280(0x20);
 sub_FFFFC280(0x20);
 sub_FFFFC280(0x20);
 sub_FFFFC280(0x20);
 return;
}

/* @@ 0xFFFFC651 sub_FFFFC651 | 411B | ghidra | callers(1): boot_reset */
void sub_FFFFC651(void)
{
 uint uVar1;
 byte bVar2;
 bool bVar3;
 uint in_PSW;
 uint uVar4;
 char local_1c [4];
 char local_18;
 short local_14;
 byte local_10;
 undefined1 local_c;
 undefined1 local_8;
 undefined1 local_4;
 local_1c[0] = '\0';
 local_18 = '\0';
 local_14 = 0;
 local_10 = 0;
 uVar4 = SYSTEM_MSTPCRB;
 SYSTEM_MSTPCRB = uVar4 & 0xbfffffff;
 DAT_0008824a = 0;
 bVar2 = DAT_0008c062;
 DAT_0008c062 = bVar2 | 0x20;
 DAT_0008824a = 0;
 local_c = DAT_0008824d;
 local_8 = (in_PSW & 0x10000) != 0;
 uVar4 = 0;
 bVar2 = DAT_0008824c;
 if ((bVar2 & 0x38) != 0) {
  bVar2 = DAT_0008824c;
  DAT_0008824c = bVar2 & 199;
  do {
   bVar2 = DAT_0008824c;
  } while ((bVar2 & 0x38) != 0);
 }
 if ((bool)local_8) {
  uVar4 = 0x10000;
 }
 SCI1_BASE = 0;
 DAT_0008824e = 0xf2;
 DAT_0008824f = 0x10;
 DAT_00088249 = 0x4f;
 boot_delay_ms(1);
 DAT_0008824a = 0x30;
 boot_delay_ms(400);
 sub_FFFFC82E(0xfe);
 sub_FFFFC82E(0);
 sub_FFFFC82E(4);
 sub_FFFFC82E(0x80);
 sub_FFFFC82E(0x80);
 sub_FFFFC82E(0x80);
 sub_FFFFC82E(0xfd);
 uVar1 = SYSTEM_MSTPCRB;
 SYSTEM_MSTPCRB = uVar1 & 0xdfffffff;
 DAT_00088252 = 0;
 bVar2 = DAT_0008c061;
 DAT_0008c061 = bVar2 | 4;
 DAT_00088252 = 0;
 local_c = DAT_00088255;
 local_4 = (uVar4 & 0x10000) != 0;
 bVar2 = DAT_00088254;
 if ((bVar2 & 0x38) != 0) {
  bVar2 = DAT_00088254;
  DAT_00088254 = bVar2 & 199;
  do {
   bVar2 = DAT_00088254;
  } while ((bVar2 & 0x38) != 0);
 }
 SCI2_BASE = 0;
 DAT_00088256 = 0xf2;
 DAT_00088257 = 0x10;
 DAT_00088251 = 0x4f;
 boot_delay_ms(1);
 DAT_00088252 = 0x30;
 do {
  sub_FFFFC18B();
  if (local_18 == '\0') {
   bVar3 = sub_FFFFC226(local_1c);
   if (!bVar3) {
    if (local_1c[0] == '\x05') {
     sub_FFFFC5D3();
    }
    else if (local_1c[0] == '\0') {
     sub_FFFFC280(0xaa);
     sub_FFFFC7EC();
     local_18 = '\x01';
    }
   }
   sub_FFFFC14C(100);
   local_14 = local_14 + 1;
   if (local_14 == 0x2904) {
    local_14 = 0;
    local_10 = ~local_10 & 0x80;
    sub_FFFFC83B(local_10);
   }
  }
  bVar2 = DAT_0008c043;
 } while ((bVar2 & 0x10) != 0);
 WDT_TCSR_WINA = 0xa5ff;
 WDT_TCSR_WINA = 0x5afe;
 WDT_RSTCSR_WINA = 0x5a5f;
 do {
          /* WARNING: Do nothing block with infinite loop */
 } while( true );
}

/* @@ 0xFFFFC7EC sub_FFFFC7EC | 66B | ghidra | callers(2): sub_FFF067C5, sub_FFFFC651 */
void sub_FFFFC7EC(void)
{
 int iVar1;
 char cVar2;
 bool bVar3;
 char local_c [4];
 byte local_8 [4];
 sub_FFFFC83B(0);
 local_8[0] = 0;
 local_c[0] = '\0';
 cVar2 = 'd';
 do {
  sub_FFFFC18B();
  iVar1 = sub_FFFFC2A1();
  if (iVar1 == 0) {
   iVar1 = sub_FFFFC3CB(local_8,local_c);
   if (iVar1 == 0) {
    FUN_00000280();
    return;
   }
   return;
  }
  bVar3 = cVar2 != '\0';
  cVar2 = cVar2 + -1;
 } while (bVar3);
 return;
}

/* @@ 0xFFFFC82E sub_FFFFC82E | 13B | ghidra | callers(5): sub_FFF05D96, sub_FFF05DDC, sub_FFF06096, sub_FFFFC651, sub_FFFFC83B */
void sub_FFFFC82E(undefined1 param_1)
{
 byte bVar1;
 do {
  bVar1 = DAT_0008824c;
 } while ((bVar1 & 0x80) == 0);
 DAT_0008824b = param_1;
 return;
}

/* @@ 0xFFFFC83B sub_FFFFC83B | 42B | ghidra | callers(5): sub_FFF05F65, sub_FFF06096, sub_FFF067C5, sub_FFFFC651, sub_FFFFC7EC */
void sub_FFFFC83B(undefined1 param_1)
{
 sub_FFFFC82E(0xfe);
 sub_FFFFC82E(0);
 sub_FFFFC82E(1);
 sub_FFFFC82E(param_1);
 sub_FFFFC82E(0xfd);
 return;
}

/* @@ 0xFFFFC865 boot_isr_tramp_000 | 22B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_000(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFC87B boot_isr_tramp_001 | 22B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_001(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFC891 boot_isr_tramp_002 | 22B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_002(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFC8A7 boot_isr_tramp_003 | 22B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_003(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFC8BD boot_isr_tramp_004 | 22B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_004(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFC8D3 boot_isr_tramp_005 | 22B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_005(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFC8E9 boot_isr_tramp_006 | 22B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_006(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFC8FF boot_isr_tramp_007 | 22B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_007(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFC915 boot_isr_tramp_008 | 22B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_008(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFC92B boot_isr_tramp_009 | 22B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_009(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFC941 boot_isr_tramp_010 | 22B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_010(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFC957 boot_isr_tramp_011 | 22B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_011(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFC96D boot_isr_tramp_012 | 22B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_012(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFC983 boot_isr_tramp_013 | 22B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_013(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFC999 boot_isr_tramp_014 | 22B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_014(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFC9AF boot_isr_tramp_015 | 22B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_015(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFC9C5 boot_isr_tramp_016 | 22B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_016(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFC9DB boot_isr_tramp_017 | 22B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_017(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFC9F1 boot_isr_tramp_018 | 22B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_018(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFCA07 boot_isr_tramp_019 | 22B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_019(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFCA1D boot_isr_tramp_020 | 22B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_020(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFCA33 boot_isr_tramp_021 | 22B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_021(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFCA49 boot_isr_tramp_022 | 22B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_022(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFCA5F boot_isr_tramp_023 | 22B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_023(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFCA75 boot_isr_tramp_024 | 22B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_024(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFCA8B boot_isr_tramp_025 | 22B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_025(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFCAA1 boot_isr_tramp_026 | 22B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_026(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFCAB7 boot_isr_tramp_027 | 22B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_027(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFCACD boot_isr_tramp_028 | 22B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_028(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFCAE3 boot_isr_tramp_029 | 22B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_029(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFCAF9 boot_isr_tramp_030 | 22B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_030(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFCB0F boot_isr_tramp_031 | 22B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_031(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFCB25 boot_isr_tramp_032 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_032(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFCB3C boot_isr_tramp_033 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_033(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFCB53 boot_isr_tramp_034 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_034(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFCB6A boot_isr_tramp_035 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_035(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFCB81 boot_isr_tramp_036 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_036(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFCB98 boot_isr_tramp_037 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_037(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFCBAF boot_isr_tramp_038 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_038(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFCBC6 boot_isr_tramp_039 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_039(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFCBDD boot_isr_tramp_040 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_040(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFCBF4 boot_isr_tramp_041 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_041(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFCC0B boot_isr_tramp_042 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_042(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFCC22 boot_isr_tramp_043 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_043(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFCC39 boot_isr_tramp_044 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_044(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFCC50 boot_isr_tramp_045 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_045(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFCC67 boot_isr_tramp_046 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_046(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFCC7E boot_isr_tramp_047 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_047(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFCC95 boot_isr_tramp_048 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_048(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFCCAC boot_isr_tramp_049 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_049(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFCCC3 boot_isr_tramp_050 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_050(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFCCDA boot_isr_tramp_051 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_051(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFCCF1 boot_isr_tramp_052 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_052(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFCD08 boot_isr_tramp_053 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_053(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFCD1F boot_isr_tramp_054 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_054(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFCD36 boot_isr_tramp_055 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_055(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFCD4D boot_isr_tramp_056 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_056(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFCD64 boot_isr_tramp_057 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_057(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFCD7B boot_isr_tramp_058 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_058(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFCD92 boot_isr_tramp_059 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_059(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFCDA9 boot_isr_tramp_060 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_060(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFCDC0 boot_isr_tramp_061 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_061(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFCDD7 boot_isr_tramp_062 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_062(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFCDEE boot_isr_tramp_063 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_063(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFCE05 boot_isr_tramp_064 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_064(undefined4 param_1)
{
 isr_vec_064();
 return param_1;
}

/* @@ 0xFFFFCE1C boot_isr_tramp_065 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_065(undefined4 param_1)
{
 isr_vec_065();
 return param_1;
}

/* @@ 0xFFFFCE33 boot_isr_tramp_066 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_066(undefined4 param_1)
{
 isr_vec_066();
 return param_1;
}

/* @@ 0xFFFFCE4A boot_isr_tramp_067 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_067(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFCE61 boot_isr_tramp_068 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_068(undefined4 param_1)
{
 isr_vec_068();
 return param_1;
}

/* @@ 0xFFFFCE78 boot_isr_tramp_069 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_069(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFCE8F boot_isr_tramp_070 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_070(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFCEA6 boot_isr_tramp_071 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_071(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFCEBD boot_isr_tramp_072 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_072(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFCED4 boot_isr_tramp_073 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_073(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFCEEB boot_isr_tramp_074 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_074(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFCF02 boot_isr_tramp_075 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_075(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFCF19 boot_isr_tramp_076 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_076(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFCF30 boot_isr_tramp_077 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_077(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFCF47 boot_isr_tramp_078 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_078(undefined4 param_1)
{
 isr_vec_078();
 return param_1;
}

/* @@ 0xFFFFCF5E boot_isr_tramp_079 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_079(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFCF75 boot_isr_tramp_080 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_080(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFCF8C boot_isr_tramp_081 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_081(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFCFA3 boot_isr_tramp_082 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_082(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFCFBA boot_isr_tramp_083 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_083(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFCFD1 boot_isr_tramp_084 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_084(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFCFE8 boot_isr_tramp_085 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_085(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFCFFF boot_isr_tramp_086 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_086(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFD016 boot_isr_tramp_087 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_087(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFD02D boot_isr_tramp_088 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_088(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFD044 boot_isr_tramp_089 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_089(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFD05B boot_isr_tramp_090 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_090(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFD072 boot_isr_tramp_091 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_091(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFD089 boot_isr_tramp_092 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_092(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFD0A0 boot_isr_tramp_093 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_093(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFD0B7 boot_isr_tramp_094 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_094(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFD0CE boot_isr_tramp_095 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_095(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFD0E5 boot_isr_tramp_096 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_096(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFD0FC boot_isr_tramp_097 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_097(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFD113 boot_isr_tramp_098 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_098(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFD12A boot_isr_tramp_099 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_099(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFD141 boot_isr_tramp_100 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_100(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFD158 boot_isr_tramp_101 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_101(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFD16F boot_isr_tramp_102 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_102(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFD186 boot_isr_tramp_103 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_103(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFD19D boot_isr_tramp_104 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_104(undefined4 param_1)
{
 isr_vec_104();
 return param_1;
}

/* @@ 0xFFFFD1B4 boot_isr_tramp_105 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_105(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFD1CB boot_isr_tramp_106 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_106(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFD1E2 boot_isr_tramp_107 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_107(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFD1F9 boot_isr_tramp_108 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_108(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFD210 boot_isr_tramp_109 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_109(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFD227 boot_isr_tramp_110 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_110(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFD23E boot_isr_tramp_111 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_111(undefined4 param_1)
{
 isr_vec_111();
 return param_1;
}

/* @@ 0xFFFFD255 boot_isr_tramp_112 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_112(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFD26C boot_isr_tramp_113 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_113(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFD283 boot_isr_tramp_114 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_114(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFD29A boot_isr_tramp_115 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_115(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFD2B1 boot_isr_tramp_116 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_116(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFD2C8 boot_isr_tramp_117 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_117(undefined4 param_1)
{
 isr_vec_117();
 return param_1;
}

/* @@ 0xFFFFD2DF boot_isr_tramp_118 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_118(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFD2F6 boot_isr_tramp_119 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_119(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFD30D boot_isr_tramp_120 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_120(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFD324 boot_isr_tramp_121 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_121(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFD33B boot_isr_tramp_122 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_122(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFD352 boot_isr_tramp_123 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_123(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFD369 boot_isr_tramp_124 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_124(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFD380 boot_isr_tramp_125 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_125(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFD397 boot_isr_tramp_126 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_126(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFD3AE boot_isr_tramp_127 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_127(undefined4 param_1)
{
 isr_vec_127();
 return param_1;
}

/* @@ 0xFFFFD3C5 boot_isr_tramp_128 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_128(undefined4 param_1)
{
 isr_vec_128();
 return param_1;
}

/* @@ 0xFFFFD3DC boot_isr_tramp_129 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_129(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFD3F3 boot_isr_tramp_130 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_130(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFD40A boot_isr_tramp_131 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_131(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFD421 boot_isr_tramp_132 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_132(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFD438 boot_isr_tramp_133 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_133(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFD44F boot_isr_tramp_134 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_134(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFD466 boot_isr_tramp_135 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_135(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFD47D boot_isr_tramp_136 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_136(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFD494 boot_isr_tramp_137 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_137(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFD4AB boot_isr_tramp_138 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_138(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFD4C2 boot_isr_tramp_139 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_139(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFD4D9 boot_isr_tramp_140 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_140(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFD4F0 boot_isr_tramp_141 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_141(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFD507 boot_isr_tramp_142 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_142(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFD51E boot_isr_tramp_143 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_143(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFD535 boot_isr_tramp_144 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_144(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFD54C sub_FFFFD54C | 23B | ghidra | callers(0):  */
undefined4 sub_FFFFD54C(undefined4 param_1,undefined4 param_2,undefined4 param_3)
{
 boot_isr_tramp_145(param_1,param_2,param_3,boot_isr_tramp_145);
 return param_1;
}

/* @@ 0xFFFFD563 boot_isr_tramp_146 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_146(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFD57A boot_isr_tramp_147 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_147(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFD591 boot_isr_tramp_148 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_148(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFD5A8 boot_isr_tramp_149 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_149(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFD5BF boot_isr_tramp_150 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_150(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFD5D6 boot_isr_tramp_151 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_151(undefined4 param_1)
{
 isr_vec_151();
 return param_1;
}

/* @@ 0xFFFFD5ED boot_isr_tramp_152 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_152(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFD604 boot_isr_tramp_153 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_153(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFD61B boot_isr_tramp_154 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_154(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFD632 boot_isr_tramp_155 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_155(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFD649 boot_isr_tramp_156 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_156(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFD660 boot_isr_tramp_157 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_157(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFD677 boot_isr_tramp_158 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_158(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFD68E boot_isr_tramp_159 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_159(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFD6A5 boot_isr_tramp_160 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_160(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFD6BC boot_isr_tramp_161 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_161(undefined4 param_1)
{
 isr_vec_161();
 return param_1;
}

/* @@ 0xFFFFD6D3 boot_isr_tramp_162 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_162(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFD6EA boot_isr_tramp_163 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_163(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFD701 boot_isr_tramp_164 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_164(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFD718 boot_isr_tramp_165 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_165(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFD72F boot_isr_tramp_166 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_166(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFD746 boot_isr_tramp_167 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_167(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

/* @@ 0xFFFFD75D boot_isr_tramp_168 | 23B | ghidra | callers(1): ? */
undefined4 boot_isr_tramp_168(undefined4 param_1)
{
 isr_default_rte();
 return param_1;
}

