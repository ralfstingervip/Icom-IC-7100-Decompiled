/* @@ 0xFFF29A8D sub_FFF29A8D | 140B | ghidra | callers(2): sub_FFF2A5A1, sub_FFF3F9EA */
void sub_FFF29A8D(char *param_1,uint param_2)
{
 uint uVar1;
 byte bVar2;
 char cVar7;
 int iVar3;
 uint uVar4;
 undefined *puVar5;
 char *pcVar6;
 char *pcVar8;
 byte bVar9;
 cVar7 = sub_FFF29B69();
 iVar3 = cVar7 * 0x50 + ((param_2 & 0xff) + 6) * 8;
 uVar1 = *(uint *)(&DAT_fff851d4 + iVar3);
 bVar9 = (&DAT_fff851d8)[iVar3];
 uVar4 = sub_FFF3F4D5(uVar1);
 puVar5 = sub_FFF29C03(uVar4);
 pcVar8 = "";
 bVar2 = bVar9 >> 4;
 bVar9 = bVar9 & 0xf;
 pcVar6 = param_1;
 for (iVar3 = 0x59; iVar3 != 0; iVar3 = iVar3 + -1) {
  *pcVar6 = *pcVar8;
  pcVar6 = pcVar6 + 1;
  pcVar8 = pcVar8 + 1;
 }
 *(uint *)(param_1 + 0x25) = uVar1;
 *(uint *)(param_1 + 1) = uVar1;
 param_1[0x29] = param_1[0x29] & 0xfU | bVar2 << 4;
 param_1[5] = param_1[5] & 0xfU | bVar2 << 4;
 param_1[0x29] = param_1[0x29] & 0xf0U | bVar9;
 param_1[5] = param_1[5] & 0xf0U | bVar9;
 *(undefined **)(param_1 + 0x2f) = puVar5;
 *(undefined **)(param_1 + 0xb) = puVar5;
 return;
}

/* @@ 0xFFF29B19 sub_FFF29B19 | 15B | ghidra | callers(1): sub_FFF0E601 */
bool sub_FFF29B19(void)
{
 return (DAT_0000af1c & 0x20) != 0;
}

/* @@ 0xFFF29B28 sub_FFF29B28 | 40B | ghidra | callers(3): sub_FFF06B8E, sub_FFF0D035, sub_FFF0D8E7 */
char sub_FFF29B28(void)
{
 char cVar1;
 cVar1 = sub_FFF29B69();
 cVar1 = " CALL Ch         "[cVar1 * 7 + 0x11];
 if ((DAT_0000af1b & 0x20) == 0 || (DAT_0000af1a & 2) == 0) {
  cVar1 = '\0';
 }
 return cVar1;
}

/* @@ 0xFFF29B50 sub_FFF29B50 | 25B | ghidra | callers(2): sub_FFF0698B, sub_FFF06A43 */
undefined1 sub_FFF29B50(uint param_1)
{
 char cVar1;
 cVar1 = sub_FFF29B69();
 return (&DAT_fff9c214)[cVar1 * 7 + (param_1 & 0xff)];
}

/* @@ 0xFFF29B69 sub_FFF29B69 | 33B | ghidra | callers(14): sub_FFF0D035, sub_FFF0D8E7, sub_FFF2997A, sub_FFF299ED, sub_FFF29A8D | strings: 																 */
char sub_FFF29B69(void)
{
 return "\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t"
    [(uint)((DAT_0000af1a & 0x40) != 0) * 0x10 + ((DAT_0000af1a & 0x3f) >> 2)];
}

/* @@ 0xFFF29B8A sub_FFF29B8A | 9B | ghidra | callers(5): sub_FFF08C88, sub_FFF0911D, sub_FFF0D598, sub_FFF2B301, sub_FFF3799D */
bool sub_FFF29B8A(void)
{
 char cVar1;
 cVar1 = sub_FFF29B69();
 return cVar1 == '\x01';
}

/* @@ 0xFFF29B93 sub_FFF29B93 | 9B | ghidra | callers(5): sub_FFF05600, sub_FFF2860D, sub_FFF2864D, sub_FFF28862, sub_FFF2B301 */
bool sub_FFF29B93(void)
{
 char cVar1;
 cVar1 = sub_FFF29B69();
 return cVar1 == '\0';
}

/* @@ 0xFFF29B9C sub_FFF29B9C | 18B | ghidra | callers(3): sub_FFF0D035, sub_FFF0D8E7, sub_FFF29BAE */
byte sub_FFF29B9C(void)
{
 byte bVar1;
 bVar1 = 3;
 if ((DAT_0000af1a & 0x40) != 0) {
  bVar1 = DAT_0000af1b >> 6;
 }
 return bVar1;
}

/* @@ 0xFFF29BAE sub_FFF29BAE | 69B | ghidra | callers(7): sub_FFF08C88, sub_FFF0D035, sub_FFF0D8E7, sub_FFF2B47F, sub_FFF3E8BD */
undefined4 sub_FFF29BAE(void)
{
 char cVar1;
 byte bVar2;
 undefined4 uVar3;
 bool bVar4;
 cVar1 = sub_FFF29B69();
 bVar4 = (DAT_0000af1a & 0x80) != 0;
 uVar3 = 0;
 if ((((cVar1 == '\x02') || (cVar1 == '\x04')) || (cVar1 == '\x05')) && (bVar4)) {
  uVar3 = 1;
 }
 if ((bVar4) && (bVar2 = sub_FFF29B9C(), bVar2 < 2)) {
  uVar3 = 1;
 }
 if (((cVar1 == '\a') || (cVar1 == '\x06')) && ((DAT_0000af1a & 2) != 0)) {
  uVar3 = 0;
 }
 return uVar3;
}

/* @@ 0xFFF29BF3 sub_FFF29BF3 | 13B | ghidra | callers(1): sub_FFF0FB06 */
undefined1 sub_FFF29BF3(void)
{
 char cVar1;
 cVar1 = sub_FFF29B69();
 return (&DAT_fff9c260)[cVar1];
}

/* @@ 0xFFF29C00 sub_FFF29C00 | 3B | ghidra | callers(1): sub_FFF23720 */
undefined4 sub_FFF29C00(void)
{
 return 8;
}

/* @@ 0xFFF29C03 sub_FFF29C03 | 27B | ghidra | callers(11): sub_FFF0698B, sub_FFF06A88, sub_FFF299ED, sub_FFF29A8D, sub_FFF29C1E */
undefined * sub_FFF29C03(uint param_1)
{
 char cVar1;
 cVar1 = sub_FFF29B69();
 return (&PTR_DAT_fff85544)[cVar1 * 3 + (param_1 & 0xff)];
}

/* @@ 0xFFF29C1E sub_FFF29C1E | 61B | ghidra | callers(3): sub_FFF29C5B, sub_FFF51217, sub_FFF51590 */
undefined * sub_FFF29C1E(char param_1)
{
 char cVar2;
 uint uVar1;
 undefined *puVar3;
 if (param_1 == '\x05') {
LAB_fff29c54:
  puVar3 = (undefined *)0x0;
 }
 else {
  cVar2 = sub_FFF29B69();
  if (param_1 == '\0') {
   uVar1 = 0;
  }
  else if (param_1 == '\x01') {
   uVar1 = 1;
  }
  else {
   if (param_1 != '\x02') {
    if (param_1 == '\x03') {
     return *(undefined **)(&DAT_fff855c8 + cVar2 * 4);
    }
    goto LAB_fff29c54;
   }
   uVar1 = 2;
  }
  puVar3 = sub_FFF29C03(uVar1);
 }
 return puVar3;
}

/* @@ 0xFFF29C5B sub_FFF29C5B | 17B | ghidra | callers(2): sub_FFF51217, sub_FFF51590 */
undefined4 sub_FFF29C5B(char param_1)
{
 undefined *puVar1;
 if ((param_1 == '\x05') || (puVar1 = sub_FFF29C1E(param_1), puVar1 == (undefined *)0x0)) {
  return 0;
 }
 return 1;
}

/* @@ 0xFFF29C6C sub_FFF29C6C | 8B | ghidra | callers(1): sub_FFF0C94B */
bool sub_FFF29C6C(byte param_1)
{
 return param_1 < 0xb;
}

/* @@ 0xFFF29C74 sub_FFF29C74 | 8B | ghidra | callers(1): sub_FFF05600 */
bool sub_FFF29C74(char param_1)
{
 return param_1 == '\0';
}

/* @@ 0xFFF29C7C sub_FFF29C7C | 35B | ghidra | callers(1): sub_FFF0C94B */
void sub_FFF29C7C(undefined4 *param_1)
{
 param_1[1] = 0;
 *param_1 = 0;
 param_1[2] = 0x67452301;
 param_1[3] = 0xefcdab89;
 param_1[4] = 0x98badcfe;
 param_1[5] = 0x10325476;
 return;
}

/* @@ 0xFFF29C9F sub_FFF29C9F | 121B | ghidra | callers(2): sub_FFF0C94B, sub_FFF29D18 */
void sub_FFF29C9F(uint *param_1,undefined1 *param_2,uint param_3)
{
 uint uVar1;
 byte bVar2;
 int iVar3;
 uint *puVar4;
 uint uVar5;
 uint *puVar6;
 uint uVar7;
 uint auStack_50 [16];
 uVar1 = *param_1;
 uVar7 = uVar1 + param_3 * 8;
 uVar5 = uVar1 >> 3 & 0x3f;
 if (uVar7 < uVar1) {
  param_1[1] = param_1[1] + 1;
  uVar7 = *param_1 + param_3 * 8;
 }
 *param_1 = uVar7;
 param_1[1] = param_1[1] + (param_3 >> 0x1d);
 while (param_3 != 0) {
  bVar2 = *param_2;
  param_2 = param_2 + 1;
  param_3 = param_3 - 1;
  *(byte *)((int)(param_1 + 6) + uVar5) = bVar2;
  uVar5 = uVar5 + 1;
  if (uVar5 == 0x40) {
   iVar3 = 0x10;
   puVar4 = auStack_50;
   puVar6 = param_1 + 6;
   do {
    *puVar4 = (uint)(byte)*puVar6 << 0x18 | (uint)*(byte *)((int)puVar6 + 2) << 0x10 |
         (uint)*(byte *)((int)puVar6 + 1) << 8 | (uint)*(byte *)puVar6;
    puVar6 = puVar6 + 1;
    iVar3 = iVar3 + -1;
    puVar4 = puVar4 + 1;
   } while (iVar3 != 0);
   sub_FFF29D98((int *)(param_1 + 2),(int *)auStack_50);
   uVar5 = 0;
  }
 }
 return;
}

/* @@ 0xFFF29D18 sub_FFF29D18 | 128B | ghidra | callers(1): sub_FFF0C94B */
void sub_FFF29D18(uint *param_1)
{
 uint *puVar1;
 int iVar2;
 uint *puVar3;
 uint uVar4;
 uint auStack_48 [14];
 uint local_10;
 uint local_c;
 local_10 = *param_1;
 local_c = param_1[1];
 uVar4 = *param_1 >> 3 & 0x3f;
 iVar2 = 0x78;
 if (uVar4 < 0x38) {
  iVar2 = 0x38;
 }
 sub_FFF29C9F(param_1,&DAT_fff9c26b,iVar2 - uVar4);
 puVar3 = param_1 + 6;
 iVar2 = 0xe;
 puVar1 = auStack_48;
 do {
  *puVar1 = (uint)(byte)*puVar3 << 0x18 | (uint)*(byte *)((int)puVar3 + 2) << 0x10 |
       (uint)*(byte *)((int)puVar3 + 1) << 8 | (uint)*(byte *)puVar3;
  puVar3 = puVar3 + 1;
  iVar2 = iVar2 + -1;
  puVar1 = puVar1 + 1;
 } while (iVar2 != 0);
 puVar3 = param_1 + 2;
 sub_FFF29D98((int *)puVar3,(int *)auStack_48);
 iVar2 = 4;
 puVar1 = param_1 + 0x16;
 do {
  *(char *)puVar1 = (char)*puVar3;
  *(char *)((int)puVar1 + 1) = (char)(*puVar3 >> 8);
  *(char *)((int)puVar1 + 2) = (char)(*puVar3 >> 0x10);
  uVar4 = *puVar3;
  puVar3 = puVar3 + 1;
  *(char *)((int)puVar1 + 3) = (char)(uVar4 >> 0x18);
  puVar1 = puVar1 + 1;
  iVar2 = iVar2 + -1;
 } while (iVar2 != 0);
 return;
}

/* @@ 0xFFF29D98 sub_FFF29D98 | 2057B | ghidra | callers(2): sub_FFF29C9F, sub_FFF29D18 */
void sub_FFF29D98(int *param_1,int *param_2)
{
 int iVar1;
 uint uVar2;
 uint uVar3;
 uint uVar4;
 uint uVar5;
 uint uVar6;
 uVar5 = param_1[1];
 uVar4 = param_1[2];
 uVar2 = (uVar5 & uVar4 | ~uVar5 & param_1[3]) + *param_2 + *param_1 + 0xd76aa478;
 uVar2 = (uVar2 * 0x80 | uVar2 >> 0x19) + uVar5;
 uVar3 = (uVar2 & uVar5 | ~uVar2 & uVar4) + param_2[1] + param_1[3] + 0xe8c7b756;
 uVar6 = (uVar3 * 0x1000 | uVar3 >> 0x14) + uVar2;
 uVar4 = (uVar6 & uVar2 | ~uVar6 & uVar5) + param_2[2] + uVar4 + 0x242070db;
 uVar3 = (uVar4 * 0x20000 | uVar4 >> 0xf) + uVar6;
 uVar5 = (uVar3 & uVar6 | ~uVar3 & uVar2) + param_2[3] + uVar5 + 0xc1bdceee;
 uVar5 = (uVar5 * 0x400000 | uVar5 >> 10) + uVar3;
 uVar4 = (uVar5 & uVar3 | ~uVar5 & uVar6) + param_2[4] + uVar2 + 0xf57c0faf;
 uVar2 = (uVar4 * 0x80 | uVar4 >> 0x19) + uVar5;
 iVar1 = param_2[5];
 uVar4 = (uVar2 & uVar5 | ~uVar2 & uVar3) + iVar1 + uVar6 + 0x4787c62a;
 uVar6 = (uVar4 >> 0x14 | uVar4 * 0x1000) + uVar2;
 uVar4 = (uVar6 & uVar2 | ~uVar6 & uVar5) + param_2[6] + uVar3 + 0xa8304613;
 uVar4 = (uVar4 * 0x20000 | uVar4 >> 0xf) + uVar6;
 uVar5 = (uVar4 & uVar6 | ~uVar4 & uVar2) + param_2[7] + uVar5 + 0xfd469501;
 uVar5 = (uVar5 >> 10 | uVar5 * 0x400000) + uVar4;
 uVar2 = (uVar5 & uVar4 | ~uVar5 & uVar6) + param_2[8] + uVar2 + 0x698098d8;
 uVar2 = (uVar2 >> 0x19 | uVar2 * 0x80) + uVar5;
 uVar3 = (uVar2 & uVar5 | ~uVar2 & uVar4) + param_2[9] + uVar6 + 0x8b44f7af;
 uVar6 = (uVar3 >> 0x14 | uVar3 * 0x1000) + uVar2;
 uVar4 = ((uint)(&UNK_ffff5bb1 + (uVar6 & uVar2 | ~uVar6 & uVar5) + param_2[10] + uVar4) >> 0xf |
     (int)(&UNK_ffff5bb1 + (uVar6 & uVar2 | ~uVar6 & uVar5) + param_2[10] + uVar4) * 0x20000) +
     uVar6;
 uVar5 = (uVar4 & uVar6 | ~uVar4 & uVar2) + param_2[0xb] + uVar5 + 0x895cd7be;
 uVar3 = (uVar5 * 0x400000 | uVar5 >> 10) + uVar4;
 uVar5 = (uVar3 & uVar4 | ~uVar3 & uVar6) + param_2[0xc] + uVar2 + 0x6b901122;
 uVar5 = (uVar5 * 0x80 | uVar5 >> 0x19) + uVar3;
 uVar2 = (uVar5 & uVar3 | ~uVar5 & uVar4) + param_2[0xd] + uVar6 + 0xfd987193;
 uVar6 = (uVar2 >> 0x14 | uVar2 * 0x1000) + uVar5;
 uVar4 = (uVar6 & uVar5 | ~uVar6 & uVar3) + param_2[0xe] + uVar4 + 0xa679438e;
 uVar4 = (uVar4 >> 0xf | uVar4 * 0x20000) + uVar6;
 uVar2 = (uVar4 & uVar6 | ~uVar4 & uVar5) + param_2[0xf] + uVar3 + 0x49b40821;
 uVar2 = (uVar2 * 0x400000 | uVar2 >> 10) + uVar4;
 uVar5 = (uVar2 & uVar6 | ~uVar6 & uVar4) + param_2[1] + uVar5 + 0xf61e2562;
 uVar5 = (uVar5 >> 0x1b | uVar5 * 0x20) + uVar2;
 uVar3 = (uVar5 & uVar4 | ~uVar4 & uVar2) + param_2[6] + uVar6 + 0xc040b340;
 uVar3 = (uVar3 * 0x200 | uVar3 >> 0x17) + uVar5;
 uVar4 = (uVar3 & uVar2 | ~uVar2 & uVar5) + param_2[0xb] + uVar4 + 0x265e5a51;
 uVar6 = (uVar4 * 0x4000 | uVar4 >> 0x12) + uVar3;
 uVar4 = (uVar6 & uVar5 | ~uVar5 & uVar3) + *param_2 + uVar2 + 0xe9b6c7aa;
 uVar2 = (uVar4 >> 0xc | uVar4 * 0x100000) + uVar6;
 uVar5 = (uVar2 & uVar3 | ~uVar3 & uVar6) + iVar1 + uVar5 + 0xd62f105d;
 uVar4 = (uVar5 * 0x20 | uVar5 >> 0x1b) + uVar2;
 uVar5 = (uVar4 & uVar6 | ~uVar6 & uVar2) + param_2[10] + uVar3 + 0x2441453;
 uVar3 = (uVar5 >> 0x17 | uVar5 * 0x200) + uVar4;
 uVar5 = (uVar3 & uVar2 | ~uVar2 & uVar4) + param_2[0xf] + uVar6 + 0xd8a1e681;
 uVar6 = (uVar5 >> 0x12 | uVar5 * 0x4000) + uVar3;
 uVar5 = (uVar6 & uVar4 | ~uVar4 & uVar3) + param_2[4] + uVar2 + 0xe7d3fbc8;
 uVar5 = (uVar5 * 0x100000 | uVar5 >> 0xc) + uVar6;
 uVar4 = (uVar5 & uVar3 | ~uVar3 & uVar6) + param_2[9] + uVar4 + 0x21e1cde6;
 uVar2 = (uVar4 * 0x20 | uVar4 >> 0x1b) + uVar5;
 uVar4 = (uVar2 & uVar6 | ~uVar6 & uVar5) + param_2[0xe] + uVar3 + 0xc33707d6;
 uVar4 = (uVar4 * 0x200 | uVar4 >> 0x17) + uVar2;
 uVar3 = (uVar4 & uVar5 | ~uVar5 & uVar2) + param_2[3] + uVar6 + 0xf4d50d87;
 uVar3 = (uVar3 >> 0x12 | uVar3 * 0x4000) + uVar4;
 uVar5 = (uVar3 & uVar2 | ~uVar2 & uVar4) + param_2[8] + uVar5 + 0x455a14ed;
 uVar5 = (uVar5 >> 0xc | uVar5 * 0x100000) + uVar3;
 uVar2 = (uVar5 & uVar4 | ~uVar4 & uVar3) + param_2[0xd] + uVar2 + 0xa9e3e905;
 uVar2 = (uVar2 >> 0x1b | uVar2 * 0x20) + uVar5;
 uVar4 = (uVar2 & uVar3 | ~uVar3 & uVar5) + param_2[2] + uVar4 + 0xfcefa3f8;
 uVar6 = (uVar4 * 0x200 | uVar4 >> 0x17) + uVar2;
 uVar4 = (uVar6 & uVar5 | ~uVar5 & uVar2) + param_2[7] + uVar3 + 0x676f02d9;
 uVar4 = (uVar4 * 0x4000 | uVar4 >> 0x12) + uVar6;
 uVar5 = (uVar4 & uVar2 | ~uVar2 & uVar6) + param_2[0xc] + uVar5 + 0x8d2a4c8a;
 uVar3 = (uVar5 * 0x100000 | uVar5 >> 0xc) + uVar4;
 uVar5 = ((int)(&UNK_fffa3942 + (uVar3 ^ uVar4 ^ uVar6) + iVar1 + uVar2) * 0x10 |
     (uint)(&UNK_fffa3942 + (uVar3 ^ uVar4 ^ uVar6) + iVar1 + uVar2) >> 0x1c) + uVar3;
 uVar2 = (uVar5 ^ uVar3 ^ uVar4) + param_2[8] + uVar6 + 0x8771f681;
 uVar6 = (uVar2 * 0x800 | uVar2 >> 0x15) + uVar5;
 uVar4 = (uVar6 ^ uVar5 ^ uVar3) + param_2[0xb] + uVar4 + 0x6d9d6122;
 uVar4 = (uVar4 >> 0x10 | uVar4 * 0x10000) + uVar6;
 uVar2 = (uVar4 ^ uVar6 ^ uVar5) + param_2[0xe] + uVar3 + 0xfde5380c;
 uVar3 = (uVar2 >> 9 | uVar2 * 0x800000) + uVar4;
 uVar5 = (uVar3 ^ uVar4 ^ uVar6) + param_2[1] + uVar5 + 0xa4beea44;
 uVar2 = (uVar5 * 0x10 | uVar5 >> 0x1c) + uVar3;
 uVar5 = (uVar2 ^ uVar3 ^ uVar4) + param_2[4] + uVar6 + 0x4bdecfa9;
 uVar5 = (uVar5 * 0x800 | uVar5 >> 0x15) + uVar2;
 uVar4 = (uVar5 ^ uVar2 ^ uVar3) + param_2[7] + uVar4 + 0xf6bb4b60;
 uVar4 = (uVar4 >> 0x10 | uVar4 * 0x10000) + uVar5;
 uVar3 = (uVar4 ^ uVar5 ^ uVar2) + param_2[10] + uVar3 + 0xbebfbc70;
 uVar3 = (uVar3 * 0x800000 | uVar3 >> 9) + uVar4;
 uVar2 = (uVar3 ^ uVar4 ^ uVar5) + param_2[0xd] + uVar2 + 0x289b7ec6;
 uVar6 = (uVar2 * 0x10 | uVar2 >> 0x1c) + uVar3;
 uVar5 = (uVar6 ^ uVar3 ^ uVar4) + *param_2 + uVar5 + 0xeaa127fa;
 uVar5 = (uVar5 >> 0x15 | uVar5 * 0x800) + uVar6;
 uVar4 = (uVar5 ^ uVar6 ^ uVar3) + param_2[3] + uVar4 + 0xd4ef3085;
 uVar4 = (uVar4 >> 0x10 | uVar4 * 0x10000) + uVar5;
 uVar2 = (uVar4 ^ uVar5 ^ uVar6) + param_2[6] + uVar3 + 0x4881d05;
 uVar2 = (uVar2 * 0x800000 | uVar2 >> 9) + uVar4;
 uVar3 = (uVar2 ^ uVar4 ^ uVar5) + param_2[9] + uVar6 + 0xd9d4d039;
 uVar3 = (uVar3 * 0x10 | uVar3 >> 0x1c) + uVar2;
 uVar5 = (uVar3 ^ uVar2 ^ uVar4) + param_2[0xc] + uVar5 + 0xe6db99e5;
 uVar6 = (uVar5 * 0x800 | uVar5 >> 0x15) + uVar3;
 uVar5 = (uVar6 ^ uVar3 ^ uVar2) + param_2[0xf] + uVar4 + 0x1fa27cf8;
 uVar4 = (uVar5 >> 0x10 | uVar5 * 0x10000) + uVar6;
 uVar5 = (uVar4 ^ uVar6 ^ uVar3) + param_2[2] + uVar2 + 0xc4ac5665;
 uVar2 = (uVar5 >> 9 | uVar5 * 0x800000) + uVar4;
 uVar5 = ((~uVar6 | uVar2) ^ uVar4) + *param_2 + uVar3 + 0xf4292244;
 uVar5 = (uVar5 * 0x40 | uVar5 >> 0x1a) + uVar2;
 uVar3 = ((~uVar4 | uVar5) ^ uVar2) + param_2[7] + uVar6 + 0x432aff97;
 uVar3 = (uVar3 >> 0x16 | uVar3 * 0x400) + uVar5;
 uVar4 = ((~uVar2 | uVar3) ^ uVar5) + param_2[0xe] + uVar4 + 0xab9423a7;
 uVar4 = (uVar4 >> 0x11 | uVar4 * 0x8000) + uVar3;
 uVar2 = ((~uVar5 | uVar4) ^ uVar3) + param_2[5] + uVar2 + 0xfc93a039;
 uVar2 = (uVar2 >> 0xb | uVar2 * 0x200000) + uVar4;
 uVar5 = ((~uVar3 | uVar2) ^ uVar4) + param_2[0xc] + uVar5 + 0x655b59c3;
 uVar5 = (uVar5 >> 0x1a | uVar5 * 0x40) + uVar2;
 uVar3 = ((~uVar4 | uVar5) ^ uVar2) + param_2[3] + uVar3 + 0x8f0ccc92;
 uVar6 = (uVar3 >> 0x16 | uVar3 * 0x400) + uVar5;
 uVar4 = (((~uVar2 | uVar6) ^ uVar5) + param_2[10] + uVar4) - 0x100b83;
 uVar3 = (uVar4 * 0x8000 | uVar4 >> 0x11) + uVar6;
 uVar4 = ((~uVar5 | uVar3) ^ uVar6) + param_2[1] + uVar2 + 0x85845dd1;
 uVar2 = (uVar4 >> 0xb | uVar4 * 0x200000) + uVar3;
 uVar5 = ((~uVar6 | uVar2) ^ uVar3) + param_2[8] + uVar5 + 0x6fa87e4f;
 uVar4 = (uVar5 * 0x40 | uVar5 >> 0x1a) + uVar2;
 uVar5 = ((~uVar3 | uVar4) ^ uVar2) + param_2[0xf] + uVar6 + 0xfe2ce6e0;
 uVar5 = (uVar5 * 0x400 | uVar5 >> 0x16) + uVar4;
 uVar3 = ((~uVar2 | uVar5) ^ uVar4) + param_2[6] + uVar3 + 0xa3014314;
 uVar6 = (uVar3 * 0x8000 | uVar3 >> 0x11) + uVar5;
 uVar2 = ((~uVar4 | uVar6) ^ uVar5) + param_2[0xd] + uVar2 + 0x4e0811a1;
 uVar2 = (uVar2 * 0x200000 | uVar2 >> 0xb) + uVar6;
 uVar4 = ((~uVar5 | uVar2) ^ uVar6) + param_2[4] + uVar4 + 0xf7537e82;
 uVar4 = (uVar4 * 0x40 | uVar4 >> 0x1a) + uVar2;
 uVar5 = ((~uVar6 | uVar4) ^ uVar2) + param_2[0xb] + uVar5 + 0xbd3af235;
 uVar3 = (uVar5 * 0x400 | uVar5 >> 0x16) + uVar4;
 uVar5 = ((~uVar2 | uVar3) ^ uVar4) + param_2[2] + uVar6 + 0x2ad7d2bb;
 uVar5 = (uVar5 * 0x8000 | uVar5 >> 0x11) + uVar3;
 uVar2 = ((~uVar4 | uVar5) ^ uVar3) + param_2[9] + uVar2 + 0xeb86d391;
 *param_1 = *param_1 + uVar4;
 param_1[1] = param_1[1] + (uVar2 * 0x200000 | uVar2 >> 0xb) + uVar5;
 param_1[2] = param_1[2] + uVar5;
 param_1[3] = param_1[3] + uVar3;
 return;
}

/* @@ 0xFFF2A5A1 sub_FFF2A5A1 | 145B | ghidra | callers(1): sub_FFF1C774 */
void sub_FFF2A5A1(void)
{
 undefined *puVar1;
 undefined1 *puVar2;
 int iVar3;
 uint uVar4;
 uVar4 = 0;
 do {
  sub_FFF299ED(&DAT_0000af1f,uVar4);
  puVar1 = sub_FFF2B285(0,uVar4 + 100 & 0xff);
  uVar4 = uVar4 + 1;
  sub_FFF1754D((uint)puVar1,&DAT_0000af1f,0x59);
 } while ((int)uVar4 < 6);
 uVar4 = 0;
 do {
  sub_FFF29A8D(&DAT_0000af1f,uVar4);
  puVar1 = sub_FFF2B285(0,uVar4 + 0x6a & 0xff);
  uVar4 = uVar4 + 1;
  sub_FFF1754D((uint)puVar1,&DAT_0000af1f,0x59);
 } while ((int)uVar4 < 4);
 puVar2 = &DAT_0000b982;
 for (iVar3 = 0x46; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar2 = 0xff;
  puVar2 = puVar2 + 1;
 }
 iVar3 = 10;
 uVar4 = 99;
 do {
  sub_FFF1AAA0(0xb982,uVar4,0);
  uVar4 = uVar4 + 1;
  iVar3 = iVar3 + -1;
 } while (iVar3 != 0);
 puVar2 = &DAT_0000b9c8;
 for (iVar3 = 0x46; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar2 = 0;
  puVar2 = puVar2 + 1;
 }
 puVar2 = &DAT_0000ba0e;
 for (iVar3 = 0x113; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar2 = 0;
  puVar2 = puVar2 + 1;
 }
 return;
}

/* @@ 0xFFF2A632 sub_FFF2A632 | 29B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF2A632(void)
{
 uint uVar1;
 uint uVar2;
 uVar1 = 100;
 do {
  sub_FFF2AFDF(uVar1,0);
  uVar2 = uVar1 + 1;
  sub_FFF2B010(uVar1,0);
  uVar1 = uVar2;
 } while ((int)uVar2 < 0x6e);
 return;
}

/* @@ 0xFFF2A64F sub_FFF2A64F | 65B | ghidra | callers(1): sub_FFF2A690 */
uint sub_FFF2A64F(int param_1,uint param_2)
{
 int iVar1;
 char cVar2;
 uint uVar3;
 uint uVar4;
 uVar4 = param_2 & 0xff;
 for (uVar3 = 0; uVar3 = uVar3 & 0xff, uVar3 < uVar4; uVar3 = uVar3 + 1) {
  iVar1 = sub_FFF1B3E2((byte *)(param_1 + uVar3));
  if (iVar1 != 0) {
   uVar3 = uVar3 + 1;
  }
 }
 if ((uVar4 + 1 & 0xff) <= uVar3) {
  uVar4 = uVar4 - 1;
 }
 cVar2 = sub_FFF2BE21();
 uVar3 = sub_FFF1B387(param_1,uVar4 & 0xff,cVar2);
 if (uVar3 == 0) {
  uVar4 = 0;
 }
 return uVar4 & 0xff;
}

/* @@ 0xFFF2A690 sub_FFF2A690 | 129B | ghidra | callers(1): sub_FFF2A711 | strings:          */
void sub_FFF2A690(undefined1 *param_1)
{
 uint uVar1;
 int iVar2;
 undefined1 *puVar3;
 char *pcVar4;
 undefined4 uVar5;
 char acStack_14 [16];
 sub_FFF4D804(acStack_14,0x10);
 uVar1 = sub_FFF2A64F((int)acStack_14,7);
 if (uVar1 == 0) {
  sub_FFF4D7FE(acStack_14,8);
  uVar5 = 0xfff2a6c2;
  iVar2 = sub_FFF7B5FB(acStack_14,"        ",8);
  if (iVar2 == 0) {
   sub_FFF2509E(acStack_14,DAT_0000d3bf,'\0','\x01',CONCAT13(1,(int3)uVar5));
  }
  uVar1 = 7;
 }
 pcVar4 = acStack_14;
 puVar3 = param_1;
 for (; uVar1 != 0; uVar1 = uVar1 - 1) {
  *puVar3 = *pcVar4;
  puVar3 = puVar3 + 1;
  pcVar4 = pcVar4 + 1;
 }
 sub_FFF4D765(acStack_14,0x10);
 uVar1 = sub_FFF2A64F((int)acStack_14,8);
 if (uVar1 == 0) {
  sub_FFF4D72C(acStack_14,8);
  uVar1 = 8;
 }
 pcVar4 = acStack_14;
 puVar3 = param_1 + 8;
 for (; uVar1 != 0; uVar1 = uVar1 - 1) {
  *puVar3 = *pcVar4;
  puVar3 = puVar3 + 1;
  pcVar4 = pcVar4 + 1;
 }
 return;
}

/* @@ 0xFFF2A711 sub_FFF2A711 | 510B | ghidra | callers(5): sub_FFF07EF7, sub_FFF1F69A, sub_FFF1F737, sub_FFF2207E, sub_FFF220CB */
int sub_FFF2A711(undefined4 param_1,char param_2)
{
 byte bVar1;
 byte bVar4;
 char cVar5;
 undefined4 *puVar2;
 undefined1 *puVar3;
 bool bVar6;
 undefined1 *puVar7;
 undefined4 *puVar8;
 uint *puVar9;
 int iVar10;
 uint uVar11;
 uint uVar12;
 int iVar13;
 undefined4 uVar14;
 iVar13 = 0;
 if (DAT_0000bf33 == '\0') {
  bVar4 = sub_FFF2AB6F();
 }
 else {
  bVar4 = DAT_0000086a;
 }
 uVar12 = (uint)bVar4;
 if (((DAT_0000d408 & 0x80) == 0) && ((DAT_0000d3be & 0x80) == 0)) {
  if ((uVar12 == 0x6a) || (uVar12 == 0x6b)) {
   iVar10 = 2;
   puVar9 = &DAT_0000d3bf;
   do {
    cVar5 = sub_FFF3F4A2(*puVar9);
    if ((cVar5 < '\x17') || ('\x1b' < cVar5)) {
     iVar13 = 1;
    }
    if ((DAT_0000d3be & 0x40) == 0) break;
    puVar9 = puVar9 + 9;
    iVar10 = iVar10 + -1;
   } while (iVar10 != 0);
  }
  else if ((uVar12 == 0x6c) || (uVar12 == 0x6d)) {
   iVar10 = 2;
   puVar9 = &DAT_0000d3bf;
   do {
    cVar5 = sub_FFF3F4A2(*puVar9);
    if ((cVar5 < '\x1c') || ('\x1c' < cVar5)) {
     iVar13 = 1;
    }
    if ((DAT_0000d3be & 0x40) == 0) break;
    puVar9 = puVar9 + 9;
    iVar10 = iVar10 + -1;
   } while (iVar10 != 0);
  }
  if ((iVar13 == 0) && (param_2 == '\0')) {
   if (DAT_0000bf33 == '\0') {
    bVar1 = DAT_0000d40a;
   }
   else {
    bVar1 = DAT_0000086b;
   }
   uVar11 = (uint)bVar1;
   sub_FFF2B094(uVar11,bVar4);
   sub_FFF4C9CA('\0');
   iVar10 = sub_FFF2B06D(bVar4);
   if ((iVar10 == 0) || ((DAT_0000d3be & 0x40) == 0)) {
    DAT_0000d54d = DAT_0000d54d & 0xbf;
    puVar8 = &DAT_0000d3bf + (uint)DAT_0000d5ad * 9;
    puVar2 = &DAT_0000d54e;
    for (iVar10 = 0x24; iVar10 != 0; iVar10 = iVar10 + -1) {
     *(undefined1 *)puVar2 = *(undefined1 *)puVar8;
     puVar2 = (undefined4 *)((int)puVar2 + 1);
     puVar8 = (undefined4 *)((int)puVar8 + 1);
    }
    iVar10 = sub_FFF2B06D(bVar4);
    if ((iVar10 != 0) && (bVar6 = sub_FFF2AF36(uVar11,uVar12), bVar6)) {
     puVar2 = &DAT_0000d54e;
     puVar3 = &DAT_0000d572;
     for (iVar10 = 0x24; iVar10 != 0; iVar10 = iVar10 + -1) {
      *puVar3 = *(undefined1 *)puVar2;
      puVar3 = puVar3 + 1;
      puVar2 = (undefined4 *)((int)puVar2 + 1);
     }
    }
   }
   else {
    puVar7 = &DAT_0000d3be;
    puVar3 = &DAT_0000d54d;
    for (iVar10 = 0x49; iVar10 != 0; iVar10 = iVar10 + -1) {
     *puVar3 = *puVar7;
     puVar3 = puVar3 + 1;
     puVar7 = puVar7 + 1;
    }
   }
   if ((DAT_0000bf33 != '\0') && (bVar6 = sub_FFF2AF36(uVar11,uVar12), bVar6)) {
    puVar3 = &DAT_0000d596;
    for (iVar10 = 0x10; iVar10 != 0; iVar10 = iVar10 + -1) {
     *puVar3 = 0x20;
     puVar3 = puVar3 + 1;
    }
    sub_FFF2A690(&DAT_0000d596);
   }
   if (((DAT_0000bf33 != '\0') && ((DAT_0000d56a & 0x7f) == 0x47)) &&
    (iVar10 = sub_FFF7B5FB(&DAT_0000d56b,&LAB_fff9c2ab,7), iVar10 != 0)) {
    DAT_0000d56a = DAT_0000d56a & 0x80 | 0x20;
    iVar10 = sub_FFF2B06D(bVar4);
    if ((iVar10 != 0) && (bVar6 = sub_FFF2AF36(uVar11,uVar12), bVar6)) {
     DAT_0000d58e = DAT_0000d58e & 0x80 | 0x20;
    }
   }
   uVar14 = 0xfff2a8cd;
   bVar6 = sub_FFF2AF64(uVar11,uVar12);
   sub_FFF2AE7B(uVar11,bVar4,&DAT_0000d54d,0,CONCAT13(bVar6,(int3)uVar14));
   if ((uVar12 == (DAT_0000c100 & 6) + 100) || (uVar12 == (DAT_0000c100 & 6) + 0x65)) {
    sub_FFF3A919();
   }
   DAT_0000d5ab = DAT_0000d5ab | 0x10;
  }
 }
 else {
  iVar13 = 1;
 }
 return iVar13;
}

/* @@ 0xFFF2A90F sub_FFF2A90F | 65B | ghidra | callers(3): sub_FFF2A950, sub_FFF2A98E, sub_FFF38C7F */
void sub_FFF2A90F(byte param_1)
{
 sub_FFF2AF18(param_1);
 if (((DAT_0000d408 & 0x40) != 0) && (param_1 == DAT_0000d409)) {
  sub_FFF3C566();
  sub_FFF3C582();
  sub_FFF3C5A8();
  sub_FFF2ADFE(param_1);
  sub_FFF3EF15();
  sub_FFF6626B();
  sub_FFF6F173();
  sub_FFF688F6();
  sub_FFF140A9();
 }
 return;
}

/* @@ 0xFFF2A950 sub_FFF2A950 | 62B | ghidra | callers(3): sub_FFF07FAC, sub_FFF221A1, sub_FFF221E4 */
undefined4 sub_FFF2A950(char param_1,char param_2)
{
 byte bVar1;
 bVar1 = sub_FFF2AB6F();
 if (((DAT_0000d408 & 0x80) != 0) ||
  (((param_1 == '\0' && ((DAT_0000d408 & 0x40) == 0)) || (99 < bVar1)))) {
  return 1;
 }
 if (param_2 == '\0') {
  sub_FFF2A90F(bVar1);
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
 }
 return 0;
}

/* @@ 0xFFF2A98E sub_FFF2A98E | 62B | ghidra | callers(2): sub_FFF220DD, sub_FFF22147 */
undefined4 sub_FFF2A98E(char param_1,char param_2)
{
 byte bVar1;
 bVar1 = sub_FFF2AB79(param_1);
 if (((DAT_0000d408 & 0x80) != 0) ||
  (((param_1 == '\0' && ((DAT_0000d408 & 0x40) == 0)) || ('c' < (char)bVar1)))) {
  return 1;
 }
 if (param_2 == '\0') {
  sub_FFF2A90F(bVar1);
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
 }
 return 0;
}

/* @@ 0xFFF2A9CC sub_FFF2A9CC | 253B | ghidra | callers(2): sub_FFF07F4C, sub_FFF21F1D */
bool sub_FFF2A9CC(void)
{
 byte bVar2;
 undefined4 *puVar1;
 undefined1 *puVar3;
 undefined4 *puVar4;
 int iVar5;
 bool bVar6;
 if ((DAT_0000d408 & 0x80) == 0) {
  if ((DAT_0000d408 & 0x40) == 0) {
   bVar2 = sub_FFF2AB6F();
   bVar6 = sub_FFF2AF57((uint)bVar2);
   if (!bVar6) {
    sub_FFF2B0F0(bVar2);
    iVar5 = sub_FFF2B06D(bVar2);
    if ((iVar5 == 0) || ((DAT_0000d3be & 0x40) == 0)) {
     sub_FFF3FD54((uint)DAT_0000d5ad);
     puVar1 = &DAT_0000d3bf + (uint)DAT_0000d5ad * 9;
     puVar4 = &DAT_0000d54e;
     for (iVar5 = 0x24; iVar5 != 0; iVar5 = iVar5 + -1) {
      *(undefined1 *)puVar1 = *(undefined1 *)puVar4;
      puVar1 = (undefined4 *)((int)puVar1 + 1);
      puVar4 = (undefined4 *)((int)puVar4 + 1);
     }
    }
    else {
     sub_FFF3FD54(0);
     sub_FFF3FD54(1);
     puVar4 = &DAT_0000d54e;
     puVar1 = &DAT_0000d3bf;
     for (iVar5 = 0x24; iVar5 != 0; iVar5 = iVar5 + -1) {
      *(undefined1 *)puVar1 = *(undefined1 *)puVar4;
      puVar1 = (undefined4 *)((int)puVar1 + 1);
      puVar4 = (undefined4 *)((int)puVar4 + 1);
     }
     puVar3 = &DAT_0000d572;
     puVar1 = &DAT_0000d3e3;
     for (iVar5 = 0x24; iVar5 != 0; iVar5 = iVar5 + -1) {
      *(undefined1 *)puVar1 = *puVar3;
      puVar1 = (undefined4 *)((int)puVar1 + 1);
      puVar3 = puVar3 + 1;
     }
    }
    sub_FFF3EADF('\x01');
    sub_FFF3EF15();
    sub_FFF6626B();
    sub_FFF6F173();
    sub_FFF688F6();
    sub_FFF140A9();
    sub_FFF3C566();
    sub_FFF3C582();
    sub_FFF3C5A8();
   }
  }
  else {
   bVar6 = (DAT_0000d3be & 0x80) != 0;
   if (!bVar6) {
    if ((DAT_0000d3be & 0x40) == 0) {
     sub_FFF3FD80(0);
     puVar4 = &DAT_0000d3bf;
     puVar1 = &DAT_0000d40c;
     for (iVar5 = 0x24; iVar5 != 0; iVar5 = iVar5 + -1) {
      *(undefined1 *)puVar1 = *(undefined1 *)puVar4;
      puVar1 = (undefined4 *)((int)puVar1 + 1);
      puVar4 = (undefined4 *)((int)puVar4 + 1);
     }
    }
    else {
     sub_FFF3FD80(0);
     sub_FFF3FD80(1);
     sub_FFF3EADF('\0');
    }
   }
  }
 }
 else {
  bVar6 = true;
 }
 return bVar6;
}

/* @@ 0xFFF2AAC9 sub_FFF2AAC9 | 96B | ghidra | callers(3): sub_FFF0818E, sub_FFF23411, sub_FFF23449 */
undefined4 sub_FFF2AAC9(char param_1,uint param_2,char param_3)
{
 byte bVar3;
 uint uVar1;
 bool bVar4;
 uint uVar2;
 bVar3 = sub_FFF2AB6F();
 uVar1 = (uint)bVar3;
 if ((((DAT_0000d408 & 0x80) != 0) ||
   (((param_1 == '\0' && ((DAT_0000d408 & 0x40) == 0)) || (99 < uVar1)))) ||
  (bVar4 = sub_FFF2AF57(uVar1), bVar4)) {
  return 1;
 }
 if (param_3 == '\0') {
  uVar2 = param_2 & 0xff;
  if (uVar2 == 2) {
   bVar4 = sub_FFF2AF85(uVar1);
   uVar2 = bVar4 ^ 1;
  }
  sub_FFF2B010(uVar1,uVar2);
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
 }
 return 0;
}

/* @@ 0xFFF2AB29 sub_FFF2AB29 | 70B | ghidra | callers(1): sub_FFF2CDF0 */
undefined4 sub_FFF2AB29(uint param_1,uint param_2,char param_3)
{
 uint uVar1;
 bool bVar3;
 uint uVar2;
 uVar1 = param_1 & 0xff;
 if ((99 < uVar1) || (bVar3 = sub_FFF2AF57(uVar1), bVar3)) {
  return 1;
 }
 if (param_3 == '\0') {
  uVar2 = param_2 & 0xff;
  if (uVar2 == 2) {
   bVar3 = sub_FFF2AF85(uVar1);
   uVar2 = bVar3 ^ 1;
  }
  sub_FFF2B010(uVar1,uVar2);
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
 }
 return 0;
}

/* @@ 0xFFF2AB6F sub_FFF2AB6F | 10B | ghidra | callers(4): sub_FFF2A711, sub_FFF2A950, sub_FFF2A9CC, sub_FFF2AAC9 */
undefined1 sub_FFF2AB6F(void)
{
 return DAT_0000d409;
}

/* @@ 0xFFF2AB79 sub_FFF2AB79 | 29B | ghidra | callers(1): sub_FFF2A98E */
char sub_FFF2AB79(char param_1)
{
 char cVar1;
 if (param_1 == '\x02') {
  cVar1 = (char)DAT_00003420 + '\x01';
 }
 else {
  cVar1 = DAT_0000d409;
 }
 return cVar1;
}

/* @@ 0xFFF2AB96 sub_FFF2AB96 | 191B | ghidra | callers(5): sub_FFF07B3A, sub_FFF07CB4, sub_FFF07E0E, sub_FFF21EF0, sub_FFF21F5D */
void sub_FFF2AB96(char param_1)
{
 byte bVar2;
 undefined1 *puVar1;
 undefined1 *puVar3;
 int iVar4;
 bool bVar5;
 bVar5 = (DAT_0000d408 & 0x80) != 0;
 if (bVar5 != (bool)param_1) {
  if (bVar5) {
   DAT_0000d408 = DAT_0000d408 & 0x7f;
  }
  else {
   DAT_0000d408 = DAT_0000d408 | 0x80;
  }
  sub_FFF368A8();
  if (param_1 == '\0') {
   puVar3 = &DAT_0000bb23;
   puVar1 = &DAT_0000d3be;
   for (iVar4 = 0x49; iVar4 != 0; iVar4 = iVar4 + -1) {
    *puVar1 = *puVar3;
    puVar1 = puVar1 + 1;
    puVar3 = puVar3 + 1;
   }
   puVar1 = &DAT_0000bda3;
   puVar3 = &DAT_0000bdd3;
   for (iVar4 = 0x18; iVar4 != 0; iVar4 = iVar4 + -1) {
    *puVar1 = *puVar3;
    puVar1 = puVar1 + 1;
    puVar3 = puVar3 + 1;
   }
  }
  else {
   puVar3 = &DAT_0000d3be;
   puVar1 = &DAT_0000bb23;
   for (iVar4 = 0x49; iVar4 != 0; iVar4 = iVar4 + -1) {
    *puVar1 = *puVar3;
    puVar1 = puVar1 + 1;
    puVar3 = puVar3 + 1;
   }
   puVar1 = &DAT_0000bdd3;
   puVar3 = &DAT_0000bda3;
   for (iVar4 = 0x18; iVar4 != 0; iVar4 = iVar4 + -1) {
    *puVar1 = *puVar3;
    puVar1 = puVar1 + 1;
    puVar3 = puVar3 + 1;
   }
   iVar4 = sub_FFF3F4D5(DAT_0000bb24);
   if (iVar4 == 2) {
    bVar2 = DAT_0000bb22 + 0x6c;
   }
   else {
    bVar2 = DAT_0000bb21 + 0x6a;
   }
   sub_FFF2ADFE(bVar2);
  }
  sub_FFF3EF15();
  sub_FFF28759('\x01');
  sub_FFF6626B();
  sub_FFF6F173();
  sub_FFF688F6();
  sub_FFF140A9();
  sub_FFF3C566();
  sub_FFF3C582();
  sub_FFF3C5A8();
 }
 return;
}

/* @@ 0xFFF2AC55 sub_FFF2AC55 | 101B | ghidra | callers(5): sub_FFF07B3A, sub_FFF07CB4, sub_FFF07E0E, sub_FFF21EFA, sub_FFF36857 */
void sub_FFF2AC55(byte param_1,char param_2)
{
 if ((param_1 & 1) == 0) {
  DAT_0000d408 = DAT_0000d408 & 0x3f;
 }
 else {
  DAT_0000d408 = DAT_0000d408 & 0x7f | 0x40;
 }
 if (param_1 == 0) {
  sub_FFF3EAB4();
  if (((DAT_0000d408 & 0x20) != 0) != (bool)param_2) {
   sub_FFF3EB0E();
  }
 }
 else {
  sub_FFF2ADFE(DAT_0000d409);
 }
 sub_FFF3EF15();
 sub_FFF6626B();
 sub_FFF6F173();
 sub_FFF688F6();
 sub_FFF140A9();
 sub_FFF3C566();
 sub_FFF3C582();
 sub_FFF3C5A8();
 return;
}

/* @@ 0xFFF2ACBA sub_FFF2ACBA | 35B | ghidra | callers(3): sub_FFF367FC, sub_FFF36D5D, sub_FFF36D8F */
void sub_FFF2ACBA(byte param_1)
{
 if ((param_1 & 1) == 0) {
  DAT_0000d408 = DAT_0000d408 & 0x3f;
 }
 else {
  DAT_0000d408 = DAT_0000d408 & 0x7f | 0x40;
 }
 if (param_1 == 0) {
  sub_FFF3EAB4();
 }
 else {
  sub_FFF2ADFE(DAT_0000d409);
 }
 sub_FFF3EF15();
 return;
}

/* @@ 0xFFF2ACDD sub_FFF2ACDD | 144B | ghidra | callers(6): sub_FFF07CB4, sub_FFF21C64, sub_FFF223EC, sub_FFF2283B, sub_FFF34127 */
void sub_FFF2ACDD(byte param_1)
{
 DAT_0000d409 = param_1;
 if (DAT_0000c0d9 == 0x16) {
  sub_FFF28759('\x01');
 }
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 if ((DAT_0000d408 & 0x40) != 0) {
  sub_FFF2ADFE(param_1);
  sub_FFF3EF15();
  sub_FFF28759('\x01');
  sub_FFF6626B();
  sub_FFF6F173();
  sub_FFF688F6();
  sub_FFF140A9();
  sub_FFF3C566();
  sub_FFF3C582();
  sub_FFF3C5A8();
 }
 sub_FFF2CDC3();
 return;
}

/* @@ 0xFFF2AD40 sub_FFF2AD40 | 55B | ghidra | callers(2): sub_FFF21C64, sub_FFF223EC */
void sub_FFF2AD40(byte param_1)
{
 if ((DAT_0000d408 & 0x80) == 0) {
  return;
 }
 sub_FFF2ADFE(param_1);
 sub_FFF3EF15();
 sub_FFF28759('\x01');
 sub_FFF6626B();
 sub_FFF6F173();
 sub_FFF688F6();
 sub_FFF140A9();
 sub_FFF3C566();
 sub_FFF3C582();
 sub_FFF3C5A8();
 return;
}

/* @@ 0xFFF2AD77 sub_FFF2AD77 | 13B | ghidra | callers(3): sub_FFF21C64, sub_FFF223EC, sub_FFF3A690 */
byte sub_FFF2AD77(char param_1,uint param_2)
{
 byte bVar1;
 bVar1 = sub_FFF1AC5E(param_1,1,0x6d,param_2 & 0xff);
 return bVar1;
}

/* @@ 0xFFF2AD84 sub_FFF2AD84 | 89B | ghidra | callers(2): sub_FFF07E0E, sub_FFF21D6D */
void sub_FFF2AD84(undefined1 param_1)
{
 DAT_0000d40a = param_1;
 if (DAT_0000c0d9 == 0x16) {
  sub_FFF28759('\x01');
 }
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 if ((DAT_0000d408 & 0x40) == 0) {
  return;
 }
 sub_FFF2ADFE(DAT_0000d409);
 sub_FFF3EF15();
 sub_FFF6626B();
 sub_FFF6F173();
 sub_FFF688F6();
 sub_FFF140A9();
 sub_FFF3C566();
 sub_FFF3C582();
 sub_FFF3C5A8();
 return;
}

/* @@ 0xFFF2ADDD sub_FFF2ADDD | 33B | ghidra | callers(1): sub_FFF21D6D */
byte sub_FFF2ADDD(char param_1,char param_2)
{
 byte bVar1;
 if (param_2 != '\0') {
  bVar1 = param_1 + 1;
  if (4 < bVar1) {
   bVar1 = 0;
  }
  return bVar1;
 }
 if (param_1 == '\0') {
  bVar1 = 4;
 }
 else {
  bVar1 = param_1 - 1;
 }
 return bVar1;
}

/* @@ 0xFFF2ADFE sub_FFF2ADFE | 125B | ghidra | callers(7): sub_FFF2A90F, sub_FFF2AB96, sub_FFF2AC55, sub_FFF2ACBA, sub_FFF2ACDD */
void sub_FFF2ADFE(byte param_1)
{
 undefined4 *puVar1;
 bool bVar2;
 undefined4 *puVar3;
 undefined1 *puVar4;
 int iVar5;
 sub_FFF2B0F0(param_1);
 DAT_0000d3be = DAT_0000d54d;
 puVar3 = &DAT_0000d54e;
 puVar1 = &DAT_0000d3bf;
 for (iVar5 = 0x24; iVar5 != 0; iVar5 = iVar5 + -1) {
  *(undefined1 *)puVar1 = *(undefined1 *)puVar3;
  puVar1 = (undefined4 *)((int)puVar1 + 1);
  puVar3 = (undefined4 *)((int)puVar3 + 1);
 }
 iVar5 = sub_FFF2B06D(param_1);
 if (iVar5 != 0) {
  puVar4 = &DAT_0000d572;
  puVar1 = &DAT_0000d3e3;
  for (iVar5 = 0x24; iVar5 != 0; iVar5 = iVar5 + -1) {
   *(undefined1 *)puVar1 = *puVar4;
   puVar1 = (undefined4 *)((int)puVar1 + 1);
   puVar4 = puVar4 + 1;
  }
 }
 bVar2 = sub_FFF2AF57((uint)param_1);
 if (bVar2) {
  DAT_0000d3be = DAT_0000d3be | 0x80;
 }
 else {
  DAT_0000d3be = DAT_0000d3be & 0x7f;
 }
 if ((DAT_0000d3be & 0x80) == 0) {
  sub_FFF2997A(&DAT_0000bda3);
  sub_FFF2997A((undefined1 *)&DAT_0000bdaf);
  return;
 }
 _DAT_0000bda3 = 0xffffffff;
 DAT_0000bdaf = 0xffffffff;
 return;
}

/* @@ 0xFFF2AE7B sub_FFF2AE7B | 94B | ghidra | callers(5): sub_FFF2A711, sub_FFF2AEF1, sub_FFF2AF18, sub_FFF2D1AC, sub_FFF3F9EA */
void sub_FFF2AE7B(uint param_1,byte param_2,byte *param_3,uint param_4,uint param_5)
{
 uint uVar1;
 uint uVar2;
 byte *pbVar3;
 undefined *puVar4;
 byte *pbVar5;
 int iVar6;
 uVar1 = (uint)param_2;
 uVar2 = param_1 & 0xff;
 if ((uVar1 == DAT_0000d5a6) && (uVar2 == DAT_0000d5a7)) {
  pbVar3 = &DAT_0000d54d;
  pbVar5 = param_3;
  for (iVar6 = 0x59; iVar6 != 0; iVar6 = iVar6 + -1) {
   *pbVar3 = *pbVar5;
   pbVar3 = pbVar3 + 1;
   pbVar5 = pbVar5 + 1;
  }
 }
 puVar4 = sub_FFF2B285(uVar2,uVar1);
 sub_FFF1754D((uint)puVar4,param_3,0x59);
 sub_FFF2AFBF(uVar2,uVar1,param_4 & 0xff);
 sub_FFF2AFF0(uVar2,uVar1,param_5 >> 0x18);
 sub_FFF2B021(uVar2,param_2,param_3[5] & 0xf);
 return;
}

/* @@ 0xFFF2AED9 sub_FFF2AED9 | 24B | ghidra | callers(0):  */
void sub_FFF2AED9(byte param_1,byte *param_2,uint param_3,undefined1 param_4)
{
 undefined3 in_stack_fffffffd;
 sub_FFF2AE7B((uint)DAT_0000d40a,param_1,param_2,param_3 & 0xff,CONCAT13(param_4,in_stack_fffffffd)
       );
 return;
}

/* @@ 0xFFF2AEF1 sub_FFF2AEF1 | 39B | ghidra | callers(1): sub_FFF3F9EA */
void sub_FFF2AEF1(uint param_1,byte param_2)
{
 uint uVar1;
 uVar1 = 0xfff2af01;
 sub_FFF299C5(&DAT_0000af1f);
 sub_FFF2AE7B(param_1 & 0xff,param_2,&DAT_0000af1f,1,uVar1 & 0xffffff);
 return;
}

/* @@ 0xFFF2AF18 sub_FFF2AF18 | 54B | ghidra | callers(1): sub_FFF2A90F */
void sub_FFF2AF18(byte param_1)
{
 sub_FFF299C5(&DAT_0000af1f);
 sub_FFF2AED9(param_1,&DAT_0000af1f,1,0);
 return;
}

/* @@ 0xFFF2AF36 sub_FFF2AF36 | 33B | ghidra | callers(11): sub_FFF0B146, sub_FFF1F761, sub_FFF1F7F5, sub_FFF27052, sub_FFF27237 */
bool sub_FFF2AF36(uint param_1,uint param_2)
{
 bool bVar1;
 if (99 < (param_2 & 0xff)) {
  param_1 = 0;
 }
 bVar1 = sub_FFF1AA89((int)(&DAT_0000b982 + (param_1 & 0xff) * 0xe),(param_2 & 0xff) - 1);
 return bVar1;
}

/* @@ 0xFFF2AF57 sub_FFF2AF57 | 13B | ghidra | callers(10): sub_FFF0551D, sub_FFF223EC, sub_FFF253DE, sub_FFF2A9CC, sub_FFF2AAC9 */
bool sub_FFF2AF57(uint param_1)
{
 bool bVar1;
 bVar1 = sub_FFF2AF36((uint)DAT_0000d40a,param_1 & 0xff);
 return bVar1;
}

/* @@ 0xFFF2AF64 sub_FFF2AF64 | 33B | ghidra | callers(4): sub_FFF0B146, sub_FFF2A711, sub_FFF2AF85, sub_FFF2D1AC */
bool sub_FFF2AF64(uint param_1,uint param_2)
{
 bool bVar1;
 if (99 < (param_2 & 0xff)) {
  param_1 = 0;
 }
 bVar1 = sub_FFF1AA89((int)(&DAT_0000b9c8 + (param_1 & 0xff) * 0xe),(param_2 & 0xff) - 1);
 return bVar1;
}

/* @@ 0xFFF2AF85 sub_FFF2AF85 | 13B | ghidra | callers(6): sub_FFF253DE, sub_FFF27052, sub_FFF27237, sub_FFF2AAC9, sub_FFF2AB29 */
bool sub_FFF2AF85(uint param_1)
{
 bool bVar1;
 bVar1 = sub_FFF2AF64((uint)DAT_0000d40a,param_1 & 0xff);
 return bVar1;
}

/* @@ 0xFFF2AF92 sub_FFF2AF92 | 32B | ghidra | callers(0):  */
uint sub_FFF2AF92(uint param_1,byte param_2)
{
 uint uVar1;
 if (99 < param_2) {
  param_1 = 0;
 }
 uVar1 = sub_FFF1B2E5((int)(&DAT_0000ba0e + (param_1 & 0xff) * 0x37),(uint)(byte)(param_2 - 1));
 return uVar1;
}

/* @@ 0xFFF2AFB2 sub_FFF2AFB2 | 67B | ghidra | callers(1): sub_FFF3A690 */
undefined4 sub_FFF2AFB2(byte param_1)
{
 undefined4 uVar1;
 uVar1 = sub_FFF2AF92((uint)DAT_0000d40a,param_1);
 return uVar1;
}

/* @@ 0xFFF2AFBF sub_FFF2AFBF | 32B | ghidra | callers(3): sub_FFF2AE7B, sub_FFF2AFDF, sub_FFF2B1FC */
void sub_FFF2AFBF(uint param_1,uint param_2,uint param_3)
{
 if (99 < (param_2 & 0xff)) {
  param_1 = 0;
 }
 sub_FFF1AAA0((int)(&DAT_0000b982 + (param_1 & 0xff) * 0xe),(param_2 & 0xff) - 1,param_3 & 0xff);
 return;
}

/* @@ 0xFFF2AFDF sub_FFF2AFDF | 17B | ghidra | callers(1): sub_FFF2A632 */
void sub_FFF2AFDF(uint param_1,uint param_2)
{
 sub_FFF2AFBF((uint)DAT_0000d40a,param_1 & 0xff,param_2 & 0xff);
 return;
}

/* @@ 0xFFF2AFF0 sub_FFF2AFF0 | 32B | ghidra | callers(3): sub_FFF2AE7B, sub_FFF2B010, sub_FFF2B1FC */
void sub_FFF2AFF0(uint param_1,uint param_2,uint param_3)
{
 if (99 < (param_2 & 0xff)) {
  param_1 = 0;
 }
 sub_FFF1AAA0((int)(&DAT_0000b9c8 + (param_1 & 0xff) * 0xe),(param_2 & 0xff) - 1,param_3 & 0xff);
 return;
}

/* @@ 0xFFF2B010 sub_FFF2B010 | 17B | ghidra | callers(3): sub_FFF2A632, sub_FFF2AAC9, sub_FFF2AB29 */
void sub_FFF2B010(uint param_1,uint param_2)
{
 sub_FFF2AFF0((uint)DAT_0000d40a,param_1 & 0xff,param_2 & 0xff);
 return;
}

/* @@ 0xFFF2B021 sub_FFF2B021 | 35B | ghidra | callers(2): sub_FFF2AE7B, sub_FFF2B1FC */
void sub_FFF2B021(uint param_1,byte param_2,byte param_3)
{
 if (99 < param_2) {
  param_1 = 0;
 }
 sub_FFF1B2FB((int)(&DAT_0000ba0e + (param_1 & 0xff) * 0x37),(uint)(byte)(param_2 - 1),param_3);
 return;
}

/* @@ 0xFFF2B044 sub_FFF2B044 | 26B | ghidra | callers(1): sub_FFF2B05E */
void sub_FFF2B044(void)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = &DAT_0000b9c8 + (uint)DAT_0000d40a * 0xe;
 for (iVar2 = 0xe; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 return;
}

/* @@ 0xFFF2B05E sub_FFF2B05E | 15B | ghidra | callers(0):  */
undefined4 sub_FFF2B05E(undefined1 *param_1)
{
 sub_FFF2B044();
 *param_1 = 3;
 return 2;
}

/* @@ 0xFFF2B06D sub_FFF2B06D | 19B | ghidra | callers(7): sub_FFF0894A, sub_FFF0A5E1, sub_FFF0AD93, sub_FFF2A711, sub_FFF2A9CC */
undefined4 sub_FFF2B06D(byte param_1)
{
 undefined4 uVar1;
 uVar1 = 1;
 if ((99 < param_1) && (param_1 < 0x6a)) {
  uVar1 = 0;
 }
 return uVar1;
}

/* @@ 0xFFF2B080 sub_FFF2B080 | 20B | ghidra | callers(2): sub_FFF1B771, sub_FFF1B9B1 */
void sub_FFF2B080(void)
{
 DAT_0000d5a6 = 0xff;
 DAT_0000d5a7 = 0xff;
 return;
}

/* @@ 0xFFF2B094 sub_FFF2B094 | 92B | ghidra | callers(4): sub_FFF2A711, sub_FFF2B0F0, sub_FFF2D13E, sub_FFF2D1AC */
uint sub_FFF2B094(uint param_1,byte param_2)
{
 bool bVar3;
 uint uVar1;
 undefined *puVar2;
 uint uVar4;
 uVar1 = (uint)param_2;
 uVar4 = param_1;
 if (99 < uVar1) {
  uVar4 = 0;
 }
 if ((uVar1 != DAT_0000d5a6) || (uVar4 = uVar4 & 0xff, uVar4 != DAT_0000d5a7)) {
  DAT_0000d5a7 = (byte)uVar4;
  DAT_0000d5a6 = param_2;
  bVar3 = sub_FFF2AF36(uVar4 & 0xff,uVar1);
  if (bVar3) {
   uVar1 = sub_FFF299C5(&DAT_0000d54d);
   return uVar1;
  }
  puVar2 = sub_FFF2B285(uVar4 & 0xff,uVar1);
  bVar3 = sub_FFF175AE((uint)puVar2,&DAT_0000d54d,0x59);
  param_1 = (uint)bVar3;
 }
 return param_1;
}

/* @@ 0xFFF2B0F0 sub_FFF2B0F0 | 13B | ghidra | callers(8): sub_FFF2070A, sub_FFF2652E, sub_FFF27052, sub_FFF27237, sub_FFF2A9CC */
void sub_FFF2B0F0(byte param_1)
{
 sub_FFF2B094((uint)DAT_0000d40a,param_1);
 return;
}

/* @@ 0xFFF2B0FD sub_FFF2B0FD | 137B | ghidra | callers(4): sub_FFF1F761, sub_FFF1F7F5, sub_FFF2B186, sub_FFF3B0A1 */
bool sub_FFF2B0FD(uint param_1,uint param_2)
{
 uint uVar1;
 uint uVar2;
 undefined *puVar3;
 bool bVar4;
 byte local_14 [4];
 byte local_10 [4];
 uVar1 = param_1 & 0xff;
 uVar2 = param_2 & 0xff;
 puVar3 = sub_FFF2B285(uVar1,uVar2);
 sub_FFF175AE((uint)(puVar3 + 1),(undefined1 *)&DAT_00000854,4);
 puVar3 = sub_FFF2B285(uVar1,uVar2);
 sub_FFF175AE((uint)(puVar3 + 5),local_14,1);
 DAT_00000858 = local_14[0] & 0xf;
 puVar3 = sub_FFF2B285(uVar1,uVar2);
 sub_FFF175AE((uint)(puVar3 + 6),local_10,2);
 DAT_00000859 = (local_10[0] & 0x80) != 0;
 puVar3 = sub_FFF2B285(uVar1,uVar2);
 bVar4 = sub_FFF175AE((uint)(puVar3 + 0x49),&DAT_0000085a,0x10);
 return bVar4;
}

/* @@ 0xFFF2B186 sub_FFF2B186 | 14B | ghidra | callers(0):  */
bool sub_FFF2B186(uint param_1)
{
 bool bVar1;
 bVar1 = sub_FFF2B0FD((uint)DAT_0000d40a,param_1 & 0xff);
 return bVar1;
}

/* @@ 0xFFF2B194 sub_FFF2B194 | 57B | ghidra | callers(6): sub_FFF2070A, sub_FFF253DE, sub_FFF2652E, sub_FFF27052, sub_FFF2ACDD */
char sub_FFF2B194(void)
{
 int iVar1;
 char cVar2;
 cVar2 = DAT_0000d409;
 if ((DAT_0000d408 & 0x80) != 0) {
  iVar1 = sub_FFF3F4D5(DAT_0000bb24);
  if (iVar1 == 2) {
   cVar2 = DAT_0000bb22 + 'l';
  }
  else {
   cVar2 = DAT_0000bb21 + 'j';
  }
 }
 return cVar2;
}

/* @@ 0xFFF2B1CD sub_FFF2B1CD | 47B | ghidra | callers(2): sub_FFF0551D, sub_FFF0B146 */
uint sub_FFF2B1CD(uint param_1,uint param_2,undefined1 *param_3)
{
 bool bVar3;
 undefined *puVar1;
 uint uVar2;
 bVar3 = sub_FFF2AF36(param_1 & 0xff,param_2 & 0xff);
 if (bVar3) {
  uVar2 = sub_FFF299C5(param_3);
  return uVar2;
 }
 puVar1 = sub_FFF2B285(param_1 & 0xff,param_2 & 0xff);
 bVar3 = sub_FFF175AE((uint)puVar1,param_3,0x59);
 return (uint)bVar3;
}

/* @@ 0xFFF2B1FC sub_FFF2B1FC | 137B | ghidra | callers(2): sub_FFF0894A, sub_FFF2B25E */
void sub_FFF2B1FC(uint param_1,byte param_2,byte *param_3,uint param_4,uint param_5)
{
 uint uVar1;
 uint uVar2;
 byte *pbVar3;
 undefined *puVar4;
 byte *pbVar5;
 int iVar6;
 uVar1 = (uint)param_2;
 uVar2 = param_1 & 0xff;
 if ((uVar1 == DAT_0000d5a6) && (uVar2 == DAT_0000d5a7)) {
  pbVar3 = &DAT_0000d54d;
  pbVar5 = param_3;
  for (iVar6 = 0x59; iVar6 != 0; iVar6 = iVar6 + -1) {
   *pbVar3 = *pbVar5;
   pbVar3 = pbVar3 + 1;
   pbVar5 = pbVar5 + 1;
  }
 }
 puVar4 = sub_FFF2B285(uVar2,uVar1);
 sub_FFF1754D((uint)puVar4,param_3,0x59);
 sub_FFF2AFBF(uVar2,uVar1,param_4 & 0xff);
 sub_FFF2AFF0(uVar2,uVar1,param_5 >> 0x18);
 sub_FFF2B021(uVar2,param_2,param_3[5] & 0xf);
 sub_FFF3A8AC();
 return;
}

/* @@ 0xFFF2B25E sub_FFF2B25E | 39B | ghidra | callers(1): sub_FFF0894A */
void sub_FFF2B25E(uint param_1,byte param_2)
{
 uint uVar1;
 uVar1 = 0xfff2b26e;
 sub_FFF299C5(&DAT_0000af1f);
 sub_FFF2B1FC(param_1 & 0xff,param_2,&DAT_0000af1f,1,uVar1 & 0xffffff);
 return;
}

/* @@ 0xFFF2B285 sub_FFF2B285 | 62B | ghidra | callers(8): sub_FFF2A5A1, sub_FFF2AE7B, sub_FFF2B094, sub_FFF2B0FD, sub_FFF2B1CD */
undefined * sub_FFF2B285(uint param_1,uint param_2)
{
 uint uVar1;
 int iVar2;
 undefined *puVar3;
 uVar1 = param_2 & 0xff;
 if (uVar1 < 100) {
  iVar2 = (param_1 & 0xff) * 0x226b + (uVar1 - 1) * 0x59;
  puVar3 = (undefined *)0x59c;
 }
 else if (uVar1 < 0x6a) {
  iVar2 = (uVar1 - 100) * 0x59;
  puVar3 = &DAT_0000b1b3;
 }
 else {
  iVar2 = (uVar1 - 0x6a) * 0x59;
  puVar3 = &DAT_0000b3c9;
 }
 return puVar3 + iVar2;
}

/* @@ 0xFFF2B2C3 sub_FFF2B2C3 | 13B | ghidra | callers(0):  */
void sub_FFF2B2C3(uint param_1)
{
 sub_FFF2B285((uint)DAT_0000d40a,param_1 & 0xff);
 return;
}

/* @@ 0xFFF2B2D0 sub_FFF2B2D0 | 49B | ghidra | callers(2): sub_FFF37AFC, sub_FFF522DE */
undefined4 sub_FFF2B2D0(void)
{
 byte bVar1;
 undefined4 uVar2;
 uVar2 = 0;
 if ((DAT_0000bf33 != '\0') || ((bVar1 = sub_FFF36DC8(), bVar1 != 0 && (DAT_0000c103 >> 6 == 2))))
 {
  uVar2 = 1;
 }
 return uVar2;
}

/* @@ 0xFFF2B301 sub_FFF2B301 | 273B | ghidra | callers(2): sub_FFF2B412, sub_FFF38DB3 */
void sub_FFF2B301(uint param_1,char param_2)
{
 bool bVar2;
 bool bVar3;
 undefined4 *puVar1;
 char cVar4;
 undefined1 *puVar5;
 uint uVar6;
 int iVar7;
 uVar6 = param_1 & 0xffff;
 bVar2 = sub_FFF29B93();
 bVar3 = sub_FFF29B8A();
 iVar7 = uVar6 * 0x20;
 puVar1 = (undefined4 *)(&PTR_DAT_fff81d1c)[uVar6 * 8];
 if ((puVar1 != (undefined4 *)0x0) && (uVar6 != 0x100)) {
  if (bVar2) {
   if ((uVar6 == 0x79) || (uVar6 == 0x7a)) goto LAB_fff2b409;
   if (uVar6 == 0x81) {
    *(undefined2 *)puVar1 = 0x6c;
    return;
   }
   if ((uVar6 == 0x96) || (uVar6 == 0xba)) goto LAB_fff2b409;
  }
  if ((bVar3) && ((uVar6 == 0x97 || (uVar6 == 0x98)))) {
LAB_fff2b409:
   *(undefined1 *)puVar1 = 1;
   return;
  }
  if (uVar6 == 0xc0) {
   cVar4 = sub_FFF29B69();
   *(undefined *)puVar1 = (&DAT_fff9c955)[cVar4 * 2];
   return;
  }
  if (uVar6 == 0xc1) {
   cVar4 = sub_FFF29B69();
   *(undefined *)puVar1 = (&DAT_fff9c956)[cVar4 * 2];
   return;
  }
  if (uVar6 != 0x2e) {
   if (uVar6 < 0xa8) {
    if (((uVar6 == 0x12) && ((DAT_0000af1c & 1) != 0)) && ((DAT_0000af1d & 0x80) != 0)) {
     *(undefined1 *)puVar1 = 2;
     return;
    }
   }
   else if (uVar6 < 0xac) {
    sub_FFF4B230((undefined1 *)puVar1,(&DAT_fff81d24)[iVar7]);
    return;
   }
   uVar6 = (uint)(byte)(&DAT_fff81d20)[iVar7];
   if (uVar6 == 1) {
    *(undefined *)puVar1 = (&DAT_fff81d24)[iVar7];
    return;
   }
   if (uVar6 == 2) {
    *(undefined2 *)puVar1 = *(undefined2 *)(&DAT_fff81d24 + iVar7);
    return;
   }
   if (uVar6 == 4) {
    *puVar1 = *(undefined4 *)(&DAT_fff81d24 + iVar7);
    return;
   }
   puVar5 = *(undefined1 **)(&DAT_fff81d24 + iVar7);
   for (; uVar6 != 0; uVar6 = uVar6 - 1) {
    *(undefined1 *)puVar1 = *puVar5;
    puVar1 = (undefined4 *)((int)puVar1 + 1);
    puVar5 = puVar5 + 1;
   }
   return;
  }
  if (param_2 == '\0') {
   *(undefined1 *)puVar1 = DAT_0000d507;
   return;
  }
 }
 return;
}

/* @@ 0xFFF2B412 sub_FFF2B412 | 38B | ghidra | callers(1): sub_FFF1C774 */
void sub_FFF2B412(char param_1)
{
 uint uVar1;
 uint uVar2;
 uVar1 = 0;
 do {
  uVar2 = uVar1 + 1;
  sub_FFF2B301(uVar1,param_1);
  uVar1 = uVar2;
 } while ((int)uVar2 < 0x104);
 DAT_0000c31f = 0;
 sub_FFF2D041(param_1);
 return;
}

/* @@ 0xFFF2B438 sub_FFF2B438 | 29B | ghidra | callers(1): sub_FFF1C774 */
void sub_FFF2B438(void)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = &DAT_0000c4b8;
 for (iVar2 = 0x1a4; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_0000c65c;
 for (iVar2 = 0x13b; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 return;
}

/* @@ 0xFFF2B455 sub_FFF2B455 | 42B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF2B455(void)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = &DAT_0000b167;
 for (iVar2 = 0x10; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 DAT_0000b177 = 0x9999;
 DAT_0000b179 = 0x99;
 DAT_0000b17a = 0x9999;
 DAT_0000b17c = 0x99;
 return;
}

/* @@ 0xFFF2B47F sub_FFF2B47F | 182B | ghidra | callers(2): sub_FFF2B535, sub_FFF2B7B5 */
undefined4 sub_FFF2B47F(char *param_1)
{
 uint uVar1;
 byte bVar3;
 int iVar2;
 if (*param_1 != '\x02') {
  if (*param_1 != '\x01') {
   return 0xff;
  }
  if (*(short *)(param_1 + 1) != 0x6c) {
   return 0xff;
  }
  if (DAT_0000c2b8 == '\0') {
   return 1;
  }
  if (DAT_0000c2b8 == '\x01') {
   return 1;
  }
  return 0;
 }
 uVar1 = (uint)*(ushort *)(param_1 + 1);
 if (uVar1 == 0x79) {
  bVar3 = sub_FFF2BE21();
 }
 else {
  if ((0xe0 < uVar1) && (uVar1 < 0xf3)) {
   bVar3 = sub_FFF3E8B4();
   if (uVar1 - 0xe1 == (uint)bVar3) {
    return 0;
   }
   return 1;
  }
  if (uVar1 == 8) {
   bVar3 = DAT_0000af1a & 0x80;
  }
  else {
   if (uVar1 == 9) {
    iVar2 = sub_FFF29BAE();
    if (iVar2 == 0) {
     return 1;
    }
    return 0;
   }
   if (uVar1 == 0x11) {
    if ((DAT_0000af1c & 1) == 0) {
     return 1;
    }
    if ((DAT_0000af1d & 0x80) == 0) {
     return 0;
    }
    return 1;
   }
   if (uVar1 != 0x12) {
    return 0xff;
   }
   if ((DAT_0000af1c & 1) == 0) {
    return 1;
   }
   bVar3 = DAT_0000af1d & 0x80;
  }
 }
 if (bVar3 == 0) {
  return 1;
 }
 return 0;
}

/* @@ 0xFFF2B535 sub_FFF2B535 | 640B | ghidra | callers(1): sub_FFF2B8AD */
undefined4 sub_FFF2B535(int param_1)
{
 uint uVar1;
 short sVar2;
 char cVar3;
 bool bVar4;
 int iVar5;
 if ((DAT_000036ad == 0x43) &&
  (((uVar1 = sub_FFF6B46F(), uVar1 != 0 || (iVar5 = sub_FFF6B59B(), iVar5 == 0)) &&
   (param_1 == 0)))) {
  return 1;
 }
 if (((DAT_000036ad == 0x44) &&
   ((uVar1 = sub_FFF6B617(), uVar1 != 0 || (iVar5 = sub_FFF6B7AA(), iVar5 == 0)))) &&
  (param_1 == 0)) {
  return 1;
 }
 if ((DAT_000036ad == 0x3f) &&
  ((((DAT_00003422 != 0 || (DAT_00002110 < 0)) || (DAT_00011c58 != '\0')) && (param_1 == 0)))) {
  return 1;
 }
 if ((DAT_000036ad == 0x40) &&
  ((((uVar1 = sub_FFF6B617(), uVar1 != 0 || (DAT_00002110 < 0)) || (DAT_00011c58 != '\0')) &&
   (param_1 == 0)))) {
  return 1;
 }
 if (((DAT_000036ad == 0x47) &&
   (((DAT_0000d3be & 0x40) != 0 ||
   (((byte)(&DAT_0000d3c4)[(uint)DAT_0000d5ad * 0x24] & 7) >> 1 == 0)))) && (param_1 == 1)) {
  return 1;
 }
 if (DAT_000036ad == 0x48) {
  if (DAT_00003422 != 0) {
   if (param_1 == 0) {
    return 1;
   }
   if (param_1 == 1) {
    return 1;
   }
  }
  bVar4 = sub_FFF4C5D2();
  if ((!bVar4) && (param_1 == 1)) {
   return 1;
  }
 }
 if (((DAT_000036ad == 0x54) && (DAT_00003422 != 0)) && (param_1 == 0)) {
  return 1;
 }
 if (DAT_000036ad == 0x59) {
  cVar3 = sub_FFF514B7();
  if (cVar3 == '\0') {
   if (param_1 == 6) {
    return 1;
   }
   if (param_1 == 7) {
    return 1;
   }
   if (param_1 == 8) {
    return 1;
   }
  }
  uVar1 = sub_FFF514C1();
  if (uVar1 == 0) {
   if (param_1 == 10) {
    return 1;
   }
   if (param_1 == 0xb) {
    return 1;
   }
  }
  cVar3 = sub_FFF514AE();
  if ((cVar3 != '\0') && (param_1 == 0xe)) {
   return 1;
  }
 }
 if (DAT_000036ad == 0x5c) {
  cVar3 = sub_FFF514B7();
  if (cVar3 == '\0') {
   if (param_1 == 6) {
    return 1;
   }
   if (param_1 == 7) {
    return 1;
   }
   if (param_1 == 8) {
    return 1;
   }
  }
  uVar1 = sub_FFF514C1();
  if (uVar1 == 0) {
   if (param_1 == 10) {
    return 1;
   }
   if (param_1 == 0xb) {
    return 1;
   }
  }
 }
 if (((DAT_000036ad == 0x58) && (bVar4 = sub_FFF53ED0(), bVar4)) && (param_1 == 3)) {
  return 1;
 }
 if (((DAT_000036ad == 0x52) && (sVar2 = sub_FFF4C767(), sVar2 != 0)) && (param_1 == 0)) {
  return 1;
 }
 if (((DAT_000036ad == 0x4f) && (sVar2 = sub_FFF5149F(), sVar2 != 0)) && (param_1 == 0)) {
  return 1;
 }
 if (((DAT_000036ad == 0x4b) && (cVar3 = sub_FFF53EC5(), cVar3 != '\0')) && (param_1 == 0)) {
  return 1;
 }
 if (((DAT_000036ad == 0x5e) && (DAT_00003422 != 0)) && (param_1 == 0)) {
  return 1;
 }
 if (((DAT_000036ad == 0x5f) && (DAT_00003422 != 0)) && (param_1 < 2)) {
  return 1;
 }
 if (((DAT_000036ad == 0x60) && (cVar3 = sub_FFF559A0(), cVar3 != '\0')) && (param_1 == 0)) {
  return 1;
 }
 uVar1 = (uint)DAT_000036ad;
 iVar5 = param_1 * 3;
 if (uVar1 == 0x62) {
  bVar4 = sub_FFF559C6();
  if (((bVar4) && ((&PTR_DAT_fff855f8)[(uint)DAT_000036ad * 3][iVar5] == '\x03')) &&
   (*(short *)((&PTR_DAT_fff855f8)[(uint)DAT_000036ad * 3] + iVar5 + 1) == 0x1f)) {
   return 1;
  }
  bVar4 = sub_FFF559C6();
  uVar1 = (uint)DAT_000036ad;
  if (((!bVar4) && ((&PTR_DAT_fff855f8)[uVar1 * 3][iVar5] == '\x03')) &&
   (*(short *)((&PTR_DAT_fff855f8)[uVar1 * 3] + iVar5 + 1) == 0x1e)) {
   return 1;
  }
 }
 iVar5 = sub_FFF2B47F((&PTR_DAT_fff855f8)[uVar1 * 3] + iVar5);
 if (iVar5 == 1) {
  return 1;
 }
 return 0;
}

/* @@ 0xFFF2B7B5 sub_FFF2B7B5 | 60B | ghidra | callers(1): sub_FFF38DB3 */
undefined4 sub_FFF2B7B5(uint param_1)
{
 uint uVar1;
 byte bVar2;
 int iVar3;
 int iVar4;
 int iVar5;
 uVar1 = param_1 & 0xff;
 if (uVar1 != 0xff) {
  bVar2 = (&DAT_fff855f4)[uVar1 * 0xc];
  iVar4 = 0;
  for (iVar5 = 0; iVar5 < (int)(uint)bVar2; iVar5 = iVar5 + 1) {
   iVar3 = sub_FFF2B47F((&PTR_DAT_fff855f8)[uVar1 * 3] + iVar4);
   if (iVar3 != 0xff) {
    return 1;
   }
   iVar4 = iVar4 + 3;
  }
 }
 return 0;
}

/* @@ 0xFFF2B7F1 sub_FFF2B7F1 | 23B | ghidra | callers(2): sub_FFF2B808, sub_FFF2B87B */
void sub_FFF2B7F1(undefined2 param_1,undefined2 param_2)
{
 uint uVar1;
 uVar1 = (uint)DAT_000036ad;
 *(undefined2 *)(&DAT_0000c4b8 + uVar1 * 4) = param_1;
 *(undefined2 *)(&DAT_0000c4ba + uVar1 * 4) = param_2;
 return;
}

/* @@ 0xFFF2B808 sub_FFF2B808 | 115B | ghidra | callers(6): sub_FFF239AC, sub_FFF2ACDD, sub_FFF2BEFF, sub_FFF2C161, sub_FFF2C1DF */
void sub_FFF2B808(void)
{
 uint uVar1;
 undefined1 *puVar2;
 undefined1 *puVar3;
 int iVar4;
 sub_FFF2B7F1(DAT_00003420,DAT_00003422);
 uVar1 = sub_FFF3BE25((uint)DAT_0000c0d9);
 if (uVar1 == 1) {
  puVar3 = &DAT_0000af8a + (uint)DAT_00003420 * 3;
  puVar2 = &DAT_0000c65c + (uint)DAT_000036ad * 3;
  for (iVar4 = 3; iVar4 != 0; iVar4 = iVar4 + -1) {
   *puVar2 = *puVar3;
   puVar2 = puVar2 + 1;
   puVar3 = puVar3 + 1;
  }
 }
 if (DAT_0000c0d9 == 0x34) {
  sub_FFF6B491(DAT_00003420);
  return;
 }
 if (((DAT_0000c0d9 == 0x35) || (DAT_0000c0d9 == 0x72)) || (DAT_0000c0d9 == 0x73)) {
  sub_FFF6B639(DAT_00003420);
 }
 return;
}

/* @@ 0xFFF2B87B sub_FFF2B87B | 50B | ghidra | callers(21): sub_FFF0911D, sub_FFF2C6CC, sub_FFF3B325, sub_FFF3B345, sub_FFF3B3EA */
void sub_FFF2B87B(ushort param_1)
{
 uint uVar1;
 sub_FFF2B7F1(param_1,(short)(((int)(uint)param_1 >> 2) << 2));
 uVar1 = sub_FFF3BE25((uint)DAT_0000c0d9);
 if (uVar1 == 1) {
  (&DAT_0000c65c)[(uint)DAT_000036ad * 3] = 0;
 }
 return;
}

