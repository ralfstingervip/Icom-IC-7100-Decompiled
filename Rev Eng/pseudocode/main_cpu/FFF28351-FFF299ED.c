/* @@ 0xFFF28351 sub_FFF28351 | 92B | ghidra | callers(0):  */
void sub_FFF28351(char *param_1)
{
 byte bVar1;
 byte *pbVar2;
 uint uVar3;
 byte *pbVar4;
 int iVar5;
 byte abStack_2c [4];
 char cStack_28;
 undefined1 local_27;
 undefined1 local_26;
 undefined1 local_25;
 undefined1 local_24;
 undefined1 local_23;
 undefined1 local_22;
 char acStack_20 [7];
 undefined1 local_19;
 undefined1 local_17;
 undefined1 local_16;
 undefined1 local_14;
 undefined1 local_13;
 undefined1 local_12;
 pbVar2 = sub_FFF45418();
 iVar5 = 4;
 pbVar4 = abStack_2c;
 do {
  bVar1 = *pbVar2;
  pbVar2 = pbVar2 + 1;
  uVar3 = sub_FFF1A958((uint)bVar1);
  *pbVar4 = (char)uVar3;
  iVar5 = iVar5 + -1;
  pbVar4 = pbVar4 + 1;
 } while (iVar5 != 0);
 sub_FFF1AD00(&cStack_28,abStack_2c,4);
 sub_FFF1AB07(acStack_20,"DV DSP: .  -");
 local_19 = local_27;
 local_17 = local_26;
 local_16 = local_25;
 local_14 = local_24;
 local_13 = local_23;
 local_12 = local_22;
 sub_FFF28217(param_1,acStack_20,'\x0f');
 return;
}

/* @@ 0xFFF283AD sub_FFF283AD | 92B | ghidra | callers(1): sub_FFF284F7 | strings: C: .  - */
void sub_FFF283AD(undefined1 *param_1,char param_2)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = param_1;
 for (iVar2 = 0x42; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 sub_FFF28281(param_1 + 4);
 if (param_2 != '\0') {
  sub_FFF2829F(param_1 + 0xf);
 }
 sub_FFF2824C(param_1 + 0x25);
 return;
}

/* @@ 0xFFF283D4 sub_FFF283D4 | 109B | ghidra | callers(1): sub_FFF284F7 | strings: DV DSP: .  - */
void sub_FFF283D4(int param_1)
{
 sub_FFF28311((char *)(param_1 + 4));
 sub_FFF28351((char *)(param_1 + 0x25));
 return;
}

/* @@ 0xFFF283E5 sub_FFF283E5 | 70B | ghidra | callers(1): sub_FFF284F7 | strings: ADJID TX TX TX REFREFREFRX RX RX RX ADJT */
void sub_FFF283E5(void)
{
 undefined1 *puVar1;
 char *pcVar2;
 char *pcVar3;
 int iVar4;
 puVar1 = &DAT_0000b28e;
 for (iVar4 = 0x14; iVar4 != 0; iVar4 = iVar4 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 pcVar2 = &DAT_0000b28e;
 if (DAT_00002c10 == 0) {
  pcVar3 = "k 25kADJID TX TX TX REFREFREFRX RX RX RX ADJTX REFRX \"" +
      (uint)DAT_00002c1e * 3 + 0x29;
  for (iVar4 = 3; iVar4 != 0; iVar4 = iVar4 + -1) {
   *pcVar2 = *pcVar3;
   pcVar2 = pcVar2 + 1;
   pcVar3 = pcVar3 + 1;
  }
  return;
 }
 pcVar3 = "k 25kADJID TX TX TX REFREFREFRX RX RX RX ADJTX REFRX \"" + (uint)DAT_00002c10 * 3 + 5;
 for (iVar4 = 3; iVar4 != 0; iVar4 = iVar4 + -1) {
  *pcVar2 = *pcVar3;
  pcVar2 = pcVar2 + 1;
  pcVar3 = pcVar3 + 1;
 }
 return;
}

/* @@ 0xFFF2842B sub_FFF2842B | 204B | ghidra | callers(1): sub_FFF284F7 */
void sub_FFF2842B(void)
{
 ushort uVar1;
 undefined1 *puVar2;
 ushort *puVar3;
 ushort *puVar4;
 char cVar5;
 byte bVar7;
 undefined *puVar6;
 undefined1 *puVar8;
 byte bVar9;
 undefined4 in_stack_ffffffdc;
 undefined2 uVar10;
 undefined1 uStack_20;
 undefined1 uStack_1f;
 undefined1 local_1c [4];
 puVar4 = (ushort *)0xfff9bb7a;
 uVar1 = DAT_00002c14;
 while( true ) {
  uVar1 = uVar1 - 1 & 0xff;
  puVar3 = (ushort *)((int)puVar4 + 1);
  if (uVar1 == 0) break;
  bVar7 = *(byte *)puVar4 & 0xf;
  puVar4 = puVar3;
  do {
   bVar7 = bVar7 - 1;
   puVar4 = puVar4 + 1;
  } while (bVar7 != 0);
 }
 puVar8 = &DAT_0000b26e;
 bVar7 = *(byte *)puVar4 >> 4;
 bVar9 = *(byte *)puVar4 & 0xf;
 do {
  puVar6 = (undefined *)(uint)*puVar3;
  if (puVar6 == (undefined *)0xfffe) {
   bVar7 = 2;
  }
  else {
   if (puVar6 == &DAT_0000fffd) {
    in_stack_ffffffdc = CONCAT22(1,(short)in_stack_ffffffdc);
    cVar5 = '\x02';
    puVar2 = &DAT_0000d5bc;
   }
   else if (puVar6 == (undefined *)0xfffc) {
    uVar10 = 0x84a7;
    local_1c[0] = sub_FFF04B41();
    puVar2 = local_1c;
    in_stack_ffffffdc = CONCAT22(1,uVar10);
    cVar5 = '\x02';
   }
   else {
    if (bVar7 == 0) goto LAB_fff284e9;
    if (bVar7 == 1) {
     cVar5 = '\x02';
     uStack_20 = *(undefined *)((int)&DAT_0000d455 + (int)puVar6);
    }
    else {
     cVar5 = '\x04';
     uStack_20 = *(undefined *)((int)&DAT_0000d455 + (int)puVar6);
     uStack_1f = *(undefined *)((int)&DAT_0000d455 + (int)(puVar6 + 1));
    }
    in_stack_ffffffdc = CONCAT22(1,(short)in_stack_ffffffdc);
    puVar2 = &uStack_20;
   }
   sub_FFF2507E(puVar2,puVar8,1,cVar5,in_stack_ffffffdc);
   puVar8 = puVar8 + 5;
  }
LAB_fff284e9:
  bVar9 = bVar9 - 1;
  puVar3 = puVar3 + 1;
  if (bVar9 == 0) {
   return;
  }
 } while( true );
}

/* @@ 0xFFF284F7 sub_FFF284F7 | 143B | ghidra | callers(1): sub_FFF288CC */
void sub_FFF284F7(void)
{
 undefined1 *puVar1;
 char *pcVar2;
 int iVar3;
 undefined2 uVar4;
 uVar4 = 0x84fc;
 sub_FFF283E5();
 DAT_0000b288 = 4;
 puVar1 = &DAT_0000b2a2;
 for (iVar3 = 0x42; iVar3 != 0; iVar3 = iVar3 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 if (DAT_00002c10 != '\0') {
  pcVar2 = sub_FFF031E8();
  sub_FFF1AB07((char *)&DAT_0000b2a6,pcVar2);
  sub_FFF2842B();
  return;
 }
 if (DAT_000088f3 == '\x01') {
  sub_FFF282F3((char *)&DAT_0000b2a6);
  sub_FFF282D5(&DAT_0000b2c7);
  return;
 }
 if (DAT_000088f3 == '\x02') {
  sub_FFF283AD(&DAT_0000b2a2,'\x01');
  return;
 }
 if (DAT_000088f3 == '\x03') {
  sub_FFF283D4(0xb2a2);
  return;
 }
 sub_FFF2507E(&DAT_0000af1a,&DAT_0000b2bb,1,'\b',CONCAT22(1,uVar4));
 return;
}

/* @@ 0xFFF28586 sub_FFF28586 | 65B | ghidra | callers(4): sub_FFF1B9B1, sub_FFF1C175, sub_FFF285D7, sub_FFF2873B */
void sub_FFF28586(undefined1 param_1,undefined1 param_2)
{
 undefined1 *puVar1;
 uint uVar2;
 bool bVar4;
 char *pcVar3;
 undefined *puVar5;
 undefined1 *puVar6;
 char *pcVar7;
 int iVar8;
 DAT_0000b1fa = 0x1d;
 DAT_0000b219 = 0;
 puVar1 = &DAT_0000b21a;
 DAT_0000b217 = param_1;
 DAT_0000b218 = param_2;
 for (iVar8 = 0x42; iVar8 != 0; iVar8 = iVar8 + -1) {
  *puVar1 = 0x20;
  puVar1 = puVar1 + 1;
 }
 switch(DAT_0000aeff) {
 case 1:
  DAT_0000b219 = 1;
  puVar1 = &DAT_0000b21a;
  puVar6 = &DAT_fff9bd68;
  for (iVar8 = 0x42; iVar8 != 0; iVar8 = iVar8 + -1) {
   *puVar1 = *puVar6;
   puVar1 = puVar1 + 1;
   puVar6 = puVar6 + 1;
  }
  return;
 case 2:
  DAT_0000b219 = 1;
  uVar2 = sub_FFF28898(0xea22);
  if (uVar2 != 0) {
   puVar1 = &DAT_0000b21a;
   puVar6 = &DAT_0000ea22;
   for (iVar8 = 8; iVar8 != 0; iVar8 = iVar8 + -1) {
    *puVar1 = *puVar6;
    puVar1 = puVar1 + 1;
    puVar6 = puVar6 + 1;
   }
   if (8 < uVar2) {
    DAT_0000b222 = 0x2f;
    _DAT_0000b223 = DAT_0000ea2a;
    return;
   }
  }
  break;
 case 3:
  bVar4 = sub_FFF29B93();
  uVar2 = (uint)bVar4;
  if (uVar2 == 0) {
   DAT_0000b1f9 = DAT_0000b1f9 & 0x3f;
  }
  else {
   DAT_0000b1f9 = DAT_0000b1f9 | 0xc0;
  }
  DAT_0000b219 = 1;
  if (uVar2 != 0) {
   DAT_0000b219 = 2;
  }
  DAT_0000b25c = uVar2 == 0;
  puVar1 = &DAT_0000b21a;
  puVar5 = &DAT_fff9bdaa + uVar2 * 0x42;
  for (iVar8 = 0x42; iVar8 != 0; iVar8 = iVar8 + -1) {
   *puVar1 = *puVar5;
   puVar1 = puVar1 + 1;
   puVar5 = puVar5 + 1;
  }
  return;
 case 4:
  bVar4 = sub_FFF29B93();
  uVar2 = (uint)bVar4;
  if (uVar2 == 0) {
   DAT_0000b1f9 = DAT_0000b1f9 & 0x3f;
  }
  else {
   DAT_0000b1f9 = DAT_0000b1f9 | 0xc0;
  }
  DAT_0000b219 = 1;
  if (uVar2 != 0) {
   DAT_0000b219 = 2;
  }
  DAT_0000b25c = uVar2 == 0;
  puVar1 = &DAT_0000b21a;
  puVar5 = &DAT_fff9be2e + uVar2 * 0x42;
  for (iVar8 = 0x42; iVar8 != 0; iVar8 = iVar8 + -1) {
   *puVar1 = *puVar5;
   puVar1 = puVar1 + 1;
   puVar5 = puVar5 + 1;
  }
  return;
 case 6:
  DAT_0000b219 = 3;
  puVar1 = &DAT_0000b21a;
  puVar6 = &DAT_fff9beb2;
  for (iVar8 = 0x42; iVar8 != 0; iVar8 = iVar8 + -1) {
   *puVar1 = *puVar6;
   puVar1 = puVar1 + 1;
   puVar6 = puVar6 + 1;
  }
  return;
 case 7:
  DAT_0000b219 = 1;
  pcVar3 = &DAT_0000b21a;
  pcVar7 = 
  "Auto Repeater Set                                                 USB Serial Set(Temporary)                                         Repeater Control                                                  Voice Error Display                                               Digital Carrier sense ON                                          Digital Carrier sense OFF                                         DV Check Mode                                                     "
  ;
  for (iVar8 = 0x42; iVar8 != 0; iVar8 = iVar8 + -1) {
   *pcVar3 = *pcVar7;
   pcVar3 = pcVar3 + 1;
   pcVar7 = pcVar7 + 1;
  }
  return;
 case 8:
  DAT_0000b219 = 0;
  return;
 case 9:
  DAT_0000b219 = 2;
  DAT_0000b25c = 1;
  pcVar3 = &DAT_0000b21a;
  pcVar7 = 
  "USB Serial Set(Temporary)                                         Repeater Control                                                  Voice Error Display                                               Digital Carrier sense ON                                          Digital Carrier sense OFF                                         DV Check Mode                                                     "
  ;
  for (iVar8 = 0x42; iVar8 != 0; iVar8 = iVar8 + -1) {
   *pcVar3 = *pcVar7;
   pcVar3 = pcVar3 + 1;
   pcVar7 = pcVar7 + 1;
  }
  return;
 case 10:
  DAT_0000b219 = 1;
  pcVar3 = &DAT_0000b21a;
  pcVar7 = 
  "Repeater Control                                                  Voice Error Display                                               Digital Carrier sense ON                                          Digital Carrier sense OFF                                         DV Check Mode                                                     "
  ;
  for (iVar8 = 0x42; iVar8 != 0; iVar8 = iVar8 + -1) {
   *pcVar3 = *pcVar7;
   pcVar3 = pcVar3 + 1;
   pcVar7 = pcVar7 + 1;
  }
  return;
 case 0xb:
  DAT_0000b219 = 1;
  pcVar3 = &DAT_0000b21a;
  pcVar7 = 
  "Voice Error Display                                               Digital Carrier sense ON                                          Digital Carrier sense OFF                                         DV Check Mode                                                     "
  ;
  for (iVar8 = 0x42; iVar8 != 0; iVar8 = iVar8 + -1) {
   *pcVar3 = *pcVar7;
   pcVar3 = pcVar3 + 1;
   pcVar7 = pcVar7 + 1;
  }
  return;
 case 0xc:
  DAT_0000b219 = 2;
  DAT_0000b25c = 1;
  pcVar3 = 
  "Digital Carrier sense OFF                                         DV Check Mode                                                     "
  ;
  if ((DAT_0000db7e & 4) != 0) {
   pcVar3 = 
   "Digital Carrier sense ON                                          Digital Carrier sense OFF                                         DV Check Mode                                                     "
   ;
  }
  pcVar7 = &DAT_0000b21a;
  for (iVar8 = 0x42; iVar8 != 0; iVar8 = iVar8 + -1) {
   *pcVar7 = *pcVar3;
   pcVar7 = pcVar7 + 1;
   pcVar3 = pcVar3 + 1;
  }
  return;
 case 0xd:
  DAT_0000b219 = 1;
  pcVar3 = &DAT_0000b21a;
  pcVar7 = "DV Check Mode                                                     ";
  for (iVar8 = 0x42; iVar8 != 0; iVar8 = iVar8 + -1) {
   *pcVar3 = *pcVar7;
   pcVar3 = pcVar3 + 1;
   pcVar7 = pcVar7 + 1;
  }
  return;
 case 0xe:
  DAT_0000b219 = 1;
  sub_FFF1CC1A(&DAT_0000b21a);
 }
 return;
}

/* @@ 0xFFF285C4 sub_FFF285C4 | 19B | ghidra | callers(0):  | strings: - ADJUST -                               */
void sub_FFF285C4(void)
{
 undefined1 *puVar1;
 int iVar2;
 int unaff_R6;
 undefined1 *unaff_R7;
 *(undefined1 *)(unaff_R6 + 0x1f) = 1;
 puVar1 = &DAT_fff9bd68;
 for (iVar2 = 0x42; iVar2 != 0; iVar2 = iVar2 + -1) {
  *unaff_R7 = *puVar1;
  unaff_R7 = unaff_R7 + 1;
  puVar1 = puVar1 + 1;
 }
 return;
}

/* @@ 0xFFF285D7 sub_FFF285D7 | 57B | ghidra | callers(0):  */
void sub_FFF285D7(void)
{
 uint uVar1;
 undefined1 *puVar2;
 undefined1 *puVar3;
 int iVar4;
 int unaff_R6;
 undefined1 *unaff_R7;
 *(undefined1 *)(unaff_R6 + 0x1f) = 1;
 uVar1 = sub_FFF28898(0xea22);
 if (uVar1 != 0) {
  puVar3 = &DAT_0000ea22;
  puVar2 = unaff_R7;
  for (iVar4 = 8; iVar4 != 0; iVar4 = iVar4 + -1) {
   *puVar2 = *puVar3;
   puVar2 = puVar2 + 1;
   puVar3 = puVar3 + 1;
  }
  if (8 < uVar1) {
   unaff_R7[8] = 0x2f;
   *(undefined4 *)(unaff_R7 + 9) = DAT_0000ea2a;
   return;
  }
 }
 return;
}

/* @@ 0xFFF2860D sub_FFF2860D | 64B | ghidra | callers(0):  */
void sub_FFF2860D(void)
{
 bool bVar2;
 uint uVar1;
 undefined *puVar3;
 int iVar4;
 undefined1 uVar5;
 int unaff_R6;
 undefined1 *unaff_R7;
 bVar2 = sub_FFF29B93();
 uVar1 = (uint)bVar2;
 if (uVar1 == 0) {
  DAT_0000b1f9 = DAT_0000b1f9 & 0x3f;
 }
 else {
  DAT_0000b1f9 = DAT_0000b1f9 | 0xc0;
 }
 uVar5 = 1;
 if (uVar1 != 0) {
  uVar5 = 2;
 }
 *(undefined1 *)(unaff_R6 + 0x1f) = uVar5;
 *(bool *)(unaff_R6 + 0x62) = uVar1 == 0;
 puVar3 = &DAT_fff9bdaa + uVar1 * 0x42;
 for (iVar4 = 0x42; iVar4 != 0; iVar4 = iVar4 + -1) {
  *unaff_R7 = *puVar3;
  unaff_R7 = unaff_R7 + 1;
  puVar3 = puVar3 + 1;
 }
 return;
}

/* @@ 0xFFF2864D sub_FFF2864D | 64B | ghidra | callers(0):  */
void sub_FFF2864D(void)
{
 bool bVar2;
 uint uVar1;
 undefined *puVar3;
 int iVar4;
 undefined1 uVar5;
 int unaff_R6;
 undefined1 *unaff_R7;
 bVar2 = sub_FFF29B93();
 uVar1 = (uint)bVar2;
 if (uVar1 == 0) {
  DAT_0000b1f9 = DAT_0000b1f9 & 0x3f;
 }
 else {
  DAT_0000b1f9 = DAT_0000b1f9 | 0xc0;
 }
 uVar5 = 1;
 if (uVar1 != 0) {
  uVar5 = 2;
 }
 *(undefined1 *)(unaff_R6 + 0x1f) = uVar5;
 *(bool *)(unaff_R6 + 0x62) = uVar1 == 0;
 puVar3 = &DAT_fff9be2e + uVar1 * 0x42;
 for (iVar4 = 0x42; iVar4 != 0; iVar4 = iVar4 + -1) {
  *unaff_R7 = *puVar3;
  unaff_R7 = unaff_R7 + 1;
  puVar3 = puVar3 + 1;
 }
 return;
}

/* @@ 0xFFF2868D sub_FFF2868D | 19B | ghidra | callers(0):  */
void sub_FFF2868D(void)
{
 undefined1 *puVar1;
 int iVar2;
 int unaff_R6;
 undefined1 *unaff_R7;
 *(undefined1 *)(unaff_R6 + 0x1f) = 3;
 puVar1 = &DAT_fff9beb2;
 for (iVar2 = 0x42; iVar2 != 0; iVar2 = iVar2 + -1) {
  *unaff_R7 = *puVar1;
  unaff_R7 = unaff_R7 + 1;
  puVar1 = puVar1 + 1;
 }
 return;
}

/* @@ 0xFFF286A0 sub_FFF286A0 | 19B | ghidra | callers(0):  | strings: Auto Repeater Set                        */
void sub_FFF286A0(void)
{
 char *pcVar1;
 int iVar2;
 int unaff_R6;
 char *unaff_R7;
 *(undefined1 *)(unaff_R6 + 0x1f) = 1;
 pcVar1 = 
 "Auto Repeater Set                                                 USB Serial Set(Temporary)                                         Repeater Control                                                  Voice Error Display                                               Digital Carrier sense ON                                          Digital Carrier sense OFF                                         DV Check Mode                                                     "
 ;
 for (iVar2 = 0x42; iVar2 != 0; iVar2 = iVar2 + -1) {
  *unaff_R7 = *pcVar1;
  unaff_R7 = unaff_R7 + 1;
  pcVar1 = pcVar1 + 1;
 }
 return;
}

/* @@ 0xFFF286B3 sub_FFF286B3 | 6B | ghidra | callers(0):  */
void sub_FFF286B3(void)
{
 int unaff_R6;
 *(undefined1 *)(unaff_R6 + 0x1f) = 0;
 return;
}

/* @@ 0xFFF286B9 sub_FFF286B9 | 23B | ghidra | callers(0):  */
void sub_FFF286B9(void)
{
 char *pcVar1;
 int iVar2;
 int unaff_R6;
 char *unaff_R7;
 *(undefined1 *)(unaff_R6 + 0x1f) = 2;
 *(undefined1 *)(unaff_R6 + 0x62) = 1;
 pcVar1 = 
 "USB Serial Set(Temporary)                                         Repeater Control                                                  Voice Error Display                                               Digital Carrier sense ON                                          Digital Carrier sense OFF                                         DV Check Mode                                                     "
 ;
 for (iVar2 = 0x42; iVar2 != 0; iVar2 = iVar2 + -1) {
  *unaff_R7 = *pcVar1;
  unaff_R7 = unaff_R7 + 1;
  pcVar1 = pcVar1 + 1;
 }
 return;
}

/* @@ 0xFFF286D0 sub_FFF286D0 | 19B | ghidra | callers(0):  */
void sub_FFF286D0(void)
{
 char *pcVar1;
 int iVar2;
 int unaff_R6;
 char *unaff_R7;
 *(undefined1 *)(unaff_R6 + 0x1f) = 1;
 pcVar1 = 
 "Repeater Control                                                  Voice Error Display                                               Digital Carrier sense ON                                          Digital Carrier sense OFF                                         DV Check Mode                                                     "
 ;
 for (iVar2 = 0x42; iVar2 != 0; iVar2 = iVar2 + -1) {
  *unaff_R7 = *pcVar1;
  unaff_R7 = unaff_R7 + 1;
  pcVar1 = pcVar1 + 1;
 }
 return;
}

/* @@ 0xFFF286E3 sub_FFF286E3 | 19B | ghidra | callers(0):  */
void sub_FFF286E3(void)
{
 char *pcVar1;
 int iVar2;
 int unaff_R6;
 char *unaff_R7;
 *(undefined1 *)(unaff_R6 + 0x1f) = 1;
 pcVar1 = 
 "Voice Error Display                                               Digital Carrier sense ON                                          Digital Carrier sense OFF                                         DV Check Mode                                                     "
 ;
 for (iVar2 = 0x42; iVar2 != 0; iVar2 = iVar2 + -1) {
  *unaff_R7 = *pcVar1;
  unaff_R7 = unaff_R7 + 1;
  pcVar1 = pcVar1 + 1;
 }
 return;
}

/* @@ 0xFFF286F6 sub_FFF286F6 | 38B | ghidra | callers(0):  */
void sub_FFF286F6(void)
{
 char *pcVar1;
 int iVar2;
 int unaff_R6;
 char *unaff_R7;
 *(undefined1 *)(unaff_R6 + 0x1f) = 2;
 *(undefined1 *)(unaff_R6 + 0x62) = 1;
 pcVar1 = 
 "Digital Carrier sense OFF                                         DV Check Mode                                                     "
 ;
 if ((DAT_0000db7e & 4) != 0) {
  pcVar1 = 
  "Digital Carrier sense ON                                          Digital Carrier sense OFF                                         DV Check Mode                                                     "
  ;
 }
 for (iVar2 = 0x42; iVar2 != 0; iVar2 = iVar2 + -1) {
  *unaff_R7 = *pcVar1;
  unaff_R7 = unaff_R7 + 1;
  pcVar1 = pcVar1 + 1;
 }
 return;
}

/* @@ 0xFFF2871C sub_FFF2871C | 19B | ghidra | callers(0):  */
void sub_FFF2871C(void)
{
 char *pcVar1;
 int iVar2;
 int unaff_R6;
 char *unaff_R7;
 *(undefined1 *)(unaff_R6 + 0x1f) = 1;
 pcVar1 = "DV Check Mode                                                     ";
 for (iVar2 = 0x42; iVar2 != 0; iVar2 = iVar2 + -1) {
  *unaff_R7 = *pcVar1;
  unaff_R7 = unaff_R7 + 1;
  pcVar1 = pcVar1 + 1;
 }
 return;
}

/* @@ 0xFFF2872F sub_FFF2872F | 9B | ghidra | callers(0):  */
void sub_FFF2872F(void)
{
 int unaff_R6;
 byte *unaff_R7;
 *(undefined1 *)(unaff_R6 + 0x1f) = 1;
 sub_FFF1CC1A(unaff_R7);
 return;
}

/* @@ 0xFFF2873B sub_FFF2873B | 16B | ghidra | callers(1): sub_FFF288CC */
void sub_FFF2873B(void)
{
 DAT_0000aeff = 0xe;
 sub_FFF28586(1,1);
 return;
}

/* @@ 0xFFF2874B sub_FFF2874B | 14B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF2874B(void)
{
 undefined1 *puVar1;
 int iVar2;
 puVar1 = &DAT_0000af05;
 for (iVar2 = 0x14; iVar2 != 0; iVar2 = iVar2 + -1) {
  *puVar1 = 0;
  puVar1 = puVar1 + 1;
 }
 return;
}

/* @@ 0xFFF28759 sub_FFF28759 | 97B | ghidra | callers(35): sub_FFF1F761, sub_FFF1F7F5, sub_FFF2428F, sub_FFF28A97, sub_FFF2AB96 */
uint sub_FFF28759(char param_1)
{
 uint uVar1;
 uint uVar2;
 uint uVar3;
 int iVar4;
 int iVar5;
 uVar1 = (uint)(byte)param_1;
 if (uVar1 == 0) {
  uVar2 = 0;
  uVar3 = 1;
 }
 else {
  if (uVar1 == 1) {
   uVar2 = 2;
  }
  else if (uVar1 == 2) {
   uVar2 = 3;
  }
  else {
   if (uVar1 != 5) {
    uVar2 = 0xff;
    uVar3 = 0xff;
    goto LAB_fff28785;
   }
   uVar2 = 4;
  }
  uVar3 = uVar2;
 }
LAB_fff28785:
 if ((uVar2 == 0xff) || (uVar3 == 0xff)) {
  return uVar1;
 }
 for (; uVar2 = uVar2 & 0xff, uVar2 <= uVar3; uVar2 = uVar2 + 1) {
  iVar4 = 0;
  do {
   iVar5 = iVar4 + 1;
   uVar1 = sub_FFF28801(uVar2,(char)iVar4);
   iVar4 = iVar5;
  } while (iVar5 < 4);
 }
 DAT_0000d5ab = DAT_0000d5ab | 0x10;
 return uVar1;
}

/* @@ 0xFFF287BA sub_FFF287BA | 71B | ghidra | callers(11): sub_FFF1B9B1, sub_FFF37FEA, sub_FFF3BF6F, sub_FFF3CD9E, sub_FFF3EFFB */
void sub_FFF287BA(ushort param_1)
{
 bool bVar1;
 if ((DAT_0000bf33 != '\0') && (param_1 < 0x25)) {
  bVar1 = sub_FFF4D683();
  if (bVar1) {
   DAT_0000af05 = DAT_0000af05 | 0x80;
   sub_FFF28801(0,'\x01');
  }
  else {
   sub_FFF28801(0,'\0');
   DAT_0000af06 = DAT_0000af06 | 0x80;
  }
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
 }
 return;
}

/* @@ 0xFFF28801 sub_FFF28801 | 73B | ghidra | callers(6): sub_FFF1FC64, sub_FFF1FD2E, sub_FFF28759, sub_FFF287BA, sub_FFF68448 */
int sub_FFF28801(uint param_1,char param_2)
{
 int iVar1;
 byte *pbVar2;
 byte bVar3;
 iVar1 = (param_1 & 0xff) * 4;
 pbVar2 = &DAT_0000af05 + iVar1;
 if (param_2 == '\x01') {
  pbVar2 = &DAT_0000af06 + iVar1;
 }
 else if (param_2 == '\x02') {
  pbVar2 = &DAT_0000af07 + iVar1;
 }
 else if (param_2 == '\x03') {
  pbVar2 = &DAT_0000af08 + iVar1;
 }
 bVar3 = *pbVar2;
 if (0x7f < bVar3) {
  bVar3 = bVar3 & 0x7f;
  *pbVar2 = bVar3;
 }
 bVar3 = bVar3 + 1;
 *pbVar2 = bVar3;
 if ((bVar3 == 0) || (0x7f < bVar3)) {
  *pbVar2 = 1;
 }
 return iVar1;
}

/* @@ 0xFFF2884A sub_FFF2884A | 24B | ghidra | callers(1): sub_FFF288CC */
void sub_FFF2884A(byte *param_1,byte *param_2)
{
 int iVar1;
 iVar1 = 4;
 do {
  if (*param_2 < 0x80) {
   *param_1 = *param_2;
  }
  else {
   *param_1 = 0;
  }
  param_1 = param_1 + 1;
  param_2 = param_2 + 1;
  iVar1 = iVar1 + -1;
 } while (iVar1 != 0);
 return;
}

/* @@ 0xFFF28862 sub_FFF28862 | 54B | ghidra | callers(3): sub_FFF11C20, sub_FFF3006C, sub_FFF30325 */
void sub_FFF28862(byte *param_1,char param_2)
{
 bool bVar1;
 undefined *puVar2;
 bVar1 = sub_FFF29B93();
 puVar2 = &DAT_fff980f1;
 if (bVar1) {
  puVar2 = &DAT_fff980d1;
 }
 while (param_2 != '\0') {
  bVar1 = sub_FFF1AAE9((int)puVar2,(uint)*param_1);
  param_2 = param_2 + -1;
  if (!bVar1) {
   *param_1 = 0x5f;
  }
  param_1 = param_1 + 1;
 }
 return;
}

/* @@ 0xFFF28898 sub_FFF28898 | 52B | ghidra | callers(1): sub_FFF285D7 */
uint sub_FFF28898(int param_1)
{
 uint uVar1;
 if ((((*(char *)(param_1 + 8) == ' ') && (*(char *)(param_1 + 9) == ' ')) &&
   (*(char *)(param_1 + 10) == ' ')) && (*(char *)(param_1 + 0xb) == ' ')) {
  uVar1 = sub_FFF1B36A(param_1,8);
 }
 else {
  uVar1 = sub_FFF1B36A(param_1 + 8,4);
  uVar1 = uVar1 + 9;
 }
 return uVar1 & 0xff;
}

/* @@ 0xFFF288CC sub_FFF288CC | 459B | ghidra | callers(1): sub_FFF24FE3 */
void sub_FFF288CC(char param_1)
{
 uint uVar1;
 bool bVar2;
 undefined1 *puVar3;
 byte bVar5;
 char cVar6;
 uint uVar4;
 int iVar7;
 code *pcVar8;
 bVar2 = false;
 puVar3 = &DAT_0000b1f9;
 for (iVar7 = 0x109; iVar7 != 0; iVar7 = iVar7 + -1) {
  *puVar3 = 0;
  puVar3 = puVar3 + 1;
 }
 puVar3 = &DAT_0000b302;
 for (iVar7 = 0x138; iVar7 != 0; iVar7 = iVar7 + -1) {
  *puVar3 = 0;
  puVar3 = puVar3 + 1;
 }
 puVar3 = &DAT_0000b43a;
 for (iVar7 = 0x12a; iVar7 != 0; iVar7 = iVar7 + -1) {
  *puVar3 = 0;
  puVar3 = puVar3 + 1;
 }
 puVar3 = &DAT_0000b564;
 for (iVar7 = 0x39; iVar7 != 0; iVar7 = iVar7 + -1) {
  *puVar3 = 0;
  puVar3 = puVar3 + 1;
 }
 DAT_0000b1f7 = 1;
 sub_FFF2884A(&DAT_0000b20f,&DAT_0000af05);
 sub_FFF2884A(&DAT_0000b213,&DAT_0000af09);
 sub_FFF2884A(&DAT_0000b43b,&DAT_0000af11);
 sub_FFF2884A(&DAT_0000b574,&DAT_0000af15);
 bVar5 = sub_FFF2BE21();
 if (("MHz)                                          Auto Repeater Set                                                 USB Serial Set(Temporary)                                         Repeater Control                                                  Voice Error Display                                               Digital Carrier sense ON                                          Digital Carrier sense OFF                                         DV Check Mode                                                     "
   [bVar5 + 0x1fc] & 1U) == 0) {
  DAT_0000b1f9 = DAT_0000b1f9 & 0x7f;
 }
 else {
  DAT_0000b1f9 = DAT_0000b1f9 | 0x80;
 }
 bVar5 = sub_FFF2BE7B();
 if (("MHz)                                          Auto Repeater Set                                                 USB Serial Set(Temporary)                                         Repeater Control                                                  Voice Error Display                                               Digital Carrier sense ON                                          Digital Carrier sense OFF                                         DV Check Mode                                                     "
   [bVar5 + 0x1fc] & 1U) == 0) {
  DAT_0000b1f9 = DAT_0000b1f9 & 0xbf;
 }
 else {
  DAT_0000b1f9 = DAT_0000b1f9 | 0x40;
 }
 if ((DAT_0000c330 & 1) == 0) {
  DAT_0000b1f9 = DAT_0000b1f9 & 0xef;
 }
 else {
  DAT_0000b1f9 = DAT_0000b1f9 | 0x10;
 }
 if (DAT_0000d5b7 == '\x04') {
  sub_FFF2873B();
 }
 else {
  if (param_1 == '\0') {
   if (DAT_0000d602 == '\0') {
    if (DAT_0000d5b7 != '\x01') {
     if (DAT_0000c0d9 < 0x25) {
      cVar6 = sub_FFF435AA();
      sub_FFF2652E(DAT_0000bf33,cVar6);
      uVar1 = (uint)DAT_0000c0d9;
      iVar7 = uVar1 * 0x1c;
      if (((&aM1)[iVar7] & 0x80) == 0) {
       sub_FFF2884A(&DAT_0000b289,&DAT_0000af0d);
       DAT_0000b288 = (&DAT_fff84710)[iVar7];
       sub_FFF281D3();
       if (((&aM1)[iVar7] & 0x40) != 0) {
        sub_FFF266AD();
       }
       puVar3 = &DAT_0000b287;
       DAT_0000b28d = (undefined1)(((byte)(&aM1)[iVar7] & 0x3f) >> 4);
       uVar4 = 1;
LAB_fff28a6f:
       sub_FFF2501F(uVar4,puVar3);
      }
      else {
       DAT_0000b1fa = (&DAT_fff84710)[iVar7];
       if ((uVar1 == 6) || (uVar1 == 7)) {
        puVar3 = &DAT_0000b222;
        uVar4 = 0;
        goto LAB_fff28a6f;
       }
      }
      pcVar8 = (code *)(&PTR_sub_FFF26A6F_fff84728)[uVar1 * 7];
     }
     else {
      iVar7 = DAT_0000c0d9 - 0x25;
      pcVar8 = (code *)(&PTR_sub_FFF2E6C3_fff817b4)[iVar7 * 2];
      DAT_0000b1fa = (&DAT_fff817b8)[iVar7 * 8];
     }
     (*pcVar8)();
     sub_FFF268D9();
     sub_FFF268CD();
     goto LAB_fff28a91;
    }
    sub_FFF2652E('\0','\0');
    sub_FFF266AD();
    sub_FFF2501F(1,&DAT_0000b287);
    sub_FFF284F7();
   }
   else {
    sub_FFF2571E();
   }
  }
  else {
   sub_FFF26956(param_1);
  }
  bVar2 = true;
 }
 if (!bVar2) {
  return;
 }
 if (DAT_0000aefa != '\x05') {
  return;
 }
 if (DAT_0000aefc != '\v') {
  return;
 }
LAB_fff28a91:
 sub_FFF26811();
 return;
}

/* @@ 0xFFF28A97 sub_FFF28A97 | 272B | ghidra | callers(1): sub_FFF24B9F */
void sub_FFF28A97(void)
{
 bool bVar1;
 undefined4 uVar2;
 undefined1 *puVar3;
 int iVar4;
 char local_10;
 char cStack_f;
 uVar2 = sub_FFF4F9B7();
 bVar1 = false;
 if (((DAT_0000d665 & 0x80) != 0) && (local_10 = (char)((uint)uVar2 >> 0x18), local_10 != '\0')) {
  puVar3 = &DAT_0000d61d;
  for (iVar4 = 0x12; iVar4 != 0; iVar4 = iVar4 + -1) {
   *puVar3 = 0x20;
   puVar3 = puVar3 + 1;
  }
  sub_FFF4FAB6(&DAT_0000d61d);
  if ((local_10 == '\x02') && (cStack_f = (char)((uint)uVar2 >> 0x10), cStack_f != '\0')) {
   sub_FFF4E0DF(0xd61d,0x12);
  }
  DAT_0000d665 = DAT_0000d665 & 0x7f;
  bVar1 = true;
 }
 uVar2 = sub_FFF4F9C0();
 if (((DAT_0000d665 & 0x40) != 0) && (local_10 = (char)((uint)uVar2 >> 0x18), local_10 != '\0')) {
  puVar3 = &DAT_0000d62f;
  for (iVar4 = 0x12; iVar4 != 0; iVar4 = iVar4 + -1) {
   *puVar3 = 0x20;
   puVar3 = puVar3 + 1;
  }
  sub_FFF4FAB6(&DAT_0000d62f);
  DAT_0000d665 = DAT_0000d665 & 0xbf;
  bVar1 = true;
 }
 uVar2 = sub_FFF4F9C9();
 if (((DAT_0000d665 & 0x20) != 0) && (local_10 = (char)((uint)uVar2 >> 0x18), local_10 != '\0')) {
  puVar3 = &DAT_0000d641;
  for (iVar4 = 0x12; iVar4 != 0; iVar4 = iVar4 + -1) {
   *puVar3 = 0x20;
   puVar3 = puVar3 + 1;
  }
  sub_FFF4FAB6(&DAT_0000d641);
  if ((local_10 == '\x02') && (cStack_f = (char)((uint)uVar2 >> 0x10), cStack_f != '\0')) {
   sub_FFF4E0DF(0xd641,0x12);
  }
  DAT_0000d665 = DAT_0000d665 & 0xdf;
  bVar1 = true;
 }
 uVar2 = sub_FFF4F9D2();
 if (((DAT_0000d665 & 0x10) != 0) && (local_10 = (char)((uint)uVar2 >> 0x18), local_10 != '\0')) {
  puVar3 = &DAT_0000d653;
  for (iVar4 = 0x12; iVar4 != 0; iVar4 = iVar4 + -1) {
   *puVar3 = 0x20;
   puVar3 = puVar3 + 1;
  }
  sub_FFF4FAB6(&DAT_0000d653);
  if ((local_10 == '\x02') && (cStack_f = (char)((uint)uVar2 >> 0x10), cStack_f != '\0')) {
   sub_FFF4E0DF(0xd653,0x12);
  }
  DAT_0000d665 = DAT_0000d665 & 0xef;
  bVar1 = true;
 }
 if (bVar1) {
  sub_FFF28759('\0');
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
 }
 return;
}

/* @@ 0xFFF28BA7 sub_FFF28BA7 | 63B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF28BA7(void)
{
 DAT_0000d602 = 0;
 if ((((DAT_0000d5b8 == '\0') && ((DAT_0000d906 & 0x80) == 0)) && ((DAT_0000d906 & 0x40) == 0)) &&
  ((DAT_0000d5b7 == '\0' && (DAT_0000c334 != '\0')))) {
  DAT_0000d602 = 1;
 }
 return;
}

/* @@ 0xFFF28BE6 sub_FFF28BE6 | 150B | ghidra | callers(1): sub_FFF28C7C */
void sub_FFF28BE6(void)
{
 char cVar1;
 byte bVar2;
 if (DAT_0000d602 != 0) {
  if (((DAT_0000d5a8 & 0x80) == 0) && ((DAT_0000d5a8 & 0x40) == 0)) {
   if ((DAT_0000da5b < 100) && (DAT_0000d602 != 1)) {
    return;
   }
   DAT_0000da5b = 0;
   do {
    DAT_0000d602 = DAT_0000d602 + 1;
    if (DAT_0000d602 == 2) {
     if ((DAT_0000d3be & 0x80) == 0) break;
    }
    else {
     cVar1 = DAT_0000c33b;
     if (DAT_0000d602 != 3) {
      if (DAT_0000d602 != 4) break;
      cVar1 = sub_FFF2165E();
     }
     if (cVar1 != '\0') break;
    }
   } while (DAT_0000d602 < 5);
   bVar2 = 1;
   if (4 < DAT_0000d602) {
    DAT_0000d602 = 0;
    bVar2 = 4;
   }
   if ((DAT_000089c2 & 0x80) == 0) {
    sub_FFF05BD0(bVar2);
   }
  }
  else {
   DAT_0000d602 = 0;
  }
  DAT_0000d5ab = DAT_0000d5ab | 0x10;
 }
 return;
}

/* @@ 0xFFF28C7C sub_FFF28C7C | 596B | ghidra | callers(1): sub_FFF1C0A5 */
void sub_FFF28C7C(void)
{
 byte bVar1;
 undefined4 uVar2;
 int iVar3;
 uint uVar4;
 undefined1 *puVar5;
 char cVar6;
 if ((((DAT_0000d5b8 == '\0') && ((DAT_0000d906 & 0x80) == 0)) && ((DAT_0000d906 & 0x40) == 0)) &&
  (DAT_0000d602 == '\0')) {
  sub_FFF05BD0(1);
 }
 sub_FFF1D3C9();
 DAT_0000af19 = DAT_0000d5f9 & 0xf;
 while( true ) {
  sub_FFF39314();
  sub_FFF39516();
  sub_FFF0F487();
  sub_FFF107BA(0);
  sub_FFF107BA(1);
  sub_FFF43283();
  sub_FFF19934();
  sub_FFF1DECF();
  sub_FFF2433E();
  uVar2 = sub_FFF3CEFD();
  sub_FFF0C94B(uVar2);
  sub_FFF06F67();
  sub_FFF06F87();
  sub_FFF238A3();
  sub_FFF1F4C7();
  sub_FFF57EA9();
  sub_FFF1769D();
  sub_FFF140C9();
  sub_FFF43173();
  sub_FFF0EC95();
  sub_FFF362DD();
  if (((DAT_0000d5f9 & 0xf) != DAT_0000af19) && (iVar3 = sub_FFF36DD6(), iVar3 == 0)) {
   DAT_0000af19 = DAT_0000d5f9 & 0xf;
   sub_FFF688F6();
  }
  sub_FFF50579();
  sub_FFF41339();
  sub_FFF416F9();
  uVar4 = sub_FFF4184B();
  sub_FFF3A24B(uVar4);
  uVar4 = sub_FFF3698E();
  sub_FFF423C3(uVar4);
  sub_FFF05B26();
  sub_FFF43863();
  sub_FFF4394F();
  sub_FFF42830();
  sub_FFF42681();
  sub_FFF42A6F();
  sub_FFF18D60();
  sub_FFF18F4B();
  sub_FFF3AD60();
  sub_FFF3E76F();
  sub_FFF0EB84();
  sub_FFF1A450();
  sub_FFF54F27();
  sub_FFF504F8();
  sub_FFF20CDB();
  sub_FFF05C1A();
  sub_FFF3D6F5();
  sub_FFF19636();
  sub_FFF1987A();
  sub_FFF35D6D();
  sub_FFF1268F();
  sub_FFF19765();
  sub_FFF4EBC0();
  sub_FFF458BE();
  sub_FFF4577C();
  sub_FFF43DFA();
  sub_FFF43F71();
  sub_FFF44187();
  sub_FFF441E1();
  sub_FFF44211();
  sub_FFF44368();
  sub_FFF442C2();
  sub_FFF43DEA();
  sub_FFF46159();
  sub_FFF47B13();
  sub_FFF4E683();
  sub_FFF45E82();
  sub_FFF1832D();
  sub_FFF363A5('\0');
  sub_FFF194A2();
  sub_FFF190F0();
  sub_FFF193E0();
  sub_FFF196CB();
  sub_FFF1366C();
  sub_FFF3DEA3();
  sub_FFF34ECA();
  sub_FFF35127();
  sub_FFF359DB();
  sub_FFF407CA();
  sub_FFF549D4();
  sub_FFF54BD1();
  sub_FFF54CC8();
  sub_FFF24E6D();
  sub_FFF5C7B3();
  sub_FFF4FE07();
  sub_FFF53559();
  sub_FFF56685();
  sub_FFF4C985();
  sub_FFF4C6B3();
  sub_FFF28BE6();
  sub_FFF24F65();
  sub_FFF53DB9();
  sub_FFF5137C();
  sub_FFF110E6();
  sub_FFF53238();
  sub_FFF33E95();
  sub_FFF24B9F();
  sub_FFF24FE3();
  sub_FFF246FB();
  sub_FFF42F64();
  sub_FFF64DFE();
  sub_FFF6A2BA();
  uVar4 = sub_FFF34A69();
  sub_FFF4E5F4(uVar4);
  puVar5 = (undefined1 *)sub_FFF14477();
  sub_FFF1811E(puVar5);
  if (((DAT_0000d5b8 != '\0') || (cVar6 = sub_FFF0C17D(), cVar6 == '\x02')) ||
   ((cVar6 == '\x03' || ((cVar6 == '\x01' || (sub_FFF244AA('\0'), DAT_0000d5b9 != '\0'))))))
  break;
  sub_FFF243AA();
  sub_FFF1D432();
  if (DAT_0000d5b9 != '\0') {
   return;
  }
  bVar1 = DAT_0008c043;
  if ((bVar1 & 0x10) == 0) {
   sub_FFF29139();
  }
 }
 return;
}

/* @@ 0xFFF28ED0 sub_FFF28ED0 | 236B | ghidra | callers(1): sub_FFF1C0A5 */
void sub_FFF28ED0(void)
{
 do {
  sub_FFF39314();
  sub_FFF39516();
  sub_FFF0F487();
  sub_FFF107BA(0);
  sub_FFF43283();
  sub_FFF19934();
  sub_FFF1DECF();
  sub_FFF06F87();
  sub_FFF034B5();
  sub_FFF04789();
  sub_FFF50579();
  sub_FFF421AB();
  sub_FFF416F9();
  sub_FFF4184B();
  sub_FFF42681();
  sub_FFF18D60();
  sub_FFF05C1A();
  sub_FFF19636();
  sub_FFF1987A();
  sub_FFF35D6D();
  sub_FFF1268F();
  sub_FFF19765();
  sub_FFF4EBC0();
  sub_FFF458BE();
  sub_FFF4577C();
  sub_FFF43DFA();
  sub_FFF43F71();
  sub_FFF44187();
  sub_FFF441E1();
  sub_FFF44211();
  sub_FFF44368();
  sub_FFF442C2();
  sub_FFF43DEA();
  sub_FFF46159();
  sub_FFF47B13();
  sub_FFF4E683();
  sub_FFF45E82();
  sub_FFF1832D();
  sub_FFF363A5('\0');
  sub_FFF194A2();
  sub_FFF190F0();
  sub_FFF193E0();
  sub_FFF196CB();
  sub_FFF1366C();
  sub_FFF3DEA3();
  sub_FFF34ECA();
  sub_FFF35127();
  sub_FFF24B9F();
  sub_FFF24FE3();
  sub_FFF246FB();
  if (DAT_0000d5b8 != '\0') {
   return;
  }
  sub_FFF244AA('\0');
 } while (DAT_0000d5b9 == '\0');
 return;
}

/* @@ 0xFFF28FBC sub_FFF28FBC | 381B | ghidra | callers(1): sub_FFF1C0A5 */
void sub_FFF28FBC(void)
{
 byte bVar1;
 char cVar3;
 undefined4 uVar2;
 cVar3 = sub_FFF0C17D();
 if (cVar3 == '\x02') {
  sub_FFF4E661();
  sub_FFF17632();
 }
 else {
  sub_FFF17626();
 }
 DAT_0000078c = DAT_0000078c & 0xf7;
 DAT_0000078d = DAT_0000078d & 0xeb;
 DAT_0000b1f2 = DAT_0000b1f2 & 0xdf;
 sub_FFF138AF(0);
 DAT_0000b980 = DAT_0000b980 | 0x10;
 sub_FFF34AA5();
 sub_FFF238F8();
 sub_FFF1763A(0);
 sub_FFF20C9D('\0');
 sub_FFF17D3C();
 sub_FFF17D5D();
 sub_FFF688F6();
 sub_FFF140A9();
 DAT_0000da7a = 0;
 DAT_0000da7c = 0;
 sub_FFF426DA();
 sub_FFF4265D();
 sub_FFF3ACD7();
 sub_FFF0EBF4();
 sub_FFF3DA0B();
 sub_FFF4075B();
 sub_FFF1D3C9();
 DAT_0000d5ab = DAT_0000d5ab | 0x20;
 DAT_0000d906 = DAT_0000d906 & 0x3f;
 while( true ) {
  sub_FFF43283();
  uVar2 = sub_FFF1DECF();
  sub_FFF0C94B(uVar2);
  sub_FFF50579();
  sub_FFF4184B();
  sub_FFF18F4B();
  sub_FFF05C1A();
  sub_FFF3D6F5();
  sub_FFF19636();
  sub_FFF1987A();
  sub_FFF35D6D();
  sub_FFF1268F();
  sub_FFF19765();
  sub_FFF4EBC0();
  sub_FFF458BE();
  sub_FFF4577C();
  sub_FFF43DFA();
  sub_FFF43F71();
  sub_FFF44187();
  sub_FFF441E1();
  sub_FFF44211();
  sub_FFF44368();
  sub_FFF442C2();
  sub_FFF43DEA();
  sub_FFF46159();
  sub_FFF47B13();
  sub_FFF4E683();
  sub_FFF45E82();
  sub_FFF1832D();
  sub_FFF363A5('\0');
  sub_FFF194A2();
  sub_FFF190F0();
  sub_FFF193E0();
  sub_FFF196CB();
  sub_FFF1366C();
  sub_FFF3DEA3();
  sub_FFF24B9F();
  sub_FFF24FE3();
  sub_FFF246FB();
  sub_FFF42F64();
  sub_FFF64DFE();
  sub_FFF6A2BA();
  if ((((DAT_0000d906 & 0x80) != 0) || ((DAT_0000d906 & 0x40) != 0)) ||
   (sub_FFF244AA('\0'), DAT_0000d5b9 != '\0')) break;
  bVar1 = DAT_0008c043;
  if ((bVar1 & 0x10) == 0) {
   sub_FFF29139();
  }
 }
 return;
}

/* @@ 0xFFF29139 sub_FFF29139 | 323B | ghidra | callers(2): sub_FFF28C7C, sub_FFF28FBC */
void sub_FFF29139(void)
{
 byte bVar1;
 int iVar2;
 bool bVar4;
 undefined4 uVar3;
 undefined1 auStack_8 [4];
 undefined1 local_4;
 iVar2 = sub_FFF6B387();
 bVar1 = DAT_0008c031;
 DAT_0008c031 = bVar1 & 0x7f;
 bVar1 = DAT_0008c011;
 DAT_0008c011 = bVar1 | 0x80;
 bVar1 = DAT_0008c026;
 DAT_0008c026 = bVar1 & 0xfb;
 local_4 = (undefined1)iVar2;
 bVar1 = DAT_0008c026;
 DAT_0008c026 = bVar1 & 0xfe;
 if ((iVar2 == 1) || (iVar2 == 2)) {
  DAT_0000dae7 = '\0';
  DAT_0000dae6 = 1;
  sub_FFF6583C();
  sub_FFF6586A();
  sub_FFF66283('\0','\x01');
  sub_FFF6BC1D();
  sub_FFF661B5();
  sub_FFF6F249();
  sub_FFF6F253('\0');
  sub_FFF6D9C0('\0');
  sub_FFF6F28E();
  sub_FFF6D9FB();
  sub_FFF6FE0C();
  while (((iVar2 = sub_FFF661CF(), iVar2 == 0 ||
      ((((DAT_00011c58 != '\0' && (DAT_00011c58 != '\x0f')) && (DAT_00011c58 != '\x1b')) ||
      ((bVar4 = sub_FFF35CBE(0xb), !bVar4 || (iVar2 = sub_FFF63129(), 0 < iVar2)))))) ||
     (iVar2 = sub_FFF645EF(), 0 < iVar2))) {
   sub_FFF430F9();
   sub_FFF64DFE();
   uVar3 = sub_FFF6A2BA();
   sub_FFF0C94B(uVar3);
  }
  while (iVar2 = sub_FFF6B387(), iVar2 == 1) {
   sub_FFF64B25();
   sub_FFF430F9();
  }
  if (((DAT_000017a4 == 1) && (DAT_0000dae7 == '\0')) && (DAT_00011c58 != '\x1b')) {
   while (iVar2 = sub_FFF5E27D(auStack_8), iVar2 != 0) {
    sub_FFF430F9();
   }
   sub_FFF5E079(0);
   while (iVar2 = sub_FFF5E27D(auStack_8), iVar2 == 0x16) {
    sub_FFF430F9();
   }
  }
 }
 if (DAT_0000d5b7 == '\0') {
  sub_FFF17626();
 }
 DAT_0008c289 = 2;
 WDT_TCSR_WINA = 0xa5ff;
 WDT_TCSR_WINA = 0x5afe;
 WDT_RSTCSR_WINA = 0x5a5f;
 do {
          /* WARNING: Do nothing block with infinite loop */
 } while( true );
}

/* @@ 0xFFF2927C sub_FFF2927C | 85B | ghidra | callers(1): sub_FFF1B771 */
undefined4 sub_FFF2927C(void)
{
 bool bVar1;
 undefined4 uVar2;
 uint local_8;
 sub_FFF292F5((undefined1 *)&local_8);
 sub_FFF29306();
 sub_FFF29371();
 uVar2 = 0;
 if (((local_8 >> 0x18 & 0x3f) >> 2 != (DAT_0000af1a & 0x3f) >> 2) ||
  (((local_8 & 0x40000000) != 0) != ((DAT_0000af1a & 0x40) != 0))) {
  uVar2 = 1;
 }
 sub_FFF29487(local_8);
 sub_FFF29517();
 bVar1 = sub_FFF29417(local_8);
 if (bVar1) {
  uVar2 = 1;
 }
 return uVar2;
}

/* @@ 0xFFF292D1 sub_FFF292D1 | 36B | ghidra | callers(1): sub_FFF1B771 */
void sub_FFF292D1(void)
{
 undefined4 local_4;
 sub_FFF3DD13();
 local_4 = CONCAT31(CONCAT21(CONCAT11(DAT_0000d944,DAT_0000d943),DAT_0000d942),DAT_0000d941);
 _DAT_0000af1a = local_4;
 return;
}

/* @@ 0xFFF292F5 sub_FFF292F5 | 17B | ghidra | callers(2): sub_FFF2927C, sub_FFF3DD13 */
bool sub_FFF292F5(undefined1 *param_1)
{
 bool bVar1;
 bVar1 = sub_FFF175AE(0x1fbe1,param_1,4);
 return bVar1;
}

/* @@ 0xFFF29306 sub_FFF29306 | 60B | ghidra | callers(2): sub_FFF2927C, sub_FFF29342 */
bool sub_FFF29306(void)
{
 int iVar1;
 bool bVar2;
 char acStack_4 [4];
 sub_FFF175AE(0x1fbe1,acStack_4,4);
 iVar1 = sub_FFF7B5FB(&DAT_0000af1a,acStack_4,4);
 if (iVar1 == 0) {
  bVar2 = false;
 }
 else {
  bVar2 = sub_FFF1754D(0x1fbe1,&DAT_0000af1a,4);
 }
 return bVar2;
}

/* @@ 0xFFF29342 sub_FFF29342 | 25B | ghidra | callers(1): sub_FFF1B771 */
char sub_FFF29342(void)
{
 char cVar1;
 bool bVar2;
 cVar1 = sub_FFF3DC6A();
 if (cVar1 == '\0') {
  _DAT_0000af1a = 0x42e3a23f;
  bVar2 = sub_FFF29306();
  return bVar2;
 }
 return cVar1;
}

/* @@ 0xFFF2935B sub_FFF2935B | 22B | ghidra | callers(3): sub_FFF29371, sub_FFF29417, sub_FFF29487 */
bool sub_FFF2935B(uint param_1)
{
 if ((param_1 & 0x8000) == 0) {
  return true;
 }
 return (param_1 & 0x10000) == 0;
}

/* @@ 0xFFF29371 sub_FFF29371 | 166B | ghidra | callers(1): sub_FFF2927C | strings: 																 */
void sub_FFF29371(void)
{
 bool bVar1;
 byte bVar2;
 undefined1 uVar4;
 undefined4 uVar3;
 bVar2 = 3;
 bVar1 = sub_FFF2935B(_DAT_0000af1a);
 if ((_DAT_0000af1a & 0x40000000) != 0) {
  bVar2 = DAT_0000af1b >> 6;
 }
 uVar4 = 0x8e;
 DAT_0000af78 = sub_FFF29624(_DAT_0000af1a);
 uVar3 = CONCAT13(bVar1,CONCAT12((_DAT_0000af1a & 0x2000000) != 0,
                 CONCAT11((_DAT_0000af1a & 0x200000) != 0,uVar4)));
 DAT_0000af1e = sub_FFF29644(*(uint **)(&DAT_fff850e4 + DAT_0000af78 * 4),&DAT_0000066c,
               (_DAT_0000af1a & 0x80000000) != 0,(_DAT_0000af1a & 0x20000) == 0,uVar3
              );
 sub_FFF2975F(*(uint **)(&DAT_fff85110 +
            (uint)(byte)"\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t"
                  [(uint)((_DAT_0000af1a & 0x40000000) != 0) * 0x10 +
                   ((_DAT_0000af1a >> 0x18 & 0x3f) >> 2)] * 4),
       (uint *)&DAT_000006f0,(_DAT_0000af1a & 0x80000000) != 0,
       (_DAT_0000af1a & 0x20000) == 0,CONCAT13(bVar1,CONCAT12(bVar2,(short)uVar3)));
 sub_FFF29901((uint *)&DAT_000006f0);
 return;
}

/* @@ 0xFFF29417 sub_FFF29417 | 112B | ghidra | callers(1): sub_FFF2927C */
bool sub_FFF29417(uint param_1)
{
 bool bVar4;
 char cVar5;
 uint uVar1;
 uint uVar2;
 uint uVar3;
 uint *puVar6;
 undefined1 uVar7;
 uint local_90 [33];
 bVar4 = sub_FFF2935B(param_1);
 puVar6 = local_90;
 uVar7 = 0x2c;
 cVar5 = sub_FFF29624(param_1);
 cVar5 = sub_FFF29644(*(uint **)(&DAT_fff850e4 + cVar5 * 4),puVar6,(param_1 & 0x80000000) != 0,
           (param_1 & 0x20000) == 0,
           CONCAT13(bVar4,CONCAT12((param_1 & 0x2000000) != 0,
                       CONCAT11((param_1 & 0x200000) != 0,uVar7))));
 uVar1 = (uint)cVar5;
 do {
  uVar2 = sub_FFF0E540(*puVar6);
  if (((uVar2 & 0x80) != 0) || (uVar3 = sub_FFF0E540(puVar6[1]), uVar3 != uVar2)) break;
  uVar1 = uVar1 - 1 & 0xff;
  puVar6 = puVar6 + 2;
 } while (uVar1 != 0);
 return uVar1 != 0;
}

/* @@ 0xFFF29487 sub_FFF29487 | 144B | ghidra | callers(1): sub_FFF2927C | strings: 																 */
void sub_FFF29487(uint param_1)
{
 bool bVar2;
 uint uVar1;
 uint uVar3;
 uint *puVar4;
 uint *puVar5;
 undefined2 uVar6;
 byte bStack_8f;
 uint local_8c;
 uint local_88 [32];
 uVar6 = 0x9492;
 bVar2 = sub_FFF2935B(param_1);
 uVar3 = (uint)((param_1 & 0x40000000) != 0);
 bStack_8f = (byte)(param_1 >> 0x10);
 if (uVar3 == 0) {
  bStack_8f = 3;
 }
 else {
  bStack_8f = bStack_8f >> 6;
 }
 puVar4 = &local_8c;
 sub_FFF2975F(*(uint **)(&DAT_fff85110 +
            (uint)(byte)"\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t"
                  [uVar3 * 0x10 + ((param_1 >> 0x18 & 0x3f) >> 2)] * 4),puVar4,
       (param_1 & 0x80000000) != 0,(param_1 & 0x20000) == 0,
       CONCAT13(bVar2,CONCAT12(bStack_8f,uVar6)));
 sub_FFF29901(puVar4);
 do {
  uVar3 = sub_FFF0E548(local_8c,'\0');
  puVar5 = puVar4;
  if ((uVar3 & 0x80) != 0) {
LAB_fff29509:
   uVar3 = *puVar5;
   goto LAB_fff2950b;
  }
  puVar5 = puVar4 + 1;
  uVar1 = sub_FFF0E548(*puVar5,'\0');
  if (uVar1 != uVar3) goto LAB_fff29509;
  puVar4 = puVar4 + 2;
  local_8c = *puVar4;
 } while (local_8c != 0xffffffff);
 uVar3 = 0xffffffff;
LAB_fff2950b:
 if (uVar3 != 0xffffffff) {
  sub_FFF29536('\0');
 }
 return;
}

/* @@ 0xFFF29517 sub_FFF29517 | 31B | ghidra | callers(1): sub_FFF2927C */
void sub_FFF29517(void)
{
 if ((((DAT_0000af1c & 1) != 0) && ((DAT_0000af1d & 0x80) != 0)) && (DAT_0000c2c6 == '\x01')) {
  DAT_0000c2c6 = '\x02';
 }
 return;
}

/* @@ 0xFFF29536 sub_FFF29536 | 58B | ghidra | callers(5): sub_FFF0D4B4, sub_FFF1C774, sub_FFF29487, sub_FFF295C1, sub_FFF2C6CC */
void sub_FFF29536(char param_1)
{
 undefined4 uVar1;
 byte bVar2;
 undefined4 *puVar3;
 undefined4 *puVar4;
 char *pcVar5;
 if (param_1 == '\0') {
  pcVar5 = &DAT_000006f0;
  bVar2 = 0;
  puVar4 = &DAT_0000c1c0;
  do {
   if (*pcVar5 == -1) break;
   uVar1 = *(undefined4 *)pcVar5;
   pcVar5 = pcVar5 + 4;
   bVar2 = bVar2 + 1;
   puVar3 = puVar4 + 1;
   *puVar4 = uVar1;
   puVar4 = puVar3;
  } while (bVar2 < 0x3c);
  for (; bVar2 < 0x3c; bVar2 = bVar2 + 1) {
   *puVar4 = 0;
   puVar4 = puVar4 + 1;
  }
 }
 return;
}

/* @@ 0xFFF29570 sub_FFF29570 | 81B | ghidra | callers(2): sub_FFF0D4B4, sub_FFF295C1 */
char sub_FFF29570(void)
{
 uint uVar1;
 uint uVar2;
 uint *puVar3;
 uint uVar4;
 char cVar5;
 puVar3 = &DAT_0000c1c0;
 uVar4 = 0;
 cVar5 = '\x1e';
 do {
  uVar2 = *puVar3;
  if (uVar2 == 0) {
   if (puVar3[1] != 0) {
    return cVar5;
   }
  }
  else {
   if (uVar2 <= uVar4) {
    return cVar5;
   }
   uVar1 = sub_FFF0E548(uVar2,'\0');
   if ((uVar1 & 0x80) != 0) {
    return cVar5;
   }
   uVar4 = puVar3[1];
   if (uVar4 < uVar2) {
    return cVar5;
   }
   uVar2 = sub_FFF0E548(uVar4,'\0');
   if (uVar2 != uVar1) {
    return cVar5;
   }
  }
  cVar5 = cVar5 + -1;
  puVar3 = puVar3 + 2;
  if (cVar5 == '\0') {
   return '\0';
  }
 } while( true );
}

/* @@ 0xFFF295C1 sub_FFF295C1 | 12B | ghidra | callers(1): sub_FFF1B9B1 */
void sub_FFF295C1(void)
{
 char cVar1;
 cVar1 = sub_FFF29570();
 if (cVar1 == '\0') {
  return;
 }
 sub_FFF29536('\0');
 return;
}

/* @@ 0xFFF295CD sub_FFF295CD | 87B | ghidra | callers(3): sub_FFF0A0F0, sub_FFF2C498, sub_FFF2D9B5 */
void sub_FFF295CD(int *param_1,int *param_2,uint param_3)
{
 uint uVar1;
 int iVar2;
 int *piVar3;
 uVar1 = param_3 & 0xff;
 *param_1 = 0;
 *param_2 = 0;
 iVar2 = 0;
 piVar3 = &DAT_0000c1c4 + (uVar1 - 1) * 2;
 do {
  if ((int)uVar1 <= iVar2) {
LAB_fff295fd:
   piVar3 = &DAT_0000c1c0 + (uVar1 + 1) * 2;
   iVar2 = 0;
   while( true ) {
    if ((int)(0x1d - uVar1 & 0xff) <= iVar2) {
     return;
    }
    if (*piVar3 != 0) break;
    piVar3 = piVar3 + 2;
    iVar2 = iVar2 + 1;
   }
   *param_2 = *piVar3;
   return;
  }
  if (*piVar3 != 0) {
   *param_1 = *piVar3;
   goto LAB_fff295fd;
  }
  piVar3 = piVar3 + -2;
  iVar2 = iVar2 + 1;
 } while( true );
}

/* @@ 0xFFF29624 sub_FFF29624 | 32B | ghidra | callers(2): sub_FFF29371, sub_FFF29417 | strings: 																 */
char sub_FFF29624(uint param_1)
{
 return "\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t"
    [(uint)((param_1 & 0x40000000) != 0) * 0x10 + ((param_1 >> 0x18 & 0x3f) >> 2)];
}

/* @@ 0xFFF29644 sub_FFF29644 | 283B | ghidra | callers(2): sub_FFF29371, sub_FFF29417 */
char sub_FFF29644(uint *param_1,uint *param_2,char param_3,char param_4,undefined4 param_5)
{
 undefined *puVar1;
 undefined *puVar2;
 undefined *puVar3;
 undefined **ppuVar4;
 undefined *puVar5;
 char cVar6;
 int iVar7;
 puVar5 = (undefined *)0x0;
 cVar6 = '\0';
 do {
  if (*(char *)param_1 == -1) {
   *param_2 = (uint)puVar5;
   param_2[1] = 0xffffffff;
   return cVar6;
  }
  puVar2 = (undefined *)*param_1;
  puVar3 = (undefined *)param_1[1];
  if (((((param_3 == '\x01') || (puVar2 < (undefined *)0x1c9c380)) ||
    ((undefined *)0x4755b7f < puVar2)) &&
    ((param_4 != '\0' || (puVar2 != (undefined *)0x502f58)))) &&
   (puVar2 != (undefined *)0x40d9900)) {
   if (param_5._1_1_ == '\0') {
    iVar7 = 3;
    ppuVar4 = &PTR_DAT_fff8513c;
    do {
     puVar1 = *ppuVar4;
     if ((puVar1 < puVar2) && (puVar2 < ppuVar4[1])) {
      puVar2 = puVar1;
     }
     if ((puVar1 < puVar3) && (puVar3 < ppuVar4[1])) {
      puVar3 = ppuVar4[1];
     }
     ppuVar4 = ppuVar4 + 2;
     iVar7 = iVar7 + -1;
    } while (iVar7 != 0);
   }
   if (param_5._2_1_ == '\0') {
    if (((undefined *)0x17d78400 < puVar2) && (puVar2 < (undefined *)0x1c03a180)) {
     puVar2 = (undefined *)0x17d78400;
    }
    if (((undefined *)0x17d78400 < puVar3) && (puVar3 < (undefined *)0x1c03a180)) {
     puVar3 = (undefined *)0x1c03a180;
    }
   }
   if ((param_5._0_1_ == '\x01') || (param_5._0_1_ == '\x02')) {
    iVar7 = (uint)(byte)(param_5._0_1_ - 1) * 8;
    puVar1 = *(undefined **)(&DAT_fff8515c + iVar7);
    if ((puVar1 < puVar2) && (puVar2 < *(undefined **)(&DAT_fff85160 + iVar7))) {
     puVar2 = puVar1;
    }
    if ((puVar1 < puVar3) && (puVar3 < *(undefined **)(&DAT_fff85160 + iVar7))) {
     puVar3 = *(undefined **)(&DAT_fff85160 + iVar7);
    }
   }
   if (cVar6 == '\0') {
LAB_fff2973f:
    cVar6 = cVar6 + '\x01';
    *param_2 = (uint)puVar2;
    param_2 = param_2 + 1;
   }
   else if ((puVar5 + 1 != puVar2) && (puVar5 < puVar2)) {
    *param_2 = (uint)puVar5;
    param_2 = param_2 + 1;
    goto LAB_fff2973f;
   }
   if (puVar5 < puVar3) {
    puVar5 = puVar3;
   }
  }
  param_1 = param_1 + 2;
 } while( true );
}

/* @@ 0xFFF2975F sub_FFF2975F | 418B | ghidra | callers(2): sub_FFF29371, sub_FFF29487 */
char sub_FFF2975F(uint *param_1,uint *param_2,char param_3,char param_4,uint param_5)
{
 undefined *puVar1;
 uint uVar2;
 undefined *puVar3;
 undefined *puVar4;
 int iVar5;
 undefined *puVar6;
 char cVar7;
 int iVar8;
 undefined **ppuVar9;
 uint *puVar10;
 uVar2 = param_5 >> 0x10 & 0xff;
 puVar6 = (undefined *)0x0;
 cVar7 = '\0';
 do {
  if (*(char *)param_1 == -1) {
   *param_2 = (uint)puVar6;
   param_2[1] = 0xffffffff;
   return cVar7;
  }
  puVar4 = (undefined *)*param_1;
  puVar3 = (undefined *)param_1[1];
  if (((((param_3 == '\x01') || (puVar4 < (undefined *)0x1c9c380)) ||
    ((undefined *)0x4755b7f < puVar4)) &&
    ((param_4 != '\0' || (puVar4 != (undefined *)0x502f58)))) &&
   ((uVar2 == 1 || (puVar4 != (undefined *)0x40d9900)))) {
   if (uVar2 < 3) {
    iVar8 = uVar2 * 8;
    if (uVar2 == 0) {
     iVar5 = 2;
     ppuVar9 = &PTR_DAT_fff8516c;
     do {
      puVar1 = *ppuVar9;
      if ((puVar1 < puVar4) && (puVar4 < ppuVar9[1])) {
       puVar4 = puVar1;
      }
      if ((puVar1 < puVar3) && (puVar3 < ppuVar9[1])) {
       puVar3 = ppuVar9[1];
      }
      ppuVar9 = ppuVar9 + 2;
      iVar5 = iVar5 + -1;
     } while (iVar5 != 0);
    }
    else {
     iVar5 = 3;
     if (uVar2 == 1) {
      puVar10 = &DAT_fff8517c;
      do {
       puVar1 = (undefined *)*puVar10;
       if ((puVar1 < puVar4) && (puVar4 < (undefined *)puVar10[1])) {
        puVar4 = puVar1;
       }
       if ((puVar1 < puVar3) && (puVar3 < (undefined *)puVar10[1])) {
        puVar3 = (undefined *)puVar10[1];
       }
       puVar10 = puVar10 + 2;
       iVar5 = iVar5 + -1;
      } while (iVar5 != 0);
     }
     else {
      puVar10 = &DAT_fff85194;
      do {
       puVar1 = (undefined *)*puVar10;
       if ((puVar1 < puVar4) && (puVar4 < (undefined *)puVar10[1])) {
        puVar4 = puVar1;
       }
       if ((puVar1 < puVar3) && (puVar3 < (undefined *)puVar10[1])) {
        puVar3 = (undefined *)puVar10[1];
       }
       puVar10 = puVar10 + 2;
       iVar5 = iVar5 + -1;
      } while (iVar5 != 0);
     }
    }
    puVar1 = *(undefined **)(&DAT_fff851ac + iVar8);
    if ((puVar1 < puVar4) && (puVar4 < *(undefined **)(&DAT_fff851b0 + iVar8))) {
     puVar4 = puVar1;
    }
    if ((puVar1 < puVar3) && (puVar3 < *(undefined **)(&DAT_fff851b0 + iVar8))) {
     puVar3 = *(undefined **)(&DAT_fff851b0 + iVar8);
    }
    iVar8 = (uint)(uVar2 == 2) * 8;
    puVar1 = *(undefined **)(&DAT_fff851c4 + iVar8);
    if ((puVar1 < puVar4) && (puVar4 < *(undefined **)(&DAT_fff851c8 + iVar8))) {
     puVar4 = puVar1;
    }
    if ((puVar1 < puVar3) && (puVar3 < *(undefined **)(&DAT_fff851c8 + iVar8))) {
     puVar3 = *(undefined **)(&DAT_fff851c8 + iVar8);
    }
   }
   if ((param_5._0_1_ == '\x01') || (param_5._0_1_ == '\x02')) {
    iVar8 = (uint)(byte)(param_5._0_1_ - 1) * 8;
    puVar1 = *(undefined **)(&DAT_fff8515c + iVar8);
    if ((puVar1 < puVar4) && (puVar4 < *(undefined **)(&DAT_fff85160 + iVar8))) {
     puVar4 = puVar1;
    }
    if ((puVar1 < puVar3) && (puVar3 < *(undefined **)(&DAT_fff85160 + iVar8))) {
     puVar3 = *(undefined **)(&DAT_fff85160 + iVar8);
    }
   }
   if (cVar7 == '\0') {
LAB_fff298e1:
    cVar7 = cVar7 + '\x01';
    *param_2 = (uint)puVar4;
    param_2 = param_2 + 1;
   }
   else if ((puVar6 + 1 != puVar4) && (puVar6 < puVar4)) {
    *param_2 = (uint)puVar6;
    param_2 = param_2 + 1;
    goto LAB_fff298e1;
   }
   if (puVar6 < puVar3) {
    puVar6 = puVar3;
   }
  }
  param_1 = param_1 + 2;
 } while( true );
}

/* @@ 0xFFF29901 sub_FFF29901 | 121B | ghidra | callers(2): sub_FFF29371, sub_FFF29487 */
void sub_FFF29901(uint *param_1)
{
 uint *puVar1;
 uint *puVar2;
 uint uVar3;
 int iVar4;
 uint uVar5;
 uint local_90;
 uint local_8c;
 uint local_88 [31];
 puVar1 = &local_90;
 puVar2 = param_1;
 for (iVar4 = 0x84; iVar4 != 0; iVar4 = iVar4 + -1) {
  *(undefined1 *)puVar1 = *(undefined1 *)puVar2;
  puVar1 = (uint *)((int)puVar1 + 1);
  puVar2 = (uint *)((int)puVar2 + 1);
 }
 puVar2 = local_88;
 puVar1 = &DAT_00000674;
 uVar3 = DAT_0000066c;
 uVar5 = DAT_00000670;
 do {
  if (local_8c < uVar3) {
LAB_fff29965:
   local_90 = *puVar2;
   local_8c = puVar2[1];
   puVar2 = puVar2 + 2;
  }
  else {
   if (local_90 <= uVar5) {
    if (local_90 < uVar3) {
     *param_1 = uVar3;
    }
    else {
     *param_1 = local_90;
    }
    if (uVar5 < local_8c) {
     param_1[1] = uVar5;
    }
    else {
     param_1[1] = local_8c;
    }
    local_90 = *puVar1;
    param_1 = param_1 + 2;
    if (local_8c < local_90) {
     uVar3 = *puVar2;
     if (uVar3 <= uVar5) goto LAB_fff29965;
     local_90 = *puVar2;
     local_8c = puVar2[1];
     puVar2 = puVar2 + 2;
    }
   }
   uVar3 = *puVar1;
   uVar5 = puVar1[1];
   puVar1 = puVar1 + 2;
  }
  if ((uVar3 == 0xffffffff) || (local_90 == 0xffffffff)) {
   *param_1 = 0xffffffff;
   return;
  }
 } while( true );
}

/* @@ 0xFFF2997A sub_FFF2997A | 28B | ghidra | callers(5): sub_FFF2ADFE, sub_FFF3E959, sub_FFF3E9C7, sub_FFF3EA31, sub_FFF3F790 */
void sub_FFF2997A(undefined1 *param_1)
{
 char cVar1;
 undefined **ppuVar2;
 int iVar3;
 cVar1 = sub_FFF29B69();
 ppuVar2 = &PTR_DAT_fff85544 + cVar1 * 3;
 for (iVar3 = 0xc; iVar3 != 0; iVar3 = iVar3 + -1) {
  *param_1 = *(undefined1 *)ppuVar2;
  param_1 = param_1 + 1;
  ppuVar2 = (undefined **)((int)ppuVar2 + 1);
 }
 return;
}

/* @@ 0xFFF29996 sub_FFF29996 | 47B | ghidra | callers(1): sub_FFF299C5 */
uint * sub_FFF29996(uint param_1)
{
 uint *puVar1;
 for (puVar1 = *(uint **)(&DAT_fff850e4 + (uint)DAT_0000af78 * 4);
   (*(char *)puVar1 != -1 &&
   (((param_1 < *puVar1 || (puVar1[1] < param_1)) && (*puVar1 < param_1)))); puVar1 = puVar1 + 2)
 {
 }
 return puVar1;
}

/* @@ 0xFFF299C5 sub_FFF299C5 | 40B | ghidra | callers(8): sub_FFF07938, sub_FFF0ACC8, sub_FFF2AEF1, sub_FFF2AF18, sub_FFF2B094 */
uint * sub_FFF299C5(undefined1 *param_1)
{
 uint uVar1;
 undefined1 *puVar2;
 uint *puVar3;
 undefined1 *puVar4;
 int iVar5;
 uint *puVar6;
 puVar4 = &DAT_fff9c108;
 puVar2 = param_1;
 for (iVar5 = 0x59; iVar5 != 0; iVar5 = iVar5 + -1) {
  *puVar2 = *puVar4;
  puVar2 = puVar2 + 1;
  puVar4 = puVar4 + 1;
 }
 puVar6 = (uint *)(param_1 + 1);
 puVar3 = (uint *)sub_FFF29996(*puVar6);
 uVar1 = *puVar3;
 if (*puVar6 < uVar1) {
  *(uint *)(param_1 + 0x25) = uVar1;
  *puVar6 = uVar1;
 }
 return puVar3;
}

/* @@ 0xFFF299ED sub_FFF299ED | 160B | ghidra | callers(2): sub_FFF2A5A1, sub_FFF3F9EA */
void sub_FFF299ED(undefined1 *param_1,uint param_2)
{
 byte bVar1;
 char cVar5;
 uint uVar2;
 undefined *puVar3;
 undefined1 *puVar4;
 undefined1 *puVar6;
 int iVar7;
 byte bVar8;
 uint local_18;
 cVar5 = sub_FFF29B69();
 iVar7 = cVar5 * 0x50 + (param_2 & 0xff) * 8;
 local_18 = *(uint *)(&DAT_fff851d4 + iVar7);
 bVar8 = (&DAT_fff851d8)[iVar7];
 uVar2 = sub_FFF3F4D5(local_18);
 puVar3 = sub_FFF29C03(uVar2);
 bVar1 = bVar8 >> 4;
 bVar8 = bVar8 & 0xf;
 sub_FFF0E55D(&local_18,(param_2 & 1) == 0,'\x01');
 puVar6 = &DAT_fff9c161;
 puVar4 = param_1;
 for (iVar7 = 0x59; iVar7 != 0; iVar7 = iVar7 + -1) {
  *puVar4 = *puVar6;
  puVar4 = puVar4 + 1;
  puVar6 = puVar6 + 1;
 }
 *(uint *)(param_1 + 0x25) = local_18;
 *(uint *)(param_1 + 1) = local_18;
 param_1[0x29] = param_1[0x29] & 0xf | bVar1 << 4;
 param_1[5] = param_1[5] & 0xf | bVar1 << 4;
 param_1[0x29] = param_1[0x29] & 0xf0 | bVar8;
 param_1[5] = param_1[5] & 0xf0 | bVar8;
 *(undefined **)(param_1 + 0x2f) = puVar3;
 *(undefined **)(param_1 + 0xb) = puVar3;
 return;
}

