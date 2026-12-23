/* @@ 0xFFF3A24B sub_FFF3A24B | 735B | ghidra | callers(1): sub_FFF28C7C */
uint sub_FFF3A24B(uint param_1)
{
 uint uVar1;
 char cVar4;
 int iVar2;
 int iVar3;
 byte bVar5;
 bool bVar6;
 uint uVar7;
 bool bVar8;
 if ((DAT_0000c101 & 0x80) == 0) {
  return param_1;
 }
 uVar1 = sub_FFF1ECF1();
 if (uVar1 != 0) {
  return uVar1;
 }
 uVar1 = sub_FFF10EC9();
 if (uVar1 != 0) {
  return uVar1;
 }
 uVar1 = sub_FFF36DD6();
 if (uVar1 != 0) {
  return uVar1;
 }
 uVar1 = sub_FFF3BEB5();
 if (uVar1 != 0) {
  return uVar1;
 }
 uVar1 = sub_FFF3778B();
 if (uVar1 != 0) {
  return uVar1;
 }
 cVar4 = sub_FFF4382A('\x01');
 if ((int)cVar4 != 0) {
  return (int)cVar4;
 }
 DAT_00000896 = 0;
 if (((DAT_0000d5a8 & 0x40) != 0) && (DAT_0000d5c0 == '\0')) {
  DAT_00000896 = 0;
  DAT_0000d91d = 1;
  DAT_0000da6f = 0;
  DAT_0000da70 = 0;
  return 0;
 }
 if (DAT_0000d91d != '\0') {
  iVar3 = sub_FFF3A224();
  if (iVar3 == 0) {
   return 0;
  }
  sub_FFF3A888();
  bVar8 = DAT_0000d5c0 != '\0';
  uVar1 = sub_FFF3AA82();
  if (uVar1 == 0) {
   if ((DAT_00000890 == '\0') || (DAT_0000bf34 == '\0')) {
    if (((DAT_00000890 == '\0') ||
      ((cVar4 = sub_FFF407CE(), cVar4 != '\0' && (bVar5 = sub_FFF407D2(), bVar5 == 0)))) ||
     ((bVar6 = sub_FFF18C80(), bVar6 && (bVar6 = sub_FFF18C84(), !bVar6)))) {
LAB_fff3a506:
     uVar1 = sub_FFF3AAAF();
     if (uVar1 != 0) goto LAB_fff3a50c;
     goto LAB_fff3a50e;
    }
    bVar6 = sub_FFF18C93();
    if (bVar6) {
     bVar6 = sub_FFF18CA3();
     uVar1 = (uint)bVar6;
     if (uVar1 == 0) goto LAB_fff3a506;
    }
    else {
     uVar1 = 0;
    }
   }
   DAT_0000da6f = 0;
  }
  else {
LAB_fff3a50c:
   bVar8 = true;
  }
LAB_fff3a50e:
  if (!bVar8) {
   return uVar1;
  }
  if ((DAT_0000d5c0 == '\0') && (uVar1 = sub_FFF3DBD5(), uVar1 != 0)) {
   return uVar1;
  }
  goto LAB_fff3a524;
 }
 iVar3 = 0;
 DAT_00000897 = 0;
 uVar1 = 0;
 if (DAT_0000d5c0 == '\0') {
LAB_fff3a2e6:
  if (DAT_0000d91e != '\0') {
   sub_FFF3A888();
   cVar4 = sub_FFF407CE();
   bVar8 = sub_FFF18C80();
   bVar6 = sub_FFF18C93();
   uVar7 = (uint)bVar6;
   uVar1 = uVar7;
   if (DAT_00000893 == '\x01') {
    if (cVar4 == '\x01') {
     bVar5 = sub_FFF407D6();
     uVar1 = (uint)bVar5;
     if (7 < bVar5) {
LAB_fff3a3ec:
      bVar5 = sub_FFF407D2();
      uVar1 = (uint)bVar5;
      if (uVar1 != 0) goto LAB_fff3a3f6;
      iVar3 = 2;
     }
    }
    else {
LAB_fff3a3f6:
     DAT_00000893 = '\0';
    }
   }
   else if (DAT_00000893 == '\x02') {
    if (cVar4 != '\x02') goto LAB_fff3a3f6;
    if (0x21 < DAT_0000da5d) goto LAB_fff3a3ec;
   }
   if (DAT_00000894 != '\0') {
    if (bVar8) {
     if (99 < DAT_0000da5d) {
      bVar8 = sub_FFF18C84();
      uVar1 = (uint)bVar8;
      if (uVar1 != 0) goto LAB_fff3a41c;
      iVar3 = 2;
     }
    }
    else {
LAB_fff3a41c:
     DAT_00000894 = '\0';
    }
   }
   if (DAT_00000895 != '\0') {
    if (uVar7 == 0) {
LAB_fff3a442:
     DAT_00000895 = '\0';
    }
    else if (99 < DAT_0000da5d) {
     bVar8 = sub_FFF18CA3();
     uVar1 = (uint)bVar8;
     if (uVar1 != 0) goto LAB_fff3a442;
     iVar3 = 2;
    }
   }
   if (((DAT_00000893 == '\0') && (DAT_00000894 == '\0')) && (DAT_00000895 == '\0'))
   goto LAB_fff3a45f;
   goto LAB_fff3a459;
  }
  if (DAT_0000da25 < DAT_00000892) goto LAB_fff3a459;
  uVar7 = (DAT_0000c101 & 0x7f) >> 3;
  if ((uVar7 != 4) && (uVar7 != 5)) {
   iVar2 = sub_FFF3A888();
   if (iVar2 == 0) {
    if (DAT_00000891 <= DAT_0000da25) {
     uVar1 = 0;
     goto LAB_fff3a3a8;
    }
    uVar1 = 0;
   }
   else {
    cVar4 = sub_FFF407CE();
    bVar8 = sub_FFF18C80();
    bVar6 = sub_FFF18C93();
    uVar1 = (uint)bVar6;
    if ((DAT_0000bf34 == '\0') && (((cVar4 != '\0' || (bVar8)) || (uVar1 != 0)))) {
     DAT_0000d91e = '\x01';
     DAT_0000da5d = 0;
     if (cVar4 == '\x01') {
      uVar1 = sub_FFF407DA();
     }
     DAT_00000893 = cVar4;
     DAT_00000894 = bVar8;
     DAT_00000895 = bVar6;
    }
    else {
     iVar3 = 1;
    }
    DAT_0000d91f = DAT_0000d91f & 0x7f;
    DAT_0000d5ab = DAT_0000d5ab | 0x40;
   }
   goto LAB_fff3a459;
  }
  if ((DAT_0000d5b0 != '\0') && (DAT_0000da25 < DAT_00000891)) goto LAB_fff3a459;
LAB_fff3a3a8:
  iVar3 = 2;
 }
 else {
  iVar2 = sub_FFF3A224();
  if (iVar2 != 0) {
   uVar1 = sub_FFF3A52A();
   goto LAB_fff3a2e6;
  }
  uVar1 = 0;
LAB_fff3a459:
  if (iVar3 == 1) {
LAB_fff3a45f:
   if (DAT_0000c3f3 == '\0') {
    bVar8 = sub_FFF3A18B();
    return (uint)bVar8;
   }
   DAT_0000d91d = 1;
   uVar1 = sub_FFF3A1B3();
   DAT_0000da70 = 0;
   DAT_0000da6f = 0;
   return uVar1;
  }
 }
 if (iVar3 != 2) {
  return uVar1;
 }
 iVar3 = sub_FFF3A224();
 if (iVar3 == 0) {
  return 0;
 }
LAB_fff3a524:
 uVar1 = sub_FFF3A52A();
 return uVar1;
}

/* @@ 0xFFF3A52A sub_FFF3A52A | 114B | ghidra | callers(3): sub_FFF2B1FC, sub_FFF39FB2, sub_FFF3A24B */
uint sub_FFF3A52A(void)
{
 bool bVar2;
 undefined4 uVar1;
 uint uVar3;
 DAT_0000d91d = 0;
 DAT_0000d91e = 0;
 DAT_0000d5c0 = 0;
 _DAT_00000896 = 1;
 uVar3 = (DAT_0000c101 & 0x7f) >> 3;
 DAT_0000da25 = 0;
 if ((uVar3 & 3) == 2) {
  uVar3 = sub_FFF3A690();
 }
 else if (uVar3 == 3) {
  uVar3 = sub_FFF3A786();
 }
 else if (uVar3 == 7) {
  uVar3 = sub_FFF3A7DD();
 }
 else {
  bVar2 = sub_FFF3A59C();
  uVar3 = (uint)bVar2;
 }
 if ((uVar3 == 0) || ((DAT_0000c101 & 0x80) == 0)) {
  return uVar3;
 }
 sub_FFF3A18B();
 uVar1 = sub_FFF05BD0(2);
 return uVar1;
}

/* @@ 0xFFF3A59C sub_FFF3A59C | 244B | ghidra | callers(1): sub_FFF3A52A */
bool sub_FFF3A59C(void)
{
 bool bVar1;
 bool bVar2;
 bool bVar3;
 char cVar6;
 undefined4 uVar4;
 uint uVar5;
 uint uVar7;
 DAT_0000d5ae = 0;
 sub_FFF3EA12();
 if (((DAT_0000c101 & 0x7f) >> 3 & 4) == 0) {
  cVar6 = sub_FFF0FABC('\x01');
  uVar7 = (uint)(byte)(&DAT_fff9ca23)[cVar6];
 }
 else {
  uVar7 = 5;
  if (DAT_0000d5b0 != '\0') {
   uVar7 = 3;
  }
 }
 uVar5 = DAT_0000d5c1;
 cVar6 = '\0';
 bVar1 = false;
 bVar2 = false;
 bVar3 = false;
 if (DAT_00000896 == '\0') {
  uVar4 = sub_FFF0FAA4(uVar7,1,(uint)((DAT_0000c100 & 0x10) != 0));
  cVar6 = (char)uVar4;
  if (DAT_0000d5c1 < DAT_00000888) {
   if ((DAT_0000c100 & 0x10) == 0) {
    if (uVar5 == DAT_0000088c) {
     bVar3 = true;
    }
    else {
     bVar2 = true;
    }
   }
   else {
    bVar1 = true;
   }
  }
  if (DAT_0000088c < DAT_0000d5c1) {
   if ((DAT_0000c100 & 0x10) == 0) {
    bVar2 = true;
   }
   else if (uVar5 == DAT_00000888) {
    bVar3 = true;
   }
   else {
    bVar1 = true;
   }
  }
  if (uVar5 == DAT_0000d5c1) {
   bVar3 = true;
  }
  if (bVar1) {
   DAT_0000d5c1 = DAT_00000888;
   cVar6 = '\x01';
  }
  if (bVar2) {
   DAT_0000d5c1 = DAT_0000088c;
   cVar6 = '\x01';
  }
 }
 if ((DAT_0000b1cf & 0x80) != 0) {
  cVar6 = '\x01';
 }
 if ((!bVar3) && (DAT_00000896 == '\0')) {
  DAT_0000c101 = DAT_0000c101 | 0x80;
  sub_FFF3EEC4();
  uVar5 = 2;
  if ((((DAT_0000c101 & 0x7f) >> 3 & 4) == 0) && (uVar5 = 0, 10 < uVar7)) {
   uVar5 = 1;
  }
  sub_FFF3A7FA(uVar5,cVar6);
 }
 return bVar3;
}

/* @@ 0xFFF3A690 sub_FFF3A690 | 246B | ghidra | callers(1): sub_FFF3A52A */
undefined4 sub_FFF3A690(void)
{
 uint uVar1;
 bool bVar2;
 bool bVar6;
 byte bVar7;
 uint uVar3;
 undefined4 uVar4;
 uint uVar5;
 uVar3 = (uint)DAT_0000d409;
 bVar6 = sub_FFF2AF57(uVar3);
 bVar2 = false;
 if (((DAT_0000c101 & 0x7f) >> 3 == 10) && (!bVar6)) {
  DAT_0000c105 = *(byte *)((int)&PTR_DAT_fff9ca19 +
              ((byte)(&DAT_0000d3c3)[(uint)DAT_0000d5ad * 0x24] & 0xf));
  bVar2 = true;
 }
 while( true ) {
  bVar7 = sub_FFF2AD77((char)uVar3,(uint)((DAT_0000c100 & 0x10) != 0));
  uVar3 = (uint)bVar7;
  bVar6 = sub_FFF2AF57(uVar3);
  if (((((DAT_0000c101 & 0x7f) >> 3 == 10) && (!bVar2)) && (uVar3 < 100)) && (!bVar6)) {
   uVar4 = sub_FFF2AFB2(bVar7);
   DAT_0000c105 = (byte)uVar4;
   bVar2 = true;
  }
  if (uVar3 == DAT_0000d409) break;
  if ((((uVar3 < 100) && (!bVar6)) &&
    ((((DAT_0000c101 & 0x7f) >> 3 & 4) == 0 || (bVar6 = sub_FFF2AF85(uVar3), bVar6)))) &&
   ((((DAT_0000c101 & 0x7f) >> 3 != 10 || (!bVar2)) ||
    (uVar1 = (uint)DAT_0000c105, uVar5 = sub_FFF2AFB2(bVar7), uVar1 == uVar5)))) {
   DAT_0000c101 = DAT_0000c101 | 0x80;
   sub_FFF2ACDD(bVar7);
   sub_FFF3A7FA(3,'\0');
   return 0;
  }
 }
 return 1;
}

/* @@ 0xFFF3A786 sub_FFF3A786 | 87B | ghidra | callers(1): sub_FFF3A52A */
undefined4 sub_FFF3A786(void)
{
 short sVar2;
 char cVar3;
 bool bVar4;
 int iVar1;
 undefined4 uVar5;
 sVar2 = sub_FFF58C80();
 uVar5 = 0;
 if ((((sVar2 == 0) || (cVar3 = sub_FFF57C7C(3), cVar3 != '\0')) || (bVar4 = sub_FFF5A82B(), bVar4)
   ) || (iVar1 = sub_FFF4CB7D('\x01',(uint)DAT_0000c106,'\x01'), iVar1 != 0)) {
  if (DAT_00000896 == '\0') {
   DAT_0000c101 = DAT_0000c101 | 0x80;
   sub_FFF3A7FA(3,'\0');
  }
 }
 else {
  uVar5 = 1;
 }
 return uVar5;
}

/* @@ 0xFFF3A7DD sub_FFF3A7DD | 29B | ghidra | callers(1): sub_FFF3A52A */
undefined4 sub_FFF3A7DD(void)
{
 DAT_0000c101 = DAT_0000c101 | 0x80;
 sub_FFF436F6((uint)((DAT_0000c100 & 0x10) != 0));
 sub_FFF3A7FA(3,'\0');
 return 0;
}

/* @@ 0xFFF3A7FA sub_FFF3A7FA | 142B | ghidra | callers(4): sub_FFF3A59C, sub_FFF3A690, sub_FFF3A786, sub_FFF3A7DD */
void sub_FFF3A7FA(uint param_1,char param_2)
{
 int iVar1;
 undefined1 uVar2;
 iVar1 = (param_1 & 0xff) * 4;
 DAT_0000d91f = DAT_0000d91f & 0x7f;
 if (((&DAT_fff9ca31)[iVar1] & 0x80) != 0) {
  DAT_0000d91f = DAT_0000d91f | 0x80;
  DAT_00000890 = 0;
  sub_FFF19602(10);
  DAT_0000aa38 = 1;
  sub_FFF34CA3();
  if (DAT_0000d5b0 != '\0') {
   DAT_0000d5ab = DAT_0000d5ab | 0x20;
   DAT_0000d5b0 = '\0';
  }
 }
 DAT_0000d5ab = DAT_0000d5ab | 0x40;
 uVar2 = (&DAT_fff9ca32)[iVar1];
 if ((((&DAT_fff9ca31)[iVar1] & 0x40) != 0) && (param_2 != '\0')) {
  sub_FFF19602(10);
  uVar2 = 0x19;
 }
 DAT_00000891 = (&UNK_fff9ca33)[(uint)(DAT_0000c3f2 != '\0') + iVar1];
 DAT_00000892 = uVar2;
 return;
}

/* @@ 0xFFF3A888 sub_FFF3A888 | 36B | ghidra | callers(2): sub_FFF39FB2, sub_FFF3A24B */
undefined4 sub_FFF3A888(void)
{
 undefined4 uVar1;
 uVar1 = 0;
 if ((DAT_0000d5b0 != '\0') && (DAT_00000890 == '\0')) {
  uVar1 = 1;
 }
 DAT_00000890 = DAT_0000d5b0;
 return uVar1;
}

/* @@ 0xFFF3A8AC sub_FFF3A8AC | 39B | ghidra | callers(0):  */
void sub_FFF3A8AC(void)
{
 if ((((DAT_0000c101 & 0x80) == 0) || (((DAT_0000c101 & 0x7f) >> 3 & 3) != 2)) ||
  (DAT_00000896 == '\0')) {
  return;
 }
 sub_FFF3A52A();
 return;
}

/* @@ 0xFFF3A8D3 sub_FFF3A8D3 | 39B | ghidra | callers(1): sub_FFF3698E */
undefined4 sub_FFF3A8D3(void)
{
 undefined4 uVar1;
 uVar1 = 0;
 if ((((DAT_0000c101 & 0x80) != 0) && (DAT_0000d91d == '\0')) && (DAT_00000897 == '\0')) {
  uVar1 = 1;
 }
 return uVar1;
}

/* @@ 0xFFF3A8FA sub_FFF3A8FA | 31B | ghidra | callers(3): sub_FFF070F8, sub_FFF07847, sub_FFF3A1B3 */
undefined4 sub_FFF3A8FA(char param_1)
{
 undefined4 uVar1;
 uVar1 = 0;
 if ((((DAT_0000c101 & 0x7f) >> 3 & 3) == 2) || (param_1 == '\0')) {
  uVar1 = 1;
 }
 return uVar1;
}

/* @@ 0xFFF3A919 sub_FFF3A919 | 52B | ghidra | callers(3): sub_FFF2A711, sub_FFF39F4C, sub_FFF3A10F */
void sub_FFF3A919(void)
{
 undefined4 uVar1;
 uint local_8;
 uint local_4;
 uVar1 = 0xfff3a923;
 sub_FFF3A0B5(&local_8,&local_4);
 uVar1 = CONCAT13(1,(int3)uVar1);
 sub_FFF2509E(&DAT_00000898,local_8,'\0','\x01',uVar1);
 sub_FFF2509E(&DAT_000008a2,local_4,'\0','\x01',CONCAT13(1,(int3)uVar1));
 return;
}

/* @@ 0xFFF3A94D sub_FFF3A94D | 35B | ghidra | callers(1): sub_FFF27B3C */
void sub_FFF3A94D(char *param_1,uint param_2)
{
 char *pcVar1;
 char *pcVar2;
 int iVar3;
 pcVar2 = (char *)((param_2 & 0xff) * 10 + 0x898);
 pcVar1 = param_1;
 for (iVar3 = 10; iVar3 != 0; iVar3 = iVar3 + -1) {
  *pcVar1 = *pcVar2;
  pcVar1 = pcVar1 + 1;
  pcVar2 = pcVar2 + 1;
 }
 sub_FFF28053(param_1,'\n','.','\t');
 return;
}

/* @@ 0xFFF3A970 sub_FFF3A970 | 77B | ghidra | callers(1): sub_FFF37B72 */
undefined1 sub_FFF3A970(void)
{
 uint uVar1;
 if ((DAT_0000d408 & 0x40) == 0) {
  return (&DAT_fff9ca42)[DAT_0000c100 & 6];
 }
 uVar1 = 0;
 do {
  if (DAT_0000c104 == (&DAT_fff9ca47)[uVar1 * 2]) {
   return (&DAT_fff9ca48)[uVar1 * 2];
  }
  uVar1 = uVar1 + 1 & 0xff;
 } while (uVar1 < 3);
 return 0;
}

/* @@ 0xFFF3A9BD sub_FFF3A9BD | 62B | ghidra | callers(0):  */
bool sub_FFF3A9BD(char param_1)
{
 if (((param_1 == -0x7d) || (param_1 == -0x7c)) || (param_1 == -0x7b)) {
  if ((DAT_0000d408 & 0x40) != 0) {
   return true;
  }
 }
 else {
  if (((param_1 != -0x7a) && (param_1 != -0x79)) && (param_1 != -0x78)) {
   return true;
  }
  if ((DAT_0000d408 & 0x40) == 0) {
   return true;
  }
 }
 return (DAT_0000d408 & 0x80) != 0;
}

/* @@ 0xFFF3A9FB sub_FFF3A9FB | 74B | ghidra | callers(1): sub_FFF391E0 */
undefined4 sub_FFF3A9FB(uint param_1)
{
 undefined4 uVar1;
 uint uVar2;
 uVar2 = 0;
 do {
  if ((&DAT_fff9ca42)[uVar2 * 2] == (&DAT_fff9b68b)[param_1 & 0xff]) {
   DAT_0000c100 = DAT_0000c100 & 0xf9 | ((&DAT_fff9ca41)[uVar2 * 2] & 3) << 1;
   break;
  }
  uVar2 = uVar2 + 1 & 0xff;
 } while (uVar2 < 3);
 sub_FFF3A10F();
 uVar1 = sub_FFF39D9D(1);
 return uVar1;
}

/* @@ 0xFFF3AA45 sub_FFF3AA45 | 61B | ghidra | callers(1): sub_FFF3920F */
undefined4 sub_FFF3AA45(uint param_1)
{
 byte bVar1;
 undefined4 uVar2;
 uint uVar3;
 uVar3 = 0;
 do {
  if ((&DAT_fff9ca48)[uVar3 * 2] == (&DAT_fff9b68b)[param_1 & 0xff]) {
   bVar1 = (&DAT_fff9ca47)[uVar3 * 2];
   break;
  }
  uVar3 = uVar3 + 1 & 0xff;
  bVar1 = DAT_0000c104;
 } while (uVar3 < 3);
 uVar2 = sub_FFF39D9D((uint)bVar1);
 return uVar2;
}

/* @@ 0xFFF3AA82 sub_FFF3AA82 | 45B | ghidra | callers(3): sub_FFF210FB, sub_FFF3A24B, sub_FFF423C3 */
undefined4 sub_FFF3AA82(void)
{
 undefined4 uVar1;
 uVar1 = 0;
 if ((*(ushort *)(&DAT_fff8cca2 + (uint)DAT_0000c3f4 * 2) != 0xffff) &&
  ((*(ushort *)(&DAT_fff8cca2 + (uint)DAT_0000c3f4 * 2) & 0xff) <= (ushort)DAT_0000da70)) {
  uVar1 = 1;
 }
 return uVar1;
}

/* @@ 0xFFF3AAAF sub_FFF3AAAF | 45B | ghidra | callers(2): sub_FFF3A24B, sub_FFF423C3 */
undefined4 sub_FFF3AAAF(void)
{
 undefined4 uVar1;
 uVar1 = 0;
 if ((*(ushort *)(&DAT_fff8ccb8 + (uint)DAT_0000c3f5 * 2) != 0xffff) &&
  ((*(ushort *)(&DAT_fff8ccb8 + (uint)DAT_0000c3f5 * 2) & 0xff) <= (ushort)DAT_0000da6f)) {
  uVar1 = 1;
 }
 return uVar1;
}

/* @@ 0xFFF3AADC sub_FFF3AADC | 98B | ghidra | callers(0):  */
undefined4 sub_FFF3AADC(void)
{
 bool bVar2;
 int iVar1;
 if (DAT_000008ac != '\0') {
  sub_FFF3ACD7();
  bVar2 = sub_FFF1D8BB();
  if (bVar2) {
   sub_FFF1EC50(sub_FFF1ED0B,0,0,1);
  }
  return 4;
 }
 iVar1 = sub_FFF3AC5E(0,'\x01');
 if (iVar1 == 1) {
  sub_FFF1EC50(sub_FFF3AB3E,sub_FFF3AB43,200,0);
  return 1;
 }
 sub_FFF1EC50(sub_FFF1ED0B,0,0,1);
 return 2;
}

/* @@ 0xFFF3AB3E sub_FFF3AB3E | 30B | ghidra | callers(0):  */
undefined4 sub_FFF3AB3E(void)
{
 int iVar1;
 undefined4 uVar2;
 uVar2 = 0;
 iVar1 = sub_FFF3AC5E(0,'\0');
 if (iVar1 == 0) {
  uVar2 = 2;
 }
 return uVar2;
}

/* @@ 0xFFF3AB43 sub_FFF3AB43 | 25B | ghidra | callers(0):  */
undefined4 sub_FFF3AB43(void)
{
 int iVar1;
 undefined4 uVar2;
 uVar2 = 4;
 iVar1 = sub_FFF3AC5E(1,'\0');
 if (iVar1 == 0) {
  uVar2 = 2;
 }
 return uVar2;
}

/* @@ 0xFFF3AB5C sub_FFF3AB5C | 105B | ghidra | callers(0):  */
undefined4 sub_FFF3AB5C(void)
{
 undefined1 uVar1;
 if ((DAT_0000d5a8 & 0x80) != 0) {
  sub_FFF1EC50(sub_FFF1ED0B,0,0,1);
  return 2;
 }
 DAT_0000c0ff = sub_FFF1AC5E(DAT_0000c0ff,0,6,1);
 uVar1 = 0;
 if ((DAT_000008ac != '\0') && (DAT_000008ad != '\0')) {
  uVar1 = 1;
 }
 sub_FFF3AC5E(uVar1,'\0');
 sub_FFF1EC50(sub_FFF1ED0B,0,0,1);
 return 1;
}

/* @@ 0xFFF3ABC5 sub_FFF3ABC5 | 66B | ghidra | callers(0):  */
undefined4 sub_FFF3ABC5(void)
{
 if ((((DAT_0000d3be & 0x80) == 0) && (DAT_000008ac == '\0')) && (DAT_000008b8 != -1)) {
  sub_FFF1EC50(sub_FFF1ED0B,sub_FFF3AC07,200,0);
  return 1;
 }
 sub_FFF1EC50(sub_FFF1ED0B,0,0,1);
 return 2;
}

/* @@ 0xFFF3AC07 sub_FFF3AC07 | 31B | ghidra | callers(0):  */
undefined4 sub_FFF3AC07(void)
{
 sub_FFF3E934();
 sub_FFF3EA12();
 DAT_0000d5c1 = DAT_000008b8;
 sub_FFF3EEC4();
 return 3;
}

/* @@ 0xFFF3AC26 sub_FFF3AC26 | 11B | ghidra | callers(1): sub_FFF1C774 */
void sub_FFF3AC26(void)
{
 DAT_0000c0ff = 0;
 return;
}

/* @@ 0xFFF3AC31 sub_FFF3AC31 | 27B | ghidra | callers(4): sub_FFF3AC4C, sub_FFF3AC5E, sub_FFF3AD28, sub_FFF3AFD6 */
void sub_FFF3AC31(void)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = &DAT_000008bc;
 for (iVar2 = 0x3d; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 DAT_000008b4 = 0xffffffff;
 DAT_000008b8 = 0xffffffff;
 return;
}

/* @@ 0xFFF3AC4C sub_FFF3AC4C | 18B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF3AC4C(void)
{
 DAT_000008ac = 0;
 DAT_000008f9 = 0;
 DAT_000008fa = 0;
 sub_FFF3AC31();
 return;
}

/* @@ 0xFFF3AC5E sub_FFF3AC5E | 121B | ghidra | callers(5): sub_FFF3AADC, sub_FFF3AB3E, sub_FFF3AB5C, sub_FFF3AD28, sub_FFF3AFD6 */
undefined4 sub_FFF3AC5E(undefined1 param_1,char param_2)
{
 bool bVar1;
 undefined4 uVar2;
 uVar2 = 0;
 if (((((DAT_0000d5a8 & 0x80) == 0) && ((DAT_0000da92 & 0x80) == 0)) &&
   ((DAT_00008912 & 0x80) == 0)) && (bVar1 = sub_FFF3E4C5(), !bVar1)) {
  if (param_2 == '\0') {
   bVar1 = DAT_000008ac == '\0';
   if ((DAT_0000c101 & 0x80) != 0) {
    sub_FFF3A18B();
   }
   sub_FFF3AC31();
   DAT_000008ac = '\x01';
   DAT_000008ad = param_1;
   sub_FFF3ADF7(bVar1);
   DAT_0000d5ab = DAT_0000d5ab | 0x70;
  }
  uVar2 = 1;
 }
 return uVar2;
}

/* @@ 0xFFF3ACD7 sub_FFF3ACD7 | 44B | ghidra | callers(8): sub_FFF1CD23, sub_FFF28FBC, sub_FFF3AADC, sub_FFF3AD28, sub_FFF3AD60 */
void sub_FFF3ACD7(void)
{
 if (DAT_000008ac != '\0') {
  DAT_000008ac = '\0';
  sub_FFF3AD03('\0');
  DAT_0000d5ab = DAT_0000d5ab | 0xf0;
 }
 DAT_000008fa = 0;
 return;
}

/* @@ 0xFFF3AD03 sub_FFF3AD03 | 37B | ghidra | callers(2): sub_FFF3ACD7, sub_FFF3AD60 */
void sub_FFF3AD03(char param_1)
{
 if (param_1 != DAT_000008f9) {
  if (param_1 != '\0') {
   DAT_000008ae = 1;
  }
  DAT_000008f9 = param_1;
  sub_FFF1A79B();
  DAT_0000d5ab = DAT_0000d5ab | 0x50;
 }
 return;
}

/* @@ 0xFFF3AD28 sub_FFF3AD28 | 56B | ghidra | callers(2): sub_FFF3AD60, sub_FFF3EFFB */
void sub_FFF3AD28(void)
{
 int iVar1;
 undefined1 uVar2;
 if (DAT_0000c0d9 != 0x17) {
  return;
 }
 iVar1 = sub_FFF3AC5E(0,'\x01');
 if (iVar1 != 1) {
  sub_FFF3ACD7();
  sub_FFF3AC31();
  return;
 }
 uVar2 = 0;
 if ((DAT_000008ac != '\0') && (DAT_000008ad != '\0')) {
  uVar2 = 1;
 }
 sub_FFF3AC5E(uVar2,'\0');
 return;
}

/* @@ 0xFFF3AD60 sub_FFF3AD60 | 151B | ghidra | callers(1): sub_FFF28C7C */
void sub_FFF3AD60(void)
{
 int iVar1;
 char cVar3;
 uint uVar2;
 if ((DAT_000008fa != '\0') && (iVar1 = sub_FFF36DD6(), iVar1 == 0)) {
  sub_FFF3AD28();
  DAT_000008fa = '\0';
 }
 if (DAT_000008ac != '\0') {
  iVar1 = sub_FFF36DD6();
  if ((iVar1 != 0) || (cVar3 = sub_FFF4382A('\x01'), cVar3 != '\0')) {
   sub_FFF3AD03('\0');
   return;
  }
  if (DAT_000008f9 == '\0') {
   sub_FFF3AD03('\x01');
LAB_fff3ade6:
   sub_FFF3AE1C();
   return;
  }
  if (DAT_000008b0 <= DAT_0000da02._0_1_) {
   uVar2 = sub_FFF357BA();
   *(char *)(DAT_000008af + 0x8bc) = (char)uVar2;
   DAT_000008af = DAT_000008af + 1;
   DAT_0000d5ab = DAT_0000d5ab | 0x10;
   DAT_000008ae = 0;
   if (DAT_000008af < 0x3d) goto LAB_fff3ade6;
   if (DAT_000008ad == '\0') {
    sub_FFF3ACD7();
    return;
   }
   sub_FFF3ADF7('\0');
  }
 }
 return;
}

/* @@ 0xFFF3ADF7 sub_FFF3ADF7 | 37B | ghidra | callers(2): sub_FFF3AC5E, sub_FFF3AD60 */
void sub_FFF3ADF7(char param_1)
{
 DAT_000008af = 0;
 DAT_000008b4 = sub_FFF3AE65();
 DAT_000008b8 = sub_FFF3AEAF();
 if (param_1 == '\0') {
  DAT_000008ae = 1;
  sub_FFF3AE1C();
 }
 return;
}

/* @@ 0xFFF3AE1C sub_FFF3AE1C | 73B | ghidra | callers(2): sub_FFF3AD60, sub_FFF3ADF7 */
void sub_FFF3AE1C(void)
{
 char cVar1;
 DAT_0000da02._0_1_ = 0;
 if (DAT_000008ae == '\0') {
  cVar1 = '\x02';
  if (4999 < *(ushort *)(&DAT_fff8ccc6 + (uint)DAT_0000c0ff * 2)) {
   cVar1 = '\n';
  }
  DAT_000008b0 = cVar1 + '\x05';
 }
 else {
  cVar1 = '\n';
  DAT_000008b0 = '2';
 }
 sub_FFF19602(cVar1);
 DAT_0000d5ab = DAT_0000d5ab | 0x80;
 return;
}

/* @@ 0xFFF3AE65 sub_FFF3AE65 | 74B | ghidra | callers(2): sub_FFF3ADF7, sub_FFF3AEC4 */
int sub_FFF3AE65(void)
{
 char cVar1;
 int local_4;
 if ((DAT_0000d3be & 0x80) == 0) {
  if ((DAT_0000d5a8 & 0x80) == 0 && (DAT_0000d5a8 & 0x40) == 0) {
   cVar1 = sub_FFF2165E();
   local_4 = DAT_0000084c;
   if (cVar1 != '\0') {
    sub_FFF0E4E0(&local_4);
   }
  }
  else {
   local_4 = DAT_0000084c;
  }
 }
 else {
  local_4 = -1;
 }
 return local_4;
}

/* @@ 0xFFF3AEAF sub_FFF3AEAF | 21B | ghidra | callers(1): sub_FFF3ADF7 */
undefined4 sub_FFF3AEAF(void)
{
 undefined4 uVar1;
 uVar1 = 0xffffffff;
 if ((DAT_0000d3be & 0x80) == 0) {
  uVar1 = DAT_0000084c;
 }
 return uVar1;
}

/* @@ 0xFFF3AEC4 sub_FFF3AEC4 | 81B | ghidra | callers(1): sub_FFF28066 */
uint sub_FFF3AEC4(void)
{
 uint uVar1;
 int iVar2;
 uint uVar3;
 uint uVar4;
 iVar2 = sub_FFF3AE65();
 uVar4 = 0xff;
 if ((iVar2 != -1) && (DAT_000008b4 != -1)) {
  uVar1 = (uint)*(ushort *)(&DAT_fff8ccc6 + (uint)DAT_0000c0ff * 2);
  uVar4 = 0;
  uVar3 = (iVar2 - DAT_000008b4) + uVar1 * 0x1f;
  if ((-1 < (int)uVar3) &&
   ((uVar4 = 0x3e, uVar3 <= uVar1 * 0x3e && (uVar4 = ((int)uVar1 >> 1) + uVar3, uVar1 != 0)))) {
   uVar4 = uVar4 / uVar1;
  }
 }
 return uVar4 & 0xff;
}

/* @@ 0xFFF3AF15 sub_FFF3AF15 | 90B | ghidra | callers(1): sub_FFF35D9B */
undefined4 sub_FFF3AF15(int *param_1,char param_2)
{
 undefined *puVar1;
 undefined4 uVar2;
 undefined *local_10;
 uVar2 = 1;
 puVar1 = (undefined *)
     (*param_1 +
      (uint)*(ushort *)(&DAT_fff8ccc6 + (uint)DAT_0000c0ff * 2) * (uint)DAT_000008af +
     (uint)*(ushort *)(&DAT_fff8ccc6 + (uint)DAT_0000c0ff * 2) * -0x1e);
 if (-1 < (int)puVar1) {
  local_10 = puVar1;
  if (param_2 != '\0') {
   sub_FFF0E4E0((int *)&local_10);
  }
  if ((-1 < (int)local_10) && (&DAT_0000270f < local_10)) {
   uVar2 = 0;
   goto LAB_fff3af68;
  }
 }
 puVar1 = &DAT_00002710;
LAB_fff3af68:
 *param_1 = (int)puVar1;
 return uVar2;
}

/* @@ 0xFFF3AF6F sub_FFF3AF6F | 65B | ghidra | callers(2): sub_FFF35D6D, sub_FFF35D9B */
uint sub_FFF3AF6F(uint param_1)
{
 undefined *puVar1;
 uint uVar2;
 if ((DAT_000008b8 != 0xffffffff) &&
  (puVar1 = (undefined *)(uint)*(ushort *)(&DAT_fff8ccc6 + (uint)DAT_0000c0ff * 2),
  puVar1 < &DAT_00001388)) {
  uVar2 = DAT_000008b8 + (int)puVar1 * -0x1e;
  if ((int)uVar2 < 0) {
   uVar2 = 0;
  }
  if ((uVar2 <= param_1) && (param_1 <= DAT_000008b8 + (int)puVar1 * 0x1e)) {
   param_1 = DAT_000008b8;
  }
 }
 return param_1;
}

/* @@ 0xFFF3AFB0 sub_FFF3AFB0 | 1B | ghidra | callers(0):  */
void sub_FFF3AFB0(void)
{
 return;
}

/* @@ 0xFFF3AFB1 sub_FFF3AFB1 | 8B | ghidra | callers(2): sub_FFF101CE, sub_FFF3AFB9 */
bool sub_FFF3AFB1(byte param_1)
{
 return 8 < param_1;
}

/* @@ 0xFFF3AFB9 sub_FFF3AFB9 | 25B | ghidra | callers(0):  */
void sub_FFF3AFB9(void)
{
 byte bVar1;
 bVar1 = sub_FFF1D6DD();
 DAT_0000d920 = sub_FFF3AFB1((&DAT_0000c177)[bVar1]);
 return;
}

/* @@ 0xFFF3AFD2 sub_FFF3AFD2 | 4B | ghidra | callers(0):  */
void sub_FFF3AFD2(void)
{
 sub_FFF36D10();
 return;
}

/* @@ 0xFFF3AFD6 sub_FFF3AFD6 | 72B | ghidra | callers(0):  */
void sub_FFF3AFD6(void)
{
 int iVar1;
 if (((DAT_0000c101 & 0x80) != 0) && (DAT_0000d921 == '\0')) {
  sub_FFF3AC31();
  return;
 }
 iVar1 = sub_FFF36DD6();
 if (iVar1 != 0) {
  sub_FFF3AC31();
  DAT_000008fa = 1;
  return;
 }
 if ((DAT_0000c101 & 0x80) != 0) {
  sub_FFF3A18B();
 }
 sub_FFF3AC5E(0,'\0');
 return;
}

/* @@ 0xFFF3B01E sub_FFF3B01E | 18B | ghidra | callers(0):  */
void sub_FFF3B01E(void)
{
 if (DAT_000036ae == 1) {
  sub_FFF1A89B('\x01');
  return;
 }
 return;
}

/* @@ 0xFFF3B030 sub_FFF3B030 | 1B | ghidra | callers(0):  */
void sub_FFF3B030(void)
{
 return;
}

/* @@ 0xFFF3B031 sub_FFF3B031 | 6B | ghidra | callers(0):  */
void sub_FFF3B031(void)
{
 sub_FFF28759('\x01');
 return;
}

/* @@ 0xFFF3B037 sub_FFF3B037 | 16B | ghidra | callers(0):  */
void sub_FFF3B037(void)
{
 sub_FFF3CF18();
 sub_FFF3CF8C();
 sub_FFF0F3E5();
 sub_FFF4FED7();
 return;
}

/* @@ 0xFFF3B047 sub_FFF3B047 | 4B | ghidra | callers(0):  */
void sub_FFF3B047(void)
{
 sub_FFF0F3E5();
 return;
}

/* @@ 0xFFF3B04B sub_FFF3B04B | 68B | ghidra | callers(0):  */
void sub_FFF3B04B(void)
{
 uint uVar1;
 sub_FFF36D10();
 if ((DAT_0000c101 & 4) == 0) {
  uVar1 = ((byte)(&DAT_0000d3c4)[(uint)DAT_0000d5ad * 0x24] & 0x7f) >> 5;
  DAT_0000d60f = (char)uVar1 - 1;
  if (uVar1 == 0) {
   DAT_0000d60f = 0;
  }
 }
 else {
  DAT_0000d60f = DAT_0000c101 & 3;
 }
 sub_FFF0F3E5();
 return;
}

/* @@ 0xFFF3B08F sub_FFF3B08F | 6B | ghidra | callers(0):  */
void sub_FFF3B08F(void)
{
 sub_FFF3E411('\x01');
 return;
}

/* @@ 0xFFF3B095 sub_FFF3B095 | 6B | ghidra | callers(0):  */
void sub_FFF3B095(void)
{
 sub_FFF14568(1);
 return;
}

/* @@ 0xFFF3B09B sub_FFF3B09B | 6B | ghidra | callers(0):  */
void sub_FFF3B09B(void)
{
 sub_FFF14568(1);
 return;
}

/* @@ 0xFFF3B0A1 sub_FFF3B0A1 | 54B | ghidra | callers(0):  */
void sub_FFF3B0A1(void)
{
 bool bVar1;
 sub_FFF28759('\x01');
 DAT_0000086a = DAT_0000bbb5._2_1_;
 DAT_0000086b = (byte)DAT_0000bbb5;
 bVar1 = sub_FFF2AF36((uint)(byte)DAT_0000bbb5,(uint)DAT_0000bbb5._2_1_);
 if (!bVar1) {
  sub_FFF2B0FD((uint)DAT_0000086b,(uint)DAT_0000086a);
 }
 sub_FFF14568(0);
 return;
}

/* @@ 0xFFF3B0D7 sub_FFF3B0D7 | 10B | ghidra | callers(10): sub_FFF3B1F6, sub_FFF3B93D, sub_FFF3B965, sub_FFF3B96C, sub_FFF3B995 */
void sub_FFF3B0D7(void)
{
 sub_FFF2B8AD('\0');
 sub_FFF0F3E5();
 return;
}

/* @@ 0xFFF3B0E1 sub_FFF3B0E1 | 32B | ghidra | callers(0):  */
void sub_FFF3B0E1(void)
{
 if (DAT_0000d922 == '\0') {
  DAT_0000c10b = (char)DAT_00003420 + '\x01';
 }
 return;
}

/* @@ 0xFFF3B101 sub_FFF3B101 | 45B | ghidra | callers(0):  */
void sub_FFF3B101(void)
{
 if (DAT_0000d922 == '\0') {
  DAT_0000c10f = DAT_0000c10f & 0xc3 | (byte)((DAT_00003420 + 1 & 0xf) << 2);
 }
 return;
}

/* @@ 0xFFF3B12E sub_FFF3B12E | 54B | ghidra | callers(1): sub_FFF697B6 */
void sub_FFF3B12E(void)
{
 uint uVar1;
 if (DAT_0000d922 != '\0') {
  sub_FFF3B13D();
  return;
 }
 sub_FFF6B22F();
 DAT_00003428 = sub_FFF6B488();
 uVar1 = sub_FFF6B46F();
 if (uVar1 == 0) {
  DAT_0000342a = 0;
 }
 else {
  DAT_0000342a = (short)uVar1 + -1;
 }
 sub_FFF2B8AD('\x01');
 sub_FFF0F3E5();
 return;
}

/* @@ 0xFFF3B13D sub_FFF3B13D | 39B | ghidra | callers(0):  */
void sub_FFF3B13D(void)
{
 uint uVar1;
 DAT_00003428 = sub_FFF6B488();
 uVar1 = sub_FFF6B46F();
 if (uVar1 == 0) {
  DAT_0000342a = 0;
 }
 else {
  DAT_0000342a = (short)uVar1 + -1;
 }
 sub_FFF2B8AD('\x01');
 sub_FFF0F3E5();
 return;
}

/* @@ 0xFFF3B164 sub_FFF3B164 | 68B | ghidra | callers(1): sub_FFF69424 */
void sub_FFF3B164(void)
{
 uint uVar1;
 if (DAT_0000d922 != '\0') {
  sub_FFF3B173();
  return;
 }
 sub_FFF6B22F();
 if (DAT_0000c0d9 != 0x35) {
  return;
 }
 DAT_00003428 = sub_FFF6B630();
 uVar1 = sub_FFF6B617();
 if (uVar1 == 0) {
  DAT_0000342a = 0;
 }
 else {
  DAT_0000342a = (short)uVar1 + -1;
 }
 sub_FFF2B8AD('\x01');
 sub_FFF0F3E5();
 return;
}

/* @@ 0xFFF3B173 sub_FFF3B173 | 53B | ghidra | callers(0):  */
void sub_FFF3B173(void)
{
 uint uVar1;
 if (DAT_0000c0d9 != 0x35) {
  return;
 }
 DAT_00003428 = sub_FFF6B630();
 uVar1 = sub_FFF6B617();
 if (uVar1 == 0) {
  DAT_0000342a = 0;
 }
 else {
  DAT_0000342a = (short)uVar1 + -1;
 }
 sub_FFF2B8AD('\x01');
 sub_FFF0F3E5();
 return;
}

/* @@ 0xFFF3B1A8 sub_FFF3B1A8 | 91B | ghidra | callers(0):  */
void sub_FFF3B1A8(void)
{
 if (DAT_0000d922 == '\0') {
  sub_FFF36D10();
  sub_FFF6BB56();
  return;
 }
 return;
}

/* @@ 0xFFF3B1BC sub_FFF3B1BC | 58B | ghidra | callers(0):  */
void sub_FFF3B1BC(void)
{
 if (DAT_0000d922 != '\0') {
  return;
 }
 sub_FFF36D10();
 if (DAT_0000c0d9 == 0x3c) {
  sub_FFF6BE3A('\x01');
 }
 DAT_0000d5ab = DAT_0000d5ab | 0x40;
 DAT_0000af88 = 0;
 sub_FFF28759('\0');
 return;
}

/* @@ 0xFFF3B1F6 sub_FFF3B1F6 | 7B | ghidra | callers(0):  */
void sub_FFF3B1F6(void)
{
 sub_FFF36D10();
 sub_FFF3B0D7();
 return;
}

/* @@ 0xFFF3B1FD sub_FFF3B1FD | 79B | ghidra | callers(1): sub_FFF691DF */
void sub_FFF3B1FD(void)
{
 uint uVar1;
 if (DAT_0000d922 == '\0') {
  sub_FFF6B22F();
  sub_FFF3B225();
  return;
 }
 if ((DAT_00011a24 != '\x03') && (DAT_00011a24 != '\x04')) {
  sub_FFF3B225();
  return;
 }
 DAT_00011c58 = 0x28;
 DAT_00003428 = sub_FFF6B630();
 uVar1 = sub_FFF6B617();
 if (uVar1 == 0) {
  DAT_0000342a = 0;
 }
 else {
  DAT_0000342a = (short)uVar1 + -1;
 }
 sub_FFF2B8AD('\x01');
 sub_FFF0F3E5();
 return;
}

/* @@ 0xFFF3B225 sub_FFF3B225 | 39B | ghidra | callers(0):  */
void sub_FFF3B225(void)
{
 uint uVar1;
 DAT_00003428 = sub_FFF6B630();
 uVar1 = sub_FFF6B617();
 if (uVar1 == 0) {
  DAT_0000342a = 0;
 }
 else {
  DAT_0000342a = (short)uVar1 + -1;
 }
 sub_FFF2B8AD('\x01');
 sub_FFF0F3E5();
 return;
}

/* @@ 0xFFF3B24C sub_FFF3B24C | 25B | ghidra | callers(0):  */
void sub_FFF3B24C(void)
{
 if (DAT_0000d922 == '\0') {
  sub_FFF6B22F();
 }
 sub_FFF2B8AD('\0');
 sub_FFF0F3E5();
 return;
}

/* @@ 0xFFF3B265 sub_FFF3B265 | 25B | ghidra | callers(0):  */
void sub_FFF3B265(void)
{
 if (DAT_0000d922 == '\0') {
  sub_FFF6B22F();
 }
 sub_FFF2B8AD('\0');
 sub_FFF0F3E5();
 return;
}

/* @@ 0xFFF3B27E sub_FFF3B27E | 78B | ghidra | callers(5): sub_FFF3B395, sub_FFF3B3A9, sub_FFF3B3BD, sub_FFF3B3D1, sub_FFF556B8 */
void sub_FFF3B27E(void)
{
 byte bVar1;
 byte bVar2;
 char cVar3;
 if (DAT_0000d922 != '\0') {
  sub_FFF3B28F();
  return;
 }
 sub_FFF54F9A('\0');
 bVar1 = sub_FFF5595C();
 bVar2 = sub_FFF55997();
 cVar3 = sub_FFF55953();
 if (cVar3 == '\x01') {
  bVar2 = bVar2 + 1;
 }
 bVar1 = sub_FFF55BF4(bVar1);
 DAT_0000342a = bVar2 - 1;
 DAT_00003428 = (ushort)bVar1;
 sub_FFF2B8AD('\x01');
 sub_FFF0F3E5();
 return;
}

/* @@ 0xFFF3B28F sub_FFF3B28F | 61B | ghidra | callers(0):  */
void sub_FFF3B28F(void)
{
 byte bVar1;
 byte bVar2;
 char cVar3;
 bVar1 = sub_FFF5595C();
 bVar2 = sub_FFF55997();
 cVar3 = sub_FFF55953();
 if (cVar3 == '\x01') {
  bVar2 = bVar2 + 1;
 }
 bVar1 = sub_FFF55BF4(bVar1);
 DAT_0000342a = bVar2 - 1;
 DAT_00003428 = (ushort)bVar1;
 sub_FFF2B8AD('\x01');
 sub_FFF0F3E5();
 return;
}

/* @@ 0xFFF3B2CC sub_FFF3B2CC | 89B | ghidra | callers(3): sub_FFF3B383, sub_FFF5566A, sub_FFF556B8 */
void sub_FFF3B2CC(void)
{
 byte bVar3;
 ushort uVar2;
 int iVar1;
 char cVar4;
 if (DAT_0000d922 != '\0') {
  sub_FFF3B2DB();
  return;
 }
 sub_FFF54FF6();
 bVar3 = sub_FFF559A0();
 uVar2 = (ushort)bVar3;
 if (bVar3 == 0) {
  uVar2 = 1;
 }
 bVar3 = sub_FFF559A9();
 DAT_00003428 = (ushort)bVar3;
 DAT_0000342a = uVar2 - 1;
 iVar1 = sub_FFF5589B();
 if (iVar1 == 3) {
  DAT_0000342a = DAT_0000342a + 1;
 }
 cVar4 = sub_FFF55953();
 if (cVar4 == '\x01') {
  DAT_0000342a = DAT_0000342a + 1;
 }
 sub_FFF2B8AD('\x01');
 sub_FFF0F3E5();
 return;
}

/* @@ 0xFFF3B2DB sub_FFF3B2DB | 74B | ghidra | callers(0):  */
void sub_FFF3B2DB(void)
{
 byte bVar3;
 ushort uVar2;
 int iVar1;
 char cVar4;
 bVar3 = sub_FFF559A0();
 uVar2 = (ushort)bVar3;
 if (bVar3 == 0) {
  uVar2 = 1;
 }
 bVar3 = sub_FFF559A9();
 DAT_00003428 = (ushort)bVar3;
 DAT_0000342a = uVar2 - 1;
 iVar1 = sub_FFF5589B();
 if (iVar1 == 3) {
  DAT_0000342a = DAT_0000342a + 1;
 }
 cVar4 = sub_FFF55953();
 if (cVar4 == '\x01') {
  DAT_0000342a = DAT_0000342a + 1;
 }
 sub_FFF2B8AD('\x01');
 sub_FFF0F3E5();
 return;
}

/* @@ 0xFFF3B325 sub_FFF3B325 | 32B | ghidra | callers(0):  */
void sub_FFF3B325(void)
{
 if (DAT_0000d922 == '\0') {
  sub_FFF2B87B(0);
  sub_FFF5575A();
 }
 sub_FFF2B8AD('\0');
 sub_FFF0F3E5();
 return;
}

/* @@ 0xFFF3B345 sub_FFF3B345 | 62B | ghidra | callers(0):  */
void sub_FFF3B345(void)
{
 char cVar2;
 ushort uVar1;
 if (DAT_0000d922 == '\0') {
  cVar2 = sub_FFF55953();
  if (cVar2 == '\x05') {
   uVar1 = 3;
  }
  else {
   uVar1 = 0;
  }
  sub_FFF2B87B(uVar1);
 }
 else if (DAT_0000f209 != '\0') {
  sub_FFF5BBBF(&DAT_0000f20a,DAT_0000f209);
 }
 sub_FFF2B8AD('\0');
 sub_FFF0F3E5();
 return;
}

/* @@ 0xFFF3B383 sub_FFF3B383 | 18B | ghidra | callers(0):  */
void sub_FFF3B383(void)
{
 if (DAT_0000d922 == '\0') {
  sub_FFF55657();
 }
 sub_FFF3B2DB();
 return;
}

/* @@ 0xFFF3B395 sub_FFF3B395 | 20B | ghidra | callers(0):  */
void sub_FFF3B395(void)
{
 if (DAT_0000d922 == '\0') {
  sub_FFF54F9A('\x01');
 }
 sub_FFF3B28F();
 return;
}

/* @@ 0xFFF3B3A9 sub_FFF3B3A9 | 20B | ghidra | callers(0):  */
void sub_FFF3B3A9(void)
{
 if (DAT_0000d922 == '\0') {
  sub_FFF54F9A('\x02');
 }
 sub_FFF3B28F();
 return;
}

/* @@ 0xFFF3B3BD sub_FFF3B3BD | 20B | ghidra | callers(0):  */
void sub_FFF3B3BD(void)
{
 if (DAT_0000d922 == '\0') {
  sub_FFF54F9A('\x03');
 }
 sub_FFF3B28F();
 return;
}

/* @@ 0xFFF3B3D1 sub_FFF3B3D1 | 25B | ghidra | callers(0):  */
void sub_FFF3B3D1(void)
{
 if (DAT_0000d922 == '\0') {
  sub_FFF54F9A('\x04');
 }
 else {
  sub_FFF55093();
 }
 sub_FFF3B28F();
 return;
}

/* @@ 0xFFF3B3EA sub_FFF3B3EA | 36B | ghidra | callers(0):  */
void sub_FFF3B3EA(void)
{
 if (DAT_0000d922 == '\0') {
  sub_FFF36D10();
  sub_FFF2B87B(0);
  sub_FFF4BC42();
 }
 sub_FFF2B8AD('\0');
 sub_FFF0F3E5();
 return;
}

/* @@ 0xFFF3B40E sub_FFF3B40E | 146B | ghidra | callers(0):  | strings: CQCQCQ   */
void sub_FFF3B40E(void)
{
 bool bVar1;
 int iVar2;
 uint uVar3;
 ushort uVar4;
 bool bVar5;
 char acStack_14 [8];
 uint local_c;
 if (DAT_0000d922 != '\0') goto LAB_fff3b493;
 sub_FFF3E934();
 sub_FFF3EA12();
 sub_FFF57B6D(acStack_14,&DAT_0000d5d0);
 iVar2 = sub_FFF7B5FB(acStack_14,"CQCQCQ  ",8);
 uVar4 = 0;
 if (iVar2 != 0) {
  uVar3 = sub_FFF4F9DB();
  bVar1 = false;
  if (((DAT_0000d3be & 0x40) == 0) && ((DAT_0000d5c6 & 6) != 0)) {
   bVar1 = true;
  }
  local_c._0_1_ = (char)(uVar3 >> 0x18);
  local_c = uVar3;
  if (local_c._0_1_ == '\x02') {
   bVar5 = sub_FFF58D65(uVar3 & 0xffff);
   if ((bVar5) && (uVar4 = 0, bVar1)) {
LAB_fff3b489:
    uVar4 = 1;
   }
  }
  else {
   bVar5 = local_c._0_1_ == '\x01';
   if (bVar5) {
    if (!bVar1) goto LAB_fff3b489;
    uVar4 = 2;
   }
  }
 }
 sub_FFF2B87B(uVar4);
LAB_fff3b493:
 sub_FFF2B8AD('\0');
 sub_FFF0F3E5();
 return;
}

/* @@ 0xFFF3B4A0 sub_FFF3B4A0 | 77B | ghidra | callers(0):  */
void sub_FFF3B4A0(void)
{
 short sVar1;
 undefined4 local_8;
 undefined4 local_4;
 if (DAT_0000d922 == '\0') {
  local_8 = sub_FFF4FA11();
  local_4 = sub_FFF4FA47();
  sub_FFF4BC48((char *)&local_8,(char *)&local_4);
 }
 sVar1 = sub_FFF4C5BE();
 DAT_00003428 = sub_FFF4BE1B(sVar1);
 sVar1 = sub_FFF4C5C8();
 DAT_0000342a = sVar1 + -1;
 sub_FFF2B8AD('\x01');
 sub_FFF0F3E5();
 return;
}

/* @@ 0xFFF3B4ED sub_FFF3B4ED | 64B | ghidra | callers(0):  */
void sub_FFF3B4ED(void)
{
 if (DAT_0000d922 == '\0') {
  sub_FFF2B87B((ushort)DAT_0000c798);
  sub_FFF4BD49();
 }
 DAT_00003428 = DAT_0000c5dc;
 DAT_0000342a = 5;
 sub_FFF2B8AD('\x01');
 sub_FFF0F3E5();
 return;
}

/* @@ 0xFFF3B52D sub_FFF3B52D | 57B | ghidra | callers(0):  */
void sub_FFF3B52D(void)
{
 byte bVar1;
 char cVar2;
 if (DAT_0000d922 == '\0') {
  sub_FFF50991(3);
 }
 bVar1 = sub_FFF5146C();
 cVar2 = sub_FFF51988(bVar1);
 DAT_00003428 = (short)cVar2;
 bVar1 = sub_FFF51475();
 DAT_0000342a = bVar1 - 1;
 sub_FFF2B8AD('\x01');
 sub_FFF0F3E5();
 return;
}

/* @@ 0xFFF3B566 sub_FFF3B566 | 120B | ghidra | callers(0):  */
void sub_FFF3B566(void)
{
 undefined4 uVar1;
 byte bVar2;
 char cVar3;
 char local_8;
 byte bStack_5;
 if (DAT_0000d922 == '\0') {
  uVar1 = sub_FFF4F9DB();
  sub_FFF3E934();
  sub_FFF3EA12();
  cVar3 = '\0';
  if (((DAT_0000d3be & 0x40) != 0) || ((DAT_0000d5c6 & 6) == 0)) {
   cVar3 = '\x01';
  }
  local_8 = (char)((uint)uVar1 >> 0x18);
  bStack_5 = 0;
  if (local_8 == '\x01') {
   bStack_5 = (byte)uVar1;
  }
  sub_FFF535CF((uint)bStack_5,cVar3,2);
 }
 bVar2 = sub_FFF53EA4();
 cVar3 = sub_FFF5406F((uint)bVar2);
 DAT_00003428 = (short)cVar3;
 bVar2 = sub_FFF53EC5();
 DAT_0000342a = bVar2 - 1;
 sub_FFF2B8AD('\x01');
 sub_FFF0F3E5();
 return;
}

/* @@ 0xFFF3B5DE sub_FFF3B5DE | 38B | ghidra | callers(0):  */
void sub_FFF3B5DE(void)
{
 byte bVar1;
 char cVar2;
 bVar1 = sub_FFF566FB();
 DAT_00003428 = sub_FFF56E14(bVar1);
 cVar2 = sub_FFF566ED();
 DAT_0000342a = (short)cVar2;
 sub_FFF2B8AD('\x01');
 sub_FFF0F3E5();
 return;
}

/* @@ 0xFFF3B604 sub_FFF3B604 | 40B | ghidra | callers(1): sub_FFF53238 */
void sub_FFF3B604(void)
{
 byte bVar1;
 char cVar2;
 bVar1 = sub_FFF531AF();
 DAT_00003428 = sub_FFF534B4(bVar1);
 cVar2 = sub_FFF531A1();
 DAT_0000342a = cVar2 + -1;
 sub_FFF2B8AD('\x01');
 sub_FFF0F3E5();
 return;
}

/* @@ 0xFFF3B62C sub_FFF3B62C | 37B | ghidra | callers(0):  */
void sub_FFF3B62C(void)
{
 if (DAT_0000d922 == '\0') {
  sub_FFF4B341();
  return;
 }
 sub_FFF4B46E();
 return;
}

/* @@ 0xFFF3B63F sub_FFF3B63F | 76B | ghidra | callers(0):  */
void sub_FFF3B63F(void)
{
 int iVar1;
 if (DAT_0000d922 != '\0') {
  return;
 }
 sub_FFF4B353();
 iVar1 = sub_FFF4B3E8(&DAT_000034e8);
 if ((iVar1 == 0) || (iVar1 = sub_FFF4B3E8(&DAT_000034ec), iVar1 == 0)) {
  sub_FFF54920();
 }
 else {
  sub_FFF548F6((undefined4 *)&DAT_000034e8,(undefined4 *)&DAT_000034ec);
  sub_FFF54CBF(1);
 }
 sub_FFF5498B();
 return;
}

/* @@ 0xFFF3B68B sub_FFF3B68B | 27B | ghidra | callers(0):  */
void sub_FFF3B68B(void)
{
 char cVar1;
 DAT_00003428 = 0;
 cVar1 = sub_FFF566ED();
 DAT_0000342a = (short)cVar1;
 sub_FFF2B8AD('\x01');
 return;
}

/* @@ 0xFFF3B6A6 sub_FFF3B6A6 | 84B | ghidra | callers(2): sub_FFF50D34, sub_FFF50E1C */
void sub_FFF3B6A6(void)
{
 short sVar1;
 if (DAT_0000d922 != '\0') {
  sub_FFF3B6CF();
  return;
 }
 sub_FFF509BE((char)*(undefined2 *)((DAT_00003420 & 3) * 2 + 0x8fc),'\x01');
 sVar1 = sub_FFF5147E();
 DAT_00003428 = sub_FFF51C15(sVar1);
 sVar1 = sub_FFF5149F();
 if (sVar1 == 0) {
  DAT_0000342a = 0;
 }
 else {
  DAT_0000342a = sVar1 + -1;
 }
 sub_FFF2B8AD('\x01');
 sub_FFF0F3E5();
 return;
}

/* @@ 0xFFF3B6CF sub_FFF3B6CF | 43B | ghidra | callers(0):  */
void sub_FFF3B6CF(void)
{
 short sVar1;
 sVar1 = sub_FFF5147E();
 DAT_00003428 = sub_FFF51C15(sVar1);
 sVar1 = sub_FFF5149F();
 if (sVar1 == 0) {
  DAT_0000342a = 0;
 }
 else {
  DAT_0000342a = sVar1 + -1;
 }
 sub_FFF2B8AD('\x01');
 sub_FFF0F3E5();
 return;
}

/* @@ 0xFFF3B6FA sub_FFF3B6FA | 34B | ghidra | callers(0):  */
void sub_FFF3B6FA(void)
{
 byte bVar1;
 if (DAT_0000d922 == '\0') {
  bVar1 = sub_FFF4D1E5();
  sub_FFF2B87B((ushort)bVar1);
  sub_FFF4C953();
 }
 sub_FFF2B8AD('\0');
 sub_FFF0F3E5();
 return;
}

/* @@ 0xFFF3B71C sub_FFF3B71C | 62B | ghidra | callers(0):  */
void sub_FFF3B71C(void)
{
 byte bVar1;
 char cVar2;
 if (DAT_0000d922 == '\0') {
  sub_FFF50991(2);
 }
 else {
  sub_FFF51A23();
 }
 bVar1 = sub_FFF5146C();
 cVar2 = sub_FFF51988(bVar1);
 DAT_00003428 = (short)cVar2;
 bVar1 = sub_FFF51475();
 DAT_0000342a = bVar1 - 1;
 sub_FFF2B8AD('\x01');
 sub_FFF0F3E5();
 return;
}

/* @@ 0xFFF3B75A sub_FFF3B75A | 85B | ghidra | callers(0):  */
void sub_FFF3B75A(void)
{
 int iVar1;
 ushort uVar2;
 byte bVar3;
 char cVar4;
 iVar1 = sub_FFF4D14F();
 uVar2 = sub_FFF4D23C('\x02');
 if (DAT_0000d922 == '\0') {
  sub_FFF535CF((uint)(byte)uVar2,iVar1 == 0,1);
 }
 bVar3 = sub_FFF53EA4();
 cVar4 = sub_FFF5406F((uint)bVar3);
 DAT_00003428 = (short)cVar4;
 bVar3 = sub_FFF53EC5();
 DAT_0000342a = bVar3 - 1;
 sub_FFF2B8AD('\x01');
 sub_FFF0F3E5();
 return;
}

/* @@ 0xFFF3B7AF sub_FFF3B7AF | 34B | ghidra | callers(0):  */
void sub_FFF3B7AF(void)
{
 byte bVar1;
 if (DAT_0000d922 == '\0') {
  bVar1 = sub_FFF4D0D3();
  sub_FFF2B87B((ushort)bVar1);
  sub_FFF4C953();
 }
 sub_FFF2B8AD('\0');
 sub_FFF0F3E5();
 return;
}

/* @@ 0xFFF3B7D1 sub_FFF3B7D1 | 62B | ghidra | callers(0):  */
void sub_FFF3B7D1(void)
{
 byte bVar1;
 char cVar2;
 if (DAT_0000d922 == '\0') {
  sub_FFF50991(1);
 }
 else {
  sub_FFF51A23();
 }
 bVar1 = sub_FFF5146C();
 cVar2 = sub_FFF51988(bVar1);
 DAT_00003428 = (short)cVar2;
 bVar1 = sub_FFF51475();
 DAT_0000342a = bVar1 - 1;
 sub_FFF2B8AD('\x01');
 sub_FFF0F3E5();
 return;
}

/* @@ 0xFFF3B80F sub_FFF3B80F | 96B | ghidra | callers(1): sub_FFF4C6B3 */
void sub_FFF3B80F(void)
{
 bool bVar2;
 short sVar1;
 if (DAT_0000d922 != '\0') {
  sub_FFF3B83D();
  return;
 }
 bVar2 = sub_FFF54E36();
 if ((!bVar2) && (bVar2 = sub_FFF54DC9(), !bVar2)) {
  sub_FFF10FAE(0xf,'\x01',0);
 }
 sub_FFF4D153();
 sub_FFF4C64E();
 DAT_00003428 = sub_FFF4C75D();
 sVar1 = sub_FFF4C767();
 if (sVar1 == 0) {
  DAT_0000342a = 0;
 }
 else {
  DAT_0000342a = sVar1 + -1;
 }
 sub_FFF2B8AD('\x01');
 sub_FFF0F3E5();
 return;
}

/* @@ 0xFFF3B83D sub_FFF3B83D | 50B | ghidra | callers(0):  */
void sub_FFF3B83D(void)
{
 short sVar1;
 DAT_00003428 = sub_FFF4C75D();
 sVar1 = sub_FFF4C767();
 if (sVar1 == 0) {
  DAT_0000342a = 0;
 }
 else {
  DAT_0000342a = sVar1 + -1;
 }
 sub_FFF2B8AD('\x01');
 sub_FFF0F3E5();
 return;
}

/* @@ 0xFFF3B86F sub_FFF3B86F | 42B | ghidra | callers(0):  */
void sub_FFF3B86F(void)
{
 byte bVar1;
 char cVar2;
 sub_FFF53CE1();
 DAT_0000342a = DAT_0000342a + 1;
 bVar1 = sub_FFF53EA4();
 cVar2 = sub_FFF5406F((uint)bVar1);
 DAT_00003428 = (short)cVar2;
 sub_FFF2B8AD('\x01');
 sub_FFF0F3E5();
 return;
}

/* @@ 0xFFF3B899 sub_FFF3B899 | 42B | ghidra | callers(0):  */
void sub_FFF3B899(void)
{
 short sVar1;
 sub_FFF512F7();
 DAT_0000342a = DAT_0000342a + 1;
 sVar1 = sub_FFF5147E();
 DAT_00003428 = sub_FFF51C15(sVar1);
 sub_FFF2B8AD('\x01');
 sub_FFF0F3E5();
 return;
}

/* @@ 0xFFF3B8C3 sub_FFF3B8C3 | 57B | ghidra | callers(0):  */
void sub_FFF3B8C3(void)
{
 byte bVar1;
 char cVar2;
 if (DAT_0000d922 == '\0') {
  sub_FFF50991(0);
 }
 bVar1 = sub_FFF5146C();
 cVar2 = sub_FFF51988(bVar1);
 DAT_00003428 = (short)cVar2;
 bVar1 = sub_FFF51475();
 DAT_0000342a = bVar1 - 1;
 sub_FFF2B8AD('\x01');
 sub_FFF0F3E5();
 return;
}

/* @@ 0xFFF3B8FC sub_FFF3B8FC | 65B | ghidra | callers(1): sub_FFF53958 */
void sub_FFF3B8FC(void)
{
 byte bVar1;
 char cVar2;
 if (DAT_0000d922 != '\0') {
  sub_FFF3B912();
  return;
 }
 sub_FFF535CF(0,'\0',0);
 bVar1 = sub_FFF53EA4();
 cVar2 = sub_FFF5406F((uint)bVar1);
 DAT_00003428 = (short)cVar2;
 bVar1 = sub_FFF53EC5();
 DAT_0000342a = (ushort)bVar1;
 if (bVar1 != 0) {
  DAT_0000342a = bVar1 - 1;
 }
 sub_FFF2B8AD('\x01');
 sub_FFF0F3E5();
 return;
}

/* @@ 0xFFF3B912 sub_FFF3B912 | 43B | ghidra | callers(0):  */
void sub_FFF3B912(void)
{
 byte bVar1;
 char cVar2;
 bVar1 = sub_FFF53EA4();
 cVar2 = sub_FFF5406F((uint)bVar1);
 DAT_00003428 = (short)cVar2;
 bVar1 = sub_FFF53EC5();
 DAT_0000342a = (ushort)bVar1;
 if (bVar1 != 0) {
  DAT_0000342a = bVar1 - 1;
 }
 sub_FFF2B8AD('\x01');
 sub_FFF0F3E5();
 return;
}

/* @@ 0xFFF3B93D sub_FFF3B93D | 40B | ghidra | callers(0):  */
void sub_FFF3B93D(void)
{
 char cVar2;
 ushort uVar1;
 if (DAT_0000d922 == '\0') {
  cVar2 = sub_FFF53E99();
  if ((((cVar2 == '\x03') || (cVar2 == '\x04')) || (cVar2 == '\x05')) || (cVar2 == '\x06')) {
   uVar1 = 1;
  }
  else {
   uVar1 = 0;
  }
  sub_FFF2B87B(uVar1);
 }
 sub_FFF3B0D7();
 return;
}

/* @@ 0xFFF3B965 sub_FFF3B965 | 7B | ghidra | callers(0):  */
void sub_FFF3B965(void)
{
 sub_FFF53C7A();
 sub_FFF3B0D7();
 return;
}

/* @@ 0xFFF3B96C sub_FFF3B96C | 41B | ghidra | callers(0):  */
void sub_FFF3B96C(void)
{
 char cVar2;
 ushort uVar1;
 if (DAT_0000d922 == '\0') {
  cVar2 = sub_FFF51462();
  if (((cVar2 == '\a') || (cVar2 == '\b')) || (cVar2 == '\t')) {
   uVar1 = 2;
  }
  else {
   uVar1 = 0;
  }
  sub_FFF2B87B(uVar1);
  sub_FFF509E1();
 }
 sub_FFF3B0D7();
 return;
}

/* @@ 0xFFF3B995 sub_FFF3B995 | 25B | ghidra | callers(0):  */
void sub_FFF3B995(void)
{
 if (DAT_0000d922 == '\0') {
  sub_FFF2B87B(0);
  sub_FFF509DE();
 }
 sub_FFF3B0D7();
 return;
}

/* @@ 0xFFF3B9AE sub_FFF3B9AE | 24B | ghidra | callers(5): sub_FFF3B9B4, sub_FFF3B9BA, sub_FFF3B9C0, sub_FFF3B9C6, sub_FFF3B9CC */
void sub_FFF3B9AE(void)
{
 sub_FFF51310(5);
 return;
}

/* @@ 0xFFF3B9B4 sub_FFF3B9B4 | 24B | ghidra | callers(0):  */
void sub_FFF3B9B4(void)
{
 sub_FFF51310(4);
 return;
}

/* @@ 0xFFF3B9BA sub_FFF3B9BA | 24B | ghidra | callers(0):  */
void sub_FFF3B9BA(void)
{
 sub_FFF51310(6);
 return;
}

/* @@ 0xFFF3B9C0 sub_FFF3B9C0 | 24B | ghidra | callers(0):  */
void sub_FFF3B9C0(void)
{
 sub_FFF51310(2);
 return;
}

/* @@ 0xFFF3B9C6 sub_FFF3B9C6 | 24B | ghidra | callers(0):  */
void sub_FFF3B9C6(void)
{
 sub_FFF51310(1);
 return;
}

/* @@ 0xFFF3B9CC sub_FFF3B9CC | 24B | ghidra | callers(0):  */
void sub_FFF3B9CC(void)
{
 sub_FFF51310(10);
 return;
}

/* @@ 0xFFF3B9D2 sub_FFF3B9D2 | 4B | ghidra | callers(0):  */
void sub_FFF3B9D2(void)
{
 sub_FFF53EE0();
 return;
}

/* @@ 0xFFF3B9D6 sub_FFF3B9D6 | 4B | ghidra | callers(0):  */
void sub_FFF3B9D6(void)
{
 sub_FFF53F00();
 return;
}

/* @@ 0xFFF3B9DA sub_FFF3B9DA | 4B | ghidra | callers(0):  */
void sub_FFF3B9DA(void)
{
 sub_FFF514D1();
 return;
}

/* @@ 0xFFF3B9DE sub_FFF3B9DE | 4B | ghidra | callers(0):  */
void sub_FFF3B9DE(void)
{
 sub_FFF514F1();
 return;
}

/* @@ 0xFFF3B9E2 sub_FFF3B9E2 | 4B | ghidra | callers(0):  */
void sub_FFF3B9E2(void)
{
 sub_FFF51510();
 return;
}

/* @@ 0xFFF3B9E6 sub_FFF3B9E6 | 4B | ghidra | callers(0):  */
void sub_FFF3B9E6(void)
{
 sub_FFF5152F();
 return;
}

/* @@ 0xFFF3B9EA sub_FFF3B9EA | 4B | ghidra | callers(0):  */
void sub_FFF3B9EA(void)
{
 sub_FFF51614();
 return;
}

/* @@ 0xFFF3B9EE sub_FFF3B9EE | 4B | ghidra | callers(0):  */
void sub_FFF3B9EE(void)
{
 sub_FFF516D3();
 return;
}

/* @@ 0xFFF3B9F2 sub_FFF3B9F2 | 4B | ghidra | callers(0):  */
void sub_FFF3B9F2(void)
{
 sub_FFF5173F();
 return;
}

/* @@ 0xFFF3B9F6 sub_FFF3B9F6 | 4B | ghidra | callers(0):  */
void sub_FFF3B9F6(void)
{
 sub_FFF517B1();
 return;
}

/* @@ 0xFFF3B9FA sub_FFF3B9FA | 4B | ghidra | callers(0):  */
void sub_FFF3B9FA(void)
{
 sub_FFF30DE9();
 return;
}

/* @@ 0xFFF3B9FE sub_FFF3B9FE | 4B | ghidra | callers(0):  */
void sub_FFF3B9FE(void)
{
 sub_FFF30F0D();
 return;
}

/* @@ 0xFFF3BA02 sub_FFF3BA02 | 1B | ghidra | callers(0):  */
void sub_FFF3BA02(void)
{
 return;
}

/* @@ 0xFFF3BA03 sub_FFF3BA03 | 4B | ghidra | callers(0):  */
void sub_FFF3BA03(void)
{
 sub_FFF5537F();
 return;
}

/* @@ 0xFFF3BA07 sub_FFF3BA07 | 4B | ghidra | callers(0):  */
void sub_FFF3BA07(void)
{
 sub_FFF553C0();
 return;
}

/* @@ 0xFFF3BA0B sub_FFF3BA0B | 4B | ghidra | callers(0):  */
void sub_FFF3BA0B(void)
{
 sub_FFF5540B();
 return;
}

/* @@ 0xFFF3BA0F sub_FFF3BA0F | 4B | ghidra | callers(0):  */
void sub_FFF3BA0F(void)
{
 sub_FFF5547E();
 return;
}

/* @@ 0xFFF3BA13 sub_FFF3BA13 | 60B | ghidra | callers(0):  */
void sub_FFF3BA13(void)
{
 if (DAT_0000d922 == '\0') {
  sub_FFF2B87B((ushort)DAT_0000c797);
 }
 DAT_00003428 = DAT_0000c608;
 DAT_0000342a = 5;
 sub_FFF2B8AD('\x01');
 sub_FFF0F3E5();
 return;
}

/* @@ 0xFFF3BA4F sub_FFF3BA4F | 4B | ghidra | callers(0):  */
void sub_FFF3BA4F(void)
{
 sub_FFF4C198();
 return;
}

/* @@ 0xFFF3BA53 sub_FFF3BA53 | 4B | ghidra | callers(0):  */
void sub_FFF3BA53(void)
{
 sub_FFF51119();
 return;
}

/* @@ 0xFFF3BA57 sub_FFF3BA57 | 4B | ghidra | callers(0):  */
void sub_FFF3BA57(void)
{
 sub_FFF4C817();
 return;
}

/* @@ 0xFFF3BA5B sub_FFF3BA5B | 4B | ghidra | callers(0):  */
void sub_FFF3BA5B(void)
{
 sub_FFF4C837();
 return;
}

/* @@ 0xFFF3BA5F sub_FFF3BA5F | 4B | ghidra | callers(0):  */
void sub_FFF3BA5F(void)
{
 sub_FFF4DF5F();
 return;
}

/* @@ 0xFFF3BA63 sub_FFF3BA63 | 7B | ghidra | callers(0):  */
void sub_FFF3BA63(void)
{
 sub_FFF316AD();
 sub_FFF3B0D7();
 return;
}

/* @@ 0xFFF3BA6A sub_FFF3BA6A | 29B | ghidra | callers(0):  */
void sub_FFF3BA6A(void)
{
 if (DAT_0000d922 == '\0') {
  sub_FFF2B87B((ushort)DAT_0000d189);
 }
 sub_FFF3B0D7();
 return;
}

/* @@ 0xFFF3BA87 sub_FFF3BA87 | 17B | ghidra | callers(2): sub_FFF38814, sub_FFF38DB3 */
void sub_FFF3BA87(void)
{
 sub_FFF2B87B((ushort)DAT_0000d189);
 sub_FFF3B0D7();
 return;
}

/* @@ 0xFFF3BA98 sub_FFF3BA98 | 13B | ghidra | callers(0):  */
void sub_FFF3BA98(void)
{
 DAT_0000341e = 0x91;
 sub_FFF3B0D7();
 return;
}

/* @@ 0xFFF3BAA5 sub_FFF3BAA5 | 32B | ghidra | callers(2): sub_FFF0911D, sub_FFF3BAC5 */
void sub_FFF3BAA5(void)
{
 DAT_00003428 = DAT_0000c5a8;
 DAT_0000342a = 3;
 sub_FFF2B8AD('\x01');
 return;
}

/* @@ 0xFFF3BAC5 sub_FFF3BAC5 | 27B | ghidra | callers(0):  */
void sub_FFF3BAC5(void)
{
 if (DAT_0000d922 == '\0') {
  sub_FFF2B87B((ushort)DAT_0000c3aa);
 }
 sub_FFF3BAA5();
 return;
}

/* @@ 0xFFF3BAE0 sub_FFF3BAE0 | 54B | ghidra | callers(0):  */
void sub_FFF3BAE0(void)
{
 if (DAT_0000d922 == '\0') {
  sub_FFF2B87B(0);
  sub_FFF2C53B();
 }
 DAT_00003428 = DAT_0000c5ac;
 DAT_0000342a = 0x1d;
 sub_FFF2B8AD('\x01');
 return;
}

/* @@ 0xFFF3BB16 sub_FFF3BB16 | 53B | ghidra | callers(15): sub_FFF3BB26, sub_FFF3BB2E, sub_FFF3BB36, sub_FFF3BB3E, sub_FFF3BB4D */
void sub_FFF3BB16(void)
{
 sub_FFF2D05F(1,(char)DAT_00003420);
 return;
}

/* @@ 0xFFF3BB26 sub_FFF3BB26 | 45B | ghidra | callers(0):  */
void sub_FFF3BB26(void)
{
 sub_FFF2D05F(0xb,0);
 return;
}

/* @@ 0xFFF3BB2E sub_FFF3BB2E | 45B | ghidra | callers(0):  */
void sub_FFF3BB2E(void)
{
 sub_FFF2D05F(0xc,0);
 return;
}

/* @@ 0xFFF3BB36 sub_FFF3BB36 | 45B | ghidra | callers(0):  */
void sub_FFF3BB36(void)
{
 sub_FFF2D05F(0xd,0);
 return;
}

/* @@ 0xFFF3BB3E sub_FFF3BB3E | 52B | ghidra | callers(0):  */
void sub_FFF3BB3E(void)
{
 sub_FFF2D05F(5,DAT_0000c10b);
 return;
}

/* @@ 0xFFF3BB4D sub_FFF3BB4D | 58B | ghidra | callers(0):  */
void sub_FFF3BB4D(void)
{
 sub_FFF2D05F(6,(char)((DAT_0000c10f & 0x3f) >> 2));
 return;
}

/* @@ 0xFFF3BB62 sub_FFF3BB62 | 79B | ghidra | callers(0):  */
void sub_FFF3BB62(void)
{
 if (DAT_0000d922 == '\0') {
  DAT_0000c10d = (undefined1)DAT_00003420;
 }
 sub_FFF2D05F(8,DAT_0000c10d);
 return;
}

/* @@ 0xFFF3BB8C sub_FFF3BB8C | 45B | ghidra | callers(0):  */
void sub_FFF3BB8C(void)
{
 sub_FFF2D05F(9,0);
 return;
}

/* @@ 0xFFF3BB94 sub_FFF3BB94 | 45B | ghidra | callers(0):  */
void sub_FFF3BB94(void)
{
 sub_FFF2D05F(10,0);
 return;
}

/* @@ 0xFFF3BB9C sub_FFF3BB9C | 55B | ghidra | callers(0):  */
void sub_FFF3BB9C(void)
{
 sub_FFF2D05F(4,(char)DAT_00003420 + '\x01');
 return;
}

/* @@ 0xFFF3BBAE sub_FFF3BBAE | 53B | ghidra | callers(0):  */
void sub_FFF3BBAE(void)
{
 sub_FFF2D05F(7,(char)DAT_00003420);
 return;
}

/* @@ 0xFFF3BBBE sub_FFF3BBBE | 38B | ghidra | callers(0):  */
void sub_FFF3BBBE(void)
{
 if ((DAT_0000341e == 0x79) || (DAT_0000341e == 0x7a)) {
  sub_FFF2BE53();
 }
 sub_FFF2BC7E(DAT_0000d922,'\0');
 sub_FFF0F3E5();
 return;
}

/* @@ 0xFFF3BBE4 sub_FFF3BBE4 | 59B | ghidra | callers(0):  */
void sub_FFF3BBE4(void)
{
 char cVar1;
 if (DAT_0000d922 == '\0') {
  cVar1 = sub_FFF2B194();
  sub_FFF2B87B((short)cVar1 - 1);
 }
 DAT_00003428 = DAT_0000c4c4;
 DAT_0000342a = 0x6c;
 sub_FFF2B8AD('\x01');
 sub_FFF0F3E5();
 return;
}

/* @@ 0xFFF3BC1F sub_FFF3BC1F | 61B | ghidra | callers(0):  */
void sub_FFF3BC1F(void)
{
 if (DAT_0000d922 == '\0') {
  sub_FFF2B87B((ushort)DAT_0000c10d);
 }
 DAT_00003428 = DAT_0000c594;
 DAT_0000342a = 0xf;
 sub_FFF2B8AD('\x01');
 sub_FFF0F3E5();
 return;
}

/* @@ 0xFFF3BC5C sub_FFF3BC5C | 45B | ghidra | callers(0):  */
void sub_FFF3BC5C(void)
{
 sub_FFF2D05F(0xe,0);
 return;
}

/* @@ 0xFFF3BC64 sub_FFF3BC64 | 45B | ghidra | callers(0):  */
void sub_FFF3BC64(void)
{
 sub_FFF2D05F(0xf,0);
 return;
}

/* @@ 0xFFF3BC6C sub_FFF3BC6C | 46B | ghidra | callers(0):  */
void sub_FFF3BC6C(void)
{
 sub_FFF2D05F(0x10,0);
 return;
}

/* @@ 0xFFF3BC75 sub_FFF3BC75 | 51B | ghidra | callers(0):  */
void sub_FFF3BC75(void)
{
 sub_FFF2D05F(2,DAT_0000d5ae);
 return;
}

/* @@ 0xFFF3BC83 sub_FFF3BC83 | 45B | ghidra | callers(0):  */
void sub_FFF3BC83(void)
{
 sub_FFF2D05F(3,0);
 return;
}

/* @@ 0xFFF3BC8B sub_FFF3BC8B | 61B | ghidra | callers(0):  */
void sub_FFF3BC8B(void)
{
 byte bVar1;
 if (DAT_0000d922 == '\0') {
  sub_FFF2B87B(0);
 }
 DAT_00003428 = DAT_0000c620;
 bVar1 = sub_FFF34ABE(0x5a);
 DAT_0000342a = bVar1 - 1;
 sub_FFF2B8AD('\x01');
 sub_FFF0F3E5();
 return;
}

/* @@ 0xFFF3BCC8 sub_FFF3BCC8 | 78B | ghidra | callers(0):  */
void sub_FFF3BCC8(void)
{
 undefined1 *puVar1;
 byte bVar2;
 undefined1 *puVar3;
 int iVar4;
 if (DAT_0000d922 == '\0') {
  puVar3 = &DAT_0000d17b;
  puVar1 = &DAT_0000af7c;
  for (iVar4 = 0xc; iVar4 != 0; iVar4 = iVar4 + -1) {
   *puVar1 = *puVar3;
   puVar1 = puVar1 + 1;
   puVar3 = puVar3 + 1;
  }
  sub_FFF2B87B(0);
 }
 DAT_00003428 = DAT_0000c624;
 bVar2 = sub_FFF34ABE(0x5b);
 DAT_0000342a = bVar2 - 1;
 sub_FFF2B8AD('\x01');
 sub_FFF0F3E5();
 return;
}

/* @@ 0xFFF3BD16 sub_FFF3BD16 | 7B | ghidra | callers(0):  */
void sub_FFF3BD16(void)
{
 sub_FFF3E8B1();
 sub_FFF3B0D7();
 return;
}

/* @@ 0xFFF3BD1D sub_FFF3BD1D | 39B | ghidra | callers(6): sub_FFF3BD76, sub_FFF3BE02, sub_FFF3BE25, sub_FFF3BEEE, sub_FFF3C0ED */
undefined * sub_FFF3BD1D(uint param_1)
{
 uint uVar1;
 undefined *puVar2;
 uVar1 = param_1 & 0xffff;
 if (uVar1 < 0x25) {
  puVar2 = &DAT_fff85ed0 + uVar1 * 0x18;
 }
 else {
  puVar2 = &DAT_fff86248 + (uVar1 - 0x25) * 0x18;
 }
 return puVar2;
}

/* @@ 0xFFF3BD44 sub_FFF3BD44 | 17B | ghidra | callers(4): sub_FFF18B18, sub_FFF1E125, sub_FFF216C7, sub_FFF3C0ED */
undefined4 sub_FFF3BD44(short param_1)
{
 undefined4 uVar1;
 uVar1 = 0;
 if ((param_1 == 0x20) || (param_1 == 0x21)) {
  uVar1 = 1;
 }
 return uVar1;
}

/* @@ 0xFFF3BD55 sub_FFF3BD55 | 33B | ghidra | callers(1): sub_FFF107BA */
undefined4 sub_FFF3BD55(ushort param_1)
{
 if (param_1 < 0x25) {
  if ((((param_1 != 3) && (param_1 != 5)) && (param_1 != 6)) && (param_1 != 7)) {
   return 0;
  }
 }
 else if (param_1 == 0x29) {
  return 0;
 }
 return 1;
}

/* @@ 0xFFF3BD76 sub_FFF3BD76 | 19B | ghidra | callers(1): sub_FFF22E6C */
bool sub_FFF3BD76(uint param_1)
{
 undefined *puVar1;
 puVar1 = sub_FFF3BD1D(param_1 & 0xffff);
 return ((byte)puVar1[0x10] & 0x3f) >> 4 == 3;
}

/* @@ 0xFFF3BD89 sub_FFF3BD89 | 82B | ghidra | callers(2): sub_FFF0F487, sub_FFF2BEFF */
byte sub_FFF3BD89(uint param_1)
{
 uint uVar1;
 char cVar2;
 byte bVar3;
 uVar1 = param_1 & 0xffff;
 bVar3 = 0;
 if ((0x24 < uVar1) && (bVar3 = (byte)(&DAT_fff8625b)[(uVar1 - 0x25) * 0x18] >> 4, uVar1 == 0x26))
 {
  cVar2 = (&DAT_fff81d38)[(uint)DAT_0000341e * 0x20];
  if (cVar2 == '\x01') {
   bVar3 = 3;
  }
  else if (cVar2 == '\x12') {
   bVar3 = 2;
  }
  else if ((cVar2 == '\x10') || (cVar2 == '\x11')) {
   bVar3 = 0;
  }
  else {
   bVar3 = 4;
  }
 }
 return bVar3;
}

/* @@ 0xFFF3BDDB sub_FFF3BDDB | 39B | ghidra | callers(3): sub_FFF1E125, sub_FFF1FBD2, sub_FFF1FC03 */
undefined4 sub_FFF3BDDB(short param_1)
{
 undefined4 uVar1;
 uVar1 = 0;
 if ((param_1 == 0x26) &&
  ((((DAT_0000341e == 0xac || (DAT_0000341e == 0xad)) || (DAT_0000341e == 0xae)) ||
   (DAT_0000341e == 0xaf)))) {
  uVar1 = 1;
 }
 return uVar1;
}

/* @@ 0xFFF3BE02 sub_FFF3BE02 | 14B | ghidra | callers(5): sub_FFF0911D, sub_FFF1CD23, sub_FFF1E125, sub_FFF24D59, sub_FFF268D9 */
bool sub_FFF3BE02(uint param_1)
{
 undefined *puVar1;
 puVar1 = sub_FFF3BD1D(param_1 & 0xffff);
 return (puVar1[0x13] & 8) != 0;
}

/* @@ 0xFFF3BE10 sub_FFF3BE10 | 21B | ghidra | callers(1): sub_FFF3BF6F */
undefined4 sub_FFF3BE10(short param_1)
{
 undefined4 uVar1;
 uVar1 = 0;
 if (((param_1 == 0x8d) || (param_1 == 0x89)) || (param_1 == 0x9a)) {
  uVar1 = 1;
 }
 return uVar1;
}

/* @@ 0xFFF3BE25 sub_FFF3BE25 | 14B | ghidra | callers(7): sub_FFF239AC, sub_FFF2B808, sub_FFF2B87B, sub_FFF2B8AD, sub_FFF2BEC1 */
uint sub_FFF3BE25(uint param_1)
{
 undefined *puVar1;
 puVar1 = sub_FFF3BD1D(param_1 & 0xffff);
 return ((byte)puVar1[0x12] & 7) >> 1;
}

