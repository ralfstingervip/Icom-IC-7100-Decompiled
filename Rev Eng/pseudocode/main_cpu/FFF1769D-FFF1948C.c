/* @@ 0xFFF1769D sub_FFF1769D | 475B | ghidra | callers(1): sub_FFF28C7C */
void sub_FFF1769D(void)
{
 byte bVar1;
 uint uVar2;
 byte bVar3;
 byte bVar4;
 int iVar5;
 undefined1 *puVar6;
 uint uVar7;
 uint uVar8;
 bool bVar9;
 bool bVar10;
 double dVar11;
 sub_FFF17882();
 sub_FFF1793F();
 sub_FFF17D8D();
 sub_FFF17DE2();
 sub_FFF179CE();
 bVar3 = DAT_0000d5a9;
 if (((DAT_0000da92 & 0x80) == 0) && ((DAT_00008912 & 0x80) == 0)) {
  bVar3 = DAT_0000d5a8 & 0x10;
  bVar9 = (DAT_0000d5aa & 8) != 0;
  if (((DAT_0000a8b4 & 0x20) == 0 && (DAT_0000a8b5 & 4) == 0) && (DAT_0000a8b5 & 2) == 0) {
   DAT_0000d5a8 = DAT_0000d5a8 & 0xef;
  }
  else {
   DAT_0000d5a8 = DAT_0000d5a8 | 0x10;
  }
  iVar5 = sub_FFF3F752(DAT_0000d5e8);
  bVar1 = (&LAB_fff9ae7c)[(byte)(&DAT_0000c2ba)[iVar5]];
  uVar2 = (uint)bVar1;
  if (uVar2 != DAT_0000a8b3) {
   puVar6 = &DAT_0000a8a4;
   DAT_0000a8b3 = bVar1;
   for (iVar5 = 0xc; iVar5 != 0; iVar5 = iVar5 + -1) {
    *puVar6 = 0;
    puVar6 = puVar6 + 1;
   }
   DAT_0000a8b0 = '\0';
   DAT_0000a8b1 = 0;
   DAT_0000a8b2 = 0;
   DAT_0000d9fe._1_1_ = 0;
  }
  bVar10 = (DAT_0000d5a8 & 0x10) != 0;
  if (uVar2 == 0) {
   if (bVar10) {
    DAT_0000d5aa = DAT_0000d5aa | 0xc;
   }
   else {
    DAT_0000d5aa = DAT_0000d5aa & 0xf3;
   }
  }
  else {
   bVar4 = (&DAT_0000a8a4)[DAT_0000a8b2] | bVar10;
   (&DAT_0000a8a4)[DAT_0000a8b2] = bVar4;
   if (3 < (byte)DAT_0000d9fe) {
    if ((byte)DAT_0000d9fe < 8) {
     dVar11 = sub_FFF7BCA1((uint)(byte)DAT_0000d9fe);
     dVar11 = sub_FFF7B834(dVar11,4.0);
     uVar7 = sub_FFF7BCD1(dVar11);
     DAT_0000d9fe._1_1_ = (byte)uVar7;
    }
    else {
     DAT_0000d9fe._1_1_ = 4;
    }
    uVar8 = DAT_0000a8b2 + 1;
    uVar7 = uVar8;
    if (uVar2 != 0 && (uVar2 != 0x80000000 || uVar8 != 0xffffffff)) {
     uVar7 = uVar8 / uVar2;
    }
    DAT_0000a8b2 = (char)uVar8 - (char)uVar7 * bVar1;
    DAT_0000a8b1 = (&DAT_0000a8a4)[DAT_0000a8b2];
    DAT_0000a8b0 = (bVar4 + DAT_0000a8b0) - DAT_0000a8b1;
    (&DAT_0000a8a4)[DAT_0000a8b2] = 0;
   }
   if ((DAT_0000a8b1 & 1) == 0) {
    DAT_0000d5aa = DAT_0000d5aa & 0xf7;
   }
   else {
    DAT_0000d5aa = DAT_0000d5aa | 8;
   }
   if (DAT_0000a8b0 == '\0') {
    DAT_0000d5aa = DAT_0000d5aa & 0xfb;
   }
   else {
    DAT_0000d5aa = DAT_0000d5aa | 4;
   }
  }
  if (((bVar10) && (bVar3 == 0)) && ((DAT_0000d5a8 & 0x80) == 0)) {
   DAT_0000d5aa = DAT_0000d5aa | 2;
  }
  bVar3 = DAT_0000d5a9;
  if ((DAT_0000d5aa & 8) == 0) {
   if (bVar9) {
    if ((DAT_0000d5a9 & 0x10) == 0) {
     DAT_0000d5a9 = DAT_0000d5a9 & 0xdf;
     return;
    }
    DAT_0000d9fc._1_1_ = 0;
    return;
   }
   if (((DAT_0000d5a9 & 0x20) != 0) && (3 < (byte)DAT_0000d9fc)) {
    bVar3 = DAT_0000d5a9 & 0xcf;
   }
  }
  else if ((!bVar9) && (bVar3 = DAT_0000d5a9 | 0x20, (DAT_0000d5aa & 2) != 0)) {
   DAT_0000d5aa = DAT_0000d5aa & 0xfd;
   DAT_0000d5a9 = DAT_0000d5a9 | 0x30;
   return;
  }
 }
 DAT_0000d5a9 = bVar3;
 return;
}

/* @@ 0xFFF17878 sub_FFF17878 | 10B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF17878(void)
{
 DAT_0000a8b4 = 0;
 return;
}

/* @@ 0xFFF17882 sub_FFF17882 | 179B | ghidra | callers(1): sub_FFF1769D */
void sub_FFF17882(void)
{
 bool bVar1;
 bool bVar2;
 byte bVar3;
 bool bVar4;
 byte local_c;
 byte local_4;
 bVar1 = (DAT_0000b5ba & 0x10) != 0 || (DAT_0000ab04 & 0x40) != 0;
 if (bVar1) {
  local_c = DAT_0000b5ba;
 }
 else {
  local_c = DAT_0000b5ba & 0xef;
 }
 bVar2 = (local_c & 0x20) != 0 || (DAT_0000ab04 & 0x80) != 0;
 if (!bVar2) {
  local_c = local_c & 0xdf;
 }
 bVar4 = DAT_0000c403 == '\0';
 if (bVar4) {
  local_c = 0;
 }
 if (((DAT_0000b5b9 & 0x20) != 0 || (local_c & 0x40) != 0) || !bVar4 && bVar1) {
  local_4 = 0x80;
 }
 else {
  local_4 = 0;
 }
 if (((DAT_0000b5b9 & 0x10) != 0 || (local_c & 0x80) != 0) || !bVar4 && bVar2) {
  local_4 = local_4 | 0x40;
 }
 bVar3 = DAT_0008c042;
 if ((bVar3 & 0x80) == 0) {
  local_4 = local_4 | 0x20;
 }
 DAT_0000a8b4 = local_4;
 if (local_4 == 0) {
  return;
 }
 sub_FFF17D3C();
 sub_FFF17D5D();
 sub_FFF0A053();
 sub_FFF05D70();
 sub_FFF24386();
 return;
}

/* @@ 0xFFF17935 sub_FFF17935 | 10B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF17935(void)
{
 DAT_0000a8b5 = 0;
 return;
}

/* @@ 0xFFF1793F sub_FFF1793F | 143B | ghidra | callers(1): sub_FFF1769D */
void sub_FFF1793F(void)
{
 byte bVar1;
 byte local_4;
 bVar1 = DAT_0000a8b4;
 if (DAT_0000c401 != '\0') {
  if ((DAT_0000a8b4 & 0x80) == 0) {
   bVar1 = DAT_0000a8b4 & 0xbf;
  }
  else {
   bVar1 = DAT_0000a8b4 | 0x40;
  }
  if ((DAT_0000a8b4 & 0x40) == 0) {
   bVar1 = bVar1 & 0x7f;
  }
  else {
   bVar1 = bVar1 | 0x80;
  }
 }
 local_4 = DAT_0000a8b5;
 if (DAT_0000c402 == '\0') {
  if ((DAT_0000a8b4 & 0x80) == 0) {
   local_4 = DAT_0000a8b5 & 0xfd;
  }
  else {
   local_4 = DAT_0000a8b5 | 2;
  }
 }
 else if (DAT_0000c402 == '\x01') {
  if ((bVar1 & 0x40) == 0) {
   local_4 = DAT_0000a8b5 & 0xfd;
  }
  else {
   local_4 = DAT_0000a8b5 | 2;
  }
  if ((local_4 & 0x80) == 0 && (local_4 & 0x20) == 0) {
   if ((bVar1 & 0x80) == 0) {
    local_4 = local_4 & 0x7f;
   }
   else {
    local_4 = local_4 | 0x80;
   }
  }
 }
 else {
  if ((DAT_0000a8b5 & 0x80) == 0 && (DAT_0000a8b5 & 0x40) == 0) {
   if ((DAT_0000a8b5 & 0x20) == 0) {
    if ((bVar1 & 0x80) == 0) {
     local_4 = DAT_0000a8b5 & 0x7f;
    }
    else {
     local_4 = DAT_0000a8b5 | 0x80;
    }
   }
   if ((local_4 & 0x10) == 0) {
    if ((bVar1 & 0x40) == 0) {
     local_4 = local_4 & 0xbf;
    }
    else {
     local_4 = local_4 | 0x40;
    }
   }
  }
  local_4 = local_4 & 0xfd;
 }
 DAT_0000a8b5 = local_4;
 return;
}

/* @@ 0xFFF179CE sub_FFF179CE | 130B | ghidra | callers(1): sub_FFF1769D */
void sub_FFF179CE(void)
{
 ushort uVar1;
 bool bVar2;
 byte local_4;
 local_4 = DAT_0000a8b5;
 if ((DAT_0000a8b5 & 8) == 0) {
  bVar2 = (DAT_0000a8b5 & 0x20) != 0;
  if (bVar2 || (DAT_0000a8b5 & 0x10) != 0) {
   if (bVar2) {
    uVar1 = DAT_00002cd0;
   }
   else {
    uVar1 = DAT_00002cd2;
   }
   if (DAT_000036ec < uVar1) {
    return;
   }
   local_4 = DAT_0000a8b5 & 0xfb | 8;
  }
  else {
   bVar2 = (DAT_0000a8b5 & 0x80) != 0;
   if (!bVar2 && (DAT_0000a8b5 & 0x40) == 0) {
    return;
   }
   if (bVar2) {
    local_4 = DAT_0000a8b5 & 0x7f | 0x20;
   }
   else {
    local_4 = DAT_0000a8b5 & 0xbf | 0x10;
   }
   local_4 = local_4 | 4;
  }
  DAT_000036ec = 0;
 }
 else if (DAT_00002cd0 <= DAT_000036ec) {
  local_4 = DAT_0000a8b5 & 199;
 }
 DAT_0000a8b5 = local_4;
 return;
}

/* @@ 0xFFF17A50 sub_FFF17A50 | 45B | ghidra | callers(1): sub_FFF1C774 */
void sub_FFF17A50(void)
{
 char *pcVar1;
 int iVar2;
 undefined **ppuVar3;
 char *pcVar4;
 int iVar5;
 iVar5 = 4;
 ppuVar3 = &PTR_aCqTestCqTestDe_fff7f1f4;
 pcVar4 = &DAT_0000be1b;
 do {
  pcVar1 = pcVar4;
  for (iVar2 = 0x46; iVar2 != 0; iVar2 = iVar2 + -1) {
   *pcVar1 = ' ';
   pcVar1 = pcVar1 + 1;
  }
  pcVar1 = *ppuVar3;
  ppuVar3 = ppuVar3 + 1;
  sub_FFF1AB07(pcVar4,pcVar1);
  iVar5 = iVar5 + -1;
  pcVar4 = pcVar4 + 0x46;
 } while (iVar5 != 0);
 return;
}

/* @@ 0xFFF17A7D sub_FFF17A7D | 11B | ghidra | callers(1): sub_FFF1C774 */
void sub_FFF17A7D(void)
{
 DAT_0000c10b = 1;
 return;
}

/* @@ 0xFFF17A88 sub_FFF17A88 | 96B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF17A88(void)
{
 DAT_0000a85e = 0;
 sub_FFF17B50();
 sub_FFF17ABA();
 return;
}

/* @@ 0xFFF17A96 sub_FFF17A96 | 36B | ghidra | callers(0):  */
void sub_FFF17A96(void)
{
 DAT_0000a8a3 = 0;
 DAT_0000a8a0 = 0;
 DAT_0000a8a1 = 0;
 DAT_0000a8a2 = 0x40;
 return;
}

/* @@ 0xFFF17ABA sub_FFF17ABA | 46B | ghidra | callers(0):  */
void sub_FFF17ABA(void)
{
 int iVar1;
 uint uVar2;
 uVar2 = 1;
 do {
  iVar1 = sub_FFF17B1A(uVar2);
  if (iVar1 != 0) break;
  uVar2 = uVar2 + 1 & 0xff;
 } while (uVar2 < 5);
 DAT_0000a859 = (undefined1)uVar2;
 if (iVar1 == 0) {
  DAT_0000a859 = 0;
 }
 DAT_0000a85a = (char)iVar1 + -1;
 return;
}

/* @@ 0xFFF17AE8 sub_FFF17AE8 | 50B | ghidra | callers(3): sub_FFF08AFC, sub_FFF2D263, sub_FFF2D26F */
uint sub_FFF17AE8(uint param_1)
{
 int iVar1;
 uint uVar2;
 uVar2 = param_1 & 0xff;
 if ((DAT_0000a859 == 0) || (DAT_0000a859 == uVar2)) {
  iVar1 = sub_FFF17B1A(uVar2);
  if (iVar1 == 0) {
   uVar2 = 0;
  }
  param_1 = iVar1 - 1;
  DAT_0000a85a = (undefined1)param_1;
  DAT_0000a859 = (byte)uVar2;
 }
 return param_1;
}

/* @@ 0xFFF17B1A sub_FFF17B1A | 15B | ghidra | callers(2): sub_FFF17A88, sub_FFF17AE8 */
int sub_FFF17B1A(uint param_1)
{
 char *pcVar1;
 char cVar2;
 pcVar1 = sub_FFF17B85(param_1 & 0xff);
 cVar2 = sub_FFF1B259(pcVar1,'F','*');
 return (int)cVar2;
}

/* @@ 0xFFF17B29 sub_FFF17B29 | 20B | ghidra | callers(1): sub_FFF17B95 */
void sub_FFF17B29(void)
{
 ushort uVar1;
 uVar1 = DAT_0000c3fa + 1;
 DAT_0000c3fa = (ushort)(9999 < uVar1) * 9999 + (9999 >= uVar1) * uVar1;
 return;
}

/* @@ 0xFFF17B3D sub_FFF17B3D | 19B | ghidra | callers(1): sub_FFF2351D */
void sub_FFF17B3D(void)
{
 short sVar1;
 sVar1 = DAT_0000c3fa + -1;
 DAT_0000c3fa = (ushort)(sVar1 == 0) + (ushort)(sVar1 != 0) * sVar1;
 return;
}

/* @@ 0xFFF17B50 sub_FFF17B50 | 53B | ghidra | callers(6): sub_FFF17A88, sub_FFF17B95, sub_FFF17D3C, sub_FFF17E1C, sub_FFF2351D */
void sub_FFF17B50(void)
{
 if (((DAT_0000a85e & 0x40) == 0) || (DAT_0000a85b != DAT_0000a859)) {
  DAT_00002cce = DAT_0000c3fa;
 }
 else {
  DAT_00002cce = DAT_00002cd6;
 }
 return;
}

/* @@ 0xFFF17B85 sub_FFF17B85 | 16B | ghidra | callers(7): sub_FFF08AFC, sub_FFF0B216, sub_FFF17B1A, sub_FFF17C50, sub_FFF2D0AE */
undefined1 * sub_FFF17B85(uint param_1)
{
 return &DAT_0000be1b + ((param_1 & 0xff) - 1) * 0x46;
}

/* @@ 0xFFF17B95 sub_FFF17B95 | 146B | ghidra | callers(3): sub_FFF17D8D, sub_FFF23499, sub_FFF234F5 */
int sub_FFF17B95(char param_1)
{
 bool bVar1;
 int iVar2;
 iVar2 = 0;
 if ((DAT_0000c0d9 != 0xcc) && (bVar1 = sub_FFF17C50(param_1), bVar1)) {
  iVar2 = 1;
 }
 if ((iVar2 != 0) && (param_1 == '\0')) {
  sub_FFF17D5D();
  DAT_00000654 = &DAT_0000a8b6;
  DAT_0000a85c = 0;
  DAT_00002cd6 = DAT_0000c3fa;
  if ((DAT_0000a859 != '\0') && (DAT_0000a85b == DAT_0000c3f9)) {
   sub_FFF17B29();
  }
  DAT_0000a85e = DAT_0000a85e & 0xe1 | 0xc0;
  sub_FFF17B50();
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
 }
 return iVar2;
}

/* @@ 0xFFF17C27 sub_FFF17C27 | 41B | ghidra | callers(1): sub_FFF0887C */
void sub_FFF17C27(void)
{
 sub_FFF17D3C();
 DAT_0000a8a3 = DAT_0000a8a3 | 0xc0;
 DAT_0000a85e = DAT_0000a85e & 0xe1;
 return;
}

/* @@ 0xFFF17C50 sub_FFF17C50 | 148B | ghidra | callers(1): sub_FFF17B95 */
bool sub_FFF17C50(char param_1)
{
 undefined1 *puVar1;
 char *pcVar2;
 undefined1 *puVar3;
 uint uVar4;
 uint uVar5;
 undefined1 *puVar6;
 uint uVar7;
 bool bVar8;
 uVar7 = 0x46;
 puVar1 = sub_FFF17B85((uint)DAT_0000a85b);
 pcVar2 = puVar1 + 0x45;
 do {
  if (*pcVar2 != ' ') break;
  uVar7 = uVar7 - 1 & 0xff;
  pcVar2 = pcVar2 + -1;
 } while (uVar7 != 0);
 bVar8 = uVar7 != 0;
 if ((bVar8) && (param_1 == '\0')) {
  puVar6 = &DAT_0000a8b6;
  if (DAT_0000a85b == DAT_0000a859) {
   puVar3 = &DAT_0000a8b6;
   uVar5 = (uint)DAT_0000a85a;
   puVar6 = puVar1;
   for (uVar4 = uVar5; uVar4 != 0; uVar4 = uVar4 - 1) {
    *puVar3 = *puVar6;
    puVar3 = puVar3 + 1;
    puVar6 = puVar6 + 1;
   }
   puVar6 = sub_FFF17CE4(&DAT_0000a8b6 + uVar5);
   puVar1 = puVar1 + uVar5 + 1;
   uVar7 = (uVar7 - uVar5) - 1;
  }
  puVar3 = puVar6;
  for (uVar5 = uVar7 & 0xff; uVar5 != 0; uVar5 = uVar5 - 1) {
   *puVar3 = *puVar1;
   puVar3 = puVar3 + 1;
   puVar1 = puVar1 + 1;
  }
  DAT_0000a85d = (char)puVar6 + (char)uVar7 + 'J';
 }
 return bVar8;
}

/* @@ 0xFFF17CE4 sub_FFF17CE4 | 88B | ghidra | callers(1): sub_FFF17C50 | strings: 0123456789OA2345678NTA2345678NO12345678N */
undefined1 * sub_FFF17CE4(undefined1 *param_1)
{
 uint uVar1;
 byte bVar2;
 byte *pbVar3;
 byte bVar4;
 uint uVar5;
 undefined1 *puVar6;
 byte local_c [4];
 uVar1 = (uint)DAT_0000c3f8;
 sub_FFF1A9E2(local_c,(uint)DAT_0000c3fa);
 pbVar3 = local_c;
 bVar4 = 4;
 if (DAT_0000c3fa < 1000) {
  bVar4 = 3;
  pbVar3 = local_c;
 }
 do {
  if ((bVar4 & 1) == 0) {
   uVar5 = (int)(uint)*pbVar3 >> 4;
  }
  else {
   bVar2 = *pbVar3;
   pbVar3 = pbVar3 + 1;
   uVar5 = bVar2 & 0xf;
  }
  bVar4 = bVar4 - 1;
  puVar6 = param_1 + 1;
  *param_1 = (&DAT_fff9ad4a)[uVar5 + uVar1 * 10];
  param_1 = puVar6;
 } while (bVar4 != 0);
 return puVar6;
}

/* @@ 0xFFF17D3C sub_FFF17D3C | 33B | ghidra | callers(10): sub_FFF08AFC, sub_FFF17882, sub_FFF17C27, sub_FFF17E1C, sub_FFF23553 */
void sub_FFF17D3C(void)
{
 if ((DAT_0000a85e & 0x80) != 0) {
  DAT_0000a85e = DAT_0000a85e & 0x3f;
  sub_FFF17B50();
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
 }
 return;
}

/* @@ 0xFFF17D5D sub_FFF17D5D | 48B | ghidra | callers(6): sub_FFF0887C, sub_FFF17882, sub_FFF17B95, sub_FFF17DE2, sub_FFF28FBC */
void sub_FFF17D5D(void)
{
 DAT_0000a8a0 = 0;
 DAT_0000a8a1 = 0;
 DAT_0000a8a2 = 0x40;
 if ((DAT_0000a8a3 & 0x80) != 0) {
  DAT_0000a8a3 = DAT_0000a8a3 & 0x3f;
 }
 return;
}

/* @@ 0xFFF17D8D sub_FFF17D8D | 85B | ghidra | callers(1): sub_FFF1769D */
void sub_FFF17D8D(void)
{
 int iVar1;
 ushort uVar2;
 if ((DAT_0000a85e & 0x80) != 0) {
  sub_FFF17DFC();
  if ((DAT_0000a85e & 0x40) != 0) {
   sub_FFF17E1C();
   return;
  }
  if ((DAT_0000a85e & 4) == 0) {
   uVar2 = (ushort)DAT_0000c3fe * 10;
   iVar1 = sub_FFF36DD6();
   if (iVar1 == 0) {
    if (uVar2 <= DAT_00003708) {
     sub_FFF17B95('\0');
    }
   }
   else if (uVar2 <= DAT_00003708) {
    DAT_00003708 = uVar2;
    return;
   }
  }
 }
 return;
}

/* @@ 0xFFF17DE2 sub_FFF17DE2 | 227B | ghidra | callers(1): sub_FFF1769D */
void sub_FFF17DE2(void)
{
 if (((DAT_0000a8a3 & 0x80) == 0) || (sub_FFF17DFC(), (DAT_0000a8a3 & 0x40) == 0)) {
  return;
 }
 sub_FFF17F4A();
 return;
}

/* @@ 0xFFF17DFC sub_FFF17DFC | 32B | ghidra | callers(2): sub_FFF17D8D, sub_FFF17DE2 */
void sub_FFF17DFC(void)
{
 if (((DAT_0000a85e & 4) != 0) && (DAT_00002cd4 <= DAT_000036ee)) {
  DAT_0000a85e = DAT_0000a85e & 0xfb;
 }
 return;
}

/* @@ 0xFFF17E1C sub_FFF17E1C | 194B | ghidra | callers(1): sub_FFF17D8D */
void sub_FFF17E1C(void)
{
 byte bVar1;
 byte *pbVar2;
 byte bVar3;
 bool bVar4;
 if ((DAT_0000a85e & 4) == 0) {
  if ((DAT_0000a85e & 2) != 0) {
   sub_FFF17F05();
   return;
  }
  bVar4 = (DAT_0000a85e & 0x10) != 0;
  bVar3 = 0;
  if ((bool)(~((DAT_0000a85e & 8) != 0) & bVar4)) {
   bVar3 = 2;
  }
  while (DAT_0000a85c != DAT_0000a85d) {
   DAT_0000a85c = DAT_0000a85c + '\x01';
   pbVar2 = DAT_00000654 + 1;
   bVar1 = *DAT_00000654;
   DAT_0000d5ab = DAT_0000d5ab | 0x10;
   DAT_00000654 = pbVar2;
   if (bVar1 != 0x5e) {
    if (bVar1 == 0x20) goto LAB_fff17ea1;
    pbVar2 = sub_FFF18013(bVar1);
    if (pbVar2 != (byte *)0x0) {
     DAT_0000a85e = DAT_0000a85e | 2;
     DAT_00000658 = pbVar2;
    }
    DAT_0000a85e = DAT_0000a85e & 0xef;
    if (bVar3 == 0) goto LAB_fff17eb1;
    goto LAB_fff17eac;
   }
   DAT_0000a85e = DAT_0000a85e | 8;
  }
  DAT_0000a85e = DAT_0000a85e & 0xbf;
LAB_fff17ea1:
  bVar3 = 7;
  if (bVar4) {
   bVar3 = 6;
  }
  DAT_0000a85e = DAT_0000a85e & 0xe7;
LAB_fff17eac:
  sub_FFF17EDE(bVar3);
LAB_fff17eb1:
  if ((DAT_0000a85e & 0x40) == 0) {
   if ((DAT_0000a85e & 0x20) == 0) {
    sub_FFF17D3C();
    return;
   }
   sub_FFF17B50();
   DAT_00003708 = 0;
   DAT_0000d5ab = DAT_0000d5ab | 0x10;
   return;
  }
 }
 return;
}

/* @@ 0xFFF17EDE sub_FFF17EDE | 39B | ghidra | callers(2): sub_FFF17DE2, sub_FFF17E1C */
void sub_FFF17EDE(byte param_1)
{
 DAT_00002cd4 = (ushort)param_1 * DAT_00002cd0;
 DAT_000036ee = 0;
 DAT_0000a85e = DAT_0000a85e | 4;
 return;
}

/* @@ 0xFFF17F05 sub_FFF17F05 | 69B | ghidra | callers(2): sub_FFF17DE2, sub_FFF17E1C */
void sub_FFF17F05(void)
{
 char *pcVar1;
 byte local_4;
 local_4 = DAT_0000a8b5;
 if ((DAT_0000a8b5 & 0x20) == 0 && (DAT_0000a8b5 & 0x10) == 0) {
  pcVar1 = DAT_00000658 + 1;
  if (*DAT_00000658 == '\x01') {
   local_4 = DAT_0000a8b5 | 0x80;
   DAT_00000658 = pcVar1;
  }
  else if (*DAT_00000658 == '\x02') {
   local_4 = DAT_0000a8b5 | 0x40;
   DAT_00000658 = pcVar1;
  }
  else {
   DAT_0000a85e = DAT_0000a85e & 0xfd | 0x10;
   DAT_00000658 = pcVar1;
  }
 }
 DAT_0000a8b5 = local_4;
 return;
}

/* @@ 0xFFF17F4A sub_FFF17F4A | 201B | ghidra | callers(0):  */
void sub_FFF17F4A(void)
{
 uint uVar1;
 byte bVar2;
 byte *pbVar3;
 uint uVar4;
 uint uVar5;
 byte bVar6;
 bool bVar7;
 if ((DAT_0000a85e & 4) == 0) {
  if ((DAT_0000a85e & 2) != 0) {
   sub_FFF17F05();
   return;
  }
  bVar7 = (DAT_0000a85e & 0x10) != 0;
  bVar6 = 0;
  uVar4 = (uint)DAT_0000a8a0;
  if ((bool)(~((DAT_0000a85e & 8) != 0) & bVar7)) {
   bVar6 = 2;
  }
  uVar1 = (uint)DAT_0000a8a1;
  uVar5 = (uint)DAT_0000a8a2;
  while (uVar4 != uVar1) {
   bVar2 = (&DAT_0000a85f)[uVar4];
   uVar4 = uVar4 + 1 & 0xff;
   if (uVar4 == 0x41) {
    uVar4 = 0;
   }
   uVar5 = (uVar4 - 1) - uVar1;
   if (uVar4 <= uVar1) {
    uVar5 = uVar5 + 0x41;
   }
   if (bVar2 != 0x5e) {
    DAT_0000a8a2 = (byte)uVar5;
    DAT_0000a8a0 = (byte)uVar4;
    if (bVar2 == 0x20) goto LAB_fff17fec;
    pbVar3 = sub_FFF18013(bVar2);
    if (pbVar3 != (byte *)0x0) {
     DAT_0000a85e = DAT_0000a85e | 2;
     DAT_00000658 = pbVar3;
    }
    DAT_0000a85e = DAT_0000a85e & 0xef;
    if (bVar6 == 0) goto LAB_fff17ffc;
    goto LAB_fff17ff7;
   }
   DAT_0000a85e = DAT_0000a85e | 8;
  }
  DAT_0000a8a3 = DAT_0000a8a3 & 0xbf;
  DAT_0000a8a2 = (byte)uVar5;
  DAT_0000a8a0 = (byte)uVar4;
LAB_fff17fec:
  bVar6 = 7;
  if (bVar7) {
   bVar6 = 6;
  }
  DAT_0000a85e = DAT_0000a85e & 0xe7;
LAB_fff17ff7:
  sub_FFF17EDE(bVar6);
LAB_fff17ffc:
  if ((DAT_0000a8a3 & 0x40) == 0) {
   sub_FFF17D5D();
   return;
  }
 }
 return;
}

/* @@ 0xFFF18013 sub_FFF18013 | 48B | ghidra | callers(2): sub_FFF17DE2, sub_FFF17E1C */
byte * sub_FFF18013(byte param_1)
{
 byte bVar1;
 byte *pbVar2;
 byte *pbVar3;
 if ((0x60 < param_1) && (param_1 < 0x7b)) {
  param_1 = param_1 - 0x20;
 }
 pbVar2 = &DAT_fff9ad7c;
 while( true ) {
  do {
   pbVar3 = pbVar2;
   bVar1 = *pbVar3;
   pbVar2 = pbVar3 + 1;
  } while (bVar1 < 0x20);
  if (bVar1 == param_1) break;
  if (bVar1 == 0xff) {
   return (byte *)0x0;
  }
  pbVar2 = pbVar3 + 2;
 }
 return pbVar3 + 1;
}

/* @@ 0xFFF18043 sub_FFF18043 | 31B | ghidra | callers(2): sub_FFF1B9B1, sub_FFF43542 */
void sub_FFF18043(void)
{
 uint uVar1;
 DAT_00002cd0 = 51000;
 uVar1 = (uint)DAT_0000c0d2 * 7 + 0xff;
 if (uVar1 != 0) {
  DAT_00002cd0 = (undefined2)(51000 / uVar1);
 }
 return;
}

/* @@ 0xFFF18062 sub_FFF18062 | 32B | ghidra | callers(3): sub_FFF1B9B1, sub_FFF3CC9F, sub_FFF43542 */
void sub_FFF18062(void)
{
 DAT_00002cd2 = (short)(((uint)DAT_0000c3ff * (uint)DAT_00002cd0) / 10);
 return;
}

/* @@ 0xFFF18082 sub_FFF18082 | 32B | ghidra | callers(3): sub_FFF1B9B1, sub_FFF3CCEA, sub_FFF43542 */
void sub_FFF18082(void)
{
 DAT_00002ccc = (short)(((uint)DAT_0000c41c * (uint)DAT_00002cd0) / 10);
 return;
}

/* @@ 0xFFF180A2 sub_FFF180A2 | 124B | ghidra | callers(2): sub_FFF1B771, sub_FFF1B9B1 */
void sub_FFF180A2(void)
{
 undefined1 *puVar1;
 undefined1 *puVar2;
 int iVar3;
 uint uVar4;
 sub_FFF175AE(0x1fbe0,&DAT_0000aa32,1);
 uVar4 = (uint)DAT_0000aa32;
 DAT_0000a8ff = DAT_0000aa32;
 if (7 < uVar4) {
  uVar4 = 0;
  DAT_0000a8ff = 0;
 }
 sub_FFF175AE((uint)(&DAT_0001de80 + uVar4 * 0xa0),&DAT_0000a900,0x99);
 puVar2 = &DAT_0000a900;
 puVar1 = &DAT_0000a999;
 for (iVar3 = 0x99; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = puVar2 + 1;
 }
 puVar2 = &DAT_0000a900;
 puVar1 = &DAT_0000d3be;
 for (iVar3 = 0x97; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = puVar2 + 1;
 }
 DAT_00002cd8 = 0;
 DAT_00002cda = 0;
 return;
}

/* @@ 0xFFF1811E sub_FFF1811E | 321B | ghidra | callers(2): sub_FFF182B7, sub_FFF28C7C */
undefined1 * sub_FFF1811E(undefined1 *param_1)
{
 uint uVar1;
 byte *pbVar2;
 bool bVar4;
 int iVar3;
 byte *pbVar5;
 undefined1 *puVar6;
 uint uVar7;
 uint uVar8;
 byte *pbVar9;
 byte *local_1c;
 byte *local_18;
 if (DAT_00002cda == '\0') {
  if ((DAT_00002cd8._0_1_ != '\0') || (0x18 < (byte)DAT_0000da31)) {
   DAT_0000da31._1_1_ = 0;
   iVar3 = sub_FFF7B5FB(&DAT_0000d3be,&DAT_0000a999,0x97);
   if (iVar3 == 0) {
    param_1 = (undefined1 *)0x0;
    if ((char)DAT_00002cd8 == '\0') {
     return (undefined1 *)0x0;
    }
   }
   else {
    param_1 = &DAT_0000a999;
    puVar6 = &DAT_0000d3be;
    for (iVar3 = 0x97; iVar3 != 0; iVar3 = iVar3 + -1) {
     *param_1 = *puVar6;
     param_1 = param_1 + 1;
     puVar6 = puVar6 + 1;
    }
    DAT_0000da62 = 0;
    DAT_00002cd8._1_1_ = '\x01';
   }
   if ((DAT_00002cd8._0_1_ != '\0') || (0xc < DAT_0000da62)) {
    puVar6 = (undefined1 *)sub_FFF1825F();
    return puVar6;
   }
  }
 }
 else if (DAT_0000da28 == '\0') {
  uVar1 = (uint)DAT_00002cdc;
  local_1c = &DAT_0000a900 + uVar1;
  pbVar9 = &DAT_0000a999 + uVar1;
  DAT_00002cdc = DAT_00002cdc + 0x20;
  uVar7 = 0x20;
  if (DAT_00002cde < 0x20) {
   uVar7 = (uint)DAT_00002cde;
  }
  uVar7 = uVar7 & 0xff;
  DAT_00002cde = DAT_00002cde - (short)uVar7;
  local_18 = pbVar9;
  if ((DAT_0000a8ff == DAT_0000aa32) &&
   (uVar7 = sub_FFF1AC14(&local_18,&local_1c,uVar7), (uVar7 & 0xff) == 0)) {
   param_1 = (undefined1 *)0x0;
  }
  else {
   pbVar2 = local_1c;
   pbVar5 = local_18;
   for (uVar8 = uVar7 & 0xff; uVar8 != 0; uVar8 = uVar8 - 1) {
    *pbVar2 = *pbVar5;
    pbVar2 = pbVar2 + 1;
    pbVar5 = pbVar5 + 1;
   }
   bVar4 = sub_FFF1754D((uint)(&DAT_0001de80 +
                (int)(local_18 +
                   ((uVar1 + (uint)DAT_0000a8ff * 0xa0) - (int)pbVar9))),local_18
             ,uVar7 & 0xff);
   param_1 = (undefined1 *)(uint)bVar4;
  }
  if (DAT_00002cde == 0) {
   if (DAT_0000a8ff != DAT_0000aa32) {
    DAT_0000aa32 = DAT_0000a8ff;
    bVar4 = sub_FFF1754D(0x1fbe0,&DAT_0000a8ff,1);
    param_1 = (undefined1 *)(uint)bVar4;
   }
   DAT_00002cda = 0;
   return param_1;
  }
 }
 return param_1;
}

/* @@ 0xFFF1825F sub_FFF1825F | 88B | ghidra | callers(1): sub_FFF1811E */
int sub_FFF1825F(void)
{
 int iVar1;
 DAT_00002cd8._1_1_ = 0;
 iVar1 = sub_FFF7B5FB(&DAT_0000a999,&DAT_0000a900,0x97);
 if (iVar1 != 0) {
  DAT_0000aa30 = DAT_0000aa30 + 1;
  if ((DAT_0000aa30 == 0) && (DAT_0000a8ff = DAT_0000a8ff + 1, 7 < DAT_0000a8ff)) {
   DAT_0000a8ff = 0;
  }
  _DAT_00002cdc = 0x99;
  DAT_00002cda = 1;
 }
 return iVar1;
}

/* @@ 0xFFF182B7 sub_FFF182B7 | 36B | ghidra | callers(4): sub_FFF17626, sub_FFF1C721, sub_FFF1C739, sub_FFF1C74E */
void sub_FFF182B7(undefined1 *param_1)
{
 while (DAT_00002cda != '\0') {
  param_1 = sub_FFF1811E(param_1);
 }
 DAT_00002cd8._0_1_ = 1;
 do {
  param_1 = sub_FFF1811E(param_1);
 } while (DAT_00002cda != '\0');
 DAT_00002cd8._0_1_ = 0;
 return;
}

/* @@ 0xFFF182DB sub_FFF182DB | 47B | ghidra | callers(1): sub_FFF17632 */
void sub_FFF182DB(void)
{
 undefined1 *puVar1;
 undefined1 *puVar2;
 int iVar3;
 puVar2 = &DAT_0000d3be;
 puVar1 = &DAT_0000a900;
 for (iVar3 = 0x97; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = puVar2 + 1;
 }
 puVar2 = &DAT_0000a900;
 puVar1 = &DAT_0000a999;
 for (iVar3 = 0x99; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = puVar2 + 1;
 }
 DAT_00002cd8 = 0;
 DAT_00002cda = 0;
 return;
}

/* @@ 0xFFF1830A sub_FFF1830A | 35B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF1830A(void)
{
 DAT_0000aa3a = DAT_0000aa3a & 0xf;
 DAT_0000aa3c = 0;
 sub_FFF197E9();
 return;
}

/* @@ 0xFFF1832D sub_FFF1832D | 139B | ghidra | callers(5): sub_FFF1B9B1, sub_FFF1CD23, sub_FFF28C7C, sub_FFF28ED0, sub_FFF28FBC */
void sub_FFF1832D(void)
{
 if ((DAT_0000d5ab & 0x20) != 0) {
  DAT_0000d5ab = DAT_0000d5ab & 0xdf;
  sub_FFF36740();
  sub_FFF1876A();
  sub_FFF18866();
  sub_FFF1892A();
  sub_FFF189E9();
  sub_FFF19816();
  sub_FFF19830();
  sub_FFF18B18();
  sub_FFF196F3();
 }
 if ((DAT_0000d5ab & 4) == 0) {
  return;
 }
 sub_FFF188D4();
 return;
}

/* @@ 0xFFF18362 sub_FFF18362 | 34B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF18362(void)
{
 undefined4 uVar1;
 uVar1 = sub_FFF18384(DAT_0000d5bb);
 DAT_00002ce0 = sub_FFF183A9((short)uVar1);
 DAT_00002ce2 = sub_FFF183B3(DAT_00002ce0);
 return;
}

/* @@ 0xFFF18384 sub_FFF18384 | 37B | ghidra | callers(1): sub_FFF18362 */
uint sub_FFF18384(char param_1)
{
 uint uVar1;
 if (param_1 == '\0') {
  param_1 = '\x01';
 }
 else if (param_1 == -1) {
  param_1 = -2;
 }
 uVar1 = sub_FFF1AB9A((uint)(byte)(param_1 - 1),(ushort *)&DAT_fff889be,(ushort *)&DAT_fff889c4,3);
 return uVar1;
}

/* @@ 0xFFF183A9 sub_FFF183A9 | 10B | ghidra | callers(1): sub_FFF18362 */
undefined2 sub_FFF183A9(undefined2 param_1)
{
 return param_1;
}

/* @@ 0xFFF183B3 sub_FFF183B3 | 10B | ghidra | callers(1): sub_FFF18362 */
undefined2 sub_FFF183B3(undefined2 param_1)
{
 return param_1;
}

/* @@ 0xFFF183BD sub_FFF183BD | 22B | ghidra | callers(3): sub_FFF1B9B1, sub_FFF3CA6F, sub_FFF4356F */
void sub_FFF183BD(void)
{
 uint uVar1;
 uVar1 = sub_FFF183E9((uint)DAT_0000c2b5._0_1_,(char)DAT_0000c2b5);
 DAT_000089c0 = (char)uVar1;
 return;
}

/* @@ 0xFFF183D3 sub_FFF183D3 | 22B | ghidra | callers(3): sub_FFF1B9B1, sub_FFF3CC89, sub_FFF4356F */
void sub_FFF183D3(void)
{
 uint uVar1;
 uVar1 = sub_FFF183E9((uint)DAT_0000c3fc,DAT_0000c3fd);
 DAT_000089c1 = (char)uVar1;
 return;
}

/* @@ 0xFFF183E9 sub_FFF183E9 | 55B | ghidra | callers(2): sub_FFF183BD, sub_FFF183D3 */
uint sub_FFF183E9(uint param_1,char param_2)
{
 uint uVar1;
 if ((((param_2 != '\0') && (0x60 < DAT_0000d5bb)) &&
   (uVar1 = param_1 & 0xff,
   param_1 = (uVar1 * *(ushort *)(&DAT_fff88908 + (uint)DAT_0000d5bb * 2)) / 0x100, uVar1 != 0))
  && (param_1 = param_1 & 0xff, param_1 == 0)) {
  param_1 = 1;
 }
 return param_1 & 0xff;
}

/* @@ 0xFFF18420 sub_FFF18420 | 23B | ghidra | callers(1): sub_FFF18437 */
uint sub_FFF18420(uint param_1)
{
 uint uVar1;
 uVar1 = sub_FFF1AB9A(param_1 & 0xff,(ushort *)L"",(ushort *)&DAT_fff88b0e,3);
 return uVar1 & 0xff;
}

/* @@ 0xFFF18437 sub_FFF18437 | 42B | ghidra | callers(1): sub_FFF1268F */
void sub_FFF18437(void)
{
 byte bVar1;
 char cVar3;
 uint uVar2;
 undefined1 uVar4;
 cVar3 = sub_FFF4382A('\0');
 uVar4 = 0;
 if (cVar3 == '\0') {
  if (DAT_0000c314 == '\0') {
   bVar1 = DAT_0000c315;
  }
  else {
   bVar1 = DAT_0000c316;
  }
  uVar2 = sub_FFF18420((uint)bVar1);
  uVar4 = (undefined1)uVar2;
 }
 DAT_00008d7e = uVar4;
 return;
}

/* @@ 0xFFF18461 sub_FFF18461 | 389B | ghidra | callers(1): sub_FFF1268F */
void sub_FFF18461(void)
{
 byte bVar1;
 bool bVar3;
 char cVar4;
 undefined4 uVar2;
 uint uVar5;
 undefined1 uVar6;
 undefined1 uVar7;
 bool bVar8;
 ushort local_18;
 bVar1 = (&DAT_fff9826a)[(DAT_0000d5f9 & 0xf) * 3];
 bVar3 = sub_FFF0E4BE(DAT_0000d5f9 & 0xf);
 uVar5 = 0;
 if (bVar3) {
  uVar5 = (uint)((DAT_0000d5fa & 0x80) != 0);
 }
 if ((bVar1 & 0x80) == 0) {
  bVar1 = 0;
 }
 else {
  bVar1 = (&DAT_fff9ae82)[(byte)(&DAT_0000c31a)[uVar5]];
 }
 uVar7 = 0;
 bVar3 = true;
 uVar6 = 0;
 if (DAT_0000d5b7 != '\x01') {
  if ((DAT_0000d5a8 & 0x80) != 0) {
   local_18 = _DAT_0000da7e & 0xff97;
   if (((DAT_0000d5f9 & 0xf) == 7) && ((DAT_0000d5a8 & 8) != 0)) {
    DAT_00008d7d = 0;
    DAT_00008d7f = 0;
    DAT_00008d80 = 1;
    DAT_00008d81 = 1;
    return;
   }
   if (((byte)DAT_0000da80 & 2) != 0) {
    DAT_00008d7d = 0;
    DAT_00008d7f = 0;
    DAT_00008d80 = 1;
    DAT_00008d81 = 1;
    return;
   }
   if ((DAT_0000da80._0_1_ & 2) != 0) {
    DAT_00008d7d = 0;
    DAT_00008d7f = 0;
    DAT_00008d80 = 1;
    DAT_00008d81 = 1;
    return;
   }
   if (((byte)DAT_0000da80 & 4) != 0) {
    DAT_00008d7d = 0;
    DAT_00008d7f = DAT_0000c0d1;
    DAT_00008d80 = 1;
    DAT_00008d81 = 1;
    return;
   }
   cVar4 = sub_FFF6872F();
   if ((cVar4 != '\0') && (bVar8 = sub_FFF445DE(), bVar8)) {
    DAT_00008d7d = 0;
    DAT_00008d7f = DAT_0000c0d1;
    DAT_00008d80 = 1;
    DAT_00008d81 = 1;
    return;
   }
   if ((((_DAT_0000da7e & 0x20) != 0) ||
     (((_DAT_0000da7e & 0x40) != 0 || ((_DAT_0000da7e & 8) != 0)))) && (local_18 == 0)) {
    DAT_00008d7d = 0;
    DAT_00008d7f = 0;
    DAT_00008d80 = 1;
    DAT_00008d81 = 1;
    return;
   }
   if ((DAT_0000da80._0_1_ & 0x10) == 0) {
    bVar3 = (bVar1 & 0x80) != 0;
    if (bVar3) {
     uVar7 = DAT_0000c0d1;
    }
    bVar3 = !bVar3;
    bVar8 = (bVar1 & 0x40) != 0;
    if (bVar8) {
     uVar2 = sub_FFF197B1();
     uVar6 = (undefined1)uVar2;
    }
    bVar8 = !bVar8;
    if ((bVar1 & 0x20) == 0) {
     DAT_00008d7d = uVar6;
     DAT_00008d7f = uVar7;
     DAT_00008d80 = bVar3;
     DAT_00008d81 = bVar8;
     return;
    }
    if (DAT_0000dae0 == '\0') {
     DAT_00008d7d = uVar6;
     DAT_00008d7f = uVar7;
     DAT_00008d80 = bVar3;
     DAT_00008d81 = bVar8;
     return;
    }
    uVar2 = sub_FFF197DE();
    DAT_00008d7d = (undefined1)uVar2;
   }
   else {
    uVar2 = sub_FFF197BC();
    DAT_00008d7d = (undefined1)uVar2;
   }
   DAT_00008d7f = uVar7;
   DAT_00008d80 = bVar3;
   DAT_00008d81 = 0;
   return;
  }
  if ((DAT_0000c0d9 == 0x38) || (DAT_0000c0d9 == 0x3c)) {
   DAT_00008d7d = 0;
   DAT_00008d7f = DAT_0000c111;
   DAT_00008d80 = 0;
   DAT_00008d81 = 1;
   return;
  }
  if ((bVar1 & 0x80) == 0) {
   DAT_00008d7d = 0;
   DAT_00008d7f = 0;
   DAT_00008d80 = 1;
   DAT_00008d81 = 1;
   return;
  }
  if (uVar5 != 0) {
   DAT_00008d7d = 0;
   DAT_00008d7f = 0;
   DAT_00008d80 = 1;
   DAT_00008d81 = 1;
   return;
  }
  if ((DAT_0000c0d0 & 0x80) == 0) {
   DAT_00008d7d = 0;
   DAT_00008d7f = 0;
   DAT_00008d80 = 1;
   DAT_00008d81 = 1;
   return;
  }
  if (DAT_0000c41e == '\0') {
   DAT_00008d7d = 0;
   DAT_00008d7f = 0;
   DAT_00008d80 = 1;
   DAT_00008d81 = 1;
   return;
  }
 }
 DAT_00008d7f = DAT_0000c0d1;
 DAT_00008d80 = 0;
 DAT_00008d7d = 0;
 DAT_00008d81 = 1;
 return;
}

/* @@ 0xFFF185E6 sub_FFF185E6 | 29B | ghidra | callers(2): sub_FFF1B9B1, sub_FFF434B6 */
void sub_FFF185E6(uint param_1)
{
 uint uVar1;
 uVar1 = sub_FFF1AB9A(param_1 & 0xff,(ushort *)&DAT_fff88b14,(ushort *)&DAT_fff88b1a,3);
 DAT_0000aa39 = (char)uVar1;
 return;
}

/* @@ 0xFFF18603 sub_FFF18603 | 9B | ghidra | callers(1): sub_FFF04829 */
void sub_FFF18603(undefined1 param_1)
{
 DAT_0000c0d1 = param_1;
 return;
}

/* @@ 0xFFF1860C sub_FFF1860C | 61B | ghidra | callers(3): sub_FFF22E6C, sub_FFF41339, sub_FFF68976 */
bool sub_FFF1860C(void)
{
 bool bVar1;
 bVar1 = sub_FFF0E4BE(DAT_0000d5f9 & 0xf);
 return ((&DAT_fff9ae82)[(byte)(&DAT_0000c31a)[bVar1 && (DAT_0000d5fa & 0x80) != 0]] & 0x80) != 0;
}

/* @@ 0xFFF18649 sub_FFF18649 | 210B | ghidra | callers(1): sub_FFF1268F */
void sub_FFF18649(void)
{
 byte bVar1;
 byte bVar2;
 bool bVar3;
 uint uVar4;
 bVar3 = false;
 if (((DAT_0000d5a8 & 0x80) == 0) || ((DAT_0000da80._0_1_ & 0x10) == 0)) {
  DAT_0000aa3a = DAT_0000aa3a & 0xef;
  bVar2 = (&DAT_fff9826a)[(DAT_0000d5f9 & 0xf) * 3];
  bVar3 = sub_FFF0E4BE(DAT_0000d5f9 & 0xf);
  uVar4 = 0;
  if (bVar3) {
   uVar4 = (uint)((DAT_0000d5fa & 0x80) != 0);
  }
  if ((bVar2 & 0x80) == 0) {
   bVar1 = 0;
  }
  else {
   bVar1 = (&DAT_fff9ae82)[(byte)(&DAT_0000c31a)[uVar4]];
  }
  bVar2 = DAT_0000078d & 0xbf;
  if (DAT_0000dae0 != '\0') {
   if ((bVar1 & 0x20) == 0) {
    DAT_0000078d = DAT_0000078d & 0x3f;
   }
   else {
    DAT_0000078d = DAT_0000078d & 0xbf | 0x80;
   }
   return;
  }
 }
 else {
  if (((DAT_0000d5eb & 0xf) == 7) && (DAT_0000c325 != '\0')) {
   bVar3 = true;
  }
  if (bVar3) {
   DAT_0000aa3a = DAT_0000aa3a | 0x10;
  }
  else {
   DAT_0000aa3a = DAT_0000aa3a & 0xef;
  }
  bVar2 = DAT_0000078d | 0x40;
 }
 DAT_0000078d = bVar2;
 DAT_0000078d = DAT_0000078d & 0x7f;
 return;
}

/* @@ 0xFFF1871B sub_FFF1871B | 79B | ghidra | callers(1): sub_FFF43463 */
void sub_FFF1871B(void)
{
 byte bVar1;
 uint uVar2;
 bVar1 = sub_FFF43A56();
 DAT_0000d5bd = 0xff;
 if (((DAT_0000c2b9 == '\x02') ||
   ((((DAT_0000c2b9 == '\0' && (bVar1 != 6)) && (bVar1 != 7)) && ((bVar1 != 9 && (bVar1 != 8)))))
   ) && (uVar2 = (uint)(byte)DAT_0000b1ec, uVar2 < 0x66)) {
  if (uVar2 == 0) {
   uVar2 = 1;
  }
  DAT_0000d5bd = (undefined1)(((uVar2 - 1) * 0xff) / 0x65);
 }
 return;
}

/* @@ 0xFFF1876A sub_FFF1876A | 252B | ghidra | callers(1): sub_FFF1832D */
void sub_FFF1876A(void)
{
 char cVar1;
 uint uVar2;
 int iVar3;
 uint uVar4;
 bool bVar5;
 iVar3 = 0;
 uVar4 = 8;
 bVar5 = false;
 if (((((DAT_0000d5a8 & 0x80) == 0) && (DAT_000008f9 == '\0')) && ((DAT_0000d5f1 & 0x80) == 0)) &&
  ((DAT_0000d5f2 & 0xf) == 7)) {
  if ((DAT_0000c101 & 4) == 0) {
   uVar2 = (DAT_0000d5f3 & 0x7f) >> 5;
   if (uVar2 == 2) {
    iVar3 = 1;
    uVar4 = (uint)DAT_0000d5f6;
   }
   else if (uVar2 == 3) {
    uVar4 = (uint)DAT_0000d5f7;
    bVar5 = (DAT_0000d5f3 & 1) != 0;
    iVar3 = 2;
   }
  }
  else {
   iVar3 = 1;
   bVar5 = (DAT_0000c101 & 3) == 2;
   if (bVar5) {
    iVar3 = 2;
   }
   bVar5 = bVar5 && (DAT_0000d5f3 & 1) != 0;
   uVar4 = (uint)DAT_0000c102;
  }
 }
 cVar1 = sub_FFF4382A('\0');
 if ((cVar1 == '\0') && ((DAT_0000bf34 == '\0' || (DAT_0000bf36 == '\0')))) {
  if (iVar3 == 1) {
   sub_FFF39841();
   sub_FFF4070B((&DAT_fff885f6)[uVar4],DAT_0000aa38);
  }
  else if (iVar3 == 2) {
   sub_FFF39841();
   sub_FFF4072C((&DAT_fff8867c)[uVar4],bVar5,DAT_0000aa38);
  }
  else {
   sub_FFF4075B();
  }
 }
 else {
  sub_FFF39841();
  sub_FFF40769(DAT_0000aa38);
 }
 DAT_0000aa38 = 0;
 return;
}

/* @@ 0xFFF18866 sub_FFF18866 | 456B | ghidra | callers(1): sub_FFF1832D */
void sub_FFF18866(void)
{
 byte bVar1;
 char cVar2;
 if ((((DAT_0000d5a8 & 0x80) == 0) && (cVar2 = sub_FFF4382A('\x01'), cVar2 == '\0')) &&
  ((DAT_0000d5f1 & 0x80) == 0)) {
  bVar1 = sub_FFF43A56();
  cVar2 = sub_FFF0E479((uint)bVar1);
  if (cVar2 == '\x02') {
   cVar2 = sub_FFF03190();
   if (cVar2 == '\0') {
    sub_FFF396C9(2,0);
    return;
   }
   DAT_0000d5ab = DAT_0000d5ab | 0x20;
   return;
  }
 }
 cVar2 = sub_FFF03190();
 if (cVar2 == '\x02') {
  sub_FFF39841();
  return;
 }
 return;
}

/* @@ 0xFFF188B6 sub_FFF188B6 | 30B | ghidra | callers(1): sub_FFF1B771 */
void sub_FFF188B6(void)
{
 byte bVar1;
 DAT_000880c4 = 0x1f;
 DAT_000880c5 = 0;
 DAT_000880c0 = 0x200;
 DAT_0000345c = 0x200;
 bVar1 = DAT_000880c4;
 DAT_000880c4 = bVar1 | 0x40;
 return;
}

/* @@ 0xFFF188D4 sub_FFF188D4 | 86B | ghidra | callers(0):  */
void sub_FFF188D4(void)
{
 byte bVar1;
 short sVar2;
 bVar1 = DAT_0000c2e6;
 if (DAT_0000d5b7 == '\x01') {
  bVar1 = DAT_0000d507;
 }
 sVar2 = (ushort)bVar1 * 4;
 if ((short)(sVar2 - DAT_0000345c) < 0x80) {
  if ((short)(sVar2 - DAT_0000345c) < -0x7f) {
   sVar2 = DAT_0000345c + -0x7f;
  }
  else {
   DAT_0000d5ab = DAT_0000d5ab & 0xfb;
  }
 }
 else {
  sVar2 = DAT_0000345c + 0x7f;
 }
 if (sVar2 != DAT_0000345c) {
  DAT_000880c0 = sVar2;
  DAT_0000345c = sVar2;
 }
 return;
}

/* @@ 0xFFF1892A sub_FFF1892A | 191B | ghidra | callers(1): sub_FFF1832D */
void sub_FFF1892A(void)
{
 byte bVar2;
 undefined1 *puVar1;
 byte bVar3;
 byte bVar4;
 byte bVar5;
 bVar4 = DAT_0000d45e;
 bVar5 = DAT_0000d45d;
 bVar3 = DAT_0000d45c;
 if ((DAT_0000da85 & 0x10) == 0) {
  bVar3 = 0;
  bVar4 = 0;
  bVar5 = 0;
  bVar2 = 0;
 }
 else {
  bVar2 = DAT_0000d45f;
  if ((DAT_0000d5b7 == '\x01') && (bVar2 = sub_FFF04A13(), DAT_00002c10 == '\x01')) {
   puVar1 = (undefined1 *)sub_FFF038F8(DAT_00002c14);
   if (puVar1 != &DAT_0000d45c) {
    bVar3 = 0;
   }
   if (puVar1 != &DAT_0000d45e) {
    bVar4 = 0;
   }
   if (puVar1 != &DAT_0000d45d) {
    bVar5 = 0;
   }
  }
  if (DAT_0000d5e8 < 0x17) {
   bVar5 = 0;
  }
  else {
   bVar3 = 0;
   bVar4 = 0;
  }
 }
 if (bVar3 != DAT_00003450) {
  sub_FFF365A3(0,bVar3);
 }
 if (bVar4 != DAT_00003451) {
  sub_FFF365A3(1,bVar4);
 }
 if (bVar2 != DAT_00003453) {
  sub_FFF365A3(3,bVar2);
 }
 if (bVar5 != DAT_00003452) {
  sub_FFF365A3(2,bVar5);
 }
 return;
}

/* @@ 0xFFF189E9 sub_FFF189E9 | 139B | ghidra | callers(1): sub_FFF1832D */
void sub_FFF189E9(void)
{
 bool bVar1;
 byte local_4;
 if (DAT_0000c2d7 == '\0') {
  bVar1 = false;
  if (((DAT_0000aa45 & 0x80) == 0) && ((DAT_0000aa45 & 0x40) != 0)) {
   bVar1 = true;
  }
  if (bVar1) {
   DAT_0000078d = DAT_0000078d & 0xdf;
  }
  else {
   DAT_0000078d = DAT_0000078d | 0x20;
  }
  DAT_0000078d = DAT_0000078d & 0xf7;
 }
 else {
  DAT_0000078d = DAT_0000078d | 0x28;
 }
 bVar1 = false;
 if ((DAT_0000aa46 != '\0') && ((DAT_0000aa45 & 0x40) != 0)) {
  bVar1 = true;
 }
 if (DAT_0000c2d7 == '\0') {
  if (bVar1) {
   local_4 = DAT_0000b1f2 & 0xef;
  }
  else {
   local_4 = DAT_0000b1f2 | 0x10;
  }
  local_4 = local_4 & 0xf7;
 }
 else {
  local_4 = DAT_0000b1f2 | 0x18;
 }
 if (DAT_0000b1f2 != local_4) {
  DAT_0000b980 = DAT_0000b980 | 0x10;
  DAT_0000b1f2 = local_4;
 }
 return;
}

/* @@ 0xFFF18A74 sub_FFF18A74 | 129B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF18A74(void)
{
 if (DAT_0000c2d7 == '\0') {
  if ((DAT_0000b5b9 & 8) == 0) {
   DAT_0000b1f2 = DAT_0000b1f2 | 0x10;
  }
  else {
   DAT_0000b1f2 = DAT_0000b1f2 & 0xef;
  }
  DAT_0000b1f2 = DAT_0000b1f2 & 0xd7;
  if ((DAT_0000d961 & 2) == 0) {
   DAT_0000078d = DAT_0000078d & 0xdf;
  }
  else {
   DAT_0000078d = DAT_0000078d | 0x20;
  }
  DAT_0000078d = DAT_0000078d & 0xf7;
 }
 else {
  DAT_0000b1f2 = DAT_0000b1f2 & 0xdf | 0x18;
  DAT_0000078d = DAT_0000078d | 0x28;
 }
 DAT_0000b980 = DAT_0000b980 | 0x10;
 DAT_0000078d = DAT_0000078d & 0xfb;
 sub_FFF363A5('\0');
 return;
}

/* @@ 0xFFF18AF5 sub_FFF18AF5 | 35B | ghidra | callers(1): sub_FFF19934 */
void sub_FFF18AF5(void)
{
 if (((DAT_0000aa45 & 0x20) != 0) && (5 < DAT_0000da00)) {
  DAT_0000aa45 = DAT_0000aa45 & 0xdf | 0x40;
  DAT_0000d5ab = DAT_0000d5ab | 0x20;
 }
 return;
}

/* @@ 0xFFF18B18 sub_FFF18B18 | 166B | ghidra | callers(1): sub_FFF1832D */
void sub_FFF18B18(void)
{
 byte bVar1;
 char cVar4;
 uint uVar2;
 int iVar3;
 byte local_4;
 bVar1 = DAT_0000b1f1;
 cVar4 = sub_FFF4382A('\x01');
 if (cVar4 == '\0') {
  uVar2 = sub_FFF18BBE();
  uVar2 = uVar2 | DAT_0000d5b0;
 }
 else {
  uVar2 = 0;
 }
 if ((uVar2 & 1) == 0) {
  local_4 = bVar1 & 0x7f;
 }
 else {
  local_4 = bVar1 | 0x80;
 }
 if ((DAT_0000da85 & 0x10) == 0 && (DAT_0000da86 & 0x80) == 0) {
  local_4 = local_4 & 0xbf;
 }
 else {
  local_4 = local_4 | 0x40;
 }
 iVar3 = sub_FFF3BD44(DAT_0000c0d9);
 local_4 = local_4 & 0xcf;
 if (((iVar3 == 0) && (DAT_0000c0d9 != 0x29)) && (DAT_0000c0d9 != 0xcb)) {
  cVar4 = sub_FFF212A4();
  if (cVar4 == '\x01') {
   local_4 = local_4 | 0x20;
  }
  else if (cVar4 == '\x02') {
   local_4 = local_4 | 0x10;
  }
 }
 cVar4 = sub_FFF0C17D();
 if (cVar4 != '\0') {
  local_4 = 0;
 }
 if (local_4 != bVar1) {
  DAT_0000b1f1 = local_4;
  DAT_0000b980 = DAT_0000b980 | 0x10;
 }
 return;
}

/* @@ 0xFFF18BBE sub_FFF18BBE | 72B | ghidra | callers(4): sub_FFF0AE2F, sub_FFF18B18, sub_FFF18CB1, sub_FFF18D60 */
undefined4 sub_FFF18BBE(void)
{
 undefined4 uVar1;
 uVar1 = 0;
 if (((((DAT_0000d5a8 & 0x40) != 0) && ((DAT_0000da85 & 0x40) != 0)) && (DAT_0000b1c9 == '\0')) &&
  ((((DAT_0000da92 & 0x80) == 0 && ((DAT_00008912 & 0x80) == 0)) && (DAT_000008f9 == '\0')))) {
  uVar1 = 1;
 }
 return uVar1;
}

/* @@ 0xFFF18C06 sub_FFF18C06 | 32B | ghidra | callers(3): sub_FFF18C60, sub_FFF1C280, sub_FFF3CA6B */
void sub_FFF18C06(void)
{
 DAT_0000b1f6 = DAT_0000c326;
 DAT_0000b1f5 = DAT_0000c327;
 DAT_0000b1f4 = DAT_0000c328;
 DAT_0000b980 = DAT_0000b980 | 0x10;
 return;
}

/* @@ 0xFFF18C26 sub_FFF18C26 | 58B | ghidra | callers(2): sub_FFF1B771, sub_FFF1B9B1 */
void sub_FFF18C26(void)
{
 DAT_0000b1f6 = 0x80;
 DAT_0000b1f5 = 0x80;
 DAT_0000b1f4 = 0x80;
 DAT_0000b980 = DAT_0000b980 | 0x10;
 do {
  do {
   sub_FFF246FB();
  } while ((DAT_0000b980 & 0x10) != 0);
 } while ((DAT_0000d5ab & 1) != 0);
 return;
}

/* @@ 0xFFF18C60 sub_FFF18C60 | 32B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF18C60(void)
{
 sub_FFF18C06();
 do {
  do {
   sub_FFF246FB();
  } while ((DAT_0000b980 & 0x10) != 0);
 } while ((DAT_0000d5ab & 1) != 0);
 return;
}

/* @@ 0xFFF18C80 sub_FFF18C80 | 4B | ghidra | callers(3): sub_FFF18D60, sub_FFF3698E, sub_FFF3A24B */
bool sub_FFF18C80(void)
{
 bool bVar1;
 bVar1 = sub_FFF125CA();
 return bVar1;
}

/* @@ 0xFFF18C84 sub_FFF18C84 | 15B | ghidra | callers(3): sub_FFF18D60, sub_FFF3698E, sub_FFF3A24B */
bool sub_FFF18C84(void)
{
 return (DAT_0000042e & 0x20) != 0;
}

/* @@ 0xFFF18C93 sub_FFF18C93 | 16B | ghidra | callers(3): sub_FFF18CB1, sub_FFF3698E, sub_FFF3A24B */
bool sub_FFF18C93(void)
{
 return (DAT_0000d5f2 & 0xf) == 8;
}

/* @@ 0xFFF18CA3 sub_FFF18CA3 | 14B | ghidra | callers(3): sub_FFF18CB1, sub_FFF3698E, sub_FFF3A24B */
bool sub_FFF18CA3(void)
{
 return (DAT_0000e9e2 & 0x80) != 0;
}

/* @@ 0xFFF18CB1 sub_FFF18CB1 | 175B | ghidra | callers(1): sub_FFF18D60 */
void sub_FFF18CB1(undefined1 *param_1,undefined1 *param_2)
{
 undefined1 uVar1;
 undefined1 uVar2;
 int iVar3;
 uint uVar4;
 bool bVar5;
 iVar3 = sub_FFF18BBE();
 if (iVar3 == 0) {
  if (((((DAT_0000e9e3 & 2) == 0) || ((DAT_0000e9e3 & 1) != 0)) || (DAT_0000c342 == '\0')) ||
   (uVar4 = sub_FFF4DE39(), uVar4 != 0)) {
   if (DAT_0000d5b0 != '\0') {
    bVar5 = sub_FFF18C93();
    if ((bVar5) && (bVar5 = sub_FFF18CA3(), !bVar5)) {
     uVar1 = 1;
     goto LAB_fff18d51;
    }
LAB_fff18d4c:
    uVar2 = 0;
    uVar1 = 1;
    goto LAB_fff18d53;
   }
  }
  else if (DAT_0000d5b0 != '\0') goto LAB_fff18d4c;
  uVar1 = 0;
 }
 else {
  uVar1 = 1;
  if ((DAT_0000c33e == '\x02') || ((DAT_0000c33e != '\x01' && ((DAT_0000e9e3 & 1) == 0))))
  goto LAB_fff18d4c;
  if (((DAT_0000e9e2 & 0x40) != 0) && (DAT_0000d5b3 != '\0')) {
   DAT_0000d618 = DAT_0000d618 | 0x40;
   uVar2 = 0;
   uVar1 = 1;
   goto LAB_fff18d53;
  }
 }
LAB_fff18d51:
 uVar2 = 1;
LAB_fff18d53:
 *param_1 = uVar1;
 *param_2 = uVar2;
 return;
}

/* @@ 0xFFF18D60 sub_FFF18D60 | 491B | ghidra | callers(2): sub_FFF28C7C, sub_FFF28ED0 */
void sub_FFF18D60(void)
{
 bool bVar1;
 bool bVar2;
 byte bVar4;
 int iVar3;
 char cVar5;
 bool bVar6;
 byte local_1c [4];
 byte local_18 [4];
 byte local_14;
 byte local_c;
 bVar1 = false;
 if ((((((DAT_0000d5ac & 4) != 0) && ((DAT_0000d5eb & 0xf) != 2)) && ((DAT_0000d5eb & 0xf) != 3))
   && ((DAT_0000d5eb & 0xf) != 9)) ||
  (((((DAT_0000aa3a & 0x20) != 0 || ((DAT_00008d98 & 0x40) != 0)) ||
   (((DAT_0000da7f & 4) != 0 && (DAT_0000c3f7 != '\0')))) ||
   ((cVar5 = sub_FFF6872F(), cVar5 != '\0' && (bVar6 = sub_FFF445DE(), bVar6)))))) {
  bVar1 = true;
 }
 DAT_0000d618 = DAT_0000d618 & 0xbf;
 bVar4 = sub_FFF43A56();
 if (bVar4 == 8) {
  sub_FFF18CB1(local_18,local_1c);
  if ((local_18[0] & 1) == 0) {
   local_14 = local_14 & 0x7f;
  }
  else {
   local_14 = local_14 | 0x80;
  }
  if ((local_1c[0] & 1) == 0) {
   local_14 = local_14 & 0xbf;
  }
  else {
   local_14 = local_14 | 0x40;
  }
  goto LAB_fff18e3c;
 }
 iVar3 = sub_FFF18BBE();
 if (iVar3 == 0) {
  if (DAT_0000d5b0 == '\0') {
   local_14 = local_14 & 0x7f;
  }
  else {
   local_14 = local_14 | 0x80;
   if ((DAT_0000bf34 != '\0') ||
    (((cVar5 = sub_FFF407CE(), cVar5 == '\0' || (bVar4 = sub_FFF407D2(), bVar4 != 0)) &&
     ((bVar6 = sub_FFF18C80(), !bVar6 || (bVar6 = sub_FFF18C84(), bVar6))))))
   goto LAB_fff18e32;
  }
  local_14 = local_14 | 0x40;
 }
 else {
  local_14 = local_14 | 0x80;
LAB_fff18e32:
  local_14 = local_14 & 0xbf;
 }
LAB_fff18e3c:
 DAT_0000d5b1 = (local_14 & 0x40) == 0;
 if (DAT_0000d5b4 != '\0') {
  local_14 = local_14 | 0x40;
 }
 iVar3 = sub_FFF19861();
 if (iVar3 != 0) {
  local_14 = local_14 | 0x40;
 }
 cVar5 = sub_FFF4382A('\x01');
 if ((cVar5 != '\0') && (DAT_0000bf34 == '\0')) {
  local_14 = local_14 & 0x7f | 0x40;
 }
 cVar5 = (local_14 & 0x40) != 0;
 sub_FFF138AF((uint)!(bool)cVar5);
 bVar6 = (local_14 & 0x80) != 0;
 if (bVar6) {
  DAT_0000078d = DAT_0000078d | 0x14;
 }
 else {
  DAT_0000078d = DAT_0000078d & 0xeb;
 }
 bVar4 = DAT_0008c026;
 if ((bVar4 & 4) == 0) {
  DAT_0000078c = DAT_0000078c & 0xf7;
 }
 else if (DAT_0000c314 == '\0') {
  if (bVar1) {
   cVar5 = DAT_0000b1c9;
  }
  if (DAT_0000c313 == '\0') {
   bVar2 = true;
   if (((DAT_0000d3be & 0x80) != 0) || ((!bVar1 && ((DAT_0000d5a8 & 0x80) != 0)))) {
    bVar2 = false;
   }
   if (bVar2) {
    DAT_0000078c = DAT_0000078c | 8;
   }
   else {
    DAT_0000078c = DAT_0000078c & 0xf7;
   }
  }
  else if (cVar5 == '\0') {
   DAT_0000078c = DAT_0000078c | 8;
  }
  else {
   DAT_0000078c = DAT_0000078c & 0xf7;
  }
 }
 else {
  DAT_0000078c = DAT_0000078c | 8;
 }
 bVar1 = false;
 if (((DAT_0000aa46 == '\0') || (DAT_0000c2d7 != '\0')) && (bVar6)) {
  bVar1 = true;
 }
 if (bVar1) {
  local_c = DAT_0000b1f2 | 0x20;
 }
 else {
  local_c = DAT_0000b1f2 & 0xdf;
 }
 if (DAT_0000b1f2 != local_c) {
  DAT_0000b980 = DAT_0000b980 | 0x10;
  DAT_0000b1f2 = local_c;
 }
 return;
}

/* @@ 0xFFF18F4B sub_FFF18F4B | 317B | ghidra | callers(3): sub_FFF1CD23, sub_FFF28C7C, sub_FFF28FBC */
void sub_FFF18F4B(void)
{
 byte *pbVar1;
 bool bVar2;
 bVar2 = (DAT_000089c2 & 0x40) != 0;
 pbVar1 = &DAT_0000d5ea;
 if (DAT_0000c0d5 != '\0') {
  pbVar1 = &DAT_0000d5f8;
 }
 if ((((DAT_0000d5a8 & 0x10) == 0) || ((*pbVar1 & 0x80) != 0)) ||
  (((pbVar1[1] & 0xf) != 2 && ((pbVar1[1] & 0xf) != 3)))) {
  if (bVar2) {
   sub_FFF05D15();
  }
 }
 else if (!bVar2) {
  sub_FFF05D04();
 }
 sub_FFF18FA0();
 sub_FFF18FC0();
 return;
}

/* @@ 0xFFF18FA0 sub_FFF18FA0 | 32B | ghidra | callers(1): sub_FFF18F4B */
void sub_FFF18FA0(void)
{
 bool bVar1;
 bVar1 = (DAT_0000da7e & 2) != 0;
 if (bVar1 != (bool)DAT_00008d84) {
  DAT_0000d5ab = DAT_0000d5ab | 0x40;
  DAT_00008d84 = bVar1;
 }
 return;
}

/* @@ 0xFFF18FC0 sub_FFF18FC0 | 232B | ghidra | callers(0):  */
void sub_FFF18FC0(void)
{
 char cVar1;
 byte bVar2;
 bool bVar3;
 bool bVar4;
 bool bVar5;
 bool bVar6;
 bool bVar7;
 bVar3 = false;
 bVar4 = false;
 bVar5 = false;
 bVar7 = false;
 if ((((byte)DAT_0000da7a & 1) == 0) && (cVar1 = sub_FFF0EA2B(), cVar1 == '\0')) {
  if ((DAT_0000da85 & 2) != 0) {
   bVar2 = DAT_0000d5eb & 0xf;
   if (((bVar2 == 2) || (bVar2 == 3)) && ((DAT_0000d5a9 & 0x20) != 0)) {
    bVar3 = true;
   }
   else if ((bVar2 == 4) || (bVar2 == 5)) {
    bVar6 = sub_FFF3E4C5();
    if (!bVar6) {
     bVar2 = DAT_0008c042;
     bVar4 = ((bVar2 & 0x10) != 0) != (DAT_0000c40e != '\0');
    }
   }
   else if ((bVar2 == 7) && ((DAT_0000d5a8 & 8) != 0)) {
    bVar5 = true;
   }
  }
 }
 else if ((DAT_0000da85 & 2) != 0) {
  bVar7 = true;
 }
 bVar6 = (DAT_0000aa3a & 0x80) != 0;
 if (bVar6 != bVar3) {
  if (bVar6) {
   DAT_0000aa3a = DAT_0000aa3a & 0x7f;
  }
  else {
   DAT_0000aa3a = DAT_0000aa3a | 0x80;
  }
  DAT_0000d5ab = DAT_0000d5ab | 0x40;
 }
 if ((!bVar7) && (bVar7 = (DAT_0000aa3a & 0x40) != 0, bVar7 != bVar4)) {
  DAT_0000d5ab = DAT_0000d5ab | 0x40;
  if (bVar7) {
   DAT_0000aa3a = DAT_0000aa3a & 0xbf;
  }
  else {
   DAT_0000aa3a = DAT_0000aa3a | 0x40;
  }
 }
 bVar7 = (DAT_0000aa3a & 0x20) != 0;
 if (bVar7 != bVar5) {
  if (bVar7) {
   DAT_0000aa3a = DAT_0000aa3a & 0xdf;
  }
  else {
   DAT_0000aa3a = DAT_0000aa3a | 0x20;
  }
  DAT_0000d5ab = DAT_0000d5ab | 0x40;
 }
 return;
}

/* @@ 0xFFF190A8 sub_FFF190A8 | 72B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF190A8(void)
{
 byte bVar1;
 byte *pbVar2;
 byte *pbVar3;
 byte *pbVar4;
 ushort *puVar5;
 int iVar6;
 byte *pbVar7;
 iVar6 = 5;
 pbVar7 = &DAT_0000d47a;
 pbVar3 = &DAT_0000d475;
 pbVar2 = &DAT_0000d470;
 pbVar4 = &DAT_0000d46b;
 puVar5 = &DAT_00002ce4;
 do {
  bVar1 = *pbVar4;
  pbVar4 = pbVar4 + 1;
  *puVar5 = (ushort)bVar1;
  bVar1 = *pbVar2;
  pbVar2 = pbVar2 + 1;
  puVar5[1] = (ushort)bVar1;
  bVar1 = *pbVar3;
  pbVar3 = pbVar3 + 1;
  puVar5[2] = (ushort)bVar1;
  bVar1 = *pbVar7;
  pbVar7 = pbVar7 + 1;
  puVar5[3] = (ushort)bVar1;
  puVar5 = puVar5 + 4;
  iVar6 = iVar6 + -1;
 } while (iVar6 != 0);
 DAT_0000aa3e = 1;
 return;
}

/* @@ 0xFFF190F0 sub_FFF190F0 | 315B | ghidra | callers(5): sub_FFF1B9B1, sub_FFF1CD23, sub_FFF28C7C, sub_FFF28ED0, sub_FFF28FBC */
void sub_FFF190F0(void)
{
 uint uVar1;
 uint uVar2;
 bool bVar3;
 bool bVar4;
 int iVar5;
 uint uVar6;
 uVar2 = (uint)(byte)(&DAT_fff873de)[(uint)DAT_0000d5e8 * 0x10];
 bVar4 = false;
 bVar3 = false;
 if (DAT_0000d5b7 == '\x01') {
  uVar6 = (uint)DAT_0000d5bc;
  if ((DAT_0000d5f9 & 0xf) == 6) {
   bVar4 = true;
  }
 }
 else {
  iVar5 = sub_FFF3F726(DAT_0000d5e8);
  if (((DAT_0000da85 & 0x40) == 0) && (DAT_0000aa3e == '\0')) {
   bVar3 = true;
  }
  if ((DAT_0000da92 & 0x80) == 0) {
   uVar6 = sub_FFF1AB9A((uint)(byte)(&DAT_0000c2e1)[iVar5],(ushort *)&DAT_fff88b20,
             &DAT_00002ce4 + uVar2 * 4,4);
   if ((DAT_0000d5f9 & 0xf) == 6) {
    bVar4 = true;
   }
  }
  else {
   uVar6 = (uint)(byte)(&DAT_0000d4a7)[uVar2];
  }
  uVar6 = sub_FFF19352(uVar6 & 0xff);
  if ((DAT_0000d5aa & 0x80) != 0) {
   uVar6 = (int)(uVar6 * (byte)(&DAT_0000d4aa)[uVar2]) / 0xff;
  }
  uVar6 = uVar6 & 0xff;
  uVar1 = (uint)(byte)(&DAT_0000d46b)[uVar2];
  uVar6 = (uVar6 < uVar1) * uVar1 + (uVar6 >= uVar1) * uVar6;
 }
 uVar6 = uVar6 & 0xff;
 if (bVar3) {
  uVar1 = (uint)DAT_0000aa3c;
  if (uVar1 < uVar6) {
   uVar6 = uVar1 + 1;
  }
  else if (uVar6 < uVar1) {
   uVar6 = uVar1 - 1;
  }
 }
 DAT_0000aa3c = (byte)uVar6;
 uVar6 = uVar6 & 0xff;
 if (bVar4) {
  uVar6 = (uVar6 * (byte)(&DAT_0000d4af)[uVar2]) / 0xff & 0xff;
 }
 DAT_0000aa3e = (DAT_0000da85 & 0x40) != 0;
 if (uVar6 != DAT_00003458) {
  sub_FFF365A3(8,(byte)uVar6);
 }
 return;
}

/* @@ 0xFFF1922B sub_FFF1922B | 132B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF1922B(void)
{
 uint uVar1;
 uint uVar2;
 byte bVar3;
 byte bVar4;
 int iVar5;
 byte *pbVar6;
 undefined2 *puVar7;
 DAT_00002d20 = 0xffff;
 DAT_00002d2c = 0xffff;
 DAT_00002d2a = 0xff;
 iVar5 = 1;
 if (((DAT_0000af1d & 0x20) == 0) && (iVar5 = 0, (DAT_0000af1d & 0x10) != 0)) {
  iVar5 = 2;
 }
 uVar2 = (uint)DAT_0000d509;
 uVar1 = (uint)DAT_0000d508;
 pbVar6 = &DAT_fff9ae87 + iVar5 * 10;
 iVar5 = 5;
 puVar7 = &DAT_00002d0c;
 do {
  bVar3 = *pbVar6;
  bVar4 = pbVar6[1];
  pbVar6 = pbVar6 + 2;
  *puVar7 = (short)(((((bVar3 + uVar1) * 0x6da) / 100) * 0x3ff) / 0xce4);
  puVar7[5] = (short)(((((bVar4 + uVar2) * 0x6da) / 100) * 0x3ff) / 0xce4);
  puVar7 = puVar7 + 1;
  iVar5 = iVar5 + -1;
 } while (iVar5 != 0);
 return;
}

/* @@ 0xFFF192AF sub_FFF192AF | 86B | ghidra | callers(1): sub_FFF19352 */
void sub_FFF192AF(uint param_1)
{
 uint uVar1;
 uint uVar2;
 uint uVar3;
 uVar3 = param_1 & 0xff;
 uVar1 = (uint)(byte)(&DAT_fff873de)[(uint)DAT_0000d5e8 * 0x10];
 if ((uVar3 != DAT_00002d2c) || (uVar1 != DAT_00002d2a)) {
  DAT_00002d28 = (ushort)uVar3;
  uVar2 = (uint)(byte)(&DAT_0000d47a)[uVar1];
  uVar3 = uVar3 * (((byte)(&DAT_0000d475)[uVar1] + uVar2) / 2);
  if (uVar2 != 0 && (uVar2 != 0x80000000 || uVar3 != 0xffffffff)) {
   uVar3 = uVar3 / uVar2;
  }
  DAT_00002d26 = (undefined2)uVar3;
  DAT_00002d2a = (&DAT_fff873de)[(uint)DAT_0000d5e8 * 0x10];
  DAT_00002d2c = DAT_00002d28;
 }
 return;
}

/* @@ 0xFFF19305 sub_FFF19305 | 42B | ghidra | callers(1): sub_FFF19352 */
void sub_FFF19305(void)
{
 DAT_00002d22 = (&DAT_00002d16)[(byte)(&DAT_fff873de)[(uint)DAT_0000d5e8 * 0x10]];
 DAT_00002d24 = (&DAT_00002d0c)[(byte)(&DAT_fff873de)[(uint)DAT_0000d5e8 * 0x10]];
 return;
}

/* @@ 0xFFF1932F sub_FFF1932F | 35B | ghidra | callers(1): sub_FFF19352 */
uint sub_FFF1932F(ushort param_1)
{
 uint uVar1;
 uint uVar2;
 uVar2 = (uint)DAT_00002d20;
 uVar1 = (uint)param_1;
 if (uVar1 < uVar2) {
  uVar2 = uVar1;
  DAT_00002d20 = param_1;
 }
 else if (uVar2 + 5 < uVar1) {
  DAT_00002d20 = (ushort)(uVar1 - 5);
  uVar2 = uVar1 - 5;
 }
 return uVar2 & 0xffff;
}

/* @@ 0xFFF19352 sub_FFF19352 | 56B | ghidra | callers(1): sub_FFF190F0 */
uint sub_FFF19352(uint param_1)
{
 ushort uVar2;
 uint uVar1;
 uVar2 = sub_FFF03CE4();
 uVar1 = sub_FFF1932F(uVar2);
 sub_FFF19305();
 sub_FFF192AF(param_1 & 0xff);
 uVar1 = sub_FFF1AB13(uVar1,&DAT_00002d22,&DAT_00002d26,2,0,1);
 return uVar1 & 0xff;
}

/* @@ 0xFFF1938A sub_FFF1938A | 48B | ghidra | callers(1): sub_FFF193BA */
void sub_FFF1938A(void)
{
 byte bVar1;
 byte *pbVar2;
 byte *pbVar3;
 ushort *puVar4;
 byte *pbVar5;
 int iVar6;
 iVar6 = 5;
 pbVar3 = &DAT_0000d47a;
 pbVar2 = &DAT_0000d475;
 pbVar5 = &DAT_0000d46b;
 puVar4 = &DAT_00002d2e;
 do {
  bVar1 = *pbVar5;
  pbVar5 = pbVar5 + 1;
  *puVar4 = (ushort)bVar1;
  bVar1 = *pbVar2;
  pbVar2 = pbVar2 + 1;
  puVar4[1] = (ushort)bVar1;
  bVar1 = *pbVar3;
  pbVar3 = pbVar3 + 1;
  puVar4[2] = (ushort)bVar1;
  puVar4 = puVar4 + 3;
  iVar6 = iVar6 + -1;
 } while (iVar6 != 0);
 return;
}

/* @@ 0xFFF193BA sub_FFF193BA | 38B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF193BA(void)
{
 byte *pbVar1;
 int iVar2;
 ushort *puVar3;
 byte *pbVar4;
 sub_FFF1938A();
 iVar2 = 4;
 puVar3 = &DAT_00002d4c;
 pbVar4 = &DAT_0000d4d1;
 do {
  *puVar3 = (ushort)*pbVar4;
  puVar3[1] = (ushort)pbVar4[1];
  pbVar1 = pbVar4 + 2;
  pbVar4 = pbVar4 + 3;
  puVar3[2] = (ushort)*pbVar1;
  puVar3 = puVar3 + 3;
  iVar2 = iVar2 + -1;
 } while (iVar2 != 0);
 return;
}

/* @@ 0xFFF193E0 sub_FFF193E0 | 172B | ghidra | callers(6): sub_FFF1B9B1, sub_FFF1CD23, sub_FFF28C7C, sub_FFF28ED0, sub_FFF28FBC */
void sub_FFF193E0(void)
{
 byte bVar1;
 uint uVar2;
 int iVar3;
 if ((0x16 < DAT_0000d5e8) ||
  ((!((DAT_0000b1ca & 0x40) != 0 || (DAT_0000b1ca & 0x20) != 0) && (DAT_0000893b == '\0')))) {
  if ((DAT_0000d5b7 == '\x01') && (DAT_00002c14 != 0x4b)) {
   bVar1 = sub_FFF04A01();
   uVar2 = (uint)bVar1;
   goto LAB_fff19477;
  }
  if ((DAT_0000da85 & 0x40) == 0) {
   iVar3 = (uint)DAT_0000d5e8 * 0x10;
   uVar2 = sub_FFF1AB13((uint)DAT_0000aa3c,&DAT_00002d2e + (uint)(byte)(&DAT_fff873de)[iVar3] * 3
             ,&DAT_00002d4c + (uint)(byte)(&DAT_fff873df)[iVar3] * 3,3,0,0);
   uVar2 = (uint)(0xff < (int)uVar2) * 0xff + (0xff >= (int)uVar2) * uVar2;
   goto LAB_fff19477;
  }
 }
 uVar2 = 0;
LAB_fff19477:
 if ((uVar2 & 0xffff) == (uint)DAT_00003459) {
  return;
 }
 sub_FFF365A3(9,(byte)uVar2);
 return;
}

/* @@ 0xFFF1948C sub_FFF1948C | 22B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF1948C(void)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = &DAT_0000aa33;
 for (iVar2 = 5; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 DAT_0000da63._1_1_ = 0;
 return;
}

