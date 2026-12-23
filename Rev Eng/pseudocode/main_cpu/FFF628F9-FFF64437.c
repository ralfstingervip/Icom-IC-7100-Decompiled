/* @@ 0xFFF628F9 sub_FFF628F9 | 519B | ghidra | callers(1): sub_FFF64771 */
undefined4 sub_FFF628F9(undefined4 param_1,undefined2 *param_2)
{
 char cVar1;
 undefined1 *puVar2;
 char *pcVar3;
 uint uVar4;
 char *pcVar5;
 undefined1 *puVar6;
 int iVar7;
 int extraout_R3;
 uint uVar8;
 int extraout_R3_00;
 int extraout_R3_01;
 int extraout_R3_02;
 undefined4 local_34;
 undefined2 *local_30;
 int local_2c;
 undefined *local_28;
 undefined1 *local_24;
 local_24 = (undefined1 *)&local_34;
 puVar2 = &DAT_000118bf;
 for (iVar7 = 0x5e; iVar7 != 0; iVar7 = iVar7 + -1) {
  *puVar2 = 0;
  puVar2 = puVar2 + 1;
 }
 pcVar3 = &DAT_000118eb;
 pcVar5 = &DAT_00011854;
 iVar7 = -1;
 do {
  if (iVar7 == 0) break;
  cVar1 = *pcVar5;
  pcVar5 = pcVar5 + 1;
  *pcVar3 = cVar1;
  pcVar3 = pcVar3 + 1;
  iVar7 = iVar7 + -1;
 } while (cVar1 != '\0');
 pcVar3 = &DAT_00011854;
 iVar7 = -1;
 do {
  if (iVar7 == 0) break;
  cVar1 = *pcVar3;
  pcVar3 = pcVar3 + 1;
  iVar7 = iVar7 + -1;
 } while (cVar1 != '\0');
 *(undefined1 *)(0x118e9 - iVar7) = 0x5c;
 local_2c = DAT_00001920;
 pcVar3 = &DAT_00011854;
 iVar7 = -1;
 do {
  if (iVar7 == 0) break;
  cVar1 = *pcVar3;
  pcVar3 = pcVar3 + 1;
  iVar7 = iVar7 + -1;
 } while (cVar1 != '\0');
 DAT_000018f4 = &DAT_000118bf;
 (&DAT_000118ea)[-iVar7] = 0;
 local_30 = param_2;
 if (local_2c != 0) {
  local_28 = &DAT_000018ec;
  do {
   do {
    while( true ) {
     DAT_00001920 = DAT_00001920 + -1;
     if (DAT_00001920 < 0) {
      DAT_00001920 = local_2c;
      return 1;
     }
     DAT_00001918 = *(undefined4 *)(DAT_00001920 * 8 + 0x7000fa0);
     DAT_000018f8 = 0x15;
     iVar7 = sub_FFF628AD(param_1,local_28,iVar7);
     if (iVar7 != 0) {
      DAT_00001920 = local_2c;
      return 1;
     }
     uVar4 = (uint)(byte)DAT_000018f8;
     if (DAT_000018fa == '\x03') break;
     iVar7 = extraout_R3;
     if (DAT_000018fa == '\x01') {
      pcVar3 = &DAT_00011854;
      iVar7 = -1;
      do {
       if (iVar7 == 0) break;
       cVar1 = *pcVar3;
       pcVar3 = pcVar3 + 1;
       iVar7 = iVar7 + -1;
      } while (cVar1 != '\0');
      (&DAT_000118ea)[-iVar7] = 0;
      pcVar3 = &DAT_000118eb;
      iVar7 = -1;
      do {
       if (iVar7 == 0) break;
       cVar1 = *pcVar3;
       pcVar3 = pcVar3 + 1;
       iVar7 = iVar7 + -1;
      } while (cVar1 != '\0');
      pcVar5 = &DAT_000118bf;
      pcVar3 = pcVar3 + -1;
      do {
       if (iVar7 == 0) break;
       cVar1 = *pcVar5;
       pcVar5 = pcVar5 + 1;
       *pcVar3 = cVar1;
       pcVar3 = pcVar3 + 1;
       iVar7 = iVar7 + -1;
      } while (cVar1 != '\0');
      iVar7 = sub_FFF6438C(&DAT_000118bf,local_24,
                *(undefined4 *)(DAT_00001920 * 8 + 0x7000fa0));
      if (iVar7 != 0) {
       DAT_00001920 = local_2c;
       return 1;
      }
      uVar4 = sub_FFF6462B(local_34,&DAT_00001849,0);
      sub_FFF62870(local_34,0);
      iVar7 = extraout_R3_02;
      if ((char)uVar4 != '\0') {
       pcVar3 = &DAT_000118bf;
       goto LAB_fff62ad4;
      }
     }
    }
    puVar2 = &DAT_000118d5;
    puVar6 = &DAT_000118bf;
    for (uVar8 = uVar4; uVar8 != 0; uVar8 = uVar8 - 1) {
     *puVar2 = *puVar6;
     puVar2 = puVar2 + 1;
     puVar6 = puVar6 + 1;
    }
    DAT_00001918 = DAT_0000191c;
    (&DAT_000118d5)[uVar4] = 0;
    DAT_000018f8 = 0x15;
    iVar7 = sub_FFF628AD(param_1,local_28,0);
    if (iVar7 != 0) {
     DAT_00001920 = local_2c;
     return 1;
    }
    iVar7 = extraout_R3_00;
   } while ((DAT_000018fa != '\x01') || (0x13 < uVar4));
   pcVar3 = &DAT_00011854;
   iVar7 = -1;
   do {
    if (iVar7 == 0) break;
    cVar1 = *pcVar3;
    pcVar3 = pcVar3 + 1;
    iVar7 = iVar7 + -1;
   } while (cVar1 != '\0');
   (&DAT_000118ea)[-iVar7] = 0;
   pcVar3 = &DAT_000118eb;
   iVar7 = -1;
   do {
    if (iVar7 == 0) break;
    cVar1 = *pcVar3;
    pcVar3 = pcVar3 + 1;
    iVar7 = iVar7 + -1;
   } while (cVar1 != '\0');
   pcVar5 = &DAT_000118d5;
   pcVar3 = pcVar3 + -1;
   do {
    if (iVar7 == 0) break;
    cVar1 = *pcVar5;
    pcVar5 = pcVar5 + 1;
    *pcVar3 = cVar1;
    pcVar3 = pcVar3 + 1;
    iVar7 = iVar7 + -1;
   } while (cVar1 != '\0');
   iVar7 = sub_FFF6438C(&DAT_000118d5,local_24,*(undefined4 *)(DAT_00001920 * 8 + 0x7000fa0));
   if (iVar7 != 0) {
    DAT_00001920 = local_2c;
    return 1;
   }
   uVar4 = sub_FFF6462B(local_34,&DAT_00001849,0);
   sub_FFF62870(local_34,0);
   iVar7 = extraout_R3_01;
  } while ((char)uVar4 == '\0');
  pcVar3 = &DAT_000118d5;
LAB_fff62ad4:
  sub_FFF628B7(&DAT_000118a9,&DAT_00011822,pcVar3,0x181c,0x18ec);
 }
 *local_30 = (short)DAT_00001920;
 return 1;
}

/* @@ 0xFFF62B00 sub_FFF62B00 | 661B | ghidra | callers(1): sub_FFF64771 */
uint sub_FFF62B00(undefined4 param_1,undefined2 *param_2,char *param_3)
{
 char cVar1;
 char cVar2;
 undefined1 *puVar3;
 char *pcVar4;
 ushort uVar6;
 uint uVar5;
 char *pcVar7;
 undefined1 *puVar8;
 int iVar9;
 int extraout_R3;
 int extraout_R3_00;
 uint uVar10;
 int extraout_R3_01;
 int extraout_R3_02;
 int extraout_R3_03;
 bool bVar11;
 undefined4 local_40;
 uint local_3c;
 undefined1 *local_38;
 undefined4 local_34;
 undefined2 *local_30;
 undefined1 *local_2c;
 int local_28;
 undefined *local_24;
 puVar3 = &DAT_000118bf;
 for (iVar9 = 0x5e; iVar9 != 0; iVar9 = iVar9 + -1) {
  *puVar3 = 0;
  puVar3 = puVar3 + 1;
 }
 DAT_000018f4 = &DAT_000118bf;
 pcVar4 = &DAT_000118eb;
 pcVar7 = &DAT_00011854;
 iVar9 = -1;
 do {
  if (iVar9 == 0) break;
  cVar2 = *pcVar7;
  pcVar7 = pcVar7 + 1;
  *pcVar4 = cVar2;
  pcVar4 = pcVar4 + 1;
  iVar9 = iVar9 + -1;
 } while (cVar2 != '\0');
 pcVar4 = &DAT_00011854;
 iVar9 = -1;
 do {
  if (iVar9 == 0) break;
  cVar2 = *pcVar4;
  pcVar4 = pcVar4 + 1;
  iVar9 = iVar9 + -1;
 } while (cVar2 != '\0');
 *(undefined1 *)(0x118e9 - iVar9) = 0x5c;
 pcVar4 = &DAT_00011854;
 iVar9 = -1;
 do {
  if (iVar9 == 0) break;
  cVar2 = *pcVar4;
  pcVar4 = pcVar4 + 1;
  iVar9 = iVar9 + -1;
 } while (cVar2 != '\0');
 local_2c = &DAT_000118ec;
 (&DAT_000118ea)[-iVar9] = 0;
 local_28 = DAT_00001920;
 local_34 = param_1;
 local_30 = param_2;
 if (param_3 != (char *)0x0) {
  uVar6 = sub_FFF6B630();
  DAT_00001920 = uVar6 - 1;
  iVar9 = extraout_R3;
 }
 local_38 = (undefined1 *)&local_40;
 local_24 = &DAT_000018ec;
 local_3c = 0;
LAB_fff62d6c:
 do {
  do {
   DAT_00001920 = DAT_00001920 + 1;
   if (DAT_0000142c <= DAT_00001920) {
LAB_fff62d84:
    DAT_00001920 = local_28;
    goto LAB_fff62d90;
   }
   DAT_00001918 = *(undefined4 *)(DAT_00001920 * 8 + 0x7000fa0);
   DAT_000018f8 = 0x15;
   iVar9 = sub_FFF628AD(local_34,local_24,iVar9);
   if (iVar9 != 0) goto LAB_fff62d84;
   uVar5 = (uint)(byte)DAT_000018f8;
   if (DAT_000018fa != '\x03') {
    iVar9 = extraout_R3_00;
    if (DAT_000018fa == '\x01') {
     bVar11 = param_3 == (char *)0x0;
     if (!bVar11) {
      iVar9 = -1;
      pcVar7 = &DAT_000118bf;
      pcVar4 = param_3;
      while (iVar9 != 0) {
       cVar2 = *pcVar4;
       cVar1 = *pcVar7;
       pcVar4 = pcVar4 + 1;
       pcVar7 = pcVar7 + 1;
       iVar9 = iVar9 + -1;
       bVar11 = cVar2 == cVar1;
       if ((cVar2 != cVar1) || (cVar2 == '\0')) break;
      }
      if (!bVar11) goto LAB_fff62d6c;
     }
     pcVar4 = &DAT_00011854;
     iVar9 = -1;
     do {
      if (iVar9 == 0) break;
      cVar2 = *pcVar4;
      pcVar4 = pcVar4 + 1;
      iVar9 = iVar9 + -1;
     } while (cVar2 != '\0');
     local_2c[-2 - iVar9] = 0;
     pcVar4 = &DAT_000118eb;
     iVar9 = -1;
     do {
      if (iVar9 == 0) break;
      cVar2 = *pcVar4;
      pcVar4 = pcVar4 + 1;
      iVar9 = iVar9 + -1;
     } while (cVar2 != '\0');
     pcVar7 = &DAT_000118bf;
     pcVar4 = pcVar4 + -1;
     do {
      if (iVar9 == 0) break;
      cVar2 = *pcVar7;
      pcVar7 = pcVar7 + 1;
      *pcVar4 = cVar2;
      pcVar4 = pcVar4 + 1;
      iVar9 = iVar9 + -1;
     } while (cVar2 != '\0');
     iVar9 = sub_FFF6438C(&DAT_000118bf,&local_40,*(undefined4 *)(DAT_00001920 * 8 + 0x7000fa0)
               );
     if (iVar9 != 0) goto LAB_fff62d84;
     uVar5 = sub_FFF6462B(local_40,&DAT_00001849,0);
     sub_FFF62870(local_40,0);
     iVar9 = extraout_R3_03;
     if ((char)uVar5 != '\0') {
      pcVar4 = &DAT_000118bf;
      goto LAB_fff62d4b;
     }
    }
    goto LAB_fff62d6c;
   }
   puVar3 = &DAT_000118d5;
   puVar8 = &DAT_000118bf;
   for (uVar10 = uVar5; uVar10 != 0; uVar10 = uVar10 - 1) {
    *puVar3 = *puVar8;
    puVar3 = puVar3 + 1;
    puVar8 = puVar8 + 1;
   }
   DAT_00001918 = DAT_0000191c;
   (&DAT_000118d5)[uVar5] = 0;
   DAT_000018f8 = 0x15;
   iVar9 = sub_FFF628AD(local_34,local_24,0);
   if (iVar9 != 0) goto LAB_fff62d84;
   iVar9 = extraout_R3_01;
  } while ((DAT_000018fa != '\x01') || (0x13 < uVar5));
  bVar11 = param_3 == (char *)0x0;
  if (bVar11) {
   pcVar4 = &DAT_00011854;
   iVar9 = -1;
   do {
    if (iVar9 == 0) break;
    cVar2 = *pcVar4;
    pcVar4 = pcVar4 + 1;
    iVar9 = iVar9 + -1;
   } while (cVar2 != '\0');
   local_2c[-2 - iVar9] = 0;
   pcVar4 = &DAT_000118eb;
   iVar9 = -1;
   do {
    if (iVar9 == 0) break;
    cVar2 = *pcVar4;
    pcVar4 = pcVar4 + 1;
    iVar9 = iVar9 + -1;
   } while (cVar2 != '\0');
   pcVar7 = &DAT_000118d5;
   pcVar4 = pcVar4 + -1;
   do {
    if (iVar9 == 0) break;
    cVar2 = *pcVar7;
    pcVar7 = pcVar7 + 1;
    *pcVar4 = cVar2;
    pcVar4 = pcVar4 + 1;
    iVar9 = iVar9 + -1;
   } while (cVar2 != '\0');
   iVar9 = sub_FFF6438C(&DAT_000118bf,&local_40,*(undefined4 *)(DAT_00001920 * 8 + 0x7000fa0));
  }
  else {
   iVar9 = -1;
   pcVar7 = &DAT_000118bf;
   pcVar4 = param_3;
   while (iVar9 != 0) {
    cVar2 = *pcVar4;
    cVar1 = *pcVar7;
    pcVar4 = pcVar4 + 1;
    pcVar7 = pcVar7 + 1;
    iVar9 = iVar9 + -1;
    bVar11 = cVar2 == cVar1;
    if ((cVar2 != cVar1) || (cVar2 == '\0')) break;
   }
   if (!bVar11) {
    iVar9 = -1;
    pcVar7 = &DAT_000118d5;
    pcVar4 = param_3;
    while (iVar9 != 0) {
     cVar2 = *pcVar4;
     cVar1 = *pcVar7;
     pcVar4 = pcVar4 + 1;
     pcVar7 = pcVar7 + 1;
     iVar9 = iVar9 + -1;
     bVar11 = cVar2 == cVar1;
     if ((cVar2 != cVar1) || (cVar2 == '\0')) break;
    }
    if (!bVar11) goto LAB_fff62d6c;
   }
   pcVar4 = &DAT_00011854;
   iVar9 = -1;
   do {
    if (iVar9 == 0) break;
    cVar2 = *pcVar4;
    pcVar4 = pcVar4 + 1;
    iVar9 = iVar9 + -1;
   } while (cVar2 != '\0');
   local_2c[-2 - iVar9] = 0;
   pcVar4 = &DAT_000118eb;
   iVar9 = -1;
   do {
    if (iVar9 == 0) break;
    cVar2 = *pcVar4;
    pcVar4 = pcVar4 + 1;
    iVar9 = iVar9 + -1;
   } while (cVar2 != '\0');
   pcVar7 = &DAT_000118d5;
   pcVar4 = pcVar4 + -1;
   do {
    if (iVar9 == 0) break;
    cVar2 = *pcVar7;
    pcVar7 = pcVar7 + 1;
    *pcVar4 = cVar2;
    pcVar4 = pcVar4 + 1;
    iVar9 = iVar9 + -1;
   } while (cVar2 != '\0');
   iVar9 = sub_FFF6438C(&DAT_000118d5,&local_40,*(undefined4 *)(DAT_00001920 * 8 + 0x7000fa0));
  }
  if (iVar9 != 0) goto LAB_fff62d84;
  uVar5 = sub_FFF6462B(local_40,&DAT_00001849,0);
  sub_FFF62870(local_40,0);
  iVar9 = extraout_R3_02;
  if ((char)uVar5 != '\0') {
   pcVar4 = &DAT_000118d5;
LAB_fff62d4b:
   sub_FFF628B7(&DAT_000118a9,&DAT_00011822,pcVar4,0x181c,0x18ec);
   local_3c = 1;
   *local_30 = (short)DAT_00001920;
LAB_fff62d90:
   return local_3c & 0xff;
  }
 } while( true );
}

/* @@ 0xFFF62D95 sub_FFF62D95 | 19B | ghidra | callers(1): sub_FFF64B25 */
byte sub_FFF62D95(void)
{
 return DAT_00011a0b | DAT_00011a0c;
}

/* @@ 0xFFF62DA8 sub_FFF62DA8 | 10B | ghidra | callers(1): sub_FFF64B25 */
void sub_FFF62DA8(void)
{
 DAT_00011a0c = 0;
 return;
}

/* @@ 0xFFF62DB2 sub_FFF62DB2 | 384B | ghidra | callers(1): sub_FFF639A5 */
int sub_FFF62DB2(byte *param_1,int param_2,undefined4 param_3,char param_4,undefined4 param_5)
{
 undefined4 uVar1;
 uint uVar2;
 int iVar3;
 undefined2 uVar4;
 uint local_2c;
 undefined4 local_28;
 uint local_24;
 sub_FFF5CDFA(&DAT_000019d0);
 if ((DAT_00011a0d == '\x01') || (DAT_00011a0d == '\x02')) {
  uVar2 = sub_FFF614C6(param_1,0,&DAT_000019d0);
  iVar3 = sub_FFF62817(uVar2,'F');
  if (iVar3 == -6) {
   iVar3 = sub_FFF5E2C9(param_1);
  }
  if (iVar3 != 0) {
   return iVar3;
  }
  uVar2 = sub_FFF61566(param_1,0x401,param_3,&DAT_000019d0);
  if (DAT_00011a0d == '\x02') {
   (&DAT_000017bc)[(uint)DAT_00011c46 * 6] = DAT_000019e0;
  }
 }
 else {
  if (0x4af < DAT_0000180c) {
   return -0xb;
  }
  if (param_4 == '\0') {
   iVar3 = sub_FFF5E2C9(param_1);
   if (iVar3 != 0) {
    return iVar3;
   }
   DAT_000019dc = param_5;
  }
  else {
   if ((int)DAT_00001950 < 0) {
    return -0xb;
   }
   if (&DAT_000f4240 <= DAT_00001950) {
    return -0xb;
   }
   uVar4 = 0;
   uVar1 = sub_FFF651DE((int)&DAT_00001958,'\0');
   DAT_000019d4 = DAT_00001950;
   DAT_000019d0 = param_4;
   DAT_000019d8 = uVar1;
   uVar2 = sub_FFF614C6(param_1,0,&DAT_000019d0);
   iVar3 = sub_FFF62817(uVar2,'F');
   if (iVar3 != 0) {
    return iVar3;
   }
   DAT_00001950 = DAT_00001950 + 1;
   if (param_4 != '\0') {
    uVar4 = 0x2e52;
    sub_FFF1AEBA((byte *)&local_2c,(byte *)(param_2 + 9),6);
    local_2c = local_2c >> 8;
    local_28 = uVar1;
    local_24 = local_2c;
    uVar2 = sub_FFF63147(0x7000fa0,DAT_0000180c,uVar1,local_2c,CONCAT22(0x4b0,uVar4));
    uVar4 = (undefined2)uVar2;
   }
   sub_FFF6522B((int)&DAT_00001958,'\0');
   DAT_0000180c = DAT_0000180c + 1;
   sub_FFF5CDFA(&DAT_000019d0);
   DAT_000019dc = uVar1;
   sub_FFF5EB27(uVar4,DAT_0000180c);
  }
  uVar2 = sub_FFF61566(param_1,0x401,param_3,&DAT_000019d0);
 }
 iVar3 = sub_FFF62817(uVar2,'F');
 return iVar3;
}

/* @@ 0xFFF62F32 sub_FFF62F32 | 16B | ghidra | callers(3): sub_FFF639A5, sub_FFF63AAA, sub_FFF641EA */
undefined4 sub_FFF62F32(undefined4 param_1,undefined4 param_2,undefined4 param_3)
{
 uint uVar1;
 undefined4 uVar2;
 undefined1 auStack_4 [4];
 uVar1 = sub_FFF615DE(param_1,param_2,param_3,auStack_4);
 uVar2 = sub_FFF62817(uVar1,'F');
 return uVar2;
}

/* @@ 0xFFF62F42 sub_FFF62F42 | 25B | ghidra | callers(3): sub_FFF63AAA, sub_FFF6408C, sub_FFF641EA */
undefined4 sub_FFF62F42(undefined4 param_1,undefined4 param_2,undefined4 *param_3)
{
 uint uVar1;
 undefined4 uVar2;
 undefined4 local_8;
 uVar1 = sub_FFF615DE(param_1,param_2,*param_3,&local_8);
 uVar2 = sub_FFF62817(uVar1,'F');
 *param_3 = local_8;
 return uVar2;
}

/* @@ 0xFFF62F5B sub_FFF62F5B | 54B | ghidra | callers(2): sub_FFF63AAA, sub_FFF641EA */
int sub_FFF62F5B(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)
{
 uint uVar1;
 int iVar2;
 undefined1 auStack_14 [4];
 undefined1 auStack_10 [4];
 uVar1 = sub_FFF61606(param_1,param_3,0,auStack_14);
 iVar2 = sub_FFF62817(uVar1,'F');
 if (iVar2 == 0) {
  uVar1 = sub_FFF615DE(param_1,param_2,param_4,auStack_10);
  iVar2 = sub_FFF62817(uVar1,'F');
 }
 return iVar2;
}

/* @@ 0xFFF62F91 sub_FFF62F91 | 13B | ghidra | callers(1): sub_FFF639A5 | strings: RIFF */
undefined4 sub_FFF62F91(undefined1 *param_1)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = &aRiff;
 for (iVar2 = 0xc; iVar2 != 0; iVar2 = iVar2 + -1) {
  *param_1 = *puVar1;
  param_1 = param_1 + 1;
  puVar1 = puVar1 + 1;
 }
 return 0xc;
}

/* @@ 0xFFF62F9E sub_FFF62F9E | 13B | ghidra | callers(1): sub_FFF639A5 */
undefined4 sub_FFF62F9E(char *param_1)
{
 char *pcVar1;
 int iVar2;
 pcVar1 = "data";
 for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
  *param_1 = *pcVar1;
  param_1 = param_1 + 1;
  pcVar1 = pcVar1 + 1;
 }
 return 8;
}

/* @@ 0xFFF62FAB sub_FFF62FAB | 156B | ghidra | callers(1): sub_FFF66F6B */
void sub_FFF62FAB(undefined1 *param_1,char *param_2,char *param_3,uint param_4,undefined4 param_5)
{
 uint uVar1;
 char cVar2;
 undefined1 *puVar3;
 char *pcVar4;
 undefined1 *puVar5;
 int iVar6;
 uint uVar7;
 puVar3 = &DAT_000116ab;
 uVar1 = param_4 & 0xff;
 puVar5 = param_1;
 for (iVar6 = 0xbb; iVar6 != 0; iVar6 = iVar6 + -1) {
  *puVar3 = *puVar5;
  puVar3 = puVar3 + 1;
  puVar5 = puVar5 + 1;
 }
 pcVar4 = &DAT_00011889;
 iVar6 = -1;
 DAT_00001814 = param_1;
 do {
  if (iVar6 == 0) break;
  cVar2 = *param_2;
  param_2 = param_2 + 1;
  *pcVar4 = cVar2;
  pcVar4 = pcVar4 + 1;
  iVar6 = iVar6 + -1;
 } while (cVar2 != '\0');
 if ((uVar1 == 0) || (param_3 == (char *)0x0)) {
  DAT_00011899 = 0;
 }
 else {
  pcVar4 = &DAT_00011899;
  uVar7 = uVar1;
  do {
   if (uVar7 == 0) break;
   cVar2 = *param_3;
   param_3 = param_3 + 1;
   *pcVar4 = cVar2;
   pcVar4 = pcVar4 + 1;
   uVar7 = uVar7 - 1;
  } while (cVar2 != '\0');
  puVar5 = &DAT_00011899 + (uVar1 - uVar7);
  for (; uVar7 != 0; uVar7 = uVar7 - 1) {
   *puVar5 = 0;
   puVar5 = puVar5 + 1;
  }
  (&DAT_00011899)[uVar1] = 0;
 }
 DAT_00011821 = param_5._0_1_;
 if (param_5._0_1_ == '\x04') {
  DAT_00011a0d = 1;
 }
 else if (param_5._0_1_ == '\x06') {
  DAT_00011a0d = 2;
 }
 else {
  DAT_00011a0d = 0;
 }
 DAT_000116a9 = 1;
 sub_FFF00650(8);
 return;
}

/* @@ 0xFFF63047 sub_FFF63047 | 37B | ghidra | callers(1): sub_FFF67337 */
void sub_FFF63047(void)
{
 undefined1 *puVar1;
 undefined1 *puVar2;
 int iVar3;
 puVar1 = &DAT_000116dd;
 puVar2 = (undefined1 *)(DAT_00001814 + 0x32);
 for (iVar3 = 0x87; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = puVar2 + 1;
 }
 DAT_000116a9 = 2;
 sub_FFF00650(8);
 return;
}

/* @@ 0xFFF6306C sub_FFF6306C | 31B | ghidra | callers(1): sub_FFF670A6 */
void sub_FFF6306C(undefined4 param_1,undefined4 param_2,undefined4 param_3)
{
 DAT_000116a9 = 4;
 DAT_00001924 = param_1;
 DAT_00001928 = param_2;
 sub_FFF00650(8);
 return;
}

/* @@ 0xFFF6308B sub_FFF6308B | 42B | ghidra | callers(0):  */
void sub_FFF6308B(undefined1 *param_1)
{
 undefined1 *puVar1;
 undefined1 *puVar2;
 int iVar3;
 puVar1 = &DAT_00011766;
 puVar2 = param_1;
 for (iVar3 = 0xbb; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = puVar2 + 1;
 }
 DAT_000116a9 = 3;
 DAT_00001818 = param_1;
 sub_FFF00650(8);
 return;
}

/* @@ 0xFFF630B5 sub_FFF630B5 | 15B | ghidra | callers(0):  */
void sub_FFF630B5(undefined4 param_1,undefined4 param_2,undefined4 param_3)
{
 DAT_000116a9 = 5;
 sub_FFF00650(8);
 return;
}

/* @@ 0xFFF630C4 sub_FFF630C4 | 9B | ghidra | callers(0):  */
undefined4 sub_FFF630C4(void)
{
 return DAT_00001930;
}

/* @@ 0xFFF630CD sub_FFF630CD | 40B | ghidra | callers(1): sub_FFF665E6 */
void sub_FFF630CD(undefined1 param_1,undefined4 param_2)
{
 DAT_000116a9 = 6;
 DAT_000116a8 = 0;
 DAT_0000192c = param_2;
 DAT_00011888 = param_1;
 sub_FFF00650(8);
 return;
}

/* @@ 0xFFF630F5 sub_FFF630F5 | 52B | ghidra | callers(1): sub_FFF6760A */
void sub_FFF630F5(undefined1 param_1,undefined1 *param_2)
{
 undefined1 *puVar1;
 int iVar2;
 DAT_000116a9 = 7;
 DAT_00011a0d = 2;
 puVar1 = &DAT_00011a0f;
 DAT_00011a0e = param_1;
 for (iVar2 = 0x10; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = *param_2;
  puVar1 = puVar1 + 1;
  param_2 = param_2 + 1;
 }
 DAT_00011a1f = 0;
 sub_FFF00650(8);
 return;
}

/* @@ 0xFFF63129 sub_FFF63129 | 9B | ghidra | callers(17): sub_FFF1FD72, sub_FFF29139, sub_FFF661CF, sub_FFF665E6, sub_FFF66F6B */
int sub_FFF63129(void)
{
 return (int)DAT_000116a9;
}

/* @@ 0xFFF63132 sub_FFF63132 | 21B | ghidra | callers(0):  */
void sub_FFF63132(void)
{
 if (DAT_000116a9 == '\x06') {
  DAT_000116a8 = 1;
 }
 return;
}

/* @@ 0xFFF63147 sub_FFF63147 | 137B | ghidra | callers(2): sub_FFF5E2CC, sub_FFF62DB2 */
uint sub_FFF63147(int param_1,int param_2,undefined4 param_3,uint param_4,uint param_5)
{
 uint uVar1;
 undefined4 *puVar2;
 undefined4 *puVar3;
 uint uVar4;
 uint uVar5;
 undefined4 *puVar6;
 int iVar7;
 uVar5 = 0;
 if (param_2 != 0) {
  iVar7 = param_2 + -1;
  while( true ) {
   uVar5 = (uint)(short)uVar5;
   iVar7 = (int)(short)iVar7;
   if (iVar7 < (int)uVar5) break;
   uVar4 = (uint)(short)((int)(uVar5 + iVar7) / 2);
   uVar1 = *(uint *)(uVar4 * 8 + param_1 + 4);
   if (uVar1 == param_4) {
    uVar5 = uVar4;
    break;
   }
   if (uVar1 < param_4) {
    uVar5 = uVar4 + 1;
   }
   else {
    iVar7 = uVar4 - 1;
   }
  }
 }
 iVar7 = (int)(short)uVar5;
 uVar4 = param_2 - uVar5 & 0xffff;
 if ((int)((param_5 >> 0x10) - iVar7) <= (int)uVar4) {
  uVar4 = ((param_5 >> 0x10) - iVar7) - 1;
 }
 puVar6 = (undefined4 *)(iVar7 * 8 + param_1);
 puVar2 = puVar6 + 2;
 uVar4 = uVar4 & 0xffff;
 iVar7 = uVar4 * 8;
 if ((int)puVar6 < (int)puVar2) {
  puVar2 = puVar2 + uVar4 * 2;
  puVar3 = puVar6 + uVar4 * 2;
  while( true ) {
   puVar3 = (undefined4 *)((int)puVar3 + -1);
   puVar2 = (undefined4 *)((int)puVar2 + -1);
   if (iVar7 == 0) break;
   *(undefined1 *)puVar2 = *(undefined1 *)puVar3;
   iVar7 = iVar7 + -1;
  }
 }
 else {
  puVar3 = puVar6;
  for (; iVar7 != 0; iVar7 = iVar7 + -1) {
   *(undefined1 *)puVar2 = *(undefined1 *)puVar3;
   puVar2 = (undefined4 *)((int)puVar2 + 1);
   puVar3 = (undefined4 *)((int)puVar3 + 1);
  }
 }
 *puVar6 = param_3;
 puVar6[1] = param_4;
 return uVar5 & 0xffff;
}

/* @@ 0xFFF631D0 sub_FFF631D0 | 234B | ghidra | callers(1): sub_FFF6386A */
void sub_FFF631D0(uint param_1,char *param_2,uint *param_3,undefined1 *param_4)
{
 uint uVar1;
 int iVar2;
 uint uVar3;
 int iVar4;
 int iVar5;
 byte abStack_20 [8];
 uVar1 = param_1 & 0xff;
 *param_3 = 0;
 iVar5 = 0;
 iVar4 = 0;
 if (DAT_0000192c == 0) {
  sub_FFF665AA(abStack_20);
  sub_FFF64E63(param_4,abStack_20,*(&PTR_DAT_fff87820)[uVar1 * 0x11]);
  sub_FFF1AEBA((byte *)param_3,param_4 + 3,6);
 }
 else {
  *param_3 = DAT_0000192c;
 }
 iVar2 = *(int *)(&PTR_DAT_fff87830)[uVar1 * 0x11];
 if ((iVar2 < 0) || (*(int *)(&PTR_DAT_fff8782c)[uVar1 * 0x11] < 0)) {
  *param_2 = '\x01';
  return;
 }
 if (iVar2 < 1) {
  return;
 }
 iVar2 = iVar2 + -1;
 do {
  iVar5 = (int)(short)iVar5;
  iVar2 = (int)(short)iVar2;
  if (iVar2 < iVar5) {
LAB_fff63273:
   if (*param_2 == '\0') {
    *(&PTR_DAT_fff87820)[uVar1 * 0x11] = 0;
    return;
   }
   while ((iVar4 = (int)(short)iVar4, iVar4 < *(int *)(&PTR_DAT_fff87830)[uVar1 * 0x11] &&
      ((*(uint *)(iVar4 * 8 + (&DAT_fff87850)[uVar1 * 0x11] + 4) & 0xffffff00) == *param_3)))
   {
    iVar4 = iVar4 + 1;
   }
   *(&PTR_DAT_fff87820)[uVar1 * 0x11] =
     (char)*(undefined4 *)((&DAT_fff87850)[uVar1 * 0x11] + (iVar4 + -1) * 8 + 4);
   return;
  }
  iVar4 = (int)(short)((iVar5 + iVar2) / 2);
  uVar3 = *(uint *)(iVar4 * 8 + (&DAT_fff87850)[uVar1 * 0x11] + 4) & 0xffffff00;
  if (uVar3 == *param_3) {
   *param_2 = '\x01';
   goto LAB_fff63273;
  }
  if (uVar3 < *param_3) {
   iVar5 = iVar4 + 1;
  }
  else {
   iVar2 = iVar4 + -1;
  }
 } while( true );
}

/* @@ 0xFFF632BA sub_FFF632BA | 95B | ghidra | callers(1): sub_FFF6386A | strings: C:\IC-7100\Voice */
int sub_FFF632BA(uint param_1,uint *param_2,undefined4 param_3)
{
 uint uVar1;
 int iVar2;
 sub_FFF5CDFA(&DAT_000019d0);
 uVar1 = sub_FFF613DD("C:\\IC-7100\\Voice",param_3,&DAT_000019d0);
 *param_2 = uVar1;
 iVar2 = sub_FFF62817(uVar1,'D');
 if (iVar2 == -5) {
  uVar1 = param_1 & 0xff;
  *(undefined4 *)(&PTR_DAT_fff87830)[uVar1 * 0x11] = 0;
  *(undefined4 *)(&PTR_DAT_fff8782c)[uVar1 * 0x11] = 0;
  *(undefined4 *)(&PTR_DAT_fff87824)[uVar1 * 0x11] = 0xffffffff;
  return 0xfffffffb;
 }
 if (iVar2 != 0) {
  DAT_00011a27 = 1;
 }
 return iVar2;
}

/* @@ 0xFFF63319 sub_FFF63319 | 173B | ghidra | callers(1): sub_FFF6386A */
int sub_FFF63319(uint param_1,uint *param_2,undefined4 *param_3)
{
 uint uVar1;
 char *pcVar2;
 uint uVar3;
 int iVar4;
 undefined2 in_stack_ffffffe2;
 pcVar2 = sub_FFF6BF73();
 uVar1 = param_1 & 0xff;
 sub_FFF5DCD5(pcVar2);
 uVar3 = sub_FFF6142D(*param_3,(&PTR_DAT_fff87830)[uVar1 * 0x11],&DAT_00001948,&DAT_0000194c,
           CONCAT22(0x101,in_stack_ffffffe2),(&PTR_DAT_fff8783c)[uVar1 * 0x11],
           (&PTR_DAT_fff87844)[uVar1 * 0x11],0);
 *param_2 = uVar3;
 iVar4 = sub_FFF62817(uVar3,'D');
 uVar3 = sub_FFF61405(*param_3);
 *param_2 = uVar3;
 sub_FFF62817(uVar3,'D');
 if (DAT_000116a8 != '\x01') {
  if (iVar4 == 0) {
   sub_FFF5E9FB((&DAT_fff87850)[uVar1 * 0x11],*(int *)(&PTR_DAT_fff87830)[uVar1 * 0x11]);
   sub_FFF5DCFF(DAT_0000194c,DAT_00001948);
   sub_FFF5EB11(*(undefined4 *)(&PTR_DAT_fff87830)[uVar1 * 0x11]);
   *(&PTR_DAT_fff87848)[uVar1 * 0x11] = 0;
  }
  else {
   DAT_00011a27 = 1;
  }
 }
 return iVar4;
}

/* @@ 0xFFF633C6 sub_FFF633C6 | 99B | ghidra | callers(1): sub_FFF6386A | strings: C:\IC-7100\Voice */
void sub_FFF633C6(uint param_1,int *param_2,char *param_3,char *param_4)
{
 uint uVar1;
 byte bVar2;
 char cVar3;
 char *pcVar4;
 char *pcVar5;
 int iVar6;
 byte local_14;
 undefined1 local_13;
 undefined1 local_12;
 uVar1 = param_1 & 0xff;
 iVar6 = *param_2;
 bVar2 = *(&PTR_DAT_fff87820)[uVar1 * 0x11];
 *param_2 = iVar6 + (uint)bVar2;
 local_14 = (byte)(iVar6 + (uint)bVar2 >> 0x18);
 local_13 = (undefined1)((uint)*param_2 >> 0x10);
 local_12 = (undefined1)((uint)*param_2 >> 8);
 sub_FFF64E63(param_4,&local_14,*(&PTR_DAT_fff87820)[uVar1 * 0x11]);
 pcVar5 = "C:\\IC-7100\\Voice";
 iVar6 = 0x11;
 pcVar4 = param_3;
 do {
  if (iVar6 == 0) break;
  cVar3 = *pcVar5;
  pcVar5 = pcVar5 + 1;
  *pcVar4 = cVar3;
  pcVar4 = pcVar4 + 1;
  iVar6 = iVar6 + -1;
 } while (cVar3 != '\0');
 iVar6 = -1;
 do {
  if (iVar6 == 0) break;
  cVar3 = *param_3;
  param_3 = param_3 + 1;
  iVar6 = iVar6 + -1;
 } while (cVar3 != '\0');
 pcVar4 = param_3 + -1;
 do {
  if (iVar6 == 0) break;
  cVar3 = *param_4;
  param_4 = param_4 + 1;
  *pcVar4 = cVar3;
  pcVar4 = pcVar4 + 1;
  iVar6 = iVar6 + -1;
 } while (cVar3 != '\0');
 *(int *)(&PTR_DAT_fff87824)[uVar1 * 0x11] = *param_2;
 *(undefined4 *)(&PTR_DAT_fff87834)[uVar1 * 0x11] = 0;
 return;
}

/* @@ 0xFFF63429 sub_FFF63429 | 136B | ghidra | callers(1): sub_FFF6386A */
int sub_FFF63429(uint param_1,undefined4 param_2,uint *param_3,undefined4 param_4)
{
 uint uVar1;
 uint uVar2;
 int iVar3;
 uVar1 = param_1 & 0xff;
 sub_FFF5CDFA(&DAT_000019d0);
 uVar2 = sub_FFF613DD(param_2,param_4,&DAT_000019d0);
 *param_3 = uVar2;
 iVar3 = sub_FFF62817(uVar2,'D');
 if (iVar3 == -5) {
  *(undefined4 *)(&PTR_DAT_fff8782c)[uVar1 * 0x11] = 0;
  *(&PTR_DAT_fff87828)[uVar1 * 0x11] = 0;
  *(&PTR_DAT_fff87820)[uVar1 * 0x11] = 0;
  *(undefined4 *)(&PTR_DAT_fff87838)[uVar1 * 0x11] = 1;
  *(&PTR_DAT_fff8784c)[uVar1 * 0x11] = 0;
 }
 else if (iVar3 == 0) {
  *(undefined4 *)(&PTR_DAT_fff87834)[uVar1 * 0x11] = DAT_000019e0;
  *(&PTR_DAT_fff87828)[uVar1 * 0x11] = 1;
 }
 else {
  DAT_00011a27 = 1;
 }
 return iVar3;
}

/* @@ 0xFFF634B1 sub_FFF634B1 | 168B | ghidra | callers(1): sub_FFF6386A */
int sub_FFF634B1(uint param_1,uint *param_2,undefined4 *param_3,undefined4 *param_4,char *param_5)
{
 uint uVar1;
 char cVar2;
 char *pcVar3;
 uint uVar4;
 int iVar5;
 int iVar6;
 undefined2 in_stack_ffffffde;
 pcVar3 = sub_FFF6BF7A();
 uVar1 = param_1 & 0xff;
 sub_FFF5DCAB(pcVar3);
 uVar4 = sub_FFF6142D(*param_3,&DAT_00001944,(&PTR_DAT_fff8782c)[uVar1 * 0x11],&DAT_0000194c,
           CONCAT22(0x102,in_stack_ffffffde),(&PTR_DAT_fff87838)[uVar1 * 0x11],
           (&PTR_DAT_fff87840)[uVar1 * 0x11],*param_4);
 *param_2 = uVar4;
 iVar5 = sub_FFF62817(uVar4,'D');
 uVar4 = sub_FFF61405(*param_3);
 *param_2 = uVar4;
 sub_FFF62817(uVar4,'D');
 if (DAT_000116a8 != '\x01') {
  if (iVar5 == 0) {
   sub_FFF5DCFF(DAT_0000194c,*(undefined4 *)(&PTR_DAT_fff8782c)[uVar1 * 0x11]);
   sub_FFF5E9FB((&DAT_fff87854)[uVar1 * 0x11],*(int *)(&PTR_DAT_fff8782c)[uVar1 * 0x11]);
   pcVar3 = (&PTR_DAT_fff8784c)[uVar1 * 0x11];
   iVar6 = -1;
   do {
    if (iVar6 == 0) {
     return 0;
    }
    cVar2 = *param_5;
    param_5 = param_5 + 1;
    *pcVar3 = cVar2;
    pcVar3 = pcVar3 + 1;
    iVar6 = iVar6 + -1;
   } while (cVar2 != '\0');
  }
  else {
   DAT_00011a27 = 1;
  }
 }
 return iVar5;
}

/* @@ 0xFFF63559 sub_FFF63559 | 37B | ghidra | callers(1): sub_FFF6386A */
void sub_FFF63559(byte param_1)
{
 uint uVar1;
 uVar1 = (uint)param_1;
 *(undefined4 *)(&PTR_DAT_fff8782c)[uVar1 * 0x11] = 0;
 *(&PTR_DAT_fff87828)[uVar1 * 0x11] = 0;
 *(&PTR_DAT_fff87820)[uVar1 * 0x11] = 0;
 *(undefined4 *)(&PTR_DAT_fff87838)[uVar1 * 0x11] = 1;
 *(&PTR_DAT_fff8784c)[uVar1 * 0x11] = 0;
 return;
}

/* @@ 0xFFF6357E sub_FFF6357E | 355B | ghidra | callers(1): sub_FFF6386A | strings: C:\IC-7100\RxLog; C:\IC-7100\QsoLog; C:\IC-7100\Decode\Rtty */
int sub_FFF6357E(char param_1)
{
 char cVar1;
 char *pcVar2;
 uint uVar3;
 undefined4 *puVar4;
 undefined *puVar5;
 char *pcVar6;
 int iVar7;
 int iVar8;
 undefined2 in_stack_ffffff9a;
 uint uVar9;
 undefined2 uVar10;
 char acStack_58 [64];
 undefined4 local_18;
 iVar8 = 0;
 if (param_1 == '\0') {
  sub_FFF6D88B();
  pcVar2 = acStack_58;
  pcVar6 = "C:\\IC-7100\\RxLog";
  iVar7 = 0x11;
  do {
   if (iVar7 == 0) break;
   cVar1 = *pcVar6;
   pcVar6 = pcVar6 + 1;
   *pcVar2 = cVar1;
   pcVar2 = pcVar2 + 1;
   iVar7 = iVar7 + -1;
  } while (cVar1 != '\0');
 }
 else if (param_1 == '\x01') {
  sub_FFF6EBFA();
  pcVar2 = acStack_58;
  pcVar6 = "C:\\IC-7100\\QsoLog";
  iVar7 = 0x12;
  do {
   if (iVar7 == 0) break;
   cVar1 = *pcVar6;
   pcVar6 = pcVar6 + 1;
   *pcVar2 = cVar1;
   pcVar2 = pcVar2 + 1;
   iVar7 = iVar7 + -1;
  } while (cVar1 != '\0');
 }
 else {
  sub_FFF6FE16();
  pcVar2 = acStack_58;
  pcVar6 = "C:\\IC-7100\\Decode\\Rtty";
  iVar7 = 0x17;
  do {
   if (iVar7 == 0) break;
   cVar1 = *pcVar6;
   pcVar6 = pcVar6 + 1;
   *pcVar2 = cVar1;
   pcVar2 = pcVar2 + 1;
   iVar7 = iVar7 + -1;
  } while (cVar1 != '\0');
 }
 if (DAT_0000dae6 == '\0') {
  sub_FFF5CDFA(&DAT_000019d0);
  uVar3 = sub_FFF613DD(acStack_58,&local_18,&DAT_000019d0);
  iVar8 = sub_FFF62817(uVar3,'D');
  if (iVar8 == -5) {
   iVar8 = 0;
  }
  else {
   if (iVar8 == 0) {
    if (param_1 == '\0') {
     puVar4 = sub_FFF6D896();
     puVar5 = sub_FFF6D89D();
     uVar3 = CONCAT22(0x602,in_stack_ffffff9a);
    }
    else if (param_1 == '\x01') {
     puVar4 = sub_FFF6EC05();
     puVar5 = sub_FFF6EC0C();
     uVar3 = CONCAT22(0x502,in_stack_ffffff9a);
    }
    else {
     puVar4 = sub_FFF6FE2A();
     puVar5 = sub_FFF6FE38();
     uVar9 = CONCAT22(0x802,in_stack_ffffff9a);
     uVar3 = sub_FFF6142D(local_18,&DAT_00001944,&DAT_00001948,&DAT_0000194c,uVar9,puVar4,
               puVar5,0);
     uVar10 = (undefined2)uVar9;
     sub_FFF62817(uVar3,'D');
     puVar4 = sub_FFF6FE31();
     puVar5 = sub_FFF6FE38();
     uVar3 = CONCAT22(0x702,uVar10);
    }
    uVar3 = sub_FFF6142D(local_18,&DAT_00001944,&DAT_00001948,&DAT_0000194c,uVar3,puVar4,puVar5,
              0);
    iVar8 = sub_FFF62817(uVar3,'D');
    uVar3 = sub_FFF61405(local_18);
    sub_FFF62817(uVar3,'D');
    if (iVar8 == 0) {
     if (param_1 == '\0') {
      sub_FFF6D8F9();
      return 0;
     }
     if (param_1 == '\x01') {
      sub_FFF6EC68();
      return 0;
     }
     sub_FFF6FECE();
     return 0;
    }
   }
   DAT_00011a27 = 1;
  }
 }
 return iVar8;
}

/* @@ 0xFFF636E1 sub_FFF636E1 | 393B | ghidra | callers(1): sub_FFF6386A | strings: IC-7100 Voice TX Data; C:\IC-7100\VoiceTx\voicetx1.wav; INFO; INAM */
int sub_FFF636E1(uint *param_1,undefined4 *param_2)
{
 char *pcVar1;
 uint uVar2;
 bool bVar5;
 uint uVar3;
 uint uVar4;
 int iVar6;
 int iVar7;
 undefined1 *puVar8;
 int iVar9;
 int iVar10;
 char *pcVar11;
 int local_a4;
 uint local_a0;
 undefined1 auStack_9c [4];
 char acStack_98 [4];
 char acStack_94 [96];
 undefined1 *local_34;
 undefined *local_30;
 int *local_2c;
 char *local_28;
 undefined1 *local_24;
 local_2c = &local_a4;
 local_34 = &DAT_000019d0;
 local_24 = &DAT_000019d0;
 iVar9 = 0;
 local_30 = &DAT_00001849;
 local_28 = "IC-7100 Voice TX Data";
 iVar10 = 4;
 do {
  iVar7 = iVar9 * 0x18;
  puVar8 = &DAT_000017a8 + iVar7;
  pcVar11 = &DAT_000017a9 + iVar7;
  pcVar1 = pcVar11;
  for (iVar6 = 0x10; iVar6 != 0; iVar6 = iVar6 + -1) {
   *pcVar1 = ' ';
   pcVar1 = pcVar1 + 1;
  }
  (&DAT_000017b9)[iVar7] = 0;
  (&DAT_000017ba)[iVar7] = 0;
  sub_FFF5CDFA(local_24);
  uVar2 = sub_FFF61566("C:\\IC-7100\\VoiceTx\\voicetx1.wav" + iVar9 * 0x20,0,param_2,local_34);
  *param_1 = uVar2;
  iVar6 = sub_FFF5CF5E(uVar2,'F');
  if (iVar6 == 0) {
   bVar5 = sub_FFF61C7D(*param_2);
   if (bVar5) {
    uVar2 = sub_FFF6462B(*param_2,local_30,0);
   }
   else {
    uVar2 = 0;
   }
   if (uVar2 == 0) {
    *puVar8 = 3;
   }
   else {
    (&DAT_000017bc)[iVar9 * 6] = DAT_000019e0;
    bVar5 = sub_FFF64684(*param_2,local_2c,0);
    if (bVar5) {
     uVar2 = local_a0 / 16000;
     if (0x5a < uVar2) {
      uVar2 = 0x5a;
     }
     (&DAT_000017ba)[iVar7] = (char)uVar2;
    }
    bVar5 = sub_FFF6276A(local_2c,'\x02',*param_2,0);
    if (bVar5) {
     if (0x68 < local_a0 + 4) {
      local_a0 = 0x68;
     }
     sub_FFF643E3(*param_2,auStack_9c,local_a4,local_a0);
     uVar2 = sub_FFF6266F(auStack_9c);
     if ((3 < uVar2) && (iVar6 = sub_FFF7B5FB(acStack_98,"INFO",4), iVar6 == 0)) {
      uVar2 = uVar2 - 4;
      pcVar1 = acStack_94;
LAB_fff63844:
      if (7 < uVar2) {
       iVar6 = sub_FFF7B5FB(pcVar1,"INAM",4);
       if (iVar6 == 0) {
        iVar6 = sub_FFF6266F(pcVar1 + 4);
        if ((0x25 < (iVar6 + 1U & 0xfffffffe)) &&
         (iVar6 = sub_FFF7B5FB(pcVar1 + 8,local_28,0x15), iVar6 == 0)) {
         pcVar1 = pcVar1 + 0x1e;
         for (iVar6 = 0x10; iVar6 != 0; iVar6 = iVar6 + -1) {
          *pcVar11 = *pcVar1;
          pcVar11 = pcVar11 + 1;
          pcVar1 = pcVar1 + 1;
         }
         *puVar8 = 1;
         goto LAB_fff6384b;
        }
       }
       else {
        iVar6 = sub_FFF6266F(pcVar1 + 4);
        uVar3 = iVar6 + 1U >> 1;
        uVar4 = uVar3 * 2;
        if (uVar4 <= uVar2 - 8) break;
       }
      }
     }
    }
    *puVar8 = 2;
   }
LAB_fff6384b:
   uVar2 = sub_FFF6158E(*param_2,0);
   *param_1 = uVar2;
   iVar6 = sub_FFF5CF5E(uVar2,'F');
  }
  else {
   *puVar8 = 0;
  }
  iVar9 = iVar9 + 1;
  iVar10 = iVar10 + -1;
  if (iVar10 == 0) {
   return iVar6;
  }
 } while( true );
 uVar2 = (uVar2 - 8) + uVar3 * -2;
 pcVar1 = pcVar1 + uVar4 + 8;
 goto LAB_fff63844;
}

/* @@ 0xFFF6386A sub_FFF6386A | 315B | ghidra | callers(1): sub_FFF63D4F */
int sub_FFF6386A(void)
{
 char cVar1;
 int iVar2;
 uint uStack_78;
 char acStack_74 [20];
 char local_60 [4];
 uint uStack_5c;
 undefined4 uStack_58;
 char acStack_54 [64];
 iVar2 = 0;
 local_60[0] = '\0';
 if ((((DAT_00011888 == '\x04') || (DAT_00011888 == '\a')) || (DAT_00011888 == '\b')) ||
  (DAT_00011888 == '\t')) goto LAB_fff63958;
 sub_FFF631D0(0,local_60,&uStack_78,acStack_74);
 if ((DAT_00011888 == '\x02') || (local_60[0] == '\0')) {
LAB_fff638e1:
  if ((DAT_0000dae6 != '\0') && (cVar1 = sub_FFF65F84(), cVar1 == '\0')) goto LAB_fff63958;
  if (DAT_000116a8 != '\x01') {
   sub_FFF633C6(0,(int *)&uStack_78,acStack_54,acStack_74);
   if (local_60[0] == '\0') {
    sub_FFF63559(0);
    goto LAB_fff63958;
   }
   iVar2 = sub_FFF63429(0,acStack_54,&uStack_5c,&uStack_58);
   if ((iVar2 != -5) &&
    ((iVar2 != 0 ||
     (iVar2 = sub_FFF634B1(0,&uStack_5c,&uStack_58,&uStack_78,acStack_74),
     DAT_000116a8 != '\x01')))) goto LAB_fff63958;
  }
 }
 else {
  iVar2 = sub_FFF632BA(0,&uStack_5c,&uStack_58);
  if (iVar2 != -5) {
   if (iVar2 != 0) goto LAB_fff63958;
   iVar2 = sub_FFF63319(0,&uStack_5c,&uStack_58);
   if (DAT_000116a8 != '\x01') {
    if (iVar2 != 0) goto LAB_fff63958;
    goto LAB_fff638e1;
   }
  }
 }
 iVar2 = 0;
LAB_fff63958:
 local_60[0] = '\0';
 if ((DAT_00011888 == '\x03') || (DAT_00011888 == '\a')) {
  sub_FFF6357E('\0');
 }
 if ((DAT_00011888 == '\x03') || (DAT_00011888 == '\b')) {
  sub_FFF6357E('\x01');
 }
 if ((DAT_00011888 == '\x03') || (DAT_00011888 == '\t')) {
  sub_FFF6357E('\x02');
 }
 if (DAT_00011888 == '\x03') {
  iVar2 = sub_FFF636E1(&uStack_5c,&uStack_58);
  sub_FFF68BD5();
 }
 DAT_00011a26 = 0;
 return iVar2;
}

/* @@ 0xFFF639A5 sub_FFF639A5 | 261B | ghidra | callers(2): sub_FFF63E27, sub_FFF64029 */
int sub_FFF639A5(undefined4 *param_1,int *param_2)
{
 int iVar1;
 uint uVar2;
 undefined *puVar3;
 int iVar4;
 int iVar5;
 char cVar6;
 undefined4 uVar7;
 undefined1 *local_110;
 uint local_10c;
 char acStack_108 [240];
 local_110 = &DAT_000116ab;
 do {
  puVar3 = sub_FFF77F19((int *)&local_110,&DAT_000118bf,0x14);
 } while (puVar3 != (undefined *)0x1);
 if ((DAT_00011a0d == '\0') || (DAT_00011a0d == '\x03')) {
  sub_FFF1AEBA((byte *)&local_10c,&DAT_000118c8,6);
  local_10c = local_10c >> 8;
  iVar4 = 0;
  iVar5 = DAT_0000180c + -1;
  while( true ) {
   iVar4 = (int)(short)iVar4;
   iVar5 = (int)(short)iVar5;
   if (iVar5 < iVar4) break;
   iVar1 = (int)(short)((iVar4 + iVar5) / 2);
   uVar2 = *(uint *)(iVar1 * 8 + 0x7000fa4);
   if (uVar2 == local_10c) {
    uVar7 = *(undefined4 *)(iVar1 * 8 + 0x7000fa0);
    cVar6 = '\0';
    goto LAB_fff63a42;
   }
   if (uVar2 < local_10c) {
    iVar4 = iVar1 + 1;
   }
   else {
    iVar5 = iVar1 + -1;
   }
  }
 }
 uVar7 = 0;
 cVar6 = '\x01';
LAB_fff63a42:
 local_110 = &DAT_000116ab;
 iVar4 = sub_FFF62DB2(&DAT_000116ab,0x118bf,param_1,cVar6,uVar7);
 if (iVar4 == 0) {
  iVar4 = sub_FFF62F91(acStack_108);
  *param_2 = iVar4;
  iVar5 = sub_FFF61E2D(acStack_108 + iVar4);
  iVar4 = *param_2;
  *param_2 = iVar4 + iVar5;
  iVar5 = sub_FFF62F9E(acStack_108 + iVar4 + iVar5);
  iVar4 = *param_2;
  *param_2 = iVar4 + iVar5;
  iVar4 = sub_FFF62F32(*param_1,acStack_108,iVar4 + iVar5);
  DAT_00001984 = 0;
  if ((DAT_00011a0d == '\x02') && (iVar4 == 0)) {
   (&DAT_000017a8)[(uint)DAT_00011c46 * 0x18] = 1;
  }
 }
 return iVar4;
}

/* @@ 0xFFF63AAA sub_FFF63AAA | 291B | ghidra | callers(2): sub_FFF63FA0, sub_FFF64029 */
int sub_FFF63AAA(undefined4 param_1,int *param_2,uint *param_3)
{
 uint uVar1;
 int iVar2;
 char local_10c;
 undefined1 local_10b;
 undefined1 local_10a;
 undefined1 local_109;
 uint local_1c;
 int local_18;
 if (DAT_00011a0d == '\x02') {
  uVar1 = sub_FFF62578(&local_10c,&DAT_000017a9 + (uint)DAT_00011c46 * 0x18);
 }
 else {
  uVar1 = sub_FFF622F0(&local_10c,&DAT_000116dd);
 }
 local_1c = uVar1;
 iVar2 = sub_FFF62F42(param_1,&local_10c,&local_1c);
 if (iVar2 != 0) goto LAB_fff63b88;
 if (uVar1 != local_1c) {
  *param_2 = *param_2 - (uVar1 - local_1c);
  *param_3 = *param_3 - (uVar1 - local_1c);
  iVar2 = sub_FFF643D1(param_1,*param_2);
  if (iVar2 != 0) goto LAB_fff63b88;
  *(undefined1 *)(DAT_00001814 + 0xb9) = 2;
  local_1c = uVar1;
  iVar2 = sub_FFF62F32(param_1,&local_10c,uVar1);
  if (iVar2 != 0) goto LAB_fff63b88;
 }
 iVar2 = *param_2 + local_1c + -8;
 *param_2 = iVar2;
 local_10c = (char)iVar2;
 local_10b = (undefined1)((uint)*param_2 >> 8);
 local_10a = (undefined1)((uint)*param_2 >> 0x10);
 local_109 = (undefined1)((uint)*param_2 >> 0x18);
 iVar2 = sub_FFF62F5B(param_1,&local_10c,4,4);
 if (iVar2 == 0) {
  local_10c = (char)*param_3;
  local_10b = (undefined1)(*param_3 >> 8);
  local_10a = (undefined1)(*param_3 >> 0x10);
  local_109 = (undefined1)(*param_3 >> 0x18);
  sub_FFF62F5B(param_1,&local_10c,0x28,4);
 }
LAB_fff63b88:
 iVar2 = sub_FFF62870(param_1,&local_18);
 if ((DAT_00011a0d == '\0') || (DAT_00011a0d == '\x03')) {
  sub_FFF5EB1A(local_18);
 }
 if ((DAT_00011a0d == '\x02') && (iVar2 == 0)) {
  (&DAT_000017ba)[(uint)DAT_00011c46 * 0x18] = (char)(*param_3 / 16000);
 }
 return iVar2;
}

/* @@ 0xFFF63BCD sub_FFF63BCD | 297B | ghidra | callers(1): sub_FFF647EA | strings: C:\IC-7100\VoiceTx */
int sub_FFF63BCD(undefined4 *param_1,uint param_2,char param_3,char *param_4)
{
 char cVar1;
 char cVar2;
 int *piVar3;
 undefined *puVar4;
 undefined1 *puVar5;
 uint uVar6;
 char *pcVar7;
 char *pcVar8;
 undefined1 *puVar9;
 int iVar10;
 int iVar11;
 undefined4 uVar12;
 uint uVar13;
 bool bVar14;
 int local_24;
 uint local_20;
 undefined1 *local_1c;
 piVar3 = &local_24;
 uVar13 = 0;
 for (iVar10 = 8; iVar10 != 0; iVar10 = iVar10 + -1) {
  *(undefined1 *)piVar3 = 0;
  piVar3 = (int *)((int)piVar3 + 1);
 }
 bVar14 = param_3 == '\0';
 if (bVar14) {
  local_1c = &DAT_00011822;
  do {
   puVar4 = sub_FFF77F19((int *)&local_1c,&DAT_000118bf,0x14);
  } while (puVar4 != (undefined *)0x1);
  puVar5 = &DAT_000118bf;
  uVar12 = *(undefined4 *)(DAT_00001920 * 8 + 0x7000fa0);
 }
 else {
  pcVar7 = &DAT_00011822;
  pcVar8 = "C:\\IC-7100\\VoiceTx";
  iVar10 = 0x12;
  uVar12 = 0;
  while (iVar10 != 0) {
   cVar1 = *pcVar7;
   cVar2 = *pcVar8;
   pcVar7 = pcVar7 + 1;
   pcVar8 = pcVar8 + 1;
   iVar10 = iVar10 + -1;
   bVar14 = cVar1 == cVar2;
   if ((cVar1 != cVar2) || (cVar1 == '\0')) break;
  }
  if (bVar14) {
   uVar12 = (&DAT_000017bc)[(uint)DAT_00011c46 * 6];
  }
  puVar5 = &DAT_00011822;
 }
 iVar10 = sub_FFF6438C(puVar5,param_1,uVar12);
 if (iVar10 == 0) {
  uVar13 = sub_FFF6462B(*param_1,&DAT_00001849,0);
  *param_4 = (char)uVar13;
  if (uVar13 == 0) {
   bVar14 = false;
  }
  else {
   bVar14 = sub_FFF64684(*param_1,&local_24,0);
   *param_4 = bVar14;
  }
  if (bVar14 == false) {
   DAT_00001934 = 0;
   DAT_0000184c = 0;
  }
  else {
   if ((0 < (int)param_2) && (param_2 < local_20)) {
    local_20 = param_2;
   }
   DAT_0000184c = local_20;
   DAT_00001934 = local_24 + 4;
  }
  if ((*param_4 != '\0') &&
   ((param_3 != '\0' || (uVar6 = sub_FFF61C24(*param_1,&DAT_00001850,0), uVar6 == 0)))) {
   pcVar8 = "         ";
   pcVar7 = &DAT_00001850;
   for (iVar11 = 0x87; iVar11 != 0; iVar11 = iVar11 + -1) {
    *pcVar7 = *pcVar8;
    pcVar7 = pcVar7 + 1;
    pcVar8 = pcVar8 + 1;
   }
  }
 }
 puVar9 = &DAT_0000181c;
 DAT_00001848 = (undefined1)uVar13;
 puVar5 = DAT_000018dc;
 for (iVar11 = 0xbc; iVar11 != 0; iVar11 = iVar11 + -1) {
  *puVar5 = *puVar9;
  puVar5 = puVar5 + 1;
  puVar9 = puVar9 + 1;
 }
 return iVar10;
}

/* @@ 0xFFF63CF6 sub_FFF63CF6 | 89B | ghidra | callers(2): sub_FFF63D4F, sub_FFF63E27 | strings: sd0a */
int sub_FFF63CF6(void)
{
 char cVar1;
 char cVar2;
 char *pcVar3;
 uint uVar4;
 char *pcVar5;
 undefined1 *puVar6;
 int iVar7;
 int iVar8;
 int iVar9;
 bool bVar10;
 char acStack_94 [8];
 undefined1 auStack_8c [4];
 undefined1 auStack_88 [12];
 char acStack_7c [72];
 uint local_34;
 int local_28;
 pcVar3 = acStack_94;
 puVar6 = &aSd0a_2;
 iVar9 = -4;
 for (iVar7 = 5; iVar7 != 0; iVar7 = iVar7 + -1) {
  *pcVar3 = *puVar6;
  pcVar3 = pcVar3 + 1;
  puVar6 = puVar6 + 1;
 }
 uVar4 = sub_FFF616A6(1,auStack_88,auStack_8c);
 iVar7 = 0;
 if (0 < (int)uVar4) {
  iVar9 = sub_FFF62817(uVar4,'D');
  pcVar3 = acStack_94;
  if (iVar9 == 0) {
   pcVar5 = acStack_7c;
   bVar10 = pcVar5 == (char *)0x0;
   iVar8 = -1;
   while (iVar8 != 0) {
    cVar1 = *pcVar5;
    cVar2 = *pcVar3;
    pcVar5 = pcVar5 + 1;
    pcVar3 = pcVar3 + 1;
    iVar8 = iVar8 + -1;
    bVar10 = cVar1 == cVar2;
    if ((cVar1 != cVar2) || (cVar1 == '\0')) break;
   }
   if (bVar10) {
    iVar7 = sub_FFF5DB66(local_28,local_34);
   }
   else {
    iVar9 = -5;
   }
  }
 }
 DAT_00001930 = iVar7;
 return iVar9;
}

/* @@ 0xFFF63D4F sub_FFF63D4F | 216B | ghidra | callers(1): sub_FFF43090 */
undefined4 sub_FFF63D4F(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)
{
 int iVar1;
 undefined4 extraout_R4;
 undefined4 extraout_R4_00;
 undefined4 extraout_R4_01;
 undefined4 extraout_R4_02;
 undefined4 extraout_R4_03;
 undefined4 extraout_R4_04;
 undefined4 extraout_R4_05;
 undefined4 extraout_R4_06;
 undefined4 uVar2;
 int aiStack_24 [2];
 char local_1c [4];
 char local_18 [4];
 uint local_14;
 undefined4 uStack_10;
 int local_c;
 char local_8 [4];
 int local_4;
 local_c = 0;
 local_8[0] = '\0';
 local_14 = 0;
 aiStack_24[1] = 0;
 local_4 = -1;
 do {
  sub_FFF0068C(8);
  local_1c[0] = '\0';
  local_18[0] = '\0';
  if (DAT_000116a9 == '\x01') {
   sub_FFF63E27(&local_4,local_1c,local_8,aiStack_24 + 1,local_18,&local_14,&local_c);
   uVar2 = extraout_R4_00;
  }
  else if (DAT_000116a9 == '\x02') {
   sub_FFF63FA0(&local_4,local_1c,aiStack_24 + 1,&local_14,local_18);
   uVar2 = extraout_R4_01;
  }
  else if (DAT_000116a9 == '\x03') {
   sub_FFF64029(&local_4,local_1c,aiStack_24 + 1,&local_14,local_18,&local_c);
   uVar2 = extraout_R4_02;
  }
  else if (DAT_000116a9 == '\x04') {
   sub_FFF6408C(local_4,aiStack_24,aiStack_24 + 1,local_1c,local_18,(int *)&local_14);
   uVar2 = extraout_R4_03;
  }
  else if (DAT_000116a9 == '\x05') {
   iVar1 = sub_FFF63CF6();
   local_1c[0] = (char)iVar1;
   uVar2 = extraout_R4_04;
  }
  else if (DAT_000116a9 == '\x06') {
   iVar1 = sub_FFF6386A();
   local_1c[0] = (char)iVar1;
   uVar2 = extraout_R4_05;
  }
  else {
   uVar2 = extraout_R4;
   if (DAT_000116a9 == '\a') {
    sub_FFF641EA(&uStack_10,local_1c);
    uVar2 = extraout_R4_06;
   }
  }
  sub_FFF64167(&local_4,local_1c,local_18[0],uVar2);
 } while( true );
}

/* @@ 0xFFF63E27 sub_FFF63E27 | 377B | ghidra | callers(1): sub_FFF63D4F */
void sub_FFF63E27(undefined4 *param_1,char *param_2,char *param_3,int *param_4,undefined1 *param_5,
        undefined4 *param_6,int *param_7)
{
 int iVar1;
 char *pcVar2;
 undefined1 *puVar3;
 char cVar5;
 undefined *puVar4;
 uint uVar6;
 *param_2 = '\0';
 if ((DAT_00011a0d == '\0') || (DAT_00011a0d == '\x03')) {
  if (((DAT_000116a4 == '\0') || (DAT_0000180c == 0x4b0)) &&
   (((int)DAT_00001954 < 0 || (&DAT_000f4240 <= DAT_00001954)))) {
   *param_2 = -0xc;
   goto LAB_fff63ecc;
  }
  *param_3 = DAT_000116a7;
  sub_FFF5CDFA(&DAT_000019d0);
  if ((DAT_000116a7 == '\0') && (DAT_0000180c != 0x4b0)) {
   cVar5 = '\0';
  }
  else {
   cVar5 = '\x01';
  }
  DAT_000019d8 = sub_FFF651DE((int)&DAT_00001994,cVar5);
  puVar3 = &DAT_000019d0;
  DAT_000019d4 = DAT_00001954;
  pcVar2 = &DAT_00011899;
 }
 else {
  puVar3 = (undefined1 *)0x0;
  pcVar2 = (char *)0x0;
 }
 iVar1 = sub_FFF5E4A0(&DAT_00011889,pcVar2,(uint)DAT_00011821,puVar3);
 *param_2 = (char)iVar1;
LAB_fff63ecc:
 if (*param_2 == '\0') {
  iVar1 = sub_FFF63CF6();
  *param_2 = (char)iVar1;
  if (iVar1 == 0) {
   if (DAT_00001930 < 2) {
    *param_2 = -7;
    return;
   }
   if ((DAT_00011a0d == '\0') || (DAT_00011a0d == '\x03')) {
    if (*param_3 != DAT_000116a7) {
     if (*param_3 == '\0') {
      pcVar2 = &DAT_000116ab;
      iVar1 = -1;
      do {
       if (iVar1 == 0) break;
       cVar5 = *pcVar2;
       pcVar2 = pcVar2 + 1;
       iVar1 = iVar1 + -1;
      } while (cVar5 != '\0');
      uVar6 = 0xffffffe6U - iVar1 & 0xff;
      puVar3 = &DAT_000116c4 + uVar6;
      puVar4 = &DAT_000116c3 + uVar6;
      for (; uVar6 != 0; uVar6 = uVar6 - 1) {
       *puVar3 = *puVar4;
       puVar3 = puVar3 + -1;
       puVar4 = puVar4 + -1;
      }
     }
     DAT_000116c4 = DAT_000116a7 + '@';
    }
    DAT_0000198c = DAT_000019e0;
    if (DAT_000019e0 == 0) {
     DAT_0000198c = DAT_0000143c;
    }
   }
   iVar1 = sub_FFF639A5(param_1,param_4);
   *param_2 = (char)iVar1;
   if (iVar1 != 0) {
    *param_5 = 1;
    return;
   }
   *param_6 = 0;
   *param_7 = *param_4;
  }
 }
 return;
}

/* @@ 0xFFF63FA0 sub_FFF63FA0 | 137B | ghidra | callers(1): sub_FFF63D4F */
void sub_FFF63FA0(int *param_1,char *param_2,int *param_3,uint *param_4,undefined1 *param_5)
{
 int iVar1;
 if (*param_1 == -1) {
  *param_2 = '\0';
 }
 else {
  iVar1 = sub_FFF63AAA(*param_1,param_3,param_4);
  *param_2 = (char)iVar1;
 }
 if ((DAT_00011a0d == '\0') || (DAT_00011a0d == '\x03')) {
  if (-1 < DAT_00001988) {
   DAT_00001984 = 2;
   sub_FFF652BD((int)&DAT_00001958,1,&DAT_00011899);
  }
  if (-1 < DAT_000019c4) {
   DAT_000019c0 = 2;
   sub_FFF652BD((int)&DAT_00001994,0,(char *)0x0);
  }
 }
 *param_1 = -1;
 if (*param_2 == '\0') {
  *(undefined1 *)(DAT_00001814 + 0xba) = 1;
  return;
 }
 *param_5 = 1;
 return;
}

/* @@ 0xFFF64029 sub_FFF64029 | 99B | ghidra | callers(1): sub_FFF63D4F */
void sub_FFF64029(int *param_1,char *param_2,int *param_3,uint *param_4,undefined1 *param_5,
        int *param_6)
{
 undefined1 *puVar1;
 undefined1 *puVar2;
 int iVar3;
 if (*param_1 != -1) {
  iVar3 = sub_FFF63AAA(*param_1,param_3,param_4);
  *param_2 = (char)iVar3;
  *param_1 = -1;
  if (*param_2 != '\0') goto LAB_fff64084;
 }
 puVar2 = &DAT_00011766;
 puVar1 = &DAT_000116ab;
 for (iVar3 = 0xbb; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = *puVar2;
  puVar1 = puVar1 + 1;
  puVar2 = puVar2 + 1;
 }
 DAT_00001814 = DAT_00001818;
 iVar3 = sub_FFF639A5(param_1,param_3);
 *param_2 = (char)iVar3;
 if (iVar3 == 0) {
  *param_4 = 0;
  *param_6 = *param_3;
  return;
 }
LAB_fff64084:
 *param_5 = 1;
 return;
}

/* @@ 0xFFF6408C sub_FFF6408C | 219B | ghidra | callers(1): sub_FFF63D4F */
void sub_FFF6408C(undefined4 param_1,int *param_2,int *param_3,undefined1 *param_4,
        undefined1 *param_5,int *param_6)
{
 bool bVar1;
 int iVar2;
 int iVar3;
 iVar3 = DAT_00001928;
 if (*(char *)(DAT_00001814 + 0xb9) == '\0') {
  *param_2 = DAT_00001928;
  bVar1 = 0x7fffff10 < (uint)(*param_3 + iVar3);
  if (bVar1) {
   iVar3 = 0x7fffff10 - *param_3;
   *param_2 = iVar3;
  }
  iVar2 = sub_FFF62F42(param_1,DAT_00001924,param_2);
  *param_4 = (char)iVar2;
  if (iVar2 == -7) {
   *param_2 = 0;
  }
  else if (iVar2 != 0) goto LAB_fff6415c;
  *param_6 = *param_6 + *param_2;
  *param_3 = *param_3 + *param_2;
  if (iVar3 == *param_2) {
   if (bVar1) {
    *(undefined1 *)(DAT_00001814 + 0xb9) = 1;
   }
  }
  else {
   *param_6 = *param_6 + -0xee;
   iVar3 = *param_3;
   *param_3 = iVar3 + -0xee;
   iVar3 = sub_FFF643D1(param_1,iVar3 + -0xee);
   *param_4 = (char)iVar3;
   if (iVar3 != 0) {
LAB_fff6415c:
    *param_5 = 1;
    return;
   }
   *(undefined1 *)(DAT_00001814 + 0xb9) = 2;
  }
  if ((DAT_00011a0d == '\0') || (DAT_00011a0d == '\x03')) {
   sub_FFF652BD((int)&DAT_00001958,1,&DAT_00011899);
   sub_FFF652BD((int)&DAT_00001994,0,(char *)0x0);
  }
 }
 return;
}

/* @@ 0xFFF64167 sub_FFF64167 | 131B | ghidra | callers(1): sub_FFF63D4F */
void sub_FFF64167(int *param_1,char *param_2,char param_3,undefined4 param_4)
{
 if (*param_2 == '\0') {
  DAT_000116a9 = 0;
  return;
 }
 if ((param_3 != '\0') && (*param_1 != -1)) {
  sub_FFF62870(*param_1,0);
  *param_1 = -1;
 }
 if (-1 < DAT_00001988) {
  DAT_00001984 = 2;
  sub_FFF652BD(0x1958,1,&DAT_00011899);
 }
 if (-1 < DAT_000019c4) {
  DAT_000019c0 = 2;
  sub_FFF652BD(0x1994,0,(char *)0x0);
 }
 *(undefined1 *)(DAT_00001814 + 0xba) = 1;
 DAT_000116a9 = *param_2;
 return;
}

/* @@ 0xFFF641EA sub_FFF641EA | 418B | ghidra | callers(1): sub_FFF63D4F | strings: C:\IC-7100\VoiceTx\voicetx1.wav */
void sub_FFF641EA(undefined4 *param_1,undefined1 *param_2)
{
 char cVar1;
 uint uVar2;
 int iVar3;
 bool bVar8;
 uint uVar4;
 int iVar5;
 undefined4 uVar6;
 char *pcVar7;
 char *pcVar9;
 byte *pbVar10;
 char local_120;
 undefined1 local_11f;
 undefined1 local_11e;
 undefined1 local_11d;
 undefined1 auStack_11c [236];
 int local_30;
 int local_2c;
 int local_28;
 byte local_24 [8];
 uint local_1c;
 sub_FFF5CDFA(&DAT_000019d0);
 uVar4 = (uint)DAT_00011a0e;
 uVar2 = sub_FFF61566("C:\\IC-7100\\VoiceTx\\voicetx1.wav" + uVar4 * 0x20,2,param_1,&DAT_000019d0);
 iVar3 = sub_FFF62817(uVar2,'F');
 *param_2 = (char)iVar3;
 if (iVar3 == -8) {
  iVar3 = sub_FFF5E2C9((byte *)("C:\\IC-7100\\VoiceTx\\voicetx1.wav" + uVar4 * 0x20));
  *param_2 = (char)iVar3;
  if (iVar3 == 0) {
   uVar4 = sub_FFF61566("C:\\IC-7100\\VoiceTx\\voicetx1.wav" + (uint)DAT_00011a0e * 0x20,2,
             param_1,&DAT_000019d0);
   iVar3 = sub_FFF62817(uVar4,'F');
   *param_2 = (char)iVar3;
  }
 }
 if (iVar3 == 0) {
  iVar3 = sub_FFF643E3(*param_1,&local_120,0,8);
  *param_2 = (char)iVar3;
  iVar3 = sub_FFF6266F(auStack_11c);
  bVar8 = sub_FFF6276A(&local_30,'\x02',*param_1,0);
  if (bVar8) {
   uVar4 = sub_FFF6171E(*param_1,local_30 + -4);
   iVar5 = sub_FFF62817(uVar4,'F');
   *param_2 = (char)iVar5;
   if (iVar5 != 0) {
    return;
   }
   iVar3 = iVar3 - (local_2c + 8);
  }
  uVar4 = sub_FFF61606(*param_1,0,2,&local_28);
  iVar5 = sub_FFF62817(uVar4,'F');
  *param_2 = (char)iVar5;
  if (iVar5 == 0) {
   sub_FFF395DA(local_24);
   iVar5 = 3;
   pbVar10 = local_24;
   do {
    uVar4 = sub_FFF1A958((uint)*pbVar10);
    *pbVar10 = (byte)uVar4;
    iVar5 = iVar5 + -1;
    pbVar10 = pbVar10 + 1;
   } while (iVar5 != 0);
   sub_FFF61E86(&DAT_000116f2,(char *)0x0,local_24);
   uVar4 = sub_FFF62578(&local_120,&DAT_00011a0f);
   local_1c = uVar4;
   iVar5 = sub_FFF62F42(*param_1,&local_120,&local_1c);
   *param_2 = (char)iVar5;
   if (iVar5 == 0) {
    if (uVar4 != local_1c) {
     local_28 = local_28 - (uVar4 - local_1c);
     iVar5 = sub_FFF643D1(*param_1,local_28);
     *param_2 = (char)iVar5;
     if (iVar5 != 0) {
      return;
     }
     local_1c = uVar4;
     iVar5 = sub_FFF62F32(*param_1,&local_120,uVar4);
     *param_2 = (char)iVar5;
     if (iVar5 != 0) {
      return;
     }
    }
    iVar3 = iVar3 + local_1c;
    local_120 = (char)iVar3;
    local_11f = (undefined1)((uint)iVar3 >> 8);
    local_11e = (undefined1)((uint)iVar3 >> 0x10);
    local_11d = (undefined1)((uint)iVar3 >> 0x18);
    iVar3 = sub_FFF62F5B(*param_1,&local_120,4,4);
    *param_2 = (char)iVar3;
    if (iVar3 == 0) {
     uVar6 = sub_FFF62870(*param_1,0);
     *param_2 = (char)uVar6;
     pcVar7 = &DAT_000017a9 + (uint)DAT_00011a0e * 0x18;
     pcVar9 = &DAT_00011a0f;
     iVar3 = -1;
     do {
      if (iVar3 == 0) break;
      cVar1 = *pcVar9;
      pcVar9 = pcVar9 + 1;
      *pcVar7 = cVar1;
      pcVar7 = pcVar7 + 1;
      iVar3 = iVar3 + -1;
     } while (cVar1 != '\0');
     (&DAT_000017a8)[(uint)DAT_00011a0e * 0x18] = 1;
     return;
    }
   }
  }
 }
 return;
}

/* @@ 0xFFF6438C sub_FFF6438C | 44B | ghidra | callers(4): sub_FFF628F9, sub_FFF62B00, sub_FFF63BCD, sub_FFF64968 */
undefined4 sub_FFF6438C(undefined4 param_1,undefined4 param_2,undefined4 param_3)
{
 uint uVar1;
 undefined4 uVar2;
 sub_FFF5CDFA(&DAT_00001a08);
 DAT_00001a14 = param_3;
 uVar1 = sub_FFF61566(param_1,0,param_2,&DAT_00001a08);
 uVar2 = sub_FFF62817(uVar1,'F');
 return uVar2;
}

/* @@ 0xFFF643B8 sub_FFF643B8 | 25B | ghidra | callers(1): sub_FFF648E4 */
undefined4 sub_FFF643B8(undefined4 param_1,undefined4 param_2,undefined4 *param_3)
{
 uint uVar1;
 undefined4 uVar2;
 undefined4 local_8;
 uVar1 = sub_FFF615B6(param_1,param_2,*param_3,&local_8);
 uVar2 = sub_FFF62817(uVar1,'F');
 *param_3 = local_8;
 return uVar2;
}

/* @@ 0xFFF643D1 sub_FFF643D1 | 18B | ghidra | callers(5): sub_FFF63AAA, sub_FFF6408C, sub_FFF641EA, sub_FFF647EA, sub_FFF648A2 */
undefined4 sub_FFF643D1(undefined4 param_1,undefined4 param_2)
{
 uint uVar1;
 undefined4 uVar2;
 undefined1 auStack_4 [4];
 uVar1 = sub_FFF61606(param_1,param_2,0,auStack_4);
 uVar2 = sub_FFF62817(uVar1,'F');
 return uVar2;
}

/* @@ 0xFFF643E3 sub_FFF643E3 | 69B | ghidra | callers(7): sub_FFF61C24, sub_FFF61C7D, sub_FFF626F8, sub_FFF6276A, sub_FFF636E1 */
int sub_FFF643E3(undefined4 param_1,undefined4 param_2,undefined4 param_3,int param_4)
{
 uint uVar1;
 int iVar2;
 undefined1 auStack_14 [4];
 int local_10;
 uVar1 = sub_FFF61606(param_1,param_3,0,auStack_14);
 iVar2 = sub_FFF62817(uVar1,'F');
 if (iVar2 == 0) {
  uVar1 = sub_FFF615B6(param_1,param_2,param_4,&local_10);
  iVar2 = sub_FFF62817(uVar1,'F');
  if ((iVar2 == 0) && (param_4 != local_10)) {
   iVar2 = -0x13;
  }
 }
 return iVar2;
}

/* @@ 0xFFF64428 sub_FFF64428 | 15B | ghidra | callers(1): sub_FFF680B6 */
void sub_FFF64428(undefined4 param_1)
{
 DAT_000116aa = 9;
 sub_FFF00650(0xc);
 return;
}

/* @@ 0xFFF64437 sub_FFF64437 | 94B | ghidra | callers(1): sub_FFF67B96 */
void sub_FFF64437(char *param_1,undefined2 param_2,ushort *param_3,char param_4)
{
 char cVar1;
 char *pcVar2;
 int iVar3;
 DAT_000116aa = 8;
 DAT_000118be = 1;
 pcVar2 = &DAT_00011854;
 iVar3 = -1;
 do {
  if (iVar3 == 0) break;
  cVar1 = *param_1;
  param_1 = param_1 + 1;
  *pcVar2 = cVar1;
  pcVar2 = pcVar2 + 1;
  iVar3 = iVar3 + -1;
 } while (cVar1 != '\0');
 DAT_00001920 = *param_3 + 1;
 if (param_4 != '\0') {
  DAT_00001920 = *param_3 - 1;
 }
 DAT_000018e8 = param_3;
 DAT_0000887e = param_2;
 DAT_00011887 = param_4;
 sub_FFF00650(0xc);
 return;
}

