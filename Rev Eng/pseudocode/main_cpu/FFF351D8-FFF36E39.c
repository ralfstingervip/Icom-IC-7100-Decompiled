/* @@ 0xFFF351D8 sub_FFF351D8 | 787B | ghidra | callers(1): sub_FFF35127 */
void sub_FFF351D8(void)
{
 byte bVar1;
 bool bVar2;
 ushort uVar3;
 uint uVar4;
 int iVar5;
 undefined1 *puVar6;
 undefined1 *puVar7;
 ushort *puVar8;
 char cVar9;
 uint uVar10;
 bool bVar11;
 cVar9 = '\0';
 if (DAT_0000c0d9 == 8) {
  uVar10 = sub_FFF35651();
  uVar10 = sub_FFF1AB9A(uVar10,(ushort *)&DAT_fff8cb9a,(ushort *)&DAT_fff8cba2,4);
  bVar11 = 0x1d < (uVar10 & 0xff);
  cVar9 = bVar11 * '\x1d' + !bVar11 * (char)uVar10;
 }
 DAT_0000b1ac = cVar9;
 if (DAT_0000c0d9 == 8) {
  uVar3 = DAT_00088044;
  uVar10 = sub_FFF1AB13((uint)uVar3,(ushort *)&LAB_fff8cbc2,(ushort *)&PTR_DAT_fff8cbc8,3,0,0);
  uVar10 = uVar10 & 0xff;
  iVar5 = (uint)(0x1d < uVar10) * 0x1d + (0x1d >= uVar10) * uVar10;
  cVar9 = (iVar5 == 0) + (iVar5 != 0) * (char)iVar5;
 }
 DAT_0000b1ad = cVar9;
 if ((DAT_0000da85 & 0x40) == 0) {
  if ((DAT_0000da85 & 0x10) != 0) {
   uVar10 = 0;
   bVar11 = DAT_0000c0d9 == 8;
   iVar5 = 0;
   do {
    if ((bVar11) || (uVar10 == DAT_0000c2b0)) {
     uVar4 = sub_FFF3567B((char)uVar10);
     if (bVar11) {
      puVar8 = *(ushort **)((int)&PTR_DAT_fff85de4 + iVar5);
      bVar1 = (&DAT_fff85ded)[iVar5];
     }
     else {
      puVar8 = *(ushort **)((int)&PTR_DAT_fff85de0 + iVar5);
      bVar1 = (&DAT_fff85dec)[iVar5];
     }
     uVar4 = sub_FFF1AB9A(uVar4,*(ushort **)((int)&PTR_DAT_fff85ddc + iVar5),puVar8,
               *(int *)((int)&DAT_fff85de8 + iVar5));
     bVar2 = (uVar4 & 0xff) < (uint)bVar1;
     **(char **)((int)&PTR_DAT_fff85dd8 + iVar5) = bVar2 * (char)uVar4 + !bVar2 * bVar1;
    }
    else {
     **(undefined1 **)((int)&PTR_DAT_fff85dd8 + iVar5) = 0;
    }
    uVar10 = uVar10 + 1;
    iVar5 = iVar5 + 0x18;
   } while ((int)uVar10 < 5);
   if (bVar11) {
    DAT_0000b194 = DAT_0000b198;
   }
   else {
    DAT_0000b194 = *(&PTR_DAT_fff85dd8)[(uint)DAT_0000c2b0 * 6];
   }
   goto LAB_fff35338;
  }
  DAT_0000b194 = '\0';
 }
 else {
  uVar10 = sub_FFF1AB9A((uint)DAT_00003436,(ushort *)&LAB_fff8cac4,(ushort *)&LAB_fff8cae4,0x10);
  bVar11 = 0x20 < (uVar10 & 0xff);
  DAT_0000b194 = bVar11 * ' ' + !bVar11 * (char)uVar10;
 }
 DAT_0000b198 = '\0';
 DAT_0000b19c = 0;
 DAT_0000b1a0 = 0;
 DAT_0000b1a4 = 0;
 DAT_0000b1a8 = 0;
LAB_fff35338:
 bVar11 = (DAT_0000b1ae & 0x80) != 0;
 if (bVar11 != ((DAT_0000d5a8 & 0x80) != 0)) {
  if (bVar11) {
   DAT_0000b1ae = DAT_0000b1ae & 0x7f;
  }
  else {
   DAT_0000b1ae = DAT_0000b1ae | 0x80;
  }
  DAT_0000b196 = 0;
  DAT_0000b19a = 0;
  DAT_0000b19e = 0;
  DAT_0000b1a2 = 0;
  DAT_0000b1a6 = 0;
  DAT_0000b1aa = 0;
 }
 sub_FFF354EB((byte *)&DAT_0000b194,(byte *)((int)&DAT_0000da49 + 1),1);
 sub_FFF354EB((byte *)&DAT_0000b198,(byte *)&DAT_0000da4b,1);
 sub_FFF354EB(&DAT_0000b19c,(byte *)((int)&DAT_0000da4b + 1),1);
 sub_FFF354EB(&DAT_0000b1a0,(byte *)&DAT_0000da4d,1);
 sub_FFF354EB(&DAT_0000b1a4,(byte *)((int)&DAT_0000da4d + 1),1);
 sub_FFF354EB(&DAT_0000b1a8,(byte *)&DAT_0000da4f,2);
 DAT_0000b17e = DAT_0000b195;
 DAT_0000b184 = DAT_0000b1a1;
 DAT_0000b188 = DAT_0000b1ac;
 DAT_0000b18b = DAT_0000b1ad;
 DAT_0000b180 = DAT_0000b199;
 DAT_0000b182 = DAT_0000b19d;
 DAT_0000b186 = DAT_0000b1a5;
 DAT_0000b189 = DAT_0000b1a9;
 if (DAT_0000c329 == '\0') {
  DAT_0000b17f = 0;
  DAT_0000b18a = 0;
  DAT_0000b181 = 0;
  DAT_0000b183 = 0;
  DAT_0000b185 = 0;
  DAT_0000b187 = 0;
 }
 else {
  DAT_0000b17f = DAT_0000b196;
  DAT_0000b18a = DAT_0000b1aa;
  DAT_0000b181 = DAT_0000b19a;
  DAT_0000b183 = DAT_0000b19e;
  DAT_0000b185 = DAT_0000b1a2;
  DAT_0000b187 = DAT_0000b1a6;
 }
 DAT_0000b17d = 0;
 if ((DAT_0000b1ae & 0x80) == 0) {
  DAT_0000b17d = DAT_0000b193;
 }
 iVar5 = sub_FFF7B5FB(&DAT_0000b17d,&DAT_0000b1af,0xf);
 if (iVar5 == 0) {
  return;
 }
 puVar6 = &DAT_0000b1af;
 puVar7 = &DAT_0000b17d;
 for (iVar5 = 0xf; iVar5 != 0; iVar5 = iVar5 + -1) {
  *puVar6 = *puVar7;
  puVar6 = puVar6 + 1;
  puVar7 = puVar7 + 1;
 }
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 return;
}

/* @@ 0xFFF354EB sub_FFF354EB | 73B | ghidra | callers(2): sub_FFF351D8, sub_FFF35924 */
void sub_FFF354EB(byte *param_1,byte *param_2,byte param_3)
{
 byte bVar1;
 byte bVar2;
 uint uVar3;
 byte bVar4;
 byte bVar5;
 bVar1 = *param_1;
 uVar3 = (uint)bVar1;
 bVar2 = param_1[1];
 bVar5 = bVar1;
 if (bVar2 < uVar3) {
  bVar4 = 8;
 }
 else if (param_1[3] == 0) {
  bVar4 = 0;
  if ((int)(uint)param_3 < (int)(bVar2 - uVar3)) {
   bVar5 = bVar2 - param_3;
  }
 }
 else {
  bVar4 = param_1[3] - 1;
  bVar5 = bVar2;
 }
 param_1[1] = bVar5;
 param_1[3] = bVar4;
 if ((param_1[2] <= uVar3) || (0x31 < *param_2)) {
  param_1[2] = bVar1;
  *param_2 = 0;
 }
 return;
}

/* @@ 0xFFF35534 sub_FFF35534 | 70B | ghidra | callers(2): sub_FFF34D73, sub_FFF34DB4 */
uint sub_FFF35534(void)
{
 byte bVar3;
 ushort uVar2;
 uint uVar1;
 ushort *puVar4;
 bVar3 = sub_FFF43A56();
 if (bVar3 == 9) {
  uVar2 = sub_FFF3569F();
  puVar4 = (ushort *)&DAT_0000d533;
 }
 else {
  uVar2 = sub_FFF35692();
  bVar3 = sub_FFF43A28();
  puVar4 = (ushort *)(&DAT_0000d521 + (uint)(byte)(&DAT_fff873d4)[(uint)bVar3 * 0x10] * 6);
 }
 uVar1 = sub_FFF1AB9A((uint)uVar2,puVar4,(ushort *)&DAT_fff8ca46,3);
 return uVar1;
}

/* @@ 0xFFF3557A sub_FFF3557A | 67B | ghidra | callers(1): sub_FFF357DF */
uint sub_FFF3557A(void)
{
 ushort *puVar1;
 ushort uVar3;
 uint uVar2;
 undefined *puVar4;
 int iVar5;
 ushort auStack_8 [3];
 ushort local_2;
 puVar1 = auStack_8;
 puVar4 = &DAT_0000d47f + (uint)(byte)(&DAT_fff873de)[(uint)DAT_0000d5e8 * 0x10] * 8;
 for (iVar5 = 8; iVar5 != 0; iVar5 = iVar5 + -1) {
  *(undefined *)puVar1 = *puVar4;
  puVar1 = (ushort *)((int)puVar1 + 1);
  puVar4 = puVar4 + 1;
 }
 local_2 = (ushort)(((uint)local_2 * 0x13) / 0x14);
 uVar3 = sub_FFF356AF();
 uVar2 = sub_FFF1AB9A((uint)uVar3,auStack_8,(ushort *)&DAT_fff8ca4c,4);
 return uVar2;
}

/* @@ 0xFFF355BD sub_FFF355BD | 77B | ghidra | callers(2): sub_FFF357DF, sub_FFF35855 */
uint sub_FFF355BD(void)
{
 byte bVar1;
 ushort uVar2;
 ushort uVar4;
 ushort uVar5;
 uint uVar3;
 bVar1 = (&DAT_fff873de)[(uint)DAT_0000d5e8 * 0x10];
 uVar2 = (&DAT_0000342c)[bVar1];
 uVar4 = sub_FFF356AF();
 uVar5 = sub_FFF356B7();
 uVar3 = sub_FFF35752((ushort *)(&DAT_0000d4df + (uint)bVar1 * 8),(uint)uVar2,(uint)uVar4,
           (uint)uVar5);
 uVar3 = sub_FFF1AB9A(uVar3,(ushort *)&DAT_fff8ca54,(ushort *)&DAT_fff8ca68,10);
 return uVar3;
}

/* @@ 0xFFF3560A sub_FFF3560A | 50B | ghidra | callers(1): sub_FFF357DF */
uint sub_FFF3560A(void)
{
 byte bVar1;
 ushort uVar3;
 uint uVar2;
 bVar1 = (&DAT_fff873df)[(uint)DAT_0000d5e8 * 0x10];
 uVar3 = sub_FFF356A7();
 uVar2 = sub_FFF1AB9A((uint)uVar3,(ushort *)(&DAT_0000d4b9 + (uint)bVar1 * 4),
           (ushort *)&DAT_fff8ca7c,2);
 return uVar2;
}

/* @@ 0xFFF3563C sub_FFF3563C | 21B | ghidra | callers(1): sub_FFF357DF */
uint sub_FFF3563C(void)
{
 byte bVar2;
 uint uVar1;
 bVar2 = sub_FFF356D7();
 uVar1 = sub_FFF1AB9A((uint)bVar2,(ushort *)&DAT_fff8ca80,(ushort *)&DAT_fff8ca8c,6);
 return uVar1;
}

/* @@ 0xFFF35651 sub_FFF35651 | 21B | ghidra | callers(2): sub_FFF351D8, sub_FFF357DF */
uint sub_FFF35651(void)
{
 ushort uVar2;
 uint uVar1;
 uVar2 = sub_FFF356EF();
 uVar1 = sub_FFF1AB9A((uint)uVar2,(ushort *)&LAB_fff8ca98,(ushort *)&DAT_fff8caa0,4);
 return uVar1;
}

/* @@ 0xFFF35666 sub_FFF35666 | 21B | ghidra | callers(1): sub_FFF357DF */
uint sub_FFF35666(void)
{
 ushort uVar2;
 uint uVar1;
 uVar2 = sub_FFF356F7();
 uVar1 = sub_FFF1AB9A((uint)uVar2,(ushort *)&DAT_fff8caa8,(ushort *)&DAT_fff8cab6,7);
 return uVar1;
}

/* @@ 0xFFF3567B sub_FFF3567B | 23B | ghidra | callers(1): sub_FFF351D8 */
undefined4 sub_FFF3567B(undefined1 param_1)
{
 ushort *puVar1;
 ushort uVar3;
 ushort uVar4;
 byte bVar6;
 ushort uVar5;
 uint uVar2;
 undefined *puVar7;
 int iVar8;
 ushort auStack_10c [128];
 switch(param_1) {
 case 0:
  puVar1 = auStack_10c + 0x82;
  puVar7 = &DAT_0000d47f + (uint)(byte)(&DAT_fff873de)[(uint)DAT_0000d5e8 * 0x10] * 8;
  break;
 case 1:
  bVar6 = (&DAT_fff873de)[(uint)DAT_0000d5e8 * 0x10];
  uVar5 = (&DAT_0000342c)[bVar6];
  uVar3 = sub_FFF356AF();
  uVar4 = sub_FFF356B7();
  uVar2 = sub_FFF35752((ushort *)(&DAT_0000d4df + (uint)bVar6 * 8),(uint)uVar5,(uint)uVar3,
            (uint)uVar4);
  uVar2 = sub_FFF1AB9A(uVar2,(ushort *)&DAT_fff8ca54,(ushort *)&DAT_fff8ca68,10);
  return uVar2;
 case 2:
  bVar6 = (&DAT_fff873df)[(uint)DAT_0000d5e8 * 0x10];
  uVar5 = sub_FFF356A7();
  uVar2 = sub_FFF1AB9A((uint)uVar5,(ushort *)(&DAT_0000d4b9 + (uint)bVar6 * 4),
            (ushort *)&DAT_fff8ca7c,2);
  return uVar2;
 case 3:
  bVar6 = sub_FFF356D7();
  uVar2 = sub_FFF1AB9A((uint)bVar6,(ushort *)&DAT_fff8ca80,(ushort *)&DAT_fff8ca8c,6);
  return uVar2;
 case 4:
  uVar5 = sub_FFF356F7();
  uVar2 = sub_FFF1AB9A((uint)uVar5,(ushort *)&DAT_fff8caa8,(ushort *)&DAT_fff8cab6,7);
  return uVar2;
 default:
  return 0;
 }
 for (iVar8 = 8; iVar8 != 0; iVar8 = iVar8 + -1) {
  *(undefined *)puVar1 = *puVar7;
  puVar1 = (ushort *)((int)puVar1 + 1);
  puVar7 = puVar7 + 1;
 }
 uVar5 = sub_FFF356AF();
 uVar2 = sub_FFF1AB9A((uint)uVar5,auStack_10c + 0x82,(ushort *)&DAT_fff8ca4c,4);
 return uVar2;
}

/* @@ 0xFFF35692 sub_FFF35692 | 13B | ghidra | callers(5): sub_FFF042B4, sub_FFF0439E, sub_FFF04503, sub_FFF046B2, sub_FFF35534 */
ushort sub_FFF35692(void)
{
 return DAT_00000430 & 0x3ff;
}

/* @@ 0xFFF3569F sub_FFF3569F | 8B | ghidra | callers(2): sub_FFF042B4, sub_FFF35534 */
undefined2 sub_FFF3569F(void)
{
 undefined2 uVar1;
 uVar1 = DAT_000880a0;
 return uVar1;
}

/* @@ 0xFFF356A7 sub_FFF356A7 | 8B | ghidra | callers(3): sub_FFF04002, sub_FFF04093, sub_FFF3560A */
undefined2 sub_FFF356A7(void)
{
 undefined2 uVar1;
 uVar1 = DAT_00088062;
 return uVar1;
}

/* @@ 0xFFF356AF sub_FFF356AF | 8B | ghidra | callers(9): sub_FFF03E0F, sub_FFF03EDD, sub_FFF03F52, sub_FFF041D6, sub_FFF0423A */
undefined2 sub_FFF356AF(void)
{
 undefined2 uVar1;
 uVar1 = DAT_00088046;
 return uVar1;
}

/* @@ 0xFFF356B7 sub_FFF356B7 | 19B | ghidra | callers(6): sub_FFF03F52, sub_FFF041D6, sub_FFF0423A, sub_FFF1987A, sub_FFF355BD */
undefined2 sub_FFF356B7(void)
{
 undefined2 uVar1;
 uVar1 = 0;
 if ((DAT_0000da92 & 0x80) == 0) {
  uVar1 = DAT_00088060;
 }
 return uVar1;
}

/* @@ 0xFFF356CA sub_FFF356CA | 13B | ghidra | callers(1): sub_FFF34D00 */
int sub_FFF356CA(void)
{
 return (int)(uint)DAT_00003448._2_2_ >> 6;
}

/* @@ 0xFFF356D7 sub_FFF356D7 | 24B | ghidra | callers(1): sub_FFF3563C */
undefined1 sub_FFF356D7(void)
{
 int iVar1;
 undefined1 uVar2;
 iVar1 = sub_FFF125D9();
 uVar2 = 0;
 if (iVar1 != 0) {
  uVar2 = DAT_00000435;
 }
 return uVar2;
}

/* @@ 0xFFF356EF sub_FFF356EF | 8B | ghidra | callers(1): sub_FFF35651 */
undefined2 sub_FFF356EF(void)
{
 undefined2 uVar1;
 uVar1 = DAT_00088040;
 return uVar1;
}

/* @@ 0xFFF356F7 sub_FFF356F7 | 8B | ghidra | callers(1): sub_FFF35666 */
undefined2 sub_FFF356F7(void)
{
 undefined2 uVar1;
 uVar1 = DAT_00088042;
 return uVar1;
}

/* @@ 0xFFF356FF sub_FFF356FF | 56B | ghidra | callers(2): sub_FFF047FC, sub_FFF1B9B1 */
void sub_FFF356FF(void)
{
 uint uVar1;
 uVar1 = sub_FFF35737((ushort *)&DAT_0000d4df);
 DAT_0000342c = (undefined2)uVar1;
 uVar1 = sub_FFF35737((ushort *)&DAT_0000d4e7);
 DAT_0000342e = (undefined2)uVar1;
 uVar1 = sub_FFF35737((ushort *)&DAT_0000d4ef);
 DAT_00003430 = (undefined2)uVar1;
 uVar1 = sub_FFF35737((ushort *)&DAT_0000d4f7);
 DAT_00003432 = (undefined2)uVar1;
 uVar1 = sub_FFF35737((ushort *)&DAT_0000d4ff);
 DAT_00003434 = (short)uVar1;
 return;
}

/* @@ 0xFFF35737 sub_FFF35737 | 27B | ghidra | callers(1): sub_FFF356FF */
uint sub_FFF35737(ushort *param_1)
{
 uint uVar1;
 uint uVar2;
 uVar1 = (uint)param_1[2] * 0x55;
 uVar2 = (uint)param_1[1] * (uint)param_1[2];
 if (*param_1 != 0) {
  uVar2 = uVar2 / *param_1;
 }
 uVar2 = (uint)param_1[3] - (uVar2 & 0xffff);
 if (uVar2 != 0) {
  uVar1 = uVar1 / uVar2;
 }
 return uVar1 & 0xffff;
}

/* @@ 0xFFF35752 sub_FFF35752 | 72B | ghidra | callers(1): sub_FFF355BD */
uint sub_FFF35752(ushort *param_1,uint param_2,uint param_3,uint param_4)
{
 uint uVar1;
 uint uVar2;
 if (0x3e < (param_3 & 0xffff)) {
  uVar2 = (uint)param_1[1] * (param_3 & 0xffff);
  if (*param_1 != 0) {
   uVar2 = uVar2 / *param_1;
  }
  if ((uVar2 & 0xffff) < (param_4 & 0xffff)) {
   uVar2 = (param_2 & 0xffff) * ((param_4 & 0xffff) - (uVar2 & 0xffff));
   if (uVar2 < 0x40000) {
    uVar2 = uVar2 >> 2 & 0xffff;
    uVar1 = (param_3 & 0x3ff) * 0x40;
    if (uVar2 <= uVar1) {
     uVar2 = uVar2 * 0x3ff;
     if ((param_3 & 0x3ff) != 0) {
      uVar2 = uVar2 / uVar1;
     }
     goto LAB_fff35797;
    }
   }
   uVar2 = 0x3ff;
   goto LAB_fff35797;
  }
 }
 uVar2 = 0;
LAB_fff35797:
 return uVar2 & 0xffff;
}

/* @@ 0xFFF3579A sub_FFF3579A | 32B | ghidra | callers(1): sub_FFF3D233 */
uint sub_FFF3579A(void)
{
 ushort uVar1;
 uint uVar2;
 ushort *puVar3;
 puVar3 = &DAT_fff8cc16;
 uVar2 = 0;
 do {
  uVar1 = *puVar3;
  puVar3 = puVar3 + 1;
  if (DAT_00003436 < uVar1) {
   return uVar2;
  }
  uVar2 = uVar2 + 1 & 0xff;
 } while (uVar2 < 0xf);
 return uVar2;
}

/* @@ 0xFFF357BA sub_FFF357BA | 37B | ghidra | callers(1): sub_FFF3AD60 */
uint sub_FFF357BA(void)
{
 uint uVar1;
 uVar1 = sub_FFF1AB13((uint)DAT_00003436,(ushort *)&LAB_fff8cc34,(ushort *)&DAT_fff8cc38,2,1,1);
 return uVar1 & 0xff;
}

/* @@ 0xFFF357DF sub_FFF357DF | 118B | ghidra | callers(1): sub_FFF0AE55 */
uint sub_FFF357DF(char param_1)
{
 uint uVar1;
 if (((param_1 == '\0') || (param_1 == '\x05')) || ((DAT_0000da85 & 0x10) != 0)) {
  if (param_1 == '\0') {
   uVar1 = (uint)DAT_00003436;
  }
  else if (param_1 == '\x01') {
   uVar1 = sub_FFF3557A();
  }
  else if (param_1 == '\x02') {
   uVar1 = sub_FFF355BD();
  }
  else if (param_1 == '\x03') {
   uVar1 = sub_FFF3560A();
  }
  else if (param_1 == '\x04') {
   uVar1 = sub_FFF3563C();
  }
  else if (param_1 == '\x05') {
   uVar1 = sub_FFF35651();
  }
  else if (param_1 == '\x06') {
   uVar1 = sub_FFF35666();
  }
  else {
   uVar1 = 0;
  }
  if (0x437 < uVar1) {
   uVar1 = 0x437;
  }
  uVar1 = (uVar1 * 0xff) / 0x437;
 }
 else {
  uVar1 = 0;
 }
 return uVar1 & 0xff;
}

/* @@ 0xFFF35855 sub_FFF35855 | 42B | ghidra | callers(1): sub_FFF3E55A */
uint sub_FFF35855(void)
{
 uint uVar1;
 uVar1 = 0;
 if ((DAT_0000da85 & 0x20) != 0) {
  uVar1 = sub_FFF355BD();
  uVar1 = sub_FFF1AB9A(uVar1,(ushort *)&DAT_fff8cc3c,(ushort *)&PTR_DAT_fff8cc44,4);
  uVar1 = uVar1 & 0xff;
  uVar1 = (uint)(0x1c < uVar1) * 0x1c + (0x1c >= uVar1) * uVar1;
 }
 return uVar1 & 0xff;
}

/* @@ 0xFFF3587F sub_FFF3587F | 43B | ghidra | callers(1): sub_FFF65F8D */
void sub_FFF3587F(void)
{
 undefined1 *puVar1;
 undefined *puVar2;
 DAT_0000343a = 0;
 DAT_0000b190 = 0;
 DAT_0000b191 = 0;
 DAT_0000b1be = 0xffff;
 puVar1 = &DAT_0000693e;
 for (puVar2 = &DAT_00001f40; puVar2 != (undefined *)0x0; puVar2 = puVar2 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 return;
}

/* @@ 0xFFF358AA sub_FFF358AA | 122B | ghidra | callers(1): sub_FFF35924 */
void sub_FFF358AA(void)
{
 bool bVar1;
 short *psVar2;
 uint uVar3;
 uint uVar4;
 int iVar5;
 uint uVar6;
 int iVar7;
 uVar3 = (uint)DAT_000116a5;
 if (uVar3 != DAT_000116a6) {
  if (0x31 < uVar3) {
   uVar3 = 0;
  }
  psVar2 = (short *)(&DAT_0000693e + uVar3 * 0xa0);
  iVar5 = 0;
  iVar7 = 0x50;
  uVar6 = 0;
  do {
   uVar4 = (uint)*psVar2;
   if ((int)uVar4 <= (int)uVar6) {
    iVar5 = ((int)uVar4 < iVar5) * uVar4 + (uint)((int)uVar4 >= iVar5) * iVar5;
    uVar4 = uVar6;
   }
   psVar2 = psVar2 + 1;
   iVar7 = iVar7 + -1;
   uVar6 = uVar4;
  } while (iVar7 != 0);
  if (iVar5 == -0x8000) {
   iVar5 = -0x7fff;
  }
  uVar6 = -iVar5 & 0xffff;
  uVar4 = uVar4 & 0xffff;
  uVar6 = (uVar6 < uVar4) * uVar4 + (uVar6 >= uVar4) * uVar6;
  DAT_000116a5 = (char)uVar3 + 1;
  bVar1 = (uint)DAT_0000343a < (uVar6 & 0xffff);
  DAT_0000343a = (ushort)bVar1 * (short)uVar6 + !bVar1 * DAT_0000343a;
  if (0x31 < DAT_000116a5) {
   DAT_000116a5 = 0;
   return;
  }
 }
 return;
}

/* @@ 0xFFF35924 sub_FFF35924 | 132B | ghidra | callers(1): sub_FFF6760A */
void sub_FFF35924(void)
{
 bool bVar1;
 uint uVar2;
 if (((DAT_0000c0d9 == 0x38) || (DAT_0000c0d9 == 0x3c)) && (sub_FFF358AA(), 9 < (byte)DAT_0000da0c)
  ) {
  DAT_0000da0c._1_1_ = 0;
  uVar2 = (uint)DAT_0000343a;
  DAT_0000343a = 0;
  uVar2 = sub_FFF1AB9A(uVar2,(ushort *)&DAT_fff8cc4c,(ushort *)&DAT_fff8cc56,5);
  bVar1 = 0x38 < (uVar2 & 0xff);
  DAT_0000b18f = bVar1 * '8' + !bVar1 * (char)uVar2;
  sub_FFF354EB((byte *)&DAT_0000b18f,&DAT_0000da5a,2);
  if ((DAT_0000b190 != DAT_0000b1be._0_1_) || (DAT_0000b191 != (char)DAT_0000b1be)) {
   DAT_0000d5ab = DAT_0000d5ab | 0x10;
   DAT_0000b1be._0_1_ = DAT_0000b190;
   DAT_0000b1be._1_1_ = DAT_0000b191;
  }
 }
 return;
}

/* @@ 0xFFF359A8 sub_FFF359A8 | 41B | ghidra | callers(2): sub_FFF04829, sub_FFF1EE9A */
void sub_FFF359A8(char param_1)
{
 if (param_1 != DAT_0000c2b0) {
  if ((DAT_0000da85 & 0x40) == 0) {
   DAT_0000b196 = 0;
  }
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
  DAT_0000c2b0 = param_1;
 }
 return;
}

/* @@ 0xFFF359D1 sub_FFF359D1 | 10B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF359D1(void)
{
 DAT_0000b18c = 0;
 return;
}

/* @@ 0xFFF359DB sub_FFF359DB | 214B | ghidra | callers(1): sub_FFF28C7C */
void sub_FFF359DB(void)
{
 char cVar4;
 int iVar1;
 uint uVar2;
 uint uVar3;
 byte bVar5;
 byte bVar6;
 cVar4 = sub_FFF4382A('\x01');
 if ((((cVar4 == '\0') && (cVar4 = sub_FFF0E479(DAT_0000d5f2 & 0xf), cVar4 == '\x02')) &&
   (DAT_0000c40c == '\x02')) && (DAT_0000c40d == '\0')) {
  cVar4 = DAT_0000b18c;
  if (DAT_0000b18c != '\0') goto LAB_fff35a3c;
  cVar4 = '\x01';
  _DAT_0000b18c = 0x100;
  DAT_0000b18e = 0;
 }
 else {
  if (DAT_0000b18c == '\0') {
   cVar4 = '\0';
   goto LAB_fff35a3c;
  }
  cVar4 = '\0';
  _DAT_0000b18c = _DAT_0000b18c & 0xff;
 }
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
LAB_fff35a3c:
 if ((cVar4 != '\0') && (0x1d < DAT_0000da1a._0_1_)) {
  DAT_0000da1a._0_1_ = 0;
  iVar1 = sub_FFF12613();
  if ((iVar1 == 0) || (((DAT_0000da85 & 0x40) == 0 || (DAT_0000b1c9 != '\0')))) {
   bVar5 = 0;
   bVar6 = 0;
  }
  else {
   uVar2 = sub_FFF39B07();
   uVar3 = sub_FFF39B0A();
   bVar5 = sub_FFF35AB1((byte)uVar2);
   bVar6 = sub_FFF35AB1((byte)uVar3);
  }
  if ((bVar5 != DAT_0000b18d) || (bVar6 != DAT_0000b18e)) {
   _DAT_0000b18c = CONCAT11(DAT_0000b18c,bVar5);
   DAT_0000b18e = bVar6;
   iVar1 = sub_FFF0EF02();
   if (iVar1 == 0x12) {
    DAT_0000d5ab = DAT_0000d5ab | 0x10;
   }
  }
 }
 return;
}

/* @@ 0xFFF35AB1 sub_FFF35AB1 | 28B | ghidra | callers(1): sub_FFF359DB */
byte sub_FFF35AB1(byte param_1)
{
 byte bVar1;
 byte bVar2;
 byte *pbVar3;
 pbVar3 = &DAT_fff9c97d;
 bVar2 = 0;
 do {
  bVar1 = *pbVar3;
  pbVar3 = pbVar3 + 1;
  if (param_1 < bVar1) {
   return bVar2;
  }
  bVar2 = bVar2 + 1;
 } while (bVar2 < 4);
 return bVar2;
}

/* @@ 0xFFF35ACD sub_FFF35ACD | 32B | ghidra | callers(2): sub_FFF35AED, sub_FFF3FBCE */
void sub_FFF35ACD(uint *param_1)
{
 uint *puVar1;
 uint uVar2;
 undefined *puVar3;
 undefined1 *puVar4;
 int iVar5;
 puVar4 = &DAT_fff9c981;
 puVar1 = param_1;
 for (iVar5 = 0x24; iVar5 != 0; iVar5 = iVar5 + -1) {
  *(undefined1 *)puVar1 = *puVar4;
  puVar1 = (uint *)((int)puVar1 + 1);
  puVar4 = puVar4 + 1;
 }
 uVar2 = sub_FFF3F4D5(*param_1);
 puVar3 = sub_FFF29C03(uVar2);
 *(undefined **)((int)param_1 + 10) = puVar3;
 return;
}

/* @@ 0xFFF35AED sub_FFF35AED | 59B | ghidra | callers(1): sub_FFF1C774 */
void sub_FFF35AED(void)
{
 undefined1 *puVar1;
 undefined1 *puVar2;
 int iVar3;
 int iVar4;
 int iVar5;
 sub_FFF35ACD((uint *)&DAT_0000bc17);
 iVar5 = 10;
 iVar4 = 0x24;
 do {
  puVar1 = &DAT_0000bc17 + iVar4;
  puVar2 = &DAT_0000bc17;
  for (iVar3 = 0x24; iVar3 != 0; iVar3 = iVar3 + -1) {
   *puVar1 = *puVar2;
   puVar1 = puVar1 + 1;
   puVar2 = puVar2 + 1;
  }
  iVar4 = iVar4 + 0x24;
  iVar5 = iVar5 + -1;
 } while (iVar5 != 0);
 DAT_0000bc14 = DAT_0000b1c8;
 DAT_0000bc15 = DAT_0000b1c8;
 DAT_0000bc16 = 1;
 return;
}

/* @@ 0xFFF35B28 sub_FFF35B28 | 44B | ghidra | callers(3): sub_FFF1B9B1, sub_FFF1C774, sub_FFF3CB41 */
void sub_FFF35B28(void)
{
 DAT_0000b1c8 = 5;
 if (DAT_0000c2cd != '\0') {
  DAT_0000b1c8 = 10;
 }
 DAT_0000bc14 = (DAT_0000b1c8 < DAT_0000bc14) * DAT_0000b1c8 +
        (DAT_0000b1c8 >= DAT_0000bc14) * DAT_0000bc14;
 DAT_0000bc15 = (DAT_0000b1c8 < DAT_0000bc15) * DAT_0000b1c8 +
        (DAT_0000b1c8 >= DAT_0000bc15) * DAT_0000bc15;
 return;
}

/* @@ 0xFFF35B54 sub_FFF35B54 | 97B | ghidra | callers(1): sub_FFF22362 */
void sub_FFF35B54(void)
{
 bool bVar2;
 undefined1 *puVar1;
 undefined1 *puVar3;
 int iVar4;
 uint uVar5;
 sub_FFF4C9CA('\0');
 uVar5 = 1;
 do {
  bVar2 = sub_FFF35C5F(uVar5);
  if (!bVar2) break;
  uVar5 = uVar5 + 1 & 0xff;
 } while (uVar5 < 10);
 while (uVar5 = uVar5 - 1 & 0xff, uVar5 != 0) {
  puVar3 = &DAT_0000bc17 + uVar5 * 0x24;
  puVar1 = &DAT_0000bc17 + (uVar5 + 1) * 0x24;
  for (iVar4 = 0x24; iVar4 != 0; iVar4 = iVar4 + -1) {
   *puVar1 = *puVar3;
   puVar1 = puVar1 + 1;
   puVar3 = puVar3 + 1;
  }
 }
 sub_FFF35C98(1);
 sub_FFF35C98(0);
 DAT_0000bc14 = DAT_0000b1c8;
 DAT_0000bc15 = DAT_0000b1c8;
 DAT_0000bc16 = 1;
 return;
}

/* @@ 0xFFF35BB5 sub_FFF35BB5 | 170B | ghidra | callers(1): sub_FFF2237E */
void sub_FFF35BB5(char param_1)
{
 uint uVar1;
 uint uVar2;
 char cVar3;
 undefined1 uVar5;
 uint uVar4;
 bool bVar6;
 uVar4 = (uint)DAT_0000bc14;
 uVar2 = (uint)DAT_0000bc15;
 cVar3 = DAT_0000bc16;
 do {
  uVar5 = (undefined1)uVar4;
  bVar6 = (DAT_0000d3be & 0x80) == 0;
  uVar1 = uVar2;
  if (cVar3 == '\0') {
   if ((param_1 == '\0') && (uVar1 = uVar2 - 1 & 0xff, uVar1 == 0)) {
    uVar1 = (uint)DAT_0000b1c8;
   }
   if ((bVar6) && (bVar6 = sub_FFF35C5F(uVar2), bVar6)) goto LAB_fff35c13;
   uVar2 = uVar1;
   if (uVar1 == uVar4) {
    sub_FFF35C7F(0);
    cVar3 = '\x01';
LAB_fff35c54:
    DAT_0000bc14 = uVar5;
    DAT_0000bc15 = (char)uVar2;
    DAT_0000bc16 = cVar3;
    return;
   }
  }
  else if ((bVar6) && (bVar6 = sub_FFF35C5F(0), bVar6)) {
LAB_fff35c13:
   sub_FFF35C98(0);
   uVar2 = uVar1;
   uVar4 = uVar1;
  }
  uVar5 = (undefined1)uVar4;
  if ((param_1 != '\0') && (uVar2 = uVar2 + 1 & 0xff, DAT_0000b1c8 < uVar2)) {
   uVar2 = 1;
  }
  sub_FFF35C7F(uVar2);
  cVar3 = '\0';
  if ((uVar2 == DAT_0000bc15) && (DAT_0000bc16 == '\0')) goto LAB_fff35c54;
  uVar1 = 0;
  while( true ) {
   if ((int)uVar2 <= (int)uVar1) goto LAB_fff35c54;
   bVar6 = sub_FFF35C5F(uVar1);
   if (!bVar6) break;
   uVar1 = uVar1 + 1;
  }
 } while( true );
}

/* @@ 0xFFF35C5F sub_FFF35C5F | 32B | ghidra | callers(2): sub_FFF35B54, sub_FFF35BB5 */
bool sub_FFF35C5F(uint param_1)
{
 int iVar1;
 iVar1 = sub_FFF7B5FB(&DAT_0000bc17 + (param_1 & 0xff) * 0x24,(char *)&DAT_0000d5c1,0x24);
 return iVar1 != 0;
}

/* @@ 0xFFF35C7F sub_FFF35C7F | 25B | ghidra | callers(1): sub_FFF35BB5 */
void sub_FFF35C7F(uint param_1)
{
 undefined4 *puVar1;
 undefined1 *puVar2;
 int iVar3;
 puVar2 = &DAT_0000bc17 + (param_1 & 0xff) * 0x24;
 puVar1 = &DAT_0000d5c1;
 for (iVar3 = 0x24; iVar3 != 0; iVar3 = iVar3 + -1) {
  *(undefined1 *)puVar1 = *puVar2;
  puVar1 = (undefined4 *)((int)puVar1 + 1);
  puVar2 = puVar2 + 1;
 }
 return;
}

/* @@ 0xFFF35C98 sub_FFF35C98 | 25B | ghidra | callers(2): sub_FFF35B54, sub_FFF35BB5 */
void sub_FFF35C98(uint param_1)
{
 undefined1 *puVar1;
 undefined4 *puVar2;
 int iVar3;
 puVar1 = &DAT_0000bc17 + (param_1 & 0xff) * 0x24;
 puVar2 = &DAT_0000d5c1;
 for (iVar3 = 0x24; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *(undefined1 *)puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = (undefined4 *)((int)puVar2 + 1);
 }
 return;
}

/* @@ 0xFFF35CB1 sub_FFF35CB1 | 3B | ghidra | callers(0):  */
undefined4 sub_FFF35CB1(void)
{
 return 0;
}

/* @@ 0xFFF35CB4 sub_FFF35CB4 | 7B | ghidra | callers(0):  */
int sub_FFF35CB4(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)
{
 undefined4 uVar1;
 uVar1 = sub_FFF005DC(param_1);
 return (int)(short)uVar1;
}

/* @@ 0xFFF35CBB sub_FFF35CBB | 3B | ghidra | callers(0):  */
undefined4 sub_FFF35CBB(void)
{
 return 0;
}

/* @@ 0xFFF35CBE sub_FFF35CBE | 17B | ghidra | callers(3): sub_FFF1CC36, sub_FFF29139, sub_FFF5C7B3 */
bool sub_FFF35CBE(short param_1)
{
 return (&DAT_000135b0)[param_1] == '\x02';
}

/* @@ 0xFFF35CCF sub_FFF35CCF | 9B | ghidra | callers(2): sub_FFF54BD1, sub_FFF5C7B3 */
undefined4 sub_FFF35CCF(uint param_1)
{
 sub_FFF005CF(param_1 & 0xff);
 return 0;
}

/* @@ 0xFFF35CD8 sub_FFF35CD8 | 9B | ghidra | callers(0):  */
undefined4 sub_FFF35CD8(uint param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)
{
 sub_FFF00632(param_1 & 0xff);
 return 0;
}

/* @@ 0xFFF35CE1 sub_FFF35CE1 | 9B | ghidra | callers(0):  */
undefined4 sub_FFF35CE1(uint param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)
{
 sub_FFF0066E(param_1 & 0xff,param_2,param_3,param_4);
 return 0;
}

/* @@ 0xFFF35CEA sub_FFF35CEA | 9B | ghidra | callers(0):  */
undefined4 sub_FFF35CEA(byte param_1)
{
 sub_FFF00578(param_1);
 return 0;
}

/* @@ 0xFFF35CF3 sub_FFF35CF3 | 4B | ghidra | callers(4): sub_FFF1CC36, sub_FFF5A21E, sub_FFF5A396, sub_FFF5A4AD */
void sub_FFF35CF3(undefined4 param_1)
{
 sub_FFF00623(param_1);
 return;
}

/* @@ 0xFFF35CF7 sub_FFF35CF7 | 29B | ghidra | callers(41): sub_FFF2C70E, sub_FFF46DA1, sub_FFF47C26, sub_FFF4881A, sub_FFF489B9 */
undefined4 sub_FFF35CF7(void)
{
 byte bVar1;
 bVar1 = DAT_00087212;
 DAT_00087212 = bVar1 & 0xfd;
 do {
  bVar1 = DAT_00087212;
 } while ((bVar1 & 2) != 0);
 return 0;
}

/* @@ 0xFFF35D14 sub_FFF35D14 | 31B | ghidra | callers(41): sub_FFF2C70E, sub_FFF46DA1, sub_FFF47C26, sub_FFF4881A, sub_FFF489B9 */
undefined4 sub_FFF35D14(void)
{
 byte bVar1;
 bVar1 = DAT_00087212;
 DAT_00087212 = bVar1 | 2;
 bVar1 = DAT_00088194;
 DAT_00088194 = bVar1 | 1;
 return 0;
}

/* @@ 0xFFF35D33 sub_FFF35D33 | 34B | ghidra | callers(0):  */
undefined4 sub_FFF35D33(void)
{
 byte bVar1;
 bVar1 = DAT_00088170;
 DAT_00088170 = bVar1 & 0xfd;
 DAT_00088196 = 0;
 bVar1 = DAT_00087091;
 DAT_00087091 = bVar1 & 0xfe;
 bVar1 = DAT_00088170;
 DAT_00088170 = bVar1 | 2;
 return 0;
}

/* @@ 0xFFF35D55 sub_FFF35D55 | 24B | ghidra | callers(0):  */
void sub_FFF35D55(short param_1)
{
 byte bVar1;
 bVar1 = DAT_00087091;
 DAT_00087091 = bVar1 & 0xfe;
 sub_FFF00552();
 sub_FFF00BFB(param_1);
 return;
}

/* @@ 0xFFF35D6D sub_FFF35D6D | 362B | ghidra | callers(5): sub_FFF1B9B1, sub_FFF1CD23, sub_FFF28C7C, sub_FFF28ED0, sub_FFF28FBC */
void sub_FFF35D6D(void)
{
 if ((DAT_0000d5ab & 0x80) == 0) {
  return;
 }
 DAT_0000d5ab = DAT_0000d5ab & 0x7f;
 sub_FFF364CE();
 sub_FFF35F84();
 sub_FFF35D9B();
 sub_FFF35F20();
 sub_FFF36059();
 sub_FFF36083();
 sub_FFF3609B();
 sub_FFF360BE();
 sub_FFF36100();
 sub_FFF36295();
 sub_FFF36159();
 return;
}

/* @@ 0xFFF35D9B sub_FFF35D9B | 379B | ghidra | callers(1): sub_FFF35D6D */
void sub_FFF35D9B(void)
{
 char cVar2;
 byte bVar3;
 int iVar1;
 undefined *puVar4;
 if (((DAT_0000d3be & 0x80) == 0) || (cVar2 = sub_FFF4382A('\0'), cVar2 != '\0')) {
  DAT_00000782 = DAT_00000782 & 0xdf;
  cVar2 = sub_FFF4382A('\0');
  if (cVar2 == '\0') {
   DAT_00000774 = DAT_0000084c;
  }
  else {
   DAT_00000774 = *(undefined **)(&DAT_fff87614 + (uint)DAT_0000bf35 * 4);
  }
  bVar3 = sub_FFF43A6F();
  DAT_00000778 = sub_FFF0E49F(bVar3);
  iVar1 = sub_FFF10C0D();
  DAT_0000077a = (short)iVar1;
  bVar3 = sub_FFF2165E();
  if ((bVar3 & 1) == 0) {
   DAT_00000782 = DAT_00000782 & 0xbf;
  }
  else {
   DAT_00000782 = DAT_00000782 | 0x40;
  }
  if (DAT_000008f9 != '\0') {
   DAT_00000774 = (undefined *)sub_FFF3AF6F((uint)DAT_00000774);
   iVar1 = sub_FFF3AF15((int *)&DAT_00000774,(DAT_00000782 & 0x40) != 0);
   if (iVar1 != 0) {
    DAT_00000782 = DAT_00000782 & 0xbf | 0x20;
   }
  }
  if ((((DAT_0000d5a8 & 0x80) != 0) && (DAT_0000d5b7 == '\0')) &&
   (iVar1 = sub_FFF0E62F(), iVar1 != 0)) {
   DAT_00000782 = DAT_00000782 | 0x20;
  }
  if (((DAT_0000d5a8 & 0x80) == 0) && ((DAT_0000d5f2 & 0xf) == 8)) {
   puVar4 = DAT_00000774;
   if ((DAT_00000782 & 0x40) != 0) {
    puVar4 = DAT_00000774 + DAT_0000077a;
   }
   if ((puVar4 <= &UNK_ffffec78 + (int)DAT_00000850) ||
    (&DAT_00001388 + (int)DAT_00000850 <= puVar4)) {
    DAT_0000e6e5 = DAT_0000e6e5 | 0x20;
    sub_FFF4F318();
    if (DAT_0000b1ce == '\0') {
     sub_FFF4E840();
    }
   }
   DAT_00000850 = puVar4;
   if (((DAT_0000d6bf & 0x80) != 0) &&
    ((puVar4 <= &UNK_ffffec78 + _DAT_0000086c || (&DAT_00001388 + _DAT_0000086c <= puVar4)))) {
    sub_FFF445C9();
    DAT_0000d6bf = DAT_0000d6bf & 0x7f;
   }
  }
 }
 else {
  DAT_00000782 = DAT_00000782 & 0xbf | 0x20;
 }
 DAT_0000b1ce = 0;
 DAT_0000b1c9 = (DAT_00000782 & 0x20) != 0;
 DAT_0000d5ab = DAT_0000d5ab | 2;
 return;
}

/* @@ 0xFFF35F16 sub_FFF35F16 | 10B | ghidra | callers(0):  */
void sub_FFF35F16(void)
{
 DAT_0000b1ce = 1;
 return;
}

/* @@ 0xFFF35F20 sub_FFF35F20 | 52B | ghidra | callers(1): sub_FFF35D6D */
void sub_FFF35F20(void)
{
 byte bVar1;
 bVar1 = sub_FFF43A6F();
 DAT_0000077c = sub_FFF0E49F(bVar1);
 DAT_00000780 = DAT_0000c0d3;
 DAT_0000077d = DAT_0000c40c;
 DAT_0000077e = DAT_0000c40d;
 if ((DAT_0000d5a8 & 0x80) == 0) {
  DAT_00000782 = DAT_00000782 & 0x7f;
 }
 else {
  DAT_00000782 = DAT_00000782 | 0x80;
 }
 return;
}

/* @@ 0xFFF35F54 sub_FFF35F54 | 48B | ghidra | callers(1): sub_FFF35F84 */
char sub_FFF35F54(uint param_1)
{
 char cVar1;
 uint *puVar2;
 if (param_1 < 400000000) {
  puVar2 = &DAT_fff85e68;
  cVar1 = '\0';
  if (59999999 < param_1) {
   puVar2 = &DAT_fff85e78;
   cVar1 = '\x04';
  }
  for (; *puVar2 <= param_1; puVar2 = puVar2 + 1) {
   cVar1 = cVar1 + '\x01';
  }
 }
 else {
  cVar1 = '\t';
 }
 return cVar1;
}

/* @@ 0xFFF35F84 sub_FFF35F84 | 110B | ghidra | callers(1): sub_FFF35D6D */
void sub_FFF35F84(void)
{
 char cVar2;
 uint uVar1;
 cVar2 = sub_FFF4382A('\0');
 if (cVar2 == '\0') {
  if ((DAT_0000d5eb & 0xf) == 9) {
   uVar1 = DAT_0000084c + 0x9c5388;
  }
  else {
   uVar1 = DAT_0000084c;
  }
 }
 else {
  uVar1 = *(uint *)(&DAT_fff87614 + (uint)DAT_0000bf35 * 4);
 }
 cVar2 = sub_FFF35F54(uVar1);
 DAT_00000790 = *(int *)(&DAT_fff85e8c + cVar2 * 4);
 if (DAT_00000790 != DAT_000007a0) {
  DAT_000007a0 = DAT_00000790;
  sub_FFF19693('\x05');
  DAT_0000d5ab = DAT_0000d5ab | 2;
 }
 return;
}

/* @@ 0xFFF35FF2 sub_FFF35FF2 | 117B | ghidra | callers(1): sub_FFF1B771 */
void sub_FFF35FF2(void)
{
 sub_FFF36134();
 DAT_00000774 = 14100000;
 DAT_00000778 = 1;
 DAT_0000077a = 0;
 _DAT_0000077c = 0x102;
 DAT_0000077e = 0;
 DAT_00000780 = 600;
 DAT_00000850 = 0;
 _DAT_0000086c = 0;
 DAT_0000d6bf = 0;
 DAT_00000782 = DAT_00000782 & 0x2f | 0x20;
 DAT_0000b1c9 = 1;
 DAT_0000b1ce = 0;
 sub_FFF3DCF4();
 return;
}

/* @@ 0xFFF36059 sub_FFF36059 | 42B | ghidra | callers(1): sub_FFF35D6D */
void sub_FFF36059(void)
{
 uint uVar1;
 byte bVar2;
 uVar1 = DAT_00000788;
 bVar2 = sub_FFF43A3F();
 DAT_00000788 = uVar1 & 0xfffffe00 | (uint)*(ushort *)(&DAT_fff873d6 + (uint)bVar2 * 0x10);
 return;
}

/* @@ 0xFFF36083 sub_FFF36083 | 24B | ghidra | callers(2): sub_FFF35D6D, sub_FFF364CE */
void sub_FFF36083(void)
{
 byte bVar1;
 bVar1 = sub_FFF43A3F();
 DAT_00000784 = (&DAT_fff873d8)[(uint)bVar1 * 0x10];
 return;
}

/* @@ 0xFFF3609B sub_FFF3609B | 35B | ghidra | callers(1): sub_FFF35D6D */
void sub_FFF3609B(void)
{
 if ((&DAT_fff873d9)[(uint)DAT_0000d5e8 * 0x10] == DAT_00003457) {
  return;
 }
 sub_FFF365A3(7,(&DAT_fff873d9)[(uint)DAT_0000d5e8 * 0x10]);
 return;
}

/* @@ 0xFFF360BE sub_FFF360BE | 66B | ghidra | callers(1): sub_FFF35D6D */
void sub_FFF360BE(void)
{
 byte bVar1;
 uint uVar2;
 uint uVar3;
 uVar3 = DAT_00000788 & 0xfffffdff;
 if (DAT_0000d5b7 == '\x01') {
  uVar2 = (uint)DAT_000088f6 << 1;
 }
 else {
  bVar1 = sub_FFF43A3F();
  uVar2 = (uint)(byte)(&DAT_fff873da)[(uint)bVar1 * 0x10];
 }
 DAT_00000788 = uVar3 | uVar2 << 8;
 return;
}

/* @@ 0xFFF36100 sub_FFF36100 | 52B | ghidra | callers(1): sub_FFF35D6D */
void sub_FFF36100(void)
{
 byte bVar1;
 uint uVar2;
 uVar2 = DAT_00000788 & 0xfff7ffff;
 if ((DAT_0000d5a8 & 0x80) == 0) {
  bVar1 = sub_FFF43A28();
  uVar2 = uVar2 | (uint)(byte)(&DAT_fff873db)[(uint)bVar1 * 0x10] << 0x10;
 }
 DAT_00000788 = uVar2;
 return;
}

/* @@ 0xFFF36134 sub_FFF36134 | 37B | ghidra | callers(1): sub_FFF35FF2 */
void sub_FFF36134(void)
{
 DAT_0000345e = 0xffff;
 DAT_00003460 = 0;
 DAT_000088f5 = 0;
 DAT_0000b1cd = 0;
 return;
}

/* @@ 0xFFF36159 sub_FFF36159 | 316B | ghidra | callers(0):  */
void sub_FFF36159(void)
{
 byte bVar2;
 uint uVar1;
 int iVar3;
 ushort uVar4;
 uint uVar5;
 uint uVar6;
 uint uVar7;
 uint uVar8;
 bool bVar9;
 ushort local_24;
 ushort local_22;
 ushort local_20;
 bVar2 = sub_FFF43A28();
 uVar6 = 0;
 uVar1 = DAT_0000084c;
 if (DAT_000008f9 != '\0') {
  uVar1 = sub_FFF3AF6F(DAT_0000084c);
 }
 uVar8 = 0;
 if (0x16 < bVar2) {
  uVar8 = uVar1 >> 0x10;
  uVar6 = 3;
  if ((bVar2 < 0x1c) && (uVar6 = 2, uVar1 < 129000000)) {
   uVar6 = 1;
  }
 }
 uVar1 = (uint)DAT_00003454;
 uVar5 = (uint)DAT_00003455;
 if ((DAT_0000d5b7 != '\x01') || (DAT_000088f5 == '\0')) {
  bVar9 = (DAT_0000d5a8 & 0x80) != 0;
  uVar4 = (ushort)bVar9;
  if ((uVar8 == DAT_0000345e) &&
   (((uVar4 == DAT_00003460 && (uVar6 == DAT_0000b1cd)) &&
    (uVar7 = uVar1, DAT_0000d5b7 != '\x01')))) goto LAB_fff36279;
  DAT_00003460 = (ushort)bVar9;
  DAT_0000b1cd = (byte)uVar6;
  DAT_0000345e = (ushort)uVar8;
  if ((uVar8 != 0) && (uVar4 == 0)) {
   iVar3 = (uVar6 - 1) * 6;
   local_24 = (ushort)(byte)(&DAT_0000d50e)[iVar3];
   local_22 = (ushort)*(byte *)(iVar3 + 0xd50f);
   local_20 = (ushort)*(byte *)(iVar3 + 0xd510);
   uVar6 = sub_FFF1AB13(uVar8,(ushort *)(&DAT_fff8cc60 + iVar3),&local_24,3,0,0);
   local_24 = (ushort)*(byte *)(iVar3 + 0xd511);
   local_22 = (ushort)*(byte *)(iVar3 + 0xd512);
   local_20 = (ushort)*(byte *)(iVar3 + 0xd513);
   uVar1 = sub_FFF1AB13(uVar8,(ushort *)(&DAT_fff8cc60 + iVar3),&local_24,3,0,0);
   uVar5 = (uint)(0xff < (int)uVar1) * 0xff + (0xff >= (int)uVar1) * uVar1;
   uVar1 = (uint)DAT_00003454;
   uVar7 = (uint)(0xff < (int)uVar6) * 0xff + (0xff >= (int)uVar6) * uVar6;
   goto LAB_fff36279;
  }
 }
 uVar5 = 0;
 uVar7 = 0;
LAB_fff36279:
 if ((uVar7 & 0xffff) != uVar1) {
  sub_FFF365A3(4,(byte)uVar7);
 }
 if ((uVar5 & 0xffff) != (uint)DAT_00003455) {
  sub_FFF365A3(5,(byte)uVar5);
 }
 return;
}

/* @@ 0xFFF36295 sub_FFF36295 | 72B | ghidra | callers(1): sub_FFF35D6D */
void sub_FFF36295(void)
{
 byte bVar1;
 byte *pbVar2;
 bVar1 = sub_FFF43A6F();
 pbVar2 = (byte *)((int)&PTR_DAT_fff9c9a5 + (uint)bVar1);
 if ((DAT_0000d5b7 == '\x01') || ((DAT_0000b1cb & 0x80) != 0)) {
  DAT_00000788._1_1_ = DAT_00000788._1_1_ | 0x20;
 }
 else if ((*pbVar2 & 0x80) == 0) {
  DAT_00000788._1_1_ = DAT_00000788._1_1_ & 0xdf;
 }
 else {
  DAT_00000788._1_1_ = DAT_00000788._1_1_ | 0x20;
 }
 if ((*pbVar2 & 0x40) == 0) {
  DAT_00000788._1_1_ = DAT_00000788._1_1_ & 0xef;
 }
 else {
  DAT_00000788._1_1_ = DAT_00000788._1_1_ | 0x10;
 }
 if ((*pbVar2 & 0x20) == 0) {
  DAT_00000788._1_1_ = DAT_00000788._1_1_ & 0xbf;
 }
 else {
  DAT_00000788._1_1_ = DAT_00000788._1_1_ | 0x40;
 }
 if ((*pbVar2 & 0x10) == 0) {
  DAT_00000788._1_1_ = DAT_00000788._1_1_ & 0x7f;
 }
 else {
  DAT_00000788._1_1_ = DAT_00000788._1_1_ | 0x80;
 }
 return;
}

/* @@ 0xFFF362DD sub_FFF362DD | 34B | ghidra | callers(2): sub_FFF1CD23, sub_FFF28C7C */
void sub_FFF362DD(void)
{
 if (((DAT_0000b1cb & 0x80) != 0) && (0x4f < DAT_0000da59)) {
  DAT_0000d5ab = DAT_0000d5ab | 0x80;
  DAT_0000b1cb = DAT_0000b1cb & 0x7f;
 }
 return;
}

/* @@ 0xFFF362FF sub_FFF362FF | 87B | ghidra | callers(1): sub_FFF1B771 */
void sub_FFF362FF(void)
{
 undefined1 *puVar1;
 int iVar2;
 sub_FFF3641A();
 puVar1 = &DAT_00000784;
 for (iVar2 = 0x10; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 DAT_0000b1cc = 0;
 DAT_0000b1cb = DAT_0000b1cb | 0x80;
 DAT_00000784 = 0;
 DAT_00000788 = 0x230200;
 _DAT_0000078c = 0x721;
 DAT_00000790 = 0;
 DAT_0000da59 = 0;
 sub_FFF3651D(0);
 sub_FFF3653D(DAT_00000788);
 sub_FFF36573((uint)_DAT_0000078c);
 sub_FFF36512(DAT_00000790 & 0xff);
 return;
}

/* @@ 0xFFF36356 sub_FFF36356 | 27B | ghidra | callers(1): sub_FFF1B771 */
void sub_FFF36356(void)
{
 byte bVar1;
 uint uVar2;
 uint uVar3;
 uVar2 = 0;
 do {
  if (uVar2 == 8) {
   bVar1 = 0xff;
  }
  else {
   bVar1 = 0;
  }
  uVar3 = uVar2 + 1;
  sub_FFF365A3(uVar2,bVar1);
  uVar2 = uVar3;
 } while ((int)uVar3 < 0xc);
 return;
}

/* @@ 0xFFF36371 sub_FFF36371 | 52B | ghidra | callers(1): sub_FFF363A5 */
void sub_FFF36371(void)
{
 if (((DAT_00000788 ^ DAT_00000798) & 0x8ffbff) == 0 && DAT_0000b1cc == DAT_00000794) {
  return;
 }
 sub_FFF19693('\x05');
 return;
}

/* @@ 0xFFF363A5 sub_FFF363A5 | 95B | ghidra | callers(6): sub_FFF18A74, sub_FFF1B9B1, sub_FFF1CD23, sub_FFF28C7C, sub_FFF28ED0 */
void sub_FFF363A5(char param_1)
{
 sub_FFF3642E(param_1);
 if ((DAT_0000b1cc != DAT_00000794) || (DAT_00000788 != DAT_00000798)) {
  sub_FFF36371();
 }
 if (DAT_0000b1cc != DAT_00000794) {
  sub_FFF3651D(DAT_0000b1cc);
 }
 if (DAT_00000788 != DAT_00000798) {
  sub_FFF3653D(DAT_00000788);
 }
 if ((uint)_DAT_0000078c != (uint)_DAT_0000079c) {
  sub_FFF36573((uint)_DAT_0000078c);
 }
 return;
}

/* @@ 0xFFF36404 sub_FFF36404 | 22B | ghidra | callers(1): sub_FFF3642E */
undefined1 sub_FFF36404(void)
{
 undefined1 uVar1;
 uVar1 = DAT_00000784;
 if ((DAT_0000d5a9 & 2) != 0) {
  uVar1 = 0;
 }
 return uVar1;
}

/* @@ 0xFFF3641A sub_FFF3641A | 20B | ghidra | callers(1): sub_FFF362FF */
void sub_FFF3641A(void)
{
 DAT_0000b1ca = DAT_0000b1ca & 0x9f | 0x80;
 return;
}

/* @@ 0xFFF3642E sub_FFF3642E | 160B | ghidra | callers(1): sub_FFF363A5 */
void sub_FFF3642E(char param_1)
{
 byte local_10;
 char local_8;
 local_10 = DAT_0000b1ca;
 if (((DAT_0000da85 & 4) == 0) || (DAT_00003459 == '\0')) {
  if (((DAT_0000b1ca & 0x80) == 0) && (0xe < (byte)DAT_0000da02)) {
   local_10 = DAT_0000b1ca | 0x80;
  }
 }
 else {
  DAT_0000da02._1_1_ = 0;
  local_10 = DAT_0000b1ca & 0x7f;
 }
 local_8 = sub_FFF36404();
 if (local_8 == DAT_00000794) {
  local_10 = local_10 & 0xbf;
 }
 else if (param_1 == '\0') {
  if ((local_10 & 0x80) == 0) {
   local_10 = local_10 | 0x40;
   local_8 = DAT_00000794;
  }
  else {
   local_10 = local_10 & 0xbf | 0x20;
   DAT_0000da02._1_1_ = 0;
  }
 }
 DAT_0000b1cc = local_8;
 if (((local_10 & 0x20) != 0) && (0x13 < (byte)DAT_0000da02)) {
  local_10 = local_10 & 0xdf;
 }
 DAT_0000b1ca = local_10;
 return;
}

/* @@ 0xFFF364CE sub_FFF364CE | 68B | ghidra | callers(1): sub_FFF35D6D */
void sub_FFF364CE(void)
{
 if ((((DAT_0000da85 & 4) == 0) || (DAT_00003459 == '\0')) ||
  (sub_FFF36083(), DAT_00000784 == DAT_00000794)) {
  return;
 }
 DAT_0000b1ca = DAT_0000b1ca & 0x7f | 0x40;
 DAT_0000da02._1_1_ = 0;
 sub_FFF193E0();
 return;
}

/* @@ 0xFFF36512 sub_FFF36512 | 11B | ghidra | callers(1): sub_FFF362FF */
void sub_FFF36512(uint param_1)
{
 DAT_000007a0 = param_1 & 0xff;
 return;
}

/* @@ 0xFFF3651D sub_FFF3651D | 32B | ghidra | callers(2): sub_FFF362FF, sub_FFF363A5 */
void sub_FFF3651D(byte param_1)
{
 byte bVar1;
 DAT_00000794 = param_1;
 sub_FFF024D5((uint)param_1);
 bVar1 = DAT_0008c030;
 DAT_0008c030 = bVar1 | 4;
 bVar1 = DAT_0008c030;
 DAT_0008c030 = bVar1 & 0xfb;
 return;
}

/* @@ 0xFFF3653D sub_FFF3653D | 54B | ghidra | callers(3): sub_FFF362FF, sub_FFF363A5, sub_FFF4184B */
void sub_FFF3653D(uint param_1)
{
 byte bVar1;
 DAT_00000798 = param_1;
 sub_FFF024D5(param_1 >> 0x10 & 0xff);
 sub_FFF024D5(DAT_00000798 >> 8 & 0xff);
 sub_FFF024D5(DAT_00000798 & 0xff);
 bVar1 = DAT_0008c030;
 DAT_0008c030 = bVar1 | 8;
 bVar1 = DAT_0008c030;
 DAT_0008c030 = bVar1 & 0xf7;
 return;
}

/* @@ 0xFFF36573 sub_FFF36573 | 48B | ghidra | callers(5): sub_FFF1CF3E, sub_FFF362FF, sub_FFF363A5, sub_FFF411F8, sub_FFF4184B */
void sub_FFF36573(int param_1)
{
 byte bVar1;
 _DAT_0000079c = (undefined2)param_1;
 sub_FFF024D5(param_1 >> 8 & 0xff);
 sub_FFF024D5((uint)(byte)_DAT_0000079c);
 bVar1 = DAT_0008c030;
 DAT_0008c030 = bVar1 | 0x10;
 bVar1 = DAT_0008c030;
 DAT_0008c030 = bVar1 & 0xef;
 return;
}

/* @@ 0xFFF365A3 sub_FFF365A3 | 49B | ghidra | callers(8): sub_FFF1892A, sub_FFF190F0, sub_FFF193E0, sub_FFF19816, sub_FFF19830 */
void sub_FFF365A3(uint param_1,byte param_2)
{
 byte bVar1;
 (&DAT_00003450)[param_1 & 0xff] = param_2;
 sub_FFF02753((param_1 & 0xff) + 1 & 0xff);
 sub_FFF025EC((uint)param_2);
 bVar1 = DAT_0008c030;
 DAT_0008c030 = bVar1 | 0x20;
 bVar1 = DAT_0008c030;
 DAT_0008c030 = bVar1 & 0xdf;
 return;
}

/* @@ 0xFFF365D4 sub_FFF365D4 | 75B | ghidra | callers(1): sub_FFF43FC3 */
void sub_FFF365D4(void)
{
 char cVar1;
 if (((DAT_0000d5a8 & 0x80) == 0) && ((DAT_0000d5f2 & 0xf) == 8)) {
  _DAT_0000086c = DAT_00000774;
  cVar1 = sub_FFF2165E();
  if (cVar1 != '\0') {
   _DAT_0000086c = _DAT_0000086c + DAT_0000077a;
  }
  DAT_0000d6bf = DAT_0000d6bf | 0x80;
 }
 return;
}

/* @@ 0xFFF3661F sub_FFF3661F | 18B | ghidra | callers(1): sub_FFF1C774 */
void sub_FFF3661F(void)
{
 undefined1 *puVar1;
 undefined1 *puVar2;
 int iVar3;
 puVar1 = &DAT_0000c1a0;
 puVar2 = &DAT_fff9c9bf;
 for (iVar3 = 0x12; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = puVar2 + 1;
 }
 return;
}

/* @@ 0xFFF36631 sub_FFF36631 | 33B | ghidra | callers(1): sub_FFF3F253 */
void sub_FFF36631(void)
{
 byte bVar1;
 bVar1 = sub_FFF04C68((uint)DAT_0000d5e9);
 DAT_0000d600 = (&DAT_0000c1a0)[bVar1];
 return;
}

/* @@ 0xFFF36652 sub_FFF36652 | 33B | ghidra | callers(0):  */
void sub_FFF36652(uint param_1,char param_2)
{
 byte bVar1;
 if (param_2 == '\0') {
  bVar1 = sub_FFF04C68(param_1 & 0xff);
  (&DAT_0000c1a0)[bVar1] = DAT_0000d600;
 }
 return;
}

/* @@ 0xFFF36673 sub_FFF36673 | 49B | ghidra | callers(2): sub_FFF366B6, sub_FFF366E3 */
void sub_FFF36673(void)
{
 bool bVar1;
 bVar1 = sub_FFF3F6A2();
 sub_FFF36652((uint)DAT_0000d5e9,bVar1);
 return;
}

/* @@ 0xFFF36683 sub_FFF36683 | 51B | ghidra | callers(1): sub_FFF3F28A */
void sub_FFF36683(void)
{
 bool bVar1;
 byte bVar2;
 bVar1 = sub_FFF3F6A2();
 if (!bVar1) {
  bVar2 = sub_FFF04C68((uint)DAT_0000d5e9);
  DAT_0000d600 = (&DAT_0000c1a0)[bVar2];
  DAT_0000d5ab = DAT_0000d5ab | 0x30;
 }
 return;
}

/* @@ 0xFFF366B6 sub_FFF366B6 | 45B | ghidra | callers(3): sub_FFF04829, sub_FFF086A4, sub_FFF1F00D */
void sub_FFF366B6(char param_1)
{
 byte bVar1;
 bVar1 = DAT_0000d600 & 0x3f;
 if (param_1 != '\0') {
  bVar1 = DAT_0000d600 & 0x1f;
 }
 DAT_0000d600 = bVar1 | param_1 << 6;
 sub_FFF36673();
 DAT_0000d5ab = DAT_0000d5ab | 0x70;
 return;
}

/* @@ 0xFFF366E3 sub_FFF366E3 | 25B | ghidra | callers(2): sub_FFF08408, sub_FFF1F036 */
void sub_FFF366E3(uint param_1)
{
 if ((param_1 & 1) == 0) {
  DAT_0000d600 = DAT_0000d600 & 0xdf;
 }
 else {
  DAT_0000d600 = DAT_0000d600 | 0x20;
 }
 sub_FFF36673();
 DAT_0000d5ab = DAT_0000d5ab | 0x30;
 return;
}

/* @@ 0xFFF366FC sub_FFF366FC | 12B | ghidra | callers(2): sub_FFF086A4, sub_FFF1F00D */
undefined4 sub_FFF366FC(byte param_1)
{
 undefined4 uVar1;
 uVar1 = 1;
 if (param_1 < 0x17) {
  uVar1 = 2;
 }
 return uVar1;
}

/* @@ 0xFFF36708 sub_FFF36708 | 56B | ghidra | callers(3): sub_FFF0AFFB, sub_FFF25B4E, sub_FFF36740 */
byte sub_FFF36708(byte param_1)
{
 byte bVar1;
 byte in_stack_00000004;
 if ((in_stack_00000004 & 0x20) == 0) {
  if ((in_stack_00000004 & 0xc0) == 0) {
   bVar1 = 4;
   if (param_1 < 0x17) {
    bVar1 = 0;
   }
  }
  else {
   bVar1 = in_stack_00000004 >> 6;
   if ((0x16 < param_1) && (bVar1 = 6, param_1 < 0x1c)) {
    bVar1 = 5;
   }
  }
 }
 else {
  bVar1 = 7;
  if (param_1 < 0x17) {
   bVar1 = 3;
  }
 }
 return bVar1;
}

/* @@ 0xFFF36740 sub_FFF36740 | 146B | ghidra | callers(2): sub_FFF1832D, sub_FFF4184B */
void sub_FFF36740(void)
{
 char cVar1;
 byte bVar2;
 byte bVar3;
 undefined2 local_c;
 undefined4 local_8;
 cVar1 = sub_FFF4382A('\0');
 if (cVar1 == '\0') {
  bVar2 = DAT_0000d5e9;
 }
 else {
  sub_FFF04C68(0x1b);
  bVar2 = 0x1b;
 }
 bVar2 = sub_FFF36708(bVar2);
 local_c = *(undefined2 *)(&LAB_fff9c9af + (uint)bVar2 * 2);
 if ((DAT_0000da85 & 0x40) == 0) {
  if (DAT_0000d5e8 < 0x17) {
   local_c = 0x6003;
  }
  else {
   local_c = 7;
  }
 }
 local_8._2_1_ = (byte)((uint)DAT_00000788 >> 8);
 bVar2 = local_8._2_1_ & 7;
 local_8._1_1_ = (byte)((uint)DAT_00000788 >> 0x10);
 bVar3 = local_8._1_1_ & 0xf8;
 local_8._0_1_ = (undefined1)((uint)DAT_00000788 >> 0x18);
 local_8._1_3_ = CONCAT12(bVar3 | (byte)local_c,CONCAT11(bVar2 | local_c._0_1_,(char)DAT_00000788))
 ;
 DAT_00000788 = local_8;
 return;
}

/* @@ 0xFFF367D2 sub_FFF367D2 | 16B | ghidra | callers(1): sub_FFF1C774 */
void sub_FFF367D2(void)
{
 DAT_0000c103 = DAT_0000c103 & 0x3f;
 return;
}

/* @@ 0xFFF367E2 sub_FFF367E2 | 26B | ghidra | callers(1): sub_FFF3EF7E */
void sub_FFF367E2(void)
{
 DAT_0000c103 = DAT_0000c103 & 0x3f;
 DAT_0000b1cf = DAT_0000b1cf & 0x3f;
 return;
}

/* @@ 0xFFF367FC sub_FFF367FC | 91B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF367FC(void)
{
 DAT_0000b1cf = DAT_0000b1cf & 0x3f;
 DAT_0000da71 = 0;
 if (DAT_0000c103 >> 6 == 1) {
  if ((DAT_0000d408 & 0x40) != 0) {
   sub_FFF3ED23(1);
   sub_FFF2ACBA(0);
   sub_FFF3ED23(0);
   return;
  }
 }
 else if ((DAT_0000c103 >> 6 == 2) && (DAT_0000bf33 == '\0')) {
  sub_FFF3F0DB('\x01','\0');
  return;
 }
 return;
}

/* @@ 0xFFF36857 sub_FFF36857 | 81B | ghidra | callers(1): sub_FFF3837A */
void sub_FFF36857(void)
{
 char cVar1;
 DAT_0000b1cf = DAT_0000b1cf & 0x3f;
 if ((DAT_0000d408 & 0x40) != 0) {
  sub_FFF2AC55(0,(DAT_0000d408 & 0x20) != 0);
 }
 cVar1 = '\x01';
 if (DAT_0000bf33 != '\0') {
  cVar1 = '\x02';
 }
 DAT_0000c103 = DAT_0000c103 & 0x3f | cVar1 << 6;
 DAT_0000da71 = 0;
 return;
}

/* @@ 0xFFF368A8 sub_FFF368A8 | 47B | ghidra | callers(17): sub_FFF07B3A, sub_FFF07CB4, sub_FFF07E0E, sub_FFF07FAC, sub_FFF080CC */
bool sub_FFF368A8(void)
{
 bool bVar1;
 bVar1 = (DAT_0000c103 & 0xc0) != 0;
 if (bVar1) {
  sub_FFF36D10();
  DAT_0000c103 = DAT_0000c103 & 0x3f;
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
 }
 return bVar1;
}

/* @@ 0xFFF368D7 sub_FFF368D7 | 8B | ghidra | callers(1): sub_FFF3698E */
void sub_FFF368D7(void)
{
 sub_FFF06F1B();
 sub_FFF06EED();
 return;
}

/* @@ 0xFFF368DF sub_FFF368DF | 175B | ghidra | callers(1): sub_FFF3698E */
undefined4 sub_FFF368DF(void)
{
 int iVar1;
 bool bVar2;
 undefined4 uVar3;
 uVar3 = 1;
 if ((((((((DAT_0000d5a8 & 0x40) == 0) && (iVar1 = sub_FFF3BEB5(), iVar1 == 0)) &&
    (DAT_0000c0d9 != 0x24)) &&
    (((iVar1 = sub_FFF3C35B(0x9c), iVar1 == 0 && (iVar1 = sub_FFF3C35B(0x97), iVar1 == 0)) &&
    ((DAT_0000c0d9 != 0x8d && ((DAT_0000c0d9 != 0x36 && (DAT_0000c0d9 != 0x38)))))))) &&
   ((DAT_0000c0d9 != 0x3c &&
    (((iVar1 = sub_FFF377D9(), iVar1 != 1 && (DAT_0000c0d9 != 6)) && (DAT_0000c0d9 != 7)))))) &&
   (((DAT_0000c0d9 != 0xb && (DAT_0000c0d9 != 0xc)) &&
   (((DAT_0000c0d9 != 0xcf &&
    ((iVar1 = sub_FFF3C35B(0x29), iVar1 == 0 && ((DAT_0000d5a9 & 0x40) == 0)))) &&
    (bVar2 = sub_FFF3E4C5(), !bVar2)))))) &&
  ((((DAT_0000a8a3 & 0x80) == 0 && ((DAT_0000a85e & 0x80) == 0)) &&
   (bVar2 = sub_FFF68830(), !bVar2)))) {
  uVar3 = 0;
 }
 return uVar3;
}

/* @@ 0xFFF3698E sub_FFF3698E | 623B | ghidra | callers(1): sub_FFF28C7C */
uint sub_FFF3698E(void)
{
 undefined4 in_R1;
 int iVar1;
 uint uVar2;
 byte bVar5;
 char cVar6;
 int iVar3;
 bool bVar7;
 bool bVar8;
 undefined4 uVar4;
 if ((DAT_0000c103 & 0xc0) == 0) {
  return in_R1;
 }
 iVar1 = sub_FFF1ECF1();
 if (iVar1 != 0) {
  return iVar1;
 }
 iVar1 = sub_FFF10EC9();
 if (iVar1 != 0) {
  return iVar1;
 }
 if ((((DAT_0000b1cf & 0x80) != 0) && ((DAT_0000b1cf & 0x40) == 0)) && ((DAT_0000d5a8 & 0x40) != 0)
  ) {
  sub_FFF36D10();
 }
 iVar1 = sub_FFF368DF();
 if (iVar1 != 0) {
  DAT_0000da71 = 0;
  DAT_0000da73 = 0;
  DAT_0000da72 = 0;
  return iVar1;
 }
 uVar2 = sub_FFF3DBD5();
 if ((uVar2 != 0) || ((DAT_00008d98 & 0x40) != 0)) {
LAB_fff36be7:
  if (DAT_0000da71 < 0x32) {
   return uVar2;
  }
  DAT_0000da71 = 0x32;
  return uVar2;
 }
 bVar5 = sub_FFF05B29();
 uVar2 = (uint)bVar5;
 if ((uVar2 != 0) || (uVar2 = sub_FFF3A8D3(), uVar2 != 0)) goto LAB_fff36be7;
 cVar6 = sub_FFF4382A('\x01');
 uVar2 = (uint)cVar6;
 if (uVar2 != 0) goto LAB_fff36be7;
 if ((DAT_0000b1cf & 0x80) == 0) {
  if (DAT_0000da71 < 0x32) {
   return 0;
  }
  goto LAB_fff36be2;
 }
 if ((DAT_0000b1cf & 0x40) != 0) {
  sub_FFF36CB5();
  uVar2 = sub_FFF36E42();
  bVar7 = false;
  if (uVar2 == 0) {
   if (((DAT_000007a4 == '\0') ||
     ((cVar6 = sub_FFF407CE(), cVar6 != '\0' && (bVar5 = sub_FFF407D2(), bVar5 == 0)))) ||
    ((bVar8 = sub_FFF18C80(), bVar8 && (bVar8 = sub_FFF18C84(), !bVar8)))) {
LAB_fff36bce:
    uVar2 = sub_FFF36E6F();
    if (uVar2 != 0) goto LAB_fff36bd4;
   }
   else {
    bVar8 = sub_FFF18C93();
    if (bVar8) {
     bVar8 = sub_FFF18CA3();
     uVar2 = (uint)bVar8;
     if (uVar2 == 0) goto LAB_fff36bce;
    }
    else {
     uVar2 = 0;
    }
    DAT_0000da72 = 0;
   }
  }
  else {
LAB_fff36bd4:
   bVar7 = true;
  }
  if (!bVar7) {
   return uVar2;
  }
  iVar1 = sub_FFF3DBD5();
  if (iVar1 != 0) {
   return iVar1;
  }
  goto LAB_fff36be2;
 }
 iVar1 = 0;
 if ((DAT_0000b1cf & 0x20) == 0) {
  uVar2 = 0;
  if (DAT_0000da26 < 0x19) goto LAB_fff36b5a;
  iVar3 = sub_FFF36CB5();
  if (iVar3 != 0) {
   cVar6 = sub_FFF407CE();
   bVar7 = sub_FFF18C80();
   bVar8 = sub_FFF18C93();
   uVar2 = (uint)bVar8;
   if (((cVar6 != '\0') || (bVar7)) || (uVar2 != 0)) {
    DAT_0000b1cf = DAT_0000b1cf | 0x20;
    DAT_0000da5e = 0;
    if (cVar6 == '\x01') {
     uVar2 = sub_FFF407DA();
    }
    DAT_000007a5 = cVar6;
    DAT_000007a6 = bVar7;
    DAT_000007a7 = bVar8;
   }
   else {
    iVar1 = 1;
   }
   DAT_0000d91f = DAT_0000d91f & 0x7f;
   DAT_0000d5ab = DAT_0000d5ab | 0x40;
   goto LAB_fff36b5a;
  }
  iVar1 = 2;
  uVar2 = 0;
 }
 else {
  cVar6 = sub_FFF407CE();
  bVar7 = sub_FFF18C80();
  bVar8 = sub_FFF18C93();
  uVar2 = sub_FFF36CB5();
  if (DAT_000007a5 == '\x01') {
   if (cVar6 == '\x01') {
    bVar5 = sub_FFF407D6();
    uVar2 = (uint)bVar5;
    if (7 < uVar2) {
LAB_fff36aed:
     bVar5 = sub_FFF407D2();
     uVar2 = (uint)bVar5;
     if (uVar2 != 0) goto LAB_fff36af7;
     iVar1 = 2;
    }
   }
   else {
LAB_fff36af7:
    DAT_000007a5 = '\0';
   }
  }
  else if (DAT_000007a5 == '\x02') {
   if (cVar6 != '\x02') goto LAB_fff36af7;
   if (0x21 < DAT_0000da5e) goto LAB_fff36aed;
  }
  if (DAT_000007a6 != '\0') {
   if (bVar7) {
    if (99 < DAT_0000da5e) {
     bVar7 = sub_FFF18C84();
     uVar2 = (uint)bVar7;
     if (uVar2 != 0) goto LAB_fff36b1d;
     iVar1 = 2;
    }
   }
   else {
LAB_fff36b1d:
    DAT_000007a6 = '\0';
   }
  }
  if (DAT_000007a7 != '\0') {
   if (bVar8) {
    if (99 < DAT_0000da5e) {
     bVar7 = sub_FFF18CA3();
     uVar2 = (uint)bVar7;
     if (uVar2 != 0) goto LAB_fff36b43;
     iVar1 = 2;
    }
   }
   else {
LAB_fff36b43:
    DAT_000007a7 = '\0';
   }
  }
  if (((DAT_000007a5 == '\0') && (DAT_000007a6 == '\0')) && (DAT_000007a7 == '\0'))
  goto LAB_fff36b60;
LAB_fff36b5a:
  if (iVar1 == 1) {
LAB_fff36b60:
   DAT_0000b1cf = DAT_0000b1cf | 0x40;
   sub_FFF368D7();
   DAT_0000da73 = 0;
   DAT_0000da72 = 0;
   uVar4 = sub_FFF448A2();
   return uVar4;
  }
 }
 if (iVar1 != 2) {
  return uVar2;
 }
LAB_fff36be2:
 uVar4 = sub_FFF36BFD();
 return uVar4;
}

/* @@ 0xFFF36BFD sub_FFF36BFD | 57B | ghidra | callers(1): sub_FFF3698E */
int sub_FFF36BFD(void)
{
 int iVar1;
 undefined4 uVar2;
 DAT_0000b1cf = DAT_0000b1cf & 0xdf;
 DAT_0000da26 = 0;
 iVar1 = sub_FFF36C36();
 DAT_0000b1cf = DAT_0000b1cf & 0xbf;
 if ((iVar1 == 0) || ((DAT_0000c103 & 0xc0) == 0)) {
  return iVar1;
 }
 sub_FFF368A8();
 uVar2 = sub_FFF05BD0(2);
 return uVar2;
}

/* @@ 0xFFF36C36 sub_FFF36C36 | 59B | ghidra | callers(1): sub_FFF36BFD */
undefined4 sub_FFF36C36(void)
{
 int iVar1;
 undefined4 uVar2;
 uVar2 = 0;
 if ((DAT_0000b1cf & 0x80) == 0) {
  iVar1 = sub_FFF36CD9();
  if (iVar1 == 0) {
   uVar2 = 1;
  }
  else {
   DAT_0000b1cf = DAT_0000b1cf | 0x80;
   sub_FFF06EBE(1);
   sub_FFF36D8F();
   sub_FFF06EBE(0);
   sub_FFF36C71();
  }
 }
 else {
  sub_FFF36D10();
 }
 return uVar2;
}

/* @@ 0xFFF36C71 sub_FFF36C71 | 68B | ghidra | callers(1): sub_FFF36C36 */
void sub_FFF36C71(void)
{
 DAT_0000d91f = DAT_0000d91f | 0x80;
 DAT_000007a4 = 0;
 sub_FFF19602(10);
 DAT_0000aa38 = 1;
 sub_FFF34CA3();
 if (DAT_0000d5b0 != '\0') {
  DAT_0000d5ab = DAT_0000d5ab | 0x20;
  DAT_0000d5b0 = '\0';
 }
 DAT_0000d5ab = DAT_0000d5ab | 0x40;
 return;
}

/* @@ 0xFFF36CB5 sub_FFF36CB5 | 36B | ghidra | callers(1): sub_FFF3698E */
undefined4 sub_FFF36CB5(void)
{
 undefined4 uVar1;
 uVar1 = 0;
 if ((DAT_0000d5b0 != '\0') && (DAT_000007a4 == '\0')) {
  uVar1 = 1;
 }
 DAT_000007a4 = DAT_0000d5b0;
 return uVar1;
}

/* @@ 0xFFF36CD9 sub_FFF36CD9 | 55B | ghidra | callers(1): sub_FFF36C36 */
undefined4 sub_FFF36CD9(void)
{
 bool bVar1;
 if (DAT_0000bf33 == '\0') {
  bVar1 = sub_FFF2AF57((uint)DAT_0000d409);
  if (bVar1) {
   return 0;
  }
 }
 else if ((DAT_0000bb6c & 0x80) != 0) {
  return 0;
 }
 return 1;
}

/* @@ 0xFFF36D10 sub_FFF36D10 | 77B | ghidra | callers(21): sub_FFF0BBF7, sub_FFF0BD6A, sub_FFF20A0A, sub_FFF21097, sub_FFF210C1 */
void sub_FFF36D10(void)
{
 if ((DAT_0000b1cf & 0x80) != 0) {
  if ((DAT_0000b1cf & 0x40) != 0) {
   sub_FFF06EED();
   sub_FFF06F1B();
   DAT_0000b1cf = DAT_0000b1cf & 0xbf;
  }
  DAT_0000b1cf = DAT_0000b1cf & 0x7f;
  sub_FFF06EBE(1);
  sub_FFF36D5D();
  sub_FFF06EBE(0);
  if ((DAT_0000d91f & 0x80) != 0) {
   DAT_0000d91f = DAT_0000d91f & 0x7f;
   DAT_0000d5ab = DAT_0000d5ab | 0x40;
  }
 }
 DAT_0000da71 = 0;
 return;
}

/* @@ 0xFFF36D5D sub_FFF36D5D | 50B | ghidra | callers(1): sub_FFF36D10 */
void sub_FFF36D5D(void)
{
 sub_FFF44847();
 if (DAT_0000c103 >> 6 == 1) {
  sub_FFF2ACBA(0);
  sub_FFF3ED23(0);
 }
 else if (DAT_0000c103 >> 6 == 2) {
  sub_FFF3F0DB('\0','\0');
 }
 sub_FFF04D5B();
 return;
}

/* @@ 0xFFF36D8F sub_FFF36D8F | 57B | ghidra | callers(1): sub_FFF36C36 */
void sub_FFF36D8F(void)
{
 sub_FFF44799();
 DAT_000007a8 = sub_FFF3F6B0();
 if (DAT_0000c103 >> 6 == 1) {
  sub_FFF3ED23(1);
  sub_FFF2ACBA(1);
  return;
 }
 if (DAT_0000c103 >> 6 == 2) {
  sub_FFF3F0DB('\0','\x01');
  return;
 }
 return;
}

/* @@ 0xFFF36DC8 sub_FFF36DC8 | 14B | ghidra | callers(26): sub_FFF07CB4, sub_FFF07E0E, sub_FFF07FAC, sub_FFF1268F, sub_FFF1E125 */
byte sub_FFF36DC8(void)
{
 return DAT_0000c103 >> 6;
}

/* @@ 0xFFF36DD6 sub_FFF36DD6 | 31B | ghidra | callers(35): sub_FFF04CD1, sub_FFF04D5B, sub_FFF05171, sub_FFF070F8, sub_FFF0BBF7 */
undefined4 sub_FFF36DD6(void)
{
 undefined4 uVar1;
 uVar1 = 0;
 if ((DAT_0000c103 >> 6 != 0) && ((DAT_0000b1cf & 0x80) != 0)) {
  uVar1 = 1;
 }
 return uVar1;
}

/* @@ 0xFFF36DF5 sub_FFF36DF5 | 34B | ghidra | callers(7): sub_FFF070F8, sub_FFF0BD6A, sub_FFF21097, sub_FFF210C1, sub_FFF239AC */
undefined4 sub_FFF36DF5(void)
{
 undefined4 uVar1;
 uVar1 = 0;
 if (((DAT_0000c103 >> 6 != 0) && ((DAT_0000b1cf & 0x80) != 0)) && ((DAT_0000b1cf & 0x40) == 0)) {
  uVar1 = 1;
 }
 return uVar1;
}

/* @@ 0xFFF36E17 sub_FFF36E17 | 34B | ghidra | callers(5): sub_FFF070F8, sub_FFF0B6D1, sub_FFF0BBF7, sub_FFF25D6C, sub_FFF43863 */
undefined4 sub_FFF36E17(void)
{
 undefined4 uVar1;
 uVar1 = 0;
 if (((DAT_0000c103 >> 6 != 0) && ((DAT_0000b1cf & 0x80) != 0)) && ((DAT_0000b1cf & 0x40) != 0)) {
  uVar1 = 1;
 }
 return uVar1;
}

/* @@ 0xFFF36E39 sub_FFF36E39 | 9B | ghidra | callers(1): sub_FFF0B6D1 */
undefined4 sub_FFF36E39(void)
{
 return DAT_000007a8;
}

