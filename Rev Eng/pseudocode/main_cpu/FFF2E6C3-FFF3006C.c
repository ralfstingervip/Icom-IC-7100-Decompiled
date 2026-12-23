/* @@ 0xFFF2E6C3 sub_FFF2E6C3 | 3284B | ghidra | callers(23): sub_FFF2F639, sub_FFF2F770, sub_FFF306CB, sub_FFF306D2, sub_FFF317C2 | strings:     ; OFF                 ; -:--  */
void sub_FFF2E6C3(void)
{
 undefined2 *puVar1;
 char cVar7;
 char *pcVar2;
 undefined *puVar3;
 char *pcVar4;
 uint uVar5;
 bool bVar8;
 byte *pbVar6;
 ushort uVar12;
 char *pcVar9;
 undefined1 *puVar10;
 undefined1 *puVar11;
 undefined2 uVar13;
 int iVar14;
 char cVar17;
 int iVar15;
 uint uVar16;
 char cVar19;
 short *psVar18;
 int iVar20;
 byte bVar21;
 byte bVar22;
 undefined1 *puVar23;
 byte *pbVar24;
 char *pcVar25;
 undefined2 *puVar26;
 ushort *puVar27;
 int iVar28;
 uint uVar29;
 undefined4 uVar30;
 int local_30;
 ushort local_2c;
 int local_28;
 int local_24;
 local_2c = DAT_00003422;
 if (DAT_00003426 <= DAT_00003422) {
  uVar12 = DAT_00003422;
  if (DAT_00003426 != 0) {
   uVar12 = DAT_00003422 / DAT_00003426;
  }
  local_2c = DAT_00003422 - uVar12 * DAT_00003426;
 }
 DAT_0000b219 = 1;
 DAT_0000b21e = 1;
 DAT_0000b21f._0_1_ = DAT_0000c0d9 == 0x29;
 sub_FFF2E6B7(&DAT_0000b217,DAT_0000c0d9 + -0x25);
 sub_FFF2E667(&DAT_0000b21a,&DAT_0000b21c,&DAT_0000b284);
 local_28 = (uint)local_2c * 3;
 local_24 = (uint)local_2c * 0x46;
 uVar16 = 0;
 do {
  iVar28 = uVar16 * 3;
  pcVar25 = &DAT_0000af8a + local_28 + iVar28;
  puVar27 = (ushort *)((int)&DAT_0000af8b + local_28 + iVar28);
  uVar12 = *puVar27;
  uVar29 = uVar16 + 1;
  if (*pcVar25 == '\x01') {
   uVar12 = uVar12 - 0x25;
  }
  iVar20 = uVar16 * 0x19;
  *(char *)((int)&DAT_0000b21f + iVar20 + 1) = *pcVar25;
  uVar30 = 0xfff2e778;
  sub_FFF2E6B7(&DAT_0000b221 + iVar20,uVar12);
  cVar7 = *pcVar25;
  if (cVar7 == '\x02') {
   uVar12 = *puVar27;
   cVar17 = (&DAT_fff81d37)[(uint)uVar12 * 0x20];
   if ((cVar17 == '\x02') || (cVar17 == '\x14')) {
    (&DAT_0000b223)[iVar20] = *(&PTR_DAT_fff81d1c)[(uint)uVar12 * 8];
   }
   else {
    if (cVar17 == '\x16') {
     pcVar4 = &DAT_0000b223 + uVar16 * 0x19;
     pcVar9 = &DAT_000009d9;
     pcVar2 = pcVar4;
     for (iVar15 = 6; iVar15 != 0; iVar15 = iVar15 + -1) {
      *pcVar2 = *pcVar9;
      pcVar2 = pcVar2 + 1;
      pcVar9 = pcVar9 + 1;
     }
     sub_FFF28053(pcVar4,'\x06','0','\x0f');
     sub_FFF28053(pcVar4,'\x06',' ','\x04');
     uVar30 = 0xfff2e7f6;
     sub_FFF28053(pcVar4,'\x06','-','\x14');
    }
    else if (cVar17 == '\x12') {
     iVar15 = uVar16 * 0x4e;
     pcVar2 = &DAT_0000b302 + iVar15;
     bVar21 = DAT_00000964._0_1_ + 1;
     *pcVar2 = bVar21 / 10 + 0x30;
     (&DAT_0000b303)[iVar15] = bVar21 % 10 + 0x30;
     *(undefined1 *)(&DAT_0000b304 + uVar16 * 0x27) = 0x20;
     if (*pcVar2 == '0') {
      *pcVar2 = '\x0f';
     }
     if ((&DAT_0000b303)[iVar15] == '0') {
      (&DAT_0000b303)[iVar15] = 0xf;
     }
     puVar10 = (undefined1 *)((int)&DAT_0000b304 + iVar15 + 1);
     puVar23 = (undefined1 *)((int)&DAT_00000964 + 1);
     for (iVar14 = 0x10; iVar14 != 0; iVar14 = iVar14 + -1) {
      *puVar10 = *puVar23;
      puVar10 = puVar10 + 1;
      puVar23 = puVar23 + 1;
     }
     (&DAT_0000b315)[iVar15] = 0;
    }
    else if (cVar17 == '(') {
     uVar30 = 0xfff2e85e;
     sub_FFF2F397(&DAT_0000b223 + iVar20);
    }
    else {
     uVar30 = 0xfff2e864;
     sub_FFF2F3DC(uVar16,uVar12);
    }
    cVar7 = *pcVar25;
   }
  }
  bVar21 = (byte)uVar16;
  if (cVar7 == '\x01') {
   cVar7 = (&DAT_fff817b9)[(*puVar27 - 0x25) * 8];
   if (cVar7 == '\x06') {
    iVar20 = uVar16 * 0x4e;
    pcVar2 = &DAT_0000b302 + iVar20;
    bVar22 = (char)*(undefined2 *)(uVar16 * 2 + 0x8fc) + 1;
    *pcVar2 = bVar22 / 10 + 0x30;
    (&DAT_0000b303)[iVar20] = bVar22 % 10 + 0x30;
    *(undefined1 *)(&DAT_0000b304 + uVar16 * 0x27) = 0x3a;
    if (*pcVar2 == '0') {
     *pcVar2 = '\x0f';
    }
    if ((&DAT_0000b303)[iVar20] == '0') {
     (&DAT_0000b303)[iVar20] = 0xf;
    }
    puVar10 = (undefined1 *)((int)&DAT_0000b304 + iVar20 + 1);
    puVar23 = (undefined1 *)(uVar16 * 0x10 + 0x904);
    for (iVar15 = 0x10; iVar15 != 0; iVar15 = iVar15 + -1) {
     *puVar10 = *puVar23;
     puVar10 = puVar10 + 1;
     puVar23 = puVar23 + 1;
    }
    (&DAT_0000b315)[iVar20] = *(undefined1 *)(uVar16 + 0x964);
   }
   else if (cVar7 == '\x1b') {
    iVar15 = uVar16 * 0x4e;
    (&DAT_0000b302)[iVar15] = 0x4d;
    (&DAT_0000b303)[iVar15] = bVar21 + 0x31;
    *(undefined1 *)(&DAT_0000b304 + uVar16 * 0x27) = 0x3a;
    *(bool *)(iVar15 + 0xb305) = uVar29 == DAT_0000c3f9;
    puVar10 = &DAT_0000b306 + iVar15;
    puVar23 = &DAT_0000be1b + uVar16 * 0x46;
    for (iVar20 = 0x46; iVar20 != 0; iVar20 = iVar20 + -1) {
     *puVar10 = *puVar23;
     puVar10 = puVar10 + 1;
     puVar23 = puVar23 + 1;
    }
    uVar30 = 0xfff2e993;
    sub_FFF26F21((undefined1 *)((int)&DAT_0000b349 + iVar15 + 3));
   }
   else if (cVar7 == '\"') {
    iVar20 = uVar16 * 0x4e;
    *(undefined2 *)(&DAT_0000b302 + iVar20) = 0x5254;
    *(byte *)(&DAT_0000b304 + uVar16 * 0x27) = (char)local_2c + bVar21 + '1';
    *(undefined1 *)((int)&DAT_0000b304 + iVar20 + 1) = 0x3a;
    puVar10 = &DAT_0000b306 + iVar20;
    puVar23 = &DAT_0000d18e + uVar16 * 0x46 + local_24;
    for (iVar20 = 0x46; iVar20 != 0; iVar20 = iVar20 + -1) {
     *puVar10 = *puVar23;
     puVar10 = puVar10 + 1;
     puVar23 = puVar23 + 1;
    }
   }
   else if (cVar7 == '%') {
    iVar20 = uVar16 * 0x4e;
    (&DAT_0000b302)[iVar20] = 'd';
    (&DAT_0000b303)[iVar20] = (char)DAT_00003422 + bVar21;
    sub_FFF14194(&DAT_0000b303 + iVar20,&DAT_0000b303 + iVar20,1);
    sub_FFF28053(&DAT_0000b302 + iVar20,'\x03','0','\x0f');
    *(undefined1 *)(&DAT_0000b304 + uVar16 * 0x27) = 0x3a;
    pcVar4 = (char *)((int)&DAT_0000b304 + iVar20 + 1);
    pcVar9 = &DAT_0000bf37 + (DAT_00003422 + uVar16) * 0x18;
    pcVar2 = pcVar4;
    for (iVar20 = 0x18; iVar20 != 0; iVar20 = iVar20 + -1) {
     *pcVar2 = *pcVar9;
     pcVar2 = pcVar2 + 1;
     pcVar9 = pcVar9 + 1;
    }
    cVar19 = '\x0f';
    cVar17 = '0';
    cVar7 = '\x18';
LAB_fff2ec11:
    uVar30 = 0xfff2ec15;
    sub_FFF28053(pcVar4,cVar7,cVar17,cVar19);
   }
   else if (cVar7 == '$') {
    uVar5 = (uint)DAT_0000c3aa;
    (&DAT_0000b223)[iVar20] = (&DAT_0000c3ab)[uVar5 * 2];
    (&DAT_0000b224)[iVar20] = (&DAT_0000c3ac)[uVar5 * 2];
   }
   else if (cVar7 == '\x1c') {
    uVar30 = 0xfff2ea6c;
    sub_FFF329EA(&DAT_0000b303 + uVar16 * 0x4e,0x46,&DAT_0000b302 + uVar16 * 0x4e,*puVar27);
   }
   else if (cVar7 == '\x0f') {
    iVar15 = uVar16 * 0x4e;
    puVar10 = &DAT_0000b302 + iVar15;
    puVar23 = &aMy_0;
    for (iVar20 = 3; iVar20 != 0; iVar20 = iVar20 + -1) {
     *puVar10 = *puVar23;
     puVar10 = puVar10 + 1;
     puVar23 = puVar23 + 1;
    }
    sub_FFF4E488((undefined1 *)((int)&DAT_0000b304 + iVar15 + 1),(uint)DAT_0000c798);
    pcVar4 = &DAT_0000b30e + iVar15;
    pcVar2 = &DAT_0000b30d + iVar15;
    iVar20 = 4;
    if ((int)pcVar2 < (int)pcVar4) {
     puVar10 = &DAT_0000b311 + iVar15;
     puVar23 = &DAT_0000b310 + iVar15;
     for (; iVar20 != 0; iVar20 = iVar20 + -1) {
      *puVar10 = *puVar23;
      puVar10 = puVar10 + -1;
      puVar23 = puVar23 + -1;
     }
    }
    else {
     pcVar9 = pcVar4;
     for (; iVar20 != 0; iVar20 = iVar20 + -1) {
      *pcVar9 = *pcVar2;
      pcVar9 = pcVar9 + 1;
      pcVar2 = pcVar2 + 1;
     }
    }
    uVar30 = 0xfff2eac6;
    iVar20 = sub_FFF7B5FB(pcVar4,"    ",4);
    if (iVar20 != 0) {
     (&DAT_0000b30d)[iVar15] = 0x2f;
    }
   }
   else if (cVar7 == '\x0e') {
    iVar15 = uVar16 * 0x4e;
    puVar10 = &DAT_0000b302 + iVar15;
    puVar23 = (undefined1 *)(iVar28 + 0x970);
    for (iVar20 = 3; iVar20 != 0; iVar20 = iVar20 + -1) {
     *puVar10 = *puVar23;
     puVar10 = puVar10 + 1;
     puVar23 = puVar23 + 1;
    }
    puVar3 = &DAT_0000b317 + iVar15;
    puVar10 = (undefined1 *)(uVar16 * 9 + 0x94c);
    for (iVar20 = 9; iVar20 != 0; iVar20 = iVar20 + -1) {
     *puVar3 = *puVar10;
     puVar3 = puVar3 + 1;
     puVar10 = puVar10 + 1;
    }
    puVar10 = (undefined1 *)((int)&DAT_0000b304 + iVar15 + 1);
    puVar23 = (undefined1 *)(uVar16 * 0x12 + 0x904);
    for (iVar20 = 0x12; iVar20 != 0; iVar20 = iVar20 + -1) {
     *puVar10 = *puVar23;
     puVar10 = puVar10 + 1;
     puVar23 = puVar23 + 1;
    }
   }
   else if (cVar7 == '\n') {
    iVar15 = uVar16 * 0x19;
    sub_FFF4E488(&DAT_0000b223 + iVar15,(uint)DAT_0000c798);
    puVar10 = &DAT_0000b22c + iVar15;
    puVar23 = &DAT_0000b22b + iVar15;
    iVar20 = 4;
    if ((int)puVar23 < (int)puVar10) {
     puVar10 = &DAT_0000b22f + iVar15;
     puVar23 = &DAT_0000b22e + iVar15;
     for (; iVar20 != 0; iVar20 = iVar20 + -1) {
      *puVar10 = *puVar23;
      puVar10 = puVar10 + -1;
      puVar23 = puVar23 + -1;
     }
    }
    else {
     for (; iVar20 != 0; iVar20 = iVar20 + -1) {
      *puVar10 = *puVar23;
      puVar10 = puVar10 + 1;
      puVar23 = puVar23 + 1;
     }
    }
    uVar30 = 0xfff2eb66;
    iVar20 = sub_FFF7B5FB(&DAT_0000b22c + iVar15,"    ",4);
    if (iVar20 != 0) {
     (&DAT_0000b22b)[iVar15] = 0x2f;
    }
   }
   else if (cVar7 == '\f') {
    pcVar2 = &DAT_0000b223 + uVar16 * 0x19;
    if (DAT_0000c797 == 0) {
     pcVar4 = "OFF                 ";
     for (iVar20 = 0x14; iVar20 != 0; iVar20 = iVar20 + -1) {
      *pcVar2 = *pcVar4;
      pcVar2 = pcVar2 + 1;
      pcVar4 = pcVar4 + 1;
     }
    }
    else {
     uVar30 = 0xfff2eb9f;
     sub_FFF4DF0E(pcVar2,(uint)DAT_0000c797);
    }
   }
   else if (cVar7 == '\x10') {
    puVar10 = &DAT_0000b223 + uVar16 * 0x19;
    puVar23 = (undefined1 *)(uVar16 * 0x10 + 0x904);
    for (iVar20 = 0x10; iVar20 != 0; iVar20 = iVar20 + -1) {
     *puVar10 = *puVar23;
     puVar10 = puVar10 + 1;
     puVar23 = puVar23 + 1;
    }
   }
   else if (cVar7 == '\x11') {
    puVar10 = &DAT_0000b223 + uVar16 * 0x19;
    puVar23 = (undefined1 *)(uVar16 * 8 + 0x944);
    for (iVar20 = 8; iVar20 != 0; iVar20 = iVar20 + -1) {
     *puVar10 = *puVar23;
     puVar10 = puVar10 + 1;
     puVar23 = puVar23 + 1;
    }
   }
   else {
    if (cVar7 == '\x13') {
     pcVar4 = &DAT_0000b223 + uVar16 * 0x19;
     pcVar9 = (char *)(uVar16 * 0xc + 0x975);
     pcVar2 = pcVar4;
     for (iVar20 = 0xc; iVar20 != 0; iVar20 = iVar20 + -1) {
      *pcVar2 = *pcVar9;
      pcVar2 = pcVar2 + 1;
      pcVar9 = pcVar9 + 1;
     }
     cVar19 = '\x04';
     cVar17 = ' ';
     cVar7 = '\f';
     goto LAB_fff2ec11;
    }
    if (cVar7 == '\x15') {
     puVar10 = &DAT_0000b223 + uVar16 * 0x19;
     puVar23 = (undefined1 *)(uVar16 * 0xb + 0x9a5);
     for (iVar20 = 0xb; iVar20 != 0; iVar20 = iVar20 + -1) {
      *puVar10 = *puVar23;
      puVar10 = puVar10 + 1;
      puVar23 = puVar23 + 1;
     }
    }
    else if (cVar7 == '\x19') {
     puVar10 = &DAT_0000b223 + uVar16 * 0x19;
     puVar23 = &DAT_000009d1;
     for (iVar20 = 8; iVar20 != 0; iVar20 = iVar20 + -1) {
      *puVar10 = *puVar23;
      puVar10 = puVar10 + 1;
      puVar23 = puVar23 + 1;
     }
    }
    else if (cVar7 == '(') {
     uVar30 = 0xfff2ec5a;
     sub_FFF2F397(&DAT_0000b223 + iVar20);
    }
   }
  }
  if (*pcVar25 == '\x03') {
   cVar7 = (&DAT_fff7faf4)[(uint)*puVar27 * 0xc];
   if (cVar7 == '\a') {
    iVar20 = uVar16 * 0x4e;
    puVar23 = &DAT_0000b302 + iVar20;
    puVar26 = &DAT_0000b304 + uVar16 * 0x27;
    puVar10 = (undefined1 *)(uVar16 * 0x10 + 0x904);
    puVar1 = puVar26;
    for (iVar28 = 0x10; iVar28 != 0; iVar28 = iVar28 + -1) {
     *(undefined1 *)puVar1 = *puVar10;
     puVar1 = (undefined2 *)((int)puVar1 + 1);
     puVar10 = puVar10 + 1;
    }
    puVar10 = &DAT_0000b314 + iVar20;
    puVar11 = (undefined1 *)(uVar16 * 8 + 0x944);
    for (iVar28 = 8; iVar28 != 0; iVar28 = iVar28 + -1) {
     *puVar10 = *puVar11;
     puVar10 = puVar10 + 1;
     puVar11 = puVar11 + 1;
    }
    puVar10 = &DAT_0000b31c + iVar20;
    puVar11 = (undefined1 *)(uVar16 * 8 + 0x978);
    for (iVar28 = 8; iVar28 != 0; iVar28 = iVar28 + -1) {
     *puVar10 = *puVar11;
     puVar10 = puVar10 + 1;
     puVar11 = puVar11 + 1;
    }
    if (*(char *)(uVar16 + 0x974) == '\0') {
     *(undefined1 *)((int)&DAT_0000b32f + iVar20) = 1;
    }
    else {
     *(undefined1 *)((int)&DAT_0000b32f + iVar20) = 0;
    }
    (&DAT_0000b303)[iVar20] = 0;
    uVar16 = *(uint *)(uVar16 * 4 + 0x964);
    if (uVar16 == 0) {
     cVar7 = sub_FFF2BE21();
     uVar16 = sub_FFF1B387((int)puVar26,0x10,cVar7);
     if (uVar16 == 0) {
      *puVar23 = 1;
     }
     else {
      *puVar23 = 0;
     }
    }
    else {
     pcVar25 = &DAT_0000b324 + iVar20;
     sub_FFF251DA(pcVar25,uVar16,'\0','\x01',CONCAT13(1,(int3)uVar30));
     sub_FFF28053(pcVar25,'\v',' ','\x04');
     (&DAT_0000b303)[iVar20] = 1;
     cVar7 = sub_FFF2BE21();
     uVar16 = sub_FFF1B387((int)puVar26,0x10,cVar7);
     if (uVar16 == 0) {
      *puVar23 = 2;
     }
     else {
      *puVar23 = 0;
      sub_FFF28053(pcVar25,'\v','.','\t');
     }
    }
   }
   else if (cVar7 == '\t') {
    iVar20 = uVar16 * 0x4e;
    puVar23 = (undefined1 *)(uVar16 * 0x10 + 0x904);
    puVar10 = &DAT_0000b303 + iVar20;
    for (iVar28 = 0x10; iVar28 != 0; iVar28 = iVar28 + -1) {
     *puVar10 = *puVar23;
     puVar10 = puVar10 + 1;
     puVar23 = puVar23 + 1;
    }
    puVar10 = &DAT_0000b313 + iVar20;
    puVar23 = (undefined1 *)(uVar16 * 8 + 0x944);
    for (iVar28 = 8; iVar28 != 0; iVar28 = iVar28 + -1) {
     *puVar10 = *puVar23;
     puVar10 = puVar10 + 1;
     puVar23 = puVar23 + 1;
    }
    cVar7 = sub_FFF2BE21();
    uVar16 = sub_FFF1B387((int)(&DAT_0000b303 + iVar20),0x10,cVar7);
    (&DAT_0000b302)[iVar20] = uVar16 == 0;
   }
   else if (cVar7 == '#') {
    iVar28 = uVar16 * 0x4e;
    pcVar25 = (char *)(uVar16 * 0x10 + 0x904);
    if (*pcVar25 != -1) {
     pcVar2 = &DAT_0000b303 + iVar28;
     for (iVar20 = 0x10; iVar20 != 0; iVar20 = iVar20 + -1) {
      *pcVar2 = *pcVar25;
      pcVar2 = pcVar2 + 1;
      pcVar25 = pcVar25 + 1;
     }
     puVar10 = &DAT_0000b313 + iVar28;
     puVar23 = (undefined1 *)(uVar16 * 8 + 0x944);
     for (iVar20 = 8; iVar20 != 0; iVar20 = iVar20 + -1) {
      *puVar10 = *puVar23;
      puVar10 = puVar10 + 1;
      puVar23 = puVar23 + 1;
     }
     (&DAT_0000b31b)[iVar28] = *(undefined1 *)(uVar16 + 0x964);
     cVar7 = sub_FFF2BE21();
     uVar16 = sub_FFF1B387((int)(&DAT_0000b303 + iVar28),0x10,cVar7);
     (&DAT_0000b302)[iVar28] = uVar16 == 0;
    }
   }
   else if (cVar7 == '\x0e') {
    iVar20 = uVar16 * 0x4e;
    puVar10 = &DAT_0000b302 + iVar20;
    puVar23 = (undefined1 *)(iVar28 + 0x970);
    for (iVar28 = 3; iVar28 != 0; iVar28 = iVar28 + -1) {
     *puVar10 = *puVar23;
     puVar10 = puVar10 + 1;
     puVar23 = puVar23 + 1;
    }
    puVar3 = &DAT_0000b317 + iVar20;
    puVar10 = (undefined1 *)(uVar16 * 9 + 0x94c);
    for (iVar28 = 9; iVar28 != 0; iVar28 = iVar28 + -1) {
     *puVar3 = *puVar10;
     puVar3 = puVar3 + 1;
     puVar10 = puVar10 + 1;
    }
    puVar10 = (undefined1 *)((int)&DAT_0000b304 + iVar20 + 1);
    puVar23 = (undefined1 *)(uVar16 * 0x12 + 0x904);
    for (iVar28 = 0x12; iVar28 != 0; iVar28 = iVar28 + -1) {
     *puVar10 = *puVar23;
     puVar10 = puVar10 + 1;
     puVar23 = puVar23 + 1;
    }
   }
   else if (cVar7 == '\v') {
    iVar20 = uVar16 * 0x4e;
    (&DAT_0000b302)[iVar20] = (char)*(undefined2 *)(uVar16 * 2 + 0x8fc) + '1';
    (&DAT_0000b303)[iVar20] = 0x3a;
    puVar1 = &DAT_0000b304 + uVar16 * 0x27;
    puVar10 = (undefined1 *)(uVar16 * 0xc + 0x904);
    for (iVar28 = 0xd; iVar28 != 0; iVar28 = iVar28 + -1) {
     *(undefined1 *)puVar1 = *puVar10;
     puVar1 = (undefined2 *)((int)puVar1 + 1);
     puVar10 = puVar10 + 1;
    }
    pcVar2 = &DAT_0000b30d + iVar20;
    pcVar25 = &DAT_0000b30c + iVar20;
    iVar28 = 4;
    if ((int)pcVar25 < (int)pcVar2) {
     puVar10 = &DAT_0000b310 + iVar20;
     puVar23 = &DAT_0000b30f + iVar20;
     for (; iVar28 != 0; iVar28 = iVar28 + -1) {
      *puVar10 = *puVar23;
      puVar10 = puVar10 + -1;
      puVar23 = puVar23 + -1;
     }
    }
    else {
     pcVar4 = pcVar2;
     for (; iVar28 != 0; iVar28 = iVar28 + -1) {
      *pcVar4 = *pcVar25;
      pcVar4 = pcVar4 + 1;
      pcVar25 = pcVar25 + 1;
     }
    }
    iVar28 = sub_FFF7B5FB(pcVar2,"    ",4);
    if (iVar28 != 0) {
     (&DAT_0000b30c)[iVar20] = 0x2f;
    }
   }
   else if (cVar7 == '\x1a') {
    sub_FFF27237((char)DAT_00003422 + (char)uVar29,uVar16);
   }
   else if (cVar7 == '\x1d') {
    iVar28 = uVar16 * 0x4e;
    (&DAT_0000b302)[iVar28] = bVar21 + 0x31;
    (&DAT_0000b303)[iVar28] = 0x3a;
    *(undefined1 *)(&DAT_0000b304 + uVar16 * 0x27) = (&DAT_0000c3ab)[uVar16 * 2];
    *(undefined1 *)((int)&DAT_0000b304 + iVar28 + 1) = (&DAT_0000c3ac)[uVar16 * 2];
   }
   else if (cVar7 == '\r') {
    (&DAT_0000b302)[uVar16 * 0x4e] = (char)*(undefined2 *)(uVar16 * 2 + 0x8fc) + '0';
    (&DAT_0000b303)[uVar16 * 0x4e] = 0x3a;
    puVar1 = &DAT_0000b304 + uVar16 * 0x27;
    puVar10 = (undefined1 *)(uVar16 * 0x14 + 0x904);
    for (iVar28 = 0x14; iVar28 != 0; iVar28 = iVar28 + -1) {
     *(undefined1 *)puVar1 = *puVar10;
     puVar1 = (undefined2 *)((int)puVar1 + 1);
     puVar10 = puVar10 + 1;
    }
   }
   else if (cVar7 == '\b') {
    iVar20 = uVar16 * 0x4e;
    cVar7 = sub_FFF2BE21();
    puVar23 = (undefined1 *)(uVar16 * 0x10 + 0x904);
    uVar5 = sub_FFF1B387((int)puVar23,0x10,cVar7);
    (&DAT_0000b302)[iVar20] = uVar5 == 0;
    puVar10 = &DAT_0000b303 + iVar20;
    for (iVar28 = 0x10; iVar28 != 0; iVar28 = iVar28 + -1) {
     *puVar10 = *puVar23;
     puVar10 = puVar10 + 1;
     puVar23 = puVar23 + 1;
    }
    puVar10 = &DAT_0000b315 + iVar20;
    puVar23 = (undefined1 *)(uVar16 * 8 + 0x944);
    for (iVar28 = 8; iVar28 != 0; iVar28 = iVar28 + -1) {
     *puVar10 = *puVar23;
     puVar10 = puVar10 + 1;
     puVar23 = puVar23 + 1;
    }
    (&DAT_0000b322)[iVar20] = 1;
    (&DAT_0000b323)[iVar20] = *(undefined1 *)(uVar16 + 0x964);
    (&DAT_0000b324)[iVar20] = *(undefined1 *)(uVar16 + 0x968);
    puVar10 = &DAT_0000b325 + iVar20;
    puVar23 = (undefined1 *)(uVar16 * 5 + 0x96c);
    for (iVar28 = 5; iVar28 != 0; iVar28 = iVar28 + -1) {
     *puVar10 = *puVar23;
     puVar10 = puVar10 + 1;
     puVar23 = puVar23 + 1;
    }
   }
   else if (cVar7 == '!') {
    iVar28 = uVar16 * 0x4e;
    bVar21 = (char)*(undefined2 *)(uVar16 * 2 + 0x8fc) + 1;
    pcVar25 = &DAT_0000b302 + iVar28;
    *pcVar25 = bVar21 / 10 + 0x30;
    (&DAT_0000b303)[iVar28] = bVar21 % 10 + 0x30;
    *(undefined1 *)(&DAT_0000b304 + uVar16 * 0x27) = 0x3a;
    if (*pcVar25 == '0') {
     *pcVar25 = '\x04';
    }
    if ((&DAT_0000b303)[iVar28] == '0') {
     (&DAT_0000b303)[iVar28] = 0xf;
    }
    puVar10 = (undefined1 *)((int)&DAT_0000b304 + iVar28 + 1);
    puVar23 = (undefined1 *)(uVar16 * 0x17 + 0x904);
    for (iVar28 = 0x17; iVar28 != 0; iVar28 = iVar28 + -1) {
     *puVar10 = *puVar23;
     puVar10 = puVar10 + 1;
     puVar23 = puVar23 + 1;
    }
   }
   else if (cVar7 == '\x1e') {
    pcVar2 = &DAT_0000b223 + uVar16 * 0x19;
    iVar28 = sub_FFF6B59B();
    if (iVar28 != 0) {
     pcVar25 = pcVar2;
     for (iVar28 = 0x14; iVar28 != 0; iVar28 = iVar28 + -1) {
      *pcVar25 = ' ';
      pcVar25 = pcVar25 + 1;
     }
     pcVar25 = &DAT_0001153a + uVar16 * 0x1e;
     if (*pcVar25 != '\0') {
      uVar16 = (uint)(byte)(&DAT_0001154e)[uVar16 * 0x1e];
LAB_fff2f101:
      sub_FFF33178(pcVar2,pcVar25,uVar16);
     }
    }
   }
   else if (cVar7 == '\x1f') {
    pcVar2 = &DAT_0000b223 + uVar16 * 0x19;
    pcVar25 = pcVar2;
    for (iVar28 = 0x14; iVar28 != 0; iVar28 = iVar28 + -1) {
     *pcVar25 = ' ';
     pcVar25 = pcVar25 + 1;
    }
    if ((-1 < DAT_00002110) && (DAT_00011c58 == '\0')) {
     pcVar25 = &DAT_00001360 + uVar16 * 0x30;
     if (*pcVar25 != '\0') {
      uVar16 = (byte)(&DAT_00001374)[uVar16 * 0x30] - 4 & 0xff;
      goto LAB_fff2f101;
     }
    }
   }
   else if (cVar7 == ' ') {
    iVar20 = uVar16 * 0x4e;
    uVar5 = sub_FFF6B617();
    bVar8 = sub_FFF6B750(&local_30,bVar21);
    iVar28 = sub_FFF6B7AA();
    if ((iVar28 != 0) && (((bVar8 || (iVar28 = sub_FFF6B7CF(), iVar28 != 0)) && (uVar5 != 0))))
    {
     pbVar24 = &DAT_0000b303 + iVar20;
     pbVar6 = pbVar24;
     for (iVar28 = 0x13; iVar28 != 0; iVar28 = iVar28 + -1) {
      *pbVar6 = 0x20;
      pbVar6 = pbVar6 + 1;
     }
     pbVar6 = &DAT_000115b2 + uVar16 * 0x15;
     if (*pbVar6 != 0) {
      iVar28 = sub_FFF32F4A(pbVar6,(char *)pbVar24,&DAT_0000b30d + iVar20);
      if (iVar28 == 0) {
       (&DAT_0000b302)[iVar20] = 1;
       uVar5 = 0x13;
       if ((byte)(&DAT_000115c6)[uVar16 * 0x15] - 4 < 0x13) {
        uVar5 = (byte)(&DAT_000115c6)[uVar16 * 0x15] - 4;
       }
       for (; uVar5 != 0; uVar5 = uVar5 - 1) {
        *pbVar24 = *pbVar6;
        pbVar24 = pbVar24 + 1;
        pbVar6 = pbVar6 + 1;
       }
      }
      else {
       (&DAT_0000b302)[iVar20] = 0;
      }
     }
     if (((0 < DAT_00002110) && (bVar8)) && (*(char *)(local_30 + 1) != '\0')) {
      uVar16 = *(uint *)(local_30 + 0x8c);
      if (uVar16 == 0) {
       uVar16 = 1;
      }
      pcVar2 = &DAT_0000b316 + iVar20;
      sub_FFF32E6D(&DAT_0000b326 + iVar20,uVar16,8);
      pcVar25 = pcVar2;
      for (iVar28 = 10; iVar28 != 0; iVar28 = iVar28 + -1) {
       *pcVar25 = ' ';
       pcVar25 = pcVar25 + 1;
      }
      sub_FFF33178(pcVar2,(char *)(local_30 + 2),10);
      puVar23 = &DAT_0000b320 + iVar20;
      sub_FFF28053(pcVar2,'\n','.','\t');
      puVar10 = puVar23;
      for (iVar28 = 6; iVar28 != 0; iVar28 = iVar28 + -1) {
       *puVar10 = 0x20;
       puVar10 = puVar10 + 1;
      }
      puVar10 = (undefined1 *)(local_30 + 0xd);
      for (iVar28 = 6; iVar28 != 0; iVar28 = iVar28 + -1) {
       *puVar23 = *puVar10;
       puVar23 = puVar23 + 1;
       puVar10 = puVar10 + 1;
      }
     }
    }
   }
   else if (cVar7 == '&') {
    iVar20 = uVar16 * 0x4e;
    puVar23 = (undefined1 *)((int)&DAT_0000b304 + iVar20 + 1);
    (&DAT_0000b302)[iVar20] = 0x54;
    (&DAT_0000b303)[iVar20] = bVar21 + 0x31;
    *(undefined1 *)(&DAT_0000b304 + uVar16 * 0x27) = 0x3a;
    puVar10 = puVar23;
    for (iVar28 = 0x10; iVar28 != 0; iVar28 = iVar28 + -1) {
     *puVar10 = 0x20;
     puVar10 = puVar10 + 1;
    }
    pcVar2 = &DAT_0000b315 + iVar20;
    pcVar25 = pcVar2;
    for (iVar28 = 4; iVar28 != 0; iVar28 = iVar28 + -1) {
     *pcVar25 = ' ';
     pcVar25 = pcVar25 + 1;
    }
    iVar28 = uVar16 * 0x18;
    cVar7 = (&DAT_000017a8)[iVar28];
    if (cVar7 == '\x01') {
     puVar10 = &DAT_000017a9 + iVar28;
     for (iVar15 = 0x10; iVar15 != 0; iVar15 = iVar15 + -1) {
      *puVar23 = *puVar10;
      puVar23 = puVar23 + 1;
      puVar10 = puVar10 + 1;
     }
     cVar7 = (&DAT_000017a8)[iVar28];
    }
    if ((cVar7 == '\x01') || (cVar7 == '\x02')) {
     cVar7 = (&DAT_000017ba)[iVar28];
     sub_FFF32E6D(pcVar2,(uint)(byte)((cVar7 == '\0') + (cVar7 != '\0') * cVar7),4);
    }
    else {
     builtin_strncpy(&DAT_0000b315 + iVar20,"-:--",4);
    }
   }
   else if (cVar7 == '\'') {
    if (uVar16 == 0) {
     DAT_0000b223 = 1;
     DAT_0000b224 = DAT_0000c42e;
    }
    else if (uVar16 == 1) {
     DAT_0000b23c = 1;
     DAT_0000b23d = DAT_0000c42f;
    }
    else if (uVar16 == 2) {
     DAT_0000b255 = 0;
     DAT_0000b256 = 1;
    }
   }
   else if (cVar7 == ')') {
    iVar20 = uVar16 * 0x4e;
    (&DAT_0000b302)[iVar20] = *(char *)(uVar16 + 0x904);
    puVar23 = &DAT_0000b303 + iVar20;
    puVar10 = puVar23;
    for (iVar28 = 0x13; iVar28 != 0; iVar28 = iVar28 + -1) {
     *puVar10 = 0x20;
     puVar10 = puVar10 + 1;
    }
    puVar10 = (undefined1 *)(uVar16 * 0x13 + 0x910);
    for (iVar28 = 0x13; iVar28 != 0; iVar28 = iVar28 + -1) {
     *puVar23 = *puVar10;
     puVar23 = puVar23 + 1;
     puVar10 = puVar10 + 1;
    }
    if (*(char *)(uVar16 + 0x904) == '\0') {
     *(undefined2 *)(&DAT_0000b316 + iVar20) = *(undefined2 *)(uVar16 * 2 + 0x908);
    }
   }
  }
  uVar16 = uVar29;
 } while ((int)uVar29 < 4);
 if (DAT_0000c0d9 == 0x33) {
  psVar18 = (short *)((int)&DAT_0000af8b + (uint)local_2c * 3);
  uVar16 = 0;
  do {
   if (*psVar18 == 0x10) break;
   uVar16 = uVar16 + 1 & 0xff;
   psVar18 = (short *)((int)psVar18 + 3);
  } while (uVar16 < 4);
  if (uVar16 < 4) {
   if ((DAT_00011ad4 == '\x01') || (uVar13 = 0x11, DAT_0000c3e3 == '\x01')) {
    uVar13 = 0x12;
   }
   sub_FFF2E6B7(&DAT_0000b221 + uVar16 * 0x19,uVar13);
  }
 }
 sub_FFF2501F(0,&DAT_0000b285);
 if ((((DAT_0000b285 == '\x01') || (DAT_0000b285 == '\x02')) || (DAT_0000b285 == '\x03')) ||
  (DAT_0000b285 == '\x04')) {
  DAT_0000b284 = 0;
  return;
 }
 return;
}

/* @@ 0xFFF2F397 sub_FFF2F397 | 69B | ghidra | callers(1): sub_FFF2E6C3 */
void sub_FFF2F397(char *param_1)
{
 char cVar1;
 char *pcVar2;
 int iVar3;
 cVar1 = DAT_000009df;
 *param_1 = DAT_000009df;
 if ((((cVar1 == '\0') || (cVar1 == '\x05')) || (cVar1 == '\x01')) || (cVar1 == '\x03')) {
  pcVar2 = &DAT_000009e2;
  for (iVar3 = 0x13; param_1 = param_1 + 1, iVar3 != 0; iVar3 = iVar3 + -1) {
   *param_1 = *pcVar2;
   pcVar2 = pcVar2 + 1;
  }
  return;
 }
 if ((cVar1 == '\x02') || (cVar1 == '\x04')) {
  *(undefined2 *)(param_1 + 0x14) = DAT_000009e0;
  pcVar2 = &DAT_000009e2;
  for (iVar3 = 0x13; param_1 = param_1 + 1, iVar3 != 0; iVar3 = iVar3 + -1) {
   *param_1 = *pcVar2;
   pcVar2 = pcVar2 + 1;
  }
 }
 return;
}

/* @@ 0xFFF2F3DC sub_FFF2F3DC | 243B | ghidra | callers(1): sub_FFF2E6C3 */
void sub_FFF2F3DC(uint param_1,ushort param_2)
{
 undefined **ppuVar1;
 int iVar2;
 undefined1 *puVar3;
 ppuVar1 = &PTR_DAT_fff81d1c + (uint)param_2 * 8;
 iVar2 = (param_1 & 0xff) * 0x4e;
 puVar3 = &DAT_0000b302 + iVar2;
 switch((&DAT_fff81d38)[(uint)param_2 * 0x20]) {
 case 3:
  sub_FFF32043(puVar3,ppuVar1);
  return;
 case 4:
  sub_FFF32107(puVar3,ppuVar1);
  return;
 case 5:
  sub_FFF31E34(&DAT_0000b303 + iVar2,0x46,ppuVar1);
  break;
 case 6:
  sub_FFF31E7F(&DAT_0000b303 + iVar2,0x46,ppuVar1);
  break;
 case 7:
  sub_FFF31EE6(&DAT_0000b303 + iVar2,0x46,ppuVar1);
  break;
 case 8:
  sub_FFF31F25(&DAT_0000b303 + iVar2,0x46,ppuVar1);
  break;
 case 9:
  sub_FFF31FD3(&DAT_0000b303 + iVar2,0x46,ppuVar1);
  break;
 case 10:
  sub_FFF32128(&DAT_0000b303 + iVar2,0x46,ppuVar1);
  break;
 case 0xb:
  sub_FFF32222(&DAT_0000b303 + iVar2,0x46,ppuVar1);
  break;
 case 0xc:
  sub_FFF322FB(&DAT_0000b303 + iVar2,0x46,ppuVar1);
  break;
 case 0xd:
  sub_FFF32491(&DAT_0000b303 + iVar2,0x46,param_2);
  break;
 case 0xe:
  sub_FFF32491(&DAT_0000b223 + (param_1 & 0xff) * 0x19,8,param_2);
  return;
 case 0xf:
  sub_FFF3269A(puVar3,10,&DAT_0000b30c + iVar2,param_2);
  return;
 case 0x10:
  sub_FFF327DB(&DAT_0000b303 + iVar2,0x46,puVar3);
  return;
 case 0x11:
  sub_FFF328B1(&DAT_0000b303 + iVar2,0x46);
  break;
 default:
  goto switchD_fff2f41c_default;
 }
 *puVar3 = 1;
switchD_fff2f41c_default:
 return;
}

/* @@ 0xFFF2F4CF sub_FFF2F4CF | 362B | ghidra | callers(0):  */
void sub_FFF2F4CF(void)
{
 undefined2 uVar1;
 ushort uVar2;
 char cVar3;
 undefined1 *puVar4;
 int iVar5;
 int iVar6;
 int iVar7;
 undefined2 *puVar8;
 DAT_0000b1fa = (&DAT_fff81d36)[(uint)DAT_0000341e * 0x20];
 switch(DAT_0000b1fa) {
 case 7:
  sub_FFF2E6B7(&DAT_0000b217,DAT_0000341e);
  sub_FFF2E667(&DAT_0000b219,&DAT_0000b21b,&DAT_0000b221);
  iVar6 = 4;
  puVar8 = (undefined2 *)((int)&DAT_0000af8b + (uint)DAT_00003422 * 3);
  puVar4 = &DAT_0000b21d;
  do {
   uVar1 = *puVar8;
   puVar8 = (undefined2 *)((int)puVar8 + 3);
   *puVar4 = (char)uVar1;
   iVar6 = iVar6 + -1;
   puVar4 = puVar4 + 1;
  } while (iVar6 != 0);
  sub_FFF2501F(0,&DAT_0000b222);
  if (((DAT_0000b222 == '\x01') || (DAT_0000b222 == '\x02')) ||
   ((DAT_0000b222 == '\x03' || (DAT_0000b222 == '\x04')))) {
   DAT_0000b221 = 0;
   return;
  }
  break;
 case 8:
  sub_FFF31D7E();
  return;
 case 9:
  sub_FFF31CBC();
  return;
 case 10:
  sub_FFF31B1B();
  return;
 case 0xb:
  sub_FFF31B98();
  return;
 case 0xc:
  sub_FFF31C17();
  return;
 case 0xd:
  sub_FFF31C77();
  return;
 case 0xe:
  sub_FFF3285B();
  return;
 case 0xf:
  sub_FFF328D1();
  return;
 case 0x10:
  sub_FFF2E6B7(&DAT_0000b217,DAT_0000341e);
  sub_FFF2E667(&DAT_0000b219,&DAT_0000b21b,&DAT_0000b225);
  cVar3 = sub_FFF4B21E((char *)&DAT_0000b154);
  iVar6 = 0;
  iVar7 = 0;
  do {
   puVar8 = (undefined2 *)(&DAT_0000b21d + iVar7);
   if ((int)((uint)DAT_00003422 + iVar6) < 0x41) {
    uVar2 = *(ushort *)((int)&DAT_0000af8b + ((uint)DAT_00003422 + iVar6) * 3);
    if ((uint)uVar2 == (int)cVar3) {
     *puVar8 = DAT_0000b154;
    }
    else {
     sub_FFF4B230((undefined1 *)puVar8,(char)uVar2);
    }
   }
   else {
    for (iVar5 = 2; iVar5 != 0; iVar5 = iVar5 + -1) {
     *(undefined1 *)puVar8 = 0xff;
     puVar8 = (undefined2 *)((int)puVar8 + 1);
    }
   }
   iVar6 = iVar6 + 1;
   iVar7 = iVar7 + 2;
  } while (iVar6 < 4);
  sub_FFF2501F(0,&DAT_0000b226);
  if ((((DAT_0000b226 == '\x01') || (DAT_0000b226 == '\x02')) || (DAT_0000b226 == '\x03')) ||
   (DAT_0000b226 == '\x04')) {
   DAT_0000b225 = 0;
   return;
  }
  break;
 case 0x11:
  sub_FFF32920();
  return;
 }
 return;
}

/* @@ 0xFFF2F639 sub_FFF2F639 | 311B | ghidra | callers(0):  | strings:                   ; NOT USED*;          ;          ; --------  */
void sub_FFF2F639(void)
{
 char *pcVar1;
 undefined1 *puVar2;
 char *pcVar3;
 undefined1 *puVar4;
 int iVar5;
 char acStack_3c [20];
 char acStack_28 [12];
 undefined1 auStack_1c [12];
 pcVar1 = acStack_3c;
 pcVar3 = "                  ";
 for (iVar5 = 0x13; iVar5 != 0; iVar5 = iVar5 + -1) {
  *pcVar1 = *pcVar3;
  pcVar1 = pcVar1 + 1;
  pcVar3 = pcVar3 + 1;
 }
 pcVar3 = "NOT USED*";
 pcVar1 = acStack_28;
 for (iVar5 = 10; iVar5 != 0; iVar5 = iVar5 + -1) {
  *pcVar1 = *pcVar3;
  pcVar1 = pcVar1 + 1;
  pcVar3 = pcVar3 + 1;
 }
 puVar4 = &DAT_fff9ece8;
 puVar2 = auStack_1c;
 for (iVar5 = 9; iVar5 != 0; iVar5 = iVar5 + -1) {
  *puVar2 = *puVar4;
  puVar2 = puVar2 + 1;
  puVar4 = puVar4 + 1;
 }
 sub_FFF3E934();
 sub_FFF3EA12();
 puVar2 = &DAT_00000970;
 puVar4 = &aUr_0;
 for (iVar5 = 3; iVar5 != 0; iVar5 = iVar5 + -1) {
  *puVar2 = *puVar4;
  puVar2 = puVar2 + 1;
  puVar4 = puVar4 + 1;
 }
 sub_FFF4F9E4(&DAT_00000904);
 DAT_00000914 = 0x2020;
 sub_FFF57B6D(auStack_1c,&DAT_0000d5d0);
 pcVar1 = acStack_3c;
 pcVar3 = acStack_3c;
 puVar2 = &DAT_0000094c;
 puVar4 = auStack_1c;
 for (iVar5 = 9; iVar5 != 0; iVar5 = iVar5 + -1) {
  *puVar2 = *puVar4;
  puVar2 = puVar2 + 1;
  puVar4 = puVar4 + 1;
 }
 puVar2 = &DAT_00000973;
 puVar4 = &aR1;
 for (iVar5 = 3; iVar5 != 0; iVar5 = iVar5 + -1) {
  *puVar2 = *puVar4;
  puVar2 = puVar2 + 1;
  puVar4 = puVar4 + 1;
 }
 puVar2 = &DAT_00000976;
 puVar4 = &aR2;
 for (iVar5 = 3; iVar5 != 0; iVar5 = iVar5 + -1) {
  *puVar2 = *puVar4;
  puVar2 = puVar2 + 1;
  puVar4 = puVar4 + 1;
 }
 if (((DAT_0000d3be & 0x40) == 0) && ((DAT_0000d5c6 & 6) != 0)) {
  sub_FFF4FA1A(&DAT_00000916);
  sub_FFF4FA50(&DAT_00000928);
  sub_FFF57B6D(auStack_1c,&DAT_0000d5d7);
  puVar2 = &DAT_00000955;
  puVar4 = auStack_1c;
  for (iVar5 = 9; iVar5 != 0; iVar5 = iVar5 + -1) {
   *puVar2 = *puVar4;
   puVar2 = puVar2 + 1;
   puVar4 = puVar4 + 1;
  }
  sub_FFF57B6D(auStack_1c,&DAT_0000d5de);
  puVar2 = &DAT_0000095e;
  puVar4 = auStack_1c;
  for (iVar5 = 9; iVar5 != 0; iVar5 = iVar5 + -1) {
   *puVar2 = *puVar4;
   puVar2 = puVar2 + 1;
   puVar4 = puVar4 + 1;
  }
  iVar5 = sub_FFF7B5FB(&DAT_0000095e,"         ",9);
  if (iVar5 == 0) {
   pcVar1 = &DAT_0000095e;
   pcVar3 = acStack_28;
   for (iVar5 = 9; iVar5 != 0; iVar5 = iVar5 + -1) {
    *pcVar1 = *pcVar3;
    pcVar1 = pcVar1 + 1;
    pcVar3 = pcVar3 + 1;
   }
  }
 }
 else {
  puVar2 = &DAT_00000916;
  for (iVar5 = 0x12; iVar5 != 0; iVar5 = iVar5 + -1) {
   *puVar2 = *pcVar1;
   puVar2 = puVar2 + 1;
   pcVar1 = pcVar1 + 1;
  }
  puVar2 = &DAT_00000928;
  for (iVar5 = 0x12; iVar5 != 0; iVar5 = iVar5 + -1) {
   *puVar2 = *pcVar3;
   puVar2 = puVar2 + 1;
   pcVar3 = pcVar3 + 1;
  }
  pcVar1 = &DAT_00000955;
  pcVar3 = "-------- ";
  for (iVar5 = 9; iVar5 != 0; iVar5 = iVar5 + -1) {
   *pcVar1 = *pcVar3;
   pcVar1 = pcVar1 + 1;
   pcVar3 = pcVar3 + 1;
  }
  pcVar1 = &DAT_0000095e;
  pcVar3 = "-------- ";
  for (iVar5 = 9; iVar5 != 0; iVar5 = iVar5 + -1) {
   *pcVar1 = *pcVar3;
   pcVar1 = pcVar1 + 1;
   pcVar3 = pcVar3 + 1;
  }
 }
 sub_FFF2E6C3();
 return;
}

/* @@ 0xFFF2F770 sub_FFF2F770 | 7B | ghidra | callers(0):  */
void sub_FFF2F770(void)
{
 sub_FFF4BF3A();
 sub_FFF2E6C3();
 return;
}

/* @@ 0xFFF2F777 sub_FFF2F777 | 156B | ghidra | callers(2): sub_FFF3006C, sub_FFF30325 */
void sub_FFF2F777(undefined1 *param_1)
{
 undefined1 *puVar1;
 char cVar3;
 uint uVar2;
 undefined1 *puVar4;
 int iVar5;
 undefined1 *puVar6;
 undefined1 *puVar7;
 puVar6 = param_1 + 0x13;
 puVar1 = puVar6;
 for (iVar5 = 0xd; iVar5 != 0; iVar5 = iVar5 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 puVar7 = param_1 + 1;
 puVar1 = puVar7;
 for (iVar5 = 0x12; iVar5 != 0; iVar5 = iVar5 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 if ((DAT_0000d665 & 0x80) == 0) {
  puVar4 = &DAT_000034a6;
  puVar1 = puVar6;
  for (iVar5 = 0xc; iVar5 != 0; iVar5 = iVar5 + -1) {
   *puVar1 = *puVar4;
   puVar1 = puVar1 + 1;
   puVar4 = puVar4 + 1;
  }
  cVar3 = sub_FFF2BE21();
  uVar2 = sub_FFF1B387((int)puVar6,0xc,cVar3);
  if (8 < uVar2) {
   puVar1 = param_1 + 0x1c;
   puVar6 = param_1 + 0x1b;
   iVar5 = 4;
   if ((int)puVar6 < (int)puVar1) {
    puVar1 = param_1 + 0x1f;
    puVar6 = param_1 + 0x1e;
    for (; iVar5 != 0; iVar5 = iVar5 + -1) {
     *puVar1 = *puVar6;
     puVar1 = puVar1 + -1;
     puVar6 = puVar6 + -1;
    }
   }
   else {
    for (; iVar5 != 0; iVar5 = iVar5 + -1) {
     *puVar1 = *puVar6;
     puVar1 = puVar1 + 1;
     puVar6 = puVar6 + 1;
    }
   }
   param_1[0x1b] = 0x2f;
  }
  puVar6 = &DAT_0000d61d;
  puVar1 = puVar7;
  for (iVar5 = 0x12; iVar5 != 0; iVar5 = iVar5 + -1) {
   *puVar1 = *puVar6;
   puVar1 = puVar1 + 1;
   puVar6 = puVar6 + 1;
  }
  cVar3 = sub_FFF2BE21();
  uVar2 = sub_FFF1B387((int)puVar7,0x12,cVar3);
  if (uVar2 == 0) {
   *param_1 = 1;
   return;
  }
  *param_1 = (char)DAT_0000d61a == '\0';
 }
 return;
}

/* @@ 0xFFF2F813 sub_FFF2F813 | 104B | ghidra | callers(2): sub_FFF3006C, sub_FFF30325 */
void sub_FFF2F813(undefined1 *param_1)
{
 undefined1 *puVar1;
 char cVar3;
 uint uVar2;
 int iVar4;
 undefined1 *puVar5;
 undefined1 *puVar6;
 puVar5 = param_1 + 0x13;
 puVar1 = puVar5;
 for (iVar4 = 0xd; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 puVar6 = param_1 + 1;
 puVar1 = puVar6;
 for (iVar4 = 0x12; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 if ((DAT_0000d665 & 0x40) == 0) {
  puVar1 = &DAT_000034c2;
  for (iVar4 = 8; iVar4 != 0; iVar4 = iVar4 + -1) {
   *puVar5 = *puVar1;
   puVar5 = puVar5 + 1;
   puVar1 = puVar1 + 1;
  }
  puVar5 = &DAT_0000d62f;
  puVar1 = puVar6;
  for (iVar4 = 0x12; iVar4 != 0; iVar4 = iVar4 + -1) {
   *puVar1 = *puVar5;
   puVar1 = puVar1 + 1;
   puVar5 = puVar5 + 1;
  }
  cVar3 = sub_FFF2BE21();
  uVar2 = sub_FFF1B387((int)puVar6,0x12,cVar3);
  if (uVar2 == 0) {
   *param_1 = 1;
   return;
  }
  *param_1 = (char)DAT_0000d61a == '\0';
 }
 return;
}

/* @@ 0xFFF2F87B sub_FFF2F87B | 202B | ghidra | callers(1): sub_FFF30325 */
void sub_FFF2F87B(undefined1 *param_1,undefined1 *param_2)
{
 undefined1 *puVar1;
 char cVar3;
 uint uVar2;
 int iVar4;
 undefined1 *puVar5;
 undefined1 *puVar6;
 undefined1 *puVar7;
 undefined1 *puVar8;
 puVar5 = param_1 + 0x13;
 puVar1 = puVar5;
 for (iVar4 = 0xd; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 puVar6 = param_1 + 1;
 puVar1 = puVar6;
 for (iVar4 = 0x12; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 puVar8 = param_2 + 0x13;
 puVar1 = puVar8;
 for (iVar4 = 0xd; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 puVar7 = param_2 + 1;
 puVar1 = puVar7;
 for (iVar4 = 0x12; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 if ((DAT_0000d665 & 0x20) == 0) {
  puVar1 = &DAT_000034b2;
  for (iVar4 = 8; iVar4 != 0; iVar4 = iVar4 + -1) {
   *puVar5 = *puVar1;
   puVar5 = puVar5 + 1;
   puVar1 = puVar1 + 1;
  }
  puVar5 = &DAT_0000d641;
  puVar1 = puVar6;
  for (iVar4 = 0x12; iVar4 != 0; iVar4 = iVar4 + -1) {
   *puVar1 = *puVar5;
   puVar1 = puVar1 + 1;
   puVar5 = puVar5 + 1;
  }
  cVar3 = sub_FFF2BE21();
  uVar2 = sub_FFF1B387((int)puVar6,0x12,cVar3);
  if (uVar2 == 0) {
   *param_1 = 1;
  }
  else {
   *param_1 = (char)DAT_0000d61a == '\0';
  }
 }
 if ((DAT_0000d665 & 0x10) == 0) {
  puVar1 = &DAT_000034ba;
  for (iVar4 = 8; iVar4 != 0; iVar4 = iVar4 + -1) {
   *puVar8 = *puVar1;
   puVar8 = puVar8 + 1;
   puVar1 = puVar1 + 1;
  }
  puVar5 = &DAT_0000d653;
  puVar1 = puVar7;
  for (iVar4 = 0x12; iVar4 != 0; iVar4 = iVar4 + -1) {
   *puVar1 = *puVar5;
   puVar1 = puVar1 + 1;
   puVar5 = puVar5 + 1;
  }
  cVar3 = sub_FFF2BE21();
  uVar2 = sub_FFF1B387((int)puVar7,0x12,cVar3);
  if (uVar2 == 0) {
   *param_2 = 1;
   return;
  }
  *param_2 = (char)DAT_0000d61a == '\0';
 }
 return;
}

/* @@ 0xFFF2F945 sub_FFF2F945 | 60B | ghidra | callers(2): sub_FFF3006C, sub_FFF30325 */
void sub_FFF2F945(undefined2 *param_1)
{
 *param_1 = 0x3230;
 sub_FFF1ACD2((char *)(param_1 + 1),&DAT_000034d0,1);
 *(undefined1 *)(param_1 + 2) = 0x2f;
 sub_FFF1ACD2((char *)((int)param_1 + 5),&DAT_000034cf,1);
 *(undefined1 *)((int)param_1 + 7) = 0x2f;
 sub_FFF1ACD2((char *)(param_1 + 4),&DAT_000034ce,1);
 return;
}

/* @@ 0xFFF2F981 sub_FFF2F981 | 68B | ghidra | callers(2): sub_FFF3006C, sub_FFF30325 */
void sub_FFF2F981(char *param_1,char param_2)
{
 sub_FFF1ACD2(param_1,&DAT_000034d1,1);
 if (*param_1 == '0') {
  *param_1 = ' ';
 }
 param_1[2] = ':';
 sub_FFF1ACD2(param_1 + 3,&DAT_000034d2,1);
 if (param_2 != '\0') {
  param_1[5] = ':';
  sub_FFF1ACD2(param_1 + 6,&DAT_000034d3,1);
 }
 return;
}

/* @@ 0xFFF2F9C5 sub_FFF2F9C5 | 119B | ghidra | callers(10): sub_FFF11420, sub_FFF30325, sub_FFF30996, sub_FFF30BDD, sub_FFF31101 */
void sub_FFF2F9C5(char *param_1,byte *param_2,char param_3)
{
 int iVar1;
 char *pcVar2;
 char acStack_28 [12];
 char acStack_1c [5];
 undefined1 local_17;
 undefined1 local_14;
 iVar1 = sub_FFF7B5FB((char *)param_2,(char *)&DAT_fff9c897,4);
 sub_FFF5B952(acStack_28,param_2);
 sub_FFF560FE(acStack_1c,acStack_28,param_3,iVar1 == 0);
 acStack_1c[2] = 0x13;
 if (param_3 == '\0') {
  local_17 = 0x2e;
  local_14 = 0x27;
 }
 else {
  local_17 = 0x27;
  local_14 = 0x22;
 }
 sub_FFF28053(acStack_1c,'\n','0','\x0f');
 if (iVar1 == 0) {
  sub_FFF28053(acStack_1c,'\n','-','\x14');
 }
 pcVar2 = acStack_1c;
 for (iVar1 = 10; iVar1 != 0; iVar1 = iVar1 + -1) {
  *param_1 = *pcVar2;
  param_1 = param_1 + 1;
  pcVar2 = pcVar2 + 1;
 }
 return;
}

/* @@ 0xFFF2FA3C sub_FFF2FA3C | 119B | ghidra | callers(10): sub_FFF11420, sub_FFF30325, sub_FFF30996, sub_FFF30BDD, sub_FFF31101 */
void sub_FFF2FA3C(byte *param_1,byte *param_2,char param_3)
{
 int iVar1;
 byte *pbVar2;
 byte abStack_28 [12];
 byte abStack_1c [6];
 undefined1 local_16;
 undefined1 local_13;
 iVar1 = sub_FFF7B5FB((char *)param_2,(char *)&DAT_fff9c897,4);
 sub_FFF5B8E1((char *)abStack_28,param_2);
 sub_FFF56285(abStack_1c,abStack_28,param_3,iVar1 == 0);
 abStack_1c[3] = 0x13;
 if (param_3 == '\0') {
  local_16 = 0x2e;
  local_13 = 0x27;
 }
 else {
  local_16 = 0x27;
  local_13 = 0x22;
 }
 sub_FFF28053((char *)abStack_1c,'\v','0','\x0f');
 if (iVar1 == 0) {
  sub_FFF28053((char *)abStack_1c,'\v','-','\x14');
 }
 pbVar2 = abStack_1c;
 for (iVar1 = 0xb; iVar1 != 0; iVar1 = iVar1 + -1) {
  *param_1 = *pbVar2;
  param_1 = param_1 + 1;
  pbVar2 = pbVar2 + 1;
 }
 return;
}

/* @@ 0xFFF2FAB3 sub_FFF2FAB3 | 90B | ghidra | callers(6): sub_FFF30325, sub_FFF30996, sub_FFF30BDD, sub_FFF31101, sub_FFF312EB */
void sub_FFF2FAB3(char *param_1,byte *param_2,byte *param_3)
{
 int iVar1;
 char acStack_24 [12];
 char acStack_18 [12];
 iVar1 = sub_FFF7B5FB((char *)param_2,(char *)&DAT_fff9c897,4);
 if (iVar1 != 0) {
  iVar1 = sub_FFF7B5FB((char *)param_3,(char *)&DAT_fff9c897,4);
  if (iVar1 != 0) {
   sub_FFF5B952(acStack_24,param_2);
   sub_FFF5B8E1(acStack_18,param_3);
   sub_FFF5BE97(param_1,acStack_24,acStack_18);
   return;
  }
 }
 for (iVar1 = 6; iVar1 != 0; iVar1 = iVar1 + -1) {
  *param_1 = '\x14';
  param_1 = param_1 + 1;
 }
 return;
}

/* @@ 0xFFF2FB0D sub_FFF2FB0D | 458B | ghidra | callers(7): sub_FFF11420, sub_FFF30325, sub_FFF306E7, sub_FFF30BDD, sub_FFF31101 */
uint sub_FFF2FB0D(char *param_1,undefined *param_2,char param_3,byte param_4,undefined4 param_5)
{
 char *pcVar1;
 int iVar2;
 undefined2 *puVar3;
 undefined *puVar4;
 char cVar5;
 uint uVar6;
 uint uVar7;
 uint uVar8;
 byte abStack_2c [4];
 char local_28 [4];
 char local_24;
 char local_23;
 uVar8 = 0;
 cVar5 = (1 < param_4) + (1 >= param_4) * param_4;
 uVar6 = 0;
 pcVar1 = param_1;
 for (iVar2 = 7; iVar2 != 0; iVar2 = iVar2 + -1) {
  *pcVar1 = ' ';
  pcVar1 = pcVar1 + 1;
 }
 if (param_3 == '\0') {
  pcVar1 = param_1;
  for (iVar2 = 5; iVar2 != 0; iVar2 = iVar2 + -1) {
   *pcVar1 = '\x14';
   pcVar1 = pcVar1 + 1;
  }
  puVar3 = &aMl;
  if (cVar5 == '\0') {
   puVar3 = &aKm;
  }
  *(undefined2 *)(param_1 + 5) = *puVar3;
  uVar6 = 7;
  goto LAB_fff2fcd2;
 }
 if (param_2 == (undefined *)((int)&vec_Reset + 3)) goto LAB_fff2fcd2;
 if (param_5._1_1_ == '\0') {
LAB_fff2fbc9:
  puVar4 = (undefined *)((uint)param_2 / 100);
  if (cVar5 == '\x01') {
   puVar4 = (undefined *)sub_FFF1B592((uint)puVar4,0xffffffff,'\0','\x02');
  }
  if (((param_5._0_1_ == '\x01') && (puVar4 < &DAT_0000270b)) ||
   ((param_5._0_1_ == '\x02' && (puVar4 < (undefined *)0x3e3)))) {
   sub_FFF1AA0A((int)abStack_2c,(uint)(puVar4 + 5) / 10,3);
   sub_FFF1ACD2(local_28,abStack_2c,3);
   *param_1 = local_28[3];
   uVar7 = (uint)(local_28[3] != '0');
   param_1[uVar7] = local_24;
   param_1[uVar7 + 1] = '.';
   param_1[uVar7 + 2] = local_23;
   uVar7 = uVar7 + 3;
LAB_fff2fc8f:
   pcVar1 = param_1 + uVar7;
  }
  else {
   if ((undefined *)0x98964d < puVar4) {
    pcVar1 = param_1;
    for (iVar2 = 5; iVar2 != 0; iVar2 = iVar2 + -1) {
     *pcVar1 = '*';
     pcVar1 = pcVar1 + 1;
    }
    uVar7 = 5;
    goto LAB_fff2fc8f;
   }
   sub_FFF1AA0A((int)abStack_2c,(uint)(puVar4 + 0x32) / 100,3);
   sub_FFF1ACD2(local_28,abStack_2c,3);
   for (; (uVar8 = uVar8 & 0xff, uVar8 < 5 && (local_28[uVar8] == '0')); uVar8 = uVar8 + 1) {
   }
   while( true ) {
    uVar7 = uVar6 & 0xff;
    pcVar1 = param_1 + uVar7;
    if (5 < uVar8) break;
    *pcVar1 = local_28[uVar8];
    uVar8 = uVar8 + 1 & 0xff;
    uVar6 = uVar7 + 1;
   }
  }
  sub_FFF28053(param_1,(char)uVar7,'0','\x0f');
  puVar3 = &aMl;
  if (cVar5 == '\0') {
   puVar3 = &aKm;
  }
 }
 else {
  puVar4 = sub_FFF4A8A1((uint)param_2);
  if ((cVar5 != '\0') || ((undefined *)0x270a < param_2)) {
   if ((cVar5 != '\x01') || ((undefined *)((int)&DAT_00001498 + 3U) <= puVar4))
   goto LAB_fff2fbc9;
   param_2 = puVar4;
  }
  sub_FFF1AA0A((int)abStack_2c,(uint)(param_2 + 5) / 10,3);
  sub_FFF1ACD2(local_28,abStack_2c,3);
  for (; (uVar8 = uVar8 & 0xff, uVar8 < 5 && (local_28[uVar8] == '0')); uVar8 = uVar8 + 1) {
  }
  while( true ) {
   uVar7 = uVar6 & 0xff;
   pcVar1 = param_1 + uVar7;
   if (5 < uVar8) break;
   *pcVar1 = local_28[uVar8];
   uVar8 = uVar8 + 1 & 0xff;
   uVar6 = uVar7 + 1;
  }
  sub_FFF28053(param_1,(char)uVar6,'0','\x0f');
  puVar3 = &aFt_0;
  if (cVar5 == '\0') {
   *pcVar1 = 'm';
   uVar6 = uVar7 + 1;
   goto LAB_fff2fcd2;
  }
 }
 *(undefined2 *)pcVar1 = *puVar3;
 uVar6 = uVar7 + 2;
LAB_fff2fcd2:
 return uVar6 & 0xff;
}

/* @@ 0xFFF2FCD7 sub_FFF2FCD7 | 122B | ghidra | callers(3): sub_FFF30325, sub_FFF30996, sub_FFF30BDD */
uint sub_FFF2FCD7(char *param_1,uint param_2)
{
 char *pcVar1;
 int iVar2;
 uint uVar3;
 uint uVar4;
 byte abStack_14 [4];
 char acStack_10 [4];
 uVar4 = 0;
 pcVar1 = param_1;
 for (iVar2 = 4; iVar2 != 0; iVar2 = iVar2 + -1) {
  *pcVar1 = ' ';
  pcVar1 = pcVar1 + 1;
 }
 if ((param_2 & 0xffff) == 0xffff) {
  pcVar1 = param_1;
  for (iVar2 = 3; iVar2 != 0; iVar2 = iVar2 + -1) {
   *pcVar1 = '\x14';
   pcVar1 = pcVar1 + 1;
  }
  uVar4 = 3;
 }
 else {
  sub_FFF1A9E2(abStack_14,param_2 & 0xffff);
  sub_FFF1ACD2(acStack_10,abStack_14,2);
  uVar3 = 1;
  do {
   if (acStack_10[uVar3] != '0') break;
   uVar3 = uVar3 + 1 & 0xff;
  } while (uVar3 < 3);
  for (; uVar3 < 4; uVar3 = uVar3 + 1 & 0xff) {
   param_1[uVar4 & 0xff] = acStack_10[uVar3];
   uVar4 = (uVar4 & 0xff) + 1;
  }
 }
 param_1[uVar4 & 0xff] = '\x13';
 sub_FFF28053(param_1,'\x04','0','\x0f');
 return (uVar4 & 0xff) + 1 & 0xff;
}

/* @@ 0xFFF2FD51 sub_FFF2FD51 | 277B | ghidra | callers(3): sub_FFF30325, sub_FFF30996, sub_FFF30BDD | strings: km/h; knot */
uint sub_FFF2FD51(char *param_1,uint param_2,byte param_3)
{
 char *pcVar1;
 undefined *puVar2;
 char *pcVar3;
 int iVar4;
 undefined4 *puVar5;
 char cVar6;
 uint uVar7;
 uint uVar8;
 byte abStack_20 [4];
 char local_1c [4];
 char local_18;
 char local_17;
 puVar2 = (undefined *)(param_2 & 0xffff);
 uVar8 = 0;
 uVar7 = 0;
 pcVar1 = param_1;
 for (iVar4 = 8; iVar4 != 0; iVar4 = iVar4 + -1) {
  *pcVar1 = ' ';
  pcVar1 = pcVar1 + 1;
 }
 cVar6 = (2 < param_3) * '\x02' + (2 >= param_3) * param_3;
 if (puVar2 == (undefined *)0xffff) {
  pcVar1 = param_1;
  for (iVar4 = 4; iVar4 != 0; iVar4 = iVar4 + -1) {
   *pcVar1 = '\x14';
   pcVar1 = pcVar1 + 1;
  }
LAB_fff2fe2b:
  uVar7 = 4;
LAB_fff2fe2d:
  pcVar1 = param_1 + uVar7;
 }
 else {
  if (cVar6 == '\0') {
   puVar2 = (undefined *)sub_FFF1B592((uint)puVar2,0xffff,'\x01','\0');
  }
  if (cVar6 == '\x01') {
   puVar2 = (undefined *)sub_FFF1B592((uint)puVar2,0xffff,'\x01','\x02');
  }
  sub_FFF1AA0A((int)abStack_20,(uint)puVar2,3);
  sub_FFF1ACD2(local_1c,abStack_20,3);
  if (puVar2 < (undefined *)0x3e8) {
   *param_1 = local_1c[3];
   uVar7 = (uint)(local_1c[3] != '0');
   param_1[uVar7] = local_18;
   param_1[uVar7 + 1] = '.';
   param_1[uVar7 + 2] = local_17;
   uVar7 = uVar7 + 3;
   goto LAB_fff2fe2d;
  }
  if (&DAT_0001869f < puVar2) {
   pcVar1 = param_1;
   for (iVar4 = 4; iVar4 != 0; iVar4 = iVar4 + -1) {
    *pcVar1 = '*';
    pcVar1 = pcVar1 + 1;
   }
   goto LAB_fff2fe2b;
  }
  for (; (uVar8 = uVar8 & 0xff, uVar8 < 4 && (local_1c[uVar8] == '0')); uVar8 = uVar8 + 1) {
  }
  while( true ) {
   uVar7 = uVar7 & 0xff;
   pcVar1 = param_1 + uVar7;
   if (4 < uVar8) break;
   *pcVar1 = local_1c[uVar8];
   uVar8 = uVar8 + 1 & 0xff;
   uVar7 = uVar7 + 1;
  }
 }
 if (cVar6 == '\0') {
  puVar5 = &aKmH;
 }
 else {
  if (cVar6 == '\x01') {
   pcVar3 = "mph";
   for (iVar4 = 3; iVar4 != 0; iVar4 = iVar4 + -1) {
    *pcVar1 = *pcVar3;
    pcVar1 = pcVar1 + 1;
    pcVar3 = pcVar3 + 1;
   }
   goto LAB_fff2fe52;
  }
  puVar5 = &aKnot;
 }
 *(undefined4 *)pcVar1 = *puVar5;
LAB_fff2fe52:
 sub_FFF28053(param_1,'\b','0','\x0f');
 return uVar7 + 4 & 0xff;
}

/* @@ 0xFFF2FE66 sub_FFF2FE66 | 231B | ghidra | callers(7): sub_FFF11420, sub_FFF30325, sub_FFF30996, sub_FFF30BDD, sub_FFF315A4 */
uint sub_FFF2FE66(char *param_1,undefined *param_2,byte param_3,char param_4)
{
 char *pcVar1;
 int iVar2;
 undefined *puVar3;
 char cVar4;
 uint uVar5;
 uint uVar6;
 bool bVar7;
 byte abStack_28 [4];
 char local_24 [8];
 pcVar1 = param_1;
 for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
  *pcVar1 = ' ';
  pcVar1 = pcVar1 + 1;
 }
 cVar4 = (1 < param_3) + (1 >= param_3) * param_3;
 if (param_2 == (undefined *)0x7fffffff) {
  pcVar1 = param_1;
  for (iVar2 = 6; iVar2 != 0; iVar2 = iVar2 + -1) {
   *pcVar1 = '\x14';
   pcVar1 = pcVar1 + 1;
  }
 }
 else {
  bVar7 = (int)param_2 < 0;
  if (bVar7) {
   param_2 = (undefined *)-(int)param_2;
   *param_1 = '\x14';
  }
  uVar6 = (uint)bVar7;
  uVar5 = (uint)bVar7;
  if (cVar4 == '\0') {
   param_2 = sub_FFF4A8FB((uint)param_2);
  }
  puVar3 = (undefined *)((uint)(param_2 + 5) / 10);
  sub_FFF1AA0A((int)abStack_28,(uint)puVar3,3);
  sub_FFF1ACD2(local_24,abStack_28,3);
  if (((!bVar7) && (puVar3 <= &DAT_000f423f)) || ((bVar7 && (puVar3 < &DAT_000186a0)))) {
   if (param_4 != '\0') {
    for (; (uVar5 = uVar5 & 0xff, uVar5 < 5 && (local_24[uVar5] == '0')); uVar5 = uVar5 + 1) {
    }
   }
   while( true ) {
    uVar6 = uVar6 & 0xff;
    pcVar1 = param_1 + uVar6;
    if (5 < uVar5) break;
    *pcVar1 = local_24[uVar5];
    uVar5 = uVar5 + 1 & 0xff;
    uVar6 = uVar6 + 1;
   }
   goto LAB_fff2ff25;
  }
  pcVar1 = param_1;
  for (iVar2 = 6; iVar2 != 0; iVar2 = iVar2 + -1) {
   *pcVar1 = '*';
   pcVar1 = pcVar1 + 1;
  }
 }
 uVar6 = 6;
 pcVar1 = param_1 + 6;
LAB_fff2ff25:
 if (cVar4 == '\0') {
  *pcVar1 = 'm';
 }
 else {
  pcVar1[0] = 'f';
  pcVar1[1] = 't';
 }
 sub_FFF28053(param_1,'\b','0','\x0f');
 return uVar6 + 2 & 0xff;
}

/* @@ 0xFFF2FF4D sub_FFF2FF4D | 96B | ghidra | callers(2): sub_FFF30325, sub_FFF30BDD */
int sub_FFF2FF4D(char *param_1,byte param_2)
{
 char *pcVar1;
 int iVar2;
 char cVar3;
 uint uVar4;
 uVar4 = (uint)param_2;
 pcVar1 = param_1;
 for (iVar2 = 2; iVar2 != 0; iVar2 = iVar2 + -1) {
  *pcVar1 = ' ';
  pcVar1 = pcVar1 + 1;
 }
 if ((uVar4 == 0xff) || (uVar4 == 0)) {
  for (iVar2 = 2; iVar2 != 0; iVar2 = iVar2 + -1) {
   *param_1 = '-';
   param_1 = param_1 + 1;
  }
  iVar2 = 2;
 }
 else if (uVar4 < 0x11) {
  iVar2 = uVar4 - 1;
  cVar3 = (char)(iVar2 / 10) + '0';
  *param_1 = cVar3;
  uVar4 = (uint)(cVar3 != '0');
  param_1[uVar4] = (char)iVar2 + (char)(iVar2 / 10) * -10 + '0';
  iVar2 = uVar4 + 1;
 }
 else {
  *param_1 = param_2 + 0x30;
  iVar2 = 1;
 }
 return iVar2;
}

/* @@ 0xFFF2FFAD sub_FFF2FFAD | 191B | ghidra | callers(3): sub_FFF11420, sub_FFF30325, sub_FFF30BDD | strings: (--:--) */
void sub_FFF2FFAD(char *param_1,int param_2)
{
 char cVar1;
 char *pcVar2;
 int iVar3;
 char *pcVar4;
 undefined2 in_stack_ffffffe2;
 byte local_1c [4];
 undefined1 local_18;
 undefined1 local_17;
 byte abStack_14 [3];
 byte bStack_11;
 byte bStack_10;
 byte abStack_f [3];
 cVar1 = *(char *)(param_2 + 3);
 local_1c[0] = 1;
 local_1c[1] = 1;
 local_1c[2] = 0x32;
 local_1c[3] = *(undefined1 *)(param_2 + 1);
 local_18 = *(undefined1 *)(param_2 + 2);
 local_17 = *(undefined1 *)(param_2 + 3);
 sub_FFF5CBFC(abStack_14,&bStack_11,local_1c,local_1c + 3,
       CONCAT22(DAT_0000c338 * 5,in_stack_ffffffe2));
 if ((*(char *)(param_2 + 1) == -1) || (*(char *)(param_2 + 2) == -1)) {
  pcVar2 = "(--:--)";
  for (iVar3 = 7; iVar3 != 0; iVar3 = iVar3 + -1) {
   *param_1 = *pcVar2;
   param_1 = param_1 + 1;
   pcVar2 = pcVar2 + 1;
  }
  return;
 }
 pcVar2 = param_1 + 1;
 *param_1 = '(';
 sub_FFF1ACD2(pcVar2,&bStack_11,1);
 if (*pcVar2 == '0') {
  pcVar4 = param_1 + 2;
  *pcVar2 = param_1[2];
 }
 else {
  pcVar4 = param_1 + 3;
 }
 *pcVar4 = ':';
 sub_FFF1ACD2(pcVar4 + 1,&bStack_10,1);
 pcVar2 = pcVar4 + 3;
 if (cVar1 != -1) {
  *pcVar2 = ':';
  sub_FFF1ACD2(pcVar4 + 4,abStack_f,1);
  pcVar2 = pcVar4 + 6;
 }
 *pcVar2 = ')';
 sub_FFF28053(param_1,'\n','0','\x0f');
 return;
}

/* @@ 0xFFF3006C sub_FFF3006C | 697B | ghidra | callers(0):  | strings: RX  :; ----/--/-- --:------ */
void sub_FFF3006C(void)
{
 bool bVar1;
 char *pcVar2;
 undefined1 *puVar3;
 char cVar6;
 uint uVar4;
 uint uVar5;
 char *pcVar7;
 undefined1 *puVar8;
 int iVar9;
 byte bVar10;
 bool bVar11;
 undefined4 uVar12;
 sub_FFF2E6B7(&DAT_0000b217,DAT_0000c0d9 + -0x25);
 bVar1 = false;
 DAT_0000b21e = DAT_0000d61a._0_1_ + '\x01';
 DAT_0000b21f._0_1_ = sub_FFF59FB1();
 sub_FFF2649D(&DAT_0000b219,DAT_0000c33a);
 pcVar2 = &DAT_0000b221;
 bVar10 = DAT_0000d61a._0_1_ + 1;
 pcVar7 = "RX  :";
 for (iVar9 = 5; iVar9 != 0; iVar9 = iVar9 + -1) {
  *pcVar2 = *pcVar7;
  pcVar2 = pcVar2 + 1;
  pcVar7 = pcVar7 + 1;
 }
 DAT_0000b223 = bVar10 / 10 + 0x30;
 DAT_0000b224 = bVar10 % 10 + 0x30;
 if (DAT_0000b223 == '0') {
  DAT_0000b223 = '\x0f';
 }
 if (DAT_0000b224 == '0') {
  DAT_0000b224 = '\x0f';
 }
 bVar11 = (DAT_000034a2 & 0x40) != 0;
 iVar9 = sub_FFF7B5FB(&DAT_000034b2,&DAT_000034ba,8);
 if ((iVar9 != 0) && (!bVar11)) {
  DAT_0000b21f._1_1_ = (byte)DAT_0000b21f | 0x80;
 }
 iVar9 = sub_FFF4B3FE(&DAT_000034e8);
 if (iVar9 != 0) {
  DAT_0000b21f._1_1_ = (byte)DAT_0000b21f | 0x40;
 }
 if (bVar11) {
  DAT_0000b21f._1_1_ = (byte)DAT_0000b21f | 0x20;
 }
 sub_FFF2F777(&DAT_0000b226);
 uVar12 = 0xfff3013d;
 sub_FFF2F813(&DAT_0000b246);
 sub_FFF2509E(&DAT_0000b286,DAT_000034ca,'\0','\x01',CONCAT13(1,(int3)uVar12));
 puVar3 = &DAT_0000b279;
 for (iVar9 = 0xd; iVar9 != 0; iVar9 = iVar9 + -1) {
  *puVar3 = 0x20;
  puVar3 = puVar3 + 1;
 }
 puVar3 = &DAT_0000b267;
 for (iVar9 = 0x12; iVar9 != 0; iVar9 = iVar9 + -1) {
  *puVar3 = 0x20;
  puVar3 = puVar3 + 1;
 }
 iVar9 = sub_FFF59E54(&DAT_000034a6);
 if (iVar9 != 0) goto LAB_fff3025c;
 cVar6 = sub_FFF2BE21();
 uVar5 = sub_FFF1B387(0x34b2,8,cVar6);
 cVar6 = sub_FFF2BE21();
 uVar4 = sub_FFF1B387(0x34ba,8,cVar6);
 if (((uVar5 == 0) && (uVar4 == 0)) && (!bVar11)) {
  if ((DAT_000034ca != 0) && (DAT_000034ca < 1000000000)) {
   DAT_0000b21f._1_1_ = (byte)DAT_0000b21f & 0xe7 | 0x10;
  }
  goto LAB_fff3025c;
 }
 if (bVar11) {
  if (uVar5 != 0) {
   puVar3 = &DAT_0000b279;
   DAT_0000b21f._1_1_ = (byte)DAT_0000b21f & 0xe7 | 8;
   puVar8 = &DAT_000034b2;
   for (iVar9 = 8; iVar9 != 0; iVar9 = iVar9 + -1) {
    *puVar3 = *puVar8;
    puVar3 = puVar3 + 1;
    puVar8 = puVar8 + 1;
   }
   if ((DAT_0000d665 & 0x20) == 0) {
    puVar3 = &DAT_0000b267;
    puVar8 = &DAT_0000d641;
    for (iVar9 = 0x12; iVar9 != 0; iVar9 = iVar9 + -1) {
     *puVar3 = *puVar8;
     puVar3 = puVar3 + 1;
     puVar8 = puVar8 + 1;
    }
    goto LAB_fff30230;
   }
  }
 }
 else if (uVar4 != 0) {
  puVar3 = &DAT_0000b279;
  DAT_0000b21f._1_1_ = (byte)DAT_0000b21f & 0xe7 | 8;
  puVar8 = &DAT_000034ba;
  for (iVar9 = 8; iVar9 != 0; iVar9 = iVar9 + -1) {
   *puVar3 = *puVar8;
   puVar3 = puVar3 + 1;
   puVar8 = puVar8 + 1;
  }
  if ((DAT_0000d665 & 0x10) == 0) {
   puVar3 = &DAT_0000b267;
   puVar8 = &DAT_0000d653;
   for (iVar9 = 0x12; iVar9 != 0; iVar9 = iVar9 + -1) {
    *puVar3 = *puVar8;
    puVar3 = puVar3 + 1;
    puVar8 = puVar8 + 1;
   }
LAB_fff30230:
   bVar1 = true;
  }
 }
 if ((char)DAT_0000d61a == '\0') {
LAB_fff30258:
  DAT_0000b266 = 1;
 }
 else {
  if (bVar1) {
   cVar6 = sub_FFF2BE21();
   uVar5 = sub_FFF1B387(0xb267,0x12,cVar6);
   if (uVar5 == 0) goto LAB_fff30258;
  }
  DAT_0000b266 = 0;
 }
LAB_fff3025c:
 sub_FFF28862(&DAT_000034d4,'\x14');
 puVar3 = &DAT_0000b290;
 puVar8 = &DAT_000034d4;
 for (iVar9 = 0x14; iVar9 != 0; iVar9 = iVar9 + -1) {
  *puVar3 = *puVar8;
  puVar3 = puVar3 + 1;
  puVar8 = puVar8 + 1;
 }
 DAT_0000b2a4 = 0x28;
 DAT_0000b2b5 = 0x29;
 iVar9 = sub_FFF7B5FB(&DAT_000034ce,&DAT_fff9c894,3);
 if ((iVar9 == 0) || (iVar9 = sub_FFF7B5FB(&DAT_000034d1,&DAT_fff9c894,3), iVar9 == 0)) {
  pcVar2 = &DAT_0000b2a5;
  pcVar7 = "----/--/-- --:------";
  for (iVar9 = 0x10; iVar9 != 0; iVar9 = iVar9 + -1) {
   *pcVar2 = *pcVar7;
   pcVar2 = pcVar2 + 1;
   pcVar7 = pcVar7 + 1;
  }
 }
 else {
  sub_FFF2F945((undefined2 *)&DAT_0000b2a5);
  DAT_0000b2ad._2_1_ = 4;
  sub_FFF2F981((char *)((int)&DAT_0000b2ad + 3),'\0');
 }
 uVar5 = sub_FFF1B36A(0xb2a4,0x12);
 sub_FFF28053(&DAT_0000b2a4,(char)uVar5,'0','\x0f');
 uVar5 = sub_FFF1B36A(0xb2a4,0x12);
 sub_FFF28053(&DAT_0000b2a4,(char)uVar5,' ','\x04');
 uVar5 = sub_FFF1B36A(0xb2a4,0x12);
 sub_FFF28053(&DAT_0000b2a4,(char)uVar5,'-','\x14');
 sub_FFF2501F(0,&DAT_0000b2b6);
 return;
}

