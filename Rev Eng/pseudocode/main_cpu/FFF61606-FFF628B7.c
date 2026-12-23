/* @@ 0xFFF61606 sub_FFF61606 | 40B | ghidra | callers(5): sub_FFF5F656, sub_FFF62F5B, sub_FFF641EA, sub_FFF643D1, sub_FFF643E3 */
uint sub_FFF61606(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)
{
 undefined1 *puVar1;
 uint uVar2;
 undefined4 *puVar3;
 int iVar4;
 undefined1 auStackY_e0 [128];
 uint in_stack_ffffffa0;
 undefined4 local_30;
 undefined4 local_2c;
 undefined4 local_28;
 undefined4 local_24;
 undefined4 local_20;
 undefined4 local_1c;
 undefined4 local_18;
 undefined4 local_14;
 local_30 = 0x13;
 local_2c = 0;
 local_28 = param_1;
 local_24 = param_2;
 local_20 = param_3;
 local_1c = param_4;
 local_18 = 0;
 local_14 = 0;
 puVar1 = auStackY_e0 + 0x80;
 puVar3 = &local_30;
 for (iVar4 = 0x30; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = *(undefined1 *)puVar3;
  puVar1 = puVar1 + 1;
  puVar3 = (undefined4 *)((int)puVar3 + 1);
 }
 uVar2 = sub_FFF6129E(puVar1,puVar3,0,param_4,in_stack_ffffffa0);
 return uVar2;
}

/* @@ 0xFFF6162E sub_FFF6162E | 40B | ghidra | callers(1): sub_FFF5EF90 */
uint sub_FFF6162E(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)
{
 undefined1 *puVar1;
 uint uVar2;
 undefined4 *puVar3;
 int iVar4;
 undefined1 auStackY_e0 [128];
 uint in_stack_ffffffa0;
 undefined4 local_30;
 undefined4 local_2c;
 undefined4 local_28;
 undefined4 local_24;
 undefined4 local_20;
 undefined4 local_1c;
 undefined4 local_18;
 undefined4 local_14;
 local_30 = 0x14;
 local_2c = 0;
 local_28 = param_1;
 local_24 = param_2;
 local_20 = param_3;
 local_1c = 0;
 local_18 = 0;
 local_14 = 0;
 puVar1 = auStackY_e0 + 0x80;
 puVar3 = &local_30;
 for (iVar4 = 0x30; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = *(undefined1 *)puVar3;
  puVar1 = puVar1 + 1;
  puVar3 = (undefined4 *)((int)puVar3 + 1);
 }
 uVar2 = sub_FFF6129E(puVar1,puVar3,0,param_4,in_stack_ffffffa0);
 return uVar2;
}

/* @@ 0xFFF61656 sub_FFF61656 | 40B | ghidra | callers(0):  */
void sub_FFF61656(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)
{
 undefined1 *puVar1;
 undefined4 *puVar2;
 int iVar3;
 undefined1 auStackY_e0 [128];
 uint in_stack_ffffffa0;
 undefined4 local_30;
 undefined4 local_2c;
 undefined4 local_28;
 undefined4 local_24;
 undefined4 local_20;
 undefined4 local_1c;
 undefined4 local_18;
 undefined4 local_14;
 local_30 = 0x15;
 local_2c = 0;
 local_28 = param_1;
 local_24 = param_2;
 local_20 = param_3;
 local_1c = 0;
 local_18 = 0;
 local_14 = 0;
 puVar1 = auStackY_e0 + 0x80;
 puVar2 = &local_30;
 for (iVar3 = 0x30; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *(undefined1 *)puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = (undefined4 *)((int)puVar2 + 1);
 }
 sub_FFF6129E(puVar1,puVar2,0,param_4,in_stack_ffffffa0);
 return;
}

/* @@ 0xFFF6167E sub_FFF6167E | 40B | ghidra | callers(1): sub_FFF5F3B9 */
uint sub_FFF6167E(undefined4 param_1,undefined4 param_2)
{
 undefined1 *puVar1;
 uint uVar2;
 undefined4 *puVar3;
 int iVar4;
 undefined4 in_R4;
 undefined1 auStackY_e0 [128];
 uint in_stack_ffffffa0;
 undefined4 local_30;
 undefined4 local_2c;
 undefined4 local_28;
 undefined4 local_24;
 undefined4 local_20;
 undefined4 local_1c;
 undefined4 local_18;
 undefined4 local_14;
 local_30 = 0x16;
 local_2c = 0;
 local_28 = param_1;
 local_24 = param_2;
 local_20 = 0;
 local_1c = 0;
 local_18 = 0;
 local_14 = 0;
 puVar1 = auStackY_e0 + 0x80;
 puVar3 = &local_30;
 for (iVar4 = 0x30; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = *(undefined1 *)puVar3;
  puVar1 = puVar1 + 1;
  puVar3 = (undefined4 *)((int)puVar3 + 1);
 }
 uVar2 = sub_FFF6129E(puVar1,puVar3,0,in_R4,in_stack_ffffffa0);
 return uVar2;
}

/* @@ 0xFFF616A6 sub_FFF616A6 | 40B | ghidra | callers(3): sub_FFF5E772, sub_FFF63CF6, sub_FFF6DDEA */
uint sub_FFF616A6(undefined4 param_1,undefined4 param_2,undefined4 param_3)
{
 undefined1 *puVar1;
 uint uVar2;
 undefined4 *puVar3;
 int iVar4;
 undefined4 in_R4;
 undefined1 auStackY_e0 [128];
 uint in_stack_ffffffa0;
 undefined4 local_30;
 undefined4 local_2c;
 undefined4 local_28;
 undefined4 local_24;
 undefined4 local_20;
 undefined4 local_1c;
 undefined4 local_18;
 undefined4 local_14;
 local_30 = 0x17;
 local_2c = 0;
 local_28 = param_1;
 local_24 = param_2;
 local_20 = param_3;
 local_1c = 0;
 local_18 = 0;
 local_14 = 0;
 puVar1 = auStackY_e0 + 0x80;
 puVar3 = &local_30;
 for (iVar4 = 0x30; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = *(undefined1 *)puVar3;
  puVar1 = puVar1 + 1;
  puVar3 = (undefined4 *)((int)puVar3 + 1);
 }
 uVar2 = sub_FFF6129E(puVar1,puVar3,0,in_R4,in_stack_ffffffa0);
 return uVar2;
}

/* @@ 0xFFF616CE sub_FFF616CE | 40B | ghidra | callers(1): sub_FFF5EF90 */
uint sub_FFF616CE(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)
{
 undefined1 *puVar1;
 uint uVar2;
 undefined4 *puVar3;
 int iVar4;
 undefined1 auStackY_e0 [128];
 uint in_stack_ffffffa0;
 undefined4 local_30;
 undefined4 local_2c;
 undefined4 local_28;
 undefined4 local_24;
 undefined4 local_20;
 undefined4 local_1c;
 undefined4 local_18;
 undefined4 local_14;
 local_30 = 0x18;
 local_2c = 0;
 local_28 = param_1;
 local_24 = param_2;
 local_20 = param_3;
 local_1c = param_4;
 local_18 = 0;
 local_14 = 0;
 puVar1 = auStackY_e0 + 0x80;
 puVar3 = &local_30;
 for (iVar4 = 0x30; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = *(undefined1 *)puVar3;
  puVar1 = puVar1 + 1;
  puVar3 = (undefined4 *)((int)puVar3 + 1);
 }
 uVar2 = sub_FFF6129E(puVar1,puVar3,0,param_4,in_stack_ffffffa0);
 return uVar2;
}

/* @@ 0xFFF616F6 sub_FFF616F6 | 40B | ghidra | callers(1): sub_FFF5F62D */
uint sub_FFF616F6(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)
{
 undefined1 *puVar1;
 uint uVar2;
 undefined4 *puVar3;
 int iVar4;
 undefined1 auStackY_e0 [128];
 uint in_stack_ffffffa0;
 undefined4 local_30;
 undefined4 local_2c;
 undefined4 local_28;
 undefined4 local_24;
 undefined4 local_20;
 undefined4 local_1c;
 undefined4 local_18;
 undefined4 local_14;
 local_30 = 0x19;
 local_2c = 0;
 local_28 = param_1;
 local_24 = param_2;
 local_20 = param_3;
 local_1c = param_4;
 local_18 = 0;
 local_14 = 0;
 puVar1 = auStackY_e0 + 0x80;
 puVar3 = &local_30;
 for (iVar4 = 0x30; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = *(undefined1 *)puVar3;
  puVar1 = puVar1 + 1;
  puVar3 = (undefined4 *)((int)puVar3 + 1);
 }
 uVar2 = sub_FFF6129E(puVar1,puVar3,0,param_4,in_stack_ffffffa0);
 return uVar2;
}

/* @@ 0xFFF6171E sub_FFF6171E | 40B | ghidra | callers(3): sub_FFF5DB4D, sub_FFF641EA, sub_FFF6DE71 */
uint sub_FFF6171E(undefined4 param_1,undefined4 param_2)
{
 undefined1 *puVar1;
 uint uVar2;
 undefined4 *puVar3;
 int iVar4;
 undefined4 in_R4;
 undefined1 auStackY_e0 [128];
 uint in_stack_ffffffa0;
 undefined4 local_30;
 undefined4 local_2c;
 undefined4 local_28;
 undefined4 local_24;
 undefined4 local_20;
 undefined4 local_1c;
 undefined4 local_18;
 undefined4 local_14;
 local_30 = 0x1a;
 local_2c = 0;
 local_28 = param_1;
 local_24 = param_2;
 local_20 = 0;
 local_1c = 0;
 local_18 = 0;
 local_14 = 0;
 puVar1 = auStackY_e0 + 0x80;
 puVar3 = &local_30;
 for (iVar4 = 0x30; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = *(undefined1 *)puVar3;
  puVar1 = puVar1 + 1;
  puVar3 = (undefined4 *)((int)puVar3 + 1);
 }
 uVar2 = sub_FFF6129E(puVar1,puVar3,0,in_R4,in_stack_ffffffa0);
 return uVar2;
}

/* @@ 0xFFF61746 sub_FFF61746 | 414B | ghidra | callers(1): sub_FFF61A7F | strings: --.--.---'- ---.--.---'- */
void sub_FFF61746(char *param_1,ushort *param_2)
{
 int iVar1;
 ushort *puVar2;
 char *pcVar3;
 ushort *puVar4;
 ushort uVar6;
 ushort *puVar5;
 undefined *puVar7;
 ushort local_10;
 byte local_e;
 iVar1 = sub_FFF7B5FB((char *)param_2,"--.--.---\'- ---.--.---\'-",0x18);
 puVar4 = &local_10;
 if (iVar1 != 0) {
  local_10 = *param_2;
  iVar1 = 2;
  do {
   if (*(char *)puVar4 == ' ') {
    *(char *)puVar4 = '0';
   }
   puVar4 = (ushort *)((int)puVar4 + 1);
   iVar1 = iVar1 + -1;
  } while (iVar1 != 0);
  iVar1 = sub_FFF1AE70((byte *)&local_10,2);
  if (((iVar1 != 0) &&
    (uVar6 = ((local_10 >> 8) - 0x30) * 10 + ((local_10 & 0xff) - 0x30), uVar6 < 0x5b)) &&
   (iVar1 = sub_FFF1AE70((byte *)((int)param_2 + 3),2), iVar1 != 0)) {
   iVar1 = sub_FFF1AE70((byte *)(param_2 + 3),3);
   puVar4 = &local_10;
   puVar5 = &local_10;
   if ((((iVar1 != 0) &&
     (puVar7 = (undefined *)
          ((uint)*(byte *)((int)param_2 + 3) * 10000 +
           (uint)*(byte *)(param_2 + 2) * 1000 + (uint)*(byte *)(param_2 + 3) * 100 +
           (uint)*(byte *)((int)param_2 + 7) * 10 + (uint)*(byte *)(param_2 + 4)),
     &UNK_fff7dcb0 + (int)puVar7 <= &DAT_0000ea5f)) &&
     ((uVar6 != 0x5a || (puVar7 == &UNK_00082350)))) &&
    ((*(char *)(param_2 + 5) == 'N' || (*(char *)(param_2 + 5) == 'S')))) {
    puVar2 = param_2 + 6;
    for (iVar1 = 3; iVar1 != 0; iVar1 = iVar1 + -1) {
     *(undefined1 *)puVar4 = *(undefined1 *)puVar2;
     puVar4 = (ushort *)((int)puVar4 + 1);
     puVar2 = (ushort *)((int)puVar2 + 1);
    }
    iVar1 = 3;
    do {
     if (*(char *)puVar5 == ' ') {
      *(char *)puVar5 = '0';
     }
     puVar5 = (ushort *)((int)puVar5 + 1);
     iVar1 = iVar1 + -1;
    } while (iVar1 != 0);
    iVar1 = sub_FFF1AE70((byte *)&local_10,3);
    if ((((((iVar1 != 0) &&
       (uVar6 = ((local_10 >> 8) - 0x30) * 100 + ((local_10 & 0xff) - 0x30) * 10 +
            (local_e - 0x30), uVar6 < 0xb5)) &&
       (iVar1 = sub_FFF1AE70((byte *)(param_2 + 8),2), iVar1 != 0)) &&
      ((iVar1 = sub_FFF1AE70((byte *)((int)param_2 + 0x13),3), iVar1 != 0 &&
       (puVar7 = (undefined *)
            ((uint)*(byte *)(param_2 + 8) * 10000 +
            (uint)*(byte *)((int)param_2 + 0x11) * 1000 +
            (uint)*(byte *)((int)param_2 + 0x13) * 100 +
            (uint)*(byte *)(param_2 + 10) * 10 + (uint)*(byte *)((int)param_2 + 0x15)),
       &UNK_fff7dcb0 + (int)puVar7 < &DAT_0000ea60)))) &&
      ((uVar6 != 0xb4 || (puVar7 == &UNK_00082350)))) &&
     ((*(char *)((int)param_2 + 0x17) == 'E' || (*(char *)((int)param_2 + 0x17) == 'W')))) {
     pcVar3 = param_1;
     for (iVar1 = 0x18; iVar1 != 0; iVar1 = iVar1 + -1) {
      *pcVar3 = *(char *)param_2;
      pcVar3 = pcVar3 + 1;
      param_2 = (ushort *)((int)param_2 + 1);
     }
     iVar1 = 2;
     pcVar3 = param_1;
     do {
      if (*pcVar3 == ' ') {
       *pcVar3 = '0';
      }
      pcVar3 = pcVar3 + 1;
      iVar1 = iVar1 + -1;
     } while (iVar1 != 0);
     iVar1 = 3;
     pcVar3 = param_1 + 0xc;
     do {
      if (*pcVar3 == ' ') {
       *pcVar3 = '0';
      }
      pcVar3 = pcVar3 + 1;
      iVar1 = iVar1 + -1;
     } while (iVar1 != 0);
     return;
    }
   }
  }
 }
 pcVar3 = "--.--.---\'- ---.--.---\'-";
 for (iVar1 = 0x18; iVar1 != 0; iVar1 = iVar1 + -1) {
  *param_1 = *pcVar3;
  param_1 = param_1 + 1;
  pcVar3 = pcVar3 + 1;
 }
 return;
}

/* @@ 0xFFF618E4 sub_FFF618E4 | 256B | ghidra | callers(1): sub_FFF61A7F | strings: ------.-m; ******.*m          */
void sub_FFF618E4(char *param_1,char *param_2)
{
 bool bVar1;
 int iVar2;
 byte *pbVar3;
 char *pcVar4;
 uint uVar5;
 undefined *puVar6;
 byte local_14 [5];
 byte local_f;
 iVar2 = sub_FFF7B5FB(param_2,"------.-m",9);
 bVar1 = false;
 if (iVar2 != 0) {
  iVar2 = sub_FFF7B5FB(param_2,"******.*m         ",9);
  pbVar3 = local_14;
  if (iVar2 == 0) {
   pcVar4 = "******.*m         ";
   for (iVar2 = 9; iVar2 != 0; iVar2 = iVar2 + -1) {
    *param_1 = *pcVar4;
    param_1 = param_1 + 1;
    pcVar4 = pcVar4 + 1;
   }
   return;
  }
  pcVar4 = param_2;
  for (iVar2 = 6; iVar2 != 0; iVar2 = iVar2 + -1) {
   *pbVar3 = *pcVar4;
   pbVar3 = pbVar3 + 1;
   pcVar4 = pcVar4 + 1;
  }
  uVar5 = 0;
  pbVar3 = local_14;
  do {
   if (*pbVar3 != ' ') {
    if (local_14[uVar5] == 0x2d) {
     local_14[uVar5] = 0x30;
     bVar1 = true;
    }
    break;
   }
   uVar5 = uVar5 + 1 & 0xff;
   *pbVar3 = '0';
   pbVar3 = pbVar3 + 1;
  } while (uVar5 < 5);
  iVar2 = sub_FFF1AE70(local_14,6);
  if (iVar2 != 0) {
   iVar2 = sub_FFF1AE70((byte *)(param_2 + 7),1);
   pbVar3 = local_14;
   if (iVar2 != 0) {
    puVar6 = (undefined *)
        ((uint)local_14[0] * 1000000 + (uint)local_14[1] * 100000 +
         (uint)local_14[2] * 10000 + (uint)local_14[3] * 1000 + (uint)local_14[4] * 100 +
         (uint)local_f * 10 + (uint)(byte)param_2[7] + -0x32dcd50);
    if (bVar1) {
     if (puVar6 < &DAT_000f4240) {
LAB_fff619b8:
      pcVar4 = param_1;
      for (iVar2 = 9; iVar2 != 0; iVar2 = iVar2 + -1) {
       *pcVar4 = *param_2;
       pcVar4 = pcVar4 + 1;
       param_2 = param_2 + 1;
      }
      pcVar4 = param_1;
      for (iVar2 = 6; iVar2 != 0; iVar2 = iVar2 + -1) {
       *pcVar4 = *pbVar3;
       pcVar4 = pcVar4 + 1;
       pbVar3 = pbVar3 + 1;
      }
      if (bVar1) {
       *param_1 = '-';
       return;
      }
      return;
     }
    }
    else if (puVar6 < (undefined *)0x989680) goto LAB_fff619b8;
   }
  }
 }
 pcVar4 = "------.-m";
 for (iVar2 = 9; iVar2 != 0; iVar2 = iVar2 + -1) {
  *param_1 = *pcVar4;
  param_1 = param_1 + 1;
  pcVar4 = pcVar4 + 1;
 }
 return;
}

/* @@ 0xFFF619E4 sub_FFF619E4 | 155B | ghidra | callers(1): sub_FFF61B27 */
void sub_FFF619E4(int param_1,char *param_2)
{
 char cVar1;
 char *pcVar2;
 char *pcVar3;
 int iVar4;
 iVar4 = 0xb;
 pcVar3 = (char *)(param_1 + 0x1d);
 pcVar2 = param_2;
 do {
  if (iVar4 == 0) break;
  cVar1 = *pcVar3;
  pcVar3 = pcVar3 + 1;
  *pcVar2 = cVar1;
  pcVar2 = pcVar2 + 1;
  iVar4 = iVar4 + -1;
 } while (cVar1 != '\0');
 pcVar2 = param_2 + (0xb - iVar4);
 for (; iVar4 != 0; iVar4 = iVar4 + -1) {
  *pcVar2 = '\0';
  pcVar2 = pcVar2 + 1;
 }
 param_2[10] = '\0';
 pcVar2 = param_2 + 0xb;
 pcVar3 = (char *)(param_1 + 0x28);
 iVar4 = 7;
 do {
  if (iVar4 == 0) break;
  cVar1 = *pcVar3;
  pcVar3 = pcVar3 + 1;
  *pcVar2 = cVar1;
  pcVar2 = pcVar2 + 1;
  iVar4 = iVar4 + -1;
 } while (cVar1 != '\0');
 pcVar2 = param_2 + (0x12 - iVar4);
 for (; iVar4 != 0; iVar4 = iVar4 + -1) {
  *pcVar2 = '\0';
  pcVar2 = pcVar2 + 1;
 }
 param_2[0x11] = '\0';
 pcVar2 = param_2 + 0x12;
 pcVar3 = (char *)(param_1 + 0x2f);
 iVar4 = 3;
 do {
  if (iVar4 == 0) break;
  cVar1 = *pcVar3;
  pcVar3 = pcVar3 + 1;
  *pcVar2 = cVar1;
  pcVar2 = pcVar2 + 1;
  iVar4 = iVar4 + -1;
 } while (cVar1 != '\0');
 pcVar2 = param_2 + (0x15 - iVar4);
 for (; iVar4 != 0; iVar4 = iVar4 + -1) {
  *pcVar2 = '\0';
  pcVar2 = pcVar2 + 1;
 }
 param_2[0x14] = '\0';
 pcVar2 = param_2 + 0x15;
 pcVar3 = (char *)(param_1 + 0x32);
 iVar4 = 0xb;
 do {
  if (iVar4 == 0) break;
  cVar1 = *pcVar3;
  pcVar3 = pcVar3 + 1;
  *pcVar2 = cVar1;
  pcVar2 = pcVar2 + 1;
  iVar4 = iVar4 + -1;
 } while (cVar1 != '\0');
 pcVar2 = param_2 + (0x20 - iVar4);
 for (; iVar4 != 0; iVar4 = iVar4 + -1) {
  *pcVar2 = '\0';
  pcVar2 = pcVar2 + 1;
 }
 param_2[0x1f] = '\0';
 pcVar2 = param_2 + 0x20;
 pcVar3 = (char *)(param_1 + 0x3d);
 iVar4 = 9;
 do {
  if (iVar4 == 0) break;
  cVar1 = *pcVar3;
  pcVar3 = pcVar3 + 1;
  *pcVar2 = cVar1;
  pcVar2 = pcVar2 + 1;
  iVar4 = iVar4 + -1;
 } while (cVar1 != '\0');
 pcVar2 = param_2 + (0x29 - iVar4);
 for (; iVar4 != 0; iVar4 = iVar4 + -1) {
  *pcVar2 = '\0';
  pcVar2 = pcVar2 + 1;
 }
 param_2[0x28] = '\0';
 return;
}

/* @@ 0xFFF61A7F sub_FFF61A7F | 168B | ghidra | callers(1): sub_FFF61B27 */
void sub_FFF61A7F(ushort *param_1,int param_2)
{
 char cVar1;
 char *pcVar2;
 undefined1 *puVar3;
 char *pcVar4;
 ushort *puVar5;
 int iVar6;
 sub_FFF61746((char *)(param_2 + 0x29),param_1);
 *(undefined1 *)(param_2 + 0x41) = 0;
 sub_FFF618E4((char *)(param_2 + 0x42),(char *)((int)param_1 + 0x19));
 *(undefined1 *)(param_2 + 0x4b) = 0;
 pcVar2 = (char *)(param_2 + 0x4c);
 pcVar4 = (char *)((int)param_1 + 0x23);
 iVar6 = 9;
 do {
  if (iVar6 == 0) break;
  cVar1 = *pcVar4;
  pcVar4 = pcVar4 + 1;
  *pcVar2 = cVar1;
  pcVar2 = pcVar2 + 1;
  iVar6 = iVar6 + -1;
 } while (cVar1 != '\0');
 puVar3 = (undefined1 *)((param_2 + 0x55) - iVar6);
 for (; iVar6 != 0; iVar6 = iVar6 + -1) {
  *puVar3 = 0;
  puVar3 = puVar3 + 1;
 }
 *(undefined1 *)(param_2 + 0x54) = 0;
 pcVar2 = (char *)(param_2 + 0x55);
 puVar5 = param_1 + 0x16;
 iVar6 = 9;
 do {
  if (iVar6 == 0) break;
  cVar1 = *(char *)puVar5;
  puVar5 = (ushort *)((int)puVar5 + 1);
  *pcVar2 = cVar1;
  pcVar2 = pcVar2 + 1;
  iVar6 = iVar6 + -1;
 } while (cVar1 != '\0');
 puVar3 = (undefined1 *)((param_2 + 0x5e) - iVar6);
 for (; iVar6 != 0; iVar6 = iVar6 + -1) {
  *puVar3 = 0;
  puVar3 = puVar3 + 1;
 }
 *(undefined1 *)(param_2 + 0x5d) = 0;
 pcVar2 = (char *)(param_2 + 0x5e);
 pcVar4 = (char *)((int)param_1 + 0x35);
 iVar6 = 6;
 do {
  if (iVar6 == 0) break;
  cVar1 = *pcVar4;
  pcVar4 = pcVar4 + 1;
  *pcVar2 = cVar1;
  pcVar2 = pcVar2 + 1;
  iVar6 = iVar6 + -1;
 } while (cVar1 != '\0');
 puVar3 = (undefined1 *)((param_2 + 100) - iVar6);
 for (; iVar6 != 0; iVar6 = iVar6 + -1) {
  *puVar3 = 0;
  puVar3 = puVar3 + 1;
 }
 *(undefined1 *)(param_2 + 99) = 0;
 sub_FFF61746((char *)(param_2 + 100),(ushort *)((int)param_1 + 0x3b));
 *(undefined1 *)(param_2 + 0x7c) = 0;
 sub_FFF618E4((char *)(param_2 + 0x7d),(char *)(param_1 + 0x2a));
 *(undefined1 *)(param_2 + 0x86) = 0;
 return;
}

/* @@ 0xFFF61B27 sub_FFF61B27 | 253B | ghidra | callers(1): sub_FFF61C24 | strings: INFO; INAM; ICMT */
int sub_FFF61B27(char *param_1,undefined1 *param_2)
{
 uint uVar1;
 int iVar2;
 char *pcVar3;
 char *pcVar4;
 uint uVar5;
 ushort *puVar6;
 ushort *puVar7;
 int iVar8;
 uVar1 = sub_FFF6266F(param_2);
 iVar8 = 0;
 if ((uVar1 < 4) || (iVar2 = sub_FFF7B5FB(param_2 + 4,"INFO",4), iVar2 != 0)) {
  return 0;
 }
 pcVar4 = "         ";
 uVar1 = uVar1 - 4;
 pcVar3 = param_1;
 for (iVar2 = 0x87; puVar7 = (ushort *)(param_2 + 8), iVar2 != 0; iVar2 = iVar2 + -1) {
  *pcVar3 = *pcVar4;
  pcVar3 = pcVar3 + 1;
  pcVar4 = pcVar4 + 1;
 }
LAB_fff61b69:
 puVar6 = puVar7;
 if (uVar1 < 8) {
  return iVar8;
 }
 iVar2 = sub_FFF7B5FB((char *)puVar6,"INAM",4);
 if (iVar2 == 0) {
  iVar2 = sub_FFF6266F((undefined1 *)(puVar6 + 2));
  uVar5 = iVar2 + 1U >> 1;
  uVar1 = uVar1 - 8;
  puVar6 = puVar6 + 4;
  if (uVar5 * 2 <= uVar1) {
   iVar2 = sub_FFF7B5FB((char *)puVar6,"IC-7100 Voice Recorder Data",0x1b);
   if ((iVar2 == 0) && (0x45 < uVar5 * 2)) {
    iVar8 = 1;
   }
   else if (iVar8 == 0) goto LAB_fff61bc3;
   sub_FFF619E4((int)puVar6,param_1);
   puVar6 = puVar6 + uVar5;
   uVar1 = uVar1 + uVar5 * -2;
  }
 }
LAB_fff61bc3:
 iVar2 = sub_FFF7B5FB((char *)puVar6,"ICMT",4);
 uVar1 = uVar1 - 8;
 if (iVar2 == 0) goto code_r0xfff61bdb;
 iVar2 = sub_FFF6266F((undefined1 *)(puVar6 + 2));
 uVar5 = iVar2 + 1U & 0xfffffffe;
 if (uVar1 < uVar5) {
  return iVar8;
 }
 goto LAB_fff61c17;
code_r0xfff61bdb:
 iVar2 = sub_FFF6266F((undefined1 *)(puVar6 + 2));
 uVar5 = iVar2 + 1U & 0xfffffffe;
 puVar7 = puVar6 + 4;
 if ((uVar5 <= uVar1) && (0x5d < uVar5)) {
  sub_FFF61A7F(puVar7,(int)param_1);
LAB_fff61c17:
  uVar1 = uVar1 - uVar5;
  puVar7 = (ushort *)((int)puVar6 + uVar5 + 8);
 }
 goto LAB_fff61b69;
}

/* @@ 0xFFF61C24 sub_FFF61C24 | 89B | ghidra | callers(2): sub_FFF61CBE, sub_FFF63BCD */
uint sub_FFF61C24(undefined4 param_1,char *param_2,uint param_3)
{
 bool bVar1;
 uint uVar2;
 int local_14;
 int local_10;
 bVar1 = sub_FFF6276A(&local_14,'\x02',param_1,param_3);
 uVar2 = 0;
 if (bVar1) {
  if (0xee < local_10 + 4U) {
   local_10 = 0xea;
  }
  sub_FFF0068C(10);
  uVar2 = sub_FFF643E3(param_1,&DAT_0001191d,local_14,local_10 + 4);
  if (uVar2 == 0) {
   uVar2 = sub_FFF61B27(param_2,&DAT_0001191d);
  }
  sub_FFF00650(10);
 }
 return uVar2 & 0xff;
}

/* @@ 0xFFF61C7D sub_FFF61C7D | 65B | ghidra | callers(2): sub_FFF61CBE, sub_FFF636E1 | strings: RIFF; WAVEdata */
bool sub_FFF61C7D(undefined4 param_1)
{
 uint uVar1;
 int iVar2;
 int iVar3;
 char acStack_10 [8];
 char acStack_8 [4];
 uVar1 = sub_FFF643E3(param_1,acStack_10,0,0xc);
 if ((uVar1 & 0xff) == 0) {
  iVar2 = sub_FFF7B5FB(acStack_10,"RIFF",4);
  iVar3 = sub_FFF7B5FB(acStack_8,"WAVEdata",4);
  if (iVar3 == 0) {
   return iVar2 == 0;
  }
 }
 return false;
}

/* @@ 0xFFF61CBE sub_FFF61CBE | 102B | ghidra | callers(2): sub_FFF5E7DB, sub_FFF64968 */
bool sub_FFF61CBE(undefined4 param_1,undefined1 *param_2,uint param_3)
{
 bool bVar3;
 uint uVar1;
 char *pcVar2;
 char *pcVar4;
 int iVar5;
 int iStack_18;
 uint local_14;
 bVar3 = sub_FFF61C7D(param_1);
 if (bVar3) {
  uVar1 = sub_FFF6462B(param_1,param_2 + 0x89,param_3);
 }
 else {
  uVar1 = 0;
 }
 param_2[1] = (char)uVar1;
 if (uVar1 == 0) {
  bVar3 = false;
 }
 else {
  bVar3 = sub_FFF64684(param_1,&iStack_18,param_3);
  if (bVar3) {
   *(uint *)(param_2 + 0x8c) = local_14 / 16000;
  }
 }
 if ((bVar3 == false) || (uVar1 = sub_FFF61C24(param_1,param_2 + 2,param_3), uVar1 == 0)) {
  pcVar4 = "         ";
  pcVar2 = param_2 + 2;
  for (iVar5 = 0x87; iVar5 != 0; iVar5 = iVar5 + -1) {
   *pcVar2 = *pcVar4;
   pcVar2 = pcVar2 + 1;
   pcVar4 = pcVar4 + 1;
  }
 }
 *param_2 = 1;
 return bVar3;
}

/* @@ 0xFFF61D24 sub_FFF61D24 | 104B | ghidra | callers(2): sub_FFF33A74, sub_FFF6B7D4 | strings:       ;           ;          */
undefined4 sub_FFF61D24(char *param_1)
{
 int iVar1;
 undefined4 uVar2;
 iVar1 = sub_FFF7B5FB(param_1,"         ",10);
 uVar2 = 1;
 if ((((iVar1 == 0) && (iVar1 = sub_FFF7B5FB(param_1 + 0xb,"      ",6), iVar1 == 0)) &&
   (iVar1 = sub_FFF7B5FB(param_1 + 0x12,"  ",2), iVar1 == 0)) &&
  ((iVar1 = sub_FFF7B5FB(param_1 + 0x15,"          ",10), iVar1 == 0 &&
   (iVar1 = sub_FFF7B5FB(param_1 + 0x20,"        ",8), iVar1 == 0)))) {
  uVar2 = 0;
 }
 return uVar2;
}

/* @@ 0xFFF61D8C sub_FFF61D8C | 20B | ghidra | callers(1): sub_FFF33A74 | strings: -------- */
bool sub_FFF61D8C(char *param_1)
{
 int iVar1;
 iVar1 = sub_FFF7B5FB("--------",param_1,8);
 return iVar1 != 0;
}

/* @@ 0xFFF61DA0 sub_FFF61DA0 | 51B | ghidra | callers(1): sub_FFF3360D | strings: --------; -------- */
undefined4 sub_FFF61DA0(int param_1)
{
 int iVar1;
 iVar1 = sub_FFF7B5FB("--------",(char *)(param_1 + 0x4c),8);
 if ((iVar1 == 0) && (iVar1 = sub_FFF7B5FB("--------",(char *)(param_1 + 0x55),8), iVar1 == 0)) {
  return 0;
 }
 return 1;
}

/* @@ 0xFFF61DD3 sub_FFF61DD3 | 52B | ghidra | callers(1): sub_FFF3360D | strings: --.--.---'- ---.--.---'-; ------.-m */
undefined4 sub_FFF61DD3(int param_1)
{
 int iVar1;
 iVar1 = sub_FFF7B5FB("--.--.---\'- ---.--.---\'-",(char *)(param_1 + 100),0x18);
 if ((iVar1 == 0) && (iVar1 = sub_FFF7B5FB("------.-m",(char *)(param_1 + 0x7d),9), iVar1 == 0)) {
  return 0;
 }
 return 1;
}

/* @@ 0xFFF61E07 sub_FFF61E07 | 38B | ghidra | callers(1): sub_FFF61E2D */
void sub_FFF61E07(undefined1 *param_1,undefined4 param_2)
{
 *param_1 = (char)param_2;
 param_1[1] = (char)((uint)param_2 >> 8);
 param_1[2] = (char)((uint)param_2 >> 0x10);
 param_1[3] = (char)((uint)param_2 >> 0x18);
 return;
}

/* @@ 0xFFF61E2D sub_FFF61E2D | 89B | ghidra | callers(1): sub_FFF639A5 | strings: fmt  */
undefined4 sub_FFF61E2D(char *param_1)
{
 char cVar1;
 char *pcVar2;
 char *pcVar3;
 int iVar4;
 pcVar3 = "fmt ";
 iVar4 = 5;
 pcVar2 = param_1;
 do {
  if (iVar4 == 0) break;
  cVar1 = *pcVar3;
  pcVar3 = pcVar3 + 1;
  *pcVar2 = cVar1;
  pcVar2 = pcVar2 + 1;
  iVar4 = iVar4 + -1;
 } while (cVar1 != '\0');
 param_1[4] = '\x10';
 param_1[5] = '\0';
 param_1[6] = '\0';
 param_1[7] = '\0';
 param_1[8] = '\x01';
 param_1[9] = '\0';
 param_1[10] = '\x01';
 param_1[0xb] = '\0';
 sub_FFF61E07(param_1 + 0xc,&DAT_00001f40);
 sub_FFF61E07(param_1 + 0x10,&DAT_00003e80);
 param_1[0x14] = '\x02';
 param_1[0x15] = '\0';
 param_1[0x16] = '\x10';
 param_1[0x17] = '\0';
 return 0x18;
}

/* @@ 0xFFF61E86 sub_FFF61E86 | 85B | ghidra | callers(3): sub_FFF621A7, sub_FFF62277, sub_FFF641EA | strings: 20  -  -   */
void sub_FFF61E86(char *param_1,char *param_2,byte *param_3)
{
 char *pcVar1;
 char *pcVar2;
 int iVar3;
 pcVar2 = "20  -  -  ";
 pcVar1 = param_1;
 for (iVar3 = 10; iVar3 != 0; iVar3 = iVar3 + -1) {
  *pcVar1 = *pcVar2;
  pcVar1 = pcVar1 + 1;
  pcVar2 = pcVar2 + 1;
 }
 sub_FFF1AD00(param_1 + 2,param_3,1);
 sub_FFF1AD00(param_1 + 5,param_3 + 1,1);
 sub_FFF1AD00(param_1 + 8,param_3 + 2,1);
 if (param_2 != (char *)0x0) {
  sub_FFF1AD00(param_2,param_3 + 1,1);
  sub_FFF1AD00(param_2 + 2,param_3 + 2,1);
 }
 return;
}

/* @@ 0xFFF61EDB sub_FFF61EDB | 52B | ghidra | callers(1): sub_FFF62277 | strings:   :  :   */
void sub_FFF61EDB(char *param_1,byte *param_2)
{
 char *pcVar1;
 char *pcVar2;
 int iVar3;
 pcVar2 = "  :  :  ";
 pcVar1 = param_1;
 for (iVar3 = 8; iVar3 != 0; iVar3 = iVar3 + -1) {
  *pcVar1 = *pcVar2;
  pcVar1 = pcVar1 + 1;
  pcVar2 = pcVar2 + 1;
 }
 sub_FFF1AD00(param_1,param_2,1);
 sub_FFF1AD00(param_1 + 3,param_2 + 1,1);
 sub_FFF1AD00(param_1 + 6,param_2 + 2,1);
 return;
}

/* @@ 0xFFF61F0F sub_FFF61F0F | 118B | ghidra | callers(1): sub_FFF62277 | strings: ---.---.-- */
void sub_FFF61F0F(char *param_1,uint param_2)
{
 char *pcVar1;
 char *pcVar2;
 int iVar3;
 uint uVar4;
 byte abStack_1c [8];
 char local_14 [7];
 undefined2 local_d;
 pcVar2 = "---.---.--";
 pcVar1 = param_1;
 for (iVar3 = 10; iVar3 != 0; iVar3 = iVar3 + -1) {
  *pcVar1 = *pcVar2;
  pcVar1 = pcVar1 + 1;
  pcVar2 = pcVar2 + 1;
 }
 if (param_2 == 0) {
  return;
 }
 sub_FFF1AA0A((int)abStack_1c,param_2,5);
 sub_FFF1AA71(local_14,abStack_1c,5);
 iVar3 = 10;
 pcVar1 = local_14;
 do {
  *pcVar1 = *pcVar1 + '0';
  iVar3 = iVar3 + -1;
  pcVar1 = pcVar1 + 1;
 } while (iVar3 != 0);
 uVar4 = 0;
 while( true ) {
  uVar4 = uVar4 & 0xff;
  pcVar1 = local_14 + uVar4;
  if ((*pcVar1 != '0') || (2 < uVar4)) break;
  *pcVar1 = ' ';
  uVar4 = uVar4 + 1;
 }
 pcVar1 = local_14;
 pcVar2 = param_1;
 for (iVar3 = 3; pcVar1 = pcVar1 + 1, iVar3 != 0; iVar3 = iVar3 + -1) {
  *pcVar2 = *pcVar1;
  pcVar2 = pcVar2 + 1;
 }
 pcVar1 = param_1 + 4;
 pcVar2 = local_14 + 4;
 for (iVar3 = 3; iVar3 != 0; iVar3 = iVar3 + -1) {
  *pcVar1 = *pcVar2;
  pcVar1 = pcVar1 + 1;
  pcVar2 = pcVar2 + 1;
 }
 *(undefined2 *)(param_1 + 8) = local_d;
 return;
}

/* @@ 0xFFF61F85 sub_FFF61F85 | 69B | ghidra | callers(1): sub_FFF62277 | strings: LSB   USB   CW    CW-R  RTTY  RTTY-RAM  ; ------ */
void sub_FFF61F85(char *param_1,int param_2,uint param_3,char param_4)
{
 uint uVar1;
 char *pcVar2;
 char *pcVar3;
 int iVar4;
 uVar1 = param_3 & 0xff;
 if (param_2 == 0) {
  pcVar3 = "------";
  for (iVar4 = 6; iVar4 != 0; iVar4 = iVar4 + -1) {
   *param_1 = *pcVar3;
   param_1 = param_1 + 1;
   pcVar3 = pcVar3 + 1;
  }
 }
 else {
  pcVar2 = "LSB   USB   CW    CW-R  RTTY  RTTY-RAM    FM    DV    WFM   " + uVar1 * 6;
  pcVar3 = param_1;
  for (iVar4 = 6; iVar4 != 0; iVar4 = iVar4 + -1) {
   *pcVar3 = *pcVar2;
   pcVar3 = pcVar3 + 1;
   pcVar2 = pcVar2 + 1;
  }
  if (param_4 != '\0') {
   if ((uVar1 == 0) || (uVar1 == 1)) {
    pcVar3 = param_1 + 3;
   }
   else {
    pcVar3 = param_1 + 2;
   }
   pcVar3[0] = '-';
   pcVar3[1] = 'D';
   return;
  }
 }
 return;
}

/* @@ 0xFFF61FCA sub_FFF61FCA | 20B | ghidra | callers(1): sub_FFF62277 */
void sub_FFF61FCA(undefined2 *param_1,char param_2)
{
 undefined2 *puVar1;
 puVar1 = &aRx_3;
 if (param_2 != '\0') {
  puVar1 = &aTx_0;
 }
 *param_1 = *puVar1;
 return;
}

/* @@ 0xFFF61FDE sub_FFF61FDE | 44B | ghidra | callers(1): sub_FFF62277 | strings: --.--.---'- ---.--.---'- */
void sub_FFF61FDE(char *param_1,byte *param_2,byte *param_3)
{
 char *pcVar1;
 char *pcVar2;
 int iVar3;
 pcVar2 = "--.--.---\'- ---.--.---\'-";
 pcVar1 = param_1;
 for (iVar3 = 0x18; iVar3 != 0; iVar3 = iVar3 + -1) {
  *pcVar1 = *pcVar2;
  pcVar1 = pcVar1 + 1;
  pcVar2 = pcVar2 + 1;
 }
 if ((*param_2 != 0xff) && (*param_3 != 0xff)) {
  sub_FFF6200A((undefined2 *)param_1,param_2,param_3);
 }
 return;
}

/* @@ 0xFFF6200A sub_FFF6200A | 124B | ghidra | callers(2): sub_FFF61FDE, sub_FFF62218 */
void sub_FFF6200A(undefined2 *param_1,byte *param_2,byte *param_3)
{
 undefined2 *puVar1;
 undefined2 *puVar2;
 undefined1 *puVar3;
 undefined1 *puVar4;
 int iVar5;
 uint uVar6;
 undefined2 local_14;
 undefined1 local_12 [2];
 undefined1 auStack_10 [5];
 undefined1 local_b;
 sub_FFF5B952((char *)&local_14,param_2);
 iVar5 = 0;
 while ((local_12[iVar5 + -2] == '0' && (iVar5 == 0))) {
  local_12[iVar5 + -2] = ' ';
  iVar5 = 1;
 }
 *param_1 = local_14;
 *(undefined1 (*) [2])((int)param_1 + 3) = local_12;
 puVar1 = param_1 + 3;
 puVar4 = auStack_10;
 for (iVar5 = 3; iVar5 != 0; iVar5 = iVar5 + -1) {
  *(undefined1 *)puVar1 = *puVar4;
  puVar1 = (undefined2 *)((int)puVar1 + 1);
  puVar4 = puVar4 + 1;
 }
 *(undefined1 *)(param_1 + 5) = auStack_10[4];
 sub_FFF5B8E1((char *)&local_14,param_3);
 puVar1 = &local_14;
 uVar6 = 0;
 while( true ) {
  uVar6 = uVar6 & 0xff;
  if ((local_12[uVar6 - 2] != '0') || (1 < uVar6)) break;
  local_12[uVar6 - 2] = ' ';
  uVar6 = uVar6 + 1;
 }
 puVar2 = param_1 + 6;
 for (iVar5 = 3; iVar5 != 0; iVar5 = iVar5 + -1) {
  *(undefined1 *)puVar2 = *(undefined1 *)puVar1;
  puVar2 = (undefined2 *)((int)puVar2 + 1);
  puVar1 = (undefined2 *)((int)puVar1 + 1);
 }
 param_1[8] = stack0xffffffef;
 puVar3 = (undefined1 *)((int)param_1 + 0x13);
 puVar4 = auStack_10;
 for (iVar5 = 3; puVar4 = puVar4 + 1, iVar5 != 0; iVar5 = iVar5 + -1) {
  *puVar3 = *puVar4;
  puVar3 = puVar3 + 1;
 }
 *(undefined1 *)((int)param_1 + 0x17) = local_b;
 return;
}

/* @@ 0xFFF62086 sub_FFF62086 | 33B | ghidra | callers(1): sub_FFF62277 | strings: ------.-m */
void sub_FFF62086(char *param_1,uint param_2)
{
 char *pcVar1;
 char *pcVar2;
 int iVar3;
 pcVar2 = "------.-m";
 pcVar1 = param_1;
 for (iVar3 = 9; iVar3 != 0; iVar3 = iVar3 + -1) {
  *pcVar1 = *pcVar2;
  pcVar1 = pcVar1 + 1;
  pcVar2 = pcVar2 + 1;
 }
 if (param_2 != 0x7fffffff) {
  sub_FFF620A7(param_1,param_2);
 }
 return;
}

/* @@ 0xFFF620A7 sub_FFF620A7 | 139B | ghidra | callers(2): sub_FFF62086, sub_FFF62277 | strings: ******.*m          */
void sub_FFF620A7(char *param_1,uint param_2)
{
 undefined *puVar1;
 char *pcVar2;
 char *pcVar3;
 int iVar4;
 uint uVar5;
 bool bVar6;
 byte abStack_14 [3];
 char acStack_11 [8];
 char local_9;
 if (param_2 == 0x7fffffff) {
  return;
 }
 bVar6 = (int)param_2 < 0;
 if (bVar6) {
  param_2 = -param_2;
 }
 puVar1 = sub_FFF4A8FB(param_2);
 if (bVar6) {
  if (puVar1 < &DAT_000f4240) goto LAB_fff620db;
 }
 else if (puVar1 < (undefined *)0x989680) {
LAB_fff620db:
  sub_FFF1AA0A((int)abStack_14,(uint)puVar1,4);
  sub_FFF1ACD2(acStack_11 + 1,abStack_14,4);
  uVar5 = 0;
  while( true ) {
   uVar5 = uVar5 & 0xff;
   if ((acStack_11[uVar5 + 1] != '0') || (5 < uVar5)) break;
   acStack_11[uVar5 + 1] = ' ';
   uVar5 = uVar5 + 1;
  }
  if (bVar6) {
   acStack_11[uVar5] = '-';
  }
  pcVar2 = acStack_11 + 2;
  pcVar3 = param_1;
  for (iVar4 = 6; iVar4 != 0; iVar4 = iVar4 + -1) {
   *pcVar3 = *pcVar2;
   pcVar3 = pcVar3 + 1;
   pcVar2 = pcVar2 + 1;
  }
  param_1[7] = local_9;
  return;
 }
 pcVar3 = "******.*m         ";
 for (iVar4 = 9; iVar4 != 0; iVar4 = iVar4 + -1) {
  *param_1 = *pcVar3;
  param_1 = param_1 + 1;
  pcVar3 = pcVar3 + 1;
 }
 return;
}

/* @@ 0xFFF62132 sub_FFF62132 | 40B | ghidra | callers(0):  */
void sub_FFF62132(void)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = &DAT_0001168c;
 for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_00011694;
 for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 puVar1 = &DAT_0001169c;
 for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 return;
}

/* @@ 0xFFF6215A sub_FFF6215A | 77B | ghidra | callers(2): sub_FFF621B1, sub_FFF62277 | strings: --------; -------- */
void sub_FFF6215A(char *param_1,char *param_2,char *param_3,char *param_4)
{
 bool bVar1;
 char *pcVar2;
 int iVar3;
 bVar1 = sub_FFF57A78(param_3);
 if (bVar1) {
  pcVar2 = "--------";
  for (iVar3 = 8; iVar3 != 0; iVar3 = iVar3 + -1) {
   *param_1 = *pcVar2;
   param_1 = param_1 + 1;
   pcVar2 = pcVar2 + 1;
  }
 }
 else {
  for (iVar3 = 8; iVar3 != 0; iVar3 = iVar3 + -1) {
   *param_1 = *param_3;
   param_1 = param_1 + 1;
   param_3 = param_3 + 1;
  }
 }
 bVar1 = sub_FFF57A78(param_4);
 if (bVar1) {
  pcVar2 = "--------";
  for (iVar3 = 8; iVar3 != 0; iVar3 = iVar3 + -1) {
   *param_2 = *pcVar2;
   param_2 = param_2 + 1;
   pcVar2 = pcVar2 + 1;
  }
  return;
 }
 for (iVar3 = 8; iVar3 != 0; iVar3 = iVar3 + -1) {
  *param_2 = *param_4;
  param_2 = param_2 + 1;
  param_4 = param_4 + 1;
 }
 return;
}

/* @@ 0xFFF621A7 sub_FFF621A7 | 10B | ghidra | callers(1): sub_FFF65DE6 */
void sub_FFF621A7(int param_1,byte *param_2)
{
 sub_FFF61E86((char *)(param_1 + 0x15),(char *)0x0,param_2);
 return;
}

/* @@ 0xFFF621B1 sub_FFF621B1 | 14B | ghidra | callers(1): sub_FFF65E6F */
void sub_FFF621B1(int param_1,int param_2)
{
 sub_FFF6215A((char *)(param_1 + 0x4c),(char *)(param_1 + 0x55),(char *)(param_2 + 0x14),
       (char *)(param_2 + 0x1c));
 return;
}

/* @@ 0xFFF621BF sub_FFF621BF | 80B | ghidra | callers(2): sub_FFF6220F, sub_FFF62277 */
void sub_FFF621BF(undefined1 *param_1,char param_2,uint param_3)
{
 undefined1 *puVar1;
 int iVar2;
 undefined2 uVar3;
 undefined1 auStack_8 [4];
 if (param_2 != '\0') {
  uVar3 = 0x21f1;
  sub_FFF1A9E2(auStack_8,((param_3 & 0xff) * 100) / 0xff);
  sub_FFF2507E(auStack_8,param_1,0,'\x03',CONCAT22(0x102,uVar3));
  param_1[3] = 0x25;
  param_1[4] = 0x20;
  return;
 }
 puVar1 = *(undefined1 **)(&DAT_fff878a4 + (param_3 & 0xff) * 4);
 for (iVar2 = 5; iVar2 != 0; iVar2 = iVar2 + -1) {
  *param_1 = *puVar1;
  param_1 = param_1 + 1;
  puVar1 = puVar1 + 1;
 }
 return;
}

/* @@ 0xFFF6220F sub_FFF6220F | 9B | ghidra | callers(1): sub_FFF65E6F */
void sub_FFF6220F(int param_1,char *param_2)
{
 sub_FFF621BF((undefined1 *)(param_1 + 0x5e),*param_2,(uint)(byte)param_2[1]);
 return;
}

/* @@ 0xFFF62218 sub_FFF62218 | 44B | ghidra | callers(2): sub_FFF62244, sub_FFF62277 | strings: --.--.---'- ---.--.---'- */
void sub_FFF62218(char *param_1,byte *param_2,byte *param_3)
{
 char *pcVar1;
 char *pcVar2;
 int iVar3;
 pcVar2 = "--.--.---\'- ---.--.---\'-";
 pcVar1 = param_1;
 for (iVar3 = 0x18; iVar3 != 0; iVar3 = iVar3 + -1) {
  *pcVar1 = *pcVar2;
  pcVar1 = pcVar1 + 1;
  pcVar2 = pcVar2 + 1;
 }
 if ((*param_2 != 0xff) && (*param_3 != 0xff)) {
  sub_FFF6200A((undefined2 *)param_1,param_2,param_3);
 }
 return;
}

/* @@ 0xFFF62244 sub_FFF62244 | 11B | ghidra | callers(1): sub_FFF65E6F */
void sub_FFF62244(int param_1,int param_2)
{
 sub_FFF62218((char *)(param_1 + 100),(byte *)(param_2 + 0x24),(byte *)(param_2 + 0x28));
 return;
}

/* @@ 0xFFF6224F sub_FFF6224F | 33B | ghidra | callers(0):  */
void sub_FFF6224F(char *param_1,uint param_2)
{
 char *pcVar1;
 char *pcVar2;
 int iVar3;
 pcVar2 = "------.-m";
 pcVar1 = param_1;
 for (iVar3 = 9; iVar3 != 0; iVar3 = iVar3 + -1) {
  *pcVar1 = *pcVar2;
  pcVar1 = pcVar1 + 1;
  pcVar2 = pcVar2 + 1;
 }
 if (param_2 != 0x7fffffff) {
  sub_FFF620A7(param_1,param_2);
 }
 return;
}

/* @@ 0xFFF62270 sub_FFF62270 | 7B | ghidra | callers(0):  */
void sub_FFF62270(int param_1,int param_2)
{
 sub_FFF6224F((char *)(param_1 + 0x7d),*(uint *)(param_2 + 0x2c));
 return;
}

/* @@ 0xFFF62277 sub_FFF62277 | 154B | ghidra | callers(2): sub_FFF65DE6, sub_FFF65E6F | strings: ------.-m */
void sub_FFF62277(char *param_1,char *param_2,char *param_3,byte *param_4)
{
 sub_FFF61F0F(param_1,*(uint *)(param_3 + 4));
 sub_FFF61F85(param_1 + 0xb,*(int *)(param_3 + 4),(uint)(byte)param_3[2],param_3[3]);
 sub_FFF61FCA((undefined2 *)(param_1 + 0x12),*param_3);
 sub_FFF61E86(param_1 + 0x15,param_2,param_4);
 sub_FFF61EDB(param_1 + 0x20,param_4 + 3);
 sub_FFF61FDE(param_1 + 0x29,(byte *)(param_3 + 8),(byte *)(param_3 + 0xc));
 sub_FFF62086(param_1 + 0x42,*(uint *)(param_3 + 0x10));
 sub_FFF6215A(param_1 + 0x4c,param_1 + 0x55,param_3 + 0x14,param_3 + 0x1c);
 sub_FFF621BF(param_1 + 0x5e,*param_3,(uint)(byte)param_3[1]);
 sub_FFF62218(param_1 + 100,(byte *)(param_3 + 0x24),(byte *)(param_3 + 0x28));
 sub_FFF6224F(param_1 + 0x7d,*(uint *)(param_3 + 0x2c));
 return;
}

/* @@ 0xFFF622F0 sub_FFF622F0 | 648B | ghidra | callers(1): sub_FFF63AAA | strings: LIST; INFO; ICRD; INAM; ICMT; ISFT; IC-7100 Ver; 1.11 */
uint sub_FFF622F0(char *param_1,char *param_2)
{
 char cVar1;
 char *pcVar2;
 char *pcVar3;
 int iVar4;
 char *pcVar5;
 pcVar3 = "LIST";
 iVar4 = 5;
 pcVar2 = param_1;
 do {
  if (iVar4 == 0) break;
  cVar1 = *pcVar3;
  pcVar3 = pcVar3 + 1;
  *pcVar2 = cVar1;
  pcVar2 = pcVar2 + 1;
  iVar4 = iVar4 + -1;
 } while (cVar1 != '\0');
 param_1[4] = '\0';
 param_1[5] = '\0';
 param_1[6] = '\0';
 pcVar2 = param_1 + 8;
 param_1[7] = '\0';
 pcVar3 = "INFO";
 iVar4 = 5;
 do {
  if (iVar4 == 0) break;
  cVar1 = *pcVar3;
  pcVar3 = pcVar3 + 1;
  *pcVar2 = cVar1;
  pcVar2 = pcVar2 + 1;
  iVar4 = iVar4 + -1;
 } while (cVar1 != '\0');
 pcVar2 = param_1 + 0xc;
 pcVar3 = "ICRD";
 iVar4 = 5;
 do {
  if (iVar4 == 0) break;
  cVar1 = *pcVar3;
  pcVar3 = pcVar3 + 1;
  *pcVar2 = cVar1;
  pcVar2 = pcVar2 + 1;
  iVar4 = iVar4 + -1;
 } while (cVar1 != '\0');
 param_1[0x10] = '\v';
 param_1[0x11] = '\0';
 param_1[0x12] = '\0';
 pcVar3 = param_1 + 0x14;
 param_1[0x13] = '\0';
 pcVar5 = param_2 + 0x15;
 pcVar2 = pcVar5;
 for (iVar4 = 10; iVar4 != 0; iVar4 = iVar4 + -1) {
  *pcVar3 = *pcVar2;
  pcVar3 = pcVar3 + 1;
  pcVar2 = pcVar2 + 1;
 }
 param_1[0x1e] = '\0';
 pcVar2 = param_1 + 0x20;
 param_1[0x1f] = '\0';
 if (*param_2 != '\0') {
  pcVar3 = "INAM";
  iVar4 = 5;
  do {
   if (iVar4 == 0) break;
   cVar1 = *pcVar3;
   pcVar3 = pcVar3 + 1;
   *pcVar2 = cVar1;
   pcVar2 = pcVar2 + 1;
   iVar4 = iVar4 + -1;
  } while (cVar1 != '\0');
  param_1[0x24] = 'F';
  param_1[0x25] = '\0';
  param_1[0x26] = '\0';
  pcVar2 = param_1 + 0x28;
  param_1[0x27] = '\0';
  pcVar3 = "IC-7100 Voice Recorder Data";
  iVar4 = -1;
  do {
   if (iVar4 == 0) break;
   cVar1 = *pcVar3;
   pcVar3 = pcVar3 + 1;
   *pcVar2 = cVar1;
   pcVar2 = pcVar2 + 1;
   iVar4 = iVar4 + -1;
  } while (cVar1 != '\0');
  pcVar2 = param_1 + 0x43;
  for (iVar4 = 2; iVar4 != 0; iVar4 = iVar4 + -1) {
   *pcVar2 = ' ';
   pcVar2 = pcVar2 + 1;
  }
  pcVar3 = param_1 + 0x45;
  iVar4 = -1;
  pcVar2 = param_2;
  do {
   if (iVar4 == 0) break;
   cVar1 = *pcVar2;
   pcVar2 = pcVar2 + 1;
   *pcVar3 = cVar1;
   pcVar3 = pcVar3 + 1;
   iVar4 = iVar4 + -1;
  } while (cVar1 != '\0');
  pcVar2 = param_1 + 0x4f;
  for (iVar4 = 1; iVar4 != 0; iVar4 = iVar4 + -1) {
   *pcVar2 = ' ';
   pcVar2 = pcVar2 + 1;
  }
  pcVar2 = param_1 + 0x50;
  pcVar3 = param_2 + 0xb;
  iVar4 = -1;
  do {
   if (iVar4 == 0) break;
   cVar1 = *pcVar3;
   pcVar3 = pcVar3 + 1;
   *pcVar2 = cVar1;
   pcVar2 = pcVar2 + 1;
   iVar4 = iVar4 + -1;
  } while (cVar1 != '\0');
  pcVar2 = param_1 + 0x56;
  for (iVar4 = 1; iVar4 != 0; iVar4 = iVar4 + -1) {
   *pcVar2 = ' ';
   pcVar2 = pcVar2 + 1;
  }
  pcVar2 = param_1 + 0x57;
  pcVar3 = param_2 + 0x12;
  iVar4 = -1;
  do {
   if (iVar4 == 0) break;
   cVar1 = *pcVar3;
   pcVar3 = pcVar3 + 1;
   *pcVar2 = cVar1;
   pcVar2 = pcVar2 + 1;
   iVar4 = iVar4 + -1;
  } while (cVar1 != '\0');
  pcVar2 = param_1 + 0x59;
  for (iVar4 = 1; iVar4 != 0; iVar4 = iVar4 + -1) {
   *pcVar2 = ' ';
   pcVar2 = pcVar2 + 1;
  }
  pcVar2 = param_1 + 0x5a;
  iVar4 = -1;
  do {
   if (iVar4 == 0) break;
   cVar1 = *pcVar5;
   pcVar5 = pcVar5 + 1;
   *pcVar2 = cVar1;
   pcVar2 = pcVar2 + 1;
   iVar4 = iVar4 + -1;
  } while (cVar1 != '\0');
  pcVar2 = param_1 + 100;
  for (iVar4 = 1; iVar4 != 0; iVar4 = iVar4 + -1) {
   *pcVar2 = ' ';
   pcVar2 = pcVar2 + 1;
  }
  pcVar2 = param_1 + 0x65;
  pcVar3 = param_2 + 0x20;
  iVar4 = -1;
  do {
   if (iVar4 == 0) break;
   cVar1 = *pcVar3;
   pcVar3 = pcVar3 + 1;
   *pcVar2 = cVar1;
   pcVar2 = pcVar2 + 1;
   iVar4 = iVar4 + -1;
  } while (cVar1 != '\0');
  pcVar2 = param_1 + 0x6e;
  param_1[0x6d] = '\0';
  pcVar3 = "ICMT";
  iVar4 = 5;
  do {
   if (iVar4 == 0) break;
   cVar1 = *pcVar3;
   pcVar3 = pcVar3 + 1;
   *pcVar2 = cVar1;
   pcVar2 = pcVar2 + 1;
   iVar4 = iVar4 + -1;
  } while (cVar1 != '\0');
  param_1[0x72] = '^';
  param_1[0x73] = '\0';
  param_1[0x74] = '\0';
  pcVar2 = param_1 + 0x76;
  param_1[0x75] = '\0';
  pcVar3 = param_2 + 0x29;
  iVar4 = -1;
  do {
   if (iVar4 == 0) break;
   cVar1 = *pcVar3;
   pcVar3 = pcVar3 + 1;
   *pcVar2 = cVar1;
   pcVar2 = pcVar2 + 1;
   iVar4 = iVar4 + -1;
  } while (cVar1 != '\0');
  pcVar2 = param_1 + 0x8e;
  for (iVar4 = 1; iVar4 != 0; iVar4 = iVar4 + -1) {
   *pcVar2 = ' ';
   pcVar2 = pcVar2 + 1;
  }
  pcVar2 = param_1 + 0x8f;
  pcVar3 = param_2 + 0x42;
  iVar4 = -1;
  do {
   if (iVar4 == 0) break;
   cVar1 = *pcVar3;
   pcVar3 = pcVar3 + 1;
   *pcVar2 = cVar1;
   pcVar2 = pcVar2 + 1;
   iVar4 = iVar4 + -1;
  } while (cVar1 != '\0');
  pcVar2 = param_1 + 0x98;
  for (iVar4 = 1; iVar4 != 0; iVar4 = iVar4 + -1) {
   *pcVar2 = ' ';
   pcVar2 = pcVar2 + 1;
  }
  pcVar2 = param_1 + 0x99;
  pcVar3 = param_2 + 0x4c;
  iVar4 = -1;
  do {
   if (iVar4 == 0) break;
   cVar1 = *pcVar3;
   pcVar3 = pcVar3 + 1;
   *pcVar2 = cVar1;
   pcVar2 = pcVar2 + 1;
   iVar4 = iVar4 + -1;
  } while (cVar1 != '\0');
  pcVar2 = param_1 + 0xa1;
  for (iVar4 = 1; iVar4 != 0; iVar4 = iVar4 + -1) {
   *pcVar2 = ' ';
   pcVar2 = pcVar2 + 1;
  }
  pcVar2 = param_1 + 0xa2;
  pcVar3 = param_2 + 0x55;
  iVar4 = -1;
  do {
   if (iVar4 == 0) break;
   cVar1 = *pcVar3;
   pcVar3 = pcVar3 + 1;
   *pcVar2 = cVar1;
   pcVar2 = pcVar2 + 1;
   iVar4 = iVar4 + -1;
  } while (cVar1 != '\0');
  pcVar2 = param_1 + 0xaa;
  for (iVar4 = 1; iVar4 != 0; iVar4 = iVar4 + -1) {
   *pcVar2 = ' ';
   pcVar2 = pcVar2 + 1;
  }
  pcVar2 = param_1 + 0xab;
  pcVar3 = param_2 + 0x5e;
  iVar4 = -1;
  do {
   if (iVar4 == 0) break;
   cVar1 = *pcVar3;
   pcVar3 = pcVar3 + 1;
   *pcVar2 = cVar1;
   pcVar2 = pcVar2 + 1;
   iVar4 = iVar4 + -1;
  } while (cVar1 != '\0');
  pcVar2 = param_1 + 0xb0;
  for (iVar4 = 1; iVar4 != 0; iVar4 = iVar4 + -1) {
   *pcVar2 = ' ';
   pcVar2 = pcVar2 + 1;
  }
  pcVar2 = param_1 + 0xb1;
  pcVar3 = param_2 + 100;
  iVar4 = -1;
  do {
   if (iVar4 == 0) break;
   cVar1 = *pcVar3;
   pcVar3 = pcVar3 + 1;
   *pcVar2 = cVar1;
   pcVar2 = pcVar2 + 1;
   iVar4 = iVar4 + -1;
  } while (cVar1 != '\0');
  pcVar2 = param_1 + 0xc9;
  for (iVar4 = 1; iVar4 != 0; iVar4 = iVar4 + -1) {
   *pcVar2 = ' ';
   pcVar2 = pcVar2 + 1;
  }
  pcVar2 = param_1 + 0xca;
  pcVar3 = param_2 + 0x7d;
  iVar4 = -1;
  do {
   if (iVar4 == 0) break;
   cVar1 = *pcVar3;
   pcVar3 = pcVar3 + 1;
   *pcVar2 = cVar1;
   pcVar2 = pcVar2 + 1;
   iVar4 = iVar4 + -1;
  } while (cVar1 != '\0');
  param_1[0xd3] = '\0';
  pcVar2 = param_1 + 0xd4;
 }
 pcVar5 = "ISFT";
 iVar4 = 5;
 pcVar3 = pcVar2;
 do {
  if (iVar4 == 0) break;
  cVar1 = *pcVar5;
  pcVar5 = pcVar5 + 1;
  *pcVar3 = cVar1;
  pcVar3 = pcVar3 + 1;
  iVar4 = iVar4 + -1;
 } while (cVar1 != '\0');
 pcVar2[4] = '\x10';
 pcVar2[5] = '\0';
 pcVar2[6] = '\0';
 pcVar3 = pcVar2 + 8;
 pcVar2[7] = '\0';
 pcVar5 = "IC-7100 Ver";
 iVar4 = 0xc;
 do {
  if (iVar4 == 0) break;
  cVar1 = *pcVar5;
  pcVar5 = pcVar5 + 1;
  *pcVar3 = cVar1;
  pcVar3 = pcVar3 + 1;
  iVar4 = iVar4 + -1;
 } while (cVar1 != '\0');
 builtin_strncpy(pcVar2 + 0x13,"1.11",5);
 param_1[4] = (char)((int)(pcVar2 + 0x17) - (int)param_1) + -7;
 return ((int)(pcVar2 + 0x17) - (int)param_1) + 1U & 0xff;
}

/* @@ 0xFFF62578 sub_FFF62578 | 236B | ghidra | callers(2): sub_FFF63AAA, sub_FFF641EA | strings: LIST; INFO; ICRD; INAM; IC-7100 Voice TX Data; ISFT; IC-7100 Ver; 1.11 */
uint sub_FFF62578(char *param_1,char *param_2)
{
 char cVar1;
 char *pcVar2;
 char *pcVar3;
 int iVar4;
 pcVar3 = "LIST";
 iVar4 = 5;
 pcVar2 = param_1;
 do {
  if (iVar4 == 0) break;
  cVar1 = *pcVar3;
  pcVar3 = pcVar3 + 1;
  *pcVar2 = cVar1;
  pcVar2 = pcVar2 + 1;
  iVar4 = iVar4 + -1;
 } while (cVar1 != '\0');
 param_1[4] = '\0';
 param_1[5] = '\0';
 param_1[6] = '\0';
 pcVar2 = param_1 + 8;
 param_1[7] = '\0';
 pcVar3 = "INFO";
 iVar4 = 5;
 do {
  if (iVar4 == 0) break;
  cVar1 = *pcVar3;
  pcVar3 = pcVar3 + 1;
  *pcVar2 = cVar1;
  pcVar2 = pcVar2 + 1;
  iVar4 = iVar4 + -1;
 } while (cVar1 != '\0');
 pcVar2 = param_1 + 0xc;
 pcVar3 = "ICRD";
 iVar4 = 5;
 do {
  if (iVar4 == 0) break;
  cVar1 = *pcVar3;
  pcVar3 = pcVar3 + 1;
  *pcVar2 = cVar1;
  pcVar2 = pcVar2 + 1;
  iVar4 = iVar4 + -1;
 } while (cVar1 != '\0');
 param_1[0x10] = '\v';
 param_1[0x11] = '\0';
 param_1[0x12] = '\0';
 pcVar2 = param_1 + 0x14;
 param_1[0x13] = '\0';
 pcVar3 = &DAT_000116f2;
 for (iVar4 = 10; iVar4 != 0; iVar4 = iVar4 + -1) {
  *pcVar2 = *pcVar3;
  pcVar2 = pcVar2 + 1;
  pcVar3 = pcVar3 + 1;
 }
 param_1[0x1e] = '\0';
 pcVar2 = param_1 + 0x20;
 param_1[0x1f] = '\0';
 pcVar3 = "INAM";
 iVar4 = 5;
 do {
  if (iVar4 == 0) break;
  cVar1 = *pcVar3;
  pcVar3 = pcVar3 + 1;
  *pcVar2 = cVar1;
  pcVar2 = pcVar2 + 1;
  iVar4 = iVar4 + -1;
 } while (cVar1 != '\0');
 param_1[0x24] = '\'';
 param_1[0x25] = '\0';
 param_1[0x26] = '\0';
 pcVar2 = param_1 + 0x28;
 param_1[0x27] = '\0';
 pcVar3 = "IC-7100 Voice TX Data";
 iVar4 = -1;
 do {
  if (iVar4 == 0) break;
  cVar1 = *pcVar3;
  pcVar3 = pcVar3 + 1;
  *pcVar2 = cVar1;
  pcVar2 = pcVar2 + 1;
  iVar4 = iVar4 + -1;
 } while (cVar1 != '\0');
 pcVar2 = param_1 + 0x3e;
 param_1[0x3d] = ' ';
 iVar4 = -1;
 do {
  if (iVar4 == 0) break;
  cVar1 = *param_2;
  param_2 = param_2 + 1;
  *pcVar2 = cVar1;
  pcVar2 = pcVar2 + 1;
  iVar4 = iVar4 + -1;
 } while (cVar1 != '\0');
 param_1[0x4e] = '\0';
 pcVar2 = param_1 + 0x50;
 param_1[0x4f] = '\0';
 pcVar3 = "ISFT";
 iVar4 = 5;
 do {
  if (iVar4 == 0) break;
  cVar1 = *pcVar3;
  pcVar3 = pcVar3 + 1;
  *pcVar2 = cVar1;
  pcVar2 = pcVar2 + 1;
  iVar4 = iVar4 + -1;
 } while (cVar1 != '\0');
 param_1[0x54] = '\x10';
 param_1[0x55] = '\0';
 param_1[0x56] = '\0';
 pcVar2 = param_1 + 0x58;
 param_1[0x57] = '\0';
 pcVar3 = "IC-7100 Ver";
 iVar4 = 0xc;
 do {
  if (iVar4 == 0) break;
  cVar1 = *pcVar3;
  pcVar3 = pcVar3 + 1;
  *pcVar2 = cVar1;
  pcVar2 = pcVar2 + 1;
  iVar4 = iVar4 + -1;
 } while (cVar1 != '\0');
 param_1[99] = '1';
 param_1[100] = '.';
 param_1[0x65] = '1';
 param_1[0x66] = '1';
 param_1[0x67] = '\0';
 iVar4 = (int)(param_1 + 0x67) - (int)param_1;
 param_1[4] = (char)iVar4 + -7;
 return iVar4 + 1U & 0xff;
}

/* @@ 0xFFF62664 sub_FFF62664 | 11B | ghidra | callers(1): sub_FFF62688 */
undefined2 sub_FFF62664(undefined1 *param_1)
{
 return CONCAT11(param_1[1],*param_1);
}

/* @@ 0xFFF6266F sub_FFF6266F | 25B | ghidra | callers(6): sub_FFF61B27, sub_FFF62688, sub_FFF626F8, sub_FFF6276A, sub_FFF636E1 */
undefined4 sub_FFF6266F(undefined1 *param_1)
{
 return CONCAT13(param_1[3],CONCAT12(param_1[2],CONCAT11(param_1[1],*param_1)));
}

/* @@ 0xFFF62688 sub_FFF62688 | 112B | ghidra | callers(1): sub_FFF6462B */
bool sub_FFF62688(undefined1 *param_1,undefined1 *param_2)
{
 uint uVar1;
 short sVar3;
 undefined *puVar2;
 undefined1 *puVar4;
 bool bVar5;
 uVar1 = sub_FFF6266F(param_2);
 if (0xf < uVar1) {
  sVar3 = sub_FFF62664(param_2 + 4);
  if (sVar3 == 1) {
   sVar3 = sub_FFF62664(param_2 + 6);
   if (sVar3 == 1) {
    puVar2 = (undefined *)sub_FFF6266F(param_2 + 8);
    puVar4 = param_2 + 0xc;
    bVar5 = puVar2 == &DAT_00001f40;
    if (bVar5) {
     *param_1 = 0;
     puVar2 = (undefined *)sub_FFF6266F(puVar4);
     puVar4 = param_2 + 0x10;
     if (puVar2 != &DAT_00003e80) {
      return false;
     }
    }
    if (bVar5) {
     sVar3 = sub_FFF62664(puVar4);
     puVar4 = puVar4 + 2;
     if (sVar3 != 2) {
      return false;
     }
    }
    if (!bVar5) {
     return bVar5;
    }
    sVar3 = sub_FFF62664(puVar4);
    if (sVar3 == 0x10) {
     return bVar5;
    }
   }
  }
 }
 return false;
}

/* @@ 0xFFF626F8 sub_FFF626F8 | 114B | ghidra | callers(1): sub_FFF6276A */
int sub_FFF626F8(int *param_1,char *param_2,int *param_3,undefined4 param_4,uint param_5)
{
 int iVar1;
 int iVar2;
 char acStack_24 [4];
 undefined1 auStack_20 [8];
 iVar1 = sub_FFF643E3(param_4,acStack_24,*param_3,8);
 iVar2 = 0;
 if (iVar1 == 0) {
  do {
   iVar2 = sub_FFF6266F(auStack_20);
   if (param_5 < (uint)(*param_3 + iVar2 + 8)) {
LAB_fff6275a:
    iVar2 = 0;
    *param_3 = 0;
   }
   else {
    iVar1 = sub_FFF7B5FB(param_2,acStack_24,4);
    if (iVar1 == 0) {
     *param_1 = *param_3 + 4;
     param_1[1] = iVar2;
     return iVar2;
    }
    iVar1 = *param_3 + iVar2 + 8;
    *param_3 = iVar1;
    iVar1 = sub_FFF643E3(param_4,acStack_24,iVar1,8);
    if (iVar1 != 0) goto LAB_fff6275a;
   }
  } while (*param_3 != 0);
 }
 else {
  *param_3 = 0;
 }
 return iVar2;
}

/* @@ 0xFFF6276A sub_FFF6276A | 173B | ghidra | callers(5): sub_FFF61C24, sub_FFF636E1, sub_FFF641EA, sub_FFF6462B, sub_FFF64684 | strings: fmt dataLISTIC-7100 Voice Recorder Data */
bool sub_FFF6276A(int *param_1,char param_2,undefined4 param_3,uint param_4)
{
 int iVar1;
 uint uVar2;
 bool bVar3;
 undefined1 auStack_1c [4];
 uint local_18;
 bVar3 = true;
 local_18 = 0;
 if (param_4 == 0) {
  iVar1 = sub_FFF643E3(param_3,auStack_1c,4,4);
  bVar3 = iVar1 == 0;
  iVar1 = sub_FFF6266F(auStack_1c);
  param_4 = iVar1 + 8;
  if (!bVar3) goto LAB_fff6280b;
 }
 local_18 = local_18 + 0xc;
 iVar1 = sub_FFF626F8(param_1,"fmt dataLISTIC-7100 Voice Recorder Data",(int *)&local_18,param_3,
           param_4);
 if ((((param_2 != '\0') && (local_18 != 0)) && (uVar2 = local_18 + iVar1 + 8, uVar2 <= param_4))
  && (((local_18 = uVar2,
     iVar1 = sub_FFF626F8(param_1,"dataLISTIC-7100 Voice Recorder Data",(int *)&local_18,
               param_3,param_4), param_2 != '\x01' && (local_18 != 0)) &&
    (uVar2 = local_18 + iVar1 + 8, uVar2 <= param_4)))) {
  local_18 = uVar2;
  sub_FFF626F8(param_1,"LISTIC-7100 Voice Recorder Data",(int *)&local_18,param_3,param_4);
 }
LAB_fff6280b:
 if (local_18 == 0) {
  bVar3 = false;
 }
 return bVar3;
}

/* @@ 0xFFF62817 sub_FFF62817 | 89B | ghidra | callers(19): sub_FFF62870, sub_FFF62879, sub_FFF628A3, sub_FFF628AD, sub_FFF62DB2 */
undefined4 sub_FFF62817(uint param_1,char param_2)
{
 undefined *puVar1;
 undefined4 uVar2;
 undefined4 extraout_R3;
 undefined4 extraout_R3_00;
 undefined4 *extraout_R4;
 undefined4 *puVar3;
 undefined4 *extraout_R4_00;
 sub_FFF35CF7();
 DAT_00011a0b = DAT_00011a0b + '\x01';
 DAT_00011a0c = 1;
 sub_FFF35D14();
 uVar2 = extraout_R3;
 puVar3 = extraout_R4;
 if ((int)param_1 < 1) {
  puVar1 = (undefined *)0x2;
 }
 else {
  do {
   puVar1 = (undefined *)sub_FFF5FAC8(param_1,1,uVar2,puVar3);
   if (puVar1 == (undefined *)0x0) break;
   uVar2 = extraout_R3_00;
   puVar3 = extraout_R4_00;
  } while (-1 < (int)puVar1);
 }
 sub_FFF35CF7();
 DAT_00011a0b = DAT_00011a0b + -1;
 sub_FFF35D14();
 uVar2 = sub_FFF5CE63(puVar1,param_2);
 return uVar2;
}

/* @@ 0xFFF62870 sub_FFF62870 | 9B | ghidra | callers(8): sub_FFF628F9, sub_FFF62B00, sub_FFF63AAA, sub_FFF64167, sub_FFF641EA */
undefined4 sub_FFF62870(undefined4 param_1,undefined4 param_2)
{
 uint uVar1;
 undefined4 uVar2;
 uVar1 = sub_FFF6158E(param_1,param_2);
 uVar2 = sub_FFF62817(uVar1,'F');
 return uVar2;
}

/* @@ 0xFFF62879 sub_FFF62879 | 42B | ghidra | callers(1): sub_FFF64771 */
undefined4 sub_FFF62879(undefined4 param_1,undefined4 param_2,undefined4 param_3)
{
 uint uVar1;
 undefined4 uVar2;
 sub_FFF5CDFA(&DAT_00001a08);
 DAT_00001a14 = param_3;
 uVar1 = sub_FFF613DD(param_1,param_2,&DAT_00001a08);
 uVar2 = sub_FFF62817(uVar1,'D');
 return uVar2;
}

/* @@ 0xFFF628A3 sub_FFF628A3 | 10B | ghidra | callers(2): sub_FFF64753, sub_FFF649B2 */
void sub_FFF628A3(undefined4 param_1)
{
 uint uVar1;
 uVar1 = sub_FFF61405(param_1);
 sub_FFF62817(uVar1,'D');
 return;
}

/* @@ 0xFFF628AD sub_FFF628AD | 10B | ghidra | callers(2): sub_FFF628F9, sub_FFF62B00 */
undefined4 sub_FFF628AD(undefined4 param_1,undefined4 param_2,undefined4 param_3)
{
 uint uVar1;
 undefined4 uVar2;
 uVar1 = sub_FFF61476(param_1,param_2);
 uVar2 = sub_FFF62817(uVar1,'D');
 return uVar2;
}

/* @@ 0xFFF628B7 sub_FFF628B7 | 66B | ghidra | callers(2): sub_FFF628F9, sub_FFF62B00 */
void sub_FFF628B7(char *param_1,char *param_2,char *param_3,int param_4,int param_5)
{
 char cVar1;
 undefined1 *puVar2;
 undefined1 *puVar3;
 char *pcVar4;
 int iVar5;
 undefined1 auStack_40 [24];
 undefined4 local_28;
 undefined1 auStack_24 [8];
 undefined1 auStack_1c [12];
 sub_FFF5D03E(auStack_40,param_5);
 puVar3 = auStack_24;
 puVar2 = (undefined1 *)(param_4 + 0x1c);
 for (iVar5 = 8; iVar5 != 0; iVar5 = iVar5 + -1) {
  *puVar2 = *puVar3;
  puVar2 = puVar2 + 1;
  puVar3 = puVar3 + 1;
 }
 puVar3 = auStack_1c;
 puVar2 = (undefined1 *)(param_4 + 0x24);
 for (iVar5 = 8; iVar5 != 0; iVar5 = iVar5 + -1) {
  *puVar2 = *puVar3;
  puVar2 = puVar2 + 1;
  puVar3 = puVar3 + 1;
 }
 *(undefined4 *)(param_4 + 0x18) = local_28;
 iVar5 = -1;
 pcVar4 = param_3;
 do {
  if (iVar5 == 0) break;
  cVar1 = *pcVar4;
  pcVar4 = pcVar4 + 1;
  *param_2 = cVar1;
  param_2 = param_2 + 1;
  iVar5 = iVar5 + -1;
 } while (cVar1 != '\0');
 iVar5 = -1;
 do {
  if (iVar5 == 0) {
   return;
  }
  cVar1 = *param_3;
  param_3 = param_3 + 1;
  *param_1 = cVar1;
  param_1 = param_1 + 1;
  iVar5 = iVar5 + -1;
 } while (cVar1 != '\0');
 return;
}

