/* @@ 0xFFF38754 sub_FFF38754 | 16B | ghidra | callers(0):  */
undefined4 sub_FFF38754(undefined1 *param_1)
{
 sub_FFF5566A();
 *param_1 = 3;
 return 2;
}

/* @@ 0xFFF38764 sub_FFF38764 | 19B | ghidra | callers(0):  */
void sub_FFF38764(void)
{
 sub_FFF373DE();
 sub_FFF10F6D(6,sub_FFF38754,0,0);
 return;
}

/* @@ 0xFFF38777 sub_FFF38777 | 21B | ghidra | callers(0):  */
undefined4 sub_FFF38777(undefined1 *param_1)
{
 sub_FFF3755C(sub_FFF38764);
 *param_1 = 1;
 return 1;
}

/* @@ 0xFFF3878C sub_FFF3878C | 16B | ghidra | callers(0):  */
undefined4 sub_FFF3878C(undefined1 *param_1)
{
 sub_FFF556B8();
 *param_1 = 3;
 return 2;
}

/* @@ 0xFFF3879C sub_FFF3879C | 19B | ghidra | callers(0):  */
void sub_FFF3879C(void)
{
 sub_FFF373DE();
 sub_FFF10F6D(8,sub_FFF3878C,0,0);
 return;
}

/* @@ 0xFFF387AF sub_FFF387AF | 21B | ghidra | callers(0):  */
undefined4 sub_FFF387AF(undefined1 *param_1)
{
 sub_FFF3755C(sub_FFF3879C);
 *param_1 = 1;
 return 1;
}

/* @@ 0xFFF387C4 sub_FFF387C4 | 19B | ghidra | callers(0):  */
void sub_FFF387C4(void)
{
 sub_FFF373DE();
 sub_FFF10F6D(9,sub_FFF3461A,0,0);
 return;
}

/* @@ 0xFFF387D7 sub_FFF387D7 | 21B | ghidra | callers(0):  */
undefined4 sub_FFF387D7(undefined1 *param_1)
{
 sub_FFF3755C(sub_FFF387C4);
 *param_1 = 1;
 return 1;
}

/* @@ 0xFFF387EC sub_FFF387EC | 19B | ghidra | callers(0):  */
void sub_FFF387EC(void)
{
 sub_FFF373DE();
 sub_FFF10F6D(10,sub_FFF34640,0,0);
 return;
}

/* @@ 0xFFF387FF sub_FFF387FF | 21B | ghidra | callers(0):  */
undefined4 sub_FFF387FF(undefined1 *param_1)
{
 sub_FFF3755C(sub_FFF387EC);
 *param_1 = 1;
 return 1;
}

/* @@ 0xFFF38814 sub_FFF38814 | 18B | ghidra | callers(0):  */
void sub_FFF38814(void)
{
 sub_FFF373DE();
 sub_FFF55CF4();
 sub_FFF3C300(0x5b);
 sub_FFF3BA87();
 return;
}

/* @@ 0xFFF38826 sub_FFF38826 | 21B | ghidra | callers(0):  */
undefined4 sub_FFF38826(undefined1 *param_1)
{
 sub_FFF3755C(sub_FFF38814);
 *param_1 = 3;
 return 1;
}

/* @@ 0xFFF3883B sub_FFF3883B | 21B | ghidra | callers(0):  */
void sub_FFF3883B(void)
{
 int iVar1;
 iVar1 = sub_FFF53B7C('\x01');
 if (iVar1 == 0) {
  sub_FFF3C0ED(0xa8);
  sub_FFF373DE();
  return;
 }
 return;
}

/* @@ 0xFFF38850 sub_FFF38850 | 30B | ghidra | callers(0):  */
undefined4 sub_FFF38850(undefined1 *param_1)
{
 int iVar1;
 iVar1 = sub_FFF53B7C('\0');
 if (iVar1 == 0) {
  *param_1 = 1;
 }
 sub_FFF3755C(sub_FFF3883B);
 return 1;
}

/* @@ 0xFFF3886E sub_FFF3886E | 14B | ghidra | callers(0):  */
void sub_FFF3886E(void)
{
 sub_FFF53C1C();
 sub_FFF3C0ED(0xa8);
 sub_FFF373DE();
 return;
}

/* @@ 0xFFF3887C sub_FFF3887C | 4B | ghidra | callers(0):  */
void sub_FFF3887C(void)
{
 sub_FFF53DAF();
 return;
}

/* @@ 0xFFF38880 sub_FFF38880 | 42B | ghidra | callers(0):  */
undefined4 sub_FFF38880(undefined1 *param_1)
{
 int iVar1;
 iVar1 = sub_FFF37AFC();
 if (iVar1 == 0) {
  sub_FFF3755C(sub_FFF3887C);
  *param_1 = 2;
 }
 else {
  sub_FFF3755C(sub_FFF3886E);
  *param_1 = 1;
 }
 return 1;
}

/* @@ 0xFFF388AA sub_FFF388AA | 10B | ghidra | callers(0):  */
void sub_FFF388AA(void)
{
 sub_FFF3C0ED(0xa3);
 sub_FFF373DE();
 return;
}

/* @@ 0xFFF388B4 sub_FFF388B4 | 21B | ghidra | callers(0):  */
undefined4 sub_FFF388B4(undefined1 *param_1)
{
 sub_FFF3755C(sub_FFF388AA);
 *param_1 = 1;
 return 1;
}

/* @@ 0xFFF388C9 sub_FFF388C9 | 16B | ghidra | callers(0):  */
undefined4 sub_FFF388C9(undefined1 *param_1)
{
 sub_FFF53958();
 *param_1 = 3;
 return 2;
}

/* @@ 0xFFF388D9 sub_FFF388D9 | 16B | ghidra | callers(0):  */
void sub_FFF388D9(void)
{
 sub_FFF10F6D(6,sub_FFF388C9,0,0);
 return;
}

/* @@ 0xFFF388E9 sub_FFF388E9 | 4B | ghidra | callers(0):  */
void sub_FFF388E9(void)
{
 sub_FFF53DAF();
 return;
}

/* @@ 0xFFF388ED sub_FFF388ED | 42B | ghidra | callers(0):  */
undefined4 sub_FFF388ED(undefined1 *param_1)
{
 int iVar1;
 iVar1 = sub_FFF37AFC();
 if (iVar1 == 0) {
  sub_FFF3755C(sub_FFF388E9);
  *param_1 = 2;
 }
 else {
  sub_FFF3755C(sub_FFF388D9);
  *param_1 = 1;
 }
 return 1;
}

/* @@ 0xFFF38917 sub_FFF38917 | 4B | ghidra | callers(0):  */
void sub_FFF38917(void)
{
 sub_FFF3453E();
 return;
}

/* @@ 0xFFF3891B sub_FFF3891B | 32B | ghidra | callers(0):  */
undefined4 sub_FFF3891B(undefined1 *param_1)
{
 int iVar1;
 iVar1 = sub_FFF53762();
 if (iVar1 == 0) {
  *param_1 = 0;
 }
 else {
  *param_1 = 2;
 }
 sub_FFF3755C(sub_FFF38917);
 return 1;
}

/* @@ 0xFFF3893B sub_FFF3893B | 4B | ghidra | callers(0):  */
void sub_FFF3893B(void)
{
 sub_FFF3457D();
 return;
}

/* @@ 0xFFF3893F sub_FFF3893F | 32B | ghidra | callers(0):  */
undefined4 sub_FFF3893F(undefined1 *param_1)
{
 bool bVar1;
 bVar1 = sub_FFF53676();
 if (bVar1) {
  *param_1 = 2;
 }
 else {
  *param_1 = 0;
 }
 sub_FFF3755C(sub_FFF3893B);
 return 1;
}

/* @@ 0xFFF3895F sub_FFF3895F | 10B | ghidra | callers(0):  */
void sub_FFF3895F(void)
{
 sub_FFF3C0ED(0xbe);
 sub_FFF373DE();
 return;
}

/* @@ 0xFFF38969 sub_FFF38969 | 21B | ghidra | callers(0):  */
undefined4 sub_FFF38969(undefined1 *param_1)
{
 sub_FFF3755C(sub_FFF3895F);
 *param_1 = 1;
 return 1;
}

/* @@ 0xFFF3897E sub_FFF3897E | 24B | ghidra | callers(0):  */
undefined4 sub_FFF3897E(undefined1 *param_1)
{
 undefined4 uVar1;
 uVar1 = sub_FFF50F09();
 *param_1 = (char)uVar1;
 sub_FFF3755C(sub_FFF3743A);
 return 1;
}

/* @@ 0xFFF38996 sub_FFF38996 | 13B | ghidra | callers(0):  */
void sub_FFF38996(void)
{
 int iVar1;
 iVar1 = sub_FFF511AB('\x01');
 if (iVar1 == 0) {
  sub_FFF373DE();
  return;
 }
 return;
}

/* @@ 0xFFF389A3 sub_FFF389A3 | 30B | ghidra | callers(0):  */
undefined4 sub_FFF389A3(undefined1 *param_1)
{
 int iVar1;
 iVar1 = sub_FFF511AB('\0');
 if (iVar1 == 0) {
  *param_1 = 1;
 }
 sub_FFF3755C(sub_FFF38996);
 return 1;
}

/* @@ 0xFFF389C1 sub_FFF389C1 | 7B | ghidra | callers(0):  */
void sub_FFF389C1(void)
{
 sub_FFF512AF();
 sub_FFF373DE();
 return;
}

/* @@ 0xFFF389C8 sub_FFF389C8 | 4B | ghidra | callers(0):  */
void sub_FFF389C8(void)
{
 sub_FFF51372();
 return;
}

/* @@ 0xFFF389CC sub_FFF389CC | 39B | ghidra | callers(0):  */
undefined4 sub_FFF389CC(undefined1 *param_1)
{
 bool bVar1;
 bVar1 = sub_FFF522DE();
 if (bVar1) {
  sub_FFF3755C(sub_FFF389C8);
 }
 else {
  sub_FFF3755C(sub_FFF389C1);
  *param_1 = 1;
 }
 return 1;
}

/* @@ 0xFFF389F3 sub_FFF389F3 | 27B | ghidra | callers(0):  */
undefined4 sub_FFF389F3(undefined1 *param_1)
{
 sub_FFF50F43(0);
 sub_FFF3755C(sub_FFF3743A);
 *param_1 = 3;
 return 1;
}

/* @@ 0xFFF38A0E sub_FFF38A0E | 30B | ghidra | callers(0):  */
undefined4 sub_FFF38A0E(undefined1 *param_1)
{
 int iVar1;
 iVar1 = sub_FFF50F43(1);
 if (iVar1 == 0) {
  *param_1 = 3;
 }
 sub_FFF3755C(sub_FFF3743A);
 return 1;
}

/* @@ 0xFFF38A2C sub_FFF38A2C | 10B | ghidra | callers(0):  */
void sub_FFF38A2C(void)
{
 sub_FFF3C0ED(0xa4);
 sub_FFF373DE();
 return;
}

/* @@ 0xFFF38A36 sub_FFF38A36 | 21B | ghidra | callers(0):  */
undefined4 sub_FFF38A36(undefined1 *param_1)
{
 sub_FFF3755C(sub_FFF38A2C);
 *param_1 = 1;
 return 1;
}

/* @@ 0xFFF38A4B sub_FFF38A4B | 16B | ghidra | callers(0):  */
undefined4 sub_FFF38A4B(undefined1 *param_1)
{
 sub_FFF50E1C();
 *param_1 = 3;
 return 2;
}

/* @@ 0xFFF38A5B sub_FFF38A5B | 16B | ghidra | callers(0):  */
void sub_FFF38A5B(void)
{
 sub_FFF10F6D(6,sub_FFF38A4B,0,0);
 return;
}

/* @@ 0xFFF38A6B sub_FFF38A6B | 4B | ghidra | callers(0):  */
void sub_FFF38A6B(void)
{
 sub_FFF51372();
 return;
}

/* @@ 0xFFF38A6F sub_FFF38A6F | 39B | ghidra | callers(0):  */
undefined4 sub_FFF38A6F(undefined1 *param_1)
{
 bool bVar1;
 bVar1 = sub_FFF522DE();
 if (bVar1) {
  sub_FFF3755C(sub_FFF38A6B);
 }
 else {
  sub_FFF3755C(sub_FFF38A5B);
  *param_1 = 1;
 }
 return 1;
}

/* @@ 0xFFF38A96 sub_FFF38A96 | 25B | ghidra | callers(0):  */
undefined4 sub_FFF38A96(undefined1 *param_1)
{
 sub_FFF5133B();
 sub_FFF3755C(sub_FFF3743A);
 *param_1 = 3;
 return 1;
}

/* @@ 0xFFF38AAF sub_FFF38AAF | 25B | ghidra | callers(0):  */
undefined4 sub_FFF38AAF(undefined1 *param_1)
{
 sub_FFF51355();
 sub_FFF3755C(sub_FFF3743A);
 *param_1 = 3;
 return 1;
}

/* @@ 0xFFF38AC8 sub_FFF38AC8 | 4B | ghidra | callers(0):  */
void sub_FFF38AC8(void)
{
 sub_FFF345BC();
 return;
}

/* @@ 0xFFF38ACC sub_FFF38ACC | 16B | ghidra | callers(0):  */
undefined4 sub_FFF38ACC(undefined1 *param_1)
{
 sub_FFF50BFB(param_1);
 sub_FFF3755C(sub_FFF38AC8);
 return 1;
}

/* @@ 0xFFF38ADC sub_FFF38ADC | 4B | ghidra | callers(0):  */
void sub_FFF38ADC(void)
{
 sub_FFF345EB();
 return;
}

/* @@ 0xFFF38AE0 sub_FFF38AE0 | 16B | ghidra | callers(0):  */
undefined4 sub_FFF38AE0(undefined1 *param_1)
{
 sub_FFF50ACC(param_1);
 sub_FFF3755C(sub_FFF38ADC);
 return 1;
}

/* @@ 0xFFF38AF0 sub_FFF38AF0 | 6B | ghidra | callers(0):  */
void sub_FFF38AF0(void)
{
 sub_FFF569C3('\x01');
 return;
}

/* @@ 0xFFF38AF6 sub_FFF38AF6 | 38B | ghidra | callers(0):  */
undefined4 sub_FFF38AF6(undefined1 *param_1)
{
 bool bVar2;
 undefined4 uVar1;
 bVar2 = sub_FFF569AA();
 if (bVar2) {
  *param_1 = 0;
 }
 else {
  uVar1 = sub_FFF569C3('\0');
  *param_1 = (char)uVar1;
  sub_FFF3755C(sub_FFF38AF0);
 }
 return 1;
}

/* @@ 0xFFF38B1C sub_FFF38B1C | 6B | ghidra | callers(0):  */
void sub_FFF38B1C(void)
{
 sub_FFF532AD('\x01');
 return;
}

/* @@ 0xFFF38B22 sub_FFF38B22 | 38B | ghidra | callers(0):  */
undefined4 sub_FFF38B22(undefined1 *param_1)
{
 bool bVar2;
 undefined4 uVar1;
 bVar2 = sub_FFF5329A();
 if (bVar2) {
  *param_1 = 0;
 }
 else {
  uVar1 = sub_FFF532AD('\0');
  *param_1 = (char)uVar1;
  sub_FFF3755C(sub_FFF38B1C);
 }
 return 1;
}

/* @@ 0xFFF38B48 sub_FFF38B48 | 6B | ghidra | callers(0):  */
void sub_FFF38B48(void)
{
 sub_FFF53336('\x01');
 return;
}

/* @@ 0xFFF38B4E sub_FFF38B4E | 38B | ghidra | callers(0):  */
undefined4 sub_FFF38B4E(undefined1 *param_1)
{
 bool bVar2;
 undefined4 uVar1;
 bVar2 = sub_FFF5329A();
 if (bVar2) {
  *param_1 = 0;
 }
 else {
  uVar1 = sub_FFF53336('\0');
  *param_1 = (char)uVar1;
  sub_FFF3755C(sub_FFF38B48);
 }
 return 1;
}

/* @@ 0xFFF38B74 sub_FFF38B74 | 27B | ghidra | callers(0):  */
undefined4 sub_FFF38B74(undefined1 *param_1)
{
 bool bVar1;
 bVar1 = sub_FFF5322B();
 if (bVar1) {
  *param_1 = 0;
 }
 else {
  sub_FFF5310F();
  *param_1 = 3;
 }
 return 1;
}

/* @@ 0xFFF38B8F sub_FFF38B8F | 23B | ghidra | callers(0):  */
undefined4 sub_FFF38B8F(undefined1 *param_1)
{
 bool bVar1;
 undefined4 uVar2;
 bVar1 = sub_FFF5322B();
 uVar2 = 2;
 if (bVar1) {
  *param_1 = 0;
  uVar2 = 1;
 }
 return uVar2;
}

/* @@ 0xFFF38BA6 sub_FFF38BA6 | 16B | ghidra | callers(0):  */
undefined4 sub_FFF38BA6(undefined1 *param_1)
{
 sub_FFF53180();
 *param_1 = 3;
 return 2;
}

/* @@ 0xFFF38BB6 sub_FFF38BB6 | 73B | ghidra | callers(0):  */
void sub_FFF38BB6(void)
{
 char cVar1;
 byte bVar2;
 code *pcVar3;
 code *pcVar4;
 cVar1 = *(char *)(*(int *)(&DAT_fff7fe30 + (uint)DAT_000007ac * 0x30) +
         (uint)**(byte **)(&DAT_fff7fe24 + (uint)DAT_000007ac * 0x30));
 sub_FFF373DE();
 if (cVar1 == 'T') {
  pcVar4 = sub_FFF38B8F;
  pcVar3 = sub_FFF38B74;
  bVar2 = 5;
 }
 else {
  pcVar4 = (code *)0x0;
  pcVar3 = sub_FFF38BA6;
  bVar2 = 7;
 }
 sub_FFF10F6D(bVar2,pcVar3,pcVar4,0);
 return;
}

/* @@ 0xFFF38BFF sub_FFF38BFF | 21B | ghidra | callers(0):  */
undefined4 sub_FFF38BFF(undefined1 *param_1)
{
 sub_FFF3755C(sub_FFF38BB6);
 *param_1 = 1;
 return 1;
}

/* @@ 0xFFF38C14 sub_FFF38C14 | 7B | ghidra | callers(0):  */
void sub_FFF38C14(void)
{
 sub_FFF2E3BE();
 sub_FFF373DE();
 return;
}

/* @@ 0xFFF38C1B sub_FFF38C1B | 21B | ghidra | callers(0):  */
undefined4 sub_FFF38C1B(undefined1 *param_1)
{
 sub_FFF3755C(sub_FFF38C14);
 *param_1 = 1;
 return 1;
}

/* @@ 0xFFF38C30 sub_FFF38C30 | 17B | ghidra | callers(0):  */
void sub_FFF38C30(void)
{
 sub_FFF2CDF0((uint)(byte)DAT_00003420);
 sub_FFF373DE();
 return;
}

/* @@ 0xFFF38C41 sub_FFF38C41 | 21B | ghidra | callers(0):  */
undefined4 sub_FFF38C41(undefined1 *param_1)
{
 sub_FFF3755C(sub_FFF38C30);
 *param_1 = 1;
 return 1;
}

/* @@ 0xFFF38C56 sub_FFF38C56 | 20B | ghidra | callers(0):  */
void sub_FFF38C56(void)
{
 sub_FFF373DE();
 sub_FFF10F6D(0x4b,sub_FFF2B05E,0,0);
 return;
}

/* @@ 0xFFF38C6A sub_FFF38C6A | 21B | ghidra | callers(0):  */
undefined4 sub_FFF38C6A(undefined1 *param_1)
{
 sub_FFF3755C(sub_FFF38C56);
 *param_1 = 1;
 return 1;
}

/* @@ 0xFFF38C7F sub_FFF38C7F | 28B | ghidra | callers(0):  */
undefined4 sub_FFF38C7F(undefined1 *param_1)
{
 sub_FFF2A90F((char)DAT_00003420 + 1);
 *param_1 = 3;
 return 2;
}

/* @@ 0xFFF38C9B sub_FFF38C9B | 19B | ghidra | callers(0):  */
void sub_FFF38C9B(void)
{
 sub_FFF373DE();
 sub_FFF10F6D(1,sub_FFF38C7F,0,0);
 return;
}

/* @@ 0xFFF38CAE sub_FFF38CAE | 93B | ghidra | callers(0):  */
undefined4 sub_FFF38CAE(undefined1 *param_1)
{
 char cVar1;
 byte bVar2;
 undefined4 uVar3;
 uVar3 = 1;
 if ((((((DAT_0000d5a8 & 0x80) == 0) || (cVar1 = sub_FFF1D6DD(), cVar1 != '\x05')) ||
   ((DAT_0000d408 & 0x40) == 0)) || ((DAT_0000d408 & 0x80) != 0)) &&
  ((bVar2 = sub_FFF36DC8(), bVar2 == 0 || ((uint)DAT_0000d409 != DAT_00003420 + 1)))) {
  sub_FFF3755C(sub_FFF38C9B);
  *param_1 = 1;
 }
 else {
  uVar3 = 0;
  *param_1 = 2;
 }
 return uVar3;
}

/* @@ 0xFFF38D0B sub_FFF38D0B | 17B | ghidra | callers(0):  */
void sub_FFF38D0B(void)
{
 sub_FFF2C977((byte)DAT_00003420);
 sub_FFF373DE();
 return;
}

/* @@ 0xFFF38D1C sub_FFF38D1C | 21B | ghidra | callers(0):  */
undefined4 sub_FFF38D1C(undefined1 *param_1)
{
 sub_FFF3755C(sub_FFF38D0B);
 *param_1 = 1;
 return 1;
}

/* @@ 0xFFF38D31 sub_FFF38D31 | 20B | ghidra | callers(0):  */
void sub_FFF38D31(void)
{
 sub_FFF2C9AD((byte)DAT_00003420);
 sub_FFF36EEE();
 sub_FFF373DE();
 return;
}

/* @@ 0xFFF38D45 sub_FFF38D45 | 21B | ghidra | callers(0):  */
undefined4 sub_FFF38D45(undefined1 *param_1)
{
 sub_FFF3755C(sub_FFF38D31);
 *param_1 = 1;
 return 1;
}

/* @@ 0xFFF38D5A sub_FFF38D5A | 16B | ghidra | callers(0):  */
undefined4 sub_FFF38D5A(undefined1 *param_1)
{
 sub_FFF2E41D();
 *param_1 = 3;
 return 2;
}

/* @@ 0xFFF38D6A sub_FFF38D6A | 19B | ghidra | callers(0):  */
void sub_FFF38D6A(void)
{
 sub_FFF373DE();
 sub_FFF10F6D(1,sub_FFF38D5A,0,0);
 return;
}

/* @@ 0xFFF38D7D sub_FFF38D7D | 21B | ghidra | callers(0):  */
undefined4 sub_FFF38D7D(undefined1 *param_1)
{
 sub_FFF3755C(sub_FFF38D6A);
 *param_1 = 1;
 return 1;
}

/* @@ 0xFFF38D92 sub_FFF38D92 | 33B | ghidra | callers(0):  */
undefined4 sub_FFF38D92(undefined1 *param_1)
{
 sub_FFF2E4F0(DAT_0000c0d9);
 sub_FFF3755C(sub_FFF3743A);
 *param_1 = 3;
 return 1;
}

/* @@ 0xFFF38DB3 sub_FFF38DB3 | 337B | ghidra | callers(0):  */
void sub_FFF38DB3(void)
{
 sub_FFF373DE();
 sub_FFF2E4FA();
 return;
}

/* @@ 0xFFF38DBA sub_FFF38DBA | 21B | ghidra | callers(0):  */
undefined4 sub_FFF38DBA(undefined1 *param_1)
{
 sub_FFF3755C(sub_FFF38DB3);
 *param_1 = 3;
 return 1;
}

/* @@ 0xFFF38DCF sub_FFF38DCF | 9B | ghidra | callers(0):  */
void sub_FFF38DCF(void)
{
 sub_FFF2C74E('\x01');
 sub_FFF373DE();
 return;
}

/* @@ 0xFFF38DD8 sub_FFF38DD8 | 26B | ghidra | callers(0):  */
undefined4 sub_FFF38DD8(undefined1 *param_1)
{
 undefined4 uVar1;
 uVar1 = sub_FFF2C74E('\0');
 *param_1 = (char)uVar1;
 sub_FFF3755C(sub_FFF38DCF);
 return 1;
}

/* @@ 0xFFF38DF2 sub_FFF38DF2 | 11B | ghidra | callers(0):  */
void sub_FFF38DF2(void)
{
 sub_FFF373DE();
 sub_FFF5450E();
 return;
}

/* @@ 0xFFF38DF9 sub_FFF38DF9 | 21B | ghidra | callers(0):  */
undefined4 sub_FFF38DF9(undefined1 *param_1)
{
 sub_FFF3755C(sub_FFF38DF2);
 *param_1 = 3;
 return 1;
}

/* @@ 0xFFF38E0E sub_FFF38E0E | 19B | ghidra | callers(0):  */
void sub_FFF38E0E(void)
{
 sub_FFF373DE();
 sub_FFF10F6D(0xc,sub_FFF2E648,0,0);
 return;
}

/* @@ 0xFFF38E21 sub_FFF38E21 | 21B | ghidra | callers(0):  */
undefined4 sub_FFF38E21(undefined1 *param_1)
{
 sub_FFF3755C(sub_FFF38E0E);
 *param_1 = 1;
 return 1;
}

/* @@ 0xFFF38E36 sub_FFF38E36 | 7B | ghidra | callers(0):  */
void sub_FFF38E36(void)
{
 sub_FFF2C64A();
 sub_FFF373DE();
 return;
}

/* @@ 0xFFF38E3D sub_FFF38E3D | 39B | ghidra | callers(0):  */
undefined4 sub_FFF38E3D(undefined1 *param_1)
{
 int iVar1;
 code *pcVar2;
 iVar1 = sub_FFF2C63C();
 if (iVar1 == 0) {
  *param_1 = 2;
  pcVar2 = sub_FFF3743A;
 }
 else {
  *param_1 = 1;
  pcVar2 = sub_FFF38E36;
 }
 sub_FFF3755C(pcVar2);
 return 1;
}

/* @@ 0xFFF38E64 sub_FFF38E64 | 7B | ghidra | callers(0):  */
void sub_FFF38E64(void)
{
 sub_FFF2C6C0();
 sub_FFF373DE();
 return;
}

/* @@ 0xFFF38E6B sub_FFF38E6B | 15B | ghidra | callers(0):  */
undefined4 sub_FFF38E6B(undefined1 *param_1)
{
 *param_1 = 3;
 sub_FFF3755C(sub_FFF38E64);
 return 1;
}

/* @@ 0xFFF38E7A sub_FFF38E7A | 7B | ghidra | callers(0):  */
void sub_FFF38E7A(void)
{
 sub_FFF2C6FD();
 sub_FFF373DE();
 return;
}

/* @@ 0xFFF38E81 sub_FFF38E81 | 21B | ghidra | callers(0):  */
undefined4 sub_FFF38E81(undefined1 *param_1)
{
 sub_FFF3755C(sub_FFF38E7A);
 *param_1 = 1;
 return 1;
}

/* @@ 0xFFF38E96 sub_FFF38E96 | 40B | ghidra | callers(0):  */
void sub_FFF38E96(void)
{
 sub_FFF373DE();
 DAT_0000af79 = 1;
 DAT_0000af7a = 0;
 DAT_0000af7b = 0;
 sub_FFF6B543();
 sub_FFF28759('\x02');
 return;
}

/* @@ 0xFFF38EBE sub_FFF38EBE | 21B | ghidra | callers(0):  */
undefined4 sub_FFF38EBE(undefined1 *param_1)
{
 sub_FFF3755C(sub_FFF38E96);
 *param_1 = 1;
 return 1;
}

/* @@ 0xFFF38ED3 sub_FFF38ED3 | 32B | ghidra | callers(0):  */
void sub_FFF38ED3(void)
{
 sub_FFF373DE();
 DAT_0000af7a = 0;
 sub_FFF6B7D4();
 sub_FFF28759('\x02');
 DAT_0000af79 = 2;
 return;
}

/* @@ 0xFFF38EF3 sub_FFF38EF3 | 52B | ghidra | callers(0):  */
undefined4 sub_FFF38EF3(undefined1 *param_1)
{
 undefined4 uVar1;
 uVar1 = 1;
 if ((DAT_0000c0d9 == 0x36) && ((DAT_00011ad8 & 0x80) == 0)) {
  *param_1 = 0;
  uVar1 = 0;
 }
 else {
  sub_FFF3755C(sub_FFF38ED3);
  *param_1 = 1;
 }
 return uVar1;
}

/* @@ 0xFFF38F27 sub_FFF38F27 | 16B | ghidra | callers(0):  */
undefined4 sub_FFF38F27(undefined1 *param_1)
{
 sub_FFF6B52F();
 *param_1 = 3;
 return 2;
}

/* @@ 0xFFF38F37 sub_FFF38F37 | 16B | ghidra | callers(0):  */
undefined4 sub_FFF38F37(undefined1 *param_1)
{
 sub_FFF6B502();
 *param_1 = 3;
 return 2;
}

/* @@ 0xFFF38F47 sub_FFF38F47 | 16B | ghidra | callers(0):  */
undefined4 sub_FFF38F47(undefined1 *param_1)
{
 sub_FFF6B739();
 *param_1 = 3;
 return 2;
}

/* @@ 0xFFF38F57 sub_FFF38F57 | 55B | ghidra | callers(0):  */
undefined4 sub_FFF38F57(undefined1 *param_1)
{
 bool bVar1;
 undefined4 uVar2;
 uVar2 = 0;
 if (DAT_0000c0d9 == 0x36) {
  bVar1 = sub_FFF69C7D();
  if (bVar1) goto LAB_fff38f86;
 }
 else {
  sub_FFF6B639(DAT_00003420);
  sub_FFF6B70A();
 }
 uVar2 = 2;
LAB_fff38f86:
 *param_1 = 3;
 return uVar2;
}

/* @@ 0xFFF38F8E sub_FFF38F8E | 108B | ghidra | callers(0):  */
void sub_FFF38F8E(void)
{
 char cVar1;
 byte bVar2;
 code *pcVar3;
 sub_FFF373DE();
 cVar1 = sub_FFF659E5();
 if (cVar1 != '\0') {
  bVar2 = 0x3e;
LAB_fff38fe4:
  sub_FFF10FAE(bVar2,'\x01',0);
  return;
 }
 if (DAT_0000c0d9 == 0x34) {
  pcVar3 = sub_FFF38F37;
  bVar2 = 0x18;
 }
 else {
  if (((DAT_0000c0d9 != 0x35) && (DAT_0000c0d9 != 0x72)) && (DAT_0000c0d9 != 0x73)) {
   if (DAT_0000c0d9 != 0x36) {
    return;
   }
   if (DAT_00001ab9 == '\x01') {
    bVar2 = 0x2f;
    goto LAB_fff38fe4;
   }
  }
  pcVar3 = sub_FFF38F57;
  bVar2 = 0x16;
 }
 sub_FFF10F6D(bVar2,pcVar3,0,0);
 return;
}

/* @@ 0xFFF38FFA sub_FFF38FFA | 56B | ghidra | callers(0):  */
undefined4 sub_FFF38FFA(undefined1 *param_1)
{
 char cVar1;
 sub_FFF3755C(sub_FFF38F8E);
 cVar1 = sub_FFF659E5();
 if ((cVar1 != '\0') || ((*param_1 = 1, DAT_0000c0d9 == 0x36 && (DAT_00001ab9 == '\x01')))) {
  *param_1 = 2;
 }
 return 1;
}

/* @@ 0xFFF39032 sub_FFF39032 | 36B | ghidra | callers(0):  */
void sub_FFF39032(void)
{
 char cVar1;
 cVar1 = sub_FFF659E5();
 if (cVar1 == '\0') {
  sub_FFF10F6D(0x19,sub_FFF38F27,0,0);
  return;
 }
 sub_FFF10FAE(0x3e,'\x01',0);
 return;
}

/* @@ 0xFFF39056 sub_FFF39056 | 32B | ghidra | callers(0):  */
undefined4 sub_FFF39056(undefined1 *param_1)
{
 char cVar1;
 sub_FFF3755C(sub_FFF39032);
 cVar1 = sub_FFF659E5();
 if (cVar1 == '\0') {
  *param_1 = 1;
 }
 else {
  *param_1 = 2;
 }
 return 1;
}

/* @@ 0xFFF39076 sub_FFF39076 | 36B | ghidra | callers(0):  */
void sub_FFF39076(void)
{
 char cVar1;
 cVar1 = sub_FFF659E5();
 if (cVar1 == '\0') {
  sub_FFF10F6D(0x17,sub_FFF38F47,0,0);
  return;
 }
 sub_FFF10FAE(0x3e,'\x01',0);
 return;
}

/* @@ 0xFFF3909A sub_FFF3909A | 32B | ghidra | callers(0):  */
undefined4 sub_FFF3909A(undefined1 *param_1)
{
 char cVar1;
 sub_FFF3755C(sub_FFF39076);
 cVar1 = sub_FFF659E5();
 if (cVar1 == '\0') {
  *param_1 = 1;
 }
 else {
  *param_1 = 2;
 }
 return 1;
}

/* @@ 0xFFF390BA sub_FFF390BA | 10B | ghidra | callers(0):  */
void sub_FFF390BA(void)
{
 sub_FFF373DE();
 sub_FFF3C0ED(0x82);
 return;
}

/* @@ 0xFFF390C4 sub_FFF390C4 | 21B | ghidra | callers(0):  */
undefined4 sub_FFF390C4(undefined1 *param_1)
{
 sub_FFF3755C(sub_FFF390BA);
 *param_1 = 1;
 return 1;
}

/* @@ 0xFFF390D9 sub_FFF390D9 | 10B | ghidra | callers(0):  */
void sub_FFF390D9(void)
{
 sub_FFF373DE();
 sub_FFF3C0ED(0x5b);
 return;
}

/* @@ 0xFFF390E3 sub_FFF390E3 | 21B | ghidra | callers(0):  */
undefined4 sub_FFF390E3(undefined1 *param_1)
{
 sub_FFF3755C(sub_FFF390D9);
 *param_1 = 1;
 return 1;
}

/* @@ 0xFFF390F8 sub_FFF390F8 | 9B | ghidra | callers(0):  */
void sub_FFF390F8(void)
{
 sub_FFF373DE();
 sub_FFF2CE54('\x01');
 return;
}

/* @@ 0xFFF39101 sub_FFF39101 | 34B | ghidra | callers(0):  */
undefined4 sub_FFF39101(undefined1 *param_1)
{
 int iVar1;
 sub_FFF3755C(sub_FFF390F8);
 iVar1 = sub_FFF2CE54('\0');
 if (iVar1 == 0) {
  *param_1 = 1;
 }
 else {
  *param_1 = 2;
 }
 return 1;
}

/* @@ 0xFFF39123 sub_FFF39123 | 10B | ghidra | callers(0):  */
void sub_FFF39123(void)
{
 sub_FFF373DE();
 sub_FFF3C0ED(0x81);
 return;
}

/* @@ 0xFFF3912D sub_FFF3912D | 21B | ghidra | callers(0):  */
undefined4 sub_FFF3912D(undefined1 *param_1)
{
 sub_FFF3755C(sub_FFF39123);
 *param_1 = 1;
 return 1;
}

/* @@ 0xFFF39142 sub_FFF39142 | 30B | ghidra | callers(0):  */
void sub_FFF39142(void)
{
 char cVar1;
 cVar1 = sub_FFF659E5();
 if (cVar1 == '\0') {
  sub_FFF3C0ED(0x39);
 }
 else {
  sub_FFF10FAE(0x3e,'\x01',0);
 }
 sub_FFF373DE();
 return;
}

/* @@ 0xFFF39160 sub_FFF39160 | 32B | ghidra | callers(0):  */
undefined4 sub_FFF39160(undefined1 *param_1)
{
 char cVar1;
 sub_FFF3755C(sub_FFF39142);
 cVar1 = sub_FFF659E5();
 if (cVar1 == '\0') {
  *param_1 = 1;
 }
 else {
  *param_1 = 2;
 }
 return 1;
}

/* @@ 0xFFF39180 sub_FFF39180 | 26B | ghidra | callers(0):  */
undefined4 sub_FFF39180(undefined1 *param_1)
{
 int iVar1;
 undefined4 uVar2;
 *param_1 = 0;
 iVar1 = sub_FFF6BE69();
 uVar2 = 0;
 if (iVar1 != 0) {
  *param_1 = 3;
  uVar2 = 2;
 }
 return uVar2;
}

/* @@ 0xFFF3919A sub_FFF3919A | 38B | ghidra | callers(0):  */
void sub_FFF3919A(void)
{
 char cVar1;
 sub_FFF373DE();
 cVar1 = sub_FFF659E5();
 if (cVar1 == '\0') {
  sub_FFF10F6D(1,sub_FFF39180,0,0);
  return;
 }
 sub_FFF10FAE(0x3e,'\x01',0);
 return;
}

/* @@ 0xFFF391C0 sub_FFF391C0 | 32B | ghidra | callers(0):  */
undefined4 sub_FFF391C0(undefined1 *param_1)
{
 char cVar1;
 sub_FFF3755C(sub_FFF3919A);
 cVar1 = sub_FFF659E5();
 if (cVar1 == '\0') {
  *param_1 = 1;
 }
 else {
  *param_1 = 2;
 }
 return 1;
}

/* @@ 0xFFF391E0 sub_FFF391E0 | 47B | ghidra | callers(1): sub_FFF2338B */
undefined4 sub_FFF391E0(undefined1 *param_1)
{
 undefined4 uVar1;
 uVar1 = sub_FFF3A9FB((uint)**(byte **)(&DAT_fff7fe24 + (uint)DAT_000007ac * 0x30));
 *param_1 = (char)uVar1;
 sub_FFF3755C(sub_FFF3743A);
 return 1;
}

/* @@ 0xFFF3920F sub_FFF3920F | 47B | ghidra | callers(1): sub_FFF2338B */
undefined4 sub_FFF3920F(undefined1 *param_1)
{
 undefined4 uVar1;
 uVar1 = sub_FFF3AA45((uint)**(byte **)(&DAT_fff7fe24 + (uint)DAT_000007ac * 0x30));
 *param_1 = (char)uVar1;
 sub_FFF3755C(sub_FFF3743A);
 return 1;
}

/* @@ 0xFFF3923E sub_FFF3923E | 10B | ghidra | callers(0):  */
void sub_FFF3923E(void)
{
 sub_FFF3C0ED(0xcf);
 sub_FFF373DE();
 return;
}

/* @@ 0xFFF39248 sub_FFF39248 | 21B | ghidra | callers(0):  */
undefined4 sub_FFF39248(undefined1 *param_1)
{
 sub_FFF3755C(sub_FFF3923E);
 *param_1 = 1;
 return 1;
}

/* @@ 0xFFF3925D sub_FFF3925D | 7B | ghidra | callers(0):  */
void sub_FFF3925D(void)
{
 sub_FFF14302();
 sub_FFF373DE();
 return;
}

/* @@ 0xFFF39264 sub_FFF39264 | 47B | ghidra | callers(0):  */
undefined4 sub_FFF39264(undefined1 *param_1)
{
 undefined4 uVar1;
 uVar1 = sub_FFF14307((uint)**(byte **)(&DAT_fff7fe24 + (uint)DAT_000007ac * 0x30));
 *param_1 = (char)uVar1;
 sub_FFF3755C(sub_FFF3925D);
 return 1;
}

/* @@ 0xFFF39293 sub_FFF39293 | 18B | ghidra | callers(2): sub_FFF392A5, sub_FFF39314 */
void sub_FFF39293(void)
{
 DAT_0000d90b = 0;
 DAT_0000d90d = 0;
 DAT_0000d907 = &DAT_00010100;
 return;
}

/* @@ 0xFFF392A5 sub_FFF392A5 | 111B | ghidra | callers(1): sub_FFF1B771 */
void sub_FFF392A5(void)
{
 byte bVar1;
 sub_FFF39293();
 DAT_0000d90f = 1;
 DAT_0000d90e = 0;
 DAT_0000d910 = 0;
 DAT_0000d911 = 0;
 bVar1 = DAT_00087209;
 DAT_00087209 = bVar1 & 0x7f;
 bVar1 = DAT_0008c30f;
 DAT_0008c30f = bVar1 & 0xfe;
 bVar1 = DAT_0008732f;
 DAT_0008732f = bVar1 & 0xf8;
 bVar1 = DAT_0008c32f;
 DAT_0008c32f = bVar1 & 0xf3 | 4;
 bVar1 = DAT_0008c066;
 DAT_0008c066 = bVar1 | 0x20;
 do {
  bVar1 = DAT_0008c066;
 } while ((bVar1 & 0x20) == 0);
 bVar1 = DAT_0008704f;
 DAT_0008704f = bVar1 & 0xfe;
 bVar1 = DAT_0008c30f;
 DAT_0008c30f = bVar1 | 1;
 DAT_0000da41 = 0x7d;
 return;
}

/* @@ 0xFFF39314 sub_FFF39314 | 283B | ghidra | callers(2): sub_FFF28C7C, sub_FFF28ED0 */
void sub_FFF39314(void)
{
 bool bVar3;
 uint uVar1;
 uint uVar2;
 char cVar4;
 if ((DAT_0000d910 != '\0') || (DAT_0000da41 != '\0')) {
  return;
 }
 DAT_0000d910 = 1;
 sub_FFF39293();
 sub_FFF02C47();
 sub_FFF02EA8(0xff);
 sub_FFF02EA8(0xff);
 sub_FFF02EA8(0xff);
 sub_FFF02EA8(0xff);
 sub_FFF02EA8(0xff);
 sub_FFF02EA8(0xff);
 sub_FFF02EA8(0xff);
 sub_FFF02CF0();
 cVar4 = '\n';
 do {
  sub_FFF02C47();
  bVar3 = sub_FFF02EA8(0x86);
  uVar1 = (uint)bVar3;
  if (uVar1 == 0) break;
  cVar4 = cVar4 + -1;
 } while (cVar4 != '\0');
 if (cVar4 == '\0') {
  DAT_0000d90e = 0;
  sub_FFF02FF7(uVar1);
  sub_FFF02E13();
  sub_FFF02CF0();
  return;
 }
 DAT_0000d90e = 1;
 uVar1 = sub_FFF02FF7(uVar1);
 sub_FFF02E13();
 sub_FFF02CF0();
 sub_FFF3947F();
 uVar2 = sub_FFF3949C();
 DAT_0000d911 = (undefined1)uVar2;
 sub_FFF3953F();
 if (((((((uVar1 & 0x80) != 0) || ((uVar1 & 0x40) != 0)) || (0x59 < (DAT_0000d90d & 0x7f))) ||
   ((0x59 < ((byte)DAT_0000d90b & 0x7f) || (0x23 < (DAT_0000d90b._0_1_ & 0x3f))))) ||
   (((DAT_0000d907._2_1_ & 0x3f) == 0 ||
   ((0x31 < (DAT_0000d907._2_1_ & 0x3f) || ((DAT_0000d907._1_1_ & 0x1f) == 0)))))) ||
  ((0x12 < (DAT_0000d907._1_1_ & 0x1f) || (0x99 < DAT_0000d907._0_1_)))) {
  sub_FFF39460();
  sub_FFF394BC(0);
  sub_FFF3953F();
 }
 sub_FFF394DF();
 sub_FFF39501();
 return;
}

/* @@ 0xFFF3942F sub_FFF3942F | 9B | ghidra | callers(2): sub_FFF2649D, sub_FFF665E6 */
undefined1 sub_FFF3942F(void)
{
 return DAT_0000d910;
}

/* @@ 0xFFF39438 sub_FFF39438 | 40B | ghidra | callers(1): sub_FFF1CF3E */
void sub_FFF39438(void)
{
 byte bVar1;
 sub_FFF02C47();
 sub_FFF02EA8(0x46);
 sub_FFF02EA8(0);
 sub_FFF02CF0();
 bVar1 = DAT_0008c30f;
 DAT_0008c30f = bVar1 & 0xfe;
 return;
}

/* @@ 0xFFF39460 sub_FFF39460 | 31B | ghidra | callers(1): sub_FFF39314 */
void sub_FFF39460(void)
{
 sub_FFF02C47();
 sub_FFF02EA8(6);
 sub_FFF02EA8(3);
 sub_FFF02CF0();
 return;
}

/* @@ 0xFFF3947F sub_FFF3947F | 29B | ghidra | callers(1): sub_FFF39314 */
void sub_FFF3947F(void)
{
 sub_FFF02C47();
 sub_FFF02EA8(6);
 sub_FFF02EA8(2);
 sub_FFF02CF0();
 return;
}

/* @@ 0xFFF3949C sub_FFF3949C | 32B | ghidra | callers(1): sub_FFF39314 */
uint sub_FFF3949C(void)
{
 bool bVar2;
 uint uVar1;
 sub_FFF02C47();
 bVar2 = sub_FFF02EA8(0xf6);
 uVar1 = sub_FFF02FF7((uint)bVar2);
 sub_FFF02E13();
 sub_FFF02CF0();
 return uVar1;
}

/* @@ 0xFFF394BC sub_FFF394BC | 35B | ghidra | callers(2): sub_FFF39314, sub_FFF39626 */
void sub_FFF394BC(byte param_1)
{
 DAT_0000d911 = param_1;
 sub_FFF02C47();
 sub_FFF02EA8(0x76);
 sub_FFF02EA8((uint)param_1);
 sub_FFF02CF0();
 return;
}

/* @@ 0xFFF394DF sub_FFF394DF | 34B | ghidra | callers(1): sub_FFF39314 */
void sub_FFF394DF(void)
{
 sub_FFF02C47();
 sub_FFF02EA8(0x46);
 sub_FFF02EA8(0x10);
 sub_FFF02CF0();
 return;
}

/* @@ 0xFFF39501 sub_FFF39501 | 21B | ghidra | callers(1): sub_FFF39314 */
void sub_FFF39501(void)
{
 sub_FFF02C47();
 sub_FFF02EA8(0x56);
 sub_FFF02EA8(1);
 sub_FFF02CF0();
 return;
}

/* @@ 0xFFF39516 sub_FFF39516 | 41B | ghidra | callers(2): sub_FFF28C7C, sub_FFF28ED0 */
void sub_FFF39516(void)
{
 byte bVar1;
 if ((DAT_0000d90e != '\0') && (bVar1 = DAT_0008704f, (bVar1 & 1) != 0)) {
  bVar1 = DAT_0008704f;
  DAT_0008704f = bVar1 & 0xfe;
  sub_FFF3953F();
  DAT_000036f4 = 0;
 }
 return;
}

/* @@ 0xFFF3953F sub_FFF3953F | 120B | ghidra | callers(2): sub_FFF39314, sub_FFF39516 */
void sub_FFF3953F(void)
{
 bool bVar3;
 uint uVar1;
 undefined4 *puVar2;
 undefined1 *puVar4;
 int iVar5;
 undefined1 local_8 [4];
 undefined1 local_4;
 undefined1 local_3;
 undefined1 local_2;
 sub_FFF02C47();
 bVar3 = sub_FFF02EA8(0xa6);
 uVar1 = sub_FFF02FF7((uint)bVar3);
 local_8[0] = (undefined1)uVar1;
 uVar1 = sub_FFF02D76();
 uVar1 = sub_FFF02FF7(uVar1);
 local_8[1] = (undefined1)uVar1;
 uVar1 = sub_FFF02D76();
 uVar1 = sub_FFF02FF7(uVar1);
 local_8[2] = (undefined1)uVar1;
 uVar1 = sub_FFF02D76();
 uVar1 = sub_FFF02FF7(uVar1);
 local_8[3] = (undefined1)uVar1;
 uVar1 = sub_FFF02D76();
 uVar1 = sub_FFF02FF7(uVar1);
 local_4 = (undefined1)uVar1;
 uVar1 = sub_FFF02D76();
 uVar1 = sub_FFF02FF7(uVar1);
 local_3 = (undefined1)uVar1;
 uVar1 = sub_FFF02D76();
 uVar1 = sub_FFF02FF7(uVar1);
 local_2 = (undefined1)uVar1;
 sub_FFF02E13();
 sub_FFF02CF0();
 puVar4 = local_8;
 puVar2 = &DAT_0000d907;
 for (iVar5 = 7; iVar5 != 0; iVar5 = iVar5 + -1) {
  *(undefined1 *)puVar2 = *puVar4;
  puVar2 = (undefined4 *)((int)puVar2 + 1);
  puVar4 = puVar4 + 1;
 }
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 return;
}

/* @@ 0xFFF395B7 sub_FFF395B7 | 35B | ghidra | callers(1): sub_FFF4957B */
undefined1 sub_FFF395B7(void)
{
 undefined1 uVar1;
 uVar1 = DAT_0000d910 != '\0';
 if (DAT_0000d911 == -0x56) {
  return 3;
 }
 if (DAT_0000d911 == -0x34) {
  uVar1 = 2;
 }
 return uVar1;
}

/* @@ 0xFFF395DA sub_FFF395DA | 76B | ghidra | callers(20): sub_FFF0B3EB, sub_FFF1178D, sub_FFF2649D, sub_FFF2CB80, sub_FFF2CBE2 */
void sub_FFF395DA(undefined1 *param_1)
{
 *param_1 = DAT_0000d907._0_1_;
 param_1[1] = DAT_0000d907._1_1_ & 0x1f;
 param_1[2] = DAT_0000d907._2_1_ & 0x3f;
 param_1[3] = (byte)DAT_0000d907 & 7;
 param_1[4] = DAT_0000d90b._0_1_ & 0x3f;
 param_1[5] = (byte)DAT_0000d90b & 0x7f;
 param_1[6] = DAT_0000d90d & 0x7f;
 return;
}

/* @@ 0xFFF39626 sub_FFF39626 | 125B | ghidra | callers(2): sub_FFF2CBE2, sub_FFF4957B */
void sub_FFF39626(undefined1 *param_1,char param_2)
{
 undefined4 *puVar1;
 byte bVar2;
 int iVar3;
 puVar1 = &DAT_0000d907;
 for (iVar3 = 7; iVar3 != 0; iVar3 = iVar3 + -1) {
  *(undefined1 *)puVar1 = *param_1;
  puVar1 = (undefined4 *)((int)puVar1 + 1);
  param_1 = param_1 + 1;
 }
 if (DAT_0000d90e != '\0') {
  sub_FFF02C47();
  sub_FFF02EA8(0x26);
  sub_FFF02EA8((uint)DAT_0000d907._0_1_);
  sub_FFF02EA8((uint)DAT_0000d907._1_1_);
  sub_FFF02EA8((uint)DAT_0000d907._2_1_);
  sub_FFF02EA8((uint)(byte)DAT_0000d907);
  sub_FFF02EA8((uint)DAT_0000d90b._0_1_);
  sub_FFF02EA8((uint)(byte)DAT_0000d90b);
  sub_FFF02EA8((uint)DAT_0000d90d);
  sub_FFF02CF0();
  bVar2 = 0xcc;
  if (param_2 == '\0') {
   bVar2 = 0xaa;
  }
  sub_FFF394BC(bVar2);
 }
 return;
}

/* @@ 0xFFF396A3 sub_FFF396A3 | 9B | ghidra | callers(1): sub_FFF2649D */
undefined1 sub_FFF396A3(void)
{
 return DAT_0000d90f;
}

/* @@ 0xFFF396AC sub_FFF396AC | 29B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF396AC(void)
{
 DAT_0000d91a = 0;
 DAT_0000369a = 0x19;
 DAT_000036a6 = 0x200;
 return;
}

/* @@ 0xFFF396C9 sub_FFF396C9 | 376B | ghidra | callers(0):  */
void sub_FFF396C9(byte param_1,byte param_2)
{
 short sVar1;
 undefined1 *puVar2;
 undefined2 *puVar3;
 uint uVar4;
 int iVar5;
 byte bVar6;
 if (((DAT_0000d91a == '\0') || (DAT_0000d91b != param_1)) || (DAT_0000d91c != param_2)) {
  DAT_0000d91a = '\x01';
  bVar6 = DAT_00087210;
  DAT_00087210 = bVar6 & 0xfe;
  DAT_0000d91b = param_1;
  DAT_0000d91c = param_2;
  sub_FFF1A4C1('\0');
  puVar2 = &DAT_0000353e;
  for (iVar5 = 0x90; iVar5 != 0; iVar5 = iVar5 + -1) {
   *puVar2 = 0;
   puVar2 = puVar2 + 1;
  }
  puVar2 = &DAT_0000d912;
  for (iVar5 = 3; iVar5 != 0; iVar5 = iVar5 + -1) {
   *puVar2 = 0;
   puVar2 = puVar2 + 1;
  }
  puVar3 = &DAT_000035ce;
  for (iVar5 = 0x10; iVar5 != 0; iVar5 = iVar5 + -1) {
   *(undefined1 *)puVar3 = 0;
   puVar3 = (undefined2 *)((int)puVar3 + 1);
  }
  DAT_0000d915 = 0;
  for (bVar6 = 0; uVar4 = (uint)bVar6, uVar4 < 2; bVar6 = bVar6 + 1) {
   (&DAT_000035e0)[uVar4 * 0x2b] = 0;
   puVar2 = &DAT_000035e2 + uVar4 * 0x56;
   for (iVar5 = 0x28; iVar5 != 0; iVar5 = iVar5 + -1) {
    *puVar2 = 0;
    puVar2 = puVar2 + 1;
   }
   puVar2 = &DAT_0000360a + uVar4 * 0x56;
   for (iVar5 = 0x28; iVar5 != 0; iVar5 = iVar5 + -1) {
    *puVar2 = 0;
    puVar2 = puVar2 + 1;
   }
   (&DAT_00003632)[uVar4 * 0x2b] = 0;
  }
  DAT_0000d916 = 0;
  DAT_0000d917 = 0;
  puVar2 = &DAT_0000368a;
  for (iVar5 = 0x10; iVar5 != 0; iVar5 = iVar5 + -1) {
   *puVar2 = 0;
   puVar2 = puVar2 + 1;
  }
  DAT_00000884 = 0;
  DAT_0000d918 = 0;
  DAT_000036a0 = 0;
  _DAT_0000369c = 0;
  DAT_0000d919 = 1;
  DAT_00000880 = &DAT_fff9c9d1 + (uint)param_2 * 8 + (uint)param_1 * 0x18;
  DAT_000036a4 = 0;
  uVar4 = sub_FFF39A0F((uint)*(ushort *)(&DAT_fff8cc96 + (uint)param_1 * 2));
  DAT_000035de = (undefined2)uVar4;
  uVar4 = sub_FFF39A0F((uint)*(ushort *)(&DAT_fff8cc96 + (uint)param_1 * 2) +
            (uint)*(ushort *)(&DAT_fff8cc9c + (uint)param_2 * 2) & 0xffff);
  DAT_00003634 = (undefined2)uVar4;
  sVar1 = DAT_00088156;
  DAT_0008815a = sVar1 + 0x7d7;
  bVar6 = DAT_00087080;
  DAT_00087080 = bVar6 & 0xfe;
  bVar6 = DAT_00087210;
  DAT_00087210 = bVar6 | 1;
  sub_FFF03199(2);
 }
 return;
}

/* @@ 0xFFF39841 sub_FFF39841 | 48B | ghidra | callers(2): sub_FFF1876A, sub_FFF18866 */
void sub_FFF39841(void)
{
 byte bVar1;
 char cVar2;
 DAT_0000d91a = 0;
 cVar2 = sub_FFF03190();
 if (cVar2 == '\x02') {
  bVar1 = DAT_00087210;
  DAT_00087210 = bVar1 & 0xfe;
  sub_FFF031A2();
  sub_FFF1A4C1('\0');
 }
 return;
}

/* @@ 0xFFF39871 isr_vec_128 | 414B | ghidra | callers(1): ? */
void isr_vec_128(void)
{
 uint uVar1;
 int iVar2;
 byte *pbVar3;
 short sVar4;
 byte bVar5;
 int iVar6;
 short sVar7;
 undefined1 *puVar8;
 byte *pbVar9;
 sVar4 = DAT_0008815a;
 DAT_0008815a = sVar4 + 0x7d7;
 bVar5 = DAT_00087080;
 DAT_00087080 = bVar5 & 0xfe;
 sub_FFF03154();
 bVar5 = DAT_00088090;
 DAT_00088090 = bVar5 | 0x20;
 iVar2 = (int)(short)(DAT_000036a6 + -0x400);
 if (iVar2 == -0x400) {
  iVar2 = -0x3ff;
 }
 iVar6 = (int)(short)(iVar2 >> 2);
 iVar6 = (uint)(0x7f < iVar6) * 0x7f + (uint)(0x7f >= iVar6) * iVar6;
 sub_FFF1A4F6((iVar6 < -0x7f) * -0x7f + (iVar6 >= -0x7f) * (char)iVar6);
 do {
  bVar5 = DAT_00088090;
 } while ((bVar5 & 0x20) != 0);
 DAT_000036a6 = DAT_00088080;
 bVar5 = DAT_00088090;
 DAT_00088090 = bVar5 | 0x20;
 puVar8 = &DAT_0000353e;
 pbVar9 = &DAT_0000d912;
 for (pbVar3 = DAT_00000880; *pbVar3 != 0; pbVar3 = pbVar3 + 2) {
  bVar5 = *pbVar9;
  uVar1 = (uint)bVar5;
  iVar6 = (int)*(short *)(puVar8 + uVar1 * 2);
  *(short *)(puVar8 + uVar1 * 2) = (short)iVar2;
  if (pbVar3[1] != 0) {
   iVar6 = -iVar6;
  }
  iVar2 = iVar2 + iVar6;
  if (uVar1 == 0) {
   bVar5 = *pbVar3;
  }
  *pbVar9 = bVar5 - 1;
  puVar8 = puVar8 + (uint)*pbVar3 * 2;
  pbVar9 = pbVar9 + 1;
 }
 iVar2 = sub_FFF39A1B((short)iVar2);
 if (DAT_0000d916 == '\0') {
  DAT_0000d916 = '\x04';
 }
 DAT_0000d916 = DAT_0000d916 + -1;
 sub_FFF39A5F((char)iVar2,&DAT_000035de);
 sub_FFF39A5F((char)iVar2,&DAT_00003634);
 if (DAT_0000d916 == '\0') {
  if (DAT_0000d917 == '\0') {
   DAT_0000d917 = '\x12';
  }
  DAT_0000d917 = DAT_0000d917 + -1;
  uVar1 = (uint)DAT_0000d918;
  iVar2 = DAT_00000884 +
      (short)((DAT_00003632 - DAT_00003688) - *(short *)(&DAT_0000368a + uVar1 * 2));
  DAT_00000884 = iVar2;
  *(ushort *)(&DAT_0000368a + uVar1 * 2) = DAT_00003632 - DAT_00003688;
  if (uVar1 == 0) {
   DAT_0000d918 = 8;
  }
  DAT_0000d918 = DAT_0000d918 - 1;
  iVar2 = (int)(short)(iVar2 >> 3);
  if (iVar2 < (int)(uint)DAT_0000369a) {
   if (iVar2 <= (int)-(uint)DAT_0000369a) {
    DAT_0000d919 = 0;
   }
  }
  else {
   DAT_0000d919 = 1;
  }
 }
 else if (DAT_0000d916 == '\x02') {
  sVar7 = (DAT_00003632 < DAT_000036a0._0_2_) * DAT_000036a0._0_2_ +
      (DAT_00003632 >= DAT_000036a0._0_2_) * DAT_00003632;
  sVar4 = (DAT_00003688 < DAT_000036a0._2_2_) * DAT_000036a0._2_2_ +
      (DAT_00003688 >= DAT_000036a0._2_2_) * DAT_00003688;
  DAT_000036a0 = CONCAT22(sVar7,sVar4);
  if (DAT_000036a4 == 0) {
   DAT_000036a4 = 0x5b;
   DAT_000036a0 = 0;
   DAT_0000369c = sVar7;
   DAT_0000369e = sVar4;
  }
  DAT_000036a4 = DAT_000036a4 + -1;
 }
 do {
  bVar5 = DAT_00088090;
 } while ((bVar5 & 0x20) != 0);
 sVar4 = DAT_00088080;
 DAT_000036a6 = DAT_000036a6 + sVar4;
 sub_FFF0314C();
 return;
}

/* @@ 0xFFF39A0F sub_FFF39A0F | 12B | ghidra | callers(1): sub_FFF18866 */
uint sub_FFF39A0F(int param_1)
{
 return (uint)(param_1 << 0x10) / 0x17e8 & 0xffff;
}

/* @@ 0xFFF39A1B sub_FFF39A1B | 68B | ghidra | callers(1): isr_vec_128 */
int sub_FFF39A1B(short param_1)
{
 uint uVar1;
 ushort uVar2;
 int iVar3;
 ushort *puVar4;
 int iVar5;
 ushort uVar6;
 iVar3 = (int)param_1;
 if (iVar3 < 0) {
  param_1 = -param_1;
 }
 puVar4 = &DAT_000035ce;
 (&DAT_000035ce)[DAT_0000d915] = param_1;
 if (DAT_0000d915 == 0) {
  DAT_0000d915 = 8;
 }
 DAT_0000d915 = DAT_0000d915 - 1;
 iVar5 = 8;
 uVar6 = 1;
 do {
  uVar2 = *puVar4;
  puVar4 = puVar4 + 1;
  uVar6 = (uVar6 < uVar2) * uVar2 + (uVar6 >= uVar2) * uVar6;
  iVar5 = iVar5 + -1;
 } while (iVar5 != 0);
 iVar3 = iVar3 * 100;
 uVar1 = (uint)uVar6;
 if (uVar1 != 0 && (uVar1 != 0x80000000 || iVar3 != -1)) {
  iVar3 = iVar3 / (int)uVar1;
 }
 return (int)(char)iVar3;
}

/* @@ 0xFFF39A5F sub_FFF39A5F | 150B | ghidra | callers(1): isr_vec_128 */
void sub_FFF39A5F(char param_1,short *param_2)
{
 short sVar1;
 short sVar2;
 int iVar3;
 int iVar4;
 uint uVar5;
 short sVar6;
 sVar1 = param_2[1];
 param_2[1] = *param_2 + sVar1;
 sVar2 = (short)param_1;
 sVar6 = sVar2;
 if (sVar1 < 0) {
  sVar6 = -(short)param_1;
 }
 sVar6 = param_2[2] + sVar6;
 if ((short)(sVar1 + 0x4000) < 0) {
  sVar2 = -(short)param_1;
 }
 sVar2 = param_2[0x16] + sVar2;
 if (DAT_0000d916 != '\0') {
  param_2[2] = sVar6;
  param_2[0x16] = sVar2;
  return;
 }
 param_2[2] = 0;
 param_2[0x16] = 0;
 uVar5 = (uint)DAT_0000d917;
 param_2[0x15] = (param_2[0x15] - param_2[uVar5 + 3]) + sVar6;
 param_2[uVar5 + 3] = sVar6;
 param_2[0x29] = (param_2[0x29] - param_2[uVar5 + 0x17]) + sVar2;
 param_2[uVar5 + 0x17] = sVar2;
 iVar3 = (int)param_2[0x15];
 iVar4 = (int)param_2[0x29];
 if (iVar3 < 0) {
  iVar3 = -iVar3;
 }
 if (iVar4 < 0) {
  iVar4 = -iVar4;
 }
 uVar5 = iVar3 - iVar4;
 if ((short)iVar3 < (short)iVar4) {
  uVar5 = -(uVar5 & 0xffff);
 }
 param_2[0x2a] = (short)((int)(uVar5 & 0xffff) >> 1) + (short)iVar3 + (short)iVar4;
 return;
}

/* @@ 0xFFF39AF5 sub_FFF39AF5 | 9B | ghidra | callers(2): sub_FFF0EF8E, sub_FFF0F141 */
undefined1 sub_FFF39AF5(void)
{
 return DAT_0000d919;
}

/* @@ 0xFFF39AFE sub_FFF39AFE | 9B | ghidra | callers(1): sub_FFF0EB84 */
void sub_FFF39AFE(undefined2 param_1)
{
 DAT_0000369a = param_1;
 return;
}

/* @@ 0xFFF39B07 sub_FFF39B07 | 3B | ghidra | callers(1): sub_FFF359DB */
uint sub_FFF39B07(void)
{
 uint uVar1;
 uVar1 = 0xff;
 if ((undefined1 *)(uint)DAT_0000369c < &DAT_00001b58) {
  uVar1 = (uint)((int)(uint)DAT_0000369c * 0xff) / 7000;
 }
 return uVar1 & 0xff;
}

/* @@ 0xFFF39B0A sub_FFF39B0A | 36B | ghidra | callers(2): sub_FFF359DB, sub_FFF39B07 */
uint sub_FFF39B0A(void)
{
 uint uVar1;
 uVar1 = 0xff;
 if ((undefined1 *)(uint)DAT_0000369e < &DAT_00001b58) {
  uVar1 = (uint)((int)(uint)DAT_0000369e * 0xff) / 7000;
 }
 return uVar1 & 0xff;
}

/* @@ 0xFFF39B2E sub_FFF39B2E | 155B | ghidra | callers(0):  */
undefined4 sub_FFF39B2E(char param_1)
{
 bool bVar2;
 code *pcVar1;
 undefined1 uVar3;
 if (((((DAT_0000d5a8 & 0x80) != 0) || ((DAT_0000da92 & 0x80) != 0)) ||
   ((DAT_00008912 & 0x80) != 0)) ||
  ((bVar2 = sub_FFF3E4C5(), bVar2 || ((DAT_0000c101 & 0x80) != 0)))) {
  if (param_1 != '\0') {
   sub_FFF1EC50(sub_FFF1ED0B,0,0,1);
  }
  if ((DAT_0000c101 & 0x80) == 0) {
   return 2;
  }
  sub_FFF3A18B();
  if (((DAT_0000c101 & 0x7f) >> 3 & 3) == 0) {
   return 2;
  }
 }
 else {
  if (param_1 == '\0') {
   pcVar1 = sub_FFF39BE4;
   uVar3 = 0x7d;
  }
  else {
   pcVar1 = sub_FFF39BC9;
   uVar3 = 200;
  }
  sub_FFF1EC50(pcVar1,sub_FFF39BFF,uVar3,0);
 }
 return 1;
}

/* @@ 0xFFF39BC9 sub_FFF39BC9 | 27B | ghidra | callers(0):  */
int sub_FFF39BC9(void)
{
 int iVar1;
 if (DAT_0000c0d9 == 0x17) {
  sub_FFF3BF6F();
 }
 iVar1 = sub_FFF39D9D(1);
 if (iVar1 == 1) {
  iVar1 = 0;
 }
 return iVar1;
}

/* @@ 0xFFF39BE4 sub_FFF39BE4 | 27B | ghidra | callers(0):  */
int sub_FFF39BE4(void)
{
 int iVar1;
 if (DAT_0000c0d9 == 0x17) {
  sub_FFF3BF6F();
 }
 iVar1 = sub_FFF39D9D(1);
 if (iVar1 == 1) {
  iVar1 = 0;
 }
 return iVar1;
}

/* @@ 0xFFF39BFF sub_FFF39BFF | 25B | ghidra | callers(0):  */
undefined4 sub_FFF39BFF(void)
{
 int iVar1;
 undefined4 uVar2;
 iVar1 = sub_FFF372A8(0xf,0xffff);
 uVar2 = 4;
 if (iVar1 == 1) {
  uVar2 = 2;
 }
 return uVar2;
}

/* @@ 0xFFF39C18 sub_FFF39C18 | 155B | ghidra | callers(0):  */
undefined4 sub_FFF39C18(char param_1)
{
 bool bVar2;
 code *pcVar1;
 undefined1 uVar3;
 if (((((DAT_0000d5a8 & 0x80) != 0) || ((DAT_0000da92 & 0x80) != 0)) ||
   ((DAT_00008912 & 0x80) != 0)) ||
  ((bVar2 = sub_FFF3E4C5(), bVar2 || ((DAT_0000c101 & 0x80) != 0)))) {
  if (param_1 != '\0') {
   sub_FFF1EC50(sub_FFF1ED0B,0,0,1);
  }
  if ((DAT_0000c101 & 0x80) == 0) {
   return 2;
  }
  sub_FFF3A18B();
  if (((DAT_0000c101 & 0x7f) >> 3 & 3) == 0) {
   return 2;
  }
 }
 else {
  if (param_1 == '\0') {
   pcVar1 = sub_FFF39CD5;
   uVar3 = 0x7d;
  }
  else {
   pcVar1 = sub_FFF39CB3;
   uVar3 = 200;
  }
  sub_FFF1EC50(pcVar1,sub_FFF39CF7,uVar3,0);
 }
 return 1;
}

/* @@ 0xFFF39CB3 sub_FFF39CB3 | 34B | ghidra | callers(0):  */
int sub_FFF39CB3(void)
{
 int iVar1;
 if (DAT_0000c0d9 == 0x17) {
  sub_FFF3BF6F();
 }
 iVar1 = sub_FFF39D9D((uint)DAT_0000c104);
 if (iVar1 == 1) {
  iVar1 = 0;
 }
 return iVar1;
}

/* @@ 0xFFF39CD5 sub_FFF39CD5 | 34B | ghidra | callers(0):  */
int sub_FFF39CD5(void)
{
 int iVar1;
 if (DAT_0000c0d9 == 0x17) {
  sub_FFF3BF6F();
 }
 iVar1 = sub_FFF39D9D((uint)DAT_0000c104);
 if (iVar1 == 1) {
  iVar1 = 0;
 }
 return iVar1;
}

/* @@ 0xFFF39CF7 sub_FFF39CF7 | 26B | ghidra | callers(0):  */
undefined4 sub_FFF39CF7(void)
{
 int iVar1;
 undefined4 uVar2;
 iVar1 = sub_FFF372A8(0x10,0xffff);
 uVar2 = 4;
 if (iVar1 == 1) {
  uVar2 = 2;
 }
 return uVar2;
}

/* @@ 0xFFF39D11 sub_FFF39D11 | 124B | ghidra | callers(0):  */
undefined4 sub_FFF39D11(void)
{
 bool bVar1;
 if (((((DAT_0000d5a8 & 0x80) != 0) || ((DAT_0000da92 & 0x80) != 0)) ||
   ((DAT_00008912 & 0x80) != 0)) ||
  ((bVar1 = sub_FFF3E4C5(), bVar1 || ((DAT_0000c101 & 0x80) != 0)))) {
  sub_FFF1EC50(sub_FFF1ED0B,0,0,1);
  if ((DAT_0000c101 & 0x80) == 0) {
   return 2;
  }
  sub_FFF3A18B();
  if (((DAT_0000c101 & 0x7f) >> 3 & 3) != 0) {
   return 2;
  }
 }
 else {
  sub_FFF1EC50(sub_FFF39D8D,0,0,0);
 }
 return 1;
}

/* @@ 0xFFF39D8D sub_FFF39D8D | 11B | ghidra | callers(0):  */
int sub_FFF39D8D(void)
{
 int iVar1;
 iVar1 = sub_FFF39D9D(0);
 if (iVar1 == 1) {
  iVar1 = 0;
 }
 return iVar1;
}

/* @@ 0xFFF39D98 sub_FFF39D98 | 3B | ghidra | callers(2): sub_FFF232E9, sub_FFF2332F */
undefined4 sub_FFF39D98(void)
{
 undefined4 uVar1;
 uVar1 = sub_FFF39D9D(3);
 return uVar1;
}

/* @@ 0xFFF39D9B sub_FFF39D9B | 2B | ghidra | callers(2): sub_FFF232FD, sub_FFF2332F */
undefined4 sub_FFF39D9B(void)
{
 undefined4 uVar1;
 if ((DAT_0000c101 & 0x80) == 0) {
  uVar1 = sub_FFF39E46(7);
  if ((DAT_0000c101 & 0x80) != 0) {
   sub_FFF6626B();
   sub_FFF6F173();
   sub_FFF688F6();
  }
 }
 else if (((DAT_0000c101 & 0x7f) >> 3 & 3) == 3) {
  uVar1 = sub_FFF39EDF();
 }
 else {
  uVar1 = sub_FFF39EE5();
 }
 return uVar1;
}

/* @@ 0xFFF39D9D sub_FFF39D9D | 91B | ghidra | callers(8): sub_FFF39BC9, sub_FFF39BE4, sub_FFF39CB3, sub_FFF39CD5, sub_FFF39D8D */
undefined4 sub_FFF39D9D(uint param_1)
{
 undefined4 uVar1;
 if ((DAT_0000c101 & 0x80) == 0) {
  if ((param_1 & 0xff) == 3) {
   sub_FFF4CB2B('\0');
   sub_FFF4D633();
  }
  uVar1 = sub_FFF39E46(param_1 & 0xff);
  if ((DAT_0000c101 & 0x80) != 0) {
   sub_FFF6626B();
   sub_FFF6F173();
   sub_FFF688F6();
  }
 }
 else if (((DAT_0000c101 & 0x7f) >> 3 & 3) == (param_1 & 3)) {
  uVar1 = sub_FFF39EDF();
 }
 else {
  uVar1 = sub_FFF39EE5();
 }
 return uVar1;
}

/* @@ 0xFFF39DF8 sub_FFF39DF8 | 40B | ghidra | callers(0):  */
undefined4 sub_FFF39DF8(void)
{
 undefined4 uVar1;
 uVar1 = 2;
 if ((DAT_0000c101 & 0x80) != 0) {
  uVar1 = sub_FFF39E33();
 }
 sub_FFF1EC50(sub_FFF1ED0B,0,0,1);
 return uVar1;
}

/* @@ 0xFFF39E20 sub_FFF39E20 | 19B | ghidra | callers(0):  */
undefined4 sub_FFF39E20(void)
{
 sub_FFF1EC50(sub_FFF1ED0B,0,0,1);
 return 2;
}

/* @@ 0xFFF39E33 sub_FFF39E33 | 19B | ghidra | callers(1): sub_FFF39DF8 */
undefined4 sub_FFF39E33(void)
{
 undefined4 uVar1;
 sub_FFF39FB2((DAT_0000c101 & 0x7f) >> 3 ^ 4,'\0');
 uVar1 = 2;
 if ((DAT_0000c101 & 0x80) != 0) {
  uVar1 = 1;
 }
 return uVar1;
}

/* @@ 0xFFF39E46 sub_FFF39E46 | 22B | ghidra | callers(1): sub_FFF39D9D */
undefined4 sub_FFF39E46(uint param_1)
{
 undefined4 uVar1;
 sub_FFF39FB2(param_1 & 0xff,'\0');
 uVar1 = 2;
 if ((DAT_0000c101 & 0x80) != 0) {
  uVar1 = 1;
 }
 return uVar1;
}

/* @@ 0xFFF39E5C sub_FFF39E5C | 93B | ghidra | callers(0):  */
undefined4 sub_FFF39E5C(void)
{
 byte bVar1;
 undefined4 uVar2;
 if (((DAT_0000c101 & 0x80) == 0) || (uVar2 = 2, ((DAT_0000c101 & 0x7f) >> 3 & 3) == 0)) {
  bVar1 = sub_FFF1AC5E(DAT_0000c100 >> 5,0,6,1);
  DAT_0000c100 = DAT_0000c100 & 0x1f | bVar1 << 5;
  sub_FFF39EB9();
  uVar2 = 1;
 }
 sub_FFF1EC50(sub_FFF1ED0B,0,0,1);
 return uVar2;
}

/* @@ 0xFFF39EB9 sub_FFF39EB9 | 38B | ghidra | callers(2): sub_FFF08159, sub_FFF39E5C */
void sub_FFF39EB9(void)
{
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 if (((DAT_0000c101 & 0x80) == 0) || (((DAT_0000c101 & 0x7f) >> 3 & 3) != 0)) {
  return;
 }
 sub_FFF3A11E('\x01');
 return;
}

/* @@ 0xFFF39EDF sub_FFF39EDF | 6B | ghidra | callers(1): sub_FFF39D9D */
undefined4 sub_FFF39EDF(void)
{
 sub_FFF3A18B();
 return 1;
}

/* @@ 0xFFF39EE5 sub_FFF39EE5 | 40B | ghidra | callers(9): sub_FFF05B47, sub_FFF0F85A, sub_FFF103F4, sub_FFF10487, sub_FFF20179 */
undefined4 sub_FFF39EE5(void)
{
 bool bVar1;
 sub_FFF36D10();
 sub_FFF3A18B();
 bVar1 = sub_FFF1D8BB();
 if (bVar1) {
  sub_FFF1EC50(sub_FFF1ED0B,0,0,1);
 }
 sub_FFF05BD0(2);
 return 0;
}

/* @@ 0xFFF39F0D sub_FFF39F0D | 63B | ghidra | callers(1): sub_FFF1C774 */
void sub_FFF39F0D(void)
{
 DAT_0000c101 = DAT_0000c101 & 7;
 _DAT_0000c104 = 0x201;
 DAT_0000c100 = DAT_0000c100 & 0x19 | 0x30;
 DAT_0000c107 = 0;
 DAT_0000c106 = 1;
 return;
}

/* @@ 0xFFF39F4C sub_FFF39F4C | 102B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF39F4C(void)
{
 uint uVar1;
 DAT_0000d5c0 = 1;
 if (((DAT_0000c101 & 0x80) == 0) && ((DAT_0000c101 & 4) == 0)) {
  DAT_0000d5c0 = 0;
 }
 DAT_0000d91d = 0;
 DAT_0000d91e = 0;
 DAT_0000d91f = DAT_0000d91f & 0x7f;
 _DAT_00000896 = 0;
 DAT_00000890 = 1;
 sub_FFF3A919();
 if ((DAT_0000c101 & 0x80) != 0) {
  uVar1 = (DAT_0000c101 & 0x7f) >> 3 & 3;
  if (uVar1 == 1) {
   sub_FFF3A10F();
   return;
  }
  if (uVar1 == 0) {
   sub_FFF3A11E('\x01');
   return;
  }
 }
 return;
}

/* @@ 0xFFF39FB2 sub_FFF39FB2 | 259B | ghidra | callers(2): sub_FFF080D7, sub_FFF39E46 */
void sub_FFF39FB2(uint param_1,char param_2)
{
 bool bVar1;
 uint uVar2;
 bool bVar3;
 bVar3 = false;
 if (((DAT_0000c101 & 0x80) != 0) && ((DAT_0000c101 & 0x7f) >> 3 == (param_1 & 0xff))) {
  bVar3 = true;
 }
 if (bVar3) {
  return;
 }
 uVar2 = param_1 & 3;
 if (uVar2 == 2) {
  DAT_0000c104 = (undefined1)param_1;
 }
 if ((DAT_0000c101 & 0x7f) >> 3 == 3) {
  DAT_0000c106 = 1;
 }
 else {
  DAT_0000c100 = DAT_0000c100 | 0x10;
 }
 sub_FFF0F3E5();
 bVar3 = false;
 if ((DAT_0000c101 & 0x80) != 0) {
  bVar3 = (((DAT_0000c101 & 0x7f) >> 3 ^ param_1 & 0xff) & 3) == 0;
  sub_FFF3A18B();
 }
 DAT_0000c101 = DAT_0000c101 & 0x87 | (byte)((param_1 & 0xf) << 3);
 bVar1 = false;
 if (uVar2 == 1) {
  if ((DAT_0000d408 & 0x40) != 0) goto LAB_fff3a06b;
  sub_FFF3A10F();
 }
 else if (uVar2 == 0) {
  if ((DAT_0000d3be & 0x80) != 0) goto LAB_fff3a06b;
  sub_FFF3A11E(bVar3);
 }
 else if ((uVar2 == 2) && ((DAT_0000d408 & 0x40) == 0)) goto LAB_fff3a06b;
 bVar1 = true;
LAB_fff3a06b:
 if (bVar1) {
  bVar3 = true;
  if (((((DAT_0000d5a8 & 0x80) == 0) && ((DAT_0000da92 & 0x80) == 0)) &&
    ((DAT_00008912 & 0x80) == 0)) && (bVar1 = sub_FFF3E4C5(), !bVar1)) {
   bVar3 = false;
  }
  if ((!bVar3) && ((DAT_0000d408 & 0x80) == 0)) {
   sub_FFF3C45E(param_2);
   sub_FFF3A888();
   sub_FFF3A52A();
  }
 }
 return;
}

/* @@ 0xFFF3A0B5 sub_FFF3A0B5 | 90B | ghidra | callers(2): sub_FFF3A10F, sub_FFF3A919 */
void sub_FFF3A0B5(uint *param_1,uint *param_2)
{
 uint uVar1;
 sub_FFF2B0F0((DAT_0000c100 & 6) + 100);
 *param_1 = DAT_0000d54e;
 sub_FFF2B0F0((DAT_0000c100 & 6) + 0x65);
 uVar1 = DAT_0000d54e;
 *param_2 = DAT_0000d54e;
 if (uVar1 < *param_1) {
  sub_FFF1ABDB((undefined1 *)param_1,(undefined1 *)param_2,4);
 }
 return;
}

/* @@ 0xFFF3A10F sub_FFF3A10F | 15B | ghidra | callers(3): sub_FFF39F4C, sub_FFF39FB2, sub_FFF3A9FB */
void sub_FFF3A10F(void)
{
 sub_FFF3A0B5(&DAT_00000888,&DAT_0000088c);
 sub_FFF3A919();
 return;
}

/* @@ 0xFFF3A11E sub_FFF3A11E | 86B | ghidra | callers(3): sub_FFF39EB9, sub_FFF39F4C, sub_FFF39FB2 */
void sub_FFF3A11E(char param_1)
{
 int iVar1;
 if (param_1 == '\0') {
  DAT_0000c107 = DAT_0000d3bf;
 }
 iVar1 = sub_FFF3A174();
 DAT_00000888 = DAT_0000c107 - iVar1;
 sub_FFF0E55D((uint *)&DAT_00000888,'\0','\0');
 DAT_0000088c = iVar1 + DAT_0000c107;
 sub_FFF0E55D((uint *)&DAT_0000088c,'\x01','\0');
 return;
}

/* @@ 0xFFF3A174 sub_FFF3A174 | 23B | ghidra | callers(1): sub_FFF3A11E */
undefined4 sub_FFF3A174(void)
{
 return *(undefined4 *)(&DAT_fff85eb4 + (uint)(DAT_0000c100 >> 5) * 4);
}

/* @@ 0xFFF3A18B sub_FFF3A18B | 40B | ghidra | callers(37): sub_FFF07847, sub_FFF07B3A, sub_FFF07C12, sub_FFF07C70, sub_FFF07CB4 */
bool sub_FFF3A18B(void)
{
 bool bVar1;
 bVar1 = (DAT_0000c101 & 0x80) != 0;
 if (bVar1) {
  DAT_0000c101 = DAT_0000c101 & 0x7f;
  sub_FFF3A1B3();
  sub_FFF04D5B();
  DAT_0000d5ab = DAT_0000d5ab | 0xd0;
 }
 return bVar1;
}

/* @@ 0xFFF3A1B3 sub_FFF3A1B3 | 68B | ghidra | callers(2): sub_FFF3A18B, sub_FFF3A24B */
undefined4 sub_FFF3A1B3(void)
{
 undefined4 uVar1;
 int iVar2;
 if (((DAT_0000c101 & 0x7f) >> 3 & 3) == 2) {
  sub_FFF06F1B();
 }
 uVar1 = sub_FFF06EED();
 if ((DAT_0000c101 & 0x7f) >> 3 != 7) {
  iVar2 = sub_FFF3A8FA((DAT_0000d3be & 0x40) != 0);
  if (iVar2 != 0) {
   uVar1 = sub_FFF06EFF();
   return uVar1;
  }
  uVar1 = 0;
 }
 return uVar1;
}

/* @@ 0xFFF3A1F7 sub_FFF3A1F7 | 45B | ghidra | callers(2): sub_FFF0F487, sub_FFF0F85A */
undefined4 sub_FFF3A1F7(void)
{
 if ((((DAT_0000d5a8 & 0x40) == 0) || ((DAT_0000d3be & 0x40) == 0)) ||
  (((DAT_0000c101 & 0x7f) >> 3 & 3) == 2)) {
  return 1;
 }
 return 0;
}

/* @@ 0xFFF3A224 sub_FFF3A224 | 39B | ghidra | callers(1): sub_FFF3A24B */
undefined4 sub_FFF3A224(void)
{
 char cVar1;
 undefined4 uVar2;
 uVar2 = 1;
 if (((DAT_0000c101 & 0x7f) >> 3 == 3) && (cVar1 = sub_FFF57C7C(3), cVar1 != '\0')) {
  uVar2 = 0;
 }
 return uVar2;
}

