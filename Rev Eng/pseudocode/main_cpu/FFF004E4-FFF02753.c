/* @@ 0xFFF004E4 app_code_start | 2B | ghidra | callers(1): app_reset */
void app_code_start(void)
{
 do {
          /* WARNING: Do nothing block with infinite loop */
 } while( true );
}

/* @@ 0xFFF004E6 sub_FFF004E6 | 166B | ghidra | callers(1): app_reset */
void sub_FFF004E6(void)
{
 sub_FFF007C9();
 DAT_000135d3 = 4;
 sub_FFF00D4A();
 _DAT_000135df = 0x101;
 _DAT_000135ec = 0;
 DAT_000135e3 = 0x1000100;
 DAT_000135f0 = 0;
 DAT_000135e7 = 0x1010101;
 DAT_000135f4 = 0;
 DAT_000135eb = 1;
 DAT_000135f8 = 0;
 sub_FFF006F9();
 sub_FFF00774(1,0,0x32,0x134d4);
 return;
}

/* @@ 0xFFF00537 sub_FFF00537 | 27B | ghidra | callers(1): app_reset */
void sub_FFF00537(uint param_1,int param_2)
{
 *(undefined4 *)(param_2 + 0x3c) = 0;
 *(undefined4 *)(param_2 + 0x48) = *(undefined4 *)(&DAT_fff01714 + ((param_1 & 0xff) - 1) * 4);
 *(undefined4 *)(param_2 + 0x4c) = 0x10000;
 return;
}

/* @@ 0xFFF00552 sub_FFF00552 | 38B | ghidra | callers(2): sub_FFF35D55, sub_FFF430E1 */
void sub_FFF00552(void)
{
 uint in_PSW;
 byte in_CF;
 byte in_ZF;
 byte in_SF;
 byte in_OF;
 uint uStack_4;
 uStack_4 = in_PSW & 0xfffffff0 | (uint)(in_CF & 1) | (uint)(in_ZF & 1) << 1 |
      (uint)(in_SF & 1) << 2 | (uint)(in_OF & 1) << 3;
 DAT_00013734 = &uStack_4;
 DAT_00013730 = 0xfff00573;
 sub_FFF00DC2();
 return;
}

/* @@ 0xFFF00578 sub_FFF00578 | 38B | ghidra | callers(1): sub_FFF35CEA */
void sub_FFF00578(byte param_1)
{
 uint in_PSW;
 byte in_CF;
 byte in_ZF;
 byte in_SF;
 byte in_OF;
 uint uStack_4;
 uStack_4 = in_PSW & 0xfffffff0 | (uint)(in_CF & 1) | (uint)(in_ZF & 1) << 1 |
      (uint)(in_SF & 1) << 2 | (uint)(in_OF & 1) << 3;
 DAT_00013734 = &uStack_4;
 DAT_00013730 = 0xfff00599;
 sub_FFF00DCC(param_1);
 return;
}

/* @@ 0xFFF0059E sub_FFF0059E | 49B | ghidra | callers(0):  */
undefined4 sub_FFF0059E(undefined4 param_1)
{
 undefined4 uVar1;
 code *in_R14;
 undefined4 auStack_40 [5];
 auStack_40[0] = param_1;
 uVar1 = (*in_R14)(auStack_40);
 return uVar1;
}

/* @@ 0xFFF005CF sub_FFF005CF | 61B | ghidra | callers(3): sub_FFF1A450, sub_FFF1C0A5, sub_FFF35CCF */
void sub_FFF005CF(undefined4 param_1)
{
 sub_FFF0059E(param_1);
 return;
}

/* @@ 0xFFF005DB sub_FFF005DB | 62B | ghidra | callers(7): sub_FFF35CB4, sub_FFF42FFB, sub_FFF4301D, sub_FFF4303D, sub_FFF4306A */
void sub_FFF005DB(void)
{
 undefined4 in_R1;
 sub_FFF0059E(in_R1);
 return;
}

/* @@ 0xFFF005DC sub_FFF005DC | 12B | ghidra | callers(0):  */
undefined4 sub_FFF005DC(undefined4 param_1)
{
 undefined4 uVar1;
 uVar1 = sub_FFF0059E(param_1);
 return uVar1;
}

/* @@ 0xFFF005E8 sub_FFF005E8 | 1B | ghidra | callers(0):  */
void sub_FFF005E8(void)
{
 return;
}

/* @@ 0xFFF005E9 sub_FFF005E9 | 12B | ghidra | callers(3): sub_FFF0097A, sub_FFF00A03, sub_FFF00BFB */
void sub_FFF005E9(void)
{
 return;
}

/* @@ 0xFFF005F5 sub_FFF005F5 | 9B | ghidra | callers(2): app_reset, sub_FFF0097A */
void sub_FFF005F5(void)
{
 return;
}

/* @@ 0xFFF005FE sub_FFF005FE | 4B | ghidra | callers(1): sub_FFF0097A */
void sub_FFF005FE(void)
{
 return;
}

/* @@ 0xFFF00602 sub_FFF00602 | 18B | ghidra | callers(4): app_reset, sub_FFF008A2, sub_FFF01395, sub_FFF0156D */
undefined4 sub_FFF00602(undefined4 *param_1)
{
 return *param_1;
}

/* @@ 0xFFF00614 sub_FFF00614 | 63B | ghidra | callers(1): sub_FFF5FB2F */
undefined4 sub_FFF00614(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)
{
 undefined4 uVar1;
 uVar1 = sub_FFF0059E(param_1);
 return uVar1;
}

/* @@ 0xFFF00622 sub_FFF00622 | 1B | ghidra | callers(0):  */
void sub_FFF00622(void)
{
 undefined4 in_R1;
 sub_FFF0059E(in_R1);
 return;
}

/* @@ 0xFFF00623 sub_FFF00623 | 63B | ghidra | callers(1): sub_FFF35CF3 */
void sub_FFF00623(undefined4 param_1)
{
 sub_FFF0059E(param_1);
 return;
}

/* @@ 0xFFF00631 sub_FFF00631 | 64B | ghidra | callers(2): sub_FFF1C0A5, sub_FFF35CD8 */
void sub_FFF00631(void)
{
 undefined4 in_R1;
 sub_FFF0059E(in_R1);
 return;
}

/* @@ 0xFFF00632 sub_FFF00632 | 14B | ghidra | callers(0):  */
void sub_FFF00632(undefined4 param_1)
{
 sub_FFF0059E(param_1);
 return;
}

/* @@ 0xFFF00640 sub_FFF00640 | 1B | ghidra | callers(0):  */
void sub_FFF00640(void)
{
 undefined4 in_R1;
 sub_FFF0059E(in_R1);
 return;
}

/* @@ 0xFFF00641 sub_FFF00641 | 63B | ghidra | callers(1): sub_FFF5FB2F */
void sub_FFF00641(undefined4 param_1,undefined4 param_2)
{
 sub_FFF0059E(param_1);
 return;
}

/* @@ 0xFFF0064F sub_FFF0064F | 1B | ghidra | callers(0):  */
void sub_FFF0064F(void)
{
 undefined4 in_R1;
 sub_FFF0059E(in_R1);
 return;
}

/* @@ 0xFFF00650 sub_FFF00650 | 63B | ghidra | callers(34): sub_FFF005CF, sub_FFF005DB, sub_FFF00614, sub_FFF00623, sub_FFF00631 */
undefined4 sub_FFF00650(undefined4 param_1)
{
 undefined4 uVar1;
 uVar1 = sub_FFF0059E(param_1);
 return uVar1;
}

/* @@ 0xFFF0065E sub_FFF0065E | 1B | ghidra | callers(0):  */
void sub_FFF0065E(void)
{
 undefined4 in_R1;
 sub_FFF0059E(in_R1);
 return;
}

/* @@ 0xFFF0065F sub_FFF0065F | 63B | ghidra | callers(1): sub_FFF6129E */
void sub_FFF0065F(undefined4 param_1,undefined4 param_2)
{
 sub_FFF0059E(param_1);
 return;
}

/* @@ 0xFFF0066D sub_FFF0066D | 64B | ghidra | callers(1): sub_FFF35CE1 */
void sub_FFF0066D(void)
{
 undefined4 in_R1;
 sub_FFF0059E(in_R1);
 return;
}

/* @@ 0xFFF0066E sub_FFF0066E | 14B | ghidra | callers(0):  */
void sub_FFF0066E(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)
{
 sub_FFF0059E(param_1);
 return;
}

/* @@ 0xFFF0067C sub_FFF0067C | 1B | ghidra | callers(0):  */
void sub_FFF0067C(void)
{
 undefined4 in_R1;
 sub_FFF0059E(in_R1);
 return;
}

/* @@ 0xFFF0067D sub_FFF0067D | 63B | ghidra | callers(1): sub_FFF5FAC8 */
void sub_FFF0067D(undefined4 param_1,undefined4 param_2)
{
 sub_FFF0059E(param_1);
 return;
}

/* @@ 0xFFF0068B sub_FFF0068B | 1B | ghidra | callers(0):  */
void sub_FFF0068B(void)
{
 undefined4 in_R1;
 sub_FFF0059E(in_R1);
 return;
}

/* @@ 0xFFF0068C sub_FFF0068C | 63B | ghidra | callers(11): sub_FFF5DB71, sub_FFF5E522, sub_FFF5F679, sub_FFF5FAC8, sub_FFF5FB2F */
undefined4 sub_FFF0068C(undefined4 param_1)
{
 undefined4 uVar1;
 uVar1 = sub_FFF0059E(param_1);
 return uVar1;
}

/* @@ 0xFFF0069A sub_FFF0069A | 1B | ghidra | callers(0):  */
void sub_FFF0069A(char param_1,ushort param_2)
{
 (&DAT_00013614)[(byte)(param_1 - 1)] = (&DAT_00013614)[(byte)(param_1 - 1)] & param_2;
 return;
}

/* @@ 0xFFF0069B sub_FFF0069B | 94B | ghidra | callers(1): sub_FFF5FAC8 */
void sub_FFF0069B(char param_1,ushort param_2)
{
 (&DAT_00013614)[(byte)(param_1 - 1)] = (&DAT_00013614)[(byte)(param_1 - 1)] & param_2;
 return;
}

/* @@ 0xFFF006F9 sub_FFF006F9 | 123B | ghidra | callers(1): sub_FFF004E6 */
void sub_FFF006F9(void)
{
 int iVar1;
 undefined1 *puVar2;
 undefined1 *puVar3;
 undefined4 *puVar4;
 undefined1 *puVar5;
 DAT_000135ac = sub_FFF00D96;
 sub_FFF00C2A((undefined4 *)&DAT_000134c4,&DAT_00013609,0xb);
 sub_FFF00C2A((undefined4 *)&DAT_000134cc,&DAT_00013609,0xb);
 puVar2 = &DAT_00013605;
 puVar3 = &DAT_00013604;
 puVar4 = &DAT_000134c0;
 puVar5 = &DAT_00013606;
 for (iVar1 = 0; iVar1 < 1; iVar1 = iVar1 + 1) {
  *puVar3 = 0;
  *puVar2 = 0;
  *puVar5 = 0;
  *puVar4 = 0;
  puVar2 = puVar2 + 1;
  puVar3 = puVar3 + 1;
  puVar4 = puVar4 + 1;
  puVar5 = puVar5 + 1;
 }
 return;
}

/* @@ 0xFFF00774 sub_FFF00774 | 85B | ghidra | callers(0):  */
void sub_FFF00774(int param_1,undefined1 param_2,int param_3,int param_4)
{
 uint uVar1;
 int iVar2;
 uVar1 = param_1 - 1U & 0xff;
 (&DAT_00013604)[uVar1] = param_2;
 (&DAT_00013605)[uVar1] = (char)param_3;
 (&DAT_00013607)[uVar1] = 0;
 (&DAT_00013608)[uVar1] = 0;
 (&DAT_000134c0)[uVar1] = param_4;
 for (iVar2 = 0; param_3 = (int)(char)param_3, iVar2 < param_3; iVar2 = iVar2 + 1) {
  *(undefined4 *)((&DAT_000134c0)[uVar1] + iVar2 * 4) = 0;
 }
 return;
}

/* @@ 0xFFF007C9 sub_FFF007C9 | 74B | ghidra | callers(1): sub_FFF004E6 */
void sub_FFF007C9(void)
{
 int iVar1;
 undefined1 *puVar2;
 undefined2 *puVar3;
 DAT_000135a4 = sub_FFF00DB4;
 sub_FFF00C2A((undefined4 *)&DAT_000134b0,&DAT_000135d4,0xb);
 puVar2 = &DAT_000135d3;
 puVar3 = &DAT_00013614;
 for (iVar1 = 0; iVar1 < 1; iVar1 = iVar1 + 1) {
  *puVar3 = 0;
  *puVar2 = 0;
  puVar2 = puVar2 + 1;
  puVar3 = puVar3 + 1;
 }
 return;
}

/* @@ 0xFFF00813 sub_FFF00813 | 3B | ghidra | callers(0):  */
void sub_FFF00813(void)
{
 return;
}

/* @@ 0xFFF00816 sub_FFF00816 | 48B | ghidra | callers(0):  */
undefined4 sub_FFF00816(int param_1)
{
 if ((*(uint *)(param_1 + 0x4c) & 0xf000000) != 0) {
  return 0xffffffff;
 }
 if (DAT_000135b0 != 0) {
  (&DAT_0001347c)[DAT_000135b0 - 1] = param_1;
 }
 return 0;
}

/* @@ 0xFFF00846 sub_FFF00846 | 31B | ghidra | callers(1): sub_FFF00865 */
void sub_FFF00846(int *param_1)
{
 uint uVar1;
 uVar1 = (uint)*(byte *)(param_1 + 1);
 if (uVar1 != 0xff) {
  *(undefined1 *)(param_1 + 1) = *(undefined1 *)(*param_1 + uVar1);
  *(undefined1 *)(*param_1 + uVar1) = 0xff;
  if (*(char *)(param_1 + 1) == -1) {
   *(undefined1 *)((int)param_1 + 5) = 0xff;
  }
 }
 return;
}

/* @@ 0xFFF00865 sub_FFF00865 | 61B | ghidra | callers(5): sub_FFF008A2, sub_FFF00E04, sub_FFF00FC0, sub_FFF0107E, sub_FFF010DA */
void sub_FFF00865(uint param_1,undefined1 param_2)
{
 (&DAT_000135b0)[param_1 & 0xff] = param_2;
 if ((param_1 & 0xff) == 0) {
  bRam200135bb = bRam200135bb & 0x7f;
  return;
 }
 sub_FFF00846((int *)&DAT_000134a8);
 return;
}

/* @@ 0xFFF008A2 sub_FFF008A2 | 63B | ghidra | callers(0):  */
void sub_FFF008A2(undefined4 *param_1)
{
 uint uVar1;
 int iVar2;
 uVar1 = (uint)DAT_000135b0;
 (&DAT_0001347c)[uVar1 - 1] = param_1;
 iVar2 = sub_FFF01136(uVar1 - 1 & 0xff);
 if (iVar2 != 0) {
  *param_1 = 0;
  sub_FFF00602(param_1);
 }
 sub_FFF00865((uint)DAT_000135b0,2);
 sub_FFF009CB();
 return;
}

/* @@ 0xFFF008E1 sub_FFF008E1 | 19B | ghidra | callers(6): app_reset, sub_FFF008F4, sub_FFF00E04, sub_FFF0124A, sub_FFF013C1 */
void sub_FFF008E1(int *param_1,undefined1 param_2)
{
 if (*(char *)(param_1 + 1) == -1) {
  *(undefined1 *)(param_1 + 1) = param_2;
 }
 else {
  *(undefined1 *)(*param_1 + (uint)*(byte *)((int)param_1 + 5)) = param_2;
 }
 *(undefined1 *)((int)param_1 + 5) = param_2;
 return;
}

/* @@ 0xFFF008F4 sub_FFF008F4 | 72B | ghidra | callers(2): sub_FFF0093C, sub_FFF014CA */
void sub_FFF008F4(byte param_1)
{
 (&DAT_000135b0)[param_1] = 1;
 if (param_1 == 0) {
  bRam200135bb = bRam200135bb | 0x80;
  return;
 }
 sub_FFF008E1((int *)&DAT_000134a8,param_1 - 1);
 return;
}

/* @@ 0xFFF0093C sub_FFF0093C | 62B | ghidra | callers(6): sub_FFF0097A, sub_FFF00DCC, sub_FFF00E04, sub_FFF01224, sub_FFF012C8 */
void sub_FFF0093C(byte param_1,byte param_2)
{
 uint uVar1;
 uVar1 = (uint)param_1;
 if (((&DAT_000135b0)[uVar1] & param_2) != 0) {
  (&DAT_000135b0)[uVar1] = (&DAT_000135b0)[uVar1] & ~param_2;
  if (DAT_0001359c != (code *)0x0) {
   (*DAT_0001359c)(uVar1);
  }
  if ((&DAT_000135b0)[uVar1] == '\0') {
   sub_FFF008F4(param_1);
  }
 }
 return;
}

/* @@ 0xFFF0097A sub_FFF0097A | 600B | ghidra | callers(11): sub_FFF008A2, sub_FFF00E04, sub_FFF00EC7, sub_FFF00EF7, sub_FFF00F33 */
void sub_FFF0097A(uint *param_1)
{
 uint uVar1;
 uVar1 = (uint)DAT_000135b0;
 (&DAT_0001347c)[uVar1 - 1] = param_1;
 (&DAT_000135b0)[uVar1] = 1;
 uVar1 = *param_1 & 0xff;
 if (((&DAT_000135b0)[uVar1] & 2) == 0) {
  sub_FFF01121(uVar1 - 1 & 0xff);
 }
 else {
  sub_FFF0093C((byte)*param_1,2);
  *(undefined4 *)(&DAT_0001347c)[uVar1 - 1] = 0;
 }
 DAT_000135b0 = 0;
 DAT_00013734 = 0xfff009e0;
 sub_FFF005F5();
 DAT_00013734 = 0xfff009e4;
 sub_FFF005FE();
 DAT_00013734 = 0xfff009e8;
 sub_FFF005E9();
 sub_FFF00A13();
 return;
}

/* @@ 0xFFF009CB sub_FFF009CB | 31B | ghidra | callers(0):  */
void sub_FFF009CB(void)
{
 DAT_000135b0 = 0;
 DAT_00013734 = 0xfff009e0;
 sub_FFF005F5();
 DAT_00013734 = 0xfff009e4;
 sub_FFF005FE();
 DAT_00013734 = 0xfff009e8;
 sub_FFF005E9();
 sub_FFF00A13();
 return;
}

/* @@ 0xFFF009EA sub_FFF009EA | 25B | ghidra | callers(0):  */
void sub_FFF009EA(void)
{
 DAT_000135b0 = 0;
 DAT_00013734 = 0xfff009ff;
 sub_FFF005F5();
 app_code_start();
 return;
}

/* @@ 0xFFF00A03 sub_FFF00A03 | 501B | ghidra | callers(1): sub_FFF00BFB */
void sub_FFF00A03(void)
{
 DAT_00013734 = 0xfff00a0f;
 sub_FFF005E9();
 sub_FFF00A13();
 return;
}

/* @@ 0xFFF00A10 sub_FFF00A10 | 3B | ghidra | callers(7): app_reset, sub_FFF01152, sub_FFF0124A, sub_FFF012C8, sub_FFF013C1 */
undefined1 sub_FFF00A10(int param_1)
{
 return *(undefined1 *)(param_1 + 4);
}

/* @@ 0xFFF00A13 sub_FFF00A13 | 488B | ghidra | callers(0):  */
void sub_FFF00A13(void)
{
 byte bVar1;
 char cVar2;
 byte bVar3;
 cVar2 = sub_FFF00A10(0x134a8);
 if (cVar2 == -1) {
  DAT_000135b0 = 0xff;
 }
 else {
  bVar3 = cVar2 + 1;
  if (DAT_00013616 != bVar3) {
   bVar1 = DAT_00088170;
   DAT_00088170 = bVar1 & 0xfd;
   DAT_00088196 = 0;
   DAT_00088198 = *(undefined2 *)(&DAT_fff01746 + (uint)bVar3 * 2);
   bVar1 = DAT_00088170;
   DAT_00088170 = bVar1 | 2;
   DAT_00013616 = bVar3;
  }
  DAT_000135b0 = bVar3;
  (&DAT_000135b0)[bVar3] = 0;
  sub_FFF00602((undefined4 *)(&DAT_0001347c)[bVar3 - 1]);
 }
 sub_FFF009EA();
 return;
}

/* @@ 0xFFF00BFB sub_FFF00BFB | 47B | ghidra | callers(2): sub_FFF35D55, sub_FFF430E1 */
void sub_FFF00BFB(short param_1)
{
 uint uVar1;
 if (param_1 != 0) {
  return;
 }
 sub_FFF005E9();
 uVar1 = (uint)DAT_000135b0;
 if ((uVar1 != 0) && ((&DAT_000135b0)[uVar1] == '\0')) {
  (&DAT_000135b0)[uVar1] = 1;
 }
 sub_FFF00A03();
 return;
}

/* @@ 0xFFF00C2A sub_FFF00C2A | 25B | ghidra | callers(4): app_reset, sub_FFF006F9, sub_FFF007C9, sub_FFF00D4A */
void sub_FFF00C2A(undefined4 *param_1,undefined1 *param_2,uint param_3)
{
 undefined1 *puVar1;
 uint uVar2;
 *(undefined2 *)(param_1 + 1) = 0xffff;
 puVar1 = param_2;
 for (uVar2 = param_3 & 0xff; uVar2 != 0; uVar2 = uVar2 - 1) {
  *puVar1 = 0xff;
  puVar1 = puVar1 + 1;
 }
 *param_1 = param_2;
 return;
}

/* @@ 0xFFF00C43 sub_FFF00C43 | 263B | ghidra | callers(0):  */
void sub_FFF00C43(void)
{
 uint uVar1;
 int iVar2;
 undefined1 *puVar3;
 uint uVar4;
 DAT_0001359c = 0;
 DAT_000135a0 = 0;
 DAT_000135a4 = 0;
 DAT_000135ac = 0;
 DAT_000135a8 = 0;
 DAT_00013616 = 0xff;
 sub_FFF004E6();
 sub_FFF017D0();
 puVar3 = &DAT_000135bc;
 for (iVar2 = 0; iVar2 < 0; iVar2 = iVar2 + 1) {
  *puVar3 = 0;
  puVar3 = puVar3 + 1;
 }
 sub_FFF00C2A((undefined4 *)&DAT_000134a8,&DAT_000135bd,0xb);
 uVar4 = 0;
 while (uVar1 = uVar4 & 0xff, uVar1 < 0xb) {
  (&DAT_000135b1)[uVar1] = (&DAT_fff0175e)[uVar1];
  iVar2 = *(int *)(&DAT_fff016e8 + uVar1 * 4);
  (&DAT_0001347c)[uVar1] = iVar2 + -0x50;
  sub_FFF00537(uVar1 + 1 & 0xff,iVar2 + -0x50);
  if ((&DAT_000135b1)[uVar1] == '\x01') {
   sub_FFF008E1((int *)&DAT_000134a8,(char)uVar4);
  }
  (&DAT_000135c8)[uVar1] = 0;
  uVar4 = uVar1 + 1;
 }
 sub_FFF00A13();
 return;
}

/* @@ 0xFFF00D4A sub_FFF00D4A | 76B | ghidra | callers(1): sub_FFF004E6 */
void sub_FFF00D4A(void)
{
 int iVar1;
 undefined1 *puVar2;
 undefined1 *puVar3;
 DAT_000135a8 = sub_FFF00F25;
 sub_FFF00C2A((undefined4 *)&DAT_000134b8,&DAT_000135f9,0xb);
 puVar2 = &DAT_000135ec;
 puVar3 = &DAT_000135df;
 for (iVar1 = 0; iVar1 < 0xd; iVar1 = iVar1 + 1) {
  *puVar3 = 1;
  *puVar2 = 0;
  puVar2 = puVar2 + 1;
  puVar3 = puVar3 + 1;
 }
 return;
}

/* @@ 0xFFF00D96 sub_FFF00D96 | 30B | ghidra | callers(0):  */
void sub_FFF00D96(uint param_1)
{
 sub_FFF0143F((int *)&DAT_000134c4,param_1 & 0xff);
 sub_FFF0143F((int *)&DAT_000134cc,param_1 & 0xff);
 return;
}

/* @@ 0xFFF00DB4 sub_FFF00DB4 | 14B | ghidra | callers(0):  */
void sub_FFF00DB4(uint param_1)
{
 sub_FFF0143F((int *)&DAT_000134b0,param_1 & 0xff);
 return;
}

/* @@ 0xFFF00DC2 sub_FFF00DC2 | 10B | ghidra | callers(0):  */
void sub_FFF00DC2(void)
{
 sub_FFF014A6((int *)&DAT_000134a8);
 return;
}

/* @@ 0xFFF00DCC sub_FFF00DCC | 56B | ghidra | callers(0):  */
void sub_FFF00DCC(byte param_1)
{
 uint uVar1;
 uVar1 = (uint)param_1;
 if (((&DAT_000135b0)[uVar1] & 2) == 0) {
  sub_FFF01121(uVar1 - 1 & 0xff);
  return;
 }
 sub_FFF0093C(param_1,2);
 *(undefined4 *)(&DAT_0001347c)[uVar1 - 1] = 0;
 return;
}

/* @@ 0xFFF00E04 sub_FFF00E04 | 195B | ghidra | callers(0):  */
void sub_FFF00E04(uint *param_1)
{
 undefined4 *puVar1;
 uint uVar2;
 uint uVar3;
 undefined4 uVar4;
 undefined4 uVar5;
 uVar2 = (uint)DAT_000135b0;
 (&DAT_0001347c)[uVar2 - 1] = param_1;
 (&DAT_000135b0)[uVar2] = 1;
 uVar2 = *param_1;
 puVar1 = (undefined4 *)param_1[1];
 uVar3 = sub_FFF01152((int *)&DAT_000134c4,uVar2 & 0xff);
 uVar2 = uVar2 - 1 & 0xff;
 if (uVar3 == 0xff) {
  if (((&DAT_00013605)[uVar2] == '\0') || ((char)(&DAT_00013606)[uVar2] < '\x01')) {
   sub_FFF00865((uint)DAT_000135b0,0x40);
   sub_FFF008E1((int *)&DAT_000134cc,DAT_000135b0 - 1);
  }
  else {
   uVar5 = sub_FFF011E1(uVar2);
   *puVar1 = uVar5;
   *param_1 = 0;
  }
 }
 else {
  uVar5 = *(undefined4 *)((&DAT_0001347c)[uVar3] + 4);
  if ((&DAT_00013605)[uVar2] != '\0') {
   uVar4 = sub_FFF011E1(uVar2);
   sub_FFF0119F(uVar2,uVar5);
   uVar5 = uVar4;
  }
  *puVar1 = uVar5;
  *param_1 = 0;
  sub_FFF0093C((char)uVar3 + 1,0x40);
  *(undefined4 *)(&DAT_0001347c)[uVar3] = 0;
 }
 sub_FFF009CB();
 return;
}

/* @@ 0xFFF00EC7 sub_FFF00EC7 | 48B | ghidra | callers(0):  */
void sub_FFF00EC7(undefined4 param_1)
{
 uint uVar1;
 uVar1 = (uint)DAT_000135b0;
 (&DAT_0001347c)[uVar1 - 1] = param_1;
 (&DAT_000135b0)[uVar1] = 1;
 sub_FFF014A6((int *)&DAT_000134a8);
 sub_FFF009CB();
 return;
}

/* @@ 0xFFF00EF7 sub_FFF00EF7 | 46B | ghidra | callers(0):  */
void sub_FFF00EF7(undefined4 *param_1)
{
 uint uVar1;
 uVar1 = (uint)DAT_000135b0;
 (&DAT_0001347c)[uVar1 - 1] = param_1;
 (&DAT_000135b0)[uVar1] = 1;
 sub_FFF014CA((byte)*param_1);
 sub_FFF009CB();
 return;
}

/* @@ 0xFFF00F25 sub_FFF00F25 | 14B | ghidra | callers(0):  */
void sub_FFF00F25(uint param_1)
{
 sub_FFF0143F((int *)&DAT_000134b8,param_1 & 0xff);
 return;
}

/* @@ 0xFFF00F33 sub_FFF00F33 | 69B | ghidra | callers(0):  */
void sub_FFF00F33(int *param_1)
{
 uint uVar1;
 uVar1 = (uint)DAT_000135b0;
 (&DAT_0001347c)[uVar1 - 1] = param_1;
 (&DAT_000135b0)[uVar1] = 1;
 uVar1 = *param_1 - 1U & 0xff;
 (&DAT_00013614)[uVar1] = (&DAT_00013614)[uVar1] | (ushort)param_1[1];
 sub_FFF012C8(uVar1);
 sub_FFF009CB();
 return;
}

/* @@ 0xFFF00F78 sub_FFF00F78 | 72B | ghidra | callers(0):  */
void sub_FFF00F78(int *param_1)
{
 uint uVar1;
 int iVar2;
 uVar1 = (uint)DAT_000135b0;
 (&DAT_0001347c)[uVar1 - 1] = param_1;
 (&DAT_000135b0)[uVar1] = 1;
 uVar1 = *param_1 - 1U & 0xff;
 iVar2 = sub_FFF014EC(uVar1);
 if (iVar2 != 0) {
  (&DAT_000135df)[uVar1] = (&DAT_000135df)[uVar1] + '\x01';
 }
 sub_FFF009CB();
 return;
}

/* @@ 0xFFF00FC0 sub_FFF00FC0 | 144B | ghidra | callers(0):  */
void sub_FFF00FC0(uint *param_1)
{
 uint uVar1;
 uint uVar2;
 uint uVar3;
 uVar2 = (uint)DAT_000135b0;
 (&DAT_0001347c)[uVar2 - 1] = param_1;
 (&DAT_000135b0)[uVar2] = 1;
 uVar2 = *param_1;
 uVar1 = param_1[1];
 uVar3 = sub_FFF01152((int *)&DAT_000134cc,uVar2 & 0xff);
 if (uVar3 == 0xff) {
  uVar2 = uVar2 - 1 & 0xff;
  if (((&DAT_00013605)[uVar2] == '\0') ||
   ((char)(&DAT_00013605)[uVar2] <= (char)(&DAT_00013606)[uVar2])) {
   sub_FFF00865((uint)DAT_000135b0,0x40);
   sub_FFF0124A(uVar2);
   return;
  }
  sub_FFF0119F(uVar2,uVar1);
 }
 else {
  sub_FFF01224((char)uVar3 + 1,uVar1);
 }
 *param_1 = 0;
 sub_FFF009CB();
 return;
}

/* @@ 0xFFF01050 sub_FFF01050 | 46B | ghidra | callers(0):  */
void sub_FFF01050(uint *param_1)
{
 uint uVar1;
 uVar1 = (uint)DAT_000135b0;
 (&DAT_0001347c)[uVar1 - 1] = param_1;
 (&DAT_000135b0)[uVar1] = 1;
 sub_FFF01612(*param_1 & 0xff);
 sub_FFF009CB();
 return;
}

/* @@ 0xFFF0107E sub_FFF0107E | 92B | ghidra | callers(0):  */
void sub_FFF0107E(uint *param_1)
{
 uint uVar1;
 uint uVar2;
 uint uVar3;
 (&DAT_0001347c)[DAT_000135b0 - 1] = param_1;
 uVar1 = *param_1 - 1 & 0xff;
 uVar2 = param_1[1] & 0xffff;
 uVar3 = (ushort)(&DAT_00013614)[uVar1] & uVar2;
 if (((&DAT_000135d3)[uVar1] & 4) == 0) {
  if (uVar3 != uVar2) goto LAB_fff010c9;
 }
 else if (uVar3 == 0) goto LAB_fff010c9;
 sub_FFF01395(uVar1,(ushort)param_1[1],param_1);
LAB_fff010c9:
 sub_FFF00865((uint)DAT_000135b0,0x10);
 sub_FFF013C1(uVar1);
 return;
}

/* @@ 0xFFF010DA sub_FFF010DA | 71B | ghidra | callers(0):  */
void sub_FFF010DA(int *param_1)
{
 uint uVar1;
 uint uVar2;
 uVar2 = (uint)DAT_000135b0;
 (&DAT_0001347c)[uVar2 - 1] = param_1;
 uVar1 = *param_1 - 1U & 0xff;
 if ((&DAT_000135df)[uVar1] == '\0') {
  sub_FFF00865(uVar2,0x20);
  sub_FFF01586(uVar1);
  return;
 }
 sub_FFF0156D(uVar1,param_1);
 return;
}

/* @@ 0xFFF01121 sub_FFF01121 | 21B | ghidra | callers(2): sub_FFF0097A, sub_FFF00DCC */
void sub_FFF01121(uint param_1)
{
 char cVar1;
 cVar1 = (&DAT_000135c8)[param_1 & 0xff];
 if (cVar1 != -1) {
  (&DAT_000135c8)[param_1 & 0xff] = cVar1 + '\x01';
 }
 return;
}

/* @@ 0xFFF01136 sub_FFF01136 | 28B | ghidra | callers(1): sub_FFF008A2 */
undefined4 sub_FFF01136(uint param_1)
{
 char cVar1;
 undefined4 uVar2;
 cVar1 = (&DAT_000135c8)[param_1 & 0xff];
 uVar2 = 0;
 if (cVar1 != '\0') {
  (&DAT_000135c8)[param_1 & 0xff] = cVar1 + -1;
  uVar2 = 0xffffffff;
 }
 return uVar2;
}

/* @@ 0xFFF01152 sub_FFF01152 | 77B | ghidra | callers(2): sub_FFF00E04, sub_FFF00FC0 */
uint sub_FFF01152(int *param_1,uint param_2)
{
 byte bVar2;
 uint uVar1;
 uint uVar3;
 uint uVar4;
 bVar2 = sub_FFF00A10((int)param_1);
 uVar1 = (uint)bVar2;
 if (uVar1 != 0xff) {
  uVar4 = 0xff;
  do {
   uVar3 = uVar1;
   if ((*(uint *)(&DAT_0001347c)[uVar3] & 0xff) == (param_2 & 0xff)) {
    sub_FFF01673(param_1,uVar3,(byte)uVar4);
    return uVar3;
   }
   bVar2 = sub_FFF016DC(param_1,(byte)uVar3);
   uVar1 = (uint)bVar2;
   uVar4 = uVar3;
  } while (uVar1 != 0xff);
 }
 return uVar1;
}

/* @@ 0xFFF0119F sub_FFF0119F | 66B | ghidra | callers(2): sub_FFF00E04, sub_FFF00FC0 */
void sub_FFF0119F(uint param_1,undefined4 param_2)
{
 uint uVar1;
 char cVar2;
 int iVar3;
 char *pcVar4;
 uVar1 = param_1 & 0xff;
 pcVar4 = &DAT_00013607 + uVar1;
 iVar3 = (&DAT_000134c0)[uVar1];
 cVar2 = *pcVar4;
 *pcVar4 = cVar2 + '\x01';
 *(undefined4 *)(iVar3 + cVar2 * 4) = param_2;
 (&DAT_00013606)[uVar1] = (&DAT_00013606)[uVar1] + '\x01';
 if ((char)(&DAT_00013605)[uVar1] <= *pcVar4) {
  *pcVar4 = '\0';
 }
 return;
}

/* @@ 0xFFF011E1 sub_FFF011E1 | 67B | ghidra | callers(1): sub_FFF00E04 */
undefined4 sub_FFF011E1(uint param_1)
{
 uint uVar1;
 char cVar2;
 undefined4 uVar3;
 int iVar4;
 char cVar5;
 char *pcVar6;
 uVar1 = param_1 & 0xff;
 pcVar6 = &DAT_00013608 + uVar1;
 cVar2 = *pcVar6;
 iVar4 = (&DAT_000134c0)[uVar1];
 cVar5 = cVar2 + '\x01';
 *pcVar6 = cVar5;
 uVar3 = *(undefined4 *)(iVar4 + cVar2 * 4);
 (&DAT_00013606)[uVar1] = (&DAT_00013606)[uVar1] + -1;
 if ((char)(&DAT_00013605)[uVar1] <= cVar5) {
  *pcVar6 = '\0';
 }
 return uVar3;
}

/* @@ 0xFFF01224 sub_FFF01224 | 38B | ghidra | callers(1): sub_FFF00FC0 */
void sub_FFF01224(byte param_1,undefined4 param_2)
{
 **(undefined4 **)((&DAT_0001347c)[param_1 - 1] + 4) = param_2;
 sub_FFF0093C(param_1,0x40);
 *(undefined4 *)(&DAT_0001347c)[param_1 - 1] = 0;
 return;
}

/* @@ 0xFFF0124A sub_FFF0124A | 126B | ghidra | callers(1): sub_FFF00FC0 */
void sub_FFF0124A(uint param_1)
{
 byte bVar2;
 uint uVar1;
 uint uVar3;
 uint uVar4;
 char cVar5;
 uint uVar6;
 cVar5 = DAT_000135b0 + -1;
 if ((((&DAT_00013604)[param_1 & 0xff] & 1) != 0) && (DAT_000135b0 == '\0')) {
  bVar2 = sub_FFF00A10(0x134c4);
  uVar1 = (uint)bVar2;
  if (uVar1 != 0xff) {
   uVar4 = 0xff;
   uVar3 = uVar1;
   uVar6 = uVar1;
   do {
    if (uVar3 < 0xff) {
     bVar2 = sub_FFF016DC((int *)&DAT_000134c4,(byte)uVar6);
     uVar1 = (uint)bVar2;
     uVar3 = uVar1;
     uVar4 = uVar6;
     uVar6 = uVar1;
    }
   } while ((uVar1 != 0xff) && (uVar3 < 0xff));
   sub_FFF016B8((int *)&DAT_000134c4,0xff,uVar4,(char)uVar6);
   goto LAB_fff012c0;
  }
 }
 sub_FFF008E1((int *)&DAT_000134c4,cVar5);
LAB_fff012c0:
 sub_FFF009CB();
 return;
}

/* @@ 0xFFF012C8 sub_FFF012C8 | 205B | ghidra | callers(1): sub_FFF00F33 */
void sub_FFF012C8(uint param_1)
{
 uint uVar1;
 bool bVar2;
 byte bVar3;
 uint uVar4;
 uint uVar5;
 ushort *puVar6;
 uint uVar7;
 uVar1 = param_1 & 0xff;
 bVar3 = sub_FFF00A10(0x134b0);
 if (bVar3 != 0xff) {
  uVar7 = 0xff;
  uVar4 = (uint)bVar3;
  do {
   bVar2 = false;
   if ((*(int *)(&DAT_0001347c)[uVar4] - 1U & 0xff) == uVar1) {
    puVar6 = &DAT_00013614 + uVar1;
    uVar5 = *(uint *)((&DAT_0001347c)[uVar4] + 4) & 0xffff;
    if (((&DAT_000135d3)[uVar1] & 4) == 0) {
     if ((*puVar6 & uVar5) == uVar5) {
LAB_fff0132c:
      bVar2 = true;
     }
    }
    else if ((*puVar6 & uVar5) != 0) goto LAB_fff0132c;
    if (bVar2) {
     sub_FFF0093C((char)uVar4 + 1,0x10);
     *(uint *)(&DAT_0001347c)[uVar4] = *puVar6 & uVar5;
     sub_FFF01673((int *)&DAT_000134b0,uVar4,(byte)uVar7);
     if (((&DAT_000135d3)[uVar1] & 2) == 0) {
      if (uVar7 == 0xff) {
       bVar3 = sub_FFF00A10(0x134b0);
      }
      else {
       bVar3 = sub_FFF016DC((int *)&DAT_000134b0,(byte)uVar7);
      }
      uVar4 = (uint)bVar3;
     }
     else {
      *puVar6 = 0;
      uVar4 = 0xff;
     }
    }
   }
   uVar5 = uVar4;
   if (!bVar2) {
    bVar3 = sub_FFF016DC((int *)&DAT_000134b0,(byte)uVar4);
    uVar5 = (uint)bVar3;
    uVar7 = uVar4;
   }
   uVar4 = uVar5;
  } while (uVar5 != 0xff);
 }
 return;
}

/* @@ 0xFFF01395 sub_FFF01395 | 44B | ghidra | callers(1): sub_FFF0107E */
void sub_FFF01395(uint param_1,ushort param_2,uint *param_3)
{
 *param_3 = (uint)((&DAT_00013614)[param_1 & 0xff] & param_2);
 if (((&DAT_000135d3)[param_1 & 0xff] & 2) != 0) {
  (&DAT_00013614)[param_1 & 0xff] = 0;
 }
 sub_FFF00602(param_3);
 return;
}

/* @@ 0xFFF013C1 sub_FFF013C1 | 126B | ghidra | callers(1): sub_FFF0107E */
void sub_FFF013C1(uint param_1)
{
 byte bVar2;
 uint uVar1;
 uint uVar3;
 uint uVar4;
 char cVar5;
 uint uVar6;
 cVar5 = DAT_000135b0 + -1;
 if ((((&DAT_000135d3)[param_1 & 0xff] & 1) != 0) && (DAT_000135b0 == '\0')) {
  bVar2 = sub_FFF00A10(0x134b0);
  uVar1 = (uint)bVar2;
  if (uVar1 != 0xff) {
   uVar4 = 0xff;
   uVar3 = uVar1;
   uVar6 = uVar1;
   do {
    if (uVar3 < 0xff) {
     bVar2 = sub_FFF016DC((int *)&DAT_000134b0,(byte)uVar6);
     uVar1 = (uint)bVar2;
     uVar3 = uVar1;
     uVar4 = uVar6;
     uVar6 = uVar1;
    }
   } while ((uVar1 != 0xff) && (uVar3 < 0xff));
   sub_FFF016B8((int *)&DAT_000134b0,0xff,uVar4,(char)uVar6);
   goto LAB_fff01437;
  }
 }
 sub_FFF008E1((int *)&DAT_000134b0,cVar5);
LAB_fff01437:
 sub_FFF009CB();
 return;
}

/* @@ 0xFFF0143F sub_FFF0143F | 103B | ghidra | callers(4): sub_FFF00D96, sub_FFF00DB4, sub_FFF00F25, sub_FFF01612 */
void sub_FFF0143F(int *param_1,uint param_2)
{
 uint uVar1;
 int iVar2;
 byte bVar3;
 uint uVar4;
 uint uVar5;
 uVar5 = (uint)*(byte *)(param_1 + 1);
 uVar1 = param_2 & 0xff;
 if (uVar5 != 0xff) {
  iVar2 = *param_1;
  bVar3 = *(byte *)(iVar2 + uVar5);
  if (uVar5 == uVar1) {
   *(byte *)(param_1 + 1) = bVar3;
   if (*(char *)(param_1 + 1) == -1) {
    *(undefined1 *)((int)param_1 + 5) = 0xff;
   }
   *(undefined1 *)(*param_1 + uVar1) = 0xff;
   return;
  }
  uVar5 = (uint)*(byte *)(param_1 + 1);
  while ((uVar4 = (uint)bVar3, uVar4 != 0xff && (uVar1 != uVar4))) {
   uVar5 = uVar4;
   bVar3 = *(byte *)(uVar4 + iVar2);
  }
  if (uVar4 != 0xff) {
   *(undefined1 *)(iVar2 + uVar5) = *(undefined1 *)(iVar2 + uVar4);
   *(undefined1 *)(*param_1 + uVar4) = 0xff;
   if (*(char *)(*param_1 + uVar5) == -1) {
    *(char *)((int)param_1 + 5) = (char)uVar5;
   }
  }
 }
 return;
}

/* @@ 0xFFF014A6 sub_FFF014A6 | 36B | ghidra | callers(2): sub_FFF00DC2, sub_FFF00EC7 */
void sub_FFF014A6(int *param_1)
{
 byte bVar1;
 uint uVar2;
 bVar1 = *(byte *)(param_1 + 1);
 uVar2 = (uint)bVar1;
 if ((uVar2 != 0xff) && (uVar2 != *(byte *)((int)param_1 + 5))) {
  *(undefined1 *)(param_1 + 1) = *(undefined1 *)(*param_1 + uVar2);
  *(undefined1 *)(*param_1 + uVar2) = 0xff;
  *(byte *)(*param_1 + (uint)*(byte *)((int)param_1 + 5)) = bVar1;
  *(byte *)((int)param_1 + 5) = bVar1;
 }
 return;
}

/* @@ 0xFFF014CA sub_FFF014CA | 34B | ghidra | callers(1): sub_FFF00EF7 */
void sub_FFF014CA(byte param_1)
{
 byte bVar1;
 bVar1 = (&DAT_000135b0)[param_1];
 if (((bVar1 & 4) == 0) || ((&DAT_000135b0)[param_1] = bVar1 & 0xfb, (bVar1 & 0xfb) != 0)) {
  return;
 }
 sub_FFF008F4(param_1);
 return;
}

/* @@ 0xFFF014EC sub_FFF014EC | 129B | ghidra | callers(1): sub_FFF00F78 */
undefined4 sub_FFF014EC(uint param_1)
{
 uint uVar1;
 byte bVar3;
 uint uVar2;
 uint uVar4;
 uint uVar5;
 uint uVar6;
 undefined4 uVar7;
 uint uVar8;
 bVar3 = sub_FFF00A10(0x134b8);
 uVar2 = (uint)bVar3;
 uVar7 = 0xffffffff;
 if (uVar2 != 0xff) {
  uVar6 = 0xff;
  uVar4 = uVar2;
  uVar8 = uVar2;
  do {
   uVar1 = *(int *)(&DAT_0001347c)[uVar2] - 1U & 0xff;
   if ((param_1 & 0xff) == uVar1) {
    sub_FFF0093C((byte)uVar4 + 1,0x20);
    *(undefined4 *)(&DAT_0001347c)[uVar4] = 0;
    sub_FFF01673((int *)&DAT_000134b8,uVar4,(byte)uVar6);
    uVar7 = 0;
    uVar5 = uVar4;
   }
   else {
    bVar3 = sub_FFF016DC((int *)&DAT_000134b8,(byte)uVar4);
    uVar2 = (uint)bVar3;
    uVar5 = uVar2;
    uVar6 = uVar4;
    uVar8 = uVar2;
   }
  } while ((uVar8 != 0xff) && (uVar4 = uVar5, (param_1 & 0xff) != uVar1));
 }
 return uVar7;
}

/* @@ 0xFFF0156D sub_FFF0156D | 25B | ghidra | callers(1): sub_FFF010DA */
void sub_FFF0156D(uint param_1,undefined4 *param_2)
{
 (&DAT_000135df)[param_1 & 0xff] = (&DAT_000135df)[param_1 & 0xff] + -1;
 *param_2 = 0;
 sub_FFF00602(param_2);
 return;
}

/* @@ 0xFFF01586 sub_FFF01586 | 140B | ghidra | callers(1): sub_FFF010DA */
void sub_FFF01586(uint param_1)
{
 byte bVar2;
 uint uVar1;
 char cVar3;
 uint uVar4;
 uint uVar5;
 uint uVar6;
 if ((((&DAT_000135ec)[param_1 & 0xff] & 1) == 0) || (DAT_000135b0 != '\0')) {
  cVar3 = DAT_000135b0 + -1;
 }
 else {
  cVar3 = -1;
  bVar2 = sub_FFF00A10(0x134b8);
  uVar1 = (uint)bVar2;
  if (uVar1 != 0xff) {
   uVar5 = 0xff;
   uVar4 = uVar1;
   uVar6 = uVar1;
   do {
    if (uVar4 < 0xff) {
     bVar2 = sub_FFF016DC((int *)&DAT_000134b8,(byte)uVar6);
     uVar1 = (uint)bVar2;
     uVar4 = uVar1;
     uVar5 = uVar6;
     uVar6 = uVar1;
    }
   } while ((uVar1 != 0xff) && (uVar4 < 0xff));
   sub_FFF016B8((int *)&DAT_000134b8,0xff,uVar5,(char)uVar6);
   goto LAB_fff0160a;
  }
 }
 sub_FFF008E1((int *)&DAT_000134b8,cVar3);
LAB_fff0160a:
 sub_FFF009CB();
 return;
}

/* @@ 0xFFF01612 sub_FFF01612 | 97B | ghidra | callers(1): sub_FFF01050 */
void sub_FFF01612(uint param_1)
{
 uint uVar1;
 byte bVar2;
 uVar1 = param_1 & 0xff;
 if (uVar1 == 0) {
  bRam200135bb = bRam200135bb & 0x7f;
 }
 else {
  sub_FFF0143F((int *)&DAT_000134a8,uVar1 - 1 & 0xff);
 }
 bVar2 = (&DAT_000135b0)[uVar1];
 if ((bVar2 & 1) != 0) {
  bVar2 = bVar2 & 0xfe;
  (&DAT_000135b0)[uVar1] = bVar2;
 }
 (&DAT_000135b0)[uVar1] = bVar2 | 4;
 return;
}

/* @@ 0xFFF01673 sub_FFF01673 | 69B | ghidra | callers(3): sub_FFF01152, sub_FFF012C8, sub_FFF014EC */
void sub_FFF01673(int *param_1,uint param_2,byte param_3)
{
 uint uVar1;
 uint uVar2;
 undefined1 uVar3;
 int iVar4;
 uVar1 = (uint)param_3;
 uVar2 = param_2 & 0xff;
 uVar3 = *(undefined1 *)(*param_1 + uVar2);
 if (uVar1 == 0xff) {
  *(undefined1 *)(param_1 + 1) = uVar3;
  iVar4 = *param_1;
  if (*(char *)(iVar4 + uVar2) != -1) goto LAB_fff016b0;
  *(undefined1 *)((int)param_1 + 5) = 0xff;
 }
 else {
  *(undefined1 *)(*param_1 + uVar1) = uVar3;
  iVar4 = *param_1;
  if (*(char *)(uVar1 + iVar4) != -1) goto LAB_fff016b0;
  *(byte *)((int)param_1 + 5) = param_3;
 }
 iVar4 = *param_1;
LAB_fff016b0:
 *(undefined1 *)(iVar4 + uVar2) = 0xff;
 return;
}

/* @@ 0xFFF016B8 sub_FFF016B8 | 36B | ghidra | callers(3): sub_FFF0124A, sub_FFF013C1, sub_FFF01586 */
void sub_FFF016B8(int *param_1,byte param_2,uint param_3,char param_4)
{
 if ((param_3 & 0xff) == 0xff) {
  *(byte *)(param_1 + 1) = param_2;
 }
 else {
  *(byte *)(*param_1 + (param_3 & 0xff)) = param_2;
 }
 *(char *)(*param_1 + (uint)param_2) = param_4;
 if (param_4 == -1) {
  *(byte *)((int)param_1 + 5) = param_2;
 }
 return;
}

/* @@ 0xFFF016DC sub_FFF016DC | 9B | ghidra | callers(6): sub_FFF01152, sub_FFF0124A, sub_FFF012C8, sub_FFF013C1, sub_FFF014EC */
undefined1 sub_FFF016DC(int *param_1,byte param_2)
{
 return *(undefined1 *)(*param_1 + (uint)param_2);
}

/* @@ 0xFFF01790 boot_isr_tramp_145 | 64B | ghidra | callers(1): ? */
/* WARNING: This function may have set the stack pointer */
undefined4
boot_isr_tramp_145(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)
{
 undefined4 uVar1;
 undefined4 uStack_48;
 undefined4 uStack_44;
 undefined4 uStack_40;
 undefined4 uStack_3c;
 DAT_000137b4 = &uStack_48;
 DAT_000137b0 = 0xfff017b4;
 uStack_48 = param_1;
 uStack_44 = param_2;
 uStack_40 = param_3;
 uStack_3c = param_4;
 uVar1 = sub_FFF00816((int)&uStack_48);
 DAT_000137b0 = 0xfff017be;
 sub_FFF35D55((short)uVar1);
 return *(undefined4 *)((int)DAT_000137b4 + 4);
}

/* @@ 0xFFF017D0 sub_FFF017D0 | 1B | ghidra | callers(1): app_reset */
void sub_FFF017D0(void)
{
 return;
}

/* @@ 0xFFF017D1 sub_FFF017D1 | 1036B | ghidra | callers(1): sub_FFF13837 */
void sub_FFF017D1(uint param_1)
{
 uint uVar1;
 uint uVar2;
 byte bVar3;
 byte bVar4;
 bVar3 = DAT_0008c028;
 uVar1 = param_1 << 1;
 uVar2 = param_1 >> 0x1f | uVar1;
 if ((bool)((byte)uVar2 & 1)) {
  bVar3 = bVar3 | 2;
 }
 else {
  bVar3 = bVar3 & 0xfd;
 }
 bVar4 = bVar3 & 0xfe;
 DAT_0008c028 = bVar4;
 DAT_0008c028 = bVar4 | 1;
 uVar2 = (param_1 & 0x7fffffff) >> 0x1e | uVar2 << 1;
 if ((bool)((byte)uVar2 & 1)) {
  bVar3 = bVar4 | 3;
 }
 else {
  bVar3 = bVar3 & 0xfc;
 }
 bVar4 = bVar3 & 0xfe;
 DAT_0008c028 = bVar4;
 DAT_0008c028 = bVar4 | 1;
 uVar2 = (uVar1 & 0x7fffffff) >> 0x1e | uVar2 << 1;
 if ((bool)((byte)uVar2 & 1)) {
  bVar3 = bVar4 | 3;
 }
 else {
  bVar3 = bVar3 & 0xfc;
 }
 bVar4 = bVar3 & 0xfe;
 DAT_0008c028 = bVar4;
 DAT_0008c028 = bVar4 | 1;
 uVar2 = (uVar1 & 0x3fffffff) >> 0x1d | uVar2 << 1;
 if ((bool)((byte)uVar2 & 1)) {
  bVar3 = bVar4 | 3;
 }
 else {
  bVar3 = bVar3 & 0xfc;
 }
 bVar4 = bVar3 & 0xfe;
 DAT_0008c028 = bVar4;
 DAT_0008c028 = bVar4 | 1;
 uVar2 = (uVar1 & 0x1fffffff) >> 0x1c | uVar2 << 1;
 if ((bool)((byte)uVar2 & 1)) {
  bVar3 = bVar4 | 3;
 }
 else {
  bVar3 = bVar3 & 0xfc;
 }
 bVar4 = bVar3 & 0xfe;
 DAT_0008c028 = bVar4;
 DAT_0008c028 = bVar4 | 1;
 uVar2 = (uVar1 & 0xfffffff) >> 0x1b | uVar2 << 1;
 if ((bool)((byte)uVar2 & 1)) {
  bVar3 = bVar4 | 3;
 }
 else {
  bVar3 = bVar3 & 0xfc;
 }
 bVar4 = bVar3 & 0xfe;
 DAT_0008c028 = bVar4;
 DAT_0008c028 = bVar4 | 1;
 uVar2 = (uVar1 & 0x7ffffff) >> 0x1a | uVar2 << 1;
 if ((bool)((byte)uVar2 & 1)) {
  bVar3 = bVar4 | 3;
 }
 else {
  bVar3 = bVar3 & 0xfc;
 }
 bVar4 = bVar3 & 0xfe;
 DAT_0008c028 = bVar4;
 DAT_0008c028 = bVar4 | 1;
 uVar2 = (uVar1 & 0x3ffffff) >> 0x19 | uVar2 << 1;
 if ((bool)((byte)uVar2 & 1)) {
  bVar3 = bVar4 | 3;
 }
 else {
  bVar3 = bVar3 & 0xfc;
 }
 bVar4 = bVar3 & 0xfe;
 DAT_0008c028 = bVar4;
 DAT_0008c028 = bVar4 | 1;
 uVar2 = (uVar1 & 0x1ffffff) >> 0x18 | uVar2 << 1;
 if ((bool)((byte)uVar2 & 1)) {
  bVar3 = bVar4 | 3;
 }
 else {
  bVar3 = bVar3 & 0xfc;
 }
 bVar4 = bVar3 & 0xfe;
 DAT_0008c028 = bVar4;
 DAT_0008c028 = bVar4 | 1;
 uVar2 = (uVar1 & 0xffffff) >> 0x17 | uVar2 << 1;
 if ((bool)((byte)uVar2 & 1)) {
  bVar3 = bVar4 | 3;
 }
 else {
  bVar3 = bVar3 & 0xfc;
 }
 bVar4 = bVar3 & 0xfe;
 DAT_0008c028 = bVar4;
 DAT_0008c028 = bVar4 | 1;
 uVar2 = (uVar1 & 0x7fffff) >> 0x16 | uVar2 << 1;
 if ((bool)((byte)uVar2 & 1)) {
  bVar3 = bVar4 | 3;
 }
 else {
  bVar3 = bVar3 & 0xfc;
 }
 bVar4 = bVar3 & 0xfe;
 DAT_0008c028 = bVar4;
 DAT_0008c028 = bVar4 | 1;
 uVar2 = (uVar1 & 0x3fffff) >> 0x15 | uVar2 << 1;
 if ((bool)((byte)uVar2 & 1)) {
  bVar3 = bVar4 | 3;
 }
 else {
  bVar3 = bVar3 & 0xfc;
 }
 bVar4 = bVar3 & 0xfe;
 DAT_0008c028 = bVar4;
 DAT_0008c028 = bVar4 | 1;
 uVar2 = (uVar1 & 0x1fffff) >> 0x14 | uVar2 << 1;
 if ((bool)((byte)uVar2 & 1)) {
  bVar3 = bVar4 | 3;
 }
 else {
  bVar3 = bVar3 & 0xfc;
 }
 bVar4 = bVar3 & 0xfe;
 DAT_0008c028 = bVar4;
 DAT_0008c028 = bVar4 | 1;
 uVar2 = (uVar1 & 0xfffff) >> 0x13 | uVar2 << 1;
 if ((bool)((byte)uVar2 & 1)) {
  bVar3 = bVar4 | 3;
 }
 else {
  bVar3 = bVar3 & 0xfc;
 }
 bVar4 = bVar3 & 0xfe;
 DAT_0008c028 = bVar4;
 DAT_0008c028 = bVar4 | 1;
 uVar2 = (uVar1 & 0x7ffff) >> 0x12 | uVar2 << 1;
 if ((bool)((byte)uVar2 & 1)) {
  bVar3 = bVar4 | 3;
 }
 else {
  bVar3 = bVar3 & 0xfc;
 }
 bVar4 = bVar3 & 0xfe;
 DAT_0008c028 = bVar4;
 DAT_0008c028 = bVar4 | 1;
 uVar2 = (uVar1 & 0x3ffff) >> 0x11 | uVar2 << 1;
 if ((bool)((byte)uVar2 & 1)) {
  bVar3 = bVar4 | 3;
 }
 else {
  bVar3 = bVar3 & 0xfc;
 }
 bVar4 = bVar3 & 0xfe;
 DAT_0008c028 = bVar4;
 DAT_0008c028 = bVar4 | 1;
 uVar2 = (uVar1 & 0x1ffff) >> 0x10 | uVar2 << 1;
 if ((bool)((byte)uVar2 & 1)) {
  bVar3 = bVar4 | 3;
 }
 else {
  bVar3 = bVar3 & 0xfc;
 }
 bVar4 = bVar3 & 0xfe;
 DAT_0008c028 = bVar4;
 DAT_0008c028 = bVar4 | 1;
 uVar2 = (uVar1 & 0xffff) >> 0xf | uVar2 << 1;
 if ((bool)((byte)uVar2 & 1)) {
  bVar3 = bVar4 | 3;
 }
 else {
  bVar3 = bVar3 & 0xfc;
 }
 bVar4 = bVar3 & 0xfe;
 DAT_0008c028 = bVar4;
 DAT_0008c028 = bVar4 | 1;
 uVar2 = (uVar1 & 0x7fff) >> 0xe | uVar2 << 1;
 if ((bool)((byte)uVar2 & 1)) {
  bVar3 = bVar4 | 3;
 }
 else {
  bVar3 = bVar3 & 0xfc;
 }
 bVar4 = bVar3 & 0xfe;
 DAT_0008c028 = bVar4;
 DAT_0008c028 = bVar4 | 1;
 uVar2 = (uVar1 & 0x3fff) >> 0xd | uVar2 << 1;
 if ((bool)((byte)uVar2 & 1)) {
  bVar3 = bVar4 | 3;
 }
 else {
  bVar3 = bVar3 & 0xfc;
 }
 bVar4 = bVar3 & 0xfe;
 DAT_0008c028 = bVar4;
 DAT_0008c028 = bVar4 | 1;
 uVar2 = (uVar1 & 0x1fff) >> 0xc | uVar2 << 1;
 if ((bool)((byte)uVar2 & 1)) {
  bVar3 = bVar4 | 3;
 }
 else {
  bVar3 = bVar3 & 0xfc;
 }
 bVar4 = bVar3 & 0xfe;
 DAT_0008c028 = bVar4;
 DAT_0008c028 = bVar4 | 1;
 uVar2 = (uVar1 & 0xfff) >> 0xb | uVar2 << 1;
 if ((bool)((byte)uVar2 & 1)) {
  bVar3 = bVar4 | 3;
 }
 else {
  bVar3 = bVar3 & 0xfc;
 }
 bVar4 = bVar3 & 0xfe;
 DAT_0008c028 = bVar4;
 DAT_0008c028 = bVar4 | 1;
 uVar2 = (uVar1 & 0x7ff) >> 10 | uVar2 << 1;
 if ((bool)((byte)uVar2 & 1)) {
  bVar3 = bVar4 | 3;
 }
 else {
  bVar3 = bVar3 & 0xfc;
 }
 bVar4 = bVar3 & 0xfe;
 DAT_0008c028 = bVar4;
 DAT_0008c028 = bVar4 | 1;
 uVar2 = (uVar1 & 0x3ff) >> 9 | uVar2 << 1;
 if ((bool)((byte)uVar2 & 1)) {
  bVar3 = bVar4 | 3;
 }
 else {
  bVar3 = bVar3 & 0xfc;
 }
 bVar4 = bVar3 & 0xfe;
 DAT_0008c028 = bVar4;
 DAT_0008c028 = bVar4 | 1;
 uVar2 = (uVar1 & 0x1ff) >> 8 | uVar2 << 1;
 if ((bool)((byte)uVar2 & 1)) {
  bVar3 = bVar4 | 3;
 }
 else {
  bVar3 = bVar3 & 0xfc;
 }
 bVar4 = bVar3 & 0xfe;
 DAT_0008c028 = bVar4;
 DAT_0008c028 = bVar4 | 1;
 uVar2 = (uVar1 & 0xff) >> 7 | uVar2 << 1;
 if ((bool)((byte)uVar2 & 1)) {
  bVar3 = bVar4 | 3;
 }
 else {
  bVar3 = bVar3 & 0xfc;
 }
 bVar4 = bVar3 & 0xfe;
 DAT_0008c028 = bVar4;
 DAT_0008c028 = bVar4 | 1;
 uVar2 = (uVar1 & 0x7f) >> 6 | uVar2 << 1;
 if ((bool)((byte)uVar2 & 1)) {
  bVar3 = bVar4 | 3;
 }
 else {
  bVar3 = bVar3 & 0xfc;
 }
 bVar4 = bVar3 & 0xfe;
 DAT_0008c028 = bVar4;
 DAT_0008c028 = bVar4 | 1;
 uVar2 = (uVar1 & 0x3f) >> 5 | uVar2 << 1;
 if ((bool)((byte)uVar2 & 1)) {
  bVar3 = bVar4 | 3;
 }
 else {
  bVar3 = bVar3 & 0xfc;
 }
 bVar4 = bVar3 & 0xfe;
 DAT_0008c028 = bVar4;
 DAT_0008c028 = bVar4 | 1;
 uVar2 = (uVar1 & 0x1f) >> 4 | uVar2 << 1;
 if ((bool)((byte)uVar2 & 1)) {
  bVar3 = bVar4 | 3;
 }
 else {
  bVar3 = bVar3 & 0xfc;
 }
 bVar4 = bVar3 & 0xfe;
 DAT_0008c028 = bVar4;
 DAT_0008c028 = bVar4 | 1;
 uVar2 = (uVar1 & 0xf) >> 3 | uVar2 << 1;
 if ((bool)((byte)uVar2 & 1)) {
  bVar3 = bVar4 | 3;
 }
 else {
  bVar3 = bVar3 & 0xfc;
 }
 bVar4 = bVar3 & 0xfe;
 DAT_0008c028 = bVar4;
 DAT_0008c028 = bVar4 | 1;
 if ((bool)((byte)(((uVar1 & 7) << 10) >> 8) >> 4)) {
  bVar3 = bVar4 | 3;
 }
 else {
  bVar3 = bVar3 & 0xfc;
 }
 bVar4 = bVar3 & 0xfe;
 DAT_0008c028 = bVar4;
 DAT_0008c028 = bVar4 | 1;
 if (SUB41((uVar2 << 1) >> 0x1f,0)) {
  bVar3 = bVar4 | 3;
 }
 else {
  bVar3 = bVar3 & 0xfc;
 }
 DAT_0008c028 = bVar3 & 0xfe;
 DAT_0008c028 = bVar3 & 0xfe | 1;
 return;
}

/* @@ 0xFFF01BDD sub_FFF01BDD | 913B | ghidra | callers(1): sub_FFF13887 */
uint sub_FFF01BDD(void)
{
 byte bVar1;
 byte bVar2;
 byte bVar3;
 byte bVar4;
 byte bVar5;
 byte bVar6;
 byte bVar7;
 byte bVar8;
 byte bVar9;
 byte bVar10;
 byte bVar11;
 byte bVar12;
 byte bVar13;
 byte bVar14;
 byte bVar15;
 byte bVar16;
 byte bVar17;
 byte bVar18;
 byte bVar19;
 byte bVar20;
 byte bVar21;
 byte bVar22;
 byte bVar23;
 byte bVar24;
 byte bVar25;
 byte bVar26;
 byte bVar27;
 byte bVar28;
 byte bVar29;
 byte bVar30;
 byte bVar31;
 byte bVar32;
 bVar1 = DAT_0008c028;
 DAT_0008c028 = bVar1 & 0xfe;
 DAT_0008c028 = bVar1 & 0xfe | 1;
 bVar2 = DAT_0008c048;
 DAT_0008c028 = bVar1 & 0xfe;
 DAT_0008c028 = bVar1 & 0xfe | 1;
 bVar3 = DAT_0008c048;
 DAT_0008c028 = bVar1 & 0xfe;
 DAT_0008c028 = bVar1 & 0xfe | 1;
 bVar4 = DAT_0008c048;
 DAT_0008c028 = bVar1 & 0xfe;
 DAT_0008c028 = bVar1 & 0xfe | 1;
 bVar5 = DAT_0008c048;
 DAT_0008c028 = bVar1 & 0xfe;
 DAT_0008c028 = bVar1 & 0xfe | 1;
 bVar6 = DAT_0008c048;
 DAT_0008c028 = bVar1 & 0xfe;
 DAT_0008c028 = bVar1 & 0xfe | 1;
 bVar7 = DAT_0008c048;
 DAT_0008c028 = bVar1 & 0xfe;
 DAT_0008c028 = bVar1 & 0xfe | 1;
 bVar8 = DAT_0008c048;
 DAT_0008c028 = bVar1 & 0xfe;
 DAT_0008c028 = bVar1 & 0xfe | 1;
 bVar9 = DAT_0008c048;
 DAT_0008c028 = bVar1 & 0xfe;
 DAT_0008c028 = bVar1 & 0xfe | 1;
 bVar10 = DAT_0008c048;
 DAT_0008c028 = bVar1 & 0xfe;
 DAT_0008c028 = bVar1 & 0xfe | 1;
 bVar11 = DAT_0008c048;
 DAT_0008c028 = bVar1 & 0xfe;
 DAT_0008c028 = bVar1 & 0xfe | 1;
 bVar12 = DAT_0008c048;
 DAT_0008c028 = bVar1 & 0xfe;
 DAT_0008c028 = bVar1 & 0xfe | 1;
 bVar13 = DAT_0008c048;
 DAT_0008c028 = bVar1 & 0xfe;
 DAT_0008c028 = bVar1 & 0xfe | 1;
 bVar14 = DAT_0008c048;
 DAT_0008c028 = bVar1 & 0xfe;
 DAT_0008c028 = bVar1 & 0xfe | 1;
 bVar15 = DAT_0008c048;
 DAT_0008c028 = bVar1 & 0xfe;
 DAT_0008c028 = bVar1 & 0xfe | 1;
 bVar16 = DAT_0008c048;
 DAT_0008c028 = bVar1 & 0xfe;
 DAT_0008c028 = bVar1 & 0xfe | 1;
 bVar17 = DAT_0008c048;
 DAT_0008c028 = bVar1 & 0xfe;
 DAT_0008c028 = bVar1 & 0xfe | 1;
 bVar18 = DAT_0008c048;
 DAT_0008c028 = bVar1 & 0xfe;
 DAT_0008c028 = bVar1 & 0xfe | 1;
 bVar19 = DAT_0008c048;
 DAT_0008c028 = bVar1 & 0xfe;
 DAT_0008c028 = bVar1 & 0xfe | 1;
 bVar20 = DAT_0008c048;
 DAT_0008c028 = bVar1 & 0xfe;
 DAT_0008c028 = bVar1 & 0xfe | 1;
 bVar21 = DAT_0008c048;
 DAT_0008c028 = bVar1 & 0xfe;
 DAT_0008c028 = bVar1 & 0xfe | 1;
 bVar22 = DAT_0008c048;
 DAT_0008c028 = bVar1 & 0xfe;
 DAT_0008c028 = bVar1 & 0xfe | 1;
 bVar23 = DAT_0008c048;
 DAT_0008c028 = bVar1 & 0xfe;
 DAT_0008c028 = bVar1 & 0xfe | 1;
 bVar24 = DAT_0008c048;
 DAT_0008c028 = bVar1 & 0xfe;
 DAT_0008c028 = bVar1 & 0xfe | 1;
 bVar25 = DAT_0008c048;
 DAT_0008c028 = bVar1 & 0xfe;
 DAT_0008c028 = bVar1 & 0xfe | 1;
 bVar26 = DAT_0008c048;
 DAT_0008c028 = bVar1 & 0xfe;
 DAT_0008c028 = bVar1 & 0xfe | 1;
 bVar27 = DAT_0008c048;
 DAT_0008c028 = bVar1 & 0xfe;
 DAT_0008c028 = bVar1 & 0xfe | 1;
 bVar28 = DAT_0008c048;
 DAT_0008c028 = bVar1 & 0xfe;
 DAT_0008c028 = bVar1 & 0xfe | 1;
 bVar29 = DAT_0008c048;
 DAT_0008c028 = bVar1 & 0xfe;
 DAT_0008c028 = bVar1 & 0xfe | 1;
 bVar30 = DAT_0008c048;
 DAT_0008c028 = bVar1 & 0xfe;
 DAT_0008c028 = bVar1 & 0xfe | 1;
 bVar31 = DAT_0008c048;
 DAT_0008c028 = bVar1 & 0xfe;
 DAT_0008c028 = bVar1 & 0xfe | 1;
 bVar32 = DAT_0008c048;
 DAT_0008c028 = bVar1 & 0xfe;
 DAT_0008c028 = bVar1 & 0xfe | 1;
 bVar1 = DAT_0008c048;
 return (((((((((((((((((((((((((((((((uint)((bVar2 & 4) != 0) << 1 | (uint)((bVar3 & 4) != 0)) <<
                   1 | (uint)((bVar4 & 4) != 0)) << 1 | (uint)((bVar5 & 4) != 0))
                  << 1 | (uint)((bVar6 & 4) != 0)) << 1 | (uint)((bVar7 & 4) != 0)
                 ) << 1 | (uint)((bVar8 & 4) != 0)) << 1 | (uint)((bVar9 & 4) != 0)
                ) << 1 | (uint)((bVar10 & 4) != 0)) << 1 | (uint)((bVar11 & 4) != 0)
               ) << 1 | (uint)((bVar12 & 4) != 0)) << 1 | (uint)((bVar13 & 4) != 0))
              << 1 | (uint)((bVar14 & 4) != 0)) << 1 | (uint)((bVar15 & 4) != 0)) << 1
            | (uint)((bVar16 & 4) != 0)) << 1 | (uint)((bVar17 & 4) != 0)) << 1 |
           (uint)((bVar18 & 4) != 0)) << 1 | (uint)((bVar19 & 4) != 0)) << 1 |
          (uint)((bVar20 & 4) != 0)) << 1 | (uint)((bVar21 & 4) != 0)) << 1 |
         (uint)((bVar22 & 4) != 0)) << 1 | (uint)((bVar23 & 4) != 0)) << 1 |
        (uint)((bVar24 & 4) != 0)) << 1 | (uint)((bVar25 & 4) != 0)) << 1 |
       (uint)((bVar26 & 4) != 0)) << 1 | (uint)((bVar27 & 4) != 0)) << 1 |
      (uint)((bVar28 & 4) != 0)) << 1 | (uint)((bVar29 & 4) != 0)) << 1 |
     (uint)((bVar30 & 4) != 0)) << 1 | (uint)((bVar31 & 4) != 0)) << 1 |
    (uint)((bVar32 & 4) != 0)) << 1 | (uint)((bVar1 & 4) != 0);
}

/* @@ 0xFFF01F6E sub_FFF01F6E | 39B | ghidra | callers(2): sub_FFF13837, sub_FFF13887 */
void sub_FFF01F6E(int param_1)
{
 byte bVar1;
 bVar1 = DAT_0008c028;
 do {
  DAT_0008c028 = bVar1 & 0xfe;
  param_1 = param_1 + -1;
  bVar1 = bVar1 & 0xfe | 1;
  DAT_0008c028 = bVar1;
 } while (param_1 != 0);
 return;
}

/* @@ 0xFFF01F95 sub_FFF01F95 | 267B | ghidra | callers(1): isr_vec_161 */
byte sub_FFF01F95(uint param_1)
{
 byte bVar1;
 byte bVar2;
 byte bVar3;
 byte bVar4;
 byte bVar5;
 byte bVar6;
 byte bVar7;
 byte bVar8;
 byte bVar9;
 bVar2 = DAT_0008c027;
 if ((param_1 & 0x80) == 0) {
  bVar2 = bVar2 & 0xfb;
 }
 else {
  bVar2 = bVar2 | 4;
 }
 bVar3 = bVar2 & 0xfe;
 DAT_0008c027 = bVar3;
 DAT_0008c027 = bVar3 | 1;
 bVar1 = DAT_0008c047;
 if ((param_1 & 0x40) == 0) {
  bVar2 = bVar2 & 0xfa;
 }
 else {
  bVar2 = bVar3 | 5;
 }
 bVar4 = bVar2 & 0xfe;
 DAT_0008c027 = bVar4;
 DAT_0008c027 = bVar4 | 1;
 bVar3 = DAT_0008c047;
 if ((param_1 & 0x20) == 0) {
  bVar2 = bVar2 & 0xfa;
 }
 else {
  bVar2 = bVar4 | 5;
 }
 bVar5 = bVar2 & 0xfe;
 DAT_0008c027 = bVar5;
 DAT_0008c027 = bVar5 | 1;
 bVar4 = DAT_0008c047;
 if ((param_1 & 0x10) == 0) {
  bVar2 = bVar2 & 0xfa;
 }
 else {
  bVar2 = bVar5 | 5;
 }
 bVar6 = bVar2 & 0xfe;
 DAT_0008c027 = bVar6;
 DAT_0008c027 = bVar6 | 1;
 bVar5 = DAT_0008c047;
 if ((param_1 & 8) == 0) {
  bVar2 = bVar2 & 0xfa;
 }
 else {
  bVar2 = bVar6 | 5;
 }
 bVar7 = bVar2 & 0xfe;
 DAT_0008c027 = bVar7;
 DAT_0008c027 = bVar7 | 1;
 bVar6 = DAT_0008c047;
 if ((param_1 & 4) == 0) {
  bVar2 = bVar2 & 0xfa;
 }
 else {
  bVar2 = bVar7 | 5;
 }
 bVar8 = bVar2 & 0xfe;
 DAT_0008c027 = bVar8;
 DAT_0008c027 = bVar8 | 1;
 bVar7 = DAT_0008c047;
 if ((param_1 & 2) == 0) {
  bVar2 = bVar2 & 0xfa;
 }
 else {
  bVar2 = bVar8 | 5;
 }
 bVar9 = bVar2 & 0xfe;
 DAT_0008c027 = bVar9;
 DAT_0008c027 = bVar9 | 1;
 bVar8 = DAT_0008c047;
 if ((param_1 & 1) == 0) {
  bVar2 = bVar2 & 0xfa;
 }
 else {
  bVar2 = bVar9 | 5;
 }
 DAT_0008c027 = bVar2 & 0xfe;
 DAT_0008c027 = bVar2 & 0xfe | 1;
 bVar2 = DAT_0008c047;
 return ((((((((bVar1 & 2) != 0) << 1 | (bVar3 & 2) != 0) << 1 | (bVar4 & 2) != 0) << 1 |
      (bVar5 & 2) != 0) << 1 | (bVar6 & 2) != 0) << 1 | (bVar7 & 2) != 0) << 1 |
    (bVar8 & 2) != 0) << 1 | (bVar2 & 2) != 0;
}

/* @@ 0xFFF020A0 sub_FFF020A0 | 158B | ghidra | callers(3): sub_FFF1753A, sub_FFF1754D, sub_FFF175AE */
void sub_FFF020A0(void)
{
 byte bVar1;
 byte bVar2;
 bVar2 = DAT_0008c030;
 bVar1 = DAT_0008c010;
 DAT_0008c030 = bVar2 | 0x40;
 DAT_0008c030 = bVar2 & 0x7f | 0x40;
 DAT_0008c010 = bVar1 | 0x80;
 DAT_0008c030 = bVar2 & 0x3f;
 return;
}

/* @@ 0xFFF0213E sub_FFF0213E | 123B | ghidra | callers(3): sub_FFF1753A, sub_FFF1754D, sub_FFF175AE */
void sub_FFF0213E(void)
{
 byte bVar1;
 byte bVar2;
 bVar2 = DAT_0008c030;
 bVar1 = DAT_0008c010;
 DAT_0008c030 = bVar2 & 0x7f;
 DAT_0008c010 = bVar1 | 0x80;
 DAT_0008c030 = bVar2 & 0x7f | 0x40;
 DAT_0008c010 = bVar1 & 0x7f;
 return;
}

/* @@ 0xFFF021B9 sub_FFF021B9 | 146B | ghidra | callers(1): sub_FFF175AE */
undefined4 sub_FFF021B9(void)
{
 byte bVar1;
 byte bVar2;
 undefined4 in_R1;
 bVar2 = DAT_0008c030;
 bVar1 = DAT_0008c010;
 DAT_0008c030 = bVar2 & 0x7f;
 DAT_0008c010 = bVar1 | 0x80;
 DAT_0008c030 = bVar2 & 0x7f | 0x40;
 DAT_0008c030 = bVar2 & 0x3f;
 DAT_0008c010 = bVar1 & 0x7f;
 return in_R1;
}

/* @@ 0xFFF0224B sub_FFF0224B | 138B | ghidra | callers(1): sub_FFF175AE */
void sub_FFF0224B(void)
{
 undefined1 uVar1;
 byte bVar2;
 bVar2 = DAT_0008c030;
 uVar1 = DAT_0008c010;
 DAT_0008c030 = bVar2 | 0x40;
 DAT_0008c030 = bVar2 & 0xbf;
 return;
}

/* @@ 0xFFF022D5 sub_FFF022D5 | 306B | ghidra | callers(4): sub_FFF1753A, sub_FFF1754D, sub_FFF175AE, sub_FFF1760E */
bool sub_FFF022D5(uint param_1)
{
 byte bVar1;
 byte bVar2;
 byte bVar3;
 int iVar4;
 bVar2 = DAT_0008c030;
 bVar1 = DAT_0008c010;
 iVar4 = 8;
 do {
  param_1 = param_1 << 1;
  if ((param_1 & 0x100) == 0) {
   DAT_0008c030 = bVar2 & 0x7f;
   bVar1 = bVar1 | 0x80;
   DAT_0008c010 = bVar1;
   bVar3 = bVar2 & 0x7f;
  }
  else {
   bVar1 = bVar1 & 0x7f;
   DAT_0008c010 = bVar1;
   bVar3 = bVar2;
  }
  DAT_0008c030 = bVar3 | 0x40;
  bVar2 = bVar3 & 0xbf;
  DAT_0008c030 = bVar2;
  iVar4 = iVar4 + -1;
 } while (iVar4 != 0);
 DAT_0008c010 = bVar1 & 0x7f;
 DAT_0008c030 = bVar2 | 0x40;
 bVar2 = DAT_0008c050;
 DAT_0008c030 = bVar3 & 0xbf;
 return (bVar2 & 0x80) != 0;
}

/* @@ 0xFFF02407 sub_FFF02407 | 155B | ghidra | callers(1): sub_FFF175AE */
uint sub_FFF02407(uint param_1)
{
 undefined1 uVar1;
 byte bVar2;
 byte bVar3;
 int iVar4;
 bVar3 = DAT_0008c030;
 uVar1 = DAT_0008c010;
 iVar4 = 8;
 do {
  DAT_0008c030 = bVar3 | 0x40;
  bVar2 = DAT_0008c050;
  param_1 = param_1 << 1;
  if ((bVar2 & 0x80) != 0) {
   param_1 = param_1 | 1;
  }
  bVar3 = bVar3 & 0xbf;
  DAT_0008c030 = bVar3;
  iVar4 = iVar4 + -1;
 } while (iVar4 != 0);
 return param_1;
}

/* @@ 0xFFF024A2 sub_FFF024A2 | 29B | ghidra | callers(8): sub_FFF05F65, sub_FFF0644B, sub_FFF126F2, sub_FFF1272E, sub_FFF1B612 */
void sub_FFF024A2(uint param_1)
{
 int iVar1;
 uint uVar2;
 uVar2 = param_1 & 0xff;
 do {
  iVar1 = 0x15f;
  do {
   iVar1 = iVar1 + -1;
  } while (iVar1 != 0);
  uVar2 = uVar2 - 1;
 } while (uVar2 != 0);
 return;
}

/* @@ 0xFFF024BF sub_FFF024BF | 5B | ghidra | callers(2): sub_FFF05B8D, sub_FFF13837 */
undefined4 sub_FFF024BF(int param_1)
{
 do {
  param_1 = param_1 + -1;
 } while (param_1 != 0);
 return 0;
}

/* @@ 0xFFF024C4 sub_FFF024C4 | 17B | ghidra | callers(1): app_reset */
void sub_FFF024C4(void)
{
 undefined1 *puVar1;
 undefined *puVar2;
 puVar1 = &DAT_00000284;
 for (puVar2 = &DAT_000131f8; puVar2 != (undefined *)0x0; puVar2 = puVar2 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 return;
}

/* @@ 0xFFF024D5 sub_FFF024D5 | 279B | ghidra | callers(3): sub_FFF3651D, sub_FFF3653D, sub_FFF36573 */
int sub_FFF024D5(uint param_1)
{
 byte bVar1;
 byte bVar2;
 bVar1 = DAT_0008c030;
 if ((param_1 & 0x80) == 0) {
  bVar1 = bVar1 & 0xfd;
 }
 else {
  bVar1 = bVar1 | 2;
 }
 bVar2 = bVar1 & 0xfe;
 DAT_0008c030 = bVar2;
 DAT_0008c030 = bVar2 | 1;
 if ((param_1 & 0x40) == 0) {
  bVar1 = bVar1 & 0xfc;
 }
 else {
  bVar1 = bVar2 | 3;
 }
 bVar2 = bVar1 & 0xfe;
 DAT_0008c030 = bVar2;
 DAT_0008c030 = bVar2 | 1;
 if ((param_1 & 0x20) == 0) {
  bVar1 = bVar1 & 0xfc;
 }
 else {
  bVar1 = bVar2 | 3;
 }
 bVar2 = bVar1 & 0xfe;
 DAT_0008c030 = bVar2;
 DAT_0008c030 = bVar2 | 1;
 if ((param_1 & 0x10) == 0) {
  bVar1 = bVar1 & 0xfc;
 }
 else {
  bVar1 = bVar2 | 3;
 }
 bVar2 = bVar1 & 0xfe;
 DAT_0008c030 = bVar2;
 DAT_0008c030 = bVar2 | 1;
 if ((param_1 & 8) == 0) {
  bVar1 = bVar1 & 0xfc;
 }
 else {
  bVar1 = bVar2 | 3;
 }
 bVar2 = bVar1 & 0xfe;
 DAT_0008c030 = bVar2;
 DAT_0008c030 = bVar2 | 1;
 if ((param_1 & 4) == 0) {
  bVar1 = bVar1 & 0xfc;
 }
 else {
  bVar1 = bVar2 | 3;
 }
 bVar2 = bVar1 & 0xfe;
 DAT_0008c030 = bVar2;
 DAT_0008c030 = bVar2 | 1;
 if ((param_1 & 2) == 0) {
  bVar1 = bVar1 & 0xfc;
 }
 else {
  bVar1 = bVar2 | 3;
 }
 bVar2 = bVar1 & 0xfe;
 DAT_0008c030 = bVar2;
 DAT_0008c030 = bVar2 | 1;
 if ((param_1 & 1) == 0) {
  bVar1 = bVar1 & 0xfc;
 }
 else {
  bVar1 = bVar2 | 3;
 }
 DAT_0008c030 = bVar1 & 0xfe;
 DAT_0008c030 = bVar1 & 0xfe | 1;
 return param_1 << 8;
}

/* @@ 0xFFF025EC sub_FFF025EC | 359B | ghidra | callers(1): sub_FFF365A3 */
int sub_FFF025EC(uint param_1)
{
 byte bVar1;
 byte bVar2;
 bVar1 = DAT_0008c030;
 if ((param_1 & 0x80) == 0) {
  bVar1 = bVar1 & 0xfd;
 }
 else {
  bVar1 = bVar1 | 2;
 }
 bVar2 = bVar1 & 0xfe;
 DAT_0008c030 = bVar2;
 DAT_0008c030 = bVar2 | 1;
 if ((param_1 & 0x40) == 0) {
  bVar1 = bVar1 & 0xfc;
 }
 else {
  bVar1 = bVar2 | 3;
 }
 bVar2 = bVar1 & 0xfe;
 DAT_0008c030 = bVar2;
 DAT_0008c030 = bVar2 | 1;
 if ((param_1 & 0x20) == 0) {
  bVar1 = bVar1 & 0xfc;
 }
 else {
  bVar1 = bVar2 | 3;
 }
 bVar2 = bVar1 & 0xfe;
 DAT_0008c030 = bVar2;
 DAT_0008c030 = bVar2 | 1;
 if ((param_1 & 0x10) == 0) {
  bVar1 = bVar1 & 0xfc;
 }
 else {
  bVar1 = bVar2 | 3;
 }
 bVar2 = bVar1 & 0xfe;
 DAT_0008c030 = bVar2;
 DAT_0008c030 = bVar2 | 1;
 if ((param_1 & 8) == 0) {
  bVar1 = bVar1 & 0xfc;
 }
 else {
  bVar1 = bVar2 | 3;
 }
 bVar2 = bVar1 & 0xfe;
 DAT_0008c030 = bVar2;
 DAT_0008c030 = bVar2 | 1;
 if ((param_1 & 4) == 0) {
  bVar1 = bVar1 & 0xfc;
 }
 else {
  bVar1 = bVar2 | 3;
 }
 bVar2 = bVar1 & 0xfe;
 DAT_0008c030 = bVar2;
 DAT_0008c030 = bVar2 | 1;
 if ((param_1 & 2) == 0) {
  bVar1 = bVar1 & 0xfc;
 }
 else {
  bVar1 = bVar2 | 3;
 }
 bVar2 = bVar1 & 0xfe;
 DAT_0008c030 = bVar2;
 DAT_0008c030 = bVar2 | 1;
 if ((param_1 & 1) == 0) {
  bVar1 = bVar1 & 0xfc;
 }
 else {
  bVar1 = bVar2 | 3;
 }
 DAT_0008c030 = bVar1 & 0xfe;
 DAT_0008c030 = bVar1 & 0xfe | 1;
 return param_1 << 8;
}

/* @@ 0xFFF02753 sub_FFF02753 | 191B | ghidra | callers(1): sub_FFF365A3 */
uint sub_FFF02753(uint param_1)
{
 byte bVar1;
 byte bVar2;
 bVar1 = DAT_0008c030;
 if ((param_1 & 1) == 0) {
  bVar1 = bVar1 & 0xfd;
 }
 else {
  bVar1 = bVar1 | 2;
 }
 bVar2 = bVar1 & 0xfe;
 DAT_0008c030 = bVar2;
 DAT_0008c030 = bVar2 | 1;
 if ((param_1 >> 1 & 1) == 0) {
  bVar1 = bVar1 & 0xfc;
 }
 else {
  bVar1 = bVar2 | 3;
 }
 bVar2 = bVar1 & 0xfe;
 DAT_0008c030 = bVar2;
 DAT_0008c030 = bVar2 | 1;
 if ((param_1 >> 2 & 1) == 0) {
  bVar1 = bVar1 & 0xfc;
 }
 else {
  bVar1 = bVar2 | 3;
 }
 bVar2 = bVar1 & 0xfe;
 DAT_0008c030 = bVar2;
 DAT_0008c030 = bVar2 | 1;
 if ((param_1 >> 3 & 1) == 0) {
  bVar1 = bVar1 & 0xfc;
 }
 else {
  bVar1 = bVar2 | 3;
 }
 DAT_0008c030 = bVar1 & 0xfe;
 DAT_0008c030 = bVar1 & 0xfe | 1;
 return param_1 >> 4;
}

