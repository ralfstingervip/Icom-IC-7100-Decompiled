/* @@ 0xFFF59FB1 sub_FFF59FB1 | 28B | ghidra | callers(9): sub_FFF1FFB3, sub_FFF3006C, sub_FFF4B361, sub_FFF4B46E, sub_FFF4B548 */
char sub_FFF59FB1(void)
{
 char cVar1;
 int iVar2;
 char *pcVar3;
 cVar1 = '\0';
 iVar2 = 0x32;
 pcVar3 = &DAT_0000d00c;
 do {
  if (*pcVar3 != -1) {
   cVar1 = cVar1 + '\x01';
  }
  pcVar3 = pcVar3 + 1;
  iVar2 = iVar2 + -1;
 } while (iVar2 != 0);
 return cVar1;
}

/* @@ 0xFFF59FCD sub_FFF59FCD | 139B | ghidra | callers(2): sub_FFF4B46E, sub_FFF4B522 */
void sub_FFF59FCD(undefined1 *param_1,undefined1 *param_2,undefined1 *param_3,undefined1 *param_4,
        short *param_5,undefined4 param_6)
{
 char cVar1;
 byte bVar2;
 cVar1 = sub_FFF59FB1();
 if ((int)(uint)param_6._0_1_ < (int)cVar1) {
  bVar2 = sub_FFF59D8B(param_6._0_1_);
  cVar1 = bVar2 + 1;
  if ((param_1 != (undefined1 *)0x0) && (param_2 != (undefined1 *)0x0)) {
   sub_FFF5A179(param_1,param_2,cVar1,'\0');
  }
  if (param_3 != (undefined1 *)0x0) {
   sub_FFF5A0ED(param_3,cVar1,'\0');
  }
  if (param_4 != (undefined1 *)0x0) {
   sub_FFF5A11B(param_4,cVar1,'\0');
  }
  if (param_5 != (short *)0x0) {
   if ((&DAT_0000fb64)[bVar2] == '\x01') {
    *param_5 = DAT_00006930 - *(short *)(&DAT_000068cc + (uint)bVar2 * 2);
    return;
   }
   *param_5 = -1;
   return;
  }
 }
 else {
  sub_FFF59F3F(param_1,param_2,param_3,param_4);
 }
 return;
}

/* @@ 0xFFF5A058 sub_FFF5A058 | 45B | ghidra | callers(1): sub_FFF59AB8 */
void sub_FFF5A058(void)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = &DAT_0000fb64;
 for (iVar2 = 0x32; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_000068cc;
 for (iVar2 = 100; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 DAT_00006930 = 0;
 DAT_0000fb96 = 0;
 return;
}

/* @@ 0xFFF5A085 sub_FFF5A085 | 23B | ghidra | callers(1): sub_FFF59AB8 */
int sub_FFF5A085(undefined4 param_1,char param_2)
{
 char cVar1;
 char local_c [8];
 undefined4 local_4;
 local_c[1] = 0;
 local_c[2] = '\0';
 local_c[3] = '\b';
 local_c[4] = 0;
 local_c[0] = param_2;
 local_4 = param_1;
 cVar1 = sub_FFF4EEE5(local_c);
 return (int)cVar1;
}

/* @@ 0xFFF5A09C sub_FFF5A09C | 25B | ghidra | callers(4): sub_FFF59A76, sub_FFF59A9E, sub_FFF59EF6, sub_FFF5A21E */
int sub_FFF5A09C(undefined4 param_1,char param_2)
{
 char cVar1;
 char local_c [8];
 undefined4 local_4;
 local_c[1] = 0;
 local_c[2] = '\x01';
 local_c[3] = '\b';
 local_c[4] = 0;
 local_c[0] = param_2;
 local_4 = param_1;
 cVar1 = sub_FFF4EEE5(local_c);
 return (int)cVar1;
}

/* @@ 0xFFF5A0B5 sub_FFF5A0B5 | 26B | ghidra | callers(3): sub_FFF59AB8, sub_FFF5A179, sub_FFF5A21E */
undefined1 sub_FFF5A0B5(undefined1 param_1,char param_2)
{
 undefined1 local_10 [4];
 char local_c [8];
 undefined1 *local_4;
 local_4 = local_10;
 local_c[1] = 0;
 local_c[2] = '\0';
 local_c[3] = '\t';
 local_c[0] = param_2;
 local_c[4] = param_1;
 sub_FFF4EEE5(local_c);
 return local_10[0];
}

/* @@ 0xFFF5A0CF sub_FFF5A0CF | 30B | ghidra | callers(2): sub_FFF59EF6, sub_FFF5A21E */
int sub_FFF5A0CF(undefined3 param_1,undefined1 param_2,char param_3)
{
 char cVar1;
 undefined1 local_10;
 undefined3 uStack_f;
 char local_c [8];
 undefined1 *local_4;
 local_4 = &local_10;
 _local_10 = CONCAT13((char)param_1,param_1);
 local_c[1] = 0;
 local_c[2] = '\x01';
 local_c[3] = '\t';
 local_c[0] = param_3;
 local_c[4] = param_2;
 cVar1 = sub_FFF4EEE5(local_c);
 return (int)cVar1;
}

/* @@ 0xFFF5A0ED sub_FFF5A0ED | 22B | ghidra | callers(1): sub_FFF59FCD */
int sub_FFF5A0ED(undefined4 param_1,undefined1 param_2,char param_3)
{
 char cVar1;
 char local_c [8];
 undefined4 local_4;
 local_c[1] = 0;
 local_c[2] = '\0';
 local_c[3] = '\n';
 local_c[0] = param_3;
 local_c[4] = param_2;
 local_4 = param_1;
 cVar1 = sub_FFF4EEE5(local_c);
 return (int)cVar1;
}

/* @@ 0xFFF5A103 sub_FFF5A103 | 24B | ghidra | callers(3): sub_FFF5A21E, sub_FFF5A396, sub_FFF5A4AD */
int sub_FFF5A103(undefined4 param_1,undefined1 param_2,char param_3)
{
 char cVar1;
 char local_c [8];
 undefined4 local_4;
 local_c[1] = 0;
 local_c[2] = '\x01';
 local_c[3] = '\n';
 local_c[0] = param_3;
 local_c[4] = param_2;
 local_4 = param_1;
 cVar1 = sub_FFF4EEE5(local_c);
 return (int)cVar1;
}

/* @@ 0xFFF5A11B sub_FFF5A11B | 22B | ghidra | callers(1): sub_FFF59FCD */
int sub_FFF5A11B(undefined4 param_1,undefined1 param_2,char param_3)
{
 char cVar1;
 char local_c [8];
 undefined4 local_4;
 local_c[1] = 0;
 local_c[2] = '\0';
 local_c[3] = '\v';
 local_c[0] = param_3;
 local_c[4] = param_2;
 local_4 = param_1;
 cVar1 = sub_FFF4EEE5(local_c);
 return (int)cVar1;
}

/* @@ 0xFFF5A131 sub_FFF5A131 | 24B | ghidra | callers(3): sub_FFF5A21E, sub_FFF5A396, sub_FFF5A4AD */
int sub_FFF5A131(undefined4 param_1,undefined1 param_2,char param_3)
{
 char cVar1;
 char local_c [8];
 undefined4 local_4;
 local_c[1] = 0;
 local_c[2] = '\x01';
 local_c[3] = '\v';
 local_c[0] = param_3;
 local_c[4] = param_2;
 local_4 = param_1;
 cVar1 = sub_FFF4EEE5(local_c);
 return (int)cVar1;
}

/* @@ 0xFFF5A149 sub_FFF5A149 | 24B | ghidra | callers(7): sub_FFF59AB8, sub_FFF59B9F, sub_FFF59C15, sub_FFF5A179, sub_FFF5A21E */
int sub_FFF5A149(undefined4 param_1,undefined1 param_2,undefined1 param_3,char param_4)
{
 char cVar1;
 char local_c [4];
 undefined1 local_8;
 undefined4 local_4;
 local_c[1] = 0;
 local_c[2] = 0;
 local_c[0] = param_4;
 local_c[3] = param_3;
 local_8 = param_2;
 local_4 = param_1;
 cVar1 = sub_FFF4EEE5(local_c);
 return (int)cVar1;
}

/* @@ 0xFFF5A161 sub_FFF5A161 | 24B | ghidra | callers(2): sub_FFF59EF6, sub_FFF5A21E */
int sub_FFF5A161(undefined4 param_1,undefined1 param_2,undefined1 param_3,char param_4)
{
 char cVar1;
 char local_c [4];
 undefined1 local_8;
 undefined4 local_4;
 local_c[1] = 0;
 local_c[2] = 1;
 local_c[0] = param_4;
 local_c[3] = param_3;
 local_8 = param_2;
 local_4 = param_1;
 cVar1 = sub_FFF4EEE5(local_c);
 return (int)cVar1;
}

/* @@ 0xFFF5A179 sub_FFF5A179 | 32B | ghidra | callers(1): sub_FFF59FCD */
void sub_FFF5A179(undefined4 param_1,undefined1 *param_2,undefined1 param_3,char param_4)
{
 undefined1 uVar1;
 uVar1 = sub_FFF5A0B5(param_3,param_4);
 *param_2 = uVar1;
 sub_FFF5A149(param_1,param_3,0xff,param_4);
 return;
}

/* @@ 0xFFF5A199 sub_FFF5A199 | 9B | ghidra | callers(0):  */
void sub_FFF5A199(undefined1 param_1)
{
 DAT_0000fb96 = param_1;
 return;
}

/* @@ 0xFFF5A1A2 sub_FFF5A1A2 | 50B | ghidra | callers(3): sub_FFF5A21E, sub_FFF5A396, sub_FFF5A4AD */
void sub_FFF5A1A2(uint param_1)
{
 uint uVar1;
 uVar1 = param_1 & 0xff;
 if (DAT_0000fb96 == '\0') {
  (&DAT_0000fb63)[uVar1] = 0;
  return;
 }
 *(undefined2 *)(&DAT_000068ca + uVar1 * 2) = DAT_00006930;
 (&DAT_0000fb63)[uVar1] = 1;
 return;
}

/* @@ 0xFFF5A1D4 sub_FFF5A1D4 | 28B | ghidra | callers(0):  */
void sub_FFF5A1D4(short *param_1,byte param_2)
{
 char cVar1;
 cVar1 = sub_FFF59FB1();
 if ((int)(uint)param_2 < (int)cVar1) {
  cVar1 = sub_FFF59D8B(param_2);
  sub_FFF5A1F0(param_1,(int)cVar1);
 }
 return;
}

/* @@ 0xFFF5A1F0 sub_FFF5A1F0 | 46B | ghidra | callers(1): sub_FFF5A1D4 */
void sub_FFF5A1F0(short *param_1,uint param_2)
{
 if (param_1 != (short *)0x0) {
  if ((&DAT_0000fb64)[param_2 & 0xff] == '\x01') {
   *param_1 = DAT_00006930 - *(short *)(&DAT_000068cc + (param_2 & 0xff) * 2);
   return;
  }
  *param_1 = -1;
 }
 return;
}

/* @@ 0xFFF5A21E sub_FFF5A21E | 376B | ghidra | callers(1): sub_FFF57D52 | strings:                      */
void sub_FFF5A21E(char *param_1,uint3 param_2)
{
 bool bVar1;
 int iVar2;
 byte bVar4;
 char *pcVar3;
 bool bVar5;
 char cVar6;
 uint uVar7;
 char acStack_60 [20];
 char acStack_4c [36];
 int local_28;
 char acStack_24 [3];
 char acStack_21 [5];
 pcVar3 = acStack_60;
 while (iVar2 = sub_FFF5A5C4(), iVar2 != 0) {
  sub_FFF35CF3(iVar2);
 }
 bVar1 = false;
 DAT_0000f71b = 1;
 bVar4 = sub_FFF59D8B('\0');
 for (iVar2 = 0x14; iVar2 != 0; iVar2 = iVar2 + -1) {
  *pcVar3 = 0x20;
  pcVar3 = pcVar3 + 1;
 }
 if (((char)bVar4 != 0xff) &&
  (((sub_FFF5A149(acStack_4c,bVar4 + 1,0xff,'\a'), DAT_0000fb63 == '\x01' &&
   (bVar5 = sub_FFF59E12('\0'), bVar5)) ||
   (iVar2 = sub_FFF59E9F(acStack_4c,acStack_60,acStack_60,acStack_60,acStack_60), iVar2 != 0))))
 {
  bVar1 = true;
 }
 uVar7 = 0;
 do {
  if ((&DAT_0000d00c)[uVar7] != -1) {
   sub_FFF5A149(acStack_4c,(byte)uVar7 + 1,0xff,'\a');
   iVar2 = sub_FFF59EE6(acStack_4c,param_1);
   if (iVar2 != 0) {
    if ((&DAT_0000d00c)[uVar7] != '\0') {
     if (bVar1) {
      sub_FFF59DEB(bVar4);
     }
     sub_FFF59DEB((byte)uVar7);
     sub_FFF59DC8(uVar7);
     sub_FFF5A09C(&DAT_0000d00c,'\a');
    }
    cVar6 = sub_FFF59D8B('\0');
    bVar4 = cVar6 + 1;
    uVar7 = (uint)bVar4;
    cVar6 = sub_FFF5A0B5(bVar4,'\a');
    if (cVar6 != (char)param_2) {
     sub_FFF5A0CF(param_2 & 0xff,bVar4,'\a');
    }
    sub_FFF59B9F(uVar7 - 1 & 0xff,param_1);
    iVar2 = sub_FFF7B5FB(acStack_24,param_1 + 0x28,3);
    if (iVar2 != 0) {
     sub_FFF5A161(param_1 + 0x28,bVar4,5,'\a');
    }
    iVar2 = sub_FFF7B5FB(acStack_21,param_1 + 0x2b,3);
    if (iVar2 != 0) {
     sub_FFF5A161(param_1 + 0x2b,bVar4,7,'\a');
    }
    if (local_28 != *(int *)(param_1 + 0x24)) {
     sub_FFF5A161(param_1 + 0x24,bVar4,6,'\a');
    }
    goto LAB_fff5a374;
   }
  }
  uVar7 = uVar7 + 1 & 0xff;
 } while (uVar7 < 0x32);
 if (bVar1) {
  sub_FFF59DEB(bVar4);
 }
 uVar7 = sub_FFF59EF6(param_1,param_2 & 0xff);
LAB_fff5a374:
 sub_FFF5A103(&DAT_fff9cd7e,(char)uVar7,'\a');
 sub_FFF5A131(&DAT_fff9cd92,(char)uVar7,'\a');
 sub_FFF5A1A2(uVar7);
 return;
}

/* @@ 0xFFF5A396 sub_FFF5A396 | 279B | ghidra | callers(1): sub_FFF57D52 */
void sub_FFF5A396(char *param_1,undefined4 param_2)
{
 bool bVar1;
 int iVar2;
 char cVar4;
 char *pcVar3;
 uint uVar5;
 uint uVar6;
 uint uVar7;
 char acStack_54 [48];
 char acStack_24 [12];
 uVar7 = 0xff;
 bVar1 = false;
 while (iVar2 = sub_FFF5A5C4(), iVar2 != 0) {
  sub_FFF35CF3(iVar2);
 }
 cVar4 = sub_FFF59D8B('\0');
 uVar6 = (uint)cVar4;
 uVar5 = uVar6;
 if (uVar6 < 0x32) {
  sub_FFF5A149(acStack_54,cVar4 + '\x01',0xff,'\a');
  iVar2 = sub_FFF59EE6(param_1,acStack_54);
  uVar7 = uVar6;
  if (iVar2 != 0) goto LAB_fff5a406;
  pcVar3 = acStack_24;
  for (iVar2 = 0xc; iVar2 != 0; iVar2 = iVar2 + -1) {
   *pcVar3 = ' ';
   pcVar3 = pcVar3 + 1;
  }
  iVar2 = sub_FFF59E9F(acStack_54,acStack_24,acStack_24,acStack_24,acStack_24);
  if (iVar2 != 0) {
   bVar1 = true;
   uVar5 = 0xff;
   goto LAB_fff5a406;
  }
 }
 else {
LAB_fff5a406:
  uVar6 = uVar7;
  if (uVar5 < 0x32) goto LAB_fff5a448;
 }
 uVar5 = 0;
 uVar7 = uVar6 & 0xff;
 do {
  if ((uVar5 != uVar7) && ((&DAT_0000d00c)[uVar5] != -1)) {
   sub_FFF5A149(acStack_54,(char)uVar5 + '\x01',0xff,'\a');
   iVar2 = sub_FFF59EE6(param_1,acStack_54);
   if (iVar2 != 0) break;
  }
  uVar5 = uVar5 + 1 & 0xff;
 } while (uVar5 < 0x32);
LAB_fff5a448:
 uVar6 = uVar5 + 1;
 if ((0x31 < uVar5) && (uVar6 = uVar7 + 1, !bVar1)) {
  pcVar3 = param_1;
  for (iVar2 = 0xc; iVar2 != 0; iVar2 = iVar2 + -1) {
   *pcVar3 = ' ';
   pcVar3 = pcVar3 + 1;
  }
  pcVar3 = param_1 + 0x1c;
  for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
   *pcVar3 = ' ';
   pcVar3 = pcVar3 + 1;
  }
  pcVar3 = param_1 + 0xc;
  for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
   *pcVar3 = ' ';
   pcVar3 = pcVar3 + 1;
  }
  pcVar3 = param_1 + 0x14;
  for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
   *pcVar3 = ' ';
   pcVar3 = pcVar3 + 1;
  }
  uVar6 = sub_FFF59EF6(param_1,0);
  sub_FFF5A131(&DAT_fff9cd92,(char)uVar6,'\a');
  sub_FFF5A1A2(uVar6);
  DAT_0000f71b = 1;
 }
 sub_FFF5A103(param_2,(char)uVar6,'\a');
 return;
}

/* @@ 0xFFF5A4AD sub_FFF5A4AD | 279B | ghidra | callers(1): sub_FFF57D52 | strings:                      */
void sub_FFF5A4AD(char *param_1,undefined4 param_2)
{
 bool bVar1;
 int iVar2;
 char cVar4;
 char *pcVar3;
 uint uVar5;
 uint uVar6;
 uint uVar7;
 char acStack_54 [48];
 char acStack_24 [12];
 uVar7 = 0xff;
 bVar1 = false;
 while (iVar2 = sub_FFF5A5C4(), iVar2 != 0) {
  sub_FFF35CF3(iVar2);
 }
 cVar4 = sub_FFF59D8B('\0');
 uVar6 = (uint)cVar4;
 uVar5 = uVar6;
 if (uVar6 < 0x32) {
  sub_FFF5A149(acStack_54,cVar4 + '\x01',0xff,'\a');
  iVar2 = sub_FFF59EE6(param_1,acStack_54);
  uVar7 = uVar6;
  if (iVar2 != 0) goto LAB_fff5a51d;
  pcVar3 = acStack_24;
  for (iVar2 = 0xc; iVar2 != 0; iVar2 = iVar2 + -1) {
   *pcVar3 = ' ';
   pcVar3 = pcVar3 + 1;
  }
  iVar2 = sub_FFF59E9F(acStack_54,acStack_24,acStack_24,acStack_24,acStack_24);
  if (iVar2 != 0) {
   bVar1 = true;
   uVar5 = 0xff;
   goto LAB_fff5a51d;
  }
 }
 else {
LAB_fff5a51d:
  uVar6 = uVar7;
  if (uVar5 < 0x32) goto LAB_fff5a55f;
 }
 uVar5 = 0;
 uVar7 = uVar6 & 0xff;
 do {
  if ((uVar5 != uVar7) && ((&DAT_0000d00c)[uVar5] != -1)) {
   sub_FFF5A149(acStack_54,(char)uVar5 + '\x01',0xff,'\a');
   iVar2 = sub_FFF59EE6(param_1,acStack_54);
   if (iVar2 != 0) break;
  }
  uVar5 = uVar5 + 1 & 0xff;
 } while (uVar5 < 0x32);
LAB_fff5a55f:
 uVar6 = uVar5 + 1;
 if ((0x31 < uVar5) && (uVar6 = uVar7 + 1, !bVar1)) {
  pcVar3 = param_1;
  for (iVar2 = 0xc; iVar2 != 0; iVar2 = iVar2 + -1) {
   *pcVar3 = ' ';
   pcVar3 = pcVar3 + 1;
  }
  pcVar3 = param_1 + 0x1c;
  for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
   *pcVar3 = ' ';
   pcVar3 = pcVar3 + 1;
  }
  pcVar3 = param_1 + 0xc;
  for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
   *pcVar3 = ' ';
   pcVar3 = pcVar3 + 1;
  }
  pcVar3 = param_1 + 0x14;
  for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
   *pcVar3 = ' ';
   pcVar3 = pcVar3 + 1;
  }
  uVar6 = sub_FFF59EF6(param_1,0);
  sub_FFF5A103(&DAT_fff9cd7e,(char)uVar6,'\a');
  sub_FFF5A1A2(uVar6);
  DAT_0000f71b = 1;
 }
 sub_FFF5A131(param_2,(char)uVar6,'\a');
 return;
}

/* @@ 0xFFF5A5C4 sub_FFF5A5C4 | 42B | ghidra | callers(3): sub_FFF5A21E, sub_FFF5A396, sub_FFF5A4AD */
undefined4 sub_FFF5A5C4(void)
{
 undefined4 uVar1;
 sub_FFF35CF7();
 if ((DAT_0000f715 != '\0') || (uVar1 = 0, DAT_0000f716 != '\0')) {
  uVar1 = 1;
 }
 sub_FFF35D14();
 return uVar1;
}

/* @@ 0xFFF5A5EE sub_FFF5A5EE | 9B | ghidra | callers(1): sub_FFF1B771 */
void sub_FFF5A5EE(void)
{
 DAT_0000fb98 = DAT_0000fb98 & 0x7f;
 return;
}

/* @@ 0xFFF5A5F7 sub_FFF5A5F7 | 24B | ghidra | callers(1): sub_FFF56CAC */
void sub_FFF5A5F7(undefined1 *param_1)
{
 undefined1 *puVar1;
 int iVar2;
 sub_FFF5A839('\x01');
 puVar1 = &DAT_0000fb99;
 for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = *param_1;
  puVar1 = puVar1 + 1;
  param_1 = param_1 + 1;
 }
 return;
}

/* @@ 0xFFF5A60F sub_FFF5A60F | 55B | ghidra | callers(1): sub_FFF5A646 | strings:          */
void sub_FFF5A60F(char *param_1,char *param_2,uint param_3)
{
 char *pcVar1;
 int iVar2;
 if ((param_3 & 0xffff) == 0xffff) {
  pcVar1 = param_2;
  for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
   *pcVar1 = *param_1;
   pcVar1 = pcVar1 + 1;
   param_1 = param_1 + 1;
  }
  param_2[7] = 'G';
  return;
 }
 sub_FFF58EEF(param_2,param_3 & 0xffff);
 if (param_2[7] != 'G') {
  pcVar1 = "        ";
  for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
   *param_2 = *pcVar1;
   param_2 = param_2 + 1;
   pcVar1 = pcVar1 + 1;
  }
 }
 return;
}

/* @@ 0xFFF5A646 sub_FFF5A646 | 136B | ghidra | callers(1): sub_FFF5A6CE | strings:          */
void sub_FFF5A646(undefined1 *param_1,char *param_2,char *param_3,uint param_4,undefined1 *param_5,
        char *param_6,char *param_7,int param_8)
{
 char *pcVar1;
 int iVar2;
 for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
  *param_1 = *param_5;
  param_1 = param_1 + 1;
  param_5 = param_5 + 1;
 }
 if (param_8 == 1) {
  for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
   *param_2 = *param_6;
   param_2 = param_2 + 1;
   param_6 = param_6 + 1;
  }
  pcVar1 = "        ";
  for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
   *param_3 = *pcVar1;
   param_3 = param_3 + 1;
   pcVar1 = pcVar1 + 1;
  }
  return;
 }
 if (param_8 != 2) {
  if (param_8 == 3) {
   return;
  }
  if (param_8 == 4) {
   pcVar1 = "        ";
   for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
    *param_3 = *pcVar1;
    param_3 = param_3 + 1;
    pcVar1 = pcVar1 + 1;
   }
   return;
  }
  if (param_8 == 5) {
   for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
    *param_2 = *param_6;
    param_2 = param_2 + 1;
    param_6 = param_6 + 1;
   }
   for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
    *param_3 = *param_7;
    param_3 = param_3 + 1;
    param_7 = param_7 + 1;
   }
   return;
  }
  iVar2 = 8;
  if (param_8 != 6) {
   for (; iVar2 != 0; iVar2 = iVar2 + -1) {
    *param_2 = *param_7;
    param_2 = param_2 + 1;
    param_7 = param_7 + 1;
   }
   for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
    *param_3 = *param_6;
    param_3 = param_3 + 1;
    param_6 = param_6 + 1;
   }
   return;
  }
  pcVar1 = param_2;
  for (; iVar2 != 0; iVar2 = iVar2 + -1) {
   *pcVar1 = *param_7;
   pcVar1 = pcVar1 + 1;
   param_7 = param_7 + 1;
  }
 }
 sub_FFF5A60F(param_2,param_3,param_4 & 0xffff);
 return;
}

/* @@ 0xFFF5A6CE sub_FFF5A6CE | 338B | ghidra | callers(1): sub_FFF56CE8 | strings:          */
void sub_FFF5A6CE(undefined1 *param_1,char *param_2,char *param_3,ushort param_4,undefined4 param_5,
        undefined1 *param_6,char *param_7,char *param_8,undefined4 param_9,
        undefined4 param_10)
{
 char cVar1;
 char cVar2;
 bool bVar3;
 bool bVar4;
 bool bVar5;
 int iVar6;
 char *pcVar7;
 int iVar8;
 char *pcVar9;
 bVar5 = false;
 iVar6 = sub_FFF7B5FB(param_2,"        ",8);
 bVar3 = false;
 bVar4 = false;
 if (iVar6 == 0) {
  pcVar7 = param_2;
  pcVar9 = param_3;
  for (iVar6 = 8; iVar6 != 0; iVar6 = iVar6 + -1) {
   *pcVar7 = *pcVar9;
   pcVar7 = pcVar7 + 1;
   pcVar9 = pcVar9 + 1;
  }
  if (param_2[7] == 'G') {
   param_2[7] = ' ';
  }
  param_4 = param_5._0_2_;
 }
 if ((param_2[7] == 'G') || (param_3[7] == 'G')) {
  bVar5 = true;
 }
 if ((param_5._2_1_ == '\0') ||
  ((iVar6 = sub_FFF7B5FB(param_2,"        ",8), iVar6 == 0 &&
   (iVar6 = sub_FFF7B5FB(param_3,"        ",8), iVar6 == 0)))) {
  bVar3 = true;
 }
 iVar6 = sub_FFF7B5FB(param_2,param_8,7);
 if (iVar6 == 0) {
  cVar1 = param_2[7];
  cVar2 = param_8[7];
  if ((cVar2 == cVar1) ||
   (((cVar2 == ' ' || (cVar2 == 'A')) && ((cVar1 == ' ' || ((cVar1 == 'A' || (cVar1 == 'G'))))))
   )) {
   bVar4 = true;
  }
 }
 iVar6 = 0;
 if (param_9._2_1_ == '\0') {
  if (bVar3) {
   if ((char)param_9 != '\0') {
    iVar6 = 1;
   }
   goto LAB_fff5a806;
  }
  if ((((char)param_9 == '\0') &&
    ((iVar8 = sub_FFF7B5FB(param_7,"        ",8), iVar8 != 0 ||
    (iVar8 = sub_FFF7B5FB(param_8,"        ",8), iVar8 != 0)))) && (bVar4)) goto LAB_fff5a806;
 }
 else {
  if (bVar3) {
   if ((char)param_9 == '\0') {
    iVar8 = sub_FFF7B5FB(param_7,"        ",8);
    if ((((iVar8 != 0) || (iVar8 = sub_FFF7B5FB(param_8,"        ",8), iVar8 != 0)) && (!bVar4))
     && (param_7[7] != 'G')) {
     iVar6 = 6;
     param_4 = param_9._0_2_;
    }
   }
   else {
    iVar6 = 5;
   }
   goto LAB_fff5a806;
  }
  if (bVar4) {
   iVar6 = 4;
   if (param_10._0_1_ != '\0') goto LAB_fff5a806;
  }
 }
 iVar6 = 2;
 if (bVar5) {
  iVar6 = 3;
 }
LAB_fff5a806:
 sub_FFF5A646(param_1,param_2,param_3,(uint)param_4,param_6,param_7,param_8,iVar6);
 return;
}

/* @@ 0xFFF5A820 sub_FFF5A820 | 11B | ghidra | callers(2): sub_FFF4D72C, sub_FFF5785E */
void sub_FFF5A820(undefined1 *param_1)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = &DAT_0000fb99;
 for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
  *param_1 = *puVar1;
  param_1 = param_1 + 1;
  puVar1 = puVar1 + 1;
 }
 return;
}

/* @@ 0xFFF5A82B sub_FFF5A82B | 14B | ghidra | callers(25): sub_FFF103F4, sub_FFF1E125, sub_FFF20179, sub_FFF201D5, sub_FFF20231 */
bool sub_FFF5A82B(void)
{
 return (DAT_0000fb98 & 0x80) != 0;
}

/* @@ 0xFFF5A839 sub_FFF5A839 | 14B | ghidra | callers(5): sub_FFF3EFFB, sub_FFF4D28F, sub_FFF4D2B3, sub_FFF56CD2, sub_FFF5A5F7 */
uint sub_FFF5A839(char param_1)
{
 if ((byte)param_1 == 0) {
  DAT_0000fb98 = DAT_0000fb98 & 0x7f;
 }
 else {
  DAT_0000fb98 = DAT_0000fb98 | 0x80;
 }
 return (uint)(byte)param_1;
}

/* @@ 0xFFF5A847 sub_FFF5A847 | 122B | ghidra | callers(2): sub_FFF4D466, sub_FFF5A877 */
void sub_FFF5A847(uint param_1)
{
 sub_FFF5AA88(param_1 & 0xff,'\0');
 return;
}

/* @@ 0xFFF5A84E sub_FFF5A84E | 41B | ghidra | callers(2): sub_FFF4D470, sub_FFF5A8A8 */
void sub_FFF5A84E(void)
{
 undefined1 *puVar1;
 int iVar2;
 iVar2 = 10;
 puVar1 = &DAT_0000d03e;
 do {
  *puVar1 = 0xff;
  iVar2 = iVar2 + -1;
  puVar1 = puVar1 + 1;
 } while (iVar2 != 0);
 puVar1 = &DAT_0000fbf4;
 for (iVar2 = 2; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0xff;
  puVar1 = puVar1 + 1;
 }
 DAT_0000fba3 = 0;
 return;
}

/* @@ 0xFFF5A877 sub_FFF5A877 | 122B | ghidra | callers(1): sub_FFF4D5AA */
void sub_FFF5A877(uint param_1)
{
 sub_FFF5AA88(param_1 & 0xff,'\x01');
 return;
}

/* @@ 0xFFF5A87E sub_FFF5A87E | 42B | ghidra | callers(2): sub_FFF4D5B4, sub_FFF5A8A8 */
void sub_FFF5A87E(void)
{
 undefined1 *puVar1;
 int iVar2;
 iVar2 = 0x14;
 puVar1 = &DAT_0000d048;
 do {
  *puVar1 = 0xff;
  iVar2 = iVar2 + -1;
  puVar1 = puVar1 + 1;
 } while (iVar2 != 0);
 puVar1 = &DAT_0000fc97;
 for (iVar2 = 3; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0xff;
  puVar1 = puVar1 + 1;
 }
 DAT_0000fbf6 = 0;
 return;
}

/* @@ 0xFFF5A8A8 sub_FFF5A8A8 | 5B | ghidra | callers(1): sub_FFF4DBF6 */
void sub_FFF5A8A8(void)
{
 sub_FFF5A84E();
 sub_FFF5A87E();
 return;
}

/* @@ 0xFFF5A8AD sub_FFF5A8AD | 175B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF5A8AD(void)
{
 byte bVar1;
 undefined1 *puVar2;
 int iVar3;
 byte *pbVar4;
 DAT_0000fba1 = 0;
 DAT_0000fba3 = '\0';
 DAT_0000fbf6 = '\0';
 puVar2 = &DAT_0000fbf4;
 for (iVar3 = 2; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar2 = 0xff;
  puVar2 = puVar2 + 1;
 }
 puVar2 = &DAT_0000fc97;
 for (iVar3 = 3; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar2 = 0xff;
  puVar2 = puVar2 + 1;
 }
 iVar3 = 10;
 pbVar4 = &DAT_0000d03e;
 do {
  bVar1 = *pbVar4;
  if (9 < bVar1) break;
  sub_FFF5AB8E(&DAT_0000fba4 + (uint)bVar1 * 8,bVar1,'\0','\0');
  bVar1 = *pbVar4;
  pbVar4 = pbVar4 + 1;
  sub_FFF1AAA0(0xfbf4,(uint)bVar1,0);
  DAT_0000fba3 = DAT_0000fba3 + '\x01';
  iVar3 = iVar3 + -1;
 } while (iVar3 != 0);
 iVar3 = 0x14;
 pbVar4 = &DAT_0000d048;
 do {
  bVar1 = *pbVar4;
  if (0x13 < bVar1) {
   return;
  }
  sub_FFF5AB8E(&DAT_0000fbf7 + (uint)bVar1 * 8,bVar1,'\x01','\0');
  bVar1 = *pbVar4;
  pbVar4 = pbVar4 + 1;
  sub_FFF1AAA0(0xfc97,(uint)bVar1,0);
  DAT_0000fbf6 = DAT_0000fbf6 + '\x01';
  iVar3 = iVar3 + -1;
 } while (iVar3 != 0);
 return;
}

/* @@ 0xFFF5A95C sub_FFF5A95C | 9B | ghidra | callers(4): sub_FFF4D3BE, sub_FFF4FE07, sub_FFF583B3, sub_FFF5A96E */
undefined1 sub_FFF5A95C(void)
{
 return DAT_0000fba3;
}

/* @@ 0xFFF5A965 sub_FFF5A965 | 9B | ghidra | callers(3): sub_FFF4D4AC, sub_FFF4FE07, sub_FFF5A997 */
undefined1 sub_FFF5A965(void)
{
 return DAT_0000fbf6;
}

/* @@ 0xFFF5A96E sub_FFF5A96E | 41B | ghidra | callers(2): sub_FFF4D3DF, sub_FFF4FE07 */
void sub_FFF5A96E(undefined1 *param_1,uint param_2)
{
 byte bVar1;
 undefined *puVar2;
 int iVar3;
 bVar1 = sub_FFF5A95C();
 if ((param_2 & 0xff) < (uint)bVar1) {
  puVar2 = &DAT_0000fba4 + (uint)(byte)(&DAT_0000d03e)[param_2 & 0xff] * 8;
  for (iVar3 = 8; iVar3 != 0; iVar3 = iVar3 + -1) {
   *param_1 = *puVar2;
   param_1 = param_1 + 1;
   puVar2 = puVar2 + 1;
  }
 }
 return;
}

/* @@ 0xFFF5A997 sub_FFF5A997 | 41B | ghidra | callers(2): sub_FFF4D508, sub_FFF4FE07 */
void sub_FFF5A997(undefined1 *param_1,uint param_2)
{
 byte bVar1;
 undefined *puVar2;
 int iVar3;
 bVar1 = sub_FFF5A965();
 if ((param_2 & 0xff) < (uint)bVar1) {
  puVar2 = &DAT_0000fbf7 + (uint)(byte)(&DAT_0000d048)[param_2 & 0xff] * 8;
  for (iVar3 = 8; iVar3 != 0; iVar3 = iVar3 + -1) {
   *param_1 = *puVar2;
   param_1 = param_1 + 1;
   puVar2 = puVar2 + 1;
  }
 }
 return;
}

/* @@ 0xFFF5A9C0 sub_FFF5A9C0 | 99B | ghidra | callers(1): sub_FFF5ABCC */
void sub_FFF5A9C0(undefined1 param_1,byte param_2,char param_3)
{
 byte bVar1;
 byte bVar2;
 byte *pbVar3;
 undefined1 *puVar4;
 uint uVar5;
 undefined1 *puVar6;
 undefined1 *puVar7;
 bVar2 = 0x14;
 pbVar3 = &DAT_0000fbf6;
 puVar7 = &DAT_0000d048;
 if (param_3 == '\0') {
  bVar2 = 10;
  pbVar3 = &DAT_0000fba3;
  puVar7 = &DAT_0000d03e;
 }
 if (param_2 == 0xff) {
  bVar1 = *pbVar3;
  param_2 = bVar2 - 1;
  if (bVar1 < bVar2) {
   *pbVar3 = bVar1 + 1;
   param_2 = bVar1;
  }
 }
 puVar6 = puVar7 + 1;
 uVar5 = (uint)param_2;
 if (puVar7 < puVar6) {
  puVar6 = puVar6 + uVar5;
  puVar4 = puVar7 + uVar5;
  while( true ) {
   puVar4 = puVar4 + -1;
   puVar6 = puVar6 + -1;
   if (uVar5 == 0) break;
   *puVar6 = *puVar4;
   uVar5 = uVar5 - 1;
  }
 }
 else {
  puVar4 = puVar7;
  for (; uVar5 != 0; uVar5 = uVar5 - 1) {
   *puVar6 = *puVar4;
   puVar6 = puVar6 + 1;
   puVar4 = puVar4 + 1;
  }
 }
 *puVar7 = param_1;
 return;
}

/* @@ 0xFFF5AA23 sub_FFF5AA23 | 101B | ghidra | callers(1): sub_FFF5ABCC */
void sub_FFF5AA23(byte param_1,char *param_2,char param_3)
{
 uint uVar1;
 undefined *puVar2;
 bool bVar4;
 char *pcVar3;
 char *pcVar5;
 int iVar6;
 undefined1 *puVar7;
 uVar1 = (uint)param_1;
 puVar2 = &DAT_0000fbf7;
 puVar7 = &DAT_0000fc97;
 if (param_3 == '\0') {
  puVar2 = &DAT_0000fba4;
  puVar7 = &DAT_0000fbf4;
 }
 pcVar3 = puVar2 + uVar1 * 8;
 bVar4 = sub_FFF1AA89((int)puVar7,uVar1);
 if ((bVar4) || (iVar6 = sub_FFF7B5FB(param_2,pcVar3,8), iVar6 != 0)) {
  pcVar5 = param_2;
  for (iVar6 = 8; iVar6 != 0; iVar6 = iVar6 + -1) {
   *pcVar3 = *pcVar5;
   pcVar3 = pcVar3 + 1;
   pcVar5 = pcVar5 + 1;
  }
  sub_FFF5ABAC(param_2,param_1,param_3,'\a');
  sub_FFF1AAA0((int)puVar7,uVar1,0);
 }
 return;
}

/* @@ 0xFFF5AA88 sub_FFF5AA88 | 115B | ghidra | callers(0):  */
void sub_FFF5AA88(uint param_1,char param_2)
{
 uint uVar1;
 byte bVar2;
 undefined1 *puVar3;
 int iVar4;
 byte *pbVar5;
 byte *pbVar6;
 undefined1 *puVar7;
 byte *pbVar8;
 int iVar9;
 uVar1 = param_1 & 0xff;
 iVar9 = 0x14;
 pbVar8 = &DAT_0000fbf6;
 puVar7 = &DAT_0000d048;
 puVar3 = &DAT_0000fc97;
 if (param_2 == '\0') {
  iVar9 = 10;
  pbVar8 = &DAT_0000fba3;
  puVar7 = &DAT_0000d03e;
  puVar3 = &DAT_0000fbf4;
 }
 if (uVar1 < *pbVar8) {
  pbVar6 = puVar7 + uVar1;
  sub_FFF1AAA0((int)puVar3,(uint)*pbVar6,1);
  pbVar5 = pbVar6 + 1;
  iVar4 = iVar9 - (uVar1 + 1);
  if (pbVar5 < pbVar6) {
   pbVar6 = pbVar6 + iVar4;
   pbVar5 = pbVar5 + iVar4;
   while( true ) {
    pbVar5 = pbVar5 + -1;
    pbVar6 = pbVar6 + -1;
    if (iVar4 == 0) break;
    *pbVar6 = *pbVar5;
    iVar4 = iVar4 + -1;
   }
  }
  else {
   for (; iVar4 != 0; iVar4 = iVar4 + -1) {
    *pbVar6 = *pbVar5;
    pbVar6 = pbVar6 + 1;
    pbVar5 = pbVar5 + 1;
   }
  }
  bVar2 = *pbVar8;
  puVar7[iVar9 + -1] = 0xff;
  *pbVar8 = bVar2 - 1;
 }
 return;
}

/* @@ 0xFFF5AAFB sub_FFF5AAFB | 59B | ghidra | callers(1): sub_FFF5ABCC */
uint sub_FFF5AAFB(char param_1)
{
 bool bVar1;
 uint uVar2;
 uint uVar3;
 undefined1 *puVar4;
 uVar2 = 0x14;
 puVar4 = &DAT_0000fc97;
 if (param_1 == '\0') {
  uVar2 = 10;
  puVar4 = &DAT_0000fbf4;
 }
 uVar3 = 0;
 while( true ) {
  uVar3 = uVar3 & 0xff;
  if (uVar2 <= uVar3) {
   return 0xff;
  }
  bVar1 = sub_FFF1AA89((int)puVar4,uVar3);
  if (bVar1) break;
  uVar3 = uVar3 + 1;
 }
 return uVar3;
}

/* @@ 0xFFF5AB36 sub_FFF5AB36 | 88B | ghidra | callers(1): sub_FFF5ABCC */
uint sub_FFF5AB36(char *param_1,char param_2)
{
 int iVar1;
 uint uVar2;
 undefined *puVar3;
 undefined1 *puVar4;
 byte *pbVar5;
 pbVar5 = &DAT_0000fbf6;
 puVar4 = &DAT_0000d048;
 puVar3 = &DAT_0000fbf7;
 if (param_2 == '\0') {
  pbVar5 = &DAT_0000fba3;
  puVar4 = &DAT_0000d03e;
  puVar3 = &DAT_0000fba4;
 }
 uVar2 = 0;
 while( true ) {
  uVar2 = uVar2 & 0xff;
  if (*pbVar5 <= uVar2) {
   return 0xff;
  }
  iVar1 = sub_FFF7B5FB(puVar3 + (uint)(byte)puVar4[uVar2] * 8,param_1,8);
  if (iVar1 == 0) break;
  uVar2 = uVar2 + 1;
 }
 return uVar2;
}

/* @@ 0xFFF5AB8E sub_FFF5AB8E | 30B | ghidra | callers(1): sub_FFF5A8AD */
int sub_FFF5AB8E(undefined4 param_1,undefined1 param_2,char param_3,char param_4)
{
 char cVar1;
 char local_c [2];
 ushort local_a;
 undefined1 local_8;
 undefined4 local_4;
 local_c[1] = 0;
 local_a = (ushort)(param_3 != '\0');
 local_c[0] = param_4;
 local_8 = param_2;
 local_4 = param_1;
 cVar1 = sub_FFF4F197(local_c);
 return (int)cVar1;
}

/* @@ 0xFFF5ABAC sub_FFF5ABAC | 32B | ghidra | callers(1): sub_FFF5AA23 */
int sub_FFF5ABAC(undefined4 param_1,undefined1 param_2,char param_3,char param_4)
{
 char cVar1;
 char local_c [8];
 undefined4 local_4;
 local_c[1] = 0;
 local_c[2] = '\x01';
 local_c[3] = '\x01';
 if (param_3 == '\0') {
  local_c[2] = '\x01';
  local_c[3] = '\0';
 }
 local_c[0] = param_4;
 local_c[4] = param_2;
 local_4 = param_1;
 cVar1 = sub_FFF4F197(local_c);
 return (int)cVar1;
}

/* @@ 0xFFF5ABCC sub_FFF5ABCC | 132B | ghidra | callers(1): sub_FFF5AC75 */
void sub_FFF5ABCC(char *param_1,uint param_2,char param_3)
{
 uint uVar1;
 byte bVar2;
 uint uVar3;
 byte *pbVar4;
 undefined1 *puVar5;
 uint uVar6;
 uVar3 = param_2 & 0xff;
 uVar6 = 0x14;
 pbVar4 = &DAT_0000fbf6;
 puVar5 = &DAT_0000d048;
 if (param_3 == '\0') {
  param_1 = param_1 + 8;
  uVar6 = 10;
  pbVar4 = &DAT_0000fba3;
  puVar5 = &DAT_0000d03e;
 }
 uVar1 = sub_FFF5AB36(param_1,param_3);
 if (uVar1 == 0xff) {
  if (*pbVar4 < uVar6) {
   uVar3 = sub_FFF5AAFB(param_3);
   bVar2 = (byte)uVar3;
  }
  else {
   if ((param_3 != '\x01') && (uVar3 != 0xff)) {
    bVar2 = puVar5[uVar3];
    sub_FFF5AA23(bVar2,param_1,param_3);
    goto LAB_fff5ac4b;
   }
   bVar2 = puVar5[uVar6 - 1];
  }
  sub_FFF5AA23(bVar2,param_1,param_3);
  uVar3 = 0xff;
 }
 else {
  bVar2 = puVar5[uVar1];
  uVar3 = uVar1;
 }
LAB_fff5ac4b:
 sub_FFF5A9C0(bVar2,(byte)uVar3,param_3);
 return;
}

/* @@ 0xFFF5AC50 sub_FFF5AC50 | 37B | ghidra | callers(1): sub_FFF57EA9 */
void sub_FFF5AC50(void)
{
 if (DAT_0000fba1._0_1_ != '\0') {
  DAT_0000fba1._0_1_ = '\0';
  sub_FFF4F916();
 }
 if ((char)DAT_0000fba1 == '\0') {
  return;
 }
 DAT_0000fba1._1_1_ = 0;
 sub_FFF4F8EB();
 return;
}

/* @@ 0xFFF5AC75 sub_FFF5AC75 | 106B | ghidra | callers(1): sub_FFF57D52 | strings: CQCQCQ  ;          */
void sub_FFF5AC75(char *param_1,char param_2,uint param_3)
{
 int iVar1;
 iVar1 = sub_FFF7B5FB(param_1,"CQCQCQ  ",8);
 if ((iVar1 != 0) && (iVar1 = sub_FFF7B5FB(param_1,"        ",8), iVar1 != 0)) {
  sub_FFF5ABCC(param_1,param_3 & 0xff,'\x01');
  DAT_0000fba1._0_1_ = 1;
 }
 if ((param_2 != '\0') && (iVar1 = sub_FFF7B5FB(param_1 + 8,"        ",8), iVar1 != 0)) {
  sub_FFF5ABCC(param_1,param_3 & 0xff,'\0');
  DAT_0000fba1._1_1_ = 1;
 }
 return;
}

/* @@ 0xFFF5ACDF sub_FFF5ACDF | 15B | ghidra | callers(1): sub_FFF535BD */
void sub_FFF5ACDF(void)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = &DAT_0000cf44;
 for (iVar2 = 200; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0xff;
  puVar1 = puVar1 + 1;
 }
 return;
}

/* @@ 0xFFF5ACEE sub_FFF5ACEE | 327B | ghidra | callers(1): sub_FFF535C1 */
void sub_FFF5ACEE(void)
{
 undefined1 *puVar1;
 byte *pbVar2;
 bool bVar3;
 int iVar4;
 char cVar5;
 undefined1 *puVar6;
 uint uVar7;
 byte *pbVar8;
 byte *pbVar9;
 uint uVar10;
 char cVar11;
 uint uVar12;
 char acStack_2c [8];
 undefined1 *local_24;
 undefined *local_20;
 cVar11 = '\0';
 puVar1 = &DAT_0000f165;
 uVar12 = 0;
 for (iVar4 = 0x19; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = 0xff;
  puVar1 = puVar1 + 1;
 }
 local_24 = &DAT_0000cf45;
 local_20 = &DAT_0001880f;
 uVar10 = 0;
 do {
  uVar7 = (uint)(byte)(&DAT_0000cf44)[uVar10];
  if (uVar7 == 0xff) {
   if (cVar11 == '\0') {
    uVar12 = uVar10;
   }
   cVar11 = cVar11 + '\x01';
  }
  else {
   if (cVar11 != '\0') {
    pbVar9 = &DAT_0000cf44 + uVar12;
    if (uVar10 < 200) {
     pbVar8 = &DAT_0000cf44 + uVar10;
     iVar4 = 200 - uVar10;
     if (pbVar8 < pbVar9) {
      pbVar2 = pbVar9 + iVar4;
      pbVar8 = pbVar8 + iVar4;
      while( true ) {
       pbVar8 = pbVar8 + -1;
       pbVar2 = pbVar2 + -1;
       if (iVar4 == 0) break;
       *pbVar2 = *pbVar8;
       iVar4 = iVar4 + -1;
      }
     }
     else {
      pbVar2 = pbVar9;
      for (; iVar4 != 0; iVar4 = iVar4 + -1) {
       *pbVar2 = *pbVar8;
       pbVar2 = pbVar2 + 1;
       pbVar8 = pbVar8 + 1;
      }
     }
    }
    uVar7 = 199;
    for (uVar10 = uVar10 - uVar12; (uVar10 & 0xff) != 0; uVar10 = (uVar10 & 0xff) - 1) {
     (&DAT_0000cf44)[uVar7 & 0xff] = 0xff;
     uVar7 = (uVar7 & 0xff) - 1;
    }
    uVar7 = (uint)*pbVar9;
    uVar10 = uVar12;
   }
   cVar11 = '\0';
   bVar3 = sub_FFF1AA89(0xf165,uVar7);
   if ((!bVar3) || (199 < uVar7)) {
    if (uVar10 + 1 < 200) {
     puVar1 = &DAT_0000cf44 + uVar10;
     puVar6 = local_24 + uVar10;
     iVar4 = 200 - (uVar10 + 1);
     if ((int)puVar6 < (int)puVar1) {
      puVar1 = puVar1 + iVar4;
      puVar6 = puVar6 + iVar4;
      while( true ) {
       puVar6 = puVar6 + -1;
       puVar1 = puVar1 + -1;
       if (iVar4 == 0) break;
       *puVar1 = *puVar6;
       iVar4 = iVar4 + -1;
      }
     }
     else {
      for (; iVar4 != 0; iVar4 = iVar4 + -1) {
       *puVar1 = *puVar6;
       puVar1 = puVar1 + 1;
       puVar6 = puVar6 + 1;
      }
     }
    }
    cVar5 = '\x01';
    uVar7 = 199;
    do {
     cVar5 = cVar5 + -1;
     (&DAT_0000cf44)[uVar7 & 0xff] = 0xff;
     uVar7 = (uVar7 & 0xff) - 1;
    } while (cVar5 != '\0');
    uVar10 = uVar10 - 1;
   }
   else {
    sub_FFF1AAA0(0xf165,uVar7,0);
    sub_FFF175AE((uint)(local_20 + uVar7 * 8),acStack_2c,8);
    sub_FFF57B0A(&DAT_0000ebed + uVar7 * 7,acStack_2c);
   }
  }
  uVar10 = uVar10 + 1 & 0xff;
 } while (uVar10 < 200);
 sub_FFF5AF5B();
 DAT_0000f1e1 = 0;
 sub_FFF5AF1B();
 return;
}

/* @@ 0xFFF5AE35 sub_FFF5AE35 | 41B | ghidra | callers(10): sub_FFF342B3, sub_FFF4BB9C, sub_FFF4C53A, sub_FFF4CCC5, sub_FFF4CF29 */
undefined4 sub_FFF5AE35(undefined1 *param_1,uint param_2)
{
 if ((param_2 & 0xff) < (uint)DAT_0000ebec) {
  sub_FFF57B6D(param_1,&DAT_0000ebed + (uint)(byte)(&DAT_0000cf44)[param_2 & 0xff] * 7);
  return 0;
 }
 return 1;
}

/* @@ 0xFFF5AE5E sub_FFF5AE5E | 51B | ghidra | callers(6): sub_FFF1208F, sub_FFF121E0, sub_FFF4D50E, sub_FFF4FAB6, sub_FFF57469 */
bool sub_FFF5AE5E(undefined1 *param_1,uint param_2)
{
 uint uVar1;
 uint uVar2;
 uVar1 = param_2 & 0xff;
 uVar2 = (uint)DAT_0000ebec;
 if (uVar1 < uVar2) {
  sub_FFF175AE((uint)(&DAT_00018e4f + (uint)(byte)(&DAT_0000cf44)[uVar1] * 0x10),param_1,0x10);
 }
 return uVar1 >= uVar2;
}

/* @@ 0xFFF5AE91 sub_FFF5AE91 | 32B | ghidra | callers(11): sub_FFF3C790, sub_FFF3C890, sub_FFF4D23C, sub_FFF4D2AB, sub_FFF4D69D */
undefined1 sub_FFF5AE91(char param_1)
{
 undefined1 uVar1;
 uVar1 = DAT_0000ebec;
 if ((param_1 != '\0') && (DAT_0000f1e2 == '\0')) {
  uVar1 = 0;
 }
 return uVar1;
}

/* @@ 0xFFF5AEB1 sub_FFF5AEB1 | 50B | ghidra | callers(6): sub_FFF53710, sub_FFF537EE, sub_FFF54024, sub_FFF5406F, sub_FFF5409D */
undefined4 sub_FFF5AEB1(uint param_1)
{
 undefined4 uVar1;
 char local_c [8];
 sub_FFF57B6D(local_c,&DAT_0000ebed + (param_1 & 0xff) * 7);
 uVar1 = 1;
 if ((DAT_0000f1e1 != '\0') && (local_c[0] == '/')) {
  uVar1 = 0;
 }
 return uVar1;
}

/* @@ 0xFFF5AEE3 sub_FFF5AEE3 | 56B | ghidra | callers(2): sub_FFF535CF, sub_FFF570FC */
undefined4 sub_FFF5AEE3(uint param_1)
{
 undefined4 uVar1;
 char local_c [8];
 uVar1 = 0;
 if (((param_1 & 0xff) < (uint)DAT_0000ebec) &&
  (sub_FFF57B6D(local_c,&DAT_0000ebed + (uint)(byte)(&DAT_0000cf44)[param_1 & 0xff] * 7),
  local_c[0] == '/')) {
  uVar1 = 1;
 }
 return uVar1;
}

/* @@ 0xFFF5AF1B sub_FFF5AF1B | 64B | ghidra | callers(6): sub_FFF535CF, sub_FFF53710, sub_FFF537EE, sub_FFF53958, sub_FFF53AA8 */
void sub_FFF5AF1B(void)
{
 int iVar1;
 byte *pbVar2;
 int iVar3;
 DAT_0000ebec = '\0';
 DAT_0000f1c5 = '\0';
 iVar3 = 200;
 pbVar2 = &DAT_0000cf44;
 do {
  if (*pbVar2 != 0xff) {
   DAT_0000ebec = DAT_0000ebec + '\x01';
   iVar1 = sub_FFF5AEB1((uint)*pbVar2);
   if (iVar1 != 0) {
    DAT_0000f1c5 = DAT_0000f1c5 + '\x01';
   }
  }
  pbVar2 = pbVar2 + 1;
  iVar3 = iVar3 + -1;
 } while (iVar3 != 0);
 return;
}

/* @@ 0xFFF5AF5B sub_FFF5AF5B | 67B | ghidra | callers(4): sub_FFF53710, sub_FFF537EE, sub_FFF53958, sub_FFF5ACEE */
void sub_FFF5AF5B(void)
{
 byte *pbVar1;
 undefined1 uVar2;
 int iVar3;
 char local_14 [8];
 uVar2 = 0;
 iVar3 = 200;
 pbVar1 = &DAT_0000cf44;
 do {
  if ((*pbVar1 != 0xff) &&
   (sub_FFF57B6D(local_14,&DAT_0000ebed + (uint)*pbVar1 * 7), local_14[0] != '/')) {
   uVar2 = 1;
  }
  pbVar1 = pbVar1 + 1;
  iVar3 = iVar3 + -1;
 } while (iVar3 != 0);
 DAT_0000f1e2 = uVar2;
 return;
}

/* @@ 0xFFF5AF9E sub_FFF5AF9E | 20B | ghidra | callers(0):  */
undefined1 sub_FFF5AF9E(uint param_1)
{
 undefined1 uVar1;
 uVar1 = 0xff;
 if ((param_1 & 0xff) < 0x19) {
  uVar1 = (&DAT_0000f165)[param_1 & 0xff];
 }
 return uVar1;
}

/* @@ 0xFFF5AFB2 sub_FFF5AFB2 | 46B | ghidra | callers(1): sub_FFF54641 */
void sub_FFF5AFB2(byte *param_1,byte *param_2,byte *param_3,byte *param_4,undefined4 *param_5,
        undefined1 *param_6,undefined2 *param_7,undefined4 param_8)
{
 undefined3 in_stack_fffffff9;
 sub_FFF5B1A0(param_1,param_2,param_3,param_4,CONCAT13(param_8._0_1_,in_stack_fffffff9));
 if (param_8._0_1_ == '\0') {
  *param_5 = DAT_00001288;
  *param_6 = DAT_0000128e;
  return;
 }
 *param_7 = DAT_0000128c;
 return;
}

/* @@ 0xFFF5AFE0 sub_FFF5AFE0 | 46B | ghidra | callers(2): sub_FFF54755, sub_FFF5484A */
void sub_FFF5AFE0(byte *param_1,byte *param_2,byte *param_3,byte *param_4,undefined4 *param_5,
        undefined1 *param_6,undefined2 *param_7,undefined4 param_8)
{
 undefined3 in_stack_fffffff9;
 sub_FFF5B1A0(param_1,param_2,param_3,param_4,CONCAT13(param_8._0_1_,in_stack_fffffff9));
 if (param_8._0_1_ == '\0') {
  *param_5 = DAT_00001288;
  *param_6 = DAT_0000128e;
  return;
 }
 *param_7 = DAT_0000128c;
 return;
}

/* @@ 0xFFF5B00E sub_FFF5B00E | 375B | ghidra | callers(1): sub_FFF54998 */
undefined1 sub_FFF5B00E(char param_1,char param_2,byte *param_3,byte *param_4)
{
 int iVar1;
 char cVar2;
 bool bVar3;
 byte bVar4;
 uint uVar5;
 uint uVar6;
 int iVar7;
 int iVar8;
 int iVar9;
 int local_40;
 int local_3c;
 int local_38;
 int local_34;
 uint local_30;
 int local_2c;
 undefined1 local_28;
 int local_24;
 local_28 = 0;
 if (param_1 == '\x02') {
  uVar5 = (uint)DAT_00006932;
  iVar9 = 0;
  local_40 = (uint)*param_3 * 1000000 + (uint)param_3[1] * 100000 +
       (uint)param_3[2] * 10000 + (uint)param_3[3] * 1000 + (uint)param_3[4] * 100 +
       (uint)param_3[5] * 10 + (uint)param_3[6] + -0x32dcd50;
  if (param_3[8] != 0x4e) {
   local_40 = -local_40;
  }
  local_3c = (uint)*param_4 * 10000000 + (uint)param_4[1] * 1000000 + (uint)param_4[2] * 100000 +
       (uint)param_4[3] * 10000 + (uint)param_4[4] * 1000 + (uint)param_4[5] * 100 +
       (uint)param_4[6] * 10 + (uint)param_4[7] + -0x1fca0550;
  if (param_4[9] != 0x45) {
   local_3c = -local_3c;
  }
  if ((local_3c < -9000000) || (9000000 < local_3c)) {
   iVar9 = 21600000;
  }
  sub_FFF5B47E(&local_40);
  sub_FFF5B47E(&local_3c);
  local_24 = local_40 - uVar5;
  local_2c = local_40 + uVar5;
  iVar8 = local_3c - uVar5;
  if (iVar8 < 0) {
   iVar8 = iVar8 + iVar9;
  }
  iVar7 = local_3c + uVar5;
  if (iVar7 < 0) {
   iVar7 = iVar7 + iVar9;
  }
  if (param_2 == '\0') {
   bVar4 = 0x1a;
   uVar5 = 0x1a;
  }
  else {
   uVar5 = 0;
   bVar4 = param_2 - 1;
  }
  do {
   cVar2 = sub_FFF5BB70((uint)bVar4);
   iVar1 = local_2c;
   if (cVar2 != 0) {
    local_30 = uVar5;
    for (uVar6 = 0; (int)uVar6 < (int)cVar2; uVar6 = uVar6 + 1) {
     sub_FFF35CF7();
     bVar3 = sub_FFF5BC09(&local_38,&local_34,(uint)bVar4,uVar6);
     sub_FFF35D14();
     if (!bVar3) break;
     if (local_34 < 0) {
      local_34 = local_34 + iVar9;
     }
     if ((((local_24 <= local_38) && (local_38 <= iVar1)) && (iVar8 <= local_34)) &&
      (local_34 <= iVar7)) {
      return 1;
     }
    }
    uVar5 = local_30;
   }
   uVar6 = uVar5 & 0xff;
   bVar4 = bVar4 - 1;
   uVar5 = uVar5 - 1;
  } while (uVar6 != 0);
 }
 return local_28;
}

/* @@ 0xFFF5B185 sub_FFF5B185 | 18B | ghidra | callers(1): sub_FFF54541 */
void sub_FFF5B185(void)
{
 DAT_00001288 = 0xffffffff;
 DAT_0000128e = 0xff;
 DAT_0000128c = 0xffff;
 return;
}

/* @@ 0xFFF5B197 sub_FFF5B197 | 9B | ghidra | callers(2): sub_FFF3CD22, sub_FFF54541 */
void sub_FFF5B197(undefined2 param_1)
{
 DAT_00006932 = param_1;
 return;
}

/* @@ 0xFFF5B1A0 sub_FFF5B1A0 | 600B | ghidra | callers(2): sub_FFF5AFB2, sub_FFF5AFE0 */
void sub_FFF5B1A0(byte *param_1,byte *param_2,byte *param_3,byte *param_4,undefined4 param_5)
{
 short sVar3;
 int iVar1;
 uint uVar2;
 byte bVar4;
 double dVar5;
 double dVar6;
 double local_3c;
 double local_34;
 double local_2c;
 double local_24;
 sVar3 = sub_FFF5B3F8(param_1);
 dVar5 = sub_FFF7BCA1((int)sVar3);
 sVar3 = sub_FFF5B448(param_1 + 4);
 dVar6 = sub_FFF7BCA1((int)sVar3);
 dVar6 = sub_FFF7B729(dVar6,10000.0);
 dVar5 = sub_FFF7B83B(dVar5,dVar6);
 iVar1 = sub_FFF5B46D(param_1[8]);
 dVar6 = sub_FFF7BC64(iVar1);
 local_3c = sub_FFF7BD59(dVar5,dVar6);
 sVar3 = sub_FFF5B41C(param_2);
 dVar5 = sub_FFF7BCA1((int)sVar3);
 sVar3 = sub_FFF5B448(param_2 + 5);
 dVar6 = sub_FFF7BCA1((int)sVar3);
 dVar6 = sub_FFF7B729(dVar6,10000.0);
 dVar5 = sub_FFF7B83B(dVar5,dVar6);
 iVar1 = sub_FFF5B46D(param_2[9]);
 dVar6 = sub_FFF7BC64(iVar1);
 local_34 = sub_FFF7BD59(dVar5,dVar6);
 sVar3 = sub_FFF5B3F8(param_3);
 dVar5 = sub_FFF7BCA1((int)sVar3);
 sVar3 = sub_FFF5B448(param_3 + 4);
 dVar6 = sub_FFF7BCA1((int)sVar3);
 dVar6 = sub_FFF7B729(dVar6,10000.0);
 dVar5 = sub_FFF7B83B(dVar5,dVar6);
 iVar1 = sub_FFF5B46D(param_3[8]);
 dVar6 = sub_FFF7BC64(iVar1);
 local_2c = sub_FFF7BD59(dVar5,dVar6);
 sVar3 = sub_FFF5B41C(param_4);
 dVar5 = sub_FFF7BCA1((int)sVar3);
 sVar3 = sub_FFF5B448(param_4 + 5);
 dVar6 = sub_FFF7BCA1((int)sVar3);
 dVar6 = sub_FFF7B729(dVar6,10000.0);
 dVar5 = sub_FFF7B83B(dVar5,dVar6);
 iVar1 = sub_FFF5B46D(param_4[9]);
 dVar6 = sub_FFF7BC64(iVar1);
 local_24 = sub_FFF7BD59(dVar5,dVar6);
 iVar1 = sub_FFF7BB78(local_34,-10800.0);
 if (iVar1 != 0) {
  local_34 = sub_FFF7B83B(local_34,21600.0);
 }
 iVar1 = sub_FFF7BB78(local_24,-10800.0);
 if (iVar1 != 0) {
  local_24 = sub_FFF7B83B(local_24,21600.0);
 }
 sub_FFF54111((double *)&DAT_00001290,&local_3c,&local_2c,0);
 if (param_5._0_1_ == '\0') {
  dVar5 = sub_FFF7BD59((double)CONCAT44(DAT_00001290,DAT_00001294),10000.0);
  DAT_00001288 = sub_FFF7BCD1(dVar5);
  iVar1 = sub_FFF7BBF0((double)CONCAT44(DAT_00001298,DAT_0000129c),0.0);
  if (iVar1 != 0) {
   DAT_0000128e = 0xff;
   return;
  }
  uVar2 = sub_FFF7BCD1((double)CONCAT44(DAT_00001298,DAT_0000129c));
  bVar4 = (byte)(((uVar2 & 0xffff) << 2) / 0x2d);
  DAT_0000128e = (bVar4 >> 1) + (bVar4 & 1);
  if (0xf < DAT_0000128e) {
   DAT_0000128e = 0;
   return;
  }
 }
 else {
  iVar1 = sub_FFF7BB04((double)CONCAT44(DAT_00001290,DAT_00001294),10.0);
  if (iVar1 != 0) {
   DAT_00001290 = 0x40240000;
   DAT_00001294 = 0;
  }
  dVar5 = sub_FFF7BD59((double)CONCAT44(DAT_00001290,DAT_00001294),1000.0);
  uVar2 = sub_FFF7BCD1(dVar5);
  DAT_0000128c = (undefined2)uVar2;
 }
 return;
}

/* @@ 0xFFF5B3F8 sub_FFF5B3F8 | 36B | ghidra | callers(2): sub_FFF5B1A0, sub_FFF5C7D2 */
short sub_FFF5B3F8(byte *param_1)
{
 return (param_1[3] - 0x30) +
    ((param_1[1] - 0x30) + (*param_1 - 0x30) * 10) * 0x3c + (param_1[2] - 0x30) * 10;
}

/* @@ 0xFFF5B41C sub_FFF5B41C | 44B | ghidra | callers(2): sub_FFF5B1A0, sub_FFF5C7D2 */
short sub_FFF5B41C(byte *param_1)
{
 return (param_1[4] - 0x30) +
    ((*param_1 - 0x30) * 100 + (param_1[1] - 0x30) * 10 + (param_1[2] - 0x30)) * 0x3c +
    (param_1[3] - 0x30) * 10;
}

/* @@ 0xFFF5B448 sub_FFF5B448 | 37B | ghidra | callers(2): sub_FFF5B1A0, sub_FFF5C7D2 */
short sub_FFF5B448(byte *param_1)
{
 return (param_1[3] - 0x30) +
    (*param_1 - 0x30) * 1000 + (param_1[1] - 0x30) * 100 + (param_1[2] - 0x30) * 10;
}

/* @@ 0xFFF5B46D sub_FFF5B46D | 17B | ghidra | callers(2): sub_FFF5B1A0, sub_FFF5C7D2 */
undefined4 sub_FFF5B46D(char param_1)
{
 if ((param_1 == 'N') || (param_1 == 'E')) {
  return 1;
 }
 return 0xffffffff;
}

/* @@ 0xFFF5B47E sub_FFF5B47E | 31B | ghidra | callers(1): sub_FFF5B00E */
void sub_FFF5B47E(int *param_1)
{
 *param_1 = (*param_1 / 100000) * 60000 + *param_1 % 100000;
 return;
}

/* @@ 0xFFF5B49D sub_FFF5B49D | 40B | ghidra | callers(2): sub_FFF54F6F, sub_FFF5534F */
void sub_FFF5B49D(char param_1,undefined4 param_2)
{
 sub_FFF5C0AC(param_2,param_1 + -1,'\0');
 return;
}

/* @@ 0xFFF5B4AB sub_FFF5B4AB | 193B | ghidra | callers(1): sub_FFF5C4C1 */
void sub_FFF5B4AB(int param_1,byte param_2,uint param_3)
{
 byte bVar1;
 uint uVar2;
 byte *pbVar3;
 uint uVar4;
 byte *pbVar5;
 byte *pbVar6;
 uint uVar7;
 byte *pbVar8;
 pbVar8 = &DAT_0000d160 + (param_3 & 0xff);
 uVar7 = param_1 + (uint)*pbVar8 & 0xff;
 if (uVar7 < *pbVar8) {
  uVar7 = 0xff;
 }
 uVar4 = (uint)DAT_0000ff2b;
 do {
  param_3 = param_3 + 1 & 0xff;
  if (0x1a < param_3) goto LAB_fff5b4e8;
  uVar2 = (uint)(byte)(&DAT_0000d160)[param_3];
 } while (uVar4 <= uVar2);
 uVar7 = (uVar2 < uVar7) * uVar2 + (uVar2 >= uVar7) * uVar7;
LAB_fff5b4e8:
 uVar7 = uVar7 & 0xff;
 if (uVar7 < uVar4) {
  uVar4 = uVar4 - uVar7 & 0xff;
  pbVar6 = &DAT_0000d0fc + uVar7;
  if (uVar4 != 0) {
   pbVar5 = &DAT_0000d0fd + uVar7;
   if (pbVar6 < pbVar5) {
    pbVar5 = pbVar5 + uVar4;
    pbVar3 = pbVar6 + uVar4;
    while( true ) {
     pbVar3 = pbVar3 + -1;
     pbVar5 = pbVar5 + -1;
     if (uVar4 == 0) break;
     *pbVar5 = *pbVar3;
     uVar4 = uVar4 - 1;
    }
   }
   else {
    pbVar3 = pbVar6;
    for (; uVar4 != 0; uVar4 = uVar4 - 1) {
     *pbVar5 = *pbVar3;
     pbVar5 = pbVar5 + 1;
     pbVar3 = pbVar3 + 1;
    }
   }
  }
 }
 else {
  pbVar6 = &DAT_0000d0fc + uVar4;
  uVar7 = uVar4;
 }
 *pbVar6 = param_2;
 sub_FFF1AAA0(0xff1e,(uint)param_2,0);
 for (; param_3 < 0x1b; param_3 = param_3 + 1 & 0xff) {
  bVar1 = (&DAT_0000d160)[param_3];
  if (bVar1 < DAT_0000ff2b) {
   (&DAT_0000d160)[param_3] = bVar1 + 1;
  }
 }
 if (DAT_0000ff2b <= *pbVar8) {
  *pbVar8 = (byte)uVar7;
 }
 DAT_0000ff2b = DAT_0000ff2b + 1;
 sub_FFF5C07A(&DAT_0000d0fc,'\0');
 return;
}

/* @@ 0xFFF5B56C sub_FFF5B56C | 184B | ghidra | callers(2): sub_FFF5B624, sub_FFF5C4C1 */
void sub_FFF5B56C(uint param_1,int param_2)
{
 uint uVar1;
 uint uVar2;
 char cVar3;
 uint uVar4;
 byte *pbVar5;
 uint uVar6;
 byte *pbVar7;
 uVar6 = param_1 & 0xff;
 uVar2 = (uint)(byte)(&DAT_0000d160)[uVar6];
 uVar1 = param_2 + uVar2 & 0xff;
 uVar4 = (DAT_0000ff2b - uVar1) - 1 & 0xff;
 if (uVar1 == uVar2) {
  if (uVar6 == 0x1a) {
   if ((uVar1 + 1 & 0xff) != (uint)DAT_0000ff2b) goto LAB_fff5b5b4;
  }
  else {
   cVar3 = sub_FFF5BB70(uVar6);
   if ((int)((uVar1 - uVar2) + 1) < (int)cVar3) goto LAB_fff5b5b4;
  }
  (&DAT_0000d160)[uVar6] = 0xff;
 }
LAB_fff5b5b4:
 while (uVar6 = uVar6 + 1 & 0xff, uVar6 < 0x1b) {
  cVar3 = (&DAT_0000d160)[uVar6];
  if (cVar3 != -1) {
   (&DAT_0000d160)[uVar6] = cVar3 + -1;
  }
 }
 pbVar7 = &DAT_0000d0fc + uVar1;
 sub_FFF1AAA0(0xff1e,(uint)*pbVar7,1);
 if (uVar4 != 0) {
  pbVar5 = &DAT_0000d0fd + uVar1;
  if (pbVar5 < pbVar7) {
   pbVar7 = pbVar7 + uVar4;
   pbVar5 = pbVar5 + uVar4;
   while( true ) {
    pbVar5 = pbVar5 + -1;
    pbVar7 = pbVar7 + -1;
    if (uVar4 == 0) break;
    *pbVar7 = *pbVar5;
    uVar4 = uVar4 - 1;
   }
  }
  else {
   for (; uVar4 != 0; uVar4 = uVar4 - 1) {
    *pbVar7 = *pbVar5;
    pbVar7 = pbVar7 + 1;
    pbVar5 = pbVar5 + 1;
   }
  }
 }
 DAT_0000ff2b = DAT_0000ff2b - 1;
 (&DAT_0000d0fc)[DAT_0000ff2b] = 0xff;
 sub_FFF5C07A(&DAT_0000d0fc,'\0');
 return;
}

/* @@ 0xFFF5B624 sub_FFF5B624 | 45B | ghidra | callers(1): sub_FFF5566A */
void sub_FFF5B624(byte param_1,byte param_2)
{
 char cVar1;
 cVar1 = sub_FFF5BB70((uint)param_1);
 if ((int)(uint)param_2 < (int)cVar1) {
  sub_FFF54D2B(param_1);
  sub_FFF5B56C((uint)param_1,(uint)param_2);
  sub_FFF5C180(param_1,param_2);
  sub_FFF5C212(param_1,param_2);
 }
 return;
}

/* @@ 0xFFF5B651 sub_FFF5B651 | 193B | ghidra | callers(1): sub_FFF556B8 */
void sub_FFF5B651(byte param_1)
{
 uint uVar1;
 byte bVar2;
 uint uVar3;
 char cVar4;
 int iVar5;
 int iVar6;
 uint uVar7;
 undefined1 *puVar8;
 uint uVar9;
 undefined1 *puVar10;
 uVar7 = (uint)param_1;
 cVar4 = sub_FFF5BB70(uVar7);
 iVar6 = (int)cVar4;
 if (0 < iVar6) {
  uVar3 = (uint)(byte)(&DAT_0000d160)[uVar7];
  sub_FFF5C1D3(param_1);
  sub_FFF5C24B(param_1);
  uVar1 = (uVar3 + iVar6) - 1 & 0xff;
  for (uVar9 = uVar3; uVar9 = uVar9 & 0xff, uVar9 <= uVar1; uVar9 = uVar9 + 1) {
   sub_FFF1AAA0(0xff1e,(uint)(byte)(&DAT_0000d0fc)[uVar9],1);
  }
  puVar10 = &DAT_0000d0fc + uVar3;
  puVar8 = &DAT_0000d0fd + uVar1;
  iVar5 = 100 - (uVar1 + 1);
  if (puVar8 < puVar10) {
   puVar10 = puVar10 + iVar5;
   puVar8 = puVar8 + iVar5;
   while( true ) {
    puVar8 = puVar8 + -1;
    puVar10 = puVar10 + -1;
    if (iVar5 == 0) break;
    *puVar10 = *puVar8;
    iVar5 = iVar5 + -1;
   }
  }
  else {
   for (; iVar5 != 0; iVar5 = iVar5 + -1) {
    *puVar10 = *puVar8;
    puVar10 = puVar10 + 1;
    puVar8 = puVar8 + 1;
   }
  }
  uVar1 = (uint)DAT_0000ff2b;
  DAT_0000ff2b = (byte)(uVar1 - iVar6);
  puVar10 = &DAT_0000d0fc + (uVar1 - iVar6 & 0xff);
  for (; iVar6 != 0; iVar6 = iVar6 + -1) {
   *puVar10 = 0xff;
   puVar10 = puVar10 + 1;
  }
  (&DAT_0000d160)[uVar7] = 0xff;
  for (; uVar7 = uVar7 & 0xff, uVar7 < 0x1b; uVar7 = uVar7 + 1) {
   bVar2 = (&DAT_0000d160)[uVar7];
   if (bVar2 < 100) {
    (&DAT_0000d160)[uVar7] = bVar2 - cVar4;
   }
  }
  sub_FFF5C07A(&DAT_0000d0fc,'\0');
 }
 return;
}

/* @@ 0xFFF5B712 sub_FFF5B712 | 61B | ghidra | callers(1): sub_FFF54F6F */
void sub_FFF5B712(void)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = &DAT_0000ff1e;
 for (iVar2 = 0xd; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0xff;
  puVar1 = puVar1 + 1;
 }
 DAT_0000ff2b = 0;
 puVar1 = &DAT_0000d0fc;
 for (iVar2 = 100; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0xff;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_0000d160;
 for (iVar2 = 0x1b; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0xff;
  puVar1 = puVar1 + 1;
 }
 sub_FFF5C07A(&DAT_0000d0fc,'\0');
 return;
}

/* @@ 0xFFF5B74F sub_FFF5B74F | 247B | ghidra | callers(1): sub_FFF55E6A */
uint sub_FFF5B74F(byte param_1,int param_2,int param_3)
{
 uint uVar1;
 undefined1 *puVar2;
 int iVar3;
 undefined1 *puVar4;
 byte bVar5;
 undefined1 *puVar6;
 uint uVar7;
 uint uVar8;
 uint uVar9;
 undefined1 uVar10;
 uint uVar11;
 undefined4 uVar12;
 byte local_30 [4];
 byte local_2c [4];
 char local_28 [4];
 byte local_24 [4];
 char local_20 [4];
 sub_FFF56523(local_28,local_2c,local_30);
 uVar12 = 0xfff5b776;
 sub_FFF56576(local_20,local_24);
 uVar7 = (uint)(byte)(&DAT_0000d160)[param_1];
 uVar8 = param_3 + uVar7 & 0xff;
 uVar1 = (uint)DAT_0000ff2b;
 uVar11 = param_2 + uVar7;
 uVar9 = uVar11 & 0xff;
 puVar4 = &DAT_0000d0fc + uVar9;
 uVar8 = (uVar1 < uVar8) * uVar1 + (uVar1 >= uVar8) * uVar8 & 0xff;
 uVar10 = *puVar4;
 if (uVar9 != uVar8) {
  if (uVar8 < uVar9) {
   puVar6 = &DAT_0000d0fc + uVar8;
   puVar4 = &DAT_0000d0fd + uVar8;
   iVar3 = uVar9 - uVar8;
   if (puVar6 < puVar4) {
    puVar4 = puVar4 + iVar3;
    puVar2 = puVar6 + iVar3;
    while( true ) {
     puVar2 = puVar2 + -1;
     puVar4 = puVar4 + -1;
     if (iVar3 == 0) break;
     *puVar4 = *puVar2;
     iVar3 = iVar3 + -1;
    }
   }
   else {
    puVar2 = puVar6;
    for (; iVar3 != 0; iVar3 = iVar3 + -1) {
     *puVar4 = *puVar2;
     puVar4 = puVar4 + 1;
     puVar2 = puVar2 + 1;
    }
   }
   *puVar6 = uVar10;
  }
  else {
   puVar6 = &DAT_0000d0fd + uVar9;
   iVar3 = (uVar8 - uVar9) + -1;
   if (puVar6 < puVar4) {
    puVar4 = puVar4 + iVar3;
    puVar6 = puVar6 + iVar3;
    while( true ) {
     puVar6 = puVar6 + -1;
     puVar4 = puVar4 + -1;
     if (iVar3 == 0) break;
     *puVar4 = *puVar6;
     iVar3 = iVar3 + -1;
    }
   }
   else {
    for (; iVar3 != 0; iVar3 = iVar3 + -1) {
     *puVar4 = *puVar6;
     puVar4 = puVar4 + 1;
     puVar6 = puVar6 + 1;
    }
   }
   uVar8 = uVar8 - 1 & 0xff;
   (&DAT_0000d0fc)[uVar8] = uVar10;
  }
  uVar7 = (uint)(byte)(&DAT_0000d160)[param_1];
  uVar9 = uVar8;
 }
 bVar5 = (char)uVar11 - (char)uVar7;
 uVar10 = (undefined1)(uVar9 - uVar7);
 if (local_28[0] == '\x03') {
  sub_FFF5C2BF((char *)local_2c,local_30,param_1,bVar5,CONCAT13(uVar10,(int3)uVar12));
  sub_FFF5BFA4(local_28[0],local_2c[0],local_30[0]);
  uVar12 = 0xfff5b81f;
  sub_FFF54D1B();
 }
 sub_FFF5C2BF(local_20,local_24,param_1,bVar5,CONCAT13(uVar10,(int3)uVar12));
 sub_FFF56582(local_20[0],local_24[0]);
 sub_FFF54D2B(-1);
 return uVar9 - uVar7 & 0xff;
}

/* @@ 0xFFF5B846 sub_FFF5B846 | 83B | ghidra | callers(2): sub_FFF33411, sub_FFF5BE97 */
void sub_FFF5B846(char *param_1,char *param_2)
{
 char cVar2;
 int iVar1;
 cVar2 = (*param_2 + -0x30) * 'd';
 *param_1 = cVar2;
 cVar2 = cVar2 + (param_2[1] + -0x30) * '\n';
 *param_1 = cVar2;
 *param_1 = cVar2 + param_2[2] + -0x30;
 iVar1 = ((byte)param_2[3] - 0x30) * 10000 + ((byte)param_2[4] - 0x30) * 1000 +
     ((byte)param_2[5] - 0x30) * 100 + ((byte)param_2[6] - 0x30) * 10 +
     ((byte)param_2[7] - 0x30);
 param_1[1] = (char)((uint)iVar1 >> 8);
 param_1[2] = (char)iVar1;
 param_1[3] = param_2[9];
 return;
}

/* @@ 0xFFF5B899 sub_FFF5B899 | 72B | ghidra | callers(2): sub_FFF33411, sub_FFF5BE97 */
void sub_FFF5B899(char *param_1,char *param_2)
{
 int iVar1;
 char cVar2;
 cVar2 = (*param_2 + -0x30) * '\n';
 *param_1 = cVar2;
 *param_1 = cVar2 + param_2[1] + -0x30;
 iVar1 = ((byte)param_2[2] - 0x30) * 10000 + ((byte)param_2[3] - 0x30) * 1000 +
     ((byte)param_2[4] - 0x30) * 100 + ((byte)param_2[5] - 0x30) * 10 +
     ((byte)param_2[6] - 0x30);
 param_1[1] = (char)((uint)iVar1 >> 8);
 param_1[2] = (char)iVar1;
 param_1[3] = param_2[8];
 return;
}

/* @@ 0xFFF5B8E1 sub_FFF5B8E1 | 113B | ghidra | callers(3): sub_FFF2FA3C, sub_FFF2FAB3, sub_FFF6200A */
void sub_FFF5B8E1(char *param_1,byte *param_2)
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

/* @@ 0xFFF5B952 sub_FFF5B952 | 103B | ghidra | callers(3): sub_FFF2F9C5, sub_FFF2FAB3, sub_FFF6200A */
void sub_FFF5B952(char *param_1,byte *param_2)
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

