/* @@ 0xFFF4E774 sub_FFF4E774 | 204B | ghidra | callers(1): sub_FFF4EBC0 */
void sub_FFF4E774(void)
{
 byte bVar1;
 char cVar2;
 bVar1 = sub_FFF4DCA1();
 if ((DAT_0000da85 & 0x40) == 0) {
  DAT_0000e9e2 = DAT_0000e9e2 & 0xcf;
  sub_FFF4E840();
  return;
 }
 cVar2 = sub_FFF4382A('\x01');
 if (cVar2 == '\0') {
  if ((bVar1 == 8) && (DAT_0000d5b0 != '\0')) {
   if ((DAT_0000e9e3 & 1) != 0) {
    sub_FFF4E732('\0');
    sub_FFF4E753('\0');
    DAT_00003fca = 0x2ee;
    return;
   }
   if (((DAT_0000e9e3 & 4) == 0) && (DAT_00003fca < 0x272)) {
    sub_FFF4E732('\x01');
   }
   if (DAT_00003fca == 0) {
    sub_FFF4E732('\x01');
    sub_FFF4E753('\x01');
   }
   if ((DAT_0000e9e3 & 2) == 0) {
    return;
   }
   DAT_00003fca = 0x2ee;
   return;
  }
 }
 else if (bVar1 == 8) {
  return;
 }
 sub_FFF4E732('\0');
 if ((DAT_0000e9e3 & 2) == 0) {
  DAT_0000e9e3 = DAT_0000e9e3 & 0xfd;
  DAT_00003fca = 0x2ee;
  return;
 }
 if (DAT_00003fca == 0) {
  DAT_0000e9e3 = DAT_0000e9e3 & 0xfc;
  DAT_00003fca = 0x2ee;
  sub_FFF4DE08();
  return;
 }
 return;
}

/* @@ 0xFFF4E840 sub_FFF4E840 | 29B | ghidra | callers(3): sub_FFF35D9B, sub_FFF4E6B0, sub_FFF4E774 */
void sub_FFF4E840(void)
{
 sub_FFF4E732('\0');
 sub_FFF4E753('\0');
 DAT_0000e9e3 = DAT_0000e9e3 & 0xfe;
 DAT_00003fca = 0x2ee;
 return;
}

/* @@ 0xFFF4E85D sub_FFF4E85D | 146B | ghidra | callers(1): sub_FFF4EBC0 */
void sub_FFF4E85D(void)
{
 byte bVar2;
 uint uVar1;
 bool bVar3;
 bVar2 = sub_FFF4DCA1();
 if (bVar2 != 8) {
  DAT_0000e702 = DAT_0000e702 & 0x7f;
  return;
 }
 if ((DAT_0000d5a8 & 0x40) == 0) {
  if (((((DAT_0000e9e3 & 2) != 0) && ((DAT_0000e9e3 & 1) == 0)) && (DAT_0000c342 != '\0')) &&
   (uVar1 = sub_FFF4DE39(), uVar1 == 0)) goto LAB_fff4e8af;
 }
 else if (DAT_0000c33e == '\0') {
  if ((DAT_0000e9e3 & 1) == 0) goto LAB_fff4e8af;
 }
 else if (DAT_0000c33e == '\x02') {
LAB_fff4e8af:
  DAT_0000e702 = DAT_0000e702 | 0x80;
  goto LAB_fff4e8c0;
 }
 DAT_0000e702 = DAT_0000e702 & 0x7f;
LAB_fff4e8c0:
 bVar3 = (DAT_0000e702 & 0x80) != 0;
 if (bVar3 == ((DAT_0000d5ac & 8) != 0)) {
  return;
 }
 DAT_0000d5ab = DAT_0000d5ab | 0x40;
 if (bVar3) {
  DAT_0000d5ac = DAT_0000d5ac | 8;
 }
 else {
  DAT_0000d5ac = DAT_0000d5ac & 0xf7;
 }
 return;
}

/* @@ 0xFFF4E8EF sub_FFF4E8EF | 35B | ghidra | callers(2): sub_FFF4E912, sub_FFF4E93D */
undefined4 sub_FFF4E8EF(void)
{
 char cVar1;
 undefined4 uVar2;
 uVar2 = 0;
 if (((0x24 < DAT_0000c0d9) && (DAT_0000c0d9 != 0x77)) || (cVar1 = sub_FFF36ECD(), cVar1 == '\v'))
 {
  uVar2 = 1;
 }
 return uVar2;
}

/* @@ 0xFFF4E912 sub_FFF4E912 | 43B | ghidra | callers(1): sub_FFF4E93D */
undefined4 sub_FFF4E912(void)
{
 int iVar1;
 undefined4 uVar2;
 iVar1 = sub_FFF4E8EF();
 uVar2 = 0;
 if ((((iVar1 != 0) || (iVar1 = sub_FFF36DD6(), iVar1 != 0)) || ((DAT_0000c101 & 0x80) != 0)) ||
  (iVar1 = sub_FFF0E697(), iVar1 != 0)) {
  uVar2 = 1;
 }
 return uVar2;
}

/* @@ 0xFFF4E93D sub_FFF4E93D | 437B | ghidra | callers(1): sub_FFF4EBC0 */
void sub_FFF4E93D(void)
{
 int iVar1;
 char cVar2;
 byte bVar3;
 iVar1 = sub_FFF4DCB9();
 bVar3 = 0;
 if (((iVar1 == 0) || (iVar1 = sub_FFF4DD55(), iVar1 == 0)) || ((DAT_0000da85 & 0x10) == 0)) {
  DAT_0000e704 = '\0';
 }
 else if (DAT_0000e704 == '\0') {
  DAT_0000e704 = '\x01';
  if ((DAT_0000d5f9 & 0xf) == 8) {
   sub_FFF5354F();
  }
  if ((DAT_0000c32f != '\0') && ((DAT_00008d98 & 0x40) == 0)) {
   sub_FFF11A7B(2,(byte *)0x0);
  }
 }
 iVar1 = sub_FFF4DCB9();
 if (iVar1 == 0) {
  DAT_0000e706 = false;
 }
 else {
  if ((DAT_0000e706 == '\0') && ((DAT_0000da85 & 4) != 0)) {
   DAT_0000da12 = '\n';
  }
  iVar1 = sub_FFF4DD55();
  if (((iVar1 == 0) || ((DAT_0000da85 & 4) == 0)) || (DAT_0000da12 != '\0')) {
   sub_FFF4F2D1();
  }
  else {
   bVar3 = 1;
   sub_FFF4F2E6();
  }
  DAT_0000e706 = (DAT_0000da85 & 4) != 0;
 }
 sub_FFF4714D(bVar3);
 sub_FFF44E47(bVar3);
 iVar1 = sub_FFF4DCB9();
 if (((iVar1 == 0) || (iVar1 = sub_FFF4DD08(), iVar1 == 0)) || ((DAT_0000da85 & 0x10) == 0)) {
  DAT_0000e701 = DAT_0000e701 & 0x7f;
 }
 else {
  cVar2 = sub_FFF4DE97();
  if (cVar2 != '\0') {
   sub_FFF4DEA1('\0');
   sub_FFF4463C();
   sub_FFF6871C();
  }
  if ((DAT_0000e701 & 0x80) == 0) {
   sub_FFF44E36();
   DAT_0000e701 = DAT_0000e701 | 0x80;
  }
 }
 iVar1 = sub_FFF4DCB9();
 if (((iVar1 == 0) || (iVar1 = sub_FFF4E912(), iVar1 != 0)) ||
  ((DAT_0000e9c8 == '\x03' || ((DAT_0000d5b7 != '\0' || ((DAT_0000e9e0 & 0x10) != 0)))))) {
  if ((DAT_0000e9e1 & 0x80) == 0) {
   DAT_0000e9e1 = DAT_0000e9e1 | 0x80;
   sub_FFF445C9();
   sub_FFF4459C();
   iVar1 = sub_FFF4E8EF();
   if (iVar1 == 0) {
    sub_FFF464C3(0);
   }
   sub_FFF4A252();
  }
  if ((DAT_0000e9e1 & 0x40) != 0) {
   return;
  }
 }
 else {
  if ((DAT_0000e9e1 & 0x80) != 0) {
   DAT_0000e9e1 = DAT_0000e9e1 & 0x7f;
   sub_FFF4A252();
  }
  if ((DAT_0000e9e1 & 0x40) != 0) {
   bVar3 = sub_FFF4DCA1();
   if (bVar3 != 8) {
    return;
   }
   DAT_0000e9e1 = DAT_0000e9e1 & 0xbf;
   goto LAB_fff4eaeb;
  }
  bVar3 = sub_FFF4DCA1();
  if (bVar3 == 8) {
   return;
  }
 }
 DAT_0000e9e1 = DAT_0000e9e1 | 0x40;
LAB_fff4eaeb:
 sub_FFF445C9();
 return;
}

/* @@ 0xFFF4EAF2 sub_FFF4EAF2 | 57B | ghidra | callers(1): sub_FFF4EBC0 */
void sub_FFF4EAF2(void)
{
 uint uVar1;
 uint uVar2;
 char cVar3;
 char cVar4;
 uVar2 = (uint)DAT_0000e6e7;
 uVar1 = sub_FFF4DE39();
 if (uVar2 != uVar1) {
  uVar2 = sub_FFF4DE39();
  DAT_0000e6e7 = (byte)uVar2;
  sub_FFF44540();
 }
 cVar4 = DAT_0000e6e8;
 cVar3 = sub_FFF4DE82();
 if (cVar4 != cVar3) {
  DAT_0000e6e8 = sub_FFF4DE82();
  cVar4 = sub_FFF4EE84();
  if (cVar4 == '\x02') {
   sub_FFF44540();
  }
 }
 return;
}

/* @@ 0xFFF4EB2B sub_FFF4EB2B | 55B | ghidra | callers(1): sub_FFF4EBC0 */
void sub_FFF4EB2B(void)
{
 int iVar1;
 iVar1 = sub_FFF4DCB9();
 if ((iVar1 == 0) || ((DAT_0000d5a8 & 0x80) == 0)) {
  DAT_0000e705 = '\0';
 }
 else if (DAT_0000e705 == '\0') {
  DAT_0000e705 = 1;
  sub_FFF43BC1();
  sub_FFF44E36();
  sub_FFF43BAE();
  return;
 }
 return;
}

/* @@ 0xFFF4EB62 sub_FFF4EB62 | 94B | ghidra | callers(0):  */
void sub_FFF4EB62(void)
{
 undefined1 *puVar1;
 int iVar2;
 DAT_0000e701 = 0;
 DAT_0000e702 = 0;
 DAT_0000e700 = 0;
 DAT_0000e6ff = 0;
 DAT_0000e9e0 = DAT_0000e9e0 & 0x6f;
 DAT_0000e6e5 = 0xff;
 puVar1 = &DAT_0000e6e7;
 for (iVar2 = 0x18; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0xff;
  puVar1 = puVar1 + 1;
 }
 DAT_0000e704 = 0;
 DAT_0000e705 = 0;
 DAT_0000e706 = 0;
 return;
}

/* @@ 0xFFF4EBC0 sub_FFF4EBC0 | 301B | ghidra | callers(3): sub_FFF28C7C, sub_FFF28ED0, sub_FFF28FBC */
void sub_FFF4EBC0(void)
{
 byte bVar1;
 char cVar2;
 bool bVar3;
 bool bVar4;
 sub_FFF4E6B0();
 bVar4 = false;
 bVar1 = sub_FFF4DCA1();
 bVar3 = false;
 if ((bVar1 == 8) && (cVar2 = sub_FFF0C17D(), cVar2 == '\0')) {
  if ((DAT_0000c33e != '\x02') || ((DAT_0000d5a8 & 0x40) == 0)) {
   bVar4 = true;
  }
  bVar3 = DAT_0000aaf5 != '\0';
  if (bVar3) {
   DAT_0000e700 = DAT_0000e700 & 0xf0 | 0x44;
  }
  if (bVar3 == ((DAT_0000e700 & 0x40) != 0)) {
   if ((DAT_0000e700 & 0xf) < 4) {
    bVar3 = (DAT_0000e700 & 0x80) != 0;
    DAT_0000e700 = DAT_0000e700 & 0xf0 | (DAT_0000e700 & 0xf) + 1 & 0xf;
   }
  }
  else {
   if (bVar3) {
    DAT_0000e700 = DAT_0000e700 | 0x40;
   }
   else {
    DAT_0000e700 = DAT_0000e700 & 0xbf;
   }
   DAT_0000e700 = DAT_0000e700 & 0xf0;
  }
 }
 if (bVar3) {
  DAT_0000e700 = DAT_0000e700 | 0x80;
 }
 else {
  DAT_0000e700 = DAT_0000e700 & 0x7f;
 }
 bVar3 = (DAT_0000e9e0 & 0x80) != 0;
 if (bVar4) {
  if (!bVar3) {
   DAT_0000e9e0 = DAT_0000e9e0 | 0x80;
  }
 }
 else if (bVar3) {
  DAT_0000e9e0 = DAT_0000e9e0 & 0x7f;
 }
 if (((DAT_0000d5a8 & 0x80) == 0) &&
  (bVar4 = (DAT_0000e700 & 0x80) != 0, ((DAT_0000e9e0 & 0x10) != 0) != bVar4)) {
  if (bVar4) {
   DAT_0000e9e0 = DAT_0000e9e0 | 0x10;
  }
  else {
   DAT_0000e9e0 = DAT_0000e9e0 & 0xef;
  }
  DAT_0000e6e5 = DAT_0000e6e5 | 0x80;
 }
 bVar4 = false;
 if (((DAT_0000e9e0 & 0x10) != 0) || (DAT_0000d5b7 == '\x01')) {
  bVar4 = true;
 }
 if (bVar4 != ((DAT_0000e700 & 0x20) != 0)) {
  DAT_0000e6e6 = 1;
  if (bVar4 == false) {
   DAT_0000e700 = DAT_0000e700 & 0xdf;
  }
  else {
   DAT_0000e700 = DAT_0000e700 | 0x20;
  }
 }
 sub_FFF4ECED();
 sub_FFF4E93D();
 sub_FFF4EDBF();
 sub_FFF4ED2A();
 sub_FFF4ED9B();
 sub_FFF4EAF2();
 sub_FFF4F2FF();
 sub_FFF4EDE1();
 sub_FFF4EE03();
 sub_FFF4EB2B();
 sub_FFF4EE0F();
 sub_FFF4E774();
 sub_FFF4E85D();
 sub_FFF4877B();
 return;
}

/* @@ 0xFFF4ECED sub_FFF4ECED | 73B | ghidra | callers(1): sub_FFF4EBC0 */
void sub_FFF4ECED(void)
{
 bool bVar1;
 uint uVar2;
 uVar2 = 0;
 if ((((DAT_0000e9e0 & 0x80) != 0) && (bVar1 = sub_FFF4DCFA(), !bVar1)) &&
  ((DAT_0000d5b3 != '\0' || (DAT_0000d5b2 != '\0')))) {
  uVar2 = 1;
 }
 sub_FFF44E04((byte)uVar2);
 sub_FFF44557(uVar2);
 return;
}

/* @@ 0xFFF4ED2A sub_FFF4ED2A | 113B | ghidra | callers(1): sub_FFF4EBC0 */
void sub_FFF4ED2A(void)
{
 char *pcVar1;
 int iVar2;
 undefined *puVar3;
 undefined1 *puVar4;
 pcVar1 = sub_FFF4E04A();
 iVar2 = sub_FFF7B5FB(pcVar1,&DAT_0000e6f8,7);
 if (iVar2 == 0) {
  pcVar1 = sub_FFF4E082();
  iVar2 = sub_FFF7B5FB(pcVar1,&DAT_0000e6f1,7);
  if (iVar2 == 0) {
   pcVar1 = sub_FFF4E0BC();
   iVar2 = sub_FFF7B5FB(pcVar1,&DAT_0000e6ea,7);
   if (iVar2 == 0) {
    return;
   }
  }
 }
 puVar3 = sub_FFF4E04A();
 puVar4 = &DAT_0000e6f8;
 for (iVar2 = 7; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar4 = *puVar3;
  puVar4 = puVar4 + 1;
  puVar3 = puVar3 + 1;
 }
 puVar3 = sub_FFF4E082();
 puVar4 = &DAT_0000e6f1;
 for (iVar2 = 7; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar4 = *puVar3;
  puVar4 = puVar4 + 1;
  puVar3 = puVar3 + 1;
 }
 puVar3 = sub_FFF4E0BC();
 puVar4 = &DAT_0000e6ea;
 for (iVar2 = 7; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar4 = *puVar3;
  puVar4 = puVar4 + 1;
  puVar3 = puVar3 + 1;
 }
 sub_FFF43B83();
 return;
}

/* @@ 0xFFF4ED9B sub_FFF4ED9B | 36B | ghidra | callers(1): sub_FFF4EBC0 */
void sub_FFF4ED9B(void)
{
 char cVar1;
 if ((DAT_0000e6e5 & 0x80) != 0) {
  cVar1 = '\0';
  if ((DAT_0000e9e0 & 0x10) != 0) {
   cVar1 = '\x02';
  }
  sub_FFF453C8(cVar1);
  DAT_0000e6e5 = DAT_0000e6e5 & 0x7f;
 }
 return;
}

/* @@ 0xFFF4EDBF sub_FFF4EDBF | 34B | ghidra | callers(1): sub_FFF4EBC0 */
void sub_FFF4EDBF(void)
{
 if ((DAT_0000e6e5 & 0x40) != 0) {
  sub_FFF44DE5((DAT_0000e9e1 & 0x20) != 0);
  DAT_0000e6e5 = DAT_0000e6e5 & 0xbf;
 }
 return;
}

/* @@ 0xFFF4EDE1 sub_FFF4EDE1 | 34B | ghidra | callers(1): sub_FFF4EBC0 */
void sub_FFF4EDE1(void)
{
 if ((DAT_0000e6e5 & 0x20) == 0) {
  return;
 }
 DAT_0000e6e5 = DAT_0000e6e5 & 0xdf;
 DAT_0000e9cc = 0xd2;
 sub_FFF4547F();
 sub_FFF45DB3();
 sub_FFF44E23();
 return;
}

/* @@ 0xFFF4EE03 sub_FFF4EE03 | 12B | ghidra | callers(1): sub_FFF4EBC0 */
void sub_FFF4EE03(void)
{
 int iVar1;
 iVar1 = sub_FFF4DCB9();
 if (iVar1 == 0) {
  sub_FFF4A252();
  return;
 }
 return;
}

/* @@ 0xFFF4EE0F sub_FFF4EE0F | 117B | ghidra | callers(1): sub_FFF4EBC0 */
void sub_FFF4EE0F(void)
{
 uint uVar1;
 undefined1 uVar2;
 if (DAT_0000c348 == '\0') {
  if (DAT_0000e89c == '\0') goto LAB_fff4ee44;
  DAT_0000e89c = '\0';
 }
 else {
  if (DAT_0000e89c != '\0') goto LAB_fff4ee44;
  DAT_0000e89c = '\x01';
 }
 DAT_0000e6e6 = '\x01';
LAB_fff4ee44:
 if (DAT_0000e6e6 != '\0') {
  if ((((DAT_0000e700 & 0x20) == 0) && (DAT_0000e89c != '\0')) && (DAT_0000c34a != '\0')) {
   uVar1 = sub_FFF4DEC0();
   uVar2 = (undefined1)uVar1;
  }
  else {
   uVar2 = 0;
  }
  sub_FFF4715F(uVar2);
  sub_FFF466A9();
  sub_FFF4A2BD();
  sub_FFF4AC54();
  DAT_0000e6e6 = '\0';
 }
 return;
}

/* @@ 0xFFF4EE84 sub_FFF4EE84 | 9B | ghidra | callers(3): sub_FFF43BAE, sub_FFF44226, sub_FFF4EAF2 */
undefined1 sub_FFF4EE84(void)
{
 return DAT_0000e6e7;
}

/* @@ 0xFFF4EE8D sub_FFF4EE8D | 9B | ghidra | callers(2): sub_FFF43BAE, sub_FFF44226 */
undefined1 sub_FFF4EE8D(void)
{
 return DAT_0000e6e8;
}

/* @@ 0xFFF4EE96 sub_FFF4EE96 | 31B | ghidra | callers(1): sub_FFF4DBF6 */
bool sub_FFF4EE96(void)
{
 byte *pbVar1;
 bool bVar2;
 int iVar3;
 uint uVar4;
 uint uVar5;
 byte abStack_10 [12];
 pbVar1 = abStack_10;
 for (iVar3 = 0xc; iVar3 != 0; iVar3 = iVar3 + -1) {
  *pbVar1 = 0x20;
  pbVar1 = pbVar1 + 1;
 }
 uVar4 = 0;
 do {
  uVar5 = uVar4 + 1;
  bVar2 = sub_FFF4EECD(abStack_10,uVar4);
  uVar4 = uVar5;
 } while ((int)uVar5 < 6);
 return bVar2;
}

/* @@ 0xFFF4EEB5 sub_FFF4EEB5 | 24B | ghidra | callers(4): sub_FFF1C3DE, sub_FFF4C198, sub_FFF4E488, sub_FFF4E555 */
bool sub_FFF4EEB5(undefined1 *param_1,uint param_2)
{
 bool bVar1;
 bVar1 = sub_FFF175AE((uint)(&DAT_000187c7 + (param_2 & 0xff) * 0xc),param_1,0xc);
 return bVar1;
}

/* @@ 0xFFF4EECD sub_FFF4EECD | 24B | ghidra | callers(4): sub_FFF0A1FA, sub_FFF4C0BF, sub_FFF4C291, sub_FFF4EE96 */
bool sub_FFF4EECD(byte *param_1,uint param_2)
{
 bool bVar1;
 bVar1 = sub_FFF1754D((uint)(&DAT_000187c7 + (param_2 & 0xff) * 0xc),param_1,0xc);
 return bVar1;
}

/* @@ 0xFFF4EEE5 sub_FFF4EEE5 | 690B | ghidra | callers(10): sub_FFF5A085, sub_FFF5A09C, sub_FFF5A0B5, sub_FFF5A0CF, sub_FFF5A0ED */
char sub_FFF4EEE5(char *param_1)
{
 char cVar1;
 uint uVar2;
 undefined *puVar3;
 undefined4 uVar4;
 undefined4 uVar5;
 int iVar6;
 code *pcVar7;
 bool bVar8;
 bVar8 = *param_1 == '\0';
 uVar2 = (uint)(byte)param_1[4];
 cVar1 = param_1[3];
 if (param_1[2] == '\0') {
  if (cVar1 != '\0') {
   if (cVar1 != '\x01') {
    if (cVar1 != '\x02') {
     if (cVar1 != '\x03') {
      if (cVar1 != '\x04') {
       if (cVar1 != '\x05') {
        if (cVar1 != '\x06') {
         if (cVar1 == '\a') {
          pcVar7 = (code *)(&PTR_sub_FFF4E5B0_fff87670)[bVar8];
          goto LAB_fff4f0ee;
         }
         if (cVar1 != '\t') {
          if (cVar1 != '\n') {
           if (cVar1 != '\v') {
            if (cVar1 != -1) goto LAB_fff4f192;
            pcVar7 = (code *)(&PTR_sub_FFF4E5B0_fff87670)[bVar8];
            goto LAB_fff4f17b;
           }
           pcVar7 = (code *)(&PTR_sub_FFF4E5B0_fff87670)[bVar8];
           goto LAB_fff4f159;
          }
          pcVar7 = (code *)(&PTR_sub_FFF4E5B0_fff87670)[bVar8];
          goto LAB_fff4f137;
         }
         pcVar7 = (code *)(&PTR_sub_FFF4E5B0_fff87670)[bVar8];
         puVar3 = &DAT_00019ace + uVar2;
         uVar4 = *(undefined4 *)(param_1 + 8);
         uVar5 = 1;
         goto LAB_fff4f190;
        }
        pcVar7 = (code *)(&PTR_sub_FFF4E5B0_fff87670)[bVar8];
        goto LAB_fff4f0cc;
       }
       pcVar7 = (code *)(&PTR_sub_FFF4E5B0_fff87670)[bVar8];
       goto LAB_fff4f0b2;
      }
      pcVar7 = (code *)(&PTR_sub_FFF4E5B0_fff87670)[bVar8];
      goto LAB_fff4f090;
     }
     pcVar7 = (code *)(&PTR_sub_FFF4E5B0_fff87670)[bVar8];
     goto LAB_fff4f076;
    }
    pcVar7 = (code *)(&PTR_sub_FFF4E5B0_fff87670)[bVar8];
    goto LAB_fff4f05c;
   }
   pcVar7 = (code *)(&PTR_sub_FFF4E5B0_fff87670)[bVar8];
   puVar3 = &DAT_00019b01;
   uVar4 = *(undefined4 *)(param_1 + 8);
   iVar6 = (uVar2 - 1) * 0x2e;
LAB_fff4f09d:
   puVar3 = puVar3 + iVar6;
   uVar5 = 8;
   goto LAB_fff4f190;
  }
  pcVar7 = (code *)(&PTR_sub_FFF4E5B0_fff87670)[bVar8];
LAB_fff4f03a:
  puVar3 = &DAT_00019b01 + (uVar2 - 1) * 0x2e;
  uVar5 = 0xc;
  uVar4 = *(undefined4 *)(param_1 + 8);
 }
 else {
  if (cVar1 == '\0') {
   pcVar7 = (code *)(&PTR_sub_FFF4E5D2_fff87668)[bVar8];
   goto LAB_fff4f03a;
  }
  if (cVar1 == '\x02') {
   pcVar7 = (code *)(&PTR_sub_FFF4E5D2_fff87668)[bVar8];
LAB_fff4f05c:
   iVar6 = (uVar2 - 1) * 0x2e;
   uVar4 = *(undefined4 *)(param_1 + 8);
   puVar3 = &DAT_00019b0d;
   goto LAB_fff4f09d;
  }
  if (cVar1 == '\x03') {
   pcVar7 = (code *)(&PTR_sub_FFF4E5D2_fff87668)[bVar8];
LAB_fff4f076:
   iVar6 = (uVar2 - 1) * 0x2e;
   uVar4 = *(undefined4 *)(param_1 + 8);
   puVar3 = &DAT_00019b15;
   goto LAB_fff4f09d;
  }
  if (cVar1 == '\x04') {
   pcVar7 = (code *)(&PTR_sub_FFF4E5D2_fff87668)[bVar8];
LAB_fff4f090:
   iVar6 = (uVar2 - 1) * 0x2e;
   uVar4 = *(undefined4 *)(param_1 + 8);
   puVar3 = &DAT_00019b1d;
   goto LAB_fff4f09d;
  }
  if (cVar1 == '\x05') {
   pcVar7 = (code *)(&PTR_sub_FFF4E5D2_fff87668)[bVar8];
LAB_fff4f0b2:
   uVar4 = *(undefined4 *)(param_1 + 8);
   puVar3 = &DAT_00019b29;
LAB_fff4f0fb:
   puVar3 = puVar3 + (uVar2 - 1) * 0x2e;
   uVar5 = 3;
  }
  else if (cVar1 == '\x06') {
   pcVar7 = (code *)(&PTR_sub_FFF4E5D2_fff87668)[bVar8];
LAB_fff4f0cc:
   puVar3 = &DAT_00019b25 + (uVar2 - 1) * 0x2e;
   uVar5 = 4;
   uVar4 = *(undefined4 *)(param_1 + 8);
  }
  else {
   if (cVar1 == '\a') {
    pcVar7 = (code *)(&PTR_sub_FFF4E5D2_fff87668)[bVar8];
LAB_fff4f0ee:
    uVar4 = *(undefined4 *)(param_1 + 8);
    puVar3 = &DAT_00019b2c;
    goto LAB_fff4f0fb;
   }
   if (cVar1 == '\t') {
    (*(code *)(&PTR_sub_FFF4E5D2_fff87668)[bVar8])
         (&DAT_00019ace + uVar2,*(undefined4 *)(param_1 + 8),1);
    sub_FFF59D52(**(byte **)(param_1 + 8),uVar2);
    goto LAB_fff4f192;
   }
   if (cVar1 == '\n') {
    pcVar7 = (code *)(&PTR_sub_FFF4E5D2_fff87668)[bVar8];
LAB_fff4f137:
    puVar3 = &DAT_0001a3fd + (uVar2 - 1) * 0x14;
    uVar5 = 0x14;
    uVar4 = *(undefined4 *)(param_1 + 8);
   }
   else if (cVar1 == '\v') {
    pcVar7 = (code *)(&PTR_sub_FFF4E5D2_fff87668)[bVar8];
LAB_fff4f159:
    puVar3 = &DAT_0001a7e5 + (uVar2 - 1) * 0x42;
    uVar5 = 0x42;
    uVar4 = *(undefined4 *)(param_1 + 8);
   }
   else {
    if (cVar1 != -1) goto LAB_fff4f192;
    pcVar7 = (code *)(&PTR_sub_FFF4E5D2_fff87668)[bVar8];
LAB_fff4f17b:
    puVar3 = &DAT_00019b01 + (uVar2 - 1) * 0x2e;
    uVar5 = 0x2e;
    uVar4 = *(undefined4 *)(param_1 + 8);
   }
  }
 }
LAB_fff4f190:
 (*pcVar7)(puVar3,uVar4,uVar5);
LAB_fff4f192:
 return param_1[1];
}

/* @@ 0xFFF4F197 sub_FFF4F197 | 120B | ghidra | callers(2): sub_FFF5AB8E, sub_FFF5ABAC */
char sub_FFF4F197(char *param_1)
{
 char cVar1;
 undefined4 uVar2;
 undefined *puVar3;
 code *pcVar4;
 bool bVar5;
 bVar5 = *param_1 == '\0';
 cVar1 = param_1[3];
 if (param_1[2] == '\0') {
  if (cVar1 == '\0') {
   pcVar4 = (code *)(&PTR_sub_FFF4E5B0_fff87670)[bVar5];
   goto LAB_fff4f1e3;
  }
  if (cVar1 != '\x01') goto LAB_fff4f20a;
  pcVar4 = (code *)(&PTR_sub_FFF4E5B0_fff87670)[bVar5];
LAB_fff4f1f9:
  uVar2 = *(undefined4 *)(param_1 + 8);
  puVar3 = &DAT_0001b519;
 }
 else {
  if (cVar1 != '\0') {
   if (cVar1 != '\x01') goto LAB_fff4f20a;
   pcVar4 = (code *)(&PTR_sub_FFF4E5D2_fff87668)[bVar5];
   goto LAB_fff4f1f9;
  }
  pcVar4 = (code *)(&PTR_sub_FFF4E5D2_fff87668)[bVar5];
LAB_fff4f1e3:
  uVar2 = *(undefined4 *)(param_1 + 8);
  puVar3 = &DAT_0001b4c9;
 }
 (*pcVar4)(puVar3 + (uint)(byte)param_1[4] * 8,uVar2,8);
LAB_fff4f20a:
 return param_1[1];
}

/* @@ 0xFFF4F20F sub_FFF4F20F | 194B | ghidra | callers(1): sub_FFF4DC4D */
void sub_FFF4F20F(void)
{
 undefined1 *puVar1;
 int iVar2;
 DAT_0000e9e4 = 0;
 DAT_0000e9e5 = 0;
 DAT_0000e9e2 = 0;
 puVar1 = &DAT_0000ea56;
 DAT_0000e9e1 = DAT_0000e9e1 & 0x67 | 0x60;
 DAT_0000ea42 = 0;
 DAT_0000e9e3 = 0;
 DAT_0000ea2e = 0;
 for (iVar2 = 0x14; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_0000e9f4;
 for (iVar2 = 0xc; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_0000ea00;
 for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_0000ea08;
 for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_0000ea10;
 for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 DAT_0000e9e7 = DAT_0000e9e7 | 0xc0;
 DAT_00003e2e = 0;
 puVar1 = &DAT_0000e9e8;
 for (iVar2 = 0xc; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 DAT_0000e89c = 0;
 DAT_0000e707 = 1;
 return;
}

/* @@ 0xFFF4F2D1 sub_FFF4F2D1 | 21B | ghidra | callers(1): sub_FFF4E93D */
void sub_FFF4F2D1(void)
{
 if ((DAT_0000e9e1 & 0x20) == 0) {
  DAT_0000e9e1 = DAT_0000e9e1 | 0x20;
  DAT_0000e6e5 = DAT_0000e6e5 | 0x40;
 }
 return;
}

/* @@ 0xFFF4F2E6 sub_FFF4F2E6 | 21B | ghidra | callers(1): sub_FFF4E93D */
void sub_FFF4F2E6(void)
{
 if ((DAT_0000e9e1 & 0x20) != 0) {
  DAT_0000e9e1 = DAT_0000e9e1 & 0xdf;
  DAT_0000e6e5 = DAT_0000e6e5 | 0x40;
 }
 return;
}

/* @@ 0xFFF4F2FB sub_FFF4F2FB | 4B | ghidra | callers(2): sub_FFF4E101, sub_FFF4E38A */
void sub_FFF4F2FB(void)
{
 sub_FFF3EEFF();
 return;
}

/* @@ 0xFFF4F2FF sub_FFF4F2FF | 25B | ghidra | callers(1): sub_FFF4EBC0 */
void sub_FFF4F2FF(void)
{
 if (((DAT_0000e9e1 & 0x10) != 0) && ((DAT_0000e9e2 & 0x40) != 0)) {
  if ((DAT_0000e9e2 & 0x80) == 0) {
   DAT_0000e9e1 = DAT_0000e9e1 & 0xf7;
  }
  else {
   DAT_0000e9e1 = DAT_0000e9e1 | 8;
  }
 }
 return;
}

/* @@ 0xFFF4F318 sub_FFF4F318 | 23B | ghidra | callers(4): sub_FFF35D9B, sub_FFF4184B, sub_FFF4DD8B, sub_FFF65FF8 */
void sub_FFF4F318(void)
{
 if ((DAT_0000e9e1 & 0x10) != 0) {
  DAT_0000e9e1 = DAT_0000e9e1 & 0xe7;
  DAT_0000d618 = DAT_0000d618 | 0x80;
 }
 return;
}

/* @@ 0xFFF4F32F sub_FFF4F32F | 19B | ghidra | callers(1): sub_FFF4DC4D */
void sub_FFF4F32F(void)
{
 DAT_00003e2a = 0;
 DAT_0000e7d0 = 0;
 return;
}

/* @@ 0xFFF4F342 sub_FFF4F342 | 39B | ghidra | callers(1): sub_FFF4F3A3 */
void sub_FFF4F342(int param_1,undefined1 *param_2,uint param_3)
{
 int iVar1;
 uint uVar2;
 uVar2 = (uint)*(byte *)(param_1 + 200);
 for (iVar1 = 0; iVar1 < (int)(param_3 & 0xff); iVar1 = iVar1 + 1) {
  *(undefined1 *)(param_1 + uVar2) = *param_2;
  uVar2 = uVar2 + 1 & 0xff;
  if (199 < uVar2) {
   uVar2 = 0;
  }
  param_2 = param_2 + 1;
 }
 *(char *)(param_1 + 200) = (char)uVar2;
 return;
}

/* @@ 0xFFF4F369 sub_FFF4F369 | 42B | ghidra | callers(0):  */
void sub_FFF4F369(int param_1,undefined1 *param_2,uint param_3)
{
 int iVar1;
 uint uVar2;
 uVar2 = (uint)*(ushort *)(param_1 + 0x300);
 for (iVar1 = 0; iVar1 < (int)(param_3 & 0xffff); iVar1 = iVar1 + 1) {
  *(undefined1 *)(param_1 + uVar2) = *param_2;
  uVar2 = uVar2 + 1 & 0xffff;
  if (0x2ff < uVar2) {
   uVar2 = 0;
  }
  param_2 = param_2 + 1;
 }
 *(short *)(param_1 + 0x300) = (short)uVar2;
 return;
}

/* @@ 0xFFF4F393 sub_FFF4F393 | 58B | ghidra | callers(2): sub_FFF46159, sub_FFF499A6 */
void sub_FFF4F393(undefined1 *param_1,uint param_2)
{
 sub_FFF4F369(0x3b2a,param_1,param_2 & 0xffff);
 return;
}

/* @@ 0xFFF4F3A3 sub_FFF4F3A3 | 16B | ghidra | callers(1): sub_FFF5044E */
void sub_FFF4F3A3(undefined1 *param_1,uint param_2)
{
 sub_FFF4F342(0xe708,param_1,param_2 & 0xff);
 return;
}

/* @@ 0xFFF4F3B3 sub_FFF4F3B3 | 130B | ghidra | callers(1): sub_FFF504F8 */
void sub_FFF4F3B3(void)
{
 int iVar1;
 char cVar2;
 uint uVar3;
 uint uVar4;
 undefined1 local_10 [16];
 if (((DAT_0000e9df == '\x01') && (iVar1 = sub_FFF4DCCF(), iVar1 != 0)) &&
  (iVar1 = sub_FFF54F43(), iVar1 == 0)) {
  cVar2 = sub_FFF4FF40('\x02');
  if (cVar2 != '\0') {
   uVar4 = (uint)DAT_00003e2a._2_2_;
   if (DAT_00003e2a._0_2_ == uVar4) {
    return;
   }
   uVar3 = 0;
   while( true ) {
    uVar3 = uVar3 & 0xff;
    local_10[uVar3] = (&DAT_00003b2a)[uVar4];
    if ((uVar4 == DAT_00003e2a._0_2_) || (0xe < uVar3)) break;
    uVar4 = uVar4 + 1 & 0xffff;
    uVar3 = uVar3 + 1;
    if (0x2ff < uVar4) {
     uVar4 = 0;
    }
   }
   if (DAT_00000db8 == 0) {
    DAT_00003e2a._2_2_ = (ushort)uVar4;
    sub_FFF50505(local_10,uVar3);
    return;
   }
   return;
  }
 }
 DAT_00003e2a._2_2_ = DAT_00003e2a._0_2_;
 return;
}

/* @@ 0xFFF4F435 sub_FFF4F435 | 10B | ghidra | callers(1): sub_FFF4DC4D */
void sub_FFF4F435(void)
{
 _DAT_0000e89a = 0;
 return;
}

/* @@ 0xFFF4F43F sub_FFF4F43F | 48B | ghidra | callers(0):  */
void sub_FFF4F43F(int param_1,undefined1 *param_2,uint param_3,int param_4)
{
 int iVar1;
 uint uVar2;
 uVar2 = (uint)*(byte *)(param_1 + 200);
 for (iVar1 = 0; iVar1 < (int)(param_3 & 0xff); iVar1 = iVar1 + 1) {
  *(undefined1 *)(param_1 + uVar2) = *param_2;
  uVar2 = uVar2 + 1 & 0xff;
  if ((param_4 - 1U & 0xff) < uVar2) {
   uVar2 = 0;
  }
  param_2 = param_2 + 1;
 }
 *(char *)(param_1 + 200) = (char)uVar2;
 return;
}

/* @@ 0xFFF4F46F sub_FFF4F46F | 67B | ghidra | callers(1): sub_FFF54E64 */
void sub_FFF4F46F(undefined1 *param_1,uint param_2)
{
 sub_FFF4F43F(0xe7d2,param_1,param_2 & 0xff,200);
 return;
}

/* @@ 0xFFF4F482 sub_FFF4F482 | 15B | ghidra | callers(2): sub_FFF46159, sub_FFF499A6 */
bool sub_FFF4F482(void)
{
 return DAT_0000c348 == '\x02';
}

/* @@ 0xFFF4F491 sub_FFF4F491 | 15B | ghidra | callers(2): sub_FFF470BC, sub_FFF47168 */
bool sub_FFF4F491(void)
{
 return DAT_0000c348 == '\x02';
}

/* @@ 0xFFF4F4A0 sub_FFF4F4A0 | 41B | ghidra | callers(1): sub_FFF4A2C6 */
uint sub_FFF4F4A0(undefined1 *param_1)
{
 undefined1 *puVar1;
 uint uVar2;
 uint uVar3;
 puVar1 = &DAT_0000c36f;
 uVar3 = 0x37;
 do {
  uVar3 = uVar3 & 0xffff;
  if ((&DAT_0000c36f)[uVar3] != ' ') {
   uVar3 = uVar3 + 1;
LAB_fff4f4be:
   for (uVar2 = uVar3 & 0xffff; uVar2 != 0; uVar2 = uVar2 - 1) {
    *param_1 = *puVar1;
    param_1 = param_1 + 1;
    puVar1 = puVar1 + 1;
   }
   return uVar3 & 0xffff;
  }
  if (uVar3 == 0) {
   uVar3 = 0;
   goto LAB_fff4f4be;
  }
  uVar3 = uVar3 - 1;
 } while( true );
}

/* @@ 0xFFF4F4C9 sub_FFF4F4C9 | 28B | ghidra | callers(1): sub_FFF4A2C6 */
undefined4 sub_FFF4F4C9(undefined1 *param_1,char param_2)
{
 undefined1 uVar1;
 if ((DAT_0000c3a8 == '\0') || (uVar1 = 0x2f, param_2 != '\0')) {
  uVar1 = 0x21;
 }
 *param_1 = uVar1;
 return 1;
}

/* @@ 0xFFF4F4E5 sub_FFF4F4E5 | 66B | ghidra | callers(1): sub_FFF4A2C6 */
undefined4 sub_FFF4F4E5(undefined1 *param_1,char param_2)
{
 undefined4 uVar1;
 undefined1 *puVar2;
 undefined1 *puVar3;
 int iVar4;
 uVar1 = 0;
 if (param_2 == '\0') {
  if (DAT_0000c3a8 == '\x01') {
   puVar3 = &DAT_00000c02;
   puVar2 = param_1;
   for (iVar4 = 6; iVar4 != 0; iVar4 = iVar4 + -1) {
    *puVar2 = *puVar3;
    puVar2 = puVar2 + 1;
    puVar3 = puVar3 + 1;
   }
   param_1[6] = 0x7a;
  }
  else {
   if (DAT_0000c3a8 != '\x02') {
    return 0;
   }
   puVar3 = &DAT_00000bfc;
   puVar2 = param_1;
   for (iVar4 = 6; iVar4 != 0; iVar4 = iVar4 + -1) {
    *puVar2 = *puVar3;
    puVar2 = puVar2 + 1;
    puVar3 = puVar3 + 1;
   }
   param_1[6] = 0x68;
  }
  uVar1 = 7;
 }
 return uVar1;
}

/* @@ 0xFFF4F527 sub_FFF4F527 | 54B | ghidra | callers(1): sub_FFF4A2C6 */
undefined4 sub_FFF4F527(undefined4 *param_1,char param_2)
{
 undefined1 *puVar1;
 int iVar2;
 undefined4 local_10;
 undefined2 local_c;
 undefined1 local_8;
 if (param_2 == '\0') {
  puVar1 = &DAT_00000c08;
  for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
   *(undefined1 *)param_1 = *puVar1;
   param_1 = (undefined4 *)((int)param_1 + 1);
   puVar1 = puVar1 + 1;
  }
 }
 else {
  sub_FFF54E45((char *)&local_10);
  *param_1 = local_10;
  *(undefined1 *)(param_1 + 1) = 0x2e;
  *(undefined2 *)((int)param_1 + 5) = local_c;
  *(undefined1 *)((int)param_1 + 7) = local_8;
 }
 return 8;
}

/* @@ 0xFFF4F55D sub_FFF4F55D | 62B | ghidra | callers(1): sub_FFF4A2C6 */
undefined4 sub_FFF4F55D(undefined1 *param_1,char param_2)
{
 char *pcVar1;
 undefined1 *puVar2;
 int iVar3;
 char acStack_10 [5];
 undefined2 local_b;
 undefined1 local_7;
 if (param_2 == '\0') {
  puVar2 = &DAT_00000c10;
  for (iVar3 = 9; iVar3 != 0; iVar3 = iVar3 + -1) {
   *param_1 = *puVar2;
   param_1 = param_1 + 1;
   puVar2 = puVar2 + 1;
  }
 }
 else {
  sub_FFF54E4F(acStack_10);
  pcVar1 = acStack_10;
  puVar2 = param_1;
  for (iVar3 = 5; iVar3 != 0; iVar3 = iVar3 + -1) {
   *puVar2 = *pcVar1;
   puVar2 = puVar2 + 1;
   pcVar1 = pcVar1 + 1;
  }
  param_1[5] = 0x2e;
  *(undefined2 *)(param_1 + 6) = local_b;
  param_1[8] = local_7;
 }
 return 9;
}

/* @@ 0xFFF4F59B sub_FFF4F59B | 60B | ghidra | callers(1): sub_FFF4A2C6 */
undefined4 sub_FFF4F59B(undefined1 *param_1,char param_2)
{
 undefined4 uVar1;
 undefined1 *puVar2;
 undefined1 *puVar3;
 int iVar4;
 uVar1 = 0;
 if ((param_2 == '\0') && (DAT_0000c3a7 != '\0')) {
  puVar3 = &DAT_00000c19;
  puVar2 = param_1;
  for (iVar4 = 3; iVar4 != 0; iVar4 = iVar4 + -1) {
   *puVar2 = *puVar3;
   puVar2 = puVar2 + 1;
   puVar3 = puVar3 + 1;
  }
  param_1[3] = 0x2f;
  puVar2 = param_1 + 4;
  puVar3 = &DAT_00000c1c;
  for (iVar4 = 3; iVar4 != 0; iVar4 = iVar4 + -1) {
   *puVar2 = *puVar3;
   puVar2 = puVar2 + 1;
   puVar3 = puVar3 + 1;
  }
  uVar1 = 7;
 }
 return uVar1;
}

/* @@ 0xFFF4F5D7 sub_FFF4F5D7 | 64B | ghidra | callers(1): sub_FFF4A2C6 */
uint sub_FFF4F5D7(undefined1 *param_1)
{
 undefined1 uVar1;
 uint uVar2;
 int iVar3;
 undefined1 *puVar4;
 uVar2 = 0x2b;
 if (DAT_0000c3a7 != '\0') {
  uVar2 = 0x24;
 }
 if (DAT_0000c3a9 != '\0') {
  uVar2 = uVar2 - 8;
 }
 uVar2 = sub_FFF1B36A(0xc3b4,uVar2 & 0xff);
 puVar4 = &DAT_0000c3b4;
 for (iVar3 = 0; iVar3 < (int)uVar2; iVar3 = iVar3 + 1) {
  uVar1 = *puVar4;
  puVar4 = puVar4 + 1;
  *param_1 = uVar1;
  param_1 = param_1 + 1;
 }
 return uVar2;
}

/* @@ 0xFFF4F617 sub_FFF4F617 | 263B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF4F617(void)
{
 int iVar1;
 undefined1 *puVar2;
 _DAT_00003e30 = 0;
 _DAT_00003e34 = 0;
 _DAT_00003e38 = 0;
 DAT_00003e32 = 0;
 DAT_00003e3c._0_1_ = 0;
 DAT_00003e36 = 0;
 DAT_00003e40._0_1_ = 0;
 DAT_00003e3a = 0;
 DAT_00003e44._0_1_ = 0;
 iVar1 = 2;
 puVar2 = &DAT_00003e48;
 do {
  *puVar2 = 0;
  puVar2 = puVar2 + 4;
  iVar1 = iVar1 + -1;
 } while (iVar1 != 0);
 iVar1 = 0x34;
 puVar2 = &DAT_00003e54;
 do {
  *puVar2 = 0;
  puVar2 = puVar2 + 4;
  iVar1 = iVar1 + -1;
 } while (iVar1 != 0);
 DAT_00003e50._0_1_ = 0;
 DAT_00003f24 = 0;
 DAT_00003f28 = 0;
 DAT_00003f2c = 0;
 DAT_00003f30 = 0;
 DAT_00003f38 = 0;
 DAT_00003f34 = 0;
 DAT_00003f3c = 0;
 DAT_00003f40 = 0;
 DAT_00003f44 = 0;
 DAT_00003f48 = 0;
 iVar1 = 10;
 puVar2 = &DAT_00003f4c;
 do {
  *puVar2 = 0;
  puVar2 = puVar2 + 4;
  iVar1 = iVar1 + -1;
 } while (iVar1 != 0);
 iVar1 = 0x14;
 puVar2 = &DAT_00003f74;
 do {
  *puVar2 = 0;
  puVar2 = puVar2 + 4;
  iVar1 = iVar1 + -1;
 } while (iVar1 != 0);
 puVar2 = &DAT_0000e8f9;
 for (iVar1 = 0x15; iVar1 != 0; iVar1 = iVar1 + -1) {
  *puVar2 = 0x20;
  puVar2 = puVar2 + 1;
 }
 sub_FFF4F869();
 sub_FFF4F883();
 sub_FFF4F89D();
 sub_FFF4F8EB();
 sub_FFF4F916();
 return;
}

/* @@ 0xFFF4F71E sub_FFF4F71E | 38B | ghidra | callers(3): sub_FFF50ACC, sub_FFF50BFB, sub_FFF565B0 */
void sub_FFF4F71E(undefined1 *param_1)
{
 undefined1 *puVar1;
 int iVar2;
 DAT_00003e30 = DAT_00003e30 | 0x80;
 DAT_00003e38 = DAT_00003e38 | 0x80;
 DAT_00003e3c._0_1_ = 0;
 puVar1 = &DAT_0000e89d;
 for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = *param_1;
  puVar1 = puVar1 + 1;
  param_1 = param_1 + 1;
 }
 return;
}

/* @@ 0xFFF4F744 sub_FFF4F744 | 38B | ghidra | callers(2): sub_FFF53676, sub_FFF53762 */
void sub_FFF4F744(undefined1 *param_1)
{
 undefined1 *puVar1;
 int iVar2;
 DAT_00003e30 = DAT_00003e30 | 0x40;
 DAT_00003e38 = DAT_00003e38 | 0x40;
 DAT_00003e40._0_1_ = 0;
 puVar1 = &DAT_0000e8a5;
 for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = *param_1;
  puVar1 = puVar1 + 1;
  param_1 = param_1 + 1;
 }
 return;
}

/* @@ 0xFFF4F76A sub_FFF4F76A | 38B | ghidra | callers(1): sub_FFF4D5B8 */
void sub_FFF4F76A(undefined1 *param_1)
{
 undefined1 *puVar1;
 int iVar2;
 DAT_00003e30 = DAT_00003e30 | 0x20;
 DAT_00003e38 = DAT_00003e38 | 0x20;
 DAT_00003e44._0_1_ = 0;
 puVar1 = &DAT_0000e8ad;
 for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = *param_1;
  puVar1 = puVar1 + 1;
  param_1 = param_1 + 1;
 }
 return;
}

/* @@ 0xFFF4F790 sub_FFF4F790 | 43B | ghidra | callers(1): sub_FFF6B843 */
void sub_FFF4F790(void)
{
 int iVar1;
 undefined1 *puVar2;
 DAT_00003e30 = DAT_00003e30 | 0x10;
 DAT_00003e38 = DAT_00003e38 | 0x10;
 DAT_0000e8f2 = 0;
 iVar1 = 2;
 puVar2 = &DAT_00003e48;
 do {
  *puVar2 = 0;
  puVar2 = puVar2 + 4;
  iVar1 = iVar1 + -1;
 } while (iVar1 != 0);
 return;
}

/* @@ 0xFFF4F7BB sub_FFF4F7BB | 26B | ghidra | callers(1): sub_FFF685EB */
void sub_FFF4F7BB(void)
{
 DAT_00003e30 = DAT_00003e30 | 8;
 DAT_00003e38 = DAT_00003e38 | 8;
 DAT_00003e50._0_1_ = 0;
 return;
}

/* @@ 0xFFF4F7D5 sub_FFF4F7D5 | 44B | ghidra | callers(2): sub_FFF537EE, sub_FFF565B0 */
void sub_FFF4F7D5(void)
{
 int iVar1;
 undefined1 *puVar2;
 DAT_00003e30 = DAT_00003e30 | 4;
 DAT_00003e38 = DAT_00003e38 | 4;
 DAT_0000e8f4 = 0;
 iVar1 = 0x34;
 puVar2 = &DAT_00003e54;
 do {
  *puVar2 = 0;
  puVar2 = puVar2 + 4;
  iVar1 = iVar1 + -1;
 } while (iVar1 != 0);
 return;
}

/* @@ 0xFFF4F801 sub_FFF4F801 | 27B | ghidra | callers(1): sub_FFF5666E */
void sub_FFF4F801(void)
{
 int iVar1;
 undefined1 *puVar2;
 DAT_00003e30 = DAT_00003e30 & 0xfb;
 puVar2 = &DAT_00003e54;
 iVar1 = 0x34;
 do {
  *puVar2 = 0;
  puVar2 = puVar2 + 4;
  iVar1 = iVar1 + -1;
 } while (iVar1 != 0);
 return;
}

/* @@ 0xFFF4F81C sub_FFF4F81C | 26B | ghidra | callers(1): sub_FFF11B43 */
void sub_FFF4F81C(void)
{
 DAT_00003e32 = DAT_00003e32 | 0x40;
 DAT_00003e3a = DAT_00003e3a | 0x40;
 DAT_00003f38 = 0;
 return;
}

/* @@ 0xFFF4F836 sub_FFF4F836 | 51B | ghidra | callers(3): sub_FFF4B46E, sub_FFF50D34, sub_FFF537EE */
void sub_FFF4F836(void)
{
 DAT_00003e30 = DAT_00003e30 | 2;
 DAT_00003e38 = DAT_00003e38 | 2;
 DAT_00003f24 = 0;
 DAT_00003f28 = 0;
 DAT_00003f2c = 0;
 DAT_00003f30 = 0;
 return;
}

/* @@ 0xFFF4F869 sub_FFF4F869 | 26B | ghidra | callers(4): sub_FFF4F617, sub_FFF4FAE6, sub_FFF50B97, sub_FFF5394C */
void sub_FFF4F869(void)
{
 DAT_00003e32 = DAT_00003e32 | 0x20;
 DAT_00003e3a = DAT_00003e3a | 0x20;
 DAT_00003f3c = 0;
 return;
}

/* @@ 0xFFF4F883 sub_FFF4F883 | 26B | ghidra | callers(3): sub_FFF4F617, sub_FFF4FAE6, sub_FFF50B97 */
void sub_FFF4F883(void)
{
 DAT_00003e32 = DAT_00003e32 | 0x10;
 DAT_00003e3a = DAT_00003e3a | 0x20;
 DAT_00003f40 = 0;
 return;
}

/* @@ 0xFFF4F89D sub_FFF4F89D | 26B | ghidra | callers(3): sub_FFF4F617, sub_FFF4FAE6, sub_FFF50B97 */
void sub_FFF4F89D(void)
{
 DAT_00003e32 = DAT_00003e32 | 8;
 DAT_00003e3a = DAT_00003e3a | 0x20;
 DAT_00003f44 = 0;
 return;
}

/* @@ 0xFFF4F8B7 sub_FFF4F8B7 | 26B | ghidra | callers(1): sub_FFF11BCD */
void sub_FFF4F8B7(void)
{
 DAT_00003e32 = DAT_00003e32 | 4;
 DAT_00003e3a = DAT_00003e3a | 0x10;
 DAT_00003f48 = 0;
 return;
}

/* @@ 0xFFF4F8D1 sub_FFF4F8D1 | 26B | ghidra | callers(1): sub_FFF11C5D */
void sub_FFF4F8D1(void)
{
 DAT_00003e32 = DAT_00003e32 | 0x80;
 DAT_00003e3a = DAT_00003e3a | 0x80;
 DAT_00003f34 = 0;
 return;
}

/* @@ 0xFFF4F8EB sub_FFF4F8EB | 43B | ghidra | callers(5): sub_FFF4D466, sub_FFF4F617, sub_FFF50B97, sub_FFF5394C, sub_FFF5AC50 */
void sub_FFF4F8EB(void)
{
 int iVar1;
 undefined1 *puVar2;
 DAT_00003e30 = DAT_00003e30 | 1;
 DAT_00003e38 = DAT_00003e38 | 1;
 DAT_0000e8f6 = 0;
 iVar1 = 10;
 puVar2 = &DAT_00003f4c;
 do {
  *puVar2 = 0;
  puVar2 = puVar2 + 4;
  iVar1 = iVar1 + -1;
 } while (iVar1 != 0);
 return;
}

/* @@ 0xFFF4F916 sub_FFF4F916 | 46B | ghidra | callers(7): sub_FFF4D5AA, sub_FFF4F617, sub_FFF50B97, sub_FFF50D34, sub_FFF537EE */
void sub_FFF4F916(void)
{
 int iVar1;
 undefined1 *puVar2;
 DAT_00003e31 = DAT_00003e31 | 0x80;
 DAT_00003e39 = DAT_00003e39 | 0x80;
 DAT_0000e8f8 = 0;
 iVar1 = 0x14;
 puVar2 = &DAT_00003f74;
 do {
  *puVar2 = 0;
  puVar2 = puVar2 + 4;
  iVar1 = iVar1 + -1;
 } while (iVar1 != 0);
 return;
}

/* @@ 0xFFF4F944 sub_FFF4F944 | 40B | ghidra | callers(1): sub_FFF1178D */
void sub_FFF4F944(undefined1 *param_1)
{
 undefined1 *puVar1;
 int iVar2;
 DAT_00003e31 = DAT_00003e31 | 0x40;
 DAT_00003e39 = DAT_00003e39 | 0x40;
 DAT_00003fc4 = 0;
 puVar1 = &DAT_0000e8b5;
 for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = *param_1;
  puVar1 = puVar1 + 1;
  param_1 = param_1 + 1;
 }
 return;
}

/* @@ 0xFFF4F96C sub_FFF4F96C | 9B | ghidra | callers(2): sub_FFF5137C, sub_FFF56685 */
undefined4 sub_FFF4F96C(void)
{
 return DAT_00003e3c;
}

/* @@ 0xFFF4F975 sub_FFF4F975 | 9B | ghidra | callers(1): sub_FFF53DB9 */
undefined4 sub_FFF4F975(void)
{
 return DAT_00003e40;
}

/* @@ 0xFFF4F97E sub_FFF4F97E | 9B | ghidra | callers(5): sub_FFF4D5BC, sub_FFF4D5CD, sub_FFF4D5DE, sub_FFF4D5EF, sub_FFF4D617 */
undefined4 sub_FFF4F97E(void)
{
 return DAT_00003e44;
}

/* @@ 0xFFF4F987 sub_FFF4F987 | 15B | ghidra | callers(1): sub_FFF33E95 */
undefined4 sub_FFF4F987(uint param_1)
{
 return *(undefined4 *)(&DAT_00003e48 + (param_1 & 0xff) * 4);
}

/* @@ 0xFFF4F996 sub_FFF4F996 | 9B | ghidra | callers(1): sub_FFF68448 */
undefined4 sub_FFF4F996(void)
{
 return DAT_00003e50;
}

/* @@ 0xFFF4F99F sub_FFF4F99F | 15B | ghidra | callers(0):  */
undefined4 sub_FFF4F99F(uint param_1)
{
 return *(undefined4 *)(&DAT_00003e54 + (param_1 & 0xff) * 4);
}

/* @@ 0xFFF4F9AE sub_FFF4F9AE | 9B | ghidra | callers(1): sub_FFF1208F */
undefined4 sub_FFF4F9AE(void)
{
 return _DAT_00003f38;
}

/* @@ 0xFFF4F9B7 sub_FFF4F9B7 | 9B | ghidra | callers(3): sub_FFF28A97, sub_FFF4B9FF, sub_FFF4BB9C */
undefined4 sub_FFF4F9B7(void)
{
 return _DAT_00003f24;
}

/* @@ 0xFFF4F9C0 sub_FFF4F9C0 | 9B | ghidra | callers(3): sub_FFF28A97, sub_FFF4B9FF, sub_FFF4BB9C */
undefined4 sub_FFF4F9C0(void)
{
 return _DAT_00003f28;
}

/* @@ 0xFFF4F9C9 sub_FFF4F9C9 | 9B | ghidra | callers(2): sub_FFF28A97, sub_FFF4B9FF */
undefined4 sub_FFF4F9C9(void)
{
 return _DAT_00003f2c;
}

/* @@ 0xFFF4F9D2 sub_FFF4F9D2 | 9B | ghidra | callers(3): sub_FFF28A97, sub_FFF4B548, sub_FFF4B9FF */
undefined4 sub_FFF4F9D2(void)
{
 return _DAT_00003f30;
}

/* @@ 0xFFF4F9DB sub_FFF4F9DB | 9B | ghidra | callers(10): sub_FFF11C5D, sub_FFF3B40E, sub_FFF3B566, sub_FFF3C6BF, sub_FFF4C401 */
undefined4 sub_FFF4F9DB(void)
{
 return _DAT_00003f3c;
}

/* @@ 0xFFF4F9E4 sub_FFF4F9E4 | 45B | ghidra | callers(3): sub_FFF11C5D, sub_FFF2F639, sub_FFF4D765 */
void sub_FFF4F9E4(undefined1 *param_1)
{
 undefined1 *puVar1;
 int iVar2;
 if (DAT_00003f3c == '\0') {
  for (iVar2 = 0x10; iVar2 != 0; iVar2 = iVar2 + -1) {
   *param_1 = 0x20;
   param_1 = param_1 + 1;
  }
  return;
 }
 if (DAT_00003f3c == '\x03') {
  for (iVar2 = 0x10; iVar2 != 0; iVar2 = iVar2 + -1) {
   *param_1 = 0x20;
   param_1 = param_1 + 1;
  }
  return;
 }
 puVar1 = &DAT_0000e8bd;
 for (iVar2 = 0x10; iVar2 != 0; iVar2 = iVar2 + -1) {
  *param_1 = *puVar1;
  param_1 = param_1 + 1;
  puVar1 = puVar1 + 1;
 }
 return;
}

/* @@ 0xFFF4FA11 sub_FFF4FA11 | 9B | ghidra | callers(5): sub_FFF3B4A0, sub_FFF3C6FB, sub_FFF4C401, sub_FFF4C433, sub_FFF56CE8 */
undefined4 sub_FFF4FA11(void)
{
 return _DAT_00003f40;
}

/* @@ 0xFFF4FA1A sub_FFF4FA1A | 45B | ghidra | callers(1): sub_FFF2F639 */
void sub_FFF4FA1A(undefined1 *param_1)
{
 undefined1 *puVar1;
 int iVar2;
 if (DAT_00003f40 == '\0') {
  for (iVar2 = 0x12; iVar2 != 0; iVar2 = iVar2 + -1) {
   *param_1 = 0x20;
   param_1 = param_1 + 1;
  }
  return;
 }
 if (DAT_00003f40 == '\x03') {
  for (iVar2 = 0x12; iVar2 != 0; iVar2 = iVar2 + -1) {
   *param_1 = 0x20;
   param_1 = param_1 + 1;
  }
  return;
 }
 puVar1 = &DAT_0000e8cd;
 for (iVar2 = 0x12; iVar2 != 0; iVar2 = iVar2 + -1) {
  *param_1 = *puVar1;
  param_1 = param_1 + 1;
  puVar1 = puVar1 + 1;
 }
 return;
}

/* @@ 0xFFF4FA47 sub_FFF4FA47 | 9B | ghidra | callers(5): sub_FFF3B4A0, sub_FFF3C6FB, sub_FFF4C401, sub_FFF4C433, sub_FFF56CE8 */
undefined4 sub_FFF4FA47(void)
{
 return _DAT_00003f44;
}

/* @@ 0xFFF4FA50 sub_FFF4FA50 | 45B | ghidra | callers(1): sub_FFF2F639 */
void sub_FFF4FA50(undefined1 *param_1)
{
 undefined1 *puVar1;
 int iVar2;
 if (DAT_00003f44 == '\0') {
  for (iVar2 = 0x12; iVar2 != 0; iVar2 = iVar2 + -1) {
   *param_1 = 0x20;
   param_1 = param_1 + 1;
  }
  return;
 }
 if (DAT_00003f44 == '\x03') {
  for (iVar2 = 0x12; iVar2 != 0; iVar2 = iVar2 + -1) {
   *param_1 = 0x20;
   param_1 = param_1 + 1;
  }
  return;
 }
 puVar1 = &DAT_0000e8df;
 for (iVar2 = 0x12; iVar2 != 0; iVar2 = iVar2 + -1) {
  *param_1 = *puVar1;
  param_1 = param_1 + 1;
  puVar1 = puVar1 + 1;
 }
 return;
}

/* @@ 0xFFF4FA7D sub_FFF4FA7D | 9B | ghidra | callers(1): sub_FFF12159 */
undefined4 sub_FFF4FA7D(void)
{
 return _DAT_00003f48;
}

/* @@ 0xFFF4FA86 sub_FFF4FA86 | 9B | ghidra | callers(1): sub_FFF121E0 */
undefined4 sub_FFF4FA86(void)
{
 return _DAT_00003f34;
}

/* @@ 0xFFF4FA8F sub_FFF4FA8F | 15B | ghidra | callers(6): sub_FFF4D399, sub_FFF4D3C2, sub_FFF4D3E5, sub_FFF4D411, sub_FFF4D43C */
undefined4 sub_FFF4FA8F(uint param_1)
{
 return *(undefined4 *)(&DAT_00003f4c + (param_1 & 0xff) * 4);
}

/* @@ 0xFFF4FA9E sub_FFF4FA9E | 15B | ghidra | callers(7): sub_FFF4D48E, sub_FFF4D4B0, sub_FFF4D4CD, sub_FFF4D4E8, sub_FFF4D50E */
undefined4 sub_FFF4FA9E(uint param_1)
{
 return *(undefined4 *)(&DAT_00003f74 + (param_1 & 0xff) * 4);
}

/* @@ 0xFFF4FAAD sub_FFF4FAAD | 9B | ghidra | callers(1): sub_FFF110E6 */
undefined4 sub_FFF4FAAD(void)
{
 return _DAT_00003fc4;
}

/* @@ 0xFFF4FAB6 sub_FFF4FAB6 | 48B | ghidra | callers(6): sub_FFF110E6, sub_FFF28A97, sub_FFF33E95, sub_FFF5683D, sub_FFF56933 */
undefined1 * sub_FFF4FAB6(undefined1 *param_1)
{
 bool bVar2;
 undefined1 *puVar1;
 uint in_R2;
 int iVar3;
 char local_4;
 local_4 = (char)(in_R2 >> 0x18);
 if (local_4 == '\x01') {
  bVar2 = sub_FFF5AE5E(param_1,in_R2 & 0xff);
  return (undefined1 *)(uint)bVar2;
 }
 if (local_4 == '\x02') {
  puVar1 = (undefined1 *)sub_FFF58E4E(param_1,in_R2 & 0xffff);
  return puVar1;
 }
 if (local_4 == '\x03') {
  for (iVar3 = 0x10; iVar3 != 0; iVar3 = iVar3 + -1) {
   *param_1 = 0x20;
   param_1 = param_1 + 1;
  }
 }
 return param_1;
}

/* @@ 0xFFF4FAE6 sub_FFF4FAE6 | 116B | ghidra | callers(1): sub_FFF4FE07 */
void sub_FFF4FAE6(void)
{
 char *pcVar1;
 int iVar2;
 undefined *puVar3;
 undefined1 *puVar4;
 pcVar1 = sub_FFF4E04A();
 iVar2 = sub_FFF7B5FB(&DAT_0000e8f9,pcVar1,7);
 if (iVar2 != 0) {
  puVar3 = sub_FFF4E04A();
  puVar4 = &DAT_0000e8f9;
  for (iVar2 = 7; iVar2 != 0; iVar2 = iVar2 + -1) {
   *puVar4 = *puVar3;
   puVar4 = puVar4 + 1;
   puVar3 = puVar3 + 1;
  }
  sub_FFF4F869();
 }
 pcVar1 = sub_FFF4E082();
 iVar2 = sub_FFF7B5FB(&DAT_0000e900,pcVar1,7);
 if (iVar2 != 0) {
  puVar3 = sub_FFF4E082();
  puVar4 = &DAT_0000e900;
  for (iVar2 = 7; iVar2 != 0; iVar2 = iVar2 + -1) {
   *puVar4 = *puVar3;
   puVar4 = puVar4 + 1;
   puVar3 = puVar3 + 1;
  }
  sub_FFF4F883();
 }
 pcVar1 = sub_FFF4E0BC();
 iVar2 = sub_FFF7B5FB(&DAT_0000e907,pcVar1,7);
 if (iVar2 != 0) {
  puVar3 = sub_FFF4E0BC();
  puVar4 = &DAT_0000e907;
  for (iVar2 = 7; iVar2 != 0; iVar2 = iVar2 + -1) {
   *puVar4 = *puVar3;
   puVar4 = puVar4 + 1;
   puVar3 = puVar3 + 1;
  }
  sub_FFF4F89D();
 }
 return;
}

/* @@ 0xFFF4FB5A sub_FFF4FB5A | 20B | ghidra | callers(1): sub_FFF4FE07 */
void sub_FFF4FB5A(void)
{
 DAT_00003e34 = DAT_00003e34 | 0x80;
 sub_FFF58559(1,&DAT_0000e89d);
 return;
}

/* @@ 0xFFF4FB6E sub_FFF4FB6E | 20B | ghidra | callers(0):  */
void sub_FFF4FB6E(void)
{
 DAT_00003e34 = DAT_00003e34 | 0x40;
 sub_FFF58559(2,&DAT_0000e8a5);
 return;
}

/* @@ 0xFFF4FB82 sub_FFF4FB82 | 34B | ghidra | callers(0):  */
void sub_FFF4FB82(void)
{
 undefined1 uVar1;
 char *local_4;
 DAT_00003e36 = DAT_00003e36 | 0x80;
 sub_FFF12284(&local_4);
 uVar1 = 0;
 if (*local_4 == '/') {
  uVar1 = 3;
 }
 sub_FFF58559(uVar1,local_4);
 return;
}

/* @@ 0xFFF4FBA4 sub_FFF4FBA4 | 28B | ghidra | callers(0):  */
void sub_FFF4FBA4(void)
{
 undefined1 uVar1;
 DAT_00003e34 = DAT_00003e34 | 0x20;
 uVar1 = 0;
 if (DAT_0000e8ad == '/') {
  uVar1 = 3;
 }
 sub_FFF58559(uVar1,&DAT_0000e8ad);
 return;
}

/* @@ 0xFFF4FBC0 sub_FFF4FBC0 | 74B | ghidra | callers(0):  */
void sub_FFF4FBC0(void)
{
 undefined1 uVar1;
 char local_8 [8];
 DAT_00003e34 = DAT_00003e34 | 0x10;
 DAT_0000e8f1 = DAT_0000e8f2;
 if (DAT_0000e8f2 == '\0') {
  DAT_0000e8f2 = DAT_0000e8f2 + '\x01';
  sub_FFF6B92F(local_8);
  uVar1 = 1;
 }
 else {
  DAT_0000e8f2 = DAT_0000e8f2 + '\x01';
  sub_FFF6B93A(local_8);
  uVar1 = 0;
  if (local_8[0] == '/') {
   uVar1 = 3;
  }
  DAT_00003e30 = DAT_00003e30 & 0xef;
 }
 sub_FFF58559(uVar1,local_8);
 return;
}

/* @@ 0xFFF4FC0A sub_FFF4FC0A | 20B | ghidra | callers(0):  */
void sub_FFF4FC0A(void)
{
 DAT_00003e34 = DAT_00003e34 | 8;
 sub_FFF58559(1,&DAT_00001b58);
 return;
}

/* @@ 0xFFF4FC1E sub_FFF4FC1E | 161B | ghidra | callers(0):  */
void sub_FFF4FC1E(void)
{
 uint uVar1;
 char cVar2;
 uint uVar3;
 undefined1 uVar4;
 char local_14 [8];
 cVar2 = sub_FFF59FB1();
 uVar4 = 0;
 if (cVar2 == 0) {
  uVar3 = 0;
 }
 else {
  uVar3 = (int)cVar2 + 2U & 0xff;
  for (; uVar1 = (uint)DAT_0000e8f4, uVar1 < uVar3; DAT_0000e8f4 = DAT_0000e8f4 + 1) {
   DAT_0000e8f3 = DAT_0000e8f4;
   if (uVar1 != 0) {
    if (uVar1 == 1) {
     sub_FFF56EFB(local_14,1);
     if (local_14[0] == '/') goto LAB_fff4fc77;
    }
    else {
     sub_FFF56ED0(local_14,DAT_0000e8f4 - 2);
     if (local_14[0] == '/') {
      uVar4 = 3;
     }
    }
LAB_fff4fc91:
    DAT_0000e8f4 = DAT_0000e8f4 + 1;
    DAT_00003e34 = DAT_00003e34 | 4;
    sub_FFF58559(uVar4,local_14);
    break;
   }
   sub_FFF56EFB(local_14,0);
   if (uVar3 == 3) {
    DAT_0000e8f4 = DAT_0000e8f4 + 1;
   }
   if (local_14[0] != '/') goto LAB_fff4fc91;
LAB_fff4fc77:
  }
 }
 if (DAT_0000e8f4 < uVar3) {
  return;
 }
 DAT_00003e30 = DAT_00003e30 & 0xfb;
 return;
}

/* @@ 0xFFF4FCBF sub_FFF4FCBF | 36B | ghidra | callers(0):  */
void sub_FFF4FCBF(void)
{
 byte local_8 [4];
 undefined1 *local_4;
 DAT_00003e36 = DAT_00003e36 | 0x40;
 sub_FFF12145(&local_4,local_8);
 sub_FFF58559(local_8[0] != 0,local_4);
 return;
}

/* @@ 0xFFF4FCE3 sub_FFF4FCE3 | 24B | ghidra | callers(0):  */
void sub_FFF4FCE3(void)
{
 DAT_00003e34 = DAT_00003e34 | 2;
 sub_FFF58574();
 return;
}

/* @@ 0xFFF4FCFB sub_FFF4FCFB | 39B | ghidra | callers(0):  */
void sub_FFF4FCFB(void)
{
 undefined1 auStack_18 [8];
 undefined1 auStack_10 [8];
 undefined1 auStack_8 [8];
 DAT_00003e36 = DAT_00003e36 | 0x20;
 sub_FFF4E033(auStack_18);
 sub_FFF4E06B(auStack_10);
 sub_FFF4E0A5(auStack_8);
 sub_FFF5852C(auStack_18);
 return;
}

/* @@ 0xFFF4FD22 sub_FFF4FD22 | 26B | ghidra | callers(0):  */
void sub_FFF4FD22(void)
{
 undefined1 *local_4;
 DAT_00003e36 = DAT_00003e36 | 0x10;
 sub_FFF1228B(&local_4);
 sub_FFF58559(1,local_4);
 return;
}

/* @@ 0xFFF4FD3C sub_FFF4FD3C | 85B | ghidra | callers(0):  */
void sub_FFF4FD3C(void)
{
 byte bVar1;
 undefined1 auStack_c [8];
 bVar1 = sub_FFF5A95C();
 if (bVar1 != 0) {
  DAT_0000e8f5 = DAT_0000e8f6;
  sub_FFF5A96E(auStack_c,(uint)DAT_0000e8f6);
  DAT_0000e8f6 = DAT_0000e8f6 + 1;
  DAT_00003e34 = DAT_00003e34 | 1;
  sub_FFF58559(1,auStack_c);
 }
 if (bVar1 <= DAT_0000e8f6) {
  DAT_00003e30 = DAT_00003e30 & 0xfe;
 }
 return;
}

/* @@ 0xFFF4FD91 sub_FFF4FD91 | 97B | ghidra | callers(0):  */
void sub_FFF4FD91(void)
{
 byte bVar1;
 undefined1 uVar2;
 char local_10 [8];
 bVar1 = sub_FFF5A965();
 if (bVar1 != 0) {
  DAT_0000e8f7 = DAT_0000e8f8;
  sub_FFF5A997(local_10,(uint)DAT_0000e8f8);
  uVar2 = 0;
  if (local_10[0] == '/') {
   uVar2 = 3;
  }
  DAT_0000e8f8 = DAT_0000e8f8 + 1;
  DAT_00003e35 = DAT_00003e35 | 0x80;
  sub_FFF58559(uVar2,local_10);
 }
 if (bVar1 <= DAT_0000e8f8) {
  DAT_00003e31 = DAT_00003e31 & 0x7f;
 }
 return;
}

/* @@ 0xFFF4FDF2 sub_FFF4FDF2 | 21B | ghidra | callers(0):  */
void sub_FFF4FDF2(void)
{
 DAT_00003e35 = DAT_00003e35 | 0x40;
 sub_FFF58559(0,&DAT_0000e8b5);
 return;
}

/* @@ 0xFFF4FE07 sub_FFF4FE07 | 846B | ghidra | callers(1): sub_FFF28C7C */
void sub_FFF4FE07(void)
{
 sub_FFF4FAE6();
 if ((_DAT_00003e34 == 0) && (DAT_00003e36 == '\0')) {
  DAT_00003e3a = 0;
  _DAT_00003e38 = 0;
  if ((DAT_00003e30 & 0x80) != 0) {
   DAT_00003e30 = DAT_00003e30 & 0x7f;
   sub_FFF4FB5A();
   return;
  }
  if ((DAT_00003e30 & 0x40) != 0) {
   DAT_00003e30 = DAT_00003e30 & 0xbf;
   sub_FFF4FB6E();
   return;
  }
  if ((DAT_00003e32 & 4) != 0) {
   DAT_00003e32 = DAT_00003e32 & 0xfb;
   sub_FFF4FD22();
   return;
  }
  if ((DAT_00003e32 & 0x80) != 0) {
   DAT_00003e32 = DAT_00003e32 & 0x7f;
   sub_FFF4FB82();
   return;
  }
  if ((DAT_00003e30 & 0x20) != 0) {
   DAT_00003e30 = DAT_00003e30 & 0xdf;
   sub_FFF4FBA4();
   return;
  }
  if ((DAT_00003e30 & 0x10) != 0) {
   sub_FFF4FBC0();
   return;
  }
  if ((DAT_00003e30 & 8) != 0) {
   DAT_00003e30 = DAT_00003e30 & 0xf7;
   sub_FFF4FC0A();
   return;
  }
  if ((DAT_00003e30 & 4) != 0) {
   sub_FFF4FC1E();
   return;
  }
  if ((DAT_00003e32 & 0x40) != 0) {
   DAT_00003e32 = DAT_00003e32 & 0xbf;
   sub_FFF4FCBF();
   return;
  }
  if ((DAT_00003e31 & 0x40) != 0) {
   DAT_00003e31 = DAT_00003e31 & 0xbf;
   sub_FFF4FDF2();
   return;
  }
  if ((DAT_00003e30 & 2) != 0) {
   DAT_00003e30 = DAT_00003e30 & 0xfd;
   sub_FFF4FCE3();
   return;
  }
  if ((((DAT_00003e32 & 0x20) != 0) || ((DAT_00003e32 & 0x10) != 0)) || ((DAT_00003e32 & 8) != 0))
  {
   DAT_00003e32 = DAT_00003e32 & 199;
   sub_FFF4FCFB();
   return;
  }
  if ((DAT_00003e30 & 1) != 0) {
   sub_FFF4FD3C();
   return;
  }
  if ((DAT_00003e31 & 0x80) != 0) {
   sub_FFF4FD91();
   return;
  }
 }
 return;
}

/* @@ 0xFFF4FEBC sub_FFF4FEBC | 27B | ghidra | callers(2): sub_FFF50063, sub_FFF50320 */
undefined4 sub_FFF4FEBC(void)
{
 undefined4 uVar1;
 uVar1 = 0;
 if (((DAT_0000c320 == '\0') && (DAT_0000c321 == '\x03')) && (DAT_0000c322 == '\x01')) {
  uVar1 = 1;
 }
 return uVar1;
}

/* @@ 0xFFF4FED7 sub_FFF4FED7 | 10B | ghidra | callers(5): sub_FFF0911D, sub_FFF3B037, sub_FFF3BF6F, sub_FFF3C0ED, sub_FFF50320 */
void sub_FFF4FED7(void)
{
 DAT_0000e92c = 0;
 return;
}

/* @@ 0xFFF4FEE1 sub_FFF4FEE1 | 95B | ghidra | callers(0):  */
void sub_FFF4FEE1(char param_1)
{
 byte bVar1;
 if (param_1 == '\x01') {
  bVar1 = DAT_0000e92c & 0x7f;
  if (DAT_0000c320 == '\x02') {
   if (DAT_0000c321 == '\x02') {
    DAT_0000c321 = 0;
    DAT_0000e92c = bVar1 | 0x40;
    return;
   }
  }
  else if ((DAT_0000e92c & 0x40) != 0) {
   DAT_0000c321 = 2;
   DAT_0000e92c = DAT_0000e92c & 0x3f;
   return;
  }
 }
 else {
  bVar1 = DAT_0000e92c;
  if (param_1 == '\x02') {
   bVar1 = DAT_0000e92c & 0xbf;
   if (DAT_0000c321 == '\x02') {
    if (DAT_0000c320 == '\x02') {
     DAT_0000c320 = 0;
     DAT_0000e92c = bVar1 | 0x80;
     return;
    }
   }
   else if ((DAT_0000e92c & 0x80) != 0) {
    DAT_0000c320 = '\x02';
    bVar1 = DAT_0000e92c & 0x3f;
   }
  }
 }
 DAT_0000e92c = bVar1;
 return;
}

/* @@ 0xFFF4FF40 sub_FFF4FF40 | 26B | ghidra | callers(3): sub_FFF4F3B3, sub_FFF504F8, sub_FFF54F27 */
char sub_FFF4FF40(char param_1)
{
 char cVar1;
 cVar1 = '\0';
 if (param_1 == DAT_0000c321) {
  cVar1 = '\x02';
 }
 return (param_1 == DAT_0000c320) + cVar1;
}

/* @@ 0xFFF4FF5A sub_FFF4FF5A | 53B | ghidra | callers(1): sub_FFF50063 */
undefined1 sub_FFF4FF5A(char param_1)
{
 char *pcVar1;
 undefined1 uVar2;
 pcVar1 = &DAT_0000c321;
 if (param_1 == '\x01') {
  pcVar1 = &DAT_0000c320;
 }
 if (*pcVar1 == '\x01') {
  uVar2 = DAT_0000c324;
 }
 else if (*pcVar1 == '\x03') {
  uVar2 = DAT_0000c34b;
 }
 else {
  uVar2 = DAT_0000c323;
 }
 return uVar2;
}

/* @@ 0xFFF4FF8F sub_FFF4FF8F | 212B | ghidra | callers(2): sub_FFF50063, sub_FFF50320 */
void sub_FFF4FF8F(char param_1,char param_2)
{
 char cVar1;
 uint3 uVar2;
 char *pcVar3;
 undefined1 *puVar4;
 byte bVar5;
 uint3 uVar6;
 pcVar3 = &DAT_0000c321;
 if (param_1 == '\x01') {
  pcVar3 = &DAT_0000c320;
 }
 cVar1 = *pcVar3;
 if (cVar1 == '\x02') {
  uVar6 = 1;
LAB_fff4fff0:
  bVar5 = 1;
 }
 else {
  if (cVar1 == '\x01') {
   uVar2 = (uint3)DAT_0000c324;
   uVar6 = 0;
   bVar5 = 2;
   puVar4 = &DAT_0000c324;
   goto LAB_fff50008;
  }
  if (cVar1 == '\x03') {
   uVar6 = 2;
   bVar5 = 0;
   uVar2 = 3;
   if (DAT_0000c34b == '\0') {
    uVar2 = 2;
   }
   puVar4 = &DAT_0000c34b;
   goto LAB_fff50008;
  }
  uVar6 = 0;
  bVar5 = 0;
  if (param_2 != '\0') goto LAB_fff4fff0;
 }
 uVar2 = 3;
 if (DAT_0000c323 == '\0') {
  uVar2 = 2;
 }
 puVar4 = &DAT_0000c323;
LAB_fff50008:
 if (param_1 == '\x01') {
  sub_FFF52C3D(uVar6,bVar5,uVar2);
  DAT_0000e90f = *puVar4;
  DAT_0000e911 = (char)uVar6;
  DAT_0000e910 = DAT_0000c320;
  DAT_0000e912 = bVar5;
  return;
 }
 sub_FFF52CFE(uVar6,bVar5,uVar2);
 DAT_0000e913 = *puVar4;
 DAT_0000e914 = DAT_0000c321;
 DAT_0000e915 = (char)uVar6;
 DAT_0000e916 = bVar5;
 return;
}

/* @@ 0xFFF50063 sub_FFF50063 | 563B | ghidra | callers(1): sub_FFF504F8 */
void sub_FFF50063(void)
{
 uint uVar1;
 bool bVar2;
 bool bVar3;
 bool bVar4;
 bool bVar5;
 bool bVar6;
 bool bVar7;
 bool bVar8;
 byte bVar9;
 int iVar10;
 char cVar11;
 char cVar16;
 uint uVar12;
 int iVar13;
 int iVar14;
 undefined4 uVar15;
 cVar11 = DAT_0000e90f;
 bVar3 = false;
 bVar8 = false;
 bVar4 = false;
 bVar6 = false;
 bVar5 = false;
 bVar7 = false;
 if ((DAT_0000e910 != DAT_0000c320) || (cVar16 = sub_FFF4FF5A('\x01'), cVar11 != cVar16)) {
  bVar3 = true;
  if ((DAT_0000e914 == '\x02') && (DAT_0000c320 == '\x02')) {
   bVar5 = true;
  }
  else if ((DAT_0000e910 == '\x02') && (DAT_0000c320 != '\x02')) {
   bVar4 = true;
  }
 }
 cVar11 = DAT_0000e913;
 if ((DAT_0000e914 != DAT_0000c321) || (cVar16 = sub_FFF4FF5A('\x02'), cVar11 != cVar16)) {
  bVar6 = true;
  if ((DAT_0000e910 == '\x02') && (DAT_0000c321 == '\x02')) {
   bVar8 = true;
  }
  else if ((DAT_0000e914 == '\x02') && (DAT_0000c321 != '\x02')) {
   bVar7 = true;
  }
 }
 uVar12 = sub_FFF54F43();
 uVar1 = (uint)DAT_0000e917;
 iVar13 = sub_FFF52E6D();
 bVar2 = true;
 bVar9 = DAT_00088274;
 if (((bVar9 & 0x80) == 0) || (bVar9 = DAT_00088274, (bVar9 & 4) == 0)) {
  iVar13 = 1;
 }
 iVar14 = sub_FFF52E75();
 bVar9 = DAT_0008826c;
 if (((bVar9 & 0x80) == 0) || (bVar9 = DAT_0008826c, (bVar9 & 4) == 0)) {
  iVar14 = 1;
 }
 if ((bVar3) && (bVar6)) {
  iVar10 = iVar14;
  if (iVar13 == 0) {
joined_r0xfff5015f:
   if (iVar10 == 0) goto LAB_fff50160;
  }
 }
 else {
  iVar10 = iVar13;
  if ((bVar3) || ((iVar10 = iVar14, bVar6 || (iVar10 = iVar13, uVar12 != uVar1))))
  goto joined_r0xfff5015f;
LAB_fff50160:
  bVar2 = false;
 }
 if (bVar2) {
  return;
 }
 if (bVar3) {
  if (bVar4) {
   if (DAT_0000e918 == '\0') {
    sub_FFF46306();
    sub_FFF503AE('\x01','\x01');
    DAT_0000e918 = '\x01';
    goto LAB_fff501f5;
   }
   iVar13 = sub_FFF4FEBC();
   sub_FFF4FF8F('\x01',iVar13 != 0);
   sub_FFF50296('\x01');
   sub_FFF502BD();
  }
  else {
   if (bVar5) {
    sub_FFF52B27(DAT_0000e916,'\0');
   }
   iVar13 = sub_FFF4FEBC();
   sub_FFF4FF8F('\x01',iVar13 != 0);
   sub_FFF50296('\x01');
   sub_FFF502BD();
   if (DAT_0000e910 == '\x02') {
    sub_FFF503AE('\x01','\x01');
   }
  }
  DAT_0000e918 = '\0';
 }
LAB_fff501f5:
 if (bVar6) {
  if (bVar7) {
   if (DAT_0000e919 == '\0') {
    sub_FFF46306();
    sub_FFF503AE('\x02','\x01');
    DAT_0000e919 = '\x01';
    goto LAB_fff5026c;
   }
   sub_FFF4FF8F('\x02','\0');
   sub_FFF50296('\x02');
   sub_FFF502BD();
  }
  else {
   if (bVar8) {
    sub_FFF52B27(DAT_0000e912,'\0');
   }
   sub_FFF4FF8F('\x02','\0');
   sub_FFF50296('\x02');
   sub_FFF502BD();
   if (DAT_0000e914 == '\x02') {
    sub_FFF503AE('\x02','\x01');
   }
  }
  DAT_0000e919 = '\0';
 }
LAB_fff5026c:
 if (uVar12 != uVar1) {
  uVar15 = sub_FFF54F43();
  DAT_0000e917 = (byte)uVar15;
  iVar13 = sub_FFF4FEBC();
  sub_FFF4FF8F('\x01',iVar13 != 0);
  sub_FFF502BD();
 }
 return;
}

/* @@ 0xFFF50296 sub_FFF50296 | 39B | ghidra | callers(1): sub_FFF50063 */
void sub_FFF50296(char param_1)
{
 char cVar1;
 char *pcVar2;
 pcVar2 = &DAT_0000e914;
 if (param_1 == '\x01') {
  pcVar2 = &DAT_0000e910;
 }
 cVar1 = *pcVar2;
 if (cVar1 == '\x02') {
  sub_FFF502D9();
  sub_FFF50431();
  return;
 }
 if (cVar1 == '\x03') {
  sub_FFF502C1();
  return;
 }
 if (cVar1 == '\x01') {
  sub_FFF50306();
  return;
 }
 return;
}

/* @@ 0xFFF502BD sub_FFF502BD | 4B | ghidra | callers(2): sub_FFF50063, sub_FFF50320 */
void sub_FFF502BD(void)
{
 DAT_00000db8 = 0;
 _DAT_000042ba = 0;
 _DAT_000042be = 0;
 DAT_000042c0 = 0;
 return;
}

/* @@ 0xFFF502C1 sub_FFF502C1 | 24B | ghidra | callers(2): sub_FFF50296, sub_FFF50320 */
void sub_FFF502C1(void)
{
 DAT_00000e90 = 0;
 DAT_00000e8c = 0;
 return;
}

