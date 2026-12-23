/* @@ 0xFFF49CAD sub_FFF49CAD | 38B | ghidra | callers(1): sub_FFF499A6 */
char sub_FFF49CAD(char *param_1)
{
 char cVar1;
 byte bVar2;
 cVar1 = -1;
 bVar2 = 0;
 do {
  if (*param_1 == ':') break;
  if (*param_1 == '\r') {
   return -1;
  }
  bVar2 = bVar2 + 1;
  param_1 = param_1 + 1;
 } while (bVar2 < 0x39);
 if (bVar2 < 0x39) {
  cVar1 = bVar2 + 1;
 }
 return cVar1;
}

/* @@ 0xFFF49CD3 sub_FFF49CD3 | 183B | ghidra | callers(1): sub_FFF499A6 */
undefined4 sub_FFF49CD3(char *param_1,byte *param_2)
{
 char cVar1;
 byte *pbVar2;
 uint uVar3;
 int iVar4;
 pbVar2 = param_2;
 for (iVar4 = 4; iVar4 != 0; iVar4 = iVar4 + -1) {
  *pbVar2 = 0xff;
  pbVar2 = pbVar2 + 1;
 }
 if (*param_1 == '!') {
  return 1;
 }
 if (*param_1 != '/') {
  return 0;
 }
 cVar1 = param_1[7];
 if ((cVar1 == 'z') || (cVar1 == '/')) {
  sub_FFF1AF11((char *)param_2,(byte *)(param_1 + 1),2);
  sub_FFF1AF11((char *)(param_2 + 1),(byte *)(param_1 + 3),2);
  sub_FFF1AF11((char *)(param_2 + 2),(byte *)(param_1 + 5),2);
  uVar3 = sub_FFF1A9C9((uint)*param_2);
  *param_2 = (byte)uVar3;
  uVar3 = sub_FFF1A9C9((uint)param_2[1]);
  param_2[1] = (byte)uVar3;
  uVar3 = sub_FFF1A9C9((uint)param_2[2]);
  param_2[2] = (byte)uVar3;
 }
 else if (cVar1 == 'h') {
  sub_FFF1AF11((char *)(param_2 + 1),(byte *)(param_1 + 1),2);
  sub_FFF1AF11((char *)(param_2 + 2),(byte *)(param_1 + 3),2);
  sub_FFF1AF11((char *)(param_2 + 3),(byte *)(param_1 + 5),2);
  uVar3 = sub_FFF1A9C9((uint)param_2[1]);
  param_2[1] = (byte)uVar3;
  uVar3 = sub_FFF1A9C9((uint)param_2[2]);
  param_2[2] = (byte)uVar3;
  uVar3 = sub_FFF1A9C9((uint)param_2[3]);
  param_2[3] = (byte)uVar3;
 }
 return 8;
}

/* @@ 0xFFF49D8A sub_FFF49D8A | 153B | ghidra | callers(1): sub_FFF499A6 */
undefined4 sub_FFF49D8A(byte *param_1,byte *param_2)
{
 byte bVar1;
 byte *pbVar2;
 int iVar3;
 undefined4 uVar4;
 uVar4 = 0xff;
 pbVar2 = param_2;
 for (iVar3 = 9; iVar3 != 0; iVar3 = iVar3 + -1) {
  *pbVar2 = 0x20;
  pbVar2 = pbVar2 + 1;
 }
 *param_2 = *param_1;
 param_2[1] = param_1[1];
 param_2[2] = param_1[2];
 param_2[3] = param_1[3];
 param_2[4] = param_1[4];
 param_2[5] = param_1[5];
 param_2[6] = param_1[6];
 param_2[7] = 0x30;
 iVar3 = sub_FFF483D9(param_2,4,0);
 if (((((iVar3 != 1) && (iVar3 = sub_FFF483D9(param_2 + 5,2,0), iVar3 != 1)) && (param_2[2] < 0x36)
   ) && ((*param_2 != 0x39 ||
      ((param_2[1] < 0x31 &&
       ((param_2[1] != 0x30 ||
       (((param_2[2] == 0x30 && (param_2[3] == 0x30)) &&
        ((param_2[5] == 0x30 && (param_2[6] == 0x30)))))))))))) &&
  ((bVar1 = param_1[7], bVar1 == 0x4e || (bVar1 == 0x53)))) {
  param_2[8] = bVar1;
  uVar4 = 8;
 }
 return uVar4;
}

/* @@ 0xFFF49E23 sub_FFF49E23 | 170B | ghidra | callers(1): sub_FFF499A6 */
undefined4 sub_FFF49E23(byte *param_1,byte *param_2)
{
 byte bVar1;
 byte *pbVar2;
 int iVar3;
 undefined4 uVar4;
 uVar4 = 0xff;
 pbVar2 = param_2;
 for (iVar3 = 10; iVar3 != 0; iVar3 = iVar3 + -1) {
  *pbVar2 = 0x20;
  pbVar2 = pbVar2 + 1;
 }
 *param_2 = *param_1;
 param_2[1] = param_1[1];
 param_2[2] = param_1[2];
 param_2[3] = param_1[3];
 param_2[4] = param_1[4];
 param_2[5] = param_1[5];
 param_2[6] = param_1[6];
 param_2[7] = param_1[7];
 param_2[8] = 0x30;
 iVar3 = sub_FFF483D9(param_2,5,0);
 if ((((((iVar3 != 1) && (iVar3 = sub_FFF483D9(param_2 + 6,2,0), iVar3 != 1)) &&
    (param_2[3] < 0x36)) && (*param_2 < 0x32)) &&
   ((*param_2 != 0x31 ||
   ((param_2[1] < 0x39 &&
    ((param_2[1] != 0x38 ||
    (((param_2[2] == 0x30 && (param_2[3] == 0x30)) &&
     ((param_2[4] == 0x30 && ((param_2[6] == 0x30 && (param_2[7] == 0x30)))))))))))))) &&
  ((bVar1 = param_1[8], bVar1 == 0x45 || (bVar1 == 0x57)))) {
  param_2[9] = bVar1;
  uVar4 = 9;
 }
 return uVar4;
}

/* @@ 0xFFF49ECD sub_FFF49ECD | 66B | ghidra | callers(1): sub_FFF499A6 */
undefined4 sub_FFF49ECD(byte param_1,byte param_2,undefined2 *param_3)
{
 int iVar1;
 undefined2 local_4;
 local_4 = CONCAT11(param_1,param_2);
 if (((((param_1 == 0x2f) || (param_1 == 0x5c)) || ((0x40 < param_1 && (param_1 < 0x5b)))) ||
   ((0x2f < param_1 && (param_1 < 0x3a)))) && ((0x20 < param_2 && (param_2 < 0x7f)))) {
  *param_3 = local_4;
 }
 else {
  for (iVar1 = 2; iVar1 != 0; iVar1 = iVar1 + -1) {
   *(undefined1 *)param_3 = 0xff;
   param_3 = (undefined2 *)((int)param_3 + 1);
  }
 }
 return 0;
}

/* @@ 0xFFF49F0F sub_FFF49F0F | 154B | ghidra | callers(1): sub_FFF499A6 */
undefined4 sub_FFF49F0F(char *param_1,ushort *param_2,short *param_3)
{
 char *pcVar1;
 char *pcVar2;
 int iVar3;
 ushort uVar4;
 undefined4 uVar5;
 short sVar6;
 byte local_20;
 char acStack_1f [4];
 byte local_1b;
 sVar6 = -1;
 uVar5 = 0xff;
 uVar4 = 0xffff;
 if (*param_1 == '/') {
  uVar5 = 0;
 }
 else if (param_1[7] == '/') {
  local_20 = 0x30;
  pcVar1 = acStack_1f;
  pcVar2 = param_1;
  for (iVar3 = 3; iVar3 != 0; iVar3 = iVar3 + -1) {
   *pcVar1 = *pcVar2;
   pcVar1 = pcVar1 + 1;
   pcVar2 = pcVar2 + 1;
  }
  iVar3 = sub_FFF1AF11(acStack_1f + 3,&local_20,4);
  uVar4 = 0xffff;
  if ((iVar3 == 0) &&
   (uVar4 = (ushort)(byte)acStack_1f[3] * 100 + (ushort)local_1b, 0x168 < uVar4)) {
   uVar4 = 0xffff;
  }
  local_20 = 0x30;
  pcVar2 = acStack_1f;
  pcVar1 = param_1 + 4;
  for (iVar3 = 3; iVar3 != 0; iVar3 = iVar3 + -1) {
   *pcVar2 = *pcVar1;
   pcVar2 = pcVar2 + 1;
   pcVar1 = pcVar1 + 1;
  }
  iVar3 = sub_FFF1AF11(acStack_1f + 3,&local_20,4);
  if (iVar3 == 0) {
   sVar6 = (ushort)(byte)acStack_1f[3] * 1000 + (ushort)local_1b * 10;
  }
  if ((uVar4 != 0xffff) && (sVar6 != -1)) {
   uVar5 = 7;
  }
 }
 *param_2 = uVar4;
 *param_3 = sVar6;
 return uVar5;
}

/* @@ 0xFFF49FA9 sub_FFF49FA9 | 168B | ghidra | callers(1): sub_FFF499A6 */
char sub_FFF49FA9(byte *param_1,int *param_2)
{
 uint uVar1;
 bool bVar2;
 byte bVar3;
 int iVar4;
 byte bVar5;
 char cVar6;
 iVar4 = 0;
 bVar3 = 0;
 bVar2 = false;
 bVar5 = 0;
 *param_2 = 0x7fffffff;
 cVar6 = -1;
 do {
  uVar1 = (uint)*param_1;
  if (uVar1 == 0xd) {
   bVar3 = 0x2d;
  }
  else if (uVar1 == 0x2f) {
   bVar5 = 1;
  }
  else if (uVar1 == 0x41) {
   if (bVar5 == 1) {
LAB_fff49ff4:
    bVar5 = bVar5 + 1;
   }
   else {
LAB_fff4a039:
    bVar5 = 0;
   }
  }
  else {
   if (uVar1 == 0x3d) {
    if (bVar5 == 2) goto LAB_fff49ff4;
    goto LAB_fff4a039;
   }
   if (uVar1 == 0x2d) {
    if (bVar5 != 3) goto LAB_fff4a039;
    bVar5 = 4;
    iVar4 = 0;
    bVar2 = true;
   }
   else {
    if (((bVar5 < 3) || (uVar1 < 0x30)) || (0x39 < uVar1)) goto LAB_fff4a039;
    if (bVar5 == 3) {
     iVar4 = 0;
    }
    iVar4 = iVar4 * 10 + uVar1 + -0x30;
    bVar5 = bVar5 + 1;
    if (8 < bVar5) {
     if (bVar2) {
      iVar4 = -iVar4;
     }
     cVar6 = bVar3 - 8;
     *param_2 = iVar4 * 10;
    }
   }
  }
  bVar3 = bVar3 + 1;
  param_1 = param_1 + 1;
  if ((0x2c < bVar3) || (cVar6 != -1)) {
   return cVar6;
  }
 } while( true );
}

/* @@ 0xFFF4A051 sub_FFF4A051 | 32B | ghidra | callers(1): sub_FFF499A6 */
byte sub_FFF4A051(char *param_1)
{
 byte bVar1;
 bVar1 = 0;
 do {
  if (*param_1 == '\r') break;
  bVar1 = bVar1 + 1;
  param_1 = param_1 + 1;
 } while (bVar1 < 0x2c);
 if (0x2b < bVar1) {
  bVar1 = 0xff;
 }
 return bVar1;
}

/* @@ 0xFFF4A071 sub_FFF4A071 | 44B | ghidra | callers(1): sub_FFF499A6 */
void sub_FFF4A071(undefined1 *param_1,undefined1 *param_2,uint param_3,uint param_4,uint param_5)
{
 undefined1 uVar1;
 uint uVar2;
 for (uVar2 = 0; uVar2 = uVar2 & 0xff, uVar2 < (param_3 & 0xff); uVar2 = uVar2 + 1) {
  if ((param_4 & 0xff) == uVar2) {
   param_2 = param_2 + (param_5 >> 0x18);
   uVar2 = uVar2 + ((param_5 >> 0x18) - 1);
  }
  else {
   uVar1 = *param_2;
   param_2 = param_2 + 1;
   *param_1 = uVar1;
   param_1 = param_1 + 1;
  }
 }
 return;
}

/* @@ 0xFFF4A09D sub_FFF4A09D | 34B | ghidra | callers(1): sub_FFF499A6 */
void sub_FFF4A09D(undefined1 *param_1,undefined1 *param_2)
{
 *param_1 = *param_2;
 param_1[1] = param_2[1];
 param_1[2] = param_2[2];
 param_1[3] = param_2[3];
 param_1[4] = param_2[5];
 param_1[5] = param_2[6];
 param_1[6] = param_2[7];
 param_1[7] = 0x30;
 param_1[8] = param_2[8];
 return;
}

/* @@ 0xFFF4A0BF sub_FFF4A0BF | 38B | ghidra | callers(1): sub_FFF499A6 */
void sub_FFF4A0BF(undefined1 *param_1,undefined1 *param_2)
{
 *param_1 = *param_2;
 param_1[1] = param_2[1];
 param_1[2] = param_2[2];
 param_1[3] = param_2[3];
 param_1[4] = param_2[4];
 param_1[5] = param_2[6];
 param_1[6] = param_2[7];
 param_1[7] = param_2[8];
 param_1[8] = 0x30;
 param_1[9] = param_2[9];
 return;
}

/* @@ 0xFFF4A0E5 sub_FFF4A0E5 | 365B | ghidra | callers(1): sub_FFF4A2C6 */
uint sub_FFF4A0E5(char *param_1)
{
 bool bVar1;
 bool bVar2;
 char *pcVar3;
 char *pcVar4;
 char *pcVar5;
 undefined1 *puVar6;
 int iVar7;
 uint uVar8;
 char cVar9;
 uint uVar10;
 uint uVar11;
 char local_28 [12];
 pcVar3 = local_28;
 pcVar4 = local_28;
 pcVar5 = local_28;
 puVar6 = &DAT_fff9cc91;
 for (iVar7 = 9; iVar7 != 0; iVar7 = iVar7 + -1) {
  *pcVar3 = *puVar6;
  pcVar3 = pcVar3 + 1;
  puVar6 = puVar6 + 1;
 }
 uVar8 = 0;
 do {
  if ((&DAT_0000db72)[uVar8] != ' ') break;
  uVar8 = uVar8 + 1 & 0xff;
 } while (uVar8 < 8);
 if (uVar8 == 8) {
  local_28[0] = '-';
  uVar8 = 1;
 }
 else {
  uVar10 = 8;
  do {
   uVar10 = uVar10 - 1 & 0xff;
   if (((&DAT_0000db72)[uVar10] != ' ') || (uVar10 <= uVar8)) break;
  } while (uVar10 != 0);
  uVar11 = uVar10 + 1;
  bVar2 = false;
  if (DAT_0000c3b3 == 0) {
   bVar1 = true;
   do {
    uVar11 = uVar11 - 1 & 0xff;
    pcVar3 = local_28 + uVar11;
    if (((&DAT_0000db72)[uVar11] != ' ') || (!bVar1)) {
     if ((bVar1) && (bVar2)) {
      bVar1 = false;
     }
     bVar2 = false;
     *pcVar3 = (&DAT_0000db72)[uVar11];
    }
    else if (bVar2) {
     pcVar4 = local_28 + uVar11 + 1;
     uVar10 = uVar10 & 0xff;
     iVar7 = uVar10 - uVar11;
     if ((int)pcVar4 < (int)pcVar3) {
      pcVar3 = pcVar3 + iVar7;
      pcVar4 = pcVar4 + iVar7;
      while( true ) {
       pcVar4 = pcVar4 + -1;
       pcVar3 = pcVar3 + -1;
       if (iVar7 == 0) break;
       *pcVar3 = *pcVar4;
       iVar7 = iVar7 + -1;
      }
     }
     else {
      for (; iVar7 != 0; iVar7 = iVar7 + -1) {
       *pcVar3 = *pcVar4;
       pcVar3 = pcVar3 + 1;
       pcVar4 = pcVar4 + 1;
      }
     }
     local_28[uVar10] = ' ';
     uVar10 = uVar10 - 1;
    }
    else {
     bVar2 = true;
     *pcVar3 = '-';
    }
   } while ((uVar8 < uVar11) && (uVar11 != 0));
   uVar8 = uVar10 & 0xff;
  }
  else {
LAB_fff4a1a7:
   uVar11 = uVar11 - 1 & 0xff;
   if ((&DAT_0000db72)[uVar11] == ' ') {
    bVar2 = true;
LAB_fff4a1bb:
    if ((uVar11 <= uVar8) || (uVar11 == 0)) goto LAB_fff4a1c3;
    goto LAB_fff4a1a7;
   }
   if (!bVar2) goto LAB_fff4a1bb;
   uVar10 = uVar11;
LAB_fff4a1c3:
   uVar8 = uVar10 + 1;
   if ((((DAT_0000c3b3 == 1) || (((1 < DAT_0000c3b3 && (DAT_0000c3b3 < 0xb)) && (6 < uVar10))))
     || (((10 < DAT_0000c3b3 && (DAT_0000c3b3 < 0x11)) && (5 < uVar10)))) ||
    (((0x10 < DAT_0000c3b3 && (DAT_0000c3b3 < 0x2b)) && (6 < uVar10)))) {
    puVar6 = &DAT_0000db72;
    for (uVar10 = uVar8; uVar10 != 0; uVar10 = uVar10 - 1) {
     *pcVar5 = *puVar6;
     pcVar5 = pcVar5 + 1;
     puVar6 = puVar6 + 1;
    }
    goto LAB_fff4a237;
   }
   puVar6 = &DAT_0000db72;
   for (; uVar8 != 0; uVar8 = uVar8 - 1) {
    *pcVar4 = *puVar6;
    pcVar4 = pcVar4 + 1;
    puVar6 = puVar6 + 1;
   }
   local_28[uVar10 + 1] = '-';
   uVar8 = uVar10 + 2;
   cVar9 = DAT_0000c3b3 + 0x2f;
   if ((DAT_0000c3b3 < 0xb) || (cVar9 = DAT_0000c3b3 + 0x30, 0x10 < DAT_0000c3b3)) {
    local_28[uVar10 + 2] = cVar9;
   }
   else {
    uVar8 = uVar10 + 3;
    local_28[uVar10 + 2] = '1';
    local_28[uVar10 + 3] = DAT_0000c3b3 + 0x25;
   }
  }
  uVar8 = uVar8 + 1;
 }
LAB_fff4a237:
 uVar11 = 0;
 uVar10 = uVar8;
 do {
  uVar10 = uVar10 - 1 & 0xff;
  *param_1 = local_28[uVar11 & 0xff];
  uVar11 = (uVar11 & 0xff) + 1;
  param_1 = param_1 + 1;
 } while (uVar10 != 0);
 return uVar8;
}

/* @@ 0xFFF4A252 sub_FFF4A252 | 107B | ghidra | callers(6): sub_FFF3CD36, sub_FFF466A9, sub_FFF47422, sub_FFF47935, sub_FFF4E93D */
void sub_FFF4A252(void)
{
 char cVar1;
 if ((DAT_0000e9e1 & 0x80) == 0) {
  cVar1 = DAT_0000c349;
 }
 else {
  cVar1 = '\0';
 }
 if (cVar1 == '\x01') {
  DAT_00003fd0 = 5;
 }
 else if (cVar1 == '\x02') {
  DAT_00003fd0 = 10;
 }
 else if (cVar1 == '\x03') {
  DAT_00003fd0 = 0x1e;
 }
 else if (cVar1 == '\x04') {
  DAT_00003fd0 = 0x3c;
 }
 else if (cVar1 == '\x05') {
  DAT_00003fd0 = 0xb4;
 }
 else if (cVar1 == '\x06') {
  DAT_00003fd0 = 300;
 }
 else if (cVar1 == '\a') {
  DAT_00003fd0 = 600;
 }
 else if (cVar1 == '\b') {
  DAT_00003fd0 = 0x708;
 }
 else {
  DAT_00003fd0 = 0;
 }
 return;
}

/* @@ 0xFFF4A2BD sub_FFF4A2BD | 9B | ghidra | callers(8): sub_FFF0911D, sub_FFF2C70E, sub_FFF3467C, sub_FFF3CD5E, sub_FFF486BB */
void sub_FFF4A2BD(void)
{
 DAT_0000e439 = DAT_0000e439 | 0x80;
 return;
}

/* @@ 0xFFF4A2C6 sub_FFF4A2C6 | 333B | ghidra | callers(1): sub_FFF47120 | strings: $$CRC */
void sub_FFF4A2C6(void)
{
 undefined1 *puVar1;
 bool bVar5;
 uint uVar2;
 uint uVar3;
 ushort uVar4;
 undefined1 *puVar6;
 int iVar7;
 undefined1 auStack_1c [8];
 byte local_14;
 undefined1 local_13;
 puVar1 = auStack_1c;
 if (((DAT_0000e439 & 0x80) != 0) && ((DAT_0000e438 & 0x80) == 0)) {
  puVar6 = &aCrc;
  for (iVar7 = 5; iVar7 != 0; iVar7 = iVar7 + -1) {
   *puVar1 = *puVar6;
   puVar1 = puVar1 + 1;
   puVar6 = puVar6 + 1;
  }
  bVar5 = sub_FFF54E36();
  puVar1 = auStack_1c;
  if ((DAT_00000c24 == '1') || (bVar5)) {
   puVar6 = &DAT_0000e587;
   for (iVar7 = 5; iVar7 != 0; iVar7 = iVar7 + -1) {
    *puVar6 = *puVar1;
    puVar6 = puVar6 + 1;
    puVar1 = puVar1 + 1;
   }
   DAT_0000e590 = 0x2c;
   uVar2 = sub_FFF4A0E5(&DAT_0000e591);
   uVar2 = uVar2 + 10 & 0xffff;
   (&DAT_0000e587)[uVar2] = 0x3e;
   uVar2 = uVar2 + 1 & 0xffff;
   uVar3 = sub_FFF4F4A0(&DAT_0000e587 + uVar2);
   uVar2 = uVar2 + uVar3 & 0xffff;
   (&DAT_0000e587)[uVar2] = 0x3a;
   uVar2 = uVar2 + 1 & 0xffff;
   iVar7 = sub_FFF4F4C9(&DAT_0000e587 + uVar2,bVar5);
   uVar2 = uVar2 + iVar7 & 0xffff;
   iVar7 = sub_FFF4F4E5(&DAT_0000e587 + uVar2,bVar5);
   uVar2 = uVar2 + iVar7 & 0xffff;
   iVar7 = sub_FFF4F527((undefined4 *)(&DAT_0000e587 + uVar2),bVar5);
   uVar2 = uVar2 + iVar7 & 0xffff;
   iVar7 = sub_FFF4B276(&DAT_0000e587 + uVar2);
   uVar2 = uVar2 + iVar7 & 0xffff;
   iVar7 = sub_FFF4F55D(&DAT_0000e587 + uVar2,bVar5);
   uVar2 = uVar2 + iVar7 & 0xffff;
   iVar7 = sub_FFF4B28F(&DAT_0000e587 + uVar2);
   uVar2 = uVar2 + iVar7 & 0xffff;
   iVar7 = sub_FFF4F59B(&DAT_0000e587 + uVar2,bVar5);
   uVar2 = uVar2 + iVar7 & 0xffff;
   (&DAT_0000e587)[uVar2] = 0x2f;
   uVar2 = uVar2 + 1 & 0xffff;
   iVar7 = sub_FFF4B2A8(&DAT_0000e587 + uVar2,bVar5);
   uVar2 = uVar2 + iVar7 & 0xffff;
   iVar7 = sub_FFF4F5D7(&DAT_0000e587 + uVar2);
   uVar2 = uVar2 + iVar7 & 0xffff;
   (&DAT_0000e587)[uVar2] = 0xd;
   uVar2 = uVar2 + 1;
   uVar3 = uVar2 & 0xffff;
   uVar4 = sub_FFF44A15(&DAT_0000e591,uVar3 + 0xe586);
   local_14 = (byte)((uVar4 ^ 0xffff) >> 8);
   local_13 = (undefined1)(uVar4 ^ 0xffff);
   sub_FFF1ACD2(&DAT_0000e58c,&local_14,2);
   DAT_000039c2 = (undefined2)uVar2;
   DAT_000039c4 = 0;
   puVar1 = &DAT_0000e43a;
   puVar6 = &DAT_0000e587;
   DAT_000039c6 = DAT_000039c2;
   for (; uVar3 != 0; uVar3 = uVar3 - 1) {
    *puVar1 = *puVar6;
    puVar1 = puVar1 + 1;
    puVar6 = puVar6 + 1;
   }
  }
  DAT_0000e439 = DAT_0000e439 & 0x7f;
 }
 return;
}

/* @@ 0xFFF4A413 sub_FFF4A413 | 21B | ghidra | callers(2): sub_FFF4A428, sub_FFF4A49F */
char sub_FFF4A413(byte param_1)
{
 char cVar1;
 if ((param_1 < 0x30) || (0x39 < param_1)) {
  cVar1 = '\0';
 }
 else {
  cVar1 = param_1 - 0x30;
 }
 return cVar1;
}

/* @@ 0xFFF4A428 sub_FFF4A428 | 119B | ghidra | callers(9): sub_FFF11420, sub_FFF1178D, sub_FFF30BDD, sub_FFF312EB, sub_FFF4A59D */
void sub_FFF4A428(char *param_1,byte *param_2)
{
 int iVar1;
 char cVar2;
 char cVar3;
 char cVar4;
 char cVar5;
 char cVar6;
 char cVar7;
 char cVar8;
 iVar1 = sub_FFF7B5FB((char *)param_2,&DAT_fff9cc91,9);
 if (iVar1 != 0) {
  cVar2 = sub_FFF4A413(*param_2);
  cVar3 = sub_FFF4A413(param_2[1]);
  cVar4 = sub_FFF4A413(param_2[2]);
  cVar5 = sub_FFF4A413(param_2[3]);
  cVar6 = sub_FFF4A413(param_2[4]);
  cVar7 = sub_FFF4A413(param_2[5]);
  cVar8 = sub_FFF4A413(param_2[6]);
  iVar1 = (((cVar4 * 10 + (int)cVar5) * 10 + (int)cVar6) * 10 + (int)cVar7) * 10 + (int)cVar8;
  *param_1 = cVar2 * '\n' + cVar3;
  param_1[1] = (char)((uint)iVar1 >> 8);
  param_1[2] = (char)iVar1;
  param_1[3] = param_2[8];
  return;
 }
 for (iVar1 = 4; iVar1 != 0; iVar1 = iVar1 + -1) {
  *param_1 = -1;
  param_1 = param_1 + 1;
 }
 return;
}

/* @@ 0xFFF4A49F sub_FFF4A49F | 130B | ghidra | callers(9): sub_FFF11420, sub_FFF1178D, sub_FFF30BDD, sub_FFF312EB, sub_FFF4A59D */
void sub_FFF4A49F(char *param_1,byte *param_2)
{
 int iVar1;
 char cVar2;
 char cVar3;
 char cVar4;
 char cVar5;
 char cVar6;
 char cVar7;
 char cVar8;
 char cVar9;
 iVar1 = sub_FFF7B5FB((char *)param_2,&DAT_fff9cc91,10);
 if (iVar1 != 0) {
  cVar2 = sub_FFF4A413(*param_2);
  cVar3 = sub_FFF4A413(param_2[1]);
  cVar4 = sub_FFF4A413(param_2[2]);
  cVar5 = sub_FFF4A413(param_2[3]);
  cVar6 = sub_FFF4A413(param_2[4]);
  cVar7 = sub_FFF4A413(param_2[5]);
  cVar8 = sub_FFF4A413(param_2[6]);
  cVar9 = sub_FFF4A413(param_2[7]);
  iVar1 = (((cVar5 * 10 + (int)cVar6) * 10 + (int)cVar7) * 10 + (int)cVar8) * 10 + (int)cVar9;
  *param_1 = (cVar2 * '\n' + cVar3) * '\n' + cVar4;
  param_1[1] = (char)((uint)iVar1 >> 8);
  param_1[2] = (char)iVar1;
  param_1[3] = param_2[9];
  return;
 }
 for (iVar1 = 4; iVar1 != 0; iVar1 = iVar1 + -1) {
  *param_1 = -1;
  param_1 = param_1 + 1;
 }
 return;
}

/* @@ 0xFFF4A521 sub_FFF4A521 | 61B | ghidra | callers(2): sub_FFF30BDD, sub_FFF4A675 */
char sub_FFF4A521(byte *param_1)
{
 byte bVar1;
 byte bVar2;
 char cVar3;
 bVar2 = param_1[1];
 cVar3 = '\0';
 bVar1 = *param_1;
 if (bVar2 == 0xff) {
  if (0x2f < bVar1) {
   if (bVar1 < 0x3a) {
    cVar3 = bVar1 - 0x2f;
   }
   else if ((0x40 < bVar1) && (bVar1 < 0x5b)) {
    cVar3 = bVar1 - 0x30;
   }
  }
 }
 else if (((bVar1 == 0x31) && (0x2f < bVar2)) && (bVar2 < 0x36)) {
  cVar3 = bVar2 - 0x25;
 }
 return cVar3;
}

/* @@ 0xFFF4A55E sub_FFF4A55E | 21B | ghidra | callers(2): sub_FFF44187, sub_FFF66CAF */
void sub_FFF4A55E(char param_1)
{
 if (param_1 != '\0') {
  sub_FFF469CF();
 }
 DAT_00000ca4 = param_1;
 return;
}

/* @@ 0xFFF4A573 sub_FFF4A573 | 9B | ghidra | callers(1): sub_FFF65F18 */
undefined1 sub_FFF4A573(void)
{
 return DAT_00000ca5;
}

/* @@ 0xFFF4A57C sub_FFF4A57C | 10B | ghidra | callers(1): sub_FFF65F18 */
void sub_FFF4A57C(void)
{
 DAT_00000ca5 = 0;
 return;
}

/* @@ 0xFFF4A586 sub_FFF4A586 | 7B | ghidra | callers(1): sub_FFF65F18 */
undefined4 sub_FFF4A586(void)
{
 return 0xca6;
}

/* @@ 0xFFF4A58D sub_FFF4A58D | 7B | ghidra | callers(1): sub_FFF65F18 */
undefined4 sub_FFF4A58D(void)
{
 return 0xcaa;
}

/* @@ 0xFFF4A594 sub_FFF4A594 | 9B | ghidra | callers(1): sub_FFF65F18 */
undefined4 sub_FFF4A594(void)
{
 return DAT_00000cb0;
}

/* @@ 0xFFF4A59D sub_FFF4A59D | 56B | ghidra | callers(1): sub_FFF46A7B */
void sub_FFF4A59D(int param_1)
{
 if (DAT_00000ca4 != '\0') {
  DAT_00000ca5 = 1;
  sub_FFF4A428(&DAT_00000ca6,(byte *)(param_1 + 9));
  sub_FFF4A49F(&DAT_00000caa,(byte *)(param_1 + 0x12));
  DAT_00000cb0 = *(undefined4 *)(param_1 + 0x24);
 }
 return;
}

/* @@ 0xFFF4A5D5 sub_FFF4A5D5 | 49B | ghidra | callers(2): sub_FFF468B8, sub_FFF4A606 */
void sub_FFF4A5D5(void)
{
 undefined1 *puVar1;
 int iVar2;
 DAT_00000cb5 = 0;
 puVar1 = &DAT_00000cb6;
 for (iVar2 = 4; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0xff;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_00000cba;
 for (iVar2 = 4; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0xff;
  puVar1 = puVar1 + 1;
 }
 DAT_00000cc0 = 0x7fffffff;
 return;
}

/* @@ 0xFFF4A606 sub_FFF4A606 | 13B | ghidra | callers(1): sub_FFF6ED05 */
void sub_FFF4A606(void)
{
 sub_FFF4A5D5();
 DAT_00000cb4 = 1;
 return;
}

/* @@ 0xFFF4A613 sub_FFF4A613 | 10B | ghidra | callers(1): sub_FFF6F42F */
void sub_FFF4A613(void)
{
 DAT_00000cb4 = 0;
 return;
}

/* @@ 0xFFF4A61D sub_FFF4A61D | 9B | ghidra | callers(1): sub_FFF6F42F */
undefined1 sub_FFF4A61D(void)
{
 return DAT_00000cb5;
}

/* @@ 0xFFF4A626 sub_FFF4A626 | 7B | ghidra | callers(1): sub_FFF6F42F */
undefined4 sub_FFF4A626(void)
{
 return 0xcb6;
}

/* @@ 0xFFF4A62D sub_FFF4A62D | 7B | ghidra | callers(1): sub_FFF6F42F */
undefined4 sub_FFF4A62D(void)
{
 return 0xcba;
}

/* @@ 0xFFF4A634 sub_FFF4A634 | 9B | ghidra | callers(1): sub_FFF6F42F */
undefined4 sub_FFF4A634(void)
{
 return DAT_00000cc0;
}

/* @@ 0xFFF4A63D sub_FFF4A63D | 56B | ghidra | callers(1): sub_FFF46A7B */
void sub_FFF4A63D(int param_1)
{
 if (DAT_00000cb4 != '\0') {
  DAT_00000cb5 = 1;
  sub_FFF4A428(&DAT_00000cb6,(byte *)(param_1 + 9));
  sub_FFF4A49F(&DAT_00000cba,(byte *)(param_1 + 0x12));
  DAT_00000cc0 = *(undefined4 *)(param_1 + 0x24);
 }
 return;
}

/* @@ 0xFFF4A675 sub_FFF4A675 | 130B | ghidra | callers(3): sub_FFF47B13, sub_FFF499A6, sub_FFF4AF8A */
void sub_FFF4A675(void)
{
 undefined1 *puVar1;
 char *pcVar2;
 undefined1 *puVar3;
 char *pcVar4;
 int iVar5;
 byte abStack_5c [12];
 byte abStack_50 [12];
 char acStack_44 [4];
 char acStack_40 [4];
 undefined4 local_3c;
 undefined2 local_38;
 undefined2 local_36;
 undefined1 local_34;
 undefined1 local_33;
 char local_32;
 undefined4 local_31;
 undefined1 auStack_2d [45];
 sub_FFF35CF7();
 sub_FFF489EB(abStack_5c);
 sub_FFF489F6(abStack_50);
 sub_FFF35D14();
 sub_FFF4A428(acStack_44,abStack_5c);
 sub_FFF4A49F(acStack_40,abStack_50);
 local_3c = DAT_00000bc8;
 local_38 = DAT_00000bc2;
 local_36 = DAT_00000bc4;
 local_34 = DAT_00000bbf;
 local_33 = DAT_00000bc0;
 local_32 = sub_FFF4A521(&DAT_00000bbd);
 local_31 = _DAT_00000b9b;
 puVar1 = auStack_2d;
 puVar3 = &DAT_00000bcc;
 for (iVar5 = 0x2b; iVar5 != 0; iVar5 = iVar5 + -1) {
  *puVar1 = *puVar3;
  puVar1 = puVar1 + 1;
  puVar3 = puVar3 + 1;
 }
 pcVar4 = acStack_44;
 pcVar2 = &DAT_0000ea6a;
 for (iVar5 = 0x42; iVar5 != 0; iVar5 = iVar5 + -1) {
  *pcVar2 = *pcVar4;
  pcVar2 = pcVar2 + 1;
  pcVar4 = pcVar4 + 1;
 }
 sub_FFF6DA85(acStack_44);
 return;
}

/* @@ 0xFFF4A6F7 sub_FFF4A6F7 | 223B | ghidra | callers(3): sub_FFF47C26, sub_FFF48E5B, sub_FFF48F53 */
void sub_FFF4A6F7(short *param_1,int param_2,char param_3)
{
 uint uVar1;
 uint uVar2;
 int iVar3;
 uint uVar4;
 short sVar5;
 byte local_20 [4];
 byte local_1c;
 uVar1 = sub_FFF48627(param_2,param_3);
 sVar5 = -1;
 uVar2 = sub_FFF48627(param_2,param_3 + '\x01');
 if ((uVar1 != 0xff) && (uVar2 != 0xff)) {
  uVar1 = uVar1 + 1 & 0xff;
  if (uVar1 == uVar2) {
   return;
  }
  uVar2 = uVar2 - 1 & 0xff;
  iVar3 = sub_FFF483D9((byte *)(param_2 + uVar1),(uVar2 - uVar1) + 1 & 0xff,1);
  if (iVar3 == 0) {
   while( true ) {
    uVar1 = uVar1 & 0xff;
    uVar4 = uVar1;
    if ((uVar2 <= uVar1) || (*(char *)(param_2 + uVar1) != '0')) break;
    uVar1 = uVar1 + 1;
   }
   for (; (uVar4 <= uVar2 && (*(char *)(param_2 + uVar4) != '.')); uVar4 = uVar4 + 1 & 0xff) {
   }
   if ((int)(uVar4 - uVar1) < 4) {
    if (uVar4 < uVar2) {
     local_1c = *(byte *)(param_2 + 1 + uVar4);
    }
    else {
     local_1c = 0x30;
    }
    uVar4 = uVar4 - 1 & 0xff;
    uVar2 = 3;
    do {
     uVar2 = uVar2 - 1 & 0xff;
     if (uVar4 < uVar1) {
      local_20[uVar2] = 0x30;
     }
     else {
      local_20[uVar2] = *(byte *)(param_2 + uVar4);
      uVar4 = uVar4 - 1 & 0xff;
     }
    } while (uVar2 != 0);
    sVar5 = (local_1c - 0x30) + (local_20[2] - 0x30) * 10 + (local_20[1] - 0x30) * 100 +
        (local_20[0] - 0x30) * 1000;
   }
  }
 }
 if (sVar5 != -1) {
  *param_1 = sVar5;
 }
 return;
}

/* @@ 0xFFF4A7D6 sub_FFF4A7D6 | 203B | ghidra | callers(3): sub_FFF47C26, sub_FFF48E5B, sub_FFF48F53 */
void sub_FFF4A7D6(ushort *param_1,int param_2,char param_3)
{
 uint uVar1;
 uint uVar2;
 int iVar3;
 uint uVar4;
 ushort uVar5;
 uint uVar6;
 byte local_20 [4];
 uVar1 = sub_FFF48627(param_2,param_3);
 uVar5 = 0xffff;
 uVar2 = sub_FFF48627(param_2,param_3 + '\x01');
 if ((uVar1 != 0xff) && (uVar2 != 0xff)) {
  uVar1 = uVar1 + 1 & 0xff;
  if (uVar1 == uVar2) {
   return;
  }
  uVar2 = uVar2 - 1 & 0xff;
  iVar3 = sub_FFF483D9((byte *)(param_2 + uVar1),(uVar2 - uVar1) + 1 & 0xff,1);
  if (iVar3 == 0) {
   uVar6 = 3;
   for (; (uVar1 = uVar1 & 0xff, uVar4 = uVar1, uVar1 < uVar2 &&
      (*(char *)(param_2 + uVar1) == '0')); uVar1 = uVar1 + 1) {
   }
   for (; (uVar4 <= uVar2 && (*(char *)(param_2 + uVar4) != '.')); uVar4 = uVar4 + 1 & 0xff) {
   }
   if ((int)(uVar4 - uVar1) < 4) {
    do {
     uVar4 = uVar4 - 1 & 0xff;
     while( true ) {
      if (uVar6 == 0) {
       uVar5 = (local_20[2] - 0x30) + (local_20[1] - 0x30) * 10 + (local_20[0] - 0x30) * 100;
       if (0x168 < uVar5) {
        uVar5 = 0xffff;
       }
       goto LAB_fff4a894;
      }
      uVar6 = uVar6 - 1 & 0xff;
      if (uVar1 <= uVar4) break;
      local_20[uVar6] = 0x30;
     }
     local_20[uVar6] = *(byte *)(param_2 + uVar4);
    } while( true );
   }
  }
 }
LAB_fff4a894:
 if (uVar5 != 0xffff) {
  *param_1 = uVar5;
 }
 return;
}

/* @@ 0xFFF4A8A1 sub_FFF4A8A1 | 90B | ghidra | callers(6): sub_FFF08DD6, sub_FFF2C74E, sub_FFF2D54C, sub_FFF2FB0D, sub_FFF33411 */
undefined * sub_FFF4A8A1(uint param_1)
{
 uint uVar1;
 uVar1 = (param_1 / 10000) * 0x20cf;
 return (undefined *)
    ((param_1 / 10000) * 0x8020 + uVar1 / 1000 +
    (uint)(&DAT_00001388 +
       (param_1 % 10000) * 0x8020 + ((param_1 % 10000) * 0x20cf + 500) / 1000 +
       (uVar1 % 1000) * 10) / 10000);
}

/* @@ 0xFFF4A8FB sub_FFF4A8FB | 38B | ghidra | callers(7): sub_FFF0B2CD, sub_FFF2C74E, sub_FFF2D54C, sub_FFF2FE66, sub_FFF4AE0A */
undefined * sub_FFF4A8FB(uint param_1)
{
 return (undefined *)
    ((param_1 / 10000) * 0xbe8 + (uint)(&DAT_00001388 + (param_1 % 10000) * 0xbe8) / 10000);
}

/* @@ 0xFFF4A921 sub_FFF4A921 | 23B | ghidra | callers(2): sub_FFF47C26, sub_FFF48EDC */
undefined * sub_FFF4A921(uint param_1)
{
 undefined *puVar1;
 bool bVar2;
 bVar2 = (int)param_1 < 0;
 if (bVar2) {
  param_1 = -param_1;
 }
 puVar1 = sub_FFF4A8A1(param_1);
 if (bVar2) {
  puVar1 = (undefined *)-(int)puVar1;
 }
 return puVar1;
}

/* @@ 0xFFF4A938 sub_FFF4A938 | 325B | ghidra | callers(2): sub_FFF47C26, sub_FFF48EDC */
void sub_FFF4A938(int *param_1,int param_2,char param_3)
{
 uint uVar1;
 byte *pbVar2;
 uint uVar3;
 uint uVar4;
 int iVar5;
 uint uVar6;
 int iVar7;
 byte local_24;
 byte local_23;
 byte local_22;
 byte local_21;
 byte local_20;
 byte local_1f;
 byte local_1e;
 byte local_1c;
 *param_1 = 0x7fffffff;
 uVar3 = sub_FFF48627(param_2,param_3);
 iVar7 = 0x7fffffff;
 uVar4 = sub_FFF48627(param_2,param_3 + '\x01');
 if ((uVar3 != 0xff) && (uVar4 != 0xff)) {
  uVar3 = uVar3 + 1 & 0xff;
  if (uVar3 == uVar4) {
   return;
  }
  uVar4 = uVar4 - 1 & 0xff;
  iVar5 = sub_FFF483D9((byte *)(param_2 + uVar3),(uVar4 - uVar3) + 1 & 0xff,2);
  pbVar2 = &local_24;
  if (iVar5 == 0) {
   iVar7 = 9;
   if (*(byte *)(param_2 + uVar3) == 0x2d) {
    pbVar2 = &local_23;
    uVar3 = uVar3 + 1;
    iVar7 = 8;
    local_24 = 0x2d;
   }
   while( true ) {
    uVar3 = uVar3 & 0xff;
    uVar6 = uVar3;
    if ((uVar4 <= uVar3) || (*(char *)(param_2 + uVar3) != '0')) break;
    uVar3 = uVar3 + 1;
   }
   for (; (uVar6 <= uVar4 && (*(char *)(param_2 + uVar6) != '.')); uVar6 = uVar6 + 1 & 0xff) {
   }
   if ((int)(uVar6 - uVar3) <= iVar7 + -2) {
    uVar1 = iVar7 - 1U & 0xff;
    if (uVar6 < uVar4) {
     pbVar2[uVar1] = *(byte *)(param_2 + 1 + uVar6);
    }
    else {
     pbVar2[uVar1] = 0x30;
    }
    uVar4 = uVar1 - 1 & 0xff;
    pbVar2[uVar4] = 0x2e;
    do {
     uVar6 = uVar6 - 1 & 0xff;
     while( true ) {
      if (uVar4 == 0) {
       iVar7 = (uint)local_1e * 10 + (uint)local_1c + (uint)local_1f * 100 +
           (uint)local_20 * 1000 + (uint)local_21 * 10000 + (uint)local_22 * 100000 +
           (uint)local_23 * 1000000 + -0x32dcd50;
       if (local_24 == 0x2d) {
        iVar7 = -iVar7;
       }
       else {
        iVar7 = (uint)local_24 * 10000000 + iVar7 + -480000000;
       }
       goto LAB_fff4aa78;
      }
      uVar4 = uVar4 - 1 & 0xff;
      if (uVar3 <= uVar6) break;
      pbVar2[uVar4] = 0x30;
     }
     pbVar2[uVar4] = *(byte *)(param_2 + uVar6);
    } while( true );
   }
   iVar7 = 100000000;
   if (local_24 == 0x2d) {
    iVar7 = -10000000;
   }
  }
 }
LAB_fff4aa78:
 *param_1 = iVar7;
 return;
}

/* @@ 0xFFF4AA7D sub_FFF4AA7D | 188B | ghidra | callers(1): sub_FFF47C26 */
void sub_FFF4AA7D(undefined2 *param_1,int param_2,char param_3)
{
 uint uVar1;
 uint uVar2;
 int iVar3;
 uint uVar4;
 byte *pbVar5;
 byte local_20 [4];
 byte local_1c [4];
 byte local_18 [4];
 *param_1 = 0xffff;
 *(undefined1 *)(param_1 + 1) = 0xff;
 uVar1 = sub_FFF48627(param_2,param_3);
 uVar2 = sub_FFF48627(param_2,param_3 + '\x01');
 if (((uVar1 != 0xff) && (uVar2 != 0xff)) && (uVar1 = uVar1 + 1 & 0xff, uVar1 != uVar2)) {
  uVar2 = uVar2 - 1 & 0xff;
  pbVar5 = (byte *)(param_2 + uVar1);
  iVar3 = sub_FFF483D9(pbVar5,(uVar2 - uVar1) + 1 & 0xff,1);
  if (iVar3 == 0) {
   for (uVar4 = uVar1;
     (uVar4 = uVar4 & 0xff, uVar4 <= uVar2 && (*(char *)(param_2 + uVar4) != '.'));
     uVar4 = uVar4 + 1) {
   }
   if (uVar4 - uVar1 == 6) {
    sub_FFF1AF11((char *)local_20,pbVar5,2);
    sub_FFF1AF11((char *)local_1c,pbVar5 + 2,2);
    sub_FFF1AF11((char *)local_18,pbVar5 + 4,2);
    if (((local_20[0] < 0x18) && (local_1c[0] < 0x3c)) && (local_18[0] < 0x3c)) {
     uVar1 = sub_FFF1A9C9((uint)local_20[0]);
     *(char *)param_1 = (char)uVar1;
     uVar1 = sub_FFF1A9C9((uint)local_1c[0]);
     *(char *)((int)param_1 + 1) = (char)uVar1;
     uVar1 = sub_FFF1A9C9((uint)local_18[0]);
     *(char *)(param_1 + 1) = (char)uVar1;
    }
   }
  }
 }
 return;
}

/* @@ 0xFFF4AB39 sub_FFF4AB39 | 154B | ghidra | callers(1): sub_FFF47C26 */
void sub_FFF4AB39(undefined1 *param_1,int param_2,char param_3)
{
 uint uVar1;
 uint uVar2;
 int iVar3;
 byte *pbVar4;
 byte local_20 [4];
 byte local_1c [4];
 byte local_18 [4];
 *param_1 = 0xff;
 uVar1 = sub_FFF48627(param_2,param_3);
 uVar2 = sub_FFF48627(param_2,param_3 + '\x01');
 if (((uVar1 != 0xff) && (uVar2 != 0xff)) && (uVar1 = uVar1 + 1 & 0xff, uVar1 != uVar2)) {
  pbVar4 = (byte *)(param_2 + uVar1);
  iVar3 = sub_FFF483D9(pbVar4,uVar2 - uVar1 & 0xff,0);
  if ((iVar3 == 0) && ((uVar2 & 0xff) - uVar1 == 6)) {
   sub_FFF1AF11((char *)local_20,pbVar4,2);
   sub_FFF1AF11((char *)local_1c,pbVar4 + 2,2);
   sub_FFF1AF11((char *)local_18,pbVar4 + 4,2);
   uVar1 = (uint)local_20[0];
   if ((((uVar1 != 0) && ((uVar1 < 0x20 && (local_1c[0] != 0)))) && (local_1c[0] < 0xd)) &&
    (local_18[0] < 100)) {
    uVar1 = sub_FFF1A9C9(uVar1);
    *param_1 = (char)uVar1;
   }
  }
 }
 return;
}

/* @@ 0xFFF4ABD3 sub_FFF4ABD3 | 129B | ghidra | callers(1): sub_FFF1178D */
int sub_FFF4ABD3(byte *param_1,byte *param_2)
{
 int iVar1;
 int iVar2;
 iVar2 = 0x7fffffff;
 if ((((param_1[1] < 0x18) && (param_2[1] < 0x18)) && (param_1[2] < 0x3c)) && (param_2[2] < 0x3c))
 {
  iVar2 = 0;
  iVar1 = 0;
  if ((*param_1 < 0x20) && (*param_2 < 0x20)) {
   iVar2 = (uint)*param_1 * 0x15180;
   iVar1 = (uint)*param_2 * 0x15180;
  }
  iVar2 = iVar2 + (uint)param_1[1] * 0xe10 + (uint)param_1[2] * 0x3c;
  iVar1 = iVar1 + (uint)param_2[1] * 0xe10 + (uint)param_2[2] * 0x3c;
  if (param_1[3] < 0x3c) {
   iVar2 = iVar2 + (uint)param_1[3];
  }
  if (param_2[3] < 0x3c) {
   iVar1 = iVar1 + (uint)param_2[3];
  }
  iVar2 = iVar2 - iVar1;
 }
 return iVar2;
}

/* @@ 0xFFF4AC54 sub_FFF4AC54 | 9B | ghidra | callers(3): sub_FFF2C70E, sub_FFF4EE0F, sub_FFF544D3 */
void sub_FFF4AC54(void)
{
 DAT_0000e1a3 = DAT_0000e1a3 | 1;
 return;
}

/* @@ 0xFFF4AC5D sub_FFF4AC5D | 67B | ghidra | callers(1): sub_FFF46159 */
void sub_FFF4AC5D(void)
{
 if ((DAT_0000e1a3 & 1) != 0) {
  DAT_0000e1a3 = DAT_0000e1a3 & 0xfe;
  sub_FFF4ACA0(DAT_00000c78,'\0');
  sub_FFF4ACA0(DAT_00000c7c,'\x01');
  sub_FFF4ACA0(DAT_00000c80,'\x02');
  sub_FFF4ACA0(DAT_00000c84,'\x03');
 }
 sub_FFF46C1A();
 return;
}

/* @@ 0xFFF4ACA0 sub_FFF4ACA0 | 212B | ghidra | callers(1): sub_FFF4AC5D | strings: GLL,GGA,RMC,GSA,VTG,ZDA,GSV,           */
void sub_FFF4ACA0(char *param_1,char param_2)
{
 int iVar1;
 undefined1 uVar3;
 uint uVar2;
 char *pcVar4;
 undefined1 *puVar5;
 iVar1 = sub_FFF7B5FB(&DAT_fff9cc91,param_1,4);
 if (iVar1 != 0) {
  puVar5 = &DAT_0000dd3e;
  pcVar4 = &DAT_0000dd9a;
  if (param_2 == '\0') {
   DAT_0000e1a3 = DAT_0000e1a3 | 2;
   pcVar4 = &DAT_0000dd9a;
  }
  else if (param_2 == '\x01') {
   DAT_0000e1a3 = DAT_0000e1a3 | 4;
   puVar5 = &DAT_0000dd3f;
   pcVar4 = &DAT_0000de46;
  }
  else if (param_2 == '\x02') {
   DAT_0000e1a3 = DAT_0000e1a3 | 8;
   puVar5 = &DAT_0000dd40;
   pcVar4 = &DAT_0000def2;
  }
  else if (param_2 == '\x03') {
   DAT_0000e1a3 = DAT_0000e1a3 | 0x10;
   puVar5 = &DAT_0000dd41;
   pcVar4 = &DAT_0000df9e;
  }
  iVar1 = sub_FFF7B5FB("GLL,GGA,RMC,GSA,VTG,ZDA,GSV,          ",param_1,4);
  if (iVar1 == 0) {
   uVar2 = sub_FFF4AE8A(pcVar4);
   uVar3 = (undefined1)uVar2;
  }
  else {
   iVar1 = sub_FFF7B5FB("GGA,RMC,GSA,VTG,ZDA,GSV,          ",param_1,4);
   if (iVar1 == 0) {
    uVar2 = sub_FFF4AEBE(pcVar4);
    uVar3 = (undefined1)uVar2;
   }
   else {
    iVar1 = sub_FFF7B5FB("RMC,GSA,VTG,ZDA,GSV,          ",param_1,4);
    if (iVar1 != 0) {
     return;
    }
    uVar2 = sub_FFF4AF12(pcVar4);
    uVar3 = (undefined1)uVar2;
   }
  }
  *puVar5 = uVar3;
 }
 return;
}

/* @@ 0xFFF4AD74 sub_FFF4AD74 | 68B | ghidra | callers(3): sub_FFF4AE8A, sub_FFF4AEBE, sub_FFF4AF12 */
char * sub_FFF4AD74(char *param_1)
{
 char *pcVar1;
 int iVar2;
 char *pcVar3;
 char local_10;
 char local_f;
 undefined2 local_e;
 char acStack_c [4];
 char local_8;
 sub_FFF54E45(&local_10);
 if (local_10 != '0') {
  *param_1 = local_10;
  param_1 = param_1 + 1;
 }
 pcVar1 = acStack_c;
 *param_1 = local_f;
 *(undefined2 *)(param_1 + 1) = local_e;
 pcVar3 = param_1 + 4;
 param_1[3] = '.';
 for (iVar2 = 3; iVar2 != 0; iVar2 = iVar2 + -1) {
  *pcVar3 = *pcVar1;
  pcVar3 = pcVar3 + 1;
  pcVar1 = pcVar1 + 1;
 }
 param_1[7] = ',';
 param_1[8] = local_8;
 param_1[9] = ',';
 return param_1 + 10;
}

/* @@ 0xFFF4ADB8 sub_FFF4ADB8 | 82B | ghidra | callers(3): sub_FFF4AE8A, sub_FFF4AEBE, sub_FFF4AF12 */
char * sub_FFF4ADB8(char *param_1)
{
 char *pcVar1;
 int iVar2;
 char *pcVar3;
 char local_10;
 char local_f;
 char local_e;
 undefined2 local_d;
 char acStack_b [4];
 char local_7;
 sub_FFF54E4F(&local_10);
 if (local_10 == '0') {
  pcVar3 = param_1;
  if (local_f == '0') goto LAB_fff4add9;
 }
 else {
  pcVar3 = param_1 + 1;
  *param_1 = local_10;
 }
 param_1 = pcVar3 + 1;
 *pcVar3 = local_f;
LAB_fff4add9:
 *param_1 = local_e;
 *(undefined2 *)(param_1 + 1) = local_d;
 pcVar3 = param_1 + 4;
 param_1[3] = '.';
 pcVar1 = acStack_b;
 for (iVar2 = 3; iVar2 != 0; iVar2 = iVar2 + -1) {
  *pcVar3 = *pcVar1;
  pcVar3 = pcVar3 + 1;
  pcVar1 = pcVar1 + 1;
 }
 param_1[7] = ',';
 param_1[8] = local_7;
 param_1[9] = ',';
 return param_1 + 10;
}

/* @@ 0xFFF4AE0A sub_FFF4AE0A | 128B | ghidra | callers(1): sub_FFF4AEBE */
char * sub_FFF4AE0A(char *param_1)
{
 uint uVar1;
 undefined *puVar2;
 char *pcVar3;
 char *pcVar4;
 byte abStack_14 [4];
 char acStack_10 [7];
 char local_9;
 uVar1 = sub_FFF54E2B('\x01');
 pcVar3 = param_1 + 1;
 if (uVar1 != 0x7fffffff) {
  if ((int)uVar1 < 0) {
   *param_1 = '-';
   pcVar4 = param_1 + 2;
   uVar1 = -uVar1;
   param_1 = pcVar3;
   pcVar3 = pcVar4;
  }
  puVar2 = sub_FFF4A8FB(uVar1);
  sub_FFF1AA0A((int)abStack_14,(uint)puVar2,4);
  sub_FFF1ACD2(acStack_10,abStack_14,4);
  pcVar4 = acStack_10;
  uVar1 = 1;
  do {
   pcVar4 = pcVar4 + 1;
   if (*pcVar4 != '0') break;
   uVar1 = uVar1 + 1 & 0xff;
  } while (uVar1 < 6);
  for (; uVar1 < 7; uVar1 = uVar1 + 1 & 0xff) {
   *param_1 = acStack_10[uVar1];
   param_1 = pcVar3;
   pcVar3 = pcVar3 + 1;
  }
  *param_1 = '.';
  param_1 = pcVar3 + 1;
  *pcVar3 = local_9;
  pcVar3 = pcVar3 + 2;
 }
 *param_1 = ',';
 return pcVar3;
}

/* @@ 0xFFF4AE8A sub_FFF4AE8A | 52B | ghidra | callers(1): sub_FFF4ACA0 | strings: $GPGLL,; 000000.00,A,A */
uint sub_FFF4AE8A(undefined1 *param_1)
{
 undefined1 *puVar1;
 char *pcVar2;
 char *pcVar3;
 undefined1 *puVar4;
 char *pcVar5;
 int iVar6;
 puVar4 = &aGpgll;
 puVar1 = param_1;
 for (iVar6 = 7; iVar6 != 0; iVar6 = iVar6 + -1) {
  *puVar1 = *puVar4;
  puVar1 = puVar1 + 1;
  puVar4 = puVar4 + 1;
 }
 pcVar2 = sub_FFF4AD74(param_1 + 7);
 pcVar3 = sub_FFF4ADB8(pcVar2);
 pcVar5 = "000000.00,A,A";
 pcVar2 = pcVar3;
 for (iVar6 = 0xd; iVar6 != 0; iVar6 = iVar6 + -1) {
  *pcVar2 = *pcVar5;
  pcVar2 = pcVar2 + 1;
  pcVar5 = pcVar5 + 1;
 }
 puVar1 = sub_FFF4AF54(pcVar3 + 0xd,(int)param_1);
 return (int)puVar1 - (int)param_1 & 0xff;
}

/* @@ 0xFFF4AEBE sub_FFF4AEBE | 84B | ghidra | callers(1): sub_FFF4ACA0 | strings: $GPGGA,; 000000.00,; 1,3,0.0,; M,,M,, */
uint sub_FFF4AEBE(char *param_1)
{
 char *pcVar1;
 undefined1 *puVar2;
 char *pcVar3;
 char *pcVar4;
 int iVar5;
 pcVar3 = "$GPGGA,";
 pcVar1 = param_1;
 for (iVar5 = 7; iVar5 != 0; iVar5 = iVar5 + -1) {
  *pcVar1 = *pcVar3;
  pcVar1 = pcVar1 + 1;
  pcVar3 = pcVar3 + 1;
 }
 pcVar1 = param_1 + 7;
 pcVar3 = "000000.00,";
 for (iVar5 = 10; iVar5 != 0; iVar5 = iVar5 + -1) {
  *pcVar1 = *pcVar3;
  pcVar1 = pcVar1 + 1;
  pcVar3 = pcVar3 + 1;
 }
 pcVar1 = sub_FFF4AD74(param_1 + 0x11);
 pcVar3 = sub_FFF4ADB8(pcVar1);
 pcVar4 = "1,3,0.0,";
 pcVar1 = pcVar3;
 for (iVar5 = 8; iVar5 != 0; iVar5 = iVar5 + -1) {
  *pcVar1 = *pcVar4;
  pcVar1 = pcVar1 + 1;
  pcVar4 = pcVar4 + 1;
 }
 pcVar3 = sub_FFF4AE0A(pcVar3 + 8);
 pcVar4 = "M,,M,,";
 pcVar1 = pcVar3;
 for (iVar5 = 6; iVar5 != 0; iVar5 = iVar5 + -1) {
  *pcVar1 = *pcVar4;
  pcVar1 = pcVar1 + 1;
  pcVar4 = pcVar4 + 1;
 }
 puVar2 = sub_FFF4AF54(pcVar3 + 6,(int)param_1);
 return (int)puVar2 - (int)param_1 & 0xff;
}

/* @@ 0xFFF4AF12 sub_FFF4AF12 | 66B | ghidra | callers(1): sub_FFF4ACA0 | strings: $GPRMC,; 000000.00,A,; ,,,,,A */
uint sub_FFF4AF12(char *param_1)
{
 char *pcVar1;
 undefined1 *puVar2;
 char *pcVar3;
 char *pcVar4;
 int iVar5;
 pcVar3 = "$GPRMC,";
 pcVar1 = param_1;
 for (iVar5 = 7; iVar5 != 0; iVar5 = iVar5 + -1) {
  *pcVar1 = *pcVar3;
  pcVar1 = pcVar1 + 1;
  pcVar3 = pcVar3 + 1;
 }
 pcVar1 = param_1 + 7;
 pcVar3 = "000000.00,A,";
 for (iVar5 = 0xc; iVar5 != 0; iVar5 = iVar5 + -1) {
  *pcVar1 = *pcVar3;
  pcVar1 = pcVar1 + 1;
  pcVar3 = pcVar3 + 1;
 }
 pcVar1 = sub_FFF4AD74(param_1 + 0x13);
 pcVar3 = sub_FFF4ADB8(pcVar1);
 pcVar4 = ",,,,,A";
 pcVar1 = pcVar3;
 for (iVar5 = 6; iVar5 != 0; iVar5 = iVar5 + -1) {
  *pcVar1 = *pcVar4;
  pcVar1 = pcVar1 + 1;
  pcVar4 = pcVar4 + 1;
 }
 puVar2 = sub_FFF4AF54(pcVar3 + 6,(int)param_1);
 return (int)puVar2 - (int)param_1 & 0xff;
}

/* @@ 0xFFF4AF54 sub_FFF4AF54 | 54B | ghidra | callers(3): sub_FFF4AE8A, sub_FFF4AEBE, sub_FFF4AF12 */
undefined1 * sub_FFF4AF54(undefined1 *param_1,int param_2)
{
 byte local_8 [4];
 local_8[0] = sub_FFF1AEA6((byte *)(param_2 + 1),(int)(param_1 + (-1 - param_2)));
 *param_1 = 0x2a;
 sub_FFF1ACD2(param_1 + 1,local_8,2);
 param_1[3] = 0xd;
 param_1[4] = 10;
 return param_1 + 5;
}

/* @@ 0xFFF4AF8A sub_FFF4AF8A | 29B | ghidra | callers(1): sub_FFF43DFA */
void sub_FFF4AF8A(void)
{
 if (DAT_0000e6d4 == '\0') {
  return;
 }
 sub_FFF4A675();
 DAT_0000e6d4 = 0;
 sub_FFF58381();
 return;
}

/* @@ 0xFFF4AFA7 sub_FFF4AFA7 | 10B | ghidra | callers(1): sub_FFF44368 */
void sub_FFF4AFA7(void)
{
 DAT_0000e6d4 = 0;
 return;
}

/* @@ 0xFFF4AFB1 sub_FFF4AFB1 | 30B | ghidra | callers(1): sub_FFF4DC4D */
void sub_FFF4AFB1(void)
{
 DAT_000042c2 = DAT_0000c322;
 DAT_000042c1 = DAT_0000c323;
 DAT_0000dd2b = 0;
 DAT_00000db8 = 0;
 _DAT_000042ba = 0;
 _DAT_000042be = 0;
 DAT_000042c0 = 0;
 return;
}

/* @@ 0xFFF4AFE6 sub_FFF4AFE6 | 49B | ghidra | callers(3): sub_FFF3CB6D, sub_FFF4B000, sub_FFF502BD */
void sub_FFF4AFE6(void)
{
 if ((DAT_0000c322 == DAT_000042c2) || (DAT_000042c2 = DAT_0000c322, DAT_0000c322 == '\0')) {
  return;
 }
 DAT_00000db8 = 0;
 _DAT_000042ba = 0;
 _DAT_000042be = 0;
 DAT_000042c0 = 0;
 return;
}

/* @@ 0xFFF4B000 sub_FFF4B000 | 64B | ghidra | callers(1): sub_FFF3CB71 */
void sub_FFF4B000(void)
{
 if (DAT_0000c323 != DAT_000042c1) {
  DAT_000042c1 = DAT_0000c323;
  DAT_0000dd2b = 1;
  if (DAT_0000c322 != '\0') {
   DAT_00000db8 = 0;
   _DAT_000042ba = 0;
   _DAT_000042be = 0;
   DAT_000042c0 = 0;
   return;
  }
 }
 return;
}

/* @@ 0xFFF4B029 sub_FFF4B029 | 63B | ghidra | callers(1): sub_FFF47001 */
void sub_FFF4B029(undefined1 *param_1,char param_2)
{
 undefined1 uVar1;
 int iVar2;
 uint uVar3;
 iVar2 = sub_FFF54F43();
 if (iVar2 != 0) {
  uVar3 = (uint)DAT_000042ba;
  while (param_2 != '\0') {
   uVar1 = *param_1;
   param_1 = param_1 + 1;
   (&DAT_00003fd8)[uVar3] = uVar1;
   DAT_000042ba = (short)uVar3 + 1;
   uVar3 = (uint)DAT_000042ba;
   param_2 = param_2 + -1;
   if (0x2e1 < uVar3) {
    uVar3 = 0;
    DAT_000042ba = 0;
   }
  }
 }
 return;
}

/* @@ 0xFFF4B068 sub_FFF4B068 | 385B | ghidra | callers(1): sub_FFF47001 | strings: $GPZDA; $GPGGA; $GPGLL; $GPGSA; $GPGSV; $GPRMC; $GPVTG */
byte sub_FFF4B068(char *param_1)
{
 char cVar1;
 char *pcVar2;
 int iVar3;
 byte bVar4;
 if ((DAT_0000c34b == '\0') || (DAT_000042c1 == '\x01')) {
  return 1;
 }
 pcVar2 = "$GPZDA";
 iVar3 = -1;
 do {
  if (iVar3 == 0) break;
  cVar1 = *pcVar2;
  pcVar2 = pcVar2 + 1;
  iVar3 = iVar3 + -1;
 } while (cVar1 != '\0');
 iVar3 = sub_FFF7B5FB(param_1,"$GPZDA",-iVar3 - 2);
 if (iVar3 == 0) {
  DAT_000042bf = DAT_000042bf ^ 1;
  return DAT_000042bf;
 }
 bVar4 = 0;
 if (DAT_0000e9d7 != '\0') {
  pcVar2 = "$GPGGA";
  iVar3 = -1;
  do {
   if (iVar3 == 0) break;
   cVar1 = *pcVar2;
   pcVar2 = pcVar2 + 1;
   iVar3 = iVar3 + -1;
  } while (cVar1 != '\0');
  iVar3 = sub_FFF7B5FB(param_1,"$GPGGA",-iVar3 - 2);
  if (iVar3 == 0) {
   bVar4 = 0x80;
  }
  else {
   pcVar2 = "$GPGLL";
   iVar3 = -1;
   do {
    if (iVar3 == 0) break;
    cVar1 = *pcVar2;
    pcVar2 = pcVar2 + 1;
    iVar3 = iVar3 + -1;
   } while (cVar1 != '\0');
   iVar3 = sub_FFF7B5FB(param_1,"$GPGLL",-iVar3 - 2);
   if (iVar3 == 0) {
    bVar4 = 0x40;
   }
   else {
    pcVar2 = "$GPGSA";
    iVar3 = -1;
    do {
     if (iVar3 == 0) break;
     cVar1 = *pcVar2;
     pcVar2 = pcVar2 + 1;
     iVar3 = iVar3 + -1;
    } while (cVar1 != '\0');
    iVar3 = sub_FFF7B5FB(param_1,"$GPGSA",-iVar3 - 2);
    if (iVar3 == 0) {
     bVar4 = 0x20;
    }
    else {
     pcVar2 = "$GPGSV";
     iVar3 = -1;
     do {
      if (iVar3 == 0) break;
      cVar1 = *pcVar2;
      pcVar2 = pcVar2 + 1;
      iVar3 = iVar3 + -1;
     } while (cVar1 != '\0');
     iVar3 = sub_FFF7B5FB(param_1,"$GPGSV",-iVar3 - 2);
     if (iVar3 == 0) {
      if ((DAT_000042c0 & 2) == 0) {
       bVar4 = 0x10;
      }
      DAT_000042c0 = DAT_000042c0 | 2;
     }
     else {
      pcVar2 = "$GPRMC";
      iVar3 = -1;
      do {
       if (iVar3 == 0) break;
       cVar1 = *pcVar2;
       pcVar2 = pcVar2 + 1;
       iVar3 = iVar3 + -1;
      } while (cVar1 != '\0');
      iVar3 = sub_FFF7B5FB(param_1,"$GPRMC",-iVar3 - 2);
      if (iVar3 == 0) {
       bVar4 = 8;
      }
      else {
       pcVar2 = "$GPVTG";
       iVar3 = -1;
       do {
        if (iVar3 == 0) break;
        cVar1 = *pcVar2;
        pcVar2 = pcVar2 + 1;
        iVar3 = iVar3 + -1;
       } while (cVar1 != '\0');
       iVar3 = sub_FFF7B5FB(param_1,"$GPVTG",-iVar3 - 2);
       if (iVar3 == 0) {
        bVar4 = 4;
       }
      }
     }
    }
   }
  }
  if ((DAT_000042c0 & bVar4) == 0) goto LAB_fff4b1bb;
 }
 DAT_000042c0 = 0;
 DAT_000042be = DAT_000042be ^ 1;
LAB_fff4b1bb:
 if ((bVar4 != 0) && (bVar4 != 0x10)) {
  DAT_000042c0 = DAT_000042c0 & 0xfd;
 }
 DAT_0000e9d7 = 0x4b;
 DAT_000042c0 = DAT_000042c0 | bVar4;
 return DAT_000042be;
}

/* @@ 0xFFF4B1E9 sub_FFF4B1E9 | 53B | ghidra | callers(1): sub_FFF4B21E */
char * sub_FFF4B1E9(char *param_1)
{
 uint uVar1;
 char *pcVar2;
 uVar1 = (uint)(byte)param_1[1];
 pcVar2 = (char *)0x0;
 if (((0x20 < uVar1) && (uVar1 < 0x7f)) &&
  (pcVar2 = &DAT_fff83d9c + (uVar1 - 0x21) * 0xc + (uint)(*param_1 != '/') * 0x468,
  *pcVar2 == 'A')) {
  pcVar2 = "@";
 }
 return pcVar2;
}

/* @@ 0xFFF4B21E sub_FFF4B21E | 18B | ghidra | callers(6): sub_FFF2BC7E, sub_FFF2C1F5, sub_FFF2C9AD, sub_FFF2C9ED, sub_FFF2C9FF */
char sub_FFF4B21E(char *param_1)
{
 char *pcVar1;
 char cVar2;
 pcVar1 = sub_FFF4B1E9(param_1);
 cVar2 = '@';
 if (pcVar1 != (char *)0x0) {
  cVar2 = *pcVar1;
 }
 return cVar2;
}

/* @@ 0xFFF4B230 sub_FFF4B230 | 70B | ghidra | callers(5): sub_FFF2B301, sub_FFF2C1F5, sub_FFF2C9AD, sub_FFF2C9ED, sub_FFF2F4CF */
void sub_FFF4B230(undefined1 *param_1,char param_2)
{
 byte bVar1;
 uint uVar2;
 char *pcVar3;
 uVar2 = 0;
 do {
  bVar1 = 0;
  pcVar3 = &DAT_fff83d9c + uVar2 * 0x468;
  do {
   if (param_2 == *pcVar3) {
    if (uVar2 == 0) {
     *param_1 = 0x2f;
    }
    else {
     *param_1 = 0x5c;
    }
    param_1[1] = bVar1 + 0x21;
    uVar2 = 2;
    break;
   }
   bVar1 = bVar1 + 1;
   pcVar3 = pcVar3 + 0xc;
  } while (bVar1 < 0x5e);
  uVar2 = uVar2 + 1 & 0xff;
  if (1 < uVar2) {
   return;
  }
 } while( true );
}

/* @@ 0xFFF4B276 sub_FFF4B276 | 25B | ghidra | callers(1): sub_FFF4A2C6 */
undefined4 sub_FFF4B276(undefined1 *param_1)
{
 *param_1 = (&DAT_0000c3ab)[(uint)DAT_0000c3aa * 2];
 return 1;
}

/* @@ 0xFFF4B28F sub_FFF4B28F | 25B | ghidra | callers(1): sub_FFF4A2C6 */
undefined4 sub_FFF4B28F(undefined1 *param_1)
{
 *param_1 = (&DAT_0000c3ac)[(uint)DAT_0000c3aa * 2];
 return 1;
}

/* @@ 0xFFF4B2A8 sub_FFF4B2A8 | 124B | ghidra | callers(1): sub_FFF4A2C6 */
undefined4 sub_FFF4B2A8(undefined1 *param_1,char param_2)
{
 int iVar1;
 undefined *puVar2;
 undefined *puVar3;
 undefined4 uVar4;
 bool bVar5;
 byte abStack_c [4];
 uVar4 = 0;
 if (DAT_0000c3a9 != '\0') {
  if (param_2 == '\0') {
   iVar1 = DAT_00000c20;
  }
  else {
   iVar1 = sub_FFF54E59();
  }
  if (iVar1 != 0x7fffffff) {
   *param_1 = 0x41;
   puVar3 = &DAT_000f423f;
   param_1[1] = 0x3d;
   bVar5 = iVar1 < 0;
   if (bVar5) {
    iVar1 = -iVar1;
    puVar3 = &DAT_0001869f;
   }
   puVar2 = (undefined *)((iVar1 + 5) / 10);
   if (puVar3 < puVar2) {
    puVar2 = puVar3;
   }
   sub_FFF1AA0A((int)abStack_c,(uint)puVar2,3);
   sub_FFF1ACD2(param_1 + 2,abStack_c,3);
   if (bVar5) {
    param_1[2] = '-';
   }
   uVar4 = 8;
  }
 }
 return uVar4;
}

/* @@ 0xFFF4B324 sub_FFF4B324 | 29B | ghidra | callers(7): sub_FFF0F487, sub_FFF1E125, sub_FFF385EF, sub_FFF3864E, sub_FFF3C7D0 */
undefined4 sub_FFF4B324(void)
{
 char cVar1;
 undefined4 uVar2;
 uVar2 = 0;
 cVar1 = sub_FFF57C7C(0);
 if ((cVar1 != '\0') || (cVar1 = sub_FFF57C7C(1), cVar1 != '\0')) {
  uVar2 = 1;
 }
 return uVar2;
}

/* @@ 0xFFF4B341 sub_FFF4B341 | 18B | ghidra | callers(0):  */
void sub_FFF4B341(void)
{
 DAT_0000d61a = 0;
 sub_FFF4B46E();
 sub_FFF28759('\0');
 return;
}

/* @@ 0xFFF4B353 sub_FFF4B353 | 14B | ghidra | callers(1): sub_FFF3B63F */
void sub_FFF4B353(void)
{
 DAT_0000d61c = 0;
 sub_FFF28759('\0');
 return;
}

/* @@ 0xFFF4B361 sub_FFF4B361 | 68B | ghidra | callers(3): sub_FFF0FE1D, sub_FFF1FFCB, sub_FFF1FFF1 */
undefined4 sub_FFF4B361(uint param_1)
{
 uint uVar1;
 char cVar2;
 byte bVar3;
 undefined4 uVar4;
 cVar2 = sub_FFF59FB1();
 uVar4 = 0;
 if (cVar2 == '\0') {
  DAT_0000d61a._0_1_ = 0;
 }
 else {
  uVar1 = (uint)DAT_0000d61a._0_1_;
  bVar3 = sub_FFF1AD69(DAT_0000d61a._0_1_,0,cVar2 - 1,param_1 & 0xff);
  if (uVar1 != (int)(char)bVar3) {
   DAT_0000d61a._0_1_ = bVar3;
   sub_FFF4B46E();
   sub_FFF28759('\0');
   uVar4 = 1;
  }
 }
 return uVar4;
}

/* @@ 0xFFF4B3A5 sub_FFF4B3A5 | 67B | ghidra | callers(4): sub_FFF0FE1D, sub_FFF20046, sub_FFF2006D, sub_FFF20093 */
bool sub_FFF4B3A5(uint param_1)
{
 uint uVar1;
 undefined4 uVar2;
 uint uVar3;
 uVar2 = sub_FFF4B45C();
 uVar1 = (uint)DAT_0000d61c;
 DAT_0000d61c = sub_FFF1AD69(DAT_0000d61c,0,(char)uVar2 - 1,param_1 & 0xff);
 uVar3 = (uint)(char)DAT_0000d61c;
 if (uVar1 != uVar3) {
  sub_FFF28759('\0');
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
 }
 return uVar1 != uVar3;
}

/* @@ 0xFFF4B3E8 sub_FFF4B3E8 | 22B | ghidra | callers(2): sub_FFF3B63F, sub_FFF4B3FE */
undefined4 sub_FFF4B3E8(char *param_1)
{
 int iVar1;
 iVar1 = 4;
 do {
  if (*param_1 != -1) {
   return 1;
  }
  param_1 = param_1 + 1;
  iVar1 = iVar1 + -1;
 } while (iVar1 != 0);
 return 0;
}

/* @@ 0xFFF4B3FE sub_FFF4B3FE | 94B | ghidra | callers(2): sub_FFF3006C, sub_FFF4B45C */
int sub_FFF4B3FE(char *param_1)
{
 int iVar1;
 int iVar2;
 char *pcVar3;
 iVar1 = sub_FFF4B3E8(param_1);
 if ((iVar1 == 0) && (iVar1 = sub_FFF4B3E8(param_1 + 4), iVar1 == 0)) {
  if ((*(int *)(param_1 + 8) != 0x7fffffff) ||
   ((*(short *)(param_1 + 0xc) != -1 || (*(short *)(param_1 + 0xe) != -1)))) {
   return 1;
  }
  iVar2 = 2;
  pcVar3 = param_1 + 0x10;
  do {
   if (*pcVar3 != -1) {
    return 1;
   }
   pcVar3 = pcVar3 + 1;
   iVar2 = iVar2 + -1;
  } while (iVar2 != 0);
  iVar2 = 0x2b;
  pcVar3 = param_1 + 0x17;
  do {
   if (*pcVar3 != ' ') {
    return 1;
   }
   pcVar3 = pcVar3 + 1;
   iVar2 = iVar2 + -1;
  } while (iVar2 != 0);
 }
 return iVar1;
}

/* @@ 0xFFF4B45C sub_FFF4B45C | 18B | ghidra | callers(5): sub_FFF1E125, sub_FFF20017, sub_FFF20046, sub_FFF30325, sub_FFF4B3A5 */
undefined4 sub_FFF4B45C(void)
{
 int iVar1;
 iVar1 = sub_FFF4B3FE(&DAT_000034e8);
 if (iVar1 == 0) {
  return 3;
 }
 return 5;
}

/* @@ 0xFFF4B46E sub_FFF4B46E | 180B | ghidra | callers(7): sub_FFF38574, sub_FFF3859C, sub_FFF3B62C, sub_FFF4B361, sub_FFF4B6D7 */
void sub_FFF4B46E(void)
{
 bool bVar1;
 char cVar3;
 uint uVar2;
 undefined4 uVar4;
 uVar4 = 0xfff4b472;
 cVar3 = sub_FFF59FB1();
 if (cVar3 == 0) {
  uVar2 = 0;
 }
 else {
  uVar2 = (int)cVar3 - 1;
 }
 bVar1 = (uVar2 & 0xff) < (uint)DAT_0000d61a._0_1_;
 DAT_0000d61a._0_1_ = bVar1 * (char)uVar2 + !bVar1 * DAT_0000d61a._0_1_;
 if (DAT_0000c0d9 == 0x8b) {
  uVar4 = CONCAT13(DAT_0000d61a._0_1_,(int3)uVar4);
  sub_FFF59FCD(&DAT_000034a6,&DAT_000034a2,&DAT_000034d4,&DAT_000034e8,(short *)0x0,uVar4);
  sub_FFF5CBFC(&DAT_000034ce,&DAT_000034d1,&DAT_000034ce,&DAT_000034d1,
        CONCAT22(DAT_0000c338 * 5,(short)uVar4));
  sub_FFF28759('\0');
  sub_FFF4F836();
  DAT_0000d665 = DAT_0000d665 | 0xf0;
  DAT_0000d61d = 0xff;
  DAT_0000d62f = 0xff;
  DAT_0000d641 = 0xff;
  DAT_0000d653 = 0xff;
 }
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 return;
}

/* @@ 0xFFF4B522 sub_FFF4B522 | 38B | ghidra | callers(1): sub_FFF57EA9 */
void sub_FFF4B522(void)
{
 char cVar1;
 undefined4 uVar2;
 uVar2 = 0xfff4b525;
 cVar1 = sub_FFF4B5A4();
 if (cVar1 == '\0') {
  sub_FFF59FCD((undefined1 *)0x0,(undefined1 *)0x0,(undefined1 *)0x0,&DAT_000034e8,(short *)0x0,
        CONCAT13(DAT_0000d61a._0_1_,(int3)uVar2));
 }
 return;
}

/* @@ 0xFFF4B548 sub_FFF4B548 | 92B | ghidra | callers(1): sub_FFF37194 */
undefined4 sub_FFF4B548(void)
{
 char cVar2;
 bool bVar3;
 undefined1 *puVar1;
 undefined1 *puVar4;
 int iVar5;
 undefined4 uVar6;
 char local_8;
 undefined2 uStack_6;
 cVar2 = sub_FFF59FB1();
 uVar6 = 0;
 if (cVar2 != '\0') {
  bVar3 = sub_FFF4BC1B();
  uVar6 = 0xff;
  if (!bVar3) {
   DAT_0000e6d5 = 1;
   DAT_000039c8 = DAT_000034a2;
   puVar4 = &DAT_000034a6;
   puVar1 = &DAT_000039c9;
   for (iVar5 = 0x2e; iVar5 != 0; iVar5 = iVar5 + -1) {
    *puVar1 = *puVar4;
    puVar1 = puVar1 + 1;
    puVar4 = puVar4 + 1;
   }
   uVar6 = sub_FFF4F9D2();
   local_8 = (char)((uint)uVar6 >> 0x18);
   if (local_8 == '\x02') {
    uStack_6 = (undefined2)uVar6;
    DAT_000039f8 = uStack_6;
   }
   else {
    DAT_000039f8 = 0xffff;
   }
   uVar6 = 5;
  }
 }
 return uVar6;
}

/* @@ 0xFFF4B5A4 sub_FFF4B5A4 | 28B | ghidra | callers(2): sub_FFF37ADE, sub_FFF4B522 */
char sub_FFF4B5A4(void)
{
 char cVar1;
 cVar1 = '\0';
 if (DAT_0000c0d9 != 0x8b) {
  cVar1 = DAT_0000d61c + '\x01';
 }
 return cVar1;
}

/* @@ 0xFFF4B5C0 sub_FFF4B5C0 | 258B | ghidra | callers(0):  */
bool sub_FFF4B5C0(char param_1)
{
 char cVar2;
 int iVar1;
 byte *pbVar3;
 cVar2 = sub_FFF4B5A4();
 pbVar3 = &DAT_fff8d342 + cVar2 * 2;
 if (param_1 == '\x1a') {
  cVar2 = sub_FFF435AA();
  if (cVar2 != '\0') {
   return true;
  }
  if ((DAT_0000d3be & 0x80) != 0) {
   return true;
  }
  if ((*pbVar3 & 0x80) != 0) {
   return true;
  }
  iVar1 = sub_FFF4B787('\0');
  if (iVar1 == 0) {
   return false;
  }
  iVar1 = sub_FFF4B787('\x01');
 }
 else {
  if (param_1 == '0') {
   if (((*pbVar3 & 0x40) == 0) && ((char)DAT_0000d61a == '\0')) {
    return false;
   }
   return true;
  }
  if (param_1 == '1') {
   if ((*pbVar3 & 0x40) != 0) {
    return true;
   }
   if ((char)DAT_0000d61a == '\0') {
    return true;
   }
   return false;
  }
  if ((param_1 == '\x19') || (param_1 == '2')) {
   return (*pbVar3 & 0x10) != 0;
  }
  if (param_1 == '\x1b') {
   if ((*pbVar3 & 8) != 0) {
    return true;
   }
   iVar1 = sub_FFF4B9CE('\0');
   if (iVar1 == 0) {
    return false;
   }
   iVar1 = sub_FFF4B9CE('\x01');
   if (iVar1 == 0) {
    return false;
   }
   iVar1 = sub_FFF4B9CE('\x02');
   if (iVar1 == 0) {
    return false;
   }
   iVar1 = sub_FFF4B9CE('\x03');
  }
  else {
   if (param_1 != '\x1c') {
    if (param_1 == '3') {
     return (*pbVar3 & 2) != 0;
    }
    if (param_1 == '4') {
     return (*pbVar3 & 1) != 0;
    }
    return true;
   }
   if ((*pbVar3 & 4) != 0) {
    return true;
   }
   iVar1 = sub_FFF4B9F6('\0');
   if (iVar1 == 0) {
    return false;
   }
   iVar1 = sub_FFF4B9F6('\x01');
  }
 }
 if (iVar1 == 0) {
  return false;
 }
 return true;
}

/* @@ 0xFFF4B6C2 sub_FFF4B6C2 | 21B | ghidra | callers(5): sub_FFF43DFA, sub_FFF44368, sub_FFF4655C, sub_FFF47B13, sub_FFF499A6 */
char sub_FFF4B6C2(void)
{
 char cVar1;
 DAT_0000e6d5 = 0;
 cVar1 = sub_FFF10EC0();
 if (cVar1 == '\x04') {
  cVar1 = sub_FFF1104E();
  return cVar1;
 }
 return cVar1;
}

/* @@ 0xFFF4B6D7 sub_FFF4B6D7 | 31B | ghidra | callers(1): sub_FFF385EF */
void sub_FFF4B6D7(void)
{
 sub_FFF59A76(DAT_0000d61a._0_1_);
 if (DAT_0000c0d9 == 0x8c) {
  sub_FFF3BF6F();
 }
 sub_FFF4B46E();
 return;
}

/* @@ 0xFFF4B6F6 sub_FFF4B6F6 | 16B | ghidra | callers(1): sub_FFF3864E */
void sub_FFF4B6F6(void)
{
 sub_FFF59A9E();
 DAT_0000d61a._0_1_ = 0;
 sub_FFF4B46E();
 return;
}

/* @@ 0xFFF4B706 sub_FFF4B706 | 122B | ghidra | callers(2): sub_FFF385C4, sub_FFF385CD */
int sub_FFF4B706(char param_1)
{
 undefined1 *puVar1;
 undefined1 *puVar2;
 int iVar3;
 int iVar4;
 undefined1 *puVar5;
 undefined1 *puVar6;
 byte *pbVar7;
 byte *pbVar8;
 uint3 in_stack_ffffffd5;
 undefined1 auStack_28 [16];
 puVar1 = auStack_28;
 puVar2 = auStack_28;
 pbVar8 = (byte *)0x0;
 iVar4 = 1;
 pbVar7 = (byte *)0x0;
 puVar6 = (undefined1 *)0x0;
 puVar5 = (undefined *)0x0;
 if (DAT_000034e8 == -1) {
  return 1;
 }
 if (DAT_000034ec != -1) {
  iVar4 = 0;
  if (param_1 == '\0') goto LAB_fff4b761;
  pbVar8 = (byte *)&DAT_000034e8;
  pbVar7 = (byte *)&DAT_000034ec;
  puVar6 = &DAT_000034ce;
  puVar5 = &DAT_000034d1;
  for (iVar3 = 0x10; iVar3 != 0; iVar3 = iVar3 + -1) {
   *puVar1 = 0x20;
   puVar1 = puVar1 + 1;
  }
  puVar1 = &DAT_000034a6;
  for (iVar3 = 8; iVar3 != 0; iVar3 = iVar3 + -1) {
   *puVar2 = *puVar1;
   puVar2 = puVar2 + 1;
   puVar1 = puVar1 + 1;
  }
 }
 if (iVar4 != 0) {
  return iVar4;
 }
LAB_fff4b761:
 iVar4 = sub_FFF55150(param_1,auStack_28,pbVar8,pbVar7,puVar6,puVar5,(uint)in_stack_ffffffd5);
 return iVar4;
}

/* @@ 0xFFF4B780 sub_FFF4B780 | 7B | ghidra | callers(1): sub_FFF3804B */
undefined1 * sub_FFF4B780(void)
{
 return &DAT_000039c9;
}

