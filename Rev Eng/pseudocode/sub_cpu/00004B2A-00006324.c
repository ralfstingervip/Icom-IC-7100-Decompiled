/* @@ 0x00004B2A sub_4B2A | 90B | ghidra | callers(1): sub_4C4C */
uint sub_4B2A(uint param_1,undefined1 *param_2)
{
 char cVar1;
 byte bVar2;
 bVar2 = DAT_ram_00ffffe2;
 DAT_ram_00ffffe2 = bVar2 & 0xfb;
 cVar1 = (char)(param_1 >> 8);
 if (cVar1 == '\x01') {
  (*_sub_5FA8)(param_1);
  bVar2 = *param_2;
 }
 else {
  if (cVar1 != '\x02') {
   if (cVar1 != '\x03') {
    if (cVar1 != '\x04') goto LAB_ram_00004b7a;
    (*_sub_5FA8)();
    param_1 = (uint)(byte)*param_2;
    param_2 = param_2 + 1;
   }
   (*_sub_5FA8)(param_1);
   param_1 = (uint)(byte)*param_2;
   param_2 = param_2 + 1;
  }
  (*_sub_5FA8)(param_1);
  (*_sub_5FA8)(*param_2);
  bVar2 = param_2[1];
 }
 param_1 = (*_sub_5FA8)(bVar2);
LAB_ram_00004b7a:
 bVar2 = DAT_ram_00ffffe2;
 DAT_ram_00ffffe2 = bVar2 | 4;
 return param_1;
}

/* @@ 0x00004B84 sub_4B84 | 48B | ghidra | callers(1): sub_4E06 */
void sub_4B84(undefined1 *param_1)
{
 byte bVar1;
 bVar1 = DAT_ram_00ffffe2;
 DAT_ram_00ffffe2 = bVar1 & 0xfb;
 (*_sub_5FA8)(4);
 (*_sub_5FA8)(*param_1);
 (*_sub_5FA8)(param_1[1]);
 (*_sub_5FA8)(param_1[2]);
 (*_sub_5FA8)(param_1[3]);
 bVar1 = DAT_ram_00ffffe2;
 DAT_ram_00ffffe2 = bVar1 | 4;
 return;
}

/* @@ 0x00004BB4 sub_4BB4 | 40B | ghidra | callers(1): sub_4E06 */
void sub_4BB4(undefined1 *param_1)
{
 byte bVar1;
 bVar1 = DAT_ram_00ffffe2;
 DAT_ram_00ffffe2 = bVar1 & 0xfb;
 (*_sub_5FA8)(2);
 (*_sub_5FA8)(*param_1);
 (*_sub_5FA8)(param_1[1]);
 bVar1 = DAT_ram_00ffffe2;
 DAT_ram_00ffffe2 = bVar1 | 4;
 return;
}

/* @@ 0x00004BDC sub_4BDC | 32B | ghidra | callers(2): sub_4C4C, sub_4E06 */
void sub_4BDC(undefined2 param_1)
{
 byte bVar1;
 bVar1 = DAT_ram_00ffffe2;
 DAT_ram_00ffffe2 = bVar1 & 0xdf;
 sub_6020((char)((ushort)param_1 >> 8));
 sub_6020((char)param_1);
 bVar1 = DAT_ram_00ffffe2;
 DAT_ram_00ffffe2 = bVar1 | 0x20;
 bVar1 = DAT_ram_00ffffe2;
 DAT_ram_00ffffe2 = bVar1 | 1;
 return;
}

/* @@ 0x00004BFC sub_4BFC | 80B | ghidra | callers(1): sub_4E06 */
void sub_4BFC(void)
{
 byte bVar2;
 int iVar1;
 if (ram0x00ffe0fe == 9) {
  bVar2 = sub_4462(DAT_ram_00ffe12c + 0x9c5388);
 }
 else {
  bVar2 = DAT_ram_00ffe1d9;
 }
 iVar1 = (uint)bVar2 * 8;
 DAT_ram_00ffe2ac = (&DAT_ram_000061f1)[iVar1];
 DAT_ram_00ffe2ab = (&DAT_ram_000061f0)[iVar1];
 DAT_ram_00ffe2ad = (&DAT_ram_000061f2)[iVar1];
 return;
}

/* @@ 0x00004C4C sub_4C4C | 308B | ghidra | callers(1): sub_4D80 */
void sub_4C4C(undefined4 param_1)
{
 byte bVar1;
 bVar1 = DAT_ram_00ffffe2;
 DAT_ram_00ffffe2 = bVar1 | 4;
 bVar1 = DAT_ram_00ffffe2;
 DAT_ram_00ffffe2 = bVar1 | 0x20;
 bVar1 = DAT_ram_00ffffe2;
 DAT_ram_00ffffe2 = bVar1 | 1;
 bVar1 = DAT_ram_00ffffe5;
 DAT_ram_00ffffe5 = bVar1 & 0xbf;
 bVar1 = 0;
 do {
  param_1 = sub_4B2A(CONCAT31(CONCAT21((short)((uint)param_1 >> 0x10),
                    (&DAT_ram_00006276)[(ushort)((ushort)bVar1 * 5)]),bVar1),
           &DAT_ram_00006277 + (ushort)((ushort)bVar1 * 5));
  bVar1 = bVar1 + 1;
 } while (bVar1 < 6);
 bVar1 = DAT_ram_00ffffe2;
 DAT_ram_00ffffe2 = bVar1 | 8;
 sub_617E(0xffe2a0,0xff);
 DAT_ram_00ffe28a = 0x2900;
 DAT_ram_00ffe28c = 0x2900;
 DAT_ram_00ffe2ac = 0;
 DAT_ram_00ffe2ab = 0;
 DAT_ram_00ffe2ad = 0;
 bVar1 = DAT_ram_00ffffe4;
 DAT_ram_00ffffe4 = bVar1 & 0xfe;
 bVar1 = DAT_ram_00ffffe4;
 DAT_ram_00ffffe4 = bVar1 & 0xfd;
 bVar1 = DAT_ram_00ffffe4;
 DAT_ram_00ffffe4 = bVar1 & 0xfb;
 bVar1 = DAT_ram_00ffffe4;
 DAT_ram_00ffffe4 = bVar1 & 0xf7;
 bVar1 = DAT_ram_00ffffe4;
 DAT_ram_00ffffe4 = bVar1 & 0xef;
 bVar1 = DAT_ram_00ffffe4;
 DAT_ram_00ffffe4 = bVar1 & 0xdf;
 DAT_ram_00ffe2af = 0;
 bVar1 = DAT_ram_00ffffe1;
 DAT_ram_00ffffe1 = bVar1 & 0xfe;
 bVar1 = DAT_ram_00ffffe1;
 DAT_ram_00ffffe1 = bVar1 & 0xf7;
 bVar1 = DAT_ram_00ffffe1;
 DAT_ram_00ffffe1 = bVar1 & 0xef;
 DAT_ram_00ffe2ae = 0;
 bVar1 = DAT_ram_00ffffe5;
 DAT_ram_00ffffe5 = bVar1 & 0x7f;
 DAT_ram_00ffe2b0 = 0;
 bVar1 = 0;
 do {
  sub_4BDC(*(undefined2 *)(&DAT_ram_00006266 + (uint)bVar1 * 2));
  bVar1 = bVar1 + 1;
 } while (bVar1 < 8);
 DAT_ram_00ffe2a8 = 0x2040;
 sub_617E(0xffe2a4,0xff);
 return;
}

/* @@ 0x00004D80 sub_4D80 | 68B | ghidra | callers(1): sub_4272 */
void sub_4D80(void)
{
 undefined4 uVar1;
 uint uVar2;
 if ((DAT_ram_00ffe1d7 >> 6 & 1) == 0) {
  if (DAT_ram_00ffe2aa == '\0') {
   return;
  }
 }
 else {
  DAT_ram_00ffe1d7 = DAT_ram_00ffe1d7 & 0xbf;
  DAT_ram_00ffe2aa = 0;
  uVar1 = sub_5B6C();
  sub_4C4C(uVar1);
  DAT_ram_00ffe2aa = '\x01';
 }
 if ((char)DAT_ram_00ffe1d7 < '\0') {
  DAT_ram_00ffe1d7 = DAT_ram_00ffe1d7 & 0x7f;
  uVar2 = sub_54BE();
  if ((char)uVar2 != '\0') {
   sub_4DC4();
   sub_4E06();
  }
 }
 return;
}

/* @@ 0x00004DC4 sub_4DC4 | 66B | ghidra | callers(1): sub_4D80 */
void sub_4DC4(void)
{
 byte bVar1;
 ushort uVar2;
 short sVar3;
 uint uVar4;
 int iVar5;
 uint uVar6;
 undefined2 extraout_r1;
 undefined2 extraout_r1_00;
 undefined2 extraout_r1_01;
 undefined2 extraout_r1_02;
 uint uVar7;
 uint *puVar8;
 undefined1 auStack_90 [128];
 DAT_ram_00ffe28e = DAT_ram_00ffe130;
 DAT_ram_00ffe292 = DAT_ram_00ffe134;
 if ((DAT_ram_00ffe1d6 & 0xc0) == 0) {
  DAT_ram_00ffe29e = DAT_ram_00ffe29e & 0xbf | ((DAT_ram_00ffe13a & 1) != 0) << 6;
 }
 else {
  DAT_ram_00ffe29e = DAT_ram_00ffe29e & 0xbf;
 }
 DAT_ram_00ffe294 = DAT_ram_00ffe13c;
 DAT_ram_00ffe296 = DAT_ram_00ffe136;
 puVar8 = (uint *)CONCAT22((short)((uint)(auStack_90 + 0x80) >> 0x10),
              (short)(auStack_90 + 0x80) + -0xe);
 uVar6 = DAT_ram_00ffe130;
 if ((DAT_ram_00ffe29e >> 6 & 1) != 0) {
  uVar6 = DAT_ram_00ffe130 + (int)DAT_ram_00ffe13c;
 }
 if (DAT_ram_00ffe134 == 9) {
  uVar7 = DAT_ram_00ffe130 + 0x9c5388;
  iVar5 = uVar6 + (int)*(short *)(&DAT_ram_000062a0 + (uint)DAT_ram_00ffe134 * 2) + 0x807d8e0;
 }
 else {
  iVar5 = uVar6 + (int)*(short *)(&DAT_ram_000062a0 + (uint)DAT_ram_00ffe134 * 2) + 0x76b8558;
  uVar7 = DAT_ram_00ffe130;
  if ((DAT_ram_00ffe134 == 4) || (DAT_ram_00ffe134 == 5)) {
   iVar5 = iVar5 - *(short *)(&DAT_ram_0000629a + (uint)DAT_ram_00ffe136 * 2);
  }
 }
 *(undefined2 *)puVar8 = 0;
 *(int *)((int)puVar8 + 6) = iVar5;
 *(int *)((int)puVar8 + 2) = iVar5;
 uVar6 = *puVar8;
 uVar2 = *(ushort *)(puVar8 + 1);
 if (uVar7 < 30000000) {
  puVar8[-1] = 0x5044;
  uVar4 = sub_60D4((uint)uVar2,0x128);
  *(short *)(puVar8 + 1) = (short)uVar4;
  puVar8[-1] = 0x5052;
  iVar5 = sub_60D4(uVar6,0x128);
  *puVar8 = iVar5 + (uVar4 >> 0x10);
  puVar8[-1] = 0x506e;
  uVar6 = sub_60D4((uint)*(ushort *)(puVar8 + 1),0x10fd);
  *(short *)(puVar8 + 1) = (short)uVar6;
  puVar8[-1] = 0x507e;
  iVar5 = sub_60D4(*puVar8,0x10fd);
  *puVar8 = iVar5 + (uVar6 >> 0x10);
  uVar6 = *(uint *)((int)puVar8 + 2) + 0x58b6f;
  if (uVar6 < *(uint *)((int)puVar8 + 2)) {
   *(short *)puVar8 = *(short *)puVar8 + 1;
  }
  *(uint *)((int)puVar8 + 2) = uVar6;
  uVar6 = *puVar8;
  puVar8[-1] = 0x50ba;
  uVar4 = sub_6098(uVar6,0x956a);
  *puVar8 = uVar4;
  sVar3 = *(short *)(puVar8 + 1);
  puVar8[-1] = 0x50cc;
  sub_6098(uVar6,0x956a);
  puVar8[-1] = 0x50dc;
  uVar6 = sub_6098(CONCAT22(extraout_r1_01,sVar3),0x956a);
  *(short *)(puVar8 + 1) = (short)uVar6;
  uVar6 = *puVar8;
  puVar8[-1] = 0x50f0;
  uVar4 = sub_6098(uVar6,0x13);
  *puVar8 = uVar4;
  sVar3 = *(short *)(puVar8 + 1);
  puVar8[-1] = 0x5102;
  sub_6098(uVar6,0x13);
  puVar8[-1] = 0x5110;
  uVar6 = sub_6098(CONCAT22(extraout_r1_02,sVar3),0x13);
  *(short *)(puVar8 + 1) = (short)uVar6;
  iVar5 = *(int *)((int)puVar8 + 6);
  *(int *)((int)puVar8 + 6) = iVar5 * 4;
  DAT_ram_00ffe286 = iVar5 * 4 + *(int *)((int)puVar8 + 2);
  *(int *)((int)puVar8 + 6) = DAT_ram_00ffe286;
  if (uVar7 < 13900000) goto LAB_ram_00005150;
  DAT_ram_00ffe28a = 0x1600;
  if (uVar7 < 15000000) goto LAB_ram_0000514a;
 }
 else {
  if (uVar7 < 400000000) {
   puVar8[-1] = 0x4f04;
   uVar4 = sub_60D4((uint)uVar2,0x94);
   *(short *)(puVar8 + 1) = (short)uVar4;
   puVar8[-1] = 0x4f12;
   iVar5 = sub_60D4(uVar6,0x94);
   *puVar8 = iVar5 + (uVar4 >> 0x10);
  }
  else {
   puVar8[-1] = 0x4ede;
   uVar4 = sub_60D4((uint)uVar2,0x4a);
   *(short *)(puVar8 + 1) = (short)uVar4;
   puVar8[-1] = 0x4eec;
   iVar5 = sub_60D4(uVar6,0x4a);
   *puVar8 = iVar5 + (uVar4 >> 0x10);
  }
  *(bool *)(puVar8 + 3) = uVar7 < 400000000;
  puVar8[-1] = 0x4f36;
  uVar6 = sub_60D4((uint)*(ushort *)(puVar8 + 1),0x10fd);
  *(short *)(puVar8 + 1) = (short)uVar6;
  puVar8[-1] = 0x4f46;
  iVar5 = sub_60D4(*puVar8,0x10fd);
  *puVar8 = iVar5 + (uVar6 >> 0x10);
  uVar6 = *(uint *)((int)puVar8 + 2) + 0x58b6f;
  if (uVar6 < *(uint *)((int)puVar8 + 2)) {
   *(short *)puVar8 = *(short *)puVar8 + 1;
  }
  *(uint *)((int)puVar8 + 2) = uVar6;
  uVar6 = *puVar8;
  puVar8[-1] = 0x4f84;
  uVar4 = sub_6098(uVar6,0x956a);
  *puVar8 = uVar4;
  sVar3 = *(short *)(puVar8 + 1);
  puVar8[-1] = 0x4f96;
  sub_6098(uVar6,0x956a);
  puVar8[-1] = 0x4fa6;
  uVar6 = sub_6098(CONCAT22(extraout_r1,sVar3),0x956a);
  *(short *)(puVar8 + 1) = (short)uVar6;
  uVar6 = *puVar8;
  puVar8[-1] = 0x4fba;
  uVar4 = sub_6098(uVar6,0x13);
  *puVar8 = uVar4;
  sVar3 = *(short *)(puVar8 + 1);
  puVar8[-1] = 0x4fcc;
  sub_6098(uVar6,0x13);
  puVar8[-1] = 0x4fda;
  uVar6 = sub_6098(CONCAT22(extraout_r1_00,sVar3),0x13);
  *(short *)(puVar8 + 1) = (short)uVar6;
  bVar1 = *(byte *)(puVar8 + 3);
  iVar5 = *(int *)((int)puVar8 + 6);
  if ((int)((uint)(byte)(bVar1 - 0x20) << 0x18) < 0) {
   if ((bVar1 >> 4 & 1) != 0) {
    iVar5 = iVar5 << 0x10;
   }
   if ((bVar1 >> 3 & 1) != 0) {
    iVar5 = iVar5 << 8;
   }
   if ((bVar1 >> 2 & 1) != 0) {
    iVar5 = iVar5 << 4;
   }
   if ((bVar1 >> 1 & 1) != 0) {
    iVar5 = iVar5 << 2;
   }
   if ((bVar1 & 1) != 0) {
    iVar5 = iVar5 << 1;
   }
  }
  else {
   iVar5 = 0;
  }
  DAT_ram_00ffe286 = iVar5 + *(int *)((int)puVar8 + 2);
  if (uVar7 < 13900000) {
LAB_ram_00005150:
   DAT_ram_00ffe28a = 0x2900;
  }
  else {
LAB_ram_0000514a:
   DAT_ram_00ffe28a = 0x3c00;
  }
 }
 puVar8[-1] = 0x515c;
 sub_4BFC();
 if (DAT_ram_00ffe28c == DAT_ram_00ffe28a) {
  if (DAT_ram_00ffe2a0 == DAT_ram_00ffe286) goto LAB_ram_000051be;
LAB_ram_000051a0:
  bVar1 = DAT_ram_00ffffe2;
  DAT_ram_00ffffe2 = bVar1 & 0xf7;
  DAT_ram_00ffe2a0 = DAT_ram_00ffe286;
  puVar8[-1] = (uint)&LAB_ram_000051ba;
  sub_4B84((undefined1 *)&DAT_ram_00ffe286);
 }
 else {
  bVar1 = DAT_ram_00ffffe2;
  DAT_ram_00ffffe2 = bVar1 & 0xf7;
  puVar8[-1] = 0x5188;
  sub_4BB4((undefined1 *)&DAT_ram_00ffe28a);
  DAT_ram_00ffe28c = DAT_ram_00ffe28a;
  if (DAT_ram_00ffe2a0 != DAT_ram_00ffe286) goto LAB_ram_000051a0;
 }
 bVar1 = DAT_ram_00ffffe2;
 DAT_ram_00ffffe2 = bVar1 | 8;
LAB_ram_000051be:
 if (DAT_ram_00ffe2ac != DAT_ram_00ffe2af) {
  bVar1 = DAT_ram_00ffffe4;
  DAT_ram_00ffffe4 = bVar1 & 0xfe | (DAT_ram_00ffe2ac & 1) != 0;
  bVar1 = DAT_ram_00ffffe4;
  DAT_ram_00ffffe4 = bVar1 & 0xfd | ((DAT_ram_00ffe2ac >> 1 & 1) != 0) << 1;
  bVar1 = DAT_ram_00ffffe4;
  DAT_ram_00ffffe4 = bVar1 & 0xfb | ((DAT_ram_00ffe2ac >> 2 & 1) != 0) << 2;
  bVar1 = DAT_ram_00ffffe4;
  DAT_ram_00ffffe4 = bVar1 & 0xf7 | ((DAT_ram_00ffe2ac >> 3 & 1) != 0) << 3;
  bVar1 = DAT_ram_00ffffe4;
  DAT_ram_00ffffe4 = bVar1 & 0xef | ((DAT_ram_00ffe2ac >> 4 & 1) != 0) << 4;
  bVar1 = DAT_ram_00ffffe4;
  DAT_ram_00ffffe4 = bVar1 & 0xdf | ((DAT_ram_00ffe2ac >> 5 & 1) != 0) << 5;
  DAT_ram_00ffe2af = DAT_ram_00ffe2ac;
 }
 if (DAT_ram_00ffe2ab != DAT_ram_00ffe2ae) {
  bVar1 = DAT_ram_00ffffe1;
  DAT_ram_00ffffe1 = bVar1 & 0xfe | (DAT_ram_00ffe2ab & 1) != 0;
  bVar1 = DAT_ram_00ffffe1;
  DAT_ram_00ffffe1 = bVar1 & 0xf7 | ((DAT_ram_00ffe2ab >> 3 & 1) != 0) << 3;
  bVar1 = DAT_ram_00ffffe1;
  DAT_ram_00ffffe1 = bVar1 & 0xef | ((DAT_ram_00ffe2ab >> 4 & 1) != 0) << 4;
  DAT_ram_00ffe2ae = DAT_ram_00ffe2ab;
 }
 if (DAT_ram_00ffe2ad != DAT_ram_00ffe2b0) {
  bVar1 = DAT_ram_00ffffe5;
  DAT_ram_00ffffe5 = bVar1 & 0x7f | (DAT_ram_00ffe2ad < '\0') << 7;
  DAT_ram_00ffe2b0 = DAT_ram_00ffe2ad;
 }
 return;
}

/* @@ 0x00004E06 sub_4E06 | 1720B | ghidra | callers(2): sub_4D80, sub_4DC4 */
void sub_4E06(void)
{
 short sVar1;
 uint uVar2;
 undefined2 extraout_r1;
 undefined2 extraout_r1_00;
 ushort uVar4;
 int iVar3;
 byte bVar6;
 uint uVar5;
 uint *puVar7;
 undefined1 auStack_90 [128];
 DAT_ram_00ffe29e = DAT_ram_00ffe29e & 0x7f | (DAT_ram_00ffe1d6 < '\0') << 7;
 DAT_ram_00ffe298 = DAT_ram_00ffe134;
 DAT_ram_00ffe29c = DAT_ram_00ffe138;
 DAT_ram_00ffe29a = DAT_ram_00ffe136;
 DAT_ram_00ffe299 = DAT_ram_00ffe135;
 puVar7 = (uint *)CONCAT22((short)((uint)(auStack_90 + 0x80) >> 0x10),
              (short)(auStack_90 + 0x80) + -6);
 if (DAT_ram_00ffe134 == 9) {
  iVar3 = 0;
  if (DAT_ram_00ffe2a4 == 0) {
   DAT_ram_00ffe298 = DAT_ram_00ffe134;
   DAT_ram_00ffe299 = DAT_ram_00ffe135;
   DAT_ram_00ffe29a = DAT_ram_00ffe136;
   DAT_ram_00ffe29c = DAT_ram_00ffe138;
   return;
  }
 }
 else {
  iVar3 = *(short *)(&DAT_ram_000062b4 + (uint)DAT_ram_00ffe134 * 2) + 0x664b8;
  bVar6 = *(byte *)((int)&PTR_DAT_ram_0000c080_ram_000062c8 +
          (uint)(ushort)((ushort)(DAT_ram_00ffe1d6 < '\0') * 10) + (uint)DAT_ram_00ffe134
          );
  if ((char)bVar6 < '\0') {
   if ((bVar6 >> 6 & 1) == 0) {
    iVar3 = iVar3 + (uint)DAT_ram_00ffe138;
   }
   else {
    iVar3 = iVar3 - (uint)DAT_ram_00ffe138;
   }
  }
  if ((bVar6 >> 5 & 1) != 0) {
   if ((bVar6 >> 4 & 1) == 0) {
    iVar3 = iVar3 + (uint)*(ushort *)(&DAT_ram_00006294 + (uint)DAT_ram_00ffe135 * 2);
   }
   else {
    iVar3 = iVar3 - (uint)*(ushort *)(&DAT_ram_00006294 + (uint)DAT_ram_00ffe135 * 2);
   }
  }
  if ((bVar6 >> 3 & 1) != 0) {
   iVar3 = iVar3 - (uint)*(ushort *)(&DAT_ram_0000629a + (uint)DAT_ram_00ffe136 * 2);
  }
  *(undefined2 *)puVar7 = 0;
  *(int *)((int)puVar7 + 2) = iVar3;
  for (uVar4 = 0x15; 0xf < uVar4; uVar4 = uVar4 - 0x10) {
   *puVar7 = *(undefined4 *)((int)puVar7 + 2);
   *(short *)(puVar7 + 1) = 0;
  }
  if (uVar4 != 0) {
   uVar5 = (uint)*(ushort *)(puVar7 + 1);
   bVar6 = (byte)uVar4;
   if ((int)((uint)(byte)(bVar6 - 0x20) << 0x18) < 0) {
    if ((bVar6 >> 4 & 1) != 0) {
     uVar5 = uVar5 << 0x10;
    }
    if ((bVar6 >> 3 & 1) != 0) {
     uVar5 = uVar5 << 8;
    }
    if ((bVar6 >> 2 & 1) != 0) {
     uVar5 = uVar5 << 4;
    }
    if ((bVar6 >> 1 & 1) != 0) {
     uVar5 = uVar5 << 2;
    }
    if ((uVar4 & 1) != 0) {
     uVar5 = uVar5 << 1;
    }
   }
   else {
    uVar5 = 0;
   }
   *(short *)(puVar7 + 1) = (short)uVar5;
   uVar2 = *puVar7;
   if ((int)((uint)(byte)(bVar6 - 0x20) << 0x18) < 0) {
    if ((bVar6 >> 4 & 1) != 0) {
     uVar2 = uVar2 << 0x10;
    }
    if ((bVar6 >> 3 & 1) != 0) {
     uVar2 = uVar2 << 8;
    }
    if ((bVar6 >> 2 & 1) != 0) {
     uVar2 = uVar2 << 4;
    }
    if ((bVar6 >> 1 & 1) != 0) {
     uVar2 = uVar2 << 2;
    }
    if ((uVar4 & 1) != 0) {
     uVar2 = uVar2 << 1;
    }
   }
   else {
    uVar2 = 0;
   }
   *puVar7 = uVar2 | uVar5 >> 0x10;
  }
  if (&UNK_ram_00009db7 + (int)*(undefined **)((int)puVar7 + 2) < *(undefined **)((int)puVar7 + 2)
   ) {
   *(short *)puVar7 = *(short *)puVar7 + 1;
  }
  *(undefined **)((int)puVar7 + 2) = &UNK_ram_00009db7 + (int)*(undefined **)((int)puVar7 + 2);
  uVar5 = *puVar7;
  puVar7[-1] = 0x53e4;
  uVar2 = sub_6098(uVar5,0xfa);
  *puVar7 = uVar2;
  sVar1 = *(short *)(puVar7 + 1);
  puVar7[-1] = 0x53f6;
  sub_6098(uVar5,0xfa);
  puVar7[-1] = 0x5404;
  uVar5 = sub_6098(CONCAT22(extraout_r1,sVar1),0xfa);
  *(short *)(puVar7 + 1) = (short)uVar5;
  uVar5 = *puVar7;
  puVar7[-1] = 0x5418;
  uVar2 = sub_6098(uVar5,0x143);
  *puVar7 = uVar2;
  sVar1 = *(short *)(puVar7 + 1);
  puVar7[-1] = 0x542a;
  sub_6098(uVar5,0x143);
  puVar7[-1] = 0x5438;
  uVar5 = sub_6098(CONCAT22(extraout_r1_00,sVar1),0x143);
  *(short *)(puVar7 + 1) = (short)uVar5;
  iVar3 = *(int *)((int)puVar7 + 2);
  if (DAT_ram_00ffe2a4 == iVar3) {
   return;
  }
  if (iVar3 != 0) {
   uVar4 = 0x8000;
   if ((DAT_ram_00ffe2a8._0_1_ >> 3 & 1) != 0) {
    uVar4 = 0x4000;
   }
   DAT_ram_00ffe2a4 = iVar3;
   puVar7[-1] = 0x547c;
   sub_4BDC(uVar4 | (ushort)iVar3 & 0x3fff);
   puVar7[-1] = 0x5484;
   sub_4BDC(uVar4 | (ushort)((uint)(iVar3 << 2) >> 0x10));
   DAT_ram_00ffe2a8 = (DAT_ram_00ffe2a8 ^ 0x800) & 0xffbf;
   goto LAB_ram_000054a8;
  }
 }
 DAT_ram_00ffe2a8 = DAT_ram_00ffe2a8 | 0x40;
 DAT_ram_00ffe2a4 = iVar3;
LAB_ram_000054a8:
 uVar4 = DAT_ram_00ffe2a8;
 puVar7[-1] = 0x54b0;
 sub_4BDC(uVar4);
 return;
}

/* @@ 0x000054BE sub_54BE | 468B | ghidra | callers(1): sub_4D80 */
uint sub_54BE(void)
{
 byte bVar2;
 uint uVar1;
 byte bVar5;
 ushort uVar3;
 char cVar6;
 short sVar4;
 short sVar7;
 uVar1 = sub_4248(&DAT_ram_00ffe142);
 bVar5 = DAT_ram_00ffe1d8 & 0x80;
 if ((bVar5 != 0) || (DAT_ram_00ffe130 != uVar1)) {
  DAT_ram_00ffe130 = uVar1;
 }
 if (((bVar5 != 0) || (DAT_ram_00ffe134 != DAT_ram_00ffe147)) && (DAT_ram_00ffe147 < 0xb)) {
  DAT_ram_00ffe134 = DAT_ram_00ffe147;
 }
 bVar2 = DAT_ram_00ffe148 >> 4;
 if ((bVar2 < 3) && ((bVar5 != 0 || (DAT_ram_00ffe135 != bVar2)))) {
  DAT_ram_00ffe135 = bVar2;
 }
 bVar2 = DAT_ram_00ffe148 & 0xf;
 if ((bVar2 < 3) && ((bVar5 != 0 || (DAT_ram_00ffe136 != bVar2)))) {
  DAT_ram_00ffe136 = bVar2;
 }
 uVar3 = sub_41EA((ushort *)&DAT_ram_00ffe149);
 uVar1 = CONCAT31((int3)(((uint)uVar3 << 0x10) >> 8),DAT_ram_00ffe1d8) & 0xffffff80;
 cVar6 = (char)uVar1;
 if (((cVar6 != '\0') ||
   (uVar3 = (ushort)(uVar1 >> 0x10), uVar1 = CONCAT22(uVar3,DAT_ram_00ffe138),
   DAT_ram_00ffe138 != uVar3)) &&
  ((DAT_ram_00ffe138 = (ushort)(uVar1 >> 0x10), DAT_ram_00ffe138 < 300 ||
   (900 < DAT_ram_00ffe138)))) {
  DAT_ram_00ffe138 = 600;
 }
 uVar3 = (ushort)(DAT_ram_00ffe14b & 0xf);
 if ((cVar6 != '\0') ||
  (uVar3 = CONCAT11(DAT_ram_00ffe13a,DAT_ram_00ffe14b) & 0xff0f,
  (char)(uVar3 >> 8) != (char)uVar3)) {
  DAT_ram_00ffe13a = (undefined1)uVar3;
 }
 sVar4 = sub_41EA((ushort *)&DAT_ram_00ffe14c);
 sVar7 = 1;
 if (DAT_ram_00ffe14b >> 4 != 0) {
  sVar7 = -1;
 }
 uVar1 = CONCAT31((int3)(((uint)(ushort)(sVar4 * sVar7) << 0x10) >> 8),DAT_ram_00ffe1d8) &
     0xffffff80;
 cVar6 = (char)uVar1;
 if ((cVar6 != '\0') ||
  (sVar4 = (short)(uVar1 >> 0x10), uVar1 = CONCAT22(sVar4,DAT_ram_00ffe13c),
  DAT_ram_00ffe13c != sVar4)) {
  DAT_ram_00ffe13c = (short)(uVar1 >> 0x10);
 }
 if ((cVar6 != '\0') || (((DAT_ram_00ffe151 & 1) != 0) != ((DAT_ram_00ffe141 & 1) != 0))) {
  DAT_ram_00ffe141 = DAT_ram_00ffe141 & 0xfe | (DAT_ram_00ffe151 & 1) != 0;
 }
 if ((cVar6 != '\0') || (((DAT_ram_00ffe151 >> 1 & 1) != 0) != ((DAT_ram_00ffe141 >> 1 & 1) != 0)))
 {
  DAT_ram_00ffe141 = DAT_ram_00ffe141 & 0xfd | ((DAT_ram_00ffe151 >> 1 & 1) != 0) << 1;
 }
 if ((cVar6 != '\0') || (DAT_ram_00ffe12c != DAT_ram_00ffe130)) {
  DAT_ram_00ffe12c = DAT_ram_00ffe130;
  DAT_ram_00ffe1d9 = sub_4462(DAT_ram_00ffe130);
  sub_5E8C();
 }
 bVar5 = DAT_ram_00ffe1d6;
 if (((DAT_ram_00ffe1d8 & 0x80) != 0) || (ram0x00ffe0fe != DAT_ram_00ffe134)) {
  unique0x10000111 = (uint)DAT_ram_00ffe134;
 }
 DAT_ram_00ffe1d6 =
   DAT_ram_00ffe1d6 & 0x3f | ((DAT_ram_00ffe141 & 1) != 0) << 7 |
   ((DAT_ram_00ffe141 >> 1 & 1) != 0) << 6;
 bVar2 = DAT_ram_00ffe1d6;
 uVar1 = 0;
 if ((DAT_ram_00ffe12a < '\0') &&
  (((uVar1 = (uint)CONCAT11(DAT_ram_00ffe1d6,DAT_ram_00ffe12a), -1 < (char)DAT_ram_00ffe1d6 ||
   ((bVar5 & 0x10) != 0)) || (ram0x00ffe0fe == 9)))) {
  DAT_ram_00ffe1d6 = DAT_ram_00ffe1d6 | 0x20;
  uVar1 = (uint)bVar2 << 8;
 }
 else {
  uVar1 = CONCAT31((int3)(uVar1 >> 8),1);
 }
 DAT_ram_00ffe1d8 = DAT_ram_00ffe1d8 & 0x7f;
 return uVar1;
}

/* @@ 0x00005692 sub_5692 | 36B | ghidra | callers(1): sub_4272 */
void sub_5692(void)
{
 byte bVar1;
 bVar1 = DAT_ram_00ffffdc;
 DAT_ram_00ffffdc = bVar1 & 0xf7;
 DAT_ram_00ff05d4 = 0;
 bVar1 = DAT_ram_00ff05d6;
 DAT_ram_00ff05d6 = bVar1 | 0x40;
 DAT_ram_00ff05d5 = 0;
 bVar1 = DAT_ram_00ff05d6;
 DAT_ram_00ff05d6 = bVar1 | 0x80;
 return;
}

/* @@ 0x000056B6 sub_56B6 | 130B | ghidra | callers(1): sub_4272 */
void sub_56B6(void)
{
 byte bVar1;
 if ((DAT_ram_00ffe1d7 >> 5 & 1) != 0) {
  DAT_ram_00ffe1d7 = DAT_ram_00ffe1d7 & 0xdf;
  if (((DAT_ram_00ffe1d8 & 0x40) != 0) || (DAT_ram_00ffe13e != DAT_ram_00ffe14e)) {
   DAT_ram_00ffe13e = DAT_ram_00ffe14e;
   bVar1 = DAT_ram_00ffffea;
   DAT_ram_00ffffea = bVar1 & 0xfe | (DAT_ram_00ffe14e & 1) != 0;
  }
  if (((DAT_ram_00ffe1d8 & 0x40) != 0) || (DAT_ram_00ffe13f != DAT_ram_00ffe14f)) {
   DAT_ram_00ffe13f = DAT_ram_00ffe14f;
   DAT_ram_00ff05d4 = DAT_ram_00ffe14f;
  }
  if (((DAT_ram_00ffe1d8 & 0x40) != 0) || (DAT_ram_00ffe140 != DAT_ram_00ffe150)) {
   DAT_ram_00ffe140 = DAT_ram_00ffe150;
   DAT_ram_00ff05d5 = DAT_ram_00ffe150;
  }
  DAT_ram_00ffe1d8 = DAT_ram_00ffe1d8 & 0xbf;
 }
 return;
}

/* @@ 0x00005738 sub_5738 | 570B | ghidra | callers(1): sub_4272 */
void sub_5738(void)
{
 char cVar1;
 uint uVar2;
 undefined3 uVar3;
 byte bVar4;
 byte bVar5;
 undefined2 uVar6;
 undefined4 *puVar7;
 undefined1 auStack_90 [128];
 uVar6 = (undefined2)((uint)(auStack_90 + 0x80) >> 0x10);
 puVar7 = (undefined4 *)CONCAT22(uVar6,(short)(auStack_90 + 0x80) + -0x20);
 puVar7[-1] = 0x5756;
 sub_60EC((undefined4 *)"SX3393 SUB V3.41-E001.00-E00",puVar7 + 1);
 puVar7[-1] = 0x576a;
 sub_60EC((undefined4 *)"1.00-E00",(undefined4 *)CONCAT22(uVar6,(short)(auStack_90 + 0x80) + -8));
 if ((DAT_ram_00ffe1d7 >> 4 & 1) != 0) {
  puVar7[-1] = 0x5778;
  cVar1 = sub_44F4();
  if (cVar1 == '\0') {
   DAT_ram_00ffe1d7 = DAT_ram_00ffe1d7 & 0xef;
   uVar2 = 0x100;
   DAT_ram_00ffe102 = 0xfc;
   if ((DAT_ram_00ffe141 >> 5 & 1) != 0) {
    DAT_ram_00ffe152 = 0;
    *puVar7 = 4;
    puVar7[-1] = 0x57ba;
    sub_6154((undefined4 *)&DAT_ram_00ffe153,(undefined4 *)&DAT_ram_00ffe2b4);
    uVar2 = 2;
    DAT_ram_00ffe103 = DAT_ram_00ffe152;
    do {
     uVar3 = (undefined3)(uVar2 >> 8);
     bVar5 = (char)uVar2 + 1;
     uVar6 = (undefined2)CONCAT31(uVar3,bVar5);
     bVar4 = (&DAT_ram_00ffe153)[uVar2 >> 8];
     if (bVar4 < 0xfb) {
      (&DAT_ram_00ffe102)[uVar2 & 0xff] = bVar4;
     }
     else {
      (&DAT_ram_00ffe102)[uVar2 & 0xff] = 0xff;
      uVar6 = (undefined2)CONCAT31(uVar3,(char)uVar2 + '\x02');
      (&DAT_ram_00ffe102)[bVar5] = bVar4 & 0xf;
     }
     bVar5 = (byte)uVar6;
     bVar4 = (char)((ushort)uVar6 >> 8) + 1;
     uVar2 = (uint)CONCAT11(bVar4,bVar5);
    } while (bVar4 < 4);
    (&DAT_ram_00ffe102)[bVar5] = *(undefined1 *)(puVar7 + 4);
    (&DAT_ram_00ffe102)[(byte)(bVar5 + 1)] = *(undefined1 *)((int)puVar7 + 0x12);
    (&DAT_ram_00ffe102)[CONCAT11(bVar5 + 3,bVar5 + 2) & 0xff] =
      *(undefined1 *)((int)puVar7 + 0x13);
    (&DAT_ram_00ffe102)[(byte)(bVar5 + 3)] = *(undefined1 *)((int)puVar7 + 0x15);
    (&DAT_ram_00ffe102)[(byte)(bVar5 + 4)] = *(undefined1 *)((int)puVar7 + 0x16);
    (&DAT_ram_00ffe102)[CONCAT11(bVar5 + 6,bVar5 + 5) & 0xff] =
      *(undefined1 *)((int)puVar7 + 0x17);
    (&DAT_ram_00ffe102)[(byte)(bVar5 + 6)] = *(undefined1 *)(puVar7 + 6);
    (&DAT_ram_00ffe102)[(byte)(bVar5 + 7)] = *(undefined1 *)((int)puVar7 + 0x1a);
    (&DAT_ram_00ffe102)[CONCAT11(bVar5 + 9,bVar5 + 8) & 0xff] =
      *(undefined1 *)((int)puVar7 + 0x1b);
    (&DAT_ram_00ffe102)[(byte)(bVar5 + 9)] = *(undefined1 *)((int)puVar7 + 0x1d);
    (&DAT_ram_00ffe102)[(byte)(bVar5 + 10)] = *(undefined1 *)((int)puVar7 + 0x1e);
    (&DAT_ram_00ffe102)[CONCAT11(bVar5 + 0xc,bVar5 + 0xb) & 0xff] =
      *(undefined1 *)((int)puVar7 + 0x1f);
    *puVar7 = 0x10;
    puVar7[-1] = 0x58ea;
    sub_617E((int)(&DAT_ram_00ffe102 + (byte)(bVar5 + 0xc)),0);
    uVar2 = (uint)(byte)(bVar5 + 0x1c) << 8;
   }
   bVar4 = (byte)(uVar2 >> 8);
   if ((DAT_ram_00ffe141 >> 4 & 1) != 0) {
    bVar5 = bVar4;
    if ((DAT_ram_00ffe141 >> 5 & 1) == 0) {
     DAT_ram_00ffe152 = 0x20;
     bVar5 = bVar4 + 1;
     (&DAT_ram_00ffe102)[bVar4] = 0x20;
    }
    bVar4 = DAT_ram_00ffe173 & 0x3f;
    uVar2 = (uint)CONCAT11(bVar5 + 1,bVar5);
    DAT_ram_00ffe173 = DAT_ram_00ffe173 & 0x3f;
    (&DAT_ram_00ffe102)[uVar2 & 0xff] = bVar4;
   }
   bVar4 = (byte)(uVar2 >> 8);
   (&DAT_ram_00ffe102)[bVar4] = 0xfe;
   if (1 < (byte)(bVar4 + 1) && bVar4 != 1) {
    puVar7[-1] = 0x594e;
    cVar1 = sub_49B6(0xffe102,bVar4 + 1);
    if (cVar1 == '\0') {
     DAT_ram_00ffe1d7 = DAT_ram_00ffe1d7 | 0x10;
    }
    else {
     DAT_ram_00ffe141 = DAT_ram_00ffe141 & 0xcf;
    }
   }
  }
 }
 return;
}

/* @@ 0x00005972 sub_5972 | 90B | ghidra | callers(1): sub_48C0 */
void sub_5972(char param_1)
{
 byte bVar1;
 if (param_1 == '\0') {
  bVar1 = DAT_ram_00ff0562;
  DAT_ram_00ff0562 = bVar1 & 0xef;
  bVar1 = DAT_ram_00ff0562;
  DAT_ram_00ff0562 = bVar1 & 0xbf;
  DAT_ram_00ffe1da = DAT_ram_00ffe1da & 0x7f;
  DAT_ram_00ffe1d7 = DAT_ram_00ffe1d7 & 0xf7;
  return;
 }
 DAT_ram_00ffe1d2 = 0;
 DAT_ram_00ffe1d3 = 0;
 DAT_ram_00ffe1da = DAT_ram_00ffe1da | 0x80;
 DAT_ram_00ffe1d7 = DAT_ram_00ffe1d7 & 0xf7;
 DAT_ram_00ff0564 = 0x84;
 bVar1 = DAT_ram_00ff0562;
 DAT_ram_00ff0562 = bVar1 | 0x10;
 bVar1 = DAT_ram_00ff0562;
 DAT_ram_00ff0562 = bVar1 | 0x40;
 return;
}

/* @@ 0x000059CC sub_59CC | 122B | ghidra | callers(1): sub_4272 */
void sub_59CC(void)
{
 byte bVar1;
 sub_617E(0xffe1db,0);
 sub_617E(0xffe196,0);
 DAT_ram_00ffe1da = 0;
 bVar1 = DAT_ram_00ffffdd;
 DAT_ram_00ffffdd = bVar1 & 0xdf;
 DAT_ram_00ff0562 = 0;
 DAT_ram_00ff0065 = 0x40;
 bVar1 = DAT_ram_00ff004b;
 DAT_ram_00ff004b = bVar1 & 0x88 | 0x33;
 DAT_ram_00ff0065 = 0;
 sub_4418(0xff0302,'\x01');
 bVar1 = DAT_ram_00ff0002;
 DAT_ram_00ff0002 = bVar1 | 0x40;
 bVar1 = DAT_ram_00ff0002;
 DAT_ram_00ff0002 = bVar1 | 0x80;
 return;
}

/* @@ 0x00005A46 App_Vec_045_046 | 72B | ghidra | callers(1): ? */
void App_Vec_045_046(void)
{
 undefined1 uVar1;
 byte bVar2;
 uVar1 = DAT_ram_00ff0565;
 bVar2 = DAT_ram_00ff0564;
 DAT_ram_00ff0564 = 0x84;
 if ((bVar2 & 0x30) == 0) {
  if (0x3b < DAT_ram_00ffe1d2) {
   DAT_ram_00ffe1d2 = 0;
  }
  bVar2 = DAT_ram_00ffe1d2 + 1;
  (&DAT_ram_00ffe196)[DAT_ram_00ffe1d2] = uVar1;
  if (0x3b < bVar2) {
   bVar2 = 0;
  }
  DAT_ram_00ffe1d7 = DAT_ram_00ffe1d7 | 8;
  DAT_ram_00ffe1d2 = bVar2;
 }
 return;
}

/* @@ 0x00005A8E sub_5A8E | 186B | ghidra | callers(1): sub_5B48 */
void sub_5A8E(void)
{
 byte bVar1;
 uint uVar2;
 uint uVar3;
 char cVar4;
 byte bVar5;
 bVar1 = DAT_ram_00ffe1d2;
 DAT_ram_00ffe1d7 = DAT_ram_00ffe1d7 & 0xf7;
 uVar3 = (uint)DAT_ram_00ffe1d3 << 8;
 DAT_ram_00ffe255 = 1;
 DAT_ram_00ffe1db = 0xfd;
 do {
  bVar5 = (byte)(uVar3 >> 8);
  if (0x3b < bVar5) {
   bVar5 = 0;
  }
  uVar3 = (uint)CONCAT11(bVar5 + 1,(&DAT_ram_00ffe196)[bVar5]);
  if (0x3b < (byte)(bVar5 + 1)) {
   uVar3 = (uint)(byte)(&DAT_ram_00ffe196)[bVar5];
  }
  uVar2 = (uint)DAT_ram_00ffe255;
  if ((byte)uVar3 < 0xfb) {
   DAT_ram_00ffe255 = DAT_ram_00ffe255 + 1;
   (&DAT_ram_00ffe1db)[uVar2] = (byte)uVar3;
  }
  else {
   DAT_ram_00ffe255 = DAT_ram_00ffe255 + 1;
   (&DAT_ram_00ffe1db)[uVar2] = 0xff;
   uVar3 = uVar3 & 0xffffff0f;
   uVar2 = (uint)DAT_ram_00ffe255;
   DAT_ram_00ffe255 = DAT_ram_00ffe255 + 1;
   *(char *)(uVar2 - 0x1e25) = (char)uVar3;
  }
  bVar5 = (byte)(uVar3 >> 8);
 } while (bVar5 != bVar1);
 uVar3 = (uint)DAT_ram_00ffe255;
 DAT_ram_00ffe255 = DAT_ram_00ffe255 + 1;
 *(undefined1 *)(uVar3 - 0x1e25) = 0xfe;
 if (2 < DAT_ram_00ffe255) {
  cVar4 = sub_49B6(0xffe1db,DAT_ram_00ffe255);
  if (cVar4 == '\x01') {
   DAT_ram_00ffe1d3 = bVar5;
  }
  else {
   DAT_ram_00ffe1d7 = DAT_ram_00ffe1d7 | 8;
  }
 }
 return;
}

/* @@ 0x00005B48 sub_5B48 | 28B | ghidra | callers(1): sub_4272 */
void sub_5B48(void)
{
 char cVar1;
 if (((DAT_ram_00ffe1d7 >> 3 & 1) != 0) && (DAT_ram_00ffe1da < '\0')) {
  cVar1 = sub_44F4();
  if (cVar1 == '\0') {
   sub_5A8E();
  }
 }
 return;
}

/* @@ 0x00005B64 sub_5B64 | 8B | ghidra | callers(0):  */
void sub_5B64(void)
{
 DAT_ram_00ffe2b2 = 0xff;
 return;
}

/* @@ 0x00005B6C sub_5B6C | 106B | ghidra | callers(2): sub_4D80, sub_5BE2 */
undefined4 sub_5B6C(void)
{
 char cVar1;
 byte bVar2;
 undefined *in_er0;
 undefined4 uVar3;
 byte bVar4;
 bVar4 = 0;
 if ((DAT_ram_00ffe2aa != '\0') &&
  (in_er0 = (undefined *)CONCAT31((int3)((uint)in_er0 >> 8),DAT_ram_00ffe12a),
  DAT_ram_00ffe12a < '\0')) {
  in_er0 = &UNK_ram_000061ec + (uint)DAT_ram_00ffe1d9 * 8;
  cVar1 = (&DAT_ram_000061f3)[(uint)DAT_ram_00ffe1d9 * 8];
  if (cVar1 == '\0') {
   bVar4 = 0x28;
  }
  else {
   in_er0 = (undefined *)CONCAT31((int3)((uint)in_er0 >> 8),cVar1);
   if (cVar1 == '\x01') {
    bVar4 = 0x48;
   }
   else {
    bVar4 = 8;
    if (cVar1 == '\x02') {
     bVar4 = 0x88;
    }
   }
  }
 }
 uVar3 = CONCAT31((int3)((uint)in_er0 >> 8),DAT_ram_00ffe2b2);
 if (DAT_ram_00ffe2b2 != bVar4) {
  bVar2 = DAT_ram_00ffffe0;
  DAT_ram_00ffffe0 = bVar2 & 0xf7 | ((bVar4 >> 3 & 1) != 0) << 3;
  bVar2 = DAT_ram_00ffffe0;
  DAT_ram_00ffffe0 = bVar2 & 0xdf | ((bVar4 >> 5 & 1) != 0) << 5;
  bVar2 = DAT_ram_00ffffe0;
  DAT_ram_00ffffe0 = bVar2 & 0xbf | ((bVar4 >> 6 & 1) != 0) << 6;
  bVar2 = DAT_ram_00ffffe0;
  DAT_ram_00ffffe0 = bVar2 & 0x7f | ((char)bVar4 < '\0') << 7;
  DAT_ram_00ffe2b2 = bVar4;
 }
 return uVar3;
}

/* @@ 0x00005BD6 sub_5BD6 | 20B | ghidra | callers(1): sub_4272 */
void sub_5BD6(void)
{
 DAT_ram_00ffe12a = 0;
 sub_5B64();
 return;
}

/* @@ 0x00005BE2 sub_5BE2 | 112B | ghidra | callers(1): sub_4272 */
void sub_5BE2(void)
{
 bool bVar1;
 byte bVar2;
 char cVar3;
 bVar2 = DAT_ram_00ffffe0;
 bVar1 = (bVar2 >> 2 & 1) != 0;
 if ((char)DAT_ram_00ffe12a < '\0' != bVar1) {
  cVar3 = '\0';
  if ((((bVar1) && ((DAT_ram_00ffe1d6 >> 4 & 1) == 0)) && ((char)DAT_ram_00ffe1d6 < '\0')) &&
   (ram0x00ffe0fe != 9)) {
   cVar3 = '\x01';
  }
  DAT_ram_00ffe12a = DAT_ram_00ffe12a & 0x7f | cVar3 << 7;
 }
 if ((DAT_ram_00ffe1d6 >> 5 & 1) != 0) {
  DAT_ram_00ffe1d6 = DAT_ram_00ffe1d6 & 0xdf;
  DAT_ram_00ffe12a = DAT_ram_00ffe12a & 0x7f;
  DAT_ram_00ffe1d7 = DAT_ram_00ffe1d7 | 0x80;
 }
 sub_5B6C();
 return;
}

/* @@ 0x00005C52 sub_5C52 | 74B | ghidra | callers(1): sub_4272 */
void sub_5C52(void)
{
 int iVar1;
 int iVar2;
 char cVar3;
 sub_617E(0xffe2b8,0xff);
 cVar3 = '!';
 iVar2 = 0;
 do {
  iVar1 = *(int *)("SX3393 SUB V3.41-E001.00-E00" + iVar2 * 4 + 0x1c);
  (&DAT_ram_00ffe2b8)[iVar2] = iVar1;
  if (iVar1 == -1) {
   return;
  }
  iVar2 = iVar2 + 1;
  cVar3 = cVar3 + -1;
 } while (cVar3 != '\0');
 return;
}

/* @@ 0x00005C9C sub_5C9C | 36B | ghidra | callers(0):  */
undefined4 sub_5C9C(undefined4 param_1)
{
 byte bVar1;
 short sVar2;
 bVar1 = (byte)((uint)param_1 >> 8);
 if ((char)param_1 == '\0') {
  sVar2 = bVar1 + 6;
 }
 else {
  sVar2 = bVar1 + 8;
 }
 return *(undefined4 *)("SX3393 SUB V3.41-E001.00-E00" + sVar2 * 4 + 0x1c);
}

/* @@ 0x00005CC0 sub_5CC0 | 460B | ghidra | callers(1): sub_4272 */
void sub_5CC0(void)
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
 uint uVar11;
 char cVar12;
 byte bVar13;
 byte bVar14;
 uint uVar15;
 byte bVar16;
 byte *pbVar17;
 undefined1 auStack_94 [128];
 pbVar17 = (byte *)CONCAT22((short)((uint)(auStack_94 + 0x80) >> 0x10),
              (short)(auStack_94 + 0x80) + -8);
 bVar4 = DAT_ram_00ffffe4;
 bVar5 = DAT_ram_00ffffe4;
 bVar6 = DAT_ram_00ffffe4;
 bVar7 = DAT_ram_00ffffe4;
 bVar8 = DAT_ram_00ffffe4;
 bVar9 = DAT_ram_00ffffe4;
 bVar1 = DAT_ram_00ffffe1;
 bVar2 = DAT_ram_00ffffe1;
 uVar15 = 0;
 bVar14 = 0;
 bVar13 = 0;
 bVar3 = 1;
 bVar16 = 0;
 do {
  bVar10 = DAT_ram_00ffffe4;
  DAT_ram_00ffffe4 = bVar10 & 0xfe | bVar3;
  bVar3 = DAT_ram_00ffffe4;
  DAT_ram_00ffffe4 = bVar3 & 0xfd;
  bVar3 = DAT_ram_00ffffe4;
  DAT_ram_00ffffe4 = bVar3 & 0xfb;
  bVar3 = DAT_ram_00ffffe4;
  DAT_ram_00ffffe4 = bVar3 & 0xf7;
  bVar3 = DAT_ram_00ffffe4;
  DAT_ram_00ffffe4 = bVar3 & 0xef;
  bVar3 = DAT_ram_00ffffe4;
  DAT_ram_00ffffe4 = bVar3 & 0xdf;
  bVar3 = DAT_ram_00ffffe1;
  DAT_ram_00ffffe1 = bVar3 & 0xfe;
  bVar3 = DAT_ram_00ffffe1;
  DAT_ram_00ffffe1 = bVar3 & 0xf7;
  pbVar17[-0xffffffff00000004] = 0;
  pbVar17[-0xffffffff00000003] = 0;
  pbVar17[-0xffffffff00000002] = 0x5d;
  pbVar17[-0xffffffff00000001] = 0x82;
  sub_5FA0(0x43);
  uVar15 = (uint)CONCAT11((byte)(uVar15 >> 8) >> 1,(byte)uVar15 >> 1);
  bVar14 = bVar14 >> 1;
  bVar13 = bVar13 >> 1;
  do {
   pbVar17[6] = (char)(uVar15 >> 8) < '\0';
   uVar11 = (uint)CONCAT11((char)bVar13 < '\0',10);
   pbVar17[4] = bVar16;
   do {
    bVar16 = DAT_ram_00ffffe9;
    if (((bVar16 >> 4 & 1) != 0) != (bool)pbVar17[6]) {
     bVar16 = pbVar17[4];
     uVar15 = (uint)(ushort)((ushort)uVar15 ^ 0x8000);
     goto LAB_ram_00005e0e;
    }
    bVar16 = DAT_ram_00ffffe9;
    if (((bVar16 >> 5 & 1) != 0) != (char)uVar15 < '\0') {
     bVar16 = pbVar17[4];
     uVar15 = uVar15 ^ 0x80;
     goto LAB_ram_00005e0e;
    }
    bVar16 = DAT_ram_00ffffe9;
    if (((bVar16 >> 6 & 1) != 0) != (char)bVar14 < '\0') {
     bVar16 = pbVar17[4];
     bVar14 = bVar14 ^ 0x80;
     goto LAB_ram_00005e0e;
    }
    cVar12 = DAT_ram_00ffffe9;
    if (cVar12 < '\0' != SUB41(uVar11 >> 8,0)) {
     bVar16 = pbVar17[4];
     bVar13 = bVar13 ^ 0x80;
     goto LAB_ram_00005e0e;
    }
    cVar12 = (char)uVar11 + -1;
    uVar11 = CONCAT31((int3)(uVar11 >> 8),cVar12);
   } while (cVar12 != '\0');
   bVar16 = pbVar17[4];
LAB_ram_00005e0e:
  } while ((char)uVar11 != '\0');
  bVar3 = 0;
  bVar16 = bVar16 + 1;
  if (7 < bVar16) {
   *pbVar17 = ~bVar13;
   pbVar17[1] = ~bVar14;
   pbVar17[2] = ~(byte)uVar15;
   pbVar17[3] = ~(byte)(uVar15 >> 8);
   pbVar17[-0xffffffff00000004] = 0;
   pbVar17[-0xffffffff00000003] = 0;
   pbVar17[-0xffffffff00000002] = 0x5e;
   pbVar17[-0xffffffff00000001] = 0x4a;
   sub_60EC((undefined4 *)pbVar17,(undefined4 *)&DAT_ram_00ffe2b4);
   bVar16 = DAT_ram_00ffffe4;
   DAT_ram_00ffffe4 = bVar16 & 0xfe | (bVar4 & 1) != 0;
   bVar16 = DAT_ram_00ffffe4;
   DAT_ram_00ffffe4 = bVar16 & 0xfd | ((bVar5 >> 1 & 1) != 0) << 1;
   bVar16 = DAT_ram_00ffffe4;
   DAT_ram_00ffffe4 = bVar16 & 0xfb | ((bVar6 >> 2 & 1) != 0) << 2;
   bVar16 = DAT_ram_00ffffe4;
   DAT_ram_00ffffe4 = bVar16 & 0xf7 | ((bVar7 >> 3 & 1) != 0) << 3;
   bVar16 = DAT_ram_00ffffe4;
   DAT_ram_00ffffe4 = bVar16 & 0xef | ((bVar8 >> 4 & 1) != 0) << 4;
   bVar16 = DAT_ram_00ffffe4;
   DAT_ram_00ffffe4 = bVar16 & 0xdf | ((bVar9 >> 5 & 1) != 0) << 5;
   bVar16 = DAT_ram_00ffffe1;
   DAT_ram_00ffffe1 = bVar16 & 0xfe | (bVar1 & 1) != 0;
   bVar16 = DAT_ram_00ffffe1;
   DAT_ram_00ffffe1 = bVar16 & 0xf7 | ((bVar2 >> 3 & 1) != 0) << 3;
   return;
  }
 } while( true );
}

/* @@ 0x00005E8C sub_5E8C | 8B | ghidra | callers(1): sub_54BE */
void sub_5E8C(void)
{
 DAT_ram_00ffe1d6 = DAT_ram_00ffe1d6 & 0xef;
 return;
}

/* @@ 0x00005E94 sub_5E94 | 24B | ghidra | callers(0):  */
undefined2 sub_5E94(ushort param_1)
{
 ushort uVar1;
 uVar1 = (param_1 & 0xff) / 10;
 return CONCAT11((char)(uVar1 / 10),(char)((param_1 & 0xff) % 10) + (char)(uVar1 % 10) * '\x10');
}

/* @@ 0x00005EAC sub_5EAC | 48B | ghidra | callers(0):  */
undefined4 sub_5EAC(uint param_1)
{
 char cVar1;
 ushort uVar2;
 ushort uVar3;
 uVar3 = (ushort)((param_1 & 0xffff) % 10000);
 uVar2 = uVar3 / 100;
 uVar3 = uVar3 % 100;
 cVar1 = (char)(uVar3 / 10) * '\x10' + (char)(uVar3 % 10);
 uVar3 = CONCAT11(10,cVar1) >> 8;
 return CONCAT31(CONCAT21((short)((param_1 & 0xffff) / 10000),
             (char)(uVar2 % uVar3) + (char)(uVar2 / uVar3) * '\x10'),cVar1);
}

/* @@ 0x00005EDC sub_5EDC | 54B | ghidra | callers(0):  */
undefined4 sub_5EDC(int param_1,int param_2)
{
 byte bVar1;
 byte bVar3;
 byte bVar2;
 undefined3 uVar4;
 uint uVar5;
 byte bVar6;
 byte *pbVar7;
 byte *pbVar8;
 bool bVar9;
 byte in_stack_00000005;
 uVar5 = (uint)in_stack_00000005;
 pbVar7 = (byte *)(param_1 + uVar5);
 pbVar8 = (byte *)(param_2 + uVar5);
 bVar9 = false;
 do {
  pbVar8 = pbVar8 + -1;
  pbVar7 = pbVar7 + -1;
  bVar6 = *pbVar8;
  bVar1 = *pbVar7;
  bVar2 = bVar6 + bVar1;
  uVar4 = (undefined3)(CONCAT22((short)((uint)param_1 >> 0x10),CONCAT11(bVar1,bVar6)) >> 8);
  bVar3 = bVar2 + bVar9;
  bVar1 = (9 < (bVar3 & 0xf) || 0xf < (byte)((bVar2 & 0xf) + bVar9)) * '\x06' |
      (0x99 < bVar3 || (CARRY1(bVar2,bVar9) || CARRY1(bVar6,bVar1))) * '`';
  bVar6 = bVar3 + bVar1;
  bVar9 = CARRY1(bVar3,bVar1);
  param_1 = CONCAT31(uVar4,bVar6);
  *pbVar8 = bVar6;
  bVar6 = (char)uVar5 - 1;
  uVar5 = (uint)bVar6;
 } while (bVar6 != 0);
 return CONCAT31(uVar4,bVar9);
}

/* @@ 0x00005F12 sub_5F12 | 54B | ghidra | callers(0):  */
undefined4 sub_5F12(int param_1,int param_2)
{
 byte bVar1;
 char cVar3;
 byte bVar2;
 bool bVar4;
 undefined3 uVar5;
 uint uVar6;
 byte bVar7;
 byte *pbVar8;
 byte *pbVar9;
 bool bVar10;
 byte in_stack_00000005;
 uVar6 = (uint)in_stack_00000005;
 pbVar8 = (byte *)(param_1 + uVar6);
 pbVar9 = (byte *)(param_2 + uVar6);
 bVar10 = false;
 do {
  pbVar9 = pbVar9 + -1;
  pbVar8 = pbVar8 + -1;
  bVar7 = *pbVar9;
  bVar1 = *pbVar8;
  bVar2 = bVar7 - bVar1;
  uVar5 = (undefined3)(CONCAT22((short)((uint)param_1 >> 0x10),CONCAT11(bVar1,bVar7)) >> 8);
  cVar3 = bVar2 - bVar10;
  bVar4 = (bVar2 & 0xf) < bVar10;
  bVar10 = bVar2 < bVar10 || bVar7 < bVar1;
  bVar7 = cVar3 + bVar10 * -0x60 + bVar4 * -6;
  param_1 = CONCAT31(uVar5,bVar7);
  *pbVar9 = bVar7;
  bVar7 = (char)uVar6 - 1;
  uVar6 = (uint)bVar7;
 } while (bVar7 != 0);
 return CONCAT31(uVar5,bVar10);
}

/* @@ 0x00005F48 sub_5F48 | 44B | ghidra | callers(0):  */
undefined4 sub_5F48(int param_1,byte param_2)
{
 char cVar1;
 char cVar2;
 bool bVar3;
 undefined3 uVar4;
 uint uVar5;
 byte bVar6;
 char *pcVar7;
 bool bVar8;
 uVar5 = (uint)param_2;
 pcVar7 = (char *)(param_1 + uVar5);
 bVar8 = false;
 do {
  pcVar7 = pcVar7 + -1;
  cVar1 = *pcVar7;
  uVar4 = CONCAT21((short)((uint)param_1 >> 0x10),cVar1);
  bVar6 = -cVar1;
  cVar2 = bVar6 - bVar8;
  bVar3 = (bVar6 & 0xf) < bVar8;
  bVar8 = bVar6 < bVar8 || cVar1 != '\0';
  cVar2 = cVar2 + bVar8 * -0x60 + bVar3 * -6;
  param_1 = CONCAT31(uVar4,cVar2);
  *pcVar7 = cVar2;
  bVar6 = (char)uVar5 - 1;
  uVar5 = (uint)bVar6;
 } while (bVar6 != 0);
 return CONCAT31(uVar4,bVar8);
}

/* @@ 0x00005F74 sub_5F74 | 22B | ghidra | callers(0):  */
void sub_5F74(undefined1 *param_1,undefined1 *param_2)
{
 char in_stack_00000005;
 for (; in_stack_00000005 != '\0'; in_stack_00000005 = in_stack_00000005 + -1) {
  *param_2 = *param_1;
  param_1 = param_1 + 1;
  param_2 = param_2 + 1;
 }
 return;
}

/* @@ 0x00005F8A sub_5F8A | 22B | ghidra | callers(0):  */
void sub_5F8A(byte param_1)
{
 undefined4 uVar1;
 undefined4 uVar2;
 char cVar3;
 do {
  uVar1 = CONCAT31((uint3)param_1,0xf6);
  do {
   uVar2 = uVar1;
   cVar3 = (char)uVar2 + -1;
   uVar1 = CONCAT31((int3)((uint)uVar2 >> 8),cVar3);
  } while (cVar3 != '\0');
  param_1 = (char)((uint)uVar2 >> 8) - 1;
 } while (param_1 != 0);
 return;
}

/* @@ 0x00005FA0 sub_5FA0 | 6B | ghidra | callers(2): sub_4418, sub_5CC0 */
void sub_5FA0(short param_1)
{
 do {
  param_1 = param_1 + -1;
 } while (param_1 != 0);
 return;
}

/* @@ 0x00005FA6 nullsub_2 | 2B | ghidra | callers(0):  */
void nullsub_2(void)
{
 return;
}

/* @@ 0x00005FA8 sub_5FA8 | 120B | ghidra | callers(0):  */
ushort sub_5FA8(char param_1)
{
 byte bVar1;
 byte bVar2;
 ushort uVar3;
 char cVar4;
 byte bVar5;
 byte bVar6;
 bVar2 = DAT_ram_00ffffe2;
 uVar3 = CONCAT11(bVar2 & 0xfd | (param_1 < '\0') << 1,param_1 << 1 | 1U >> 1 - (param_1 < '\0')) &
     0xfeff;
 bVar2 = (byte)(uVar3 >> 8);
 DAT_ram_00ffffe2 = bVar2;
 cVar4 = (char)uVar3;
 DAT_ram_00ffffe2 = bVar2 | 1;
 bVar5 = cVar4 << 1 | 1U >> 1 - (cVar4 < '\0');
 bVar2 = bVar2 & 0xfd;
 bVar1 = bVar2 | (cVar4 < '\0') << 1;
 DAT_ram_00ffffe2 = bVar1;
 DAT_ram_00ffffe2 = bVar1 | 1;
 bVar6 = bVar5 << 1 | 1U >> 1 - ((char)bVar5 < '\0');
 bVar1 = bVar2 | ((char)bVar5 < '\0') << 1;
 DAT_ram_00ffffe2 = bVar1;
 DAT_ram_00ffffe2 = bVar1 | 1;
 bVar5 = bVar6 << 1 | 1U >> 1 - ((char)bVar6 < '\0');
 bVar1 = bVar2 | ((char)bVar6 < '\0') << 1;
 DAT_ram_00ffffe2 = bVar1;
 DAT_ram_00ffffe2 = bVar1 | 1;
 bVar6 = bVar5 << 1 | 1U >> 1 - ((char)bVar5 < '\0');
 bVar1 = bVar2 | ((char)bVar5 < '\0') << 1;
 DAT_ram_00ffffe2 = bVar1;
 DAT_ram_00ffffe2 = bVar1 | 1;
 bVar5 = bVar6 << 1 | 1U >> 1 - ((char)bVar6 < '\0');
 bVar1 = bVar2 | ((char)bVar6 < '\0') << 1;
 DAT_ram_00ffffe2 = bVar1;
 DAT_ram_00ffffe2 = bVar1 | 1;
 bVar6 = bVar5 << 1 | 1U >> 1 - ((char)bVar5 < '\0');
 bVar1 = bVar2 | ((char)bVar5 < '\0') << 1;
 DAT_ram_00ffffe2 = bVar1;
 DAT_ram_00ffffe2 = bVar1 | 1;
 bVar2 = bVar2 | ((char)bVar6 < '\0') << 1;
 DAT_ram_00ffffe2 = bVar2;
 uVar3 = CONCAT11(bVar2,bVar6 << 1 | 1U >> 1 - ((char)bVar6 < '\0')) | 0x100;
 DAT_ram_00ffffe2 = (char)(uVar3 >> 8);
 return uVar3;
}

/* @@ 0x00006020 sub_6020 | 120B | ghidra | callers(1): sub_4BDC */
undefined2 sub_6020(char param_1)
{
 ushort uVar1;
 byte bVar2;
 byte bVar3;
 char cVar5;
 byte bVar4;
 byte bVar6;
 bVar2 = DAT_ram_00ffffe2;
 bVar2 = bVar2 & 0xfd | (param_1 < '\0') << 1;
 DAT_ram_00ffffe2 = bVar2 | 1;
 uVar1 = CONCAT11(bVar2,param_1 << 1 | 1U >> 1 - (param_1 < '\0')) & 0xfeff;
 bVar2 = (byte)(uVar1 >> 8);
 DAT_ram_00ffffe2 = bVar2;
 cVar5 = (char)uVar1;
 bVar4 = cVar5 << 1 | 1U >> 1 - (cVar5 < '\0');
 bVar2 = bVar2 & 0xfd;
 bVar3 = bVar2 | (cVar5 < '\0') << 1;
 DAT_ram_00ffffe2 = bVar3 | 1;
 DAT_ram_00ffffe2 = bVar3;
 bVar6 = bVar4 << 1 | 1U >> 1 - ((char)bVar4 < '\0');
 bVar3 = bVar2 | ((char)bVar4 < '\0') << 1;
 DAT_ram_00ffffe2 = bVar3 | 1;
 DAT_ram_00ffffe2 = bVar3;
 bVar4 = bVar6 << 1 | 1U >> 1 - ((char)bVar6 < '\0');
 bVar3 = bVar2 | ((char)bVar6 < '\0') << 1;
 DAT_ram_00ffffe2 = bVar3 | 1;
 DAT_ram_00ffffe2 = bVar3;
 bVar6 = bVar4 << 1 | 1U >> 1 - ((char)bVar4 < '\0');
 bVar3 = bVar2 | ((char)bVar4 < '\0') << 1;
 DAT_ram_00ffffe2 = bVar3 | 1;
 DAT_ram_00ffffe2 = bVar3;
 bVar4 = bVar6 << 1 | 1U >> 1 - ((char)bVar6 < '\0');
 bVar3 = bVar2 | ((char)bVar6 < '\0') << 1;
 DAT_ram_00ffffe2 = bVar3 | 1;
 DAT_ram_00ffffe2 = bVar3;
 bVar6 = bVar4 << 1 | 1U >> 1 - ((char)bVar4 < '\0');
 bVar3 = bVar2 | ((char)bVar4 < '\0') << 1;
 DAT_ram_00ffffe2 = bVar3 | 1;
 DAT_ram_00ffffe2 = bVar3;
 bVar2 = bVar2 | ((char)bVar6 < '\0') << 1;
 DAT_ram_00ffffe2 = bVar2 | 1;
 DAT_ram_00ffffe2 = bVar2;
 return CONCAT11(bVar2,bVar6 << 1 | 1U >> 1 - ((char)bVar6 < '\0'));
}

/* @@ 0x00006098 sub_6098 | 60B | ghidra | callers(1): sub_4E06 */
uint sub_6098(uint param_1,uint param_2)
{
 uint uVar1;
 bool bVar2;
 short sVar3;
 ushort uVar5;
 uint uVar4;
 uint uVar6;
 byte in_ccr;
 byte bVar7;
 bVar7 = in_ccr & 0xf1;
 uVar5 = (ushort)param_1;
 if ((short)(param_2 >> 0x10) == 0) {
  uVar4 = CONCAT22((short)((param_1 >> 0x10) / (param_2 & 0xffff)),
          (short)(CONCAT22((short)((param_1 >> 0x10) % (param_2 & 0xffff)),uVar5) /
              (param_2 & 0xffff)));
 }
 else {
  uVar4 = param_1 >> 0x10;
  sVar3 = 0x10;
  do {
   bVar2 = (short)uVar5 < 0;
   uVar5 = uVar5 << 1 | 1U >> 1 - (bVar7 & 1);
   uVar6 = uVar4 << 1 | 1U >> 1 - bVar2;
   uVar1 = uVar6 - param_2;
   uVar4 = uVar1;
   if (uVar6 < param_2) {
    uVar4 = uVar1 + param_2;
   }
   bVar7 = uVar6 < param_2 && CARRY4(uVar1,param_2);
   sVar3 = sVar3 + -1;
  } while (sVar3 != 0);
  uVar4 = (uint)(ushort)~(uVar5 << 1 | 1U >> 1 - bVar7);
 }
 return uVar4;
}

/* @@ 0x000060D4 sub_60D4 | 24B | ghidra | callers(3): sub_4222, sub_4248, sub_4E06 */
int sub_60D4(uint param_1,uint param_2)
{
 return param_2 * param_1;
}

/* @@ 0x000060EC sub_60EC | 104B | ghidra | callers(3): sub_5738, sub_5CC0, sub_6154 */
undefined4 * sub_60EC(undefined4 *param_1,undefined4 *param_2)
{
 undefined4 *puVar1;
 uint unaff_er2;
 uint uVar2;
 undefined2 uVar3;
 puVar1 = param_1;
 if (((uint)param_2 & 1) != 0) {
  puVar1 = (undefined4 *)((int)param_1 + 1);
  *(undefined1 *)param_2 = *(undefined1 *)param_1;
  param_2 = (undefined4 *)((int)param_2 + 1);
  unaff_er2 = unaff_er2 - 1;
 }
 if (((uint)puVar1 & 1) == 0) {
  for (uVar2 = unaff_er2 >> 2; uVar2 != 0; uVar2 = uVar2 - 1) {
   *param_2 = *puVar1;
   param_2 = param_2 + 1;
   puVar1 = puVar1 + 1;
  }
  if (((byte)unaff_er2 >> 1 & 1) == 0) goto LAB_ram_00006144;
  uVar3 = *(undefined2 *)puVar1;
 }
 else {
  for (uVar2 = unaff_er2 >> 2; uVar2 != 0; uVar2 = uVar2 - 1) {
   *param_2 = *puVar1;
   param_2 = param_2 + 1;
   puVar1 = puVar1 + 1;
  }
  if (((byte)unaff_er2 >> 1 & 1) == 0) goto LAB_ram_00006144;
  uVar3 = *(undefined2 *)puVar1;
 }
 puVar1 = (undefined4 *)((int)puVar1 + 2);
 *(undefined2 *)param_2 = uVar3;
 param_2 = (undefined4 *)((int)param_2 + 2);
LAB_ram_00006144:
 if ((unaff_er2 & 1) != 0) {
  *(undefined1 *)param_2 = *(undefined1 *)puVar1;
 }
 return param_1;
}

/* @@ 0x00006154 sub_6154 | 42B | ghidra | callers(1): sub_5738 */
undefined4 * sub_6154(undefined4 *param_1,undefined4 *param_2)
{
 undefined4 *extraout_er1;
 int in_stack_00000004;
 if ((param_2 != param_1) && (in_stack_00000004 != 0)) {
  sub_60EC(param_2,param_1);
  param_1 = extraout_er1;
 }
 return param_1;
}

/* @@ 0x0000617E sub_617E | 62B | ghidra | callers(5): sub_44AE, sub_4C4C, sub_5738, sub_59CC, sub_5C52 */
void sub_617E(int param_1,undefined1 param_2)
{
 undefined4 *puVar1;
 uint uVar2;
 byte bVar3;
 uint in_stack_00000004;
 if (in_stack_00000004 != 0) {
  puVar1 = (undefined4 *)(param_1 + in_stack_00000004);
  if (((uint)puVar1 & 1) != 0) {
   puVar1 = (undefined4 *)((int)puVar1 - 1);
   *(undefined1 *)puVar1 = param_2;
   in_stack_00000004 = in_stack_00000004 - 1;
   if (in_stack_00000004 == 0) {
    return;
   }
  }
  for (uVar2 = in_stack_00000004 >> 2; uVar2 != 0; uVar2 = uVar2 - 1) {
   puVar1 = puVar1 + -1;
   *puVar1 = CONCAT22(CONCAT11(param_2,param_2),CONCAT11(param_2,param_2));
  }
  bVar3 = (byte)in_stack_00000004 & 3;
  if ((in_stack_00000004 & 3) != 0) {
   do {
    puVar1 = (undefined4 *)((int)puVar1 - 1);
    *(undefined1 *)puVar1 = param_2;
    bVar3 = bVar3 - 1;
   } while (bVar3 != 0);
  }
 }
 return;
}

/* @@ 0x00006324 App_Vec_000_Reset | 228B | ghidra | callers(1): ? */
void App_Vec_000_Reset(void)
{
 byte bVar1;
 uint extraout_er1;
 uint extraout_er1_00;
 uint extraout_er1_01;
 uint extraout_er1_02;
 uint extraout_er1_03;
 uint extraout_er1_04;
 uint extraout_er1_05;
 bVar1 = DAT_ram_00ff0000;
 DAT_ram_00ff0000 = bVar1 | 2;
 DAT_ram_00ff0529 = 0xff;
 DAT_ram_00ff052a = 0xff;
 DAT_ram_00ff052b = 0xff;
 DAT_ram_00ff052c = 0xff;
 DAT_ram_00ff052d = 0xff;
 DAT_ram_00ff052e = 0xff;
 DAT_ram_00ff052f = 0xff;
 DAT_ram_00ff0530 = 0xff;
 DAT_ram_00ff0531 = 0xff;
 DAT_ram_00ff0524 = 0;
 sub_44AE();
 sub_44EE();
 (*_sub_617E)(&DAT_ram_00ffe130,extraout_er1 & 0xffff0000);
 (*_sub_617E)(&DAT_ram_00ffe142,extraout_er1_00 & 0xffff0000);
 (*_sub_617E)(&DAT_ram_00ffe152,extraout_er1_01 & 0xffff0000);
 (*_sub_617E)(&DAT_ram_00ffe174,extraout_er1_02 & 0xffff0000);
 (*_sub_617E)(&DAT_ram_00ffe1d6,extraout_er1_03 & 0xffff0000);
 (*_sub_617E)(&DAT_ram_00ffe1d7,extraout_er1_04 & 0xffff0000);
 (*_sub_617E)(&DAT_ram_00ffe1d8,extraout_er1_05 & 0xffff0000);
 sub_4310();
 sub_4272();
 return;
}

