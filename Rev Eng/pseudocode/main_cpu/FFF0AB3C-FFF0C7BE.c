/* @@ 0xFFF0AB3C sub_FFF0AB3C | 91B | ghidra | callers(2): sub_FFF0B146, sub_FFF0B1DC */
undefined1 * sub_FFF0AB3C(undefined1 *param_1,uint *param_2)
{
 char *pcVar1;
 undefined1 *puVar2;
 undefined4 extraout_R3;
 undefined4 extraout_R4;
 undefined4 uVar3;
 uVar3 = 0xfff0ab47;
 pcVar1 = sub_FFF0A9AF(param_1,*param_2,'\x01');
 pcVar1 = sub_FFF0A9E5(pcVar1,'\x01',extraout_R3,extraout_R4,
            CONCAT13(*(undefined1 *)(param_2 + 1),(int3)uVar3));
 puVar2 = (undefined1 *)sub_FFF0AA3B((int)pcVar1);
 puVar2 = sub_FFF0AA62(puVar2,(uint)*(byte *)((int)param_2 + 7));
 pcVar1 = sub_FFF0AA62(puVar2,(uint)*(byte *)(param_2 + 2));
 pcVar1 = sub_FFF0AA8C(pcVar1,(uint)*(byte *)((int)param_2 + 9),
            (*(byte *)((int)param_2 + 6) & 0x80) != 0,
            (*(byte *)((int)param_2 + 5) & 1) != 0);
 puVar2 = sub_FFF0AAB4(pcVar1,*(byte *)((int)param_2 + 0xe));
 puVar2 = sub_FFF0AAC6(puVar2,*(uint *)((int)param_2 + 10));
 puVar2 = sub_FFF0AAE7(puVar2,(byte *)((int)param_2 + 0xf));
 puVar2 = sub_FFF0AAE7(puVar2,(byte *)((int)param_2 + 0x16));
 puVar2 = sub_FFF0AAE7(puVar2,(byte *)((int)param_2 + 0x1d));
 return puVar2;
}

/* @@ 0xFFF0AB97 sub_FFF0AB97 | 50B | ghidra | callers(9): sub_FFF0ABEF, sub_FFF0AC11, sub_FFF0AC37, sub_FFF0AC49, sub_FFF0AC5C */
undefined1 * sub_FFF0AB97(undefined1 param_1,char param_2)
{
 DAT_00008a44 = 0xfe;
 DAT_00008a45 = 0xfe;
 if (param_2 == -1) {
  param_2 = DAT_000089c3;
 }
 DAT_00008a46 = param_2;
 DAT_00008a47 = DAT_0000c31d;
 DAT_00008a48 = param_1;
 return &DAT_00008a49;
}

/* @@ 0xFFF0ABC9 sub_FFF0ABC9 | 4B | ghidra | callers(0):  */
void sub_FFF0ABC9(undefined1 *param_1)
{
 *param_1 = 0xfd;
 return;
}

/* @@ 0xFFF0ABCD sub_FFF0ABCD | 18B | ghidra | callers(4): sub_FFF0B238, sub_FFF0B270, sub_FFF0B29E, sub_FFF0B3EB */
undefined1 * sub_FFF0ABCD(undefined1 *param_1,byte param_2)
{
 uint uVar1;
 uVar1 = sub_FFF1A9C9((uint)param_2);
 *param_1 = (char)uVar1;
 return param_1 + 1;
}

/* @@ 0xFFF0ABDF sub_FFF0ABDF | 16B | ghidra | callers(14): sub_FFF0AE55, sub_FFF0AEC3, sub_FFF0AECE, sub_FFF0AED9, sub_FFF0AEE4 */
undefined1 * sub_FFF0ABDF(undefined1 *param_1,uint param_2)
{
 sub_FFF1A9E2(param_1,param_2 & 0xff);
 return param_1 + 2;
}

/* @@ 0xFFF0ABEF sub_FFF0ABEF | 38B | ghidra | callers(9): sub_FFF070F8, sub_FFF0AC11, sub_FFF0AC37, sub_FFF0AC49, sub_FFF0AC5C */
void sub_FFF0ABEF(void)
{
 undefined1 *puVar1;
 char *pcVar2;
 puVar1 = sub_FFF0AB97(0,'\0');
 pcVar2 = sub_FFF0A9AF(puVar1,DAT_0000084c,DAT_0000c31f == '\0');
 sub_FFF0ABC9(pcVar2);
 return;
}

/* @@ 0xFFF0AC11 sub_FFF0AC11 | 42B | ghidra | callers(1): sub_FFF070F8 */
void sub_FFF0AC11(void)
{
 undefined1 *puVar1;
 char *pcVar2;
 undefined4 extraout_R3;
 undefined4 uVar3;
 uVar3 = 0xfff0ac18;
 puVar1 = sub_FFF0AB97(1,'\0');
 pcVar2 = sub_FFF0A9E5(puVar1,DAT_0000c31f == '\0',extraout_R3,&DAT_0000c2b3,
            CONCAT13(DAT_0000d5c5,(int3)uVar3));
 sub_FFF0ABC9(pcVar2);
 return;
}

/* @@ 0xFFF0AC37 sub_FFF0AC37 | 22B | ghidra | callers(1): sub_FFF070F8 */
void sub_FFF0AC37(void)
{
 undefined1 *puVar1;
 puVar1 = sub_FFF0AB97(0x1c,'\x01');
 *puVar1 = 0;
 puVar1 = (undefined1 *)sub_FFF0B6A4((int)(puVar1 + 1));
 sub_FFF0ABC9(puVar1);
 return;
}

/* @@ 0xFFF0AC49 sub_FFF0AC49 | 23B | ghidra | callers(1): sub_FFF070F8 */
void sub_FFF0AC49(void)
{
 undefined1 *puVar1;
 char *pcVar2;
 puVar1 = sub_FFF0AB97(0x1c,'\x01');
 *puVar1 = 3;
 pcVar2 = sub_FFF0B6D1(puVar1 + 1);
 sub_FFF0ABC9(pcVar2);
 return;
}

/* @@ 0xFFF0AC5C sub_FFF0AC5C | 34B | ghidra | callers(1): sub_FFF070F8 */
void sub_FFF0AC5C(void)
{
 undefined1 *puVar1;
 byte *pbVar2;
 puVar1 = sub_FFF0AB97(0x20,DAT_00008a43);
 *puVar1 = 0;
 puVar1[1] = 1;
 pbVar2 = sub_FFF0B833(puVar1 + 2);
 sub_FFF0ABC9(pbVar2);
 return;
}

/* @@ 0xFFF0AC7A sub_FFF0AC7A | 34B | ghidra | callers(1): sub_FFF070F8 */
void sub_FFF0AC7A(void)
{
 undefined1 *puVar1;
 puVar1 = sub_FFF0AB97(0x20,DAT_00008a43);
 *puVar1 = 1;
 puVar1[1] = 1;
 puVar1 = sub_FFF0B8D1(puVar1 + 2);
 sub_FFF0ABC9(puVar1);
 return;
}

/* @@ 0xFFF0AC98 sub_FFF0AC98 | 34B | ghidra | callers(1): sub_FFF070F8 */
void sub_FFF0AC98(void)
{
 undefined1 *puVar1;
 byte *pbVar2;
 puVar1 = sub_FFF0AB97(0x20,DAT_00008a43);
 *puVar1 = 2;
 puVar1[1] = 1;
 pbVar2 = sub_FFF0B941(puVar1 + 2);
 sub_FFF0ABC9(pbVar2);
 return;
}

/* @@ 0xFFF0ACB6 sub_FFF0ACB6 | 4B | ghidra | callers(1): sub_FFF0BDC3 */
void sub_FFF0ACB6(void)
{
 undefined1 *puVar1;
 puVar1 = sub_FFF0AB97(0xfb,-1);
 sub_FFF0ABC9(puVar1);
 return;
}

/* @@ 0xFFF0ACBA sub_FFF0ACBA | 18B | ghidra | callers(2): sub_FFF0ACB6, sub_FFF0BDFB */
void sub_FFF0ACBA(void)
{
 undefined1 *puVar1;
 puVar1 = sub_FFF0AB97(0xfa,-1);
 sub_FFF0ABC9(puVar1);
 return;
}

/* @@ 0xFFF0ACC8 sub_FFF0ACC8 | 91B | ghidra | callers(0):  */
void sub_FFF0ACC8(undefined1 *param_1)
{
 uint uVar1;
 char *pcVar2;
 int iVar3;
 if ((DAT_0000d3be & 0x80) != 0) {
  sub_FFF299C5(&DAT_0000af1f);
  DAT_0000084c = DAT_0000af20;
 }
 uVar1 = sub_FFF0E540(DAT_0000084c);
 iVar3 = (uVar1 & 0x7f) * 8;
 pcVar2 = sub_FFF0A9AF(param_1,*(uint *)(iVar3 + 0x66c),'\x01');
 *pcVar2 = '-';
 sub_FFF0A9AF(pcVar2 + 1,*(uint *)(iVar3 + 0x670),'\x01');
 return;
}

/* @@ 0xFFF0AD23 sub_FFF0AD23 | 30B | ghidra | callers(0):  */
char * sub_FFF0AD23(undefined1 *param_1)
{
 char *pcVar1;
 if ((DAT_0000d3be & 0x80) == 0) {
  pcVar1 = sub_FFF0A9AF(param_1,DAT_0000084c,'\x01');
  return pcVar1;
 }
 *param_1 = 0xff;
 return param_1 + 1;
}

/* @@ 0xFFF0AD41 sub_FFF0AD41 | 43B | ghidra | callers(0):  */
char * sub_FFF0AD41(undefined1 *param_1,undefined4 param_2,undefined4 param_3)
{
 char *pcVar1;
 undefined3 in_stack_fffffffd;
 if ((DAT_0000d3be & 0x80) == 0) {
  pcVar1 = sub_FFF0A9E5(param_1,'\x01',param_3,param_1,CONCAT13(DAT_0000d5c5,in_stack_fffffffd));
 }
 else {
  pcVar1 = param_1 + 1;
  *param_1 = 0xff;
 }
 return pcVar1;
}

/* @@ 0xFFF0AD6C sub_FFF0AD6C | 39B | ghidra | callers(0):  */
undefined1 * sub_FFF0AD6C(undefined1 *param_1)
{
 uint uVar1;
 undefined1 *puVar2;
 if ((DAT_0000d3be & 0x80) == 0) {
  uVar1 = sub_FFF3F3F3();
  puVar2 = sub_FFF0AAC6(param_1,uVar1);
 }
 else {
  puVar2 = param_1 + 1;
  *param_1 = 0xff;
 }
 return puVar2;
}

/* @@ 0xFFF0AD93 sub_FFF0AD93 | 93B | ghidra | callers(0):  */
char * sub_FFF0AD93(char *param_1)
{
 int iVar1;
 char cVar2;
 if (((DAT_0000bf33 == '\0') &&
   ((((DAT_0000d408 & 0x80) != 0 || ((DAT_0000d408 & 0x40) == 0)) ||
   (iVar1 = sub_FFF2B06D(DAT_0000d409), iVar1 != 0)))) && ((DAT_0000d3be & 0x40) != 0)) {
  *param_1 = (DAT_0000d3be & 0x40) != 0;
 }
 else {
  cVar2 = (char)((DAT_0000d5c6 & 7) >> 1);
  if ((DAT_0000d5c6 & 6) != 0) {
   cVar2 = cVar2 + '\x10';
  }
  *param_1 = cVar2;
 }
 return param_1 + 1;
}

/* @@ 0xFFF0ADF0 sub_FFF0ADF0 | 63B | ghidra | callers(0):  */
undefined1 * sub_FFF0ADF0(undefined1 *param_1)
{
 uint uVar1;
 byte bVar2;
 if ((DAT_0000d407 & 0xc0) == 0) {
  *param_1 = 0;
 }
 else {
  uVar1 = 0xc;
  if (DAT_0000d407 >> 6 != 2) {
   bVar2 = sub_FFF1D6DD();
   uVar1 = (uint)(byte)((&DAT_0000c177)[bVar2] + 1);
  }
  uVar1 = sub_FFF1A9C9(uVar1);
  *param_1 = (char)uVar1;
 }
 return param_1 + 1;
}

/* @@ 0xFFF0AE2F sub_FFF0AE2F | 38B | ghidra | callers(0):  */
byte * sub_FFF0AE2F(byte *param_1)
{
 char cVar2;
 undefined4 uVar1;
 cVar2 = sub_FFF4382A('\x01');
 if (cVar2 == '\0') {
  uVar1 = sub_FFF18BBE();
  *param_1 = (byte)uVar1 | DAT_0000d5b0;
 }
 else {
  *param_1 = 0;
 }
 return param_1 + 1;
}

/* @@ 0xFFF0AE55 sub_FFF0AE55 | 73B | ghidra | callers(0):  */
void sub_FFF0AE55(undefined1 *param_1)
{
 uint uVar1;
 uVar1 = sub_FFF357DF('\0');
 sub_FFF0ABDF(param_1,uVar1);
 return;
}

/* @@ 0xFFF0AE59 sub_FFF0AE59 | 31B | ghidra | callers(0):  */
undefined1 * sub_FFF0AE59(undefined1 *param_1)
{
 char cVar1;
 cVar1 = sub_FFF4382A('\x01');
 if (cVar1 == '\0') {
  *param_1 = DAT_0000d5b1;
 }
 else {
  *param_1 = 0;
 }
 return param_1 + 1;
}

/* @@ 0xFFF0AE78 sub_FFF0AE78 | 4B | ghidra | callers(0):  */
void sub_FFF0AE78(undefined1 *param_1)
{
 uint uVar1;
 uVar1 = sub_FFF357DF('\x01');
 sub_FFF0ABDF(param_1,uVar1);
 return;
}

/* @@ 0xFFF0AE7C sub_FFF0AE7C | 4B | ghidra | callers(0):  */
void sub_FFF0AE7C(undefined1 *param_1)
{
 uint uVar1;
 uVar1 = sub_FFF357DF('\x02');
 sub_FFF0ABDF(param_1,uVar1);
 return;
}

/* @@ 0xFFF0AE80 sub_FFF0AE80 | 3B | ghidra | callers(0):  */
void sub_FFF0AE80(undefined1 *param_1)
{
 uint uVar1;
 uVar1 = sub_FFF357DF('\x03');
 sub_FFF0ABDF(param_1,uVar1);
 return;
}

/* @@ 0xFFF0AE83 sub_FFF0AE83 | 3B | ghidra | callers(0):  */
void sub_FFF0AE83(undefined1 *param_1)
{
 uint uVar1;
 uVar1 = sub_FFF357DF('\x04');
 sub_FFF0ABDF(param_1,uVar1);
 return;
}

/* @@ 0xFFF0AE86 sub_FFF0AE86 | 3B | ghidra | callers(0):  */
void sub_FFF0AE86(undefined1 *param_1)
{
 uint uVar1;
 uVar1 = sub_FFF357DF('\x05');
 sub_FFF0ABDF(param_1,uVar1);
 return;
}

/* @@ 0xFFF0AE89 sub_FFF0AE89 | 21B | ghidra | callers(0):  */
void sub_FFF0AE89(undefined1 *param_1)
{
 uint uVar1;
 uVar1 = sub_FFF357DF('\x06');
 sub_FFF0ABDF(param_1,uVar1);
 return;
}

/* @@ 0xFFF0AE9E sub_FFF0AE9E | 13B | ghidra | callers(0):  */
undefined1 * sub_FFF0AE9E(undefined1 *param_1)
{
 *param_1 = 0x88;
 return param_1 + 1;
}

/* @@ 0xFFF0AEAB sub_FFF0AEAB | 24B | ghidra | callers(0):  */
undefined1 * sub_FFF0AEAB(undefined1 *param_1)
{
 *param_1 = (&DAT_fff98163)[(DAT_0000d600 & 0x20) != 0];
 return param_1 + 1;
}

/* @@ 0xFFF0AEC3 sub_FFF0AEC3 | 11B | ghidra | callers(0):  */
void sub_FFF0AEC3(undefined1 *param_1)
{
 sub_FFF0ABDF(param_1,(uint)DAT_0000d5bb);
 return;
}

/* @@ 0xFFF0AECE sub_FFF0AECE | 11B | ghidra | callers(0):  */
void sub_FFF0AECE(undefined1 *param_1)
{
 sub_FFF0ABDF(param_1,(uint)DAT_0000d5bd);
 return;
}

/* @@ 0xFFF0AED9 sub_FFF0AED9 | 11B | ghidra | callers(0):  */
void sub_FFF0AED9(undefined1 *param_1)
{
 sub_FFF0ABDF(param_1,(uint)DAT_0000d5be);
 return;
}

/* @@ 0xFFF0AEE4 sub_FFF0AEE4 | 24B | ghidra | callers(0):  */
void sub_FFF0AEE4(undefined1 *param_1)
{
 byte bVar2;
 uint uVar1;
 bVar2 = sub_FFF10D4C();
 uVar1 = sub_FFF0730B((uint)bVar2,0,0xf);
 sub_FFF0ABDF(param_1,uVar1);
 return;
}

/* @@ 0xFFF0AEFC sub_FFF0AEFC | 39B | ghidra | callers(0):  */
void sub_FFF0AEFC(undefined1 *param_1)
{
 uint uVar1;
 uVar1 = sub_FFF0730B((DAT_0000c0d3 - 300) / 5 & 0xff,0,0x78);
 sub_FFF0ABDF(param_1,uVar1);
 return;
}

/* @@ 0xFFF0AF23 sub_FFF0AF23 | 11B | ghidra | callers(0):  */
void sub_FFF0AF23(undefined1 *param_1)
{
 sub_FFF0ABDF(param_1,(uint)DAT_0000d5bc);
 return;
}

/* @@ 0xFFF0AF2E sub_FFF0AF2E | 11B | ghidra | callers(0):  */
void sub_FFF0AF2E(undefined1 *param_1)
{
 sub_FFF0ABDF(param_1,(uint)DAT_0000c0d1);
 return;
}

/* @@ 0xFFF0AF39 sub_FFF0AF39 | 11B | ghidra | callers(0):  */
void sub_FFF0AF39(undefined1 *param_1)
{
 sub_FFF0ABDF(param_1,(uint)DAT_0000c0d2);
 return;
}

/* @@ 0xFFF0AF44 sub_FFF0AF44 | 19B | ghidra | callers(0):  */
void sub_FFF0AF44(undefined1 *param_1)
{
 char cVar1;
 cVar1 = sub_FFF214F3('\0');
 sub_FFF0ABDF(param_1,(int)cVar1);
 return;
}

/* @@ 0xFFF0AF57 sub_FFF0AF57 | 107B | ghidra | callers(0):  */
void sub_FFF0AF57(undefined1 *param_1)
{
 uint uVar1;
 uVar1 = sub_FFF0730B((uint)DAT_0000c413,0,10);
 sub_FFF0ABDF(param_1,uVar1);
 return;
}

/* @@ 0xFFF0AF5D sub_FFF0AF5D | 6B | ghidra | callers(0):  */
void sub_FFF0AF5D(undefined1 *param_1)
{
 uint uVar1;
 uVar1 = sub_FFF0730B((uint)DAT_0000c41c,0x14,0x82);
 sub_FFF0ABDF(param_1,uVar1);
 return;
}

/* @@ 0xFFF0AF63 sub_FFF0AF63 | 6B | ghidra | callers(0):  */
void sub_FFF0AF63(undefined1 *param_1)
{
 uint uVar1;
 uVar1 = sub_FFF0730B((uint)DAT_0000c414,0,0xff);
 sub_FFF0ABDF(param_1,uVar1);
 return;
}

/* @@ 0xFFF0AF69 sub_FFF0AF69 | 6B | ghidra | callers(0):  */
void sub_FFF0AF69(undefined1 *param_1)
{
 uint uVar1;
 uVar1 = sub_FFF0730B((uint)DAT_0000c2b4,0,0xff);
 sub_FFF0ABDF(param_1,uVar1);
 return;
}

/* @@ 0xFFF0AF6F sub_FFF0AF6F | 6B | ghidra | callers(0):  */
void sub_FFF0AF6F(undefined1 *param_1)
{
 uint uVar1;
 uVar1 = sub_FFF0730B((uint)DAT_0000c419,0,0xff);
 sub_FFF0ABDF(param_1,uVar1);
 return;
}

/* @@ 0xFFF0AF75 sub_FFF0AF75 | 6B | ghidra | callers(0):  */
void sub_FFF0AF75(undefined1 *param_1)
{
 uint uVar1;
 uVar1 = sub_FFF0730B((uint)DAT_0000c41a,0,0xff);
 sub_FFF0ABDF(param_1,uVar1);
 return;
}

/* @@ 0xFFF0AF7B sub_FFF0AF7B | 6B | ghidra | callers(0):  */
void sub_FFF0AF7B(undefined1 *param_1)
{
 uint uVar1;
 uVar1 = sub_FFF0730B((uint)DAT_0000c326,0,0xff);
 sub_FFF0ABDF(param_1,uVar1);
 return;
}

/* @@ 0xFFF0AF81 sub_FFF0AF81 | 65B | ghidra | callers(0):  */
void sub_FFF0AF81(undefined1 *param_1)
{
 uint uVar1;
 uVar1 = sub_FFF0730B((uint)DAT_0000c327,0,0xff);
 sub_FFF0ABDF(param_1,uVar1);
 return;
}

/* @@ 0xFFF0AFC2 sub_FFF0AFC2 | 57B | ghidra | callers(0):  */
void sub_FFF0AFC2(undefined1 *param_1)
{
 uint uVar1;
 char *pcVar2;
 uint uVar3;
 pcVar2 = sub_FFF1A63C(0);
 uVar3 = ((int)*pcVar2 + (uint)DAT_00003467 + (int)DAT_00003468 & 0xff) * 0x100 + 0x80;
 uVar1 = (uint)DAT_00003467 * 2 + 1 & 0xff;
 if (uVar1 != 0) {
  uVar3 = uVar3 / uVar1;
 }
 sub_FFF0ABDF(param_1,uVar3 & 0xff);
 return;
}

/* @@ 0xFFF0AFC5 sub_FFF0AFC5 | 54B | ghidra | callers(0):  */
void sub_FFF0AFC5(undefined1 *param_1)
{
 uint uVar1;
 char *pcVar2;
 uint uVar3;
 pcVar2 = sub_FFF1A63C(1);
 uVar3 = ((int)*pcVar2 + (uint)DAT_00003467 + (int)DAT_00003468 & 0xff) * 0x100 + 0x80;
 uVar1 = (uint)DAT_00003467 * 2 + 1 & 0xff;
 if (uVar1 != 0) {
  uVar3 = uVar3 / uVar1;
 }
 sub_FFF0ABDF(param_1,uVar3 & 0xff);
 return;
}

/* @@ 0xFFF0AFFB sub_FFF0AFFB | 45B | ghidra | callers(0):  */
undefined1 * sub_FFF0AFFB(undefined1 *param_1)
{
 byte bVar1;
 bVar1 = sub_FFF36708(DAT_0000d5e9);
 *param_1 = *(undefined1 *)((int)&PTR_DAT_fff98191 + (uint)bVar1);
 return param_1 + 1;
}

/* @@ 0xFFF0B028 sub_FFF0B028 | 14B | ghidra | callers(0):  */
char * sub_FFF0B028(char *param_1)
{
 *param_1 = DAT_0000d5ff + '\x01';
 return param_1 + 1;
}

/* @@ 0xFFF0B036 sub_FFF0B036 | 15B | ghidra | callers(0):  */
int sub_FFF0B036(int param_1)
{
 *(bool *)param_1 = (DAT_0000c0cf & 2) != 0;
 return param_1 + 1;
}

/* @@ 0xFFF0B045 sub_FFF0B045 | 16B | ghidra | callers(0):  */
undefined1 * sub_FFF0B045(undefined1 *param_1)
{
 undefined1 uVar1;
 uVar1 = sub_FFF1ED5E();
 *param_1 = uVar1;
 return param_1 + 1;
}

/* @@ 0xFFF0B055 sub_FFF0B055 | 16B | ghidra | callers(0):  */
int sub_FFF0B055(int param_1)
{
 *(bool *)param_1 = DAT_0000c0d8 == '\x01';
 return param_1 + 1;
}

/* @@ 0xFFF0B065 sub_FFF0B065 | 22B | ghidra | callers(0):  */
int sub_FFF0B065(int param_1)
{
 *(bool *)param_1 = (DAT_0000d5c6 & 0x7f) >> 5 == 1;
 return param_1 + 1;
}

/* @@ 0xFFF0B07B sub_FFF0B07B | 22B | ghidra | callers(0):  */
int sub_FFF0B07B(int param_1)
{
 *(bool *)param_1 = (DAT_0000d5c6 & 0x7f) >> 5 == 2;
 return param_1 + 1;
}

/* @@ 0xFFF0B091 sub_FFF0B091 | 16B | ghidra | callers(0):  */
int sub_FFF0B091(int param_1)
{
 *(bool *)param_1 = (DAT_0000c0d0 & 0x40) != 0;
 return param_1 + 1;
}

/* @@ 0xFFF0B0A1 sub_FFF0B0A1 | 12B | ghidra | callers(0):  */
undefined1 * sub_FFF0B0A1(undefined1 *param_1)
{
 *param_1 = DAT_0000c2b3;
 return param_1 + 1;
}

/* @@ 0xFFF0B0AD sub_FFF0B0AD | 16B | ghidra | callers(0):  */
int sub_FFF0B0AD(int param_1)
{
 *(bool *)param_1 = (DAT_0000c0d0 & 0x80) != 0;
 return param_1 + 1;
}

/* @@ 0xFFF0B0BD sub_FFF0B0BD | 12B | ghidra | callers(0):  */
undefined1 * sub_FFF0B0BD(undefined1 *param_1)
{
 *param_1 = DAT_0000c0d5;
 return param_1 + 1;
}

/* @@ 0xFFF0B0C9 sub_FFF0B0C9 | 16B | ghidra | callers(0):  */
int sub_FFF0B0C9(int param_1)
{
 *(bool *)param_1 = DAT_0000c0d8 == '\x02';
 return param_1 + 1;
}

/* @@ 0xFFF0B0D9 sub_FFF0B0D9 | 22B | ghidra | callers(0):  */
int sub_FFF0B0D9(int param_1)
{
 *(bool *)param_1 = (DAT_0000d5c6 & 0x7f) >> 5 == 3;
 return param_1 + 1;
}

/* @@ 0xFFF0B0EF sub_FFF0B0EF | 16B | ghidra | callers(0):  */
int sub_FFF0B0EF(int param_1)
{
 *(bool *)param_1 = (DAT_0000c0d0 & 0x10) != 0;
 return param_1 + 1;
}

/* @@ 0xFFF0B0FF sub_FFF0B0FF | 14B | ghidra | callers(0):  */
undefined1 * sub_FFF0B0FF(undefined1 *param_1)
{
 *param_1 = DAT_0000c40b;
 return param_1 + 1;
}

/* @@ 0xFFF0B10D sub_FFF0B10D | 41B | ghidra | callers(0):  */
int sub_FFF0B10D(int param_1)
{
 byte bVar1;
 if (DAT_0000c2cc == '\0') {
  bVar1 = DAT_0000c0cf & 0x10;
 }
 else {
  bVar1 = DAT_0000c0cf & 8;
 }
 *(bool *)param_1 = bVar1 != 0;
 return param_1 + 1;
}

/* @@ 0xFFF0B136 sub_FFF0B136 | 16B | ghidra | callers(0):  */
undefined1 * sub_FFF0B136(undefined1 *param_1)
{
 *param_1 = (char)((DAT_0000d5c6 & 0x1f) >> 3);
 return param_1 + 1;
}

/* @@ 0xFFF0B146 sub_FFF0B146 | 150B | ghidra | callers(0):  */
char * sub_FFF0B146(undefined1 *param_1)
{
 uint uVar1;
 byte bVar6;
 uint uVar2;
 bool bVar7;
 undefined1 *puVar3;
 char *pcVar4;
 char *pcVar5;
 char *pcVar8;
 int iVar9;
 byte local_6c;
 uint auStack_6b [9];
 uint auStack_47 [9];
 char acStack_23 [19];
 *param_1 = DAT_000089c6;
 bVar6 = sub_FFF073D9(&DAT_000089c6);
 param_1[1] = DAT_000089c7;
 uVar1 = bVar6 - 1 & 0xff;
 param_1[2] = DAT_000089c8;
 uVar2 = sub_FFF0738E((ushort *)&DAT_000089c7);
 bVar7 = sub_FFF2AF36(uVar1,uVar2);
 if (bVar7) {
  pcVar4 = param_1 + 4;
  param_1[3] = -1;
 }
 else {
  sub_FFF2B1CD(uVar1,uVar2,&local_6c);
  bVar7 = sub_FFF2AF64(uVar1,uVar2);
  param_1[3] = ((local_6c & 0x40) != 0) * '\x10' + bVar7;
  puVar3 = (undefined1 *)sub_FFF0AB3C(param_1 + 4,auStack_6b);
  pcVar4 = (char *)sub_FFF0AB3C(puVar3,auStack_47);
  pcVar8 = acStack_23;
  pcVar5 = pcVar4;
  for (iVar9 = 0x10; iVar9 != 0; iVar9 = iVar9 + -1) {
   *pcVar5 = *pcVar8;
   pcVar5 = pcVar5 + 1;
   pcVar8 = pcVar8 + 1;
  }
  sub_FFF28053(pcVar4,'\x10',-4,-1);
  pcVar4 = pcVar4 + 0x10;
 }
 return pcVar4;
}

/* @@ 0xFFF0B1DC sub_FFF0B1DC | 58B | ghidra | callers(0):  */
void sub_FFF0B1DC(undefined1 *param_1)
{
 uint uVar1;
 byte local_2b;
 char local_2a;
 uint auStack_28 [9];
 *param_1 = DAT_000089c6;
 param_1[1] = DAT_000089c7;
 sub_FFF075B0(&DAT_000089c6);
 uVar1 = sub_FFF06BB6((uint)local_2b,local_2a);
 sub_FFF175AE(uVar1,(undefined1 *)auStack_28,0x24);
 sub_FFF0AB3C(param_1 + 2,auStack_28);
 return;
}

/* @@ 0xFFF0B216 sub_FFF0B216 | 34B | ghidra | callers(0):  */
byte * sub_FFF0B216(byte *param_1)
{
 uint uVar1;
 byte *pbVar2;
 byte *pbVar3;
 int iVar4;
 uVar1 = (uint)DAT_000089c6;
 *param_1 = DAT_000089c6;
 pbVar3 = sub_FFF17B85(uVar1);
 pbVar2 = param_1;
 for (iVar4 = 0x46; pbVar2 = pbVar2 + 1, iVar4 != 0; iVar4 = iVar4 + -1) {
  *pbVar2 = *pbVar3;
  pbVar3 = pbVar3 + 1;
 }
 return param_1 + 0x47;
}

/* @@ 0xFFF0B238 sub_FFF0B238 | 56B | ghidra | callers(0):  */
void sub_FFF0B238(undefined1 *param_1)
{
 char cVar1;
 cVar1 = sub_FFF0E487(DAT_0000d5f2 & 0xf,(DAT_0000d5f3 & 0x80) != 0);
 sub_FFF0ABCD(param_1,(&DAT_0000c142)[cVar1 * 3 + (uint)(DAT_0000d5f2 >> 4)]);
 return;
}

/* @@ 0xFFF0B270 sub_FFF0B270 | 46B | ghidra | callers(0):  */
void sub_FFF0B270(undefined1 *param_1)
{
 byte bVar1;
 bVar1 = sub_FFF0E479(DAT_0000d5f2 & 0xf);
 sub_FFF0ABCD(param_1,(&DAT_0000c17e)[(uint)bVar1 * 3 + (uint)DAT_0000d5ff]);
 return;
}

/* @@ 0xFFF0B29E sub_FFF0B29E | 47B | ghidra | callers(1): sub_FFF0B55D */
undefined1 * sub_FFF0B29E(undefined1 *param_1,char param_2,uint param_3)
{
 undefined1 *puVar1;
 if (param_2 == '\0') {
  puVar1 = sub_FFF0ABCD(param_1,*(&PTR_DAT_fff87280)[(param_3 & 0xffff) * 8]);
 }
 else {
  if (param_2 != '\x01') {
   return param_1;
  }
  puVar1 = sub_FFF0ABDF(param_1,(uint)(byte)*(&PTR_DAT_fff87280)[(param_3 & 0xffff) * 8]);
 }
 return puVar1;
}

/* @@ 0xFFF0B2CD sub_FFF0B2CD | 286B | ghidra | callers(1): sub_FFF0B55D */
undefined1 * sub_FFF0B2CD(undefined1 *param_1,char param_2,uint param_3)
{
 uint uVar1;
 undefined1 *puVar2;
 undefined *puVar3;
 undefined1 *puVar4;
 short *psVar5;
 uint uVar6;
 int iVar7;
 bool bVar8;
 iVar7 = (param_3 & 0xffff) * 0x24;
 psVar5 = *(short **)(&DAT_fff85b58 + iVar7);
 if (param_2 == '\x04') {
  if ((DAT_0000d3be & 0x80) != 0) {
   *param_1 = 0xff;
   return param_1 + 1;
  }
  uVar1 = sub_FFF3F3F3();
  puVar2 = sub_FFF0AAC6(param_1,uVar1);
 }
 else {
  if (param_2 != '\x05') {
   if (param_2 == '\a') {
    uVar1 = (uint)(byte)(&DAT_fff85b5c)[iVar7];
    if ((param_3 & 0xffff) == 0xe) {
     puVar4 = &DAT_0000c35b;
     puVar2 = param_1;
     for (uVar6 = uVar1; uVar6 != 0; uVar6 = uVar6 - 1) {
      *puVar2 = *puVar4;
      puVar2 = puVar2 + 1;
      puVar4 = puVar4 + 1;
     }
    }
    else {
     puVar2 = param_1;
     for (uVar6 = uVar1; uVar6 != 0; uVar6 = uVar6 - 1) {
      *puVar2 = *(undefined1 *)psVar5;
      puVar2 = puVar2 + 1;
      psVar5 = (short *)((int)psVar5 + 1);
     }
    }
    return param_1 + uVar1;
   }
   if (param_2 != '\r') {
    return param_1;
   }
   sub_FFF4311E();
   uVar1 = sub_FFF1A9C9((uint)DAT_0000d17b);
   *param_1 = (char)uVar1;
   sub_FFF1AA0A((int)(param_1 + 1),(uint)CONCAT11(DAT_0000d17c,DAT_0000d17d) * 10,3);
   param_1[4] = DAT_0000d17e == 'N';
   sub_FFF1A9E2(param_1 + 5,(uint)DAT_0000d17f);
   sub_FFF1AA0A((int)(param_1 + 7),(uint)CONCAT11(DAT_0000d180,DAT_0000d181) * 10,3);
   param_1[10] = DAT_0000d182 == 'E';
   if (DAT_0000d183 == 0x7fffffff) {
    *(undefined4 *)(param_1 + 0xb) = 0xffffffff;
   }
   else {
    bVar8 = (int)DAT_0000d183 < 0;
    if (bVar8) {
     uVar1 = -DAT_0000d183;
    }
    else {
     uVar1 = DAT_0000d183;
    }
    puVar3 = sub_FFF4A8FB(uVar1);
    sub_FFF1AA0A((int)(param_1 + 0xb),(uint)puVar3,3);
    param_1[0xe] = bVar8;
   }
   sub_FFF43139();
   return param_1 + 0xf;
  }
  puVar2 = sub_FFF0AAF5(param_1,*psVar5);
 }
 return puVar2;
}

/* @@ 0xFFF0B3EB sub_FFF0B3EB | 370B | ghidra | callers(1): sub_FFF0B55D */
byte * sub_FFF0B3EB(byte *param_1,char param_2,uint param_3)
{
 ushort *puVar1;
 uint uVar2;
 uint uVar3;
 byte *pbVar4;
 byte bVar5;
 short sVar7;
 int iVar6;
 bool bVar8;
 byte local_1c;
 byte local_1b;
 byte local_1a;
 undefined1 auStack_14 [4];
 byte local_10;
 byte local_f;
 uVar2 = param_3 & 0xffff;
 puVar1 = (ushort *)(&PTR_DAT_fff81d1c)[uVar2 * 8];
 if (param_2 == '\0') {
  if (((uVar2 == 0x101) && (DAT_0000c336 == '\0')) && (DAT_0000c410 == '\x02')) {
   bVar5 = 1;
  }
  else {
   bVar5 = *(byte *)puVar1;
  }
LAB_fff0b505:
  pbVar4 = sub_FFF0ABCD(param_1,bVar5);
  return pbVar4;
 }
 if (param_2 == '\x01') {
  pbVar4 = sub_FFF0ABDF(param_1,(uint)*(byte *)puVar1);
  return pbVar4;
 }
 if (param_2 == '\x02') {
  sub_FFF1A9E2(param_1,(uint)*puVar1);
  return param_1 + 2;
 }
 if (param_2 == '\x03') {
  sVar7 = *puVar1 * 5;
  bVar8 = sVar7 < 0;
  if (bVar8) {
   sVar7 = *puVar1 * -5;
  }
  uVar2 = sub_FFF1A9C9((int)sVar7 / 0x3c & 0xff);
  *param_1 = (byte)uVar2;
  uVar2 = sub_FFF1A9C9((int)sVar7 % 0x3c & 0xff);
  param_1[1] = (byte)uVar2;
  param_1[2] = bVar8;
  pbVar4 = param_1 + 2;
 }
 else if (param_2 == '\x06') {
  *param_1 = *(byte *)puVar1 & 0xf;
  *param_1 = *(&PTR_DAT_fff81d1c)[(uVar2 + 1) * 8] << 4 | *param_1;
  pbVar4 = param_1;
 }
 else if (param_2 == '\b') {
  uVar3 = sub_FFF1A9C9((uint)*(byte *)puVar1);
  pbVar4 = param_1 + 1;
  *param_1 = (byte)uVar3;
  uVar2 = sub_FFF1A9C9((uint)(byte)*(&PTR_DAT_fff81d1c)[(uVar2 + 1) * 8]);
  *pbVar4 = (byte)uVar2;
 }
 else {
  if (param_2 == '\t') {
   sub_FFF1AA0A((int)param_1,(uint)*puVar1 * 10,3);
   return param_1 + 3;
  }
  if (param_2 == '\n') {
   bVar5 = *(byte *)puVar1;
   if ((((DAT_0000af1c & 1) != 0) && ((DAT_0000af1d & 0x80) != 0)) && (bVar5 == 2)) {
    bVar5 = 1;
   }
   goto LAB_fff0b505;
  }
  if (param_2 == '\x0e') {
   iVar6 = (uVar2 - 0xac & 0xff) * 2;
   pbVar4 = param_1 + 1;
   *param_1 = (&DAT_0000c3ab)[iVar6];
   *pbVar4 = (&DAT_0000c3ac)[iVar6];
  }
  else if (param_2 == '\v') {
   sub_FFF395DA(&local_1c);
   uVar2 = sub_FFF1A9C9(0x14);
   *param_1 = (byte)uVar2;
   param_1[1] = local_1c;
   pbVar4 = param_1 + 3;
   param_1[2] = local_1b;
   *pbVar4 = local_1a;
  }
  else {
   if (param_2 != '\f') {
    return param_1;
   }
   sub_FFF395DA(auStack_14);
   pbVar4 = param_1 + 1;
   *param_1 = local_10;
   *pbVar4 = local_f;
  }
 }
 return pbVar4 + 1;
}

/* @@ 0xFFF0B55D sub_FFF0B55D | 80B | ghidra | callers(0):  */
byte * sub_FFF0B55D(undefined1 *param_1)
{
 char cVar1;
 char cVar2;
 uint uVar3;
 int iVar4;
 byte *pbVar5;
 *param_1 = DAT_000089c6;
 pbVar5 = param_1 + 2;
 param_1[1] = DAT_000089c7;
 uVar3 = sub_FFF08C88((ushort *)&DAT_000089c6);
 iVar4 = uVar3 * 4;
 cVar2 = (&DAT_fff88283)[iVar4];
 cVar1 = (&DAT_fff88282)[iVar4];
 uVar3 = (uint)*(ushort *)(&DAT_fff88284 + iVar4);
 if (cVar2 == '\0') {
  pbVar5 = sub_FFF0B29E(pbVar5,cVar1,uVar3);
 }
 else if (cVar2 == '\x01') {
  pbVar5 = sub_FFF0B3EB(pbVar5,cVar1,uVar3);
 }
 else {
  if (cVar2 != '\x02') {
   return pbVar5;
  }
  pbVar5 = sub_FFF0B2CD(pbVar5,cVar1,uVar3);
 }
 return pbVar5;
}

/* @@ 0xFFF0B5AD sub_FFF0B5AD | 53B | ghidra | callers(0):  */
int sub_FFF0B5AD(int param_1)
{
 bool bVar1;
 bVar1 = sub_FFF0E4BE(DAT_0000d5c5 & 0xf);
 bVar1 = bVar1 && (DAT_0000d5c6 & 0x80) != 0;
 *(bool *)param_1 = bVar1;
 if (bVar1) {
  *(char *)(param_1 + 1) = (DAT_0000d5c5 >> 4) + 1;
 }
 else {
  *(char *)(param_1 + 1) = '\0';
 }
 return param_1 + 2;
}

/* @@ 0xFFF0B5E2 sub_FFF0B5E2 | 25B | ghidra | callers(0):  */
undefined1 * sub_FFF0B5E2(undefined1 *param_1)
{
 *param_1 = *(undefined1 *)((int)&DAT_0000c0d6 + (uint)((DAT_0000c0d0 & 0x40) != 0));
 return param_1 + 1;
}

/* @@ 0xFFF0B5FB sub_FFF0B5FB | 58B | ghidra | callers(0):  */
undefined1 * sub_FFF0B5FB(undefined1 *param_1)
{
 char cVar1;
 undefined1 uVar2;
 cVar1 = sub_FFF0E487(DAT_0000d5f2 & 0xf,(DAT_0000d5f3 & 0x80) != 0);
 uVar2 = sub_FFF1A920(DAT_0000d5e9,(int)cVar1,(uint)(DAT_0000d5f2 >> 4));
 *param_1 = uVar2;
 return param_1 + 1;
}

/* @@ 0xFFF0B635 sub_FFF0B635 | 30B | ghidra | callers(0):  */
undefined1 * sub_FFF0B635(undefined1 *param_1)
{
 byte bVar1;
 undefined1 uVar2;
 bVar1 = sub_FFF0E479(DAT_0000d5f2 & 0xf);
 uVar2 = sub_FFF214B1((uint)bVar1);
 *param_1 = uVar2;
 return param_1 + 1;
}

/* @@ 0xFFF0B653 sub_FFF0B653 | 12B | ghidra | callers(0):  */
undefined1 * sub_FFF0B653(undefined1 *param_1)
{
 *param_1 = DAT_00002c1d;
 return param_1 + 1;
}

/* @@ 0xFFF0B65F sub_FFF0B65F | 11B | ghidra | callers(0):  */
void sub_FFF0B65F(undefined1 *param_1)
{
 sub_FFF0AA62(param_1,(uint)DAT_0000d5c8);
 return;
}

/* @@ 0xFFF0B66A sub_FFF0B66A | 11B | ghidra | callers(0):  */
void sub_FFF0B66A(undefined1 *param_1)
{
 sub_FFF0AA62(param_1,(uint)DAT_0000d5c9);
 return;
}

/* @@ 0xFFF0B675 sub_FFF0B675 | 23B | ghidra | callers(0):  */
void sub_FFF0B675(char *param_1)
{
 sub_FFF0AA8C(param_1,(uint)DAT_0000d5ca,(DAT_0000d5c7 & 0x80) != 0,(DAT_0000d5c6 & 1) != 0);
 return;
}

/* @@ 0xFFF0B68C sub_FFF0B68C | 24B | ghidra | callers(0):  */
undefined1 * sub_FFF0B68C(undefined1 *param_1)
{
 uint uVar1;
 uVar1 = sub_FFF1A9C9((uint)DAT_0000d5cf);
 *param_1 = (char)uVar1;
 return param_1 + 1;
}

/* @@ 0xFFF0B6A4 sub_FFF0B6A4 | 15B | ghidra | callers(1): sub_FFF0AC37 */
int sub_FFF0B6A4(int param_1)
{
 *(bool *)param_1 = (DAT_0000d5a8 & 0x80) != 0;
 return param_1 + 1;
}

/* @@ 0xFFF0B6B3 sub_FFF0B6B3 | 15B | ghidra | callers(0):  */
undefined1 * sub_FFF0B6B3(undefined1 *param_1)
{
 undefined4 uVar1;
 uVar1 = sub_FFF09FD2();
 *param_1 = (char)uVar1;
 return param_1 + 1;
}

/* @@ 0xFFF0B6C2 sub_FFF0B6C2 | 15B | ghidra | callers(0):  */
int sub_FFF0B6C2(int param_1)
{
 *(bool *)param_1 = (DAT_0000d5a8 & 0x40) != 0;
 return param_1 + 1;
}

/* @@ 0xFFF0B6D1 sub_FFF0B6D1 | 53B | ghidra | callers(1): sub_FFF0AC49 */
char * sub_FFF0B6D1(undefined1 *param_1)
{
 int iVar1;
 uint uVar2;
 char *pcVar3;
 if ((DAT_0000d3be & 0x80) == 0) {
  iVar1 = sub_FFF36E17();
  if (iVar1 == 0) {
   uVar2 = sub_FFF3F6B0();
  }
  else {
   uVar2 = sub_FFF36E39();
  }
  pcVar3 = sub_FFF0A9AF(param_1,uVar2,'\x01');
 }
 else {
  pcVar3 = param_1 + 1;
  *param_1 = 0xff;
 }
 return pcVar3;
}

/* @@ 0xFFF0B706 sub_FFF0B706 | 14B | ghidra | callers(0):  */
undefined1 * sub_FFF0B706(undefined1 *param_1)
{
 *param_1 = DAT_0000c432;
 return param_1 + 1;
}

/* @@ 0xFFF0B714 sub_FFF0B714 | 19B | ghidra | callers(0):  */
undefined1 * sub_FFF0B714(undefined1 *param_1)
{
 char cVar2;
 uint uVar1;
 cVar2 = sub_FFF0A920();
 uVar1 = sub_FFF1A9C9((int)cVar2);
 *param_1 = (char)uVar1;
 return param_1 + 1;
}

/* @@ 0xFFF0B727 sub_FFF0B727 | 55B | ghidra | callers(0):  */
void sub_FFF0B727(byte *param_1)
{
 uint uVar1;
 int iVar2;
 char *pcVar3;
 *param_1 = DAT_000089c6;
 uVar1 = sub_FFF1A958((uint)DAT_000089c6);
 iVar2 = (uVar1 - 1) * 8;
 pcVar3 = sub_FFF0A9AF(param_1 + 1,*(uint *)(iVar2 + 0x6f0),'\x01');
 *pcVar3 = '-';
 sub_FFF0A9AF(pcVar3 + 1,*(uint *)(iVar2 + 0x6f4),'\x01');
 return;
}

/* @@ 0xFFF0B75E sub_FFF0B75E | 19B | ghidra | callers(0):  */
undefined1 * sub_FFF0B75E(undefined1 *param_1)
{
 uint uVar1;
 uVar1 = sub_FFF1A9C9(0x1e);
 *param_1 = (char)uVar1;
 return param_1 + 1;
}

/* @@ 0xFFF0B771 sub_FFF0B771 | 78B | ghidra | callers(0):  */
byte * sub_FFF0B771(byte *param_1)
{
 uint uVar1;
 char *pcVar2;
 byte *pbVar3;
 uVar1 = sub_FFF1A958((uint)DAT_000089c6);
 *param_1 = DAT_000089c6;
 if ((&DAT_0000c1c0)[(uVar1 - 1) * 2] == 0) {
  pbVar3 = param_1 + 2;
  param_1[1] = 0xff;
 }
 else {
  pcVar2 = sub_FFF0A9AF(param_1 + 1,(&DAT_0000c1c0)[(uVar1 - 1) * 2],'\x01');
  *pcVar2 = '-';
  pbVar3 = (byte *)sub_FFF0A9AF(pcVar2 + 1,(&DAT_0000c1c4)[(uVar1 - 1) * 2],'\x01');
 }
 return pbVar3;
}

/* @@ 0xFFF0B7BF sub_FFF0B7BF | 22B | ghidra | callers(0):  */
undefined1 * sub_FFF0B7BF(undefined1 *param_1)
{
 sub_FFF4E488(param_1,(uint)DAT_0000c798);
 return param_1 + 0xc;
}

/* @@ 0xFFF0B7D5 sub_FFF0B7D5 | 58B | ghidra | callers(0):  */
undefined1 * sub_FFF0B7D5(undefined1 *param_1)
{
 sub_FFF3E934();
 sub_FFF3EA12();
 sub_FFF57B6D(param_1,&DAT_0000d5d0);
 sub_FFF57B6D(param_1 + 8,&DAT_0000d5d7);
 sub_FFF57B6D(param_1 + 0x10,&DAT_0000d5de);
 return param_1 + 0x18;
}

/* @@ 0xFFF0B80F sub_FFF0B80F | 36B | ghidra | callers(0):  */
undefined1 * sub_FFF0B80F(undefined1 *param_1)
{
 undefined1 *puVar1;
 if (DAT_0000c797 == 0) {
  puVar1 = param_1 + 1;
  *param_1 = 0xff;
 }
 else {
  sub_FFF4DF0E(param_1,(uint)DAT_0000c797);
  puVar1 = param_1 + 0x14;
 }
 return puVar1;
}

/* @@ 0xFFF0B833 sub_FFF0B833 | 110B | ghidra | callers(2): sub_FFF0AC5C, sub_FFF0B8A1 */
byte * sub_FFF0B833(byte *param_1)
{
 byte *pbVar1;
 int iVar2;
 byte bVar3;
 byte *pbVar4;
 pbVar1 = param_1 + 1;
 if ((DAT_0000e9e7 & 0x80) == 0) {
  pbVar4 = param_1 + 2;
  bVar3 = DAT_0000e9e4 & 7;
  *param_1 = DAT_0000e9e4 >> 3;
  *pbVar1 = bVar3;
  pbVar1 = &DAT_0000e9f4;
  for (iVar2 = 0xc; iVar2 != 0; iVar2 = iVar2 + -1) {
   *pbVar4 = *pbVar1;
   pbVar4 = pbVar4 + 1;
   pbVar1 = pbVar1 + 1;
  }
  pbVar1 = param_1 + 0xe;
  pbVar4 = &DAT_0000ea10;
  for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
   *pbVar1 = *pbVar4;
   pbVar1 = pbVar1 + 1;
   pbVar4 = pbVar4 + 1;
  }
  pbVar1 = param_1 + 0x16;
  pbVar4 = &DAT_0000ea00;
  for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
   *pbVar1 = *pbVar4;
   pbVar1 = pbVar1 + 1;
   pbVar4 = pbVar4 + 1;
  }
  pbVar1 = param_1 + 0x1e;
  pbVar4 = &DAT_0000ea08;
  for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
   *pbVar1 = *pbVar4;
   pbVar1 = pbVar1 + 1;
   pbVar4 = pbVar4 + 1;
  }
  pbVar1 = param_1 + 0x26;
 }
 else {
  *param_1 = 0xff;
 }
 DAT_00008a3e = DAT_00008a3e & 0x7f;
 return pbVar1;
}

/* @@ 0xFFF0B8A1 sub_FFF0B8A1 | 48B | ghidra | callers(0):  */
byte * sub_FFF0B8A1(char *param_1)
{
 byte *pbVar1;
 pbVar1 = (byte *)(param_1 + 1);
 *param_1 = DAT_000089c6;
 if (DAT_000089c6 == '\0') {
  *pbVar1 = (DAT_00008a3c & 0x80) != 0;
  pbVar1 = (byte *)(param_1 + 2);
 }
 else if (DAT_000089c6 == '\x02') {
  pbVar1 = sub_FFF0B833(pbVar1);
 }
 return pbVar1;
}

/* @@ 0xFFF0B8D1 sub_FFF0B8D1 | 64B | ghidra | callers(2): sub_FFF0AC7A, sub_FFF0B911 */
undefined1 * sub_FFF0B8D1(undefined1 *param_1)
{
 undefined1 *puVar1;
 undefined1 *puVar2;
 int iVar3;
 if ((DAT_0000e9e7 & 0x40) == 0) {
  puVar2 = &DAT_0000ea56;
  puVar1 = param_1;
  for (iVar3 = 0x14; iVar3 != 0; iVar3 = iVar3 + -1) {
   *puVar1 = *puVar2;
   puVar1 = puVar1 + 1;
   puVar2 = puVar2 + 1;
  }
  puVar1 = param_1 + 0x14;
  puVar2 = &DAT_0000e9e8;
  for (iVar3 = 0xc; iVar3 != 0; iVar3 = iVar3 + -1) {
   *puVar1 = *puVar2;
   puVar1 = puVar1 + 1;
   puVar2 = puVar2 + 1;
  }
  puVar1 = param_1 + 0x20;
 }
 else {
  puVar1 = param_1 + 1;
  *param_1 = 0xff;
 }
 DAT_00008a3e = DAT_00008a3e & 0xbf;
 return puVar1;
}

/* @@ 0xFFF0B911 sub_FFF0B911 | 48B | ghidra | callers(0):  */
char * sub_FFF0B911(char *param_1)
{
 char *pcVar1;
 pcVar1 = param_1 + 1;
 *param_1 = DAT_000089c6;
 if (DAT_000089c6 == '\0') {
  *pcVar1 = (DAT_00008a3c & 0x40) != 0;
  pcVar1 = param_1 + 2;
 }
 else if (DAT_000089c6 == '\x02') {
  pcVar1 = sub_FFF0B8D1(pcVar1);
 }
 return pcVar1;
}

/* @@ 0xFFF0B941 sub_FFF0B941 | 32B | ghidra | callers(2): sub_FFF0AC98, sub_FFF0B961 */
byte * sub_FFF0B941(byte *param_1)
{
 DAT_0000d617 = sub_FFF4E3C5();
 *param_1 = DAT_0000d617;
 DAT_00008a3e = DAT_00008a3e & 0xdf;
 return param_1 + 1;
}

/* @@ 0xFFF0B961 sub_FFF0B961 | 48B | ghidra | callers(0):  */
byte * sub_FFF0B961(char *param_1)
{
 byte *pbVar1;
 pbVar1 = (byte *)(param_1 + 1);
 *param_1 = DAT_000089c6;
 if (DAT_000089c6 == '\0') {
  *pbVar1 = (DAT_00008a3c & 0x20) != 0;
  pbVar1 = (byte *)(param_1 + 2);
 }
 else if (DAT_000089c6 == '\x02') {
  pbVar1 = sub_FFF0B941(pbVar1);
 }
 return pbVar1;
}

/* @@ 0xFFF0B991 sub_FFF0B991 | 57B | ghidra | callers(0):  */
void sub_FFF0B991(undefined1 *param_1)
{
 int iVar1;
 iVar1 = sub_FFF10C0D();
 sub_FFF0AB14(param_1,(short)iVar1);
 return;
}

/* @@ 0xFFF0B9A2 sub_FFF0B9A2 | 16B | ghidra | callers(0):  */
undefined1 * sub_FFF0B9A2(undefined1 *param_1)
{
 undefined1 uVar1;
 uVar1 = sub_FFF2165E();
 *param_1 = uVar1;
 return param_1 + 1;
}

/* @@ 0xFFF0B9B2 sub_FFF0B9B2 | 93B | ghidra | callers(0):  */
char * sub_FFF0B9B2(char *param_1)
{
 char *pcVar1;
 uint uVar2;
 DAT_0000d5ae = DAT_000089c5;
 sub_FFF3EA12();
 *param_1 = DAT_0000d5ae;
 if ((DAT_0000d3be & 0x80) == 0) {
  if (DAT_0000d5ae == DAT_0000d5ad) {
   uVar2 = DAT_0000084c;
  }
  else {
   uVar2 = DAT_0000d5c1;
  }
  pcVar1 = sub_FFF0A9AF(param_1 + 1,uVar2,'\x01');
 }
 else {
  pcVar1 = param_1 + 2;
  param_1[1] = -1;
 }
 return pcVar1;
}

/* @@ 0xFFF0BA0F sub_FFF0BA0F | 86B | ghidra | callers(0):  */
undefined1 * sub_FFF0BA0F(undefined1 *param_1)
{
 undefined1 *puVar1;
 DAT_0000d5ae = DAT_000089c5;
 sub_FFF3EA12();
 *param_1 = DAT_0000d5ae;
 if ((DAT_0000d3be & 0x80) == 0) {
  puVar1 = sub_FFF0AA18(param_1 + 1);
 }
 else {
  puVar1 = param_1 + 2;
  param_1[1] = 0xff;
 }
 return puVar1;
}

/* @@ 0xFFF0BA65 sub_FFF0BA65 | 62B | ghidra | callers(1): sub_FFF0BD6A */
void sub_FFF0BA65(uint param_1,char param_2)
{
 undefined1 *puVar1;
 puVar1 = sub_FFF0AB97(DAT_000089c4,-1);
 if (param_2 != '\0') {
  *puVar1 = DAT_000089c5;
  puVar1 = puVar1 + 1;
 }
 puVar1 = (undefined1 *)(**(code **)(&DAT_fff7d4e8 + (param_1 & 0xff) * 0x10))(puVar1);
 sub_FFF0ABC9(puVar1);
 return;
}

/* @@ 0xFFF0BA9F sub_FFF0BA9F | 238B | ghidra | callers(1): sub_FFF06F87 */
void sub_FFF0BA9F(void)
{
 uint uVar1;
 char *pcVar2;
 char cVar3;
 char *pcVar4;
 uint *puVar5;
 int iVar6;
 uint uVar7;
 byte bVar8;
 char cVar9;
 sub_FFF3E934();
 sub_FFF3EA12();
 uVar7 = (uint)DAT_000089c4;
 if (0xef < uVar7) {
  DAT_00008a3f = 0;
  return;
 }
 if (uVar7 < 0x27) {
  bVar8 = (&DAT_fff7d3a8)[uVar7 * 8];
  pcVar2 = *(char **)(&LAB_fff7d3ac + uVar7 * 8);
  if (bVar8 != 0) {
   uVar7 = DAT_00008a3f - 4;
   if (pcVar2 != (char *)0x0) {
    uVar7 = uVar7 & 0xff;
    if (uVar7 != 0) {
     cVar3 = '\0';
     pcVar4 = pcVar2;
     do {
      cVar9 = *pcVar4;
      pcVar4 = pcVar4 + 1;
      if (cVar9 == DAT_000089c5) {
       cVar9 = '\x01';
       bVar8 = bVar8 + cVar3;
       uVar7 = uVar7 - 1;
       goto LAB_fff0bb0e;
      }
      cVar3 = cVar3 + '\x01';
     } while (cVar9 != -3);
    }
    if (*pcVar2 != -2) goto LAB_fff0bb7e;
   }
   cVar9 = '\0';
LAB_fff0bb0e:
   uVar1 = (uint)bVar8;
   iVar6 = uVar1 * 0x10;
   puVar5 = (uint *)(&DAT_fff7d4e0 + iVar6);
   if ((((DAT_0000d5b7 != '\0') || ((*puVar5 & 0x80000000) != 0)) &&
     ((DAT_0000d5b7 != '\x01' || ((*puVar5 & 0x40000000) != 0)))) &&
    ((DAT_0000aaf8 != '\x03' || ((*puVar5 & 0x10000000) != 0)))) {
    if ((*(int *)(&DAT_fff7d4e8 + iVar6) != 0) &&
     (uVar7 = uVar7 & 0xff, uVar7 == (*(ushort *)puVar5 & 0x1ff) >> 7)) {
     sub_FFF0BD6A(uVar1,cVar9);
     DAT_00008a3f = 0;
     return;
    }
    if (((*(int *)(&DAT_fff7d4e4 + iVar6) != 0) &&
      (((byte)(&DAT_fff7d4e1)[iVar6] & 0x7f) >> 2 <= (uVar7 & 0xff))) &&
     ((uVar7 & 0xff) <= (*puVar5 & 0x3ffff) >> 0xb)) {
     sub_FFF0BBF7(uVar1,(char)uVar7);
     DAT_00008a3f = 0;
     return;
    }
   }
  }
 }
LAB_fff0bb7e:
 sub_FFF0BDFB();
 DAT_00008a3f = 0;
 return;
}

/* @@ 0xFFF0BB8D sub_FFF0BB8D | 39B | ghidra | callers(1): sub_FFF0BBB4 */
undefined4 sub_FFF0BB8D(uint param_1)
{
 undefined4 uVar1;
 uVar1 = 0;
 if (((((&DAT_fff7d4e0)[(param_1 & 0xff) * 0x10] & 8) != 0) && (DAT_0000bf33 != '\0')) ||
  (((&DAT_fff7d4e0)[(param_1 & 0xff) * 0x10] & 4) != 0)) {
  uVar1 = 1;
 }
 return uVar1;
}

/* @@ 0xFFF0BBB4 sub_FFF0BBB4 | 67B | ghidra | callers(1): sub_FFF0BBF7 */
undefined4 sub_FFF0BBB4(uint param_1)
{
 bool bVar2;
 int iVar1;
 undefined4 uVar3;
 bVar2 = sub_FFF68CB4();
 uVar3 = 0;
 if ((bVar2) &&
  (((iVar1 = sub_FFF0BB8D(param_1 & 0xff), iVar1 == 1 || (DAT_00011c58 == '\x0e')) ||
   (DAT_00011c58 == '\r')))) {
  uVar3 = 1;
 }
 bVar2 = sub_FFF68CCA();
 if ((bVar2) && (((&DAT_fff7d4e0)[(param_1 & 0xff) * 0x10] & 2) != 0)) {
  uVar3 = 1;
 }
 return uVar3;
}

/* @@ 0xFFF0BBF7 sub_FFF0BBF7 | 371B | ghidra | callers(1): sub_FFF0BA9F */
uint sub_FFF0BBF7(uint param_1,undefined1 param_2)
{
 bool bVar3;
 char cVar4;
 uint uVar1;
 char cVar5;
 byte bVar6;
 uint uVar2;
 int iVar7;
 byte *pbVar8;
 bool bVar9;
 uVar2 = param_1 & 0xff;
 bVar9 = false;
 if (DAT_0000aaf8 == '\x03') {
  pbVar8 = &DAT_fff7d4e0 + uVar2 * 0x10;
  iVar7 = (**(code **)(&DAT_fff7d4e4 + uVar2 * 0x10))(param_2);
 }
 else {
  if (((((DAT_0000da92 & 0x80) != 0) || ((DAT_00008912 & 0x80) != 0)) &&
    (((&DAT_fff7d4e0)[uVar2 * 0x10] & 0x20) == 0)) ||
   ((iVar7 = sub_FFF0BBB4(uVar2), iVar7 != 0 || (bVar3 = sub_FFF3E4C5(), bVar3)))) {
   iVar7 = 2;
   goto LAB_fff0bd53;
  }
  sub_FFF1EC80('\x01');
  iVar7 = sub_FFF36DD6();
  if (iVar7 != 0) {
   iVar7 = sub_FFF36E17();
   bVar9 = iVar7 != 0;
   sub_FFF36D10();
  }
  cVar4 = sub_FFF3E8B4();
  uVar1 = sub_FFF3F4D5((&DAT_0000d3bf)[(uint)DAT_0000d5ad * 9]);
  pbVar8 = &DAT_fff7d4e0 + uVar2 * 0x10;
  iVar7 = (**(code **)(&DAT_fff7d4e4 + uVar2 * 0x10))(param_2);
  sub_FFF3E8B1();
  cVar5 = sub_FFF3E8B4();
  uVar2 = sub_FFF3F4D5((&DAT_0000d3bf)[(uint)DAT_0000d5ad * 9]);
  if (((uVar1 & 0xff) == (uVar2 & 0xff)) || (DAT_0000c0d9 != 0xc5)) {
   if (cVar4 != cVar5) {
    if (DAT_0000c0d9 == 0x69) {
     sub_FFF1104E();
     sub_FFF373DE();
     sub_FFF2B8AD('\0');
    }
    else if (((DAT_0000c0d9 == 0x26) && (0xe0 < DAT_0000341e)) && (DAT_0000341e < 0xf3))
    goto LAB_fff0bd1f;
   }
  }
  else {
LAB_fff0bd1f:
   sub_FFF1104E();
   sub_FFF373DE();
   sub_FFF3BF6F();
  }
 }
 if (iVar7 == 0) {
  uVar2 = sub_FFF0BDC3();
  if (DAT_0000c0d9 == 0x26) {
   uVar2 = sub_FFF2BC7E('\0','\x01');
  }
  if ((*pbVar8 & 2) == 0) {
   return uVar2;
  }
  bVar6 = sub_FFF1104E();
  return (uint)bVar6;
 }
LAB_fff0bd53:
 if (bVar9) {
  sub_FFF0BDAD();
 }
 else if (iVar7 != 1) {
  uVar2 = sub_FFF0BDFB();
  return uVar2;
 }
 uVar2 = sub_FFF0BDF1();
 return uVar2;
}

/* @@ 0xFFF0BD6A sub_FFF0BD6A | 67B | ghidra | callers(1): sub_FFF0BA9F */
void sub_FFF0BD6A(uint param_1,char param_2)
{
 int iVar1;
 iVar1 = sub_FFF36DF5();
 if (iVar1 != 0) {
  sub_FFF36D10();
  sub_FFF3E934();
  sub_FFF3EA12();
 }
 iVar1 = (**(code **)(&DAT_fff7d4ec + (param_1 & 0xff) * 0x10))();
 if (iVar1 == 0) {
  sub_FFF0BA65(param_1 & 0xff,param_2);
  sub_FFF0BE0D();
  sub_FFF24386();
  return;
 }
 sub_FFF0BDFB();
 return;
}

/* @@ 0xFFF0BDAD sub_FFF0BDAD | 22B | ghidra | callers(2): sub_FFF0BBF7, sub_FFF0BDC3 */
void sub_FFF0BDAD(void)
{
 sub_FFF238F8();
 sub_FFF22661();
 sub_FFF226EA();
 sub_FFF373DE();
 sub_FFF11097(0);
 return;
}

/* @@ 0xFFF0BDC3 sub_FFF0BDC3 | 46B | ghidra | callers(1): sub_FFF0BBF7 */
undefined4 sub_FFF0BDC3(void)
{
 undefined4 uVar1;
 if (DAT_0000aaf8 != '\x03') {
  sub_FFF0BDAD();
 }
 DAT_00008a3d = DAT_00008a3d & 0x3f;
 if (1 < DAT_000089c4) {
  sub_FFF0ACB6();
  sub_FFF0BE0D();
 }
 uVar1 = sub_FFF24386();
 return uVar1;
}

/* @@ 0xFFF0BDF1 sub_FFF0BDF1 | 10B | ghidra | callers(1): sub_FFF0BBF7 */
undefined4 sub_FFF0BDF1(void)
{
 undefined4 in_R1;
 undefined4 uVar1;
 DAT_00008a3d = DAT_00008a3d & 0x3f;
 if (DAT_000089c4 < 2) {
  return in_R1;
 }
 sub_FFF0ACBA();
 uVar1 = sub_FFF0BE0D();
 return uVar1;
}

/* @@ 0xFFF0BDFB sub_FFF0BDFB | 18B | ghidra | callers(3): sub_FFF0BA9F, sub_FFF0BBF7, sub_FFF0BD6A */
undefined4 sub_FFF0BDFB(void)
{
 undefined4 in_R1;
 undefined4 uVar1;
 if (DAT_000089c4 < 2) {
  return in_R1;
 }
 sub_FFF0ACBA();
 uVar1 = sub_FFF0BE0D();
 return uVar1;
}

/* @@ 0xFFF0BE0D sub_FFF0BE0D | 11B | ghidra | callers(3): sub_FFF0BD6A, sub_FFF0BDC3, sub_FFF0BDFB */
undefined4 sub_FFF0BE0D(void)
{
 undefined4 in_R1;
 DAT_00008a3b = DAT_00008a3b | 0xc;
 return in_R1;
}

/* @@ 0xFFF0BE18 sub_FFF0BE18 | 516B | ghidra | callers(1): isr_vec_222 */
void sub_FFF0BE18(char param_1,uint param_2)
{
 byte bVar1;
 bVar1 = DAT_00008a3b;
 DAT_00008a3b = DAT_00008a3b & 0xfc;
 DAT_0000da61 = 0;
 if ((bVar1 & 0x40) != 0) {
  return;
 }
 if ((bVar1 & 0x20) == 0) {
  if ((param_2 & 0x38) == 0) {
   if (param_1 != -4) {
    if ((bVar1 & 0x10) == 0) {
     if (param_1 == -2) {
      DAT_00008a3f = 1;
      return;
     }
     if (param_1 == -3) {
      if (DAT_00008a3f < 4) {
       DAT_00008a3f = 0;
       DAT_0000da61 = 0;
       return;
      }
      if (((bVar1 & 8) != 0) && ((DAT_00008a3c & 0x10) != 0)) {
       if (DAT_00008a48 == '\0') {
        DAT_00008a3d = DAT_00008a3d | 0x40;
        DAT_00008a3c = DAT_00008a3c | 8;
       }
       else if (DAT_00008a48 == '\x01') {
        DAT_00008a3d = DAT_00008a3d | 0x80;
       }
       else if (DAT_00008a48 == '\x1c') {
        if (DAT_00008a49 == '\0') {
         DAT_00008a3d = DAT_00008a3d | 0x20;
        }
        else if (DAT_00008a49 == '\x03') {
         DAT_00008a3d = DAT_00008a3d | 0x10;
         DAT_00008a3c = DAT_00008a3c & 0xf7;
        }
       }
       else if (DAT_00008a48 == ' ') {
        if (DAT_00008a49 == '\0') {
         DAT_00008a3e = DAT_00008a3e | 0x80;
        }
        else if (DAT_00008a49 == '\x01') {
         DAT_00008a3e = DAT_00008a3e | 0x40;
        }
        else if (DAT_00008a49 == '\x02') {
         DAT_00008a3e = DAT_00008a3e | 0x20;
        }
       }
       DAT_00008a3c = DAT_00008a3c & 0xef;
      }
      DAT_00008a3b = bVar1 & 0xf0 | 0xc0;
      DAT_00008a40 = 0;
      return;
     }
     if (DAT_00008a3f != 0) {
      if (DAT_00008a3f == 1) {
       if (((DAT_0000c31e == '\0') || (param_1 != '\0')) && (param_1 != DAT_0000c31d)) {
        DAT_00008a3f = 0;
        DAT_0000da61 = 0;
        return;
       }
       DAT_00008a3f = 2;
       return;
      }
      if (0x76 < DAT_00008a3f) {
       DAT_00008a3f = 0x78;
       return;
      }
      DAT_00008a3f = DAT_00008a3f + 1;
      (&DAT_000089c0)[DAT_00008a3f] = param_1;
     }
    }
    return;
   }
   if ((bVar1 & 0x10) != 0) {
    DAT_00008a3b = bVar1 & 0xec | 8;
   }
   DAT_00008a3b = DAT_00008a3b & 0xfb;
  }
  DAT_00008a3f = 0;
  return;
 }
 if (((param_2 & 0x38) == 0) && (param_1 == DAT_00008abd)) {
  if (param_1 == -4) {
   if (DAT_00008a3f == 5) {
    DAT_00008a3b = bVar1 & 0xdc | 0xc;
    DAT_00008a3f = 0;
    DAT_0000da61 = 0;
    return;
   }
   DAT_00008a3f = DAT_00008a3f + 1;
   DAT_00088253 = 0xfc;
   DAT_00008abd = 0xfc;
   return;
  }
  if (param_1 != -3) {
   DAT_00008a3f = DAT_00008a3f + 1;
   DAT_00088253 = (&DAT_00008a43)[DAT_00008a3f];
   DAT_00008abd = (&DAT_00008a43)[DAT_00008a3f];
   return;
  }
 }
 else if (DAT_00008a40 != '\x05') {
  DAT_00008a40 = DAT_00008a40 + '\x01';
  DAT_00008a3b = bVar1 & 0xd8 | 0x10;
  DAT_00008a3f = 0;
  return;
 }
 DAT_00008a3b = bVar1 & 0xd8;
 DAT_00008a3f = 0;
 DAT_00008a40 = 0;
 return;
}

/* @@ 0xFFF0C01C sub_FFF0C01C | 30B | ghidra | callers(2): sub_FFF1CF3E, sub_FFF1D432 */
undefined4 sub_FFF0C01C(void)
{
 undefined4 uVar1;
 uVar1 = 1;
 if ((((DAT_00008a3b & 8) == 0) && ((DAT_00008a3b & 0x20) == 0)) && (DAT_00008a3f == '\0')) {
  uVar1 = 0;
 }
 return uVar1;
}

/* @@ 0xFFF0C03A isr_vec_066 | 175B | ghidra | callers(1): ? */
void isr_vec_066(void)
{
 byte bVar1;
 short sVar2;
 if (DAT_0000aaf8 == '\x02') {
  bVar1 = DAT_0008c043;
  if ((bVar1 & 0x10) != 0) {
   DAT_0000aaf8 = 3;
   return;
  }
 }
 else if (DAT_0000aaf8 == '\x03') {
  bVar1 = DAT_0008c043;
  if ((bVar1 & 0x10) != 0) {
   if ((DAT_00008a3b & 0x80) == 0) {
    DAT_00008a42 = 0;
    sVar2 = DAT_00088136;
    DAT_00088138 = sVar2 + 0x170;
    bVar1 = DAT_00087075;
    DAT_00087075 = bVar1 & 0xfe;
    bVar1 = DAT_0008720e;
    DAT_0008720e = bVar1 | 0x20;
    bVar1 = DAT_00088134;
    DAT_00088134 = bVar1 | 1;
    bVar1 = DAT_00088100;
    DAT_00088100 = bVar1 | 4;
   }
   DAT_00088252 = 0x70;
   DAT_0000aaf8 = '\x03';
   bVar1 = DAT_000870df;
   DAT_000870df = bVar1 & 0xfe;
   bVar1 = DAT_0008721b;
   DAT_0008721b = bVar1 | 0x80;
   bVar1 = DAT_000870de;
   DAT_000870de = bVar1 & 0xfe;
   bVar1 = DAT_0008721b;
   DAT_0008721b = bVar1 | 0x40;
  }
 }
 else {
  DAT_00008abe = DAT_00008abe | 0x80;
  DAT_00008a42 = 0;
  sVar2 = DAT_00088136;
  DAT_00088138 = sVar2 + 0x170;
  bVar1 = DAT_00087075;
  DAT_00087075 = bVar1 & 0xfe;
  bVar1 = DAT_0008720e;
  DAT_0008720e = bVar1 | 0x20;
 }
 bVar1 = DAT_00087042;
 DAT_00087042 = bVar1 & 0xfe;
 bVar1 = DAT_00087208;
 DAT_00087208 = bVar1 & 0xfb;
 return;
}

/* @@ 0xFFF0C0E9 isr_vec_117 | 127B | ghidra | callers(1): ? */
void isr_vec_117(void)
{
 byte bVar1;
 short sVar2;
 char cVar3;
 sVar2 = DAT_00088138;
 DAT_00088138 = sVar2 + 0x170;
 bVar1 = DAT_00087075;
 DAT_00087075 = bVar1 & 0xfe;
 if ((DAT_00008a3b & 0x20) == 0) {
  bVar1 = DAT_0008c041;
  if ((bVar1 & 4) == 0) {
   DAT_00008a42 = DAT_00008a42 + 1;
   if (DAT_00008a42 < 0x41) {
    return;
   }
  }
  else {
   cVar3 = '\x04';
   if (((DAT_00008a42 != 0) && (cVar3 = '\x03', DAT_00008a42 != 1)) &&
    (cVar3 = '\x02', 4 < DAT_00008a42)) {
    cVar3 = DAT_00008a42 < 0x11;
   }
   if (cVar3 != DAT_00008a38) {
    DAT_00008a38 = cVar3;
    sub_FFF06DD6();
    DAT_00008a3b = DAT_00008a3b & 0xfd;
   }
  }
 }
 bVar1 = DAT_0008720e;
 DAT_0008720e = bVar1 & 0xdf;
 return;
}

/* @@ 0xFFF0C168 sub_FFF0C168 | 21B | ghidra | callers(1): sub_FFF1CD23 */
bool sub_FFF0C168(void)
{
 return (DAT_00008a3b & 0x20) != 0 || (DAT_00008a3b & 8) != 0;
}

/* @@ 0xFFF0C17D sub_FFF0C17D | 9B | ghidra | callers(19): sub_FFF06B54, sub_FFF18B18, sub_FFF1C0A5, sub_FFF1C383, sub_FFF1C3DE */
undefined1 sub_FFF0C17D(void)
{
 return DAT_00000374;
}

/* @@ 0xFFF0C186 sub_FFF0C186 | 31B | ghidra | callers(9): sub_FFF0C1C0, sub_FFF0C2E8, sub_FFF0C33E, sub_FFF0C3B9, sub_FFF0CA3F */
void sub_FFF0C186(undefined1 param_1)
{
 DAT_00000374 = param_1;
 sub_FFF26A5C();
 return;
}

/* @@ 0xFFF0C192 sub_FFF0C192 | 9B | ghidra | callers(3): sub_FFF0C19B, sub_FFF0CAC9, sub_FFF0D353 */
undefined4 sub_FFF0C192(void)
{
 return DAT_000002a8;
}

/* @@ 0xFFF0C19B sub_FFF0C19B | 22B | ghidra | callers(2): sub_FFF0C816, sub_FFF0D353 */
void sub_FFF0C19B(void)
{
 byte bVar1;
 int iVar2;
 do {
  iVar2 = sub_FFF0C192();
 } while (iVar2 != 0);
 do {
  bVar1 = DAT_00088254;
 } while ((bVar1 & 4) == 0);
 sub_FFF0C2E0('\x03');
 return;
}

/* @@ 0xFFF0C1B1 sub_FFF0C1B1 | 15B | ghidra | callers(2): sub_FFF0CE27, sub_FFF26956 */
bool sub_FFF0C1B1(void)
{
 return (DAT_00000385 & 4) != 0;
}

/* @@ 0xFFF0C1C0 sub_FFF0C1C0 | 41B | ghidra | callers(2): sub_FFF0C1E9, sub_FFF0C1FC */
void sub_FFF0C1C0(void)
{
 DAT_00000385 = DAT_00000385 & 0xfe;
 DAT_00000386 = DAT_00000386 & 0x7f;
 sub_FFF0C186(1);
 sub_FFF66283('\x01','\x01');
 sub_FFF6F249();
 sub_FFF6F253('\0');
 sub_FFF6D9C0('\0');
 return;
}

/* @@ 0xFFF0C1E9 sub_FFF0C1E9 | 19B | ghidra | callers(1): sub_FFF34A29 */
void sub_FFF0C1E9(void)
{
 sub_FFF0C249();
 DAT_00000385 = DAT_00000385 | 4;
 sub_FFF0C1C0();
 sub_FFF1C75C();
 return;
}

/* @@ 0xFFF0C1FC sub_FFF0C1FC | 19B | ghidra | callers(1): sub_FFF34A04 */
void sub_FFF0C1FC(void)
{
 sub_FFF0C249();
 DAT_00000385 = DAT_00000385 & 0xfb;
 sub_FFF0C1C0();
 sub_FFF1C75C();
 return;
}

/* @@ 0xFFF0C20F sub_FFF0C20F | 58B | ghidra | callers(1): sub_FFF26956 */
uint sub_FFF0C20F(void)
{
 return (DAT_0000037c * 100 + 0xc80U) / 0x1df40 & 0xff;
}

/* @@ 0xFFF0C249 sub_FFF0C249 | 106B | ghidra | callers(4): sub_FFF0C1E9, sub_FFF0C1FC, sub_FFF0D353, sub_FFF1B771 */
void sub_FFF0C249(void)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = &DAT_00000374;
 for (iVar2 = 0x18; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 DAT_000002a8 = 0;
 DAT_00008b6f = 0;
 DAT_00008b70 = 0;
 DAT_00008b71 = 0;
 DAT_00008bc5 = 0;
 DAT_00008bc6 = 0xff;
 DAT_00000408 = 0;
 DAT_00008ac8 = 0;
 DAT_00008ac3 = 0;
 DAT_00008ac6 = 0;
 DAT_00000400 = 0xffffffff;
 return;
}

/* @@ 0xFFF0C2B3 sub_FFF0C2B3 | 45B | ghidra | callers(0):  */
undefined4 sub_FFF0C2B3(void)
{
 undefined4 in_R1;
 DAT_000003f4 = 0;
 DAT_00008acc = 0;
 DAT_000003f8 = 0;
 DAT_000003fc = 0;
 DAT_000002ac = 0;
 return in_R1;
}

/* @@ 0xFFF0C2E0 sub_FFF0C2E0 | 53B | ghidra | callers(6): sub_FFF0C19B, sub_FFF0C816, sub_FFF0CA3F, sub_FFF0CA6C, sub_FFF0D6AF */
undefined4 sub_FFF0C2E0(char param_1)
{
 undefined4 uVar1;
 sub_FFF06BE1(param_1);
 uVar1 = sub_FFF0C2B3();
 return uVar1;
}

/* @@ 0xFFF0C2E8 sub_FFF0C2E8 | 86B | ghidra | callers(3): sub_FFF0C816, sub_FFF0D6AF, sub_FFF0D89D */
void sub_FFF0C2E8(char param_1)
{
 byte bVar1;
 sub_FFF66283('\x01','\x01');
 sub_FFF6F249();
 sub_FFF6F253('\0');
 sub_FFF6D9C0('\0');
 DAT_00000378 = 0;
 DAT_0000037c = 0;
 DAT_00000380 = 0;
 sub_FFF0C186(3);
 bVar1 = DAT_00000385 & 0xef;
 if ((param_1 != '\0') && ((DAT_00000385 & 2) == 0)) {
  DAT_00000385 = bVar1;
  sub_FFF05BD0(0xf);
  bVar1 = DAT_00000385;
 }
 DAT_00000385 = bVar1;
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 return;
}

/* @@ 0xFFF0C33E sub_FFF0C33E | 68B | ghidra | callers(2): sub_FFF0C816, sub_FFF0C94B */
void sub_FFF0C33E(byte param_1)
{
 char cVar1;
 cVar1 = sub_FFF0D4F9(param_1);
 if (cVar1 == '\0') {
  sub_FFF0CA3F(param_1);
  return;
 }
 if (cVar1 == '\x01') {
  DAT_00000386 = DAT_00000386 | 2;
 }
 else {
  DAT_00000386 = DAT_00000386 & 0xfd;
 }
 DAT_00000385 = DAT_00000385 | 1;
 DAT_00000386 = DAT_00000386 & 0x7f;
 sub_FFF0C186(4);
 sub_FFF0D598();
 if (param_1 != 0) {
  sub_FFF05BD0(0x11);
 }
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 return;
}

/* @@ 0xFFF0C3B9 sub_FFF0C3B9 | 207B | ghidra | callers(2): sub_FFF0C816, sub_FFF0D799 */
void sub_FFF0C3B9(char param_1)
{
 DAT_00008ac9 = DAT_0000c42e;
 DAT_00008aca = DAT_0000c42f;
 DAT_00008acb = 0xff;
 sub_FFF66283('\x01','\x01');
 sub_FFF6F249();
 sub_FFF6F253('\0');
 sub_FFF6D9C0('\0');
 if (DAT_00000374 == '\0') {
  DAT_00000385 = DAT_00000385 & 0xfe;
  DAT_00000386 = DAT_00000386 & 0x7f;
 }
 if (DAT_00008ad4 == '\x01') {
  DAT_00000386 = DAT_00000386 & 0xef | 0x20;
  DAT_00000385 = DAT_00000385 & 0x5f;
 }
 else {
  DAT_00000386 = DAT_00000386 & 0xdf;
  if (param_1 == '\0') {
   DAT_00000378 = 0;
   DAT_0000037c = 0;
   DAT_00000380 = 0;
   DAT_00000385 = DAT_00000385 & 0x5b | 8;
   sub_FFF0C186(2);
   DAT_0000d5ab = DAT_0000d5ab | 0x10;
   return;
  }
  DAT_00000385 = DAT_00000385 & 0x5f;
  sub_FFF1D4EB();
  sub_FFF1D52B();
 }
 DAT_00000378 = 0;
 DAT_0000037c = 0;
 DAT_00000380 = 0;
 DAT_00000385 = DAT_00000385 & 0xfb | 8;
 sub_FFF0C186(2);
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 if (param_1 == '\x01') {
  sub_FFF05BD0(0xf);
 }
 return;
}

/* @@ 0xFFF0C488 sub_FFF0C488 | 414B | ghidra | callers(1): sub_FFF0D815 */
uint sub_FFF0C488(void)
{
 undefined *puVar1;
 undefined *puVar2;
 int iVar3;
 bool bVar5;
 uint uVar4;
 undefined *puVar6;
 undefined4 *puVar7;
 byte *pbVar8;
 byte *pbVar9;
 uint uVar10;
 undefined *puVar11;
 uint uVar12;
 uint uVar13;
 byte local_60;
 byte local_5f;
 byte local_5e;
 byte local_5d;
 byte local_5c;
 byte local_5b [35];
 byte local_38 [32];
 uVar12 = 0;
 uVar10 = DAT_000003fc & 1;
 iVar3 = sub_FFF1AEBA(&local_60,&DAT_00008ad0,DAT_000003fc - 5);
 uVar13 = (uint)local_5c;
 uVar4 = (DAT_000003fc - 5 >> 1) - 5 & 0xffff;
 puVar11 = (undefined *)
      ((uint)local_60 * 0x1000000 + (uint)local_5f * 0x10000 + (uint)local_5e * 0x100 +
      (uint)local_5d);
 if ((&DAT_0001df3f < puVar11 + (uVar13 - 1)) ||
  (uVar4 != uVar13 || (0x20 < uVar13 || (iVar3 != 0 || uVar10 == 0)))) {
  uVar4 = sub_FFF0CA3F('\0');
  return uVar4;
 }
 puVar6 = puVar11 + (uVar4 - 1);
 while( true ) {
  puVar7 = (undefined4 *)((uVar12 & 0xff) * 8 + *(uint *)(&DAT_fff7dde8 + (uint)DAT_00008ac0 * 4))
  ;
  puVar1 = (undefined *)*puVar7;
  puVar2 = (undefined *)puVar7[1];
  if (puVar1 == (undefined *)0xffffffff) {
   return *(uint *)(&DAT_fff7dde8 + (uint)DAT_00008ac0 * 4);
  }
  if ((((puVar1 <= puVar11) && (puVar11 <= puVar2)) && (puVar1 <= puVar6)) && (puVar6 <= puVar2))
  goto LAB_fff0c592;
  if (((puVar11 <= puVar1) && (puVar1 <= puVar6)) || ((puVar11 <= puVar2 && (puVar2 <= puVar6))))
  break;
  uVar12 = (uVar12 & 0xff) + 1;
 }
 pbVar8 = local_5b;
 sub_FFF175AE((uint)puVar11,local_38,uVar4);
 pbVar9 = local_38;
 puVar6 = puVar11;
 for (iVar3 = 0; iVar3 < (int)uVar4; iVar3 = iVar3 + 1) {
  if ((puVar6 < puVar1) || (puVar2 < puVar6)) {
   *pbVar8 = *pbVar9;
  }
  puVar6 = puVar6 + 1;
  pbVar9 = pbVar9 + 1;
  pbVar8 = pbVar8 + 1;
 }
 uVar13 = (uint)local_5c;
LAB_fff0c592:
 if (puVar11 < &DAT_0001de80) {
  puVar6 = puVar11;
 }
 else {
  if (puVar11 < (undefined *)0x1df20) {
   puVar6 = puVar11 + (uint)DAT_0000a8ff * 0xa0;
  }
  else {
   puVar6 = &DAT_0001e390;
   if (puVar11 < &DAT_0001df30) {
    puVar6 = &DAT_0001e380;
   }
  }
 }
 DAT_0000037c = puVar11;
 bVar5 = sub_FFF1754D((uint)puVar6,local_5b,uVar13);
 DAT_00000380 = DAT_00000380 + '\x01';
 DAT_00002c30 = DAT_00002c30 + 1;
 return (uint)bVar5;
}

/* @@ 0xFFF0C7BE sub_FFF0C7BE | 45B | ghidra | callers(1): sub_FFF0C852 */
undefined4 sub_FFF0C7BE(void)
{
 undefined4 uVar1;
 uVar1 = 0;
 if ((CONCAT11(DAT_00008ad0,DAT_00008ad1) != 0x3393) && (CONCAT11(DAT_00008ad0,DAT_00008ad1) != 0))
 {
  uVar1 = 1;
 }
 if ((CONCAT11(DAT_00008ad2,DAT_00008ad3) != 1) && (CONCAT11(DAT_00008ad2,DAT_00008ad3) != 0)) {
  uVar1 = 1;
 }
 return uVar1;
}

