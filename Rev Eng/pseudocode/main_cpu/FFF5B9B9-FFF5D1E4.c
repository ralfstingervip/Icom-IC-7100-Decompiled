/* @@ 0xFFF5B9B9 sub_FFF5B9B9 | 205B | ghidra | callers(0):  */
void sub_FFF5B9B9(byte *param_1,byte *param_2)
{
 bool bVar1;
 int iVar2;
 uint uVar3;
 byte *pbVar4;
 byte local_10;
 byte local_f;
 param_1[7] = param_2[9];
 iVar2 = sub_FFF5BFC3((char *)(param_1 + 5),param_2 + 5);
 if (iVar2 == 0) {
  pbVar4 = param_1;
  for (iVar2 = 5; iVar2 != 0; iVar2 = iVar2 + -1) {
   *pbVar4 = *param_2;
   pbVar4 = pbVar4 + 1;
   param_2 = param_2 + 1;
  }
 }
 else {
  uVar3 = (uint)(byte)(((param_2[3] - 0x30) * '\n' + param_2[4]) - 0x2f);
  bVar1 = 0x3b < uVar3;
  if (bVar1) {
   uVar3 = 0;
  }
  uVar3 = sub_FFF1A9C9(uVar3);
  param_1[3] = (char)(uVar3 >> 4) + 0x30;
  param_1[4] = ((byte)uVar3 & 0xf) + 0x30;
  if (bVar1) {
   uVar3 = ((*param_2 - 0x30) * 100 + (param_2[1] - 0x30) * 10 + (uint)param_2[2]) - 0x2f &
       0xffff;
   if (0xb3 < uVar3) {
    param_1[3] = 0x30;
    param_1[4] = 0x30;
    param_1[5] = 0x30;
    param_1[6] = 0x30;
    uVar3 = 0xb4;
   }
   sub_FFF1A9E2(&local_10,uVar3);
   *param_1 = (local_10 & 0xf) + 0x30;
   param_1[1] = (local_f >> 4) + 0x30;
   param_1[2] = (local_f & 0xf) + 0x30;
  }
  else {
   pbVar4 = param_1;
   for (iVar2 = 3; iVar2 != 0; iVar2 = iVar2 + -1) {
    *pbVar4 = *param_2;
    pbVar4 = pbVar4 + 1;
    param_2 = param_2 + 1;
   }
  }
 }
 iVar2 = 2;
 do {
  if (*param_1 != 0x30) {
   return;
  }
  *param_1 = 0x20;
  iVar2 = iVar2 + -1;
  param_1 = param_1 + 1;
 } while (iVar2 != 0);
 return;
}

/* @@ 0xFFF5BA86 sub_FFF5BA86 | 145B | ghidra | callers(0):  */
void sub_FFF5BA86(char *param_1,char *param_2)
{
 bool bVar1;
 int iVar2;
 uint uVar3;
 param_1[6] = param_2[8];
 iVar2 = sub_FFF5BFC3(param_1 + 4,(byte *)(param_2 + 4));
 if (iVar2 == 0) {
  *(undefined4 *)param_1 = *(undefined4 *)param_2;
 }
 else {
  uVar3 = (uint)(byte)(((param_2[2] + -0x30) * '\n' + param_2[3]) - 0x2f);
  bVar1 = 0x3b < uVar3;
  if (bVar1) {
   uVar3 = 0;
  }
  uVar3 = sub_FFF1A9C9(uVar3);
  param_1[2] = (char)(uVar3 >> 4) + '0';
  param_1[3] = ((byte)uVar3 & 0xf) + 0x30;
  if (bVar1) {
   uVar3 = (uint)(byte)(((*param_2 + -0x30) * '\n' + param_2[1]) - 0x2f);
   if (0x59 < uVar3) {
    builtin_strncpy(param_1 + 2,"0000",4);
    uVar3 = 0x5a;
   }
   uVar3 = sub_FFF1A9C9(uVar3);
   *param_1 = (char)(uVar3 >> 4) + '0';
   param_1[1] = ((byte)uVar3 & 0xf) + 0x30;
  }
  else {
   *(undefined2 *)param_1 = *(undefined2 *)param_2;
  }
 }
 if (*param_1 == '0') {
  *param_1 = ' ';
 }
 return;
}

/* @@ 0xFFF5BB17 sub_FFF5BB17 | 47B | ghidra | callers(0):  */
uint sub_FFF5BB17(byte param_1)
{
 uint uVar1;
 uint uVar2;
 uVar1 = 0x1b;
 uVar2 = uVar1;
 if (param_1 < DAT_0000ff2b) {
  do {
   if (((&DAT_0000d15f)[uVar2] != 0xff) && ((byte)(&DAT_0000d15f)[uVar2] <= param_1)) {
    uVar1 = uVar2 - 1;
    break;
   }
   uVar2 = uVar2 - 1 & 0xff;
   uVar1 = 0;
  } while (uVar2 != 0);
 }
 return uVar1 & 0xff;
}

/* @@ 0xFFF5BB46 sub_FFF5BB46 | 42B | ghidra | callers(1): sub_FFF30DE9 */
uint sub_FFF5BB46(void)
{
 char cVar1;
 uint uVar2;
 uVar2 = 0;
 if (DAT_0000ff2b == '\0') {
  uVar2 = 0xff;
 }
 else {
  do {
   cVar1 = sub_FFF5BB70(uVar2);
   if (cVar1 != '\0') {
    return uVar2;
   }
   uVar2 = uVar2 + 1 & 0xff;
  } while (uVar2 < 0x1b);
 }
 return uVar2;
}

/* @@ 0xFFF5BB70 sub_FFF5BB70 | 79B | ghidra | callers(16): sub_FFF30DE9, sub_FFF54FF6, sub_FFF55150, sub_FFF55246, sub_FFF552A5 */
char sub_FFF5BB70(uint param_1)
{
 char *pcVar1;
 uint uVar2;
 char cVar3;
 uVar2 = param_1 & 0xff;
 cVar3 = '\0';
 if (((DAT_0000ff2b != '\0') && (uVar2 < 0x1b)) && ((byte)(&DAT_0000d160)[uVar2] < 100)) {
  pcVar1 = &DAT_0000d160 + uVar2;
  do {
   if (0x19 < uVar2) goto LAB_fff5bbb4;
   uVar2 = uVar2 + 1 & 0xff;
  } while (99 < (byte)(&DAT_0000d160)[uVar2]);
  cVar3 = (&DAT_0000d160)[uVar2] - *pcVar1;
LAB_fff5bbb4:
  if (cVar3 == '\0') {
   cVar3 = DAT_0000ff2b - *pcVar1;
  }
 }
 return cVar3;
}

/* @@ 0xFFF5BBBF sub_FFF5BBBF | 35B | ghidra | callers(7): sub_FFF30DE9, sub_FFF316AD, sub_FFF3B345, sub_FFF550BC, sub_FFF55A13 */
int sub_FFF5BBBF(undefined4 param_1,char param_2)
{
 int iVar1;
 iVar1 = sub_FFF5C092(param_1,param_2 + -1,'\0');
 return iVar1;
}

/* @@ 0xFFF5BBC8 sub_FFF5BBC8 | 9B | ghidra | callers(2): sub_FFF30DE9, sub_FFF55D2C */
undefined1 sub_FFF5BBC8(void)
{
 return DAT_0000ff2b;
}

/* @@ 0xFFF5BBD1 sub_FFF5BBD1 | 56B | ghidra | callers(3): sub_FFF30DE9, sub_FFF30F0D, sub_FFF55E08 */
void sub_FFF5BBD1(int param_1,byte param_2,uint param_3)
{
 if ((param_2 < 0x1b) && ((uint)(byte)(&DAT_0000d160)[param_2] < (uint)DAT_0000ff2b)) {
  sub_FFF5C02F(param_1,(&DAT_0000d0fc)[(uint)(byte)(&DAT_0000d160)[param_2] + (param_3 & 0xff)],
        '\0');
  *(byte *)(param_1 + 0x1e) = param_2;
 }
 return;
}

/* @@ 0xFFF5BC09 sub_FFF5BC09 | 56B | ghidra | callers(1): sub_FFF5B00E */
bool sub_FFF5BC09(int *param_1,int *param_2,uint param_3,uint param_4)
{
 byte bVar1;
 int iVar2;
 uint uVar3;
 uVar3 = (uint)(byte)(&DAT_0000d160)[param_3 & 0xff] + (param_4 & 0xff);
 if (uVar3 < 100) {
  bVar1 = (&DAT_0000d0fc)[uVar3];
  iVar2 = sub_FFF5C0D7((uint)bVar1);
  *param_1 = iVar2;
  iVar2 = sub_FFF5C10A((uint)bVar1);
  *param_2 = iVar2;
 }
 return uVar3 < 100;
}

/* @@ 0xFFF5BC41 sub_FFF5BC41 | 112B | ghidra | callers(1): sub_FFF31101 */
void sub_FFF5BC41(undefined1 *param_1,undefined1 *param_2,uint param_3,uint param_4)
{
 uint uVar1;
 undefined1 *puVar2;
 int iVar3;
 undefined1 uVar4;
 undefined *puVar5;
 uVar1 = (uint)(byte)(&DAT_0000d0fc)
           [(uint)(byte)(&DAT_0000d160)[param_3 & 0xff] + (param_4 & 0xff)];
 puVar5 = &DAT_0000fc9a + uVar1 * 6;
 puVar2 = param_1;
 for (iVar3 = 3; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar2 = *puVar5;
  puVar2 = puVar2 + 1;
  puVar5 = puVar5 + 1;
 }
 puVar5 = &DAT_0000fc9d + uVar1 * 6;
 puVar2 = param_2;
 for (iVar3 = 3; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar2 = *puVar5;
  puVar2 = puVar2 + 1;
  puVar5 = puVar5 + 1;
 }
 iVar3 = sub_FFF57BF7(0xfef2,uVar1);
 uVar4 = 0x53;
 if (0 < iVar3) {
  uVar4 = 0x4e;
 }
 param_1[3] = uVar4;
 iVar3 = sub_FFF57C08(0xfef2,uVar1);
 uVar4 = 0x57;
 if (0 < iVar3) {
  uVar4 = 0x45;
 }
 param_2[3] = uVar4;
 return;
}

/* @@ 0xFFF5BCB1 sub_FFF5BCB1 | 43B | ghidra | callers(2): sub_FFF312EB, sub_FFF54755 */
void sub_FFF5BCB1(undefined1 *param_1,undefined1 *param_2)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = &DAT_0000ff0b;
 for (iVar2 = 9; iVar2 != 0; iVar2 = iVar2 + -1) {
  *param_1 = *puVar1;
  param_1 = param_1 + 1;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_0000ff14;
 for (iVar2 = 10; iVar2 != 0; iVar2 = iVar2 + -1) {
  *param_2 = *puVar1;
  param_2 = param_2 + 1;
  puVar1 = puVar1 + 1;
 }
 return;
}

/* @@ 0xFFF5BCDC sub_FFF5BCDC | 443B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF5BCDC(void)
{
 uint uVar1;
 byte bVar2;
 byte bVar3;
 uint uVar4;
 bool bVar5;
 undefined1 *puVar6;
 bool bVar7;
 undefined1 *puVar8;
 int iVar9;
 byte *pbVar10;
 uint uVar11;
 uint uVar12;
 uint uVar13;
 undefined1 auStack_78 [28];
 undefined4 uStack_5c;
 undefined1 local_58 [4];
 undefined1 local_54 [4];
 char local_50 [4];
 undefined1 auStack_4c [32];
 byte local_2c [4];
 byte local_28 [4];
 char local_24 [4];
 uVar12 = 0xff;
 uStack_5c = 0xfff5bcf5;
 sub_FFF5C062(&DAT_0000d0fc,'\0');
 DAT_0000ff2b = 0;
 puVar6 = &DAT_0000ff1e;
 uVar13 = 0xff;
 for (iVar9 = 0xd; iVar9 != 0; iVar9 = iVar9 + -1) {
  *puVar6 = 0xff;
  puVar6 = puVar6 + 1;
 }
 uVar11 = 0;
 do {
  bVar2 = (&DAT_0000d0fc)[uVar11];
  uVar4 = (uint)bVar2;
  if (uVar4 < 0x65) {
   bVar5 = true;
   if (uVar4 < 0x65) {
    uStack_5c = 0xfff5bd3d;
    bVar7 = sub_FFF1AA89(0xff1e,uVar4);
    if (!bVar7) goto LAB_fff5bd41;
   }
   else {
LAB_fff5bd41:
    if (uVar13 == 0xff) {
     uVar13 = uVar11;
    }
    bVar5 = false;
    uVar12 = uVar11;
   }
   if (uVar13 != 0xff) {
    uStack_5c = 0xfff5bd5f;
    sub_FFF56523(local_50,local_54,local_58);
    if (local_50[0] == '\x03') {
     local_50[0] = '\0';
     local_54[0] = 0;
     local_58[0] = 0;
     uStack_5c = 0xfff5bd74;
     sub_FFF5BFA4('\0',0,0);
    }
    uVar11 = uVar12 + 1;
    uVar1 = 100 - uVar11 & 0xff;
    if (uVar1 != 0) {
     puVar6 = &DAT_0000d0fc + uVar13;
     puVar8 = &DAT_0000d0fd + uVar12;
     if (puVar8 < puVar6) {
      puVar6 = puVar6 + uVar1;
      puVar8 = puVar8 + uVar1;
      uVar12 = uVar1;
      while( true ) {
       puVar8 = puVar8 + -1;
       puVar6 = puVar6 + -1;
       if (uVar12 == 0) break;
       *puVar6 = *puVar8;
       uVar12 = uVar12 - 1;
      }
     }
     else {
      for (uVar12 = uVar1; uVar12 != 0; uVar12 = uVar12 - 1) {
       *puVar6 = *puVar8;
       puVar6 = puVar6 + 1;
       puVar8 = puVar8 + 1;
      }
     }
    }
    puVar6 = &DAT_0000d0fc + uVar1 + uVar13;
    for (uVar12 = uVar11 - uVar13 & 0xff; uVar12 != 0; uVar12 = uVar12 - 1) {
     *puVar6 = 0xff;
     puVar6 = puVar6 + 1;
    }
    iVar9 = 0x1a;
    pbVar10 = &DAT_0000d160;
    do {
     bVar3 = *pbVar10;
     if ((bVar3 < 100) && (uVar13 <= bVar3)) {
      *pbVar10 = bVar3 - (char)(uVar11 - uVar13);
     }
     pbVar10 = pbVar10 + 1;
     iVar9 = iVar9 + -1;
    } while (iVar9 != 0);
    uVar12 = 0xff;
    uVar13 = 0xff;
   }
   if (bVar5) {
    uStack_5c = 0xfff5bdf8;
    sub_FFF1AAA0(0xff1e,uVar4,0);
    DAT_0000ff2b = DAT_0000ff2b + 1;
    uStack_5c = 0xfff5be0e;
    sub_FFF5C02F(auStack_4c,bVar2,'\0');
    puVar6 = auStack_78;
    puVar8 = auStack_4c;
    for (iVar9 = 0x1e; iVar9 != 0; iVar9 = iVar9 + -1) {
     *puVar6 = *puVar8;
     puVar6 = puVar6 + 1;
     puVar8 = puVar8 + 1;
    }
    sub_FFF5C13E(uVar4);
   }
  }
  else {
   if (uVar13 == 0xff) {
    uVar13 = uVar11;
   }
   uVar12 = uVar11;
  }
  bVar2 = DAT_0000ff2b;
  uVar11 = uVar11 + 1 & 0xff;
  if (99 < uVar11) {
   uVar12 = 0xff;
   uVar13 = 0;
   iVar9 = 0x1a;
   pbVar10 = &DAT_0000d160;
   do {
    bVar3 = *pbVar10;
    if (bVar3 < 100) {
     if ((bVar3 < bVar2) &&
      ((uVar12 = uVar12 & 0xff, uVar12 == 0xff || ((byte)(&DAT_0000d160)[uVar12] < bVar3))))
     {
      uVar12 = uVar13;
     }
     else {
      *pbVar10 = 0xff;
     }
    }
    uVar13 = uVar13 + 1;
    pbVar10 = pbVar10 + 1;
    iVar9 = iVar9 + -1;
   } while (iVar9 != 0);
   uStack_5c = 0xfff5be81;
   sub_FFF56523(local_24,local_28,local_2c);
   if (local_24[0] == '\x03') {
    uStack_5c = 0xfff5be91;
    sub_FFF5C3BF((uint)local_28[0],(uint)local_2c[0]);
    return;
   }
   return;
  }
 } while( true );
}

/* @@ 0xFFF5BE97 sub_FFF5BE97 | 269B | ghidra | callers(1): sub_FFF2FAB3 | strings: 89599999N; 179599999E */
void sub_FFF5BE97(char *param_1,char *param_2,char *param_3)
{
 char cVar1;
 uint uVar2;
 uint uVar3;
 char cVar4;
 uint uVar5;
 uint uVar6;
 byte bVar7;
 char local_20;
 ushort local_1f;
 byte local_1c;
 ushort local_1b;
 cVar4 = param_2[8];
 cVar1 = param_3[9];
 if ((*param_2 == '9') && (cVar4 == 'N')) {
  param_2 = "89599999N";
 }
 sub_FFF5B899(&local_20,param_2);
 uVar3 = (uint)local_1f;
 if (cVar4 == 'N') {
  bVar7 = local_20 + 0x5a;
 }
 else if (local_1f == 0) {
  bVar7 = 0x5a - local_20;
 }
 else {
  bVar7 = 0x59 - local_20;
  uVar3 = (int)&DAT_0000ea60 - uVar3 & 0xffff;
 }
 if (((*param_3 == '1') && (param_3[1] == '8')) && (cVar1 == 'E')) {
  param_3 = "179599999E";
 }
 sub_FFF5B846((char *)&local_1c,param_3);
 uVar2 = (uint)local_1c;
 uVar5 = (uint)local_1b;
 if (cVar1 == 'E') {
  uVar2 = uVar2 + 0xb4;
 }
 else if (local_1b == 0) {
  uVar2 = 0xb4 - uVar2;
 }
 else {
  uVar2 = 0xb3 - uVar2;
  uVar5 = (int)&DAT_0000ea60 - uVar5 & 0xffff;
 }
 *param_1 = (char)((uVar2 & 0xffff) / 0x14) + 'A';
 param_1[1] = bVar7 / 10 + 0x41;
 uVar6 = (int)((uVar2 & 0xffff) % 100) >> 1;
 param_1[2] = (char)uVar6 + (char)(uVar6 / 10) * -10 + '0';
 param_1[3] = bVar7 % 10 + 0x30;
 cVar4 = (char)(uVar5 / 5000);
 if ((uVar2 & 1) != 0) {
  cVar4 = cVar4 + '\f';
 }
 param_1[4] = cVar4 + 'A';
 param_1[5] = (char)(uVar3 / 0x9c4) + 'A';
 return;
}

/* @@ 0xFFF5BFA4 sub_FFF5BFA4 | 31B | ghidra | callers(7): sub_FFF34866, sub_FFF55CF4, sub_FFF5B74F, sub_FFF5BCDC, sub_FFF5C180 */
void sub_FFF5BFA4(char param_1,byte param_2,byte param_3)
{
 sub_FFF56558(param_1,param_2,param_3);
 if (param_1 == '\x03') {
  sub_FFF5C3BF((uint)param_2,(uint)param_3);
 }
 return;
}

/* @@ 0xFFF5BFC3 sub_FFF5BFC3 | 108B | ghidra | callers(2): sub_FFF5B9B9, sub_FFF5BA86 */
undefined4 sub_FFF5BFC3(char *param_1,byte *param_2)
{
 uint uVar1;
 undefined4 uVar2;
 uVar2 = 0;
 if (*param_2 == 0) {
  param_1[0] = '0';
  param_1[1] = '0';
 }
 else {
  uVar1 = (((param_2[3] - 0x30) +
       (*param_2 - 0x30) * 1000 + (param_2[1] - 0x30) * 100 + (param_2[2] - 0x30) * 10 &
      0xffff) * 0x3c) / 5000;
  uVar1 = ((uVar1 & 0xff) >> 1) + (uVar1 & 1);
  if (uVar1 < 0x3c) {
   uVar1 = sub_FFF1A9C9(uVar1);
   *param_1 = (char)(uVar1 >> 4) + '0';
   param_1[1] = ((byte)uVar1 & 0xf) + 0x30;
  }
  else {
   param_1[0] = '0';
   param_1[1] = '0';
   uVar2 = 1;
  }
 }
 return uVar2;
}

/* @@ 0xFFF5C02F sub_FFF5C02F | 25B | ghidra | callers(2): sub_FFF5BBD1, sub_FFF5BCDC */
int sub_FFF5C02F(undefined4 param_1,undefined1 param_2,char param_3)
{
 char cVar1;
 char local_10 [4];
 undefined1 local_c;
 undefined1 local_8;
 undefined4 local_4;
 local_10[1] = 0;
 local_10[2] = 0;
 local_c = 0;
 local_10[0] = param_3;
 local_8 = param_2;
 local_4 = param_1;
 cVar1 = sub_FFF5649F(local_10);
 return (int)cVar1;
}

/* @@ 0xFFF5C048 sub_FFF5C048 | 26B | ghidra | callers(1): sub_FFF5C4C1 */
int sub_FFF5C048(undefined4 param_1,undefined1 param_2,char param_3)
{
 char cVar1;
 char local_10 [4];
 undefined1 local_c;
 undefined1 local_8;
 undefined4 local_4;
 local_10[1] = 0;
 local_10[2] = 1;
 local_c = 0;
 local_10[0] = param_3;
 local_8 = param_2;
 local_4 = param_1;
 cVar1 = sub_FFF5649F(local_10);
 return (int)cVar1;
}

/* @@ 0xFFF5C062 sub_FFF5C062 | 24B | ghidra | callers(1): sub_FFF5BCDC */
int sub_FFF5C062(undefined4 param_1,char param_2)
{
 char cVar1;
 char local_10 [4];
 undefined1 local_c;
 undefined4 local_4;
 local_10[1] = 0;
 local_10[2] = 0;
 local_c = 2;
 local_10[0] = param_2;
 local_4 = param_1;
 cVar1 = sub_FFF5649F(local_10);
 return (int)cVar1;
}

/* @@ 0xFFF5C07A sub_FFF5C07A | 24B | ghidra | callers(4): sub_FFF5B4AB, sub_FFF5B56C, sub_FFF5B651, sub_FFF5B712 */
int sub_FFF5C07A(undefined4 param_1,char param_2)
{
 char cVar1;
 char local_10 [4];
 undefined1 local_c;
 undefined4 local_4;
 local_10[1] = 0;
 local_10[2] = 1;
 local_c = 2;
 local_10[0] = param_2;
 local_4 = param_1;
 cVar1 = sub_FFF5649F(local_10);
 return (int)cVar1;
}

/* @@ 0xFFF5C092 sub_FFF5C092 | 26B | ghidra | callers(0):  */
int sub_FFF5C092(undefined4 param_1,undefined1 param_2,char param_3)
{
 char cVar1;
 char local_10 [4];
 undefined1 local_c;
 undefined1 local_8;
 undefined4 local_4;
 local_10[1] = 0;
 local_10[2] = 0;
 local_c = 3;
 local_10[0] = param_3;
 local_8 = param_2;
 local_4 = param_1;
 cVar1 = sub_FFF5649F(local_10);
 return (int)cVar1;
}

/* @@ 0xFFF5C0AC sub_FFF5C0AC | 26B | ghidra | callers(0):  */
int sub_FFF5C0AC(undefined4 param_1,undefined1 param_2,char param_3)
{
 char cVar1;
 char local_10 [4];
 undefined1 local_c;
 undefined1 local_8;
 undefined4 local_4;
 local_10[1] = 0;
 local_10[2] = 1;
 local_c = 3;
 local_10[0] = param_3;
 local_8 = param_2;
 local_4 = param_1;
 cVar1 = sub_FFF5649F(local_10);
 return (int)cVar1;
}

/* @@ 0xFFF5C0C6 sub_FFF5C0C6 | 17B | ghidra | callers(1): sub_FFF5C3BF */
uint sub_FFF5C0C6(int param_1,uint param_2)
{
 return (int)(uint)*(byte *)(param_1 + ((int)param_2 >> 2)) >> ((param_2 & 3) << 1) & 3;
}

/* @@ 0xFFF5C0D7 sub_FFF5C0D7 | 51B | ghidra | callers(1): sub_FFF5BC09 */
int sub_FFF5C0D7(uint param_1)
{
 byte bVar1;
 byte bVar2;
 byte bVar3;
 int iVar4;
 iVar4 = (param_1 & 0xff) * 6;
 bVar1 = (&DAT_0000fc9a)[iVar4];
 bVar2 = (&DAT_0000fc9b)[iVar4];
 bVar3 = (&DAT_0000fc9c)[iVar4];
 iVar4 = sub_FFF57BF7(0xfef2,param_1 & 0xff);
 return ((uint)bVar2 * 0x100 + (uint)bVar1 * 60000 + (uint)bVar3) * iVar4;
}

/* @@ 0xFFF5C10A sub_FFF5C10A | 52B | ghidra | callers(1): sub_FFF5BC09 */
int sub_FFF5C10A(uint param_1)
{
 byte bVar1;
 byte bVar2;
 byte bVar3;
 int iVar4;
 iVar4 = (param_1 & 0xff) * 6;
 bVar1 = (&DAT_0000fc9d)[iVar4];
 bVar2 = (&DAT_0000fc9e)[iVar4];
 bVar3 = (&DAT_0000fc9f)[iVar4];
 iVar4 = sub_FFF57C08(0xfef2,param_1 & 0xff);
 return ((uint)bVar2 * 0x100 + (uint)bVar1 * 60000 + (uint)bVar3) * iVar4;
}

/* @@ 0xFFF5C13E sub_FFF5C13E | 66B | ghidra | callers(2): sub_FFF5BCDC, sub_FFF5C4C1 */
void sub_FFF5C13E(uint param_1)
{
 int iVar1;
 undefined1 in_stack_00000004;
 undefined1 in_stack_00000005;
 undefined1 in_stack_00000006;
 char in_stack_00000007;
 undefined1 in_stack_00000008;
 undefined1 in_stack_00000009;
 undefined1 in_stack_0000000a;
 char in_stack_0000000b;
 sub_FFF35CF7();
 iVar1 = (param_1 & 0xff) * 6;
 (&DAT_0000fc9a)[iVar1] = in_stack_00000004;
 (&DAT_0000fc9b)[iVar1] = in_stack_00000005;
 (&DAT_0000fc9c)[iVar1] = in_stack_00000006;
 (&DAT_0000fc9d)[iVar1] = in_stack_00000008;
 (&DAT_0000fc9e)[iVar1] = in_stack_00000009;
 (&DAT_0000fc9f)[iVar1] = in_stack_0000000a;
 sub_FFF57BD6(0xfef2,param_1 & 0xff,in_stack_0000000b,in_stack_00000007);
 sub_FFF35D14();
 return;
}

/* @@ 0xFFF5C180 sub_FFF5C180 | 83B | ghidra | callers(1): sub_FFF5B624 */
void sub_FFF5C180(byte param_1,byte param_2)
{
 byte local_14 [4];
 byte local_10 [4];
 char local_c [4];
 sub_FFF56523(local_c,local_10,local_14);
 if (local_c[0] == '\x03') {
  if (param_1 == local_10[0]) {
   if (local_14[0] == param_2) {
    local_c[0] = '\0';
    local_10[0] = 0;
    local_14[0] = 0;
    sub_FFF54D93();
    sub_FFF54D69();
   }
   else if (param_2 < local_14[0]) {
    local_14[0] = local_14[0] - 1;
   }
  }
  sub_FFF5BFA4(local_c[0],local_10[0],local_14[0]);
  sub_FFF54D1B();
 }
 return;
}

/* @@ 0xFFF5C1D3 sub_FFF5C1D3 | 63B | ghidra | callers(1): sub_FFF5B651 */
void sub_FFF5C1D3(byte param_1)
{
 byte local_10 [4];
 byte local_c [4];
 char local_8 [4];
 sub_FFF56523(local_8,local_c,local_10);
 if (local_8[0] == '\x03') {
  if (param_1 == local_c[0]) {
   local_8[0] = '\0';
   local_c[0] = 0;
   local_10[0] = 0;
   sub_FFF54D93();
   sub_FFF54D69();
  }
  sub_FFF5BFA4(local_8[0],local_c[0],local_10[0]);
  sub_FFF54D1B();
 }
 return;
}

/* @@ 0xFFF5C212 sub_FFF5C212 | 57B | ghidra | callers(1): sub_FFF5B624 */
void sub_FFF5C212(char param_1,byte param_2)
{
 byte local_10 [4];
 char local_c [4];
 sub_FFF56576(local_c,local_10);
 if (local_c[0] == param_1) {
  if (local_10[0] == param_2) {
   local_c[0] = -1;
   local_10[0] = 0xff;
  }
  else if (param_2 < local_10[0]) {
   local_10[0] = local_10[0] - 1;
  }
 }
 sub_FFF56582(local_c[0],local_10[0]);
 return;
}

/* @@ 0xFFF5C24B sub_FFF5C24B | 38B | ghidra | callers(1): sub_FFF5B651 */
void sub_FFF5C24B(char param_1)
{
 undefined1 local_c [4];
 char local_8 [4];
 sub_FFF56576(local_8,local_c);
 if (local_8[0] == param_1) {
  local_8[0] = -1;
  local_c[0] = 0xff;
 }
 sub_FFF56582(local_8[0],local_c[0]);
 return;
}

/* @@ 0xFFF5C271 sub_FFF5C271 | 78B | ghidra | callers(1): sub_FFF5C4C1 */
void sub_FFF5C271(byte *param_1,byte *param_2,uint param_3,byte param_4,undefined4 param_5)
{
 uint uVar1;
 byte bVar2;
 uint uVar3;
 char cVar4;
 uVar1 = (uint)param_4;
 uVar3 = (uint)*param_1;
 if (param_5._1_1_ == '\0') {
  if (uVar3 == (param_3 & 0xff)) {
   bVar2 = *param_2;
   if (bVar2 == param_5._0_1_) {
    if (uVar3 != uVar1) {
     *param_1 = param_4;
     cVar4 = sub_FFF5BB70(uVar1);
     *param_2 = cVar4 - 1;
     return;
    }
   }
   else if (param_5._0_1_ <= bVar2) {
    *param_2 = bVar2 - 1;
   }
  }
 }
 else if ((uVar3 == uVar1) && (param_5._0_1_ <= *param_2)) {
  *param_2 = *param_2 + 1;
  return;
 }
 return;
}

/* @@ 0xFFF5C2BF sub_FFF5C2BF | 40B | ghidra | callers(1): sub_FFF5B74F */
void sub_FFF5C2BF(char *param_1,byte *param_2,char param_3,byte param_4,undefined4 param_5)
{
 byte bVar1;
 if (param_3 == *param_1) {
  bVar1 = *param_2;
  if (bVar1 == param_4) {
   *param_2 = param_5._0_1_;
   return;
  }
  if (param_4 < bVar1) {
   if (param_5._0_1_ < bVar1) {
    return;
   }
   bVar1 = bVar1 - 1;
  }
  else {
   if (bVar1 < param_5._0_1_) {
    return;
   }
   bVar1 = bVar1 + 1;
  }
  *param_2 = bVar1;
 }
 return;
}

/* @@ 0xFFF5C2E7 sub_FFF5C2E7 | 103B | ghidra | callers(3): sub_FFF5484A, sub_FFF54E45, sub_FFF5C3BF */
void sub_FFF5C2E7(char *param_1,byte *param_2)
{
 ushort uVar1;
 uint uVar2;
 byte local_10;
 byte local_f;
 byte local_e;
 uVar1 = *(ushort *)(param_2 + 1);
 uVar2 = sub_FFF1A9C9((uint)*param_2);
 local_10 = (byte)uVar2;
 *param_1 = (char)((int)uVar2 >> 4) + '0';
 param_1[1] = (local_10 & 0xf) + 0x30;
 sub_FFF1AA0A((int)&local_10,(uint)uVar1,3);
 param_1[2] = (local_10 & 0xf) + 0x30;
 param_1[3] = (char)((int)(uint)local_f >> 4) + '0';
 param_1[4] = (local_f & 0xf) + 0x30;
 param_1[5] = (char)((int)(uint)local_e >> 4) + '0';
 param_1[6] = (local_e & 0xf) + 0x30;
 param_1[7] = '0';
 param_1[8] = param_2[3];
 return;
}

/* @@ 0xFFF5C34E sub_FFF5C34E | 113B | ghidra | callers(3): sub_FFF5484A, sub_FFF54E4F, sub_FFF5C3BF */
void sub_FFF5C34E(char *param_1,byte *param_2)
{
 ushort uVar1;
 byte local_10;
 byte local_f;
 byte local_e;
 uVar1 = *(ushort *)(param_2 + 1);
 sub_FFF1A9E2(&local_10,(uint)*param_2);
 *param_1 = (local_10 & 0xf) + 0x30;
 param_1[1] = (char)((int)(uint)local_f >> 4) + '0';
 param_1[2] = (local_f & 0xf) + 0x30;
 sub_FFF1AA0A((int)&local_10,(uint)uVar1,3);
 param_1[3] = (local_10 & 0xf) + 0x30;
 param_1[4] = (char)((int)(uint)local_f >> 4) + '0';
 param_1[5] = (local_f & 0xf) + 0x30;
 param_1[6] = (char)((int)(uint)local_e >> 4) + '0';
 param_1[7] = (local_e & 0xf) + 0x30;
 param_1[8] = '0';
 param_1[9] = param_2[3];
 return;
}

/* @@ 0xFFF5C3BF sub_FFF5C3BF | 187B | ghidra | callers(3): sub_FFF5BCDC, sub_FFF5BFA4, sub_FFF5C4C1 | strings: NENWSESW */
void sub_FFF5C3BF(uint param_1,uint param_2)
{
 uint uVar1;
 byte *pbVar2;
 char *pcVar3;
 byte *pbVar4;
 char *pcVar5;
 int iVar6;
 int iVar7;
 undefined *puVar8;
 byte abStack_20 [4];
 byte abStack_1c [4];
 char acStack_18 [12];
 iVar7 = (uint)(byte)(&DAT_0000d0fc)
           [(param_2 & 0xff) + (uint)(byte)(&DAT_0000d160)[param_1 & 0xff]] * 6;
 puVar8 = &DAT_0000fc9a + iVar7;
 uVar1 = sub_FFF5C0C6(0xfef2,(uint)(byte)(&DAT_0000d0fc)
                     [(param_2 & 0xff) +
                     (uint)(byte)(&DAT_0000d160)[param_1 & 0xff]]);
 pbVar2 = abStack_20;
 for (iVar6 = 3; iVar6 != 0; iVar6 = iVar6 + -1) {
  *pbVar2 = *puVar8;
  pbVar2 = pbVar2 + 1;
  puVar8 = puVar8 + 1;
 }
 pbVar2 = abStack_1c;
 pbVar4 = &DAT_0000fc9d + iVar7;
 for (iVar6 = 3; iVar6 != 0; iVar6 = iVar6 + -1) {
  *pbVar2 = *pbVar4;
  pbVar2 = pbVar2 + 1;
  pbVar4 = pbVar4 + 1;
 }
 if (3 < (int)uVar1) {
  uVar1 = 0;
 }
 abStack_20[3] = (&aNenwsesw)[uVar1 * 2];
 abStack_1c[3] = (&DAT_fff9ce00)[uVar1 * 2];
 sub_FFF35CF7();
 sub_FFF5C2E7(acStack_18,abStack_20);
 iVar6 = sub_FFF7B5FB(&DAT_0000ff0b,acStack_18,9);
 if (iVar6 != 0) {
  pcVar3 = &DAT_0000ff0b;
  pcVar5 = acStack_18;
  for (iVar6 = 9; iVar6 != 0; iVar6 = iVar6 + -1) {
   *pcVar3 = *pcVar5;
   pcVar3 = pcVar3 + 1;
   pcVar5 = pcVar5 + 1;
  }
 }
 sub_FFF5C34E(acStack_18,abStack_1c);
 iVar6 = sub_FFF7B5FB(&DAT_0000ff14,acStack_18,10);
 if (iVar6 != 0) {
  pcVar3 = &DAT_0000ff14;
  pcVar5 = acStack_18;
  for (iVar6 = 10; iVar6 != 0; iVar6 = iVar6 + -1) {
   *pcVar3 = *pcVar5;
   pcVar3 = pcVar3 + 1;
   pcVar5 = pcVar5 + 1;
  }
 }
 sub_FFF35D14();
 return;
}

/* @@ 0xFFF5C47A sub_FFF5C47A | 71B | ghidra | callers(1): sub_FFF5C4C1 */
uint sub_FFF5C47A(char *param_1)
{
 bool bVar1;
 char *pcVar2;
 uint uVar3;
 uint uVar4;
 uint uVar5;
 uint uVar6;
 uVar3 = 0;
 uVar5 = 0;
 uVar6 = 0xff;
 uVar4 = 8;
 pcVar2 = param_1;
 do {
  if (*pcVar2 != '\0') break;
  uVar3 = uVar3 + 1 & 0xff;
  pcVar2 = pcVar2 + 1;
 } while (uVar3 < 0xd);
 if (0xb < uVar3) {
  uVar4 = 4;
 }
 do {
  bVar1 = sub_FFF1AA89((int)(param_1 + uVar3),uVar5);
  if (bVar1) {
   uVar6 = uVar3 * 8 + uVar5;
   break;
  }
  uVar5 = uVar5 + 1 & 0xff;
 } while (uVar5 < uVar4);
 return uVar6 & 0xff;
}

/* @@ 0xFFF5C4C1 sub_FFF5C4C1 | 366B | ghidra | callers(1): sub_FFF57D52 */
void sub_FFF5C4C1(undefined1 *param_1,uint param_2,byte param_3,char param_4)
{
 uint uVar1;
 undefined1 *puVar2;
 char cVar4;
 uint uVar3;
 undefined1 *puVar5;
 int iVar6;
 uint uVar7;
 byte bVar8;
 uint uVar9;
 undefined1 auStackY_48 [24];
 undefined4 uStackY_30;
 undefined2 uVar10;
 byte local_28 [4];
 byte local_24 [4];
 char local_20 [4];
 byte local_1c [4];
 byte local_18 [4];
 uVar1 = param_2 & 0xff;
 uVar3 = (uint)param_3;
 sub_FFF56523(local_20,local_24,local_28);
 uVar9 = 0xff;
 sub_FFF56576(local_18,local_1c);
 if ((uVar3 < 100) && (param_4 == '\0')) {
  bVar8 = (&DAT_0000d0fc)[(byte)(&DAT_0000d160)[uVar1] + uVar3];
  puVar2 = auStackY_48;
  puVar5 = param_1;
  for (iVar6 = 0x1e; iVar6 != 0; iVar6 = iVar6 + -1) {
   *puVar2 = *puVar5;
   puVar2 = puVar2 + 1;
   puVar5 = puVar5 + 1;
  }
  sub_FFF5C13E((uint)bVar8);
  sub_FFF5C048(param_1,bVar8,'\v');
  if (uVar1 == (byte)param_1[0x1e]) {
   if (local_20[0] == '\x03') {
    sub_FFF5C3BF((uint)local_24[0],(uint)local_28[0]);
   }
   goto LAB_fff5c625;
  }
  sub_FFF5B56C(uVar1,uVar3);
  cVar4 = sub_FFF5BB70((uint)(byte)param_1[0x1e]);
  uVar9 = 0xfff5c541;
  sub_FFF5B4AB((int)cVar4,bVar8,(uint)(byte)param_1[0x1e]);
  bVar8 = param_1[0x1e];
  if (local_20[0] == '\x03') {
   uStackY_30 = 0xfff5c55c;
   sub_FFF5C271(local_24,local_28,uVar1,bVar8,CONCAT13(param_3,(int3)uVar9) & 0xff00ffff);
   sub_FFF5BFA4(local_20[0],local_24[0],local_28[0]);
   uVar9 = 0xfff5c56b;
   sub_FFF54D1B();
   bVar8 = param_1[0x1e];
  }
  uVar9 = uVar9 & 0xffff;
 }
 else {
  if (DAT_0000ff2b < 100) {
   uVar9 = sub_FFF5C47A(&DAT_0000ff1e);
  }
  if (99 < uVar9) goto LAB_fff5c625;
  puVar2 = auStackY_48;
  puVar5 = param_1;
  for (iVar6 = 0x1e; iVar6 != 0; iVar6 = iVar6 + -1) {
   *puVar2 = *puVar5;
   puVar2 = puVar2 + 1;
   puVar5 = puVar5 + 1;
  }
  sub_FFF5C13E(uVar9);
  sub_FFF5C048(param_1,(byte)uVar9,'\v');
  uVar7 = (uint)(byte)param_1[0x1e];
  if (uVar7 != uVar1) {
   cVar4 = sub_FFF5BB70(uVar7);
   uVar3 = (uint)cVar4;
   uVar7 = (uint)(byte)param_1[0x1e];
  }
  uVar10 = 0xc5dc;
  sub_FFF5B4AB(uVar3,(byte)uVar9,uVar7);
  bVar8 = param_1[0x1e];
  if (local_20[0] == '\x03') {
   uStackY_30 = 0xfff5c5f7;
   sub_FFF5C271(local_24,local_28,uVar1,bVar8,CONCAT13((char)uVar3,CONCAT12(1,uVar10)));
   sub_FFF5BFA4(local_20[0],local_24[0],local_28[0]);
   uVar10 = 0xc606;
   sub_FFF54D1B();
   bVar8 = param_1[0x1e];
  }
  uVar9 = (uint)CONCAT12(1,uVar10);
 }
 uStackY_30 = 0xfff5c61b;
 sub_FFF5C271(local_18,local_1c,uVar1,bVar8,CONCAT13((char)uVar3,(int3)uVar9));
 sub_FFF56582(local_18[0],local_1c[0]);
LAB_fff5c625:
 sub_FFF54D2B(-1);
 return;
}

/* @@ 0xFFF5C62F sub_FFF5C62F | 27B | ghidra | callers(2): sub_FFF1C774, sub_FFF42FC7 */
void sub_FFF5C62F(void)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = &DAT_00011527;
 for (iVar2 = 9; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0xff;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_00011530;
 for (iVar2 = 10; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0xff;
  puVar1 = puVar1 + 1;
 }
 return;
}

/* @@ 0xFFF5C64A sub_FFF5C64A | 40B | ghidra | callers(1): sub_FFF46DA1 */
void sub_FFF5C64A(undefined1 *param_1,undefined1 *param_2)
{
 undefined1 *puVar1;
 int iVar2;
 sub_FFF35CF7();
 puVar1 = &DAT_00011527;
 for (iVar2 = 9; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = *param_1;
  puVar1 = puVar1 + 1;
  param_1 = param_1 + 1;
 }
 puVar1 = &DAT_00011530;
 for (iVar2 = 10; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = *param_2;
  puVar1 = puVar1 + 1;
  param_2 = param_2 + 1;
 }
 sub_FFF35D14();
 return;
}

/* @@ 0xFFF5C672 sub_FFF5C672 | 29B | ghidra | callers(1): sub_FFF5C7D2 */
void sub_FFF5C672(undefined1 *param_1,undefined1 *param_2)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = &DAT_00011527;
 for (iVar2 = 9; iVar2 != 0; iVar2 = iVar2 + -1) {
  *param_1 = *puVar1;
  param_1 = param_1 + 1;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_00011530;
 for (iVar2 = 10; iVar2 != 0; iVar2 = iVar2 + -1) {
  *param_2 = *puVar1;
  param_2 = param_2 + 1;
  puVar1 = puVar1 + 1;
 }
 return;
}

/* @@ 0xFFF5C68F sub_FFF5C68F | 15B | ghidra | callers(1): sub_FFF3C971 */
bool sub_FFF5C68F(void)
{
 return DAT_00011527 != -1;
}

/* @@ 0xFFF5C69E sub_FFF5C69E | 45B | ghidra | callers(2): sub_FFF5C6CB, sub_FFF5C7D2 */
void sub_FFF5C69E(void)
{
 undefined2 *puVar1;
 undefined1 *puVar2;
 int iVar3;
 puVar1 = &DAT_000012a0;
 for (iVar3 = 0x28; iVar3 != 0; iVar3 = iVar3 + -1) {
  *(undefined1 *)puVar1 = 0xff;
  puVar1 = (undefined2 *)((int)puVar1 + 1);
 }
 puVar2 = &DAT_000012c8;
 for (iVar3 = 0x50; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar2 = 0xff;
  puVar2 = puVar2 + 1;
 }
 puVar2 = &DAT_00001318;
 for (iVar3 = 0x14; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar2 = 0xff;
  puVar2 = puVar2 + 1;
 }
 return;
}

/* @@ 0xFFF5C6CB sub_FFF5C6CB | 21B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF5C6CB(void)
{
 DAT_0000132c = 1;
 DAT_00011525 = 0;
 sub_FFF5C69E();
 return;
}

/* @@ 0xFFF5C6E0 sub_FFF5C6E0 | 44B | ghidra | callers(1): sub_FFF58AF2 */
void sub_FFF5C6E0(void)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = &DAT_0000ff2c;
 for (iVar2 = 0xa8c; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0xff;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_000109b8;
 for (iVar2 = 0xa8c; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0xff;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_00011444;
 for (iVar2 = 0xe1; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 return;
}

/* @@ 0xFFF5C70C sub_FFF5C70C | 50B | ghidra | callers(2): sub_FFF5945E, sub_FFF5C73E */
void sub_FFF5C70C(uint param_1)
{
 undefined1 *puVar1;
 int iVar2;
 int iVar3;
 iVar3 = (param_1 & 0xffff) * 3;
 puVar1 = &DAT_0000ff2c + iVar3;
 for (iVar2 = 3; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0xff;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_000109b8 + iVar3;
 for (iVar2 = 3; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0xff;
  puVar1 = puVar1 + 1;
 }
 DAT_00011525._1_1_ = 1;
 return;
}

/* @@ 0xFFF5C73E sub_FFF5C73E | 96B | ghidra | callers(1): sub_FFF5934D */
void sub_FFF5C73E(uint param_1,int param_2,char param_3)
{
 uint uVar1;
 undefined1 *puVar2;
 undefined1 *puVar3;
 int iVar4;
 uVar1 = param_1 & 0xffff;
 if ((param_3 == '\0') || ((*(byte *)(param_2 + 8) & 0xf) >> 2 == 0)) {
  sub_FFF5C70C(uVar1);
 }
 else {
  puVar2 = &DAT_0000ff2c + uVar1 * 3;
  puVar3 = (undefined1 *)(param_2 + 0x32);
  for (iVar4 = 3; iVar4 != 0; iVar4 = iVar4 + -1) {
   *puVar2 = *puVar3;
   puVar2 = puVar2 + 1;
   puVar3 = puVar3 + 1;
  }
  puVar2 = &DAT_000109b8 + uVar1 * 3;
  puVar3 = (undefined1 *)(param_2 + 0x36);
  for (iVar4 = 3; iVar4 != 0; iVar4 = iVar4 + -1) {
   *puVar2 = *puVar3;
   puVar2 = puVar2 + 1;
   puVar3 = puVar3 + 1;
  }
  sub_FFF57BD6(0x11444,uVar1,*(char *)(param_2 + 0x39),*(char *)(param_2 + 0x35));
 }
 DAT_00011525._1_1_ = 1;
 return;
}

/* @@ 0xFFF5C79E sub_FFF5C79E | 21B | ghidra | callers(2): sub_FFF4D153, sub_FFF5C7D2 */
void sub_FFF5C79E(void)
{
 DAT_0000132c = 1;
 DAT_00011525 = 0x101;
 return;
}

/* @@ 0xFFF5C7B3 sub_FFF5C7B3 | 31B | ghidra | callers(1): sub_FFF28C7C */
void sub_FFF5C7B3(void)
{
 bool bVar1;
 bVar1 = sub_FFF35CBE(3);
 if ((bVar1) && (DAT_00011525._0_1_ != '\0')) {
  DAT_00011525._0_1_ = 0;
  sub_FFF35CCF(3);
  return;
 }
 return;
}

/* @@ 0xFFF5C7D2 sub_FFF5C7D2 | 838B | ghidra | callers(1): sub_FFF4301D */
void sub_FFF5C7D2(void)
{
 undefined4 uVar1;
 undefined4 uVar2;
 bool bVar7;
 short sVar6;
 int iVar3;
 uint uVar4;
 uint uVar5;
 undefined1 *puVar8;
 undefined2 *puVar9;
 undefined1 uVar10;
 undefined4 *puVar11;
 uint uVar12;
 uint uVar13;
 byte *pbVar14;
 byte *pbVar15;
 double dVar16;
 double dVar17;
 byte abStack_3c [4];
 byte abStack_38 [4];
 char local_34;
 byte abStack_30 [5];
 byte abStack_2b [4];
 char local_27;
 undefined1 *local_24;
 bVar7 = sub_FFF54E36();
 sub_FFF35CF7();
 if (bVar7) {
  sub_FFF54DE3((char *)abStack_3c,'\x01');
  sub_FFF54DEE((char *)abStack_30,'\x01');
 }
 else {
  sub_FFF5C672(abStack_3c,abStack_30);
 }
 sub_FFF35D14();
 sVar6 = sub_FFF5B3F8(abStack_3c);
 dVar16 = sub_FFF7BCA1((int)sVar6);
 sVar6 = sub_FFF5B448(abStack_38);
 dVar17 = sub_FFF7BCA1((int)sVar6);
 dVar17 = sub_FFF7B729(dVar17,10000.0);
 dVar16 = sub_FFF7B83B(dVar16,dVar17);
 iVar3 = sub_FFF5B46D(local_34);
 dVar17 = sub_FFF7BC64(iVar3);
 dVar16 = sub_FFF7BD59(dVar16,dVar17);
 DAT_00001340 = (undefined4)((ulonglong)dVar16 >> 0x20);
 DAT_00001344 = SUB84(dVar16,0);
 sVar6 = sub_FFF5B41C(abStack_30);
 dVar16 = sub_FFF7BCA1((int)sVar6);
 sVar6 = sub_FFF5B448(abStack_2b);
 dVar17 = sub_FFF7BCA1((int)sVar6);
 dVar17 = sub_FFF7B729(dVar17,10000.0);
 dVar16 = sub_FFF7B83B(dVar16,dVar17);
 iVar3 = sub_FFF5B46D(local_27);
 dVar17 = sub_FFF7BC64(iVar3);
 dVar16 = sub_FFF7BD59(dVar16,dVar17);
 DAT_00001348 = (undefined4)((ulonglong)dVar16 >> 0x20);
 DAT_0000134c = SUB84(dVar16,0);
 iVar3 = sub_FFF7BB78(dVar16,-10800.0);
 dVar16 = (double)CONCAT44(DAT_00001348,DAT_0000134c);
 if (iVar3 != 0) {
  dVar16 = sub_FFF7B83B((double)CONCAT44(DAT_00001348,DAT_0000134c),21600.0);
 }
 DAT_00001348 = (undefined4)((ulonglong)dVar16 >> 0x20);
 DAT_0000134c = SUB84(dVar16,0);
 uVar13 = 0;
 sub_FFF5C69E();
 DAT_00011525._1_1_ = '\0';
 local_24 = &DAT_00011444;
 pbVar15 = &DAT_0000ff2c;
 pbVar14 = &DAT_000109b8;
 while (*pbVar15 == 0xff) {
LAB_fff5cada:
  uVar13 = uVar13 + 1;
  pbVar14 = pbVar14 + 3;
  pbVar15 = pbVar15 + 3;
  if ((899 < (int)uVar13) || ((char)DAT_00011525 != '\0')) {
   sub_FFF35CF7();
   if ((char)DAT_00011525 == '\0') {
    DAT_0000132c = 0;
   }
   else {
    sub_FFF5C79E();
   }
   sub_FFF35D14();
   return;
  }
 }
 dVar16 = sub_FFF7BCA1((uint)*pbVar15);
 dVar16 = sub_FFF7BD59(dVar16,60.0);
 dVar17 = sub_FFF7BC64((uint)*(ushort *)(pbVar15 + 1));
 dVar17 = sub_FFF7B729(dVar17,1000.0);
 dVar16 = sub_FFF7B83B(dVar16,dVar17);
 DAT_00001330 = (undefined4)((ulonglong)dVar16 >> 0x20);
 DAT_00001334 = SUB84(dVar16,0);
 dVar16 = sub_FFF7BCA1((uint)*pbVar14);
 dVar16 = sub_FFF7BD59(dVar16,60.0);
 dVar17 = sub_FFF7BC64((uint)*(ushort *)(pbVar14 + 1));
 dVar17 = sub_FFF7B729(dVar17,1000.0);
 dVar16 = sub_FFF7B83B(dVar16,dVar17);
 uVar2 = DAT_00001334;
 uVar1 = DAT_00001330;
 DAT_00001338 = (undefined4)((ulonglong)dVar16 >> 0x20);
 DAT_0000133c = SUB84(dVar16,0);
 iVar3 = sub_FFF57BF7((int)local_24,uVar13);
 dVar16 = sub_FFF7BC64(iVar3);
 dVar16 = sub_FFF7BD59((double)CONCAT44(uVar1,uVar2),dVar16);
 uVar2 = DAT_0000133c;
 uVar1 = DAT_00001338;
 DAT_00001330 = (undefined4)((ulonglong)dVar16 >> 0x20);
 DAT_00001334 = SUB84(dVar16,0);
 iVar3 = sub_FFF57C08((int)local_24,uVar13);
 dVar16 = sub_FFF7BC64(iVar3);
 dVar16 = sub_FFF7BD59((double)CONCAT44(uVar1,uVar2),dVar16);
 DAT_00001338 = (undefined4)((ulonglong)dVar16 >> 0x20);
 DAT_0000133c = SUB84(dVar16,0);
 iVar3 = sub_FFF7BB78(dVar16,-10800.0);
 dVar16 = (double)CONCAT44(DAT_00001338,DAT_0000133c);
 if (iVar3 != 0) {
  dVar16 = sub_FFF7B83B((double)CONCAT44(DAT_00001338,DAT_0000133c),21600.0);
 }
 DAT_00001338 = (undefined4)((ulonglong)dVar16 >> 0x20);
 DAT_0000133c = SUB84(dVar16,0);
 sub_FFF54111((double *)&DAT_00001350,(double *)&DAT_00001330,(double *)&DAT_00001340,0);
 uVar12 = 0;
 dVar16 = sub_FFF7BD59((double)CONCAT44(DAT_00001350,DAT_00001354),100.0);
 uVar4 = sub_FFF7BCD1(dVar16);
LAB_fff5ca28:
 if ((*(uint *)(&DAT_000012c8 + uVar12 * 4) <= uVar4) ||
  (iVar3 = sub_FFF7BB78((double)CONCAT44(DAT_00001350,DAT_00001354),160.0), iVar3 == 0))
 goto LAB_fff5cace;
 puVar8 = &DAT_0000132a;
 puVar11 = &DAT_00001310;
 puVar9 = &DAT_000012c4;
 for (iVar3 = 0x13; (int)uVar12 < iVar3; iVar3 = iVar3 + -1) {
  puVar9[1] = *puVar9;
  puVar11[1] = *puVar11;
  puVar8[1] = *puVar8;
  puVar9 = puVar9 + -1;
  puVar11 = puVar11 + -1;
  puVar8 = puVar8 + -1;
 }
 iVar3 = sub_FFF7BBF0((double)CONCAT44(DAT_00001358,DAT_0000135c),0.0);
 if (iVar3 == 0) {
  uVar5 = sub_FFF7BCD1((double)CONCAT44(DAT_00001358,DAT_0000135c));
  uVar5 = ((uVar5 & 0xffff) << 2) / 0x2d;
  uVar5 = ((uVar5 & 0xff) >> 1) + (uVar5 & 1);
  uVar10 = (undefined1)uVar5;
  if (0xf < uVar5) {
   uVar10 = 0;
  }
 }
 else {
  uVar10 = 0xff;
 }
 (&DAT_000012a0)[uVar12] = (short)uVar13;
 (&DAT_00001318)[uVar12] = uVar10;
 *(uint *)(&DAT_000012c8 + uVar12 * 4) = uVar4;
 goto LAB_fff5cada;
LAB_fff5cace:
 uVar12 = uVar12 + 1 & 0xff;
 if (0x13 < uVar12) goto LAB_fff5cada;
 goto LAB_fff5ca28;
}

/* @@ 0xFFF5CB18 sub_FFF5CB18 | 228B | ghidra | callers(2): sub_FFF1178D, sub_FFF667B6 */
void sub_FFF5CB18(byte *param_1,byte *param_2,byte *param_3,byte *param_4,undefined4 param_5)
{
 uint uVar1;
 uint uVar2;
 uint uVar3;
 int iVar4;
 uint uVar5;
 short sVar6;
 byte bVar7;
 int iVar8;
 byte bVar9;
 uint uVar10;
 byte bVar11;
 if (((param_5._0_2_ == 0) || (*param_3 == 0xff)) || (*param_4 == 0xff)) {
  for (iVar8 = 3; iVar8 != 0; iVar8 = iVar8 + -1) {
   *param_1 = *param_3;
   param_1 = param_1 + 1;
   param_3 = param_3 + 1;
  }
  for (iVar8 = 3; iVar8 != 0; iVar8 = iVar8 + -1) {
   *param_2 = *param_4;
   param_2 = param_2 + 1;
   param_4 = param_4 + 1;
  }
  return;
 }
 uVar1 = (int)param_5._0_2_ + (uint)param_4[1] + 0x5a0 & 0xffff;
 uVar10 = uVar1 / 0x3c + (uint)*param_4;
 bVar11 = param_3[2];
 uVar3 = (uint)bVar11;
 if (uVar10 < 0x18) {
  iVar8 = -1;
 }
 else if (uVar10 < 0x30) {
  iVar8 = 0;
  uVar10 = uVar10 - 0x18;
 }
 else {
  iVar8 = 1;
  uVar10 = uVar10 - 0x30;
 }
 iVar4 = sub_FFF5CD2A(uVar3,param_3[1],(uint)*param_3);
 uVar2 = iVar4 + iVar8 & 0xffff;
 if (uVar2 == 0) {
  bVar11 = (char)(uVar3 + 99) + (char)((uVar3 + 99) / 100) * -100;
  bVar9 = 0xc;
  bVar7 = 0x1f;
 }
 else {
  uVar5 = sub_FFF5CD2A(uVar3,0xc,0x1f);
  if (uVar5 < uVar2) {
   bVar11 = (char)(uVar3 + 1) + (char)((uVar3 + 1) / 100) * -100;
   bVar9 = 1;
   bVar7 = 1;
  }
  else {
   sVar6 = sub_FFF5CD8B(uVar3,(ushort)(iVar4 + iVar8));
   bVar7 = (char)sVar6 + (char)((int)sVar6 / 100) * -100;
   bVar9 = (byte)((int)sVar6 / 100);
  }
 }
 param_2[2] = param_4[2];
 param_2[1] = (char)uVar1 + (char)(uVar1 / 0x3c) * -0x3c;
 *param_2 = (byte)uVar10;
 *param_1 = bVar7;
 param_1[1] = bVar9;
 param_1[2] = bVar11;
 return;
}

/* @@ 0xFFF5CBFC sub_FFF5CBFC | 302B | ghidra | callers(14): sub_FFF2649D, sub_FFF2CE54, sub_FFF2FFAD, sub_FFF30996, sub_FFF310B5 */
void sub_FFF5CBFC(byte *param_1,byte *param_2,byte *param_3,byte *param_4,undefined4 param_5)
{
 uint uVar1;
 uint uVar2;
 uint uVar3;
 uint uVar4;
 uint uVar5;
 int iVar6;
 short sVar7;
 int iVar8;
 if (((param_5._0_2_ == 0) || (*param_3 == 0x99)) || (*param_4 == 0x99)) {
  for (iVar8 = 3; iVar8 != 0; iVar8 = iVar8 + -1) {
   *param_1 = *param_3;
   param_1 = param_1 + 1;
   param_3 = param_3 + 1;
  }
  for (iVar8 = 3; iVar8 != 0; iVar8 = iVar8 + -1) {
   *param_2 = *param_4;
   param_2 = param_2 + 1;
   param_4 = param_4 + 1;
  }
  return;
 }
 uVar1 = sub_FFF1A958((uint)param_3[2]);
 uVar2 = sub_FFF1A958((uint)param_3[1]);
 uVar3 = sub_FFF1A958((uint)*param_3);
 uVar4 = sub_FFF1A958((uint)*param_4);
 uVar5 = sub_FFF1A958((uint)param_4[1]);
 uVar5 = (int)param_5._0_2_ + uVar5 + 0x5a0 & 0xffff;
 uVar4 = uVar5 / 0x3c + uVar4 & 0xffff;
 if (uVar4 < 0x18) {
  iVar8 = -1;
 }
 else if (uVar4 < 0x30) {
  iVar8 = 0;
  uVar4 = uVar4 - 0x18;
 }
 else {
  iVar8 = 1;
  uVar4 = uVar4 - 0x30;
 }
 iVar6 = sub_FFF5CD2A(uVar1,(byte)uVar2,uVar3);
 uVar2 = iVar6 + iVar8 & 0xffff;
 if (uVar2 == 0) {
  uVar1 = (int)(uVar1 + 99) % 100;
  uVar2 = 0xc;
  uVar3 = 0x1f;
 }
 else {
  uVar3 = sub_FFF5CD2A(uVar1,0xc,0x1f);
  if (uVar3 < uVar2) {
   uVar2 = 1;
   uVar1 = (int)(uVar1 + 1) % 100;
   uVar3 = 1;
  }
  else {
   sVar7 = sub_FFF5CD8B(uVar1,(ushort)(iVar6 + iVar8));
   uVar3 = (int)sVar7 % 100;
   uVar2 = (int)sVar7 / 100;
  }
 }
 param_2[2] = param_4[2];
 uVar5 = sub_FFF1A9C9(uVar5 % 0x3c);
 param_2[1] = (byte)uVar5;
 uVar5 = sub_FFF1A9C9(uVar4 & 0xff);
 *param_2 = (byte)uVar5;
 uVar5 = sub_FFF1A9C9(uVar3 & 0xff);
 *param_1 = (byte)uVar5;
 uVar5 = sub_FFF1A9C9(uVar2 & 0xff);
 param_1[1] = (byte)uVar5;
 uVar5 = sub_FFF1A9C9(uVar1 & 0xff);
 param_1[2] = (byte)uVar5;
 return;
}

/* @@ 0xFFF5CD2A sub_FFF5CD2A | 97B | ghidra | callers(4): sub_FFF493EC, sub_FFF49426, sub_FFF5CB18, sub_FFF5CBFC */
int sub_FFF5CD2A(uint param_1,byte param_2,uint param_3)
{
 uint uVar1;
 byte bVar2;
 byte *pbVar3;
 undefined1 *puVar4;
 int iVar5;
 int iVar6;
 byte *pbVar7;
 byte local_18 [12];
 pbVar3 = local_18;
 pbVar7 = local_18;
 puVar4 = &DAT_fff9ef68;
 for (iVar5 = 0xc; iVar5 != 0; iVar5 = iVar5 + -1) {
  *pbVar3 = *puVar4;
  pbVar3 = pbVar3 + 1;
  puVar4 = puVar4 + 1;
 }
 uVar1 = param_1 & 0xffff;
 if ((((param_1 & 3) == 0) && (uVar1 != (uVar1 / 100) * 100)) || (uVar1 == (uVar1 / 400) * 400)) {
  local_18[1] = local_18[1] + '\x01';
 }
 iVar5 = 0;
 if (1 < param_2) {
  for (iVar6 = 0; iVar6 < (int)(uint)(byte)(param_2 - 1); iVar6 = iVar6 + 1) {
   bVar2 = *pbVar7;
   pbVar7 = pbVar7 + 1;
   iVar5 = iVar5 + (uint)bVar2;
  }
 }
 return (param_3 & 0xff) + iVar5;
}

/* @@ 0xFFF5CD8B sub_FFF5CD8B | 111B | ghidra | callers(3): sub_FFF49426, sub_FFF5CB18, sub_FFF5CBFC */
short sub_FFF5CD8B(uint param_1,ushort param_2)
{
 byte *pbVar1;
 ushort uVar2;
 undefined1 *puVar3;
 ushort uVar4;
 int iVar5;
 uint uVar6;
 byte local_14 [12];
 pbVar1 = local_14;
 puVar3 = &DAT_fff9ef74;
 for (iVar5 = 0xc; iVar5 != 0; iVar5 = iVar5 + -1) {
  *pbVar1 = *puVar3;
  pbVar1 = pbVar1 + 1;
  puVar3 = puVar3 + 1;
 }
 uVar6 = param_1 & 0xffff;
 if ((((param_1 & 3) == 0) && (uVar6 != (uVar6 / 100) * 100)) || (uVar6 == (uVar6 / 400) * 400)) {
  local_14[1] = local_14[1] + '\x01';
 }
 uVar4 = 0;
 uVar6 = 0;
 uVar2 = 1;
 do {
  if ((short)(param_2 - local_14[uVar6]) < 1) {
   uVar6 = 0xc;
   uVar4 = param_2;
  }
  else {
   param_2 = param_2 - local_14[uVar6];
   uVar2 = uVar2 + 1;
  }
  uVar6 = uVar6 + 1 & 0xff;
 } while (uVar6 < 0xc);
 return (uVar2 & 0xff) * 100 + (uVar4 & 0xff);
}

/* @@ 0xFFF5CDFA sub_FFF5CDFA | 95B | ghidra | callers(39): sub_FFF5D118, sub_FFF5D14A, sub_FFF5D22B, sub_FFF5D47F, sub_FFF5D5D6 */
void sub_FFF5CDFA(undefined1 *param_1)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = param_1;
 for (iVar2 = 0x38; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 *(undefined4 *)(param_1 + 0x14) = DAT_00001430;
 *(undefined4 *)(param_1 + 0x18) = DAT_00001434;
 *(undefined4 *)(param_1 + 0x1c) = DAT_00001438;
 *(undefined4 *)(param_1 + 0x20) = DAT_0000143c;
 *(undefined4 *)(param_1 + 0x24) = DAT_00001810;
 *(undefined4 *)(param_1 + 0x28) = DAT_00001440;
 *(undefined4 *)(param_1 + 0x2c) = DAT_00001444;
 *(undefined4 *)(param_1 + 0x30) = DAT_00001448;
 *(undefined4 *)(param_1 + 0x34) = DAT_0000144c;
 return;
}

/* @@ 0xFFF5CE59 sub_FFF5CE59 | 10B | ghidra | callers(1): sub_FFF0C94B */
void sub_FFF5CE59(void)
{
 DAT_00011689 = 1;
 return;
}

/* @@ 0xFFF5CE63 sub_FFF5CE63 | 170B | ghidra | callers(6): sub_FFF5CF5E, sub_FFF5D22B, sub_FFF5D47F, sub_FFF5D742, sub_FFF62817 */
undefined4 sub_FFF5CE63(undefined *param_1,char param_2)
{
 if (param_1 == (undefined *)0x0) {
  return 0;
 }
 if (param_1 == &DAT_ffffb9f3) {
  if (0 < DAT_000017a4) {
   return 0xfffffffb;
  }
  if (-1 < DAT_000017a4) {
   return 0xffffffff;
  }
 }
 else {
  if (param_1 == &DAT_ffffb9f6) {
   return 0xfffffffa;
  }
  if (param_1 == &DAT_ffffb9f9) {
   return 0xfffffff8;
  }
  if (param_1 == &DAT_ffffb9f7) {
   if (param_2 == 'F') {
    return 0xfffffff5;
   }
   return 0xfffffff4;
  }
  if (((param_1 == &DAT_ffffb9f5) || (param_1 == (undefined *)0x2)) ||
   (param_1 == (undefined *)0x1)) {
   return 0xfffffffc;
  }
  if (param_1 == &DAT_ffffb9ef) {
   return 0xfffffff9;
  }
  if (param_1 == &DAT_ffffb9e9) {
   return 0xfffffff1;
  }
  if (param_1 != &DAT_ffffb9fd) {
   if (param_1 == &DAT_ffffb9fa) {
    return 0xffffffff;
   }
   if (param_1 == &UNK_ffffb97d) {
    return 0xffffffec;
   }
   if (param_1 == &DAT_ffffb97e) {
    return 0xffffffeb;
   }
   return 0xffffffed;
  }
 }
 return 0xfffffffe;
}

/* @@ 0xFFF5CF0D sub_FFF5CF0D | 81B | ghidra | callers(7): sub_FFF5D22B, sub_FFF5D47F, sub_FFF5D642, sub_FFF5D742, sub_FFF5D853 */
int sub_FFF5CF0D(uint param_1)
{
 int iVar1;
 undefined4 extraout_R3;
 undefined4 uVar2;
 undefined4 extraout_R3_00;
 undefined4 *extraout_R4;
 undefined4 *puVar3;
 undefined4 *extraout_R4_00;
 sub_FFF35CF7();
 DAT_00011606 = DAT_00011606 + '\x01';
 DAT_00011607 = 1;
 sub_FFF35D14();
 uVar2 = extraout_R3;
 puVar3 = extraout_R4;
 if ((int)param_1 < 1) {
  iVar1 = 2;
 }
 else {
  do {
   iVar1 = sub_FFF5FAC8(param_1,1,uVar2,puVar3);
   if (iVar1 == 0) break;
   uVar2 = extraout_R3_00;
   puVar3 = extraout_R4_00;
  } while (-1 < iVar1);
 }
 sub_FFF35CF7();
 DAT_00011606 = DAT_00011606 + -1;
 sub_FFF35D14();
 return iVar1;
}

/* @@ 0xFFF5CF5E sub_FFF5CF5E | 107B | ghidra | callers(29): sub_FFF5D0F8, sub_FFF5D118, sub_FFF5D14A, sub_FFF5D5D6, sub_FFF5D853 */
undefined4 sub_FFF5CF5E(uint param_1,char param_2)
{
 undefined *puVar1;
 undefined4 uVar2;
 undefined4 extraout_R3;
 undefined4 extraout_R3_00;
 undefined4 *extraout_R4;
 undefined4 *puVar3;
 sub_FFF35CF7();
 DAT_00011606 = DAT_00011606 + '\x01';
 DAT_00011607 = 1;
 sub_FFF35D14();
 uVar2 = extraout_R3;
 puVar3 = extraout_R4;
 if ((int)param_1 < 1) {
  puVar1 = (undefined *)0x2;
 }
 else {
  do {
   puVar1 = (undefined *)sub_FFF5FAC8(param_1,1,uVar2,puVar3);
   if (puVar1 == (undefined *)0x0) break;
   puVar3 = (undefined4 *)&DAT_00011621;
   if ((DAT_00011621 == '\x11') && (0 < (int)puVar1)) {
    puVar1 = (undefined *)0x0;
    break;
   }
   uVar2 = extraout_R3_00;
  } while (-1 < (int)puVar1);
 }
 sub_FFF35CF7();
 DAT_00011606 = DAT_00011606 + -1;
 sub_FFF35D14();
 uVar2 = sub_FFF5CE63(puVar1,param_2);
 return uVar2;
}

/* @@ 0xFFF5CFC9 sub_FFF5CFC9 | 18B | ghidra | callers(14): sub_FFF0C94B, sub_FFF65480, sub_FFF654BE, sub_FFF68CE0, sub_FFF69080 */
bool sub_FFF5CFC9(void)
{
 bool bVar1;
 bVar1 = DAT_0001168b == '\0';
 if (bVar1) {
  DAT_0001168b = '\x01';
 }
 return bVar1;
}

/* @@ 0xFFF5CFDB sub_FFF5CFDB | 10B | ghidra | callers(15): sub_FFF0C94B, sub_FFF0D3B1, sub_FFF654BE, sub_FFF68CE0, sub_FFF68E05 */
undefined4 sub_FFF5CFDB(void)
{
 undefined4 in_R1;
 DAT_0001168b = 0;
 return in_R1;
}

/* @@ 0xFFF5CFE5 sub_FFF5CFE5 | 9B | ghidra | callers(1): sub_FFF68E05 */
undefined1 sub_FFF5CFE5(void)
{
 return DAT_0001168b;
}

/* @@ 0xFFF5CFEE sub_FFF5CFEE | 80B | ghidra | callers(1): sub_FFF5D47F */
void sub_FFF5CFEE(undefined1 *param_1,int param_2)
{
 undefined1 *puVar1;
 undefined1 *puVar2;
 int iVar3;
 char local_10;
 undefined1 local_f;
 undefined1 local_e;
 undefined1 local_d;
 undefined1 local_c;
 undefined1 local_b;
 short local_a;
 puVar2 = *(undefined1 **)(param_2 + 8);
 puVar1 = param_1;
 for (iVar3 = 0x14; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = puVar2 + 1;
 }
 param_1[0x14] = (char)*(undefined2 *)(param_2 + 0xc);
 param_1[0x15] = (char)*(undefined4 *)(param_2 + 0x24);
 sub_FFF7AB17(*(int *)(param_2 + 0x18),&local_10);
 param_1[0x16] = local_10;
 param_1[0x17] = local_f;
 param_1[0x18] = local_e;
 param_1[0x1a] = local_d;
 param_1[0x1b] = local_c;
 param_1[0x19] = local_b;
 param_1[0x1c] = (char)local_a + (char)((int)local_a / 100) * -100;
 param_1[0x1d] = (char)((int)local_a / 100);
 return;
}

/* @@ 0xFFF5D03E sub_FFF5D03E | 146B | ghidra | callers(4): sub_FFF5D22B, sub_FFF5F3E3, sub_FFF60775, sub_FFF628B7 */
void sub_FFF5D03E(undefined1 *param_1,int param_2)
{
 undefined1 *puVar1;
 undefined1 *puVar2;
 int iVar3;
 char local_10;
 undefined1 local_f;
 undefined1 local_e;
 undefined1 local_d;
 undefined1 local_c;
 undefined1 local_b;
 short local_a;
 puVar2 = *(undefined1 **)(param_2 + 8);
 puVar1 = param_1;
 for (iVar3 = 0x14; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = puVar2 + 1;
 }
 param_1[0x14] = (char)*(undefined2 *)(param_2 + 0xc);
 param_1[0x15] = (char)*(undefined4 *)(param_2 + 0x24);
 *(undefined4 *)(param_1 + 0x18) = *(undefined4 *)(param_2 + 0x14);
 *(undefined4 *)(param_1 + 0x2c) = *(undefined4 *)(param_2 + 0x1c);
 sub_FFF7AB17(*(int *)(param_2 + 0x1c),&local_10);
 param_1[0x24] = local_10;
 param_1[0x25] = local_f;
 param_1[0x26] = local_e;
 param_1[0x28] = local_d;
 param_1[0x29] = local_c;
 param_1[0x27] = local_b;
 param_1[0x2a] = (char)local_a + (char)((int)local_a / 100) * -100;
 param_1[0x2b] = (char)((int)local_a / 100);
 sub_FFF7AB17(*(int *)(param_2 + 0x18),&local_10);
 param_1[0x1c] = local_10;
 param_1[0x1d] = local_f;
 param_1[0x1e] = local_e;
 param_1[0x20] = local_d;
 param_1[0x21] = local_c;
 param_1[0x1f] = local_b;
 param_1[0x22] = (char)local_a + (char)((int)local_a / 100) * -100;
 param_1[0x23] = (char)((int)local_a / 100);
 return;
}

/* @@ 0xFFF5D0D0 sub_FFF5D0D0 | 20B | ghidra | callers(1): sub_FFF5D22B */
void sub_FFF5D0D0(undefined1 *param_1,int param_2)
{
 undefined1 *puVar1;
 undefined1 *puVar2;
 int iVar3;
 puVar2 = *(undefined1 **)(param_2 + 8);
 puVar1 = param_1;
 for (iVar3 = 0x14; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = puVar2 + 1;
 }
 param_1[0x14] = (char)*(undefined2 *)(param_2 + 0xc);
 return;
}

/* @@ 0xFFF5D0E4 sub_FFF5D0E4 | 20B | ghidra | callers(1): sub_FFF5D47F */
void sub_FFF5D0E4(undefined1 *param_1,int param_2)
{
 undefined1 *puVar1;
 undefined1 *puVar2;
 int iVar3;
 puVar2 = *(undefined1 **)(param_2 + 8);
 puVar1 = param_1;
 for (iVar3 = 0x14; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = puVar2 + 1;
 }
 param_1[0x14] = (char)*(undefined2 *)(param_2 + 0xc);
 return;
}

/* @@ 0xFFF5D0F8 sub_FFF5D0F8 | 32B | ghidra | callers(1): sub_FFF5E522 */
int sub_FFF5D0F8(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)
{
 uint uVar1;
 int iVar2;
 undefined4 local_4;
 uVar1 = sub_FFF613DD(param_1,&local_4,param_2);
 iVar2 = sub_FFF5CF5E(uVar1,'D');
 if (iVar2 == 0) {
  uVar1 = sub_FFF61405(local_4);
  iVar2 = sub_FFF5CF5E(uVar1,'D');
 }
 return iVar2;
}

/* @@ 0xFFF5D118 sub_FFF5D118 | 50B | ghidra | callers(1): sub_FFF5F6C0 */
int sub_FFF5D118(undefined4 param_1)
{
 uint uVar1;
 int iVar2;
 undefined1 auStack_40 [56];
 undefined4 local_8;
 sub_FFF5CDFA(auStack_40);
 uVar1 = sub_FFF61566(param_1,1,&local_8,auStack_40);
 iVar2 = sub_FFF5CF5E(uVar1,'F');
 if (iVar2 == 0) {
  uVar1 = sub_FFF6158E(local_8,0);
  iVar2 = sub_FFF5CF5E(uVar1,'F');
 }
 return iVar2;
}

/* @@ 0xFFF5D14A sub_FFF5D14A | 50B | ghidra | callers(1): sub_FFF5F6C0 */
int sub_FFF5D14A(undefined4 param_1)
{
 uint uVar1;
 int iVar2;
 undefined1 auStack_40 [56];
 undefined4 local_8;
 sub_FFF5CDFA(auStack_40);
 uVar1 = sub_FFF61566(param_1,0,&local_8,auStack_40);
 iVar2 = sub_FFF5CF5E(uVar1,'F');
 if (iVar2 == 0) {
  uVar1 = sub_FFF6158E(local_8,0);
  iVar2 = sub_FFF5CF5E(uVar1,'F');
 }
 return iVar2;
}

/* @@ 0xFFF5D17C sub_FFF5D17C | 93B | ghidra | callers(4): sub_FFF5D1D9, sub_FFF6B9D2, sub_FFF6BAA2, sub_FFF6BC31 */
uint sub_FFF5D17C(int param_1,char *param_2,uint param_3)
{
 uint uVar1;
 uint uVar2;
 byte *pbVar3;
 byte bVar4;
 int iVar5;
 char *pcVar6;
 uint uVar7;
 byte local_18 [4];
 pbVar3 = local_18;
 uVar1 = param_3 & 0xff;
 uVar7 = 0;
 uVar2 = uVar1;
 if (4 < uVar1) {
  do {
   uVar2 = uVar2 - 1 & 0xff;
   if (uVar2 == 0) {
    return 0;
   }
   pcVar6 = (char *)(param_1 + uVar2);
  } while (*pcVar6 != '.');
  if ((uVar1 - 1) - uVar2 == 3) {
   for (iVar5 = 3; pcVar6 = pcVar6 + 1, iVar5 != 0; iVar5 = iVar5 + -1) {
    *pbVar3 = *pcVar6;
    pbVar3 = pbVar3 + 1;
   }
   iVar5 = 3;
   pbVar3 = local_18;
   do {
    bVar4 = sub_FFF1AF4C(*pbVar3);
    *pbVar3 = bVar4;
    iVar5 = iVar5 + -1;
    pbVar3 = pbVar3 + 1;
   } while (iVar5 != 0);
   iVar5 = sub_FFF7B5FB((char *)local_18,param_2,3);
   if (iVar5 == 0) {
    uVar7 = uVar2;
   }
  }
 }
 return uVar7;
}

/* @@ 0xFFF5D1D9 sub_FFF5D1D9 | 11B | ghidra | callers(10): sub_FFF5D22B, sub_FFF5D853, sub_FFF5F3E3, sub_FFF600ED, sub_FFF601AA */
bool sub_FFF5D1D9(int param_1,char *param_2,uint param_3)
{
 uint uVar1;
 uVar1 = sub_FFF5D17C(param_1,param_2,param_3 & 0xff);
 return uVar1 != 0;
}

/* @@ 0xFFF5D1E4 sub_FFF5D1E4 | 71B | ghidra | callers(6): sub_FFF600ED, sub_FFF60206, sub_FFF60259, sub_FFF6032E, sub_FFF604CE */
int sub_FFF5D1E4(byte *param_1,byte param_2,int param_3)
{
 int iVar1;
 byte *pbVar2;
 byte bVar3;
 int iVar4;
 iVar4 = 0;
 if (param_1 != (byte *)0x0) {
  pbVar2 = param_1 + (param_2 - 1);
  bVar3 = *pbVar2;
  if (bVar3 != 0x7e) {
   iVar4 = 1;
  }
  while (bVar3 != 0x7e) {
   if (((param_1 == pbVar2) || (bVar3 < 0x30)) || (0x39 < bVar3)) goto LAB_fff5d221;
   pbVar2 = pbVar2 + -1;
   bVar3 = *pbVar2;
  }
  if (iVar4 == 0) {
LAB_fff5d221:
   iVar4 = 1;
  }
  else {
   iVar1 = sub_FFF7B5F3(pbVar2 + 1);
   iVar4 = iVar4 + iVar1;
  }
  iVar4 = (uint)(iVar4 < param_3) * param_3 + (uint)(iVar4 >= param_3) * iVar4;
 }
 return iVar4;
}

