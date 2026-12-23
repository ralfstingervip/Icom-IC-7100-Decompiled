/* @@ 0xFFF1425C sub_FFF1425C | 145B | ghidra | callers(0):  */
undefined4 sub_FFF1425C(undefined1 param_1)
{
 char *pcVar1;
 bool bVar2;
 undefined4 uVar3;
 uVar3 = 1;
 switch(param_1) {
 case 0x56:
  pcVar1 = &DAT_0000bf37;
  break;
 case 0x57:
  pcVar1 = &DAT_0000bf4f;
  break;
 case 0x58:
  pcVar1 = &DAT_0000bf67;
  break;
 case 0x59:
  pcVar1 = &DAT_0000bf7f;
  break;
 case 0x5a:
  pcVar1 = &DAT_0000bf97;
  break;
 case 0x5b:
  pcVar1 = &DAT_0000bfaf;
  break;
 case 0x5c:
  pcVar1 = &DAT_0000bfc7;
  break;
 case 0x5d:
  pcVar1 = &DAT_0000bfdf;
  break;
 case 0x5e:
  pcVar1 = &DAT_0000bff7;
  break;
 case 0x5f:
  pcVar1 = &DAT_0000c00f;
  break;
 case 0x60:
  pcVar1 = &DAT_0000c027;
  break;
 case 0x61:
  pcVar1 = &DAT_0000c03f;
  break;
 case 0x62:
  pcVar1 = &DAT_0000c057;
  break;
 case 99:
  pcVar1 = &DAT_0000c06f;
  break;
 case 100:
  pcVar1 = &DAT_0000c087;
  break;
 case 0x65:
  pcVar1 = &DAT_0000c09f;
  break;
 case 0x66:
  goto switchD_fff14276_caseD_66;
 default:
  goto switchD_fff14276_default;
 }
 bVar2 = sub_FFF14213(pcVar1);
 if (!bVar2) {
switchD_fff14276_caseD_66:
  uVar3 = 0;
 }
switchD_fff14276_default:
 return uVar3;
}

/* @@ 0xFFF14278 sub_FFF14278 | 138B | ghidra | callers(0):  */
undefined4 sub_FFF14278(void)
{
 bool bVar1;
 undefined4 unaff_R6;
 bVar1 = sub_FFF14213(&DAT_0000bf37);
 if (!bVar1) {
  unaff_R6 = 0;
 }
 return unaff_R6;
}

/* @@ 0xFFF14302 sub_FFF14302 | 5B | ghidra | callers(1): sub_FFF3925D */
bool sub_FFF14302(void)
{
 bool bVar1;
 bVar1 = sub_FFF13F93('\0');
 return bVar1;
}

/* @@ 0xFFF14307 sub_FFF14307 | 83B | ghidra | callers(1): sub_FFF39264 */
undefined4 sub_FFF14307(uint param_1)
{
 bool bVar1;
 uint uVar2;
 uVar2 = 0;
 do {
  if ((&DAT_fff98633)[uVar2 * 2] == (&DAT_fff9b65a)[param_1 & 0xff]) {
   DAT_0000c10c = (&DAT_fff98632)[uVar2 * 2];
   break;
  }
  uVar2 = uVar2 + 1 & 0xff;
 } while (uVar2 < 0x11);
 bVar1 = sub_FFF68830();
 if (bVar1) {
  sub_FFF688F6();
  return 4;
 }
 bVar1 = sub_FFF13F93('\x01');
 if (bVar1) {
  return 1;
 }
 return 2;
}

/* @@ 0xFFF1435A sub_FFF1435A | 30B | ghidra | callers(2): sub_FFF143A6, sub_FFF14477 */
undefined1 * sub_FFF1435A(void)
{
 undefined1 *puVar1;
 undefined1 *puVar2;
 int iVar3;
 puVar2 = &DAT_fff7e4bc + (uint)DAT_00008db8 * 0x10;
 puVar1 = &DAT_00000530;
 for (iVar3 = 0x10; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = puVar2 + 1;
 }
 return puVar1;
}

/* @@ 0xFFF14378 sub_FFF14378 | 46B | ghidra | callers(1): sub_FFF143A6 */
void sub_FFF14378(void)
{
 int iVar1;
 uint uVar2;
 int *piVar3;
 uVar2 = 0;
 iVar1 = 6;
 piVar3 = &DAT_fff7e4c8;
 do {
  uVar2 = (uVar2 & 0xffff) + (*piVar3 + 0x1fU >> 5);
  piVar3 = piVar3 + 4;
  iVar1 = iVar1 + -1;
 } while (iVar1 != 0);
 DAT_00008dba = 0x8a;
 if ((uVar2 & 0xffff) != 0) {
  DAT_00008dba = (undefined1)(0x28a / (uVar2 & 0xffff));
 }
 return;
}

/* @@ 0xFFF143A6 sub_FFF143A6 | 148B | ghidra | callers(2): sub_FFF1B771, sub_FFF1B9B1 */
void sub_FFF143A6(void)
{
 undefined1 *puVar1;
 undefined1 *puVar2;
 uint uVar3;
 uint uVar4;
 undefined1 *puVar5;
 undefined1 *puVar6;
 uint uVar7;
 DAT_00008db8 = 0;
 do {
  sub_FFF1435A();
  puVar5 = _DAT_00000530;
  uVar7 = DAT_00000538;
  for (uVar4 = DAT_0000053c; uVar4 != 0; uVar4 = uVar4 - uVar3) {
   uVar3 = 0x20;
   if (uVar4 < 0x20) {
    uVar3 = uVar4;
   }
   uVar3 = uVar3 & 0xff;
   sub_FFF175AE(uVar7,puVar5,uVar3);
   uVar7 = uVar7 + uVar3;
   puVar5 = puVar5 + uVar3;
  }
  uVar4 = DAT_0000053c;
  puVar5 = DAT_00000534;
  puVar6 = _DAT_00000530;
  while (uVar4 != 0) {
   uVar7 = 0x20;
   if (uVar4 < 0x20) {
    uVar7 = uVar4;
   }
   uVar7 = uVar7 & 0xff;
   uVar4 = uVar4 - uVar7;
   puVar1 = puVar5;
   puVar2 = puVar6;
   for (uVar3 = uVar7; uVar3 != 0; uVar3 = uVar3 - 1) {
    *puVar1 = *puVar2;
    puVar1 = puVar1 + 1;
    puVar2 = puVar2 + 1;
   }
   puVar6 = puVar6 + uVar7;
   puVar5 = puVar5 + uVar7;
  }
  DAT_00008db8 = DAT_00008db8 + 1;
 } while (DAT_00008db8 < 6);
 DAT_00008db9 = DAT_00008db9 & 0x7f;
 DAT_00008db8 = 0;
 sub_FFF1435A();
 DAT_00002cca = 0;
 sub_FFF14378();
 return;
}

/* @@ 0xFFF1443A sub_FFF1443A | 61B | ghidra | callers(4): sub_FFF17626, sub_FFF1C721, sub_FFF1C739, sub_FFF1C74E */
undefined4 sub_FFF1443A(void)
{
 short sVar1;
 char cVar2;
 undefined4 uVar3;
 cVar2 = DAT_00008db8;
 sVar1 = DAT_00002cca;
 DAT_00008db9 = DAT_00008db9 | 0x80;
 do {
  do {
   uVar3 = sub_FFF14477();
  } while (cVar2 != DAT_00008db8);
 } while (sVar1 != DAT_00002cca);
 DAT_00008db9 = DAT_00008db9 & 0x7f;
 return uVar3;
}

/* @@ 0xFFF14477 sub_FFF14477 | 199B | ghidra | callers(2): sub_FFF1443A, sub_FFF28C7C */
uint sub_FFF14477(void)
{
 uint in_R1;
 uint uVar1;
 byte *pbVar2;
 bool bVar3;
 byte *pbVar4;
 uint uVar5;
 uint uVar6;
 byte *local_18;
 byte *local_14;
 if (((DAT_00008db9 & 0x80) != 0) ||
  ((DAT_00008dba <= (byte)DAT_0000da18 && (DAT_0000da28 == '\0')))) {
  DAT_0000da18._1_1_ = 0;
  uVar1 = (uint)DAT_00002cca;
  DAT_00002cca = DAT_00002cca + 0x20;
  uVar5 = 0x20;
  if (DAT_0000053c < 0x20) {
   uVar5 = DAT_0000053c;
  }
  uVar6 = DAT_0000053c - (uVar5 & 0xff);
  local_14 = (byte *)(_DAT_00000530 + uVar1);
  local_18 = (byte *)(DAT_00000534 + uVar1);
  DAT_0000053c = uVar6;
  uVar1 = sub_FFF1AC14(&local_14,&local_18,uVar5 & 0xff);
  uVar1 = uVar1 & 0xff;
  if (uVar1 == 0) {
   in_R1 = 0;
  }
  else {
   pbVar2 = local_18;
   pbVar4 = local_14;
   for (uVar5 = uVar1; uVar5 != 0; uVar5 = uVar5 - 1) {
    *pbVar2 = *pbVar4;
    pbVar2 = pbVar2 + 1;
    pbVar4 = pbVar4 + 1;
   }
   bVar3 = sub_FFF1754D((uint)(local_14 + (DAT_00000538 - _DAT_00000530)),local_14,uVar1);
   in_R1 = (uint)bVar3;
  }
  if (uVar6 == 0) {
   DAT_00008db8 = DAT_00008db8 + 1;
   if (5 < DAT_00008db8) {
    DAT_00008db8 = 0;
   }
   in_R1 = sub_FFF1435A();
   DAT_00002cca = 0;
  }
 }
 return in_R1;
}

/* @@ 0xFFF1453E sub_FFF1453E | 42B | ghidra | callers(1): sub_FFF17632 */
void sub_FFF1453E(void)
{
 undefined1 **ppuVar1;
 undefined1 *puVar2;
 undefined1 *puVar3;
 int iVar4;
 int iVar5;
 int iVar6;
 undefined1 *local_18;
 undefined1 *local_14;
 int local_c;
 iVar6 = 6;
 iVar5 = 0;
 do {
  puVar2 = &DAT_fff7e4bc + iVar5;
  ppuVar1 = &local_18;
  for (iVar4 = 0x10; iVar4 != 0; iVar4 = iVar4 + -1) {
   *(undefined1 *)ppuVar1 = *puVar2;
   ppuVar1 = (undefined1 **)((int)ppuVar1 + 1);
   puVar2 = puVar2 + 1;
  }
  puVar2 = local_14;
  puVar3 = local_18;
  for (iVar4 = local_c; iVar4 != 0; iVar4 = iVar4 + -1) {
   *puVar2 = *puVar3;
   puVar2 = puVar2 + 1;
   puVar3 = puVar3 + 1;
  }
  iVar5 = iVar5 + 0x10;
  iVar6 = iVar6 + -1;
 } while (iVar6 != 0);
 return;
}

/* @@ 0xFFF14568 sub_FFF14568 | 31B | ghidra | callers(9): sub_FFF1F69A, sub_FFF1F761, sub_FFF1F7F5, sub_FFF238D4, sub_FFF3B095 */
void sub_FFF14568(uint param_1)
{
 if ((param_1 & 1) == 0) {
  DAT_0000a81b = DAT_0000a81b & 0xbf;
 }
 else {
  DAT_0000a81b = DAT_0000a81b | 0x40;
 }
 DAT_0000a81b = DAT_0000a81b | 0x80;
 DAT_0000da47._1_1_ = 0;
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 return;
}

/* @@ 0xFFF14587 sub_FFF14587 | 39B | ghidra | callers(26): sub_FFF15617, sub_FFF157D2, sub_FFF158E9, sub_FFF15C65, sub_FFF15D58 */
void sub_FFF14587(char param_1)
{
 DAT_0000aef9 = DAT_0000aef9 | 0x80;
 DAT_0000a81c = param_1 == '\x01';
 DAT_0000da45._1_1_ = 0;
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 return;
}

/* @@ 0xFFF145AE sub_FFF145AE | 39B | ghidra | callers(9): sub_FFF1565A, sub_FFF1671C, sub_FFF167A1, sub_FFF23CCC, sub_FFF240BF */
void sub_FFF145AE(char param_1)
{
 DAT_0000aef9 = DAT_0000aef9 & 0x7f;
 DAT_0000a81c = param_1 != '\x01';
 DAT_0000da45._1_1_ = 0;
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 return;
}

/* @@ 0xFFF145D5 sub_FFF145D5 | 201B | ghidra | callers(1): sub_FFF268D9 */
void sub_FFF145D5(void)
{
 uint uVar1;
 char cVar5;
 undefined1 *puVar2;
 undefined1 *puVar3;
 char *pcVar4;
 char *pcVar6;
 int iVar7;
 uint uVar8;
 undefined1 *puVar9;
 int iVar10;
 int iVar11;
 cVar5 = sub_FFF2BE21();
 if (cVar5 == '\x01') {
  DAT_0000b440 = DAT_0000b440 & 0x7f;
 }
 else {
  DAT_0000b440 = DAT_0000b440 | 0x80;
 }
 puVar9 = &DAT_0000b441;
 iVar11 = 0;
 iVar10 = 0xe;
 do {
  puVar2 = puVar9;
  for (iVar7 = 6; iVar7 != 0; iVar7 = iVar7 + -1) {
   *puVar2 = 0x20;
   puVar2 = puVar2 + 1;
  }
  puVar9 = puVar9 + 6;
  iVar10 = iVar10 + -1;
 } while (iVar10 != 0);
 uVar8 = (uint)DAT_000005e7;
 if (uVar8 < 3) {
  iVar10 = uVar8 * 0xe;
  iVar7 = 0;
  puVar9 = &DAT_0000b441;
  do {
   uVar1 = (uint)(byte)(&LAB_fff9ace9)[iVar7 + iVar10];
   if (uVar1 != 0xff) {
    puVar2 = (&PTR_DAT_fff7f160)[uVar1 * 2];
    puVar3 = puVar9;
    for (uVar8 = (uint)(byte)(&DAT_fff7f15c)[uVar1 * 8]; uVar8 != 0; uVar8 = uVar8 - 1) {
     *puVar3 = *puVar2;
     puVar3 = puVar3 + 1;
     puVar2 = puVar2 + 1;
    }
    uVar8 = (uint)DAT_000005e7;
    iVar10 = uVar8 * 0xe;
    if ((&LAB_fff9ace9)[iVar10 + iVar7] == DAT_000005f7) {
     iVar11 = iVar7;
    }
   }
   iVar7 = iVar7 + 1;
   puVar9 = puVar9 + 6;
  } while (iVar7 < 0xe);
  if (uVar8 == 2) {
   pcVar6 = "(!\"#) ";
   pcVar4 = &DAT_0000b447;
   for (iVar10 = 6; iVar10 != 0; iVar10 = iVar10 + -1) {
    *pcVar4 = *pcVar6;
    pcVar4 = pcVar4 + 1;
    pcVar6 = pcVar6 + 1;
   }
  }
  if (DAT_000005f9 == '\x01') {
   DAT_0000b43f = (undefined1)iVar11;
  }
  else if (DAT_000005f9 == '\x02') {
   DAT_0000b43f = 0xe;
  }
 }
 sub_FFF2501F(2,&DAT_0000b495);
 return;
}

/* @@ 0xFFF1469E sub_FFF1469E | 9B | ghidra | callers(0):  */
undefined4 sub_FFF1469E(undefined1 *param_1)
{
 *param_1 = 4;
 sub_FFF157D2();
 return 2;
}

/* @@ 0xFFF146A7 sub_FFF146A7 | 9B | ghidra | callers(0):  */
undefined4 sub_FFF146A7(undefined1 *param_1)
{
 *param_1 = 4;
 sub_FFF156DF();
 return 2;
}

/* @@ 0xFFF146B0 sub_FFF146B0 | 103B | ghidra | callers(3): sub_FFF1632A, sub_FFF1653F, sub_FFF16573 */
void sub_FFF146B0(void)
{
 uint uVar1;
 uVar1 = (uint)DAT_000005e9;
 DAT_000005ec._1_1_ = '\0';
 if (uVar1 < 0x5e) {
  DAT_000005ec._1_1_ = (char)((*(ushort *)(&DAT_fff7e524 + uVar1 * 0x10) + 5) / 0x14);
  if ((*(ushort *)(&DAT_fff7e524 + uVar1 * 0x10) + 5) % 0x14 == 0) {
   DAT_000005ec._1_1_ = DAT_000005ec._1_1_ + -1;
  }
 }
 else if (uVar1 == 0x5f) {
  DAT_000005ec._2_2_ = 0x203;
  DAT_000005ec._1_1_ = '\x15';
 }
 if (uVar1 == 0x5e) {
  DAT_000005ec._1_1_ = '\x02';
 }
 else if (uVar1 == 0x60) {
  DAT_000005ec._1_1_ = '\x01';
 }
 else if ((uVar1 == 0x62) || (uVar1 == 0x61)) {
  DAT_000005ec._1_1_ = '\0';
 }
 return;
}

/* @@ 0xFFF14717 sub_FFF14717 | 593B | ghidra | callers(5): sub_FFF1612A, sub_FFF161C6, sub_FFF1632A, sub_FFF1653F, sub_FFF16573 | strings:  !"#$%&'()*+,-./:;<=>?@[\]^_`{|}~;  !"#$%&'()*+,-./:;<=>?@[\]^_`{|}~; /?^.,@*; !$&?"'-/.,:;() */
void sub_FFF14717(void)
{
 undefined2 *puVar1;
 int iVar2;
 uint uVar3;
 char *pcVar4;
 uint uVar5;
 uint uVar6;
 undefined2 *puVar7;
 int iVar8;
 uVar6 = (uint)DAT_000005e9;
 iVar8 = 0x14;
 puVar7 = &DAT_0000a81d;
 do {
  puVar1 = puVar7;
  for (iVar2 = 2; iVar2 != 0; iVar2 = iVar2 + -1) {
   *(undefined1 *)puVar1 = 0x20;
   puVar1 = (undefined2 *)((int)puVar1 + 1);
  }
  *(undefined1 *)(puVar7 + 1) = 0;
  puVar7 = (undefined2 *)((int)puVar7 + 3);
  iVar8 = iVar8 + -1;
 } while (iVar8 != 0);
 if (uVar6 < 0x5e) {
  if (DAT_000005ec._0_1_ == 0) {
   puVar7 = (undefined2 *)(&PTR_LAB_fff7e520)[uVar6 * 4];
   for (uVar3 = 0; uVar3 = uVar3 & 0xff, uVar3 < (byte)(&DAT_fff7e51c)[uVar6 * 0x10];
     uVar3 = uVar3 + 1) {
    *(undefined2 *)((int)&DAT_0000a81d + uVar3 * 3) = *puVar7;
    (&DAT_0000a81f)[uVar3 * 3] = 2;
    puVar7 = puVar7 + 1;
   }
   uVar3 = 0;
   iVar8 = 0xf;
   puVar7 = &DAT_0000a82c;
   do {
    pcVar4 = (&PTR_DAT_fff7e528)[uVar6 * 4] + (uVar3 & 0xffff);
    if (*pcVar4 == '\0') {
     return;
    }
    *puVar7 = *(undefined2 *)pcVar4;
    *(undefined1 *)(puVar7 + 1) = 2;
    uVar3 = (uVar3 & 0xffff) + 2;
    puVar7 = (undefined2 *)((int)puVar7 + 3);
    iVar8 = iVar8 + -1;
   } while (iVar8 != 0);
  }
  else {
   uVar3 = ((uint)DAT_000005ec._0_1_ * 0x14 + -5) * 2;
   iVar8 = 0x14;
   puVar7 = &DAT_0000a81d;
   do {
    pcVar4 = (&PTR_DAT_fff7e528)[uVar6 * 4] + (uVar3 & 0xffff);
    if (*pcVar4 == '\0') {
     return;
    }
    *puVar7 = *(undefined2 *)pcVar4;
    *(undefined1 *)(puVar7 + 1) = 2;
    uVar3 = (uVar3 & 0xffff) + 2;
    puVar7 = (undefined2 *)((int)puVar7 + 3);
    iVar8 = iVar8 + -1;
   } while (iVar8 != 0);
  }
 }
 else if (uVar6 == 0x5f) {
  uVar6 = (uint)DAT_000005ec._0_1_;
  uVar3 = (uint)DAT_000005ec._2_1_;
  if (uVar6 <= uVar3) {
   uVar5 = uVar6 * 0x14;
   iVar8 = 0x14;
   pcVar4 = (char *)&DAT_0000a81d;
   do {
    if ((&DAT_fff98672)[uVar5 & 0xffff] == '\0') break;
    *pcVar4 = (&DAT_fff98672)[uVar5 & 0xffff];
    pcVar4[2] = '\x01';
    uVar5 = (uVar5 & 0xffff) + 1;
    pcVar4 = pcVar4 + 3;
    iVar8 = iVar8 + -1;
   } while (iVar8 != 0);
  }
  if (uVar6 == uVar3) {
   uVar3 = 0;
   for (uVar6 = (4 - (uint)(byte)DAT_000005ec) * 5; uVar6 = uVar6 & 0xff, uVar6 < 0x14;
     uVar6 = uVar6 + 1) {
    pcVar4 = (char *)((int)&DAT_fff986f7 + (uVar3 & 0xffff));
    if (*pcVar4 == '\0') {
     return;
    }
    *(undefined2 *)((int)&DAT_0000a81d + uVar6 * 3) = *(undefined2 *)pcVar4;
    (&DAT_0000a81f)[uVar6 * 3] = 2;
    uVar3 = (uVar3 & 0xffff) + 2;
   }
  }
  else if (uVar3 < uVar6) {
   uVar6 = (((uVar6 - uVar3) + -1) * 0x14 + (uint)(byte)DAT_000005ec * 5) * 2;
   iVar8 = 0x14;
   puVar7 = &DAT_0000a81d;
   do {
    pcVar4 = (char *)((int)&DAT_fff986f7 + (uVar6 & 0xffff));
    if (*pcVar4 == '\0') {
     return;
    }
    *puVar7 = *(undefined2 *)pcVar4;
    *(undefined1 *)(puVar7 + 1) = 2;
    uVar6 = (uVar6 & 0xffff) + 2;
    puVar7 = (undefined2 *)((int)puVar7 + 3);
    iVar8 = iVar8 + -1;
   } while (iVar8 != 0);
  }
 }
 else if (uVar6 == 0x5e) {
  iVar8 = 0x14;
  uVar6 = (uint)DAT_000005ec._0_1_ * 0x14;
  pcVar4 = (char *)&DAT_0000a81d;
  do {
   if ((&DAT_fff98672)[uVar6 & 0xffff] == '\0') {
    return;
   }
   *pcVar4 = (&DAT_fff98672)[uVar6 & 0xffff];
   pcVar4[2] = '\x01';
   uVar6 = (uVar6 & 0xffff) + 1;
   pcVar4 = pcVar4 + 3;
   iVar8 = iVar8 + -1;
  } while (iVar8 != 0);
 }
 else if (uVar6 == 0x60) {
  iVar8 = 0x14;
  uVar6 = (uint)DAT_000005ec._0_1_ * 0x14;
  pcVar4 = (char *)&DAT_0000a81d;
  do {
   if (" !\"#$%&\'()*+,-./:;<=>?@[\\]^_`{|}~"[uVar6 & 0xffff] == '\0') {
    return;
   }
   *pcVar4 = " !\"#$%&\'()*+,-./:;<=>?@[\\]^_`{|}~"[uVar6 & 0xffff];
   pcVar4[2] = '\x01';
   uVar6 = (uVar6 & 0xffff) + 1;
   pcVar4 = pcVar4 + 3;
   iVar8 = iVar8 + -1;
  } while (iVar8 != 0);
 }
 else if (uVar6 == 0x62) {
  iVar8 = 0;
  uVar6 = (uint)DAT_000005ec._0_1_ * 0x14;
  if ((DAT_00000541 & 1) != 0) {
   iVar8 = sub_FFF15C3E();
  }
  iVar2 = 0x14;
  pcVar4 = (char *)&DAT_0000a81d;
  do {
   uVar6 = uVar6 & 0xffff;
   if ("/?^.,@*"[uVar6] == '\0') break;
   *pcVar4 = "/?^.,@*"[uVar6];
   pcVar4[2] = '\x01';
   uVar6 = uVar6 + 1;
   pcVar4 = pcVar4 + 3;
   iVar2 = iVar2 + -1;
  } while (iVar2 != 0);
  if (iVar8 == 0) {
   iVar8 = ((uVar6 & 0xffff) - 1) * 3;
   *(undefined1 *)((int)&DAT_0000a81d + iVar8) = 0x20;
   (&DAT_0000a81f)[iVar8] = 0;
   return;
  }
 }
 else if (uVar6 == 0x61) {
  iVar8 = 0x14;
  uVar6 = (uint)DAT_000005ec._0_1_ * 0x14;
  pcVar4 = (char *)&DAT_0000a81d;
  do {
   if ("!$&?\"\'-/.,:;()\r"[uVar6 & 0xffff] == '\0') {
    return;
   }
   *pcVar4 = "!$&?\"\'-/.,:;()\r"[uVar6 & 0xffff];
   pcVar4[2] = '\x01';
   uVar6 = (uVar6 & 0xffff) + 1;
   pcVar4 = pcVar4 + 3;
   iVar8 = iVar8 + -1;
  } while (iVar8 != 0);
 }
 return;
}

/* @@ 0xFFF14968 sub_FFF14968 | 183B | ghidra | callers(1): sub_FFF268D9 */
void sub_FFF14968(void)
{
 char cVar1;
 undefined2 *puVar2;
 undefined2 *puVar3;
 undefined2 *puVar4;
 int iVar5;
 int iVar6;
 undefined2 uVar7;
 int iVar8;
 DAT_0000b43f = DAT_000005ec._0_1_ + '\x01';
 DAT_0000b440 = DAT_000005ec._1_1_ + '\x01';
 cVar1 = sub_FFF2BE21();
 iVar5 = 0;
 if (cVar1 == '\x01') {
  DAT_0000b442 = DAT_0000b442 & 0x7f;
 }
 else {
  DAT_0000b442 = DAT_0000b442 | 0x80;
 }
 iVar8 = 0;
 uVar7 = 0x14;
 iVar6 = 0x14;
 puVar3 = &DAT_0000a81d;
 puVar2 = (undefined2 *)&DAT_0000b443;
 do {
  *puVar2 = *puVar3;
  if (DAT_000005e8 == '\x03') {
   if ((DAT_000005ec._0_1_ != '\0') || (puVar4 = &DAT_fff9dde8, iVar5 != 0)) {
    if ((DAT_000005ec._2_1_ == DAT_000005ec._1_1_) ||
     ((DAT_000005ec._0_1_ != DAT_000005ec._2_1_ ||
      (iVar8 != (4 - (uint)(byte)DAT_000005ec) * 5)))) goto LAB_fff149e4;
    puVar4 = &DAT_fff9ddeb;
   }
   *puVar2 = *puVar4;
  }
LAB_fff149e4:
  iVar5 = iVar5 + 1;
  puVar2 = puVar2 + 1;
  puVar3 = (undefined2 *)((int)puVar3 + 3);
  iVar8 = iVar8 + 1;
  iVar6 = iVar6 + -1;
  if (iVar6 == 0) {
   if (DAT_000005ec._0_1_ == DAT_000005f0) {
    uVar7 = _DAT_000005ea;
   }
   DAT_0000b441 = (undefined1)uVar7;
   sub_FFF2501F(2,&DAT_0000b46b);
   if ((DAT_0000b46b < 0x65) || (0x78 < DAT_0000b46b)) {
    return;
   }
   DAT_0000b441 = 0x14;
   return;
  }
 } while( true );
}

/* @@ 0xFFF14A1F sub_FFF14A1F | 176B | ghidra | callers(1): sub_FFF268D9 */
void sub_FFF14A1F(void)
{
 byte bVar1;
 char *pcVar2;
 byte *pbVar3;
 int iVar4;
 bool bVar5;
 undefined2 local_14;
 if (((DAT_0000aef9 & 0x80) != 0) == (bool)DAT_0000a81c) {
  DAT_0000b43f = DAT_000005fe + '\x01';
 }
 else {
  DAT_0000b43f = '\0';
 }
 iVar4 = 4;
 pbVar3 = (byte *)&DAT_000005fa;
 pcVar2 = &DAT_0000b440;
 do {
  bVar1 = *pbVar3;
  pbVar3 = pbVar3 + 1;
  sub_FFF14B34(pcVar2,bVar1);
  pcVar2 = pcVar2 + 1;
  iVar4 = iVar4 + -1;
 } while (iVar4 != 0);
 bVar5 = DAT_000005ff != '\0';
 if (bVar5) {
  local_14 = CONCAT11(DAT_000005fa * '\n' + DAT_000005fb,DAT_000005fc * '\n' + DAT_000005fd);
  sub_FFF16649(&local_14);
  DAT_0000b445._0_1_ = 0x28;
  ram0x0000b446 = local_14;
  DAT_0000b448 = 0x29;
 }
 DAT_0000b444 = bVar5;
 sub_FFF2501F(2,&DAT_0000b449);
 return;
}

/* @@ 0xFFF14ACF sub_FFF14ACF | 27B | ghidra | callers(2): sub_FFF14AEA, sub_FFF329EA */
char sub_FFF14ACF(void)
{
 char cVar1;
 cVar1 = '+';
 if (DAT_0000c3a7 != '\0') {
  cVar1 = '$';
 }
 if (DAT_0000c3a9 != '\0') {
  cVar1 = cVar1 + -8;
 }
 return cVar1;
}

/* @@ 0xFFF14AEA sub_FFF14AEA | 74B | ghidra | callers(1): sub_FFF14BFD */
void sub_FFF14AEA(int param_1,byte *param_2,byte *param_3)
{
 char cVar2;
 int iVar1;
 undefined1 *puVar3;
 int iVar4;
 undefined1 *puVar5;
 undefined1 *puVar6;
 cVar2 = sub_FFF14ACF();
 iVar1 = (int)cVar2;
 if (iVar1 < (int)(uint)*param_2) {
  puVar6 = (undefined1 *)(param_1 + iVar1);
  puVar5 = puVar6 + 1;
  iVar4 = (uint)*param_2 - iVar1;
  if ((int)puVar6 < (int)puVar5) {
   puVar5 = puVar5 + iVar4;
   puVar3 = puVar6 + iVar4;
   while( true ) {
    puVar3 = puVar3 + -1;
    puVar5 = puVar5 + -1;
    if (iVar4 == 0) break;
    *puVar5 = *puVar3;
    iVar4 = iVar4 + -1;
   }
  }
  else {
   puVar3 = puVar6;
   for (; iVar4 != 0; iVar4 = iVar4 + -1) {
    *puVar5 = *puVar3;
    puVar5 = puVar5 + 1;
    puVar3 = puVar3 + 1;
   }
  }
  *puVar6 = 0x15;
  *param_2 = *param_2 + 1;
 }
 if (iVar1 <= (int)(uint)*param_3) {
  *param_3 = *param_3 + 1;
 }
 return;
}

/* @@ 0xFFF14B34 sub_FFF14B34 | 26B | ghidra | callers(2): sub_FFF14A1F, sub_FFF14BFD */
void sub_FFF14B34(char *param_1,byte param_2)
{
 if (param_2 == 0) {
  *param_1 = '\x0f';
  return;
 }
 if (param_2 < 10) {
  *param_1 = param_2 + 0x30;
  return;
 }
 *param_1 = '\x04';
 return;
}

/* @@ 0xFFF14B4E sub_FFF14B4E | 175B | ghidra | callers(1): sub_FFF14BFD | strings: ab12; AB12; 123456789 */
void sub_FFF14B4E(char param_1,char param_2)
{
 undefined4 *puVar1;
 if (param_1 != '\0') {
  if (param_1 != '\x01') {
   return;
  }
  if (param_2 != '\0') {
   if (param_2 == '\x01') {
    DAT_0000b2ad = CONCAT13(0x1c,DAT_0000b2ad._1_3_);
   }
   DAT_0000b265 = 0x31;
   DAT_0000b26d = 0x32;
   DAT_0000b275 = 0x33;
   DAT_0000b27d = 0x34;
   DAT_0000b285 = 0x35;
   DAT_0000b28d = 0x36;
   DAT_0000b295 = 0x37;
   DAT_0000b29d = 0x38;
   DAT_0000b2a5 = 0x39;
   DAT_0000b2b5 = 0xf;
   _DAT_0000b2bd = 0x4345;
   return;
  }
  if (DAT_000005f8 == '\x06') {
   puVar1 = &aAb12;
   goto LAB_fff14b8a;
  }
 }
 puVar1 = &aAb12_0;
LAB_fff14b8a:
 DAT_0000b2ad = *puVar1;
 return;
}

/* @@ 0xFFF14BFD sub_FFF14BFD | 2586B | ghidra | callers(0):  | strings: (M ); (RT ); (MY ); (d ); (T );         ; ab12    ; AB12     */
/* WARNING: Restarted to delay deadcode elimination for space: ram */
void sub_FFF14BFD(void)
{
 char cVar5;
 undefined1 *puVar1;
 undefined1 *puVar2;
 undefined4 *puVar3;
 char *pcVar4;
 int iVar6;
 int iVar7;
 int iVar8;
 byte bVar9;
 char *pcVar10;
 byte *pbVar11;
 uint uVar12;
 char *pcVar13;
 byte local_30 [4];
 byte local_2c [4];
 undefined1 *local_28;
 char *local_24;
 cVar5 = sub_FFF2BE21();
 sub_FFF2E6B7(&DAT_0000b217,DAT_0000c0d9 + -0x25);
 puVar1 = &DAT_0000b21e;
 local_28 = &DAT_0000b217;
 for (iVar6 = 0x46; iVar6 != 0; iVar6 = iVar6 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_0000b265;
 iVar6 = 0x10;
 do {
  puVar2 = puVar1;
  for (iVar7 = 8; iVar7 != 0; iVar7 = iVar7 + -1) {
   *puVar2 = 0x20;
   puVar2 = puVar2 + 1;
  }
  puVar1 = puVar1 + 8;
  iVar6 = iVar6 + -1;
 } while (iVar6 != 0);
 puVar1 = &DAT_0000b2c6;
 for (iVar6 = 6; iVar6 != 0; iVar6 = iVar6 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_0000b2cc;
 for (iVar6 = 6; iVar6 != 0; iVar6 = iVar6 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 DAT_0000b2d4 = 0;
 if (DAT_00000542 != '\0') {
  DAT_0000b21c = DAT_0000b21c | 0xc0;
  DAT_0000b219 = 0;
  DAT_0000b21d = DAT_0000b21d & 0x3f;
  if (((DAT_0000aef9 & 0x80) != 0) == (bool)DAT_0000a81c) {
   DAT_0000b21a = 2;
  }
  else {
   DAT_0000b21a = 0;
  }
  DAT_0000b2c5 = DAT_0000b2c5 & 0xbf;
  local_24 = &DAT_0000b21e;
  if (DAT_00000651 == '\x01') {
   DAT_0000b264 = 0x17;
   DAT_0000b21c = DAT_0000b21c & 0x7f;
   sub_FFF14B4E('\x01','\x01');
   DAT_0000b219 = 1;
   iVar6 = 0;
   pcVar4 = &DAT_0000b21e;
   do {
    pcVar10 = pcVar4 + 1;
    pcVar13 = pcVar10;
    if ((iVar6 == (iVar6 / 3) * 3) && (iVar6 != 0)) {
     *pcVar4 = '.';
     pcVar13 = pcVar4 + 2;
     pcVar4 = pcVar10;
    }
    pbVar11 = (byte *)(iVar6 + 0x60c);
    iVar6 = iVar6 + 1;
    sub_FFF14B34(pcVar4,*pbVar11);
    pcVar4 = pcVar13;
   } while (iVar6 < 9);
   *pcVar13 = '-';
   iVar6 = 0;
   pcVar4 = pcVar13 + 1;
   do {
    pcVar10 = pcVar4 + 1;
    pcVar13 = pcVar10;
    if ((iVar6 == (iVar6 / 3) * 3) && (iVar6 != 0)) {
     *pcVar4 = '.';
     pcVar13 = pcVar4 + 2;
     pcVar4 = pcVar10;
    }
    pbVar11 = (byte *)(iVar6 + 0x62a);
    iVar6 = iVar6 + 1;
    sub_FFF14B34(pcVar4,*pbVar11);
    pcVar4 = pcVar13;
   } while (iVar6 < 9);
   if (DAT_00000650 == '\0') {
    DAT_0000b21b = DAT_0000064d / 3 + DAT_0000064d;
    DAT_0000b21d = DAT_0000b21d & 0xbf | 0x80;
   }
   else {
    local_28[4] = DAT_0000064d / 3 + DAT_0000064d + '\f';
    local_28[6] = local_28[6] & 0x7f;
    local_28[6] = local_28[6] | 0x40;
   }
   pcVar10 = "<>    ";
   local_28[0xae] = local_28[0xae] | 0x80;
   local_28[0xae] = local_28[0xae] & 0xdf;
   pcVar4 = local_28 + 0xaf;
   for (iVar6 = 6; local_24 = pcVar13, iVar6 != 0; iVar6 = iVar6 + -1) {
    *pcVar4 = *pcVar10;
    pcVar4 = pcVar4 + 1;
    pcVar10 = pcVar10 + 1;
   }
   goto LAB_fff15608;
  }
  if (DAT_00000651 == '\x02') {
   DAT_0000b264 = DAT_0000064c + 2;
   sub_FFF14B4E('\x01','\x01');
   iVar6 = 0;
   pcVar4 = local_24;
   do {
    pcVar13 = pcVar4 + 1;
    if ((iVar6 == (iVar6 / 3) * 3) && (iVar6 != 0)) {
     *pcVar4 = '.';
     pcVar10 = pcVar4 + 2;
     pcVar4 = pcVar13;
     pcVar13 = pcVar10;
    }
    pbVar11 = (byte *)(iVar6 + 0x60c);
    iVar6 = iVar6 + 1;
    sub_FFF14B34(pcVar4,*pbVar11);
    pcVar4 = pcVar13;
   } while (iVar6 < 10);
   bVar9 = DAT_0000064d / 3;
LAB_fff152c3:
   DAT_0000b21b = bVar9 + DAT_0000064d;
  }
  else {
   if (DAT_00000651 == '\x03') {
    DAT_0000b264 = DAT_0000064c + 2;
    sub_FFF14B4E('\x01','\x01');
    iVar6 = 0;
    iVar7 = 10;
    pbVar11 = &DAT_0000060c;
    pcVar4 = local_24;
    do {
     if (iVar6 == 4) {
LAB_fff1529f:
      *pcVar4 = '.';
      pcVar13 = pcVar4 + 1;
      pcVar10 = pcVar4 + 2;
     }
     else {
      pcVar13 = pcVar4;
      pcVar10 = pcVar4 + 1;
      if (iVar6 == 7) goto LAB_fff1529f;
     }
     pcVar4 = pcVar10;
     bVar9 = *pbVar11;
     pbVar11 = pbVar11 + 1;
     iVar6 = iVar6 + 1;
     sub_FFF14B34(pcVar13,bVar9);
     iVar7 = iVar7 + -1;
    } while (iVar7 != 0);
    bVar9 = 0;
    if (DAT_0000064d != 0) {
     bVar9 = (byte)((int)(DAT_0000064d - 1) / 3);
    }
    goto LAB_fff152c3;
   }
   if (DAT_00000651 == '\x05') {
    DAT_0000b264 = DAT_0000064c + 2;
    sub_FFF14B4E('\x01','\x01');
    pcVar4 = local_24;
    for (uVar12 = 0; uVar12 = uVar12 & 0xff, uVar12 < DAT_0000064c; uVar12 = uVar12 + 1) {
     if (uVar12 == 2) {
LAB_fff152ed:
      *pcVar4 = '.';
      pcVar13 = pcVar4 + 1;
      pcVar10 = pcVar4 + 2;
     }
     else {
      pcVar13 = pcVar4;
      pcVar10 = pcVar4 + 1;
      if (uVar12 == 5) goto LAB_fff152ed;
     }
     pcVar4 = pcVar10;
     sub_FFF14B34(pcVar13,*(byte *)(uVar12 + 0x60c));
    }
    cVar5 = '\x02';
    if ((DAT_0000064d != 5) && (cVar5 = '\0', 1 < DAT_0000064d)) {
     cVar5 = '\x01';
    }
    DAT_0000b21b = cVar5 + DAT_0000064d;
   }
   else {
    if (DAT_00000651 != '\x04') {
     if (DAT_00000651 == '\x06') {
      DAT_0000b264 = DAT_0000064c + 4;
      sub_FFF14B4E('\x01','\x02');
      pcVar4 = local_24;
      sub_FFF14B34(local_24,DAT_0000060c);
      sub_FFF14B34(pcVar4 + 1,DAT_0000060d);
      pcVar4[2] = '\x13';
      sub_FFF14B34(pcVar4 + 3,DAT_0000060e);
      sub_FFF14B34(pcVar4 + 4,DAT_0000060f);
      if (DAT_00000541 == 0) {
       pcVar4[5] = '.';
      }
      else {
       pcVar4[5] = '\'';
      }
      sub_FFF14B34(pcVar4 + 6,DAT_00000610);
      sub_FFF14B34(pcVar4 + 7,DAT_00000611);
      if (DAT_00000541 == 0) {
       pcVar4[8] = '\'';
      }
      else {
       pcVar4[8] = '\"';
      }
      if (DAT_00000652 == '\x02') {
       pcVar4[9] = 'N';
      }
      else {
       pcVar4[9] = 'S';
      }
      local_28[4] = (char)((int)(uint)DAT_0000064d >> 1) + DAT_0000064d;
      local_28[0xae] = local_28[0xae] | 0x80;
      local_28[0xae] = local_28[0xae] | 0x20;
      pcVar4 = local_28 + 0xaf;
      pcVar13 = "N/S   ";
      for (iVar6 = 6; iVar6 != 0; iVar6 = iVar6 + -1) {
       *pcVar4 = *pcVar13;
       pcVar4 = pcVar4 + 1;
       pcVar13 = pcVar13 + 1;
      }
     }
     else if (DAT_00000651 == '\a') {
      DAT_0000b264 = DAT_0000064c + 4;
      sub_FFF14B4E('\x01','\x02');
      pcVar4 = local_24;
      sub_FFF14B34(local_24,DAT_0000060c);
      sub_FFF14B34(pcVar4 + 1,DAT_0000060d);
      sub_FFF14B34(pcVar4 + 2,DAT_0000060e);
      pcVar4[3] = '\x13';
      sub_FFF14B34(pcVar4 + 4,DAT_0000060f);
      sub_FFF14B34(pcVar4 + 5,DAT_00000610);
      if (DAT_00000541 == 0) {
       pcVar4[6] = '.';
      }
      else {
       pcVar4[6] = '\'';
      }
      sub_FFF14B34(pcVar4 + 7,DAT_00000611);
      sub_FFF14B34(pcVar4 + 8,DAT_00000612);
      if (DAT_00000541 == 0) {
       pcVar4[9] = '\'';
      }
      else {
       pcVar4[9] = '\"';
      }
      if (DAT_00000652 == '\x04') {
       pcVar4[10] = 'E';
      }
      else {
       pcVar4[10] = 'W';
      }
      cVar5 = '\x02';
      if ((DAT_0000064d < 5) && (cVar5 = '\0', 2 < DAT_0000064d)) {
       cVar5 = '\x01';
      }
      local_28[4] = cVar5 + DAT_0000064d;
      local_28[0xae] = local_28[0xae] | 0x80;
      local_28[0xae] = local_28[0xae] | 0x20;
      pcVar4 = local_28 + 0xaf;
      pcVar13 = "E/W   ";
      for (iVar6 = 6; iVar6 != 0; iVar6 = iVar6 + -1) {
       *pcVar4 = *pcVar13;
       pcVar4 = pcVar4 + 1;
       pcVar13 = pcVar13 + 1;
      }
     }
     else if (DAT_00000651 == '\b') {
      DAT_0000b264 = DAT_0000064c + 3;
      sub_FFF14B4E('\x01','\x02');
      pcVar4 = local_24 + 1;
      if (DAT_0000064f == '\0') {
       *local_24 = '\x04';
       pcVar13 = pcVar4;
       for (uVar12 = (uint)DAT_0000064c; uVar12 != 0; uVar12 = uVar12 - 1) {
        *pcVar13 = '\x14';
        pcVar13 = pcVar13 + 1;
       }
       pcVar4 = pcVar4 + DAT_0000064c;
      }
      else {
       if (DAT_00000652 == '\x01') {
        *local_24 = '\x14';
       }
       else {
        *local_24 = '+';
       }
       for (uVar12 = 0; uVar12 = uVar12 & 0xff, uVar12 < DAT_0000064c; uVar12 = uVar12 + 1) {
        sub_FFF14B34(pcVar4,*(byte *)(uVar12 + 0x60c));
        pcVar4 = pcVar4 + 1;
       }
      }
      if (DAT_00000541 == 0) {
       *pcVar4 = 'm';
      }
      else {
       pcVar4[0] = 'f';
       pcVar4[1] = 't';
      }
      local_28[4] = DAT_0000064d + 1;
      local_28[0xae] = local_28[0xae] | 0x80;
      local_28[0xae] = local_28[0xae] | 0x20;
      puVar1 = local_28 + 0xaf;
      puVar2 = &DAT_fff9deae;
      for (iVar6 = 6; iVar6 != 0; iVar6 = iVar6 + -1) {
       *puVar1 = *puVar2;
       puVar1 = puVar1 + 1;
       puVar2 = puVar2 + 1;
      }
     }
     goto LAB_fff15608;
    }
    DAT_0000b264 = DAT_0000064c + 6;
    sub_FFF14B4E('\x01','\x01');
    if (DAT_00000540 == '\"') {
     if (DAT_00000652 == '\0') {
      *local_24 = '+';
     }
     else {
      *local_24 = '\x14';
     }
     local_24 = local_24 + 1;
    }
    pcVar4 = local_24;
    for (uVar12 = 0; uVar12 = uVar12 & 0xff, uVar12 < DAT_0000064c; uVar12 = uVar12 + 1) {
     pcVar13 = pcVar4;
     pcVar10 = pcVar4 + 1;
     if (uVar12 == 1) {
      *pcVar4 = '.';
      pcVar13 = pcVar4 + 1;
      pcVar10 = pcVar4 + 2;
     }
     pcVar4 = pcVar10;
     if ((DAT_00000540 == '\t') && (uVar12 == 4)) {
      *pcVar13 = '.';
      pcVar13 = pcVar4;
      pcVar4 = pcVar4 + 1;
     }
     sub_FFF14B34(pcVar13,*(byte *)(uVar12 + 0x60c));
    }
    if ((DAT_00000540 == '\"') || (DAT_00000540 == '!')) {
     builtin_strncpy(pcVar4," MHz",4);
    }
    if ((DAT_00000540 == '\"') && (uVar12 = 1, DAT_0000064d != 0)) {
     uVar12 = 2;
    }
    cVar5 = (char)uVar12;
    if (DAT_00000540 == '\t') {
     if (DAT_0000064d == 4) {
      cVar5 = '\x02';
     }
     else {
      cVar5 = DAT_0000064d != 0;
     }
    }
    if (DAT_00000540 == '!') {
     cVar5 = DAT_0000064d != 0;
    }
    DAT_0000b21b = cVar5 + DAT_0000064d;
    if (DAT_00000540 == '\"') {
     DAT_0000b2c5 = DAT_0000b2c5 | 0xa0;
     puVar1 = &DAT_0000b2c6;
     puVar2 = &DAT_fff9deae;
     for (iVar6 = 6; iVar6 != 0; iVar6 = iVar6 + -1) {
      *puVar1 = *puVar2;
      puVar1 = puVar1 + 1;
      puVar2 = puVar2 + 1;
     }
     goto LAB_fff15608;
    }
   }
  }
  DAT_0000b2c5 = DAT_0000b2c5 & 0x7f;
  goto LAB_fff15608;
 }
 puVar3 = &DAT_0000b1fb;
 for (iVar6 = 0x14; iVar6 != 0; iVar6 = iVar6 + -1) {
  *(undefined1 *)puVar3 = 0x20;
  puVar3 = (undefined4 *)((int)puVar3 + 1);
 }
 if (DAT_00000540 == '&') {
  DAT_0000b1fb = 0x284d2029;
  bVar9 = (byte)((int)(uint)DAT_00000541 >> 1);
LAB_fff14d17:
  DAT_0000b1fb._2_2_ = CONCAT11(bVar9 + 0x31,(undefined1)DAT_0000b1fb);
 }
 else {
  if (DAT_00000540 == '\'') {
   pcVar4 = (char *)&DAT_0000b1fb;
   pcVar13 = "(RT )";
   for (iVar6 = 5; iVar6 != 0; iVar6 = iVar6 + -1) {
    *pcVar4 = *pcVar13;
    pcVar4 = pcVar4 + 1;
    pcVar13 = pcVar13 + 1;
   }
  }
  else {
   if (DAT_00000540 != '\x12') {
    if (DAT_00000540 == '\x1a') {
     DAT_0000b1fb = 0x28642029;
     sub_FFF14194((char *)((int)&DAT_0000b1fb + 2),&DAT_00000541,1);
     sub_FFF28053((char *)&DAT_0000b1fb,'\x14','0','\x0f');
    }
    else if (DAT_00000540 == ')') {
     DAT_0000b1fb = 0x28542029;
     bVar9 = DAT_00000541;
     goto LAB_fff14d17;
    }
    goto LAB_fff14d19;
   }
   pcVar4 = (char *)&DAT_0000b1fb;
   pcVar13 = "(MY )";
   for (iVar6 = 5; iVar6 != 0; iVar6 = iVar6 + -1) {
    *pcVar4 = *pcVar13;
    pcVar4 = pcVar4 + 1;
    pcVar13 = pcVar13 + 1;
   }
  }
  DAT_0000b1fb = CONCAT31(DAT_0000b1fb._0_3_,DAT_00000541 + 0x31);
 }
LAB_fff14d19:
 if (DAT_000005e7 == '\x06') {
  DAT_0000b219 = 2;
  if (DAT_00000540 != '\x1b') goto LAB_fff14d3e;
  DAT_0000b2d4 = 1;
 }
 else {
  DAT_0000b219 = 0;
LAB_fff14d3e:
  DAT_0000b2d4 = 0;
 }
 DAT_0000b264 = DAT_000005e4;
 if (DAT_00000540 == '\x12') {
  puVar1 = &DAT_0000b21e;
  puVar2 = &DAT_00000554;
  for (iVar6 = 8; iVar6 != 0; iVar6 = iVar6 + -1) {
   *puVar1 = *puVar2;
   puVar1 = puVar1 + 1;
   puVar2 = puVar2 + 1;
  }
  DAT_0000b226 = 0x2f;
  _DAT_0000b227 = DAT_0000055c;
  local_30[0] = DAT_000005e5;
  if (7 < DAT_000005e5) {
   local_30[0] = DAT_000005e5 + 1;
  }
LAB_fff14db6:
  DAT_0000b264 = DAT_000005e4 + 1;
 }
 else if (DAT_00000540 == '\x01') {
  puVar1 = &DAT_0000b21e;
  puVar2 = &DAT_00000554;
  for (uVar12 = (uint)DAT_000005e4; uVar12 != 0; uVar12 = uVar12 - 1) {
   *puVar1 = *puVar2;
   puVar1 = puVar1 + 1;
   puVar2 = puVar2 + 1;
  }
  local_2c[0] = DAT_000005e4;
  local_30[0] = DAT_000005e5;
  sub_FFF14AEA(0xb21e,local_2c,local_30);
  if (DAT_000005e4 < local_2c[0]) goto LAB_fff14db6;
 }
 else {
  uVar12 = 0;
  if (DAT_000005f1 == 0xf) {
   for (; uVar12 = uVar12 & 0xff, uVar12 < DAT_000005e4; uVar12 = uVar12 + 1) {
    if (*(char *)(uVar12 + 0x554) == '0') {
     (&DAT_0000b21e)[uVar12] = '\x0f';
    }
    else {
     (&DAT_0000b21e)[uVar12] = *(char *)(uVar12 + 0x554);
    }
   }
  }
  else {
   puVar1 = &DAT_0000b21e;
   puVar2 = &DAT_00000554;
   for (uVar12 = (uint)DAT_000005e4; uVar12 != 0; uVar12 = uVar12 - 1) {
    *puVar1 = *puVar2;
    puVar1 = puVar1 + 1;
    puVar2 = puVar2 + 1;
   }
  }
  local_30[0] = DAT_000005e5;
 }
 DAT_0000b21b = local_30[0];
 if (((DAT_0000aef9 & 0x80) != 0) == (bool)DAT_0000a81c) {
  if (DAT_000005e6 == '\0') {
   DAT_0000b21a = 1;
  }
  else {
   DAT_0000b21a = 2;
  }
 }
 else {
  DAT_0000b21a = 0;
 }
 if ((cVar5 == '\x01') && (DAT_000005f1 < 9)) {
  DAT_0000b21c = DAT_0000b21c & 0x3f;
 }
 else {
  DAT_0000b21c = DAT_0000b21c | 0xc0;
 }
 if (DAT_000005f1 == 0xf) {
  bVar9 = 0xf;
 }
 else {
  _DAT_0000b2bd = 0x8140;
  iVar7 = 0xb;
  pbVar11 = &DAT_fff9ad13;
  iVar6 = 0;
  do {
   uVar12 = (uint)DAT_000005f1;
   iVar8 = uVar12 * 0x60 + iVar6;
   if ((uVar12 == 0) || (uVar12 == 1)) {
    uVar12 = 2;
   }
   else if (uVar12 == 8) {
    uVar12 = 1;
   }
   else {
    uVar12 = (uint)(byte)(&DAT_fff7eafd)[iVar8];
   }
   bVar9 = *pbVar11;
   pbVar11 = pbVar11 + 1;
   puVar1 = *(undefined1 **)((int)&PTR_LAB_fff7eb00 + iVar8);
   puVar2 = &DAT_0000b265 + (uint)bVar9 * 8;
   for (; uVar12 != 0; uVar12 = uVar12 - 1) {
    *puVar2 = *puVar1;
    puVar2 = puVar2 + 1;
    puVar1 = puVar1 + 1;
   }
   iVar6 = iVar6 + 8;
   iVar7 = iVar7 + -1;
  } while (iVar7 != 0);
  bVar9 = DAT_000005f1;
 }
 if ((((bVar9 == 2) || (bVar9 == 3)) || (bVar9 == 5)) || (bVar9 == 6)) {
  if (((DAT_000005e6 == '\0') || (DAT_000005f3 == '\0')) || (DAT_000005f3 == '\v')) {
   if ((bVar9 != 2) && (bVar9 != 3)) goto LAB_fff14f17;
   pcVar4 = &DAT_0000b2b5;
   pcVar13 = "        ";
   for (iVar6 = 8; iVar6 != 0; iVar6 = iVar6 + -1) {
    *pcVar4 = *pcVar13;
    pcVar4 = pcVar4 + 1;
    pcVar13 = pcVar13 + 1;
   }
  }
  else {
   puVar1 = &DAT_0000b2b5;
   puVar2 = &DAT_fff9de35;
   for (iVar6 = 6; iVar6 != 0; iVar6 = iVar6 + -1) {
    *puVar1 = *puVar2;
    puVar1 = puVar1 + 1;
    puVar2 = puVar2 + 1;
   }
  }
  bVar9 = DAT_000005f1;
 }
LAB_fff14f17:
 switch(bVar9) {
 case 0:
 case 1:
  if ((((DAT_000005e6 == '\0') || (DAT_000005f3 == '\x04')) || (DAT_000005f3 == '\x06')) ||
   ((DAT_000005f3 == '\b' || (DAT_000005f3 == '\v')))) {
   puVar3 = &DAT_0000b2ad;
   puVar1 = &DAT_fff9de4e;
   for (iVar6 = 8; iVar6 != 0; iVar6 = iVar6 + -1) {
    *(undefined1 *)puVar3 = *puVar1;
    puVar3 = (undefined4 *)((int)puVar3 + 1);
    puVar1 = puVar1 + 1;
   }
  }
  else {
   puVar3 = &DAT_0000b2ad;
   puVar1 = &DAT_fff9de45;
   for (iVar6 = 8; iVar6 != 0; iVar6 = iVar6 + -1) {
    *(undefined1 *)puVar3 = *puVar1;
    puVar3 = (undefined4 *)((int)puVar3 + 1);
    puVar1 = puVar1 + 1;
   }
  }
  break;
 case 2:
 case 5:
 case 9:
 case 0xb:
 case 0xd:
  pcVar4 = (char *)&DAT_0000b2ad;
  pcVar13 = "AB12    ";
  for (iVar6 = 8; iVar6 != 0; iVar6 = iVar6 + -1) {
   *pcVar4 = *pcVar13;
   pcVar4 = pcVar4 + 1;
   pcVar13 = pcVar13 + 1;
  }
  break;
 case 3:
 case 6:
  pcVar4 = (char *)&DAT_0000b2ad;
  pcVar13 = "ab12    ";
  for (iVar6 = 8; iVar6 != 0; iVar6 = iVar6 + -1) {
   *pcVar4 = *pcVar13;
   pcVar4 = pcVar4 + 1;
   pcVar13 = pcVar13 + 1;
  }
  break;
 case 4:
 case 7:
 case 10:
 case 0xc:
 case 0xe:
  if ((DAT_000005f8 == '\x03') || (DAT_000005f8 == '\x06')) {
   pcVar4 = (char *)&DAT_0000b2ad;
   pcVar13 = "ab12    ";
   for (iVar6 = 8; iVar6 != 0; iVar6 = iVar6 + -1) {
    *pcVar4 = *pcVar13;
    pcVar4 = pcVar4 + 1;
    pcVar13 = pcVar13 + 1;
   }
  }
  else {
   pcVar4 = (char *)&DAT_0000b2ad;
   pcVar13 = "AB12    ";
   for (iVar6 = 8; iVar6 != 0; iVar6 = iVar6 + -1) {
    *pcVar4 = *pcVar13;
    pcVar4 = pcVar4 + 1;
    pcVar13 = pcVar13 + 1;
   }
  }
  break;
 case 8:
  if ((DAT_000005e6 == '\0') || (DAT_000005f5 != '\0')) {
   puVar3 = &DAT_0000b2ad;
   puVar1 = &DAT_fff9de60;
   for (iVar6 = 8; iVar6 != 0; iVar6 = iVar6 + -1) {
    *(undefined1 *)puVar3 = *puVar1;
    puVar3 = (undefined4 *)((int)puVar3 + 1);
    puVar1 = puVar1 + 1;
   }
  }
  else {
   puVar3 = &DAT_0000b2ad;
   puVar1 = &DAT_fff9de57;
   for (iVar6 = 8; iVar6 != 0; iVar6 = iVar6 + -1) {
    *(undefined1 *)puVar3 = *puVar1;
    puVar3 = (undefined4 *)((int)puVar3 + 1);
    puVar1 = puVar1 + 1;
   }
  }
 }
 DAT_0000b2c5 = DAT_0000b2c5 & 0xdf | 0x80;
 puVar1 = &DAT_0000b2c6;
 puVar2 = &DAT_fff9de7b;
 for (iVar6 = 3; iVar6 != 0; iVar6 = iVar6 + -1) {
  *puVar1 = *puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = puVar2 + 1;
 }
 DAT_0000b2d2 = 1;
 bVar9 = DAT_0000b2c5 & 0xef | 0x40;
 if (DAT_000005f1 < 9) {
  DAT_0000b2d3 = 0;
  puVar1 = (&PTR_DAT_fff7f160)[(uint)DAT_000005f1 * 2];
  puVar2 = &DAT_0000b2cc;
  DAT_0000b2c5 = bVar9;
  for (uVar12 = (uint)(byte)(&DAT_fff7f15c)[(uint)DAT_000005f1 * 8]; uVar12 != 0;
    uVar12 = uVar12 - 1) {
   *puVar2 = *puVar1;
   puVar2 = puVar2 + 1;
   puVar1 = puVar1 + 1;
  }
  DAT_0000b2c5 = DAT_0000b2c5 | 8;
  if ((DAT_000005f1 == 0) && (DAT_000005e6 != '\0')) {
   puVar1 = &DAT_0000b2cc;
   puVar2 = &DAT_fff9de7f;
   for (iVar6 = 6; iVar6 != 0; iVar6 = iVar6 + -1) {
    *puVar1 = *puVar2;
    puVar1 = puVar1 + 1;
    puVar2 = puVar2 + 1;
   }
   DAT_0000b2c5 = DAT_0000b2c5 & 0xf7;
  }
 }
 else if ((DAT_000005f1 == 9) || (DAT_000005f1 == 10)) {
  DAT_0000b2d3 = 1;
  if (DAT_00000540 == '\x0f') {
   pcVar4 = &DAT_0000b2cc;
   pcVar13 = "CQ    ";
   DAT_0000b2c5 = bVar9;
   for (iVar6 = 6; iVar6 != 0; iVar6 = iVar6 + -1) {
    *pcVar4 = *pcVar13;
    pcVar4 = pcVar4 + 1;
    pcVar13 = pcVar13 + 1;
   }
   DAT_0000b2c5 = DAT_0000b2c5 & 0xf7;
  }
  else if (DAT_00000540 == '\a') {
   pcVar4 = &DAT_0000b2cc;
   pcVar13 = "GW    ";
   DAT_0000b2c5 = bVar9;
   for (iVar6 = 6; iVar6 != 0; iVar6 = iVar6 + -1) {
    *pcVar4 = *pcVar13;
    pcVar4 = pcVar4 + 1;
    pcVar13 = pcVar13 + 1;
   }
   DAT_0000b2c5 = DAT_0000b2c5 & 0xf7;
  }
  else {
   DAT_0000b2c5 = DAT_0000b2c5 & 0xaf;
  }
 }
 else if ((((DAT_000005f1 == 0xb) || (DAT_000005f1 == 0xc)) || (DAT_000005f1 == 0xd)) ||
     (DAT_000005f1 == 0xe)) {
  pcVar4 = &DAT_0000b2cc;
  if (cVar5 == '\x01') {
   pcVar13 = &DAT_fff9de94;
   DAT_0000b2c5 = bVar9;
   for (iVar6 = 6; iVar6 != 0; iVar6 = iVar6 + -1) {
    *pcVar4 = *pcVar13;
    pcVar4 = pcVar4 + 1;
    pcVar13 = pcVar13 + 1;
   }
   DAT_0000b2d3 = 0;
  }
  else {
   pcVar13 = "SYMB  ";
   DAT_0000b2c5 = bVar9;
   for (iVar6 = 6; iVar6 != 0; iVar6 = iVar6 + -1) {
    *pcVar4 = *pcVar13;
    pcVar4 = pcVar4 + 1;
    pcVar13 = pcVar13 + 1;
   }
   DAT_0000b2d3 = 1;
  }
  DAT_0000b2c5 = DAT_0000b2c5 & 0xf7;
 }
 else {
  DAT_0000b2c5 = DAT_0000b2c5 & 0xaf;
 }
LAB_fff15608:
 sub_FFF2501F(0,local_28 + 0xbe);
 return;
}

/* @@ 0xFFF15617 sub_FFF15617 | 67B | ghidra | callers(21): sub_FFF2D084, sub_FFF2D13E, sub_FFF2D217, sub_FFF2D28F, sub_FFF2D2EF */
void sub_FFF15617(undefined1 param_1,undefined1 param_2,char *param_3,byte param_4,
        undefined4 param_5,undefined4 param_6)
{
 char cVar1;
 cVar1 = sub_FFF2BE21();
 if ((cVar1 == '\0') && ((param_5._0_1_ == 0 || (param_5._0_1_ == 1)))) {
  param_5._0_1_ = 2;
 }
 DAT_00000542 = 0;
 sub_FFF157F5(param_3,param_4,param_5._0_1_);
 DAT_00000544 = param_6;
 DAT_00000540 = param_1;
 DAT_00000541 = param_2;
 sub_FFF14587('\x01');
 return;
}

/* @@ 0xFFF1565A sub_FFF1565A | 62B | ghidra | callers(11): sub_FFF2D64C, sub_FFF2D6DF, sub_FFF2D83C, sub_FFF2D862, sub_FFF2D93C */
void sub_FFF1565A(undefined1 param_1,undefined1 param_2,undefined1 *param_3,undefined1 *param_4,
        undefined4 param_5,undefined4 param_6,undefined4 param_7,undefined4 param_8)
{
 undefined3 in_stack_ffffffed;
 DAT_00000542 = 1;
 sub_FFF1692D(param_3,param_4,param_5._0_1_,param_5._1_1_,CONCAT13(param_8._0_1_,in_stack_ffffffed)
       );
 DAT_00000548 = param_7;
 DAT_0000054c = param_6;
 DAT_00000540 = param_1;
 DAT_00000541 = param_2;
 sub_FFF145AE('\x01');
 return;
}

/* @@ 0xFFF15698 sub_FFF15698 | 9B | ghidra | callers(5): sub_FFF2D34E, sub_FFF2D54C, sub_FFF2DAAE, sub_FFF2DD58, sub_FFF2DDAA */
undefined1 sub_FFF15698(void)
{
 return DAT_00000541;
}

/* @@ 0xFFF156A1 sub_FFF156A1 | 23B | ghidra | callers(1): sub_FFF23E4F */
void sub_FFF156A1(void)
{
 if (DAT_0000055b == 'G') {
  DAT_0000055b = 0x20;
 }
 else {
  DAT_0000055b = 0x47;
 }
 sub_FFF4DE08();
 return;
}

/* @@ 0xFFF156B8 sub_FFF156B8 | 39B | ghidra | callers(1): sub_FFF23F4F */
undefined1 sub_FFF156B8(void)
{
 int iVar1;
 undefined1 local_4 [4];
 iVar1 = (*DAT_00000544)(0x554,local_4);
 if (iVar1 == 1) {
  sub_FFF3BF6F();
 }
 else if (iVar1 == 2) {
  sub_FFF3C2D6();
 }
 return local_4[0];
}

/* @@ 0xFFF156DF sub_FFF156DF | 4B | ghidra | callers(2): sub_FFF146A7, sub_FFF23B7A */
undefined4 sub_FFF156DF(void)
{
 undefined4 uVar1;
 uVar1 = sub_FFF3BF6F();
 return uVar1;
}

/* @@ 0xFFF156E3 sub_FFF156E3 | 48B | ghidra | callers(1): sub_FFF23C03 */
int sub_FFF156E3(uint param_1)
{
 undefined1 uVar1;
 int iVar2;
 uVar1 = DAT_000005e4;
 iVar2 = 1;
 if (DAT_000005e5 < 8) {
  DAT_000005e4 = 7;
  iVar2 = sub_FFF158E9(param_1 & 0xff);
 }
 DAT_000005e4 = uVar1;
 return iVar2;
}

/* @@ 0xFFF15713 sub_FFF15713 | 47B | ghidra | callers(1): sub_FFF23FCF */
void sub_FFF15713(void)
{
 undefined4 uVar1;
 char cVar2;
 cVar2 = DAT_000005e4;
 uVar1 = DAT_000005e0;
 if (DAT_000005e5 != '\a') {
  DAT_000005e4 = DAT_000005e4 + -1;
 }
 sub_FFF15FF2();
 DAT_000005e4 = cVar2;
 DAT_000005e0 = uVar1;
 return;
}

/* @@ 0xFFF15742 sub_FFF15742 | 73B | ghidra | callers(1): sub_FFF23C03 */
int sub_FFF15742(uint param_1)
{
 int iVar1;
 undefined1 uVar2;
 int iVar3;
 char cVar4;
 uVar2 = DAT_000005e4;
 iVar1 = DAT_000005e0;
 cVar4 = '\0';
 if (DAT_000005e5 < 8) {
  DAT_000005e4 = 8;
 }
 else {
  DAT_000005e5 = DAT_000005e5 - 8;
  DAT_000005e0 = DAT_000005e0 + 8;
  DAT_000005e4 = 4;
  cVar4 = '\b';
 }
 iVar3 = sub_FFF158E9(param_1 & 0xff);
 DAT_000005e4 = uVar2;
 DAT_000005e5 = DAT_000005e5 + cVar4;
 DAT_000005e0 = iVar1;
 return iVar3;
}

/* @@ 0xFFF1578B sub_FFF1578B | 71B | ghidra | callers(1): sub_FFF23FCF */
void sub_FFF1578B(void)
{
 int iVar1;
 undefined1 uVar2;
 char cVar3;
 uVar2 = DAT_000005e4;
 iVar1 = DAT_000005e0;
 cVar3 = '\0';
 if (DAT_000005e5 < 8) {
  DAT_000005e4 = 8;
 }
 else {
  DAT_000005e5 = DAT_000005e5 - 8;
  DAT_000005e0 = DAT_000005e0 + 8;
  DAT_000005e4 = 4;
  cVar3 = '\b';
 }
 sub_FFF15FF2();
 DAT_000005e4 = uVar2;
 DAT_000005e5 = DAT_000005e5 + cVar3;
 DAT_000005e0 = iVar1;
 return;
}

/* @@ 0xFFF157D2 sub_FFF157D2 | 35B | ghidra | callers(1): sub_FFF1469E | strings: CQCQCQ   */
void sub_FFF157D2(void)
{
 undefined1 *puVar1;
 undefined1 *puVar2;
 int iVar3;
 puVar1 = &DAT_00000554;
 puVar2 = &aCqcqcq_0;
 for (iVar3 = 8; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = puVar2 + 1;
 }
 DAT_000005e5 = 0;
 DAT_000005e6 = 0;
 sub_FFF14587('\x01');
 return;
}

/* @@ 0xFFF157F5 sub_FFF157F5 | 130B | ghidra | callers(1): sub_FFF15617 */
void sub_FFF157F5(char *param_1,byte param_2,byte param_3)
{
 undefined1 *puVar1;
 char *pcVar2;
 undefined1 *puVar3;
 int iVar4;
 uint uVar5;
 DAT_000005f1 = (&DAT_fff9ad43)[param_3];
 uVar5 = (uint)param_2;
 DAT_000005f7 = 0;
 puVar1 = &DAT_00000554;
 DAT_00000550 = param_1;
 DAT_000005e7 = param_3;
 DAT_000005f8 = DAT_000005f1;
 for (iVar4 = 0x46; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 pcVar2 = &DAT_00000554;
 if (DAT_000005e7 == 6) {
  sub_FFF1731D(0x554,param_1,uVar5);
 }
 else {
  for (; uVar5 != 0; uVar5 = uVar5 - 1) {
   *pcVar2 = *param_1;
   pcVar2 = pcVar2 + 1;
   param_1 = param_1 + 1;
  }
 }
 puVar1 = &DAT_0000059a;
 puVar3 = &DAT_00000554;
 for (iVar4 = 0x46; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = *puVar3;
  puVar1 = puVar1 + 1;
  puVar3 = puVar3 + 1;
 }
 _DAT_000005e8 = 0;
 DAT_000005f0 = 0;
 DAT_000005f9 = 0;
 DAT_000005ec = 0;
 DAT_000005f5 = 0;
 DAT_000005e5 = 0;
 DAT_000005e6 = 0;
 DAT_000005f6 = 0;
 DAT_0000064d = 0;
 DAT_0000064e = 0;
 DAT_000005e0 = 0x554;
 DAT_000005e4 = param_2;
 return;
}

/* @@ 0xFFF15877 sub_FFF15877 | 60B | ghidra | callers(1): sub_FFF23E4F */
undefined4 sub_FFF15877(void)
{
 char *pcVar1;
 int iVar2;
 undefined4 uVar3;
 pcVar1 = (char *)(DAT_000005e5 + 0x554);
 uVar3 = 0;
 if (*pcVar1 == ' ') {
  uVar3 = 1;
 }
 else if ((1 < (int)((uint)DAT_000005e4 - (uint)DAT_000005e5)) &&
     (iVar2 = sub_FFF7B5FB(pcVar1,(char *)&DAT_fff9de32,2), iVar2 == 0)) {
  uVar3 = 2;
 }
 return uVar3;
}

/* @@ 0xFFF158B3 sub_FFF158B3 | 54B | ghidra | callers(3): sub_FFF23B7A, sub_FFF23BB1, sub_FFF23F96 */
bool sub_FFF158B3(void)
{
 int iVar1;
 bool bVar2;
 iVar1 = sub_FFF7B5FB(&DAT_00000554,&DAT_0000059a,0x46);
 bVar2 = iVar1 != 0;
 if ((DAT_000005e7 == '\x06') && (DAT_00000540 == '\x1b')) {
  bVar2 = false;
 }
 return bVar2;
}

/* @@ 0xFFF158E9 sub_FFF158E9 | 720B | ghidra | callers(3): sub_FFF156E3, sub_FFF15742, sub_FFF23C03 */
int sub_FFF158E9(uint param_1)
{
 bool bVar1;
 int iVar2;
 int iVar3;
 DAT_000005f3 = *(byte *)((int)&PTR_DAT_fff9ad1e + (param_1 & 0xff));
 iVar2 = 1;
 bVar1 = true;
 iVar3 = 3;
 if (DAT_000005f3 == 9) {
  if (((DAT_000005f1 == 2) || (DAT_000005f1 == 3)) || ((DAT_000005f1 == 5 || (DAT_000005f1 == 6)))
   ) {
   if (DAT_000005e6 == '\0') {
    if ((DAT_000005f1 != 2) && (DAT_000005f1 != 3)) goto LAB_fff15947;
   }
   else {
    if (((DAT_000005f1 == 2) || (DAT_000005f1 == 3)) && (DAT_000005f4 == 0xb)) {
     DAT_000005f3 = 0xb;
     goto LAB_fff15b0e;
    }
    if (((DAT_000005f1 != 2) && (DAT_000005f1 != 3)) || (DAT_000005f4 != 0)) {
     if (((DAT_000005f1 == 5) || (DAT_000005f1 == 6)) && (DAT_000005f4 == 0)) {
      DAT_000005f3 = 0xb;
      iVar2 = 2;
      goto LAB_fff15b20;
     }
     DAT_000005f3 = DAT_000005f4;
     if (DAT_000005e8 == '\0') {
      iVar3 = sub_FFF16403();
      if (iVar3 == 0) {
       DAT_000005e8 = '\x01';
      }
     }
     else {
      iVar3 = sub_FFF1647D();
      if (iVar3 == 0) {
       DAT_000005e8 = '\0';
      }
     }
     iVar3 = 1;
LAB_fff15a86:
     sub_FFF14587('\0');
     iVar2 = 0;
     bVar1 = false;
     goto LAB_fff15b20;
    }
   }
   DAT_000005f3 = 0xb;
  }
  else {
   if (((DAT_000005f1 != 9) && (DAT_000005f1 != 0xb)) && (DAT_000005f1 != 0xd))
   goto LAB_fff15b20;
LAB_fff15947:
   iVar2 = 2;
  }
 }
 else {
  if (DAT_000005f3 == 10) {
   if ((DAT_000005f1 == 2) || (DAT_000005f1 == 3)) {
    DAT_000005f7 = 4;
LAB_fff15ae1:
    DAT_000005f2 = DAT_000005f1;
    DAT_000005f1 = DAT_000005f7;
    DAT_000005f8 = DAT_000005f2;
    if (DAT_000005e6 != '\0') {
     sub_FFF15D58('\0');
LAB_fff15af2:
    }
   }
   else {
    if ((DAT_000005f1 == 5) || (DAT_000005f1 == 6)) {
     DAT_000005f7 = 7;
     goto LAB_fff15ae1;
    }
    if (DAT_000005f1 != 4) {
     if (DAT_000005f1 == 7) {
      if (DAT_000005f2 == 6) {
       DAT_000005f7 = 6;
      }
      else {
       DAT_000005f7 = 5;
      }
      goto LAB_fff15a01;
     }
     if (DAT_000005f1 == 9) {
      DAT_000005f2 = DAT_000005f1;
      DAT_000005f1 = 10;
      goto LAB_fff15af5;
     }
     if (DAT_000005f1 == 10) {
      DAT_000005f2 = DAT_000005f1;
      DAT_000005f1 = 9;
      goto LAB_fff15af5;
     }
     if (DAT_000005f1 == 0xb) {
      DAT_000005f2 = DAT_000005f1;
      DAT_000005f1 = 0xc;
      goto LAB_fff15af5;
     }
     if (DAT_000005f1 == 0xc) {
      DAT_000005f2 = DAT_000005f1;
      DAT_000005f1 = 0xb;
      goto LAB_fff15af5;
     }
     if (DAT_000005f1 == 0xd) {
      DAT_000005f2 = DAT_000005f1;
      DAT_000005f1 = 0xe;
      goto LAB_fff15af5;
     }
     if (DAT_000005f1 == 0xe) {
      DAT_000005f2 = DAT_000005f1;
      DAT_000005f1 = 0xd;
      goto LAB_fff15af5;
     }
     if ((DAT_000005f1 != 0) && (DAT_000005f1 != 1)) {
      if (DAT_000005f1 != 8) goto LAB_fff15b20;
      if (DAT_000005e6 == '\0') {
       DAT_000005f5 = '\x01';
       goto LAB_fff15b20;
      }
      if (DAT_000005f5 != '\0') goto LAB_fff15b20;
      DAT_000005f3 = DAT_000005f4;
      iVar2 = sub_FFF162F9();
      if (iVar2 == 2) {
       iVar3 = 2;
      }
      goto LAB_fff15a86;
     }
     if (((DAT_000005e6 == '\0') ||
       (((DAT_000005f4 == 4 || (DAT_000005f4 == 6)) || (DAT_000005f4 == 8)))) ||
      (DAT_000005f4 == 0xb)) goto LAB_fff15b1e;
     DAT_000005f3 = DAT_000005f4;
     iVar2 = sub_FFF1623B();
     iVar3 = 2;
     if (iVar2 == 0) {
      iVar3 = 1;
     }
     sub_FFF14587('\0');
     bVar1 = false;
     goto LAB_fff15af2;
    }
    if (DAT_000005f2 == 3) {
     DAT_000005f7 = 3;
    }
    else {
     DAT_000005f7 = 2;
    }
LAB_fff15a01:
    DAT_000005f2 = DAT_000005f1;
    DAT_000005f1 = DAT_000005f7;
    DAT_000005f8 = DAT_000005f2;
   }
LAB_fff15af5:
   iVar2 = 0;
   goto LAB_fff15b20;
  }
  if (DAT_000005f3 != 0xb) goto LAB_fff15b20;
  if (4 < DAT_000005f1) {
LAB_fff15b1e:
   bVar1 = true;
   iVar2 = 2;
   goto LAB_fff15b20;
  }
  if ((DAT_000005e6 == '\0') || (DAT_000005f4 != 0xb)) goto LAB_fff15b20;
LAB_fff15b0e:
  sub_FFF160AD();
  sub_FFF14587('\x01');
  iVar2 = 0;
 }
 bVar1 = true;
 iVar3 = 1;
LAB_fff15b20:
 if (((DAT_000005f3 != DAT_000005f4) && (DAT_000005e6 != '\0')) && (bVar1)) {
  sub_FFF15D58('\0');
  DAT_000005f5 = '\0';
  DAT_000005e8 = '\0';
 }
 if (iVar2 == 0) {
  if (iVar3 == 3) {
   iVar3 = 1;
  }
 }
 else {
  if (((DAT_000005f1 == 8) && (DAT_000005e6 != '\0')) &&
   ((DAT_000005f5 == '\0' && (DAT_000005e8 == '\x01')))) {
   DAT_000005e8 = '\0';
  }
  iVar3 = sub_FFF15C65();
  if ((iVar3 != 2) && (DAT_000005f3 == 0xb)) {
   sub_FFF14587('\x01');
  }
 }
 if (((((DAT_000005f1 == 4) || (DAT_000005f1 == 7)) || (DAT_000005f1 == 10)) ||
   ((DAT_000005f1 == 0xc || (DAT_000005f1 == 0xe)))) && (DAT_000005f3 < 10)) {
  iVar2 = 2;
 }
 if ((DAT_000005f1 == 9) && (DAT_000005f3 == 0)) {
  iVar2 = 2;
 }
 if (((DAT_000005f1 == 0xf) || (iVar2 == 2)) && (iVar3 == 0)) {
  sub_FFF15D58('\0');
 }
 DAT_000005f4 = DAT_000005f3;
 return iVar3;
}

/* @@ 0xFFF15BB9 sub_FFF15BB9 | 27B | ghidra | callers(1): sub_FFF23E4F */
undefined4 sub_FFF15BB9(void)
{
 undefined4 uVar1;
 uVar1 = 1;
 if ((9 < DAT_000005f3) || ((DAT_000005f3 == 9 && (DAT_000005f6 != '\0')))) {
  uVar1 = 0;
 }
 return uVar1;
}

/* @@ 0xFFF15BD4 sub_FFF15BD4 | 20B | ghidra | callers(2): sub_FFF15BE8, sub_FFF24012 */
undefined1 sub_FFF15BD4(void)
{
 return (&DAT_0000a81f)[(uint)DAT_0000aafb * 3];
}

/* @@ 0xFFF15BE8 sub_FFF15BE8 | 86B | ghidra | callers(1): sub_FFF23FFD */
undefined4 sub_FFF15BE8(void)
{
 char cVar1;
 undefined4 uVar2;
 undefined2 auStack_8 [2];
 cVar1 = sub_FFF15BD4();
 uVar2 = 1;
 if (cVar1 != '\0') {
  auStack_8[0] = *(undefined2 *)((int)&DAT_0000a81d + (uint)DAT_0000aafb * 3);
  if ((DAT_000005e8 == '\x03') || (DAT_000005e8 == '\x04')) {
   sub_FFF15F59((byte *)auStack_8,cVar1 + -1);
  }
  else {
   sub_FFF15FD6((undefined1 *)auStack_8,cVar1 + -1);
  }
  sub_FFF15D58('\0');
  uVar2 = 0;
  DAT_000005e8 = '\0';
  sub_FFF4DE08();
 }
 return uVar2;
}

/* @@ 0xFFF15C3E sub_FFF15C3E | 39B | ghidra | callers(1): sub_FFF14717 */
undefined4 sub_FFF15C3E(void)
{
 int iVar1;
 char *pcVar2;
 iVar1 = 0;
 pcVar2 = &DAT_00000554;
 while( true ) {
  if ((int)(uint)DAT_000005e4 <= iVar1) {
   return 1;
  }
  if (*pcVar2 == '*') break;
  iVar1 = iVar1 + 1;
  pcVar2 = pcVar2 + 1;
 }
 return 0;
}

/* @@ 0xFFF15C65 sub_FFF15C65 | 216B | ghidra | callers(1): sub_FFF158E9 | strings: 1234567890*#ABCD */
undefined4 sub_FFF15C65(void)
{
 uint uVar1;
 uint uVar2;
 byte *pbVar3;
 undefined1 *puVar4;
 int iVar5;
 char cVar6;
 int iVar7;
 undefined4 uVar8;
 byte local_18 [4];
 uVar1 = (uint)DAT_000005f1;
 uVar2 = (uint)DAT_000005f3;
 iVar5 = uVar1 * 0x60 + uVar2 * 8;
 uVar8 = 2;
 iVar7 = DAT_000005e0 + (uint)DAT_000005e4;
 cVar6 = (&DAT_fff7eafc)[iVar5];
 if (DAT_000005e6 == '\0') {
  DAT_000005f6 = 0;
 }
 else {
  sub_FFF15D3D((&DAT_fff7eafd)[iVar5],cVar6);
 }
 pbVar3 = local_18;
 if (DAT_000005f1 == 0xf) {
  local_18[0] = (&a1234567890Abcd)[DAT_000005f3];
 }
 else {
  iVar5 = 1;
  if (cVar6 != '\0') {
   iVar5 = 2;
  }
  puVar4 = (&PTR_LAB_fff7eb00)[uVar2 * 2 + uVar1 * 0x18] + DAT_000005f6;
  for (; iVar5 != 0; iVar5 = iVar5 + -1) {
   *pbVar3 = *puVar4;
   pbVar3 = pbVar3 + 1;
   puVar4 = puVar4 + 1;
  }
 }
 if (DAT_000005e6 == '\0') {
  if ((cVar6 == '\0') || ((cVar6 == '\x01' && (DAT_000005e4 - 1 != (uint)DAT_000005e5)))) {
   if ((cVar6 == '\x01') &&
    ((*(char *)(iVar7 + -2) != ' ' || (DAT_000005e4 - 1 == (uint)DAT_000005e5)))) {
    if (local_18[0] != 0x81) {
     DAT_000005e8 = 0;
     DAT_000005f7 = DAT_000005f1;
     return 2;
    }
    if (local_18[1] != '@') {
     DAT_000005e8 = 0;
     DAT_000005f7 = DAT_000005f1;
     return 2;
    }
    local_18[0] = 0x20;
    cVar6 = '\0';
   }
   iVar5 = sub_FFF15F59(local_18,cVar6);
   if (iVar5 == 0) {
    sub_FFF14587('\0');
    DAT_000005e6 = '\x01';
    uVar8 = 0;
   }
  }
 }
 else {
  sub_FFF15FD6(local_18,cVar6);
  sub_FFF14587('\0');
  uVar8 = 1;
 }
 DAT_000005f7 = DAT_000005f1;
 DAT_000005e8 = 0;
 return uVar8;
}

/* @@ 0xFFF15D3D sub_FFF15D3D | 27B | ghidra | callers(1): sub_FFF15C65 */
void sub_FFF15D3D(byte param_1,char param_2)
{
 DAT_000005f6 = param_2 + DAT_000005f6 + 1;
 if (param_1 <= DAT_000005f6) {
  DAT_000005f6 = 0;
 }
 return;
}

/* @@ 0xFFF15D58 sub_FFF15D58 | 127B | ghidra | callers(6): sub_FFF158E9, sub_FFF15BE8, sub_FFF166C2, sub_FFF23D86, sub_FFF23E4F */
undefined4 sub_FFF15D58(char param_1)
{
 byte bVar1;
 int iVar2;
 uint uVar3;
 undefined4 uVar4;
 uint uVar5;
 uVar3 = (uint)DAT_000005e4;
 if ((param_1 != '\0') && (DAT_00000540 == '\a')) {
  uVar3 = uVar3 - 1;
 }
 iVar2 = sub_FFF1B3E2((byte *)(DAT_000005e0 + (uint)DAT_000005e5));
 bVar1 = DAT_000005e5;
 uVar4 = 1;
 if (iVar2 == 0) {
  uVar5 = DAT_000005e5 + 1;
  if ((uVar3 & 0xff) <= uVar5) goto LAB_fff15db8;
  if ((DAT_000005e7 != '\x06') ||
   (uVar3 = sub_FFF1B387(DAT_000005e0,(uint)DAT_000005e4,'\0'), (int)uVar5 <= (int)uVar3)) {
   DAT_000005e5 = bVar1 + 1;
  }
 }
 else {
  if ((uVar3 & 0xff) <= DAT_000005e5 + 2) goto LAB_fff15db8;
  DAT_000005e5 = DAT_000005e5 + 2;
 }
 uVar4 = 0;
LAB_fff15db8:
 if (DAT_000005e6 == '\x01') {
  sub_FFF14587('\0');
  uVar4 = 0;
  DAT_000005e6 = '\0';
  DAT_000005e8 = 0;
  DAT_000005f6 = 0;
  DAT_000005f5 = 0;
 }
 return uVar4;
}

