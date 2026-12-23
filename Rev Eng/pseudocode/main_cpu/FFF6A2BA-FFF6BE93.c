/* @@ 0xFFF6A2BA sub_FFF6A2BA | 1647B | ghidra | callers(4): sub_FFF1CC36, sub_FFF28C7C, sub_FFF28FBC, sub_FFF29139 | strings: C:\IC-7100\Voice */
undefined4 sub_FFF6A2BA(void)
{
 bool bVar6;
 int iVar1;
 ushort uVar5;
 char *pcVar2;
 undefined1 *puVar3;
 char cVar7;
 undefined4 uVar4;
 char *pcVar8;
 undefined1 *puVar9;
 undefined2 in_stack_ffffffc2;
 uint uVar10;
 undefined1 auStack_30 [4];
 byte abStack_2c [8];
 char acStack_24 [20];
 DAT_00011c58 = sub_FFF68E05(DAT_00011c58);
 DAT_00011c58 = sub_FFF69080(DAT_00011c58);
 DAT_00011c58 = sub_FFF691DF(DAT_00011c58);
 DAT_00011c58 = sub_FFF69424(DAT_00011c58);
 DAT_00011c58 = sub_FFF697B6(DAT_00011c58);
 DAT_00011c58 = sub_FFF699BB(DAT_00011c58);
 if (DAT_00011c58 == '0') {
  bVar6 = sub_FFF5CFC9();
  if (bVar6 != 0) {
   sub_FFF5DF3C((uint)bVar6);
   DAT_000022cb = DAT_000022cb & 0x7f;
   DAT_00011c58 = '\x18';
  }
  goto LAB_fff6a2f1;
 }
 if (DAT_00011c58 != '\x18') goto LAB_fff6a2f1;
 iVar1 = sub_FFF5E27D(auStack_30);
 if (iVar1 == 0) {
  if (DAT_0000c0d9 != 0x34) goto LAB_fff6a3c0;
  DAT_000022f8 = 0;
  DAT_00011c58 = '-';
 }
 else {
  if (iVar1 != -1) goto LAB_fff6a2f1;
LAB_fff6a3c0:
  DAT_00011c58 = '\0';
 }
 sub_FFF5CFDB();
LAB_fff6a2f1:
 if (DAT_00011c58 == '7') {
  if ((DAT_00011a26 == '\0') && (iVar1 = sub_FFF63129(), iVar1 != 6)) {
   uVar5 = sub_FFF6B488();
   puVar3 = &DAT_000022a1;
   for (iVar1 = 0x15; iVar1 != 0; iVar1 = iVar1 + -1) {
    *puVar3 = 0;
    puVar3 = puVar3 + 1;
   }
   iVar1 = ((uint)uVar5 % 4) * 0x1e;
   puVar9 = &DAT_0001153a + iVar1;
   puVar3 = &DAT_000022a1;
   for (uVar10 = (uint)(byte)(&DAT_0001154e)[iVar1]; uVar10 != 0; uVar10 = uVar10 - 1) {
    *puVar3 = *puVar9;
    puVar3 = puVar3 + 1;
    puVar9 = puVar9 + 1;
   }
   sub_FFF6B945(&DAT_00011c83,0x32,&DAT_0000228d,&DAT_000022a1,(char *)0x0);
   uVar10 = 0xfff6a42e;
   uVar5 = sub_FFF6B488();
   sub_FFF65780(&DAT_00011c83,*(undefined4 *)((uint)uVar5 * 8 + 0x7000000),'\0','\0',
         uVar10 & 0xffffff);
   DAT_00011c58 = ' ';
   iVar1 = sub_FFF6BA98(&DAT_000022a1);
   if (iVar1 != 0) {
    sub_FFF6B9AB('\0');
   }
   DAT_0000aefc = 10;
   sub_FFF24EDF(5,0);
  }
  else {
   iVar1 = sub_FFF6B387();
   if ((DAT_0000dae6 != '\0') || ((iVar1 != 2 && (iVar1 != 1)))) {
    DAT_00011c58 = '\0';
   }
  }
 }
 else if ((DAT_00011c58 == ' ') && (iVar1 = sub_FFF6581B(), iVar1 != 1)) {
  if (DAT_0000c0d9 == 0x34) {
   DAT_0000d5ab = DAT_0000d5ab | 0x10;
   DAT_000022f8 = 0;
   DAT_00011c58 = ',';
  }
  else {
   DAT_00011c58 = '\0';
  }
  if (DAT_0000aefa == '\x05') {
   sub_FFF24F2D();
  }
 }
 if (DAT_00011c58 == '8') {
  uVar10 = 0;
  sub_FFF6B945(&DAT_00011c83,0x32,&DAT_0000228d,(char *)0x0,(char *)0x0);
  sub_FFF65780(&DAT_00011c83,0,'\x01','\0',uVar10 & 0xffffff);
  DAT_00011c58 = ' ';
  sub_FFF6B9AB('\0');
  DAT_0000aefc = 10;
  sub_FFF24EDF(5,0);
 }
 DAT_00011c58 = sub_FFF69CA2(DAT_00011c58);
 DAT_00011c58 = sub_FFF69D19(DAT_00011c58);
 DAT_00011c58 = sub_FFF69EFF(DAT_00011c58);
 if (DAT_00011c58 == '1') {
  bVar6 = sub_FFF5CFC9();
  if (bVar6 != 0) {
   sub_FFF5DF3C((uint)bVar6);
   DAT_000022cb = DAT_000022cb & 0x7f;
   DAT_00011c58 = '\x05';
  }
 }
 else if ((DAT_00011c58 == '\x05') &&
     ((iVar1 = sub_FFF5E27D(auStack_30), iVar1 == 0 || (iVar1 == -1)))) {
  DAT_00011c58 = '\0';
  sub_FFF5CFDB();
 }
 if (DAT_00011c58 == '9') {
  if ((DAT_00011a26 == '\0') && (iVar1 = sub_FFF63129(), iVar1 != 6)) {
   bVar6 = sub_FFF5CFC9();
   if (bVar6) {
    uVar10 = (uint)DAT_00002284;
    pcVar2 = &DAT_00011c83;
    pcVar8 = "C:\\IC-7100\\Voice";
    for (iVar1 = 0x10; iVar1 != 0; iVar1 = iVar1 + -1) {
     *pcVar2 = *pcVar8;
     pcVar2 = pcVar2 + 1;
     pcVar8 = pcVar8 + 1;
    }
    iVar1 = (uVar10 % 4) * 0x1e;
    puVar9 = &DAT_0001153a + iVar1;
    DAT_00011c93 = 0x5c;
    puVar3 = &DAT_00011c94;
    for (uVar10 = (uint)(byte)(&DAT_0001154e)[iVar1]; uVar10 != 0; uVar10 = uVar10 - 1) {
     *puVar3 = *puVar9;
     puVar3 = puVar3 + 1;
     puVar9 = puVar9 + 1;
    }
    (&DAT_00011c94)[(byte)(&DAT_0001154e)[iVar1]] = 0;
    uVar5 = sub_FFF6B488();
    uVar4 = CONCAT22(0x100,in_stack_ffffffc2);
    sub_FFF5DD10(&DAT_00011c83,&DAT_00002560,&DAT_00002110,&DAT_00002114,uVar4,(char *)0x0,0,
          *(undefined4 *)((uint)uVar5 * 8 + 0x7000000));
    in_stack_ffffffc2 = (undefined2)uVar4;
    DAT_00011c58 = '\x19';
   }
  }
  else {
   iVar1 = sub_FFF6B387();
   if ((DAT_0000dae6 != '\0') || ((iVar1 != 2 && (iVar1 != 1)))) {
    DAT_00011c58 = '\0';
   }
  }
 }
 else if (DAT_00011c58 == '\x19') {
  iVar1 = sub_FFF5E27D(auStack_30);
  if (iVar1 == 0) {
   DAT_0000d5ab = DAT_0000d5ab | 0x10;
   DAT_00011c58 = '\0';
   sub_FFF5CFDB();
  }
  else if (iVar1 == -1) {
   DAT_00011c58 = '\0';
   sub_FFF5CFDB();
   sub_FFF10FAE(0x2d,'\x01',0);
   sub_FFF05BD0(2);
  }
 }
 if (DAT_00011c58 == '3') {
  sub_FFF6F253('\x01');
  sub_FFF6D9C0('\x01');
  sub_FFF6F249();
  sub_FFF66283('\0','\x01');
  if ((((DAT_00011ad7 == '\0') && (iVar1 = sub_FFF6F26B(), iVar1 == 0)) &&
    (iVar1 = sub_FFF6D9D8(), iVar1 == 0)) && (bVar6 = sub_FFF5CFC9(), bVar6)) {
   sub_FFF5E064();
   DAT_00011c58 = '\x1b';
   sub_FFF6B9AB('\0');
  }
 }
 else if (DAT_00011c58 == '\x1b') {
  cVar7 = sub_FFF10EC0();
  if (cVar7 == 'V') {
   sub_FFF10FAE(0x56,'\0',0);
  }
  iVar1 = sub_FFF5E27D(auStack_30);
  if (iVar1 == 0) {
   sub_FFF1104E();
   sub_FFF68BD5();
   DAT_00011c58 = '\0';
   sub_FFF5CFDB();
  }
  else if (iVar1 == -1) {
   sub_FFF1104E();
   DAT_00011c58 = '\0';
   sub_FFF5CFDB();
   iVar1 = sub_FFF6B387();
   if (iVar1 == 0) {
    DAT_0000255c = DAT_0000255c | 0x80;
    DAT_0000255e = 0x71;
   }
  }
 }
 if (DAT_00011c58 == '4') {
  sub_FFF66283('\x01','\0');
  if (((DAT_00011ad7 == '\0') && (iVar1 = sub_FFF6F26B(), iVar1 == 0)) &&
   (iVar1 = sub_FFF6D9D8(), iVar1 == 0)) {
   bVar6 = sub_FFF5CFC9();
   if (bVar6 != 0) {
    sub_FFF5E079((uint)bVar6);
    DAT_00011c58 = '\x1c';
    sub_FFF6B9AB('\0');
   }
  }
  else {
   sub_FFF6F249();
   sub_FFF6F253('\0');
   sub_FFF6D9C0('\0');
  }
 }
 else if ((DAT_00011c58 == '\x1c') && (cVar7 = sub_FFF10EC0(), cVar7 == '\0')) {
  iVar1 = sub_FFF5E27D(auStack_30);
  if (iVar1 == 0) {
   DAT_00011c58 = '\0';
   sub_FFF10FAE(0x13,'\x01',0);
   DAT_00011a23 = DAT_00011a23 | 8;
   sub_FFF5CFDB();
  }
  else if (iVar1 == -1) {
   DAT_00011c58 = '\0';
   sub_FFF5CFDB();
   iVar1 = sub_FFF6B387();
   if (iVar1 == 0) {
    DAT_0000255c = DAT_0000255c | 0x80;
    DAT_0000255e = 0x71;
   }
  }
 }
 DAT_00011c58 = sub_FFF6A016(DAT_00011c58);
 if (DAT_00011c58 == '%') {
  sub_FFF0D83B();
  DAT_00011c58 = '\r';
 }
 if (DAT_00011c58 == '2') {
  sub_FFF0D799();
  DAT_00011c58 = '\x0e';
 }
 DAT_00011c58 = sub_FFF69FD6(DAT_00011c58);
 if (DAT_00011c58 == '<') {
  if ((DAT_00011a26 == '\0') && (iVar1 = sub_FFF63129(), iVar1 != 6)) {
   bVar6 = sub_FFF5CFC9();
   if (bVar6) {
    pcVar2 = &DAT_00011c83;
    pcVar8 = "C:\\IC-7100\\Voice";
    iVar1 = 0x11;
    do {
     if (iVar1 == 0) break;
     cVar7 = *pcVar8;
     pcVar8 = pcVar8 + 1;
     *pcVar2 = cVar7;
     pcVar2 = pcVar2 + 1;
     iVar1 = iVar1 + -1;
    } while (cVar7 != '\0');
    sub_FFF665AA(abStack_2c);
    sub_FFF64E63(acStack_24,abStack_2c,DAT_000116a7);
    pcVar2 = &DAT_00011c83;
    iVar1 = -1;
    do {
     if (iVar1 == 0) break;
     cVar7 = *pcVar2;
     pcVar2 = pcVar2 + 1;
     iVar1 = iVar1 + -1;
    } while (cVar7 != '\0');
    pcVar8 = acStack_24;
    pcVar2 = pcVar2 + -1;
    do {
     if (iVar1 == 0) break;
     cVar7 = *pcVar8;
     pcVar8 = pcVar8 + 1;
     *pcVar2 = cVar7;
     pcVar2 = pcVar2 + 1;
     iVar1 = iVar1 + -1;
    } while (cVar7 != '\0');
    sub_FFF5DD10(&DAT_00011c83,&DAT_00002560,&DAT_00002564,&DAT_00002114,
          CONCAT22(0x102,in_stack_ffffffc2),(char *)0x0,0,0);
    DAT_00011cb8 = 0;
    DAT_00011c58 = '=';
   }
  }
  else {
   iVar1 = sub_FFF6B387();
   if ((DAT_0000dae6 != '\0') || ((iVar1 != 2 && (iVar1 != 1)))) {
    DAT_00011c58 = '\0';
   }
  }
 }
 else if ((DAT_00011c58 == '=') &&
     ((iVar1 = sub_FFF5E27D(auStack_30), iVar1 == 0 || (iVar1 == -1)))) {
  DAT_00011c58 = '\0';
  sub_FFF5CFDB();
 }
 sub_FFF6A105();
 if ((DAT_0000c0d9 == 0x36) && ((DAT_00001ad0 & 0x80) != 0)) {
  sub_FFF3BF6F();
 }
 if ((DAT_0000c0d9 == 0x38) || (DAT_0000c0d9 == 0x3c)) {
  if (DAT_00011cb6 != '\0') {
   iVar1 = sub_FFF65FC9();
   if (iVar1 == 0) {
    puVar3 = &DAT_00002118;
    for (iVar1 = 0x90; iVar1 != 0; iVar1 = iVar1 + -1) {
     *puVar3 = 0;
     puVar3 = puVar3 + 1;
    }
    cVar7 = sub_FFF65F84();
    if (cVar7 == '\0') {
     DAT_00011cb6 = '\0';
     sub_FFF6BE08();
    }
    DAT_0000d5ab = DAT_0000d5ab | 0x10;
   }
   DAT_0000da6d = 0;
  }
  if (DAT_00001ab9 == '\x01') {
   DAT_0000d5ab = DAT_0000d5ab | 0x10;
  }
 }
 cVar7 = sub_FFF0C17D();
 if ((cVar7 != '\0') && (DAT_00008ac6 == '\x01')) {
  sub_FFF6A226();
 }
 uVar4 = sub_FFF68CE0();
 return uVar4;
}

/* @@ 0xFFF6A929 sub_FFF6A929 | 34B | ghidra | callers(0):  */
undefined4 sub_FFF6A929(undefined1 *param_1)
{
 DAT_00011c58 = 0x33;
 sub_FFF5D62F();
 *param_1 = 1;
 sub_FFF11025(0x56,0);
 return 4;
}

/* @@ 0xFFF6A94B sub_FFF6A94B | 15B | ghidra | callers(0):  */
undefined4 sub_FFF6A94B(undefined1 *param_1)
{
 DAT_00011c58 = 0x34;
 *param_1 = 1;
 return 2;
}

/* @@ 0xFFF6A95A sub_FFF6A95A | 43B | ghidra | callers(0):  */
undefined4 sub_FFF6A95A(void)
{
 ushort uVar1;
 sub_FFF66250();
 DAT_0000c3e3 = 0;
 if (DAT_00003420 == 0) {
  uVar1 = 0x73;
 }
 else {
  if (DAT_00003420 != 1) {
   DAT_0000c3e3 = 0;
   return 2;
  }
  uVar1 = 0x72;
 }
 sub_FFF3C0ED(uVar1);
 return 2;
}

/* @@ 0xFFF6A985 sub_FFF6A985 | 33B | ghidra | callers(0):  */
undefined4 sub_FFF6A985(undefined1 *param_1)
{
 DAT_00011c58 = 0x32;
 DAT_00008ac6 = 1;
 *param_1 = 1;
 sub_FFF11025(0x59,0);
 return 4;
}

/* @@ 0xFFF6A9A6 sub_FFF6A9A6 | 57B | ghidra | callers(2): sub_FFF6A9DF, sub_FFF6A9F6 */
undefined4 sub_FFF6A9A6(void)
{
 undefined1 uVar1;
 DAT_00002c30 = 0;
 DAT_00008ac3 = 1;
 DAT_00008ac5 = 1;
 uVar1 = 0x1b;
 if (DAT_00008ac2 != '\0') {
  uVar1 = 0x1c;
 }
 sub_FFF11025(uVar1,sub_FFF6A985);
 return 1;
}

/* @@ 0xFFF6A9DF sub_FFF6A9DF | 23B | ghidra | callers(0):  */
undefined4 sub_FFF6A9DF(undefined1 *param_1)
{
 undefined4 uVar1;
 DAT_00008ac4 = 1;
 uVar1 = sub_FFF6A9A6();
 *param_1 = (char)uVar1;
 return 4;
}

/* @@ 0xFFF6A9F6 sub_FFF6A9F6 | 35B | ghidra | callers(0):  */
undefined4 sub_FFF6A9F6(undefined1 *param_1)
{
 bool bVar1;
 undefined4 uVar2;
 bVar1 = sub_FFF10F1C();
 uVar2 = 2;
 if (!bVar1) {
  DAT_00008ac4 = 0;
  sub_FFF6A9A6();
  uVar2 = 4;
 }
 *param_1 = *param_1;
 return uVar2;
}

/* @@ 0xFFF6AA19 sub_FFF6AA19 | 49B | ghidra | callers(0):  */
undefined4 sub_FFF6AA19(undefined1 *param_1)
{
 uint uVar1;
 bool bVar3;
 int iVar2;
 char cVar4;
 uVar1 = sub_FFF6B365(3);
 bVar3 = sub_FFF6B3C0(uVar1);
 if (((bVar3) || (iVar2 = sub_FFF6B337(), iVar2 != 0)) ||
  ((cVar4 = sub_FFF6872F(), cVar4 != '\0' && (bVar3 = sub_FFF445DE(), bVar3)))) {
  *param_1 = 2;
 }
 else {
  *param_1 = 1;
 }
 return 0;
}

/* @@ 0xFFF6AA4A sub_FFF6AA4A | 49B | ghidra | callers(0):  */
undefined4 sub_FFF6AA4A(undefined1 *param_1)
{
 uint uVar1;
 bool bVar3;
 int iVar2;
 char cVar4;
 uVar1 = sub_FFF6B365(4);
 bVar3 = sub_FFF6B3C0(uVar1);
 if (((bVar3) || (iVar2 = sub_FFF6B337(), iVar2 != 0)) ||
  ((cVar4 = sub_FFF6872F(), cVar4 != '\0' && (bVar3 = sub_FFF445DE(), bVar3)))) {
  *param_1 = 2;
 }
 else {
  *param_1 = 1;
 }
 return 0;
}

/* @@ 0xFFF6AA7B sub_FFF6AA7B | 67B | ghidra | callers(0):  */
undefined4 sub_FFF6AA7B(undefined1 *param_1)
{
 char cVar2;
 uint uVar1;
 bool bVar3;
 if (((DAT_0000c3e3 != '\x01') && (DAT_00011ad4 != '\x01')) &&
  ((cVar2 = sub_FFF6872F(), cVar2 == '\0' || (bVar3 = sub_FFF445DE(), !bVar3)))) {
  *param_1 = 1;
  uVar1 = sub_FFF6B365(5);
  bVar3 = sub_FFF6B3C0(uVar1);
  if (!bVar3) {
   return 0;
  }
 }
 *param_1 = 2;
 return 0;
}

/* @@ 0xFFF6AABE sub_FFF6AABE | 67B | ghidra | callers(0):  */
undefined4 sub_FFF6AABE(undefined1 *param_1)
{
 char cVar2;
 uint uVar1;
 bool bVar3;
 if (((DAT_0000c3e3 != '\x01') && (DAT_00011ad4 != '\x01')) &&
  ((cVar2 = sub_FFF6872F(), cVar2 == '\0' || (bVar3 = sub_FFF445DE(), !bVar3)))) {
  *param_1 = 1;
  uVar1 = sub_FFF6B365(6);
  bVar3 = sub_FFF6B3C0(uVar1);
  if (!bVar3) {
   return 0;
  }
 }
 *param_1 = 2;
 return 0;
}

/* @@ 0xFFF6AB01 sub_FFF6AB01 | 64B | ghidra | callers(0):  */
undefined4 sub_FFF6AB01(undefined1 *param_1)
{
 char cVar1;
 *param_1 = 0;
 if (DAT_00011c58 == '\0') {
  cVar1 = sub_FFF659E5();
  if ((cVar1 == '\0') && ((DAT_00003420 != 0 || (DAT_00002110 < 0x65)))) {
   *param_1 = 1;
  }
  else {
   *param_1 = 2;
  }
 }
 return 0;
}

/* @@ 0xFFF6AB41 sub_FFF6AB41 | 36B | ghidra | callers(0):  */
undefined4 sub_FFF6AB41(undefined1 *param_1)
{
 *param_1 = 2;
 if (0 < DAT_00002110) {
  if (DAT_00011c58 == '\0') {
   *param_1 = 1;
  }
  else {
   *param_1 = 0;
  }
 }
 return 0;
}

/* @@ 0xFFF6AB65 sub_FFF6AB65 | 6B | ghidra | callers(0):  */
undefined4 sub_FFF6AB65(undefined1 *param_1)
{
 *param_1 = 1;
 return 0;
}

/* @@ 0xFFF6AB6B sub_FFF6AB6B | 6B | ghidra | callers(0):  */
undefined4 sub_FFF6AB6B(undefined1 *param_1)
{
 *param_1 = 2;
 return 0;
}

/* @@ 0xFFF6AB71 sub_FFF6AB71 | 53B | ghidra | callers(1): sub_FFF37C69 */
undefined4 sub_FFF6AB71(undefined1 *param_1)
{
 bool bVar1;
 *param_1 = 2;
 if ((DAT_00011ad4 == '\0') && (DAT_0000c3e3 == '\0')) {
  bVar1 = sub_FFF6B3C0(0xe);
  if (!bVar1) {
   *param_1 = 3;
  }
 }
 else {
  *param_1 = 4;
 }
 return 0;
}

/* @@ 0xFFF6ABA6 sub_FFF6ABA6 | 69B | ghidra | callers(0):  */
undefined4 sub_FFF6ABA6(undefined1 *param_1)
{
 uint uVar1;
 bool bVar2;
 *param_1 = 2;
 if ((DAT_0000c3e3 != '\x01') && (DAT_00011ad4 != '\x01')) {
  if (DAT_00011c58 == '\0') {
   uVar1 = sub_FFF6B365(0x13);
   bVar2 = sub_FFF6B3C0(uVar1);
   if (!bVar2) {
    *param_1 = 1;
   }
  }
  else {
   *param_1 = 0;
  }
 }
 return 0;
}

/* @@ 0xFFF6ABEB sub_FFF6ABEB | 39B | ghidra | callers(0):  */
undefined4 sub_FFF6ABEB(undefined1 *param_1)
{
 uint uVar1;
 bool bVar2;
 *param_1 = 2;
 if (0 < DAT_0000210c) {
  uVar1 = sub_FFF6B365(0x14);
  bVar2 = sub_FFF6B3C0(uVar1);
  if (!bVar2) {
   *param_1 = 1;
  }
 }
 return 0;
}

/* @@ 0xFFF6AC12 sub_FFF6AC12 | 122B | ghidra | callers(0):  */
undefined4 sub_FFF6AC12(undefined1 *param_1)
{
 uint uVar1;
 uint uVar2;
 undefined4 uVar3;
 int iVar4;
 uVar2 = (uint)DAT_00003422;
 uVar1 = (uint)DAT_0000aafb;
 *param_1 = 2;
 uVar3 = 0;
 if ((DAT_0000d5a8 & 0x80) != 0) {
  return 1;
 }
 if (DAT_00002110 < 1) {
  if (DAT_00002110 == 0) {
   return uVar3;
  }
 }
 else {
  iVar4 = ((uVar2 + uVar1) % 4) * 0x94;
  if (((((&DAT_00002390)[iVar4] & 0x80) != 0) && (DAT_00011c58 == '\0')) &&
   ((DAT_000022fc & 0x80) == 0)) {
   if ((&DAT_00002301)[iVar4] != '\0') {
    *param_1 = 1;
   }
   return uVar3;
  }
 }
 *param_1 = 0;
 return uVar3;
}

/* @@ 0xFFF6AC8C sub_FFF6AC8C | 82B | ghidra | callers(1): sub_FFF3C5CB */
undefined4 sub_FFF6AC8C(undefined1 *param_1)
{
 bool bVar1;
 *param_1 = 2;
 if ((DAT_0000d5a8 & 0x80) != 0) {
  return 1;
 }
 if ((DAT_0000c3e3 != '\x01') && (DAT_00011ad4 != '\x01')) {
  bVar1 = sub_FFF6B3C0(0xe);
  if (bVar1) {
   sub_FFF6B3F3();
   return 1;
  }
  *param_1 = 0;
  if (DAT_00011c58 != '\0') {
   return 1;
  }
  *param_1 = 1;
 }
 return 0;
}

/* @@ 0xFFF6ACDE sub_FFF6ACDE | 65B | ghidra | callers(0):  */
void sub_FFF6ACDE(void)
{
 uint uVar1;
 bool bVar3;
 int iVar2;
 char cVar4;
 uVar1 = sub_FFF6B365(3);
 bVar3 = sub_FFF6B3C0(uVar1);
 if (bVar3) {
  sub_FFF6B3F3();
  return;
 }
 iVar2 = sub_FFF6B337();
 if (iVar2 != 0) {
  sub_FFF10FAE(0x5a,'\x01',0);
  return;
 }
 cVar4 = sub_FFF6872F();
 if ((cVar4 != '\0') && (bVar3 = sub_FFF445DE(), bVar3)) {
  return;
 }
 sub_FFF10F6D(0x2b,sub_FFF6A929,0,0);
 return;
}

/* @@ 0xFFF6AD1F sub_FFF6AD1F | 65B | ghidra | callers(0):  */
void sub_FFF6AD1F(void)
{
 uint uVar1;
 bool bVar3;
 int iVar2;
 char cVar4;
 uVar1 = sub_FFF6B365(4);
 bVar3 = sub_FFF6B3C0(uVar1);
 if (bVar3) {
  sub_FFF6B3F3();
  return;
 }
 iVar2 = sub_FFF6B337();
 if (iVar2 != 0) {
  sub_FFF10FAE(0x5a,'\x01',0);
  return;
 }
 cVar4 = sub_FFF6872F();
 if ((cVar4 != '\0') && (bVar3 = sub_FFF445DE(), bVar3)) {
  return;
 }
 sub_FFF10F6D(0x2c,sub_FFF6A94B,0,0);
 return;
}

/* @@ 0xFFF6AD60 sub_FFF6AD60 | 80B | ghidra | callers(0):  */
void sub_FFF6AD60(void)
{
 uint uVar1;
 bool bVar2;
 char cVar3;
 if ((DAT_0000c3e3 == '\x01') || (DAT_00011ad4 == '\x01')) {
  sub_FFF10F6D(0x23,sub_FFF6A95A,0,0);
  return;
 }
 uVar1 = sub_FFF6B365(5);
 bVar2 = sub_FFF6B3C0(uVar1);
 if (bVar2) {
  sub_FFF6B3F3();
  return;
 }
 cVar3 = sub_FFF6872F();
 if ((cVar3 != '\0') && (bVar2 = sub_FFF445DE(), bVar2)) {
  return;
 }
 sub_FFF3C0ED(0x72);
 return;
}

/* @@ 0xFFF6ADB0 sub_FFF6ADB0 | 80B | ghidra | callers(0):  */
void sub_FFF6ADB0(void)
{
 uint uVar1;
 bool bVar2;
 char cVar3;
 if ((DAT_0000c3e3 == '\x01') || (DAT_00011ad4 == '\x01')) {
  sub_FFF10F6D(0x23,sub_FFF6A95A,0,0);
  return;
 }
 uVar1 = sub_FFF6B365(6);
 bVar2 = sub_FFF6B3C0(uVar1);
 if (bVar2) {
  sub_FFF6B3F3();
  return;
 }
 cVar3 = sub_FFF6872F();
 if ((cVar3 != '\0') && (bVar2 = sub_FFF445DE(), bVar2)) {
  return;
 }
 sub_FFF3C0ED(0x73);
 return;
}

/* @@ 0xFFF6AE00 sub_FFF6AE00 | 227B | ghidra | callers(0):  */
void sub_FFF6AE00(void)
{
 char cVar1;
 byte bVar2;
 code *pcVar3;
 if (DAT_00011c58 != '\0') {
  return;
 }
 cVar1 = sub_FFF659E5();
 if (cVar1 != '\0') {
  bVar2 = 0x3e;
LAB_fff6ae3c:
  sub_FFF10FAE(bVar2,'\x01',0);
  return;
 }
 if (DAT_00003420 == 0) {
  if (100 < DAT_00002110) {
   bVar2 = 0x3b;
   goto LAB_fff6ae3c;
  }
  if (DAT_0000c433 == '\0') {
   sub_FFF68FED();
   return;
  }
  pcVar3 = sub_FFF69000;
 }
 else {
  if (DAT_0000c433 == '\0') {
   sub_FFF69019();
   return;
  }
  pcVar3 = sub_FFF69067;
 }
 sub_FFF10F6D(0x20,pcVar3,sub_FFF68F71,0);
 return;
}

/* @@ 0xFFF6AE82 sub_FFF6AE82 | 123B | ghidra | callers(0):  | strings: C:\IC-7100\Setting */
void sub_FFF6AE82(void)
{
 undefined1 *puVar1;
 char *pcVar2;
 char *pcVar3;
 uint uVar4;
 int iVar5;
 undefined1 *puVar6;
 if ((0 < DAT_00002110) && (DAT_00011c58 == '\0')) {
  iVar5 = (DAT_00003420 & 3) * 0x30;
  puVar6 = &DAT_00001360 + iVar5;
  puVar1 = &DAT_00011c59;
  for (uVar4 = (uint)(byte)(&DAT_00001374)[iVar5]; uVar4 != 0; uVar4 = uVar4 - 1) {
   *puVar1 = *puVar6;
   puVar1 = puVar1 + 1;
   puVar6 = puVar6 + 1;
  }
  pcVar2 = &DAT_00011c83;
  (&DAT_00011c59)[(byte)(&DAT_00001374)[iVar5]] = 0;
  pcVar3 = "C:\\IC-7100\\Setting";
  for (iVar5 = 0x12; iVar5 != 0; iVar5 = iVar5 + -1) {
   *pcVar2 = *pcVar3;
   pcVar2 = pcVar2 + 1;
   pcVar3 = pcVar3 + 1;
  }
  DAT_00011c95 = 0x5c;
  puVar1 = &DAT_00011c96;
  puVar6 = &DAT_00011c59;
  for (iVar5 = 0x14; iVar5 != 0; iVar5 = iVar5 + -1) {
   *puVar1 = *puVar6;
   puVar1 = puVar1 + 1;
   puVar6 = puVar6 + 1;
  }
  DAT_00011c58 = '1';
  sub_FFF3C0ED(0x74);
 }
 return;
}

/* @@ 0xFFF6AEFD sub_FFF6AEFD | 39B | ghidra | callers(0):  */
void sub_FFF6AEFD(void)
{
 DAT_00008ac0 = 0;
 DAT_00008ac2 = 1;
 sub_FFF10F6D(0x1a,sub_FFF6A9DF,sub_FFF6A9F6,0);
 return;
}

/* @@ 0xFFF6AF24 sub_FFF6AF24 | 40B | ghidra | callers(0):  */
void sub_FFF6AF24(void)
{
 DAT_00008ac0 = 2;
 DAT_00008ac2 = 0;
 sub_FFF10F6D(0x1a,sub_FFF6A9DF,sub_FFF6A9F6,0);
 return;
}

/* @@ 0xFFF6AF4C sub_FFF6AF4C | 22B | ghidra | callers(0):  */
void sub_FFF6AF4C(void)
{
 DAT_0000c42e = DAT_0000c42e == '\0';
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 return;
}

/* @@ 0xFFF6AF62 sub_FFF6AF62 | 22B | ghidra | callers(0):  */
void sub_FFF6AF62(void)
{
 DAT_0000c42f = DAT_0000c42f == '\0';
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 return;
}

/* @@ 0xFFF6AF78 sub_FFF6AF78 | 1B | ghidra | callers(0):  */
void sub_FFF6AF78(void)
{
 return;
}

/* @@ 0xFFF6AF79 sub_FFF6AF79 | 63B | ghidra | callers(0):  */
void sub_FFF6AF79(void)
{
 DAT_00008ac1 = DAT_0000c42e;
 DAT_00008ac2 = DAT_0000c42f;
 DAT_00008ac0 = DAT_0000c42e == '\0';
 sub_FFF10F6D(0x1a,sub_FFF6A9DF,sub_FFF6A9F6,0);
 return;
}

/* @@ 0xFFF6AFB8 sub_FFF6AFB8 | 98B | ghidra | callers(1): sub_FFF37C62 */
void sub_FFF6AFB8(void)
{
 bool bVar1;
 byte bVar2;
 if ((DAT_00011ad4 == '\0') && (DAT_0000c3e3 == '\0')) {
  bVar1 = sub_FFF6B3C0(0xe);
  if (bVar1) {
   sub_FFF6B3F3();
   return;
  }
  sub_FFF662DF();
  sub_FFF65953(1);
  sub_FFF65953(5);
  sub_FFF65953(9);
  DAT_0000c3e3 = 1;
  bVar2 = 0x14;
 }
 else {
  sub_FFF66250();
  DAT_0000c3e3 = 0;
  bVar2 = 0x15;
 }
 sub_FFF10FAE(bVar2,'\x01',0);
 return;
}

/* @@ 0xFFF6B01A sub_FFF6B01A | 72B | ghidra | callers(0):  */
void sub_FFF6B01A(void)
{
 uint uVar1;
 bool bVar2;
 if ((DAT_0000c3e3 == '\x01') || (DAT_00011ad4 == '\x01')) {
  sub_FFF10FAE(0x47,'\x01',0);
  return;
 }
 if (DAT_00011c58 != '\0') {
  return;
 }
 uVar1 = sub_FFF6B365(0x13);
 bVar2 = sub_FFF6B3C0(uVar1);
 if (bVar2) {
  sub_FFF6B3F3();
  return;
 }
 sub_FFF3C0ED(0x34);
 return;
}

/* @@ 0xFFF6B062 sub_FFF6B062 | 67B | ghidra | callers(0):  */
void sub_FFF6B062(void)
{
 uint uVar1;
 bool bVar2;
 if (DAT_0000210c < 1) {
  return;
 }
 uVar1 = sub_FFF6B365(0x14);
 bVar2 = sub_FFF6B3C0(uVar1);
 if (bVar2) {
  sub_FFF6B3F3();
  return;
 }
 DAT_00002284 = (ushort)DAT_0000aafb + DAT_00003422;
 DAT_00002286 = (undefined2)((int)(uint)DAT_00002284 >> 2);
 sub_FFF3C0ED(0x35);
 return;
}

/* @@ 0xFFF6B0A5 sub_FFF6B0A5 | 136B | ghidra | callers(0):  */
void sub_FFF6B0A5(void)
{
 int iVar1;
 if ((((0 < DAT_00002110) &&
   (iVar1 = (((uint)DAT_00003422 + (uint)DAT_0000aafb) % 4) * 0x94,
   ((&DAT_00002390)[iVar1] & 0x80) != 0)) && (DAT_00011c58 == '\0')) &&
  ((DAT_000022fc & 0x80) == 0)) {
  if ((&DAT_00002301)[iVar1] == '\0') {
   sub_FFF10FAE(0x2e,'\x01',0);
  }
  else {
   DAT_00002288 = DAT_0000aafb + DAT_00003422;
   DAT_0000228a = (undefined2)((int)(uint)DAT_00002288 >> 2);
   sub_FFF3C0ED(0x36);
  }
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
 }
 return;
}

/* @@ 0xFFF6B12D sub_FFF6B12D | 58B | ghidra | callers(0):  */
void sub_FFF6B12D(void)
{
 if ((DAT_0000c3e3 == '\x01') || (DAT_00011ad4 == '\x01')) {
  sub_FFF10FAE(0x47,'\x01',0);
  return;
 }
 DAT_00011c46 = DAT_0000aafb;
 sub_FFF6BE3A('\x02');
 return;
}

/* @@ 0xFFF6B167 sub_FFF6B167 | 43B | ghidra | callers(0):  */
void sub_FFF6B167(void)
{
 if ((DAT_0000c3e3 == '\x01') || (DAT_00011ad4 == '\x01')) {
  sub_FFF10FAE(0x47,'\x01',0);
  return;
 }
 sub_FFF3C0ED(0x3c);
 return;
}

/* @@ 0xFFF6B192 sub_FFF6B192 | 42B | ghidra | callers(1): sub_FFF1E125 */
undefined4 sub_FFF6B192(void)
{
 undefined4 uVar1;
 uVar1 = 1;
 if (((((DAT_0000c0d9 == 0x72) || (DAT_0000c0d9 == 0x73)) || (DAT_0000c0d9 == 0x34)) ||
   (DAT_0000c0d9 == 0x35)) && (DAT_00011c58 != '\0')) {
  uVar1 = 0;
 }
 return uVar1;
}

/* @@ 0xFFF6B1BC sub_FFF6B1BC | 118B | ghidra | callers(1): sub_FFF3BF6F */
void sub_FFF6B1BC(void)
{
 if ((DAT_0000c0d9 == 0x72) || (DAT_0000c0d9 == 0x73)) {
  if (DAT_00011c58 == '\0') {
   DAT_00011c58 = 0x31;
   return;
  }
 }
 else if (DAT_0000c0d9 == 0x34) {
  if (DAT_00011c58 == '\0') {
   sub_FFF6B465();
   return;
  }
 }
 else if (DAT_0000c0d9 == 0x35) {
  if (DAT_00011c58 == '\0') {
   DAT_00011c58 = 0x30;
   return;
  }
 }
 else {
  if (DAT_0000c0d9 == 0x36) {
   sub_FFF6BCC2();
   DAT_00002288 = DAT_00001aee;
   DAT_0000228a = (short)((int)(uint)DAT_00001aee >> 2);
   return;
  }
  if ((DAT_0000c0d9 == 0x38) || (DAT_0000c0d9 == 0x3c)) {
   sub_FFF6BEEC();
   return;
  }
 }
 return;
}

/* @@ 0xFFF6B22F sub_FFF6B22F | 278B | ghidra | callers(5): sub_FFF3B12E, sub_FFF3B164, sub_FFF3B1FD, sub_FFF3B24C, sub_FFF3B265 | strings: C:\IC-7100; Setting; C:\IC-7100\Voice */
void sub_FFF6B22F(void)
{
 char cVar1;
 undefined1 *puVar2;
 char *pcVar3;
 ushort uVar4;
 char *pcVar5;
 int iVar6;
 if ((DAT_0000c0d9 != 0x72) && (DAT_0000c0d9 != 0x73)) {
  if (DAT_0000c0d9 == 0x74) {
   DAT_00003420 = 0;
   DAT_00008ac0 = 0;
   DAT_00008ac4 = 0;
   return;
  }
  if (DAT_0000c0d9 == 0x75) {
   DAT_00008ac1 = 0;
   DAT_00008ac2 = 0;
   return;
  }
  if (DAT_0000c0d9 == 0x34) {
   sub_FFF6B42E("C:\\IC-7100\\Voice");
   DAT_00011c58 = 0x2b;
   return;
  }
  if (DAT_0000c0d9 == 0x35) {
   sub_FFF6B465();
   uVar4 = sub_FFF6B488();
   iVar6 = ((uint)uVar4 % 4) * 0x1e;
   sub_FFF6B5B4(&DAT_0001153a + iVar6,(uint)(byte)(&DAT_0001154e)[iVar6]);
   sub_FFF6B793(0);
   return;
  }
  if (DAT_0000c0d9 == 0x76) {
   sub_FFF6BB32();
   return;
  }
  return;
 }
 DAT_00003420 = 0;
 DAT_00002110 = 0xffffffff;
 _DAT_00002288 = 0;
 puVar2 = &DAT_0000228d;
 for (iVar6 = 0x14; iVar6 != 0; iVar6 = iVar6 + -1) {
  *puVar2 = 0;
  puVar2 = puVar2 + 1;
 }
 pcVar3 = &DAT_0000228d;
 pcVar5 = "C:\\IC-7100";
 iVar6 = 0xb;
 do {
  if (iVar6 == 0) break;
  cVar1 = *pcVar5;
  pcVar5 = pcVar5 + 1;
  *pcVar3 = cVar1;
  pcVar3 = pcVar3 + 1;
  iVar6 = iVar6 + -1;
 } while (cVar1 != '\0');
 puVar2 = &DAT_000022a1;
 for (iVar6 = 0x15; iVar6 != 0; iVar6 = iVar6 + -1) {
  *puVar2 = 0;
  puVar2 = puVar2 + 1;
 }
 pcVar3 = &DAT_000022a1;
 pcVar5 = "Setting";
 iVar6 = 8;
 do {
  if (iVar6 == 0) {
   DAT_00011c58 = 0x2e;
   return;
  }
  cVar1 = *pcVar5;
  pcVar5 = pcVar5 + 1;
  *pcVar3 = cVar1;
  pcVar3 = pcVar3 + 1;
  iVar6 = iVar6 + -1;
 } while (cVar1 != '\0');
 DAT_00011c58 = 0x2e;
 return;
}

/* @@ 0xFFF6B32D sub_FFF6B32D | 10B | ghidra | callers(1): sub_FFF3BF6F */
void sub_FFF6B32D(void)
{
 DAT_000022cb = DAT_000022cb | 0x40;
 return;
}

/* @@ 0xFFF6B337 sub_FFF6B337 | 46B | ghidra | callers(4): sub_FFF6AA19, sub_FFF6AA4A, sub_FFF6ACDE, sub_FFF6AD1F */
undefined4 sub_FFF6B337(void)
{
 undefined4 uVar1;
 uVar1 = 0;
 if ((((DAT_00011ad4 == '\x01') || (DAT_0000c3e3 == '\x01')) || (DAT_0000c3ed == '\x01')) ||
  ((DAT_0000c3ee == '\x01' || (DAT_0000c430 == '\x01')))) {
  uVar1 = 1;
 }
 return uVar1;
}

/* @@ 0xFFF6B365 sub_FFF6B365 | 34B | ghidra | callers(12): sub_FFF6AA19, sub_FFF6AA4A, sub_FFF6AA7B, sub_FFF6AABE, sub_FFF6ABA6 */
undefined4 sub_FFF6B365(short param_1)
{
 if ((param_1 != 6) && (param_1 != 5)) {
  if (param_1 == 3) {
   return 0xd;
  }
  if (param_1 == 4) {
   return 0xc;
  }
  if (param_1 != 0x13) {
   return 0;
  }
 }
 return 0xe;
}

/* @@ 0xFFF6B387 sub_FFF6B387 | 57B | ghidra | callers(12): sub_FFF0C94B, sub_FFF1CC36, sub_FFF29139, sub_FFF6846E, sub_FFF691DF */
undefined4 sub_FFF6B387(void)
{
 char cVar2;
 undefined4 uVar1;
 if (DAT_00011a24 == '\x01') {
  uVar1 = 1;
  if ((DAT_00011a23 & 8) != 0) {
   return 0;
  }
 }
 else {
  if (DAT_00011a24 == '\x02') {
   return 3;
  }
  if ((DAT_00011a24 != '\x03') && (DAT_00011a24 != '\x04')) {
   return 0;
  }
  cVar2 = sub_FFF659E5();
  if (cVar2 != '\0') {
   return 4;
  }
  uVar1 = 2;
 }
 return uVar1;
}

/* @@ 0xFFF6B3C0 sub_FFF6B3C0 | 51B | ghidra | callers(21): sub_FFF22CAB, sub_FFF22D03, sub_FFF22D3E, sub_FFF22E6C, sub_FFF3C603 */
bool sub_FFF6B3C0(uint param_1)
{
 uint uVar1;
 int iVar2;
 iVar2 = sub_FFF6B387();
 if (iVar2 == 0) {
  uVar1 = param_1 & 8;
 }
 else if (iVar2 == 1) {
  uVar1 = param_1 & 4;
 }
 else if (iVar2 == 3) {
  uVar1 = param_1 & 2;
 }
 else {
  if (iVar2 != 4) {
   return false;
  }
  uVar1 = param_1 & 1;
 }
 return uVar1 != 0;
}

/* @@ 0xFFF6B3F3 sub_FFF6B3F3 | 59B | ghidra | callers(13): sub_FFF22CFC, sub_FFF22D37, sub_FFF22D73, sub_FFF22E6C, sub_FFF3C603 */
void sub_FFF6B3F3(void)
{
 int iVar1;
 byte bVar2;
 iVar1 = sub_FFF6B387();
 if (iVar1 == 0) {
  bVar2 = 0x10;
 }
 else if (iVar1 == 1) {
  bVar2 = 0x11;
 }
 else if (iVar1 == 3) {
  bVar2 = 0x12;
 }
 else {
  if (iVar1 != 4) {
   return;
  }
  bVar2 = 0x3e;
 }
 sub_FFF10FAE(bVar2,'\x01',0);
 return;
}

/* @@ 0xFFF6B42E sub_FFF6B42E | 55B | ghidra | callers(3): sub_FFF6B22F, sub_FFF6B502, sub_FFF6B52F */
void sub_FFF6B42E(char *param_1)
{
 char cVar1;
 undefined1 *puVar2;
 char *pcVar3;
 int iVar4;
 _DAT_00002284 = 0;
 DAT_0000210c = 0xffffffff;
 if (param_1 != (char *)0x0) {
  puVar2 = &DAT_0000228c;
  for (iVar4 = 0x14; iVar4 != 0; iVar4 = iVar4 + -1) {
   *puVar2 = 0;
   puVar2 = puVar2 + 1;
  }
  pcVar3 = &DAT_0000228d;
  iVar4 = -1;
  do {
   if (iVar4 == 0) {
    return;
   }
   cVar1 = *param_1;
   param_1 = param_1 + 1;
   *pcVar3 = cVar1;
   pcVar3 = pcVar3 + 1;
   iVar4 = iVar4 + -1;
  } while (cVar1 != '\0');
 }
 return;
}

/* @@ 0xFFF6B465 sub_FFF6B465 | 10B | ghidra | callers(2): sub_FFF6B1BC, sub_FFF6B22F */
void sub_FFF6B465(void)
{
 DAT_00011c58 = 0x2f;
 return;
}

/* @@ 0xFFF6B46F sub_FFF6B46F | 25B | ghidra | callers(3): sub_FFF2B535, sub_FFF2B8AD, sub_FFF3B12E */
uint sub_FFF6B46F(void)
{
 uint uVar1;
 uVar1 = 0;
 if (-1 < DAT_0000210c) {
  uVar1 = (uint)(0xffff < DAT_0000210c) * 0xffff + (uint)(0xffff >= DAT_0000210c) * DAT_0000210c;
 }
 return uVar1 & 0xffff;
}

/* @@ 0xFFF6B488 sub_FFF6B488 | 9B | ghidra | callers(10): sub_FFF3324E, sub_FFF3B12E, sub_FFF67B96, sub_FFF69424, sub_FFF699BB */
undefined2 sub_FFF6B488(void)
{
 return DAT_00002284;
}

/* @@ 0xFFF6B491 sub_FFF6B491 | 15B | ghidra | callers(1): sub_FFF2B808 */
void sub_FFF6B491(ushort param_1)
{
 DAT_00002286 = (short)((int)(uint)param_1 >> 2);
 DAT_00002284 = param_1;
 return;
}

/* @@ 0xFFF6B4A0 sub_FFF6B4A0 | 55B | ghidra | callers(1): sub_FFF32E1E */
void sub_FFF6B4A0(char *param_1,uint param_2)
{
 uint uVar1;
 char cVar2;
 char *pcVar3;
 char *pcVar4;
 int iVar5;
 uint uVar6;
 pcVar3 = &DAT_000022a1;
 iVar5 = -1;
 do {
  if (iVar5 == 0) break;
  cVar2 = *pcVar3;
  pcVar3 = pcVar3 + 1;
  iVar5 = iVar5 + -1;
 } while (cVar2 != '\0');
 uVar1 = param_2 & 0xff;
 uVar6 = -iVar5 - 2U & 0xff;
 pcVar4 = &DAT_000022a1;
 uVar1 = (uVar6 < uVar1) * uVar6 + (uVar6 >= uVar1) * uVar1 & 0xff;
 pcVar3 = param_1;
 uVar6 = uVar1;
 do {
  if (uVar6 == 0) break;
  cVar2 = *pcVar4;
  pcVar4 = pcVar4 + 1;
  *pcVar3 = cVar2;
  pcVar3 = pcVar3 + 1;
  uVar6 = uVar6 - 1;
 } while (cVar2 != '\0');
 pcVar3 = param_1 + (uVar1 - uVar6);
 for (; uVar6 != 0; uVar6 = uVar6 - 1) {
  *pcVar3 = '\0';
  pcVar3 = pcVar3 + 1;
 }
 return;
}

/* @@ 0xFFF6B4D7 sub_FFF6B4D7 | 43B | ghidra | callers(1): sub_FFF2B8AD */
void sub_FFF6B4D7(undefined2 param_1,ushort param_2)
{
 if ((0 < DAT_0000210c) && (DAT_00011c58 != '\x11')) {
  DAT_00002286 = (undefined2)((int)(uint)param_2 >> 2);
  DAT_0000228c = DAT_0000228c | 0x80;
  DAT_00002284 = param_1;
 }
 return;
}

/* @@ 0xFFF6B502 sub_FFF6B502 | 45B | ghidra | callers(1): sub_FFF38F37 */
void sub_FFF6B502(void)
{
 undefined2 uVar1;
 undefined2 uVar2;
 uVar2 = DAT_00002286;
 uVar1 = DAT_00002284;
 if (DAT_00011c58 == '\0') {
  DAT_00011c58 = '7';
  sub_FFF6B42E((char *)0x0);
 }
 DAT_00002284 = uVar1;
 DAT_00002286 = uVar2;
 return;
}

/* @@ 0xFFF6B52F sub_FFF6B52F | 20B | ghidra | callers(1): sub_FFF38F27 */
void sub_FFF6B52F(void)
{
 if (DAT_00011c58 == '\0') {
  DAT_00011c58 = 0x38;
  sub_FFF6B42E((char *)0x0);
  return;
 }
 return;
}

/* @@ 0xFFF6B543 sub_FFF6B543 | 88B | ghidra | callers(1): sub_FFF38E96 */
void sub_FFF6B543(void)
{
 undefined1 *puVar1;
 uint uVar2;
 int iVar3;
 undefined1 *puVar4;
 DAT_00002110 = 0xffffffff;
 DAT_00002114 = 0;
 iVar3 = ((uint)DAT_00002284 % 4) * 0x1e;
 puVar4 = &DAT_0001153a + iVar3;
 puVar1 = &DAT_00011c59;
 for (uVar2 = (uint)(byte)(&DAT_0001154e)[iVar3]; uVar2 != 0; uVar2 = uVar2 - 1) {
  *puVar1 = *puVar4;
  puVar1 = puVar1 + 1;
  puVar4 = puVar4 + 1;
 }
 (&DAT_00011c59)[(byte)(&DAT_0001154e)[iVar3]] = 0;
 DAT_00011c58 = 0x39;
 return;
}

/* @@ 0xFFF6B59B sub_FFF6B59B | 25B | ghidra | callers(3): sub_FFF2B535, sub_FFF2E6C3, sub_FFF32E08 */
undefined4 sub_FFF6B59B(void)
{
 undefined4 uVar1;
 uVar1 = 1;
 if (((DAT_00011c58 != '\0') && (DAT_00011c58 != '9')) && (DAT_00011c58 != '\x19')) {
  uVar1 = 0;
 }
 return uVar1;
}

/* @@ 0xFFF6B5B4 sub_FFF6B5B4 | 99B | ghidra | callers(3): sub_FFF6B22F, sub_FFF6B70A, sub_FFF6B739 */
void sub_FFF6B5B4(undefined1 *param_1,uint param_2)
{
 undefined1 *puVar1;
 uint uVar2;
 int iVar3;
 if (param_1 != (undefined1 *)0x0) {
  puVar1 = &DAT_000022a1;
  for (iVar3 = 0x15; iVar3 != 0; iVar3 = iVar3 + -1) {
   *puVar1 = 0;
   puVar1 = puVar1 + 1;
  }
  puVar1 = &DAT_000022a1;
  for (uVar2 = param_2 & 0xff; uVar2 != 0; uVar2 = uVar2 - 1) {
   *puVar1 = *param_1;
   puVar1 = puVar1 + 1;
   param_1 = param_1 + 1;
  }
 }
 sub_FFF6B945(&DAT_00011c83,0x32,&DAT_0000228d,&DAT_000022a1,(char *)0x0);
 puVar1 = &DAT_00002118;
 for (iVar3 = 0x90; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 _DAT_00002288 = 0;
 DAT_00002110 = 0xffffffff;
 return;
}

/* @@ 0xFFF6B617 sub_FFF6B617 | 25B | ghidra | callers(6): sub_FFF2B535, sub_FFF2B8AD, sub_FFF2E6C3, sub_FFF3B164, sub_FFF3B1FD */
uint sub_FFF6B617(void)
{
 uint uVar1;
 uVar1 = 0;
 if (-1 < DAT_00002110) {
  uVar1 = (uint)(0xffff < DAT_00002110) * 0xffff + (uint)(0xffff >= DAT_00002110) * DAT_00002110;
 }
 return uVar1 & 0xffff;
}

/* @@ 0xFFF6B630 sub_FFF6B630 | 9B | ghidra | callers(11): sub_FFF37AED, sub_FFF3B164, sub_FFF3B1FD, sub_FFF62B00, sub_FFF69424 */
undefined2 sub_FFF6B630(void)
{
 return DAT_00002288;
}

/* @@ 0xFFF6B639 sub_FFF6B639 | 84B | ghidra | callers(2): sub_FFF2B808, sub_FFF38F57 */
void sub_FFF6B639(ushort param_1)
{
 undefined1 *puVar1;
 undefined2 uVar2;
 undefined2 uVar3;
 undefined1 *puVar4;
 int iVar5;
 uint uVar6;
 DAT_0000228a = (undefined2)((int)(uint)param_1 >> 2);
 puVar1 = &DAT_000022b6;
 DAT_00002288 = param_1;
 for (iVar5 = 0x15; iVar5 != 0; iVar5 = iVar5 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 iVar5 = (param_1 & 3) * 0x30;
 puVar4 = &DAT_00001360 + iVar5;
 puVar1 = &DAT_000022b6;
 for (uVar6 = (uint)(byte)(&DAT_00001374)[iVar5]; uVar6 != 0; uVar6 = uVar6 - 1) {
  *puVar1 = *puVar4;
  puVar1 = puVar1 + 1;
  puVar4 = puVar4 + 1;
 }
 sub_FFF6B9D2(&DAT_000022a1,&DAT_000022b6);
 uVar2 = sub_FFF6B488();
 uVar3 = sub_FFF6B630();
 sub_FFF5EB40(uVar2,uVar3);
 return;
}

/* @@ 0xFFF6B68D sub_FFF6B68D | 83B | ghidra | callers(1): sub_FFF2B8AD */
void sub_FFF6B68D(undefined2 param_1,uint param_2)
{
 undefined2 uVar1;
 undefined2 uVar2;
 if ((0 < DAT_00002110) && (DAT_00011c58 != '\x15')) {
  DAT_000022fc = DAT_000022fc | 0x80;
  sub_FFF6B793(0);
  DAT_000022fc = DAT_000022fc | 0x40;
  DAT_0000228a = (undefined2)((int)(param_2 & 0xffff) >> 2);
  DAT_00002288 = param_1;
  uVar1 = sub_FFF6B488();
  uVar2 = sub_FFF6B630();
  sub_FFF5EB40(uVar1,uVar2);
 }
 return;
}

/* @@ 0xFFF6B6E0 sub_FFF6B6E0 | 42B | ghidra | callers(1): sub_FFF2B8AD */
void sub_FFF6B6E0(undefined2 param_1,ushort param_2)
{
 if ((0 < DAT_00002110) && (DAT_00011c58 != '\x02')) {
  DAT_0000228a = (undefined2)((int)(uint)param_2 >> 2);
  DAT_000022fc = DAT_000022fc | 0x80;
  DAT_00002288 = param_1;
 }
 return;
}

/* @@ 0xFFF6B70A sub_FFF6B70A | 47B | ghidra | callers(2): sub_FFF38F57, sub_FFF69CA2 */
void sub_FFF6B70A(void)
{
 undefined2 uVar1;
 undefined2 uVar2;
 uVar2 = DAT_0000228a;
 uVar1 = DAT_00002288;
 if (DAT_00011c58 == '\0') {
  DAT_00011c58 = '5';
  sub_FFF6B5B4((undefined1 *)0x0,0);
 }
 DAT_00002288 = uVar1;
 DAT_0000228a = uVar2;
 return;
}

/* @@ 0xFFF6B739 sub_FFF6B739 | 23B | ghidra | callers(1): sub_FFF38F47 */
void sub_FFF6B739(void)
{
 if (DAT_00011c58 == '\0') {
  DAT_00011c58 = 0x36;
  sub_FFF6B5B4((undefined1 *)0x0,0);
  return;
 }
 return;
}

/* @@ 0xFFF6B750 sub_FFF6B750 | 40B | ghidra | callers(2): sub_FFF2E6C3, sub_FFF6B843 */
bool sub_FFF6B750(undefined4 *param_1,byte param_2)
{
 byte bVar1;
 bVar1 = (&DAT_00002390)[(uint)param_2 * 0x94];
 *param_1 = &DAT_00002300 + (uint)param_2 * 0x94;
 return (bVar1 & 0x80) != 0;
}

/* @@ 0xFFF6B778 sub_FFF6B778 | 27B | ghidra | callers(2): sub_FFF68CE0, sub_FFF69D19 */
char sub_FFF6B778(void)
{
 char cVar1;
 int iVar2;
 undefined *puVar3;
 cVar1 = '\0';
 iVar2 = 4;
 puVar3 = &DAT_00002300;
 do {
  if ((puVar3[0x90] & 0x80) != 0) {
   cVar1 = cVar1 + '\x01';
  }
  puVar3 = puVar3 + 0x94;
  iVar2 = iVar2 + -1;
 } while (iVar2 != 0);
 return cVar1;
}

/* @@ 0xFFF6B793 sub_FFF6B793 | 23B | ghidra | callers(5): sub_FFF68CE0, sub_FFF69424, sub_FFF69D19, sub_FFF6B22F, sub_FFF6B68D */
void sub_FFF6B793(uint param_1)
{
 byte *pbVar1;
 int iVar2;
 undefined *puVar3;
 iVar2 = 4;
 puVar3 = &DAT_00002300;
 do {
  pbVar1 = puVar3 + 0x90;
  if ((param_1 & 1) == 0) {
   *pbVar1 = *pbVar1 & 0x7f;
  }
  else {
   *pbVar1 = *pbVar1 | 0x80;
  }
  puVar3 = puVar3 + 0x94;
  iVar2 = iVar2 + -1;
 } while (iVar2 != 0);
 return;
}

/* @@ 0xFFF6B7AA sub_FFF6B7AA | 37B | ghidra | callers(3): sub_FFF2B535, sub_FFF2E6C3, sub_FFF32E1E */
undefined4 sub_FFF6B7AA(void)
{
 if ((DAT_00002110 < 0) ||
  (((DAT_00011c58 != '\0' && (DAT_00011c58 != '\x17')) && (DAT_00011c58 != '\x04')))) {
  return 0;
 }
 return 1;
}

/* @@ 0xFFF6B7CF sub_FFF6B7CF | 3B | ghidra | callers(1): sub_FFF2E6C3 */
undefined4 sub_FFF6B7CF(void)
{
 return 1;
}

/* @@ 0xFFF6B7D2 sub_FFF6B7D2 | 1B | ghidra | callers(0):  */
void sub_FFF6B7D2(void)
{
 return;
}

/* @@ 0xFFF6B7D3 sub_FFF6B7D3 | 1B | ghidra | callers(0):  */
void sub_FFF6B7D3(void)
{
 return;
}

/* @@ 0xFFF6B7D4 sub_FFF6B7D4 | 111B | ghidra | callers(1): sub_FFF38ED3 */
void sub_FFF6B7D4(void)
{
 int iVar1;
 if (DAT_0000c0d9 == 0x36) {
  iVar1 = sub_FFF61D24(&DAT_00001b0c);
  if (iVar1 != 0) goto LAB_fff6b833;
 }
 else if (((DAT_0000c0d9 == 0x35) &&
     (iVar1 = ((uint)DAT_00002288 % 4) * 0x94, ((&DAT_00002390)[iVar1] & 0x80) != 0)) &&
     (iVar1 = sub_FFF61D24((char *)(iVar1 + 0x2302)), iVar1 == 1)) {
LAB_fff6b833:
  sub_FFF6B843();
  sub_FFF6B8AC();
  DAT_0000af7b = 4;
  return;
 }
 sub_FFF6B8AC();
 DAT_0000af7b = 0;
 return;
}

/* @@ 0xFFF6B843 sub_FFF6B843 | 105B | ghidra | callers(1): sub_FFF6B7D4 */
void sub_FFF6B843(void)
{
 ushort uVar2;
 undefined1 *puVar1;
 undefined1 *puVar3;
 int iVar4;
 int local_4;
 if (DAT_0000c0d9 == 0x36) {
  puVar3 = &DAT_00001b0c;
  puVar1 = &DAT_000021a8;
  for (iVar4 = 0x87; iVar4 != 0; iVar4 = iVar4 + -1) {
   *puVar1 = *puVar3;
   puVar1 = puVar1 + 1;
   puVar3 = puVar3 + 1;
  }
 }
 else {
  uVar2 = sub_FFF6B630();
  sub_FFF6B750(&local_4,(char)uVar2 + (char)(uVar2 / 4) * -4);
  puVar1 = &DAT_000021a8;
  puVar3 = (undefined1 *)(local_4 + 2);
  for (iVar4 = 0x87; iVar4 != 0; iVar4 = iVar4 + -1) {
   *puVar1 = *puVar3;
   puVar1 = puVar1 + 1;
   puVar3 = puVar3 + 1;
  }
 }
 iVar4 = 2;
 puVar3 = &DAT_00002260;
 puVar1 = &DAT_00002280;
 do {
  *puVar3 = 0xff;
  *puVar1 = 1;
  puVar3 = puVar3 + 0x10;
  iVar4 = iVar4 + -1;
  puVar1 = puVar1 + 1;
 } while (iVar4 != 0);
 sub_FFF4F790();
 return;
}

/* @@ 0xFFF6B8AC sub_FFF6B8AC | 131B | ghidra | callers(1): sub_FFF6B7D4 */
void sub_FFF6B8AC(void)
{
 ushort uVar2;
 undefined1 *puVar1;
 undefined1 *puVar3;
 int iVar4;
 if (DAT_0000c0d9 != 0x36) {
  uVar2 = sub_FFF6B630();
  puVar3 = &DAT_00001360 + ((uint)uVar2 % 4) * 0x30;
  puVar1 = &DAT_00002230;
  for (iVar4 = 0x30; iVar4 != 0; iVar4 = iVar4 + -1) {
   *puVar1 = *puVar3;
   puVar1 = puVar1 + 1;
   puVar3 = puVar3 + 1;
  }
  return;
 }
 puVar1 = &DAT_00002230;
 for (iVar4 = 0x30; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 DAT_00002248 = DAT_00001af0;
 puVar3 = &DAT_00001afc;
 puVar1 = &DAT_00002254;
 for (iVar4 = 8; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = *puVar3;
  puVar1 = puVar1 + 1;
  puVar3 = puVar3 + 1;
 }
 puVar3 = &DAT_00001af4;
 puVar1 = &DAT_0000224c;
 for (iVar4 = 8; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = *puVar3;
  puVar1 = puVar1 + 1;
  puVar3 = puVar3 + 1;
 }
 puVar1 = &DAT_00002230;
 puVar3 = &DAT_00001ad8;
 for (iVar4 = 0x14; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = *puVar3;
  puVar1 = puVar1 + 1;
  puVar3 = puVar3 + 1;
 }
 return;
}

/* @@ 0xFFF6B92F sub_FFF6B92F | 11B | ghidra | callers(1): sub_FFF4FE07 */
void sub_FFF6B92F(undefined1 *param_1)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = &DAT_000021f4;
 for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
  *param_1 = *puVar1;
  param_1 = param_1 + 1;
  puVar1 = puVar1 + 1;
 }
 return;
}

/* @@ 0xFFF6B93A sub_FFF6B93A | 11B | ghidra | callers(1): sub_FFF4FE07 */
void sub_FFF6B93A(undefined1 *param_1)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = &DAT_000021fd;
 for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
  *param_1 = *puVar1;
  param_1 = param_1 + 1;
  puVar1 = puVar1 + 1;
 }
 return;
}

/* @@ 0xFFF6B945 sub_FFF6B945 | 102B | ghidra | callers(4): sub_FFF699BB, sub_FFF6A2BA, sub_FFF6B5B4, sub_FFF6BB9D */
void sub_FFF6B945(char *param_1,uint param_2,char *param_3,char *param_4,char *param_5)
{
 char cVar1;
 char *pcVar2;
 char *pcVar3;
 uint uVar4;
 int iVar5;
 pcVar2 = param_1;
 for (uVar4 = param_2 & 0xff; uVar4 != 0; uVar4 = uVar4 - 1) {
  *pcVar2 = '\0';
  pcVar2 = pcVar2 + 1;
 }
 iVar5 = -1;
 pcVar2 = param_1;
 do {
  if (iVar5 == 0) break;
  cVar1 = *param_3;
  param_3 = param_3 + 1;
  *pcVar2 = cVar1;
  pcVar2 = pcVar2 + 1;
  iVar5 = iVar5 + -1;
 } while (cVar1 != '\0');
 if (param_4 != (char *)0x0) {
  iVar5 = -1;
  pcVar2 = param_1;
  do {
   if (iVar5 == 0) break;
   cVar1 = *pcVar2;
   pcVar2 = pcVar2 + 1;
   iVar5 = iVar5 + -1;
  } while (cVar1 != '\0');
  pcVar3 = "\\";
  pcVar2 = pcVar2 + -1;
  do {
   if (iVar5 == 0) break;
   cVar1 = *pcVar3;
   pcVar3 = pcVar3 + 1;
   *pcVar2 = cVar1;
   pcVar2 = pcVar2 + 1;
   iVar5 = iVar5 + -1;
  } while (cVar1 != '\0');
  iVar5 = -1;
  pcVar2 = param_1;
  do {
   if (iVar5 == 0) break;
   cVar1 = *pcVar2;
   pcVar2 = pcVar2 + 1;
   iVar5 = iVar5 + -1;
  } while (cVar1 != '\0');
  pcVar2 = pcVar2 + -1;
  do {
   if (iVar5 == 0) break;
   cVar1 = *param_4;
   param_4 = param_4 + 1;
   *pcVar2 = cVar1;
   pcVar2 = pcVar2 + 1;
   iVar5 = iVar5 + -1;
  } while (cVar1 != '\0');
  if (param_5 != (char *)0x0) {
   iVar5 = -1;
   pcVar2 = param_1;
   do {
    if (iVar5 == 0) break;
    cVar1 = *pcVar2;
    pcVar2 = pcVar2 + 1;
    iVar5 = iVar5 + -1;
   } while (cVar1 != '\0');
   pcVar3 = "\\";
   pcVar2 = pcVar2 + -1;
   do {
    if (iVar5 == 0) break;
    cVar1 = *pcVar3;
    pcVar3 = pcVar3 + 1;
    *pcVar2 = cVar1;
    pcVar2 = pcVar2 + 1;
    iVar5 = iVar5 + -1;
   } while (cVar1 != '\0');
   iVar5 = -1;
   do {
    if (iVar5 == 0) break;
    cVar1 = *param_1;
    param_1 = param_1 + 1;
    iVar5 = iVar5 + -1;
   } while (cVar1 != '\0');
   pcVar2 = param_1 + -1;
   do {
    if (iVar5 == 0) {
     return;
    }
    cVar1 = *param_5;
    param_5 = param_5 + 1;
    *pcVar2 = cVar1;
    pcVar2 = pcVar2 + 1;
    iVar5 = iVar5 + -1;
   } while (cVar1 != '\0');
  }
 }
 return;
}

/* @@ 0xFFF6B9AB sub_FFF6B9AB | 39B | ghidra | callers(5): sub_FFF64B25, sub_FFF69424, sub_FFF697B6, sub_FFF699BB, sub_FFF6A2BA */
void sub_FFF6B9AB(char param_1)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = &DAT_000022e1;
 for (iVar2 = 0x15; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 if (param_1 == '\0') {
  puVar1 = &DAT_000022cc;
  for (iVar2 = 0x15; iVar2 != 0; iVar2 = iVar2 + -1) {
   *puVar1 = 0;
   puVar1 = puVar1 + 1;
  }
 }
 return;
}

/* @@ 0xFFF6B9D2 sub_FFF6B9D2 | 142B | ghidra | callers(7): sub_FFF3B1A8, sub_FFF66F6B, sub_FFF685EB, sub_FFF69424, sub_FFF69D19 */
void sub_FFF6B9D2(char *param_1,char *param_2)
{
 char cVar1;
 char *pcVar2;
 uint uVar3;
 undefined1 *puVar4;
 int iVar5;
 if (param_1 != (char *)0x0) {
  puVar4 = &DAT_000022cc;
  for (iVar5 = 0x15; iVar5 != 0; iVar5 = iVar5 + -1) {
   *puVar4 = 0;
   puVar4 = puVar4 + 1;
  }
  iVar5 = 0x14;
  pcVar2 = &DAT_000022cc;
  do {
   cVar1 = *param_1;
   if ((cVar1 == '\0') || (cVar1 == '\\')) break;
   *pcVar2 = cVar1;
   param_1 = param_1 + 1;
   iVar5 = iVar5 + -1;
   pcVar2 = pcVar2 + 1;
  } while (iVar5 != 0);
 }
 if (param_2 != (char *)0x0) {
  iVar5 = -1;
  pcVar2 = param_2;
  do {
   if (iVar5 == 0) break;
   cVar1 = *pcVar2;
   pcVar2 = pcVar2 + 1;
   iVar5 = iVar5 + -1;
  } while (cVar1 != '\0');
  uVar3 = sub_FFF5D17C((int)param_2,"WAV",-iVar5 - 2U & 0xff);
  if (uVar3 == 0) {
   uVar3 = 0x14;
  }
  puVar4 = &DAT_000022e1;
  for (iVar5 = 0x15; iVar5 != 0; iVar5 = iVar5 + -1) {
   *puVar4 = 0;
   puVar4 = puVar4 + 1;
  }
  iVar5 = 0;
  pcVar2 = &DAT_000022e1;
  for (; ((iVar5 < (int)uVar3 && (cVar1 = *param_2, cVar1 != '\0')) && (cVar1 != '\\'));
    param_2 = param_2 + 1) {
   *pcVar2 = cVar1;
   iVar5 = iVar5 + 1;
   pcVar2 = pcVar2 + 1;
  }
 }
 return;
}

/* @@ 0xFFF6BA60 sub_FFF6BA60 | 56B | ghidra | callers(2): sub_FFF6BA98, sub_FFF6BAA2 */
undefined4 sub_FFF6BA60(byte *param_1,byte *param_2)
{
 byte bVar1;
 byte bVar2;
 int iVar3;
 iVar3 = 0x14;
 do {
  bVar1 = sub_FFF1AF4C(*param_1);
  bVar2 = sub_FFF1AF4C(*param_2);
  if (bVar1 != bVar2) {
   return 0;
  }
  if (*param_1 == 0) {
   return 1;
  }
  if (*param_2 == 0) {
   return 1;
  }
  param_1 = param_1 + 1;
  param_2 = param_2 + 1;
  iVar3 = iVar3 + -1;
 } while (iVar3 != 0);
 return 1;
}

/* @@ 0xFFF6BA98 sub_FFF6BA98 | 10B | ghidra | callers(4): sub_FFF69424, sub_FFF699BB, sub_FFF6A2BA, sub_FFF6BAA2 */
undefined4 sub_FFF6BA98(byte *param_1)
{
 undefined4 uVar1;
 uVar1 = sub_FFF6BA60(&DAT_000022cc,param_1);
 return uVar1;
}

/* @@ 0xFFF6BAA2 sub_FFF6BAA2 | 87B | ghidra | callers(1): sub_FFF699BB */
undefined4 sub_FFF6BAA2(byte *param_1,char *param_2)
{
 char cVar1;
 int iVar2;
 char *pcVar3;
 uint uVar4;
 byte *pbVar5;
 uint uVar6;
 undefined4 uVar7;
 byte abStack_24 [24];
 iVar2 = sub_FFF6BA98(param_1);
 uVar7 = 0;
 if (iVar2 != 0) {
  iVar2 = -1;
  pcVar3 = param_2;
  do {
   if (iVar2 == 0) break;
   cVar1 = *pcVar3;
   pcVar3 = pcVar3 + 1;
   iVar2 = iVar2 + -1;
  } while (cVar1 != '\0');
  uVar4 = sub_FFF5D17C((int)param_2,"WAV",-iVar2 - 2U & 0xff);
  pbVar5 = abStack_24;
  uVar6 = uVar4;
  do {
   if (uVar6 == 0) break;
   cVar1 = *param_2;
   param_2 = param_2 + 1;
   *pbVar5 = cVar1;
   pbVar5 = pbVar5 + 1;
   uVar6 = uVar6 - 1;
  } while (cVar1 != '\0');
  pbVar5 = abStack_24 + (uVar4 - uVar6);
  for (; uVar6 != 0; uVar6 = uVar6 - 1) {
   *pbVar5 = 0;
   pbVar5 = pbVar5 + 1;
  }
  abStack_24[uVar4] = 0;
  uVar7 = sub_FFF6BA60(&DAT_000022e1,abStack_24);
 }
 return uVar7;
}

/* @@ 0xFFF6BAF9 sub_FFF6BAF9 | 57B | ghidra | callers(2): sub_FFF68E05, sub_FFF6B22F */
void sub_FFF6BAF9(void)
{
 bool bVar1;
 if (DAT_00011c58 == '\0') {
  bVar1 = sub_FFF5CFC9();
  if (bVar1 != 0) {
   sub_FFF5E085((uint)bVar1);
   DAT_00011c58 = '\x1d';
   DAT_0000da6b = 0;
   DAT_00002558 = DAT_00002558 & 0x7f | 0x40;
  }
 }
 return;
}

/* @@ 0xFFF6BB32 sub_FFF6BB32 | 24B | ghidra | callers(0):  */
void sub_FFF6BB32(void)
{
 DAT_00002550 = 0;
 DAT_00002554 = 0;
 DAT_00002558 = DAT_00002558 & 0xbf;
 sub_FFF6BAF9();
 return;
}

/* @@ 0xFFF6BB4A sub_FFF6BB4A | 12B | ghidra | callers(1): sub_FFF34034 */
void sub_FFF6BB4A(undefined4 *param_1,undefined4 *param_2)
{
 *param_1 = DAT_00002550;
 *param_2 = DAT_00002554;
 return;
}

/* @@ 0xFFF6BB56 sub_FFF6BB56 | 71B | ghidra | callers(0):  */
void sub_FFF6BB56(void)
{
 char cVar1;
 undefined1 *puVar2;
 char *pcVar3;
 undefined1 *puVar4;
 char *pcVar5;
 int iVar6;
 uint uVar7;
 puVar2 = &DAT_000022b6;
 for (iVar6 = 0x15; iVar6 != 0; iVar6 = iVar6 + -1) {
  *puVar2 = 0;
  puVar2 = puVar2 + 1;
 }
 iVar6 = (DAT_00002288 & 3) * 0x30;
 puVar4 = &DAT_00001360 + iVar6;
 puVar2 = &DAT_000022b6;
 for (uVar7 = (uint)(byte)(&DAT_00001374)[iVar6]; uVar7 != 0; uVar7 = uVar7 - 1) {
  *puVar2 = *puVar4;
  puVar2 = puVar2 + 1;
  puVar4 = puVar4 + 1;
 }
 sub_FFF6B9D2(&DAT_000022a1,&DAT_000022b6);
 puVar2 = &DAT_00008880;
 for (iVar6 = 0x40; iVar6 != 0; iVar6 = iVar6 + -1) {
  *puVar2 = 0;
  puVar2 = puVar2 + 1;
 }
 pcVar5 = &DAT_0000228d;
 pcVar3 = &DAT_00008880;
 iVar6 = -1;
 do {
  if (iVar6 == 0) break;
  cVar1 = *pcVar5;
  pcVar5 = pcVar5 + 1;
  *pcVar3 = cVar1;
  pcVar3 = pcVar3 + 1;
  iVar6 = iVar6 + -1;
 } while (cVar1 != '\0');
 pcVar3 = &DAT_00008894;
 pcVar5 = &DAT_000022a1;
 iVar6 = -1;
 do {
  if (iVar6 == 0) break;
  cVar1 = *pcVar5;
  pcVar5 = pcVar5 + 1;
  *pcVar3 = cVar1;
  pcVar3 = pcVar3 + 1;
  iVar6 = iVar6 + -1;
 } while (cVar1 != '\0');
 pcVar3 = &DAT_000088a9;
 pcVar5 = &DAT_000022b6;
 iVar6 = -1;
 do {
  if (iVar6 == 0) break;
  cVar1 = *pcVar5;
  pcVar5 = pcVar5 + 1;
  *pcVar3 = cVar1;
  pcVar3 = pcVar3 + 1;
  iVar6 = iVar6 + -1;
 } while (cVar1 != '\0');
 DAT_000088be = (undefined2)DAT_00002110;
 sub_FFF6B945(&DAT_00011c83,0x32,&DAT_00008880,&DAT_00008894,(char *)0x0);
 sub_FFF6BC85();
 DAT_00001aee = DAT_00002288;
 return;
}

/* @@ 0xFFF6BB9D sub_FFF6BB9D | 128B | ghidra | callers(1): sub_FFF69424 */
void sub_FFF6BB9D(char *param_1,char *param_2,char *param_3)
{
 char cVar1;
 undefined1 *puVar2;
 char *pcVar3;
 int iVar4;
 puVar2 = &DAT_00008880;
 for (iVar4 = 0x40; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar2 = 0;
  puVar2 = puVar2 + 1;
 }
 pcVar3 = &DAT_00008880;
 iVar4 = -1;
 do {
  if (iVar4 == 0) break;
  cVar1 = *param_1;
  param_1 = param_1 + 1;
  *pcVar3 = cVar1;
  pcVar3 = pcVar3 + 1;
  iVar4 = iVar4 + -1;
 } while (cVar1 != '\0');
 pcVar3 = &DAT_00008894;
 iVar4 = -1;
 do {
  if (iVar4 == 0) break;
  cVar1 = *param_2;
  param_2 = param_2 + 1;
  *pcVar3 = cVar1;
  pcVar3 = pcVar3 + 1;
  iVar4 = iVar4 + -1;
 } while (cVar1 != '\0');
 pcVar3 = &DAT_000088a9;
 iVar4 = -1;
 do {
  if (iVar4 == 0) break;
  cVar1 = *param_3;
  param_3 = param_3 + 1;
  *pcVar3 = cVar1;
  pcVar3 = pcVar3 + 1;
  iVar4 = iVar4 + -1;
 } while (cVar1 != '\0');
 DAT_000088be = (undefined2)DAT_00002110;
 sub_FFF6B945(&DAT_00011c83,0x32,&DAT_00008880,&DAT_00008894,(char *)0x0);
 sub_FFF6BC85();
 DAT_00001aee = DAT_00002288;
 return;
}

/* @@ 0xFFF6BC1D sub_FFF6BC1D | 20B | ghidra | callers(5): sub_FFF0D799, sub_FFF0D83B, sub_FFF1CC36, sub_FFF29139, sub_FFF69424 */
void sub_FFF6BC1D(void)
{
 if (DAT_0000c0d9 == 0x36) {
  sub_FFF3BF6F();
  sub_FFF6BCC2();
  return;
 }
 return;
}

/* @@ 0xFFF6BC31 sub_FFF6BC31 | 84B | ghidra | callers(1): sub_FFF33A74 */
void sub_FFF6BC31(char *param_1,uint param_2)
{
 uint uVar1;
 char cVar2;
 char *pcVar3;
 char *pcVar4;
 int iVar5;
 uint uVar6;
 uint uVar7;
 uVar1 = param_2 & 0xff;
 pcVar3 = &DAT_00001ad8;
 iVar5 = -1;
 do {
  if (iVar5 == 0) break;
  cVar2 = *pcVar3;
  pcVar3 = pcVar3 + 1;
  iVar5 = iVar5 + -1;
 } while (cVar2 != '\0');
 uVar7 = -iVar5 - 2;
 pcVar3 = param_1;
 for (uVar6 = uVar1; uVar6 != 0; uVar6 = uVar6 - 1) {
  *pcVar3 = '\0';
  pcVar3 = pcVar3 + 1;
 }
 uVar6 = sub_FFF5D17C(0x1ad8,"WAV",uVar7 & 0xff);
 if (uVar6 != 0) {
  uVar7 = uVar6;
 }
 uVar7 = uVar7 & 0xff;
 uVar1 = (uVar7 < uVar1) * uVar7 + (uVar7 >= uVar1) * uVar1 & 0xff;
 pcVar4 = &DAT_00001ad8;
 pcVar3 = param_1;
 uVar7 = uVar1;
 do {
  if (uVar7 == 0) break;
  cVar2 = *pcVar4;
  pcVar4 = pcVar4 + 1;
  *pcVar3 = cVar2;
  pcVar3 = pcVar3 + 1;
  uVar7 = uVar7 - 1;
 } while (cVar2 != '\0');
 pcVar3 = param_1 + (uVar1 - uVar7);
 for (; uVar7 != 0; uVar7 = uVar7 - 1) {
  *pcVar3 = '\0';
  pcVar3 = pcVar3 + 1;
 }
 return;
}

/* @@ 0xFFF6BC85 sub_FFF6BC85 | 61B | ghidra | callers(1): sub_FFF6BB9D */
void sub_FFF6BC85(void)
{
 undefined2 uVar1;
 undefined2 uVar2;
 uint in_stack_fffffff4;
 uVar1 = sub_FFF6B630();
 sub_FFF6B9D2(&DAT_00008894,&DAT_000088a9);
 uVar2 = sub_FFF6B488();
 sub_FFF5EB40(uVar2,uVar1);
 sub_FFF65FF8(&DAT_00011c83,uVar1,1,0,in_stack_fffffff4 & 0xffffff,0);
 return;
}

/* @@ 0xFFF6BCC2 sub_FFF6BCC2 | 4B | ghidra | callers(3): sub_FFF69C7D, sub_FFF6B1BC, sub_FFF6BC1D */
void sub_FFF6BCC2(void)
{
 sub_FFF661B5();
 return;
}

/* @@ 0xFFF6BCC6 sub_FFF6BCC6 | 4B | ghidra | callers(1): sub_FFF1FCB0 */
void sub_FFF6BCC6(void)
{
 sub_FFF660DD();
 return;
}

/* @@ 0xFFF6BCCA sub_FFF6BCCA | 4B | ghidra | callers(2): sub_FFF1FCB0, sub_FFF69424 */
void sub_FFF6BCCA(void)
{
 sub_FFF660C9();
 return;
}

/* @@ 0xFFF6BCCE sub_FFF6BCCE | 30B | ghidra | callers(2): sub_FFF6BCEC, sub_FFF6BD3E */
int sub_FFF6BCCE(void)
{
 return *(int *)(&DAT_fff87968 +
        (uint)(byte)((3 < DAT_0000c3e4) * '\x03' + (3 >= DAT_0000c3e4) * DAT_0000c3e4) * 4)
    * 1000;
}

/* @@ 0xFFF6BCEC sub_FFF6BCEC | 82B | ghidra | callers(1): sub_FFF1FC8A */
void sub_FFF6BCEC(void)
{
 int iVar1;
 uint local_8;
 undefined4 uStack_4;
 if ((DAT_00011ad8 & 0x80) != 0) {
  sub_FFF67817(&uStack_4,(int *)&local_8);
  local_8 = local_8 >> 4;
  if (((DAT_00001ab9 == '\x01') && (local_8 < 1000)) && (DAT_00001aee != 0)) {
   iVar1 = sub_FFF6BCCE();
   sub_FFF660F7(0,-iVar1);
   return;
  }
  iVar1 = sub_FFF6BCCE();
  sub_FFF66158(-iVar1);
 }
 return;
}

/* @@ 0xFFF6BD3E sub_FFF6BD3E | 17B | ghidra | callers(1): sub_FFF1FD08 */
void sub_FFF6BD3E(void)
{
 int iVar1;
 if ((DAT_00011ad8 & 0x80) == 0) {
  return;
 }
 iVar1 = sub_FFF6BCCE();
 sub_FFF66158(iVar1);
 return;
}

/* @@ 0xFFF6BD4F sub_FFF6BD4F | 10B | ghidra | callers(1): sub_FFF6BD78 */
void sub_FFF6BD4F(void)
{
 sub_FFF66158(-0x7fffffff);
 return;
}

/* @@ 0xFFF6BD59 sub_FFF6BD59 | 31B | ghidra | callers(1): sub_FFF1FD2E */
void sub_FFF6BD59(void)
{
 if (((DAT_00011ad8 & 0x80) != 0) && ((DAT_00011ad8 & 0x40) == 0)) {
  sub_FFF660F7(1,0);
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
 }
 return;
}

/* @@ 0xFFF6BD78 sub_FFF6BD78 | 43B | ghidra | callers(1): sub_FFF1FC64 */
void sub_FFF6BD78(void)
{
 if ((DAT_00011ad8 & 0x80) == 0) {
  return;
 }
 if (DAT_00001aee == 0) {
  sub_FFF6BD4F();
 }
 else {
  sub_FFF660F7(0,0);
 }
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 return;
}

/* @@ 0xFFF6BDA3 sub_FFF6BDA3 | 75B | ghidra | callers(1): sub_FFF0FDFC */
void sub_FFF6BDA3(char param_1,uint param_2)
{
 int iVar1;
 int iStack_10;
 uint local_c;
 if (((DAT_00011ad8 & 0x80) != 0) && ((DAT_00011ad8 & 0x40) == 0)) {
  sub_FFF67817(&local_c,&iStack_10);
  iVar1 = (local_c / 0x140) * (param_2 & 0xff);
  if (param_1 == '\0') {
   iVar1 = -iVar1;
  }
  if ((iVar1 == 0) && (iVar1 = -1, param_1 != '\0')) {
   iVar1 = 1;
  }
  sub_FFF66158(iVar1);
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
 }
 return;
}

/* @@ 0xFFF6BDEE sub_FFF6BDEE | 17B | ghidra | callers(0):  */
undefined4 sub_FFF6BDEE(char param_1)
{
 undefined4 uVar1;
 uVar1 = 1;
 if ((param_1 == 'x') || (param_1 == 'y')) {
  uVar1 = 0;
 }
 return uVar1;
}

/* @@ 0xFFF6BDFF sub_FFF6BDFF | 9B | ghidra | callers(1): sub_FFF33A74 */
undefined2 sub_FFF6BDFF(void)
{
 return DAT_000088be;
}

/* @@ 0xFFF6BE08 sub_FFF6BE08 | 50B | ghidra | callers(2): sub_FFF6A016, sub_FFF6A2BA | strings: C:\IC-7100\VoiceTx\voicetx1.wav */
void sub_FFF6BE08(void)
{
 char *pcVar1;
 if (DAT_0000c0d9 == 0x38) {
  pcVar1 = "C:\\IC-7100\\VoiceTx\\voicetx1.wav" + (uint)DAT_00011c46 * 0x20;
 }
 else {
  pcVar1 = "C:\\IC-7100\\Reply\\reply.wav";
 }
 sub_FFF662B7(pcVar1,&DAT_00002118);
 return;
}

/* @@ 0xFFF6BE3A sub_FFF6BE3A | 44B | ghidra | callers(2): sub_FFF3B1BC, sub_FFF6B12D */
void sub_FFF6BE3A(char param_1)
{
 undefined1 *puVar1;
 int iVar2;
 DAT_00011c58 = 0x21;
 if (param_1 == '\x02') {
  sub_FFF3C0ED(0x38);
 }
 puVar1 = &DAT_00002118;
 for (iVar2 = 0x90; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 DAT_00011cb6 = 0;
 return;
}

/* @@ 0xFFF6BE69 sub_FFF6BE69 | 42B | ghidra | callers(1): sub_FFF39180 */
undefined4 sub_FFF6BE69(void)
{
 undefined4 uVar1;
 undefined1 *puVar2;
 int iVar3;
 uVar1 = 0;
 if (DAT_00011c58 == '\0') {
  DAT_00011c58 = '#';
  puVar2 = &DAT_00002118;
  for (iVar3 = 0x90; iVar3 != 0; iVar3 = iVar3 + -1) {
   *puVar2 = 0;
   puVar2 = puVar2 + 1;
  }
  DAT_00011cb6 = 0;
  uVar1 = 1;
 }
 return uVar1;
}

/* @@ 0xFFF6BE93 sub_FFF6BE93 | 23B | ghidra | callers(3): sub_FFF1FD72, sub_FFF1FDF3, sub_FFF33C9F */
undefined4 sub_FFF6BE93(void)
{
 undefined4 uVar1;
 uVar1 = 0;
 if ((DAT_00002118 != '\0') && (uVar1 = 2, DAT_00002119 != '\0')) {
  uVar1 = 1;
 }
 return uVar1;
}

