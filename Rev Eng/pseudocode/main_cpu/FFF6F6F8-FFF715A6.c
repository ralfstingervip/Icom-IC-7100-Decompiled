/* @@ 0xFFF6F6F8 sub_FFF6F6F8 | 247B | ghidra | callers(1): sub_FFF6F593 */
void sub_FFF6F6F8(void)
{
 uint uVar1;
 byte local_14;
 byte local_13;
 byte local_12;
 byte local_10;
 byte local_f;
 byte local_e;
 byte local_c;
 undefined1 local_b;
 undefined1 local_a;
 undefined1 local_9;
 undefined1 local_8;
 short local_6;
 sub_FFF665AA(&local_14);
 uVar1 = sub_FFF1A958((uint)local_14);
 local_6 = (short)uVar1 + 2000;
 uVar1 = sub_FFF1A958((uint)local_13);
 local_8 = (undefined1)uVar1;
 uVar1 = sub_FFF1A958((uint)local_12);
 local_9 = (undefined1)uVar1;
 uVar1 = sub_FFF1A958((uint)local_10);
 local_a = (undefined1)uVar1;
 uVar1 = sub_FFF1A958((uint)local_f);
 local_b = (undefined1)uVar1;
 uVar1 = sub_FFF1A958((uint)local_e);
 local_c = (byte)uVar1;
 uVar1 = sub_FFF7AA96(&local_c);
 sub_FFF6F638(0,uVar1);
 sub_FFF6F638(1,uVar1);
 if ((DAT_00012798 == '\x02') && (10 < DAT_0000da10)) {
  DAT_0000da10 = 0;
  if (DAT_00012b9b == '\x01') {
   sub_FFF6E395(&DAT_00002bb0,'\x01');
   if (DAT_00002bb0 == -1) {
    DAT_00012b9b = '\0';
LAB_fff6f7cb:
    sub_FFF6FECE();
    return;
   }
  }
  else if (DAT_00012b9c == '\x01') {
   sub_FFF6E39C(&DAT_00002bb8,'\x01');
   if (DAT_00002bb8 == -1) {
    DAT_00012b9c = '\0';
    goto LAB_fff6f7cb;
   }
  }
  else if ((DAT_00002b5c != '\x02') && (DAT_00002b5c != '\x03')) {
   sub_FFF6E3B9(0x2b30);
  }
 }
 return;
}

/* @@ 0xFFF6F7EF sub_FFF6F7EF | 44B | ghidra | callers(1): sub_FFF6F593 */
void sub_FFF6F7EF(void)
{
 int iVar1;
 uint uVar2;
 undefined4 extraout_R2;
 undefined4 extraout_R2_00;
 undefined4 uVar3;
 if ((DAT_00002a68 & 0x80) == 0) {
  return;
 }
 iVar1 = sub_FFF6DDD7();
 if (iVar1 == 0) {
  sub_FFF6FC00('\0');
  uVar3 = extraout_R2;
 }
 else {
  uVar2 = sub_FFF6FC00(DAT_00012798);
  uVar3 = extraout_R2_00;
  if (uVar2 == 0) {
   return;
  }
 }
 sub_FFF6FD3E('\x01',uVar3);
 return;
}

/* @@ 0xFFF6F81B sub_FFF6F81B | 484B | ghidra | callers(1): sub_FFF6F593 | strings: C:\IC-7100\Decode\Rtty; .txt */
int sub_FFF6F81B(void)
{
 char cVar1;
 int iVar2;
 char *pcVar3;
 uint uVar4;
 uint uVar5;
 undefined1 *puVar6;
 char *pcVar7;
 undefined4 *puVar8;
 int iVar9;
 int iVar10;
 int iVar11;
 undefined4 uVar12;
 undefined1 auStack_34 [4];
 int local_30;
 byte local_2c [4];
 undefined4 local_28;
 int local_24;
 uVar5 = (uint)DAT_0000c40a;
 iVar10 = uVar5 * 0x1c;
 iVar11 = 0;
 local_30 = 0;
 DAT_00012798 = 0;
 iVar2 = sub_FFF5E522(auStack_34,8,0);
 if (iVar2 == 0) {
  DAT_00012798 = 1;
  iVar2 = sub_FFF6DDEA(&local_30);
  if (local_30 == 0) {
   iVar2 = -7;
   goto LAB_fff6f9f0;
  }
  if (iVar2 == 0) {
   pcVar3 = &DAT_00002a69;
   pcVar7 = "C:\\IC-7100\\Decode\\Rtty";
   for (iVar9 = 0x16; iVar9 != 0; iVar9 = iVar9 + -1) {
    *pcVar3 = *pcVar7;
    pcVar3 = pcVar3 + 1;
    pcVar7 = pcVar7 + 1;
   }
   sub_FFF64ED7(&DAT_00002a7f,&DAT_000088e0);
   pcVar3 = &DAT_00002a69;
   iVar9 = -1;
   do {
    if (iVar9 == 0) break;
    cVar1 = *pcVar3;
    pcVar3 = pcVar3 + 1;
    iVar9 = iVar9 + -1;
   } while (cVar1 != '\0');
   pcVar7 = &aTxt + (uint)DAT_0000c40a * 5;
   pcVar3 = pcVar3 + -1;
   do {
    if (iVar9 == 0) break;
    cVar1 = *pcVar7;
    pcVar7 = pcVar7 + 1;
    *pcVar3 = cVar1;
    pcVar3 = pcVar3 + 1;
    iVar9 = iVar9 + -1;
   } while (cVar1 != '\0');
   local_2c[0] = 0;
   uVar12 = 0xfff6f8bf;
   uVar4 = sub_FFF7AA96(&DAT_000088e0);
   iVar9 = sub_FFF6DD47(local_2c,(int)(&PTR_DAT_fff87d90)[uVar5 * 7],
             (int)(&PTR_DAT_fff87d94)[uVar5 * 7],uVar4,CONCAT13(8,(int3)uVar12));
   if (iVar9 == 1) {
    DAT_00002bac = *(undefined4 *)((&PTR_DAT_fff87d94)[uVar5 * 7] + (uint)local_2c[0] * 8);
LAB_fff6f940:
    if (iVar9 == 1) {
LAB_fff6f944:
     iVar2 = sub_FFF6DE63(&DAT_00002a69,&DAT_00002a9c);
     DAT_00002a68 = DAT_00002a68 & 0x9f;
     if (DAT_00002a9c < 0x200) {
      pcVar3 = sub_FFF6DD9D();
      if (DAT_0000c40a == 0) {
       uVar5 = sub_FFF6CA56(pcVar3);
      }
      else {
       uVar5 = sub_FFF6C9E2(pcVar3);
      }
      if (DAT_00002a9c < uVar5) {
       DAT_00002a68 = DAT_00002a68 | 0x60;
      }
     }
    }
    else {
     local_24 = sub_FFF7AA96(&DAT_000088e0);
     local_28 = DAT_00002b84;
     puVar6 = (&PTR_DAT_fff87d90)[uVar5 * 7];
     puVar8 = &local_28;
     for (iVar9 = 8; iVar9 != 0; iVar9 = iVar9 + -1) {
      *puVar6 = *(undefined1 *)puVar8;
      puVar6 = puVar6 + 1;
      puVar8 = (undefined4 *)((int)puVar8 + 1);
     }
     sub_FFF6522B(0x2b30,'\0');
     DAT_00002b64 = DAT_0000144c;
     **(int **)(&DAT_fff87da8 + iVar10) = **(int **)(&DAT_fff87da8 + iVar10) + 1;
     DAT_00002bac = DAT_00002b84;
     DAT_00002a9c = 0;
     DAT_00002a68 = DAT_00002a68 & 0xdf | 0x40;
    }
    DAT_00012798 = 2;
   }
   else if (((int)**(undefined4 **)(&DAT_fff87da8 + iVar10) < 0) ||
       (&DAT_000f4240 <= (undefined *)**(undefined4 **)(&DAT_fff87da8 + iVar10))) {
    iVar11 = 3;
   }
   else {
    sub_FFF5CDFA(&DAT_00002b74);
    DAT_00002b78 = **(undefined4 **)(&DAT_fff87da8 + iVar10);
    DAT_00002b7c = sub_FFF651DE(0x2b30,'\0');
    iVar2 = sub_FFF6DE3F(&DAT_00002a69,&DAT_00002b74);
    DAT_00002bac = 0;
    if (iVar2 == -6) {
     DAT_00002bac = DAT_00002b84;
     goto LAB_fff6f944;
    }
    if (iVar2 == 0) goto LAB_fff6f940;
   }
  }
 }
 if (iVar2 == 0) {
  return iVar11;
 }
LAB_fff6f9f0:
 if (iVar11 == 0) {
  iVar11 = sub_FFF6FD12((char)iVar2);
 }
 return iVar11;
}

/* @@ 0xFFF6F9FF sub_FFF6F9FF | 403B | ghidra | callers(1): sub_FFF6F593 */
undefined4 sub_FFF6F9FF(undefined1 *param_1)
{
 uint uVar1;
 char *pcVar2;
 ushort uVar4;
 char *pcVar3;
 char *pcVar5;
 int iVar6;
 int iVar7;
 uint uVar8;
 uint uVar9;
 uint uVar10;
 undefined4 uVar11;
 int iStack_24;
 DAT_00012798 = 2;
 uVar11 = 0;
 pcVar2 = sub_FFF6DD9D();
 uVar10 = 0;
 if ((DAT_00002a68 & 0x40) != 0) {
  if (DAT_0000c40a == '\0') {
   iVar7 = sub_FFF6CA56(pcVar2);
  }
  else {
   iVar7 = sub_FFF6C9E2(pcVar2);
  }
  DAT_00002a68 = DAT_00002a68 & 0xbf;
  pcVar5 = &DAT_0001279b + DAT_000088e8;
  pcVar3 = pcVar2;
  for (iVar6 = iVar7; iVar6 != 0; iVar6 = iVar6 + -1) {
   *pcVar5 = *pcVar3;
   pcVar5 = pcVar5 + 1;
   pcVar3 = pcVar3 + 1;
  }
  DAT_000088e8 = (short)iVar7 + DAT_000088e8;
 }
 if (DAT_0000c40a == '\0') {
  uVar4 = sub_FFF6CA9C(pcVar2);
 }
 else {
  uVar4 = sub_FFF6CB3E(pcVar2);
 }
 uVar8 = (uint)uVar4;
 uVar1 = (uint)DAT_000088e8;
 uVar9 = DAT_00002a9c + uVar1 + uVar8;
 if (DAT_0000c40a != '\0') {
  uVar9 = uVar9 + 0x1b;
 }
 if ((uVar9 < 0x80000000) && (DAT_00002a9c <= uVar9)) {
  pcVar3 = &DAT_0001279b + uVar1;
  if (uVar1 + uVar8 < 0x400) {
   for (; uVar8 != 0; uVar8 = uVar8 - 1) {
    *pcVar3 = *pcVar2;
    pcVar3 = pcVar3 + 1;
    pcVar2 = pcVar2 + 1;
   }
  }
  else {
   pcVar5 = pcVar2;
   for (iVar7 = 0x400 - uVar1; iVar7 != 0; iVar7 = iVar7 + -1) {
    *pcVar3 = *pcVar5;
    pcVar3 = pcVar3 + 1;
    pcVar5 = pcVar5 + 1;
   }
   if ((DAT_00002a68 & 0x80) == 0) {
    sub_FFF5CDFA(&DAT_00002b74);
    DAT_00002b80 = DAT_00002bac;
    uVar10 = sub_FFF6DE4D(&DAT_00002a69,9,&DAT_00002a98,&DAT_00002b74);
    if (uVar10 != 0) goto LAB_fff6fb81;
    DAT_0000da10 = 0;
    DAT_00002a68 = DAT_00002a68 | 0x80;
    if (DAT_00002b58 < DAT_00002b54) {
     DAT_00002b5c = 0;
    }
   }
   if ((DAT_00002a68 & 0x20) != 0) {
    DAT_00002a68 = DAT_00002a68 & 0xdf;
    DAT_00002a9c = 0;
    uVar10 = sub_FFF6DE71(DAT_00002a98,0);
    if (uVar10 != 0) goto LAB_fff6fb81;
   }
   uVar10 = sub_FFF6DDA4(DAT_00002a98,&DAT_0001279b,(int *)&DAT_00002a9c,0x400,&iStack_24);
   pcVar3 = &DAT_0001279b;
   pcVar2 = pcVar2 + (0x400 - (uint)DAT_000088e8);
   for (iVar7 = uVar8 - (0x400 - (uint)DAT_000088e8); iVar7 != 0; iVar7 = iVar7 + -1) {
    *pcVar3 = *pcVar2;
    pcVar3 = pcVar3 + 1;
    pcVar2 = pcVar2 + 1;
   }
   DAT_000088e8 = -(0x400 - DAT_000088e8);
  }
  DAT_000088e8 = uVar4 + DAT_000088e8;
 }
 else {
  uVar10 = sub_FFF6FC00('\0');
  if ((char)uVar10 == '\0') {
   *param_1 = 1;
  }
 }
LAB_fff6fb81:
 if ((char)uVar10 != '\0') {
  uVar11 = sub_FFF6FD12((char)uVar10);
 }
 return uVar11;
}

/* @@ 0xFFF6FB92 sub_FFF6FB92 | 110B | ghidra | callers(1): sub_FFF6FC00 */
void sub_FFF6FB92(void)
{
 char *pcVar1;
 int iVar2;
 int iVar3;
 int local_14;
 pcVar1 = sub_FFF6DD9D();
 iVar2 = sub_FFF6CC88(pcVar1);
 iVar3 = sub_FFF6DDA4(DAT_00002a98,pcVar1,&DAT_00002a9c,iVar2,&local_14);
 if (iVar3 == -7) {
  local_14 = 0;
 }
 else {
  if (iVar3 != 0) {
   return;
  }
  if (iVar2 == local_14) {
   return;
  }
 }
 DAT_00002a9c = DAT_00002a9c - (iVar2 - local_14);
 iVar3 = sub_FFF6DE71(DAT_00002a98,DAT_00002a9c);
 if (iVar3 == 0) {
  sub_FFF6DDA4(DAT_00002a98,pcVar1,&DAT_00002a9c,iVar2,&local_14);
 }
 return;
}

/* @@ 0xFFF6FC00 sub_FFF6FC00 | 274B | ghidra | callers(4): sub_FFF6F593, sub_FFF6F7EF, sub_FFF6F9FF, sub_FFF6FD3E */
uint sub_FFF6FC00(char param_1)
{
 int iVar1;
 uint uVar2;
 undefined4 in_R2;
 undefined4 extraout_R2;
 undefined4 extraout_R2_00;
 undefined4 extraout_R2_01;
 undefined4 extraout_R2_02;
 undefined4 extraout_R2_03;
 undefined1 *puVar3;
 undefined1 *extraout_R3;
 undefined1 *extraout_R3_00;
 undefined1 *extraout_R3_01;
 undefined1 *extraout_R3_02;
 undefined1 *extraout_R3_03;
 undefined *puVar4;
 undefined *extraout_R4;
 undefined *extraout_R4_00;
 int iStack_14;
 puVar3 = &DAT_0000c2b3;
 if (*(int *)(&PTR_DAT_fff87d9c)[(uint)DAT_0000c40a * 7] != -1) {
  (*(code *)(&PTR_sub_FFF6E39C_fff87da4)[(uint)DAT_0000c40a * 7])
       ((&PTR_DAT_fff87d9c)[(uint)DAT_0000c40a * 7],0);
  in_R2 = extraout_R2;
  puVar3 = extraout_R3;
 }
 puVar4 = &DAT_00002b30;
 if (-1 < DAT_00002b60) {
  DAT_00002b5c = 2;
  sub_FFF6E3B9(0x2b30);
  in_R2 = extraout_R2_00;
  puVar3 = extraout_R3_00;
  puVar4 = extraout_R4;
 }
 if ((DAT_00002a68 & 0x80) == 0) {
  if (DAT_00012798 != '\x02') {
   DAT_00012798 = param_1;
   return 0;
  }
  if (param_1 != '\0') {
   DAT_00012798 = param_1;
   return 0;
  }
  sub_FFF5CDFA(&DAT_00002b74);
  DAT_00002b80 = DAT_00002bac;
  sub_FFF6DE4D(&DAT_00002a69,9,&DAT_00002a98,&DAT_00002b74);
  DAT_00002a68 = DAT_00002a68 | 0x80;
  in_R2 = extraout_R2_01;
  puVar3 = extraout_R3_01;
 }
 else if (param_1 != '\0') goto LAB_fff6fcd0;
 if (DAT_000088e8 != 0) {
  sub_FFF6DDA4(DAT_00002a98,&DAT_0001279b,&DAT_00002a9c,(uint)DAT_000088e8,&iStack_14);
  DAT_000088e8 = 0;
  in_R2 = extraout_R2_02;
  puVar3 = extraout_R3_02;
 }
 puVar4 = &DAT_0000c2b3;
 if (DAT_0000c40a != 0) {
  sub_FFF6FB92();
  in_R2 = extraout_R2_03;
  puVar3 = extraout_R3_03;
  puVar4 = extraout_R4_00;
 }
LAB_fff6fcd0:
 DAT_00002a68 = DAT_00002a68 & 0x7f;
 iVar1 = sub_FFF6DE57(DAT_00002a98,in_R2,puVar3,puVar4);
 DAT_00002a98 = 0xffffffff;
 if (iVar1 == 0) {
  iVar1 = sub_FFF6DDD7();
  DAT_00012798 = param_1;
  return (uint)(iVar1 == 0);
 }
 DAT_00012798 = param_1;
 uVar2 = sub_FFF6FD12((char)iVar1);
 return uVar2;
}

/* @@ 0xFFF6FD12 sub_FFF6FD12 | 44B | ghidra | callers(3): sub_FFF6F81B, sub_FFF6F9FF, sub_FFF6FC00 */
undefined4 sub_FFF6FD12(char param_1)
{
 int iVar1;
 int local_4;
 if (param_1 != -7) {
  if (param_1 == -8) {
   return 4;
  }
  local_4 = 0;
  iVar1 = sub_FFF6DDEA(&local_4);
  if ((local_4 != 0) || (iVar1 != 0)) {
   return 1;
  }
 }
 return 2;
}

/* @@ 0xFFF6FD3E sub_FFF6FD3E | 74B | ghidra | callers(2): sub_FFF6F593, sub_FFF6F7EF */
void sub_FFF6FD3E(char param_1,undefined4 param_2)
{
 char cVar1;
 if (param_1 == '\0') {
  sub_FFF35CF7();
  DAT_00012796 = 0;
 }
 else {
  cVar1 = '\0';
  if (param_1 == '\x02') {
   cVar1 = DAT_00012798;
  }
  sub_FFF6FC00(cVar1);
  sub_FFF35CF7();
  DAT_00012796 = 0xff;
 }
 DAT_00012797 = param_1;
 sub_FFF35D14();
 return;
}

/* @@ 0xFFF6FD88 sub_FFF6FD88 | 52B | ghidra | callers(1): sub_FFF70000 */
int sub_FFF6FD88(undefined1 *param_1)
{
 int iVar1;
 undefined1 uVar2;
 sub_FFF35CF7();
 uVar2 = DAT_00012797;
 iVar1 = (int)DAT_00012796;
 sub_FFF35D14();
 *param_1 = 0;
 if (iVar1 == -1) {
  *param_1 = uVar2;
  DAT_00012796 = '\0';
 }
 return iVar1;
}

/* @@ 0xFFF6FDBC sub_FFF6FDBC | 33B | ghidra | callers(1): sub_FFF70000 */
bool sub_FFF6FDBC(void)
{
 bool bVar1;
 sub_FFF35CF7();
 bVar1 = DAT_00012796 == '\0';
 if (bVar1) {
  DAT_00012796 = '\x01';
 }
 sub_FFF35D14();
 return !bVar1;
}

/* @@ 0xFFF6FDDD sub_FFF6FDDD | 33B | ghidra | callers(1): sub_FFF70000 */
bool sub_FFF6FDDD(void)
{
 bool bVar1;
 sub_FFF35CF7();
 bVar1 = DAT_00012796 == '\0';
 if (bVar1) {
  DAT_00012796 = '\x02';
 }
 sub_FFF35D14();
 return !bVar1;
}

/* @@ 0xFFF6FDFE sub_FFF6FDFE | 14B | ghidra | callers(1): sub_FFF701FA */
bool sub_FFF6FDFE(void)
{
 return (DAT_00002a68 & 0x80) != 0;
}

/* @@ 0xFFF6FE0C sub_FFF6FE0C | 10B | ghidra | callers(2): sub_FFF1CC36, sub_FFF29139 */
void sub_FFF6FE0C(void)
{
 DAT_00012799 = 1;
 return;
}

/* @@ 0xFFF6FE16 sub_FFF6FE16 | 20B | ghidra | callers(1): sub_FFF6357E */
void sub_FFF6FE16(void)
{
 DAT_00002b70 = 1;
 DAT_00002b6c = 1;
 sub_FFF6FE3F();
 return;
}

/* @@ 0xFFF6FE2A sub_FFF6FE2A | 7B | ghidra | callers(3): sub_FFF5EC97, sub_FFF5F1C9, sub_FFF6357E */
undefined4 * sub_FFF6FE2A(void)
{
 return &DAT_00002b6c;
}

/* @@ 0xFFF6FE31 sub_FFF6FE31 | 7B | ghidra | callers(3): sub_FFF5EC97, sub_FFF5F1C9, sub_FFF6357E */
undefined4 * sub_FFF6FE31(void)
{
 return &DAT_00002b70;
}

/* @@ 0xFFF6FE38 sub_FFF6FE38 | 7B | ghidra | callers(3): sub_FFF5EC97, sub_FFF5F1C9, sub_FFF6357E */
undefined * sub_FFF6FE38(void)
{
 return &DAT_00002b30;
}

/* @@ 0xFFF6FE3F sub_FFF6FE3F | 143B | ghidra | callers(2): sub_FFF5F2D9, sub_FFF6FE16 */
void sub_FFF6FE3F(void)
{
 undefined1 *puVar1;
 int iVar2;
 DAT_00002b6c = 1;
 DAT_00002b70 = 1;
 DAT_00002b50 = 0;
 DAT_00002b58 = 0;
 DAT_00002b54 = 0x40;
 DAT_00002b5c = 3;
 DAT_00002b60 = 0xffffffff;
 DAT_00002b64 = 0;
 DAT_00002b68 = 0x6060;
 DAT_00012b9b = 0;
 DAT_00002bb0 = 0xffffffff;
 puVar1 = &DAT_00002aa0;
 for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0xff;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_00002aa8;
 for (iVar2 = 0x40; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0xff;
  puVar1 = puVar1 + 1;
 }
 DAT_00012b9c = 0;
 DAT_00002bb8 = 0xffffffff;
 puVar1 = &DAT_00002ae8;
 for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0xff;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_00002af0;
 for (iVar2 = 0x40; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0xff;
  puVar1 = puVar1 + 1;
 }
 return;
}

/* @@ 0xFFF6FECE sub_FFF6FECE | 67B | ghidra | callers(2): sub_FFF6357E, sub_FFF6F6F8 */
void sub_FFF6FECE(void)
{
 undefined1 *puVar1;
 undefined1 *puVar2;
 int iVar3;
 puVar2 = &DAT_07003dc8;
 puVar1 = &DAT_00002aa0;
 for (iVar3 = 8; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = puVar2 + 1;
 }
 puVar1 = &DAT_00002aa8;
 puVar2 = &DAT_07003dd0;
 for (iVar3 = 0x40; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = puVar2 + 1;
 }
 puVar2 = &DAT_07003e10;
 puVar1 = &DAT_00002ae8;
 for (iVar3 = 8; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = puVar2 + 1;
 }
 puVar1 = &DAT_00002af0;
 puVar2 = &DAT_07003e18;
 for (iVar3 = 0x40; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = puVar2 + 1;
 }
 return;
}

/* @@ 0xFFF6FF11 sub_FFF6FF11 | 59B | ghidra | callers(1): sub_FFF64D38 */
void sub_FFF6FF11(void)
{
 DAT_00012b9f = 0;
 DAT_00012b9e = 0;
 DAT_00012ba1 = 0;
 DAT_00012ba2 = 0;
 DAT_00012ba3 = 0;
 DAT_00012b9d = 0;
 DAT_00012ba0 = 0;
 return;
}

/* @@ 0xFFF6FF4C sub_FFF6FF4C | 51B | ghidra | callers(2): sub_FFF0E75E, sub_FFF0EC95 */
void sub_FFF6FF4C(void)
{
 if ((DAT_00012b9f == '\x01') && (DAT_00012b9e == '\0')) {
  DAT_00012b9e = 1;
  sub_FFF6CCA1();
  sub_FFF6CF6F(DAT_00008ce1 != '\0');
  return;
 }
 return;
}

/* @@ 0xFFF6FF7F sub_FFF6FF7F | 118B | ghidra | callers(1): sub_FFF70000 */
void sub_FFF6FF7F(void)
{
 bool bVar1;
 int iVar2;
 if ((DAT_00011a24 == '\x04') || (DAT_00011a24 == '\x03')) {
  bVar1 = true;
 }
 else {
  bVar1 = false;
 }
 if (DAT_0000c430 == '\x01') {
  if (DAT_00012b9f == '\0') {
   sub_FFF6CC97();
   DAT_00012b9f = '\x01';
   DAT_00012b9e = '\0';
  }
  if ((DAT_00012b9e != '\0') && ((iVar2 = sub_FFF0F33C(), iVar2 == 0 || (!bVar1)))) {
   DAT_00012b9e = 0;
   return;
  }
 }
 else {
  DAT_00012b9f = '\0';
  DAT_00012b9d = 0;
 }
 return;
}

/* @@ 0xFFF6FFF6 sub_FFF6FFF6 | 10B | nofunc | callers(1): sub_FFF6FF7F */


/* @@ 0xFFF70000 sub_FFF70000 | 506B | ghidra | callers(1): sub_FFF64DFE */
void sub_FFF70000(void)
{
 int iVar1;
 uint uVar2;
 bool bVar3;
 char local_34 [4];
 char local_30;
 undefined1 local_2c;
 char local_28;
 char local_24;
 char local_20;
 char local_1c;
 char local_18;
 undefined1 local_14;
 char local_10;
 char local_c;
 char local_8;
 char local_4;
 if ((DAT_00011a24 == '\x04') || (local_30 = '\0', DAT_00011a24 == '\x03')) {
  local_30 = '\x01';
 }
 sub_FFF6FF7F();
 iVar1 = sub_FFF6FD88(local_34);
 local_2c = (undefined1)iVar1;
 if (iVar1 == 0) {
  if (DAT_00012ba0 == '\x03') {
   DAT_00012ba0 = '\0';
  }
  goto LAB_fff700c5;
 }
 if (iVar1 != -1) goto LAB_fff700c5;
 local_28 = '\0';
 if ((DAT_00011a24 == '\x03') || (DAT_00011a24 == '\x04')) {
  if (local_34[0] == '\x01') {
   sub_FFF6593C(0xd);
   if (DAT_00011a27 != '\0') {
LAB_fff700a7:
    DAT_00012b9d = '\x01';
   }
  }
  else {
   if (local_34[0] != '\x02') {
    if (local_34[0] == '\x03') {
     uVar2 = 0xd;
    }
    else {
     if (local_34[0] != '\x04') goto LAB_fff700b0;
     uVar2 = 0xf;
    }
    sub_FFF6593C(uVar2);
    goto LAB_fff700a7;
   }
   if (DAT_00012ba0 == '\0') {
    sub_FFF6593C(0xe);
   }
   local_28 = '\x01';
  }
LAB_fff700b0:
  if (local_34[0] != '\x02') goto LAB_fff700b3;
 }
 else {
  sub_FFF6593C(0xd);
LAB_fff700b3:
  DAT_00012ba3 = '\x01';
 }
 DAT_00012ba0 = local_28;
LAB_fff700c5:
 if (DAT_0000c430 != DAT_00012ba1) {
  if (DAT_0000c430 == '\0') {
   DAT_00012ba3 = '\x01';
  }
  DAT_00012ba1 = DAT_0000c430;
 }
 if (local_30 != DAT_00012ba2) {
  if (local_30 == '\0') {
   DAT_00012ba3 = '\x01';
  }
  DAT_00012ba2 = local_30;
 }
 if (DAT_00012ba3 != '\0') {
  local_24 = DAT_000120b1;
  local_20 = DAT_000120b0;
  local_1c = DAT_000120b3;
  local_18 = DAT_000120b2;
  if (((DAT_000120b1 == DAT_000120b3) && (DAT_000120b0 == DAT_000120b2)) &&
   (local_14 = sub_FFF6FDDD(), !(bool)local_14)) {
   DAT_00012ba3 = '\0';
  }
 }
 if ((DAT_00011620 != '\0') && (DAT_00011620 = '\0', DAT_00012ba0 == '\x01')) {
  DAT_00012ba0 = '\x02';
 }
 if (((local_30 == '\0') || (DAT_00012b9d != '\0')) || (DAT_00012ba0 == '\x01')) {
  sub_FFF6CC97();
 }
 if ((local_30 == '\0') || (DAT_00011a26 != '\0')) {
  DAT_00012b9d = '\0';
  DAT_00012ba0 = '\0';
 }
 else {
  local_10 = DAT_000120b1;
  local_c = DAT_000120b0;
  local_8 = DAT_000120b3;
  local_4 = DAT_000120b2;
  if (((DAT_000120b1 != DAT_000120b3) || (DAT_000120b0 != DAT_000120b2)) &&
   ((bVar3 = sub_FFF6FDBC(), !bVar3 && (DAT_00012ba0 == '\x02')))) {
   DAT_00012ba0 = 3;
   return;
  }
 }
 return;
}

/* @@ 0xFFF701FA sub_FFF701FA | 65B | ghidra | callers(1): sub_FFF0C94B */
undefined1 sub_FFF701FA(void)
{
 bool bVar1;
 undefined1 local_14;
 local_14 = 0;
 if (((DAT_000120b1 != DAT_000120b3) || (DAT_000120b0 != DAT_000120b2)) ||
  (bVar1 = sub_FFF6FDFE(), bVar1)) {
  local_14 = 1;
 }
 return local_14;
}

/* @@ 0xFFF7023B sub_FFF7023B | 10B | ghidra | callers(1): sub_FFF0D83B */
void sub_FFF7023B(void)
{
 DAT_00012ba3 = 1;
 return;
}

/* @@ 0xFFF70245 sub_FFF70245 | 3B | ghidra | callers(35): sub_FFF703EC, sub_FFF704D3, sub_FFF7057E, sub_FFF706AD, sub_FFF706E6 */
undefined4 sub_FFF70245(void)
{
 return 0;
}

/* @@ 0xFFF70248 sub_FFF70248 | 1B | ghidra | callers(0):  */
void sub_FFF70248(void)
{
 return;
}

/* @@ 0xFFF70249 sub_FFF70249 | 11B | ghidra | callers(0):  */
undefined2 sub_FFF70249(undefined1 *param_1)
{
 return CONCAT11(param_1[1],*param_1);
}

/* @@ 0xFFF70254 sub_FFF70254 | 19B | ghidra | callers(0):  */
undefined4 sub_FFF70254(undefined1 *param_1)
{
 return CONCAT31(CONCAT21(CONCAT11(param_1[3],param_1[2]),param_1[1]),*param_1);
}

/* @@ 0xFFF70267 sub_FFF70267 | 12B | ghidra | callers(1): sub_FFF7095B */
void sub_FFF70267(undefined1 *param_1,undefined4 param_2)
{
 *param_1 = (char)param_2;
 param_1[1] = (char)((uint)param_2 >> 8);
 return;
}

/* @@ 0xFFF70273 sub_FFF70273 | 36B | ghidra | callers(0):  */
void sub_FFF70273(undefined1 *param_1,undefined4 param_2)
{
 *param_1 = (char)param_2;
 param_1[1] = (char)((uint)param_2 >> 8);
 param_1[2] = (char)((uint)param_2 >> 0x10);
 param_1[3] = (char)((uint)param_2 >> 0x18);
 return;
}

/* @@ 0xFFF70297 sub_FFF70297 | 2B | ghidra | callers(0):  */
int sub_FFF70297(char *param_1,char *param_2,short param_3)
{
 int iVar1;
 iVar1 = sub_FFF702A7(param_1,param_2,param_3);
 return iVar1;
}

/* @@ 0xFFF702A7 sub_FFF702A7 | 27B | ghidra | callers(1): sub_FFF70297 */
int sub_FFF702A7(char *param_1,char *param_2,short param_3)
{
 while( true ) {
  if (param_3 == 0) {
   return 0;
  }
  if ((int)*param_1 != (int)*param_2) break;
  param_1 = param_1 + 1;
  param_2 = param_2 + 1;
  param_3 = param_3 + -1;
 }
 return (int)*param_1 - (int)*param_2;
}

/* @@ 0xFFF702B4 sub_FFF702B4 | 50B | ghidra | callers(0):  */
void sub_FFF702B4(undefined1 *param_1,undefined1 *param_2,ushort param_3)
{
 undefined1 uVar1;
 undefined1 *puVar2;
 uint uVar3;
 undefined1 *puVar4;
 uVar3 = (uint)param_3;
 if (param_2 < param_1) {
  puVar4 = param_1 + (uVar3 - 1);
  puVar2 = param_2 + (uVar3 - 1);
  for (; (uVar3 & 0xffff) != 0; uVar3 = (uVar3 & 0xffff) - 1) {
   uVar1 = *puVar2;
   puVar2 = puVar2 + -1;
   *puVar4 = uVar1;
   puVar4 = puVar4 + -1;
  }
 }
 else {
  for (; (uVar3 & 0xffff) != 0; uVar3 = (uVar3 & 0xffff) - 1) {
   uVar1 = *param_2;
   param_2 = param_2 + 1;
   *param_1 = uVar1;
   param_1 = param_1 + 1;
  }
 }
 return;
}

/* @@ 0xFFF702E6 sub_FFF702E6 | 18B | ghidra | callers(1): sub_FFF71111 */
void sub_FFF702E6(undefined1 *param_1,undefined1 *param_2,short param_3)
{
 undefined1 uVar1;
 for (; param_3 != 0; param_3 = param_3 + -1) {
  uVar1 = *param_2;
  param_2 = param_2 + 1;
  *param_1 = uVar1;
  param_1 = param_1 + 1;
 }
 return;
}

/* @@ 0xFFF702F8 sub_FFF702F8 | 18B | ghidra | callers(0):  */
void sub_FFF702F8(undefined2 *param_1,undefined2 *param_2,short param_3)
{
 undefined2 uVar1;
 for (; param_3 != 0; param_3 = param_3 + -1) {
  uVar1 = *param_2;
  param_2 = param_2 + 1;
  *param_1 = uVar1;
  param_1 = param_1 + 1;
 }
 return;
}

/* @@ 0xFFF7030A sub_FFF7030A | 15B | ghidra | callers(3): sub_FFF70E8D, sub_FFF70FBB, sub_FFF71066 */
void sub_FFF7030A(undefined1 *param_1,undefined1 param_2,short param_3)
{
 for (; param_3 != 0; param_3 = param_3 + -1) {
  *param_1 = param_2;
  param_1 = param_1 + 1;
 }
 return;
}

/* @@ 0xFFF70319 sub_FFF70319 | 29B | ghidra | callers(0):  */
char * sub_FFF70319(char *param_1,char *param_2)
{
 char *pcVar1;
 for (pcVar1 = param_1; *pcVar1 != '\0'; pcVar1 = pcVar1 + 1) {
 }
 for (; *param_2 != '\0'; param_2 = param_2 + 1) {
  *pcVar1 = *param_2;
  pcVar1 = pcVar1 + 1;
 }
 *pcVar1 = '\0';
 return param_1;
}

/* @@ 0xFFF70336 sub_FFF70336 | 1B | ghidra | callers(0):  */
int sub_FFF70336(char *param_1,char *param_2)
{
 int iVar1;
 iVar1 = sub_FFF7033F(param_1,param_2);
 return iVar1;
}

/* @@ 0xFFF7033F sub_FFF7033F | 23B | ghidra | callers(1): sub_FFF70336 */
int sub_FFF7033F(char *param_1,char *param_2)
{
 int iVar1;
 while( true ) {
  iVar1 = (int)*param_1;
  if (iVar1 != *param_2) {
   return iVar1 - *param_2;
  }
  if (iVar1 == 0) break;
  param_1 = param_1 + 1;
  param_2 = param_2 + 1;
 }
 return 0;
}

/* @@ 0xFFF7034E sub_FFF7034E | 20B | ghidra | callers(0):  */
char * sub_FFF7034E(char *param_1,char *param_2)
{
 char *pcVar1;
 pcVar1 = param_1;
 for (; *param_2 != '\0'; param_2 = param_2 + 1) {
  *pcVar1 = *param_2;
  pcVar1 = pcVar1 + 1;
 }
 *pcVar1 = '\0';
 return param_1;
}

/* @@ 0xFFF70362 sub_FFF70362 | 16B | ghidra | callers(0):  */
uint sub_FFF70362(char *param_1)
{
 char *pcVar1;
 for (pcVar1 = param_1; *pcVar1 != '\0'; pcVar1 = pcVar1 + 1) {
 }
 return (int)pcVar1 - (int)param_1 & 0xffff;
}

/* @@ 0xFFF70372 sub_FFF70372 | 5B | ghidra | callers(8): sub_FFF703EC, sub_FFF704D3, sub_FFF7057E, sub_FFF706E6, sub_FFF70974 */
void sub_FFF70372(int param_1)
{
 do {
  param_1 = param_1 + -1;
 } while (param_1 != 0);
 return;
}

/* @@ 0xFFF70377 sub_FFF70377 | 10B | ghidra | callers(1): sub_FFF7167D */
void sub_FFF70377(void)
{
 DAT_00012bb0 = 0;
 return;
}

/* @@ 0xFFF70381 sub_FFF70381 | 9B | ghidra | callers(1): sub_FFF70E79 */
undefined1 sub_FFF70381(void)
{
 return DAT_00012bb0;
}

/* @@ 0xFFF7038A sub_FFF7038A | 45B | ghidra | callers(1): sub_FFF7167D */
void sub_FFF7038A(void)
{
 byte bVar1;
 bVar1 = DAT_0008c022;
 DAT_0008c022 = bVar1 | 8;
 bVar1 = DAT_0008c002;
 DAT_0008c002 = bVar1 | 8;
 bVar1 = DAT_0008c022;
 DAT_0008c022 = bVar1 | 8;
 bVar1 = DAT_0008c062;
 DAT_0008c062 = bVar1 | 2;
 bVar1 = DAT_0008c002;
 DAT_0008c002 = bVar1 & 0xfd;
 bVar1 = DAT_0008c022;
 DAT_0008c022 = bVar1 | 1;
 bVar1 = DAT_0008c002;
 DAT_0008c002 = bVar1 | 1;
 bVar1 = DAT_0008c022;
 DAT_0008c022 = bVar1 | 1;
 bVar1 = DAT_0008c022;
 DAT_0008c022 = bVar1 | 4;
 bVar1 = DAT_0008c002;
 DAT_0008c002 = bVar1 | 4;
 bVar1 = DAT_0008c022;
 DAT_0008c022 = bVar1 | 4;
 bVar1 = DAT_0008c065;
 DAT_0008c065 = bVar1 | 0x20;
 bVar1 = DAT_0008c005;
 DAT_0008c005 = bVar1 & 0xdf;
 return;
}

/* @@ 0xFFF703B7 sub_FFF703B7 | 21B | ghidra | callers(3): sub_FFF716AC, sub_FFF71742, sub_FFF718BC */
void sub_FFF703B7(void)
{
 byte bVar1;
 bVar1 = DAT_0008c022;
 DAT_0008c022 = bVar1 | 8;
 bVar1 = DAT_0008c002;
 DAT_0008c002 = bVar1 | 8;
 bVar1 = DAT_0008c022;
 DAT_0008c022 = bVar1 | 8;
 bVar1 = DAT_0008c005;
 DAT_0008c005 = bVar1 & 0xdf;
 return;
}

/* @@ 0xFFF703CC sub_FFF703CC | 15B | ghidra | callers(2): sub_FFF7167D, sub_FFF7170F */
void sub_FFF703CC(void)
{
 byte bVar1;
 bVar1 = DAT_0008c002;
 DAT_0008c002 = bVar1 & 0xf7;
 bVar1 = DAT_0008c005;
 DAT_0008c005 = bVar1 & 0xdf;
 return;
}

/* @@ 0xFFF703DB sub_FFF703DB | 17B | ghidra | callers(1): sub_FFF71A5E */
bool sub_FFF703DB(void)
{
 byte bVar1;
 bVar1 = DAT_0008c045;
 return (bVar1 & 0x20) == 0;
}

/* @@ 0xFFF703EC sub_FFF703EC | 231B | ghidra | callers(13): sub_FFF70974, sub_FFF70B3A, sub_FFF70DB3, sub_FFF70EF6, sub_FFF70FBB */
int sub_FFF703EC(char param_1)
{
 byte bVar1;
 int iVar2;
 undefined4 in_R2;
 ushort in_R3;
 short in_R4;
 char cVar3;
 undefined1 local_1c;
 undefined1 uStack_1b;
 undefined1 uStack_1a;
 undefined1 uStack_19;
 local_1c = (undefined1)((uint)in_R2 >> 0x18);
 DAT_00012ba5 = local_1c;
 uStack_1b = (undefined1)((uint)in_R2 >> 0x10);
 DAT_00012ba6 = uStack_1b;
 uStack_1a = (undefined1)((uint)in_R2 >> 8);
 DAT_00012ba7 = uStack_1a;
 uStack_19 = (undefined1)in_R2;
 DAT_00012ba8 = uStack_19;
 DAT_00012ba4 = param_1;
 DAT_00012ba9 = sub_FFF70909((byte *)&DAT_00012ba4);
 DAT_00012baa = 0xff;
 do {
  if (in_R4 == 0) {
   if ((DAT_00012bab & 1) != 0) {
    sub_FFF70245();
    return -6;
   }
LAB_fff704b5:
   sub_FFF70245();
   return -7;
  }
  sub_FFF704D3(1);
  iVar2 = sub_FFF7057E(7,(byte *)&DAT_00012ba4);
  if (-1 < iVar2) {
   sub_FFF70372(3);
   DAT_00012bab = 0xff;
   cVar3 = '\b';
   do {
    sub_FFF70636(1,&DAT_00012bab);
    if ((DAT_00012bab & 0x80) == 0) break;
    cVar3 = cVar3 + -1;
   } while (cVar3 != '\0');
   if (cVar3 == '\0') {
    sub_FFF704D3(1);
    goto LAB_fff704b5;
   }
   in_R3 = in_R3 & 0xff;
   if (1 < in_R3) {
    in_R3 = in_R3 - 1 & 0xff;
    iVar2 = sub_FFF70636(in_R3,&DAT_00012bac);
    if (iVar2 < 0) {
     sub_FFF704D3(1);
     sub_FFF70245();
     return iVar2;
    }
   }
   if (DAT_00012ba4 == 'L') {
    bVar1 = DAT_00012bab & 0xbe;
   }
   else {
    bVar1 = DAT_00012bab & 0xfe;
   }
   if (bVar1 == 0) {
    return 0;
   }
  }
  in_R4 = in_R4 + -1;
 } while( true );
}

/* @@ 0xFFF704D3 sub_FFF704D3 | 171B | ghidra | callers(4): sub_FFF703EC, sub_FFF70EF6, sub_FFF71245, sub_FFF71491 */
undefined4 sub_FFF704D3(short param_1)
{
 byte bVar1;
 short sVar2;
 DAT_00012bb0 = 1;
 DAT_00088242 = 0xa0;
 bVar1 = DAT_00088244;
 if ((bVar1 & 0x20) != 0) {
  bVar1 = DAT_00088244;
  DAT_00088244 = bVar1 & 0xdf;
  do {
   bVar1 = DAT_00088244;
  } while ((bVar1 & 0x20) != 0);
 }
 bVar1 = DAT_00088244;
 if ((bVar1 & 0x10) != 0) {
  bVar1 = DAT_00088244;
  DAT_00088244 = bVar1 & 0xef;
  do {
   bVar1 = DAT_00088244;
  } while ((bVar1 & 0x10) != 0);
 }
 bVar1 = DAT_00088244;
 if ((bVar1 & 8) != 0) {
  bVar1 = DAT_00088244;
  DAT_00088244 = bVar1 & 0xf7;
  do {
   bVar1 = DAT_00088244;
  } while ((bVar1 & 8) != 0);
 }
 sVar2 = -0x3cb0;
 do {
  while (bVar1 = DAT_000870d8, (bVar1 & 1) == 0) {
   sVar2 = sVar2 + -1;
   if (sVar2 == 0) {
    DAT_00088242 = 0;
    goto LAB_fff70571;
   }
   sub_FFF70372(3);
  }
  param_1 = param_1 + -1;
  bVar1 = DAT_000870d8;
  DAT_000870d8 = bVar1 & 0xfe;
  DAT_00088243 = 0xff;
 } while (param_1 != 0);
 while( true ) {
  bVar1 = DAT_00088244;
  if ((bVar1 & 4) != 0) {
   DAT_00088242 = 0;
   DAT_00012bb0 = 0;
   return 0;
  }
  sVar2 = sVar2 + -1;
  if (sVar2 == 0) break;
  sub_FFF70372(3);
 }
 DAT_00088242 = 0;
LAB_fff70571:
 sub_FFF70245();
 DAT_00012bb0 = 0;
 return 0xfffffffe;
}

/* @@ 0xFFF7057E sub_FFF7057E | 184B | ghidra | callers(5): sub_FFF703EC, sub_FFF71378, sub_FFF71441, sub_FFF71491, sub_FFF71556 */
undefined4 sub_FFF7057E(short param_1,byte *param_2)
{
 byte bVar1;
 byte bVar2;
 short sVar3;
 DAT_00012bb0 = 1;
 DAT_00088242 = 0xa0;
 bVar1 = DAT_00088244;
 if ((bVar1 & 0x20) != 0) {
  bVar1 = DAT_00088244;
  DAT_00088244 = bVar1 & 0xdf;
  do {
   bVar1 = DAT_00088244;
  } while ((bVar1 & 0x20) != 0);
 }
 bVar1 = DAT_00088244;
 if ((bVar1 & 0x10) != 0) {
  bVar1 = DAT_00088244;
  DAT_00088244 = bVar1 & 0xef;
  do {
   bVar1 = DAT_00088244;
  } while ((bVar1 & 0x10) != 0);
 }
 bVar1 = DAT_00088244;
 if ((bVar1 & 8) != 0) {
  bVar1 = DAT_00088244;
  DAT_00088244 = bVar1 & 0xf7;
  do {
   bVar1 = DAT_00088244;
  } while ((bVar1 & 8) != 0);
 }
 sVar3 = -0x3cb0;
 do {
  while (bVar1 = DAT_000870d8, (bVar1 & 1) == 0) {
   sVar3 = sVar3 + -1;
   if (sVar3 == 0) {
    DAT_00088242 = 0;
    goto LAB_fff70629;
   }
   sub_FFF70372(3);
  }
  bVar1 = *param_2;
  param_2 = param_2 + 1;
  param_1 = param_1 + -1;
  bVar2 = DAT_000870d8;
  DAT_000870d8 = bVar2 & 0xfe;
  DAT_00088243 = (&DAT_fff9d28e)[bVar1];
 } while (param_1 != 0);
 while( true ) {
  bVar1 = DAT_00088244;
  if ((bVar1 & 4) != 0) {
   DAT_00088242 = 0;
   DAT_00012bb0 = 0;
   return 0;
  }
  sVar3 = sVar3 + -1;
  if (sVar3 == 0) break;
  sub_FFF70372(3);
 }
 DAT_00088242 = 0;
LAB_fff70629:
 sub_FFF70245();
 DAT_00012bb0 = 0;
 return 0xfffffffe;
}

/* @@ 0xFFF70636 sub_FFF70636 | 119B | ghidra | callers(5): sub_FFF703EC, sub_FFF706AD, sub_FFF70FBB, sub_FFF71066, sub_FFF71609 */
undefined4 sub_FFF70636(short param_1,byte *param_2)
{
 byte bVar1;
 DAT_00088242 = 0xf0;
 bVar1 = DAT_00088244;
 if ((bVar1 & 0x20) != 0) {
  bVar1 = DAT_00088244;
  DAT_00088244 = bVar1 & 0xdf;
  do {
   bVar1 = DAT_00088244;
  } while ((bVar1 & 0x20) != 0);
 }
 bVar1 = DAT_00088244;
 if ((bVar1 & 0x10) != 0) {
  bVar1 = DAT_00088244;
  DAT_00088244 = bVar1 & 0xef;
  do {
   bVar1 = DAT_00088244;
  } while ((bVar1 & 0x10) != 0);
 }
 bVar1 = DAT_00088244;
 if ((bVar1 & 8) != 0) {
  bVar1 = DAT_00088244;
  DAT_00088244 = bVar1 & 0xf7;
  do {
   bVar1 = DAT_00088244;
  } while ((bVar1 & 8) != 0);
 }
 do {
  bVar1 = DAT_000870d8;
 } while ((bVar1 & 1) == 0);
 DAT_00088243 = 0xff;
 do {
  do {
   bVar1 = DAT_00088244;
  } while ((bVar1 & 0x40) == 0);
  bVar1 = DAT_00088245;
  *param_2 = bVar1;
  if (param_1 != 1) {
   DAT_00088243 = 0xff;
  }
  param_1 = param_1 + -1;
  *param_2 = (&DAT_fff9d28e)[*param_2];
  param_2 = param_2 + 1;
 } while (param_1 != 0);
 DAT_00088242 = 0;
 DAT_00012bb0 = 0;
 return 0;
}

/* @@ 0xFFF706AD sub_FFF706AD | 57B | ghidra | callers(4): sub_FFF70FBB, sub_FFF71066, sub_FFF71245, sub_FFF715D5 */
int sub_FFF706AD(int param_1,byte param_2)
{
 int iVar1;
 byte local_10 [4];
 while( true ) {
  if (param_1 == 0) {
   return -7;
  }
  iVar1 = sub_FFF70636(1,local_10);
  if (iVar1 < 0) break;
  if (param_2 == local_10[0]) {
   return 0;
  }
  param_1 = param_1 + -1;
 }
 sub_FFF70245();
 return iVar1;
}

/* @@ 0xFFF706E6 sub_FFF706E6 | 316B | ghidra | callers(2): sub_FFF71441, sub_FFF71556 */
undefined4 sub_FFF706E6(byte *param_1)
{
 byte bVar1;
 uint uVar2;
 byte bVar3;
 ushort uVar4;
 short sVar5;
 short sVar6;
 byte local_20;
 byte bStack_1f;
 uVar2 = SYSTEM_MSTPCRB;
 SYSTEM_MSTPCRB = uVar2 & 0xff7fffff;
 DAT_00088280 = 0x87;
 DAT_00012bb0 = 1;
 DAT_00088242 = 0xa0;
 bVar1 = DAT_00088244;
 if ((bVar1 & 0x20) != 0) {
  bVar1 = DAT_00088244;
  DAT_00088244 = bVar1 & 0xdf;
  do {
   bVar1 = DAT_00088244;
  } while ((bVar1 & 0x20) != 0);
 }
 bVar1 = DAT_00088244;
 if ((bVar1 & 0x10) != 0) {
  bVar1 = DAT_00088244;
  DAT_00088244 = bVar1 & 0xef;
  do {
   bVar1 = DAT_00088244;
  } while ((bVar1 & 0x10) != 0);
 }
 bVar1 = DAT_00088244;
 if ((bVar1 & 8) != 0) {
  bVar1 = DAT_00088244;
  DAT_00088244 = bVar1 & 0xf7;
  do {
   bVar1 = DAT_00088244;
  } while ((bVar1 & 8) != 0);
 }
 sVar5 = -0x3cb0;
 sVar6 = 0x200;
 do {
  DAT_00088281 = *param_1;
  while (bVar1 = DAT_000870d8, (bVar1 & 1) == 0) {
   sVar5 = sVar5 + -1;
   if (sVar5 == 0) {
    DAT_00088242 = 0;
    goto LAB_fff70815;
   }
   sub_FFF70372(3);
  }
  bVar1 = *param_1;
  param_1 = param_1 + 1;
  bVar3 = DAT_000870d8;
  DAT_000870d8 = bVar3 & 0xfe;
  DAT_00088243 = (&DAT_fff9d28e)[bVar1];
  sVar6 = sVar6 + -1;
 } while (sVar6 != 0);
 uVar4 = sub_FFF7095B();
 while (bVar1 = DAT_000870d8, (bVar1 & 1) == 0) {
  sVar5 = sVar5 + -1;
  if (sVar5 == 0) {
   DAT_00088242 = 0;
   goto LAB_fff70815;
  }
  sub_FFF70372(3);
 }
 bStack_1f = (byte)uVar4;
 local_20 = (byte)(uVar4 >> 8);
 bVar1 = DAT_000870d8;
 DAT_000870d8 = bVar1 & 0xfe;
 DAT_00088243 = (&DAT_fff9d28e)[bStack_1f];
 do {
  bVar1 = DAT_000870d8;
  if ((bVar1 & 1) != 0) {
   bVar1 = DAT_000870d8;
   DAT_000870d8 = bVar1 & 0xfe;
   DAT_00088243 = (&DAT_fff9d28e)[local_20];
   while( true ) {
    bVar1 = DAT_00088244;
    if ((bVar1 & 4) != 0) {
     DAT_00088242 = 0;
     DAT_00012bb0 = 0;
     return 0;
    }
    sVar5 = sVar5 + -1;
    if (sVar5 == 0) break;
    sub_FFF70372(3);
   }
   DAT_00088242 = 0;
LAB_fff70815:
   sub_FFF70245();
   DAT_00012bb0 = 0;
   return 0xfffffffe;
  }
  sVar5 = sVar5 + -1;
  if (sVar5 == 0) {
   DAT_00088242 = 0;
   goto LAB_fff70815;
  }
  sub_FFF70372(3);
 } while( true );
}

/* @@ 0xFFF70822 sub_FFF70822 | 195B | ghidra | callers(1): sub_FFF71245 */
undefined4 sub_FFF70822(short param_1,byte *param_2)
{
 byte bVar1;
 uint uVar2;
 byte bVar3;
 ushort uVar4;
 undefined2 local_c;
 uVar2 = SYSTEM_MSTPCRB;
 SYSTEM_MSTPCRB = uVar2 & 0xff7fffff;
 DAT_00088280 = 0x87;
 DAT_00012bb0 = 1;
 DAT_00088242 = 0xf0;
 bVar1 = DAT_00088244;
 if ((bVar1 & 0x20) != 0) {
  bVar1 = DAT_00088244;
  DAT_00088244 = bVar1 & 0xdf;
  do {
   bVar1 = DAT_00088244;
  } while ((bVar1 & 0x20) != 0);
 }
 bVar1 = DAT_00088244;
 if ((bVar1 & 0x10) != 0) {
  bVar1 = DAT_00088244;
  DAT_00088244 = bVar1 & 0xef;
  do {
   bVar1 = DAT_00088244;
  } while ((bVar1 & 0x10) != 0);
 }
 bVar1 = DAT_00088244;
 if ((bVar1 & 8) != 0) {
  bVar1 = DAT_00088244;
  DAT_00088244 = bVar1 & 0xf7;
  do {
   bVar1 = DAT_00088244;
  } while ((bVar1 & 8) != 0);
 }
 DAT_00088243 = 0xff;
 while (param_1 != 0) {
  do {
   bVar1 = DAT_00088244;
  } while ((bVar1 & 0x40) == 0);
  bVar1 = DAT_00088245;
  *param_2 = bVar1;
  DAT_00088243 = 0xff;
  param_1 = param_1 + -1;
  bVar1 = (&DAT_fff9d28e)[*param_2];
  *param_2 = bVar1;
  DAT_00088281 = bVar1;
  param_2 = param_2 + 1;
 }
 uVar4 = sub_FFF7095B();
 do {
  bVar1 = DAT_00088244;
 } while ((bVar1 & 0x40) == 0);
 bVar1 = DAT_00088245;
 DAT_00088243 = 0xff;
 do {
  bVar3 = DAT_00088244;
 } while ((bVar3 & 0x40) == 0);
 bVar3 = DAT_000870d7;
 DAT_000870d7 = bVar3 & 0xfe;
 bVar3 = DAT_00088245;
 local_c = CONCAT11((&DAT_fff9d28e)[bVar3],(&DAT_fff9d28e)[bVar1]);
 DAT_00088242 = 0;
 DAT_00012bb0 = 0;
 if (uVar4 == local_c) {
  return 0;
 }
 sub_FFF70245();
 return 0xfffffffd;
}

/* @@ 0xFFF708E5 sub_FFF708E5 | 36B | ghidra | callers(0):  */
ushort sub_FFF708E5(undefined1 *param_1,short param_2)
{
 undefined1 uVar1;
 uint uVar2;
 ushort uVar3;
 uVar2 = SYSTEM_MSTPCRB;
 SYSTEM_MSTPCRB = uVar2 & 0xff7fffff;
 DAT_00088280 = 0x87;
 while (param_2 != 0) {
  uVar1 = *param_1;
  param_1 = param_1 + 1;
  param_2 = param_2 + -1;
  DAT_00088281 = uVar1;
 }
 uVar3 = sub_FFF7095B();
 return uVar3;
}

/* @@ 0xFFF70909 sub_FFF70909 | 48B | ghidra | callers(1): sub_FFF703EC */
byte sub_FFF70909(byte *param_1)
{
 return (&DAT_fff9d18e)
    [(&DAT_fff9d18e)
     [(&DAT_fff9d18e)[(&DAT_fff9d18e)[(&DAT_fff9d18e)[*param_1] ^ param_1[1]] ^ param_1[2]] ^
     param_1[3]] ^ param_1[4]] | 1;
}

/* @@ 0xFFF70939 sub_FFF70939 | 34B | ghidra | callers(0):  */
uint sub_FFF70939(byte *param_1,short param_2)
{
 byte bVar1;
 uint uVar2;
 uVar2 = 0;
 for (; param_2 != 0; param_2 = param_2 + -1) {
  bVar1 = *param_1;
  param_1 = param_1 + 1;
  uVar2 = (uint)(byte)(&DAT_fff9d18e)[uVar2 ^ bVar1];
 }
 return uVar2 | 1;
}

/* @@ 0xFFF7095B sub_FFF7095B | 21B | ghidra | callers(3): sub_FFF706E6, sub_FFF70822, sub_FFF708E5 */
ushort sub_FFF7095B(void)
{
 ushort local_4 [2];
 local_4[0] = DAT_00088282;
 sub_FFF70267((undefined1 *)local_4,(uint)local_4[0]);
 return local_4[0];
}

/* @@ 0xFFF70970 sub_FFF70970 | 3B | ghidra | callers(0):  */
undefined2 sub_FFF70970(undefined2 param_1)
{
 return param_1;
}

/* @@ 0xFFF70973 sub_FFF70973 | 1B | ghidra | callers(7): sub_FFF70B3A, sub_FFF70DB3, sub_FFF70EF6, sub_FFF711A1, sub_FFF71302 */
undefined4 sub_FFF70973(void)
{
 undefined4 in_R1;
 return in_R1;
}

/* @@ 0xFFF70974 sub_FFF70974 | 245B | ghidra | callers(1): sub_FFF70EF6 */
int sub_FFF70974(uint param_1)
{
 uint uVar1;
 int iVar2;
 short sVar3;
 uVar1 = param_1 & 0xff;
 iVar2 = sub_FFF703EC('@');
 if (-1 < iVar2) {
  sVar3 = 0x100;
  do {
   iVar2 = sub_FFF703EC('A');
   if ((-1 < iVar2) && (iVar2 = sub_FFF71111(&DAT_00012bd3 + uVar1 * 4), -1 < iVar2)) break;
   sub_FFF70372(0xc34);
   sub_FFF70372(0xc34);
   sVar3 = sVar3 + -1;
   sub_FFF70372(0xc34);
   sub_FFF70372(0xc34);
  } while (sVar3 != 0);
  if (sVar3 == 0) {
   sub_FFF70245();
   return -7;
  }
  DAT_00088241 = 0;
  sub_FFF70372(3);
  iVar2 = sub_FFF71066(&DAT_00012bc3 + uVar1 * 0x10);
  if (-1 < iVar2) {
   iVar2 = sub_FFF70FBB(&DAT_00012bb3 + uVar1 * 0x10);
   if ((-1 < iVar2) &&
    (iVar2 = sub_FFF70A69(uVar1,(int)(&DAT_00012bb3 + uVar1 * 0x10)), -1 < iVar2)) {
    (&DAT_00012bb1)[uVar1] = 1;
    return 0;
   }
  }
 }
 sub_FFF70245();
 return iVar2;
}

/* @@ 0xFFF70A69 sub_FFF70A69 | 209B | ghidra | callers(1): sub_FFF70974 */
undefined4 sub_FFF70A69(uint param_1,int param_2)
{
 uint uVar1;
 uint uVar2;
 uint uVar3;
 int iVar4;
 int iVar5;
 uVar1 = param_1 & 0xff;
 iVar4 = uVar1 * 0x14;
 uVar2 = *(byte *)(param_2 + 5) & 0xf;
 if ((8 < uVar2) && (uVar2 < 0xc)) {
  uVar3 = (uint)(*(byte *)(param_2 + 10) >> 7) | (*(byte *)(param_2 + 9) & 3) << 1;
  if (uVar3 < 8) {
   uVar2 = (((*(byte *)(param_2 + 6) & 3) << 10 | (uint)*(byte *)(param_2 + 7) << 2 |
       (uint)(*(byte *)(param_2 + 8) >> 6)) + 1) * (1 << uVar3 + 2) * (1 << uVar2);
   *(uint *)(&DAT_00002bc8 + iVar4) = uVar2;
   if (uVar2 != 0) {
    *(uint *)(&DAT_00002bcc + iVar4) = (uVar2 >> 9) - 1;
    *(ushort *)(&DAT_00002bc0 + iVar4) = (ushort)*(byte *)(param_2 + 1);
    iVar5 = (uint)*(byte *)(param_2 + 2) * 100;
    *(short *)(&DAT_00002bc2 + iVar4) = (short)iVar5;
    *(int *)(&DAT_00002bc4 + iVar4) = (iVar5 + 1) * 10;
    uVar2 = (int)(uint)*(byte *)(param_2 + 0xe) >> 4 & 3;
    (&DAT_00002bd0)[iVar4] = (char)uVar2;
    (&DAT_00012bb2)[uVar1] = 0;
    if (uVar2 != 0) {
     (&DAT_00012bb2)[uVar1] = 2;
    }
    *(undefined2 *)(&DAT_000088ea + uVar1 * 2) = 0x200;
    return 0;
   }
  }
 }
 sub_FFF70245();
 return 0xfffffff9;
}

/* @@ 0xFFF70B3A sub_FFF70B3A | 362B | ghidra | callers(1): sub_FFF70EF6 */
int sub_FFF70B3A(uint param_1)
{
 uint uVar1;
 int iVar2;
 int iVar3;
 byte *pbVar4;
 bool bVar5;
 undefined1 uVar6;
 short sVar7;
 uVar1 = param_1 & 0xff;
 iVar2 = sub_FFF703EC('@');
 if (-1 < iVar2) {
  iVar3 = sub_FFF70DB3();
  pbVar4 = &DAT_00012bd3 + uVar1 * 4;
  sub_FFF71111(pbVar4);
  sVar7 = 0x200;
  do {
   iVar2 = sub_FFF703EC('w');
   if (-1 < iVar2) {
    sub_FFF70973();
    iVar2 = sub_FFF703EC('i');
    if ((-1 < iVar2) && (DAT_00012bab == '\0')) break;
   }
   sub_FFF70372(0xc34);
   sub_FFF70372(0xc34);
   sVar7 = sVar7 + -1;
   sub_FFF70372(0xc34);
   sub_FFF70372(0xc34);
  } while (sVar7 != 0);
  if ((sVar7 == 0) || (iVar2 = sub_FFF71111(pbVar4), iVar2 < 0)) {
   sub_FFF70245();
   return -7;
  }
  bVar5 = sub_FFF70DDD((uint)*pbVar4);
  DAT_00088241 = 0;
  sub_FFF70372(3);
  iVar2 = sub_FFF71066(&DAT_00012bc3 + uVar1 * 0x10);
  if (-1 < iVar2) {
   pbVar4 = &DAT_00012bb3 + uVar1 * 0x10;
   iVar2 = sub_FFF70FBB(pbVar4);
   if (-1 < iVar2) {
    if ((iVar3 == 1) && (bVar5)) {
     iVar2 = sub_FFF70DE3(uVar1,pbVar4);
     if (-1 < iVar2) {
      uVar6 = 3;
LAB_fff70c9c:
      (&DAT_00012bb1)[uVar1] = uVar6;
      return 0;
     }
    }
    else {
     iVar2 = sub_FFF70CA4(uVar1,pbVar4);
     if (-1 < iVar2) {
      uVar6 = 2;
      goto LAB_fff70c9c;
     }
    }
   }
  }
 }
 sub_FFF70245();
 return iVar2;
}

/* @@ 0xFFF70CA4 sub_FFF70CA4 | 223B | ghidra | callers(1): sub_FFF70B3A */
undefined4 sub_FFF70CA4(uint param_1,byte *param_2)
{
 uint uVar1;
 byte bVar2;
 char cVar3;
 bool bVar4;
 uint uVar5;
 uint uVar6;
 int iVar7;
 uVar1 = param_1 & 0xff;
 iVar7 = uVar1 * 0x14;
 if ((((*param_2 & 0xc0) == 0) && (uVar6 = param_2[5] & 0xf, 8 < uVar6)) && (uVar6 < 0xc)) {
  uVar5 = (param_2[9] & 3) << 1 | (uint)(param_2[10] >> 7);
  if (uVar5 < 8) {
   uVar6 = (((param_2[6] & 3) << 10 | (uint)param_2[7] << 2 | (uint)(param_2[8] >> 6)) + 1) *
       (1 << uVar5 + 2) * (1 << uVar6);
   *(uint *)(&DAT_00002bc8 + iVar7) = uVar6;
   if (uVar6 != 0) {
    *(uint *)(&DAT_00002bcc + iVar7) = (uVar6 >> 9) - 1;
    *(ushort *)(&DAT_00002bc0 + iVar7) = (ushort)param_2[1];
    bVar2 = param_2[2];
    *(short *)(&DAT_00002bc2 + iVar7) = (short)((uint)bVar2 * 100);
    *(uint *)(&DAT_00002bc4 + iVar7) = ((uint)bVar2 * 100 + 1) * 10;
    (&DAT_00002bd0)[iVar7] = (byte)((int)(uint)param_2[0xe] >> 4) & 3;
    bVar4 = sub_FFF70D83();
    cVar3 = (&DAT_00002bd0)[iVar7];
    (&DAT_00012bb2)[uVar1] = bVar4;
    if (cVar3 != '\0') {
     (&DAT_00012bb2)[uVar1] = bVar4 | 2;
    }
    *(undefined2 *)(&DAT_000088ea + uVar1 * 2) = 0x200;
    return 0;
   }
  }
 }
 sub_FFF70245();
 return 0xfffffff9;
}

/* @@ 0xFFF70D83 sub_FFF70D83 | 48B | ghidra | callers(2): sub_FFF70CA4, sub_FFF70DE3 */
bool sub_FFF70D83(void)
{
 byte bVar1;
 byte bVar2;
 bVar1 = DAT_0008c045;
 bVar2 = (bVar1 & 0x40) != 0;
 bVar1 = DAT_0008c045;
 if ((bVar1 & 0x40) != 0) {
  bVar2 = bVar2 + 1;
 }
 bVar1 = DAT_0008c045;
 if ((bVar1 & 0x40) != 0) {
  bVar2 = bVar2 + 1;
 }
 return 1 < bVar2;
}

/* @@ 0xFFF70DB3 sub_FFF70DB3 | 42B | ghidra | callers(1): sub_FFF70B3A */
undefined4 sub_FFF70DB3(void)
{
 int iVar1;
 undefined4 uVar2;
 sub_FFF70973();
 iVar1 = sub_FFF703EC('H');
 if ((iVar1 < 0) || (uVar2 = 1, DAT_00012baf != -0x56)) {
  uVar2 = 0;
 }
 return uVar2;
}

/* @@ 0xFFF70DDD sub_FFF70DDD | 6B | ghidra | callers(1): sub_FFF70B3A */
bool sub_FFF70DDD(uint param_1)
{
 return (param_1 & 0x40) != 0;
}

/* @@ 0xFFF70DE3 sub_FFF70DE3 | 150B | ghidra | callers(1): sub_FFF70B3A */
undefined4 sub_FFF70DE3(uint param_1,byte *param_2)
{
 uint uVar1;
 byte bVar2;
 char cVar3;
 bool bVar4;
 uint uVar5;
 int iVar6;
 uVar1 = param_1 & 0xff;
 iVar6 = uVar1 * 0x14;
 if (((*param_2 & 0xc0) != 0x40) ||
  (uVar5 = (uint)param_2[8] << 8 | (param_2[7] & 0x3f) << 0x10 | (uint)param_2[9], uVar5 == 0)) {
  sub_FFF70245();
  return 0xfffffff9;
 }
 *(undefined4 *)(&DAT_00002bc8 + iVar6) = 0xffffffff;
 *(uint *)(&DAT_00002bcc + iVar6) = uVar5 * 0x400 + 0x3ff;
 *(ushort *)(&DAT_00002bc0 + iVar6) = (ushort)param_2[1];
 bVar2 = param_2[2];
 *(short *)(&DAT_00002bc2 + iVar6) = (short)((uint)bVar2 * 100);
 *(uint *)(&DAT_00002bc4 + iVar6) = ((uint)bVar2 * 100 + 1) * 10;
 (&DAT_00002bd0)[iVar6] = (byte)((int)(uint)param_2[0xe] >> 4) & 3;
 bVar4 = sub_FFF70D83();
 cVar3 = (&DAT_00002bd0)[iVar6];
 (&DAT_00012bb2)[uVar1] = bVar4;
 if (cVar3 != '\0') {
  (&DAT_00012bb2)[uVar1] = bVar4 | 2;
 }
 *(undefined2 *)(&DAT_000088ea + uVar1 * 2) = 1;
 return 0;
}

/* @@ 0xFFF70E79 sub_FFF70E79 | 20B | ghidra | callers(5): sub_FFF7167D, sub_FFF716AC, sub_FFF7170F, sub_FFF71742, sub_FFF718BC */
void sub_FFF70E79(void)
{
 char cVar1;
 do {
  cVar1 = sub_FFF70381();
 } while (cVar1 != '\0');
 DAT_00088242 = 0;
 SCI0_BASE = 0x80;
 return;
}

/* @@ 0xFFF70E8D sub_FFF70E8D | 105B | ghidra | callers(3): sub_FFF7167D, sub_FFF716AC, sub_FFF7170F */
void sub_FFF70E8D(uint param_1)
{
 uint uVar1;
 uVar1 = param_1 & 0xff;
 (&DAT_00012bb1)[uVar1] = 0;
 (&DAT_00012bb2)[uVar1] = 2;
 sub_FFF7030A(&DAT_00002bc0 + uVar1 * 0x14,0,0x14);
 sub_FFF7030A(&DAT_00012bb3 + uVar1 * 0x10,0,0x10);
 sub_FFF7030A(&DAT_00012bc3 + uVar1 * 0x10,0,0x10);
 sub_FFF7030A(&DAT_00012bd3 + uVar1 * 4,0,4);
 return;
}

/* @@ 0xFFF70EF6 sub_FFF70EF6 | 185B | ghidra | callers(1): sub_FFF716AC */
int sub_FFF70EF6(uint param_1)
{
 uint uVar1;
 byte bVar2;
 int iVar3;
 uVar1 = SYSTEM_MSTPCRB;
 SYSTEM_MSTPCRB = uVar1 & 0x7fffffff;
 DAT_00088242 = 0;
 SCI0_BASE = 0x80;
 DAT_00088246 = 0x72;
 bVar2 = DAT_00088244;
 if ((bVar2 & 0x20) != 0) {
  bVar2 = DAT_00088244;
  DAT_00088244 = bVar2 & 0xdf;
  do {
   bVar2 = DAT_00088244;
  } while ((bVar2 & 0x20) != 0);
 }
 bVar2 = DAT_00088244;
 if ((bVar2 & 0x10) != 0) {
  bVar2 = DAT_00088244;
  DAT_00088244 = bVar2 & 0xef;
  do {
   bVar2 = DAT_00088244;
  } while ((bVar2 & 0x10) != 0);
 }
 bVar2 = DAT_00088244;
 if ((bVar2 & 8) != 0) {
  bVar2 = DAT_00088244;
  DAT_00088244 = bVar2 & 0xf7;
  do {
   bVar2 = DAT_00088244;
  } while ((bVar2 & 8) != 0);
 }
 DAT_00088247 = 0;
 DAT_00088241 = 0xf;
 bVar2 = DAT_0008c022;
 DAT_0008c022 = bVar2 | 8;
 sub_FFF704D3(0x10);
 bVar2 = DAT_0008c022;
 DAT_0008c022 = bVar2 & 0xf7;
 iVar3 = sub_FFF70B3A(param_1 & 0xff);
 if (((-1 < iVar3) || (iVar3 = sub_FFF70974(param_1 & 0xff), -1 < iVar3)) &&
  (iVar3 = sub_FFF71164(), -1 < iVar3)) {
  sub_FFF70973();
  iVar3 = sub_FFF703EC('{');
  if (-1 < iVar3) {
   return 0;
  }
 }
 sub_FFF70245();
 return iVar3;
}

/* @@ 0xFFF70FAF sub_FFF70FAF | 12B | ghidra | callers(1): sub_FFF71A8D */
undefined1 sub_FFF70FAF(uint param_1)
{
 return (&DAT_00012bb2)[param_1 & 0xff];
}

/* @@ 0xFFF70FBB sub_FFF70FBB | 171B | ghidra | callers(2): sub_FFF70974, sub_FFF70B3A */
int sub_FFF70FBB(byte *param_1)
{
 int iVar1;
 byte bStack_c;
 byte abStack_b [3];
 iVar1 = sub_FFF703EC('I');
 if (-1 < iVar1) {
  iVar1 = sub_FFF706AD(9,0xfe);
  if (iVar1 < 0) {
   sub_FFF70245();
   return -2;
  }
  iVar1 = sub_FFF70636(0x10,param_1);
  if (iVar1 < 0) {
   sub_FFF7030A(param_1,0,0x10);
  }
  else {
   iVar1 = sub_FFF70636(1,abStack_b);
   if (iVar1 < 0) {
    sub_FFF7030A(param_1,0,0x10);
   }
   else {
    iVar1 = sub_FFF70636(1,&bStack_c);
    if (-1 < iVar1) {
     return 0;
    }
    sub_FFF7030A(param_1,0,0x10);
   }
  }
 }
 sub_FFF70245();
 return iVar1;
}

/* @@ 0xFFF71066 sub_FFF71066 | 171B | ghidra | callers(2): sub_FFF70974, sub_FFF70B3A */
int sub_FFF71066(byte *param_1)
{
 int iVar1;
 byte bStack_c;
 byte abStack_b [3];
 iVar1 = sub_FFF703EC('J');
 if (-1 < iVar1) {
  iVar1 = sub_FFF706AD(9,0xfe);
  if (iVar1 < 0) {
   sub_FFF70245();
   return -2;
  }
  iVar1 = sub_FFF70636(0x10,param_1);
  if (iVar1 < 0) {
   sub_FFF7030A(param_1,0,0x10);
  }
  else {
   iVar1 = sub_FFF70636(1,abStack_b);
   if (iVar1 < 0) {
    sub_FFF7030A(param_1,0,0x10);
   }
   else {
    iVar1 = sub_FFF70636(1,&bStack_c);
    if (-1 < iVar1) {
     return 0;
    }
    sub_FFF7030A(param_1,0,0x10);
   }
  }
 }
 sub_FFF70245();
 return iVar1;
}

/* @@ 0xFFF71111 sub_FFF71111 | 83B | ghidra | callers(2): sub_FFF70974, sub_FFF70B3A */
int sub_FFF71111(undefined1 *param_1)
{
 int iVar1;
 iVar1 = sub_FFF703EC('z');
 if (iVar1 < 0) {
  sub_FFF70245();
  return iVar1;
 }
 if ((DAT_00012bab == '\0') && ((DAT_00012bac & 0x80) == 0x80)) {
  sub_FFF702E6(param_1,&DAT_00012bac,4);
  return 0;
 }
 return -7;
}

/* @@ 0xFFF71164 sub_FFF71164 | 61B | ghidra | callers(9): sub_FFF70EF6, sub_FFF711A1, sub_FFF712B7, sub_FFF71302, sub_FFF71349 */
undefined4 sub_FFF71164(void)
{
 int iVar1;
 int iVar2;
 iVar2 = 0x80;
 while ((iVar1 = sub_FFF703EC('M'), iVar1 < 0 || ((DAT_00012bac & 4) == 4))) {
  iVar2 = iVar2 + -1;
  if (iVar2 == 0) {
   sub_FFF70245();
   return 0xfffffff9;
  }
 }
 return 0;
}

/* @@ 0xFFF711A1 sub_FFF711A1 | 164B | ghidra | callers(1): sub_FFF71742 */
undefined4 sub_FFF711A1(void)
{
 uint uVar1;
 byte bVar2;
 int iVar3;
 int iVar4;
 uVar1 = SYSTEM_MSTPCRB;
 SYSTEM_MSTPCRB = uVar1 & 0x7fffffff;
 DAT_00088242 = 0;
 SCI0_BASE = 0x80;
 DAT_00088246 = 0x72;
 bVar2 = DAT_00088244;
 if ((bVar2 & 0x20) != 0) {
  bVar2 = DAT_00088244;
  DAT_00088244 = bVar2 & 0xdf;
  do {
   bVar2 = DAT_00088244;
  } while ((bVar2 & 0x20) != 0);
 }
 bVar2 = DAT_00088244;
 if ((bVar2 & 0x10) != 0) {
  bVar2 = DAT_00088244;
  DAT_00088244 = bVar2 & 0xef;
  do {
   bVar2 = DAT_00088244;
  } while ((bVar2 & 0x10) != 0);
 }
 bVar2 = DAT_00088244;
 if ((bVar2 & 8) != 0) {
  bVar2 = DAT_00088244;
  DAT_00088244 = bVar2 & 0xf7;
  do {
   bVar2 = DAT_00088244;
  } while ((bVar2 & 8) != 0);
 }
 DAT_00088247 = 0;
 DAT_00088241 = 0;
 bVar2 = DAT_0008c022;
 DAT_0008c022 = bVar2 & 0xf7;
 iVar4 = 0x80;
 while( true ) {
  sub_FFF70973();
  iVar3 = sub_FFF703EC('R');
  if (DAT_00012bab == '\x04') {
   return 0xfffffffb;
  }
  if (-1 < iVar3) break;
  sub_FFF71164();
  iVar4 = iVar4 + -1;
  if (iVar4 == 0) {
   sub_FFF70245();
   return 0xfffffffe;
  }
 }
 return 0;
}

/* @@ 0xFFF71245 sub_FFF71245 | 114B | ghidra | callers(1): sub_FFF71742 */
int sub_FFF71245(uint param_1,byte *param_2)
{
 int iVar1;
 short sVar2;
 sub_FFF704D3(1);
 sVar2 = 0x50;
 do {
  iVar1 = sub_FFF706AD(*(int *)(&DAT_00002bc4 + (param_1 & 0xff) * 0x14),0xfe);
  if (-1 < iVar1) break;
  sVar2 = sVar2 + -1;
  sub_FFF70372(0xc34);
 } while (sVar2 != 0);
 if (sVar2 == 0) {
  sub_FFF70245();
  return -2;
 }
 iVar1 = sub_FFF70822(0x200,param_2);
 if (iVar1 < 0) {
  sub_FFF70245();
  return iVar1;
 }
 return 0;
}

/* @@ 0xFFF712B7 sub_FFF712B7 | 75B | ghidra | callers(1): sub_FFF71742 */
undefined4 sub_FFF712B7(void)
{
 int iVar1;
 int iVar2;
 iVar2 = 0x80;
 while (((iVar1 = sub_FFF703EC('L'), iVar1 < 0 || (iVar1 = sub_FFF71164(), iVar1 < 0)) ||
    (iVar1 = sub_FFF715D5(), iVar1 < 0))) {
  sub_FFF71164();
  iVar2 = iVar2 + -1;
  if (iVar2 == 0) {
   sub_FFF70245();
   return 0xfffffffe;
  }
 }
 DAT_00088242 = 0;
 SCI0_BASE = 0x80;
 return 0;
}

/* @@ 0xFFF71302 sub_FFF71302 | 71B | ghidra | callers(1): sub_FFF71742 */
undefined4 sub_FFF71302(void)
{
 int iVar1;
 int iVar2;
 iVar2 = 0x80;
 do {
  sub_FFF70973();
  iVar1 = sub_FFF703EC('Q');
  if (-1 < iVar1) {
   return 0;
  }
  sub_FFF71164();
  iVar2 = iVar2 + -1;
 } while (iVar2 != 0);
 sub_FFF70245();
 return 0xfffffffe;
}

/* @@ 0xFFF71349 sub_FFF71349 | 47B | ghidra | callers(1): sub_FFF71742 */
undefined4 sub_FFF71349(void)
{
 int iVar1;
 int iVar2;
 iVar2 = 0x80;
 while ((iVar1 = sub_FFF71164(), iVar1 < 0 || (iVar1 = sub_FFF715D5(), iVar1 < 0))) {
  sub_FFF71164();
  iVar2 = iVar2 + -1;
  if (iVar2 == 0) {
   sub_FFF70245();
   return 0xfffffffe;
  }
 }
 return 0;
}

/* @@ 0xFFF71378 sub_FFF71378 | 201B | ghidra | callers(1): sub_FFF718BC */
int sub_FFF71378(void)
{
 uint uVar1;
 byte bVar2;
 int iVar3;
 int iVar4;
 byte local_10 [4];
 uVar1 = SYSTEM_MSTPCRB;
 SYSTEM_MSTPCRB = uVar1 & 0x7fffffff;
 DAT_00088242 = 0;
 SCI0_BASE = 0x80;
 DAT_00088246 = 0x72;
 bVar2 = DAT_00088244;
 if ((bVar2 & 0x20) != 0) {
  bVar2 = DAT_00088244;
  DAT_00088244 = bVar2 & 0xdf;
  do {
   bVar2 = DAT_00088244;
  } while ((bVar2 & 0x20) != 0);
 }
 bVar2 = DAT_00088244;
 if ((bVar2 & 0x10) != 0) {
  bVar2 = DAT_00088244;
  DAT_00088244 = bVar2 & 0xef;
  do {
   bVar2 = DAT_00088244;
  } while ((bVar2 & 0x10) != 0);
 }
 bVar2 = DAT_00088244;
 if ((bVar2 & 8) != 0) {
  bVar2 = DAT_00088244;
  DAT_00088244 = bVar2 & 0xf7;
  do {
   bVar2 = DAT_00088244;
  } while ((bVar2 & 8) != 0);
 }
 DAT_00088247 = 0;
 DAT_00088241 = 0;
 bVar2 = DAT_0008c022;
 DAT_0008c022 = bVar2 & 0xf7;
 iVar4 = 0x80;
 do {
  sub_FFF70973();
  iVar3 = sub_FFF703EC('Y');
  if (DAT_00012bab == '\x04') {
   return -5;
  }
  if (-1 < iVar3) {
   return 0;
  }
  sub_FFF71164();
  local_10[0] = 0xfd;
  sub_FFF7057E(1,local_10);
  iVar3 = sub_FFF715D5();
  if (iVar3 < 0) {
   sub_FFF70245();
   return iVar3;
  }
  iVar4 = iVar4 + -1;
 } while (iVar4 != 0);
 sub_FFF70245();
 return -2;
}

/* @@ 0xFFF71441 sub_FFF71441 | 80B | ghidra | callers(1): sub_FFF718BC */
int sub_FFF71441(byte *param_1)
{
 int iVar1;
 byte local_c [4];
 local_c[0] = 0xff;
 local_c[1] = 0xfc;
 iVar1 = sub_FFF7057E(2,local_c);
 if (((iVar1 < 0) || (iVar1 = sub_FFF706E6(param_1), iVar1 < 0)) ||
  (iVar1 = sub_FFF71609(), iVar1 < 0)) {
  sub_FFF70245();
  return iVar1;
 }
 return 0;
}

/* @@ 0xFFF71491 sub_FFF71491 | 102B | ghidra | callers(1): sub_FFF718BC */
int sub_FFF71491(void)
{
 int iVar1;
 int iVar2;
 byte local_8 [4];
 iVar1 = sub_FFF704D3(1);
 if (iVar1 < 0) {
  sub_FFF70245();
  return iVar1;
 }
 iVar1 = 0x80;
 while( true ) {
  local_8[0] = 0xfd;
  local_8[1] = 0xff;
  iVar2 = sub_FFF7057E(2,local_8);
  if (((-1 < iVar2) && (iVar2 = sub_FFF715D5(), -1 < iVar2)) &&
   (iVar2 = sub_FFF71164(), -1 < iVar2)) break;
  sub_FFF71164();
  iVar1 = iVar1 + -1;
  if (iVar1 == 0) {
   sub_FFF70245();
   return -2;
  }
 }
 DAT_00088242 = 0;
 SCI0_BASE = 0x80;
 return 0;
}

/* @@ 0xFFF714F7 sub_FFF714F7 | 95B | ghidra | callers(1): sub_FFF718BC */
int sub_FFF714F7(void)
{
 int iVar1;
 int iVar2;
 iVar2 = 0x80;
 while( true ) {
  sub_FFF70973();
  iVar1 = sub_FFF703EC('X');
  if (-1 < iVar1) {
   return 0;
  }
  sub_FFF71164();
  iVar1 = sub_FFF715D5();
  if (iVar1 < 0) break;
  iVar2 = iVar2 + -1;
  if (iVar2 == 0) {
   sub_FFF70245();
   return -2;
  }
 }
 sub_FFF70245();
 return iVar1;
}

/* @@ 0xFFF71556 sub_FFF71556 | 80B | ghidra | callers(1): sub_FFF718BC */
int sub_FFF71556(byte *param_1)
{
 int iVar1;
 byte local_c [4];
 local_c[0] = 0xff;
 local_c[1] = 0xfe;
 iVar1 = sub_FFF7057E(2,local_c);
 if (((iVar1 < 0) || (iVar1 = sub_FFF706E6(param_1), iVar1 < 0)) ||
  (iVar1 = sub_FFF71609(), iVar1 < 0)) {
  sub_FFF70245();
  return iVar1;
 }
 return 0;
}

/* @@ 0xFFF715A6 sub_FFF715A6 | 47B | ghidra | callers(1): sub_FFF718BC */
undefined4 sub_FFF715A6(void)
{
 int iVar1;
 int iVar2;
 iVar2 = 0x80;
 while ((iVar1 = sub_FFF715D5(), iVar1 < 0 || (iVar1 = sub_FFF71164(), iVar1 < 0))) {
  sub_FFF71164();
  iVar2 = iVar2 + -1;
  if (iVar2 == 0) {
   sub_FFF70245();
   return 0xfffffffe;
  }
 }
 return 0;
}

