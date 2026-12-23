/* @@ 0xFFF502D9 sub_FFF502D9 | 45B | ghidra | callers(2): sub_FFF50296, sub_FFF50320 */
void sub_FFF502D9(void)
{
 DAT_0000e92d = 0;
 DAT_0000e92e = 0;
 DAT_00000dbc = 0;
 DAT_00000db8 = 0;
 DAT_00000e88 = 0;
 return;
}

/* @@ 0xFFF50306 sub_FFF50306 | 26B | ghidra | callers(2): sub_FFF50296, sub_FFF50320 */
void sub_FFF50306(void)
{
 DAT_00000ee0 = 0;
 DAT_00000ee4 = 0;
 DAT_00000ee8 = 0;
 return;
}

/* @@ 0xFFF50320 sub_FFF50320 | 110B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF50320(void)
{
 int iVar1;
 undefined4 uVar2;
 char cVar3;
 sub_FFF502D9();
 sub_FFF502C1();
 sub_FFF502BD();
 sub_FFF50306();
 sub_FFF50431();
 sub_FFF5285B();
 sub_FFF52999();
 iVar1 = sub_FFF4FEBC();
 sub_FFF4FF8F('\x01',iVar1 != 0);
 sub_FFF4FF8F('\x02','\0');
 uVar2 = sub_FFF54F43();
 DAT_0000e917 = (undefined1)uVar2;
 sub_FFF4FED7();
 if (DAT_0000c320 == '\x02') {
  cVar3 = '\x01';
 }
 else {
  if (DAT_0000c321 != '\x02') {
   DAT_0000e918 = 0;
   DAT_0000e919 = 0;
   return;
  }
  cVar3 = '\x02';
 }
 sub_FFF503AE(cVar3,'\x01');
 DAT_0000e918 = 0;
 DAT_0000e919 = 0;
 return;
}

/* @@ 0xFFF5038E sub_FFF5038E | 32B | ghidra | callers(1): sub_FFF504F8 */
char sub_FFF5038E(void)
{
 char cVar1;
 cVar1 = DAT_0000e7d0._0_1_ - (byte)DAT_0000e7d0;
 if (DAT_0000e7d0._0_1_ < (byte)DAT_0000e7d0) {
  cVar1 = cVar1 + -0x38;
 }
 return -0x38 - cVar1;
}

/* @@ 0xFFF503AE sub_FFF503AE | 54B | ghidra | callers(3): sub_FFF50063, sub_FFF50320, sub_FFF504F8 */
void sub_FFF503AE(char param_1,char param_2)
{
 if (param_1 == '\x01') {
  sub_FFF52DB6(param_2);
 }
 else {
  sub_FFF52E06(param_2);
 }
 if (param_2 == '\0') {
  DAT_0000e90e = DAT_0000e90e & 0x7f | 0x40;
  return;
 }
 if (param_2 == '\x01') {
  DAT_0000e90e = DAT_0000e90e & 0xbf | 0x80;
 }
 return;
}

/* @@ 0xFFF503E4 sub_FFF503E4 | 77B | ghidra | callers(0):  */
void sub_FFF503E4(void)
{
 char cVar1;
 char cVar2;
 cVar1 = sub_FFF4FF40('\x02');
 if (((cVar1 == '\x01') || (cVar1 == '\x02')) && (DAT_00000db8 == 0)) {
  cVar2 = sub_FFF5038E();
  if (((uint)(int)cVar2 < 0x86) && ((DAT_0000e90e & 0x40) == 0)) {
   cVar2 = '\0';
  }
  else {
   if ((uint)(int)cVar2 < 0x96) {
    return;
   }
   if ((DAT_0000e90e & 0x40) == 0) {
    return;
   }
   if ((DAT_0000e90e & 0x80) != 0) {
    return;
   }
   cVar2 = '\x01';
  }
  sub_FFF503AE(cVar1,cVar2);
 }
 return;
}

/* @@ 0xFFF50431 sub_FFF50431 | 29B | ghidra | callers(2): sub_FFF50296, sub_FFF50320 */
void sub_FFF50431(void)
{
 DAT_0000e92a = 0;
 DAT_0000e92b = 0;
 DAT_0000e90e = DAT_0000e90e & 0x3f;
 return;
}

/* @@ 0xFFF5044E sub_FFF5044E | 170B | ghidra | callers(1): sub_FFF504F8 */
void sub_FFF5044E(void)
{
 char cVar1;
 byte bVar2;
 do {
  if (DAT_0000e92e == DAT_00000dbc) {
   return;
  }
  cVar1 = *(char *)(DAT_0000e92e + 0xdc0);
  DAT_0000e92e = DAT_0000e92e + 1;
  if (199 < DAT_0000e92e) {
   DAT_0000e92e = 0;
  }
  if (DAT_0000e92a < 0x10) {
   (&DAT_0000e91a)[DAT_0000e92a] = cVar1;
   DAT_0000e92a = DAT_0000e92a + 1;
  }
  bVar2 = DAT_0000e92a;
  if (cVar1 == -2) {
   DAT_0000e92f = -2;
   DAT_0000e97b = 1;
  }
  else {
   if ((DAT_0000e92f == -2) && (cVar1 != -3)) {
    (&DAT_0000e92f)[DAT_0000e97b] = cVar1;
    DAT_0000e97b = DAT_0000e97b + 1;
    if (DAT_0000e97b < 5) goto LAB_fff504da;
   }
   DAT_0000e92f = '\0';
   DAT_0000e92b = bVar2;
  }
LAB_fff504da:
  if (DAT_0000e92b != 0) {
   sub_FFF4F3A3(&DAT_0000e91a,(uint)DAT_0000e92b);
   DAT_0000e92b = 0;
   DAT_0000e92a = 0;
  }
 } while( true );
}

/* @@ 0xFFF504F8 sub_FFF504F8 | 90B | ghidra | callers(1): sub_FFF28C7C */
void sub_FFF504F8(void)
{
 sub_FFF50063();
 sub_FFF5044E();
 sub_FFF4F3B3();
 sub_FFF503E4();
 return;
}

/* @@ 0xFFF50505 sub_FFF50505 | 65B | ghidra | callers(1): sub_FFF4F3B3 */
void sub_FFF50505(undefined1 *param_1,uint param_2)
{
 undefined1 *puVar1;
 uint uVar2;
 puVar1 = &DAT_0000e97c;
 for (uVar2 = param_2 & 0xff; uVar2 != 0; uVar2 = uVar2 - 1) {
  *puVar1 = *param_1;
  puVar1 = puVar1 + 1;
  param_1 = param_1 + 1;
 }
 (&DAT_0000e97c)[param_2 & 0xff] = 0;
 DAT_00000e88 = 0;
 sub_FFF52B27('\x01','\x01');
 return;
}

/* @@ 0xFFF50546 sub_FFF50546 | 7B | ghidra | callers(2): sub_FFF52B4F, sub_FFF54EA6 */
undefined1 * sub_FFF50546(void)
{
 return &DAT_0000e97c;
}

/* @@ 0xFFF5054D sub_FFF5054D | 18B | ghidra | callers(1): sub_FFF4DC4D */
void sub_FFF5054D(void)
{
 DAT_0000e9e6 = DAT_0000e9e6 & 0x7f;
 DAT_0000e9c8 = 0;
 return;
}

/* @@ 0xFFF5055F sub_FFF5055F | 26B | ghidra | callers(1): sub_FFF505CB */
undefined4 sub_FFF5055F(void)
{
 undefined4 uVar1;
 if ((DAT_0000c797 == '\0') || (uVar1 = 1, (DAT_0000e9e0 & 0x10) != 0)) {
  uVar1 = 0;
 }
 return uVar1;
}

/* @@ 0xFFF50579 sub_FFF50579 | 62B | ghidra | callers(3): sub_FFF28C7C, sub_FFF28ED0, sub_FFF28FBC */
void sub_FFF50579(void)
{
 bool bVar1;
 DAT_0000e9de = sub_FFF45471();
 bVar1 = sub_FFF45D76();
 if (((bVar1) || (DAT_0000e9de != '\x01')) || ((byte)DAT_0000da3b < 0x7d)) {
  return;
 }
 DAT_0000e9de = 0;
 sub_FFF45488();
 return;
}

/* @@ 0xFFF505AE sub_FFF505AE | 29B | ghidra | callers(1): sub_FFF41339 */
undefined4 sub_FFF505AE(void)
{
 int iVar1;
 undefined4 uVar2;
 uVar2 = 0;
 if ((DAT_0000e9de == '\x01') && (iVar1 = sub_FFF4DCB9(), iVar1 != 0)) {
  uVar2 = 1;
 }
 return uVar2;
}

/* @@ 0xFFF505CB sub_FFF505CB | 100B | ghidra | callers(1): sub_FFF4184B */
void sub_FFF505CB(void)
{
 int iVar1;
 if ((DAT_0000e9de == '\x01') && (iVar1 = sub_FFF4DCB9(), iVar1 != 0)) {
  if ((DAT_0000e9dd & 0x80) == 0) {
   DAT_0000e9dd = DAT_0000e9dd | 0x80;
   DAT_0000db71 = DAT_0000db71 | 0x80;
   iVar1 = sub_FFF5055F();
   if (iVar1 == 1) {
    sub_FFF4627D();
    sub_FFF5069E();
   }
  }
  iVar1 = sub_FFF5055F();
  if ((iVar1 == 1) && (DAT_0000e9c9 == '\0')) {
   sub_FFF4627D();
   sub_FFF5069E();
   return;
  }
 }
 else if ((DAT_0000e9dd & 0x80) != 0) {
  DAT_0000e9dd = DAT_0000e9dd & 0x7f;
  DAT_0000db71 = DAT_0000db71 & 0x7f;
 }
 return;
}

/* @@ 0xFFF5062F sub_FFF5062F | 48B | ghidra | callers(1): sub_FFF41F9C */
void sub_FFF5062F(void)
{
 if (((DAT_0000d3c4 & 7) >> 1 != 0) && ((DAT_0000d3be & 0x40) == 0)) {
  DAT_00003fc8 = 0x23a;
  DAT_0000e9c8 = 1;
 }
 return;
}

/* @@ 0xFFF5065F sub_FFF5065F | 19B | ghidra | callers(1): sub_FFF41F9C */
void sub_FFF5065F(void)
{
 DAT_00003fc8 = 0x14;
 DAT_0000e9c8 = 2;
 return;
}

/* @@ 0xFFF50672 sub_FFF50672 | 19B | ghidra | callers(1): sub_FFF41F9C */
void sub_FFF50672(void)
{
 DAT_00003fc8 = 5;
 DAT_0000e9c8 = 3;
 return;
}

/* @@ 0xFFF50685 sub_FFF50685 | 25B | ghidra | callers(1): sub_FFF41F9C */
void sub_FFF50685(void)
{
 if (DAT_0000e9c8 != '\0') {
  DAT_0000e9c8 = '\0';
  DAT_00003fc8 = 0;
 }
 return;
}

/* @@ 0xFFF5069E sub_FFF5069E | 10B | ghidra | callers(1): sub_FFF505CB */
void sub_FFF5069E(void)
{
 DAT_0000e9c9 = 0x96;
 return;
}

/* @@ 0xFFF506A8 sub_FFF506A8 | 29B | ghidra | callers(1): sub_FFF1C774 | strings:                  */
bool sub_FFF506A8(void)
{
 bool bVar1;
 uint uVar2;
 uint uVar3;
 sub_FFF5910A();
 uVar2 = 0;
 do {
  uVar3 = uVar2 + 1;
  bVar1 = sub_FFF50960((byte *)"                ",uVar2);
  uVar2 = uVar3;
 } while ((int)uVar3 < 0x19);
 return bVar1;
}

/* @@ 0xFFF506C5 sub_FFF506C5 | 7B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF506C5(void)
{
 sub_FFF58C34();
 sub_FFF5097B();
 return;
}

/* @@ 0xFFF506CC sub_FFF506CC | 78B | ghidra | callers(2): sub_FFF50768, sub_FFF52433 */
void sub_FFF506CC(undefined4 *param_1,undefined4 *param_2)
{
 undefined1 *puVar1;
 undefined1 *puVar2;
 int iVar3;
 puVar1 = (undefined1 *)((int)param_1 + 0x12);
 puVar2 = (undefined1 *)((int)param_2 + 10);
 for (iVar3 = 0x10; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = puVar2 + 1;
 }
 puVar1 = (undefined1 *)((int)param_1 + 0x22);
 puVar2 = (undefined1 *)((int)param_2 + 0x1a);
 for (iVar3 = 8; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = puVar2 + 1;
 }
 *(undefined1 *)((int)param_1 + 10) = *(undefined1 *)(param_2 + 2);
 *(byte *)((int)param_1 + 10) = *(byte *)((int)param_1 + 10) & 0xef;
 *(undefined2 *)(param_1 + 2) = *(undefined2 *)((int)param_2 + 0x3d);
 *param_1 = *param_2;
 param_1[1] = param_2[1];
 sub_FFF57B0A((char *)((int)param_1 + 0xb),(char *)((int)param_2 + 0x22));
 *(undefined4 *)((int)param_1 + 0x2a) = *(undefined4 *)((int)param_2 + 0x32);
 *(undefined4 *)((int)param_1 + 0x2e) = *(undefined4 *)((int)param_2 + 0x36);
 *(undefined2 *)((int)param_1 + 0x32) = *(undefined2 *)((int)param_2 + 0x3a);
 return;
}

/* @@ 0xFFF5071A sub_FFF5071A | 78B | ghidra | callers(2): sub_FFF50768, sub_FFF52433 */
void sub_FFF5071A(undefined4 *param_1,undefined4 *param_2)
{
 undefined1 *puVar1;
 undefined1 *puVar2;
 int iVar3;
 puVar1 = (undefined1 *)((int)param_1 + 10);
 puVar2 = (undefined1 *)((int)param_2 + 0x12);
 for (iVar3 = 0x10; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = puVar2 + 1;
 }
 puVar1 = (undefined1 *)((int)param_1 + 0x1a);
 puVar2 = (undefined1 *)((int)param_2 + 0x22);
 for (iVar3 = 8; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = puVar2 + 1;
 }
 *(undefined1 *)(param_1 + 2) = *(undefined1 *)((int)param_2 + 10);
 *(byte *)(param_1 + 2) = *(byte *)(param_1 + 2) & 0xef;
 *(undefined2 *)((int)param_1 + 0x3d) = *(undefined2 *)(param_2 + 2);
 *param_1 = *param_2;
 param_1[1] = param_2[1];
 sub_FFF57B6D((undefined1 *)((int)param_1 + 0x22),(byte *)((int)param_2 + 0xb));
 *(undefined4 *)((int)param_1 + 0x32) = *(undefined4 *)((int)param_2 + 0x2a);
 *(undefined4 *)((int)param_1 + 0x36) = *(undefined4 *)((int)param_2 + 0x2e);
 *(undefined2 *)((int)param_1 + 0x3a) = *(undefined2 *)((int)param_2 + 0x32);
 return;
}

/* @@ 0xFFF50768 sub_FFF50768 | 448B | ghidra | callers(14): sub_FFF4D1D5, sub_FFF58AF2, sub_FFF58D9A, sub_FFF58E07, sub_FFF58E4E */
char sub_FFF50768(char *param_1)
{
 undefined4 *puVar1;
 char cVar2;
 undefined *puVar3;
 char *pcVar4;
 undefined4 uVar5;
 code *pcVar6;
 bool bVar7;
 undefined4 auStack_84 [13];
 byte abStack_50 [8];
 undefined4 auStack_48 [13];
 char acStack_14 [8];
 bVar7 = *param_1 == '\0';
 cVar2 = param_1[4];
 if (param_1[2] != '\0') {
  if (cVar2 == '\0') {
   puVar1 = *(undefined4 **)(param_1 + 0xc);
   sub_FFF506CC(auStack_48,puVar1);
   (*(code *)(&PTR_sub_FFF4E5D2_fff87668)[bVar7])
        (&DAT_0000b6cb + (uint)*(ushort *)(param_1 + 8) * 0x34,auStack_48,0x34);
   sub_FFF1AAA0(0xced3,(uint)*(ushort *)(param_1 + 8),(uint)*(byte *)((int)puVar1 + 9));
   goto switchD_fff5078f_caseD_2;
  }
  if (cVar2 == '\x01') {
   pcVar6 = (code *)(&PTR_sub_FFF4E5D2_fff87668)[bVar7];
   goto LAB_fff508bd;
  }
  if (cVar2 == '\x06') {
   pcVar6 = (code *)(&PTR_sub_FFF4E5D2_fff87668)[bVar7];
   goto LAB_fff508e0;
  }
  if (cVar2 != '\x03') goto switchD_fff5078f_caseD_2;
  sub_FFF57B0A(acStack_14,*(char **)(param_1 + 0xc));
  pcVar6 = (code *)(&PTR_sub_FFF4E5D2_fff87668)[bVar7];
  puVar3 = &DAT_00016d9b + (uint)*(ushort *)(param_1 + 8) * 7;
  uVar5 = 7;
  pcVar4 = acStack_14;
  goto LAB_fff50920;
 }
 switch(cVar2) {
 case '\0':
  puVar1 = *(undefined4 **)(param_1 + 0xc);
  (*(code *)(&PTR_sub_FFF4E5B0_fff87670)[bVar7])
       (&DAT_0000b6cb + (uint)*(ushort *)(param_1 + 8) * 0x34,auStack_84,0x34);
  sub_FFF5071A(puVar1,auStack_84);
  bVar7 = sub_FFF1AA89(0xced3,(uint)*(ushort *)(param_1 + 8));
  *(bool *)((int)puVar1 + 9) = bVar7;
  goto switchD_fff5078f_caseD_2;
 case '\x01':
  pcVar6 = (code *)(&PTR_sub_FFF4E5B0_fff87670)[bVar7];
LAB_fff508bd:
  puVar3 = &DAT_0000b6dd + (uint)*(ushort *)(param_1 + 8) * 0x34;
  uVar5 = 0x10;
  pcVar4 = *(char **)(param_1 + 0xc);
  break;
 default:
  goto switchD_fff5078f_caseD_2;
 case '\x03':
  (*(code *)(&PTR_sub_FFF4E5B0_fff87670)[bVar7])
       (&DAT_00016d9b + (uint)*(ushort *)(param_1 + 8) * 7,abStack_50,7);
  sub_FFF57B6D(*(undefined1 **)(param_1 + 0xc),abStack_50);
  goto switchD_fff5078f_caseD_2;
 case '\x06':
  pcVar6 = (code *)(&PTR_sub_FFF4E5B0_fff87670)[bVar7];
LAB_fff508e0:
  puVar3 = &DAT_0000b6ed + (uint)*(ushort *)(param_1 + 8) * 0x34;
  uVar5 = 8;
  pcVar4 = *(char **)(param_1 + 0xc);
  break;
 case '\a':
  pcVar6 = (code *)(&PTR_sub_FFF4E5B0_fff87670)[bVar7];
  puVar3 = &DAT_0000b6d5 + (uint)*(ushort *)(param_1 + 8) * 0x34;
  uVar5 = 1;
  pcVar4 = *(char **)(param_1 + 0xc);
  break;
 case '\b':
  pcVar6 = (code *)(&PTR_sub_FFF4E5B0_fff87670)[bVar7];
  puVar3 = &DAT_0000b6cb + (uint)*(ushort *)(param_1 + 8) * 0x34;
  uVar5 = 4;
  pcVar4 = *(char **)(param_1 + 0xc);
 }
LAB_fff50920:
 (*pcVar6)(puVar3,pcVar4,uVar5);
switchD_fff5078f_caseD_2:
 return param_1[1];
}

/* @@ 0xFFF50928 sub_FFF50928 | 29B | ghidra | callers(1): sub_FFF5934D */
undefined4 sub_FFF50928(undefined *param_1)
{
 uint uVar1;
 bool bVar2;
 undefined4 uVar3;
 uVar1 = sub_FFF0E540((uint)param_1);
 uVar3 = 0;
 if (((uVar1 & 0x80) != 0) || (bVar2 = sub_FFF591FD(param_1), !bVar2)) {
  uVar3 = 1;
 }
 return uVar3;
}

/* @@ 0xFFF50945 sub_FFF50945 | 27B | ghidra | callers(7): sub_FFF31D7E, sub_FFF37ED7, sub_FFF511AB, sub_FFF51217, sub_FFF5185C */
bool sub_FFF50945(undefined1 *param_1,uint param_2)
{
 bool bVar1;
 bVar1 = sub_FFF175AE((uint)(&DAT_00018637 + (param_2 & 0xff) * 0x10),param_1,0x10);
 return bVar1;
}

/* @@ 0xFFF50960 sub_FFF50960 | 27B | ghidra | callers(2): sub_FFF506A8, sub_FFF51161 */
bool sub_FFF50960(byte *param_1,uint param_2)
{
 bool bVar1;
 bVar1 = sub_FFF1754D((uint)(&DAT_00018637 + (param_2 & 0xff) * 0x10),param_1,0x10);
 return bVar1;
}

/* @@ 0xFFF5097B sub_FFF5097B | 22B | ghidra | callers(1): sub_FFF506C5 */
void sub_FFF5097B(void)
{
 DAT_00000db1 = DAT_00000db1 & 0x3f;
 DAT_0000eaec = 0;
 return;
}

/* @@ 0xFFF50991 sub_FFF50991 | 26B | ghidra | callers(5): sub_FFF3B52D, sub_FFF3B71C, sub_FFF3B7D1, sub_FFF3B8C3, sub_FFF4CBF0 */
void sub_FFF50991(undefined1 param_1)
{
 uint uVar1;
 DAT_00000db0 = param_1;
 uVar1 = sub_FFF518BD();
 DAT_00000cc4 = (undefined1)uVar1;
 DAT_00000cc6 = 0;
 sub_FFF51A23();
 return;
}

/* @@ 0xFFF509AB sub_FFF509AB | 19B | ghidra | callers(1): sub_FFF2B8AD */
void sub_FFF509AB(char param_1)
{
 byte bVar1;
 bVar1 = sub_FFF519D5(param_1);
 sub_FFF5192B(0xd68,(uint)bVar1);
 sub_FFF51A56();
 return;
}

/* @@ 0xFFF509BE sub_FFF509BE | 13B | ghidra | callers(1): sub_FFF3B6A6 */
void sub_FFF509BE(undefined1 param_1,char param_2)
{
 DAT_00000cc4 = param_1;
 sub_FFF51CB3(param_2);
 return;
}

/* @@ 0xFFF509CB sub_FFF509CB | 19B | ghidra | callers(1): sub_FFF2B8AD */
void sub_FFF509CB(short param_1)
{
 ushort uVar1;
 uVar1 = sub_FFF51C67(param_1);
 sub_FFF51BA8(0xd68,uVar1);
 sub_FFF51D49();
 return;
}

/* @@ 0xFFF509DE sub_FFF509DE | 3B | ghidra | callers(1): sub_FFF3B995 */
void sub_FFF509DE(void)
{
 sub_FFF521EF();
 if (DAT_00000daa == 0x7fff) {
  DAT_000036b0 = 0x7fff;
 }
 else {
  DAT_000036b0 = DAT_00000daa / 5;
 }
 DAT_0000d92b = DAT_00000dac;
 DAT_0000d92c = DAT_00000d79;
 DAT_0000d92d = DAT_00000d78 >> 6;
 DAT_0000d92e = (char)((DAT_00000d78 & 0xf) >> 2);
 return;
}

/* @@ 0xFFF509E1 sub_FFF509E1 | 93B | ghidra | callers(1): sub_FFF3B96C */
void sub_FFF509E1(void)
{
 if (DAT_00000daa == 0x7fff) {
  DAT_000036b0 = 0x7fff;
 }
 else {
  DAT_000036b0 = DAT_00000daa / 5;
 }
 DAT_0000d92b = DAT_00000dac;
 DAT_0000d92c = DAT_00000d79;
 DAT_0000d92d = DAT_00000d78 >> 6;
 DAT_0000d92e = (char)((DAT_00000d78 & 0xf) >> 2);
 return;
}

/* @@ 0xFFF50A3E sub_FFF50A3E | 10B | ghidra | callers(2): sub_FFF3BF6F, sub_FFF50D34 */
void sub_FFF50A3E(void)
{
 DAT_0000eaec = 0;
 return;
}

/* @@ 0xFFF50A48 sub_FFF50A48 | 46B | ghidra | callers(0):  */
undefined4 sub_FFF50A48(int *param_1)
{
 int iVar1;
 undefined4 uVar2;
 iVar1 = sub_FFF7B5FB((char *)((int)param_1 + 0x22),"        ",8);
 uVar2 = 0;
 if (((iVar1 == 0) && (*(byte *)(param_1 + 2) >> 6 == 0)) && (*param_1 != 0)) {
  uVar2 = 1;
 }
 return uVar2;
}

/* @@ 0xFFF50A76 sub_FFF50A76 | 54B | ghidra | callers(4): sub_FFF50A7E, sub_FFF50AA5, sub_FFF50ACC, sub_FFF50BFB | strings:          */
undefined4 sub_FFF50A76(void)
{
 undefined4 uVar1;
 uVar1 = sub_FFF50A48(&DAT_00000d70);
 return uVar1;
}

/* @@ 0xFFF50A7E sub_FFF50A7E | 39B | ghidra | callers(0):  */
undefined4 sub_FFF50A7E(undefined1 *param_1)
{
 int iVar1;
 bool bVar2;
 iVar1 = sub_FFF50A76();
 if ((iVar1 == 0) && (bVar2 = sub_FFF512D3('\0'), bVar2)) {
  *param_1 = 2;
 }
 else {
  sub_FFF50CA6();
  *param_1 = 3;
  sub_FFF3BF6F();
 }
 return 2;
}

/* @@ 0xFFF50AA5 sub_FFF50AA5 | 39B | ghidra | callers(0):  */
undefined4 sub_FFF50AA5(undefined1 *param_1)
{
 int iVar1;
 bool bVar2;
 iVar1 = sub_FFF50A76();
 if ((iVar1 == 0) && (bVar2 = sub_FFF512D3('\0'), bVar2)) {
  *param_1 = 2;
 }
 else {
  sub_FFF50BAB();
  *param_1 = 3;
  sub_FFF3BF6F();
 }
 return 2;
}

/* @@ 0xFFF50ACC sub_FFF50ACC | 88B | ghidra | callers(2): sub_FFF34613, sub_FFF38AE0 */
undefined4 sub_FFF50ACC(undefined1 *param_1)
{
 int iVar1;
 bool bVar2;
 undefined4 uVar3;
 iVar1 = sub_FFF50A76();
 uVar3 = 0;
 if (iVar1 == 0) {
  bVar2 = sub_FFF512D3('\0');
  if (bVar2) {
   DAT_00008d61 = 0xd;
   *param_1 = 2;
   uVar3 = 1;
  }
  else {
   sub_FFF4F71E(&DAT_00000d92);
   DAT_0000eaec = 2;
   *param_1 = 0;
   DAT_00008d61 = 0;
  }
 }
 else {
  DAT_00008d61 = 10;
  *param_1 = 1;
 }
 return uVar3;
}

/* @@ 0xFFF50B24 sub_FFF50B24 | 115B | ghidra | callers(1): sub_FFF5137C */
void sub_FFF50B24(char *param_1)
{
 char cVar1;
 byte bVar2;
 cVar1 = *param_1;
 if (DAT_00008d61 == '^') {
  if ((cVar1 != '\x03') &&
   ((cVar1 != '\x02' || ((short)(DAT_00000cc8 + DAT_00000cc6) != *(short *)(param_1 + 2))))) {
   sub_FFF10FAE(2,'\x01',0);
   goto LAB_fff50b8b;
  }
  sub_FFF10F6D(10,sub_FFF50AA5,0,0);
 }
 else {
  if ((cVar1 != '\x03') &&
   ((cVar1 != '\x02' || ((short)(DAT_00000cc8 + DAT_00000cc6) != *(short *)(param_1 + 2))))) {
   DAT_00008d61 = '\x02';
LAB_fff50b8b:
   bVar2 = 2;
   goto LAB_fff50b93;
  }
  DAT_00008d61 = '\n';
 }
 bVar2 = 1;
LAB_fff50b93:
 sub_FFF05BD0(bVar2);
 return;
}

/* @@ 0xFFF50B97 sub_FFF50B97 | 20B | ghidra | callers(4): sub_FFF50BAB, sub_FFF50CA6, sub_FFF50E1C, sub_FFF50ED5 */
void sub_FFF50B97(void)
{
 sub_FFF4F869();
 sub_FFF4F883();
 sub_FFF4F89D();
 sub_FFF4F8EB();
 sub_FFF4F916();
 return;
}

/* @@ 0xFFF50BAB sub_FFF50BAB | 41B | ghidra | callers(1): sub_FFF50AA5 */
undefined4 sub_FFF50BAB(void)
{
 sub_FFF5901C((undefined1 *)&DAT_00000d70,DAT_00000cc8 + DAT_00000cc6,0);
 DAT_00000db1 = DAT_00000db1 | 0x40;
 sub_FFF50B97();
 return 3;
}

/* @@ 0xFFF50BD4 sub_FFF50BD4 | 39B | ghidra | callers(1): sub_FFF50D15 */
void sub_FFF50BD4(void)
{
 short sVar1;
 if ((uint)DAT_00000dac != (uint)DAT_00000cc4) {
  sVar1 = sub_FFF58F90((uint)DAT_00000dac);
  DAT_00000cc6 = sVar1 + -1;
 }
 DAT_00000cc4 = DAT_00000dac;
 sub_FFF50D34();
 sub_FFF4DE08();
 return;
}

/* @@ 0xFFF50BFB sub_FFF50BFB | 106B | ghidra | callers(2): sub_FFF345E4, sub_FFF38ACC */
undefined4 sub_FFF50BFB(undefined1 *param_1)
{
 bool bVar2;
 int iVar1;
 bVar2 = sub_FFF522D2();
 if (bVar2) {
  iVar1 = sub_FFF50A76();
  if (iVar1 != 0) {
   DAT_00008d61 = 9;
   *param_1 = 1;
   return 0;
  }
  bVar2 = sub_FFF512D3('\0');
  if (!bVar2) {
   sub_FFF4F71E(&DAT_00000d92);
   DAT_0000eaec = 1;
   DAT_00008d61 = 0;
   *param_1 = 0;
   return 0;
  }
  DAT_00008d61 = 0xd;
 }
 else {
  DAT_00008d61 = 3;
 }
 *param_1 = 2;
 return 1;
}

/* @@ 0xFFF50C65 sub_FFF50C65 | 65B | ghidra | callers(1): sub_FFF5137C */
void sub_FFF50C65(char *param_1)
{
 byte bVar1;
 if (DAT_00008d61 == '^') {
  if (*param_1 == '\x03') {
   sub_FFF10F6D(9,sub_FFF50A7E,0,0);
   goto LAB_fff50c9a;
  }
  sub_FFF10FAE(2,'\x01',0);
 }
 else {
  if (*param_1 == '\x03') {
   DAT_00008d61 = '\t';
LAB_fff50c9a:
   bVar1 = 1;
   goto LAB_fff50ca2;
  }
  DAT_00008d61 = '\x02';
 }
 bVar1 = 2;
LAB_fff50ca2:
 sub_FFF05BD0(bVar1);
 return;
}

/* @@ 0xFFF50CA6 sub_FFF50CA6 | 43B | ghidra | callers(1): sub_FFF50A7E */
undefined4 sub_FFF50CA6(void)
{
 sub_FFF5901C((undefined1 *)&DAT_00000d70,DAT_00000cc8 + DAT_00000cc6 + 1,1);
 DAT_00000db1 = DAT_00000db1 | 0x80;
 sub_FFF50B97();
 return 3;
}

/* @@ 0xFFF50CD1 sub_FFF50CD1 | 68B | ghidra | callers(1): sub_FFF50D15 */
void sub_FFF50CD1(void)
{
 short sVar1;
 ushort uVar2;
 if ((uint)DAT_00000dac == (uint)DAT_00000cc4) {
  uVar2 = DAT_00000cc6 + 1;
 }
 else {
  sVar1 = sub_FFF58F90((uint)DAT_00000dac);
  uVar2 = sVar1 - 1;
 }
 sVar1 = sub_FFF58F90((uint)DAT_00000dac);
 if ((int)sVar1 <= (int)(uint)uVar2) {
  sVar1 = sub_FFF58F90((uint)DAT_00000dac);
  uVar2 = sVar1 - 1;
 }
 DAT_00000cc4 = DAT_00000dac;
 DAT_00000cc6 = uVar2;
 sub_FFF50D34();
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 return;
}

/* @@ 0xFFF50D15 sub_FFF50D15 | 31B | ghidra | callers(1): sub_FFF57EA9 */
void sub_FFF50D15(void)
{
 if ((DAT_00000db1 & 0x80) != 0) {
  sub_FFF50CD1();
  DAT_00000db1 = DAT_00000db1 & 0x7f;
 }
 if ((DAT_00000db1 & 0x40) != 0) {
  sub_FFF50BD4();
  DAT_00000db1 = DAT_00000db1 & 0xbf;
 }
 return;
}

/* @@ 0xFFF50D34 sub_FFF50D34 | 232B | ghidra | callers(2): sub_FFF50BD4, sub_FFF50CD1 */
void sub_FFF50D34(void)
{
 int iVar1;
 bool bVar3;
 uint uVar2;
 if (DAT_0000c0d9 == 0x8e) {
  sub_FFF51CB3('\0');
  sub_FFF3B6CF();
 }
 if (DAT_00000db0 == '\x01') {
  iVar1 = sub_FFF4D11F((uint)(ushort)(DAT_00000cc6 + DAT_00000cc8),'\0');
  if (iVar1 != 0) goto LAB_fff50e06;
 }
 else {
  if (DAT_00000db0 != '\x02') {
   if (DAT_00000db0 == '\a') {
    sub_FFF50A3E();
    sub_FFF4F836();
    DAT_0000d665 = DAT_0000d665 | 0xf0;
    DAT_0000d61d = 0xff;
    DAT_0000d62f = 0xff;
    DAT_0000d641 = 0xff;
    DAT_0000d653 = 0xff;
   }
   else if (DAT_00000db0 == '\b') {
    sub_FFF50A3E();
   }
   else if (DAT_00000db0 == '\t') {
    sub_FFF50A3E();
    sub_FFF4F916();
    sub_FFF533B5();
   }
   goto LAB_fff50e06;
  }
  bVar3 = sub_FFF4D283((uint)(ushort)(DAT_00000cc6 + DAT_00000cc8));
  if (bVar3) goto LAB_fff50e06;
 }
 sub_FFF51A23();
 if (DAT_00000cd0 == '\0') {
  sub_FFF50A3E();
 }
 else if (DAT_00000cd2 == 0) {
  uVar2 = sub_FFF518BD();
  DAT_00000cc4 = (byte)uVar2;
 }
 sub_FFF5192B(0xd68,(uint)DAT_00000cc4);
 sub_FFF3BF6F();
LAB_fff50e06:
 sub_FFF4D2B3(&DAT_00000d92,DAT_00000cc6 + DAT_00000cc8,'\x01');
 return;
}

/* @@ 0xFFF50E1C sub_FFF50E1C | 185B | ghidra | callers(1): sub_FFF38A4B */
void sub_FFF50E1C(void)
{
 bool bVar1;
 uint uVar2;
 int iVar3;
 bool bVar4;
 bVar1 = true;
 sub_FFF59035(DAT_00000cc6 + DAT_00000cc8);
 if (DAT_0000c0d9 == 0x95) {
  sub_FFF3BF6F();
 }
 sub_FFF51CB3('\0');
 if (DAT_00000cd2 == 0) {
  if (DAT_00000db0 != '\0') {
   uVar2 = sub_FFF518BD();
   DAT_00000cc4 = (byte)uVar2;
   sub_FFF51A23();
   sub_FFF5192B(0xd68,(uint)DAT_00000cc4);
   sub_FFF3BF6F();
   bVar1 = false;
   goto LAB_fff50ec3;
  }
  DAT_00000cc6 = 0;
 }
 else {
  if (DAT_00000cc6 < DAT_00000cca) goto LAB_fff50ec3;
  DAT_00000cc6 = DAT_00000cca - 1;
  if (DAT_00000db0 == '\x01') {
   while (iVar3 = sub_FFF4D11F((uint)(ushort)(DAT_00000cc6 + DAT_00000cc8),'\0'), iVar3 == 0) {
    DAT_00000cc6 = DAT_00000cc6 - 1;
   }
  }
  else if (DAT_00000db0 == '\x02') {
   while (bVar4 = sub_FFF4D283((uint)(ushort)(DAT_00000cc6 + DAT_00000cc8)), !bVar4) {
    DAT_00000cc6 = DAT_00000cc6 - 1;
   }
  }
 }
 sub_FFF51BA8(0xd68,DAT_00000cc6);
LAB_fff50ec3:
 if (bVar1) {
  sub_FFF3B6CF();
  sub_FFF4DE08();
  sub_FFF50B97();
 }
 return;
}

/* @@ 0xFFF50ED5 sub_FFF50ED5 | 52B | ghidra | callers(2): sub_FFF34832, sub_FFF3484C */
void sub_FFF50ED5(void)
{
 uint uVar1;
 DAT_00000cc6 = (DAT_00000cca < DAT_00000cc6) * DAT_00000cca +
        (DAT_00000cca >= DAT_00000cc6) * DAT_00000cc6;
 uVar1 = sub_FFF59139(DAT_00000cce + DAT_00000cc8,DAT_00000cc6 + DAT_00000cc8);
 DAT_00000cc6 = (short)uVar1 - DAT_00000cc8;
 sub_FFF51CB3('\0');
 sub_FFF50B97();
 return;
}

/* @@ 0xFFF50F09 sub_FFF50F09 | 58B | ghidra | callers(1): sub_FFF3897E */
undefined4 sub_FFF50F09(void)
{
 bool bVar1;
 ushort uVar2;
 undefined4 uVar3;
 uVar3 = 2;
 uVar2 = DAT_00000cc6 + DAT_00000cc8;
 bVar1 = sub_FFF58D4D((uint)uVar2);
 if (bVar1) {
  bVar1 = sub_FFF58C82((uint)uVar2);
  sub_FFF58C9A(!bVar1,uVar2);
  sub_FFF51D49();
  uVar3 = 1;
 }
 return uVar3;
}

/* @@ 0xFFF50F43 sub_FFF50F43 | 49B | ghidra | callers(2): sub_FFF389F3, sub_FFF38A0E */
undefined4 sub_FFF50F43(byte param_1)
{
 undefined4 uVar1;
 uVar1 = sub_FFF58CD1(param_1,(uint)DAT_00000cc4);
 if (DAT_0000c0d9 == 0x8e) {
  sub_FFF51D49();
 }
 else {
  sub_FFF51A56();
 }
 if (param_1 == 0) {
  uVar1 = 0;
 }
 return uVar1;
}

/* @@ 0xFFF50F74 sub_FFF50F74 | 375B | ghidra | callers(0):  */
bool sub_FFF50F74(char param_1)
{
 byte bVar1;
 char cVar2;
 int iVar3;
 int iVar4;
 short sVar5;
 byte *pbVar6;
 bool bVar7;
 iVar3 = sub_FFF513B9();
 iVar4 = iVar3 * 2;
 pbVar6 = &DAT_fff8d35a + iVar4;
 if (param_1 == 'E') {
  bVar7 = (*pbVar6 & 0x80) != 0;
  goto LAB_fff510e6;
 }
 if (param_1 == 'F') {
  bVar7 = (*pbVar6 & 0x40) != 0;
  if (DAT_00000cca != 0) {
LAB_fff51070:
   if (DAT_00000db0 == '\0') {
    return bVar7;
   }
   if (DAT_00000db0 == '\x01') {
    return bVar7;
   }
  }
 }
 else if (param_1 == '+') {
  bVar7 = (*pbVar6 & 0x10) != 0;
  if (DAT_00000cca != 0) {
   if (DAT_00000db0 == '\x01') {
    return bVar7;
   }
   if (DAT_00000db0 == '\x02') {
    return bVar7;
   }
  }
 }
 else {
  if (param_1 == 'G') {
   bVar7 = (*pbVar6 & 0x20) != 0;
   goto LAB_fff510e6;
  }
  if (param_1 == 'H') {
   bVar1 = *pbVar6 & 8;
LAB_fff510a5:
   if (DAT_00000cca != 0) {
    return bVar1 != 0;
   }
  }
  else if (param_1 == 'I') {
   bVar1 = *pbVar6 & 4;
   if ((DAT_00000cca != 0) || (iVar3 != 2)) {
    sVar5 = sub_FFF58F90((uint)DAT_00000cc4);
joined_r0xfff5106b:
    bVar7 = bVar1 != 0;
    if ((sVar5 != 0) || (iVar3 != 1)) goto LAB_fff51070;
   }
  }
  else if (param_1 == 'J') {
   bVar1 = *pbVar6 & 2;
   if ((DAT_00000cca != 0) || (iVar3 != 2)) {
    sVar5 = sub_FFF58F90((uint)DAT_00000cc4);
    goto joined_r0xfff5106b;
   }
  }
  else if (param_1 == 'K') {
   bVar1 = *pbVar6 & 1;
   cVar2 = DAT_00000db0;
   if (DAT_00000cca != 0) {
joined_r0xfff5109b:
    if (cVar2 == '\0') {
     return bVar1 != 0;
    }
   }
  }
  else {
   if (param_1 == 'L') {
    bVar1 = (&DAT_fff8d35b)[iVar4] & 0x80;
    goto LAB_fff510a5;
   }
   if (param_1 == 'M') {
    bVar7 = ((&DAT_fff8d35b)[iVar4] & 0x40) != 0;
    goto LAB_fff510e6;
   }
   if (param_1 == 'N') {
    bVar7 = ((&DAT_fff8d35b)[iVar4] & 0x20) != 0;
    goto LAB_fff510e6;
   }
   if (param_1 == 'O') {
    bVar1 = (&DAT_fff8d35b)[iVar4] & 0x10;
    cVar2 = DAT_00000ccc;
    goto joined_r0xfff5109b;
   }
   if (param_1 == 'P') {
    bVar7 = ((&DAT_fff8d35b)[iVar4] & 8) != 0;
    goto LAB_fff510e6;
   }
  }
 }
 bVar7 = true;
LAB_fff510e6:
 return bVar7;
}

/* @@ 0xFFF510EB sub_FFF510EB | 17B | ghidra | callers(1): sub_FFF510FC */
ushort sub_FFF510EB(uint param_1)
{
 return *(ushort *)(&DAT_fff8d35a + (param_1 & 0xff) * 2) | 7;
}

/* @@ 0xFFF510FC sub_FFF510FC | 29B | ghidra | callers(1): sub_FFF37194 */
undefined4 sub_FFF510FC(void)
{
 uint uVar1;
 ushort uVar2;
 char cVar3;
 undefined4 uVar4;
 uVar1 = sub_FFF513B9();
 uVar2 = sub_FFF510EB(uVar1);
 uVar4 = 0;
 if ((uVar2 != 0xffff) && (cVar3 = sub_FFF51462(), cVar3 != '\x03')) {
  uVar4 = 8;
 }
 return uVar4;
}

/* @@ 0xFFF51119 sub_FFF51119 | 72B | ghidra | callers(1): sub_FFF3BA53 */
void sub_FFF51119(void)
{
 uint uVar1;
 uint uVar2;
 int iVar3;
 ushort *puVar4;
 uint3 in_stack_fffffff9;
 uVar1 = 0;
 uVar2 = 0;
 iVar3 = 4;
 puVar4 = &DAT_00000d68;
 do {
  if ((ushort)DAT_00000cc4 == *puVar4) {
   uVar1 = uVar2;
  }
  uVar2 = uVar2 + 1;
  puVar4 = puVar4 + 1;
  iVar3 = iVar3 + -1;
 } while (iVar3 != 0);
 sub_FFF15617(0xc,0,(char *)((uVar1 & 0xff) * 0x10 + 0xcd4),0x10,(uint)in_stack_fffffff9,
       sub_FFF51161);
 return;
}

/* @@ 0xFFF51161 sub_FFF51161 | 74B | ghidra | callers(0):  */
undefined4 sub_FFF51161(byte *param_1,undefined1 *param_2)
{
 uint uVar1;
 byte *pbVar2;
 uint uVar3;
 byte *pbVar4;
 int iVar5;
 ushort *puVar6;
 uVar3 = 0;
 uVar1 = 0;
 iVar5 = 4;
 puVar6 = &DAT_00000d68;
 do {
  if ((ushort)DAT_00000cc4 == *puVar6) {
   uVar3 = uVar1;
  }
  uVar1 = uVar1 + 1;
  puVar6 = puVar6 + 1;
  iVar5 = iVar5 + -1;
 } while (iVar5 != 0);
 pbVar2 = (byte *)((uVar3 & 0xff) * 0x10 + 0xcd4);
 pbVar4 = param_1;
 for (iVar5 = 0x10; iVar5 != 0; iVar5 = iVar5 + -1) {
  *pbVar2 = *pbVar4;
  pbVar2 = pbVar2 + 1;
  pbVar4 = pbVar4 + 1;
 }
 sub_FFF50960(param_1,(uint)DAT_00000cc4);
 *param_2 = 4;
 return 1;
}

/* @@ 0xFFF511AB sub_FFF511AB | 108B | ghidra | callers(2): sub_FFF38996, sub_FFF389A3 */
undefined4 sub_FFF511AB(char param_1)
{
 bool bVar2;
 undefined1 *puVar1;
 undefined4 *puVar3;
 int iVar4;
 undefined4 uVar5;
 bVar2 = sub_FFF522D2();
 uVar5 = 1;
 if (bVar2) {
  if (param_1 != '\0') {
   sub_FFF5906F(&DAT_00000d70);
   DAT_00000dac = DAT_00000cc4;
   sub_FFF50945(&DAT_00000d04,(uint)DAT_00000cc4);
   puVar1 = &DAT_0000eaad;
   puVar3 = &DAT_00000d70;
   for (iVar4 = 0x3f; iVar4 != 0; iVar4 = iVar4 + -1) {
    *puVar1 = *(undefined1 *)puVar3;
    puVar1 = puVar1 + 1;
    puVar3 = (undefined4 *)((int)puVar3 + 1);
   }
   DAT_00000ccc = 1;
   DAT_00000daf = 0;
   sub_FFF3C0ED(0xa9);
  }
  uVar5 = 0;
 }
 else if (param_1 != '\0') {
  sub_FFF10FAE(3,'\x01',0);
 }
 return uVar5;
}

/* @@ 0xFFF51217 sub_FFF51217 | 152B | ghidra | callers(3): sub_FFF4B9FF, sub_FFF4C433, sub_FFF53336 */
void sub_FFF51217(undefined1 *param_1,undefined1 *param_2,undefined *param_3,undefined1 param_4)
{
 undefined1 *puVar1;
 byte bVar3;
 uint uVar2;
 int iVar4;
 DAT_00000cc6 = 900;
 DAT_00000cc8 = 0;
 DAT_00000db0 = param_4;
 sub_FFF5906F(&DAT_00000d70);
 puVar1 = &DAT_00000d92;
 bVar3 = 0xff;
 for (iVar4 = 8; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = *param_1;
  puVar1 = puVar1 + 1;
  param_1 = param_1 + 1;
 }
 puVar1 = &DAT_00000d9a;
 for (iVar4 = 8; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = *param_2;
  puVar1 = puVar1 + 1;
  param_2 = param_2 + 1;
 }
 DAT_00000d70 = param_3;
 if (param_3 != (undefined *)0x0) {
  bVar3 = sub_FFF591D5(param_3);
 }
 DAT_00000d74 = sub_FFF29C1E(bVar3);
 uVar2 = sub_FFF29C5B(bVar3);
 DAT_00000d78 = DAT_00000d78 & 0x3f | (byte)((uVar2 & 3) << 6);
 sub_FFF50945(&DAT_00000d04,(uint)DAT_00000dac);
 sub_FFF5906F((undefined4 *)&DAT_0000eaad);
 DAT_00000ccc = 1;
 DAT_00000daf = 0;
 sub_FFF3C0ED(0xa9);
 return;
}

/* @@ 0xFFF512AF sub_FFF512AF | 36B | ghidra | callers(1): sub_FFF389C1 */
void sub_FFF512AF(void)
{
 undefined1 *puVar1;
 undefined4 *puVar2;
 int iVar3;
 DAT_00000ccc = 0;
 sub_FFF521EF();
 puVar1 = &DAT_0000eaad;
 puVar2 = &DAT_00000d70;
 for (iVar3 = 0x3f; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *(undefined1 *)puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = (undefined4 *)((int)puVar2 + 1);
 }
 sub_FFF3C0ED(0xa9);
 return;
}

/* @@ 0xFFF512D3 sub_FFF512D3 | 36B | ghidra | callers(7): sub_FFF50A7E, sub_FFF50AA5, sub_FFF50ACC, sub_FFF50BFB, sub_FFF521EF | strings:          */
bool sub_FFF512D3(char param_1)
{
 char *pcVar1;
 int iVar2;
 if (param_1 == '\0') {
  pcVar1 = &DAT_00000d92;
 }
 else {
  pcVar1 = &DAT_00000d9a;
 }
 iVar2 = sub_FFF7B5FB(pcVar1,"        ",8);
 return iVar2 == 0;
}

/* @@ 0xFFF512F7 sub_FFF512F7 | 25B | ghidra | callers(1): sub_FFF3B899 */
bool sub_FFF512F7(void)
{
 bool bVar1;
 DAT_00000cce = DAT_00000cc6;
 sub_FFF51D49();
 sub_FFF14587('\x01');
 bVar1 = sub_FFF4C9CA('\0');
 return bVar1;
}

/* @@ 0xFFF51310 sub_FFF51310 | 18B | ghidra | callers(0):  */
void sub_FFF51310(undefined1 param_1)
{
 DAT_00000db0 = param_1;
 sub_FFF51DE2();
 sub_FFF28759('\0');
 return;
}

/* @@ 0xFFF51322 sub_FFF51322 | 25B | ghidra | callers(1): sub_FFF1E125 */
bool sub_FFF51322(void)
{
 int iVar1;
 iVar1 = sub_FFF7B5FB(&DAT_0000eaad,(char *)&DAT_00000d70,0x3f);
 return iVar1 != 0;
}

/* @@ 0xFFF5133B sub_FFF5133B | 132B | ghidra | callers(1): sub_FFF38A96 */
void sub_FFF5133B(void)
{
 char cVar1;
 if (DAT_0000c0d9 == 0xb2) {
  cVar1 = '\x01';
 }
 else {
  if (DAT_0000c0d9 != 0xb3) {
   return;
  }
  cVar1 = '\0';
 }
 sub_FFF16CF0(cVar1);
 return;
}

/* @@ 0xFFF51355 sub_FFF51355 | 49B | ghidra | callers(1): sub_FFF38AAF */
void sub_FFF51355(void)
{
 DAT_000036b0 = 0x7fff;
 sub_FFF517F9(0x7fff);
 return;
}

/* @@ 0xFFF51364 sub_FFF51364 | 14B | ghidra | callers(1): sub_FFF4DDEF */
bool sub_FFF51364(void)
{
 return DAT_0000eaec != '\0';
}

/* @@ 0xFFF51372 sub_FFF51372 | 10B | ghidra | callers(2): sub_FFF389C8, sub_FFF38A6B */
void sub_FFF51372(void)
{
 sub_FFF10FAE(0xe,'\x01',0);
 return;
}

/* @@ 0xFFF5137C sub_FFF5137C | 61B | ghidra | callers(1): sub_FFF28C7C */
void sub_FFF5137C(void)
{
 undefined4 uVar1;
 undefined4 local_8;
 if ((DAT_0000c0d9 == 0xa9) && (DAT_0000eaec != '\0')) {
  uVar1 = sub_FFF4F96C();
  local_8._0_1_ = (char)((uint)uVar1 >> 0x18);
  if (local_8._0_1_ != '\0') {
   local_8 = uVar1;
   if (DAT_0000eaec == '\x01') {
    sub_FFF50C65((char *)&local_8);
   }
   else {
    sub_FFF50B24((char *)&local_8);
   }
   DAT_0000eaec = '\0';
  }
 }
 return;
}

/* @@ 0xFFF513B9 sub_FFF513B9 | 8B | ghidra | callers(2): sub_FFF37B36, sub_FFF510FC */
undefined4 sub_FFF513B9(void)
{
 undefined4 uVar1;
 if ((((DAT_0000c0d9 == 0x87) || (DAT_0000c0d9 == 0x98)) || (DAT_0000c0d9 == 0x9d)) ||
  (DAT_0000c0d9 == 0xa6)) {
  uVar1 = 1;
 }
 else if (DAT_0000c0d9 == 0x8e) {
  uVar1 = 2;
 }
 else if (((DAT_0000c0d9 == 0x91) || (DAT_0000c0d9 == 0x92)) ||
     ((DAT_0000c0d9 == 0x93 || (DAT_0000c0d9 == 0x94)))) {
  uVar1 = 4;
 }
 else if (DAT_0000c0d9 == 0x95) {
  uVar1 = 5;
 }
 else if (DAT_0000c0d9 == 0xa4) {
  uVar1 = 3;
 }
 else if (DAT_0000c0d9 == 0xa9) {
  uVar1 = 6;
 }
 else if (DAT_0000c0d9 == 0xae) {
  uVar1 = 7;
 }
 else if (DAT_0000c0d9 == 0xaf) {
  uVar1 = 8;
 }
 else if (DAT_0000c0d9 == 0xb0) {
  uVar1 = 9;
 }
 else if (DAT_0000c0d9 == 0xb1) {
  uVar1 = 10;
 }
 else if (DAT_0000c0d9 == 0xb2) {
  uVar1 = 0xd;
 }
 else if (DAT_0000c0d9 == 0xb3) {
  uVar1 = 0xf;
 }
 else if (DAT_0000c0d9 == 0xb4) {
  uVar1 = 0x11;
 }
 else if (DAT_0000c0d9 == 0xb5) {
  uVar1 = 0x12;
 }
 else {
  uVar1 = 0;
 }
 return uVar1;
}

/* @@ 0xFFF513C1 sub_FFF513C1 | 161B | ghidra | callers(1): sub_FFF3BF6F */
undefined4 sub_FFF513C1(short param_1)
{
 undefined4 uVar1;
 if ((((param_1 == 0x87) || (param_1 == 0x98)) || (param_1 == 0x9d)) || (param_1 == 0xa6)) {
  uVar1 = 1;
 }
 else if (param_1 == 0x8e) {
  uVar1 = 2;
 }
 else if (((param_1 == 0x91) || (param_1 == 0x92)) || ((param_1 == 0x93 || (param_1 == 0x94)))) {
  uVar1 = 4;
 }
 else if (param_1 == 0x95) {
  uVar1 = 5;
 }
 else if (param_1 == 0xa4) {
  uVar1 = 3;
 }
 else if (param_1 == 0xa9) {
  uVar1 = 6;
 }
 else if (param_1 == 0xae) {
  uVar1 = 7;
 }
 else if (param_1 == 0xaf) {
  uVar1 = 8;
 }
 else if (param_1 == 0xb0) {
  uVar1 = 9;
 }
 else if (param_1 == 0xb1) {
  uVar1 = 10;
 }
 else if (param_1 == 0xb2) {
  uVar1 = 0xd;
 }
 else if (param_1 == 0xb3) {
  uVar1 = 0xf;
 }
 else if (param_1 == 0xb4) {
  uVar1 = 0x11;
 }
 else if (param_1 == 0xb5) {
  uVar1 = 0x12;
 }
 else {
  uVar1 = 0;
 }
 return uVar1;
}

/* @@ 0xFFF51462 sub_FFF51462 | 10B | ghidra | callers(3): sub_FFF341FC, sub_FFF3B96C, sub_FFF510FC */
undefined1 sub_FFF51462(void)
{
 return DAT_00000db0;
}

/* @@ 0xFFF5146C sub_FFF5146C | 9B | ghidra | callers(7): sub_FFF31820, sub_FFF341FC, sub_FFF3B52D, sub_FFF3B71C, sub_FFF3B7D1 */
undefined1 sub_FFF5146C(void)
{
 return DAT_00000cc4;
}

/* @@ 0xFFF51475 sub_FFF51475 | 9B | ghidra | callers(4): sub_FFF3B52D, sub_FFF3B71C, sub_FFF3B7D1, sub_FFF3B8C3 */
undefined1 sub_FFF51475(void)
{
 return DAT_00000cd0;
}

/* @@ 0xFFF5147E sub_FFF5147E | 9B | ghidra | callers(2): sub_FFF3B6A6, sub_FFF3B899 */
undefined2 sub_FFF5147E(void)
{
 return DAT_00000cc6;
}

/* @@ 0xFFF51487 sub_FFF51487 | 24B | ghidra | callers(4): sub_FFF341FC, sub_FFF34832, sub_FFF3484C, sub_FFF52546 */
void sub_FFF51487(uint param_1)
{
 DAT_00000cc6 = *(short *)((param_1 & 0xff) * 2 + 0xd68) - DAT_00000cc8;
 return;
}

/* @@ 0xFFF5149F sub_FFF5149F | 9B | ghidra | callers(3): sub_FFF2B535, sub_FFF2B8AD, sub_FFF3B6A6 */
undefined2 sub_FFF5149F(void)
{
 return DAT_00000cd2;
}

/* @@ 0xFFF514A8 sub_FFF514A8 | 6B | ghidra | callers(1): sub_FFF341FC */
void sub_FFF514A8(undefined1 *param_1,uint param_2)
{
 sub_FFF58EA6(param_1,param_2 & 0xffff);
 return;
}

/* @@ 0xFFF514AE sub_FFF514AE | 9B | ghidra | callers(1): sub_FFF2B535 */
undefined1 sub_FFF514AE(void)
{
 return DAT_00000ccc;
}

/* @@ 0xFFF514B7 sub_FFF514B7 | 10B | ghidra | callers(1): sub_FFF2B535 */
undefined1 sub_FFF514B7(void)
{
 return DAT_00000d79;
}

/* @@ 0xFFF514C1 sub_FFF514C1 | 16B | ghidra | callers(1): sub_FFF2B535 */
uint sub_FFF514C1(void)
{
 return (DAT_00000d78 & 0xf) >> 2;
}

/* @@ 0xFFF514D1 sub_FFF514D1 | 32B | ghidra | callers(1): sub_FFF3B9DA */
void sub_FFF514D1(void)
{
 uint3 in_stack_fffffff9;
 sub_FFF15617(4,0,&DAT_00000d7a,0x10,(uint)in_stack_fffffff9,sub_FFF52222);
 return;
}

/* @@ 0xFFF514F1 sub_FFF514F1 | 31B | ghidra | callers(1): sub_FFF3B9DE */
void sub_FFF514F1(void)
{
 uint3 in_stack_fffffff9;
 sub_FFF15617(5,0,&DAT_00000d8a,8,(uint)in_stack_fffffff9,sub_FFF5223B);
 return;
}

/* @@ 0xFFF51510 sub_FFF51510 | 31B | ghidra | callers(1): sub_FFF3B9E2 */
void sub_FFF51510(void)
{
 undefined3 in_stack_fffffff9;
 sub_FFF15617(6,0,&DAT_00000d92,8,CONCAT13(3,in_stack_fffffff9),sub_FFF52253);
 return;
}

/* @@ 0xFFF5152F sub_FFF5152F | 31B | ghidra | callers(1): sub_FFF3B9E6 */
void sub_FFF5152F(void)
{
 undefined3 in_stack_fffffff9;
 sub_FFF15617(7,0,&DAT_00000d9a,8,CONCAT13(3,in_stack_fffffff9),sub_FFF5229A);
 return;
}

/* @@ 0xFFF5154E sub_FFF5154E | 66B | ghidra | callers(0):  */
undefined4 sub_FFF5154E(byte *param_1,undefined4 param_2,undefined4 param_3,undefined1 *param_4)
{
 bool bVar1;
 undefined4 uVar2;
 undefined *local_c;
 *param_4 = 4;
 uVar2 = 0;
 if ((((*param_1 != 0x20) && (1 < *param_1)) ||
   (sub_FFF2DCFC((uint *)&local_c,(char *)param_1,'\x01'),
   local_c == (undefined *)((int)&vec_Reset + 3))) ||
  ((local_c != (undefined *)0x0 && (bVar1 = sub_FFF591FD(local_c), !bVar1)))) {
  uVar2 = 1;
  *param_4 = 2;
 }
 return uVar2;
}

/* @@ 0xFFF51590 sub_FFF51590 | 132B | ghidra | callers(0):  */
undefined4 sub_FFF51590(char *param_1)
{
 byte bVar2;
 byte bVar3;
 uint uVar1;
 undefined *local_10;
 sub_FFF2DCFC((uint *)&local_10,param_1,'\x01');
 bVar3 = 0xff;
 bVar2 = 0xff;
 if (DAT_00000d70 != (undefined *)0x0) {
  bVar2 = sub_FFF591D5(DAT_00000d70);
 }
 if (local_10 != (undefined *)0x0) {
  bVar3 = sub_FFF591D5(local_10);
 }
 if (local_10 == (undefined *)0x0) {
  DAT_00000d74 = (undefined *)0x0;
  DAT_00000d78 = DAT_00000d78 & 0x3f;
 }
 else {
  if (bVar2 == bVar3) {
   DAT_00000d70 = local_10;
   return 1;
  }
  DAT_00000d74 = sub_FFF29C1E(bVar3);
  uVar1 = sub_FFF29C5B(bVar3);
  DAT_00000d78 = DAT_00000d78 & 0x3f | (byte)((uVar1 & 3) << 6);
 }
 DAT_0000d92d = DAT_00000d78 >> 6;
 DAT_00000d70 = local_10;
 return 1;
}

/* @@ 0xFFF51614 sub_FFF51614 | 108B | ghidra | callers(1): sub_FFF3B9EA */
void sub_FFF51614(void)
{
 char *pcVar1;
 int iVar2;
 undefined2 in_stack_ffffffe6;
 uint in_stack_fffffff0;
 char local_c [12];
 pcVar1 = local_c;
 if (DAT_00000d70 == 0) {
  for (iVar2 = 10; iVar2 != 0; iVar2 = iVar2 + -1) {
   *pcVar1 = 0x20;
   pcVar1 = pcVar1 + 1;
  }
 }
 else {
  in_stack_fffffff0 = 0xfff5163c;
  sub_FFF2DCFC((uint *)&DAT_00000d70,local_c,'\0');
  if (((local_c[0] == '\0') && (local_c[0] = ' ', local_c[1] == '\0')) &&
   (local_c[1] = ' ', local_c[2] == '\0')) {
   local_c[2] = ' ';
  }
 }
 sub_FFF1565A(8,0,local_c,(undefined1 *)0x0,CONCAT22(0xa03,in_stack_ffffffe6),sub_FFF5154E,
       sub_FFF51590,in_stack_fffffff0 & 0xffffff);
 return;
}

/* @@ 0xFFF51680 sub_FFF51680 | 58B | ghidra | callers(0):  */
bool sub_FFF51680(char *param_1,undefined4 param_2,undefined4 param_3,undefined1 *param_4)
{
 byte bVar2;
 uint uVar1;
 uint local_c;
 *param_4 = 4;
 sub_FFF2DC36(&local_c,param_1,'\x01');
 bVar2 = sub_FFF591D5(DAT_00000d70);
 uVar1 = sub_FFF3F409(2 < bVar2);
 if (uVar1 < local_c) {
  *param_4 = 2;
 }
 return uVar1 < local_c;
}

/* @@ 0xFFF516BA sub_FFF516BA | 25B | ghidra | callers(0):  */
undefined4 sub_FFF516BA(char *param_1)
{
 uint local_4;
 sub_FFF2DC36(&local_4,param_1,'\x01');
 DAT_00000d74 = local_4;
 return 1;
}

/* @@ 0xFFF516D3 sub_FFF516D3 | 66B | ghidra | callers(1): sub_FFF3B9EE */
void sub_FFF516D3(void)
{
 undefined2 in_stack_ffffffea;
 uint uVar1;
 char local_8 [8];
 uVar1 = 0xfff516e3;
 sub_FFF2DC36(&DAT_00000d74,local_8,'\0');
 if (local_8[0] == '\0') {
  local_8[0] = ' ';
 }
 sub_FFF1565A(9,0,local_8,(undefined1 *)0x0,CONCAT22(0x605,in_stack_ffffffea),sub_FFF51680,
       sub_FFF516BA,uVar1 & 0xffffff);
 return;
}

/* @@ 0xFFF51715 sub_FFF51715 | 42B | ghidra | callers(0):  */
undefined4 sub_FFF51715(byte *param_1,undefined4 param_2,undefined3 param_3)
{
 undefined3 in_stack_fffffff5;
 char local_8;
 undefined3 uStack_7;
 undefined4 local_4;
 _local_8 = CONCAT13((char)param_3,param_3);
 sub_FFF2DAAE('\0',(ushort *)&local_4,param_1,&local_8,CONCAT13(1,in_stack_fffffff5));
 DAT_00000da2 = local_4;
 return 1;
}

/* @@ 0xFFF5173F sub_FFF5173F | 72B | ghidra | callers(1): sub_FFF3B9F2 */
void sub_FFF5173F(void)
{
 undefined2 in_stack_ffffffe6;
 uint3 in_stack_fffffff1;
 uint uVar1;
 char local_c [4];
 byte abStack_8 [8];
 uVar1 = (uint)in_stack_fffffff1;
 sub_FFF2DAAE('\0',(ushort *)&DAT_00000da2,abStack_8,local_c,uVar1);
 sub_FFF1565A(10,DAT_0000c34d,abStack_8,(undefined1 *)0x0,CONCAT22(0x606,in_stack_ffffffe6),
       sub_FFF2DD58,sub_FFF51715,CONCAT13(local_c[0],(int3)uVar1));
 return;
}

/* @@ 0xFFF51787 sub_FFF51787 | 42B | ghidra | callers(0):  */
undefined4 sub_FFF51787(byte *param_1,undefined4 param_2,undefined3 param_3)
{
 undefined3 in_stack_fffffff5;
 char local_8;
 undefined3 uStack_7;
 undefined4 local_4;
 _local_8 = CONCAT13((char)param_3,param_3);
 sub_FFF2DAAE('\x01',(ushort *)&local_4,param_1,&local_8,CONCAT13(1,in_stack_fffffff5));
 DAT_00000da6 = local_4;
 return 1;
}

/* @@ 0xFFF517B1 sub_FFF517B1 | 72B | ghidra | callers(1): sub_FFF3B9F6 */
void sub_FFF517B1(void)
{
 undefined2 in_stack_ffffffe6;
 uint3 in_stack_fffffff1;
 uint uVar1;
 char local_c [4];
 byte abStack_8 [8];
 uVar1 = (uint)in_stack_fffffff1;
 sub_FFF2DAAE('\x01',(ushort *)&DAT_00000da6,abStack_8,local_c,uVar1);
 sub_FFF1565A(0xb,DAT_0000c34d,abStack_8,(undefined1 *)0x0,CONCAT22(0x707,in_stack_ffffffe6),
       sub_FFF2DDAA,sub_FFF51787,CONCAT13(local_c[0],(int3)uVar1));
 return;
}

/* @@ 0xFFF517F9 sub_FFF517F9 | 34B | ghidra | callers(0):  */
void sub_FFF517F9(short param_1)
{
 if (param_1 == 0x7fff) {
  DAT_00000daa = 0x7fff;
  return;
 }
 DAT_00000daa = param_1 * 5;
 return;
}

/* @@ 0xFFF5181B sub_FFF5181B | 10B | ghidra | callers(0):  */
void sub_FFF5181B(undefined1 param_1)
{
 DAT_00000dac = param_1;
 return;
}

/* @@ 0xFFF51825 sub_FFF51825 | 10B | ghidra | callers(0):  */
void sub_FFF51825(undefined1 param_1)
{
 DAT_00000d79 = param_1;
 return;
}

/* @@ 0xFFF5182F sub_FFF5182F | 22B | ghidra | callers(0):  */
void sub_FFF5182F(char param_1)
{
 DAT_00000d78 = DAT_00000d78 & 0x3f | param_1 << 6;
 return;
}

/* @@ 0xFFF51845 sub_FFF51845 | 23B | ghidra | callers(0):  */
void sub_FFF51845(byte param_1)
{
 DAT_00000d78 = DAT_00000d78 & 0xf3 | (param_1 & 3) << 2;
 return;
}

/* @@ 0xFFF5185C sub_FFF5185C | 97B | ghidra | callers(1): sub_FFF51A56 */
void sub_FFF5185C(void)
{
 uint uVar1;
 short sVar3;
 int iVar2;
 undefined1 *puVar4;
 undefined1 *puVar5;
 short *psVar6;
 int iVar7;
 int iVar8;
 iVar8 = 4;
 iVar7 = 0;
 psVar6 = &DAT_00000d68;
 puVar5 = (undefined1 *)0xd44;
 puVar4 = &DAT_00000cd4;
 do {
  if (*psVar6 != 0xff) {
   uVar1 = (uint)(byte)*(undefined2 *)(iVar7 + 0xd68);
   sub_FFF50945(puVar4,uVar1);
   sVar3 = sub_FFF58F90(uVar1);
   if (sVar3 == 0) {
    *puVar5 = 1;
   }
   else {
    iVar2 = sub_FFF4D0F5(uVar1,'\x01');
    *puVar5 = iVar2 != 0xffff;
   }
  }
  puVar5 = puVar5 + 1;
  psVar6 = psVar6 + 1;
  iVar7 = iVar7 + 2;
  puVar4 = puVar4 + 0x10;
  iVar8 = iVar8 + -1;
 } while (iVar8 != 0);
 return;
}

/* @@ 0xFFF518BD sub_FFF518BD | 110B | ghidra | callers(3): sub_FFF50991, sub_FFF50D34, sub_FFF50E1C */
uint sub_FFF518BD(void)
{
 byte bVar3;
 uint uVar1;
 bool bVar4;
 int iVar2;
 uint uVar5;
 char local_c;
 ushort uStack_a;
 if (DAT_00000db0 == '\x01') {
  bVar3 = sub_FFF4D0DD();
  uVar1 = (uint)bVar3;
 }
 else {
  if (DAT_00000db0 != '\x02') {
   if (DAT_00000db0 != '\x03') {
    uVar1 = 0;
    goto LAB_fff51926;
   }
   uVar1 = sub_FFF4F9DB();
   local_c = (char)(uVar1 >> 0x18);
   if (local_c == '\x02') {
    uStack_a = (ushort)uVar1;
    bVar4 = sub_FFF58D65(uVar1 & 0xffff);
    if (bVar4) {
     uVar1 = sub_FFF58F53(uStack_a);
     goto LAB_fff51902;
    }
   }
   uVar1 = 0;
   uVar5 = 0;
   do {
    iVar2 = sub_FFF4D22C(uVar5);
    if (iVar2 != 0xffff) {
     uVar1 = uVar5;
     break;
    }
    uVar5 = uVar5 + 1 & 0xff;
   } while (uVar5 < 0x19);
   goto LAB_fff51926;
  }
  uVar1 = sub_FFF4D1EF('\x01');
 }
LAB_fff51902:
LAB_fff51926:
 return uVar1 & 0xff;
}

/* @@ 0xFFF5192B sub_FFF5192B | 93B | ghidra | callers(4): sub_FFF509AB, sub_FFF50D34, sub_FFF50E1C, sub_FFF51A23 */
void sub_FFF5192B(int param_1,uint param_2)
{
 int iVar1;
 uint uVar2;
 uint uVar3;
 uint uVar4;
 uVar2 = 0;
 do {
  uVar3 = 0;
  uVar4 = 0;
  do {
   uVar2 = uVar2 & 0xff;
   if (uVar2 < 0x19) {
    if (DAT_00000db0 != '\x01') {
     if ((DAT_00000db0 == '\x02') || (DAT_00000db0 == '\x03')) {
      iVar1 = sub_FFF4D22C(uVar2);
      goto LAB_fff5196a;
     }
LAB_fff51970:
     *(short *)(param_1 + uVar3 * 2) = (short)uVar2;
     goto LAB_fff51973;
    }
    iVar1 = sub_FFF4D0F5(uVar2,'\0');
LAB_fff5196a:
    if (iVar1 != 0xffff) goto LAB_fff51970;
   }
   else {
    *(undefined2 *)(param_1 + uVar3 * 2) = 0xff;
LAB_fff51973:
    uVar3 = uVar3 + 1 & 0xff;
    uVar4 = uVar3;
   }
   uVar2 = uVar2 + 1;
  } while (uVar4 < 4);
  uVar2 = uVar2 & 0xff;
  if ((param_2 & 0xff) < uVar2) {
   return;
  }
 } while( true );
}

/* @@ 0xFFF51988 sub_FFF51988 | 77B | ghidra | callers(4): sub_FFF3B52D, sub_FFF3B71C, sub_FFF3B7D1, sub_FFF3B8C3 */
char sub_FFF51988(byte param_1)
{
 int iVar1;
 char cVar2;
 bool bVar3;
 cVar2 = '\0';
 do {
  if (DAT_00000db0 == '\x01') {
   iVar1 = sub_FFF4D0F5((uint)param_1,'\0');
joined_r0xfff519a8:
   if (iVar1 != 0xffff) goto LAB_fff519bf;
  }
  else {
   if ((DAT_00000db0 == '\x02') || (DAT_00000db0 == '\x03')) {
    iVar1 = sub_FFF4D22C((uint)param_1);
    goto joined_r0xfff519a8;
   }
LAB_fff519bf:
   cVar2 = cVar2 + '\x01';
  }
  bVar3 = param_1 == 0;
  param_1 = param_1 - 1;
  if (bVar3) {
   if (cVar2 == '\0') {
    cVar2 = '\0';
   }
   else {
    cVar2 = cVar2 + -1;
   }
   return cVar2;
  }
 } while( true );
}

/* @@ 0xFFF519D5 sub_FFF519D5 | 78B | ghidra | callers(1): sub_FFF509AB */
byte sub_FFF519D5(char param_1)
{
 byte bVar1;
 int iVar2;
 byte bVar3;
 char cVar4;
 cVar4 = param_1 + '\x01';
 bVar1 = 0;
 do {
  bVar3 = bVar1;
  if (DAT_00000db0 == '\x01') {
   iVar2 = sub_FFF4D0F5((uint)bVar3,'\0');
joined_r0xfff519f6:
   if (iVar2 != 0xffff) goto LAB_fff51a0d;
  }
  else {
   if ((DAT_00000db0 == '\x02') || (DAT_00000db0 == '\x03')) {
    iVar2 = sub_FFF4D22C((uint)bVar3);
    goto joined_r0xfff519f6;
   }
LAB_fff51a0d:
   cVar4 = cVar4 + -1;
  }
  bVar1 = bVar3 + 1;
  if (cVar4 == '\0') {
   if ((byte)(bVar3 + 1) == 0) {
    bVar3 = 0;
   }
   return bVar3;
  }
 } while( true );
}

/* @@ 0xFFF51A23 sub_FFF51A23 | 51B | ghidra | callers(5): sub_FFF3B71C, sub_FFF3B7D1, sub_FFF50991, sub_FFF50D34, sub_FFF50E1C */
void sub_FFF51A23(void)
{
 int iVar1;
 undefined1 *puVar2;
 undefined1 *puVar3;
 int iVar4;
 undefined4 *puVar5;
 undefined1 *puVar6;
 char *pcVar7;
 undefined2 *puVar8;
 undefined2 *puVar9;
 undefined1 *puVar10;
 if (DAT_00000db0 == '\x01') {
  iVar1 = sub_FFF4D0E7('\0');
  DAT_00000cd0 = (undefined1)iVar1;
 }
 else if ((DAT_00000db0 == '\x02') || (DAT_00000db0 == '\x03')) {
  iVar1 = sub_FFF4D226();
  DAT_00000cd0 = (undefined1)iVar1;
 }
 else {
  DAT_00000cd0 = 0x19;
 }
 sub_FFF5192B(0xd68,(uint)DAT_00000cc4);
 sub_FFF5185C();
 iVar1 = 4;
 puVar8 = &DAT_000008fc;
 puVar9 = &DAT_00000d68;
 pcVar7 = (char *)0xd44;
 puVar5 = &DAT_00000964;
 puVar6 = &DAT_00000cd4;
 puVar10 = &DAT_00000904;
 do {
  *puVar8 = *puVar9;
  puVar2 = puVar10;
  puVar3 = puVar6;
  for (iVar4 = 0x10; iVar4 != 0; iVar4 = iVar4 + -1) {
   *puVar2 = *puVar3;
   puVar2 = puVar2 + 1;
   puVar3 = puVar3 + 1;
  }
  if (((DAT_00000db0 == '\x02') || (DAT_00000db0 == '\x03')) || (*pcVar7 != '\0')) {
   *(undefined1 *)puVar5 = 0;
  }
  else {
   *(undefined1 *)puVar5 = 1;
  }
  puVar5 = (undefined4 *)((int)puVar5 + 1);
  pcVar7 = pcVar7 + 1;
  puVar9 = puVar9 + 1;
  puVar8 = puVar8 + 1;
  puVar10 = puVar10 + 0x10;
  puVar6 = puVar6 + 0x10;
  iVar1 = iVar1 + -1;
 } while (iVar1 != 0);
 return;
}

/* @@ 0xFFF51A56 sub_FFF51A56 | 103B | ghidra | callers(2): sub_FFF509AB, sub_FFF50F43 */
void sub_FFF51A56(void)
{
 undefined1 *puVar1;
 undefined1 *puVar2;
 int iVar3;
 undefined4 *puVar4;
 undefined1 *puVar5;
 char *pcVar6;
 undefined2 *puVar7;
 undefined2 *puVar8;
 undefined1 *puVar9;
 int iVar10;
 sub_FFF5185C();
 iVar10 = 4;
 puVar7 = &DAT_000008fc;
 puVar8 = &DAT_00000d68;
 pcVar6 = (char *)0xd44;
 puVar4 = &DAT_00000964;
 puVar5 = &DAT_00000cd4;
 puVar9 = &DAT_00000904;
 do {
  *puVar7 = *puVar8;
  puVar1 = puVar9;
  puVar2 = puVar5;
  for (iVar3 = 0x10; iVar3 != 0; iVar3 = iVar3 + -1) {
   *puVar1 = *puVar2;
   puVar1 = puVar1 + 1;
   puVar2 = puVar2 + 1;
  }
  if (((DAT_00000db0 == '\x02') || (DAT_00000db0 == '\x03')) || (*pcVar6 != '\0')) {
   *(undefined1 *)puVar4 = 0;
  }
  else {
   *(undefined1 *)puVar4 = 1;
  }
  puVar4 = (undefined4 *)((int)puVar4 + 1);
  pcVar6 = pcVar6 + 1;
  puVar8 = puVar8 + 1;
  puVar7 = puVar7 + 1;
  puVar9 = puVar9 + 0x10;
  puVar5 = puVar5 + 0x10;
  iVar10 = iVar10 + -1;
 } while (iVar10 != 0);
 return;
}

/* @@ 0xFFF51ABD sub_FFF51ABD | 107B | ghidra | callers(1): sub_FFF51D49 */
void sub_FFF51ABD(void)
{
 undefined4 uVar1;
 bool bVar2;
 undefined4 *puVar3;
 ushort *puVar4;
 int iVar5;
 int iVar6;
 undefined1 *puVar7;
 int iVar8;
 int iVar9;
 iVar9 = 4;
 iVar6 = 0xd44;
 puVar4 = &DAT_00000d68;
 puVar3 = (undefined4 *)&DAT_00000d34;
 iVar5 = 0xd48;
 puVar7 = &DAT_00000d14;
 iVar8 = 0xcd4;
 do {
  if (*puVar4 != 0xffff) {
   sub_FFF58E4E(iVar8,(uint)*puVar4);
   sub_FFF58EA6(puVar7,(uint)*puVar4);
   sub_FFF58E7A(iVar5,*puVar4);
   uVar1 = sub_FFF58DD4((uint)*puVar4);
   *puVar3 = uVar1;
   bVar2 = sub_FFF58C82((uint)*puVar4);
   *(bool *)iVar6 = bVar2;
  }
  iVar8 = iVar8 + 0x10;
  puVar7 = puVar7 + 8;
  iVar5 = iVar5 + 8;
  puVar3 = puVar3 + 1;
  puVar4 = puVar4 + 1;
  iVar6 = iVar6 + 1;
  iVar9 = iVar9 + -1;
 } while (iVar9 != 0);
 return;
}

/* @@ 0xFFF51B28 sub_FFF51B28 | 128B | ghidra | callers(1): sub_FFF51CB3 */
uint sub_FFF51B28(int param_1)
{
 byte bVar1;
 byte bVar5;
 ushort uVar4;
 uint uVar2;
 uint uVar3;
 bool bVar6;
 char local_10;
 ushort uStack_e;
 bVar1 = DAT_00000cc4;
 if (DAT_00000db0 == '\x01') {
  bVar5 = sub_FFF4D0DD();
  if (bVar1 == bVar5) {
   uVar4 = sub_FFF4D115();
   uVar2 = (uint)uVar4;
  }
  else {
   uVar2 = sub_FFF4D0F5((uint)DAT_00000cc4,'\0');
  }
 }
 else {
  if (DAT_00000db0 == '\x02') {
   uVar2 = (uint)DAT_00000cc4;
   uVar3 = sub_FFF4D1EF('\0');
   if (uVar2 == uVar3) {
    uVar4 = sub_FFF4D23C('\x01');
    uVar2 = (uint)uVar4;
    goto LAB_fff51b9e;
   }
  }
  else {
   if (DAT_00000db0 != '\x03') {
    uVar2 = 0;
    goto LAB_fff51ba3;
   }
   uVar2 = sub_FFF4F9DB();
   local_10 = (char)(uVar2 >> 0x18);
   if (local_10 == '\x02') {
    uStack_e = (ushort)uVar2;
    uVar2 = uVar2 & 0xffff;
    bVar6 = sub_FFF58D65(uVar2);
    if ((bVar6) && (uVar3 = sub_FFF58F53(uStack_e), uVar3 == DAT_00000cc4)) goto LAB_fff51b9e;
   }
  }
  uVar2 = sub_FFF4D22C((uint)DAT_00000cc4);
 }
LAB_fff51b9e:
 uVar2 = uVar2 - param_1;
LAB_fff51ba3:
 return uVar2 & 0xffff;
}

/* @@ 0xFFF51BA8 sub_FFF51BA8 | 109B | ghidra | callers(3): sub_FFF509CB, sub_FFF50E1C, sub_FFF51CB3 */
void sub_FFF51BA8(int param_1,ushort param_2)
{
 uint uVar1;
 bool bVar2;
 uint uVar3;
 ushort uVar4;
 uint uVar5;
 uVar4 = 0;
 do {
  uVar3 = 0;
  uVar5 = 0;
  do {
   if (uVar4 < DAT_00000cca) {
    if (DAT_00000db0 != '\x01') {
     if ((DAT_00000db0 == '\x02') || (DAT_00000db0 == '\x03')) {
      bVar2 = sub_FFF4D283((uint)(ushort)(DAT_00000cc8 + uVar4));
      uVar1 = (uint)bVar2;
      goto LAB_fff51bf4;
     }
LAB_fff51bf8:
     *(ushort *)(param_1 + uVar3 * 2) = DAT_00000cc8 + uVar4;
     goto LAB_fff51c00;
    }
    uVar1 = sub_FFF4D11F((uint)(ushort)(DAT_00000cc8 + uVar4),'\0');
LAB_fff51bf4:
    if (uVar1 != 0) goto LAB_fff51bf8;
   }
   else {
    *(undefined2 *)(param_1 + uVar3 * 2) = 0xffff;
LAB_fff51c00:
    uVar3 = uVar3 + 1 & 0xffff;
    uVar5 = uVar3;
   }
   uVar4 = uVar4 + 1;
  } while (uVar5 < 4);
  if (param_2 < uVar4) {
   return;
  }
 } while( true );
}

/* @@ 0xFFF51C15 sub_FFF51C15 | 82B | ghidra | callers(2): sub_FFF3B6A6, sub_FFF3B899 */
short sub_FFF51C15(short param_1)
{
 int iVar1;
 bool bVar2;
 ushort uVar3;
 short sVar4;
 sVar4 = 0;
 uVar3 = DAT_00000cc8 + param_1;
 do {
  if (DAT_00000db0 == '\x01') {
   iVar1 = sub_FFF4D11F((uint)uVar3,'\0');
   if (iVar1 != 0) goto LAB_fff51c48;
  }
  else if (((DAT_00000db0 != '\x02') && (DAT_00000db0 != '\x03')) ||
      (bVar2 = sub_FFF4D283((uint)uVar3), bVar2)) {
LAB_fff51c48:
   sVar4 = sVar4 + 1;
  }
  bVar2 = uVar3 <= DAT_00000cc8;
  uVar3 = uVar3 - 1;
  if (bVar2) {
   if (sVar4 == 0) {
    sVar4 = 0;
   }
   else {
    sVar4 = sVar4 + -1;
   }
   return sVar4;
  }
 } while( true );
}

/* @@ 0xFFF51C67 sub_FFF51C67 | 76B | ghidra | callers(1): sub_FFF509CB */
short sub_FFF51C67(short param_1)
{
 int iVar1;
 bool bVar2;
 ushort uVar3;
 short sVar4;
 sVar4 = param_1 + 1;
 uVar3 = DAT_00000cc8;
 do {
  if (DAT_00000db0 == '\x01') {
   iVar1 = sub_FFF4D11F((uint)uVar3,'\0');
   if (iVar1 != 0) goto LAB_fff51c99;
  }
  else if (((DAT_00000db0 != '\x02') && (DAT_00000db0 != '\x03')) ||
      (bVar2 = sub_FFF4D283((uint)uVar3), bVar2)) {
LAB_fff51c99:
   sVar4 = sVar4 + -1;
  }
  uVar3 = uVar3 + 1;
  if (sVar4 == 0) {
   if ((ushort)(uVar3 - DAT_00000cc8) == 0) {
    sVar4 = 0;
   }
   else {
    sVar4 = (uVar3 - DAT_00000cc8) + -1;
   }
   return sVar4;
  }
 } while( true );
}

