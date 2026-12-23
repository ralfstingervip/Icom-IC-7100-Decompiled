/* @@ 0xFFF68513 sub_FFF68513 | 116B | ghidra | callers(1): sub_FFF66AF0 */
bool sub_FFF68513(void)
{
 bool bVar3;
 int iVar1;
 char cVar4;
 int iVar2;
 bVar3 = sub_FFF1391E();
 iVar1 = sub_FFF36DD6();
 cVar4 = sub_FFF4382A('\0');
 if ((DAT_00011c34 != -1) && (DAT_00011c35 != -1)) {
  if (((DAT_00011c34 != '\0') && (iVar1 == 0)) || ((DAT_00011c35 != '\0' && (cVar4 == '\0')))) {
   DAT_0000da14 = '\x14';
   bVar3 = false;
   goto LAB_fff68572;
  }
  if ((DAT_0000da14 == '\0') && (iVar2 = sub_FFF36DF5(), iVar2 == 0)) goto LAB_fff68572;
 }
 bVar3 = false;
LAB_fff68572:
 DAT_00011c34 = (char)iVar1;
 DAT_00011c35 = cVar4;
 return bVar3;
}

/* @@ 0xFFF68587 sub_FFF68587 | 9B | ghidra | callers(1): sub_FFF25A4F */
undefined1 sub_FFF68587(void)
{
 return DAT_00011c38;
}

/* @@ 0xFFF68590 sub_FFF68590 | 91B | ghidra | callers(1): sub_FFF6760A */
void sub_FFF68590(void)
{
 bool bVar1;
 int iVar2;
 char *pcVar3;
 char cVar4;
 iVar2 = sub_FFF6635F();
 cVar4 = '\0';
 if (iVar2 != 0) {
  if ((DAT_00011a24 == '\x04') || (bVar1 = true, DAT_00011a24 == '\x03')) {
   bVar1 = false;
  }
  pcVar3 = sub_FFF669EB(DAT_00011ad1);
  if ((((bVar1) || (DAT_00011c1b == '\0')) || (pcVar3 == (char *)0x0)) ||
   (cVar4 = '\x01', pcVar3[2] == '\0')) {
   cVar4 = '\x02';
  }
 }
 if (cVar4 != DAT_00011c38) {
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
  DAT_00011c38 = cVar4;
 }
 return;
}

/* @@ 0xFFF685EB sub_FFF685EB | 99B | ghidra | callers(3): sub_FFF67B96, sub_FFF680B6, sub_FFF68448 */
void sub_FFF685EB(char *param_1,char *param_2)
{
 int iVar1;
 iVar1 = sub_FFF7B5FB(param_1 + 0x80,param_2 + 0x80,9);
 if (iVar1 != 0) {
  sub_FFF4F7BB();
  DAT_00011ad9 = 0xff;
  if (DAT_0000c0d9 != 0x36) goto LAB_fff68642;
  sub_FFF28801(0,'\0');
 }
 if (DAT_0000c0d9 == 0x36) {
  sub_FFF6B9D2((char *)0x0,param_2);
  sub_FFF28801(0,'\0');
 }
LAB_fff68642:
 for (iVar1 = 0xbc; iVar1 != 0; iVar1 = iVar1 + -1) {
  *param_1 = *param_2;
  param_1 = param_1 + 1;
  param_2 = param_2 + 1;
 }
 return;
}

/* @@ 0xFFF6864E sub_FFF6864E | 86B | ghidra | callers(0):  */
void sub_FFF6864E(void)
{
 undefined4 uVar1;
 undefined1 *puVar2;
 int iVar3;
 char local_8;
 if (DAT_00011ad9 == -1) {
  uVar1 = sub_FFF4F996();
  local_8 = (char)((uint)uVar1 >> 0x18);
  if (local_8 != '\0') {
   if (local_8 == '\x02') {
    sub_FFF4FAB6(&DAT_00011ad9);
    if (DAT_0000c0d9 == 0x36) {
     sub_FFF28801(0,'\0');
     DAT_0000d5ab = DAT_0000d5ab | 0x10;
     return;
    }
   }
   else {
    puVar2 = &DAT_00011ad9;
    for (iVar3 = 0x10; iVar3 != 0; iVar3 = iVar3 + -1) {
     *puVar2 = 0x20;
     puVar2 = puVar2 + 1;
    }
   }
  }
 }
 return;
}

/* @@ 0xFFF686A4 sub_FFF686A4 | 80B | ghidra | callers(1): sub_FFF2D34E */
undefined4 sub_FFF686A4(byte param_1,undefined1 *param_2)
{
 undefined1 *puVar1;
 undefined1 *puVar2;
 int iVar3;
 undefined4 uVar4;
 uVar4 = 0;
 if (((&DAT_000017a8)[(uint)param_1 * 0x18] == '\x01') && (DAT_00011c1f == '\0')) {
  puVar1 = &DAT_00011c21;
  uVar4 = 1;
  puVar2 = param_2;
  for (iVar3 = 0x10; iVar3 != 0; iVar3 = iVar3 + -1) {
   *puVar1 = *puVar2;
   puVar1 = puVar1 + 1;
   puVar2 = puVar2 + 1;
  }
  puVar2 = &DAT_000017a9 + (uint)param_1 * 0x18;
  for (iVar3 = 0x10; iVar3 != 0; iVar3 = iVar3 + -1) {
   *puVar2 = *param_2;
   puVar2 = puVar2 + 1;
   param_2 = param_2 + 1;
  }
  DAT_00011c1f = '\x01';
  DAT_00011c20 = param_1;
 }
 return uVar4;
}

/* @@ 0xFFF686F4 sub_FFF686F4 | 10B | ghidra | callers(1): sub_FFF64D38 */
void sub_FFF686F4(void)
{
 DAT_00011c44 = 0;
 return;
}

/* @@ 0xFFF686FE sub_FFF686FE | 30B | ghidra | callers(1): sub_FFF44643 */
undefined4 sub_FFF686FE(void)
{
 undefined4 uVar1;
 uVar1 = 1;
 if ((DAT_00011a24 == '\x04') || (DAT_00011a24 == '\x03')) {
  DAT_00011c44 = 0x201;
  uVar1 = 0;
 }
 return uVar1;
}

/* @@ 0xFFF6871C sub_FFF6871C | 19B | ghidra | callers(2): sub_FFF44688, sub_FFF4E93D */
void sub_FFF6871C(void)
{
 if (DAT_00011c44._0_1_ == '\0') {
  return;
 }
 DAT_00011c44._0_1_ = 0;
 sub_FFF661B5();
 return;
}

/* @@ 0xFFF6872F sub_FFF6872F | 9B | ghidra | callers(12): sub_FFF1268F, sub_FFF18461, sub_FFF18D60, sub_FFF44688, sub_FFF6AA19 */
undefined1 sub_FFF6872F(void)
{
 return DAT_00011c44._0_1_;
}

/* @@ 0xFFF68738 sub_FFF68738 | 31B | ghidra | callers(1): sub_FFF68757 */
void sub_FFF68738(void)
{
 undefined3 in_stack_fffffff9;
 sub_FFF65FF8("C:\\IC-7100\\Reply\\reply.wav",0,0,1,CONCAT13(1,in_stack_fffffff9),&DAT_00002710);
 return;
}

/* @@ 0xFFF68757 sub_FFF68757 | 129B | ghidra | callers(1): sub_FFF64DFE */
void sub_FFF68757(void)
{
 int iVar1;
 if (((DAT_00011a24 != '\x04') && (DAT_00011a24 != '\x03')) && (DAT_00011c44._0_1_ != '\0')) {
  DAT_00011c44._0_1_ = '\0';
 }
 if (DAT_00011c44._0_1_ == '\x01') {
  iVar1 = sub_FFF645EF();
  if ((iVar1 < 1) && (DAT_00001ab8 == '\0')) {
   DAT_00011c44._0_1_ = 0;
   return;
  }
 }
 else if (DAT_00011c44._0_1_ == '\x02') {
  if ((char)DAT_00011c44 == '\x01') {
   iVar1 = sub_FFF645EF();
   if (iVar1 < 1) {
    sub_FFF68738();
    DAT_00011c44._1_1_ = 0;
    return;
   }
  }
  else {
   if ((DAT_00001ad0 & 0x80) != 0) {
    DAT_00011c44._0_1_ = 0;
    return;
   }
   if ((DAT_00001ab9 == '\0') || (iVar1 = sub_FFF677F8(), iVar1 != 0)) {
    DAT_00011c44._0_1_ = '\x01';
   }
  }
 }
 return;
}

/* @@ 0xFFF687D8 sub_FFF687D8 | 70B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF687D8(void)
{
 undefined1 *puVar1;
 undefined1 *puVar2;
 int iVar3;
 DAT_00011c47 = 0;
 DAT_00011c46 = 0;
 DAT_00011c48 = 0;
 DAT_00011c56 = 0;
 DAT_00011c49 = 0;
 puVar2 = &DAT_0000d5f8;
 puVar1 = &DAT_00011c4f;
 for (iVar3 = 7; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = puVar2 + 1;
 }
 DAT_000036fc = 0;
 sub_FFF68BB4();
 return;
}

/* @@ 0xFFF6881E sub_FFF6881E | 9B | ghidra | callers(2): sub_FFF26F4D, sub_FFF68976 */
undefined1 sub_FFF6881E(void)
{
 return DAT_00011c47;
}

/* @@ 0xFFF68827 sub_FFF68827 | 9B | ghidra | callers(1): sub_FFF41339 */
undefined1 sub_FFF68827(void)
{
 return DAT_00011c49;
}

/* @@ 0xFFF68830 sub_FFF68830 | 14B | ghidra | callers(5): sub_FFF1268F, sub_FFF14307, sub_FFF1E125, sub_FFF368DF, sub_FFF41339 */
bool sub_FFF68830(void)
{
 return DAT_00011c48 != '\0';
}

/* @@ 0xFFF6883E sub_FFF6883E | 18B | ghidra | callers(1): sub_FFF68B7F */
char sub_FFF6883E(void)
{
 return "LSB   USB   CW    CW-R  RTTY  RTTY-RAM    FM    DV    WFM   "[DAT_00011c48 + 0x3c];
}

/* @@ 0xFFF68850 sub_FFF68850 | 18B | ghidra | callers(3): sub_FFF24D59, sub_FFF2652E, sub_FFF26F4D */
undefined1 sub_FFF68850(void)
{
 return *(undefined1 *)((int)&PTR_DAT_fff9cfb8 + (uint)DAT_00011c48);
}

/* @@ 0xFFF68862 sub_FFF68862 | 148B | ghidra | callers(4): sub_FFF22E84, sub_FFF22E93, sub_FFF22E9C, sub_FFF22EAE */
undefined4 sub_FFF68862(byte param_1)
{
 char cVar2;
 undefined1 *puVar1;
 undefined1 *puVar3;
 int iVar4;
 DAT_00011c47 = 0;
 DAT_00011c46 = param_1;
 if ((((DAT_0000c2c0 != '\0') || (cVar2 = sub_FFF435AA(), cVar2 != '\0')) ||
   (DAT_0000da87 == '\x02')) ||
  (((DAT_0000e9e6 & 0x80) != 0 || ((&DAT_00011c4a)[DAT_00011c46] != '\0')))) {
  return 2;
 }
 DAT_00003712 = 0;
 DAT_00011c48 = 1;
 DAT_00011c56 = 1;
 puVar3 = &DAT_0000d5f8;
 puVar1 = &DAT_00011c4f;
 for (iVar4 = 7; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = *puVar3;
  puVar1 = puVar1 + 1;
  puVar3 = puVar3 + 1;
 }
 return 1;
}

/* @@ 0xFFF68875 sub_FFF68875 | 129B | ghidra | callers(0):  */
undefined4 sub_FFF68875(byte param_1)
{
 char cVar2;
 undefined1 *puVar1;
 undefined1 *puVar3;
 int iVar4;
 DAT_00011c47 = 1;
 DAT_00011c46 = param_1;
 if ((((DAT_0000c2c0 != '\0') || (cVar2 = sub_FFF435AA(), cVar2 != '\0')) ||
   (DAT_0000da87 == '\x02')) ||
  (((DAT_0000e9e6 & 0x80) != 0 || ((&DAT_00011c4a)[DAT_00011c46] != '\0')))) {
  return 2;
 }
 DAT_00003712 = 0;
 DAT_00011c48 = 1;
 DAT_00011c56 = 1;
 puVar3 = &DAT_0000d5f8;
 puVar1 = &DAT_00011c4f;
 for (iVar4 = 7; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = *puVar3;
  puVar1 = puVar1 + 1;
  puVar3 = puVar3 + 1;
 }
 return 1;
}

/* @@ 0xFFF688F6 sub_FFF688F6 | 37B | ghidra | callers(25): sub_FFF14307, sub_FFF1CD23, sub_FFF21A70, sub_FFF222FA, sub_FFF2237E */
void sub_FFF688F6(void)
{
 if (DAT_00011c48 != '\0') {
  DAT_00011c48 = '\0';
  DAT_00011c49 = 0;
  sub_FFF661B5();
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
 }
 return;
}

/* @@ 0xFFF6891B sub_FFF6891B | 46B | ghidra | callers(1): sub_FFF372A8 */
void sub_FFF6891B(void)
{
 if (DAT_00011c48 != '\0') {
  if (DAT_00011c49 == '\0') {
   sub_FFF688F6();
  }
  else {
   DAT_00011c47 = 0;
  }
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
 }
 return;
}

/* @@ 0xFFF68949 sub_FFF68949 | 45B | ghidra | callers(1): sub_FFF68976 | strings: C:\IC-7100\VoiceTx\voicetx1.wav */
undefined4 sub_FFF68949(void)
{
 undefined3 in_stack_fffffff9;
 sub_FFF65FF8("C:\\IC-7100\\VoiceTx\\voicetx1.wav" + (uint)DAT_00011c46 * 0x20,0,0,1,
       CONCAT13(1,in_stack_fffffff9),&DAT_00015f90);
 return 0;
}

/* @@ 0xFFF68976 sub_FFF68976 | 521B | ghidra | callers(1): sub_FFF64DFE */
void sub_FFF68976(void)
{
 int iVar1;
 bool bVar2;
 char cVar3;
 if (DAT_00011c48 != '\0') {
  if ((DAT_00011a24 != '\x04') && (DAT_00011a24 != '\x03')) {
   sub_FFF688F6();
   sub_FFF6593C(0);
  }
  iVar1 = sub_FFF0E697();
  if ((iVar1 == 1) ||
   (((((DAT_00011c50 & 0xf) != (DAT_0000d5f9 & 0xf) ||
     (((DAT_00011c51 & 0x80) != 0) != ((DAT_0000d5fa & 0x80) != 0))) &&
    (iVar1 = sub_FFF36DD6(), iVar1 == 0)) || (bVar2 = sub_FFF1860C(), !bVar2)))) {
   sub_FFF688F6();
  }
 }
 sub_FFF68BD7();
 if (DAT_00011c48 == '\x01') {
  bVar2 = sub_FFF68C74((uint)DAT_00011c46);
  if (!bVar2) {
   DAT_00011c48 = 2;
   return;
  }
LAB_fff68b71:
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
  DAT_00011c48 = 0;
  return;
 }
 if (DAT_00011c48 == '\x02') {
  if (DAT_00001ab8 == '\0') {
   sub_FFF68949();
   DAT_00011c48 = 3;
   return;
  }
  return;
 }
 if (DAT_00011c48 != '\x03') {
  if (DAT_00011c48 == '\b') {
   if (DAT_00003712 < 6000) {
    cVar3 = sub_FFF34F69();
    if (cVar3 != '\0') {
     DAT_000036fc = 500;
    }
    if (DAT_000036fc != 0) {
     return;
    }
    if (DAT_000036fa == 0) {
     DAT_00011c48 = 2;
     return;
    }
    return;
   }
  }
  else {
   if (DAT_00011c48 == '\x04') {
    if ((DAT_0000d5a8 & 0x80) == 0) {
     return;
    }
    DAT_00011c48 = 5;
    return;
   }
   if (DAT_00011c48 == '\x05') {
    if (DAT_00001ab9 != '\0') {
     return;
    }
    DAT_00011c49 = 0;
    cVar3 = sub_FFF6881E();
    if (cVar3 == '\x01') {
     DAT_00011c48 = 6;
     return;
    }
   }
   else {
    if (DAT_00011c48 == '\x06') {
     if ((DAT_0000d5a8 & 0x80) == 0) {
      DAT_00011c48 = 7;
      return;
     }
     return;
    }
    if (DAT_00011c48 != '\a') {
     return;
    }
    DAT_00011c56 = '\0';
    if (((DAT_00011c47 == '\x01') && (DAT_00003712 < 6000)) &&
     (bVar2 = sub_FFF68C74((uint)DAT_00011c46), !bVar2)) {
     DAT_00011c48 = 8;
     DAT_000036fa = (short)((DAT_0000c3f6 + 1) * 1000 >> 2);
     return;
    }
   }
  }
  goto LAB_fff68b71;
 }
 if ((DAT_00001ad0 & 0x80) == 0) {
  if (DAT_00001ab9 != '\0') {
   if ((DAT_00011ad8 & 0x80) != 0) {
    DAT_00011c48 = '\x04';
   }
   goto LAB_fff68a72;
  }
 }
 else {
  (&DAT_00011c4a)[DAT_00011c46] = 2;
 }
 sub_FFF688F6();
LAB_fff68a72:
 if (DAT_00011c48 != '\x04') {
  return;
 }
 if ((DAT_00011c56 == '\0') && (cVar3 = sub_FFF34F69(), cVar3 != '\0')) {
  DAT_00011c48 = 7;
  return;
 }
 DAT_00011c49 = 1;
 return;
}

/* @@ 0xFFF68B7F sub_FFF68B7F | 53B | ghidra | callers(1): sub_FFF64DFE */
void sub_FFF68B7F(void)
{
 char cVar1;
 cVar1 = sub_FFF6883E();
 if ((cVar1 == '\0') || ((DAT_0000da7a & 0xfd33) == 0)) {
  return;
 }
 sub_FFF688F6();
 return;
}

/* @@ 0xFFF68BB4 sub_FFF68BB4 | 33B | ghidra | callers(3): sub_FFF687D8, sub_FFF68BD5, sub_FFF68BD7 */
void sub_FFF68BB4(void)
{
 int iVar1;
 undefined1 *puVar2;
 DAT_00011c4e = DAT_00011c4e & 0x9f | 0x80;
 iVar1 = 4;
 puVar2 = &DAT_00011c4a;
 do {
  *puVar2 = 3;
  iVar1 = iVar1 + -1;
  puVar2 = puVar2 + 1;
 } while (iVar1 != 0);
 return;
}

/* @@ 0xFFF68BD5 sub_FFF68BD5 | 2B | ghidra | callers(4): sub_FFF6386A, sub_FFF67337, sub_FFF6A016, sub_FFF6A2BA */
void sub_FFF68BD5(void)
{
 sub_FFF68BB4();
 return;
}

/* @@ 0xFFF68BD7 sub_FFF68BD7 | 157B | ghidra | callers(1): sub_FFF68976 */
void sub_FFF68BD7(void)
{
 char cVar1;
 byte bVar2;
 int iVar3;
 undefined1 *puVar4;
 char *pcVar5;
 if ((((DAT_00011a24 == '\x04') || (DAT_00011a24 == '\x03')) && (DAT_00011a26 == '\0')) &&
  (iVar3 = sub_FFF63129(), iVar3 != 6)) {
  bVar2 = DAT_00011c4e;
  if ((((DAT_00011c4e & 0x80) != 0) && (bVar2 = DAT_00011c4e & 0x7f, (DAT_00011c4e & 0x20) == 0))
   && ((DAT_00011c4e & 0x40) == 0)) {
   DAT_00011c4e = bVar2 | 0x40;
   iVar3 = 4;
   puVar4 = &DAT_00011c4a;
   do {
    *puVar4 = 3;
    iVar3 = iVar3 + -1;
    puVar4 = puVar4 + 1;
    bVar2 = DAT_00011c4e;
   } while (iVar3 != 0);
  }
  DAT_00011c4e = bVar2;
  if ((DAT_00011c4e & 0x40) != 0) {
   iVar3 = 4;
   puVar4 = &DAT_00011c4a;
   pcVar5 = &DAT_000017a8;
   do {
    cVar1 = *pcVar5;
    if ((cVar1 == '\x01') || (cVar1 == '\x02')) {
     *puVar4 = 0;
    }
    else if (cVar1 == '\x03') {
     *puVar4 = 2;
    }
    else {
     *puVar4 = 1;
    }
    puVar4 = puVar4 + 1;
    pcVar5 = pcVar5 + 0x18;
    iVar3 = iVar3 + -1;
   } while (iVar3 != 0);
   DAT_00011c4e = DAT_00011c4e & 0xbf | 0x20;
   return;
  }
 }
 else if (((DAT_00011c4e & 0x20) != 0) || ((DAT_00011c4e & 0x40) != 0)) {
  sub_FFF68BB4();
  return;
 }
 return;
}

/* @@ 0xFFF68C74 sub_FFF68C74 | 17B | ghidra | callers(2): sub_FFF22E6C, sub_FFF68976 */
bool sub_FFF68C74(uint param_1)
{
 return (&DAT_00011c4a)[param_1 & 0xff] != '\0';
}

/* @@ 0xFFF68C85 sub_FFF68C85 | 47B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF68C85(void)
{
 DAT_00011c58 = 0;
 DAT_000022cb = DAT_000022cb & 0x3f;
 DAT_00011cb8 = 0;
 DAT_0000255c = DAT_0000255c & 0x7f;
 DAT_000022fc = DAT_000022fc & 0x7f;
 DAT_00011cb7 = 0;
 return;
}

/* @@ 0xFFF68CB4 sub_FFF68CB4 | 22B | ghidra | callers(6): sub_FFF0BBB4, sub_FFF0F487, sub_FFF1E125, sub_FFF21A70, sub_FFF4184B */
bool sub_FFF68CB4(void)
{
 return ((&DAT_fff9cfc1)[DAT_00011c58] & 0x80) != 0;
}

/* @@ 0xFFF68CCA sub_FFF68CCA | 22B | ghidra | callers(7): sub_FFF0BBB4, sub_FFF0C852, sub_FFF243AA, sub_FFF244AA, sub_FFF24545 */
bool sub_FFF68CCA(void)
{
 return ((&DAT_fff9cfc1)[DAT_00011c58] & 0x40) != 0;
}

/* @@ 0xFFF68CE0 sub_FFF68CE0 | 293B | ghidra | callers(2): sub_FFF69D19, sub_FFF6A2BA */
int sub_FFF68CE0(void)
{
 int in_R1;
 int iVar1;
 char cVar4;
 bool bVar5;
 uint uVar2;
 undefined4 uVar3;
 uint uVar6;
 uint uVar7;
 if (DAT_00011c58 != '\0') {
  return in_R1;
 }
 if ((DAT_000022cb & 0x40) != 0) {
  if ((DAT_000022cb & 0x80) == 0) {
   DAT_000022cb = DAT_000022cb & 0xbf;
  }
  else {
   bVar5 = sub_FFF5CFC9();
   if (bVar5 == 0) {
    in_R1 = 0;
   }
   else {
    DAT_000022cb = DAT_000022cb & 0xbf;
    in_R1 = sub_FFF5DF3C((uint)bVar5);
    DAT_000022cb = DAT_000022cb & 0x7f;
    DAT_00011c58 = ';';
   }
  }
 }
 if (((DAT_0000c0d9 == 0x35) && ((DAT_000022fc & 0x80) == 0)) && (DAT_00011a26 == '\0')) {
  iVar1 = sub_FFF63129();
  if (iVar1 == 6) {
   in_R1 = 6;
  }
  else {
   cVar4 = sub_FFF6B778();
   in_R1 = (int)cVar4;
   if (in_R1 < 4) {
    bVar5 = sub_FFF5CFC9();
    if (bVar5) {
     uVar7 = 0xff;
     if (DAT_00002110 < 1) {
      sub_FFF6B793(1);
     }
     else {
      uVar6 = 0;
      while (((&DAT_00002390)[uVar6 * 0x94] & 0x80) != 0) {
       if ((DAT_000022fc & 0x40) == 0) {
        uVar6 = uVar6 - 1;
       }
       else {
        uVar6 = uVar6 + 1;
       }
       uVar6 = uVar6 & 0xff;
       if (uVar6 == 0xff) {
        uVar6 = 3;
       }
       else if ((3 < uVar6) || (uVar6 == 0)) goto LAB_fff68da7;
      }
      uVar7 = uVar6;
     }
LAB_fff68da7:
     if (uVar7 < 4) {
      uVar6 = (uint)DAT_0000228a * 4 + uVar7 & 0xffff;
      uVar2 = sub_FFF6B617();
      if ((int)uVar6 < (int)uVar2) {
       DAT_000022fd = (undefined1)uVar7;
       uVar3 = sub_FFF5DEBD(&DAT_00001360 + uVar7 * 0x30,&DAT_00002300 + uVar7 * 0x94,
                 *(undefined4 *)(uVar6 * 8 + 0x7000fa0));
       DAT_00011c58 = 0x17;
       return uVar3;
      }
      (&DAT_00002390)[uVar7 * 0x94] = (&DAT_00002390)[uVar7 * 0x94] | 0x80;
     }
     in_R1 = sub_FFF5CFDB();
    }
    else {
     in_R1 = 0;
    }
   }
  }
 }
 return in_R1;
}

/* @@ 0xFFF68E05 sub_FFF68E05 | 309B | ghidra | callers(1): sub_FFF6A2BA */
char sub_FFF68E05(char param_1)
{
 int iVar1;
 char cVar2;
 undefined1 auStack_10 [4];
 DAT_00011c58 = param_1;
 if (param_1 == '\0') {
  if ((DAT_00011a24 != '\x03') && (DAT_00011a24 != '\x04')) {
   return '\0';
  }
  if (DAT_0000dae6 != '\0') {
   return '\0';
  }
  if (DAT_0000c0d9 == 0x76) {
   sub_FFF6BAF9();
   return DAT_00011c58;
  }
  return '\0';
 }
 if (param_1 != '\x1d') {
  return param_1;
 }
 if (((DAT_00011a24 != '\x03') && (DAT_00011a24 != '\x04')) || (DAT_00011ad0 == '\x01')) {
  DAT_00002558 = DAT_00002558 | 0x80;
 }
 if ((DAT_00002558 & 0x40) == 0) {
  if ((DAT_0000dae6 == '\0') && (DAT_0000c0d9 == 0x76)) {
   if (0x31 < DAT_0000da6b) {
    if ((DAT_00002558 & 0x80) != 0) {
     DAT_00011c58 = '\0';
     sub_FFF6BAF9();
    }
    DAT_0000da6b = 0;
   }
  }
  else {
   DAT_00011c58 = '\0';
  }
 }
 else {
  iVar1 = sub_FFF5E27D(auStack_10);
  if (iVar1 == 0) {
   DAT_00002550 = DAT_00001420;
   DAT_00002554 = DAT_00001424;
   DAT_0000d5ab = DAT_0000d5ab | 0x10;
  }
  else {
   if (iVar1 != -1) goto LAB_fff68f0d;
   if ((DAT_00011a24 == '\x03') || (DAT_00011a24 == '\x04')) {
    DAT_0000da6b = 0x32;
   }
  }
  DAT_00002558 = DAT_00002558 & 0xbf;
  sub_FFF5CFDB();
 }
LAB_fff68f0d:
 if (((DAT_00011a24 != '\x03') && (DAT_00011a24 != '\x04')) &&
  (cVar2 = sub_FFF5CFE5(), cVar2 == '\0')) {
  DAT_00002550 = 0;
  DAT_00002554 = 0;
  DAT_00011c58 = '\0';
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
 }
 return DAT_00011c58;
}

/* @@ 0xFFF68F3A sub_FFF68F3A | 55B | ghidra | callers(0):  */
undefined4 sub_FFF68F3A(undefined1 *param_1)
{
 if (DAT_0000c0d9 == 0xd0) {
  sub_FFF3BF6F();
 }
 DAT_00011c58 = 0x25;
 DAT_00008ac6 = 1;
 *param_1 = 1;
 sub_FFF11025(0x58,0);
 return 4;
}

/* @@ 0xFFF68F71 sub_FFF68F71 | 14B | ghidra | callers(0):  */
undefined4 sub_FFF68F71(undefined1 *param_1)
{
 DAT_00008ac6 = 0;
 *param_1 = *param_1;
 return 2;
}

/* @@ 0xFFF68F7F sub_FFF68F7F | 55B | ghidra | callers(0):  */
undefined4 sub_FFF68F7F(undefined1 *param_1)
{
 if (DAT_0000c0d9 == 0xd0) {
  sub_FFF3BF6F();
 }
 DAT_00011c58 = 0x25;
 DAT_00008ac6 = 1;
 *param_1 = 1;
 sub_FFF11025(0x58,0);
 return 4;
}

/* @@ 0xFFF68FB6 sub_FFF68FB6 | 55B | ghidra | callers(0):  */
undefined4 sub_FFF68FB6(undefined1 *param_1)
{
 if (DAT_0000c0d9 == 0xd0) {
  sub_FFF3BF6F();
 }
 DAT_00011c58 = 0x25;
 DAT_00008ac6 = 1;
 *param_1 = 1;
 sub_FFF11025(0x58,0);
 return 4;
}

/* @@ 0xFFF68FED sub_FFF68FED | 19B | ghidra | callers(0):  */
void sub_FFF68FED(void)
{
 DAT_00011c57 = 1;
 DAT_00011c58 = 6;
 return;
}

/* @@ 0xFFF69000 sub_FFF69000 | 25B | ghidra | callers(0):  */
undefined4 sub_FFF69000(undefined1 *param_1)
{
 DAT_00008ac6 = 1;
 *param_1 = 1;
 sub_FFF11030(sub_FFF68FED);
 return 5;
}

/* @@ 0xFFF69019 sub_FFF69019 | 78B | ghidra | callers(0):  */
void sub_FFF69019(void)
{
 undefined1 *puVar1;
 uint uVar2;
 int iVar3;
 undefined1 *puVar4;
 DAT_00011c57 = 0;
 iVar3 = (DAT_00003420 & 3) * 0x30;
 puVar4 = &DAT_00001360 + iVar3;
 puVar1 = &DAT_00011c59;
 for (uVar2 = (uint)(byte)(&DAT_00001374)[iVar3]; uVar2 != 0; uVar2 = uVar2 - 1) {
  *puVar1 = *puVar4;
  puVar1 = puVar1 + 1;
  puVar4 = puVar4 + 1;
 }
 (&DAT_00011c59)[(byte)(&DAT_00001374)[iVar3]] = 0;
 DAT_00011c58 = 10;
 DAT_00002c30 = 0;
 return;
}

/* @@ 0xFFF69067 sub_FFF69067 | 25B | ghidra | callers(0):  */
undefined4 sub_FFF69067(undefined1 *param_1)
{
 DAT_00008ac6 = 1;
 *param_1 = 1;
 sub_FFF11030(sub_FFF69019);
 return 5;
}

/* @@ 0xFFF69080 sub_FFF69080 | 351B | ghidra | callers(1): sub_FFF6A2BA | strings: C:\IC-7100\Setting */
char sub_FFF69080(char param_1)
{
 bool bVar3;
 int iVar1;
 char *pcVar2;
 byte bVar4;
 char *pcVar5;
 code *pcVar6;
 char *pcVar7;
 char local_10 [4];
 DAT_00011c58 = param_1;
 if (param_1 == '\n') {
  bVar3 = sub_FFF5CFC9();
  if (bVar3 == 0) {
   return DAT_00011c58;
  }
  sub_FFF5E085((uint)bVar3);
  DAT_00011c58 = 0xb;
  return '\v';
 }
 if (param_1 == '\v') {
  iVar1 = sub_FFF5E27D(local_10);
  if (iVar1 == 0) {
   if (DAT_00001420 < 0x23a) {
    DAT_00011c58 = '\0';
    if (DAT_0000c0d9 == 0xd0) {
     sub_FFF3BF6F();
    }
    sub_FFF10FAE(0x29,'\x01',0);
   }
   else {
    DAT_00011c58 = '&';
   }
  }
  else {
   if (iVar1 != -1) {
    return DAT_00011c58;
   }
   DAT_00011c58 = '\0';
   if (DAT_0000c0d9 == 0xd0) {
    sub_FFF3BF6F();
   }
   sub_FFF05BD0(2);
  }
 }
 else {
  if (param_1 == '&') {
   bVar3 = sub_FFF5CFC9();
   if (!bVar3) {
    return DAT_00011c58;
   }
   for (pcVar7 = &DAT_00011c59; *pcVar7 == ' '; pcVar7 = pcVar7 + 1) {
   }
   pcVar2 = &DAT_00011c83;
   pcVar5 = "C:\\IC-7100\\Setting";
   for (iVar1 = 0x12; iVar1 != 0; iVar1 = iVar1 + -1) {
    *pcVar2 = *pcVar5;
    pcVar2 = pcVar2 + 1;
    pcVar5 = pcVar5 + 1;
   }
   DAT_00011c95 = 0x5c;
   pcVar2 = &DAT_00011c96;
   for (iVar1 = 0x14; iVar1 != 0; iVar1 = iVar1 + -1) {
    *pcVar2 = *pcVar7;
    pcVar2 = pcVar2 + 1;
    pcVar7 = pcVar7 + 1;
   }
   sub_FFF5E0A5(&DAT_00011c83);
   DAT_00011c58 = 0xc;
   return '\f';
  }
  if (param_1 != '\f') {
   return param_1;
  }
  iVar1 = sub_FFF5E27D(local_10);
  if (iVar1 == 0) {
   sub_FFF10F6D(0x21,sub_FFF68F3A,sub_FFF68F71,0);
   DAT_00011c58 = '\0';
  }
  else {
   if (iVar1 != -1) {
    return DAT_00011c58;
   }
   DAT_00011c58 = '\0';
   if (local_10[0] == -5) {
    pcVar6 = sub_FFF68F7F;
    bVar4 = 0x1f;
   }
   else {
    if (local_10[0] != -8) goto LAB_fff691d6;
    pcVar6 = sub_FFF68FB6;
    bVar4 = 0x22;
   }
   sub_FFF10F6D(bVar4,pcVar6,sub_FFF68F71,0);
  }
 }
LAB_fff691d6:
 sub_FFF5CFDB();
 return DAT_00011c58;
}

/* @@ 0xFFF691DF sub_FFF691DF | 581B | ghidra | callers(1): sub_FFF6A2BA | strings: C:\IC-7100\Setting */
char sub_FFF691DF(char param_1)
{
 short sVar1;
 char cVar4;
 bool bVar5;
 int iVar2;
 undefined1 *puVar3;
 undefined1 *puVar6;
 undefined1 uVar9;
 int iVar7;
 uint uVar8;
 ushort uVar10;
 int iVar11;
 undefined2 in_stack_ffffffda;
 undefined1 auStack_18 [4];
 DAT_00011c58 = param_1;
 if (param_1 == '.') {
  cVar4 = sub_FFF65F84();
  if (cVar4 != '\0') {
   return DAT_00011c58;
  }
  bVar5 = sub_FFF5CFC9();
  if (bVar5) {
   sub_FFF5E8B9();
   sub_FFF5DC0C(2);
   DAT_00011c58 = 1;
   return '\x01';
  }
  return DAT_00011c58;
 }
 if (param_1 == '\x01') {
  iVar2 = sub_FFF5E27D(auStack_18);
  if (iVar2 == 0) {
   DAT_00011c58 = '\'';
   goto LAB_fff693dd;
  }
LAB_fff693e3:
  if (iVar2 != -1) {
   return DAT_00011c58;
  }
 }
 else {
  if (param_1 == '\'') {
   if ((DAT_00011a26 == '\0') && (iVar2 = sub_FFF63129(), iVar2 != 6)) {
    bVar5 = sub_FFF5CFC9();
    if (bVar5) {
     sub_FFF5DD10("C:\\IC-7100\\Setting",&DAT_00002560,&DAT_00002110,&DAT_00002114,
           CONCAT22(0x202,in_stack_ffffffda),(char *)0x0,0,0);
     DAT_00011c58 = 2;
     return '\x02';
    }
    return DAT_00011c58;
   }
   iVar2 = sub_FFF6B387();
   if (DAT_0000dae6 == '\0') {
    if (iVar2 == 2) {
     return DAT_00011c58;
    }
    if (iVar2 == 1) {
     return DAT_00011c58;
    }
   }
   DAT_00011c58 = 0;
   return '\0';
  }
  if (param_1 != '\x02') {
   if (param_1 == '(') {
    bVar5 = sub_FFF5CFC9();
    if (!bVar5) {
     return DAT_00011c58;
    }
    uVar9 = 4;
    if (DAT_0000c0d9 == 0x72) {
     uVar9 = 3;
    }
    sub_FFF5DE6D("C:\\IC-7100\\Setting",2,uVar9,DAT_0000228a,0);
    DAT_000022cb = DAT_000022cb | 0x80;
    DAT_00011c58 = 3;
    return '\x03';
   }
   if (param_1 != '\x03') {
    return param_1;
   }
   iVar2 = sub_FFF5E27D(auStack_18);
   sVar1 = DAT_0000c0d9;
   if (iVar2 == 0) {
    if ((DAT_0000c0d9 == 0x72) && (DAT_0000228a == 0)) {
     iVar11 = 3;
     iVar2 = 0x60;
     do {
      puVar6 = &DAT_00001360 + iVar2;
      puVar3 = &DAT_00001390 + iVar2;
      for (iVar7 = 0x30; iVar7 != 0; iVar7 = iVar7 + -1) {
       *puVar3 = *puVar6;
       puVar3 = puVar3 + 1;
       puVar6 = puVar6 + 1;
      }
      iVar2 = iVar2 + -0x30;
      iVar11 = iVar11 + -1;
     } while (iVar11 != 0);
     DAT_00001360 = 0x3c;
    }
    if ((sVar1 == 0x72) || (sVar1 == 0x73)) {
     puVar3 = &DAT_000022b6;
     for (iVar2 = 0x15; iVar2 != 0; iVar2 = iVar2 + -1) {
      *puVar3 = 0;
      puVar3 = puVar3 + 1;
     }
     iVar2 = (_DAT_00002288 >> 0x10 & 3) * 0x30;
     puVar6 = &DAT_00001360 + iVar2;
     puVar3 = &DAT_000022b6;
     for (uVar8 = (uint)(byte)(&DAT_00001374)[iVar2]; uVar8 != 0; uVar8 = uVar8 - 1) {
      *puVar3 = *puVar6;
      puVar3 = puVar3 + 1;
      puVar6 = puVar6 + 1;
     }
    }
    DAT_00011c58 = '\0';
    sub_FFF3B225();
    DAT_0000d5ab = DAT_0000d5ab | 0x10;
LAB_fff693dd:
    sub_FFF5CFDB();
    return DAT_00011c58;
   }
   goto LAB_fff693e3;
  }
  iVar2 = sub_FFF5E27D(auStack_18);
  if (iVar2 == 0) {
   if (DAT_0000c0d9 == 0x72) {
    DAT_00002110 = DAT_00002110 + 1;
   }
   if ((int)DAT_00002110 < 1) {
    _DAT_00002288 = 0;
   }
   else if ((int)DAT_00002110 <= (int)(_DAT_00002288 >> 0x10)) {
    uVar10 = (short)DAT_00002110 - 1;
    _DAT_00002288 = CONCAT22(uVar10,(short)((int)(uint)uVar10 >> 2));
   }
   DAT_00011c58 = '(';
   goto LAB_fff693dd;
  }
  if (iVar2 != -1) goto LAB_fff6941b;
 }
 if (DAT_0000c0d9 == 0x72) {
  DAT_00001360 = 0x3c;
 }
 DAT_00002110 = (uint)(DAT_0000c0d9 == 0x72);
 _DAT_00002288 = 0;
 DAT_00011c58 = '\0';
 sub_FFF5CFDB();
LAB_fff6941b:
 sub_FFF3B225();
 return DAT_00011c58;
}

/* @@ 0xFFF69424 sub_FFF69424 | 914B | ghidra | callers(1): sub_FFF6A2BA */
/* WARNING: Type propagation algorithm not settling */
char sub_FFF69424(char param_1)
{
 char cVar1;
 bool bVar8;
 int iVar2;
 undefined2 uVar5;
 char *pcVar3;
 ushort uVar6;
 undefined1 *puVar4;
 undefined2 uVar7;
 char *pcVar9;
 undefined1 *puVar10;
 uint uVar11;
 undefined2 *puVar12;
 char *pcVar13;
 undefined2 in_stack_ffffffde;
 undefined1 auStack_14 [4];
 DAT_00011c58 = param_1;
 if (param_1 == '/') {
  bVar8 = sub_FFF5CFC9();
  if (bVar8 == 0) {
   return DAT_00011c58;
  }
  sub_FFF5DF3C((uint)bVar8);
  DAT_000022cb = DAT_000022cb & 0x7f;
  DAT_00011c58 = 0x14;
  return '\x14';
 }
 if (param_1 == '\x14') {
  iVar2 = sub_FFF5E27D(auStack_14);
  if (iVar2 == 0) {
   if (DAT_0000c0d9 == 0x35) {
    DAT_000022f8 = '\x01';
    DAT_00011c58 = ')';
    goto LAB_fff69773;
   }
   iVar2 = sub_FFF650D7(&DAT_00011cb8);
   if (iVar2 == 0) {
    DAT_00011c58 = '<';
    goto LAB_fff69773;
   }
  }
  else {
   if (iVar2 != -1) {
    return DAT_00011c58;
   }
   DAT_00002110 = 0;
   _DAT_00002288 = 0;
  }
  DAT_00011c58 = '\0';
  goto LAB_fff69773;
 }
 if (param_1 == ')') {
  if ((DAT_00011a26 == '\0') && (iVar2 = sub_FFF63129(), iVar2 != 6)) {
   bVar8 = sub_FFF5CFC9();
   if (!bVar8) {
    return DAT_00011c58;
   }
   DAT_000022fc = DAT_000022fc & 0x7f;
   DAT_000022f6 = 0xffff;
   pcVar13 = (char *)0x0;
   iVar2 = sub_FFF6BA98(&DAT_000022a1);
   puVar12 = (undefined2 *)0x0;
   if (iVar2 == 0) {
    sub_FFF6B9AB('\x01');
    sub_FFF6B9D2(&DAT_000022a1,(char *)0x0);
    uVar5 = sub_FFF6B488();
    sub_FFF5EB40(uVar5,0);
   }
   else {
    pcVar13 = &DAT_000022e1;
    puVar12 = &DAT_000022f6;
   }
   pcVar3 = &DAT_00011cb8;
   pcVar9 = &DAT_00011c83;
   iVar2 = -1;
   do {
    if (iVar2 == 0) break;
    cVar1 = *pcVar9;
    pcVar9 = pcVar9 + 1;
    *pcVar3 = cVar1;
    pcVar3 = pcVar3 + 1;
    iVar2 = iVar2 + -1;
   } while (cVar1 != '\0');
   sub_FFF5E8B9();
   uVar6 = sub_FFF6B488();
   sub_FFF5DD10(&DAT_00011c83,&DAT_00002560,&DAT_00002110,&DAT_00002114,
         CONCAT22(0x102,in_stack_ffffffde),pcVar13,puVar12,
         *(undefined4 *)((uint)uVar6 * 8 + 0x7000000));
   DAT_00011c58 = 0x15;
   return '\x15';
  }
  iVar2 = sub_FFF6B387();
joined_r0xfff696c6:
  if (DAT_0000dae6 == '\0') {
   if (iVar2 == 2) {
    return DAT_00011c58;
   }
   if (iVar2 == 1) {
    return DAT_00011c58;
   }
  }
  DAT_00011c58 = 0;
  return '\0';
 }
 if (param_1 != '\x15') {
  if (param_1 != '*') {
   if (param_1 != '\x16') {
    return param_1;
   }
   iVar2 = sub_FFF5E27D(auStack_14);
   if (iVar2 == 0) {
    DAT_0000d5ab = DAT_0000d5ab | 0x10;
    puVar4 = &DAT_000022b6;
    for (iVar2 = 0x15; iVar2 != 0; iVar2 = iVar2 + -1) {
     *puVar4 = 0;
     puVar4 = puVar4 + 1;
    }
    iVar2 = (_DAT_00002288 >> 0x10 & 3) * 0x30;
    puVar10 = &DAT_00001360 + iVar2;
    puVar4 = &DAT_000022b6;
    for (uVar11 = (uint)(byte)(&DAT_00001374)[iVar2]; uVar11 != 0; uVar11 = uVar11 - 1) {
     *puVar4 = *puVar10;
     puVar4 = puVar4 + 1;
     puVar10 = puVar10 + 1;
    }
    uVar5 = sub_FFF6B488();
    uVar7 = sub_FFF6B630();
    sub_FFF5EB40(uVar5,uVar7);
    sub_FFF6B9D2(&DAT_000022a1,&DAT_000022b6);
    if (DAT_0000c0d9 == 0x36) {
     if (DAT_00002110 < 1) {
      sub_FFF6BC1D();
     }
     else {
      sub_FFF6BB9D(&DAT_0000228d,&DAT_000022a1,&DAT_000022b6);
      sub_FFF6BCCA();
     }
    }
    DAT_00011c58 = '\0';
    sub_FFF3B173();
    DAT_0000d5ab = DAT_0000d5ab | 0x10;
    goto LAB_fff69773;
   }
   if (iVar2 != -1) {
    return DAT_00011c58;
   }
   DAT_00002110 = (uint)(-1 < DAT_00002110) * DAT_00002110;
   _DAT_00002288 = 0;
   DAT_00011c58 = '\0';
   sub_FFF5CFDB();
   sub_FFF3BF6F();
LAB_fff697a0:
   sub_FFF10FAE(0x2d,'\x01',0);
   sub_FFF05BD0(2);
   return DAT_00011c58;
  }
  if ((DAT_00011a26 == '\0') && (iVar2 = sub_FFF63129(), iVar2 != 6)) {
   bVar8 = sub_FFF5CFC9();
   if (bVar8) {
    uVar6 = sub_FFF6B488();
    sub_FFF5DEEE(&DAT_00011c83,DAT_0000228a,*(undefined4 *)((uint)uVar6 * 8 + 0x7000000));
    DAT_000022cb = DAT_000022cb | 0x80;
    DAT_00011c58 = '\x16';
    sub_FFF6B793(0);
    DAT_000022fc = DAT_000022fc | 0x40;
    return DAT_00011c58;
   }
   return DAT_00011c58;
  }
  iVar2 = sub_FFF6B387();
  goto joined_r0xfff696c6;
 }
 iVar2 = sub_FFF5E27D(auStack_14);
 if (iVar2 != 0) {
  if (iVar2 != -1) {
   sub_FFF3B173();
   return DAT_00011c58;
  }
  DAT_00002110 = (uint)(-1 < DAT_00002110) * DAT_00002110;
  _DAT_00002288 = 0;
  DAT_00011c58 = 0;
  sub_FFF5CFDB();
  sub_FFF3BF6F();
  DAT_00011c58 = '-';
  goto LAB_fff697a0;
 }
 if (((int)(uint)DAT_000022f6 < DAT_00002110) && (DAT_000022f8 != '\0')) {
  DAT_00002288 = DAT_000022f6;
  uVar5 = (undefined2)((int)(uint)DAT_000022f6 >> 2);
LAB_fff69600:
  _DAT_00002288 = CONCAT22(DAT_00002288,uVar5);
 }
 else {
  iVar2 = sub_FFF6BA98(&DAT_000022a1);
  if (iVar2 != 0) {
   sub_FFF6B9AB('\x01');
  }
  if (DAT_00002110 < 1) {
   _DAT_00002288 = 0;
  }
  else if (DAT_00002110 <= (int)(_DAT_00002288 >> 0x10)) {
   DAT_00002288 = (short)DAT_00002110 - 1;
   uVar5 = (undefined2)((int)(uint)DAT_00002288 >> 2);
   goto LAB_fff69600;
  }
 }
 iVar2 = sub_FFF650D7(&DAT_00011c83);
 if (iVar2 == 1) {
  DAT_0000180c = DAT_00002110;
 }
 sub_FFF6B793(0);
 sub_FFF3B173();
 DAT_00011c58 = '*';
LAB_fff69773:
 sub_FFF5CFDB();
 return DAT_00011c58;
}

/* @@ 0xFFF697B6 sub_FFF697B6 | 517B | ghidra | callers(1): sub_FFF6A2BA | strings: C:\IC-7100\Voice */
char sub_FFF697B6(char param_1)
{
 char cVar2;
 bool bVar3;
 int iVar1;
 undefined2 uVar4;
 undefined2 in_stack_ffffffe6;
 undefined1 auStack_c [4];
 DAT_00011c58 = param_1;
 if (param_1 == '+') {
  cVar2 = sub_FFF65F84();
  if (cVar2 != '\0') {
   return DAT_00011c58;
  }
  bVar3 = sub_FFF5CFC9();
  if (bVar3) {
   sub_FFF5E8DA();
   sub_FFF5DC0C(3);
   DAT_00011c58 = 0x10;
   return '\x10';
  }
  return DAT_00011c58;
 }
 if (param_1 == '\x10') {
  iVar1 = sub_FFF5E27D(auStack_c);
  if (iVar1 == 0) {
   DAT_000022f8 = '\x01';
   DAT_00011c58 = ',';
   goto LAB_fff699b2;
  }
LAB_fff69962:
  if (iVar1 != -1) {
   return DAT_00011c58;
  }
  DAT_0000210c = 0;
 }
 else {
  if (param_1 == ',') {
   if ((DAT_00011a26 == '\0') && (iVar1 = sub_FFF63129(), iVar1 != 6)) {
    bVar3 = sub_FFF5CFC9();
    if (bVar3) {
     DAT_000022f6 = 0xffff;
     sub_FFF5DD10("C:\\IC-7100\\Voice",&DAT_0000210c,&DAT_00002564,&DAT_00002114,
           CONCAT22(0x101,in_stack_ffffffe6),&DAT_000022cc,&DAT_000022f6,0);
     DAT_00011c58 = 0x11;
     return '\x11';
    }
    return DAT_00011c58;
   }
   iVar1 = sub_FFF6B387();
   if (DAT_0000dae6 == '\0') {
    if (iVar1 == 2) {
     return DAT_00011c58;
    }
    if (iVar1 == 1) {
     return DAT_00011c58;
    }
   }
   DAT_00011c58 = 0;
   return '\0';
  }
  if (param_1 != '\x11') {
   if (param_1 == '-') {
    bVar3 = sub_FFF5CFC9();
    if (bVar3) {
     sub_FFF5DC2F("C:\\IC-7100\\Voice",DAT_00002286,0);
     DAT_000022cb = DAT_000022cb | 0x80;
     DAT_00011c58 = 0x12;
     return '\x12';
    }
    return DAT_00011c58;
   }
   if (param_1 != '\x12') {
    if (param_1 != '\x13') {
     return param_1;
    }
    iVar1 = sub_FFF5E27D(auStack_c);
    if (iVar1 == 0) {
     DAT_0000d5ab = DAT_0000d5ab | 0x10;
    }
    else if (iVar1 != -1) {
     return DAT_00011c58;
    }
    DAT_00011c58 = '\0';
    goto LAB_fff699b2;
   }
   iVar1 = sub_FFF5E27D(auStack_c);
   if (iVar1 == 0) {
    DAT_0000d5ab = DAT_0000d5ab | 0x10;
    DAT_00011c58 = '\0';
    sub_FFF3B13D();
    goto LAB_fff699b2;
   }
   goto LAB_fff69962;
  }
  iVar1 = sub_FFF5E27D(auStack_c);
  if (iVar1 == 0) {
   if ((int)(uint)DAT_000022f6 < DAT_0000210c) {
    if (DAT_000022f8 == '\0') goto LAB_fff69902;
    DAT_00002284 = DAT_000022f6;
    uVar4 = (undefined2)((int)(uint)DAT_000022f6 >> 2);
LAB_fff6991c:
    _DAT_00002284 = CONCAT22(DAT_00002284,uVar4);
   }
   else {
    if (DAT_000022f8 != '\0') {
     sub_FFF6B9AB('\0');
    }
LAB_fff69902:
    if (DAT_0000210c < 1) {
     _DAT_00002284 = 0;
    }
    else if (DAT_0000210c <= (int)(_DAT_00002284 >> 0x10)) {
     DAT_00002284 = (short)DAT_0000210c - 1;
     uVar4 = (undefined2)((int)(uint)DAT_00002284 >> 2);
     goto LAB_fff6991c;
    }
   }
   DAT_00001808 = DAT_0000210c;
   sub_FFF3B13D();
   DAT_00011c58 = '-';
LAB_fff699b2:
   sub_FFF5CFDB();
   return DAT_00011c58;
  }
  if (iVar1 != -1) goto LAB_fff69980;
  DAT_0000210c = (uint)(-1 < DAT_0000210c) * DAT_0000210c;
 }
 DAT_00011c58 = '\0';
 _DAT_00002284 = 0;
 sub_FFF5CFDB();
LAB_fff69980:
 sub_FFF3B13D();
 return DAT_00011c58;
}

/* @@ 0xFFF699BB sub_FFF699BB | 706B | ghidra | callers(1): sub_FFF6A2BA */
char sub_FFF699BB(char param_1)
{
 bool bVar4;
 uint uVar1;
 int iVar2;
 ushort uVar3;
 undefined1 uVar5;
 undefined4 uVar6;
 undefined4 uVar7;
 undefined1 auStack_14 [4];
 DAT_00011c58 = param_1;
 if (param_1 != '5') {
  if ((param_1 == '\x1e') && ((iVar2 = sub_FFF5E27D(auStack_14), iVar2 == 0 || (iVar2 == -1)))) {
   if ((DAT_0000c0d9 == 0x35) || (DAT_0000c0d9 == 0x36)) {
    sub_FFF6B945(&DAT_00011c83,0x32,&DAT_0000228d,&DAT_000022a1,(char *)0x0);
    DAT_000022f8 = 0;
    DAT_00011c58 = ')';
   }
   else if ((DAT_0000c0d9 == 0x72) || (DAT_0000c0d9 == 0x73)) {
    DAT_00011c58 = '\'';
   }
   else {
    DAT_00011c58 = '\0';
   }
   if (DAT_0000aefa == '\x05') {
    sub_FFF24F2D();
   }
   sub_FFF5CFDB();
  }
  goto LAB_fff699d4;
 }
 if ((DAT_00011a26 != '\0') || (iVar2 = sub_FFF63129(), iVar2 == 6)) {
  iVar2 = sub_FFF6B387();
  if ((DAT_0000dae6 != '\0') || ((iVar2 != 2 && (iVar2 != 1)))) {
   DAT_00011c58 = '\0';
  }
  goto LAB_fff699d4;
 }
 bVar4 = sub_FFF5CFC9();
 if (!bVar4) goto LAB_fff699d4;
 sub_FFF6B945(&DAT_00011c83,0x32,&DAT_0000228d,&DAT_000022a1,&DAT_000022b6);
 if ((DAT_0000c0d9 == 0x35) || (DAT_0000c0d9 == 0x36)) {
  uVar3 = sub_FFF6B630();
  uVar6 = *(undefined4 *)((uint)uVar3 * 8 + 0x7000fa0);
  uVar5 = 1;
LAB_fff69a88:
  sub_FFF5DF48(&DAT_00011c83,uVar6,uVar5);
 }
 else {
  if ((DAT_0000c0d9 != 0x72) && (DAT_0000c0d9 != 0x73)) {
   uVar5 = 0;
   uVar6 = 0;
   goto LAB_fff69a88;
  }
  uVar3 = sub_FFF6B630();
  uVar1 = (uint)uVar3;
  if (DAT_0000c0d9 == 0x72) {
   uVar1 = uVar1 - 1;
  }
  if ((uVar1 & 0xffff) < 100) {
   uVar6 = *(undefined4 *)((uVar1 & 0xffff) * 0x14 + 0x7003520);
   uVar5 = 2;
   goto LAB_fff69a88;
  }
 }
 DAT_00011c58 = '\x1e';
 iVar2 = sub_FFF6BAA2(&DAT_000022a1,&DAT_000022b6);
 if (iVar2 != 0) {
  sub_FFF6B9AB('\x01');
 }
 DAT_0000aefc = 10;
 sub_FFF24EDF(5,0);
LAB_fff699d4:
 if (DAT_00011c58 == '6') {
  if ((DAT_00011a26 == '\0') && (iVar2 = sub_FFF63129(), iVar2 != 6)) {
   uVar6 = 0;
   sub_FFF6B945(&DAT_00011c83,0x32,&DAT_0000228d,&DAT_000022a1,(char *)0x0);
   if (DAT_0000c0d9 == 0x35) {
    uVar7 = 0xfff69b90;
    uVar3 = sub_FFF6B488();
    uVar6 = *(undefined4 *)((uint)uVar3 * 8 + 0x7000000);
    uVar7 = CONCAT13(1,(int3)uVar7);
   }
   else {
    uVar7 = CONCAT13(2,(int3)uVar6);
    uVar6 = 0;
   }
   sub_FFF65780(&DAT_00011c83,uVar6,'\x01','\x01',uVar7);
   DAT_00011c58 = '\x1f';
   if ((DAT_0000c0d9 == 0x35) && (iVar2 = sub_FFF6BA98(&DAT_000022a1), iVar2 != 0)) {
    sub_FFF6B9AB('\x01');
   }
   DAT_0000aefc = 10;
   sub_FFF24EDF(5,0);
  }
  else {
   iVar2 = sub_FFF6B387();
   if ((DAT_0000dae6 != '\0') || ((iVar2 != 2 && (iVar2 != 1)))) {
    DAT_00011c58 = '\0';
   }
  }
 }
 else if ((DAT_00011c58 == '\x1f') && (iVar2 = sub_FFF6581B(), iVar2 != 1)) {
  if (DAT_0000c0d9 == 0x35) {
   sub_FFF6B945(&DAT_00011c83,0x32,&DAT_0000228d,&DAT_000022a1,(char *)0x0);
   DAT_0000d5ab = DAT_0000d5ab | 0x10;
   DAT_000022f8 = 0;
   DAT_00011c58 = ')';
  }
  else if ((DAT_0000c0d9 == 0x72) || (DAT_0000c0d9 == 0x73)) {
   DAT_0000d5ab = DAT_0000d5ab | 0x10;
   DAT_00011c58 = '\'';
  }
  else {
   DAT_00011c58 = '\0';
  }
  if (DAT_0000aefa == '\x05') {
   sub_FFF24F2D();
  }
 }
 return DAT_00011c58;
}

/* @@ 0xFFF69C7D sub_FFF69C7D | 37B | ghidra | callers(1): sub_FFF38F57 */
bool sub_FFF69C7D(void)
{
 bool bVar1;
 bVar1 = DAT_00011c58 == '\0';
 if (bVar1) {
  sub_FFF6BCC2();
  DAT_00011ad8 = DAT_00011ad8 & 0x7f;
  DAT_00011c58 = ':';
 }
 return !bVar1;
}

/* @@ 0xFFF69CA2 sub_FFF69CA2 | 119B | ghidra | callers(1): sub_FFF6A2BA */
char sub_FFF69CA2(char param_1)
{
 char cVar1;
 int iVar2;
 char *pcVar3;
 char *pcVar4;
 DAT_00011c58 = param_1;
 if ((param_1 == ':') && (iVar2 = sub_FFF661CF(), iVar2 != 0)) {
  pcVar3 = &DAT_0000228d;
  pcVar4 = &DAT_00008880;
  iVar2 = -1;
  do {
   if (iVar2 == 0) break;
   cVar1 = *pcVar4;
   pcVar4 = pcVar4 + 1;
   *pcVar3 = cVar1;
   pcVar3 = pcVar3 + 1;
   iVar2 = iVar2 + -1;
  } while (cVar1 != '\0');
  pcVar3 = &DAT_000022a1;
  pcVar4 = &DAT_00008894;
  iVar2 = -1;
  do {
   if (iVar2 == 0) break;
   cVar1 = *pcVar4;
   pcVar4 = pcVar4 + 1;
   *pcVar3 = cVar1;
   pcVar3 = pcVar3 + 1;
   iVar2 = iVar2 + -1;
  } while (cVar1 != '\0');
  pcVar3 = &DAT_000022b6;
  pcVar4 = &DAT_00001ad8;
  iVar2 = -1;
  do {
   if (iVar2 == 0) break;
   cVar1 = *pcVar4;
   pcVar4 = pcVar4 + 1;
   *pcVar3 = cVar1;
   pcVar3 = pcVar3 + 1;
   iVar2 = iVar2 + -1;
  } while (cVar1 != '\0');
  DAT_000088be = DAT_000088be + -1;
  DAT_00011c58 = '\0';
  DAT_00002288 = DAT_00001aee;
  DAT_0000228a = (undefined2)((int)(uint)DAT_00001aee >> 2);
  sub_FFF6B70A();
 }
 return DAT_00011c58;
}

/* @@ 0xFFF69D19 sub_FFF69D19 | 486B | ghidra | callers(1): sub_FFF6A2BA | strings: C:\IC-7100\Setting; C:\IC-7100\Voice */
char sub_FFF69D19(char param_1)
{
 int iVar1;
 undefined1 *puVar2;
 bool bVar3;
 undefined1 *puVar4;
 int iVar5;
 uint uVar6;
 undefined1 uVar7;
 int iVar8;
 undefined1 auStack_18 [4];
 DAT_00011c58 = param_1;
 if (param_1 == '\x17') {
  iVar1 = sub_FFF5E27D(auStack_18);
  if ((iVar1 != 0) && (iVar1 != -1)) goto LAB_fff69e3a;
  uVar6 = (uint)DAT_000022fd;
  if ((DAT_000022fc & 0x80) == 0) {
   (&DAT_00002390)[uVar6 * 0x94] = (&DAT_00002390)[uVar6 * 0x94] | 0x80;
   if (iVar1 == -1) {
    (&DAT_00002301)[uVar6 * 0x94] = 0;
   }
   DAT_0000d5ab = DAT_0000d5ab | 0x10;
  }
  else {
   sub_FFF6B778();
   sub_FFF6B793(0);
  }
  sub_FFF5CFDB();
  DAT_00011c58 = '\0';
 }
 else {
  if (param_1 == '\x04') {
   iVar1 = sub_FFF5E27D(auStack_18);
   if (iVar1 == 0) {
    if ((DAT_0000c0d9 == 0x72) && (DAT_0000228a == 0)) {
     iVar8 = 3;
     iVar1 = 0x60;
     do {
      puVar4 = &DAT_00001360 + iVar1;
      puVar2 = &DAT_00001390 + iVar1;
      for (iVar5 = 0x30; iVar5 != 0; iVar5 = iVar5 + -1) {
       *puVar2 = *puVar4;
       puVar2 = puVar2 + 1;
       puVar4 = puVar4 + 1;
      }
      iVar1 = iVar1 + -0x30;
      iVar8 = iVar8 + -1;
     } while (iVar8 != 0);
     DAT_00001360 = 0x3c;
    }
    DAT_0000d5ab = DAT_0000d5ab | 0x10;
    if ((DAT_000022fc & 0x80) == 0) {
     puVar2 = &DAT_000022b6;
     for (iVar1 = 0x15; iVar1 != 0; iVar1 = iVar1 + -1) {
      *puVar2 = 0;
      puVar2 = puVar2 + 1;
     }
     iVar1 = (DAT_00002288 & 3) * 0x30;
     puVar4 = &DAT_00001360 + iVar1;
     puVar2 = &DAT_000022b6;
     for (uVar6 = (uint)(byte)(&DAT_00001374)[iVar1]; uVar6 != 0; uVar6 = uVar6 - 1) {
      *puVar2 = *puVar4;
      puVar2 = puVar2 + 1;
      puVar4 = puVar4 + 1;
     }
     if (DAT_0000c0d9 == 0x35) {
      sub_FFF6B9D2(&DAT_000022a1,&DAT_000022b6);
     }
    }
    DAT_00011c58 = '\0';
    sub_FFF5CFDB();
    sub_FFF68CE0();
    DAT_0000d5ab = DAT_0000d5ab | 0x10;
   }
   else if (iVar1 == -1) {
    DAT_00011c58 = '\0';
    sub_FFF5CFDB();
   }
  }
LAB_fff69e3a:
  if (DAT_00011c58 != '\0') {
   return DAT_00011c58;
  }
 }
 if ((DAT_000022fc & 0x80) == 0) goto LAB_fff69ec0;
 if (DAT_0000c0d9 == 0x35) {
  bVar3 = sub_FFF5CFC9();
  if (!bVar3) goto LAB_fff69ec0;
  DAT_000022fc = DAT_000022fc & 0x7f;
  sub_FFF5DEEE(&DAT_00011c83,DAT_0000228a,0);
 }
 else {
  if ((DAT_0000c0d9 != 0x72) && (DAT_0000c0d9 != 0x73)) {
   DAT_000022fc = DAT_000022fc & 0x7f;
   goto LAB_fff69ec0;
  }
  bVar3 = sub_FFF5CFC9();
  if (!bVar3) goto LAB_fff69ec0;
  DAT_000022fc = DAT_000022fc & 0x7f;
  uVar7 = 4;
  if (DAT_0000c0d9 == 0x72) {
   uVar7 = 3;
  }
  sub_FFF5DE6D("C:\\IC-7100\\Setting",2,uVar7,DAT_0000228a,0);
 }
 DAT_000022cb = DAT_000022cb | 0x80;
 DAT_00011c58 = '\x04';
LAB_fff69ec0:
 if ((DAT_0000228c & 0x80) != 0) {
  if (DAT_0000c0d9 == 0x34) {
   bVar3 = sub_FFF5CFC9();
   if (bVar3) {
    DAT_0000228c = DAT_0000228c & 0x7f;
    sub_FFF5DC2F("C:\\IC-7100\\Voice",DAT_00002286,0);
    DAT_00011c58 = '\x13';
   }
  }
  else {
   DAT_0000228c = DAT_0000228c & 0x7f;
  }
 }
 return DAT_00011c58;
}

/* @@ 0xFFF69EFF sub_FFF69EFF | 215B | ghidra | callers(1): sub_FFF6A2BA */
char sub_FFF69EFF(char param_1)
{
 bool bVar2;
 int iVar1;
 byte bVar3;
 undefined1 auStack_8 [4];
 DAT_00011c58 = param_1;
 if (param_1 == '\x06') {
  bVar2 = sub_FFF5CFC9();
  if (bVar2 == 0) {
   return DAT_00011c58;
  }
  sub_FFF5E085((uint)bVar2);
  DAT_00011c58 = 7;
  return '\a';
 }
 if (param_1 == '\a') {
  iVar1 = sub_FFF5E27D(auStack_8);
  if (iVar1 != 0) {
   if (iVar1 == -1) {
    DAT_00011c58 = '\0';
    sub_FFF5CFDB();
    sub_FFF05BD0(2);
    return DAT_00011c58;
   }
   return DAT_00011c58;
  }
  if (0x239 < DAT_00001420) {
   DAT_00011c58 = '\b';
   goto LAB_fff69fcd;
  }
  bVar3 = 0x29;
LAB_fff69fc6:
  sub_FFF10FAE(bVar3,'\x01',0);
 }
 else {
  if (param_1 == '\b') {
   bVar2 = sub_FFF5CFC9();
   if (bVar2) {
    sub_FFF5E091(&DAT_00011c59);
    DAT_00011c58 = 9;
    return '\t';
   }
   return DAT_00011c58;
  }
  if (param_1 != '\t') {
   return param_1;
  }
  iVar1 = sub_FFF5E27D(auStack_8);
  if (iVar1 != 0) {
   if (iVar1 != -1) {
    return DAT_00011c58;
   }
   bVar3 = 0x27;
   goto LAB_fff69fc6;
  }
  sub_FFF3C0ED(0xd0);
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
 }
 DAT_00011c58 = '\0';
LAB_fff69fcd:
 sub_FFF5CFDB();
 return DAT_00011c58;
}

/* @@ 0xFFF69FD6 sub_FFF69FD6 | 64B | ghidra | callers(1): sub_FFF6A2BA */
char sub_FFF69FD6(char param_1)
{
 int iVar1;
 undefined1 auStack_8 [4];
 DAT_00011c58 = param_1;
 if ((param_1 == ';') && ((iVar1 = sub_FFF5E27D(auStack_8), iVar1 == 0 || (iVar1 == -1)))) {
  iVar1 = sub_FFF650D7(&DAT_00011cb8);
  if (iVar1 == 0) {
   DAT_00011c58 = '<';
  }
  else {
   DAT_00011c58 = '\0';
  }
  sub_FFF5CFDB();
 }
 return DAT_00011c58;
}

/* @@ 0xFFF6A016 sub_FFF6A016 | 239B | ghidra | callers(1): sub_FFF6A2BA | strings: C:\IC-7100\VoiceTx\voicetx1.wav */
char sub_FFF6A016(char param_1)
{
 bool bVar3;
 undefined1 uVar4;
 int iVar1;
 char *pcVar2;
 uint uVar5;
 undefined1 auStack_8 [4];
 DAT_00011c58 = param_1;
 if (param_1 == '!') {
  if ((DAT_0000c0d9 != 0x38) && (DAT_0000c0d9 != 0x3c)) {
   DAT_00011c58 = 0;
   return '\0';
  }
  bVar3 = sub_FFF5CFC9();
  if (!bVar3) {
   return DAT_00011c58;
  }
  uVar4 = 4;
  if (DAT_0000c0d9 == 0x38) {
   uVar4 = 6;
  }
  sub_FFF5DC0C(uVar4);
  DAT_00011c58 = 0x22;
  return '\"';
 }
 if (param_1 == '\"') {
  iVar1 = sub_FFF5E27D(auStack_8);
  if ((iVar1 == 0) || (iVar1 == -1)) {
   sub_FFF6BE08();
   DAT_00011c58 = '\0';
   sub_FFF5CFDB();
   return DAT_00011c58;
  }
  return DAT_00011c58;
 }
 if (param_1 != '#') {
  if (param_1 != '$') {
   return param_1;
  }
  iVar1 = sub_FFF5E27D(auStack_8);
  if ((iVar1 == 0) || (iVar1 == -1)) {
   DAT_00011c58 = '\0';
   sub_FFF5CFDB();
   sub_FFF68BD5();
   sub_FFF6BE08();
   return DAT_00011c58;
  }
  return DAT_00011c58;
 }
 bVar3 = sub_FFF5CFC9();
 if (!bVar3) {
  return DAT_00011c58;
 }
 if (DAT_0000c0d9 == 0x38) {
  uVar5 = (uint)DAT_00011c46;
 }
 else {
  if (DAT_0000c0d9 != 0x37) {
   pcVar2 = "C:\\IC-7100\\Reply\\reply.wav";
   goto LAB_fff6a0d7;
  }
  uVar5 = (uint)DAT_00003420;
 }
 pcVar2 = "C:\\IC-7100\\VoiceTx\\voicetx1.wav" + uVar5 * 0x20;
LAB_fff6a0d7:
 sub_FFF5DF48(pcVar2,0,0);
 DAT_00011c58 = 0x24;
 return '$';
}

/* @@ 0xFFF6A105 sub_FFF6A105 | 289B | ghidra | callers(1): sub_FFF6A2BA */
void sub_FFF6A105(void)
{
 int iVar1;
 char cVar3;
 ushort uVar2;
 if ((DAT_00011c58 == '\0') && (iVar1 = sub_FFF6B387(), iVar1 == 0)) {
  if (((DAT_0000c0d9 == 0x73) ||
    (((DAT_0000c0d9 == 0x72 || (DAT_0000c0d9 == 0x74)) || (DAT_0000c0d9 == 0x75)))) ||
   ((DAT_0000c0d9 == 0x76 || (DAT_0000c0d9 == 0xd0)))) {
   cVar3 = sub_FFF0E445();
   if (cVar3 != '\x01') {
LAB_fff6a15f:
    DAT_0000255c = DAT_0000255c | 0x80;
    DAT_0000255e = 0x71;
   }
  }
  else if (DAT_0000c0d9 == 0x71) {
   cVar3 = sub_FFF10EC0();
   if (((cVar3 == '+') || (cVar3 == 'V')) || (cVar3 == ',')) goto LAB_fff6a15f;
  }
  else if (((DAT_0000c0d9 == 0xe) || (DAT_0000c0d9 == 0xf)) ||
      ((DAT_0000c0d9 == 0x38 || ((DAT_0000c0d9 == 0x37 || (DAT_0000c0d9 == 0x39)))))) {
   DAT_0000255c = DAT_0000255c | 0x80;
   DAT_0000255e = 0xd;
  }
  else if ((DAT_0000c0d9 == 0x34) || ((DAT_0000c0d9 == 0x35 || (DAT_0000c0d9 == 0x36)))) {
   DAT_0000255c = DAT_0000255c | 0x80;
   DAT_0000255e = 0x33;
  }
  else if (DAT_0000c0d9 == 0x3c) {
   DAT_0000255c = DAT_0000255c | 0x80;
   DAT_0000255e = 0x32;
  }
 }
 if ((DAT_0000255c & 0x80) == 0) {
  return;
 }
 DAT_0000255c = DAT_0000255c & 0x7f;
 sub_FFF3C31E();
 if (DAT_0000255e == 0x71) {
  sub_FFF3C0ED(0x25);
  uVar2 = 0x71;
 }
 else if (DAT_0000255e == 0x33) {
  sub_FFF3C0ED(0x25);
  uVar2 = 0x33;
 }
 else if (DAT_0000255e == 0xd) {
  uVar2 = 0xd;
 }
 else {
  if (DAT_0000255e != 0x32) goto LAB_fff6a21f;
  uVar2 = 0x32;
 }
 sub_FFF3C0ED(uVar2);
LAB_fff6a21f:
 sub_FFF6593C(0);
 return;
}

/* @@ 0xFFF6A226 sub_FFF6A226 | 148B | ghidra | callers(1): sub_FFF6A2BA */
void sub_FFF6A226(void)
{
 char cVar1;
 char cVar2;
 byte bVar3;
 bool bVar4;
 cVar1 = sub_FFF10EC0();
 cVar2 = sub_FFF0C17D();
 if (cVar2 == '\x02') {
  if (DAT_00008ac3 != DAT_00008ac5) {
   DAT_00002c30 = 0;
  }
  DAT_00008ac5 = DAT_00008ac3;
  if (DAT_00008ac3 == '\0') {
   bVar3 = 0x57;
  }
  else {
   if (cVar1 != 'Y') {
    DAT_00008ac5 = DAT_00008ac3;
    return;
   }
   bVar3 = 0x59;
  }
 }
 else if (cVar2 == '\x03') {
  if (cVar1 != 'X') {
   return;
  }
  bVar3 = 0x58;
 }
 else if (cVar2 == '\x05') {
  bVar4 = sub_FFF0E44E();
  if (bVar4) {
   bVar3 = 0x24;
  }
  else {
   bVar3 = 0x25;
  }
 }
 else {
  if (cVar2 != '\x04') {
   return;
  }
  bVar4 = sub_FFF0E45D();
  if (bVar4) {
   bVar3 = 0x1e;
  }
  else {
   bVar3 = 0x1d;
  }
 }
 sub_FFF10FAE(bVar3,'\0',0);
 return;
}

