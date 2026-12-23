/* @@ 0xFFF0C816 sub_FFF0C816 | 566B | ghidra | callers(1): sub_FFF0C852 | strings: Icom Inc.		 */
void sub_FFF0C816(void)
{
 uint uVar1;
 uint uVar2;
 byte bVar3;
 int iVar4;
 char cVar7;
 undefined *puVar5;
 int iVar6;
 undefined *puVar8;
 uint uVar9;
 byte local_34;
 byte local_33;
 byte local_32;
 byte local_31;
 byte local_30;
 byte abStack_2f [35];
 undefined4 in_stack_fffffff8;
 if (DAT_00008acf == -0x20) {
  DAT_00000387 = DAT_00000387 | 0x80;
  return;
 }
 if (DAT_00008acf == -0x1e) {
  if (DAT_00000374 != '\x05') {
   DAT_00000385 = DAT_00000385 & 0xfd;
   sub_FFF0C2E8('\x01');
   DAT_00000387 = DAT_00000387 & 0x5f | 0x40;
   DAT_00000382 = 0xe3;
  }
  return;
 }
 if (DAT_00008acf == -0x1d) {
  sub_FFF0C3B9('\x01');
  return;
 }
 if (DAT_00008acf != -0x1c) {
  if (DAT_00008acf == -0x1b) {
   iVar4 = sub_FFF7B5FB(&DAT_00008ad0,"Icom Inc.\t\t",9);
   iVar6 = sub_FFF1AEBA(abStack_2f + 0x27,&DAT_00008ad9,2);
   DAT_00000387 = DAT_00000387 | 2;
   if ((char)((uint)in_stack_fffffff8 >> 0x18) == DAT_00000380 && (iVar6 == 0 && iVar4 == 0)) {
    sub_FFF0C33E(1);
   }
   else {
    sub_FFF0CA3F('\x01');
   }
   DAT_00000387 = DAT_00000387 | 0x20;
   sub_FFF0CAC9();
   sub_FFF0C19B();
   return;
  }
  if (DAT_00008acf != -0x18) {
   return;
  }
  if ((((DAT_00008ad4 == '\0') && (DAT_00008ad5 == '\0')) && (DAT_00008ad6 == '\x02')) &&
   (DAT_00008ad7 < 2)) {
   sub_FFF0C2E0((&DAT_fff98266)[DAT_00008ad7]);
   return;
  }
  return;
 }
 uVar9 = DAT_000003f8 & 1;
 iVar4 = sub_FFF1AEBA(&local_34,&DAT_00008ad0,DAT_000003f8 - 5);
 uVar1 = (uint)local_30;
 bVar3 = abStack_2f[uVar1];
 cVar7 = sub_FFF1AE9E((char *)&local_34,uVar1 + 5);
 uVar2 = (uint)local_30;
 puVar8 = (undefined *)
     ((uint)local_34 * 0x1000000 + (uint)local_33 * 0x10000 + (uint)local_32 * 0x100 +
     (uint)local_31);
 if ((&DAT_0001df3f < puVar8 + (uVar2 - 1)) ||
  ((DAT_000003f8 - 5 >> 1) - 6 != uVar2 ||
   ((uint)bVar3 != (int)cVar7 || (0x20 < uVar1 || (iVar4 != 0 || uVar9 == 0))))) {
  sub_FFF0CA3F('\x01');
 }
 else {
  if (puVar8 < (undefined *)0x1de80) {
   puVar5 = puVar8;
  }
  else if (puVar8 < &DAT_0001df20) {
   puVar5 = puVar8 + (uint)DAT_0000a8ff * 0xa0;
  }
  else {
   puVar5 = &DAT_0001e390;
   if (puVar8 < &DAT_0001df30) {
    puVar5 = &DAT_0001e380;
   }
  }
  DAT_0000037c = puVar8;
  sub_FFF1754D((uint)puVar5,abStack_2f,uVar2);
  DAT_00000380 = DAT_00000380 + '\x01';
  DAT_00002c30 = DAT_00002c30 + 1;
 }
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 return;
}

/* @@ 0xFFF0C852 sub_FFF0C852 | 225B | ghidra | callers(1): sub_FFF0C9C9 */
void sub_FFF0C852(void)
{
 uint uVar1;
 bool bVar2;
 int iVar3;
 byte *pbVar4;
 bool bVar5;
 uVar1 = (uint)DAT_00008acf;
 bVar5 = DAT_00008acd != -0x12;
 if ((uVar1 < 0xe0) || (0xe8 < uVar1)) {
  bVar5 = true;
 }
 iVar3 = (uVar1 & 0xf) * 2;
 if (DAT_000003f8 < (int)(uint)(byte)"Icom Inc.\t\t"[iVar3 + 9]) {
  bVar5 = true;
 }
 if ((int)(uint)(byte)"Icom Inc.\t\t"[iVar3 + 10] < DAT_000003f8) {
  bVar5 = true;
 }
 pbVar4 = &DAT_fff9825d + (uVar1 & 0xf);
 if (((*pbVar4 & 0x80) != 0) && (DAT_00000374 != '\x02')) {
  bVar5 = true;
 }
 if (((*pbVar4 & 0x40) != 0) && (DAT_00000374 == '\x02')) {
  bVar5 = true;
 }
 if (((*pbVar4 & 0x20) != 0) && (DAT_00008ace != DAT_00000381)) {
  bVar5 = true;
 }
 if (((*pbVar4 & 0x10) != 0) && (iVar3 = sub_FFF0C7BE(), iVar3 != 0)) {
  bVar5 = true;
 }
 if (((*pbVar4 & 8) != 0) && ((DAT_00000385 & 4) != 0)) {
  bVar5 = true;
 }
 if (((*pbVar4 & 4) != 0) && (DAT_00000374 == '\x05')) {
  bVar5 = true;
 }
 if ((((*pbVar4 & 2) == 0) || (bVar2 = sub_FFF68CCA(), !bVar2)) && (!bVar5)) {
  DAT_00000381 = DAT_00008ace;
  sub_FFF0C816();
  return;
 }
 DAT_00000385 = DAT_00000385 | 0x80;
 return;
}

/* @@ 0xFFF0C933 sub_FFF0C933 | 24B | ghidra | callers(0):  */
undefined4 sub_FFF0C933(void)
{
 undefined4 uVar1;
 uVar1 = sub_FFF0C95B();
 sub_FFF0CA6C();
 sub_FFF0CAC9();
 sub_FFF0D353();
 sub_FFF0D6AF();
 return uVar1;
}

/* @@ 0xFFF0C94B sub_FFF0C94B | 2366B | ghidra | callers(4): sub_FFF1CC36, sub_FFF28C7C, sub_FFF28FBC, sub_FFF29139 | strings: MapRev=; EtcData=; #CD= */
void sub_FFF0C94B(undefined4 param_1)
{
 if (DAT_00008b6f == '\0') {
  sub_FFF0C933();
  return;
 }
 sub_FFF0DB2F(param_1);
 return;
}

/* @@ 0xFFF0C95B sub_FFF0C95B | 77B | ghidra | callers(1): sub_FFF0C94B */
undefined4 sub_FFF0C95B(void)
{
 char cVar1;
 undefined4 uVar2;
 uVar2 = 0;
 while (DAT_000003f4 != DAT_000002ac) {
  cVar1 = *(char *)(DAT_000003f4 + 0x2b0);
  DAT_000003f4 = DAT_000003f4 + 1;
  if (0xc0 < DAT_000003f4) {
   DAT_000003f4 = 0;
  }
  if (cVar1 == -2) {
   sub_FFF0C9A8(0xfe);
  }
  else if (cVar1 == -3) {
   sub_FFF0C9C9(0xfd);
   uVar2 = 1;
  }
  else {
   sub_FFF0CA0D(cVar1);
  }
 }
 return uVar2;
}

/* @@ 0xFFF0C9A8 sub_FFF0C9A8 | 33B | ghidra | callers(1): sub_FFF0C95B */
void sub_FFF0C9A8(undefined1 param_1)
{
 if (1 < DAT_000003f8) {
  DAT_00000385 = DAT_00000385 | 0x40;
 }
 DAT_00008acc = param_1;
 DAT_000003f8 = 1;
 return;
}

/* @@ 0xFFF0C9C9 sub_FFF0C9C9 | 87B | ghidra | callers(1): sub_FFF0C95B */
void sub_FFF0C9C9(undefined1 param_1)
{
 (&DAT_00008acc)[DAT_000003f8] = param_1;
 DAT_000003f8 = DAT_000003f8 + 1;
 if (DAT_000003f8 < 5) {
  DAT_00000385 = DAT_00000385 | 0x40;
  DAT_000003f8 = 0;
  return;
 }
 if ((DAT_00000385 & 0x40) != 0) {
  DAT_00000385 = DAT_00000385 | 0x20;
 }
 DAT_00000385 = DAT_00000385 & 0xbf;
 sub_FFF0C852();
 DAT_00008acc = 0;
 DAT_000003f8 = 0;
 return;
}

/* @@ 0xFFF0CA0D sub_FFF0CA0D | 50B | ghidra | callers(1): sub_FFF0C95B */
void sub_FFF0CA0D(undefined1 param_1)
{
 if ((DAT_000003f8 == 0) || (0x4f < DAT_000003f8)) {
  DAT_00000385 = DAT_00000385 | 0x40;
  DAT_000003f8 = 0;
  return;
 }
 (&DAT_00008acc)[DAT_000003f8] = param_1;
 DAT_000003f8 = DAT_000003f8 + 1;
 return;
}

/* @@ 0xFFF0CA3F sub_FFF0CA3F | 45B | ghidra | callers(4): sub_FFF0C33E, sub_FFF0C488, sub_FFF0C816, sub_FFF0C94B */
undefined4 sub_FFF0CA3F(char param_1)
{
 undefined4 uVar1;
 DAT_00000386 = DAT_00000386 | 0x80;
 sub_FFF0C186(5);
 if (param_1 != '\0') {
  sub_FFF05BD0(0x14);
 }
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 uVar1 = sub_FFF0C2E0('\x03');
 return uVar1;
}

/* @@ 0xFFF0CA6C sub_FFF0CA6C | 93B | ghidra | callers(1): sub_FFF0C94B */
void sub_FFF0CA6C(void)
{
 if ((((DAT_00000385 & 0x80) != 0) || ((DAT_00000385 & 0x40) != 0)) || ((DAT_00000385 & 0x20) != 0)
  ) {
  DAT_00000385 = DAT_00000385 & 0x1f;
  if (DAT_00000374 == '\x02') {
   DAT_00000386 = DAT_00000386 | 0x80;
   sub_FFF0C186(5);
   sub_FFF05BD0(0x14);
   DAT_0000d5ab = DAT_0000d5ab | 0x10;
  }
  if ((DAT_00000374 != '\0') && (DAT_00000374 != '\x03')) {
   sub_FFF0C2E0('\x03');
   return;
  }
 }
 return;
}

/* @@ 0xFFF0CAC9 sub_FFF0CAC9 | 674B | ghidra | callers(2): sub_FFF0C816, sub_FFF0C94B */
void sub_FFF0CAC9(void)
{
 byte bVar1;
 int iVar2;
 iVar2 = sub_FFF0C192();
 if (iVar2 == 0) {
  if ((DAT_00000387 & 0x80) != 0) {
   DAT_00000382 = 0xe1;
   sub_FFF0CFC1();
   DAT_000002a4 = &DAT_00008b1d;
   DAT_000002a8 = 1;
   bVar1 = DAT_00088252;
   DAT_00088252 = bVar1 & 0xbf;
   bVar1 = DAT_0008721b;
   DAT_0008721b = bVar1 & 0x7f;
   bVar1 = DAT_000870df;
   DAT_000870df = bVar1 & 0xfe;
   bVar1 = DAT_0008721b;
   DAT_0008721b = bVar1 & 0xbf;
   bVar1 = DAT_000870de;
   DAT_000870de = bVar1 & 0xfe;
   bVar1 = DAT_00088252;
   DAT_00088252 = bVar1 & 0xef;
   bVar1 = DAT_00088254;
   if ((bVar1 & 0x38) != 0) {
    bVar1 = DAT_00088254;
    DAT_00088254 = bVar1 & 199;
    do {
     bVar1 = DAT_00088254;
    } while ((bVar1 & 0x38) != 0);
   }
   bVar1 = DAT_000870e0;
   DAT_000870e0 = bVar1 & 0xfe;
   bVar1 = DAT_00088252;
   DAT_00088252 = bVar1 | 0x80;
   bVar1 = DAT_0008721c;
   DAT_0008721c = bVar1 | 1;
   DAT_00088253 = DAT_00008b1d;
   bVar1 = DAT_000870e1;
   DAT_000870e1 = bVar1 & 0xfe;
   bVar1 = DAT_00088252;
   DAT_00088252 = bVar1 | 4;
   bVar1 = DAT_0008721c;
   DAT_0008721c = bVar1 | 2;
   DAT_00000387 = DAT_00000387 & 0x7f;
   return;
  }
  if ((DAT_00000387 & 0x10) != 0) {
   DAT_00000382 = 0xe8;
   sub_FFF0CFC1();
   DAT_000002a4 = &DAT_00008b1d;
   DAT_000002a8 = 1;
   bVar1 = DAT_00088252;
   DAT_00088252 = bVar1 & 0xbf;
   bVar1 = DAT_0008721b;
   DAT_0008721b = bVar1 & 0x7f;
   bVar1 = DAT_000870df;
   DAT_000870df = bVar1 & 0xfe;
   bVar1 = DAT_0008721b;
   DAT_0008721b = bVar1 & 0xbf;
   bVar1 = DAT_000870de;
   DAT_000870de = bVar1 & 0xfe;
   bVar1 = DAT_00088252;
   DAT_00088252 = bVar1 & 0xef;
   bVar1 = DAT_00088254;
   if ((bVar1 & 0x38) != 0) {
    bVar1 = DAT_00088254;
    DAT_00088254 = bVar1 & 199;
    do {
     bVar1 = DAT_00088254;
    } while ((bVar1 & 0x38) != 0);
   }
   bVar1 = DAT_000870e0;
   DAT_000870e0 = bVar1 & 0xfe;
   bVar1 = DAT_00088252;
   DAT_00088252 = bVar1 | 0x80;
   bVar1 = DAT_0008721c;
   DAT_0008721c = bVar1 | 1;
   DAT_00088253 = DAT_00008b1d;
   bVar1 = DAT_000870e1;
   DAT_000870e1 = bVar1 & 0xfe;
   bVar1 = DAT_00088252;
   DAT_00088252 = bVar1 | 4;
   bVar1 = DAT_0008721c;
   DAT_0008721c = bVar1 | 2;
   DAT_00000387 = DAT_00000387 & 0xef;
   return;
  }
  if ((DAT_00000387 & 0x20) != 0) {
   DAT_00000382 = 0xe6;
   sub_FFF0CFC1();
   DAT_000002a4 = &DAT_00008b1d;
   DAT_000002a8 = 1;
   bVar1 = DAT_00088252;
   DAT_00088252 = bVar1 & 0xbf;
   bVar1 = DAT_0008721b;
   DAT_0008721b = bVar1 & 0x7f;
   bVar1 = DAT_000870df;
   DAT_000870df = bVar1 & 0xfe;
   bVar1 = DAT_0008721b;
   DAT_0008721b = bVar1 & 0xbf;
   bVar1 = DAT_000870de;
   DAT_000870de = bVar1 & 0xfe;
   bVar1 = DAT_00088252;
   DAT_00088252 = bVar1 & 0xef;
   bVar1 = DAT_00088254;
   if ((bVar1 & 0x38) != 0) {
    bVar1 = DAT_00088254;
    DAT_00088254 = bVar1 & 199;
    do {
     bVar1 = DAT_00088254;
    } while ((bVar1 & 0x38) != 0);
   }
   bVar1 = DAT_000870e0;
   DAT_000870e0 = bVar1 & 0xfe;
   bVar1 = DAT_00088252;
   DAT_00088252 = bVar1 | 0x80;
   bVar1 = DAT_0008721c;
   DAT_0008721c = bVar1 | 1;
   DAT_00088253 = DAT_00008b1d;
   bVar1 = DAT_000870e1;
   DAT_000870e1 = bVar1 & 0xfe;
   bVar1 = DAT_00088252;
   DAT_00088252 = bVar1 | 4;
   bVar1 = DAT_0008721c;
   DAT_0008721c = bVar1 | 2;
   DAT_00000387 = DAT_00000387 & 0xdf;
   return;
  }
  if ((DAT_00000387 & 0x40) != 0) {
   sub_FFF0CD6B();
   return;
  }
  if ((DAT_00000388 & 0x80) != 0) {
   DAT_00000382 = 0xe8;
   sub_FFF0CFC1();
   DAT_000002a4 = &DAT_00008b1d;
   DAT_000002a8 = 1;
   bVar1 = DAT_00088252;
   DAT_00088252 = bVar1 & 0xbf;
   bVar1 = DAT_0008721b;
   DAT_0008721b = bVar1 & 0x7f;
   bVar1 = DAT_000870df;
   DAT_000870df = bVar1 & 0xfe;
   bVar1 = DAT_0008721b;
   DAT_0008721b = bVar1 & 0xbf;
   bVar1 = DAT_000870de;
   DAT_000870de = bVar1 & 0xfe;
   bVar1 = DAT_00088252;
   DAT_00088252 = bVar1 & 0xef;
   bVar1 = DAT_00088254;
   if ((bVar1 & 0x38) != 0) {
    bVar1 = DAT_00088254;
    DAT_00088254 = bVar1 & 199;
    do {
     bVar1 = DAT_00088254;
    } while ((bVar1 & 0x38) != 0);
   }
   bVar1 = DAT_000870e0;
   DAT_000870e0 = bVar1 & 0xfe;
   bVar1 = DAT_00088252;
   DAT_00088252 = bVar1 | 0x80;
   bVar1 = DAT_0008721c;
   DAT_0008721c = bVar1 | 1;
   DAT_00088253 = DAT_00008b1d;
   bVar1 = DAT_000870e1;
   DAT_000870e1 = bVar1 & 0xfe;
   bVar1 = DAT_00088252;
   DAT_00088252 = bVar1 | 4;
   bVar1 = DAT_0008721c;
   DAT_0008721c = bVar1 | 2;
   DAT_00000388 = DAT_00000388 & 0x7f;
   return;
  }
 }
 return;
}

/* @@ 0xFFF0CD6B sub_FFF0CD6B | 494B | ghidra | callers(1): sub_FFF0CAC9 */
void sub_FFF0CD6B(void)
{
 byte bVar1;
 if (DAT_00000382 == -0x1e) {
  DAT_00000382 = 0xe3;
  sub_FFF0CFC1();
  DAT_000002a4 = &DAT_00008b1d;
  DAT_000002a8 = 1;
  bVar1 = DAT_00088252;
  DAT_00088252 = bVar1 & 0xbf;
  bVar1 = DAT_0008721b;
  DAT_0008721b = bVar1 & 0x7f;
  bVar1 = DAT_000870df;
  DAT_000870df = bVar1 & 0xfe;
  bVar1 = DAT_0008721b;
  DAT_0008721b = bVar1 & 0xbf;
  bVar1 = DAT_000870de;
  DAT_000870de = bVar1 & 0xfe;
  bVar1 = DAT_00088252;
  DAT_00088252 = bVar1 & 0xef;
  bVar1 = DAT_00088254;
  if ((bVar1 & 0x38) != 0) {
   bVar1 = DAT_00088254;
   DAT_00088254 = bVar1 & 199;
   do {
    bVar1 = DAT_00088254;
   } while ((bVar1 & 0x38) != 0);
  }
  bVar1 = DAT_000870e0;
  DAT_000870e0 = bVar1 & 0xfe;
  bVar1 = DAT_00088252;
  DAT_00088252 = bVar1 | 0x80;
  bVar1 = DAT_0008721c;
  DAT_0008721c = bVar1 | 1;
  DAT_00088253 = DAT_00008b1d;
  bVar1 = DAT_000870e1;
  DAT_000870e1 = bVar1 & 0xfe;
  bVar1 = DAT_00088252;
  DAT_00088252 = bVar1 | 4;
  bVar1 = DAT_0008721c;
  DAT_0008721c = bVar1 | 2;
  return;
 }
 if (DAT_00000382 == -0x1d) {
  sub_FFF0CE5A();
  return;
 }
 if (DAT_00000382 == -0x1c) {
  sub_FFF0CF1E();
  return;
 }
 sub_FFF0CFAD();
 return;
}

/* @@ 0xFFF0CE27 sub_FFF0CE27 | 51B | ghidra | callers(2): sub_FFF0CD6B, sub_FFF0D89D */
void sub_FFF0CE27(void)
{
 bool bVar1;
 bVar1 = sub_FFF0C1B1();
 if ((bVar1) && ((DAT_00000385 & 2) != 0)) {
  DAT_00000378 = &DAT_fff7dd80;
 }
 else {
  DAT_00000378 = &DAT_fff7dd70;
 }
 DAT_0000037c = *DAT_00000378;
 DAT_00000380 = 1;
 DAT_00000382 = 0xe4;
 return;
}

/* @@ 0xFFF0CE5A sub_FFF0CE5A | 143B | ghidra | callers(0):  */
void sub_FFF0CE5A(void)
{
 byte bVar1;
 sub_FFF0CE27();
 sub_FFF0CFC1();
 DAT_000002a4 = &DAT_00008b1d;
 DAT_000002a8 = 1;
 bVar1 = DAT_00088252;
 DAT_00088252 = bVar1 & 0xbf;
 bVar1 = DAT_0008721b;
 DAT_0008721b = bVar1 & 0x7f;
 bVar1 = DAT_000870df;
 DAT_000870df = bVar1 & 0xfe;
 bVar1 = DAT_0008721b;
 DAT_0008721b = bVar1 & 0xbf;
 bVar1 = DAT_000870de;
 DAT_000870de = bVar1 & 0xfe;
 bVar1 = DAT_00088252;
 DAT_00088252 = bVar1 & 0xef;
 bVar1 = DAT_00088254;
 if ((bVar1 & 0x38) != 0) {
  bVar1 = DAT_00088254;
  DAT_00088254 = bVar1 & 199;
  do {
   bVar1 = DAT_00088254;
  } while ((bVar1 & 0x38) != 0);
 }
 bVar1 = DAT_000870e0;
 DAT_000870e0 = bVar1 & 0xfe;
 bVar1 = DAT_00088252;
 DAT_00088252 = bVar1 | 0x80;
 bVar1 = DAT_0008721c;
 DAT_0008721c = bVar1 | 1;
 DAT_00088253 = DAT_00008b1d;
 bVar1 = DAT_000870e1;
 DAT_000870e1 = bVar1 & 0xfe;
 bVar1 = DAT_00088252;
 DAT_00088252 = bVar1 | 4;
 bVar1 = DAT_0008721c;
 DAT_0008721c = bVar1 | 2;
 return;
}

/* @@ 0xFFF0CEE9 sub_FFF0CEE9 | 53B | ghidra | callers(2): sub_FFF0CD6B, sub_FFF0D89D */
void sub_FFF0CEE9(void)
{
 uint uVar1;
 uVar1 = DAT_00000378[1];
 if (uVar1 < DAT_0000037c) {
  DAT_0000037c = DAT_00000378[2];
  uVar1 = DAT_00000378[3];
  DAT_00000378 = DAT_00000378 + 2;
 }
 if (uVar1 < *DAT_00000378) {
  DAT_00000382 = 0xe5;
  return;
 }
 DAT_00000380 = DAT_00000380 + '\x01';
 DAT_00002c30 = DAT_00002c30 + 1;
 return;
}

/* @@ 0xFFF0CF1E sub_FFF0CF1E | 143B | ghidra | callers(0):  */
void sub_FFF0CF1E(void)
{
 byte bVar1;
 sub_FFF0CEE9();
 sub_FFF0CFC1();
 DAT_000002a4 = &DAT_00008b1d;
 DAT_000002a8 = 1;
 bVar1 = DAT_00088252;
 DAT_00088252 = bVar1 & 0xbf;
 bVar1 = DAT_0008721b;
 DAT_0008721b = bVar1 & 0x7f;
 bVar1 = DAT_000870df;
 DAT_000870df = bVar1 & 0xfe;
 bVar1 = DAT_0008721b;
 DAT_0008721b = bVar1 & 0xbf;
 bVar1 = DAT_000870de;
 DAT_000870de = bVar1 & 0xfe;
 bVar1 = DAT_00088252;
 DAT_00088252 = bVar1 & 0xef;
 bVar1 = DAT_00088254;
 if ((bVar1 & 0x38) != 0) {
  bVar1 = DAT_00088254;
  DAT_00088254 = bVar1 & 199;
  do {
   bVar1 = DAT_00088254;
  } while ((bVar1 & 0x38) != 0);
 }
 bVar1 = DAT_000870e0;
 DAT_000870e0 = bVar1 & 0xfe;
 bVar1 = DAT_00088252;
 DAT_00088252 = bVar1 | 0x80;
 bVar1 = DAT_0008721c;
 DAT_0008721c = bVar1 | 1;
 DAT_00088253 = DAT_00008b1d;
 bVar1 = DAT_000870e1;
 DAT_000870e1 = bVar1 & 0xfe;
 bVar1 = DAT_00088252;
 DAT_00088252 = bVar1 | 4;
 bVar1 = DAT_0008721c;
 DAT_0008721c = bVar1 | 2;
 return;
}

/* @@ 0xFFF0CFAD sub_FFF0CFAD | 20B | ghidra | callers(0):  */
void sub_FFF0CFAD(void)
{
 DAT_00000387 = DAT_00000387 & 0xbf;
 DAT_0000037c = 0;
 DAT_00000385 = DAT_00000385 | 0x10;
 return;
}

/* @@ 0xFFF0CFC1 sub_FFF0CFC1 | 116B | ghidra | callers(2): sub_FFF0CAC9, sub_FFF0CD6B */
void sub_FFF0CFC1(void)
{
 char *pcVar1;
 DAT_00008b1d = 0xfe;
 DAT_00008b1e = 0xfe;
 DAT_00008b1f = DAT_00000381;
 DAT_00008b20 = 0xee;
 pcVar1 = &DAT_00008b22;
 DAT_00008b21 = DAT_00000382;
 if (DAT_00000382 == -0x1f) {
  pcVar1 = sub_FFF0D035(&DAT_00008b22);
 }
 else if (DAT_00000382 == -0x1d) {
  pcVar1 = sub_FFF0D0C4(&DAT_00008b22);
 }
 else if (DAT_00000382 == -0x1c) {
  pcVar1 = sub_FFF0D0C7(&DAT_00008b22);
 }
 else if (DAT_00000382 == -0x1b) {
  pcVar1 = sub_FFF0D2C4(&DAT_00008b22);
 }
 else if (DAT_00000382 == -0x1a) {
  pcVar1 = sub_FFF0D2E8(&DAT_00008b22);
 }
 else if (DAT_00000382 == -0x18) {
  pcVar1 = sub_FFF0D2FD(&DAT_00008b22);
 }
 *pcVar1 = -3;
 return;
}

/* @@ 0xFFF0D035 sub_FFF0D035 | 143B | ghidra | callers(1): sub_FFF0CFC1 */
undefined1 * sub_FFF0D035(undefined1 *param_1)
{
 undefined4 uVar1;
 byte bVar5;
 undefined *puVar2;
 undefined1 *puVar3;
 undefined1 *puVar4;
 undefined2 *puVar6;
 int iVar7;
 undefined2 local_2c;
 undefined1 auStack_2a [16];
 undefined1 local_1a;
 byte local_19;
 undefined1 local_18;
 byte local_17;
 undefined1 local_16;
 byte local_15;
 undefined1 local_14;
 byte local_13;
 byte local_12;
 byte local_11;
 byte local_10;
 undefined1 local_f;
 undefined1 auStack_e [10];
 local_2c = 0x2602;
 sub_FFF0D746(auStack_2a);
 local_1a = (undefined1)((int)(uint)DAT_0000af1a >> 4);
 local_19 = DAT_0000af1a & 0xf;
 local_18 = (undefined1)((int)(uint)DAT_0000af1b >> 4);
 local_17 = DAT_0000af1b & 0xf;
 local_16 = (undefined1)((int)(uint)DAT_0000af1c >> 4);
 local_15 = DAT_0000af1c & 0xf;
 local_13 = DAT_0000af1d & 0xf;
 local_14 = (undefined1)((int)(uint)DAT_0000af1d >> 4);
 local_12 = sub_FFF29B69();
 local_12 = local_12 & 0xf;
 local_11 = sub_FFF29B9C();
 local_11 = local_11 & 3;
 uVar1 = sub_FFF29BAE();
 local_10 = (byte)uVar1 & 1;
 bVar5 = sub_FFF29B28();
 local_f = (bVar5 & 1) == 0;
 puVar2 = sub_FFF1D6D6();
 puVar3 = auStack_e;
 for (iVar7 = 8; iVar7 != 0; iVar7 = iVar7 + -1) {
  *puVar3 = *puVar2;
  puVar3 = puVar3 + 1;
  puVar2 = puVar2 + 1;
 }
 puVar4 = sub_FFF0D32C(param_1);
 puVar6 = &local_2c;
 puVar3 = puVar4;
 for (iVar7 = 0x26; iVar7 != 0; iVar7 = iVar7 + -1) {
  *puVar3 = *(undefined1 *)puVar6;
  puVar3 = puVar3 + 1;
  puVar6 = (undefined2 *)((int)puVar6 + 1);
 }
 return puVar4 + 0x26;
}

/* @@ 0xFFF0D0C4 sub_FFF0D0C4 | 3B | ghidra | callers(1): sub_FFF0CFC1 */
undefined1 * sub_FFF0D0C4(undefined1 *param_1)
{
 undefined1 *puVar1;
 puVar1 = sub_FFF0D32C(param_1);
 return puVar1;
}

/* @@ 0xFFF0D0C7 sub_FFF0D0C7 | 232B | ghidra | callers(1): sub_FFF0CFC1 */
char * sub_FFF0D0C7(char *param_1)
{
 undefined *puVar1;
 char cVar2;
 int iVar3;
 byte local_30;
 undefined1 local_2f;
 undefined1 local_2e;
 undefined1 local_2d;
 undefined1 local_2c;
 char acStack_2b [35];
 iVar3 = 0x20 - ((uint)DAT_0000037c & 0x1f);
 if (*(uint *)(DAT_00000378 + 4) < (uint)(iVar3 - (1 - (int)DAT_0000037c))) {
  iVar3 = *(uint *)(DAT_00000378 + 4) + (1 - (int)DAT_0000037c);
 }
 local_30 = (byte)((uint)DAT_0000037c >> 0x18);
 local_2f = (undefined1)((uint)DAT_0000037c >> 0x10);
 local_2e = (undefined1)((uint)DAT_0000037c >> 8);
 local_2d = SUB41(DAT_0000037c,0);
 local_2c = (undefined1)iVar3;
 if (DAT_0000037c < (undefined *)0x1de80) {
  puVar1 = DAT_0000037c;
 }
 else if (DAT_0000037c < &DAT_0001df20) {
  puVar1 = DAT_0000037c + (uint)DAT_0000a8ff * 0xa0;
 }
 else if (DAT_0000037c < &DAT_0001df30) {
  puVar1 = &DAT_0001e380;
 }
 else {
  puVar1 = &DAT_0001e390;
 }
 sub_FFF175AE((uint)puVar1,acStack_2b,iVar3);
 cVar2 = sub_FFF1AE9E((char *)&local_30,iVar3 + 5);
 acStack_2b[iVar3] = cVar2;
 sub_FFF1ACD2(param_1,&local_30,iVar3 + 6);
 DAT_0000037c = DAT_0000037c + iVar3;
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 return param_1 + iVar3 * 2 + 0xc;
}

/* @@ 0xFFF0D1AF sub_FFF0D1AF | 277B | ghidra | callers(1): sub_FFF0D89D */
char * sub_FFF0D1AF(char *param_1)
{
 undefined *puVar1;
 undefined *puVar2;
 char acStack_7ffffffe [2147483594];
 byte local_34 [4];
 undefined1 local_30;
 char acStack_2f [35];
 puVar2 = (undefined *)(-((uint)DAT_0000037c & 0x1f) + 0x20);
 if (*(undefined **)(DAT_00000378 + 4) < DAT_0000037c + -((uint)DAT_0000037c & 0x1f) + 0x1f) {
  puVar2 = *(undefined **)(DAT_00000378 + 4) + (1 - (int)DAT_0000037c);
 }
 local_34[0] = (byte)((uint)DAT_0000037c >> 0x18);
 local_34[1] = (byte)((uint)DAT_0000037c >> 0x10);
 local_34[2] = (byte)((uint)DAT_0000037c >> 8);
 local_34[3] = (byte)DAT_0000037c;
 local_30 = SUB41(puVar2,0);
 if (DAT_0000037c < (undefined *)0x1de80) {
  puVar1 = DAT_0000037c;
 }
 else if (DAT_0000037c < &DAT_0001df20) {
  puVar1 = DAT_0000037c + (uint)DAT_0000a8ff * 0xa0;
 }
 else {
  puVar1 = &DAT_0001e390;
  if (DAT_0000037c < &DAT_0001df30) {
   puVar1 = &DAT_0001e380;
  }
 }
 sub_FFF175AE((uint)puVar1,acStack_2f,(int)puVar2);
 if ((DAT_0000037c < (undefined *)0x1c386) && ((undefined *)0x1c384 < DAT_0000037c + (int)puVar2))
 {
  *(char *)((int)register0x0000 + (0x1c356 - (int)DAT_0000037c)) = '\x02' - DAT_0000c433;
 }
 sub_FFF1ACD2(param_1,local_34,(int)(puVar2 + 5));
 DAT_0000037c = DAT_0000037c + (int)puVar2;
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 return param_1 + (int)puVar2 * 2 + 10;
}

/* @@ 0xFFF0D2C4 sub_FFF0D2C4 | 36B | ghidra | callers(1): sub_FFF0CFC1 | strings: Icom Inc.		 */
char * sub_FFF0D2C4(char *param_1)
{
 char *pcVar1;
 char *pcVar2;
 int iVar3;
 pcVar2 = "Icom Inc.\t\t";
 pcVar1 = param_1;
 for (iVar3 = 9; iVar3 != 0; iVar3 = iVar3 + -1) {
  *pcVar1 = *pcVar2;
  pcVar1 = pcVar1 + 1;
  pcVar2 = pcVar2 + 1;
 }
 sub_FFF1ACD2(param_1 + 9,&DAT_00000380,1);
 return param_1 + 0xb;
}

/* @@ 0xFFF0D2E8 sub_FFF0D2E8 | 21B | ghidra | callers(1): sub_FFF0CFC1 */
undefined1 * sub_FFF0D2E8(undefined1 *param_1)
{
 if (DAT_00000374 == '\x05') {
  *param_1 = 1;
 }
 else {
  *param_1 = 0;
 }
 return param_1 + 1;
}

/* @@ 0xFFF0D2FD sub_FFF0D2FD | 47B | ghidra | callers(1): sub_FFF0CFC1 */
undefined1 * sub_FFF0D2FD(undefined1 *param_1)
{
 undefined1 *puVar1;
 puVar1 = sub_FFF0D32C(param_1);
 if ((DAT_00000387 & 0x10) == 0) {
  if ((DAT_00000388 & 0x80) != 0) {
   *puVar1 = 3;
   puVar1 = puVar1 + 1;
  }
 }
 else {
  *puVar1 = 0;
  puVar1 = sub_FFF0D343(puVar1 + 1);
 }
 return puVar1;
}

/* @@ 0xFFF0D32C sub_FFF0D32C | 23B | ghidra | callers(3): sub_FFF0D035, sub_FFF0D0C4, sub_FFF0D2FD */
undefined1 * sub_FFF0D32C(undefined1 *param_1)
{
 *param_1 = 0x33;
 param_1[1] = 0x93;
 param_1[2] = 0;
 param_1[3] = 1;
 return param_1 + 4;
}

/* @@ 0xFFF0D343 sub_FFF0D343 | 16B | ghidra | callers(1): sub_FFF0D2FD */
undefined1 * sub_FFF0D343(undefined1 *param_1)
{
 *param_1 = 0;
 param_1[1] = 2;
 param_1[2] = 1;
 return param_1 + 3;
}

/* @@ 0xFFF0D353 sub_FFF0D353 | 94B | ghidra | callers(1): sub_FFF0C94B */
void sub_FFF0D353(void)
{
 int iVar1;
 undefined1 uVar2;
 iVar1 = sub_FFF0C192();
 if (((iVar1 == 0) && (DAT_00000374 == '\x03')) && ((DAT_00000385 & 0x10) != 0)) {
  if ((DAT_00000385 & 8) != 0) {
   if ((DAT_00000386 & 0x80) == 0) {
    if ((DAT_00000385 & 1) == 0) {
     uVar2 = 1;
    }
    else {
     uVar2 = 4;
    }
   }
   else {
    uVar2 = 5;
   }
   DAT_00000385 = DAT_00000385 & 0xef;
   sub_FFF0C186(uVar2);
   sub_FFF05BD0(0x11);
   DAT_0000d5ab = DAT_0000d5ab | 0x10;
   sub_FFF0C19B();
   return;
  }
  DAT_00000385 = DAT_00000385 & 0xef;
  sub_FFF0C249();
  DAT_0000d906 = DAT_0000d906 | 0x80;
 }
 return;
}

/* @@ 0xFFF0D3B1 sub_FFF0D3B1 | 53B | ghidra | callers(1): sub_FFF0C94B */
void sub_FFF0D3B1(void)
{
 DAT_00000385 = DAT_00000385 & 0xef;
 sub_FFF0C186(0);
 DAT_00011c58 = 0;
 sub_FFF5CFDB();
 sub_FFF373DE();
 sub_FFF1104E();
 sub_FFF11025(0,0);
 DAT_00008ac6 = 0;
 return;
}

/* @@ 0xFFF0D3E6 sub_FFF0D3E6 | 94B | ghidra | callers(1): sub_FFF0D498 */
bool sub_FFF0D3E6(uint param_1)
{
 char cVar2;
 undefined *puVar1;
 bool bVar3;
 byte local_c [4];
 sub_FFF175AE((uint)(&DAT_0001deca + (param_1 & 0xff) * 0xa0),local_c,1);
 bVar3 = (local_c[0] & 0x80) != 0;
 if (!bVar3) {
  cVar2 = sub_FFF0D444();
  if (cVar2 == '\0') {
   cVar2 = sub_FFF0D47F();
   if (cVar2 == '\0') {
    return bVar3;
   }
   puVar1 = &DAT_0001c621;
  }
  else {
   puVar1 = &DAT_0001c5d4;
  }
  sub_FFF175AE((uint)puVar1,local_c,1);
  bVar3 = (local_c[0] & 0x80) != 0;
 }
 return bVar3;
}

/* @@ 0xFFF0D444 sub_FFF0D444 | 59B | ghidra | callers(3): sub_FFF0D3E6, sub_FFF0D498, sub_FFF0D598 */
char sub_FFF0D444(void)
{
 char local_8 [4];
 byte local_4 [4];
 sub_FFF175AE(0x1c951,local_8,1);
 if ((local_8[0] == '\0') && (sub_FFF175AE(0x1cb34,local_4,1), local_4[0] >> 6 == 2)) {
  local_8[0] = '\x01';
 }
 return local_8[0];
}

/* @@ 0xFFF0D47F sub_FFF0D47F | 25B | ghidra | callers(3): sub_FFF0D3E6, sub_FFF0D498, sub_FFF0D598 */
undefined1 sub_FFF0D47F(void)
{
 undefined1 local_4 [4];
 sub_FFF175AE(0x1c952,local_4,1);
 return local_4[0];
}

/* @@ 0xFFF0D498 sub_FFF0D498 | 276B | ghidra | callers(1): sub_FFF0D4F9 */
undefined1 sub_FFF0D498(undefined1 param_1)
{
 undefined1 uVar1;
 uVar1 = sub_FFF3F8DC(param_1);
 return uVar1;
}

/* @@ 0xFFF0D49E sub_FFF0D49E | 213B | ghidra | callers(1): sub_FFF0D4F9 */
undefined1 sub_FFF0D49E(undefined1 param_1,byte param_2)
{
 undefined1 uVar1;
 uVar1 = sub_FFF3FB01(param_1,param_2);
 return uVar1;
}

/* @@ 0xFFF0D4A6 sub_FFF0D4A6 | 93B | ghidra | callers(1): sub_FFF0D4F9 */
undefined1 sub_FFF0D4A6(undefined1 param_1)
{
 undefined1 uVar1;
 uVar1 = sub_FFF3FBED(param_1);
 return uVar1;
}

/* @@ 0xFFF0D4AC sub_FFF0D4AC | 134B | ghidra | callers(1): sub_FFF0D4F9 */
int sub_FFF0D4AC(char param_1,char param_2)
{
 char cVar1;
 cVar1 = sub_FFF3FC44(param_1,param_2);
 return (int)cVar1;
}

/* @@ 0xFFF0D4B4 sub_FFF0D4B4 | 87B | ghidra | callers(1): sub_FFF0D4F9 */
undefined1 sub_FFF0D4B4(undefined1 param_1,char param_2)
{
 undefined1 uVar1;
 uVar1 = sub_FFF3FCC2(param_1,param_2);
 return uVar1;
}

/* @@ 0xFFF0D4BC sub_FFF0D4BC | 53B | ghidra | callers(1): sub_FFF0D4F9 */
undefined1 sub_FFF0D4BC(undefined1 param_1)
{
 undefined1 uVar1;
 uVar1 = sub_FFF3FD11(param_1);
 return uVar1;
}

/* @@ 0xFFF0D4C2 sub_FFF0D4C2 | 28B | ghidra | callers(1): sub_FFF0D4F9 */
undefined1 sub_FFF0D4C2(undefined1 param_1,char param_2)
{
 undefined1 uVar1;
 uVar1 = sub_FFF3FD40(param_1,param_2);
 return uVar1;
}

/* @@ 0xFFF0D4CA sub_FFF0D4CA | 47B | ghidra | callers(1): sub_FFF0D4F9 */
bool sub_FFF0D4CA(void)
{
 bool bVar1;
 sub_FFF1754D(0x1ce7f,&DAT_fff82984,1);
 sub_FFF1754D(0x1ce80,&DAT_fff82da4,1);
 bVar1 = sub_FFF0D705();
 return bVar1;
}

/* @@ 0xFFF0D4F9 sub_FFF0D4F9 | 159B | ghidra | callers(1): sub_FFF0C33E */
undefined1 sub_FFF0D4F9(byte param_1)
{
 bool bVar1;
 bool bVar3;
 char cVar4;
 int iVar2;
 undefined1 uVar5;
 bVar1 = false;
 if ((param_1 == 0) && (DAT_00008ac4 != '\0')) {
  bVar1 = true;
 }
 if (bVar1) {
  sub_FFF52319();
 }
 DAT_00000386 = DAT_00000386 & 0xfe;
 bVar3 = sub_FFF1D658(param_1);
 if (bVar3) {
  uVar5 = 0;
 }
 else {
  cVar4 = sub_FFF0D498(2);
  if (cVar4 == '\0') {
   cVar4 = '\0';
  }
  else {
   cVar4 = sub_FFF0D49E(cVar4,param_1);
  }
  if (cVar4 == '\0') {
   cVar4 = '\0';
  }
  else {
   cVar4 = sub_FFF0D4BC(cVar4);
  }
  if (cVar4 == '\0') {
   cVar4 = '\0';
  }
  else {
   cVar4 = sub_FFF0D4A6(cVar4);
  }
  if (cVar4 == '\0') {
   iVar2 = 0;
  }
  else {
   iVar2 = sub_FFF0D4AC(cVar4,param_1);
  }
  if (iVar2 == 0) {
   cVar4 = '\0';
  }
  else {
   cVar4 = sub_FFF0D4B4((char)iVar2,param_1);
  }
  if (cVar4 == '\0') {
   cVar4 = '\0';
  }
  else {
   cVar4 = sub_FFF05600(cVar4,DAT_00008acb);
  }
  if (cVar4 == '\0') {
   uVar5 = 0;
  }
  else {
   uVar5 = sub_FFF0D4C2(cVar4,bVar1);
  }
 }
 return uVar5;
}

/* @@ 0xFFF0D598 sub_FFF0D598 | 201B | ghidra | callers(1): sub_FFF0C33E */
bool sub_FFF0D598(void)
{
 bool bVar1;
 char cVar2;
 byte local_c [4];
 byte local_8 [4];
 local_8[0] = 0;
 local_c[0] = 0;
 sub_FFF175AE(0x1cb01,local_c,1);
 local_c[0] = local_c[0] & 0xf7;
 sub_FFF1754D(0x1cb01,local_c,1);
 sub_FFF1754D(0x1ce30,local_8,1);
 if (((DAT_00008b6f == '\x01') && (DAT_00008ac0 == '\x02')) &&
  (cVar2 = sub_FFF0D444(), cVar2 != '\0')) {
  DAT_00000386 = DAT_00000386 | 1;
 }
 bVar1 = sub_FFF29B8A();
 if (!bVar1) {
  cVar2 = sub_FFF0D47F();
  if (cVar2 != '\0') {
   DAT_00000386 = DAT_00000386 | 1;
  }
  sub_FFF1754D(0x1c954,local_8,1);
 }
 sub_FFF1754D(0x1ce7b,&DAT_00008ac9,1);
 sub_FFF1754D(0x1ce7c,&DAT_00008aca,1);
 bVar1 = sub_FFF1D4BD();
 if ((DAT_00000386 & 1) != 0) {
  bVar1 = sub_FFF1D516();
 }
 return bVar1;
}

/* @@ 0xFFF0D661 sub_FFF0D661 | 20B | ghidra | callers(0):  */
undefined4 sub_FFF0D661(void)
{
 sub_FFF1EC50(sub_FFF0D675,sub_FFF0D675,0x25,0);
 return 1;
}

/* @@ 0xFFF0D675 sub_FFF0D675 | 58B | ghidra | callers(0):  */
undefined4 sub_FFF0D675(void)
{
 if ((((DAT_00000387 & 4) == 0) && (DAT_00000374 == '\x01')) && ((DAT_00000385 & 4) != 0)) {
  DAT_00000385 = DAT_00000385 | 8;
  DAT_0000da1e._0_1_ = 0;
  DAT_00000387 = DAT_00000387 | 0x14;
  DAT_00000381 = 0xee;
 }
 return 0;
}

/* @@ 0xFFF0D6AF sub_FFF0D6AF | 56B | ghidra | callers(1): sub_FFF0C94B */
void sub_FFF0D6AF(void)
{
 if (((DAT_00000387 & 4) == 0) || (DAT_0000da1e._0_1_ < 0x14)) {
  return;
 }
 DAT_00000387 = DAT_00000387 & 0xfb;
 sub_FFF0C2E0('\x06');
 DAT_00000382 = 0xe2;
 DAT_00000387 = DAT_00000387 | 0x40;
 DAT_00000385 = DAT_00000385 | 2;
 sub_FFF0C2E8('\x01');
 return;
}

/* @@ 0xFFF0D6E7 sub_FFF0D6E7 | 30B | ghidra | callers(2): sub_FFF1B612, sub_FFF1B771 */
bool sub_FFF0D6E7(void)
{
 char local_4 [4];
 sub_FFF175AE(0x1c385,local_4,1);
 return local_4[0] != '\x02';
}

/* @@ 0xFFF0D705 sub_FFF0D705 | 26B | ghidra | callers(2): sub_FFF0D4CA, sub_FFF1C774 */
bool sub_FFF0D705(void)
{
 bool bVar1;
 byte local_4 [4];
 local_4[0] = 2;
 bVar1 = sub_FFF1754D(0x1c385,local_4,1);
 return bVar1;
}

/* @@ 0xFFF0D71F sub_FFF0D71F | 39B | ghidra | callers(0):  */
void sub_FFF0D71F(undefined1 param_1,uint param_2)
{
 if ((param_2 & 0x38) != 0) {
  DAT_00000385 = DAT_00000385 | 0x40;
  DAT_000003f8 = 0;
  return;
 }
 *(undefined1 *)(DAT_000002ac + 0x2b0) = param_1;
 DAT_000002ac = DAT_000002ac + 1;
 if (0xc0 < DAT_000002ac) {
  DAT_000002ac = 0;
 }
 return;
}

/* @@ 0xFFF0D746 sub_FFF0D746 | 50B | ghidra | callers(1): sub_FFF0D035 */
void sub_FFF0D746(undefined1 *param_1)
{
 byte *pbVar1;
 int iVar2;
 byte *pbVar3;
 byte local_14 [16];
 sub_FFF175AE(0x1c375,local_14,0x10);
 pbVar3 = local_14;
 pbVar1 = local_14;
 iVar2 = 0x10;
 do {
  *pbVar3 = *pbVar3 & 0x7f;
  pbVar3 = pbVar3 + 1;
  iVar2 = iVar2 + -1;
 } while (iVar2 != 0);
 for (iVar2 = 0x10; iVar2 != 0; iVar2 = iVar2 + -1) {
  *param_1 = *pbVar1;
  param_1 = param_1 + 1;
  pbVar1 = pbVar1 + 1;
 }
 return;
}

/* @@ 0xFFF0D778 sub_FFF0D778 | 33B | ghidra | callers(1): sub_FFF1C774 */
bool sub_FFF0D778(void)
{
 byte *pbVar1;
 bool bVar2;
 int iVar3;
 byte abStack_10 [16];
 pbVar1 = abStack_10;
 for (iVar3 = 0x10; iVar3 != 0; iVar3 = iVar3 + -1) {
  *pbVar1 = 0x20;
  pbVar1 = pbVar1 + 1;
 }
 bVar2 = sub_FFF1754D(0x1c375,abStack_10,0x10);
 return bVar2;
}

/* @@ 0xFFF0D799 sub_FFF0D799 | 124B | ghidra | callers(1): sub_FFF6A2BA */
void sub_FFF0D799(void)
{
 if (DAT_00008b70 == '\0') {
  DAT_00008b6f = 1;
  DAT_00000386 = DAT_00000386 & 0xfb;
  sub_FFF0C3B9('\0');
  sub_FFF66283('\x01','\x01');
  sub_FFF6F249();
  sub_FFF6F253('\0');
  sub_FFF6D9C0('\0');
  sub_FFF6BC1D();
  DAT_00008b71 = 0;
  DAT_00008bc5 = 0;
  DAT_00008bc6 = 0xff;
  DAT_00000408 = 0;
  DAT_00008b72 = 0;
  DAT_00008b73 = 0;
  DAT_00008b70 = '\t';
 }
 return;
}

/* @@ 0xFFF0D815 sub_FFF0D815 | 33B | ghidra | callers(1): sub_FFF0C94B */
undefined4 sub_FFF0D815(undefined1 *param_1,uint param_2)
{
 undefined1 *puVar1;
 uint uVar2;
 uVar2 = param_2 & 0xff;
 DAT_000003fc = uVar2 + 5 & 0xff;
 puVar1 = &DAT_00008ad0;
 for (; uVar2 != 0; uVar2 = uVar2 - 1) {
  *puVar1 = *param_1;
  puVar1 = puVar1 + 1;
  param_1 = param_1 + 1;
 }
 sub_FFF0C488();
 return 0;
}

/* @@ 0xFFF0D836 sub_FFF0D836 | 5B | ghidra | callers(0):  */
void sub_FFF0D836(void)
{
 sub_FFF0C186(0);
 return;
}

/* @@ 0xFFF0D83B sub_FFF0D83B | 98B | ghidra | callers(1): sub_FFF6A2BA */
void sub_FFF0D83B(void)
{
 if (DAT_00008b70 == '\0') {
  DAT_00008b6f = 2;
  DAT_00000386 = DAT_00000386 & 0xfb;
  sub_FFF66283('\x01','\x01');
  sub_FFF6F249();
  sub_FFF6F253('\0');
  sub_FFF6D9C0('\0');
  sub_FFF7023B();
  sub_FFF6BC1D();
  DAT_00008b71 = 0;
  DAT_00008b72 = 0;
  DAT_00008b73 = 0;
  DAT_00008b70 = '\t';
 }
 return;
}

/* @@ 0xFFF0D89D sub_FFF0D89D | 74B | ghidra | callers(1): sub_FFF0C94B */
bool sub_FFF0D89D(char *param_1,char *param_2)
{
 char *pcVar1;
 bool bVar2;
 *param_2 = '\0';
 if (DAT_00000374 == '\x03') {
  sub_FFF0CEE9();
 }
 else {
  sub_FFF0C2E8('\0');
  sub_FFF0CE27();
 }
 bVar2 = DAT_00000382 != -0x1b;
 if (bVar2) {
  pcVar1 = sub_FFF0D1AF(param_1);
  *pcVar1 = '\r';
  pcVar1[1] = '\n';
  *param_2 = ((char)pcVar1 + '\x02') - (char)param_1;
 }
 return bVar2;
}

/* @@ 0xFFF0D8E7 sub_FFF0D8E7 | 283B | ghidra | callers(1): sub_FFF0DA4A */
int sub_FFF0D8E7(void)
{
 char cVar5;
 byte bVar6;
 uint uVar1;
 char cVar7;
 uint uVar2;
 uint uVar3;
 uint uVar4;
 uint uVar8;
 uint uVar9;
 uint uVar10;
 uint uVar11;
 uint uVar12;
 uint uVar13;
 uint uVar14;
 uint uVar15;
 uint uVar16;
 bool bVar17;
 bool bVar18;
 cVar5 = sub_FFF29B69();
 bVar6 = sub_FFF29B9C();
 uVar1 = sub_FFF29BAE();
 cVar7 = sub_FFF29B28();
 uVar2 = ((int)cVar7 ^ 1U) & 1;
 uVar9 = (uint)((DAT_0000af1a & 0x80) != 0);
 uVar10 = (uint)((DAT_0000af1a & 2) != 0);
 bVar17 = (DAT_0000af1b & 0x20) != 0;
 bVar18 = (DAT_0000af1c & 0x20) != 0;
 uVar8 = (uint)((DAT_0000af1c & 2) != 0);
 uVar3 = (uint)((DAT_0000af1c & 1) != 0);
 uVar16 = (uint)((DAT_0000af1d & 0x80) != 0);
 uVar4 = (uint)((DAT_0000af1b & 2) != 0);
 uVar11 = (uint)((DAT_0000af1b & 1) != 0);
 uVar12 = (uint)((DAT_0000af1c & 0x80) != 0);
 uVar15 = (int)cVar5 & 0xf;
 uVar14 = bVar6 & 3;
 uVar13 = ((uVar1 & 1) + uVar2 + uVar9 + uVar10 + (uint)bVar17 + ((int)uVar15 >> 3) +
      ((int)uVar15 >> 2 & 1U) + ((int)uVar15 >> 1 & 1U) + ((int)cVar5 & 1U) +
      ((int)uVar14 >> 1) + (bVar6 & 1) + (uint)bVar18 + uVar8 + uVar3 + uVar16 + uVar4 +
      uVar11 + uVar12) % 8;
 return (uVar1 & 1) * 0x20000000 + uVar2 * 0x8000000 + uVar9 * 0x4000000 + uVar10 * 0x2000000 +
    (uint)bVar17 * 0x1000000 + uVar15 * 0x40000 + uVar14 * 0x10000 + (uint)bVar18 * 0x4000 +
    uVar8 * 0x2000 + uVar3 * 0x800 + uVar16 * 0x400 + uVar4 * 0x200 + uVar11 * 0x100 +
    uVar12 * 0x80 + ((int)uVar13 >> 2) * 0x40 + ((int)uVar13 >> 1 & 1U) * 8 + (uVar13 & 1);
}

/* @@ 0xFFF0DA02 sub_FFF0DA02 | 72B | ghidra | callers(1): sub_FFF0C94B */
bool sub_FFF0DA02(uint param_1,uint *param_2)
{
 uint uVar1;
 uint uVar2;
 *param_2 = param_1 >> 0x12 & 0x1f;
 uVar1 = 0;
 uVar2 = 0;
 while (uVar2 = uVar2 + 1, (int)uVar2 < 0x1f) {
  if (((uVar2 != 6) && (uVar2 != 3)) && (uVar2 != 0)) {
   uVar1 = uVar1 + (param_1 >> (uVar2 & 0x1f) & 1);
  }
 }
 return (uVar1 & 7) == (param_1 >> 6 & 1) * 4 + (param_1 >> 3 & 1) * 2 + (param_1 & 1);
}

/* @@ 0xFFF0DA4A sub_FFF0DA4A | 229B | ghidra | callers(1): sub_FFF0C94B | strings: #Comment=; #MapRev=; #EtcData= */
uint sub_FFF0DA4A(undefined1 *param_1)
{
 char *pcVar1;
 char *pcVar2;
 int iVar3;
 byte bVar5;
 uint uVar4;
 char *pcVar6;
 int local_1c;
 char acStack_18 [8];
 *param_1 = 0x33;
 param_1[1] = 0x33;
 param_1[2] = 0x39;
 param_1[3] = 0x33;
 param_1[4] = 0x30;
 param_1[5] = 0x30;
 param_1[6] = 0x30;
 param_1[7] = 0x31;
 param_1[8] = 0xd;
 pcVar6 = param_1 + 10;
 param_1[9] = 10;
 pcVar1 = "#Comment=";
 for (iVar3 = 9; iVar3 != 0; iVar3 = iVar3 + -1) {
  *pcVar6 = *pcVar1;
  pcVar6 = pcVar6 + 1;
  pcVar1 = pcVar1 + 1;
 }
 param_1[0x13] = 0xd;
 pcVar6 = param_1 + 0x15;
 param_1[0x14] = 10;
 pcVar1 = "#MapRev=";
 for (iVar3 = 8; iVar3 != 0; iVar3 = iVar3 + -1) {
  *pcVar6 = *pcVar1;
  pcVar6 = pcVar6 + 1;
  pcVar1 = pcVar1 + 1;
 }
 bVar5 = 2 - DAT_0000c433;
 uVar4 = (uint)bVar5;
 pcVar6 = param_1 + 0x1d;
 if (9 < uVar4) {
  if (99 < uVar4) {
   *pcVar6 = bVar5 / 100 + 0x30;
   uVar4 = uVar4 % 100;
   pcVar6 = param_1 + 0x1e;
  }
  *pcVar6 = (char)(uVar4 / 10) + '0';
  bVar5 = bVar5 % 10;
  pcVar6 = pcVar6 + 1;
 }
 *pcVar6 = bVar5 + 0x30;
 pcVar6[1] = '\r';
 pcVar1 = pcVar6 + 3;
 pcVar6[2] = '\n';
 pcVar2 = "#EtcData=";
 for (iVar3 = 9; iVar3 != 0; iVar3 = iVar3 + -1) {
  *pcVar1 = *pcVar2;
  pcVar1 = pcVar1 + 1;
  pcVar2 = pcVar2 + 1;
 }
 pcVar1 = pcVar6 + 0xc;
 local_1c = sub_FFF0D8E7();
 sub_FFF1ACD2(acStack_18,(byte *)&local_1c,4);
 pcVar2 = acStack_18;
 for (iVar3 = 8; iVar3 != 0; iVar3 = iVar3 + -1) {
  *pcVar1 = *pcVar2;
  pcVar1 = pcVar1 + 1;
  pcVar2 = pcVar2 + 1;
 }
 pcVar6[0x14] = '\r';
 pcVar6[0x15] = '\n';
 return (uint)(pcVar6 + (0x16 - (int)param_1)) & 0xff;
}

/* @@ 0xFFF0DB2F sub_FFF0DB2F | 2326B | ghidra | callers(0):  */
undefined4 sub_FFF0DB2F(undefined4 param_1)
{
 undefined1 *puVar1;
 byte *pbVar2;
 bool bVar6;
 char cVar7;
 uint uVar3;
 bool bVar8;
 char *pcVar4;
 int iVar5;
 byte bVar9;
 int iVar10;
 undefined1 *puVar11;
 byte *pbVar12;
 char *pcVar13;
 short sVar14;
 short sVar15;
 char local_28 [4];
 byte abStack_24 [8];
 undefined1 auStack_1c [4];
 undefined4 local_18;
 byte local_14 [4];
 if (DAT_00008b6f != '\x01') {
  if (DAT_0000dae6 == '\0') {
   if (((((DAT_00008b70 != '\t') || (iVar5 = sub_FFF661CF(), iVar5 == 0)) ||
     (iVar5 = sub_FFF6F26B(), iVar5 != 0)) ||
     ((iVar5 = sub_FFF6D9D8(), iVar5 != 0 || (cVar7 = sub_FFF701FA(), cVar7 != '\0')))) ||
    ((DAT_00011c58 != '\r' || (bVar8 = sub_FFF5CFC9(), !bVar8)))) {
    if (DAT_00008b70 == '\x06') goto LAB_fff0dfcb;
LAB_fff0e00e:
    if (DAT_00008b70 == '\x01') goto LAB_fff0e014;
LAB_fff0e085:
    if (DAT_00008b70 != '\v') {
LAB_fff0e0b6:
     if (DAT_00008b70 == '\n') {
LAB_fff0e0bc:
      iVar5 = sub_FFF5E27D(local_28);
      if ((iVar5 == 0) || (iVar5 == -1)) {
       DAT_00008b70 = '\0';
       DAT_00008b6f = '\0';
       sub_FFF0D3B1();
      }
     }
     if (DAT_00008b70 == '\f') goto LAB_fff0e0d8;
     goto LAB_fff0e139;
    }
LAB_fff0e08b:
    iVar5 = sub_FFF5E27D(local_28);
    if (iVar5 != 0) {
     if (iVar5 != -1) goto LAB_fff0e0b6;
     sub_FFF5DF48(&DAT_00011c83,0,2);
     DAT_00008b73 = '\x01';
     DAT_00008b70 = '\n';
     goto LAB_fff0e0bc;
    }
LAB_fff0e111:
    DAT_00008ac8 = '\0';
    sub_FFF29C7C((undefined4 *)&DAT_0000038c);
    sub_FFF29C9F((uint *)&DAT_0000038c,&DAT_fff9823c,6);
LAB_fff0e1e9:
    DAT_00008b70 = '\x03';
LAB_fff0e242:
    if (DAT_00008ac8 == '\0') {
     if (DAT_00008b71 == '\0') {
      uVar3 = sub_FFF0DA4A(&DAT_00008b74);
      local_14[0] = (byte)uVar3;
      sub_FFF5E175(DAT_00000400,&DAT_00008b74,uVar3,0x404);
      DAT_00008b70 = '\x04';
      DAT_00008b71 = '\x01';
     }
     else {
      bVar8 = sub_FFF0D89D(&DAT_00008b74,(char *)local_14);
      if (bVar8) {
       sub_FFF1AEBA(&DAT_00008bd8,(byte *)&DAT_00008b74,local_14[0] - 2);
       sub_FFF29C9F((uint *)&DAT_0000038c,&DAT_00008bd8,(int)(local_14[0] - 2) / 2);
       sub_FFF5E175(DAT_00000400,&DAT_00008b74,(uint)local_14[0],0x404);
       DAT_00008b70 = '\x04';
      }
      else {
       sub_FFF29D18((uint *)&DAT_0000038c);
       pcVar4 = &DAT_00008b74;
       pcVar13 = "#CD=";
       iVar5 = 5;
       do {
        if (iVar5 == 0) break;
        cVar7 = *pcVar13;
        pcVar13 = pcVar13 + 1;
        *pcVar4 = cVar7;
        pcVar4 = pcVar4 + 1;
        iVar5 = iVar5 + -1;
       } while (cVar7 != '\0');
       sub_FFF1ACD2(&DAT_00008b78,&DAT_000003e4,0x10);
       DAT_00008b98 = 0xd0a;
       local_14[0] = 0x26;
       sub_FFF5E175(DAT_00000400,&DAT_00008b74,0x26,0x404);
       DAT_00008b70 = '\x04';
       DAT_00008ac8 = '\x01';
      }
     }
     goto LAB_fff0e3cd;
    }
    DAT_00008ac8 = '\0';
    sub_FFF5E1CD(DAT_00000400);
    DAT_00008b70 = '\x0f';
   }
   else {
    sub_FFF5DC0C(2);
    DAT_00008b70 = '\x06';
LAB_fff0dfcb:
    iVar5 = sub_FFF5E27D(local_28);
    if (iVar5 != 0) {
     if (iVar5 == -1) {
      if (local_28[0] == -7) {
       DAT_00008b72 = '\x01';
      }
      else {
       DAT_00008b73 = '\x01';
      }
      DAT_00008b70 = '\0';
      DAT_00008b6f = '\0';
      sub_FFF0D3B1();
     }
     goto LAB_fff0e00e;
    }
    sub_FFF5E117(&DAT_00011c83,0);
    DAT_00008b70 = '\x01';
LAB_fff0e014:
    iVar5 = sub_FFF5E27D(local_28);
    if (iVar5 == 0) {
     sub_FFF5CE59();
     sub_FFF5E13A(&DAT_00011c83,0x401,0x400,0);
     DAT_00008b70 = '\v';
     goto LAB_fff0e08b;
    }
    if (local_28[0] != -6) {
     if (iVar5 == -1) {
      if (local_28[0] == -7) {
       DAT_00008b72 = '\x01';
      }
      else {
       DAT_00008b73 = '\x01';
      }
      DAT_00008b70 = '\0';
      DAT_00008b6f = '\0';
      sub_FFF0D3B1();
     }
     goto LAB_fff0e085;
    }
    sub_FFF5E13A(&DAT_00011c83,0x401,0x400,0);
    DAT_00008b70 = '\f';
LAB_fff0e0d8:
    iVar5 = sub_FFF5E27D(local_28);
    if (iVar5 == 0) goto LAB_fff0e111;
    if (iVar5 == -1) {
     if (local_28[0] != -8) {
      DAT_00008b73 = '\x01';
      DAT_00008b70 = '\0';
      DAT_00008b6f = '\0';
      sub_FFF0D3B1();
      goto LAB_fff0e139;
     }
     sub_FFF5E0D7(&DAT_00011c83);
     DAT_00008b70 = '\b';
LAB_fff0e13f:
     iVar5 = sub_FFF5E27D(local_28);
     if (iVar5 == 0) {
      sub_FFF5E13A(&DAT_00011c83,0x401,0x400,0);
      DAT_00008b70 = '\f';
      goto LAB_fff0e3cd;
     }
     if (iVar5 != -1) goto LAB_fff0e183;
     sub_FFF5E1CD(DAT_00000400);
     DAT_00008b73 = '\x01';
     DAT_00008b70 = '\r';
LAB_fff0e189:
     iVar5 = sub_FFF5E27D(local_28);
     if ((iVar5 == 0) || (iVar5 == -1)) {
      DAT_00000400 = -1;
      DAT_00008b70 = '\0';
      DAT_00008b6f = '\0';
      sub_FFF0D3B1();
     }
    }
    else {
LAB_fff0e139:
     if (DAT_00008b70 == '\b') goto LAB_fff0e13f;
LAB_fff0e183:
     if (DAT_00008b70 == '\r') goto LAB_fff0e189;
    }
    if (DAT_00008b70 == '\x04') {
     iVar5 = sub_FFF5E27D(local_28);
     if (iVar5 != 0) {
      if (iVar5 != -1) goto LAB_fff0e1ee;
      if (local_28[0] == -7) {
       DAT_00008b72 = '\x01';
      }
      else {
       DAT_00008b73 = '\x01';
      }
      sub_FFF5E1CD(DAT_00000400);
      DAT_00008b70 = '\x0e';
      goto LAB_fff0e1f4;
     }
     goto LAB_fff0e1e9;
    }
LAB_fff0e1ee:
    if (DAT_00008b70 == '\x0e') {
LAB_fff0e1f4:
     iVar5 = sub_FFF5E27D(local_28);
     if (iVar5 == 0) {
      DAT_00000400 = -1;
      sub_FFF5DF48(&DAT_00011c83,0,2);
      DAT_00008b70 = '\n';
      goto LAB_fff0e3cd;
     }
     if (iVar5 == -1) {
      DAT_00000400 = -1;
      DAT_00008b73 = '\x01';
      DAT_00008b70 = '\0';
      DAT_00008b6f = '\0';
      sub_FFF0D3B1();
     }
    }
    if (DAT_00008b70 == '\x03') goto LAB_fff0e242;
    if (DAT_00008b70 != '\x0f') goto LAB_fff0e3cd;
   }
   iVar5 = sub_FFF5E27D(local_28);
   if ((iVar5 == 0) || (iVar5 == -1)) {
    DAT_00000400 = -1;
    DAT_00008b70 = '\0';
    DAT_00008b6f = '\0';
    sub_FFF0D3B1();
   }
  }
  else {
   while (iVar5 = sub_FFF5E27D(local_28), iVar5 != 0) {
    sub_FFF430F9();
   }
   if (DAT_00000400 != -1) {
    sub_FFF5E1CD(DAT_00000400);
    while (iVar5 = sub_FFF5E27D(local_28), 0 < iVar5) {
     sub_FFF430F9();
    }
    DAT_00000400 = -1;
    sub_FFF5DF48(&DAT_00011c83,0,2);
    while (iVar5 = sub_FFF5E27D(local_28), 0 < iVar5) {
     sub_FFF430F9();
    }
   }
   DAT_00008b70 = '\0';
   DAT_00011c58 = '\0';
  }
LAB_fff0e3cd:
  if (DAT_00008b6f != '\0') {
   return 0;
  }
  iVar5 = sub_FFF6B387();
  if (iVar5 == 0) {
   sub_FFF1104E();
   sub_FFF373DE();
   sub_FFF6593C(0);
   sub_FFF65922('\x01');
  }
  else {
   if (DAT_00008b72 == '\0') {
    if (DAT_00008b73 == '\0') goto LAB_fff0e422;
    bVar9 = 0x28;
   }
   else {
    bVar9 = 0x2a;
   }
   sub_FFF10FAE(bVar9,'\0',0);
   sub_FFF05BD0(2);
  }
LAB_fff0e422:
  DAT_00008b72 = 0;
  DAT_00008b73 = 0;
  sub_FFF3BF6F();
  DAT_0000d906 = DAT_0000d906 | 0x40;
  return 0;
 }
 if (DAT_0000dae6 != '\0') {
  DAT_00011c58 = '\0';
 }
 if ((((DAT_00008b70 == '\t') && (iVar5 = sub_FFF661CF(), iVar5 != 0)) && (DAT_00011c58 == '\x0e'))
  && (bVar8 = sub_FFF5CFC9(), bVar8)) {
  if (DAT_00008ac2 == '\0') {
   DAT_00008bc7 = DAT_0000c2e6;
  }
  sub_FFF5E13A(&DAT_00011c83,0,0x400,0);
  DAT_00008b70 = '\x02';
LAB_fff0dbb8:
  iVar5 = sub_FFF5E27D(local_28);
  if (iVar5 != 0) {
   if (iVar5 == -1) {
    sub_FFF0CA3F('\0');
    DAT_00008b70 = '\0';
    DAT_00011c58 = '\0';
    DAT_00008b6f = '\0';
    sub_FFF5CFDB();
   }
   goto LAB_fff0dc13;
  }
  sub_FFF29C7C((undefined4 *)&DAT_0000038c);
  sub_FFF29C9F((uint *)&DAT_0000038c,&DAT_fff9823c,6);
  puVar1 = &DAT_00008bc8;
  for (iVar5 = 0x10; iVar5 != 0; iVar5 = iVar5 + -1) {
   *puVar1 = 0;
   puVar1 = puVar1 + 1;
  }
  DAT_00008ac3 = '\x01';
  goto LAB_fff0de66;
 }
 if (DAT_00008b70 == '\x02') goto LAB_fff0dbb8;
LAB_fff0dc13:
 if (DAT_00008b70 == '\x04') {
  iVar5 = sub_FFF5E27D(local_28);
  if (iVar5 == 0) {
   if (DAT_00008b71 == '\0') {
    if ((DAT_00000404 == 9) && (iVar5 = sub_FFF1AE70((byte *)&DAT_00008b74,8), iVar5 != 0)) {
     sVar15 = 0;
     sVar14 = 0;
     iVar5 = 0;
     do {
      sVar15 = sVar15 * 0x10 + ((byte)(&DAT_00008b74)[iVar5] - 0x30);
      iVar10 = iVar5;
      while( true ) {
       iVar5 = iVar10 + 1;
       if (7 < iVar5) {
        if ((sVar15 != 0x3393) || (sVar14 != 1)) goto LAB_fff0de6f;
        DAT_00008b71 = '\x01';
        goto LAB_fff0de66;
       }
       if (iVar5 < 4) break;
       sVar14 = sVar14 * 0x10 + ((byte)(&DAT_00008b75)[iVar10] - 0x30);
       iVar10 = iVar5;
      }
     } while( true );
    }
    goto LAB_fff0de6f;
   }
   if (DAT_00000404 != 0) {
    if (DAT_00008b74 == '#') {
     pcVar4 = sub_FFF7B621(&DAT_00008b75,"MapRev=");
     if (pcVar4 == (char *)0x0) {
      pcVar4 = sub_FFF7B621(&DAT_00008b75,"EtcData=");
      if (pcVar4 == (char *)0x0) {
       pcVar4 = sub_FFF7B621(&DAT_00008b75,"CD=");
       if (pcVar4 != (char *)0x0) {
        pbVar12 = &DAT_00008b78;
        pbVar2 = &DAT_00008bc8;
        uVar3 = 0x20;
        goto LAB_fff0ddc4;
       }
      }
      else {
       pbVar2 = &DAT_00008b7d;
       uVar3 = 0;
       iVar5 = 9;
       do {
        bVar9 = *pbVar2;
        if (((bVar9 < 0x30) || (0x39 < bVar9)) && ((bVar9 < 0x41 || (0x46 < bVar9)))) break;
        uVar3 = uVar3 + 1;
        pbVar2 = pbVar2 + 1;
        iVar5 = iVar5 + -1;
       } while (iVar5 != 0);
       uVar3 = uVar3 & 0xff;
       if (uVar3 < 9) {
        pbVar2 = abStack_24;
        for (iVar5 = 8; iVar5 != 0; iVar5 = iVar5 + -1) {
         *pbVar2 = 0x30;
         pbVar2 = pbVar2 + 1;
        }
        puVar1 = auStack_1c + -uVar3;
        puVar11 = &DAT_00008b7d;
        for (; uVar3 != 0; uVar3 = uVar3 - 1) {
         *puVar1 = *puVar11;
         puVar1 = puVar1 + 1;
         puVar11 = puVar11 + 1;
        }
        pbVar12 = abStack_24;
        pbVar2 = (byte *)&DAT_00000408;
        uVar3 = 8;
LAB_fff0ddc4:
        sub_FFF1AEBA(pbVar2,pbVar12,uVar3);
       }
       else {
        DAT_00000408 = 0xffffffff;
       }
      }
     }
     else {
      DAT_00008bc6 = 0;
      for (uVar3 = 8; uVar3 = uVar3 & 0xff, uVar3 != DAT_00000404 - 1U; uVar3 = uVar3 + 1) {
       DAT_00008bc6 = (&DAT_00008b74)[uVar3] + -0x30 + DAT_00008bc6 * '\n';
      }
     }
    }
    else {
     if (DAT_00008bc5 == '\0') {
      DAT_00008bc5 = '\x01';
      bVar8 = DAT_00008bc6 < 3;
      bVar6 = sub_FFF0DA02(DAT_00000408,&local_18);
      if ((!bVar6) || (bVar6 = sub_FFF29C6C((byte)local_18), !bVar6)) {
       bVar8 = false;
      }
      DAT_00008acb = (byte)local_18;
      if (!bVar8) goto LAB_fff0de6f;
     }
     iVar5 = DAT_00000404;
     (&DAT_00008b73)[DAT_00000404] = 0;
     if (DAT_00008ac3 == '\0') {
      sub_FFF0D815(&DAT_00008b74,iVar5 - 1U & 0xff);
     }
     else {
      sub_FFF1AEBA(&DAT_00008bd8,(byte *)&DAT_00008b74,iVar5 - 1U);
      sub_FFF29C9F((uint *)&DAT_0000038c,&DAT_00008bd8,(DAT_00000404 + -1) / 2);
      DAT_00002c30 = DAT_00002c30 + 1;
     }
    }
LAB_fff0de66:
    DAT_00008b70 = '\x03';
    goto LAB_fff0dec9;
   }
   if (DAT_00008ac3 == '\0') goto LAB_fff0deb2;
   sub_FFF29D18((uint *)&DAT_0000038c);
   iVar5 = sub_FFF7B5FB(&DAT_000003e4,&DAT_00008bc8,0x10);
   if (iVar5 != 0) goto LAB_fff0de6f;
   DAT_00008ac3 = '\0';
   DAT_00008b71 = '\0';
   sub_FFF5E20D(DAT_00000400,0,0x404);
   DAT_00008b70 = '\a';
   goto LAB_fff0de7c;
  }
  if (iVar5 != -1) goto LAB_fff0de76;
LAB_fff0de6f:
  sub_FFF0CA3F('\0');
LAB_fff0deb2:
  sub_FFF5E1CD(DAT_00000400);
  DAT_00008b70 = '\x05';
 }
 else {
LAB_fff0de76:
  if (DAT_00008b70 == '\a') {
LAB_fff0de7c:
   iVar5 = sub_FFF5E27D(local_28);
   if (iVar5 == 0) {
    DAT_00008b70 = '\x03';
    DAT_00000386 = DAT_00000386 | 4;
    sub_FFF1D4EB();
    if (DAT_00008ac0 != '\x02') {
     sub_FFF1D52B();
    }
   }
   else if (iVar5 == -1) {
    sub_FFF0CA3F('\0');
    goto LAB_fff0deb2;
   }
  }
  if (DAT_00008b70 == '\x03') {
LAB_fff0dec9:
   sub_FFF5E1E1(DAT_00000400,&DAT_00008b74,0x51,0x404);
   DAT_00008b70 = 4;
   return 0;
  }
  if (DAT_00008b70 != '\x05') {
   return 0;
  }
 }
 iVar5 = sub_FFF5E27D(local_28);
 if ((iVar5 == 0) || (iVar5 == -1)) {
  DAT_00000400 = -1;
  DAT_00008b70 = '\0';
  if ((DAT_00000386 & 0x80) == 0) {
   sub_FFF0C33E(0);
  }
  if ((DAT_00000386 & 0x80) == 0) {
   if (DAT_00008ac2 == '\0') {
    sub_FFF1754D(0x1cd33,&DAT_00008bc7,1);
   }
   sub_FFF05BD0(0x11);
   DAT_00011c58 = '\x0f';
  }
  else {
   sub_FFF05BD0(0x14);
   DAT_00011c58 = '\0';
  }
  sub_FFF5CFDB();
 }
 return 0;
}

/* @@ 0xFFF0E445 sub_FFF0E445 | 9B | ghidra | callers(2): sub_FFF65922, sub_FFF6A105 */
undefined1 sub_FFF0E445(void)
{
 return DAT_00008b6f;
}

/* @@ 0xFFF0E44E sub_FFF0E44E | 15B | ghidra | callers(1): sub_FFF6A226 */
bool sub_FFF0E44E(void)
{
 return (DAT_00000386 & 4) != 0;
}

/* @@ 0xFFF0E45D sub_FFF0E45D | 15B | ghidra | callers(1): sub_FFF6A226 */
bool sub_FFF0E45D(void)
{
 return (DAT_00000386 & 2) != 0;
}

/* @@ 0xFFF0E46C sub_FFF0E46C | 13B | ghidra | callers(3): sub_FFF0D498, sub_FFF0D4BC, sub_FFF3F9EA */
void sub_FFF0E46C(uint param_1)
{
 if ((param_1 & 1) == 0) {
  DAT_00000386 = DAT_00000386 & 0xfe;
 }
 else {
  DAT_00000386 = DAT_00000386 | 1;
 }
 return;
}

/* @@ 0xFFF0E479 sub_FFF0E479 | 14B | ghidra | callers(51): sub_FFF04BFE, sub_FFF04C1A, sub_FFF05171, sub_FFF057CA, sub_FFF05814 */
undefined1 sub_FFF0E479(uint param_1)
{
 return (&DAT_fff98286)[(param_1 & 0xf) * 2];
}

/* @@ 0xFFF0E487 sub_FFF0E487 | 24B | ghidra | callers(23): sub_FFF08BBB, sub_FFF09AB3, sub_FFF0A89F, sub_FFF0B238, sub_FFF0B5FB */
char sub_FFF0E487(uint param_1,char param_2)
{
 char cVar1;
 cVar1 = (&DAT_fff98287)[(param_1 & 0xf) * 2];
 if ((cVar1 == '\0') && (param_2 == '\x01')) {
  cVar1 = '\x01';
 }
 return cVar1;
}

/* @@ 0xFFF0E49F sub_FFF0E49F | 31B | ghidra | callers(6): sub_FFF05814, sub_FFF05910, sub_FFF1268F, sub_FFF35D9B, sub_FFF35F20 */
char sub_FFF0E49F(char param_1)
{
 if (DAT_0000c2d3 != '\0') {
  if (param_1 == '\x02') {
   param_1 = '\x03';
  }
  else if (param_1 == '\x03') {
   param_1 = '\x02';
  }
 }
 return param_1;
}

/* @@ 0xFFF0E4BE sub_FFF0E4BE | 19B | ghidra | callers(8): sub_FFF07938, sub_FFF099E7, sub_FFF0B5AD, sub_FFF18461, sub_FFF1860C */
bool sub_FFF0E4BE(uint param_1)
{
 return ((&DAT_fff9826a)[(param_1 & 0xff) * 3] & 0x40) != 0;
}

/* @@ 0xFFF0E4D1 sub_FFF0E4D1 | 15B | ghidra | callers(6): sub_FFF05910, sub_FFF0E4E0, sub_FFF0F95F, sub_FFF10B63, sub_FFF229AE */
void sub_FFF0E4D1(int *param_1,int param_2,char param_3)
{
 if (param_3 == '\0') {
  param_2 = -param_2;
 }
 *param_1 = *param_1 + param_2;
 return;
}

/* @@ 0xFFF0E4E0 sub_FFF0E4E0 | 18B | ghidra | callers(3): sub_FFF21764, sub_FFF3AE65, sub_FFF3AF15 */
void sub_FFF0E4E0(int *param_1)
{
 int iVar1;
 iVar1 = sub_FFF10C0D();
 sub_FFF0E4D1(param_1,iVar1,'\x01');
 return;
}

/* @@ 0xFFF0E4F2 sub_FFF0E4F2 | 36B | ghidra | callers(3): sub_FFF06B44, sub_FFF0E540, sub_FFF0E548 */
char sub_FFF0E4F2(uint param_1,uint *param_2)
{
 char cVar1;
 bool bVar2;
 cVar1 = '\0';
 do {
  if (param_1 <= param_2[1]) {
   bVar2 = param_1 < *param_2;
   goto LAB_fff0e50f;
  }
  param_2 = param_2 + 2;
  cVar1 = cVar1 + '\x01';
 } while (*(char *)param_2 != -1);
 bVar2 = true;
LAB_fff0e50f:
 return bVar2 * -0x80 + cVar1;
}

/* @@ 0xFFF0E516 sub_FFF0E516 | 42B | ghidra | callers(0):  */
char sub_FFF0E516(uint param_1,uint *param_2)
{
 int iVar1;
 char cVar2;
 bool bVar3;
 iVar1 = 0x1e;
 cVar2 = '\0';
 bVar3 = true;
 while ((*param_2 == 0 || (param_2[1] < param_1))) {
  cVar2 = cVar2 + '\x01';
  param_2 = param_2 + 2;
  iVar1 = iVar1 + -1;
  if (iVar1 == 0) {
LAB_fff0e539:
   return bVar3 * -0x80 + cVar2;
  }
 }
 bVar3 = param_1 < *param_2;
 goto LAB_fff0e539;
}

/* @@ 0xFFF0E540 sub_FFF0E540 | 8B | ghidra | callers(16): sub_FFF054E1, sub_FFF07324, sub_FFF0ACC8, sub_FFF0D4AC, sub_FFF0D4BC */
int sub_FFF0E540(uint param_1)
{
 char cVar1;
 cVar1 = sub_FFF0E4F2(param_1,&DAT_0000066c);
 return (int)cVar1;
}

/* @@ 0xFFF0E548 sub_FFF0E548 | 63B | ghidra | callers(8): sub_FFF0A0F0, sub_FFF0E5D5, sub_FFF0FB52, sub_FFF25AA8, sub_FFF29487 */
int sub_FFF0E548(uint param_1,char param_2)
{
 char cVar1;
 if (param_2 == '\0') {
  cVar1 = sub_FFF0E4F2(param_1,(uint *)&DAT_000006f0);
  return (int)cVar1;
 }
 cVar1 = sub_FFF0E516(param_1,&DAT_0000c1c0);
 return (int)cVar1;
}

/* @@ 0xFFF0E55D sub_FFF0E55D | 97B | ghidra | callers(7): sub_FFF05910, sub_FFF0F95F, sub_FFF21764, sub_FFF229AE, sub_FFF299ED */
undefined4 sub_FFF0E55D(uint *param_1,char param_2,char param_3)
{
 uint uVar1;
 uint *puVar2;
 uVar1 = sub_FFF0E540(*param_1);
 if ((uVar1 & 0x80) == 0) {
  return 0;
 }
 uVar1 = uVar1 & 0x7f;
 if (param_2 == param_3) {
  if (DAT_0000af1e <= uVar1) {
   uVar1 = 0;
  }
  puVar2 = (uint *)(uVar1 * 8 + 0x66c);
 }
 else {
  if (uVar1 == 0) {
   uVar1 = (uint)DAT_0000af1e;
  }
  puVar2 = (uint *)((uVar1 - 1 & 0xff) * 8 + 0x670);
 }
 *param_1 = *puVar2;
 return 1;
}

/* @@ 0xFFF0E5BE sub_FFF0E5BE | 23B | ghidra | callers(2): sub_FFF0E5D5, sub_FFF25AA8 */
undefined4 sub_FFF0E5BE(int param_1)
{
 undefined4 uVar1;
 uVar1 = 1;
 if (((DAT_0000c0d0 & 8) != 0) && (param_1 == 0x46a5f0)) {
  uVar1 = 0;
 }
 return uVar1;
}

/* @@ 0xFFF0E5D5 sub_FFF0E5D5 | 44B | ghidra | callers(2): sub_FFF0E62F, sub_FFF3E55A */
undefined4 sub_FFF0E5D5(uint param_1)
{
 uint uVar1;
 int iVar2;
 undefined4 uVar3;
 uVar3 = 1;
 uVar1 = sub_FFF0E548(param_1,DAT_0000c2b8 == '\x03');
 if (((uVar1 & 0x80) == 0) || (iVar2 = sub_FFF0E5BE(param_1), iVar2 == 0)) {
  uVar3 = 0;
 }
 return uVar3;
}

/* @@ 0xFFF0E601 sub_FFF0E601 | 29B | ghidra | callers(4): sub_FFF0744C, sub_FFF0749A, sub_FFF100DD, sub_FFF42500 */
undefined4 sub_FFF0E601(char param_1)
{
 bool bVar1;
 undefined4 uVar2;
 uVar2 = 0x67;
 if (param_1 != '\x02') {
  bVar1 = sub_FFF29B19();
  uVar2 = 0x32;
  if (bVar1) {
   uVar2 = 0x31;
  }
 }
 return uVar2;
}

/* @@ 0xFFF0E61E sub_FFF0E61E | 17B | ghidra | callers(3): sub_FFF23764, sub_FFF42300, sub_FFF42566 */
int sub_FFF0E61E(int param_1,char param_2)
{
 if (param_2 == '\0') {
  return param_1 + 7;
 }
 if (param_2 == '\x01') {
  return param_1 + 8;
 }
 return param_1 + 9;
}

/* @@ 0xFFF0E62F sub_FFF0E62F | 104B | ghidra | callers(2): sub_FFF0E697, sub_FFF35D9B */
undefined4 sub_FFF0E62F(void)
{
 bool bVar4;
 char cVar5;
 uint uVar1;
 int iVar2;
 int iVar3;
 undefined4 uVar6;
 bVar4 = sub_FFF3F694();
 uVar6 = 1;
 if ((((!bVar4) && ((DAT_0000d5aa & 0x20) == 0)) && ((DAT_0000d5f9 & 0xf) != 9)) &&
  (cVar5 = sub_FFF435AA(), cVar5 == '\0')) {
  uVar1 = sub_FFF3F6B0();
  iVar2 = sub_FFF3F4D5(uVar1);
  if (((DAT_0000d5af == '\0') && (iVar3 = sub_FFF0E5D5(uVar1), iVar3 == 0)) &&
   (((iVar2 != 1 && (iVar2 != 2)) || ((DAT_0000d5f9 & 0xf) != 6)))) {
   uVar6 = 0;
  }
 }
 return uVar6;
}

