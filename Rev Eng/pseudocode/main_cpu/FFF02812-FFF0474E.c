/* @@ 0xFFF02812 sub_FFF02812 | 279B | ghidra | callers(3): sub_FFF3DC89, sub_FFF3DD13, sub_FFF3E084 */
uint sub_FFF02812(uint param_1)
{
 byte bVar1;
 byte bVar2;
 bVar1 = DAT_0008c031;
 if ((param_1 & 1) == 0) {
  bVar1 = bVar1 & 0xfb;
 }
 else {
  bVar1 = bVar1 | 4;
 }
 bVar2 = bVar1 & 0xfe;
 DAT_0008c031 = bVar2;
 DAT_0008c031 = bVar2 | 1;
 if ((param_1 >> 1 & 1) == 0) {
  bVar1 = bVar1 & 0xfa;
 }
 else {
  bVar1 = bVar2 | 5;
 }
 bVar2 = bVar1 & 0xfe;
 DAT_0008c031 = bVar2;
 DAT_0008c031 = bVar2 | 1;
 if ((param_1 >> 2 & 1) == 0) {
  bVar1 = bVar1 & 0xfa;
 }
 else {
  bVar1 = bVar2 | 5;
 }
 bVar2 = bVar1 & 0xfe;
 DAT_0008c031 = bVar2;
 DAT_0008c031 = bVar2 | 1;
 if ((param_1 >> 3 & 1) == 0) {
  bVar1 = bVar1 & 0xfa;
 }
 else {
  bVar1 = bVar2 | 5;
 }
 bVar2 = bVar1 & 0xfe;
 DAT_0008c031 = bVar2;
 DAT_0008c031 = bVar2 | 1;
 if ((param_1 >> 4 & 1) == 0) {
  bVar1 = bVar1 & 0xfa;
 }
 else {
  bVar1 = bVar2 | 5;
 }
 bVar2 = bVar1 & 0xfe;
 DAT_0008c031 = bVar2;
 DAT_0008c031 = bVar2 | 1;
 if ((param_1 >> 5 & 1) == 0) {
  bVar1 = bVar1 & 0xfa;
 }
 else {
  bVar1 = bVar2 | 5;
 }
 bVar2 = bVar1 & 0xfe;
 DAT_0008c031 = bVar2;
 DAT_0008c031 = bVar2 | 1;
 if ((param_1 >> 6 & 1) == 0) {
  bVar1 = bVar1 & 0xfa;
 }
 else {
  bVar1 = bVar2 | 5;
 }
 bVar2 = bVar1 & 0xfe;
 DAT_0008c031 = bVar2;
 DAT_0008c031 = bVar2 | 1;
 if ((param_1 >> 7 & 1) == 0) {
  bVar1 = bVar1 & 0xfa;
 }
 else {
  bVar1 = bVar2 | 5;
 }
 DAT_0008c031 = bVar1 & 0xfe;
 DAT_0008c031 = bVar1 & 0xfe | 1;
 return param_1 >> 8;
}

/* @@ 0xFFF02929 sub_FFF02929 | 278B | ghidra | callers(2): sub_FFF3DCB1, sub_FFF3E140 */
uint sub_FFF02929(uint param_1)
{
 byte bVar1;
 byte bVar2;
 uint uVar3;
 bVar1 = DAT_0008c031;
 DAT_0008c031 = bVar1 & 0xfe;
 DAT_0008c031 = bVar1 & 0xfe | 1;
 bVar2 = DAT_0008c051;
 if ((bVar2 & 2) == 0) {
  uVar3 = param_1 & 0xfffffeff;
 }
 else {
  uVar3 = param_1 | 0x100;
 }
 DAT_0008c031 = bVar1 & 0xfe;
 DAT_0008c031 = bVar1 & 0xfe | 1;
 bVar2 = DAT_0008c051;
 if ((bVar2 & 2) == 0) {
  uVar3 = uVar3 >> 1 & 0xfffffeff;
 }
 else {
  uVar3 = uVar3 >> 1 | 0x100;
 }
 DAT_0008c031 = bVar1 & 0xfe;
 DAT_0008c031 = bVar1 & 0xfe | 1;
 bVar2 = DAT_0008c051;
 if ((bVar2 & 2) == 0) {
  uVar3 = uVar3 >> 1 & 0xfffffeff;
 }
 else {
  uVar3 = uVar3 >> 1 | 0x100;
 }
 DAT_0008c031 = bVar1 & 0xfe;
 DAT_0008c031 = bVar1 & 0xfe | 1;
 bVar2 = DAT_0008c051;
 if ((bVar2 & 2) == 0) {
  uVar3 = uVar3 >> 1 & 0xfffffeff;
 }
 else {
  uVar3 = uVar3 >> 1 | 0x100;
 }
 DAT_0008c031 = bVar1 & 0xfe;
 DAT_0008c031 = bVar1 & 0xfe | 1;
 bVar2 = DAT_0008c051;
 if ((bVar2 & 2) == 0) {
  uVar3 = uVar3 >> 1 & 0xfffffeff;
 }
 else {
  uVar3 = uVar3 >> 1 | 0x100;
 }
 DAT_0008c031 = bVar1 & 0xfe;
 DAT_0008c031 = bVar1 & 0xfe | 1;
 bVar2 = DAT_0008c051;
 if ((bVar2 & 2) == 0) {
  uVar3 = uVar3 >> 1 & 0xfffffeff;
 }
 else {
  uVar3 = uVar3 >> 1 | 0x100;
 }
 DAT_0008c031 = bVar1 & 0xfe;
 DAT_0008c031 = bVar1 & 0xfe | 1;
 bVar2 = DAT_0008c051;
 if ((bVar2 & 2) == 0) {
  uVar3 = uVar3 >> 1 & 0xfffffeff;
 }
 else {
  uVar3 = uVar3 >> 1 | 0x100;
 }
 DAT_0008c031 = bVar1 & 0xfe;
 DAT_0008c031 = bVar1 & 0xfe | 1;
 bVar1 = DAT_0008c051;
 if ((bVar1 & 2) == 0) {
  uVar3 = uVar3 >> 1 & 0xfffffeff;
 }
 else {
  uVar3 = uVar3 >> 1 | 0x100;
 }
 return uVar3 >> 1 & 0xff;
}

/* @@ 0xFFF02A3F sub_FFF02A3F | 279B | ghidra | callers(0):  */
int sub_FFF02A3F(uint param_1)
{
 byte bVar1;
 byte bVar2;
 bVar1 = DAT_0008c031;
 if ((param_1 & 0x80) == 0) {
  bVar1 = bVar1 & 0xfb;
 }
 else {
  bVar1 = bVar1 | 4;
 }
 bVar2 = bVar1 & 0xfe;
 DAT_0008c031 = bVar2;
 DAT_0008c031 = bVar2 | 1;
 if ((param_1 & 0x40) == 0) {
  bVar1 = bVar1 & 0xfa;
 }
 else {
  bVar1 = bVar2 | 5;
 }
 bVar2 = bVar1 & 0xfe;
 DAT_0008c031 = bVar2;
 DAT_0008c031 = bVar2 | 1;
 if ((param_1 & 0x20) == 0) {
  bVar1 = bVar1 & 0xfa;
 }
 else {
  bVar1 = bVar2 | 5;
 }
 bVar2 = bVar1 & 0xfe;
 DAT_0008c031 = bVar2;
 DAT_0008c031 = bVar2 | 1;
 if ((param_1 & 0x10) == 0) {
  bVar1 = bVar1 & 0xfa;
 }
 else {
  bVar1 = bVar2 | 5;
 }
 bVar2 = bVar1 & 0xfe;
 DAT_0008c031 = bVar2;
 DAT_0008c031 = bVar2 | 1;
 if ((param_1 & 8) == 0) {
  bVar1 = bVar1 & 0xfa;
 }
 else {
  bVar1 = bVar2 | 5;
 }
 bVar2 = bVar1 & 0xfe;
 DAT_0008c031 = bVar2;
 DAT_0008c031 = bVar2 | 1;
 if ((param_1 & 4) == 0) {
  bVar1 = bVar1 & 0xfa;
 }
 else {
  bVar1 = bVar2 | 5;
 }
 bVar2 = bVar1 & 0xfe;
 DAT_0008c031 = bVar2;
 DAT_0008c031 = bVar2 | 1;
 if ((param_1 & 2) == 0) {
  bVar1 = bVar1 & 0xfa;
 }
 else {
  bVar1 = bVar2 | 5;
 }
 bVar2 = bVar1 & 0xfe;
 DAT_0008c031 = bVar2;
 DAT_0008c031 = bVar2 | 1;
 if ((param_1 & 1) == 0) {
  bVar1 = bVar1 & 0xfa;
 }
 else {
  bVar1 = bVar2 | 5;
 }
 DAT_0008c031 = bVar1 & 0xfe;
 DAT_0008c031 = bVar1 & 0xfe | 1;
 return param_1 << 8;
}

/* @@ 0xFFF02B56 sub_FFF02B56 | 241B | ghidra | callers(0):  */
uint sub_FFF02B56(int param_1)
{
 byte bVar1;
 byte bVar2;
 byte bVar3;
 byte bVar4;
 byte bVar5;
 byte bVar6;
 byte bVar7;
 byte bVar8;
 bVar1 = DAT_0008c031;
 DAT_0008c031 = bVar1 & 0xfe;
 DAT_0008c031 = bVar1 & 0xfe | 1;
 bVar2 = DAT_0008c051;
 DAT_0008c031 = bVar1 & 0xfe;
 DAT_0008c031 = bVar1 & 0xfe | 1;
 bVar3 = DAT_0008c051;
 DAT_0008c031 = bVar1 & 0xfe;
 DAT_0008c031 = bVar1 & 0xfe | 1;
 bVar4 = DAT_0008c051;
 DAT_0008c031 = bVar1 & 0xfe;
 DAT_0008c031 = bVar1 & 0xfe | 1;
 bVar5 = DAT_0008c051;
 DAT_0008c031 = bVar1 & 0xfe;
 DAT_0008c031 = bVar1 & 0xfe | 1;
 bVar6 = DAT_0008c051;
 DAT_0008c031 = bVar1 & 0xfe;
 DAT_0008c031 = bVar1 & 0xfe | 1;
 bVar7 = DAT_0008c051;
 DAT_0008c031 = bVar1 & 0xfe;
 DAT_0008c031 = bVar1 & 0xfe | 1;
 bVar8 = DAT_0008c051;
 DAT_0008c031 = bVar1 & 0xfe;
 DAT_0008c031 = bVar1 & 0xfe | 1;
 bVar1 = DAT_0008c051;
 return (((((((param_1 << 1 | (uint)((bVar2 & 2) != 0)) << 1 | (uint)((bVar3 & 2) != 0)) << 1 |
      (uint)((bVar4 & 2) != 0)) << 1 | (uint)((bVar5 & 2) != 0)) << 1 |
     (uint)((bVar6 & 2) != 0)) << 1 | (uint)((bVar7 & 2) != 0)) << 1 |
    (uint)((bVar8 & 2) != 0)) << 1 | (uint)((bVar1 & 2) != 0);
}

/* @@ 0xFFF02C47 sub_FFF02C47 | 169B | ghidra | callers(10): sub_FFF39314, sub_FFF39438, sub_FFF39460, sub_FFF3947F, sub_FFF3949C */
void sub_FFF02C47(void)
{
 byte bVar1;
 byte bVar2;
 bVar2 = DAT_0008c026;
 bVar1 = DAT_0008c006;
 DAT_0008c026 = bVar2 | 8;
 DAT_0008c026 = bVar2 & 0xef | 8;
 DAT_0008c006 = bVar1 | 0x10;
 DAT_0008c026 = bVar2 & 0xe7;
 return;
}

/* @@ 0xFFF02CF0 sub_FFF02CF0 | 134B | ghidra | callers(10): sub_FFF39314, sub_FFF39438, sub_FFF39460, sub_FFF3947F, sub_FFF3949C */
void sub_FFF02CF0(void)
{
 byte bVar1;
 byte bVar2;
 bVar2 = DAT_0008c026;
 bVar1 = DAT_0008c006;
 DAT_0008c026 = bVar2 & 0xef;
 DAT_0008c006 = bVar1 | 0x10;
 DAT_0008c026 = bVar2 & 0xef | 8;
 DAT_0008c006 = bVar1 & 0xef;
 return;
}

/* @@ 0xFFF02D76 sub_FFF02D76 | 157B | ghidra | callers(1): sub_FFF3953F */
undefined4 sub_FFF02D76(void)
{
 byte bVar1;
 byte bVar2;
 undefined4 in_R1;
 bVar2 = DAT_0008c026;
 bVar1 = DAT_0008c006;
 DAT_0008c026 = bVar2 & 0xef;
 DAT_0008c006 = bVar1 | 0x10;
 DAT_0008c026 = bVar2 & 0xef | 8;
 DAT_0008c026 = bVar2 & 0xe7;
 DAT_0008c006 = bVar1 & 0xef;
 return in_R1;
}

/* @@ 0xFFF02E13 sub_FFF02E13 | 149B | ghidra | callers(3): sub_FFF39314, sub_FFF3949C, sub_FFF3953F */
void sub_FFF02E13(void)
{
 undefined1 uVar1;
 byte bVar2;
 bVar2 = DAT_0008c026;
 uVar1 = DAT_0008c006;
 DAT_0008c026 = bVar2 | 8;
 DAT_0008c026 = bVar2 & 0xf7;
 return;
}

/* @@ 0xFFF02EA8 sub_FFF02EA8 | 335B | ghidra | callers(10): sub_FFF39314, sub_FFF39438, sub_FFF39460, sub_FFF3947F, sub_FFF3949C */
bool sub_FFF02EA8(uint param_1)
{
 uint uVar1;
 byte bVar2;
 byte bVar3;
 byte bVar4;
 int iVar5;
 bVar3 = DAT_0008c026;
 bVar2 = DAT_0008c006;
 iVar5 = 8;
 do {
  uVar1 = param_1 & 1;
  param_1 = param_1 >> 1;
  if (uVar1 == 0) {
   DAT_0008c026 = bVar3 & 0xef;
   bVar2 = bVar2 | 0x10;
   DAT_0008c006 = bVar2;
   bVar4 = bVar3 & 0xef;
  }
  else {
   bVar2 = bVar2 & 0xef;
   DAT_0008c006 = bVar2;
   bVar4 = bVar3;
  }
  DAT_0008c026 = bVar4 | 8;
  bVar3 = bVar4 & 0xf7;
  DAT_0008c026 = bVar3;
  iVar5 = iVar5 + -1;
 } while (iVar5 != 0);
 DAT_0008c006 = bVar2 & 0xef;
 DAT_0008c026 = bVar3 | 8;
 bVar3 = DAT_0008c046;
 DAT_0008c026 = bVar4 & 0xf7;
 return (bVar3 & 0x10) != 0;
}

/* @@ 0xFFF02FF7 sub_FFF02FF7 | 206B | ghidra | callers(3): sub_FFF39314, sub_FFF3949C, sub_FFF3953F */
uint sub_FFF02FF7(uint param_1)
{
 undefined1 uVar1;
 byte bVar2;
 uint uVar3;
 byte bVar4;
 int iVar5;
 bVar4 = DAT_0008c026;
 uVar1 = DAT_0008c006;
 iVar5 = 8;
 do {
  DAT_0008c026 = bVar4 | 8;
  bVar2 = DAT_0008c046;
  if ((bVar2 & 0x10) == 0) {
   uVar3 = param_1 & 0xfffffeff;
  }
  else {
   uVar3 = param_1 | 0x100;
  }
  param_1 = uVar3 << 0x1f | uVar3 >> 1;
  bVar4 = bVar4 & 0xf7;
  DAT_0008c026 = bVar4;
  iVar5 = iVar5 + -1;
 } while (iVar5 != 0);
 return uVar3 >> 1 & 0xff;
}

/* @@ 0xFFF030C5 app_reset | 800B | ghidra | callers(3): ?, sub_FFF0097A, sub_FFF00A03 */
void app_reset(void)
{
 sub_FFF024C4();
 sub_FFF00C43();
 return;
}

/* @@ 0xFFF030DD sub_FFF030DD | 111B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF030DD(void)
{
 byte bVar1;
 DAT_00088050 = 0x83;
 DAT_00088070 = 0x83;
 DAT_00088090 = 0x80;
 DAT_000880b0 = 0x80;
 DAT_00088051 = 0x23;
 DAT_00088071 = 0x23;
 DAT_00088091 = 0;
 DAT_000880b1 = 0x20;
 DAT_00088052 = 0;
 DAT_00088072 = 0;
 DAT_00088092 = 0;
 DAT_000880b2 = 0;
 DAT_00088053 = 0x19;
 DAT_00088073 = 0x19;
 DAT_00088093 = 0x19;
 DAT_000880b3 = 0x19;
 DAT_00088160 = 0x2b;
 DAT_00088161 = 0;
 DAT_00088162 = 0;
 DAT_00088164 = 0xc0;
 DAT_00088166 = 0;
 DAT_00088168 = 0x99;
 bVar1 = DAT_00088101;
 DAT_00088101 = bVar1 & 0xdf;
 sub_FFF0314C();
 return;
}

/* @@ 0xFFF0314C sub_FFF0314C | 8B | ghidra | callers(3): isr_vec_127, isr_vec_128, sub_FFF030DD */
void sub_FFF0314C(void)
{
 byte bVar1;
 bVar1 = DAT_00088100;
 DAT_00088100 = bVar1 | 0x20;
 return;
}

/* @@ 0xFFF03154 sub_FFF03154 | 50B | ghidra | callers(3): isr_vec_127, isr_vec_128, sub_FFF1CD23 */
void sub_FFF03154(void)
{
 byte bVar1;
 bVar1 = DAT_00088100;
 DAT_00088100 = bVar1 & 0xdf;
 bVar1 = DAT_00088050;
 if ((((bVar1 & 0x20) != 0) || (bVar1 = DAT_00088070, (bVar1 & 0x20) != 0)) ||
  (bVar1 = DAT_000880b0, (bVar1 & 0x20) != 0)) {
  bVar1 = DAT_00088050;
  DAT_00088050 = bVar1 & 0xdf;
  bVar1 = DAT_00088070;
  DAT_00088070 = bVar1 & 0xdf;
  bVar1 = DAT_000880b0;
  DAT_000880b0 = bVar1 & 0xdf;
  DAT_00088166 = 0x98;
 }
 return;
}

/* @@ 0xFFF03186 sub_FFF03186 | 10B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF03186(void)
{
 DAT_000088f0 = 0;
 return;
}

/* @@ 0xFFF03190 sub_FFF03190 | 9B | ghidra | callers(3): sub_FFF18866, sub_FFF1A450, sub_FFF39841 */
undefined1 sub_FFF03190(void)
{
 return DAT_000088f0;
}

/* @@ 0xFFF03199 sub_FFF03199 | 9B | ghidra | callers(2): sub_FFF18866, sub_FFF4068F */
void sub_FFF03199(undefined1 param_1)
{
 DAT_000088f0 = param_1;
 return;
}

/* @@ 0xFFF031A2 sub_FFF031A2 | 10B | ghidra | callers(2): sub_FFF39841, sub_FFF406EF */
void sub_FFF031A2(void)
{
 DAT_000088f0 = 0;
 return;
}

/* @@ 0xFFF031AC sub_FFF031AC | 60B | ghidra | callers(2): sub_FFF037BC, sub_FFF104E2 */
undefined1 sub_FFF031AC(char param_1)
{
 undefined1 uVar1;
 uVar1 = 0;
 if ((param_1 == '\0') ||
  ((param_1 == '\x01' &&
   (((&DAT_fff7cc42)[(uint)DAT_00002c14 * 8] == '\n' ||
   ((&DAT_fff7cc42)[(uint)DAT_00002c14 * 8] == '\f')))))) {
  uVar1 = (&DAT_fff7cc42)[(uint)DAT_00002c14 * 8];
 }
 return uVar1;
}

/* @@ 0xFFF031E8 sub_FFF031E8 | 626B | ghidra | callers(1): sub_FFF284F7 | strings: ALC START           ; DRIVE START          */
undefined1 * sub_FFF031E8(void)
{
 byte bVar1;
 bool bVar2;
 byte *pbVar3;
 undefined1 *puVar4;
 char *pcVar5;
 char *pcVar6;
 int iVar7;
 undefined1 *puVar8;
 uint uVar9;
 char cVar11;
 uint uVar10;
 byte abStack_34 [4];
 undefined4 auStack_30 [3];
 byte abStack_24 [4];
 undefined4 auStack_20 [5];
 pbVar3 = abStack_24;
 uVar10 = (uint)DAT_00002c14;
 puVar8 = (undefined1 *)0x0;
 bVar2 = false;
 if ((1 < uVar10) && (uVar10 < 5)) {
  puVar8 = &DAT_fff9dbf8;
  for (iVar7 = 0x18; iVar7 != 0; iVar7 = iVar7 + -1) {
   *pbVar3 = *puVar8;
   pbVar3 = pbVar3 + 1;
   puVar8 = puVar8 + 1;
  }
  puVar8 = (&PTR_DAT_fff7cc44)[(uint)DAT_00002c14 * 2];
  puVar4 = &DAT_000088fc;
  for (iVar7 = 0x15; iVar7 != 0; iVar7 = iVar7 + -1) {
   *puVar4 = *puVar8;
   puVar4 = puVar4 + 1;
   puVar8 = puVar8 + 1;
  }
  uVar10 = (uint)DAT_00002c14;
  pbVar3 = (byte *)auStack_20[(uVar10 - 2) * 2];
  bVar1 = abStack_24[(uVar10 - 2) * 8];
  cVar11 = *pbVar3 / 10 + 0x30;
  (&DAT_000088fc)[bVar1] = cVar11;
  if (cVar11 == '0') {
   (&DAT_000088fc)[bVar1] = 'O';
  }
  cVar11 = *pbVar3 % 10 + 0x30;
  (&DAT_000088fe)[bVar1] = cVar11;
  if (cVar11 == '0') {
   (&DAT_000088fe)[bVar1] = 0x4f;
  }
  puVar8 = &DAT_000088fc;
  bVar2 = true;
 }
 if ((0xc < uVar10) && (uVar10 < 0x11)) {
  puVar8 = (&PTR_DAT_fff7cc44)[uVar10 * 2];
  puVar4 = &DAT_000088fc;
  for (iVar7 = 0x15; iVar7 != 0; iVar7 = iVar7 + -1) {
   *puVar4 = *puVar8;
   puVar4 = puVar4 + 1;
   puVar8 = puVar8 + 1;
  }
  uVar10 = (uint)DAT_00002c14;
  DAT_00008909 = (char)(DAT_00002c20 / 10) + '0';
  if (DAT_00002c20 / 10 == 0) {
   DAT_00008909 = ' ';
  }
  DAT_0000890a = DAT_00002c20 % 10 + 0x30;
  if (DAT_0000890a == '0') {
   DAT_0000890a = 'O';
  }
  puVar8 = &DAT_000088fc;
  bVar2 = true;
 }
 if ((0x4c < uVar10) && (uVar10 < 0x4f)) {
  pbVar3 = (byte *)sub_FFF038F8(DAT_00002c14);
  bVar1 = *pbVar3;
  puVar8 = (&PTR_DAT_fff7cc44)[(uint)DAT_00002c14 * 2];
  puVar4 = &DAT_000088fc;
  for (iVar7 = 0x15; iVar7 != 0; iVar7 = iVar7 + -1) {
   *puVar4 = *puVar8;
   puVar4 = puVar4 + 1;
   puVar8 = puVar8 + 1;
  }
  uVar9 = bVar1 / 100;
  uVar10 = (uint)DAT_00002c14;
  DAT_0000890a = (char)uVar9 + '0';
  if (uVar9 == 0) {
   DAT_0000890a = ' ';
  }
  DAT_0000890b = (char)(((uint)bVar1 % 100) / 10) + '0';
  DAT_0000890d = bVar1 % 10 + 0x30;
  if (DAT_0000890b == '0') {
   DAT_0000890b = 'O';
  }
  if (DAT_0000890d == '0') {
   DAT_0000890d = 'O';
  }
  puVar8 = &DAT_000088fc;
  bVar2 = true;
 }
 if ((0x4f < uVar10) && (uVar10 < 0x55)) {
  pbVar3 = (byte *)sub_FFF038F8(DAT_00002c14);
  uVar10 = ((uint)*pbVar3 * 100) / 0xff;
  puVar8 = (&PTR_DAT_fff7cc44)[(uint)DAT_00002c14 * 2];
  puVar4 = &DAT_000088fc;
  for (iVar7 = 0x15; iVar7 != 0; iVar7 = iVar7 + -1) {
   *puVar4 = *puVar8;
   puVar4 = puVar4 + 1;
   puVar8 = puVar8 + 1;
  }
  DAT_0000890b = (char)(uVar10 / 100) + '0';
  if (uVar10 / 100 == 0) {
   DAT_0000890b = ' ';
  }
  DAT_0000890c = ' ';
  if (uVar10 / 10 != 0) {
   DAT_0000890c = (char)((uVar10 % 100) / 10) + '0';
  }
  DAT_0000890d = (char)uVar10 + (char)(uVar10 / 10) * -10 + '0';
  if (DAT_0000890c == '0') {
   DAT_0000890c = 'O';
  }
  if (DAT_0000890d == '0') {
   DAT_0000890d = 'O';
  }
  puVar8 = &DAT_000088fc;
  bVar2 = true;
 }
 if ((DAT_00002c16 == '\x0f') && (DAT_00002c17 != '\0')) {
  pcVar5 = &DAT_000088fc;
  pcVar6 = "ALC START           ";
  for (iVar7 = 0x15; iVar7 != 0; iVar7 = iVar7 + -1) {
   *pcVar5 = *pcVar6;
   pcVar5 = pcVar5 + 1;
   pcVar6 = pcVar6 + 1;
  }
 }
 else {
  if ((DAT_00002c16 != '\x10') || (DAT_00002c17 == '\0')) {
   if (bVar2) {
    return puVar8;
   }
   return (&PTR_DAT_fff7cc44)[(uint)DAT_00002c14 * 2];
  }
  pcVar5 = &DAT_000088fc;
  pcVar6 = "DRIVE START         ";
  for (iVar7 = 0x15; iVar7 != 0; iVar7 = iVar7 + -1) {
   *pcVar5 = *pcVar6;
   pcVar5 = pcVar5 + 1;
   pcVar6 = pcVar6 + 1;
  }
 }
 return &DAT_000088fc;
}

/* @@ 0xFFF0345A sub_FFF0345A | 21B | ghidra | callers(4): sub_FFF104E2, sub_FFF107BA, sub_FFF1DD75, sub_FFF1E125 */
undefined4 sub_FFF0345A(void)
{
 undefined4 uVar1;
 uVar1 = 1;
 if ((DAT_00002c16 == '\0') && (DAT_00002c18 == '\0')) {
  uVar1 = 0;
 }
 return uVar1;
}

/* @@ 0xFFF0346F sub_FFF0346F | 21B | ghidra | callers(3): sub_FFF107BA, sub_FFF1DD75, sub_FFF1E125 */
undefined4 sub_FFF0346F(void)
{
 undefined4 uVar1;
 uVar1 = 0;
 if ((DAT_00002c16 == '\0') && (DAT_00002c18 != '\0')) {
  uVar1 = 1;
 }
 return uVar1;
}

/* @@ 0xFFF03484 sub_FFF03484 | 49B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF03484(void)
{
 DAT_000088f1 = 0;
 DAT_000088f2 = 0;
 DAT_000088f3 = 0;
 DAT_00002c10 = 0;
 DAT_00002c16 = 0;
 DAT_00002c1d = 0;
 DAT_00002c1e = 0;
 DAT_000088f9 = 0;
 return;
}

/* @@ 0xFFF034B5 sub_FFF034B5 | 121B | ghidra | callers(1): sub_FFF28ED0 */
void sub_FFF034B5(void)
{
 char cVar1;
 if (((DAT_0000b5b8 & 0x40) != 0) != (bool)DAT_000088f1) {
  DAT_000088f1 = DAT_000088f1 ^ 1;
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
 }
 if (((DAT_0000b5b8 & 0x80) != 0) != (bool)DAT_000088f2) {
  DAT_000088f2 = DAT_000088f2 ^ 1;
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
 }
 cVar1 = '\0';
 if ((DAT_0000b5b8 & 2) == 0) {
  if ((DAT_0000b5b6 & 0x20) == 0) {
   if ((DAT_0000b5b6 & 0x40) == 0) {
    if ((DAT_0000b5b6 & 0x80) != 0) {
     cVar1 = '\x04';
    }
   }
   else {
    cVar1 = '\x03';
   }
  }
  else {
   cVar1 = '\x02';
  }
 }
 else {
  cVar1 = '\x01';
 }
 if (cVar1 != DAT_000088f3) {
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
  DAT_000088f3 = cVar1;
 }
 return;
}

/* @@ 0xFFF0352E sub_FFF0352E | 32B | ghidra | callers(0):  */
undefined4 sub_FFF0352E(void)
{
 bool bVar1;
 bVar1 = sub_FFF24568();
 if (bVar1) {
  sub_FFF1EC50(sub_FFF0354E,sub_FFF0354E,0x25,0);
 }
 else {
  sub_FFF0354E();
 }
 return 0xf;
}

/* @@ 0xFFF0354E sub_FFF0354E | 68B | ghidra | callers(1): sub_FFF0352E */
undefined4 sub_FFF0354E(void)
{
 char cVar1;
 cVar1 = DAT_0000aafb + '\x01';
 if (DAT_00002c1e != '\0') {
  if (DAT_00002c1e == '\x01') {
   cVar1 = DAT_0000aafb + '\x02';
  }
  else if (DAT_00002c1e == '\x02') {
   cVar1 = DAT_0000aafb + '\x05';
  }
  else if (DAT_00002c1e == '\x03') {
   cVar1 = DAT_0000aafb + '\b';
  }
 }
 sub_FFF03998(cVar1);
 return 0;
}

/* @@ 0xFFF03592 sub_FFF03592 | 32B | ghidra | callers(0):  */
undefined4 sub_FFF03592(void)
{
 bool bVar1;
 bVar1 = sub_FFF24568();
 if (bVar1) {
  sub_FFF1EC50(sub_FFF035B2,sub_FFF035B2,0x25,0);
 }
 else {
  sub_FFF035B2();
 }
 return 0xf;
}

/* @@ 0xFFF035B2 sub_FFF035B2 | 20B | ghidra | callers(1): sub_FFF03592 */
undefined4 sub_FFF035B2(void)
{
 DAT_00002c1e = 3;
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 return 0;
}

/* @@ 0xFFF035C6 sub_FFF035C6 | 32B | ghidra | callers(0):  */
undefined4 sub_FFF035C6(void)
{
 bool bVar1;
 bVar1 = sub_FFF24568();
 if (bVar1) {
  sub_FFF1EC50(sub_FFF035E6,sub_FFF035E6,0x25,0);
 }
 else {
  sub_FFF035E6();
 }
 return 0xf;
}

/* @@ 0xFFF035E6 sub_FFF035E6 | 20B | ghidra | callers(1): sub_FFF035C6 */
undefined4 sub_FFF035E6(void)
{
 DAT_00002c1e = 1;
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 return 0;
}

/* @@ 0xFFF035FA sub_FFF035FA | 32B | ghidra | callers(0):  */
undefined4 sub_FFF035FA(void)
{
 bool bVar1;
 bVar1 = sub_FFF24568();
 if (bVar1) {
  sub_FFF1EC50(sub_FFF0361A,sub_FFF0361A,0x25,0);
 }
 else {
  sub_FFF0361A();
 }
 return 0xf;
}

/* @@ 0xFFF0361A sub_FFF0361A | 20B | ghidra | callers(1): sub_FFF035FA */
undefined4 sub_FFF0361A(void)
{
 DAT_00002c1e = 2;
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 return 0;
}

/* @@ 0xFFF0362E sub_FFF0362E | 28B | ghidra | callers(0):  */
undefined4 sub_FFF0362E(void)
{
 undefined4 uVar1;
 sub_FFF039A5(DAT_0000aafb);
 uVar1 = 0xf;
 if (DAT_00002c10 == '\0') {
  uVar1 = 0x12;
 }
 return uVar1;
}

/* @@ 0xFFF0364A sub_FFF0364A | 22B | ghidra | callers(0):  */
undefined4 sub_FFF0364A(char param_1)
{
 undefined4 uVar1;
 sub_FFF039A5(param_1);
 uVar1 = 1;
 if (DAT_00002c10 == '\0') {
  uVar1 = 0x12;
 }
 return uVar1;
}

/* @@ 0xFFF03660 sub_FFF03660 | 26B | ghidra | callers(3): sub_FFF03664, sub_FFF107BA, sub_FFF1DD75 */
undefined4 sub_FFF03660(void)
{
 undefined4 uVar1;
 uVar1 = sub_FFF0364A('\x01');
 return uVar1;
}

/* @@ 0xFFF03664 sub_FFF03664 | 26B | ghidra | callers(2): sub_FFF107BA, sub_FFF1DD75 */
undefined4 sub_FFF03664(void)
{
 undefined4 uVar1;
 uVar1 = sub_FFF0364A('\0');
 return uVar1;
}

/* @@ 0xFFF03668 sub_FFF03668 | 41B | ghidra | callers(0):  */
undefined4 sub_FFF03668(void)
{
 undefined4 uVar1;
 uVar1 = 0;
 if (DAT_00002c10 != '\0') {
  sub_FFF039D0();
  return 0x12;
 }
 if (DAT_00002c1e != '\0') {
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
  DAT_00002c1e = '\0';
  uVar1 = 0x12;
 }
 return uVar1;
}

/* @@ 0xFFF03691 sub_FFF03691 | 177B | ghidra | callers(0):  */
undefined4 sub_FFF03691(void)
{
 bool bVar2;
 undefined4 uVar1;
 bVar2 = sub_FFF24568();
 if (bVar2) {
  sub_FFF1EC50(sub_FFF036AE,sub_FFF036AE,0x25,0);
  return 0;
 }
 uVar1 = sub_FFF036AE();
 return uVar1;
}

/* @@ 0xFFF036AE sub_FFF036AE | 148B | ghidra | callers(0):  */
undefined4 sub_FFF036AE(void)
{
 char cVar1;
 cVar1 = (&DAT_fff7cc41)[(uint)DAT_00002c14 * 8];
 if (cVar1 != '\0') {
  if (DAT_000088f1 != '\0') {
   if (cVar1 == '\x15') {
    cVar1 = '\x16';
   }
   else if (cVar1 == '\x05') {
    cVar1 = '\x06';
   }
   else if (cVar1 == '\a') {
    cVar1 = '\b';
   }
   else if (cVar1 == '\x18') {
    cVar1 = '\x19';
   }
   else if (cVar1 == '\x1a') {
    cVar1 = '\x1b';
   }
   else if (cVar1 == '\x1c') {
    cVar1 = '\x1d';
   }
  }
  if (DAT_000088f2 != '\0') {
   if (cVar1 == '\x15') {
    cVar1 = '\x16';
   }
   else if (cVar1 == '\x18') {
    cVar1 = '\x19';
   }
  }
  sub_FFF047C3(cVar1,0);
  sub_FFF04789();
  if (DAT_00002c1d == '\0') {
   sub_FFF05BD0(0xf);
  }
 }
 return 0;
}

/* @@ 0xFFF03742 sub_FFF03742 | 15B | ghidra | callers(0):  */
undefined4 sub_FFF03742(void)
{
 sub_FFF05BD0(1);
 sub_FFF1CF2E(2);
 return 0;
}

/* @@ 0xFFF03751 sub_FFF03751 | 67B | ghidra | callers(1): sub_FFF09C87 */
uint sub_FFF03751(ushort param_1)
{
 uint uVar1;
 uVar1 = 1;
 if (DAT_00002c16 == '\0') {
  if (param_1 == 0) {
   DAT_00002c1e = 0;
  }
  uVar1 = sub_FFF1B3FF(param_1,(ushort *)&DAT_fff88234,0xb,&DAT_00002c10,&DAT_00002c12);
  if ((uVar1 & 0xff) == 0) {
   sub_FFF039D9();
  }
 }
 return uVar1 & 0xff;
}

/* @@ 0xFFF03794 sub_FFF03794 | 40B | ghidra | callers(1): sub_FFF09CB5 */
undefined4 sub_FFF03794(void)
{
 undefined4 uVar1;
 uVar1 = 1;
 if ((DAT_00002c16 == '\0') && ((&DAT_fff7cc41)[(uint)DAT_00002c14 * 8] != '\0')) {
  sub_FFF047C3((&DAT_fff7cc41)[(uint)DAT_00002c14 * 8],1);
  uVar1 = 0;
 }
 return uVar1;
}

/* @@ 0xFFF037BC sub_FFF037BC | 316B | ghidra | callers(1): sub_FFF09CC7 */
undefined4 sub_FFF037BC(byte param_1,ushort param_2)
{
 uint uVar1;
 char cVar4;
 undefined1 *puVar2;
 undefined *puVar3;
 undefined1 uVar5;
 undefined4 uVar6;
 uVar1 = (uint)param_2;
 uVar6 = 1;
 if (DAT_00002c16 != '\0') {
  return 1;
 }
 cVar4 = sub_FFF031AC(param_1);
 if (cVar4 == '\0') {
  return 1;
 }
 uVar5 = (undefined1)param_2;
 switch(cVar4) {
 case '\x01':
 case '\x02':
  if (uVar1 == 0) {
   return 1;
  }
  if (0x14 < uVar1) {
   return 1;
  }
  goto LAB_fff038b3;
 case '\x03':
  if (0xff < uVar1) {
   return 1;
  }
  puVar2 = (undefined1 *)sub_FFF038F8(DAT_00002c14);
  *puVar2 = uVar5;
  if (DAT_00002c14 == 9) {
   sub_FFF04A1C(uVar5);
  }
  goto LAB_fff038e7;
 default:
  goto switchD_fff037ef_caseD_4;
 case '\x05':
 case '\b':
 case '\x0e':
  if (0xff < uVar1) {
   return 1;
  }
  puVar2 = (undefined1 *)sub_FFF038F8(DAT_00002c14);
  *puVar2 = uVar5;
  DAT_0000d5ab = DAT_0000d5ab | 0x40;
  break;
 case '\x06':
  if (0xff < uVar1) {
   return 1;
  }
  DAT_0000d5bc = uVar5;
  break;
 case '\a':
  if (0xff < uVar1) {
   return 1;
  }
  DAT_0000d5ab = DAT_0000d5ab | 4;
  DAT_0000d507 = uVar5;
  break;
 case '\t':
 case '\r':
 case '\x0f':
  if (0xff < uVar1) {
   return 1;
  }
  puVar2 = (undefined1 *)sub_FFF038F8(DAT_00002c14);
  *puVar2 = uVar5;
  goto LAB_fff038e7;
 case '\n':
  if (0xff < uVar1) {
   return 1;
  }
  puVar3 = sub_FFF04359((uint)param_1);
  *puVar3 = uVar5;
  DAT_0000d5ab = DAT_0000d5ab | 0x80;
  break;
 case '\v':
  if (0xff < uVar1) {
   return 1;
  }
  DAT_00002c20 = (undefined1)(((((uVar1 & 0xff) * 0x14a) / 0xff) * 10 + 0x62) / 99);
  DAT_0000d5ab = DAT_0000d5ab | 2;
  DAT_00002c21 = uVar5;
  break;
 case '\f':
  if (0xff < uVar1) {
   return 1;
  }
  (&DAT_0000d53f)[param_1] = uVar5;
LAB_fff038e7:
  DAT_0000d5ab = DAT_0000d5ab | 0x20;
  break;
 case '\x10':
  if (0x8a < uVar1) {
   return 1;
  }
LAB_fff038b3:
  puVar2 = (undefined1 *)sub_FFF038F8(DAT_00002c14);
  *puVar2 = uVar5;
 }
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 uVar6 = 0;
switchD_fff037ef_caseD_4:
 return uVar6;
}

/* @@ 0xFFF038F8 sub_FFF038F8 | 29B | ghidra | callers(11): sub_FFF031E8, sub_FFF037BC, sub_FFF03DED, sub_FFF03E32, sub_FFF03EDD */
undefined4 sub_FFF038F8(ushort param_1)
{
 byte *pbVar1;
 pbVar1 = &DAT_fff7d080;
 while( true ) {
  if (*pbVar1 == 0xff) {
   return 0;
  }
  if (*pbVar1 == param_1) break;
  pbVar1 = pbVar1 + 8;
 }
 return *(undefined4 *)(pbVar1 + 4);
}

/* @@ 0xFFF03915 sub_FFF03915 | 29B | ghidra | callers(2): sub_FFF03EDD, sub_FFF03F52 */
undefined4 sub_FFF03915(ushort param_1)
{
 byte *pbVar1;
 pbVar1 = &DAT_fff7d248;
 while( true ) {
  if (*pbVar1 == 0xff) {
   return 0;
  }
  if (*pbVar1 == param_1) break;
  pbVar1 = pbVar1 + 8;
 }
 return *(undefined4 *)(pbVar1 + 4);
}

/* @@ 0xFFF03932 sub_FFF03932 | 71B | ghidra | callers(1): sub_FFF03F52 */
undefined * sub_FFF03932(short param_1)
{
 undefined *puVar1;
 puVar1 = (undefined *)0x0;
 if (param_1 == 0x1c) {
  puVar1 = &DAT_0000d4df;
 }
 else if (param_1 == 0x24) {
  puVar1 = &DAT_0000d4e7;
 }
 else if (param_1 == 0x2c) {
  puVar1 = &DAT_0000d4ef;
 }
 else if (param_1 == 0x3c) {
  puVar1 = &DAT_0000d4f7;
 }
 else if (param_1 == 0x46) {
  puVar1 = &DAT_0000d4ff;
 }
 return puVar1;
}

/* @@ 0xFFF03979 sub_FFF03979 | 21B | ghidra | callers(0):  */
void sub_FFF03979(void)
{
 sub_FFF356FF();
 sub_FFF04A69('\0');
 sub_FFF039A5('\x01');
 sub_FFF05BD0(0x11);
 return;
}

/* @@ 0xFFF0398E sub_FFF0398E | 10B | ghidra | callers(0):  */
void sub_FFF0398E(void)
{
 sub_FFF039D9();
 sub_FFF05BD0(0x10);
 return;
}

/* @@ 0xFFF03998 sub_FFF03998 | 13B | ghidra | callers(1): sub_FFF0354E */
void sub_FFF03998(undefined1 param_1)
{
 DAT_00002c12 = 0;
 DAT_00002c10 = param_1;
 sub_FFF039D9();
 return;
}

/* @@ 0xFFF039A5 sub_FFF039A5 | 43B | ghidra | callers(3): sub_FFF0362E, sub_FFF03660, sub_FFF047FC */
void sub_FFF039A5(char param_1)
{
 ushort uVar1;
 if (param_1 == '\0') {
  uVar1 = DAT_00002c12 - 1;
 }
 else {
  uVar1 = DAT_00002c12 + 1;
 }
 if (*(ushort *)(&DAT_fff88234 + (uint)DAT_00002c10 * 2) < uVar1) {
  sub_FFF039D0();
  return;
 }
 DAT_00002c12 = uVar1;
 sub_FFF039D9();
 return;
}

/* @@ 0xFFF039D0 sub_FFF039D0 | 9B | ghidra | callers(2): sub_FFF03668, sub_FFF039A5 */
void sub_FFF039D0(void)
{
 int iVar1;
 uint uVar2;
 uint uVar3;
 DAT_00002c10 = 0;
 sub_FFF04A25();
 if (DAT_00002c10 == 0) {
  iVar1 = 0;
  DAT_00002c14 = 0;
 }
 else {
  DAT_00002c14 = sub_FFF1B42F((ushort)DAT_00002c10,DAT_00002c12,(short *)&DAT_fff88234);
  iVar1 = (int)DAT_00002c14;
  if ((iVar1 < 0x11) || (0x49 < iVar1)) {
   if ((iVar1 < 0x4a) || (0x54 < iVar1)) {
    if ((iVar1 < 0x55) || (0x6c < iVar1)) {
     DAT_00002c1e = 0;
    }
    else {
     DAT_00002c1e = 3;
    }
   }
   else {
    DAT_00002c1e = 2;
   }
  }
  else {
   DAT_00002c1e = 1;
  }
 }
 if (((DAT_00002c10 != 2) && (DAT_00002c10 != 3)) && (DAT_00002c10 != 4)) {
  if ((iVar1 < 0x50) || (0x54 < iVar1)) goto switchD_fff03aea_caseD_1d;
  if (iVar1 == 0x50) {
   uVar3 = (uint)DAT_0000d47a;
   uVar2 = (uint)DAT_0000d4aa;
  }
  else if (iVar1 == 0x51) {
   uVar3 = (uint)DAT_0000d47b;
   uVar2 = (uint)DAT_0000d4ab;
  }
  else if (iVar1 == 0x52) {
   uVar3 = (uint)DAT_0000d47c;
   uVar2 = (uint)DAT_0000d4ac;
  }
  else if (iVar1 == 0x53) {
   uVar3 = (uint)DAT_0000d47d;
   uVar2 = (uint)DAT_0000d4ad;
  }
  else {
   if (iVar1 != 0x54) goto switchD_fff03aea_caseD_1d;
   uVar3 = (uint)DAT_0000d47e;
   uVar2 = (uint)DAT_0000d4ae;
  }
  goto LAB_fff03c70;
 }
 switch(iVar1) {
 case 0x18:
  DAT_0000d5bc = DAT_0000d46b;
  break;
 case 0x19:
  DAT_0000d5bc = DAT_0000d470;
  break;
 case 0x1a:
  DAT_0000d5bc = DAT_0000d4a7;
  break;
 case 0x1b:
  DAT_0000d5bc = DAT_0000d475;
  break;
 case 0x1c:
  DAT_0000d5bc = DAT_0000d47a;
  break;
 case 0x1e:
  uVar3 = (uint)DAT_0000d47a;
  uVar2 = (uint)DAT_0000d4af;
  goto LAB_fff03c70;
 case 0x20:
  DAT_0000d5bc = DAT_0000d46c;
  break;
 case 0x21:
  DAT_0000d5bc = DAT_0000d471;
  break;
 case 0x22:
  DAT_0000d5bc = DAT_0000d4a8;
  break;
 case 0x23:
  DAT_0000d5bc = DAT_0000d476;
  break;
 case 0x24:
  DAT_0000d5bc = DAT_0000d47b;
  break;
 case 0x26:
  uVar3 = (uint)DAT_0000d47b;
  uVar2 = (uint)DAT_0000d4b0;
  goto LAB_fff03c70;
 case 0x28:
  DAT_0000d5bc = DAT_0000d46d;
  break;
 case 0x29:
  DAT_0000d5bc = DAT_0000d472;
  break;
 case 0x2a:
  DAT_0000d5bc = DAT_0000d4a9;
  break;
 case 0x2b:
  DAT_0000d5bc = DAT_0000d477;
  break;
 case 0x2c:
  DAT_0000d5bc = DAT_0000d47c;
  break;
 case 0x2e:
  uVar3 = (uint)DAT_0000d47c;
  uVar2 = (uint)DAT_0000d4b1;
LAB_fff03c70:
  DAT_0000d5bc = (byte)((uVar3 * uVar2) / 0xff);
  break;
 case 0x39:
  DAT_0000d5bc = DAT_0000d46e;
  break;
 case 0x3a:
  DAT_0000d5bc = DAT_0000d473;
  break;
 case 0x3b:
  DAT_0000d5bc = DAT_0000d478;
  break;
 case 0x3c:
  DAT_0000d5bc = DAT_0000d47d;
  break;
 case 0x43:
  DAT_0000d5bc = DAT_0000d46f;
  break;
 case 0x44:
  DAT_0000d5bc = DAT_0000d474;
  break;
 case 0x45:
  DAT_0000d5bc = DAT_0000d479;
  break;
 case 0x46:
  DAT_0000d5bc = DAT_0000d47e;
 }
switchD_fff03aea_caseD_1d:
 DAT_00002c1c = (&DAT_fff7cc40)[iVar1 * 8];
 sub_FFF04829((uint)DAT_00002c1c);
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 sub_FFF047E9();
 return;
}

/* @@ 0xFFF039D9 sub_FFF039D9 | 774B | ghidra | callers(5): sub_FFF03751, sub_FFF03998, sub_FFF039A5, sub_FFF047FC, sub_FFF1C0A5 */
void sub_FFF039D9(void)
{
 int iVar1;
 uint uVar2;
 uint uVar3;
 sub_FFF04A25();
 if (DAT_00002c10 == 0) {
  iVar1 = 0;
  DAT_00002c14 = 0;
 }
 else {
  DAT_00002c14 = sub_FFF1B42F((ushort)DAT_00002c10,DAT_00002c12,(short *)&DAT_fff88234);
  iVar1 = (int)DAT_00002c14;
  if ((iVar1 < 0x11) || (0x49 < iVar1)) {
   if ((iVar1 < 0x4a) || (0x54 < iVar1)) {
    if ((iVar1 < 0x55) || (0x6c < iVar1)) {
     DAT_00002c1e = 0;
    }
    else {
     DAT_00002c1e = 3;
    }
   }
   else {
    DAT_00002c1e = 2;
   }
  }
  else {
   DAT_00002c1e = 1;
  }
 }
 if (((DAT_00002c10 != 2) && (DAT_00002c10 != 3)) && (DAT_00002c10 != 4)) {
  if ((iVar1 < 0x50) || (0x54 < iVar1)) goto switchD_fff03aea_caseD_1d;
  if (iVar1 == 0x50) {
   uVar3 = (uint)DAT_0000d47a;
   uVar2 = (uint)DAT_0000d4aa;
  }
  else if (iVar1 == 0x51) {
   uVar3 = (uint)DAT_0000d47b;
   uVar2 = (uint)DAT_0000d4ab;
  }
  else if (iVar1 == 0x52) {
   uVar3 = (uint)DAT_0000d47c;
   uVar2 = (uint)DAT_0000d4ac;
  }
  else if (iVar1 == 0x53) {
   uVar3 = (uint)DAT_0000d47d;
   uVar2 = (uint)DAT_0000d4ad;
  }
  else {
   if (iVar1 != 0x54) goto switchD_fff03aea_caseD_1d;
   uVar3 = (uint)DAT_0000d47e;
   uVar2 = (uint)DAT_0000d4ae;
  }
  goto LAB_fff03c70;
 }
 switch(iVar1) {
 case 0x18:
  DAT_0000d5bc = DAT_0000d46b;
  break;
 case 0x19:
  DAT_0000d5bc = DAT_0000d470;
  break;
 case 0x1a:
  DAT_0000d5bc = DAT_0000d4a7;
  break;
 case 0x1b:
  DAT_0000d5bc = DAT_0000d475;
  break;
 case 0x1c:
  DAT_0000d5bc = DAT_0000d47a;
  break;
 case 0x1e:
  uVar3 = (uint)DAT_0000d47a;
  uVar2 = (uint)DAT_0000d4af;
  goto LAB_fff03c70;
 case 0x20:
  DAT_0000d5bc = DAT_0000d46c;
  break;
 case 0x21:
  DAT_0000d5bc = DAT_0000d471;
  break;
 case 0x22:
  DAT_0000d5bc = DAT_0000d4a8;
  break;
 case 0x23:
  DAT_0000d5bc = DAT_0000d476;
  break;
 case 0x24:
  DAT_0000d5bc = DAT_0000d47b;
  break;
 case 0x26:
  uVar3 = (uint)DAT_0000d47b;
  uVar2 = (uint)DAT_0000d4b0;
  goto LAB_fff03c70;
 case 0x28:
  DAT_0000d5bc = DAT_0000d46d;
  break;
 case 0x29:
  DAT_0000d5bc = DAT_0000d472;
  break;
 case 0x2a:
  DAT_0000d5bc = DAT_0000d4a9;
  break;
 case 0x2b:
  DAT_0000d5bc = DAT_0000d477;
  break;
 case 0x2c:
  DAT_0000d5bc = DAT_0000d47c;
  break;
 case 0x2e:
  uVar3 = (uint)DAT_0000d47c;
  uVar2 = (uint)DAT_0000d4b1;
LAB_fff03c70:
  DAT_0000d5bc = (byte)((uVar3 * uVar2) / 0xff);
  break;
 case 0x39:
  DAT_0000d5bc = DAT_0000d46e;
  break;
 case 0x3a:
  DAT_0000d5bc = DAT_0000d473;
  break;
 case 0x3b:
  DAT_0000d5bc = DAT_0000d478;
  break;
 case 0x3c:
  DAT_0000d5bc = DAT_0000d47d;
  break;
 case 0x43:
  DAT_0000d5bc = DAT_0000d46f;
  break;
 case 0x44:
  DAT_0000d5bc = DAT_0000d474;
  break;
 case 0x45:
  DAT_0000d5bc = DAT_0000d479;
  break;
 case 0x46:
  DAT_0000d5bc = DAT_0000d47e;
 }
switchD_fff03aea_caseD_1d:
 DAT_00002c1c = (&DAT_fff7cc40)[iVar1 * 8];
 sub_FFF04829((uint)DAT_00002c1c);
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 sub_FFF047E9();
 return;
}

/* @@ 0xFFF03CDF sub_FFF03CDF | 5B | ghidra | callers(0):  */
void sub_FFF03CDF(void)
{
 sub_FFF047FC('\x01');
 return;
}

/* @@ 0xFFF03CE4 sub_FFF03CE4 | 8B | ghidra | callers(2): sub_FFF03CF4, sub_FFF19352 */
undefined2 sub_FFF03CE4(void)
{
 undefined2 uVar1;
 uVar1 = DAT_00088040;
 return uVar1;
}

/* @@ 0xFFF03CEC sub_FFF03CEC | 8B | ghidra | callers(2): sub_FFF03CF4, sub_FFF03D18 */
undefined2 sub_FFF03CEC(void)
{
 undefined2 uVar1;
 uVar1 = DAT_00088042;
 return uVar1;
}

/* @@ 0xFFF03CF4 sub_FFF03CF4 | 36B | ghidra | callers(0):  */
void sub_FFF03CF4(char param_1)
{
 if (param_1 == '\0') {
  sub_FFF047D4();
  return;
 }
 DAT_0000d455 = sub_FFF03CE4();
 DAT_0000d457 = sub_FFF03CEC();
 sub_FFF047FC('\x01');
 return;
}

/* @@ 0xFFF03D18 sub_FFF03D18 | 213B | ghidra | callers(0):  */
void sub_FFF03D18(char param_1)
{
 uint uVar1;
 char *pcVar2;
 ushort uVar3;
 char cVar4;
 uint uVar5;
 char cVar6;
 uVar5 = DAT_00002c14 - 6 & 0xffff;
 cVar6 = '\0';
 pcVar2 = (&PTR_DAT_fff7d2f0)[uVar5];
 if (param_1 == '\0') {
  *pcVar2 = '\0';
  sub_FFF047D4();
 }
 else if (param_1 == '\x01') {
  if ((&LAB_fff9741f)[uVar5] == '\x01') {
   uVar5 = (uint)DAT_0000d45a + (uint)DAT_0000d45b;
  }
  else if ((&LAB_fff9741f)[uVar5] == '\x02') {
   uVar5 = (uint)DAT_0000d45b;
  }
  else {
   uVar5 = (uint)DAT_0000d459;
  }
  uVar1 = (uint)DAT_0000d457;
  uVar3 = sub_FFF03CEC();
  if ((uint)uVar3 < (uVar1 + (uVar5 * 0x27f6) / 0xce4 & 0xffff)) {
   if (*pcVar2 == -1) {
    cVar6 = '\x02';
   }
   else {
    cVar4 = *pcVar2 + '\x01';
    *pcVar2 = cVar4;
    if (DAT_00002c14 == 9) {
     sub_FFF04A1C(cVar4);
    }
    DAT_00002c1a = 0x14;
    sub_FFF047E9();
    DAT_0000d5ab = DAT_0000d5ab | 0x30;
   }
  }
  else {
   cVar6 = '\x01';
  }
 }
 if (cVar6 != '\0') {
  sub_FFF047FC(cVar6);
 }
 return;
}

/* @@ 0xFFF03DED sub_FFF03DED | 34B | ghidra | callers(0):  */
void sub_FFF03DED(void)
{
 undefined1 uVar1;
 undefined1 *puVar2;
 uVar1 = DAT_00002c21;
 puVar2 = (undefined1 *)sub_FFF038F8(DAT_00002c14);
 *puVar2 = uVar1;
 sub_FFF197E9();
 sub_FFF047FC('\x01');
 return;
}

/* @@ 0xFFF03E0F sub_FFF03E0F | 30B | ghidra | callers(0):  */
void sub_FFF03E0F(void)
{
 if (DAT_00002c14 == 0x12) {
  DAT_0000d469 = sub_FFF356AF();
 }
 sub_FFF047FC('\x01');
 return;
}

/* @@ 0xFFF03E2D sub_FFF03E2D | 5B | ghidra | callers(0):  */
void sub_FFF03E2D(void)
{
 sub_FFF047FC('\x01');
 return;
}

/* @@ 0xFFF03E32 sub_FFF03E32 | 171B | ghidra | callers(0):  */
void sub_FFF03E32(char param_1)
{
 undefined1 uVar1;
 undefined1 *puVar2;
 uVar1 = DAT_00008d87;
 if (param_1 == '\x01') {
  DAT_00002c21 = DAT_00002c21 | DAT_00008d88;
  if ((DAT_00002c21 == 0) || (DAT_00008d88 != 0)) {
   if (DAT_00002c2e < 299) {
    sub_FFF047E9();
    DAT_00002c2e = DAT_00002c2e + 1;
    return;
   }
  }
  else if (DAT_00008d89 == '\0') {
   DAT_00002c20 = '\x01';
   goto LAB_fff03ed7;
  }
  DAT_00002c20 = '\x02';
 }
 else {
  if (param_1 == '\x02') {
   puVar2 = (undefined1 *)sub_FFF038F8(DAT_00002c14);
   *puVar2 = uVar1;
   DAT_00008d85 = 1;
   sub_FFF047FC(DAT_00002c20);
   return;
  }
  DAT_00002c2e = 0;
  DAT_00002c21 = 0;
  DAT_000088f8 = 1;
 }
LAB_fff03ed7:
 sub_FFF047D4();
 return;
}

/* @@ 0xFFF03EDD sub_FFF03EDD | 49B | ghidra | callers(0):  */
void sub_FFF03EDD(void)
{
 undefined2 *puVar1;
 undefined1 *puVar2;
 undefined2 uVar3;
 puVar1 = (undefined2 *)sub_FFF03915(DAT_00002c14);
 puVar2 = (undefined1 *)sub_FFF038F8(DAT_00002c14);
 uVar3 = sub_FFF356AF();
 *puVar1 = uVar3;
 *puVar2 = DAT_0000d5bc;
 sub_FFF047FC('\x01');
 return;
}

/* @@ 0xFFF03F0E sub_FFF03F0E | 68B | ghidra | callers(0):  */
void sub_FFF03F0E(void)
{
 byte bVar1;
 char cVar3;
 byte *pbVar2;
 byte bVar4;
 bVar1 = DAT_0000d5bc;
 cVar3 = '\x02';
 if (DAT_00002c14 == 0x1a) {
  bVar4 = DAT_0000d46b;
 }
 else if (DAT_00002c14 == 0x22) {
  bVar4 = DAT_0000d46c;
 }
 else {
  bVar4 = DAT_0000d46d;
 }
 if (bVar4 < DAT_0000d5bc) {
  pbVar2 = (byte *)sub_FFF038F8(DAT_00002c14);
  *pbVar2 = bVar1;
  cVar3 = '\x01';
 }
 sub_FFF047FC(cVar3);
 return;
}

/* @@ 0xFFF03F52 sub_FFF03F52 | 171B | ghidra | callers(0):  */
void sub_FFF03F52(void)
{
 ushort *puVar1;
 byte *pbVar2;
 ushort uVar4;
 ushort uVar5;
 byte *pbVar3;
 uint uVar6;
 char cVar7;
 cVar7 = '\x02';
 puVar1 = (ushort *)sub_FFF03915(DAT_00002c14);
 pbVar2 = (byte *)sub_FFF038F8(DAT_00002c14);
 uVar4 = sub_FFF356AF();
 uVar6 = (uint)uVar4;
 if ((((DAT_00002c14 == 0x1c) || (DAT_00002c14 == 0x24)) || (DAT_00002c14 == 0x2c)) ||
  ((DAT_00002c14 == 0x3c || (DAT_00002c14 == 0x46)))) {
  uVar6 = (uVar6 * 0x13) / 0x14;
 }
 uVar5 = DAT_00002c14 - 1;
 if (((uVar5 == 0x1a) || (uVar5 == 0x22)) || (uVar5 == 0x2a)) {
  uVar5 = DAT_00002c14 - 2;
 }
 pbVar3 = (byte *)sub_FFF038F8(uVar5);
 if (((uint)puVar1[-1] < (uVar6 & 0xffff)) && (*pbVar3 < DAT_0000d5bc)) {
  *puVar1 = uVar4;
  *pbVar2 = DAT_0000d5bc;
  if ((((DAT_00002c14 == 0x1c) ||
    (((DAT_00002c14 == 0x24 || (DAT_00002c14 == 0x2c)) || (DAT_00002c14 == 0x3c)))) ||
    (DAT_00002c14 == 0x46)) &&
   (puVar1 = (ushort *)sub_FFF03932(DAT_00002c14), puVar1 != (ushort *)0x0)) {
   *puVar1 = uVar4;
   uVar4 = sub_FFF356B7();
   puVar1[1] = uVar4;
  }
  cVar7 = '\x01';
 }
 sub_FFF047FC(cVar7);
 return;
}

/* @@ 0xFFF03FFD sub_FFF03FFD | 5B | ghidra | callers(0):  */
void sub_FFF03FFD(void)
{
 sub_FFF047FC('\x01');
 return;
}

/* @@ 0xFFF04002 sub_FFF04002 | 145B | ghidra | callers(0):  */
void sub_FFF04002(char param_1)
{
 byte bVar1;
 ushort uVar2;
 ushort uVar3;
 char cVar4;
 int iVar5;
 uVar3 = DAT_00002c24;
 uVar2 = DAT_00002c22;
 if (param_1 != '\0') {
  if (param_1 == '\x01') {
   _DAT_00002c20 = sub_FFF356A7();
  }
  else if (param_1 == '\x02') {
   DAT_00002c22 = sub_FFF356A7();
  }
  else {
   if (param_1 != '\x03') {
    if (param_1 != '\x04') {
     return;
    }
    cVar4 = '\x02';
    if ((_DAT_00002c20 < DAT_00002c22) && (DAT_00002c22 < DAT_00002c24)) {
     bVar1 = (&DAT_fff873df)[(uint)DAT_0000d5e8 * 0x10];
     iVar5 = (uint)bVar1 * 4;
     *(ushort *)(&DAT_0000d4b9 + iVar5) = _DAT_00002c20 + 0x5d;
     *(ushort *)(&DAT_0000d4bb + iVar5) = uVar3;
     cVar4 = '\x01';
     (&DAT_0000d4c9)[bVar1] = uVar2;
    }
    sub_FFF047FC(cVar4);
    return;
   }
   DAT_00002c24 = sub_FFF356A7();
  }
 }
 sub_FFF047D4();
 return;
}

/* @@ 0xFFF04093 sub_FFF04093 | 323B | ghidra | callers(0):  */
void sub_FFF04093(uint param_1)
{
 bool bVar1;
 byte *pbVar2;
 byte *pbVar3;
 byte *pbVar4;
 byte *pbVar5;
 ushort uVar7;
 char cVar8;
 undefined1 *puVar6;
 undefined *puVar9;
 undefined1 *puVar10;
 int iVar11;
 ushort uVar12;
 byte local_10 [4];
 pbVar2 = local_10;
 pbVar3 = local_10;
 pbVar4 = local_10;
 pbVar5 = local_10;
 iVar11 = (param_1 & 0xff) * 3;
 if (DAT_00002c14 == 0x32) {
  puVar9 = &DAT_fff970ee + iVar11;
  for (iVar11 = 3; iVar11 != 0; iVar11 = iVar11 + -1) {
   *pbVar2 = *puVar9;
   pbVar2 = pbVar2 + 1;
   puVar9 = puVar9 + 1;
  }
  uVar12 = DAT_0000d4c9;
 }
 else if (DAT_00002c14 == 0x33) {
  puVar6 = (undefined1 *)((int)&PTR_DAT_fff97100 + iVar11);
  for (iVar11 = 3; iVar11 != 0; iVar11 = iVar11 + -1) {
   *pbVar3 = *puVar6;
   pbVar3 = pbVar3 + 1;
   puVar6 = puVar6 + 1;
  }
  uVar12 = DAT_0000d4cb;
 }
 else if (DAT_00002c14 == 0x3e) {
  puVar6 = &LAB_fff97112 + iVar11;
  for (iVar11 = 3; iVar11 != 0; iVar11 = iVar11 + -1) {
   *pbVar4 = *puVar6;
   pbVar4 = pbVar4 + 1;
   puVar6 = puVar6 + 1;
  }
  uVar12 = DAT_0000d4cd;
 }
 else {
  puVar9 = &DAT_fff97124 + iVar11;
  for (iVar11 = 3; iVar11 != 0; iVar11 = iVar11 + -1) {
   *pbVar5 = *puVar9;
   pbVar5 = pbVar5 + 1;
   puVar9 = puVar9 + 1;
  }
  uVar12 = DAT_0000d4cf;
 }
 bVar1 = true;
 if ((param_1 & 0xff) == 0) {
  DAT_00002c20 = '\0';
  puVar10 = &DAT_0000d4d1;
  puVar6 = &DAT_00002c21;
  for (iVar11 = 0xc; iVar11 != 0; iVar11 = iVar11 + -1) {
   *puVar6 = *puVar10;
   puVar6 = puVar6 + 1;
   puVar10 = puVar10 + 1;
  }
 }
 if ((local_10[0] & 0x80) != 0) {
  if (DAT_000088fa == -1) {
   DAT_00002c20 = '\x01';
  }
  else {
   DAT_000088fa = DAT_000088fa + '\x01';
  }
 }
 if ((local_10[0] & 0x40) != 0) {
  uVar7 = sub_FFF356A7();
  if (uVar7 < uVar12) {
   if (DAT_000088fa == -1) {
    DAT_00002c20 = '\x01';
   }
   else {
    DAT_000088fa = DAT_000088fa + '\x01';
    sub_FFF047E9();
    bVar1 = false;
   }
  }
  else {
   (&DAT_00002c21)[(uint)local_10[1] * 3 + (uint)(local_10[2] >> 6)] = DAT_000088fa;
  }
 }
 if (bVar1) {
  if (((local_10[0] & 0x20) != 0) && ((DAT_00002c20 != '\0' || ((local_10[0] & 0x10) != 0)))) {
   cVar8 = '\x02';
   if (DAT_00002c20 == '\0') {
    puVar10 = &DAT_00002c21;
    puVar6 = &DAT_0000d4d1;
    for (iVar11 = 0xc; iVar11 != 0; iVar11 = iVar11 + -1) {
     *puVar6 = *puVar10;
     puVar6 = puVar6 + 1;
     puVar10 = puVar10 + 1;
    }
    cVar8 = '\x01';
   }
   sub_FFF047FC(cVar8);
   return;
  }
  sub_FFF047D4();
 }
 return;
}

/* @@ 0xFFF041D6 sub_FFF041D6 | 100B | ghidra | callers(0):  */
void sub_FFF041D6(char param_1)
{
 uint uVar1;
 ushort uVar2;
 char cVar3;
 uVar2 = DAT_00002c22;
 if (param_1 != '\0') {
  if (param_1 != '\x01') {
   if (param_1 != '\x02') {
    return;
   }
   uVar1 = (uint)(byte)(&DAT_fff873de)[(uint)DAT_0000d5e8 * 0x10];
   cVar3 = '\x02';
   if ((ushort)(&DAT_0000d4e1)[uVar1 * 4] < DAT_00002c22) {
    (&DAT_0000d4e3)[uVar1 * 4] = _DAT_00002c20;
    (&DAT_0000d4e5)[uVar1 * 4] = uVar2;
    cVar3 = '\x01';
   }
   sub_FFF047FC(cVar3);
   return;
  }
  _DAT_00002c20 = sub_FFF356AF();
  DAT_00002c22 = sub_FFF356B7();
 }
 sub_FFF047D4();
 return;
}

/* @@ 0xFFF0423A sub_FFF0423A | 117B | ghidra | callers(0):  */
void sub_FFF0423A(char param_1)
{
 char cVar1;
 if (param_1 != '\0') {
  if (param_1 == '\x01') {
   _DAT_00002c20 = sub_FFF356AF();
   DAT_00002c22 = sub_FFF356B7();
  }
  else {
   if (param_1 != '\x02') {
    if (param_1 == '\x03') {
     cVar1 = '\x02';
     if ((DAT_0000d4e1 < DAT_00002c22) && (DAT_0000d4e9 < DAT_00002c26)) {
      DAT_0000d4e3 = _DAT_00002c20;
      DAT_0000d4e5 = DAT_00002c22;
      DAT_0000d4eb = DAT_00002c24;
      DAT_0000d4ed = DAT_00002c26;
      cVar1 = '\x01';
     }
     sub_FFF047FC(cVar1);
    }
    return;
   }
   DAT_00002c24 = sub_FFF356AF();
   DAT_00002c26 = sub_FFF356B7();
  }
 }
 sub_FFF047D4();
 return;
}

/* @@ 0xFFF042AF sub_FFF042AF | 5B | ghidra | callers(0):  */
void sub_FFF042AF(void)
{
 sub_FFF047FC('\x01');
 return;
}

/* @@ 0xFFF042B4 sub_FFF042B4 | 165B | ghidra | callers(0):  */
void sub_FFF042B4(char param_1)
{
 ushort uVar1;
 uint uVar2;
 undefined *puVar3;
 ushort *puVar4;
 undefined2 *puVar5;
 char cVar6;
 if (param_1 == '\0') {
  sub_FFF047D4();
  return;
 }
 cVar6 = '\x02';
 if ((DAT_0000d5f2 & 0xf) == 9) {
  uVar1 = sub_FFF3569F();
 }
 else {
  uVar1 = sub_FFF35692();
 }
 uVar2 = (uint)DAT_00002c14;
 if ((uVar2 < 0x58) || (0x59 < uVar2)) {
  if ((uVar2 < 0x62) || (99 < uVar2)) {
   if ((uVar2 < 0x68) || (0x69 < uVar2)) {
    uVar2 = uVar2 - 0x6a;
    puVar3 = &DAT_0000d533;
    goto LAB_fff0432c;
   }
   uVar2 = uVar2 - 0x67;
   puVar5 = &DAT_0000d52d;
  }
  else {
   uVar2 = uVar2 - 0x61;
   puVar5 = &DAT_0000d527;
  }
  uVar2 = uVar2 & 0xff;
  puVar4 = puVar5 + uVar2;
 }
 else {
  uVar2 = uVar2 - 0x57;
  puVar3 = &DAT_0000d521;
LAB_fff0432c:
  uVar2 = uVar2 & 0xff;
  puVar4 = (ushort *)(puVar3 + uVar2 * 2);
 }
 if (((uVar2 == 0) && (uVar1 < 0x9b)) || ((uVar2 != 0 && (puVar4[-1] < uVar1)))) {
  *puVar4 = uVar1;
  cVar6 = '\x01';
 }
 sub_FFF047FC(cVar6);
 return;
}

/* @@ 0xFFF04359 sub_FFF04359 | 69B | ghidra | callers(3): sub_FFF037BC, sub_FFF0439E, sub_FFF104E2 */
undefined * sub_FFF04359(uint param_1)
{
 uint uVar1;
 uint uVar2;
 uVar1 = (uint)DAT_00002c14;
 if ((uVar1 < 0x5a) || (0x5f < uVar1)) {
  uVar1 = uVar1 - 100;
  uVar2 = 2;
 }
 else {
  uVar2 = uVar1 - 0x5a & 0xff;
  uVar1 = uVar2 % 3;
  uVar2 = uVar2 / 3;
 }
 return &DAT_0000d50e + uVar2 * 6 + (param_1 & 0xff) * 3 + (uVar1 & 0xff);
}

/* @@ 0xFFF0439E sub_FFF0439E | 352B | ghidra | callers(0):  */
void sub_FFF0439E(char param_1)
{
 byte bVar1;
 uint uVar2;
 bool bVar3;
 bool bVar4;
 undefined1 uVar5;
 ushort uVar7;
 undefined *puVar6;
 char cVar8;
 int iVar9;
 uint uVar10;
 byte *pbVar11;
 bVar3 = false;
 bVar4 = false;
 if (param_1 == '\0') {
  DAT_00002c29 = 0;
  puVar6 = sub_FFF04359(0);
  DAT_00002c20 = *puVar6;
  puVar6 = sub_FFF04359(1);
  DAT_00002c21 = *puVar6;
LAB_fff0444c:
  uVar2 = (uint)DAT_00002c29;
  DAT_00002c17 = param_1 + '\x01';
  uVar10 = (uint)(byte)(&DAT_00002c20)[uVar2 & 1];
  iVar9 = uVar10 - 0x10;
  if (uVar2 < 2) {
   iVar9 = uVar10 - 0x40;
  }
  DAT_00002c22._1_1_ = (-1 < iVar9) * (char)iVar9;
  if (uVar2 < 2) {
   uVar10 = uVar10 + 0x40;
  }
  else {
   uVar10 = uVar10 + 0x10;
  }
  DAT_00002c22._0_1_ = (0xff >= uVar10) * (char)uVar10 - (0xff < uVar10);
  DAT_00002c26 = 0;
  DAT_00002c28 = '\0';
  DAT_00002c1a = 100;
  (&DAT_00002c20)[uVar2 & 1] = (byte)DAT_00002c22;
 }
 else {
  pbVar11 = &DAT_00002c20 + (DAT_00002c29 & 1);
  bVar1 = *pbVar11;
  uVar7 = sub_FFF35692();
  if (DAT_00002c26 < uVar7) {
   DAT_00002c28 = '\0';
   DAT_00002c22._1_1_ = bVar1;
   DAT_00002c26 = uVar7;
  }
  else if ((uVar7 < DAT_00002c26) && (DAT_00002c28 == '\0')) {
   DAT_00002c28 = '\x01';
   DAT_00002c24._0_1_ = bVar1;
  }
  uVar2 = (uint)DAT_00002c22._0_1_;
  if (bVar1 < uVar2) {
   uVar10 = bVar1 + 1;
   *pbVar11 = (uVar10 < uVar2) * (char)uVar10 + (uVar10 >= uVar2) * DAT_00002c22._0_1_;
   DAT_00002c1a = 10;
   bVar3 = true;
  }
  else {
   if (DAT_00002c28 == '\0') {
    DAT_00002c24._0_1_ = bVar1;
   }
   *pbVar11 = (byte)((uint)(byte)DAT_00002c22 + (uint)DAT_00002c24._0_1_ >> 1);
   if (DAT_00002c29 != 3) {
    DAT_00002c29 = DAT_00002c29 + 1;
    goto LAB_fff0444c;
   }
   bVar4 = true;
  }
  if (!bVar3) goto LAB_fff044b3;
 }
 uVar5 = DAT_00002c20;
 puVar6 = sub_FFF04359(0);
 *puVar6 = uVar5;
 uVar5 = DAT_00002c21;
 puVar6 = sub_FFF04359(1);
 *puVar6 = uVar5;
 DAT_0000d5ab = DAT_0000d5ab | 0x90;
 sub_FFF047E9();
LAB_fff044b3:
 uVar5 = DAT_00002c20;
 if (bVar4) {
  cVar8 = '\x02';
  if ((DAT_00002c14 < 0x5a) || (0x5f < DAT_00002c14)) {
   iVar9 = 2;
  }
  else {
   iVar9 = 1;
  }
  if (*(ushort *)(&DAT_0000d521 + iVar9 * 6) < DAT_00002c26) {
   puVar6 = sub_FFF04359(0);
   *puVar6 = uVar5;
   uVar5 = DAT_00002c21;
   puVar6 = sub_FFF04359(1);
   *puVar6 = uVar5;
   cVar8 = '\x01';
  }
  sub_FFF047FC(cVar8);
 }
 return;
}

/* @@ 0xFFF044FE sub_FFF044FE | 5B | ghidra | callers(0):  */
void sub_FFF044FE(void)
{
 sub_FFF047FC('\x01');
 return;
}

/* @@ 0xFFF04503 sub_FFF04503 | 308B | ghidra | callers(0):  */
void sub_FFF04503(char param_1)
{
 byte bVar1;
 bool bVar2;
 bool bVar3;
 ushort uVar5;
 uint uVar4;
 char cVar6;
 int iVar7;
 uint uVar8;
 byte *pbVar9;
 bVar2 = false;
 bVar3 = false;
 if (param_1 == '\0') {
  uVar4 = 0;
  DAT_00002c20 = DAT_0000d53f;
  DAT_00002c21 = DAT_0000d540;
  DAT_00002c29 = 0;
LAB_fff045b0:
  uVar8 = (uint)(byte)(&DAT_00002c20)[uVar4 & 1];
  DAT_00002c17 = param_1 + '\x01';
  iVar7 = uVar8 - 0x10;
  if ((uVar4 & 0xff) < 2) {
   iVar7 = 0;
  }
  DAT_00002c22._1_1_ = (-1 < iVar7) * (char)iVar7;
  uVar8 = uVar8 + 0x10;
  if ((uVar4 & 0xff) < 2) {
   uVar8 = 0xff;
  }
  DAT_00002c22._0_1_ = (0xff >= uVar8) * (char)uVar8 - (0xff < uVar8);
  DAT_00002c26 = 0;
  DAT_00002c28 = '\0';
  DAT_00002c1a = 100;
  (&DAT_00002c20)[uVar4 & 1] = (byte)DAT_00002c22;
 }
 else {
  pbVar9 = &DAT_00002c20 + (DAT_00002c29 & 1);
  bVar1 = *pbVar9;
  uVar5 = sub_FFF35692();
  if (DAT_00002c26 < uVar5) {
   DAT_00002c28 = '\0';
   DAT_00002c22._1_1_ = bVar1;
   DAT_00002c26 = uVar5;
  }
  else if ((uVar5 < DAT_00002c26) && (DAT_00002c28 == '\0')) {
   DAT_00002c28 = '\x01';
   DAT_00002c24._0_1_ = bVar1;
  }
  uVar4 = (uint)DAT_00002c22._0_1_;
  if (bVar1 < uVar4) {
   uVar8 = bVar1 + 1;
   *pbVar9 = (uVar8 < uVar4) * (char)uVar8 + (uVar8 >= uVar4) * DAT_00002c22._0_1_;
   DAT_00002c1a = 10;
   bVar2 = true;
  }
  else {
   if (DAT_00002c28 == '\0') {
    DAT_00002c24._0_1_ = bVar1;
   }
   uVar4 = (uint)DAT_00002c29;
   *pbVar9 = (byte)((uint)(byte)DAT_00002c22 + (uint)DAT_00002c24._0_1_ >> 1);
   if (uVar4 != 3) {
    uVar4 = uVar4 + 1;
    DAT_00002c29 = (byte)uVar4;
    goto LAB_fff045b0;
   }
   bVar3 = true;
  }
  if (!bVar2) goto LAB_fff0460e;
 }
 DAT_0000d53f = DAT_00002c20;
 DAT_0000d540 = DAT_00002c21;
 DAT_0000d5ab = DAT_0000d5ab | 0x30;
 sub_FFF047E9();
LAB_fff0460e:
 if (bVar3) {
  cVar6 = '\x02';
  if (DAT_0000d527 < DAT_00002c26) {
   DAT_0000d53f = DAT_00002c20;
   DAT_0000d540 = DAT_00002c21;
   cVar6 = '\x01';
  }
  sub_FFF047FC(cVar6);
 }
 return;
}

/* @@ 0xFFF04637 sub_FFF04637 | 123B | ghidra | callers(0):  */
void sub_FFF04637(char param_1)
{
 char *pcVar1;
 ushort uVar2;
 char cVar3;
 int iVar4;
 pcVar1 = (char *)sub_FFF038F8(DAT_00002c14);
 if (param_1 == '\0') {
  *pcVar1 = '\0';
  DAT_0000d5ab = DAT_0000d5ab | 0x50;
  sub_FFF047D4();
  return;
 }
 iVar4 = 0x3ef;
 if (DAT_00002c14 == 0x13) {
  iVar4 = 0x3e3;
 }
 uVar2 = sub_FFF356AF();
 if ((uint)uVar2 < ((uint)DAT_0000d469 * iVar4) / 1000) {
  if (*pcVar1 != -1) {
   *pcVar1 = *pcVar1 + '\x01';
   DAT_00002c1a = 10;
   sub_FFF047E9();
   DAT_0000d5ab = DAT_0000d5ab | 0x50;
   return;
  }
  cVar3 = '\x02';
 }
 else {
  cVar3 = '\x01';
 }
 sub_FFF047FC(cVar3);
 return;
}

/* @@ 0xFFF046B2 sub_FFF046B2 | 156B | ghidra | callers(0):  */
void sub_FFF046B2(char param_1)
{
 bool bVar1;
 char *pcVar2;
 ushort uVar3;
 char cVar4;
 pcVar2 = (char *)sub_FFF038F8(DAT_00002c14);
 bVar1 = false;
 if (param_1 == '\0') {
  *pcVar2 = '\0';
  _DAT_00002c20 = 0xffff;
  DAT_00002c24._0_1_ = '\0';
  DAT_00002c17 = 1;
 }
 else {
  uVar3 = sub_FFF35692();
  cVar4 = *pcVar2;
  if (uVar3 < DAT_00002c22) {
   _DAT_00002c20 = CONCAT13(cVar4,_DAT_00002c21);
   _DAT_00002c20 = CONCAT22(_DAT_00002c20,uVar3);
   DAT_00002c24._0_1_ = '\0';
LAB_fff0470d:
   cVar4 = *pcVar2;
  }
  else if ((DAT_00002c22 < uVar3) && (DAT_00002c24._0_1_ == '\0')) {
   _DAT_00002c21 = CONCAT12(cVar4,DAT_00002c22);
   DAT_00002c24._0_1_ = '\x01';
   goto LAB_fff0470d;
  }
  if (cVar4 == -1) {
   if (DAT_00002c24._0_1_ == '\0') {
    _DAT_00002c21 = CONCAT12(0xff,DAT_00002c22);
   }
   bVar1 = true;
   goto LAB_fff04733;
  }
  *pcVar2 = cVar4 + '\x01';
 }
 DAT_00002c1a = 100;
 sub_FFF047E9();
 DAT_0000d5ab = DAT_0000d5ab | 0x30;
LAB_fff04733:
 if (bVar1) {
  *pcVar2 = (char)((_DAT_00002c20 >> 0x18) + (_DAT_00002c20 >> 0x10 & 0xff) >> 1);
  sub_FFF047FC('\x01');
 }
 return;
}

/* @@ 0xFFF0474E sub_FFF0474E | 59B | ghidra | callers(0):  */
void sub_FFF0474E(char param_1)
{
 ushort uVar1;
 ushort uVar2;
 char cVar3;
 uVar1 = _DAT_00002c20;
 if (param_1 != '\0') {
  if (param_1 != '\x01') {
   uVar2 = sub_FFF356AF();
   if (uVar2 < uVar1) {
    cVar3 = '\x01';
   }
   else {
    cVar3 = '\x02';
   }
   sub_FFF047FC(cVar3);
   return;
  }
  _DAT_00002c20 = sub_FFF356AF();
 }
 sub_FFF047D4();
 return;
}

