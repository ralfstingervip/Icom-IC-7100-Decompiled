/* @@ 0xFFF04789 sub_FFF04789 | 58B | ghidra | callers(2): sub_FFF03691, sub_FFF28ED0 */
void sub_FFF04789(void)
{
 byte bVar1;
 byte bVar2;
 bool bVar3;
 bool bVar4;
 undefined1 uVar5;
 ushort uVar6;
 char cVar17;
 char cVar18;
 byte *pbVar7;
 undefined1 *puVar8;
 undefined1 *puVar9;
 ushort uVar14;
 undefined1 *puVar10;
 undefined2 uVar15;
 undefined *puVar11;
 uint uVar12;
 char *pcVar13;
 ushort uVar16;
 undefined1 *puVar19;
 byte bVar20;
 ushort *puVar21;
 uint uVar22;
 undefined2 *puVar23;
 int iVar24;
 byte *pbVar25;
 undefined1 auStack_9c [128];
 uint in_stack_fffffff0;
 bVar1 = DAT_0000d5bc;
 uVar5 = DAT_00008d87;
 uVar16 = DAT_00002c24;
 bVar20 = DAT_00002c17;
 if ((DAT_00002c18 != '\0') && (DAT_00002c1a <= DAT_000036ee)) {
  DAT_00002c18 = '\0';
 }
 if ((DAT_00002c16 == '\0') || (DAT_00002c18 != '\0')) {
  return;
 }
 uVar12 = (uint)DAT_00002c17;
 bVar2 = DAT_00002c21;
 uVar6 = DAT_00002c22;
 uVar14 = _DAT_00002c20;
          /* WARNING (jumptable): Sanity check requires truncation of jumptable */
          /* WARNING: Could not find normalized switch variable to match jumptable */
 switch(DAT_00002c16) {
 default:
  sub_FFF047FC('\x01');
  return;
 case '\x02':
  if (uVar12 == 0) {
   sub_FFF047D4();
   return;
  }
  DAT_0000d455 = sub_FFF03CE4();
  DAT_0000d457 = sub_FFF03CEC();
  sub_FFF047FC('\x01');
  return;
 case '\x05':
  uVar22 = DAT_00002c14 - 6 & 0xffff;
  cVar18 = '\0';
  pcVar13 = (&PTR_DAT_fff7d2f0)[uVar22];
  if (uVar12 == 0) {
   *pcVar13 = '\0';
   sub_FFF047D4();
  }
  else if (uVar12 == 1) {
   if ((&LAB_fff9741f)[uVar22] == '\x01') {
    uVar12 = (uint)DAT_0000d45a + (uint)DAT_0000d45b;
   }
   else if ((&LAB_fff9741f)[uVar22] == '\x02') {
    uVar12 = (uint)DAT_0000d45b;
   }
   else {
    uVar12 = (uint)DAT_0000d459;
   }
   uVar22 = (uint)DAT_0000d457;
   uVar16 = sub_FFF03CEC();
   if ((uint)uVar16 < (uVar22 + (uVar12 * 0x27f6) / 0xce4 & 0xffff)) {
    if (*pcVar13 == -1) {
     cVar18 = '\x02';
    }
    else {
     cVar17 = *pcVar13 + '\x01';
     *pcVar13 = cVar17;
     if (DAT_00002c14 == 9) {
      sub_FFF04A1C(cVar17);
     }
     DAT_00002c1a = 0x14;
     sub_FFF047E9();
     DAT_0000d5ab = DAT_0000d5ab | 0x30;
    }
   }
   else {
    cVar18 = '\x01';
   }
  }
  if (cVar18 != '\0') {
   sub_FFF047FC(cVar18);
  }
  return;
 case '\a':
  if (uVar12 == 1) {
   bVar2 = bVar2 | DAT_00008d88;
   _DAT_00002c21 = CONCAT12(bVar2,DAT_00002c22);
   if ((bVar2 == 0) || (DAT_00008d88 != 0)) {
    if (DAT_00002c2e < 299) {
     sub_FFF047E9();
     DAT_00002c2e = DAT_00002c2e + 1;
     return;
    }
   }
   else if (DAT_00008d89 == '\0') {
    _DAT_00002c20 = CONCAT13(1,_DAT_00002c21);
    goto LAB_fff03ed7;
   }
   _DAT_00002c20 = CONCAT13(2,_DAT_00002c21);
  }
  else {
   if (uVar12 == 2) {
    puVar10 = (undefined1 *)sub_FFF038F8(DAT_00002c14);
    *puVar10 = uVar5;
    DAT_00008d85 = 1;
    sub_FFF047FC(DAT_00002c20);
    return;
   }
   DAT_00002c2e = 0;
   _DAT_00002c21 = (uint3)DAT_00002c22;
   DAT_000088f8 = 1;
  }
LAB_fff03ed7:
  sub_FFF047D4();
  return;
 case '\t':
  puVar23 = (undefined2 *)sub_FFF03915(DAT_00002c14);
  pbVar25 = (byte *)sub_FFF038F8(DAT_00002c14);
  uVar15 = sub_FFF356AF();
  *puVar23 = uVar15;
  *pbVar25 = DAT_0000d5bc;
  sub_FFF047FC('\x01');
  return;
 case '\n':
  cVar18 = '\x02';
  if (DAT_00002c14 == 0x1a) {
   bVar20 = DAT_0000d46b;
  }
  else if (DAT_00002c14 == 0x22) {
   bVar20 = DAT_0000d46c;
  }
  else {
   bVar20 = DAT_0000d46d;
  }
  if (bVar20 < DAT_0000d5bc) {
   pbVar25 = (byte *)sub_FFF038F8(DAT_00002c14);
   *pbVar25 = bVar1;
   cVar18 = '\x01';
  }
  sub_FFF047FC(cVar18);
  return;
 case '\v':
  cVar18 = '\x02';
  puVar21 = (ushort *)sub_FFF03915(DAT_00002c14);
  pbVar25 = (byte *)sub_FFF038F8(DAT_00002c14);
  uVar16 = sub_FFF356AF();
  uVar12 = (uint)uVar16;
  if ((((DAT_00002c14 == 0x1c) || (DAT_00002c14 == 0x24)) || (DAT_00002c14 == 0x2c)) ||
   ((DAT_00002c14 == 0x3c || (DAT_00002c14 == 0x46)))) {
   uVar12 = (uVar12 * 0x13) / 0x14;
  }
  uVar14 = DAT_00002c14 - 1;
  if (((uVar14 == 0x1a) || (uVar14 == 0x22)) || (uVar14 == 0x2a)) {
   uVar14 = DAT_00002c14 - 2;
  }
  pbVar7 = (byte *)sub_FFF038F8(uVar14);
  if (((uint)puVar21[-1] < (uVar12 & 0xffff)) && (*pbVar7 < DAT_0000d5bc)) {
   *puVar21 = uVar16;
   *pbVar25 = DAT_0000d5bc;
   if (((DAT_00002c14 == 0x1c) ||
     ((((DAT_00002c14 == 0x24 || (DAT_00002c14 == 0x2c)) || (DAT_00002c14 == 0x3c)) ||
     (DAT_00002c14 == 0x46)))) &&
    (puVar21 = (ushort *)sub_FFF03932(DAT_00002c14), puVar21 != (ushort *)0x0)) {
    *puVar21 = uVar16;
    uVar16 = sub_FFF356B7();
    puVar21[1] = uVar16;
   }
   cVar18 = '\x01';
  }
  sub_FFF047FC(cVar18);
  return;
 case '\f':
  sub_FFF047FC('\x01');
  return;
 case '\r':
  sub_FFF047FC('\x01');
  return;
 case '\x0e':
  if (DAT_00002c14 == 0x12) {
   DAT_0000d469 = sub_FFF356AF();
  }
  sub_FFF047FC('\x01');
  return;
 case '\x0f':
  if (uVar12 != 0) {
   if (uVar12 == 1) {
    uVar15 = sub_FFF356A7();
    _DAT_00002c20 = CONCAT22(uVar15,DAT_00002c22);
   }
   else if (uVar12 == 2) {
    uVar15 = sub_FFF356A7();
    _DAT_00002c20 = CONCAT22(_DAT_00002c20,uVar15);
   }
   else {
    if (uVar12 != 3) {
     if (uVar12 != 4) {
      return;
     }
     cVar18 = '\x02';
     if (((uint)_DAT_00002c20 < (_DAT_00002c20 & 0xffff)) &&
      ((_DAT_00002c20 & 0xffff) < (uint)DAT_00002c24)) {
      bVar20 = (&DAT_fff873df)[(uint)DAT_0000d5e8 * 0x10];
      iVar24 = (uint)bVar20 * 4;
      *(ushort *)(&DAT_0000d4b9 + iVar24) = _DAT_00002c20 + 0x5d;
      *(ushort *)(&DAT_0000d4bb + iVar24) = uVar16;
      cVar18 = '\x01';
      (&DAT_0000d4c9)[bVar20] = uVar6;
     }
     sub_FFF047FC(cVar18);
     return;
    }
    DAT_00002c24 = sub_FFF356A7();
   }
  }
  sub_FFF047D4();
  return;
 case '\x10':
  puVar10 = auStack_9c + 0x8c;
  puVar19 = auStack_9c + 0x8c;
  puVar8 = auStack_9c + 0x8c;
  puVar9 = auStack_9c + 0x8c;
  iVar24 = uVar12 * 3;
  if (DAT_00002c14 == 0x32) {
   puVar11 = &DAT_fff970ee + iVar24;
   for (iVar24 = 3; iVar24 != 0; iVar24 = iVar24 + -1) {
    *puVar10 = *puVar11;
    puVar10 = puVar10 + 1;
    puVar11 = puVar11 + 1;
   }
   uVar16 = DAT_0000d4c9;
  }
  else if (DAT_00002c14 == 0x33) {
   puVar10 = (undefined1 *)((int)&PTR_DAT_fff97100 + iVar24);
   for (iVar24 = 3; iVar24 != 0; iVar24 = iVar24 + -1) {
    *puVar19 = *puVar10;
    puVar19 = puVar19 + 1;
    puVar10 = puVar10 + 1;
   }
   uVar16 = DAT_0000d4cb;
  }
  else if (DAT_00002c14 == 0x3e) {
   puVar10 = &LAB_fff97112 + iVar24;
   for (iVar24 = 3; iVar24 != 0; iVar24 = iVar24 + -1) {
    *puVar8 = *puVar10;
    puVar8 = puVar8 + 1;
    puVar10 = puVar10 + 1;
   }
   uVar16 = DAT_0000d4cd;
  }
  else {
   puVar11 = &DAT_fff97124 + iVar24;
   for (iVar24 = 3; iVar24 != 0; iVar24 = iVar24 + -1) {
    *puVar9 = *puVar11;
    puVar9 = puVar9 + 1;
    puVar11 = puVar11 + 1;
   }
   uVar16 = DAT_0000d4cf;
  }
  bVar3 = true;
  if (uVar12 == 0) {
   _DAT_00002c20 = _DAT_00002c20 & 0xffffff;
   puVar19 = &DAT_0000d4d1;
   puVar10 = &DAT_00002c21;
   for (iVar24 = 0xc; iVar24 != 0; iVar24 = iVar24 + -1) {
    *puVar10 = *puVar19;
    puVar10 = puVar10 + 1;
    puVar19 = puVar19 + 1;
   }
  }
  if ((in_stack_fffffff0 & 0x80000000) != 0) {
   if (DAT_000088fa == -1) {
    _DAT_00002c20 = CONCAT13(1,_DAT_00002c21);
   }
   else {
    DAT_000088fa = DAT_000088fa + '\x01';
   }
  }
  if ((in_stack_fffffff0 & 0x40000000) != 0) {
   uVar14 = sub_FFF356A7();
   if (uVar14 < uVar16) {
    if (DAT_000088fa == -1) {
     _DAT_00002c20 = CONCAT13(1,_DAT_00002c21);
    }
    else {
     DAT_000088fa = DAT_000088fa + '\x01';
     sub_FFF047E9();
     bVar3 = false;
    }
   }
   else {
    (&DAT_00002c21)[(in_stack_fffffff0 >> 0x10 & 0xff) * 3 + (in_stack_fffffff0 >> 0xe & 3)] =
      DAT_000088fa;
   }
  }
  if (bVar3) {
   if (((in_stack_fffffff0 & 0x20000000) != 0) &&
    ((DAT_00002c20 != '\0' || ((in_stack_fffffff0 & 0x10000000) != 0)))) {
    cVar18 = '\x02';
    if (DAT_00002c20 == '\0') {
     puVar19 = &DAT_00002c21;
     puVar10 = &DAT_0000d4d1;
     for (iVar24 = 0xc; iVar24 != 0; iVar24 = iVar24 + -1) {
      *puVar10 = *puVar19;
      puVar10 = puVar10 + 1;
      puVar19 = puVar19 + 1;
     }
     cVar18 = '\x01';
    }
    sub_FFF047FC(cVar18);
    return;
   }
   sub_FFF047D4();
  }
  return;
 case '\x11':
  if (uVar12 != 0) {
   if (uVar12 != 1) {
    if (uVar12 != 2) {
     return;
    }
    uVar12 = (uint)(byte)(&DAT_fff873de)[(uint)DAT_0000d5e8 * 0x10];
    cVar18 = '\x02';
    if ((uint)(&DAT_0000d4e1)[uVar12 * 4] < (_DAT_00002c20 & 0xffff)) {
     (&DAT_0000d4e3)[uVar12 * 4] = _DAT_00002c20;
     (&DAT_0000d4e5)[uVar12 * 4] = uVar6;
     cVar18 = '\x01';
    }
    sub_FFF047FC(cVar18);
    return;
   }
   uVar15 = sub_FFF356AF();
   _DAT_00002c20 = uVar15;
   uVar15 = sub_FFF356B7();
   _DAT_00002c20 = CONCAT22(_DAT_00002c20,uVar15);
  }
  sub_FFF047D4();
  return;
 case '\x13':
  sub_FFF047FC('\x01');
  return;
 case '\x14':
  if (uVar12 == 0) {
   sub_FFF047D4();
   return;
  }
  cVar18 = '\x02';
  if ((DAT_0000d5f2 & 0xf) == 9) {
   uVar16 = sub_FFF3569F();
  }
  else {
   uVar16 = sub_FFF35692();
  }
  uVar12 = (uint)DAT_00002c14;
  if ((uVar12 < 0x58) || (0x59 < uVar12)) {
   if ((uVar12 < 0x62) || (99 < uVar12)) {
    if ((uVar12 < 0x68) || (0x69 < uVar12)) {
     uVar12 = uVar12 - 0x6a;
     puVar11 = &DAT_0000d533;
     goto LAB_fff0432c;
    }
    uVar12 = uVar12 - 0x67;
    puVar23 = &DAT_0000d52d;
   }
   else {
    uVar12 = uVar12 - 0x61;
    puVar23 = &DAT_0000d527;
   }
   uVar12 = uVar12 & 0xff;
   puVar21 = puVar23 + uVar12;
  }
  else {
   uVar12 = uVar12 - 0x57;
   puVar11 = &DAT_0000d521;
LAB_fff0432c:
   uVar12 = uVar12 & 0xff;
   puVar21 = (ushort *)(puVar11 + uVar12 * 2);
  }
  if (((uVar12 == 0) && (uVar16 < 0x9b)) || ((uVar12 != 0 && (puVar21[-1] < uVar16)))) {
   *puVar21 = uVar16;
   cVar18 = '\x01';
  }
  sub_FFF047FC(cVar18);
  return;
 case '\x15':
  bVar3 = false;
  bVar4 = false;
  if (uVar12 == 0) {
   DAT_00002c29 = 0;
   puVar11 = sub_FFF04359(0);
   DAT_00002c20 = *puVar11;
   puVar11 = sub_FFF04359(1);
   _DAT_00002c20 = (uint)CONCAT11(DAT_00002c20,*puVar11) << 0x10;
LAB_fff0444c:
   uVar12 = (uint)DAT_00002c29;
   DAT_00002c17 = bVar20 + 1;
   uVar22 = (uint)(byte)(&DAT_00002c20)[uVar12 & 1];
   iVar24 = uVar22 - 0x10;
   if (uVar12 < 2) {
    iVar24 = uVar22 - 0x40;
   }
   bVar20 = (-1 < iVar24) * (char)iVar24;
   if (uVar12 < 2) {
    uVar22 = uVar22 + 0x40;
   }
   else {
    uVar22 = uVar22 + 0x10;
   }
   _DAT_00002c20 = CONCAT21(_DAT_00002c20,(0xff >= uVar22) * (char)uVar22 - (0xff < uVar22));
   DAT_00002c26 = 0;
   DAT_00002c28 = '\0';
   DAT_00002c1a = 100;
   (&DAT_00002c20)[uVar12 & 1] = bVar20;
   _DAT_00002c20 = CONCAT31(_DAT_00002c20,bVar20);
  }
  else {
   pbVar25 = (byte *)(&DAT_00002c20 + (DAT_00002c29 & 1));
   bVar1 = *pbVar25;
   uVar16 = sub_FFF35692();
   if (DAT_00002c26 < uVar16) {
    _DAT_00002c20 = CONCAT31(_DAT_00002c20,bVar1);
    DAT_00002c28 = '\0';
    DAT_00002c26 = uVar16;
   }
   else if ((uVar16 < DAT_00002c26) && (DAT_00002c28 == '\0')) {
    DAT_00002c24 = CONCAT11(bVar1,(undefined1)DAT_00002c24);
    DAT_00002c28 = '\x01';
   }
   uVar12 = (uint)DAT_00002c22._0_1_;
   if (bVar1 < uVar12) {
    uVar22 = bVar1 + 1;
    *pbVar25 = (uVar22 < uVar12) * (char)uVar22 + (uVar22 >= uVar12) * DAT_00002c22._0_1_;
    DAT_00002c1a = 10;
    bVar3 = true;
   }
   else {
    if (DAT_00002c28 == '\0') {
     DAT_00002c24 = CONCAT11(bVar1,(undefined1)DAT_00002c24);
    }
    *pbVar25 = (byte)((_DAT_00002c20 & 0xff) + (uint)DAT_00002c24._0_1_ >> 1);
    if (DAT_00002c29 != 3) {
     DAT_00002c29 = DAT_00002c29 + 1;
     goto LAB_fff0444c;
    }
    bVar4 = true;
   }
   if (!bVar3) goto LAB_fff044b3;
  }
  uVar5 = DAT_00002c20;
  puVar11 = sub_FFF04359(0);
  *puVar11 = uVar5;
  uVar5 = DAT_00002c21;
  puVar11 = sub_FFF04359(1);
  *puVar11 = uVar5;
  DAT_0000d5ab = DAT_0000d5ab | 0x90;
  sub_FFF047E9();
LAB_fff044b3:
  if (bVar4) {
   cVar18 = '\x02';
   if ((DAT_00002c14 < 0x5a) || (0x5f < DAT_00002c14)) {
    iVar24 = 2;
   }
   else {
    iVar24 = 1;
   }
   if (*(ushort *)(&DAT_0000d521 + iVar24 * 6) < DAT_00002c26) {
    uVar5 = DAT_00002c20;
    puVar11 = sub_FFF04359(0);
    *puVar11 = uVar5;
    uVar5 = DAT_00002c21;
    puVar11 = sub_FFF04359(1);
    *puVar11 = uVar5;
    cVar18 = '\x01';
   }
   sub_FFF047FC(cVar18);
  }
  return;
 case '\x16':
  sub_FFF047FC('\x01');
  return;
 case '\x17':
  pbVar25 = (byte *)sub_FFF038F8(DAT_00002c14);
  *pbVar25 = bVar2;
  sub_FFF197E9();
  sub_FFF047FC('\x01');
  return;
 case '\x18':
  bVar3 = false;
  bVar4 = false;
  if (uVar12 == 0) {
   uVar12 = 0;
   _DAT_00002c20 = (uint)CONCAT11(DAT_0000d53f,DAT_0000d540) << 0x10;
   DAT_00002c29 = 0;
LAB_fff045b0:
   uVar22 = (uint)(byte)(&DAT_00002c20)[uVar12 & 1];
   DAT_00002c17 = bVar20 + 1;
   iVar24 = uVar22 - 0x10;
   if ((uVar12 & 0xff) < 2) {
    iVar24 = 0;
   }
   bVar20 = (-1 < iVar24) * (char)iVar24;
   uVar22 = uVar22 + 0x10;
   if ((uVar12 & 0xff) < 2) {
    uVar22 = 0xff;
   }
   _DAT_00002c20 = CONCAT21(_DAT_00002c20,(0xff >= uVar22) * (char)uVar22 - (0xff < uVar22));
   DAT_00002c26 = 0;
   DAT_00002c28 = '\0';
   DAT_00002c1a = 100;
   (&DAT_00002c20)[uVar12 & 1] = bVar20;
   _DAT_00002c20 = CONCAT31(_DAT_00002c20,bVar20);
  }
  else {
   pbVar25 = (byte *)(&DAT_00002c20 + (DAT_00002c29 & 1));
   bVar1 = *pbVar25;
   uVar16 = sub_FFF35692();
   if (DAT_00002c26 < uVar16) {
    _DAT_00002c20 = CONCAT31(_DAT_00002c20,bVar1);
    DAT_00002c28 = '\0';
    DAT_00002c26 = uVar16;
   }
   else if ((uVar16 < DAT_00002c26) && (DAT_00002c28 == '\0')) {
    DAT_00002c24 = CONCAT11(bVar1,(undefined1)DAT_00002c24);
    DAT_00002c28 = '\x01';
   }
   uVar12 = (uint)DAT_00002c22._0_1_;
   if (bVar1 < uVar12) {
    uVar22 = bVar1 + 1;
    *pbVar25 = (uVar22 < uVar12) * (char)uVar22 + (uVar22 >= uVar12) * DAT_00002c22._0_1_;
    DAT_00002c1a = 10;
    bVar3 = true;
   }
   else {
    if (DAT_00002c28 == '\0') {
     DAT_00002c24 = CONCAT11(bVar1,(undefined1)DAT_00002c24);
    }
    uVar12 = (uint)DAT_00002c29;
    *pbVar25 = (byte)((_DAT_00002c20 & 0xff) + (uint)DAT_00002c24._0_1_ >> 1);
    if (uVar12 != 3) {
     uVar12 = uVar12 + 1;
     DAT_00002c29 = (byte)uVar12;
     goto LAB_fff045b0;
    }
    bVar4 = true;
   }
   if (!bVar3) goto LAB_fff0460e;
  }
  DAT_0000d53f = DAT_00002c20;
  DAT_0000d540 = DAT_00002c21;
  DAT_0000d5ab = DAT_0000d5ab | 0x30;
  sub_FFF047E9();
LAB_fff0460e:
  if (bVar4) {
   cVar18 = '\x02';
   if (DAT_0000d527 < DAT_00002c26) {
    DAT_0000d53f = DAT_00002c20;
    DAT_0000d540 = DAT_00002c21;
    cVar18 = '\x01';
   }
   sub_FFF047FC(cVar18);
  }
  return;
 case '\x1a':
  break;
 case '\x1c':
  pcVar13 = (char *)sub_FFF038F8(DAT_00002c14);
  if (uVar12 == 0) {
   *pcVar13 = '\0';
   DAT_0000d5ab = DAT_0000d5ab | 0x50;
   sub_FFF047D4();
   return;
  }
  iVar24 = 0x3ef;
  if (DAT_00002c14 == 0x13) {
   iVar24 = 0x3e3;
  }
  uVar16 = sub_FFF356AF();
  if ((uint)uVar16 < ((uint)DAT_0000d469 * iVar24) / 1000) {
   if (*pcVar13 != -1) {
    *pcVar13 = *pcVar13 + '\x01';
    DAT_00002c1a = 10;
    sub_FFF047E9();
    DAT_0000d5ab = DAT_0000d5ab | 0x50;
    return;
   }
   cVar18 = '\x02';
  }
  else {
   cVar18 = '\x01';
  }
  sub_FFF047FC(cVar18);
  return;
 case '\x1e':
  if (uVar12 != 0) {
   if (uVar12 != 1) {
    uVar16 = sub_FFF356AF();
    if (uVar16 < uVar14) {
     cVar18 = '\x01';
    }
    else {
     cVar18 = '\x02';
    }
    sub_FFF047FC(cVar18);
    return;
   }
   uVar15 = sub_FFF356AF();
   _DAT_00002c20 = CONCAT22(uVar15,DAT_00002c22);
  }
  sub_FFF047D4();
  return;
 case ' ':
  if (uVar12 != 0) {
   if (uVar12 == 1) {
    uVar15 = sub_FFF356AF();
    _DAT_00002c20 = uVar15;
    uVar15 = sub_FFF356B7();
    _DAT_00002c20 = CONCAT22(_DAT_00002c20,uVar15);
   }
   else {
    if (uVar12 != 2) {
     if (uVar12 == 3) {
      cVar18 = '\x02';
      if (((uint)DAT_0000d4e1 < (_DAT_00002c20 & 0xffff)) && (DAT_0000d4e9 < DAT_00002c26)) {
       DAT_0000d4e3 = _DAT_00002c20;
       DAT_0000d4e5 = DAT_00002c22;
       DAT_0000d4eb = DAT_00002c24;
       DAT_0000d4ed = DAT_00002c26;
       cVar18 = '\x01';
      }
      sub_FFF047FC(cVar18);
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
 pcVar13 = (char *)sub_FFF038F8(DAT_00002c14);
 bVar3 = false;
 if (uVar12 == 0) {
  DAT_00002c17 = bVar20 + 1;
  *pcVar13 = '\0';
  _DAT_00002c20 = 0xffff;
  DAT_00002c24 = DAT_00002c24 & 0xff;
 }
 else {
  uVar16 = sub_FFF35692();
  cVar18 = *pcVar13;
  if (uVar16 < DAT_00002c22) {
   _DAT_00002c20 = CONCAT13(cVar18,_DAT_00002c21);
   _DAT_00002c20 = CONCAT22(_DAT_00002c20,uVar16);
   DAT_00002c24 = DAT_00002c24 & 0xff;
LAB_fff0470d:
   cVar18 = *pcVar13;
  }
  else if ((DAT_00002c22 < uVar16) && (DAT_00002c24._0_1_ == '\0')) {
   _DAT_00002c21 = CONCAT12(cVar18,DAT_00002c22);
   DAT_00002c24 = CONCAT11(1,(undefined1)DAT_00002c24);
   goto LAB_fff0470d;
  }
  if (cVar18 == -1) {
   if (DAT_00002c24._0_1_ == '\0') {
    _DAT_00002c21 = CONCAT12(0xff,DAT_00002c22);
   }
   bVar3 = true;
   goto LAB_fff04733;
  }
  *pcVar13 = cVar18 + '\x01';
 }
 DAT_00002c1a = 100;
 sub_FFF047E9();
 DAT_0000d5ab = DAT_0000d5ab | 0x30;
LAB_fff04733:
 if (bVar3) {
  *pcVar13 = (char)((_DAT_00002c20 >> 0x18) + (_DAT_00002c20 >> 0x10 & 0xff) >> 1);
  sub_FFF047FC('\x01');
 }
 return;
}

/* @@ 0xFFF047C3 sub_FFF047C3 | 17B | ghidra | callers(2): sub_FFF03691, sub_FFF03794 */
void sub_FFF047C3(undefined1 param_1,undefined1 param_2)
{
 DAT_00002c17 = 0;
 DAT_00002c1d = 0;
 DAT_00002c16 = param_1;
 DAT_00002c18 = param_2;
 return;
}

/* @@ 0xFFF047D4 sub_FFF047D4 | 21B | ghidra | callers(10): sub_FFF03CF4, sub_FFF03D18, sub_FFF03E32, sub_FFF04002, sub_FFF04093 */
void sub_FFF047D4(void)
{
 DAT_00002c17 = DAT_00002c17 + '\x01';
 sub_FFF04829((uint)(byte)(DAT_00002c1c + DAT_00002c17));
 DAT_00002c18 = 1;
 DAT_000036ee = 0;
 return;
}

/* @@ 0xFFF047E9 sub_FFF047E9 | 19B | ghidra | callers(8): sub_FFF039D9, sub_FFF03D18, sub_FFF03E32, sub_FFF04093, sub_FFF0439E */
void sub_FFF047E9(void)
{
 DAT_00002c18 = 1;
 DAT_000036ee = 0;
 return;
}

/* @@ 0xFFF047FC sub_FFF047FC | 53B | ghidra | callers(23): sub_FFF03CDF, sub_FFF03CF4, sub_FFF03D18, sub_FFF03DED, sub_FFF03E0F */
void sub_FFF047FC(char param_1)
{
 DAT_00002c16 = 0;
 DAT_00002c1d = param_1;
 if (param_1 == '\x01') {
  sub_FFF03979();
  return;
 }
 sub_FFF0398E();
 return;
}

/* @@ 0xFFF04812 sub_FFF04812 | 23B | ghidra | callers(2): sub_FFF04829, sub_FFF04B2D */
uint sub_FFF04812(uint param_1)
{
 return ((((param_1 & 0xff) * 99) / 10) * 0xff) / 0x14a & 0xff;
}

/* @@ 0xFFF04829 sub_FFF04829 | 472B | ghidra | callers(2): sub_FFF039D9, sub_FFF047D4 */
void sub_FFF04829(uint param_1)
{
 byte bVar1;
 byte bVar2;
 int iVar3;
 uint uVar4;
 undefined1 uVar5;
 iVar3 = (param_1 & 0xff) * 5;
 DAT_00002c1a = *(undefined2 *)(&DAT_fff8824c + (uint)((byte)(&DAT_fff97144)[iVar3] >> 4) * 2);
 DAT_0000d3bf = *(undefined4 *)(&DAT_fff7d028 + (uint)((byte)(&DAT_fff97140)[iVar3] >> 2) * 4);
 DAT_0000d3c3 = DAT_0000d3c3 & 0xf0 | (byte)(&DAT_fff97141)[iVar3] >> 4;
 sub_FFF3F28A('\x01');
 sub_FFF3F511();
 sub_FFF366B6((char)(((byte)(&DAT_fff97141)[iVar3] & 0xf) >> 2));
 DAT_0000d5ab = DAT_0000d5ab | 0xf6;
 sub_FFF18603((&DAT_fff97136)[(byte)(&DAT_fff97142)[iVar3] >> 6]);
 DAT_0000d5ab = DAT_0000d5ab | 0x40;
 bVar1 = (&DAT_fff97142)[iVar3];
 bVar2 = (&DAT_fff873de)[(uint)DAT_0000d5e8 * 0x10];
 uVar4 = (bVar1 & 0x3f) >> 3;
 if (uVar4 == 1) {
  DAT_0000d5bc = 0;
 }
 else if (uVar4 == 2) {
  DAT_0000d5bc = (&DAT_0000d46b)[bVar2];
 }
 else if (uVar4 == 3) {
  DAT_0000d5bc = (&DAT_0000d475)[bVar2];
 }
 else if (uVar4 == 4) {
  DAT_0000d5bc = (&DAT_0000d47a)[bVar2];
 }
 else if (uVar4 == 5) {
  DAT_0000d5bc = 0x67;
 }
 else if (uVar4 == 6) {
  DAT_0000d5bc = 0xff;
 }
 if ((bVar1 & 7) != 0) {
  DAT_000088fa = (&DAT_fff97139)[bVar1 & 7];
 }
 bVar1 = (byte)(&DAT_fff97143)[iVar3] >> 6;
 if (bVar1 == 1) {
  uVar5 = 0;
 }
 else if (bVar1 == 2) {
  uVar5 = 0xff;
 }
 else {
  uVar5 = DAT_0000aa3b;
  if (bVar1 == 3) {
   uVar5 = 0x66;
  }
 }
 if ((0xc < DAT_00002c14) && (DAT_00002c14 < 0x11)) {
  uVar4 = 0x12;
  if (DAT_00002c14 < 0xf) {
   uVar4 = 0x16;
  }
  DAT_00002c20 = (undefined1)uVar4;
  uVar4 = sub_FFF04812(uVar4);
  DAT_00002c21 = (undefined1)uVar4;
 }
 if (((&DAT_fff97143)[iVar3] & 0x10) == 0) {
  DAT_000088fb = DAT_0000d45f;
 }
 else {
  DAT_000088fb = 0;
 }
 if (((&DAT_fff97143)[iVar3] & 4) == 0) {
  DAT_0000da7a._1_1_ = (byte)DAT_0000da7a & 0x7f;
 }
 else {
  DAT_0000da7a._1_1_ = (byte)DAT_0000da7a | 0x80;
 }
 DAT_000088f4 = uVar5;
 sub_FFF359A8((char)(((byte)(&DAT_fff97144)[iVar3] & 0xf) >> 2));
 if ((DAT_00002c14 == 0) || (0xb < DAT_00002c14)) {
  DAT_000088f9 = 0;
 }
 else {
  DAT_000088f9 = 1;
 }
 DAT_000088f5 = ((&DAT_fff97143)[iVar3] & 0x20) != 0;
 DAT_000088f6 = ((&DAT_fff97143)[iVar3] & 8) != 0;
 return;
}

/* @@ 0xFFF04A01 sub_FFF04A01 | 9B | ghidra | callers(1): sub_FFF193E0 */
undefined1 sub_FFF04A01(void)
{
 return DAT_000088fa;
}

/* @@ 0xFFF04A0A sub_FFF04A0A | 9B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF04A0A(undefined1 param_1)
{
 DAT_000088fa = param_1;
 return;
}

/* @@ 0xFFF04A13 sub_FFF04A13 | 9B | ghidra | callers(1): sub_FFF1892A */
undefined1 sub_FFF04A13(void)
{
 return DAT_000088fb;
}

/* @@ 0xFFF04A1C sub_FFF04A1C | 9B | ghidra | callers(4): sub_FFF037BC, sub_FFF03D18, sub_FFF104E2, sub_FFF1B9B1 */
void sub_FFF04A1C(undefined1 param_1)
{
 DAT_000088fb = param_1;
 return;
}

/* @@ 0xFFF04A25 sub_FFF04A25 | 68B | ghidra | callers(3): sub_FFF039D9, sub_FFF1B771, sub_FFF1B9B1 */
bool sub_FFF04A25(void)
{
 bool bVar1;
 int iVar2;
 undefined1 *puVar3;
 undefined1 *puVar4;
 bVar1 = sub_FFF175AE(0x1fc00,(undefined1 *)&DAT_0000d455,0xf8);
 puVar4 = &DAT_fff97074;
 iVar2 = 4;
 puVar3 = &DAT_0000d4d3;
 do {
  *puVar3 = *puVar4;
  puVar4 = puVar4 + 3;
  puVar3 = puVar3 + 3;
  iVar2 = iVar2 + -1;
 } while (iVar2 != 0);
 DAT_0000d4b2 = 0;
 DAT_0000d4b3 = 0;
 return bVar1;
}

/* @@ 0xFFF04A69 sub_FFF04A69 | 135B | ghidra | callers(2): sub_FFF047FC, sub_FFF1B771 */
bool sub_FFF04A69(char param_1)
{
 int iVar1;
 bool bVar2;
 uint uVar3;
 uint uVar4;
 undefined1 auStack_3c [32];
 undefined1 *local_1c;
 byte *local_18;
 if (param_1 != '\0') {
  bVar2 = sub_FFF1754D(0x1fc00,(byte *)&DAT_0000d455,0xf8);
  return bVar2;
 }
 uVar4 = 0;
 do {
  local_18 = (byte *)((int)&DAT_0000d455 + uVar4);
  uVar3 = 0xf8 - uVar4;
  if (0x20 < uVar3) {
   uVar3 = 0x20;
  }
  local_1c = auStack_3c;
  sub_FFF175AE(uVar4 + 0x1fc00,auStack_3c,uVar3);
  iVar1 = sub_FFF1AC14(&local_18,&local_1c,uVar3);
  if (iVar1 == 0) {
   bVar2 = false;
  }
  else {
   bVar2 = sub_FFF1754D((uint)(local_18 + 0x127ab),local_18,iVar1);
  }
  uVar4 = uVar4 + uVar3 & 0xffff;
 } while (uVar4 < 0xf8);
 return bVar2;
}

/* @@ 0xFFF04AF0 sub_FFF04AF0 | 18B | ghidra | callers(1): sub_FFF1B771 */
void sub_FFF04AF0(void)
{
 undefined2 *puVar1;
 undefined1 *puVar2;
 int iVar3;
 puVar2 = &DAT_fff96ff6;
 puVar1 = &DAT_0000d455;
 for (iVar3 = 0xf8; iVar3 != 0; iVar3 = iVar3 + -1) {
  *(undefined1 *)puVar1 = *puVar2;
  puVar1 = (undefined2 *)((int)puVar1 + 1);
  puVar2 = puVar2 + 1;
 }
 return;
}

/* @@ 0xFFF04B02 sub_FFF04B02 | 33B | ghidra | callers(1): sub_FFF1268F */
undefined4 sub_FFF04B02(void)
{
 switch(DAT_00002c14) {
 case 0x58:
 case 0x59:
 case 0x5a:
 case 0x5b:
 case 0x5c:
 case 0x5d:
 case 0x5e:
 case 0x5f:
 case 0x62:
 case 99:
 case 100:
 case 0x65:
 case 0x66:
 case 0x68:
 case 0x69:
 case 0x6a:
 case 0x6b:
 case 0x6c:
  return 1;
 default:
  return 0;
 }
}

/* @@ 0xFFF04B23 sub_FFF04B23 | 3B | ghidra | callers(0):  */
undefined4 sub_FFF04B23(void)
{
 return 0;
}

/* @@ 0xFFF04B26 sub_FFF04B26 | 7B | ghidra | callers(1): sub_FFF104E2 */
undefined1 * sub_FFF04B26(void)
{
 return &DAT_00002c20;
}

/* @@ 0xFFF04B2D sub_FFF04B2D | 20B | ghidra | callers(1): sub_FFF104E2 */
void sub_FFF04B2D(void)
{
 uint uVar1;
 uVar1 = sub_FFF04812((uint)DAT_00002c20);
 DAT_00002c21 = (char)uVar1;
 return;
}

/* @@ 0xFFF04B41 sub_FFF04B41 | 9B | ghidra | callers(1): sub_FFF2842B */
undefined1 sub_FFF04B41(void)
{
 return DAT_00002c21;
}

/* @@ 0xFFF04B4A sub_FFF04B4A | 51B | ghidra | callers(1): sub_FFF1C774 */
void sub_FFF04B4A(void)
{
 undefined1 *puVar1;
 undefined1 *puVar2;
 int iVar3;
 int iVar4;
 int iVar5;
 iVar5 = 7;
 iVar4 = 0;
 do {
  puVar2 = &DAT_fff97425 + iVar4;
  puVar1 = &DAT_0000c17e + iVar4;
  for (iVar3 = 3; iVar3 != 0; iVar3 = iVar3 + -1) {
   *puVar1 = *puVar2;
   puVar1 = puVar1 + 1;
   puVar2 = puVar2 + 1;
  }
  iVar4 = iVar4 + 3;
  iVar5 = iVar5 + -1;
 } while (iVar5 != 0);
 puVar2 = &DAT_fff9743a;
 puVar1 = &DAT_0000c193;
 for (iVar4 = 7; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = *puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = puVar2 + 1;
 }
 return;
}

/* @@ 0xFFF04B7D sub_FFF04B7D | 71B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF04B7D(void)
{
 undefined1 *puVar1;
 undefined1 *puVar2;
 int iVar3;
 puVar2 = &DAT_fff97431;
 puVar1 = &DAT_0000c18a;
 for (iVar3 = 3; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = puVar2 + 1;
 }
 puVar2 = &DAT_fff97434;
 puVar1 = &DAT_0000c18d;
 for (iVar3 = 3; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = puVar2 + 1;
 }
 puVar2 = &DAT_fff97437;
 puVar1 = &DAT_0000c190;
 for (iVar3 = 3; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = puVar2 + 1;
 }
 DAT_0000c197 = 0;
 DAT_0000c198 = 0;
 DAT_0000c199 = 0;
 return;
}

/* @@ 0xFFF04BC4 sub_FFF04BC4 | 32B | ghidra | callers(0):  */
void sub_FFF04BC4(void)
{
 byte bVar1;
 bVar1 = sub_FFF0E479(DAT_0000d5f2 & 0xf);
 DAT_0000d5ff = (&DAT_0000c193)[bVar1];
 return;
}

/* @@ 0xFFF04BE4 sub_FFF04BE4 | 26B | ghidra | callers(0):  */
void sub_FFF04BE4(uint param_1,char param_2)
{
 if (param_2 == '\0') {
  (&DAT_0000c193)[param_1 & 0xff] = DAT_0000d5ff;
 }
 return;
}

/* @@ 0xFFF04BFE sub_FFF04BFE | 54B | ghidra | callers(1): sub_FFF1F0E6 */
void sub_FFF04BFE(void)
{
 byte bVar1;
 bVar1 = sub_FFF0E479(DAT_0000d5f2 & 0xf);
 sub_FFF04BE4((uint)bVar1,(DAT_0000d5f1 & 0x80) != 0);
 return;
}

/* @@ 0xFFF04C1A sub_FFF04C1A | 47B | ghidra | callers(1): sub_FFF3F511 */
void sub_FFF04C1A(void)
{
 byte bVar1;
 if ((DAT_0000d5f1 & 0x80) == 0) {
  bVar1 = sub_FFF0E479(DAT_0000d5f2 & 0xf);
  DAT_0000d5ff = (&DAT_0000c193)[bVar1];
  DAT_0000d5ab = DAT_0000d5ab | 0x50;
 }
 return;
}

/* @@ 0xFFF04C49 sub_FFF04C49 | 18B | ghidra | callers(2): sub_FFF1268F, sub_FFF278DB */
undefined1 sub_FFF04C49(uint param_1,uint param_2)
{
 return *(undefined1 *)((int)&PTR_DAT_fff97441 + (param_1 & 0xff) * 0xe + (param_2 & 0xff));
}

/* @@ 0xFFF04C5B sub_FFF04C5B | 13B | ghidra | callers(1): sub_FFF1C774 */
void sub_FFF04C5B(void)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = &DAT_0000c1b2;
 for (iVar2 = 0xe; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 return;
}

/* @@ 0xFFF04C68 sub_FFF04C68 | 14B | ghidra | callers(6): sub_FFF04C76, sub_FFF36631, sub_FFF36673, sub_FFF36683, sub_FFF36740 */
undefined1 sub_FFF04C68(uint param_1)
{
 return (&DAT_fff873dc)[(param_1 & 0xff) * 0x10];
}

/* @@ 0xFFF04C76 sub_FFF04C76 | 18B | ghidra | callers(2): sub_FFF04CD1, sub_FFF04D5B */
undefined1 * sub_FFF04C76(uint param_1)
{
 byte bVar1;
 bVar1 = sub_FFF04C68(param_1 & 0xff);
 return &DAT_0000c1b2 + bVar1;
}

/* @@ 0xFFF04C88 sub_FFF04C88 | 30B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF04C88(void)
{
 DAT_0000d601 = 0;
 if (DAT_0000c2ca != '\x01') {
  DAT_0000d601 = DAT_0000c1bf;
 }
 return;
}

/* @@ 0xFFF04CA6 sub_FFF04CA6 | 43B | ghidra | callers(1): sub_FFF3CB15 */
void sub_FFF04CA6(void)
{
 if (DAT_0000c2ca != '\x01') {
  DAT_0000c1bf = DAT_0000d601;
  DAT_0000d5ab = DAT_0000d5ab | 0x30;
 }
 sub_FFF04D5B();
 return;
}

/* @@ 0xFFF04CD1 sub_FFF04CD1 | 138B | ghidra | callers(2): sub_FFF05085, sub_FFF053C3 */
void sub_FFF04CD1(void)
{
 int iVar1;
 byte *pbVar2;
 byte local_8;
 iVar1 = sub_FFF425CF();
 if ((((iVar1 == 0) && ((DAT_0000c101 & 0x80) == 0)) && (iVar1 = sub_FFF36DD6(), iVar1 == 0)) &&
  (((DAT_00008912 & 2) != 0 || ((DAT_0000c0d0 & 8) == 0)))) {
  iVar1 = sub_FFF04E30();
  if (iVar1 == 0) {
   if ((DAT_00008913 & 1) == 0) {
    DAT_0000d601 = DAT_0000d601 & 0x7f;
   }
   else {
    DAT_0000d601 = DAT_0000d601 | 0x80;
   }
  }
  else if ((DAT_00008913 & 1) == 0) {
   DAT_0000d601 = DAT_0000d601 & 0xbf;
  }
  else {
   DAT_0000d601 = DAT_0000d601 | 0x40;
  }
  pbVar2 = &DAT_0000c1bf;
  if (DAT_0000c2ca == '\x01') {
   pbVar2 = sub_FFF04C76((uint)DAT_0000d5e8);
  }
  if ((DAT_0000d601 & 0x80) == 0) {
   local_8 = *pbVar2 & 0x7f;
  }
  else {
   local_8 = *pbVar2 | 0x80;
  }
  if ((DAT_0000d601 & 0x40) == 0) {
   local_8 = local_8 & 0xbf;
  }
  else {
   local_8 = local_8 | 0x40;
  }
  *pbVar2 = local_8;
 }
 return;
}

/* @@ 0xFFF04D5B sub_FFF04D5B | 213B | ghidra | callers(4): sub_FFF04CA6, sub_FFF36D5D, sub_FFF3A18B, sub_FFF3F28A */
void sub_FFF04D5B(void)
{
 byte *pbVar1;
 int iVar2;
 byte bVar3;
 byte local_8;
 if ((DAT_0000c2ca == '\x01') && (iVar2 = sub_FFF425CF(), iVar2 == 0)) {
  pbVar1 = sub_FFF04C76((uint)DAT_0000d5e8);
  if ((*pbVar1 & 0x80) == 0) {
   local_8 = DAT_0000d601 & 0x7f;
  }
  else {
   local_8 = DAT_0000d601 | 0x80;
  }
  if ((*pbVar1 & 0x40) == 0) {
   local_8 = local_8 & 0xbf;
  }
  else {
   local_8 = local_8 | 0x40;
  }
  DAT_0000d601 = local_8;
 }
 iVar2 = sub_FFF425CF();
 bVar3 = 2;
 if (iVar2 == 0) {
  if ((((DAT_0000c101 & 0x80) == 0) && (iVar2 = sub_FFF36DD6(), iVar2 == 0)) &&
   (((DAT_00008912 & 2) != 0 || ((DAT_0000c0d0 & 8) == 0)))) {
   iVar2 = sub_FFF04E30();
   if (iVar2 == 0) {
    if ((DAT_0000da93 & 0x80) != 0) goto LAB_fff04df8;
    bVar3 = DAT_0000d601 & 0x80;
   }
   else {
    bVar3 = DAT_0000d601 & 0x40;
   }
   bVar3 = bVar3 != 0;
  }
LAB_fff04df8:
  if (bVar3 < 2) {
   DAT_00008914 = 1;
   DAT_00008913 = bVar3;
   goto LAB_fff04e23;
  }
 }
 DAT_00008913 = 0;
 DAT_00008914 = 0;
LAB_fff04e23:
 DAT_0000d5ab = DAT_0000d5ab | 0x30;
 return;
}

/* @@ 0xFFF04E30 sub_FFF04E30 | 3B | ghidra | callers(6): sub_FFF04CD1, sub_FFF04D5B, sub_FFF425F8, sub_FFF42830, sub_FFF42A00 */
undefined4 sub_FFF04E30(void)
{
 return 0;
}

/* @@ 0xFFF04E33 sub_FFF04E33 | 180B | ghidra | callers(1): sub_FFF42614 */
void sub_FFF04E33(void)
{
 undefined1 *puVar1;
 int iVar2;
 DAT_00008947 = 0;
 _DAT_00008942 = &DAT_00f01000;
 DAT_00008946 = 0xab;
 DAT_00008941 = 0xab;
 DAT_00008911 = 0;
 DAT_0000da95 = 0;
 DAT_00008948 = 0;
 DAT_00008914 = 0;
 DAT_00008912 = DAT_00008912 & 0x88 | 8;
 DAT_0000894a = 0xc0;
 DAT_0000894f = 0xab;
 DAT_00008950 = 0;
 DAT_00008951 = 0;
 _DAT_00008937 = 0;
 DAT_0000893b = 0;
 DAT_00008915 = 0;
 DAT_00008949 = 0;
 DAT_00008916 = 0;
 puVar1 = &DAT_00008917;
 for (iVar2 = 0x10; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 return;
}

/* @@ 0xFFF04EE7 sub_FFF04EE7 | 19B | ghidra | callers(1): sub_FFF42681 */
void sub_FFF04EE7(void)
{
 sub_FFF42CCD();
 sub_FFF04EFA();
 sub_FFF050B5();
 sub_FFF05360();
 sub_FFF05171();
 sub_FFF053E5();
 return;
}

/* @@ 0xFFF04EFA sub_FFF04EFA | 395B | ghidra | callers(1): sub_FFF04EE7 */
void sub_FFF04EFA(void)
{
 byte bVar1;
 int iVar2;
 uint uVar3;
 uint uVar4;
 byte bVar5;
 uint uVar6;
 if ((((DAT_00008912 & 2) != 0) && ((DAT_00008912 & 4) != 0)) &&
  (DAT_00008912 = DAT_00008912 & 0xfb, (DAT_00008927 & 0xf0) == 0xb0)) {
  uVar4 = (uint)DAT_00008915;
  uVar3 = 1;
  while ((uVar3 = uVar3 & 0xff, uVar3 < uVar4 && (((&DAT_00008927)[uVar3] & 0xf0) == 0xf0))) {
   uVar3 = uVar3 + 1;
  }
  uVar6 = uVar3 - 1;
  while ((uVar3 < uVar4 && (iVar2 = sub_FFF1AABF((&DAT_00008927)[uVar3]), iVar2 != 0))) {
   uVar3 = uVar3 + 1 & 0xff;
   uVar4 = (uint)DAT_00008915;
  }
  if (((uVar6 & 0xff) != 0) && (uVar3 == DAT_00008915)) {
   if ((DAT_00008927 & 3) == 1) {
    DAT_00008949 = 2;
   }
   else {
    DAT_00008949 = (DAT_00008927 & 3) == 2;
   }
   if ((DAT_00008928 & 1) != 0) {
    sub_FFF19693('\x0f');
    DAT_0000da06._1_1_ = 0;
    DAT_0000893b = '\x01';
   }
   if ((DAT_00008928 & 2) != 0) {
    DAT_0000893a = '\0';
   }
  }
 }
 if ((DAT_0000893b != '\0') && (0x1b < (byte)DAT_0000da06)) {
  DAT_0000893b = '\0';
 }
 if (DAT_0000893a != '\0') {
  if (DAT_0000893a == '\x02') {
   bVar5 = 0x26;
  }
  else if (DAT_0000893a == '\x01') {
   bVar5 = 6;
  }
  else {
   bVar5 = 0x96;
  }
  if (bVar5 <= (byte)DAT_0000da53) {
   DAT_0000893a = '\0';
  }
 }
 if (DAT_00008914 == '\0') {
  return;
 }
 uVar3 = sub_FFF3F6B0();
 bVar5 = 0xff;
 if ((uVar3 < 33000000) || (44999999 < uVar3)) {
  if ((DAT_00008912 & 2) != 0) {
   bVar5 = DAT_00008949;
   goto LAB_fff0506d;
  }
  bVar1 = DAT_0008c045;
  if (((bVar1 & 8) == 0) != ((DAT_00008912 & 8) != 0)) {
   DAT_00008912 = DAT_00008912 ^ 8;
   bVar5 = 1;
   goto LAB_fff0506d;
  }
  if (((byte)DAT_0000da33 < 0x14) || (bVar5 = 0, (DAT_00008912 & 8) != 0)) goto LAB_fff0506d;
 }
 else {
  bVar5 = 0;
  if (DAT_00008913 == '\0') goto LAB_fff0506d;
 }
 bVar5 = 2;
LAB_fff0506d:
 if (bVar5 < 3) {
  DAT_0000da33._1_1_ = 0;
  DAT_0000893c = bVar5;
 }
 return;
}

/* @@ 0xFFF05085 sub_FFF05085 | 48B | ghidra | callers(6): sub_FFF050B5, sub_FFF0539C, sub_FFF09ECD, sub_FFF1EF3F, sub_FFF1EFA8 */
void sub_FFF05085(char param_1)
{
 DAT_00008913 = param_1;
 sub_FFF04CD1();
 if (param_1 != '\0') {
  DAT_00008912 = DAT_00008912 | 1;
  DAT_0000da35._1_1_ = 0;
 }
 DAT_0000d5ab = DAT_0000d5ab | 0x20;
 return;
}

/* @@ 0xFFF050B5 sub_FFF050B5 | 188B | ghidra | callers(1): sub_FFF04EE7 */
void sub_FFF050B5(void)
{
 bool bVar1;
 byte bVar2;
 byte bVar3;
 byte local_8;
 bVar1 = true;
 if (DAT_00008914 != '\0') {
  local_8 = DAT_0000893c;
  if (DAT_0000c2c7 != '\0') {
   local_8 = DAT_0000893c | 0x80;
  }
  if ((DAT_00008913 & 1) == 0) {
   local_8 = local_8 & 0xbf;
  }
  else {
   local_8 = local_8 | 0x40;
  }
  if ((DAT_0000d5a8 & 0x80) == 0) {
   local_8 = local_8 & 0xdf;
  }
  else {
   local_8 = local_8 | 0x20;
  }
  if ((DAT_00008912 & 0x40) == 0) {
   local_8 = local_8 & 0xef;
  }
  else {
   local_8 = local_8 | 0x10;
  }
  if (local_8 == 0xa2) {
   bVar3 = 3;
   bVar2 = 0xa2;
  }
  else {
   bVar2 = local_8 & 0x7f;
   if (bVar2 == 0x40) {
    bVar3 = 10;
   }
   else if (bVar2 == 0x60) {
    bVar3 = 100;
   }
   else {
    if (((local_8 & 0x7e) != 0x70) || (DAT_0000d5b7 == '\x02')) goto LAB_fff05162;
    bVar3 = 200;
    bVar2 = 0x70;
   }
  }
  if (bVar2 == DAT_00008948) {
   if (DAT_0000da63._0_1_ < bVar3) {
    bVar1 = false;
   }
   else if (bVar3 == 3) {
    sub_FFF05085('\x01');
   }
   else {
    sub_FFF05085('\0');
    sub_FFF0539C();
   }
  }
  else {
   DAT_00008948 = bVar2;
  }
 }
LAB_fff05162:
 if (bVar1) {
  DAT_0000da63._0_1_ = 0;
 }
 return;
}

/* @@ 0xFFF05171 sub_FFF05171 | 495B | ghidra | callers(1): sub_FFF04EE7 */
void sub_FFF05171(void)
{
 bool bVar1;
 int iVar2;
 uint uVar3;
 char cVar5;
 undefined1 *puVar4;
 undefined1 *puVar6;
 byte bVar7;
 uint uVar8;
 byte local_18;
 uVar8 = 0;
 if ((DAT_0000da97 & 0x80) == 0) {
  if ((DAT_00008947 == 0) && (DAT_00008950 == 0)) {
   iVar2 = sub_FFF36DD6();
   bVar1 = false;
   if (iVar2 == 0) {
    if (((DAT_00008912 & 2) != 0) && ((DAT_00008937._0_1_ != '\0' || (DAT_00008951 != '\0')))) {
     if (DAT_00008937._0_1_ == '\0') {
      DAT_0000894b = 0xf0;
      DAT_0000894c = DAT_00008943;
      DAT_0000894d = DAT_00008944;
      DAT_0000894e = DAT_00008945;
     }
     else {
      DAT_0000894b = (byte)DAT_00008937 | 0xf0;
      DAT_0000894c = DAT_00008939 | 0xf0;
      DAT_0000894d = 0;
      DAT_0000894e = 0;
     }
     DAT_00008937._0_1_ = '\0';
     DAT_00008951 = '\0';
     DAT_0000da53._1_1_ = 0;
     DAT_0000893a = (DAT_0000894b & 0xf) + 1;
     DAT_00008950 = 6;
     bVar1 = true;
    }
    if (DAT_00008914 == '\0') {
     DAT_0000893d = 0xb0;
     DAT_0000893e = DAT_00008943;
     DAT_0000893f = DAT_00008944;
     DAT_00008940 = DAT_00008945;
    }
    else {
     uVar3 = sub_FFF3F6B0();
     sub_FFF1A9E2(&DAT_0000893f,uVar3 / 10000 & 0xffff);
     local_18 = 0xb0;
     DAT_00008940 = DAT_00008940 & 0xf0;
     cVar5 = sub_FFF0E479(DAT_0000d5f9 & 0xf);
     if (cVar5 != '\0') {
      local_18 = 0xb1;
     }
     if ((DAT_00008913 != '\0') && (DAT_0000d5b7 != '\x02')) {
      local_18 = local_18 | 2;
     }
     if ((DAT_00008912 & 0x40) != 0) {
      local_18 = local_18 | 4;
     }
     if ((DAT_0000c2c7 != '\0') && (DAT_0000893f < 0x33)) {
      local_18 = local_18 | 8;
     }
     DAT_0000893d = local_18;
     iVar2 = sub_FFF3F6B0();
     local_18 = 0xf0;
     if ((iVar2 == 0x46a5f0) && ((DAT_0000c0d0 & 8) != 0)) {
      local_18 = 0xf8;
     }
     DAT_0000893e = local_18;
     if ((DAT_00008912 & 0x20) != 0) {
      DAT_00008912 = DAT_00008912 & 0xdf;
      bVar7 = 0x15;
      if (5 < DAT_0000893f) {
       bVar7 = 1;
      }
      DAT_0000893f = bVar7;
     }
    }
    iVar2 = sub_FFF7B5FB((char *)&DAT_0000893d,&DAT_00008942,5);
    if (iVar2 != 0) {
     puVar4 = &DAT_00008942;
     puVar6 = &DAT_0000893d;
     for (iVar2 = 5; iVar2 != 0; iVar2 = iVar2 + -1) {
      *puVar4 = *puVar6;
      puVar4 = puVar4 + 1;
      puVar6 = puVar6 + 1;
     }
     bVar1 = true;
     DAT_00008947 = 5;
    }
   }
  }
  else {
   bVar1 = true;
  }
  if (bVar1) {
   if (DAT_00008947 == 0) {
    if (DAT_00008950 != 0) {
     DAT_00008950 = DAT_00008950 - 1;
     uVar8 = (uint)(byte)(&DAT_0000894f)[-(uint)DAT_00008950];
    }
   }
   else {
    DAT_00008947 = DAT_00008947 - 1;
    uVar8 = (uint)(byte)(&DAT_00008941)[-(uint)DAT_00008947];
   }
   sub_FFF42BFE(uVar8);
  }
 }
 return;
}

/* @@ 0xFFF05360 sub_FFF05360 | 60B | ghidra | callers(1): sub_FFF04EE7 */
void sub_FFF05360(void)
{
 if ((DAT_00008912 & 0x40) != 0) {
  if (((DAT_00008912 & 0x10) != 0) && (0x95 < DAT_0000da35._0_1_)) {
   DAT_00008912 = DAT_00008912 & 0xef;
  }
  if (((DAT_00008912 & 0x10) == 0) && (((DAT_0000d5a8 & 0x80) == 0 || (DAT_0000893c != '\x01'))))
  {
   sub_FFF0539C();
   return;
  }
 }
 return;
}

/* @@ 0xFFF0539C sub_FFF0539C | 39B | ghidra | callers(2): sub_FFF050B5, sub_FFF05360 */
void sub_FFF0539C(void)
{
 if (((DAT_00008912 & 0x40) != 0) && (DAT_00008912 = DAT_00008912 & 0xbf, DAT_0000893c != '\x02'))
 {
  sub_FFF05085('\0');
  DAT_00008951 = 1;
 }
 return;
}

/* @@ 0xFFF053C3 sub_FFF053C3 | 34B | ghidra | callers(1): sub_FFF4265D */
void sub_FFF053C3(void)
{
 if ((DAT_00008912 & 0x40) != 0) {
  DAT_00008913 = 0;
  DAT_00008912 = DAT_00008912 & 0xbf;
  sub_FFF04CD1();
  DAT_0000d5ab = DAT_0000d5ab | 0x20;
 }
 return;
}

/* @@ 0xFFF053E5 sub_FFF053E5 | 136B | ghidra | callers(1): sub_FFF04EE7 */
void sub_FFF053E5(void)
{
 if (0x7c < (byte)DAT_0000da35) {
  DAT_00008912 = DAT_00008912 & 0xfe;
 }
 if ((DAT_00008912 & 0x40) != 0) {
  DAT_00008911 = 5;
  return;
 }
 if (DAT_00008913 == '\0') {
  DAT_00008911 = 0;
  return;
 }
 if (DAT_0000893c == '\x01') {
  DAT_00008911 = 4;
  return;
 }
 if (DAT_0000893c == '\x02') {
  DAT_00008911 = 2;
  return;
 }
 if (((DAT_00008912 & 1) == 0) && (DAT_0000893a == '\0')) {
  DAT_00008911 = 3;
  return;
 }
 DAT_00008911 = 1;
 return;
}

/* @@ 0xFFF0546D sub_FFF0546D | 22B | ghidra | callers(2): sub_FFF05600, sub_FFF1B771 */
bool sub_FFF0546D(void)
{
 bool bVar1;
 bVar1 = sub_FFF175AE(0xb65f,&DAT_00008952,0x6c);
 return bVar1;
}

/* @@ 0xFFF05483 sub_FFF05483 | 22B | ghidra | callers(3): sub_FFF05600, sub_FFF1C305, sub_FFF1C774 */
bool sub_FFF05483(void)
{
 bool bVar1;
 bVar1 = sub_FFF1754D(0xb65f,&DAT_00008952,0x6c);
 return bVar1;
}

/* @@ 0xFFF05499 sub_FFF05499 | 41B | ghidra | callers(2): sub_FFF05600, sub_FFF1C774 */
void sub_FFF05499(void)
{
 undefined1 *puVar1;
 undefined1 *puVar2;
 int iVar3;
 puVar1 = &DAT_00008952;
 if ((DAT_0000af1d & 0x80) == 0) {
  puVar2 = &DAT_fff974a3;
  for (iVar3 = 0x6c; iVar3 != 0; iVar3 = iVar3 + -1) {
   *puVar1 = *puVar2;
   puVar1 = puVar1 + 1;
   puVar2 = puVar2 + 1;
  }
  return;
 }
 puVar2 = &DAT_fff9750f;
 for (iVar3 = 0x6c; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = puVar2 + 1;
 }
 return;
}

/* @@ 0xFFF054C2 sub_FFF054C2 | 31B | ghidra | callers(3): sub_FFF054E1, sub_FFF056B3, sub_FFF056C2 */
undefined4 sub_FFF054C2(uint param_1)
{
 char cVar1;
 cVar1 = sub_FFF3F4A2(param_1);
 if (cVar1 < '\x12') {
  return 0;
 }
 if (cVar1 < '\x17') {
  return 1;
 }
 if (cVar1 < '\x1c') {
  return 2;
 }
 return 3;
}

/* @@ 0xFFF054E1 sub_FFF054E1 | 60B | ghidra | callers(2): sub_FFF0551D, sub_FFF05600 */
undefined4 sub_FFF054E1(uint param_1,uint param_2,uint param_3)
{
 uint uVar1;
 uVar1 = sub_FFF0E540(param_2);
 if ((uVar1 & 0x80) == 0) {
  uVar1 = sub_FFF054C2(param_2);
  if (((((param_1 & 0xff) == uVar1) && (uVar1 = sub_FFF0E540(param_3), (uVar1 & 0x80) == 0)) &&
    (uVar1 = sub_FFF054C2(param_3), (param_1 & 0xff) == uVar1)) && (param_2 <= param_3)) {
   return 0;
  }
 }
 return 1;
}

/* @@ 0xFFF0551D sub_FFF0551D | 156B | ghidra | callers(1): sub_FFF055B9 */
void sub_FFF0551D(uint param_1,uint param_2)
{
 uint uVar1;
 uint uVar2;
 uint uVar3;
 undefined1 uVar4;
 bool bVar6;
 bool bVar7;
 int iVar5;
 uint uVar8;
 undefined1 uStack_78;
 uint local_77;
 byte local_72;
 uVar4 = DAT_0000d40a;
 uVar1 = param_1 & 0xff;
 uVar2 = uVar1 * 10 + (param_2 & 0xff) * 2 + 1 & 0xff;
 DAT_0000d40a = 0;
 bVar6 = sub_FFF2AF57(uVar2);
 uVar3 = uVar2 + 1 & 0xff;
 bVar7 = sub_FFF2AF57(uVar3);
 if ((!bVar6) && (!bVar7)) {
  sub_FFF2B1CD(0,uVar2,&uStack_78);
  uVar2 = local_77;
  uVar8 = (local_72 & 7) >> 1;
  if (uVar8 != 0) {
   sub_FFF2B1CD(0,uVar3,&uStack_78);
   iVar5 = sub_FFF054E1(uVar1,uVar2,local_77);
   if (iVar5 == 0) {
    iVar5 = uVar1 * 0x1b + (param_2 & 0xff) * 9;
    (&DAT_00008952)[iVar5] = (char)uVar8;
    *(uint *)((int)&DAT_00008953 + iVar5) = uVar2;
    *(uint *)((int)&DAT_00008957 + iVar5) = local_77;
   }
  }
 }
 DAT_0000d40a = uVar4;
 return;
}

/* @@ 0xFFF055B9 sub_FFF055B9 | 71B | ghidra | callers(1): sub_FFF1C305 */
void sub_FFF055B9(void)
{
 undefined1 *puVar1;
 undefined1 *puVar2;
 int iVar3;
 uint uVar4;
 uint uVar5;
 int iVar6;
 uint uVar7;
 int iVar8;
 int iVar9;
 int iVar10;
 iVar10 = 4;
 iVar9 = 0;
 do {
  iVar8 = 3;
  iVar6 = iVar9;
  do {
   puVar1 = &DAT_00008952 + iVar6;
   puVar2 = &DAT_fff9757b;
   for (iVar3 = 9; iVar3 != 0; iVar3 = iVar3 + -1) {
    *puVar1 = *puVar2;
    puVar1 = puVar1 + 1;
    puVar2 = puVar2 + 1;
   }
   iVar6 = iVar6 + 9;
   iVar8 = iVar8 + -1;
  } while (iVar8 != 0);
  iVar9 = iVar9 + 0x1b;
  iVar10 = iVar10 + -1;
 } while (iVar10 != 0);
 uVar7 = 0;
 iVar9 = 4;
 do {
  uVar4 = 0;
  do {
   uVar5 = uVar4 + 1;
   sub_FFF0551D(uVar7,uVar4);
   uVar4 = uVar5;
  } while ((int)uVar5 < 3);
  uVar7 = uVar7 + 1;
  iVar9 = iVar9 + -1;
 } while (iVar9 != 0);
 return;
}

/* @@ 0xFFF05600 sub_FFF05600 | 145B | ghidra | callers(1): sub_FFF0D4F9 */
undefined1 sub_FFF05600(undefined1 param_1,char param_2)
{
 bool bVar3;
 int iVar1;
 undefined1 *puVar2;
 undefined1 *puVar4;
 uint *puVar5;
 int iVar6;
 int iVar7;
 undefined1 *puVar8;
 int iVar9;
 uint uVar10;
 int iVar11;
 undefined1 local_24;
 local_24 = param_1;
 if (((DAT_0000af1c & 1) == 0) ||
  (((param_2 != -1 && (bVar3 = sub_FFF29C74(param_2), !bVar3)) && (bVar3 = sub_FFF29B93(), bVar3)
   ))) {
  sub_FFF05499();
  sub_FFF05483();
 }
 else {
  bVar3 = false;
  uVar10 = 0;
  iVar9 = 0;
  sub_FFF0546D();
  iVar11 = 4;
  puVar8 = &DAT_00008952;
  do {
   iVar7 = 3;
   puVar5 = (uint *)(puVar8 + 1);
   iVar6 = iVar9;
   do {
    if (((*puVar5 != 0) || (puVar5[1] != 0)) &&
     (iVar1 = sub_FFF054E1(uVar10,*puVar5,puVar5[1]), iVar1 != 0)) {
     puVar2 = &DAT_00008952 + iVar6;
     puVar4 = &DAT_fff9757b;
     for (iVar1 = 9; iVar1 != 0; iVar1 = iVar1 + -1) {
      *puVar2 = *puVar4;
      puVar2 = puVar2 + 1;
      puVar4 = puVar4 + 1;
     }
     bVar3 = true;
    }
    iVar6 = iVar6 + 9;
    puVar5 = (uint *)((int)puVar5 + 9);
    iVar7 = iVar7 + -1;
   } while (iVar7 != 0);
   uVar10 = uVar10 + 1;
   iVar9 = iVar9 + 0x1b;
   puVar8 = puVar8 + 0x1b;
   iVar11 = iVar11 + -1;
  } while (iVar11 != 0);
  if (bVar3) {
   sub_FFF05483();
   local_24 = 1;
  }
 }
 return local_24;
}

/* @@ 0xFFF05691 sub_FFF05691 | 34B | ghidra | callers(2): sub_FFF056B3, sub_FFF056C2 */
undefined4 sub_FFF05691(uint param_1)
{
 int iVar1;
 char *pcVar2;
 pcVar2 = &DAT_00008952 + (param_1 & 0xff) * 0x1b;
 iVar1 = 3;
 do {
  if (*pcVar2 != '\0') {
   return 1;
  }
  pcVar2 = pcVar2 + 9;
  iVar1 = iVar1 + -1;
 } while (iVar1 != 0);
 return 0;
}

/* @@ 0xFFF056B3 sub_FFF056B3 | 15B | ghidra | callers(1): sub_FFF3EDF6 */
void sub_FFF056B3(uint param_1)
{
 uint uVar1;
 undefined4 uVar2;
 uVar1 = sub_FFF054C2(param_1);
 uVar2 = sub_FFF05691(uVar1);
 DAT_000089be = (char)uVar2;
 return;
}

/* @@ 0xFFF056C2 sub_FFF056C2 | 254B | ghidra | callers(1): sub_FFF3EDF6 */
void sub_FFF056C2(void)
{
 uint uVar1;
 int iVar2;
 uint uVar3;
 byte bVar5;
 byte *pbVar4;
 uVar3 = DAT_0000d5c1;
 if ((((((DAT_0000d5ae != '\0') || ((DAT_0000af1c & 1) == 0)) || (DAT_0000c2c6 == '\0')) ||
   (((DAT_0000d3be & 0x40) != 0 ||
    ((bVar5 = DAT_0000d5c5 & 0xf, bVar5 == 8 && ((DAT_0000d5a8 & 0x80) != 0)))))) ||
   ((bVar5 != 7 && (bVar5 != 8)))) || (DAT_0000bf33 != '\0')) {
  return;
 }
 uVar1 = sub_FFF054C2(DAT_0000d5c1);
 iVar2 = sub_FFF05691(uVar1);
 if ((iVar2 == 0) && (DAT_000089be == '\0')) {
  return;
 }
 pbVar4 = &DAT_00008952 + uVar1 * 0x1b;
 bVar5 = 0;
 iVar2 = 3;
 do {
  if ((*(uint *)(pbVar4 + 1) <= uVar3) && (uVar3 <= *(uint *)(pbVar4 + 5))) {
   bVar5 = *pbVar4;
   break;
  }
  pbVar4 = pbVar4 + 9;
  iVar2 = iVar2 + -1;
 } while (iVar2 != 0);
 uVar3 = (DAT_0000d5c6 & 0x7f) >> 5;
 if (bVar5 == 0) {
  if (((DAT_0000c2c6 != '\x02') && ((DAT_0000af1d & 0x80) == 0)) || (uVar3 != 1))
  goto LAB_fff057a2;
 }
 else if ((DAT_0000c2c6 != '\x01') || ((DAT_0000af1d & 0x80) != 0)) {
  uVar3 = 1;
  goto LAB_fff057a2;
 }
 uVar3 = 0;
LAB_fff057a2:
 DAT_0000d5c6 = (bVar5 & 3) << 1 | DAT_0000d5c6 & 0x99 | (byte)(uVar3 << 5);
 return;
}

/* @@ 0xFFF057C0 sub_FFF057C0 | 10B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF057C0(void)
{
 DAT_00000284 = 0;
 return;
}

/* @@ 0xFFF057CA sub_FFF057CA | 74B | ghidra | callers(1): sub_FFF05814 */
undefined4 sub_FFF057CA(void)
{
 char cVar1;
 undefined4 uVar2;
 uVar2 = 1;
 if ((((DAT_00000284 == '\0') && ((DAT_0000d5a8 & 0x80) == 0)) && ((DAT_0000d5a8 & 0x40) == 0)) &&
  ((((DAT_00008912 & 0x80) == 0 && ((DAT_0000d3be & 0x80) == 0)) &&
   (cVar1 = sub_FFF0E479(DAT_0000d5eb & 0xf), cVar1 == '\x01')))) {
  uVar2 = 0;
 }
 return uVar2;
}

/* @@ 0xFFF05814 sub_FFF05814 | 112B | ghidra | callers(1): sub_FFF05B47 */
void sub_FFF05814(void)
{
 uint uVar1;
 int iVar2;
 char cVar3;
 iVar2 = sub_FFF057CA();
 if (iVar2 == 0) {
  uVar1 = (uint)DAT_0000d5eb;
  cVar3 = sub_FFF0E479(uVar1 & 0xf);
  _DAT_00000284 = 0x100;
  DAT_00000286 = sub_FFF2165E();
  DAT_0000028f = sub_FFF0E49F((char)(uVar1 & 0xf));
  DAT_0000028e = cVar3 != '\x01';
  DAT_00000288 = DAT_0000d3bf;
  DAT_00000294 = DAT_0000d3bf;
  iVar2 = sub_FFF10C0D();
  DAT_0000028c = (undefined2)iVar2;
  iVar2 = sub_FFF10C0D();
  DAT_0000da24 = 0;
  DAT_00000290 = 0;
  DAT_00000298 = (undefined2)iVar2;
  DAT_00000292 = 100;
  DAT_0000d5ab = DAT_0000d5ab | 0x50;
 }
 return;
}

/* @@ 0xFFF05884 sub_FFF05884 | 23B | ghidra | callers(10): sub_FFF0589B, sub_FFF07847, sub_FFF07938, sub_FFF07B3A, sub_FFF07CB4 */
bool sub_FFF05884(void)
{
 bool bVar1;
 bVar1 = DAT_00000284 != '\0';
 if (bVar1) {
  sub_FFF058BA('\x01','\0');
 }
 return bVar1;
}

/* @@ 0xFFF0589B sub_FFF0589B | 2B | ghidra | callers(8): sub_FFF05B87, sub_FFF07C12, sub_FFF07C70, sub_FFF099E7, sub_FFF0A010 */
bool sub_FFF0589B(void)
{
 bool bVar1;
 bVar1 = sub_FFF05884();
 return bVar1;
}

/* @@ 0xFFF0589D sub_FFF0589D | 29B | ghidra | callers(1): sub_FFF05910 */
void sub_FFF0589D(void)
{
 DAT_00000284 = 0;
 if (DAT_00000286 == '\0') {
  sub_FFF06ECA();
 }
 DAT_0000d5ab = DAT_0000d5ab | 0x50;
 return;
}

/* @@ 0xFFF058BA sub_FFF058BA | 86B | ghidra | callers(3): sub_FFF05884, sub_FFF05910, sub_FFF05B47 */
void sub_FFF058BA(char param_1,char param_2)
{
 DAT_00000284 = 0;
 if (param_1 != '\0') {
  if (DAT_00000286 == '\0') {
   sub_FFF3E934();
   sub_FFF3EA12();
   DAT_0000d5c1 = DAT_00000288;
   sub_FFF3EEC4();
  }
  else {
   sub_FFF10BE0(DAT_0000028c);
   DAT_0000d5ab = DAT_0000d5ab | 0x80;
  }
 }
 if (param_2 != '\0') {
  sub_FFF05BD0(2);
 }
 DAT_0000d5ab = DAT_0000d5ab | 0x50;
 return;
}

/* @@ 0xFFF05910 sub_FFF05910 | 534B | ghidra | callers(1): sub_FFF05B26 */
void sub_FFF05910(void)
{
 uint uVar1;
 byte bVar2;
 char cVar6;
 char cVar7;
 uint uVar3;
 int iVar4;
 bool bVar8;
 short sVar5;
 uint uVar9;
 int iVar10;
 bool bVar11;
 undefined *local_18;
 cVar7 = DAT_00000286;
 if (DAT_00000284 == '\0') {
  return;
 }
 if (DAT_00000285 == '\0') {
  if ((DAT_0000aafc & 0x80) != 0) {
   return;
  }
  if (DAT_0000da24 < DAT_00000292) {
   return;
  }
  if (((((((DAT_0000d5a8 & 0x80) != 0) || ((DAT_0000d5a8 & 0x40) != 0)) ||
     ((DAT_0000d3be & 0x80) != 0)) ||
    ((DAT_00000294 != (undefined *)DAT_0000d3bf || (cVar6 = sub_FFF2165E(), cVar7 != cVar6))))
    || ((DAT_00000286 != '\0' &&
      (iVar10 = (int)DAT_00000298, iVar4 = sub_FFF10C0D(), iVar10 != iVar4)))) ||
   (uVar1 = (uint)DAT_0000028f, cVar7 = sub_FFF0E49F(DAT_0000d5eb & 0xf), uVar1 != (int)cVar7))
  {
   DAT_0000da24 = 0;
   DAT_00000292 = 100;
   DAT_00000285 = 1;
   return;
  }
  iVar10 = (uint)DAT_0000028e * 6;
  uVar1 = (uint)(short)((short)(((int)(short)_DAT_0000044a << 0x16) >> 0x16) *
            (ushort)(byte)(&DAT_fff8825e)[iVar10]);
  if ((_DAT_0000044a & 0x8000) == 0) {
   DAT_00000290._1_1_ = (byte)DAT_00000290 + 1;
   if ((byte)DAT_00000290 < 0x28) {
    DAT_00000292 = 5;
    DAT_0000da24 = 0;
    return;
   }
  }
  else {
   DAT_00000290._0_1_ = DAT_00000290._0_1_ + 1;
   uVar3 = sub_FFF0F81C((uint)(byte)(&DAT_fff88262)[iVar10]);
   uVar9 = uVar1;
   if ((int)uVar1 < 0) {
    uVar9 = -uVar1;
   }
   if ((uVar9 & 0xffff) <= (uint)((int)(uVar3 & 0xffff) >> 1)) {
    DAT_0000d5ae = 0;
    sub_FFF0589D();
    sub_FFF05BD0(3);
    return;
   }
   if (DAT_00000290._0_1_ < 0x32) {
    sub_FFF3E934();
    sub_FFF3EA12();
    if ((uVar9 & 0xffff) < (uint)*(ushort *)(&DAT_fff88260 + iVar10)) {
     bVar2 = (&DAT_fff88262)[iVar10];
    }
    else {
     bVar2 = (&DAT_fff88263)[iVar10];
    }
    iVar10 = sub_FFF0F81C((uint)bVar2);
    if (DAT_00000286 == '\0') {
     local_18 = DAT_0000d5c1;
    }
    else {
     iVar4 = sub_FFF10C0D();
     local_18 = &DAT_000f4240 + iVar4;
    }
    bVar11 = -1 < (int)uVar1;
    if (DAT_0000028f == 2) {
     bVar11 = !bVar11;
    }
    bVar8 = sub_FFF0F82B((uint *)&local_18,(uint)bVar2);
    if ((bVar8) && (!bVar11)) {
     iVar10 = 0;
    }
    sub_FFF0E4D1((int *)&local_18,iVar10,bVar11);
    if (DAT_00000286 == '\0') {
     DAT_0000d5c1 = local_18;
     sub_FFF0E55D((uint *)&DAT_0000d5c1,bVar11,'\0');
     sub_FFF3EEC4();
    }
    else {
     sVar5 = -9999;
     if ((&UNK_000f1b30 < local_18) && (sVar5 = 9999, local_18 < &UNK_000f6950)) {
      sVar5 = (short)local_18 + -0x4240;
     }
     sub_FFF10BE0(sVar5);
     DAT_0000d5ab = DAT_0000d5ab | 0x80;
    }
    DAT_00000294 = DAT_0000d5c1;
    iVar10 = sub_FFF10C0D();
    DAT_00000290._1_1_ = 0;
    DAT_00000292 = 0x14;
    DAT_00000298 = (short)iVar10;
    DAT_0000d5ab = DAT_0000d5ab | 0x10;
    DAT_0000da24 = 0;
    return;
   }
  }
  cVar7 = '\x01';
 }
 else {
  if (DAT_0000da24 < DAT_00000292) {
   return;
  }
  cVar7 = '\0';
 }
 sub_FFF058BA(cVar7,'\x01');
 return;
}

/* @@ 0xFFF05B26 sub_FFF05B26 | 3B | ghidra | callers(1): sub_FFF28C7C */
void sub_FFF05B26(void)
{
 sub_FFF05910();
 return;
}

/* @@ 0xFFF05B29 sub_FFF05B29 | 9B | ghidra | callers(13): sub_FFF070F8, sub_FFF0F487, sub_FFF10B47, sub_FFF10C32, sub_FFF10CEB */
undefined1 sub_FFF05B29(void)
{
 return DAT_00000284;
}

/* @@ 0xFFF05B32 sub_FFF05B32 | 21B | ghidra | callers(1): sub_FFF210FB */
undefined4 sub_FFF05B32(void)
{
 undefined4 uVar1;
 uVar1 = 0;
 if ((DAT_00000284 != '\0') && (DAT_00000286 == '\0')) {
  uVar1 = 1;
 }
 return uVar1;
}

/* @@ 0xFFF05B47 sub_FFF05B47 | 64B | ghidra | callers(0):  */
undefined4 sub_FFF05B47(void)
{
 undefined4 uVar1;
 uVar1 = 2;
 if ((DAT_0000c101 & 0x80) == 0) {
  if (DAT_00000284 == '\0') {
   sub_FFF05814();
   if (DAT_00000284 != '\0') {
    uVar1 = 1;
   }
  }
  else {
   sub_FFF058BA('\x01','\0');
  }
 }
 else {
  uVar1 = sub_FFF39EE5();
 }
 return uVar1;
}

/* @@ 0xFFF05B87 sub_FFF05B87 | 6B | ghidra | callers(0):  */
undefined4 sub_FFF05B87(void)
{
 sub_FFF0589B();
 return 2;
}

/* @@ 0xFFF05B8D sub_FFF05B8D | 47B | ghidra | callers(7): sub_FFF06CA3, sub_FFF06DD6, sub_FFF24577, sub_FFF5285B, sub_FFF52999 */
int sub_FFF05B8D(uint param_1,uint param_2,char param_3)
{
 int iVar1;
 undefined4 uVar2;
 int iVar3;
 iVar1 = (param_1 & 0xff) * 8;
 iVar3 = (param_2 & 0xff) * 4;
 *(&PTR_SCI0_BASE_fff7d308)[(param_1 & 0xff) * 2] = (&DAT_fff8826a)[iVar3];
 **(undefined1 **)(&DAT_fff7d30c + iVar1) = (&DAT_fff8826b)[iVar3];
 if (param_3 == '\x01') {
  uVar2 = sub_FFF024BF((uint)*(ushort *)(&LAB_fff8826c + iVar3));
  return uVar2;
 }
 return iVar1;
}

/* @@ 0xFFF05BBC sub_FFF05BBC | 20B | ghidra | callers(1): sub_FFF1B771 */
void sub_FFF05BBC(void)
{
 DAT_000089c2 = DAT_000089c2 & 0x5f;
 DAT_000002a1 = 0;
 return;
}

/* @@ 0xFFF05BD0 sub_FFF05BD0 | 63B | ghidra | callers(51): sub_FFF03691, sub_FFF03742, sub_FFF047FC, sub_FFF058BA, sub_FFF05910 */
undefined4 sub_FFF05BD0(byte param_1)
{
 undefined4 uVar1;
 if (param_1 == 0) {
  return 0;
 }
 if (param_1 < 0xf) {
  DAT_000002a3 = param_1;
  DAT_000002a2 = DAT_0000c2b7;
 }
 else {
  DAT_000002a3 = param_1 - 0xe;
  DAT_000002a2 = '\x01';
 }
 DAT_0000029c = *(undefined4 *)(&DAT_fff7d33c + (uint)DAT_000002a3 * 4);
 if (DAT_000002a2 == '\0') {
  sub_FFF05C0F();
 }
 DAT_000089c2 = DAT_000089c2 | 0x80;
 uVar1 = sub_FFF05C3A();
 return uVar1;
}

/* @@ 0xFFF05C0F sub_FFF05C0F | 236B | ghidra | callers(6): sub_FFF05BD0, sub_FFF05D70, sub_FFF1CD23, sub_FFF28C7C, sub_FFF28ED0 */
undefined4 sub_FFF05C0F(void)
{
 undefined4 uVar1;
 DAT_000089c2 = DAT_000089c2 & 0x7f;
 uVar1 = sub_FFF05CE1();
 return uVar1;
}

/* @@ 0xFFF05C1A sub_FFF05C1A | 32B | ghidra | callers(0):  */
void sub_FFF05C1A(void)
{
 if (((DAT_000089c2 & 0x80) == 0) || (DAT_0000da16._0_1_ < DAT_000002a0)) {
  return;
 }
 sub_FFF05C3A();
 return;
}

