/* @@ 0xFFF4D11F sub_FFF4D11F | 48B | ghidra | callers(7): sub_FFF4D399, sub_FFF50D34, sub_FFF50E1C, sub_FFF51BA8, sub_FFF51C15 */
undefined4 sub_FFF4D11F(uint param_1,char param_2)
{
 uint uVar1;
 bool bVar2;
 uVar1 = param_1 & 0xffff;
 if (param_2 == '\0') {
  bVar2 = sub_FFF58D4D(uVar1);
  if (bVar2) {
   return 1;
  }
 }
 else {
  bVar2 = sub_FFF58C82(uVar1);
  if ((bVar2) && (bVar2 = sub_FFF58D4D(uVar1), bVar2)) {
   return 1;
  }
 }
 return 0;
}

/* @@ 0xFFF4D14F sub_FFF4D14F | 4B | ghidra | callers(9): sub_FFF343B0, sub_FFF3B75A, sub_FFF3C86D, sub_FFF3C890, sub_FFF3C939 */
undefined4 sub_FFF4D14F(void)
{
 undefined4 uVar1;
 uVar1 = sub_FFF573DD();
 return uVar1;
}

/* @@ 0xFFF4D153 sub_FFF4D153 | 12B | ghidra | callers(1): sub_FFF3B80F */
void sub_FFF4D153(void)
{
 sub_FFF4311E();
 sub_FFF5C79E();
 sub_FFF43139();
 return;
}

/* @@ 0xFFF4D15F sub_FFF4D15F | 15B | ghidra | callers(1): sub_FFF4C6B3 */
bool sub_FFF4D15F(void)
{
 return DAT_0000132c == '\0';
}

/* @@ 0xFFF4D16E sub_FFF4D16E | 40B | ghidra | callers(1): sub_FFF4C6B3 */
uint sub_FFF4D16E(void)
{
 uint uVar1;
 uVar1 = 0;
 if (DAT_0000132c == '\0') {
  do {
   if ((&DAT_000012a0)[uVar1] == -1) {
    return uVar1;
   }
   uVar1 = uVar1 + 1 & 0xff;
  } while (uVar1 < 0x14);
 }
 return uVar1;
}

/* @@ 0xFFF4D196 sub_FFF4D196 | 12B | ghidra | callers(3): sub_FFF4C771, sub_FFF4C909, sub_FFF4D0A0 */
undefined2 sub_FFF4D196(uint param_1)
{
 return (&DAT_000012a0)[param_1 & 0xff];
}

/* @@ 0xFFF4D1A2 sub_FFF4D1A2 | 15B | ghidra | callers(2): sub_FFF4C857, sub_FFF4C92A */
int sub_FFF4D1A2(uint param_1)
{
 return *(int *)(&DAT_000012c8 + (param_1 & 0xff) * 4) * 100;
}

/* @@ 0xFFF4D1B1 sub_FFF4D1B1 | 12B | ghidra | callers(2): sub_FFF4C857, sub_FFF4C92A */
undefined1 sub_FFF4D1B1(uint param_1)
{
 return (&DAT_00001318)[param_1 & 0xff];
}

/* @@ 0xFFF4D1BD sub_FFF4D1BD | 12B | ghidra | callers(1): sub_FFF4C857 */
bool sub_FFF4D1BD(uint param_1)
{
 return param_1 / 100 < 500;
}

/* @@ 0xFFF4D1C9 sub_FFF4D1C9 | 6B | ghidra | callers(1): sub_FFF4C771 */
void sub_FFF4D1C9(undefined4 param_1,undefined2 param_2)
{
 sub_FFF58E5C(param_1,param_2);
 return;
}

/* @@ 0xFFF4D1CF sub_FFF4D1CF | 38B | ghidra | callers(1): sub_FFF4C771 */
void sub_FFF4D1CF(undefined1 *param_1,uint param_2)
{
 sub_FFF58ECF(param_1,param_2 & 0xffff);
 return;
}

/* @@ 0xFFF4D1D5 sub_FFF4D1D5 | 39B | ghidra | callers(1): sub_FFF4C771 */
uint sub_FFF4D1D5(undefined2 param_1)
{
 uint uVar1;
 uVar1 = sub_FFF58F06(param_1);
 return uVar1;
}

/* @@ 0xFFF4D1DB sub_FFF4D1DB | 50B | ghidra | callers(2): sub_FFF4C909, sub_FFF4D0A0 */
uint sub_FFF4D1DB(short param_1)
{
 uint uVar1;
 uVar1 = sub_FFF58F27(param_1);
 return uVar1;
}

/* @@ 0xFFF4D1E1 sub_FFF4D1E1 | 4B | ghidra | callers(3): sub_FFF4D040, sub_FFF4D069, sub_FFF4D0A0 */
void sub_FFF4D1E1(void)
{
 sub_FFF5721B();
 return;
}

/* @@ 0xFFF4D1E5 sub_FFF4D1E5 | 4B | ghidra | callers(3): sub_FFF37AFC, sub_FFF3B6FA, sub_FFF522DE */
undefined1 sub_FFF4D1E5(void)
{
 undefined1 uVar1;
 uVar1 = sub_FFF57405();
 return uVar1;
}

/* @@ 0xFFF4D1E9 sub_FFF4D1E9 | 6B | ghidra | callers(10): sub_FFF4CC77, sub_FFF4CC86, sub_FFF4CCA9, sub_FFF4CCC5, sub_FFF4CD00 */
void sub_FFF4D1E9(undefined1 param_1)
{
 sub_FFF57411(param_1);
 return;
}

/* @@ 0xFFF4D1EF sub_FFF4D1EF | 49B | ghidra | callers(3): sub_FFF37FDC, sub_FFF518BD, sub_FFF51B28 */
uint sub_FFF4D1EF(char param_1)
{
 byte bVar2;
 int iVar1;
 uint uVar3;
 bVar2 = sub_FFF5741D();
 uVar3 = (uint)bVar2;
 while( true ) {
  if (param_1 == '\0') {
   return uVar3;
  }
  iVar1 = sub_FFF4D22C(uVar3);
  if (iVar1 != 0xffff) break;
  uVar3 = uVar3 + 1 & 0xff;
  if (uVar3 == 0x19) {
   uVar3 = 0;
  }
  if (uVar3 == bVar2) {
   return uVar3;
  }
 }
 return uVar3;
}

/* @@ 0xFFF4D220 sub_FFF4D220 | 6B | ghidra | callers(1): sub_FFF4CC86 */
void sub_FFF4D220(undefined1 param_1)
{
 sub_FFF57429(param_1);
 return;
}

/* @@ 0xFFF4D226 sub_FFF4D226 | 136B | ghidra | callers(3): sub_FFF3C775, sub_FFF3C86D, sub_FFF51A23 */
int sub_FFF4D226(void)
{
 char cVar1;
 cVar1 = sub_FFF59865('\x03');
 return (int)cVar1;
}

/* @@ 0xFFF4D22C sub_FFF4D22C | 129B | ghidra | callers(8): sub_FFF37FD6, sub_FFF4D1EF, sub_FFF4DBB2, sub_FFF518BD, sub_FFF5192B */
uint sub_FFF4D22C(uint param_1)
{
 uint uVar1;
 uVar1 = sub_FFF598E7(param_1 & 0xff,'\x03');
 return uVar1;
}

/* @@ 0xFFF4D234 sub_FFF4D234 | 8B | ghidra | callers(0):  */
void sub_FFF4D234(uint param_1)
{
 sub_FFF59960(param_1 & 0xff,'\x03');
 return;
}

/* @@ 0xFFF4D23C sub_FFF4D23C | 48B | ghidra | callers(6): sub_FFF37AFC, sub_FFF3B75A, sub_FFF4D8B5, sub_FFF4D8DB, sub_FFF51B28 */
ushort sub_FFF4D23C(char param_1)
{
 ushort uVar1;
 ushort uVar2;
 byte bVar3;
 if (param_1 == '\x01') {
  uVar1 = sub_FFF57435();
  uVar2 = sub_FFF58C53();
 }
 else {
  if (param_1 != '\x02') {
   return 0;
  }
  bVar3 = sub_FFF57451();
  uVar1 = (ushort)bVar3;
  bVar3 = sub_FFF5AE91('\0');
  uVar2 = (ushort)bVar3;
 }
 if (uVar1 < uVar2) {
  return uVar1;
 }
 return 0;
}

/* @@ 0xFFF4D26C sub_FFF4D26C | 23B | ghidra | callers(3): sub_FFF4CC86, sub_FFF4CCA9, sub_FFF4D2B3 */
void sub_FFF4D26C(undefined2 param_1,char param_2)
{
 if (param_2 == '\x01') {
  sub_FFF57443(param_1);
  return;
 }
 if (param_2 == '\x02') {
  sub_FFF5745D((char)param_1);
  return;
 }
 return;
}

/* @@ 0xFFF4D283 sub_FFF4D283 | 12B | ghidra | callers(8): sub_FFF4CF29, sub_FFF4D5EF, sub_FFF50D34, sub_FFF50E1C, sub_FFF51BA8 */
bool sub_FFF4D283(uint param_1)
{
 bool bVar1;
 bVar1 = sub_FFF58D65(param_1 & 0xffff);
 return bVar1;
}

/* @@ 0xFFF4D28F sub_FFF4D28F | 14B | ghidra | callers(12): sub_FFF4CC77, sub_FFF4CC86, sub_FFF4CCA9, sub_FFF4CCC5, sub_FFF4CD00 */
void sub_FFF4D28F(void)
{
 undefined1 *puVar1;
 puVar1 = (undefined1 *)sub_FFF5A839('\0');
 sub_FFF57469(puVar1);
 sub_FFF3D9D0();
 return;
}

/* @@ 0xFFF4D29D sub_FFF4D29D | 4B | ghidra | callers(2): sub_FFF4C817, sub_FFF4CCC5 */
int sub_FFF4D29D(void)
{
 int iVar1;
 iVar1 = sub_FFF577E2();
 return iVar1;
}

/* @@ 0xFFF4D2A1 sub_FFF4D2A1 | 4B | ghidra | callers(3): sub_FFF4C837, sub_FFF4CD00, sub_FFF4CEA3 */
int sub_FFF4D2A1(void)
{
 int iVar1;
 iVar1 = sub_FFF577EE();
 return iVar1;
}

/* @@ 0xFFF4D2A5 sub_FFF4D2A5 | 6B | ghidra | callers(1): sub_FFF53958 */
void sub_FFF4D2A5(uint param_1)
{
 sub_FFF5772B(param_1 & 0xff);
 return;
}

/* @@ 0xFFF4D2AB sub_FFF4D2AB | 120B | ghidra | callers(3): sub_FFF53710, sub_FFF537EE, sub_FFF53A1D */
void sub_FFF4D2AB(byte param_1,byte param_2)
{
 sub_FFF57772(param_1,param_2);
 return;
}

/* @@ 0xFFF4D2B3 sub_FFF4D2B3 | 174B | ghidra | callers(3): sub_FFF50D34, sub_FFF53710, sub_FFF537EE */
void sub_FFF4D2B3(char *param_1,undefined2 param_2,char param_3)
{
 int iVar1;
 char cVar2;
 bool bVar3;
 char local_18;
 char acStack_17 [6];
 char local_11;
 iVar1 = sub_FFF57275();
 if (iVar1 != 0) {
  return;
 }
 sub_FFF57583(&local_18,8);
 cVar2 = sub_FFF57405();
 bVar3 = false;
 if (cVar2 == '\x06') {
  if (local_18 != '/') {
   sub_FFF57ACD(&local_18,&local_18);
   goto LAB_fff4d2f3;
  }
LAB_fff4d30e:
  if ((param_3 != '\x01') || (iVar1 = sub_FFF57A58(local_11,param_1[7]), iVar1 == 0))
  goto LAB_fff4d32e;
  iVar1 = sub_FFF7B5FB(acStack_17,param_1,6);
 }
 else {
  if (((cVar2 != '\x03') && (cVar2 != '\x04')) && (cVar2 != '\x05')) goto LAB_fff4d32e;
LAB_fff4d2f3:
  if (local_18 == '/') goto LAB_fff4d30e;
  if (param_3 != '\x02') goto LAB_fff4d32e;
  iVar1 = sub_FFF7B5FB(&local_18,param_1,8);
 }
 if (iVar1 == 0) {
  bVar3 = true;
 }
LAB_fff4d32e:
 if (bVar3) {
  bVar3 = sub_FFF5A82B();
  sub_FFF4D1E9(param_3);
  sub_FFF4D26C(param_2,param_3);
  sub_FFF4D28F();
  sub_FFF5A839(bVar3);
  if (DAT_0000bf33 != '\0') {
   sub_FFF3EFEA();
  }
 }
 return;
}

/* @@ 0xFFF4D361 sub_FFF4D361 | 6B | ghidra | callers(3): sub_FFF1208F, sub_FFF12159, sub_FFF121E0 */
void sub_FFF4D361(undefined4 param_1,uint param_2)
{
 sub_FFF58E4E(param_1,param_2 & 0xffff);
 return;
}

/* @@ 0xFFF4D367 sub_FFF4D367 | 6B | ghidra | callers(0):  */
void sub_FFF4D367(undefined4 param_1,ushort param_2)
{
 sub_FFF58E7A(param_1,param_2);
 return;
}

/* @@ 0xFFF4D36D sub_FFF4D36D | 6B | ghidra | callers(1): sub_FFF4D43C */
void sub_FFF4D36D(undefined1 *param_1,uint param_2)
{
 sub_FFF58EA6(param_1,param_2 & 0xffff);
 return;
}

/* @@ 0xFFF4D373 sub_FFF4D373 | 4B | ghidra | callers(1): sub_FFF565B0 */
char sub_FFF4D373(void)
{
 char cVar1;
 cVar1 = sub_FFF59FB1();
 return cVar1;
}

/* @@ 0xFFF4D377 sub_FFF4D377 | 4B | ghidra | callers(2): sub_FFF4CF29, sub_FFF4CFF7 */
void sub_FFF4D377(undefined1 *param_1)
{
 sub_FFF571A2(param_1);
 return;
}

/* @@ 0xFFF4D37B sub_FFF4D37B | 6B | ghidra | callers(0):  */
bool sub_FFF4D37B(char param_1)
{
 bool bVar1;
 bVar1 = sub_FFF59E12(param_1);
 return bVar1;
}

/* @@ 0xFFF4D381 sub_FFF4D381 | 24B | ghidra | callers(3): sub_FFF3C9A1, sub_FFF53466, sub_FFF53559 */
undefined4 sub_FFF4D381(void)
{
 undefined4 uVar1;
 uVar1 = 1;
 if (((DAT_00003e30 & 1) == 0) && ((DAT_00003e34 & 1) == 0)) {
  uVar1 = 0;
 }
 return uVar1;
}

/* @@ 0xFFF4D399 sub_FFF4D399 | 37B | ghidra | callers(2): sub_FFF3C9A1, sub_FFF53526 */
undefined4 sub_FFF4D399(uint param_1)
{
 uint uVar1;
 int iVar2;
 undefined4 uVar3;
 char local_8;
 uVar1 = sub_FFF4FA8F(param_1 & 0xff);
 local_8 = (char)(uVar1 >> 0x18);
 uVar3 = 0;
 if ((local_8 == '\x02') && (iVar2 = sub_FFF4D11F(uVar1 & 0xffff,'\0'), iVar2 != 0)) {
  uVar3 = 1;
 }
 return uVar3;
}

/* @@ 0xFFF4D3BE sub_FFF4D3BE | 4B | ghidra | callers(2): sub_FFF3C9A1, sub_FFF5310F */
undefined1 sub_FFF4D3BE(void)
{
 undefined1 uVar1;
 uVar1 = sub_FFF5A95C();
 return uVar1;
}

/* @@ 0xFFF4D3C2 sub_FFF4D3C2 | 29B | ghidra | callers(2): sub_FFF4D069, sub_FFF53209 */
uint sub_FFF4D3C2(uint param_1)
{
 uint uVar1;
 uint uVar2;
 char local_8;
 uVar1 = sub_FFF4FA8F(param_1 & 0xff);
 local_8 = (char)(uVar1 >> 0x18);
 uVar2 = 0xffff;
 if (local_8 == '\x02') {
  uVar2 = uVar1 & 0xffff;
 }
 return uVar2;
}

/* @@ 0xFFF4D3DF sub_FFF4D3DF | 6B | ghidra | callers(0):  */
void sub_FFF4D3DF(undefined1 *param_1,uint param_2)
{
 sub_FFF5A96E(param_1,param_2 & 0xff);
 return;
}

/* @@ 0xFFF4D3E5 sub_FFF4D3E5 | 44B | ghidra | callers(1): sub_FFF533BF */
void sub_FFF4D3E5(undefined1 *param_1,uint param_2)
{
 uint uVar1;
 int iVar2;
 char local_8;
 uVar1 = sub_FFF4FA8F(param_2 & 0xff);
 local_8 = (char)(uVar1 >> 0x18);
 if (local_8 == '\x02') {
  sub_FFF58E4E(param_1,uVar1 & 0xffff);
  return;
 }
 for (iVar2 = 0x10; iVar2 != 0; iVar2 = iVar2 + -1) {
  *param_1 = 0x20;
  param_1 = param_1 + 1;
 }
 return;
}

/* @@ 0xFFF4D411 sub_FFF4D411 | 43B | ghidra | callers(1): sub_FFF533BF */
void sub_FFF4D411(undefined1 *param_1,uint param_2)
{
 undefined4 uVar1;
 int iVar2;
 char local_8;
 ushort uStack_6;
 uVar1 = sub_FFF4FA8F(param_2 & 0xff);
 local_8 = (char)((uint)uVar1 >> 0x18);
 if (local_8 == '\x02') {
  uStack_6 = (ushort)uVar1;
  sub_FFF58E7A(param_1,uStack_6);
  return;
 }
 for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
  *param_1 = 0x20;
  param_1 = param_1 + 1;
 }
 return;
}

/* @@ 0xFFF4D43C sub_FFF4D43C | 42B | ghidra | callers(1): sub_FFF533BF */
void sub_FFF4D43C(undefined1 *param_1,uint param_2)
{
 uint uVar1;
 int iVar2;
 char local_8;
 uVar1 = sub_FFF4FA8F(param_2 & 0xff);
 local_8 = (char)(uVar1 >> 0x18);
 if (local_8 == '\x02') {
  sub_FFF4D36D(param_1,uVar1 & 0xffff);
  return;
 }
 for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
  *param_1 = 0x20;
  param_1 = param_1 + 1;
 }
 return;
}

/* @@ 0xFFF4D466 sub_FFF4D466 | 10B | ghidra | callers(1): sub_FFF5310F */
void sub_FFF4D466(uint param_1)
{
 sub_FFF5A847(param_1 & 0xff);
 sub_FFF4F8EB();
 return;
}

/* @@ 0xFFF4D470 sub_FFF4D470 | 4B | ghidra | callers(1): sub_FFF53180 */
void sub_FFF4D470(void)
{
 sub_FFF5A84E();
 return;
}

/* @@ 0xFFF4D474 sub_FFF4D474 | 26B | ghidra | callers(3): sub_FFF3C7F9, sub_FFF3C8E0, sub_FFF53466 */
undefined4 sub_FFF4D474(void)
{
 undefined4 uVar1;
 uVar1 = 1;
 if (((DAT_00003e31 & 0x80) == 0) && ((DAT_00003e35 & 0x80) == 0)) {
  uVar1 = 0;
 }
 return uVar1;
}

/* @@ 0xFFF4D48E sub_FFF4D48E | 30B | ghidra | callers(3): sub_FFF3C7F9, sub_FFF3C8E0, sub_FFF5329A */
undefined4 sub_FFF4D48E(uint param_1)
{
 undefined4 uVar1;
 char local_4;
 uVar1 = sub_FFF4FA9E(param_1 & 0xff);
 local_4 = (char)((uint)uVar1 >> 0x18);
 if (((local_4 == '\x01') || (local_4 == '\x02')) || (local_4 == '\x03')) {
  return 1;
 }
 return 0;
}

/* @@ 0xFFF4D4AC sub_FFF4D4AC | 4B | ghidra | callers(3): sub_FFF3C7F9, sub_FFF3C8E0, sub_FFF5310F */
undefined1 sub_FFF4D4AC(void)
{
 undefined1 uVar1;
 uVar1 = sub_FFF5A965();
 return uVar1;
}

/* @@ 0xFFF4D4B0 sub_FFF4D4B0 | 29B | ghidra | callers(1): sub_FFF4CF29 */
uint sub_FFF4D4B0(uint param_1)
{
 uint uVar1;
 uint uVar2;
 char local_8;
 uVar1 = sub_FFF4FA9E(param_1 & 0xff);
 local_8 = (char)(uVar1 >> 0x18);
 uVar2 = 0xffff;
 if (local_8 == '\x02') {
  uVar2 = uVar1 & 0xffff;
 }
 return uVar2;
}

/* @@ 0xFFF4D4CD sub_FFF4D4CD | 27B | ghidra | callers(2): sub_FFF4CF29, sub_FFF532AD */
undefined1 sub_FFF4D4CD(uint param_1)
{
 undefined4 uVar1;
 char local_8;
 undefined1 uStack_5;
 uVar1 = sub_FFF4FA9E(param_1 & 0xff);
 local_8 = (char)((uint)uVar1 >> 0x18);
 uStack_5 = 0xff;
 if (local_8 == '\x01') {
  uStack_5 = (undefined1)uVar1;
 }
 return uStack_5;
}

/* @@ 0xFFF4D4E8 sub_FFF4D4E8 | 32B | ghidra | callers(3): sub_FFF4CF29, sub_FFF532AD, sub_FFF53336 */
undefined4 sub_FFF4D4E8(uint param_1)
{
 undefined4 uVar1;
 char local_4;
 uVar1 = sub_FFF4FA9E(param_1 & 0xff);
 local_4 = (char)((uint)uVar1 >> 0x18);
 if (local_4 == '\x02') {
  return 1;
 }
 if (local_4 == '\x01') {
  return 2;
 }
 return 0xff;
}

/* @@ 0xFFF4D508 sub_FFF4D508 | 6B | ghidra | callers(7): sub_FFF34425, sub_FFF344AC, sub_FFF37B54, sub_FFF4CF29, sub_FFF4D576 */
void sub_FFF4D508(undefined1 *param_1,uint param_2)
{
 sub_FFF5A997(param_1,param_2 & 0xff);
 return;
}

/* @@ 0xFFF4D50E sub_FFF4D50E | 61B | ghidra | callers(1): sub_FFF533BF */
undefined1 * sub_FFF4D50E(undefined1 *param_1,uint param_2)
{
 uint uVar1;
 bool bVar3;
 undefined1 *puVar2;
 int iVar4;
 char local_8;
 uVar1 = sub_FFF4FA9E(param_2 & 0xff);
 local_8 = (char)(uVar1 >> 0x18);
 if (local_8 == '\x02') {
  puVar2 = (undefined1 *)sub_FFF58E4E(param_1,uVar1 & 0xffff);
  return puVar2;
 }
 if (local_8 == '\x01') {
  bVar3 = sub_FFF5AE5E(param_1,uVar1 & 0xff);
  return (undefined1 *)(uint)bVar3;
 }
 for (iVar4 = 0x10; iVar4 != 0; iVar4 = iVar4 + -1) {
  *param_1 = 0x20;
  param_1 = param_1 + 1;
 }
 return param_1;
}

/* @@ 0xFFF4D54B sub_FFF4D54B | 43B | ghidra | callers(1): sub_FFF533BF */
void sub_FFF4D54B(undefined1 *param_1,uint param_2)
{
 undefined4 uVar1;
 int iVar2;
 char local_8;
 ushort uStack_6;
 uVar1 = sub_FFF4FA9E(param_2 & 0xff);
 local_8 = (char)((uint)uVar1 >> 0x18);
 if (local_8 == '\x02') {
  uStack_6 = (ushort)uVar1;
  sub_FFF58E7A(param_1,uStack_6);
  return;
 }
 for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
  *param_1 = 0x20;
  param_1 = param_1 + 1;
 }
 return;
}

/* @@ 0xFFF4D576 sub_FFF4D576 | 52B | ghidra | callers(1): sub_FFF533BF */
void sub_FFF4D576(undefined1 *param_1,uint param_2)
{
 undefined4 uVar1;
 int iVar2;
 char local_c;
 uVar1 = sub_FFF4FA9E(param_2 & 0xff);
 local_c = (char)((uint)uVar1 >> 0x18);
 if (((local_c == '\x02') || (local_c == '\x01')) || (local_c == '\x03')) {
  sub_FFF4D508(param_1,param_2 & 0xff);
  return;
 }
 for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
  *param_1 = 0x20;
  param_1 = param_1 + 1;
 }
 return;
}

/* @@ 0xFFF4D5AA sub_FFF4D5AA | 10B | ghidra | callers(1): sub_FFF5310F */
void sub_FFF4D5AA(uint param_1)
{
 sub_FFF5A877(param_1 & 0xff);
 sub_FFF4F916();
 return;
}

/* @@ 0xFFF4D5B4 sub_FFF4D5B4 | 4B | ghidra | callers(1): sub_FFF53180 */
void sub_FFF4D5B4(void)
{
 sub_FFF5A87E();
 return;
}

/* @@ 0xFFF4D5B8 sub_FFF4D5B8 | 4B | ghidra | callers(2): sub_FFF4CD86, sub_FFF4CE38 */
void sub_FFF4D5B8(undefined1 *param_1)
{
 sub_FFF4F76A(param_1);
 return;
}

/* @@ 0xFFF4D5BC sub_FFF4D5BC | 17B | ghidra | callers(1): sub_FFF4CEA3 */
bool sub_FFF4D5BC(void)
{
 undefined4 uVar1;
 char local_4;
 uVar1 = sub_FFF4F97E();
 local_4 = (char)((uint)uVar1 >> 0x18);
 return local_4 == '\0';
}

/* @@ 0xFFF4D5CD sub_FFF4D5CD | 17B | ghidra | callers(1): sub_FFF4CEA3 */
bool sub_FFF4D5CD(void)
{
 undefined4 uVar1;
 char local_4;
 uVar1 = sub_FFF4F97E();
 local_4 = (char)((uint)uVar1 >> 0x18);
 return local_4 == '\x02';
}

/* @@ 0xFFF4D5DE sub_FFF4D5DE | 17B | ghidra | callers(1): sub_FFF4CEA3 */
bool sub_FFF4D5DE(void)
{
 undefined4 uVar1;
 char local_4;
 uVar1 = sub_FFF4F97E();
 local_4 = (char)((uint)uVar1 >> 0x18);
 return local_4 == '\x01';
}

/* @@ 0xFFF4D5EF sub_FFF4D5EF | 40B | ghidra | callers(1): sub_FFF4CEA3 */
undefined4 sub_FFF4D5EF(void)
{
 uint uVar1;
 int iVar2;
 bool bVar3;
 undefined4 uVar4;
 char local_8;
 uVar1 = sub_FFF4F97E();
 local_8 = (char)(uVar1 >> 0x18);
 uVar4 = 0;
 if (((local_8 == '\x02') && (iVar2 = sub_FFF4D14F(), iVar2 != 0)) &&
  (bVar3 = sub_FFF4D283(uVar1 & 0xffff), bVar3)) {
  uVar4 = 1;
 }
 return uVar4;
}

/* @@ 0xFFF4D617 sub_FFF4D617 | 28B | ghidra | callers(1): sub_FFF4CEA3 */
uint sub_FFF4D617(void)
{
 uint uVar1;
 uint uVar2;
 char local_8;
 uVar1 = sub_FFF4F97E();
 local_8 = (char)(uVar1 >> 0x18);
 uVar2 = 0xff;
 if ((local_8 == '\x02') || (local_8 == '\x01')) {
  uVar2 = uVar1 & 0xffff;
 }
 return uVar2;
}

/* @@ 0xFFF4D633 sub_FFF4D633 | 10B | ghidra | callers(5): sub_FFF1B9B1, sub_FFF21A70, sub_FFF39D9D, sub_FFF4184B, sub_FFF4D63D */
void sub_FFF4D633(void)
{
 _DAT_0000e6d6 = 0;
 return;
}

/* @@ 0xFFF4D63D sub_FFF4D63D | 70B | ghidra | callers(1): sub_FFF24F65 */
void sub_FFF4D63D(void)
{
 if (DAT_0000bf33 != '\0') {
  if (0x24 < DAT_0000c0d9) {
   sub_FFF4D633();
   return;
  }
  if ((DAT_0000e6d6 != '\0') && (0xfa < DAT_0000e9d9)) {
   sub_FFF4D633();
   sub_FFF287BA(DAT_0000c0d9);
   return;
  }
 }
 return;
}

/* @@ 0xFFF4D683 sub_FFF4D683 | 10B | ghidra | callers(1): sub_FFF287BA */
bool sub_FFF4D683(void)
{
 char cVar1;
 cVar1 = sub_FFF571AF();
 return cVar1 == '\0';
}

/* @@ 0xFFF4D68D sub_FFF4D68D | 16B | ghidra | callers(1): sub_FFF261D8 */
undefined4 sub_FFF4D68D(void)
{
 undefined4 uVar1;
 uVar1 = 1;
 if (DAT_0000e6d6 != '\0') {
  uVar1 = 2;
 }
 return uVar1;
}

/* @@ 0xFFF4D69D sub_FFF4D69D | 62B | ghidra | callers(1): sub_FFF261D8 */
undefined1 sub_FFF4D69D(void)
{
 char cVar1;
 undefined1 uVar2;
 undefined1 uVar3;
 cVar1 = sub_FFF571AF();
 uVar3 = 0;
 if (cVar1 == '\x01') {
  cVar1 = sub_FFF57405();
  if (cVar1 == '\x02') {
   cVar1 = sub_FFF5AE91('\0');
   if (cVar1 == '\0') goto LAB_fff4d6c7;
  }
  else if (cVar1 != '\x01') goto LAB_fff4d6c7;
 }
 uVar3 = DAT_0000e6d7;
LAB_fff4d6c7:
 uVar2 = 0;
 if (DAT_0000e6d6 != '\0') {
  uVar2 = uVar3;
 }
 return uVar2;
}

/* @@ 0xFFF4D6DB sub_FFF4D6DB | 81B | ghidra | callers(1): sub_FFF261D8 | strings:          */
undefined4 sub_FFF4D6DB(void)
{
 char cVar2;
 char *pcVar1;
 bool bVar3;
 undefined1 *puVar4;
 int iVar5;
 char local_c [8];
 cVar2 = sub_FFF57405();
 pcVar1 = local_c;
 puVar4 = &DAT_fff9eec5;
 for (iVar5 = 8; iVar5 != 0; iVar5 = iVar5 + -1) {
  *pcVar1 = *puVar4;
  pcVar1 = pcVar1 + 1;
  puVar4 = puVar4 + 1;
 }
 bVar3 = sub_FFF5A82B();
 if (bVar3) {
  return 3;
 }
 bVar3 = sub_FFF57629();
 if (((bVar3) ||
   ((((cVar2 != '\x02' && (cVar2 != '\x03')) && (cVar2 != '\x04')) && (cVar2 != '\x05')))) ||
  (sub_FFF57B6D(local_c,&DAT_0000d3ce), local_c[0] == '/')) {
  return 1;
 }
 return 2;
}

/* @@ 0xFFF4D72C sub_FFF4D72C | 57B | ghidra | callers(3): sub_FFF261D8, sub_FFF2A690, sub_FFF3DAA5 | strings: CQCQCQ   */
void sub_FFF4D72C(undefined1 *param_1,uint param_2)
{
 bool bVar1;
 undefined1 *puVar2;
 uint uVar3;
 uVar3 = param_2 & 0xff;
 bVar1 = sub_FFF5A82B();
 if (bVar1) {
  sub_FFF5A820(param_1);
  return;
 }
 bVar1 = sub_FFF57629();
 if (!bVar1) {
  sub_FFF57583(param_1,uVar3);
  return;
 }
 puVar2 = &aCqcqcq_0;
 for (; uVar3 != 0; uVar3 = uVar3 - 1) {
  *param_1 = *puVar2;
  param_1 = param_1 + 1;
  puVar2 = puVar2 + 1;
 }
 return;
}

/* @@ 0xFFF4D765 sub_FFF4D765 | 74B | ghidra | callers(2): sub_FFF261D8, sub_FFF2A690 */
void sub_FFF4D765(undefined1 *param_1,uint param_2)
{
 bool bVar1;
 char cVar2;
 uint uVar3;
 uVar3 = param_2 & 0xff;
 bVar1 = sub_FFF5A82B();
 if (!bVar1) {
  bVar1 = sub_FFF57629();
  if (bVar1) {
   for (; uVar3 != 0; uVar3 = uVar3 - 1) {
    *param_1 = 0x20;
    param_1 = param_1 + 1;
   }
   return;
  }
  cVar2 = sub_FFF57405();
  if ((((cVar2 != '\x03') && (cVar2 != '\x04')) && (cVar2 != '\x05')) && (cVar2 != '\x06')) {
   sub_FFF57599(param_1,uVar3);
   return;
  }
 }
 sub_FFF4F9E4(param_1);
 return;
}

/* @@ 0xFFF4D7AF sub_FFF4D7AF | 4B | ghidra | callers(1): sub_FFF261D8 */
undefined1 sub_FFF4D7AF(void)
{
 undefined1 uVar1;
 uVar1 = sub_FFF5741D();
 return uVar1;
}

/* @@ 0xFFF4D7B3 sub_FFF4D7B3 | 12B | ghidra | callers(1): sub_FFF51DE2 */
void sub_FFF4D7B3(undefined1 *param_1)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = &DAT_0000d0b7;
 for (iVar2 = 0x3f; iVar2 != 0; iVar2 = iVar2 + -1) {
  *param_1 = *puVar1;
  param_1 = param_1 + 1;
  puVar1 = puVar1 + 1;
 }
 return;
}

/* @@ 0xFFF4D7BF sub_FFF4D7BF | 32B | ghidra | callers(1): sub_FFF261D8 */
ushort sub_FFF4D7BF(void)
{
 char cVar2;
 ushort uVar1;
 byte bVar3;
 cVar2 = sub_FFF57405();
 if ((cVar2 == '\0') || (cVar2 == '\x01')) {
  uVar1 = sub_FFF57435();
 }
 else {
  if (cVar2 != '\x02') {
   return 0;
  }
  bVar3 = sub_FFF57451();
  uVar1 = (ushort)bVar3;
 }
 return uVar1;
}

/* @@ 0xFFF4D7DF sub_FFF4D7DF | 31B | ghidra | callers(1): sub_FFF261D8 */
ushort sub_FFF4D7DF(void)
{
 char cVar2;
 ushort uVar1;
 byte bVar3;
 cVar2 = sub_FFF57405();
 if (cVar2 == '\x01') {
  uVar1 = sub_FFF58C53();
 }
 else {
  if (cVar2 != '\x02') {
   return 0;
  }
  bVar3 = sub_FFF5AE91('\0');
  uVar1 = (ushort)bVar3;
 }
 return uVar1;
}

/* @@ 0xFFF4D7FE sub_FFF4D7FE | 28B | ghidra | callers(3): sub_FFF261D8, sub_FFF2A690, sub_FFF3DAA5 */
void sub_FFF4D7FE(undefined1 *param_1,uint param_2)
{
 sub_FFF5722F(param_1,param_2 & 0xff);
 return;
}

/* @@ 0xFFF4D804 sub_FFF4D804 | 30B | ghidra | callers(2): sub_FFF261D8, sub_FFF2A690 */
void sub_FFF4D804(undefined1 *param_1,uint param_2)
{
 sub_FFF57245(param_1,param_2 & 0xff);
 return;
}

/* @@ 0xFFF4D80A sub_FFF4D80A | 4B | ghidra | callers(0):  */
undefined4 sub_FFF4D80A(void)
{
 undefined4 uVar1;
 uVar1 = sub_FFF5725D();
 return uVar1;
}

/* @@ 0xFFF4D80E sub_FFF4D80E | 4B | ghidra | callers(1): sub_FFF4CC5A */
undefined1 sub_FFF4D80E(void)
{
 undefined1 uVar1;
 uVar1 = sub_FFF5726A();
 return uVar1;
}

/* @@ 0xFFF4D812 sub_FFF4D812 | 4B | ghidra | callers(1): sub_FFF261D8 */
undefined1 sub_FFF4D812(void)
{
 undefined1 uVar1;
 uVar1 = sub_FFF571E9();
 return uVar1;
}

/* @@ 0xFFF4D816 sub_FFF4D816 | 12B | ghidra | callers(1): sub_FFF51DE2 */
void sub_FFF4D816(undefined1 *param_1)
{
 undefined4 *puVar1;
 int iVar2;
 puVar1 = &DAT_0000d063;
 for (iVar2 = 0x3f; iVar2 != 0; iVar2 = iVar2 + -1) {
  *param_1 = *(undefined1 *)puVar1;
  param_1 = param_1 + 1;
  puVar1 = (undefined4 *)((int)puVar1 + 1);
 }
 return;
}

/* @@ 0xFFF4D822 sub_FFF4D822 | 4B | ghidra | callers(2): sub_FFF261D8, sub_FFF4CC5A */
undefined2 sub_FFF4D822(void)
{
 undefined2 uVar1;
 uVar1 = sub_FFF57201();
 return uVar1;
}

/* @@ 0xFFF4D826 sub_FFF4D826 | 4B | ghidra | callers(1): sub_FFF261D8 */
undefined2 sub_FFF4D826(void)
{
 undefined2 uVar1;
 uVar1 = sub_FFF58C53();
 return uVar1;
}

/* @@ 0xFFF4D82A sub_FFF4D82A | 7B | ghidra | callers(14): sub_FFF1F4C7, sub_FFF3470C, sub_FFF3EFFB, sub_FFF4CC77, sub_FFF4CC86 */
void sub_FFF4D82A(void)
{
 sub_FFF4DAC9(1,0);
 return;
}

/* @@ 0xFFF4D831 sub_FFF4D831 | 7B | ghidra | callers(0):  */
void sub_FFF4D831(void)
{
 sub_FFF4DAC9(1,1);
 return;
}

/* @@ 0xFFF4D838 sub_FFF4D838 | 125B | ghidra | callers(1): sub_FFF4CB7D */
undefined4 sub_FFF4D838(uint param_1,char param_2)
{
 bool bVar1;
 short sVar3;
 int iVar2;
 undefined4 uVar4;
 uint uVar5;
 byte local_1c [4];
 ushort local_18 [2];
 ushort local_14 [2];
 local_1c[0] = sub_FFF571E9();
 uVar4 = 0;
 uVar5 = 0xfff4d84c;
 local_18[0] = sub_FFF57201();
 bVar1 = false;
 local_14[0] = local_18[0];
 if (local_18[0] == 0xffff) {
  local_14[0] = 0;
  local_18[0] = 0;
  bVar1 = true;
 }
 else {
  for (; param_2 != '\0'; param_2 = param_2 + -1) {
   sVar3 = sub_FFF58C53();
   uVar5 = 0xfff4d87b;
   local_14[0] = sub_FFF1ADA0(local_14[0],0,sVar3 - 1,param_1 & 0xff);
  }
 }
 iVar2 = sub_FFF57094(local_14,local_18,local_1c,param_1 & 0xff,uVar5 & 0xffff);
 if ((iVar2 == 1) && ((local_14[0] != local_18[0] || (bVar1)))) {
  sub_FFF5720E(local_14[0]);
  sub_FFF5721B();
  uVar4 = 1;
 }
 return uVar4;
}

/* @@ 0xFFF4D8B5 sub_FFF4D8B5 | 38B | ghidra | callers(1): sub_FFF4D907 */
byte sub_FFF4D8B5(void)
{
 ushort uVar3;
 undefined4 uVar1;
 int iVar2;
 byte local_8 [4];
 byte local_4 [4];
 uVar3 = sub_FFF4D23C('\x02');
 local_8[0] = (byte)uVar3;
 local_4[0] = local_8[0];
 uVar1 = sub_FFF573DD();
 iVar2 = sub_FFF570FC(local_4,local_8,(char)uVar1,1);
 if (iVar2 != 1) {
  local_4[0] = 0xff;
 }
 return local_4[0];
}

/* @@ 0xFFF4D8DB sub_FFF4D8DB | 44B | ghidra | callers(1): sub_FFF4D907 */
ushort sub_FFF4D8DB(void)
{
 int iVar1;
 uint uVar2;
 ushort local_8 [2];
 ushort local_4 [2];
 uVar2 = 0xfff4d8e2;
 local_8[0] = sub_FFF4D23C('\x01');
 local_4[0] = local_8[0];
 iVar1 = sub_FFF57144(local_4,local_8,0,1,uVar2 & 0xffffff);
 if (iVar1 != 1) {
  local_4[0] = 0xffff;
 }
 return local_4[0];
}

/* @@ 0xFFF4D907 sub_FFF4D907 | 197B | ghidra | callers(1): sub_FFF4CB7D */
undefined4 sub_FFF4D907(uint param_1,char param_2)
{
 bool bVar5;
 char cVar6;
 undefined4 uVar1;
 ushort uVar3;
 ushort uVar4;
 byte bVar7;
 int iVar2;
 byte bVar8;
 undefined1 uVar9;
 char local_14 [8];
 bVar5 = sub_FFF5A82B();
 if (bVar5) {
  return 0;
 }
 cVar6 = sub_FFF57405();
 if (cVar6 == '\x01') {
  uVar1 = sub_FFF4DA2B(param_1 & 0xff,param_2);
  return uVar1;
 }
 if (cVar6 == '\x02') {
  uVar1 = sub_FFF4D9CC(param_1 & 0xff,param_2);
  return uVar1;
 }
 if ((cVar6 == '\x03') || (cVar6 == '\x04')) {
  sub_FFF57583(local_14,8);
  if (local_14[0] != '/') {
   bVar7 = sub_FFF4D8B5();
   iVar2 = sub_FFF573DD();
   bVar8 = sub_FFF5AE91(iVar2 == 0);
   if (bVar8 <= bVar7) {
    return 0;
   }
   goto LAB_fff4d99e;
  }
  uVar3 = sub_FFF4D8DB();
  uVar4 = sub_FFF58C53();
  if (uVar4 <= uVar3) {
   return 0;
  }
 }
 else {
  if (cVar6 == '\x05') {
   bVar7 = sub_FFF4D8B5();
   iVar2 = sub_FFF573DD();
   bVar8 = sub_FFF5AE91(iVar2 == 0);
   if (bVar8 <= bVar7) {
    return 0;
   }
LAB_fff4d99e:
   sub_FFF5745D(bVar7);
   uVar9 = 2;
   goto LAB_fff4d9bf;
  }
  if (cVar6 != '\x06') {
   return 0;
  }
  uVar3 = sub_FFF4D8DB();
  uVar4 = sub_FFF58C53();
  if (uVar4 <= uVar3) {
   return 0;
  }
 }
 sub_FFF57443(uVar3);
 uVar9 = 1;
LAB_fff4d9bf:
 sub_FFF4D1E9(uVar9);
 sub_FFF4D28F();
 return 1;
}

/* @@ 0xFFF4D9CC sub_FFF4D9CC | 95B | ghidra | callers(1): sub_FFF4D907 */
undefined4 sub_FFF4D9CC(uint param_1,char param_2)
{
 char cVar2;
 undefined4 uVar1;
 undefined4 uVar3;
 byte local_1c [4];
 byte local_18 [4];
 uVar3 = 0;
 local_1c[0] = 0;
 local_1c[0] = sub_FFF57451();
 local_18[0] = local_1c[0];
 cVar2 = sub_FFF5AE91('\0');
 if (cVar2 != '\0') {
  uVar1 = sub_FFF573DD();
  for (; param_2 != '\0'; param_2 = param_2 + -1) {
   local_18[0] = sub_FFF1AD3A(local_18[0],0,cVar2 - 1,param_1 & 0xff);
  }
  sub_FFF570FC(local_18,local_1c,(char)uVar1,param_1 & 0xff);
  if (local_18[0] != local_1c[0]) {
   sub_FFF5745D(local_18[0]);
   sub_FFF4D28F();
   uVar3 = 1;
  }
 }
 return uVar3;
}

/* @@ 0xFFF4DA2B sub_FFF4DA2B | 96B | ghidra | callers(1): sub_FFF4D907 */
undefined4 sub_FFF4DA2B(uint param_1,char param_2)
{
 short sVar1;
 undefined4 uVar2;
 uint uVar3;
 ushort local_18 [2];
 ushort local_14 [2];
 uVar2 = 0;
 local_18[0] = 0;
 local_18[0] = sub_FFF57435();
 uVar3 = 0xfff4da43;
 local_14[0] = local_18[0];
 sVar1 = sub_FFF58C53();
 if (sVar1 != 0) {
  for (; param_2 != '\0'; param_2 = param_2 + -1) {
   uVar3 = 0xfff4da58;
   local_14[0] = sub_FFF1ADA0(local_14[0],0,sVar1 - 1,param_1 & 0xff);
  }
  sub_FFF57144(local_14,local_18,0,param_1 & 0xff,uVar3 & 0xffffff);
  if (local_14[0] != local_18[0]) {
   sub_FFF57443(local_14[0]);
   sub_FFF4D28F();
   uVar2 = 1;
  }
 }
 return uVar2;
}

/* @@ 0xFFF4DA8B sub_FFF4DA8B | 62B | ghidra | callers(1): sub_FFF4CBF0 */
undefined4 sub_FFF4DA8B(void)
{
 bool bVar1;
 char cVar2;
 undefined4 uVar3;
 char local_c [8];
 bVar1 = sub_FFF5A82B();
 uVar3 = 1;
 if (!bVar1) {
  cVar2 = sub_FFF571AF();
  if (cVar2 != '\0') {
   cVar2 = sub_FFF57405();
   if ((cVar2 != '\x01') && (cVar2 != '\x06')) {
    if ((cVar2 != '\x03') && (cVar2 != '\x04')) {
     return 1;
    }
    sub_FFF57583(local_c,8);
    if (local_c[0] != '/') {
     return 1;
    }
   }
  }
  uVar3 = 0;
 }
 return uVar3;
}

/* @@ 0xFFF4DAC9 sub_FFF4DAC9 | 20B | ghidra | callers(7): sub_FFF4CB2B, sub_FFF4CB7D, sub_FFF4CBF0, sub_FFF4D82A, sub_FFF4D831 */
void sub_FFF4DAC9(undefined1 param_1,undefined1 param_2)
{
 DAT_0000e9d9 = 0;
 DAT_0000e6d6 = param_1;
 DAT_0000e6d7 = param_2;
 return;
}

/* @@ 0xFFF4DADD sub_FFF4DADD | 10B | ghidra | callers(1): sub_FFF37A7E */
bool sub_FFF4DADD(void)
{
 char cVar1;
 cVar1 = sub_FFF571AF();
 return cVar1 != '\0';
}

/* @@ 0xFFF4DAE7 sub_FFF4DAE7 | 46B | ghidra | callers(1): sub_FFF37A7E */
undefined4 sub_FFF4DAE7(void)
{
 char cVar2;
 bool bVar3;
 char cVar4;
 int iVar1;
 undefined4 uVar5;
 cVar2 = sub_FFF57405();
 bVar3 = sub_FFF5A82B();
 uVar5 = 0;
 if ((((bVar3) || (cVar4 = sub_FFF571AF(), cVar4 != '\x01')) ||
   (iVar1 = sub_FFF573DD(), iVar1 == 0)) || ((cVar2 != '\x01' && (cVar2 != '\0')))) {
  uVar5 = 1;
 }
 return uVar5;
}

/* @@ 0xFFF4DB15 sub_FFF4DB15 | 35B | ghidra | callers(1): sub_FFF37A7E */
undefined4 sub_FFF4DB15(void)
{
 char cVar1;
 bool bVar2;
 undefined4 uVar3;
 cVar1 = sub_FFF571AF();
 uVar3 = 0;
 if (cVar1 == '\x01') {
  cVar1 = sub_FFF57405();
  bVar2 = sub_FFF5A82B();
  if ((bVar2) || (cVar1 != '\x01')) {
   uVar3 = 1;
  }
 }
 return uVar3;
}

/* @@ 0xFFF4DB38 sub_FFF4DB38 | 10B | ghidra | callers(1): sub_FFF37A7E */
bool sub_FFF4DB38(void)
{
 char cVar1;
 cVar1 = sub_FFF571AF();
 return cVar1 != '\0';
}

/* @@ 0xFFF4DB42 sub_FFF4DB42 | 34B | ghidra | callers(0):  */
undefined4 sub_FFF4DB42(uint param_1)
{
 byte bVar2;
 int iVar1;
 undefined4 uVar3;
 bVar2 = sub_FFF571E9();
 uVar3 = 0;
 if (((uint)bVar2 != (param_1 & 0xff)) &&
  (iVar1 = sub_FFF4D0F5(param_1 & 0xff,'\x01'), iVar1 == 0xffff)) {
  uVar3 = 1;
 }
 return uVar3;
}

/* @@ 0xFFF4DB64 sub_FFF4DB64 | 14B | ghidra | callers(0):  */
bool sub_FFF4DB64(uint param_1)
{
 int iVar1;
 iVar1 = sub_FFF4D22C(param_1 & 0xff);
 return iVar1 == 0xffff;
}

/* @@ 0xFFF4DB72 sub_FFF4DB72 | 64B | ghidra | callers(1): sub_FFF37F68 */
undefined4 sub_FFF4DB72(uint param_1)
{
 byte bVar2;
 int iVar1;
 bVar2 = sub_FFF571E9();
 if ((uint)bVar2 != (param_1 & 0xff)) {
  iVar1 = sub_FFF4D0F5(param_1 & 0xff,'\x01');
  if (iVar1 == 0xffff) {
   return 1;
  }
  sub_FFF5720E((short)iVar1);
  sub_FFF5721B();
 }
 sub_FFF3EFC1();
 sub_FFF6626B();
 sub_FFF6F173();
 sub_FFF4DAC9(1,2);
 return 0;
}

/* @@ 0xFFF4DBB2 sub_FFF4DBB2 | 68B | ghidra | callers(1): sub_FFF37F9A */
undefined4 sub_FFF4DBB2(uint param_1)
{
 char cVar2;
 byte bVar3;
 int iVar1;
 cVar2 = sub_FFF57405();
 if ((cVar2 != '\x01') || (bVar3 = sub_FFF5741D(), (uint)bVar3 != (param_1 & 0xff))) {
  iVar1 = sub_FFF4D22C(param_1 & 0xff);
  if (iVar1 == 0xffff) {
   return 1;
  }
  sub_FFF4D1E9(1);
  sub_FFF57443((short)iVar1);
  sub_FFF4D28F();
  sub_FFF3EFEA();
 }
 sub_FFF4DAC9(1,2);
 return 0;
}

/* @@ 0xFFF4DBF6 sub_FFF4DBF6 | 77B | ghidra | callers(1): sub_FFF1C774 | strings:                      */
bool sub_FFF4DBF6(char param_1)
{
 undefined1 *puVar1;
 bool bVar2;
 undefined1 *puVar3;
 int iVar4;
 uint uVar5;
 uint uVar6;
 if (param_1 == '\0') {
  uVar5 = 1;
  do {
   uVar6 = uVar5 + 1;
   sub_FFF4DF2A(&DAT_fff9cd27,uVar5);
   uVar5 = uVar6;
  } while ((int)uVar6 < 6);
  puVar1 = &DAT_0000c35b;
  puVar3 = &DAT_fff9cd27;
  for (iVar4 = 0x14; iVar4 != 0; iVar4 = iVar4 + -1) {
   *puVar1 = *puVar3;
   puVar1 = puVar1 + 1;
   puVar3 = puVar3 + 1;
  }
  sub_FFF4EE96();
 }
 sub_FFF59A9E();
 sub_FFF5A8A8();
 sub_FFF449D0('\0');
 bVar2 = sub_FFF449B5((uint3)((DAT_0000db7e & 4) != 0));
 return bVar2;
}

/* @@ 0xFFF4DC43 sub_FFF4DC43 | 10B | ghidra | callers(1): sub_FFF1C774 */
void sub_FFF4DC43(void)
{
 _DAT_0000c797 = 0;
 return;
}

/* @@ 0xFFF4DC4D sub_FFF4DC4D | 168B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF4DC4D(void)
{
 sub_FFF468B8();
 sub_FFF4694A();
 sub_FFF46A00();
 sub_FFF479F2();
 sub_FFF4AFB1();
 sub_FFF46128();
 sub_FFF460BA();
 DAT_0000e9dd = 0;
 sub_FFF5054D();
 sub_FFF43AA4();
 sub_FFF4E555(DAT_0000c798,(undefined1 *)0x0);
 sub_FFF4F20F();
 sub_FFF4F32F();
 sub_FFF4F435();
 sub_FFF4EB62();
 return;
}

/* @@ 0xFFF4DC97 sub_FFF4DC97 | 10B | ghidra | callers(1): sub_FFF1B771 */
void sub_FFF4DC97(void)
{
 DAT_0000e9df = 1;
 return;
}

/* @@ 0xFFF4DCA1 sub_FFF4DCA1 | 24B | ghidra | callers(9): sub_FFF24B9F, sub_FFF25C17, sub_FFF3D58B, sub_FFF45E82, sub_FFF4E6B0 */
byte sub_FFF4DCA1(void)
{
 byte bVar1;
 bVar1 = 0xff;
 if ((DAT_0000d3be & 0x80) == 0) {
  bVar1 = DAT_0000d5eb & 0xf;
 }
 return bVar1;
}

/* @@ 0xFFF4DCB9 sub_FFF4DCB9 | 22B | ghidra | callers(6): sub_FFF46310, sub_FFF4E93D, sub_FFF4EB2B, sub_FFF4EE03, sub_FFF505AE */
undefined4 sub_FFF4DCB9(void)
{
 undefined4 uVar1;
 uVar1 = 0;
 if (((DAT_0000d5f8 & 0x80) == 0) && ((DAT_0000d5f9 & 0xf) == 8)) {
  uVar1 = 1;
 }
 return uVar1;
}

/* @@ 0xFFF4DCCF sub_FFF4DCCF | 43B | ghidra | callers(1): sub_FFF4F3B3 */
undefined4 sub_FFF4DCCF(void)
{
 int iVar1;
 byte bVar2;
 iVar1 = sub_FFF36DF5();
 if (iVar1 == 0) {
  bVar2 = DAT_0000d5f2;
 }
 else {
  bVar2 = sub_FFF36DC8();
  if (bVar2 != 1) {
   return 1;
  }
  bVar2 = DAT_0000d410;
 }
 if ((bVar2 & 0xf) == 8) {
  return 1;
 }
 return 0;
}

/* @@ 0xFFF4DCFA sub_FFF4DCFA | 14B | ghidra | callers(1): sub_FFF4ECED */
bool sub_FFF4DCFA(void)
{
 return (DAT_0000d5a8 & 0x80) != 0;
}

/* @@ 0xFFF4DD08 sub_FFF4DD08 | 44B | ghidra | callers(2): sub_FFF41339, sub_FFF4E93D */
undefined4 sub_FFF4DD08(void)
{
 undefined4 uVar1;
 uVar1 = 0;
 if ((((((DAT_0000da7e & 0x80) != 0) || ((DAT_0000da7e & 0x40) != 0)) || ((DAT_0000da7e & 8) != 0))
   || (((DAT_0000da7e & 4) != 0 || ((DAT_0000da7f & 0x80) != 0)))) ||
  (((DAT_0000da7f & 0x10) != 0 || (((DAT_0000da7f & 4) != 0 || ((DAT_0000da7f & 2) != 0)))))) {
  uVar1 = 1;
 }
 return uVar1;
}

/* @@ 0xFFF4DD34 sub_FFF4DD34 | 33B | ghidra | callers(2): sub_FFF41339, sub_FFF416F9 */
undefined4 sub_FFF4DD34(void)
{
 bool bVar1;
 undefined4 uVar2;
 bVar1 = sub_FFF464A7();
 uVar2 = 0;
 if (((bVar1) || (bVar1 = sub_FFF464B5(), bVar1)) || (bVar1 = sub_FFF445DE(), bVar1)) {
  uVar2 = 1;
 }
 return uVar2;
}

/* @@ 0xFFF4DD55 sub_FFF4DD55 | 54B | ghidra | callers(1): sub_FFF4E93D */
undefined4 sub_FFF4DD55(void)
{
 undefined4 uVar1;
 uVar1 = 0;
 if (((((((DAT_0000da7c._0_1_ & 0x80) != 0) || ((DAT_0000da7c._0_1_ & 0x40) != 0)) ||
    ((DAT_0000da7c._0_1_ & 8) != 0)) ||
   (((DAT_0000da7c._0_1_ & 4) != 0 || (((byte)DAT_0000da7c & 0x80) != 0)))) ||
   ((((byte)DAT_0000da7c & 0x20) != 0 ||
   ((((byte)DAT_0000da7c & 0x10) != 0 || (((byte)DAT_0000da7c & 8) != 0)))))) ||
  ((((byte)DAT_0000da7c & 4) != 0 || (((byte)DAT_0000da7c & 2) != 0)))) {
  uVar1 = 1;
 }
 return uVar1;
}

/* @@ 0xFFF4DD8B sub_FFF4DD8B | 100B | ghidra | callers(1): sub_FFF3F511 */
void sub_FFF4DD8B(void)
{
 byte bVar1;
 bool bVar2;
 if ((DAT_0000d5a8 & 0x80) != 0) {
  DAT_0000d614 = 0xff;
  return;
 }
 bVar1 = DAT_0000d5f2 & 0xf;
 bVar2 = (DAT_0000d3be & 0x80) != 0;
 if ((bVar1 != DAT_0000d614) || (bVar2 != (bool)DAT_0000d615)) {
  sub_FFF44E23();
  sub_FFF445C9();
  sub_FFF4F318();
 }
 DAT_0000d614 = bVar1;
 DAT_0000d615 = bVar2;
 return;
}

/* @@ 0xFFF4DDEF sub_FFF4DDEF | 25B | ghidra | callers(3): sub_FFF0F487, sub_FFF107BA, sub_FFF1E125 */
undefined4 sub_FFF4DDEF(void)
{
 bool bVar1;
 undefined4 uVar2;
 bVar1 = sub_FFF51364();
 uVar2 = 0;
 if ((bVar1) || (bVar1 = sub_FFF53DA1(), bVar1)) {
  uVar2 = 1;
 }
 return uVar2;
}

/* @@ 0xFFF4DE08 sub_FFF4DE08 | 9B | ghidra | callers(53): sub_FFF110E6, sub_FFF118E9, sub_FFF156A1, sub_FFF15BE8, sub_FFF15FF2 */
undefined4 sub_FFF4DE08(void)
{
 undefined4 in_R1;
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 return in_R1;
}

/* @@ 0xFFF4DE11 sub_FFF4DE11 | 10B | ghidra | callers(2): sub_FFF25C17, sub_FFF43BC7 */
undefined1 sub_FFF4DE11(void)
{
 return DAT_0000c344;
}

/* @@ 0xFFF4DE1B sub_FFF4DE1B | 10B | ghidra | callers(2): sub_FFF25C17, sub_FFF43BC7 */
undefined1 sub_FFF4DE1B(void)
{
 return DAT_0000c345;
}

/* @@ 0xFFF4DE25 sub_FFF4DE25 | 10B | ghidra | callers(0):  */
undefined1 sub_FFF4DE25(void)
{
 return DAT_0000c349;
}

/* @@ 0xFFF4DE2F sub_FFF4DE2F | 10B | ghidra | callers(0):  */
undefined1 sub_FFF4DE2F(void)
{
 return DAT_0000c33d;
}

/* @@ 0xFFF4DE39 sub_FFF4DE39 | 28B | ghidra | callers(3): sub_FFF18CB1, sub_FFF4E85D, sub_FFF4EAF2 */
uint sub_FFF4DE39(void)
{
 return ((byte)(&DAT_0000d3c4)[(uint)DAT_0000d5ad * 0x24] & 0x1f) >> 3;
}

/* @@ 0xFFF4DE55 sub_FFF4DE55 | 45B | ghidra | callers(2): sub_FFF43BC1, sub_FFF43BC7 */
undefined4 sub_FFF4DE55(void)
{
 undefined4 uVar1;
 uVar1 = 0;
 if (((DAT_0000d3be & 0x40) == 0) &&
  (((byte)(&DAT_0000d3c4)[(uint)DAT_0000d5ad * 0x24] & 7) >> 1 != 0)) {
  uVar1 = 1;
 }
 return uVar1;
}

/* @@ 0xFFF4DE82 sub_FFF4DE82 | 21B | ghidra | callers(1): sub_FFF4EAF2 */
undefined1 sub_FFF4DE82(void)
{
 return (&DAT_0000d3cd)[(uint)DAT_0000d5ad * 0x24];
}

/* @@ 0xFFF4DE97 sub_FFF4DE97 | 10B | ghidra | callers(2): sub_FFF43FC3, sub_FFF4E93D */
undefined1 sub_FFF4DE97(void)
{
 return DAT_0000c33c;
}

/* @@ 0xFFF4DEA1 sub_FFF4DEA1 | 31B | ghidra | callers(1): sub_FFF4E93D */
void sub_FFF4DEA1(char param_1)
{
 DAT_0000c33c = param_1;
 if (param_1 == '\0') {
  DAT_0000d6bf = DAT_0000d6bf & 0x7f;
 }
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 return;
}

/* @@ 0xFFF4DEC0 sub_FFF4DEC0 | 78B | ghidra | callers(1): sub_FFF4EE0F */
uint sub_FFF4DEC0(void)
{
 bool bVar1;
 uint uVar2;
 bVar1 = sub_FFF54E36();
 uVar2 = 0;
 if (DAT_0000c355 != '\0') {
  uVar2 = 0x10;
 }
 if (DAT_0000c356 != '\0') {
  uVar2 = uVar2 | 8;
 }
 if (DAT_0000c357 != '\0') {
  uVar2 = uVar2 | 4;
 }
 if ((DAT_0000c358 != '\0') && (!bVar1)) {
  uVar2 = uVar2 | 2;
 }
 if ((DAT_0000c359 != '\0') && (!bVar1)) {
  uVar2 = uVar2 | 1;
 }
 if ((DAT_0000c35a != '\0') && (!bVar1)) {
  uVar2 = uVar2 | 0x20;
 }
 if (uVar2 == 0) {
  uVar2 = 8;
 }
 return uVar2;
}

/* @@ 0xFFF4DF0E sub_FFF4DF0E | 28B | ghidra | callers(6): sub_FFF0B80F, sub_FFF2E6C3, sub_FFF4627D, sub_FFF4DF5F, sub_FFF4DFD2 */
bool sub_FFF4DF0E(undefined1 *param_1,uint param_2)
{
 bool bVar1;
 bVar1 = sub_FFF175AE((uint)(&DAT_0001b5b9 + ((param_2 & 0xff) - 1) * 0x14),param_1,0x14);
 return bVar1;
}

/* @@ 0xFFF4DF2A sub_FFF4DF2A | 28B | ghidra | callers(4): sub_FFF0A3BA, sub_FFF4DBF6, sub_FFF4DF46, sub_FFF4DF92 */
bool sub_FFF4DF2A(byte *param_1,uint param_2)
{
 bool bVar1;
 bVar1 = sub_FFF1754D((uint)(&DAT_0001b5b9 + ((param_2 & 0xff) - 1) * 0x14),param_1,0x14);
 return bVar1;
}

/* @@ 0xFFF4DF46 sub_FFF4DF46 | 25B | ghidra | callers(0):  */
undefined4 sub_FFF4DF46(byte *param_1,undefined1 *param_2)
{
 sub_FFF4DF2A(param_1,(uint)(byte)DAT_00003420);
 *param_2 = 4;
 return 1;
}

/* @@ 0xFFF4DF5F sub_FFF4DF5F | 51B | ghidra | callers(1): sub_FFF3BA5F */
void sub_FFF4DF5F(void)
{
 undefined4 in_stack_fffffff8;
 sub_FFF4DF0E(&DAT_0000d6ab,(uint)(byte)DAT_00003420);
 sub_FFF15617(3,0,&DAT_0000d6ab,0x14,CONCAT13(1,(int3)in_stack_fffffff8),sub_FFF4DF46);
 return;
}

/* @@ 0xFFF4DF92 sub_FFF4DF92 | 64B | ghidra | callers(1): sub_FFF2E41D */
bool sub_FFF4DF92(uint param_1)
{
 undefined1 *puVar1;
 byte *pbVar2;
 bool bVar3;
 int iVar4;
 byte *pbVar5;
 if ((param_1 & 0xff) == (uint)DAT_0000d696) {
  puVar1 = &DAT_0000d697;
  for (iVar4 = 0x14; iVar4 != 0; iVar4 = iVar4 + -1) {
   *puVar1 = 0x20;
   puVar1 = puVar1 + 1;
  }
 }
 pbVar5 = (byte *)((param_1 & 3) * 0x14 + 0x904);
 pbVar2 = pbVar5;
 for (iVar4 = 0x14; iVar4 != 0; iVar4 = iVar4 + -1) {
  *pbVar2 = 0x20;
  pbVar2 = pbVar2 + 1;
 }
 bVar3 = sub_FFF4DF2A(pbVar5,param_1 & 0xff);
 return bVar3;
}

/* @@ 0xFFF4DFD2 sub_FFF4DFD2 | 37B | ghidra | callers(2): sub_FFF347B9, sub_FFF347D3 */
undefined1 * sub_FFF4DFD2(byte param_1,undefined1 *param_2)
{
 undefined1 *puVar1;
 bool bVar2;
 int iVar3;
 DAT_0000c797 = param_1;
 if (param_1 == 0) {
  return (undefined1 *)0x0;
 }
 puVar1 = &DAT_0000d697;
 if (param_2 == (undefined1 *)0x0) {
  bVar2 = sub_FFF4DF0E(&DAT_0000d697,(uint)param_1);
  return (undefined1 *)(uint)bVar2;
 }
 for (iVar3 = 0x14; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *param_2;
  puVar1 = puVar1 + 1;
  param_2 = param_2 + 1;
 }
 return puVar1;
}

/* @@ 0xFFF4DFF7 sub_FFF4DFF7 | 56B | ghidra | callers(0):  */
uint sub_FFF4DFF7(uint param_1)
{
 uint uVar1;
 bool bVar2;
 undefined1 *puVar3;
 undefined2 *puVar4;
 uint uVar5;
 int iVar6;
 iVar6 = 4;
 puVar4 = &DAT_000008fc;
 puVar3 = &DAT_00000904;
 uVar5 = param_1;
 do {
  uVar1 = uVar5 & 0xffff;
  if (uVar1 < 6) {
   *puVar4 = (short)uVar5;
   if (uVar1 != 0) {
    bVar2 = sub_FFF4DF0E(puVar3,uVar5 & 0xff);
    param_1 = (uint)bVar2;
   }
  }
  else {
   *puVar4 = 0xffff;
  }
  uVar5 = uVar1 + 1;
  puVar3 = puVar3 + 0x14;
  puVar4 = puVar4 + 1;
  iVar6 = iVar6 + -1;
 } while (iVar6 != 0);
 return param_1;
}

/* @@ 0xFFF4E02F sub_FFF4E02F | 60B | ghidra | callers(1): sub_FFF2B8AD */
void sub_FFF4E02F(uint param_1)
{
 sub_FFF4DFF7(param_1 & 0xffff);
 return;
}

/* @@ 0xFFF4E033 sub_FFF4E033 | 23B | ghidra | callers(5): sub_FFF11C5D, sub_FFF43B83, sub_FFF4FE07, sub_FFF56CE8, sub_FFF5842A */
void sub_FFF4E033(undefined1 *param_1)
{
 sub_FFF57B6D(param_1,&DAT_0000d3ce + (uint)DAT_0000d5ad * 0x24);
 return;
}

/* @@ 0xFFF4E04A sub_FFF4E04A | 20B | ghidra | callers(2): sub_FFF4ED2A, sub_FFF4FAE6 */
undefined * sub_FFF4E04A(void)
{
 return &DAT_0000d3ce + (uint)DAT_0000d5ad * 0x24;
}

/* @@ 0xFFF4E05E sub_FFF4E05E | 6B | ghidra | callers(2): sub_FFF4E48E, sub_FFF56CE8 */
void sub_FFF4E05E(int param_1,char *param_2)
{
 sub_FFF57B0A((char *)(param_1 + 0xf),param_2);
 return;
}

/* @@ 0xFFF4E064 sub_FFF4E064 | 7B | ghidra | callers(1): sub_FFF4E101 */
void sub_FFF4E064(int param_1,undefined1 *param_2)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = (undefined1 *)(param_1 + 0xf);
 for (iVar2 = 7; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = *param_2;
  puVar1 = puVar1 + 1;
  param_2 = param_2 + 1;
 }
 return;
}

/* @@ 0xFFF4E06B sub_FFF4E06B | 23B | ghidra | callers(4): sub_FFF43B83, sub_FFF4FE07, sub_FFF56CE8, sub_FFF5842A */
void sub_FFF4E06B(undefined1 *param_1)
{
 sub_FFF57B6D(param_1,&DAT_0000d3d5 + (uint)DAT_0000d5ad * 0x24);
 return;
}

/* @@ 0xFFF4E082 sub_FFF4E082 | 20B | ghidra | callers(2): sub_FFF4ED2A, sub_FFF4FAE6 */
undefined * sub_FFF4E082(void)
{
 return &DAT_0000d3d5 + (uint)DAT_0000d5ad * 0x24;
}

/* @@ 0xFFF4E096 sub_FFF4E096 | 7B | ghidra | callers(3): sub_FFF4E38A, sub_FFF4E4AB, sub_FFF56CE8 */
void sub_FFF4E096(int param_1,char *param_2)
{
 sub_FFF57B0A((char *)(param_1 + 0x16),param_2);
 return;
}

/* @@ 0xFFF4E09D sub_FFF4E09D | 8B | ghidra | callers(1): sub_FFF4E101 */
void sub_FFF4E09D(int param_1,undefined1 *param_2)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = (undefined1 *)(param_1 + 0x16);
 for (iVar2 = 7; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = *param_2;
  puVar1 = puVar1 + 1;
  param_2 = param_2 + 1;
 }
 return;
}

/* @@ 0xFFF4E0A5 sub_FFF4E0A5 | 23B | ghidra | callers(4): sub_FFF43B83, sub_FFF4FE07, sub_FFF56CE8, sub_FFF5842A */
void sub_FFF4E0A5(undefined1 *param_1)
{
 sub_FFF57B6D(param_1,&DAT_0000d3dc + (uint)DAT_0000d5ad * 0x24);
 return;
}

/* @@ 0xFFF4E0BC sub_FFF4E0BC | 20B | ghidra | callers(2): sub_FFF4ED2A, sub_FFF4FAE6 */
undefined * sub_FFF4E0BC(void)
{
 return &DAT_0000d3dc + (uint)DAT_0000d5ad * 0x24;
}

/* @@ 0xFFF4E0D0 sub_FFF4E0D0 | 7B | ghidra | callers(3): sub_FFF4E38A, sub_FFF4E4FC, sub_FFF56CE8 */
void sub_FFF4E0D0(int param_1,char *param_2)
{
 sub_FFF57B0A((char *)(param_1 + 0x1d),param_2);
 return;
}

/* @@ 0xFFF4E0D7 sub_FFF4E0D7 | 8B | ghidra | callers(1): sub_FFF4E101 */
void sub_FFF4E0D7(int param_1,undefined1 *param_2)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = (undefined1 *)(param_1 + 0x1d);
 for (iVar2 = 7; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = *param_2;
  puVar1 = puVar1 + 1;
  param_2 = param_2 + 1;
 }
 return;
}

/* @@ 0xFFF4E0DF sub_FFF4E0DF | 34B | ghidra | callers(4): sub_FFF1208F, sub_FFF12159, sub_FFF28A97, sub_FFF57EA9 */
void sub_FFF4E0DF(int param_1,int param_2)
{
 char cVar2;
 uint uVar1;
 cVar2 = sub_FFF2BE21();
 uVar1 = sub_FFF1B387(param_1,param_2 - 2U & 0xff,cVar2);
 if (uVar1 != 0) {
  *(undefined2 *)(param_1 + uVar1) = 0x2047;
 }
 return;
}

/* @@ 0xFFF4E101 sub_FFF4E101 | 357B | ghidra | callers(1): sub_FFF4E38A */
void sub_FFF4E101(void)
{
 bool bVar1;
 int iVar2;
 char acStack_18 [8];
 char acStack_10 [8];
 if (DAT_0000bf33 == '\0') {
  if (((DAT_0000c340 != '\0') && (DAT_0000c0d9 != 0xbb)) && ((DAT_0000e9e4 & 7) == 0)) {
   sub_FFF57B0A(acStack_18,&DAT_0000e9f4);
   iVar2 = sub_FFF7B5FB(&DAT_0000d5d0,acStack_18,7);
   if (iVar2 != 0) {
    iVar2 = sub_FFF7B5FB(acStack_18,&LAB_fff9cd20,7);
    if (iVar2 != 0) {
     sub_FFF4E064(0xd5c1,acStack_18);
     sub_FFF4F2FB();
     if (DAT_0000c0d9 == 0x83) {
      DAT_0000d5ab = DAT_0000d5ab | 0x10;
     }
    }
   }
  }
  if ((((DAT_0000c341 != '\0') && (DAT_0000c0d9 != 0xbc)) &&
    ((DAT_0000c0d9 != 0xbd && ((DAT_0000c0d9 != 0x85 && ((DAT_0000e9e4 & 7) == 0)))))) &&
   ((DAT_0000e9e4 & 0x40) == 0)) {
   sub_FFF57B0A(acStack_10,&DAT_0000ea08);
   iVar2 = sub_FFF7B5FB(&DAT_0000d5d7,acStack_10,7);
   bVar1 = false;
   if ((iVar2 != 0) && (iVar2 = sub_FFF7B5FB(acStack_10,&LAB_fff9cd20,7), iVar2 != 0)) {
    sub_FFF4E09D(0xd5c1,acStack_10);
    sub_FFF4F2FB();
    bVar1 = true;
   }
   sub_FFF57B0A(acStack_10,&DAT_0000ea00);
   iVar2 = sub_FFF7B5FB(&DAT_0000d5de,acStack_10,7);
   if ((iVar2 != 0) && (iVar2 = sub_FFF7B5FB(acStack_10,&LAB_fff9cd20,7), iVar2 != 0)) {
    sub_FFF4E0D7(0xd5c1,acStack_10);
    sub_FFF4F2FB();
    bVar1 = true;
   }
   if ((bVar1) && (DAT_0000c0d9 == 0x83)) {
    DAT_0000d5ab = DAT_0000d5ab | 0x10;
   }
  }
 }
 return;
}

/* @@ 0xFFF4E266 sub_FFF4E266 | 292B | ghidra | callers(0):  */
void sub_FFF4E266(void)
{
 bool bVar1;
 int iVar2;
 char acStack_14 [7];
 char local_d;
 if (((((DAT_0000bf33 == '\0') && (DAT_0000c33f != '\0')) && (DAT_0000c0d9 != 0xbc)) &&
   ((DAT_0000c0d9 != 0xbd && (DAT_0000c0d9 != 0x85)))) && ((DAT_0000e9e4 & 7) == 1)) {
  sub_FFF57B6D(acStack_14,&DAT_0000d5d7);
  bVar1 = false;
  if (((local_d == 'A') || (local_d == ' ')) && ((DAT_0000ea0f == 'A' || (DAT_0000ea0f == ' '))))
  {
   iVar2 = sub_FFF7B5FB(acStack_14,&DAT_0000ea08,7);
  }
  else {
   iVar2 = sub_FFF7B5FB(acStack_14,&DAT_0000ea08,8);
  }
  if (iVar2 != 0) {
   iVar2 = sub_FFF7B5FB(&DAT_0000d5d7,&DAT_0000d5de,7);
   if (iVar2 == 0) {
    sub_FFF4E0D0(0xd5c1,&DAT_0000ea08);
   }
   sub_FFF4E096(0xd5c1,&DAT_0000ea08);
   bVar1 = true;
  }
  if (DAT_0000ea07 == 'G') {
   sub_FFF57B6D(acStack_14,&DAT_0000d5de);
   iVar2 = sub_FFF7B5FB(acStack_14,&DAT_0000ea00,8);
   if (iVar2 != 0) {
    sub_FFF4E0D0(0xd5c1,&DAT_0000ea00);
    bVar1 = true;
   }
  }
  if (bVar1) {
   sub_FFF4F2FB();
   if (DAT_0000c0d9 == 0x83) {
    DAT_0000d5ab = DAT_0000d5ab | 0x10;
   }
   sub_FFF11A7B(4,(byte *)0x0);
   sub_FFF05BD0(3);
  }
 }
 return;
}

/* @@ 0xFFF4E38A sub_FFF4E38A | 351B | ghidra | callers(1): sub_FFF44368 | strings:          */
void sub_FFF4E38A(void)
{
 int iVar1;
 iVar1 = sub_FFF7B5FB(&DAT_0000ea22,&DAT_0000ea10,8);
 if ((iVar1 == 0) && (iVar1 = sub_FFF7B5FB(&DAT_0000ea22,"        ",8), iVar1 != 0)) {
  sub_FFF3E934();
  sub_FFF3EA12();
  sub_FFF4E101();
  sub_FFF4E266();
  return;
 }
 return;
}

/* @@ 0xFFF4E3C5 sub_FFF4E3C5 | 195B | ghidra | callers(3): sub_FFF06F67, sub_FFF0A4CF, sub_FFF0B941 */
byte sub_FFF4E3C5(void)
{
 int iVar1;
 bool bVar2;
 byte local_4;
 if (((DAT_0000d3be & 0x80) == 0) && (((&DAT_0000d3c3)[(uint)DAT_0000d5ad * 0x24] & 0xf) == 8)) {
  bVar2 = (DAT_0000e9e1 & 0x10) != 0;
  if (bVar2) {
   local_4 = 0x40;
  }
  else {
   local_4 = 0;
  }
  if (bVar2 && ((DAT_0000e9e2 & 0x80) != 0 || (DAT_0000d618 & 0x40) != 0)) {
   local_4 = local_4 | 0x10;
  }
  if ((DAT_0000e9e2 & 0x10) != 0) {
   local_4 = local_4 | 8;
  }
  if ((DAT_0000e9e2 & 0x20) != 0) {
   local_4 = local_4 | 4;
  }
  if ((DAT_0000e9e3 & 2) != 0) {
   local_4 = local_4 | 2;
  }
  iVar1 = sub_FFF24D3D();
  if (iVar1 != 0) {
   local_4 = local_4 | 1;
  }
  if ((DAT_0000d618 & 1) == 0) {
   if ((DAT_0000d618 & 2) == 0) {
    DAT_0000d618 = DAT_0000d618 & 0x7f;
   }
   else {
    DAT_0000d618 = DAT_0000d618 | 0x80;
    local_4 = local_4 | 0x20;
   }
   DAT_0000d618 = DAT_0000d618 | 1;
  }
  else if ((DAT_0000d618 & 0x80) != 0) {
   local_4 = local_4 | 0x20;
  }
 }
 else if ((DAT_0000d618 & 1) == 0) {
  if ((DAT_0000d618 & 2) == 0) {
   local_4 = 0;
  }
  else {
   local_4 = 0x20;
  }
 }
 else {
  if ((DAT_0000d618 & 0x80) == 0) {
   DAT_0000d618 = DAT_0000d618 & 0xfd;
   local_4 = 0;
  }
  else {
   DAT_0000d618 = DAT_0000d618 | 2;
   local_4 = 0x20;
  }
  DAT_0000d618 = DAT_0000d618 & 0xfe;
 }
 return local_4;
}

/* @@ 0xFFF4E488 sub_FFF4E488 | 6B | ghidra | callers(3): sub_FFF0B7BF, sub_FFF2E6C3, sub_FFF4BD49 */
bool sub_FFF4E488(undefined1 *param_1,uint param_2)
{
 bool bVar1;
 bVar1 = sub_FFF4EEB5(param_1,param_2 & 0xff);
 return bVar1;
}

/* @@ 0xFFF4E48E sub_FFF4E48E | 29B | ghidra | callers(1): sub_FFF0A281 */
void sub_FFF4E48E(char *param_1)
{
 sub_FFF3E934();
 sub_FFF3EA12();
 sub_FFF4E05E(0xd5c1,param_1);
 sub_FFF3EEFF();
 return;
}

/* @@ 0xFFF4E4AB sub_FFF4E4AB | 81B | ghidra | callers(1): sub_FFF0A281 */
undefined4 sub_FFF4E4AB(char *param_1)
{
 int iVar1;
 undefined4 uVar2;
 sub_FFF3E934();
 sub_FFF3EA12();
 sub_FFF4E096(0xd5c1,param_1);
 uVar2 = 0;
 if ((param_1[7] == 'G') && (iVar1 = sub_FFF7B5FB(&DAT_0000d5de,&LAB_fff9cd20,7), iVar1 != 0)) {
  uVar2 = 1;
  DAT_0000d5dd = DAT_0000d5dd & 0x80 | 0x20;
 }
 sub_FFF3EEFF();
 return uVar2;
}

/* @@ 0xFFF4E4FC sub_FFF4E4FC | 89B | ghidra | callers(1): sub_FFF0A281 */
undefined4 sub_FFF4E4FC(char *param_1)
{
 int iVar1;
 undefined4 uVar2;
 sub_FFF3E934();
 sub_FFF3EA12();
 uVar2 = 0;
 if (((DAT_0000d5dd & 0x7f) == 0x47) && (iVar1 = sub_FFF7B5FB(param_1,&DAT_fff9cd18,8), iVar1 != 0)
  ) {
  uVar2 = 1;
  DAT_0000d5dd = DAT_0000d5dd & 0x80 | 0x20;
 }
 sub_FFF4E0D0(0xd5c1,param_1);
 sub_FFF3EEFF();
 return uVar2;
}

/* @@ 0xFFF4E555 sub_FFF4E555 | 67B | ghidra | callers(5): sub_FFF0A1FA, sub_FFF346E2, sub_FFF4C0BF, sub_FFF4C291, sub_FFF4DC4D */
void sub_FFF4E555(byte param_1,undefined1 *param_2)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = &DAT_0000ea22;
 DAT_0000c798 = param_1;
 if (param_2 == (undefined1 *)0x0) {
  sub_FFF4EEB5(&DAT_0000ea22,(uint)param_1);
 }
 else {
  for (iVar2 = 0xc; iVar2 != 0; iVar2 = iVar2 + -1) {
   *puVar1 = *param_2;
   puVar1 = puVar1 + 1;
   param_2 = param_2 + 1;
  }
 }
 sub_FFF47156();
 sub_FFF4A2BD();
 sub_FFF43BA1(&DAT_0000ea22);
 return;
}

/* @@ 0xFFF4E58B sub_FFF4E58B | 27B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF4E58B(void)
{
 DAT_0000d7c5 = DAT_0000d7c5 & 0x3f;
 DAT_0000d696 = DAT_0000c797;
 return;
}

/* @@ 0xFFF4E5A6 sub_FFF4E5A6 | 10B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF4E5A6(void)
{
 DAT_00000870 = 0;
 return;
}

/* @@ 0xFFF4E5B0 sub_FFF4E5B0 | 34B | ghidra | callers(0):  */
undefined4 sub_FFF4E5B0(undefined4 param_1,undefined4 param_2,undefined4 param_3)
{
 DAT_00000870 = '\x01';
 DAT_00000874 = param_1;
 DAT_00000878 = param_2;
 DAT_0000087c = param_3;
 do {
  sub_FFF430F9();
 } while (DAT_00000870 != '\0');
 return 0;
}

/* @@ 0xFFF4E5D2 sub_FFF4E5D2 | 34B | ghidra | callers(0):  */
undefined4 sub_FFF4E5D2(undefined4 param_1,undefined4 param_2,undefined4 param_3)
{
 DAT_00000870 = '\x02';
 DAT_00000874 = param_1;
 DAT_00000878 = param_2;
 DAT_0000087c = param_3;
 do {
  sub_FFF430F9();
 } while (DAT_00000870 != '\0');
 return 0;
}

/* @@ 0xFFF4E5F4 sub_FFF4E5F4 | 109B | ghidra | callers(2): sub_FFF28C7C, sub_FFF4E661 */
uint sub_FFF4E5F4(uint param_1)
{
 uint uVar1;
 byte *pbVar2;
 bool bVar3;
 uint uVar4;
 int iVar5;
 pbVar2 = DAT_00000878;
 uVar1 = DAT_00000874;
 if (DAT_0000da28 == '\0') {
  if (DAT_00000870 == '\x01') {
   bVar3 = sub_FFF175AE(DAT_00000874,DAT_00000878,DAT_0000087c);
   param_1 = (uint)bVar3;
  }
  else {
   if (DAT_00000870 != '\x02') {
    return param_1;
   }
   uVar4 = 0x20 - (DAT_00000874 & 0x1f);
   if (DAT_0000087c < uVar4) {
    uVar4 = DAT_0000087c;
   }
   iVar5 = DAT_0000087c - uVar4;
   bVar3 = sub_FFF1754D(DAT_00000874,DAT_00000878,uVar4);
   param_1 = (uint)bVar3;
   if (iVar5 != 0) {
    DAT_00000874 = uVar1 + uVar4;
    DAT_00000878 = pbVar2 + uVar4;
    DAT_0000087c = iVar5;
    return param_1;
   }
  }
  DAT_00000870 = '\0';
 }
 return param_1;
}

/* @@ 0xFFF4E661 sub_FFF4E661 | 20B | ghidra | callers(2): sub_FFF17626, sub_FFF28FBC */
void sub_FFF4E661(void)
{
 bool bVar1;
 while( true ) {
  bVar1 = sub_FFF57E9A();
  if (bVar1 == 0) break;
  sub_FFF4E5F4((uint)bVar1);
  sub_FFF57EA9();
 }
 sub_FFF57EA9();
 return;
}

/* @@ 0xFFF4E675 sub_FFF4E675 | 14B | ghidra | callers(2): sub_FFF1B771, sub_FFF4E683 */
void sub_FFF4E675(void)
{
 DAT_0000e703 = 0;
 sub_FFF453E0('\0');
 return;
}

/* @@ 0xFFF4E683 sub_FFF4E683 | 45B | ghidra | callers(3): sub_FFF28C7C, sub_FFF28ED0, sub_FFF28FBC */
void sub_FFF4E683(void)
{
 if (DAT_0000aaf5 == '\0') {
  if (DAT_0000e703 != '\0') {
   sub_FFF4E675();
LAB_fff4e6ab:
   sub_FFF44E23();
   return;
  }
 }
 else if (DAT_0000e703 != '\x01') {
  DAT_0000e703 = '\x01';
  sub_FFF453E0('\x02');
  goto LAB_fff4e6ab;
 }
 return;
}

/* @@ 0xFFF4E6B0 sub_FFF4E6B0 | 130B | ghidra | callers(1): sub_FFF4EBC0 */
void sub_FFF4E6B0(void)
{
 int iVar1;
 byte bVar2;
 char cVar3;
 iVar1 = sub_FFF36DD6();
 cVar3 = '\0';
 if (iVar1 == 1) {
  bVar2 = sub_FFF36DC8();
  if (bVar2 == 1) {
   bVar2 = DAT_0000d410 & 0xf;
   goto joined_r0xfff4e6d2;
  }
 }
 else {
  bVar2 = sub_FFF4DCA1();
joined_r0xfff4e6d2:
  if (bVar2 != 8) goto LAB_fff4e6dd;
 }
 cVar3 = '\x01';
LAB_fff4e6dd:
 bVar2 = DAT_0000e9e2;
 if (cVar3 != DAT_0000e6ff) {
  DAT_0000e6ff = cVar3;
  sub_FFF4E840();
  DAT_0000e9e2 = 0;
  DAT_0000e9e3 = 0;
  if (((bVar2 & 0x20) != 0) || ((bVar2 & 0x10) != 0)) {
   sub_FFF4DE08();
  }
 }
 return;
}

/* @@ 0xFFF4E732 sub_FFF4E732 | 33B | ghidra | callers(2): sub_FFF4E774, sub_FFF4E840 */
void sub_FFF4E732(char param_1)
{
 bool bVar1;
 bVar1 = (DAT_0000e9e3 & 4) == 0;
 if (param_1 == '\0') {
  if (!bVar1) {
   DAT_0000e9e3 = DAT_0000e9e3 & 0xfb;
   goto LAB_fff4e74e;
  }
 }
 else if (bVar1) {
  DAT_0000e9e3 = DAT_0000e9e3 | 4;
LAB_fff4e74e:
  sub_FFF4DE08();
  return;
 }
 return;
}

/* @@ 0xFFF4E753 sub_FFF4E753 | 33B | ghidra | callers(2): sub_FFF4E774, sub_FFF4E840 */
void sub_FFF4E753(char param_1)
{
 bool bVar1;
 bVar1 = (DAT_0000e9e3 & 2) == 0;
 if (param_1 == '\0') {
  if (!bVar1) {
   DAT_0000e9e3 = DAT_0000e9e3 & 0xfd;
   goto LAB_fff4e76f;
  }
 }
 else if (bVar1) {
  DAT_0000e9e3 = DAT_0000e9e3 | 2;
LAB_fff4e76f:
  sub_FFF4DE08();
  return;
 }
 return;
}

