/* @@ 0xFFF3D613 sub_FFF3D613 | 226B | ghidra | callers(1): sub_FFF3D6F5 */
void sub_FFF3D613(void)
{
 int iVar1;
 bool bVar2;
 bool bVar3;
 iVar1 = sub_FFF3DA5F();
 if ((((iVar1 != 0) && (DAT_0000d93c != '\0')) &&
   ((((DAT_0000e9e2 & 0x80) != 0 && (((DAT_0000e9e4 & 7) != 1 && ((DAT_0000e9e4 & 7) != 2)))) ||
   (DAT_00001ab8 == '\x01')))) && (DAT_000036b4 != '\0')) {
  DAT_000036b4 = '\0';
  DAT_0000d931._1_1_ = '\0';
  DAT_0000d933 = '\0';
  DAT_0000d93c = '\0';
  DAT_0000d93d = 0;
  DAT_000036dc = 0;
 }
 bVar3 = (DAT_0000e9e2 & 0x40) != 0;
 bVar2 = sub_FFF4498E();
 if (bVar2) {
  bVar3 = true;
 }
 else if (!bVar3) goto LAB_fff3d699;
 if (DAT_0000d92f == '\0') {
  DAT_0000da75 = 0x19;
 }
LAB_fff3d699:
 DAT_0000d92f = bVar3;
 sub_FFF3D58B();
 bVar3 = false;
 if (((char)DAT_0000d931 != '\0') && (99 < DAT_0000da57._0_1_)) {
  bVar3 = true;
  DAT_0000d93c = '\x01';
  DAT_0000d931._1_1_ = '\0';
 }
 if ((DAT_0000d933 != '\0') && (99 < DAT_0000da57._0_1_)) {
  bVar3 = true;
  DAT_0000d93d = 1;
  DAT_0000d933 = '\0';
 }
 if ((bVar3) && (bVar3 = sub_FFF3D47B(&DAT_0000d934,8), !bVar3)) {
  DAT_0000d93c = '\0';
  DAT_0000d93d = 0;
 }
 return;
}

/* @@ 0xFFF3D6F5 sub_FFF3D6F5 | 265B | ghidra | callers(3): sub_FFF1CD23, sub_FFF28C7C, sub_FFF28FBC */
void sub_FFF3D6F5(void)
{
 int iVar1;
 sub_FFF3D613();
 if ((DAT_000036de == '\0') && ((DAT_0000042e & 1) == 0)) {
  if ((DAT_000036b2 == '\0') && ((DAT_000036b3 == '\0' && (DAT_000036b4 == '\0')))) {
   if (DAT_000036e6 != '\0') {
    DAT_0000d93c = 0;
    DAT_0000d93d = 0;
    DAT_000036e6 = 0;
    return;
   }
   if (DAT_000036e3 != '\0') {
    sub_FFF3D0F0();
    return;
   }
  }
  else {
   if (DAT_000036dc == '\0') {
    DAT_000036dc = 1;
    DAT_0000da37._1_1_ = 0;
    DAT_000036d6 = sub_FFF3D7FE();
    return;
   }
   if (((int)(uint)DAT_000036d6 >> 2 & 0xffU) <= (uint)(byte)DAT_0000da37) {
    DAT_000036dc = 0;
    DAT_000036dd = sub_FFF3D89B(&DAT_000036b2);
    iVar1 = (int)DAT_000036dd;
    if ((iVar1 == 0x10) || (iVar1 == 0x3a)) {
     _DAT_000036b2 = _DAT_000036b2 & 0xff;
    }
    if (iVar1 == 0xc0) {
     DAT_0000d93f = 0;
     _DAT_000036b2 = _DAT_000036b2 & 0xff;
     return;
    }
    if (iVar1 == 0xff) {
     _DAT_000036b2 = _DAT_000036b2 & 0xff00;
     return;
    }
    if (iVar1 == 0xbf) {
     DAT_000036b4 = 0;
     _DAT_000036b2 = 0;
     DAT_000036e3 = 0;
     return;
    }
    if (iVar1 == 0xbe) {
     DAT_000036e5 = 1;
    }
    else {
     if (iVar1 != 0xc2) {
      sub_FFF3D940();
      return;
     }
     DAT_000036e4 = 1;
    }
    DAT_000036dc = 0;
    return;
   }
  }
 }
 else if ((DAT_000036de != '\0') && (0xb < (byte)DAT_0000da37)) {
  DAT_000036de = 0;
  return;
 }
 return;
}

/* @@ 0xFFF3D7FE sub_FFF3D7FE | 157B | ghidra | callers(1): sub_FFF3D6F5 */
short sub_FFF3D7FE(void)
{
 uint uVar1;
 short sVar2;
 sVar2 = 0;
 if (((((DAT_000036b2 != '\x01') && (DAT_000036b2 != '\x02')) && (DAT_000036b3 != '\x01')) &&
   ((DAT_000036b3 != '\x02' && (uVar1 = (uint)DAT_000036b4, uVar1 != 1)))) && (uVar1 != 2)) {
  if (DAT_000036e4 != '\0') {
   DAT_000036e4 = 0;
   return 0xa4;
  }
  if ((DAT_0000d93f == '\0') && (DAT_000036b2 != '\0')) {
   return *(short *)((int)&PTR_DAT_fff8cce8 + ((uint)DAT_000036e0 * 2 + (uint)DAT_000036e2) * 2);
  }
  if ((&DAT_000036b3)[uVar1] != -0x41) {
   if (DAT_000036e5 != '\0') {
    sVar2 = *(short *)(&DAT_fff8ccf0 + (uint)DAT_000036e2 * 2);
    DAT_000036e5 = '\0';
   }
   return sVar2 + *(short *)(&DAT_fff8ccf4 +
               ((uint)DAT_000036e1 * 4 + (uint)DAT_000036e0 * 2 + (uint)DAT_000036e2
               ) * 2);
  }
 }
 return 0x96;
}

/* @@ 0xFFF3D89B sub_FFF3D89B | 165B | ghidra | callers(1): sub_FFF3D6F5 */
char sub_FFF3D89B(char *param_1)
{
 uint uVar1;
 char cVar2;
 char cVar3;
 if ((DAT_0000d93d == '\0') && (DAT_0000d93c == '\0')) {
  if (DAT_000036b3 != 1) {
   if (DAT_000036e7 != '\0') {
    cVar3 = '\0';
    goto LAB_fff3d8db;
   }
   if (*param_1 == '\0') {
    if (DAT_000036b3 != 0) {
     cVar3 = '\0';
     goto LAB_fff3d8db;
    }
    goto LAB_fff3d8d9;
   }
   if (*param_1 != '\x01') {
    cVar3 = '\x04';
    goto LAB_fff3d8db;
   }
  }
  cVar3 = '\x01';
 }
 else {
LAB_fff3d8d9:
  cVar3 = '\x03';
 }
LAB_fff3d8db:
 if (cVar3 == '\0') {
  uVar1 = (uint)DAT_000036b3;
  DAT_000036b3 = DAT_000036b3 + 1;
  cVar2 = (&DAT_000036ce)[uVar1];
  DAT_000036e7 = '\x01';
  if (cVar2 == -1) {
   DAT_000036b3 = 0;
   DAT_000036e7 = '\0';
  }
 }
 else if (cVar3 == '\x01') {
  cVar2 = '\x10';
  DAT_000036b3 = 0;
  DAT_000036e3 = 0;
 }
 else if (cVar3 == '\x03') {
  cVar2 = (&DAT_000036b3)[DAT_000036b4];
  DAT_000036b4 = DAT_000036b4 + 1;
 }
 else {
  cVar2 = (&DAT_000036bc)[DAT_000036b2];
 }
 if (((*param_1 != '\0') && (cVar3 != '\0')) && (cVar3 != '\x03')) {
  *param_1 = *param_1 + '\x01';
 }
 return cVar2;
}

/* @@ 0xFFF3D940 sub_FFF3D940 | 46B | ghidra | callers(1): sub_FFF3D6F5 */
void sub_FFF3D940(void)
{
 DAT_000036e6 = 1;
 DAT_000036e2 = DAT_0000c3eb;
 DAT_000036e8 = 1;
 DAT_000036de = 1;
 DAT_0000da37._1_1_ = 0;
 DAT_0000d5ab = DAT_0000d5ab | 0x40;
 return;
}

/* @@ 0xFFF3D96E sub_FFF3D96E | 88B | ghidra | callers(1): sub_FFF1B771 */
void sub_FFF3D96E(void)
{
 undefined1 *puVar1;
 int iVar2;
 sub_FFF3DA0B();
 DAT_000036e8 = 0;
 DAT_000036de = 0;
 DAT_000036e4 = 0;
 DAT_000036e6 = 0;
 DAT_0000d92f = (DAT_0000e9e2 & 0x40) != 0;
 DAT_0000d930 = 0;
 DAT_0000d931 = 0;
 DAT_0000d933 = 0;
 puVar1 = &DAT_0000d934;
 for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 DAT_0000d93c = 0;
 DAT_0000d93d = 0;
 DAT_0000d93e = 0;
 DAT_0000d93f = 0;
 return;
}

/* @@ 0xFFF3D9C6 sub_FFF3D9C6 | 10B | ghidra | callers(7): sub_FFF21097, sub_FFF210C1, sub_FFF3E674, sub_FFF3EBF0, sub_FFF3EEC4 */
void sub_FFF3D9C6(void)
{
 bool bVar1;
 bVar1 = sub_FFF3E945();
 if (bVar1) {
  sub_FFF3D9D0();
  return;
 }
 return;
}

/* @@ 0xFFF3D9D0 sub_FFF3D9D0 | 14B | ghidra | callers(10): sub_FFF21A70, sub_FFF3D9C6, sub_FFF3E8D8, sub_FFF3EB9F, sub_FFF3EF15 */
void sub_FFF3D9D0(void)
{
 if (DAT_000036b2 == '\0') {
  return;
 }
 sub_FFF3DA0B();
 return;
}

/* @@ 0xFFF3D9DE sub_FFF3D9DE | 45B | ghidra | callers(4): sub_FFF1E125, sub_FFF21097, sub_FFF210C1, sub_FFF4184B */
bool sub_FFF3D9DE(void)
{
 bool bVar1;
 bool bVar2;
 bool bVar3;
 bVar1 = (char)DAT_0000d931 != '\0';
 if (bVar1) {
  DAT_0000d931._1_1_ = '\0';
 }
 bVar2 = DAT_0000d933 != '\0';
 if (bVar2) {
  DAT_0000d933 = '\0';
 }
 bVar3 = DAT_000036b4 != '\0';
 if (bVar3) {
  sub_FFF3DA0B();
 }
 return bVar3 || (bVar2 || bVar1);
}

/* @@ 0xFFF3DA0B sub_FFF3DA0B | 91B | ghidra | callers(10): sub_FFF08385, sub_FFF083D1, sub_FFF1CD23, sub_FFF28FBC, sub_FFF3D96E */
void sub_FFF3DA0B(void)
{
 _DAT_000036b2 = 0;
 DAT_000036e3 = 0;
 _DAT_000036e6 = 0;
 DAT_000036dc = 0;
 DAT_000036b4 = 0;
 DAT_0000d93f = 0;
 DAT_0000d931._1_1_ = 0;
 DAT_0000d933 = 0;
 DAT_0000d93c = 0;
 DAT_0000d93d = 0;
 sub_FFF138F1();
 return;
}

/* @@ 0xFFF3DA39 sub_FFF3DA39 | 2B | ghidra | callers(0):  */
void sub_FFF3DA39(void)
{
 sub_FFF3DA0B();
 return;
}

/* @@ 0xFFF3DA3B sub_FFF3DA3B | 22B | ghidra | callers(3): sub_FFF08385, sub_FFF083D1, sub_FFF3DBB2 */
undefined4 sub_FFF3DA3B(void)
{
 undefined4 uVar1;
 if ((DAT_000036b3 != '\0') || (uVar1 = 0, DAT_000036e3 != '\0')) {
  uVar1 = 1;
 }
 return uVar1;
}

/* @@ 0xFFF3DA51 sub_FFF3DA51 | 14B | ghidra | callers(4): sub_FFF08385, sub_FFF083D1, sub_FFF210C1, sub_FFF3DBB2 */
bool sub_FFF3DA51(void)
{
 return DAT_000036b2 != '\0';
}

/* @@ 0xFFF3DA5F sub_FFF3DA5F | 60B | ghidra | callers(6): sub_FFF1CD23, sub_FFF21097, sub_FFF210C1, sub_FFF3D4AC, sub_FFF3D613 */
undefined4 sub_FFF3DA5F(void)
{
 undefined4 uVar1;
 if ((((DAT_000036b2 != '\0') || (DAT_000036b3 != '\0')) || (DAT_000036b4 != '\0')) ||
  (((DAT_000036e3 != '\0' || (DAT_000036dc != '\0')) ||
   ((DAT_000036de != '\0' || (uVar1 = 0, (DAT_0000042e & 1) != 0)))))) {
  uVar1 = 1;
 }
 return uVar1;
}

/* @@ 0xFFF3DA9B sub_FFF3DA9B | 10B | ghidra | callers(2): sub_FFF2076D, sub_FFF20979 */
undefined1 sub_FFF3DA9B(void)
{
 return DAT_000036e3;
}

/* @@ 0xFFF3DAA5 sub_FFF3DAA5 | 205B | ghidra | callers(1): sub_FFF210FB */
void sub_FFF3DAA5(void)
{
 char cVar2;
 bool bVar3;
 uint uVar1;
 byte abStack_14 [16];
 DAT_000036e0 = DAT_0000c3e9;
 DAT_000036e2 = DAT_0000c3eb;
 DAT_000036e1 = DAT_0000c3ea;
 DAT_000036df = DAT_0000c3ec;
 cVar2 = sub_FFF4CB27();
 if (cVar2 == '\0') {
  sub_FFF57B6D(abStack_14,&DAT_0000d3d5 + (uint)DAT_0000d5ad * 0x24);
  bVar3 = sub_FFF57A78((char *)abStack_14);
  if (bVar3) {
   DAT_0000d93f = 0;
   DAT_000036e1 = 0;
   DAT_000036b2 = 2;
   sub_FFF3D28B(DAT_000036e0);
   sub_FFF3D0F0();
   return;
  }
  sub_FFF4D7FE(abStack_14,8);
  uVar1 = sub_FFF3DB72(abStack_14,'\x01');
 }
 else {
  sub_FFF4D72C(abStack_14,8);
  bVar3 = sub_FFF57A8A((char *)abStack_14);
  if (bVar3) {
   DAT_000036e1 = 0;
   DAT_000036be = sub_FFF3D3B5(0x43);
   DAT_000036bf = sub_FFF3D3B5(0x51);
   DAT_000036b2 = 2;
   DAT_000036c0 = 0xc0;
   DAT_0000d93f = 1;
   return;
  }
  uVar1 = sub_FFF3DB72(abStack_14,'\0');
 }
 if (uVar1 == 0) {
  return;
 }
 DAT_0000d93f = 1;
 DAT_000036b2 = 2;
 return;
}

/* @@ 0xFFF3DB72 sub_FFF3DB72 | 55B | ghidra | callers(1): sub_FFF3DAA5 */
uint sub_FFF3DB72(byte *param_1,char param_2)
{
 int iVar1;
 undefined1 *puVar2;
 undefined1 *local_c;
 puVar2 = (undefined1 *)0x0;
 local_c = &DAT_000036be;
 if (param_2 != '\0') {
  sub_FFF3D233((int *)&local_c);
  puVar2 = local_c + -0x36be;
 }
 iVar1 = sub_FFF3D413((int)local_c,param_1,8,0xc0);
 return (uint)(puVar2 + iVar1) & 0xff;
}

/* @@ 0xFFF3DBA9 sub_FFF3DBA9 | 9B | ghidra | callers(5): sub_FFF08385, sub_FFF083D1, sub_FFF2076D, sub_FFF20979, sub_FFF210FB */
void sub_FFF3DBA9(undefined1 param_1)
{
 DAT_0000d93e = param_1;
 return;
}

/* @@ 0xFFF3DBB2 sub_FFF3DBB2 | 35B | ghidra | callers(1): sub_FFF3D4AC */
undefined4 sub_FFF3DBB2(void)
{
 int iVar1;
 bool bVar2;
 undefined4 uVar3;
 iVar1 = sub_FFF3DA3B();
 uVar3 = 0;
 if (((iVar1 != 0) || (bVar2 = sub_FFF3DA51(), bVar2)) && (DAT_0000d93e != '\0')) {
  uVar3 = 1;
 }
 return uVar3;
}

/* @@ 0xFFF3DBD5 sub_FFF3DBD5 | 29B | ghidra | callers(2): sub_FFF3698E, sub_FFF3A24B */
undefined4 sub_FFF3DBD5(void)
{
 int iVar1;
 undefined4 uVar2;
 iVar1 = sub_FFF3DA5F();
 uVar2 = 0;
 if ((iVar1 != 0) && (DAT_0000d93c == '\0')) {
  uVar2 = 1;
 }
 return uVar2;
}

/* @@ 0xFFF3DBF2 sub_FFF3DBF2 | 9B | ghidra | callers(2): sub_FFF08385, sub_FFF083D1 */
undefined1 sub_FFF3DBF2(void)
{
 return DAT_0000d93f;
}

/* @@ 0xFFF3DBFB sub_FFF3DBFB | 111B | ghidra | callers(2): sub_FFF05F65, sub_FFF1B771 | strings: 000000 */
void sub_FFF3DBFB(void)
{
 undefined1 *puVar1;
 char *pcVar2;
 char *pcVar3;
 int iVar4;
 puVar1 = &DAT_0000d962;
 for (iVar4 = 0x10; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_0000d972;
 for (iVar4 = 0x10; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_0000d940;
 for (iVar4 = 0x22; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_0000d984;
 for (iVar4 = 0x3f; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 pcVar2 = &DAT_0000d945;
 pcVar3 = "000000";
 for (iVar4 = 6; iVar4 != 0; iVar4 = iVar4 + -1) {
  *pcVar2 = *pcVar3;
  pcVar2 = pcVar2 + 1;
  pcVar3 = pcVar3 + 1;
 }
 pcVar2 = &DAT_0000d94b;
 pcVar3 = "000000";
 for (iVar4 = 6; iVar4 != 0; iVar4 = iVar4 + -1) {
  *pcVar2 = *pcVar3;
  pcVar2 = pcVar2 + 1;
  pcVar3 = pcVar3 + 1;
 }
 DAT_0000d9c3 = 0;
 DAT_0000d983 = 0;
 DAT_0000d982 = 0;
 return;
}

/* @@ 0xFFF3DC6A sub_FFF3DC6A | 9B | ghidra | callers(2): sub_FFF0667A, sub_FFF29342 */
undefined1 sub_FFF3DC6A(void)
{
 return DAT_0000d9c3;
}

/* @@ 0xFFF3DC73 sub_FFF3DC73 | 11B | ghidra | callers(2): sub_FFF05F65, sub_FFF1B771 */
void sub_FFF3DC73(void)
{
 sub_FFF3E084('\0',(byte *)0x0,0,'\0');
 return;
}

/* @@ 0xFFF3DC7E sub_FFF3DC7E | 11B | ghidra | callers(1): sub_FFF05F65 */
void sub_FFF3DC7E(void)
{
 sub_FFF3E084('\x01',(byte *)0x0,0,'\0');
 return;
}

/* @@ 0xFFF3DC89 sub_FFF3DC89 | 40B | ghidra | callers(1): sub_FFF05F65 */
void sub_FFF3DC89(uint param_1)
{
 byte bVar1;
 do {
  bVar1 = DAT_0008c051;
 } while ((bVar1 & 0x40) == 0);
 bVar1 = DAT_0008c031;
 DAT_0008c031 = bVar1 & 0xdf;
 do {
  bVar1 = DAT_0008c051;
 } while ((bVar1 & 0x40) != 0);
 sub_FFF02812(param_1 & 0xff);
 bVar1 = DAT_0008c031;
 DAT_0008c031 = bVar1 | 4;
 bVar1 = DAT_0008c031;
 DAT_0008c031 = bVar1 | 0x20;
 return;
}

/* @@ 0xFFF3DCB1 sub_FFF3DCB1 | 53B | ghidra | callers(1): sub_FFF05F65 */
undefined4 sub_FFF3DCB1(undefined1 *param_1)
{
 byte bVar1;
 undefined4 uVar2;
 uint uVar3;
 uVar2 = 1;
 bVar1 = DAT_0008c051;
 if ((bVar1 & 2) == 0) {
  bVar1 = DAT_0008c031;
  DAT_0008c031 = bVar1 & 0xfb;
  uVar3 = sub_FFF40486(0x99);
  do {
   bVar1 = DAT_0008707a;
  } while ((bVar1 & 1) == 0);
  uVar3 = sub_FFF02929(uVar3);
  *param_1 = (char)uVar3;
  uVar2 = 0;
  bVar1 = DAT_0008c031;
  DAT_0008c031 = bVar1 | 4;
 }
 return uVar2;
}

/* @@ 0xFFF3DCE6 sub_FFF3DCE6 | 14B | ghidra | callers(1): sub_FFF1B771 */
void sub_FFF3DCE6(void)
{
 DAT_0000d983 = DAT_0000d983 | 1;
 sub_FFF3DEA8();
 sub_FFF3DFF7();
 return;
}

/* @@ 0xFFF3DCF4 sub_FFF3DCF4 | 14B | ghidra | callers(0):  */
void sub_FFF3DCF4(void)
{
 DAT_0000d983 = DAT_0000d983 | 2;
 sub_FFF3DEA8();
 sub_FFF3DFF7();
 return;
}

/* @@ 0xFFF3DD02 sub_FFF3DD02 | 17B | ghidra | callers(0):  */
void sub_FFF3DD02(uint param_1)
{
 if ((param_1 & 1) == 0) {
  DAT_0000d982 = DAT_0000d982 & 0xfe;
 }
 else {
  DAT_0000d982 = DAT_0000d982 | 1;
 }
 sub_FFF3DEA8();
 sub_FFF3DFF7();
 return;
}

/* @@ 0xFFF3DD13 sub_FFF3DD13 | 223B | ghidra | callers(1): sub_FFF292D1 | strings: 001000 */
uint sub_FFF3DD13(void)
{
 bool bVar1;
 byte bVar2;
 undefined4 uVar3;
 undefined1 *puVar4;
 bool bVar6;
 uint uVar5;
 undefined1 *puVar7;
 int iVar8;
 undefined4 local_10;
 undefined4 local_c;
 DAT_0000d983 = DAT_0000d983 | 0xc;
 sub_FFF3DEA8();
 sub_FFF40486(0x7800);
 bVar1 = false;
 do {
  bVar2 = DAT_0008c051;
  if ((bVar2 & 0x40) != 0) {
   bVar2 = DAT_0008c031;
   DAT_0008c031 = bVar2 & 0xdf;
   sub_FFF40486(0x7800);
   goto LAB_fff3dd4f;
  }
  bVar2 = DAT_0008707a;
 } while ((bVar2 & 1) == 0);
LAB_fff3dd5e:
 bVar1 = true;
LAB_fff3dda0:
 bVar2 = DAT_0008c031;
 DAT_0008c031 = bVar2 | 4;
 bVar2 = DAT_0008c031;
 DAT_0008c031 = bVar2 | 0x20;
 DAT_0000d983 = 0;
 sub_FFF40486(0xc00);
 bVar6 = sub_FFF292F5((undefined1 *)&local_10);
 local_c = local_10;
 uVar3 = local_c;
 local_c._3_1_ = (undefined1)local_10;
 DAT_0000d941 = (undefined1)local_c;
 local_c._2_1_ = (undefined1)((uint)local_10 >> 8);
 DAT_0000d942 = local_c._2_1_;
 local_c._1_1_ = (undefined1)((uint)local_10 >> 0x10);
 DAT_0000d943 = local_c._1_1_;
 local_c._0_1_ = (undefined1)((uint)local_10 >> 0x18);
 DAT_0000d944 = local_c._0_1_;
 do {
  bVar2 = DAT_0008c051;
  if ((bVar2 & 2) == 0) goto LAB_fff3dde6;
  bVar2 = DAT_0008707a;
 } while ((bVar2 & 1) == 0);
 bVar1 = true;
LAB_fff3dde6:
 if (bVar1) {
  return (uint)bVar6;
 }
 local_c = uVar3;
 uVar5 = sub_FFF3E140();
 return uVar5;
LAB_fff3dd4f:
 bVar2 = DAT_0008c051;
 if ((bVar2 & 0x40) != 0) goto code_r0xfff3dd54;
 sub_FFF02812(0xfc);
 sub_FFF02812(0xf);
 sub_FFF02812((uint)DAT_0000d971);
 sub_FFF02812(0xfe);
 puVar4 = &DAT_0000d94b;
 puVar7 = &a001000;
 for (iVar8 = 6; iVar8 != 0; iVar8 = iVar8 + -1) {
  *puVar4 = *puVar7;
  puVar4 = puVar4 + 1;
  puVar7 = puVar7 + 1;
 }
 goto LAB_fff3dda0;
code_r0xfff3dd54:
 bVar2 = DAT_0008707a;
 if ((bVar2 & 1) != 0) goto LAB_fff3dd5e;
 goto LAB_fff3dd4f;
}

/* @@ 0xFFF3DDF2 sub_FFF3DDF2 | 57B | ghidra | callers(1): sub_FFF05F65 */
void sub_FFF3DDF2(void)
{
 bool bVar1;
 byte bVar2;
 DAT_0000d983 = DAT_0000d983 | 4;
 sub_FFF3DEA8();
 sub_FFF3DFF7();
 sub_FFF40486(0xc00);
 bVar1 = false;
 do {
  bVar2 = DAT_0008c051;
  if ((bVar2 & 2) == 0) goto LAB_fff3de22;
  bVar2 = DAT_0008707a;
 } while ((bVar2 & 1) == 0);
 bVar1 = true;
LAB_fff3de22:
 if (!bVar1) {
  sub_FFF3E140();
 }
 return;
}

/* @@ 0xFFF3DE2B sub_FFF3DE2B | 57B | ghidra | callers(0):  */
void sub_FFF3DE2B(void)
{
 bool bVar1;
 byte bVar2;
 DAT_0000d983 = DAT_0000d983 | 8;
 sub_FFF3DEA8();
 sub_FFF3DFF7();
 sub_FFF40486(0x7800);
 bVar1 = false;
 do {
  bVar2 = DAT_0008c051;
  if ((bVar2 & 2) == 0) goto LAB_fff3de5b;
  bVar2 = DAT_0008707a;
 } while ((bVar2 & 1) == 0);
 bVar1 = true;
LAB_fff3de5b:
 if (!bVar1) {
  sub_FFF3E140();
 }
 return;
}

/* @@ 0xFFF3DE64 sub_FFF3DE64 | 23B | ghidra | callers(1): sub_FFF3DEA3 */
void sub_FFF3DE64(void)
{
 if ((DAT_0000d5ab & 2) == 0) {
  return;
 }
 DAT_0000d5ab = DAT_0000d5ab & 0xfd;
 sub_FFF197E9();
 sub_FFF3DEA8();
 sub_FFF3DFF7();
 return;
}

/* @@ 0xFFF3DE7B sub_FFF3DE7B | 40B | ghidra | callers(0):  */
void sub_FFF3DE7B(void)
{
 byte bVar1;
 bVar1 = DAT_0008c051;
 if ((bVar1 & 2) != 0) {
  return;
 }
 do {
  sub_FFF3E140();
  sub_FFF40486(0x99);
  while (bVar1 = DAT_0008c051, (bVar1 & 2) != 0) {
   bVar1 = DAT_0008707a;
   if ((bVar1 & 1) != 0) {
    return;
   }
  }
 } while( true );
}

/* @@ 0xFFF3DEA3 sub_FFF3DEA3 | 45B | ghidra | callers(4): sub_FFF1B9B1, sub_FFF28C7C, sub_FFF28ED0, sub_FFF28FBC */
void sub_FFF3DEA3(void)
{
 sub_FFF3DE64();
 sub_FFF3DE7B();
 return;
}

/* @@ 0xFFF3DEA8 sub_FFF3DEA8 | 335B | ghidra | callers(7): sub_FFF35FF2, sub_FFF3DCE6, sub_FFF3DD02, sub_FFF3DD13, sub_FFF3DDF2 */
void sub_FFF3DEA8(void)
{
 uint uVar1;
 undefined1 uVar2;
 bool bVar3;
 if ((DAT_0000d983 == 0) || ((DAT_0000d983 & 2) != 0)) {
  sub_FFF1AA0A(0xd962,DAT_00000774,5);
  DAT_0000d967 = *(undefined1 *)((int)&PTR_DAT_fff98187 + (uint)DAT_00000778);
  DAT_0000d968 = DAT_0000077d * '\x10' + DAT_0000077e;
  sub_FFF1A9E2(&DAT_0000d969,(uint)DAT_00000780);
  uVar1 = (uint)DAT_0000077a;
  DAT_0000d96b = ((int)uVar1 < 0) * '\x10' + ((DAT_00000782 & 0x40) != 0);
  if ((int)uVar1 < 0) {
   uVar1 = -uVar1;
  }
  sub_FFF1A9E2(&DAT_0000d96c,uVar1 & 0xffff);
  bVar3 = (DAT_0000d983 & 2) != 0;
 }
 else {
  bVar3 = false;
 }
 if (DAT_0000d983 == 0) {
  if (DAT_0000d5b7 == '\x01') {
   uVar2 = DAT_000088f4;
  }
  else {
   uVar2 = DAT_0000aa3b;
  }
  _DAT_0000d96e = CONCAT11(DAT_0000d96e,uVar2);
  if ((DAT_0000d5b7 == '\x01') && (DAT_000088f9 != '\0')) {
   DAT_0000d970 = 0x9e;
  }
  else {
   DAT_0000d970 = DAT_0000aa35;
  }
  if ((DAT_00000782 & 0x80) == 0) {
   DAT_0000d971 = DAT_0000d971 & 0xfe;
  }
  else {
   DAT_0000d971 = DAT_0000d971 | 1;
  }
  if ((DAT_0000d5a8 & 0x40) == 0) {
   DAT_0000d971 = DAT_0000d971 & 0xfd;
  }
  else {
   DAT_0000d971 = DAT_0000d971 | 2;
  }
 }
 else if ((DAT_0000d983 & 1) != 0) {
  _DAT_0000d96e = 0xff;
  DAT_0000d970 = 0;
 }
 if ((DAT_0000aaf6 & 1) == 0) {
  _DAT_0000d96e = _DAT_0000d96e & 0xfeff;
 }
 else {
  _DAT_0000d96e = _DAT_0000d96e | 0x100;
 }
 if (bVar3) {
  DAT_0000d971 = DAT_0000d971 | 0x40;
 }
 else {
  DAT_0000d971 = DAT_0000d971 & 0xbf;
 }
 if ((DAT_0000d983 & 4) == 0) {
  DAT_0000d971 = DAT_0000d971 & 0xdf;
 }
 else {
  DAT_0000d971 = DAT_0000d971 | 0x20;
 }
 if ((DAT_0000d983 & 8) == 0) {
  DAT_0000d971 = DAT_0000d971 & 0xef;
 }
 else {
  DAT_0000d971 = DAT_0000d971 | 0x10;
 }
 if ((DAT_0000d982 & 1) == 0) {
  DAT_0000d971 = DAT_0000d971 & 0xfb;
 }
 else {
  DAT_0000d971 = DAT_0000d971 | 4;
 }
 return;
}

/* @@ 0xFFF3DFF7 sub_FFF3DFF7 | 141B | ghidra | callers(6): sub_FFF35FF2, sub_FFF3DCE6, sub_FFF3DD02, sub_FFF3DDF2, sub_FFF3DE2B */
void sub_FFF3DFF7(void)
{
 uint uVar1;
 int iVar2;
 byte *local_10;
 byte *local_c;
 iVar2 = 0;
 local_c = &DAT_0000d962;
 local_10 = &DAT_0000d972;
 if ((DAT_0000d983 & 1) == 0) {
  if ((DAT_0000d983 & 2) == 0) {
   if (((DAT_0000d983 & 4) == 0) && ((DAT_0000d983 & 8) == 0)) {
    uVar1 = sub_FFF1AC14(&local_c,&local_10,0x10);
    uVar1 = uVar1 & 0xff;
    if (uVar1 == 0) goto LAB_fff3e075;
   }
   else {
    local_c = &DAT_0000d971;
    uVar1 = 1;
   }
  }
  else {
   uVar1 = 0x10;
  }
 }
 else {
  local_c = &DAT_0000d96e;
  uVar1 = 3;
 }
 iVar2 = sub_FFF3E084('\x02',local_c,(uint)(local_c + -0xd962) & 0xff,(char)uVar1);
 if (iVar2 == 0) {
  for (; uVar1 != 0; uVar1 = uVar1 - 1) {
   *local_10 = *local_c;
   local_10 = local_10 + 1;
   local_c = local_c + 1;
  }
 }
 else {
  DAT_0000d5ab = DAT_0000d5ab | 2;
 }
LAB_fff3e075:
 if (iVar2 == 0) {
  DAT_0000d983 = 0;
 }
 return;
}

/* @@ 0xFFF3E084 sub_FFF3E084 | 188B | ghidra | callers(3): sub_FFF3DC73, sub_FFF3DC7E, sub_FFF3DFF7 */
undefined4 sub_FFF3E084(char param_1,byte *param_2,uint param_3,char param_4)
{
 byte bVar1;
 short sVar3;
 uint uVar2;
 undefined4 uVar4;
 sub_FFF40486(0x7800);
 uVar4 = 0;
 do {
  bVar1 = DAT_0008c051;
  if ((bVar1 & 0x40) != 0) {
   bVar1 = DAT_0008c031;
   DAT_0008c031 = bVar1 & 0xdf;
   sVar3 = 0x7800;
   if (param_1 == '\0') {
    sVar3 = -0x4000;
   }
   sub_FFF40486(sVar3);
   goto LAB_fff3e0c3;
  }
  bVar1 = DAT_0008707a;
 } while ((bVar1 & 1) == 0);
 goto LAB_fff3e0d2;
 while (bVar1 = DAT_0008707a, (bVar1 & 1) == 0) {
LAB_fff3e0c3:
  bVar1 = DAT_0008c051;
  if ((bVar1 & 0x40) == 0) {
   if (param_1 == '\0') {
    sub_FFF02812(0xfb);
    uVar2 = 1;
   }
   else {
    if (param_1 != '\x01') {
     if (param_1 != '\x02') goto LAB_fff3e135;
     sub_FFF02812(0xfc);
     sub_FFF02812(param_3 & 0xff);
     for (; param_4 != '\0'; param_4 = param_4 + -1) {
      uVar2 = (uint)*param_2;
      if (0xfa < uVar2) {
       sub_FFF02812(0xff);
       uVar2 = *param_2 & 0xf;
      }
      sub_FFF02812(uVar2);
      param_2 = param_2 + 1;
     }
LAB_fff3e12e:
     sub_FFF02812(0xfe);
     goto LAB_fff3e135;
    }
    sub_FFF02812(0xfb);
    uVar2 = 2;
   }
   sub_FFF02812(uVar2);
   goto LAB_fff3e12e;
  }
 }
LAB_fff3e0d2:
 uVar4 = 1;
LAB_fff3e135:
 bVar1 = DAT_0008c031;
 DAT_0008c031 = bVar1 | 4;
 bVar1 = DAT_0008c031;
 DAT_0008c031 = bVar1 | 0x20;
 return uVar4;
}

/* @@ 0xFFF3E140 sub_FFF3E140 | 247B | ghidra | callers(4): sub_FFF3DD13, sub_FFF3DDF2, sub_FFF3DE2B, sub_FFF3DEA3 */
uint sub_FFF3E140(void)
{
 uint uVar1;
 bool bVar2;
 byte bVar3;
 uint uVar4;
 uint uVar5;
 byte bVar6;
 bVar6 = DAT_0008c031;
 DAT_0008c031 = bVar6 & 0xfb;
 uVar4 = sub_FFF40486(0x99);
 bVar6 = 0;
 bVar2 = false;
 do {
  bVar6 = bVar6 + 1;
  if (bVar2) break;
  do {
   bVar3 = DAT_0008707a;
  } while ((bVar3 & 1) == 0);
  uVar5 = sub_FFF02929(uVar4);
  uVar4 = sub_FFF40486(3);
  if ((uVar5 == 0xfc) || (uVar5 == 0xfd)) {
   DAT_0000d984 = uVar5 != 0xfc;
   DAT_0000d985 = '\0';
   DAT_0000d9c2 = 1;
  }
  else if (uVar5 == 0xfe) {
   if (DAT_0000d984 == '\0') {
    if ((2 < DAT_0000d9c2) && (DAT_0000d985 == '\0')) {
     uVar4 = sub_FFF3E237();
    }
   }
   else if ((1 < DAT_0000d9c2) && (DAT_0000d985 == '\0')) {
    uVar4 = sub_FFF3E27F();
   }
   bVar2 = true;
   DAT_0000d9c2 = 0;
  }
  else if (uVar5 == 0xff) {
   if (DAT_0000d9c2 != 0) {
    if (DAT_0000d985 == '\x01') goto LAB_fff3e21c;
    DAT_0000d985 = '\x01';
   }
  }
  else if (DAT_0000d9c2 != 0) {
   DAT_0000d9c2 = DAT_0000d9c2 + 1;
   uVar1 = (uint)DAT_0000d9c2;
   if (uVar1 < 0x3e) {
    if (DAT_0000d985 == '\x01') {
     if (((int)uVar5 < 0xb) || (0xf < (int)uVar5)) goto LAB_fff3e21c;
     (&DAT_0000d984)[uVar1] = (char)uVar5 + -0x10;
     DAT_0000d985 = '\0';
    }
    else {
     (&DAT_0000d984)[uVar1] = (char)uVar5;
    }
   }
   else {
LAB_fff3e21c:
    DAT_0000d9c2 = 0;
    bVar2 = true;
   }
  }
 } while (bVar6 < 0x7a);
 bVar6 = DAT_0008c031;
 DAT_0008c031 = bVar6 | 4;
 return uVar4;
}

/* @@ 0xFFF3E237 sub_FFF3E237 | 72B | ghidra | callers(1): sub_FFF3E140 */
undefined1 * sub_FFF3E237(void)
{
 uint uVar1;
 undefined1 *in_R1;
 undefined1 *puVar2;
 uint uVar3;
 uVar1 = (uint)(byte)(DAT_0000d986 + 1);
 if ((uVar1 < 0x3c) && (uVar3 = DAT_0000d9c2 - 2 & 0xff, (int)(uVar1 + uVar3 + -1) < 0x3c)) {
  in_R1 = &DAT_0000d940 + uVar1;
  puVar2 = &DAT_0000d987;
  for (; uVar3 != 0; uVar3 = uVar3 - 1) {
   *in_R1 = *puVar2;
   in_R1 = in_R1 + 1;
   puVar2 = puVar2 + 1;
  }
  if (uVar1 == 1) {
   DAT_0000d9c3 = 1;
  }
 }
 return in_R1;
}

/* @@ 0xFFF3E27F sub_FFF3E27F | 80B | ghidra | callers(1): sub_FFF3E140 */
int sub_FFF3E27F(void)
{
 uint uVar1;
 int in_R1;
 uint uVar2;
 undefined1 *puVar3;
 uVar1 = DAT_0000d9c2 - 1 & 0xff;
 if (uVar1 < 0x3d) {
  uVar2 = (uint)DAT_0000dad4;
  puVar3 = &DAT_0000d986;
  for (in_R1 = 0; in_R1 < (int)uVar1; in_R1 = in_R1 + 1) {
   if (0x3b < uVar2) {
    uVar2 = 0;
   }
   (&DAT_0000da98)[uVar2] = *puVar3;
   uVar2 = uVar2 + 1 & 0xff;
   if (0x3b < uVar2) {
    uVar2 = 0;
   }
   puVar3 = puVar3 + 1;
  }
  DAT_0000dad4 = (byte)uVar2;
 }
 return in_R1;
}

/* @@ 0xFFF3E2CF sub_FFF3E2CF | 135B | ghidra | callers(2): sub_FFF1B9B1, sub_FFF1C774 */
void sub_FFF3E2CF(void)
{
 undefined1 *puVar1;
 int iVar2;
 uint uVar3;
 puVar1 = &DAT_0000d9c4;
 for (iVar2 = 0x24; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 uVar3 = 0;
 iVar2 = 0;
 do {
  uVar3 = uVar3 + 1;
  sub_FFF1754D((uint)(&DAT_0000b52d + iVar2),&DAT_fff9cae4,0x11);
  iVar2 = iVar2 + 0x11;
 } while (uVar3 < 0x12);
 sub_FFF3E31A();
 return;
}

/* @@ 0xFFF3E307 sub_FFF3E307 | 19B | ghidra | callers(0):  */
void sub_FFF3E307(void)
{
 DAT_00000a10 = DAT_00000a10 & 0xdf;
 DAT_00000a2e = DAT_00000a2e & 0x7f;
 return;
}

/* @@ 0xFFF3E31A sub_FFF3E31A | 60B | ghidra | callers(0):  */
void sub_FFF3E31A(void)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = &DAT_000009f8;
 for (iVar2 = 0x24; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 DAT_00000a14 = 0;
 DAT_00000a18 = 0;
 DAT_0000d9f9 = 0xff;
 puVar1 = &DAT_00000a1c;
 for (iVar2 = 0x18; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 sub_FFF3E37B(0);
 DAT_00000a10 = DAT_00000a10 | 0x40;
 return;
}

/* @@ 0xFFF3E356 sub_FFF3E356 | 37B | ghidra | callers(0):  */
bool sub_FFF3E356(uint param_1)
{
 bool bVar1;
 bVar1 = sub_FFF3E87B(param_1 & 0xff,&DAT_fff9cae4);
 if ((param_1 & 0xff) == (uint)DAT_00000a0c) {
  DAT_00000a10 = DAT_00000a10 | 0x40;
 }
 return bVar1;
}

/* @@ 0xFFF3E37B sub_FFF3E37B | 150B | ghidra | callers(2): sub_FFF3E2CF, sub_FFF3E6A9 */
void sub_FFF3E37B(byte param_1)
{
 int iVar1;
 bool bVar2;
 DAT_00000a14 = &DAT_0000d9c4 + (uint)param_1 * 2;
 DAT_00000a0c = param_1;
 if ((DAT_00000a2e & 0x80) == 0) {
  sub_FFF3E851(param_1);
  bVar2 = (DAT_00000a2e & 0x80) != 0;
  DAT_00000a18 = &DAT_0000d9e8;
 }
 else {
  DAT_00000a18 = (undefined1 *)0xa1c;
  bVar2 = true;
 }
 if (bVar2) {
  DAT_00000a10 = DAT_00000a10 | 0x80;
 }
 else {
  DAT_00000a10 = DAT_00000a10 & 0x7f;
 }
 DAT_000009fc = *(uint *)(&DAT_fff873c0 + (uint)*DAT_00000a14 * 4);
 DAT_000009f8 = (&DAT_fff9cade)[DAT_0000d9c5];
 iVar1 = sub_FFF3E4A3(0);
 DAT_00000a00 = iVar1 - (DAT_000009fc >> 1);
 iVar1 = sub_FFF3E4A3(DAT_000009f8 - 1 & 0xff);
 DAT_00000a04 = iVar1 + (DAT_000009fc >> 1) + -1;
 return;
}

/* @@ 0xFFF3E411 sub_FFF3E411 | 45B | ghidra | callers(2): sub_FFF3B08F, sub_FFF3C0ED */
void sub_FFF3E411(char param_1)
{
 bool bVar1;
 bVar1 = (DAT_00000a10 & 0x20) == 0;
 if (bVar1 == (param_1 == '\0')) {
  return;
 }
 if (bVar1) {
  DAT_00000a10 = DAT_00000a10 | 0x20;
 }
 else {
  DAT_00000a10 = DAT_00000a10 & 0xdf;
 }
 sub_FFF3E53F();
 DAT_00000a10 = DAT_00000a10 | 0x40;
 sub_FFF3E6A9();
 return;
}

/* @@ 0xFFF3E43E sub_FFF3E43E | 5B | ghidra | callers(0):  */
bool sub_FFF3E43E(uint param_1)
{
 bool bVar1;
 bVar1 = sub_FFF3E356(param_1 & 0xff);
 return bVar1;
}

/* @@ 0xFFF3E443 sub_FFF3E443 | 10B | ghidra | callers(1): sub_FFF3CC00 */
void sub_FFF3E443(void)
{
 DAT_00000a10 = DAT_00000a10 | 0x40;
 return;
}

/* @@ 0xFFF3E44D sub_FFF3E44D | 86B | ghidra | callers(1): sub_FFF3E6A9 */
uint sub_FFF3E44D(uint param_1,undefined1 *param_2,undefined1 *param_3)
{
 uint uVar1;
 uint uVar2;
 uint uVar3;
 int iVar4;
 uVar2 = DAT_00000a04;
 uVar3 = DAT_00000a00;
 uVar1 = (uint)DAT_000009f8;
 *param_3 = 0;
 *param_2 = 0;
 uVar1 = (int)uVar1 >> 1;
 if (*DAT_00000a18 != 0) {
  if (uVar2 < uVar3) {
   iVar4 = -uVar3;
   uVar3 = 0;
   uVar2 = uVar2 + iVar4;
   param_1 = param_1 + iVar4;
  }
  if (param_1 < uVar3) {
   uVar1 = 0;
   *param_2 = 1;
  }
  else if (uVar2 < param_1) {
   uVar1 = 0;
   *param_3 = 1;
  }
  else {
   uVar1 = param_1 - uVar3;
   if (DAT_000009fc != 0) {
    uVar1 = uVar1 / DAT_000009fc;
   }
  }
 }
 return uVar1 & 0xff;
}

/* @@ 0xFFF3E4A3 sub_FFF3E4A3 | 34B | ghidra | callers(2): sub_FFF3E37B, sub_FFF3E55A */
int sub_FFF3E4A3(uint param_1)
{
 int iVar1;
 iVar1 = 0;
 if (*DAT_00000a18 != 0) {
  iVar1 = *DAT_00000a18 + DAT_000009fc * ((param_1 & 0xff) - ((int)(uint)DAT_000009f8 >> 1));
 }
 return iVar1;
}

/* @@ 0xFFF3E4C5 sub_FFF3E4C5 | 15B | ghidra | callers(22): sub_FFF0BBF7, sub_FFF0F487, sub_FFF107BA, sub_FFF18F4B, sub_FFF1E125 */
bool sub_FFF3E4C5(void)
{
 return (DAT_00000a2e & 0x80) != 0;
}

/* @@ 0xFFF3E4D4 sub_FFF3E4D4 | 9B | ghidra | callers(2): sub_FFF3F6B0, sub_FFF3F6F6 */
undefined4 sub_FFF3E4D4(void)
{
 return DAT_00000a30;
}

/* @@ 0xFFF3E4DD sub_FFF3E4DD | 98B | ghidra | callers(1): sub_FFF23913 */
undefined4 sub_FFF3E4DD(void)
{
 undefined1 *puVar1;
 int iVar2;
 undefined4 uVar3;
 uVar3 = 1;
 if ((((DAT_00000a2e & 0x80) == 0) && ((DAT_0000d3be & 0x80) == 0)) && (DAT_0000d5af == '\0')) {
  puVar1 = &DAT_00000a1c;
  for (iVar2 = 0x18; iVar2 != 0; iVar2 = iVar2 + -1) {
   *puVar1 = 0;
   puVar1 = puVar1 + 1;
  }
  _DAT_00000a1c = sub_FFF3F6B0();
  DAT_00000a2e = DAT_00000a2e | 0x80;
  DAT_00000a10 = DAT_00000a10 | 0x40;
  sub_FFF3E6A9();
  DAT_0000da53._0_1_ = 0;
  sub_FFF3E55A('\x01');
  if ((DAT_00000a2e & 0x80) != 0) {
   uVar3 = 0;
  }
 }
 return uVar3;
}

/* @@ 0xFFF3E53F sub_FFF3E53F | 27B | ghidra | callers(3): sub_FFF23913, sub_FFF3E411, sub_FFF3E55A */
void sub_FFF3E53F(void)
{
 if ((DAT_00000a2e & 0x80) == 0) {
  return;
 }
 DAT_00000a2e = DAT_00000a2e & 0x7f;
 DAT_00000a10 = DAT_00000a10 | 0x40;
 sub_FFF3E674();
 return;
}

/* @@ 0xFFF3E55A sub_FFF3E55A | 282B | ghidra | callers(2): sub_FFF3E4DD, sub_FFF3E76F */
void sub_FFF3E55A(char param_1)
{
 bool bVar1;
 bool bVar2;
 uint uVar3;
 uint uVar4;
 int iVar5;
 char cVar6;
 byte bVar7;
 byte *pbVar8;
 bool bVar9;
 bVar2 = true;
 bVar1 = false;
 do {
  if (((DAT_00000a2e & 0x80) == 0) || (!bVar2)) {
   DAT_00000a30 = sub_FFF3E4A3((uint)DAT_00000a2d);
   if ((bVar1) || (param_1 != '\0')) {
    DAT_00000a10 = DAT_00000a10 | 0x40;
    sub_FFF3E674();
   }
   return;
  }
  bVar9 = false;
  uVar3 = sub_FFF3E4A3((uint)DAT_00000a2d);
  bVar2 = false;
  uVar4 = sub_FFF0E540(_DAT_00000a1c);
  if (((uVar4 & 0x80) == 0) && (iVar5 = sub_FFF0E5D5(uVar3), iVar5 == 0)) {
   cVar6 = sub_FFF3F4A2(uVar3);
   bVar7 = sub_FFF3E8BD((int)cVar6);
   if (bVar7 != DAT_00000a0c) goto LAB_fff3e5a6;
  }
  else {
LAB_fff3e5a6:
   DAT_00000a2e = DAT_00000a2e | 0x20;
   bVar9 = true;
  }
  if (((bVar9) || (param_1 != '\0')) ||
   ((bVar9 = (DAT_0000d5a8 & 0x80) != 0, !bVar9 && ((DAT_0000da85 & 4) == 0)))) {
   if ((DAT_00000a2e & 0x20) != 0) {
    bVar2 = true;
    DAT_00000a2d = DAT_00000a2d + 1;
    if (DAT_000009f8 <= DAT_00000a2d) {
     if ((DAT_00000a2e & 0x10) != 0) {
      sub_FFF3E87B((uint)DAT_00000a0c,&DAT_00000a1c);
     }
     sub_FFF3E53F();
    }
    DAT_00000a2e = DAT_00000a2e & 0xdf;
    bVar1 = true;
   }
  }
  else if (((bVar9) && ((DAT_0000da85 & 4) != 0)) &&
      (((DAT_00000a2e & 0x20) != 0 || (5 < DAT_0000da53._0_1_)))) {
   uVar3 = sub_FFF35855();
   pbVar8 = (byte *)((((int)(0xd - (uint)DAT_000009f8) >> 1) + (uint)DAT_00000a2d & 0xff) + 0xa20
           );
   if (uVar3 != *pbVar8) {
    DAT_0000d5ab = DAT_0000d5ab | 0x10;
    *pbVar8 = (byte)uVar3;
   }
   DAT_00000a2e = DAT_00000a2e | 0x30;
  }
 } while( true );
}

/* @@ 0xFFF3E674 sub_FFF3E674 | 53B | ghidra | callers(2): sub_FFF3E53F, sub_FFF3E55A */
void sub_FFF3E674(void)
{
 sub_FFF3E8D8();
 sub_FFF3E934();
 sub_FFF3EA12();
 sub_FFF3ED2C();
 sub_FFF3D9C6();
 sub_FFF06ECA();
 sub_FFF06EFF();
 sub_FFF3F28A('\x01');
 sub_FFF3F511();
 DAT_0000d5ab = DAT_0000d5ab | 0xf0;
 return;
}

/* @@ 0xFFF3E6A9 sub_FFF3E6A9 | 198B | ghidra | callers(4): sub_FFF3E411, sub_FFF3E4DD, sub_FFF3E76F, sub_FFF3E8B1 */
void sub_FFF3E6A9(void)
{
 bool bVar1;
 uint uVar2;
 char cVar4;
 byte bVar5;
 uint uVar3;
 char local_18 [4];
 char local_14 [4];
 bVar1 = false;
 if ((DAT_00000a2e & 0x80) == 0) {
  uVar2 = sub_FFF3F6B0();
 }
 else {
  uVar2 = _DAT_00000a1c;
 }
 if (((DAT_0000d5a8 & 0x80) == 0) || ((DAT_0000da85 & 4) == 0)) {
  DAT_0000da53._0_1_ = 0;
 }
 if (((DAT_00000a10 & 0x40) != 0) || (((DAT_00000a10 & 0x80) != 0) != ((DAT_00000a2e & 0x80) != 0))
  ) {
  bVar1 = true;
  DAT_00000a10 = DAT_00000a10 & 0xbf;
 }
 if ((uVar2 != DAT_00000a08) || (bVar1)) {
  cVar4 = sub_FFF3F4A2(uVar2);
  bVar5 = sub_FFF3E8BD((int)cVar4);
  if ((bVar5 != DAT_00000a0c) || (bVar1)) {
   sub_FFF3E37B(bVar5);
   DAT_0000d5ab = DAT_0000d5ab | 0x10;
  }
  uVar3 = sub_FFF3E44D(uVar2,local_14,local_18);
  if (((uVar3 != DAT_00000a0d) || (DAT_00000a0e != local_14[0])) || (DAT_00000a0f != local_18[0]))
  {
   DAT_0000d5ab = DAT_0000d5ab | 0x10;
   DAT_00000a0e = local_14[0];
   DAT_00000a0f = local_18[0];
   DAT_00000a0d = (byte)uVar3;
  }
  if ((DAT_00000a2e & 0x80) == 0) {
   DAT_00000a10 = DAT_00000a10 & 0x7f;
  }
  else {
   DAT_00000a10 = DAT_00000a10 | 0x80;
  }
  DAT_00000a08 = uVar2;
 }
 return;
}

/* @@ 0xFFF3E76F sub_FFF3E76F | 30B | ghidra | callers(2): sub_FFF28C7C, sub_FFF3EFFB */
void sub_FFF3E76F(void)
{
 if (((DAT_00000a10 & 0x20) == 0) || (sub_FFF3E6A9(), (DAT_00000a2e & 0x80) == 0)) {
  return;
 }
 sub_FFF3E55A('\0');
 return;
}

/* @@ 0xFFF3E78D sub_FFF3E78D | 196B | ghidra | callers(0):  */
void sub_FFF3E78D(int param_1)
{
 int iVar1;
 char cVar2;
 undefined4 *puVar3;
 char *pcVar4;
 *(bool *)(param_1 + 0xa9) = (DAT_00000a2e & 0x80) != 0;
 *(undefined1 *)(param_1 + 0xac) = 0;
 *(undefined1 *)(param_1 + 0xab) = 0;
 if ((DAT_0000d3be & 0x80) == 0) {
  if ((DAT_00000a2e & 0x80) == 0) {
   if (*DAT_00000a18 == 0) goto LAB_fff3e7fa;
   if (DAT_00000a0e != '\0') {
    if ((DAT_0000aef9 & 0x80) != 0) {
     *(undefined1 *)(param_1 + 0xab) = 1;
    }
    goto LAB_fff3e7fe;
   }
   if (DAT_00000a0f != '\0') {
    if ((DAT_0000aef9 & 0x80) != 0) {
     *(undefined1 *)(param_1 + 0xac) = 1;
    }
    goto LAB_fff3e7fe;
   }
   cVar2 = DAT_00000a0d;
  }
  else {
   cVar2 = DAT_00000a2d;
  }
  *(char *)(param_1 + 0xaa) = cVar2 + '\x01';
 }
 else {
LAB_fff3e7fa:
  *(undefined1 *)(param_1 + 0xaa) = 0;
 }
LAB_fff3e7fe:
 *(byte *)(param_1 + 0xad) = DAT_000009f8;
 pcVar4 = (char *)(param_1 + 0xb2);
 for (iVar1 = 0; iVar1 < (int)(uint)DAT_000009f8; iVar1 = iVar1 + 1) {
  cVar2 = *(char *)((int)DAT_00000a18 + ((int)(0xd - (uint)DAT_000009f8) >> 1) + iVar1 + 4);
  if ((cVar2 == '\0') || ((DAT_0000d3be & 0x80) != 0)) {
   cVar2 = '\x01';
  }
  *pcVar4 = cVar2;
  pcVar4 = pcVar4 + 1;
 }
 if ((DAT_0000d3be & 0x80) == 0) {
  puVar3 = (undefined4 *)(&a10k50k100k500k + (uint)*DAT_00000a14 * 4);
 }
 else {
  puVar3 = &DAT_fff9cb05;
 }
 *(undefined4 *)(param_1 + 0xae) = *puVar3;
 return;
}

/* @@ 0xFFF3E851 sub_FFF3E851 | 42B | ghidra | callers(1): sub_FFF3E37B */
uint sub_FFF3E851(byte param_1)
{
 uint uVar1;
 bool bVar2;
 uVar1 = (uint)param_1;
 if (uVar1 == DAT_0000d9f9) {
  return uVar1;
 }
 DAT_0000d9f9 = param_1;
 bVar2 = sub_FFF175AE((uint)(&DAT_0000b52d + uVar1 * 0x11),&DAT_0000d9e8,0x11);
 return (uint)bVar2;
}

/* @@ 0xFFF3E87B sub_FFF3E87B | 54B | ghidra | callers(2): sub_FFF3CBB6, sub_FFF3E55A */
bool sub_FFF3E87B(uint param_1,byte *param_2)
{
 byte *pbVar1;
 bool bVar2;
 byte *pbVar3;
 int iVar4;
 if ((param_1 & 0xff) == (uint)DAT_0000d9f9) {
  pbVar1 = &DAT_0000d9e8;
  pbVar3 = param_2;
  for (iVar4 = 0x11; iVar4 != 0; iVar4 = iVar4 + -1) {
   *pbVar1 = *pbVar3;
   pbVar1 = pbVar1 + 1;
   pbVar3 = pbVar3 + 1;
  }
 }
 bVar2 = sub_FFF1754D((uint)(&DAT_0000b52d + (param_1 & 0xff) * 0x11),param_2,0x11);
 return bVar2;
}

/* @@ 0xFFF3E8B1 sub_FFF3E8B1 | 3B | ghidra | callers(2): sub_FFF0BBF7, sub_FFF3BD16 */
void sub_FFF3E8B1(void)
{
 sub_FFF3E6A9();
 return;
}

/* @@ 0xFFF3E8B4 sub_FFF3E8B4 | 9B | ghidra | callers(2): sub_FFF0BBF7, sub_FFF2B47F */
undefined1 sub_FFF3E8B4(void)
{
 return DAT_00000a0c;
}

/* @@ 0xFFF3E8BD sub_FFF3E8BD | 27B | ghidra | callers(2): sub_FFF3E55A, sub_FFF3E6A9 */
undefined1 sub_FFF3E8BD(uint param_1)
{
 int iVar1;
 undefined1 uVar2;
 uint uVar3;
 uVar3 = param_1 & 0xff;
 if ((uVar3 == 0x16) && (iVar1 = sub_FFF29BAE(), iVar1 == 0)) {
  uVar3 = 0x15;
 }
 uVar2 = sub_FFF04C68(uVar3);
 return uVar2;
}

/* @@ 0xFFF3E8D8 sub_FFF3E8D8 | 92B | ghidra | callers(5): sub_FFF21A70, sub_FFF3E674, sub_FFF3EC46, sub_FFF3EF15, sub_FFF4184B */
void sub_FFF3E8D8(void)
{
 bool bVar1;
 char cVar2;
 cVar2 = '\0';
 if (((DAT_0000d3be & 0x40) != 0) &&
  ((((DAT_0000d5a8 & 0x80) != 0 || ((DAT_0000d5a8 & 0x40) != 0)) ||
   (bVar1 = sub_FFF3E4C5(), bVar1)))) {
  cVar2 = '\x01';
 }
 if (cVar2 != DAT_0000d5ad) {
  DAT_0000d5ad = DAT_0000d5ad == '\0';
  sub_FFF3C4FD();
  sub_FFF3C50C();
  sub_FFF3C51B();
  sub_FFF3C566();
  sub_FFF3C582();
  sub_FFF3C5A8();
  sub_FFF3D9D0();
  sub_FFF06EED();
  sub_FFF06F1B();
 }
 return;
}

/* @@ 0xFFF3E934 sub_FFF3E934 | 17B | ghidra | callers(101): sub_FFF058BA, sub_FFF05910, sub_FFF070F8, sub_FFF07847, sub_FFF07938 */
void sub_FFF3E934(void)
{
 DAT_0000d5ae = DAT_0000d5ad;
 return;
}

/* @@ 0xFFF3E945 sub_FFF3E945 | 20B | ghidra | callers(3): sub_FFF06ECA, sub_FFF06F11, sub_FFF3D9C6 */
bool sub_FFF3E945(void)
{
 return DAT_0000d5ae == DAT_0000d5ad;
}

/* @@ 0xFFF3E959 sub_FFF3E959 | 110B | ghidra | callers(2): sub_FFF1C774, sub_FFF1C924 */
void sub_FFF3E959(void)
{
 undefined1 *puVar1;
 uint uVar2;
 undefined1 *puVar3;
 int iVar4;
 puVar3 = &DAT_fff9cb09;
 puVar1 = &DAT_0000d3be;
 for (iVar4 = 0x49; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = *puVar3;
  puVar1 = puVar1 + 1;
  puVar3 = puVar3 + 1;
 }
 _DAT_0000d407 = 0x2000100;
 uVar2 = sub_FFF3F4D5(DAT_0000d3bf);
 DAT_0000d3c9 = sub_FFF29C03(uVar2);
 uVar2 = sub_FFF3F4D5(DAT_0000d3e3);
 DAT_0000d3ed = sub_FFF29C03(uVar2);
 sub_FFF2997A(&DAT_0000bda3);
 sub_FFF2997A((undefined1 *)&DAT_0000bdaf);
 DAT_0000bf33 = 0;
 DAT_0000d9fb = 0;
 return;
}

/* @@ 0xFFF3E9C7 sub_FFF3E9C7 | 75B | ghidra | callers(2): sub_FFF1C774, sub_FFF1C924 */
void sub_FFF3E9C7(void)
{
 undefined1 *puVar1;
 uint uVar2;
 undefined1 *puVar3;
 int iVar4;
 puVar3 = &DAT_fff9cb09;
 puVar1 = &DAT_0000d40b;
 for (iVar4 = 0x49; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = *puVar3;
  puVar1 = puVar1 + 1;
  puVar3 = puVar3 + 1;
 }
 uVar2 = sub_FFF3F4D5(DAT_0000d40c);
 DAT_0000d416 = sub_FFF29C03(uVar2);
 uVar2 = sub_FFF3F4D5(DAT_0000d430);
 DAT_0000d43a = sub_FFF29C03(uVar2);
 sub_FFF2997A(&DAT_0000bdbb);
 sub_FFF2997A(&DAT_0000bdc7);
 return;
}

/* @@ 0xFFF3EA12 sub_FFF3EA12 | 31B | ghidra | callers(105): sub_FFF058BA, sub_FFF05910, sub_FFF070F8, sub_FFF07847, sub_FFF07938 */
void sub_FFF3EA12(void)
{
 undefined4 *puVar1;
 undefined4 *puVar2;
 int iVar3;
 puVar2 = &DAT_0000d3bf + (uint)DAT_0000d5ae * 9;
 puVar1 = &DAT_0000d5c1;
 for (iVar3 = 0x24; iVar3 != 0; iVar3 = iVar3 + -1) {
  *(undefined1 *)puVar1 = *(undefined1 *)puVar2;
  puVar1 = (undefined4 *)((int)puVar1 + 1);
  puVar2 = (undefined4 *)((int)puVar2 + 1);
 }
 return;
}

/* @@ 0xFFF3EA31 sub_FFF3EA31 | 131B | ghidra | callers(5): sub_FFF3EDC7, sub_FFF3EDF6, sub_FFF3EEF8, sub_FFF3EEFF, sub_FFF3EFC1 */
void sub_FFF3EA31(void)
{
 uint uVar1;
 undefined4 *puVar2;
 undefined4 *puVar3;
 int iVar4;
 if (*(int *)(&DAT_0000bda3 + (uint)DAT_0000d5ae * 0xc) == -1) {
  uVar1 = sub_FFF3F4D5(DAT_0000d5c1);
  DAT_0000d5cb = sub_FFF29C03(uVar1);
  sub_FFF2997A(&DAT_0000bda3 + (uint)DAT_0000d5ae * 0xc);
 }
 else {
  sub_FFF3FD54((uint)DAT_0000d5ae);
 }
 puVar2 = &DAT_0000d3bf + (uint)DAT_0000d5ae * 9;
 puVar3 = &DAT_0000d5c1;
 for (iVar4 = 0x24; iVar4 != 0; iVar4 = iVar4 + -1) {
  *(undefined1 *)puVar2 = *(undefined1 *)puVar3;
  puVar2 = (undefined4 *)((int)puVar2 + 1);
  puVar3 = (undefined4 *)((int)puVar3 + 1);
 }
 if (DAT_0000bf33 != '\0') {
  sub_FFF3EFF7();
  return;
 }
 if (((DAT_0000d408 & 0x80) == 0) && ((DAT_0000d408 & 0x40) == 0)) {
  sub_FFF3EADF('\x01');
 }
 return;
}

/* @@ 0xFFF3EAB4 sub_FFF3EAB4 | 43B | ghidra | callers(2): sub_FFF2AC55, sub_FFF2ACBA */
void sub_FFF3EAB4(void)
{
 undefined1 *puVar1;
 undefined1 *puVar2;
 int iVar3;
 puVar2 = &DAT_0000d40b;
 puVar1 = &DAT_0000d3be;
 for (iVar3 = 0x49; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = puVar2 + 1;
 }
 puVar1 = &DAT_0000bda3;
 puVar2 = &DAT_0000bdbb;
 for (iVar3 = 0x18; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = puVar2 + 1;
 }
 DAT_0000d3be = DAT_0000d3be & 0x7f;
 return;
}

/* @@ 0xFFF3EADF sub_FFF3EADF | 47B | ghidra | callers(5): sub_FFF2A9CC, sub_FFF3EA31, sub_FFF3EB0E, sub_FFF3EB45, sub_FFF3EC46 */
void sub_FFF3EADF(char param_1)
{
 undefined1 *puVar1;
 undefined1 *puVar2;
 int iVar3;
 puVar2 = &DAT_0000d3be;
 puVar1 = &DAT_0000d40b;
 for (iVar3 = 0x49; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = puVar2 + 1;
 }
 if (param_1 != '\0') {
  puVar1 = &DAT_0000bdbb;
  puVar2 = &DAT_0000bda3;
  for (iVar3 = 0x18; iVar3 != 0; iVar3 = iVar3 + -1) {
   *puVar1 = *puVar2;
   puVar1 = puVar1 + 1;
   puVar2 = puVar2 + 1;
  }
 }
 return;
}

/* @@ 0xFFF3EB0E sub_FFF3EB0E | 55B | ghidra | callers(2): sub_FFF2AC55, sub_FFF3EB9F */
void sub_FFF3EB0E(void)
{
 sub_FFF1ABDB((undefined1 *)&DAT_0000d3bf,(undefined1 *)&DAT_0000d3e3,0x24);
 sub_FFF1ABDB(&DAT_0000bda3,(undefined1 *)&DAT_0000bdaf,0xc);
 if (((DAT_0000d408 & 0x80) == 0) && ((DAT_0000d408 & 0x40) == 0)) {
  DAT_0000d408 = DAT_0000d408 ^ 0x20;
  sub_FFF3EADF('\x01');
  return;
 }
 return;
}

/* @@ 0xFFF3EB45 sub_FFF3EB45 | 62B | ghidra | callers(1): sub_FFF3EBF0 */
void sub_FFF3EB45(void)
{
 undefined4 *puVar1;
 undefined4 *puVar2;
 int iVar3;
 if (DAT_0000d5ae == '\0') {
  puVar1 = &DAT_0000d3bf;
  puVar2 = &DAT_0000d3e3;
  for (iVar3 = 0x24; iVar3 != 0; iVar3 = iVar3 + -1) {
   *(undefined1 *)puVar1 = *(undefined1 *)puVar2;
   puVar1 = (undefined4 *)((int)puVar1 + 1);
   puVar2 = (undefined4 *)((int)puVar2 + 1);
  }
 }
 else {
  puVar2 = &DAT_0000d3bf;
  puVar1 = &DAT_0000d3e3;
  for (iVar3 = 0x24; iVar3 != 0; iVar3 = iVar3 + -1) {
   *(undefined1 *)puVar1 = *(undefined1 *)puVar2;
   puVar1 = (undefined4 *)((int)puVar1 + 1);
   puVar2 = (undefined4 *)((int)puVar2 + 1);
  }
 }
 if (((DAT_0000d408 & 0x80) == 0) && ((DAT_0000d408 & 0x40) == 0)) {
  sub_FFF3EADF('\x01');
  return;
 }
 return;
}

/* @@ 0xFFF3EB83 sub_FFF3EB83 | 26B | ghidra | callers(3): sub_FFF217A8, sub_FFF3EB9D, sub_FFF3EB9F */
undefined4 sub_FFF3EB83(void)
{
 undefined4 uVar1;
 uVar1 = 0;
 if (((DAT_0000d3be & 0x80) != 0) ||
  ((((DAT_0000d408 & 0x80) != 0 || ((DAT_0000d408 & 0x40) != 0)) && ((DAT_0000d3be & 0x40) == 0))
  )) {
  uVar1 = 1;
 }
 return uVar1;
}

/* @@ 0xFFF3EB9D sub_FFF3EB9D | 2B | ghidra | callers(1): sub_FFF3EBF0 */
undefined4 sub_FFF3EB9D(void)
{
 undefined4 uVar1;
 uVar1 = sub_FFF3EB83();
 return uVar1;
}

/* @@ 0xFFF3EB9F sub_FFF3EB9F | 81B | ghidra | callers(2): sub_FFF07C70, sub_FFF2183A */
int sub_FFF3EB9F(void)
{
 int iVar1;
 iVar1 = sub_FFF3EB83();
 if (iVar1 == 0) {
  sub_FFF3EB0E();
  sub_FFF3E934();
  sub_FFF3EA12();
  sub_FFF3ED2C();
  sub_FFF3C51B();
  sub_FFF3D9D0();
  sub_FFF06EED();
  sub_FFF06F1B();
  sub_FFF06EFF();
  sub_FFF3EF3B('\x01');
  sub_FFF6626B();
  sub_FFF6F173();
  sub_FFF688F6();
  sub_FFF140A9();
  sub_FFF3C566();
  sub_FFF3C582();
  sub_FFF3C5A8();
 }
 return iVar1;
}

/* @@ 0xFFF3EBF0 sub_FFF3EBF0 | 45B | ghidra | callers(4): sub_FFF07C12, sub_FFF21847, sub_FFF2193A, sub_FFF228EB */
int sub_FFF3EBF0(void)
{
 int iVar1;
 iVar1 = sub_FFF3EB9D();
 if (iVar1 == 0) {
  sub_FFF3EB45();
  sub_FFF3D9C6();
  sub_FFF06ECA();
  sub_FFF06F11();
  sub_FFF3E934();
  sub_FFF3EA12();
  sub_FFF3ED2C();
  sub_FFF3EF3B('\x01');
 }
 return iVar1;
}

/* @@ 0xFFF3EC1D sub_FFF3EC1D | 41B | ghidra | callers(1): sub_FFF3EC46 */
undefined4 sub_FFF3EC1D(void)
{
 int iVar1;
 undefined4 uVar2;
 uVar2 = 0;
 if ((((DAT_0000d408 & 0x80) == 0) && ((DAT_0000d408 & 0x40) != 0)) &&
  (((DAT_0000d3be & 0x80) != 0 || (iVar1 = sub_FFF2B06D(DAT_0000d409), iVar1 == 0)))) {
  uVar2 = 1;
 }
 return uVar2;
}

/* @@ 0xFFF3EC46 sub_FFF3EC46 | 71B | ghidra | callers(6): sub_FFF081E9, sub_FFF08244, sub_FFF21865, sub_FFF219FD, sub_FFF21BD0 */
void sub_FFF3EC46(char param_1)
{
 int iVar1;
 if ((((DAT_0000d3be & 0x40) != 0) == (bool)param_1) ||
  ((param_1 != '\0' && (iVar1 = sub_FFF3EC1D(), iVar1 != 0)))) {
  return;
 }
 DAT_0000d3be = DAT_0000d3be ^ 0x40;
 if (((DAT_0000d408 & 0x80) == 0) && ((DAT_0000d408 & 0x40) == 0)) {
  sub_FFF3EADF('\x01');
 }
 sub_FFF3E8D8();
 sub_FFF3E934();
 sub_FFF3EA12();
 sub_FFF3ED2C();
 sub_FFF3EF3B('\0');
 sub_FFF06EFF();
 return;
}

/* @@ 0xFFF3EC8D sub_FFF3EC8D | 150B | ghidra | callers(1): sub_FFF3EED3 */
undefined4 sub_FFF3EC8D(void)
{
 int iVar1;
 char cVar2;
 char cVar3;
 undefined4 *puVar4;
 short sVar5;
 undefined4 uVar6;
 uVar6 = 0;
 if (DAT_0000c2d2 != '\0') {
  puVar4 = &DAT_0000d3bf;
  if (DAT_0000d5ae != '\0') {
   puVar4 = &DAT_0000d3e3;
  }
  if ((DAT_0000d3be & 0x80) == 0) {
   cVar2 = sub_FFF0E49F(*(byte *)(puVar4 + 1) & 0xf);
   cVar3 = sub_FFF0E49F(DAT_0000d5c5 & 0xf);
   if ((&LAB_fff9cb56)[cVar2 * 10 + (int)cVar3] != '\0') {
    sVar5 = DAT_0000c0d3;
    if ((&LAB_fff9cb56)[cVar2 * 10 + (int)cVar3] != '\x01') {
     sVar5 = -DAT_0000c0d3;
    }
    iVar1 = (int)sVar5;
    if (iVar1 != 0) {
     sub_FFF0E4D1(&DAT_0000d5c1,iVar1,'\x01');
     sub_FFF0E55D(&DAT_0000d5c1,-1 < iVar1,'\0');
     uVar6 = 1;
    }
   }
  }
 }
 return uVar6;
}

/* @@ 0xFFF3ED23 sub_FFF3ED23 | 9B | ghidra | callers(4): sub_FFF07938, sub_FFF367FC, sub_FFF36D5D, sub_FFF36D8F */
void sub_FFF3ED23(undefined1 param_1)
{
 DAT_0000d9fb = param_1;
 return;
}

/* @@ 0xFFF3ED2C sub_FFF3ED2C | 155B | ghidra | callers(11): sub_FFF1B9B1, sub_FFF21A70, sub_FFF3E674, sub_FFF3EB9F, sub_FFF3EBF0 */
void sub_FFF3ED2C(void)
{
 byte bVar1;
 uint uVar2;
 if ((DAT_0000d3be & 0x80) != 0) {
  return;
 }
 if (DAT_0000d9fb != '\0') {
  return;
 }
 if ((DAT_0000d5c5 & 0xf) < 6) {
  if ((DAT_0000d407 & 0x20) == 0) {
   return;
  }
  bVar1 = DAT_0000d407 & 0xdf;
  if ((bVar1 & 0x1f) >> 3 == (uint)(DAT_0000d407 >> 6)) {
   DAT_0000d407 = bVar1;
   return;
  }
  DAT_0000d407 = DAT_0000d407 & 0x1f | (byte)(((bVar1 & 0x1f) >> 3) << 6);
 }
 else {
  if ((DAT_0000d407 & 0x20) != 0) {
   return;
  }
  uVar2 = (uint)(DAT_0000d407 | 0x20);
  bVar1 = DAT_0000d407 >> 6;
  DAT_0000d407 = DAT_0000d407 | 0x20;
  if ((uVar2 & 7) >> 1 != (uint)bVar1) {
   uVar2 = uVar2 & 0x3f | ((uVar2 & 7) >> 1) << 6;
   DAT_0000d5ab = DAT_0000d5ab | 0x10;
   DAT_0000d407 = (byte)uVar2;
  }
  if ((uVar2 & 0xc0) != 0) {
   return;
  }
  DAT_0000d407 = (byte)uVar2 & 0x3f | 0x40;
 }
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 return;
}

/* @@ 0xFFF3EDC7 sub_FFF3EDC7 | 47B | ghidra | callers(2): sub_FFF3EED3, sub_FFF3EEE5 */
void sub_FFF3EDC7(void)
{
 if ((DAT_0000d3be & 0x80) != 0) {
  DAT_0000d3be = DAT_0000d3be & 0x7f;
  DAT_0000d5ae = DAT_0000d5ae == '\0';
  sub_FFF3EA31();
  DAT_0000d5ae = DAT_0000d5ae == '\0';
 }
 sub_FFF3ED2C();
 sub_FFF3EA31();
 return;
}

/* @@ 0xFFF3EDF6 sub_FFF3EDF6 | 206B | ghidra | callers(1): sub_FFF3EEC4 */
void sub_FFF3EDF6(void)
{
 bool bVar1;
 int iVar2;
 int iVar3;
 bVar1 = false;
 if ((DAT_0000d3be & 0x80) != 0) {
  bVar1 = true;
  iVar2 = sub_FFF3F4D5(DAT_0000d5c1);
  DAT_0000d3be = DAT_0000d3be & 0x7f;
  if ((iVar2 == 1) || (iVar2 == 2)) {
   DAT_0000d5c5 = 7;
  }
  else {
   DAT_0000d5c5 = 0x16;
  }
  DAT_0000d5ae = DAT_0000d5ae == 0;
  sub_FFF3EA31();
  DAT_0000d5ae = DAT_0000d5ae == '\0';
  sub_FFF3ED2C();
  sub_FFF06F11();
 }
 sub_FFF056B3((&DAT_0000d3bf)[(uint)DAT_0000d5ae * 9]);
 sub_FFF056C2();
 iVar2 = sub_FFF3F4D5((&DAT_0000d3bf)[(uint)DAT_0000d5ae * 9]);
 iVar3 = sub_FFF3F4D5(DAT_0000d5c1);
 if (((!bVar1) && (iVar2 != iVar3)) &&
  (DAT_0000d5cb = *(undefined4 *)(&DAT_0000bda3 + ((uint)DAT_0000d5ae * 3 + iVar3) * 4),
  (uint)DAT_0000d5ae == (uint)DAT_0000d5ad)) {
  sub_FFF3C5A8();
 }
 sub_FFF3EA31();
 return;
}

/* @@ 0xFFF3EEC4 sub_FFF3EEC4 | 15B | ghidra | callers(9): sub_FFF058BA, sub_FFF05910, sub_FFF07847, sub_FFF0F940, sub_FFF21764 */
void sub_FFF3EEC4(void)
{
 sub_FFF3EDF6();
 sub_FFF3D9C6();
 sub_FFF06ECA();
 sub_FFF3EF3B('\x01');
 return;
}

/* @@ 0xFFF3EED3 sub_FFF3EED3 | 18B | ghidra | callers(5): sub_FFF07938, sub_FFF099E7, sub_FFF2076D, sub_FFF20979, sub_FFF20C2A */
void sub_FFF3EED3(void)
{
 int iVar1;
 iVar1 = sub_FFF3EC8D();
 if (iVar1 == 0) {
  sub_FFF3EDC7();
  sub_FFF06F11();
  sub_FFF3EF3B('\0');
  return;
 }
 sub_FFF3EEE5();
 return;
}

/* @@ 0xFFF3EEE5 sub_FFF3EEE5 | 19B | ghidra | callers(4): sub_FFF07938, sub_FFF222FA, sub_FFF2237E, sub_FFF3EED3 */
void sub_FFF3EEE5(void)
{
 sub_FFF3EDC7();
 sub_FFF3D9C6();
 sub_FFF06ECA();
 sub_FFF06F11();
 sub_FFF3EF3B('\x01');
 return;
}

/* @@ 0xFFF3EEF8 sub_FFF3EEF8 | 7B | ghidra | callers(17): sub_FFF08244, sub_FFF087F7, sub_FFF09B4C, sub_FFF09D0F, sub_FFF09D8E */
void sub_FFF3EEF8(void)
{
 sub_FFF3EA31();
 sub_FFF3EF3B('\0');
 return;
}

/* @@ 0xFFF3EEFF sub_FFF3EEFF | 3B | ghidra | callers(14): sub_FFF341BC, sub_FFF341FC, sub_FFF342B3, sub_FFF34336, sub_FFF34425 */
void sub_FFF3EEFF(void)
{
 sub_FFF3EA31();
 return;
}

/* @@ 0xFFF3EF02 sub_FFF3EF02 | 7B | ghidra | callers(0):  */
void sub_FFF3EF02(void)
{
 sub_FFF3EA31();
 sub_FFF3EF3B('\x01');
 return;
}

/* @@ 0xFFF3EF09 sub_FFF3EF09 | 12B | ghidra | callers(3): sub_FFF435B5, sub_FFF4361A, sub_FFF436F6 */
void sub_FFF3EF09(void)
{
 sub_FFF06EED();
 sub_FFF06F1B();
 sub_FFF3EF3B('\x01');
 return;
}

/* @@ 0xFFF3EF15 sub_FFF3EF15 | 38B | ghidra | callers(10): sub_FFF2A90F, sub_FFF2A9CC, sub_FFF2AB96, sub_FFF2AC55, sub_FFF2ACBA */
void sub_FFF3EF15(void)
{
 sub_FFF3E8D8();
 sub_FFF3E934();
 sub_FFF3EA12();
 sub_FFF3ED2C();
 sub_FFF3C4DD();
 sub_FFF3C51B();
 sub_FFF3D9D0();
 sub_FFF06EED();
 sub_FFF06F1B();
 sub_FFF06EFF();
 sub_FFF3F28A('\x01');
 sub_FFF3F511();
 DAT_0000d5ab = DAT_0000d5ab | 0xf0;
 return;
}

/* @@ 0xFFF3EF3B sub_FFF3EF3B | 23B | ghidra | callers(10): sub_FFF3EB9F, sub_FFF3EBF0, sub_FFF3EC46, sub_FFF3EEC4, sub_FFF3EED3 */
void sub_FFF3EF3B(char param_1)
{
 sub_FFF3F28A(param_1);
 sub_FFF3F511();
 DAT_0000d5ab = DAT_0000d5ab | 0xf0;
 return;
}

/* @@ 0xFFF3EF52 sub_FFF3EF52 | 44B | ghidra | callers(2): sub_FFF20A0A, sub_FFF23B50 */
undefined4 sub_FFF3EF52(void)
{
 bool bVar1;
 if (((DAT_0000d5a8 & 0x80) == 0) && ((DAT_0000d5a8 & 0x40) == 0)) {
  bVar1 = sub_FFF4C9E2();
  if (!bVar1) {
   return 0;
  }
  sub_FFF10FAE(0x46,'\x01',0);
 }
 return 1;
}

/* @@ 0xFFF3EF7E sub_FFF3EF7E | 67B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF3EF7E(void)
{
 byte bVar2;
 int iVar1;
 bool bVar3;
 if ((DAT_0000bf33 != '\0') || (bVar2 = sub_FFF36DC8(), bVar2 == 2)) {
  iVar1 = sub_FFF4CB17();
  if ((iVar1 == 0) && (DAT_0000e9df != '\0')) {
   bVar3 = sub_FFF4CAF6();
  }
  else {
   bVar3 = true;
  }
  if (bVar3 != false) {
   sub_FFF367E2();
   sub_FFF3EFFB('\0');
   sub_FFF56FD5('\0');
   return;
  }
 }
 return;
}

/* @@ 0xFFF3EFC1 sub_FFF3EFC1 | 48B | ghidra | callers(8): sub_FFF3EFFB, sub_FFF3F0DB, sub_FFF4CAF6, sub_FFF4CB7D, sub_FFF4D040 */
void sub_FFF3EFC1(void)
{
 sub_FFF3E934();
 sub_FFF4C9E8();
 DAT_0000d3be = DAT_0000d3be & 0x3f;
 DAT_0000d408 = DAT_0000d408 & 0x1f;
 sub_FFF3D9C6();
 sub_FFF06ECA();
 sub_FFF06F11();
 sub_FFF3EF02();
 return;
}

/* @@ 0xFFF3EFEA sub_FFF3EFEA | 13B | ghidra | callers(12): sub_FFF4CB7D, sub_FFF4CC77, sub_FFF4CC86, sub_FFF4CCA9, sub_FFF4CCC5 */
void sub_FFF3EFEA(void)
{
 sub_FFF3E934();
 sub_FFF3EA12();
 sub_FFF4CA6D();
 sub_FFF3EEFF();
 return;
}

/* @@ 0xFFF3EFF7 sub_FFF3EFF7 | 4B | ghidra | callers(1): sub_FFF3EA31 */
void sub_FFF3EFF7(void)
{
 sub_FFF4CAAB();
 return;
}

/* @@ 0xFFF3EFFB sub_FFF3EFFB | 224B | ghidra | callers(12): sub_FFF07B3A, sub_FFF07CB4, sub_FFF07E0E, sub_FFF20A0A, sub_FFF21EF0 */
void sub_FFF3EFFB(char param_1)
{
 char cVar2;
 undefined1 *puVar1;
 undefined1 *puVar3;
 int iVar4;
 if (param_1 != DAT_0000bf33) {
  sub_FFF3A18B();
  sub_FFF368A8();
  sub_FFF17D3C();
  sub_FFF6626B();
  sub_FFF6F173();
  sub_FFF688F6();
  if (param_1 == '\0') {
   sub_FFF5A839('\0');
   DAT_0000bf33 = param_1;
   sub_FFF3C392();
   puVar3 = &DAT_0000bb6c;
   puVar1 = &DAT_0000d3be;
   for (iVar4 = 0x49; iVar4 != 0; iVar4 = iVar4 + -1) {
    *puVar1 = *puVar3;
    puVar1 = puVar1 + 1;
    puVar3 = puVar3 + 1;
   }
   _DAT_0000d407 = DAT_0000bbb5;
   puVar1 = &DAT_0000bda3;
   puVar3 = &DAT_0000bdeb;
   for (iVar4 = 0x18; iVar4 != 0; iVar4 = iVar4 + -1) {
    *puVar1 = *puVar3;
    puVar1 = puVar1 + 1;
    puVar3 = puVar3 + 1;
   }
   sub_FFF3EF15();
   sub_FFF3AD28();
   if (DAT_0000c0d9 == 0x18) {
    sub_FFF3E76F();
   }
  }
  else {
   puVar3 = &DAT_0000d3be;
   puVar1 = &DAT_0000bb6c;
   for (iVar4 = 0x49; iVar4 != 0; iVar4 = iVar4 + -1) {
    *puVar1 = *puVar3;
    puVar1 = puVar1 + 1;
    puVar3 = puVar3 + 1;
   }
   DAT_0000bbb5 = _DAT_0000d407;
   puVar1 = &DAT_0000bdeb;
   puVar3 = &DAT_0000bda3;
   for (iVar4 = 0x18; iVar4 != 0; iVar4 = iVar4 + -1) {
    *puVar1 = *puVar3;
    puVar1 = puVar1 + 1;
    puVar3 = puVar3 + 1;
   }
   DAT_0000bf33 = param_1;
   sub_FFF3C37C();
   sub_FFF3EFC1();
   sub_FFF287BA(DAT_0000c0d9);
   cVar2 = sub_FFF2165E();
   if (cVar2 != '\0') {
    sub_FFF24EDF(2,0x46);
   }
   sub_FFF4D82A();
  }
  sub_FFF0F3E5();
 }
 return;
}

/* @@ 0xFFF3F0DB sub_FFF3F0DB | 154B | ghidra | callers(3): sub_FFF367FC, sub_FFF36D5D, sub_FFF36D8F */
void sub_FFF3F0DB(char param_1,char param_2)
{
 undefined1 *puVar1;
 undefined1 *puVar2;
 int iVar3;
 if (param_2 == '\0') {
  puVar2 = &DAT_0000d3be;
  puVar1 = &DAT_0000bb6c;
  for (iVar3 = 0x49; iVar3 != 0; iVar3 = iVar3 + -1) {
   *puVar1 = *puVar2;
   puVar1 = puVar1 + 1;
   puVar2 = puVar2 + 1;
  }
  DAT_0000bbb5 = _DAT_0000d407;
  puVar1 = &DAT_0000bdeb;
  puVar2 = &DAT_0000bda3;
  for (iVar3 = 0x18; iVar3 != 0; iVar3 = iVar3 + -1) {
   *puVar1 = *puVar2;
   puVar1 = puVar1 + 1;
   puVar2 = puVar2 + 1;
  }
  DAT_0000bf33 = 1;
  sub_FFF3C3AD(param_1,'\0');
  sub_FFF3EFC1();
 }
 else {
  puVar2 = &DAT_0000bb6c;
  puVar1 = &DAT_0000d3be;
  for (iVar3 = 0x49; iVar3 != 0; iVar3 = iVar3 + -1) {
   *puVar1 = *puVar2;
   puVar1 = puVar1 + 1;
   puVar2 = puVar2 + 1;
  }
  _DAT_0000d407 = DAT_0000bbb5;
  puVar1 = &DAT_0000bda3;
  puVar2 = &DAT_0000bdeb;
  for (iVar3 = 0x18; iVar3 != 0; iVar3 = iVar3 + -1) {
   *puVar1 = *puVar2;
   puVar1 = puVar1 + 1;
   puVar2 = puVar2 + 1;
  }
  DAT_0000bf33 = 0;
  sub_FFF3C3AD(param_1,param_2);
  sub_FFF3EF15();
 }
 sub_FFF0F3E5();
 return;
}

